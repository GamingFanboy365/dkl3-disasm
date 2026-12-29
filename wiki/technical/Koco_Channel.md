# Koco Channel (technical)

<!-- categories: Technical, Levels, Cape Codswallop -->

**Koco Channel** is stage `$06` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Koco Channel](../casual/Koco_Channel.md).

<!-- infobox -->
| Koco Channel | |
|---|---|
| World | [Cape Codswallop](Cape_Codswallop.md), map point 7 |
| Level ID | `$06` |
| Header | `LevelHeader_KocoChannel`, `10:415f` |
| Map | `Map_KocoChannel`, `1a:625f` |
| Size | 162 x 13 blocks (5184 x 416 pixels) |
| Tileset | `River` |
| Song | `$0C`, `SONG_RIVER` |
| Flags | `$00` |
| Water line | row 8 |
| Start | (2,7) |
| Checkpoint | (77,10) |
| Deadly depth | `$01C0` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (12,5) |
| Letter O | (50,5) |
| Letter N | (96,2), carried by a Booty Bird |
| Letter G | (147,6) |
| Bear coin | (74,6), (9,11), (121,11) |
| DK coin | (24,3), on Koin's lid |
| Extra life balloon | (63,2) (hidden), (119,11) (hidden), (123,11) |
| Banana bunch | (3,6) |
| Single bananas | 80 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Booty Bird | 1 | (96,2) |
| Koco | 16 | (149,9), (9,10), (38,10), (57,10), (72,10), (83,10), (127,10), (133,10), (145,10), (152,10), (30,11), (68,11), (88,11), (125,11), (137,11), (141,11) |
| Koin | 1 | (24,3) |
| Krimp | 2 | (120,3), (128,5) |
| Nik Nak | 4 | (105,2), (16,3), (14,5), (62,5) |
| Sneek | 6 | (114,2), (85,3), (34,6), (49,6), (51,6), (104,6) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Animal Barrel | 1 | (91,6) Squitter |
| Barrel Cannon | 1 | (78,5) |
| Bonus Barrel | 3 | (12,2) warp room, hidden; (70,3) bonus stage 1; (129,11) bonus stage 2 |
| DK Barrel | 3 | (27,1), (25,10), (96,10) |
| Goal Flag | 1 | (161,5) |
| Invisible No Animal Sign | 2 | (132,2), (132,4) |
| No Animal Sign | 2 | (71,3), (132,6) |
| Star Barrel | 1 | (77,10) |
| Steel Keg | 1 | (20,2) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `KocoChannel_Bonus1` | Find the Token | 20 | 41 x 12 | (70,3) | (40,4) |
| `KocoChannel_Bonus2` | Collect the Stars (30) | 35 | 30 x 10 | (129,11) | (29,2) |
| `KocoChannel_Warp` | Warp room | none | 12 x 6 | (12,2) hidden | none |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Animal Barrel, 1 Invisible No Animal Sign, 7 Koco, 1 No Animal Sign, 2 Re-Koil.
- Bonus stage 2 holds: no objects besides the coin.
- The warp room holds: 1 DK Barrel, 1 Exit Trigger.

## Differences between versions

- The map and its objects are the same in all five builds.
- The Japanese name is ココのすいろ ("Koco's Waterway").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:415f` | `1a:625f` |
| US v1.1 | `10:415f` | `1a:625f` |
| English prototype | `10:415f` | `1a:6259` |
| Japanese prototype | `10:415f` | `1a:625f` |
| Japanese release | `10:4161` | `1a:625f` |

## Notes

- The letter N is not placed as a letter object. The Booty Bird at (96,2) carries it.
- Two invisible No Animal Signs at (132,4) and (132,2) are stacked above the visible one at (132,6).
- The extra life balloons at (63,2) and (119,11) are invisible (bit 7 of their first argument). The one at (123,11) is not.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/06_KocoChannel.png`.

## See also

- [Koco Channel](../casual/Koco_Channel.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
