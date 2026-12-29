# Ellie (technical)

<!-- categories: Technical, Animal friends -->

**Ellie** is character `$02`. The jump and fall handlers are shared with Dixie. For a description, see [Ellie](../casual/Ellie.md).

<!-- infobox -->
| Ellie | |
|---|---|
| Character number | `$02` |
| State handlers | `EllieStateHandlers`, `02:4436` |
| Animations | `EllieStateAnims`, `02:448e` |
| Parameters | `CharacterParams`, `02:4031` |
| Sprites | `$53`-`$55` |
| Water shot | object type `$43`, `EllieWaterShotInit`, `03:691b`, sprite `$31` |

## States

| State | Name | Handler | Address | Animation |
|---|---|---|---|---|
| `$00` | Idle | `EllieState_Idle` | `02:44e6` | `EllieAnim_Idle` |
| `$01` | Turn | `PlayerState_Turn` | `02:4dde` | `EllieAnim_Turn` |
| `$02` | Walk | `EllieState_Walk` | `02:4506` | `EllieAnim_Walk` |
| `$03` | Walk | `EllieState_Walk` | `02:4506` | `EllieAnim_Walk` |
| `$04` | Water Spray | `EllieState_WaterSpray` | `02:45a7` | `EllieAnim_WaterSpray` |
| `$05` | Jump | `DixieEllieState_Jump` | `02:503a` | `EllieAnim_Jump` |
| `$06` | Fall | `DixieEllieState_Fall` | `02:50b6` | `EllieAnim_Fall` |
| `$07` | Land | `EllieState_Land` | `02:45fc` | `EllieAnim_Land` |
| `$08` | Slide | `PlayerState_Slide` | `02:512e` | `EllieAnim_Slide` |
| `$09` | Water Spray | `EllieState_WaterSpray` | `02:45a7` | `EllieAnim_WaterSpray` |
| `$0A` | Launched Spray | `EllieState_LaunchedSpray` | `02:45a3` | `EllieAnim_LaunchedSpray` |
| `$14` | Defeated | `PlayerState_Defeated` | `02:54a5` | `EllieAnim_Defeated` |
| `$15` | Bounce | `PlayerState_Bounce` | `02:54c5` | `EllieAnim_BounceKnockback` |
| `$16` | Knockback | `PlayerState_Knockback` | `02:550b` | `EllieAnim_BounceKnockback` |
| `$17` | In Barrel | `PlayerState_InBarrel` | `02:551d` | `PlayerAnim_InBarrel` |
| `$18` | Launched | `EllieState_Launched` | `02:4625` | `EllieAnim_Launched` |
| `$23` | Swim | `PlayerState_Swim` | `02:57cb` | `PlayerAnim_Swim` |
| `$24` | Swim Turn | `PlayerState_SwimTurn` | `02:5893` | `PlayerAnim_SwimTurn` |
| `$2B` | Do Nothing | `PlayerState_DoNothing` | `02:589c` | `EllieAnim_SwapSpin` |

## Movement

Walking and running have the same target speed, `$23` (2.2 pixels per frame). The jump is the same as Dixie's. The acceleration bytes are `13 03 35 03`: slower than a Kong on the ground, and very slow on ice.

## Water shot

`EllieState_WaterSpray` (`02:45a7`) serves states `$04` (ground) and `$09` (in a jump). On animation frame 9 it creates the shot and starts a pause of `$14` (20) frames.

| Value | Setting |
|---|---|
| X speed | `$28` plus the speed of Ellie |
| Y speed | `-$2D`; with Up `-$55`; with Down 0 |
| Life | `$14` ticks |

Pressing B after being shot from a Barrel Cannon only plays the animation; `EllieState_LaunchedSpray` creates no shot.

`EllieState_Idle` (`02:44e6`) loads the state number for one kind of hit and never stores it, so a standing Ellie ignores it.

## Barrels

| Level | Stage | Position |
|---|---|---|
| [Footloose Falls](Footloose_Falls.md) | level | (12,80) |
| [Rickety Rapids](Rickety_Rapids.md) | level | (75,53) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | (101,3), (33,4) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `EllieStateHandlers` | `02:4436` | `02:4436` | `02:4424` | `02:4436` | `02:4436` |
| `EllieState_WaterSpray` | `02:45a7` | `02:45a7` | `02:4595` | `02:45a7` | `02:45a7` |
| `EllieWaterShotInit` | `03:691b` | `03:691b` | `03:691b` | `03:691d` | `03:691d` |
| `EllieWaterShotUpdate` | `03:697d` | `03:697d` | `03:697d` | `03:697f` | `03:697f` |

## See also

- [Ellie](../casual/Ellie.md)
- [Animal Friends](Animal_Friends.md)
- [Player Engine](Player_Engine.md)
