# Cape Codswallop (technical)

<!-- categories: Technical, Worlds, Cape Codswallop -->

**Cape Codswallop** is map 0 of *Donkey Kong Land III*, counted from 0. This page lists the tables that make up its map screen. For a description of the world, see [Cape Codswallop](../casual/Cape_Codswallop.md). The map engine is the same for all worlds and is described in [Northern Kremisphere (technical)](Northern_Kremisphere.md).

<!-- infobox -->
| Cape Codswallop | |
|---|---|
| World number | 0 in `$FFAE` (`$FFAD` in the Japanese release) |
| Map points | 9 |
| Contents of the points | `MapNodesCapeCodswallop`, `02:634f` |
| Coordinates | `MapNodeCoordsCapeCodswallop`, `02:62c9` |
| Links | `MapLinksCapeCodswallop`, `02:6181` |
| Automatic walk | `MapAutoWalkCapeCodswallop`, `02:627f` |
| Paths | `MapPathsCapeCodswallop`, `02:63a0` |
| Tiles | `WorldMapTiles_CapeCodswallop`, `1b:4000` |
| Tilemap | `WorldMapTilemap_CapeCodswallop`, `1b:71f5` |
| Animation | `AnimateMapWorld0`, `05:6436` |
| Name text | `Name_CapeCodswallop`, `02:6c6c` |
| Song | `$04`, `SONG_WORLD_MAP` |

All addresses are for US v1.0.

## Map points

| Point | Content | Byte | X, Y | Up | Down | Left | Right | Automatic walk |
|--:|---|---|---|--:|--:|--:|--:|---|
| 0 | [Red Wharf](Red_Wharf.md) | `$8C` | 225, 90 | +1 | - | +1 | - | left |
| 1 | [Seabed Shanty](Seabed_Shanty.md) | `$80` | 196, 57 | +1 | -1 | +1 | -1 | left |
| 2 | [Wrinkly Refuge](Wrinkly_Refuge.md) | `$FD` | 171, 24 | - | -1 | +1 | -1 | left |
| 3 | [Ford Knocks](Ford_Knocks.md) | `$8D` | 131, 31 | - | - | +1 | -1 | left |
| 4 | [Total Rekoil](Total_Rekoil.md) | `$83` | 96, 33 | - | +1 | +1 | -1 | left |
| 5 | [Sheepy Shop](Sheepy_Shop.md) | `$FE` | 74, 54 | -1 | +1 | +1 | -1 | left |
| 6 | [Koco Channel](Koco_Channel.md) | `$86` | 30, 77 | +1 | -1 | +1 | -1 | left |
| 7 | [Liftshaft Lottery](Liftshaft_Lottery.md) | `$84` | 62, 48 | +1 | -1 | -1 | +1 | right |
| 8 | [Barbos's Bastion](Barboss_Bastion.md) | `$A4` | 34, 4 | - | - | - | -1 | none |

- The content byte is `$80` plus the level ID, `$FD` for Wrinkly Refuge or `$FE` for the Sheepy Shop. `$FF` ends the list.
- X and Y are pixels on the 256 pixels wide map.
- A link is the step that is added to the point number when that direction is pressed. A dash means that the direction does nothing.
- The automatic walk is the direction that the game presses by itself after a level was completed in full for the first time.

## Paths

Each path leads from one point to the next. Walking back uses the same path in reverse. The map moves the Kong two steps per picture frame, so a walk lasts half as many frames as there are steps.

| Path | Segments | Steps | Way in pixels (X, Y) |
|---|--:|--:|---|
| 0 to 1 | 3 | 118 | -30, -33 |
| 1 to 2 | 5 | 92 | -25, -35 |
| 2 to 3 | 4 | 93 | -43, +7 |
| 3 to 4 | 5 | 83 | -37, +2 |
| 4 to 5 | 3 | 72 | -23, +22 |
| 5 to 6 | 4 | 118 | -46, +23 |
| 6 to 7 | 5 | 112 | +33, -30 |
| 7 to 8 | 5 | 233 | -28, -46 |

The list before the first path has a pointer of its own but belongs to no point. Nothing uses it.

## Shop settings

- **Bonus Coins needed for the card game:** 8, from `BonusCoinRequirements`, `02:6fa9` (BCD, one byte per world).
- **Hints:** `HintTotalRekoil`, `02:75d2`, and `HintKocoChannel`, `02:7607`.

## Differences between versions

- The points, coordinates, links and walk directions are the same in all five builds. Only their addresses differ.
- The Japanese name is コットントップみさき ("Cotton Top Cape").
- The animated tiles exist only in the three English builds.
- The Japanese release has a color version of the map: `AttributeMap_WorldMap0`, `22:65cd`, and `ScreenPalettes_WorldMap0`, `21:58fb`.

| Build | Points | Coordinates | Paths | Tiles |
|---|---|---|---|---|
| US v1.0 | `02:634f` | `02:62c9` | `02:63a0` | `1b:4000` |
| US v1.1 | `02:634f` | `02:62c9` | `02:63a0` | `1b:4000` |
| English prototype | `02:6339` | `02:62b3` | `02:638a` | `1b:4000` |
| Japanese prototype | `02:6342` | `02:62bc` | `02:6393` | `1b:4000` |
| Japanese release | `02:6375` | `02:62ef` | `02:63c6` | `1b:4000` |

## Pictures

`python3 tools/extract_assets.py --only screens us` writes the map to `assets/us/screens/WorldMap_CapeCodswallop.png`.

## See also

- [Cape Codswallop](../casual/Cape_Codswallop.md), the player's article
- [Northern Kremisphere](Northern_Kremisphere.md), the map engine
- [Save data](Save_Data.md)
