# Card matching game (technical)

<!-- categories: Technical, Places and modes -->

The **card matching game** runs on its own loop in bank `05`. For rules and prizes, see [Card matching game](../casual/Card_Matching_Game.md).

<!-- infobox -->
| Card matching game | |
|---|---|
| Entry | `CardMatchGame`, `05:5d16` |
| Loop | `05:5da8` |
| Speed table | `05:5e70` |
| Input | `05:5e77` |
| Shuffle | `05:5f7e` |
| Graphics | `MatchingGameTiles`, `14:4500` |
| Song | `$1D`, `SONG_ENDING` |

## Cards

There are 20 cards with the values 0 to 9, each twice. They are shuffled with the game's random generator. The cursor wraps around at the edges of the 5 x 4 field. If two open cards differ, they stay visible for about `$3B` frames.

| Value | Prize |
|--:|---|
| 0 | Banana bunch |
| 1 | Extra life |
| 2 | Bear Coin |
| 3 | DK Coin, if bit 1 of the shop's flags is clear |
| 4-9 | None |

Prizes are handed out by the [shop script](Sheepy_Shop.md) for every pair found, also after a lost game. All ten pairs also give the watch, if bit 6 is clear.

## Time

The bar has 18 steps. The table holds the frames per step:

| World | Frames per step | Whole bar at 60 frames per second |
|--:|--:|--:|
| 1 | 250 | 75.0 s |
| 2 | 240 | 72.0 s |
| 3 | 220 | 66.0 s |
| 4 | 200 | 60.0 s |
| 5 | 175 | 52.5 s |
| 6 | 175 | 52.5 s |

The played seconds are counted in BCD. The best time of a file is byte `+$15`, `$31` in a new file. An empty bar plays song `$09`, a full set of pairs song `$08`.

## Start from the title screen

The first [cheat code](Cheat_Codes.md) opens the same routine with the speed of world 1. No prizes are given and nothing is saved.

## See also

- [Card matching game](../casual/Card_Matching_Game.md)
- [Sheepy Shop](Sheepy_Shop.md)
