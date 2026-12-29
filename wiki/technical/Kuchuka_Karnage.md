# Kuchuka Karnage (technical)

<!-- categories: Technical, Levels, The Lost World -->

**Kuchuka Karnage** is stage `$20` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Kuchuka Karnage](../casual/Kuchuka_Karnage.md).

<!-- infobox -->
| Kuchuka Karnage | |
|---|---|
| World | [The Lost World](Lost_World.md), map point 2 |
| Level ID | `$20` |
| Header | `LevelHeader_KuchukaKarnage`, `10:43e9` |
| Map | `Map_KuchukaKarnage`, `1a:6b67` |
| Size | 84 x 41 blocks (2688 x 1312 pixels) |
| Tileset | `Machine` |
| Song | `$0D`, `SONG_MACHINE` |
| Flags | `$00` |
| Water line | none |
| Start | (2,38) |
| Checkpoint | (44,20) |
| Deadly depth | `$0540` pixels |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (36,32) |
| Letter O | (80,23) |
| Letter N | (14,6) |
| Letter G | (71,7) |
| Bear coin | (56,11), (58,11) |
| DK coin | (81,12), on Koin's lid |
| Single bananas | 94 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bazuka | 4 | (2,17), (18,17), (59,30), (77,30) |
| Bristles | 1 | (51,35) |
| Buzz (vertical) | 4 | (55,3), (61,3), (66,3), (64,31) |
| Karbine | 10 | (32,2), (35,2), (39,2), (43,2), (48,2), (20,6), (23,8), (26,8), (29,31), (31,31) |
| Klasp | 4 | (50,15), (57,15), (66,15), (44,32) |
| Kobble | 1 | (15,8) |
| Koin | 1 | (81,12) |
| Krusha | 1 | (58,6) |
| Kuchuka | 2 | (21,37), (13,39) |
| Nik Nak | 1 | (60,13) |
| Re-Koil | 2 | (27,18), (32,18) |
| Sneek | 4 | (69,21), (72,21), (75,21), (38,22) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 12 | (71,5), (5,6), (10,6), (29,8), (77,10), (10,12), (10,16), (47,17) hidden, (69,19), (81,21), (81,29), (26,36) |
| Bonus Barrel | 2 | (5,2) bonus stage 2; (73,35) bonus stage 1 |
| DK Barrel | 2 | (42,20), (7,36) |
| Goal Flag | 1 | (77,12) |
| Mill Platform | 4 | (36,19), (65,31), (68,31), (71,31) |
| Star Barrel | 1 | (44,20) |
| Steel Keg | 1 | (71,10) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `KuchukaKarnage_Bonus1` | Collect the Stars (18) | 20 | 32 x 7 | (73,35) | (29,5) |
| `KuchukaKarnage_Bonus2` | Collect the Stars (13) | 20 | 14 x 27 | (5,2) | (11,6) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 1 Bazuka, 2 Karbine, 1 Kuchuka.
- Bonus stage 2 holds: 1 Animal Barrel, 4 Bazuka, 1 Extra Life Balloon, 1 No Animal Sign.

## Differences between versions

- **English prototype to v1.0:** letters G at (71,7) and O at (80,23) added where the prototype has bananas; N moved to (14,6); a Bazuka removed; a barrel cannon added at (77,10); goal flag and Koin moved.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is クチャカのぎゃくしゅう ("Kuchuka Strikes Back").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:43e9` | `1a:6b67` |
| US v1.1 | `10:43e9` | `1a:6b67` |
| English prototype | `10:43e9` | `1a:6b56` |
| Japanese prototype | `10:43e9` | `1a:6b67` |
| Japanese release | `10:43eb` | `1a:6b67` |

## Notes

- The Barrel Cannon at (47,17), above the Star Barrel, is invisible until it is used. The one at (10,6) can be aimed and is the way to the second bonus stage.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/32_KuchukaKarnage.png`.

## See also

- [Kuchuka Karnage](../casual/Kuchuka_Karnage.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
