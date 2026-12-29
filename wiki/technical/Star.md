# Star (technical)

<!-- categories: Technical, Items -->

A **star** is a [banana](Banana.md) with another picture. Both are entries of the list `wCollectibles`. For a description, see [Star](../casual/Star.md).

<!-- infobox -->
| Star | |
|---|---|
| List | `wCollectibles`, `$C200`, 20 slots of 8 bytes |
| Creation | `SpawnCollectible`, `00:2436` |
| Touch test | `CheckCollectibles`, `00:14cb` |
| Rule byte | `wC5EC` = 1 |
| Stars left | `wC5EE`, BCD |

`LoadBonusRules` (`00:31df`) reads three bytes of the stage header: the kind of stage, the time and the number, the last two in BCD. Kind 1 means stars. Each collected star takes one from `wC5EE`, and at 0 the Bonus Coin becomes active. When the stage is left, `hFFAB`, the number of bananas, is restored from `hSavedBananas`.

In every one of the 33 stages the number in the header is the same as the number of stars in the map.

## Stages

| Level | Bonus stage | Stars | Seconds | Count of map cells |
|---|--:|--:|--:|--:|
| [Red Wharf](Red_Wharf.md) | 2 | 15 | 15 | 6 |
| [Seabed Shanty](Seabed_Shanty.md) | 2 | 42 | 30 | 14 |
| [Total Rekoil](Total_Rekoil.md) | 2 | 22 | 20 | 7 |
| [Koco Channel](Koco_Channel.md) | 2 | 30 | 35 | 10 |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 1 | 33 | 35 | 11 |
| [Coral Quarrel](Coral_Quarrel.md) | 2 | 12 | 20 | 4 |
| [Minky Mischief](Minky_Mischief.md) | 1 | 22 | 20 | 8 |
| [Jetty Jitters](Jetty_Jitters.md) | 2 | 63 | 40 | 14 |
| [Black Ice Blitz](Black_Ice_Blitz.md) | 2 | 18 | 10 | 6 |
| [Miller Instinct](Miller_Instinct.md) | 1 | 36 | 30 | 11 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 1 | 8 | 40 | 8 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 2 | 6 | 25 | 6 |
| [Vertigo Verge](Vertigo_Verge.md) | 1 | 11 | 30 | 7 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 1 | 18 | 20 | 6 |
| [Footloose Falls](Footloose_Falls.md) | 1 | 18 | 35 | 3 |
| [Deep Reef Grief](Deep_Reef_Grief.md) | 1 | 32 | 30 | 12 |
| [Karbine Kaos](Karbine_Kaos.md) | 2 | 9 | 20 | 9 |
| [Simian Shimmy](Simian_Shimmy.md) | 1 | 27 | 20 | 8 |
| [Rockface Chase](Rockface_Chase.md) | 2 | 27 | 20 | 15 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 1 | 9 | 35 | 7 |
| [Clifftop Critters](Clifftop_Critters.md) | 1 | 8 | 20 | 8 |
| [Rickety Rapids](Rickety_Rapids.md) | 2 | 6 | 20 | 6 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 1 | 11 | 20 | 11 |
| [Ugly Ducting](Ugly_Ducting.md) | 1 | 19 | 30 | 13 |
| [Whiplash Dash](Whiplash_Dash.md) | 1 | 9 | 35 | 3 |
| [Whiplash Dash](Whiplash_Dash.md) | 2 | 15 | 10 | 5 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 | 18 | 20 | 6 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 2 | 13 | 20 | 5 |
| [Haunted Hollows](Haunted_Hollows.md) | 1 | 12 | 20 | 4 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 1 | 12 | 20 | 10 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 2 | 4 | 20 | 4 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 1 | 16 | 20 | 8 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 1 | 20 | 20 | 20 |

One second here is 64 frames.

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `SpawnCollectible` | `00:2436` | `00:2436` | `00:2430` | `00:2467` | `00:2421` |
| `CheckCollectibles` | `00:14cb` | `00:14cb` | `00:14c4` | `00:14fc` | `00:14b1` |
| `LoadBonusRules` | `00:31df` | `00:31df` | `00:31d9` | `00:3210` | `00:3094` |

## See also

- [Star](../casual/Star.md)
- [Bonus Stage Format](Bonus_Stage_Format.md)
