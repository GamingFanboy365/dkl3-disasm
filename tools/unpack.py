#!/usr/bin/env python3
"""Unpack the graphics and maps of your ROM into editable files in data/VERSION/.

usage: python3 tools/unpack.py [--force] VERSION [NAME...]
Files that exist are kept, so edits are safe. --force restores the originals (all, or only NAME...).
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dkl3 import editable  # noqa: E402
from dkl3.rom import ROOT, Rom  # noqa: E402


def main():
    args = [a for a in sys.argv[1:] if a != '--force']
    if not args:
        sys.exit(__doc__)
    version, names = args[0], set(args[1:])
    entries = editable.manifest(version)
    if names - set(entries):
        sys.exit('No such asset: ' + ', '.join(sorted(names - set(entries))))
    rom, out, count = Rom(version).data, os.path.join(ROOT, 'data', version), 0
    for folder in set(editable.FOLDERS.values()):
        os.makedirs(os.path.join(out, folder), exist_ok=True)
    for name, entry in entries.items():
        path = os.path.join(out, editable.file_name(name, entry[0]))
        if (not names or name in names) and ('--force' in sys.argv or not os.path.exists(path)):
            editable.unpack(rom, entry, path)
            count += 1
    open(os.path.join(out, '.unpacked'), 'w').close()
    print('%s: %d files unpacked to data/%s/' % (version, count, version))


if __name__ == '__main__':
    main()
