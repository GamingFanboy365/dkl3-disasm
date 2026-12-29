# Bear (technical)

<!-- categories: Technical, Characters -->

**Bear** is an object with no logic of its own. The object only plays an animation; the shop itself is a script run by `SheepyShopMain` in bank `$02`. For a description, see [Bear](../casual/Bear.md).

<!-- infobox -->
| Bear | |
|---|---|
| Object type | `$47`, `OBJTYPE_BEAR` |
| Start routine | `BearInit`, `03:6813` |
| Animation | `BearAnim`, `03:6829` |
| Sprite | `$45`, 5 frames |
| Shop | `SheepyShopMain`, `02:6e2c` |
| Shop flags | `sShopFlags`, `$A316`, one byte per world |

## Animation

`BearAnim` moves the arm through frames 0-4 and back, eight times with 6 ticks per frame and three times with 3 ticks, and repeats.

## Shop script

`SheepyShopMain` picks one of three scripts:

| Condition | Script | Offer |
|---|---|---|
| Bit 0 of the shop flags set (card game already played) | `ShopScript_PlayAgain` | another game for 5 Bear Coins |
| Fewer Bonus Coins than needed | `ShopScript_NotEnoughBonusCoins` | tells how many coins Bear wants to see |
| Enough Bonus Coins | `ShopScript_OfferCards` | the free first game |

`BonusCoinRequirements` (`02:6fa9`) holds the needed number for each world in BCD: `$08`, `$21`, `$32`, `$45`, `$60`, `$77`. The last value is all 72 coins from bonus stages plus one from each of the five earlier bosses.

`ShopOp_SkipIfNoTeleport` (`02:7020`) skips the teleport offer as long as `sA340`, the level flags of Barbos's Bastion, shows the boss as not beaten. `ShopOp_Teleport` makes the same test again and has a text for the case, "Sorry Kongs. It's stopped working. Try again later." The skip comes first, so this text cannot be reached by reading the code.

| Bit in `sShopFlags` | Meaning |
|---|---|
| 0 | card game played |
| 1 | [DK Coin](DK_Coin.md) won here |
| 6 | [watch](Watch.md) won here |

## Differences between builds

In the Japanese versions Bear stands still for a moment before the animation starts, and one refusal text replaces the two English ones.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `BearInit` | `03:6813` | `03:6813` | `03:6813` | `03:6813` | `03:6813` |
| `BearAnim` | `03:6829` | `03:6829` | `03:6829` | `03:6829` | `03:6829` |
| `SheepyShopMain` | `02:6e2c` | `02:6e2c` | `02:6e17` | `02:6a93` | `02:6ae2` |
| `BonusCoinRequirements` | `02:6fa9` | `02:6fa9` | `02:6f94` | `02:6c2a` | `02:6c96` |

## See also

- [Bear](../casual/Bear.md)
- [Sheepy Shop](Sheepy_Shop.md)
- [Card-Matching Game](Card_Matching_Game.md)
