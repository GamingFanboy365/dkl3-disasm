# Enemies (technical)

<!-- categories: Technical, Enemies -->

All enemies of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)* are normal objects of the [object system](Object_System.md). Their set-up and update routines and their animation scripts are in bank `$03`; the bosses are in bank `$05`. For the enemies in play, see [Enemies](../casual/Enemies.md).

<!-- infobox -->
| Enemies | |
|---|---|
| Code | `src/bank_03.asm`, bosses `src/bank_05.asm` |
| Object numbers | `include/constants/objects.inc` |
| Placement | level data, see [Level Format](Level_Format.md) |

## Object fields

An object takes 32 bytes from `$C100` on, for eight objects at a time. These are the fields enemies use most:

| Offset | Content |
|---|---|
| +`$09`, +`$0B` | X and Y position, high byte first |
| +`$0D` | facing: 0 right, 1 left |
| +`$0E`, +`$0F` | animation frame and sprite |
| +`$12`, +`$13` | X and Y speed to reach |
| +`$14`, +`$15` | present X and Y speed, in 1/16 pixel per frame |
| +`$16` | low digit: physics bits (0 solid blocks, 1 gravity, 2 bounds); high digit: hit type |
| +`$17` | contact: bit 0 touched, 1 jumped on, 2 rolled into, 3 hit by a thrown object or shot, 4 beaten |
| +`$1E` | type, one less than the object number |
| +`$1F` | state |

The X speed moves toward the speed to reach by one eighth of the difference in each frame. Each object also has eight extra bytes from `$C2A0` on, for bounds and timers. The timers run every second frame.

## Hit types

The high digit of +`$16` decides what a contact does. `HandlePlayerCollision` (`05:4f18`) deals with the player, `CheckObjectDefeated` (`03:7118`) with the enemy, `ApplyProjectileHit` (`05:42ca`) with thrown objects and shots.

| Type | Effect | Checked in the emulator with |
|---|---|---|
| `0` | no contact | Kuchuka, Karbine |
| `2` | hurts, unless jumped on or rolled into | Sneek |
| `3` | hurts, unless jumped on | Kopter |
| `4` | hurts, unless rolled or spun into | Bristles |
| `5` | always hurts | Buzz |
| `6` | pushes the player away, no damage | Koin |
| `7` | no effect on the player | read in the code |
| `8` | platform | Nid, Bazuka |
| `E` | bounce when jumped on, otherwise a push; no damage | Krusha |

A thrown object or shot has type `D` and beats types `2` to `7` and `E`. The remaining types belong to barrels and triggers, see [Collision](Collision.md).

The player's attack is described by two bits: one is set while falling (and during Enguarde's stab), the other while Kiddy rolls or Dixie spins on the ground. Neither is set while a Kong swims or while the player is Squawks, so any contact hurts.

## Shared movement

Most enemies share their patrol code. `UpdateVerticalPatrol` (`03:71ee`) turns an enemy round at its upper and lower bounds, `TurnAtBoundsOrWall` (`03:725d`) one that moves horizontally. `InitHorizontalPatrol` (`03:71ab`) reads the facing and one of these modes:

| Mode | Physics bits | Behavior |
|---|---|---|
| 0 | `$3` | gravity and solid blocks; turns at walls, walks off edges |
| 1 | `$C` | turns at the two bounds; blocks and gravity are ignored |
| 2 | `$F` | both: turns at the bounds, walls and edges |
| 3 | `$8` | turns at walls and edges |

The bounds are counted in blocks of 32 pixels from the starting block. With the common values -1 and 1, a walker covers three blocks (measured with a Sneek). In vertical patrols the top bound is one block tighter: -1 and 1 cover two blocks of height (measured with a Buzz).

## Table of enemies

Speeds are in 1/16 pixel per frame.

| Enemy | Object numbers | Sprite | Hit type | Speed | In levels | In bonus stages |
|---|---|---|---|---|---|---|
| [Sneek](Sneek.md) | `$01` | `$18` | `2` | 15 | 159 | 11 |
| [Re-Koil](Re-Koil.md) | `$02` | `$12` | `2` | 25 while hopping | 75 | 16 |
| [Buzz](Buzz.md) | `$03`, `$04` | `$15` | `5` | 10; vertical 8 | 366 | 92 |
| [Knik-Knak](Knik-Knak.md) | `$05` | `$00` | `2` | 0 | 36 | 10 |
| [Krimp](Krimp.md) | `$06` | `$03` | `3` front, `2` behind | 15 | 39 | 5 |
| [Skidda](Skidda.md) | `$07` | `$04` | `2` | 10 | 21 | 4 |
| [Kobble](Kobble.md) | `$14` | `$01` | `2` | 10 | 99 | 0 |
| [Koco](Koco.md) | `$16` | `$02` | `2` | 10 | 90 | 20 |
| [Booty Bird](Booty_Bird.md) | `$18` | `$05` | `2` | 0 | 7 | 6 |
| [Krusha](Krusha.md) | `$1A` | `$07` | `9`/`7`, `0`, `E` | up to 35 | 29 | 0 |
| [Kuchuka](Kuchuka.md) | `$3D`, `$3E` | `$1F` | `0`; bomb `5` | 0; bomb 35, slowing to 20 | 13 | 8 |
| [Bounty Bass](Bounty_Bass.md) | `$21` | `$0A` | `2` | 10 | 44 | 5 |
| [Lurchin](Lurchin.md) | `$25` | `$0D` | `5` closed, `2` open | 8 or 0 | 140 | 15 |
| [Bazza](Bazza.md) | `$23`, `$26` | `$09` | `2` | 26 | 32 | 0 |
| [Klasp](Klasp.md) | `$28`, `$2D` | `$06` | `5` | 15 | 58 | 5 |
| [Bristles](Bristles.md) | `$29` | `$0F` | `4` front, `5` behind | 12 | 92 | 0 |
| [Nid](Nid.md) | `$2B` | `$10` | `8` | 0 | 8 | 4 |
| [Krumple](Krumple.md) | `$2C` | `$16` | `2`, `5`, `6`, `E` | 10 | 48 | 1 |
| [Lemguin](Lemguin.md) | `$2F`, `$30` | `$14` | `3` front, `2` behind | 28 | 6 | 3 |
| [Minky](Minky.md) | `$34`, `$36` | `$13` | `0`; acorn `4` | 0; acorn 40 | 26 | 8 |
| [Kopter](Kopter.md) | `$3B` | `$1D` | `3` | 10 down, up to 5 to the side | 9 | 9 |
| [Bazuka](Bazuka.md) | `$3F`, `$41` | `$2E` | `8`, `6`; barrel `3` | 0; barrel 40 | 16 | 7 |
| [Karbine](Karbine.md) | `$45`, `$46`, `$47` | `$34` | `0`; fireball `5`, `0` | 0; follower 20; fireball up to 70 | 34 | 2 |
| [Koin](Koin.md) | `$33` | `$17` | `6`, `8` | 0 | 33 | 0 |

## Unused

Three object types of this kind work or partly work but are in no level: a [Koco](Koco.md) meant to swim up and down (`$17`), a [Booty Bird](Booty_Bird.md) that flies from side to side (`$19`) and a second number for [Klasp](Klasp.md) (`$2D`). See [Unused content](Unused_Content.md).

## Differences between the builds

Between the English prototype and v1.0, single enemies were moved, added or removed in 13 of the 42 levels and in a few bonus stages; the articles on the enemies list the changes. From v1.0 on, all placements are the same. The only known change in enemy code is one status byte of [Nid](Nid.md); among the bosses, [Arich](Arich.md) and [KAOS](KAOS.md) differ.

## See also

- [Enemies](../casual/Enemies.md)
- [Collision](Collision.md)
- [Object System](Object_System.md)
- [Version differences](../../docs/version_differences.md)
