"""One ROM, its asset index and the level, metatile, object and sprite tables."""
import hashlib
import json
import os

from . import codecs
from .image import rgb555, tile2bpp, tiles2bpp
from .names import BONUS_STAGES, LEVELS, MAPS, OBJECTS, SPRITES, TILESETS

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
TITLES = {'us': 'US/EU v1.0', 'reva': 'US/EU v1.1', 'proto': 'English prototype',
          'jpproto': 'Japanese Game Boy prototype', 'jp': 'Japanese Game Boy Color release'}

# Master table at 10:4001
HEADERS, MAP_PTRS, TILESET_PTRS, METATILE_PTRS, GROUP_SETS, LAYOUTS, BONUS_HEADERS, BONUS_LAYOUTS, GBC = range(9)

# Sprite an object shows first, by object type (KongLetter, Coin, AnimalBarrel also use their argument)
OBJECT_SPRITES = {
    0x00: 0x18, 0x01: 0x12, 0x02: 0x15, 0x03: 0x15, 0x04: 0x00, 0x05: 0x03, 0x06: 0x04, 0x07: 0x35,
    0x08: 0x3b, 0x09: 0x3a, 0x0a: 0x6d, 0x0b: 0x6e, 0x0c: 0x71, 0x0d: 0x6a, 0x0f: 0x37, 0x13: 0x01,
    0x14: 0x36, 0x15: 0x02, 0x16: 0x02, 0x17: 0x05, 0x18: 0x05, 0x19: 0x07, 0x1a: 0x3d, 0x1b: 0x08,
    0x1c: 0x73, 0x1e: 0x72, 0x1f: 0x0c, 0x20: 0x0a, 0x21: 0x0e, 0x22: 0x09, 0x24: 0x0d, 0x27: 0x06,
    0x28: 0x0f, 0x2a: 0x10, 0x2b: 0x16, 0x2c: 0x06, 0x2e: 0x14, 0x31: 0x62, 0x32: 0x17, 0x33: 0x13,
    0x34: 0x19, 0x36: 0x1a, 0x38: 0x1b, 0x39: 0x1c, 0x3a: 0x1d, 0x3b: 0x1e, 0x3c: 0x1f, 0x3e: 0x2e,
    0x3f: 0x21, 0x40: 0x6a, 0x44: 0x34, 0x4a: 0x4c, 0x4c: 0x64, 0x4f: 0x68, 0x51: 0x69}
# Groups for "extract_assets.py --objects", by object type
OBJECT_GROUPS = {
    'enemies': (0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x13, 0x15, 0x16, 0x17, 0x18, 0x19, 0x20, 0x22, 0x24, 0x27,
                0x28, 0x2a, 0x2b, 0x2c, 0x2e, 0x32, 0x33, 0x3a, 0x3c, 0x3e, 0x44),
    'bosses': (0x3b, 0x4a, 0x4c, 0x4f, 0x51),
    'bananas': (0x09,),                             # plus loose bananas, and the stars of bonus stages
    'items': (0x07, 0x08, 0x0f, 0x14),              # KONG letters, balloons, coins
    'barrels': (0x0a, 0x0b, 0x0c, 0x0d, 0x1a, 0x1b, 0x1c, 0x38, 0x39, 0x3f, 0x40),
    'platforms': (0x1f, 0x31, 0x34, 0x36),
    'signs': (0x1e, 0x21),                          # No Animal signs and the goal flag
    'triggers': (0x23, 0x25, 0x2d, 0x2f, 0x45)}     # invisible: exits, spawners and the like
GROUP_OF = {kind: group for group, kinds in OBJECT_GROUPS.items() for kind in kinds}
OBP1_SPRITES = (0x13, 0x1a)     # Minky and the crumbling platform use the second object palette


def signed(b):
    return b - 256 if b > 127 else b


class Frame:
    """One metasprite frame: 8x16 pieces as (x, y, 128 colour indexes), in drawing-table order."""

    def __init__(self, bank, addr, pieces):
        self.bank, self.addr, self.pieces = bank, addr, pieces
        self.x0 = min(p[0] for p in pieces)
        self.y0 = min(p[1] for p in pieces)
        self.x1 = max(p[0] for p in pieces) + 8
        self.y1 = max(p[1] for p in pieces) + 16

    def back_to_front(self, cgb):
        """The hardware puts the object with the lower X on top (Game Boy), then the later table entry."""
        order = list(enumerate(self.pieces))
        if not cgb:
            order.sort(key=lambda e: (-e[1][0], e[0]))
        return [p for _, p in order]


class Rom:
    def __init__(self, version, path=None):
        self.version = version
        self.path = path or os.path.join(ROOT, 'baseroms', version + '.gb')
        with open(self.path, 'rb') as f:
            self.data = f.read()
        want = {}
        with open(os.path.join(ROOT, 'roms.sha1')) as f:
            for line in f:
                if line.strip():
                    sha, name = line.split()
                    want[os.path.basename(name)] = sha
        if hashlib.sha1(self.data).hexdigest() != want['dkl3-%s.gb' % version]:
            raise SystemExit('%s is not the expected %s ROM' % (self.path, TITLES[version]))
        self.cgb = version == 'jp'
        with open(os.path.join(HERE, 'index.json')) as f:
            self.index = [tuple(e) for e in json.load(f)[version]]
        self.assets = {e[0]: e for e in self.index}
        self.tables = [self.be(0x10, 0x4001 + 2 * i) for i in range(9 if self.cgb else 8)]
        self._tilesets, self._sprites = {}, {}

    # plain access
    def bytes(self, bank, addr, n):
        o = codecs.fo(bank, addr)
        return self.data[o:o + n]

    def byte(self, bank, addr):
        return self.data[codecs.fo(bank, addr)]

    def be(self, bank, addr):
        return self.byte(bank, addr) << 8 | self.byte(bank, addr + 1)

    def far(self, bank, addr):
        return self.byte(bank, addr), self.be(bank, addr + 1)

    def far_le(self, bank, addr):
        return self.byte(bank, addr + 2), self.byte(bank, addr) | self.byte(bank, addr + 1) << 8

    def asset(self, name):
        """Decoded contents of an indexed asset: bytes, or (width, height, cells) for tilemaps."""
        _, kind, bank, addr, size = self.assets[name]
        if kind == 'huffman':
            return codecs.tiles(self.data, bank, addr)[0]
        if kind == 'tilemap':
            return codecs.tilemap(self.data, bank, addr)[0]
        raw = self.bytes(bank, addr, size)
        return (raw[0], raw[1], raw[2:2 + raw[0] * raw[1]]) if kind == 'rawmap' else raw

    # levels
    def tileset(self, n):
        """(name, 256 tiles, metatile planes, metatile count, properties, attribute planes, palettes)"""
        if n not in self._tilesets:
            name = TILESETS[n]
            data = codecs.tiles(self.data, *self.far(0x10, self.tables[TILESET_PTRS] + 3 * n))[0]
            tiles = tiles2bpp(data)
            tiles += [bytes(64)] * (256 - len(tiles))
            rec = self.tables[METATILE_PTRS] + 6 * n
            props = self.asset('MetatileProps_' + name)
            attrs = pals = None
            if self.cgb:
                rec2 = self.tables[GBC] + 6 * n
                attrs = self.far_le(0x10, rec2)
                pals = rgb555(self.bytes(*self.far_le(0x10, rec2 + 3), 64))
            self._tilesets[n] = (name, tiles, self.far_le(0x10, rec), len(props) // 4, props, attrs, pals)
        return self._tilesets[n]

    def block(self, plane, m):
        """16 bytes of a metatile, row by row; the planes lie $100 apart."""
        bank, addr = plane
        page, low = addr & 0xff00, (addr + m) & 0xff
        return bytes(self.byte(bank, page + low + 0x100 * i) for i in range(16))

    def level_map(self, n):
        return codecs.level_map(self.data, *self.far(0x10, self.tables[MAP_PTRS] + 3 * n))[0]

    def stages(self):
        """Every level and bonus stage header as a dict."""
        for bonus, names, table in ((False, LEVELS, HEADERS), (True, BONUS_STAGES, BONUS_HEADERS)):
            for i, name in enumerate(names):
                a = self.be(0x10, self.tables[table] + 2 * i)
                h = self.bytes(0x10, a, 14 if bonus else 25)
                s = dict(id=i, name=name, bonus=bonus, map=h[0], map_name=MAPS[h[0]], tileset=h[1],
                         tileset_name=TILESETS[h[1]], object_layout=h[2], flags=h[3], song=h[4],
                         water_row=None if h[5] == 0xff else h[5], particles=None if h[6] == 0xff else h[6])
                if bonus:
                    s.update(type=['Find the Token', 'Collect the Stars', 'Bash the Baddies'][h[7]]
                             if h[7] < 3 else h[7], time=int('%x' % h[8]), count=int('%x' % h[9]),  # both BCD
                             start=list(h[10:12]),
                             bottom=h[12] << 8 | h[13])
                else:
                    p = [list(h[7 + 2 * k:9 + 2 * k]) for k in range(5)]
                    s.update(start=p[0], checkpoint=p[1], bonus_returns=p[2:],
                             bonus_stages=[None if b == 0xff else BONUS_STAGES[b & 0x7f] for b in h[17:20]],
                             facing=list(h[20:23]), bottom=h[23] << 8 | h[24])
                yield s

    def layout(self, stage):
        t = self.tables[BONUS_LAYOUTS if stage['bonus'] else LAYOUTS] + 3 * stage['object_layout']
        return self.far(0x10, t)

    def object_group(self, layout, n):
        """(metatile under it, what it holds) for the object id stored after a map."""
        bank, addr = layout
        block, group_set, group = self.bytes(bank, addr + 3 * n, 3)
        gbank, gaddr = self.far(0x10, self.tables[GROUP_SETS] + 3 * group_set)
        rec = self.bytes(gbank, gaddr + 8 * group, 8)
        info = dict(id=n, block=block & 0x7f, group_set=group_set, group=group, record=rec.hex(' '))
        if rec[0] == 0:
            info.update(kind='collectibles', items=[[(p >> 4) * 2, (p & 15) * 2] for p in rec[2:2 + rec[1]]])
        else:
            kind = self.byte(0x1f, 0x4001 + 4 * rec[0] + 1)
            info.update(kind='object', type=kind, name=OBJECTS[kind] if kind < len(OBJECTS) else '?',
                        x=(rec[1] >> 4) * 2, y=(rec[1] & 15) * 2, args=list(rec[2:]))
        return info

    def default_object_y(self, tileset):
        return self.byte(0x1f, 0x4300 + tileset)

    # sprites
    def sprite(self, n):
        """List of Frames, or None for an empty table entry."""
        if n not in self._sprites:
            bank, addr = self.far(0x06, 0x4001 + 3 * n)
            frames = None
            if bank:
                frames = []
                count = self.byte(bank, addr)
                pos = addr + 1 + 3 * count
                for i in range(count):
                    size, word = self.byte(bank, addr + 1 + 3 * i), self.be(bank, addr + 2 + 3 * i)
                    gbank, gaddr = word >> 11, word << 5 & 0xffff
                    x = y = 0
                    pieces = []
                    for k in range(size):
                        dy, dx = self.bytes(bank, pos, 2)
                        x, y, pos = x + signed(dx), y + signed(dy), pos + 2
                        g = self.bytes(gbank, gaddr + 32 * k, 32)
                        pieces.append((x, y, tile2bpp(g) + tile2bpp(g, 16)))
                    frames.append(Frame(gbank, gaddr, pieces))
            self._sprites[n] = frames
        return self._sprites[n]

    def sprite_name(self, n):
        return SPRITES[n] if SPRITES[n] != '-' else 'Empty'

    def sprite_palette(self, n):
        """Four colours for a sprite; colour 0 is transparent."""
        if self.cgb:
            slot = self.byte(0x06, 0x7ea0 + n) & 7
            return rgb555(self.bytes(0x06, 0x7e60 + 8 * slot, 8))
        return shades(0x1c if n in OBP1_SPRITES else 0x6c)


def shades(register):
    """Grey shades for colour indexes 0-3 through a Game Boy palette register."""
    from .image import GREY
    return [GREY[register >> 2 * i & 3] for i in range(4)]
