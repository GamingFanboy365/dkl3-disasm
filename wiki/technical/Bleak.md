# Bleak (technical)

<!-- categories: Technical, Bosses -->

**Bleak** is the boss object of [Bleak Magic](Bleak_Magic.md) in *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the fight in play, see [Bleak](../casual/Bleak.md).

<!-- infobox -->
| Bleak | |
|---|---|
| Object number | `OBJ_BLEAK` (`$50`) |
| Sprite | `SPR_BLEAK` (`$68`) |
| Set up | `BleakInit`, `05:729c` |
| Every frame | `BleakUpdate`, `05:72c0` |
| Script | `BleakScript`, `05:747c` |
| Hits | 4 |

## Script

All bosses share one engine. `BossSetScript` (`05:7d2c`) starts a script, and `BossRunState` (`05:7d4c`) reads it two bytes at a time: a state and its parameter. When a state is finished, it writes `$0F` into the state field, and the next pair is read. Waiting times count every second frame.

| State | Routine | What it does |
|---|---|---|
| 0 | `BleakWait` | waits for the number of steps in the parameter |
| 1 | `BleakAim` | takes one of five poses |
| 2 | `BleakThrow` | throws a snowball for the pose |
| 3 | `BleakDefeat` | defeat |
| 4 | `BleakSpawnBarrel` | makes a wooden barrel at (202,162), if there is none |
| 5 | `BleakJump` | one hop; sets `wBossVulnerable` |
| 6 | `BossScriptJump` | goes back to the start of the round |
| 7 | `BleakHurt` | hurt animation |

## How it works

Bleak has hit type `5`. `BleakCheckHit` counts a hit only while `wBossVulnerable` is 1, which `BleakJump` sets and the next aim clears. The number of hits is kept in `$DF92` and picks the next script from `BleakPhaseScripts`.

### Snowballs

`BleakThrowTable` has the speeds for the five poses, in 1/16 pixel per frame. Gravity applies and the hit type is `5`. The snowball uses the fireball sprite.

| Pose | X | Y |
|---|---|---|
| 0 | 5 | -110 |
| 1 | 11 | -105 |
| 2 | 23 | -90 |
| 3 | 51 | -68 |
| 4 | 72 | -58 |

### Rounds

| Hits taken | Quick throws | Throws (pause 40) | Hops |
|---|---|---|---|
| 0 | none | poses 0, 2, 3 | 6 |
| 1 | poses 0, 1, 2 (pause 10) | poses 4, 3, 2, 1 | 5 |
| 2 | poses 0, 1, 2 | poses 0, 1, 2, 3, 4 | 4 |
| 3 | poses 0, 1, 2 | poses 0, 1, 2, 3, 4, 2, 1, 4 | 3 |

The quick throws belong to the hit and are not repeated when the round starts over.

Tested in the emulator (US v1.0) with barrels thrown during the hops: the fourth hit ended the fight. The reward was a Bonus Coin with an empty save file and a Bear Coin with the flag set.

At the end, `BossDefeated` (`05:79ee`) marks the stage as completed, starts song `$1A` and makes an `OBJ_COIN` at the place of the player: a Bonus Coin the first time, a Bear Coin if bit 6 of the save flags for this stage is already set.

## Objects

| Object | Number | Sprite |
|---|---|---|
| `OBJ_BLEAK` | `$50` | `SPR_BLEAK` |
| `OBJ_BLEAK_SNOWBALL` | `$51` | `SPR_FIREBALL` |

## Where it is used

One in [Bleak Magic](Bleak_Magic.md); no parameters are used.

## Differences between the builds

No difference in the fight is known. The Japanese builds have their own copies of the animation scripts.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BleakInit` | `05:729c` | `05:729c` | `05:7273` | `05:6fe7` | `05:6f61` |
| `BleakUpdate` | `05:72c0` | `05:72c0` | `05:7297` | `05:700b` | `05:6f85` |
| `BleakStateTable` | `05:72d6` | `05:72d6` | `05:72ad` | `05:7021` | `05:6f9b` |
| `BleakCheckHit` | `05:7429` | `05:7429` | `05:7400` | `05:7174` | `05:70ee` |
| `BleakPhaseScripts` | `05:7472` | `05:7472` | `05:7449` | `05:71bd` | `05:7137` |
| `BleakScript` | `05:747c` | `05:747c` | `05:7453` | `05:71c7` | `05:7141` |
| `BleakThrowTable` | `05:73c2` | `05:73c2` | `05:7399` | `05:710d` | `05:7087` |
| `BleakSnowballInit` | `03:6ac6` | `03:6ac6` | `03:6ac6` | `03:6ac8` | `03:6ac8` |

## See also

- [Bleak](../casual/Bleak.md)
- [Bleak Magic (technical)](Bleak_Magic.md)
- [Enemies (technical)](Enemies.md)
- [Version differences](../../docs/version_differences.md)
