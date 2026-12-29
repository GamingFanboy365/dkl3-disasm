# Seabed Shanty (technical)

<!-- categories: Technical, Levels, Cape Codswallop -->

**Seabed Shanty** is stage `$00` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Seabed Shanty](../casual/Seabed_Shanty.md).

<!-- infobox -->
| Seabed Shanty | |
|---|---|
| World | [Cape Codswallop](Cape_Codswallop.md), map point 2 |
| Level ID | `$00` |
| Header | `LevelHeader_SeabedShanty`, `10:41aa` |
| Map | `Map_SeabedShanty`, `16:4001` |
| Size | 71 x 71 blocks (2272 x 2272 pixels) |
| Tileset | `Coral` |
| Song | `$10`, `SONG_CORAL` |
| Flags | `$00` |
| Water line | none |
| Start | (4,2) |
| Checkpoint | (16,37) |
| Deadly depth | `$0900` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (14,13) |
| Letter O | (22,35) |
| Letter N | (16,57) |
| Letter G | (66,35) |
| Bear coin | (61,10), (4,16), (55,18), (53,27), (32,28), (67,38) |
| DK coin | (66,23) |
| Extra life balloon | (16,10) (hidden), (67,19) (hidden), (5,42) (hidden) |
| Single bananas | 214 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bounty Bass | 7 | (42,22), (68,28), (63,29), (26,34), (31,35), (11,57), (52,62) |
| Koco | 17 | (11,2), (14,7), (10,15), (5,16), (8,20), (35,22), (9,24), (23,24), (13,26), (22,26), (8,37), (11,38), (7,44), (55,48), (10,49), (56,51), (18,66) |
| Lurchin | 18 | (9,8), (6,9), (50,33), (58,33), (56,34), (61,34), (53,35), (60,42), (55,45), (59,46), (41,55), (44,55), (46,55), (39,58), (36,60), (34,63), (14,65), (12,66) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 2 | (4,9) Enguarde; (42,34) Enguarde |
| Barrel Cannon | 7 | (52,1) hidden, (56,1) hidden, (50,4) hidden, (52,4) hidden, (40,24), (47,55) hidden, (50,55) hidden |
| Bazza Spawner | 8 | (23,3), (39,3), (22,4), (21,12), (51,14), (26,20), (45,39), (40,43) |
| Bonus Barrel | 3 | (24,3) warp room, hidden; (9,66) bonus stage 1; (49,68) bonus stage 2 |
| DK Barrel | 7 | (12,5), (48,11), (45,27), (10,42), (45,49), (54,58), (24,67) |
| Goal Flag | 1 | (69,58) |
| No Animal Sign | 2 | (39,22), (21,68) |
| Star Barrel | 1 | (16,37) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `SeabedShanty_Bonus1` | Bash the Baddies (5) | 30 | 21 x 14 | (9,66) | (11,11) |
| `SeabedShanty_Bonus2` | Collect the Stars (42) | 30 | 24 x 14 | (49,68) | (11,11) |
| `SeabedShanty_Warp` | Warp room | none | 21 x 7 | (24,3) hidden | none |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Animal Barrel, 2 Bounty Bass, 3 Koco.
- Bonus stage 2 holds: no objects besides the coin.
- The warp room holds: 3 Exit Trigger, 1 Invisible No Animal Sign, 1 No Animal Sign.

## Differences between versions

- **English prototype to v1.0:** three barrel cannons moved: (49,55) to (50,55), and the pair (52,55), (53,4) replaced by (52,1), (52,4); 23 blocks redrawn around them.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is バッザーの湖 ("Bazza's Lake").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:41aa` | `16:4001` |
| US v1.1 | `10:41aa` | `16:4001` |
| English prototype | `10:41aa` | `16:4001` |
| Japanese prototype | `10:41aa` | `16:4001` |
| Japanese release | `10:41ac` | `16:4001` |

## Notes

- Six Barrel Cannons are invisible (bit 7 of the first argument): the four that lead into the hidden area, starting at (50,4), and the two of the shortcut at (47,55) and (50,55). `BarrelCannonInit` sets the same object flag that hides a Bonus Barrel, and it is cleared when a Kong enters.
- The hidden area lies between columns 51 and 67. It holds three of the six Bear Coins and an extra life balloon. The cannon at (40,24) leads out of it.
- All three extra life balloons are invisible as well (bit 7 of their first argument).
- The DK Coin lies in the open. There is no Koin object.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/00_SeabedShanty.png`.

## See also

- [Seabed Shanty](../casual/Seabed_Shanty.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
