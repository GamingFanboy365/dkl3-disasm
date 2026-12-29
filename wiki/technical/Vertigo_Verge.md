# Vertigo Verge (technical)

<!-- categories: Technical, Levels, Blackforest Plateau -->

**Vertigo Verge** is stage `$12` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Vertigo Verge](../casual/Vertigo_Verge.md).

<!-- infobox -->
| Vertigo Verge | |
|---|---|
| World | [Blackforest Plateau](Blackforest_Plateau.md), map point 2 |
| Level ID | `$12` |
| Header | `LevelHeader_VertigoVerge`, `10:4272` |
| Map | `Map_VertigoVerge`, `1a:4d38` |
| Size | 38 x 99 blocks (1216 x 3168 pixels) |
| Tileset | `Cliff` |
| Song | `$0F`, `SONG_CLIFF` |
| Flags | `$00` |
| Water line | none |
| Start | (2,5) |
| Checkpoint | (9,60) |
| Deadly depth | `$0C60` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (23,27) |
| Letter O | (11,44) |
| Letter N | (14,74) |
| Letter G | (15,80) |
| Bear coin | (30,24) |
| DK coin | (22,68), on Koin's lid |
| Single bananas | 137 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Buzz | 2 | (16,61), (9,80) |
| Buzz (vertical) | 8 | (9,8), (10,12), (11,34), (16,34), (21,34), (18,44), (15,69), (35,71) |
| Klasp | 6 | (33,14), (32,18), (33,21), (35,79), (13,87), (17,87) |
| Kobble | 7 | (25,13), (27,13), (13,17), (15,17), (24,75), (13,81), (17,81) |
| Koin | 1 | (22,68) |
| Krumple | 6 | (14,39), (22,39), (8,51), (12,51), (16,51), (25,97) |
| Krusha | 2 | (20,75), (32,85) |
| Sneek | 7 | (10,38), (26,41), (10,43), (4,55), (4,59), (18,91), (18,95) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Bonus Barrel | 2 | (10,34) bonus stage 1; (10,96) bonus stage 2 |
| DK Barrel | 2 | (9,5), (15,60) |
| Goal Flag | 1 | (32,97) |
| Star Barrel | 1 | (9,60) |
| Steel Keg | 2 | (27,43), (16,64) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `VertigoVerge_Bonus1` | Collect the Stars (11) | 30 | 14 x 11 | (10,34) | (11,9) |
| `VertigoVerge_Bonus2` | Find the Token | 20 | 20 x 17 | (10,96) | (3,15) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 3 Klasp.
- Bonus stage 2 holds: 4 Buzz, 2 Klasp, 1 Sneek.

## Differences between versions

- **Bonus stage 1, English prototype to v1.0:** one of four Klasps removed, one moved; bonus coin moved.
- **Bonus stage 2, English prototype to v1.0:** bonus coin moved one block; one block redrawn.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is クラクラがけっぷち ("Dizzy Cliff Edge").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4272` | `1a:4d38` |
| US v1.1 | `10:4272` | `1a:4d38` |
| English prototype | `10:4272` | `1a:4d39` |
| Japanese prototype | `10:4272` | `1a:4d38` |
| Japanese release | `10:4274` | `1a:4d38` |

## Notes

- The level uses the rain particle effect.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/18_VertigoVerge.png`.

## See also

- [Vertigo Verge](../casual/Vertigo_Verge.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
