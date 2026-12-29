"""Decompressors for the three codecs in ROM bank 0.
Each takes (rom, bank, addr) and returns (output, end address)."""

def fo(bank, addr):
    """File offset of a bus address."""
    return addr if addr < 0x4000 else bank * 0x4000 + addr - 0x4000

class Truncated(Exception):
    pass

def tiles(rom, bank, addr, tree=0x3d00):
    """DecompressTiles. Byte 0 = number of 16-byte tiles (0 = 256), then an MSB-first bitstream
    decoded with the fixed 255-node tree in bank 0: page 0 = left child/leaf (bit 0),
    page 1 = right child/leaf (bit 1), page 2 = flags (bit 3: left is a node,
    bit 7: right is a node); root = $FE."""
    p = fo(bank, addr); lim = (p // 0x4000 + 1) * 0x4000
    n = (rom[p] or 256) * 16; p += 1
    out = bytearray(); node = 0xfe; mask = 0; cur = 0
    while len(out) < n:
        if not mask:
            if p >= lim: raise Truncated
            cur = rom[p]; p += 1; mask = 0x80
        bit = 1 if cur & mask else 0; mask >>= 1
        child = rom[tree + 0x100 * bit + node]
        if rom[tree + 0x200 + node] & (0x80 if bit else 0x08): node = child
        else: out.append(child); node = 0xfe
    return bytes(out), addr + p - fo(bank, addr)

def tilemap(rom, bank, addr):
    """DecompressTilemap. Width, height, then an LSB-first bitstream; each tile is coded
    against the previous one (initially 1): 00 = same, 01 = -1, 10 = +1, 11 + 8 bits = literal
    (literal bits are LSB first too). Rows are written $20 apart."""
    p = fo(bank, addr); lim = (p // 0x4000 + 1) * 0x4000
    w, h = rom[p], rom[p + 1]; p += 2
    cnt = 0; cur = 0
    def bit():
        nonlocal p, cnt, cur
        if cnt == 0:
            if p >= lim: raise Truncated
            cur = rom[p]; p += 1; cnt = 8
        b = cur & 1; cur >>= 1; cnt -= 1
        return b
    v = 1; out = bytearray()
    for _ in range((w or 256) * (h or 256)):
        if bit():
            if bit(): v = sum(bit() << i for i in range(8))
            else: v = (v + 1) & 255
        elif bit(): v = (v - 1) & 255
        out.append(v)
    return (w, h, bytes(out)), addr + p - fo(bank, addr)

def level_map(rom, bank, addr):
    """LoadMap. Width, height, nibble-coded metatile map, then one object group id
    for every map cell whose bit 7 is set, in map order.
    Returns ({width,height,cells,objects,ops}, end)."""
    p0 = fo(bank, addr); lim = (p0 // 0x4000 + 1) * 0x4000
    w, h = rom[p0], rom[p0 + 1]
    pos = (p0 + 2) * 2                      # nibble cursor, high nibble first
    def nib():
        nonlocal pos
        if pos >= lim * 2: raise Truncated
        b = rom[pos >> 1]; r = b & 15 if pos & 1 else b >> 4
        pos += 1; return r
    def byte(): return nib() << 4 | nib()
    out = bytearray(); ops = {}
    while True:
        n = nib(); key = '%X' % n
        if n < 0xc:
            b = n << 4 | nib()
            if b < 0xbe: out.append(b); key = 'lit'
            elif b == 0xbe:                 # ascending run
                s = byte(); c = nib() + 3
                out += bytes((s + i) & 255 for i in range(c)); key = 'BE'
            else:                           # repeated byte pair
                a = byte(); z = byte(); c = nib() + 2
                out += bytes((a, z)) * c; key = 'BF'
        elif n == 0xc:                      # back reference
            b = byte(); hi = nib() if b & 1 else 0
            off = (hi << 7 | b >> 1) + 1
            c = nib()
            if c == 15: c = byte()
            c = (c + 4) & 255 or 256
            if off > len(out): raise Truncated
            for _ in range(c): out.append(out[-off])
        elif n == 0xd:                      # long run sharing one high nibble
            hi = nib() << 4; c = byte()
            for _ in range(19 + ((c + 1) & 255 or 256)): out.append(hi | nib())
        elif n == 0xe:
            x = nib()
            if x == 0xe: break              # $EE ends the map
            c = nib() + 4                   # short run sharing one high nibble
            for _ in range(c): out.append(x << 4 | nib())
        else:                               # one byte repeated
            v = byte(); c = nib()
            c = ((c & 7) << 4 | nib()) + 11 if c & 8 else c + 3
            out += bytes([v]) * c
        ops[key] = ops.get(key, 0) + 1
    p = pos >> 1                            # the pointer only steps after a low nibble
    odd = pos & 1
    if rom[p] == 0xe0: p += 1               # skip a half-used $E0 byte
    elif odd: raise Truncated
    nobj = sum(c >> 7 for c in out)
    objs = rom[p:p + nobj]
    if p + nobj > lim: raise Truncated
    return dict(width=w, height=h, cells=bytes(out), objects=bytes(objs), ops=ops,
                odd=odd, skipped=rom[p - 1] == 0xe0 and not odd and p > (pos >> 1)), addr + p + nobj - p0
