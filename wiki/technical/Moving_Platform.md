# Moving Platform (technical)

<!-- categories: Technical, Objects -->

The **moving platform** is object type `$1F`, called `MillPlatform` in the code. For a description, see [Moving Platform](../casual/Moving_Platform.md).

<!-- infobox -->
| Moving platform | |
|---|---|
| Object type | `$1F`, `OBJTYPE_MILL_PLATFORM` |
| Start routine | `MillPlatformInit`, `03:56aa` |
| Update routine | `MillPlatformUpdate`, `03:56c8` |
| Sprite | `$0C` |
| Hit type | 8, platform |
| Hit box | `hitbox 10, 7, 5, 2` |

## Movement

The object uses the general vertical patrol. Parameters 2 and 3 are the highest and lowest row relative to the start, as signed blocks of 32 pixels. Parameters 4 and 5 are the two speeds, always `-$10` and `+$10`, 1 pixel per frame. Parameter 0 is 1 in all of them.

`CheckPlatformContact` (`00:0fdc`) lets the player stand on objects of hit type 8 when the feet are close to the top and the player does not rise. It stores the slot in `wPlatformSlot` and sets `wPlatformTimer` to 4 frames.

| Level | Stage | Range in blocks | Position |
|---|---|---|---|
| [Total Rekoil](Total_Rekoil.md) | level | -2 to 2 | (53,5), (52,9), (4,14), (3,17), (4,19), (18,32), (17,35) |
| [Total Rekoil](Total_Rekoil.md) | level | -1 to 1 | (28,23) |
| [Total Rekoil](Total_Rekoil.md) | level | -5 to 1 | (53,47) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | -1 to 1 | (3,13) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | -2 to 2 | (70,15), (2,18), (70,26), (6,48) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | -5 to 1 | (70,22) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | -2 to 5 | (38,26) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | -4 to 2 | (3,40), (7,53), (72,63) |
| [Miller Instinct](Miller_Instinct.md) | level | -2 to 2 | (24,10) |
| [Miller Instinct](Miller_Instinct.md) | level | -1 to 1 | (25,13) |
| [Miller Instinct](Miller_Instinct.md) | level | -5 to 1 | (26,106) |
| [Karbine Kaos](Karbine_Kaos.md) | level | -4 to 4 | (15,22), (14,24) |
| [Bazuka Bombard](Bazuka_Bombard.md) | level | -2 to 2 | (8,44) |
| [Bazuka Bombard](Bazuka_Bombard.md) | level | -1 to 1 | (6,46), (68,60), (67,64) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | level | -1 to 1 | (36,19), (68,31) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | level | -2 to 2 | (65,31), (71,31) |
| [Barrel Boulevard](Barrel_Boulevard.md) | level | -1 to 1 | (53,17), (9,39), (12,64) |

## Vertical mover

Object type `$34` (`OBJTYPE_VERTICAL_MOVER`, `VerticalMoverInit`, `03:5fff`) makes the same patrol with sprite `$19`, a small ribbed shape drawn on a rope. Its hit type is `$0D`, and `CollidePlayerWithObject` skips that type, so it has no effect on the player. What it is meant to be is not known.

| Level | Stage | Range in blocks | Position |
|---|---|---|---|
| [Minky Mischief](Minky_Mischief.md) | level | -2 to 2 | (67,26), (11,29) |
| [Simian Shimmy](Simian_Shimmy.md) | level | -2 to 2 | (30,17), (6,23) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `MillPlatformInit` | `03:56aa` | `03:56aa` | `03:56af` | `03:56aa` | `03:56aa` |
| `MillPlatformUpdate` | `03:56c8` | `03:56c8` | `03:56cd` | `03:56c8` | `03:56c8` |
| `VerticalMoverInit` | `03:5fff` | `03:5fff` | `03:5fff` | `03:5fff` | `03:5fff` |
| `VerticalMoverUpdate` | `03:6016` | `03:6016` | `03:6016` | `03:6016` | `03:6016` |

## See also

- [Moving Platform](../casual/Moving_Platform.md)
- [Object System](Object_System.md)
