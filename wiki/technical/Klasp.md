# Klasp (technical)

<!-- categories: Technical, Enemies -->

**Klasp** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Klasp](../casual/Klasp.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Klasp | |
|---|---|
| Object type | `OBJ_KLASP` (`$28`), `OBJ_KLASP_2` (`$2D`) |
| Sprite | `SPR_KLASP` (`$06`) |
| Set up | `KlaspInit`, `03:5997` |
| Every frame | `KlaspUpdate`, `03:59a4` |
| Hit type | `5` |

## How it works

`KlaspUpdate` runs the shared horizontal patrol at 15/16 pixel per frame. On any contact it plays `BarrelBreakAnim` and disappears. Tested in the emulator: standing, rolling and jumping Kongs are hurt, and the Klasp breaks each time.

A second object type, `OBJ_KLASP_2` (`$2D`), uses the same code. No level contains it.

## Hit type

`5`: always hurts. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$01, $FD, $00` | patrols from 3 blocks to the left to the starting block | 20 | 0 |
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 15 | 3 |
| `$01, $FB, $02` | patrols from 5 blocks to the left to 2 blocks to the right | 11 | 0 |
| `$01, $FD, $01` | patrols from 3 blocks to the left to 1 block to the right | 5 | 2 |
| `$01, $FC, $00` | patrols from 4 blocks to the left to the starting block | 5 | 0 |
| `$01, $FB, $00` | patrols from 5 blocks to the left to the starting block | 1 | 0 |
| `$01, $F9, $00` | patrols from 7 blocks to the left to the starting block | 1 | 0 |

## Where it is used

Counted from the level data of US v1.0: 58 in 6 main levels, 5 in 2 bonus stages.

| Level | Number |
|---|---|
| [Jetty Jitters](Jetty_Jitters.md) | 12 |
| [Vertigo Verge](Vertigo_Verge.md) | 6 |
| [Rockface Chase](Rockface_Chase.md) | 20 |
| [Clifftop Critters](Clifftop_Critters.md) | 12 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 4 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 4 |

| Bonus stage | Number |
|---|---|
| [Vertigo Verge](Vertigo_Verge.md), bonus stage 1 | 3 |
| [Vertigo Verge](Vertigo_Verge.md), bonus stage 2 | 2 |

## Differences between the builds

Placement, English prototype to v1.0: the Klasp at (18,15) in Rockface Chase and one in Barrel Boulevard were removed; in the first bonus stage of Vertigo Verge one of four was removed and one moved.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KlaspInit` | `03:5997` | `03:5997` | `03:599c` | `03:5997` | `03:5997` |
| `KlaspUpdate` | `03:59a4` | `03:59a4` | `03:59a9` | `03:59a4` | `03:59a4` |
| `KlaspAnim` | `03:59c3` | `03:59c3` | `03:59c8` | `03:59c3` | `03:59c3` |
| `KlaspTurnAnim` | `03:59d3` | `03:59d3` | `03:59d8` | `03:59d3` | `03:59d3` |
| `BarrelBreakAnim` | `03:48f5` | `03:48f5` | `03:48ff` | `03:48f5` | `03:48f5` |

## See also

- [Klasp](../casual/Klasp.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
