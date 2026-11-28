# RestedXP Forever Professions Plugin (WoW: Forever)

Standalone `RXPGuides` plugin addon (`RXPGuides_ForeverProfessions`) and plain-text `#forever` source guides for **all World of Warcraft: Forever professions, Lockpicking, Camping, and Library Books**, based on [wow-professions.com/forever](https://www.wow-professions.com/forever/).

## Installation

1. Make sure [RestedXP Guides (`RXPGuides`)](https://github.com/RestedXP/RXPGuides) is installed in `Interface/AddOns/RXPGuides/`.
2. Copy (or symlink) the `RXPGuides_ForeverProfessions/` folder into your WoW `Interface/AddOns/` directory:
   ```text
   Interface/AddOns/RXPGuides_ForeverProfessions/
     RXPGuides_ForeverProfessions.toc
     Guides_Horde.lua
     Guides_Alliance.lua
   ```
3. Restart WoW (or run `/reload` if the folder already existed), ensure **RestedXP Guides - Forever Professions** is enabled in AddOns, and open **Forever Professions** in the RestedXP guide menu (under **Available Guides**).

## Included Guides (40 total: 20 Horde, 20 Alliance)

All plain-text source files live under `guides/horde/` and `guides/alliance/` and compile into `RXPGuides_ForeverProfessions/Guides_Horde.lua` and `Guides_Alliance.lua` (faction-guarded so each character only loads its own faction).

- **Fishing & Cooking (1–300 combined):**
  - 4 starter 1–75 Fishing guides per faction (Horde: Mulgore, Durotar, Tirisfal Glades, Zephras Isle; Alliance: Elwynn Forest, Dun Morogh, Teldrassil, Zephras Isle on map `2521`) chaining via `#next` into `75-300 Fishing & Cooking (H)` / `(A)`.
- **Primary Crafting (1–300, Horde & Alliance):**
  - Alchemy, Blacksmithing, Enchanting, Engineering, Leatherworking, Tailoring.
- **Primary Gathering (1–300, Horde & Alliance):**
  - Herbalism, Mining (including Smelting 1–175 shortcut), Skinning.
- **Secondary Professions (1–300, Horde & Alliance):**
  - First Aid, Cooking (standalone), Fishing (standalone).
- **Class & Forever Extras (Horde & Alliance):**
  - Lockpicking (1–300, `<< Horde Rogue` / `<< Alliance Rogue`).
  - Camping & Campfire Kits (Basic/Journeyman/Expert Campfire Kits + Tier 1–3 camp items & crafting station blueprints).
  - Library Book Locator (all 40 unique deduplicated books across Kalimdor & Eastern Kingdoms, omitting redundant duplicate spawns such as the Loch Modan copy of *Rumi of Gnomeregan*, routed geographically to Owen Thadd in Undercity or Garion Wendell in Stormwind City).

## Updating When Game or Addon Versions Change

### 1. When WoW: Forever / Classic releases a new patch
If WoW flags the addon as **Out of Date** after a client update:
1. Find the current client interface number in-game by running:
   ```text
   /run print((select(4, GetBuildInfo())))
   ```
   *(Or check the `## Interface:` line at the top of `Interface/AddOns/RXPGuides/RXPGuides.toc` after updating `RXPGuides`.)*
2. Update `## Interface:` (and `## Interface-Classic:` if applicable) in `RXPGuides_ForeverProfessions/RXPGuides_ForeverProfessions.toc`:
   ```ini
   ## Interface: 11509, 16001
   ## Interface-Classic: 11509
   ```
   Replace or append the new 5-digit interface number, and bump `## Version:` (e.g., `1.1.1`).
3. Re-copy `RXPGuides_ForeverProfessions/` into `Interface/AddOns/` (not needed if symlinked) and restart WoW.

### 2. When `RXPGuides` updates
Because this is a standalone plugin (`## Dependencies: RXPGuides`), updating `RXPGuides` will **not** overwrite it. If a major `RXPGuides` update renames a guide tag or directive:
1. Check `GuideLoader.lua` and `functions.lua` in `RestedXP/RXPGuides`.
2. Update the affected `.txt` files in `guides/`.
3. Rebuild and validate (see below).

### 3. When editing guide steps or routes
1. Edit the source `.txt` files under `guides/horde/` or `guides/alliance/` (never edit the generated `.lua` files directly).
2. Increment `#version <N>` in any modified guide header so `RXPGuides` prefers the updated version over any cached guide data.
3. Rebuild the plugin Lua files and run the validator:
   ```bash
   python3 scripts/build_plugin.py
   python3 scripts/validate_guides.py
   ```
4. Copy the updated `RXPGuides_ForeverProfessions/` folder to `Interface/AddOns/` (or `/reload` if symlinked).

## Validation

Validates all 40 `.txt` guide files (headers, `#next` chaining, zones/coordinates, autocompleting objectives, IDs, skills, color codes), checks `RXPGuides_ForeverProfessions.toc` and `ForeverGoldAssistant.toc`, verifies the generated `.lua` files match `guides/`, and runs `luac -p` on every addon `.lua` file. It prefers `luac5.1`, since WoW runs Lua 5.1; with a newer `luac` the output says so, because newer syntax would pass there and still fail in game:

```bash
python3 scripts/validate_guides.py
```

## Forever Gold Assistant (`ForeverGoldAssistant/`)

A standalone companion addon in `ForeverGoldAssistant/` that queries **TradeSkillMaster (`TSM_API`)** live in-game to rank opportunities on your realm without relying on static gold guides:

1. Make sure `TradeSkillMaster` and `TradeSkillMaster_AppHelper` (synced via the TSM Desktop App) are installed and enabled.
2. Copy `ForeverGoldAssistant/` into `Interface/AddOns/ForeverGoldAssistant/`.
3. Restart WoW and type `/fga` (or `/goldassistant`) in-game:
   - **Craft Profit:** Open any profession window (Alchemy, Cooking, Enchanting, Blacksmithing, etc.) and click **Scan** to rank your known recipes by net profit (after optional 5% AH cut) and ROI using `DBMinBuyout`, `DBMarket`, or `DBHistorical`.
   - **Top Farms:** Ranks curated Classic/Forever herbs, ores, fish, leathers, elementals, and enchanting mats by current realm value.
   - **Market Deals:** Flags underpriced AH listings (`DBMinBuyout` vs. `DBMarket`) and items listed below vendor sell value.
