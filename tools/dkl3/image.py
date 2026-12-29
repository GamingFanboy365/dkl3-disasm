"""Small indexed images and a PNG writer; only the standard library is needed."""
import struct
import zlib

GREY = [(255, 255, 255), (170, 170, 170), (85, 85, 85), (0, 0, 0)]


def rgb555(data):
    """Little-endian RGB555 words to 8-bit RGB triples."""
    out = []
    for i in range(0, len(data) - 1, 2):
        w = data[i] | data[i + 1] << 8
        out.append(tuple((c << 3) | (c >> 2) for c in (w & 31, w >> 5 & 31, w >> 10 & 31)))
    return out


class Image:
    """8-bit indexed image. clear: palette index written as transparent, or None."""

    def __init__(self, width, height, palette, fill=0, clear=None):
        self.w, self.h, self.palette, self.clear = width, height, list(palette), clear
        self.px = bytearray([fill]) * (width * height)

    def blit(self, pixels, w, x, y, base=0, skip=None, hflip=False, vflip=False):
        """Copy a block of colour indexes; indexes equal to skip are left out."""
        h = len(pixels) // w
        for j in range(h):
            ty = y + j
            if not 0 <= ty < self.h:
                continue
            row = pixels[(h - 1 - j if vflip else j) * w:][:w]
            if hflip:
                row = row[::-1]
            if skip is None and 0 <= x and x + w <= self.w:
                self.px[ty * self.w + x:ty * self.w + x + w] = bytes(c + base for c in row) if base else row
                continue
            for i, c in enumerate(row):
                if c != skip and 0 <= x + i < self.w:
                    self.px[ty * self.w + x + i] = c + base

    def paste(self, other, x, y):
        """Copy an image with the same palette, leaving its transparent pixels out."""
        self.blit(bytes(other.px), other.w, x, y, skip=other.clear)

    def save(self, path):
        def chunk(tag, data):
            return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data))
        raw = b''.join(b'\0' + self.px[y * self.w:(y + 1) * self.w] for y in range(self.h))
        out = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', self.w, self.h, 8, 3, 0, 0, 0))
        out += chunk(b'PLTE', b''.join(bytes(c) for c in self.palette))
        if self.clear is not None:
            out += chunk(b'tRNS', bytes(0 if i == self.clear else 255 for i in range(len(self.palette))))
        with open(path, 'wb') as f:
            f.write(out + chunk(b'IDAT', zlib.compress(raw, 5)) + chunk(b'IEND', b''))


def tile2bpp(data, o=0):
    """16 bytes to 64 colour indexes."""
    return bytes((data[o + 2 * y] >> (7 - x) & 1) | (data[o + 2 * y + 1] >> (7 - x) & 1) << 1
                 for y in range(8) for x in range(8))


def tiles2bpp(data):
    return [tile2bpp(data, o) for o in range(0, len(data) - 15, 16)]


def tiles4bpp(data):
    """SNES 4bpp tiles."""
    out = []
    for o in range(0, len(data) - 31, 32):
        lo, hi = tile2bpp(data, o), tile2bpp(data, o + 16)
        out.append(bytes(a | b << 2 for a, b in zip(lo, hi)))
    return out
