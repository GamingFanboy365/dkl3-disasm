# RAM map (technical)

<!-- categories: Technical, Formats -->

This page lists the main areas of **RAM** and the most useful variables. All names are in `src/ram.asm`, which holds about 390 of them.

<!-- infobox -->
| RAM map | |
|---|---|
| Work RAM | `$C000`-`$DFFF` |
| High RAM | `$FF80`-`$FFFE` |
| Save RAM | `$A000`-`$BFFF`, opened by writing `$0A` to `$0000` |
| Source file | `src/ram.asm` |

Addresses are for US v1.0. If the Japanese release has another address, it follows in brackets. Many bytes serve a second purpose on menu screens, on the map or in a boss fight; the source notes that. Names such as `wDF05` simply repeat the address.

## Areas

| Range | Contents |
|---|---|
| `$C000`-`$C09F` | Sprite list for the OAM DMA |
| `$C0B0`-`$C0DF` | Sprite tile requests, 8 x 6 bytes |
| `$C100`-`$C1FF` | 8 object slots of `$20` bytes |
| `$C200`-`$C29F` | 20 collectibles of 8 bytes |
| `$C2A0`-`$C2DF` | Extra object data, 8 x 8 bytes |
| `$C2E0`-`$C2EB` | Table of used sprite tile units |
| `$C300`-`$C58A` | Transfer queue and generated copy code |
| `$C5A0`-`$C5FF` | Variables of the level |
| `$C600`-`$CEFF` | Row pointers and unpacked level map |
| `$CF00`-`$CF4F` | Copy of the save data for the world map |
| `$D000`-`$DAF5` | Block of unused songs; title input at `$D100`; text tiles in the Japanese builds |
| `$DAF6`-`$DAFB` | Music tempo |
| `$DB00`-`$DEFF` | Lower half of each page: a sound channel. Upper half: map strip, drawing code, camera and other variables |
| `$DF00`-`$DF30` | Player |
| `$DF50`-`$DFA0` | Level flow, menus, map |
| `$FF80`-`$FF8E` | DMA routine |
| `$FFA0`-`$FFFC` | Fast variables, counters, save data in use |

## Level and stage

| Address | Name | Meaning |
|---|---|---|
| `$C5A0` | `wStartPositions` | Five pairs x, y in blocks: start, checkpoint, returns from bonus stages 1 to 3 |
| `$C5AA` | `wBonusStageIds` | Three bonus stage numbers, `$FF` for none |
| `$C5B1` | `wExitCode` | Why the stage ended: `$FF` normal, 0-2 bonus stage entered, 3 bonus stage finished |
| `$C5BF` | `wLostWorldGateFlags` | Bit 1: 35 DK Coins shown, bit 0: Last Stand opened |
| `$C5BB` | `wMusicOffsetFlag` | The next stage adds `$14` to its song |
| `$C5C0` (`$C5C1`) | `wParticleType` | 0 snow, 1 rain, `$FF` none |
| `$C5E3` (`$C5E4`) | `wWaterLine` | Position of the water line |
| `$C5EA` (`$C5EB`) | `wLevelWidth` | Width in blocks |
| `$C5EB` (`$C5EC`) | `wLevelHeight` | Height in blocks |
| `$C5EC` (`$C5ED`) | `wC5EC` | Stage type: 0 token, 1 stars, 2 baddies, 3 warp room, `$FE` back from a bonus stage, `$FF` level |
| `$C5ED` (`$C5EE`) | `wC5ED` | Bonus time left, BCD |
| `$C5EE` (`$C5EF`) | `wC5EE` | Stars or baddies left, BCD |
| `$C5F3` (`$C5F4`) | `wLevelEndTimer` | Counts down every 4 frames; the level ends at 0 |
| `$C600` | `wMapRowPointers` | One big-endian pointer per map row, then the unpacked map |
| `$DF5A` | `wExitLevel` | Not 0: leave the level loop |
| `$DF62` | `wLevelProperties` | Flags from the header: bit 0 ice, 3 face left, 5 camera hold, 6 water color split |
| `$DF63` | `wLevelBottom` | Falling below this pixel row ends the stage; big-endian |
| `$DF67` | `wPlayerLeaving` | 1 dying, 2 leaving through an exit |
| `$DF6E` | `wStageCleared` | The stage was won |
| `$DF7A` | `wInBonusStage` | A bonus header is loaded |
| `$DF7B` | `wWaterRow` | Block row of the water, `$FF` for none |

## Player

The player is one block of variables from `$DF00`. [Player engine](Player_Engine.md) explains how they work together.

| Address | Name | Meaning |
|---|---|---|
| `$DF00` | `wDF00` | Character: 0 Kiddy, 1 Dixie, 2 Ellie, 3 Squawks, 4 Enguarde, 5 Squitter, 7 toboggan |
| `$DF05` | `wDF05` | X in pixels, big-endian |
| `$DF07` | `wDF07` | Y in pixels, big-endian |
| `$DF09` | `wPlayerFacing` | 0 right, 1 left |
| `$DF0A` | `wPlayerFrame` | Animation frame; bit 7: its tiles are queued |
| `$DF0B` | `wDF0B` | Sprite number |
| `$DF0E` | `wPlayerTargetXVel` | Wanted X speed, 1/16 pixel per frame |
| `$DF0F` | `wPlayerTargetYVel` | Wanted Y speed |
| `$DF10` | `wDF10` | X speed |
| `$DF11` | `wDF11` | Y speed |
| `$DF12` | `wPlayerPhysics` | Bit 0 tile collision, 1 gravity, 2 on a rope, 3 the rope is horizontal, 4 stomping, 5 rolling, 6 invincible |
| `$DF13` | `wDF13` | State; bit 7: just entered |
| `$DF15` | `wPlayerContact` | Touched: bit 0 ground, 1 wall, 2 horizontal rope, 3 vertical rope, 4 sticky, 5 hazard, 6 rope top |
| `$DF22` | `wContactTimer` | Object contact is off while it runs |
| `$DF23` | `wKongLetters` | Bits 0-3: K, O, N, G; bit 4: life given |
| `$DF28` | `wCarriedSlot` | Carried object, `$FF` for none |
| `$DF2A` | `wPlayerSubmerged` | Below the water line |
| `$DF30` | `wDF30` | Frames of protection after a hit |

## Camera and screen

| Address | Name | Meaning |
|---|---|---|
| `$DE80` | `wScrollX` | Camera X in pixels, big-endian |
| `$DE82` | `wScrollY` | Camera Y in pixels, big-endian |
| `$DE93` | `wCameraLookahead` | Extra distance in the walking direction |
| `$DE9E` | `wDE9E` | Frame counter |
| `$DEB4` | `wGfxPhase` | 0 to 2; spreads tile uploads over three frames |
| `$C300` | `wTransferCount` | Tiles waiting for VRAM |
| `$C301` | `wTransferQueue` | Entries of 6 bytes: flag, bank, target, source |
| `$C3C0` | `wTransferCode` | Copy code written by the game, 51 bytes per tile |
| `$DF6A` | `wBlankTimer` | Frames until the palettes are switched on |

## Input and chance

| Address | Name | Meaning |
|---|---|---|
| `$DEA1` | `wDEA1` | Buttons held: high nibble D-pad (Down, Up, Left, Right), low nibble Start, Select, B, A |
| `$DEA2` | `wDEA2` | Buttons pressed in this frame |
| `$DEA3` | `wAHeldFrames` | Frames A has been held |
| `$DEA4` | `wForwardInput` | Held buttons with left and right turned into backward and forward |
| `$DEA6` | `wRandomState` | 4 bytes of the random generator |

## Sound

| Address | Name | Meaning |
|---|---|---|
| `$DAF6` | `wMusicTempoPhase` | Tempo counter |
| `$DAF7` | `wMusicTempo` | Added to the counter every frame |
| `$DB00` | `wDB00` | Pulse 1 state; pulse 2 at `$DC00`, wave at `$DD00`, noise at `$DE00` |
| `$DF56` | `wSfxRequest1` | Sound effect to start on pulse 1; the next three bytes are for the other channels |

## High memory

| Address | Name | Meaning |
|---|---|---|
| `$FF80` | `hFF80` | OAM DMA routine, 15 bytes |
| `$FFA1` | `hPlainGameBoy` | 0 on a Super Game Boy |
| `$FFA3` (`$FFA2`) | `hSaveFileOffset` | `$00`, `$50` or `$A0`: the open file |
| `$FFA4` (`$FFA3`) | `hParentLevel` | Level to return to |
| `$FFA5` (`$FFA4`) | `hBonusIndex` | Bonus stage of the level, 0-2 |
| `$FFA6` (`$FFA5`) | `hFFA6` | Level number; bit 7: bonus stage |
| `$FFA7` (`$FFA6`) | `hCheckpointLevel` | Level whose Star Barrel was reached, `$FF` for none |
| `$FFA8` (`$FFA7`) | `hCheckpointLetters` | KONG Letters at the checkpoint |
| `$FFAA` (`$FFA9`) | `hFFAA` | Lives |
| `$FFAB` (`$FFAA`) | `hFFAB` | Bananas, BCD |
| `$FFAC` (`$FFAB`) | `hFFAC` | Leading Kong: 0 Kiddy, 1 Dixie |
| `$FFAD` (`$FFAC`) | `hFFAD` | 1 with a partner |
| `$FFAE` (`$FFAD`) | `hFFAE` | World, 0-5, and 6 for the overworld map |
| `$FFAF` (`$FFAE`) | `hFFAF` | Point on the map |
| `$FFB0` (`$FFAF`) | `hFFB0` | Clock: hours |
| `$FFB1` (`$FFB0`) | `hFFB1` | Clock: minutes |
| `$FFB2` (`$FFB1`) | `hFFB2` | Clock: seconds |
| `$FFB3` (`$FFB2`) | `hFFB3` | Bear Coins, BCD |
| `$FFB4` (`$FFB3`) | `hFFB4` | Bonus Coins, BCD |
| `$FFB5` (`$FFB4`) | `hFFB5` | DK Coins, BCD |
| `$FFB6` (`$FFB5`) | `hFFB6` | Watches, BCD; `$12` after the end |
| `$FFB7` (`$FFB6`) | `hObjectDistances` | 8 pairs of distances from the player to the objects |
| `$FFD7` (`$FFD6`) | `hSpawnParam0` | Parameters for a new object, 6 bytes |
| `$FFDF` (`$FFDE`) | `hFFDF` | 1 in a boss stage |
| `$FFE6` (`$FFE5`) | `hHudLine` | Screen line of the status bar |
| `$FFE9` (`$FFE8`) | `hFFE9` | Flags of this level, saved when it ends |
| `$FFEA` (`$FFE9`) | `hBonusCount` | Number of bonus stages in the level |
| `$FFF8` (`$FFF7`) | `hTileAnimType` | Animated tiles: 0 none, 1 waterfall, 2 jungle |
| `$FFF9` (`$FFF8`) | `hFFF9` | Cheats: bit 0 card game, 1 fifty lives, 2 all levels |
| `$FFFB` (`$FFFA`) | `hTimeAttack` | Time Attack is on |

## Save RAM

See [Save data](Save_Data.md).

| Address | Name | Meaning |
|---|---|---|
| `$A000` | `sA000` | File 1, `$50` bytes; files 2 and 3 at `$A050` and `$A0A0`; copies `$100` and `$200` higher |
| `$A300` | `sWorkSave` | Working copy of the open file |
| `$A30D` | `sMapFlags` | One byte per map |
| `$A315` | `sBestCardTime` | Best time of the card game |
| `$A316` | `sShopFlags` | One byte per shop |
| `$A31C` | `sLevelFlags` | One byte per level |
| `$A350` | `sA350` | Time Attack blocks, `$33` bytes each |
| `$A400` | `sA400` | List of the map objects of the loaded level |

The layout of an object slot is on the page [Object system](Object_System.md).

## Differences between versions

- **Japanese release:** `hSaveFileOffset` and nearly everything after it in high RAM is one byte lower. A number of variables between `$C5C0` and `$C5FF` are one byte higher.
- **Japanese prototype:** the same shift between `$C5C0` and `$C5FF`; high RAM as in the English builds.

## See also

- [ROM map](ROM_Map.md)
- [Main loop](Main_Loop.md)
