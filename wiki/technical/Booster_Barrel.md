# Booster Barrel (technical)

<!-- categories: Technical, Barrels -->

The **Booster Barrel** is object type `$38`. For a description, see [Booster Barrel](../casual/Booster_Barrel.md).

<!-- infobox -->
| Booster Barrel | |
|---|---|
| Object type | `$38`, `OBJTYPE_BOOSTER_BARREL` |
| Start routine | `BoosterBarrelInit`, `03:6250` |
| Update routine | `BoosterBarrelUpdate`, `03:626f` |
| Sprite | `$1B`, 4 frames |
| Parameter 0 | fuel in frames |

## Flight

With a player inside, the barrel rises at `-$28` (2.5 pixels per frame) and copies its position to the player in every frame. The fuel counts down by one per frame. At 0 the barrel stops, and as soon as its Y speed is 0 it is given a falling speed of `$32` and `LaunchPlayer` (`03:63bb`) sends the player up with a Y speed of `-$19`, a timer of `$0F` and no X speed. No code for steering was found.

| Fuel | Pixels | Number |
|---|--:|--:|
| 40 | 100 | 11 |
| 50 | 125 | 26 |
| 85 | 212 | 12 |
| 110 | 275 | 2 |

The heights are calculated from speed and fuel. In an emulator, with a barrel of 50 fuel placed by hand, the barrel rose 115 pixels and the player reached 173 pixels above the start. Holding Right had no effect in the barrel and moved the player after the launch.

## Positions

| Level | Stage | Fuel | Position |
|---|---|--:|---|
| [Rocketeer Rally](Rocketeer_Rally.md) | level | 85 | (16,8), (23,19), (2,35), (21,38), (11,53), (11,97) |
| [Rocketeer Rally](Rocketeer_Rally.md) | level | 40 | (18,12), (11,27), (23,27), (21,30), (19,41), (22,46), (6,87), (18,108) |
| [Rocketeer Rally](Rocketeer_Rally.md) | level | 110 | (4,15), (14,77) |
| [Rocketeer Rally](Rocketeer_Rally.md) | level | 50 | (18,23), (7,42), (15,58), (22,62), (6,68), (8,77), (18,83), (2,102) |
| [Rocketeer Rally](Rocketeer_Rally.md) | bonus stage 2 | 50 | (6,7), (8,10), (10,13), (8,16), (6,19), (4,22) |
| [Footloose Falls](Footloose_Falls.md) | level | 40 | (26,34), (48,78) |
| [Footloose Falls](Footloose_Falls.md) | level | 85 | (42,59) |
| [Footloose Falls](Footloose_Falls.md) | level | 50 | (34,64) |
| [Footloose Falls](Footloose_Falls.md) | bonus stage 1 | 50 | (12,15) |
| [Footloose Falls](Footloose_Falls.md) | bonus stage 2 | 50 | (7,8), (5,16) |
| [Rickety Rapids](Rickety_Rapids.md) | level | 85 | (16,10), (60,17), (15,27), (6,50) |
| [Rickety Rapids](Rickety_Rapids.md) | level | 50 | (7,33) |
| [Rickety Rapids](Rickety_Rapids.md) | level | 40 | (64,40) |
| [Rickety Rapids](Rickety_Rapids.md) | bonus stage 1 | 50 | (12,7), (3,11) |
| [Rickety Rapids](Rickety_Rapids.md) | bonus stage 2 | 50 | (4,19) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | 85 | (22,19) |
| [Barrel Boulevard](Barrel_Boulevard.md) | bonus stage 1 | 50 | (6,10), (9,10), (12,10), (15,10) |

## Differences between builds

One Booster Barrel in the first bonus stage of Footloose Falls was replaced by a Barrel Cannon after the English prototype.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `BoosterBarrelInit` | `03:6250` | `03:6250` | `03:6250` | `03:6250` | `03:6250` |
| `BoosterBarrelUpdate` | `03:626f` | `03:626f` | `03:626f` | `03:626f` | `03:626f` |
| `LaunchPlayer` | `03:63bb` | `03:63bb` | `03:63bb` | `03:63bb` | `03:63bb` |

## See also

- [Booster Barrel](../casual/Booster_Barrel.md)
