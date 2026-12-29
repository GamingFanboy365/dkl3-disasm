# Steerable Barrel (technical)

<!-- categories: Technical, Barrels -->

The **Steerable Barrel** is object type `$39`. For a description, see [Steerable Barrel](../casual/Steerable_Barrel.md). The behavior below was read in the code and then seen in an emulator with a barrel placed by hand; each shot rose about 70 pixels.

<!-- infobox -->
| Steerable Barrel | |
|---|---|
| Object type | `$39`, `OBJTYPE_STEERABLE_BARREL` |
| Start routine | `SteerableBarrelInit`, `03:62f4` |
| Update routine | `SteerableBarrelUpdate`, `03:631c` |
| Sprite | `$1C` |
| Parameters 0 and 1 | always 1, not used |
| Parameters 2 and 3 | furthest block to the left and right, signed |

On contact `LaunchPlayer` (`03:63bb`) sends the player up with a Y speed of `-$1E` and a timer of `$1E`. The X speed is kept. In the state after the first launch the barrel copies the X position of the player in every frame. If the block of the new position lies outside the limits, the X position is set back to the edge. Contact is switched on again when the player no longer rises.

## Positions

| Level | Stage | Limits in blocks | Position |
|---|---|---|---|
| [Rocketeer Rally](Rocketeer_Rally.md) | level | 0 to 4 | (16,47) |
| [Rocketeer Rally](Rocketeer_Rally.md) | bonus stage 1 | -1 to 4 | (3,5), (8,15) |
| [Rocketeer Rally](Rocketeer_Rally.md) | bonus stage 1 | -1 to 2 | (4,7), (6,17), (4,19) |
| [Rocketeer Rally](Rocketeer_Rally.md) | bonus stage 1 | -3 to 0 | (6,9), (9,11), (12,13) |
| [Footloose Falls](Footloose_Falls.md) | level | 0 to 2 | (28,4) |
| [Footloose Falls](Footloose_Falls.md) | level | -2 to 0 | (28,24) |
| [Footloose Falls](Footloose_Falls.md) | level | 0 to 4 | (37,49) |
| [Footloose Falls](Footloose_Falls.md) | bonus stage 1 | -4 to 4 | (7,7) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -1 to 1 | (30,4), (27,11), (28,33) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -1 to 10 | (56,4) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -1 to 13 | (31,19) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -1 to 8 | (55,19), (7,29), (56,42) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -2 to 0 | (37,33) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -2 to 1 | (56,34), (43,53) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -8 to 1 | (14,35), (64,36), (15,51) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -4 to 1 | (48,36) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -1 to 4 | (26,42), (37,42) |
| [Rickety Rapids](Rickety_Rapids.md) | level | -1 to 2 | (24,44) |
| [Rickety Rapids](Rickety_Rapids.md) | bonus stage 1 | -3 to 0 | (10,2) |
| [Rickety Rapids](Rickety_Rapids.md) | bonus stage 1 | -1 to 2 | (5,7), (9,7) |
| [Rickety Rapids](Rickety_Rapids.md) | bonus stage 2 | -1 to 4 | (3,4) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `SteerableBarrelInit` | `03:62f4` | `03:62f4` | `03:62f4` | `03:62f4` | `03:62f4` |
| `SteerableBarrelUpdate` | `03:631c` | `03:631c` | `03:631c` | `03:631c` | `03:631c` |

## See also

- [Steerable Barrel](../casual/Steerable_Barrel.md)
