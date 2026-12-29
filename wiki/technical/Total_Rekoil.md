# Total Rekoil (technical)

<!-- categories: Technical, Levels, Cape Codswallop -->

**Total Rekoil** is stage `$03` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Total Rekoil](../casual/Total_Rekoil.md).

<!-- infobox -->
| Total Rekoil | |
|---|---|
| World | [Cape Codswallop](Cape_Codswallop.md), map point 5 |
| Level ID | `$03` |
| Header | `LevelHeader_TotalRekoil`, `10:4065` |
| Map | `Map_TotalRekoil`, `16:6457` |
| Size | 56 x 51 blocks (1792 x 1632 pixels) |
| Tileset | `Mill` |
| Song | `$11`, `SONG_MILL` |
| Flags | `$00` |
| Water line | none |
| Start | (48,50) |
| Checkpoint | (7,21) |
| Deadly depth | `$0680` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (19,29) |
| Letter O | (27,21) |
| Letter N | (24,15) |
| Letter G | (37,4) |
| Bear coin | (40,24) |
| DK coin | (4,38), on Koin's lid |
| Extra life balloon | (4,35) |
| Banana bunch | (36,12), carried by a Booty Bird, (37,39), carried by a Booty Bird |
| Single bananas | 93 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Booty Bird | 2 | (36,12), (37,39) |
| Buzz | 3 | (46,20), (46,22), (46,24) |
| Kobble | 8 | (6,6), (8,6), (10,6), (25,6), (10,23), (22,23), (11,39), (46,43) |
| Koin | 1 | (4,38) |
| Re-Koil | 9 | (38,6), (16,7), (17,24), (31,26), (37,30), (23,31), (30,31), (26,37), (22,39) |
| Sneek | 6 | (43,13), (45,13), (13,14), (21,16), (23,16), (39,26) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 2 | (47,45), (47,47) hidden |
| Bonus Barrel | 3 | (53,1) bonus stage 2; (32,34) warp room, hidden; (43,45) bonus stage 1, hidden |
| DK Barrel | 3 | (8,13), (26,28), (53,45) |
| Goal Flag | 1 | (3,6) |
| Mill Platform | 9 | (53,5), (52,9), (4,14), (3,17), (4,19), (28,23), (18,32), (17,35), (53,47) |
| Star Barrel | 1 | (7,21) |
| Steel Keg | 4 | (30,14), (39,21), (7,37), (38,41) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `TotalRekoil_Bonus1` | Bash the Baddies (4) | 20 | 23 x 7 | (43,45) hidden | (22,4) |
| `TotalRekoil_Bonus2` | Collect the Stars (22) | 20 | 22 x 9 | (53,1) | (21,5) |
| `TotalRekoil_Warp` | Warp room | none | 16 x 6 | (32,34) hidden | none |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Buzz (vertical), 2 Re-Koil, 1 Sneek, 1 Steel Keg.
- Bonus stage 2 holds: 1 Extra Life Balloon, 1 Re-Koil.
- The warp room holds: 1 Exit Trigger.

## Differences between versions

- **English prototype to v1.0:** one banana removed at (47,46); 16 blocks.
- **Bonus stage 1, English prototype to v1.0:** 21 to 23 blocks wide; bonus coin further right, Sneek changed.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is トータルリコイル ("Total Recoil").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4065` | `16:6457` |
| US v1.1 | `10:4065` | `16:6457` |
| English prototype | `10:4065` | `16:6456` |
| Japanese prototype | `10:4065` | `16:6457` |
| Japanese release | `10:4067` | `16:6457` |

## Notes

- Bonus stage 1 is reached through two Barrel Cannons near the start. The one at (47,47) is invisible and fires up into the visible one at (47,45), which fires left into the hidden Bonus Barrel. This was checked in an emulator.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/03_TotalRekoil.png`.

## See also

- [Total Rekoil](../casual/Total_Rekoil.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
