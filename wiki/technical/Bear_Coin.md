# Bear Coin (technical)

<!-- categories: Technical, Items -->

The **Bear Coin** is the coin object, type `$14`, with parameter 0. The [Bonus Coin](Bonus_Coin.md), the [DK Coin](DK_Coin.md) and the small [watch](Watch.md) coin use the same object. For a description, see [Bear Coin](../casual/Bear_Coin.md).

<!-- infobox -->
| Bear Coin | |
|---|---|
| Object type | `$14`, `OBJTYPE_COIN` |
| Start routine | `CoinInit`, `03:4ac2` |
| Update routine | `CoinUpdate`, `03:4b1f` |
| Sprite | `$36` + parameter 0 |
| Counter | `hFFB3`, BCD, at most 99 |

## The coin object

| Parameter 0 | Coin | Sprite | Counter | Flag in `hFFE9` |
|---|---|---|--:|---|
| 0 | Bear Coin | `$36` | `hFFB3` | none |
| 1 | Bonus Coin | `$37` | `hFFB4` | bits 3-5, bit 2 for a boss |
| 2 | DK Coin | `$38` | `hFFB5` | bit 1 |
| 3 | small watch coin, never placed | `$39` | `hFFB6` | none |

A touched coin plays sound `$09` and flies to the status bar. A Bonus Coin or DK Coin that is already owned is shown crossed out (sprite `$7E`) and becomes object type `$11`. No flag is kept for Bear Coins, so they are there again the next time the level is entered (read in the code).

## Positions

| Level | Stage | Position |
|---|---|---|
| [Red Wharf](Red_Wharf.md) | level | (139,1), (1,3) |
| [Seabed Shanty](Seabed_Shanty.md) | level | (61,10), (4,16), (55,18), (53,27), (32,28), (67,38) |
| [Ford Knocks](Ford_Knocks.md) | level | (190,4), (164,5), (89,6) |
| [Total Rekoil](Total_Rekoil.md) | level | (40,24) |
| [Koco Channel](Koco_Channel.md) | level | (74,6), (9,11), (121,11) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | (2,20), (50,22), (24,36), (2,66) |
| [Coral Quarrel](Coral_Quarrel.md) | level | (43,39), (55,55) |
| [Minky Mischief](Minky_Mischief.md) | level | (42,21) |
| [Jetty Jitters](Jetty_Jitters.md) | level | (120,2), (121,2), (7,9) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | level | (56,10) |
| [Riverbank Riot](Riverbank_Riot.md) | level | (73,1), (33,15), (89,16) |
| [Miller Instinct](Miller_Instinct.md) | level | (10,30) |
| [Rocketeer Rally](Rocketeer_Rally.md) | level | (1,42), (1,82) |
| [Vertigo Verge](Vertigo_Verge.md) | level | (30,24) |
| [Polar Pitfalls](Polar_Pitfalls.md) | level | (56,1), (56,2) |
| [Surface Tension](Surface_Tension.md) | level | (24,12), (132,12) |
| [Tundra Blunda](Tundra_Blunda.md) | level | (154,6) |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | level | (101,1) |
| [Footloose Falls](Footloose_Falls.md) | level | (3,38) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | level | (59,3) |
| [Karbine Kaos](Karbine_Kaos.md) | level | (11,3), (45,5), (65,11) |
| [Simian Shimmy](Simian_Shimmy.md) | level | (43,26) |
| [Rockface Chase](Rockface_Chase.md) | level | (46,3), (39,39), (42,39), (6,61) |
| [Tropical Tightropes](Tropical_Tightropes.md) | level | (162,3), (225,6), (114,7) |
| [Clifftop Critters](Clifftop_Critters.md) | level | (22,2), (3,58), (14,58), (3,59), (30,70), (14,85) |
| [Rickety Rapids](Rickety_Rapids.md) | level | (2,47) |
| [Bazuka Bombard](Bazuka_Bombard.md) | level | (69,23), (30,52) |
| [Ugly Ducting](Ugly_Ducting.md) | level | (3,5), (3,27), (45,42), (2,44) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | (81,20) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | level | (56,11), (58,11) |
| [Haunted Hollows](Haunted_Hollows.md) | level | (41,6), (46,49), (56,52) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | (93,4) |
| [Barrel Boulevard](Barrel_Boulevard.md) | level | (42,6), (16,39), (23,53), (29,67), (29,70) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | (12,29) |

## Differences between builds

The English prototype has four Bear Coins in Tropical Tightropes (v1.0: 3). Karbine Kaos got its third coin in v1.0.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `CoinInit` | `03:4ac2` | `03:4ac2` | `03:4ac7` | `03:4ac2` | `03:4ac2` |
| `CoinUpdate` | `03:4b1f` | `03:4b1f` | `03:4b24` | `03:4b1f` | `03:4b1f` |

## See also

- [Bear Coin](../casual/Bear_Coin.md)
- [Sheepy Shop](Sheepy_Shop.md)
