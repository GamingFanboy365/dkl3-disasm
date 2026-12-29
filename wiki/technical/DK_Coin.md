# DK Coin (technical)

<!-- categories: Technical, Items -->

The **DK Coin** is the coin object, type `$14`, with parameter 2. For a description, see [DK Coin](../casual/DK_Coin.md); for the object itself, see [Bear Coin](Bear_Coin.md).

<!-- infobox -->
| DK Coin | |
|---|---|
| Object type | `$14`, `OBJTYPE_COIN`, parameter 2 |
| Start routine | `CoinInit`, `03:4ac2` |
| Update routine | `CoinUpdate`, `03:4b1f` |
| Sprites | `$38`; owned `$7E`, frame 0 |
| Counter | `hFFB5`, BCD |
| Flag in a level | bit 1 of the level byte (`hFFE9`, `sLevelFlags`) |
| Flag in a shop | bit 1 of `sShopFlags` |

## Positions

| Level | Position | Carried by |
|---|---|---|
| [Red Wharf](Red_Wharf.md) | (149,2) | [Koin](Koin.md) |
| [Seabed Shanty](Seabed_Shanty.md) | (66,23) | none, placed as an object |
| [Ford Knocks](Ford_Knocks.md) | (184,6) | Koin |
| [Total Rekoil](Total_Rekoil.md) | (4,38) | Koin |
| [Koco Channel](Koco_Channel.md) | (24,3) | Koin |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | (64,12) | Koin |
| [Coral Quarrel](Coral_Quarrel.md) | (33,65) | none, placed as an object |
| [Minky Mischief](Minky_Mischief.md) | (67,11) | Koin |
| [Jetty Jitters](Jetty_Jitters.md) | (4,4) | Koin |
| [Black Ice Blitz](Black_Ice_Blitz.md) | (227,5) | Koin |
| [Riverbank Riot](Riverbank_Riot.md) | (9,5) | Koin |
| [Miller Instinct](Miller_Instinct.md) | (9,95) | Koin |
| [Rocketeer Rally](Rocketeer_Rally.md) | (3,2) | Koin |
| [Vertigo Verge](Vertigo_Verge.md) | (22,68) | Koin |
| [Polar Pitfalls](Polar_Pitfalls.md) | (130,8) | Koin |
| [Surface Tension](Surface_Tension.md) | (160,6) | Koin |
| [Tundra Blunda](Tundra_Blunda.md) | (210,4) | Koin |
| [Redwood Rampage](Redwood_Rampage.md) | (16,10) | Koin |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | (222,5) | Koin |
| [Footloose Falls](Footloose_Falls.md) | (47,2) | Koin |
| [Deep Reef Grief](Deep_Reef_Grief.md) | (36,9) | none, placed as an object |
| [Karbine Kaos](Karbine_Kaos.md) | (7,37) | Koin |
| [Simian Shimmy](Simian_Shimmy.md) | (22,17) | Koin |
| [Rockface Chase](Rockface_Chase.md) | (17,18) | Koin |
| [Tropical Tightropes](Tropical_Tightropes.md) | (2,3) | Koin |
| [Clifftop Critters](Clifftop_Critters.md) | (21,27) | Koin |
| [Rickety Rapids](Rickety_Rapids.md) | (74,3) | Koin |
| [Bazuka Bombard](Bazuka_Bombard.md) | (13,8) | Koin |
| [Ugly Ducting](Ugly_Ducting.md) | (37,26) | Koin |
| [Stalagmite Frights](Stalagmite_Frights.md) | (29,18) | Koin |
| [Whiplash Dash](Whiplash_Dash.md) | (76,8) | Koin |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | (81,12) | Koin |
| [Haunted Hollows](Haunted_Hollows.md) | (32,35) | Koin |
| [Rainforest Rumble](Rainforest_Rumble.md) | (221,2) | Koin |
| [Barrel Boulevard](Barrel_Boulevard.md) | (39,32) | Koin |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | (55,9) | Koin |

## Where the number is tested

| Test | Number | Routine |
|---|--:|---|
| Gate to the Lost World | at least 35 | `ShowLostWorldScreen`, `03:7694` |
| K. Rool's Last Stand | exactly 42, and 6 watches | `WorldMapLoop_2`, `02:5c19` |

Once opened, the gate stays open for other files until the power is switched off, because the flag `$C5BF` belongs to no file. See [Glitches](Glitches.md). The Japanese release clears it.

## Differences between builds

The English prototype asks for the watches only at the last boss, not for the DK Coins.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `CoinInit` | `03:4ac2` | `03:4ac2` | `03:4ac7` | `03:4ac2` | `03:4ac2` |
| `CoinUpdate` | `03:4b1f` | `03:4b1f` | `03:4b24` | `03:4b1f` | `03:4b1f` |

## See also

- [DK Coin](../casual/DK_Coin.md)
