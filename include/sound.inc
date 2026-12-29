; ---------------------------------------------------------------------------
; Music and sound effect streams (engine in bank $01).
;
; A byte below $80 is a command, $80 is a rest, $81-$ff is a note. A note or rest is
; followed by its length in music ticks (0 = 256), unless a fixed length is set:
; then the note is a single byte and `note` and `rest` take no length.
; The engine runs once per frame and makes tempo/256 ticks each time. Vibrato and
; pitch slides of the music only move in frames without a tick.
; ---------------------------------------------------------------------------

; Notes: index into NoteFrequencies. The names are true for the pulse channels;
; the wave channel sounds one octave lower.
DEF C_2 EQU 1
DEF C#2 EQU 2
DEF D_2 EQU 3
DEF D#2 EQU 4
DEF E_2 EQU 5
DEF F_2 EQU 6
DEF F#2 EQU 7
DEF G_2 EQU 8
DEF G#2 EQU 9
DEF A_2 EQU 10
DEF A#2 EQU 11
DEF B_2 EQU 12
DEF C_3 EQU 13
DEF C#3 EQU 14
DEF D_3 EQU 15
DEF D#3 EQU 16
DEF E_3 EQU 17
DEF F_3 EQU 18
DEF F#3 EQU 19
DEF G_3 EQU 20
DEF G#3 EQU 21
DEF A_3 EQU 22
DEF A#3 EQU 23
DEF B_3 EQU 24
DEF C_4 EQU 25
DEF C#4 EQU 26
DEF D_4 EQU 27
DEF D#4 EQU 28
DEF E_4 EQU 29
DEF F_4 EQU 30
DEF F#4 EQU 31
DEF G_4 EQU 32
DEF G#4 EQU 33
DEF A_4 EQU 34
DEF A#4 EQU 35
DEF B_4 EQU 36
DEF C_5 EQU 37
DEF C#5 EQU 38
DEF D_5 EQU 39
DEF D#5 EQU 40
DEF E_5 EQU 41
DEF F_5 EQU 42
DEF F#5 EQU 43
DEF G_5 EQU 44
DEF G#5 EQU 45
DEF A_5 EQU 46
DEF A#5 EQU 47
DEF B_5 EQU 48
DEF C_6 EQU 49
DEF C#6 EQU 50
DEF D_6 EQU 51
DEF D#6 EQU 52
DEF E_6 EQU 53
DEF F_6 EQU 54
DEF F#6 EQU 55
DEF G_6 EQU 56
DEF G#6 EQU 57
DEF A_6 EQU 58
DEF A#6 EQU 59
DEF B_6 EQU 60

; Notes for the noise channel. NoteFrequencies holds the NR43 setting for them.
DEF NOISE_48 EQU 48
DEF NOISE_50 EQU 50
DEF NOISE_61 EQU 61
DEF NOISE_62 EQU 62
DEF NOISE_63 EQU 63
DEF NOISE_64 EQU 64
DEF NOISE_65 EQU 65
DEF NOISE_66 EQU 66
DEF NOISE_67 EQU 67
DEF NOISE_68 EQU 68
DEF NOISE_69 EQU 69
DEF NOISE_70 EQU 70
DEF NOISE_71 EQU 71
DEF NOISE_72 EQU 72
DEF NOISE_73 EQU 73
DEF NOISE_74 EQU 74
DEF NOISE_75 EQU 75
DEF NOISE_76 EQU 76
DEF NOISE_77 EQU 77
DEF NOISE_78 EQU 78
DEF NOISE_79 EQU 79

; The unused songs in bank $1c are copied to this address and use pointers into it.
DEF MUSIC_OVERLAY_ADDRESS EQU $d000

MACRO note ; note[, length]: play a note
	db $80 | (\1)
	IF _NARG > 1
	db \2
	ENDC
ENDM

MACRO rest ; [length]: silence
	db $80
	IF _NARG > 0
	db \1
	ENDC
ENDM

; --- Flow ---

MACRO music_end ; stop the channel
	db $00
ENDM

MACRO music_jump ; label: go on at label
	db $01, HIGH(\1), LOW(\1)
ENDM

MACRO music_jump_ram ; label: music_jump inside the data that runs at MUSIC_OVERLAY_ADDRESS
	music_jump (\1) - MusicSequenceData + MUSIC_OVERLAY_ADDRESS
ENDM

MACRO jumpback ; label: go back up to 256 bytes; this is how songs loop
	db $02
	ASSERT @ - (\1) > 0 && @ - (\1) <= 256, "jumpback target is out of range"
	db LOW((\1) - @)
ENDM

MACRO callsub ; count, label: run a subroutine count times
	IF (\1) == 1
	db $26
	ELIF (\1) == 2
	db $27
	ELIF (\1) == 3
	db $31
	ELIF (\1) == 4
	db $28
	ELIF (\1) == 6
	db $29
	ELIF (\1) == 8
	db $2d
	ELIF (\1) == 16
	db $2f
	ELSE
	db $04, \1
	ENDC
	dw \2
ENDM

MACRO callsub_ram ; count, label: callsub inside the data that runs at MUSIC_OVERLAY_ADDRESS
	callsub \1, (\2) - MusicSequenceData + MUSIC_OVERLAY_ADDRESS
ENDM

MACRO endsub ; end of a subroutine: run it again or return
	db $05
ENDM

MACRO endsub_variable_length ; variable_length, then endsub
	db $32
ENDM

MACRO endsub_reset_note ; reset_note, then endsub
	db $39
ENDM

MACRO endsub_pan_center ; pan_center, then endsub
	db $3e
ENDM

MACRO endsub_transpose_reset ; transpose 0, then endsub
	db $48
ENDM

MACRO callsub_single ; label: run a subroutine once without the call stack; one level only
	db $49
	dw \1
ENDM

MACRO endsub_single ; return from callsub_single
	db $4a
ENDM

MACRO endsub_single_variable_length ; variable_length, then endsub_single
	db $4b
ENDM

MACRO endsub_single_reset_note ; reset_note, then endsub_single
	db $4c
ENDM

MACRO endsub_single_pan_center ; pan_center, then endsub_single
	db $4d
ENDM

MACRO endsub_single_transpose_reset ; transpose 0, then endsub_single
	db $4e
ENDM

MACRO loop1_begin ; passes: start of counted loop 1
	db $46, \1
ENDM

MACRO loop1_end ; end of counted loop 1
	db $47
ENDM

MACRO loop2_begin ; passes: start of counted loop 2
	db $51, \1
ENDM

MACRO loop2_end ; end of counted loop 2
	db $3a
ENDM

; --- Note length, pitch and tempo ---

MACRO fixed_length ; ticks: all following notes last this long and have no length byte
	IF (\1) == 1
	db $2c
	ELIF (\1) == 2
	db $2b
	ELIF (\1) == 4
	db $41
	ELIF (\1) == 6
	db $38
	ELIF (\1) == 8
	db $2e
	ELSE
	db $0a, \1
	ENDC
ENDM

MACRO variable_length ; every note has a length byte again
	db $0b
ENDM

MACRO transpose ; semitones: set the transposition of the channel
	IF (\1) == 0
	db $4f
	ELIF (\1) == 12
	db $50
	ELSE
	db $13, \1
	ENDC
ENDM

MACRO add_transpose ; semitones: change the transposition
	db $14, \1
ENDM

MACRO transpose_all ; semitones: set the transposition of all four channels
	db $15, \1
ENDM

MACRO transpose2 ; semitones: second transposition, added to the first
	db $45, \1
ENDM

MACRO set_tempo ; tempo: new tempo for all channels
	db $11, \1
ENDM

MACRO add_tempo ; change: change the tempo
	db $12, \1
ENDM

MACRO repeat_note ; note, count: play a note count times; without a fixed length, count length bytes follow
	db $44, $80 | (\1), \2
ENDM

MACRO reset_note ; variable_length and alternate_volumes_off
	db $43
ENDM

; --- Sound ---

MACRO instrument ; NRx1, NRx2, NRx4: duty and length counter; volume and envelope; $40 switches the length counter on
	db $03, \1, \2, \3
ENDM

MACRO duty_envelope ; NRx1, NRx2: instrument without the third value
	db $2a, \1, \2
ENDM

MACRO duty ; duty (0-2), NRx2: duty 12.5%, 25% or 50%, and volume and envelope
	ASSERT (\1) >= 0 && (\1) <= 2
	db $33 + (\1), \2
ENDM

MACRO set_duty ; NRx1: duty and length counter only
	db $40, \1
ENDM

MACRO envelope ; NRx2: volume and envelope only; on the wave channel $20, $40, $60 = 100%, 50%, 25%
	db $3f, \1
ENDM

MACRO volume ; volume (1-15): volume only, the envelope stays; also switches alternate_volumes off
	IF (\1) == 1
	db $17
	ELIF (\1) == 2
	db $18
	ELSE
	ASSERT (\1) >= 3 && (\1) <= 15
	db $16 + (\1)
	ENDC
ENDM

MACRO alternate_volumes ; pair: two volumes (one per hex digit) that take turns, note by note, low digit first
	IF (\1) == $5a
	db $3c
	ELIF (\1) == $48
	db $3d
	ELSE
	db $36, \1
	ENDC
ENDM

MACRO alternate_volumes_off ; back to one volume
	db $37
ENDM

MACRO load_wave ; number (0-8): copy one of the Waveforms to wave RAM
	db $3b, (\1) * 16
ENDM

MACRO sweep ; NR10: pitch sweep of pulse 1
	db $09, \1
ENDM

MACRO vibrato ; steps, period, delta: move the pitch by delta every period frames; the direction turns after every steps moves
	db $0c, \1, \2, \3
ENDM

MACRO vibrato_delayed ; steps, period, delta, delay: vibrato that begins after delay frames
	db $16, \1, \2, \3, \4
ENDM

MACRO vibrato_off ; stop the vibrato
	db $0d
ENDM

MACRO pitch_slide ; period, steps, delta, reversed, delay: wait delay frames, then steps times every period frames add delta to the pitch; the first `reversed` steps subtract it
	db $0e, \1, \2, \3, \4, \5
ENDM

MACRO pitch_slide_alt ; period, steps, delta, reversed, delay: the same as pitch_slide; both opcodes lead to SoundCmd_PitchSlide
	db $0f, \1, \2, \3, \4, \5
ENDM

MACRO pitch_slide_simple ; steps, delay, delta: pitch slide with a step on every frame
	db $10, \1, \2, \3
ENDM

MACRO pan_left ; left speaker only
	db $06
ENDM

MACRO pan_right ; right speaker only
	db $07
ENDM

MACRO pan_center ; both speakers
	db $08
ENDM

; ---------------------------------------------------------------------------
; Sound effects. Notes work as in music, but the commands are different and there
; are no loops or calls. A tick happens speed/256 times per frame.
; ---------------------------------------------------------------------------

MACRO sfx_header ; speed, NRx1, NRx2, flags: start of a sound effect; flags: bit 6 = length counter on, bits 0-5 = fixed note length (0 = a length byte per note)
	db \1, \2, \3, \4
ENDM

MACRO sfx_end ; end of the sound effect
	db $00
ENDM

MACRO sfx_instrument ; NRx1, NRx2, flags: the last three values of the header again
	db $02, \1, \2, \3
ENDM

MACRO sfx_vibrato ; steps, delta, delay, period: as vibrato, but the first moves go the opposite way (delta is negated)
	db $04, \1, \2, \3, \4
ENDM

MACRO sfx_pitch_slide ; delay, period - 1, steps, delta, reversed: as pitch_slide
	db $06, \1, \2, \3, \4, \5
ENDM

MACRO sfx_sweep ; NR10: pitch sweep of pulse 1
	db $08, \1
ENDM
