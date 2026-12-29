# Bounty Bass (technical)

<!-- categories: Technical, Enemies -->

**Bounty Bass** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Bounty Bass](../casual/Bounty_Bass.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Bounty Bass | |
|---|---|
| Object type | `OBJ_BOUNTY_BASS` (`$21`) |
| Sprite | `SPR_BOUNTY_BASS` (`$0A`) |
| Set up | `BountyBassInit`, `03:56d6` |
| Every frame | `BountyBassUpdate`, `03:56eb` |
| Hit type | `2` |

## How it works

`BountyBassUpdate` runs the shared horizontal patrol at 10/16 pixel per frame. It does not look at the position of the player.

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. A swimming Kong has no attack, so every contact hurts. The types are explained in [Collision](Collision.md).

## Parameters

Four bytes: facing, mode, left bound, right bound. Bounds are blocks of 32 pixels relative to the block where the enemy starts.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$01, $FF, $01` | patrols from 1 block to the left to 1 block to the right | 43 | 5 |
| `$01, $FE, $02` | patrols from 2 blocks to the left to 2 blocks to the right | 1 | 0 |

## Where it is used

Counted from the level data of US v1.0: 44 in 7 main levels, 5 in 2 bonus stages.

| Level | Number |
|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | 7 |
| [Coral Quarrel](Coral_Quarrel.md) | 9 |
| [Riverbank Riot](Riverbank_Riot.md) | 3 |
| [Surface Tension](Surface_Tension.md) | 12 |
| [Deep Reef Grief](Deep_Reef_Grief.md) | 9 |
| [Ugly Ducting](Ugly_Ducting.md) | 1 |
| [Haunted Hollows](Haunted_Hollows.md) | 3 |

| Bonus stage | Number |
|---|---|
| [Seabed Shanty](Seabed_Shanty.md), bonus stage 1 | 2 |
| [Deep Reef Grief](Deep_Reef_Grief.md), bonus stage 2 | 3 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BountyBassInit` | `03:56d6` | `03:56d6` | `03:56db` | `03:56d6` | `03:56d6` |
| `BountyBassUpdate` | `03:56eb` | `03:56eb` | `03:56f0` | `03:56eb` | `03:56eb` |
| `BountyBassAnim` | `03:56f9` | `03:56f9` | `03:56fe` | `03:56f9` | `03:56f9` |
| `BountyBassTurnAnim` | `03:5707` | `03:5707` | `03:570c` | `03:5707` | `03:5707` |
| `BountyBassDefeatAnim` | `03:5713` | `03:5713` | `03:5718` | `03:5713` | `03:5713` |

## See also

- [Bounty Bass](../casual/Bounty_Bass.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
