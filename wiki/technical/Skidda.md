# Skidda (technical)

<!-- categories: Technical, Enemies -->

**Skidda** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Skidda](../casual/Skidda.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Skidda | |
|---|---|
| Object type | `OBJ_SKIDDA` (`$07`) |
| Sprite | `SPR_SKIDDA` (`$04`) |
| Set up | `SkiddaInit`, `03:447a` |
| Every frame | `SkiddaUpdate`, `03:4487` |
| Hit type | `2` |

## How it works

`SkiddaUpdate` runs the shared horizontal patrol at 10/16 pixel per frame. Its defeat animation, `WalkerDefeatAnim`, is also used by [Kobble](Kobble.md).

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$02, $FF, $00` | patrols from 1 block to the left to the starting block, and turns at walls and edges | 9 | 0 |
| `$02, $00, $01` | patrols from the starting block to 1 block to the right, and turns at walls and edges | 3 | 4 |
| `$03, $00, $00` | turns only at walls and edges | 4 | 0 |
| `$02, $FF, $01` | patrols from 1 block to the left to 1 block to the right, and turns at walls and edges | 4 | 0 |
| `$02, $FE, $01` | patrols from 2 blocks to the left to 1 block to the right, and turns at walls and edges | 1 | 0 |

## Where it is used

Counted from the level data of US v1.0: 21 in 3 main levels, 4 in 2 bonus stages.

| Level | Number |
|---|---|
| [Black Ice Blitz](Black_Ice_Blitz.md) | 2 |
| [Polar Pitfalls](Polar_Pitfalls.md) | 11 |
| [Tundra Blunda](Tundra_Blunda.md) | 8 |

| Bonus stage | Number |
|---|---|
| [Polar Pitfalls](Polar_Pitfalls.md), bonus stage 1 | 1 |
| [Polar Pitfalls](Polar_Pitfalls.md), bonus stage 2 | 3 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `SkiddaInit` | `03:447a` | `03:447a` | `03:447a` | `03:447a` | `03:447a` |
| `SkiddaUpdate` | `03:4487` | `03:4487` | `03:4487` | `03:4487` | `03:4487` |
| `SkiddaAnim` | `03:4495` | `03:4495` | `03:4495` | `03:4495` | `03:4495` |
| `SkiddaTurnAnim` | `03:44a3` | `03:44a3` | `03:44a3` | `03:44a3` | `03:44a3` |
| `WalkerDefeatAnim` | `03:44af` | `03:44af` | `03:44af` | `03:44af` | `03:44af` |

## See also

- [Skidda](../casual/Skidda.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
