# Handoff (keep under ~50 lines; rewrite, don't append)

## Current lead
Claude Code (Opus 5.5), taken over from Antigravity on 2026-11-28

## Current task
None. Applied the six Antigravity reviews of `29d5440`..`8955f4e` (2026-11-28): 13 findings fixed in `2842d88`..`04cda6c`, 1 rejected; record in `REVIEW.local.md`. Committed, verify passes, 14 commits unpushed (`8955f4e`..`04cda6c`).

## Goal and done when
Goal: every review finding is checked against the code and either fixed or rejected with a reason. Done:
- Each real finding fixed in its own commit, with a "Checked by" line in `REVIEW.local.md`.
- Verify passes; review files trimmed and deleted once settled.

## My requests (verbatim)
- 2026-11-28: "apply reviews"
- 2026-11-28: "we arent changing how tsm works right?" (answered: no; only reads TSM_API and AppData.lua)
- 2026-11-28: "/fga does not work \"Type '/help' for a listing of a few commands" (fixed in `8955f4e`)

## Corrections from me
None.

## Commits under review
- Reviewed by Antigravity (Gemini 4 Carbon, Hydrogen, Neon), applied: `29d5440`..`8955f4e`.
- Unreviewed: `2842d88`..`04cda6c` (the review fixes). Unpushed: `8955f4e`..`04cda6c`.

## Recently done
- 2026-11-28: Applied 6 reviews: `2842d88` rows, `22f78da` realms, `3ca41c6` login fingerprint, `7e338d5` closed window, `dde0e56` gear enchants, `ae62668` timing text, `3df1e4d` read-only records, `ea04e5c` History.lua version, `b16d448` backups/log, `69e7bee` tray, `a83d1c1` validator, `0ecd2f8` guides, `04cda6c` addon 1.2.3. Unreviewed, unpushed.
- 2026-11-28: `8955f4e`: skip events the client doesn't know (WoW: Forever has no `CRAFT_*`), so `/fga` registers; addon 1.2.2. Reviewed, unpushed.
- 2026-11-28: `b1f2e8c`: tray app launched through `conhost.exe --headless` (Windows Terminal ignored `-WindowStyle Hidden`). Reviewed, pushed.
- 2026-11-28: `a7c31f4`: PriceLogger reads TSM's base-32 AppData.lua; addon matches Forever realm-type names. Reviewed, pushed.
- 2026-11-28: `075c96b`: tray restarts on rerun, finds a fresh Python, logs startup errors. Reviewed, pushed.

## Next steps
- **On the user's PC right now:** an "Open File - Security Warning" for `C:\Users\wonge\Desktop\PriceLogger\PriceLogger.bat` is open (its files carry ZoneId=3 from a download). Until the user clicks Run, the tray app runs from a test copy in `%TEMP%\fga_t\PriceLogger`; delete that folder once the Desktop copy runs. The Desktop copy already has the `69e7bee` files.
- User installs addon 1.2.3 and plugin 1.4.1 by hand into `D:\World of Warcraft\_forever_\Interface\AddOns` (keep its `History.lua`); not done yet. Then in game: `/fga`, What to do layout, Level up, tooltips, `/fga timing`.
- Start with Windows not ticked yet.
- Not checked in game: frame layout, `PLAYER_ENTERING_WORLD` flags, `WOW_PROJECT_CAMELOT`, `IsTruncated`. Tray busy-click queue not exercised by hand.
- Suggested review of `2842d88`..`04cda6c`: Codex (GPT-6), an app that hasn't covered this work (check the name against README "The team").

## Blockers / open questions
None.

## Last updated
2026-11-28 by Claude Code (Opus 5.5)
