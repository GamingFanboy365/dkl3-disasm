# Collision (technical)

<!-- categories: Technical, Engine -->

**Collision** has two parts: things that move against the solid edges of the map, and things that touch each other. The first uses the blocks of the [tileset](Tileset_Format.md), the second a box for each sprite.

<!-- infobox -->
| Collision | |
|---|---|
| Player against the map | `00:2832` |
| Objects against the map | `00:276c` |
| Height of a floor | `GetFloorHeight`, `00:2c62` |
| Height of a ceiling | `GetCeilingHeight`, `00:2cb0` |
| Slope heights | `SlopeHeightTables`, `1f:4200` |
| Player against objects | `CheckPlayerObjectCollision`, `00:0ef8` |
| Reaction of the player | `HandlePlayerCollision`, `05:4f18` |
| Hit boxes | `SpriteHitboxes`, `1f:5404` |

## Blocks

A block of 32 x 32 pixels has a left and a right half of 16 pixels. For each half the ROM stores two bytes.

**Byte 0, shape.** 0 means open. Otherwise the upper three bits are the slope and the lower five a height h.

| Slope | Rise | Height added at x = 0 to 15 |
|--:|---|---|
| 0 | Flat | 4 everywhere |
| 1 | 1 in 4 | 1 to 4 |
| 2 | 1 in 2 | 1 to 8 |
| 3 | 1 in 1 | 1 to 16 |
| 4 | 3 in 2 | 2 to 24 |
| 5 | 2 in 1 | 2 to 32 |
| 6 | 4 in 1 | 4 to 64 |
| 7 | Wall | 32 everywhere |

The surface is at

height = 4 x h - 64 + `SlopeHeightTables`[slope x 16 + x]

pixels above the bottom of the block, where x is the column within the half. A result outside 0 to 32 means that there is no floor in this column.

**Byte 1, flags.**

| Bit | Meaning |
|--:|---|
| `$01` | Mirrored: use 15 - x, so the slope falls to the right |
| `$02` | Ceiling: measured down from the top of the block instead |
| `$04` | One way: can be passed from below |
| `$08` | Horizontal rope |
| `$10` | Vertical rope |
| `$20` | Sticky; in no tileset |
| `$40` | Hazard |
| `$80` | Top of a rope; in no tileset |

Example: `$90` as shape is slope 4 with h = 16. The surface goes from 2 to 24 pixels across the half.

## Finding the floor

1. The five blocks from one above the player to three below are copied.
2. The search starts one block above the player, unless that block is a ceiling, and goes down in steps of 32 pixels. It ends after 96 pixels; the distance `$60` means "no floor".
3. A one-way floor is ignored if it lies more than 4 pixels above the feet.
4. If the player would have to be lifted 6 pixels or more, the place counts as a wall and stops the sideways move.

Everything left of x = 48 and the right half of the last column always act as walls. Above the map there is nothing. Below the bottom line of the [level header](Level_Format.md) the player is lost.

Objects use the same routines with three blocks.

## Results

The result is a byte (`wCollisionFlags`, copied to `wPlayerContact`):

| Bit | Touched |
|--:|---|
| 0 | Ground |
| 1 | Wall |
| 2 | Horizontal rope |
| 3 | Vertical rope |
| 4 | Sticky surface |
| 5 | Hazard |
| 6 | Top of a rope |

Bits 2 to 6 are the flag byte shifted right by one.

The slope under the feet goes to `wSlopeType`: bits 0-2 the slope, bit 3 mirrored, bits 4 and up for a ceiling. `SlopePushTable` (`00:0bd9`) turns it into a push along the slope, with stronger values on ice (`00:0be9`). On a slope of 3 in 2 or steeper the Kongs slide.

## Boxes

Each sprite has two bytes in `SpriteHitboxes`: left and right in one byte, up and down in the other, one nibble each. A nibble n reaches 2n + 1 pixels from the anchor point. Left and right are swapped for a mirrored sprite.

Every frame four of the eight object slots are tested against the player, so each slot is tested every other frame. Distances are kept in steps of 2 pixels: `hObjectDistances` holds half the distance from the player.

## Contact types

The high nibble of byte `+$16` in an [object slot](Object_System.md) says what a touch does. Read in the code.

| Type | Effect on the player |
|--:|---|
| 1 | Bounces off |
| 2 | Is hurt, unless jumping on it or rolling into it |
| 3 | Is hurt, unless jumping on it |
| 4 | Is hurt, unless rolling into it |
| 5 | Is always hurt |
| 6 | Is knocked back |
| 7 | Nothing |
| 8 | Stands on it: a platform |
| 9 | Can pick it up |
| `$A` | Enters it: a barrel |
| `$B` | Snaps to it; unused |
| `$C` | Ignored |
| `$D` | Nothing; the object is a thrown one that hits others |
| `$E` | Is knocked back, unless jumping on it |
| `$F` | Touched only by jumping on it |

A player who is protected (bit 6 of `wPlayerPhysics`) is not hurt by these.

## Thrown things

`CheckObjectObjectCollision` (`00:1120`) compares a flying barrel, keg, egg or shot with all other objects. `ApplyProjectileHit` (`05:42ca`) then marks both as hit. Objects of type 2 to 7 and `$E` can be defeated this way. [Koin](Koin.md) is a special case and tests the direction.

## Differences between versions

- US v1.1 and the Japanese builds use type 3 instead of 2 for the swooping [Arich](Arich.md).
- The snow blocks `$33` and `$3E` are open in US v1.0 and the English prototype.
- 32 blocks differ between the English prototype and US v1.0.
- The box of the Kongs on the toboggan is 4 pixels wider on one side since US v1.0.

## See also

- [Tileset format](Tileset_Format.md)
- [Player engine](Player_Engine.md)
- [Object system](Object_System.md)
