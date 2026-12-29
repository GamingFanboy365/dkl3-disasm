# Donkey Kong Land III disassembly

![Progress](docs/progress.svg)

A disassembly of *Donkey Kong Land III* for the Game Boy, covering five builds from **one shared source**.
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
| Version | Converted | Written in source | Editable files | Leftover bytes | Copied from ROM, identified | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|--:|--:|
| US/EU v1.0 | `██████████████████████████████` **100.00%** | 117,835 (22.47%) | 363,345 (69.30%) | 43,108 (8.22%) | 0 (0.00%) | 0 (0.00%) | 0 |
| US/EU v1.1 (Rev A) | `██████████████████████████████` **100.00%** | 117,835 (22.47%) | 363,284 (69.29%) | 43,169 (8.23%) | 0 (0.00%) | 0 (0.00%) | 0 |
| English prototype | `██████████████████████████████` **100.00%** | 117,721 (22.45%) | 363,339 (69.30%) | 43,228 (8.24%) | 0 (0.00%) | 0 (0.00%) | 0 |
| Japanese GB prototype | `██████████████████████████████` **100.00%** | 118,106 (22.52%) | 367,240 (70.04%) | 38,942 (7.42%) | 0 (0.00%) | 0 (0.00%) | 0 |
| Japanese GBC release | `██████████████████████████████` **100.00%** | 654,786 (62.44%) | 391,589 (37.34%) | 2,201 (0.20%) | 0 (0.00%) | 0 (0.00%) | 0 |
<!-- /progress -->

**Converted** counts bytes that are written out in the source or built from a file you can edit, plus leftover bytes: random memory
contents between the real data, which mean nothing and are copied from your own ROM.

[PROGRESS.md](PROGRESS.md) explains the columns. Refresh the numbers with `make progress`.

## Documentation

- [Differences between the five builds](docs/version_differences.md): revisions, prototypes and the Japanese versions
- [Unused content](docs/unused_content.md): what is in the ROM but never seen in play
- [Bugs, cheat codes and hidden details](docs/bugs_and_quirks.md)
- [Editing graphics and maps](docs/editing_assets.md)

## Wiki

[wiki/](wiki/README.md) has articles about the game, its levels, characters, enemies, items and modes. Each subject has a players'
article and a technical one, in Markdown and in MediaWiki markup.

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
| `tools/` | ROM setup, asset extraction, progress measurement and the wiki converter |
| `docs/`, `wiki/` | Documents about the ROMs, and the wiki |

Where builds differ, the source says so with `IF _REVA`, `IF _JAPANESE` and similar blocks, so searching for `IF ` finds
every revisional and regional change. The switches are defined in `include/version.inc`.

Every bank is a section at a fixed address, and a few pointers may still be plain numbers, so code that is moved or resized needs testing.
