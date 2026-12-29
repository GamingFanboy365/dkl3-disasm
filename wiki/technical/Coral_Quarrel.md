# Coral Quarrel (technical)

<!-- categories: Technical, Levels, Primate Plains -->

**Coral Quarrel** is stage `$01` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Coral Quarrel](../casual/Coral_Quarrel.md).

<!-- infobox -->
| Coral Quarrel | |
|---|---|
| World | [Primate Plains](Primate_Plains.md), map point 1 |
| Level ID | `$01` |
| Header | `LevelHeader_CoralQuarrel`, `10:41c3` |
| Map | `Map_CoralQuarrel`, `16:4c02` |
| Size | 68 x 72 blocks (2176 x 2304 pixels) |
| Tileset | `Coral` |
| Song | `$10`, `SONG_CORAL` |
| Flags | `$00` |
| Water line | none |
| Start | (2,69) |
| Checkpoint | (44,61) |
| Deadly depth | `$0920` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (8,57) |
| Letter O | (29,47) |
| Letter N | (35,20) |
| Letter G | (21,25) |
| Bear coin | (43,39), (55,55) |
| DK coin | (33,65) |
| Extra life balloon | (24,47) (hidden), (56,51) (hidden) |
| Single bananas | 193 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bounty Bass | 9 | (53,15), (11,23), (7,34), (22,47), (23,49), (9,58), (65,59), (46,63), (9,66) |
| Koco | 11 | (20,9), (24,12), (25,13), (13,32), (19,41), (63,42), (6,46), (49,47), (34,49), (36,50), (63,63) |
| Lurchin | 26 | (8,5), (37,9), (48,13), (22,14), (36,15), (45,16), (7,17), (40,17), (33,18), (22,19), (49,19), (4,21), (20,25), (16,34), (18,36), (59,38), (45,42), (53,42), (65,48), (10,50), (55,51), (12,52), (65,53), (11,54), (56,62), (36,65) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (61,34) Enguarde |
| Bazza Spawner | 9 | (61,23), (66,26), (61,29), (54,38), (3,41), (23,54), (40,54), (30,55), (46,58) |
| Bonus Barrel | 2 | (11,22) bonus stage 2; (27,60) bonus stage 1 |
| DK Barrel | 6 | (31,12), (5,36), (64,43), (50,51), (49,63), (5,69) |
| Goal Flag | 1 | (2,5) |
| No Animal Sign | 1 | (4,4) |
| Star Barrel | 1 | (44,61) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `CoralQuarrel_Bonus1` | Find the Token | 20 | 33 x 7 | (27,60) | (30,4) |
| `CoralQuarrel_Bonus2` | Collect the Stars (12) | 20 | 22 x 11 | (11,22) | (18,4) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 8 Lurchin.
- Bonus stage 2 holds: 2 Koco, 1 Lurchin.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is サンゴの森 ("Coral Forest").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:41c3` | `16:4c02` |
| US v1.1 | `10:41c3` | `16:4c02` |
| English prototype | `10:41c3` | `16:4c01` |
| Japanese prototype | `10:41c3` | `16:4c02` |
| Japanese release | `10:41c5` | `16:4c02` |

## Notes

- The DK Coin lies in the open. There is no Koin object.
- Both extra life balloons, at (24,47) and (56,51), are invisible (bit 7 of their first argument).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/01_CoralQuarrel.png`.

## See also

- [Coral Quarrel](../casual/Coral_Quarrel.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
