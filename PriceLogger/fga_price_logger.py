#!/usr/bin/env python3
"""Forever Gold Assistant price logger.

Reads the prices the TSM Desktop App downloads into TradeSkillMaster_AppHelper's
AppData.lua, logs each new download into a history of its own (by local weekday and
4-hour block, at the time TSM downloaded it), and writes that history into the
installed Forever Gold Assistant as History.lua. In game, the addon then knows when
items are usually cheapest and priciest, even for hours you weren't playing.

Only the Python standard library is used. It reads TSM's files and never changes them.
Its full history is kept in ~/.fga_price_history.json, with the last 10 versions of
it (and of the addon's in-game history) in ~/.fga_price_history_backups/.

    PriceLogger.bat                                       # Windows: double-click for the tray app
    python fga_price_logger.py                            # finds your WoW folder itself
    python fga_price_logger.py --wow "C:\\Program Files (x86)\\World of Warcraft"
    python fga_price_logger.py --wow "..." --watch 30     # keep running, check every 30 min
    python fga_price_logger.py --wow "..." --inspect      # show what it finds, change nothing
"""
from __future__ import annotations

import argparse
import datetime as dt
import glob
import json
import os
import pathlib
import re
import shutil
import sys
import time

APPDATA_REL = pathlib.Path("Interface/AddOns/TradeSkillMaster_AppHelper/AppData.lua")
ADDON_REL = pathlib.Path("Interface/AddOns/ForeverGoldAssistant")
MIN_FIELDS = ("minBuyout",)
MARKET_FIELDS = ("marketValue", "marketValueRecent", "marketvalue")
# The full history lives outside the addon and this script's folder, so updating
# or reinstalling either never touches it. Never change this default path.
DEFAULT_STATE = pathlib.Path.home() / ".fga_price_history.json"
STATE_VERSION = 1  # a later version upgrades older files in load_state, never drops them
KEEP_BACKUPS = 10
# History.lua's format, checked by the addon (FGA.IMPORTED_VERSION): a newer file is ignored, never misread.
HISTORY_LUA_VERSION = 1
LOAD_DATA_RE = re.compile(r'LoadData\(\s*"([^"]+)"\s*,\s*"([^"]*)"\s*,\s*\[(=*)\[(.*?)\]\3\]\s*\)', re.S)


# --- A small reader for the Lua table literals in AppData.lua -------------------------

class LuaSyntaxError(ValueError):
    pass


class _LuaReader:
    TOKEN_RE = re.compile(r"""
        (?P<ws>\s+|--[^\n]*)
      | (?P<long>\[(?P<eq>=*)\[.*?\](?P=eq)\])
      | (?P<str>"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')
      | (?P<num>-?(?:0[xX][0-9a-fA-F]+|\d+\.?\d*(?:[eE][-+]?\d+)?|\.\d+(?:[eE][-+]?\d+)?))
      | (?P<name>[A-Za-z_][A-Za-z0-9_]*)
      | (?P<sym>[{}\[\]=,;])
    """, re.S | re.X)

    def __init__(self, text: str):
        self.tokens = []
        pos = 0
        while pos < len(text):
            m = self.TOKEN_RE.match(text, pos)
            if not m:
                raise LuaSyntaxError(f"unexpected character {text[pos]!r} at {pos}")
            pos = m.end()
            kind = m.lastgroup if m.lastgroup != "eq" else "long"
            if m.group("ws") is not None:
                continue
            if m.group("long") is not None:
                body = m.group("long")
                n = len(m.group("eq") or "")
                self.tokens.append(("str", body[n + 2:-(n + 2)]))
            elif m.group("str") is not None:
                self.tokens.append(("str", _unescape(m.group("str")[1:-1])))
            elif m.group("num") is not None:
                raw = m.group("num")
                if raw.lower().lstrip("-").startswith("0x"):
                    self.tokens.append(("num", int(raw, 16)))
                elif re.fullmatch(r"-?\d+", raw):
                    self.tokens.append(("num", int(raw)))
                else:
                    self.tokens.append(("num", float(raw)))
            else:
                self.tokens.append((kind, m.group(kind)))
        self.i = 0

    def peek(self, offset=0):
        j = self.i + offset
        return self.tokens[j] if j < len(self.tokens) else (None, None)

    def take(self, value=None):
        tok = self.peek()
        if value is not None and tok[1] != value:
            raise LuaSyntaxError(f"expected {value!r}, got {tok[1]!r}")
        self.i += 1
        return tok

    def value(self):
        kind, val = self.peek()
        if kind in ("str", "num"):
            self.i += 1
            return val
        if kind == "name":
            self.i += 1
            if val in ("true", "false"):
                return val == "true"
            if val == "nil":
                return None
            raise LuaSyntaxError(f"unexpected name {val!r}")
        if val == "{":
            return self.table()
        raise LuaSyntaxError(f"unexpected token {val!r}")

    def table(self):
        self.take("{")
        array, keyed = [], {}
        while self.peek()[1] != "}":
            if self.peek()[1] == "[":
                self.take("[")
                key = self.value()
                self.take("]")
                self.take("=")
                keyed[key] = self.value()
            elif self.peek()[0] == "name" and self.peek(1)[1] == "=":
                key = self.take()[1]
                self.take("=")
                keyed[key] = self.value()
            else:
                array.append(self.value())
            if self.peek()[1] in (",", ";"):
                self.i += 1
            elif self.peek()[1] != "}":
                raise LuaSyntaxError(f"expected ',' or '}}', got {self.peek()[1]!r}")
        self.take("}")
        if keyed:
            for n, v in enumerate(array, 1):
                keyed[n] = v
            return keyed
        return array


def _unescape(s: str) -> str:
    return re.sub(r"\\(.)", lambda m: {"n": "\n", "t": "\t"}.get(m.group(1), m.group(1)), s)


def parse_lua_return(text: str):
    """Parse 'return { ... }' (the body of a TSM LoadData block)."""
    text = text.strip()
    if text.startswith("return"):
        text = text[len("return"):]
    reader = _LuaReader(text)
    result = reader.value()
    if reader.peek()[0] is not None:
        raise LuaSyntaxError("text after the table")
    return result


# --- Reading TSM's downloads ---------------------------------------------------------------

def item_id(item_string) -> int | None:
    """Plain items only ('i:1234', '1234' or 1234); variants with bonus ids are skipped."""
    if isinstance(item_string, int):
        return item_string
    if isinstance(item_string, str):
        m = re.fullmatch(r"(?:i:)?(\d+)", item_string)
        if m:
            return int(m.group(1))
    return None


DATA_ROW_RE = re.compile(r'\{"?([^,"]+)"?,([^}]+)\}')


def tsm_value(text: str) -> int | None:
    """A TSM AppHelper value: an integer written in base 32 (digits 0-9, letters A-V)."""
    try:
        return int(text.strip(), 32)
    except ValueError:
        return None


def parse_block(body: str) -> tuple[dict, list[list]]:
    """Split a LoadData block as TSM's AuctionDB does: a small Lua table before ',data={'
    (downloadTime, fields), then rows of {itemString,value,...}. The item string is a
    decimal id or a quoted string; every other value is base 32 (tsm_value)."""
    cut = body.find(",data={")
    if cut < 0:
        raise LuaSyntaxError("no data={...} part")
    meta = parse_lua_return(body[:cut] + "}")
    if not isinstance(meta, dict):
        raise LuaSyntaxError("no downloadTime/fields table")
    rows = [[item] + [tsm_value(v) for v in rest.split(",")]
            for item, rest in DATA_ROW_RE.findall(body, cut + len(",data={"))]
    return meta, rows


def read_appdata(path: pathlib.Path) -> list[dict]:
    """Realm price blocks: [{tag, realm, time, fields, prices: {itemId: (minBuyout, market)}}].
    A block without minBuyout and market value fields (TSM's SCAN_STAT and HISTORICAL)
    is kept with "unused" set, so --inspect can list it."""
    text = path.read_text(encoding="utf-8", errors="replace")
    blocks = []
    for tag, realm, _, body in LOAD_DATA_RE.findall(text):
        if not tag.startswith("AUCTIONDB") or "REGION" in tag:
            continue  # region-wide data has no realm listings
        try:
            meta, rows = parse_block(body)
        except LuaSyntaxError as err:
            blocks.append({"tag": tag, "realm": realm, "error": f"could not read: {err}"})
            continue
        fields = meta.get("fields") or []
        block = {"tag": tag, "realm": realm, "time": meta.get("downloadTime"), "fields": fields, "prices": {}}
        try:
            id_col = fields.index("itemString")
            min_col = next(fields.index(f) for f in MIN_FIELDS if f in fields)
            market_col = next(fields.index(f) for f in MARKET_FIELDS if f in fields)
        except (ValueError, StopIteration):
            block["unused"] = True
            blocks.append(block)
            continue
        for row in rows:
            if len(row) <= max(id_col, min_col, market_col):
                continue
            iid = item_id(row[id_col])
            low, market = row[min_col], row[market_col]
            if iid and low and market and low > 0 and market > 0:
                block["prices"][iid] = (low, market)
        blocks.append(block)
    return blocks


# --- History --------------------------------------------------------------------------------

def time_bucket(timestamp: float) -> tuple[int, int]:
    """Local weekday as Lua's date('*t').wday (1 = Sunday) and 4-hour block (1-6)."""
    local = dt.datetime.fromtimestamp(timestamp)
    return (local.weekday() + 1) % 7 + 1, local.hour // 4 + 1


def new_record(t: int) -> dict:
    return {"n": 0, "f": t, "l": t, "ds": [0.0] * 7, "dn": [0] * 7, "ts": [0.0] * 6, "tn": [0] * 6}


def add_block(state: dict, block: dict) -> bool:
    """Log one realm download; False when it was already logged or has no time."""
    t = block.get("time")
    if not isinstance(t, (int, float)) or not block.get("prices"):
        return False
    realm = state.setdefault("realms", {}).setdefault(block["realm"], {"last": 0, "samples": 0, "items": {}})
    if t <= realm["last"]:
        return False
    wday, tblock = time_bucket(t)
    for iid, (low, market) in block["prices"].items():
        rec = realm["items"].setdefault(str(iid), new_record(int(t)))
        ratio = low / market
        rec["n"] += 1
        rec["l"] = int(t)
        rec["ds"][wday - 1] += ratio
        rec["dn"][wday - 1] += 1
        rec["ts"][tblock - 1] += ratio
        rec["tn"][tblock - 1] += 1
    realm["last"] = int(t)
    realm["samples"] += 1
    return True


class StateError(Exception):
    """The history file can't be used as it is; it is left untouched."""


def backup_dir(state_path: pathlib.Path) -> pathlib.Path:
    return state_path.with_name(state_path.stem + "_backups")


def load_state(path: pathlib.Path) -> dict:
    if not path.exists():
        return {"version": STATE_VERSION, "realms": {}}
    try:
        state = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, json.JSONDecodeError) as err:
        raise StateError(f"{path} can't be read ({err}). It was left untouched and nothing was logged. "
                         f"Copy the newest file from {backup_dir(path)} over it, or move it away to start a new history.")
    if not isinstance(state, dict) or not isinstance(state.get("realms", {}), dict):
        raise StateError(f"{path} isn't a price history. It was left untouched and nothing was logged.")
    version = state.get("version", 1)  # the first release saved no version
    if not isinstance(version, int) or version > STATE_VERSION:
        raise StateError(f"{path} was saved by a newer price logger (format {version}). It was left untouched; "
                         "update fga_price_logger.py and run it again.")
    state["version"] = STATE_VERSION
    state.setdefault("realms", {})
    for realm in state["realms"].values():
        realm.setdefault("last", 0)
        realm.setdefault("samples", 0)
        realm.setdefault("items", {})
    return state


def keep_backup(source: pathlib.Path, folder: pathlib.Path, prefix: str) -> None:
    """Copy source into folder unless the newest copy is identical; keep the newest KEEP_BACKUPS."""
    if not source.exists():
        return
    folder.mkdir(parents=True, exist_ok=True)
    pattern = glob.escape(prefix) + "-*" + source.suffix  # account names may hold [ or ]
    copies = sorted(folder.glob(pattern))
    if copies and copies[-1].read_bytes() == source.read_bytes():
        return
    stamp = dt.datetime.now().strftime("%Y%m%d-%H%M%S-%f")
    shutil.copy2(source, folder / f"{prefix}-{stamp}{source.suffix}")
    for old in sorted(folder.glob(pattern))[:-KEEP_BACKUPS]:
        old.unlink()


def save_state(path: pathlib.Path, state: dict) -> None:
    keep_backup(path, backup_dir(path), "history")
    write_atomic(path, json.dumps(state, separators=(",", ":")))


def write_atomic(path: pathlib.Path, text: str) -> None:
    tmp = path.with_name(path.name + ".tmp")
    with open(tmp, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    os.replace(tmp, path)


def wanted_ids(flavor: pathlib.Path) -> set[int]:
    """The addon's built-in items plus what it watches from your professions (SavedVariables)."""
    ids: set[int] = set()
    data = flavor / ADDON_REL / "Data.lua"
    if data.exists():
        ids.update(int(x) for x in re.findall(r"\bid\s*=\s*(\d+)", data.read_text(encoding="utf-8", errors="replace")))
    for saved in (flavor / "WTF" / "Account").glob("*/SavedVariables/ForeverGoldAssistant.lua"):
        text = saved.read_text(encoding="utf-8", errors="replace")
        m = re.search(r'\["watch"\]\s*=\s*\{(.*?)\}', text, re.S)
        if m:
            ids.update(int(x) for x in re.findall(r"\[(\d+)\]\s*=\s*true", m.group(1)))
    return ids


def _lua_numbers(values) -> str:
    return "{" + ",".join(f"{v:.4f}".rstrip("0").rstrip(".") if isinstance(v, float) else str(v) for v in values) + "}"


def history_lua(state: dict, ids: set[int] | None) -> str:
    lines = [
        "local _, FGA = ...",
        "",
        "-- Written by PriceLogger/fga_price_logger.py; it is overwritten on its next run.",
        "FGA.IMPORTED_HISTORY = {",
        f"    version = {HISTORY_LUA_VERSION},",
        f"    generated = {int(time.time())},",
        "    realms = {",
    ]
    for name in sorted(state.get("realms", {})):
        realm = state["realms"][name]
        lines.append(f'        [{json.dumps(name)}] = {{ samples = {realm["samples"]}, last = {realm["last"]}, items = {{')
        for key in sorted(realm["items"], key=int):
            if ids is not None and int(key) not in ids:
                continue
            r = realm["items"][key]
            lines.append(
                f'            [{key}] = {{ n = {r["n"]}, f = {r["f"]}, l = {r["l"]}, ds = {_lua_numbers(r["ds"])}, '
                f'dn = {_lua_numbers(r["dn"])}, ts = {_lua_numbers(r["ts"])}, tn = {_lua_numbers(r["tn"])} }},')
        lines.append("        } },")
    lines += ["    },", "}", ""]
    return "\n".join(lines)


def find_flavors(wow: pathlib.Path) -> list[pathlib.Path]:
    """WoW folders with TSM's AppHelper data: the given folder or its game versions (_classic_era_ ...)."""
    candidates = [wow] + sorted(p for p in wow.iterdir() if p.is_dir()) if wow.is_dir() else []
    return [p for p in candidates if (p / APPDATA_REL).exists()]


COMMON_WOW_PATHS = [
    r"C:\Program Files (x86)\World of Warcraft",
    r"C:\Program Files\World of Warcraft",
    r"D:\World of Warcraft",
    r"D:\Program Files (x86)\World of Warcraft",
    r"D:\Games\World of Warcraft",
    r"E:\World of Warcraft",
]


def registry_wow_paths() -> list[str]:
    """Where the Battle.net installer recorded WoW (Windows only)."""
    try:
        import winreg
    except ImportError:
        return []
    found = []
    for key in (r"SOFTWARE\WOW6432Node\Blizzard Entertainment\World of Warcraft",
                r"SOFTWARE\Blizzard Entertainment\World of Warcraft"):
        try:
            with winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, key) as k:
                path = pathlib.Path(winreg.QueryValueEx(k, "InstallPath")[0].rstrip("\\/"))
        except OSError:
            continue
        # InstallPath can name a game version folder (..._retail_); use the folder above it.
        found.append(str(path.parent if path.name.startswith("_") else path))
    return found


# The folder chosen with the tray app's Change... button.
SAVED_WOW_FILE = pathlib.Path.home() / ".fga_wow_path.txt"


def saved_wow(path: pathlib.Path = SAVED_WOW_FILE) -> str | None:
    """The saved WoW folder; utf-8-sig drops the byte-order mark Windows PowerShell 5.1 writes."""
    try:
        lines = path.read_text(encoding="utf-8-sig", errors="replace").splitlines()
    except OSError:
        return None
    line = lines[0].strip().strip('"') if lines else ""
    return line or None


def detect_wow(candidates=None) -> pathlib.Path | None:
    if candidates is None:
        saved = saved_wow()
        candidates = ([saved] if saved else []) + registry_wow_paths() + COMMON_WOW_PATHS
    for c in candidates:
        p = pathlib.Path(c)
        if p.is_dir() and find_flavors(p):
            return p
    return None


def file_printer(path: pathlib.Path, keep_lines: int = 2000, run_log: pathlib.Path | None = None):
    """An out() that appends timestamped lines to a log file, trimmed to its last keep_lines.
    run_log, when given, holds only this run's lines (the tray app shows it)."""
    if run_log is not None:
        write_atomic(run_log, "")

    def out(line: str) -> None:
        stamped = dt.datetime.now().strftime("%Y-%m-%d %H:%M ") + line
        old = path.read_text(encoding="utf-8", errors="replace").splitlines()[-keep_lines:] if path.exists() else []
        old.append(stamped)
        write_atomic(path, "\n".join(old[-keep_lines:]) + "\n")
        if run_log is not None:
            with open(run_log, "a", encoding="utf-8", newline="\n") as f:
                f.write(stamped + "\n")
    return out


def run_once(wow: pathlib.Path, state_path: pathlib.Path, inspect: bool, export_all: bool, out=print) -> int:
    flavors = find_flavors(wow)
    if not flavors:
        out(f"No TradeSkillMaster_AppHelper/AppData.lua found under {wow}. Point --wow at your World of Warcraft folder "
            "(or a game version folder such as _classic_era_), and check the TSM Desktop App is set up.")
        return 1
    try:
        state = load_state(state_path)
    except StateError as err:
        out(str(err))
        return 2
    status = 0
    for flavor in flavors:
        if not inspect:
            # The addon's own snapshots (SavedVariables) are copied too: WoW rewrites that file at every logout.
            for saved in sorted((flavor / "WTF" / "Account").glob("*/SavedVariables/ForeverGoldAssistant.lua")):
                account = saved.parent.parent.name
                keep_backup(saved, backup_dir(state_path), f"ingame-{flavor.name}-{account}")
        blocks = read_appdata(flavor / APPDATA_REL)
        usable = [b for b in blocks if not b.get("unused") and not b.get("error")]
        out(f"{flavor.name}: {len(usable)} realm price blocks in AppData.lua"
            + (f" ({len(blocks) - len(usable)} others not used)" if len(blocks) > len(usable) else ""))
        if blocks and not usable and not any(b.get("error") for b in blocks):
            out("  none of them has minBuyout and market values; run with --inspect to see what TSM sent")
            status = 1
        added = 0
        for b in blocks:
            when = dt.datetime.fromtimestamp(b["time"]).strftime("%a %Y-%m-%d %H:%M") if isinstance(b.get("time"), (int, float)) else "no time"
            if inspect or b.get("error"):
                note = " - not used: no minBuyout/market fields" if b.get("unused") else ""
                out(f"  {b['tag']} {b['realm']!r}: {when}, {len(b.get('prices', {}))} items"
                    + (f", fields {b.get('fields')}" if inspect else "") + note + (f" - {b['error']}" if b.get("error") else ""))
            if b.get("error"):
                status = 1
            if not inspect and add_block(state, b):
                added += 1
                out(f"  logged {b['realm']} as of {when} ({len(b['prices'])} items)")
        if inspect:
            continue
        if added == 0:
            out("  nothing new since the last run (TSM downloads new prices about once an hour while its app runs)")
        addon = flavor / ADDON_REL
        if addon.is_dir():
            ids = None if export_all else wanted_ids(flavor)
            write_atomic(addon / "History.lua", history_lua(state, ids))
            out(f"  wrote {addon / 'History.lua'}: /reload in game to use it")
        else:
            out(f"  Forever Gold Assistant is not installed in {addon}; history kept in {state_path} only")
    if not inspect:
        save_state(state_path, state)
    return status


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="Log TSM Desktop App prices by weekday and time of day for Forever Gold Assistant.")
    parser.add_argument("--wow", type=pathlib.Path, help="World of Warcraft folder, or a game version folder inside it (found automatically if left out)")
    parser.add_argument("--state", type=pathlib.Path, default=DEFAULT_STATE, help=f"where the full history is kept (default {DEFAULT_STATE})")
    parser.add_argument("--watch", type=float, metavar="MINUTES", help="keep running and check again every MINUTES")
    parser.add_argument("--inspect", action="store_true", help="show the realms, times and fields found; change nothing")
    parser.add_argument("--all", action="store_true", help="export every item, not just the addon's list and your professions' items")
    parser.add_argument("--log", type=pathlib.Path, metavar="FILE", help="write messages to FILE instead of the screen (for scheduled runs)")
    parser.add_argument("--run-log", type=pathlib.Path, metavar="FILE", help="with --log, also write this run's messages alone to FILE")
    parser.add_argument("--find-wow", action="store_true", help="print the World of Warcraft folder it would use, and stop")
    args = parser.parse_args(argv)
    if args.find_wow:
        found = detect_wow()
        if found:
            print(found)
        return 0 if found else 1
    out = file_printer(args.log, run_log=args.run_log) if args.log else print
    wow = args.wow or detect_wow()
    if wow is None:
        out("Couldn't find World of Warcraft with TSM's AppHelper data. Run again with --wow and your WoW folder, "
            'for example --wow "C:\\Program Files (x86)\\World of Warcraft".')
        return 1
    while True:
        status = run_once(wow, args.state, args.inspect, args.all, out)
        if not args.watch or args.inspect:
            return status
        time.sleep(max(1.0, args.watch) * 60)


if __name__ == "__main__":
    sys.exit(main())
