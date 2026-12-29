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
| US/EU v1.0 | `██████████████████████████████` **100.00%** | 83,828 (15.98%) | 440,460 (84.01%) | 0 (0.00%) | 0 |
| US/EU v1.1 (Rev A) | `██████████████████████████████` **100.00%** | 83,828 (15.98%) | 440,460 (84.01%) | 0 (0.00%) | 0 |
| English prototype | `██████████████████████████████` **100.00%** | 83,762 (15.97%) | 440,526 (84.02%) | 0 (0.00%) | 0 |
| Japanese GB prototype | `██████████████████████████████` **100.00%** | 90,437 (17.24%) | 433,851 (82.75%) | 0 (0.00%) | 0 |
| Japanese GBC release | `██████████████████████████████` **100.00%** | 612,263 (58.38%) | 436,313 (41.61%) | 0 (0.00%) | 0 |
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
