SECTION "Bank 01", ROMX[$4000], BANK[$01]

; bank number byte
Bank01Number:
	db BANK(@)

; Bank 1 entry 1: jump to StartSong (called by 00:39e7, A = song index)
StartSongEntry:
	jp StartSong

; Bank 1 entry 2: jump to UpdateSound (called by 00:39d6)
UpdateSoundEntry:
	jp UpdateSoundEngine
	jp SoundInit

; Start a sound effect on channel page B ($DB-$DE); A = 2*id-1 (0 stops); reads SfxPointers, sets speed then loads instrument
StartSfx:
	ld h, b
	ld l, $39
	ld [hl], a
	and a, $fe
	ld l, a
	ld h, $00
	ld de, SfxPointers
	add hl, de
	ld a, [hl+]
	ld d, [hl]
	ld e, a
	ld h, b
	ld a, $db
	sub a, h
	jr nz, .l4022
	ldh [$ff10], a
.l4022:
	xor a, a
	ld l, $42
	ld [hl], a
	ld l, $48
	ld [hl], a
	ld l, $3a
	ld a, [de]
	inc de
	ld [hl], a
	jp SfxCmd_SetInstrument

; Advance the sound effect overlay of channel page H by one update: tempo, commands, notes, slide, vibrato
UpdateSfxChannel:
	ld l, $3a
	ld a, [hl+]
	add a, [hl]
	ld [hl+], a
	jr nc, SfxUpdateSlide
	dec [hl]
	ret nz
	ld l, $40
	ld a, [hl+]
	ld d, [hl]
	ld e, a
	ld a, [de]
	inc de
	ld [hl], d
	dec l
	ld [hl], e
	cp a, $80
	jr c, SfxDispatchCommand
	and a, $7f
	jr z, SfxNoteStarted
	add a, a
	add a, $01
	ld e, a
	adc a, $46
	sub a, e
	ld d, a
	ld a, [de]
	ld l, $4f
	ld [hl+], a
	inc de
	ld a, [hl]
	and a, $40
	ld [hl], a
	ld a, [de]
	or a, [hl]
	ld [hl], a
	ld l, $3f
	ld a, [hl]

; SFX note common tail: set volume, vibrato half count, note length, retrigger flags
SfxNoteStarted:
	ld l, $3e
	ld [hl], a
	ld l, $48
	ld a, [hl+]
	srl a
	adc a, $00
	ld [hl], a
	ld l, $3d
	ld a, [hl]
	and a, a
	jr nz, .l407e
	ld l, $40
	ld a, [hl+]
	ld d, [hl]
	ld e, a
	ld a, [de]
	inc de
	ld [hl], d
	dec l
	ld [hl], e
.l407e:
	ld l, $3c
	ld [hl], a
	ld l, $56
	ld [hl], $80
	ld l, $51
	ld [hl], $0f

; Copy SFX duty/envelope/frequency into the channel register shadow
SfxWriteShadow:
	ld l, $3e
	ld c, [hl]
	ld l, $4d
	jp WriteChannelShadow

; SFX command: push handler from SfxCommandPointers (opcode is already an even offset) and return into it
SfxDispatchCommand:
	add a, $00
	ld e, a
	ld d, $48
	ld a, [de]
	ld c, a
	inc e
	ld a, [de]
	ld b, a
	push bc
	ld l, $40
	ld a, [hl+]
	ld e, a
	ld d, [hl]
	ret

; Per-update pitch slide of a sound effect
SfxUpdateSlide:
	ld l, $42
	ld a, [hl]
	and a, a
	jr z, SfxUpdateVibrato
	ld l, $45
	ld a, [hl]
	and a, a
	jr z, .l40b1
	dec [hl]
	jr nz, SfxUpdateVibrato
.l40b1:
	ld l, $46
	dec [hl]
	jr nz, SfxUpdateVibrato
	ld l, $42
	ld a, [hl]
	ld l, $46
	ld [hl], a
	ld l, $47
	dec [hl]
	jr nz, .l40c5
	ld l, $42
	ld [hl], $00
.l40c5:
	ld l, $44
	ld a, [hl-]
	and a, a
	ld a, [hl+]
	jr z, .l40cf
	dec [hl]
	cpl
	inc a
.l40cf:
	ld e, a
	add a, a
	sbc a, a
	ld d, a
	ld l, $4f
	ld a, [hl]
	add a, e
	ld [hl+], a
	ld a, [hl]
	adc a, d
	and a, $07
	ld [hl], a
	ld l, $51
	ld a, [hl]
	or a, $0c
	ld [hl], a

; Per-update vibrato of a sound effect
SfxUpdateVibrato:
	ld l, $48
	ld a, [hl]
	and a, a
	jp z, SfxWriteShadow
	ld l, $4b
	dec [hl]
	jp nz, SfxWriteShadow
	inc l
	ld a, [hl-]
	ld [hl-], a
	ld a, [hl]
	add a, a
	sbc a, a
	ld b, a
	ld a, [hl]
	ld l, $4f
	add a, [hl]
	ld [hl+], a
	ld a, [hl]
	adc a, b
	ld [hl], a
	ld l, $51
	ld a, [hl]
	or a, $0c
	ld [hl], a
	ld l, $49
	dec [hl]
	jp nz, SfxWriteShadow
	dec l
	ld a, [hl+]
	ld [hl+], a
	xor a, a
	sub a, [hl]
	ld [hl], a
	jp SfxWriteShadow

; SFX command 00: clear the active flag and silence the channel
SfxCmd_End:
	ld l, $39
	ld [hl], $00
	jp SilenceChannel

; SFX command 02: duty/sweep byte, envelope, length-enable bit 6 + fixed note length bits 0-5 (also run on the SFX header)
SfxCmd_SetInstrument:
	ld l, $4d
	ld a, [de]
	ld [hl+], a
	inc de
	ld a, [de]
	ld [hl], a
	and a, $f0
	ld l, $3f
	ld [hl], a
	inc de
	ld l, $50
	ld a, [de]
	and a, $40
	ld [hl], a
	ld l, $3d
	ld a, [de]
	and a, $3f
	ld [hl], a

; Store the SFX stream pointer and make the next command run at the current tempo phase
SfxContinue:
	inc de
	ld l, $40
	ld [hl], e
	inc l
	ld [hl], d
	ld l, $3c
	ld a, $01
	ld [hl-], a
	ld a, [hl-]
	sub a, [hl]
	inc l
	ld [hl], a
	ret

; SFX command 06: delay, period, steps, delta, number of steps played negated
SfxCmd_PitchSlide:
	ld a, [de]
	inc de
	ld l, $45
	ld [hl], a
	ld a, [de]
	inc de
	inc a
	ld l, $42
	ld [hl], a
	ld l, $46
	ld [hl+], a
	ld a, [de]
	inc de
	ld [hl], a
	ld a, [de]
	inc de
	ld l, $43
	ld [hl+], a
	ld a, [de]
	ld [hl], a
	jr SfxContinue
	ld l, $48
	ld a, [de]
	inc de
	ld [hl+], a
	srl a
	ld [hl+], a
	ld a, [de]
	inc de
	cpl
	inc a
	ld [hl+], a
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, [de]
	ld [hl], a
	jr SfxContinue
	ld a, [de]
	ldh [$ff10], a
	jr SfxContinue

; Load tempo and four channel pointers of song A; reset all music channel state
StartSong:
	ld c, a
	xor a, a
	ld b, a
	ld hl, SongTempos
	add hl, bc
	ld [wMusicSweep], a
	ld [wMusicTempoPhase], a
	ld a, [hl]
	ld [wMusicTempo], a
	ld l, c
	ld h, $00
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, SongChannelPointers
	add hl, bc
	ld e, l
	ld d, h
	ld h, $db

; Per-channel init loop of StartSong
StartSongChannelLoop:
	ld l, $21
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, [de]
	inc de
	ld [hl+], a
	xor a, a
	ld l, $5a
	ld [hl-], a
	ld [hl-], a
	ld [hl-], a
	ld [hl], a
	ld l, $27
	ld [hl], a
	ld l, $29
	ld [hl], a
	ld l, $2c
	ld [hl], a
	ld l, $28
	ld [hl], a
	ld l, $1e
	ld [hl], a
	inc a
	ld l, $1f
	ld [hl], a
	ld l, $20
	ld [hl], a
	inc h
	ld a, h
	cp a, $df
	jr c, StartSongChannelLoop
	ret

; Per-update driver: advance tempo, run music and SFX for 4 channels, flush register shadows to the APU
UpdateSoundEngine:
	ld hl, wMusicTempo
	ld a, [hl-]
	add a, [hl]
	ld [hl+], a
	inc hl
	rra
	ld [hl], a
	ld h, $db

; Run music then SFX of each channel page $DB-$DE
UpdateSoundChannelLoop:
	ld l, $1f
	ld a, [hl]
	and a, a
	call nz, UpdateMusicChannel
	ld l, $39
	ld a, [hl]
	and a, a
	call nz, UpdateSfxChannel
	inc h
	ld a, h
	cp a, $df
	jr nz, UpdateSoundChannelLoop
	ld de, $ff11
	ld h, $db

; Write dirty NRx1-NRx4 shadows of each channel (bits 0-3 of the dirty flags)
FlushSoundRegisters:
	ld l, $51
	ld c, [hl]
	ld [hl], $00
	inc l
	rr c
	jr nc, .l41f2
	ld a, [hl]
	ld [de], a
.l41f2:
	inc e
	inc l
	rr c
	jr nc, .l41fa
	ld a, [hl]
	ld [de], a
.l41fa:
	inc e
	inc l
	rr c
	jr nc, .l4202
	ld a, [hl]
	ld [de], a
.l4202:
	inc e
	inc l
	rr c
	jr nc, .l420d
	ld a, [hl+]
	or a, [hl]
	ld [hl], $00
	ld [de], a
.l420d:
	inc e
	inc e
	inc h
	ld a, h
	cp a, $df
	jr c, FlushSoundRegisters
	ld a, [wSoundCh1SfxActive]
	and a, a
	ret nz
	ld a, [wMusicSweep]
	ldh [$ff10], a
	ret

; On a tempo tick count down the current note and read the music stream; otherwise only run slide/vibrato
UpdateMusicChannel:
	ld a, [wMusicTickFlag]
	cp a, $80
	jp c, UpdateMusicEffects
	ld l, $20
	dec [hl]
	ret nz
	ld l, $2c
	ld [hl], $00
	ld l, $59
	ld a, [hl-]
	or a, a
	jr z, ReadMusicStream
	ld a, [hl+]
	dec [hl]
	jr PlayMusicNote

; Load the music stream pointer and start parsing
ReadMusicStream:
	ld l, $21
	ld e, [hl]
	inc l
	ld d, [hl]

; Dispatch opcodes < $80 through SoundCommandPointers until a note or rest is found
MusicCommandLoop:
	ld a, [de]
	inc de
	cp a, $80
	jr nc, MusicNoteOrRest
	ld b, h
	add a, a
	add a, $0a
	ld l, a
	ld h, $48
	ld a, [hl+]
	ld h, [hl]
	ld l, a
	call CallHL
	jr MusicCommandLoop

; jp hl
CallHL:
	jp hl

; $80 = rest, $81-$FF = note
MusicNoteOrRest:
	jr z, PlayMusicRest
.l4257:
	ld l, $21
	ld [hl], e
	inc l
	ld [hl], d

; Apply both transposes, look up the frequency, select volume (alternating pair if set)
PlayMusicNote:
	ld l, $5a
	add a, [hl]
	ld l, $28
	add a, [hl]
	add a, a
	add a, $01
	ld c, a
	adc a, $46
	sub a, c
	ld b, a
	ld a, [bc]
	ld l, $25
	ld [hl+], a
	inc bc
	ld a, [hl]
	and a, $40
	ld [hl], a
	ld a, [bc]
	or a, [hl]
	ld [hl], a
	ld l, $57
	ld a, [hl]
	swap a
	jr z, .l4285
	ld [hl], a
	ld l, $2a
	and a, $f0
	ld [hl+], a
	jr .l4288
.l4285:
	ld l, $2b
	ld a, [hl-]
.l4288:
	ld [hl], a

; Write shadow if no SFX is active, then load note length (fixed or next stream byte)
SetNoteLength:
	ld l, $39
	ld a, [hl]
	and a, a
	call z, TriggerMusicNote
	ld l, $32
	ld a, [hl]
	srl a
	adc a, $00
	ld l, $36
	ld [hl], a
	ld l, $27
	ld a, [hl]
	and a, a
	jr nz, .l42aa
	ld l, $21
	ld e, [hl]
	inc l
	ld d, [hl]
	ld a, [de]
	inc de
	ld [hl], d
	dec l
	ld [hl], e
.l42aa:
	ld l, $20
	ld [hl], a
	ret

; Rest: volume 0
PlayMusicRest:
	ld l, $57
	ld a, [hl]
	swap a
	ld [hl], a
	ld l, $2a
	ld [hl], $00
	ld l, $21
	ld [hl], e
	inc l
	ld [hl], d
	jr SetNoteLength

; Per-update pitch slide of the music voice
UpdateMusicSlide:
	ld l, $2c
	ld a, [hl]
	and a, a
	ret z
	ld c, l
	ld l, $2f
	ld a, [hl]
	and a, a
	jr z, .l42cd
	dec [hl]
	ret nz
.l42cd:
	inc l
	dec [hl]
	ret nz
	ld b, h
	ld a, [bc]
	ld [hl+], a
	dec [hl]
	jr nz, .l42d8
	xor a, a
	ld [bc], a
.l42d8:
	ld c, $ff
	ld l, $2e
	ld a, [hl]
	and a, a
	jr z, .l42e6
	dec [hl]
	dec l
	xor a, a
	sub a, [hl]
	jr .l42e8
.l42e6:
	dec l
	ld a, [hl]
.l42e8:
	bit 7, a
	jr nz, .l42ed
	inc c
.l42ed:
	ld l, $25
	add a, [hl]
	ld [hl+], a
	ld a, [hl]
	adc a, c
	and a, $07
	ld [hl], a
	ld l, $51
	set 2, [hl]
	set 3, [hl]
	ret

; Per-update vibrato of the music voice
UpdateMusicVibrato:
	ld l, $32
	ld a, [hl+]
	and a, a
	ret z
	dec [hl]
	ret nz
	inc l
	ld a, [hl-]
	ld [hl+], a
	inc l
	ld a, [hl]
	add a, a
	sbc a, a
	ld b, a
	ld a, [hl]
	ld l, $25
	add a, [hl]
	ld [hl+], a
	ld a, [hl]
	adc a, b
	ld [hl], a
	ld l, $51
	set 2, [hl]
	set 3, [hl]
	ld l, $36
	dec [hl]
	ret nz
	ld d, h
	ld e, $32
	ld a, [de]
	ld [hl-], a
	xor a, a
	sub a, [hl]
	ld [hl], a
	ret

; Between ticks: slide + vibrato, then refresh shadow unless an SFX owns the channel
UpdateMusicEffects:
	call UpdateMusicSlide
	call UpdateMusicVibrato
	ld l, $39
	ld a, [hl]
	and a, a
	jr z, MusicWriteShadow
	ret

; Set trigger bit and mark all 4 registers dirty
TriggerMusicNote:
	ld l, $56
	ld [hl], $80
	ld l, $51
	ld [hl], $0f

; Copy music duty/volume/frequency into the register shadow
MusicWriteShadow:
	ld l, $2a
	ld c, [hl]
	ld l, $23

; Copy 4 bytes at HL to the shadow at $52, merging volume C (envelope direction cleared when volume is 0)
WriteChannelShadow:
	ld d, h
	ld e, $52
	ld a, [hl+]
	ld [de], a
	inc e
	ld b, $0f
	ld a, c
	and a, a
	jr nz, .l434f
	res 3, b
.l434f:
	ld a, [hl+]
	and a, b
	or a, c
	ld [de], a
	inc e
	ld a, [hl+]
	ld [de], a
	inc e
	ld a, [hl+]
	ld [de], a
	ret

; Music command $09 (args: v): NR10 value used while channel 1 has no SFX; not used by any song
SoundCmd_SetSweep:
	ld h, b
	ld a, [de]
	ld [wMusicSweep], a
	inc de
	ret

; Music command $0e (args: period steps delta neg delay): pitch slide; the first neg steps go the opposite way
SoundCmd_PitchSlide:
	ld h, b
	ld a, [de]
	ld l, $2c
	ld [hl], a
	ld l, $30
	ld [hl+], a
	inc de
	ld a, [de]
	ld [hl], a
	inc de
	ld a, [de]
	ld l, $2d
	ld [hl+], a
	inc de
	ld a, [de]
	ld [hl+], a
	inc de
	ld a, [de]
	ld [hl], a
	inc de
	ret

; Music command $10 (args: steps delay delta): pitch slide with period 1 and no reversed steps; not used by any song
SoundCmd_PitchSlideSimple:
	ld h, b
	ld l, $31
	ld a, [de]
	inc de
	ld [hl-], a
	ld [hl], $01
	dec l
	ld a, [de]
	inc de
	ld [hl-], a
	xor a, a
	ld [hl-], a
	ld a, [de]
	inc de
	ld [hl-], a
	ld [hl], $01
	ret

; Music command $3b (args: ofs): load wave RAM from Waveforms+ofs
SoundCmd_LoadWave:
	push bc
	ld a, [de]
	call LoadWaveform
	pop hl
	inc de
	ret

; Music command $06 (args: -): route channel to left only; not used by any song
SoundCmd_PanLeft:
	call GetChannelPanMask
	and a, $f0

; rNR51 = (rNR51 & B) | A
SetPanning:
	ld c, a
	ldh a, [rNR51]
	and a, b
	or a, c
	ldh [rNR51], a
	ret

; Music command $07 (args: -): route channel to right only; not used by any song
SoundCmd_PanRight:
	call GetChannelPanMask
	and a, $0f
	jr SetPanning

; Music command $08 (args: -): route channel to both sides; not used by any song
SoundCmd_PanCenter:
	call GetChannelPanMask
	jr SetPanning

; B = rNR51 mask that clears this channel, A = the channel's two enable bits
GetChannelPanMask:
	ld h, b
	ld a, h
	sub a, $db
	add a, $bd
	ld c, a
	adc a, $43
	sub a, c
	ld b, a
	ld a, [bc]
	ld b, a
	cpl
	ret

; 4 bytes: rNR51 AND mask per channel ($ee,$dd,$bb,$77)
ChannelPanMasks:
	db $ee, $dd, $bb, $77

; Music command $00 (args: -): stop the channel
SoundCmd_End:
	ld h, b
	ld l, $1f
	ld [hl], $00
	pop af
	ld l, $21
	ld [hl], e
	inc l
	ld [hl], d

; Volume 0, trigger, mark all registers dirty
SilenceChannel:
	ld l, $53
	ld [hl], $00
	ld l, $56
	ld [hl], $80
	ld l, $51
	ld [hl], $0f
	ret

; Music command $01 (args: hi lo): jump (big-endian pointer)
SoundCmd_Jump:
	ld h, d
	ld l, e
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld h, b
	ret

; Music command $02 (args: ofs): jump backwards: operand address + ofs - $100
SoundCmd_JumpBack:
	ld h, b
	ld a, [de]
	add a, e
	ld e, a
	ld a, $ff
	adc a, d
	ld d, a
	ret

; Music command $35 (args: env): duty 50% and envelope
SoundCmd_Duty2:
	ld a, $80
	jr SetDutyAndEnvelope

; Music command $34 (args: env): duty 25% and envelope
SoundCmd_Duty1:
	ld a, $40
	jr SetDutyAndEnvelope

; Music command $33 (args: env): duty 12.5% and envelope
SoundCmd_Duty0:
	xor a, a

; Shared tail of the duty+envelope commands (duty in A)
SetDutyAndEnvelope:
	ld h, b
	ld l, $23
	ld [hl+], a
	ld a, [de]
	inc de
	ld [hl], a
	and a, $f0
	ld l, $2b
	ld [hl], a
	ret

; Music command $3f (args: env): envelope only
SoundCmd_SetEnvelope:
	ld h, b
	ld l, $24
	ld a, [de]
	inc de
	ld [hl], a
	and a, $f0
	ld l, $2b
	ld [hl], a
	ret

; Music command $40 (args: duty): NRx1 only; not used by any song
SoundCmd_SetDuty:
	ld h, b
	ld l, $23
	ld a, [de]
	ld [hl], a
	inc de
	ret

; Music command $03 (args: duty env ctrl): duty, envelope, length-enable bit 6
SoundCmd_SetInstrument:
	ld h, b
	ld l, $23
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, [de]
	ld [hl], a
	and a, $f0
	ld l, $2b
	ld [hl], a
	inc de
	ld l, $26
	ld a, [de]
	and a, $40
	ld [hl], a
	inc de
	ret

; Music command $2a (args: duty env): duty and envelope; not used by any song
SoundCmd_SetDutyEnvelope:
	ld h, b
	ld l, $23
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, [de]
	inc de
	ld [hl], a
	and a, $f0
	ld l, $2b
	ld [hl], a
	ret

; Music command $26 (args: lo hi): call once
SoundCmd_Call1:
	ld c, $01
	jr CallSubroutineCTimes

; Music command $27 (args: lo hi): call 2 times
SoundCmd_Call2:
	ld c, $02
	jr CallSubroutineCTimes

; Music command $31 (args: lo hi): call 3 times
SoundCmd_Call3:
	ld c, $03
	jr CallSubroutineCTimes

; Music command $28 (args: lo hi): call 4 times
SoundCmd_Call4:
	ld c, $04
	jr CallSubroutineCTimes

; Music command $29 (args: lo hi): call 6 times
SoundCmd_Call6:
	ld c, $06
	jr CallSubroutineCTimes

; Music command $2d (args: lo hi): call 8 times
SoundCmd_Call8:
	ld c, $08
	jr CallSubroutineCTimes

; Music command $2f (args: lo hi): call 16 times
SoundCmd_Call16:
	ld c, $10
	jr CallSubroutineCTimes

; Music command $04 (args: n lo hi): call subroutine n times
SoundCmd_CallN:
	ld a, [de]
	inc de
	ld c, a

; Push a 5-byte call frame (count, return pointer, target) and jump to the target
CallSubroutineCTimes:
	ld h, b
	ld l, $1e
	ld a, [hl]
	add a, $05
	ld [hl], a
	ld l, a
	ld [hl], c
	inc l
	ld a, [de]
	inc de
	ld [hl], e
	inc l
	ld [hl], d
	inc l
	ld c, a
	ld [hl+], a
	ld a, [de]
	ld [hl], a
	ld d, a
	ld e, c
	ret

; Music command $49 (args: lo hi): call without using the stack (one level); not used by any song
SoundCmd_CallSingle:
	ld h, b
	ld a, [de]
	inc de
	ld c, a
	ld a, [de]
	inc de
	ld l, $61
	ld [hl], e
	inc l
	ld [hl], d
	ld d, a
	ld e, c
	ret

; Music command $4e (args: -): 4f + 4a; not used by any song
SoundCmd_TransposeResetReturnSingle:
	ld h, b
	ld l, $28
	ld [hl], $00
	ld l, $61
	ld e, [hl]
	inc l
	ld d, [hl]
	ret

; Music command $4d (args: -): 08 + 4a; not used by any song
SoundCmd_PanCenterReturnSingle:
	call GetChannelPanMask
	ld c, a
	ldh a, [rNR51]
	and a, b
	or a, c
	ldh [rNR51], a
	ld l, $61
	ld e, [hl]
	inc l
	ld d, [hl]
	ret

; Music command $4c (args: -): 43 + 4a; not used by any song
SoundCmd_ResetNoteReturnSingle:
	ld h, b
	ld l, $57
	ld [hl], $00

; Music command $4b (args: -): 0b + 4a; not used by any song
SoundCmd_VariableLengthReturnSingle:
	ld h, b
	ld l, $27
	ld [hl], $00

; Music command $4a (args: -): return from 49; not used by any song
SoundCmd_ReturnSingle:
	ld h, b
	ld l, $61
	ld e, [hl]
	inc l
	ld d, [hl]
	ret

; Music command $48 (args: -): 4f + return; not used by any song
SoundCmd_TransposeResetReturn:
	ld h, b
	ld l, $28
	ld [hl], $00
	jr ReturnFromSubroutine

; Music command $3e (args: -): 08 + return; not used by any song
SoundCmd_PanCenterReturn:
	call GetChannelPanMask
	ld c, a
	ldh a, [rNR51]
	and a, b
	or a, c
	ldh [rNR51], a
	jr ReturnFromSubroutine

; Music command $39 (args: -): cancel volume pair and fixed length, return; not used by any song
SoundCmd_ResetNoteReturn:
	ld h, b
	ld l, $57
	ld [hl], $00

; Music command $32 (args: -): 0b + return; not used by any song
SoundCmd_VariableLengthReturn:
	ld h, b
	ld l, $27
	ld [hl], $00

; Music command $05 (args: -): end of subroutine: repeat or return
SoundCmd_Return:
	ld h, b

; Decrement frame count: repeat the target or pop back to the caller
ReturnFromSubroutine:
	ld l, $1e
	ld l, [hl]
	dec [hl]
	jr z, .l44d2
	inc l
	inc l
	inc l
	ld e, [hl]
	inc l
	ld d, [hl]
	ret
.l44d2:
	inc l
	ld e, [hl]
	inc l
	ld d, [hl]
	inc de
	ld l, $1e
	ld a, [hl]
	sub a, $05
	ld [hl], a
	ret

; Music command $2c (args: -): fixed length 1; not used by any song
SoundCmd_FixedLength1:
	ld a, $01
	jr SetFixedNoteLength

; Music command $2b (args: -): fixed length 2
SoundCmd_FixedLength2:
	ld a, $02
	jr SetFixedNoteLength

; Music command $38 (args: -): fixed length 6
SoundCmd_FixedLength6:
	ld a, $06
	jr SetFixedNoteLength

; Music command $2e (args: -): fixed length 8
SoundCmd_FixedLength8:
	ld a, $08
	jr SetFixedNoteLength

; Music command $41 (args: -): fixed length 4
SoundCmd_FixedLength4:
	ld a, $04
	jr SetFixedNoteLength

; Music command $0a (args: n): every following note lasts n ticks, no length bytes
SoundCmd_FixedLength:
	ld a, [de]
	inc de

; Shared tail of the fixed-note-length commands
SetFixedNoteLength:
	ld h, b
	ld l, $27
	ld [hl], a
	ret

; Music command $43 (args: -): cancel volume pair and fixed length; not used by any song
SoundCmd_ResetNote:
	ld h, b
	ld l, $57
	ld [hl], $00
	ld l, $27
	ld [hl], $00
	ret

; Music command $0b (args: -): back to a length byte per note
SoundCmd_VariableLength:
	ld h, b
	ld l, $27
	ld [hl], $00
	ret

; Music command $16 (args: steps period delta delay): vibrato with an initial delay
SoundCmd_DelayedVibrato:
	call SoundCmd_Vibrato
	ld a, [de]
	inc de
	ld [bc], a
	ld l, $33
	ld [hl], a
	ret

; Music command $0c (args: steps period delta): start vibrato; not used by any song
SoundCmd_Vibrato:
	ld h, b
	ld l, $32
	ld a, [de]
	ld [hl+], a
	ld c, $36
	srl a
	adc a, $00
	ld [bc], a
	inc c
	inc de
	ld a, [de]
	ld [hl+], a
	ld [hl+], a
	ld [bc], a
	inc de
	ld a, [de]
	ld [hl], a
	ld l, $38
	ld [hl], a
	inc de
	ret

; Music command $0d (args: -): stop vibrato
SoundCmd_VibratoOff:
	ld h, b
	ld l, $32
	ld [hl], $00
	ret

; Music command $45 (args: n): second transpose, added to the first; not used by any song
SoundCmd_SetTranspose2:
	ld h, b
	ld a, [de]
	ld l, $5a
	ld [hl], a
	inc de
	ret

; Music command $51 (args: n): start of loop 2, n passes; not used by any song
SoundCmd_BeginLoop2:
	ld l, $5e
	jr BeginLoop

; Music command $46 (args: n): start of loop 1, n passes; not used by any song
SoundCmd_BeginLoop1:
	ld l, $5b

; Shared tail: store loop count and loop start pointer
BeginLoop:
	ld h, b
	ld a, [de]
	inc de
	ld [hl+], a
	ld [hl], e
	inc l
	ld [hl], d
	ret

; Music command $3a (args: -): end of loop 2; not used by any song
SoundCmd_EndLoop2:
	ld l, $5e
	jr EndLoop

; Music command $47 (args: -): end of loop 1; not used by any song
SoundCmd_EndLoop1:
	ld l, $5b

; Shared tail: decrement loop count and jump back unless it reached 0
EndLoop:
	ld h, b
	dec [hl]
	ret z
	inc l
	ld e, [hl]
	inc l
	ld d, [hl]
	ret

; Music command $44 (args: note n): play the note n times (lengths follow unless fixed); not used by any song
SoundCmd_RepeatNote:
	ld h, b
	ld a, [de]
	inc de
	ld l, $58
	ld [hl+], a
	ld a, [de]
	inc de
	dec a
	ld [hl-], a
	ld a, [hl+]
	pop bc
	jp MusicNoteOrRest.l4257

; Music command $3d (args: -): volume pair $48; not used by any song
SoundCmd_AlternateVolumes48:
	ld a, $48
	jr SetAlternatingVolumes

; Music command $3c (args: -): volume pair $5a; not used by any song
SoundCmd_AlternateVolumes5A:
	ld a, $5a
	jr SetAlternatingVolumes

; Music command $36 (args: pair): volume pair swapped on every note or rest; not used by any song
SoundCmd_AlternateVolumes:
	ld a, [de]
	inc de

; Shared tail: volume pair whose nibbles are swapped on every note or rest
SetAlternatingVolumes:
	ld h, b
	ld l, $57
	ld [hl], a
	ld l, $2b
	swap a
	and a, $f0
	ld [hl], a
	ret

; Music command $17 (args: -): volume 1; not used by any song
SoundCmd_Volume1:
	ld a, $10
	jr SetMusicVolume

; Music command $19 (args: -): volume 3
SoundCmd_Volume3:
	ld a, $30
	jr SetMusicVolume

; Music command $1a (args: -): volume 4
SoundCmd_Volume4:
	ld a, $40
	jr SetMusicVolume

; Music command $1b (args: -): volume 5
SoundCmd_Volume5:
	ld a, $50
	jr SetMusicVolume

; Music command $1c (args: -): volume 6
SoundCmd_Volume6:
	ld a, $60
	jr SetMusicVolume

; Music command $1d (args: -): volume 7
SoundCmd_Volume7:
	ld a, $70
	jr SetMusicVolume

; Music command $1e (args: -): volume 8; not used by any song
SoundCmd_Volume8:
	ld a, $80
	jr SetMusicVolume

; Music command $1f (args: -): volume 9; not used by any song
SoundCmd_Volume9:
	ld a, $90
	jr SetMusicVolume

; Music command $20 (args: -): volume 10; not used by any song
SoundCmd_VolumeA:
	ld a, $a0
	jr SetMusicVolume

; Music command $21 (args: -): volume 11; not used by any song
SoundCmd_VolumeB:
	ld a, $b0
	jr SetMusicVolume

; Music command $22 (args: -): volume 12; not used by any song
SoundCmd_VolumeC:
	ld a, $c0
	jr SetMusicVolume

; Music command $23 (args: -): volume 13; not used by any song
SoundCmd_VolumeD:
	ld a, $d0
	jr SetMusicVolume

; Music command $24 (args: -): volume 14; not used by any song
SoundCmd_VolumeE:
	ld a, $e0
	jr SetMusicVolume

; Music command $25 (args: -): volume 15; not used by any song
SoundCmd_VolumeF:
	ld a, $f0
	jr SetMusicVolume

; Music command $18 (args: -): volume 2
SoundCmd_Volume2:
	ld a, $20

; Shared tail of the fixed volume commands; also cancels the alternating pair
SetMusicVolume:
	ld h, b
	ld l, $2b
	ld [hl], a
	ld l, $57
	ld [hl], $00
	ret

; Music command $37 (args: -): cancel volume pair; not used by any song
SoundCmd_AlternateVolumesOff:
	ld h, b
	ld l, $57
	ld [hl], $00
	ret

; Music command $11 (args: t): set tempo; not used by any song
SoundCmd_SetTempo:
	ld h, b
	ld a, [de]
	ld [wMusicTempo], a
	inc de
	ret

; Music command $12 (args: n): add to tempo; not used by any song
SoundCmd_AddTempo:
	ld h, b
	ld a, [wMusicTempo]
	ld c, a
	ld a, [de]
	add a, c
	ld [wMusicTempo], a
	inc de
	ret

; Music command $4f (args: -): transpose 0
SoundCmd_TransposeReset:
	ld h, b
	ld l, $28
	ld [hl], $00
	ret

; Music command $50 (args: -): transpose +12
SoundCmd_TransposeOctave:
	ld h, b
	ld l, $28
	ld [hl], $0c
	ret

; Music command $13 (args: n): set transpose
SoundCmd_SetTranspose:
	ld h, b
	ld a, [de]
	ld l, $28
	ld [hl], a
	inc de
	ret

; Music command $14 (args: n): add to transpose
SoundCmd_AddTranspose:
	ld h, b
	ld l, $28
	ld a, [de]
	add a, [hl]
	ld [hl], a
	inc de
	ret

; Music command $15 (args: n): set transpose of all 4 channels; not used by any song
SoundCmd_SetTransposeAll:
	ld h, b
	ld a, [de]
	ld b, $db
	ld c, $28
	ld [bc], a
	inc b
	ld [bc], a
	inc b
	ld [bc], a
	inc b
	ld [bc], a
	inc de
	ret

; 80 little-endian words indexed by note: 0 unused, 1-60 = pitch values for NRx3/NRx4 ($002d-$07bd), 61-64 zero, 65-79 = NR43 noise settings for drum notes
NoteFrequencies:
	db $00, $00, $2d, $00, $9c, $00, $04, $01, $68, $01, $c0, $01, $1c, $02, $70, $02
	db $c1, $02, $0c, $03, $54, $03, $95, $03, $d4, $03, $14, $04, $4c, $04, $82, $04
	db $b4, $04, $e4, $04, $0d, $05, $3a, $05, $62, $05, $87, $05, $ab, $05, $cd, $05
	db $ec, $05, $0a, $06, $26, $06, $41, $06, $59, $06, $72, $06, $87, $06, $9c, $06
	db $b1, $06, $c4, $06, $d6, $06, $e6, $06, $f6, $06, $05, $07, $13, $07, $20, $07
	db $2d, $07, $39, $07, $44, $07, $4f, $07, $59, $07, $62, $07, $6b, $07, $73, $07
	db $7b, $07, $82, $07, $8a, $07, $90, $07, $97, $07, $9c, $07, $a2, $07, $a7, $07
	db $ac, $07, $b1, $07, $b5, $07, $b9, $07, $bd, $07, $00, $00, $00, $00, $00, $00
	db $00, $00, $01, $00, $05, $00, $11, $00, $11, $00, $51, $00, $51, $00, $60, $00
	db $60, $00, $61, $00, $70, $00, $62, $00, $79, $00, $7a, $00, $6e, $00, $7d, $00

; Unreferenced: clears NR52/NR51/NR10, NR30=$80, NR50=$FF, then falls into LoadWaveform with offset $10; only reached from the unused jump at 01:4007
SoundInit:
	xor a, a
	ldh [rNR52], a
	ldh [rNR51], a
	ldh [$ff10], a
	ld a, $80
	ldh [$ff1a], a
	ld a, $ff
	ldh [rNR50], a
	ld a, $10

; Copy 16 bytes from Waveforms+A to wave RAM with the wave DAC off
LoadWaveform:
	ld l, a
	xor a, a
	ld h, a
	ld bc, Waveforms
	add hl, bc
	ld bc, $ff30
	ldh [$ff1a], a
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	ld a, $80
	ldh [$ff1a], a
	ret

; 9 waveforms x 16 bytes (32 4-bit samples); selected by byte offset. Songs only load offsets $10,$20,$30,$60
Waveforms:
	db $01, $23, $45, $67, $89, $ab, $cd, $ef, $fe, $dc, $ba, $98, $76, $54, $32, $10
	db $02, $46, $8a, $ce, $ec, $a8, $64, $20, $02, $46, $8a, $ce, $ec, $a8, $64, $20
	db $00, $00, $00, $00, $00, $00, $00, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $00, $00, $00, $00, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $ff, $ff, $ff, $ff
	db $00, $00, $ff, $ff, $00, $00, $ff, $ff, $00, $00, $ff, $ff, $00, $00, $ff, $ff
	db $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
	db $00, $11, $22, $33, $44, $55, $66, $77, $88, $99, $aa, $bb, $cc, $dd, $ee, $ff
	db $ff, $ee, $dd, $cc, $bb, $aa, $99, $88, $77, $66, $55, $44, $33, $22, $11, $00
	db $ff, $00, $ee, $11, $dd, $22, $cc, $33, $bb, $44, $aa, $55, $99, $66, $88, $77

; sound effect stream with no entry in SfxPointers
UnusedSfx_4782:
	db $80, $80, $f4, $80, $d7, $01, $d8, $01, $d9, $01, $00

; sound effect stream with no entry in SfxPointers
UnusedSfx_478D:
	db $80, $80, $b4, $80, $d5, $01, $d6, $01, $00

; sound effect stream with no entry in SfxPointers
UnusedSfx_4796:
	db $80, $80, $68, $80, $e0, $03, $00

; sound effect stream with no entry in SfxPointers
UnusedSfx_479D:
	db $60, $00, $f0, $80, $90, $01, $94, $01, $98, $01, $9c, $01, $00

; sound effect stream with no entry in SfxPointers
UnusedSfx_47AA:
	db $80, $80, $d1, $80, $d5, $02, $00

; sound effect stream with no entry in SfxPointers
UnusedSfx_47B1:
	db $80, $80, $b1, $80, $d5, $04, $00

; sound effect stream with no entry in SfxPointers
UnusedSfx_47B8:
	db $ff, $80, $f0, $80, $98, $01, $88, $01, $90, $01, $80, $01, $00

; sound effect stream with no entry in SfxPointers
UnusedSfx_47C5:
	db $90, $00, $f0, $80, $e0, $02, $d0, $02, $e0, $02, $00

; sound effect stream with no entry in SfxPointers (its End byte is the shared one at 01:47e2)
UnusedSfx_47D0:
	db $80, $00, $f0, $80, $90, $03, $80, $01, $8c, $03, $80, $01, $88, $03, $80, $01
	db $84, $03

; single End command; all 4 channels of the silent songs $00,$01,$0a,$17,$18 point here
MusicSilence:
	db $00

; zero padding so the command table starts at $4800 (its low byte is the opcode)
SfxCommandTablePadding:
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

; 5 little-endian handler pointers, SFX opcodes 00,02,04,06,08 (opcode = byte offset)
SfxCommandPointers:
	db $14, $41, $1b, $41, $5e, $41, $44, $41, $72, $41

; 82 little-endian handler pointers, music opcodes $00-$51 (entries $30 and $42 are null)
SoundCommandPointers:
	dw SoundCmd_End
	dw SoundCmd_Jump
	dw SoundCmd_JumpBack
	dw SoundCmd_SetInstrument
	dw SoundCmd_CallN
	dw SoundCmd_Return
	dw SoundCmd_PanLeft
	dw SoundCmd_PanRight
	dw SoundCmd_PanCenter
	dw SoundCmd_SetSweep
	dw SoundCmd_FixedLength
	dw SoundCmd_VariableLength
	dw SoundCmd_Vibrato
	dw SoundCmd_VibratoOff
	dw SoundCmd_PitchSlide
	dw SoundCmd_PitchSlide
	dw SoundCmd_PitchSlideSimple
	dw SoundCmd_SetTempo
	dw SoundCmd_AddTempo
	dw SoundCmd_SetTranspose
	dw SoundCmd_AddTranspose
	dw SoundCmd_SetTransposeAll
	dw SoundCmd_DelayedVibrato
	dw SoundCmd_Volume1
	dw SoundCmd_Volume2
	dw SoundCmd_Volume3
	dw SoundCmd_Volume4
	dw SoundCmd_Volume5
	dw SoundCmd_Volume6
	dw SoundCmd_Volume7
	dw SoundCmd_Volume8
	dw SoundCmd_Volume9
	dw SoundCmd_VolumeA
	dw SoundCmd_VolumeB
	dw SoundCmd_VolumeC
	dw SoundCmd_VolumeD
	dw SoundCmd_VolumeE
	dw SoundCmd_VolumeF
	dw SoundCmd_Call1
	dw SoundCmd_Call2
	dw SoundCmd_Call4
	dw SoundCmd_Call6
	dw SoundCmd_SetDutyEnvelope
	dw SoundCmd_FixedLength2
	dw SoundCmd_FixedLength1
	dw SoundCmd_Call8
	dw SoundCmd_FixedLength8
	dw SoundCmd_Call16
	dw 0
	dw SoundCmd_Call3
	dw SoundCmd_VariableLengthReturn
	dw SoundCmd_Duty0
	dw SoundCmd_Duty1
	dw SoundCmd_Duty2
	dw SoundCmd_AlternateVolumes
	dw SoundCmd_AlternateVolumesOff
	dw SoundCmd_FixedLength6
	dw SoundCmd_ResetNoteReturn
	dw SoundCmd_EndLoop2
	dw SoundCmd_LoadWave
	dw SoundCmd_AlternateVolumes5A
	dw SoundCmd_AlternateVolumes48
	dw SoundCmd_PanCenterReturn
	dw SoundCmd_SetEnvelope
	dw SoundCmd_SetDuty
	dw SoundCmd_FixedLength4
	dw 0
	dw SoundCmd_ResetNote
	dw SoundCmd_RepeatNote
	dw SoundCmd_SetTranspose2
	dw SoundCmd_BeginLoop1
	dw SoundCmd_EndLoop1
	dw SoundCmd_TransposeResetReturn
	dw SoundCmd_CallSingle
	dw SoundCmd_ReturnSingle
	dw SoundCmd_VariableLengthReturnSingle
	dw SoundCmd_ResetNoteReturnSingle
	dw SoundCmd_PanCenterReturnSingle
	dw SoundCmd_TransposeResetReturnSingle
	dw SoundCmd_TransposeReset
	dw SoundCmd_TransposeOctave
	dw SoundCmd_BeginLoop2

; 41 little-endian pointers, SFX ids $01-$29 (index = id-1)
SfxPointers:
	baserom $0052

; SFX id $29: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_29:
	baserom $000d

; SFX id $28: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_28:
	baserom $0017

; SFX id $27: speed, duty, envelope, ctrl, then commands/notes
Sfx_27:
	baserom $0009

; SFX id $26: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_26:
	baserom $0015

; SFX id $25: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_25:
	baserom $001f

; SFX id $24: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_24:
	baserom $001b

; SFX id $23: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_23:
	baserom $001b

; SFX id $22: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_22:
	baserom $000f

; SFX id $21: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_21:
	baserom $000d

; SFX id $20: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_20:
	baserom $001f

; SFX id $1f: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1F:
	baserom $001f

; SFX id $1e: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1E:
	baserom $00f5

; SFX id $1d: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1D:
	baserom $000f

; SFX id $1c: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1C:
	baserom $000d

; SFX id $1b: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1B:
	baserom $000f

; SFX id $1a: speed, duty, envelope, ctrl, then commands/notes
Sfx_1A:
	baserom $000d

; SFX id $19: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_19:
	baserom $0015

; SFX id $18: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_18:
	baserom $0019

; SFX id $17: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_17:
	baserom $0013

; SFX id $16: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_16:
	baserom $0007

; SFX id $15: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_15:
	baserom $000d

; SFX id $14: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_14:
	baserom $0015

; SFX id $13: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_13:
	baserom $0007

; SFX id $12: speed, duty, envelope, ctrl, then commands/notes
Sfx_12:
	baserom $0007

; SFX id $11: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_11:
	baserom $001d

; SFX id $10: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_10:
	baserom $000d

; SFX id $0f: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0F:
	baserom $000d

; SFX id $0e: speed, duty, envelope, ctrl, then commands/notes
Sfx_0E:
	baserom $0027

; SFX id $0d: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0D:
	baserom $0013

; SFX id $0c: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0C:
	baserom $0013

; SFX id $0b: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0B:
	baserom $0013

; SFX id $0a: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0A:
	baserom $000c

; SFX id $09: speed, duty, envelope, ctrl, then commands/notes
Sfx_09:
	baserom $001d

; SFX id $08: speed, duty, envelope, ctrl, then commands/notes
Sfx_08:
	baserom $0039

; SFX id $07: speed, duty, envelope, ctrl, then commands/notes
Sfx_07:
	baserom $001d

; SFX id $06: speed, duty, envelope, ctrl, then commands/notes
Sfx_06:
	baserom $0012

; SFX id $05: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_05:
	baserom $000d

; SFX id $04: speed, duty, envelope, ctrl, then commands/notes
Sfx_04:
	baserom $0011

; SFX id $03: speed, duty, envelope, ctrl, then commands/notes
Sfx_03:
	baserom $0011

; SFX id $02: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_02:
	baserom $0077

; SFX id $01: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_01:
	baserom $000d

; 43 bytes, tempo per song $00-$2a; song $2f reads past the end (01:4da0)
SongTempos:
	baserom $002b

; 48 songs x 4 little-endian channel stream pointers (pulse 1, pulse 2, wave, noise). $2b-$2e are null, $2f repeats $1b
SongChannelPointers:
	baserom $0180

; music subroutine
MusicSub_4F1C:
	baserom $0003

; music stream, song $0b channel 2 (Riverbank Riot, Surface Tension, Black Ice Blitz)
Music0B_Ch2:
	baserom $000c

; music stream, song $1f channel 2 (song $0b entered after its intro)
Music1F_Ch2:
	baserom $005d

; music subroutine
MusicSub_4F88:
	baserom $000b

; music subroutine
MusicSub_4F93:
	baserom $000e

; music subroutine
MusicSub_4FA1:
	baserom $0044

; music stream, song $0b channel 1 (Riverbank Riot, Surface Tension, Black Ice Blitz)
Music0B_Ch1:
	baserom $0006

; music stream, song $1f channel 1 (song $0b entered after its intro)
Music1F_Ch1:
	baserom $00ad

; music subroutine
MusicSub_5098:
	baserom $0075

; music subroutine
MusicSub_510D:
	baserom $0007

; music subroutine
MusicSub_5114:
	baserom $000f

; music subroutine
MusicSub_5123:
	baserom $0010

; music subroutine
MusicSub_5133:
	baserom $0008

; music subroutine
MusicSub_513B:
	baserom $0003

; music subroutine
MusicSub_513E:
	baserom $0003

; music subroutine
MusicSub_5141:
	baserom $0003

; music subroutine
MusicSub_5144:
	baserom $0003

; music subroutine
MusicSub_5147:
	baserom $0003

; music subroutine
MusicSub_514A:
	baserom $0003

; music stream, song $0b channel 3 (Riverbank Riot, Surface Tension, Black Ice Blitz)
Music0B_Ch3:
	baserom $000c

; music stream, song $1f channel 3 (song $0b entered after its intro)
Music1F_Ch3:
	baserom $00da

; music subroutine
MusicSub_5233:
	baserom $000e

; music subroutine
MusicSub_5241:
	baserom $0038

; music subroutine
MusicSub_5279:
	baserom $0002

; music subroutine
MusicSub_527B:
	baserom $0002

; music subroutine
MusicSub_527D:
	baserom $0005

; music subroutine
MusicSub_5282:
	baserom $0012

; music stream, song $0b channel 4 (Riverbank Riot, Surface Tension, Black Ice Blitz)
Music0B_Ch4:
	baserom $000f

; music stream, song $1f channel 4 (song $0b entered after its intro)
Music1F_Ch4:
	baserom $0005

; music subroutine
MusicSub_52A8:
	baserom $0008

; music subroutine
MusicSub_52B0:
	baserom $000d

; music subroutine
MusicSub_52BD:
	baserom $000e

; music subroutine
MusicSub_52CB:
	baserom $000b

; music subroutine
MusicSub_52D6:
	baserom $0004

; music subroutine
MusicSub_52DA:
	baserom $0003

; music subroutine
MusicSub_52DD:
	baserom $0003

; music stream, song $11 channel 1 (Seabed Shanty, Coral Quarrel, Deep Reef Grief)
Music11_Ch1:
	baserom $000a

; music stream, song $25 channel 1 (song $11 entered after its intro)
Music25_Ch1:
	baserom $0054

; music subroutine
MusicSub_533E:
	baserom $0068

; music subroutine
MusicSub_53A6:
	baserom $000e

; music subroutine
MusicSub_53B4:
	baserom $0009

; music subroutine
MusicSub_53BD:
	baserom $000c

; music subroutine
MusicSub_53C9:
	baserom $001b

; music subroutine
MusicSub_53E4:
	baserom $000a

; music subroutine
MusicSub_53EE:
	baserom $0003

; music subroutine
MusicSub_53F1:
	baserom $0016

; music subroutine
MusicSub_5407:
	baserom $0085

; music subroutine
MusicSub_548C:
	baserom $0003

; music stream, song $11 channel 2 (Seabed Shanty, Coral Quarrel, Deep Reef Grief)
Music11_Ch2:
	baserom $000a

; music stream, song $25 channel 2 (song $11 entered after its intro)
Music25_Ch2:
	baserom $0026

; music subroutine
MusicSub_54BF:
	baserom $0014

; music subroutine
MusicSub_54D3:
	baserom $0013

; music subroutine
MusicSub_54E6:
	baserom $0005

; music subroutine
MusicSub_54EB:
	baserom $0020

; music subroutine
MusicSub_550B:
	baserom $000b

; music subroutine
MusicSub_5516:
	baserom $0010

; music subroutine
MusicSub_5526:
	baserom $0011

; music subroutine
MusicSub_5537:
	baserom $000f

; music subroutine
MusicSub_5546:
	baserom $0005

; music stream, song $11 channel 3 (Seabed Shanty, Coral Quarrel, Deep Reef Grief)
Music11_Ch3:
	baserom $0004

; music stream, song $25 channel 3 (song $11 entered after its intro)
Music25_Ch3:
	baserom $001f

; music subroutine
MusicSub_556E:
	baserom $0029

; music subroutine
MusicSub_5597:
	baserom $0008

; music subroutine
MusicSub_559F:
	baserom $000b

; music subroutine
MusicSub_55AA:
	baserom $0030

; music subroutine
MusicSub_55DA:
	baserom $0020

; music subroutine
MusicSub_55FA:
	baserom $000c

; music subroutine
MusicSub_5606:
	baserom $000e

; music stream, song $11 channel 4 (Seabed Shanty, Coral Quarrel, Deep Reef Grief); song $25 channel 4 (song $11 entered after its intro)
Music11_Ch4:
	baserom $0006

; music subroutine
MusicSub_561A:
	baserom $0013

; music subroutine
MusicSub_562D:
	baserom $0010

; music subroutine
MusicSub_563D:
	baserom $0009

; music stream, song $19 channel 1 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch1:
	baserom $0014

; music subroutine
MusicSub_565A:
	baserom $000f

; music subroutine
MusicSub_5669:
	baserom $0003

; music subroutine
MusicSub_566C:
	baserom $000b

; music stream, song $19 channel 2 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch2:
	baserom $0019

; music subroutine
MusicSub_5690:
	baserom $0003

; music stream, song $19 channel 3 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch3:
	baserom $0028

; music stream, song $19 channel 4 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch4:
	baserom $0026

; music subroutine
MusicSub_56E1:
	baserom $000a

; music subroutine
MusicSub_56EB:
	baserom $0008

; music subroutine
MusicSub_56F3:
	baserom $0008

; music subroutine
MusicSub_56FB:
	baserom $0006

; music subroutine
MusicSub_5701:
	baserom $0005

; music subroutine
MusicSub_5706:
	baserom $0005

; music subroutine
MusicSub_570B:
	baserom $0004

; music stream, song $03 channel 1 (file select (02:7ce2))
Music03_Ch1:
	baserom $0065

; music subroutine
MusicSub_5774:
	baserom $000f

; music subroutine
MusicSub_5783:
	baserom $0008

; music subroutine
MusicSub_578B:
	baserom $000b

; music subroutine
MusicSub_5796:
	baserom $0012

; music stream, song $03 channel 2 (file select (02:7ce2))
Music03_Ch2:
	baserom $0010

; music subroutine
MusicSub_57B8:
	baserom $001d

; music subroutine
MusicSub_57D5:
	baserom $0015

; music stream, song $03 channel 3 (file select (02:7ce2))
Music03_Ch3:
	baserom $0016

; music subroutine
MusicSub_5800:
	baserom $000f

; music subroutine
MusicSub_580F:
	baserom $000f

; music subroutine
MusicSub_581E:
	baserom $0038

; music stream, song $03 channel 4 (file select (02:7ce2))
Music03_Ch4:
	baserom $002e

; music subroutine
MusicSub_5884:
	baserom $001e

; music subroutine
MusicSub_58A2:
	baserom $000c

; music subroutine data never reached from any song
UnusedMusic_58AE:
	baserom $0018

; music subroutine
MusicSub_58C6:
	baserom $0007

; music stream, song $05 channel 1 (shop (02:6ef3, 02:7f6f))
Music05_Ch1:
	baserom $000d

; music subroutine
MusicSub_58DA:
	baserom $0011

; music subroutine
MusicSub_58EB:
	baserom $000d

; music subroutine
MusicSub_58F8:
	baserom $000e

; music subroutine
MusicSub_5906:
	baserom $008c

; music subroutine
MusicSub_5992:
	baserom $0005

; music stream, song $05 channel 2 (shop (02:6ef3, 02:7f6f))
Music05_Ch2:
	baserom $000d

; music stream, song $05 channel 3 (shop (02:6ef3, 02:7f6f))
Music05_Ch3:
	baserom $004a

; music subroutine
MusicSub_59EE:
	baserom $0005

; music subroutine
MusicSub_59F3:
	baserom $000f

; music stream, song $05 channel 4 (shop (02:6ef3, 02:7f6f))
Music05_Ch4:
	baserom $000b

; music subroutine
MusicSub_5A0D:
	baserom $000c

; music subroutine
MusicSub_5A19:
	baserom $0016

; music subroutine
MusicSub_5A2F:
	baserom $0023

; music subroutine
MusicSub_5A52:
	baserom $0004

; music stream, song $02 channel 1 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch1:
	baserom $0006

; music subroutine
MusicSub_5A5C:
	baserom $010a

; music stream, song $02 channel 2 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch2:
	baserom $0008

; music stream, song $02 channel 3 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch3:
	baserom $000d

; music subroutine data never reached from any song
UnusedMusic_5B7B:
	baserom $000b

; music subroutine
MusicSub_5B86:
	baserom $0062

; music subroutine
MusicSub_5BE8:
	baserom $000f

; music subroutine
MusicSub_5BF7:
	baserom $000b

; music subroutine
MusicSub_5C02:
	baserom $0015

; music stream, song $02 channel 4 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch4:
	baserom $001b

; music subroutine data never reached from any song
UnusedMusic_5C32:
	baserom $0016

; music subroutine
MusicSub_5C48:
	baserom $000d

; music subroutine
MusicSub_5C55:
	baserom $0004

; music subroutine
MusicSub_5C59:
	baserom $000c

; music stream, song $0c channel 1 (Polar Pitfalls, Tundra Blunda, Red Wharf)
Music0C_Ch1:
	baserom $0004

; music stream, song $20 channel 1 (song $0c entered after its intro)
Music20_Ch1:
	baserom $0094

; music subroutine
MusicSub_5CFD:
	baserom $0018

; music subroutine
MusicSub_5D15:
	baserom $0009

; music subroutine
MusicSub_5D1E:
	baserom $0010

; music subroutine
MusicSub_5D2E:
	baserom $000d

; music subroutine
MusicSub_5D3B:
	baserom $0014

; music subroutine
MusicSub_5D4F:
	baserom $0015

; music subroutine
MusicSub_5D64:
	baserom $000d

; music subroutine
MusicSub_5D71:
	baserom $0005

; music subroutine
MusicSub_5D76:
	baserom $0010

; music subroutine
MusicSub_5D86:
	baserom $000b

; music subroutine
MusicSub_5D91:
	baserom $0009

; music subroutine
MusicSub_5D9A:
	baserom $0009

; music stream, song $0c channel 2 (Polar Pitfalls, Tundra Blunda, Red Wharf)
Music0C_Ch2:
	baserom $0005

; music stream, song $20 channel 2 (song $0c entered after its intro)
Music20_Ch2:
	baserom $004b

; music subroutine
MusicSub_5DF3:
	baserom $0015

; music subroutine
MusicSub_5E08:
	baserom $0007

; music stream, song $0c channel 3 (Polar Pitfalls, Tundra Blunda, Red Wharf)
Music0C_Ch3:
	baserom $0008

; music stream, song $20 channel 3 (song $0c entered after its intro)
Music20_Ch3:
	baserom $0026

; music subroutine
MusicSub_5E3D:
	baserom $001b

; music subroutine
MusicSub_5E58:
	baserom $0011

; music subroutine
MusicSub_5E69:
	baserom $0008

; music subroutine
MusicSub_5E71:
	baserom $000f

; music subroutine
MusicSub_5E80:
	baserom $0034

; music subroutine
MusicSub_5EB4:
	baserom $0016

; music subroutine
MusicSub_5ECA:
	baserom $0020

; music subroutine
MusicSub_5EEA:
	baserom $000b

; music subroutine
MusicSub_5EF5:
	baserom $0012

; music subroutine
MusicSub_5F07:
	baserom $0008

; music subroutine
MusicSub_5F0F:
	baserom $0014

; music subroutine
MusicSub_5F23:
	baserom $0007

; music stream, song $0c channel 4 (Polar Pitfalls, Tundra Blunda, Red Wharf); song $20 channel 4 (song $0c entered after its intro)
Music0C_Ch4:
	baserom $0005

; music subroutine
MusicSub_5F2F:
	baserom $0015

; music subroutine
MusicSub_5F44:
	baserom $001b

; music subroutine
MusicSub_5F5F:
	baserom $0003

; music subroutine
MusicSub_5F62:
	baserom $0007

; music subroutine
MusicSub_5F69:
	baserom $0004

; music stream, song $04 channel 1 (world map (02:5bd6))
Music04_Ch1:
	baserom $0038

; music subroutine
MusicSub_5FA5:
	baserom $0002

; music subroutine
MusicSub_5FA7:
	baserom $0004

; music subroutine
MusicSub_5FAB:
	baserom $0007

; music subroutine
MusicSub_5FB2:
	baserom $001b

; music subroutine
MusicSub_5FCD:
	baserom $0007

; music subroutine
MusicSub_5FD4:
	baserom $0007

; music subroutine
MusicSub_5FDB:
	baserom $000e

; music stream, song $04 channel 2 (world map (02:5bd6))
Music04_Ch2:
	baserom $0025

; music subroutine
MusicSub_600E:
	baserom $0003

; music subroutine
MusicSub_6011:
	baserom $0007

; music subroutine
MusicSub_6018:
	baserom $0002

; music subroutine
MusicSub_601A:
	baserom $0004

; music subroutine
MusicSub_601E:
	baserom $0009

; music subroutine
MusicSub_6027:
	baserom $0016

; music stream, song $04 channel 3 (world map (02:5bd6))
Music04_Ch3:
	baserom $002a

; music subroutine
MusicSub_6067:
	baserom $0009

; music subroutine
MusicSub_6070:
	baserom $000a

; music subroutine
MusicSub_607A:
	baserom $001f

; music stream, song $04 channel 4 (world map (02:5bd6))
Music04_Ch4:
	baserom $000b

; music subroutine
MusicSub_60A4:
	baserom $001c

; music subroutine
MusicSub_60C0:
	baserom $0007

; music subroutine
MusicSub_60C7:
	baserom $0023

; music subroutine
MusicSub_60EA:
	baserom $000b

; music subroutine
MusicSub_60F5:
	baserom $000a

; music subroutine
MusicSub_60FF:
	baserom $000d

; music stream, song $1c channel 1 (save screen / Wrinkly (02:6d62))
Music1C_Ch1:
	baserom $0012

; music subroutine
MusicSub_611E:
	baserom $001d

; music stream, song $1c channel 2 (save screen / Wrinkly (02:6d62))
Music1C_Ch2:
	baserom $0012

; music subroutine
MusicSub_614D:
	baserom $001d

; music stream, song $1c channel 3 (save screen / Wrinkly (02:6d62))
Music1C_Ch3:
	baserom $001e

; music subroutine
MusicSub_6188:
	baserom $000f

; music subroutine
MusicSub_6197:
	baserom $0009

; music subroutine
MusicSub_61A0:
	baserom $0008

; music stream, song $1c channel 4 (save screen / Wrinkly (02:6d62))
Music1C_Ch4:
	baserom $0005

; music subroutine
MusicSub_61AD:
	baserom $000c

; music stream, song $0d channel 1 (Ugly Ducting, Whiplash Dash, Barbos Bastion, Bleak Magic)
Music0D_Ch1:
	baserom $0004

; music stream, song $21 channel 1 (song $0d entered after its intro)
Music21_Ch1:
	baserom $003a

; music subroutine
MusicSub_61F7:
	baserom $000a

; music subroutine
MusicSub_6201:
	baserom $0004

; music subroutine
MusicSub_6205:
	baserom $0005

; music subroutine
MusicSub_620A:
	baserom $0005

; music subroutine
MusicSub_620F:
	baserom $0002

; music subroutine
MusicSub_6211:
	baserom $0007

; music subroutine
MusicSub_6218:
	baserom $0008

; music subroutine
MusicSub_6220:
	baserom $000d

; music subroutine
MusicSub_622D:
	baserom $0010

; music subroutine
MusicSub_623D:
	baserom $0009

; music subroutine
MusicSub_6246:
	baserom $0014

; music stream, song $0d channel 2 (Ugly Ducting, Whiplash Dash, Barbos Bastion, Bleak Magic)
Music0D_Ch2:
	baserom $0003

; music stream, song $21 channel 2 (song $0d entered after its intro)
Music21_Ch2:
	baserom $0047

; music subroutine
MusicSub_62A4:
	baserom $0013

; music stream, song $0d channel 3 (Ugly Ducting, Whiplash Dash, Barbos Bastion, Bleak Magic)
Music0D_Ch3:
	baserom $000c

; music stream, song $21 channel 3 (song $0d entered after its intro)
Music21_Ch3:
	baserom $001d

; music subroutine
MusicSub_62E0:
	baserom $0006

; music subroutine
MusicSub_62E6:
	baserom $000f

; music subroutine
MusicSub_62F5:
	baserom $002f

; music subroutine
MusicSub_6324:
	baserom $000f

; music subroutine
MusicSub_6333:
	baserom $0014

; music stream, song $0d channel 4 (Ugly Ducting, Whiplash Dash, Barbos Bastion, Bleak Magic); song $21 channel 4 (song $0d entered after its intro)
Music0D_Ch4:
	baserom $001a

; music subroutine
MusicSub_6361:
	baserom $0003

; music subroutine
MusicSub_6364:
	baserom $0006

; music stream, song $0e channel 2 (Simian Shimmy, Vertigo Verge, Rockface Chase)
Music0E_Ch2:
	baserom $0004

; music stream, song $22 channel 2 (song $0e entered after its intro)
Music22_Ch2:
	baserom $0026

; music subroutine
MusicSub_6394:
	baserom $0013

; music subroutine
MusicSub_63A7:
	baserom $001e

; music subroutine
MusicSub_63C5:
	baserom $0005

; music subroutine
MusicSub_63CA:
	baserom $0008

; music subroutine
MusicSub_63D2:
	baserom $0005

; music subroutine
MusicSub_63D7:
	baserom $0011

; music subroutine
MusicSub_63E8:
	baserom $000d

; music subroutine
MusicSub_63F5:
	baserom $0011

; music stream, song $0e channel 1 (Simian Shimmy, Vertigo Verge, Rockface Chase)
Music0E_Ch1:
	baserom $0003

; music stream, song $22 channel 1 (song $0e entered after its intro)
Music22_Ch1:
	baserom $004b

; music subroutine
MusicSub_6454:
	baserom $0005

; music stream, song $0e channel 3 (Simian Shimmy, Vertigo Verge, Rockface Chase)
Music0E_Ch3:
	baserom $0008

; music stream, song $22 channel 3 (song $0e entered after its intro)
Music22_Ch3:
	baserom $0009

; music subroutine
MusicSub_646A:
	baserom $000f

; music stream, song $0e channel 4 (Simian Shimmy, Vertigo Verge, Rockface Chase)
Music0E_Ch4:
	baserom $0004

; music stream, song $22 channel 4 (song $0e entered after its intro)
Music22_Ch4:
	baserom $0010

; music subroutine
MusicSub_648D:
	baserom $000c

; music subroutine
MusicSub_6499:
	baserom $0012

; music subroutine
MusicSub_64AB:
	baserom $000f

; music subroutine
MusicSub_64BA:
	baserom $0008

; music subroutine
MusicSub_64C2:
	baserom $0008

; music subroutine
MusicSub_64CA:
	baserom $000e

; music subroutine
MusicSub_64D8:
	baserom $0004

; music subroutine
MusicSub_64DC:
	baserom $0005

; music subroutine
MusicSub_64E1:
	baserom $0009

; music stream, song $0f channel 1 (Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music0F_Ch1:
	baserom $0005

; music stream, song $23 channel 1 (song $0f entered after its intro)
Music23_Ch1:
	baserom $0051

; music subroutine
MusicSub_6540:
	baserom $0025

; music subroutine
MusicSub_6565:
	baserom $0024

; music subroutine
MusicSub_6589:
	baserom $0001

; music subroutine
MusicSub_658A:
	baserom $0007

; music subroutine
MusicSub_6591:
	baserom $0005

; music stream, song $0f channel 2 (Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music0F_Ch2:
	baserom $0005

; music stream, song $23 channel 2 (song $0f entered after its intro)
Music23_Ch2:
	baserom $0037

; music subroutine
MusicSub_65D2:
	baserom $000b

; music subroutine
MusicSub_65DD:
	baserom $0009

; music subroutine
MusicSub_65E6:
	baserom $000f

; music stream, song $0f channel 3 (Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music0F_Ch3:
	baserom $000b

; music stream, song $23 channel 3 (song $0f entered after its intro)
Music23_Ch3:
	baserom $0024

; music subroutine
MusicSub_6624:
	baserom $000f

; music subroutine
MusicSub_6633:
	baserom $000b

; music subroutine
MusicSub_663E:
	baserom $0004

; music subroutine
MusicSub_6642:
	baserom $0025

; music subroutine
MusicSub_6667:
	baserom $0012

; music subroutine
MusicSub_6679:
	baserom $0007

; music subroutine
MusicSub_6680:
	baserom $0007

; music stream, song $0f channel 4 (Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music0F_Ch4:
	baserom $0004

; music stream, song $23 channel 4 (song $0f entered after its intro)
Music23_Ch4:
	baserom $0037

; music subroutine
MusicSub_66C2:
	baserom $000d

; music subroutine
MusicSub_66CF:
	baserom $000b

; music subroutine
MusicSub_66DA:
	baserom $000c

; music subroutine
MusicSub_66E6:
	baserom $0005

; music subroutine
MusicSub_66EB:
	baserom $0005

; music subroutine data never reached from any song
UnusedMusic_66F0:
	baserom $000a

; music subroutine
MusicSub_66FA:
	baserom $000e

; music subroutine
MusicSub_6708:
	baserom $0013

; music stream, song $10 channel 1 (Ford Knocks, Jetty Jitters, Minky Mischief)
Music10_Ch1:
	baserom $0004

; music stream, song $24 channel 1 (song $10 entered after its intro)
Music24_Ch1:
	baserom $0044

; music subroutine
MusicSub_6763:
	baserom $001d

; music subroutine
MusicSub_6780:
	baserom $0022

; music subroutine
MusicSub_67A2:
	baserom $0003

; music subroutine
MusicSub_67A5:
	baserom $0016

; music stream, song $10 channel 2 (Ford Knocks, Jetty Jitters, Minky Mischief)
Music10_Ch2:
	baserom $0007

; music stream, song $24 channel 2 (song $10 entered after its intro)
Music24_Ch2:
	baserom $0049

; music subroutine
MusicSub_680B:
	baserom $0006

; music subroutine
MusicSub_6811:
	baserom $0009

; music subroutine
MusicSub_681A:
	baserom $0006

; music subroutine
MusicSub_6820:
	baserom $0006

; music subroutine
MusicSub_6826:
	baserom $0009

; music subroutine
MusicSub_682F:
	baserom $0009

; music subroutine
MusicSub_6838:
	baserom $0007

; music subroutine
MusicSub_683F:
	baserom $0007

; music subroutine
MusicSub_6846:
	baserom $000e

; music stream, song $10 channel 3 (Ford Knocks, Jetty Jitters, Minky Mischief)
Music10_Ch3:
	baserom $0002

; music stream, song $24 channel 3 (song $10 entered after its intro)
Music24_Ch3:
	baserom $0036

; music subroutine
MusicSub_688C:
	baserom $0003

; music subroutine
MusicSub_688F:
	baserom $0013

; music stream, song $10 channel 4 (Ford Knocks, Jetty Jitters, Minky Mischief)
Music10_Ch4:
	baserom $0014

; music stream, song $24 channel 4 (song $10 entered after its intro)
Music24_Ch4:
	baserom $0007

; music subroutine
MusicSub_68BD:
	baserom $0004

; music subroutine
MusicSub_68C1:
	baserom $0027

; music stream, song $12 channel 1 (Total Rekoil, K.Rool Duel)
Music12_Ch1:
	baserom $000e

; music stream, song $26 channel 1 (song $12 entered after its intro)
Music26_Ch1:
	baserom $005f

; music subroutine
MusicSub_6955:
	baserom $0002

; music subroutine
MusicSub_6957:
	baserom $0008

; music subroutine
MusicSub_695F:
	baserom $0011

; music subroutine
MusicSub_6970:
	baserom $001c

; music subroutine
MusicSub_698C:
	baserom $0026

; music subroutine
MusicSub_69B2:
	baserom $0026

; music subroutine
MusicSub_69D8:
	baserom $0004

; music subroutine
MusicSub_69DC:
	baserom $0004

; music subroutine
MusicSub_69E0:
	baserom $0004

; music subroutine
MusicSub_69E4:
	baserom $0004

; music subroutine
MusicSub_69E8:
	baserom $0004

; music subroutine
MusicSub_69EC:
	baserom $000a

; music subroutine
MusicSub_69F6:
	baserom $000a

; music subroutine
MusicSub_6A00:
	baserom $001a

; music subroutine
MusicSub_6A1A:
	baserom $0006

; music subroutine
MusicSub_6A20:
	baserom $000f

; music stream, song $12 channel 2 (Total Rekoil, K.Rool Duel)
Music12_Ch2:
	baserom $0006

; music stream, song $26 channel 2 (song $12 entered after its intro)
Music26_Ch2:
	baserom $0048

; music subroutine
MusicSub_6A7D:
	baserom $0007

; music subroutine
MusicSub_6A84:
	baserom $0007

; music stream, song $12 channel 3 (Total Rekoil, K.Rool Duel)
Music12_Ch3:
	baserom $0006

; music stream, song $26 channel 3 (song $12 entered after its intro)
Music26_Ch3:
	baserom $002f

; music subroutine
MusicSub_6AC0:
	baserom $0013

; music subroutine
MusicSub_6AD3:
	baserom $000c

; music subroutine
MusicSub_6ADF:
	baserom $000e

; music stream, song $12 channel 4 (Total Rekoil, K.Rool Duel)
Music12_Ch4:
	baserom $0013

; music stream, song $26 channel 4 (song $12 entered after its intro)
Music26_Ch4:
	baserom $0004

; music subroutine
MusicSub_6B04:
	baserom $0002

; music subroutine
MusicSub_6B06:
	baserom $0006

; music stream, song $1e channel 1 (game over (03:7662))
Music1E_Ch1:
	baserom $0006

; music subroutine
MusicSub_6B12:
	baserom $0034

; music stream, song $1e channel 2 (game over (03:7662))
Music1E_Ch2:
	baserom $0008

; music stream, song $1e channel 3 (game over (03:7662))
Music1E_Ch3:
	baserom $000c

; music stream, song $1e channel 4 (game over (03:7662))
Music1E_Ch4:
	baserom $0001

; music stream, song $1a channel 1 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch1:
	baserom $002e

; music stream, song $1a channel 2 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch2:
	baserom $0009

; music stream, song $1a channel 3 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch3:
	baserom $000d

; music subroutine
MusicSub_6B9F:
	baserom $0025

; music stream, song $1a channel 4 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch4:
	baserom $0028

; music stream, song $08 channel 1 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch1:
	baserom $000c

; music subroutine
MusicSub_6BF8:
	baserom $0011

; music stream, song $08 channel 2 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch2:
	baserom $0012

; music subroutine
MusicSub_6C1B:
	baserom $0003

; music stream, song $08 channel 3 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch3:
	baserom $001c

; music stream, song $08 channel 4 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch4:
	baserom $002b

; music stream, song $09 channel 1 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch1:
	baserom $0007

; music subroutine
MusicSub_6C6C:
	baserom $0013

; music stream, song $09 channel 2 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch2:
	baserom $0009

; music stream, song $09 channel 3 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch3:
	baserom $0013

; music stream, song $09 channel 4 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch4:
	baserom $0014

; music stream, song $1d channel 1 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch1:
	baserom $0058

; music subroutine
MusicSub_6D07:
	baserom $004b

; music subroutine
MusicSub_6D52:
	baserom $0008

; music subroutine
MusicSub_6D5A:
	baserom $000f

; music subroutine
MusicSub_6D69:
	baserom $000d

; music stream, song $1d channel 2 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch2:
	baserom $002c

; music subroutine
MusicSub_6DA2:
	baserom $000d

; music subroutine
MusicSub_6DAF:
	baserom $0008

; music subroutine
MusicSub_6DB7:
	baserom $000a

; music subroutine
MusicSub_6DC1:
	baserom $0003

; music subroutine
MusicSub_6DC4:
	baserom $0007

; music subroutine
MusicSub_6DCB:
	baserom $0005

; music subroutine
MusicSub_6DD0:
	baserom $000b

; music stream, song $1d channel 3 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch3:
	baserom $0028

; music subroutine
MusicSub_6E03:
	baserom $0007

; music subroutine
MusicSub_6E0A:
	baserom $0012

; music subroutine
MusicSub_6E1C:
	baserom $0017

; music stream, song $1d channel 4 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch4:
	baserom $000a

; music subroutine
MusicSub_6E3D:
	baserom $0005

; music subroutine
MusicSub_6E42:
	baserom $0008

; music stream, song $1b channel 1 (Koco Channel, Redwood Rampage, Clifftop Critters, Karbine Kaos, Arich Attack, K.Rools Last Stand)
Music1B_Ch1:
	baserom $003a

; music subroutine
MusicSub_6E84:
	baserom $001f

; music subroutine
MusicSub_6EA3:
	baserom $0008

; music subroutine
MusicSub_6EAB:
	baserom $0003

; music subroutine
MusicSub_6EAE:
	baserom $000d

; music subroutine
MusicSub_6EBB:
	baserom $000e

; music subroutine
MusicSub_6EC9:
	baserom $000d

; music subroutine
MusicSub_6ED6:
	baserom $0020

; music subroutine
MusicSub_6EF6:
	baserom $0007

; music subroutine
MusicSub_6EFD:
	baserom $000c

; music subroutine
MusicSub_6F09:
	baserom $0007

; music subroutine
MusicSub_6F10:
	baserom $0023

; music subroutine
MusicSub_6F33:
	baserom $0003

; music subroutine
MusicSub_6F36:
	baserom $000d

; music subroutine
MusicSub_6F43:
	baserom $000e

; music stream, song $1b channel 2 (Koco Channel, Redwood Rampage, Clifftop Critters, Karbine Kaos, Arich Attack, K.Rools Last Stand)
Music1B_Ch2:
	baserom $001b

; music subroutine
MusicSub_6F6C:
	baserom $000d

; music subroutine
MusicSub_6F79:
	baserom $0007

; music subroutine
MusicSub_6F80:
	baserom $0007

; music subroutine
MusicSub_6F87:
	baserom $0009

; music stream, song $1b channel 3 (Koco Channel, Redwood Rampage, Clifftop Critters, Karbine Kaos, Arich Attack, K.Rools Last Stand)
Music1B_Ch3:
	baserom $0052

; music subroutine
MusicSub_6FE2:
	baserom $0005

; music subroutine
MusicSub_6FE7:
	baserom $0006

; music subroutine
MusicSub_6FED:
	baserom $0002

; music subroutine
MusicSub_6FEF:
	baserom $0018

; music subroutine
MusicSub_7007:
	baserom $0005

; music subroutine
MusicSub_700C:
	baserom $0020

; music subroutine
MusicSub_702C:
	baserom $0010

; music stream, song $1b channel 4 (Koco Channel, Redwood Rampage, Clifftop Critters, Karbine Kaos, Arich Attack, K.Rools Last Stand)
Music1B_Ch4:
	baserom $0067

; music subroutine
MusicSub_70A3:
	baserom $0001

; music subroutine
MusicSub_70A4:
	baserom $0004

; music subroutine
MusicSub_70A8:
	baserom $0003

; music subroutine
MusicSub_70AB:
	baserom $000e

; music subroutine
MusicSub_70B9:
	baserom $0003

; music subroutine
MusicSub_70BC:
	baserom $0006

; music subroutine
MusicSub_70C2:
	baserom $000d

; music subroutine
MusicSub_70CF:
	baserom $0020

; music subroutine
MusicSub_70EF:
	baserom $000e

; music subroutine
MusicSub_70FD:
	baserom $0003

; music subroutine
MusicSub_7100:
	baserom $000d

; music stream, song $13 channel 1 (Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard)
Music13_Ch1:
	baserom $0008

; music stream, song $27 channel 1 (song $13 entered after its intro)
Music27_Ch1:
	baserom $00f2

; music subroutine
MusicSub_7207:
	baserom $0009

; music subroutine
MusicSub_7210:
	baserom $0003

; music stream, song $13 channel 2 (Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard)
Music13_Ch2:
	baserom $0002

; music stream, song $27 channel 2 (song $13 entered after its intro)
Music27_Ch2:
	baserom $00b4

; music subroutine
MusicSub_72C9:
	baserom $0007

; music stream, song $13 channel 3 (Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard)
Music13_Ch3:
	baserom $0002

; music stream, song $27 channel 3 (song $13 entered after its intro)
Music27_Ch3:
	baserom $007d

; music subroutine
MusicSub_734F:
	baserom $0015

; music subroutine
MusicSub_7364:
	baserom $0005

; music stream, song $13 channel 4 (Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard)
Music13_Ch4:
	baserom $0003

; music stream, song $27 channel 4 (song $13 entered after its intro)
Music27_Ch4:
	baserom $0032

; music subroutine
MusicSub_739E:
	baserom $000e

; music subroutine
MusicSub_73AC:
	baserom $000b

; music subroutine
MusicSub_73B7:
	baserom $0009

; music subroutine
MusicSub_73C0:
	baserom $000a

; music subroutine
MusicSub_73CA:
	baserom $0006

; music stream, song $14 channel 1 (never requested)
Music14_Ch1:
	baserom $0007

; music stream, song $28 channel 1 (song $14 entered after its intro; never requested)
Music28_Ch1:
	baserom $0037

; music subroutine
MusicSub_740E:
	baserom $0003

; music subroutine
MusicSub_7411:
	baserom $0013

; music subroutine
MusicSub_7424:
	baserom $0018

; music subroutine
MusicSub_743C:
	baserom $0008

; music subroutine
MusicSub_7444:
	baserom $000b

; music subroutine
MusicSub_744F:
	baserom $000f

; music subroutine
MusicSub_745E:
	baserom $000d

; music subroutine
MusicSub_746B:
	baserom $0003

; music subroutine
MusicSub_746E:
	baserom $002b

; music subroutine
MusicSub_7499:
	baserom $000e

; music subroutine
MusicSub_74A7:
	baserom $000c

; music subroutine
MusicSub_74B3:
	baserom $000b

; music stream, song $14 channel 2 (never requested)
Music14_Ch2:
	baserom $0005

; music stream, song $28 channel 2 (song $14 entered after its intro; never requested)
Music28_Ch2:
	baserom $0027

; music subroutine
MusicSub_74EA:
	baserom $000c

; music subroutine
MusicSub_74F6:
	baserom $000a

; music stream, song $14 channel 3 (never requested)
Music14_Ch3:
	baserom $001e

; music stream, song $28 channel 3 (song $14 entered after its intro; never requested)
Music28_Ch3:
	baserom $004a

; music subroutine
MusicSub_7568:
	baserom $001b

; music subroutine
MusicSub_7583:
	baserom $0007

; music subroutine
MusicSub_758A:
	baserom $0020

; music subroutine
MusicSub_75AA:
	baserom $000d

; music subroutine
MusicSub_75B7:
	baserom $0007

; music stream, song $14 channel 4 (never requested)
Music14_Ch4:
	baserom $0003

; music stream, song $28 channel 4 (song $14 entered after its intro; never requested)
Music28_Ch4:
	baserom $0037

; music subroutine
MusicSub_75F8:
	baserom $0002

; music subroutine
MusicSub_75FA:
	baserom $0033

; music subroutine
MusicSub_762D:
	baserom $000d

; music subroutine
MusicSub_763A:
	baserom $000b

; music stream, song $15 channel 1 (Liftshaft Lottery, Miller Instinct, Stalagmite Frights, Haunted Hollows, Ghoulish Grotto)
Music15_Ch1:
	baserom $006d

; music stream, song $29 channel 1 (song $15 entered after its intro)
Music29_Ch1:
	baserom $0006

; music subroutine
MusicSub_76B8:
	baserom $0017

; music subroutine
MusicSub_76CF:
	baserom $0005

; music subroutine
MusicSub_76D4:
	baserom $0004

; music subroutine
MusicSub_76D8:
	baserom $0003

; music subroutine
MusicSub_76DB:
	baserom $0005

; music subroutine
MusicSub_76E0:
	baserom $0006

; music subroutine
MusicSub_76E6:
	baserom $0016

; music subroutine
MusicSub_76FC:
	baserom $0006

; music subroutine
MusicSub_7702:
	baserom $0009

; music subroutine
MusicSub_770B:
	baserom $000f

; music stream, song $15 channel 2 (Liftshaft Lottery, Miller Instinct, Stalagmite Frights, Haunted Hollows, Ghoulish Grotto)
Music15_Ch2:
	baserom $005e

; music stream, song $29 channel 2 (song $15 entered after its intro)
Music29_Ch2:
	baserom $0006

; music subroutine
MusicSub_777E:
	baserom $0011

; music subroutine
MusicSub_778F:
	baserom $000b

; music stream, song $15 channel 3 (Liftshaft Lottery, Miller Instinct, Stalagmite Frights, Haunted Hollows, Ghoulish Grotto)
Music15_Ch3:
	baserom $0047

; music stream, song $29 channel 3 (song $15 entered after its intro)
Music29_Ch3:
	baserom $0021

; music subroutine
MusicSub_7802:
	baserom $0005

; music subroutine
MusicSub_7807:
	baserom $0003

; music subroutine
MusicSub_780A:
	baserom $000b

; music subroutine
MusicSub_7815:
	baserom $0008

; music subroutine
MusicSub_781D:
	baserom $0017

; music subroutine
MusicSub_7834:
	baserom $0009

; music subroutine
MusicSub_783D:
	baserom $0015

; music subroutine
MusicSub_7852:
	baserom $0003

; music stream, song $15 channel 4 (Liftshaft Lottery, Miller Instinct, Stalagmite Frights, Haunted Hollows, Ghoulish Grotto)
Music15_Ch4:
	baserom $0003

; music stream, song $29 channel 4 (song $15 entered after its intro)
Music29_Ch4:
	baserom $0024

; music subroutine
MusicSub_787C:
	baserom $002e

; music subroutine
MusicSub_78AA:
	baserom $0006

; music subroutine
MusicSub_78B0:
	baserom $0009

; music stream, song $16 channel 1 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble, Krazy Kaos)
Music16_Ch1:
	baserom $000f

; music stream, song $2a channel 1 (song $16 entered after its intro)
Music2A_Ch1:
	baserom $003e

; music subroutine
MusicSub_7906:
	baserom $0011

; music subroutine
MusicSub_7917:
	baserom $0009

; music subroutine
MusicSub_7920:
	baserom $0003

; music subroutine
MusicSub_7923:
	baserom $001e

; music subroutine
MusicSub_7941:
	baserom $000b

; music subroutine
MusicSub_794C:
	baserom $001b

; music subroutine
MusicSub_7967:
	baserom $0017

; music subroutine
MusicSub_797E:
	baserom $0007

; music subroutine
MusicSub_7985:
	baserom $001c

; music subroutine
MusicSub_79A1:
	baserom $0007

; music subroutine
MusicSub_79A8:
	baserom $0009

; music subroutine
MusicSub_79B1:
	baserom $0010

; music subroutine
MusicSub_79C1:
	baserom $0001

; music subroutine
MusicSub_79C2:
	baserom $0003

; music subroutine
MusicSub_79C5:
	baserom $0001

; music subroutine
MusicSub_79C6:
	baserom $0003

; music subroutine
MusicSub_79C9:
	baserom $002b

; music stream, song $16 channel 2 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble, Krazy Kaos)
Music16_Ch2:
	baserom $001c

; music stream, song $2a channel 2 (song $16 entered after its intro)
Music2A_Ch2:
	baserom $0005

; music subroutine
MusicSub_7A15:
	baserom $0004

; music subroutine
MusicSub_7A19:
	baserom $000c

; music subroutine
MusicSub_7A25:
	baserom $0013

; music stream, song $16 channel 3 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble, Krazy Kaos)
Music16_Ch3:
	baserom $0003

; music stream, song $2a channel 3 (song $16 entered after its intro)
Music2A_Ch3:
	baserom $0008

; music subroutine
MusicSub_7A43:
	baserom $0011

; music subroutine
MusicSub_7A54:
	baserom $0007

; music subroutine
MusicSub_7A5B:
	baserom $0006

; music stream, song $16 channel 4 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble, Krazy Kaos)
Music16_Ch4:
	baserom $000c

; music stream, song $2a channel 4 (song $16 entered after its intro)
Music2A_Ch4:
	baserom $0006

; music subroutine
MusicSub_7A73:
	baserom $0010

; music subroutine
MusicSub_7A83:
	baserom $000b

; music subroutine
MusicSub_7A8E:
	baserom $000a

; music subroutine
MusicSub_7A98:
	baserom $0012

; music subroutine
MusicSub_7AAA:
	baserom $001a

; music stream, song $06 channel 1 (bonus stage intro text (05:6296))
Music06_Ch1:
	baserom $0023

; music subroutine
MusicSub_7AE7:
	baserom $0011

; music stream, song $06 channel 2 (bonus stage intro text (05:6296))
Music06_Ch2:
	baserom $001d

; music subroutine
MusicSub_7B15:
	baserom $0011

; music stream, song $06 channel 3 (bonus stage intro text (05:6296))
Music06_Ch3:
	baserom $001f

; music subroutine
MusicSub_7B45:
	baserom $000f

; music subroutine
MusicSub_7B54:
	baserom $0002

; music stream, song $06 channel 4 (bonus stage intro text (05:6296))
Music06_Ch4:
	baserom $0018

; music subroutine
MusicSub_7B6E:
	baserom $0012

; music stream, song $07 channel 1 (bonus stages (header byte $f3 + $14))
Music07_Ch1:
	baserom $0188

; music stream, song $07 channel 2 (bonus stages (header byte $f3 + $14))
Music07_Ch2:
	baserom $005d

; music stream, song $07 channel 3 (bonus stages (header byte $f3 + $14))
Music07_Ch3:
	baserom $0050

; music subroutine
MusicSub_7DB5:
	baserom $0023

; music subroutine
MusicSub_7DD8:
	baserom $0002

; music subroutine
MusicSub_7DDA:
	baserom $0001

; music subroutine
MusicSub_7DDB:
	baserom $0004

; music stream, song $07 channel 4 (bonus stages (header byte $f3 + $14))
Music07_Ch4:
	baserom $0020

; music subroutine
MusicSub_7DFF:
	baserom $000e

; music subroutine
MusicSub_7E0D:
	baserom $0007

; music subroutine
MusicSub_7E14:
	baserom $000c

; music subroutine
MusicSub_7E20:
	baserom $0012
IF !_JP

; unused end of bank: leftover non-zero bytes that differ in every build (zero-filled in the Japanese GBC version)
Bank01Garbage:
	baserom_rest
ELIF _JP

; zero fill
Bank01Padding:
	ds 462, $00
ENDC
