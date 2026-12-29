# Polar Pitfalls (technical)

<!-- categories: Technical, Levels, Blackforest Plateau -->

**Polar Pitfalls** is stage `$0A` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Polar Pitfalls](../casual/Polar_Pitfalls.md).

<!-- infobox -->
| Polar Pitfalls | |
|---|---|
| World | [Blackforest Plateau](Blackforest_Plateau.md), map point 3 |
| Level ID | `$0A` |
| Header | `LevelHeader_PolarPitfalls`, `10:40c9` |
| Map | `Map_PolarPitfalls`, `17:5457` |
| Size | 213 x 14 blocks (6816 x 448 pixels) |
| Tileset | `Snow` |
| Song | `$15`, `SONG_SNOW_AND_FALLS` |
| Flags | `$01` |
| Water line | none |
| Start | (2,3) |
| Checkpoint | (116,4) |
| Deadly depth | `$01E0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (48,10) |
| Letter O | (79,5) |
| Letter N | (145,4) |
| Letter G | (189,10) |
| Bear coin | (56,1), (56,2) |
| DK coin | (130,8), on Koin's lid |
| Extra life balloon | (211,6), (211,7), (71,9) |
| Single bananas | 59 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Buzz (vertical) | 2 | (154,4), (158,6) |
| Koin | 1 | (130,8) |
| Krimp | 4 | (14,5), (75,5), (29,7), (196,8) |
| Skidda | 11 | (19,3), (82,5), (138,5), (89,6), (168,6), (200,6), (48,8), (55,8), (104,8), (190,8), (37,10) |
| Sneek | 3 | (119,7), (126,7), (98,12) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 18 | (56,4), (149,6) hidden, (211,8) hidden, (182,9) hidden, (71,10) hidden, (78,10) hidden, (79,10) hidden, (149,12) hidden, (151,12) hidden, (154,12) hidden, (159,12) hidden, (162,12) hidden, (166,12) hidden, (170,12) hidden, (174,12) hidden, (178,12) hidden, (182,12) hidden, (211,12) hidden |
| Bonus Barrel | 2 | (85,10) bonus stage 1; (158,12) bonus stage 2 |
| DK Barrel | 2 | (7,2), (123,4) |
| Goal Flag | 1 | (206,4) |
| Lemguin Spawner | 1 | (181,6) |
| Star Barrel | 1 | (116,4) |
| Steel Keg | 1 | (142,7) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `PolarPitfalls_Bonus1` | Find the Token | 15 | 29 x 8 | (85,10) | (28,3) |
| `PolarPitfalls_Bonus2` | Bash the Baddies (4) | 15 | 30 x 13 | (158,12) | (29,8) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Skidda.
- Bonus stage 2 holds: 1 Krimp, 3 Skidda.

## Differences between versions

- **English prototype to v1.0:** barrel cannon at (156,12) removed, the one at (151,12) set up differently.
- **Bonus stage 2, English prototype to v1.0:** 29 to 30 blocks wide; bonus coin one block further right.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is ゆきやまのおとし穴 ("Pitfalls of the Snowy Mountain").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:40c9` | `17:5457` |
| US v1.1 | `10:40c9` | `17:5457` |
| English prototype | `10:40c9` | `17:545c` |
| Japanese prototype | `10:40c9` | `17:5457` |
| Japanese release | `10:40cb` | `17:5457` |

## Notes

- The level is flagged as slippery (bit 0 of the header flags) and uses the snow particle effect.
- 17 of the 18 Barrel Cannons are hidden until a Kong touches them. Only the one at (56,4) is drawn. The cannons at (71,10), (78,10) and (79,10) fire upward and make the first two gaps of the group safe.
- The cannon at (149,6) fires down to (149,12). From there, (151,12) and (154,12) pass the Kongs on to the Bonus Barrel at (158,12). Tested in an emulator.
- The cannon at (159,12) starts a second chain that runs right under the ground to (182,12), then up to (182,9) and out of the ground beside the Lemguin Spawner at (181,6). Tested in an emulator.
- The gap behind the goal has two hidden cannons, (211,8) and (211,12), below two Extra Life Balloons.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/10_PolarPitfalls.png`.

## See also

- [Polar Pitfalls](../casual/Polar_Pitfalls.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
