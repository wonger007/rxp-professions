# rxp-toolkit (my notes)

## Overview
- **Purpose:** Standalone `RXPGuides` plugin addon (`RXPGuides_ForeverProfessions`) and plain-text `#forever` source guides for all WoW: Forever professions, Lockpicking, Camping, and Library Books (40 guides: 20 Horde, 20 Alliance), plus the companion `ForeverGoldAssistant` addon.
- **Structure:** `guides/horde/` and `guides/alliance/` (40 plain-text sources of truth), `RXPGuides_ForeverProfessions/` (`.toc` + generated `Guides_Horde.lua` and `Guides_Alliance.lua`), `ForeverGoldAssistant/` (standalone TSM_API price scanner addon: `Data.lua`, `Core.lua`, `UI.lua`, `/fga`), `scripts/build_plugin.py`, `scripts/validate_guides.py`, and `README.md`.

## Protected folders
<!-- Folders agents must not read: literal paths relative to the project root, one per entry, as "- `path/`" with
an optional reason after it, or "- None". A pattern for generated output goes on a plain line starting "Also protected:".
setup.sh fills this in from --protect and never lists files in these folders. The rule is in global agents.md,
"Protected folders". Keep this section. -->
- None

## Team's agent files
<!-- Listed by setup.sh. Read them, follow them for anything committed, never edit them. -->
- None.

## Commands
- Build plugin: `python3 scripts/build_plugin.py`
- Verify: `python3 scripts/validate_guides.py && python3 -m unittest discover -s PriceLogger` (both set `sys.dont_write_bytecode = True`; each fail-tested 2026-11-28; pending user confirmation)

## Conventions
- `.gitattributes` enforces LF line endings (`crlf` for Windows-only `.bat`/`.cmd`/`.ps1`/`.sln` files) and `.gitignore` ignores `*:Zone.Identifier`.
- Documentation describes the code as it is: verify snippets, commands and config against the source.
- Edit `guides/**/*.txt` as the single source of truth, then run `python3 scripts/build_plugin.py` to regenerate `RXPGuides_ForeverProfessions/Guides_*.lua`.
- Every RXP guide step includes at least one `.goto` waypoint and at least one completion objective (`.skill`, `.maxskill`, `.collect`, `.accept`, `.turnin`, `.clicknext <guide>`, `+` manual checkbox, `#completewith next`, or `.goto` with radius).
- WoW: Forever Zephras Isle uses numeric map ID `2521`.

## Roadmap
- **Done:** Initialized git repository, `.ai-workflow/` (8.18.0), shared `.gitignore`/`.gitattributes`, Fishing & Cooking 1–300 guides (`36578f4`), standalone plugin (`2eff3f1`), and all remaining WoW Forever professions + Lockpicking + Camping in `RXPGuides_ForeverProfessions/` (`84745ad`).
- **Current:** In-game testing of `RXPGuides_ForeverProfessions/` and `ForeverGoldAssistant/`, and confirming `- Verify:`. `.gitignore`/`.gitattributes` committed in `881ec96`.

## Safety
- Never commit credentials, secrets or real customer data.
