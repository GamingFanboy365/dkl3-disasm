# Text format (technical)

<!-- categories: Technical, Formats -->

**Text** is stored in two ways: as plain ASCII in the English builds, and as numbers of characters from a kana font in the Japanese ones.

<!-- infobox -->
| Text format | |
|---|---|
| Converter, English | `ConvertText`, `00:0684` |
| Character table | `TextCharMap`, `00:06aa` |
| Fonts, English | From `1f:4bf4` |
| Printer, Japanese | `TypeTextChar_JP`, `1f:5600` |
| Font, Japanese release | `JapaneseFont`, `1f:6700`, 212 characters |
| Python | `tools/dkl3/text.py` |

## English builds

A text is a number of lines, each ended by `$FF`. Texts in dialogue begin with a byte that gives the number of lines; it is always below `$20`, so it cannot be mistaken for a letter. Names of levels have no such byte and always two lines.

```
Name_SheepyShop   02:692e   "  SHEEPY" $FF "   SHOP" $FF
TextSellTeleport  02:78d8   $03 "  5 COINS WILL BUY" $FF "YOU A TEST DRIVE IN" $FF " MY NEW TELEPORT..." $FF
```

`ConvertText` turns each character into a tile number. It looks up the ASCII code minus `$20` in `TextCharMap` and adds the number of the first font tile, which the caller gives in C.

| Characters | Value in the table |
|---|---|
| `A`-`Z` | `$00`-`$19` |
| `0`-`9` | `$1A`-`$23` |
| `/` `!` `%` `'` `,` `.` `-` | `$24` `$25` `$26` `$27` `$28` `$29` `$2A` |
| `:` `;` `?` `@` `_` | `$2B` `$2C` `$2D` `$2E` `$2F` |
| Space and all others | `$FF`: leave the tile as it is |
| `#` | `$FE`: write tile 0, which is empty |

There are only capital letters. `@` stands for the copyright sign.

The font is not packed: letters at `1f:4bf4`, digits at `1f:4d94`, punctuation at `1f:4e34`. `LoadLetterTiles` (`00:3724`) and `LoadPunctuationTiles` (`00:3754`) copy it to where a screen needs it.

Level names are in bank `02` from `02:692e`, shop texts after them, K. Rool's texts in bank `03`, and the credits in bank `05` with their own [script](Credits.md).

## Japanese builds

Each text brings a list of the characters it uses, so that only those are copied to VRAM. All texts are in bank `1f` from `1f:5c26`, names from `1f:5804`.

**Dialogue and names:**

| Part | Contents |
|---|---|
| Layout | One byte per character: its position in the list below. `$FF` begins a new line |
| `$FE` | End of the layout |
| List | Numbers of the characters in the font, each once |
| `$FF` | End |

```
Name_SheepyShop   1f:5804   00 01 02 03 04 05 06 FF FE  48 57 0A 2C 17 04 8A FF
```

This is クマさんのお店: seven different characters, used in order.

**Whole menus**, such as the course list, turn this around. First comes the list of characters, ended by `$FF`. Then follow rows of finished tile numbers, separated by `$FF` and ended by `$FE`.

A character n is the 16-byte tile at font + 16 x n. `GLYPHS` in `tools/dkl3/text.py` tells which character each number means. Two of them, 209 and 210, could not be read as letters.

`TypeTextChar_JP` shows one character at a time, `DrawWholeText_JP` (`1f:56e8`) a whole text at once.

## Pictures with text

The headings of the file select screen in the Japanese builds, the logos and the pictures before bonus stages are tiles, not text.

## Tools

`python3 tools/extract_assets.py --only text us jp` writes all texts to `text/text.txt`. For some short English records in the middle of code, such as `Text_GameCompleted`, the file goes on into program bytes after the last `$FF` of the text.

## Differences between versions

- Five English texts differ between the prototype and US v1.0.
- Eleven Japanese texts differ between the prototype and the release.
- The [document](../../docs/version_differences.md) quotes them.

## See also

- [Compression](Compression.md)
- [Sheepy Shop](Sheepy_Shop.md)
