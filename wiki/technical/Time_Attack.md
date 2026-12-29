# Time Attack (technical)

<!-- categories: Technical, Places and modes -->

**Time Attack** plays 12 levels with a normal level loop and one flag set. For the course list, see [Time Attack](../casual/Time_Attack.md).

<!-- infobox -->
| Time Attack | |
|---|---|
| Menu | `TimeAttackMenu`, `05:5702` |
| Level list | `TimeAttackLevels`, `05:5874` |
| Start of a run | `BeginTimeAttack`, `05:59b9` |
| Clock | `UpdateGameTimer`, `05:56b7` |
| Times to beat | `TimeAttackDefaultTimes`, `05:5a46` |
| Result | `SaveTimeAttackResult`, `05:5aaa` |
| Trophy screen | `TimeAttackCompleteScreen`, `05:5ba5` |
| Flag | `hTimeAttack`, `$FFFB` |

## A run

`BeginTimeAttack` sets `hTimeAttack`, gives the player a partner and puts the playing time aside, because the same clock (`hFFB0` to `hFFB2`) counts the run. Dixie leads. The clock counts 60 frames per second and stops at 9:59. It does not run while `wLevelEndTimer` is set.

A result is stored only if `wStageCleared` is set and the time is better than the stored one. Losing a life ends the run.

## Saved block

Each save file has a block of 51 bytes at `$A350`, `$A383` and `$A3B6`.

| Offset | Size | Contents |
|--:|--:|---|
| `$00` | 36 | 12 times: minutes, seconds, hundredths in BCD |
| `$24` | 12 | Beaten flags |
| `$30` | 1 | Number of beaten courses |
| `$31` | 1 | Bit 0: the mode is unlocked |
| `$32` | 1 | Checksum: `$57` minus the sum of the first 50 bytes |

`UnlockTimeAttack` (`05:5a87`) sets the byte at `$31` after K. Rool's Last Stand. If the checksum is wrong, the block is filled again with the default times.

## Differences between versions

| Build | Difference |
|---|---|
| English prototype | Tube course 0:45 instead of 0:46; checksum constant `$4F`; all three blocks are checked at power-on |
| US v1.0 | `SaveTimeAttackResult` compares hundredths with the raw frame count, so a slower time can win a tie |
| US v1.1 | Fixed at `05:5b1b` |
| Japanese builds | Fixed as well; the menu has no line for the last time |

## See also

- [Time Attack](../casual/Time_Attack.md)
- [Save data](Save_Data.md)
- [Glitches](Glitches.md)
