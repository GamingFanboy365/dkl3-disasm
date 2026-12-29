# Tin Can Valley (technical)

<!-- categories: Technical, Worlds, Tin Can Valley -->

**Tin Can Valley** is map 4 of *Donkey Kong Land III*, counted from 0. This page lists the tables that make up its map screen. For a description of the world, see [Tin Can Valley](../casual/Tin_Can_Valley.md). The map engine itself is the same for every world.

<!-- infobox -->
| Tin Can Valley | |
|---|---|
| World number | 4 in `$FFAE` (`$FFAD` in the Japanese release) |
| Map points | 9 |
| Contents of the points | `MapNodesTinCanValley`, `02:6377` |
| Coordinates | `MapNodeCoordsTinCanValley`, `02:6311` |
| Links | `MapLinksTinCanValley`, `02:6211` |
| Walk after a win | `MapAutoWalkTinCanValley`, `02:62a3` |
| Paths | `MapPathsTinCanValley`, `02:66c5` |
| Tiles | `WorldMapTiles_TinCanValley`, `1b:6782` |
| Tilemap | `WorldMapTilemap_TinCanValley`, `1b:787a` |
| Name text | `Name_TinCanValley`, `02:6cbc` |

All addresses are for US v1.0.

## Map points

| Point | Content | Byte | X, Y | Up | Down | Left | Right | Walk after a win |
|--:|---|---|---|--:|--:|--:|--:|---|
| 0 | [Tropical Tightropes](Tropical_Tightropes.md) | `$9C` | 27, 2 | - | - | - | +1 | right |
| 1 | [Clifftop Critters](Clifftop_Critters.md) | `$94` | 73, 10 | - | +1 | -1 | +1 | right |
| 2 | [Rickety Rapids](Rickety_Rapids.md) | `$97` | 100, 44 | -1 | +1 | +1 | - | down |
| 3 | [Bazuka Bombard](Bazuka_Bombard.md) | `$9F` | 39, 61 | -1 | +1 | - | - | down |
| 4 | [Sheepy Shop](Sheepy_Shop.md) | `$FE` | 43, 85 | -1 | - | - | +1 | right |
| 5 | [Wrinkly Refuge](Wrinkly_Refuge.md) | `$FD` | 107, 90 | - | - | -1 | +1 | right |
| 6 | [Ugly Ducting](Ugly_Ducting.md) | `$A2` | 148, 90 | +1 | - | -1 | +1 | right |
| 7 | [Stalagmite Frights](Stalagmite_Frights.md) | `$98` | 210, 32 | - | -1 | -1 | +1 | right |
| 8 | [K. Rool Duel](K_Rool_Duel.md) | `$A8` | 227, 53 | -1 | - | -1 | - | none |

- The content byte is `$80` plus the level ID, `$FD` for Wrinkly Refuge or `$FE` for the Sheepy Shop. `$FF` ends the list.
- X and Y are pixels on the 256 x 144 map.
- A link is the step that is added to the point number in `$FFAF`. All steps are +1 or -1. `MapTryMove` allows a step of +1 only up to the furthest point reached, which `FindFurthestMapNode` (`02:5d51`) works out when the map is loaded.
- "Walk after a win" is the direction that the game presses by itself after a point was cleared for the first time.

## Completion

`UpdateWorldCompletionFlags` (`02:6079`) goes through the points when the map is drawn and writes one byte to SRAM, `sMapFlags` (`$A30D` + 4):

| Bit | Set when |
|--:|---|
| 0 | the boss stage was cleared |
| 1 | the DK Coin flag is set for all levels and the shop (the boss stage is left out) |
| 6 | the completion flag is set for all levels, the boss stage and the shop |

The shop has its own byte in `sShopFlags` (`$A316` + 4): bit 0 is set once the card game was played, bit 1 when the DK Coin was won and bit 6 when the watch was won.

## Shop settings

- **Bonus Coins needed for the first card game:** 60, from `BonusCoinRequirements`, `02:6fa9` (BCD, one byte per world).
- **Hints:** `HintRicketyRapids`, `02:7764` and `HintClifftopCritters`, `02:7799`.

## The boss stage

[K. Rool Duel](K_Rool_Duel.md) has the level ID `$28`. `FindFurthestMapNode` lets the player walk on to the next world on the overworld map when bit 0 of the flags of level `$24` + world number is set, so this stage opens the walk to point 5 of the overworld, [The Lost World](Lost_World.md). Choosing that point then starts the DK Coin check.

`BossDefeated` spawns a coin object. Its argument is 1 (Bonus Coin) while bit 6 of the flags of the boss stage is clear, and 0 (Bear Coin) after that.

## Differences between versions

- The points, coordinates, links and walk directions are the same in all five builds. Only their addresses differ.
- The Japanese name is ブリキのけいこく ("Tin Valley").
- The Japanese release has a color version of the map: `AttributeMap_WorldMap4`, `22:5cc5`, and `ScreenPalettes_WorldMap4`, `21:57fb`.

| Build | `MapNodesTinCanValley` | `MapNodeCoordsTinCanValley` | `WorldMapTiles_TinCanValley` |
|---|---|---|---|
| US v1.0 | `02:6377` | `02:6311` | `1b:6782` |
| US v1.1 | `02:6377` | `02:6311` | `1b:6782` |
| English prototype | `02:6361` | `02:62fb` | `1b:6782` |
| Japanese prototype | `02:636a` | `02:6304` | `1b:6781` |
| Japanese release | `02:639d` | `02:6337` | `1b:6781` |

## Pictures

`python3 tools/extract_assets.py --only screens us` writes the map to `assets/us/screens/WorldMap_TinCanValley.png`.

## See also

- [Tin Can Valley](../casual/Tin_Can_Valley.md), the player's article
- [Northern Kremisphere](Northern_Kremisphere.md), the overworld map
- [Save data](Save_Data.md)
- [Version differences](../../docs/version_differences.md)
