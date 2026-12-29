"""Editable files for the assets the build packs: PNG for tiles, JSON for maps."""
import json
import os
import struct
import zlib

from . import codecs, encoders
from .image import GREY, Image, tiles2bpp

HERE = os.path.dirname(os.path.abspath(__file__))
FOLDERS = {'huffman': 'tiles', '2bpp': 'tiles', '2bpp16': 'sprites', 'map': 'maps',
           'tilemap': 'tilemaps', 'rawmap': 'tilemaps', 'metatiles': 'metatiles'}


def manifest(version):
    """{name: (kind, bank, addr, size)}"""
    with open(os.path.join(HERE, 'build_assets.json')) as f:
        return json.load(f)[version]


def file_name(name, kind):
    return os.path.join(FOLDERS[kind], name + ('.json' if FOLDERS[kind] in ('maps', 'tilemaps', 'metatiles') else '.png'))


# ---------------------------------------------------------------- PNG
def read_png(path):
    """(width, height, rows of 0-3): palette or grey images as they are, others by nearest shade."""
    with open(path, 'rb') as f:
        data = f.read()
    if data[:8] != b'\x89PNG\r\n\x1a\n':
        raise ValueError('%s is not a PNG file' % path)
    pos, idat, palette = 8, b'', None
    while pos < len(data):
        size, tag = struct.unpack('>I4s', data[pos:pos + 8])
        body = data[pos + 8:pos + 8 + size]
        pos += size + 12
        if tag == b'IHDR':
            w, h, depth, colour, _, _, interlace = struct.unpack('>IIBBBBB', body)
        elif tag == b'PLTE':
            palette = [tuple(body[i:i + 3]) for i in range(0, len(body), 3)]
        elif tag == b'IDAT':
            idat += body
    if interlace or depth == 16:
        raise ValueError('%s: save it without interlacing, with at most 8 bits per channel' % path)
    channels = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[colour]
    step = max(1, channels * depth // 8)
    stride = (w * channels * depth + 7) // 8
    raw, rows, prev, p = zlib.decompress(idat), [], bytearray(stride), 0
    shades = {}

    def shade(rgb):
        if rgb not in shades:
            shades[rgb] = min(range(4), key=lambda i: sum((a - b) ** 2 for a, b in zip(GREY[i], rgb)))
        return shades[rgb]
    # a palette with the four greys in another order still works, because colours decide
    look = [shade(c) for c in palette] if palette else None
    for _ in range(h):
        kind, line = raw[p], bytearray(raw[p + 1:p + 1 + stride])
        p += stride + 1
        for i in range(stride):
            a = line[i - step] if i >= step else 0
            b = prev[i]
            c = prev[i - step] if i >= step else 0
            if kind == 1:
                add = a
            elif kind == 2:
                add = b
            elif kind == 3:
                add = (a + b) >> 1
            elif kind == 4:
                pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
                add = a if pa <= pb and pa <= pc else b if pb <= pc else c
            else:
                break
            line[i] = line[i] + add & 255
        prev = line
        if channels == 1:
            n = 8 // depth
            values = [line[x // n] >> (8 - depth - x % n * depth) & (1 << depth) - 1 for x in range(w)]
            if colour == 3:
                rows.append(bytes(look[v] for v in values))
            else:
                top = (1 << depth) - 1
                rows.append(bytes(shade((v * 255 // top,) * 3) for v in values))
        else:
            grey = colour == 4
            rows.append(bytes(shade((line[x * step],) * 3 if grey else tuple(line[x * step:x * step + 3]))
                              for x in range(w)))
    return w, h, rows


def tiles_to_png(path, data, tall):
    tiles = tiles2bpp(data)
    step = 16 if tall else 8
    if tall:
        tiles = [a + b for a, b in zip(tiles[::2], tiles[1::2])]
    im = Image(min(16, len(tiles)) * 8, (len(tiles) + 15) // 16 * step, GREY)
    for i, t in enumerate(tiles):
        im.blit(t, 8, i % 16 * 8, i // 16 * step)
    im.save(path)


def png_to_tiles(path, tall, count):
    """Tile bytes. count = tiles in the original: only extra rows add more than that."""
    w, h, rows = read_png(path)
    step = 16 if tall else 8
    if w % 8 or h % step:
        raise ValueError('%s: the size must be a multiple of 8x%d pixels' % (path, step))
    out = bytearray()
    for y in range(0, h, step):
        for x in range(0, w, 8):
            for row in rows[y:y + step]:
                lo = hi = 0
                for v in row[x:x + 8]:
                    lo, hi = lo << 1 | v & 1, hi << 1 | v >> 1
                out += bytes((lo, hi))
    across = min(16, count // (2 if tall else 1)) * 8
    old_height = (count // (2 if tall else 1) + 15) // 16 * step
    return bytes(out[:count * 16]) if (w, h) == (across, old_height) else bytes(out)


# ---------------------------------------------------------------- JSON
def rows_json(path, width, height, cells, **more):
    lines = ['  "%s"' % cells[y * width:(y + 1) * width].hex(' ') for y in range(height)]
    parts = [' "width": %d' % width, ' "height": %d' % height, ' "rows": [\n%s\n ]' % ',\n'.join(lines)]
    parts += [' "%s": %s' % (k, json.dumps(v)) for k, v in more.items()]
    with open(path, 'w') as f:
        f.write('{\n' + ',\n'.join(parts) + '\n}\n')


def read_rows(path):
    with open(path) as f:
        d = json.load(f)
    rows = [bytes.fromhex(r) for r in d['rows']]
    if len(rows) != d['height'] or any(len(r) != d['width'] for r in rows):
        raise ValueError('%s: rows do not match width %d and height %d' % (path, d['width'], d['height']))
    return d, b''.join(rows)


# ---------------------------------------------------------------- one asset
def original(rom, entry):
    """Bytes of an asset as the build packs it. A metatile set is stored in 16 planes, $100 apart."""
    kind, bank, addr, size = entry
    start = codecs.fo(bank, addr)
    if kind == 'metatiles':
        return b''.join(rom[start + 256 * i:start + 256 * i + size // 16] for i in range(16))
    return rom[start:start + size]


def unpack(rom, entry, path):
    kind, bank, addr, size = entry
    raw = original(rom, entry)
    if kind == 'map':
        m = codecs.level_map(rom, bank, addr)[0]
        n = m['width'] * m['height']
        rows_json(path, m['width'], m['height'], m['cells'][:n], object_ids=m['objects'].hex(' '),
                  extra_cells=m['cells'][n:].hex(' '))
    elif kind == 'tilemap':
        rows_json(path, *codecs.tilemap(rom, bank, addr)[0])
    elif kind == 'metatiles':
        n = size // 16
        with open(path, 'w') as f:
            f.write('{\n "blocks": [\n%s\n ]\n}\n' % ',\n'.join(
                '  "%s"' % ' | '.join(bytes(raw[m + n * i] for i in range(4 * r, 4 * r + 4)).hex(' ') for r in range(4))
                for m in range(n)))
    elif kind == 'rawmap':
        rows_json(path, raw[0], raw[1], raw[2:])
    else:
        tiles_to_png(path, codecs.tiles(rom, bank, addr)[0] if kind == 'huffman' else raw, kind == '2bpp16')


def pack(rom, entry, path):
    """Bytes for the ROM. rom supplies the Huffman tree and the original tile count."""
    kind, bank, addr, size = entry
    if kind in ('map', 'tilemap', 'rawmap'):
        d, cells = read_rows(path)
        w, h = d['width'], d['height']
        if kind == 'map':
            ids = bytes.fromhex(d['object_ids'])
            cells += bytes.fromhex(d['extra_cells'])
            if sum(c >> 7 for c in cells) != len(ids):
                raise ValueError('%s: %d cells are $80 or more, but there are %d object_ids'
                                 % (path, sum(c >> 7 for c in cells), len(ids)))
            return encoders.encode_level_map(w, h, cells, ids)
        return encoders.encode_tilemap(w, h, cells) if kind == 'tilemap' else bytes((w, h)) + cells
    if kind == 'metatiles':
        with open(path) as f:
            blocks = [bytes.fromhex(b.replace('|', ' ')) for b in json.load(f)['blocks']]
        if len(blocks) != size // 16 or any(len(b) != 16 for b in blocks):
            raise ValueError('%s: need %d blocks of 16 tile numbers' % (path, size // 16))
        return bytes(b[i] for i in range(16) for b in blocks)
    count = rom[codecs.fo(bank, addr)] or 256
    data = png_to_tiles(path, kind == '2bpp16', count if kind == 'huffman' else size // 16)
    return encoders.encode_tiles(data, rom) if kind == 'huffman' else data
