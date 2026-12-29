# Enguarde (technical)

<!-- categories: Technical, Animal friends -->

**Enguarde** is character `$04`, the only one that stays below the water line. For a description, see [Enguarde](../casual/Enguarde.md).

<!-- infobox -->
| Enguarde | |
|---|---|
| Character number | `$04` |
| State handlers | `EnguardeStateHandlers`, `02:4258` |
| Animations | `EnguardeStateAnims`, `02:42b0` |
| Parameters | `CharacterParams`, `02:4041` |
| Sprites | `$61` |

## States

| State | Name | Handler | Address | Animation |
|---|---|---|---|---|
| `$00` | Swim | `EnguardeState_Swim` | `02:4315` | `EnguardeAnim_Swim` |
| `$01` | Turn | `EnguardeState_Turn` | `02:43d0` | `EnguardeAnim_Turn` |
| `$02` | Stab | `EnguardeState_Stab` | `02:43f3` | `EnguardeAnim_Stab` |
| `$03` | Swim | `EnguardeState_Swim` | `02:4315` | `EnguardeAnim_Swim` |
| `$04` | Stab | `EnguardeState_Stab` | `02:43f3` | `EnguardeAnim_StabAlt` |
| `$14` | Defeated | `PlayerState_Defeated` | `02:54a5` | `EnguardeAnim_Defeated` |
| `$15` | Bounce | `PlayerState_Bounce` | `02:54c5` | `EnguardeAnim_BounceLaunched` |
| `$16` | Turn | `EnguardeState_Turn` | `02:43d0` | `EnguardeAnim_KnockbackSwap` |
| `$17` | In Barrel | `PlayerState_InBarrel` | `02:551d` | `PlayerAnim_InBarrel` |
| `$18` | Launched | `SwimmerFlierState_Launched` | `02:4227` | `EnguardeAnim_BounceLaunched` |
| `$23` | Swim | `EnguardeState_Swim` | `02:4315` | `EnguardeAnim_Swim` |
| `$2B` | Turn | `EnguardeState_Turn` | `02:43d0` | `EnguardeAnim_KnockbackSwap` |

## Movement

| Movement | Value | Pixels per frame |
|---|---|--:|
| Forward | `$1E` | 1.9 |
| Up / down | `$1E` | 1.9 |
| Stab | `$23` | 2.2 |

`EnguardeState_Swim` moves the Y speed by one unit per frame toward the target and stops at the water surface.

## Stab

A starts state `$02`, `EnguardeState_Stab` (`02:43f3`). The animation has four frames of 3 ticks to draw back and then moves forward at `$23`. The player counts as attacking only in this phase. Vertical control stays active.

State `$04` is a second stab that nothing starts. It has no wind-up and a speed of `$3F`. Forced in an emulator, it goes about twice as far.

## Barrels

| Level | Stage | Position |
|---|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | level | (4,9), (42,34) |
| [Seabed Shanty](Seabed_Shanty.md) | bonus stage 1 | (11,7) |
| [Ford Knocks](Ford_Knocks.md) | level | (6,9) |
| [Koco Channel](Koco_Channel.md) | bonus stage 1 | (9,8) |
| [Barbos's Bastion](Barboss_Bastion.md) | level | (3,3) |
| [Coral Quarrel](Coral_Quarrel.md) | level | (61,34) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | level | (48,15) |

Three of the barrels, in the two bonus stages and in Coral Quarrel, make Enguarde face left (`$14` instead of `$04`).

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `EnguardeStateHandlers` | `02:4258` | `02:4258` | `02:4246` | `02:4258` | `02:4258` |
| `EnguardeState_Swim` | `02:4315` | `02:4315` | `02:4303` | `02:4315` | `02:4315` |
| `EnguardeState_Stab` | `02:43f3` | `02:43f3` | `02:43e1` | `02:43f3` | `02:43f3` |

## See also

- [Enguarde](../casual/Enguarde.md)
- [Animal Friends](Animal_Friends.md)
- [Player Engine](Player_Engine.md)
