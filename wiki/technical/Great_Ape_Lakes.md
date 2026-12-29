# Great Ape Lakes (technical)

<!-- categories: Technical, Worlds, Great Ape Lakes -->

**Great Ape Lakes** is map 3 of *Donkey Kong Land III*, counted from 0. This page lists the tables that make up its map screen. For a description of the world, see [Great Ape Lakes](../casual/Great_Ape_Lakes.md). The map engine itself is the same for every world.

<!-- infobox -->
| Great Ape Lakes | |
|---|---|
| World number | 3 in `$FFAE` (`$FFAD` in the Japanese release) |
| Map points | 9 |
| Contents of the points | `MapNodesGreatApeLakes`, `02:636d` |
| Coordinates | `MapNodeCoordsGreatApeLakes`, `02:62ff` |
| Links | `MapLinksGreatApeLakes`, `02:61ed` |
| Walk after a win | `MapAutoWalkGreatApeLakes`, `02:629a` |
| Paths | `MapPathsGreatApeLakes`, `02:6621` |
| Tiles | `WorldMapTiles_GreatApeLakes`, `1b:5eb8` |
| Tilemap | `WorldMapTilemap_GreatApeLakes`, `1b:76d5` |
| Name text | `Name_GreatApeLakes`, `02:6ca8` |
| Song | `$04`, `SONG_WORLD_MAP` |

All addresses are for US v1.0.

## Map points

| Point | Content | Byte | X, Y | Up | Down | Left | Right | Walk after a win |
|--:|---|---|---|--:|--:|--:|--:|---|
| 0 | [Jungle Jeopardy](Jungle_Jeopardy.md) | `$9B` | 20, 42 | - | - | - | +1 | right |
| 1 | [Footloose Falls](Footloose_Falls.md) | `$96` | 89, 53 | - | +1 | -1 | - | down |
| 2 | [Deep Reef Grief](Deep_Reef_Grief.md) | `$82` | 83, 74 | -1 | - | -1 | +1 | right |
| 3 | [Wrinkly Refuge](Wrinkly_Refuge.md) | `$FD` | 146, 70 | - | - | -1 | +1 | right |
| 4 | [Sheepy Shop](Sheepy_Shop.md) | `$FE` | 165, 80 | - | - | -1 | +1 | right |
| 5 | [Karbine Kaos](Karbine_Kaos.md) | `$9E` | 217, 62 | - | -1 | -1 | +1 | right |
| 6 | [Simian Shimmy](Simian_Shimmy.md) | `$91` | 231, 62 | +1 | -1 | - | - | up |
| 7 | [Rockface Chase](Rockface_Chase.md) | `$93` | 228, 33 | +1 | -1 | - | - | up |
| 8 | [Krazy Kaos](Krazy_Kaos.md) | `$A7` | 228, 4 | - | -1 | - | - | none |

- The content byte is `$80` plus the level ID, `$FD` for Wrinkly Refuge or `$FE` for the Sheepy Shop. `$FF` ends the list.
- X and Y are pixels on the 256 x 144 map. The view scrolls sideways only: `UpdateMapScroll` keeps `rSCX` between 0 and `$60`.
- A link is the step that is added to the point number in `$FFAF`. All steps are +1 or -1, so the world is one line of points. `MapTryMove` allows a step of -1 at any time, but a step of +1 only up to the furthest point reached, which `FindFurthestMapNode` works out when the map is loaded.
- "Walk after a win" is the direction that the game presses by itself after a level is complete for the first time: finished, with both bonus stages and the DK Coin. After a boss it happens every time.
- A path is a list of segments of 5 bytes: X speed and sign, Y speed and sign (in 1/256 pixel per frame), and the number of frames. Going back plays the segments of the path before in reverse.

## Completion

`UpdateWorldCompletionFlags` goes through the points when the map is drawn and writes one byte per world to SRAM, `sMapFlags` (`$A30D` + 3):

| Bit | Set when |
|--:|---|
| 0 | set when the boss is beaten (`SaveBossDefeated`), but cleared again by the next `UpdateWorldCompletionFlags` |
| 1 | the DK Coin flag is set for all levels and the shop (the boss stage is left out) |
| 6 | the completion flag is set for all levels, the boss stage and the shop |

The shop has its own byte in `sShopFlags` (`$A316` + 3): bit 0 is set once the card game was played, bit 1 when the DK Coin was won and bit 6 when the watch was won.

## Shop settings

- **Bonus Coins needed for the first card game:** 45, from `BonusCoinRequirements`, `02:6fa9` (BCD, one byte per world).
- **Hints:** `HintDeepReefGrief`, `02:7703` and `HintKarbineKaos`, `02:7733`. Bear switches between the two with every hint that is sold.

## Differences between versions

- The points, coordinates, links and walk directions are the same in all five builds. Only their addresses differ.
- The Japanese name is オランガタンガ湖 ("Lake Orangatanga").
- The Japanese release has a color version of the map: `AttributeMap_WorldMap3`, `22:5f07`, and `ScreenPalettes_WorldMap3`, `21:583b`.

| Build | `MapNodesGreatApeLakes` | `MapNodeCoordsGreatApeLakes` | `WorldMapTiles_GreatApeLakes` |
|---|---|---|---|
| US v1.0 | `02:636d` | `02:62ff` | `1b:5eb8` |
| US v1.1 | `02:636d` | `02:62ff` | `1b:5eb8` |
| English prototype | `02:6357` | `02:62e9` | `1b:5eb8` |
| Japanese prototype | `02:6360` | `02:62f2` | `1b:5eb7` |
| Japanese release | `02:6393` | `02:6325` | `1b:5eb7` |

## Pictures

`python3 tools/extract_assets.py --only screens us` writes the map to `assets/us/screens/WorldMap_GreatApeLakes.png`.

## See also

- [Great Ape Lakes](../casual/Great_Ape_Lakes.md), the player's article
- [Northern Kremisphere](Northern_Kremisphere.md), the overworld map
- [Save data](Save_Data.md)
- [Version differences](../../docs/version_differences.md)
