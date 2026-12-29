# Donkey Kong Land III wiki

Every subject has two articles:

- a **players' article** in [`casual/`](casual/), a normal game-wiki page without any code, and
- a **technical article** in [`technical/`](technical/), about how the same thing works in the ROM.

Start with [Donkey Kong Land III](casual/Donkey_Kong_Land_III.md) or, for the inner workings, the [ROM map](technical/ROM_Map.md).

## Using the articles in another wiki

[`mediawiki/`](mediawiki/) has every article in MediaWiki markup. Copy the text of a file into a new page with the same title as the article.
The pages use plain tables and categories, no templates, so they work on any MediaWiki site.

The pictures come from the game and are not part of this repository. To get them from your own ROM, under the file names the pages use:

```bash
make assets
```

```bash
python3 tools/build_wiki.py --pictures assets
```

They are then in `wiki/pictures/`, ready to upload.

## Changing an article

Edit the Markdown file in `casual/` or `technical/`, then run `make wiki`. It checks all links and writes `mediawiki/` and this page again.

## Players' articles

**Animal friends:** [Animal Friends](casual/Animal_Friends.md) · [Ellie](casual/Ellie.md) · [Enguarde](casual/Enguarde.md) · [Squawks](casual/Squawks.md) · [Squitter](casual/Squitter.md)

**Barrels:** [Animal Barrel](casual/Animal_Barrel.md) · [Barrel](casual/Barrel.md) · [Barrel Cannon](casual/Barrel_Cannon.md) · [Blinking Barrel Cannon](casual/Blinking_Barrel_Cannon.md) · [Bonus Barrel](casual/Bonus_Barrel.md) · [Booster Barrel](casual/Booster_Barrel.md) · [DK Barrel](casual/DK_Barrel.md) · [Star Barrel](casual/Star_Barrel.md) · [Steel Keg](casual/Steel_Keg.md) · [Steerable Barrel](casual/Steerable_Barrel.md) · [Warp Barrel](casual/Warp_Barrel.md)

**Blackforest Plateau:** [Arich Attack](casual/Arich_Attack.md) · [Blackforest Plateau](casual/Blackforest_Plateau.md) · [Polar Pitfalls](casual/Polar_Pitfalls.md) · [Redwood Rampage](casual/Redwood_Rampage.md) · [Rocketeer Rally](casual/Rocketeer_Rally.md) · [Surface Tension](casual/Surface_Tension.md) · [Tundra Blunda](casual/Tundra_Blunda.md) · [Vertigo Verge](casual/Vertigo_Verge.md)

**Bosses:** [Arich](casual/Arich.md) · [Arich Attack](casual/Arich_Attack.md) · [Barbos](casual/Barbos.md) · [Barbos's Bastion](casual/Barboss_Bastion.md) · [Baron K. Roolenstein](casual/Baron_K_Roolenstein.md) · [Bleak](casual/Bleak.md) · [Bleak Magic](casual/Bleak_Magic.md) · [KAOS](casual/KAOS.md) · [Krazy Kaos](casual/Krazy_Kaos.md)

**Cape Codswallop:** [Barbos's Bastion](casual/Barboss_Bastion.md) · [Cape Codswallop](casual/Cape_Codswallop.md) · [Ford Knocks](casual/Ford_Knocks.md) · [Koco Channel](casual/Koco_Channel.md) · [Liftshaft Lottery](casual/Liftshaft_Lottery.md) · [Red Wharf](casual/Red_Wharf.md) · [Seabed Shanty](casual/Seabed_Shanty.md) · [Total Rekoil](casual/Total_Rekoil.md)

**Characters:** [Baron K. Roolenstein](casual/Baron_K_Roolenstein.md) · [Bear](casual/Bear.md) · [Dixie Kong](casual/Dixie_Kong.md) · [Kiddy Kong](casual/Kiddy_Kong.md) · [Wrinkly Kong](casual/Wrinkly_Kong.md)

**Enemies:** [Bazuka](casual/Bazuka.md) · [Bazza](casual/Bazza.md) · [Booty Bird](casual/Booty_Bird.md) · [Bounty Bass](casual/Bounty_Bass.md) · [Bristles](casual/Bristles.md) · [Buzz](casual/Buzz.md) · [Enemies](casual/Enemies.md) · [Karbine](casual/Karbine.md) · [Klasp](casual/Klasp.md) · [Knik-Knak](casual/Knik-Knak.md) · [Kobble](casual/Kobble.md) · [Koco](casual/Koco.md) · [Koin](casual/Koin.md) · [Kopter](casual/Kopter.md) · [Krimp](casual/Krimp.md) · [Krumple](casual/Krumple.md) · [Krusha](casual/Krusha.md) · [Kuchuka](casual/Kuchuka.md) · [Lemguin](casual/Lemguin.md) · [Lurchin](casual/Lurchin.md) · [Minky](casual/Minky.md) · [Nid](casual/Nid.md) · [Re-Koil](casual/Re-Koil.md) · [Skidda](casual/Skidda.md) · [Sneek](casual/Sneek.md)

**Game:** [Cheat codes](casual/Cheat_Codes.md) · [Completion](casual/Completion.md) · [Credits](casual/Credits.md) · [Donkey Kong GB: Dinky Kong & Dixie Kong](casual/Donkey_Kong_GB.md) · [Donkey Kong Land III](casual/Donkey_Kong_Land_III.md) · [Glitches](casual/Glitches.md) · [Music](casual/Music.md) · [Super Game Boy](casual/Super_Game_Boy.md) · [Unused content](casual/Unused_Content.md) · [Version differences](casual/Version_Differences.md)

**Great Ape Lakes:** [Deep Reef Grief](casual/Deep_Reef_Grief.md) · [Footloose Falls](casual/Footloose_Falls.md) · [Great Ape Lakes](casual/Great_Ape_Lakes.md) · [Jungle Jeopardy](casual/Jungle_Jeopardy.md) · [Karbine Kaos](casual/Karbine_Kaos.md) · [Krazy Kaos](casual/Krazy_Kaos.md) · [Rockface Chase](casual/Rockface_Chase.md) · [Simian Shimmy](casual/Simian_Shimmy.md)

**Items:** [Banana](casual/Banana.md) · [Bear Coin](casual/Bear_Coin.md) · [Bonus Coin](casual/Bonus_Coin.md) · [DK Coin](casual/DK_Coin.md) · [Extra Life Balloon](casual/Extra_Life_Balloon.md) · [Goal Flag](casual/Goal_Flag.md) · [KONG Letters](casual/KONG_Letters.md) · [Star](casual/Star.md) · [Watch](casual/Watch.md)

**Levels:** [Arich Attack](casual/Arich_Attack.md) · [Barbos's Bastion](casual/Barboss_Bastion.md) · [Barrel Boulevard](casual/Barrel_Boulevard.md) · [Bazuka Bombard](casual/Bazuka_Bombard.md) · [Black Ice Blitz](casual/Black_Ice_Blitz.md) · [Bleak Magic](casual/Bleak_Magic.md) · [Clifftop Critters](casual/Clifftop_Critters.md) · [Coral Quarrel](casual/Coral_Quarrel.md) · [Deep Reef Grief](casual/Deep_Reef_Grief.md) · [Footloose Falls](casual/Footloose_Falls.md) · [Ford Knocks](casual/Ford_Knocks.md) · [Ghoulish Grotto](casual/Ghoulish_Grotto.md) · [Haunted Hollows](casual/Haunted_Hollows.md) · [Jetty Jitters](casual/Jetty_Jitters.md) · [Jungle Jeopardy](casual/Jungle_Jeopardy.md) · [K. Rool Duel](casual/K_Rool_Duel.md) · [K. Rool's Last Stand](casual/K_Rools_Last_Stand.md) · [Karbine Kaos](casual/Karbine_Kaos.md) · [Koco Channel](casual/Koco_Channel.md) · [Krazy Kaos](casual/Krazy_Kaos.md) · [Kuchuka Karnage](casual/Kuchuka_Karnage.md) · [Liftshaft Lottery](casual/Liftshaft_Lottery.md) · [Miller Instinct](casual/Miller_Instinct.md) · [Minky Mischief](casual/Minky_Mischief.md) · [Polar Pitfalls](casual/Polar_Pitfalls.md) · [Rainforest Rumble](casual/Rainforest_Rumble.md) · [Red Wharf](casual/Red_Wharf.md) · [Redwood Rampage](casual/Redwood_Rampage.md) · [Rickety Rapids](casual/Rickety_Rapids.md) · [Riverbank Riot](casual/Riverbank_Riot.md) · [Rocketeer Rally](casual/Rocketeer_Rally.md) · [Rockface Chase](casual/Rockface_Chase.md) · [Seabed Shanty](casual/Seabed_Shanty.md) · [Simian Shimmy](casual/Simian_Shimmy.md) · [Stalagmite Frights](casual/Stalagmite_Frights.md) · [Surface Tension](casual/Surface_Tension.md) · [Total Rekoil](casual/Total_Rekoil.md) · [Tropical Tightropes](casual/Tropical_Tightropes.md) · [Tundra Blunda](casual/Tundra_Blunda.md) · [Ugly Ducting](casual/Ugly_Ducting.md) · [Vertigo Verge](casual/Vertigo_Verge.md) · [Whiplash Dash](casual/Whiplash_Dash.md)

**Objects:** [Crumbling Platform](casual/Crumbling_Platform.md) · [Moving Platform](casual/Moving_Platform.md) · [No Animal Sign](casual/No_Animal_Sign.md) · [Rope](casual/Rope.md) · [Toboggan](casual/Toboggan.md)

**Places and modes:** [Bonus stage](casual/Bonus_Stage.md) · [Card matching game](casual/Card_Matching_Game.md) · [Cheat codes](casual/Cheat_Codes.md) · [Completion](casual/Completion.md) · [Northern Kremisphere](casual/Northern_Kremisphere.md) · [Sheepy Shop](casual/Sheepy_Shop.md) · [Time Attack](casual/Time_Attack.md) · [Wrinkly Refuge](casual/Wrinkly_Refuge.md)

**Primate Plains:** [Black Ice Blitz](casual/Black_Ice_Blitz.md) · [Bleak Magic](casual/Bleak_Magic.md) · [Coral Quarrel](casual/Coral_Quarrel.md) · [Jetty Jitters](casual/Jetty_Jitters.md) · [Miller Instinct](casual/Miller_Instinct.md) · [Minky Mischief](casual/Minky_Mischief.md) · [Primate Plains](casual/Primate_Plains.md) · [Riverbank Riot](casual/Riverbank_Riot.md)

**The Lost World:** [Barrel Boulevard](casual/Barrel_Boulevard.md) · [Ghoulish Grotto](casual/Ghoulish_Grotto.md) · [Haunted Hollows](casual/Haunted_Hollows.md) · [K. Rool's Last Stand](casual/K_Rools_Last_Stand.md) · [Kuchuka Karnage](casual/Kuchuka_Karnage.md) · [Rainforest Rumble](casual/Rainforest_Rumble.md) · [The Lost World](casual/Lost_World.md) · [Whiplash Dash](casual/Whiplash_Dash.md)

**Tin Can Valley:** [Bazuka Bombard](casual/Bazuka_Bombard.md) · [Clifftop Critters](casual/Clifftop_Critters.md) · [K. Rool Duel](casual/K_Rool_Duel.md) · [Rickety Rapids](casual/Rickety_Rapids.md) · [Stalagmite Frights](casual/Stalagmite_Frights.md) · [Tin Can Valley](casual/Tin_Can_Valley.md) · [Tropical Tightropes](casual/Tropical_Tightropes.md) · [Ugly Ducting](casual/Ugly_Ducting.md)

**Worlds:** [Blackforest Plateau](casual/Blackforest_Plateau.md) · [Cape Codswallop](casual/Cape_Codswallop.md) · [Great Ape Lakes](casual/Great_Ape_Lakes.md) · [Northern Kremisphere](casual/Northern_Kremisphere.md) · [Primate Plains](casual/Primate_Plains.md) · [The Lost World](casual/Lost_World.md) · [Tin Can Valley](casual/Tin_Can_Valley.md)

## Technical articles

**Animal friends:** [Animal Friends](technical/Animal_Friends.md) · [Ellie](technical/Ellie.md) · [Enguarde](technical/Enguarde.md) · [Squawks](technical/Squawks.md) · [Squitter](technical/Squitter.md)

**Barrels:** [Animal Barrel](technical/Animal_Barrel.md) · [Barrel](technical/Barrel.md) · [Barrel Cannon](technical/Barrel_Cannon.md) · [Blinking Barrel Cannon](technical/Blinking_Barrel_Cannon.md) · [Bonus Barrel](technical/Bonus_Barrel.md) · [Booster Barrel](technical/Booster_Barrel.md) · [DK Barrel](technical/DK_Barrel.md) · [Star Barrel](technical/Star_Barrel.md) · [Steel Keg](technical/Steel_Keg.md) · [Steerable Barrel](technical/Steerable_Barrel.md) · [Warp Barrel](technical/Warp_Barrel.md)

**Blackforest Plateau:** [Arich Attack](technical/Arich_Attack.md) · [Blackforest Plateau](technical/Blackforest_Plateau.md) · [Polar Pitfalls](technical/Polar_Pitfalls.md) · [Redwood Rampage](technical/Redwood_Rampage.md) · [Rocketeer Rally](technical/Rocketeer_Rally.md) · [Surface Tension](technical/Surface_Tension.md) · [Tundra Blunda](technical/Tundra_Blunda.md) · [Vertigo Verge](technical/Vertigo_Verge.md)

**Bosses:** [Arich](technical/Arich.md) · [Barbos](technical/Barbos.md) · [Baron K. Roolenstein](technical/Baron_K_Roolenstein.md) · [Bleak](technical/Bleak.md) · [KAOS](technical/KAOS.md)

**Cape Codswallop:** [Barbos's Bastion](technical/Barboss_Bastion.md) · [Cape Codswallop](technical/Cape_Codswallop.md) · [Ford Knocks](technical/Ford_Knocks.md) · [Koco Channel](technical/Koco_Channel.md) · [Liftshaft Lottery](technical/Liftshaft_Lottery.md) · [Red Wharf](technical/Red_Wharf.md) · [Seabed Shanty](technical/Seabed_Shanty.md) · [Total Rekoil](technical/Total_Rekoil.md)

**Characters:** [Baron K. Roolenstein](technical/Baron_K_Roolenstein.md) · [Bear](technical/Bear.md) · [Dixie Kong](technical/Dixie_Kong.md) · [Kiddy Kong](technical/Kiddy_Kong.md) · [Wrinkly Kong](technical/Wrinkly_Kong.md)

**Enemies:** [Bazuka](technical/Bazuka.md) · [Bazza](technical/Bazza.md) · [Booty Bird](technical/Booty_Bird.md) · [Bounty Bass](technical/Bounty_Bass.md) · [Bristles](technical/Bristles.md) · [Buzz](technical/Buzz.md) · [Enemies](technical/Enemies.md) · [Karbine](technical/Karbine.md) · [Klasp](technical/Klasp.md) · [Knik-Knak](technical/Knik-Knak.md) · [Kobble](technical/Kobble.md) · [Koco](technical/Koco.md) · [Koin](technical/Koin.md) · [Kopter](technical/Kopter.md) · [Krimp](technical/Krimp.md) · [Krumple](technical/Krumple.md) · [Krusha](technical/Krusha.md) · [Kuchuka](technical/Kuchuka.md) · [Lemguin](technical/Lemguin.md) · [Lurchin](technical/Lurchin.md) · [Minky](technical/Minky.md) · [Nid](technical/Nid.md) · [Re-Koil](technical/Re-Koil.md) · [Skidda](technical/Skidda.md) · [Sneek](technical/Sneek.md)

**Engine:** [Collision](technical/Collision.md) · [Color and palettes](technical/Color_and_Palettes.md) · [Main loop](technical/Main_Loop.md) · [Object system](technical/Object_System.md) · [Player engine](technical/Player_Engine.md) · [Sound engine](technical/Sound_Engine.md)

**Formats:** [Bonus stage format](technical/Bonus_Stage_Format.md) · [Color and palettes](technical/Color_and_Palettes.md) · [Compression](technical/Compression.md) · [Level format](technical/Level_Format.md) · [Metasprite format](technical/Metasprite_Format.md) · [RAM map](technical/RAM_Map.md) · [ROM map](technical/ROM_Map.md) · [Save data](technical/Save_Data.md) · [Sound engine](technical/Sound_Engine.md) · [Text format](technical/Text_Format.md) · [Tileset format](technical/Tileset_Format.md)

**Game:** [Cheat codes](technical/Cheat_Codes.md) · [Completion](technical/Completion.md) · [Credits](technical/Credits.md) · [Donkey Kong GB: Dinky Kong & Dixie Kong](technical/Donkey_Kong_GB.md) · [Donkey Kong Land III](technical/Donkey_Kong_Land_III.md) · [Glitches](technical/Glitches.md) · [Music](technical/Music.md) · [Super Game Boy](technical/Super_Game_Boy.md) · [Unused content](technical/Unused_Content.md) · [Version differences](technical/Version_Differences.md)

**Great Ape Lakes:** [Deep Reef Grief](technical/Deep_Reef_Grief.md) · [Footloose Falls](technical/Footloose_Falls.md) · [Great Ape Lakes](technical/Great_Ape_Lakes.md) · [Jungle Jeopardy](technical/Jungle_Jeopardy.md) · [Karbine Kaos](technical/Karbine_Kaos.md) · [Krazy Kaos](technical/Krazy_Kaos.md) · [Rockface Chase](technical/Rockface_Chase.md) · [Simian Shimmy](technical/Simian_Shimmy.md)

**Items:** [Banana](technical/Banana.md) · [Bear Coin](technical/Bear_Coin.md) · [Bonus Coin](technical/Bonus_Coin.md) · [DK Coin](technical/DK_Coin.md) · [Extra Life Balloon](technical/Extra_Life_Balloon.md) · [Goal Flag](technical/Goal_Flag.md) · [KONG Letters](technical/KONG_Letters.md) · [Star](technical/Star.md) · [Watch](technical/Watch.md)

**Levels:** [Arich Attack](technical/Arich_Attack.md) · [Barbos's Bastion](technical/Barboss_Bastion.md) · [Barrel Boulevard](technical/Barrel_Boulevard.md) · [Bazuka Bombard](technical/Bazuka_Bombard.md) · [Black Ice Blitz](technical/Black_Ice_Blitz.md) · [Bleak Magic](technical/Bleak_Magic.md) · [Clifftop Critters](technical/Clifftop_Critters.md) · [Coral Quarrel](technical/Coral_Quarrel.md) · [Deep Reef Grief](technical/Deep_Reef_Grief.md) · [Footloose Falls](technical/Footloose_Falls.md) · [Ford Knocks](technical/Ford_Knocks.md) · [Ghoulish Grotto](technical/Ghoulish_Grotto.md) · [Haunted Hollows](technical/Haunted_Hollows.md) · [Jetty Jitters](technical/Jetty_Jitters.md) · [Jungle Jeopardy](technical/Jungle_Jeopardy.md) · [K. Rool Duel](technical/K_Rool_Duel.md) · [K. Rool's Last Stand](technical/K_Rools_Last_Stand.md) · [Karbine Kaos](technical/Karbine_Kaos.md) · [Koco Channel](technical/Koco_Channel.md) · [Krazy Kaos](technical/Krazy_Kaos.md) · [Kuchuka Karnage](technical/Kuchuka_Karnage.md) · [Level format](technical/Level_Format.md) · [Liftshaft Lottery](technical/Liftshaft_Lottery.md) · [Miller Instinct](technical/Miller_Instinct.md) · [Minky Mischief](technical/Minky_Mischief.md) · [Polar Pitfalls](technical/Polar_Pitfalls.md) · [Rainforest Rumble](technical/Rainforest_Rumble.md) · [Red Wharf](technical/Red_Wharf.md) · [Redwood Rampage](technical/Redwood_Rampage.md) · [Rickety Rapids](technical/Rickety_Rapids.md) · [Riverbank Riot](technical/Riverbank_Riot.md) · [Rocketeer Rally](technical/Rocketeer_Rally.md) · [Rockface Chase](technical/Rockface_Chase.md) · [Seabed Shanty](technical/Seabed_Shanty.md) · [Simian Shimmy](technical/Simian_Shimmy.md) · [Stalagmite Frights](technical/Stalagmite_Frights.md) · [Surface Tension](technical/Surface_Tension.md) · [Total Rekoil](technical/Total_Rekoil.md) · [Tropical Tightropes](technical/Tropical_Tightropes.md) · [Tundra Blunda](technical/Tundra_Blunda.md) · [Ugly Ducting](technical/Ugly_Ducting.md) · [Vertigo Verge](technical/Vertigo_Verge.md) · [Whiplash Dash](technical/Whiplash_Dash.md)

**Objects:** [Crumbling Platform](technical/Crumbling_Platform.md) · [Moving Platform](technical/Moving_Platform.md) · [No Animal Sign](technical/No_Animal_Sign.md) · [Rope](technical/Rope.md) · [Toboggan](technical/Toboggan.md)

**Places and modes:** [Bonus stage](technical/Bonus_Stage.md) · [Bonus stage format](technical/Bonus_Stage_Format.md) · [Card matching game](technical/Card_Matching_Game.md) · [Cheat codes](technical/Cheat_Codes.md) · [Completion](technical/Completion.md) · [Northern Kremisphere](technical/Northern_Kremisphere.md) · [Sheepy Shop](technical/Sheepy_Shop.md) · [Time Attack](technical/Time_Attack.md) · [Wrinkly Refuge](technical/Wrinkly_Refuge.md)

**Primate Plains:** [Black Ice Blitz](technical/Black_Ice_Blitz.md) · [Bleak Magic](technical/Bleak_Magic.md) · [Coral Quarrel](technical/Coral_Quarrel.md) · [Jetty Jitters](technical/Jetty_Jitters.md) · [Miller Instinct](technical/Miller_Instinct.md) · [Minky Mischief](technical/Minky_Mischief.md) · [Primate Plains](technical/Primate_Plains.md) · [Riverbank Riot](technical/Riverbank_Riot.md)

**The Lost World:** [Barrel Boulevard](technical/Barrel_Boulevard.md) · [Ghoulish Grotto](technical/Ghoulish_Grotto.md) · [Haunted Hollows](technical/Haunted_Hollows.md) · [K. Rool's Last Stand](technical/K_Rools_Last_Stand.md) · [Kuchuka Karnage](technical/Kuchuka_Karnage.md) · [Rainforest Rumble](technical/Rainforest_Rumble.md) · [The Lost World](technical/Lost_World.md) · [Whiplash Dash](technical/Whiplash_Dash.md)

**Tin Can Valley:** [Bazuka Bombard](technical/Bazuka_Bombard.md) · [Clifftop Critters](technical/Clifftop_Critters.md) · [K. Rool Duel](technical/K_Rool_Duel.md) · [Rickety Rapids](technical/Rickety_Rapids.md) · [Stalagmite Frights](technical/Stalagmite_Frights.md) · [Tin Can Valley](technical/Tin_Can_Valley.md) · [Tropical Tightropes](technical/Tropical_Tightropes.md) · [Ugly Ducting](technical/Ugly_Ducting.md)

**Worlds:** [Blackforest Plateau](technical/Blackforest_Plateau.md) · [Cape Codswallop](technical/Cape_Codswallop.md) · [Great Ape Lakes](technical/Great_Ape_Lakes.md) · [Northern Kremisphere](technical/Northern_Kremisphere.md) · [Primate Plains](technical/Primate_Plains.md) · [The Lost World](technical/Lost_World.md) · [Tin Can Valley](technical/Tin_Can_Valley.md)
