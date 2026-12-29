# K. Rool Duel (technical)

<!-- categories: Technical, Levels, Tin Can Valley -->

**K. Rool Duel** is stage `$28` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [K. Rool Duel](../casual/K_Rool_Duel.md).

<!-- infobox -->
| K. Rool Duel | |
|---|---|
| World | [Tin Can Valley](Tin_Can_Valley.md), map point 9 |
| Level ID | `$28` |
| Header | `LevelHeader_KRoolDuel`, `10:4466` |
| Map | `Map_KRoolDuel`, `1a:7dcf` |
| Size | 11 x 8 blocks (352 x 256 pixels) |
| Tileset | `Tube` |
| Song | `$1B`, `SONG_BOSS` |
| Flags | `$40` |
| Water line | none |
| Start | (4,2) |
| Deadly depth | `$0140` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Boss and enemies

| Object | Count | Where |
|---|--:|---|
| K. Rool | 1 | (8,6) |

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is たいけつ!!クルール ("Showdown!! K. Rool").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4466` | `1a:7dcf` |
| US v1.1 | `10:4466` | `1a:7dcf` |
| English prototype | `10:4466` | `1a:7ddb` |
| Japanese prototype | `10:4466` | `1a:7dcf` |
| Japanese release | `10:4468` | `1a:7dcf` |

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/40_KRoolDuel.png`.

## See also

- [K. Rool Duel](../casual/K_Rool_Duel.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
