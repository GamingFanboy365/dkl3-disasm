# Krumple (technical)

<!-- categories: Technical, Enemies -->

**Krumple** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Krumple](../casual/Krumple.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Krumple | |
|---|---|
| Object type | `OBJ_KRUMPLE` (`$2C`) |
| Sprite | `SPR_KRUMPLE` (`$16`) |
| Set up | `KrumpleInit`, `03:5bcc` |
| Every frame | `KrumpleUpdate`, `03:5be9` |
| Hit type | Changes |

## How it works

`KrumpleUpdate` runs the shared horizontal patrol at 10/16 pixel per frame. `KrumpleSetHitType` (`03:5c37`) then picks the hit type for this frame:

| Situation | Hit type |
|---|---|
| Kiddy or Ellie, falling onto it | `2`, beaten |
| Dixie, or an animal other than Ellie with Dixie as the leading Kong, in the air | `6`, pushed off without damage |
| Rolling or spinning on the ground | `E`, pushed back without damage |
| Any other contact on the ground | `5`, hurts |

Tested in the emulator with Dixie, Kiddy, Ellie and Squitter.

## Hit type

Changes with the player, see above. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 48 | 1 |

## Where it is used

Counted from the level data of US v1.0: 48 in 14 main levels, 1 in 1 bonus stage.

| Level | Number |
|---|---|
| [Rocketeer Rally](Rocketeer_Rally.md) | 1 |
| [Vertigo Verge](Vertigo_Verge.md) | 6 |
| [Surface Tension](Surface_Tension.md) | 4 |
| [Footloose Falls](Footloose_Falls.md) | 2 |
| [Karbine Kaos](Karbine_Kaos.md) | 1 |
| [Rockface Chase](Rockface_Chase.md) | 1 |
| [Clifftop Critters](Clifftop_Critters.md) | 5 |
| [Rickety Rapids](Rickety_Rapids.md) | 6 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 4 |
| [Stalagmite Frights](Stalagmite_Frights.md) | 4 |
| [Haunted Hollows](Haunted_Hollows.md) | 5 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 1 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 2 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 6 |

| Bonus stage | Number |
|---|---|
| [Jetty Jitters](Jetty_Jitters.md), bonus stage 1 | 1 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KrumpleInit` | `03:5bcc` | `03:5bcc` | `03:5bcc` | `03:5bcc` | `03:5bcc` |
| `KrumpleUpdate` | `03:5be9` | `03:5be9` | `03:5be9` | `03:5be9` | `03:5be9` |
| `KrumpleAnim` | `03:5c05` | `03:5c05` | `03:5c05` | `03:5c05` | `03:5c05` |
| `KrumpleTurnAnim` | `03:5c19` | `03:5c19` | `03:5c19` | `03:5c19` | `03:5c19` |
| `KrumpleDefeatAnim` | `03:5c26` | `03:5c26` | `03:5c26` | `03:5c26` | `03:5c26` |

## See also

- [Krumple](../casual/Krumple.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
