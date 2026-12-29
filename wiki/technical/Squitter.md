# Squitter (technical)

<!-- categories: Technical, Animal friends -->

**Squitter** is character `$05`. For a description, see [Squitter](../casual/Squitter.md).

<!-- infobox -->
| Squitter | |
|---|---|
| Character number | `$05` |
| State handlers | `SquitterStateHandlers`, `02:46c5` |
| Animations | `SquitterStateAnims`, `02:471d` |
| Parameters | `CharacterParams`, `02:4049` |
| Sprites | `$5D`, `$5E` |
| Web | object type `$1D`, `SquitterWebInit`, `03:5442`, sprite `$63` |

## States

| State | Name | Handler | Address | Animation |
|---|---|---|---|---|
| `$00` | Idle | `SquitterState_Idle` | `02:47ad` | `SquitterAnim_Idle` |
| `$01` | Turn | `PlayerState_Turn` | `02:4dde` | `SquitterAnim_Turn` |
| `$02` | Walk | `SquitterState_Walk` | `02:47a5` | `SquitterAnim_Walk` |
| `$03` | Walk | `SquitterState_Walk` | `02:47a5` | `SquitterAnim_Walk` |
| `$04` | Web Shot | `SquitterState_WebShot` | `02:47da` | `SquitterAnim_WebShot` |
| `$05` | Jump | `KiddySquitterState_Jump` | `02:4ac7` | `SquitterAnim_Jump` |
| `$06` | Fall | `KiddySquitterState_Fall` | `02:4b1f` | `SquitterAnim_Fall` |
| `$07` | Land | `SquitterState_Land` | `02:4775` | `SquitterAnim_Land` |
| `$08` | Slide | `PlayerState_Slide` | `02:512e` | `SquitterAnim_Slide` |
| `$14` | Defeated | `PlayerState_Defeated` | `02:54a5` | `SquitterAnim_Defeated` |
| `$15` | Bounce | `PlayerState_Bounce` | `02:54c5` | `SquitterAnim_BounceKnockback` |
| `$16` | Knockback | `PlayerState_Knockback` | `02:550b` | `SquitterAnim_BounceKnockback` |
| `$17` | In Barrel | `PlayerState_InBarrel` | `02:551d` | `PlayerAnim_InBarrel` |
| `$18` | Launched | `PlayerState_Launched` | `02:552f` | `SquitterAnim_Launched` |
| `$23` | Swim | `PlayerState_Swim` | `02:57cb` | `PlayerAnim_Swim` |
| `$24` | Swim Turn | `PlayerState_SwimTurn` | `02:5893` | `PlayerAnim_SwimTurn` |
| `$2B` | Do Nothing | `PlayerState_DoNothing` | `02:589c` | `SquitterAnim_SwapSpin` |

## Movement

Walking and running have the same target speed, `$23` (2.2 pixels per frame). Jump and fall are shared with Kiddy. The acceleration on ice is `$33`.

`UpdateHazardTouch` in bank `$05` marks Squitter as hurt when the player is in water.

## Web

`SquitterState_WebShot` (`02:47da`) creates the web and starts a pause of `$22` (34) frames.

| Value | Setting |
|---|---|
| X speed | `$28` plus the speed of Squitter |
| Up / Down held | Y speed changed by `$14` up or down |
| Life as a shot | `$11` ticks |
| Life as a platform | `$96` (150) ticks, then it blinks and vanishes |

`SquitterWebUpdate` (`03:54a4`) turns the web into a platform when Select is pressed. The older platform is removed. In an emulator a platform lasted 339 frames, blinking included.

## Barrels

| Level | Stage | Position |
|---|---|---|
| [Koco Channel](Koco_Channel.md) | level | (91,6) |
| [Karbine Kaos](Karbine_Kaos.md) | level | (36,5) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | (55,7), (93,21) |
| [Haunted Hollows](Haunted_Hollows.md) | bonus stage 2 | (3,7) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `SquitterStateHandlers` | `02:46c5` | `02:46c5` | `02:46b3` | `02:46c5` | `02:46c5` |
| `SquitterState_WebShot` | `02:47da` | `02:47da` | `02:47c8` | `02:47da` | `02:47da` |
| `SquitterWebInit` | `03:5442` | `03:5442` | `03:5447` | `03:5442` | `03:5442` |
| `SquitterWebUpdate` | `03:54a4` | `03:54a4` | `03:54a9` | `03:54a4` | `03:54a4` |

## See also

- [Squitter](../casual/Squitter.md)
- [Animal Friends](Animal_Friends.md)
- [Player Engine](Player_Engine.md)
