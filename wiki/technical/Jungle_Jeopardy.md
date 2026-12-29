# Jungle Jeopardy (technical)

<!-- categories: Technical, Levels, Great Ape Lakes -->

**Jungle Jeopardy** is stage `$1B` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Jungle Jeopardy](../casual/Jungle_Jeopardy.md).

<!-- infobox -->
| Jungle Jeopardy | |
|---|---|
| World | [Great Ape Lakes](Great_Ape_Lakes.md), map point 1 |
| Level ID | `$1B` |
| Header | `LevelHeader_JungleJeopardy`, `10:436c` |
| Map | `Map_JungleJeopardy`, `17:6964` |
| Size | 233 x 10 blocks (7456 x 320 pixels) |
| Tileset | `Jungle` |
| Song | `$13`, `SONG_JUNGLE` |
| Flags | `$00` |
| Water line | none |
| Start | (2,4) |
| Checkpoint | (134,5) |
| Deadly depth | `$0160` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (27,3) |
| Letter O | (124,3) |
| Letter N | (154,3) |
| Letter G | (179,3) |
| Bear coin | (101,1) |
| DK coin | (222,5), on Koin's lid |
| Banana bunch | (126,1) |
| Single bananas | 37 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 9 | (90,3), (81,4), (85,4), (74,5), (167,5), (173,5), (214,5), (218,5), (68,6) |
| Buzz (vertical) | 9 | (53,1), (60,1), (124,1), (110,2), (114,2), (117,2), (50,3), (56,3), (226,4) |
| Kobble | 1 | (31,5) |
| Koin | 1 | (222,5) |
| Krusha | 2 | (42,5), (100,5) |
| Nik Nak | 1 | (193,6) |
| Re-Koil | 3 | (178,4), (159,5), (207,6) |
| Sneek | 12 | (17,3), (22,3), (149,4), (151,4), (182,4), (186,5), (110,6), (202,6), (115,7), (131,7), (122,8), (143,8) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 11 | (144,6), (146,9) hidden, (150,9) hidden, (155,9) hidden, (160,9) hidden, (166,9) hidden, (173,9) hidden, (180,9) hidden, (187,9) hidden, (190,9) hidden, (193,9) hidden |
| Bonus Barrel | 2 | (53,8) bonus stage 1; (197,9) bonus stage 2 |
| DK Barrel | 2 | (4,3), (140,7) |
| Goal Flag | 1 | (232,5) |
| Star Barrel | 1 | (134,5) |
| Steel Keg | 1 | (229,5) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `JungleJeopardy_Bonus1` | Collect the Stars (18) | 20 | 31 x 9 | (53,8) | (30,6) |
| `JungleJeopardy_Bonus2` | Find the Token | 30 | 35 x 7 | (197,9) | (34,4) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 3 Buzz (vertical).
- Bonus stage 2 holds: 2 Bazuka, 5 Crumbling Platform.

## Differences between versions

- **Bonus stage 2, English prototype to v1.0:** Bazuka moved from (24,4) to (32,4) and turned round.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is きけんなジャングル ("Dangerous Jungle").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:436c` | `17:6964` |
| US v1.1 | `10:436c` | `17:697d` |
| English prototype | `10:436c` | `17:6961` |
| Japanese prototype | `10:436c` | `17:697d` |
| Japanese release | `10:436e` | `17:697d` |

## Notes

- Only the Barrel Cannon at (144,6) is drawn. The other ten, all in row 9, are hidden until a Kong touches them.
- The cannon at (146,9) starts a chain that runs right under the ground and ends in the Bonus Barrel at (197,9). The one at (193,9), at the bottom of the last gap, is the last link of the chain, so falling into that gap leads to the same Bonus Barrel. Both ways were tested in an emulator.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/27_JungleJeopardy.png`.

## See also

- [Jungle Jeopardy](../casual/Jungle_Jeopardy.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
