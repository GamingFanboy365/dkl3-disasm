# Koco (technical)

<!-- categories: Technical, Enemies -->

**Koco** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Koco](../casual/Koco.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Koco | |
|---|---|
| Object type | `OBJ_KOCO` (`$16`) |
| Sprite | `SPR_KOCO` (`$02`) |
| Set up | `KocoInit`, `03:4bf7` |
| Every frame | `KocoUpdate`, `03:4c0c` |
| Hit type | `2` |

## How it works

`KocoUpdate` runs the shared horizontal patrol at 10/16 pixel per frame.

A second type, `OBJ_KOCO_VERTICAL` (`$17`), was meant to swim up and down. It is not used in any level, and its update routine lacks the call that would move it: it appears and can be beaten, but stays in place.

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. A swimming Kong has no attack, so every contact hurts. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 82 | 18 |
| `$01, $FE, $02` | patrols from 2 blocks to the left to 2 blocks to the right | 6 | 2 |
| `$00, $00, $00` | no bounds: turns at walls, walks off edges | 2 | 0 |

## Where it is used

Counted from the level data of US v1.0: 90 in 10 main levels, 20 in 6 bonus stages.

| Level | Number |
|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | 17 |
| [Ford Knocks](Ford_Knocks.md) | 4 |
| [Koco Channel](Koco_Channel.md) | 16 |
| [Coral Quarrel](Coral_Quarrel.md) | 11 |
| [Jetty Jitters](Jetty_Jitters.md) | 1 |
| [Riverbank Riot](Riverbank_Riot.md) | 8 |
| [Surface Tension](Surface_Tension.md) | 4 |
| [Deep Reef Grief](Deep_Reef_Grief.md) | 8 |
| [Ugly Ducting](Ugly_Ducting.md) | 10 |
| [Haunted Hollows](Haunted_Hollows.md) | 11 |

| Bonus stage | Number |
|---|---|
| [Red Wharf](Red_Wharf.md), bonus stage 1 | 1 |
| [Seabed Shanty](Seabed_Shanty.md), bonus stage 1 | 3 |
| [Koco Channel](Koco_Channel.md), bonus stage 1 | 7 |
| [Coral Quarrel](Coral_Quarrel.md), bonus stage 2 | 2 |
| [Surface Tension](Surface_Tension.md), bonus stage 2 | 5 |
| [Deep Reef Grief](Deep_Reef_Grief.md), bonus stage 2 | 2 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KocoInit` | `03:4bf7` | `03:4bf7` | `03:4bfc` | `03:4bf7` | `03:4bf7` |
| `KocoUpdate` | `03:4c0c` | `03:4c0c` | `03:4c11` | `03:4c0c` | `03:4c0c` |
| `KocoAnim` | `03:4c29` | `03:4c29` | `03:4c2e` | `03:4c29` | `03:4c29` |
| `KocoTurnAnim` | `03:4c3b` | `03:4c3b` | `03:4c40` | `03:4c3b` | `03:4c3b` |
| `KocoDefeatAnim` | `03:4c48` | `03:4c48` | `03:4c4d` | `03:4c48` | `03:4c48` |

## See also

- [Koco](../casual/Koco.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
