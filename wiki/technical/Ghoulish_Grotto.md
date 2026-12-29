# Ghoulish Grotto (technical)

<!-- categories: Technical, Levels, The Lost World -->

**Ghoulish Grotto** is stage `$1A` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Ghoulish Grotto](../casual/Ghoulish_Grotto.md).

<!-- infobox -->
| Ghoulish Grotto | |
|---|---|
| World | [The Lost World](Lost_World.md), map point 8 |
| Level ID | `$1A` |
| Header | `LevelHeader_GhoulishGrotto`, `10:433a` |
| Map | `Map_GhoulishGrotto`, `1a:45aa` |
| Size | 69 x 70 blocks (2208 x 2240 pixels) |
| Tileset | `Cave` |
| Song | `$16`, `SONG_CAVE` |
| Flags | `$00` |
| Water line | none |
| Start | (2,8) |
| Checkpoint | (26,43) |
| Deadly depth | `$08E0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (35,6) |
| Letter O | (11,23) |
| Letter N | (63,45) |
| Letter G | (42,65) |
| Bear coin | (12,29) |
| DK coin | (55,9), on Koin's lid |
| Extra life balloon | (42,14), (25,22), (52,49) |
| Banana bunch | (36,43) |
| Single bananas | 88 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 12 | (19,5), (51,7), (13,9), (56,31), (41,32), (45,32), (49,32), (33,46), (22,58), (17,59), (8,60), (12,60) |
| Buzz | 4 | (25,23), (23,38), (24,39), (24,41) |
| Buzz (vertical) | 14 | (24,22), (2,26), (4,26), (3,27), (13,29), (13,31), (6,33), (30,33), (5,34), (7,34), (29,34), (16,66), (22,66), (25,66) |
| Kobble | 3 | (27,5), (40,67), (44,67) |
| Koin | 1 | (55,9) |
| Kopter | 2 | (36,3), (39,3) |
| Krumple | 6 | (43,47), (39,56), (43,56), (31,60), (10,67), (51,68) |
| Kuchuka | 6 | (52,44), (48,45), (59,51), (55,52), (65,64), (57,66) |
| Re-Koil | 3 | (57,22), (9,40), (14,41) |
| Sneek | 2 | (63,22), (58,44) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (21,31) Squawks |
| Barrel Cannon | 15 | (42,6), (12,7), (56,7), (42,10), (42,13), (45,13), (48,13), (51,13), (51,16), (66,20), (66,23), (66,27), (63,43), (63,47), (30,55) |
| Blinking Barrel Cannon | 5 | (52,52), (36,54), (16,67), (22,67), (25,67) |
| Bonus Barrel | 2 | (29,35) bonus stage 1; (33,51) bonus stage 2 |
| DK Barrel | 3 | (5,6), (4,39), (34,44) |
| Goal Flag | 1 | (67,65) |
| Invisible No Animal Sign | 1 | (26,31) |
| No Animal Sign | 2 | (26,34), (39,47) |
| Star Barrel | 1 | (26,43) |
| Steel Keg | 1 | (45,8) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `GhoulishGrotto_Bonus1` | Collect the Stars (20) | 20 | 15 x 25 | (29,35) | (14,2) |
| `GhoulishGrotto_Bonus2` | Bash the Baddies (5) | 30 | 34 x 11 | (33,51) | (33,6) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 11 Barrel Cannon, 1 DK Barrel, 1 Extra Life Balloon.
- Bonus stage 2 holds: 5 Re-Koil.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is ぶきみなどうくつ ("Eerie Cave").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:433a` | `1a:45aa` |
| US v1.1 | `10:433a` | `1a:45aa` |
| English prototype | `10:433a` | `1a:45ab` |
| Japanese prototype | `10:433a` | `1a:45aa` |
| Japanese release | `10:433c` | `1a:45aa` |

## Notes

- Two of the five [Blinking Barrel Cannons](Blinking_Barrel_Cannon.md), at (52,52) and (36,54), have `$FF` as their first argument and pick a new direction at random every 128 frames. The three in row 67 always fire the same way.
- One [No Animal Sign](No_Animal_Sign.md), at (26,31), is invisible. It stands three blocks above the visible one at (26,34).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/26_GhoulishGrotto.png`.

## See also

- [Ghoulish Grotto](../casual/Ghoulish_Grotto.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
