# Koin (technical)

<!-- categories: Technical, Enemies -->

**Koin** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Koin](../casual/Koin.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Koin | |
|---|---|
| Object type | `OBJ_KOIN` (`$33`) |
| Sprite | `SPR_KOIN` (`$17`) |
| Set up | `KoinInit`, `03:5e97` |
| Every frame | `KoinUpdate`, `03:5ea7` |
| Hit type | `6` or `8` |

## How it works

`KoinUpdate` never moves the object. In every frame it takes the distance to the player and looks up a frame in `KoinFacingTable` (`03:7400`): frame 0 is the shield held to the side, frame 9 straight up. From frame 6 on the hit type is `8`, so the shield is a platform; below that it is `6`, which pushes back without damage.

It then checks the other objects for a Steel Keg (type byte `$1B`):

- The keg must be moving in the direction in which Koin faces. A keg that comes toward the shield is stopped and falls out of the level.
- If the shield frame is 8 or 9, the direction does not matter.

On a hit, `KoinDefeatAnim` plays and `OBJ_COIN_2` is made with parameter 2, a DK Coin.

Confirmed in the emulator: wooden barrel, jump and roll have no effect; a keg thrown at the shield falls out of the level; a keg moving in the direction in which Koin faces beats it, and the coin appears.

## Hit type

`6` (pushes, no damage) or `8` (platform), by shield frame. The types are explained in [Collision](Collision.md).

## Parameters

None are used.

## Where it is used

Counted from the level data of US v1.0: 33 in 33 main levels, none in bonus stages.

| Level | Number |
|---|---|
| [Red Wharf](Red_Wharf.md) | 1 |
| [Ford Knocks](Ford_Knocks.md) | 1 |
| [Total Rekoil](Total_Rekoil.md) | 1 |
| [Koco Channel](Koco_Channel.md) | 1 |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | 1 |
| [Minky Mischief](Minky_Mischief.md) | 1 |
| [Jetty Jitters](Jetty_Jitters.md) | 1 |
| [Black Ice Blitz](Black_Ice_Blitz.md) | 1 |
| [Riverbank Riot](Riverbank_Riot.md) | 1 |
| [Miller Instinct](Miller_Instinct.md) | 1 |
| [Rocketeer Rally](Rocketeer_Rally.md) | 1 |
| [Vertigo Verge](Vertigo_Verge.md) | 1 |
| [Polar Pitfalls](Polar_Pitfalls.md) | 1 |
| [Surface Tension](Surface_Tension.md) | 1 |
| [Tundra Blunda](Tundra_Blunda.md) | 1 |
| [Redwood Rampage](Redwood_Rampage.md) | 1 |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | 1 |
| [Footloose Falls](Footloose_Falls.md) | 1 |
| [Karbine Kaos](Karbine_Kaos.md) | 1 |
| [Simian Shimmy](Simian_Shimmy.md) | 1 |
| [Rockface Chase](Rockface_Chase.md) | 1 |
| [Tropical Tightropes](Tropical_Tightropes.md) | 1 |
| [Clifftop Critters](Clifftop_Critters.md) | 1 |
| [Rickety Rapids](Rickety_Rapids.md) | 1 |
| [Bazuka Bombard](Bazuka_Bombard.md) | 1 |
| [Ugly Ducting](Ugly_Ducting.md) | 1 |
| [Stalagmite Frights](Stalagmite_Frights.md) | 1 |
| [Whiplash Dash](Whiplash_Dash.md) | 1 |
| [Kuchuka Karnage](Kuchuka_Karnage.md) | 1 |
| [Haunted Hollows](Haunted_Hollows.md) | 1 |
| [Rainforest Rumble](Rainforest_Rumble.md) | 1 |
| [Barrel Boulevard](Barrel_Boulevard.md) | 1 |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | 1 |

## Differences between the builds

Placement, English prototype to v1.0: the Koin in Haunted Hollows was moved one block to the left together with its Steel Keg, and the one in Kuchuka Karnage was moved. The sprite tiles contain two unused drawings of Koin falling away from the shield, `Tiles_UnusedKoinTumble`.

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KoinInit` | `03:5e97` | `03:5e97` | `03:5e97` | `03:5e97` | `03:5e97` |
| `KoinUpdate` | `03:5ea7` | `03:5ea7` | `03:5ea7` | `03:5ea7` | `03:5ea7` |
| `KoinAnim` | `03:5f7c` | `03:5f7c` | `03:5f7c` | `03:5f7c` | `03:5f7c` |
| `KoinDefeatAnim` | `03:5f83` | `03:5f83` | `03:5f83` | `03:5f83` | `03:5f83` |

## See also

- [Koin](../casual/Koin.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
