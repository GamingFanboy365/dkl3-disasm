# Bonus Barrel (technical)

<!-- categories: Technical, Barrels -->

The **Bonus Barrel** is object type `$0A`. The [Warp Barrel](Warp_Barrel.md) is the same object with another parameter. For a description, see [Bonus Barrel](../casual/Bonus_Barrel.md).

<!-- infobox -->
| Bonus Barrel | |
|---|---|
| Object type | `$0A`, `OBJTYPE_BONUS_BARREL` |
| Start routine | `BonusBarrelInit`, `03:4675` |
| Update routine | `BonusBarrelUpdate`, `03:46ba` |
| Sprite | `$6D`, frame 0 |
| Parameter 0 | 0 first stage, 1 second stage, 2 warp room |
| Parameter 1 | `$80` hidden, else 0 |

## How it works

On contact the barrel becomes visible, holds the player and stores parameter 0 as the exit code `wExitCode` and the character in `wCharacterBeforeBonus`. `EnterBonusStage` (`00:049c`) then reads the number of the stage from the level header, shows the instruction screen and loads the stage. `ReturnFromBonusStage` (`00:046f`) loads the level again and puts the player at start position 2 + parameter 0, which is one of the return positions in the header. The object is not created in Time Attack.

## Positions

| Level | Stage | Barrel | Return position | Hidden |
|---|---|---|---|---|
| [Red Wharf](Red_Wharf.md) | 1 | (60,9) | (74,7) | - |
| [Red Wharf](Red_Wharf.md) | 2 | (130,2) | (132,7) | - |
| [Seabed Shanty](Seabed_Shanty.md) | 1 | (9,66) | (11,67) | - |
| [Seabed Shanty](Seabed_Shanty.md) | 2 | (49,68) | (51,67) | - |
| [Ford Knocks](Ford_Knocks.md) | 1 | (55,0) | (49,4) | - |
| [Ford Knocks](Ford_Knocks.md) | 2 | (115,9) | (124,2) | - |
| [Total Rekoil](Total_Rekoil.md) | 1 | (43,45) | (48,50) | yes |
| [Total Rekoil](Total_Rekoil.md) | 2 | (53,1) | (50,6) | - |
| [Koco Channel](Koco_Channel.md) | 1 | (70,3) | (71,3) | - |
| [Koco Channel](Koco_Channel.md) | 2 | (129,11) | (137,7) | - |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 1 | (27,46) | (26,48) | - |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 2 | (2,5) | (3,12) | - |
| [Coral Quarrel](Coral_Quarrel.md) | 1 | (27,60) | (28,59) | - |
| [Coral Quarrel](Coral_Quarrel.md) | 2 | (11,22) | (8,23) | - |
| [Minky Mischief](Minky_Mischief.md) | 1 | (28,39) | (27,36) | - |
| [Minky Mischief](Minky_Mischief.md) | 2 | (58,2) | (60,1) | - |
| [Jetty Jitters](Jetty_Jitters.md) | 1 | (149,0) | (151,3) | - |
| [Jetty Jitters](Jetty_Jitters.md) | 2 | (81,8) | (84,5) | - |
| [Black Ice Blitz](Black_Ice_Blitz.md) | 1 | (234,1) | (234,4) | yes |
| [Black Ice Blitz](Black_Ice_Blitz.md) | 2 | (201,7) | (198,5) | - |
| [Riverbank Riot](Riverbank_Riot.md) | 1 | (17,14) | (18,15) | - |
| [Riverbank Riot](Riverbank_Riot.md) | 2 | (143,15) | (144,15) | - |
| [Miller Instinct](Miller_Instinct.md) | 1 | (16,94) | (16,99) | yes |
| [Miller Instinct](Miller_Instinct.md) | 2 | (24,19) | (13,21) | - |
| [Rocketeer Rally](Rocketeer_Rally.md) | 1 | (23,91) | (24,92) | - |
| [Rocketeer Rally](Rocketeer_Rally.md) | 2 | (4,6) | (6,13) | - |
| [Vertigo Verge](Vertigo_Verge.md) | 1 | (10,34) | (13,34) | - |
| [Vertigo Verge](Vertigo_Verge.md) | 2 | (10,96) | (9,95) | - |
| [Polar Pitfalls](Polar_Pitfalls.md) | 1 | (85,10) | (87,6) | - |
| [Polar Pitfalls](Polar_Pitfalls.md) | 2 | (158,12) | (161,6) | - |
| [Surface Tension](Surface_Tension.md) | 1 | (2,3) | (2,6) | - |
| [Surface Tension](Surface_Tension.md) | 2 | (74,6) | (76,5) | yes |
| [Tundra Blunda](Tundra_Blunda.md) | 1 | (2,1) | (2,3) | yes |
| [Tundra Blunda](Tundra_Blunda.md) | 2 | (78,1) | (80,6) | yes |
| [Redwood Rampage](Redwood_Rampage.md) | 1 | (5,19) | (3,20) | - |
| [Redwood Rampage](Redwood_Rampage.md) | 2 | (41,24) | (40,25) | yes |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 1 | (53,8) | (61,7) | - |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 2 | (197,9) | (197,7) | - |
| [Footloose Falls](Footloose_Falls.md) | 1 | (6,52) | (24,51) | - |
| [Footloose Falls](Footloose_Falls.md) | 2 | (42,6) | (44,3) | - |
| [Deep Reef Grief](Deep_Reef_Grief.md) | 1 | (35,4) | (34,2) | - |
| [Deep Reef Grief](Deep_Reef_Grief.md) | 2 | (63,51) | (65,51) | - |
| [Karbine Kaos](Karbine_Kaos.md) | 1 | (66,3) | (65,6) | - |
| [Karbine Kaos](Karbine_Kaos.md) | 2 | (28,32) | (29,40) | - |
| [Simian Shimmy](Simian_Shimmy.md) | 1 | (35,16) | (35,18) | - |
| [Simian Shimmy](Simian_Shimmy.md) | 2 | (17,4) | (18,6) | - |
| [Rockface Chase](Rockface_Chase.md) | 1 | (14,35) | (10,37) | - |
| [Rockface Chase](Rockface_Chase.md) | 2 | (51,3) | (51,4) | - |
| [Tropical Tightropes](Tropical_Tightropes.md) | 1 | (75,10) | (90,6) | - |
| [Tropical Tightropes](Tropical_Tightropes.md) | 2 | (233,5) | (231,1) | - |
| [Clifftop Critters](Clifftop_Critters.md) | 1 | (5,26) | (9,22) | - |
| [Clifftop Critters](Clifftop_Critters.md) | 2 | (7,100) | (7,102) | - |
| [Rickety Rapids](Rickety_Rapids.md) | 1 | (43,36) | (50,33) | - |
| [Rickety Rapids](Rickety_Rapids.md) | 2 | (2,4) | (3,5) | - |
| [Bazuka Bombard](Bazuka_Bombard.md) | 1 | (11,43) | (8,48) | - |
| [Bazuka Bombard](Bazuka_Bombard.md) | 2 | (54,14) | (63,22) | - |
| [Ugly Ducting](Ugly_Ducting.md) | 1 | (3,43) | (4,43) | - |
| [Ugly Ducting](Ugly_Ducting.md) | 2 | (47,13) | (45,13) | - |
| [Stalagmite Frights](Stalagmite_Frights.md) | 1 | (64,3) | (63,6) | - |
| [Stalagmite Frights](Stalagmite_Frights.md) | 2 | (8,27) | (5,33) | - |
| [Whiplash Dash](Whiplash_Dash.md) | 1 | (193,4) | (190,4) | - |
| [Whiplash Dash](Whiplash_Dash.md) | 2 | (194,7) | (190,4) | - |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 | (73,35) | (76,31) | - |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 2 | (5,2) | (4,8) | - |
| [Haunted Hollows](Haunted_Hollows.md) | 1 | (31,48) | (30,49) | - |
| [Haunted Hollows](Haunted_Hollows.md) | 2 | (27,14) | (24,19) | - |
| [Rainforest Rumble](Rainforest_Rumble.md) | 1 | (209,6) | (212,3) | - |
| [Rainforest Rumble](Rainforest_Rumble.md) | 2 | (2,2) | (16,4) | - |
| [Barrel Boulevard](Barrel_Boulevard.md) | 1 | (41,20) | (51,23) | - |
| [Barrel Boulevard](Barrel_Boulevard.md) | 2 | (46,70) | (47,69) | - |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 1 | (29,35) | (27,34) | - |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 2 | (33,51) | (32,53) | - |

## Differences between builds

After a failed stage the English prototype always changes the player back to the character that entered. v1.0 does this only for an animal. The barrels were moved in Simian Shimmy and Bazuka Bombard, among others.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `BonusBarrelInit` | `03:4675` | `03:4675` | `03:467f` | `03:4675` | `03:4675` |
| `BonusBarrelUpdate` | `03:46ba` | `03:46ba` | `03:46c4` | `03:46ba` | `03:46ba` |
| `EnterBonusStage` | `00:049c` | `00:049c` | `00:049c` | `00:0489` | `00:045c` |
| `ReturnFromBonusStage` | `00:046f` | `00:046f` | `00:046f` | `00:045c` | `00:042f` |

## See also

- [Bonus Barrel](../casual/Bonus_Barrel.md)
- [Bonus Stage Format](Bonus_Stage_Format.md)
