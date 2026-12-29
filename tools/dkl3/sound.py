"""Readable listings and MIDI export of the music and sound effects.

Only the standard library is needed. Every function takes the bytes of one of the five ROMs.

    list_song(rom, n)          song n of the song table ($00-$2a and $2f)
    list_unused_song(rom, n)   unused song n (1-5) of bank $1c
    list_sfx(rom, n)           sound effect n ($01-$29)
    list_unused_sfx(rom, n)    sound effect n (1-9) that has no entry in the pointer table
    export_midi(rom, n)        song n as a type 1 MIDI file, one track per channel
    export_midi(rom, n, unused=True)   the same for an unused song

The listings use the commands and the note names of include/sound.inc. Streams are followed the way
the sound engine runs them, because a note is one byte or two bytes long depending on the
fixed_length and variable_length commands that ran before it.
"""
import functools
import math
import struct

# The sound data sits at the same place in all five ROMs. Bank 1 file offsets equal the addresses.
NOTE_TABLE = 0x4601
SFX_POINTERS = 0x48AE
SFX_COUNT = 41
UNUSED_SFX = (0x4782, 0x478D, 0x4796, 0x479D, 0x47AA, 0x47B1, 0x47B8, 0x47C5, 0x47D0)
SONG_TEMPOS = 0x4D71
SONG_POINTERS = 0x4D9C
SONGS = tuple(range(0x2B)) + (0x2F,)
UNUSED_ROM = 0x1C * 0x4000          # five more songs, stored in bank $1c ...
UNUSED_RAM = 0xD000                 # ... but addressed as if they stood here
UNUSED_SIZE = 0xA75
UNUSED_SONGS = (
    (0xD000, 0xD13C, 0xD197, 0xD1F8),
    (0xD240, 0xD2FE, 0xD379, 0xD40B),
    (0xD497, 0xD517, 0xD59A, 0xD612),
    (0xD649, 0xD741, 0xD7CE, 0xD82B),
    (0xD864, 0xD8F4, 0xD962, 0xDA07),
)
UPDATES_PER_SECOND = 59.73
CHANNELS = ('pulse 1', 'pulse 2', 'wave', 'noise')
SONG_USE = {
    0x00: 'silence',
    0x01: 'silence, never requested',
    0x02: 'title screen',
    0x03: 'file select',
    0x04: 'world map',
    0x05: 'shop',
    0x06: 'bonus stage intro text',
    0x07: 'bonus stages',
    0x08: 'success jingle',
    0x09: 'bonus stage failed jingle',
    0x0A: 'silence, never requested',
    0x0B: 'Red Wharf, Ford Knocks, Jetty Jitters',
    0x0C: 'Koco Channel, Riverbank Riot, Surface Tension',
    0x0D: 'Karbine Kaos, Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard',
    0x0E: 'Minky Mischief, Redwood Rampage, Simian Shimmy',
    0x0F: 'Vertigo Verge, Rockface Chase, Clifftop Critters',
    0x10: 'Seabed Shanty, Coral Quarrel, Deep Reef Grief',
    0x11: 'Total Rekoil, Liftshaft Lottery, Miller Instinct',
    0x12: 'Black Ice Blitz, Whiplash Dash',
    0x13: 'Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble',
    0x14: 'never requested',
    0x15: 'Polar Pitfalls, Tundra Blunda, Rocketeer Rally, Footloose Falls, Rickety Rapids',
    0x16: 'Stalagmite Frights, Haunted Hollows, Ghoulish Grotto, Ugly Ducting',
    0x17: 'silence, never requested',
    0x18: 'silence, never requested',
    0x19: 'life lost jingle',
    0x1A: 'level exit jingle',
    0x1B: "Barbos Bastion, Bleak Magic, Arich Attack, Krazy Kaos, K. Rool Duel, K. Rool's Last "
          'Stand',
    0x1C: 'save screen (Wrinkly)',
    0x1D: 'game completed, credits and other screens',
    0x1E: 'game over',
    0x1F: 'song $0b entered after its intro',
    0x20: 'song $0c entered after its intro',
    0x21: 'song $0d entered after its intro',
    0x22: 'song $0e entered after its intro',
    0x23: 'song $0f entered after its intro',
    0x24: 'song $10 entered after its intro',
    0x25: 'song $11 entered after its intro',
    0x26: 'song $12 entered after its intro',
    0x27: 'song $13 entered after its intro',
    0x28: 'song $14 entered after its intro; never requested',
    0x29: 'song $15 entered after its intro',
    0x2A: 'song $16 entered after its intro',
    0x2F: 'song $1b with the tempo byte read from past the end of the tempo table',
}

# opcode: (name, arguments). Argument kinds: x hex byte, u number, s signed number, n note,
# w waveform number * 16, l little-endian pointer, b big-endian pointer, r backwards distance
COMMANDS = {
    0x00: ('music_end', ''), 0x01: ('music_jump', 'b'), 0x02: ('jumpback', 'r'),
    0x03: ('instrument', 'xxx'), 0x04: ('callsub', 'ul'), 0x05: ('endsub', ''),
    0x06: ('pan_left', ''), 0x07: ('pan_right', ''), 0x08: ('pan_center', ''),
    0x09: ('sweep', 'x'), 0x0A: ('fixed_length', 'u'), 0x0B: ('variable_length', ''),
    0x0C: ('vibrato', 'uus'), 0x0D: ('vibrato_off', ''),
    0x0E: ('pitch_slide', 'uusuu'), 0x0F: ('pitch_slide_alt', 'uusuu'),
    0x10: ('pitch_slide_simple', 'uus'), 0x11: ('set_tempo', 'x'), 0x12: ('add_tempo', 's'),
    0x13: ('transpose', 's'), 0x14: ('add_transpose', 's'), 0x15: ('transpose_all', 's'),
    0x16: ('vibrato_delayed', 'uusu'),
    0x26: ('callsub 1', 'l'), 0x27: ('callsub 2', 'l'), 0x28: ('callsub 4', 'l'),
    0x29: ('callsub 6', 'l'), 0x2A: ('duty_envelope', 'xx'), 0x2B: ('fixed_length 2', ''),
    0x2C: ('fixed_length 1', ''), 0x2D: ('callsub 8', 'l'), 0x2E: ('fixed_length 8', ''),
    0x2F: ('callsub 16', 'l'), 0x31: ('callsub 3', 'l'), 0x32: ('endsub_variable_length', ''),
    0x33: ('duty 0', 'x'), 0x34: ('duty 1', 'x'), 0x35: ('duty 2', 'x'),
    0x36: ('alternate_volumes', 'x'), 0x37: ('alternate_volumes_off', ''),
    0x38: ('fixed_length 6', ''), 0x39: ('endsub_reset_note', ''), 0x3A: ('loop2_end', ''),
    0x3B: ('load_wave', 'w'), 0x3C: ('alternate_volumes $5a', ''),
    0x3D: ('alternate_volumes $48', ''), 0x3E: ('endsub_pan_center', ''),
    0x3F: ('envelope', 'x'), 0x40: ('set_duty', 'x'), 0x41: ('fixed_length 4', ''),
    0x43: ('reset_note', ''), 0x44: ('repeat_note', 'nu'), 0x45: ('transpose2', 's'),
    0x46: ('loop1_begin', 'u'), 0x47: ('loop1_end', ''), 0x48: ('endsub_transpose_reset', ''),
    0x49: ('callsub_single', 'l'), 0x4A: ('endsub_single', ''),
    0x4B: ('endsub_single_variable_length', ''), 0x4C: ('endsub_single_reset_note', ''),
    0x4D: ('endsub_single_pan_center', ''), 0x4E: ('endsub_single_transpose_reset', ''),
    0x4F: ('transpose 0', ''), 0x50: ('transpose 12', ''), 0x51: ('loop2_begin', 'u'),
}
for _v in range(1, 16):
    COMMANDS[0x18 if _v == 2 else 0x17 if _v == 1 else 0x16 + _v] = ('volume %d' % _v, '')
SFX_COMMANDS = {
    0x00: ('sfx_end', ''), 0x02: ('sfx_instrument', 'xxx'), 0x04: ('sfx_vibrato', 'usuu'),
    0x06: ('sfx_pitch_slide', 'uuusu'), 0x08: ('sfx_sweep', 'x'),
}
CALLS = {0x26: 1, 0x27: 2, 0x31: 3, 0x28: 4, 0x29: 6, 0x2D: 8, 0x2F: 16}
RETURNS = (0x05, 0x32, 0x39, 0x3E, 0x48)
SINGLE_RETURNS = (0x4A, 0x4B, 0x4C, 0x4D, 0x4E)
FIXED = {0x0B: 0, 0x43: 0, 0x32: 0, 0x39: 0, 0x4B: 0, 0x4C: 0,
         0x2C: 1, 0x2B: 2, 0x41: 4, 0x38: 6, 0x2E: 8}
ARG_SIZE = {'l': 2, 'b': 2}
NOISE_ONLY = (48, 50)               # pitches 48 and 50 also serve as drum notes


class SoundError(ValueError):
    pass


def args_size(kinds):
    return sum(ARG_SIZE.get(k, 1) for k in kinds)


def note_name(index, noise=False):
    """Name of a note as in include/sound.inc; index is the note byte without bit 7."""
    if 61 <= index < 80 or (noise and index in NOISE_ONLY):
        return 'NOISE_%d' % index
    if 1 <= index <= 60:
        return ('C_', 'C#', 'D_', 'D#', 'E_', 'F_', 'F#', 'G_', 'G#', 'A_', 'A#', 'B_')[(index - 1) % 12] \
            + str(2 + (index - 1) // 12)
    return '$%02x' % index          # outside the note table


def note_text(byte, length, noise=False):
    index = byte & 0x7F
    words = [note_name(index, noise)] if index else []
    if length is not None:
        words.append('%d' % length)
    return ('note' if index else 'rest') + (' ' + ', '.join(words) if words else '')


class Memory:
    """Bytes as the sound engine sees them: bank 1, or the unused songs at $D000."""

    def __init__(self, rom, ram=False):
        if len(rom) < 0x80000:
            raise SoundError('not a full ROM image')
        self.rom = rom
        self.ram = ram

    def __getitem__(self, address):
        if self.ram and address >= UNUSED_RAM:
            if address >= UNUSED_RAM + UNUSED_SIZE:
                raise SoundError('stream leaves the data at $%04x' % address)
            return self.rom[UNUSED_ROM + address - UNUSED_RAM]
        if not 0x4000 <= address < 0x8000:
            raise SoundError('bad stream address $%04x' % address)
        return self.rom[address]

    def word(self, address):
        return self[address] | self[address + 1] << 8


def decode(mem, pc, commands=COMMANDS):
    """Command at pc -> (opcode, argument values, size, target address or None)."""
    op = mem[pc]
    if op not in commands:
        raise SoundError('bad command $%02x at $%04x' % (op, pc))
    kinds = commands[op][1]
    values = []
    target = None
    p = pc + 1
    for kind in kinds:
        if kind == 'l':
            target = mem.word(p)
        elif kind == 'b':
            target = mem[p] << 8 | mem[p + 1]
        elif kind == 'r':
            target = p + mem[p] - 256
        else:
            values.append(mem[p])
        p += ARG_SIZE.get(kind, 1)
    return op, values, p - pc, target


def command_text(op, values, label=None, commands=COMMANDS, ram=False):
    name, kinds = commands[op]
    words = []
    rest = iter(values)
    for kind in kinds:
        if kind in 'lbr':
            words.append(label)
            if ram and kind != 'r':
                first, _, count = name.partition(' ')
                name = first + '_ram' + (' ' + count if count else '')
            continue
        value = next(rest)
        if kind == 'x':
            words.append('$%02x' % value)
        elif kind == 's':
            words.append('%d' % (value - 256 if value > 127 else value))
        elif kind == 'n':
            words.append(note_name(value & 0x7F))
        elif kind == 'w':
            words.append('%d' % (value // 16) if value % 16 == 0 else '$%02x / 16.0' % value)
        else:
            words.append('%d' % value)
    if not words:
        return name
    return name + (', ' if ' ' in name else ' ') + ', '.join(words)


class Run:
    """Result of running one channel."""

    def __init__(self):
        self.lines = {}             # address -> (size, text with {} for the label, target or None)
        self.targets = {}           # address -> 'sub', 'loop' or 'jump'
        self.notes = []             # (tick, length, pitch index, volume 0-15, length counter in seconds or None)
        self.first_pass = None      # ticks until the end of the first pass
        self.loop = None            # length of the loop in ticks, None if the stream ends
        self.loop_to = None         # address the last jump goes to


def run_channel(mem, start, channel=0, until=None):
    """Run a stream like the engine does. Without `until`, stop at the end or when the state repeats;
    with it, stop at that tick."""
    out = Run()
    pc = start
    ticks = 0
    fixed = transpose = transpose2 = 0
    volume = duty = envelope = flags = pair = 0
    stack = []
    single = None
    loops = {1: [0, 0], 2: [0, 0]}
    seen = {}

    def play(byte, at):
        nonlocal ticks, pair, volume
        index = byte & 0x7F
        size = 0
        if fixed:
            length = fixed
        else:
            length = mem[at]
            size = 1
        now = volume
        if pair:
            pair = (pair << 4 | pair >> 4) & 0xFF
            now = pair & 0xF0
        if index:
            if channel == 2:
                level = {0x20: 15, 0x40: 8, 0x60: 4}.get(now & 0x60, 0)
            else:
                level = now >> 4
            cut = None
            if flags & 0x40:
                cut = (256 - duty) / 256 if channel == 2 else (64 - (duty & 63)) / 256
            out.notes.append((ticks, length or 256, (index + transpose + transpose2) & 0x7F, level, cut))
        ticks += length or 256
        return size, (None if fixed else length)

    for _ in range(1000000):
        if until is not None and ticks >= until:
            return out
        byte = mem[pc]
        if byte >= 0x80:
            size, length = play(byte, pc + 1)
            out.lines[pc] = (1 + size, note_text(byte, length, channel == 3), None)
            pc += 1 + size
            continue
        op, val, size, target = decode(mem, pc)
        out.lines[pc] = (size, command_text(op, val, '{}', ram=mem.ram), target)
        nxt = pc + size
        if op == 0x00:
            if out.first_pass is None:
                out.first_pass = ticks
            return out
        if op in (0x01, 0x02):
            out.targets.setdefault(target, 'jump' if op == 1 else 'loop')
            if target <= pc:
                state = (pc, fixed, transpose, transpose2, volume, duty, envelope, flags, pair,
                         tuple(tuple(x) for x in stack), str(loops))
                if state in seen and until is None:
                    out.loop = ticks - seen[state]
                    out.loop_to = target
                    return out
                seen.setdefault(state, ticks)
                if out.first_pass is None:
                    out.first_pass = ticks
            nxt = target
        elif op == 0x04 or op in CALLS:
            out.targets[target] = 'sub'
            stack.append([val[0] if op == 0x04 else CALLS[op], nxt, target])
            nxt = target
        elif op in RETURNS:
            if not stack:
                raise SoundError('return without a call at $%04x' % pc)
            frame = stack[-1]
            frame[0] = (frame[0] - 1) & 0xFF
            nxt = frame[2]
            if not frame[0]:
                nxt = frame[1]
                stack.pop()
        elif op == 0x49:
            out.targets[target] = 'sub'
            single = nxt
            nxt = target
        elif op in SINGLE_RETURNS:
            if single is None:
                raise SoundError('return without a call at $%04x' % pc)
            nxt = single
        elif op in (0x46, 0x51):
            loops[1 if op == 0x46 else 2] = [val[0], nxt]
        elif op in (0x47, 0x3A):
            loop = loops[1 if op == 0x47 else 2]
            loop[0] = (loop[0] - 1) & 0xFF
            if loop[0]:
                nxt = loop[1]
        elif op == 0x44:
            for _i in range(val[1] or 256):
                extra, length = play(val[0] | 0x80, nxt)
                if extra:
                    out.lines[nxt] = (1, 'db %d' % length, None)
                nxt += extra
        if op == 0x0A:
            fixed = val[0]
        elif op in FIXED:
            fixed = FIXED[op]
        if op in (0x39, 0x43, 0x4C, 0x37):
            pair = 0
        if op == 0x13:
            transpose = val[0]
        elif op == 0x15:
            transpose = val[0]      # the engine also changes the other three channels; no song uses it
        elif op == 0x14:
            transpose = (transpose + val[0]) & 0xFF
        elif op in (0x4F, 0x48, 0x4E):
            transpose = 0
        elif op == 0x50:
            transpose = 12
        elif op == 0x45:
            transpose2 = val[0]
        elif op in (0x03, 0x2A):
            duty, envelope = val[0], val[1]
            volume = envelope & 0xF0
            if op == 0x03:
                flags = val[2]
        elif op in (0x33, 0x34, 0x35):
            duty, envelope = (op - 0x33) << 6, val[0]
            volume = envelope & 0xF0
        elif op == 0x3F:
            envelope = val[0]
            volume = envelope & 0xF0
        elif op == 0x40:
            duty = val[0]
        elif 0x17 <= op <= 0x25:
            volume = {0x17: 1, 0x18: 2}.get(op, op - 0x16) << 4
            pair = 0
        elif op in (0x36, 0x3C, 0x3D):
            pair = val[0] if op == 0x36 else 0x5A if op == 0x3C else 0x48
        pc = nxt
    raise SoundError('stream at $%04x does not end' % start)


# --------------------------------------------------------------------------- listings

def _song(rom, n, unused=False):
    if unused:
        if not 1 <= n <= len(UNUSED_SONGS):
            raise SoundError('unused songs are numbered 1 to %d' % len(UNUSED_SONGS))
        return Memory(rom, True), list(UNUSED_SONGS[n - 1]), None
    if n not in SONGS:
        raise SoundError('there is no song $%02x' % n)
    mem = Memory(rom)
    return mem, [mem.word(SONG_POINTERS + 8 * n + 2 * c) for c in range(4)], rom[SONG_TEMPOS + n]


SILENCE = 0x47E2                    # the single music_end that all silent songs share


@functools.lru_cache(maxsize=8)
def _all_names(bank1, unused_bytes):
    """Labels of all songs, the same as in the disassembly: ({address: name}, {address: name})."""
    result = []
    fake = bytes(0x4000) + bank1 + bytes(UNUSED_ROM - 0x8000) + unused_bytes + bytes(0x80000 - UNUSED_ROM - len(unused_bytes))
    for unused, songs in ((False, SONGS), (True, range(1, len(UNUSED_SONGS) + 1))):
        names = {} if unused else {SILENCE: 'MusicSilence'}
        subs = []
        loops = []
        for n in songs:
            mem, streams, _ = _song(fake, n, unused)
            for c, start in enumerate(streams):
                name = '%s%0*X_Ch%d' % ('UnusedMusic' if unused else 'Music', 1 if unused else 2, n, c + 1)
                if unused and c == 0:
                    names[start] = 'MusicSequenceData' if n == 1 else 'UnusedMusicOverlay_%d' % n
                names.setdefault(start, name)
                targets = run_channel(mem, start, c).targets
                subs += [t for t in targets if targets[t] == 'sub']
                loops += [(t, name) for t in sorted(targets) if targets[t] != 'sub']
        for t in subs:
            names.setdefault(t, 'UnusedMusicSub_%04X' % (t - UNUSED_RAM + 0x4000) if unused else 'MusicSub_%04X' % t)
        count = {}
        for t, name in loops:
            if t not in names:
                count[name] = count.get(name, 0) + 1
                names[t] = name + '_Loop' + (str(count[name]) if count[name] > 1 else '')
        result.append(names)
    return tuple(result)


def song_names(rom, unused=False):
    """Labels of the music data: {address: name}. The unused songs use their addresses at $D000."""
    return _all_names(bytes(rom[0x4000:0x8000]), bytes(rom[UNUSED_ROM:UNUSED_ROM + UNUSED_SIZE]))[bool(unused)]


def _list(mem, streams, tempo, names, title, where, bank):
    runs = [run_channel(mem, s, c) for c, s in enumerate(streams)]
    out = ['; ' + title]
    if tempo is None:
        out.append('; No tempo is stored for this song.')
    else:
        out.append('; Tempo $%02x: %.2f ticks per second' % (tempo, UPDATES_PER_SECOND * tempo / 256))
    done = set()
    for c, run in enumerate(runs):
        out += ['', '; ' + '-' * 60, '; Channel %d (%s), stream at %s' % (c + 1, CHANNELS[c], names[streams[c]])]
        if run.loop is None:
            out.append('; %d ticks, then the channel stops' % run.first_pass)
        else:
            out.append('; %d ticks to the end of the first pass, then a loop of %d ticks' % (run.first_pass, run.loop))
        todo = sorted(a for a in run.lines if a not in done)
        first = [a for a in todo if a >= streams[c]]
        # the channel's own stream first, then the subroutines
        block = []
        expect = streams[c]
        for a in first:
            if a != expect:
                break
            block.append(a)
            expect = a + run.lines[a][0]
        inside = set(block)
        expect = None
        for a in block + [a for a in todo if a not in inside]:
            size, text, target = run.lines[a]
            if a in names or a != expect:
                out += ['', '%s: ; %s' % (names.get(a, 'Data_%s' % where(a)), '%02x:%s' % (bank, where(a).lower()))]
            out.append('\t' + (text.format(names[target]) if target is not None else text))
            expect = a + size
            done.add(a)
        if not todo:
            out.append('; (already listed above)')
    return '\n'.join(out) + '\n'


def list_song(rom, n):
    """Listing of song n of the song table."""
    mem, streams, tempo = _song(rom, n)
    title = 'Song $%02x: %s' % (n, SONG_USE.get(n, ''))
    return _list(mem, streams, tempo, song_names(rom), title, lambda a: '%04X' % a, 1)


def list_unused_song(rom, n):
    """Listing of unused song n (1-5). Labels show the address in bank $1c."""
    mem, streams, _ = _song(rom, n, True)
    title = 'Unused song %d, made to run at $%04x' % (n, streams[0])
    return _list(mem, streams, None, song_names(rom, True), title,
                 lambda a: '%04X' % (a - UNUSED_RAM + 0x4000), 0x1C)


def sfx_lines(mem, start):
    """Lines of the sound effect at start: [(address, size, text)]."""
    head = [mem[start + i] for i in range(4)]
    out = [(start, 4, 'sfx_header ' + ', '.join('$%02x' % b for b in head))]
    fixed = head[3] & 0x3F
    pc = start + 4
    while True:
        byte = mem[pc]
        if byte >= 0x80:
            size = 1 if fixed else 2
            out.append((pc, size, note_text(byte, None if fixed else mem[pc + 1])))
        else:
            op, val, size, _ = decode(mem, pc, SFX_COMMANDS)
            out.append((pc, size, command_text(op, val, commands=SFX_COMMANDS)))
            if op == 0x02:
                fixed = val[2] & 0x3F
            if op == 0x00:
                return out
        pc += size


def _list_sfx(rom, start, name, title):
    mem = Memory(rom)
    lines = sfx_lines(mem, start)
    out = ['; ' + title, '; Speed $%02x: %.2f ticks per second' % (rom[start], UPDATES_PER_SECOND * rom[start] / 256),
           '%s: ; 01:%04x' % (name, start)]
    return '\n'.join(out + ['\t' + text for _, _, text in lines]) + '\n'


def list_sfx(rom, n):
    """Listing of sound effect n ($01-$29)."""
    if not 1 <= n <= SFX_COUNT:
        raise SoundError('there is no sound effect $%02x' % n)
    return _list_sfx(rom, Memory(rom).word(SFX_POINTERS + 2 * (n - 1)), 'Sfx_%02X' % n, 'Sound effect $%02x' % n)


def list_unused_sfx(rom, n):
    """Listing of sound effect n (1-9) that no pointer leads to."""
    if not 1 <= n <= len(UNUSED_SFX):
        raise SoundError('these sound effects are numbered 1 to %d' % len(UNUSED_SFX))
    start = UNUSED_SFX[n - 1]
    return _list_sfx(rom, start, 'UnusedSfx_%04X' % start, 'Sound effect without a pointer, number %d' % n)


# --------------------------------------------------------------------------- MIDI

TICKS_PER_QUARTER = 24
PROGRAMS = (80, 80, 38, None)       # square lead for the pulse channels, synth bass for the wave channel
# General MIDI drums by pitch index, guessed from the noise setting (high, middle, low): a rough match only
DRUMS = {48: 36, 50: 36, 63: 42, 66: 42, 69: 38}


def _varlen(n):
    out = [n & 0x7F]
    n >>= 7
    while n:
        out.append(n & 0x7F | 0x80)
        n >>= 7
    return bytes(reversed(out))


def _track(events, end):
    """events: [(tick, order, bytes)] -> MTrk chunk."""
    data = bytearray()
    last = 0
    for tick, _, message in sorted(events) + [(end, 9, b'\xff\x2f\x00')]:
        data += _varlen(tick - last) + message
        last = tick
    return b'MTrk' + struct.pack('>I', len(data)) + bytes(data)


def _text(kind, text):
    raw = text.encode('ascii', 'replace')
    return bytes((0xFF, kind)) + _varlen(len(raw)) + raw


def midi_pitch(rom, index, wave=False):
    """Nearest MIDI note of a pitch index, from the frequency the engine would write."""
    period = (rom[NOTE_TABLE + 2 * index] | rom[NOTE_TABLE + 2 * index + 1] << 8) & 0x7FF
    hertz = (65536 if wave else 131072) / (2048 - period)
    return max(0, min(127, round(69 + 12 * math.log2(hertz / 440))))


def export_midi(rom, n, unused=False, tempo=None):
    """Song n as a MIDI file: the intro and one pass of the loop.

    One music tick is one MIDI tick. Vibrato, pitch slides, waveforms and duty are left out.
    The unused songs have no tempo of their own; $c0 is a guess unless `tempo` is given."""
    mem, streams, stored = _song(rom, n, unused)
    tempo = tempo or stored or 0xC0
    rate = UPDATES_PER_SECOND * tempo / 256
    end = max(run_channel(mem, s, c).first_pass for c, s in enumerate(streams))
    name = ('Unused song %d' if unused else 'Song $%02x') % n
    chunks = []
    for c, start in enumerate(streams):
        events = []
        if c == 0:
            quarter = min(0xFFFFFF, round(1000000 * TICKS_PER_QUARTER / rate))
            events += [(0, 0, _text(3, name)), (0, 1, b'\xff\x51\x03' + quarter.to_bytes(3, 'big'))]
        else:
            events.append((0, 0, _text(3, CHANNELS[c])))
        out = 9 if c == 3 else c
        if PROGRAMS[c] is not None:
            events.append((0, 2, bytes((0xC0 | out, PROGRAMS[c]))))
        for tick, length, index, level, cut in run_channel(mem, start, c, until=end).notes if end else ():
            if not level or tick >= end:
                continue
            key = DRUMS.get(index, 39) if c == 3 else midi_pitch(rom, index, c == 2)
            if cut is not None:
                length = min(length, max(1, round(cut * rate)))
            stop = min(tick + length, end)
            events.append((tick, 5, bytes((0x90 | out, key, 7 + 8 * level))))
            events.append((stop, 4, bytes((0x80 | out, key, 0))))
        chunks.append(_track(events, end))
    return b'MThd' + struct.pack('>IHHH', 6, 1, len(chunks), TICKS_PER_QUARTER) + b''.join(chunks)
