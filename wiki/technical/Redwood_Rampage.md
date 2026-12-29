# Redwood Rampage (technical)

<!-- categories: Technical, Levels, Blackforest Plateau -->

**Redwood Rampage** is stage `$10` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Redwood Rampage](../casual/Redwood_Rampage.md).

<!-- infobox -->
| Redwood Rampage | |
|---|---|
| World | [Blackforest Plateau](Blackforest_Plateau.md), map point 8 |
| Level ID | `$10` |
| Header | `LevelHeader_RedwoodRampage`, `10:4227` |
| Map | `Map_RedwoodRampage`, `17:6487` |
| Size | 55 x 39 blocks (1760 x 1248 pixels) |
| Tileset | `Tree` |
| Song | `$0E`, `SONG_TREE` |
| Flags | `$00` |
| Water line | none |
| Start | (3,3) |
| Checkpoint | (31,10) |
| Deadly depth | `$0500` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (4,8) |
| Letter O | (24,6) |
| Letter N | (35,2) |
| Letter G | (41,20) |
| DK coin | (16,10), on Koin's lid |
| Extra life balloon | (9,11), (39,12) |
| Single bananas | 76 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bristles | 2 | (49,7), (17,35) |
| Buzz | 9 | (36,3), (44,9), (40,18), (44,19), (12,22), (44,23), (12,24), (12,30), (12,32) |
| Buzz (vertical) | 10 | (31,3), (8,6), (3,8), (35,11), (43,13), (25,14), (37,14), (19,25), (36,26), (39,27) |
| Koin | 1 | (16,10) |
| Minky | 9 | (29,13), (27,16), (29,18), (5,22), (29,23), (3,24), (27,27), (29,31), (27,34) |
| Nid | 3 | (19,11), (20,15), (7,17) |
| Sneek | 5 | (11,3), (20,19), (8,27), (20,29), (44,29) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (33,4) Squawks |
| Bonus Barrel | 2 | (5,19) bonus stage 1; (41,24) bonus stage 2, hidden |
| DK Barrel | 2 | (8,2), (37,6) |
| Goal Flag | 1 | (52,7) |
| No Animal Sign | 2 | (48,7), (29,11) |
| Star Barrel | 1 | (31,10) |
| Steel Keg | 1 | (15,9) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `RedwoodRampage_Bonus1` | Find the Token | 30 | 14 x 28 | (5,19) | (12,19) |
| `RedwoodRampage_Bonus2` | Bash the Baddies (8) | 40 | 14 x 26 | (41,24) hidden | (12,24) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 8 Minky.
- Bonus stage 2 holds: 3 Buzz, 5 Buzz (vertical), 1 Extra Life Balloon.

## Differences between versions

- **English prototype to v1.0:** Sneek at (36,23) removed; a Buzz moved down one block; 2 blocks.
- **Bonus stage 1, English prototype to v1.0:** one block.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is レッドウッドで大あばれ ("Rampage in the Redwoods").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4227` | `17:6487` |
| US v1.1 | `10:4227` | `17:64a0` |
| English prototype | `10:4227` | `17:6486` |
| Japanese prototype | `10:4227` | `17:64a0` |
| Japanese release | `10:4229` | `17:64a0` |

## Notes

- Bonus stage 2 asks for eight Buzzes but has no Barrel. A Buzz is only defeated by thrown objects and shots, so the stage depends on entering it as Squawks. The animal form is kept in `wCharacterBeforeBonus` when a bonus stage starts.
- The two No Animal Signs enclose the part for Squawks: (29,11) lies before the Animal Barrel, (48,7) before the goal.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/16_RedwoodRampage.png`.

## See also

- [Redwood Rampage](../casual/Redwood_Rampage.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
