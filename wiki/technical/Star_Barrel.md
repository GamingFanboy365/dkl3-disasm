# Star Barrel (technical)

<!-- categories: Technical, Barrels -->

The **Star Barrel** is object type `$0B`. For a description, see [Star Barrel](../casual/Star_Barrel.md).

<!-- infobox -->
| Star Barrel | |
|---|---|
| Object type | `$0B`, `OBJTYPE_STAR_BARREL` |
| Start routine | `StarBarrelInit`, `03:472b` |
| Update routine | `StarBarrelUpdate`, `03:475f` |
| Sprite | `$6E`, 8 frames |
| Parameter 0 | direction the player faces after a restart: 0 right, 1 left |

On contact the object plays sound `$03`, breaks and stores three values:

| Variable | Value |
|---|---|
| `hCheckpointLevel` | the current level, `hFFA6` |
| `hCheckpointLetters` | `wKongLetters` |
| `hFFA9` | the character, `wDF00` |

The place of the restart is the checkpoint position in the level header, not the position of the object. After a restart the player is held for `$23` (35) frames while the barrel shakes. The goal flag sets `hCheckpointLevel` to `$FF`. The object is not created in Time Attack.

## Positions

| Level | Barrel | Checkpoint in the header | Facing |
|---|---|---|---|
| [Red Wharf](Red_Wharf.md) | (83,4) | (83,4) | right |
| [Seabed Shanty](Seabed_Shanty.md) | (16,37) | (16,37) | left |
| [Ford Knocks](Ford_Knocks.md) | (102,4) | (102,4) | right |
| [Total Rekoil](Total_Rekoil.md) | (7,21) | (7,21) | left |
| [Koco Channel](Koco_Channel.md) | (77,10) | (77,10) | right |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | (28,23) | (28,23) | right |
| [Coral Quarrel](Coral_Quarrel.md) | (44,61) | (44,61) | right |
| [Minky Mischief](Minky_Mischief.md) | (31,35) | (31,35) | right |
| [Jetty Jitters](Jetty_Jitters.md) | (101,4) | (101,4) | right |
| [Black Ice Blitz](Black_Ice_Blitz.md) | (106,5) | (106,7) | right |
| [Riverbank Riot](Riverbank_Riot.md) | (90,9) | (90,9) | right |
| [Miller Instinct](Miller_Instinct.md) | (16,67) | (16,67) | left |
| [Rocketeer Rally](Rocketeer_Rally.md) | (14,46) | (14,46) | right |
| [Vertigo Verge](Vertigo_Verge.md) | (9,60) | (9,60) | right |
| [Polar Pitfalls](Polar_Pitfalls.md) | (116,4) | (116,4) | right |
| [Surface Tension](Surface_Tension.md) | (108,7) | (108,7) | right |
| [Tundra Blunda](Tundra_Blunda.md) | (118,4) | (118,4) | right |
| [Redwood Rampage](Redwood_Rampage.md) | (31,10) | (31,10) | right |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | (134,5) | (134,5) | right |
| [Footloose Falls](Footloose_Falls.md) | (28,43) | (28,43) | left |
| [Deep Reef Grief](Deep_Reef_Grief.md) | (54,11) | (54,11) | left |
| [Karbine Kaos](Karbine_Kaos.md) | (39,21) | (39,21) | left |
| [Simian Shimmy](Simian_Shimmy.md) | (26,31) | (26,31) | left |
| [Rockface Chase](Rockface_Chase.md) | (21,27) | (21,27) | right |
| [Tropical Tightropes](Tropical_Tightropes.md) | (94,6) | (94,6) | right |
| [Clifftop Critters](Clifftop_Critters.md) | (20,43) | (20,43) | right |
| [Rickety Rapids](Rickety_Rapids.md) | (41,31) | (41,31) | left |
| [Bazuka Bombard](Bazuka_Bombard.md) | (42,37) | (42,37) | right |
| [Ugly Ducting](Ugly_Ducting.md) | (18,26) | (18,26) | right |
| [Stalagmite Frights](Stalagmite_Frights.md) | (96,20) | (96,20) | left |
| [Whiplash Dash](Whiplash_Dash.md) | (108,6) | (108,6) | right |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | (44,20) | (44,20) | left |
| [Haunted Hollows](Haunted_Hollows.md) | (36,27) | (36,27) | left |
| [Rainforest Rumble](Rainforest_Rumble.md) | (101,2) | (101,3) | right |
| [Barrel Boulevard](Barrel_Boulevard.md) | (10,36) | (10,36) | left |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | (26,43) | (26,43) | right |

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `StarBarrelInit` | `03:472b` | `03:472b` | `03:4735` | `03:472b` | `03:472b` |
| `StarBarrelUpdate` | `03:475f` | `03:475f` | `03:4769` | `03:475f` | `03:475f` |

## See also

- [Star Barrel](../casual/Star_Barrel.md)
