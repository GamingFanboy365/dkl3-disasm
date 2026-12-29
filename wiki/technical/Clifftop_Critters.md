# Clifftop Critters (technical)

<!-- categories: Technical, Levels, Tin Can Valley -->

**Clifftop Critters** is stage `$14` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Clifftop Critters](../casual/Clifftop_Critters.md).

<!-- infobox -->
| Clifftop Critters | |
|---|---|
| World | [Tin Can Valley](Tin_Can_Valley.md), map point 2 |
| Level ID | `$14` |
| Header | `LevelHeader_ClifftopCritters`, `10:42a4` |
| Map | `Map_ClifftopCritters`, `1a:5873` |
| Size | 33 x 116 blocks (1056 x 3712 pixels) |
| Tileset | `Cliff` |
| Song | `$0F`, `SONG_CLIFF` |
| Flags | `$08` |
| Water line | none |
| Start | (32,4) |
| Checkpoint | (20,43) |
| Deadly depth | `$0E80` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (17,31) |
| Letter O | (11,47) |
| Letter N | (22,85) |
| Letter G | (13,107) |
| Bear coin | (22,2), (3,58), (14,58), (3,59), (30,70), (14,85) |
| DK coin | (21,27), on Koin's lid |
| Extra life balloon | (21,2), (2,58), (21,80), (2,109) |
| Single bananas | 92 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 1 | (20,68) |
| Buzz | 9 | (6,8), (6,12), (16,18), (28,20), (30,26), (3,81), (4,87), (13,88), (26,88) |
| Buzz (vertical) | 11 | (6,23), (8,31), (7,41), (17,43), (25,44), (14,46), (7,89), (18,89), (8,90), (17,90), (18,107) |
| Klasp | 12 | (10,37), (30,48), (30,50), (22,56), (20,58), (13,74), (19,74), (28,74), (28,97), (26,99), (29,101), (26,103) |
| Kobble | 4 | (19,10), (21,10), (13,32), (27,68) |
| Koin | 1 | (21,27) |
| Kopter | 1 | (9,101) |
| Krimp | 1 | (12,22) |
| Krumple | 5 | (22,34), (26,34), (22,108), (26,108), (13,114) |
| Krusha | 2 | (11,5), (11,17) |
| Re-Koil | 2 | (18,22), (22,22) |
| Sneek | 3 | (17,8), (7,46), (8,78) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 6 | (7,55), (11,55), (13,57), (7,60), (16,60), (10,63) |
| Bonus Barrel | 2 | (5,26) bonus stage 1; (7,100) bonus stage 2 |
| DK Barrel | 2 | (28,3), (27,46) |
| Goal Flag | 1 | (9,114) |
| Star Barrel | 1 | (20,43) |
| Steel Keg | 2 | (25,28), (30,32) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `ClifftopCritters_Bonus1` | Collect the Stars (8) | 20 | 14 x 11 | (5,26) | (8,6) |
| `ClifftopCritters_Bonus2` | Find the Token | 30 | 13 x 23 | (7,100) | (10,3) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 4 Barrel Cannon.
- Bonus stage 2 holds: 3 Kopter, 1 Sneek.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is クリフトップ クリターズ ("Clifftop Critters").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:42a4` | `1a:5873` |
| US v1.1 | `10:42a4` | `1a:5873` |
| English prototype | `10:42a4` | `1a:586d` |
| Japanese prototype | `10:42a4` | `1a:5873` |
| Japanese release | `10:42a6` | `1a:5873` |

## Notes

- The header asks for the rain effect (particle type 1).
- Bit 3 of the flags (`$08`) makes the Kongs face left at the start.
- There are two [Steel Kegs](Steel_Keg.md). The one at (25,28) is the closer to [Koin](Koin.md) at (21,27); the other is at (30,32).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/20_ClifftopCritters.png`.

## See also

- [Clifftop Critters](../casual/Clifftop_Critters.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
