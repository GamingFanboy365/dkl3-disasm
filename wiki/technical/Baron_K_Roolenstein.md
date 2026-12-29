# Baron K. Roolenstein (technical)

<!-- categories: Technical, Bosses, Characters -->

**Baron K. Roolenstein** is called `KRool` in the source. One object with two sets of scripts is used for both fights, in the [K. Rool Duel](K_Rool_Duel.md) (stage `$28`) and in [K. Rool's Last Stand](K_Rools_Last_Stand.md) (stage `$29`) of *[Donkey Kong Land III](../casual/Donkey_Kong_Land_III.md)*. For a description of the fights in play, see [Baron K. Roolenstein](../casual/Baron_K_Roolenstein.md).

<!-- infobox -->
| Baron K. Roolenstein | |
|---|---|
| Object number | `OBJ_K_ROOL` (`$52`) |
| Sprite | `SPR_BARON_K_ROOLENSTEIN` (`$69`) |
| Set up | `KRoolInit`, `05:6d76` |
| Every frame | `KRoolUpdate`, `05:6da7` |
| Scripts | `KRoolDuelScript`, `05:7162`; `KRoolLastStandScript`, `05:701a` |
| Hits | 4 in each fight |

## Script

All bosses share one engine. `BossSetScript` (`05:7d2c`) starts a script, and `BossRunState` (`05:7d4c`) reads it two bytes at a time: a state and its parameter. When a state is finished, it writes `$0F` into the state field, and the next pair is read. Waiting times count every second frame.

| State | Routine | What it does |
|---|---|---|
| 0 | `KRoolWait` | waits |
| 1 | `BossScriptJump` | goes back to the start of the round |
| 2 | `KRoolDash` | flies across the room at 40/16 pixels per frame |
| 3 | `KRoolMoveToHeight` | moves to the Y position in the parameter |
| 4 | `KRoolFireStraight` | lightning; the parameter is the speed |
| 5 | `KRoolSpawnBarrel` | makes a wooden barrel if there is none |
| 6 | `KRoolBounceAway` | thrown around the room until he leaves it at the top |
| 7 | `KRoolDefeat` | defeat |
| 8 | `KRoolHurt` | hurt animation |
| 9 | `KRoolFireLobbed` | bomb; the parameter is the X speed |

## How it works

K. Rool has hit type `5`. `KRoolCheckHit` counts a hit from a thrown object only while `wBossVulnerable` is 1. `KRoolSpawnBarrel` sets it when it makes a barrel, and the hit clears it. The barrel appears at (240,216) in the Duel and at (176,224) in the Last Stand. The number of hits, kept in `$DF92`, picks the next script from one of two lists, by the stage number.

The lightning flies straight, without gravity. The bombs start with a Y speed of -40/16, fall with gravity and explode on the ground. Both have hit type `5`.

### Duel

Y is the height of the flight in pixels; the floor is at 219. Speeds are in 1/16 pixel per frame. Each round is repeated until a hit is counted.

| Hits taken | Script |
|---|---|
| 0 | dash at Y 174, bolt 50, dash, bolt 50, barrel, dash |
| 1 | dash at Y 174; bolts 50 at Y 174, 40 at Y 190, 30 at Y 206; the same again; barrel |
| 2 | two dashes at Y 174; bolts 40, 30, 20 at Y 206; barrel |
| 3 | dash at Y 174; bolts 40 at Y 174, 50 and 50 at Y 206, 40 at Y 174; the same again; dash, barrel |
| 4 | defeat |

### Last Stand

The floor is at Y 231.

| Hits taken | Script |
|---|---|
| 0 | dash at Y 190 and at Y 222; bombs 30, 20; dash at Y 174; bombs 30, 20; barrel; dash |
| 1 | dash at Y 190; bombs 30, 40, 17, 50, 60; dash at Y 222; the same five bombs; barrel |
| 2 | dash at Y 206 and at Y 222; bolts 35, 35 at Y 222, 40, 40 at Y 190, 35, 35 at Y 222; dash; the same six bolts; barrel; two dashes |
| 3 | dash at Y 190; bomb 40; bombs 50, 20 at Y 174; bomb 30 at Y 190; dash at Y 174; bomb 30; bolts 50, 30 at Y 222; bomb 40; dash; barrel |
| 4 | bombs 40, 50; dash at Y 222; bombs 40, 50; wait 100; defeat |

Tested in the emulator (US v1.0) with barrels thrown at K. Rool after each barrel had appeared: in both stages the fight ended after the fourth hit. A Kong who stood still on the floor of the Duel was not hit within 1500 frames of the first round. The contents of the later rounds were read from the scripts.

At the end, `BossDefeated` (`05:79ee`) marks the stage as completed, starts song `$1A` and makes an `OBJ_COIN` at the place of the player: a Bonus Coin the first time, a Bear Coin if bit 6 of the save flags for this stage is already set.

## Entering the Last Stand

`WorldMapLoop_2` and `ShowLostWorldScreen` check for six watches and exactly 42 DK Coins. The answers are `TextFinalNeedCoins` and `TextFinalReady`.

## Objects

| Object | Number | Sprite |
|---|---|---|
| `OBJ_K_ROOL` | `$52` | `SPR_BARON_K_ROOLENSTEIN` |
| `OBJ_K_ROOL_LIGHTNING` | `$53` | `SPR_LIGHTNING` |
| `OBJ_K_ROOL_BOMB` | `$55` | `SPR_BOMB` |
| `OBJ_BARON_K_ROOLENSTEIN` | `$56` | `SPR_BARON_K_ROOLENSTEIN` |

`OBJ_BARON_K_ROOLENSTEIN` is the figure in the talk after the last fight. It only plays a talking animation and flies off at the end.

## Unused

Two animation scripts, `KRoolAnim1_Unused` (`05:7288`) and `KRoolAnim2_Unused` (`05:728f`), are never started.

## Differences between the builds

- The cast list has KROOL in the English prototype, K.ROOL in US v1.0 and v1.1, and クルール in the Japanese builds.
- The English prototype asks only for the six watches before the Last Stand, in its text and in its code. The Japanese prototype has a text that names only the watches, but its code wants the 42 DK Coins as well.
- The first unused animation script is missing in the English prototype.
- No difference in the fights is known.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Japanese Color release |
|---|---|---|---|---|---|
| `KRoolInit` | `05:6d76` | `05:6d76` | `05:6d4d` | `05:6ac1` | `05:6a3b` |
| `KRoolUpdate` | `05:6da7` | `05:6da7` | `05:6d7e` | `05:6af2` | `05:6a6c` |
| `KRoolStateTable` | `05:6dbd` | `05:6dbd` | `05:6d94` | `05:6b08` | `05:6a82` |
| `KRoolCheckHit` | `05:6fb4` | `05:6fb4` | `05:6f8b` | `05:6cff` | `05:6c79` |
| `KRoolSpawnBarrel` | `05:6f5e` | `05:6f5e` | `05:6f35` | `05:6ca9` | `05:6c23` |
| `KRoolDash` | `05:6efb` | `05:6efb` | `05:6ed2` | `05:6c46` | `05:6bc0` |
| `KRoolDuelPhaseScripts` | `05:7006` | `05:7006` | `05:6fdd` | `05:6d51` | `05:6ccb` |
| `KRoolDuelScript` | `05:7162` | `05:7162` | `05:7139` | `05:6ead` | `05:6e27` |
| `KRoolLastStandPhaseScripts` | `05:7010` | `05:7010` | `05:6fe7` | `05:6d5b` | `05:6cd5` |
| `KRoolLastStandScript` | `05:701a` | `05:701a` | `05:6ff1` | `05:6d65` | `05:6cdf` |
| `KRoolLightningInit` | `03:6c69` | `03:6c69` | `03:6c69` | `03:6c6b` | `03:6c6b` |
| `KRoolBombInit` | `03:64d4` | `03:64d4` | `03:64d4` | `03:64d4` | `03:64d4` |
| `BaronKRoolensteinInit` | `03:67cf` | `03:67cf` | `03:67cf` | `03:67cf` | `03:67cf` |

## See also

- [Baron K. Roolenstein](../casual/Baron_K_Roolenstein.md)
- [Enemies (technical)](Enemies.md)
- [Version differences](../../docs/version_differences.md)
