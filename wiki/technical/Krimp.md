# Krimp (technical)

<!-- categories: Technical, Enemies -->

**Krimp** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Krimp](../casual/Krimp.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Krimp | |
|---|---|
| Object type | `OBJ_KRIMP` (`$06`) |
| Sprite | `SPR_KRIMP` (`$03`) |
| Set up | `KrimpInit`, `03:43fb` |
| Every frame | `KrimpUpdate`, `03:4408` |
| Hit type | `3` or `2` |

## How it works

`KrimpUpdate` runs the shared horizontal patrol at 15/16 pixel per frame and sets the hit type anew in every frame, from the direction in which the Krimp faces and the side on which the player is. While the player is an animal, the type is always `3`.

## Hit type

`3` in front (hurts, unless jumped on), `2` behind (rolling and spinning beat it too). The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$02, $FF, $01` | patrols from 1 block to the left to 1 block to the right, and turns at walls and edges | 16 | 5 |
| `$02, $00, $01` | patrols from the starting block to 1 block to the right, and turns at walls and edges | 14 | 0 |
| `$02, $FE, $02` | patrols from 2 blocks to the left to 2 blocks to the right, and turns at walls and edges | 9 | 0 |

## Where it is used

Counted from the level data of US v1.0: 39 in 12 main levels, 5 in 3 bonus stages.

| Level | Number |
|---|---|
| [Koco Channel](Koco_Channel.md) | 2 |
| [Black Ice Blitz](Black_Ice_Blitz.md) | 7 |
| [Polar Pitfalls](Polar_Pitfalls.md) | 4 |
| [Surface Tension](Surface_Tension.md) | 5 |
| [Tundra Blunda](Tundra_Blunda.md) | 5 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 3 |
| [Clifftop Critters](Clifftop_Critters.md) | 1 |
| [Ugly Ducting](Ugly_Ducting.md) | 3 |
| [Stalagmite Frights](Stalagmite_Frights.md) | 1 |
| [Whiplash Dash](Whiplash_Dash.md) | 3 |
| [Haunted Hollows](Haunted_Hollows.md) | 3 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 2 |

| Bonus stage | Number |
|---|---|
| [Black Ice Blitz](Black_Ice_Blitz.md), bonus stage 2 | 2 |
| [Polar Pitfalls](Polar_Pitfalls.md), bonus stage 2 | 1 |
| [Rockface Chase](Rockface_Chase.md), bonus stage 1 | 2 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KrimpInit` | `03:43fb` | `03:43fb` | `03:43fb` | `03:43fb` | `03:43fb` |
| `KrimpUpdate` | `03:4408` | `03:4408` | `03:4408` | `03:4408` | `03:4408` |
| `KrimpAnim` | `03:4453` | `03:4453` | `03:4453` | `03:4453` | `03:4453` |
| `KrimpTurnAnim` | `03:4463` | `03:4463` | `03:4463` | `03:4463` | `03:4463` |
| `KrimpDefeatAnim` | `03:446e` | `03:446e` | `03:446e` | `03:446e` | `03:446e` |

## See also

- [Krimp](../casual/Krimp.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
