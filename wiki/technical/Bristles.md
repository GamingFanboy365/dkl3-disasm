# Bristles (technical)

<!-- categories: Technical, Enemies -->

**Bristles** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Bristles](../casual/Bristles.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Bristles | |
|---|---|
| Object type | `OBJ_BRISTLES` (`$29`) |
| Sprite | `SPR_BRISTLES` (`$0F`) |
| Set up | `BristlesInit`, `03:59de` |
| Every frame | `BristlesUpdate`, `03:59f3` |
| Hit type | `4` or `5` |

## How it works

`BristlesUpdate` runs the shared horizontal patrol at 12/16 pixel per frame and sets the hit type in every frame, from the facing and the side on which the player is.

## Hit type

`4` in front (hurts, unless a Kong rolls or spins into it), `5` behind (always hurts). The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$03, $00, $00` | turns only at walls and edges | 70 | 0 |
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 18 | 0 |
| `$02, $FE, $02` | patrols from 2 blocks to the left to 2 blocks to the right, and turns at walls and edges | 3 | 0 |
| `$00, $00, $00` | no bounds: turns at walls, walks off edges | 1 | 0 |

## Where it is used

Counted from the level data of US v1.0: 92 in 20 main levels, none in bonus stages.

| Level | Number |
|---|---|
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 6 |
| [Minky Mischief](Minky_Mischief.md) | 2 |
| [Riverbank Riot](Riverbank_Riot.md) | 6 |
| [Miller Instinct](Miller_Instinct.md) | 8 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 3 |
| [Surface Tension](Surface_Tension.md) | 5 |
| [Redwood Rampage](Redwood_Rampage.md) | 2 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 9 |
| [Footloose Falls](Footloose_Falls.md) | 5 |
| [Karbine Kaos](Karbine_Kaos.md) | 2 |
| [Simian Shimmy](Simian_Shimmy.md) | 3 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 1 |
| [Clifftop Critters](Clifftop_Critters.md) | 1 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 4 |
| [Stalagmite Frights](Stalagmite_Frights.md) | 7 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 |
| [Haunted Hollows](Haunted_Hollows.md) | 3 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 5 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 7 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 12 |

## Differences between the builds

Placement, English prototype to v1.0: three Bristles in Miller Instinct, at (10,59), (12,43) and (14,43), and one in Barrel Boulevard got other movement settings.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BristlesInit` | `03:59de` | `03:59de` | `03:59e3` | `03:59de` | `03:59de` |
| `BristlesUpdate` | `03:59f3` | `03:59f3` | `03:59f8` | `03:59f3` | `03:59f3` |
| `BristlesAnim` | `03:5a27` | `03:5a27` | `03:5a2c` | `03:5a27` | `03:5a27` |
| `BristlesTurnAnim` | `03:5a39` | `03:5a39` | `03:5a3e` | `03:5a39` | `03:5a39` |
| `BristlesDefeatAnim` | `03:5a45` | `03:5a45` | `03:5a4a` | `03:5a45` | `03:5a45` |

## See also

- [Bristles](../casual/Bristles.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
