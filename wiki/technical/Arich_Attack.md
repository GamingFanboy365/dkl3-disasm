# Arich Attack (technical)

<!-- categories: Technical, Levels, Blackforest Plateau -->

**Arich Attack** is stage `$26` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Arich Attack](../casual/Arich_Attack.md).

<!-- infobox -->
| Arich Attack | |
|---|---|
| World | [Blackforest Plateau](Blackforest_Plateau.md), map point 9 |
| Level ID | `$26` |
| Header | `LevelHeader_ArichAttack`, `10:4259` |
| Map | `Map_ArichAttack`, `17:6939` |
| Size | 8 x 7 blocks (256 x 224 pixels) |
| Tileset | `Tree` |
| Song | `$1B`, `SONG_BOSS` |
| Flags | `$00` |
| Water line | none |
| Start | (3,6) |
| Deadly depth | `$0120` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Boss and enemies

| Object | Count | Where |
|---|--:|---|
| Arich | 1 | (4,6) |

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is どくグモ アリック ("Poison Spider, Arich").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4259` | `17:6939` |
| US v1.1 | `10:4259` | `17:6952` |
| English prototype | `10:4259` | `17:6936` |
| Japanese prototype | `10:4259` | `17:6952` |
| Japanese release | `10:425b` | `17:6952` |

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/38_ArichAttack.png`.

## See also

- [Arich Attack](../casual/Arich_Attack.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
