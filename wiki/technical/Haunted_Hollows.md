# Haunted Hollows (technical)

<!-- categories: Technical, Levels, The Lost World -->

**Haunted Hollows** is stage `$19` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Haunted Hollows](../casual/Haunted_Hollows.md).

<!-- infobox -->
| Haunted Hollows | |
|---|---|
| World | [The Lost World](Lost_World.md), map point 3 |
| Level ID | `$19` |
| Header | `LevelHeader_HauntedHollows`, `10:4321` |
| Map | `Map_HauntedHollows`, `1a:4001` |
| Size | 59 x 56 blocks (1888 x 1792 pixels) |
| Tileset | `Cave` |
| Song | `$16`, `SONG_CAVE` |
| Flags | `$48` |
| Water line | row 37 |
| Start | (58,45) |
| Checkpoint | (36,27) |
| Deadly depth | `$0720` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (40,54) |
| Letter O | (50,39) |
| Letter N | (55,16) |
| Letter G | (17,3) |
| Bear coin | (41,6), (46,49), (56,52) |
| DK coin | (32,35), on Koin's lid |
| Banana bunch | (19,47), (37,49) |
| Single bananas | 59 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bounty Bass | 3 | (9,47), (46,51), (51,52) |
| Bristles | 3 | (17,5), (42,30), (45,31) |
| Koco | 11 | (53,38), (12,39), (25,39), (17,40), (22,40), (31,41), (14,47), (18,49), (37,51), (40,53), (53,53) |
| Koin | 1 | (32,35) |
| Krimp | 3 | (10,4), (49,20), (53,20) |
| Krumple | 5 | (32,19), (34,19), (40,20), (19,30), (24,31) |
| Krusha | 1 | (27,20) |
| Kuchuka | 4 | (5,3), (23,3), (26,4), (22,19) |
| Lurchin | 10 | (43,38), (47,38), (38,39), (8,40), (15,40), (19,40), (16,49), (31,50), (22,51), (27,51) |
| Re-Koil | 5 | (42,10), (46,10), (12,20), (16,20), (29,30) |
| Sneek | 4 | (37,9), (43,21), (6,29), (10,29) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 11 | (55,8), (57,10), (55,12), (57,14), (27,16), (7,17), (54,17), (7,22), (7,26), (53,30), (53,35) |
| Blinking Barrel Cannon | 1 | (36,7) |
| Bonus Barrel | 2 | (27,14) bonus stage 2; (31,48) bonus stage 1 |
| DK Barrel | 4 | (22,16), (29,28), (34,41), (51,49) |
| Goal Flag | 1 | (2,4) |
| Star Barrel | 1 | (36,27) |
| Steel Keg | 1 | (31,36) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `HauntedHollows_Bonus1` | Collect the Stars (12) | 20 | 29 x 9 | (31,48) | (28,6) |
| `HauntedHollows_Bonus2` | Bash the Baddies (9) | 40 | 45 x 11 | (27,14) | (44,6) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 4 Kuchuka.
- Bonus stage 2 holds: 1 Animal Barrel, 9 Buzz (vertical), 1 No Animal Sign.

## Differences between versions

- **English prototype to v1.0:** Lurchin at (35,39) removed; Koin and steel keg moved one block left; 34 blocks.
- **Bonus stage 2, English prototype to v1.0:** 10 to 11 rows; the deadly line below moved from `$0160` to `$0180`.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is あんこくのしょうにゅうどう ("Pitch-Dark Dripstone Cave").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4321` | `1a:4001` |
| US v1.1 | `10:4321` | `1a:4001` |
| English prototype | `10:4321` | `1a:4001` |
| Japanese prototype | `10:4321` | `1a:4001` |
| Japanese release | `10:4323` | `1a:4001` |

## Notes

- When the level is entered from the start, the screen flashes twice like lightning (`wScreenFlashes` = 2), as in [Ugly Ducting](Ugly_Ducting.md). This is not done after the Star Barrel.
- The only [Blinking Barrel Cannon](Blinking_Barrel_Cannon.md), at (36,7), has a fixed direction (`$0E`, up and to the left).
- Bit 3 of the flags makes the Kongs face left at the start.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/25_HauntedHollows.png`.

## See also

- [Haunted Hollows](../casual/Haunted_Hollows.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
