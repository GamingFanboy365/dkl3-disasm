# Unused content in Donkey Kong Land III

Things that are stored in the cartridge but never appear in normal play.

## In short

- **A second Kong move.** Dixie and Kiddy have a floating state for riding an upward stream of air. It still works when it is switched on, but no level does so.
- **A missing animal friend.** The code has a slot for a seventh playable character. Its status bar icon and its animal barrel both show a snake. The character itself has no moves left.
- **Eight sprites nobody sees**, among them a rhinoceros, a parrot that is not drawn like Squawks, six barrels with symbols on them, and a barrel marked TNT.
- **A chequered flag**, two missing drawings of Koin being knocked over, and five drawings of Ellie spraying water.
- **Six finished songs**: one stored with the level music and five in a separate block. All six play.
- **31 sound effects** with a number that the game never asks for, and nine more without a number.
- **A Koco that should swim up and down**, but never got its movement code.
- **In the Japanese colour release**: a complete "DONKEY KONG LAND 2" title screen, and colour layouts for 16 pictures that are not in the cartridge.

## How to read this page

- **Seen running**: tested in an emulator, usually by changing memory or a few ROM bytes so that the game uses the item.
- **Read in the code**: found by reading the disassembly only.
- Addresses are `bank:address` for US v1.0. US v1.1 has every item on this page at the same address.
- Builds: *US v1.0*, *US v1.1*, *English prototype*, *Japanese prototype* (monochrome), *Japanese release* (Game Boy Color). "All builds" means these five. Where an address differs, it is given.

## Sprites

The sprite table is `06:4001`. The sprites below are in all builds at the same address. No object or animation script selects them, apart from the notes for `$39` and `$3E`.

| Sprite | Label and address | What it shows | How sure |
|---|---|---|---|
| `$30` | `Sprite_UnusedArrow` `19:7aa0` | One frame: a tiny solid arrowhead that points right | Clear |
| `$39` | `Sprite_SmallWatchCoin` `0b:5fe0` | Eight frames: a small spinning coin with clock hands | Clear |
| `$3E` | `Sprite_TNTBarrel` `0c:4900` | Five frames: a tumbling barrel with the letters TNT | Clear |
| `$5A` | `Sprite_UnusedTailedFigure` `09:4340` | One frame: a small upright monkey-like figure seen from the side, with a long striped tail and what looks like a cap | The tail is clear. Who it is cannot be told |
| `$70` | `Sprite_UnusedMarkedBarrels` `0f:61e0` | Six barrels: a cross, a tick, a bar, a bar with dots around it, an exclamation mark, and a bar with zigzag marks | The first three and the exclamation mark are clear. The meaning is not known |
| `$7C` | `Sprite_UnusedDust` `09:6cc0` | Two frames of scattered specks and two of a dark puff with streaks behind it | Description only |
| `$83` | `Sprite_UnusedParrot` `0f:66c0` | Six frames: a parrot with a hooked beak, seen from the side | Clearly a parrot. It is a different drawing from Squawks (sprite `$5F`), so it may be another bird |
| `$87` | `Sprite_UnusedHornedAnimal` `19:5f40` | Six frames: a rhinoceros with a large horn, walking or running | Clearly a rhinoceros. That it is Rambi is likely, not proven |

**Seen running:** all eight were drawn in a level by giving their number to another object.

- `$39` belongs to the normal coin object, which draws it when its parameter is 3. No placed coin has that value. Placed by hand in Jungle Jeopardy it could be collected, and the watch counter went up by one.
- `$3E` is loaded by `InitThrowableBarrel` (`03:48d8`), but both callers replace it at once, so it is never drawn. The loading is read in the code.
- `$74` is an empty table entry, although the wall-cling state (see below) asks for it.

### Sprite graphics that no frame uses

All three blocks are in all builds at the same address.

- **Koin's tumble**, `Tiles_UnusedKoinTumble` (`06:64a0`, 21 tiles). Two drawings of Koin falling away from the lid that Koin carries. The last two frames of Koin's sprite (`$17`) repeat an earlier drawing, so these are very likely the drawings meant for them. Assembled by hand from the tiles.
- **Ellie spraying**, `Tiles_UnusedEllieSpray` (`19:4ee0`, 45 tiles). Five drawings of Ellie with her trunk stretched out and drops flying from it. Assembled by hand; two tiles are the same as tiles in Ellie's used frames.
- **Chequered flag**, `Sprite_UnusedChequeredFlag` (`0c:7080`). A waving chequered flag on a pole. This is a complete one-frame sprite with its own frame table, not loose tiles. It only lacks an entry in the sprite table. **Seen running** by pointing a table entry at it.

## The seventh character

**Seen running** for the barrel and the change. **Read in the code** for the rest. All builds.

- The status bar has seven character icons (`HudCharacterIconTiles`, `1f:49b4`). The seventh is a snake.
- The animal barrel (sprite `$73`) has a frame with a snake on it. A barrel with character 6 can be placed by hand and shows that frame.
- When the barrel is used, the player becomes character 6, but there are no states or drawings for it. A puff of smoke stays in place and cannot move. Pause still works.
- Character 6 still has a row in `CharacterParams` (`02:4021`), and a larger hitbox in `CheckCollectibles` (`00:14cb`).

The series' playable snake is Rattly, which fits, but no name is stored in this game.

## Player states and moves

| Item | US address | Result |
|---|---|---|
| Floating on rising air, state `$2D` (`KongState_Updraft`) | `02:58ec` | **Seen running.** Dixie lies flat and rises. Up makes her rise faster and Down slower. She falls normally when the air stops. |
| Entry to that state (`CheckUpdraft`) | `00:0a45` | Needs a particle type of `$80` or more. No level header has one. |
| Enguarde's second stab, state `$04` (`EnguardeAnim_StabAlt`) | `02:4308` | **Seen running** when forced. It starts at once and goes about twice as far as the normal stab. |
| Helicopter spin for Kiddy, state `$09` | `02:5151` | **Seen running** when forced. Kiddy falls slowly, drawn as spinning Dixie, because no Kiddy drawings exist. |
| Landing while carrying, state `$22` (`KongState_CarryLand`) | `02:5770` | **Seen running** when forced. It ends by itself after a moment. |
| Clinging to a sticky wall, state `$2C` (`DixieAnim_WallCling`) | `02:58d6` | **Seen running** when forced. Dixie hangs in place, but only a scrap of her is drawn, because the script asks for the empty sprite `$74`. The tile check that starts it is still there (`CheckStickySurface`). Whether any level has such a wall was not checked. |
| Extra speed while falling, Kiddy and Dixie (`UnusedKiddyFallBoost`, `UnusedDixieFallBoost`) | `02:4b37`, `02:50ca` | Read in the code. Holding forward and B in a fall would have set a higher speed. |

All builds have these. In the English prototype the bank `02` addresses are `$12` lower. `CheckUpdraft` is at `00:0a76` in the Japanese prototype and `00:0a27` in the Japanese release.

## Objects

All 5176 objects placed in the levels of US v1.0 were counted, and those of the other builds too (the English prototype has 5207). The set of types that is never placed is the same in all builds.

| Type | What it is | When placed by hand |
|---|---|---|
| `$16` | Koco set up to patrol up and down (`KocoVerticalInit`, `03:4bec`) | **Seen running, unfinished.** It appears and can be defeated, but never moves. Its update routine lacks the call that moves it. |
| `$18` | Booty Bird without an item (`BootyBirdWalkerInit`, `03:4c6d`) | **Seen running, works.** It flies from side to side. |
| `$2C` | A second entry for Klasp | **Seen running, works** just like the normal one, with the same code. |
| `$48` | A standing Dixie (`IdleDixieInit`, `03:684b`) | **Seen running.** She plays her idle animation and ignores the player. |

Two further object definitions are plain copies of a used one, so nothing is lost with them.

Type `$23`, an invisible area that ends a stage, is *not* unused. It is placed eight times in the six warp rooms, which are reached from Seabed Shanty, Total Rekoil, Liftshaft Lottery, Koco Channel, Red Wharf and Ford Knocks.

## Music

### Song `$14`

**Seen running** in Jungle Jeopardy. All builds: `Music14_Ch1` to `Music14_Ch4` at `01:73d0`, `01:74be`, `01:7500` and `01:75be`.

A finished song on four channels with an intro and a loop of about 70 seconds. It has its own tempo in the song table. Song `$28` is the same song without the intro. Every level has another song number in its header, and nothing else asks for this one.

### Five songs in bank `1c`

**Seen running** in the Arich fight, by putting them on the song table. All builds: `1c:4000`, `1c:4240`, `1c:4497`, `1c:4649` and `1c:4864`.

The game does copy this block to memory (`LoadMusicData`, `00:378a`) before boss fights and bonus stages, but no entry of the song table points to it. All 20 channels loop. No tempo is stored for these songs, so the right speed is not known.

### Are they versions of other songs?

None of the six could be matched to another song in the cartridge. The melodies were compared note by note in every key, with and without rhythm, and the chords were compared too. Only short figures of two or three steps were shared, as they are between any two songs. A looser likeness by ear is still possible, and songs from other games were not checked.

### Smaller pieces

Read in the code, all builds:

- Four music phrases that no song calls: `01:58ae`, `01:5b7b`, `01:5c32`, `01:66f0`.
- 42 of the 80 music commands. Among them are the ones that move a sound to the left or right speaker, so the music never uses stereo.
- Five of the nine waveforms at `01:46f2`.
- Songs `$01`, `$0A`, `$17` and `$18` are silent and never requested.

## Sound effects

There are 41 numbered effects (table `SfxPointers`, `01:48ae`). The game requests only `$03`, `$04`, `$06`, `$07`, `$08`, `$09`, `$0E`, `$12`, `$1A` and `$27`. The other 31 are never requested.

**Seen running:** each of the 31 was requested by hand, and each one changed the sound output. They were not described by ear.

Nine more effects lie at `01:4782`-`01:47e1` without a number (`UnusedSfx_4782` to `UnusedSfx_47D0`). Read in the code. All builds, same addresses.

## Background graphics

All in bank `1f`, at the same address in all builds.

| Label and address | What it shows |
|---|---|
| `UnusedAnimTiles_Waves` `1f:430c` | The wavy line of a water surface |
| `UnusedAnimTiles_Ripple` `1f:438c` | An oval ripple or bubble that grows and breaks up |
| `UnusedAnimTiles_8D70` `1f:454c` | Two frames of thin horizontal lines, like light on water |
| `UnusedAnimTiles_Flicker` `1f:45cc` | A flickering, branching pattern |
| `UnusedAnimTiles_Twinkle` `1f:464c` | White specks on black |

The routine for the third one still exists (`AnimateSurfaceTiles_Unused`, `05:4755`), but its number is 0, and 0 means "no animation". **Seen running** with that check removed: it swaps the two frames correctly. In the five levels tried, the tiles it replaces belong to other scenery, so no level seems to be drawn for it any more. The other four sets have no routine. For those, the graphics were only viewed.

`UnusedCosSinTable` (`1f:4280`) is a circle table of 64 steps that nothing reads.

## Code that is never called

| Label | US address | What it does | Result |
|---|---|---|---|
| `UnusedBlowUpAllObjects` | `03:57a8` | Turns nearby enemies and barrels into explosions | **Seen running** in six levels |
| `ForceLevelComplete_Unused` | `05:4af3` | Ends the level and marks it as completed, probably for testing | **Seen running** |
| `UnusedMultiply` | `00:3967` | Multiplies two numbers | **Seen running**, correct in five tests |
| `WaitAndDisableLCD` | `00:3988` | Turns the screen off at a safe moment | **Seen running** |
| `UnusedFindTargetInRange` | `02:596e` | Looks for an object in front of the player and starts a chosen player state | Read in the code |
| `UnusedSpawnRelative`, `SpawnObjectAtOffset_Unused` | `03:7351`, `05:7d8a` | Two copies of a routine that creates an object beside another one | Read in the code |
| `UnusedStartScriptIfTouched` | `03:7108` | Starts an animation when the object is touched | Read in the code |
| `UnusedClearObjectTimer` | `03:72cf` | Clears an object's timer | Read in the code |
| `UnusedTobogganRiderUpdate` | `03:5dca` | Kept a separate rider on the toboggan | Read in the code |
| `UnusedDecompressTilemapPacked` | `00:3adf` | Unpacks a picture without gaps between rows | Read in the code |
| `UnusedLoadObjectSetPointer` | `00:3205` | Stores the address of a level's object list | Read in the code |
| `BossScriptJumpByWords_Unused` | `05:7e89` | Skips part of a boss script | Read in the code |

Builds:

- `UnusedMultiply` is missing from both Japanese builds.
- `WaitAndDisableLCD` is missing from the Japanese prototype. The Japanese release has it at `00:37d1` and *does* use it.
- The rest are in all builds.
- Addresses differ by a few bytes in the English prototype and in the Japanese builds. Banks `00` and `05` differ more.

Ten single return instructions are also left behind in bank `03` (`UnusedRet1` to `UnusedRet10`).

## Leftover data

Read in the code.

- **Speed table for the toboggan**, `UnusedTobogganSlopeSpeeds` (`02:4953`). A speed for each slope. The value is read and then replaced by a fixed one. All builds.
- **Old level tables**, `OldColumnTables1_Unused` and `OldColumnTables2_Unused` (`05:4b02`, `05:4b38`). They are laid out like the rope tables. All builds.
- **K. Rool animations**, `KRoolAnim1_Unused` and `KRoolAnim2_Unused` (`05:7288`, `05:728f`). US versions; the English prototype has the second one (`05:7266`).
- **Arich's fifth shot**, straight down, in `ArichSpitVelocities` (`05:7c5f`). The attack never uses it. All builds.
- **Eight bytes after the title screen codes**, `CheatCodeRemnant_Unused` (`05:41cc`). They look like one more code, but nothing compares them. All builds (`23:6e9a` in the Japanese release).
- **Super Game Boy packet**, `SGBPacket_UnusedDataSend` (`04:409b`). All builds except the Japanese release.
- **Two level header switches** (bits 5 and 7) that no level sets. Checked in US v1.0.

No unused line of English dialogue was found, but not every text was traced to the place that shows it.

## Only in the Japanese builds

### The "DONKEY KONG LAND 2" title screen

Read in the code, and decoded to a picture outside the game. The Japanese *prototype* uses this title: the logo with a large 2, Kiddy, Dixie and PRESS START. The Japanese *release* has a new title but still holds the old one: tiles `14:52b1`, layout `1b:79ff`. It even has colours for it (`22:680f` and `21:593b`), and with them the picture comes out clean. So it was coloured before it was replaced.

### Colours for pictures that are gone

The Japanese release has 36 colour layouts for full pictures in bank `22`, each with palettes in bank `21`. 17 are never used. One belongs to the old title above. For the other 16 no fitting picture is left in the cartridge. Read in the code, and viewed as colour blocks.

A colour layout only says which palette each 8x8 square uses, so shapes are rough:

| Layouts | Size in tiles | What can be made out |
|---|---|---|
| `Unused02`, `Unused05` | 20x32 | Tall pictures with one large figure in brown and blue-green, against blue |
| `Unused29` | 20x27 | A tall brown scene with a green shape at the top left and a red band |
| `Unused03`, `Unused17` | 20x16 | A large brown shape in or in front of blue water |
| `Unused12` | 20x16 | A green band across blue, with a grey shape at the lower left |
| `Unused09` | 20x16 | Brown shapes to the left and right of a grey middle |
| `Unused30` | 20x16 | What could be a room, with a rectangle in the back wall and a red floor |
| `Unused31` | 20x16 | All dark blue with one small yellow spot, perhaps a night scene |
| `Unused06`, `Unused07` | 20x15 | Green scenery; the second has a large brown shape in front |
| `Unused19` | 28x16 | A wide picture with a brown shape on the left and blue on the right |
| `Unused28` | 15x14 | A red, a yellow and a blue object side by side, on green |
| `Unused01`, `Unused11`, `Unused26` | 20x18, 32x18, 20x16 | One palette for the whole picture |

**What they most likely belonged to:**

- Eleven of them are as wide as the screen, but not as tall as it, or much taller. The one used picture of that kind is the K. Rool scene. That fits a set of story pictures with room for text below, and tall ones that scroll. This is a guess from size and shape.
- `Unused28` is close in size to the three pictures shown before bonus stages (14x14, 15x13 and 15x15). It may have been a picture for another bonus stage or for a menu.
- No subject could be identified.

### World map animations

Both Japanese builds still hold the moving tiles of the world maps (`1f:4f24`-`1f:5403`), but the code that animates them was removed. In the English builds these tiles are used. Read in the code.
