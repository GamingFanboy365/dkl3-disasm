# Barrel (technical)

<!-- categories: Technical, Barrels -->

The **barrel** is object type `$0D`, called the wooden barrel in the code. For a description, see [Barrel](../casual/Barrel.md).

<!-- infobox -->
| Barrel | |
|---|---|
| Object type | `$0D`, `OBJTYPE_WOODEN_BARREL` |
| Start routine | `WoodenBarrelInit`, `03:4814` |
| Update routine | `WoodenBarrelUpdate`, `03:481d` |
| Shared start | `InitThrowableBarrel`, `03:48d8` |
| Sprite | `$6A`; pieces `$43` |

## States

The state is byte `$1F` of the object.

| State | Meaning |
|---|---|
| 0, 1 | on the ground or carried; `HandleCarriedObject` (`03:6dc6`) |
| 2 | thrown, in the air |
| 3 | rolling at `$28` (2.5 pixels per frame) |
| bit 6 set | broken |

A hit on an enemy in state 2 or 3, or a wall in state 3, starts `BarrelBreakAnim`. Below the water line the object gets the falling animation of the Steel Keg.

The player throws with an X speed of `$41` (4.1 pixels per frame) and a Y speed of `-$14`. Picking up is done by `TryPickUpObject` (`02:59dd`).

`InitThrowableBarrel` sets one bit twice and loads the script of the unused TNT barrel, which both callers replace at once.

## Positions

| Level | Stage | Position |
|---|---|---|
| [Red Wharf](Red_Wharf.md) | level | (111,2) |
| [Ford Knocks](Ford_Knocks.md) | bonus stage 1 | (15,4), (9,5) |
| [Tundra Blunda](Tundra_Blunda.md) | bonus stage 1 | (4,7), (9,7), (21,7) |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `WoodenBarrelInit` | `03:4814` | `03:4814` | `03:481e` | `03:4814` | `03:4814` |
| `WoodenBarrelUpdate` | `03:481d` | `03:481d` | `03:4827` | `03:481d` | `03:481d` |
| `InitThrowableBarrel` | `03:48d8` | `03:48d8` | `03:48e2` | `03:48d8` | `03:48d8` |
| `HandleCarriedObject` | `03:6dc6` | `03:6dc6` | `03:6dc6` | `03:6dc8` | `03:6dc8` |

## See also

- [Barrel](../casual/Barrel.md)
- [Steel Keg](Steel_Keg.md)
