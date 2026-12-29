# Jetty Jitters (technical)

<!-- categories: Technical, Levels, Primate Plains -->

**Jetty Jitters** is stage `$0E` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Jetty Jitters](../casual/Jetty_Jitters.md).

<!-- infobox -->
| Jetty Jitters | |
|---|---|
| World | [Primate Plains](Primate_Plains.md), map point 3 |
| Level ID | `$0E` |
| Header | `LevelHeader_JettyJitters`, `10:4146` |
| Map | `Map_JettyJitters`, `17:4975` |
| Size | 208 x 12 blocks (6656 x 384 pixels) |
| Tileset | `Stilt` |
| Song | `$0B`, `SONG_STILT` |
| Flags | `$00` |
| Water line | row 8 |
| Start | (8,5) |
| Checkpoint | (101,4) |
| Deadly depth | `$01C0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (41,4) |
| Letter O | (93,6) |
| Letter N | (124,2) |
| Letter G | (166,6) |
| Bear coin | (120,2), (121,2), (7,9) |
| DK coin | (4,4), on Koin's lid |
| Extra life balloon | (3,7) (hidden) |
| Banana bunch | (96,5) |
| Single bananas | 82 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Klasp | 12 | (164,2), (82,3), (126,3), (176,4), (180,4), (43,5), (118,5), (132,5), (34,6), (50,6), (110,6), (124,7) |
| Kobble | 9 | (143,4), (153,6), (157,6), (60,7), (62,7), (64,7), (139,7), (141,7), (197,7) |
| Koco | 1 | (121,9) |
| Koin | 1 | (4,4) |
| Lurchin | 12 | (30,9), (35,9), (40,9), (43,9), (46,9), (50,9), (114,9), (177,9), (33,10), (42,10), (118,10), (130,10) |
| Sneek | 7 | (72,5), (189,5), (90,6), (187,6), (24,7), (164,7), (171,7) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 1 | (146,2) |
| Bonus Barrel | 2 | (149,0) bonus stage 1; (81,8) bonus stage 2 |
| DK Barrel | 3 | (154,2), (9,4), (111,4) |
| Goal Flag | 1 | (207,5) |
| Star Barrel | 1 | (101,4) |
| Steel Keg | 1 | (17,7) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `JettyJitters_Bonus1` | Find the Token | 20 | 34 x 11 | (149,0) | (23,2) |
| `JettyJitters_Bonus2` | Collect the Stars (63) | 40 | 33 x 13 | (81,8) | (7,7) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 2 Booty Bird, 2 Buzz, 1 Krumple.
- Bonus stage 2 holds: no objects besides the coin.

## Differences between versions

- **Bonus stage 2, English prototype to v1.0:** nine stars moved three blocks left.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is クラスプロープ ("Klasp Rope").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4146` | `17:4975` |
| US v1.1 | `10:4146` | `17:4975` |
| English prototype | `10:4146` | `17:497a` |
| Japanese prototype | `10:4146` | `17:4975` |
| Japanese release | `10:4148` | `17:4975` |

## Notes

- The extra life balloon at (3,7) is invisible (bit 7 of its first argument).

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/14_JettyJitters.png`.

## See also

- [Jetty Jitters](../casual/Jetty_Jitters.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
