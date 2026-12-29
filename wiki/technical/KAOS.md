# KAOS (technical)

<!-- categories: Technical, Bosses -->

**KAOS** is the boss object of [Krazy Kaos](Krazy_Kaos.md) in *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the fight in play, see [KAOS](../casual/KAOS.md).

<!-- infobox -->
| KAOS | |
|---|---|
| Object number | `OBJ_KAOS` (`$4D`) |
| Sprite | `SPR_KAOS` (`$64`) |
| Set up | `KaosInit`, `05:75b8` |
| Every frame | `KaosUpdate`, `05:75d2` |
| Script | `KaosScript`, `05:77f6` |
| Hits | 3 |

## Script

All bosses share one engine. `BossSetScript` (`05:7d2c`) starts a script, and `BossRunState` (`05:7d4c`) reads it two bytes at a time: a state and its parameter. When a state is finished, it writes `$0F` into the state field, and the next pair is read. Waiting times count every second frame.

| State | Routine | What it does |
|---|---|---|
| 0 | `KaosWait` | waits |
| 1 | `KaosFireFromCenter` | makes the flame, facing by parameter |
| 2 | `KaosFireFromSide` | makes a bar, 14 pixels to the left or right and 8 down |
| 3 | `KaosDefeat` | defeat |
| 4 | `KaosPatrolPathB` | flies path B |
| 5 | `KaosPatrolPathA` | flies path A |
| 6 | `BossScriptJump` | goes back to the start of the round |
| 7 | `KaosFinalPath` | last flight |

## How it works

`KaosCheckHit` works only while KAOS is not on a path. In each frame it sets the hit type from the player's height: `3` if the player is above, `5` if not. A jump then counts as a hit. The count is kept in `wBossShotSpeed` and picks the next script from `KaosPhaseScripts`.

The flame (`KaosFlameInit`) has hit type `6` and lasts 36 frames. The bar (`KaosBarInit`) has type `8`, a platform, and lasts 84 frames: it slides out for 36, is at full length for 12 and slides back.

### Rounds

Waiting times count every second frame.

| Hits taken | Script |
|---|---|
| 0 | both flames, pause, both flames, path A, bars and one flame, bars and the other flame, path A; repeated |
| 1 | wait 100; path B, both flames, path A, bars and one flame, bars and the other flame, path A; repeated from path B |
| 2 | wait 100, path B; both flames, path A, bars and one flame, bars and the other flame, path A, with shorter pauses; repeated from the flames |
| 3 | wait 100, path B, wait 40, last path, defeat |

Tested in the emulator (US v1.0) by placing the Kong above KAOS: the third jump leads to the end of the fight. A normal jump from the floor onto a fully extended bar was also done there; it takes good timing. That the flame does no damage was only read in the code.

At the end, `BossDefeated` (`05:79ee`) marks the stage as completed, starts song `$1A` and makes an `OBJ_COIN` at the place of the player: a Bonus Coin the first time, a Bear Coin if bit 6 of the save flags for this stage is already set.

## Objects

| Object | Number | Sprite |
|---|---|---|
| `OBJ_KAOS` | `$4D` | `SPR_KAOS` |
| `OBJ_KAOS_FLAME` | `$4E` | `SPR_KAOS_FLAME` |
| `OBJ_KAOS_BAR` | `$4F` | `SPR_KAOS_BAR` |

## Where it is used

One in [Krazy Kaos](Krazy_Kaos.md); no parameters are used.

## Differences between the builds

The English builds and the Japanese prototype have no upper limit for the hit count; the Japanese Color release ignores hits from the third on. In a test in US v1.0 a fourth jump was forced by placing the Kong above KAOS in the pause before the last path. The game took it as a hit, read a script pointer past the end of the list, and the fight had not ended when the test was stopped about 4900 frames later. Whether a player can reach KAOS in this pause without such help is not known.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KaosInit` | `05:75b8` | `05:75b8` | `05:758f` | `05:7303` | `05:727d` |
| `KaosUpdate` | `05:75d2` | `05:75d2` | `05:75a9` | `05:731d` | `05:7297` |
| `KaosStateTable` | `05:75e8` | `05:75e8` | `05:75bf` | `05:7333` | `05:72ad` |
| `KaosCheckHit` | `05:76b3` | `05:76b3` | `05:768a` | `05:73fe` | `05:7378` |
| `KaosPhaseScripts` | `05:772d` | `05:772d` | `05:7704` | `05:7478` | `05:73f5` |
| `KaosScript` | `05:77f6` | `05:77f6` | `05:77cd` | `05:7541` | `05:74be` |
| `KaosPathA` | `05:776b` | `05:776b` | `05:7742` | `05:74b6` | `05:7433` |
| `KaosPathB` | `05:77e7` | `05:77e7` | `05:77be` | `05:7532` | `05:74af` |
| `KaosPathFinal` | `05:77a2` | `05:77a2` | `05:7779` | `05:74ed` | `05:746a` |
| `KaosFlameInit` | `03:6c15` | `03:6c15` | `03:6c15` | `03:6c17` | `03:6c17` |
| `KaosBarInit` | `03:6c3b` | `03:6c3b` | `03:6c3b` | `03:6c3d` | `03:6c3d` |

## See also

- [KAOS](../casual/KAOS.md)
- [Krazy Kaos (technical)](Krazy_Kaos.md)
- [Enemies (technical)](Enemies.md)
- [Version differences](../../docs/version_differences.md)
