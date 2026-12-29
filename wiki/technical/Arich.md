# Arich (technical)

<!-- categories: Technical, Bosses -->

**Arich** is the boss object of [Arich Attack](Arich_Attack.md) in *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the fight in play, see [Arich](../casual/Arich.md).

<!-- infobox -->
| Arich | |
|---|---|
| Object number | `OBJ_ARICH` (`$4B`) |
| Sprite | `SPR_ARICH` (`$4C`) |
| Set up | `ArichInit`, `05:7aac` |
| Every frame | `ArichUpdate`, `05:7ac4` |
| Script | `ArichScript`, `05:7c82` |
| Hits | 4 |

## Script

All bosses share one engine. `BossSetScript` (`05:7d2c`) starts a script, and `BossRunState` (`05:7d4c`) reads it two bytes at a time: a state and its parameter. When a state is finished, it writes `$0F` into the state field, and the next pair is read. Waiting times count every second frame.

| State | Routine | What it does |
|---|---|---|
| 0 | `ArichWait` | waits |
| 1 | `ArichReturn` | flies back to the start; parameter 1 shows the hurt animation |
| 2 | `ArichDefeat` | defeat |
| 3 | `ArichSwoop` | follows one of two mirrored paths; can be jumped on |
| 4 | `ArichSpit` | spits one ball; the parameter picks the speed |
| 5 | `BossScriptJump` | goes back to the start of the round |
| 6 | `ArichBounceAway` | bounces around the room |

## How it works

Arich has hit type `0` while it waits and spits. Only `ArichSwoop` looks for a jump (contact bits 0 and 1); on a hit it moves the script pointer past the jump back, so the next round begins.

### Balls

The balls have hit type `5` and bounce off solid blocks. Speeds from `ArichSpitVelocities`, in 1/16 pixel per frame:

| Entry | X | Y |
|---|---|---|
| 0 | 5 | 15 |
| 1 | -5 | 15 |
| 2 | 15 | 10 |
| 3 | -15 | 15 |
| 4 | 0 | 15 |

The fifth, straight down, is never used.

### Rounds

| Hits taken | Balls (entries) |
|---|---|
| 0 | 0, 1 |
| 1 | 0, 1, 2 |
| 2 | 0, 1, 2, 3 |
| 3 | 0, 1, 2, 3, 2, 3 |

After the last ball Arich waits 100 steps and swoops.

Tested in the emulator (US v1.0) by placing the Kong above Arich during the swoop: the fourth jump ended the fight.

At the end, `BossDefeated` (`05:79ee`) marks the stage as completed, starts song `$1A` and makes an `OBJ_COIN` at the place of the player: a Bonus Coin the first time, a Bear Coin if bit 6 of the save flags for this stage is already set.

## Objects

| Object | Number | Sprite |
|---|---|---|
| `OBJ_ARICH` | `$4B` | `SPR_ARICH` |
| `OBJ_ARICH_SHOT` | `$4C` | `SPR_ARICH_SHOT` |

## Where it is used

One in [Arich Attack](Arich_Attack.md); no parameters are used.

## Differences between the builds

During the swoop, US v1.0 and the English prototype use hit type `2`: rolling or spinning into Arich does not hurt. US v1.1 and both Japanese builds use type `3`, where it does. Only a jump counts as a hit in all of them.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `ArichInit` | `05:7aac` | `05:7aac` | `05:7a83` | `05:77f7` | `05:7774` |
| `ArichUpdate` | `05:7ac4` | `05:7ac4` | `05:7a9b` | `05:780f` | `05:778c` |
| `ArichStateTable` | `05:7ad5` | `05:7ad5` | `05:7aac` | `05:7820` | `05:779d` |
| `ArichScript` | `05:7c82` | `05:7c82` | `05:7c59` | `05:79cd` | `05:794a` |
| `ArichSwoop` | `05:7b7b` | `05:7b7b` | `05:7b52` | `05:78c6` | `05:7843` |
| `ArichSwoopPathA` | `05:7be7` | `05:7be7` | `05:7bbe` | `05:7932` | `05:78af` |
| `ArichSwoopPathB` | `05:7bf6` | `05:7bf6` | `05:7bcd` | `05:7941` | `05:78be` |
| `ArichSpitVelocities` | `05:7c57` | `05:7c57` | `05:7c2e` | `05:79a2` | `05:791f` |
| `ArichShotInit` | `03:6bc7` | `03:6bc7` | `03:6bc7` | `03:6bc9` | `03:6bc9` |

## See also

- [Arich](../casual/Arich.md)
- [Arich Attack (technical)](Arich_Attack.md)
- [Enemies (technical)](Enemies.md)
- [Version differences](../../docs/version_differences.md)
