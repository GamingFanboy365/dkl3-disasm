# Extra Life Balloon (technical)

<!-- categories: Technical, Items -->

The **extra life balloon** is object type `$08`. For a description, see [Extra Life Balloon](../casual/Extra_Life_Balloon.md).

<!-- infobox -->
| Extra life balloon | |
|---|---|
| Object type | `$08`, `OBJTYPE_EXTRA_LIFE_BALLOON` |
| Start routine | `ExtraLifeBalloonInit`, `03:4545` |
| Update routine | `ExtraLifeBalloonUpdate`, `03:4562` |
| Sprite | `$3B` |
| Parameter 0 | `$80` invisible, else 0 |

On contact the object plays sound `$12` and starts `BalloonCollectAnim` (`03:459a`), whose first command adds a life to `hFFAA`. The number of lives stops at 255. The invisible form shows frame 2, which has no tiles. The object is not created in Time Attack.

## Positions

| Level | Stage | Form | Position |
|---|---|---|---|
| [Red Wharf](Red_Wharf.md) | level | visible | (2,3), (145,9) |
| [Red Wharf](Red_Wharf.md) | warp room | visible | (12,4) |
| [Seabed Shanty](Seabed_Shanty.md) | level | invisible | (16,10), (67,19), (5,42) |
| [Ford Knocks](Ford_Knocks.md) | level | visible | (115,5), (46,6) |
| [Total Rekoil](Total_Rekoil.md) | level | visible | (4,35) |
| [Total Rekoil](Total_Rekoil.md) | bonus stage 2 | visible | (13,4) |
| [Koco Channel](Koco_Channel.md) | level | invisible | (63,2), (119,11) |
| [Koco Channel](Koco_Channel.md) | level | visible | (123,11) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | warp room | visible | (17,2) |
| [Coral Quarrel](Coral_Quarrel.md) | level | invisible | (24,47), (56,51) |
| [Minky Mischief](Minky_Mischief.md) | level | visible | (59,21) |
| [Jetty Jitters](Jetty_Jitters.md) | level | invisible | (3,7) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | level | visible | (123,4) |
| [Rocketeer Rally](Rocketeer_Rally.md) | level | visible | (24,98) |
| [Polar Pitfalls](Polar_Pitfalls.md) | level | visible | (211,6), (211,7), (71,9) |
| [Redwood Rampage](Redwood_Rampage.md) | level | visible | (9,11), (39,12) |
| [Redwood Rampage](Redwood_Rampage.md) | bonus stage 2 | visible | (3,20) |
| [Karbine Kaos](Karbine_Kaos.md) | level | visible | (33,7) |
| [Tropical Tightropes](Tropical_Tightropes.md) | level | visible | (33,10) |
| [Clifftop Critters](Clifftop_Critters.md) | level | visible | (21,2), (2,58), (21,80), (2,109) |
| [Rickety Rapids](Rickety_Rapids.md) | level | visible | (66,17), (73,50), (75,50) |
| [Bazuka Bombard](Bazuka_Bombard.md) | level | visible | (28,37) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | bonus stage 2 | visible | (3,2) |
| [Barrel Boulevard](Barrel_Boulevard.md) | level | visible | (42,2) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | visible | (42,14), (25,22), (52,49) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | bonus stage 1 | visible | (8,3) |

## Differences between builds

In the English prototype four more animation frames of 6 ticks play before the puff of smoke.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `ExtraLifeBalloonInit` | `03:4545` | `03:4545` | `03:4545` | `03:4545` | `03:4545` |
| `ExtraLifeBalloonUpdate` | `03:4562` | `03:4562` | `03:4562` | `03:4562` | `03:4562` |
| `BalloonCollectAnim` | `03:459a` | `03:459a` | `03:45a4` | `03:459a` | `03:459a` |

## See also

- [Extra Life Balloon](../casual/Extra_Life_Balloon.md)
