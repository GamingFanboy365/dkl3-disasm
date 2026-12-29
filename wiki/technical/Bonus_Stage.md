# Bonus stage (technical)

<!-- categories: Technical, Places and modes -->

A **bonus stage** is loaded like a level but from a second set of tables, and it returns to the level it came from. The rules for players are on [Bonus stage](../casual/Bonus_Stage.md), the bytes of a header on [Bonus stage format](Bonus_Stage_Format.md).

<!-- infobox -->
| Bonus stage | |
|---|---|
| Stages | 72, and 6 warp rooms |
| Headers | `BonusHeaderPointers`, `10:447f` |
| Enter | `EnterBonusStage`, `00:049c` |
| Rules | `LoadBonusRules`, `00:31df` |
| Goal picture | `BonusStageIntroScreen`, `05:61fc` |
| Clock | `UpdateBonusTimer`, `05:47f4` |
| Leave | `LeaveBonusStage`, `00:043d` |
| Song | `$07`, intro picture `$06` |

## Entering

A level header names up to three bonus stages. A [Bonus Barrel](Bonus_Barrel.md) holds the index 0, 1 or 2 and ends the level loop with that number as `wExitCode`. `EnterBonusStage` stores it in `hBonusIndex`, keeps the level number in `hParentLevel`, reads the stage number from the header copy and sets bit 7 of the level number, so that the loader takes the bonus tables.

`LoadBonusRules` copies three header bytes to `$C5EC`-`$C5EE`: type, time, count.

| `$C5EC` | Meaning |
|--:|---|
| 0 | Find the Token |
| 1 | Collect the Stars |
| 2 | Bash the Baddies |
| 3 | Warp room |
| `$FE` | Back from a bonus stage |
| `$FF` | Normal level |

## Rules

- **Time.** The timer is BCD and falls once every 64 frames. At 0 the failure jingle (`$09`) plays and the stage ends.
- **Stars.** Stars are the loose bananas of a normal level with another picture. They use the banana counter, so the player's bananas are set aside in `hSavedBananas` and put back on leaving.
- **Baddies.** `DespawnObject` (`00:2596`) subtracts one from `$C5EE` for each enemy that is defeated.
- **The coin.** `BonusStageCoinInit` (`03:4a10`) places the coin, but it stays hidden until `$C5EE` is 0. For "Find the Token" that is so from the start. Taking it sets `wStageCleared`, plays song `$08` and ends the stage with exit code 3.
- **A coin that is already owned** gets type `$11` and the outline sprite `$7E`. It still ends the stage but adds nothing.
- **Hits and falls** end the stage without a lost life (`HurtPlayer`, `05:514e`).

## Leaving

If the stage was won, `LeaveBonusStage` sets bit 3, 4 or 5 of `hLevelFlags`. When the number of set bits equals the number of stages in the level, bit 6 is set too. `ReturnFromBonusStage` (`00:046f`) loads the level again and puts the Kongs at start position 2 + index. An animal is turned back into the Kong that entered.

## Warp rooms

The six warp rooms use the same tables. Their type is 3: there is no goal picture, no clock and no coin. An invisible [exit trigger](Warp_Barrel.md) ends them, and the level goes on at start position 4. The time field holds 10 and is not used.

## All stages

Time is in units of 64 frames. All numbers are decimal here; the ROM stores time and count in BCD.

| ID | Level | No. | Type | Time | Count | Size | Header |
|--:|---|---|---|--:|--:|---|---|
| `$00` | [Seabed Shanty](Seabed_Shanty.md) | 1 | Baddies | 30 | 5 | 21 x 14 | `10:4661` |
| `$01` | [Seabed Shanty](Seabed_Shanty.md) | 2 | Stars | 30 | 42 | 24 x 14 | `10:466f` |
| `$02` | [Coral Quarrel](Coral_Quarrel.md) | 1 | Token | 20 | - | 33 x 7 | `10:467d` |
| `$03` | [Coral Quarrel](Coral_Quarrel.md) | 2 | Stars | 20 | 12 | 22 x 11 | `10:468b` |
| `$04` | [Deep Reef Grief](Deep_Reef_Grief.md) | 1 | Stars | 30 | 32 | 19 x 14 | `10:4699` |
| `$05` | [Deep Reef Grief](Deep_Reef_Grief.md) | 2 | Token | 40 | - | 19 x 17 | `10:46a7` |
| `$06` | [Total Rekoil](Total_Rekoil.md) | 1 | Baddies | 20 | 4 | 23 x 7 | `10:451b` |
| `$07` | [Total Rekoil](Total_Rekoil.md) | 2 | Stars | 20 | 22 | 22 x 9 | `10:4529` |
| `$08` | [Liftshaft Lottery](Liftshaft_Lottery.md) | 1 | Stars | 35 | 33 | 18 x 15 | `10:4537` |
| `$09` | [Liftshaft Lottery](Liftshaft_Lottery.md) | 2 | Token | 30 | - | 24 x 15 | `10:4545` |
| `$0A` | [Miller Instinct](Miller_Instinct.md) | 1 | Stars | 30 | 36 | 27 x 11 | `10:4553` |
| `$0B` | [Miller Instinct](Miller_Instinct.md) | 2 | Token | 20 | - | 15 x 12 | `10:4561` |
| `$0C` | [Koco Channel](Koco_Channel.md) | 1 | Token | 20 | - | 41 x 12 | `10:45ff` |
| `$0D` | [Koco Channel](Koco_Channel.md) | 2 | Stars | 35 | 30 | 30 x 10 | `10:460d` |
| `$0E` | [Riverbank Riot](Riverbank_Riot.md) | 1 | Token | 20 | - | 32 x 9 | `10:461b` |
| `$0F` | [Riverbank Riot](Riverbank_Riot.md) | 2 | Baddies | 25 | 6 | 19 x 13 | `10:4629` |
| `$10` | [Surface Tension](Surface_Tension.md) | 1 | Baddies | 15 | 4 | 23 x 10 | `10:4637` |
| `$11` | [Surface Tension](Surface_Tension.md) | 2 | Token | 25 | - | 28 x 12 | `10:4645` |
| `$12` | [Polar Pitfalls](Polar_Pitfalls.md) | 1 | Token | 15 | - | 29 x 8 | `10:46c3` |
| `$13` | [Polar Pitfalls](Polar_Pitfalls.md) | 2 | Baddies | 15 | 4 | 30 x 13 | `10:46d1` |
| `$14` | [Tundra Blunda](Tundra_Blunda.md) | 1 | Baddies | 25 | 3 | 25 x 9 | `10:46df` |
| `$15` | [Tundra Blunda](Tundra_Blunda.md) | 2 | Token | 20 | - | 36 x 11 | `10:46ed` |
| `$16` | [Black Ice Blitz](Black_Ice_Blitz.md) | 2 | Stars | 10 | 18 | 43 x 8 | `10:46fb` |
| `$17` | [Black Ice Blitz](Black_Ice_Blitz.md) | 1 | Token | 15 | - | 22 x 9 | `10:4709` |
| `$18` | [Red Wharf](Red_Wharf.md) | 1 | Token | 15 | - | 25 x 8 | `10:458b` |
| `$19` | [Red Wharf](Red_Wharf.md) | 2 | Stars | 15 | 15 | 15 x 12 | `10:4599` |
| `$1A` | [Ford Knocks](Ford_Knocks.md) | 1 | Baddies | 15 | 2 | 25 x 10 | `10:45a7` |
| `$1B` | [Ford Knocks](Ford_Knocks.md) | 2 | Baddies | 15 | 4 | 20 x 6 | `10:45b7` |
| `$1C` | [Jetty Jitters](Jetty_Jitters.md) | 1 | Token | 20 | - | 34 x 11 | `10:45c7` |
| `$1D` | [Jetty Jitters](Jetty_Jitters.md) | 2 | Stars | 40 | 63 | 33 x 13 | `10:45d5` |
| `$1E` | [Minky Mischief](Minky_Mischief.md) | 1 | Stars | 20 | 22 | 13 x 21 | `10:4717` |
| `$1F` | [Minky Mischief](Minky_Mischief.md) | 2 | Token | 40 | - | 25 x 16 | `10:4725` |
| `$20` | [Redwood Rampage](Redwood_Rampage.md) | 1 | Token | 30 | - | 14 x 28 | `10:4733` |
| `$21` | [Redwood Rampage](Redwood_Rampage.md) | 2 | Baddies | 40 | 8 | 14 x 26 | `10:4741` |
| `$22` | [Simian Shimmy](Simian_Shimmy.md) | 1 | Stars | 20 | 27 | 16 x 16 | `10:474f` |
| `$23` | [Simian Shimmy](Simian_Shimmy.md) | 2 | Token | 40 | - | 23 x 17 | `10:475d` |
| `$24` | [Vertigo Verge](Vertigo_Verge.md) | 1 | Stars | 30 | 11 | 14 x 11 | `10:476b` |
| `$25` | [Vertigo Verge](Vertigo_Verge.md) | 2 | Token | 20 | - | 20 x 17 | `10:4779` |
| `$26` | [Rockface Chase](Rockface_Chase.md) | 1 | Baddies | 20 | 5 | 44 x 10 | `10:4787` |
| `$27` | [Rockface Chase](Rockface_Chase.md) | 2 | Stars | 20 | 27 | 20 x 15 | `10:4795` |
| `$28` | [Clifftop Critters](Clifftop_Critters.md) | 1 | Stars | 20 | 8 | 14 x 11 | `10:47a3` |
| `$29` | [Clifftop Critters](Clifftop_Critters.md) | 2 | Token | 30 | - | 13 x 23 | `10:47b1` |
| `$2A` | [Rocketeer Rally](Rocketeer_Rally.md) | 1 | Stars | 40 | 8 | 14 x 23 | `10:47bf` |
| `$2B` | [Rocketeer Rally](Rocketeer_Rally.md) | 2 | Stars | 25 | 6 | 12 x 26 | `10:47cd` |
| `$2C` | [Footloose Falls](Footloose_Falls.md) | 1 | Stars | 35 | 18 | 18 x 19 | `10:47db` |
| `$2D` | [Footloose Falls](Footloose_Falls.md) | 2 | Token | 20 | - | 10 x 20 | `10:47e9` |
| `$2E` | [Rickety Rapids](Rickety_Rapids.md) | 1 | Token | 30 | - | 16 x 22 | `10:47f7` |
| `$2F` | [Rickety Rapids](Rickety_Rapids.md) | 2 | Stars | 20 | 6 | 12 x 22 | `10:4805` |
| `$30` | [Stalagmite Frights](Stalagmite_Frights.md) | 1 | Token | 20 | - | 30 x 9 | `10:4813` |
| `$31` | [Stalagmite Frights](Stalagmite_Frights.md) | 2 | Token | 30 | - | 22 x 15 | `10:4821` |
| `$32` | [Haunted Hollows](Haunted_Hollows.md) | 1 | Stars | 20 | 12 | 29 x 9 | `10:482f` |
| `$33` | [Haunted Hollows](Haunted_Hollows.md) | 2 | Baddies | 40 | 9 | 45 x 11 | `10:483d` |
| `$34` | [Ghoulish Grotto](Ghoulish_Grotto.md) | 1 | Stars | 20 | 20 | 15 x 25 | `10:484b` |
| `$35` | [Ghoulish Grotto](Ghoulish_Grotto.md) | 2 | Baddies | 30 | 5 | 34 x 11 | `10:4859` |
| `$36` | [Jungle Jeopardy](Jungle_Jeopardy.md) | 1 | Stars | 20 | 18 | 31 x 9 | `10:4867` |
| `$37` | [Jungle Jeopardy](Jungle_Jeopardy.md) | 2 | Token | 30 | - | 35 x 7 | `10:4875` |
| `$38` | [Tropical Tightropes](Tropical_Tightropes.md) | 1 | Stars | 35 | 9 | 28 x 9 | `10:4883` |
| `$39` | [Tropical Tightropes](Tropical_Tightropes.md) | 2 | Token | 15 | - | 37 x 7 | `10:4891` |
| `$3A` | [Rainforest Rumble](Rainforest_Rumble.md) | 1 | Stars | 20 | 12 | 23 x 15 | `10:489f` |
| `$3B` | [Rainforest Rumble](Rainforest_Rumble.md) | 2 | Stars | 20 | 4 | 20 x 14 | `10:48ad` |
| `$3C` | [Karbine Kaos](Karbine_Kaos.md) | 1 | Token | 30 | - | 25 x 9 | `10:48bb` |
| `$3D` | [Karbine Kaos](Karbine_Kaos.md) | 2 | Stars | 20 | 9 | 21 x 8 | `10:48c9` |
| `$3E` | [Bazuka Bombard](Bazuka_Bombard.md) | 1 | Stars | 20 | 11 | 13 x 34 | `10:48d7` |
| `$3F` | [Bazuka Bombard](Bazuka_Bombard.md) | 2 | Baddies | 20 | 6 | 26 x 14 | `10:48e5` |
| `$40` | [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 | Stars | 20 | 18 | 32 x 7 | `10:48f3` |
| `$41` | [Kuchuka Karnage](Kuchuka_Karnage.md) | 2 | Stars | 20 | 13 | 14 x 27 | `10:4901` |
| `$42` | [Barrel Boulevard](Barrel_Boulevard.md) | 1 | Stars | 20 | 16 | 21 x 13 | `10:490f` |
| `$43` | [Barrel Boulevard](Barrel_Boulevard.md) | 2 | Token | 20 | - | 21 x 13 | `10:491d` |
| `$44` | [Ugly Ducting](Ugly_Ducting.md) | 1 | Stars | 30 | 19 | 16 x 18 | `10:492b` |
| `$45` | [Ugly Ducting](Ugly_Ducting.md) | 2 | Baddies | 20 | 5 | 16 x 12 | `10:4939` |
| `$46` | [Whiplash Dash](Whiplash_Dash.md) | 1 | Stars | 35 | 9 | 22 x 6 | `10:4947` |
| `$47` | [Whiplash Dash](Whiplash_Dash.md) | 2 | Stars | 10 | 15 | 30 x 8 | `10:4955` |
| `$48` | [Seabed Shanty](Seabed_Shanty.md) | warp | Warp room | - | - | 21 x 7 | `10:46b5` |
| `$49` | [Total Rekoil](Total_Rekoil.md) | warp | Warp room | - | - | 16 x 6 | `10:456f` |
| `$4A` | [Liftshaft Lottery](Liftshaft_Lottery.md) | warp | Warp room | - | - | 21 x 7 | `10:457d` |
| `$4B` | [Koco Channel](Koco_Channel.md) | warp | Warp room | - | - | 12 x 6 | `10:4653` |
| `$4C` | [Red Wharf](Red_Wharf.md) | warp | Warp room | - | - | 14 x 6 | `10:45e3` |
| `$4D` | [Ford Knocks](Ford_Knocks.md) | warp | Warp room | - | - | 11 x 9 | `10:45f1` |

## Differences between versions

15 bonus stages of the English prototype differ, for example Ford Knocks 2 with five Sneeks instead of four. In the prototype the Kong who entered always comes back in the lead. The later four builds have the same 78 stages. See [Version differences](Version_Differences.md).

## See also

- [Bonus stage](../casual/Bonus_Stage.md)
- [Bonus stage format](Bonus_Stage_Format.md)
