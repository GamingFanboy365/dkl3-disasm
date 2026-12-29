# Goal Flag (technical)

<!-- categories: Technical, Items -->

The **goal flag** is object type `$21`. For a description, see [Goal Flag](../casual/Goal_Flag.md).

<!-- infobox -->
| Goal flag | |
|---|---|
| Object type | `$21`, `OBJTYPE_GOAL_FLAG` |
| Start routine | `GoalFlagInit`, `03:5720` |
| Update routine | `GoalFlagUpdate`, `03:572f` |
| Sprites | `$0E`; complete level `$0B` |
| Hit box | `hitbox 2, 2, 6, 0` for both sprites |

## Touching the flag

`GoalFlagUpdate` ignores the contact in the carrying states `$1A`-`$1F` and `$22`, and while `wOnPlatform` is set. Otherwise it

- starts `GoalFlagRaiseAnim`, or `GoalFlagCompletedRaiseAnim` when bits 1, 3 and 4 of the level byte `hFFE9` are all set (mask `$1A`: DK Coin and both bonus stages);
- sets `wPlayerLeaving` to 2, which makes the player walk off; not in level `$04`, Liftshaft Lottery;
- puts the player into state `$18` with no speed;
- sets `hCheckpointLevel` to `$FF`, so the checkpoint is gone;
- plays song `$1A` and sets `wLevelEndTimer` to `$41` (65) frames.

## Positions

All flags have parameter 1.

| Level | Position |
|---|---|
| [Red Wharf](Red_Wharf.md) | (149,6) |
| [Seabed Shanty](Seabed_Shanty.md) | (69,58) |
| [Ford Knocks](Ford_Knocks.md) | (188,5) |
| [Total Rekoil](Total_Rekoil.md) | (3,6) |
| [Koco Channel](Koco_Channel.md) | (161,5) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | (5,22) |
| [Coral Quarrel](Coral_Quarrel.md) | (2,5) |
| [Minky Mischief](Minky_Mischief.md) | (75,16) |
| [Jetty Jitters](Jetty_Jitters.md) | (207,5) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | (222,4) |
| [Riverbank Riot](Riverbank_Riot.md) | (203,11) |
| [Miller Instinct](Miller_Instinct.md) | (4,6) |
| [Rocketeer Rally](Rocketeer_Rally.md) | (23,3) |
| [Vertigo Verge](Vertigo_Verge.md) | (32,97) |
| [Polar Pitfalls](Polar_Pitfalls.md) | (206,4) |
| [Surface Tension](Surface_Tension.md) | (200,5) |
| [Tundra Blunda](Tundra_Blunda.md) | (205,3) |
| [Redwood Rampage](Redwood_Rampage.md) | (52,7) |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | (232,5) |
| [Footloose Falls](Footloose_Falls.md) | (2,6) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | (66,72) |
| [Karbine Kaos](Karbine_Kaos.md) | (68,37) |
| [Simian Shimmy](Simian_Shimmy.md) | (2,4) |
| [Rockface Chase](Rockface_Chase.md) | (3,9) |
| [Tropical Tightropes](Tropical_Tightropes.md) | (209,7) |
| [Clifftop Critters](Clifftop_Critters.md) | (9,114) |
| [Rickety Rapids](Rickety_Rapids.md) | (70,4) |
| [Bazuka Bombard](Bazuka_Bombard.md) | (2,6) |
| [Ugly Ducting](Ugly_Ducting.md) | (46,5) |
| [Stalagmite Frights](Stalagmite_Frights.md) | (98,34) |
| [Whiplash Dash](Whiplash_Dash.md) | (183,4) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | (77,12) |
| [Haunted Hollows](Haunted_Hollows.md) | (2,4) |
| [Rainforest Rumble](Rainforest_Rumble.md) | (217,3) |
| [Barrel Boulevard](Barrel_Boulevard.md) | (2,76) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | (67,65) |

## Differences between builds

A third, chequered flag (`Sprite_UnusedChequeredFlag`, `0c:7080`) exists in the ROM and is never used.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `GoalFlagInit` | `03:5720` | `03:5720` | `03:5725` | `03:5720` | `03:5720` |
| `GoalFlagUpdate` | `03:572f` | `03:572f` | `03:5734` | `03:572f` | `03:572f` |

## See also

- [Goal Flag](../casual/Goal_Flag.md)
