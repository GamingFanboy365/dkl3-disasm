#!/usr/bin/env python3
"""Copy your own ROM dumps into baseroms/ under the right names.

usage: python3 tools/setup_roms.py FILE_OR_FOLDER...
Accepts .gb/.gbc files, .zip files, or folders of them. ROMs are recognised by SHA-1, so file names do not matter.
"""
import hashlib, os, sys, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KNOWN = {}
for line in open(f"{ROOT}/roms.sha1"):
    digest, name = line.split()
    KNOWN[digest] = name.rsplit("dkl3-", 1)[1][:-3]


def candidates(path):
    if os.path.isdir(path):
        for name in sorted(os.listdir(path)):
            full = os.path.join(path, name)
            if os.path.isfile(full):
                yield from candidates(full)
    elif path.lower().endswith(".zip"):
        with zipfile.ZipFile(path) as z:
            for info in z.infolist():
                if info.filename.lower().endswith((".gb", ".gbc")) and info.file_size <= 0x100000:
                    yield f"{path}:{info.filename}", z.read(info)
    elif path.lower().endswith((".gb", ".gbc")) and os.path.getsize(path) <= 0x100000:
        yield path, open(path, "rb").read()


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    os.makedirs(f"{ROOT}/baseroms", exist_ok=True)
    found = set()
    for arg in sys.argv[1:]:
        for name, data in candidates(arg):
            ver = KNOWN.get(hashlib.sha1(data).hexdigest())
            if ver:
                open(f"{ROOT}/baseroms/{ver}.gb", "wb").write(data)
                found.add(ver)
            print(f"{'ok     ' + ver if ver else 'unknown'}  {name}")
    if not found:
        sys.exit("No matching ROM found. See INSTALL.md for the accepted SHA-1 sums.")


if __name__ == "__main__":
    main()
