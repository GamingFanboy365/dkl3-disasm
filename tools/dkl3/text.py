"""Text decoding: ASCII in the English builds, font tile numbers in the Japanese ones."""

# character shown by each tile of the Japanese font; the "?" at 209 and 210 are not letters
GLYPHS = (
    'あいうえおかきくけこさしすせそた'
    'ちつてとなにねのはひふへほまみむ'
    'めもやゆよらりるれろわをんがぎぐ'
    'げござじずぜぞだでどばびぶべぼっ'
    'ゃゅょアイウカキクケコサシスセタ'
    'チツテトナノフマミムラリルレロワ'
    'ングゲゴジズダデドバビブボプペポ'
    'ァィォッャュー〜ADGHKORS'
    'U!?ザ、上下左右行店赤海辺相手'
    '命氷川大穴足元子石雨山森台地失生'
    '活湖音向文字目先友役立枚毛全部金'
    '倍竹木押茶来時計方打気何秒オ入力'
    '0123456789ガギパぷモ@'
    'ニエ??▶'
)


def glyphs(codes):
    return ''.join(GLYPHS[c] if c < len(GLYPHS) else '<%02x>' % c for c in codes).replace('@', ' ')


def decode(kind, data):
    """Lines of text of one record."""
    if kind == 'text':                          # optional line count, then lines ended by $FF
        count = None
        if data and data[0] < 0x20:
            count, data = data[0], data[1:]
        parts = bytes(data).split(b'\xff')[:-1]
        if count is not None:
            parts = parts[:count]
        else:                                   # the record can be followed by code: stop at the first line that is not text
            for i, p in enumerate(parts):
                if any(c < 32 or c > 126 and c != 0xa1 for c in p):
                    parts = parts[:i]
                    break
        return [''.join(chr(c) if 32 <= c < 127 else '<%02x>' % c for c in p) for p in parts]
    if kind == 'textlayout':                    # rows of indexes, $FF = new row, $FE, characters used, $FF
        end = data.index(0xfe)
        used = data[end + 1:data.index(0xff, end)]
        rows = bytes(data[:end]).split(b'\xff')
        return [glyphs(used[i] if i < len(used) else 0xff for i in r) for r in rows if r]
    end = data.index(0xff)                      # characters used, $FF, rows of tile numbers, $FE
    used = data[:end]
    rows = bytes(data[end + 1:data.index(0xfe, end)]).split(b'\xff')
    return [glyphs(used), 'tile rows: ' + ' / '.join(r.hex(' ') for r in rows)]
