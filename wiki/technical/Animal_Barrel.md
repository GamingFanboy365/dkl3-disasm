# Animal Barrel (technical)

<!-- categories: Technical, Barrels -->

The **Animal Barrel** is object type `$1C`. For a description, see [Animal Barrel](../casual/Animal_Barrel.md).

<!-- infobox -->
| Animal Barrel | |
|---|---|
| Object type | `$1C`, `OBJTYPE_ANIMAL_BARREL` |
| Start routine | `AnimalBarrelInit`, `03:5369` |
| Update routine | `AnimalBarrelUpdate`, `03:5397` |
| Sprite | `$73` |
| Parameter 0 | bits 3-0 character, bits 7-4 direction (1 left) |

On contact the barrel plays its shaking animation. Then `AnimalBarrelUpdate` puts the player into state 0, sets the direction and calls `ChangeCharacter` (`00:05e9`). If the player already is the character of the barrel, `hFFAD` is set first and the partner is back. For Enguarde the target Y speed is set to `$BA`, which cancels gravity. The player is safe for `$3C` (60) frames.

Character 6 shows a snake and leaves the player without states; see [Unused Content](Unused_Content.md).

## Positions

| Level | Stage | Parameter 0 | Position |
|---|---|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | level | `$04`, Enguarde | (4,9), (42,34) |
| [Seabed Shanty](Seabed_Shanty.md) | bonus stage 1 | `$14`, Enguarde | (11,7) |
| [Ford Knocks](Ford_Knocks.md) | level | `$04`, Enguarde | (6,9) |
| [Koco Channel](Koco_Channel.md) | level | `$05`, Squitter | (91,6) |
| [Koco Channel](Koco_Channel.md) | bonus stage 1 | `$14`, Enguarde | (9,8) |
| [Barbos's Bastion](Barboss_Bastion.md) | level | `$04`, Enguarde | (3,3) |
| [Coral Quarrel](Coral_Quarrel.md) | level | `$14`, Enguarde | (61,34) |
| [Minky Mischief](Minky_Mischief.md) | level | `$03`, Squawks | (60,1), (39,42) |
| [Miller Instinct](Miller_Instinct.md) | level | `$03`, Squawks | (6,66), (5,91) |
| [Redwood Rampage](Redwood_Rampage.md) | level | `$03`, Squawks | (33,4) |
| [Footloose Falls](Footloose_Falls.md) | level | `$02`, Ellie | (12,80) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | level | `$04`, Enguarde | (48,15) |
| [Karbine Kaos](Karbine_Kaos.md) | level | `$05`, Squitter | (36,5) |
| [Rickety Rapids](Rickety_Rapids.md) | level | `$02`, Ellie | (75,53) |
| [Ugly Ducting](Ugly_Ducting.md) | level | `$03`, Squawks | (4,20), (44,20) |
| [Ugly Ducting](Ugly_Ducting.md) | bonus stage 2 | `$03`, Squawks | (4,9) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | `$05`, Squitter | (55,7), (93,21) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | bonus stage 2 | `$03`, Squawks | (4,24) |
| [Haunted Hollows](Haunted_Hollows.md) | bonus stage 2 | `$05`, Squitter | (3,7) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | `$02`, Ellie | (101,3), (33,4) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | `$03`, Squawks | (12,7) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | `$03`, Squawks | (21,31) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `AnimalBarrelInit` | `03:5369` | `03:5369` | `03:536e` | `03:5369` | `03:5369` |
| `AnimalBarrelUpdate` | `03:5397` | `03:5397` | `03:539c` | `03:5397` | `03:5397` |

## See also

- [Animal Barrel](../casual/Animal_Barrel.md)
