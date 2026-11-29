# Pitfalls & Gotchas (keep under ~40 lines; prune and graduate)
<!--
Format:
- [Area/Tool]: What fails or breaks, and the rule to prevent it.
Distil during handoff: delete what is fixed in code, keep active gotchas,
or graduate permanent rules into Invariants in AGENTS.local.md.
-->
- [Antigravity]: Pre-loaded `<RULE[user_global]>` truncates `~/.gemini/GEMINI.md` past ~14 KB (cutting off Definition of Done steps 3–8, Oversight, and Safeguards); read `~/.gemini/GEMINI.md` with `read_file` when `<truncated ...>` appears.
- [RXPGuides/Import]: `addon.guideImporter:ImportString` in `GuideLoader.lua` only accepts account-keyed compressed strings and rejects plain-text guides; load custom plain-text guides via `RXPGuides/Guides/Import.lua` wrapped in `RXPGuides.RegisterGuide([[...]])`.
- [RXPGuides/Syntax]: `.isQuestTurnedIn <id>` skips the step when the quest is NOT turned in (not when it is); use `.maxskill <prof>,<cap>,1` or `.skill <prof>,<n>,1` to skip steps already completed.
- [RXPGuides/Groups]: `#group` names starting with `+` are hidden from **Available Guides** unless Gold Assistant mode (`RXPCData.GA`) is active; use a plain `#group` name without `+` (e.g. `Forever Professions`) so all guides appear in normal mode.
- [Lua/luac]: `luac` 5.4.4 aborts with a double free when `-p` gets several files at once, and accepts syntax WoW's Lua 5.1 rejects; check one file per call and prefer `luac5.1`.
- [Lua/tests]: no Lua tests live in the repo; addon logic was checked with throwaway stub harnesses (fake `TSM_API`, `CreateFrame`). A stub whose `__index` returns functions for every key hides nil-field bugs, so return nil for field names.
- [Harness]: test_core.lua empties FGA.FARM_ITEMS/POPULAR_ITEMS partway; later checks must use watched profession items, not curated ids.
- [WSL interop]: `cmd.exe /c "\"x.bat\" arg"` fails; pass the .bat and args as separate words (`cmd.exe /c "$BAT" check "$WOW"`), run from /mnt/c.
- [Windows/scripts]: Python `read_text`/`write_text` on the .bat/.ps1 turns CRLF into LF in the working tree; edit with `read_bytes` or re-add `\r` (`sed -i 's/\r$//; s/$/\r/'`).
- [WSL interop]: `explorer.exe` on a `\\wsl.localhost` .bat blocks behind an "Open File - Security Warning" dialog; test Windows scripts from a copy under `/mnt/c/.../Temp`, and a process query by command line matches itself.
- [TSM AppHelper]: AppData.lua values are base 32 (`tonumber(v, 32)`), item ids decimal or quoted; on WoW: Forever realms are ruleset names (`Normal-Horde`), not `GetRealmName()`. Check formats against the installed TSM source (`LibTSMService/Source/AuctionDB/AuctionDB.lua`, `LibTSMWoW/Source/Util/SessionInfo.lua`), never from memory.
- [Windows Terminal]: as default terminal it ignores `powershell -WindowStyle Hidden` (window stays open); launch through `conhost.exe --headless`. Test launches through `explorer.exe <file>` and count `CASCADIA_HOSTING_WINDOW_CLASS` windows; launching from a WSL console doesn't reproduce it.
- [WoW: Forever API]: no CRAFT_* events; `RegisterEvent` of an unknown event errors and stops the file. Register events through `pcall`. In-game Lua errors are saved in `_forever_/WTF/SavedVariables/Blizzard_Console.lua`; read it first when an addon doesn't load.
- [cmd/.bat]: `%VAR:~-1%` on an unset VAR breaks the whole line's parse, even behind `if defined`; jump past it with `if not defined VAR goto label`.
- [Windows/copies]: files unzipped from a download keep a Zone.Identifier (ZoneId=3) mark, and copying new contents over them from WSL keeps it, so Explorer shows a Security Warning; the mark is the user's to remove (Unblock).
