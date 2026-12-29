# Bazuka (technical)

<!-- categories: Technical, Enemies -->

**Bazuka** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Bazuka](../casual/Bazuka.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Bazuka | |
|---|---|
| Object type | `OBJ_BAZUKA` (`$3F`), `OBJ_BAZUKA_BARREL` (`$41`) |
| Sprite | `SPR_BAZUKA` (`$2E`) |
| Set up | `BazukaInit`, `03:66dd` |
| Every frame | `BazukaUpdate`, `03:66f0` |
| Hit type | `8` or `6`; barrel `3` |

## How it works

Bazuka runs a fixed animation loop of 84 frames (measured in the emulator). At the start of each loop `BazukaUpdate` makes an `OBJ_BAZUKA_BARREL`, 20 pixels below its own position.

While it stands still the hit type is `8`, a platform; during the recoil frame (frame 3) it is `6`, which pushes a Kong away without damage.

The barrel flies at 40/16 = 2.5 pixels per frame without gravity. `BazukaBarrelUpdate` breaks it on contact with a player or something solid. It uses the sprite of the normal wooden barrel.

## Hit type

Bazuka `8` (platform) or `6` (pushes, no damage); barrel `3` (hurts, unless jumped on). The types are explained in [Collision](Collision.md).

## Parameters

One byte: facing.

## Where it is used

Counted from the level data of US v1.0: 16 in 5 main levels, 7 in 3 bonus stages.

| Level | Number |
|---|---|
| [Karbine Kaos](Karbine_Kaos.md) | 3 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 2 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 3 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 4 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 4 |

| Bonus stage | Number |
|---|---|
| [Jungle Jeopardy](Jungle_Jeopardy.md), bonus stage 2 | 2 |
| [Kuchuka Karnage](Kuchuka_Karnage.md), bonus stage 1 | 1 |
| [Kuchuka Karnage](Kuchuka_Karnage.md), bonus stage 2 | 4 |

## Differences between the builds

Placement, English prototype to v1.0: a Bazuka in Tropical Tightropes was moved, one in Kuchuka Karnage was removed, and one in the second bonus stage of Jungle Jeopardy was moved from (24,4) to (32,4) and turned round.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BazukaInit` | `03:66dd` | `03:66dd` | `03:66dd` | `03:66dd` | `03:66dd` |
| `BazukaUpdate` | `03:66f0` | `03:66f0` | `03:66f0` | `03:66f0` | `03:66f0` |
| `BazukaBarrelInit` | `03:6757` | `03:6757` | `03:6757` | `03:6757` | `03:6757` |
| `BazukaBarrelUpdate` | `03:6771` | `03:6771` | `03:6771` | `03:6771` | `03:6771` |
| `BazukaAnim` | `03:6735` | `03:6735` | `03:6735` | `03:6735` | `03:6735` |
| `BazukaBarrelAnim` | `03:6792` | `03:6792` | `03:6792` | `03:6792` | `03:6792` |

## See also

- [Bazuka](../casual/Bazuka.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
