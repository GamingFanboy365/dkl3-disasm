# Animal Friends (technical)

<!-- categories: Technical, Animal friends -->

**Animal friends** are characters `$02` to `$05` of the player engine. A character has a table of state handlers, a table of animations and eight parameter bytes. For a description, see [Animal Friends](../casual/Animal_Friends.md).

<!-- infobox -->
| Animal friends | |
|---|---|
| Character number | `wDF00` |
| State tables | `CharacterStateTables`, `02:4001` |
| Parameters | `CharacterParams`, `02:4021` |
| Change of character | `ChangeCharacter`, `00:05e9` |
| Barrel | [Animal Barrel](Animal_Barrel.md), object type `$1C` |

## Characters

| Number | Character | Handlers | Parameters | Acceleration (ground, air, ice ground, ice air) |
|---|---|---|---|---|
| 0 | [Kiddy](Kiddy_Kong.md) | `02:4a0b` | `02:4021` | `03 03 03 03` |
| 1 | [Dixie](Dixie_Kong.md) | `02:4ce6` | `02:4029` | `03 03 08 03` |
| 2 | [Ellie](Ellie.md) | `02:4436` | `02:4031` | `13 03 35 03` |
| 3 | [Squawks](Squawks.md) | `02:4061` | `02:4039` | `13 13 13 13` |
| 4 | [Enguarde](Enguarde.md) | `02:4258` | `02:4041` | `15 15 15 15` |
| 5 | [Squitter](Squitter.md) | `02:46c5` | `02:4049` | `03 03 33 03` |
| 6 | none (snake) | 0 | `02:4051` | `03 03 33 03` |
| 7 | [Toboggan](Toboggan.md) | `02:4838` | `02:4059` | `35 03 35 03` |

The full record is: start state, default state (`$14`), character number, 0, and the four acceleration bytes. In an acceleration byte the low nibble is a shift and the high nibble a mask for frames without a change. Kiddy and Dixie have 47 states, the others 44.

Entry 6 has no tables. A barrel with that number shows a snake; the player then stays in place as a puff of smoke.

## Changing

- The Animal Barrel sets the character and makes the player safe for `$3C` (60) frames. When the player already is that animal, the partner flag `hFFAD` is set instead.
- A hit with `hFFAD` set only clears that flag and gives 75 safe frames.
- The [No Animal Sign](No_Animal_Sign.md) calls `ChangeCharacter` with `hFFAC`, the leading Kong, and ends any time of safety.
- The [Star Barrel](Star_Barrel.md) and the [Bonus Barrel](Bonus_Barrel.md) remember the character.

## Barrels

| Level | Stage | Animal | Position |
|---|---|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | level | Enguarde | (4,9), (42,34) |
| [Seabed Shanty](Seabed_Shanty.md) | bonus stage 1 | Enguarde | (11,7) |
| [Ford Knocks](Ford_Knocks.md) | level | Enguarde | (6,9) |
| [Koco Channel](Koco_Channel.md) | level | Squitter | (91,6) |
| [Koco Channel](Koco_Channel.md) | bonus stage 1 | Enguarde | (9,8) |
| [Barbos's Bastion](Barboss_Bastion.md) | level | Enguarde | (3,3) |
| [Coral Quarrel](Coral_Quarrel.md) | level | Enguarde | (61,34) |
| [Minky Mischief](Minky_Mischief.md) | level | Squawks | (60,1), (39,42) |
| [Miller Instinct](Miller_Instinct.md) | level | Squawks | (6,66), (5,91) |
| [Redwood Rampage](Redwood_Rampage.md) | level | Squawks | (33,4) |
| [Footloose Falls](Footloose_Falls.md) | level | Ellie | (12,80) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | level | Enguarde | (48,15) |
| [Karbine Kaos](Karbine_Kaos.md) | level | Squitter | (36,5) |
| [Rickety Rapids](Rickety_Rapids.md) | level | Ellie | (75,53) |
| [Ugly Ducting](Ugly_Ducting.md) | level | Squawks | (4,20), (44,20) |
| [Ugly Ducting](Ugly_Ducting.md) | bonus stage 2 | Squawks | (4,9) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | Squitter | (55,7), (93,21) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | bonus stage 2 | Squawks | (4,24) |
| [Haunted Hollows](Haunted_Hollows.md) | bonus stage 2 | Squitter | (3,7) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | Ellie | (101,3), (33,4) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | Squawks | (12,7) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | Squawks | (21,31) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `CharacterStateTables` | `02:4001` | `02:4001` | `02:4001` | `02:4001` | `02:4001` |
| `CharacterParams` | `02:4021` | `02:4021` | `02:4021` | `02:4021` | `02:4021` |
| `ChangeCharacter` | `00:05e9` | `00:05e9` | `00:05e9` | `00:061a` | `00:05de` |

## See also

- [Animal Friends](../casual/Animal_Friends.md)
