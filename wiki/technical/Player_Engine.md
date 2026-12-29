# Player engine (technical)

<!-- categories: Technical, Engine -->

The **player engine** moves the character that the player controls. Seven characters share it: Kiddy, Dixie, the four animal friends, and the toboggan with its riders.

<!-- infobox -->
| Player engine | |
|---|---|
| Every frame | `UpdatePlayer`, `00:06ec` |
| Player data | `$DF00`-`$DF30` |
| State tables | `CharacterStateTables`, `02:4001` |
| Constants | `CharacterParams`, `02:4021`, 8 bytes each |
| Animation | `UpdatePlayerAnim`, `00:1308` |
| Being hurt | `HurtPlayer`, `05:514e` |
| Camera | `UpdateCamera`, `05:542f` |

## Characters

| No. | Character | State routines |
|--:|---|---|
| 0 | [Kiddy Kong](Kiddy_Kong.md) | `02:4a0b` |
| 1 | [Dixie Kong](Dixie_Kong.md) | `02:4ce6` |
| 2 | [Ellie](Ellie.md) | `02:4436` |
| 3 | [Squawks](Squawks.md) | `02:4061` |
| 4 | [Enguarde](Enguarde.md) | `02:4258` |
| 5 | [Squitter](Squitter.md) | `02:46c5` |
| 7 | [Toboggan](Toboggan.md) | `02:4838` |

Each has a table of routines, one per state, and a table of animation scripts. An [Animal Barrel](Animal_Barrel.md) or a toboggan changes the character by loading other tables. Number 6 is empty.

## Order in a frame

1. Test the touch with objects, and thrown objects with each other.
2. Work out whether the player is under water.
3. Turn the joypad around if the player faces left. The state routines only know "forward" and "back".
4. Call the routine of the current state.
5. If the state has changed, start its animation. Then run the animation.
6. React to what was touched.
7. Change the speeds, move, test the map.

## States

Byte `$DF13` is the state. Bit 7 is set for one frame when it has just been entered.

| State | Meaning | State | Meaning |
|--:|---|--:|---|
| `$00` | Standing | `$14` | Hurt |
| `$01` | Turning | `$15` | Bouncing off |
| `$02` | Walking | `$16` | Knocked back |
| `$03` | Running | `$17` | In a barrel |
| `$04` | Attack: roll or hair spin | `$18` | Shot out |
| `$05` | Jumping | `$19` | Picking up |
| `$06` | Falling | `$1A`-`$1D` | Carrying: stand, walk, jump, fall |
| `$07` | Landing | `$1E` | Throwing |
| `$08` | Sliding | `$1F` | Putting down |
| `$09` | Helicopter spin (Dixie) | `$21` | Sliding, carrying |
| `$0A`-`$0D` | On a rope: wait, up, down, turn | `$22` | Landing, carrying |
| `$0E` | Leaving a rope | `$23`, `$24` | Swimming, turning in water |
| `$0F`, `$10` | On a horizontal rope: wait, move | `$2B`, `$2E` | Changing the Kong |
| `$12`, `$13` | Ducking, standing up | `$2D` | Rising |

For an animal friend some of the numbers mean something else that fits it.

## Speed

Speeds are in 1/16 pixel per frame.

| | Speed | Pixels per frame |
|---|--:|--:|
| Walking | `$19` | 1.6 |
| Running (B held) | `$23` | 2.2 |
| Roll or hair spin, at most | `$32` | 3.1 |
| Falling, at most | `$46` | 4.4 |

The x speed moves toward its target by a part of the gap in each frame. The part comes from `CharacterParams`, with separate values for ground, air and ice. Each value has a shift in its low nibble, 3 for 1/8. The high nibble is a mask that makes the change happen only in some frames. On ice Dixie's value is `$08`: almost no change, so she slides for longer than Kiddy with `$03`.

The y speed grows by at most 4 per frame when falling and shrinks by at most 3 when rising. After a jump a timer runs; while it runs and A is held, there is no gravity. That is why holding A gives a higher jump.

After walking off an edge there is a short time in which a jump still works: 20 frames for Kiddy, 5 for Dixie.

## Being hurt

- In a bonus stage it ends the stage.
- With a partner, the partner takes over. The hurt Kong flies away as an object of its own. The new leader cannot be hurt for 75 frames.
- An animal friend stays. Only the partner is lost.
- Without a partner, the player loses a life.

Select changes the two Kongs (`CheckTagPartner`, `00:05a4`). It works only when standing still or swimming.

## Animation

The scripts have the same form as those of the [objects](Object_System.md), with some more commands:

| Byte | Arguments | Meaning |
|---|---|---|
| `86` | | Mark the animation as finished and stay at this picture |
| `87` | distance | Wait until the floor is near |
| `88`, `89` | speed | Target speed y, x |
| `92` | distance, state | Enter a state when the floor is this near |
| `94` | n | If A has been held for 5 frames, wait n frames |
| `95`, `96` | | Stop at this picture |
| `9B` | 0 or 1 | Hide or show the player, and stop |
| `9D` | frames | Set the jump timer |

`99`, `9A`, `9E` and `9F` exist only for objects.

## Important bytes

| Address | Contents |
|---|---|
| `$DF00` | Character |
| `$DF05` | X, high byte first |
| `$DF07` | Y, high byte first |
| `$DF09` | 0 facing right, 1 left |
| `$DF0E` | Target speed x, y |
| `$DF10` | Speed x, y |
| `$DF12` | Bit 0 collides with the map, 1 gravity, 2 on a rope, 3 the rope is horizontal, 4 falling on enemies, 5 rolling, 6 protected |
| `$DF13` | State |
| `$DF15` | [Contact](Collision.md) with the map |
| `$DF27` | Jump timer |
| `$DF28` | Slot of the carried object |
| `$DF2A` | 1 under water |
| `$DF30` | Frames without damage |

`$FFAC` holds the leading Kong and `$FFAD` whether there is a partner.

## Camera

`UpdateCamera` keeps the player in view and moves by at most 4 pixels per frame.

## Unused states

A wall cling, a snap to an object and sticky surfaces have code but no level uses them. See [Unused content](Unused_Content.md).

## Differences between versions

- The egg of Squawks appears 11 pixels further forward since US v1.0.
- In the English prototype the Kong who entered a bonus stage always comes back after a failure. Since US v1.0 this happens only if the player is an animal.
- In the Japanese release the high RAM variables are one byte lower.
- The [document](../../docs/version_differences.md) has the details.

## See also

- [Collision](Collision.md)
- [Object system](Object_System.md)
- [Dixie Kong](Dixie_Kong.md)
- [Kiddy Kong](Kiddy_Kong.md)
