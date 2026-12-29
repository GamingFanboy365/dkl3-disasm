# Tundra Blunda (technical)

<!-- categories: Technical, Levels, Blackforest Plateau -->

**Tundra Blunda** is stage `$0B` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Tundra Blunda](../casual/Tundra_Blunda.md).

<!-- infobox -->
| Tundra Blunda | |
|---|---|
| World | [Blackforest Plateau](Blackforest_Plateau.md), map point 7 |
| Level ID | `$0B` |
| Header | `LevelHeader_TundraBlunda`, `10:40e2` |
| Map | `Map_TundraBlunda`, `17:59ff` |
| Size | 215 x 11 blocks (6880 x 352 pixels) |
| Tileset | `Snow` |
| Song | `$15`, `SONG_SNOW_AND_FALLS` |
| Flags | `$01` |
| Water line | none |
| Start | (10,3) |
| Checkpoint | (118,4) |
| Deadly depth | `$0180` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (24,5) |
| Letter O | (112,6) |
| Letter N | (161,6) |
| Letter G | (188,5) |
| Bear coin | (154,6) |
| DK coin | (210,4), on Koin's lid |
| Single bananas | 41 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Koin | 1 | (210,4) |
| Krimp | 5 | (39,5), (51,5), (78,6), (86,7), (99,7) |
| Krusha | 5 | (5,5), (60,7), (141,7), (144,7), (91,9) |
| Nik Nak | 8 | (127,3), (83,4), (124,4), (154,4), (172,4), (169,5), (167,6), (91,7) |
| Skidda | 8 | (23,3), (44,3), (51,3), (188,3), (74,4), (29,5), (31,5), (33,5) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 1 | (81,1) hidden |
| Bonus Barrel | 2 | (2,1) bonus stage 1, hidden; (78,1) bonus stage 2, hidden |
| DK Barrel | 2 | (130,2), (19,4) |
| Goal Flag | 1 | (205,3) |
| Lemguin Spawner | 5 | (181,3), (199,3), (116,5), (136,5), (69,6) |
| Star Barrel | 1 | (118,4) |
| Steel Keg | 1 | (214,3) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `TundraBlunda_Bonus1` | Bash the Baddies (3) | 25 | 25 x 9 | (2,1) hidden | (24,6) |
| `TundraBlunda_Bonus2` | Find the Token | 20 | 36 x 11 | (78,1) hidden | (35,4) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 3 Barrel, 3 Buzz (vertical).
- Bonus stage 2 holds: 3 Lemguin Spawner.

## Differences between versions

- **v1.0 to v1.1:** the map is 218 blocks wide instead of 215; the new part is behind the goal.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is レンギンのにわ ("Lemguin's Garden").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:40e2` | `17:59ff` |
| US v1.1 | `10:40e2` | `17:59ff` |
| English prototype | `10:40e2` | `17:5a05` |
| Japanese prototype | `10:40e2` | `17:59ff` |
| Japanese release | `10:40e4` | `17:59ff` |

## Notes

- The level is flagged as slippery (bit 0 of the header flags), but has no snow particles, unlike Polar Pitfalls.
- The only Barrel Cannon, (81,1), is hidden. It fires left into the Bonus Barrel at (78,1), which is hidden too. Tested in an emulator.
- Bonus stage 1 holds exactly one Barrel for each of its three Buzzes. A Buzz is not defeated by a jump or a roll.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/11_TundraBlunda.png`.

## See also

- [Tundra Blunda](../casual/Tundra_Blunda.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
