# Compression (technical)

<!-- categories: Technical, Formats -->

*Donkey Kong Land III* uses three **compression formats**: a Huffman code for tiles, a difference code for screen layouts and a nibble code for level maps. All three are unpacked by routines in bank `00`.

<!-- infobox -->
| Compression | |
|---|---|
| Tiles | `DecompressTiles`, `00:3a55` |
| Screen layouts | `DecompressTilemap`, `00:3ab0` |
| Level maps | `DecompressMap`, `00:3bc4` |
| Huffman tree | `00:3d00`-`00:3fff` |
| Decoders in Python | `tools/dkl3/codecs.py` |
| Encoders in Python | `tools/dkl3/encoders.py` |

In the examples below `rom` is the whole ROM as bytes and `p` a file offset. For `bank:address` the offset is `bank * 0x4000 + address - 0x4000`; in bank `00` it is the address itself.

## Tiles

Tilesets, screens, fonts for menus and the Super Game Boy border are packed this way. Sprites are not packed.

- Byte 0 is the number of 16-byte tiles. 0 means 256.
- After it comes a bit stream, highest bit first. Each code gives one byte of tile data.
- All codes share one tree in bank `00`. It has three pages of 256 bytes, indexed by node: the child for a 0 bit (`$3D00`), the child for a 1 bit (`$3E00`) and flags (`$3F00`). Flag bit 3 says that the 0 child is another node, bit 7 the same for the 1 child. Otherwise the child is the finished byte. Every code starts at node `$FE`.

```python
def tiles(rom, p):
    size = (rom[p] or 256) * 16
    p += 1
    out, node, bits = bytearray(), 0xFE, 0
    while len(out) < size:
        if not bits:
            byte, bits, p = rom[p], 8, p + 1
        bits -= 1
        one = byte >> bits & 1
        child = rom[0x3D00 + 0x100 * one + node]
        if rom[0x3F00 + node] & (0x80 if one else 0x08):
            node = child
        else:
            out.append(child)
            node = 0xFE
    return bytes(out)
```

The game writes the result straight to VRAM and turns from `$9800` back to `$8800`, so 256 tiles can be loaded from `$9000` on.

There are three different trees: one in US v1.0 and the English prototype, one in US v1.1, and one in the two Japanese builds. Packed tiles from one of these groups cannot be read with the tree of another.

## Screen layouts

A layout is a rectangle of tile numbers, for example a menu or a world map.

- Two bytes: width and height.
- A bit stream, **lowest** bit first. Each tile is coded by its difference from the tile before. The first one is compared with 1.

| Bits, in reading order | Meaning |
|---|---|
| 0, 0 | Same as before |
| 0, 1 | One less |
| 1, 0 | One more |
| 1, 1, then 8 bits | New value, lowest bit first |

```python
def layout(rom, p):
    width, height = rom[p], rom[p + 1]
    pos = (p + 2) * 8
    def bit():
        nonlocal pos
        pos += 1
        return rom[pos - 1 >> 3] >> (pos - 1 & 7) & 1
    value, out = 1, bytearray()
    for _ in range(width * height):
        if bit():
            value = sum(bit() << i for i in range(8)) if bit() else value + 1 & 255
        elif bit():
            value = value - 1 & 255
        out.append(value)
    return width, height, bytes(out)
```

On screen the rows are written `$20` apart, the width of the background map.

## Level maps

A map gives one byte for each block of 32 x 32 pixels.

- Two bytes: width and height in blocks.
- A stream of half bytes (nibbles), high one first, up to the end code.
- One byte for every map cell that is `$80`, in reading order. The meaning of both is on the page [Level format](Level_Format.md).

A code begins with one nibble. Letters stand for nibbles, `bb` for two of them.

| Code | Meaning |
|---|---|
| `00`-`BD` | This byte |
| `BE ss n` | n + 3 bytes that count up from ss |
| `BF aa bb n` | The pair aa, bb repeated n + 2 times |
| `C bb [h] n [cc]` | Copy from earlier output. h follows only if bb is odd. Distance = (h x 128 + bb / 2) + 1. Length = n + 4; for n = 15 a byte cc follows and the length is cc + 4, with 0 for 256 |
| `D h cc` and nibbles | cc + 20 bytes that share the high nibble h; one low nibble each |
| `E h n` and nibbles | n + 4 bytes that share the high nibble h |
| `EE` | End |
| `F vv n [m]` | vv repeated n + 3 times; if n is 8 or more, (n - 8) x 16 + m + 11 times |

```python
def level_map(rom, p):
    width, height = rom[p], rom[p + 1]
    pos, out = (p + 2) * 2, bytearray()
    def nib():
        nonlocal pos
        pos += 1
        byte = rom[pos - 1 >> 1]
        return byte & 15 if pos - 1 & 1 else byte >> 4
    def byte():
        return nib() << 4 | nib()
    while True:
        n = nib()
        if n < 12:
            b = n << 4 | nib()
            if b < 0xBE:
                out.append(b)
            elif b == 0xBE:
                start, count = byte(), nib() + 3
                out += bytes(start + i & 255 for i in range(count))
            else:
                pair = bytes((byte(), byte()))
                out += pair * (nib() + 2)
        elif n == 12:
            b = byte()
            distance = ((nib() if b & 1 else 0) << 7 | b >> 1) + 1
            count = nib()
            if count == 15:
                count = byte()
            for _ in range(count + 4 & 255 or 256):
                out.append(out[-distance])
        elif n == 13:
            high, count = nib() << 4, byte()
            for _ in range(19 + (count + 1 & 255 or 256)):
                out.append(high | nib())
        elif n == 14:
            high = nib()
            if high == 14:
                break
            for _ in range(nib() + 4):
                out.append(high << 4 | nib())
        else:
            value, count = byte(), nib()
            count = ((count & 7) << 4 | nib()) + 11 if count & 8 else count + 3
            out += bytes([value]) * count
    p = pos >> 1
    if rom[p] == 0xE0:
        p += 1
    objects = rom[p:p + sum(b >> 7 for b in out)]
    return width, height, bytes(out), objects
```

If the stream ends in the middle of a byte, that byte is `$E0` and has to be skipped. Nine of the original maps (eight in the English prototype) unpack to one block more than width x height. The game ignores it.

## Differences between versions

The formats and routines are the same in all five builds. The tree and the addresses differ.

## See also

- [Level format](Level_Format.md)
- [Tileset format](Tileset_Format.md)
- [Editing graphics and maps](../../docs/editing_assets.md)
