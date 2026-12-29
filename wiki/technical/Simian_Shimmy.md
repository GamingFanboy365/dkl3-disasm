# Simian Shimmy (technical)

<!-- categories: Technical, Levels, Great Ape Lakes -->

**Simian Shimmy** is stage `$11` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Simian Shimmy](../casual/Simian_Shimmy.md).

<!-- infobox -->
| Simian Shimmy | |
|---|---|
| World | [Great Ape Lakes](Great_Ape_Lakes.md), map point 7 |
| Level ID | `$11` |
| Header | `LevelHeader_SimianShimmy`, `10:4240` |
| Map | `Map_SimianShimmy`, `18:6fa2` |
| Size | 65 x 34 blocks (2080 x 1088 pixels) |
| Tileset | `Tree` |
| Song | `$0E`, `SONG_TREE` |
| Flags | `$08` |
| Water line | none |
| Start | (62,32) |
| Checkpoint | (26,31) |
| Deadly depth | `$0460` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (59,3) |
| Letter O | (33,26), carried by a Booty Bird |
| Letter N | (37,2) |
| Letter G | (11,5) |
| Bear coin | (43,26) |
| DK coin | (22,17), on Koin's lid |
| Single bananas | 77 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Booty Bird | 1 | (33,26) |
| Bristles | 3 | (29,4), (53,6), (9,12) |
| Buzz | 1 | (30,28) |
| Buzz (vertical) | 4 | (34,9), (13,13), (41,15), (43,19) |
| Koin | 1 | (22,17) |
| Minky | 11 | (21,6), (23,9), (29,14), (7,15), (7,17), (31,18), (5,21), (5,24), (47,26), (7,27), (45,30) |
| Nid | 2 | (53,14), (55,16) |
| Nik Nak | 1 | (17,12) |
| Sneek | 14 | (6,4), (39,6), (46,6), (55,10), (47,11), (45,16), (13,20), (26,24), (42,26), (23,28), (5,32), (22,32), (38,32), (54,32) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 6 | (59,10), (59,14) hidden, (21,17), (59,18) hidden, (59,21) hidden, (33,23) |
| Bonus Barrel | 2 | (17,4) bonus stage 2; (35,16) bonus stage 1 |
| DK Barrel | 2 | (22,23), (57,27) |
| Goal Flag | 1 | (2,4) |
| Star Barrel | 1 | (26,31) |
| Steel Keg | 1 | (17,14) |
| Vertical Mover | 2 | (30,17), (6,23) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `SimianShimmy_Bonus1` | Collect the Stars (27) | 20 | 16 x 16 | (35,16) | (15,13) |
| `SimianShimmy_Bonus2` | Find the Token | 40 | 23 x 17 | (17,4) | (17,7) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 2 Nid.
- Bonus stage 2 holds: 4 Buzz, 1 Sneek.

## Differences between versions

- **English prototype to v1.0:** bonus barrel moved from (19,4) to (17,4); Minky at (31,15) removed, another moved down two blocks; one banana fewer.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is 木のぼり大さくせん ("The Great Tree-Climbing Plan").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4240` | `18:6fa2` |
| US v1.1 | `10:4240` | `18:6fa2` |
| English prototype | `10:4240` | `18:6fcc` |
| Japanese prototype | `10:4240` | `18:6fa2` |
| Japanese release | `10:4242` | `18:6fa2` |

## Notes

- Bit 3 of the header flags is set, so the Kongs start facing left. The level runs from right to left.
- The cannons at (59,21), (59,18) and (59,14) are hidden, the one at (59,10) is drawn. All four fire up, toward the letter K at (59,3). Tested in an emulator.
- The letter O is not placed as an item. The Booty Bird at (33,26) carries it.
- The two "Vertical Mover" objects at (30,17) and (6,23) look like barrels that slide on a rope. In the code they are left out of the touch test with the player, but defeat enemies that they meet.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/17_SimianShimmy.png`.

## See also

- [Simian Shimmy](../casual/Simian_Shimmy.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
