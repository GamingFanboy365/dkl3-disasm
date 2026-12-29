# Riverbank Riot (technical)

<!-- categories: Technical, Levels, Primate Plains -->

**Riverbank Riot** is stage `$07` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Riverbank Riot](../casual/Riverbank_Riot.md).

<!-- infobox -->
| Riverbank Riot | |
|---|---|
| World | [Primate Plains](Primate_Plains.md), map point 7 |
| Level ID | `$07` |
| Header | `LevelHeader_RiverbankRiot`, `10:4178` |
| Map | `Map_RiverbankRiot`, `16:7b0d` |
| Size | 204 x 17 blocks (6528 x 544 pixels) |
| Tileset | `River` |
| Song | `$0C`, `SONG_RIVER` |
| Flags | `$00` |
| Water line | row 12 |
| Start | (5,4) |
| Checkpoint | (90,9) |
| Deadly depth | `$0240` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (51,9) |
| Letter O | (71,9) |
| Letter N | (111,9) |
| Letter G | (159,10) |
| Bear coin | (73,1), (33,15), (89,16) |
| DK coin | (9,5), on Koin's lid |
| Banana bunch | (14,5), (69,9) |
| Single bananas | 93 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bounty Bass | 3 | (62,14), (141,14), (66,15) |
| Bristles | 6 | (125,6), (119,8), (155,9), (178,9), (186,10), (190,10) |
| Buzz (vertical) | 11 | (139,3), (140,5), (148,6), (85,7), (49,8), (81,8), (114,8), (150,8), (158,8), (162,9), (164,10) |
| Kobble | 2 | (41,11), (43,11) |
| Koco | 8 | (55,13), (22,14), (30,14), (52,14), (154,14), (27,15), (57,15), (148,15) |
| Koin | 1 | (9,5) |
| Lurchin | 10 | (74,13), (195,13), (71,14), (77,14), (100,14), (108,14), (192,14), (198,14), (93,15), (104,15) |
| Nik Nak | 9 | (62,3), (59,4), (26,5), (57,6), (105,7), (59,8), (31,9), (107,9), (94,10) |
| Sneek | 3 | (18,3), (22,3), (169,10) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 16 | (67,1), (71,1), (75,1) hidden, (79,1) hidden, (85,1) hidden, (90,1), (105,1) hidden, (110,1) hidden, (115,1) hidden, (119,1) hidden, (123,1), (12,4), (90,4), (105,4) hidden, (139,8), (139,15) hidden |
| Bonus Barrel | 2 | (17,14) bonus stage 1; (143,15) bonus stage 2 |
| DK Barrel | 2 | (20,2), (98,9) |
| Goal Flag | 1 | (203,11) |
| Star Barrel | 1 | (90,9) |
| Steel Keg | 4 | (2,4), (134,4), (145,7), (152,9) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `RiverbankRiot_Bonus1` | Find the Token | 20 | 32 x 9 | (17,14) | (31,2) |
| `RiverbankRiot_Bonus2` | Bash the Baddies (6) | 25 | 19 x 13 | (143,15) | (6,6) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 6 Buzz (vertical).
- Bonus stage 2 holds: 6 Nik Nak.

## Differences between versions

- **English prototype to v1.0:** 17 blocks.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is かわべの大あばれ ("Riverside Rampage").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4178` | `16:7b0d` |
| US v1.1 | `10:4178` | `16:7b0d` |
| English prototype | `10:4178` | `16:7afc` |
| Japanese prototype | `10:4178` | `16:7b0d` |
| Japanese release | `10:417a` | `16:7b0d` |

## Notes

- Most Barrel Cannons in the two high rows are invisible: (75,1), (79,1) and (85,1) in the first, and (105,4) and the four from (105,1) to (119,1) in the second.
- Bonus stage 2 is reached through the visible cannon at (139,8), which fires down, and the invisible one at (139,15), which fires right.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/07_RiverbankRiot.png`.

## See also

- [Riverbank Riot](../casual/Riverbank_Riot.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
