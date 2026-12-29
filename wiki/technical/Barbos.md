# Barbos (technical)

<!-- categories: Technical, Bosses -->

**Barbos** is the boss object of [Barbos's Bastion](Barboss_Bastion.md) in *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the fight in play, see [Barbos](../casual/Barbos.md).

<!-- infobox -->
| Barbos | |
|---|---|
| Object number | `OBJ_BARBOS` (`$3C`) |
| Sprite | `SPR_BARBOS` (`$1E`) |
| Set up | `BarbosInit`, `05:78b2` |
| Every frame | `BarbosUpdate`, `05:78ca` |
| Script | `BarbosScript`, `05:7a33` |
| Hits | 3 |

## Script

All bosses share one engine. `BossSetScript` (`05:7d2c`) starts a script, and `BossRunState` (`05:7d4c`) reads it two bytes at a time: a state and its parameter. When a state is finished, it writes `$0F` into the state field, and the next pair is read. Waiting times count every second frame.

| State | Routine | What it does |
|---|---|---|
| 0 | `BarbosWait` | waits |
| 1 | `BarbosSpin` | spin animation |
| 2 | `BarbosDefeat` | defeat, then `BossDefeated` |
| 3 | `BarbosHurt` | hurt animation |
| 4 | `BarbosLurchinPhase` | makes the homing Lurchin and waits for a hit |
| 5 | `BarbosFireSpine` | makes one spine; the parameter picks the direction |

## How it works

Barbos has hit type `5` all the time and does not move. In state 4 it adds 4 to the homing speed `wBossShotSpeed` and makes an `OBJ_BARBOS_HOMING_LURCHIN`.

### The Lurchin

The Lurchin chases the player for 255 frames, with a speed limit of 5, 9 and 13 (in 1/16 pixel per frame) for the three hits. In the last 60 frames the limit is halved and the sprite flashes. Then it stops and plays its opening animation three times, 84 frames each. The hit type is `5` for frames 0 and 1 and `2` for the others.

If the player touches it with the stomp bit set, which Enguarde's stab does, the Lurchin gets an X speed of 60/16 in the player's direction and hit type `D`. Barbos counts a hit when such an object touches it. If there is no Lurchin for three frames, the script goes back two steps and another one is made, with the speed unchanged.

### Spines

`BarbosSpineVelocities` holds the three speeds (-20,-10), (-30,0) and (-20,10). After the first and second hit each spine is fired once. After the third hit the same volley follows, then the defeat.

Tested in the emulator (US v1.0): stabs with Enguarde while the Lurchin was open. Three hits, at speeds 5, 9 and 13, ended the fight.

At the end, `BossDefeated` (`05:79ee`) marks the stage as completed, starts song `$1A` and makes an `OBJ_COIN` at the place of the player: a Bonus Coin the first time, a Bear Coin if bit 6 of the save flags for this stage is already set.

## Objects

| Object | Number | Sprite |
|---|---|---|
| `OBJ_BARBOS` | `$3C` | `SPR_BARBOS` |
| `OBJ_BARBOS_HOMING_LURCHIN` | `$38` | `SPR_LURCHIN` |
| `OBJ_BARBOS_LURCHIN_SHOT` | `$57` | `SPR_LURCHIN` |

## Where it is used

One in [Barbos's Bastion](Barboss_Bastion.md); no parameters are used.

## Differences between the builds

No difference between the builds is known.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `BarbosInit` | `05:78b2` | `05:78b2` | `05:7889` | `05:75fd` | `05:757a` |
| `BarbosUpdate` | `05:78ca` | `05:78ca` | `05:78a1` | `05:7615` | `05:7592` |
| `BarbosStateTable` | `05:78db` | `05:78db` | `05:78b2` | `05:7626` | `05:75a3` |
| `BarbosScript` | `05:7a33` | `05:7a33` | `05:7a0a` | `05:777e` | `05:76fb` |
| `BarbosHomingLurchinInit` | `03:60b5` | `03:60b5` | `03:60b5` | `03:60b5` | `03:60b5` |
| `BarbosHomingLurchinUpdate` | `03:60c9` | `03:60c9` | `03:60c9` | `03:60c9` | `03:60c9` |
| `BarbosLurchinShotInit` | `03:61db` | `03:61db` | `03:61db` | `03:61db` | `03:61db` |
| `BarbosSpineVelocities` | `05:79e8` | `05:79e8` | `05:79bf` | `05:7733` | `05:76b0` |

## See also

- [Barbos](../casual/Barbos.md)
- [Barbos's Bastion (technical)](Barboss_Bastion.md)
- [Enemies (technical)](Enemies.md)
- [Version differences](../../docs/version_differences.md)
