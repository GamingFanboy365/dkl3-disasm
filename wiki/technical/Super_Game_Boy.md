# Super Game Boy (technical)

<!-- categories: Technical, Game -->

**Super Game Boy** support fills bank `04`: packet code, 62 palettes, six attribute packets and the border. What a player sees is on [Super Game Boy](../casual/Super_Game_Boy.md). This page was read from the code and data. It was not seen running, because the emulator used has no Super Game Boy.

<!-- infobox -->
| Super Game Boy | |
|---|---|
| Detection | `InitSGB`, `04:40a2` |
| Send a packet | `SendSGBPacket`, `04:4118` |
| Border | `LoadSGBBorder`, `04:41c7` |
| Palettes | `SGBPalettePointers`, `04:4283` |
| Result of the detection | `hPlainGameBoy`, `$FFA1`: 0 on a Super Game Boy |

## Detection

`InitSGB` sends `MLT_REQ` for two players and reads the joypad port. If the port shows a second controller number, the system is a Super Game Boy and `hPlainGameBoy` becomes 0. Then one player is set again. A Super Game Boy also gets eight `DATA_SND` packets with patches for its system software, a `PAL_PRI` packet and an `ICON_EN` packet.

All other routines return at once if `hPlainGameBoy` is not 0.

## Packets

`SendSGBPacket` sends 16 bytes over `rP1`, lowest bit first, and fills missing bytes with zeros. A stored packet is a length byte and the packet without its padding. The macros `sgb_packet`, `sgb_palettes` and `sgb_data_snd` in `include/data.inc` write this form.

## Border

`LoadSGBBorder` freezes the screen (`MASK_EN`) and makes three transfers with `SGBTransferTiles`: `CHR_TRN` 0 and 1 for the tiles and `PCT_TRN` for the map and palettes. Each block is Huffman packed. It is unpacked to `$9000` and shown as a 20 x 13 tile picture, because the Super Game Boy reads it from the screen.

| Data | Address |
|---|---|
| `SGBBorderTiles0` | `04:47a2` |
| `SGBBorderTiles1` | `04:5414` |
| `SGBBorderMap` | `04:5ffe` |

## Palettes

Each entry is a `PAL01` packet: color 0, which both palettes share, then three colors each for palettes 0 and 1.

| Index | Used for |
|---|---|
| `$00`-`$05` | Title and menu screens |
| `$06`-`$2F` | Level number + 6 |
| `$30`-`$37` | World maps |
| `$38` | K. Rool's screen |
| `$39`-`$3D` | Picture before a bonus stage, by type |

In levels palette 1 is the status bar: (16,0,0), (24,0,0), (31,22,0).

## Attributes

Six packets in `SGBAttributePointers` decide which palette covers which part.

| Packet | Command | Effect |
|--:|---|---|
| 0 | `ATTR_BLK` | Palette 0 everywhere |
| 1 | `ATTR_BLK` | Palette 1 for the top 12 rows, palette 0 below |
| 2 | `ATTR_DIV` | Palette 0 above row 16, palette 1 from there on: the status bar |
| 3 | `ATTR_BLK` | Palette 2 for the 2 x 2 tiles in the lower right corner |
| 4 | `ATTR_DIV` | The same split at row 15 |
| 5 | `ATTR_BLK` | Like packet 3, one row higher |

The title has a map of its own: `SGBAttributeMap_Title` (`04:4748`), 20 x 18 cells of 2 bits. `SendSGBAttributeMap` builds an `ATTR_CHR` command of six packets from it.

## Shades

`SetBGP` (`00:3909`) stores the complement of a background palette when `hPlainGameBoy` is 0. The Super Game Boy palettes are ordered to fit.

## Differences between versions

| Build | Difference |
|---|---|
| US v1.1 | The title's attribute map starts at row 8 instead of 7 |
| Japanese prototype | Same code and data |
| Japanese release | Nothing left; header flag `$00`, bank `04` empty |

`SGBPacket_UnusedDataSend` (`04:409b`) is never sent.

## See also

- [Super Game Boy](../casual/Super_Game_Boy.md)
- [Color and palettes](Color_and_Palettes.md)
