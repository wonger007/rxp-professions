"""Tests for fga_price_logger.py; run: python3 -m unittest discover -s PriceLogger"""
import datetime as dt
import json
import pathlib
import sys
import tempfile
import unittest

sys.dont_write_bytecode = True
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fga_price_logger as logger  # noqa: E402


def appdata(blocks):
    """An AppData.lua like the TSM Desktop App writes: one LoadData line per block."""
    lines = []
    for tag, realm, t, rows in blocks:
        data = ",".join("{" + ",".join(json.dumps(v) for v in row) + "}" for row in rows)
        body = f'return {{downloadTime={t},fields={{"itemString","minBuyout","numAuctions","marketValueRecent"}},data={{{data}}}}}'
        lines.append(f'select(2, ...).LoadData("{tag}","{realm}",[[{body}]]) --<{tag},{realm},{t}>')
    lines.append('select(2, ...).LoadData("APP_INFO","Global",[[return {version=41200,lastSync=1}]])')
    return "\n".join(lines) + "\n"


def local_ts(year, month, day, hour):
    return int(dt.datetime(year, month, day, hour).timestamp())


class LuaReaderTest(unittest.TestCase):
    def test_tables_strings_numbers(self):
        got = logger.parse_lua_return('return {a=1,b="x\\"y",[3]=true,c={1,2.5,-3},d=[[long]],["e f"]=nil}')
        self.assertEqual(got["a"], 1)
        self.assertEqual(got["b"], 'x"y')
        self.assertIs(got[3], True)
        self.assertEqual(got["c"], [1, 2.5, -3])
        self.assertEqual(got["d"], "long")
        self.assertIsNone(got["e f"])

    def test_bad_input_raises(self):
        with self.assertRaises(logger.LuaSyntaxError):
            logger.parse_lua_return("return {a=}")


class ReadAppDataTest(unittest.TestCase):
    def test_reads_realm_blocks_and_skips_region_and_variants(self):
        with tempfile.TemporaryDirectory() as d:
            p = pathlib.Path(d) / "AppData.lua"
            p.write_text(appdata([
                ("AUCTIONDB_REALM_DATA", "Whitemane-Horde", 1700000000,
                 [["i:13468", 900, 4, 1000], ["14047", 50, 9, 100], ["i:2000::1:2", 5, 1, 10], [12360, 0, 0, 10]]),
                ("AUCTIONDB_REGION_STAT", "US", 1700000000, [["i:13468", 1, 1, 1]]),
            ]))
            blocks = logger.read_appdata(p)
        self.assertEqual(len(blocks), 1)
        b = blocks[0]
        self.assertEqual((b["realm"], b["time"]), ("Whitemane-Horde", 1700000000))
        self.assertEqual(b["prices"], {13468: (900, 1000), 14047: (50, 100)})

    def test_unknown_fields_reported(self):
        with tempfile.TemporaryDirectory() as d:
            p = pathlib.Path(d) / "AppData.lua"
            p.write_text('select(2, ...).LoadData("AUCTIONDB_REALM_DATA","R",[[return {downloadTime=1,fields={"a","b"},data={}}]])')
            blocks = logger.read_appdata(p)
        self.assertIn("error", blocks[0])


class HistoryTest(unittest.TestCase):
    def test_buckets_match_lua_weekday_and_blocks(self):
        # 2026-11-24 is a Tuesday: Lua wday 3; 09:00 is the third 4-hour block.
        self.assertEqual(logger.time_bucket(local_ts(2026, 11, 24, 9)), (3, 3))
        self.assertEqual(logger.time_bucket(local_ts(2026, 11, 22, 23)), (1, 6))  # Sunday late evening

    def test_each_download_logged_once(self):
        state = {"realms": {}}
        t = local_ts(2026, 11, 24, 9)
        block = {"realm": "R", "time": t, "prices": {1: (80, 100)}}
        self.assertTrue(logger.add_block(state, block))
        self.assertFalse(logger.add_block(state, block))
        self.assertTrue(logger.add_block(state, {"realm": "R", "time": t + 3600, "prices": {1: (120, 100)}}))
        rec = state["realms"]["R"]["items"]["1"]
        self.assertEqual(rec["n"], 2)
        self.assertAlmostEqual(rec["ds"][2], 2.0)
        self.assertEqual(rec["dn"][2], 2)
        self.assertEqual(rec["f"], t)
        self.assertEqual(rec["l"], t + 3600)


class RunTest(unittest.TestCase):
    def test_end_to_end_writes_history_lua(self):
        with tempfile.TemporaryDirectory() as d:
            root = pathlib.Path(d) / "World of Warcraft"
            flavor = root / "_classic_era_"
            (flavor / logger.APPDATA_REL).parent.mkdir(parents=True)
            addon = flavor / logger.ADDON_REL
            addon.mkdir(parents=True)
            (addon / "Data.lua").write_text("FGA.FARM_ITEMS = { { id = 13468, name = 'Black Lotus' } }")
            saved = flavor / "WTF/Account/ME/SavedVariables"
            saved.mkdir(parents=True)
            (saved / "ForeverGoldAssistant.lua").write_text('ForeverGoldAssistantDB = { ["history"] = { ["watch"] = { [14047] = true, }, }, }')
            (flavor / logger.APPDATA_REL).write_text(appdata([("AUCTIONDB_REALM_DATA", "Whitemane-Horde", local_ts(2026, 11, 24, 9),
                                                              [["i:13468", 900, 4, 1000], ["i:14047", 50, 9, 100], ["i:999", 5, 1, 10]])]))
            state_path = pathlib.Path(d) / "state.json"
            out = []
            self.assertEqual(logger.run_once(root, state_path, False, False, out.append), 0)
            history = (addon / "History.lua").read_text()
            self.assertIn('["Whitemane-Horde"] = { samples = 1', history)
            self.assertIn("[13468] = { n = 1", history)
            self.assertIn("[14047] = { n = 1", history)
            self.assertNotIn("[999]", history)  # not the addon's item or watched
            self.assertIn("ds = {0,0,0.9,0,0,0,0}", history)
            # A second run with the same download logs nothing new.
            out.clear()
            logger.run_once(root, state_path, False, False, out.append)
            self.assertTrue(any("nothing new" in line for line in out))
            self.assertEqual(json.loads(state_path.read_text())["realms"]["Whitemane-Horde"]["samples"], 1)
            # --inspect changes nothing.
            before = state_path.read_text()
            logger.run_once(root, state_path, True, False, out.append)
            self.assertEqual(state_path.read_text(), before)

    def setup_wow(self, d, t):
        root = pathlib.Path(d) / "World of Warcraft"
        flavor = root / "_classic_era_"
        (flavor / logger.APPDATA_REL).parent.mkdir(parents=True)
        (flavor / logger.APPDATA_REL).write_text(appdata([("AUCTIONDB_REALM_DATA", "R", t, [["i:1", 80, 1, 100]])]))
        return root, flavor

    def test_damaged_or_newer_history_left_untouched(self):
        with tempfile.TemporaryDirectory() as d:
            root, _ = self.setup_wow(d, 1700000000)
            state_path = pathlib.Path(d) / "state.json"
            for content, words in (('{"realms": {"R": {', "can't be read"),
                                   ('{"version": 99, "realms": {}}', "newer price logger"),
                                   ('[1, 2]', "isn't a price history")):
                state_path.write_text(content)
                out = []
                self.assertEqual(logger.run_once(root, state_path, False, False, out.append), 2)
                self.assertEqual(state_path.read_text(), content)
                self.assertIn(words, out[0])

    def test_first_release_history_upgraded_and_kept(self):
        with tempfile.TemporaryDirectory() as d:
            root, _ = self.setup_wow(d, 1700003600)
            state_path = pathlib.Path(d) / "state.json"
            old = {"realms": {"Old": {"last": 5, "samples": 3, "items": {"7": logger.new_record(5)}}}}
            state_path.write_text(json.dumps(old))
            logger.run_once(root, state_path, False, False, lambda *_: None)
            state = json.loads(state_path.read_text())
            self.assertEqual(state["version"], logger.STATE_VERSION)
            self.assertEqual(state["realms"]["Old"], old["realms"]["Old"])
            self.assertIn("R", state["realms"])
            backups = list(logger.backup_dir(state_path).glob("history-*.json"))
            self.assertEqual(len(backups), 1)
            self.assertEqual(json.loads(backups[0].read_text()), old)

    def test_backups_rotate_and_include_ingame_history(self):
        with tempfile.TemporaryDirectory() as d:
            root, flavor = self.setup_wow(d, 1700000000)
            saved = flavor / "WTF/Account/ME/SavedVariables"
            saved.mkdir(parents=True)
            (saved / "ForeverGoldAssistant.lua").write_text("ForeverGoldAssistantDB = {}")
            state_path = pathlib.Path(d) / "state.json"
            for i in range(14):
                (flavor / logger.APPDATA_REL).write_text(appdata([("AUCTIONDB_REALM_DATA", "R", 1700000000 + i * 3600, [["i:1", 80, 1, 100]])]))
                logger.run_once(root, state_path, False, False, lambda *_: None)
            folder = logger.backup_dir(state_path)
            self.assertEqual(len(list(folder.glob("history-*.json"))), logger.KEEP_BACKUPS)
            self.assertEqual(len(list(folder.glob("ingame-_classic_era_-ME-*.lua"))), 1)  # unchanged, copied once

    def test_detects_wow_folder_and_logs_to_file(self):
        with tempfile.TemporaryDirectory() as d:
            root, _ = self.setup_wow(d, 1700000000)
            self.assertIsNone(logger.detect_wow([pathlib.Path(d) / "missing", pathlib.Path(d)]))
            self.assertEqual(logger.detect_wow([pathlib.Path(d) / "missing", root]), root)
            log = pathlib.Path(d) / "run.log"
            out = logger.file_printer(log, keep_lines=3)
            for i in range(5):
                out(f"line {i}")
            lines = log.read_text().splitlines()
            self.assertEqual(len(lines), 3)
            self.assertTrue(lines[-1].endswith("line 4"))
            state_path = pathlib.Path(d) / "state.json"
            self.assertEqual(logger.main(["--wow", str(root), "--state", str(state_path), "--log", str(log)]), 0)
            self.assertIn("logged R", log.read_text())

    def test_missing_appdata_explains(self):
        with tempfile.TemporaryDirectory() as d:
            out = []
            self.assertEqual(logger.run_once(pathlib.Path(d), pathlib.Path(d) / "s.json", False, False, out.append), 1)
            self.assertIn("No TradeSkillMaster_AppHelper", out[0])


if __name__ == "__main__":
    unittest.main()
