# Bleak Magic (technical)

<!-- categories: Technical, Levels, Primate Plains -->

**Bleak Magic** is stage `$25` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Bleak Magic](../casual/Bleak_Magic.md).

<!-- infobox -->
| Bleak Magic | |
|---|---|
| World | [Primate Plains](Primate_Plains.md), map point 9 |
| Level ID | `$25` |
| Header | `LevelHeader_BleakMagic`, `10:40fb` |
| Map | `Map_BleakMagic`, `1a:7d9d` |
| Size | 7 x 9 blocks (224 x 288 pixels) |
| Tileset | `Snow` |
| Song | `$1B`, `SONG_BOSS` |
| Flags | `$09` |
| Water line | none |
| Start | (4,6) |
| Deadly depth | `$0140` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Boss and enemies

| Object | Count | Where |
|---|--:|---|
| Bleak | 1 | (1,6) |

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is ゆきのかいじん ブリーク ("Snow Phantom, Bleak").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:40fb` | `1a:7d9d` |
| US v1.1 | `10:40fb` | `1a:7d9d` |
| English prototype | `10:40fb` | `1a:7da9` |
| Japanese prototype | `10:40fb` | `1a:7d9d` |
| Japanese release | `10:40fd` | `1a:7d9d` |

## Notes

- Header flags `$09`: bit 0 makes the ground slippery, bit 3 makes the Kongs start facing left.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/37_BleakMagic.png`.

## See also

- [Bleak Magic](../casual/Bleak_Magic.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
