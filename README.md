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
| Version | Converted | Written in source | Editable files | Copied from ROM, identified | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|--:|
| US/EU v1.0 | `█████████████████████████░░░░░` **85.06%** | 100,205 (19.11%) | 345,777 (65.95%) | 78,306 (14.93%) | 0 (0.00%) | 0 |
| US/EU v1.1 (Rev A) | `█████████████████████████░░░░░` **85.05%** | 100,205 (19.11%) | 345,716 (65.94%) | 78,367 (14.94%) | 0 (0.00%) | 0 |
| English prototype | `█████████████████████████░░░░░` **85.05%** | 100,139 (19.09%) | 345,771 (65.95%) | 78,378 (14.94%) | 0 (0.00%) | 0 |
| Japanese GB prototype | `█████████████████████████░░░░░` **85.96%** | 106,814 (20.37%) | 343,864 (65.58%) | 73,610 (14.03%) | 0 (0.00%) | 0 |
| Japanese GBC release | `███████████████████████████░░░` **92.28%** | 628,640 (59.95%) | 339,033 (32.33%) | 80,903 (7.71%) | 0 (0.00%) | 0 |
<!-- /progress -->

Every byte is identified, but not everything is converted yet: some labelled data is still copied from your own ROM.

[PROGRESS.md](PROGRESS.md) explains the columns. Refresh the numbers with `make progress`.

## Asset extractor

`make assets` turns your own ROMs into pictures and editable data for all five builds, in `assets/VERSION/`:

| Folder | Contents |
|---|---|
| `levels/` | Every level, boss arena, warp and bonus stage: full map, map with its objects in place (you choose which: enemies, items, barrels...), and JSON with map rows, object groups and header |
| `sprites/` | Every metasprite put together from its tiles as the game draws it: single frames, one sheet per sprite, and the piece layout |
| `metatiles/` | The 32x32 blocks of each tileset, with tile numbers, collision bytes and colour attributes |
| `tiles/` | Tile sheets, fonts and icons |
| `screens/` | Title, menus, world maps, bonus and ending screens, Super Game Boy border |
| `palettes/`, `text/` | Colour tables and all text |
| `sound/` | Every song as a readable note listing and a MIDI file (the instruments are only a rough match), and sound effect listings |

Game Boy levels use their Super Game Boy colours (`--grey` for greys), the Game Boy Color release its own. The files stay
on your computer: git ignores them. See [INSTALL.md](INSTALL.md#extracting-assets).

Those pictures are for viewing. To **change** graphics or maps and build them into a ROM, edit the files in
`data/VERSION/` instead: see [docs/editing_assets.md](docs/editing_assets.md).

## Layout

| Path | Contents |
|---|---|
| `src/bank_XX.asm` | The game, one file per ROM bank |
| `src/ram.asm` | RAM, HRAM and SRAM symbols |
| `data/` | Editable graphics and maps, unpacked from your ROM by `make` (ignored by git) |
| `include/` | Version switches, hardware registers, macros |
| `tools/` | ROM setup, asset extraction and progress measurement |

Where builds differ, the source says so with `IF _REVA`, `IF _JAPANESE` and similar blocks, so searching for `IF ` finds
every revisional and regional change. The switches are defined in `include/version.inc`.

Sections sit at fixed addresses and some data still holds unlabelled pointers, so inserting code will not work everywhere yet.
