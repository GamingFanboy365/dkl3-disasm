# Barrel Boulevard (technical)

<!-- categories: Technical, Levels, The Lost World -->

**Barrel Boulevard** is stage `$21` in the code of *Donkey Kong Land III*. This page lists what the ROM stores about it. For a description of the level, see [Barrel Boulevard](../casual/Barrel_Boulevard.md).

<!-- infobox -->
| Barrel Boulevard | |
|---|---|
| World | [The Lost World](Lost_World.md), map point 7 |
| Level ID | `$21` |
| Header | `LevelHeader_BarrelBoulevard`, `10:4402` |
| Map | `Map_BarrelBoulevard`, `16:7328` |
| Size | 59 x 79 blocks (1888 x 2528 pixels) |
| Tileset | `Machine` |
| Song | `$0D`, `SONG_MACHINE` |
| Flags | `$08` |
| Water line | none |
| Start | (27,6) |
| Checkpoint | (10,36) |
| Deadly depth | none |

Positions are blocks of 32 x 32 pixels, counted from the top left corner, starting at (0,0). All data is for US v1.0.

## Items

| Item | Where |
|---|---|
| Letter K | (21,13) |
| Letter O | (44,23) |
| Letter N | (55,53) |
| Letter G | (20,54) |
| Bear coin | (42,6), (16,39), (23,53), (29,67), (29,70) |
| DK coin | (39,32), on Koin's lid |
| Extra life balloon | (42,2) |
| Single bananas | 151 |

## Enemies

| Object | Count | Where |
|---|--:|---|
| Bazuka | 4 | (18,12), (30,12), (49,22), (13,33) |
| Bristles | 7 | (16,6), (22,6), (30,27), (27,41), (30,41), (24,60), (4,64) |
| Buzz | 1 | (12,68) |
| Buzz (vertical) | 5 | (47,57), (24,58), (28,58), (17,67), (21,67) |
| Karbine | 4 | (53,14), (40,55), (41,55), (50,55) |
| Klasp | 4 | (19,41), (51,69), (14,71), (48,71) |
| Kobble | 2 | (47,47), (51,47) |
| Koin | 1 | (39,32) |
| Krumple | 2 | (44,15), (48,15) |
| Krusha | 1 | (34,56) |
| Re-Koil | 5 | (38,13), (24,30), (42,45), (8,56), (12,56) |
| Sneek | 3 | (12,15), (5,77), (9,77) |

## Barrels and other objects

| Object | Count | Where |
|---|--:|---|
| Barrel Cannon | 27 | (7,0) hidden, (12,0) hidden, (18,0) hidden, (23,0) hidden, (28,0) hidden, (33,0) hidden, (38,0) hidden, (42,0) hidden, (7,4) hidden, (42,4) hidden, (10,8), (42,8) hidden, (12,10) hidden, (38,31), (4,55), (21,55), (4,58), (21,58), (4,61), (57,68), (27,72), (12,73), (30,73) hidden, (33,73) hidden, (36,73) hidden, (40,73) hidden, (45,73) hidden |
| Bonus Barrel | 2 | (41,20) bonus stage 1; (46,70) bonus stage 2 |
| DK Barrel | 3 | (24,4), (10,40), (43,41) |
| Goal Flag | 1 | (2,76) |
| Karbine Follower | 1 | (55,44) |
| Mill Platform | 3 | (53,17), (9,39), (12,64) |
| Star Barrel | 1 | (10,36) |
| Steel Keg | 1 | (35,27) |

## Bonus stages

| Stage | Goal | Time | Size | Entrance | Bonus coin |
|---|---|--:|---|---|---|
| `BarrelBoulevard_Bonus1` | Collect the Stars (16) | 20 | 21 x 13 | (41,20) | (18,9) |
| `BarrelBoulevard_Bonus2` | Find the Token | 20 | 21 x 13 | (46,70) | (18,9) |

The time is counted in steps of 64 frames, a little over a second each.

- Bonus stage 1 holds: 4 Booster Barrel.
- Bonus stage 2 holds: 8 Barrel Cannon.

## Differences between versions

- **English prototype to v1.0:** four rows shorter (83 to 79), with everything below moved up; one Klasp removed; one Bristles changed; the prototype has a line at which falling is deadly (`$0A00`), v1.0 has none.
- The Japanese versions have the same map and objects as v1.1.
- The Japanese name is タルストリート ("Barrel Street").

| Build | Header | Map |
|---|---|---|
| US v1.0 | `10:4402` | `16:7328` |
| US v1.1 | `10:4402` | `16:7328` |
| English prototype | `10:4402` | `16:731c` |
| Japanese prototype | `10:4402` | `16:7328` |
| Japanese release | `10:4404` | `16:7328` |

## Notes

- The header value for the deadly depth is `$FFFF`, so nothing below the map is deadly. The English prototype still has a line at `$0A00`.
- 17 of the 27 [Barrel Cannons](Barrel_Cannon.md) are invisible until they are used. Twelve form a shortcut: from (7,4) at the left wall up to row 0, right to column 42, and down to (42,8). The other five, in row 73 between columns 45 and 30, lead left from below the second Bonus Barrel.
- The Karbine at (55,44) is a "Karbine Follower": it moves up and down with the player.

## Pictures

`python3 tools/extract_assets.py --only levels us` writes the map to `assets/us/levels/main/33_BarrelBoulevard.png`.

## See also

- [Barrel Boulevard](../casual/Barrel_Boulevard.md), the player's article
- [Level format](Level_Format.md)
- [Version differences](../../docs/version_differences.md)
