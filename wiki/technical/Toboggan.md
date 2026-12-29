# Toboggan (technical)

<!-- categories: Technical, Objects -->

The **toboggan** is object type `$31` while it stands in the level. During the ride it is player character `$07`, like an [animal friend](Animal_Friends.md). For a description, see [Toboggan](../casual/Toboggan.md).

<!-- infobox -->
| Toboggan | |
|---|---|
| Object type | `$31`, `OBJTYPE_TOBOGGAN` |
| Start routine | `TobogganInit`, `03:5e1d` |
| Update routine | `TobogganUpdate`, `03:5e34` |
| Rider object | type `$30`, `TobogganRiderInit`, `03:5db4` |
| Character number | `$07` |
| State handlers | `TobogganStateHandlers`, `02:4838` |
| Parameters | `CharacterParams`, `02:4059` |
| Sprites | empty `$62`, Kiddy `$77`, Dixie `$78` |

## States

| State | Handler | Address |
|---|---|---|
| `$00` | `TobogganState_Ride` | `02:48e8` |
| `$05` | `TobogganState_Jump` | `02:498b` |
| `$06` | `TobogganState_Fall` | `02:49a2` |
| `$14` | `TobogganState_Defeated` | `02:49f3` |
| `$15` | `TobogganState_Fall` | `02:49a2` |
| `$16` | `TobogganState_Fall` | `02:49a2` |
| `$17` | `PlayerState_InBarrel` | `02:551d` |
| `$18` | `PlayerState_Launched` | `02:552f` |
| `$23` | `PlayerState_Swim` | `02:57cb` |
| `$24` | `PlayerState_SwimTurn` | `02:5893` |
| `$2B` | `TobogganState_Defeated` | `02:49f3` |

## Movement

| Movement | Value | Pixels per frame |
|---|---|--:|
| On the ground | `$32` | 3.1 |
| In the air, back held / nothing / forward held | `$23` / `$2B` / `$32` | 2.2 / 2.7 / 3.1 |
| Jump | `-$41`, gravity held off up to 7 frames with A | 4.1 up |

`TobogganAirSpeeds` (`02:49e1`) has a slower set, `$1C`, `$23`, `$2B`, for level `$15`, Rocketeer Rally. There is no toboggan in that level, so the set is a leftover. `UnusedTobogganSlopeSpeeds` (`02:4953`) has a speed for each slope; the value is read and then replaced by the fixed one.

`UpdateHazardTouch` marks the player as hurt after a crash into a wall. Getting on gives no time of safety, unlike an [Animal Barrel](Animal_Barrel.md).

## Positions

| Level | Stage | Position |
|---|---|---|
| [Black Ice Blitz](Black_Ice_Blitz.md) | level | (10,5), (106,7) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | bonus stage 2 | (3,4) |
| [Whiplash Dash](Whiplash_Dash.md) | level | (108,7), (6,10) |
| [Whiplash Dash](Whiplash_Dash.md) | bonus stage 2 | (2,6) |

## Differences between builds

The hit box of the sled with a rider reaches 12 pixels to each side in the English prototype (`$33`) and 16 to one side from v1.0 on (`$43`).

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `TobogganInit` | `03:5e1d` | `03:5e1d` | `03:5e1d` | `03:5e1d` | `03:5e1d` |
| `TobogganUpdate` | `03:5e34` | `03:5e34` | `03:5e34` | `03:5e34` | `03:5e34` |
| `TobogganRiderInit` | `03:5db4` | `03:5db4` | `03:5db4` | `03:5db4` | `03:5db4` |
| `TobogganStateHandlers` | `02:4838` | `02:4838` | `02:4826` | `02:4838` | `02:4838` |
| `TobogganAirSpeeds` | `02:49e1` | `02:49e1` | `02:49cf` | `02:49e1` | `02:49e1` |

## See also

- [Toboggan](../casual/Toboggan.md)
