# Glitches (technical)

<!-- categories: Technical, Game -->

This page explains why the known **glitches** of *Donkey Kong Land III* happen. The player's view is in [Glitches](../casual/Glitches.md). The full list, with the many slips that change nothing, is in the document [Bugs, cheat codes and hidden details](../../docs/bugs_and_quirks.md).

<!-- infobox -->
| Glitches | |
|---|---|
| Address format | `bank:address` for US v1.0 |
| "Seen" | Watched in an emulator, often with memory changed |
| "Read" | Found in the code only |

## Overview

| Glitch | Code | Builds | Checked |
|---|---|---|---|
| Lost World gate stays open | `WorldMapLoop_2`, `02:5ce5` | All but the Japanese release | Seen |
| Time Attack saves a slower time | `SaveTimeAttackResult`, `05:5aaa` | US v1.0, English prototype | Seen |
| Cast list skipped | `CreditsRollLoop`, `05:6845` | US v1.0, English prototype | Seen |
| Select ends the pause | `PauseSelectPressed`, `05:4ac5` | All | Seen in US v1.0 |
| Slower boss music | `SongTempos`, `01:4d71` | All | Seen in US v1.0 |
| Deep pits in Ford Knocks | `StageHeader_FordKnocks_Bonus1`, `10:45a7` | All | Seen in US v1.0 |
| Open blocks in snow slopes | `MetatileProps_Snow`, `10:6898` | US v1.0, English prototype | Seen |
| Wrong note in the reef song | `01:684f` | All | Read |
| K. Rool's "ready" text cannot return | `ShowLostWorldScreen`, `03:7694` | US v1.0, US v1.1, both Japanese builds | Read |
| No limit for hits on Kaos | `KaosCheckHit`, `05:76b3` | All but the Japanese release | Seen in US v1.0, with the Kong placed by hand |

## Causes

**Lost World gate.** The flag `$C5BF` says that K. Rool has let the player in. It belongs to no save file. A restart with A, B, Select and Start keeps work memory, so the flag survives and the next file passes the test. The Japanese release clears it in `InitPlaySession`.

**Time Attack.** Minutes and seconds are compared first. For the hundredths US v1.0 loads `wClockFrames` (0 to 59) instead of the converted value (0 to 98). A run ending in .83 has frame count 50, which is below a stored .70.

**Cast list.** The roll begins with a fade. When it ends, the code jumps back with `jp z`, although the flag no longer belongs to the comparison. On an original Game Boy with an even frame counter the jump is not taken and the routine returns. US v1.1 uses `jp`.

**Select during pause.** After Select, the code loads the level flags to test bit 0, "cleared". If it is clear, it jumps back into the pause loop with the flags still in the accumulator. The loop tests bit 3 for Start, and bit 3 of the level flags means "first bonus stage done".

**Boss music.** Entering a stage again adds `$14` to its song number, which selects the copy without intro. The boss song is `$1B`, so this gives `$2F`. The tempo table ends at `$2A`. The byte read there belongs to the pointer table: `$E2` instead of `$E8`. The pointers at `$2F` happen to be those of the normal song, so the intro is played again.

**Ford Knocks.** Both headers are 16 bytes long instead of 14. The two extra bytes stand before the bottom line, so the loader reads `$0207` and `$0204` where `$0160` and `$0100` follow.

**Snow slopes.** Blocks `$33` and `$3E` have shape 0, open, in both halves. US v1.1 gives them a solid shape.

## See also

- [Glitches](../casual/Glitches.md)
- [Version differences](Version_Differences.md)
- [Sound engine](Sound_Engine.md)
