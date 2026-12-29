# Krazy Kaos (technical)

<!-- categories: Technical, Levels, Great Ape Lakes -->

**Krazy Kaos** is stage `$27` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Krazy Kaos](../casual/Krazy_Kaos.md).

<!-- infobox -->
| Krazy Kaos | |
|---|---|
| World | [Great Ape Lakes](Great_Ape_Lakes.md), map point 9 |
| Level ID | `$27` |
| Header | `LevelHeader_KrazyKaos`, `10:441b` |
| Map | `Map_KrazyKaos`, `1a:7d5e` |
| Size | 9 x 11 blocks (288 x 352 pixels) |
| Tileset | `Machine` |
| Song | `$1B`, `SONG_BOSS` |
| Flags | `$00` |
| Water line | none |
| Start | (2,9) |
| Deadly depth | `$0180` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Boss and enemies

| Object | Count | Where |
|---|--:|---|
| Kaos | 1 | (4,6) |

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is ふくしゅうのマシン カオス ("Machine of Revenge, Kaos").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:441b` | `1a:7d5e` |
| US v1.1 | `10:441b` | `1a:7d5e` |
| English prototype | `10:441b` | `1a:7d6a` |
| Japanese prototype | `10:441b` | `1a:7d5e` |
| Japanese release | `10:441d` | `1a:7d5e` |

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/39_KrazyKaos.png`.

## See also

- [Krazy Kaos](../casual/Krazy_Kaos.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
