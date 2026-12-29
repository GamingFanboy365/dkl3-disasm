# Stalagmite Frights (technical)

<!-- categories: Technical, Levels, Tin Can Valley -->

**Stalagmite Frights** is stage `$18` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Stalagmite Frights](../casual/Stalagmite_Frights.md).

<!-- infobox -->
| Stalagmite Frights | |
|---|---|
| World | [Tin Can Valley](Tin_Can_Valley.md), map point 8 |
| Level ID | `$18` |
| Header | `LevelHeader_StalagmiteFrights`, `10:4308` |
| Map | `Map_StalagmiteFrights`, `18:7863` |
| Size | 99 x 40 blocks (3168 x 1280 pixels) |
| Tileset | `Cave` |
| Song | `$16`, `SONG_CAVE` |
| Flags | `$00` |
| Water line | none |
| Start | (2,21) |
| Checkpoint | (96,20) |
| Deadly depth | `$0520` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (15,13) |
| Letter O | (75,13) |
| Letter N | (48,20) |
| Letter G | (78,32) |
| Bear coin | (81,20) |
| DK coin | (29,18), on Koin's lid |
| Single bananas | 87 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 7 | (23,6), (6,12), (50,24), (46,25), (64,25), (45,38), (51,38) |
| Buzz | 14 | (69,3), (62,11), (69,11), (75,11), (82,11), (85,11), (65,12), (91,12), (41,19), (85,21), (88,21), (41,22), (81,22), (6,30) |
| Buzz (vertical) | 14 | (72,5), (54,9), (71,13), (79,13), (86,14), (63,30), (64,32), (51,34), (63,34), (40,35), (68,35), (25,36), (28,36), (35,36) |
| Koin | 1 | (29,18) |
| Krimp | 1 | (47,8) |
| Krumple | 4 | (29,7), (41,7), (24,30), (79,36) |
| Kuchuka | 1 | (96,33) |
| Re-Koil | 11 | (10,4), (14,4), (19,5), (81,5), (66,6), (8,21), (55,23), (77,25), (69,26), (30,31), (10,33) |
| Sneek | 6 | (58,13), (20,21), (15,22), (61,24), (57,32), (86,35) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 2 | (55,7) Squitter; (93,21) Squitter |
| Barrel Cannon | 9 | (3,5), (94,13), (96,15), (4,27), (20,29), (4,30), (52,30), (18,31), (20,32) |
| Blinking Barrel Cannon | 10 | (89,6), (3,9), (10,11), (63,33), (52,35), (40,36), (68,36), (25,37), (28,37), (35,37) |
| Bonus Barrel | 2 | (64,3) bonus stage 1; (8,27) bonus stage 2 |
| Booster Barrel | 1 | (22,19) |
| DK Barrel | 3 | (13,20), (84,22), (9,31) |
| Goal Flag | 1 | (98,34) |
| Invisible No Animal Sign | 2 | (48,5), (35,16) |
| No Animal Sign | 3 | (48,8), (35,19), (37,27) |
| Star Barrel | 1 | (96,20) |
| Steel Keg | 1 | (38,18) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `StalagmiteFrights_Bonus1` | Find the Token | 20 | 30 x 9 | (64,3) | (29,6) |
| `StalagmiteFrights_Bonus2` | Find the Token | 30 | 22 x 15 | (8,27) | (3,4) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 6 Kopter.
- Bonus stage 2 holds: 2 Barrel Cannon, 3 Blinking Barrel Cannon, 5 Buzz (vertical).

## Differences between versions

- **Bonus stage 2, English prototype to v1.0:** bonus coin moved one block.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is おばけタルのどうくつ ("Cave of the Ghost Barrels").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4308` | `18:7863` |
| US v1.1 | `10:4308` | `18:7863` |
| English prototype | `10:4308` | `18:7864` |
| Japanese prototype | `10:4308` | `18:7863` |
| Japanese release | `10:430a` | `18:7863` |

## Notes

- Six of the ten [Blinking Barrel Cannons](Blinking_Barrel_Cannon.md) have 0 as their first argument and always fire up. The other four, at (89,6), (3,9), (52,35) and (63,33), have `$FF` and pick a new direction at random every 128 frames. The second argument selects one of the sets in `RandomCannonDirections` (`03:66b5`).
- Two [No Animal Signs](No_Animal_Sign.md), at (48,5) and (35,16), are invisible. Each stands above a visible one, so that Squitter cannot pass over the sign on webs.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/24_StalagmiteFrights.png`.

## See also

- [Stalagmite Frights](../casual/Stalagmite_Frights.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
