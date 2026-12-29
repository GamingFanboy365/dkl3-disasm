# Rickety Rapids (technical)

<!-- categories: Technical, Levels, Tin Can Valley -->

**Rickety Rapids** is stage `$17` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Rickety Rapids](../casual/Rickety_Rapids.md).

<!-- infobox -->
| Rickety Rapids | |
|---|---|
| World | [Tin Can Valley](Tin_Can_Valley.md), map point 3 |
| Level ID | `$17` |
| Header | `LevelHeader_RicketyRapids`, `10:42ef` |
| Map | `Map_RicketyRapids`, `18:6775` |
| Size | 76 x 58 blocks (2432 x 1856 pixels) |
| Tileset | `Falls` |
| Song | `$15`, `SONG_SNOW_AND_FALLS` |
| Flags | `$08` |
| Water line | none |
| Start | (72,54) |
| Checkpoint | (41,31) |
| Deadly depth | `$0760` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (70,53) |
| Letter O | (39,40) |
| Letter N | (11,21) |
| Letter G | (41,10) |
| Bear coin | (2,47) |
| DK coin | (74,3), on Koin's lid |
| Extra life balloon | (66,17), (73,50), (75,50) |
| Single bananas | 90 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Buzz (vertical) | 23 | (21,2), (25,2), (58,2), (64,2), (61,3), (34,18), (38,18), (42,18), (58,18), (9,28), (12,28), (8,34), (12,34), (58,35), (62,35), (28,41), (39,41), (58,41), (61,41), (11,42), (15,43), (9,50), (13,50) |
| Kobble | 4 | (24,19), (27,19), (20,34), (24,34) |
| Koin | 1 | (74,3) |
| Kopter | 2 | (47,6), (49,7) |
| Krumple | 6 | (33,11), (37,11), (56,11), (19,50), (26,51), (34,52) |
| Krusha | 4 | (35,3), (49,3), (10,4), (9,11) |
| Re-Koil | 2 | (58,53), (67,54) |
| Sneek | 5 | (21,10), (44,41), (51,42), (21,43), (50,52) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (75,53) Ellie |
| Barrel Cannon | 4 | (43,55) hidden, (48,55), (52,55), (57,55) |
| Bonus Barrel | 2 | (2,4) bonus stage 2; (43,36) bonus stage 1 |
| Booster Barrel | 6 | (16,10), (60,17), (15,27), (7,33), (64,40), (6,50) |
| DK Barrel | 4 | (8,3), (37,31), (62,52), (59,55) |
| Goal Flag | 1 | (70,4) |
| No Animal Sign | 1 | (33,42) |
| Star Barrel | 1 | (41,31) |
| Steel Keg | 1 | (68,4) |
| Steerable Barrel | 18 | (30,4), (56,4), (27,11), (31,19), (55,19), (7,29), (28,33), (37,33), (56,34), (14,35), (48,36), (64,36), (26,42), (37,42), (56,42), (24,44), (15,51), (43,53) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `RicketyRapids_Bonus1` | Find the Token | 30 | 16 x 22 | (43,36) | (3,1) |
| `RicketyRapids_Bonus2` | Collect the Stars (6) | 20 | 12 x 22 | (2,4) | (10,2) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 2 Booster Barrel, 1 Buzz (vertical), 4 Crumbling Platform, 3 Steerable Barrel.
- Bonus stage 2 holds: 5 Barrel Cannon, 1 Booster Barrel, 1 Steerable Barrel.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is ながれに気をつけろ ("Watch Out for the Current").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:42ef` | `18:6775` |
| US v1.1 | `10:42ef` | `18:6775` |
| English prototype | `10:42ef` | `18:679b` |
| Japanese prototype | `10:42ef` | `18:6775` |
| Japanese release | `10:42f1` | `18:6775` |

## Notes

- Of the 18 [Steerable Barrels](Steerable_Barrel.md), the one at (48,36) is the way to the first bonus stage: it hangs below a gap in the floor just before the Star Barrel.
- The last of the four [Barrel Cannons](Barrel_Cannon.md) in the bottom row, (43,55), is invisible until it is used. It fires up to the Steerable Barrel at (43,53).
- Bit 3 of the flags (`$08`) makes the Kongs face left at the start.
- The level is the second of the four attract mode demos (`DemoLevels`, `05:415d`).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/23_RicketyRapids.png`.

## See also

- [Rickety Rapids](../casual/Rickety_Rapids.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
