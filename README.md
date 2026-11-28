# RestedXP Fishing & Cooking 1–300 Guides (WoW: Forever)

Plain-text RestedXP (`RXPGuides`) guides for leveling **Fishing** and **Cooking** together from 1 to 300 in **World of Warcraft: Forever**, based on the [WoW-Professions WoW Forever Fishing and Cooking Leveling Guide](https://www.wow-professions.com/forever/fishing-and-cooking-leveling-guide).

## Guide Structure

Each faction has four 1–75 Fishing starter guides (matching the WoW Forever starting zones, including **Zephras Isle** on map `2521`) that automatically chain via `#next` into the faction's 75–300 Fishing & Cooking guide under `+Profession Leveling`.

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

## Loading into RXPGuides

> **Note on the in-game Import UI:** `RXPGuides`'s in-game **Import Guide** dialog (`addon.guideImporter:ImportString` in `GuideLoader.lua`) only accepts compressed, account-keyed strings and rejects raw plain text with `"Incomplete or invalid encoded string"`.

To load these plain-text guides into `RXPGuides`:
1. Open `Interface/AddOns/RXPGuides/Guides/Import.lua` (which is already loaded by `Guides/GuideList-forever.xml`).
2. Wrap each guide's plain-text contents in `RXPGuides.RegisterGuide([[ ... ]])`, for example:

```lua
RXPGuides.RegisterGuide([[
<paste contents of 01-75_Mulgore.txt here>
]])

RXPGuides.RegisterGuide([[
<paste contents of 75-300_Fishing_and_Cooking_Horde.txt here>
]])
```

3. Run `/reload` in-game and select **+Profession Leveling -> Fishing & Cooking** in the RestedXP guide menu.

## Validation

Run the syntax and integrity validator across all guide files:

```bash
python3 scripts/validate_guides.py
```
