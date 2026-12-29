# Rockface Chase (technical)

<!-- categories: Technical, Levels, Great Ape Lakes -->

**Rockface Chase** is stage `$13` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Rockface Chase](../casual/Rockface_Chase.md).

<!-- infobox -->
| Rockface Chase | |
|---|---|
| World | [Great Ape Lakes](Great_Ape_Lakes.md), map point 8 |
| Level ID | `$13` |
| Header | `LevelHeader_RockfaceChase`, `10:428b` |
| Map | `Map_RockfaceChase`, `1a:5265` |
| Size | 67 x 69 blocks (2144 x 2208 pixels) |
| Tileset | `Cliff` |
| Song | `$0F`, `SONG_CLIFF` |
| Flags | `$00` |
| Water line | none |
| Start | (2,67) |
| Checkpoint | (21,27) |
| Deadly depth | `$08A0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (20,54) |
| Letter O | (9,48) |
| Letter N | (42,52) |
| Letter G | (51,32) |
| Bear coin | (46,3), (39,39), (42,39), (6,61) |
| DK coin | (17,18), on Koin's lid |
| Single bananas | 151 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Buzz | 4 | (33,14), (33,18), (5,50), (26,55) |
| Buzz (vertical) | 3 | (21,11), (4,32), (6,34) |
| Klasp | 20 | (49,4), (47,6), (51,8), (20,13), (35,23), (33,25), (33,28), (26,29), (33,30), (24,31), (25,33), (26,35), (38,35), (45,35), (55,35), (63,35), (13,38), (43,38), (13,40), (26,60) |
| Kobble | 8 | (25,12), (9,28), (17,28), (62,46), (11,49), (6,56), (22,66), (26,66) |
| Koin | 1 | (17,18) |
| Kopter | 2 | (56,44), (56,47) |
| Krumple | 1 | (15,54) |
| Krusha | 1 | (13,62) |
| Nik Nak | 1 | (52,34) |
| Re-Koil | 4 | (40,12), (44,12), (47,53), (51,53) |
| Sneek | 2 | (23,41), (42,50) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 7 | (64,40), (25,43), (30,43), (33,46), (37,46), (42,46), (13,47) |
| Bonus Barrel | 2 | (51,3) bonus stage 2; (14,35) bonus stage 1 |
| DK Barrel | 2 | (23,28), (10,61) |
| Goal Flag | 1 | (3,9) |
| Star Barrel | 1 | (21,27) |
| Steel Keg | 1 | (21,17) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `RockfaceChase_Bonus1` | Bash the Baddies (5) | 20 | 44 x 10 | (14,35) | (41,8) |
| `RockfaceChase_Bonus2` | Collect the Stars (27) | 20 | 20 x 15 | (51,3) | (5,13) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 3 Buzz (vertical), 2 Krimp, 3 Steel Keg.
- Bonus stage 2 holds: no objects besides the coin.

## Differences between versions

- **English prototype to v1.0:** Klasp at (18,15) removed.
- **Bonus stage 1, English prototype to v1.0:** one Buzz moved.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is 雨のロッククライミング ("Rock Climbing in the Rain").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:428b` | `1a:5265` |
| US v1.1 | `10:428b` | `1a:5265` |
| English prototype | `10:428b` | `1a:5266` |
| Japanese prototype | `10:428b` | `1a:5265` |
| Japanese release | `10:428d` | `1a:5265` |

## Notes

- The level uses the rain particle effect.
- The Barrel Cannons from (25,43) to (42,46) pass the Kongs on from one to the next. The last one fires down to the ledge at (42,50). Tested in an emulator.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/19_RockfaceChase.png`.

## See also

- [Rockface Chase](../casual/Rockface_Chase.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
