# Tileset format (technical)

<!-- categories: Technical, Formats -->

A **tileset** is the scenery of a level: up to 256 tiles and a list of blocks (metatiles) made of 4 x 4 tiles, each with its solid edges. There are 12.

<!-- infobox -->
| Tileset format | |
|---|---|
| Tiles | `LevelTilesetPointers`, `10:4acb` |
| Blocks | `LevelMetatilePointers`, `10:4aef` |
| Loaders | `LoadTileset`, `00:3340`; `LoadMetatilePointers`, `00:3319` |
| Block size | 32 x 32 pixels |
| Python | `Rom.tileset` and `Rom.block` in `tools/dkl3/rom.py` |

## The twelve tilesets

| No. | Name in the source | Scenery | Default object y | Animated tiles |
|--:|---|---|--:|---|
| 0 | Mill | Mill | 0 | |
| 1 | Snow | Snow and ice | 12 | |
| 2 | Stilt | Wooden pier | 12 | |
| 3 | River | River bank | 18 | |
| 4 | Coral | Reef | 12 | |
| 5 | Tree | Giant trees | 18 | |
| 6 | Cliff | Rock face | 12 | |
| 7 | Falls | Waterfalls | 12 | Yes |
| 8 | Cave | Caves | 12 | |
| 9 | Jungle | Jungle | 12 | Yes |
| 10 | Machine | Factory | 0 | |
| 11 | Tube | Pipes | 24 | |

The names come from this project. The course names of [Time Attack](Time_Attack.md) use the same words.

## Tiles

The pointer is three bytes: bank, address high, address low. The tiles are Huffman packed, see [Compression](Compression.md). They are unpacked to `$9000`; tiles `$80` and up land at `$8800`.

A tile is 16 bytes in the usual Game Boy form: two bytes per row, the first with the low bits of the eight pixels, the second with the high bits, leftmost pixel in bit 7.

## Blocks

The second table has 6 bytes per tileset:

| Offset | Contents |
|--:|---|
| 0 | Address of the tile numbers, **low** byte first |
| 2 | Their bank |
| 3 | Bank of the solid edges |
| 4 | Their address, high byte first |

The tile numbers are not stored block by block. They are split into 16 planes, each `$100` bytes after the one before. Plane 0 holds the top left tile of every block, plane 1 the tile to its right, plane 4 the first tile of the second row, and so on. For the 16 tiles of block m:

```python
page = address & 0xFF00
low = (address + m) & 0xFF
tiles = [byte(bank, page + 0x100 * i + low) for i in range(16)]
```

Several tilesets share the pages of one bank side by side. In bank `11`, for example, the Stilt blocks start at `4000` and the Tree blocks at `407f`.

## Solid edges

Four bytes for each block: shape and flags of the left half, shape and flags of the right half. [Collision](Collision.md) explains them. Their number tells how many blocks a tileset has.

## Animated tiles

`MetatileSetAnimTypes` in bank `1f` gives 1 for Falls and 2 for Jungle. `AnimateLevelTiles` then replaces some tiles while the level runs. All other tilesets stand still.

## Color in the Japanese release

A third table, `LevelPalettePointers` (`10:4b39`), has 6 bytes per tileset: a little-endian address and a bank for the attributes, then the same for the palettes.

- **Attributes:** 16 planes like those of the tile numbers. Each byte is the attribute byte of a tile; its low three bits are the palette.
- **Palettes:** 64 bytes, eight palettes of four colors.

## Tools

`python3 tools/extract_assets.py --only metatiles us` draws all blocks and writes their tile numbers and edges. The files in `data/VERSION/metatiles/` can be edited, see [Editing graphics and maps](../../docs/editing_assets.md).

## Differences between versions

- US v1.1 made two snow blocks solid (`$33` and `$3E`).
- 32 blocks of the Tree, River and Machine sets have other edges in the English prototype.
- The pictures are the same in all builds. Only the Japanese release has colors.

## See also

- [Level format](Level_Format.md)
- [Collision](Collision.md)
- [Color and palettes](Color_and_Palettes.md)
