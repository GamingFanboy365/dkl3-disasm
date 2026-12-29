# Bugs, cheat codes and hidden details in Donkey Kong Land III

## In short

- **Three title screen codes** work in every version: a card game, 50 lives, and all levels marked as cleared.
- **The Lost World gate can be left open.** Once one save file has paid its way in, another file can enter for free until the Game Boy is switched off.
- **Time Attack can lose your best time.** In US v1.0, a slightly *slower* run can replace the record.
- **The cast list can be skipped by accident** at the end of US v1.0.
- **Select while paused does nothing useful** in some unfinished levels: it just ends the pause.
- **Boss music gets slower** after the first try.
- **You can choose the demo** by counting your button presses on the title screen.

## How to read this page

- **Seen running**: tested in an emulator, often with memory changed to reach the spot quickly.
- **Read in the code**: found by reading the disassembly only.
- Addresses are `bank:address` for US v1.0. US v1.1 uses the same address unless noted.
- Builds: *US v1.0*, *US v1.1*, *English prototype*, *Japanese prototype* (monochrome), *Japanese release* (Game Boy Color). "All builds" means these five.

## Cheat codes

**Seen running** in all builds. Enter them on the title screen. The last Right confirms the code, and a sound plays if it is correct.

| Buttons | Effect |
|---|---|
| Up, Up, Down, Left, then Right | START opens the card-matching game. Afterwards the title screen returns. |
| Down, Down, Up, Left, then Right | Start with 50 lives |
| Up, Down, Left, Left, Down, Up, then Right | All levels are marked as cleared in the file you open |

The last two can be used together.

Technical: `TitleLogInput` (`05:4169`) stores each press and `CheckAllCheatCodes` (`05:4184`) compares them when Right is pressed. The codes are at `05:41b8`, `05:41be` and `05:41c4`. In the Japanese prototype they start at `05:49c3`, and in the Japanese release at `23:6e86`.

## Bugs you can notice

### The Lost World gate stays open for other files

**Seen running.** US v1.0, US v1.1, English prototype, Japanese prototype. Fixed in the Japanese release.

K. Rool lets you into the Lost World when you have enough DK coins. The game remembers this in a flag (`$C5BF`) that belongs to no save file and is only cleared when the power comes on.

1. Open a file with enough DK coins and enter the Lost World.
2. Press A, B, Select and Start together to restart the game.
3. Open a file without DK coins. Its way into the Lost World is accepted too.

The test used a file with 35 coins and one with none, with the map position set by hand. A file with no coins was refused before step 1 and accepted after step 3. Code: `WorldMapLoop_2` (`02:5ce5`) and `ShowLostWorldScreen` (`03:7694`). The Japanese release clears the flag when a game is set up (`05:6a1b`).

### Time Attack can save a slower time

**Seen running.** US v1.0 and the English prototype. Fixed in US v1.1; read in the code, the two Japanese builds are fixed as well.

If your new time has the same minutes and seconds as the record, the hundredths decide. US v1.0 compares the wrong number: it uses the frame count (0 to 59) instead of the hundredths. So a run ending in .83 replaced a record ending in .70. US v1.1 kept the record in the same test.

Code: `SaveTimeAttackResult` (`05:5aaa`), which reads `wClockFrames` where US v1.1 reads the converted value.

### The cast list can be skipped

**Seen running**, with the frame counter set by hand. US v1.0 and the English prototype. Fixed in US v1.1; read in the code, the two Japanese builds use other routines without this fault.

After the K. Rool Duel the game shows the cast and then the staff. If a frame counter is even at that moment, the cast list ends at once and the staff list begins. If it is odd, all is well. It did not happen when the emulator reported other hardware to the game (`$FFA1` = 0). By reading, the staff list has the same fault.

Code: end of `CreditsRollLoop` (`05:6845`). A conditional jump (`jp z`) should be unconditional, as it is in US v1.1.

### Select sometimes only ends the pause

**Seen running** in US v1.0, with the level flags set by hand. The same code is in all builds.

Pausing and pressing Select leaves a level that you have already completed. In a level that is not completed, Select should do nothing. But if you have cleared its first bonus stage, Select ends the pause as Start does.

Code: `PauseSelectPressed` (`05:4ac5`). It jumps back into the pause loop with the level's flags in place of the buttons, and the first bonus stage has the same bit as Start.

### Boss music slows down

**Seen running** in the Arich fight in US v1.0. The table is the same in all builds.

The first time you enter a level, its song starts with an intro. After that the game asks for a second version without the intro, by adding `$14` to the song number. For the boss song this gives `$2F`, which is past the end of the tempo table. The game reads a byte of the next table instead, `$E2` in place of `$E8`. The music is about 2.6% slower on each later try, and the intro still plays.

Code: `SongTempos` (`01:4d71`, 43 entries); the wrong byte is at `01:4da0`.

### Deeper pits in Ford Knocks' bonus stages

**Seen running** in US v1.0. The same data is in all builds.

The headers of both bonus stages in Ford Knocks have two bytes too many, so the game reads the wrong pair for the bottom of the stage. It uses `$0207` and `$0204` where `$0160` and `$0100` were probably meant. A fall there takes longer to count.

Data: `StageHeader_FordKnocks_Bonus1` (`10:45a7`) and the header after it. That a fall takes longer follows from the numbers and was not timed.

## Bugs you will hardly notice

All read in the code. Addresses are for US v1.0, and the code is the same in all builds unless noted.

- **A wrong note** in the song of Seabed Shanty, Coral Quarrel and Deep Reef Grief. One note on the second channel is moved so low that its pitch is read from program code (`01:684f`). It is almost silent.
- **Ellie standing still** ignores one kind of hit reaction. The state number is loaded but never stored (`EllieState_Idle`, `02:44e6`).
- **Grabbing a horizontal rope** is meant to stop your sideways speed. The code selects that value but never writes it (`CheckHorizontalRope`, `00:0b94`).
- **Vertical ropes** in six tree and cliff levels were meant to have a narrow grab zone. The test always passes, so the whole square counts (`CheckVerticalRope`, `00:0b41`).
- **Kaos** has no check for more hits than there are phases, so an extra hit would read past the list (`KaosCheckHit`, `05:76b3`). The Japanese release adds the check. In a test, the Kong was placed above Kaos in the pause before the last flight: the fourth hit counted, and the fight had not ended about 80 seconds later. Whether a player can get there without help is not known.
- **K. Rool's last message** checks for exactly 6 watches. The ending sets the counter to `$12`, so the "ready" text can no longer appear after that (`ShowLostWorldScreen`, `03:7694`).
- **Arich** hurts in a different way during the swoop: US v1.1 and the Japanese builds use another contact type than US v1.0 (`05:7bc8`). It looks like a fix, but the reason is not known.

## Harmless slips

Read in the code. None of these changes the game.

- The start-up code reads two values from fixed addresses in the ROM (`$007F`, `$0007`) where it most likely meant the plain numbers (`ColdBootInit`, `00:37e4`).
- `InitThrowableBarrel` (`03:48d8`) sets the same bit twice.
- `DisabledSpawnCheck` (`05:4e74`) compares a value with itself, so the object behind it never appears.
- The completion screen tests the best card game time and then does the same either way (`03:7a16`).
- `LevelLoop` (`00:031b`) uses two comparisons to test for one value. The Japanese release uses one.
- Two rows of the file screen are loaded and thrown away (`03:7a86`, `03:7a97`).
- Player code counts every frame in `$DF9F`, and nothing reads the counter (`00:07d8`).
- Two empty routines are called: `StubInitHook` (`05:4779`) at each stage start and `StubFrameHook` (`05:477a`) every frame. The Japanese release dropped the second.
- Some tests lead to the same place whichever way they go, for example at `00:09db` and `00:110c`.
- The address called on a crash (`RST $38`) points to `$B9B0` in the save memory. That was probably of use only during development.

## Hidden details

### Choosing the demo

**Seen running** in all builds. The title screen counts your presses of Up, Down, Left and Select (Right is only used to confirm a code). The count also picks the demo:

| Presses | Demo level |
|---|---|
| 0 | Jetty Jitters |
| 1 | Rickety Rapids |
| 2 | Whiplash Dash |
| 3 | Deep Reef Grief |
| 4 | Jetty Jitters again, and so on |

The test used presses of Up. Code: `StartTitleDemo` (`05:40fb`) and `DemoLevels` (`05:415d`).

### Restart buttons

**Seen running** in all builds. A, B, Select and Start pressed together restart the game (`SoftResetByButtons`, `00:384c`). Unlike switching off, this does not clear the memory, which is why the gate bug works.

### Leaving a level costs no life

**Seen running** in US v1.0. Leaving a completed level with Select costs no life. The code adds one to make up for the one that leaving takes (`PauseSelectPressed`, `05:4ac5`).

### 103 percent

Read in the code. The most a file can reach is 103%. The levels, bosses, watches and coins give 97%, and 6% more come from Time Attack, half a percent for each of the 12 courses (`DrawCompletion`, `03:79c2`).

### Lightning at the start

Read in the code. Ugly Ducting and Haunted Hollows flash twice when you enter them from the start, but not from a checkpoint (`LevelLoop`, `00:031b`).
