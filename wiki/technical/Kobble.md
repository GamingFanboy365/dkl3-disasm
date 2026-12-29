# Kobble (technical)

<!-- categories: Technical, Enemies -->

**Kobble** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Kobble](../casual/Kobble.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Kobble | |
|---|---|
| Object type | `OBJ_KOBBLE` (`$14`) |
| Sprite | `SPR_KOBBLE` (`$01`) |
| Set up | `KobbleInit`, `03:4bb3` |
| Every frame | `KobbleUpdate`, `03:4bc0` |
| Hit type | `2` |

## How it works

`KobbleUpdate` runs the shared horizontal patrol at 10/16 pixel per frame. When beaten, it plays `WalkerDefeatAnim`, which belongs to [Skidda](Skidda.md) and does not select a sprite of its own for Kobble.

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$03, $00, $00` | turns only at walls and edges | 94 | 0 |
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 5 | 0 |

## Where it is used

Counted from the level data of US v1.0: 99 in 19 main levels, none in bonus stages.

| Level | Number |
|---|---|
| [Red Wharf](Red_Wharf.md) | 9 |
| [Ford Knocks](Ford_Knocks.md) | 3 |
| [Total Rekoil](Total_Rekoil.md) | 8 |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 6 |
| [Jetty Jitters](Jetty_Jitters.md) | 9 |
| [Riverbank Riot](Riverbank_Riot.md) | 2 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 13 |
| [Vertigo Verge](Vertigo_Verge.md) | 7 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 1 |
| [Footloose Falls](Footloose_Falls.md) | 6 |
| [Karbine Kaos](Karbine_Kaos.md) | 6 |
| [Rockface Chase](Rockface_Chase.md) | 8 |
| [Clifftop Critters](Clifftop_Critters.md) | 4 |
| [Rickety Rapids](Rickety_Rapids.md) | 4 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 3 |
| [Ugly Ducting](Ugly_Ducting.md) | 4 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 2 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 3 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KobbleInit` | `03:4bb3` | `03:4bb3` | `03:4bb8` | `03:4bb3` | `03:4bb3` |
| `KobbleUpdate` | `03:4bc0` | `03:4bc0` | `03:4bc5` | `03:4bc0` | `03:4bc0` |
| `KobbleAnim` | `03:4bce` | `03:4bce` | `03:4bd3` | `03:4bce` | `03:4bce` |
| `KobbleTurnAnim` | `03:4be0` | `03:4be0` | `03:4be5` | `03:4be0` | `03:4be0` |
| `WalkerDefeatAnim` | `03:44af` | `03:44af` | `03:44af` | `03:44af` | `03:44af` |

## See also

- [Kobble](../casual/Kobble.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
