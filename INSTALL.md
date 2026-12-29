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
