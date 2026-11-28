# RestedXP Fishing & Cooking 1–300 Plugin (WoW: Forever)

Standalone `RXPGuides` plugin addon (`RXPGuides_CookingFishing`) and plain-text source guides for leveling **Fishing** and **Cooking** together from 1 to 300 in **World of Warcraft: Forever**, based on the [WoW-Professions WoW Forever Fishing and Cooking Leveling Guide](https://www.wow-professions.com/forever/fishing-and-cooking-leveling-guide).

## Installation

1. Make sure [RestedXP Guides (`RXPGuides`)](https://github.com/RestedXP/RXPGuides) is installed in `Interface/AddOns/RXPGuides/`.
2. Copy (or symlink) the `RXPGuides_CookingFishing/` folder into your WoW `Interface/AddOns/` directory so you have:
   ```text
   Interface/AddOns/RXPGuides_CookingFishing/
     RXPGuides_CookingFishing.toc
     Guides_Horde.lua
     Guides_Alliance.lua
   ```
3. Restart WoW (or run `/reload` if the folder already existed), ensure **RestedXP Guides - Fishing & Cooking (Forever)** is enabled in AddOns, and select **+Profession Leveling → Fishing & Cooking** in the RestedXP guide menu.

## Guide Structure

The plain-text source files live in `guides/` and are compiled into `RXPGuides_CookingFishing/Guides_Horde.lua` and `Guides_Alliance.lua` (each with a faction guard so only your character's faction is loaded). Each faction has four 1–75 Fishing starter guides (including **Zephras Isle** on map `2521`) that automatically chain via `#next` into the faction's 75–300 guide.

### Horde (`guides/horde/`)
- `01-75_Mulgore.txt` — `1-75 Fishing - Mulgore (H)` *(Recommended; `#defaultfor Tauren`)*
- `01-75_Durotar.txt` — `1-75 Fishing - Durotar (H)` *(`#defaultfor Orc/Troll`)*
- `01-75_Tirisfal_Glades.txt` — `1-75 Fishing - Tirisfal Glades (H)` *(`#defaultfor Undead`)*
- `01-75_Zephras_Isle.txt` — `1-75 Fishing - Zephras Isle (H)` *(`#defaultfor Skyborne`)*
- `75-300_Fishing_and_Cooking_Horde.txt` — `75-300 Fishing & Cooking (H)`

### Alliance (`guides/alliance/`)
- `01-75_Elwynn_Forest.txt` — `1-75 Fishing - Elwynn Forest (A)` *(Recommended; `#defaultfor Human`)*
- `01-75_Dun_Morogh.txt` — `1-75 Fishing - Dun Morogh (A)` *(`#defaultfor Dwarf/Gnome`)*
- `01-75_Teldrassil.txt` — `1-75 Fishing - Teldrassil (A)` *(`#defaultfor NightElf`)*
- `01-75_Zephras_Isle.txt` — `1-75 Fishing - Zephras Isle (A)` *(`#defaultfor Skyborne`)*
- `75-300_Fishing_and_Cooking_Alliance.txt` — `75-300 Fishing & Cooking (A)`

## Updating When Game or Addon Versions Change

### 1. When WoW: Forever / Classic releases a new patch
If WoW flags the addon as **Out of Date** after a client update:
1. Find the current client interface number in-game by running:
   ```text
   /run print((select(4, GetBuildInfo())))
   ```
   *(Or check the `## Interface:` line at the top of `Interface/AddOns/RXPGuides/RXPGuides.toc` after updating `RXPGuides`.)*
2. Update `## Interface:` (and `## Interface-Classic:` if applicable) in `RXPGuides_CookingFishing/RXPGuides_CookingFishing.toc`:
   ```ini
   ## Interface: 11509, 16001
   ## Interface-Classic: 11509
   ```
   Replace or append the new 5-digit interface number, and bump `## Version:` (e.g., `1.0.1`).
3. Re-copy `RXPGuides_CookingFishing/` into `Interface/AddOns/` (not needed if symlinked) and restart WoW.

### 2. When `RXPGuides` updates
Because this is a standalone plugin (`## Dependencies: RXPGuides`), updating `RXPGuides` will **not** overwrite it. If a major `RXPGuides` update changes a guide tag or function name (for example `#forever`, `.skill`, `.maxskill`, or `.buy`):
1. Check `GuideLoader.lua` and `functions.lua` in `RestedXP/RXPGuides` for any renamed directives.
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
4. Copy the updated `RXPGuides_CookingFishing/` folder to `Interface/AddOns/` (or `/reload` if symlinked).

## Validation

Validates all `.txt` guide syntax, `#next` chaining, `.toc` metadata, and confirms the generated plugin `.lua` files are in sync with `guides/`:

```bash
python3 scripts/validate_guides.py
```
