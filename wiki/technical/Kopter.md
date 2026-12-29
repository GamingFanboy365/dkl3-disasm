# Kopter (technical)

<!-- categories: Technical, Enemies -->

**Kopter** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Kopter](../casual/Kopter.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Kopter | |
|---|---|
| Object type | `OBJ_KOPTER` (`$3B`) |
| Sprite | `SPR_KOPTER` (`$1D`) |
| Set up | `KopterInit`, `03:6406` |
| Every frame | `KopterUpdate`, `03:6433` |
| Hit type | `3` |

## How it works

`KopterInit` takes both speeds from the parameters and switches gravity off, so the flight is a straight line. `KopterUpdate` watches for solid ground; on contact it counts as defeated.

## Hit type

`3`: hurts, unless a Kong jumps on it. The types are explained in [Collision](Collision.md).

## Parameters

Two signed bytes: X speed and Y speed in 1/16 pixel per frame.

| Parameters | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$05, $0A` | down at 10/16, right at 5/16 | 4 | 9 |
| `$00, $0A` | straight down at 10/16 | 5 | 0 |

## Where it is used

Counted from the level data of US v1.0: 9 in 5 main levels, 9 in 2 bonus stages.

| Level | Number |
|---|---|
| [Footloose Falls](Footloose_Falls.md) | 2 |
| [Rockface Chase](Rockface_Chase.md) | 2 |
| [Clifftop Critters](Clifftop_Critters.md) | 1 |
| [Rickety Rapids](Rickety_Rapids.md) | 2 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 2 |

| Bonus stage | Number |
|---|---|
| [Clifftop Critters](Clifftop_Critters.md), bonus stage 2 | 3 |
| [Stalagmite Frights](Stalagmite_Frights.md), bonus stage 1 | 6 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KopterInit` | `03:6406` | `03:6406` | `03:6406` | `03:6406` | `03:6406` |
| `KopterUpdate` | `03:6433` | `03:6433` | `03:6433` | `03:6433` | `03:6433` |
| `KopterAnim` | `03:645c` | `03:645c` | `03:645c` | `03:645c` | `03:645c` |
| `KopterDefeatAnim` | `03:6469` | `03:6469` | `03:6469` | `03:6469` | `03:6469` |

## See also

- [Kopter](../casual/Kopter.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
