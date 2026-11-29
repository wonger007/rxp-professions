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

The PriceLogger companion has its own tests:

```bash
python3 -m unittest discover -s PriceLogger
```

## Forever Gold Assistant (`ForeverGoldAssistant/`)

A standalone companion addon that reads live **TradeSkillMaster** prices in game and tells you what to do next: which recipe levels your profession most cheaply right now, what to craft and sell, which listings to buy, and what to farm. The guides above stay the route to follow; the Gold Assistant adds today's prices on your realm.

### Install

1. Install and enable **TradeSkillMaster** and **TradeSkillMaster_AppHelper**, and keep prices fresh: sync the TSM Desktop App, or scan the Auction House with TSM. The Gold Assistant only reads TSM's prices, so they are as fresh as TSM's.
2. Copy `ForeverGoldAssistant/` into `Interface/AddOns/ForeverGoldAssistant/`.
3. Restart WoW (or `/reload`) and type `/fga`. The top of the window should say **TSM_API Ready**. `/fga help` prints a short version of these instructions in game.

### Use it with the guides

1. Pick a profession guide in RestedXP (**Forever Professions**) and follow it as usual. The first trainer step of each crafting guide reminds you of `/fga`.
2. When the guide says to craft, open your profession window and type `/fga`. The window opens on **What to do**:
   - **1. Level up <profession>:** the three cheapest recipes to level with right now. Make the top one until it turns green or grey, then click **Scan** again. The list also refreshes on its own as you craft.
   - **2. Craft and sell:** recipes you know that make a profit under your strategy.
   - **3. Buy cheap listings:** items listed well under market, or under what a vendor pays.
   - **4. Farm and sell:** the most valuable things to gather, and where.
3. Hover any step to see exactly what to do (buy up to what price, where to sell, when to stop). Shift-click a step to link the item in chat.
4. With no profession window open, **What to do** shows only the buying and farming steps and tells you to open one.

The guide's recipe choices still matter: they say which recipes to learn and where the trainers are. **Level up** only ranks the recipes you already know, using today's prices.

### Tabs

| Tab | Shows |
|---|---|
| **What to do** | The numbered plan above, filtered by your strategy. |
| **Level up** | Every recipe in the open profession window that can still give a skill point, cheapest first. **Cost / Skill-up** is the material cost, minus what the result sells back for, divided by the expected points: Orange 1, Yellow about 0.5, Green about 0.25 (Yellow and Green are estimates). "gain" means you make money while levelling. The footer shows your skill, for example `Alchemy 120/150`. |
| **Craft Profit** | All known recipes by profit after the optional 5% AH cut. Reagents cost the cheaper of their AH and vendor price. |
| **Top Farms** | A built-in list of herbs, ores, fish, leather, elementals, cloth and enchanting materials by current value, with where to farm them. |
| **Market Deals** | Items from the same list (plus popular consumables) listed under market or under vendor price. |

**Profitable Only** hides losing rows on Craft Profit and Market Deals. **5% AH Cut** subtracts the auction house's cut from sale prices.

### Strategies

The **Strategy** button (top right) switches how prices are read and what counts as worth doing; hover it for details, or type `/fga strategy`.

| Strategy | Sells at | Buys at | Craft needs | Deal needs |
|---|---|---|---|---|
| **Steady profit** (default) | `DBMarket` (recent average) | `DBMinBuyout` (cheapest listing now) | 10% profit | 25% under market |
| **Quick flips** | `DBMinBuyout` | `DBMinBuyout` | any profit | 15% under market |
| **Long-term value** | `DBHistorical` (long-term average) | `DBMarket` | 15% profit | 30% under market |

The thresholds apply to **What to do** and **Market Deals**; **Craft Profit** lists every recipe TSM can price.

### Price timing: when to buy and sell

TSM only knows today's prices and long averages, not *when* things are usually cheap. The Gold Assistant keeps its own history: it reads TSM's cheapest listing (`DBMinBuyout`) as a share of the market value (`DBMarket`) for its built-in items plus everything your professions use and make, and adds it to a slot for the weekday and 4-hour block (your computer's local time). After about a week it says:

- **In item tooltips** (What to do, Craft Profit, Top Farms, Market Deals): "Usually cheapest: Tuesday (-12%), in the morning (8-12) (-6%). Best time to buy." and when it is usually priciest. Until then it shows how many snapshots it still needs (14 over 7 days).
- **At the top of What to do:** whether right now is usually a cheap time (buy) or a pricey one (sell), across all items.
- **`/fga timing`:** the market-wide pattern in chat. `/fga timing reset` clears what the game saved for this realm.

There are two ways the history is filled. Use both if you can:

1. **In game, automatically:** a snapshot when you log in or `/reload`, and when you leave the Auction House. It is skipped when TSM's data hasn't changed since the last one, so old prices aren't counted again under a new hour. This only learns the hours you play.
2. **Around the clock, with the PriceLogger companion** (`PriceLogger/fga_price_logger.py`): the TSM Desktop App downloads your realm's prices about once an hour while it runs, even with WoW closed. The logger reads each download from `TradeSkillMaster_AppHelper/AppData.lua`, logs it at the time TSM downloaded it, keeps the full history in `~/.fga_price_history.json`, and writes it into the installed addon as `ForeverGoldAssistant/History.lua`. It only reads TSM's files. When the history comes from the logger, the in-game login snapshot is skipped, because that is the same download. On WoW: Forever, TSM groups prices by realm type and faction (for example `Normal-Horde` or `PvP-Alliance`), not by realm, so the addon matches its history the same way.

#### Set up the PriceLogger (Windows)

1. Copy the `PriceLogger` folder somewhere ordinary, for example `Documents\PriceLogger` (not inside WSL or a network share, or it can't start with Windows).
2. Double-click **`PriceLogger.bat`**. If Python 3.8 or later isn't installed, it offers to install it with winget (Windows' own app installer); afterwards, double-click it again. Nothing else is needed.
3. The **price logger** window opens, with a tray icon:
   - **Check (changes nothing):** lists each realm price block TSM downloaded, with its time and fields. Do this first. If it can't find your game, click **Change...** and choose your World of Warcraft folder (the one with `_classic_era_` or `_retail_` in it).
   - **Log now:** logs the latest download. It also logs on its own every hour while it runs.
   - **Start with Windows (in the tray):** starts it minimized to the tray when you sign in, first logging 5 minutes later so the TSM Desktop App can sync.
   - **Open log:** the messages from every run, in `.fga_price_logger.log` in your user folder.
   - Closing or minimizing the window keeps it running in the tray. Double-click the tray icon to open it again; right-click it and choose **Exit** to quit. If a background run needs attention, the tray icon says so. On Windows 11 a new tray icon sits under the **^** arrow next to the clock; drag it onto the taskbar to keep it in view. Double-clicking `PriceLogger.bat` again stops the running copy, after any log in progress finishes, and starts a fresh one. It runs with no console window, even where Windows Terminal is the default terminal (it starts PowerShell through Windows' headless console host). If it ever closes on its own, the reason is in `%USERPROFILE%\.fga_price_logger_tray_error.txt`.
4. Keep the TSM Desktop App running, and `/reload` in game (or log in) to load the newest `History.lua`.

In a Command Prompt, `PriceLogger.bat check` and `PriceLogger.bat log` do the same without the window. On other systems, run `python3 fga_price_logger.py` (it finds the WoW folder itself, or takes `--wow`; `--watch 30` keeps it running).

**Your history is kept through updates.** The logger's history lives in your user folder (`.fga_price_history.json`), not in the addon or `PriceLogger` folder, so replacing either never touches it. Each run keeps the last 10 versions of it, plus copies of the addon's in-game history (WoW rewrites that at every logout), in `.fga_price_history_backups/` next to it. If the file is damaged, or was saved by a newer logger, it is left untouched and nothing is logged until you fix it; the message says how. Reinstalling the addon puts back an empty `History.lua`, which the logger rewrites in full on its next run. In game, updates of the addon upgrade the saved history instead of clearing it; only `/fga timing reset` deletes it, for the current realm.

Limits: it only learns while your PC is on and the TSM Desktop App is syncing; times are your PC's local time; each item needs 14 snapshots over 7 days before it shows a pattern, and patterns under 3% are treated as noise. Weekly events (raid resets, holidays) show up as weekday patterns, so a holiday week can skew them.

### Commands

- `/fga` (or `/goldassistant`): open or close the window.
- `/fga level`: the three cheapest skill-ups for the open profession, in chat.
- `/fga scan`: the five most profitable crafts for the open profession, in chat.
- `/fga strategy`: switch to the next strategy.
- `/fga timing`: the usual cheapest and priciest times across all items, and what right now usually means. `/fga timing reset` clears the in-game history for this realm.
- `/fga help`: the in-game instructions.
