# Credits (technical)

<!-- categories: Technical, Game -->

The **credits** are one scrolling routine that runs twice, once with the cast script and once with the staff script. The names are on the page [Credits](../casual/Credits.md).

<!-- infobox -->
| Credits | |
|---|---|
| Start after the last fight | `HandleGameCompletion`, `05:4001` |
| Routine | `RunCreditsRoll`, `05:6702` |
| Loop | `CreditsRollLoop`, `05:67b3` |
| Cast | `CastRollScript`, `05:6bac` |
| Staff | `StaffRollScript`, `05:68a9` |
| Song | `$1D`, `SONG_ENDING` |

## Script format

A script is a list of records. The macros are in `include/data.inc`.

| Record | Bytes | Meaning |
|---|---|---|
| `credits_line` | column, ASCII text, `$FF`, delay | Print a line, then wait |
| `credits_actor` | `$FE`, delay | Pause and bring on the next character |
| `credits_end` | `$FF` | End of the roll |

A delay of n lasts 8n + 7 steps. The background scrolls up one pixel every other frame, and lines are written just outside the visible part.

## Actors

For the cast, `RunCreditsRoll` spawns object `$54` (`OBJ_CAST_MEMBER`). It changes its sprite each time a `credits_actor` record is read. The number of the current character is in `wCastIndex`. The staff roll runs without it. `LoadMusicData` copies the five [unused songs](Unused_Content.md) here too, but none of them is played.

## Differences between versions

- **US v1.0 and the English prototype:** the end of the first fade is tested with a stale flag at `05:6845`. The roll can be skipped. See [Glitches](Glitches.md).
- **English prototype:** the cast script says `KROOL` instead of `K.ROOL`.
- **Japanese builds:** two separate routines, `RunCastRoll_JP` (`05:41de` in the prototype, `05:429f` in the release) and `RunStaffRoll_JP` (`05:4053` and `05:4103`). The staff text, `StaffCreditsText_JP`, has the added section for the translation.

## See also

- [Credits](../casual/Credits.md)
- [Text format](Text_Format.md)
