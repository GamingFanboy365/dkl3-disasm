# Deep Reef Grief (technical)

<!-- categories: Technical, Levels, Great Ape Lakes -->

**Deep Reef Grief** is stage `$02` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Deep Reef Grief](../casual/Deep_Reef_Grief.md).

<!-- infobox -->
| Deep Reef Grief | |
|---|---|
| World | [Great Ape Lakes](Great_Ape_Lakes.md), map point 3 |
| Level ID | `$02` |
| Header | `LevelHeader_DeepReefGrief`, `10:41dc` |
| Map | `Map_DeepReefGrief`, `16:579c` |
| Size | 69 x 74 blocks (2208 x 2368 pixels) |
| Tileset | `Coral` |
| Song | `$10`, `SONG_CORAL` |
| Flags | `$00` |
| Water line | none |
| Start | (2,7) |
| Checkpoint | (54,11) |
| Deadly depth | `$0960` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (7,20) |
| Letter O | (23,4) |
| Letter N | (55,32) |
| Letter G | (52,68) |
| Bear coin | (59,3) |
| DK coin | (36,9) |
| Single bananas | 153 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bounty Bass | 9 | (57,5), (29,11), (41,16), (40,19), (29,32), (31,33), (53,54), (50,56), (45,62) |
| Koco | 8 | (22,2), (37,25), (7,29), (60,29), (21,31), (59,31), (14,32), (37,32) |
| Lurchin | 40 | (35,2), (25,3), (29,3), (52,3), (36,4), (50,5), (14,7), (47,7), (49,8), (15,10), (33,11), (23,12), (62,12), (64,13), (59,15), (57,17), (64,17), (18,18), (14,19), (31,19), (62,19), (32,20), (55,21), (60,21), (29,23), (44,24), (52,24), (16,26), (59,27), (33,28), (63,30), (47,32), (46,33), (55,38), (50,41), (54,50), (60,58), (65,59), (66,62), (64,70) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (48,15) Enguarde |
| Bazza Spawner | 15 | (19,8), (7,17), (4,25), (19,28), (57,35), (63,42), (48,43), (67,49), (56,59), (57,64), (43,65), (43,67), (57,67), (43,68), (48,68) |
| Bonus Barrel | 2 | (35,4) bonus stage 1; (63,51) bonus stage 2 |
| DK Barrel | 6 | (6,6), (37,11), (49,14), (62,28), (46,29), (54,62) |
| Goal Flag | 1 | (66,72) |
| Invisible No Animal Sign | 2 | (53,38), (53,40) |
| No Animal Sign | 1 | (53,39) |
| Star Barrel | 1 | (54,11) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `DeepReefGrief_Bonus1` | Collect the Stars (32) | 30 | 19 x 14 | (35,4) | (12,11) |
| `DeepReefGrief_Bonus2` | Find the Token | 40 | 19 x 17 | (63,51) | (3,15) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: no objects besides the coin.
- Bonus stage 2 holds: 3 Bounty Bass, 2 Koco, 6 Lurchin, 1 No Animal Sign.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is 湖のめいろ ("Lake Maze").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:41dc` | `16:579c` |
| US v1.1 | `10:41dc` | `16:579c` |
| English prototype | `10:41dc` | `16:579b` |
| Japanese prototype | `10:41dc` | `16:579c` |
| Japanese release | `10:41de` | `16:579c` |

## Notes

- There is no Koin and no Steel Keg. The DK Coin is placed directly at (36,9).
- The passage at (53,39) is closed to Enguarde by a No Animal Sign with invisible signs above and below it, so the whole height of the opening is covered.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/02_DeepReefGrief.png`.

## See also

- [Deep Reef Grief](../casual/Deep_Reef_Grief.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
