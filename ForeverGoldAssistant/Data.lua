local _, FGA = ...

-- Curated high-demand Classic / WoW: Forever items for realm farming & deal scanning.
-- Each entry: { id = <itemID>, name = <fallbackName>, category = <string>, note = <string> }
FGA.FARM_ITEMS = {
    -- Herbalism
    { id = 13468, name = "Black Lotus", category = "Herbalism", note = "EPL / Winterspring / Silithus / Burning Steppes" },
    { id = 13467, name = "Icecap", category = "Herbalism", note = "Winterspring" },
    { id = 13466, name = "Plaguebloom", category = "Herbalism", note = "EPL / WPL / Felwood" },
    { id = 13465, name = "Mountain Silversage", category = "Herbalism", note = "Winterspring / EPL / Felwood / Azshara" },
    { id = 13464, name = "Golden Sansam", category = "Herbalism", note = "Azshara / Un'Goro / Feralas / Felwood" },
    { id = 13463, name = "Dreamfoil", category = "Herbalism", note = "Un'Goro / Azshara / EPL / Burning Steppes" },
    { id = 8838,  name = "Sungrass", category = "Herbalism", note = "Hinterlands / Feralas / Felwood / Un'Goro" },
    { id = 8839,  name = "Blindweed", category = "Herbalism", note = "Swamp of Sorrows" },
    { id = 8845,  name = "Ghost Mushroom", category = "Herbalism", note = "Hinterlands (Skulk Rock) / Maraudon" },
    { id = 8846,  name = "Gromsblood", category = "Herbalism", note = "Felwood / Blasted Lands / Desolace" },
    { id = 3821,  name = "Goldthorn", category = "Herbalism", note = "Arathi / Dustwallow / STV / Swamp of Sorrows" },
    { id = 3356,  name = "Kingsblood", category = "Herbalism", note = "Ashenvale / Stonetalon / Wetlands / Hillsbrad" },
    { id = 3357,  name = "Liferoot", category = "Herbalism", note = "Wetlands / STV / Hinterlands (waterways)" },
    { id = 2450,  name = "Briarthorn", category = "Herbalism", note = "Barrens / Silverpine / Redridge / Duskwood" },
    { id = 2452,  name = "Swiftthistle", category = "Herbalism", note = "Bonus drop from Briarthorn & Mageroyal" },
    { id = 3820,  name = "Stranglekelp", category = "Herbalism", note = "Coastal waters (Darkshore / Wetlands / STV)" },

    -- Mining & Smelting
    { id = 12363, name = "Arcane Crystal", category = "Mining", note = "Rich Thorium Veins (EPL / Winterspring / Silithus)" },
    { id = 12360, name = "Arcanite Bar", category = "Mining", note = "Alchemy transmute (Thorium Bar + Arcane Crystal)" },
    { id = 12359, name = "Thorium Bar", category = "Mining", note = "Un'Goro / Winterspring / EPL / Burning Steppes" },
    { id = 10620, name = "Thorium Ore", category = "Mining", note = "Rich & Small Thorium Veins" },
    { id = 3860,  name = "Mithril Bar", category = "Mining", note = "Badlands / Tanaris / Hinterlands / Felwood" },
    { id = 3577,  name = "Gold Bar", category = "Mining", note = "Rare spawn in Iron/Mithril zones" },
    { id = 3575,  name = "Iron Bar", category = "Mining", note = "Thousand Needles / Arathi / Alterac / Desolace" },
    { id = 2840,  name = "Copper Bar", category = "Mining", note = "Starter zones" },
    { id = 12361, name = "Blue Sapphire", category = "Mining", note = "Rich Thorium Veins" },
    { id = 12364, name = "Huge Emerald", category = "Mining", note = "Rich Thorium Veins" },

    -- Fishing
    { id = 13422, name = "Stonescale Eel", category = "Fishing", note = "Azshara / Tanaris / Feralas / STV" },
    { id = 13759, name = "Raw Nightfin Snapper", category = "Fishing", note = "Nighttime (Moonglade / Feralas / Felwood)" },
    { id = 13756, name = "Raw Summer Bass", category = "Fishing", note = "Daytime summer (Azshara / Bay of Storms)" },
    { id = 13760, name = "Raw Sunscale Salmon", category = "Fishing", note = "Winterspring / Un'Goro / Felwood" },
    { id = 6359,  name = "Firefin Snapper", category = "Fishing", note = "STV / Wetlands / Tanaris / Azshara" },
    { id = 6358,  name = "Oily Blackmouth", category = "Fishing", note = "Barrens / Darkshore / Westfall / STV" },
    { id = 13926, name = "Golden Pearl", category = "Fishing", note = "Big-mouth Clams (Azshara / Tanaris / STV)" },

    -- Skinning & Leather
    { id = 15407, name = "Cured Rugged Hide", category = "Leather", note = "Salt Shaker 3-day cooldown" },
    { id = 8170,  name = "Rugged Leather", category = "Leather", note = "50-60 beasts (Winterspring / EPL / Un'Goro)" },
    { id = 15417, name = "Devilsaur Leather", category = "Leather", note = "Un'Goro Crater Devilsaurs" },
    { id = 4304,  name = "Thick Leather", category = "Leather", note = "40-50 beasts (Feralas / Tanaris / Hinterlands)" },
    { id = 4234,  name = "Heavy Leather", category = "Leather", note = "30-40 beasts (STV / Desolace / Arathi)" },
    { id = 12810, name = "Enchanted Leather", category = "Leather", note = "Enchanting transmute" },

    -- Elementals, Cloth & Misc
    { id = 7078,  name = "Essence of Fire", category = "Elemental", note = "Felwood / Molten Core / Un'Goro" },
    { id = 7080,  name = "Essence of Water", category = "Elemental", note = "Felwood / EPL / Azshara" },
    { id = 7082,  name = "Essence of Air", category = "Elemental", note = "Silithus (Twilight's Hammer / Air Elementals)" },
    { id = 7076,  name = "Essence of Earth", category = "Elemental", note = "Silithus / Maraudon / Badlands" },
    { id = 12808, name = "Essence of Undeath", category = "Elemental", note = "EPL / WPL / Stratholme / Scholomance" },
    { id = 12803, name = "Living Essence", category = "Elemental", note = "Felwood / Un'Goro / Dire Maul East" },
    { id = 7068,  name = "Elemental Fire", category = "Elemental", note = "Arathi / Un'Goro / Searing Gorge" },
    { id = 7067,  name = "Elemental Earth", category = "Elemental", note = "Badlands / Arathi / Maraudon" },
    { id = 14047, name = "Runecloth", category = "Cloth", note = "50-60 humanoids" },
    { id = 14342, name = "Mooncloth", category = "Cloth", note = "Tailoring 4-day cooldown (2x Felcloth)" },
    { id = 14256, name = "Felcloth", category = "Cloth", note = "Azshara / Felwood Satyrs" },
    { id = 16203, name = "Greater Eternal Essence", category = "Enchanting", note = "Disenchant 56-60 greens/blues" },
    { id = 14344, name = "Large Brilliant Shard", category = "Enchanting", note = "Disenchant 55-60 dungeon blues" },
    { id = 16204, name = "Illusion Dust", category = "Enchanting", note = "Disenchant 56-60 greens" },
}

-- Additional popular consumables & crafted items checked in Market Deals
FGA.POPULAR_ITEMS = {
    { id = 13510, name = "Flask of the Titans" },
    { id = 13511, name = "Flask of Distilled Wisdom" },
    { id = 13512, name = "Flask of Supreme Power" },
    { id = 13452, name = "Elixir of the Mongoose" },
    { id = 13454, name = "Greater Arcane Elixir" },
    { id = 13445, name = "Elixir of Superior Defense" },
    { id = 13457, name = "Greater Fire Protection Potion" },
    { id = 13458, name = "Greater Nature Protection Potion" },
    { id = 13459, name = "Greater Shadow Protection Potion" },
    { id = 13444, name = "Major Mana Potion" },
    { id = 13446, name = "Major Healing Potion" },
    { id = 9088,  name = "Gift of Arthas" },
    { id = 3825,  name = "Elixir of Fortitude" },
    { id = 13931, name = "Nightfin Soup" },
    { id = 13928, name = "Grilled Squid" },
    { id = 20452, name = "Smoked Desert Dumplings" },
    { id = 12404, name = "Dense Sharpening Stone" },
    { id = 18262, name = "Elemental Sharpening Stone" },
    { id = 20749, name = "Brilliant Wizard Oil" },
    { id = 20748, name = "Brilliant Mana Oil" },
    { id = 14155, name = "Mooncloth Bag" },
}
