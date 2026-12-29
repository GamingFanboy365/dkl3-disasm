# ROM map (technical)

<!-- categories: Technical, Formats -->

This page lists the 32 **ROM banks** of *Donkey Kong Land III* with their contents. The numbers are for US v1.0 and were computed from the symbol file.

<!-- infobox -->
| ROM map | |
|---|---|
| Size | 32 banks of 16,384 bytes |
| Bank `00` | Always visible at `$0000`-`$3FFF` |
| Banks `01`-`1f` | Visible at `$4000`-`$7FFF` |
| Bank switch | Write the number to `$2000` |
| Free space | 38,116 bytes at the ends of the banks |

## Conventions

- An address is written `bank:address`, for example `17:4001`.
- The first byte of most banks is the number of that bank. The code reads it back at `$4000` to remember which bank is in use.
- Pointers are mostly big-endian, high byte first. A far pointer is the bank followed by such an address. A few tables use little-endian pointers; the macro names in the source end in `_le`.
- "Free" is the space behind the last data. In the English builds it holds leftovers or padding, not always zeros.

## Banks

| Bank | Contents | Used | Free |
|---|---|--:|--:|
| `00` | Interrupts, main loop, [collision](Collision.md), object core, stage loader, [unpacking](Compression.md); Huffman tree at `3d00`-`3fff` | 16,384 | - |
| `01` | [Sound engine](Sound_Engine.md), all songs in use, sound effects | 15,922 | 462 |
| `02` | [Player](Player_Engine.md) states, world map, [Bear](Sheepy_Shop.md), [Wrinkly](Wrinkly_Refuge.md), texts, save and file select screens | 16,383 | 1 |
| `03` | Init and update code of the [objects](Object_System.md), completion, K. Rool screens, game over | 15,016 | 1,368 |
| `04` | [Super Game Boy](Super_Game_Boy.md) code, packets, palettes, border | 9,667 | 6,717 |
| `05` | Title, contact reactions, status bar, camera, pause, [Time Attack](Time_Attack.md), [card game](Card_Matching_Game.md), [credits](Credits.md), bosses | 16,093 | 291 |
| `06` | [Sprite table](Metasprite_Format.md); sprites: Barbos, Crumbling Platform, Koin, Booster Barrel, Steerable Barrel, Kopter, Arich's shot, Arich | 15,968 | 416 |
| `07` | Sprites: Baron K. Roolenstein, Skidda, Krimp, Kiddy, Karbine, fireball, Bear, Sneek | 16,160 | 224 |
| `08` | Sprites: Re-Koil, acorn and egg, Buzz, Animal Barrels, No Animal Sign, Kiddy, Bazza, Bounty Bass | 16,256 | 128 |
| `09` | Sprites: unused figure, DK Barrel, Dixie, Knik-Knak, Star Barrel, splash, Bonus and Warp Barrel, unused dust, Nid, Squawks | 16,064 | 320 |
| `0a` | Sprites: Dixie, Squitter | 16,288 | 96 |
| `0b` | Sprites: Squitter, Dixie, KONG Letters, Bear Coin, unused watch coin, DK Coin, Bonus Coin, banana bunch, balloon, puff, Barrel Cannon | 15,680 | 704 |
| `0c` | Sprites: unused TNT barrel, Dixie, barrel pieces, web, coin outlines, unused flag, Bristles | 15,648 | 736 |
| `0d` | Sprites: Kiddy, barrel, Minky, moving platform, Lemguin | 16,320 | 64 |
| `0e` | Sprites: lightning, Kiddy, Krumple, Dixie on the toboggan, Kiddy on the toboggan | 16,352 | 32 |
| `0f` | Sprites: Kiddy, Enguarde, unused marked barrels, unused parrot, goal flag, KAOS, KAOS's flame, KAOS's bar | 16,320 | 64 |
| `10` | [Level](Level_Format.md) and [bonus](Bonus_Stage_Format.md) headers, pointer tables, object layouts and groups, [collision](Collision.md) of the metatiles, one map | 15,911 | 473 |
| `11` | [Metatiles](Tileset_Format.md): Stilt, Tree, River, Jungle, Falls, Cliff, Cave, Mill, Snow | 16,340 | 44 |
| `12` | Tileset graphics: Mill, Snow, Cave, Stilt, Coral, Jungle | 15,669 | 715 |
| `13` | Tileset graphics: Falls, Cliff, Machine, River, Tree, Tube | 16,262 | 122 |
| `14` | Lost World map; copyright, card game, game over, title and bonus screens; map icons; demo recordings | 16,203 | 181 |
| `15` | Metatiles: Machine, Coral, Tube | 4,091 | 12,293 |
| `16` | Maps: Seabed Shanty, Coral Quarrel, Deep Reef Grief, Barbos's Bastion, Total Rekoil, Liftshaft Lottery, Miller Instinct, Barrel Boulevard, Riverbank Riot | 16,359 | 25 |
| `17` | Maps: Red Wharf, Ford Knocks, Jetty Jitters, Black Ice Blitz, Polar Pitfalls, Tundra Blunda, Minky Mischief, Redwood Rampage, Arich Attack, Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble, Whiplash Dash, and 10 bonus or warp rooms | 16,228 | 156 |
| `18` | Maps: Rocketeer Rally, Footloose Falls, Rickety Rapids, Simian Shimmy, Stalagmite Frights, and 60 bonus or warp rooms | 16,139 | 245 |
| `19` | Sprites: Ellie, unused rhinoceros, Blinking Barrel Cannon, Bazuka, Wrinkly, unused arrow, Ellie's water shot | 16,128 | 256 |
| `1a` | Maps: Haunted Hollows, Ghoulish Grotto, Vertigo Verge, Rockface Chase, Clifftop Critters, Surface Tension, Koco Channel, Karbine Kaos, Kuchuka Karnage, Bazuka Bombard, Krazy Kaos, Bleak Magic, K. Rool Duel, K. Rool's Last Stand, and 8 bonus or warp rooms | 15,967 | 417 |
| `1b` | World map tiles and tilemaps, title tilemap | 16,332 | 52 |
| `1c` | Five [unused songs](Unused_Content.md); tiles and tilemaps of menus | 16,102 | 282 |
| `1d` | Sprites: Klasp, second goal flag, Krusha, toboggan, Kuchuka, bomb, Watch | 16,160 | 224 |
| `1e` | Sprites: Kobble, Kiddy, Koco, Booty Bird, Lurchin, box platform, Steel Keg, Bleak | 16,352 | 32 |
| `1f` | Object definitions, slope tables, animated tiles, fonts, status bar tiles, sprite hit boxes | 5,408 | 10,976 |

Bank `00` also has a small gap between the interrupt vectors and the header.

## Fixed addresses in bank `00`

| Address | Contents |
|---|---|
| `0040` | VBlank interrupt |
| `0048` | STAT interrupt |
| `0100`-`014f` | Cartridge header |
| `0150` | `Start` |
| `3d00`, `3e00`, `3f00` | Huffman tree: child for 0, child for 1, flags |

## Other builds

- **US v1.1 and the prototypes** have the same division. Addresses move by a few bytes.
- **Japanese release:** 64 banks. These differ:

| Bank | Contents | Used | Free |
|---|---|--:|--:|
| `04` | Empty | 0 | 16,384 |
| `1f` | As above, plus the kana font and all Japanese text from `5600` | 13,376 | 3,008 |
| `20` | Color attributes of the metatiles in bank `11` | 16,340 | 44 |
| `21` | Color attributes of the metatiles in bank `15`, tileset and screen palettes | 7,291 | 9,093 |
| `22` | Attribute maps of the screens, status bar attributes, double speed switch | 14,235 | 2,149 |
| `23` | Title screen, notice for older systems | 11,938 | 4,446 |
| `24` | Logo screen | 6,338 | 10,046 |

Banks `25` to `3f` are empty.

## See also

- [RAM map](RAM_Map.md)
- [Donkey Kong Land III (technical)](Donkey_Kong_Land_III.md)
