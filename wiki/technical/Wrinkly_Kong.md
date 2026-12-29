# Wrinkly Kong (technical)

<!-- categories: Technical, Characters -->

**Wrinkly Kong** is an object that only plays an animation. The texts and the saving are run by a shop script in bank `$02`, the same script system that [Bear](Bear.md) uses. For a description, see [Wrinkly Kong](../casual/Wrinkly_Kong.md).

<!-- infobox -->
| Wrinkly Kong | |
|---|---|
| Object type | `$41`, `OBJTYPE_WRINKLY` |
| Start routine | `WrinklyInit`, `03:679e` |
| Update routine | `WrinklyUpdate`, `03:67b4` (does nothing) |
| Sprite | `$2F`, 4 frames |

The animation shows frames 0-3 with 6 ticks each and then with 3 ticks each. `WrinklyUpdate` is shared with Bear and the unused standing Dixie.

The texts are `TextWrinklyGreeting1`, `TextWrinklyGreeting2` and `TextWrinklySaved`. The menu text is `TextMenuSaveLeave`. For the layout of a save file, see [Save Data](Save_Data.md).

## Differences between builds

Both Japanese versions have one greeting (`TextWrinklyGreeting1`, `1f:62b4` in the Color release) and no text about tea.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `WrinklyInit` | `03:679e` | `03:679e` | `03:679e` | `03:679e` | `03:679e` |
| `WrinklyUpdate` | `03:67b4` | `03:67b4` | `03:67b4` | `03:67b4` | `03:67b4` |

## See also

- [Wrinkly Kong](../casual/Wrinkly_Kong.md)
- [Wrinkly Refuge](Wrinkly_Refuge.md)
