# Watch (technical)

<!-- categories: Technical, Items -->

The **watch** is a reward of the card game. It is never placed in a level. For a description, see [Watch](../casual/Watch.md).

<!-- infobox -->
| Watch | |
|---|---|
| Counter | `hFFB6`, BCD |
| Flag | bit 6 of `sShopFlags`, one byte per world, `$A316` |
| Sprite | `$46`, 8 frames |
| Reward object | type `$49`, `RewardItemInit`, `03:6aed` |

When all ten pairs are matched and bit 6 of the shop byte is clear, the value `$8A` is added to the list of rewards. The reward object then shows sprite `$46`.

`WorldMapLoop_2` (`02:5c19`) tests for six watches before K. Rool's Last Stand. After the ending the counter is set to `$12`, so a later test for exactly six fails. K. Rool's text for a player who is ready can then no longer appear.

## The small watch coin

The coin object has a fourth form, parameter 3, with sprite `$39`: a small spinning coin with clock hands. No level contains it. Placed by hand in Jungle Jeopardy it could be collected and added one to the watch counter, so watches were probably once found in levels. See [Unused Content](Unused_Content.md).

## Differences between builds

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `RewardItemInit` | `03:6aed` | `03:6aed` | `03:6aed` | `03:6aef` | `03:6aef` |
| `RewardItemUpdate` | `03:6b1f` | `03:6b1f` | `03:6b1f` | `03:6b21` | `03:6b21` |
| `CoinInit` | `03:4ac2` | `03:4ac2` | `03:4ac7` | `03:4ac2` | `03:4ac2` |

## See also

- [Watch](../casual/Watch.md)
