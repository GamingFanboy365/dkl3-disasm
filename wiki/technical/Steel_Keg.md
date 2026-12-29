# Steel Keg (technical)

<!-- categories: Technical, Barrels -->

The **Steel Keg** is object type `$1B`. It shares the start and the carrying code with the wooden [Barrel](Barrel.md). For a description, see [Steel Keg](../casual/Steel_Keg.md).

<!-- infobox -->
| Steel Keg | |
|---|---|
| Object type | `$1B`, `OBJTYPE_STEEL_KEG` |
| Start routine | `SteelKegInit`, `03:527d` |
| Update routine | `SteelKegUpdate`, `03:528c` |
| Sprite | `$08` |
| Hit box | `hitbox 3, 3, 6, 0` |

## States

| State (byte `$1F`) | Meaning |
|---|---|
| 0, 1 | on the ground or carried |
| 2 | thrown, in the air |
| 3 | rolling at `$28` (2.5 pixels per frame) |
| 4 | falling away |
| 5 | change to state 4 |

In state 3 a hit on an enemy only plays sound `$1A`; the keg keeps its speed. At the first wall the X speed is reversed and `wKegRebounded` is set. At a second wall in this state the keg falls. The flag is one variable for the whole game, not one per keg.

## Positions

| Level | Stage | Position |
|---|---|---|
| [Red Wharf](Red_Wharf.md) | level | (147,3) |
| [Ford Knocks](Ford_Knocks.md) | level | (180,5), (48,7) |
| [Total Rekoil](Total_Rekoil.md) | level | (30,14), (39,21), (7,37), (38,41) |
| [Total Rekoil](Total_Rekoil.md) | bonus stage 1 | (5,5) |
| [Koco Channel](Koco_Channel.md) | level | (20,2) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | (67,13), (69,60) |
| [Minky Mischief](Minky_Mischief.md) | level | (66,10) |
| [Jetty Jitters](Jetty_Jitters.md) | level | (17,7) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | level | (232,4) |
| [Riverbank Riot](Riverbank_Riot.md) | level | (2,4), (134,4), (145,7), (152,9) |
| [Miller Instinct](Miller_Instinct.md) | level | (3,93) |
| [Rocketeer Rally](Rocketeer_Rally.md) | level | (12,5) |
| [Vertigo Verge](Vertigo_Verge.md) | level | (27,43), (16,64) |
| [Polar Pitfalls](Polar_Pitfalls.md) | level | (142,7) |
| [Surface Tension](Surface_Tension.md) | level | (169,3), (21,8) |
| [Tundra Blunda](Tundra_Blunda.md) | level | (214,3) |
| [Redwood Rampage](Redwood_Rampage.md) | level | (15,9) |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | level | (229,5) |
| [Footloose Falls](Footloose_Falls.md) | level | (32,3) |
| [Karbine Kaos](Karbine_Kaos.md) | level | (3,30) |
| [Simian Shimmy](Simian_Shimmy.md) | level | (17,14) |
| [Rockface Chase](Rockface_Chase.md) | level | (21,17) |
| [Rockface Chase](Rockface_Chase.md) | bonus stage 1 | (23,5), (25,5), (36,6) |
| [Tropical Tightropes](Tropical_Tightropes.md) | level | (8,4) |
| [Clifftop Critters](Clifftop_Critters.md) | level | (25,28), (30,32) |
| [Rickety Rapids](Rickety_Rapids.md) | level | (68,4) |
| [Bazuka Bombard](Bazuka_Bombard.md) | level | (20,9), (26,66) |
| [Ugly Ducting](Ugly_Ducting.md) | level | (47,27) |
| [Stalagmite Frights](Stalagmite_Frights.md) | level | (38,18) |
| [Whiplash Dash](Whiplash_Dash.md) | level | (92,9) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | level | (71,10) |
| [Haunted Hollows](Haunted_Hollows.md) | level | (31,36) |
| [Rainforest Rumble](Rainforest_Rumble.md) | level | (213,3) |
| [Barrel Boulevard](Barrel_Boulevard.md) | level | (35,27) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | (45,8) |

## Differences between builds

In Tundra Blunda the map of v1.0 ends right at the keg behind the goal flag. v1.1 makes the level three blocks longer there.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `SteelKegInit` | `03:527d` | `03:527d` | `03:5282` | `03:527d` | `03:527d` |
| `SteelKegUpdate` | `03:528c` | `03:528c` | `03:5291` | `03:528c` | `03:528c` |

## See also

- [Steel Keg](../casual/Steel_Keg.md)
- [Koin](Koin.md)
