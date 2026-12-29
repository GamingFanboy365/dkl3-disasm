# Color and palettes (technical)

<!-- categories: Technical, Formats, Engine -->

**Colors** come from three systems: the grey shades of the Game Boy, the palettes sent to a Super Game Boy, and the color palettes of the Japanese Game Boy Color release.

<!-- infobox -->
| Color and palettes | |
|---|---|
| Game Boy | `SetBGP` `00:3909`, `SetOBP0`, `SetOBP1` |
| Super Game Boy | `SGBPalettePointers`, `04:4283` |
| Game Boy Color, levels | `LevelPalettePointers`, `10:4b39` (`jp`) |
| Game Boy Color, sprites | `06:7e60`, `SpritePaletteTable` `06:7ea0` (`jp`) |
| Format of a color | RGB555, low byte first |

## Game Boy

A palette byte holds four shades of 2 bits, color 0 in the lowest bits. 0 is white, 3 is black.

| Register | Value | Colors 0 to 3 |
|---|--:|---|
| Background, levels | `$1B` | Black, dark, light, white |
| Sprites 0 | `$6C` | Clear, black, dark, light |
| Sprites 1 | `$1C` | Clear, black, light, white |
| Background during pause and below the water line | `$6F` | Black, black, dark, light |

Nearly all sprites use the first sprite palette. [Minky](Minky.md) and the [crumbling platform](Crumbling_Platform.md) use the second.

When a screen appears, `BlankPalettes` first sets all colors to black. `wBlankTimer` counts five frames, and `UpdateFadeIn` then sets the palettes above.

If the game runs on a Super Game Boy, `SetBGP`, `SetOBP0` and `SetOBP1` write the complement of the value. Color 0 is then the lightest, and the packets have their colors in that order.

## Changes inside a frame

The status bar has its own background palette. The STAT interrupt (`00:360d`) fires at its first line, turns the sprites off and writes `hHudPalette`.

In Haunted Hollows and Ugly Ducting, header flag bit 6 asks for a second change at the water line. K. Rool Duel has the bit too, but no water. The same interrupt then switches to `$6F` there and sets itself up again for the status bar. `UpdateWaterlinePalette` computes the line each frame.

## Super Game Boy

62 entries give a palette for each level, world map and menu, see [Super Game Boy](Super_Game_Boy.md).

## Game Boy Color

A color is a 16-bit number: red in bits 0-4, green in 5-9, blue in 10-14. To get 8 bits per part, a value v can be turned into v x 255 / 31.

| Data | Place | Contents |
|---|---|---|
| Tileset attributes | Banks `20`, `21` | One byte per tile of each block; bits 0-2 are the palette |
| Tileset palettes | From `21:4ffb` | 12 x 64 bytes: 8 palettes of 4 colors. The first is Coral |
| Screen palettes | From `21:52fb` | 64 bytes per screen |
| Screen attributes | Bank `22` | Width, height, then one byte per tile |
| Sprite palettes | `06:7e60` | 8 palettes |
| Sprite to palette | `06:7ea0` | One byte per sprite |
| White | `21:5c3b` | Used to blank the screen |

`LoadBGPalettes` writes 64 bytes to the background palettes, and `CopyAttributeMap` fills VRAM bank 1. Below the water line only one color is changed instead of a whole palette.

## Differences between versions

- The four Game Boy builds share the values above.
- US v1.1 moves the colored area of the title one row down on the Super Game Boy.
- The Japanese release has no Super Game Boy data.

## See also

- [Super Game Boy](Super_Game_Boy.md)
- [Tileset format](Tileset_Format.md)
- [Donkey Kong GB](Donkey_Kong_GB.md)
