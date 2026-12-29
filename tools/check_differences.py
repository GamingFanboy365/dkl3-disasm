#!/usr/bin/env python3
"""Recompute the main claims of docs/version_differences.md from the five ROMs.

usage: check_differences.py [--roms DIR] [--root REPO] [--list OLD NEW]

  --roms DIR      folder with us.gb, reva.gb, proto.gb, jpproto.gb, jp.gb (default REPO/baseroms)
  --root REPO     repository root, for tools/dkl3 and roms.sha1 (default: parent of this file's folder)
  --list OLD NEW  print every stage difference between two builds and stop
                  (versions: us reva proto jpproto jp)

Every check prints ok or FAIL; the exit code is 1 if anything failed. Nothing is written.
"""
import argparse, collections, hashlib, importlib.util, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
VERSIONS = ('us', 'reva', 'proto', 'jpproto', 'jp')
OTHER_NAMES = {'proto': 'beta.gb', 'jpproto': 'dkl2jp.gb'}      # accepted as well


def load_module(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def fo(bank, addr):
    return addr if addr < 0x4000 else bank * 0x4000 + addr - 0x4000


def be(rom, o):
    return rom[o] << 8 | rom[o + 1]


class Stages:
    """Level and bonus stages of one ROM, read through the pointer table at 10:4001."""

    def __init__(self, rom, codecs, names):
        self.rom, self.codecs, self.names = rom, codecs, names
        self.tab = [be(rom, fo(0x10, 0x4001) + 2 * i) for i in range(8)]
        self.types = [rom[fo(0x1f, 0x4001) + 4 * i + 1] for i in range(0x58)]

    def far(self, table, i):
        o = fo(0x10, self.tab[table]) + 3 * i
        return self.rom[o], be(self.rom, o + 1)

    def object(self, rec):
        if rec[0] == 0:
            return ('Bananas/stars', rec[1], tuple(rec[2:2 + min(rec[1], 6)]))
        return (self.names.OBJECTS[self.types[rec[0]]], rec[1], tuple(rec[2:]))

    def stage(self, kind, i):
        rom, level = self.rom, kind == 'L'
        h = fo(0x10, be(rom, fo(0x10, self.tab[0 if level else 6]) + 2 * i))
        header = rom[h:h + (25 if level else 14)]
        m = self.codecs.level_map(rom, *self.far(1, header[0]))[0]
        w, hgt = m['width'], m['height']
        layout = fo(*self.far(5 if level else 7, header[2]))
        cells, objects, k = list(m['cells'][:w * hgt]), [], 0
        for j, c in enumerate(cells):
            if c & 0x80:
                entry = rom[layout + 3 * (m['objects'][k] & 0x7f):][:3]
                k += 1
                rec = rom[fo(*self.far(4, entry[1])) + 8 * entry[2]:][:8]
                cells[j] = entry[0] & 0x7f
                objects.append((j % w, j // w) + self.object(rec))
        return header, w, hgt, cells, objects

    def all(self):
        out = collections.OrderedDict()
        for kind, table in (('L', self.names.LEVELS), ('B', self.names.BONUS_STAGES)):
            for i, n in enumerate(table):
                out[n] = self.stage(kind, i)
        return out


def compare_stages(a, b):
    """name -> (header differs, size differs, changed blocks, removed objects, added objects)"""
    out = collections.OrderedDict()
    for n in a:
        x, y = a[n], b[n]
        if x == y:
            continue
        size = x[1:3] != y[1:3]
        blocks = None if size else [(j % x[1], j // x[1], p, q)
                                    for j, (p, q) in enumerate(zip(x[3], y[3])) if p != q]
        p, q = collections.Counter(x[4]), collections.Counter(y[4])
        out[n] = (x[0] != y[0], size, blocks, sorted((p - q).elements()), sorted((q - p).elements()))
    return out


FAILED = 0


def check(what, got, want):
    global FAILED
    good = got == want
    print('  %-4s %s' % ('ok' if good else 'FAIL', what))
    if not good:
        FAILED += 1
        print('       got  %r\n       want %r' % (got, want))


# stage -> what differs between the English prototype and v1.0
PROTO_LEVELS = '''SeabedShanty TotalRekoil LiftshaftLottery MillerInstinct RiverbankRiot PolarPitfalls FordKnocks
MinkyMischief RedwoodRampage SimianShimmy RockfaceChase FootlooseFalls HauntedHollows TropicalTightropes KarbineKaos
BazukaBombard KuchukaKarnage BarrelBoulevard UglyDucting WhiplashDash'''.split()
PROTO_BONUS = '''TotalRekoil_Bonus1 SurfaceTension_Bonus2 PolarPitfalls_Bonus2 FordKnocks_Bonus2 JettyJitters_Bonus2
RedwoodRampage_Bonus1 VertigoVerge_Bonus1 VertigoVerge_Bonus2 RockfaceChase_Bonus1 FootlooseFalls_Bonus1
StalagmiteFrights_Bonus2 HauntedHollows_Bonus2 JungleJeopardy_Bonus2 BazukaBombard_Bonus2 UglyDucting_Bonus2'''.split()
PROTO_TEXTS = ['TextCardsTime', 'TextFinalNeedCoins', 'TextFinalReady', 'Text_GameCompleted']
JP_LINES = ['Name_FootlooseFalls', 'TextPlayAgain', 'HintSurfaceTension', 'HintKarbineKaos', 'HintRicketyRapids',
            'HintWhiplashDash', 'TextSellTeleport', 'TextKRoolWatches']
JP_BLOCKS = ['TextLostWorldGate2', 'TextLostWorldGate3', 'TextLostWorldGate4']


def text_lines(raw, name):
    """the text itself: a line count or none, then $FF-ended lines; anything after is code"""
    if name.startswith('Name_'):
        n = 2 if raw[0] in b' ' and raw.count(b'\xff', 0, 24) > 1 else 1
        return raw.split(b'\xff')[:n]
    if raw[0] < 0x10:
        return raw[1:].split(b'\xff')[:raw[0]]
    n = {'TextLostWorldGate': 5, 'TextLostWorldOpen': 5, 'TextFinalNeedCoins': 5, 'TextFinalReady': 5,
         'TimeAttackMenuText': 16}.get(name, 1)
    return raw.split(b'\xff')[:n]


def layout_text(rom, o):
    """Japanese text: rows of glyph slots, $FE, glyph codes, $FF -> rows of glyph codes"""
    q = rom.index(b'\xfe', o)
    glyphs = rom[q + 1:rom.index(b'\xff', q)]
    return [[glyphs[c] for c in row] for row in rom[o:q].split(b'\xff')]


def block_text(rom, o):
    q = rom.index(b'\xff', o)
    return rom[o:q], rom[q + 1:rom.index(b'\xfe', q)]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--root', default=os.path.dirname(HERE))
    ap.add_argument('--roms')
    ap.add_argument('--list', nargs=2, metavar=('OLD', 'NEW'), choices=VERSIONS)
    a = ap.parse_args()
    tools = os.path.join(a.root, 'tools', 'dkl3')
    codecs = load_module(os.path.join(tools, 'codecs.py'), 'dkl3_codecs')
    names = load_module(os.path.join(tools, 'names.py'), 'dkl3_names')
    romdir = a.roms or os.path.join(a.root, 'baseroms')
    rom = {}
    for v in VERSIONS:
        p = os.path.join(romdir, v + '.gb')
        if not os.path.exists(p) and v in OTHER_NAMES:
            p = os.path.join(romdir, OTHER_NAMES[v])
        with open(p, 'rb') as f:
            rom[v] = f.read()
    stages = {v: Stages(rom[v], codecs, names).all() for v in (a.list or VERSIONS)}

    if a.list:
        old, new = a.list
        for n, (hdr, size, blocks, gone, added) in compare_stages(stages[old], stages[new]).items():
            x, y = stages[old][n], stages[new][n]
            print('%s: %dx%d -> %dx%d%s' % (n, x[1], x[2], y[1], y[2],
                                           '' if blocks is None else ', %d blocks changed' % len(blocks)))
            if hdr:
                print('  header %s\n      -> %s' % (x[0].hex(' '), y[0].hex(' ')))
            for q in blocks or ():
                print('  block (%d,%d) %02x -> %02x' % q)
            for sign, objs in (('-', gone), ('+', added)):
                for q in objs:
                    print('  %s (%d,%d) %s %s %s' % ((sign,) + q))
        return

    print('Cartridge headers')
    sums = {re.search(r'dkl3-(\w+)\.gb', l)[1]: l.split()[0]
            for l in open(os.path.join(a.root, 'roms.sha1')) if 'dkl3-' in l}
    for v in VERSIONS:
        check('%s SHA-1' % v, hashlib.sha1(rom[v]).hexdigest(), sums[v])
    want = {'us': (b'DONKEYKONGLAND 3', 3, 3, 1, 0, 512), 'reva': (b'DONKEYKONGLAND 3', 3, 3, 1, 1, 512),
            'proto': (b'DONKEYKONGLAND 3', 3, 3, 1, 0, 512), 'jpproto': (b'DONKEYKONGLAND 2', 3, 3, 0, 0, 512),
            'jp': (b'DONKEY KONGAD3J\xc0', 0, 0x1b, 0, 0, 1024)}
    for v in VERSIONS:
        r = rom[v]
        check('%s title, SGB flag, type, destination, version, KiB' % v,
              (r[0x134:0x144], r[0x146], r[0x147], r[0x14a], r[0x14c], len(r) // 1024), want[v])

    print('Stages (block maps, objects and headers of %d levels, bonus stages and warp rooms)' % len(stages['us']))
    d = compare_stages(stages['us'], stages['reva'])
    check('v1.0 -> v1.1: only Tundra Blunda differs', list(d), ['TundraBlunda'])
    x, y = stages['us']['TundraBlunda'], stages['reva']['TundraBlunda']
    check('Tundra Blunda: 215 -> 218 columns, 11 rows', (x[1:3], y[1:3]), ((215, 11), (218, 11)))
    check('Tundra Blunda: first 215 columns, objects and header unchanged',
          (x[0], x[3], sorted(x[4])),
          (y[0], [c for i, c in enumerate(y[3]) if i % 218 < 215], sorted(y[4])))
    check('v1.1, Japanese prototype and GBC release: no stage differs',
          (list(compare_stages(stages['reva'], stages['jpproto'])),
           list(compare_stages(stages['jpproto'], stages['jp']))), ([], []))
    d = compare_stages(stages['proto'], stages['us'])
    check('English prototype -> v1.0: the 20 levels in the table differ',
          sorted(n for n in d if '_' not in n), sorted(PROTO_LEVELS))
    check('English prototype -> v1.0: the 15 bonus stages in the table differ',
          sorted(n for n in d if '_' in n), sorted(PROTO_BONUS))
    check('of these, only three headers differ', sorted(n for n in d if d[n][0]),
          ['BarrelBoulevard', 'FordKnocks_Bonus2', 'HauntedHollows_Bonus2'])

    def letters(v, n):
        return ''.join(sorted('KONG'[o[4][0]] for o in stages[v][n][4] if o[2] == 'KongLetter'))
    levels = names.LEVELS
    check('letters in the English prototype: complete except in two levels',
          {n: letters('proto', n) for n in levels
           if letters('us', n) == 'GKNO' and letters('proto', n) != 'GKNO'},
          {'TropicalTightropes': 'KO', 'KuchukaKarnage': 'KN'})

    print('Collision and hit boxes')
    props = {'Snow': (0x6898, 0x6898, 412), 'Tree': (0x701c, 0x704c, 428), 'River': (0x6c80, 0x6cb0, 416),
             'Machine': (0x7664, 0x7694, 380)}

    def blocks(v, addr, n):
        o = fo(0x10, addr)
        return [rom[v][o + i:o + i + 4].hex() for i in range(0, n, 4)]
    p, q = blocks('us', 0x6898, 412), blocks('reva', 0x6898, 412)
    check('snow blocks $33 and $3E: empty -> solid in v1.1',
          {i: (s, t) for i, (s, t) in enumerate(zip(p, q)) if s != t},
          {0x33: ('00000000', '17001700'), 0x3e: ('00000000', '17001700')})
    n = {}
    for k in ('Tree', 'River', 'Machine'):
        pa, ua, ln = props[k]
        n[k] = sum(s != t for s, t in zip(blocks('proto', pa, ln), blocks('us', ua, ln)))
    check('blocks with other collision data in the English prototype', n, {'Tree': 30, 'River': 1, 'Machine': 1})
    hb = {v: rom[v][fo(0x1f, 0x5404):][:272] for v in VERSIONS}
    check('hit boxes: only sprites $77 and $78 differ, only in the English prototype',
          ({(i // 2): (hb['proto'][i], hb['us'][i]) for i in range(272) if hb['proto'][i] != hb['us'][i]},
           len({hb[v] for v in VERSIONS if v != 'proto'})), ({0x77: (0x33, 0x43), 0x78: (0x33, 0x43)}, 1))

    print('Texts and screens')
    index = json.load(open(os.path.join(tools, 'index.json')))
    idx = {v: {e[0]: e for e in index[v]} for v in VERSIONS}

    def raw(v, name):
        _, _, b, ad, ln = idx[v][name]
        return rom[v][fo(b, ad):fo(b, ad) + ln]
    texts = [n for n, e in idx['us'].items() if e[1] == 'text']
    check('v1.0 and v1.1: same English texts (%d)' % len(texts),
          [n for n in texts if text_lines(raw('us', n), n) != text_lines(raw('reva', n), n)], [])
    check('English prototype -> v1.0: texts that differ',
          [n for n in texts if text_lines(raw('us', n), n) != text_lines(raw('proto', n), n)], PROTO_TEXTS)

    def jp(v, kind, fn):
        return {n: fn(rom[v], fo(e[2], e[3])) for n, e in idx[v].items() if e[1] == kind}
    s, t = jp('jpproto', 'textlayout', layout_text), jp('jp', 'textlayout', layout_text)
    check('Japanese prototype -> GBC release: lines that differ (of %d)' % len(t),
          [n for n in s if s[n] != t[n]], JP_LINES)
    s, t = jp('jpproto', 'textblock', block_text), jp('jp', 'textblock', block_text)
    check('Japanese prototype -> GBC release: text blocks that differ (of %d)' % len(t),
          [n for n in s if s[n] != t[n]], JP_BLOCKS)

    def tiles(v):
        return {n: codecs.tiles(rom[v], e[2], e[3])[0] for n, e in idx[v].items() if e[1] == 'huffman'}
    pics = {v: tiles(v) for v in VERSIONS}

    def changed(o, w):
        return sorted(n for n in pics[o] if n in pics[w] and pics[o][n] != pics[w][n])
    check('v1.0 -> v1.1: only the title picture differs among %d compressed tile sets' % len(pics['us']),
          changed('us', 'reva'), ['TitleScreenTiles'])
    check('English prototype -> v1.0: no compressed tile set differs', changed('proto', 'us'), [])
    check('v1.1 -> Japanese prototype: title and file select tiles differ', changed('reva', 'jpproto'),
          ['FileSelectTiles', 'TitleScreenTiles'])
    check('Japanese prototype -> GBC release: no shared compressed tile set differs', changed('jpproto', 'jp'), [])
    check('the GBC release still holds the "DONKEY KONG LAND 2" title picture',
          pics['jp']['OldTitleTiles'] == pics['jpproto']['TitleScreenTiles'], True)
    check('sound bank $01 up to 01:7E31 is the same in all five',
          len({hashlib.sha1(rom[v][0x4000:0x7e32]).digest() for v in VERSIONS}), 1)

    print('Code constants')

    def at(v, b, ad, hexs):
        w = bytes.fromhex(hexs)
        return rom[v][fo(b, ad):][:len(w)] == w
    gate = re.compile(rb'\xf0[\xb4\xb5]\xfe\x42\x20.\xf0[\xb5\xb6]\xfe\x06', re.S)
    watches = re.compile(rb'\xf0[\xb5\xb6]\xfe\x06', re.S)
    check('"42 DK coins" test in front of the "6 watches" test (banks $02 and $03)',
          {v: tuple(len(gate.findall(rom[v][b * 0x4000:(b + 1) * 0x4000])) for b in (2, 3)) for v in VERSIONS},
          {'us': (1, 1), 'reva': (1, 1), 'proto': (0, 0), 'jpproto': (1, 1), 'jp': (1, 1)})
    check('the prototype tests the 6 watches only', tuple(
        len(watches.findall(rom['proto'][b * 0x4000:(b + 1) * 0x4000])) for b in (2, 3)), (1, 1))
    check('Arich swoop: collision type 2 in v1.0, 3 in v1.1',
          (at('us', 5, 0x7bc8, '0e02'), at('reva', 5, 0x7bc8, '0e03')), (True, True))
    check('credits loop: jp z in v1.0, jp in v1.1',
          (at('us', 5, 0x6845, 'cab367'), at('reva', 5, 0x6845, 'c3b367')), (True, True))
    check('GBC release: SGB bank $04 and banks $25-$3F are empty',
          (any(rom['jp'][4 * 0x4000 + 1:5 * 0x4000]), any(any(rom['jp'][b * 0x4000 + 1:(b + 1) * 0x4000]) for b in range(0x25, 0x40))),
          (False, False))

    print('%s' % ('all checks passed' if not FAILED else '%d check(s) FAILED' % FAILED))
    sys.exit(bool(FAILED))


if __name__ == '__main__':
    main()
