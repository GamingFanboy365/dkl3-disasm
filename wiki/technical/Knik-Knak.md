# Knik-Knak (technical)

<!-- categories: Technical, Enemies -->

**Knik-Knak** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Knik-Knak](../casual/Knik-Knak.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Knik-Knak | |
|---|---|
| Object type | `OBJ_NIKNAK` (`$05`) |
| Sprite | `SPR_NIKNAK` (`$00`) |
| Set up | `NikNakInit`, `03:43ba` |
| Every frame | `NikNakUpdate`, `03:43c7` |
| Hit type | `2` |

## How it works

`NikNakUpdate` runs the shared vertical patrol, so a Knik-Knak could fly up and down like a [Buzz](Buzz.md). In every placement the bounds and speeds are zero, and it stays where it is.

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. The types are explained in [Collision](Collision.md).

## Parameters

Six bytes: facing, collision, top bound, bottom bound, speed up, speed down. Speeds are in 1/16 pixel per frame.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$00, $00, $00, $00, $00` | stays in place | 36 | 10 |

## Where it is used

Counted from the level data of US v1.0: 36 in 12 main levels, 10 in 2 bonus stages.

| Level | Number |
|---|---|
| [Ford Knocks](Ford_Knocks.md) | 2 |
| [Koco Channel](Koco_Channel.md) | 4 |
| [Black Ice Blitz](Black_Ice_Blitz.md) | 4 |
| [Riverbank Riot](Riverbank_Riot.md) | 9 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 2 |
| [Tundra Blunda](Tundra_Blunda.md) | 8 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 1 |
| [Simian Shimmy](Simian_Shimmy.md) | 1 |
| [Rockface Chase](Rockface_Chase.md) | 1 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 1 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 2 |

| Bonus stage | Number |
|---|---|
| [Riverbank Riot](Riverbank_Riot.md), bonus stage 2 | 6 |
| [Surface Tension](Surface_Tension.md), bonus stage 1 | 4 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `NikNakInit` | `03:43ba` | `03:43ba` | `03:43ba` | `03:43ba` | `03:43ba` |
| `NikNakUpdate` | `03:43c7` | `03:43c7` | `03:43c7` | `03:43c7` | `03:43c7` |
| `NikNakAnim` | `03:43d5` | `03:43d5` | `03:43d5` | `03:43d5` | `03:43d5` |
| `NikNakTurnAnim` | `03:43e4` | `03:43e4` | `03:43e4` | `03:43e4` | `03:43e4` |
| `NikNakDefeatAnim` | `03:43ee` | `03:43ee` | `03:43ee` | `03:43ee` | `03:43ee` |

## See also

- [Knik-Knak](../casual/Knik-Knak.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
