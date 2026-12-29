#!/usr/bin/env python3
"""Measure disassembly progress and refresh PROGRESS.md, docs/progress.svg and README.md.

Every version is assembled four times with dummy input: base ROM and packed assets
all $00, then with one input after the other $FF. That shows for each byte whether it is
written in the source, packed from an editable file (`asset`), still copied from the user's
ROM (`baserom`), or meaningless leftover bytes (`leftover`). Copied bytes are "identified" if the block starts
at a label with a descriptive name. No ROM is needed.
"""
import json
import os, re, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RGBDS = os.environ.get("RGBDS", "")
VERSIONS = [("us", "US/EU v1.0", 0x80000), ("reva", "US/EU v1.1 (Rev A)", 0x80000),
            ("proto", "English prototype", 0x80000), ("jpproto", "Japanese GB prototype", 0x80000),
            ("jp", "Japanese GBC release", 0x100000)]
AUTO = re.compile(r"^(Data|Anim|Func|Jump|Unused)_[0-9a-f]{2}_[0-9a-f]{4}")
FUNC = re.compile(r"^(Func|Jump|Unused)_[0-9a-f]{2}_[0-9a-f]{4}")


def build(tmp, ver, size, fill, asset_fill, left_fill):
    name = f"{tmp}/{ver}-{fill}-{asset_fill}-{left_fill}"
    base, obj, rom, sym, assets = name + ".bin", name + ".o", name + ".gb", name + ".sym", name + "/"
    with open(base, "wb") as f:
        f.write(bytes([fill]) * size)
    with open(name + ".left", "wb") as f:
        f.write(bytes([left_fill]) * size)
    os.mkdir(assets)
    for asset, entry in json.load(open(f"{ROOT}/tools/dkl3/build_assets.json"))[ver].items():
        with open(f"{assets}{asset}.bin", "wb") as f:
            f.write(bytes([asset_fill]) * entry[3])
    subprocess.run([RGBDS + "rgbasm", "-D", "BUILD_" + ver.upper(), "-D", f'BASEROM="{base}"', "-D", f'ASSETS="{assets}"', "-D", f'LEFTOVERS="{name}.left"',
                    "-o", obj, "src/main.asm"], cwd=ROOT, check=True)
    subprocess.run([RGBDS + "rgblink", "-p", "0", "-n", sym, "-o", rom, obj], cwd=ROOT, check=True)
    labels = {}
    for line in open(sym):
        m = re.match(r"([0-9a-f]+):([0-9a-f]{4}) (\S+)", line)
        if m and int(m[2], 16) < 0x8000 and "." not in m[3]:
            bank, addr = int(m[1], 16), int(m[2], 16)
            labels[addr if addr < 0x4000 else bank * 0x4000 + addr - 0x4000] = m[3]
    return open(rom, "rb").read(), labels


def measure(tmp, ver, size):
    a, labels = build(tmp, ver, size, 0x00, 0x00, 0x00)
    b, _ = build(tmp, ver, size, 0xFF, 0x00, 0x00)
    c, _ = build(tmp, ver, size, 0x00, 0xFF, 0x00)
    d, _ = build(tmp, ver, size, 0x00, 0x00, 0xFF)
    source = assets = left = named = unknown = 0
    current = False
    prev_raw = False
    for i in range(size):
        if a[i] == b[i]:
            source += a[i] == c[i] and a[i] == d[i]
            left += a[i] != d[i]
            assets += a[i] != c[i]
            prev_raw = False
            continue
        if i in labels:
            current = not AUTO.match(labels[i])
        elif not prev_raw or i % 0x4000 == 0:
            current = False
        prev_raw = True
        if current:
            named += 1
        else:
            unknown += 1
    names = list(labels.values())
    return dict(size=size, source=source, assets=assets, left=left, named=named, unknown=unknown,
                labels=len(names), auto=sum(1 for n in names if FUNC.match(n)))


def bar(p, width=30):
    n = int(p * width / 100)
    return "█" * n + "░" * (width - n)


def main():
    with tempfile.TemporaryDirectory() as tmp:
        res = {v: measure(tmp, v, s) for v, _, s in VERSIONS}
    pct = lambda r: 100 * (r["source"] + r["assets"] + r["left"]) / r["size"]
    fmt = lambda x: f"{int(x * 100) / 100:.2f}%"
    rows = ["| Version | Converted | Written in source | Editable files | Leftover bytes | Copied from ROM, identified | Unidentified | Unnamed routines |",
            "|---|---|--:|--:|--:|--:|--:|--:|"]
    for v, name, _ in VERSIONS:
        r = res[v]
        q = lambda k: f"{r[k]:,} ({fmt(100 * r[k] / r['size'])})"
        rows.append(f"| {name} | `{bar(pct(r))}` **{fmt(pct(r))}** | {q('source')} | {q('assets')} | {q('left')} | {q('named')} | {q('unknown')} | {r['auto']} |")
    table = "\n".join(rows)
    overall = fmt(pct(res["us"]))  # headline: US v1.0, not skewed by the empty banks of the 1 MB ROM
    with open(f"{ROOT}/PROGRESS.md", "w") as f:
        f.write(f"# Progress\n\n**{overall}** of the US/EU v1.0 ROM is converted: written out in the source, built from a file you can edit, or known to be meaningless filler.\n\n{table}\n\n"
                "Byte counts, measured by `make progress`.\n\n"
                "- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese\n"
                "  GBC ROM this includes nearly half a megabyte of empty space.\n"
                "- **Editable files**: graphics and maps, unpacked from your ROM to PNG and JSON and packed again by `make`.\n"
                "- **Leftover bytes**: random memory contents between and after the real data. They appear nowhere else and\n"
                "  differ from build to build, so there is nothing to convert.\n"
                "- **Copied from ROM, identified**: known data that is labelled but not converted yet.\n"
                "- **Unidentified**: raw bytes nobody has explained yet.\n"
                "- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.\n")
    p = pct(res["us"])
    with open(f"{ROOT}/docs/progress.svg", "w") as f:
        f.write(f'<svg xmlns="http://www.w3.org/2000/svg" width="320" height="24" role="img" aria-label="Progress {overall}">'
                f'<rect width="320" height="24" rx="4" fill="#30363d"/><rect width="{3.2 * p:.1f}" height="24" rx="4" fill="#2da44e"/>'
                f'<text x="160" y="16" fill="#fff" font-family="sans-serif" font-size="12" text-anchor="middle">{overall}</text></svg>\n')
    path = f"{ROOT}/README.md"
    if os.path.exists(path):
        s = open(path).read()
        s = re.sub(r"(<!-- progress -->\n).*?(<!-- /progress -->)", lambda m: m[1] + table + "\n" + m[2], s, flags=re.S)
        open(path, "w").write(s)
    print(table, "\n\nUS/EU v1.0:", overall)


if __name__ == "__main__":
    sys.exit(main())
