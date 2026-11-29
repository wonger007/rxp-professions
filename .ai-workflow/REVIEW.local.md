# Review: the lead's response (each review is its own REVIEW-<app>-<model>-<time>.local.md; see the comment)

<!--
Review file: .ai-workflow/REVIEW-<app>-<model>-<YYYYMMDD-HHMM>.local.md (claude-code, codex or antigravity, the model as a
short lowercase name such as opus-5.5, and the time the review started). A reviewer only ever creates a new file; it never edits or deletes an existing one, its own
older ones included, or this one:
# Review by <app>
- **Reviewer:** <app>, <model as the app names it>; <independent | self review (same app as the builder)>
- **Commits reviewed:** `<hash>` (<version>), `<hash>` (<version>)
- **Date:** <YYYY-MM-DD HH:MM>
- **Scratchpad files:** <the SCRATCHPAD-<app>-<model>-<topic>.local.md files supporting this review, or None>
## Findings (most important first)
1. **<High | Medium | Low> (<sure | fairly sure | unsure>): <short title>.** <file:line>: <what's wrong, why,
   suggested fix for the builder to evaluate and incorporate> (scratchpad: <file>, if one supports it)
## What I couldn't check
- <...>
## On other reviews (only if another review of these commits was waiting; read it after your own findings, once finished)
- <its file name: which findings you agree with, disagree with (and why), or would fix differently; or not read, still in progress>
Review complete.

This file is the lead's. Before applying, read every REVIEW*.local.md and list each commit under review with who
covered it (app, model, self review or not). Once a finding has an entry below (fixed or rejected), remove it from
its review file; a deferred one stays there, named in the handoff. Delete a review file only when no finding is left
in it (never because new commits arrived). When adding commits for review with no review files left, reset this
file to its title and comment.
Lead response, one entry per finding; never leave a "Checked by" line empty:
## Lead response
<app>, <YYYY-MM-DD>.
### REVIEW-<app>-<model>-<time>.local.md (commits <hashes>)
- **1:** Fixed in <commit> | Rejected: <why> | Deferred: kept in the review file, named in the handoff's Next steps
  (or Blockers)
  - **Checked by:** <what you opened or ran, and what it showed; the scratchpad file used, if any>
-->

## Lead response
Claude Code (Opus 5.5), 2026-11-28. Six Antigravity reviews (Gemini 4 Carbon, Hydrogen, Neon), all complete. Every finding is settled; no review file is left. Verify (`python3 scripts/validate_guides.py && python3 -m unittest discover -s PriceLogger`) passes at `04cda6c` (18 Python tests). Lua checks are throwaway stub harnesses in this session's scratchpad (`realm_test2.lua`, `load_test3.lua`, `load_test4.lua`), not committed. Windows checks ran on the user's PC through `explorer.exe` and `cmd.exe`.

Coverage: `29d5440`..`b1f2e8c`: Antigravity Gemini 4 Carbon (Medium), Hydrogen (Medium), Neon (Medium). `8955f4e`: the same three. All independent. The fixes below (`2842d88`..`04cda6c`) are not reviewed.

Findings are merged across reviews (C = carbon-medium-2115, H = hydrogen-2115, N = neon-2115, C2 = carbon-medium-2127; the two 2123 reviews had no findings).

- **RegisterEvent aborts Core.lua (C1):** Already fixed in `8955f4e`, which all three reviewers then checked.
- **Header/note rows clipped, empty text unbounded (C2, N2):** Fixed in `2842d88`. Headers and notes get 660 px and show in full on hover when clipped; the empty-list text is 640 px, centred, wrapped.
  - **Checked by:** read `UI.lua` RenderRows/OnEnter; `load_test3.lua` loads UI.lua. Not seen in game.
- **ImportedRealm serves the other faction (C3, N1):** Fixed in `22f78da`. With a faction known only `Realm-Faction` or a factionless `Realm` matches.
  - **Checked by:** `realm_test2.lua` "never the other faction", "factionless entry", "no faction known: prefix match".
- **TsmRealmName on Classic Era, unguarded enums (C8, N4):** Fixed in `22f78da`, differently: Forever is detected as TSM does (`WOW_PROJECT_ID == WOW_PROJECT_CAMELOT`, read in TSM's `LibTSMCore/Source/Core.lua`), rule checks go through `pcall` with nil-enum guards, and `GetRealmName()` is tried when the TSM name finds nothing.
  - **Checked by:** `realm_test2.lua` "era uses the realm name", "missing enum is not an error", "forever falls back to GetRealmName".
- **Login skip leaves the fingerprint unseeded; AH close re-logs the download (C4):** Fixed in `3ca41c6`. With companion history, login and /reload (`PLAYER_ENTERING_WORLD` with its login/reload flags) store TSM's fingerprint without recording.
  - **Checked by:** `load_test4.lua`: AH close with the same data returns "unchanged"; after prices change it records.
- **Closed profession window still open (C5):** Fixed in `7e338d5` with `TRADE_SKILL_SHOW/CLOSE` and `CRAFT_SHOW/CLOSE` flags, not `TradeSkillFrame:IsShown()` as suggested: TSM replaces Blizzard's window with its own, so that frame is hidden while crafting.
  - **Checked by:** `load_test3.lua`: no rows before SHOW and after CLOSE, rows while open.
- **Trade skill window lacks the gear-enchant handling (C2-1):** Fixed in `dde0e56`.
  - **Checked by:** `load_test3.lua` "gear enchants only" gives the enchant message.
- **Timing progress text; `/fga timing` computed twice (C10a, N6, H2):** Fixed in `ae62668`.
  - **Checked by:** `load_test4.lua`: an item with 20 snapshots in one bucket says it needs other times, in the tooltip and `/fga timing`.
- **Read-only records used unchecked (C10c):** Fixed in `3df1e4d` (`UsableRecord`, non-mutating).
  - **Checked by:** read MergedRecord; stubs load and merge.
- **History.lua unversioned (C10b, H3):** Fixed in `ea04e5c`: `version = 1` written by the logger, a newer file ignored with a chat note.
  - **Checked by:** `test_end_to_end_writes_history_lua` asserts the line; real History.lua on the user's PC has it; `load_test3.lua` "newer History.lua ignored".
- **glob.escape (C10d); file_printer errors="replace" (H5):** Fixed in `b16d448`.
  - **Checked by:** two new tests, which fail with the old code and pass now.
- **Tray: BOM, trailing backslash, 2,000-line log, clicks during a run (C6, H1, N3, N7):** Fixed in `69e7bee`. The BOM fix differs: the logger reads `.fga_wow_path.txt` itself (`utf-8-sig`) and the .bat no longer reads it; the tray also writes it without a BOM. `--run-log` holds one run's lines for the tray; busy clicks queue.
  - **Checked by:** new tests for the run log and saved path; on Windows: tray launched via Explorer showed only this run's lines; `PriceLogger.bat check` with no folder, `D:\World of Warcraft\` and `D:\World of Warcraft`; `Quote 'D:\'` gives `"D:\\"`. The busy-click queue wasn't exercised by hand.
- **add_block drops a second DATA block (C7):** Rejected. TSM keys commodity data by region (`TSM_APPHELPER_LOAD_DATA`'s `AUCTIONDB_COMMODITY_TAGS` match `appDataRegion`), so a realm never has two `_DATA` blocks at one download time; the user's real AppData.lua shows the same (`AUCTIONDB_COMMODITY_HISTORICAL` under `Forever-US`).
- **validate_guides skips History.lua (C9, H4, N5):** Fixed in `a83d1c1`.
  - **Checked by:** appended a broken line to History.lua: validator exit 1; restored: exit 0.
- **Live prices note on a Fishing step (C11):** Fixed in `0ecd2f8` (moved to the Apprentice Cooking step, guides `#version 4`, plugin 1.4.1, rebuilt).
  - **Checked by:** `build_plugin.py` and the validator pass.
- `04cda6c`: addon 1.2.3 and a README line (snapshots on /reload too).
