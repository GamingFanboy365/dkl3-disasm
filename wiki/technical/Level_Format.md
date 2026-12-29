# Level format (technical)

<!-- categories: Technical, Formats, Levels -->

A **level** is put together from a header, a packed map, a tileset and an object layout. All tables for this are in bank `10`. This page explains every part, so that a level can be read without the tools.

<!-- infobox -->
| Level format | |
|---|---|
| Tables | `LevelMasterTable`, `10:4001` |
| Loader | `LoadStage`, `00:3055` |
| Map loader | `LoadMap`, `00:326d` |
| Block size | 32 x 32 pixels, 4 x 4 tiles |
| Levels | 42 |
| Maps | 120, together with the bonus stages |
| Python | `tools/dkl3/rom.py` |

## The master table

Eight big-endian addresses in bank `10`. The Japanese release has a ninth.

| Entry | Label | US v1.0 | Contents |
|--:|---|---|---|
| 0 | `LevelHeaderPointers` | `10:4011` | 42 addresses of level headers |
| 1 | `LevelMapPointers` | `10:4963` | Far pointer to each map: bank, address |
| 2 | `LevelTilesetPointers` | `10:4acb` | Far pointer to the tiles of each tileset |
| 3 | `LevelMetatilePointers` | `10:4aef` | 6 bytes for each tileset, see [Tileset format](Tileset_Format.md) |
| 4 | `LevelSpriteSetPointers` | `10:4b37` | Far pointer to each group set |
| 5 | `LevelObjectLayoutPointers` | `10:4ba9` | Far pointer to each object layout |
| 6 | `BonusHeaderPointers` | `10:447f` | 78 addresses of [bonus headers](Bonus_Stage_Format.md) |
| 7 | `BonusObjectLayoutPointers` | `10:4bcd` | Far pointer to each object layout for bonus stages |
| 8 | `LevelPalettePointers` | Japanese release only | Colors of each tileset |

## Header

25 bytes. Positions are in blocks from the top left corner.

| Offset | Size | Contents |
|--:|--:|---|
| 0 | 1 | Map number |
| 1 | 1 | Tileset |
| 2 | 1 | Object layout |
| 3 | 1 | Flags |
| 4 | 1 | Song |
| 5 | 1 | Water row, `$FF` for none |
| 6 | 1 | Particles: 0 snow, 1 rain, `$FF` none |
| 7 | 2 | Start x, y |
| 9 | 2 | Star Barrel x, y |
| 11 | 6 | x, y after the first, second and third bonus stage |
| 17 | 3 | Numbers of the bonus stages, `$FF` for none; bit 7: does not count for the level (warp room) |
| 20 | 3 | Facing after each of these stages |
| 23 | 2 | Pixel row below which the player is lost, high byte first |

Flags:

| Bit | Meaning |
|--:|---|
| 0 | Slippery ground |
| 3 | Start facing left |
| 5 | Hold the camera; set in no level |
| 6 | Change the colors below the water line. Byte 6 is then an offset for the line |
| 7 | Set in no level |

Example, Red Wharf at `10:4114`: map `$0C`, tileset 2 (Stilt), layout 2, no flags, song `$0B`, water row 8, no particles, start (2,7), Star Barrel (83,4), returns at (74,7), (132,7) and (147,6), bottom `$01C0`.

## Map

The packed form is explained on [Compression](Compression.md). Unpacked, it is width x height bytes, row by row.

- **Below `$80`:** the number of a metatile of the tileset.
- **`$80`:** a block with objects. The bytes after the map hold one object number for each such block, in reading order. Bit 7 of this number is always set. The lower seven bits are an index into the object layout, so a layout can have 128 entries.

`LoadMap` writes each number over its `$80`. It also makes a list of these blocks at `$A400` in save RAM, which tells later which objects have been taken or defeated.

The unpacked map starts behind a table of row pointers at `$C600`. The last row is entered four more times, so that the camera can look below the map.

## Object layout

Three bytes for each object number:

| Offset | Contents |
|--:|---|
| 0 | Metatile to draw in this block (lower seven bits) |
| 1 | Group set |
| 2 | Group within the set |

A group is a record of 8 bytes in its set.

**Byte 0 is not 0: one object.** Byte 0 is the number of an [object definition](Object_System.md). Byte 1 is the position inside the block: x / 2 in the high nibble, y / 2 in the low one. If y is 0, a value for the tileset is used (`TilesetObjectYOffsets`, `1f:4300`). Bytes 2 to 7 are parameters; `include/constants/objects.inc` tells their meaning for each object.

**Byte 0 is 0: collectibles.** These are single bananas, or stars in a star stage. Byte 1 is their number, 1 to 6. The next bytes are their positions in the same form.

The position in the level is block x 32 + position inside the block, in pixels.

There is one object layout per tileset, and all levels with that tileset share it. Bonus stages have a second set of twelve.

## From header to screen

1. Read the header from entry 0 of the master table.
2. Unpack the map and the object numbers with entry 1.
3. Unpack the tiles with entry 2.
4. For each block take the metatile: the map byte, or byte 0 of the layout entry.
5. Place the objects of the layout.

`python3 tools/extract_assets.py --only levels us` does this for all levels and writes pictures and JSON files. For changing maps see [Editing graphics and maps](../../docs/editing_assets.md).

## Differences between versions

The format is the same in all builds. In the Japanese release the ninth address moves the headers two bytes further. The English prototype has other contents for 20 levels.

## See also

- [Bonus stage format](Bonus_Stage_Format.md)
- [Tileset format](Tileset_Format.md)
- [Collision](Collision.md)
- [Object system](Object_System.md)
