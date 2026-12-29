#!/usr/bin/env python3
"""Extract graphics, level maps, sprites, text and music from your own ROMs.

usage: python3 tools/extract_assets.py [-o FOLDER] [--only KIND,...] [--objects GROUP,...] [--grey] [VERSION...]

VERSION  us, reva, proto, jpproto, jp (default: every ROM found in baseroms/)
KIND     levels, sprites, metatiles, tiles, screens, palettes, text, sound
GROUP    what the second picture of each level, NAME_objects.png, shows: enemies, bosses, bananas, items, barrels,
         platforms, signs, triggers (invisible, drawn as boxes), all, or none for plain maps only.
         Default: everything that is visible in the game. The JSON files always list every object.
--grey   draw levels in Game Boy greys instead of Super Game Boy colours

Files go to assets/VERSION/ and stay out of git. Only Python 3 is needed.
"""
import argparse
import json
import os
import sys
from concurrent.futures import ProcessPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dkl3 import sound, text as textmod  # noqa: E402
from dkl3.image import GREY, Image, rgb555, tiles2bpp, tiles4bpp  # noqa: E402
from dkl3.names import LEVELS, MAPS, TILESETS  # noqa: E402
from dkl3.rom import GROUP_OF, OBJECT_GROUPS, OBJECT_SPRITES, OBP1_SPRITES, ROOT, TITLES, Rom, shades  # noqa: E402

VERSIONS = ['us', 'reva', 'proto', 'jpproto', 'jp']
KINDS = ['levels', 'sprites', 'metatiles', 'tiles', 'screens', 'palettes', 'text', 'sound']
BG_SHADES = shades(0x1b)        # background palette register while a level runs
TALL = ('HudDigits', 'HudLifeIcon', 'BananaTiles', 'BonusStar', 'HudCharacterIcon', 'HudBlankIcon',
        'MapSpriteTiles')


def write_json(path, value):
    """JSON with one line per innermost list, so maps stay readable in an editor."""
    def dump(v, ind):
        pad = ' ' * ind
        if isinstance(v, dict) and v:
            return '{\n' + ',\n'.join('%s %s: %s' % (pad, json.dumps(k), dump(x, ind + 1)) for k, x in v.items()) \
                + '\n' + pad + '}'
        if isinstance(v, list) and any(isinstance(x, (list, dict, str)) for x in v) and len(json.dumps(v)) > 90:
            return '[\n' + ',\n'.join(pad + ' ' + (dump(x, ind + 1) if isinstance(x, list)
                                                   else json.dumps(x, ensure_ascii=False)) for x in v) \
                + '\n' + pad + ']'
        return json.dumps(v, ensure_ascii=False)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(dump(value, 0) + '\n')


def folder(*parts):
    path = os.path.join(*parts)
    os.makedirs(path, exist_ok=True)
    return path


# ---------------------------------------------------------------- levels
def stage_palette(rom, stage, grey):
    """Colours of the background in one stage: SGB palette, GBC palettes or greys."""
    pals = rom.tileset(stage['tileset'])[6]
    if pals:
        return pals
    if grey:
        return BG_SHADES
    level = stage['name'].split('_')[0]
    packet = rom.asset('SGBPalette_' + level)
    return rgb555(packet[2:10])


def draw_block(rom, image, stage, m, x, y):
    _, tiles, plane, _, _, attrs, _ = rom.tileset(stage['tileset'])
    ids = rom.block(plane, m)
    att = rom.block(attrs, m) if attrs else bytes(16)
    for i, t in enumerate(ids):
        a = att[i]
        image.blit(tiles[t], 8, x + i % 4 * 8, y + i // 4 * 8, base=(a & 7) * 4,
                   hflip=bool(a & 0x20), vflip=bool(a & 0x40))


def object_sprite(info):
    """(sprite, frame) an object starts with, or None if it is invisible or unknown."""
    kind, args = info['type'], info['args']
    if kind == 0x14:
        return 0x36 + args[0], 0
    if kind == 0x07:
        return 0x35, args[0]
    if kind == 0x1c:
        return 0x73, max(0, (args[0] & 15) - 2)
    if kind in OBJECT_SPRITES:
        return OBJECT_SPRITES[kind], 0
    return None


def draw_frame(image, frame, x, y, base, cgb, hflip=False):
    for px, py, pixels in frame.back_to_front(cgb):
        image.blit(pixels, 8, x - px - 7 if hflip else x + px, y + py, base=base, skip=0, hflip=hflip)


def draw_marker(image, x, y, colour):
    """A crossed 16x16 box around the position of something invisible."""
    box = bytes(colour if i in (0, 15) or j in (0, 15) or i == j or i + j == 15 else 0
                for j in range(16) for i in range(16))
    image.blit(box, 16, x - 8, y - 8, skip=0)


def extract_level(job):
    version, path, stage, out, grey, show = job
    rom = Rom(version, path)
    data = rom.level_map(stage['map'])
    w, h = data['width'], data['height']
    cells = data['cells']
    layout = rom.layout(stage)
    objects, groups, seen = [], {}, 0
    blocks = bytearray(cells[:w * h])
    for i, c in enumerate(cells):
        if c & 0x80:
            oid = data['objects'][seen] & 0x7f
            seen += 1
            if oid not in groups:
                groups[oid] = rom.object_group(layout, oid)
            if i < w * h:
                blocks[i] = groups[oid]['block']
                objects.append((i % w, i // w, groups[oid]))
    palette = stage_palette(rom, stage, grey)
    image = Image(w * 32, h * 32, palette)
    cache = {}
    for i, m in enumerate(blocks):
        m &= 0x7f
        if m not in cache:
            cache[m] = Image(32, 32, palette)
            draw_block(rom, cache[m], stage, m, 0, 0)
        image.blit(bytes(cache[m].px), 32, i % w * 32, i // w * 32)
    name = '%02d_%s' % (stage['id'], stage['name'])
    image.save(os.path.join(out, name + '.png'))

    # second picture with the objects where the game first places them
    slots = {}
    full = list(palette)

    def base_for(colours):
        key = tuple(colours[1:])
        if key not in slots:
            slots[key] = len(full)
            full.extend([(0, 0, 0)] + list(key))
        return slots[key]
    banana = 'BonusStarTiles' if stage.get('type') == 'Collect the Stars' else 'BananaTiles'
    tall = tiles2bpp(rom.asset(banana)[:32])
    listing = []
    for bx, by, info in objects:
        entry = dict(x=bx, y=by, id=info['id'])
        group = 'bananas' if info['kind'] == 'collectibles' else GROUP_OF.get(info['type'], 'triggers')
        entry['group'] = group
        if info['kind'] == 'collectibles':
            entry['what'] = 'stars' if banana[1] == 'o' else 'bananas'
            entry['at'] = [[bx * 32 + x, by * 32 + y] for x, y in info['items']]
            colours = object_colours(rom, None, palette, grey)
            for x, y in entry['at'] if group in show else ():
                image.blit(tall[0] + tall[1], 8, x - 4, y - 12, base=base_for(colours), skip=0)
        else:
            y = info['y'] or rom.default_object_y(stage['tileset'])
            entry['what'], entry['at'] = info['name'], [bx * 32 + info['x'], by * 32 + y]
            entry['args'] = info['args']
            if group not in show:
                listing.append(entry)
                continue
            found = object_sprite(info)
            frames = rom.sprite(found[0]) if found else None
            if frames:
                frame = frames[min(found[1], len(frames) - 1)]
                draw_frame(image, frame, *entry['at'],
                           base_for(object_colours(rom, found[0], palette, grey)), rom.cgb)
            else:
                draw_marker(image, *entry['at'], base_for([(0, 0, 0), (255, 0, 0), (255, 0, 0), (255, 0, 0)]) + 1)
        listing.append(entry)
    if show:
        image.palette = full
        image.save(os.path.join(out, name + '_objects.png'))
    rows = [cells[y * w:(y + 1) * w].hex(' ') for y in range(h)]
    write_json(os.path.join(out, name + '.json'),
               dict(stage, width=w, height=h, note='rows: metatile numbers; $80 and up mark a cell that takes the '
                    'next number of object_ids (id + $80)', rows=rows, extra_cells=cells[w * h:].hex(' '),
                    object_ids=data['objects'].hex(' '),
                    groups=[groups[k] for k in sorted(groups)], objects=listing))
    return name


def object_colours(rom, sprite, level, grey):
    """Colours of a sprite inside a level. sprite is None for bananas and stars."""
    if rom.cgb:
        return rgb555(rom.bytes(0x06, 0x7e60 + 8 * 6, 8)) if sprite is None else rom.sprite_palette(sprite)
    if grey:
        return shades(0x6c) if sprite is None else rom.sprite_palette(sprite)
    # the Super Game Boy colours sprites with the background's four colours
    order = (0, 0, 2, 3) if sprite in OBP1_SPRITES else (0, 0, 1, 2)
    return [level[i] for i in order]


# ---------------------------------------------------------------- sprites
def sheet(images, palette, clear, columns=8):
    """Images on a grid of equal cells."""
    cw, ch = max(i.w for i in images) + 2, max(i.h for i in images) + 2
    cols = min(columns, len(images))
    out = Image(cw * cols, ch * ((len(images) + cols - 1) // cols), palette, fill=clear or 0, clear=clear)
    for n, im in enumerate(images):
        out.paste(im, n % cols * cw + 1, n // cols * ch + 1)
    return out


def extract_sprites(rom, out):
    done = {}
    for n in range(0x89):
        frames = rom.sprite(n)
        if not frames:
            continue
        name = '%02X_%s' % (n, rom.sprite_name(n))
        place = folder(out, name)
        palette = rom.sprite_palette(n)
        x0, y0 = min(f.x0 for f in frames), min(f.y0 for f in frames)
        x1, y1 = max(f.x1 for f in frames), max(f.y1 for f in frames)
        images, info = [], []
        for i, f in enumerate(frames):
            im = Image(x1 - x0, y1 - y0, palette, clear=0)      # same origin in every frame
            draw_frame(im, f, -x0, -y0, 0, rom.cgb)
            im.save(os.path.join(place, 'frame_%02d.png' % i))
            images.append(im)
            info.append(dict(tiles='%02x:%04x' % (f.bank, f.addr), pieces=[[p[0], p[1]] for p in f.pieces]))
        sheet(images, palette, 0).save(os.path.join(out, name + '.png'))
        write_json(os.path.join(place, 'layout.json'),
                   dict(sprite=n, name=rom.sprite_name(n), origin=[-x0, -y0], note='pieces: x, y of each 8x16 '
                        'tile pair from the object position; tiles follow in the same order, 32 bytes each',
                        frames=info))
        done[name] = len(frames)
    return '%d sprites, %d frames' % (len(done), sum(done.values()))


# ---------------------------------------------------------------- tiles, metatiles, screens
def tile_sheet(data, palette, tall=False, columns=16):
    tiles = tiles2bpp(data)
    if tall:
        tiles = [a + b for a, b in zip(tiles[::2], tiles[1::2])]
    rows = (len(tiles) + columns - 1) // columns
    step = 16 if tall else 8
    im = Image(min(columns, len(tiles)) * 8, max(rows, 1) * step, palette)
    for i, t in enumerate(tiles):
        im.blit(t, 8, i % columns * 8, i // columns * step)
    return im


def extract_tiles(rom, out):
    n = 0
    for name, kind, bank, addr, size in rom.index:
        if kind not in ('huffman', '2bpp') or name.startswith('SGBBorder'):
            continue
        tall = name.startswith(TALL)
        tile_sheet(rom.asset(name), GREY, tall).save(os.path.join(out, name + '.png'))
        n += 1
    return '%d tile sheets' % n


def extract_metatiles(rom, out):
    for n, name in enumerate(TILESETS):
        _, _, plane, count, props, attrs, pals = rom.tileset(n)
        stage = dict(tileset=n)
        im = Image(16 * 34, (count + 15) // 16 * 34, pals or BG_SHADES)
        blocks = []
        for m in range(count):
            draw_block(rom, im, stage, m, m % 16 * 34 + 1, m // 16 * 34 + 1)
            entry = dict(id='%02x' % m, tiles=rom.block(plane, m).hex(' '), collision=props[4 * m:4 * m + 4].hex(' '))
            if attrs:
                entry['attributes'] = rom.block(attrs, m).hex(' ')
            blocks.append(entry)
        im.save(os.path.join(out, name + '.png'))
        write_json(os.path.join(out, name + '.json'),
                   dict(tileset=name, note='tiles: 4x4 tile numbers, row by row', metatiles=blocks))
    return '%d metatile sets' % len(TILESETS)


def draw_screen(tiles, tilemap, palette, attributes=None):
    w, h, cells = tilemap
    im = Image(w * 8, h * 8, palette)
    for i, t in enumerate(cells):
        a = attributes[i] if attributes and i < len(attributes) else 0
        t += 256 if a & 8 else 0
        if t < len(tiles):
            im.blit(tiles[t], 8, i % w * 8, i // w * 8, base=(a & 7) * 4, hflip=bool(a & 0x20), vflip=bool(a & 0x40))
    return im


# tile sheet / tilemap names that share a stem, and the colour attribute map used by the GBC release
COLOUR = {'SheepyShop': 'SheepyShop', 'BashTheBaddies': 'BashTheBaddies', 'FindTheToken': 'FindTheToken',
          'CollectTheStars': 'CollectTheStars', 'FileSelect': 'FileSelect', 'Trophy': 'TimeAttackComplete',
          'TimeAttackMenu': 'TimeAttackMenu', 'WrinklyRefuge': 'WrinklyRefuge', 'GameOver': 'GameOver',
          'MatchingGame': 'CardGame', 'KRoolPicture': 'LostWorldGate', 'TimeAttackUnlock': 'KRoolFarewell',
          'OldTitle': 'OldTitle'}
WORLDS = ['CapeCodswallop', 'PrimatePlains', 'BlackforestPlateau', 'GreatApeLakes', 'TinCanValley', 'LostWorld',
          'Overview']


def screen_tiles(rom, name):
    """The 256 background tiles, with the letters at the place most screens load them."""
    data = rom.asset(name)[:4096]
    font = b''.join(rom.asset(n) for n in ('FontLetters', 'FontDigits', 'FontPunctuation', 'FontColon'))
    data = data.ljust(4096, b'\0')
    if len(rom.asset(name)) <= 0xa0 * 16:
        data = data[:0xa00] + font + data[0xa00 + len(font):]
    return tiles2bpp(data)


def extract_screens(rom, out):
    n = 0
    for name, kind, bank, addr, size in rom.index:
        if kind == 'tilemap':
            stem = name.replace('Tilemap', 'Tiles')
            palette, attrs = BG_SHADES, None
            base = stem.split('Tiles')[0]
            key = 'WorldMap%d' % WORLDS.index(name.split('_')[1]) if name.startswith('WorldMap') else COLOUR.get(base)
            if rom.cgb and 'AttributeMap_%s' % key in rom.assets:
                aw, ah, attrs = rom.asset('AttributeMap_' + key)
                w, h, _ = rom.asset(name)
                attrs = [attrs[y * aw + x] if x < aw and y < ah else 0 for y in range(h) for x in range(w)]
                palette = rgb555(rom.asset('ScreenPalettes_' + key))
            draw_screen(screen_tiles(rom, stem), rom.asset(name), palette, attrs).save(
                os.path.join(out, name.replace('Tilemap', '') + '.png'))
            n += 1
    if rom.cgb:
        for stem in ('Title', 'Logo', 'Lockout'):
            end = '_GBC' if stem == 'Title' else ''
            # part 1 is loaded to $8800 (tiles $80-$FF), part 2 to $9000 (tiles $00-$7F)
            tiles = tiles2bpp(rom.asset(stem + 'Tiles2' + end) + rom.asset(stem + 'Tiles1' + end))
            attrs = '%sAttributeMap%s' % (stem, end)
            pal = '%sPalettes%s' % (stem, end)
            w, h, cells = rom.asset(stem + 'Tilemap' + end)
            cells = b''.join(cells[y * w:y * w + 20] for y in range(18))
            at = None
            if attrs in rom.assets:
                at = b''.join(rom.asset(attrs)[2][y * w:y * w + 20] for y in range(18))
            draw_screen(tiles, (20, 18, cells), rgb555(rom.asset(pal)) if pal in rom.assets else BG_SHADES, at).save(
                os.path.join(out, stem + 'Screen.png'))
            n += 1
        for name, kind, *_ in rom.index:        # colour layouts without a picture
            if name.startswith('AttributeMap_Unused'):
                w, h, cells = rom.asset(name)
                pal = rgb555(rom.asset(name.replace('AttributeMap', 'ScreenPalettes')))
                im = Image(w * 8, h * 8, pal)
                quad = bytes(x // 4 + y // 4 * 2 for y in range(8) for x in range(8))
                for i, a in enumerate(cells):
                    im.blit(quad, 8, i % w * 8, i // w * 8, base=(a & 7) * 4)
                im.save(os.path.join(out, name + '.png'))
                n += 1
    else:
        tiles = tiles4bpp(rom.asset('SGBBorderTiles0').ljust(4096, b'\0') + rom.asset('SGBBorderTiles1'))
        data = rom.asset('SGBBorderMap')
        palette = rgb555(data[0x800:].ljust(128, b'\0'))
        im = Image(256, 224, palette)
        for i in range(32 * 28):
            v = data[2 * i] | data[2 * i + 1] << 8
            t = v & 0x3ff
            if t < len(tiles):
                im.blit(tiles[t], 8, i % 32 * 8, i // 32 * 8, base=((v >> 10 & 7) - 4) % 4 * 16,
                        hflip=bool(v & 0x4000), vflip=bool(v & 0x8000))
        im.save(os.path.join(out, 'SuperGameBoyBorder.png'))
        n += 1
    return '%d screens' % n


# ---------------------------------------------------------------- palettes, text, sound
def extract_palettes(rom, out):
    """Colour tables as JSON, plus one swatch picture (one row per palette set)."""
    result, rows = {}, []
    for name, kind, *_ in rom.index:
        if kind == 'rgb555':
            colours = rgb555(rom.asset(name))
        elif kind == 'sgbpal':
            colours = rgb555(rom.asset(name)[2:16])
        else:
            continue
        result[name] = ['#%02x%02x%02x' % c for c in colours]
        rows.append(colours)
    palette = sorted({c for r in rows for c in r})[:256]
    if rows:
        im = Image(max(len(r) for r in rows) * 8, len(rows) * 8, palette or GREY)
        for y, r in enumerate(rows):
            for x, c in enumerate(r):
                if c in palette:
                    im.blit(bytes([palette.index(c)]) * 64, 8, x * 8, y * 8)
        im.save(os.path.join(out, 'palettes.png'))
    write_json(os.path.join(out, 'palettes.json'), result)
    return '%d palettes' % len(result)


def extract_text(rom, out):
    result = {}
    for name, kind, bank, addr, size in rom.index:
        if kind.startswith('text'):
            result[name] = textmod.decode(kind, rom.asset(name))
    with open(os.path.join(out, 'text.txt'), 'w', encoding='utf-8') as f:
        for name, lines in result.items():
            f.write('[%s]\n%s\n\n' % (name, '\n'.join(lines)))
    return '%d texts' % len(result)


def extract_sound(rom, out):
    """Songs as listings and MIDI files, sound effects as listings."""
    data, songs = rom.data, 0
    todo = [('song_%02X' % n, n, False) for n in sound.SONGS]
    todo += [('unused_song_%d' % n, n, True) for n in range(1, len(sound.UNUSED_SONGS) + 1)]
    for name, n, unused in todo:
        with open(os.path.join(out, name + '.txt'), 'w', encoding='utf-8') as f:
            f.write(sound.list_unused_song(data, n) if unused else sound.list_song(data, n))
        midi = sound.export_midi(data, n, unused=unused)
        if b'\x90' in midi:                         # skip the silent songs
            with open(os.path.join(out, name + '.mid'), 'wb') as f:
                f.write(midi)
        songs += 1
    with open(os.path.join(out, 'sound_effects.txt'), 'w', encoding='utf-8') as f:
        f.write('\n'.join([sound.list_sfx(data, n) for n in range(1, sound.SFX_COUNT + 1)]
                          + [sound.list_unused_sfx(data, n) for n in range(1, len(sound.UNUSED_SFX) + 1)]))
    return '%d songs, %d sound effects' % (songs, sound.SFX_COUNT + len(sound.UNUSED_SFX))


SIMPLE = {'sprites': extract_sprites, 'metatiles': extract_metatiles, 'tiles': extract_tiles,
          'screens': extract_screens, 'palettes': extract_palettes, 'text': extract_text, 'sound': extract_sound}


def run_simple(job):
    version, path, kind, out = job
    return '%s: %s' % (version, SIMPLE[kind](Rom(version, path), out))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('versions', nargs='*', metavar='VERSION')
    ap.add_argument('-o', '--out', default=os.path.join(ROOT, 'assets'))
    ap.add_argument('--only', default=','.join(KINDS))
    ap.add_argument('--objects', metavar='GROUP,...',
                    default=','.join(g for g in OBJECT_GROUPS if g != 'triggers'))
    ap.add_argument('--grey', action='store_true')
    args = ap.parse_args()
    kinds = args.only.split(',')
    show = {'all': list(OBJECT_GROUPS), 'none': []}.get(args.objects, args.objects.split(','))
    bad = [k for k in kinds if k not in KINDS] + [v for v in args.versions if v not in VERSIONS] \
        + [g for g in show if g not in OBJECT_GROUPS]
    if bad:
        ap.error('unknown: ' + ', '.join(bad))
    have = [v for v in args.versions or VERSIONS if os.path.exists(os.path.join(ROOT, 'baseroms', v + '.gb'))]
    if not have:
        sys.exit('No ROMs in baseroms/. Import yours with: python3 tools/setup_roms.py FOLDER')
    for v in args.versions:
        if v not in have:
            sys.exit('baseroms/%s.gb is missing (%s)' % (v, TITLES[v]))
    with ProcessPoolExecutor() as pool:
        jobs, levels = [], []
        for v in have:
            rom = Rom(v)
            for k in kinds:
                if k == 'levels':
                    for s in rom.stages():
                        place = folder(args.out, v, 'levels', 'bonus' if s['bonus'] else 'main')
                        levels.append(pool.submit(extract_level, (v, rom.path, s, place, args.grey, show)))
                else:
                    jobs.append(pool.submit(run_simple, (v, rom.path, k, folder(args.out, v, k))))
        for j in jobs:
            print(j.result())
        for j in levels:
            j.result()
        if levels:
            print('%d levels and bonus stages' % len(levels))
    print('Done:', args.out)


if __name__ == '__main__':
    main()
