#!/usr/bin/env python3
"""Validate plain-text RestedXP (#forever) guide files and RXPGuides_ForeverProfessions plugin."""

from __future__ import annotations

import pathlib
import re
import shutil
import subprocess
import sys

sys.dont_write_bytecode = True

ROOT = pathlib.Path(__file__).resolve().parent.parent
GUIDES_DIR = ROOT / "guides"
ADDON_DIR = ROOT / "RXPGuides_ForeverProfessions"
TOC_FILE = ADDON_DIR / "RXPGuides_ForeverProfessions.toc"
FGA_DIR = ROOT / "ForeverGoldAssistant"
FGA_TOC = FGA_DIR / "ForeverGoldAssistant.toc"

VALID_ZONES = {
    "Mulgore",
    "Durotar",
    "Tirisfal Glades",
    "Elwynn Forest",
    "Dun Morogh",
    "Teldrassil",
    "Darnassus",
    "Thunder Bluff",
    "Orgrimmar",
    "Undercity",
    "Stormwind City",
    "Ironforge",
    "The Barrens",
    "Silverpine Forest",
    "Westfall",
    "Loch Modan",
    "Darkshore",
    "Alterac Mountains",
    "Azshara",
    "Redridge Mountains",
    "Duskwood",
    "Wetlands",
    "Hillsbrad Foothills",
    "Stonetalon Mountains",
    "Ashenvale",
    "Thousand Needles",
    "Desolace",
    "Arathi Highlands",
    "Stranglethorn Vale",
    "Dustwallow Marsh",
    "Badlands",
    "Swamp of Sorrows",
    "Tanaris",
    "Feralas",
    "The Hinterlands",
    "Searing Gorge",
    "Blasted Lands",
    "Un'Goro Crater",
    "Felwood",
    "Burning Steppes",
    "Western Plaguelands",
    "Eastern Plaguelands",
    "Winterspring",
    "Silithus",
    "Moonglade",
    "2521",  # Zephras Isle (WoW: Forever)
}

VALID_SKILLS = {
    "alchemy",
    "blacksmithing",
    "enchanting",
    "engineering",
    "leatherworking",
    "tailoring",
    "herbalism",
    "mining",
    "skinning",
    "firstaid",
    "cooking",
    "fishing",
    "lockpicking",
}

AUTOCOMPLETE_CMDS = (
    ".skill ",
    ".maxskill ",
    ".collect ",
    ".accept ",
    ".turnin ",
    ".complete ",
    ".zone ",
    ".fly ",
    ".train ",
)


def find_luac() -> str | None:
    """Prefer a Lua 5.1 compiler: WoW runs Lua 5.1, and newer luac accepts syntax it rejects."""
    for name in ("luac5.1", "luac"):
        path = shutil.which(name)
        if path:
            return path
    return None


def luac_syntax_errors(luac_bin: str, lua_path: pathlib.Path) -> list[str]:
    # One file per call: luac 5.4.4 crashes when given several files with -p.
    res = subprocess.run([luac_bin, "-p", str(lua_path)], capture_output=True, text=True, check=False)
    if res.returncode != 0:
        return [f"{lua_path}: Lua syntax error: {res.stderr.strip()}"]
    return []


def extract_faction(tag: str | None) -> str | None:
    if not tag:
        return None
    tokens = tag.split()
    if "Horde" in tokens:
        return "Horde"
    if "Alliance" in tokens:
        return "Alliance"
    return None


def parse_guide(path: pathlib.Path) -> tuple[dict[str, str], list[str]]:
    errors: list[str] = []
    meta: dict[str, str] = {}
    lines = path.read_text(encoding="utf-8").splitlines()

    in_steps = False
    step_idx = 0
    step_lines: list[tuple[int, str]] = []

    def check_step(idx: int, slines: list[tuple[int, str]]) -> None:
        if not slines:
            return
        has_goto = False
        has_autocomplete = False
        for lineno, raw in slines:
            s = raw.strip()
            if not s or s.startswith("--"):
                continue

            opens = len(re.findall(r"\|c[A-Za-z0-9_]+", s))
            closes = len(re.findall(r"\|r", s))
            if opens != closes:
                errors.append(
                    f"{path}:{lineno}: unbalanced color codes ({opens} opens vs {closes} closes)"
                )

            if s == "#completewith next":
                has_autocomplete = True

            if s.startswith(("+", ">>", "*")):
                stripped = re.sub(r"\|c[A-Za-z0-9_]+[^|]*\|r", "", s)
                if re.search(r"::\d+", stripped):
                    errors.append(
                        f"{path}:{lineno}: uncolored Name::NpcID in step text (wrap in |cRXP_FRIENDLY_...|r): {s}"
                    )

            if s.startswith("+") and len(s) > 1:
                has_autocomplete = True

            if s.startswith(".clicknext"):
                target_part = s[len(".clicknext") :].split(">>")[0].strip()
                if not target_part:
                    errors.append(
                        f"{path}:{lineno}: bare .clicknext without target guide name (use +<label> for manual checkboxes)"
                    )
                else:
                    has_autocomplete = True

            if s.startswith(".goto "):
                has_goto = True
                body = s[len(".goto ") :].split(">>")[0].strip()
                parts = [p.strip() for p in body.split(",")]
                if len(parts) < 3:
                    errors.append(f"{path}:{lineno}: invalid .goto syntax: {s}")
                    continue
                zone, x_s, y_s = parts[0], parts[1], parts[2]
                if zone not in VALID_ZONES:
                    errors.append(f"{path}:{lineno}: unknown zone '{zone}' in .goto")
                try:
                    x, y = float(x_s), float(y_s)
                    if not (0.0 <= x <= 100.0 and 0.0 <= y <= 100.0):
                        errors.append(
                            f"{path}:{lineno}: coordinates out of 0..100 range: {x}, {y}"
                        )
                except ValueError:
                    errors.append(f"{path}:{lineno}: non-numeric coordinates: {x_s}, {y_s}")
                if len(parts) >= 4:
                    try:
                        radius = float(parts[3])
                        if radius > 0 and len(parts) == 4:
                            has_autocomplete = True
                    except ValueError:
                        errors.append(f"{path}:{lineno}: non-numeric radius: {parts[3]}")

            elif s.startswith(".skill ") or s.startswith(".maxskill "):
                cmd, rest = s.split(" ", 1)
                args = [a.strip() for a in rest.split(">>")[0].split(",")]
                if len(args) < 2:
                    errors.append(f"{path}:{lineno}: invalid {cmd} syntax: {s}")
                else:
                    if args[0] not in VALID_SKILLS:
                        errors.append(f"{path}:{lineno}: invalid skill '{args[0]}'")
                    if not re.fullmatch(r"<?\d+", args[1]):
                        errors.append(f"{path}:{lineno}: invalid skill level '{args[1]}'")
                    if len(args) < 3 or args[2] != "1":
                        has_autocomplete = True

            elif s.startswith((".buy ", ".collect ", ".use ", ".accept ", ".turnin ")):
                cmd, rest = s.split(" ", 1)
                args = [a.strip() for a in rest.split(">>")[0].split(",")]
                if not args or not re.fullmatch(r"-?\d+", args[0]):
                    errors.append(f"{path}:{lineno}: invalid ID in {cmd}: {s}")
                if cmd in (".buy", ".collect") and (len(args) < 2 or not args[1].isdigit()):
                    errors.append(f"{path}:{lineno}: missing/invalid qty in {cmd}: {s}")
                if cmd in (".collect", ".accept", ".turnin"):
                    has_autocomplete = True

            elif any(s.startswith(prefix) for prefix in AUTOCOMPLETE_CMDS):
                has_autocomplete = True

        if not has_goto:
            errors.append(f"{path}: step {idx} has no .goto waypoint")
        if not has_autocomplete:
            errors.append(f"{path}: step {idx} has no autocompleting objective")

    for lineno, raw in enumerate(lines, start=1):
        s = raw.strip()
        if not s or s.startswith("--"):
            continue
        if s == "step" or s.startswith("step "):
            if in_steps:
                check_step(step_idx, step_lines)
            in_steps = True
            step_idx += 1
            step_lines = []
            continue
        if not in_steps:
            if s == "#forever":
                meta["forever"] = "true"
            elif s.startswith("#"):
                parts = s[1:].split(" ", 1)
                meta[parts[0]] = parts[1].strip() if len(parts) > 1 else "true"
            elif s.startswith("<<"):
                meta["faction_tag"] = s[2:].strip()
        else:
            step_lines.append((lineno, raw))

    if in_steps:
        check_step(step_idx, step_lines)

    if step_idx == 0:
        errors.append(f"{path}: guide contains no steps")

    faction = extract_faction(meta.get("faction_tag"))
    if faction:
        meta["faction"] = faction

    for req in ("forever", "version", "group", "name", "faction"):
        if req not in meta:
            errors.append(f"{path}: missing required header '{req}'")
    if meta.get("group", "").startswith("+"):
        errors.append(
            f"{path}: #group '{meta['group']}' starts with '+', which RXPGuides hides from Available Guides"
        )
    if "version" in meta and not meta["version"].isdigit():
        errors.append(f"{path}: #version must be an integer, got '{meta['version']}'")

    return meta, errors


def main() -> int:
    if not GUIDES_DIR.is_dir():
        print(f"ERROR: guides directory not found: {GUIDES_DIR}", file=sys.stderr)
        return 1

    files = sorted(GUIDES_DIR.rglob("*.txt"))
    if not files:
        print(f"ERROR: no .txt guide files found in {GUIDES_DIR}", file=sys.stderr)
        return 1

    all_errors: list[str] = []
    guides_by_faction: dict[str, set[str]] = {"Horde": set(), "Alliance": set()}
    metas: list[tuple[pathlib.Path, dict[str, str]]] = []

    for f in files:
        meta, errs = parse_guide(f)
        all_errors.extend(errs)
        metas.append((f, meta))
        faction = meta.get("faction")
        name = meta.get("name")
        if faction in guides_by_faction and name:
            if name in guides_by_faction[faction]:
                all_errors.append(f"{f}: duplicate guide #name '{name}' for {faction}")
            guides_by_faction[faction].add(name)

    for f, meta in metas:
        nxt = meta.get("next")
        faction = meta.get("faction")
        if nxt and faction in guides_by_faction:
            if nxt not in guides_by_faction[faction]:
                all_errors.append(
                    f"{f}: #next target '{nxt}' not found among {faction} guides"
                )

    if not TOC_FILE.is_file():
        all_errors.append(f"missing addon TOC: {TOC_FILE}")
    else:
        toc_text = TOC_FILE.read_text(encoding="utf-8")
        if "## Dependencies: RXPGuides" not in toc_text:
            all_errors.append(f"{TOC_FILE}: missing '## Dependencies: RXPGuides'")
        if not re.search(r"^## Interface:\s*\d+", toc_text, re.MULTILINE):
            all_errors.append(f"{TOC_FILE}: missing valid '## Interface:' line")
        for lua_name in ("Guides_Horde.lua", "Guides_Alliance.lua"):
            if lua_name not in toc_text.splitlines():
                all_errors.append(f"{TOC_FILE}: does not list {lua_name}")

    luac_bin = find_luac()

    from build_plugin import render_faction_lua

    for faction, folder, lua_name in (
        ("Horde", "horde", "Guides_Horde.lua"),
        ("Alliance", "alliance", "Guides_Alliance.lua"),
    ):
        lua_path = ADDON_DIR / lua_name
        if not lua_path.is_file():
            all_errors.append(f"missing generated plugin file: {lua_path}")
        else:
            expected = render_faction_lua(faction, folder)
            actual = lua_path.read_text(encoding="utf-8")
            if actual != expected:
                all_errors.append(
                    f"{lua_path}: out of sync with guides/{folder}/*.txt (run python3 scripts/build_plugin.py)"
                )
            if luac_bin:
                all_errors.extend(luac_syntax_errors(luac_bin, lua_path))

    if not FGA_TOC.is_file():
        all_errors.append(f"missing ForeverGoldAssistant TOC: {FGA_TOC}")
    else:
        fga_toc_lines = FGA_TOC.read_text(encoding="utf-8").splitlines()
        if not any(re.match(r"^## Interface:\s*\d+", line) for line in fga_toc_lines):
            all_errors.append(f"{FGA_TOC}: missing valid '## Interface:' line")
        for lua_name in ("Data.lua", "History.lua", "Core.lua", "UI.lua"):
            if lua_name not in fga_toc_lines:
                all_errors.append(f"{FGA_TOC}: does not list {lua_name}")
                continue
            fga_lua = FGA_DIR / lua_name
            if not fga_lua.is_file():
                all_errors.append(f"missing ForeverGoldAssistant Lua file: {fga_lua}")
            elif luac_bin:
                all_errors.extend(luac_syntax_errors(luac_bin, fga_lua))

    if all_errors:
        for err in all_errors:
            print(f"ERROR: {err}", file=sys.stderr)
        print(f"Validation failed with {len(all_errors)} error(s).", file=sys.stderr)
        return 1

    if luac_bin:
        version = subprocess.run([luac_bin, "-v"], capture_output=True, text=True, check=False)
        lua_note = f"Lua syntax checked with {(version.stdout or version.stderr).split('  ')[0].strip() or luac_bin}"
        if pathlib.Path(luac_bin).name != "luac5.1":
            lua_note += " (WoW runs Lua 5.1: install luac5.1 for an exact check)"
    else:
        lua_note = "Lua syntax not checked (no luac5.1 or luac found)"
    print(
        f"OK: validated {len(files)} guides (Horde: {len(guides_by_faction['Horde'])}, "
        f"Alliance: {len(guides_by_faction['Alliance'])}), RXPGuides_ForeverProfessions and "
        f"ForeverGoldAssistant. {lua_note}."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
