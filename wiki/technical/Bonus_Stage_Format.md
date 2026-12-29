# Bonus stage format (technical)

<!-- categories: Technical, Formats, Places and modes -->

A **bonus stage** uses the same maps, tilesets and object records as a level, but a shorter header with the rules of the stage. How the stages work in play is on [Bonus stage](Bonus_Stage.md).

<!-- infobox -->
| Bonus stage format | |
|---|---|
| Headers | `BonusHeaderPointers`, `10:447f`, 78 addresses |
| Object layouts | `BonusObjectLayoutPointers`, `10:4bcd` |
| Rules loader | `LoadBonusRules`, `00:31df` |
| Header size | 14 bytes |
| Numbers | `$00`-`$47` bonus stages, `$48`-`$4D` warp rooms |

## Header

| Offset | Size | Contents |
|--:|--:|---|
| 0 | 1 | Map number |
| 1 | 1 | Tileset |
| 2 | 1 | Object layout, in the table for bonus stages |
| 3 | 1 | Flags, as in a [level header](Level_Format.md) |
| 4 | 1 | Song, always `$F3` |
| 5 | 1 | Water row, `$FF` for none |
| 6 | 1 | Particles, `$FF` for none |
| 7 | 1 | Type: 0 Find the Token, 1 Collect the Stars, 2 Bash the Baddies, 3 warp room |
| 8 | 1 | Time limit in **BCD**, in units of 64 frames |
| 9 | 1 | Stars or baddies in **BCD** |
| 10 | 2 | Start x, y in blocks |
| 12 | 2 | Pixel row below which the player falls out, high byte first |

BCD means that the two hexadecimal digits are the decimal digits. `$42` stands for 42, not for 66. To convert a value v, compute (v / 16) x 10 + (v mod 16).

Example, the second stage of Red Wharf at `10:4599`: type 1, time `$15` (15), count `$15` (15 stars), start (2,7), bottom `$01A0`.

The song number is `$F3` because the loader always adds `$14` to it here. The sum wraps around to `$07`.

## Two headers with extra bytes

The headers of Ford Knocks 1 (`10:45a7`) and 2 (`10:45b7`) are 16 bytes long. The loader still reads bytes 12 and 13, which gives a bottom of `$0207` and `$0204`. See [Glitches](Glitches.md).

## Map and objects

Everything else is read as on the page [Level format](Level_Format.md). Two things have another meaning:

- A record of collectibles stands for stars in a stage of type 1. The number of stars in the map always equals the count in the header.
- Object `$10` (`OBJ_BONUS_STAGE_COIN`) is the prize. It stays hidden while the count is not 0.

## Tools

`python3 tools/extract_assets.py --only levels us` writes the stages to `levels/bonus/`. The JSON files give time and count as normal decimal numbers.

## Differences between versions

The format is the same in all builds. In the Japanese release the table and headers lie two bytes further.

## See also

- [Bonus stage](Bonus_Stage.md)
- [Level format](Level_Format.md)
