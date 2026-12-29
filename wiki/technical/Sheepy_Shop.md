# Sheepy Shop (technical)

<!-- categories: Technical, Places and modes -->

The **Sheepy Shop** is a menu screen driven by a small script language. For prices and hints, see [Sheepy Shop](../casual/Sheepy_Shop.md).

<!-- infobox -->
| Sheepy Shop | |
|---|---|
| Main routine | `SheepyShopMain`, `02:6e2c` |
| Script commands | `ShopScriptOps`, `02:6fca` |
| Bonus Coins needed | `BonusCoinRequirements`, `02:6fa9` |
| Map node | `$FE` in the node tables |
| Save flags | `sShopFlags`, `$A316` + world |
| Song | `$05`, `SONG_BEAR_SHOP` |

## Entering

A world map node of `$FE` stands for Bear and `$FD` for Wrinkly. The map loop clears bit 7 and swaps the two values before it stores them in `hFFA6`, so Bear's shop runs as `$FD` and the refuge as `$FE`.

`SheepyShopMain` picks one of three scripts:

1. `ShopScript_PlayAgain`, if bit 0 of the shop's flags is set: the free game has been played.
2. `ShopScript_OfferCards`, if `hFFB4` is at least the world's entry in `BonusCoinRequirements`.
3. `ShopScript_NotEnoughBonusCoins` otherwise.

The six requirements are stored in BCD: `$08 $21 $32 $45 $60 $77`. The highest needs all 72 stage coins and the five coins of the bosses. `BossDefeated` (`05:79ee`) spawns a Bonus Coin the first time a boss falls and a Bear Coin afterwards.

## Script commands

A script is a list of command bytes with their data. The pointer is `wShopScriptPtr`.

| Command | Meaning |
|--:|---|
| 0 | Show one of several texts, chosen at random |
| 1 | Show a text |
| 2 | Show a menu text; a byte `$80`-`$84` selects the kind of choice |
| 3 | Show the hint of this world |
| 4 | End of the script |
| 5 | Teleport to the overworld map |
| 6 | Skip the next command |
| 7 | Hand out the prizes of the card game |
| 8 | Text with the seconds of the last game |
| 9 | Check for a new best time |
| `$0A` | Skip if the teleport is not available |
| `$0B` | Text with the number of Bonus Coins needed |

A text stays for 180 counts of `wTextTimer`, which falls every other frame, or about six seconds. A goes on, Left leaves. `hShopNoSkip` blocks Left right after a card game.

## Prices

`hFFB3` (Bear Coins) is BCD. A card game and the teleport cost 5, a hint costs 2. The free first game skips the subtraction, but both paths check the Bonus Coins. If there are too few coins, the script jumps to a refusal.

The teleport is offered when bit 0 of `$A340`, the level flags of Barbos's Bastion, is set.

## Save flags

| Bit of `sShopFlags` | Meaning |
|--:|---|
| 0 | A card game has been played here |
| 1 | DK Coin won |
| 6 | Watch won |

Bits 1 and 6 match the bits of the level flags for "DK Coin" and "all bonus stages", so the world map can draw the same two icons for shops and levels.

## Differences between versions

- The requirements are the same in all five builds. The Japanese builds have a second table with the digits split up for printing.
- The Japanese builds have one refusal text instead of two.
- Four hints differ between the Japanese prototype and the Japanese release. The [document](../../docs/version_differences.md) lists them.

## See also

- [Sheepy Shop](../casual/Sheepy_Shop.md)
- [Card matching game](Card_Matching_Game.md)
- [Save data](Save_Data.md)
