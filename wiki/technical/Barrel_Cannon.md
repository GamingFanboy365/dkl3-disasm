# Barrel Cannon (technical)

<!-- categories: Technical, Barrels -->

The **Barrel Cannon** is object type `$1A`. For a description, see [Barrel Cannon](../casual/Barrel_Cannon.md).

<!-- infobox -->
| Barrel Cannon | |
|---|---|
| Object type | `$1A`, `OBJTYPE_BARREL_CANNON` |
| Start routine | `BarrelCannonInit`, `03:4f48` |
| Update routine | `BarrelCannonUpdate`, `03:4fe3` |
| Launch | `FirePlayerFromBarrel`, `03:4905` |
| Launch presets | `BarrelLaunchPresets`, `03:49a8` |
| Directions | `DirectionVelocities`, `03:49b7` |
| Sprite | `$3D`, 16 frames |
| Parameters | 6 bytes, 5 used |

## Parameters

| Byte | Bits | Meaning |
|---|---|---|
| 0 | 7 | invisible until entered |
| 0 | 4-2 | mode, see below |
| 0 | 1-0 | movement: 0 none, 1 horizontal, 2 vertical |
| 1 |  | launch preset |
| 2 | 7-4 / 3-0 | movement range left or up / right or down, in blocks |
| 3 | 7-4 | direction at rest |
| 3 | 3-0 | direction of fire |
| 4 |  | speed of movement |

Directions count clockwise in sixteenths of a circle from 0, up.

| Mode | Behavior | Placed |
|---|---|---|
| `$00` | turns from the resting to the firing direction and fires by itself; the map and the pad are ignored for `$12` (18) frames | 278 |
| `$04` | Left and Right turn it by 45 degrees every 8 frames, A fires | 31 |
| `$08` | turns all the way round, A fires; eight directions | none |
| `$0C` | swings between the two directions, A fires | none |
| `$10` | turns to its direction and waits for A | none |

Of the 309 placed cannons none moves, and only modes `$00` and `$04` are used. The other modes and the movement were read in the code.

Directions of the cannons that fire by themselves: right 72, up 71, down 43, left 27, up-right 23, up-left 19, down-right 15, down-left 8.

## Launch

The full speed is `$70`, 7 pixels per frame. `DirectionVelocities` stores a quarter circle; the rest is mirrored. A preset gives two timers in frames, during which the player keeps the Y and X speed of the shot, and a factor for the speed afterwards.

| Preset | Y timer | X timer | Factor | Placed |
|---|---|---|---|---|
| 0 | 30 | 30 | 3/4 | 173 |
| 1 | 100 | 100 | 3/4 | 3 |
| 2 | 15 | 0 | 3/4 | 42 |
| 3 | 20 | 0 | 1/2 | 21 |
| 4 | 0 | 15 | 3/4 | 70 |

The player is in state `$17` inside the barrel and `$18` after the shot. The barrel can be entered again after 23 frames.

## Placed settings

| Byte 0 | Preset | Rest / fire | Number |
|---|---|---|--:|
| `$80` | 0 | `$44` | 55 |
| `$00` | 0 | `$88` | 23 |
| `$00` | 0 | `$00` | 17 |
| `$00` | 4 | `$22` | 15 |
| `$00` | 2 | `$00` | 15 |
| `$04` | 2 | `$00` | 15 |
| `$00` | 0 | `$44` | 14 |
| `$00` | 0 | `$CC` | 13 |
| `$80` | 0 | `$00` | 13 |
| `$00` | 4 | `$EE` | 11 |
| `$80` | 4 | `$88` | 9 |
| `$04` | 3 | `$00` | 9 |
| `$80` | 0 | `$CC` | 8 |
| `$00` | 4 | `$00` | 7 |
| `$04` | 0 | `$00` | 7 |

This table has the 15 most common settings of 39.

## Differences between builds

The code is the same. From the English prototype to v1.0 cannons were moved, added or removed in Seabed Shanty, Polar Pitfalls, Footloose Falls, Tropical Tightropes, Bazuka Bombard, Kuchuka Karnage and Whiplash Dash.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `BarrelCannonInit` | `03:4f48` | `03:4f48` | `03:4f4d` | `03:4f48` | `03:4f48` |
| `BarrelCannonUpdate` | `03:4fe3` | `03:4fe3` | `03:4fe8` | `03:4fe3` | `03:4fe3` |
| `FirePlayerFromBarrel` | `03:4905` | `03:4905` | `03:490f` | `03:4905` | `03:4905` |
| `BarrelLaunchPresets` | `03:49a8` | `03:49a8` | `03:49b2` | `03:49a8` | `03:49a8` |

## See also

- [Barrel Cannon](../casual/Barrel_Cannon.md)
