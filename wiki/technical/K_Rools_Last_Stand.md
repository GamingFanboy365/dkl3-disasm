# K. Rool's Last Stand (technical)

<!-- categories: Technical, Levels, The Lost World -->

**K. Rool's Last Stand** is stage `$29` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [K. Rool's Last Stand](../casual/K_Rools_Last_Stand.md).

<!-- infobox -->
| K. Rool's Last Stand | |
|---|---|
| World | [The Lost World](Lost_World.md), map point 9 |
| Level ID | `$29` |
| Header | `LevelHeader_KRoolsLastStand`, `10:4353` |
| Map | `Map_KRoolsLastStand`, `1a:7e0c` |
| Size | 11 x 10 blocks (352 x 320 pixels) |
| Tileset | `Cave` |
| Song | `$1B`, `SONG_BOSS` |
| Flags | `$00` |
| Water line | none |
| Start | (6,7) |
| Deadly depth | `$0160` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Boss and enemies

| Object | Count | Where |
|---|--:|---|
| K. Rool | 1 | (8,5) |

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is さいごのたいけつ!!クルール ("Final Showdown!! K. Rool").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4353` | `1a:7e0c` |
| US v1.1 | `10:4353` | `1a:7e0c` |
| English prototype | `10:4353` | `1a:7e18` |
| Japanese prototype | `10:4353` | `1a:7e0c` |
| Japanese release | `10:4355` | `1a:7e0c` |

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/41_KRoolsLastStand.png`.

## See also

- [K. Rool's Last Stand](../casual/K_Rools_Last_Stand.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
