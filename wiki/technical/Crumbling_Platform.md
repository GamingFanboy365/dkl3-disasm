# Crumbling Platform (technical)

<!-- categories: Technical, Objects -->

The **crumbling platform** is object type `$36`. For a description, see [Crumbling Platform](../casual/Crumbling_Platform.md).

<!-- infobox -->
| Crumbling platform | |
|---|---|
| Object type | `$36`, `OBJTYPE_CRUMBLING_PLATFORM` |
| Start routine | `CrumblingPlatformInit`, `03:61ff` |
| Update routine | `CrumblingPlatformUpdate`, `03:6211` |
| Animation | `CrumblingPlatformBreakAnim`, `03:6239` |
| Sprite | `$1A`, 6 frames |
| Hit type | 8, platform |

The update routine only waits for the contact bit and starts the animation, which does the rest:

| Time | What happens |
|---|---|
| 24 frames | frames 1 and 2, the platform stays in place |
| 36 frames | frames 3 to 5, falling at `$14` (1.25 pixels per frame) |
| 12 frames | empty sprite, moved away at `$3C` |
| then | the object ends |

`CrumblingPlatformUpdate` also compares its sprite with `$6F`; both results lead to the same place. The object has no parameters.

## Positions

| Level | Stage | Position |
|---|---|---|
| [Jungle Jeopardy](Jungle_Jeopardy.md) | bonus stage 2 | (8,5), (11,5), (18,5), (21,5), (28,5) |
| [Footloose Falls](Footloose_Falls.md) | level | (19,5), (23,5), (29,9), (31,10), (33,11), (33,13), (20,15), (8,17), (6,18), (4,19), (45,26), (43,28), (8,36), (6,38), (8,40), (6,42), (8,43), (31,44), (38,45), (40,45), (41,47), (9,52), (12,52), (15,52), (18,52), (21,52), (32,65), (30,66), (5,80), (8,80) |
| [Footloose Falls](Footloose_Falls.md) | bonus stage 1 | (8,3), (8,10), (10,11) |
| [Footloose Falls](Footloose_Falls.md) | bonus stage 2 | (6,10), (5,12) |
| [Rickety Rapids](Rickety_Rapids.md) | bonus stage 1 | (7,14), (9,15), (9,17), (7,18) |

## Differences between builds

The first bonus stage of Footloose Falls has four of these platforms in the English prototype and three from v1.0 on.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `CrumblingPlatformInit` | `03:61ff` | `03:61ff` | `03:61ff` | `03:61ff` | `03:61ff` |
| `CrumblingPlatformUpdate` | `03:6211` | `03:6211` | `03:6211` | `03:6211` | `03:6211` |

## See also

- [Crumbling Platform](../casual/Crumbling_Platform.md)
