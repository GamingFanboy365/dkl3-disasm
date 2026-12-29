# Donkey Kong Land III (technical)

<!-- categories: Technical, Game -->

The ROM of *Donkey Kong Land III* exists in four Game Boy builds and one Game Boy Color build. This page describes how they are made up and where to read on. For the game itself, see [Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md).

<!-- infobox -->
| Donkey Kong Land III | |
|---|---|
| Title in the header | `DONKEYKONGLAND 3` |
| ROM size | 512 KiB, 32 banks |
| Mapper | MBC1 with battery (`$03`) |
| Save RAM | 8 KiB |
| Super Game Boy flag | `$03`, set |
| Entry point | `Start`, `00:0150` |
| First routine after a cold start | `ColdBootInit`, `00:37a3` |

## The five builds

| Build | `make` target | Header title | Version byte | SHA-1 |
|---|---|---|--:|---|
| US v1.0 | `us` | `DONKEYKONGLAND 3` | 0 | `a33f10194b5b228863c04abd0e65c7cc5d73fc3e` |
| US v1.1 | `reva` | `DONKEYKONGLAND 3` | 1 | `a6ce883727212e1afb45b48431a46cfbc6f7f6ef` |
| English prototype | `proto` | `DONKEYKONGLAND 3` | 0 | `9d17bc07bd3c48f8bb8a3315faf817d055417f53` |
| Japanese prototype | `jpproto` | `DONKEYKONGLAND 2` | 0 | `af66548c1a96468dae76e61823e9a9fe439c227c` |
| Japanese release | `jp` | `DONKEY KONG`, code `AD3J` | 0 | `55b133b739a5472d477336647cb9ec97b7fa85a2` |

The Japanese release is described in [Donkey Kong GB](Donkey_Kong_GB.md). All builds come from one source. Differences are wrapped in `IF _US`, `_REVA`, `_PROTO`, `_JPPROTO` and `_JP`; `_ENGLISH` and `_JAPANESE` stand for the two language groups.

No build holds a build date in readable form. The only years are those on the copyright screen: 1995-1997, and 1997, 2000 in the Japanese release.

## Contents of the ROM

| Part | Banks | Page |
|---|---|---|
| Core code, unpacking, collision | `00` | [Main loop](Main_Loop.md), [Compression](Compression.md), [Collision](Collision.md) |
| Sound | `01` | [Sound engine](Sound_Engine.md) |
| Player states, map, shops | `02` | [Player engine](Player_Engine.md) |
| Object behavior | `03` | [Object system](Object_System.md) |
| Super Game Boy | `04` | [Super Game Boy](Super_Game_Boy.md) |
| Status bar, camera, bosses, credits | `05` | |
| Sprites | `06`-`0f`, `19`, `1d`, `1e` | [Metasprite format](Metasprite_Format.md) |
| Level data | `10`-`13`, `15`-`18`, `1a` | [Level format](Level_Format.md), [Tileset format](Tileset_Format.md) |
| Screens and maps | `14`, `1b`, `1c` | |
| Tables, fonts, status bar tiles | `1f` | [Text format](Text_Format.md) |

The [ROM map](ROM_Map.md) lists every bank, the [RAM map](RAM_Map.md) the variables.

## Numbers

| Item | Count |
|---|--:|
| Stages with a level header | 42 (36 levels, 6 boss stages) |
| Stages with a bonus header | 78 (72 bonus stages, 6 warp rooms) |
| Tilesets | 12 |
| Object definitions | 88 |
| Object types | 87 |
| Sprite table entries | 137 |
| Songs in the table | 43, and `$2F` read past its end |
| Numbered sound effects | 41 |

## See also

- [Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)
- [Version differences](Version_Differences.md)
- [Editing graphics and maps](../../docs/editing_assets.md)
