# Red Wharf (technical)

<!-- categories: Technical, Levels, Cape Codswallop -->

**Red Wharf** is stage `$0C` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Red Wharf](../casual/Red_Wharf.md).

<!-- infobox -->
| Red Wharf | |
|---|---|
| World | [Cape Codswallop](Cape_Codswallop.md), map point 1 |
| Level ID | `$0C` |
| Header | `LevelHeader_RedWharf`, `10:4114` |
| Map | `Map_RedWharf`, `17:4001` |
| Size | 151 x 12 blocks (4832 x 384 pixels) |
| Tileset | `Stilt` |
| Song | `$0B`, `SONG_STILT` |
| Flags | `$00` |
| Water line | row 8 |
| Start | (2,7) |
| Checkpoint | (83,4) |
| Deadly depth | `$01C0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (38,3) |
| Letter O | (71,9) |
| Letter N | (104,1) |
| Letter G | (134,7) |
| Bear coin | (139,1), (1,3) |
| DK coin | (149,2), on Koin's lid |
| Extra life balloon | (2,3), (145,9) |
| Banana bunch | (12,5) |
| Single bananas | 44 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Kobble | 9 | (118,3), (48,4), (108,4), (98,5), (13,6), (40,6), (57,6), (126,6), (139,7) |
| Koin | 1 | (149,2) |
| Sneek | 6 | (30,5), (32,5), (81,6), (20,7), (66,7), (89,7) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel | 1 | (111,2) |
| Barrel Cannon | 5 | (136,1) hidden, (142,1) hidden, (7,3), (101,3), (136,4) |
| Bonus Barrel | 3 | (130,2) bonus stage 2; (65,3) warp room, hidden; (60,9) bonus stage 1 |
| DK Barrel | 2 | (7,6), (91,6) |
| Goal Flag | 1 | (149,6) |
| Star Barrel | 1 | (83,4) |
| Steel Keg | 1 | (147,3) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `RedWharf_Bonus1` | Find the Token | 15 | 25 x 8 | (60,9) | (24,2) |
| `RedWharf_Bonus2` | Collect the Stars (15) | 15 | 15 x 12 | (130,2) | (14,3) |
| `RedWharf_Warp` | Warp room | none | 14 x 6 | (65,3) hidden | none |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Koco, 1 Sneek.
- Bonus stage 2 holds: 1 Barrel Cannon.
- The warp room holds: 1 Exit Trigger, 1 Extra Life Balloon.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is 赤いふなつきば ("Red Dock").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4114` | `17:4001` |
| US v1.1 | `10:4114` | `17:4001` |
| English prototype | `10:4114` | `17:4001` |
| Japanese prototype | `10:4114` | `17:4001` |
| Japanese release | `10:4116` | `17:4001` |

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/12_RedWharf.png`.

## See also

- [Red Wharf](../casual/Red_Wharf.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
