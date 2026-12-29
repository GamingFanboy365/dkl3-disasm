# Rainforest Rumble (technical)

<!-- categories: Technical, Levels, The Lost World -->

**Rainforest Rumble** is stage `$1D` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Rainforest Rumble](../casual/Rainforest_Rumble.md).

<!-- infobox -->
| Rainforest Rumble | |
|---|---|
| World | [The Lost World](Lost_World.md), map point 4 |
| Level ID | `$1D` |
| Header | `LevelHeader_RainforestRumble`, `10:439e` |
| Map | `Map_RainforestRumble`, `17:72a1` |
| Size | 223 x 9 blocks (7136 x 288 pixels) |
| Tileset | `Jungle` |
| Song | `$13`, `SONG_JUNGLE` |
| Flags | `$00` |
| Water line | none |
| Start | (16,4) |
| Checkpoint | (101,3) |
| Deadly depth | `$0140` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (56,6) |
| Letter O | (81,3) |
| Letter N | (129,6) |
| Letter G | (172,3) |
| Bear coin | (93,4) |
| DK coin | (221,2), on Koin's lid |
| Single bananas | 5 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 5 | (179,3), (189,3), (151,4), (39,5), (46,6) |
| Buzz | 7 | (161,2), (184,2), (105,3), (174,3), (91,4), (121,5), (9,6) |
| Buzz (vertical) | 9 | (162,3), (79,5), (94,5), (106,5), (147,5), (54,7), (59,7), (65,7), (127,7) |
| Koin | 1 | (221,2) |
| Krimp | 2 | (112,5), (117,6) |
| Krumple | 1 | (214,3) |
| Nik Nak | 2 | (5,2), (7,3) |
| Sneek | 12 | (156,3), (168,3), (194,3), (201,3), (87,4), (98,4), (73,5), (144,5), (68,6), (135,6), (63,7), (123,7) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 3 | (101,3) Ellie; (33,4) Ellie; (12,7) Squawks |
| Barrel Cannon | 2 | (209,3), (26,4) |
| Bonus Barrel | 2 | (2,2) bonus stage 2; (209,6) bonus stage 1 |
| DK Barrel | 2 | (17,3), (108,4) |
| Goal Flag | 1 | (217,3) |
| No Animal Sign | 3 | (205,3), (4,4), (14,4) |
| Star Barrel | 1 | (101,2) |
| Steel Keg | 1 | (213,3) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `RainforestRumble_Bonus1` | Collect the Stars (12) | 20 | 23 x 15 | (209,6) | (16,11) |
| `RainforestRumble_Bonus2` | Collect the Stars (4) | 20 | 20 x 14 | (2,2) | (2,2) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 3 Buzz (vertical).
- Bonus stage 2 holds: 7 Barrel Cannon.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is エリーといっしょ ("Together with Ellie").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:439e` | `17:72a1` |
| US v1.1 | `10:439e` | `17:72ba` |
| English prototype | `10:439e` | `17:72a0` |
| Japanese prototype | `10:439e` | `17:72ba` |
| Japanese release | `10:43a0` | `17:72ba` |

## Notes

- The Barrel Cannon at (209,3) can be aimed. Fired down, it leads to the first Bonus Barrel at (209,6).
- The map is only 9 rows high and has the fewest bananas of the levels in this world: five.
- The [No Animal Signs](No_Animal_Sign.md) at (14,4) and (4,4) stand on both sides of the gap with the Squawks barrel, (12,7).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/29_RainforestRumble.png`.

## See also

- [Rainforest Rumble](../casual/Rainforest_Rumble.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
