# Booty Bird (technical)

<!-- categories: Technical, Enemies -->

**Booty Bird** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Booty Bird](../casual/Booty_Bird.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Booty Bird | |
|---|---|
| Object type | `OBJ_BOOTY_BIRD` (`$18`) |
| Sprite | `SPR_BOOTY_BIRD` (`$05`) |
| Set up | `BootyBirdInit`, `03:4c54` |
| Every frame | `BootyBirdUpdate`, `03:4c82` |
| Hit type | `2` |

## How it works

`BootyBirdUpdate` only checks for a defeat; the bird has no movement of its own. When it is beaten, the script `BootyBirdItemScript` turns the third parameter into an object through the table `BootyBirdItems` (`03:4d19`), which has nine entries. Most of them, a barrel among them, are never used in a level.

A second type, `OBJ_BOOTY_BIRD_WALKER` (`$19`), flies from side to side and carries nothing. It works, but no level uses it.

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. The types are explained in [Collision](Collision.md).

## Parameters

Three bytes: facing, collision, carried item (a frame number).

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$00, $0F` | banana bunch | 4 | 6 |
| `$00, $09` | letter N | 2 | 0 |
| `$00, $06` | letter O | 1 | 0 |

## Where it is used

Counted from the level data of US v1.0: 7 in 5 main levels, 6 in 3 bonus stages.

| Level | Number |
|---|---|
| [Total Rekoil](Total_Rekoil.md) | 2 |
| [Koco Channel](Koco_Channel.md) | 1 |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 2 |
| [Footloose Falls](Footloose_Falls.md) | 1 |
| [Simian Shimmy](Simian_Shimmy.md) | 1 |

| Bonus stage | Number |
|---|---|
| [Ford Knocks](Ford_Knocks.md), bonus stage 1 | 2 |
| [Jetty Jitters](Jetty_Jitters.md), bonus stage 1 | 2 |
| [Bazuka Bombard](Bazuka_Bombard.md), bonus stage 2 | 2 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BootyBirdInit` | `03:4c54` | `03:4c54` | `03:4c59` | `03:4c54` | `03:4c54` |
| `BootyBirdUpdate` | `03:4c82` | `03:4c82` | `03:4c87` | `03:4c82` | `03:4c82` |
| `BootyBirdHoverAnim` | `03:4ce6` | `03:4ce6` | `03:4ceb` | `03:4ce6` | `03:4ce6` |
| `BootyBirdDefeatAnim` | `03:4d0b` | `03:4d0b` | `03:4d10` | `03:4d0b` | `03:4d0b` |

## See also

- [Booty Bird](../casual/Booty_Bird.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
