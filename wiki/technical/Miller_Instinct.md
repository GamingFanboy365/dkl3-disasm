# Miller Instinct (technical)

<!-- categories: Technical, Levels, Primate Plains -->

**Miller Instinct** is stage `$05` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Miller Instinct](../casual/Miller_Instinct.md).

<!-- infobox -->
| Miller Instinct | |
|---|---|
| World | [Primate Plains](Primate_Plains.md), map point 8 |
| Level ID | `$05` |
| Header | `LevelHeader_MillerInstinct`, `10:4097` |
| Map | `Map_MillerInstinct`, `16:6e93` |
| Size | 30 x 111 blocks (960 x 3552 pixels) |
| Tileset | `Mill` |
| Song | `$11`, `SONG_MILL` |
| Flags | `$00` |
| Water line | none |
| Start | (2,109) |
| Checkpoint | (16,67) |
| Deadly depth | `$0DE0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (18,107) |
| Letter O | (11,81) |
| Letter N | (24,36) |
| Letter G | (15,6) |
| Bear coin | (10,30) |
| DK coin | (9,95), on Koin's lid |
| Single bananas | 83 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 8 | (11,7), (18,8), (20,8), (7,21), (12,43), (14,43), (8,51), (10,59) |
| Buzz | 25 | (12,24), (17,24), (25,24), (16,27), (7,30), (15,30), (20,30), (25,30), (16,33), (10,36), (22,36), (7,44), (7,47), (14,50), (15,52), (14,54), (5,58), (5,61), (5,64), (26,71), (27,74), (26,77), (4,85), (4,88), (10,91) |
| Buzz (vertical) | 2 | (6,25), (6,34) |
| Koin | 1 | (9,95) |
| Re-Koil | 5 | (21,81), (25,81), (16,83), (9,85), (21,102) |
| Sneek | 6 | (22,16), (18,17), (13,18), (20,70), (15,108), (24,109) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 2 | (6,66) Squawks; (5,91) Squawks |
| Barrel Cannon | 1 | (15,96) |
| Bonus Barrel | 2 | (24,19) bonus stage 2; (16,94) bonus stage 1, hidden |
| DK Barrel | 3 | (23,31), (12,67), (10,107) |
| Goal Flag | 1 | (4,6) |
| Invisible No Animal Sign | 1 | (22,19) |
| Mill Platform | 3 | (24,10), (25,13), (26,106) |
| No Animal Sign | 3 | (12,21), (22,21), (23,102) |
| Star Barrel | 1 | (16,67) |
| Steel Keg | 1 | (3,93) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `MillerInstinct_Bonus1` | Collect the Stars (36) | 30 | 27 x 11 | (16,94) hidden | (24,9) |
| `MillerInstinct_Bonus2` | Find the Token | 20 | 15 x 12 | (24,19) | (12,1) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Buzz (vertical), 2 No Animal Sign.
- Bonus stage 2 holds: 6 Barrel Cannon.

## Differences between versions

- **English prototype to v1.0:** three Bristles at (10,59), (12,43) and (14,43) move differently; 10 blocks.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is スコークスのすいしゃごや ("Squawks's Water Mill").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4097` | `16:6e93` |
| US v1.1 | `10:4097` | `16:6e93` |
| English prototype | `10:4097` | `16:6e89` |
| Japanese prototype | `10:4097` | `16:6e93` |
| Japanese release | `10:4099` | `16:6e93` |

## Notes

- The six Barrel Cannons in bonus stage 2 use firing mode 4: left and right turn the cannon, and A fires it. No other stage uses this mode.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/05_MillerInstinct.png`.

## See also

- [Miller Instinct](../casual/Miller_Instinct.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
