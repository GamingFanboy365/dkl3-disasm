# Black Ice Blitz (technical)

<!-- categories: Technical, Levels, Primate Plains -->

**Black Ice Blitz** is stage `$09` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Black Ice Blitz](../casual/Black_Ice_Blitz.md).

<!-- infobox -->
| Black Ice Blitz | |
|---|---|
| World | [Primate Plains](Primate_Plains.md), map point 5 |
| Level ID | `$09` |
| Header | `LevelHeader_BlackIceBlitz`, `10:40b0` |
| Map | `Map_BlackIceBlitz`, `17:4e70` |
| Size | 238 x 12 blocks (7616 x 384 pixels) |
| Tileset | `Snow` |
| Song | `$12`, `SONG_BLITZ` |
| Flags | `$01` |
| Water line | none |
| Start | (2,5) |
| Checkpoint | (106,7) |
| Deadly depth | `$01A0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (22,5) |
| Letter O | (75,4) |
| Letter N | (135,7) |
| Letter G | (199,4) |
| Bear coin | (56,10) |
| DK coin | (227,5), on Koin's lid |
| Extra life balloon | (123,4) |
| Single bananas | 94 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Buzz (vertical) | 8 | (161,4), (166,4), (180,5), (69,7), (64,8), (90,9), (96,9), (146,9) |
| Koin | 1 | (227,5) |
| Krimp | 7 | (216,4), (82,6), (116,6), (120,6), (204,6), (47,7), (39,8) |
| Nik Nak | 4 | (141,6), (154,6), (56,8), (151,8) |
| Skidda | 2 | (187,5), (76,8) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 3 | (222,2) hidden, (4,4), (2,6) hidden |
| Bonus Barrel | 2 | (234,1) bonus stage 1, hidden; (201,7) bonus stage 2 |
| DK Barrel | 2 | (6,4), (110,6) |
| Goal Flag | 1 | (222,4) |
| No Animal Sign | 1 | (218,4) |
| Star Barrel | 1 | (106,5) |
| Steel Keg | 1 | (232,4) |
| Toboggan | 2 | (10,5), (106,7) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `BlackIceBlitz_Bonus1` | Find the Token | 15 | 22 x 9 | (234,1) hidden | (2,1) |
| `BlackIceBlitz_Bonus2` | Collect the Stars (18) | 10 | 43 x 8 | (201,7) | (42,3) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 6 Barrel Cannon.
- Bonus stage 2 holds: 1 Buzz (vertical), 2 Krimp, 1 No Animal Sign, 1 Toboggan.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is とめられない とまらない ("Can't Stop It, Won't Stop").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:40b0` | `17:4e70` |
| US v1.1 | `10:40b0` | `17:4e70` |
| English prototype | `10:40b0` | `17:4e75` |
| Japanese prototype | `10:40b0` | `17:4e70` |
| Japanese release | `10:40b2` | `17:4e70` |

## Notes

- Header flag `$01` makes the ground slippery. The level also uses the snow particle effect.
- The Barrel Cannons at (2,6) and (222,2) are invisible. The first one holds the Kongs at the start and fires into the visible one at (4,4). The second one fires over the goal toward Koin.
- The second Toboggan at (106,7) stands below the Star Barrel, so that the ride can go on after a restart there.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/09_BlackIceBlitz.png`.

## See also

- [Black Ice Blitz](../casual/Black_Ice_Blitz.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
