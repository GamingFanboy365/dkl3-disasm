# Save data (technical)

<!-- categories: Technical, Formats -->

The cartridge keeps three **save files** in 8 KiB of battery-backed RAM. Each file is stored three times.

<!-- infobox -->
| Save data | |
|---|---|
| Files | `$A000`, `$A050`, `$A0A0` |
| Copies | The same addresses + `$100` and + `$200` |
| Size of a file | `$50` bytes |
| Write | `WriteSaveFile`, `02:7d92` |
| Check at power-on | `VerifySaveFiles`, `03:759e` |
| Erase | `EraseSaveFile`, `02:7e0a` |

## Map of the save RAM

| Address | Contents |
|---|---|
| `$A000`-`$A0EF` | Files 1 to 3 |
| `$A100`-`$A1EF` | First copy |
| `$A200`-`$A2EF` | Second copy |
| `$A300`-`$A34F` | File in use |
| `$A350`-`$A3E8` | [Time Attack](Time_Attack.md) blocks, 3 x `$33` bytes |
| `$A400`- | List of objects of the loaded level, not saved data |

The RAM is opened by writing `$0A` to `$0000` and closed by writing 0.

## A file

| Offset | Size | Contents |
|--:|--:|---|
| `$00` | 2 | Checksum: sum of the other 78 bytes, high byte first |
| `$02` | 1 | Leading Kong: 0 Kiddy, 1 Dixie |
| `$03` | 1 | 1 if the partner is present |
| `$04` | 1 | World |
| `$05` | 1 | Point on the world map |
| `$06` | 3 | Playing time: hours, minutes, seconds, BCD |
| `$09` | 1 | [Bear Coins](Bear_Coin.md), BCD |
| `$0A` | 1 | [Bonus Coins](Bonus_Coin.md), BCD |
| `$0B` | 1 | [DK Coins](DK_Coin.md), BCD |
| `$0C` | 1 | [Watches](Watch.md), BCD; `$12` after the last fight |
| `$0D` | 7 | One byte per map: bit 0 boss beaten, 1 all DK Coins, 6 everything done |
| `$14` | 1 | Not used by the code that was read |
| `$15` | 1 | Best time of the [card game](Card_Matching_Game.md), BCD seconds, `$31` at first |
| `$16` | 6 | One byte per [shop](Sheepy_Shop.md): bit 0 game played, 1 DK Coin won, 6 watch won |
| `$1C` | 42 | One byte per level, see [Completion](Completion.md) |
| `$46` | 10 | Not used by the code that was read |

Bytes `$02` to `$0C` are a copy of `$FFAC`-`$FFB6`. Lives and bananas are not saved; `InitPlaySession` (`05:63d0`) starts every file with 5 lives.

## Checks

At power-on `VerifySaveFiles` tests each file with `CheckSaveChecksum` (`03:75fc`). If the sum is wrong, the two copies are tried in turn and a good one is copied back. If all three are bad, the file is set to zeros. At the end both copies are written again from the file.

The Time Attack blocks have their own check byte and no copies.

## Erasing

`EraseSaveFile` fills the file with zeros. It also changes the check byte of the Time Attack block on purpose, so that the default times return.

## Differences between versions

- **English prototype:** erasing leaves the Time Attack block valid, and its check byte uses the constant `$4F` instead of `$57`. A Time Attack record from one of the two is therefore not valid in the other.
- **Japanese release:** the variables in high RAM are one byte lower (`$FFAB`-`$FFB5`). The file is the same.

## See also

- [Wrinkly Refuge](Wrinkly_Refuge.md)
- [RAM map](RAM_Map.md)
