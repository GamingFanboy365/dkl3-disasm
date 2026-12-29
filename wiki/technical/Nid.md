# Nid (technical)

<!-- categories: Technical, Enemies -->

**Nid** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Nid](../casual/Nid.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Nid | |
|---|---|
| Object type | `OBJ_NID` (`$2B`) |
| Sprite | `SPR_NID` (`$10`) |
| Set up | `NidInit`, `03:5a51` |
| Every frame | `NidUpdate`, `03:5a88` |
| Hit type | `8` |

## How it works

`NidUpdate` waits until a player stands on the object, plays `NidBounceAnim` and sets the Y speed from the parameters. The player is carried because hit type `8` is a platform. After the landing the next leap follows at once if the player is still there.

Measured in the emulator, the leaps are 64, 82 and 101 pixels high for the three speeds in use.

## Hit type

`8`: a platform, no damage. The types are explained in [Collision](Collision.md).

## Parameters

Three bytes: facing, an unused one, Y speed in 1/16 pixel per frame.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$00, $9C` | leaps at -100/16, about 101 pixels high | 4 | 3 |
| `$00, $B0` | leaps at -80/16, about 64 pixels high | 2 | 1 |
| `$00, $A6` | leaps at -90/16, about 82 pixels high | 2 | 0 |

## Where it is used

Counted from the level data of US v1.0: 8 in 3 main levels, 4 in 2 bonus stages.

| Level | Number |
|---|---|
| [Minky Mischief](Minky_Mischief.md) | 3 |
| [Redwood Rampage](Redwood_Rampage.md) | 3 |
| [Simian Shimmy](Simian_Shimmy.md) | 2 |

| Bonus stage | Number |
|---|---|
| [Minky Mischief](Minky_Mischief.md), bonus stage 1 | 2 |
| [Simian Shimmy](Simian_Shimmy.md), bonus stage 1 | 2 |

## Differences between the builds

From the English prototype to v1.0, `NidInit` was changed to clear the state byte (+`$1F`) when Nid appears; the effect is not known. Placement: the Nid at (66,36) in Minky Mischief was removed. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `NidInit` | `03:5a51` | `03:5a51` | `03:5a56` | `03:5a51` | `03:5a51` |
| `NidUpdate` | `03:5a88` | `03:5a88` | `03:5a88` | `03:5a88` | `03:5a88` |
| `NidAnim` | `03:5af6` | `03:5af6` | `03:5af6` | `03:5af6` | `03:5af6` |
| `NidBounceAnim` | `03:5b01` | `03:5b01` | `03:5b01` | `03:5b01` | `03:5b01` |

## See also

- [Nid](../casual/Nid.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
