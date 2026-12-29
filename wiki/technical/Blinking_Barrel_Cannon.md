# Blinking Barrel Cannon (technical)

<!-- categories: Technical, Barrels -->

The **Blinking Barrel Cannon** is object type `$3F`. For a description, see [Blinking Barrel Cannon](../casual/Blinking_Barrel_Cannon.md).

<!-- infobox -->
| Blinking Barrel Cannon | |
|---|---|
| Object type | `$3F`, `OBJTYPE_BLINKING_BARREL_CANNON` |
| Start routine | `BlinkingBarrelCannonInit`, `03:657c` |
| Update routine | `BlinkingBarrelCannonUpdate`, `03:65d7` |
| Sprite | `$21` |

## Timing

All barrels follow the global frame counter `wDE9E`. Bit 6 decides between visible and gone, 64 frames each. Every 128 frames a barrel with bit 7 of parameter 0 set picks a new direction. After a shot no blinking barrel can be entered for `$1E` (30) frames.

## Parameters

| Byte | Meaning |
|---|---|
| 0 | bit 7 set: random direction; otherwise the direction (0 up, `$0E` up-left) |
| 1 | start of the set of eight directions: 0 all, 8 mostly up, 16 mostly right, 24 mostly down |

A touched barrel moves the player to its center and launches at once with a timer of `$14` and half of the normal speed.

## Positions

| Level | Stage | Direction | Position |
|---|---|---|---|
| [Stalagmite Frights](Stalagmite_Frights.md) | level | random, set 0 | (89,6) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | random, set 8 | (3,9), (52,35) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | fixed, up | (10,11), (40,36), (68,36), (25,37), (28,37), (35,37) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | random, set 16 | (63,33) |
| [Stalagmite Frights](Stalagmite_Frights.md) | bonus stage 2 | random, set 8 | (7,4), (13,4), (18,12) |
| [Haunted Hollows](Haunted_Hollows.md) | level | fixed, up-left | (36,7) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | random, set 0 | (52,52), (36,54) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | fixed, up | (16,67), (22,67), (25,67) |

Set 24 is not used in any level.

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `BlinkingBarrelCannonInit` | `03:657c` | `03:657c` | `03:657c` | `03:657c` | `03:657c` |
| `BlinkingBarrelCannonUpdate` | `03:65d7` | `03:65d7` | `03:65d7` | `03:65d7` | `03:65d7` |

## See also

- [Blinking Barrel Cannon](../casual/Blinking_Barrel_Cannon.md)
- [Barrel Cannon](Barrel_Cannon.md)
