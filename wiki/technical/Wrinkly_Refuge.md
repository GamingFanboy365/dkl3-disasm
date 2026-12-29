# Wrinkly Refuge (technical)

<!-- categories: Technical, Places and modes -->

The **Wrinkly Refuge** is the save screen. For the player's view, see [Wrinkly Refuge](../casual/Wrinkly_Refuge.md).

<!-- infobox -->
| Wrinkly Refuge | |
|---|---|
| Main routine | `WrinklyRefugeMain`, `02:6ce3` |
| Menu | `SaveGameScreen`, `02:7c59` |
| Writes the file | `WriteSaveFile`, `02:7d92` |
| Save without the screen | `SaveGameAfterKRool`, `02:7c41` |
| Map node | `$FD` in the node tables |
| Song | `$1C`, `SONG_WRINKLY` |

## How it works

`WrinklyRefugeMain` shows the room and one of two greetings. The menu offers SAVE and LEAVE. SAVE calls `WriteSaveFile` and then shows a last text.

`WriteSaveFile` copies 11 bytes from high memory (`$FFAC`-`$FFB6`) and the work copy of the flags at `$A300` into the slot given by `hSaveFileOffset`. It computes the checksum and stores the whole block two more times. Lives (`hFFAA`) and bananas (`hFFAB`) lie just below the copied range, so they are not saved. The layout is on the page [Save data](Save_Data.md).

The same routine runs once without the menu after K. Rool's Last Stand.

## Differences between versions

The Japanese builds have one greeting; the line about tea is gone. The Japanese text is printed letter by letter. Everything else works the same in all five builds.

## See also

- [Wrinkly Refuge](../casual/Wrinkly_Refuge.md)
- [Save data](Save_Data.md)
