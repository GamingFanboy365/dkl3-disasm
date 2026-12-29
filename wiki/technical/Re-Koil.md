# Re-Koil (technical)

<!-- categories: Technical, Enemies -->

**Re-Koil** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Re-Koil](../casual/Re-Koil.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Re-Koil | |
|---|---|
| Object type | `OBJ_REKOIL` (`$02`) |
| Sprite | `SPR_REKOIL` (`$12`) |
| Set up | `ReKoilInit`, `03:42d7` |
| Every frame | `ReKoilUpdate`, `03:431c` |
| Hit type | `2` |

## How it works

`ReKoilUpdate` waits on the ground for 11 animation frames of 4 game frames, then sets the Y speed from the parameters. Gravity does the rest. Measured in the emulator, one jump follows the other every 59 frames; the jump is 49 pixels high and, with an X speed, 72 pixels wide.

If the turn byte is 1, the direction changes after every landing, so the enemy hops between two spots.

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, turn after each jump (1) or not (0), Y speed (`$BA` = -70), X speed. Speeds are in 1/16 pixel per frame.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$01, $BA, $19` | jumps back and forth | 60 | 9 |
| `$00, $BA, $00` | jumps on the spot | 15 | 7 |

## Where it is used

Counted from the level data of US v1.0: 75 in 16 main levels, 16 in 6 bonus stages.

| Level | Number |
|---|---|
| [Total Rekoil](Total_Rekoil.md) | 9 |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 9 |
| [Miller Instinct](Miller_Instinct.md) | 5 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 3 |
| [Footloose Falls](Footloose_Falls.md) | 2 |
| [Karbine Kaos](Karbine_Kaos.md) | 4 |
| [Rockface Chase](Rockface_Chase.md) | 4 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 6 |
| [Clifftop Critters](Clifftop_Critters.md) | 2 |
| [Rickety Rapids](Rickety_Rapids.md) | 2 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 3 |
| [Stalagmite Frights](Stalagmite_Frights.md) | 11 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 2 |
| [Haunted Hollows](Haunted_Hollows.md) | 5 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 5 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 3 |

| Bonus stage | Number |
|---|---|
| [Total Rekoil](Total_Rekoil.md), bonus stage 1 | 2 |
| [Total Rekoil](Total_Rekoil.md), bonus stage 2 | 1 |
| [Koco Channel](Koco_Channel.md), bonus stage 1 | 2 |
| [Liftshaft Lottery](Liftshaft_Lottery.md), bonus stage 2 | 4 |
| [Bazuka Bombard](Bazuka_Bombard.md), bonus stage 2 | 2 |
| [Ghoulish Grotto](Ghoulish_Grotto.md), bonus stage 2 | 5 |

## Differences between the builds

Placement, English prototype to v1.0: Re-Koils were moved in Tropical Tightropes and Karbine Kaos.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `ReKoilInit` | `03:42d7` | `03:42d7` | `03:42d7` | `03:42d7` | `03:42d7` |
| `ReKoilUpdate` | `03:431c` | `03:431c` | `03:431c` | `03:431c` | `03:431c` |
| `ReKoilAnim` | `03:4380` | `03:4380` | `03:4380` | `03:4380` | `03:4380` |
| `ReKoilDefeatAnim` | `03:43ae` | `03:43ae` | `03:43ae` | `03:43ae` | `03:43ae` |

## See also

- [Re-Koil](../casual/Re-Koil.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
