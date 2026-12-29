# Main loop (technical)

<!-- categories: Technical, Engine -->

The **main loop** is a set of nested loops in bank `00`: title, file select, world map, and inside them the loop that runs a level frame by frame.

<!-- infobox -->
| Main loop | |
|---|---|
| Start | `Start`, `00:0150` |
| Cold start | `ColdBootInit`, `00:37a3` |
| Level loop | `LevelLoop`, `00:031b` |
| Drawing | `UpdateScreen`, `00:338a` |
| Joypad | `ReadJoypad`, `00:386b` |
| Random numbers | `Random`, `00:380d` |

## From power-on to a level

1. `ColdBootInit` turns the screen off, clears work, high and video memory, sets the palettes and copies the OAM DMA routine to `$FF80`.
2. `InitGame` (`00:0156`) checks the [save files](Save_Data.md) and looks for a [Super Game Boy](Super_Game_Boy.md).
3. `SoftReset` (`00:0169`): copyright and title screen. A restart with A, B, Select and Start begins here.
4. `FileSelect` (`00:019f`), then `StartFile` (`00:01b2`). A file with [Time Attack](Time_Attack.md) shows its menu first.
5. `EnterWorldMap` (`00:01c2`) and `WorldMapLoop` (`00:01c9`). Choosing a point gives a level, a shop or a refuge.
6. `PlayLevel` (`00:022d`) loads and runs the level until the Kongs leave it.
7. If the last fight was won, `GameBeaten` (`00:020c`) runs the ending. Otherwise the game goes back to the map.

## A stage

`StartStage` (`00:02d2`) prepares the first picture, starts the song and enters `LevelLoop`. The loop ends when `wExitLevel` is set. `wExitCode` then decides:

| `wExitCode` | Next |
|--:|---|
| `$FF` | `LeaveNormalLevel` (`00:040e`), or `LoseLife` (`00:041d`) if the level was not finished |
| 0-2 | `EnterBonusStage` with this number |
| 3 | `LeaveBonusStage`, back to the parent level |

A normal exit always leads back to the world map, also after a lost life. If the same level is chosen again, it starts at its [Star Barrel](Star_Barrel.md) if that was broken. With no lives left the game over screen follows, then the title.

## One frame

The order in `LevelLoopBody` (`00:033e`):

| Step | Routines |
|--:|---|
| 1 | `ClearOamBuffer`, `ReadJoypad`, `HandleControlLock` |
| 2 | `AnimateLevelTiles`, `UpdatePartnerIcon` |
| 3 | `UpdateSound`, `PlayQueuedSfx` |
| 4 | `UpdateBananaHud`, `UpdateItemCounterPopup`, `UpdateKongLetters` |
| 5 | `UpdatePlayer`, `UpdateCamera`, `DrawPlayer`: see [Player engine](Player_Engine.md) |
| 6 | `UpdateObjects`, `ProcessSpriteTileQueue`, `DrawObjects`: see [Object system](Object_System.md) |
| 7 | `UpdateHazardTouch`, `UpdateWeather`, `UpdateBubbles`, `UpdateBonusTimer` |
| 8 | `UpdateScreen` |
| 9 | `TickPlatformTimer`, `UpdateGameTimer`, `HandleSquitterWebShot` |
| 10 | `HandlePause`, `TickDeathTimer`, `TickExitTimer`, `UpdateFadeIn`, `CheckTagPartner`, `TickFrameCounters` |

If a frame took too long, `RunCatchUpFrame` (`00:052d`) repeats the logic once without drawing. It does so when the screen is already at line `$20` or later (`$08` in the Japanese release).

## Drawing

There is no timer or VBlank routine that does work. The program itself waits for the right screen line.

`UpdateScreen` first waits for the line where the status bar begins. From there to the end of VBlank it

- starts the OAM DMA for the sprites,
- copies up to a limited number of tiles from the transfer queue at `$C301`,
- draws the new row or column of the map if the camera moved.

The queue has 6 bytes per entry: a flag, the bank, the target and the source. The copy code is in RAM at `$C3C0`. It is one long run without a loop and uses the stack pointer to read. The game patches its addresses before each use.

`wGfxPhase` counts 0, 1, 2 and spreads the uploads for player and objects over three frames.

## Interrupts

| Vector | Use |
|---|---|
| VBlank, `$40` | Only turns the sprites on again |
| STAT, `$48` | At the status bar: sprites off, other palette. At the water line: other palette |
| Timer, serial, joypad | Not used |

## Random numbers

`Random` mixes four bytes at `$DEA6`. `SeedRandom` sets them from one byte, `wRandomSeed`. The world map, the card game and the blinking Barrel Cannon each choose a seed of their own.

## Demo

After 26 x 64 frames on the title screen a level is played by itself. The demo data in bank `14` is a list of pairs: buttons held and number of frames. `ReadJoypad` takes its input from there.

## Differences between versions

- The Japanese release switches to double speed at the start (`EnableDoubleSpeed`, `22:777a`) and shows a notice on other systems.
- The empty routine `StubFrameHook` is called every frame in the other four builds.
- The English prototype checks the Time Attack blocks at power-on, the other builds at the file select.

## See also

- [RAM map](RAM_Map.md)
- [ROM map](ROM_Map.md)
