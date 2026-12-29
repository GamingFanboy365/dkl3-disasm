# Krusha (technical)

<!-- categories: Technical, Enemies -->

**Krusha** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Krusha](../casual/Krusha.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Krusha | |
|---|---|
| Object type | `OBJ_KRUSHA` (`$1A`) |
| Sprite | `SPR_KRUSHA` (`$07`) |
| Set up | `KrushaInit`, `03:4d34` |
| Every frame | `KrushaUpdate`, `03:4d62` |
| Hit type | Changes |

## How it works

`KrushaUpdate` has a phase byte in the extra object data and changes the hit type with it.

| Phase | What happens | Hit type for a Kong | Hit type for an animal |
|---|---|---|---|
| 0 | Hidden. The rest timer runs down; at zero, a player within 90 pixels to the side starts phase 1 | `9`, can be carried | `7`, no effect, but shots break it |
| 1 | Rises, 36 frames | `0` | `0` |
| 3 | Runs toward the player, up to 35/16 pixels per frame | `E`, bounce or push | `E` |
| 2 | Draws back into the barrel | `0` | `0` |

A jump on it, or a thrown object, starts phase 2. After that the rest timer is set to 80. It counts every second frame, so the Krusha can be picked up for about 160 frames. While it is carried, the timer is held at 80 again; thrown, it behaves like `OBJ_WOODEN_BARREL`, with a speed of 65/16 and hit type `D`.

Tested in the emulator: waking at 80 pixels but not at 100, the push without damage, hiding after a jump, picking it up, and beating a Sneek with a thrown Krusha.

## Hit type

Changes with the phase, see above. The types are explained in [Collision](Collision.md).

## Parameters

None are used.

## Where it is used

Counted from the level data of US v1.0: 29 in 12 main levels, none in bonus stages.

| Level | Number |
|---|---|
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 2 |
| [Vertigo Verge](Vertigo_Verge.md) | 2 |
| [Tundra Blunda](Tundra_Blunda.md) | 5 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 2 |
| [Footloose Falls](Footloose_Falls.md) | 6 |
| [Rockface Chase](Rockface_Chase.md) | 1 |
| [Clifftop Critters](Clifftop_Critters.md) | 2 |
| [Rickety Rapids](Rickety_Rapids.md) | 4 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 2 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 |
| [Haunted Hollows](Haunted_Hollows.md) | 1 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 1 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KrushaInit` | `03:4d34` | `03:4d34` | `03:4d39` | `03:4d34` | `03:4d34` |
| `KrushaUpdate` | `03:4d62` | `03:4d62` | `03:4d67` | `03:4d62` | `03:4d62` |
| `KrushaHiddenAnim` | `03:4f14` | `03:4f14` | `03:4f19` | `03:4f14` | `03:4f14` |
| `KrushaRiseAnim` | `03:4f25` | `03:4f25` | `03:4f2a` | `03:4f25` | `03:4f25` |
| `KrushaWalkAnim` | `03:4f18` | `03:4f18` | `03:4f1d` | `03:4f18` | `03:4f18` |
| `KrushaHideAnim` | `03:4f37` | `03:4f37` | `03:4f3c` | `03:4f37` | `03:4f37` |

## See also

- [Krusha](../casual/Krusha.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
