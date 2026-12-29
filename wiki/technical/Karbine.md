# Karbine (technical)

<!-- categories: Technical, Enemies -->

**Karbine** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Karbine](../casual/Karbine.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Karbine | |
|---|---|
| Object type | `OBJ_KARBINE` (`$45`), `OBJ_KARBINE_FOLLOWER` (`$46`), `OBJ_KARBINE_FIREBALL` (`$47`) |
| Sprite | `SPR_KARBINE` (`$34`) |
| Set up | `KarbineInit`, `03:69e0` |
| Every frame | `KarbineUpdate`, `03:6a2a` |
| Hit type | `0`; fireball `5` or `0` |

## How it works

`KarbineInit` never sets a hit type, so it stays `0`. `KarbineUpdate` counts frames and makes an `OBJ_KARBINE_FIREBALL` each time the counter and the interval mask have no bit in common. The label `KarbineFireAnim` in the source is misleading: this is the animation of firing.

The follower type has its own update routine, `KarbineFollowerUpdate`. It adds a Y speed of up to 20/16 pixels per frame toward the height of the player.

The fireball (`KarbineFireballInit`) falls with normal gravity, up to 70/16 pixels per frame. Its animation has eight frames of 5 game frames each and stays on the last. `KarbineFireballUpdate` sets hit type `5` for animation frames 3 to 6, which are game frames 15 to 34 after the shot, and `0` for all others. The first time it touches the ground it gets a Y speed of -40/16, then it falls through. All of this was confirmed in the emulator for both types.

## Hit type

Karbine `0` (no contact at all); fireball `5` (always hurts) at animation frames 3 to 6, otherwise `0`. The types are explained in [Collision](Collision.md).

## Parameters

One byte: interval mask, `$7F` or `$FF`.

| Parameters | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$FF` (still) | fires every 256 frames | 15 | 2 |
| `$7F` (still) | fires every 128 frames | 15 | 0 |
| `$FF` (follower) | fires every 256 frames | 4 | 0 |

## Where it is used

Counted from the level data of US v1.0: 34 in 4 main levels, 2 in 1 bonus stage.

| Level | Still | Follower |
|---|---|---|
| [Karbine Kaos](Karbine_Kaos.md) | 7 | 0 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 9 | 3 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 10 | 0 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 4 | 1 |

| Bonus stage | Still | Follower |
|---|---|---|
| [Kuchuka Karnage](Kuchuka_Karnage.md), bonus stage 1 | 2 | 0 |

## Differences between the builds

Placement, English prototype to v1.0: a Karbine in Karbine Kaos was moved, and one in Bazuka Bombard was moved and given another setting.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KarbineInit` | `03:69e0` | `03:69e0` | `03:69e0` | `03:69e2` | `03:69e2` |
| `KarbineUpdate` | `03:6a2a` | `03:6a2a` | `03:6a2a` | `03:6a2c` | `03:6a2c` |
| `KarbineFollowerUpdate` | `03:69ff` | `03:69ff` | `03:69ff` | `03:6a01` | `03:6a01` |
| `KarbineFireballInit` | `03:6a73` | `03:6a73` | `03:6a73` | `03:6a75` | `03:6a75` |
| `KarbineFireballUpdate` | `03:6a82` | `03:6a82` | `03:6a82` | `03:6a84` | `03:6a84` |
| `KarbineAnim` | `03:6a5b` | `03:6a5b` | `03:6a5b` | `03:6a5d` | `03:6a5d` |
| `KarbineFireAnim` | `03:6a67` | `03:6a67` | `03:6a67` | `03:6a69` | `03:6a69` |
| `KarbineFireballAnim` | `03:6ab8` | `03:6ab8` | `03:6ab8` | `03:6aba` | `03:6aba` |

## See also

- [Karbine](../casual/Karbine.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
