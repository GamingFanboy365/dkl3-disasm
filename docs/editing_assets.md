# Editing graphics and maps

The first `make` unpacks each ROM into editable files in `data/VERSION/`. Every later `make` packs them again, so a
change shows up in the next build. Unedited files give back the original bytes, which is how `make compare` still passes.

| Folder | Files | Contents |
|---|---|---|
| `maps/` | JSON | Level, boss, warp and bonus maps |
| `metatiles/` | JSON | The 4x4 tiles of every 32x32 block, one line per block, and their colour attributes in the Game Boy Color release |
| `tilemaps/` | JSON | Layouts of menus, world maps and other screens |
| `tiles/` | PNG | Tilesets, screens, fonts, icons |
| `sprites/` | PNG | Tiles of each sprite frame, one 8x16 column per piece |

Edit, then build one version:

```bash
make us
```

`make compare` fails after an edit. That is expected.

## Tiles and sprites

- Use the four greys of the file: white is colour 0, black is colour 3. Other colours turn into the nearest grey.
  The game chooses the shade each colour number gets on screen. The title screen, for example, shows them reversed.
- Keep the picture size. The order of a sprite's pieces is the order in its `sprite_frame` table; the extractor's
  `sprites/NAME/layout.json` shows where each piece goes.
- Any PNG editor works, as long as it saves without interlacing and with 8 bits per channel or less.

## Maps

- `rows` holds one metatile number per 32x32 block, in hexadecimal. `make assets` draws every metatile, in order, in
  `assets/VERSION/metatiles/`.
- `80` marks a block with an object or bananas. Each one takes the next number from `object_ids`, row by row, so the two
  counts must match. The metatile behind it comes from the level's object layout.
- Leave `extra_cells` alone. A few original maps contain one surplus block.

## Limits

- A bank holds 16 KB. If packed data no longer fits, RGBLINK reports which bank is too full.
- Data in a bank moves when something before it changes size. Pointers follow, but sprite tiles must start at a multiple
  of 32 bytes, so change the size of nothing in a bank that holds sprite tiles.

## Getting an original back

```bash
python3 tools/unpack.py --force us Map_JettyJitters
```

Leave out the name to restore all files of that version. This overwrites your edits.
