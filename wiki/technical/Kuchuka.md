# Kuchuka (technical)

<!-- categories: Technical, Enemies -->

**Kuchuka** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Kuchuka](../casual/Kuchuka.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Kuchuka | |
|---|---|
| Object type | `OBJ_KUCHUKA` (`$3D`), `OBJ_KUCHUKA_BOMB` (`$3E`) |
| Sprite | `SPR_KUCHUKA` (`$1F`) |
| Set up | `KuchukaInit`, `03:6476` |
| Every frame | `KuchukaUpdate`, `03:648e` |
| Hit type | `0`; bomb `5` |

## How it works

Kuchuka runs a fixed animation loop. At one point of the loop `KuchukaUpdate` makes an `OBJ_KUCHUKA_BOMB`. Measured in the emulator, the loop is 189 frames long.

The bomb (`KuchukaBombInit`) starts with an X speed of 35/16 pixels per frame, which falls to 20/16, and a Y speed of -67/16, with normal gravity. On level ground it lands after 48 frames, 71 pixels away. When it touches the ground, `KuchukaBombUpdate` stops it, plays the explosion and sets hit type `0`, so the explosion does no harm.

Kuchuka throws to the right with facing 1, and to the left with facing 0.

## Hit type

Kuchuka `0` (no contact at all); bomb `5` (always hurts). The types are explained in [Collision](Collision.md).

## Parameters

One byte: facing.

## Where it is used

Counted from the level data of US v1.0: 13 in 4 main levels, 8 in 3 bonus stages.

| Level | Number |
|---|---|
| [Stalagmite Frights](Stalagmite_Frights.md) | 1 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 2 |
| [Haunted Hollows](Haunted_Hollows.md) | 4 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 6 |

| Bonus stage | Number |
|---|---|
| [Whiplash Dash](Whiplash_Dash.md), bonus stage 1 | 3 |
| [Kuchuka Karnage](Kuchuka_Karnage.md), bonus stage 1 | 1 |
| [Haunted Hollows](Haunted_Hollows.md), bonus stage 1 | 4 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KuchukaInit` | `03:6476` | `03:6476` | `03:6476` | `03:6476` | `03:6476` |
| `KuchukaUpdate` | `03:648e` | `03:648e` | `03:648e` | `03:648e` | `03:648e` |
| `KuchukaBombInit` | `03:6521` | `03:6521` | `03:6521` | `03:6521` | `03:6521` |
| `KuchukaBombUpdate` | `03:653b` | `03:653b` | `03:653b` | `03:653b` | `03:653b` |
| `KuchukaAnim` | `03:64b4` | `03:64b4` | `03:64b4` | `03:64b4` | `03:64b4` |
| `KuchukaBombAnim` | `03:655f` | `03:655f` | `03:655f` | `03:655f` | `03:655f` |
| `BombExplodeAnim` | `03:656e` | `03:656e` | `03:656e` | `03:656e` | `03:656e` |

## See also

- [Kuchuka](../casual/Kuchuka.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
