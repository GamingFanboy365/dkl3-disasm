# Ugly Ducting (technical)

<!-- categories: Technical, Levels, Tin Can Valley -->

**Ugly Ducting** is stage `$22` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Ugly Ducting](../casual/Ugly_Ducting.md).

<!-- infobox -->
| Ugly Ducting | |
|---|---|
| World | [Tin Can Valley](Tin_Can_Valley.md), map point 7 |
| Level ID | `$22` |
| Header | `LevelHeader_UglyDucting`, `10:4434` |
| Map | `Map_UglyDucting`, `10:79b8` |
| Size | 50 x 50 blocks (1600 x 1600 pixels) |
| Tileset | `Tube` |
| Song | `$16`, `SONG_CAVE` |
| Flags | `$40` |
| Water line | row 29 |
| Start | (34,47) |
| Checkpoint | (18,26) |
| Deadly depth | `$0660` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (26,30) |
| Letter O | (6,28) |
| Letter N | (16,13) |
| Letter G | (2,12) |
| Bear coin | (3,5), (3,27), (45,42), (2,44) |
| DK coin | (37,26), on Koin's lid |
| Banana bunch | (19,20), (15,47), (16,47) |
| Single bananas | 61 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bounty Bass | 1 | (43,47) |
| Buzz | 1 | (41,17) |
| Buzz (vertical) | 18 | (27,4), (35,4), (29,5), (25,6), (19,7), (45,11), (28,12), (34,12), (18,13), (26,13), (32,14), (42,14), (3,18), (37,21), (33,22), (29,23), (25,25), (10,26) |
| Kobble | 4 | (7,19), (9,19), (15,19), (21,19) |
| Koco | 10 | (41,31), (26,33), (24,34), (42,34), (6,36), (14,36), (32,38), (15,41), (33,41), (17,43) |
| Koin | 1 | (37,26) |
| Krimp | 3 | (40,5), (44,5), (10,13) |
| Lurchin | 14 | (6,30), (13,30), (5,32), (22,33), (35,33), (39,33), (18,34), (9,37), (29,40), (39,40), (25,41), (40,41), (10,43), (22,43) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 2 | (4,20) Squawks; (44,20) Squawks |
| Bonus Barrel | 2 | (47,13) bonus stage 2; (3,43) bonus stage 1 |
| DK Barrel | 2 | (40,20), (38,46) |
| Goal Flag | 1 | (46,5) |
| No Animal Sign | 2 | (14,7), (38,21) |
| Star Barrel | 1 | (18,26) |
| Steel Keg | 1 | (47,27) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `UglyDucting_Bonus1` | Collect the Stars (19) | 30 | 16 x 18 | (3,43) | (13,3) |
| `UglyDucting_Bonus2` | Bash the Baddies (5) | 20 | 16 x 12 | (47,13) | (2,3) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: no objects besides the coin.
- Bonus stage 2 holds: 1 Animal Barrel, 5 Buzz (vertical).

## Differences between versions

- **English prototype to v1.0:** Buzz at (47,12) removed.
- **Bonus stage 2, English prototype to v1.0:** one Buzz moved two blocks.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is ブリキ山のちかすいろ ("Underground Waterway of Tin Mountain").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4434` | `10:79b8` |
| US v1.1 | `10:4434` | `10:79b8` |
| English prototype | `10:4434` | `10:7988` |
| Japanese prototype | `10:4434` | `10:79b8` |
| Japanese release | `10:4436` | `10:7a08` |

## Notes

- When the level is entered from the start, `wScreenFlashes` is set to 2 and the screen flashes twice like lightning. This is not done after the Star Barrel. The level ID is compared directly in `PlayLevelPlacePlayer`; the only other level with this effect is [Haunted Hollows](Haunted_Hollows.md).
- In the Japanese release these two levels are also the ones that change a background color below the water line (`UpdateWaterlinePalette`).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/34_UglyDucting.png`.

## See also

- [Ugly Ducting](../casual/Ugly_Ducting.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
