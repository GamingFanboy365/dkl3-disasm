# Version differences (technical)

<!-- categories: Technical, Game -->

This page gives an overview of the **differences** between the five builds. Full tables with addresses, item counts and texts are in the document [Differences between the five builds](../../docs/version_differences.md). For players there is [Version differences](../casual/Version_Differences.md).

<!-- infobox -->
| Version differences | |
|---|---|
| Builds | `us`, `reva`, `proto`, `jpproto`, `jp` |
| Order of development | `proto`, `us`, `reva`, `jpproto`, `jp`, as the changes suggest |
| Check script | `tools/check_differences.py` |

## US v1.0 to v1.1

| Change | Address in v1.0 |
|---|---|
| Title picture | `14:55fa`, `1b:7a00` |
| Super Game Boy area of the title starts one row lower | `04:4748` |
| Tundra Blunda three blocks wider | `17:59ff` |
| Snow blocks `$33`, `$3E` solid | `10:6898` |
| Credits: `jp z` became `jp` | `05:6845` |
| Arich's swoop: collision type 2 became 3 | `05:7bc8` |
| Time Attack: hundredths compared correctly | `05:5b1b` |

The Huffman tree in bank `00` was built anew, so nearly all packed tiles have other bytes with the same contents.

## English prototype to US v1.0

- Last gate: the test for 42 DK Coins was added (`02:5d11`, `03:7694`).
- 20 levels and 15 bonus stages edited, among them the missing letters of Tropical Tightropes and Kuchuka Karnage.
- Collision of 32 blocks in the tree, river and factory tilesets.
- Time Attack: 0:46 for the last course, new checksum constant, files are checked when they are chosen.
- Small fixes in the bonus stage code, in Squawks's egg, in erasing files and in the completion percentage.
- The code of banks `02` and `05` is shifted by some bytes. In bank `02` prototype addresses are mostly `$12` lower.

## US v1.1 to the Japanese prototype

- Text is moved to bank `1f` with a new printer at `1f:5600`. See [Text format](Text_Format.md).
- `AnimateWorldMap` became an empty routine. Its tiles are still in bank `1f`.
- New credit routines, `RunCastRoll_JP` and `RunStaffRoll_JP`.
- All 120 stages decode to the same data as in v1.1.

## Japanese prototype to the Japanese release

- Color data in banks `20` to `24`, double speed, MBC5. See [Donkey Kong GB](Donkey_Kong_GB.md).
- Bank `04` is empty; the Super Game Boy code is gone.
- `KaosCheckHit` and the Lost World gate are corrected.
- Eleven texts reworded.

## Comparing builds yourself

`python3 tools/check_differences.py --list proto us` prints every difference between the stages of two builds. The symbol files in `build/` show where a label moved.

## See also

- [Version differences](../casual/Version_Differences.md)
- [Donkey Kong Land III](Donkey_Kong_Land_III.md)
