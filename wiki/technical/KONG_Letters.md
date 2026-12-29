# KONG Letters (technical)

<!-- categories: Technical, Items -->

The **KONG Letters** are objects of type `$07`. For a description, see [KONG Letters](../casual/KONG_Letters.md).

<!-- infobox -->
| KONG Letters | |
|---|---|
| Object type | `$07`, `OBJTYPE_KONG_LETTER` |
| Start routine | `KongLetterInit`, `03:44bb` |
| Update routine | `KongLetterUpdate`, `03:44e9` |
| Sprite | `$35` |
| Parameter 0 | 0 K, 1 O, 2 N, 3 G |
| Letters found | `wKongLetters` |
| Letters at the checkpoint | `hCheckpointLetters` |

## How it works

On contact bit 7 of the object's own byte `$1F` is set, sound `$09` is played and `wKongLetterTimer` is set to `$78` (120) frames, during which the letters are shown. The object then switches to screen coordinates and flies to its place in the row. When all four bits of `wKongLetters` are set, a life is added.

`StarBarrelUpdate` copies `wKongLetters` to `hCheckpointLetters`.

## Positions

| Level | K | O | N | G |
|---|---|---|---|---|
| [Red Wharf](Red_Wharf.md) | (38,3) | (71,9) | (104,1) | (134,7) |
| [Seabed Shanty](Seabed_Shanty.md) | (14,13) | (22,35) | (16,57) | (66,35) |
| [Ford Knocks](Ford_Knocks.md) | (9,9) | (97,2) | (124,2) | (155,4) |
| [Total Rekoil](Total_Rekoil.md) | (19,29) | (27,21) | (24,15) | (37,4) |
| [Koco Channel](Koco_Channel.md) | (12,5) | (50,5) | (96,2) Booty Bird | (147,6) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | (17,65) | (3,42) | (64,18) | (25,13) |
| [Coral Quarrel](Coral_Quarrel.md) | (8,57) | (29,47) | (35,20) | (21,25) |
| [Minky Mischief](Minky_Mischief.md) | (7,9) | (18,18) | (46,14) | (67,36) |
| [Jetty Jitters](Jetty_Jitters.md) | (41,4) | (93,6) | (124,2) | (166,6) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | (22,5) | (75,4) | (135,7) | (199,4) |
| [Riverbank Riot](Riverbank_Riot.md) | (51,9) | (71,9) | (111,9) | (159,10) |
| [Miller Instinct](Miller_Instinct.md) | (18,107) | (11,81) | (24,36) | (15,6) |
| [Rocketeer Rally](Rocketeer_Rally.md) | (14,92) | (18,58) | (7,25) | (8,17) |
| [Vertigo Verge](Vertigo_Verge.md) | (23,27) | (11,44) | (14,74) | (15,80) |
| [Polar Pitfalls](Polar_Pitfalls.md) | (48,10) | (79,5) | (145,4) | (189,10) |
| [Surface Tension](Surface_Tension.md) | (32,5) | (75,4) | (160,1) | (191,4) |
| [Tundra Blunda](Tundra_Blunda.md) | (24,5) | (112,6) | (161,6) | (188,5) |
| [Redwood Rampage](Redwood_Rampage.md) | (4,8) | (24,6) | (35,2) | (41,20) |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | (27,3) | (124,3) | (154,3) | (179,3) |
| [Footloose Falls](Footloose_Falls.md) | (48,75) | (34,59) | (30,35) Booty Bird | (35,14) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | (7,20) | (23,4) | (55,32) | (52,68) |
| [Karbine Kaos](Karbine_Kaos.md) | (27,4) | (63,17) | (37,38) | (58,37) |
| [Simian Shimmy](Simian_Shimmy.md) | (59,3) | (33,26) Booty Bird | (37,2) | (11,5) |
| [Rockface Chase](Rockface_Chase.md) | (20,54) | (9,48) | (42,52) | (51,32) |
| [Tropical Tightropes](Tropical_Tightropes.md) | (65,6) | (87,2) | (164,3) | (218,1) |
| [Clifftop Critters](Clifftop_Critters.md) | (17,31) | (11,47) | (22,85) | (13,107) |
| [Rickety Rapids](Rickety_Rapids.md) | (70,53) | (39,40) | (11,21) | (41,10) |
| [Bazuka Bombard](Bazuka_Bombard.md) | (18,66) | (23,29) | (37,15) | (33,9) |
| [Ugly Ducting](Ugly_Ducting.md) | (26,30) | (6,28) | (16,13) | (2,12) |
| [Stalagmite Frights](Stalagmite_Frights.md) | (15,13) | (75,13) | (48,20) | (78,32) |
| [Whiplash Dash](Whiplash_Dash.md) | (20,8) | (95,9) | (143,9) | (158,5) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | (36,32) | (80,23) | (14,6) | (71,7) |
| [Haunted Hollows](Haunted_Hollows.md) | (40,54) | (50,39) | (55,16) | (17,3) |
| [Rainforest Rumble](Rainforest_Rumble.md) | (56,6) | (81,3) | (129,6) | (172,3) |
| [Barrel Boulevard](Barrel_Boulevard.md) | (21,13) | (44,23) | (55,53) | (20,54) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | (35,6) | (11,23) | (63,45) | (42,65) |

## Differences between builds

The English prototype has only two letters in Tropical Tightropes (K and O) and in Kuchuka Karnage (K and N).

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `KongLetterInit` | `03:44bb` | `03:44bb` | `03:44bb` | `03:44bb` | `03:44bb` |
| `KongLetterUpdate` | `03:44e9` | `03:44e9` | `03:44e9` | `03:44e9` | `03:44e9` |

## See also

- [KONG Letters](../casual/KONG_Letters.md)
