# Building

1. Install [RGBDS](https://rgbds.gbdev.io/install) 0.9.1, GNU Make and Python 3.
2. Import your own ROM dumps. Any file name works, and so do `.zip` files and folders:

   ```bash
   python3 tools/setup_roms.py path/to/your/roms
   ```

3. Build every version you have a ROM for, and check the results:

   ```bash
   make compare
   ```

ROMs are written to `build/`, along with `.sym` files for emulator debuggers. If RGBDS is not on your `PATH`, add
`RGBDS=/path/to/rgbds/` (with the trailing slash) to the `make` command.

# Extracting assets

This needs only Python 3 and your imported ROMs, not RGBDS.

```bash
make assets
```

To pick a version or a kind of asset, run the tool directly:

```bash
python3 tools/extract_assets.py --only levels,sprites us jp
```

Kinds: `levels`, `sprites`, `metatiles`, `tiles`, `screens`, `palettes`, `text`. Add `--grey` for Game Boy greys in
levels and `-o FOLDER` for another output folder. The files are copyrighted game content, so do not commit or share them.
