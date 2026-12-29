# Footloose Falls (technical)

<!-- categories: Technical, Levels, Great Ape Lakes -->

**Footloose Falls** is stage `$16` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Footloose Falls](../casual/Footloose_Falls.md).

<!-- infobox -->
| Footloose Falls | |
|---|---|
| World | [Great Ape Lakes](Great_Ape_Lakes.md), map point 2 |
| Level ID | `$16` |
| Header | `LevelHeader_FootlooseFalls`, `10:42d6` |
| Map | `Map_FootlooseFalls`, `18:625e` |
| Size | 50 x 83 blocks (1600 x 2656 pixels) |
| Tileset | `Falls` |
| Song | `$15`, `SONG_SNOW_AND_FALLS` |
| Flags | `$00` |
| Water line | none |
| Start | (2,81) |
| Checkpoint | (28,43) |
| Deadly depth | `$0A80` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (48,75) |
| Letter O | (34,59) |
| Letter N | (30,35), carried by a Booty Bird |
| Letter G | (35,14) |
| Bear coin | (3,38) |
| DK coin | (47,2), on Koin's lid |
| Single bananas | 98 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Booty Bird | 1 | (30,35) |
| Bristles | 5 | (20,8), (24,8), (16,23), (21,23), (19,68) |
| Buzz (vertical) | 12 | (21,12), (8,67), (6,69), (7,72), (15,72), (18,72), (24,77), (34,77), (22,78), (28,78), (31,78), (17,79) |
| Kobble | 6 | (30,23), (41,30), (44,30), (12,43), (40,79), (44,79) |
| Koin | 1 | (47,2) |
| Kopter | 2 | (12,32), (16,32) |
| Krumple | 2 | (7,21), (39,23) |
| Krusha | 6 | (8,6), (13,6), (27,15), (14,16), (33,49), (47,53) |
| Re-Koil | 2 | (47,46), (40,61) |
| Sneek | 5 | (32,53), (36,53), (24,74), (28,74), (32,74) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (12,80) Ellie |
| Barrel Cannon | 2 | (47,22), (49,24) |
| Bonus Barrel | 2 | (42,6) bonus stage 2; (6,52) bonus stage 1 |
| Booster Barrel | 4 | (26,34), (42,59), (34,64), (48,78) |
| Crumbling Platform | 30 | (19,5), (23,5), (29,9), (31,10), (33,11), (33,13), (20,15), (8,17), (6,18), (4,19), (45,26), (43,28), (8,36), (6,38), (8,40), (6,42), (8,43), (31,44), (38,45), (40,45), (41,47), (9,52), (12,52), (15,52), (18,52), (21,52), (32,65), (30,66), (5,80), (8,80) |
| DK Barrel | 2 | (25,43), (7,79) |
| Goal Flag | 1 | (2,6) |
| No Animal Sign | 1 | (25,67) |
| Star Barrel | 1 | (28,43) |
| Steel Keg | 1 | (32,3) |
| Steerable Barrel | 3 | (28,4), (28,24), (37,49) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `FootlooseFalls_Bonus1` | Collect the Stars (18) | 35 | 18 x 19 | (6,52) | (3,2) |
| `FootlooseFalls_Bonus2` | Find the Token | 20 | 10 x 20 | (42,6) | (1,3) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Barrel Cannon, 1 Booster Barrel, 3 Crumbling Platform, 1 Steerable Barrel.
- Bonus stage 2 holds: 2 Booster Barrel, 2 Crumbling Platform.

## Differences between versions

- **English prototype to v1.0:** barrel cannon at (49,22) removed, the one at (49,24) aimed differently.
- **Bonus stage 1, English prototype to v1.0:** one of four crumbling platforms removed; a booster barrel replaced by a barrel cannon.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is 足元に気をつけろ ("Watch Your Step").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:42d6` | `18:625e` |
| US v1.1 | `10:42d6` | `18:625e` |
| English prototype | `10:42d6` | `18:628b` |
| Japanese prototype | `10:42d6` | `18:625e` |
| Japanese release | `10:42d8` | `18:625e` |

## Notes

- The letter N is not placed as an item. The Booty Bird at (30,35) carries it.
- The Barrel Cannon at (49,24) fires into the one at (47,22), which fires left to the ledge at column 42. Tested in an emulator.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/22_FootlooseFalls.png`.

## See also

- [Footloose Falls](../casual/Footloose_Falls.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
