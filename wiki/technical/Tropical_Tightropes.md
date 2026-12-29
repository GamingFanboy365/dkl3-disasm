# Tropical Tightropes (technical)

<!-- categories: Technical, Levels, Tin Can Valley -->

**Tropical Tightropes** is stage `$1C` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Tropical Tightropes](../casual/Tropical_Tightropes.md).

<!-- infobox -->
| Tropical Tightropes | |
|---|---|
| World | [Tin Can Valley](Tin_Can_Valley.md), map point 1 |
| Level ID | `$1C` |
| Header | `LevelHeader_TropicalTightropes`, `10:4385` |
| Map | `Map_TropicalTightropes`, `17:6e04` |
| Size | 235 x 11 blocks (7520 x 352 pixels) |
| Tileset | `Jungle` |
| Song | `$13`, `SONG_JUNGLE` |
| Flags | `$00` |
| Water line | none |
| Start | (5,4) |
| Checkpoint | (94,6) |
| Deadly depth | `$0180` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (65,6) |
| Letter O | (87,2) |
| Letter N | (164,3) |
| Letter G | (218,1) |
| Bear coin | (162,3), (225,6), (114,7) |
| DK coin | (2,3), on Koin's lid |
| Extra life balloon | (33,10) |
| Banana bunch | (156,2) |
| Single bananas | 32 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bazuka | 2 | (136,6), (228,6) |
| Bristles | 1 | (42,5) |
| Buzz (vertical) | 29 | (68,1), (70,1), (73,1), (118,1), (121,1), (135,1), (143,1), (146,1), (78,2), (82,2), (111,2), (154,2), (174,2), (180,2), (188,2), (194,2), (198,2), (60,3), (63,3), (85,3), (121,3), (139,3), (149,3), (36,4), (108,4), (113,4), (177,4), (183,4), (191,4) |
| Koin | 1 | (2,3) |
| Krimp | 3 | (57,7), (60,7), (131,7) |
| Re-Koil | 6 | (20,5), (25,5), (48,6), (153,7), (159,7), (166,7) |
| Sneek | 4 | (10,4), (15,4), (125,7), (104,8) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 24 | (31,1), (35,1), (213,1) hidden, (219,1) hidden, (225,1) hidden, (231,1) hidden, (90,2), (203,3), (28,4), (53,5), (134,5), (223,5), (31,6) hidden, (35,6) hidden, (106,6), (169,6), (31,10) hidden, (35,10) hidden, (212,10) hidden, (215,10) hidden, (219,10) hidden, (223,10) hidden, (227,10) hidden, (230,10) |
| Bonus Barrel | 2 | (233,5) bonus stage 2; (75,10) bonus stage 1 |
| DK Barrel | 2 | (13,3), (99,5) |
| Goal Flag | 1 | (209,7) |
| Star Barrel | 1 | (94,6) |
| Steel Keg | 1 | (8,4) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `TropicalTightropes_Bonus1` | Collect the Stars (9) | 35 | 28 x 9 | (75,10) | (2,5) |
| `TropicalTightropes_Bonus2` | Find the Token | 15 | 37 x 7 | (233,5) | (36,4) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Barrel Cannon, 3 Buzz (vertical).
- Bonus stage 2 holds: 10 Buzz (vertical).

## Differences between versions

- **English prototype to v1.0:** letter N added at (164,3) in place of a banana bunch, letter G added at (218,1); one of four bear coins removed (224,6); goal flag, bonus barrel, Bazuka, ReKoil and several cannons near the end moved; 20 blocks.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is とこなつのタイトロープ ("Tightrope of Endless Summer").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4385` | `17:6e04` |
| US v1.1 | `10:4385` | `17:6e1d` |
| English prototype | `10:4385` | `17:6e01` |
| Japanese prototype | `10:4385` | `17:6e1d` |
| Japanese release | `10:4387` | `17:6e1d` |

## Notes

- The [ropes](Rope.md) move. `UpdateRopeSpeed` (`05:4b78`) looks up a speed for the player's column in `RopeSpeedData` (`05:4be6`) and stores it in `wRopeSpeed`. The speed is `$0F` up to column 10, `$19` up to column 80 and `$28` after that; positive values carry the player to the right. The first bonus stage uses `$E2`, which carries to the left.
- 13 of the 24 [Barrel Cannons](Barrel_Cannon.md) are invisible until they are used (bit 7 of the first argument): the four in the first pit at columns 31 and 35, and the row past the goal between columns 212 and 231.
- Letter G and four of these cannons lie past the goal in the top rows, on the way back from the second bonus stage, which returns the player at (231,1).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/28_TropicalTightropes.png`.

## See also

- [Tropical Tightropes](../casual/Tropical_Tightropes.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
