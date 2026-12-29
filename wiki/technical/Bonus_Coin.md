# Bonus Coin (technical)

<!-- categories: Technical, Items -->

The **Bonus Coin** is placed as object type `$0F` in bonus stages. After a boss fight it is the general coin object, type `$14`, with parameter 1. For a description, see [Bonus Coin](../casual/Bonus_Coin.md).

<!-- infobox -->
| Bonus Coin | |
|---|---|
| Object in a stage | `$0F`, `OBJTYPE_BONUS_STAGE_COIN` |
| Start routine | `BonusStageCoinInit`, `03:4a10` |
| Update routine | `BonusStageCoinUpdate`, `03:4a79` |
| Already owned | type `$11`, `CollectedBonusStageCoinUpdate`, `03:4a2c` |
| Sprites | `$37`; owned `$7E`, frame 1 |
| Counter | `hFFB4`, BCD |

## In a bonus stage

`wC5EE` holds the stars or enemies that are left. As long as it is not 0 the coin cannot be touched. After that the coin runs `CoinUpdate`; when it is taken, `wLevelEndTimer` is set to `$2D` (45) frames, the exit code to 3 and song `$08` is started.

The stage number decides the flag in the level byte `hFFE9`: bit 3 for the first stage, bit 4 for the second, bit 5 for a third that no level has. When all stages of a level are done, `SaveLevelCompletion` (`05:41d4`) also sets bit 6.

## After a boss

`BossDefeated` (`05:79ee`) creates the coin object with parameter 1 at the player's position, or with parameter 0, a Bear Coin, when bit 6 of the boss flags is already set. The coin sets bit 2 of the level byte. With the first five bosses this gives 72 + 5 = 77, the highest number Bear asks for. The sum was worked out from the code and not checked in a full game.

## Positions

| Level | Bonus stage 1 | Bonus stage 2 |
|---|--:|--:|
| [Red Wharf](Red_Wharf.md) | (24,2) | (14,3) |
| [Seabed Shanty](Seabed_Shanty.md) | (11,11) | (11,11) |
| [Ford Knocks](Ford_Knocks.md) | (24,3) | (19,3) |
| [Total Rekoil](Total_Rekoil.md) | (22,4) | (21,5) |
| [Koco Channel](Koco_Channel.md) | (40,4) | (29,2) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | (14,8) | (1,2) |
| [Coral Quarrel](Coral_Quarrel.md) | (30,4) | (18,4) |
| [Minky Mischief](Minky_Mischief.md) | (5,18) | (18,13) |
| [Jetty Jitters](Jetty_Jitters.md) | (23,2) | (7,7) |
| [Black Ice Blitz](Black_Ice_Blitz.md) | (2,1) | (42,3) |
| [Riverbank Riot](Riverbank_Riot.md) | (31,2) | (6,6) |
| [Miller Instinct](Miller_Instinct.md) | (24,9) | (12,1) |
| [Rocketeer Rally](Rocketeer_Rally.md) | (11,2) | (3,2) |
| [Vertigo Verge](Vertigo_Verge.md) | (11,9) | (3,15) |
| [Polar Pitfalls](Polar_Pitfalls.md) | (28,3) | (29,8) |
| [Surface Tension](Surface_Tension.md) | (22,4) | (1,9) |
| [Tundra Blunda](Tundra_Blunda.md) | (24,6) | (35,4) |
| [Redwood Rampage](Redwood_Rampage.md) | (12,19) | (12,24) |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | (30,6) | (34,4) |
| [Footloose Falls](Footloose_Falls.md) | (3,2) | (1,3) |
| [Deep Reef Grief](Deep_Reef_Grief.md) | (12,11) | (3,15) |
| [Karbine Kaos](Karbine_Kaos.md) | (24,4) | (20,4) |
| [Simian Shimmy](Simian_Shimmy.md) | (15,13) | (17,7) |
| [Rockface Chase](Rockface_Chase.md) | (41,8) | (5,13) |
| [Tropical Tightropes](Tropical_Tightropes.md) | (2,5) | (36,4) |
| [Clifftop Critters](Clifftop_Critters.md) | (8,6) | (10,3) |
| [Rickety Rapids](Rickety_Rapids.md) | (3,1) | (10,2) |
| [Bazuka Bombard](Bazuka_Bombard.md) | (10,4) | (5,11) |
| [Ugly Ducting](Ugly_Ducting.md) | (13,3) | (2,3) |
| [Stalagmite Frights](Stalagmite_Frights.md) | (29,6) | (3,4) |
| [Whiplash Dash](Whiplash_Dash.md) | (21,3) | (27,5) |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | (29,5) | (11,6) |
| [Haunted Hollows](Haunted_Hollows.md) | (28,6) | (44,6) |
| [Rainforest Rumble](Rainforest_Rumble.md) | (16,11) | (2,2) |
| [Barrel Boulevard](Barrel_Boulevard.md) | (18,9) | (18,9) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | (14,2) | (33,6) |

## Differences between builds

In the English prototype the coin can still be taken while the stage is already ending; from v1.0 on it is ignored once the end timer runs. The coin was moved in Total Rekoil 1, Surface Tension 2, Polar Pitfalls 2, Vertigo Verge 1 and 2 and Stalagmite Frights 2.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `BonusStageCoinInit` | `03:4a10` | `03:4a10` | `03:4a1a` | `03:4a10` | `03:4a10` |
| `BonusStageCoinUpdate` | `03:4a79` | `03:4a79` | `03:4a83` | `03:4a79` | `03:4a79` |
| `CollectedBonusStageCoinUpdate` | `03:4a2c` | `03:4a2c` | `03:4a36` | `03:4a2c` | `03:4a2c` |

## See also

- [Bonus Coin](../casual/Bonus_Coin.md)
- [Bonus Stage](Bonus_Stage.md)
- [Bear Coin](Bear_Coin.md)
