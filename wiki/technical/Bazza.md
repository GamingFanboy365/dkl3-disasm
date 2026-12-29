# Bazza (technical)

<!-- categories: Technical, Enemies -->

**Bazza** is an enemy object of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the enemy in play, see [Bazza](../casual/Bazza.md). How objects work in general is described in [Object System](Object_System.md).

<!-- infobox -->
| Bazza | |
|---|---|
| Object type | `OBJ_BAZZA` (`$23`), `OBJ_BAZZA_SPAWNER` (`$26`) |
| Sprite | `SPR_BAZZA` (`$09`) |
| Set up | `BazzaInit`, `03:5910` |
| Every frame | `BazzaUpdate`, `03:593e` |
| Hit type | `2` |

## How it works

No Bazza is placed in a level directly. The levels hold an invisible `OBJ_BAZZA_SPAWNER`, which counts frames and makes a Bazza each time the counter and the interval mask have no bit in common: every 64 frames for `$3F`, 128 for `$7F`, 256 for `$FF`.

`BazzaUpdate` moves the fish at 26/16 pixels per frame and counts its lifetime down by one each frame. At zero the object is removed without an animation. A lifetime of 90 frames is a way of about 146 pixels (confirmed in the emulator).

## Hit type

`2`: hurts, unless a Kong jumps on it or rolls or spins into it. A swimming Kong has no attack, so every contact hurts. The types are explained in [Collision](Collision.md).

## Parameters

Five bytes for the spawner: facing, lifetime of each Bazza in frames (two bytes, high byte first), interval mask, first count.

| Parameters after the facing | Meaning | Main levels | Bonus stages |
|---|---|---|---|
| `$00, $46, $7F` | lives 70 frames, one every 128 frames | 11 | 0 |
| `$00, $5A, $7F` | lives 90 frames, one every 128 frames | 4 | 0 |
| `$00, $5A, $FF` | lives 90 frames, one every 256 frames | 4 | 0 |
| `$00, $6E, $FF` | lives 110 frames, one every 256 frames | 3 | 0 |
| `$00, $82, $FF` | lives 130 frames, one every 256 frames | 3 | 0 |
| `$00, $D0, $3F` | lives 208 frames, one every 64 frames | 2 | 0 |
| `$00, $82, $7F` | lives 130 frames, one every 128 frames | 2 | 0 |
| `$00, $FA, $FF` | lives 250 frames, one every 256 frames | 1 | 0 |
| `$00, $FF, $FF` | lives 255 frames, one every 256 frames | 1 | 0 |
| `$00, $6E, $7F` | lives 110 frames, one every 128 frames | 1 | 0 |

## Where it is used

Counted from the level data of US v1.0: 32 in 3 main levels, none in bonus stages.

| Level | Number |
|---|---|
| [Seabed Shanty](Seabed_Shanty.md) | 8 |
| [Coral Quarrel](Coral_Quarrel.md) | 9 |
| [Deep Reef Grief](Deep_Reef_Grief.md) | 15 |

## Differences between the builds

No difference in behavior between the five builds is known. From v1.0 on, all placements are the same in every build.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BazzaInit` | `03:5910` | `03:5910` | `03:5915` | `03:5910` | `03:5910` |
| `BazzaUpdate` | `03:593e` | `03:593e` | `03:5943` | `03:593e` | `03:593e` |
| `BazzaSpawnerInit` | `03:58a8` | `03:58a8` | `03:58ad` | `03:58a8` | `03:58a8` |
| `BazzaSpawnerUpdate` | `03:58ce` | `03:58ce` | `03:58d3` | `03:58ce` | `03:58ce` |
| `BazzaAnim` | `03:5980` | `03:5980` | `03:5985` | `03:5980` | `03:5980` |
| `BazzaDefeatAnim` | `03:598c` | `03:598c` | `03:5991` | `03:598c` | `03:598c` |

## See also

- [Bazza](../casual/Bazza.md)
- [Collision](Collision.md)
- [Version differences](../../docs/version_differences.md)
