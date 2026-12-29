# Donkey Kong GB: Dinky Kong & Dixie Kong (technical)

<!-- categories: Technical, Game -->

The Japanese release is the only Game Boy Color build in the source. It is built with `make jp` and marked with `_JP`. For the game, see [Donkey Kong GB](../casual/Donkey_Kong_GB.md).

<!-- infobox -->
| Donkey Kong GB | |
|---|---|
| Header title | `DONKEY KONG`, code `AD3J` |
| Color flag | `$C0`, Game Boy Color only |
| ROM size | 1 MiB, 64 banks, `25`-`3f` empty |
| Mapper | MBC5 with battery (`$1B`) |
| Save RAM | 8 KiB |
| Super Game Boy flag | `$00` |
| Processor speed | Double |

## Added banks

| Bank | Contents |
|---|---|
| `20`, `21` | Color attributes of all metatiles, tileset palettes, screen palettes |
| `22` | Attribute maps of the screens, status bar attributes, `EnableDoubleSpeed` (`22:777a`) |
| `23` | Title screen (code at `23:6ceb`) and the notice for older systems, `ShowGBCOnlyScreen` (`23:6c47`) |
| `24` | Logo screen (code at `24:5845`) |

Bank `04`, which holds the Super Game Boy code elsewhere, is empty. The kana font and the text printer sit in bank `1f` from `1f:5600`.

## Color

- The level data has a ninth table, `LevelPalettePointers` (`10:4b39`). It gives each tileset an attribute table and 64 bytes of background palettes. See [Tileset format](Tileset_Format.md).
- Every sprite has one of eight object palettes, `SpritePaletteTable` at `06:7ea0`. The palettes themselves are at `06:7e60`.
- 36 layouts for full screens are paired with palettes in bank `21`. 17 of them are unused. See [Unused content](Unused_Content.md).
- Fades cut to a white palette, because the monochrome palette registers have no effect in color mode.

More on this is in [Color and palettes](Color_and_Palettes.md).

## Changes in memory

Most variables have the same place as in the English builds. Two shifts matter when reading addresses:

- In high memory, `hSaveFileOffset` and the variables after it are one byte lower. The level number, for example, is at `$FFA5` instead of `$FFA6`.
- In work memory, some variables from `$C5C1` on are one byte higher.

`src/ram.asm` defines each name for every build.

## Code changes

- `RunCatchUpFrame` starts to catch up from screen line `$08` instead of `$20`.
- `KaosCheckHit` (`05:7378`) ignores values of 3 and more.
- `InitPlaySession` (`05:69ee`) clears the flags of the Lost World gate.
- The credits use separate routines for cast and staff.

The [version differences](../../docs/version_differences.md) document has all of them with addresses.

## Differences to the Japanese prototype

The prototype (`jpproto`) runs on the original Game Boy, has Super Game Boy support and the title "DONKEY KONG LAND 2". Its text system is the same. Its old title picture is still in the release: tiles at `14:52b1`, layout at `1b:79ff`, palettes at `21:593b`.

## See also

- [Donkey Kong GB](../casual/Donkey_Kong_GB.md)
- [Version differences](Version_Differences.md)
