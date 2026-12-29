# Minky (technical)

<!-- categories: Technical, Enemies -->

**Minky** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Minky](../casual/Minky.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Minky | |
|---|---|
| Object type | `OBJ_MINKY` (`$34`), `OBJ_MINKY_ACORN` (`$36`) |
| Sprite | `SPR_MINKY` (`$13`) |
| Set up | `MinkyInit`, `03:5f90` |
| Every frame | `MinkyUpdate`, `03:5fad` |
| Hit type | `0`; acorn `4` |

## How it works

`MinkyUpdate` counts frames. Each time the counter and the interval mask `$3F` have no bit in common, which is every 64 frames, it looks at bit 2 of `wPlayerPhysics` ("on a rope"). Only if the bit is set does it make an `OBJ_MINKY_ACORN` and play the throwing animation.

The acorn flies at 40/16 pixels per frame in the direction in which the Minky faces. Its fall speed grows by 1/16 every second frame. A timer of 20, counted every second frame, removes it after about 40 frames.

Tested in the emulator: no acorn within 300 frames next to a standing Kong, one every 64 frames next to a Kong on a rope in Simian Shimmy.

## Hit type

Minky `0` (no contact at all); acorn `4` (hurts, unless a Kong rolls or spins into it). The types are explained in [Collision](Collision.md).

## Parameters

Two bytes: facing, interval mask.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$3F` | checks every 64 frames | 26 | 8 |

## Where it is used

Counted from the level data of US v1.0: 26 in 3 main levels, 8 in 1 bonus stage.

| Level | Number |
|---|---|
| [Minky Mischief](Minky_Mischief.md) | 6 |
| [Redwood Rampage](Redwood_Rampage.md) | 9 |
| [Simian Shimmy](Simian_Shimmy.md) | 11 |

| Bonus stage | Number |
|---|---|
| [Redwood Rampage](Redwood_Rampage.md), bonus stage 1 | 8 |

## Differences between the builds

Placement, English prototype to v1.0: a Minky in Minky Mischief was moved up one block; in Simian Shimmy the one at (31,15) was removed and another moved down two blocks.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `MinkyInit` | `03:5f90` | `03:5f90` | `03:5f90` | `03:5f90` | `03:5f90` |
| `MinkyUpdate` | `03:5fad` | `03:5fad` | `03:5fad` | `03:5fad` | `03:5fad` |
| `MinkyAcornInit` | `03:6023` | `03:6023` | `03:6023` | `03:6023` | `03:6023` |
| `MinkyAcornUpdate` | `03:6061` | `03:6061` | `03:6061` | `03:6061` | `03:6061` |
| `MinkyAnim` | `03:5fea` | `03:5fea` | `03:5fea` | `03:5fea` | `03:5fea` |
| `MinkyThrowAnim` | `03:5ff1` | `03:5ff1` | `03:5ff1` | `03:5ff1` | `03:5ff1` |

## See also

- [Minky](../casual/Minky.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
