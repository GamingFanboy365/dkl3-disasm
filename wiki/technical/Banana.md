# Banana (technical)

<!-- categories: Technical, Items -->

**Bananas** are handled in two ways. Single bananas are not objects: they are map cells that fill a separate list of 20 slots. A bunch is a normal object. For a description, see [Banana](../casual/Banana.md).

<!-- infobox -->
| Banana | |
|---|---|
| List of single bananas | `wCollectibles`, `$C200`, 20 slots of 8 bytes |
| Creation | `SpawnCollectibleGroup`, `00:2402`; `SpawnCollectible`, `00:2436` |
| Touch test | `CheckCollectibles`, `00:14cb` |
| Counter | `AddBanana`, `00:2176`; `hFFAB`, BCD |
| Bunch object | type `$09`, `OBJTYPE_BANANA_BUNCH` |
| Bunch start | `BananaBunchInit`, `03:45a6` |
| Bunch update | `BananaBunchUpdate`, `03:45b7` |
| Bunch sprite | `$3A` |

## Single bananas

One map cell stands for a group of up to eight bananas. The group lists the offset of each banana inside the 32 x 32 pixel block in steps of 2 pixels, packed in one byte. A byte in cartridge RAM remembers which bananas of the cell were taken, one bit each, so they stay away while the level is played.

The game tests 5 of the 20 slots in each frame, so every banana is tested once in four frames. A touched banana flies to the counter on the status bar.

The totals are 3,354 bananas in 1,767 map cells of the levels, 277 in bonus stages and 63 in warp rooms.

## Bunch

After the touch the object blinks and creates ten bananas, one every four frames, that fly to the counter. A bunch does not appear in [Time Attack](Time_Attack.md).

| Level | Stage | Position |
|---|---|---|
| [Red Wharf](Red_Wharf.md) | level | (12,5) |
| [Ford Knocks](Ford_Knocks.md) | level | (1,2), (65,3), (190,3), (73,4) |
| [Koco Channel](Koco_Channel.md) | level | (3,6) |
| [Koco Channel](Koco_Channel.md) | bonus stage 1 | (22,3) |
| [Jetty Jitters](Jetty_Jitters.md) | level | (96,5) |
| [Riverbank Riot](Riverbank_Riot.md) | level | (14,5), (69,9) |
| [Jungle Jeopardy](Jungle_Jeopardy.md) | level | (126,1) |
| [Tropical Tightropes](Tropical_Tightropes.md) | level | (156,2) |
| [Ugly Ducting](Ugly_Ducting.md) | level | (19,20), (15,47), (16,47) |
| [Haunted Hollows](Haunted_Hollows.md) | level | (19,47), (37,49) |
| [Ghoulish Grotto](Ghoulish_Grotto.md) | level | (36,43) |

Booty Birds with item value `$0F` drop a bunch:

| Level | Stage | Position |
|---|---|---|
| [Ford Knocks](Ford_Knocks.md) | bonus stage 1 | (17,2), (11,3) |
| [Total Rekoil](Total_Rekoil.md) | level | (36,12), (37,39) |
| [Liftshaft Lottery](Liftshaft_Lottery.md) | level | (32,24), (65,58) |
| [Jetty Jitters](Jetty_Jitters.md) | bonus stage 1 | (27,2), (29,3) |
| [Bazuka Bombard](Bazuka_Bombard.md) | bonus stage 2 | (23,5), (23,8) |

## Counter

`AddBanana` counts in BCD. At 99 it goes to 0 and adds one to the lives in `hFFAA`. In a bonus stage with stars the number is kept in `hSavedBananas` and restored by the return to the level.

## Differences between builds

The English prototype has 35 single bananas in Tropical Tightropes (v1.0: 32), 150 in Barrel Boulevard (v1.0: 151), and other small changes; see [Version Differences](Version_Differences.md). Tropical Tightropes also has two bunches there and one in v1.0.

| Label | US v1.0 | US v1.1 | English prototype | Japanese prototype | Color release |
|---|---|---|---|---|---|
| `SpawnCollectible` | `00:2436` | `00:2436` | `00:2430` | `00:2467` | `00:2421` |
| `CheckCollectibles` | `00:14cb` | `00:14cb` | `00:14c4` | `00:14fc` | `00:14b1` |
| `AddBanana` | `00:2176` | `00:2176` | `00:2170` | `00:21a7` | `00:2163` |
| `BananaBunchInit` | `03:45a6` | `03:45a6` | `03:45b0` | `03:45a6` | `03:45a6` |
| `BananaBunchUpdate` | `03:45b7` | `03:45b7` | `03:45c1` | `03:45b7` | `03:45b7` |

## See also

- [Banana](../casual/Banana.md)
