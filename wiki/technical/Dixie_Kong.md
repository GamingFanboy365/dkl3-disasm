# Dixie Kong (technical)

<!-- categories: Technical, Characters -->

**Dixie Kong** is character 1 in the code of *Donkey Kong Land III*. All player states are in bank `$02`; the movement engine and the collision with the map are in bank `$00` (see [Player Engine](Player_Engine.md) and [Collision](Collision.md)). For a description, see [Dixie Kong](../casual/Dixie_Kong.md).

<!-- infobox -->
| Dixie Kong | |
|---|---|
| Character number | `$01` in `wDF00`; the same value in `hFFAC` when leading |
| State handlers | `DixieStateHandlers`, `02:4ce6` |
| Animations | `DixieStateAnims`, `02:4d44` |
| Parameters | `CharacterParams`, `02:4029` |
| Sprites | `$22`-`$2D`, `$32`, `$33`, `$3F`-`$42` |
| On the toboggan | sprite `$78` |

## States

The state is `wDF13` without bit 7; bit 7 asks for a fresh start of the state. `$14` is the default state. States that a character does not have are 0 in the table and left out here.

| State | Name | Handler | Address | Animation |
|---|---|---|---|---|
| `$00` | Idle | `KongState_Idle` | `02:4da2` | `DixieAnim_Idle` |
| `$01` | Turn | `PlayerState_Turn` | `02:4dde` | `DixieAnim_Turn` |
| `$02` | Walk | `KongState_Walk` | `02:4e3e` | `DixieAnim_Walk` |
| `$03` | Run | `KongState_Run` | `02:4ec0` | `DixieAnim_Run` |
| `$04` | Attack | `KongState_Attack` | `02:4f55` | `DixieAnim_PonytailSpin` |
| `$05` | Jump | `DixieEllieState_Jump` | `02:503a` | `DixieAnim_Jump` |
| `$06` | Fall | `DixieEllieState_Fall` | `02:50b6` | `DixieAnim_Fall` |
| `$07` | Land | `KongState_Land` | `02:50f7` | `DixieAnim_Land` |
| `$08` | Slide | `PlayerState_Slide` | `02:512e` | `DixieAnim_Slide` |
| `$09` | Helicopter Spin | `KongState_HelicopterSpin` | `02:5151` | `KongAnim_HelicopterSpin` |
| `$0A` | Climb Idle | `KongState_ClimbIdle` | `02:51bb` | `DixieAnim_ClimbIdle` |
| `$0B` | Climb Up | `KongState_ClimbUp` | `02:51ed` | `DixieAnim_ClimbUpDown` |
| `$0C` | Climb Down | `KongState_ClimbDown` | `02:528f` | `DixieAnim_ClimbUpDown` |
| `$0D` | Climb Turn | `KongState_ClimbTurn` | `02:532c` | `DixieAnim_ClimbTurn` |
| `$0E` | Climb Dismount | `KongState_ClimbDismount` | `02:535e` | `DixieAnim_ClimbDismount` |
| `$0F` | Hang Idle | `KongState_HangIdle` | `02:5377` | `DixieAnim_HangIdle` |
| `$10` | Hang Move | `KongState_HangMove` | `02:539f` | `DixieAnim_HangMove` |
| `$11` | Climb Enter From Top | `KongState_ClimbEnterFromTop` | `02:536d` | `DixieAnim_ClimbEnterFromTop` |
| `$12` | Duck | `KongState_Duck` | `02:5456` | `DixieAnim_Duck` |
| `$13` | Stand Up | `KongState_StandUp` | `02:5492` | `DixieAnim_StandUp` |
| `$14` | Defeated | `PlayerState_Defeated` | `02:54a5` | `DixieAnim_Defeated` |
| `$15` | Bounce | `PlayerState_Bounce` | `02:54c5` | `DixieAnim_Bounce` |
| `$16` | Knockback | `PlayerState_Knockback` | `02:550b` | `DixieAnim_Knockback` |
| `$17` | In Barrel | `PlayerState_InBarrel` | `02:551d` | `PlayerAnim_InBarrel` |
| `$18` | Launched | `PlayerState_Launched` | `02:552f` | `DixieAnim_Launched` |
| `$19` | Pick Up | `KongState_PickUp` | `02:55b7` | `DixieAnim_PickUp` |
| `$1A` | Carry Idle | `KongState_CarryIdle` | `02:55c6` | `DixieAnim_CarryIdle` |
| `$1B` | Carry Walk | `KongState_CarryWalk` | `02:5632` | `DixieAnim_CarryWalk` |
| `$1C` | Carry Jump | `KongState_CarryJump` | `02:56f0` | `DixieAnim_CarryJump` |
| `$1D` | Carry Fall | `KongState_CarryFall` | `02:5740` | `DixieAnim_CarryFall` |
| `$1E` | Throw | `KongState_Throw` | `02:574a` | `DixieAnim_Throw` |
| `$1F` | Put Down | `KongState_PutDown` | `02:5761` | `DixieAnim_PutDown` |
| `$20` | Snap To Object | `KongState_SnapToObject` | `02:57c0` | `DixieAnim_SnapToObject` |
| `$21` | Carry Slide | `KongState_CarrySlide` | `02:57aa` | `DixieAnim_CarrySlide` |
| `$22` | Carry Land | `KongState_CarryLand` | `02:5770` | `DixieAnim_CarryLand` |
| `$23` | Swim | `PlayerState_Swim` | `02:57cb` | `PlayerAnim_Swim` |
| `$24` | Swim Turn | `PlayerState_SwimTurn` | `02:5893` | `PlayerAnim_SwimTurn` |
| `$2B` | Do Nothing | `PlayerState_DoNothing` | `02:589c` | `KongAnim_SwapSpin` |
| `$2C` | Wall Cling | `KongState_WallCling` | `02:58c8` | `DixieAnim_WallCling` |
| `$2D` | Updraft | `KongState_Updraft` | `02:58ec` | `DixieAnim_Updraft` |
| `$2E` | Do Nothing | `PlayerState_DoNothing` | `02:589c` | `KongAnim_TagInSpin` |

States `$22`, `$2C` and `$2D` are never entered in play. See [Unused Content](Unused_Content.md).

## Speeds

Speeds are signed bytes in 1/16 pixel per frame. An object with gravity on moves toward its target Y speed by at most 4 units per frame. The game runs at about 60 frames per second.

| Movement | Value | Pixels per frame |
|---|---|--:|
| Walk | `$19` | 1.6 |
| Run (B held) | `$23` | 2.2 |
| Attack from walking or running | `$23` | 2.2 |
| Attack from standing | `$0F` | 0.9 |
| Attack from ducking | `$14` or 0 | 1.3 or 0 |
| Chained attack | +`$0A` per hit, up to `$37` | up to 3.4 |
| Jump, start of the rise | `-$51` | 5.1 up |
| Jump, forward / with B | `$23` / `$28` | 2.2 / 2.5 |
| Fall, forward | `$23` | 2.2 |
| Gravity target | `$46` | 4.4 down |
| After stomping an enemy | `-$65`, with A held `-$6F` | 6.3 / 6.9 up |
| Helicopter spin, falling | `$0A` | 0.6 down |
| Helicopter spin, forward | `$23` | 2.2 |
| Carrying, forward | `$1E` | 1.9 |
| Vertical rope | `$0F`, with B `$19` | 0.9 / 1.6 |
| Horizontal rope | `$0F`, with B `$1E` | 0.9 / 1.9 |
| Swimming, forward | `$0F`, with B `$14` | 0.9 / 1.3 |
| Swimming, stroke up / down | `$14` | 1.3 |
| Sinking / with Down | `$0A` / `$14` | 0.6 / 1.3 |

Measured in an emulator in Red Wharf, US v1.0: a tapped jump rises 48 pixels, a held jump 71 pixels from standing and 75 with a run-up. Both Kongs reach the same heights. Holding A suspends gravity for up to 7 frames.

## Attack

`KongState_Attack` (`02:4f55`) is shared by both Kongs. It lasts 42 frames (39 for Kiddy); started from standing it covers 26 pixels. Both times were measured.

- Over an edge the attack goes on without falling for 5 frames; Kiddy gets `$14` (20). Then gravity is switched on. A starts a normal jump at any time in the attack, also in the air.
- When the attack defeats an object, bit 1 of `$DF29` is set. With B held the state restarts and the speed grows by `$0A` while it is below `$32`.
- Sliding down a steep slope (state `$08`) also counts as an attack.

## Helicopter spin

`DixieEllieState_Jump` (`02:503a`) starts state `$09` when B is newly pressed. `KongState_HelicopterSpin` (`02:5151`) then sets the fall target to `$0A` until B is released, and returns to the default state, from which Dixie falls. The fall state `$06` and the bounce state do not test B. An emulator test agrees: B pressed two frames before the top of the jump still starts the spin, B pressed after the top does nothing, and a second press after a release does nothing. From the top of a held jump the spin takes 114 frames to reach the ground 70 pixels below.

## Differences between the Kongs

|  | Kiddy | Dixie |
|---|---|---|
| Character number | 0 | 1 |
| B in a jump | nothing | helicopter spin |
| Attack past an edge | 20 frames | 5 frames |
| Forward speed in a fall | `$1E` | `$23` |
| Acceleration bytes (ground, air, ice ground, ice air) | `03 03 03 03` | `03 03 08 03` |
| Krumple, jumped on (`KrumpleSetHitType`, `03:5c37`) | defeated | bounces off |
| Hit box of a carried barrel | normal | larger |
| Climbing animation | slower | faster |

In an acceleration byte the low nibble is a shift and the high nibble masks frames, so a larger value means slower changes of speed. The third byte is used on ice. How much further Dixie slides was read from the table and not measured. The Krumple test was seen in an emulator: Kiddy bounces up and the Krumple is defeated, Dixie is pushed back and the Krumple stays.

## Hits and partner

`HurtPlayer` (`05:514e`) handles a hit. `hFFAC` holds the leading Kong and `hFFAD` whether the partner is there. With a partner the flag is cleared, `hFFAC` changes to the other Kong and the player cannot be hurt for `$4B` (75) frames. Without one the defeat state `$14` runs and a life is taken. In a bonus stage the stage ends instead. Select swaps the Kongs in the idle and swim states only.

## Differences between builds

The states and speeds are the same in all five builds. In the English prototype a failed bonus stage always brings back the Kong that entered it; from v1.0 on only an animal is changed back. The hit box on the toboggan is `$33` in the prototype and `$43` later.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `DixieStateHandlers` | `02:4ce6` | `02:4ce6` | `02:4cd4` | `02:4ce6` | `02:4ce6` |
| `DixieStateAnims` | `02:4d44` | `02:4d44` | `02:4d32` | `02:4d44` | `02:4d44` |
| `KongState_Attack` | `02:4f55` | `02:4f55` | `02:4f43` | `02:4f55` | `02:4f55` |
| `KongState_HelicopterSpin` | `02:5151` | `02:5151` | `02:513f` | `02:5151` | `02:5151` |

## See also

- [Dixie Kong](../casual/Dixie_Kong.md)
- [Kiddy Kong](Kiddy_Kong.md)
- [Player Engine](Player_Engine.md)
