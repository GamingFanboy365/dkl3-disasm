# Sound engine (technical)

<!-- categories: Technical, Engine, Formats -->

The **sound engine** fills bank `01` together with the music it plays. It runs once per frame and drives four music channels, over each of which a sound effect can be laid.

<!-- infobox -->
| Sound engine | |
|---|---|
| Bank | `01`, called from bank `00` |
| Start a song | `StartSong`, `01:4177` |
| Start a sound effect | `StartSfx`, `01:400a` |
| Every frame | `UpdateSoundEngine`, `01:41c2` |
| Note table | `NoteFrequencies`, `01:4601` |
| Music commands | `01:480a`, 82 entries |
| State | Low half of `$DB00`, `$DC00`, `$DD00`, `$DE00` |
| Macros | `include/sound.inc` |
| Python | `tools/dkl3/sound.py` |

## Tables

| Label | Address | Contents |
|---|---|---|
| `NoteFrequencies` | `01:4601` | 2 bytes per note: registers NRx3 and NRx4 |
| `Waveforms` | `01:46f2` | 9 waves of 16 bytes |
| `SfxPointers` | `01:48ae` | 41 little-endian addresses |
| `SongTempos` | `01:4d71` | 43 tempos |
| `SongChannelPointers` | `01:4d9c` | 4 little-endian addresses per song: pulse 1, pulse 2, wave, noise |

The [list of songs](Music.md) gives the entries. All addresses in this table are the same in all five builds.

## Time

The tempo is added to `wMusicTempoPhase` in every frame. When the byte overflows, the music makes one tick. A tempo of t gives t/256 ticks per frame, or about t x 0.233 ticks per second. Vibrato and pitch slides move in the frames without a tick.

## Music data

Each channel is a stream of bytes.

| Byte | Meaning |
|---|---|
| `$00`-`$7F` | Command, with its arguments |
| `$80` | Rest |
| `$81`-`$FF` | Note 1 to 127 |

A note or rest is followed by its length in ticks, 0 for 256. If a fixed length is set, there is no length byte. So the stream can only be read in the order in which it is played.

Notes 1 to 60 are the semitones from C2 to B6 on the pulse channels. The wave channel sounds an octave lower. Notes 48, 50 and 61 to 79 are used for noise.

### Commands: flow

| Byte | Arguments | Meaning |
|---|---|---|
| `00` | | End of the channel |
| `01` | address, high byte first | Go on there |
| `02` | distance | Go back by up to 256 bytes; this is how songs loop |
| `04` | count, address | Run a subroutine count times. Address low byte first |
| `26` `27` `31` `28` `29` `2D` `2F` | address | The same 1, 2, 3, 4, 6, 8, 16 times |
| `05` | | End of a subroutine |
| `32` `39` `3E` `48` | | `0B`, `43`, `08` or `4F`, then `05` |
| `49` | address | Run a subroutine once, without the stack |
| `4A` | | End of such a subroutine |
| `4B`-`4E` | | `0B`, `43`, `08` or `4F`, then `4A` |
| `46`, `47` | count; none | First counted loop, begin and end |
| `51`, `3A` | count; none | Second counted loop, begin and end |

### Commands: length, pitch and tempo

| Byte | Arguments | Meaning |
|---|---|---|
| `0A` | ticks | Fixed length for all following notes |
| `2C` `2B` `41` `38` `2E` | | Fixed length 1, 2, 4, 6, 8 |
| `0B` | | Each note has a length byte again |
| `13` | semitones | Set the transposition |
| `4F`, `50` | | Transposition 0, 12 |
| `14` | semitones | Add to the transposition |
| `15` | semitones | Set it for all four channels |
| `45` | semitones | A second transposition that is added |
| `11`, `12` | tempo; change | Set or change the tempo |
| `43` | | `0B` and `37` together |
| `44` | note, count | Play a note count times |

### Commands: sound

| Byte | Arguments | Meaning |
|---|---|---|
| `03` | NRx1, NRx2, NRx4 | Duty, volume and envelope, length counter |
| `2A` | NRx1, NRx2 | Duty, volume and envelope |
| `33` `34` `35` | NRx2 | Duty 12.5, 25 or 50 percent, and volume |
| `40` | NRx1 | Duty |
| `3F` | NRx2 | Volume and envelope |
| `17`-`25` | | Volume 1 to 15 |
| `36` | two volumes | Alternate between two volumes from note to note |
| `3C`, `3D` | | The same with `$5A`, `$48` |
| `37` | | Stop alternating |
| `3B` | number x 16 | Load a waveform |
| `09` | NR10 | Sweep of pulse 1 |
| `0C` | steps, period, change | Vibrato |
| `16` | steps, period, change, delay | Vibrato after a delay |
| `0D` | | Stop the vibrato |
| `0E`, `0F` | period, steps, change, reversed, delay | Pitch slide |
| `10` | steps, delay, change | Pitch slide with one step per frame |
| `06` `07` `08` | | Left, right, both speakers |

`$30` and `$42` have no routine. 42 of the 80 commands are never used by a song, among them the ones for left and right.

## Sound effects

The game asks for an effect by writing its number to one of four bytes, `$DF56` to `$DF59`. The byte decides the channel. `PlayQueuedSfx` starts them once per frame.

A stream begins with four bytes: speed, NRx1, NRx2, and a byte whose bit 6 turns the length counter on and whose lower bits are a fixed note length. After that notes work as in music. There are only five commands, and no loops:

| Byte | Arguments | Meaning |
|---|---|---|
| `00` | | End |
| `02` | NRx1, NRx2, flags | New sound |
| `04` | steps, change, delay, period | Vibrato |
| `06` | delay, period - 1, steps, change, reversed | Pitch slide |
| `08` | NR10 | Sweep |

While an effect runs, it alone writes to the hardware. The music of that channel goes on silently and comes back after the effect.

## Channel state

Each channel uses the low half of one memory page. Useful bytes:

| Offset | Contents |
|--:|---|
| `$1F` | Not 0: the music channel is active |
| `$20` | Ticks left of the note |
| `$21` | Address of the next byte, low byte first |
| `$39` | Not 0: a sound effect is running |
| `$40` | Address in the sound effect |
| `$51` | Which registers have to be written |
| `$52`-`$55` | Values for NRx1 to NRx4 |

## Known faults

- Song `$2F` reads a tempo and pointers past the end of its table. See [Glitches](Glitches.md).
- One note on pulse 2 of the reef song is transposed so low that its pitch comes from program code (`01:684f`).

## Differences between versions

Engine and data are the same in all builds. The Japanese release does not switch on the unused sound input of the cartridge in `PlayMusic`, and it plays at the same speed in spite of the faster processor, because the engine counts frames.

## See also

- [Music](Music.md)
- [Unused content](Unused_Content.md)
