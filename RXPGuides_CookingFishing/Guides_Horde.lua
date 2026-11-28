-- Auto-generated from guides/horde/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Horde" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/horde/01-75_Durotar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group +Profession Leveling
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
    .collect 6326,1 >>Buy Recipe: Slitherskin Mackerel from Zansoa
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
#version 1
#group +Profession Leveling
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
    .collect 6325,1 >>Buy Recipe: Brilliant Smallfish from Harn Longcast
    .collect 6328,1 >>Buy Recipe: Longjaw Mud Snapper from Harn Longcast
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
#version 1
#group +Profession Leveling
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
    .collect 6325,1 >>Buy Recipe: Brilliant Smallfish from Martine Tramblay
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
#version 1
#group +Profession Leveling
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
#version 1
#group +Profession Leveling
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
    *Nobody sells these recipes in Orgrimmar — use Thunder Bluff or the Auction House
    .buy 6330,1 >>Buy Recipe: Bristle Whisker Catfish
    .collect 6330,1 >>Have Recipe: Bristle Whisker Catfish (needed for Cooking 100-175)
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
    .skill cooking,100 >>Level Cooking toward 100 with Longjaw Mud Snapper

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
    .collect 17062,1 >>Buy Recipe: Mithril Head Trout from Kelsey Yance
    .collect 13941,1 >>Buy Recipe: Filet of Redgill from Kelsey Yance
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
    .collect 16072,1 >>Buy Expert Cookbook from Wulan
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
    .skill cooking,175 >>Level Cooking to 175 with Bristle Whisker Catfish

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
