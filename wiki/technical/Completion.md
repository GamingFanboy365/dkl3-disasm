# Completion (technical)

<!-- categories: Technical, Places and modes, Game -->

The **completion** percentage is computed each time a save file is drawn. It is never stored. For the list of goals, see [Completion](../casual/Completion.md).

<!-- infobox -->
| Completion | |
|---|---|
| Routine | `DrawCompletion`, `03:79c2` |
| Level flags | `sLevelFlags`, file offset `+$1C` |
| Shop flags | `sShopFlags`, file offset `+$16` |
| Map flags | `sMapFlags`, file offset `+$0D` |

## Level flags

One byte per level, in the order of the level numbers:

| Bit | Meaning |
|--:|---|
| 0 | Cleared |
| 1 | DK Coin found |
| 2 | Bonus Coin dropped by a boss taken |
| 3, 4, 5 | First, second, third bonus stage cleared |
| 6 | All bonus stages cleared; set at once if the level has none |
| 7 | Kong who cleared it: set for Dixie |

No level has a third bonus stage.

## Sum

| Condition | Percent |
|---|--:|
| Levels `$00`-`$23`: bit 0 | 1 |
| Levels `$00`-`$23`: bit 1 | 0.5 |
| Levels `$00`-`$23`: each of bits 3-5 | 0.25 |
| Levels `$24`-`$28` (bosses): bit 0 | 2 |
| Level `$29` (K. Rool's Last Stand): bit 0 | 4 |
| Shop flags: bit 6, the watch | 1 |
| Shop flags: bit 1, the DK Coin | 0.5 |
| Watch counter `hFFB6` is `$12` | 2 |

K. Rool's farewell sets the watch counter to `$12`. The sum of all this is 97 (`$61`). Only then half the number of beaten [Time Attack](Time_Attack.md) courses is added, up to 103.

## Gates

| Gate | Test |
|---|---|
| Lost World | `hFFB5` is at least `$35` |
| K. Rool's Last Stand | `hFFB5` is `$42` and `hFFB6` is `$06` |

Both are in `WorldMapLoop_2` (`02:5c19`, tests from `02:5ce5`) and `ShowLostWorldScreen` (`03:7694`). All counters are BCD.

## Differences between versions

- The English prototype always adds the Time Attack part.
- The English prototype asks for the watches only at the last gate.

## See also

- [Completion](../casual/Completion.md)
- [Save data](Save_Data.md)
