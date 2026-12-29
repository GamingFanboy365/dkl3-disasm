# Rocketeer Rally (technical)

<!-- categories: Technical, Levels, Blackforest Plateau -->

**Rocketeer Rally** is stage `$15` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Rocketeer Rally](../casual/Rocketeer_Rally.md).

<!-- infobox -->
| Rocketeer Rally | |
|---|---|
| World | [Blackforest Plateau](Blackforest_Plateau.md), map point 1 |
| Level ID | `$15` |
| Header | `LevelHeader_RocketeerRally`, `10:42bd` |
| Map | `Map_RocketeerRally`, `18:4001` |
| Size | 26 x 111 blocks (832 x 3552 pixels) |
| Tileset | `Falls` |
| Song | `$15`, `SONG_SNOW_AND_FALLS` |
| Flags | `$08` |
| Water line | none |
| Start | (23,109) |
| Checkpoint | (14,46) |
| Deadly depth | `$0E00` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (14,92) |
| Letter O | (18,58) |
| Letter N | (7,25) |
| Letter G | (8,17) |
| Bear coin | (1,42), (1,82) |
| DK coin | (3,2), on Koin's lid |
| Extra life balloon | (24,98) |
| Single bananas | 126 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 3 | (8,13), (14,13), (2,43) |
| Buzz (vertical) | 8 | (7,24), (8,52), (22,52), (18,64), (19,65), (11,79), (11,84), (4,101) |
| Kobble | 13 | (21,3), (7,19), (21,19), (15,20), (8,28), (21,54), (23,54), (12,64), (15,64), (15,84), (6,98), (8,98), (23,99) |
| Koin | 1 | (3,2) |
| Krumple | 1 | (10,5) |
| Nik Nak | 2 | (21,86), (17,92) |
| Sneek | 7 | (2,38), (11,43), (16,43), (4,69), (8,69), (9,90), (11,105) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 2 | (3,72), (25,90) |
| Bonus Barrel | 2 | (4,6) bonus stage 2; (23,91) bonus stage 1 |
| Booster Barrel | 24 | (16,8), (18,12), (4,15), (23,19), (18,23), (11,27), (23,27), (21,30), (2,35), (21,38), (19,41), (7,42), (22,46), (11,53), (15,58), (22,62), (6,68), (8,77), (14,77), (18,83), (6,87), (11,97), (2,102), (18,108) |
| DK Barrel | 3 | (18,45), (5,73), (21,108) |
| Goal Flag | 1 | (23,3) |
| Star Barrel | 1 | (14,46) |
| Steel Keg | 1 | (12,5) |
| Steerable Barrel | 1 | (16,47) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `RocketeerRally_Bonus1` | Collect the Stars (8) | 40 | 14 x 23 | (23,91) | (11,2) |
| `RocketeerRally_Bonus2` | Collect the Stars (6) | 25 | 12 x 26 | (4,6) | (3,2) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 8 Steerable Barrel.
- Bonus stage 2 holds: 6 Booster Barrel.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is タルでたきのぼり ("Up the Waterfall by Barrel").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:42bd` | `18:4001` |
| US v1.1 | `10:42bd` | `18:4001` |
| English prototype | `10:42bd` | `18:4001` |
| Japanese prototype | `10:42bd` | `18:4001` |
| Japanese release | `10:42bf` | `18:4001` |

## Notes

- Bit 3 of the header flags is set, so the Kongs start facing left.
- The argument of a Booster Barrel is its fuel in frames, and it differs from barrel to barrel. The longest burn is 110 frames, at (14,77) and at (4,15), which reaches the Bonus Barrel at (4,6). The shortest is 40 frames.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/21_RocketeerRally.png`.

## See also

- [Rocketeer Rally](../casual/Rocketeer_Rally.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
