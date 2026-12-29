# Sneek (technical)

<!-- categories: Technical, Enemies -->

**Sneek** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Sneek](../casual/Sneek.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Sneek | |
|---|---|
| Object type | `OBJ_SNEEK` (`$01`) |
| Sprite | `SPR_SNEEK` (`$18`) |
| Set up | `SneekInit`, `03:422d` |
| Every frame | `SneekUpdate`, `03:423a` |
| Hit type | `2` |

## How it works

`SneekUpdate` checks for a defeat and then runs the shared horizontal patrol. The Sneek walks at 15/16 pixel per frame. When it has to turn, the turn animation plays and the direction changes.

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$03, $00, $00` | turns only at walls and edges | 74 | 7 |
| `$02, $FF, $01` | patrols from 1 block to the left to 1 block to the right, and turns at walls and edges | 38 | 0 |
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 23 | 3 |
| `$01, $FF, $00` | patrols from 1 block to the left to the starting block | 12 | 1 |
| `$00, $00, $00` | no bounds: turns at walls, walks off edges | 11 | 0 |
| `$01, $FE, $02` | patrols from 2 blocks to the left to 2 blocks to the right | 1 | 0 |

## Where it is used

Counted from the level data of US v1.0: 159 in 29 main levels, 11 in 7 bonus stages.

| Level | Number |
|---|---|
| [Red Wharf](Red_Wharf.md) | 6 |
| [Ford Knocks](Ford_Knocks.md) | 10 |
| [Total Rekoil](Total_Rekoil.md) | 6 |
| [Koco Channel](Koco_Channel.md) | 6 |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 6 |
| [Minky Mischief](Minky_Mischief.md) | 4 |
| [Jetty Jitters](Jetty_Jitters.md) | 7 |
| [Riverbank Riot](Riverbank_Riot.md) | 3 |
| [Miller Instinct](Miller_Instinct.md) | 6 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 7 |
| [Vertigo Verge](Vertigo_Verge.md) | 7 |
| [Polar Pitfalls](Polar_Pitfalls.md) | 3 |
| [Surface Tension](Surface_Tension.md) | 2 |
| [Redwood Rampage](Redwood_Rampage.md) | 5 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 12 |
| [Footloose Falls](Footloose_Falls.md) | 5 |
| [Karbine Kaos](Karbine_Kaos.md) | 4 |
| [Simian Shimmy](Simian_Shimmy.md) | 14 |
| [Rockface Chase](Rockface_Chase.md) | 2 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 4 |
| [Clifftop Critters](Clifftop_Critters.md) | 3 |
| [Rickety Rapids](Rickety_Rapids.md) | 5 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 1 |
| [Stalagmite Frights](Stalagmite_Frights.md) | 6 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 4 |
| [Haunted Hollows](Haunted_Hollows.md) | 4 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 12 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 3 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 2 |

| Bonus stage | Number |
|---|---|
| [Red Wharf](Red_Wharf.md), bonus stage 1 | 1 |
| [Ford Knocks](Ford_Knocks.md), bonus stage 2 | 4 |
| [Total Rekoil](Total_Rekoil.md), bonus stage 1 | 1 |
| [Vertigo Verge](Vertigo_Verge.md), bonus stage 2 | 1 |
| [Simian Shimmy](Simian_Shimmy.md), bonus stage 2 | 1 |
| [Clifftop Critters](Clifftop_Critters.md), bonus stage 2 | 1 |
| [Bazuka Bombard](Bazuka_Bombard.md), bonus stage 2 | 2 |

## Differences between the builds

Placement, English prototype to v1.0: two Sneeks in Ford Knocks were moved, one at (36,23) in Redwood Rampage was removed, the one in the first bonus stage of Total Rekoil was changed, and the second bonus stage of Ford Knocks has four instead of five.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `SneekInit` | `03:422d` | `03:422d` | `03:422d` | `03:422d` | `03:422d` |
| `SneekUpdate` | `03:423a` | `03:423a` | `03:423a` | `03:423a` | `03:423a` |
| `SneekAnim` | `03:4248` | `03:4248` | `03:4248` | `03:4248` | `03:4248` |
| `SneekTurnAnim` | `03:425a` | `03:425a` | `03:425a` | `03:425a` | `03:425a` |
| `SneekDefeatAnim` | `03:4266` | `03:4266` | `03:4266` | `03:4266` | `03:4266` |

## See also

- [Sneek](../casual/Sneek.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
