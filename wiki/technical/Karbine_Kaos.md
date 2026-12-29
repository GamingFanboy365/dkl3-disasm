# Karbine Kaos (technical)

<!-- categories: Technical, Levels, Great Ape Lakes -->

**Karbine Kaos** is stage `$1E` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Karbine Kaos](../casual/Karbine_Kaos.md).

<!-- infobox -->
| Karbine Kaos | |
|---|---|
| World | [Great Ape Lakes](Great_Ape_Lakes.md), map point 6 |
| Level ID | `$1E` |
| Header | `LevelHeader_KarbineKaos`, `10:43b7` |
| Map | `Map_KarbineKaos`, `1a:65f7` |
| Size | 70 x 42 blocks (2240 x 1344 pixels) |
| Tileset | `Machine` |
| Song | `$0D`, `SONG_MACHINE` |
| Flags | `$00` |
| Water line | none |
| Start | (2,6) |
| Checkpoint | (39,21) |
| Deadly depth | `$0540` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (27,4) |
| Letter O | (63,17) |
| Letter N | (37,38) |
| Letter G | (58,37) |
| Bear coin | (11,3), (45,5), (65,11) |
| DK coin | (7,37), on Koin's lid |
| Extra life balloon | (33,7) |
| Single bananas | 76 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bazuka | 3 | (63,5), (44,20), (8,29) |
| Bristles | 2 | (53,40), (57,40) |
| Buzz | 1 | (63,10) |
| Buzz (vertical) | 1 | (24,18) |
| Karbine | 7 | (24,3), (31,3), (39,3), (30,32), (35,32), (41,32), (45,32) |
| Kobble | 6 | (14,9), (18,9), (49,13), (53,13), (59,13), (34,40) |
| Koin | 1 | (7,37) |
| Krumple | 1 | (65,38) |
| Re-Koil | 4 | (18,20), (33,26), (21,38), (26,38) |
| Sneek | 4 | (7,6), (52,23), (57,23), (28,24) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (36,5) Squitter |
| Barrel Cannon | 9 | (20,7), (63,15) hidden, (63,19) hidden, (15,31) hidden, (15,35) hidden, (47,35) hidden, (48,35) hidden, (4,36), (38,38) |
| Bonus Barrel | 2 | (66,3) bonus stage 1; (28,32) bonus stage 2 |
| DK Barrel | 2 | (4,4), (38,24) |
| Goal Flag | 1 | (68,37) |
| Invisible No Animal Sign | 1 | (61,20) |
| Mill Platform | 2 | (15,22), (14,24) |
| No Animal Sign | 1 | (61,23) |
| Star Barrel | 1 | (39,21) |
| Steel Keg | 1 | (3,30) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `KarbineKaos_Bonus1` | Find the Token | 30 | 25 x 9 | (66,3) | (24,4) |
| `KarbineKaos_Bonus2` | Collect the Stars (9) | 20 | 21 x 8 | (28,32) | (20,4) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 3 Buzz (vertical).
- Bonus stage 2 holds: 6 Barrel Cannon.

## Differences between versions

- **English prototype to v1.0:** one row taller (41 to 42); a third bear coin added at (11,3); Karbine, ReKoil, balloon and Squitter barrel moved; a "no animal" sign with no picture added at (61,20); three bananas removed.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is ファイアーボール カービン ("Fireball Karbine").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:43b7` | `1a:65f7` |
| US v1.1 | `10:43b7` | `1a:65f7` |
| English prototype | `10:43b7` | `1a:65f1` |
| Japanese prototype | `10:43b7` | `1a:65f7` |
| Japanese release | `10:43b9` | `1a:65f7` |

## Notes

- The cannons at (63,15), (63,19), (15,31), (15,35), (47,35) and (48,35) are hidden and fire down. They speed the Kongs through the three shafts. The pair in the right-hand shaft was tested in an emulator: it drops the Kongs to the floor at row 23.
- The Barrel Cannons in bonus stage 2 are aimed by the player.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/30_KarbineKaos.png`.

## See also

- [Karbine Kaos](../casual/Karbine_Kaos.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
