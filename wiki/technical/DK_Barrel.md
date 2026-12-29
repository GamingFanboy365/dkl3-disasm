# DK Barrel (technical)

<!-- categories: Technical, Barrels -->

The **DK Barrel** is object type `$0C`. For a description, see [DK Barrel](../casual/DK_Barrel.md).

<!-- infobox -->
| DK Barrel | |
|---|---|
| Object type | `$0C`, `OBJTYPE_DK_BARREL` |
| Start routine | `DKBarrelInit`, `03:47ce` |
| Update routine | `DKBarrelUpdate`, `03:47d6` |
| Sprite | `$71`, 8 frames |
| Partner flag | `hFFAD`, bit 0 |

On contact `DKBarrelUpdate` returns at once when `hFFAD` is set. Otherwise it plays sound `$12`, starts `BarrelBreakAnim`, sets `hFFAD` and asks for a new partner icon with `wPartnerIconDirty`. It has no parameters and cannot be carried.

## Positions

| Level | Stage | Position |
|---|---|---|
| [Red Wharf](Red_Wharf.md) | level | (7,6), (91,6) |
| [Seabed Shanty](Seabed_Shanty.md) | level | (12,5), (48,11), (45,27), (10,42), (45,49), (54,58), (24,67) |
| [Ford Knocks](Ford_Knocks.md) | level | (109,3), (7,4), (68,4) |
| [Total Rekoil](Total_Rekoil.md) | level | (8,13), (26,28), (53,45) |
| [Koco Channel](Koco_Channel.md) | level | (27,1), (25,10), (96,10) |
| [Koco Channel](Koco_Channel.md) | warp room | (6,3) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | (41,10), (38,27), (7,67) |
| [Coral Quarrel](Coral_Quarrel.md) | level | (31,12), (5,36), (64,43), (50,51), (49,63), (5,69) |
| [Minky Mischief](Minky_Mischief.md) | level | (60,33), (36,38), (4,44) |
| [Jetty Jitters](Jetty_Jitters.md) | level | (154,2), (9,4), (111,4) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | level | (6,4), (110,6) |
| [Riverbank Riot](Riverbank_Riot.md) | level | (20,2), (98,9) |
| [Miller Instinct](Miller_Instinct.md) | level | (23,31), (12,67), (10,107) |
| [Rocketeer Rally](Rocketeer_Rally.md) | level | (18,45), (5,73), (21,108) |
| [Vertigo Verge](Vertigo_Verge.md) | level | (9,5), (15,60) |
| [Polar Pitfalls](Polar_Pitfalls.md) | level | (7,2), (123,4) |
| [Surface Tension](Surface_Tension.md) | level | (13,7), (112,7) |
| [Tundra Blunda](Tundra_Blunda.md) | level | (130,2), (19,4) |
| [Redwood Rampage](Redwood_Rampage.md) | level | (8,2), (37,6) |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | level | (4,3), (140,7) |
| [Footloose Falls](Footloose_Falls.md) | level | (25,43), (7,79) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | level | (6,6), (37,11), (49,14), (62,28), (46,29), (54,62) |
| [Karbine Kaos](Karbine_Kaos.md) | level | (4,4), (38,24) |
| [Simian Shimmy](Simian_Shimmy.md) | level | (22,23), (57,27) |
| [Rockface Chase](Rockface_Chase.md) | level | (23,28), (10,61) |
| [Tropical Tightropes](Tropical_Tightropes.md) | level | (13,3), (99,5) |
| [Clifftop Critters](Clifftop_Critters.md) | level | (28,3), (27,46) |
| [Rickety Rapids](Rickety_Rapids.md) | level | (8,3), (37,31), (62,52), (59,55) |
| [Bazuka Bombard](Bazuka_Bombard.md) | level | (61,21), (47,37), (68,52), (5,66) |
| [Ugly Ducting](Ugly_Ducting.md) | level | (40,20), (38,46) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | (13,20), (84,22), (9,31) |
| [Whiplash Dash](Whiplash_Dash.md) | level | (126,4), (6,9) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | level | (42,20), (7,36) |
| [Haunted Hollows](Haunted_Hollows.md) | level | (22,16), (29,28), (34,41), (51,49) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | (17,3), (108,4) |
| [Barrel Boulevard](Barrel_Boulevard.md) | level | (24,4), (10,40), (43,41) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | (5,6), (4,39), (34,44) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | bonus stage 1 | (7,3) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `DKBarrelInit` | `03:47ce` | `03:47ce` | `03:47d8` | `03:47ce` | `03:47ce` |
| `DKBarrelUpdate` | `03:47d6` | `03:47d6` | `03:47e0` | `03:47d6` | `03:47d6` |

## See also

- [DK Barrel](../casual/DK_Barrel.md)
