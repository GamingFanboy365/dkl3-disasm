# Cheat codes (technical)

<!-- categories: Technical, Places and modes, Game -->

The three **cheat codes** are byte strings that are compared with the last D-pad presses on the title screen. For the codes themselves, see [Cheat codes](../casual/Cheat_Codes.md).

<!-- infobox -->
| Cheat codes | |
|---|---|
| Recording | `TitleLogInput`, `05:4169` |
| Comparison | `CheckAllCheatCodes`, `05:4184` |
| Codes | `05:41b8`, `05:41be`, `05:41c4` |
| Input ring | `$D100` |
| Active cheats | `$FFF9` |

## Recording and comparing

The title loop hands every new press to `TitleLogInput`. Up, Down, Left and Select are written to a ring buffer at `$D100` and counted. Right is not written: it starts the comparison.

Each code is stored as a length, that many buttons, and the flags to set. A button is the high nibble of the joypad byte: 1 Right, 2 Left, 4 Up, 8 Down.

| Address | Buttons before Right | Flags |
|---|---|--:|
| `05:41b8` | Up, Up, Down, Left | `$01` |
| `05:41be` | Down, Down, Up, Left | `$02` |
| `05:41c4` | Up, Down, Left, Left, Down, Up | `$04` |

The flags are added to `$FFF9`. With bit 0 set, START opens `CardMatchGame` instead of the file select screen. `InitPlaySession` (`05:63d0`) reads the other two when a file is opened: bit 1 gives 50 lives instead of 5, bit 2 marks every level as cleared.

Eight bytes after the last code (`CheatCodeRemnant_Unused`, `05:41cc`) look like a fourth code. Nothing compares them.

## Demo choice

The press counter also selects the demo. `StartTitleDemo` (`05:40fb`) takes its lowest two bits as an index into `DemoLevels` (`05:415d`): Jetty Jitters, Rickety Rapids, Whiplash Dash, Deep Reef Grief. The counter goes up by one after each demo, so without any presses they are shown in this order. A demo starts after 26 x 64 frames.

## Restart

`SoftResetByButtons` (`00:384c`) jumps to `SoftReset` when A, B, Select and Start are held together. Work memory is not cleared.

## Differences between versions

The codes are the same in all builds. In the Japanese prototype they start at `05:49c3`, and in the Japanese release at `23:6e86`.

## See also

- [Cheat codes](../casual/Cheat_Codes.md)
- [Bugs, cheat codes and hidden details](../../docs/bugs_and_quirks.md)
