# Warp Barrel (technical)

<!-- categories: Technical, Barrels -->

The **Warp Barrel** is the [Bonus Barrel](Bonus_Barrel.md) object, type `$0A`, with parameter 0 set to 2. For a description, see [Warp Barrel](../casual/Warp_Barrel.md).

<!-- infobox -->
| Warp Barrel | |
|---|---|
| Object type | `$0A`, `OBJTYPE_BONUS_BARREL`, parameter 0 = 2 |
| Start routine | `BonusBarrelInit`, `03:4675` |
| Update routine | `BonusBarrelUpdate`, `03:46ba` |
| Sprite | `$6D`, frame 1 |
| Way out | type `$23`, `OBJTYPE_EXIT_TRIGGER`, `ExitTriggerInit`, `03:5810` |

The barrel uses the third stage number and the third return position of the level header. The warp room is stored like a bonus stage, with kind 3 and no goal. An invisible Exit Trigger with parameter 3 ends it.

## Positions

| Level | Barrel | Return position | Exit triggers in the room |
|---|---|---|---|
| [Red Wharf](Red_Wharf.md) | (65,3) | (147,6) | (13,4) |
| [Seabed Shanty](Seabed_Shanty.md) | (24,3) | (67,57) | (17,3), (17,4), (17,5) |
| [Ford Knocks](Ford_Knocks.md) | (32,6) | (186,5) | (10,3) |
| [Total Rekoil](Total_Rekoil.md) | (32,34) | (14,5) | (15,3) |
| [Koco Channel](Koco_Channel.md) | (12,2) | (159,5) | (11,3) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | (69,56) | (3,22) | (20,5) |

All six have parameter 1 set to `$80` (hidden).

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `BonusBarrelInit` | `03:4675` | `03:4675` | `03:467f` | `03:4675` | `03:4675` |
| `BonusBarrelUpdate` | `03:46ba` | `03:46ba` | `03:46c4` | `03:46ba` | `03:46ba` |
| `ExitTriggerInit` | `03:5810` | `03:5810` | `03:5815` | `03:5810` | `03:5810` |
| `ExitTriggerUpdate` | `03:582e` | `03:582e` | `03:5833` | `03:582e` | `03:582e` |

## See also

- [Warp Barrel](../casual/Warp_Barrel.md)
