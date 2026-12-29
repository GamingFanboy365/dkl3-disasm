# Donkey Kong Land III disassembly

![Progress](docs/progress.svg)

A work-in-progress disassembly of *Donkey Kong Land III* for the Game Boy, covering five builds from **one shared source**.
Each build is reproduced byte for byte.

| Build | `make` target | SHA-1 of the ROM |
|---|---|---|
| US/EU v1.0 | `us` | `a33f10194b5b228863c04abd0e65c7cc5d73fc3e` |
| US/EU v1.1 (Rev A) | `reva` | `a6ce883727212e1afb45b48431a46cfbc6f7f6ef` |
| English prototype | `proto` | `9d17bc07bd3c48f8bb8a3315faf817d055417f53` |
| Japanese Game Boy prototype | `jpproto` | `af66548c1a96468dae76e61823e9a9fe439c227c` |
| *Donkey Kong GB: Dinky Kong & Dixie Kong* (Japan, Game Boy Color) | `jp` | `55b133b739a5472d477336647cb9ec97b7fa85a2` |

The Japanese prototype calls itself `DONKEYKONGLAND 2` in its header, so dumps of it are often mislabelled as *Donkey Kong Land 2*.

**No ROM is included.** You need your own dumps. See [INSTALL.md](INSTALL.md).

## Progress

<!-- progress -->
| Version | Progress | Written in source | Identified raw data | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|
| US/EU v1.0 | `████████████████████████░░░░░░` **80.32%** | 66,396 (12.66%) | 354,729 (67.65%) | 103,163 (19.67%) | 690 |
| US/EU v1.1 (Rev A) | `████████████████████████░░░░░░` **80.30%** | 66,297 (12.64%) | 354,729 (67.65%) | 103,262 (19.69%) | 690 |
| English prototype | `████████████████████████░░░░░░` **80.31%** | 66,352 (12.65%) | 354,748 (67.66%) | 103,188 (19.68%) | 688 |
| Japanese GB prototype | `███████████████████████░░░░░░░` **79.97%** | 65,887 (12.56%) | 353,400 (67.40%) | 105,001 (20.02%) | 699 |
| Japanese GBC release | `██████████████████████████░░░░` **88.34%** | 541,354 (51.62%) | 385,020 (36.71%) | 122,202 (11.65%) | 705 |
<!-- /progress -->

[PROGRESS.md](PROGRESS.md) explains the columns. Refresh the numbers with `make progress`.

## Layout

| Path | Contents |
|---|---|
| `src/bank_XX.asm` | The game, one file per ROM bank |
| `src/ram.asm` | RAM, HRAM and SRAM symbols |
| `include/` | Version switches, hardware registers, macros |
| `tools/` | ROM setup and progress measurement |

Where builds differ, the source says so with `IF _REVA`, `IF _JAPANESE` and similar blocks, so searching for `IF ` finds
every revisional and regional change. The switches are defined in `include/version.inc`.

Sections sit at fixed addresses and some data still holds unlabelled pointers, so inserting code will not work everywhere yet.
