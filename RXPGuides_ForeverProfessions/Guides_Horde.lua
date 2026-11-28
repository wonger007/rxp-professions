-- Auto-generated from guides/horde/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Horde" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/horde/00_Camping_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Camping
#guideKind profession
<< Horde
#name Camping & Camp Items (H)
#displayname Camping & Campfire Kits

step
    .goto Orgrimmar,57.4,54.0,-1
    .goto Thunder Bluff,50.7,53.1,-1
    .goto Undercity,62.1,44.9,-1
    >>Learn Apprentice Cooking from any Cooking trainer — it teaches |cRXP_LOOT_Basic Campfire Kit|r (holds 3 camp items) at skill 1
    *Buy Simple Wood (4470) and Flint and Tinder (4471) from the nearby Cooking/Trade Supply vendor (Xen'to / Naal Mistrunner / Ronald Burch)
    *Tip: craft a stack of Basic Campfire Kits (279981) and leave Flint and Tinder in your bank
    .buy 4470,5 >>Buy Simple Wood
    .buy 4471,1 >>Buy Flint and Tinder
    .maxskill cooking,75 >>Learn Apprentice Cooking (unlocks Basic Campfire Kit)
step
    .goto The Barrens,46.0,36.0
    >>Upgrade Campfire Kits (optional):
    *Journeyman Campfire Kit (Cooking 90, holds 5 items): Blueprint: Journeyman Campfire (273087) drops from Lord Serpentis in Wailing Caverns
    *Expert Campfire Kit (learn at Cooking 200, use at 220, holds 10 items): Blueprint: Expert Campfire (273101) drops from Slavecrusher Grox in Krol'dok Stronghold
    *How Camping works: place a campfire, place your profession's camp item (1h cooldown), and /sit for 1 minute to gain 1h Camp Benefits
    +Click Next once you've reviewed Campfire Kit upgrades
step
    .goto Orgrimmar,57.4,54.0
    >>Tier 1 Camp Items (learned from your profession trainer at skill 20):
    *Alchemy: Mana Well (MP5) | Blacksmithing: Sharpening Wheel (Str) | Enchanting: Enchanted Lute (Armor/Stats/Res)
    *Engineering: Reagent Bot (vendor) | Leatherworking: Camp Tent (5% rested XP/hr) | Tailoring: Faction Banner (Spirit)
    *Herbalism: Incense Candle (Int) | Mining: Lodestone (Melee AP) | Skinning: Camp Chair (+2% crit)
    *First Aid: First Aid Kit (Stamina) | Fishing: Fish Bowl (+8% all stats)
    +Click Next for Tier 2 & Tier 3 Crafting Station blueprints
step
    .goto Orgrimmar,57.4,54.0
    >>Key Crafting Station Blueprints (can also buy stations on the AH or use another player's camp):
    *Alchemy: Fermenter (140, Rath'mael, Ruins of Lordaeron) / Alchemy Lab (300, Ras Frostwhisper, Scholomance)
    *Blacksmithing: Anvil (140, Gilnid, Deadmines) / Master Forge (300, Golem Lord Argelmach, BRD)
    *Enchanting: Arcane Salvager (140, Shade of the Archmage, Dalaran) / Arcane Forge (300, Nanaya, Shaper's Terrace)
    *Engineering: Repair Bot (140, Sneed, Deadmines) / Anarchist's Workbench (300, Ezra Grimm, Stratholme)
    *Leatherworking: Tanning Rack (125, Razorclaw, SFK) / Sewing Machine (300, Vectus, Scholomance)
    *Tailoring: Spinning Wheel (140, Unstable Sentinel, Dalaran) / Loom (300, Baroness Anastari, Stratholme)
    *Mining: Molten Foundry (300, Ambassador Flamelash, BRD) | Cooking: Iron Oven (300, Quartermaster Zigris, LBRS)
    +Finish Camping reference
]])

-- Source: guides/horde/00_Library_Books_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Library Books
#guideKind profession
<< Horde
#name Library Book Locator (H)
#displayname Library Book Locator (40 Unique Books)

-- Deduplicated list of all 40 unique WoW: Forever Library Books (redundant spawns such as
-- Rumi of Gnomeregan in Loch Modan 35.6, 48.9 are omitted in favor of the easier single spawn).
-- Turn in books to Owen Thadd in Undercity (74.0, 32.5) for XP, silver, and milestone rewards:
-- 10 books (78150), 20 books (79536), 25 books (82208), 30+ books (84394).

-- ============================================================================
-- Kalimdor (14 Unique Books — North to South)
-- ============================================================================

step
    .goto Winterspring,60.7,37.7
    >>Loot |cRXP_LOOT_Ka-Boom!|r (228136) in Everlook, Winterspring
    +Book 1/40: Ka-Boom!
step
    .goto Felwood,65.2,3.3
    >>Loot |cRXP_LOOT_Northern Kalimdor - A Comprehensive Guide|r (228134) inside the Timbermaw Hold tunnel (halfway through, at the north end of Felwood)
    +Book 2/40: Northern Kalimdor - A Comprehensive Guide
step
    .goto Darkshore,59.6,22.2
    >>Loot |cRXP_LOOT_Nar'thalas Almanac, Vol. 74|r (Scrolls) in the Ruins of Mathystra, Darkshore — head down the stairs before reaching the flooded bottom floor
    +Book 3/40: Nar'thalas Almanac, Vol. 74
step
    .goto Azshara,20.7,62.0
    >>Loot |cRXP_LOOT_Everyday Etiquette|r (Book) in Azshara — north of the flight path, just before the ruins
    +Book 4/40: Everyday Etiquette
step
    .goto Orgrimmar,38.7,78.4
    >>Loot |cRXP_LOOT_The Lessons of Ta'zo|r (207972) in the Cleft of Shadow / Valley of Spirits area in Orgrimmar
    +Book 5/40: The Lessons of Ta'zo
step
    .goto The Barrens,56.3,8.8
    >>Loot |cRXP_LOOT_Arcanic Systems Manual|r (Manual) at the Sludge Fen Oil Rig in northern Barrens — in the control room at the very top of the rig
    +Book 6/40: Arcanic Systems Manual
step
    .goto The Barrens,62.7,36.3
    >>Loot |cRXP_LOOT_Baxtan: On Destructive Magics|r (Goblin Tome) in Ratchet — inside the Engineering building near Gazlowe, on the table behind the Flight Master
    +Book 7/40: Baxtan: On Destructive Magics
step
    .goto The Barrens,46.0,36.5
    >>Enter the Cavern of Mists (Wailing Caverns cave, do NOT enter the dungeon portal) and loot |cRXP_LOOT_Secrets of the Dreamers|r (Scrolls) in the final room (cave coords 52.8, 54.7)
    +Book 8/40: Secrets of the Dreamers
step
    .goto Stonetalon Mountains,74.4,85.7
    >>Loot |cRXP_LOOT_Fury of the Land|r (Scrolls) at Grimtotem Post in Stonetalon Mountains — on a barrel inside a tent on the eastern side next to the large totem
    +Book 9/40: Fury of the Land
step
    .goto Desolace,55.1,26.2
    >>Loot |cRXP_LOOT_Demons and You|r (Mysterious Book) at Thunder Axe Fortress in Desolace — inside the large inner-ring building next to the escort quest
    +Book 10/40: Demons and You
step
    .goto Dustwallow Marsh,57.2,20.8
    >>Loot |cRXP_LOOT_RwlRwlRwlRwl!|r (Waterlogged Book) by the furnace in the middle of the murloc camp in northern Dustwallow Marsh
    +Book 11/40: RwlRwlRwlRwl!
step
    .goto Feralas,50.6,15.7
    >>Loot |cRXP_LOOT_The Liminal and the Arcane|r (220347, Book) in northern Feralas
    +Book 12/40: The Liminal and the Arcane
step
    .goto Thousand Needles,34.4,40.1
    >>Take the path up starting at 31.9, 38.5 and loot |cRXP_LOOT_Geomancy: The Stone-Cold Truth|r (Scrolls) in Thousand Needles
    +Book 13/40: Geomancy: The Stone-Cold Truth
step
    .goto Tanaris,72.7,47.8
    >>Loot |cRXP_LOOT_Legends of the Tidesages|r (Book) in Lost Rigger Cove, Tanaris — on a bookshelf inside the middle of the three main pirate buildings
    +Book 14/40: Legends of the Tidesages

-- ============================================================================
-- Eastern Kingdoms (26 Unique Books — North to South)
-- ============================================================================

step
    .goto Tirisfal Glades,59.4,52.3
    >>Loot |cRXP_LOOT_The Apothecary's Metaphysical Primer|r (Apothecary Society Primer) in Brill — on the Alchemy Shop shelf as you enter
    +Book 15/40: The Apothecary's Metaphysical Primer
step
    .goto Silverpine Forest,43.4,41.2
    >>Loot |cRXP_LOOT_Ataeric: On Arcane Curiosities|r (210177) in The Sepulcher, Silverpine Forest
    +Book 16/40: Ataeric: On Arcane Curiosities
step
    .goto Silverpine Forest,63.5,63.1
    >>Loot |cRXP_LOOT_The Dalaran Digest, Vol. 23|r (Dalaran Digest) in southern Silverpine Forest (Ambermill / Dalaran outskirts)
    +Book 17/40: The Dalaran Digest, Vol. 23
step
    .goto Western Plaguelands,38.3,54.6
    >>Loot |cRXP_LOOT_Undead Potatoes|r (228132) inside the farmhouse in Western Plaguelands (guarded by mobs)
    +Book 18/40: Undead Potatoes
step
    .goto Western Plaguelands,69.4,72.8
    >>Loot |cRXP_LOOT_Necromancy 101|r (228141) in southeastern Western Plaguelands (no enemies nearby)
    +Book 19/40: Necromancy 101
step
    .goto Eastern Plaguelands,31.3,21.0
    >>Loot |cRXP_LOOT_Scourge: Undead Menace or Misunderstood?|r (228140) on the zone side of the bridge in front of Stratholme in Eastern Plaguelands
    +Book 20/40: Scourge: Undead Menace or Misunderstood?
step
    .goto Eastern Plaguelands,47.3,42.3
    >>Loot |cRXP_LOOT_The Knight and the Lady|r in central Eastern Plaguelands (watch for patrolling bats)
    +Book 21/40: The Knight and the Lady
step
    .goto Eastern Plaguelands,71.8,48.2
    >>Loot |cRXP_LOOT_A Study of the Light|r inside Light's Hope Chapel, Eastern Plaguelands
    +Book 22/40: A Study of the Light
step
    .goto Alterac Mountains,48.4,57.6
    >>Loot |cRXP_LOOT_Defensive Magics 101|r (Manual) in Alterac Mountains (guarded by a level 40 Ogre)
    +Book 23/40: Defensive Magics 101
step
    .goto The Hinterlands,36.0,72.8
    >>Loot |cRXP_LOOT_Venomous Journeys|r (Book) in southern The Hinterlands
    +Book 24/40: Venomous Journeys
step
    .goto Arathi Highlands,73.6,65.2
    >>Loot |cRXP_LOOT_A Web of Lies: Debunking Myths and Legends|r (Scrolls) in southeastern Arathi Highlands
    +Book 25/40: A Web of Lies: Debunking Myths and Legends
step
    .goto Wetlands,33.6,47.9
    >>Loot |cRXP_LOOT_Goaz Scrolls|r (Scrolls) at Whelgar's Excavation Site in Wetlands — hug the right-hand side into the lower pit, on a crate at the end
    +Book 26/40: Goaz Scrolls
step
    .goto Loch Modan,77.4,14.0
    >>Loot |cRXP_LOOT_Runes of the Sorcerer-Kings|r (Scrolls) in northeastern Loch Modan — inside the Ogre cave on the left path with two Ogres
    +Book 27/40: Runes of the Sorcerer-Kings
step
    .goto Ironforge,75.7,10.5
    >>Loot |cRXP_LOOT_Archmage Antonidas: The Unabridged Autobiography|r (Library Book) on the center research table in Ironforge's Hall of Explorers (hostile Alliance city — stealth/corpse-run or skip if you already have enough books)
    +Book 28/40: Archmage Antonidas: The Unabridged Autobiography
step
    .goto Searing Gorge,37.8,49.3
    >>Loot |cRXP_LOOT_A Mind of Metal|r (Book) inside a tent with a Dark Iron Dwarf in Searing Gorge
    +Book 29/40: A Mind of Metal
step
    .goto Badlands,56.7,39.9
    >>Loot |cRXP_LOOT_Mummies: A Guide to the Unsavory Undead|r (Scrolls) in Badlands — climb up the hill past the two dwarves' camp
    +Book 30/40: Mummies: A Guide to the Unsavory Undead
step
    .goto Burning Steppes,29.0,28.9
    >>Enter Blackrock Mountain from Burning Steppes and loot |cRXP_LOOT_Stonewrought Design|r (Book) at the tomb near the summoning stone next to Franclorn Forgewright
    +Book 31/40: Stonewrought Design
step
    .goto Burning Steppes,29.6,28.2
    >>Inside Blackrock Mountain, head past Lothos Riftwaker (MC entrance NPC) and loot |cRXP_LOOT_Magma or Lava?|r just before the mobs
    +Book 32/40: Magma or Lava?
step
    .goto Elwynn Forest,65.4,70.1
    >>Loot |cRXP_LOOT_Archmage Theocritus' Research Journal|r (Library Book) on the 3rd-floor table inside the Tower of Azora in Elwynn Forest
    +Book 33/40: Archmage Theocritus' Research Journal
step
    .goto Westfall,52.7,53.8
    >>Loot |cRXP_LOOT_Rumi of Gnomeregan: The Collected Works|r (Gnomish Tome) behind the innkeeper in Sentinel Hill Inn, Westfall
    *Note: Do NOT also farm the redundant spawn in Loch Modan (35.6, 48.9) — it is the exact same book and only counts once
    +Book 34/40: Rumi of Gnomeregan: The Collected Works
step
    .goto Westfall,45.4,70.5
    >>Loot |cRXP_LOOT_Bewitchments and Glamours|r (Spellbook) in Moonbrook, Westfall — inside the first house on the east side
    +Book 35/40: Bewitchments and Glamours
step
    .goto Duskwood,16.6,28.5
    >>Loot |cRXP_LOOT_Crimes Against Anatomy|r (Spellbook) inside Raven Hill Crypt, Duskwood — take the westernmost crypt entrance and follow the stairs all the way down
    +Book 36/40: Crimes Against Anatomy
step
    .goto Swamp of Sorrows,61.4,22.4
    >>Loot |cRXP_LOOT_A Luddite's Guide to Caring for Your Demonic Pet|r (215824) in northern Swamp of Sorrows
    +Book 37/40: A Luddite's Guide to Caring for Your Demonic Pet
step
    .goto Swamp of Sorrows,70.0,51.0
    >>Loot |cRXP_LOOT_Sanguine Sorcery|r (Book) at the Temple of Atal'Hakkar in Swamp of Sorrows — climb to the top level on the back side of the temple
    +Book 38/40: Sanguine Sorcery
step
    .goto Blasted Lands,55.4,32.2
    >>Loot |cRXP_LOOT_Conjurer's Codex|r (Book) in Blasted Lands
    +Book 39/40: Conjurer's Codex
step
    .goto Stranglethorn Vale,41.4,50.9
    >>Take the path at 37.1, 48.8 and loot |cRXP_LOOT_Basilisks: Should Petrification be Feared?|r (Research Notes) on the large table outside the basilisk cave in Stranglethorn Vale
    +Book 40/40: Basilisks: Should Petrification be Feared?

-- ============================================================================
-- Turn In & Milestone Rewards
-- ============================================================================

step
    .goto Undercity,74.0,32.5
    >>Talk to |cRXP_FRIENDLY_Owen Thadd::211022|r in the inner ring of the Magic Quarter, Undercity to turn in all your Library Books and claim milestone rewards:
    *10 Books: Friend of the Library (78150) — Scholarly Pendant / Erudite's Amulet
    *20 Books: Greater Friend of the Library (79536) — Field Researcher's Loop / Philanthropist's Ring
    *25 Books: Greater Friend of the Library (82208) — Truthseeker's Bow / Crest of Elucidation / Researcher's Night Light
    *30+ Books: Greater Friend of the Library (84394) — Antique Bulwark / Museum Keeper's Chain / Artifact Seeker's Pendant
    .target Owen Thadd::211022
    +Finish turning in Library Books to Owen Thadd
]])

-- Source: guides/horde/01-300_Alchemy_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Alchemy
#guideKind profession
<< Horde
#name 1-300 Alchemy (H)
#displayname 1-300 Alchemy

step
    .goto Orgrimmar,56.6,33.4,-1
    .goto Undercity,47.8,73.4,-1
    .goto Thunder Bluff,46.8,33.6,-1
    >>Talk to |cRXP_FRIENDLY_Whuut|r (Orgrimmar), |cRXP_FRIENDLY_Doctor Martin Felben|r (Undercity), or |cRXP_FRIENDLY_Kray|r (Thunder Bluff)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Shopping list (1-150): 82 Peacebloom, 55 Silverleaf, 50 Mageroyal, 54 Earthroot, 60 Briarthorn, 10 Stranglekelp, 40 Firefin Snapper, 155 Empty Vial
    .maxskill alchemy,75 >>Learn Apprentice Alchemy
    .target Whuut
    .target Doctor Martin Felben
    .target Kray
    .skill alchemy,66,1
step
    .goto Orgrimmar,56.6,33.4,-1
    .goto Undercity,47.8,73.4,-1
    .goto Thunder Bluff,46.8,33.6,-1
    >>Buy |cRXP_LOOT_Empty Vials|r from the nearby Alchemy Supply vendor and craft:
    *1-11: 10x Elixir of Minor Force (10 Silverleaf, 10 Empty Vial)
    *11-56: 45x Elixir of Minor Defense (45 Silverleaf, 45 Peacebloom, 45 Empty Vial)
    *56-66: 10x Minor Mana Potion (10 Mageroyal, 10 Peacebloom, 10 Empty Vial)
    .skill alchemy,66 >>Level Alchemy to 66
step
    .goto Orgrimmar,56.6,33.4,-1
    .goto Undercity,47.8,73.4,-1
    .goto Thunder Bluff,46.8,33.6,-1
    >>Talk to |cRXP_FRIENDLY_Yelmak|r (Orgrimmar), |cRXP_FRIENDLY_Doctor Marsh|r (Undercity), or |cRXP_FRIENDLY_Bena Winterhoof|r (Thunder Bluff) (requires level 10, 5s)
    .maxskill alchemy,150 >>Learn Journeyman Alchemy
    .target Yelmak
    .target Doctor Marsh
    .target Bena Winterhoof
    .skill alchemy,150,1
step
    .goto Orgrimmar,56.6,33.4,-1
    .goto Undercity,47.8,73.4,-1
    .goto Thunder Bluff,46.8,33.6,-1
    >>Craft through Journeyman Alchemy:
    *66-90: 27x Elixir of Minor Fortitude (54 Earthroot, 27 Peacebloom, 27 Empty Vial) — or 24x Rage Potion if cheaper
    *90-120: 30x Elixir of Wisdom (30 Mageroyal, 60 Briarthorn, 30 Empty Vial)
    *120-130: 10x Lesser Mana Potion (10 Mageroyal, 10 Stranglekelp, 10 Empty Vial)
    *130-150: 20x Fire Oil (40 Firefin Snapper, 20 Empty Vial) — keep 32 Fire Oil for 150-166
    .skill alchemy,150 >>Level Alchemy to 150
step
    .goto Undercity,47.8,73.4,-1
    .goto Felwood,44.0,55.0,-1
    >>Talk to |cRXP_FRIENDLY_Doctor Herbert Halsey|r in Undercity (or |cRXP_FRIENDLY_Master Mycologist Shurome|r in Felwood, who teaches both Expert & Artisan) (requires level 20, 50s)
    *Shopping list (150-225): 71 Stranglekelp, 51 Kingsblood, 36 Liferoot, 90 Leaded Vial
    .maxskill alchemy,225 >>Learn Expert Alchemy
    .target Doctor Herbert Halsey
    .target Master Mycologist Shurome
    .skill alchemy,195,1
step
    .goto Undercity,47.8,73.4,-1
    .goto Felwood,44.0,55.0,-1
    >>Craft Expert Alchemy recipes:
    *150-166: 16x Elixir of Fire Power (32 Fire Oil, 16 Kingsblood, 16 Leaded Vial)
    *166-195: 35x Mana Potion (35 Stranglekelp, 35 Kingsblood, 35 Leaded Vial)
    .skill alchemy,195 >>Level Alchemy to 195
step
    .goto Tanaris,50.8,27.0,-1
    .goto Stranglethorn Vale,28.1,76.3,-1
    .goto Feralas,76.1,43.3,-1
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r in Gadgetzan, Tanaris (or |cRXP_FRIENDLY_Glyx Brewright|r in Booty Bay / |cRXP_FRIENDLY_Bronk|r in Camp Mojache if under level 35)
    *At Pestlezugg (level 35+): also buy Recipe: Philosopher's Stone (9303) and Recipe: Transmute Arcanite (12958, learn at 275)
    .buy 6057,1 >>Buy Recipe: Nature Protection Potion (BoP)
    +Buy (or already know) Recipe: Nature Protection Potion
    .target Alchemist Pestlezugg
    .target Glyx Brewright
    .target Bronk
    .skill alchemy,225,1
step
    .goto Tanaris,50.8,27.0
    >>Craft 36x Nature Protection Potion (36 Liferoot, 36 Stranglekelp, 36 Leaded Vial)
    .use 6057
    .skill alchemy,225 >>Level Alchemy to 225
step
    .goto Swamp of Sorrows,48.5,55.8,-1
    .goto Felwood,44.0,55.0,-1
    >>Talk to |cRXP_FRIENDLY_Rogvar|r in Stonard, Swamp of Sorrows (or |cRXP_FRIENDLY_Master Mycologist Shurome|r in Felwood) (requires level 35, 5g)
    *Shopping list (225-300): 26 Liferoot, 26 Stranglekelp, 25 Khadgar's Whisker, 44 Sungrass, 25 Blindweed, 47 Stonescale Eel, 75 Leaded Vial, 70 Crystal Vial
    .maxskill alchemy,300 >>Learn Artisan Alchemy
    .target Rogvar
    .target Master Mycologist Shurome
step
    .goto Swamp of Sorrows,48.5,55.8,-1
    .goto Felwood,44.0,55.0,-1
    >>Craft through Artisan Alchemy:
    *225-235: 26x Nature Protection Potion (26 Liferoot, 26 Stranglekelp, 26 Leaded Vial) — optional: craft Philosopher's Stone for transmutes
    *235-250: 15x Elixir of Greater Intellect (15 Blindweed, 15 Khadgar's Whisker, 15 Crystal Vial)
    *250-260: 47x Stonescale Oil (47 Stonescale Eel, 47 Leaded Vial) — keep all 94 oils (or skip and make 21 more Elixirs of Greater Intellect)
    *260-265: 10x Elixir of Greater Intellect (10 Blindweed, 10 Khadgar's Whisker, 10 Crystal Vial)
    .skill alchemy,265 >>Level Alchemy to 265
step
    .goto Orgrimmar,56.1,34.4
    >>Talk to |cRXP_FRIENDLY_Kor'geld|r in Orgrimmar and buy |cRXP_LOOT_Recipe: Elixir of Superior Defense|r (teaches Elixir of Greater Defense)
    *Alternative if you skipped Stonescale Oil: buy Recipe: Superior Mana Potion (13477) from Algernon in Undercity
    .buy 13478,1 >>Buy Recipe: Elixir of Superior Defense
    +Buy (or already know) Recipe: Elixir of Superior Defense
    .target Kor'geld
    .skill alchemy,300,1
step
    .goto Orgrimmar,56.1,34.4
    >>Craft 44x Elixir of Greater Defense (88 Stonescale Oil, 44 Sungrass, 44 Crystal Vial) — learn |cRXP_LOOT_Recipe: Transmute Arcanite|r at 275 if you bought it
    .use 13478
    .skill alchemy,300 >>Level Alchemy to 300
]])

-- Source: guides/horde/01-300_Blacksmithing_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Blacksmithing
#guideKind profession
<< Horde
#name 1-300 Blacksmithing (H)
#displayname 1-300 Blacksmithing

step
    .goto Orgrimmar,81.4,23.2,-1
    .goto Undercity,61.6,29.4,-1
    .goto Thunder Bluff,39.4,55.4,-1
    >>Talk to |cRXP_FRIENDLY_Ug'thok|r (Orgrimmar), |cRXP_FRIENDLY_Basil Frye|r (Undercity), or |cRXP_FRIENDLY_Thrag Stonehoof|r (Thunder Bluff)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Buy a Blacksmith Hammer (5956) from the nearby Blacksmithing Supply vendor (Sumi / Samuel Van Brunt / Taur Stonehoof)
    *Shopping list (1-140): 198 Rough Stone, 14 Silver Bar, 120 Coarse Stone, 258 Bronze Bar, 90 Heavy Stone
    .buy 5956,1 >>Buy a Blacksmith Hammer
    .collect 5956,1 >>Have a Blacksmith Hammer
    .maxskill blacksmithing,75 >>Learn Apprentice Blacksmithing
    .target Ug'thok
    .target Basil Frye
    .target Thrag Stonehoof
    .skill blacksmithing,75,1
step
    .goto Orgrimmar,81.4,23.2,-1
    .goto Undercity,61.6,29.4,-1
    .goto Thunder Bluff,39.4,55.4,-1
    >>Craft Apprentice Blacksmithing recipes:
    *1-25: 30x Rough Sharpening Stone (30 Rough Stone)
    *25-75: 84x Rough Grinding Stone (168 Rough Stone)
    .skill blacksmithing,75 >>Level Blacksmithing to 75
step
    .goto Orgrimmar,80.0,24.0,-1
    .goto Undercity,61.2,29.8,-1
    .goto Thunder Bluff,39.4,55.4,-1
    >>Talk to |cRXP_FRIENDLY_Snarl|r (Orgrimmar), |cRXP_FRIENDLY_James Van Brunt|r (Undercity), or |cRXP_FRIENDLY_Karn Stonehoof|r (Thunder Bluff) (requires level 10, 5s)
    .maxskill blacksmithing,150 >>Learn Journeyman Blacksmithing
    .target Snarl
    .target James Van Brunt
    .target Karn Stonehoof
    .skill blacksmithing,140,1
step
    .goto Orgrimmar,80.0,24.0,-1
    .goto Undercity,61.2,29.8,-1
    .goto Thunder Bluff,39.4,55.4,-1
    >>Craft Journeyman Blacksmithing recipes:
    *75-84: 60x Coarse Grinding Stone (120 Coarse Stone) — keep all 60
    *84-95: 11x Rough Bronze Leggings (66 Bronze Bar)
    *95-100: 5x Patterned Bronze Bracers (25 Bronze Bar, 10 Coarse Grinding Stone)
    *100-115: 30x Heavy Grinding Stone (90 Heavy Stone) — keep all 30 for 185
    *115-126: 11x Patterned Bronze Bracers (55 Bronze Bar, 22 Coarse Grinding Stone)
    *126-140: 14x Silvered Bronze Gauntlets (112 Bronze Bar, 14 Silver Bar, 28 Coarse Grinding Stone) — alt: 14x Bronze Warhammer
    .skill blacksmithing,140 >>Level Blacksmithing to 140
step
    .goto Orgrimmar,82.0,23.2
    >>Talk to |cRXP_FRIENDLY_Saru Steelfury|r in Orgrimmar (requires level 20, 50s)
    *Buy 40 Green Dye (2605) from Tamar in Orgrimmar
    *Shopping list (140-210): 240 Iron Bar, 40 Green Dye, 60 Solid Stone, 75 Steel Bar, 204 Mithril Bar
    .maxskill blacksmithing,225 >>Learn Expert Blacksmithing
    .target Saru Steelfury
    .skill blacksmithing,210,1
step
    .goto Orgrimmar,82.0,23.2
    >>Craft Expert Blacksmithing recipes:
    *140-175: 40x Green Iron Bracers (240 Iron Bar, 40 Green Dye)
    *175-180: 8x Solid Grinding Stone (32 Solid Stone) — keep (if you have Plans: Mithril Spurs, craft 129 total to 185 and skip next)
    *180-185: 28x Solid Sharpening Stone (28 Solid Stone)
    *185-195: 15x Golden Scale Bracers (75 Steel Bar, 30 Heavy Grinding Stone)
    *195-210: 17x Mithril Plate Pants (204 Mithril Bar)
    .skill blacksmithing,210 >>Level Blacksmithing to 210
step
    .goto Stranglethorn Vale,29.0,75.5
    >>Talk to |cRXP_FRIENDLY_Brikk Keencraft|r in Booty Bay, Stranglethorn Vale (requires level 35, 5g)
    *Tip: Buy Plans: Mithril Spurs (7989) on the AH if affordable — saves ~130 Thorium Bar and ~150 Mithril Bar
    .maxskill blacksmithing,300 >>Learn Artisan Blacksmithing
    .target Brikk Keencraft
step
    .goto Stranglethorn Vale,29.0,75.5
    >>Craft from 210 to 245 (with Plans: Mithril Spurs — or Heavy Mithril path):
    *Mithril Spurs path: 210-225: 15x Mithril Spurs; 225-235: 16x Dense Sharpening Stone (16 Dense Stone); 235-245: 28x Mithril Spurs
    *Heavy Mithril path: 210-215: 6x Heavy Mithril Axe; 215-225: 10x Mithril Coif; 225-235: 16x Dense Sharpening Stone; 235-240: 11x Heavy Mithril Boots; 240-245: 5x Imperial Plate Belt
    .skill blacksmithing,245 >>Level Blacksmithing to 245
step
    .goto Tanaris,51.4,28.7
    >>Talk to |cRXP_FRIENDLY_Derotain Mudsipper::14567|r in Gadgetzan, Tanaris (level 50+)
    *Complete A Blue Light Bargain (7652) then Imperial Plate Bracer (7655, 20 Thorium Bar) — bring 40+ Thorium Bar if also getting Belt/Boots/Leggings
    .accept 7652 >>Accept A Blue Light Bargain
    .turnin 7652 >>Turn in A Blue Light Bargain
    .accept 7655 >>Accept Imperial Plate Bracer
    .turnin 7655 >>Turn in Imperial Plate Bracer
    .target Derotain Mudsipper::14567
    .skill blacksmithing,270,1
step
    .goto Tanaris,51.4,28.7
    >>Craft 27x Imperial Plate Bracers (540 Thorium Bar, 27 Star Ruby) from 245 to 270
    *Alt: Thorium Belt (245-255) or dungeon-drop Officer's Gloves (250-255)
    .skill blacksmithing,270 >>Level Blacksmithing to 270
step
    .goto Tanaris,51.4,28.7
    >>Craft from 270 to 300 using whichever plans are cheapest on your realm:
    *Option A (cheapest with AH plans): 22x Radiant Boots (270-290) + 10x Radiant Leggings (290-300) — 508 Thorium Bar, 128 Heart of Fire
    *Option B (Thorium Leggings plan): 8-11x Imperial Plate Bracers (270-275) + 27x Thorium Leggings (275-300)
    *Option C (no AH plans, quest recipes from Derotain Mudsipper): 20x Imperial Plate Boots (270-290) + 10x Imperial Plate Leggings (290-300)
    .skill blacksmithing,300 >>Level Blacksmithing to 300
]])

-- Source: guides/horde/01-300_Cooking_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Cooking
#guideKind profession
<< Horde
#name 1-300 Cooking (H)
#displayname 1-300 Cooking (Standalone)

step
    .goto Thunder Bluff,50.7,53.1,-1
    .goto Undercity,62.1,44.9,-1
    .goto Orgrimmar,57.4,54.0,-1
    >>Talk to |cRXP_FRIENDLY_Aska Mistrunner|r (Thunder Bluff), |cRXP_FRIENDLY_Eunice Burch|r (Undercity), or |cRXP_FRIENDLY_Zamja|r (Orgrimmar)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Shopping list (1-225): 55 Raw Brilliant Smallfish (or Slitherskin Mackerel), 55 Raw Longjaw Mud Snapper (or Rainbow Fin Albacore), 53 Raw Bristle Whisker Catfish, 28 Tangy Clam Meat, 55 Raptor Flesh (or Raw Mithril Head Trout)
    *Shopping list (225-300): 12 Giant Egg, 10 Zesty Clam Meat, 20 Alterac Swiss, 72 Raw Spotted Yellowtail (or Raw Redgill), 18 Raw Nightfin Snapper, 18 Refreshing Spring Water
    .maxskill cooking,75 >>Learn Apprentice Cooking
    .target Aska Mistrunner
    .target Eunice Burch
    .target Zamja
    .skill cooking,50,1
step
    .goto Thunder Bluff,51.0,52.5,-1
    .goto Undercity,62.3,43.1,-1
    >>Buy |cRXP_LOOT_Recipe: Brilliant Smallfish|r (6325, Sewa Mistrunner / Lizbeth Cromwell), |cRXP_LOOT_Recipe: Longjaw Mud Snapper|r (6328), and |cRXP_LOOT_Recipe: Bristle Whisker Catfish|r (6330, Naal Mistrunner / Ronald Burch)
    *Cook 55x Brilliant Smallfish (55 Raw Brilliant Smallfish) — or 55x Slitherskin Mackerel — until Cooking reaches 50
    .buy 6325,1 >>Buy Recipe: Brilliant Smallfish
    .buy 6328,1 >>Buy Recipe: Longjaw Mud Snapper
    .buy 6330,1 >>Buy Recipe: Bristle Whisker Catfish
    .use 6325
    .target Sewa Mistrunner
    .target Naal Mistrunner
    .target Lizbeth Cromwell
    .target Ronald Burch
    .skill cooking,50 >>Level Cooking to 50
step
    .goto Thunder Bluff,50.7,53.1,-1
    .goto Undercity,62.1,44.9,-1
    .goto Orgrimmar,57.4,54.0,-1
    >>Learn Journeyman Cooking (requires Cooking 50), then cook:
    *50-100: 55x Longjaw Mud Snapper (or 55x Rainbow Fin Albacore)
    *100-150: 53x Bristle Whisker Catfish (53 Raw Bristle Whisker Catfish)
    *Learn Goblin Deviled Clams from your trainer before leaving
    .maxskill cooking,150 >>Learn Journeyman Cooking
    .use 6328
    .use 6330
    .skill cooking,150 >>Level Cooking to 150
step
    .goto Desolace,26.2,69.8
    >>Talk to |cRXP_FRIENDLY_Wulan|r in Shadowprey Village, Desolace and buy/read |cRXP_LOOT_Expert Cookbook|r (requires Cooking 125)
    *Also buy 20 Alterac Swiss (8932) from Innkeeper Sikewa (24.1, 68.2) for the Artisan Cooking quest
    .buy 16072,1 >>Buy Expert Cookbook
    .use 16072
    .maxskill cooking,225 >>Learn Expert Cooking (cap 225)
    .target Wulan
    .skill cooking,175,1
step
    .goto Desolace,26.2,69.8
    >>Cook 28x Goblin Deviled Clams (28 Tangy Clam Meat, 28 Hot Spices) until Cooking reaches 175
    .skill cooking,175 >>Level Cooking to 175
step
    .goto Dustwallow Marsh,36.7,31.0,-1
    .goto Arathi Highlands,74.0,32.6,-1
    .goto Stranglethorn Vale,32.7,29.2,-1
    >>Buy |cRXP_LOOT_Recipe: Roast Raptor|r (BoP) from |cRXP_FRIENDLY_Ogg'marr|r (Brackenwall Village), |cRXP_FRIENDLY_Keena|r (Hammerfall), or |cRXP_FRIENDLY_Nerrist|r (Grom'gol) — alt: Recipe: Mithril Head Trout
    .buy 12228,1 >>Buy Recipe: Roast Raptor
    +Buy (or already know) Recipe: Roast Raptor
    .target Ogg'marr
    .target Keena
    .target Nerrist
    .skill cooking,225,1
step
    .goto Dustwallow Marsh,36.7,31.0
    >>Cook 55x Roast Raptor (55 Raptor Flesh, 55 Hot Spices) — or 55x Mithril Headed Trout — until Cooking reaches 225
    .use 12228
    .skill cooking,225 >>Level Cooking to 225
step
    .goto Tanaris,52.6,28.0
    >>Bring 12 Giant Egg, 10 Zesty Clam Meat, and 20 Alterac Swiss to |cRXP_FRIENDLY_Dirge Quikcleave|r in Gadgetzan, Tanaris (requires level 35 and Cooking 225)
    .accept 6610 >>Accept Clamlette Surprise
    .turnin 6610 >>Turn in Clamlette Surprise (unlocks Artisan Cooking, cap 300)
    .target Dirge Quikcleave
step
    .goto Tanaris,66.6,22.1
    >>Before leaving Tanaris, talk to |cRXP_FRIENDLY_Gikkix|r in Steamwheedle Port and buy |cRXP_LOOT_Recipe: Spotted Yellowtail|r and |cRXP_LOOT_Recipe: Nightfin Soup|r
    .buy 13939,1 >>Buy Recipe: Spotted Yellowtail
    .buy 13945,1 >>Buy Recipe: Nightfin Soup
    +Buy (or already know) Recipe: Spotted Yellowtail and Recipe: Nightfin Soup
    .target Gikkix
    .skill cooking,300,1
step
    .goto Tanaris,66.6,22.1
    >>Cook through Artisan Cooking:
    *225-285: 72x Spotted Yellowtail (72 Raw Spotted Yellowtail) — alt: 72x Filet of Redgill
    *285-300: 18x Nightfin Soup (18 Raw Nightfin Snapper, 18 Refreshing Spring Water) — alt: 69x Filet of Redgill
    .use 13939
    .use 13945
    .skill cooking,300 >>Level Cooking to 300
]])

-- Source: guides/horde/01-300_Enchanting_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Enchanting
#guideKind profession
<< Horde
#name 1-300 Enchanting (H)
#displayname 1-300 Enchanting

step
    .goto Orgrimmar,53.8,38.4,-1
    .goto Undercity,61.6,61.6,-1
    .goto Thunder Bluff,45.2,38.0,-1
    >>Talk to |cRXP_FRIENDLY_Jhag|r (Orgrimmar), |cRXP_FRIENDLY_Malcomb Wynn|r (Undercity), or |cRXP_FRIENDLY_Mot Dawnstrider|r (Thunder Bluff)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Buy 1 Copper Rod (6217) and 20 Mote of Magic (247786) from the nearby Enchanting Supply vendor
    *Shopping list (1-150): 256 Strange Dust (or 292 Lesser Magic Essence + 23 Simple Wood), 1 Silver Rod, 1 Shadowgem, 4 Lesser Magic Essence, 3 Strange Dust
    .buy 6217,1 >>Buy Copper Rod
    .buy 247786,20 >>Buy 20 Mote of Magic
    .maxskill enchanting,75 >>Learn Apprentice Enchanting
    .target Jhag
    .target Malcomb Wynn
    .target Mot Dawnstrider
    .skill enchanting,70,1
step
    .goto Orgrimmar,53.8,38.4,-1
    .goto Undercity,61.6,61.6,-1
    .goto Thunder Bluff,45.2,38.0,-1
    >>Craft Apprentice Enchanting recipes (disenchant any spare green gear first for free skillups up to 60):
    *1-2: 1x Runed Copper Rod (1 Copper Rod, 1 Mote of Magic)
    *2-21: 19x Enchant Bracer - Inferior Stamina (19 Mote of Magic)
    *21-70: 49x Enchant Chest - Inferior Stamina (49 Strange Dust) OR 49x Enchant Bracer - Minor Deflect (49 Lesser Magic Essence)
    .skill enchanting,70 >>Level Enchanting to 70
step
    .goto Orgrimmar,53.8,38.4,-1
    .goto Undercity,61.6,61.6,-1
    .goto Thunder Bluff,45.2,38.0,-1
    >>Talk to |cRXP_FRIENDLY_Godan|r (Orgrimmar), |cRXP_FRIENDLY_Lavinia Crowe|r (Undercity), or |cRXP_FRIENDLY_Teg Dawnstrider|r (Thunder Bluff) (requires level 10, 5s)
    *Also buy Formula: Minor Mana Oil (20752) and Formula: Lesser Wizard Oil (20753) from the Enchanting Supplies vendor before leaving
    .buy 20752,1 >>Buy Formula: Minor Mana Oil
    .buy 20753,1 >>Buy Formula: Lesser Wizard Oil
    .maxskill enchanting,150 >>Learn Journeyman Enchanting
    .target Godan
    .target Lavinia Crowe
    .target Teg Dawnstrider
    .skill enchanting,150,1
step
    .goto Orgrimmar,53.8,38.4,-1
    .goto Undercity,61.6,61.6,-1
    .goto Thunder Bluff,45.2,38.0,-1
    >>Craft Journeyman Enchanting (Strange Dust path — or Lesser Magic Essence path):
    *70-85: 21x Enchant Chest - Inferior Stamina (21 Strange Dust)
    *85-100: 15x Enchant Bracer - Minor Stamina (30 Strange Dust)
    *100-109: 9x Enchant Cloak - Minor Protection (18 Strange Dust)
    *109-110: 1x Runed Silver Rod (1 Silver Rod, 3 Strange Dust, 4 Lesser Magic Essence, 1 Shadowgem)
    *110-130: 29x Enchant Cloak - Minor Protection (58 Strange Dust)
    *130-150: 20x Enchant Boots - Minor Stamina (80 Strange Dust) — alt: 20x Enchant Bracer - Lesser Stamina (20 Soul Dust)
    .skill enchanting,150 >>Level Enchanting to 150
step
    .goto Stonetalon Mountains,49.2,57.2
    >>Talk to |cRXP_FRIENDLY_Hgarth|r in Sun Rock Retreat, Stonetalon Mountains (or Vanessa Sellers in Dalaran / Melanie Sable in Riverglades) (requires level 20, 50s)
    *Buy 32 Maple Seed (17034) + 50 Stranglethorn Seed (17035) from Jeeda and 45 Leaded Vial (3372) from Kulwia in Sun Rock Retreat
    .maxskill enchanting,225 >>Learn Expert Enchanting
    .target Hgarth
    .skill enchanting,225,1
step
    .goto Stonetalon Mountains,49.2,57.2
    >>Craft Expert Enchanting recipes:
    *150-151: 1x Runed Golden Rod (1 Golden Rod, 1 Iridescent Pearl, 1 Greater Astral Essence, 1 Soul Dust)
    *151-165: 16x Minor Mana Oil (16 Soul Dust, 32 Maple Seed, 16 Leaded Vial)
    *165-200: 44x Enchant Boots - Lesser Agility (44 Soul Dust) — alt at 185: 15x Enchant Bracer - Strength (15 Vision Dust)
    *200-201: 1x Runed Truesilver Rod (1 Truesilver Rod, 1 Black Pearl, 1 Greater Mystic Essence, 1 Vision Dust)
    *201-220: 25x Lesser Wizard Oil (25 Vision Dust, 50 Stranglethorn Seed, 25 Leaded Vial)
    *220-225: 5x Enchant Cloak - Greater Defense (5 Vision Dust)
    .use 20752
    .use 20753
    .skill enchanting,225 >>Level Enchanting to 225
step
    .goto Badlands,65.5,43.8
    >>Enter Uldaman (back entrance in Badlands, bring a group or level 60 helper, ~12g, and ~50 Vision Dust) and clear the mobs in |cRXP_FRIENDLY_Annora|r's room so she spawns (requires level 35)
    *|cRXP_WARN_Learn Artisan Enchanting AND craft to 250 inside Uldaman|r so you can learn all her 230-250 recipes before leaving!
    *225-250: 37x Enchant Gloves - Agility (37 Vision Dust)
    .maxskill enchanting,300 >>Learn Artisan Enchanting from Annora in Uldaman
    .skill enchanting,250 >>Level Enchanting to 250 next to Annora
    .target Annora
step
    .goto Silithus,52.0,39.0
    >>Talk to |cRXP_FRIENDLY_Kania|r (upstairs in the Cenarion Hold inn, Silithus) and buy both oil formulas; buy Crystal Vials (8925) from Mishta
    .buy 20754,1 >>Buy Formula: Lesser Mana Oil
    .buy 20755,1 >>Buy Formula: Wizard Oil
    +Buy (or already know) Formula: Lesser Mana Oil and Formula: Wizard Oil
    .target Kania
    .skill enchanting,270,1
step
    .goto Silithus,52.0,39.0
    >>Craft 26x Lesser Mana Oil (26 Dream Dust, 26 Purple Lotus, 26 Crystal Vial) — alt: 23x Enchant Bracer - Greater Strength
    .use 20754
    .skill enchanting,270 >>Level Enchanting to 270
step
    .goto Undercity,64.2,38.0
    >>Talk to |cRXP_FRIENDLY_Daniel Bartlett|r in Undercity and buy |cRXP_LOOT_Formula: Enchant Shield - Greater Stamina|r (BoP)
    .buy 16217,1 >>Buy Formula: Enchant Shield - Greater Stamina
    +Buy (or already know) Formula: Enchant Shield - Greater Stamina
    .target Daniel Bartlett
    .skill enchanting,299,1
step
    .goto Undercity,64.2,38.0
    >>Craft from 270 to 299:
    *270-275: 5x Enchant Shield - Greater Stamina (30 Dream Dust)
    *275-295: 26x Wizard Oil (78 Illusion Dust, 52 Firebloom, 26 Crystal Vial) — alt: 23x Enchant Shield - Greater Stamina
    *295-299: 8x Enchant Shield - Greater Stamina (48 Dream Dust)
    .use 16217
    .use 20755
    .skill enchanting,299 >>Level Enchanting to 299
step
    .goto Moonglade,48.3,40.1
    >>Talk to |cRXP_FRIENDLY_Lorelae Wintersong|r in Nighthaven, Moonglade and buy |cRXP_LOOT_Formula: Runed Arcanite Rod|r (BoP), then craft 1x Runed Arcanite Rod (1 Arcanite Rod, 1 Golden Pearl, 10 Illusion Dust, 4 Greater Eternal Essence, 4 Small Brilliant Shard, 2 Large Brilliant Shard)
    *Or craft 1 more Enchant Shield - Greater Stamina for 300 and make the rod later
    .buy 16243,1 >>Buy Formula: Runed Arcanite Rod
    .use 16243
    .target Lorelae Wintersong
    .skill enchanting,300 >>Level Enchanting to 300
]])

-- Source: guides/horde/01-300_Engineering_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Engineering
#guideKind profession
<< Horde
#name 1-300 Engineering (H)
#displayname 1-300 Engineering

step
    .goto Orgrimmar,75.8,25.2,-1
    .goto Undercity,76.0,74.2,-1
    >>Talk to |cRXP_FRIENDLY_Thund|r (Orgrimmar, recommended — Expert trainer is here too) or |cRXP_FRIENDLY_Graham Van Talen|r (Undercity)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Buy a Blacksmith Hammer (5956) from the nearby Engineering/Blacksmithing Supply vendor
    *Shopping list (1-150): 56 Rough Stone, 62 Copper Bar, 45 Linen Cloth, 51 Coarse Stone, 5 Silver Bar (or 30 Light Leather + 10 Tigerseye), 80 Bronze Bar, 25 Weak Flux, 10 Moss Agate, 40 Heavy Stone, 15 Wool Cloth
    .buy 5956,1 >>Buy a Blacksmith Hammer
    .collect 5956,1 >>Have a Blacksmith Hammer
    .maxskill engineering,75 >>Learn Apprentice Engineering
    .target Thund
    .target Graham Van Talen
    .skill engineering,56,1
step
    .goto Orgrimmar,75.8,25.2,-1
    .goto Undercity,76.0,74.2,-1
    >>Craft Apprentice Engineering recipes:
    *1-35: 56x Rough Blasting Powder (56 Rough Stone) — keep all
    *35-55: 28x Handful of Copper Bolts (28 Copper Bar) — keep all
    *55-56: 1x Arclight Spanner (6 Copper Bar) — keep this tool
    .skill engineering,56 >>Level Engineering to 56
step
    .goto Orgrimmar,75.8,25.2,-1
    .goto Undercity,76.0,74.2,-1
    >>Talk to |cRXP_FRIENDLY_Nogg|r (Orgrimmar) or |cRXP_FRIENDLY_Franklin Lloyd|r (Undercity) (requires level 10, 5s)
    .maxskill engineering,150 >>Learn Journeyman Engineering
    .target Nogg
    .target Franklin Lloyd
    .skill engineering,150,1
step
    .goto Orgrimmar,75.8,25.2,-1
    .goto Undercity,76.0,74.2,-1
    >>Craft Journeyman Engineering recipes (buy 25 Weak Flux from Engineering Supply vendor):
    *56-75: 28x Rough Copper Bomb (28 Copper Bar, 28 Handful of Copper Bolts, 56 Rough Blasting Powder, 28 Linen Cloth)
    *75-95: 51x Coarse Blasting Powder (51 Coarse Stone) — keep all
    *95-100: 17x Coarse Dynamite (51 Coarse Blasting Powder, 17 Linen Cloth)
    *100-105: 5x Silver Contact (5 Silver Bar) — alt: 5x Flying Tiger Goggles
    *105-125: 25x Bronze Tube (50 Bronze Bar, 25 Weak Flux) — keep 10
    *125-135: 10x Standard Scope (10 Bronze Tube, 10 Moss Agate)
    *135-150: 40x Heavy Blasting Powder (40 Heavy Stone) THEN 15x Whirring Bronze Gizmo (30 Bronze Bar, 15 Wool Cloth) — keep both
    .skill engineering,150 >>Level Engineering to 150
step
    .goto Orgrimmar,75.8,25.2
    >>Talk to |cRXP_FRIENDLY_Roxxik|r in Orgrimmar (requires level 20, 50s)
    *Shopping list (150-225): 30 Bronze Bar, 45 Wool Cloth, 15 Medium Leather, 4 Steel Bar, 122 Solid Stone, 75 Mithril Bar, 21 Mageweave Cloth, 3 Iron Bar, 3 Silk Cloth
    .maxskill engineering,225 >>Learn Expert Engineering
    .target Roxxik
    .skill engineering,200,1
step
    .goto Orgrimmar,75.8,25.2
    >>Craft Expert Engineering recipes:
    *150-160: 15x Bronze Framework (30 Bronze Bar, 15 Medium Leather, 15 Wool Cloth) — keep all
    *160-175: 15x Explosive Sheep (30 Heavy Blasting Powder, 15 Whirring Bronze Gizmo, 15 Bronze Framework, 30 Wool Cloth) — keep 5 if choosing Goblin
    *175-193: 61x Solid Blasting Powder (122 Solid Stone) — keep all
    *193-195: 1x Gyromatic Micro-Adjustor (4 Steel Bar, keep tool), then up to 3x Iron Grenade if needed
    *195-200: 6x Mithril Tube (18 Mithril Bar) — keep all 6 if choosing Gnomish
    .skill engineering,200 >>Level Engineering to 200
step
    .goto Orgrimmar,75.6,25.2
    >>Before leaving Orgrimmar, talk to |cRXP_FRIENDLY_Sovik|r and buy |cRXP_LOOT_Schematic: Thorium Widget|r (plus Schematic: Thorium Grenade 16041 if on a PvP ruleset)
    .buy 16042,1 >>Buy Schematic: Thorium Widget
    +Buy (or already know) Schematic: Thorium Widget
    .target Sovik
    .skill engineering,286,1
step
    .goto Tanaris,52.3,27.7
    >>Talk to |cRXP_FRIENDLY_Buzzek Bracketswing|r outside the inn in Gadgetzan, Tanaris (or |cRXP_FRIENDLY_Kaylaena Springwhisper::249235|r in Mount Hyjal) (requires level 35, 5g)
    *Shopping list (225-300): 84 Mithril Bar, 88 Dense Stone, 174 Thorium Bar, 28 Runecloth
    .maxskill engineering,300 >>Learn Artisan Engineering
    .target Buzzek Bracketswing
step
    .goto Tanaris,52.3,27.7
    >>Craft Artisan Engineering recipes:
    *200-215: 21x Unstable Trigger (21 Mithril Bar, 21 Mageweave Cloth, 21 Solid Blasting Powder) — keep 20
    *215-238: 40x Mithril Casing (120 Mithril Bar) — keep all 40
    *238-250: 20x Hi-Explosive Bomb (40 Mithril Casing, 20 Unstable Trigger, 40 Solid Blasting Powder)
    *250-260: 44x Dense Blasting Powder (88 Dense Stone)
    *260-286: 28x Thorium Widget (84 Thorium Bar, 28 Runecloth) — learn Schematic: Thorium Widget at 260
    .use 16042
    .skill engineering,286 >>Level Engineering to 286
step
    .goto Winterspring,60.8,38.6
    >>Talk to |cRXP_FRIENDLY_Xizzer Fizzbolt|r in Everlook, Winterspring (or Kor'gar in Riverglades) and buy |cRXP_LOOT_Schematic: Thorium Tube|r (BoP)
    .buy 16047,1 >>Buy Schematic: Thorium Tube
    +Buy (or already know) Schematic: Thorium Tube
    .target Xizzer Fizzbolt
    .skill engineering,300,1
step
    .goto Winterspring,60.8,38.6
    >>Craft 15x Thorium Tube (90 Thorium Bar) — alt if you have the world-drop schematic: 14x Thorium Shells
    .use 16047
    .skill engineering,300 >>Level Engineering to 300
]])

-- Source: guides/horde/01-300_First_Aid_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup First Aid
#guideKind profession
<< Horde
#name 1-300 First Aid (H)
#displayname 1-300 First Aid

step
    .goto Orgrimmar,34.2,84.4,-1
    .goto Undercity,73.4,55.2,-1
    .goto Thunder Bluff,29.6,21.2,-1
    >>Talk to |cRXP_FRIENDLY_Arnok|r (Orgrimmar), |cRXP_FRIENDLY_Mary Edras|r (Undercity), or |cRXP_FRIENDLY_Pand Stonebinder|r (Thunder Bluff)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Shopping list (1-225): 180 Linen Cloth (or 86 Peacebloom + 32 Linen), 163 Wool Cloth (or 12 Wool + 54 Spider Ichor + 31 Bruiseweed), 141 Silk Cloth, 19 Mageweave Cloth
    *Shopping list (225-300): 89 Mageweave Cloth, 71 Runecloth
    .maxskill firstaid,75 >>Learn Apprentice First Aid
    .target Arnok
    .target Mary Edras
    .target Pand Stonebinder
    .skill firstaid,75,1
step
    .goto Orgrimmar,34.2,84.4,-1
    .goto Undercity,73.4,55.2,-1
    .goto Thunder Bluff,29.6,21.2,-1
    >>Craft Apprentice First Aid (Bandages path — or 86x Minor Healing Potion with Peacebloom, Mild Spices, Empty Vial):
    *1-40: 50x Linen Bandage (50 Linen Cloth)
    *40-75: 49x Heavy Linen Bandage (98 Linen Cloth)
    .skill firstaid,75 >>Level First Aid to 75
step
    .goto Orgrimmar,34.2,84.4,-1
    .goto Undercity,73.4,55.2,-1
    .goto Thunder Bluff,29.6,21.2,-1
    >>Talk to your First Aid trainer to learn Journeyman First Aid (and learn Silk Bandage before you leave at 150)
    .maxskill firstaid,150 >>Learn Journeyman First Aid
    .target Arnok
    .target Mary Edras
    .target Pand Stonebinder
    .skill firstaid,150,1
step
    .goto Orgrimmar,34.2,84.4,-1
    .goto Undercity,73.4,55.2,-1
    .goto Thunder Bluff,29.6,21.2,-1
    >>Craft Journeyman First Aid (Bandages path — or 90-125 Simple Poultice + 125-150 Healing Potion if cheaper):
    *75-80: 16x Heavy Linen Bandage (32 Linen Cloth)
    *80-115: 55x Wool Bandage (55 Wool Cloth)
    *115-150: 54x Heavy Wool Bandage (108 Wool Cloth)
    *Learn Silk Bandage from your trainer before leaving
    .skill firstaid,150 >>Level First Aid to 150
step
    .goto Dustwallow Marsh,36.5,30.4
    >>Talk to |cRXP_FRIENDLY_Balai Lok'Wein|r in Brackenwall Village, Dustwallow Marsh (or buy all three on the AH) and read |cRXP_LOOT_Expert First Aid - Under Wraps|r (requires First Aid 125)
    .buy 16084,1 >>Buy Expert First Aid - Under Wraps
    .buy 16112,1 >>Buy Manual: Heavy Silk Bandage
    .buy 16113,1 >>Buy Manual: Mageweave Bandage
    +Buy (or already know) Manual: Heavy Silk Bandage and Manual: Mageweave Bandage
    .use 16084
    .maxskill firstaid,225 >>Learn Expert First Aid (cap 225)
    .target Balai Lok'Wein
    .skill firstaid,225,1
step
    .goto Dustwallow Marsh,36.5,30.4
    >>Craft Expert First Aid bandages:
    *150-180: 47x Silk Bandage (47 Silk Cloth)
    *180-210: Use Manual: Heavy Silk Bandage (16112) and craft 47x Heavy Silk Bandage (94 Silk Cloth)
    *210-225: Use Manual: Mageweave Bandage (16113) and craft 19x Mageweave Bandage (19 Mageweave Cloth)
    .use 16112
    .use 16113
    .skill firstaid,225 >>Level First Aid to 225
step
    .goto Arathi Highlands,73.4,36.9
    >>Bring ~90 Mageweave Cloth and ~70 Runecloth to |cRXP_FRIENDLY_Doctor Gregory Victor|r in Hammerfall, Arathi Highlands (requires level 35 and First Aid 225)
    *Put the Triage Bandages on your action bar, press CTRL+V for health bars, heal critically injured patients first, save 15, and turn in immediately
    .accept 6622 >>Accept Triage
    .turnin 6622 >>Turn in Triage (unlocks Artisan First Aid, cap 300)
    .target Doctor Gregory Victor
step
    .goto Arathi Highlands,73.4,36.9
    >>Learn each bandage from |cRXP_FRIENDLY_Doctor Gregory Victor|r and craft to 300:
    *225-240: 29x Mageweave Bandage (29 Mageweave Cloth)
    *240-260: 30x Heavy Mageweave Bandage (60 Mageweave Cloth)
    *260-290: 47x Runecloth Bandage (47 Runecloth) — alt at 275: 30x Major Healing Potion (Manual 255729 from AH / Pexmit / Ortak Lomgok)
    *290-300: 12x Heavy Runecloth Bandage (24 Runecloth)
    .target Doctor Gregory Victor
    .skill firstaid,300 >>Level First Aid to 300
]])

-- Source: guides/horde/01-300_Fishing_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Fishing
#guideKind profession
<< Horde
#name 1-300 Fishing (H)
#displayname 1-300 Fishing (Standalone)

step
    .goto Mulgore,44.2,63.8,-1
    .goto Durotar,53.2,81.6,-1
    .goto Tirisfal Glades,67.2,51.0,-1
    .goto 2521,45.0,48.4,-1
    >>Learn Apprentice Fishing from a starting-zone trainer (Uthan Stillwater in Mulgore, Lau'Tiki in Durotar, Clyde Kellen in Tirisfal Glades, or Fenn Fairweather / Baelann Swiftcurrent on Zephras Isle)
    *Buy a Fishing Pole (6256) and Shiny Baubles (6529) from the nearby Fishing Supply vendor
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .collect 6256,1 >>Have a Fishing Pole
    .maxskill fishing,75 >>Learn Apprentice Fishing
    .skill fishing,75,1
step
    .goto Mulgore,44.6,60.6,-1
    .goto Durotar,53.2,81.6,-1
    .goto Tirisfal Glades,67.2,51.0,-1
    .goto 2521,45.0,48.4,-1
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish in any starting zone (NOT a capital city) until Fishing reaches 75
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 in a starting zone
step
    .goto Orgrimmar,68.8,41.6,-1
    .goto Thunder Bluff,55.5,77.0,-1
    .goto Undercity,81.0,30.0,-1
    >>Learn Journeyman Fishing (requires level 10 and Fishing 50) from |cRXP_FRIENDLY_Lumak|r (Orgrimmar), |cRXP_FRIENDLY_Kah Mistrunner|r (Thunder Bluff), or |cRXP_FRIENDLY_Armand Cromwell|r (Undercity)
    .maxskill fishing,150 >>Learn Journeyman Fishing
    .target Lumak
    .target Kah Mistrunner
    .target Armand Cromwell
    .skill fishing,150,1
step
    .goto Orgrimmar,68.8,41.6,-1
    .goto Thunder Bluff,55.5,77.0,-1
    .goto Undercity,81.0,30.0,-1
    >>Fish in any Horde capital city (or The Barrens / Silverpine Forest) until Fishing reaches 150 (use Nightcrawlers if fish get away)
    .skill fishing,150 >>Level Fishing to 150
step
    .goto Stranglethorn Vale,27.4,77.2
    >>Talk to |cRXP_FRIENDLY_Old Man Heming|r in Booty Bay, buy/read |cRXP_LOOT_Expert Fishing - The Bass and You|r (requires level 20 and Fishing 125), and buy plenty of |cRXP_LOOT_Bright Baubles|r
    .buy 16083,1 >>Buy Expert Fishing - The Bass and You
    .buy 6532,10 >>Buy Bright Baubles
    .use 16083
    .maxskill fishing,225 >>Learn Expert Fishing (cap 225)
    .target Old Man Heming
    .skill fishing,225,1
step
    .goto Dustwallow Marsh,46.0,45.0
    >>Apply |cRXP_LOOT_Bright Baubles|r and fish in Dustwallow Marsh until Fishing reaches 225
    .use 6532
    .skill fishing,225 >>Level Fishing to 225 in Dustwallow Marsh
step
    .goto Dustwallow Marsh,58.5,59.9
    >>Talk to |cRXP_FRIENDLY_Nat Pagle|r at Tidefury Cove (requires level 35 and Fishing 225)
    .accept 6607 >>Accept Nat Pagle, Angler Extreme
    .target Nat Pagle
step
    .goto Stranglethorn Vale,26.0,55.0
    >>Catch |cRXP_LOOT_Savage Coast Blue Sailfin|r along the west coast of Stranglethorn Vale
    .collect 16969,1,6607,1 >>Catch Savage Coast Blue Sailfin
step
    .goto Desolace,24.0,71.0
    >>Catch |cRXP_LOOT_Sar'theris Striker|r along the coast at Shadowprey Village in Desolace
    .collect 16968,1,6607,1 >>Catch Sar'theris Striker
step
    .goto Swamp of Sorrows,90.4,73.5
    >>Catch |cRXP_LOOT_Misty Reed Mahi Mahi|r along the east coast of Swamp of Sorrows (Misty Reed Strand)
    .collect 16970,1,6607,1 >>Catch Misty Reed Mahi Mahi
step
    .goto Feralas,62.8,51.5
    >>Use |cRXP_LOOT_Bright Baubles|r and catch |cRXP_LOOT_Feralas Ahi|r in the Verdantis River, Feralas (west of the main road bridge)
    .use 6532
    .collect 16967,1,6607,1 >>Catch Feralas Ahi
step
    .goto Dustwallow Marsh,58.5,59.9
    >>Return to |cRXP_FRIENDLY_Nat Pagle|r in Dustwallow Marsh
    .turnin 6607 >>Turn in Nat Pagle, Angler Extreme (unlocks Artisan Fishing, cap 300)
    .target Nat Pagle
step
    .goto Feralas,62.8,51.5,-1
    .goto Tanaris,68.0,40.0,-1
    .goto The Hinterlands,80.0,60.0,-1
    .goto Felwood,48.0,52.0,-1
    >>Use |cRXP_LOOT_Bright Baubles|r and fish in Feralas, Felwood, The Hinterlands, Tanaris, Un'Goro Crater, or Western Plaguelands until Fishing reaches 300
    .use 6532
    .skill fishing,300 >>Level Fishing to 300
]])

-- Source: guides/horde/01-300_Herbalism_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Herbalism
#guideKind profession
<< Horde
#name 1-300 Herbalism (H)
#displayname 1-300 Herbalism

step
    .goto Orgrimmar,55.6,39.6,-1
    .goto Undercity,54.0,49.5,-1
    .goto Thunder Bluff,49.8,40.4,-1
    >>Talk to |cRXP_FRIENDLY_Jandi|r (Orgrimmar), |cRXP_FRIENDLY_Martha Alliestar|r (Undercity), or |cRXP_FRIENDLY_Komin Winterhoof|r (Thunder Bluff)
    *Skyborne tip: pick Wild Harvest (247841) from Harvesting Windstones (93552) in Thendal Village, Zephras Isle
    *Turn on Find Herbs from the Professions window and drag it to your action bar (it resets when you die)
    .maxskill herbalism,75 >>Learn Apprentice Herbalism
    .target Jandi
    .target Martha Alliestar
    .target Komin Winterhoof
    .skill herbalism,70,1
step
    .goto Durotar,48.0,32.0,-1
    .goto Mulgore,46.0,55.0,-1
    .goto Tirisfal Glades,56.0,48.0,-1
    .goto 2521,45.0,45.0,-1
    >>Gather Peacebloom, Silverleaf, and Earthroot (requires 15) in Durotar, Mulgore, Tirisfal Glades, or Zephras Isle until Herbalism reaches 70
    .skill herbalism,70 >>Level Herbalism to 70 in a starting zone
step
    .goto Orgrimmar,55.6,39.6,-1
    .goto Undercity,54.0,49.5,-1
    .goto Thunder Bluff,49.8,40.4,-1
    >>Visit a capital Herbalism trainer (starting-zone junior trainers only teach up to 75)
    .maxskill herbalism,150 >>Learn Journeyman Herbalism (requires Herbalism 50)
    .target Jandi
    .target Martha Alliestar
    .target Komin Winterhoof
    .skill herbalism,115,1
step
    .goto Silverpine Forest,46.0,68.0
    >>Gather Mageroyal, Briarthorn, and Stranglekelp (85+) in southern Silverpine Forest until Herbalism reaches 115
    .skill herbalism,115 >>Level Herbalism to 115 in Silverpine Forest
step
    .goto Hillsbrad Foothills,48.0,44.0,-1
    .goto Stonetalon Mountains,55.0,62.0,-1
    >>Gather Bruiseweed, Wild Steelbloom, Stranglekelp, Kingsblood (125+), and Liferoot (150+) in Hillsbrad Foothills or Stonetalon Mountains until 125, then train Expert Herbalism
    .skill herbalism,125 >>Level Herbalism to 125
step
    .goto Orgrimmar,55.6,39.6,-1
    .goto Undercity,54.0,49.5,-1
    .goto Thunder Bluff,49.8,40.4,-1
    >>Visit a capital Herbalism trainer to learn Expert Herbalism (requires Herbalism 125)
    .maxskill herbalism,225 >>Learn Expert Herbalism
    .target Jandi
    .target Martha Alliestar
    .target Komin Winterhoof
    .skill herbalism,170,1
step
    .goto Hillsbrad Foothills,48.0,44.0,-1
    .goto Stonetalon Mountains,55.0,62.0,-1
    >>Continue gathering in Hillsbrad Foothills or Stonetalon Mountains until Herbalism reaches 170
    .skill herbalism,170 >>Level Herbalism to 170
step
    .goto Stranglethorn Vale,36.0,32.0,-1
    .goto Arathi Highlands,54.0,55.0,-1
    >>Gather Kingsblood, Liferoot, Fadeleaf, Goldthorn, and Khadgar's Whisker (185+) in Stranglethorn Vale or Arathi Highlands until Herbalism reaches 205
    .skill herbalism,205 >>Level Herbalism to 205
step
    .goto Orgrimmar,55.6,39.6,-1
    .goto Undercity,54.0,49.5,-1
    .goto Thunder Bluff,49.8,40.4,-1
    >>Visit a capital Herbalism trainer BEFORE heading to Tanaris or Searing Gorge (neither zone has a trainer)
    .maxskill herbalism,300 >>Learn Artisan Herbalism (requires Herbalism 200)
    .target Jandi
    .target Martha Alliestar
    .target Komin Winterhoof
step
    .goto Tanaris,48.0,38.0,-1
    .goto Searing Gorge,48.0,50.0,-1
    >>Gather Purple Lotus and Firebloom in Tanaris or Searing Gorge until Herbalism reaches 230
    .skill herbalism,230 >>Level Herbalism to 230
step
    .goto The Hinterlands,48.0,52.0
    >>Gather Sungrass, Purple Lotus, Ghost Mushroom (245+, inside caves), and Golden Sansam in The Hinterlands until Herbalism reaches 270
    .skill herbalism,270 >>Level Herbalism to 270 in The Hinterlands
step
    .goto Felwood,48.0,52.0
    >>Gather Sungrass, Gromsblood, Golden Sansam, Dreamfoil, Mountain Silversage, and Plaguebloom in Felwood until Herbalism reaches 300
    .skill herbalism,300 >>Level Herbalism to 300 in Felwood
]])

-- Source: guides/horde/01-300_Leatherworking_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Leatherworking
#guideKind profession
<< Horde
#name 1-300 Leatherworking (H)
#displayname 1-300 Leatherworking

step
    .goto Orgrimmar,63.2,45.0,-1
    .goto Undercity,70.2,57.8,-1
    .goto Thunder Bluff,42.6,43.4,-1
    >>Talk to |cRXP_FRIENDLY_Kamari|r (Orgrimmar), |cRXP_FRIENDLY_Dan Golthas|r (Undercity), or |cRXP_FRIENDLY_Mak|r (Thunder Bluff)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Shopping list (1-150): 105 Ruined Leather Scraps, 247 Light Leather, 10 Light Hide, 152 Medium Leather, 20 Medium Hide, 25 Heavy Hide, 105 Salt, 124 Coarse Thread, 72 Fine Thread, 20 Gray Dye
    .maxskill leatherworking,75 >>Learn Apprentice Leatherworking
    .target Kamari
    .target Dan Golthas
    .target Mak
    .skill leatherworking,70,1
step
    .goto Orgrimmar,63.2,45.0,-1
    .goto Undercity,70.2,57.8,-1
    .goto Thunder Bluff,42.6,43.4,-1
    >>Craft Apprentice Leatherworking recipes (buy Salt and Coarse Thread from the nearby Leatherworking Supply vendor):
    *1-30: 35x Light Leather (105 Ruined Leather Scraps)
    *30-40: 10x Cured Light Hide (10 Light Hide, 10 Salt) — keep all 10 (alt: 14x Light Armor Kit)
    *40-70: 30x Embossed Leather Gloves (90 Light Leather, 60 Coarse Thread)
    .skill leatherworking,70 >>Level Leatherworking to 70
step
    .goto Orgrimmar,62.8,44.6,-1
    .goto Undercity,70.2,57.8,-1
    .goto Thunder Bluff,42.6,43.4,-1
    >>Talk to |cRXP_FRIENDLY_Karolek|r (Orgrimmar), |cRXP_FRIENDLY_Arthur Moore|r (Undercity), or |cRXP_FRIENDLY_Tarn|r (Thunder Bluff) (requires level 10, 5s)
    .maxskill leatherworking,150 >>Learn Journeyman Leatherworking
    .target Karolek
    .target Arthur Moore
    .target Tarn
    .skill leatherworking,150,1
step
    .goto Orgrimmar,62.8,44.6,-1
    .goto Undercity,70.2,57.8,-1
    .goto Thunder Bluff,42.6,43.4,-1
    >>Craft Journeyman Leatherworking recipes:
    *70-80: 10x Embossed Leather Pants (10 Cured Light Hide, 60 Light Leather, 20 Coarse Thread)
    *80-95: 20x Cured Medium Hide (20 Medium Hide, 20 Salt) — keep all 20
    *95-105: 22x Fine Leather Belt (132 Light Leather, 44 Coarse Thread) — keep 20
    *105-125: 20x Dark Leather Belt (20 Fine Leather Belt, 20 Cured Medium Hide, 40 Fine Thread, 20 Gray Dye)
    *125-130: 8x Heavy Leather (40 Medium Leather) — keep
    *130-143: 25x Cured Heavy Hide (25 Heavy Hide, 75 Salt) — keep all 25 for 150-175
    *143-150: 8x Hillman's Leather Gloves (112 Medium Leather, 32 Fine Thread)
    .skill leatherworking,150 >>Level Leatherworking to 150
step
    .goto Thunder Bluff,41.8,42.6
    >>Talk to |cRXP_FRIENDLY_Una|r in Thunder Bluff (requires level 20, 50s)
    *Shopping list (150-225): 292 Heavy Leather, 10 Iron Buckle, 390 Thick Leather, 50 Fine Thread, 134 Silken Thread
    .maxskill leatherworking,225 >>Learn Expert Leatherworking
    .target Una
    .skill leatherworking,205,1
step
    .goto Thunder Bluff,41.8,42.6
    >>Craft Expert Leatherworking recipes:
    *150-165: 15x Barbaric Shoulders (120 Heavy Leather, 15 Cured Heavy Hide, 30 Fine Thread) — alt without hides: Pattern: Barbaric Leggings from Jandia in Thousand Needles
    *165-175: 10x Guardian Gloves (40 Heavy Leather, 10 Cured Heavy Hide, 10 Silken Thread)
    *175-185: 10x Barbaric Harness (140 Heavy Leather, 20 Fine Thread, 10 Iron Buckle) — alt: 10x Thick Armor Kit
    *185-205: 22x Nightscape Headband (110 Thick Leather, 44 Silken Thread)
    .skill leatherworking,205 >>Level Leatherworking to 205
step
    .goto Feralas,74.4,42.9
    >>Talk to |cRXP_FRIENDLY_Hahrana Ironhide|r in Camp Mojache, Feralas (requires level 35, 5g)
    *Shopping list (225-265): 224 Thick Leather, 64 Silken Thread, 288 Rugged Leather, 36 Black Dye, 36 Rune Thread
    .maxskill leatherworking,300 >>Learn Artisan Leatherworking
    .target Hahrana Ironhide
step
    .goto Feralas,74.4,42.9
    >>Craft 36x Nightscape Pants (504 Thick Leather, 144 Silken Thread) from 205 to 235
    .skill leatherworking,235 >>Level Leatherworking to 235
step
    .goto Tirisfal Glades,83.2,69.6
    >>Talk to |cRXP_FRIENDLY_Werg Thickblade|r at The Bulwark in Tirisfal Glades and buy |cRXP_LOOT_Pattern: Wicked Leather Gauntlets|r (BoP)
    .buy 15725,1 >>Buy Pattern: Wicked Leather Gauntlets
    +Buy (or already know) Pattern: Wicked Leather Gauntlets
    .target Werg Thickblade
    .skill leatherworking,265,1
step
    .goto Tirisfal Glades,83.2,69.6
    >>Craft 36x Wicked Leather Gauntlets (288 Rugged Leather, 36 Black Dye, 36 Rune Thread) from 235 to 265
    *Alt if you have the pattern: Blue Suede Shoes, Wicked Leather Headband (255-265), or Charged Scorpid Bracers (255-265)
    .use 15725
    .skill leatherworking,265 >>Level Leatherworking to 265
step
    .goto Eastern Plaguelands,81.5,59.8
    >>Talk to |cRXP_FRIENDLY_Jase Farlane|r at Light's Hope Chapel in Eastern Plaguelands and buy |cRXP_LOOT_Pattern: Runic Leather Headband|r (BoP)
    .buy 15756,1 >>Buy Pattern: Runic Leather Headband
    +Buy (or already know) Pattern: Runic Leather Headband
    .target Jase Farlane
    .skill leatherworking,300,1
step
    .goto Eastern Plaguelands,81.5,59.8
    >>Craft 49x Runic Leather Headband (686 Rugged Leather, 490 Runecloth, 49 Rune Thread) from 265 to 300
    *Cheaper AH pattern alternatives: Tooled Leather Bracers (270-300), Blue Suede Bracers (275-300), Blue Suede Shoulders (265-290), Wicked Leather Belt (295-300)
    .use 15756
    .skill leatherworking,300 >>Level Leatherworking to 300
]])

-- Source: guides/horde/01-300_Lockpicking_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Lockpicking
#guideKind profession
<< Horde Rogue
#name 1-300 Lockpicking (H)
#displayname 1-300 Lockpicking

step
    .goto The Barrens,65.0,45.5
    >>Board the ship near Ratchet in The Barrens and pick the |cRXP_LOOT_Buccaneer's Strongboxes|r inside until Lockpicking reaches 100 (requires character level 20)
    *|cRXP_WARN_Do NOT open The Jewel of the Southsea|r at the bottom of the ship at low level — it spawns a hostile mob
    .skill lockpicking,100 >>Level Lockpicking to 100 at the ship near Ratchet
step
    .goto Ashenvale,12.5,26.0
    >>Pick |cRXP_LOOT_Waterlogged Footlockers|r along the shore of Zoram Strand in Ashenvale until Lockpicking reaches 150 (requires character level 30)
    *At 110+ you can also open the underwater Waterlogged Footlockers
    .skill lockpicking,150 >>Level Lockpicking to 150 at Zoram Strand
step
    .goto Badlands,42.0,28.0
    >>Go to Angor Fortress in Badlands: pick |cRXP_LOOT_Battered Footlockers|r upstairs (150-175), then |cRXP_LOOT_Dented Footlockers|r downstairs (175-225; requires character level 45)
    .skill lockpicking,225 >>Level Lockpicking to 225 at Angor Fortress
step
    .goto Searing Gorge,44.0,52.0,-1
    .goto Tanaris,73.0,47.0,-1
    >>Pick |cRXP_LOOT_Dented Footlockers|r in The Slag Pit (Searing Gorge, recommended — lower part needs 200, upper part goes all the way to 300) OR Lost Rigger Cove (Tanaris east coast) until Lockpicking reaches 300 (requires character level 60)
    .skill lockpicking,300 >>Level Lockpicking to 300 in The Slag Pit or Lost Rigger Cove
]])

-- Source: guides/horde/01-300_Mining_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Mining
#guideKind profession
<< Horde
#name 1-300 Mining (H)
#displayname 1-300 Mining

step
    .goto Orgrimmar,73.0,27.0,-1
    .goto Undercity,56.2,37.4,-1
    .goto Thunder Bluff,34.4,57.8,-1
    >>Talk to |cRXP_FRIENDLY_Makaru|r (Orgrimmar), |cRXP_FRIENDLY_Brom Killian|r (Undercity), or |cRXP_FRIENDLY_Brek Stonehoof|r (Thunder Bluff)
    *Buy a Mining Pick (2901) from the Mining Supplier near your trainer — keep it in your bags
    *Skyborne tip: pick Mining for Dummies (247840) from Harvesting Windstones (93552) in Thendal Village, Zephras Isle
    *Turn on Find Minerals from the Professions window and drag it to your action bar
    *Fast Smelting shortcut (1-175): 140 Copper Ore (to 65), 70 Tin Ore (to 75), 70 Bronze (to 105), 43 Silver Ore (to 120), mine 120-125, 20 Iron Ore (to 138), mine 138-155, 25 Gold Ore (to 175)
    .buy 2901,1 >>Buy a Mining Pick
    .collect 2901,1 >>Have a Mining Pick
    .maxskill mining,75 >>Learn Apprentice Mining
    .target Makaru
    .target Brom Killian
    .target Brek Stonehoof
    .skill mining,65,1
step
    .goto Durotar,48.0,32.0,-1
    .goto Mulgore,46.0,55.0,-1
    .goto Tirisfal Glades,64.0,45.0,-1
    .goto 2521,45.0,45.0,-1
    >>Mine Copper Veins in Durotar (recommended), Mulgore, Tirisfal Glades, or Zephras Isle (and smelt Copper Ore at a forge) until Mining reaches 65
    .skill mining,65 >>Level Mining to 65
step
    .goto Orgrimmar,73.0,27.0,-1
    .goto Undercity,56.2,37.4,-1
    .goto Thunder Bluff,34.4,57.8,-1
    >>Visit a capital Mining trainer (starting-zone junior trainers only teach up to 75) and smelt any Copper/Tin into Bronze Bars (up to ~105)
    .maxskill mining,150 >>Learn Journeyman Mining (requires Mining 50)
    .target Makaru
    .target Brom Killian
    .target Brek Stonehoof
    .skill mining,125,1
step
    .goto Silverpine Forest,48.0,44.0,-1
    .goto Hillsbrad Foothills,48.0,44.0,-1
    .goto The Barrens,52.0,42.0,-1
    >>Mine Tin (65+) and Silver (75+) in Silverpine Forest, Hillsbrad Foothills, or The Barrens until Mining reaches 125
    .skill mining,125 >>Level Mining to 125
step
    .goto Orgrimmar,73.0,27.0,-1
    .goto Undercity,56.2,37.4,-1
    .goto Thunder Bluff,34.4,57.8,-1
    >>Visit a capital Mining trainer to learn Expert Mining (and Smelt Iron / Smelt Gold at 155)
    .maxskill mining,225 >>Learn Expert Mining (requires Mining 125)
    .target Makaru
    .target Brom Killian
    .target Brek Stonehoof
    .skill mining,175,1
step
    .goto Thousand Needles,45.0,48.0,-1
    .goto Arathi Highlands,54.0,55.0,-1
    .goto Desolace,52.0,48.0,-1
    >>Mine Iron Deposits (125+) and Gold Veins (155+) in Thousand Needles (safest around level 30), Riverglades (best for high level/mount), Arathi Highlands, or Desolace until Mining reaches 175
    *Optional shortcut: smelt 20 Iron Ore (125-138) and 25 Gold Ore (155-175)
    .skill mining,175 >>Level Mining to 175
step
    .goto The Hinterlands,48.0,52.0,-1
    .goto Tanaris,48.0,38.0,-1
    >>Mine Mithril Deposits (175+) in The Hinterlands or Tanaris until Mining reaches 200, then learn Artisan Mining
    .skill mining,200 >>Level Mining to 200
step
    .goto Orgrimmar,73.0,27.0,-1
    .goto Undercity,56.2,37.4,-1
    .goto Thunder Bluff,34.4,57.8,-1
    >>Visit a capital Mining trainer to learn Artisan Mining (requires Mining 200)
    .maxskill mining,300 >>Learn Artisan Mining
    .target Makaru
    .target Brom Killian
    .target Brek Stonehoof
    .skill mining,245,1
step
    .goto The Hinterlands,48.0,52.0,-1
    .goto Tanaris,48.0,38.0,-1
    >>Continue mining Mithril and Truesilver (230+) in The Hinterlands or Tanaris until Mining reaches 245
    .skill mining,245 >>Level Mining to 245
step
    .goto Un'Goro Crater,50.0,48.0,-1
    .goto Blasted Lands,52.0,42.0,-1
    .goto Felwood,48.0,52.0,-1
    >>Mine Small Thorium Veins (245+), Mithril, and Truesilver in Un'Goro Crater, Blasted Lands, or Felwood until Mining reaches 275
    .skill mining,275 >>Level Mining to 275
step
    .goto Un'Goro Crater,50.0,48.0,-1
    .goto Eastern Plaguelands,52.0,50.0,-1
    .goto Winterspring,56.0,48.0,-1
    .goto Burning Steppes,52.0,44.0,-1
    >>Mine Rich Thorium Veins (275+) and Small Thorium Veins in Un'Goro Crater, Eastern Plaguelands, Winterspring, or Burning Steppes until Mining reaches 300
    .skill mining,300 >>Level Mining to 300
]])

-- Source: guides/horde/01-300_Skinning_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Skinning
#guideKind profession
<< Horde
#name 1-300 Skinning (H)
#displayname 1-300 Skinning

step
    .goto Orgrimmar,63.2,45.2,-1
    .goto Undercity,70.6,58.6,-1
    .goto Thunder Bluff,44.4,43.2,-1
    >>Talk to |cRXP_FRIENDLY_Thuwd|r (Orgrimmar), |cRXP_FRIENDLY_Killian Hagey|r (Undercity), or |cRXP_FRIENDLY_Mooranta|r (Thunder Bluff)
    *Buy a Skinning Knife (7005) from the Leatherworking Supply / General Goods vendor — keep it in your bags
    *Skyborne tip: pick Pelt Collecting for Beginners (247846) from Harvesting Windstones (93552) in Thendal Village, Zephras Isle
    .buy 7005,1 >>Buy a Skinning Knife
    .collect 7005,1 >>Have a Skinning Knife
    .maxskill skinning,75 >>Learn Apprentice Skinning
    .target Thuwd
    .target Killian Hagey
    .target Mooranta
    .skill skinning,75,1
step
    .goto Durotar,44.0,62.0
    >>Skin Mottled Boars in the Valley of Trials, Durotar (or any starting zone beasts — in Forever, starting-area mobs give skillups all the way to 75)
    .mob Mottled Boar
    .skill skinning,75 >>Level Skinning to 75
step
    .goto Orgrimmar,63.2,45.2,-1
    .goto The Barrens,44.5,59.2,-1
    .goto Thunder Bluff,44.4,43.2,-1
    >>Learn Journeyman Skinning from |cRXP_FRIENDLY_Thuwd|r (Orgrimmar), |cRXP_FRIENDLY_Dranh|r (Camp Taurajo, The Barrens), or |cRXP_FRIENDLY_Mooranta|r (Thunder Bluff) (requires Skinning 50)
    .maxskill skinning,150 >>Learn Journeyman Skinning
    .target Thuwd
    .target Dranh
    .target Mooranta
    .skill skinning,125,1
step
    .goto The Barrens,58.0,54.0
    >>Kill and skin Sunscale Scytheclaws, Zhevra Chargers, and Ornery Plainstriders west of Northwatch Hold in The Barrens until Skinning reaches 125 (then train Expert Skinning)
    .mob Sunscale Scytheclaw
    .mob Zhevra Charger
    .mob Ornery Plainstrider
    .skill skinning,125 >>Level Skinning to 125 in The Barrens
step
    .goto The Barrens,44.5,59.2,-1
    .goto Orgrimmar,63.2,45.2,-1
    >>Visit |cRXP_FRIENDLY_Dranh|r in Camp Taurajo (or a capital trainer) to learn Expert Skinning (requires Skinning 125)
    .maxskill skinning,225 >>Learn Expert Skinning
    .target Dranh
    .target Thuwd
    .skill skinning,150,1
step
    .goto The Barrens,58.0,54.0
    >>Finish skinning around the raptor camp west of Northwatch Hold until Skinning reaches 150
    .skill skinning,150 >>Level Skinning to 150 in The Barrens
step
    .goto Hillsbrad Foothills,45.0,32.0
    >>In Hillsbrad Foothills outside Foothill Caverns, kill and skin Vicious Gray Bears and Starving Mountain Lions until Skinning reaches 160 (or go to Duskwood Rotting Orchard)
    .mob Vicious Gray Bear
    .mob Starving Mountain Lion
    .skill skinning,160 >>Level Skinning to 160 outside Foothill Caverns
step
    .goto Hillsbrad Foothills,46.0,31.0
    >>Enter Foothill Caverns and kill/skin Cave Yetis and Ferocious Yetis until Skinning reaches 225
    .mob Cave Yeti
    .mob Ferocious Yeti
    .skill skinning,225 >>Level Skinning to 225 in Foothill Caverns
step
    .goto Feralas,74.5,43.0,-1
    .goto Orgrimmar,63.2,45.2,-1
    >>Talk to |cRXP_FRIENDLY_Kulleg Stonehorn|r in Camp Mojache, Feralas (or a capital trainer) to learn Artisan Skinning (requires Skinning 200)
    .maxskill skinning,300 >>Learn Artisan Skinning
    .target Kulleg Stonehorn
    .target Thuwd
step
    .goto Feralas,55.0,56.0
    >>Ride to the yeti cave at Feral Scar Vale in southern Feralas and kill/skin Feral Scar Yetis, Enraged Feral Scars, and (at 230+) Hulking Feral Scars until Skinning reaches 280
    .mob Feral Scar Yeti
    .mob Enraged Feral Scar
    .mob Hulking Feral Scar
    .skill skinning,280 >>Level Skinning to 280 in Feral Scar Vale
step
    .goto Un'Goro Crater,32.0,45.0
    >>Fly to Marshal's Refuge and kill/skin Diemetradons, Pterrordaxes, Elder Diemetradons, and Frenzied Pterrordaxes in western Un'Goro Crater until Skinning reaches 300
    .mob Diemetradon
    .mob Pterrordax
    .mob Elder Diemetradon
    .mob Frenzied Pterrordax
    .skill skinning,300 >>Level Skinning to 300 in Un'Goro Crater
]])

-- Source: guides/horde/01-300_Tailoring_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Tailoring
#guideKind profession
<< Horde
#name 1-300 Tailoring (H)
#displayname 1-300 Tailoring

step
    .goto Orgrimmar,63.2,49.8,-1
    .goto Undercity,70.2,29.8,-1
    .goto Thunder Bluff,44.6,45.2,-1
    >>Talk to |cRXP_FRIENDLY_Snang|r (Orgrimmar), |cRXP_FRIENDLY_Victor Ward|r (Undercity), or |cRXP_FRIENDLY_Vhan|r (Thunder Bluff)
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Shopping list (1-150): 60 Linen Cloth, 111 Wool Cloth, 220 Silk Cloth, 30 Heavy Leather, 115 Mageweave Cloth, 28 Coarse Thread, 82 Fine Thread, 10 Blue Dye
    .maxskill tailoring,75 >>Learn Apprentice Tailoring
    .target Snang
    .target Victor Ward
    .target Vhan
    .skill tailoring,55,1
step
    .goto Orgrimmar,63.2,49.8,-1
    .goto Undercity,70.2,29.8,-1
    .goto Thunder Bluff,44.6,45.2,-1
    >>Craft Apprentice Tailoring recipes (buy 28 Coarse Thread from Tailoring Supply vendor):
    *1-30: 30x Bolt of Linen Cloth (60 Linen Cloth) — keep all
    *30-55: 28x Linen Belt (28 Bolt of Linen Cloth, 28 Coarse Thread)
    .skill tailoring,55 >>Level Tailoring to 55
step
    .goto Orgrimmar,63.2,49.8,-1
    .goto Undercity,70.2,29.8,-1
    .goto Thunder Bluff,44.6,45.2,-1
    >>Talk to |cRXP_FRIENDLY_Magar|r (Orgrimmar), |cRXP_FRIENDLY_Rhiannon Davis|r (Undercity), or |cRXP_FRIENDLY_Tepa|r (Thunder Bluff) (requires level 10, 5s)
    .maxskill tailoring,150 >>Learn Journeyman Tailoring
    .target Magar
    .target Rhiannon Davis
    .target Tepa
    .skill tailoring,140,1
step
    .goto Orgrimmar,63.2,49.8,-1
    .goto Undercity,70.2,29.8,-1
    .goto Thunder Bluff,44.6,45.2,-1
    >>Craft Journeyman Tailoring recipes (buy 82 Fine Thread, 10 Blue Dye):
    *55-80: 37x Bolt of Woolen Cloth (111 Wool Cloth) — keep all
    *80-95: 22x Woolen Cape (22 Bolt of Woolen Cloth, 22 Fine Thread)
    *95-100: 5x Double-stitched Woolen Shoulders (15 Bolt of Woolen Cloth, 10 Fine Thread)
    *100-120: 55x Bolt of Silk Cloth (220 Silk Cloth) — keep all (you need 203 total by 185)
    *120-125: 5x Azure Silk Hood (10 Bolt of Silk Cloth, 10 Blue Dye, 5 Fine Thread)
    *125-140: 15x Small Silk Pack (45 Bolt of Silk Cloth, 30 Heavy Leather, 45 Fine Thread)
    .skill tailoring,140 >>Level Tailoring to 140
step
    .goto Undercity,70.2,29.8
    >>Talk to |cRXP_FRIENDLY_Josef Gregorian|r in Undercity (requires level 20, 50s)
    *Shopping list (150-225): 592 Silk Cloth, 605 Mageweave Cloth, 115 Runecloth, 42 Fine Thread, 74 Red Dye, 98 Silken Thread
    .maxskill tailoring,225 >>Learn Expert Tailoring
    .target Josef Gregorian
    .skill tailoring,200,1
step
    .goto Undercity,70.2,29.8
    >>Craft Expert Tailoring recipes:
    *140-150: 23x Bolt of Mageweave (115 Mageweave Cloth) — keep all (144 total needed by 225)
    *150-171: 21x Crimson Silk Vest (84 Bolt of Silk Cloth, 42 Red Dye, 42 Fine Thread)
    *171-185: 16x Crimson Silk Pantaloons (64 Bolt of Silk Cloth, 32 Red Dye, 32 Silken Thread)
    *185-200: 22x Black Mageweave Leggings (44 Bolt of Mageweave, 66 Silken Thread)
    .skill tailoring,200 >>Level Tailoring to 200
step
    .goto Hillsbrad Foothills,63.7,20.8
    >>Talk to |cRXP_FRIENDLY_Daryl Stack|r in Tarren Mill, Hillsbrad Foothills (requires level 35, 5g)
    *Vendor materials (200-300): 44 Heavy Silken Thread, 34 Red Dye, 132 Rune Thread
    .maxskill tailoring,300 >>Learn Artisan Tailoring
    .target Daryl Stack
step
    .goto Hillsbrad Foothills,63.7,20.8
    >>Craft Artisan Tailoring recipes:
    *200-205: 5x Black Mageweave Shoulders (15 Bolt of Mageweave, 10 Heavy Silken Thread)
    *205-215: 23x Bolt of Runecloth (115 Runecloth) — keep all (311 total needed by 280)
    *215-225: 17x Red Mageweave Bag (85 Bolt of Mageweave, 34 Red Dye, 34 Heavy Silken Thread) — alt: 10x Runecloth Belt
    *225-240: 24x Runecloth Belt (72 Bolt of Runecloth, 24 Rune Thread)
    .skill tailoring,240 >>Level Tailoring to 240
step
    .goto Winterspring,61.2,37.2
    >>Talk to |cRXP_FRIENDLY_Qia|r inside the bank building in Everlook, Winterspring and buy |cRXP_LOOT_Pattern: Runecloth Gloves|r (BoP)
    .buy 14481,1 >>Buy Pattern: Runecloth Gloves
    +Buy (or already know) Pattern: Runecloth Gloves
    .target Qia
    .skill tailoring,250,1
step
    .goto Winterspring,61.2,37.2
    >>Craft 11x Runecloth Gloves (44 Bolt of Runecloth, 44 Rugged Leather, 11 Rune Thread) from 240 to 250
    .use 14481
    .skill tailoring,250 >>Level Tailoring to 250
step
    .goto Winterspring,61.2,37.2
    >>Obtain |cRXP_LOOT_Pattern: Runecloth Cuffs|r (BoP) in Mount Hyjal (south of Winterspring; quest Threading a Solution 95769 from |cRXP_FRIENDLY_Kal'tinzan::265788|r in Elderwild, or bought from Pexmit) and craft 39x Runecloth Cuffs (195 Bolt of Runecloth, 39 Ironweb Spider Silk, 39 Rune Thread)
    *Alt (stay in Everlook): craft Runecloth Gloves to 260, then Pattern: Runecloth Shoulders (AH) to 280
    .use 254124
    .skill tailoring,280 >>Level Tailoring to 280
step
    .goto Winterspring,61.2,37.2
    >>Craft from 280 to 300 using whichever pattern you have:
    *58x Runecloth Shoulders (406 Bolt of Runecloth, 116 Ironweb Spider Silk, 232 Rugged Leather, 58 Rune Thread — AH pattern)
    *Alt: 58x Wizardweave Turban (AH pattern) or Cenarion Circle patterns from Mishta in Silithus (requires a Loom)
    .skill tailoring,300 >>Level Tailoring to 300
]])

-- Source: guides/horde/01-75_Durotar.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Fishing & Cooking (H)
#guideKind profession
<< Horde
#name 1-75 Fishing - Durotar (H)
#displayname 1-75 Fishing - Durotar
#defaultfor Orc/Troll
#next 75-300 Fishing & Cooking (H)

step
    .goto Durotar,53.2,81.6
    >>Talk to |cRXP_FRIENDLY_Lau'Tiki|r on the coast south of Sen'jin Village
    .maxskill fishing,75 >>Learn Apprentice Fishing from Lau'Tiki
    .target Lau'Tiki
    .skill fishing,75,1
step
    .goto Durotar,56.1,73.4
    >>Talk to |cRXP_FRIENDLY_Zansoa|r in Sen'jin Village
    *Also buy any |cRXP_LOOT_Aquadynamic Fish Attractor|r you see and keep it for later (Artisan Fishing quest in Feralas)
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .buy 6326,1 >>Buy Recipe: Slitherskin Mackerel
    .collect 6256,1 >>Buy a Fishing Pole from Zansoa
    .collect 6529,1 >>Buy at least 1 Shiny Bauble from Zansoa
    +Buy (or already know) Recipe: Slitherskin Mackerel
    .target Zansoa
    .skill fishing,75,1
step
    .goto Durotar,53.2,81.6
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish on the coast next to |cRXP_FRIENDLY_Lau'Tiki|r until Fishing reaches 75
    *You will catch about 70 Raw Slitherskin Mackerel — keep all fish for Cooking
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 on the coast south of Sen'jin Village
step
    .goto Durotar,53.2,81.6
    >>Talk to |cRXP_FRIENDLY_Lau'Tiki|r on the coast south of Sen'jin Village (requires character level 10)
    .maxskill fishing,150 >>Learn Journeyman Fishing from Lau'Tiki
    .target Lau'Tiki
]])

-- Source: guides/horde/01-75_Mulgore.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Fishing & Cooking (H)
#guideKind profession
<< Horde
#name 1-75 Fishing - Mulgore (H)
#displayname 1-75 Fishing - Mulgore (Recommended)
#defaultfor Tauren
#next 75-300 Fishing & Cooking (H)

step
    .goto Mulgore,44.2,63.8
    >>Talk to |cRXP_FRIENDLY_Uthan Stillwater|r at Stonebull Lake
    .maxskill fishing,75 >>Learn Apprentice Fishing from Uthan Stillwater
    .target Uthan Stillwater
    .skill fishing,75,1
step
    .goto Mulgore,46.7,59.1
    >>Talk to |cRXP_FRIENDLY_Harn Longcast|r in Bloodhoof Village
    *Also buy any |cRXP_LOOT_Aquadynamic Fish Attractor|r you see and keep it for later (Artisan Fishing quest in Feralas)
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .buy 6325,1 >>Buy Recipe: Brilliant Smallfish
    .buy 6328,1 >>Buy Recipe: Longjaw Mud Snapper
    .collect 6256,1 >>Buy a Fishing Pole from Harn Longcast
    .collect 6529,1 >>Buy at least 1 Shiny Bauble from Harn Longcast
    +Buy (or already know) Recipe: Brilliant Smallfish and Recipe: Longjaw Mud Snapper
    .target Harn Longcast
    .skill fishing,75,1
step
    .goto Mulgore,44.6,60.6
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish in Stonebull Lake until Fishing reaches 75
    *You will catch about 45 Raw Brilliant Smallfish and 30 Raw Longjaw Mud Snapper — keep all fish for Cooking
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 in Stonebull Lake
step
    .goto Mulgore,44.2,63.8
    >>Talk to |cRXP_FRIENDLY_Uthan Stillwater|r at Stonebull Lake (requires character level 10)
    .maxskill fishing,150 >>Learn Journeyman Fishing from Uthan Stillwater
    .target Uthan Stillwater
]])

-- Source: guides/horde/01-75_Tirisfal_Glades.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Fishing & Cooking (H)
#guideKind profession
<< Horde
#name 1-75 Fishing - Tirisfal Glades (H)
#displayname 1-75 Fishing - Tirisfal Glades
#defaultfor Undead
#next 75-300 Fishing & Cooking (H)

step
    .goto Tirisfal Glades,67.2,51.0
    >>Talk to |cRXP_FRIENDLY_Clyde Kellen|r at Brightwater Lake
    .maxskill fishing,75 >>Learn Apprentice Fishing from Clyde Kellen
    .target Clyde Kellen
    .skill fishing,75,1
step
    .goto Tirisfal Glades,65.9,59.6
    >>Talk to |cRXP_FRIENDLY_Martine Tramblay|r at Death's Watch Waystation, south-east of Brill
    *Also buy any |cRXP_LOOT_Aquadynamic Fish Attractor|r you see and keep it for later (Artisan Fishing quest in Feralas)
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .buy 6325,1 >>Buy Recipe: Brilliant Smallfish
    .collect 6256,1 >>Buy a Fishing Pole from Martine Tramblay
    .collect 6529,1 >>Buy at least 1 Shiny Bauble from Martine Tramblay
    +Buy (or already know) Recipe: Brilliant Smallfish
    .target Martine Tramblay
    .skill fishing,75,1
step
    .goto Tirisfal Glades,67.2,51.0
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish in Brightwater Lake until Fishing reaches 75
    *You will catch about 30 Raw Brilliant Smallfish and 20 Raw Longjaw Mud Snapper, plus some Sickly Looking Fish and junk — keep your cooking fish
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 in Brightwater Lake
step
    .goto Tirisfal Glades,67.2,51.0
    >>Talk to |cRXP_FRIENDLY_Clyde Kellen|r at Brightwater Lake (requires character level 10)
    .maxskill fishing,150 >>Learn Journeyman Fishing from Clyde Kellen
    .target Clyde Kellen
]])

-- Source: guides/horde/01-75_Zephras_Isle.txt
RXPGuides.RegisterGuide([[
#forever
#version 2
#group Forever Professions
#subgroup Fishing & Cooking (H)
#guideKind profession
<< Horde
#name 1-75 Fishing - Zephras Isle (H)
#displayname 1-75 Fishing - Zephras Isle
#defaultfor Skyborne
#next 75-300 Fishing & Cooking (H)

step
    .goto 2521,45.0,48.4,-1
    .goto 2521,63.2,75.7,-1
    >>Talk to |cRXP_FRIENDLY_Fenn Fairweather|r in Shen'dar Village or |cRXP_FRIENDLY_Baelann Swiftcurrent|r in Valanaar
    .maxskill fishing,75 >>Learn Apprentice Fishing
    .target Fenn Fairweather
    .target Baelann Swiftcurrent
    .skill fishing,75,1
step
    .goto 2521,44.78,45.05,-1
    .goto 2521,63.2,75.7,-1
    >>Talk to |cRXP_FRIENDLY_Belandiel Farflight::254360|r in Shen'dar Village or |cRXP_FRIENDLY_Baelann Swiftcurrent|r in Valanaar
    *Also buy any |cRXP_LOOT_Aquadynamic Fish Attractor|r you see and keep it for later (Artisan Fishing quest in Feralas)
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .collect 6256,1 >>Buy a Fishing Pole
    .collect 6529,1 >>Buy at least 1 Shiny Bauble
    .target Belandiel Farflight::254360
    .target Baelann Swiftcurrent
    .skill fishing,75,1
step
    .goto 2521,45.0,48.4,-1
    .goto 2521,63.2,75.7,-1
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish next to the trainer in Shen'dar Village or Valanaar (any lake or river on Zephras Isle works) until Fishing reaches 75
    *You will catch about 45 Raw Brilliant Smallfish and 30 Raw Longjaw Mud Snapper — keep all the fish you catch
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 on Zephras Isle
step
    .goto 2521,45.0,48.4,-1
    .goto 2521,63.2,75.7,-1
    >>Talk to |cRXP_FRIENDLY_Fenn Fairweather|r in Shen'dar Village or |cRXP_FRIENDLY_Baelann Swiftcurrent|r in Valanaar (requires character level 10)
    *When you reach Thunder Bluff in the next guide, buy Recipe: Brilliant Smallfish from Sewa Mistrunner and Recipe: Longjaw Mud Snapper from Naal Mistrunner
    .maxskill fishing,150 >>Learn Journeyman Fishing
    .target Fenn Fairweather
    .target Baelann Swiftcurrent
]])

-- Source: guides/horde/75-300_Fishing_and_Cooking_Horde.txt
RXPGuides.RegisterGuide([[
#forever
#version 3
#group Forever Professions
#subgroup Fishing & Cooking (H)
#guideKind profession
<< Horde
#name 75-300 Fishing & Cooking (H)
#displayname 75-300 Fishing & Cooking

-- ============================================================================
-- Fishing (75-130) and Cooking (1-100)
-- ============================================================================

step
    .goto Thunder Bluff,55.5,77.0,-1
    .goto Orgrimmar,68.8,41.6,-1
    .goto Undercity,81.0,30.0,-1
    >>Fish in your closest Horde capital city until Fishing reaches 130:
    *Live prices: with TradeSkillMaster and Forever Gold Assistant installed, type /fga and open this profession. The Level up tab shows the cheapest skill-up right now; What to do lists what to craft and sell.
    *Thunder Bluff (recommended): pond near the Auction House
    *Orgrimmar: pond in the Valley of Honor by the Fishing trainer
    *Undercity: canals (more junk, fewer fish)
    *Expected catch: ~20 Raw Brilliant Smallfish, ~60 Raw Longjaw Mud Snapper, ~30 Raw Bristle Whisker Catfish
    .skill fishing,130 >>Level Fishing to 130 in a Horde capital city
step
    .goto Thunder Bluff,51.0,52.5,-1
    .goto Undercity,62.3,43.1,-1
    >>Buy |cRXP_LOOT_Recipe: Bristle Whisker Catfish|r from |cRXP_FRIENDLY_Naal Mistrunner|r in Thunder Bluff or |cRXP_FRIENDLY_Ronald Burch|r in Undercity
    *Also buy |cRXP_LOOT_Recipe: Longjaw Mud Snapper|r (Naal Mistrunner in Thunder Bluff / Lizbeth Cromwell in Undercity) and |cRXP_LOOT_Recipe: Brilliant Smallfish|r (Sewa Mistrunner in Thunder Bluff) if you don't have them yet
    *Nobody sells these recipes in Orgrimmar — use Thunder Bluff, Undercity, or the Auction House
    .buy 6330,1 >>Buy Recipe: Bristle Whisker Catfish
    .buy 6328,1 >>Buy Recipe: Longjaw Mud Snapper (if needed)
    .buy 6325,1 >>Buy Recipe: Brilliant Smallfish (if needed, Thunder Bluff)
    +Buy (or already know) the Cooking recipes needed for 1-175
    .target Naal Mistrunner
    .target Ronald Burch
    .skill cooking,175,1
step
    .goto Thunder Bluff,50.7,53.1,-1
    .goto Undercity,62.1,44.9,-1
    .goto Orgrimmar,57.4,54.0,-1
    >>Talk to |cRXP_FRIENDLY_Aska Mistrunner|r (Thunder Bluff), |cRXP_FRIENDLY_Eunice Burch|r (Undercity), or |cRXP_FRIENDLY_Zamja|r (Orgrimmar)
    .maxskill cooking,75 >>Learn Apprentice Cooking
    .target Aska Mistrunner
    .target Eunice Burch
    .target Zamja
    .skill cooking,50,1
step
    .goto Thunder Bluff,50.7,53.1,-1
    .goto Undercity,62.1,44.9,-1
    .goto Orgrimmar,57.4,54.0,-1
    >>Learn |cRXP_LOOT_Recipe: Brilliant Smallfish|r (or |cRXP_LOOT_Recipe: Slitherskin Mackerel|r if you fished in Durotar) and cook your fish until Cooking reaches 50
    *If you are a few points short of 50, catch and cook a few more
    .use 6325
    .use 6326
    .skill cooking,50 >>Level Cooking to 50 with Brilliant Smallfish or Slitherskin Mackerel
step
    .goto Thunder Bluff,50.7,53.1,-1
    .goto Undercity,62.1,44.9,-1
    .goto Orgrimmar,57.4,54.0,-1
    >>Talk to your Cooking trainer again to learn Journeyman Cooking
    .maxskill cooking,150 >>Learn Journeyman Cooking
    .target Aska Mistrunner
    .target Eunice Burch
    .target Zamja
    .skill cooking,100,1
step
    .goto Thunder Bluff,50.7,53.1,-1
    .goto Undercity,62.1,44.9,-1
    .goto Orgrimmar,57.4,54.0,-1
    >>Learn |cRXP_LOOT_Recipe: Longjaw Mud Snapper|r and cook all your |cRXP_LOOT_Raw Longjaw Mud Snapper|r
    *Don't worry if you don't hit 100 yet — you will catch more Raw Longjaw Mud Snapper in Stonetalon Mountains
    .use 6328
    +Cook all your Raw Longjaw Mud Snapper (toward Cooking 100)

-- ============================================================================
-- Fishing (130-205) and Cooking (100-175)
-- ============================================================================

step
    #completewith next
    .goto The Barrens,63.7,38.6,30
    >>Check the Auction House first for |cRXP_LOOT_Expert Fishing - The Bass and You|r (vendor 1g), |cRXP_LOOT_Recipe: Mithril Head Trout|r (vendor 22s), and |cRXP_LOOT_Recipe: Filet of Redgill|r (vendor 1g 60s). If you buy all three on the AH, skip Booty Bay and go straight to Stonetalon Mountains.
    >>Otherwise, travel to Ratchet in The Barrens and take the boat to Booty Bay
    .zoneskip Stranglethorn Vale
    .skill fishing,205,1
step
    .goto Stranglethorn Vale,27.4,77.2
    >>Talk to |cRXP_FRIENDLY_Old Man Heming|r in Booty Bay, buy |cRXP_LOOT_Expert Fishing - The Bass and You|r, and read it (requires level 20 and Fishing 125)
    .buy 16083,1 >>Buy Expert Fishing - The Bass and You
    .use 16083
    .maxskill fishing,225 >>Learn Expert Fishing (cap 225)
    .target Old Man Heming
    .skill fishing,205,1
step
    .goto Stranglethorn Vale,28.2,74.3
    >>Talk to |cRXP_FRIENDLY_Kelsey Yance|r in Booty Bay
    .buy 17062,1 >>Buy Recipe: Mithril Head Trout
    .buy 13941,1 >>Buy Recipe: Filet of Redgill
    +Buy (or already know) Recipe: Mithril Head Trout and Recipe: Filet of Redgill
    .target Kelsey Yance
    .skill cooking,250,1
step
    .goto Stonetalon Mountains,49.7,51.2
    >>Travel/fly to Sun Rock Retreat in Stonetalon Mountains and talk to |cRXP_FRIENDLY_Kulwia|r
    *Buy 7 Nightcrawlers: you need 2 until Fishing 150, and keep the other 5 for Dustwallow Marsh
    .buy 6530,7 >>Buy 7 Nightcrawlers
    .collect 6530,7 >>Buy 7 Nightcrawlers from Kulwia
    .target Kulwia
    .skill fishing,205,1
step
    .goto Stonetalon Mountains,48.5,57.5
    >>Attach a |cRXP_LOOT_Nightcrawler|r and fish in the open water at Sun Rock Retreat until Fishing reaches 205
    *You will catch about 95 Raw Longjaw Mud Snapper and 145 Raw Bristle Whisker Catfish
    .use 6530
    .skill fishing,205 >>Level Fishing to 205 in Stonetalon Mountains
step
    .goto Desolace,26.2,69.8
    >>Fly to Shadowprey Village in Desolace and talk to |cRXP_FRIENDLY_Wulan|r (top floor of the eastern-most building)
    .buy 16072,1 >>Buy Expert Cookbook
    +Buy (or already know) Expert Cookbook
    .target Wulan
    .maxskill cooking,225,1
step
    .goto Desolace,24.1,68.2
    >>Talk to |cRXP_FRIENDLY_Innkeeper Sikewa|r in Shadowprey Village and buy 20 |cRXP_LOOT_Alterac Swiss|r for the Artisan Cooking quest later
    .buy 8932,20 >>Buy 20 Alterac Swiss
    .collect 8932,20 >>Buy 20 Alterac Swiss from Innkeeper Sikewa
    .target Innkeeper Sikewa
    .maxskill cooking,300,1
step
    .goto Desolace,24.1,68.2
    >>Cook any remaining |cRXP_LOOT_Raw Longjaw Mud Snapper|r until Cooking reaches 125, then read |cRXP_LOOT_Expert Cookbook|r immediately so you don't cap at 150
    .use 16072
    .maxskill cooking,225 >>Read Expert Cookbook at Cooking 125 (cap 225)
step
    .goto Desolace,24.1,68.2
    >>Learn |cRXP_LOOT_Recipe: Bristle Whisker Catfish|r and cook all your |cRXP_LOOT_Raw Bristle Whisker Catfish|r
    *Don't worry if you stop slightly short of 175 — you will catch more Raw Bristle Whisker Catfish in Dustwallow Marsh
    .use 6330
    +Cook all your Raw Bristle Whisker Catfish (toward Cooking 175)

-- ============================================================================
-- Artisan Fishing Quest (Fishing 205-225 & Nat Pagle)
-- ============================================================================

step
    .goto The Barrens,62.6,38.0
    >>If you have no |cRXP_LOOT_Nightcrawlers|r left, buy 5 from |cRXP_FRIENDLY_Kilxx|r in Ratchet
    .buy 6530,5 >>Buy 5 Nightcrawlers
    .collect 6530,5 >>Have 5 Nightcrawlers for Dustwallow Marsh
    .target Kilxx
    .skill fishing,225,1
step
    .goto Dustwallow Marsh,46.0,45.0
    >>Attach a |cRXP_LOOT_Nightcrawler|r and fish anywhere in the Dustwallow Marsh swamp until Fishing reaches 225
    *|cRXP_WARN_Do NOT fish in the ocean|r — stay in the inland swamp waters, and keep a Nightcrawler active so fish don't get away
    .use 6530
    .skill fishing,225 >>Level Fishing to 225 in Dustwallow Marsh swamp
step
    .goto Dustwallow Marsh,58.5,59.9
    >>Talk to |cRXP_FRIENDLY_Nat Pagle|r at Tidefury Cove (requires character level 35 and Fishing 225)
    .accept 6607 >>Accept Nat Pagle, Angler Extreme
    .target Nat Pagle
step
    .goto Stranglethorn Vale,26.0,55.0
    >>Fish along the west coast of Stranglethorn Vale (Savage Coast or Southern Savage Coast) for |cRXP_LOOT_Savage Coast Blue Sailfin|r
    *If you only catch Raw Mithril Head Trout and Raw Bristle Whisker Catfish, move to another spot along the coast (especially away from Grom'gol)
    .collect 16969,1,6607,1 >>Catch Savage Coast Blue Sailfin
step
    .goto Desolace,24.0,71.0
    >>Fish along the coast at Shadowprey Village in Desolace for |cRXP_LOOT_Sar'theris Striker|r
    *If you only catch Raw Mithril Head Trout and Raw Bristle Whisker Catfish, move to another spot along the coast
    .collect 16968,1,6607,1 >>Catch Sar'theris Striker
step
    .goto Swamp of Sorrows,90.4,73.5
    >>Fish along the east coast of Swamp of Sorrows (Misty Reed Strand) for |cRXP_LOOT_Misty Reed Mahi Mahi|r
    *The small islands just off the coast keep you away from murlocs, just verify your subzone still says Misty Reed Strand
    .collect 16970,1,6607,1 >>Catch Misty Reed Mahi Mahi
step
    .goto Feralas,75.4,44.3
    >>If you didn't save an |cRXP_LOOT_Aquadynamic Fish Attractor|r, buy |cRXP_LOOT_Bright Baubles|r from |cRXP_FRIENDLY_Sheendra Tallgrass|r in Camp Mojache before fishing in Verdantis River
    .buy 6532,2 >>Buy Bright Baubles
    .goto Feralas,62.8,51.5
    >>Attach your |cRXP_LOOT_Aquadynamic Fish Attractor|r or |cRXP_LOOT_Bright Baubles|r and fish in the Verdantis River (just west of the main road bridge) for |cRXP_LOOT_Feralas Ahi|r
    .use 6533
    .use 6532
    .collect 16967,1,6607,1 >>Catch Feralas Ahi
    .target Sheendra Tallgrass
step
    .goto Dustwallow Marsh,58.5,59.9
    >>Return to |cRXP_FRIENDLY_Nat Pagle|r in Dustwallow Marsh
    .turnin 6607 >>Turn in Nat Pagle, Angler Extreme (unlocks Artisan Fishing, cap 300)
    .target Nat Pagle

-- ============================================================================
-- Leveling Fishing to 255 and Cooking to 225
-- ============================================================================

step
    .goto Dustwallow Marsh,46.0,45.0
    >>Keep fishing in the Dustwallow Marsh swamp until Fishing reaches 255
    *|cRXP_WARN_Do NOT fish in the ocean|r — ocean catches Raw Rockscale Cod instead of Raw Mithril Head Trout
    .skill fishing,255 >>Level Fishing to 255 in Dustwallow Marsh swamp
step
    .goto Dustwallow Marsh,36.4,31.8
    >>Return to Brackenwall Village (or drop a campfire) to cook:
    *1) Finish cooking any |cRXP_LOOT_Raw Bristle Whisker Catfish|r if Cooking is still below 175
    *2) Learn |cRXP_LOOT_Recipe: Mithril Head Trout|r and cook |cRXP_LOOT_Raw Mithril Head Trout|r until Cooking reaches 225
    *|cRXP_WARN_Keep your remaining Raw Mithril Head Trout|r to cook after the Artisan Cooking quest!
    .use 17062
    .skill cooking,225 >>Level Cooking to 225 with Mithril Headed Trout

-- ============================================================================
-- Artisan Cooking Quest (Tanaris)
-- ============================================================================

step
    .goto Tanaris,52.6,28.0
    >>Fly to Gadgetzan in Tanaris and talk to |cRXP_FRIENDLY_Dirge Quikcleave|r inside the inn (requires level 35 and Cooking 225)
    *If you are high level, enable low-level quest tracking to see his exclamation mark
    .accept 6610 >>Accept Clamlette Surprise
    .target Dirge Quikcleave
step
    .goto Tanaris,48.0,36.0
    >>Kill Rocs, Fire Rocs, and Searing Rocs around Tanaris for 12 |cRXP_LOOT_Giant Egg|r
    .collect 12207,12,6610,1 >>Collect 12 Giant Eggs
    .mob Roc
    .mob Fire Roc
    .mob Searing Roc
step
    .goto Tanaris,68.5,41.5
    >>Kill Steeljaw Snappers and Surf Gliders along the eastern coast of Tanaris and open Big-mouth Clams for 10 |cRXP_LOOT_Zesty Clam Meat|r
    .collect 7974,10,6610,1 >>Collect 10 Zesty Clam Meat
    .mob Steeljaw Snapper
    .mob Surf Glider
step
    .goto Tanaris,52.6,28.0
    >>Ensure you have 12 Giant Eggs, 10 Zesty Clam Meat, and 20 Alterac Swiss, then return to |cRXP_FRIENDLY_Dirge Quikcleave|r in Gadgetzan
    .turnin 6610 >>Turn in Clamlette Surprise (unlocks Artisan Cooking, cap 300)
    .target Dirge Quikcleave

-- ============================================================================
-- Fishing to 300 in Feralas & Cooking to 300
-- ============================================================================

step
    .goto Feralas,75.4,44.3
    >>Fly to Camp Mojache in Feralas and talk to |cRXP_FRIENDLY_Sheendra Tallgrass|r
    .buy 6532,12 >>Buy 12 Bright Baubles
    .collect 6532,12 >>Buy 12 Bright Baubles from Sheendra Tallgrass
    .target Sheendra Tallgrass
    .skill fishing,300,1
step
    .goto Feralas,62.8,51.5
    >>Attach |cRXP_LOOT_Bright Baubles|r (reapply every 10 minutes) and fish in the Verdantis River / lakes in Feralas until Fishing reaches 300
    *|cRXP_WARN_Any lake or river in Feralas works EXCEPT Jademir Lake|r
    .use 6532
    .skill fishing,300 >>Level Fishing to 300 in Feralas
step
    .goto Feralas,75.4,44.3
    >>Cook your remaining |cRXP_LOOT_Raw Mithril Head Trout|r into |cRXP_LOOT_Mithril Headed Trout|r until Cooking reaches 250
    .skill cooking,250 >>Level Cooking to 250 with Mithril Headed Trout
step
    .goto Feralas,75.4,44.3
    >>Learn |cRXP_LOOT_Recipe: Filet of Redgill|r and cook your |cRXP_LOOT_Raw Redgill|r into |cRXP_LOOT_Filet of Redgill|r until Cooking reaches 300
    *If you run out of Raw Redgill before 300, fish a little more in Feralas
    .use 13941
    .skill cooking,300 >>Level Cooking to 300 with Filet of Redgill
]])
