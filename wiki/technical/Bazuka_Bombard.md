# Bazuka Bombard (technical)

<!-- categories: Technical, Levels, Tin Can Valley -->

**Bazuka Bombard** is stage `$1F` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Bazuka Bombard](../casual/Bazuka_Bombard.md).

<!-- infobox -->
| Bazuka Bombard | |
|---|---|
| World | [Tin Can Valley](Tin_Can_Valley.md), map point 4 |
| Level ID | `$1F` |
| Header | `LevelHeader_BazukaBombard`, `10:43d0` |
| Map | `Map_BazukaBombard`, `1a:7182` |
| Size | 71 x 69 blocks (2272 x 2208 pixels) |
| Tileset | `Machine` |
| Song | `$0D`, `SONG_MACHINE` |
| Flags | `$00` |
| Water line | none |
| Start | (2,68) |
| Checkpoint | (42,37) |
| Deadly depth | `$08C0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (18,66) |
| Letter O | (23,29) |
| Letter N | (37,15) |
| Letter G | (33,9) |
| Bear coin | (69,23), (30,52) |
| DK coin | (13,8), on Koin's lid |
| Extra life balloon | (28,37) |
| Single bananas | 97 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bazuka | 3 | (44,16), (54,20), (22,67) |
| Bristles | 4 | (12,51), (18,51), (33,51), (11,66) |
| Buzz (vertical) | 4 | (20,49), (45,49), (50,51), (54,51) |
| Karbine | 9 | (6,5), (16,5), (24,5), (29,5), (57,37), (60,37), (64,37), (37,60), (41,60) |
| Kobble | 3 | (12,39), (17,39), (19,39) |
| Koin | 1 | (13,8) |
| Krumple | 4 | (27,31), (62,55), (47,64), (51,64) |
| Krusha | 2 | (34,17), (59,66) |
| Nik Nak | 1 | (52,38) |
| Re-Koil | 3 | (28,53), (40,53), (31,64) |
| Sneek | 1 | (50,53) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 8 | (32,15), (19,28), (19,31), (32,31), (32,35), (19,36), (68,37), (6,39) |
| Bonus Barrel | 2 | (54,14) bonus stage 2; (11,43) bonus stage 1 |
| DK Barrel | 4 | (61,21), (47,37), (68,52), (5,66) |
| Goal Flag | 1 | (2,6) |
| Karbine Follower | 3 | (67,30), (7,45), (67,59) |
| Mill Platform | 4 | (8,44), (6,46), (68,60), (67,64) |
| Star Barrel | 1 | (42,37) |
| Steel Keg | 2 | (20,9), (26,66) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `BazukaBombard_Bonus1` | Collect the Stars (11) | 20 | 13 x 34 | (11,43) | (10,4) |
| `BazukaBombard_Bonus2` | Bash the Baddies (6) | 20 | 26 x 14 | (54,14) | (5,11) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 10 Barrel Cannon.
- Bonus stage 2 holds: 2 Booty Bird, 2 Re-Koil, 2 Sneek.

## Differences between versions

- **English prototype to v1.0:** both bonus barrels moved, (15,44) to (11,43) and (57,14) to (54,14); two barrel cannons and five bananas removed; Karbine moved, with a changed setting; 61 blocks.
- **Bonus stage 2, English prototype to v1.0:** one star removed (19 to 18).
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is タルタルパニック ("Barrel Barrel Panic").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:43d0` | `1a:7182` |
| US v1.1 | `10:43d0` | `1a:7182` |
| English prototype | `10:43d0` | `1a:7174` |
| Japanese prototype | `10:43d0` | `1a:7182` |
| Japanese release | `10:43d2` | `1a:7182` |

## Notes

- The three "Karbine Follower" objects use the normal [Karbine](Karbine.md) code after a routine of their own, `KarbineFollowerUpdate` (`03:69ff`), which moves them up or down toward the player's height. One hangs in each of the three shafts.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/31_BazukaBombard.png`.

## See also

- [Bazuka Bombard](../casual/Bazuka_Bombard.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
