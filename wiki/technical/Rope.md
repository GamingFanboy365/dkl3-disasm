# Rope (technical)

<!-- categories: Technical, Objects -->

A **rope** is not an object but part of the map. Two flags in the collision table of a tileset mark it. For a description, see [Rope](../casual/Rope.md).

<!-- infobox -->
| Rope | |
|---|---|
| Horizontal rope | `COL_ROPE_H`, `$08` |
| Vertical rope | `COL_ROPE_V`, `$10` |
| Top of a rope | `COL_ROPE_TOP`, `$80`, in no tileset |
| Grabbing | `CheckRopes`, `00:0af4` |
| Vertical | `CheckVerticalRope`, `00:0b41` |
| Horizontal | `CheckHorizontalRope`, `00:0b94` |

## Grabbing

`CheckRopes` runs only for characters 0 and 1, not when the player is already on a rope, and not in the states from `$19` up or in the defeat state `$14`.

- A vertical rope puts the player into state `$8A`, moves X to the middle of the rope and clears both speeds. In six tree and cliff levels (`$0F`-`$14`) the rope is at another place in the 16 pixel cell. The test for a narrow grab zone there always passes, so the whole cell counts.
- A horizontal rope needs a Y speed that is not upward and feet within 6 pixels of the rope. The state is `$8F`. The code picks the address of the X speed but never writes to it, so the sideways speed is not cleared.

## Climbing

| Movement | Value | With B |
|---|---|---|
| Up and down | `$0F`, 0.9 pixels per frame | `$19`, 1.6 |
| Along a horizontal rope | `$0F`, 0.9 | `$1E`, 1.9 |
| Jump off, sideways | `$28`, 2.5 |  |

The climbing states are `$0A`-`$10`; see the state table of [Dixie Kong](Dixie_Kong.md).

## Moving ropes

In the three jungle levels (`$1B` to `$1D`) the horizontal ropes can move. `UpdateRopeSpeed` (`05:4b78`) looks up the player's column in `RopeSpeedData` (`05:4be6`) and stores a signed speed in `wRopeSpeed`. `UpdatePlayerXVelocity` adds it to the target speed as long as bit 2 of `wPlayerPhysics` (on a rope) is set, so the player drifts without pressing anything. `AnimateRopeTiles` scrolls the rope's tile in the same direction.

| Stage | Speed by column (16 = 1 pixel per frame) |
|---|---|
| Jungle Jeopardy | up to 10: 0; up to 80: 30; after that: 35 |
| Jungle Jeopardy, bonus stage 1 | up to 10: 30; after that: 35 |
| Tropical Tightropes | up to 10: 15; up to 80: 25; after that: 40 |
| Rainforest Rumble | up to 10: 0; after that: 10 (the level has no rope) |
| The other bonus stages of these levels | -30 (to the left) |

## Levels

| Level | In the level | In bonus stage 1 | In bonus stage 2 |
|---|---|---|---|
| [Ford Knocks](Ford_Knocks.md) | horizontal | - | - |
| [Total Rekoil](Total_Rekoil.md) | vertical | - | - |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | vertical | vertical | vertical |
| [Minky Mischief](Minky_Mischief.md) | vertical | - | vertical |
| [Jetty Jitters](Jetty_Jitters.md) | horizontal | - | - |
| [Miller Instinct](Miller_Instinct.md) | vertical | vertical | - |
| [Vertigo Verge](Vertigo_Verge.md) | horizontal and vertical | horizontal | horizontal and vertical |
| [Redwood Rampage](Redwood_Rampage.md) | vertical | vertical | - |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | horizontal | horizontal | - |
| [Karbine Kaos](Karbine_Kaos.md) | horizontal | - | - |
| [Simian Shimmy](Simian_Shimmy.md) | vertical | vertical | vertical |
| [Rockface Chase](Rockface_Chase.md) | horizontal and vertical | - | horizontal and vertical |
| [Tropical Tightropes](Tropical_Tightropes.md) | horizontal | horizontal | - |
| [Clifftop Critters](Clifftop_Critters.md) | horizontal and vertical | - | vertical |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | horizontal | - | - |
| [Rainforest Rumble](Rainforest_Rumble.md) | - | horizontal | - |
| [Barrel Boulevard](Barrel_Boulevard.md) | horizontal | - | - |

The table was made from the maps and collision flags of US v1.0.

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `CheckRopes` | `00:0af4` | `00:0af4` | `00:0af4` | `00:0b25` | `00:0ad6` |
| `CheckVerticalRope` | `00:0b41` | `00:0b41` | `00:0b41` | `00:0b72` | `00:0b23` |
| `CheckHorizontalRope` | `00:0b94` | `00:0b94` | `00:0b94` | `00:0bc5` | `00:0b76` |

## See also

- [Rope](../casual/Rope.md)
- [Collision](Collision.md)
- [Player Engine](Player_Engine.md)
