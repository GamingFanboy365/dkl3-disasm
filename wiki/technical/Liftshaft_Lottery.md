# Liftshaft Lottery (technical)

<!-- categories: Technical, Levels, Cape Codswallop -->

**Liftshaft Lottery** is stage `$04` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Liftshaft Lottery](../casual/Liftshaft_Lottery.md).

<!-- infobox -->
| Liftshaft Lottery | |
|---|---|
| World | [Cape Codswallop](Cape_Codswallop.md), map point 8 |
| Level ID | `$04` |
| Header | `LevelHeader_LiftshaftLottery`, `10:407e` |
| Map | `Map_LiftshaftLottery`, `16:688e` |
| Size | 74 x 70 blocks (2368 x 2240 pixels) |
| Tileset | `Mill` |
| Song | `$11`, `SONG_MILL` |
| Flags | `$00` |
| Water line | none |
| Start | (5,69) |
| Checkpoint | (28,23) |
| Deadly depth | `$08E0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (17,65) |
| Letter O | (3,42) |
| Letter N | (64,18) |
| Letter G | (25,13) |
| Bear coin | (2,20), (50,22), (24,36), (2,66) |
| DK coin | (64,12), on Koin's lid |
| Banana bunch | (32,24), carried by a Booty Bird, (65,58), carried by a Booty Bird |
| Single bananas | 155 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Booty Bird | 2 | (32,24), (65,58) |
| Bristles | 6 | (34,13), (18,15), (7,16), (11,16), (10,39), (14,39) |
| Buzz | 9 | (23,23), (51,24), (19,26), (17,29), (7,46), (7,55), (42,56), (58,57), (39,58) |
| Buzz (vertical) | 2 | (21,31), (27,66) |
| Kobble | 6 | (57,30), (59,30), (66,30), (15,67), (17,67), (19,67) |
| Koin | 1 | (64,12) |
| Krusha | 2 | (59,19), (43,34) |
| Re-Koil | 9 | (43,11), (27,14), (14,47), (23,48), (14,57), (19,57), (26,59), (30,59), (60,67) |
| Sneek | 6 | (49,57), (37,66), (43,67), (49,68), (51,68), (53,68) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 3 | (2,8) hidden, (2,11) hidden, (3,45) |
| Bonus Barrel | 3 | (2,5) bonus stage 2; (27,46) bonus stage 1; (69,56) warp room, hidden |
| DK Barrel | 3 | (41,10), (38,27), (7,67) |
| Goal Flag | 1 | (5,22) |
| Mill Platform | 10 | (3,13), (70,15), (2,18), (70,22), (38,26), (70,26), (3,40), (6,48), (7,53), (72,63) |
| Star Barrel | 1 | (28,23) |
| Steel Keg | 2 | (67,13), (69,60) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `LiftshaftLottery_Bonus1` | Collect the Stars (33) | 35 | 18 x 15 | (27,46) | (14,8) |
| `LiftshaftLottery_Bonus2` | Find the Token | 30 | 24 x 15 | (2,5) | (1,2) |
| `LiftshaftLottery_Warp` | Warp room | none | 21 x 7 | (69,56) hidden | none |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 5 Buzz (vertical).
- Bonus stage 2 holds: 1 Buzz, 4 Re-Koil.
- The warp room holds: 1 Exit Trigger, 1 Extra Life Balloon.

## Differences between versions

- **English prototype to v1.0:** letter G moved from (13,14) to (25,13).
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is 命がけのリフト ("Lift at the Risk of Your Life").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:407e` | `16:688e` |
| US v1.1 | `10:407e` | `16:688e` |
| English prototype | `10:407e` | `16:6886` |
| Japanese prototype | `10:407e` | `16:688e` |
| Japanese release | `10:4080` | `16:688e` |

## Notes

- Bonus stage 2 is reached through two invisible Barrel Cannons at (2,11) and (2,8), which fire up.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/04_LiftshaftLottery.png`.

## See also

- [Liftshaft Lottery](../casual/Liftshaft_Lottery.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
