# Whiplash Dash (technical)

<!-- categories: Technical, Levels, The Lost World -->

**Whiplash Dash** is stage `$23` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Whiplash Dash](../casual/Whiplash_Dash.md).

<!-- infobox -->
| Whiplash Dash | |
|---|---|
| World | [The Lost World](Lost_World.md), map point 1 |
| Level ID | `$23` |
| Header | `LevelHeader_WhiplashDash`, `10:444d` |
| Map | `Map_WhiplashDash`, `17:7c0b` |
| Size | 196 x 12 blocks (6272 x 384 pixels) |
| Tileset | `Tube` |
| Song | `$12`, `SONG_BLITZ` |
| Flags | `$00` |
| Water line | none |
| Start | (3,4) |
| Checkpoint | (108,6) |
| Deadly depth | `$01A0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (20,8) |
| Letter O | (95,9) |
| Letter N | (143,9) |
| Letter G | (158,5) |
| DK coin | (76,8), on Koin's lid |
| Single bananas | 64 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Buzz (vertical) | 17 | (46,4), (155,4), (37,5), (123,5), (132,6), (163,6), (31,7), (60,7), (85,7), (147,7), (167,7), (81,8), (105,8), (172,8), (15,9), (67,9), (179,9) |
| Koin | 1 | (76,8) |
| Krimp | 3 | (141,9), (185,10), (188,10) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 11 | (3,4), (6,4), (188,4), (194,4) hidden, (6,6), (99,8), (101,8), (104,8), (188,9), (191,9) hidden, (194,9) hidden |
| Bonus Barrel | 2 | (193,4) bonus stage 1; (194,7) bonus stage 2 |
| DK Barrel | 2 | (126,4), (6,9) |
| Goal Flag | 1 | (183,4) |
| No Animal Sign | 2 | (70,9), (182,10) |
| Star Barrel | 1 | (108,6) |
| Steel Keg | 1 | (92,9) |
| Toboggan | 2 | (108,7), (6,10) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `WhiplashDash_Bonus1` | Collect the Stars (9) | 35 | 22 x 6 | (193,4) | (21,3) |
| `WhiplashDash_Bonus2` | Collect the Stars (15) | 10 | 30 x 8 | (194,7) | (27,5) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 3 Kuchuka.
- Bonus stage 2 holds: 2 Buzz (vertical), 1 No Animal Sign, 1 Toboggan.

## Differences between versions

- **English prototype to v1.0:** two barrel cannons added near the end, (191,9) and (194,9).
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is ダクトコースター ("Duct Coaster").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:444d` | `17:7c0b` |
| US v1.1 | `10:444d` | `17:7c24` |
| English prototype | `10:444d` | `17:7c08` |
| Japanese prototype | `10:444d` | `17:7c24` |
| Japanese release | `10:444f` | `17:7c24` |

## Notes

- Both bonus stages return the player to the same point, (190,4), between the goal and the first Bonus Barrel.
- The Barrel Cannon at (188,4) can be aimed. The one at (194,4), above the second Bonus Barrel, is invisible until it is used. So are (191,9) and (194,9) in the lower pipe, which the English prototype does not have yet.
- The level is the third of the four attract mode demos (`DemoLevels`, `05:415d`).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/35_WhiplashDash.png`.

## See also

- [Whiplash Dash](../casual/Whiplash_Dash.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
