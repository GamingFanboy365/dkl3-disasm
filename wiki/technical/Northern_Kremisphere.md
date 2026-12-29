# Northern Kremisphere (technical)

<!-- categories: Technical, Worlds, Places and modes -->

The **Northern Kremisphere** is map 6 in the code of *Donkey Kong Land III*: the overworld, whose points are the six worlds. It runs on the same engine as the world maps. This page describes that engine and the data of the overworld. For a description of the map in play, see [Northern Kremisphere](../casual/Northern_Kremisphere.md).

<!-- infobox -->
| World map engine | |
|---|---|
| Main routine | `WorldMapMain`, `02:5b5a` |
| Caller | `WorldMapLoop`, `00:01c9` |
| Maps | 7 (0-5 worlds, 6 overworld) |
| Current map | `$FFAE` (`$FFAD` in the Japanese release) |
| Current point | `$FFAF` (`$FFAE` in the Japanese release) |
| Tiles of the overworld | `WorldMapTiles_Overview`, `1c:5f86` |
| Tilemap of the overworld | `WorldMapTilemap_Overview`, `1b:7caf` |
| Song | `$04`, `SONG_WORLD_MAP` |

All addresses are for US v1.0 unless noted otherwise.

## Tables

Each table starts with seven pointers, one per map. `InitWorldMap` (`02:60ef`) copies the pointers of the current map to RAM. All of them are stored with the high byte first.

| Table | Address | RAM copy | Entry for each point |
|---|---|---|---|
| `MapNodeCoordTables` | `02:62bb` | `$DF90` | X and Y in pixels, 2 bytes |
| `MapAutoWalkTables` | `02:6271` | `$DF92` | a direction of the Control Pad, 1 byte |
| `MapLinkTables` | `02:6173` | `$DF94` | steps for up, down, left and right, 4 signed bytes |
| `MapNameTables` | `02:68a8` | `$DF96` | pointer to the name text |
| `MapPathTables` | `02:6392` | `$DF98` | pointer to the path to the next point |
| `MapNodeTables` | `02:6341` | `$DF9A` | content, 1 byte |

`MapGraphicsTable` (`02:6149`) has six bytes per map: bank and address of the compressed tiles, then bank and address of the compressed tilemap.

The content byte is `$80` plus the level ID or, on the overworld, `$80` plus the world number. `$FD` stands for Wrinkly Refuge, `$FE` for the Sheepy Shop, and `$FF` ends the list.

## Points of the overworld

| Point | Content | Byte | X, Y | Up | Down | Left | Right | Automatic walk |
|--:|---|---|---|--:|--:|--:|--:|---|
| 0 | [Cape Codswallop](Cape_Codswallop.md) | `$80` | 208, 106 | +1 | - | +1 | - | up |
| 1 | [Primate Plains](Primate_Plains.md) | `$81` | 45, 71 | +1 | - | +1 | -1 | up |
| 2 | [Blackforest Plateau](Blackforest_Plateau.md) | `$82` | 61, 24 | - | -1 | -1 | +1 | right |
| 3 | [Great Ape Lakes](Great_Ape_Lakes.md) | `$83` | 97, 23 | - | - | -1 | +1 | right |
| 4 | [Tin Can Valley](Tin_Can_Valley.md) | `$84` | 180, 24 | - | +1 | -1 | +1 | down |
| 5 | [Lost World](Lost_World.md) | `$85` | 213, 75 | -1 | - | -1 | - | none |

## Paths

A path is a list of segments of five bytes, ended by `$FF`:

| Byte | Meaning |
|--:|---|
| 0 | X speed in 1/256 pixel per step |
| 1 | X sign, `$00` right, `$FF` left |
| 2 | Y speed in 1/256 pixel per step |
| 3 | Y sign, `$00` down, `$FF` up |
| 4 | number of steps |

The path of a point leads to the next point. To walk back, `PrevMapPathSegment` reads the segments in front of the pointer of the current point from last to first and inverts the signs. This works because the paths are stored one after the other.

| Path | Segments | Steps | Way in pixels (X, Y) |
|---|--:|--:|---|
| Cape Codswallop to Primate Plains | 10 | 383 | -166, -36 |
| Primate Plains to Blackforest Plateau | 4 | 134 | +15, -47 |
| Blackforest Plateau to Great Ape Lakes | 2 | 78 | +37, -2 |
| Great Ape Lakes to Tin Can Valley | 5 | 186 | +85, +1 |
| Tin Can Valley to Lost World | 2 | 141 | +33, +52 |

The main loop calls `HandleMapInput` twice per frame, so a walk lasts half as many frames as it has steps.

## Movement

`HandleMapInput` (`02:5e19`) reads the Control Pad and the A Button only. There is no code for leaving a world with a button. `MapTryMove` (`02:5e60`) looks up the step for the direction:

- `0`: nothing happens.
- `-1`: always allowed.
- `+1`: allowed as long as the current point is before the furthest open one.

`FindFurthestMapNode` (`02:5d51`) works out the furthest open point when the map is loaded. In a world, it is the first level whose flag bit 0 (cleared) is not set; Wrinkly Refuge and the Sheepy Shop are skipped. On the overworld it is the first world whose boss level (level IDs `$24` to `$29`) is not cleared.

`UpdateMapScroll` keeps the Kong in the middle: `rSCX` is the X coordinate minus `$50`, limited to 0 to `$60`. The maps do not scroll vertically.

### Automatic walk

`QueueMapAutoWalk` (`02:5d2e`) presses the direction from `MapAutoWalkTables` once if `wMapAutoWalk` is set. In an emulator, this happened after a level that had just been completed with both bonus stages and the DK Coin, but not after a level that was only finished. After a boss, `WorldMapMain` changes to the overworld first and the Kong walks on from there.

After the game has been beaten, `WorldMapMain` sets the map to 6 and the point to 4 and walks once more, as part of the ending.

## Entering a point

A press of A copies the content byte to `$FFA6`, which ends the loop. The return value tells the caller what to load:

| Value | Meaning |
|---|---|
| `$00`-`$29` | level ID |
| `$FD` | Sheepy Shop |
| `$FE` | Wrinkly Refuge |
| `$FF` | another map was chosen |

The two shop values are swapped compared with the table.

## Lost World

Two checks belong to the Lost World. Both use `ShowLostWorldScreen` (`03:7694`) for K. Rool's text and store the result in `wLostWorldGateFlags` (`$C5BF`).

- **Entering the world:** at least 35 DK Coins, compared with `$FFB5` in BCD. Bit 1 is set when passed.
- **Entering K. Rool's Last Stand** (level `$29`): exactly 42 DK Coins and at least 6 watches (`$FFB6`). Bit 0 is set when passed.

The gate at 35 coins was tried in an emulator with 0 and 35 coins; the second check was only read in the code.

If bit 6 of the flags of K. Rool Duel is set, `WorldMapMain` writes the tiles `$DB` to `$DE` to `$997A` and `$999A`. They show the top of a pipe in the sea.

## Completion flags

`UpdateWorldCompletionFlags` (`02:6079`) writes one byte per map to `sMapFlags` (`$A30D`) each time a map is loaded:

| Bit | Set when |
|--:|---|
| 1 | the DK Coin flag is set for all levels and the shop; the boss level is left out |
| 6 | the completion flag is set for all levels, the boss level and the shop |

`DrawMapNodeName` (`02:5f72`) shows bit 6 as an exclamation mark and bit 1 as a DK Coin next to the name.

Two oddities:

- `SaveBossDefeated` (`05:4236`) also sets bit 0 in this byte, but the routine above rewrites the whole byte without it. The overworld does not need it, because it reads the flags of the boss levels.
- For map 6 itself, the routine treats the contents `$80` to `$85` as level IDs and checks levels 0 to 5 instead of the six worlds. No code that uses the result was found.

## Differences between versions

- The points, links, coordinates and paths are the same in all five builds.
- The English builds animate parts of the maps, such as the sea (`AnimateWorldMap`, `05:641a`). In both Japanese builds the maps stand still.
- The Japanese release adds `MapColorTable` (`02:616f`) with an attribute map and palettes for each map. Those of the overworld are at `22:72bd` and `21:5b3b`.
- In the English prototype, K. Rool's Last Stand checks only the watches, not the DK Coins.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese release |
|---|---|---|---|---|---|
| `WorldMapMain` | `02:5b5a` | `02:5b5a` | `02:5b49` | `02:5b61` | `02:5b61` |
| `HandleMapInput` | `02:5e19` | `02:5e19` | `02:5e03` | `02:5e1f` | `02:5ded` |
| `MapGraphicsTable` | `02:6149` | `02:6149` | `02:6133` | `02:613c` | `02:6145` |
| `MapLinkTables` | `02:6173` | `02:6173` | `02:615d` | `02:6166` | `02:6199` |
| `MapAutoWalkTables` | `02:6271` | `02:6271` | `02:625b` | `02:6264` | `02:6297` |
| `MapNodeCoordTables` | `02:62bb` | `02:62bb` | `02:62a5` | `02:62ae` | `02:62e1` |
| `MapNodeTables` | `02:6341` | `02:6341` | `02:632b` | `02:6334` | `02:6367` |
| `MapPathTables` | `02:6392` | `02:6392` | `02:637c` | `02:6385` | `02:63b8` |
| `MapNameTables` | `02:68a8` | `02:68a8` | `02:6892` | `02:689b` | `02:68ce` |

## Pictures

`python3 tools/extract_assets.py --only screens us` writes the map to `assets/us/screens/WorldMap_Overview.png`.

## See also

- [Northern Kremisphere](../casual/Northern_Kremisphere.md), the player's article
- [Cape Codswallop](Cape_Codswallop.md), [Primate Plains](Primate_Plains.md), [Blackforest Plateau](Blackforest_Plateau.md), [Great Ape Lakes](Great_Ape_Lakes.md), [Tin Can Valley](Tin_Can_Valley.md) and [Lost World](Lost_World.md)
- [Save data](Save_Data.md)
