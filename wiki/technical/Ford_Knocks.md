# Ford Knocks (technical)

<!-- categories: Technical, Levels, Cape Codswallop -->

**Ford Knocks** is stage `$0D` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Ford Knocks](../casual/Ford_Knocks.md).

<!-- infobox -->
| Ford Knocks | |
|---|---|
| World | [Cape Codswallop](Cape_Codswallop.md), map point 4 |
| Level ID | `$0D` |
| Header | `LevelHeader_FordKnocks`, `10:412d` |
| Map | `Map_FordKnocks`, `17:43e0` |
| Size | 191 x 12 blocks (6112 x 384 pixels) |
| Tileset | `Stilt` |
| Song | `$0B`, `SONG_STILT` |
| Flags | `$00` |
| Water line | row 8 |
| Start | (3,5) |
| Checkpoint | (102,4) |
| Deadly depth | `$01C0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (9,9) |
| Letter O | (97,2) |
| Letter N | (124,2) |
| Letter G | (155,4) |
| Bear coin | (190,4), (164,5), (89,6) |
| DK coin | (184,6), on Koin's lid |
| Extra life balloon | (115,5), (46,6) |
| Banana bunch | (1,2), (65,3), (190,3), (73,4) |
| Single bananas | 73 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Buzz (vertical) | 5 | (92,4), (76,5), (86,5), (152,5), (155,6) |
| Kobble | 3 | (119,2), (47,4), (105,6) |
| Koco | 4 | (92,9), (21,10), (67,10), (80,10) |
| Koin | 1 | (184,6) |
| Lurchin | 9 | (28,9), (39,9), (51,9), (61,9), (72,9), (76,9), (159,9), (169,9), (83,10) |
| Nik Nak | 2 | (29,5), (21,6) |
| Sneek | 10 | (112,2), (36,4), (124,4), (33,5), (60,5), (135,5), (139,5), (55,6), (57,6), (177,6) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (6,9) Enguarde |
| Barrel Cannon | 13 | (53,1), (97,7), (128,7) hidden, (132,7) hidden, (136,7) hidden, (140,7) hidden, (143,7) hidden, (145,7), (116,10) hidden, (119,10) hidden, (124,10) hidden, (126,10) hidden, (128,10) hidden |
| Bonus Barrel | 3 | (55,0) bonus stage 1; (32,6) warp room, hidden; (115,9) bonus stage 2 |
| DK Barrel | 3 | (109,3), (7,4), (68,4) |
| Goal Flag | 1 | (188,5) |
| Invisible No Animal Sign | 1 | (85,8) |
| No Animal Sign | 1 | (85,10) |
| Star Barrel | 1 | (102,4) |
| Steel Keg | 2 | (180,5), (48,7) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `FordKnocks_Bonus1` | Bash the Baddies (2) | 15 | 25 x 10 | (55,0) | (24,3) |
| `FordKnocks_Bonus2` | Bash the Baddies (4) | 15 | 20 x 6 | (115,9) | (19,3) |
| `FordKnocks_Warp` | Warp room | none | 11 x 9 | (32,6) hidden | none |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 2 Barrel, 2 Booty Bird.
- Bonus stage 2 holds: 4 Sneek.
- The warp room holds: 1 Exit Trigger.

## Differences between versions

- **English prototype to v1.0:** the extra life balloon at (131,7) removed, the one at (115,6) moved up one block; two bananas removed; two Sneeks and a Lurchin moved.
- **Bonus stage 2, English prototype to v1.0:** rebuilt: 24 by 7 to 20 by 6 blocks, five Sneeks to four, and the number to defeat from 5 to 4.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is フォードノックス ("Ford Knocks").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:412d` | `17:43e0` |
| US v1.1 | `10:412d` | `17:43e0` |
| English prototype | `10:412d` | `17:43e0` |
| Japanese prototype | `10:412d` | `17:43e0` |
| Japanese release | `10:412f` | `17:43e0` |

## Notes

- A chain of invisible Barrel Cannons starts underwater at (116,10), next to the entrance of bonus stage 2. It ends at the visible cannon (145,7), which fires toward the long rope.
- The No Animal Sign at (85,8) is a second, invisible one above the visible sign at (85,10).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/13_FordKnocks.png`.

## See also

- [Ford Knocks](../casual/Ford_Knocks.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
