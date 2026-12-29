# Lurchin (technical)

<!-- categories: Technical, Enemies -->

**Lurchin** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Lurchin](../casual/Lurchin.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Lurchin | |
|---|---|
| Object type | `OBJ_LURCHIN` (`$25`) |
| Sprite | `SPR_LURCHIN` (`$0D`) |
| Set up | `LurchinInit`, `03:584e` |
| Every frame | `LurchinUpdate`, `03:5863` |
| Hit type | `5` or `2` |

## How it works

`LurchinUpdate` runs the shared vertical patrol and sets the hit type from the animation frame. The animation has 14 steps of 4 game frames, so one round takes 56 frames: frames 0 to 3 are closed, frames 4 to 7 open. Lurchins with speed move at 8/16 pixel per frame.

Tested in the emulator with Enguarde: the stab beats a Lurchin at frames 4 to 7 and hurts Enguarde at frames 0 to 3.

## Hit type

`5` (always hurts) at frames 0 to 3, `2` (stab, jump, roll and spin beat it) at frames 4 to 7. The types are explained in [Collision](Collision.md).

## Parameters

Six bytes: facing, collision, top bound, bottom bound, speed up, speed down. Speeds are in 1/16 pixel per frame.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$00, $FF, $01, $F8, $08` | moves through 2 blocks of height at 8/16 | 108 | 6 |
| `$00, $00, $00, $00, $00` | stays in place | 17 | 9 |
| `$00, $FE, $02, $F8, $08` | moves through 4 blocks of height at 8/16 | 15 | 0 |

## Where it is used

Counted from the level data of US v1.0: 140 in 9 main levels, 15 in 3 bonus stages.

| Level | Number |
|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | 18 |
| [Ford Knocks](Ford_Knocks.md) | 9 |
| [Coral Quarrel](Coral_Quarrel.md) | 26 |
| [Jetty Jitters](Jetty_Jitters.md) | 12 |
| [Riverbank Riot](Riverbank_Riot.md) | 10 |
| [Surface Tension](Surface_Tension.md) | 1 |
| [Deep Reef Grief](Deep_Reef_Grief.md) | 40 |
| [Ugly Ducting](Ugly_Ducting.md) | 14 |
| [Haunted Hollows](Haunted_Hollows.md) | 10 |

| Bonus stage | Number |
|---|---|
| [Coral Quarrel](Coral_Quarrel.md), bonus stage 1 | 8 |
| [Coral Quarrel](Coral_Quarrel.md), bonus stage 2 | 1 |
| [Deep Reef Grief](Deep_Reef_Grief.md), bonus stage 2 | 6 |

## Differences between the builds

Placement, English prototype to v1.0: a Lurchin in Ford Knocks was moved, and the one at (35,39) in Haunted Hollows was removed.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `LurchinInit` | `03:584e` | `03:584e` | `03:5853` | `03:584e` | `03:584e` |
| `LurchinUpdate` | `03:5863` | `03:5863` | `03:5868` | `03:5863` | `03:5863` |
| `LurchinAnim` | `03:5887` | `03:5887` | `03:588c` | `03:5887` | `03:5887` |
| `LurchinDefeatAnim` | `03:589c` | `03:589c` | `03:58a1` | `03:589c` | `03:589c` |

## See also

- [Lurchin](../casual/Lurchin.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
