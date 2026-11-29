# Decisions (append-only; newest first)
Lesson export: on

## Active decisions
- 2026-11-28: Price history is never dropped: both histories carry a format version; newer code upgrades older history, older code leaves newer history untouched; only `/fga timing reset` deletes (one realm).
<!-- One line per decision still in force: <YYYY-MM-DD>: <title>: <the choice in a few words>. Sessions start by
reading only this list and the line above; keep it current as entries are added or superseded. -->
- 2026-11-28: Live advice lives in the Gold Assistant: guides stay static text that point to `/fga`; strategies, Level up and What to do read TSM in `ForeverGoldAssistant/`.
- 2026-11-28: Standalone ForeverGoldAssistant TSM addon: keep `ForeverGoldAssistant/` as an independent addon folder querying `TSM_API` live in-game.
- 2026-11-28: Unified RXPGuides_ForeverProfessions plugin: rename addon to `RXPGuides_ForeverProfessions/` covering all 12 professions, Lockpicking, Camping, and Library Books (40 guides total).
- 2026-11-28: Starter-zone chaining via `#next`: split 1–75 Fishing into 4 zone guides per faction chaining into a single 75–300 guide per faction.

## 2026-11-28: Live advice lives in the Gold Assistant
- **Status:** Active
- **Decision:** Guides in `guides/**/*.txt` stay static. Each crafting guide's first trainer step has a `*Live prices:` line pointing to `/fga`. All live-price logic (strategy presets, Level up cost per skill-up, the What to do plan) lives in `ForeverGoldAssistant/`, which opens on What to do.
- **Why:** Keeps the standalone-addon decision: no coupling to RXPGuides internals, which this project can't inspect. The Level up tab ranks the recipes the player actually knows, so it needs no item IDs for the guides' prose shopping lists.
- **Rejected:** Pricing the guides' shopping lists (they name materials without item IDs; mapping them by hand risks wrong IDs); steps that call into RXPGuides at runtime.

## 2026-11-28: Standalone ForeverGoldAssistant TSM addon
- **Status:** Active
- **Decision:** Add `ForeverGoldAssistant/` (`ForeverGoldAssistant.toc`, `Data.lua`, `Core.lua`, `UI.lua`) as a standalone WoW addon in this repository that queries `TSM_API.GetCustomPriceValue` live in-game rather than parsing Windows TSM desktop app cache files offline or coupling it inside `RXPGuides_ForeverProfessions/`.
- **Why:** Works across any realm using `TradeSkillMaster_AppHelper` without external scripts or `RXPGuides` dependency, and keeps `RXPGuides_ForeverProfessions/` focused on profession guides.
- **Rejected:** Parsing internal Windows TSM cache files offline; bundling TSM UI code into `RXPGuides_ForeverProfessions/`.

## 2026-11-28: Unified RXPGuides_ForeverProfessions plugin
- **Status:** Active
- **Decision:** Rename `RXPGuides_CookingFishing/` to `RXPGuides_ForeverProfessions/` and bundle all 40 Horde & Alliance guides (Fishing+Cooking combined, 6 crafting, 3 gathering, First Aid, standalone Cooking & Fishing, Lockpicking, Camping, and Library Books) into `Guides_Horde.lua` and `Guides_Alliance.lua` generated from `guides/**/*.txt`.
- **Why:** User requested all remaining WoW: Forever professions plus Lockpicking and Camping in one unified plugin addon.
- **Rejected:** Keeping the narrow `RXPGuides_CookingFishing` name; separate addon folder per profession.

## 2026-11-28: Standalone RXPGuides plugin addon
- **Status:** Superseded by 2026-11-28: Unified RXPGuides_ForeverProfessions plugin
- **Decision:** Package the guides as a standalone WoW addon plugin (`RXPGuides_CookingFishing/` with `.toc` listing `## Dependencies: RXPGuides` and faction-guarded `Guides_Horde.lua` / `Guides_Alliance.lua`), generated deterministically from `guides/**/*.txt` by `scripts/build_plugin.py` and sync-checked by `scripts/validate_guides.py`.
- **Why:** Survives `RXPGuides` updates (unlike `Guides/Import.lua`), eliminates manual copy-pasting, supports per-character toggle and faction-gated loading, and keeps `guides/**/*.txt` as the single source of truth.
- **Rejected:** Hand-maintained `.lua` files separate from `.txt` sources (risks drift).

## 2026-11-28: Plain-text RXP guide files
- **Status:** Superseded by 2026-11-28: Standalone RXPGuides plugin addon
- **Decision:** Deliver plain-text `.txt` RXP guide files (`guides/horde/*.txt`, `guides/alliance/*.txt`) rather than a standalone WoW addon (`.toc`/`.lua`), and document loading them via `RXPGuides/Guides/Import.lua` wrapped in `RXPGuides.RegisterGuide([[...]])`.
- **Why:** User initially selected plain-text guide files only. `RXPGuides/GuideLoader.lua` (`addon.guideImporter:ImportString`) rejects raw plain text in the in-game Import UI (it requires compressed, account-keyed strings), so `Guides/Import.lua` is the supported way to load plain-text guides.
- **Rejected:** Standalone `.toc` addon plugin (not initially requested by user); generating encoded import strings (requires account-specific encoding).

## 2026-11-28: Starter-zone chaining via `#next`
- **Status:** Active
- **Decision:** Cover both Horde and Alliance with 4 separate 1–75 Fishing starter guides per faction (including Zephras Isle on map `2521`) that chain via `#next` into `75-300 Fishing & Cooking (H)` / `(A)`.
- **Why:** Matches all starting-zone tabs in the WoW-Professions Forever guide without cluttering the 75–300 guide with multi-zone conditionals, and lets `#defaultfor` pick each race's starter automatically.
- **Rejected:** Single recommended-route-only guide (would omit Durotar, Tirisfal, Dun Morogh, Teldrassil, and Zephras Isle).

## 2026-11-28: Price history is never dropped
Choice: the in-game history (`ForeverGoldAssistantDB.history`, `FGA.HISTORY_VERSION`) and the PriceLogger file (`~/.fga_price_history.json`, `STATE_VERSION`) each carry a format version. Newer code upgrades older data in `RepairHistory` / `load_state`; it fills in missing fields rather than discarding. Code that finds a newer version reads only and never writes. A damaged logger file is left untouched and the run stops. The logger keeps 10 rolling backups of its file and of the addon SavedVariables. The logger file sits outside the addon and script folders; never change `DEFAULT_STATE`.
Why: the user asked that updates to either logger never delete the database, and weeks of snapshots cannot be recreated.
