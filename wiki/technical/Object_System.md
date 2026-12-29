# Object system (technical)

<!-- categories: Technical, Engine -->

The **object system** runs everything in a level that is not the player or the scenery: enemies, items, barrels, platforms and bosses. Eight objects can be active at once, plus 20 bananas, stars or other collectibles.

<!-- infobox -->
| Object system | |
|---|---|
| Every frame | `UpdateObjects`, `00:14ab` |
| Object slots | `$C100`, 8 x `$20` bytes |
| Extra bytes | `$C2A0`, 8 x 8 bytes |
| Collectibles | `$C200`, 20 x 8 bytes |
| Definitions | `ObjectDefinitions`, `1f:4001`, 88 entries |
| Start routines | `ObjectInitPointers`, `03:4001` |
| Update routines | `ObjectUpdatePointers`, `03:4106` |
| Names | `include/constants/objects.inc` |

## From the map to a slot

1. When a level is loaded, every map block with objects gets a byte in the list at `$A400`. Each bit of it stands for one object of the block, and is set as long as the object is still there. See [Level format](Level_Format.md).
2. `ScanMapForObjects` (`00:165d`) looks at a column or a row at the edge of the camera, by turns. Blocks with objects go to a queue.
3. `ProcessSpawnQueue` (`00:1760`) takes one entry per frame and creates its objects with `SpawnMapObject` (`00:22a8`).
4. `DespawnFarObjects` (`00:17c5`) checks one slot per frame. An object is removed when it is more than 96 pixels to the left of or above the screen, or more than 255 pixels to the right of or below its top left corner. Its bit stays set, so that it comes back later.
5. A defeated or collected object clears its bit and does not come back until the level is loaded again.

Code can also create objects with `SpawnObject` (`00:249f`): number in A, x in BC, y in DE.

An object that finds no free slot, or no room for its tiles, does not appear.

## Definitions

Each of the 88 objects has four bytes: units of sprite tiles, start type, first update type, 0. A type is an index into the two pointer tables in bank `03`, which have 87 entries of three bytes (bank, address high byte first). `OBJ_` names are for objects, `OBJTYPE_` names for types.

The start routine reads the parameters from the group record in the level data. Common sets are:

| Objects | Parameters |
|---|---|
| Walkers such as [Sneek](Sneek.md) | Facing; mode 0 no limits, 1 limits, 2 limits and physics, 3 edges only; left limit; right limit |
| Up and down movers | Facing; collision; upper limit; lower limit; speed up; speed down |
| Coins | 0 Bear Coin, 1 Bonus Coin, 2 DK Coin, 3 watch |
| [Bonus Barrel](Bonus_Barrel.md) | 0 or 1 bonus stage, 2 warp; `$80` added: hidden at first |
| [Animal Barrel](Animal_Barrel.md) | Low digit character, high digit facing |

Limits are in blocks from the place where the object starts.

## A slot

| Offset | Contents |
|--:|---|
| `$00` | Address of its byte in the list at `$A400`, high byte first. `$FF`: the slot is free |
| `$02` | Number of its bit |
| `$08` | First sprite tile |
| `$09` | X, high byte first |
| `$0B` | Y, high byte first |
| `$0D` | Flags; bit 0 facing left |
| `$0E` | Frame; bit 7: tiles already asked for |
| `$0F` | [Sprite](Metasprite_Format.md) |
| `$10` | Fractions of x and y |
| `$12` | Target speed x, y |
| `$14` | Speed x, y |
| `$16` | Bit 0 collides with the map, bit 1 gravity, bit 3 stays as long as its starting place is near; high nibble: [contact type](Collision.md) |
| `$17` | Contact flags: what has hit it |
| `$18` | Slope below |
| `$19` | Contact with the map |
| `$1A` | Address in the animation script |
| `$1C` | Frames left for this picture |
| `$1D` | Loop counter |
| `$1E` | Update type |
| `$1F` | State or parameter; with bit 7 set the object is never removed for being far away |

The meaning of the eight extra bytes depends on the object.

## Update

`RunObjects` (`00:191f`) goes through the slots. For each object it

1. calls the update routine of its type,
2. runs the animation script,
3. moves the speed toward the target,
4. moves the object and tests the map if bit 0 of `$16` is set.

Speeds are in 1/16 pixel per frame. The x speed closes 1/8 of the gap to the target in each frame. The y speed changes by at most 3. Gravity adds `$46` to the target, so a falling object ends at 70/16 or about 4.4 pixels per frame.

## Animation scripts

A byte below `$80` shows a picture: frame x 4 + (ticks - 3), so a picture can stay for 3 to 6 frames. Other bytes are commands:

| Byte | Arguments | Meaning |
|---|---|---|
| `80` | address | Go on there |
| `81` | sprite | Change the sprite |
| `82` | x, y | Target speed |
| `83` | address | Loop until the counter is 0 |
| `84` | count | Set the loop counter |
| `85` | state | Set byte `$1F` |
| `90` | | Turn around |
| `91` | x | Speed x |
| `93` | value, address | Go on there if the timer has run out |
| `95` | | Stop at this picture |
| `96` | | Remove the object |
| `97` | y | Speed y |
| `98` | time | Set the timer |
| `99` | | Skip the next picture unless the timer has run out |
| `9A` | | Give an extra life |
| `9C` | n | Wait 3 + n frames |
| `9E` | | No more collision with the map |
| `9F` | channel, number | Sound effect |

Addresses are high byte first.

## Sprite tiles

VRAM has room for 12 units of ten tiles. Each object asks for as many units as its definition says, up to four. `AllocSpriteTiles` (`00:26a0`) looks for free units next to each other.

## Collectibles

Bananas and stars have a small table of their own, because there can be many. An entry holds the list address, the bit, x, y and a flag. `CheckCollectibles` (`00:14cb`) tests five of the 20 entries per frame against the player, so each is tested every fourth frame. All of them show the same picture at the same time.

## Bosses

In boss levels slot 0 belongs to the boss and is never removed for being far away.

## Differences between versions

The system is the same in all builds. In US v1.1 and the Japanese builds the update routine of [Koin](Koin.md) and some parameters differ, see [Version differences](Version_Differences.md).

## See also

- [Level format](Level_Format.md)
- [Collision](Collision.md)
- [Metasprite format](Metasprite_Format.md)
