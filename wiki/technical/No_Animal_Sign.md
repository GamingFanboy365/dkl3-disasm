# No Animal Sign (technical)

<!-- categories: Technical, Objects -->

The **No Animal Sign** is object type `$1E`. A second type, `$2D`, does the same without a picture. For a description, see [No Animal Sign](../casual/No_Animal_Sign.md).

<!-- infobox -->
| No Animal Sign | |
|---|---|
| Object types | `$1E`, `OBJTYPE_NO_ANIMAL_SIGN`; `$2D`, `OBJTYPE_INVISIBLE_NO_ANIMAL_SIGN` |
| Start routines | `NoAnimalSignInit`, `03:55a8`; `InvisibleNoAnimalSignInit`, `03:559f` |
| Update routine | `NoAnimalSignUpdate`, `03:55d0` |
| Sprite | `$72`, frame 1 for the invisible type |

## Parameters

| Byte | Meaning | Placed |
|---|---|---|
| 0 | side to pass: 0 or 1 | 0: 44, 1: 10 |
| 1 | object to create as a reward, `$FF` none | always `$FF` |
| 2 | parameter for the reward | 0 |
| 3 | only this character, 0 any | always 0 |

## How it works

`NoAnimalSignUpdate` does not use the normal contact test. It compares the distances and acts when the player is less than 10 pixels past the sign on the side given by parameter 0 and at about the same height. Characters 0 and 1 are ignored, and so is the defeat state `$14`.

It then plays sound `$0E`, clears the time of safety and calls `ChangeCharacter` with `hFFAC`. Each sign works once.

The code can also create a reward object. No sign in the game uses this.

## Positions

| Level | Stage | Side | Position |
|---|---|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | level | 0 | (39,22), (21,68) |
| [Seabed Shanty](Seabed_Shanty.md) | warp room | 0 | (8,5) |
| [Ford Knocks](Ford_Knocks.md) | level | 1 | (85,10) |
| [Koco Channel](Koco_Channel.md) | level | 0 | (71,3) |
| [Koco Channel](Koco_Channel.md) | level | 1 | (132,6) |
| [Koco Channel](Koco_Channel.md) | bonus stage 1 | 0 | (36,10) |
| [Coral Quarrel](Coral_Quarrel.md) | level | 0 | (4,4) |
| [Minky Mischief](Minky_Mischief.md) | level | 0 | (27,26), (63,42) |
| [Minky Mischief](Minky_Mischief.md) | bonus stage 2 | 0 | (3,13) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | level | 0 | (218,4) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | bonus stage 2 | 0 | (41,4) |
| [Miller Instinct](Miller_Instinct.md) | level | 1 | (12,21), (22,21), (23,102) |
| [Miller Instinct](Miller_Instinct.md) | bonus stage 1 | 0 | (3,3), (23,10) |
| [Redwood Rampage](Redwood_Rampage.md) | level | 0 | (48,7), (29,11) |
| [Footloose Falls](Footloose_Falls.md) | level | 0 | (25,67) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | level | 0 | (53,39) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | bonus stage 2 | 0 | (6,3) |
| [Karbine Kaos](Karbine_Kaos.md) | level | 0 | (61,23) |
| [Rickety Rapids](Rickety_Rapids.md) | level | 0 | (33,42) |
| [Ugly Ducting](Ugly_Ducting.md) | level | 0 | (14,7), (38,21) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | 0 | (48,8), (35,19), (37,27) |
| [Whiplash Dash](Whiplash_Dash.md) | level | 0 | (70,9), (182,10) |
| [Whiplash Dash](Whiplash_Dash.md) | bonus stage 2 | 1 | (26,6) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | bonus stage 2 | 1 | (10,7) |
| [Haunted Hollows](Haunted_Hollows.md) | bonus stage 2 | 0 | (37,6) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | 1 | (205,3), (4,4), (14,4) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | 0 | (26,34), (39,47) |

Invisible type:

| Level | Stage | Position |
|---|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | warp room | (8,4) |
| [Ford Knocks](Ford_Knocks.md) | level | (85,8) |
| [Koco Channel](Koco_Channel.md) | level | (132,2), (132,4) |
| [Koco Channel](Koco_Channel.md) | bonus stage 1 | (36,7) |
| [Minky Mischief](Minky_Mischief.md) | bonus stage 2 | (3,10), (4,13) |
| [Miller Instinct](Miller_Instinct.md) | level | (22,19) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | level | (53,38), (53,40) |
| [Karbine Kaos](Karbine_Kaos.md) | level | (61,20) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | (48,5), (35,16) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | (26,31) |

## Differences between builds

An invisible sign was added at (61,20) in Karbine Kaos after the English prototype.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `NoAnimalSignInit` | `03:55a8` | `03:55a8` | `03:55ad` | `03:55a8` | `03:55a8` |
| `InvisibleNoAnimalSignInit` | `03:559f` | `03:559f` | `03:55a4` | `03:559f` | `03:559f` |
| `NoAnimalSignUpdate` | `03:55d0` | `03:55d0` | `03:55d5` | `03:55d0` | `03:55d0` |

## See also

- [No Animal Sign](../casual/No_Animal_Sign.md)
