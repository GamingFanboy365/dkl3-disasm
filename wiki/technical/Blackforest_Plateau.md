# Blackforest Plateau (technical)

<!-- categories: Technical, Worlds, Blackforest Plateau -->

**Blackforest Plateau** is map 2 of *Donkey Kong Land III*, counted from 0. This page lists the tables that make up its map screen. For a description of the world, see [Blackforest Plateau](../casual/Blackforest_Plateau.md). The map engine itself is the same for every world.

<!-- infobox -->
| Blackforest Plateau | |
|---|---|
| World number | 2 in `$FFAE` (`$FFAD` in the Japanese release) |
| Map points | 9 |
| Contents of the points | `MapNodesBlackforestPlateau`, `02:6363` |
| Coordinates | `MapNodeCoordsBlackforestPlateau`, `02:62ed` |
| Links | `MapLinksBlackforestPlateau`, `02:61c9` |
| Walk after a win | `MapAutoWalkBlackforestPlateau`, `02:6291` |
| Paths | `MapPathsBlackforestPlateau`, `02:6587` |
| Tiles | `WorldMapTiles_BlackforestPlateau`, `1b:54e1` |
| Tilemap | `WorldMapTilemap_BlackforestPlateau`, `1b:751e` |
| Name text | `Name_BlackforestPlateau`, `02:6c92` |
| Song | `$04`, `SONG_WORLD_MAP` |

All addresses are for US v1.0.

## Map points

| Point | Content | Byte | X, Y | Up | Down | Left | Right | Walk after a win |
|--:|---|---|---|--:|--:|--:|--:|---|
| 0 | [Rocketeer Rally](Rocketeer_Rally.md) | `$95` | 58, 68 | +1 | - | - | - | up |
| 1 | [Vertigo Verge](Vertigo_Verge.md) | `$92` | 75, 46 | +1 | -1 | -1 | - | up |
| 2 | [Polar Pitfalls](Polar_Pitfalls.md) | `$8A` | 83, 24 | - | -1 | -1 | +1 | right |
| 3 | [Sheepy Shop](Sheepy_Shop.md) | `$FE` | 116, 17 | - | - | -1 | +1 | right |
| 4 | [Surface Tension](Surface_Tension.md) | `$88` | 149, 16 | - | - | -1 | +1 | right |
| 5 | [Wrinkly Refuge](Wrinkly_Refuge.md) | `$FD` | 189, 24 | - | +1 | -1 | +1 | right |
| 6 | [Tundra Blunda](Tundra_Blunda.md) | `$8B` | 188, 53 | -1 | - | - | +1 | right |
| 7 | [Redwood Rampage](Redwood_Rampage.md) | `$90` | 215, 53 | - | - | -1 | +1 | right |
| 8 | [Arich Attack](Arich_Attack.md) | `$A6` | 247, 35 | - | -1 | - | - | none |

- The content byte is `$80` plus the level ID, `$FD` for Wrinkly Refuge or `$FE` for the Sheepy Shop. `$FF` ends the list.
- X and Y are pixels on the 256 x 144 map. The view scrolls sideways only: `UpdateMapScroll` keeps `rSCX` between 0 and `$60`.
- A link is the step that is added to the point number in `$FFAF`. All steps are +1 or -1, so the world is one line of points. `MapTryMove` allows a step of -1 at any time, but a step of +1 only up to the furthest point reached, which `FindFurthestMapNode` works out when the map is loaded.
- "Walk after a win" is the direction that the game presses by itself after a level is complete for the first time: finished, with both bonus stages and the DK Coin. After a boss it happens every time.
- A path is a list of segments of 5 bytes: X speed and sign, Y speed and sign (in 1/256 pixel per frame), and the number of frames. Going back plays the segments of the path before in reverse.

## Completion

`UpdateWorldCompletionFlags` goes through the points when the map is drawn and writes one byte per world to SRAM, `sMapFlags` (`$A30D` + 2):

| Bit | Set when |
|--:|---|
| 0 | set when the boss is beaten (`SaveBossDefeated`), but cleared again by the next `UpdateWorldCompletionFlags` |
| 1 | the DK Coin flag is set for all levels and the shop (the boss stage is left out) |
| 6 | the completion flag is set for all levels, the boss stage and the shop |

The shop has its own byte in `sShopFlags` (`$A316` + 2): bit 0 is set once the card game was played, bit 1 when the DK Coin was won and bit 6 when the watch was won.

## Shop settings

- **Bonus Coins needed for the first card game:** 32, from `BonusCoinRequirements`, `02:6fa9` (BCD, one byte per world).
- **Hints:** `HintTundraBlunda`, `02:76a3` and `HintSurfaceTension`, `02:76d2`. Bear switches between the two with every hint that is sold.

## Differences between versions

- The points, coordinates, links and walk directions are the same in all five builds. Only their addresses differ.
- The Japanese name is クレムウッドの森 ("Kremwood Forest").
- The Japanese release has a color version of the map: `AttributeMap_WorldMap2`, `22:6149`, and `ScreenPalettes_WorldMap2`, `21:587b`.

| Build | `MapNodesBlackforestPlateau` | `MapNodeCoordsBlackforestPlateau` | `WorldMapTiles_BlackforestPlateau` |
|---|---|---|---|
| US v1.0 | `02:6363` | `02:62ed` | `1b:54e1` |
| US v1.1 | `02:6363` | `02:62ed` | `1b:54e1` |
| English prototype | `02:634d` | `02:62d7` | `1b:54e1` |
| Japanese prototype | `02:6356` | `02:62e0` | `1b:54e0` |
| Japanese release | `02:6389` | `02:6313` | `1b:54e0` |

## Pictures

`python3 tools/extract_assets.py --only screens us` writes the map to `assets/us/screens/WorldMap_BlackforestPlateau.png`.

## See also

- [Blackforest Plateau](../casual/Blackforest_Plateau.md), the player's article
- [Northern Kremisphere](Northern_Kremisphere.md), the overworld map
- [Save data](Save_Data.md)
- [Version differences](../../docs/version_differences.md)
