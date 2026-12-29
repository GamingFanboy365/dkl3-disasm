# Surface Tension (technical)

<!-- categories: Technical, Levels, Blackforest Plateau -->

**Surface Tension** is stage `$08` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Surface Tension](../casual/Surface_Tension.md).

<!-- infobox -->
| Surface Tension | |
|---|---|
| World | [Blackforest Plateau](Blackforest_Plateau.md), map point 5 |
| Level ID | `$08` |
| Header | `LevelHeader_SurfaceTension`, `10:4191` |
| Map | `Map_SurfaceTension`, `1a:5edb` |
| Size | 201 x 14 blocks (6432 x 448 pixels) |
| Tileset | `River` |
| Song | `$0C`, `SONG_RIVER` |
| Flags | `$00` |
| Water line | row 9 |
| Start | (10,8) |
| Checkpoint | (108,7) |
| Deadly depth | `$01E0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (32,5) |
| Letter O | (75,4) |
| Letter N | (160,1) |
| Letter G | (191,4) |
| Bear coin | (24,12), (132,12) |
| DK coin | (160,6), on Koin's lid |
| Single bananas | 87 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bounty Bass | 12 | (31,11), (55,11), (63,11), (71,11), (117,11), (27,12), (35,12), (47,12), (59,12), (95,12), (103,12), (123,12) |
| Bristles | 5 | (79,5), (147,5), (143,6), (29,7), (139,7) |
| Buzz (vertical) | 11 | (185,3), (195,3), (5,4), (151,4), (155,4), (190,4), (5,5), (46,6), (119,7), (128,7), (121,8) |
| Koco | 4 | (50,10), (15,11), (84,11), (18,12) |
| Koin | 1 | (160,6) |
| Krimp | 5 | (85,3), (174,3), (178,4), (5,6), (97,7) |
| Krumple | 4 | (38,5), (62,6), (66,6), (57,7) |
| Lurchin | 1 | (41,11) |
| Sneek | 2 | (91,5), (134,8) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 1 | (158,3) |
| Bonus Barrel | 2 | (2,3) bonus stage 1; (74,6) bonus stage 2, hidden |
| DK Barrel | 2 | (13,7), (112,7) |
| Goal Flag | 1 | (200,5) |
| Star Barrel | 1 | (108,7) |
| Steel Keg | 2 | (169,3), (21,8) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `SurfaceTension_Bonus1` | Bash the Baddies (4) | 15 | 23 x 10 | (2,3) | (22,4) |
| `SurfaceTension_Bonus2` | Find the Token | 25 | 28 x 12 | (74,6) hidden | (1,9) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 4 Nik Nak.
- Bonus stage 2 holds: 3 Buzz (vertical), 5 Koco.

## Differences between versions

- **Bonus stage 2, English prototype to v1.0:** bonus coin from (3,9) to (1,9).
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is ひょうめんのドキドキ ("Thrills at the Surface").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4191` | `1a:5edb` |
| US v1.1 | `10:4191` | `1a:5edb` |
| English prototype | `10:4191` | `1a:5ed5` |
| Japanese prototype | `10:4191` | `1a:5edb` |
| Japanese release | `10:4193` | `1a:5edb` |

## Notes

- The hidden Bonus Barrel at (74,6) is one block to the left of and two blocks below the letter O at (75,4), in the same narrow gap. Touching the letter first is easy, which is what Bear's hint refers to.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/08_SurfaceTension.png`.

## See also

- [Surface Tension](../casual/Surface_Tension.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
