"""Compressors for the three formats of Donkey Kong Land III, the counterparts of the
decompressors in codecs.py. Data that comes from the game is packed again to the same
bytes; edited data follows the same rules, so it decodes to what was put in.

  encode_tiles(data, rom)                                   graphics (Huffman)
  encode_tilemap(width, height, tiles)                      screen layouts (delta codes)
  encode_level_map(width, height, cells, object_ids)        level maps (runs and copies)

ValueError is raised for data the format cannot hold."""

# ---------------------------------------------------------------- graphics

def huffman_codes(rom, tree=0x3d00):
    """{byte: bit string} for the fixed tree in bank 0, which differs between versions.
    Page 0 = child for a 0 bit, page 1 = child for a 1 bit, page 2 = flags: bit 3 / bit 7 set
    if that child is another node instead of an output byte. The root is node $FE."""
    codes = {}
    todo = [(0xfe, '')]
    while todo:
        node, bits = todo.pop()
        if len(bits) > 255: raise ValueError('no Huffman tree at $%04x' % tree)
        for bit, flag in ((0, 0x08), (1, 0x80)):
            child = rom[tree + 0x100 * bit + node]
            if rom[tree + 0x200 + node] & flag: todo.append((child, bits + str(bit)))
            else: codes[child] = bits + str(bit)
    return codes

def encode_tiles(data, rom, tree=0x3d00):
    """1 to 256 tiles of 16 bytes. `rom` supplies the tree and must be the version the result
    is meant for. The stream is always followed by a zero byte; as the last byte is filled up
    with zero bits, that makes one spare byte, or two if the stream ends on a byte boundary."""
    n, rest = divmod(len(data), 16)
    if rest or not 1 <= n <= 256: raise ValueError('need 1 to 256 whole tiles, got %d bytes' % len(data))
    codes = huffman_codes(rom, tree)
    bits = ''.join([codes[b] for b in data])
    size = len(bits) // 8 + 2
    return bytes([n & 255]) + int(bits.ljust(size * 8, '0'), 2).to_bytes(size, 'big')

# ---------------------------------------------------------------- screen layouts

def encode_tilemap(width, height, tiles):
    """Two-bit codes: same tile as before, one more, one less, or a literal that follows.
    The first tile is always a literal, and so is a step between $7F and $80: the original
    tool compared signed bytes. No spare bytes; unused bits of the last byte are 0."""
    if not (1 <= width <= 256 and 1 <= height <= 256): raise ValueError('bad size %dx%d' % (width, height))
    if len(tiles) != width * height: raise ValueError('need %d tiles, got %d' % (width * height, len(tiles)))
    acc = n = 0                             # low bit first
    prev = None
    for t in tiles:
        s = t - 256 if t > 127 else t
        step = None if prev is None else s - prev
        if step == 0: code, size = 0, 2     # bits 0 0
        elif step == 1: code, size = 1, 2   # bits 1 0
        elif step == -1: code, size = 2, 2  # bits 0 1
        else: code, size = 3 | t << 2, 10   # bits 1 1, then the tile
        acc |= code << n; n += size
        prev = s
    return bytes([width & 255, height & 255]) + acc.to_bytes((n + 7) // 8, 'little')

# ---------------------------------------------------------------- level maps

WINDOW, MIN_OFFSET = 2048, 4                # reach of a copy; copies from 1-3 back are never used
MAX_REPEAT, MAX_COPY, MAX_PAIRS, MAX_ASCENDING, MAX_LONG_NIBBLES = 138, 256, 17, 18, 275

def find_copy(cells, p, end):
    """(length, offset) of the longest earlier match of 4 or more cells; among equal ones the
    farthest. The match may run into the cells being written, but not past `end`."""
    longest = min(end - p, MAX_COPY)
    best, offset = 3, 0
    q = max(0, p - WINDOW)
    while best < longest:
        q = cells.find(cells[p:p + best + 1], q, p - MIN_OFFSET + best + 1)
        if q < 0: break
        best += 1
        while best < longest and cells[p + best] == cells[q + best]: best += 1
        offset = p - q
        q += 1
    return (best, offset) if offset else (0, 0)

def level_map_ops(cells, end):
    """Choose the operations: [(start, kind, length, arguments)]. The original tool never looked
    ahead; at each cell it took the first of these that applied, as long as possible:
      F   3+ equal cells
      C   copy of 4+ earlier cells
      BF  2+ equal pairs
      BE  3+ ascending cells
      E/D 4+ / 20+ cells with the same high nibble, stopping before a run of 5+ equal cells
      L   a single cell
    F, BF and BE may run past `end` into spare cells, C, E and D may not."""
    n = len(cells)
    repeat = [1] * n                        # equal cells from here on
    for p in range(n - 2, -1, -1):
        if cells[p] == cells[p + 1]: repeat[p] = repeat[p + 1] + 1
    ops = []
    p = 0
    while p < end:
        v = cells[p]
        size, args = 1, (v,)
        if repeat[p] >= 3:
            kind, size = 'F', min(repeat[p], MAX_REPEAT)
        else:
            length, offset = find_copy(cells, p, end)
            pair = cells[p:p + 2]
            pairs = 1
            while pairs < MAX_PAIRS and len(pair) == 2 and cells[p + 2 * pairs:p + 2 * pairs + 2] == pair: pairs += 1
            up = 1
            while up < MAX_ASCENDING and p + up < n and cells[p + up] == (v + up) & 255: up += 1
            if length: kind, size, args = 'C', length, (offset,)
            elif pairs >= 2: kind, size, args = 'BF', 2 * pairs, tuple(pair)
            elif up >= 3: kind, size = 'BE', up
            else:
                same = 1
                while same < MAX_LONG_NIBBLES and p + same < end and cells[p + same] >> 4 == v >> 4 and repeat[p + same] < 5: same += 1
                if same >= 20: kind, size = 'D', same
                elif same >= 4 and v >> 4 != 0xe: kind, size = 'E', same     # $EE would end the map
                elif v < 0xbe: kind = 'L'
                else: raise ValueError('cell %d: $%02x cannot stand alone, single cells must be below $be' % (p, v))
        ops.append((p, kind, size, args))
        p += size
    return ops

def encode_level_map(width, height, cells, object_ids):
    """cells: one metatile id per map cell, row by row, bit 7 set where an object group sits
    (the game replaces the whole cell with the id, so $80 is the value to use);
    object_ids: one byte for each of those cells, in the same order.
    Nine of the original maps decode to one cell more than width * height, because their last
    run read past the end of the tool's input. Pass that cell too to get the original bytes;
    leaving it out is just as good for the game."""
    cells, object_ids = bytes(cells), bytes(object_ids)
    end = width * height
    if not (1 <= width <= 255 and 1 <= height <= 255): raise ValueError('bad size %dx%d' % (width, height))
    if len(cells) < end: raise ValueError('need %d cells, got %d' % (end, len(cells)))
    if 0xff in cells: raise ValueError('cell value $ff is the end mark of the unpacked map')
    marked = sum(c >> 7 for c in cells)
    if marked != len(object_ids): raise ValueError('%d cells have bit 7 set, but there are %d object ids' % (marked, len(object_ids)))
    ops = level_map_ops(cells, end)
    if ops[-1][0] + ops[-1][2] != len(cells): ops = level_map_ops(cells, len(cells))    # spare cells no run covers
    out = []                                # hexadecimal digits, one per nibble
    for p, kind, size, args in ops:
        if kind == 'L': s = '%02x' % args
        elif kind == 'F':
            s = 'f%02x' % args + ('%x' % (size - 3) if size < 11 else '%02x' % (0x80 | size - 11))
        elif kind == 'C':
            low, high = (args[0] - 1) & 127, (args[0] - 1) >> 7
            s = 'c%02x' % (low << 1 | (high > 0)) + ('%x' % high if high else '')
            s += '%x' % (size - 4) if size < 19 else 'f%02x' % (size - 4)
        elif kind == 'BF': s = 'bf%02x%02x%x' % (args + (size // 2 - 2,))
        elif kind == 'BE': s = 'be%02x%x' % (args[0], size - 3)
        else:
            s = ('e%x%x' % (args[0] >> 4, size - 4) if kind == 'E' else 'd%x%02x' % (args[0] >> 4, size - 20))
            s += cells[p:p + size].hex()[1::2]
        out.append(s)
    s = ''.join(out) + 'ee'
    if len(s) % 2: s += '0'                 # the game skips the resulting $E0 byte
    elif object_ids[:1] == b'\xe0': s += 'e0'   # ... and any $E0 here, so give it one to skip
    return bytes([width, height]) + bytes.fromhex(s) + object_ids
