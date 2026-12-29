# Metasprite format (technical)

<!-- categories: Technical, Formats -->

A **metasprite** is a picture made of several hardware sprites of 8 x 16 pixels. All characters, enemies and items are stored this way, frame by frame.

<!-- infobox -->
| Metasprite format | |
|---|---|
| Table | `06:4001`, 137 entries (`$00`-`$88`) |
| Draw a frame | `DrawMetasprite`, `00:2192` |
| Load its tiles | `QueueSpriteFrame`, `00:2252` |
| Find its data | `GetSpriteFrameTable`, `00:2287` |
| Names | `include/constants/sprites.inc` |
| Python | `Rom.sprite` in `tools/dkl3/rom.py` |

## Table

Three bytes per sprite: bank, address high, address low. Bank 0 marks an empty entry.

## Sprite

| Part | Size | Contents |
|---|---|---|
| Count | 1 | Number of frames |
| Frame list | 3 per frame | Number of pieces; tile word, high byte first |
| Positions | 2 per piece | Signed change of y, signed change of x; all frames one after another |

The tile word packs a bank and an address:

- bank = word / `$800` (the upper five bits)
- address = (word x `$20`) and `$FFFF`, which falls between `$4000` and `$7FFF`

The tiles of a frame are not packed. They lie in one row, 32 bytes for each piece: the upper tile, then the lower one. That is why tiles always begin at a multiple of 32.

Each pair of positions is relative to the **piece before**. The first one is relative to the anchor point of the object. For screen use the game adds the usual offsets of the hardware, 8 and 16.

```python
def sprite(rom, bank, address):
    base = bank * 0x4000 - 0x4000
    p = base + address
    count = rom[p]
    q = p + 1 + 3 * count
    frames = []
    for i in range(count):
        size, high, low = rom[p + 1 + 3 * i:p + 4 + 3 * i]
        word = high << 8 | low
        tile = (word >> 11) * 0x4000 - 0x4000 + (word << 5 & 0xFFFF)
        x = y = 0
        pieces = []
        for k in range(size):
            y += (rom[q] ^ 128) - 128
            x += (rom[q + 1] ^ 128) - 128
            q += 2
            pieces.append((x, y, rom[tile + 32 * k:tile + 32 * k + 32]))
        frames.append(pieces)
    return frames
```

## Drawing

`DrawMetasprite` writes one entry of the sprite list for each piece. If the object faces the other way, it starts 7 pixels further left, negates each change of x and sets the mirror bit. Color 0 is transparent.

On the Game Boy the piece with the smaller x covers the others, and at the same x the earlier piece wins. On the Game Boy Color the order in the list alone decides.

The tiles are copied to VRAM only when the frame changes. An object gets one, two or four units of ten tiles for this, see [Object system](Object_System.md).

## Hit boxes

`SpriteHitboxes` (`1f:5404`) has two bytes per sprite, four nibbles: left, right, up, down. A nibble n reaches 2n + 1 pixels from the anchor point. See [Collision](Collision.md).

## Tools

`python3 tools/extract_assets.py --only sprites us` writes every frame as a picture and a `layout.json` with the positions. The folder `data/VERSION/sprites/` holds the tiles for editing.

## Differences between versions

The sprites are the same in all builds. In the Japanese release `SpritePaletteTable` (`06:7ea0`) gives each sprite one of eight color palettes, stored at `06:7e60`. Elsewhere all sprites use the first object palette, except Minky and the crumbling platform, which use the second.

## See also

- [Object system](Object_System.md)
- [Color and palettes](Color_and_Palettes.md)
