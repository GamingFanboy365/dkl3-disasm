# Minky Mischief (technical)

<!-- categories: Technical, Levels, Primate Plains -->

**Minky Mischief** is stage `$0F` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Minky Mischief](../casual/Minky_Mischief.md).

<!-- infobox -->
| Minky Mischief | |
|---|---|
| World | [Primate Plains](Primate_Plains.md), map point 2 |
| Level ID | `$0F` |
| Header | `LevelHeader_MinkyMischief`, `10:420e` |
| Map | `Map_MinkyMischief`, `17:5e56` |
| Size | 78 x 48 blocks (2496 x 1536 pixels) |
| Tileset | `Tree` |
| Song | `$0E`, `SONG_TREE` |
| Flags | `$00` |
| Water line | none |
| Start | (3,46) |
| Checkpoint | (31,35) |
| Deadly depth | `$0620` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (7,9) |
| Letter O | (18,18) |
| Letter N | (46,14) |
| Letter G | (67,36) |
| Bear coin | (42,21) |
| DK coin | (67,11), on Koin's lid |
| Extra life balloon | (59,21) |
| Single bananas | 112 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 2 | (18,20), (58,42) |
| Buzz | 13 | (43,3), (51,3), (51,6), (43,7), (59,8), (59,10), (59,12), (43,14), (47,15), (51,15), (43,21), (59,24), (27,37) |
| Buzz (vertical) | 19 | (47,3), (6,8), (8,9), (42,10), (52,10), (55,15), (55,17), (64,17), (47,20), (64,22), (47,24), (62,28), (26,29), (42,31), (44,31), (36,35), (42,36), (58,38), (44,41) |
| Koin | 1 | (67,11) |
| Minky | 6 | (68,20), (10,24), (66,24), (12,28), (66,28), (12,31) |
| Nid | 3 | (6,38), (68,40), (8,44) |
| Sneek | 4 | (3,18), (6,22), (10,36), (36,44) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 2 | (60,1) Squawks; (39,42) Squawks |
| Barrel Cannon | 3 | (70,10) hidden, (70,13) hidden, (67,44) hidden |
| Bonus Barrel | 2 | (58,2) bonus stage 2; (28,39) bonus stage 1 |
| DK Barrel | 3 | (60,33), (36,38), (4,44) |
| Goal Flag | 1 | (75,16) |
| No Animal Sign | 2 | (27,26), (63,42) |
| Star Barrel | 1 | (31,35) |
| Steel Keg | 1 | (66,10) |
| Vertical Mover | 2 | (67,26), (11,29) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `MinkyMischief_Bonus1` | Collect the Stars (22) | 20 | 13 x 21 | (28,39) | (5,18) |
| `MinkyMischief_Bonus2` | Find the Token | 40 | 25 x 16 | (58,2) | (18,13) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 2 Nid.
- Bonus stage 2 holds: 3 Buzz, 3 Buzz (vertical), 2 Invisible No Animal Sign, 1 No Animal Sign.

## Differences between versions

- **English prototype to v1.0:** Nid at (66,36) and four bananas next to it removed; a Minky moved up one block; 12 blocks.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is ミンキーのいたずら ("Minky's Mischief").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:420e` | `17:5e56` |
| US v1.1 | `10:420e` | `17:5e6f` |
| English prototype | `10:420e` | `17:5e5c` |
| Japanese prototype | `10:420e` | `17:5e6f` |
| Japanese release | `10:4210` | `17:5e6f` |

## Notes

- The "Vertical Mover" is object type `$34`, which moves up and down along a rope and carries the Kongs. Only this level and Simian Shimmy use it.
- The Barrel Cannons at (67,44), (70,13) and (70,10) are invisible. The last two lead to Koin.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/15_MinkyMischief.png`.

## See also

- [Minky Mischief](../casual/Minky_Mischief.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
