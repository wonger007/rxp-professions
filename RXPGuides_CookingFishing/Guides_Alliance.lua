-- Auto-generated from guides/alliance/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Alliance" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/alliance/01-75_Dun_Morogh.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group +Profession Leveling
#subgroup Fishing & Cooking (A)
#guideKind profession
<< Alliance
#name 1-75 Fishing - Dun Morogh (A)
#displayname 1-75 Fishing - Dun Morogh
#defaultfor Dwarf/Gnome
#next 75-300 Fishing & Cooking (A)

step
    .goto Dun Morogh,35.5,40.2
    >>Talk to |cRXP_FRIENDLY_Paxton Ganter|r at Iceflow Lake
    .maxskill fishing,75 >>Learn Apprentice Fishing from Paxton Ganter
    .target Paxton Ganter
    .skill fishing,75,1
step
    .goto Dun Morogh,31.5,44.6
    >>Talk to |cRXP_FRIENDLY_Gretta Ganter|r at Iceflow Lake
    *Also buy any |cRXP_LOOT_Aquadynamic Fish Attractor|r you see and keep it for later (Artisan Fishing quest in Feralas)
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .buy 6325,1 >>Buy Recipe: Brilliant Smallfish
    .collect 6256,1 >>Buy a Fishing Pole from Gretta Ganter
    .collect 6529,1 >>Buy at least 1 Shiny Bauble from Gretta Ganter
    .collect 6325,1 >>Buy Recipe: Brilliant Smallfish from Gretta Ganter
    .target Gretta Ganter
    .skill fishing,75,1
step
    .goto Dun Morogh,35.5,40.2
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish in Iceflow Lake until Fishing reaches 75
    *You will catch about 45 Raw Brilliant Smallfish and 30 Raw Longjaw Mud Snapper — keep all fish for Cooking
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 in Iceflow Lake
step
    .goto Dun Morogh,35.5,40.2
    >>Talk to |cRXP_FRIENDLY_Paxton Ganter|r at Iceflow Lake (requires character level 10)
    .maxskill fishing,150 >>Learn Journeyman Fishing from Paxton Ganter
    .target Paxton Ganter
]])

-- Source: guides/alliance/01-75_Elwynn_Forest.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group +Profession Leveling
#subgroup Fishing & Cooking (A)
#guideKind profession
<< Alliance
#name 1-75 Fishing - Elwynn Forest (A)
#displayname 1-75 Fishing - Elwynn Forest (Recommended)
#defaultfor Human
#next 75-300 Fishing & Cooking (A)

step
    .goto Elwynn Forest,47.6,62.3
    >>Talk to |cRXP_FRIENDLY_Lee Brown|r at Crystal Lake
    .maxskill fishing,75 >>Learn Apprentice Fishing from Lee Brown
    .target Lee Brown
    .skill fishing,75,1
step
    .goto Elwynn Forest,41.8,67.2
    >>Talk to |cRXP_FRIENDLY_Tharynn Bouden|r in Goldshire
    *Also buy any |cRXP_LOOT_Aquadynamic Fish Attractor|r you see and keep it for later (Artisan Fishing quest in Feralas)
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .buy 6325,1 >>Buy Recipe: Brilliant Smallfish
    .buy 6328,1 >>Buy Recipe: Longjaw Mud Snapper
    .collect 6256,1 >>Buy a Fishing Pole from Tharynn Bouden
    .collect 6529,1 >>Buy at least 1 Shiny Bauble from Tharynn Bouden
    .collect 6325,1 >>Buy Recipe: Brilliant Smallfish from Tharynn Bouden
    .collect 6328,1 >>Buy Recipe: Longjaw Mud Snapper from Tharynn Bouden
    .target Tharynn Bouden
    .skill fishing,75,1
step
    .goto Elwynn Forest,47.6,62.3
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish in Crystal Lake (east of Goldshire) until Fishing reaches 75
    *You will catch about 45 Raw Brilliant Smallfish and 30 Raw Longjaw Mud Snapper — keep all fish for Cooking
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 in Crystal Lake
step
    .goto Elwynn Forest,47.6,62.3
    >>Talk to |cRXP_FRIENDLY_Lee Brown|r at Crystal Lake (requires character level 10)
    .maxskill fishing,150 >>Learn Journeyman Fishing from Lee Brown
    .target Lee Brown
]])

-- Source: guides/alliance/01-75_Teldrassil.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group +Profession Leveling
#subgroup Fishing & Cooking (A)
#guideKind profession
<< Alliance
#name 1-75 Fishing - Teldrassil (A)
#displayname 1-75 Fishing - Teldrassil
#defaultfor NightElf
#next 75-300 Fishing & Cooking (A)

step
    .goto Darnassus,47.6,56.6
    >>Talk to |cRXP_FRIENDLY_Astaia|r in Darnassus (there is no Fishing trainer in Dolanaar)
    .maxskill fishing,75 >>Learn Apprentice Fishing from Astaia
    .target Astaia
    .skill fishing,75,1
step
    .goto Teldrassil,57.2,61.2
    >>Talk to |cRXP_FRIENDLY_Nyoma|r in Dolanaar
    .buy 6325,1 >>Buy Recipe: Brilliant Smallfish
    .buy 6328,1 >>Buy Recipe: Longjaw Mud Snapper
    .collect 6325,1 >>Buy Recipe: Brilliant Smallfish from Nyoma
    .collect 6328,1 >>Buy Recipe: Longjaw Mud Snapper from Nyoma
    .target Nyoma
    .skill fishing,75,1
step
    .goto Teldrassil,57.2,60.8
    >>Talk to |cRXP_FRIENDLY_Narret Shadowgrove|r in Dolanaar
    *Also buy any |cRXP_LOOT_Aquadynamic Fish Attractor|r you see and keep it for later (Artisan Fishing quest in Feralas)
    .buy 6256,1 >>Buy a Fishing Pole
    .buy 6529,2 >>Buy Shiny Baubles
    .collect 6256,1 >>Buy a Fishing Pole from Narret Shadowgrove
    .collect 6529,1 >>Buy at least 1 Shiny Bauble from Narret Shadowgrove
    .target Narret Shadowgrove
    .skill fishing,75,1
step
    .goto Teldrassil,56.0,67.5
    >>Equip your Fishing Pole, attach a |cRXP_LOOT_Shiny Bauble|r, and fish in Lake Al'Ameth (south of Dolanaar) until Fishing reaches 75
    *You will catch about 45 Raw Brilliant Smallfish and 30 Raw Longjaw Mud Snapper — keep all fish for Cooking
    .use 6529
    .skill fishing,75 >>Level Fishing to 75 in Lake Al'Ameth
step
    .goto Darnassus,47.6,56.6
    >>Return to |cRXP_FRIENDLY_Astaia|r in Darnassus (requires character level 10)
    .maxskill fishing,150 >>Learn Journeyman Fishing from Astaia
    .target Astaia
]])

-- Source: guides/alliance/01-75_Zephras_Isle.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group +Profession Leveling
#subgroup Fishing & Cooking (A)
#guideKind profession
<< Alliance
#name 1-75 Fishing - Zephras Isle (A)
#displayname 1-75 Fishing - Zephras Isle
#defaultfor Skyborne
#next 75-300 Fishing & Cooking (A)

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
    *When you reach Stormwind City in the next guide, buy Recipe: Brilliant Smallfish and Recipe: Longjaw Mud Snapper from Tharynn Bouden in Goldshire
    .maxskill fishing,150 >>Learn Journeyman Fishing
    .target Fenn Fairweather
    .target Baelann Swiftcurrent
]])

-- Source: guides/alliance/75-300_Fishing_and_Cooking_Alliance.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group +Profession Leveling
#subgroup Fishing & Cooking (A)
#guideKind profession
<< Alliance
#name 75-300 Fishing & Cooking (A)
#displayname 75-300 Fishing & Cooking

-- ============================================================================
-- Fishing (75-130) and Cooking (1-100)
-- ============================================================================

step
    .goto Stormwind City,55.1,69.8
    >>Fish in the canals of Stormwind City until Fishing reaches 130
    *Expected catch: ~20 Raw Brilliant Smallfish, ~60 Raw Longjaw Mud Snapper, ~30 Raw Bristle Whisker Catfish
    .skill fishing,130 >>Level Fishing to 130 in the Stormwind City canals
step
    .goto Stormwind City,55.1,69.8
    >>Talk to |cRXP_FRIENDLY_Catherine Leland|r in Stormwind City and buy |cRXP_LOOT_Recipe: Bristle Whisker Catfish|r
    *If you don't have Recipe: Brilliant Smallfish or Recipe: Longjaw Mud Snapper yet (e.g., from Dun Morogh or Zephras Isle), buy them from Tharynn Bouden in Goldshire (Elwynn Forest, 41.8, 67.2)
    .buy 6330,1 >>Buy Recipe: Bristle Whisker Catfish
    .collect 6330,1 >>Buy Recipe: Bristle Whisker Catfish from Catherine Leland
    .target Catherine Leland
    .skill cooking,175,1
step
    .goto Stormwind City,63.8,72.0
    >>Talk to |cRXP_FRIENDLY_Ben Trias|r in the Trade District and buy 20 |cRXP_LOOT_Alterac Swiss|r for the Artisan Cooking quest later
    .buy 8932,20 >>Buy 20 Alterac Swiss
    .collect 8932,20 >>Buy 20 Alterac Swiss from Ben Trias
    .target Ben Trias
    .maxskill cooking,300,1
step
    .goto Stormwind City,78.2,53.1
    >>Talk to |cRXP_FRIENDLY_Stephen Ryback|r in the Pig and Whistle Tavern (Old Town)
    .maxskill cooking,75 >>Learn Apprentice Cooking from Stephen Ryback
    .target Stephen Ryback
    .skill cooking,50,1
step
    .goto Stormwind City,78.2,53.1
    >>Learn |cRXP_LOOT_Recipe: Brilliant Smallfish|r and cook all your |cRXP_LOOT_Raw Brilliant Smallfish|r until Cooking reaches 50
    *If you are a few points short of 50, catch and cook a few more
    .use 6325
    .skill cooking,50 >>Level Cooking to 50 with Brilliant Smallfish
step
    .goto Stormwind City,78.2,53.1
    >>Talk to |cRXP_FRIENDLY_Stephen Ryback|r in Stormwind City again
    .maxskill cooking,150 >>Learn Journeyman Cooking from Stephen Ryback
    .target Stephen Ryback
    .skill cooking,100,1
step
    .goto Stormwind City,78.2,53.1
    >>Learn |cRXP_LOOT_Recipe: Longjaw Mud Snapper|r and cook all your |cRXP_LOOT_Raw Longjaw Mud Snapper|r
    *Don't worry if you don't reach 100 yet — you will catch more Raw Longjaw Mud Snapper in Ashenvale
    .use 6328
    .skill cooking,100 >>Level Cooking toward 100 with Longjaw Mud Snapper

-- ============================================================================
-- Fishing (130-205) and Cooking (100-175)
-- ============================================================================

step
    .goto Stranglethorn Vale,27.4,77.2
    >>Travel to Booty Bay in Stranglethorn Vale and talk to |cRXP_FRIENDLY_Old Man Heming|r. Buy |cRXP_LOOT_Expert Fishing - The Bass and You|r and read it (requires level 20 and Fishing 125)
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
    .goto Ashenvale,50.5,67.2
    >>Take the boat from Booty Bay to Ratchet, fly to Astranaar in Ashenvale, and ride south-east to Mystral Lake. Talk to |cRXP_FRIENDLY_Shandrina|r
    *Buy Expert Cookbook and 7 Nightcrawlers (2 until Fishing 150, keep 5 for Dustwallow Marsh)
    .buy 16072,1 >>Buy Expert Cookbook
    .buy 6530,7 >>Buy 7 Nightcrawlers
    .collect 16072,1 >>Buy Expert Cookbook from Shandrina
    .collect 6530,7 >>Buy 7 Nightcrawlers from Shandrina
    .target Shandrina
    .skill fishing,205,1
step
    .goto Ashenvale,49.5,69.5
    >>Attach a |cRXP_LOOT_Nightcrawler|r and fish in the open water of Mystral Lake until Fishing reaches 205
    *You will catch about 95 Raw Longjaw Mud Snapper and 145 Raw Bristle Whisker Catfish
    .use 6530
    .skill fishing,205 >>Level Fishing to 205 in Mystral Lake
step
    .goto Ashenvale,49.5,69.5
    >>Cook any remaining |cRXP_LOOT_Raw Longjaw Mud Snapper|r until Cooking reaches 125, then read |cRXP_LOOT_Expert Cookbook|r immediately so you don't cap at 150
    .use 16072
    .maxskill cooking,225 >>Read Expert Cookbook at Cooking 125 (cap 225)
step
    .goto Ashenvale,49.5,69.5
    >>Learn |cRXP_LOOT_Recipe: Bristle Whisker Catfish|r and cook all your |cRXP_LOOT_Raw Bristle Whisker Catfish|r
    *Don't worry if you stop slightly short of 175 — you will catch more Raw Bristle Whisker Catfish in Dustwallow Marsh
    .use 6330
    .skill cooking,175 >>Level Cooking to 175 with Bristle Whisker Catfish

-- ============================================================================
-- Artisan Fishing Quest (Fishing 205-225 & Nat Pagle)
-- ============================================================================

step
    .goto Dustwallow Marsh,66.5,51.0
    >>If you have no |cRXP_LOOT_Nightcrawlers|r left, buy 5 from |cRXP_FRIENDLY_Helenia Olden|r in Theramore Isle (or Kilxx in Ratchet)
    .buy 6530,5 >>Buy 5 Nightcrawlers
    .collect 6530,5 >>Have 5 Nightcrawlers for Dustwallow Marsh
    .target Helenia Olden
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
    .goto Desolace,36.0,30.0
    >>Fish along the northern coast of Desolace (around the tower) for |cRXP_LOOT_Sar'theris Striker|r
    *The map marker only highlights Shadowprey Village, but the northern coast around the tower works too and is safer for Alliance
    *If you only catch Raw Mithril Head Trout and Raw Bristle Whisker Catfish, move to another spot along the coast
    .collect 16968,1,6607,1 >>Catch Sar'theris Striker
step
    .goto Swamp of Sorrows,90.4,73.5
    >>Fish along the east coast of Swamp of Sorrows (Misty Reed Strand) for |cRXP_LOOT_Misty Reed Mahi Mahi|r
    *The small islands just off the coast keep you away from murlocs, just verify your subzone still says Misty Reed Strand
    .collect 16970,1,6607,1 >>Catch Misty Reed Mahi Mahi
step
    .goto Feralas,31.2,43.4
    >>If you didn't save an |cRXP_LOOT_Aquadynamic Fish Attractor|r, buy |cRXP_LOOT_Bright Baubles|r from |cRXP_FRIENDLY_Vivianna|r in Feathermoon Stronghold before fishing in Verdantis River
    .buy 6532,2 >>Buy Bright Baubles
    .goto Feralas,62.8,51.5
    >>Attach your |cRXP_LOOT_Aquadynamic Fish Attractor|r or |cRXP_LOOT_Bright Baubles|r and fish in the Verdantis River (just west of the main road bridge) for |cRXP_LOOT_Feralas Ahi|r
    .use 6533
    .use 6532
    .collect 16967,1,6607,1 >>Catch Feralas Ahi
    .target Vivianna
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
    .goto Dustwallow Marsh,66.5,51.0
    >>Return to Theramore Isle (or drop a campfire) to cook:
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
    .goto Feralas,31.2,43.4
    >>Fly to Feathermoon Stronghold in Feralas and talk to |cRXP_FRIENDLY_Vivianna|r
    .buy 6532,12 >>Buy 12 Bright Baubles
    .collect 6532,12 >>Buy 12 Bright Baubles from Vivianna
    .target Vivianna
    .skill fishing,300,1
step
    .goto Feralas,62.8,51.5
    >>Attach |cRXP_LOOT_Bright Baubles|r (reapply every 10 minutes) and fish in the Verdantis River / lakes in Feralas until Fishing reaches 300
    *|cRXP_WARN_Any lake or river in Feralas works EXCEPT Jademir Lake|r
    .use 6532
    .skill fishing,300 >>Level Fishing to 300 in Feralas
step
    .goto Feralas,31.2,43.4
    >>Cook your remaining |cRXP_LOOT_Raw Mithril Head Trout|r into |cRXP_LOOT_Mithril Headed Trout|r until Cooking reaches 250
    .skill cooking,250 >>Level Cooking to 250 with Mithril Headed Trout
step
    .goto Feralas,31.2,43.4
    >>Learn |cRXP_LOOT_Recipe: Filet of Redgill|r and cook your |cRXP_LOOT_Raw Redgill|r into |cRXP_LOOT_Filet of Redgill|r until Cooking reaches 300
    *If you run out of Raw Redgill before 300, fish a little more in Feralas
    .use 13941
    .skill cooking,300 >>Level Cooking to 300 with Filet of Redgill
]])
