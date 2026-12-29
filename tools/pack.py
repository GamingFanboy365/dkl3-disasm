#!/usr/bin/env python3
"""Pack the editable files of data/VERSION/ into build/VERSION/ for the assembler (run by make).

usage: python3 tools/pack.py VERSION
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dkl3 import editable  # noqa: E402
from dkl3.rom import ROOT, Rom  # noqa: E402


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    version = sys.argv[1]
    rom, out = Rom(version).data, os.path.join(ROOT, 'build', version)
    os.makedirs(out, exist_ok=True)
    changed = []
    for name, entry in editable.manifest(version).items():
        source = os.path.join(ROOT, 'data', version, editable.file_name(name, entry[0]))
        if not os.path.exists(source):
            sys.exit('%s is missing; restore it with: python3 tools/unpack.py %s' % (source, version))
        try:
            data = editable.pack(rom, entry, source)
        except (ValueError, KeyError) as e:
            sys.exit('Cannot pack %s: %s' % (name, e))
        start = editable.codecs.fo(entry[1], entry[2])
        if data != rom[start:start + entry[3]]:
            changed.append('%s (%d bytes, was %d)' % (name, len(data), entry[3]))
        with open(os.path.join(out, name + '.bin'), 'wb') as f:
            f.write(data)
    open(os.path.join(out, '.packed'), 'w').close()
    print('%s: %s' % (version, 'edited: ' + ', '.join(changed) if changed else 'all assets as in the original'))


if __name__ == '__main__':
    main()
