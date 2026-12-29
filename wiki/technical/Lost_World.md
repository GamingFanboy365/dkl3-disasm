# The Lost World (technical)

<!-- categories: Technical, Worlds, The Lost World -->

**The Lost World** is map 5 of *Donkey Kong Land III*, counted from 0. This page lists the tables that make up its map screen, and explains the two checks that guard the world and its last stage. For a description of the world, see [The Lost World](../casual/Lost_World.md).

<!-- infobox -->
| The Lost World | |
|---|---|
| World number | 5 in `$FFAE` (`$FFAD` in the Japanese release) |
| Map points | 9 |
| Contents of the points | `MapNodesLostWorld`, `02:6381` |
| Coordinates | `MapNodeCoordsLostWorld`, `02:6323` |
| Links | `MapLinksLostWorld`, `02:6235` |
| Walk after a win | `MapAutoWalkLostWorld`, `02:62ac` |
| Paths | `MapPathsLostWorld`, `02:6773` |
| Tiles | `WorldMapTiles_LostWorld`, `1c:51d0` |
| Tilemap | `WorldMapTilemap_LostWorld`, `14:4001` |
| Name text | `Name_TheLostWorld`, `02:6ccf` |
| Gate check | `WorldMapLoop_2`, `02:5c19` |
| Gate screen | `ShowLostWorldScreen`, `03:7694` |

All addresses are for US v1.0.

## Map points

| Point | Content | Byte | X, Y | Up | Down | Left | Right | Walk after a win |
|--:|---|---|---|--:|--:|--:|--:|---|
| 0 | [Whiplash Dash](Whiplash_Dash.md) | `$A3` | 36, 44 | - | +1 | - | +1 | right |
| 1 | [Kuchuka Karnage](Kuchuka_Karnage.md) | `$A0` | 55, 59 | -1 | - | -1 | +1 | right |
| 2 | [Haunted Hollows](Haunted_Hollows.md) | `$99` | 134, 34 | - | +1 | -1 | +1 | right |
| 3 | [Rainforest Rumble](Rainforest_Rumble.md) | `$9D` | 111, 82 | -1 | - | - | +1 | right |
| 4 | [Wrinkly Refuge](Wrinkly_Refuge.md) | `$FD` | 148, 86 | - | - | -1 | +1 | right |
| 5 | [Sheepy Shop](Sheepy_Shop.md) | `$FE` | 194, 88 | +1 | - | -1 | +1 | right |
| 6 | [Barrel Boulevard](Barrel_Boulevard.md) | `$A1` | 209, 73 | +1 | -1 | - | - | up |
| 7 | [Ghoulish Grotto](Ghoulish_Grotto.md) | `$9A` | 198, 50 | +1 | -1 | +1 | -1 | up |
| 8 | [K. Rool's Last Stand](K_Rools_Last_Stand.md) | `$A9` | 233, 254 | - | -1 | -1 | - | none |

- The content byte is `$80` plus the level ID, `$FD` for Wrinkly Refuge or `$FE` for the Sheepy Shop. `$FF` ends the list.
- X and Y are pixels on the 256 x 144 map. The Y value 254 of the last point is -2: it lies just above the top of the map.
- A link is the step that is added to the point number in `$FFAF`. All steps are +1 or -1. `MapTryMove` allows a step of +1 only up to the furthest point reached, which `FindFurthestMapNode` (`02:5d51`) works out when the map is loaded.
- "Walk after a win" is the direction that the game presses by itself after a point was cleared for the first time.

## The gate

The checks sit at the end of `WorldMapLoop_2`, after the player has chosen a point and the map has faded out. They use these variables:

| Address | Meaning |
|---|---|
| `$FFB5` | number of DK Coins, BCD |
| `$FFB6` | number of watches, BCD |
| `wLostWorldGateFlags`, `$C5BF` | bit 1: the check for the world was passed; bit 0: the check for the last stage was passed |

### Entering the world

1. The check runs on the overworld map (`$FFAE` = 6) when point 5 is chosen.
2. If bit 1 of `wLostWorldGateFlags` is set, the player goes straight in.
3. Otherwise `FarRunLostWorldGate` (`00:0523`) calls `ShowLostWorldScreen`. With `$FFB5` at `$35` or more, it sets bit 1 and shows `TextLostWorldOpen` (`03:77d6`). With less, it shows `TextLostWorldGate` (`03:7774`), and the game returns to `WorldMapMain`.

The player only gets as far as point 5 after K. Rool Duel, because `FindFurthestMapNode` stops at the first world whose boss is not beaten.

### Entering the last stage

The check runs on the map of The Lost World when level `$29`, [K. Rool's Last Stand](K_Rools_Last_Stand.md), is chosen. If bit 0 is set, the stage starts. Otherwise the same screen is shown:

- With exactly `$42` DK Coins and exactly 6 watches, bit 0 is set and `TextFinalReady` (`03:789c`) appears.
- In any other case `TextFinalNeedCoins` (`03:783b`) appears.

The map code then makes its own decision: it needs `$42` DK Coins and **6 or more** watches. The two tests differ after the ending. `KRoolFarewellScene` (`02:7ee5`) sets `$FFB6` to `$12`, so after the next power-on the screen shows the text for missing items, but the stage starts anyway. This was read in the code, not tested in play.

No coins or watches are taken away. The other levels of the world have no check of their own.

### The screen

`ShowLostWorldScreen` unpacks the picture of K. Rool (`KRoolPictureTiles`, `1c:7593`; `KRoolPictureTilemap`, `1b:7b65`), writes five lines of text from tilemap address `$99A0` on, and plays song `$1D`. The A, B or Start button ends it.

### The flags are not saved

`wLostWorldGateFlags` is in work RAM and belongs to no save file. The screen therefore comes back after every power-on. In the first four builds the flags are also kept when another file is started, so that a file without coins can enter. The Japanese release clears them in `InitPlaySession`. See [Bugs and quirks](../../docs/bugs_and_quirks.md).

### Where the 42 coins and 6 watches come from

Each of the 36 normal levels has one DK Coin. Each of the six shops can give one DK Coin and one watch as prizes in the card game: `RewardItemUpdate` (`03:6b1f`) adds them to `$FFB5` and `$FFB6` and sets bit 1 or bit 6 of `sShopFlags`, and `ShopOp_GivePrizes` (`02:70cb`) does not give a prize again once its bit is set. That makes 7 coins per world, 35 for the first five worlds.

## Completion

`UpdateWorldCompletionFlags` (`02:6079`) goes through the points when the map is drawn and writes one byte to SRAM, `sMapFlags` (`$A30D` + 5):

| Bit | Set when |
|--:|---|
| 0 | the boss stage was cleared |
| 1 | the DK Coin flag is set for all levels and the shop (the boss stage is left out) |
| 6 | the completion flag is set for all levels, the boss stage and the shop |

The shop has its own byte in `sShopFlags` (`$A316` + 5): bit 0 is set once the card game was played, bit 1 when the DK Coin was won and bit 6 when the watch was won.

## Shop settings

- **Bonus Coins needed for the first card game:** 77, from `BonusCoinRequirements`, `02:6fa9` (BCD, one byte per world).
- **Hints:** `HintWhiplashDash`, `02:77ce` and `HintHauntedHollows`, `02:77fc`.

## Differences between versions

- The points, coordinates, links and walk directions are the same in all five builds. Only their addresses differ.
- **English prototype:** the last stage needs only the six watches, not the DK Coins. The texts say so as well.
- **Japanese prototype:** the code checks for 42 DK Coins and six watches, but the text only asks for the watches.
- **Japanese release:** the texts were rewritten. `TextLostWorldGate3` (`1f:6421`), which is shown while something is missing, is worded as if the player had brought everything.
- The Japanese name is ロストワールド ("Lost World").
- The Japanese release has a color version of the map: `AttributeMap_WorldMap5`, `22:58c1`, and `ScreenPalettes_WorldMap5`, `21:577b`. The gate screen has its own colors in `AttributeMap_LostWorldGate`, `22:4671`.

| Build | `MapNodesLostWorld` | `WorldMapTiles_LostWorld` | `WorldMapLoop_2` | `ShowLostWorldScreen` |
|---|---|---|---|---|
| US v1.0 | `02:6381` | `1c:51d0` | `02:5c19` | `03:7694` |
| US v1.1 | `02:6381` | `1c:51d1` | `02:5c19` | `03:7694` |
| English prototype | `02:636b` | `1c:51d0` | `02:5c08` | `03:7694` |
| Japanese prototype | `02:6374` | `1c:51d1` | `02:5c24` | `03:769d` |
| Japanese release | `02:63a7` | `1c:51d1` | `02:5c24` | `03:76b9` |

## Pictures

`python3 tools/extract_assets.py --only screens us` writes the map to `assets/us/screens/WorldMap_LostWorld.png` and the picture of K. Rool to `assets/us/screens/KRoolPicture.png`.

## See also

- [The Lost World](../casual/Lost_World.md), the player's article
- [Tin Can Valley](Tin_Can_Valley.md)
- [Northern Kremisphere](Northern_Kremisphere.md), the overworld map
- [Save data](Save_Data.md)
- [Version differences](../../docs/version_differences.md)
