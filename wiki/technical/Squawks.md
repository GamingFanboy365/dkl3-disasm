# Squawks (technical)

<!-- categories: Technical, Animal friends -->

**Squawks** is character `$03`. For a description, see [Squawks](../casual/Squawks.md).

<!-- infobox -->
| Squawks | |
|---|---|
| Character number | `$03` |
| State handlers | `SquawksStateHandlers`, `02:4061` |
| Animations | `SquawksStateAnims`, `02:40b9` |
| Parameters | `CharacterParams`, `02:4039` |
| Sprites | `$5F` |
| Egg | object type `$29`, `SquawksEggInit`, `03:5b29`, sprite `$11` |

## States

| State | Name | Handler | Address | Animation |
|---|---|---|---|---|
| `$00` | Fly | `SquawksState_Fly` | `02:4111` | `SquawksAnim_Fly` |
| `$01` | Spit Egg | `SquawksState_SpitEgg` | `02:41dd` | `SquawksAnim_SpitEgg` |
| `$14` | Defeated | `PlayerState_Defeated` | `02:54a5` | `SquawksAnim_Defeated` |
| `$15` | Bounce | `PlayerState_Bounce` | `02:54c5` | `SquawksAnim_Launched` |
| `$16` | Do Nothing | `PlayerState_DoNothing` | `02:589c` | `SquawksAnim_KnockbackSwap` |
| `$17` | In Barrel | `PlayerState_InBarrel` | `02:551d` | `PlayerAnim_InBarrel` |
| `$18` | Launched | `SwimmerFlierState_Launched` | `02:4227` | `SquawksAnim_Launched` |
| `$23` | Swim | `PlayerState_Swim` | `02:57cb` | `PlayerAnim_Swim` |
| `$24` | Swim Turn | `PlayerState_SwimTurn` | `02:5893` | `PlayerAnim_SwimTurn` |
| `$2B` | Do Nothing | `PlayerState_DoNothing` | `02:589c` | `SquawksAnim_KnockbackSwap` |

## Flying

| Movement | Value | Pixels per frame |
|---|---|--:|
| Forward / with B | `$19` / `$23` | 1.6 / 2.2 |
| Sinking / with Down | `$14` / `$1E` | 1.3 / 1.9 |
| Flap (A) | lift for `$1E` (30) frames; Up adds `$0F`, Down takes `$0F` away |  |

`SquawksState_Fly` (`02:4111`) has a separate branch with constant lift for level `$23`, Whiplash Dash. That level has no Squawks barrel, so the branch is a leftover.

## Egg

`SquawksState_SpitEgg` (`02:41dd`) creates the egg on animation frame `$0B` and starts a pause of `$14` (20) frames. The egg gets an X speed of `$28` plus the speed of the bird, a Y speed of `-$1E`, falls in an arc and lasts `$14` ticks. It shares sprite `$11` with the acorn of [Minky](Minky.md).

## Barrels

| Level | Stage | Position |
|---|---|---|
| [Minky Mischief](Minky_Mischief.md) | level | (60,1), (39,42) |
| [Miller Instinct](Miller_Instinct.md) | level | (6,66), (5,91) |
| [Redwood Rampage](Redwood_Rampage.md) | level | (33,4) |
| [Ugly Ducting](Ugly_Ducting.md) | level | (4,20), (44,20) |
| [Ugly Ducting](Ugly_Ducting.md) | bonus stage 2 | (4,9) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | bonus stage 2 | (4,24) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | (12,7) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | (21,31) |

## Differences between builds

In the English prototype the egg appears at the middle of the bird. From v1.0 on it appears 11 pixels further forward.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `SquawksStateHandlers` | `02:4061` | `02:4061` | `02:4061` | `02:4061` | `02:4061` |
| `SquawksState_Fly` | `02:4111` | `02:4111` | `02:4111` | `02:4111` | `02:4111` |
| `SquawksState_SpitEgg` | `02:41dd` | `02:41dd` | `02:41dd` | `02:41dd` | `02:41dd` |
| `SquawksEggInit` | `03:5b29` | `03:5b29` | `03:5b29` | `03:5b29` | `03:5b29` |
| `SquawksEggUpdate` | `03:5b6b` | `03:5b6b` | `03:5b6b` | `03:5b6b` | `03:5b6b` |

## See also

- [Squawks](../casual/Squawks.md)
- [Animal Friends](Animal_Friends.md)
- [Player Engine](Player_Engine.md)
