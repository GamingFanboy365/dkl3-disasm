# Lemguin (technical)

<!-- categories: Technical, Enemies -->

**Lemguin** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Lemguin](../casual/Lemguin.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Lemguin | |
|---|---|
| Object type | `OBJ_LEMGUIN` (`$2F`), `OBJ_LEMGUIN_SPAWNER` (`$30`) |
| Sprite | `SPR_LEMGUIN` (`$14`) |
| Set up | `LemguinInit`, `03:5c79` |
| Every frame | `LemguinUpdate`, `03:5c86` |
| Hit type | `3` or `2` |

## How it works

No Lemguin is placed in a level directly. The levels hold an invisible `OBJ_LEMGUIN_SPAWNER`, which makes a Lemguin every 128 frames (interval mask `$7F`).

A Lemguin starts with a small hop (Y speed -47/16) and then slides at 28/16 pixels per frame. `LemguinUpdate` sets the hit type like [Krimp](Krimp.md) does. If something solid stops it, it counts as defeated and falls out of the level.

## Hit type

`3` in front (hurts, unless jumped on), `2` behind (rolling and spinning beat it too). The types are explained in [Collision](Collision.md).

## Parameters

Two bytes for the spawner: facing, interval mask.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$7F` | one every 128 frames | 6 | 3 |

## Where it is used

Counted from the level data of US v1.0: 6 in 2 main levels, 3 in 1 bonus stage.

| Level | Number |
|---|---|
| [Polar Pitfalls](Polar_Pitfalls.md) | 1 |
| [Tundra Blunda](Tundra_Blunda.md) | 5 |

| Bonus stage | Number |
|---|---|
| [Tundra Blunda](Tundra_Blunda.md), bonus stage 2 | 3 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `LemguinInit` | `03:5c79` | `03:5c79` | `03:5c79` | `03:5c79` | `03:5c79` |
| `LemguinUpdate` | `03:5c86` | `03:5c86` | `03:5c86` | `03:5c86` | `03:5c86` |
| `LemguinSpawnerInit` | `03:5d51` | `03:5d51` | `03:5d51` | `03:5d51` | `03:5d51` |
| `LemguinSpawnerUpdate` | `03:5d72` | `03:5d72` | `03:5d72` | `03:5d72` | `03:5d72` |
| `LemguinAnim` | `03:5d25` | `03:5d25` | `03:5d25` | `03:5d25` | `03:5d25` |
| `LemguinDefeatAnim` | `03:5d45` | `03:5d45` | `03:5d45` | `03:5d45` | `03:5d45` |

## See also

- [Lemguin](../casual/Lemguin.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
