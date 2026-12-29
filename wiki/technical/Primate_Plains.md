# Primate Plains (technical)

<!-- categories: Technical, Worlds, Primate Plains -->

**Primate Plains** is map 1 of *Donkey Kong Land III*, counted from 0. This page lists the tables that make up its map screen. For a description of the world, see [Primate Plains](../casual/Primate_Plains.md). The map engine is the same for all worlds and is described in [Northern Kremisphere (technical)](Northern_Kremisphere.md).

<!-- infobox -->
| Primate Plains | |
|---|---|
| World number | 1 in `$FFAE` (`$FFAD` in the Japanese release) |
| Map points | 9 |
| Contents of the points | `MapNodesPrimatePlains`, `02:6359` |
| Coordinates | `MapNodeCoordsPrimatePlains`, `02:62db` |
| Links | `MapLinksPrimatePlains`, `02:61a5` |
| Automatic walk | `MapAutoWalkPrimatePlains`, `02:6288` |
| Paths | `MapPathsPrimatePlains`, `02:6470` |
| Tiles | `WorldMapTiles_PrimatePlains`, `1b:4abb` |
| Tilemap | `WorldMapTilemap_PrimatePlains`, `1b:7360` |
| Animation | `AnimateMapWorld1`, `05:64c6` |
| Name text | `Name_PrimatePlains`, `02:6c7f` |
| Song | `$04`, `SONG_WORLD_MAP` |

All addresses are for US v1.0.

## Map points

| Point | Content | Byte | X, Y | Up | Down | Left | Right | Automatic walk |
|--:|---|---|---|--:|--:|--:|--:|---|
| 0 | [Coral Quarrel](Coral_Quarrel.md) | `$81` | 238, 250 | - | +1 | +1 | - | left |
| 1 | [Minky Mischief](Minky_Mischief.md) | `$8F` | 230, 66 | -1 | +1 | - | - | down |
| 2 | [Jetty Jitters](Jetty_Jitters.md) | `$8E` | 167, 92 | +1 | -1 | +1 | -1 | left |
| 3 | [Wrinkly Refuge](Wrinkly_Refuge.md) | `$FD` | 141, 34 | - | -1 | +1 | - | left |
| 4 | [Black Ice Blitz](Black_Ice_Blitz.md) | `$89` | 111, 31 | - | - | +1 | -1 | left |
| 5 | [Sheepy Shop](Sheepy_Shop.md) | `$FE` | 85, 62 | -1 | +1 | -1 | +1 | down |
| 6 | [Riverbank Riot](Riverbank_Riot.md) | `$87` | 24, 63 | - | - | -1 | +1 | right |
| 7 | [Miller Instinct](Miller_Instinct.md) | `$85` | 62, 18 | +1 | -1 | - | - | up |
| 8 | [Bleak Magic](Bleak_Magic.md) | `$A5` | 71, 8 | - | -1 | -1 | - | none |

- The content byte is `$80` plus the level ID, `$FD` for Wrinkly Refuge or `$FE` for the Sheepy Shop. `$FF` ends the list.
- X and Y are pixels on the 256 pixels wide map.
- A link is the step that is added to the point number when that direction is pressed. A dash means that the direction does nothing.
- The automatic walk is the direction that the game presses by itself after a level was completed in full for the first time.

## Paths

Each path leads from one point to the next. Walking back uses the same path in reverse. The map moves the Kong two steps per picture frame, so a walk lasts half as many frames as there are steps.

| Path | Segments | Steps | Way in pixels (X, Y) |
|---|--:|--:|---|
| 0 to 1 | 5 | 150 | -7, +75 |
| 1 to 2 | 7 | 197 | -65, +28 |
| 2 to 3 | 9 | 214 | -26, -61 |
| 3 to 4 | 1 | 64 | -31, -3 |
| 4 to 5 | 5 | 127 | -26, +33 |
| 5 to 6 | 12 | 309 | -61, +2 |
| 6 to 7 | 7 | 171 | +39, -47 |
| 7 to 8 | 2 | 31 | +9, -11 |

The list before the first path has a pointer of its own but belongs to no point. Nothing uses it.

## Shop settings

- **Bonus Coins needed for the card game:** 21, from `BonusCoinRequirements`, `02:6fa9` (BCD, one byte per world).
- **Hints:** `HintCoralQuarrel`, `02:763a`, and `HintMillerInstinct`, `02:766f`.

## Differences between versions

- The points, coordinates, links and walk directions are the same in all five builds. Only their addresses differ.
- The Japanese name is クレミス大へいげん ("Great Plains of Kremis").
- The animated tiles exist only in the three English builds.
- The Japanese release has a color version of the map: `AttributeMap_WorldMap1`, `22:638b`, and `ScreenPalettes_WorldMap1`, `21:58bb`.

| Build | Points | Coordinates | Paths | Tiles |
|---|---|---|---|---|
| US v1.0 | `02:6359` | `02:62db` | `02:6470` | `1b:4abb` |
| US v1.1 | `02:6359` | `02:62db` | `02:6470` | `1b:4abc` |
| English prototype | `02:6343` | `02:62c5` | `02:645a` | `1b:4abb` |
| Japanese prototype | `02:634c` | `02:62ce` | `02:6463` | `1b:4abb` |
| Japanese release | `02:637f` | `02:6301` | `02:6496` | `1b:4abb` |

## Pictures

`python3 tools/extract_assets.py --only screens us` writes the map to `assets/us/screens/WorldMap_PrimatePlains.png`.

## See also

- [Primate Plains](../casual/Primate_Plains.md), the player's article
- [Northern Kremisphere](Northern_Kremisphere.md), the map engine
- [Save data](Save_Data.md)
