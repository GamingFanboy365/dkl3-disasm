# Buzz (technical)

<!-- categories: Technical, Enemies -->

**Buzz** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Buzz](../casual/Buzz.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Buzz | |
|---|---|
| Object type | `OBJ_BUZZ` (`$03`), `OBJ_BUZZ_VERTICAL` (`$04`) |
| Sprite | `SPR_BUZZ` (`$15`) |
| Set up | `BuzzInit`, `03:4270` |
| Every frame | `BuzzUpdate`, `03:4292` |
| Hit type | `5` |

## How it works

There are two object types with the same sprite. `BuzzUpdate` runs the shared horizontal patrol at 10/16 pixel per frame, `BuzzVerticalUpdate` the vertical patrol at the speeds given in the parameters. A vertical Buzz with all zeros stays where it is.

## Hit type

`5`: always hurts. The types are explained in [Collision](Collision.md).

## Parameters

Horizontal: Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts. Vertical: Six bytes: facing, collision, top bound, bottom bound, speed up, speed down. Speeds are in 1/16 pixel per frame.

Horizontal type:

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 84 | 17 |
| `$01, $FF, $00` | patrols from 1 block to the left to the starting block | 8 | 0 |
| `$01, $00, $00` | patrols within the starting block | 5 | 0 |
| `$01, $FE, $02` | patrols from 2 blocks to the left to 2 blocks to the right | 4 | 0 |
| `$00, $FE, $02` | no bounds: turns at walls, walks off edges | 2 | 0 |

Vertical type:

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$00, $FF, $01, $F8, $08` | moves through 2 blocks of height at 8/16 | 142 | 46 |
| `$00, $00, $00, $00, $00` | stays in place | 99 | 12 |
| `$00, $FE, $02, $F8, $08` | moves through 4 blocks of height at 8/16 | 13 | 13 |
| `$00, $FF, $00, $F8, $08` | moves through 1 block of height at 8/16 | 9 | 4 |

## Where it is used

Counted from the level data of US v1.0: 366 in 28 main levels, 92 in 24 bonus stages.

| Level | Horizontal | Vertical |
|---|---|---|
| [Ford Knocks](Ford_Knocks.md) | 0 | 5 |
| [Total Rekoil](Total_Rekoil.md) | 3 | 0 |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 9 | 2 |
| [Minky Mischief](Minky_Mischief.md) | 13 | 19 |
| [Black Ice Blitz](Black_Ice_Blitz.md) | 0 | 8 |
| [Riverbank Riot](Riverbank_Riot.md) | 0 | 11 |
| [Miller Instinct](Miller_Instinct.md) | 25 | 2 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 0 | 8 |
| [Vertigo Verge](Vertigo_Verge.md) | 2 | 8 |
| [Polar Pitfalls](Polar_Pitfalls.md) | 0 | 2 |
| [Surface Tension](Surface_Tension.md) | 0 | 11 |
| [Redwood Rampage](Redwood_Rampage.md) | 9 | 10 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 0 | 9 |
| [Footloose Falls](Footloose_Falls.md) | 0 | 12 |
| [Karbine Kaos](Karbine_Kaos.md) | 1 | 1 |
| [Simian Shimmy](Simian_Shimmy.md) | 1 | 4 |
| [Rockface Chase](Rockface_Chase.md) | 4 | 3 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 0 | 29 |
| [Clifftop Critters](Clifftop_Critters.md) | 9 | 11 |
| [Rickety Rapids](Rickety_Rapids.md) | 0 | 23 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 0 | 4 |
| [Ugly Ducting](Ugly_Ducting.md) | 1 | 18 |
| [Stalagmite Frights](Stalagmite_Frights.md) | 14 | 14 |
| [Whiplash Dash](Whiplash_Dash.md) | 0 | 17 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 0 | 4 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 7 | 9 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 1 | 5 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 4 | 14 |

| Bonus stage | Horizontal | Vertical |
|---|---|---|
| [Total Rekoil](Total_Rekoil.md), bonus stage 1 | 0 | 1 |
| [Liftshaft Lottery](Liftshaft_Lottery.md), bonus stage 1 | 0 | 5 |
| [Liftshaft Lottery](Liftshaft_Lottery.md), bonus stage 2 | 1 | 0 |
| [Minky Mischief](Minky_Mischief.md), bonus stage 2 | 3 | 3 |
| [Jetty Jitters](Jetty_Jitters.md), bonus stage 1 | 2 | 0 |
| [Black Ice Blitz](Black_Ice_Blitz.md), bonus stage 2 | 0 | 1 |
| [Riverbank Riot](Riverbank_Riot.md), bonus stage 1 | 0 | 6 |
| [Miller Instinct](Miller_Instinct.md), bonus stage 1 | 0 | 1 |
| [Vertigo Verge](Vertigo_Verge.md), bonus stage 2 | 4 | 0 |
| [Surface Tension](Surface_Tension.md), bonus stage 2 | 0 | 3 |
| [Tundra Blunda](Tundra_Blunda.md), bonus stage 1 | 0 | 3 |
| [Redwood Rampage](Redwood_Rampage.md), bonus stage 2 | 3 | 5 |
| [Jungle Jeopardy](Jungle_Jeopardy.md), bonus stage 1 | 0 | 3 |
| [Karbine Kaos](Karbine_Kaos.md), bonus stage 1 | 0 | 3 |
| [Simian Shimmy](Simian_Shimmy.md), bonus stage 2 | 4 | 0 |
| [Rockface Chase](Rockface_Chase.md), bonus stage 1 | 0 | 3 |
| [Tropical Tightropes](Tropical_Tightropes.md), bonus stage 1 | 0 | 3 |
| [Tropical Tightropes](Tropical_Tightropes.md), bonus stage 2 | 0 | 10 |
| [Rickety Rapids](Rickety_Rapids.md), bonus stage 1 | 0 | 1 |
| [Ugly Ducting](Ugly_Ducting.md), bonus stage 2 | 0 | 5 |
| [Stalagmite Frights](Stalagmite_Frights.md), bonus stage 2 | 0 | 5 |
| [Whiplash Dash](Whiplash_Dash.md), bonus stage 2 | 0 | 2 |
| [Haunted Hollows](Haunted_Hollows.md), bonus stage 2 | 0 | 9 |
| [Rainforest Rumble](Rainforest_Rumble.md), bonus stage 1 | 0 | 3 |

## Differences between the builds

Placement, English prototype to v1.0: a Buzz in Redwood Rampage was moved down one block, the one at (47,12) in Ugly Ducting was removed, and one each in the first bonus stage of Rockface Chase and the second of Ugly Ducting was moved.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BuzzInit` | `03:4270` | `03:4270` | `03:4270` | `03:4270` | `03:4270` |
| `BuzzVerticalInit` | `03:4285` | `03:4285` | `03:4285` | `03:4285` | `03:4285` |
| `BuzzUpdate` | `03:4292` | `03:4292` | `03:4292` | `03:4292` | `03:4292` |
| `BuzzVerticalUpdate` | `03:42a0` | `03:42a0` | `03:42a0` | `03:42a0` | `03:42a0` |
| `BuzzAnim` | `03:42ae` | `03:42ae` | `03:42ae` | `03:42ae` | `03:42ae` |
| `BuzzTurnAnim` | `03:42c0` | `03:42c0` | `03:42c0` | `03:42c0` | `03:42c0` |
| `BuzzDefeatAnim` | `03:42cd` | `03:42cd` | `03:42cd` | `03:42cd` | `03:42cd` |

## See also

- [Buzz](../casual/Buzz.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
