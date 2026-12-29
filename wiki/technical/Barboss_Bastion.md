# Barbos's Bastion (technical)

<!-- categories: Technical, Levels, Cape Codswallop -->

**Barbos's Bastion** is stage `$24` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Barbos's Bastion](../casual/Barboss_Bastion.md).

<!-- infobox -->
| Barbos's Bastion | |
|---|---|
| World | [Cape Codswallop](Cape_Codswallop.md), map point 9 |
| Level ID | `$24` |
| Header | `LevelHeader_BarbosBastion`, `10:41f5` |
| Map | `Map_BarbosBastion`, `16:6423` |
| Size | 9 x 7 blocks (288 x 224 pixels) |
| Tileset | `Coral` |
| Song | `$1B`, `SONG_BOSS` |
| Flags | `$00` |
| Water line | none |
| Start | (3,3) |
| Deadly depth | `$0120` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Boss and enemies

| Object | Count | Where |
|---|--:|---|
| Barbos | 1 | (8,4) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (3,3) Enguarde |

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is みさきのばんにん バーボス ("Guardian of the Cape, Barbos").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:41f5` | `16:6423` |
| US v1.1 | `10:41f5` | `16:6423` |
| English prototype | `10:41f5` | `16:6422` |
| Japanese prototype | `10:41f5` | `16:6423` |
| Japanese release | `10:41f7` | `16:6423` |

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/36_BarbosBastion.png`.

## See also

- [Barbos's Bastion](../casual/Barboss_Bastion.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
