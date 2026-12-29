# Unused content (technical)

<!-- categories: Technical, Game -->

This page sums up the **unused content** in the ROM by kind and says where it is stored. The document [Unused content](../../docs/unused_content.md) has the full tables and tells what was seen running. For a short description without addresses, see [Unused content](../casual/Unused_Content.md).

<!-- infobox -->
| Unused content | |
|---|---|
| Address format | `bank:address` for US v1.0 |
| Builds | All five, unless noted |

## Sprites

No object and no animation script selects these entries of the [sprite table](Metasprite_Format.md).

| Sprite | Label | Address | Picture |
|--:|---|---|---|
| `$30` | `Sprite_UnusedArrow` | `19:7aa0` | Arrowhead |
| `$39` | `Sprite_SmallWatchCoin` | `0b:5fe0` | Small coin with clock hands |
| `$3E` | `Sprite_TNTBarrel` | `0c:4900` | Barrel marked TNT |
| `$5A` | `Sprite_UnusedTailedFigure` | `09:4340` | Small figure with a striped tail |
| `$70` | `Sprite_UnusedMarkedBarrels` | `0f:61e0` | Six barrels with marks |
| `$7C` | `Sprite_UnusedDust` | `09:6cc0` | Dust |
| `$83` | `Sprite_UnusedParrot` | `0f:66c0` | Parrot |
| `$87` | `Sprite_UnusedHornedAnimal` | `19:5f40` | Rhinoceros |

Three more blocks of tiles have no table entry: `Sprite_UnusedChequeredFlag` (`0c:7080`), `Tiles_UnusedKoinTumble` (`06:64a0`) and `Tiles_UnusedEllieSpray` (`19:4ee0`).

## Player

- **State `$2D`**, `KongState_Updraft` (`02:58ec`). `CheckUpdraft` (`00:0a45`) starts it when the particle type is `$80` or more, which no header has.
- **State `$2C`**, clinging to a sticky wall. It needs collision flag `$20`, which no tileset has, and the empty sprite `$74`.
- **Character 6.** Its row in `CharacterParams` (`02:4021`), its status bar icon and its frame of the animal barrel exist. States and sprites do not.
- **State `$04` of Enguarde**, a longer stab (`02:4308`).
- **State `$09` of Kiddy**, the helicopter spin (`02:5151`), drawn with Dixie's sprite.

See [Player engine](Player_Engine.md) for the state tables.

## Objects

| Type | Object | State |
|--:|---|---|
| `$16` | Koco that patrols up and down, `03:4bec` | Never moves |
| `$18` | Booty Bird without an item, `03:4c6d` | Works |
| `$2C` | Second Klasp | Works like the first |
| `$48` | Standing Dixie, `03:684b` | Works |

None of the 5176 placed objects of US v1.0 uses them.

## Sound

- Song `$14` with its version without intro, `$28`. Its channels start at `01:73d0`.
- Five songs in bank `1c` from `1c:4000`. `LoadMusicData` (`00:378a`) copies the block to `$D000`, but no entry of the song table points there.
- 31 of 41 sound effects. Used are `$03`, `$04`, `$06`, `$07`, `$08`, `$09`, `$0E`, `$12`, `$1A` and `$27`.
- Nine effects without a number, `01:4782` to `01:47e1`.

`python3 tools/extract_assets.py --only sound us` writes listings and MIDI files of all of them.

## Code

| Label | Address | Purpose |
|---|---|---|
| `ForceLevelComplete_Unused` | `05:4af3` | Ends the level as cleared |
| `UnusedBlowUpAllObjects` | `03:57a8` | Turns objects into explosions |
| `UnusedMultiply` | `00:3967` | Multiplication |
| `UnusedDecompressTilemapPacked` | `00:3adf` | Unpacks a tilemap without gaps between rows |

The document lists nine more.

## Header switches

Bits 5 and 7 of the flags in a [level header](Level_Format.md) have code but are set in no level.

## Only in the Japanese release

- The title picture of the prototype: `OldTitleTiles` (`14:52b1`), `OldTitleTilemap` (`1b:79ff`), with color layout (`22:680f`) and palettes (`21:593b`).
- 17 of 36 screen layouts for color in bank `22`. One is for the old title. The other 16 have no matching picture.

## See also

- [Unused content](../casual/Unused_Content.md)
- [Glitches](Glitches.md)
