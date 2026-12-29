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

; SFX command 04: steps, delta, first delay, period
SfxCmd_Vibrato:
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

; SFX command 08: write rNR10 directly
SfxCmd_SetSweep:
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
	dw $0000 ; rest, not used
	dw $002d ; C_2
	dw $009c ; C#2
	dw $0104 ; D_2
	dw $0168 ; D#2
	dw $01c0 ; E_2
	dw $021c ; F_2
	dw $0270 ; F#2
	dw $02c1 ; G_2
	dw $030c ; G#2
	dw $0354 ; A_2
	dw $0395 ; A#2
	dw $03d4 ; B_2
	dw $0414 ; C_3
	dw $044c ; C#3
	dw $0482 ; D_3
	dw $04b4 ; D#3
	dw $04e4 ; E_3
	dw $050d ; F_3
	dw $053a ; F#3
	dw $0562 ; G_3
	dw $0587 ; G#3
	dw $05ab ; A_3
	dw $05cd ; A#3
	dw $05ec ; B_3
	dw $060a ; C_4
	dw $0626 ; C#4
	dw $0641 ; D_4
	dw $0659 ; D#4
	dw $0672 ; E_4
	dw $0687 ; F_4
	dw $069c ; F#4
	dw $06b1 ; G_4
	dw $06c4 ; G#4
	dw $06d6 ; A_4
	dw $06e6 ; A#4
	dw $06f6 ; B_4
	dw $0705 ; C_5
	dw $0713 ; C#5
	dw $0720 ; D_5
	dw $072d ; D#5
	dw $0739 ; E_5
	dw $0744 ; F_5
	dw $074f ; F#5
	dw $0759 ; G_5
	dw $0762 ; G#5
	dw $076b ; A_5
	dw $0773 ; A#5
	dw $077b ; B_5, NOISE_48
	dw $0782 ; C_6
	dw $078a ; C#6, NOISE_50
	dw $0790 ; D_6
	dw $0797 ; D#6
	dw $079c ; E_6
	dw $07a2 ; F_6
	dw $07a7 ; F#6
	dw $07ac ; G_6
	dw $07b1 ; G#6
	dw $07b5 ; A_6
	dw $07b9 ; A#6
	dw $07bd ; B_6
	dw $0000 ; NOISE_61
	dw $0000 ; NOISE_62
	dw $0000 ; NOISE_63
	dw $0000 ; NOISE_64
	dw $0001 ; NOISE_65
	dw $0005 ; NOISE_66
	dw $0011 ; NOISE_67
	dw $0011 ; NOISE_68
	dw $0051 ; NOISE_69
	dw $0051 ; NOISE_70
	dw $0060 ; NOISE_71
	dw $0060 ; NOISE_72
	dw $0061 ; NOISE_73
	dw $0070 ; NOISE_74
	dw $0062 ; NOISE_75
	dw $0079 ; NOISE_76
	dw $007a ; NOISE_77
	dw $006e ; NOISE_78
	dw $007d ; NOISE_79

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
	sfx_header $80, $80, $f4, $80
	note $57, 1
	note $58, 1
	note $59, 1
	sfx_end

; sound effect stream with no entry in SfxPointers
UnusedSfx_478D:
	sfx_header $80, $80, $b4, $80
	note $55, 1
	note $56, 1
	sfx_end

; sound effect stream with no entry in SfxPointers
UnusedSfx_4796:
	sfx_header $80, $80, $68, $80
	note $60, 3
	sfx_end

; sound effect stream with no entry in SfxPointers
UnusedSfx_479D:
	sfx_header $60, $00, $f0, $80
	note D#3, 1
	note G_3, 1
	note B_3, 1
	note D#4, 1
	sfx_end

; sound effect stream with no entry in SfxPointers
UnusedSfx_47AA:
	sfx_header $80, $80, $d1, $80
	note $55, 2
	sfx_end

; sound effect stream with no entry in SfxPointers
UnusedSfx_47B1:
	sfx_header $80, $80, $b1, $80
	note $55, 4
	sfx_end

; sound effect stream with no entry in SfxPointers
UnusedSfx_47B8:
	sfx_header $ff, $80, $f0, $80
	note B_3, 1
	note G_2, 1
	note D#3, 1
	rest 1
	sfx_end

; sound effect stream with no entry in SfxPointers
UnusedSfx_47C5:
	sfx_header $90, $00, $f0, $80
	note $60, 2
	note $50, 2
	note $60, 2
	sfx_end

; sound effect stream with no entry in SfxPointers (its End byte is the shared one at 01:47e2)
UnusedSfx_47D0:
	sfx_header $80, $00, $f0, $80
	note D#3, 3
	rest 1
	note B_2, 3
	rest 1
	note G_2, 3
	rest 1
	note D#2, 3

; single End command; all 4 channels of the silent songs $00,$01,$0a,$17,$18 point here
MusicSilence:
	music_end

; zero padding so the command table starts at $4800 (its low byte is the opcode)
SfxCommandTablePadding:
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

; 5 little-endian handler pointers, SFX opcodes 00,02,04,06,08 (opcode = byte offset)
SfxCommandPointers:
	dw SfxCmd_End
	dw SfxCmd_SetInstrument
	dw SfxCmd_Vibrato
	dw SfxCmd_PitchSlide
	dw SfxCmd_SetSweep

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
	dw Sfx_01
	dw Sfx_02
	dw Sfx_03
	dw Sfx_04
	dw Sfx_05
	dw Sfx_06
	dw Sfx_07
	dw Sfx_08
	dw Sfx_09
	dw Sfx_0A
	dw Sfx_0B
	dw Sfx_0C
	dw Sfx_0D
	dw Sfx_0E
	dw Sfx_0F
	dw Sfx_10
	dw Sfx_11
	dw Sfx_12
	dw Sfx_13
	dw Sfx_14
	dw Sfx_15
	dw Sfx_16
	dw Sfx_17
	dw Sfx_18
	dw Sfx_19
	dw Sfx_1A
	dw Sfx_1B
	dw Sfx_1C
	dw Sfx_1D
	dw Sfx_1E
	dw Sfx_1F
	dw Sfx_20
	dw Sfx_21
	dw Sfx_22
	dw Sfx_23
	dw Sfx_24
	dw Sfx_25
	dw Sfx_26
	dw Sfx_27
	dw Sfx_28
	dw Sfx_29

; SFX id $29: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_29:
	sfx_header $a2, $80, $1f, $80
	note NOISE_66, 8
	sfx_instrument $80, $a3, $80
	note NOISE_67, 17
	sfx_end

; SFX id $28: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_28:
	sfx_header $a0, $80, $a1, $80
	sfx_pitch_slide 1, 1, 111, 111, 0
	note A#2, 2
	note A#2, 2
	note C_3, 2
	note C#3, 4
	note C_3, 5
	note B_2, 6
	sfx_end

; SFX id $27: speed, duty, envelope, ctrl, then commands/notes
Sfx_27:
	sfx_header $a0, $00, $a1, $80
	note NOISE_74, 1
	note NOISE_69, 5
	sfx_end

; SFX id $26: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_26:
	sfx_header $80, $40, $f2, $80
	sfx_pitch_slide 1, 1, 12, -8, 2
	note D#5, 3
	sfx_pitch_slide 1, 1, 12, -10, 1
	note D#5, 10
	sfx_end

; SFX id $25: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_25:
	sfx_header $fa, $80, $41, $80
	note NOISE_71, 1
	sfx_instrument $80, $f7, $80
	note NOISE_71, 5
	sfx_instrument $80, $77, $80
	note NOISE_71, 5
	sfx_instrument $80, $27, $80
	note NOISE_71, 5
	sfx_instrument $80, $17, $80
	note NOISE_71, 5
	sfx_end

; SFX id $24: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_24:
	sfx_header $f0, $80, $c1, $80
	note NOISE_74, 1
	note NOISE_78, 1
	sfx_instrument $80, $d7, $80
	note NOISE_73, 10
	sfx_instrument $80, $87, $80
	note NOISE_73, 11
	sfx_instrument $80, $37, $80
	note NOISE_73, 12
	sfx_end

; SFX id $23: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_23:
	sfx_header $f0, $80, $f1, $80
	note NOISE_65, 1
	note NOISE_69, 1
	sfx_instrument $80, $d7, $80
	note NOISE_74, 16
	sfx_instrument $80, $87, $80
	note NOISE_74, 16
	sfx_instrument $80, $37, $80
	note NOISE_74, 15
	sfx_end

; SFX id $22: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_22:
	sfx_header $80, $80, $73, $80
	rest 4
	sfx_pitch_slide 0, 1, 2, 68, 1
	note C_3, 10
	sfx_end

; SFX id $21: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_21:
	sfx_header $80, $80, $d2, $80
	sfx_pitch_slide 0, 1, 2, 68, 1
	note C_3, 10
	sfx_end

; SFX id $20: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_20:
	sfx_header $c0, $00, $81, $80
	note NOISE_69, 1
	sfx_instrument $00, $f1, $80
	note NOISE_69, 3
	sfx_instrument $00, $81, $80
	note NOISE_69, 3
	sfx_instrument $00, $41, $80
	note NOISE_69, 3
	sfx_instrument $00, $21, $80
	note NOISE_69, 3
	sfx_end

; SFX id $1f: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1F:
	sfx_header $c0, $00, $81, $80
	note NOISE_73, 1
	sfx_instrument $00, $f1, $80
	note NOISE_73, 3
	sfx_instrument $00, $81, $80
	note NOISE_73, 3
	sfx_instrument $00, $41, $80
	note NOISE_73, 3
	sfx_instrument $00, $21, $80
	note NOISE_73, 3
	sfx_end

; SFX id $1e: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1E:
	sfx_header $f0, $00, $81, $80
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	note F_2, 2
	rest 2
	note A_2, 2
	rest 2
	note G#2, 2
	rest 2
	note E_2, 2
	rest 2
	sfx_end

; SFX id $1d: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1D:
	sfx_header $80, $80, $82, $80
	rest 3
	sfx_pitch_slide 1, 1, 231, 28, 2
	note F_3, 5
	sfx_end

; SFX id $1c: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1C:
	sfx_header $80, $80, $e1, $80
	sfx_pitch_slide 1, 1, 231, 28, 2
	note F_3, 5
	sfx_end

; SFX id $1b: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_1B:
	sfx_header $80, $80, $82, $80
	rest 3
	sfx_pitch_slide 1, 1, 231, 25, 2
	note C#3, 5
	sfx_end

; SFX id $1a: speed, duty, envelope, ctrl, then commands/notes
Sfx_1A:
	sfx_header $80, $80, $f1, $80
	sfx_pitch_slide 1, 1, 231, 25, 2
	note C#3, 5
	sfx_end

; SFX id $19: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_19:
	sfx_header $80, $80, $1f, $80
	note NOISE_70, 8
	note NOISE_70, 8
	note NOISE_70, 8
	note NOISE_70, 8
	note NOISE_70, 8
	note NOISE_70, 8
	note NOISE_70, 8
	note NOISE_70, 8
	sfx_end

; SFX id $18: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_18:
	sfx_header $c0, $00, $f1, $80
	note F_2, 1
	sfx_instrument $00, $92, $80
	note F_2, 1
	sfx_instrument $00, $f1, $80
	note G#2, 1
	sfx_instrument $00, $92, $80
	note G#2, 1
	sfx_end

; SFX id $17: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_17:
	sfx_header $80, $00, $c1, $80
	note F_2, 2
	sfx_instrument $00, $81, $80
	note F_2, 2
	sfx_instrument $00, $51, $80
	note F_2, 2
	sfx_end

; SFX id $16: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_16:
	sfx_header $80, $80, $68, $80
	note D_2, 17
	sfx_end

; SFX id $15: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_15:
	sfx_header $72, $80, $1f, $80
	note G_5, 14
	sfx_instrument $80, $a3, $80
	note G_5, 21
	sfx_end

; SFX id $14: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_14:
	sfx_header $72, $80, $1f, $80
	note C_2, 16
	note C_2, 16
	note C_2, 16
	note C_2, 16
	note C_2, 16
	note C_2, 16
	note C_2, 16
	note C_2, 16
	sfx_end

; SFX id $13: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_13:
	sfx_header $80, $80, $a1, $80
	note G_5, 3
	sfx_end

; SFX id $12: speed, duty, envelope, ctrl, then commands/notes
Sfx_12:
	sfx_header $80, $80, $f2, $80
	note A_5, 16
	sfx_end

; SFX id $11: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_11:
	sfx_header $80, $80, $f1, $80
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	note A#5, 2
	sfx_end

; SFX id $10: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_10:
	sfx_header $c0, $80, $f1, $80
	note D_2, 1
	note D_3, 1
	note D#2, 1
	note D#3, 1
	sfx_end

; SFX id $0f: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0F:
	sfx_header $c0, $80, $f1, $80
	note C_2, 1
	note C_3, 1
	note C#2, 1
	note C#3, 1
	sfx_end

; SFX id $0e: speed, duty, envelope, ctrl, then commands/notes
Sfx_0E:
	sfx_header $80, $80, $f1, $80
	note E_6, 1
	note C_6, 1
	note A_5, 1
	note C#6, 1
	note A#5, 1
	sfx_instrument $80, $81, $80
	note C_6, 1
	note A_5, 1
	note C#6, 1
	note A#5, 1
	sfx_instrument $80, $51, $80
	note C_6, 1
	note A_5, 1
	note C#6, 1
	note A#5, 1
	sfx_end

; SFX id $0d: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0D:
	sfx_header $80, $40, $f1, $80
	note E_6, 2
	sfx_instrument $40, $b1, $80
	note E_6, 2
	sfx_instrument $40, $72, $80
	note E_6, 2
	sfx_end

; SFX id $0c: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0C:
	sfx_header $80, $00, $f1, $80
	note C#6, 2
	sfx_instrument $00, $b1, $80
	note C#6, 2
	sfx_instrument $00, $72, $80
	note C#6, 2
	sfx_end

; SFX id $0b: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0B:
	sfx_header $80, $80, $f1, $80
	note C#2, 3
	sfx_instrument $80, $b1, $80
	note C#2, 3
	sfx_instrument $80, $72, $80
	note C#2, 3
	sfx_end

; SFX id $0a: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_0A:
	sfx_header $80, $00, $f3, $80
	sfx_vibrato 3, 88, 1, 1
	note A_2, 15
	sfx_end

; SFX id $09: speed, duty, envelope, ctrl, then commands/notes
Sfx_09:
	sfx_header $90, $00, $91, $80
	note F_5, 2
	note D_5, 2
	note F_5, 2
	note D_5, 2
	sfx_instrument $00, $52, $80
	note F_5, 2
	note D_5, 2
	sfx_instrument $00, $35, $80
	note F_5, 2
	note D_5, 2
	sfx_end

; SFX id $08: speed, duty, envelope, ctrl, then commands/notes
Sfx_08:
	sfx_header $c0, $00, $91, $80
	note D_4, 2
	note A_4, 2
	note D_5, 2
	note A_5, 2
	note D_6, 2
	sfx_instrument $00, $61, $80
	note D_4, 2
	note A_4, 2
	note D_5, 2
	note A_5, 2
	note D_6, 2
	sfx_instrument $00, $41, $80
	note D_4, 2
	note A_4, 2
	note D_5, 2
	note A_5, 2
	note D_6, 2
	sfx_instrument $00, $22, $80
	note D_4, 2
	note A_4, 2
	note D_5, 2
	note A_5, 2
	note D_6, 2
	sfx_end

; SFX id $07: speed, duty, envelope, ctrl, then commands/notes
Sfx_07:
	sfx_header $c0, $00, $61, $80
	note C_4, 2
	note C_5, 1
	sfx_instrument $00, $32, $80
	note C_4, 1
	sfx_instrument $00, $61, $80
	note C_6, 1
	sfx_instrument $00, $32, $80
	note C_5, 2
	note C_6, 2
	sfx_end

; SFX id $06: speed, duty, envelope, ctrl, then commands/notes
Sfx_06:
	sfx_header $80, $80, $f1, $80
	note C_3, 1
	sfx_instrument $80, $e3, $80
	sfx_vibrato 3, 26, 2, 1
	note D#3, 16
	sfx_end

; SFX id $05: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_05:
	sfx_header $40, $80, $f2, $80
	sfx_pitch_slide 1, 0, 127, 17, 2
	note C_3, 6
	sfx_end

; SFX id $04: speed, duty, envelope, ctrl, then commands/notes
Sfx_04:
	sfx_header $80, $00, $f1, $80
	note NOISE_75, 1
	note NOISE_76, 1
	note NOISE_75, 1
	sfx_instrument $00, $a4, $80
	note NOISE_75, 15
	sfx_end

; SFX id $03: speed, duty, envelope, ctrl, then commands/notes
Sfx_03:
	sfx_header $80, $00, $f5, $80
	note NOISE_74, 1
	note NOISE_77, 1
	note NOISE_74, 1
	sfx_instrument $00, $c5, $80
	note NOISE_74, 26
	sfx_end

; SFX id $02: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_02:
	sfx_header $ff, $00, $f1, $80
	rest 1
	note C_2, 1
	note C#2, 1
	note D_2, 1
	note D#2, 1
	note E_2, 1
	note F_2, 1
	note F#2, 1
	note G_2, 1
	note G#2, 1
	note A_2, 1
	note A#2, 1
	note B_2, 1
	note C_3, 1
	note C#3, 1
	note D_3, 1
	note D#3, 1
	note E_3, 1
	note F_3, 1
	note F#3, 1
	note G_3, 1
	note G#3, 1
	note A_3, 1
	note A#3, 1
	note B_3, 1
	note C_4, 1
	note C#4, 1
	note D_4, 1
	note D#4, 1
	note E_4, 1
	note F_4, 1
	note F#4, 1
	note G_4, 1
	note G#4, 1
	note A_4, 1
	note A#4, 1
	note B_4, 1
	note C_5, 1
	note C#5, 1
	note D_5, 1
	note D#5, 1
	note E_5, 1
	note F_5, 1
	note F#5, 1
	note G_5, 1
	note G#5, 1
	note A_5, 1
	note A#5, 1
	note B_5, 1
	note C_6, 1
	note C#6, 1
	note D_6, 1
	note D#6, 1
	note E_6, 1
	note F_6, 1
	note F#6, 1
	note G_6, 1
	sfx_end

; SFX id $01: speed, duty, envelope, ctrl, then commands/notes; id never requested
Sfx_01:
	sfx_header $80, $80, $f7, $80
	note E_3, 7
	note B_3, 7
	note G_4, 7
	note B_5, 7
	sfx_end

; 43 bytes, tempo per song $00-$2a; song $2f reads past the end (01:4da0)
SongTempos:
	db $01 ; song $00
	db $01 ; song $01
	db $a9 ; song $02
	db $c0 ; song $03
	db $e0 ; song $04
	db $a0 ; song $05
	db $ac ; song $06
	db $cc ; song $07
	db $96 ; song $08
	db $de ; song $09
	db $7d ; song $0a
	db $d5 ; song $0b
	db $b0 ; song $0c
	db $92 ; song $0d
	db $b0 ; song $0e
	db $88 ; song $0f
	db $a8 ; song $10
	db $9d ; song $11
	db $c0 ; song $12
	db $a0 ; song $13
	db $b0 ; song $14
	db $d4 ; song $15
	db $f0 ; song $16
	db $f0 ; song $17
	db $fa ; song $18
	db $fe ; song $19
	db $d8 ; song $1a
	db $e8 ; song $1b
	db $a5 ; song $1c
	db $b0 ; song $1d
	db $bc ; song $1e
	db $d5 ; song $1f
	db $b0 ; song $20
	db $92 ; song $21
	db $b0 ; song $22
	db $88 ; song $23
	db $a8 ; song $24
	db $9d ; song $25
	db $c0 ; song $26
	db $a0 ; song $27
	db $b0 ; song $28
	db $d4 ; song $29
	db $f0 ; song $2a

; 48 songs x 4 little-endian channel stream pointers (pulse 1, pulse 2, wave, noise). $2b-$2e are null, $2f repeats $1b
SongChannelPointers:
	dw MusicSilence ; song $00
	dw MusicSilence
	dw MusicSilence
	dw MusicSilence
	dw MusicSilence ; song $01
	dw MusicSilence
	dw MusicSilence
	dw MusicSilence
	dw Music02_Ch1 ; song $02
	dw Music02_Ch2
	dw Music02_Ch3
	dw Music02_Ch4
	dw Music03_Ch1 ; song $03
	dw Music03_Ch2
	dw Music03_Ch3
	dw Music03_Ch4
	dw Music04_Ch1 ; song $04
	dw Music04_Ch2
	dw Music04_Ch3
	dw Music04_Ch4
	dw Music05_Ch1 ; song $05
	dw Music05_Ch2
	dw Music05_Ch3
	dw Music05_Ch4
	dw Music06_Ch1 ; song $06
	dw Music06_Ch2
	dw Music06_Ch3
	dw Music06_Ch4
	dw Music07_Ch1 ; song $07
	dw Music07_Ch2
	dw Music07_Ch3
	dw Music07_Ch4
	dw Music08_Ch1 ; song $08
	dw Music08_Ch2
	dw Music08_Ch3
	dw Music08_Ch4
	dw Music09_Ch1 ; song $09
	dw Music09_Ch2
	dw Music09_Ch3
	dw Music09_Ch4
	dw MusicSilence ; song $0a
	dw MusicSilence
	dw MusicSilence
	dw MusicSilence
	dw Music0B_Ch1 ; song $0b
	dw Music0B_Ch2
	dw Music0B_Ch3
	dw Music0B_Ch4
	dw Music0C_Ch1 ; song $0c
	dw Music0C_Ch2
	dw Music0C_Ch3
	dw Music0C_Ch4
	dw Music0D_Ch1 ; song $0d
	dw Music0D_Ch2
	dw Music0D_Ch3
	dw Music0D_Ch4
	dw Music0E_Ch1 ; song $0e
	dw Music0E_Ch2
	dw Music0E_Ch3
	dw Music0E_Ch4
	dw Music0F_Ch1 ; song $0f
	dw Music0F_Ch2
	dw Music0F_Ch3
	dw Music0F_Ch4
	dw Music10_Ch1 ; song $10
	dw Music10_Ch2
	dw Music10_Ch3
	dw Music10_Ch4
	dw Music11_Ch1 ; song $11
	dw Music11_Ch2
	dw Music11_Ch3
	dw Music11_Ch4
	dw Music12_Ch1 ; song $12
	dw Music12_Ch2
	dw Music12_Ch3
	dw Music12_Ch4
	dw Music13_Ch1 ; song $13
	dw Music13_Ch2
	dw Music13_Ch3
	dw Music13_Ch4
	dw Music14_Ch1 ; song $14
	dw Music14_Ch2
	dw Music14_Ch3
	dw Music14_Ch4
	dw Music15_Ch1 ; song $15
	dw Music15_Ch2
	dw Music15_Ch3
	dw Music15_Ch4
	dw Music16_Ch1 ; song $16
	dw Music16_Ch2
	dw Music16_Ch3
	dw Music16_Ch4
	dw MusicSilence ; song $17
	dw MusicSilence
	dw MusicSilence
	dw MusicSilence
	dw MusicSilence ; song $18
	dw MusicSilence
	dw MusicSilence
	dw MusicSilence
	dw Music19_Ch1 ; song $19
	dw Music19_Ch2
	dw Music19_Ch3
	dw Music19_Ch4
	dw Music1A_Ch1 ; song $1a
	dw Music1A_Ch2
	dw Music1A_Ch3
	dw Music1A_Ch4
	dw Music1B_Ch1 ; song $1b
	dw Music1B_Ch2
	dw Music1B_Ch3
	dw Music1B_Ch4
	dw Music1C_Ch1 ; song $1c
	dw Music1C_Ch2
	dw Music1C_Ch3
	dw Music1C_Ch4
	dw Music1D_Ch1 ; song $1d
	dw Music1D_Ch2
	dw Music1D_Ch3
	dw Music1D_Ch4
	dw Music1E_Ch1 ; song $1e
	dw Music1E_Ch2
	dw Music1E_Ch3
	dw Music1E_Ch4
	dw Music1F_Ch1 ; song $1f
	dw Music1F_Ch2
	dw Music1F_Ch3
	dw Music1F_Ch4
	dw Music20_Ch1 ; song $20
	dw Music20_Ch2
	dw Music20_Ch3
	dw Music0C_Ch4
	dw Music21_Ch1 ; song $21
	dw Music21_Ch2
	dw Music21_Ch3
	dw Music0D_Ch4
	dw Music22_Ch1 ; song $22
	dw Music22_Ch2
	dw Music22_Ch3
	dw Music22_Ch4
	dw Music23_Ch1 ; song $23
	dw Music23_Ch2
	dw Music23_Ch3
	dw Music23_Ch4
	dw Music24_Ch1 ; song $24
	dw Music24_Ch2
	dw Music24_Ch3
	dw Music24_Ch4
	dw Music25_Ch1 ; song $25
	dw Music25_Ch2
	dw Music25_Ch3
	dw Music11_Ch4
	dw Music26_Ch1 ; song $26
	dw Music26_Ch2
	dw Music26_Ch3
	dw Music26_Ch4
	dw Music27_Ch1 ; song $27
	dw Music27_Ch2
	dw Music27_Ch3
	dw Music27_Ch4
	dw Music28_Ch1 ; song $28
	dw Music28_Ch2
	dw Music28_Ch3
	dw Music28_Ch4
	dw Music29_Ch1 ; song $29
	dw Music29_Ch2
	dw Music29_Ch3
	dw Music29_Ch4
	dw Music2A_Ch1 ; song $2a
	dw Music2A_Ch2
	dw Music2A_Ch3
	dw Music2A_Ch4
	dw 0 ; song $2b
	dw 0
	dw 0
	dw 0
	dw 0 ; song $2c
	dw 0
	dw 0
	dw 0
	dw 0 ; song $2d
	dw 0
	dw 0
	dw 0
	dw 0 ; song $2e
	dw 0
	dw 0
	dw 0
	dw Music1B_Ch1 ; song $2f
	dw Music1B_Ch2
	dw Music1B_Ch3
	dw Music1B_Ch4

; music subroutine
MusicSub_4F1C:
	rest 192
	endsub

; music stream, song $0b channel 2 (Red Wharf, Ford Knocks, Jetty Jitters)
Music0B_Ch2:
	transpose 0
	duty 1, $63
	callsub 1, MusicSub_4F93
	note C#5, 6
	note E_5, 6
	note A_5, 24

; music stream, song $1f channel 2 (song $0b entered after its intro)
Music1F_Ch2:
	callsub 2, MusicSub_4F1C
	duty 1, $64
	callsub 1, MusicSub_4F88
	note E_4, 36
	fixed_length 12
	note A_4
	note E_4
	note E_4
	fixed_length 6
	note F#4
	note E_4
	note D_4
	note C#4
	variable_length
	note B_3, 48
	callsub 1, MusicSub_4F88
	note E_4, 12
	note A_4, 24
	fixed_length 12
	note E_4
	note C#5
	note C#5
	note C#5
	variable_length
	note D_5, 6
	note B_4, 6
	note A_4, 12
	note E_4, 12
	note A_4, 24
	duty 1, $87
	callsub 1, MusicSub_4FA1
	callsub 2, MusicSub_4F1C
	rest 144
	duty 1, $75
	note F_4, 12
	note E_4, 6
	note F_4, 6
	note G_4, 12
	note C_4, 96
	duty 0, $63
	add_transpose -6
	callsub 1, MusicSub_4F93
	add_transpose 6
	duty 0, $73
	note D#4, 6
	note G_4, 6
	note D#5, 24
	duty 1, $87
	callsub 1, MusicSub_4FA1
	jumpback Music1F_Ch2

; music subroutine
MusicSub_4F88:
	fixed_length 6
	note A_3
	note G#3
	note A_3
	note B_3
	note C#4
	note B_3
	note C#4
	note D_4
	variable_length
	endsub

; music subroutine
MusicSub_4F93:
	fixed_length 12
	note C#5
	note B_4
	note B_4
	fixed_length 6
	note C#5
	note B_4
	note A_4
	note G#4
	variable_length
	note A_4, 12
	endsub

; music subroutine
MusicSub_4FA1:
	callsub 2, MusicSub_4F1C
	note D_4, 36
	note E_4, 12
	note F#4, 36
	note D_4, 12
	note C#4, 12
	note B_3, 12
	note A_3, 72
	note E_4, 36
	note F#4, 12
	note G_4, 36
	note A_4, 12
	fixed_length 24
	note F#4
	note E_4
	note D_4
	note A_3
	variable_length
	note D_4, 36
	note E_4, 12
	note F#4, 36
	note A_4, 12
	note B_4, 12
	note G_4, 12
	note E_4, 60
	note D_4, 12
	fixed_length 24
	note C#4
	note D_4
	note E_4
	note C#4
	variable_length
	note D_4, 12
	fixed_length 6
	note D_4
	note E_4
	note G_4
	note F#4
	note A_4
	note C#4
	variable_length
	note D_4, 48
	endsub

; music stream, song $0b channel 1 (Red Wharf, Ford Knocks, Jetty Jitters)
Music0B_Ch1:
	transpose 0
	duty 2, $63
	callsub 1, MusicSub_5123

; music stream, song $1f channel 1 (song $0b entered after its intro)
Music1F_Ch1:
	duty 2, $63

Music0B_Ch1_Loop:
	rest 144
	note A_3, 12
	note A_3, 6
	note B_3, 6
	note C#4, 12
	note E_3, 96
	callsub 1, MusicSub_5123
	callsub 2, MusicSub_4F1C
	duty 2, $65
	fixed_length 6
	note C#5
	note B_4
	note C#5
	note D_5
	variable_length
	note E_5, 12
	note E_5, 12
	note E_5, 12
	note A_5, 24
	note F#5, 12
	note E_5, 12
	note E_5, 12
	fixed_length 6
	note F#5
	note E_5
	note D_5
	note C#5
	variable_length
	note B_4, 48
	fixed_length 6
	note A_4
	note B_4
	note C#5
	note D_5
	variable_length
	note E_5, 12
	note E_5, 12
	note E_5, 12
	note C#6, 24
	note C#6, 12
	note B_5, 12
	note B_5, 6
	note B_5, 6
	note A_5, 12
	note G#5, 12
	note A_5, 18
	note C#5, 3
	note E_5, 3
	note A_5, 24
	duty 1, $52
	callsub 1, MusicSub_5098
	duty 1, $61
	callsub 3, MusicSub_5114
	callsub 3, MusicSub_5133
	add_transpose 12
	note D_4
	note C#4
	note C_4
	note D_4
	duty 1, $65
	note D#4
	note D_4
	note D#4
	note F_4
	note G_4
	note F_4
	note G_4
	note G#4
	variable_length
	note A#4, 36
	note D#5, 12
	note A#4, 12
	note A#4, 12
	fixed_length 6
	note C_5
	note A#4
	note G#4
	note G_4
	variable_length
	note F_4, 48
	fixed_length 6
	note D#4
	note D_4
	note D#4
	note F_4
	note G_4
	note F_4
	note G_4
	note G#4
	variable_length
	note A#4, 12
	note D#5, 24
	fixed_length 12
	note G_5
	note F_5
	note F_5
	note G_5
	variable_length
	note G#5, 6
	note F_5, 6
	note D#5, 12
	duty 1, $35
	note A#4, 12
	note A#4, 24
	callsub 2, MusicSub_4F1C
	duty 1, $52
	callsub 1, MusicSub_5098
	jumpback Music0B_Ch1_Loop

; music subroutine
MusicSub_5098:
	fixed_length 3
	callsub 2, MusicSub_510D
	callsub 4, MusicSub_513B
	callsub 4, MusicSub_513E
	callsub 3, MusicSub_5141
	variable_length
	note E_5, 6
	note F#5, 12
	note D_5, 12
	fixed_length 3
	callsub 4, MusicSub_5144
	callsub 4, MusicSub_513E
	callsub 4, MusicSub_5147
	callsub 2, MusicSub_513E
	note A_5
	note E_5
	note A_5
	note E_5
	note F#5
	note C#5
	note F#5
	note C#5
	callsub 2, MusicSub_5141
	fixed_length 6
	note F#5
	note E_5
	note D_5
	note C#5
	fixed_length 3
	callsub 8, MusicSub_5141
	callsub 2, MusicSub_510D
	callsub 4, MusicSub_513B
	callsub 4, MusicSub_513E
	note E_5
	note C#5
	note E_5
	note C#5
	note E_5
	note C#5
	variable_length
	note F#5, 6
	note G_5, 24
	fixed_length 3
	callsub 4, MusicSub_5144
	callsub 4, MusicSub_514A
	callsub 4, MusicSub_5147
	callsub 2, MusicSub_513E
	note A_5
	note E_5
	note A_5
	note E_5
	note F#5
	note D_5
	note F#5
	note C#5
	callsub 2, MusicSub_5141
	fixed_length 6
	note E_5
	note D_5
	note D_5
	note C#5
	fixed_length 3
	callsub 3, MusicSub_5141
	note F#5
	note A_5
	variable_length
	note D_6, 24
	endsub

; music subroutine
MusicSub_510D:
	callsub 4, MusicSub_5141
	callsub 4, MusicSub_514A
	endsub

; music subroutine
MusicSub_5114:
	callsub 2, MusicSub_5133
	add_transpose 8
	note F#4
	note G_4
	note G#4
	note A_4
	note A#4
	note B_4
	note C_5
	note C#5
	variable_length
	endsub

; music subroutine
MusicSub_5123:
	add_transpose -12
	callsub 1, MusicSub_4F93
	add_transpose 12
	note A_3, 6
	note C#4, 3
	note E_4, 3
	note A_4, 24
	endsub

; music subroutine
MusicSub_5133:
	fixed_length 6
	note D_5
	note C#5
	note C_5
	note B_4
	add_transpose -4
	endsub

; music subroutine
MusicSub_513B:
	note E_5
	note A_4
	endsub

; music subroutine
MusicSub_513E:
	note A_4
	note E_4
	endsub

; music subroutine
MusicSub_5141:
	note D_5
	note A_4
	endsub

; music subroutine
MusicSub_5144:
	note C#5
	note A_4
	endsub

; music subroutine
MusicSub_5147:
	note E_5
	note B_4
	endsub

; music subroutine
MusicSub_514A:
	note A_4
	note D_4
	endsub

; music stream, song $0b channel 3 (Red Wharf, Ford Knocks, Jetty Jitters)
Music0B_Ch3:
	transpose 0
	instrument $cf, $50, $40
	load_wave 6
	callsub 1, MusicSub_5233
	note A_2, 24

; music stream, song $1f channel 3 (song $0b entered after its intro)
Music1F_Ch3:
	instrument $cf, $50, $40
	load_wave 6

Music0B_Ch3_Loop:
	fixed_length 24
	note A_2
	note E_2
	note A_2
	note E_2
	note A_2
	note E_2
	variable_length
	note A_2, 12
	note A_2, 6
	note B_2, 6
	note C#3, 12
	note E_2, 12
	fixed_length 24
	note A_2
	note E_2
	note A_2
	variable_length
	note E_2, 12
	callsub 1, MusicSub_5233
	rest 12
	note E_2, 12
	fixed_length 24
	note A_2
	note E_2
	note A_2
	note E_2
	note A_2
	note D_3
	note E_3
	note E_3
	note A_2
	note E_2
	note A_2
	note F#2
	note D_2
	note E_2
	note A_2
	note A_2
	note A_2
	note E_2
	note A_2
	note C#2
	note D_2
	note F#2
	note E_2
	note E_2
	note A_2
	note E_2
	note F#2
	note C#2
	note D_2
	note E_2
	note A_2
	note A_2
	variable_length
	callsub 1, MusicSub_5241
	note A_2, 12
	callsub 1, MusicSub_5282
	fixed_length 24
	callsub 3, MusicSub_5279
	rest
	callsub 3, MusicSub_5279
	rest
	callsub 4, MusicSub_5279
	variable_length
	callsub 2, MusicSub_527B
	note D_3, 12
	callsub 1, MusicSub_527B
	callsub 1, MusicSub_527D
	fixed_length 24
	note D#3
	note A#2
	note D#3
	note A#2
	note D#3
	note A#2
	variable_length
	note F_3, 12
	note E_3, 6
	note F_3, 6
	note G_3, 12
	note C_3, 12
	fixed_length 24
	note D#3
	note A#2
	note D#3
	note A#2
	variable_length
	note F_3, 12
	note F_3, 12
	fixed_length 6
	note G_3
	note F_3
	note D#3
	note D_3
	fixed_length 12
	note D#3
	note D#3
	rest
	note A#2
	fixed_length 6
	note G_2
	note F_2
	note G_2
	note G#2
	variable_length
	note A#2, 12
	note A#2, 12
	note A#2, 12
	note D#3, 24
	fixed_length 12
	note C_3
	note A#2
	note A#2
	fixed_length 6
	note C_3
	note A#2
	note G#2
	note G_2
	variable_length
	note F_2, 24
	rest 24
	fixed_length 6
	note D#2
	note F_2
	note G_2
	note G#2
	variable_length
	note A#2, 12
	note A#2, 12
	note A#2, 12
	note G_3, 24
	note G_3, 12
	note F_3, 12
	note F_3, 6
	note F_3, 6
	note D#3, 12
	note D_3, 12
	note D#3, 24
	note D#2, 24
	callsub 1, MusicSub_5241
	note C#3, 12
	callsub 1, MusicSub_5282
	jumpback Music0B_Ch3_Loop

; music subroutine
MusicSub_5233:
	fixed_length 12
	note C#3
	note B_2
	note B_2
	fixed_length 6
	note C#3
	note B_2
	note A_2
	note G#2
	variable_length
	note A_2, 24
	endsub

; music subroutine
MusicSub_5241:
	fixed_length 24
	note D_3
	note A_2
	note D_3
	note A_2
	note E_3
	note A_2
	variable_length
	note D_3, 12
	note D_3, 6
	note E_3, 6
	note F#3, 12
	note D_3, 12
	note C#3, 24
	note A_2, 24
	note E_3, 24
	note A_2, 12
	callsub 1, MusicSub_5282
	fixed_length 24
	note D_3
	note A_2
	note D_3
	note A_2
	note E_3
	note C#3
	variable_length
	note E_3, 12
	note E_3, 6
	note F#3, 6
	note G_3, 12
	note E_3, 12
	note C#3, 24
	note A_2, 24
	note E_3, 24
	endsub

; music subroutine
MusicSub_5279:
	note D_3
	endsub

; music subroutine
MusicSub_527B:
	note D_3, 12

; music subroutine
MusicSub_527D:
	note D_3, 6
	note D_3, 6
	endsub

; music subroutine
MusicSub_5282:
	fixed_length 12
	note A_3
	note F#3
	note D_3
	fixed_length 6
	note F#3
	note E_3
	note D_3
	note C#3
	variable_length
	note D_3, 12
	note D_4, 30
	note E_2, 6
	endsub

; music stream, song $0b channel 4 (Red Wharf, Ford Knocks, Jetty Jitters)
Music0B_Ch4:
	transpose 0
	rest 24
	envelope $41
	note NOISE_66, 12
	note NOISE_66, 12
	note NOISE_66, 24
	note NOISE_66, 12
	note NOISE_66, 24

; music stream, song $1f channel 4 (song $0b entered after its intro)
Music1F_Ch4:
	callsub 1, MusicSub_52A8
	jumpback Music1F_Ch4

; music subroutine
MusicSub_52A8:
	callsub 7, MusicSub_52B0
	callsub 1, MusicSub_52CB
	endsub

; music subroutine
MusicSub_52B0:
	callsub 1, MusicSub_52BD
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	envelope $15
	note NOISE_66, 12
	endsub

; music subroutine
MusicSub_52BD:
	envelope $22
	note NOISE_66, 12
	callsub 1, MusicSub_5A52
	note NOISE_63, 6
	envelope $41
	note NOISE_66, 6
	endsub

; music subroutine
MusicSub_52CB:
	callsub 1, MusicSub_52BD
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	note NOISE_63, 12
	endsub

; music subroutine
MusicSub_52D6:
	transpose 0
	envelope $33
	endsub

; music subroutine
MusicSub_52DA:
	envelope $22
	endsub

; music subroutine
MusicSub_52DD:
	envelope $24
	endsub

; music stream, song $11 channel 1 (Total Rekoil, Liftshaft Lottery, Miller Instinct)
Music11_Ch1:
	duty 0, $64
	transpose 0
	rest 192
	callsub 1, MusicSub_533E
	note C_4, 12

; music stream, song $25 channel 1 (song $11 entered after its intro)
Music25_Ch1:
	transpose 0
	callsub 2, MusicSub_53A6
	duty 1, $64
	callsub 2, MusicSub_53BD
	rest 192
	rest 144
	fixed_length 3
	duty 0, $17
	callsub 2, MusicSub_548C
	duty 0, $26
	callsub 2, MusicSub_548C
	duty 0, $45
	callsub 2, MusicSub_548C
	duty 0, $64
	callsub 2, MusicSub_548C
	variable_length
	duty 0, $74
	callsub 1, MusicSub_5407
	rest 72
	callsub 2, MusicSub_4F1C
	callsub 1, MusicSub_53E4
	rest 60
	note C_4, 20
	note C_4, 36
	note G_3, 4
	note A#3, 8
	note G_3, 4
	note C_4, 8
	note G_3, 4
	note A#3, 12
	fixed_length 3
	callsub 4, MusicSub_53EE
	variable_length
	note C_4, 72
	duty 2, $64
	callsub 1, MusicSub_533E
	note C_4, 12
	jumpback Music25_Ch1

; music subroutine
MusicSub_533E:
	note G_4, 12
	fixed_length 4
	note F#4
	note F#3
	note F#4
	note G_4
	note G_3
	note G_4
	note G_4
	note G_3
	variable_length
	note G_4, 10
	note E_4, 2
	note F_4, 4
	note F_4, 8
	note C_4, 4
	note D#4, 8
	note F_4, 16
	note F#4, 2
	note G_4, 2
	fixed_length 4
	note G_3
	note G_4
	note G_4
	note G_3
	note G_4
	note F_4
	note F_3
	note D#4
	note D#3
	note D#4
	note C_4
	note C_3
	note C_4
	note C_4
	note C_3
	variable_length
	note C_4, 16
	note G_3, 4
	note A#3, 8
	note C_4, 4
	note G_4, 12
	fixed_length 4
	note F#4
	note F#3
	note F#4
	note G_4
	note G_3
	note G_4
	note G_4
	note G_3
	variable_length
	note G_4, 12
	note F_4, 4
	note F_4, 8
	note C_4, 4
	note D#4, 8
	note F_4, 12
	fixed_length 4
	note C_4
	note G_4
	note G_3
	note G_4
	note C_5
	note C_4
	note C_5
	note F_4
	note F_3
	note D#4
	note D#3
	note D#4
	note C_4
	note C_3
	note C_4
	note C_4
	variable_length
	note A#3, 8
	note C_4, 4
	note D#4, 12
	endsub

; music subroutine
MusicSub_53A6:
	duty 0, $64
	rest 60
	callsub 1, MusicSub_53B4
	duty 0, $27
	note C_4, 12
	note C_4, 84
	endsub

; music subroutine
MusicSub_53B4:
	note C_4, 8
	note C_4, 12
	note C_4, 12
	note C_4, 4
	endsub

; music subroutine
MusicSub_53BD:
	callsub 1, MusicSub_53C9
	callsub 1, MusicSub_53B4
	callsub 1, MusicSub_53C9
	rest 36
	endsub

; music subroutine
MusicSub_53C9:
	duty 1, $64
	note F#4, 2
	note G_4, 10
	duty 1, $36
	note F#4, 2
	note G_4, 6
	duty 1, $64
	note F#4, 2
	note G_4, 10
	duty 1, $36
	note F#4, 2
	note G_4, 26
	duty 1, $64
	endsub

; music subroutine
MusicSub_53E4:
	callsub 1, MusicSub_53F1
	callsub 3, MusicSub_53EE
	variable_length
	note C_4, 12
	endsub

; music subroutine
MusicSub_53EE:
	note C_4
	note G_3
	endsub

; music subroutine
MusicSub_53F1:
	note C_4, 20
	note C_4, 36
	note G_3, 4
	note A#3, 8
	note G_3, 4
	note C_4, 8
	note G_3, 4
	note D#4, 12
	fixed_length 3
	callsub 1, MusicSub_53EE
	endsub

; music subroutine
MusicSub_5407:
	note G_4, 24
	note G_4, 30
	note E_4, 2
	note F_4, 4
	note F_4, 8
	note C_4, 4
	note D#4, 8
	note F_4, 14
	note F#4, 2
	note G_4, 12
	note G_4, 12
	note F_4, 8
	note D#4, 12
	note C_4, 36
	note G_3, 4
	note A#3, 8
	note C_4, 4
	note G_4, 24
	note G_4, 32
	note F_4, 4
	note F_4, 8
	note C_4, 4
	note D#4, 8
	note F_4, 12
	note C_4, 4
	note G_4, 12
	note C_5, 12
	note F_4, 8
	note D#4, 10
	note C_4, 10
	note C_4, 4
	note C_4, 4
	note A#3, 8
	note C_4, 4
	note D#4, 12
	note C_4, 12
	callsub 1, MusicSub_53E4
	rest 10
	note F_4, 2
	note F#4, 12
	note F_4, 12
	note D#4, 8
	note C_4, 16
	callsub 1, MusicSub_53F1
	variable_length
	note C_4, 6
	note A#3, 12
	note G_3, 8
	note F#3, 12
	note F_3, 36
	note C_4, 16
	callsub 1, MusicSub_53E4
	rest 60
	note C_4, 20
	note C_4, 36
	note G_3, 4
	note A#3, 8
	note G_3, 4
	note C_4, 8
	note G_3, 4
	note A#3, 12
	fixed_length 3
	callsub 3, MusicSub_53EE
	variable_length
	note C_4, 6
	endsub

; music subroutine
MusicSub_548C:
	note G_4
	note C_5
	endsub

; music stream, song $11 channel 2 (Total Rekoil, Liftshaft Lottery, Miller Instinct)
Music11_Ch2:
	transpose 0
	duty 0, $25
	rest 201
	callsub 1, MusicSub_533E
	note C_4, 3

; music stream, song $25 channel 2 (song $11 entered after its intro)
Music25_Ch2:
	transpose 0
	callsub 2, MusicSub_54BF
	add_transpose 12
	callsub 1, MusicSub_54EB
	note F_3, 24
	add_transpose -12
	note E_3, 3
	note F_3, 21
	callsub 1, MusicSub_54EB
	note F_3, 20
	note A#2, 37
	duty 0, $35
	callsub 1, MusicSub_5407
	rest 63
	duty 2, $66
	callsub 6, MusicSub_5526
	jumpback Music25_Ch2

; music subroutine
MusicSub_54BF:
	callsub 1, MusicSub_54D3
	duty 1, $64
	add_transpose -5
	callsub 1, MusicSub_53B4
	add_transpose 5
	callsub 1, MusicSub_54D3
	note G_3, 3
	note C_4, 33
	endsub

; music subroutine
MusicSub_54D3:
	fixed_length 3
	duty 1, $62
	note G_3
	callsub 3, MusicSub_54E6
	note C_4
	duty 1, $62
	note G_3
	callsub 5, MusicSub_54E6
	note C_4
	variable_length
	endsub

; music subroutine
MusicSub_54E6:
	duty 1, $42
	note C_4
	note G_3
	endsub

; music subroutine
MusicSub_54EB:
	callsub 1, MusicSub_5516
	callsub 1, MusicSub_550B
	note C_3, 20
	duty 2, $66
	note C_3, 4
	note D#3, 8
	note C_3, 4
	note F_3, 12
	note F#3, 12
	callsub 1, MusicSub_5516
	note C_3, 12
	note G_2, 20
	note G_3, 4
	note F#3, 12
	endsub

; music subroutine
MusicSub_550B:
	duty 2, $66
	note C_3, 12
	duty 2, $46
	note C_3, 12
	note C_3, 12
	endsub

; music subroutine
MusicSub_5516:
	callsub 1, MusicSub_550B
	note C_3, 24
	duty 2, $66
	note G_2, 8
	note A#2, 12
	note G_2, 4
	note A#2, 12
	endsub

; music subroutine
MusicSub_5526:
	callsub 1, MusicSub_5537
	note C_3, 16
	note D#3, 8
	note F_3, 4
	callsub 1, MusicSub_5537
	note F#3, 16
	note F_3, 12
	endsub

; music subroutine
MusicSub_5537:
	callsub 1, MusicSub_5546
	note C_3, 8
	note C_3, 12
	note C_3, 4
	callsub 2, MusicSub_5546
	note C_3, 8
	endsub

; music subroutine
MusicSub_5546:
	note C_3, 8
	note C_3, 4
	endsub

; music stream, song $11 channel 3 (Total Rekoil, Liftshaft Lottery, Miller Instinct)
Music11_Ch3:
	transpose 0
	callsub 3, MusicSub_4F1C

; music stream, song $25 channel 3 (song $11 entered after its intro)
Music25_Ch3:
	transpose 0
	load_wave 6
	callsub 1, MusicSub_556E
	instrument $a0, $40, $40
	callsub 1, MusicSub_55AA
	callsub 1, MusicSub_556E
	instrument $a0, $40, $40
	callsub 1, MusicSub_55DA
	callsub 2, MusicSub_55AA
	callsub 3, MusicSub_556E
	jumpback Music25_Ch3

; music subroutine
MusicSub_556E:
	callsub 1, MusicSub_5597
	callsub 1, MusicSub_559F
	note C_3, 56
	note A#2, 12
	note C_3, 4
	note C#3, 12
	callsub 1, MusicSub_5597
	callsub 1, MusicSub_559F
	note C_3, 54
	instrument $c0, $40, $40
	note F_3, 3
	note G_3, 3
	note F_3, 8
	note D#3, 4
	instrument $90, $40, $40
	note C_3, 12
	endsub

; music subroutine
MusicSub_5597:
	callsub 1, MusicSub_559F
	note C_3, 68
	note A#2, 16
	endsub

; music subroutine
MusicSub_559F:
	instrument $b4, $40, $40
	note C_3, 12
	instrument $90, $40, $40
	endsub

; music subroutine
MusicSub_55AA:
	note C_3, 24
	note A#2, 24
	note G#2, 20
	note G_2, 8
	note G_2, 8
	note A#2, 12
	note C_3, 24
	note A#2, 24
	note G#2, 12
	note C#3, 8
	note E_3, 4
	note D#3, 8
	note C_3, 16
	fixed_length 24
	note C_3
	note A#2
	note G#2
	note G_2
	variable_length
	note F_2, 12
	note F_2, 12
	note F_2, 8
	note F#2, 12
	instrument $88, $40, $40
	note G_2, 52
	endsub

; music subroutine
MusicSub_55DA:
	callsub 1, MusicSub_5606
	callsub 1, MusicSub_55FA
	note C_3, 4
	note D#3, 8
	note C_3, 4
	note F_3, 12
	note F#3, 12
	callsub 1, MusicSub_5606
	note C_3, 12
	note G_2, 20
	note G_3, 4
	note F#3, 12
	note F_3, 20
	note A#2, 28
	endsub

; music subroutine
MusicSub_55FA:
	volume 4
	note C_3, 12
	volume 5
	note C_3, 12
	note C_3, 12
	note C_3, 20
	volume 4
	endsub

; music subroutine
MusicSub_5606:
	callsub 1, MusicSub_55FA
	rest 4
	note G_2, 8
	note A#2, 12
	note G_2, 4
	note A#2, 12
	endsub

; music stream, song $11 channel 4 (Total Rekoil, Liftshaft Lottery, Miller Instinct); song $25 channel 4 (song $11 entered after its intro)
Music11_Ch4:
	transpose 0
	callsub 1, MusicSub_561A
	jumpback Music11_Ch4

; music subroutine
MusicSub_561A:
	callsub 3, MusicSub_562D
	note NOISE_66, 4
	note NOISE_66, 4
	callsub 1, MusicSub_563D
	callsub 3, MusicSub_562D
	note NOISE_66, 8
	callsub 1, MusicSub_563D
	endsub

; music subroutine
MusicSub_562D:
	envelope $32
	note NOISE_66, 8
	note NOISE_66, 4
	callsub 1, MusicSub_5A52
	note NOISE_63, 8
	envelope $32
	note NOISE_66, 4
	endsub

; music subroutine
MusicSub_563D:
	note NOISE_66, 4
	envelope $63
	note NOISE_63, 8
	note NOISE_63, 4
	endsub

; music stream, song $19 channel 1 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch1:
	duty 0, $a2
	transpose -12
	callsub 1, MusicSub_565A
	note D#5, 36
	fixed_length 3
	duty 0, $82
	callsub 6, MusicSub_5669
	callsub 1, MusicSub_566C
	music_end

; music subroutine
MusicSub_565A:
	note F_5, 6
	note G_5, 6
	fixed_length 12
	note G#5
	note G_5
	note F_5
	note D_5
	note A#4
	note C#5
	note D_5
	variable_length
	endsub

; music subroutine
MusicSub_5669:
	note C#4
	note C#5
	endsub

; music subroutine
MusicSub_566C:
	fixed_length 4
	note C#4
	note C#5
	note A#4
	note G#4
	note D#4
	note C#4
	variable_length
	note A#3, 120
	endsub

; music stream, song $19 channel 2 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch2:
	duty 1, $34
	transpose -12
	rest 9
	callsub 1, MusicSub_565A
	note D#5, 27
	duty 1, $34
	fixed_length 3
	callsub 6, MusicSub_5690
	variable_length
	rest 9
	callsub 1, MusicSub_566C
	music_end

; music subroutine
MusicSub_5690:
	note G_4
	note A#4
	endsub

; music stream, song $19 channel 3 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch3:
	rest 12
	instrument $b8, $50, $40
	load_wave 3
	note A#2, 24
	note A#2, 24
	note A#2, 12
	note C#3, 12
	note D_3, 12
	note D#3, 36
	fixed_length 12
	instrument $81, $50, $40
	note D#2
	instrument $81, $60, $40
	note D#2
	note D#2
	instrument $81, $70, $40
	note D#2
	note D#2
	music_end

; music stream, song $19 channel 4 (life lost jingle (00:0ed5, 05:5196))
Music19_Ch4:
	callsub 1, MusicSub_56E1
	callsub 1, MusicSub_52D6
	envelope $22
	note NOISE_66, 24
	callsub 1, MusicSub_56F3
	note NOISE_66, 12
	note NOISE_66, 12
	callsub 1, MusicSub_56F3
	note NOISE_66, 24
	envelope $22
	note NOISE_66, 12
	callsub 1, MusicSub_56E1
	callsub 3, MusicSub_56EB
	callsub 1, MusicSub_5A52
	note NOISE_63, 120
	music_end

; music subroutine
MusicSub_56E1:
	callsub 1, MusicSub_5F69
	note NOISE_63, 4
	note NOISE_63, 4
	note NOISE_63, 4
	endsub

; music subroutine
MusicSub_56EB:
	note NOISE_63, 12
	note NOISE_63, 12
	callsub 1, MusicSub_56E1
	endsub

; music subroutine
MusicSub_56F3:
	callsub 1, MusicSub_5A52
	note NOISE_63, 24
	envelope $22
	endsub

; music subroutine
MusicSub_56FB:
	transpose 0
	envelope $81
	note NOISE_48, 6
	endsub

; music subroutine
MusicSub_5701:
	envelope $91
	note NOISE_48, 12
	endsub

; music subroutine
MusicSub_5706:
	transpose 0
	envelope $81
	note NOISE_48
	endsub

; music subroutine
MusicSub_570B:
	envelope $84
	note NOISE_48
	endsub

; music stream, song $03 channel 1 (file select (02:7ce2))
Music03_Ch1:
	transpose 0
	duty 2, $93
	callsub 1, MusicSub_5774

Music03_Ch1_Loop:
	callsub 1, MusicSub_5783
	note F#4, 30
	note D_4, 18
	note A_3, 48
	callsub 1, MusicSub_5796
	rest 24
	note E_4, 12
	note A_4, 6
	note C#5, 78
	note B_4, 12
	note C#5, 6
	note D_5, 18
	note C#5, 24
	note B_4, 12
	note A_4, 18
	note E_4, 18
	note C#4, 12
	note A_4, 12
	note C#5, 6
	note E_5, 6
	note A_5, 120
	duty 0, $93
	callsub 1, MusicSub_578B
	duty 2, $94
	rest 48
	note F#4, 12
	note G#4, 6
	note A_4, 54
	duty 0, $93
	callsub 1, MusicSub_5796
	duty 2, $93
	rest 24
	note E_4, 12
	note D_4, 6
	note E_4, 12
	note C#4, 66
	duty 0, $93
	note G#4, 12
	note A_4, 6
	note B_4, 18
	note A_4, 24
	note G#4, 12
	callsub 1, MusicSub_5774
	duty 2, $93
	jumpback Music03_Ch1_Loop

; music subroutine
MusicSub_5774:
	note A_4, 18
	note E_4, 18
	note C#4, 12
	note A_3, 12
	note C#4, 6
	note E_4, 6
	note A_4, 24
	endsub

; music subroutine
MusicSub_5783:
	callsub 1, MusicSub_578B
	note G#4, 12
	note A_4, 12
	endsub

; music subroutine
MusicSub_578B:
	rest 24
	note C#4, 12
	note D_4, 6
	note E_4, 12
	note A_4, 18
	endsub

; music subroutine
MusicSub_5796:
	callsub 1, MusicSub_5783
	note B_4, 30
	note G#4, 18
	note E_4, 72
	note A_4, 12
	note G#4, 6
	note A_4, 12
	note F#4, 42
	endsub

; music stream, song $03 channel 2 (file select (02:7ce2))
Music03_Ch2:
	transpose 0
	duty 1, $54
	callsub 1, MusicSub_57D5

Music03_Ch2_Loop:
	callsub 1, MusicSub_57B8
	rest 96
	callsub 1, MusicSub_57B8
	jumpback Music03_Ch2_Loop

; music subroutine
MusicSub_57B8:
	callsub 3, MusicSub_57D5
	add_transpose 2
	callsub 1, MusicSub_57D5
	add_transpose -5
	callsub 1, MusicSub_57D5
	add_transpose 3
	callsub 1, MusicSub_57D5
	add_transpose -1
	callsub 1, MusicSub_57D5
	add_transpose 1
	callsub 1, MusicSub_57D5
	endsub

; music subroutine
MusicSub_57D5:
	note A_4, 12
	note A_3, 6
	note A_3, 6
	note A_4, 12
	note A_3, 6
	note A_4, 12
	note A_4, 6
	note A_3, 6
	note A_3, 6
	note A_4, 24
	endsub

; music stream, song $03 channel 3 (file select (02:7ce2))
Music03_Ch3:
	transpose 0
	instrument $d8, $50, $40
	load_wave 3
	callsub 1, MusicSub_5800
	note E_2, 12

Music03_Ch3_Loop:
	callsub 1, MusicSub_581E
	rest 96
	callsub 1, MusicSub_581E
	jumpback Music03_Ch3_Loop

; music subroutine
MusicSub_5800:
	note A_2, 18
	note E_2, 6
	note E_2, 18
	note A_2, 12
	note A_2, 12
	note E_2, 6
	note A_2, 12
	endsub

; music subroutine
MusicSub_580F:
	note E_2, 18
	note B_2, 6
	note B_2, 18
	note E_2, 12
	note E_2, 12
	note B_2, 6
	note E_2, 12
	endsub

; music subroutine
MusicSub_581E:
	callsub 1, MusicSub_5800
	note C#3, 12
	add_transpose 5
	callsub 1, MusicSub_5800
	add_transpose -5
	note C#3, 12
	callsub 1, MusicSub_5800
	note G#2, 12
	callsub 1, MusicSub_580F
	note D#2, 12
	note D_2, 18
	note A_2, 6
	note A_2, 18
	note D_3, 12
	note D_3, 12
	note A_2, 6
	note D_3, 12
	note C#3, 12
	callsub 1, MusicSub_5800
	note G#2, 12
	callsub 1, MusicSub_580F
	note G#2, 12
	callsub 1, MusicSub_5800
	note E_2, 12
	endsub

; music stream, song $03 channel 4 (file select (02:7ce2))
Music03_Ch4:
	callsub 1, MusicSub_5884

Music03_Ch4_Loop:
	callsub 28, MusicSub_58A2
	callsub 1, MusicSub_5884
	callsub 1, MusicSub_5F69
	note NOISE_63, 24
	note NOISE_63, 24
	envelope $14
	callsub 1, MusicSub_58C6
	envelope $24
	callsub 1, MusicSub_58C6
	envelope $25
	callsub 1, MusicSub_58C6
	envelope $26
	callsub 1, MusicSub_58C6
	callsub 28, MusicSub_58A2
	callsub 1, MusicSub_5884
	jumpback Music03_Ch4_Loop

; music subroutine
MusicSub_5884:
	callsub 2, MusicSub_58A2
	envelope $12
	note NOISE_66, 6
	envelope $32
	note NOISE_66, 12
	callsub 1, MusicSub_52DA
	note NOISE_66, 6
	envelope $34
	note NOISE_66, 12
	callsub 1, MusicSub_5F69
	note NOISE_63, 6
	envelope $32
	note NOISE_50, 6
	endsub

; music subroutine
MusicSub_58A2:
	callsub 1, MusicSub_5F69
	note NOISE_63, 12

MusicSub_58A7:
	envelope $32
	note NOISE_66, 6
	note NOISE_66, 6
	endsub

; music subroutine data never reached from any song
UnusedMusic_58AE:
	callsub 1, MusicSub_5A52
	note NOISE_66, 6
	callsub 3, UnusedMusic_58B9
	note NOISE_66, 6
	endsub

UnusedMusic_58B9:
	envelope $32
	note NOISE_66, 6
	callsub 1, MusicSub_52DA
	note C#6, 6
	callsub 1, MusicSub_58A7
	endsub

; music subroutine
MusicSub_58C6:
	note NOISE_66, 4
	note NOISE_66, 4
	note NOISE_66, 4
	endsub

; music stream, song $05 channel 1 (shop (02:6ef3, 02:7f6f))
Music05_Ch1:
	transpose 0
	duty 2, $b2
	rest 9
	callsub 1, MusicSub_58DA

Music05_Ch1_Loop:
	callsub 1, MusicSub_5906
	jumpback Music05_Ch1_Loop

; music subroutine
MusicSub_58DA:
	callsub 2, MusicSub_58EB
	note F#4, 2
	note G_4, 6
	note A_3, 2
	note A#3, 2
	note B_3, 6
	callsub 1, MusicSub_58F8
	endsub

; music subroutine
MusicSub_58EB:
	note G_4, 12
	note G_4, 6
	note A_3, 3
	note A#3, 3
	note B_3, 6
	note G_3, 6
	endsub

; music subroutine
MusicSub_58F8:
	note G_4, 12
	add_transpose -1
	callsub 2, MusicSub_5992
	add_transpose 1
	note G#4, 2
	note A_4, 4
	endsub

; music subroutine
MusicSub_5906:
	rest 18
	callsub 1, MusicSub_5992
	note G_4, 18
	note D#4, 2
	note E_4, 10
	note D_4, 6
	note G_4, 12
	note E_4, 6
	note G_4, 12
	callsub 1, MusicSub_5992
	note D_4, 6
	note G_4, 12
	callsub 2, MusicSub_5992
	note A#4, 6
	note F#4, 2
	note G_4, 10
	note E_4, 6
	note G_4, 36
	fixed_length 6
	note G_4
	note C#4
	note D_4
	note G_4
	note C#4
	note D_4
	variable_length
	note G_4, 12
	note F#4, 2
	note G_4, 16
	note F#4, 2
	note G_4, 4
	callsub 1, MusicSub_5992
	note G_4, 18
	note D_4, 2
	note D#4, 10
	note E_4, 6
	note G_4, 12
	note D#4, 6
	note E_4, 12
	callsub 1, MusicSub_5992
	note E_4, 6
	note G_4, 12
	callsub 2, MusicSub_5992
	note A_4, 2
	note A#4, 4
	note G_4, 12
	note D#4, 2
	note E_4, 4
	note G_4, 36
	note G_4, 12
	note G_4, 18
	note G_4, 18
	note G_4, 6
	note A_4, 48
	note F_4, 2
	note F#4, 4
	note G#4, 2
	note A_4, 10
	note G_4, 54
	note E_4, 6
	note G_4, 12
	note E_4, 24
	note A#4, 18
	note G_4, 18
	note E_4, 12
	note D_4, 6
	note G_4, 12
	note D#4, 2
	note E_4, 4
	callsub 1, MusicSub_58F8
	endsub

; music subroutine
MusicSub_5992:
	note A_4, 2
	note A#4, 16
	endsub

; music stream, song $05 channel 2 (shop (02:6ef3, 02:7f6f))
Music05_Ch2:
	transpose 0
	duty 2, $45
	rest 18
	callsub 1, MusicSub_58DA

Music05_Ch2_Loop:
	callsub 1, MusicSub_5906
	jumpback Music05_Ch2_Loop

; music stream, song $05 channel 3 (shop (02:6ef3, 02:7f6f))
Music05_Ch3:
	transpose 0
	instrument $dc, $40, $40
	load_wave 2
	rest 9
	callsub 4, MusicSub_59EE
	callsub 1, MusicSub_59F3

Music05_Ch3_Loop:
	callsub 13, MusicSub_59EE
	note A_2, 12
	note A_2, 6
	note A#2, 12
	note A#2, 6
	note B_2, 12
	note B_2, 6
	add_transpose 5
	callsub 8, MusicSub_59EE
	add_transpose -5
	callsub 5, MusicSub_59EE
	note A_2, 12
	note A_2, 6
	note B_2, 12
	note B_2, 6
	note C_3, 12
	note C_3, 6
	add_transpose 7
	callsub 4, MusicSub_59EE
	add_transpose -2
	callsub 4, MusicSub_59EE
	add_transpose -5
	callsub 4, MusicSub_59EE
	callsub 1, MusicSub_59F3
	jumpback Music05_Ch3_Loop

; music subroutine
MusicSub_59EE:
	note G_2, 12
	note G_2, 6
	endsub

; music subroutine
MusicSub_59F3:
	note G_2, 12
	note C_3, 6
	note C#3, 12
	note D_3, 18
	note D_3, 6
	note D_3, 12
	note D_3, 6
	endsub

; music stream, song $05 channel 4 (shop (02:6ef3, 02:7f6f))
Music05_Ch4:
	callsub 1, MusicSub_5A0D
	callsub 1, MusicSub_5A19

Music05_Ch4_Loop:
	callsub 6, MusicSub_5A19
	jumpback Music05_Ch4_Loop

; music subroutine
MusicSub_5A0D:
	callsub 1, MusicSub_5A52
	note NOISE_63, 3
	envelope $71
	note NOISE_69, 3
	note NOISE_69, 3
	endsub

; music subroutine
MusicSub_5A19:
	callsub 1, MusicSub_5A2F
	envelope $12
	note NOISE_63, 9
	envelope $82
	note NOISE_63, 6
	callsub 1, MusicSub_5A2F
	envelope $12
	note NOISE_63, 6
	callsub 1, MusicSub_5A0D
	endsub

; music subroutine
MusicSub_5A2F:
	callsub 1, MusicSub_56FB
	envelope $11
	note NOISE_48, 6
	envelope $32
	note NOISE_66, 6
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	note NOISE_48, 6
	callsub 1, MusicSub_56FB
	callsub 1, MusicSub_5A52
	note NOISE_63, 6
	envelope $35
	note NOISE_66, 6
	envelope $81
	note NOISE_63, 3
	endsub

; music subroutine
MusicSub_5A52:
	transpose 0
	envelope $82
	endsub

; music stream, song $02 channel 1 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch1:
	duty 2, $b2
	callsub 1, MusicSub_5A5C
	music_end

; music subroutine
MusicSub_5A5C:
	transpose 0
	fixed_length 6
	note G#3
	note A_3
	note C_4
	note D_4
	note C_4
	note D#4
	variable_length
	note D_4, 12
	note C_4, 24
	rest 30
	rest 12
	note G_3, 6
	note G_3, 6
	note B_3, 6
	note C_4, 12
	note C#4, 6
	note D_4, 18
	note A#3, 6
	note B_3, 12
	note D_4, 12
	rest 12
	note E_4, 6
	note E_4, 6
	note F_4, 6
	note E_4, 12
	note C_4, 12
	rest 12
	note G#3, 6
	note A_3, 12
	note C_4, 12
	rest 8
	note D_4, 4
	note E_4, 12
	note E_4, 12
	note D_4, 6
	note C_4, 6
	rest 6
	note D_4, 12
	note D_4, 6
	note D_4, 12
	note C_4, 6
	note B_3, 6
	note C_4, 12
	fixed_length 6
	note C_4
	note C_4
	note D_4
	note E_4
	note D_4
	note C_4
	rest
	note C_4
	variable_length
	note D_4, 1
	note D#4, 5
	note D_4, 6
	rest 6
	note C_4, 6
	note A_3, 6
	note C_4, 6
	rest 12
	note D#4, 12
	note E_4, 6
	note G_4, 18
	rest 12
	note G#4, 12
	note A_4, 6
	note B_4, 18
	rest 12
	note A_4, 6
	note C_5, 6
	note C#5, 4
	note D_5, 4
	note C_5, 4
	note A_4, 6
	note C_5, 6
	note D_5, 2
	note D#5, 10
	note D_5, 12
	note C_5, 6
	note A_4, 18
	rest 6
	note D#4, 6
	note E_4, 6
	note G_4, 6
	note D#4, 4
	note E_4, 4
	note D_4, 4
	fixed_length 6
	note C_4
	note A_3
	rest
	note A#3
	note B_3
	note D_4
	variable_length
	note A#3, 4
	note B_3, 4
	note A#3, 4
	note A_3, 6
	note G_3, 6
	note A_3, 12
	note C_4, 10
	note D_4, 2
	note D#4, 6
	note D_4, 12
	note C_4, 6
	rest 6
	note C_4, 6
	note D_4, 6
	note D#4, 6
	note E_4, 6
	note G_4, 6
	note A_4, 6
	note G_4, 6
	rest 6
	note D#4, 6
	note E_4, 6
	note G_4, 6
	note D#4, 4
	note E_4, 4
	note D_4, 4
	note C_4, 6
	note A_3, 6
	rest 6
	note A#3, 6
	note B_3, 6
	note D_4, 6
	note A#3, 4
	note B_3, 4
	note A#3, 4
	note A_3, 6
	note G_3, 6
	note A_3, 12
	note C_4, 12
	note D#4, 2
	note E_4, 4
	note D_4, 12
	note C_4, 6
	rest 18
	note A_4, 2
	note A#4, 2
	note B_4, 2
	note C_5, 24
	endsub

; music stream, song $02 channel 2 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch2:
	duty 2, $54
	rest 9
	callsub 1, MusicSub_5A5C
	music_end

; music stream, song $02 channel 3 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch3:
	transpose 0
	load_wave 3
	rest 6
	instrument $d8, $40, $40
	callsub 1, MusicSub_5B86
	music_end

; music subroutine data never reached from any song
UnusedMusic_5B7B:
	instrument $f9, $60, $40
	rest 12
	note C_4, 6
	note C_4, 6
	endsub

; music subroutine
MusicSub_5B86:
	callsub 1, MusicSub_5BE8
	note A_2, 12
	note A#2, 6
	note B_2, 6
	callsub 1, MusicSub_5BF7
	add_transpose -5
	callsub 1, MusicSub_5BF7
	add_transpose 2
	callsub 1, MusicSub_5BF7
	add_transpose -4
	callsub 1, MusicSub_5BF7
	add_transpose 7
	callsub 1, MusicSub_5C02
	note F_2, 12
	fixed_length 6
	note F_2
	note F#2
	note G_2
	note A#2
	note B_2
	note C_3
	rest
	note C_3
	fixed_length 12
	note G_2
	note A_2
	note B_2
	note C_3
	note C_3
	note C_3
	variable_length
	note C_3, 6
	note D#2, 6
	note E_2, 12
	note E_2, 12
	note E_2, 12
	note E_2, 12
	add_transpose -7
	callsub 1, MusicSub_5BF7
	add_transpose 7
	note F#2, 12
	note F#2, 12
	note F#2, 12
	note F#2, 12
	callsub 1, MusicSub_5C02
	callsub 1, MusicSub_5BE8
	note A_2, 12
	note G_2, 12
	callsub 1, MusicSub_5C02
	callsub 1, MusicSub_5BE8
	note C_3, 24
	endsub

; music subroutine
MusicSub_5BE8:
	note F_2, 12
	note F_2, 12
	note G_2, 12
	note G_2, 12
	note C_3, 6
	note C_3, 6
	note G_2, 12
	endsub

; music subroutine
MusicSub_5BF7:
	note C_3, 12
	note C_3, 12
	note C_3, 12
	note C_3, 6
	note C_3, 6
	endsub

; music subroutine
MusicSub_5C02:
	note C_3, 12
	note C_3, 12
	note C_3, 12
	note F_2, 6
	note F#2, 6
	note G_2, 12
	note G_2, 12
	note G_2, 12
	note G_2, 6
	note F#2, 6
	endsub

; music stream, song $02 channel 4 (title screen (05:40a5) and the menu at 05:5799)
Music02_Ch4:
	transpose 0
	envelope $41
	callsub 2, MusicSub_5C55
	callsub 20, MusicSub_5C48
	envelope $41
	note NOISE_66, 6
	callsub 1, MusicSub_5C59
	callsub 1, MusicSub_56FB
	envelope $41
	note NOISE_66, 18
	envelope $41
	music_end

; music subroutine data never reached from any song
UnusedMusic_5C32:
	callsub 2, UnusedMusic_5C41
	callsub 6, UnusedMusic_5C45
	note NOISE_66, 5
	note NOISE_66, 2
	note NOISE_66, 2
	note NOISE_66, 3
	endsub

UnusedMusic_5C41:
	note NOISE_66, 12
	note NOISE_66, 6

UnusedMusic_5C45:
	note NOISE_66, 6
	endsub

; music subroutine
MusicSub_5C48:
	envelope $41
	note NOISE_66, 6
	note NOISE_66, 6
	callsub 1, MusicSub_56FB
	envelope $41
	note NOISE_66, 6

; music subroutine
MusicSub_5C55:
	envelope $16
	note NOISE_50, 6

; music subroutine
MusicSub_5C59:
	envelope $41
	note NOISE_66, 6
	callsub 1, MusicSub_56FB
	envelope $41
	note NOISE_66, 6
	endsub

; music stream, song $0c channel 1 (Koco Channel, Riverbank Riot, Surface Tension)
Music0C_Ch1:
	transpose 0
	callsub 8, MusicSub_5CFD

; music stream, song $20 channel 1 (song $0c entered after its intro)
Music20_Ch1:
	callsub 4, MusicSub_5CFD
	duty 1, $48
	note A_2, 144
	note C_3, 48
	callsub 1, MusicSub_5D1E
	callsub 1, MusicSub_5D3B
	fixed_length 6
	duty 2, $74
	note G_4
	duty 2, $55
	note E_4
	duty 2, $74
	note F#4
	duty 2, $55
	note G_4
	variable_length
	callsub 2, MusicSub_5D1E
	callsub 1, MusicSub_5D71
	duty 0, $55
	callsub 10, MusicSub_5D4F
	duty 2, $52
	callsub 8, MusicSub_5D86
	callsub 2, MusicSub_5D64
	variable_length
	note C#4, 12
	note A_3, 6
	note E_4, 6
	rest 6
	note E_4, 12
	note A_3, 6
	note C#4, 3
	duty 1, $62
	note A_3, 3
	note C#4, 6
	duty 1, $82
	note A_3, 12
	fixed_length 3
	duty 1, $82
	note E_3
	duty 1, $62
	note A_3
	note E_3
	note A_3
	duty 1, $82
	note A_3
	duty 1, $62
	note E_3
	variable_length
	note A_3, 6
	duty 1, $82
	note C#4, 12
	callsub 1, MusicSub_5D64
	duty 1, $82
	note B_3
	duty 1, $62
	note G#3
	note B_3
	note G#3
	note B_3
	note G#3
	duty 1, $82
	fixed_length 6
	note F#4
	note E_4
	note C#4
	variable_length
	note A_3, 12
	fixed_length 3
	callsub 2, MusicSub_5D9A
	variable_length
	duty 1, $82
	callsub 1, MusicSub_5E71
	callsub 1, MusicSub_5E58
	duty 2, $28
	note D_3, 192
	rest 192
	duty 2, $52
	add_transpose -7
	callsub 8, MusicSub_5D86
	jumpback Music0C_Ch1

; music subroutine
MusicSub_5CFD:
	duty 2, $64
	note E_3, 12
	duty 1, $45
	note E_3, 12
	duty 0, $36
	note E_3, 12
	callsub 2, MusicSub_5D15
	duty 2, $63
	note E_3, 6
	duty 0, $35
	note E_3, 6
	endsub

; music subroutine
MusicSub_5D15:
	duty 2, $62
	note E_3, 6
	duty 1, $37
	note E_3, 18
	endsub

; music subroutine
MusicSub_5D1E:
	duty 2, $54
	note E_4, 12
	callsub 3, MusicSub_5D2E
	duty 2, $64
	note D_4, 6
	duty 2, $45
	note E_4, 6
	endsub

; music subroutine
MusicSub_5D2E:
	duty 2, $54
	note E_4, 6
	duty 2, $45
	note E_4, 6
	duty 1, $36
	note E_4, 12
	endsub

; music subroutine
MusicSub_5D3B:
	duty 2, $64
	note E_4, 6
	duty 2, $45
	note D_4, 6
	callsub 2, MusicSub_5D2E
	duty 2, $64
	note E_4, 6
	duty 2, $45
	note E_4, 6
	endsub

; music subroutine
MusicSub_5D4F:
	note E_4, 6
	note A_3, 6
	note D_4, 12
	note D_4, 12
	note A_3, 6
	note E_4, 12
	note A_3, 6
	note D_4, 18
	note A_3, 6
	note G_4, 12
	endsub

; music subroutine
MusicSub_5D64:
	fixed_length 3
	duty 1, $72
	note A_3
	duty 1, $52
	note E_3
	note A_3
	note E_3
	duty 1, $72
	endsub

; music subroutine
MusicSub_5D71:
	duty 2, $62
	callsub 1, MusicSub_5D86

; music subroutine
MusicSub_5D76:
	duty 1, $72
	callsub 1, MusicSub_5D86
	duty 0, $82
	callsub 1, MusicSub_5D86
	duty 2, $72
	callsub 1, MusicSub_5D86
	endsub

; music subroutine
MusicSub_5D86:
	fixed_length 6
	note A_2
	note A_2
	note A_3
	note A_2
	note A_2
	note A_3
	note A_2
	note A_2
	variable_length
	endsub

; music subroutine
MusicSub_5D91:
	duty 2, $82
	callsub 1, MusicSub_5D86
	callsub 1, MusicSub_5D76
	endsub

; music subroutine
MusicSub_5D9A:
	duty 1, $72
	note A_3
	duty 1, $52
	note C#3
	note A_3
	note C#3
	endsub

; music stream, song $0c channel 2 (Koco Channel, Riverbank Riot, Surface Tension)
Music0C_Ch2:
	transpose -7
	callsub 8, MusicSub_5CFD

; music stream, song $20 channel 2 (song $0c entered after its intro)
Music20_Ch2:
	transpose -7
	callsub 4, MusicSub_5CFD
	transpose 0
	duty 2, $28
	note A_3, 144
	note C_4, 48
	add_transpose 5
	callsub 1, MusicSub_5D1E
	callsub 1, MusicSub_5D3B
	add_transpose -5
	fixed_length 6
	duty 2, $64
	note C_5
	duty 2, $45
	note A_4
	duty 2, $64
	note B_4
	duty 2, $45
	note C_5
	variable_length
	add_transpose 5
	callsub 2, MusicSub_5D1E
	add_transpose -5
	rest 192
	callsub 2, MusicSub_5D91
	callsub 1, MusicSub_5DF3
	callsub 2, MusicSub_5D91
	callsub 2, MusicSub_4F1C
	duty 2, $52
	callsub 8, MusicSub_5D86
	add_transpose -7
	callsub 4, MusicSub_5D86
	callsub 1, MusicSub_5DF3
	callsub 2, MusicSub_4F1C
	jumpback Music0C_Ch2

; music subroutine
MusicSub_5DF3:
	duty 1, $36
	callsub 2, MusicSub_5E08
	duty 1, $55
	callsub 2, MusicSub_5E08
	duty 1, $64
	callsub 2, MusicSub_5E08
	duty 1, $83
	callsub 2, MusicSub_5E08
	endsub

; music subroutine
MusicSub_5E08:
	fixed_length 6
	note A_3
	note A_2
	note G_3
	note A_2
	variable_length
	endsub

; music stream, song $0c channel 3 (Koco Channel, Riverbank Riot, Surface Tension)
Music0C_Ch3:
	instrument $d0, $40, $40
	transpose 0
	callsub 1, MusicSub_5E80

; music stream, song $20 channel 3 (song $0c entered after its intro)
Music20_Ch3:
	load_wave 6
	instrument $bc, $40, $40
	callsub 1, MusicSub_5ECA
	callsub 1, MusicSub_5EF5
	callsub 1, MusicSub_5F0F
	callsub 5, MusicSub_5EF5
	callsub 1, MusicSub_5F0F
	callsub 1, MusicSub_5E3D
	callsub 3, MusicSub_4F1C
	add_transpose 5
	callsub 1, MusicSub_5EF5
	callsub 1, MusicSub_5E3D
	jumpback Music0C_Ch3

; music subroutine
MusicSub_5E3D:
	load_wave 6
	callsub 1, MusicSub_5E69
	fixed_length 12
	note E_3
	note A_3
	note C#4
	note A_3
	variable_length
	note B_3, 6
	note B_3, 12
	note F#4, 6
	note E_4, 6
	note C#4, 6
	note A_3, 12
	callsub 1, MusicSub_5E69

; music subroutine
MusicSub_5E58:
	fixed_length 6
	note E_3
	note G#3
	note E_3
	note G#3
	note E_3
	note E_3
	variable_length
	note G#3, 12
	note G#3, 6
	note A_3, 18
	rest 24
	endsub

; music subroutine
MusicSub_5E69:
	instrument $c9, $40, $40
	note A_3, 12
	note A_3, 12

; music subroutine
MusicSub_5E71:
	note C#4, 12
	note A_3, 6
	note E_4, 12
	note E_4, 12
	note A_3, 6
	note C#4, 12
	note A_3, 12
	endsub

; music subroutine
MusicSub_5E80:
	load_wave 1
	callsub 1, MusicSub_5EB4
	fixed_length 6
	note A_3
	note A_4
	note E_3
	note E_4
	note G_3
	variable_length
	note G_4, 30
	note F#3, 6
	note F#4, 30
	fixed_length 6
	note E_3
	note E_4
	note D_3
	note D_4
	note E_3
	variable_length
	note E_4, 30
	note A_2, 6
	note A_3, 54
	callsub 1, MusicSub_5EB4
	note E_4, 6
	note E_5, 18
	note D_4, 6
	note D_5, 66
	fixed_length 6
	note F#4
	note F#5
	note D_4
	note D_5
	note E_4
	variable_length
	note E_5, 90
	endsub

; music subroutine
MusicSub_5EB4:
	note C#4, 6
	note C#5, 54
	fixed_length 6
	load_wave 1
	note D_4
	note D_5
	load_wave 1
	note C#4
	note C#5
	note A_3
	note A_4
	load_wave 1
	note E_3
	variable_length
	note E_4, 66
	endsub

; music subroutine
MusicSub_5ECA:
	callsub 1, MusicSub_5EEA
	note A_2, 12
	note G_3, 12
	note F#3, 12
	note E_3, 24
	callsub 1, MusicSub_5EEA
	note A_2, 24
	note A_2, 12
	note G_2, 24
	callsub 1, MusicSub_5EEA
	note A_2, 12
	note G_3, 12
	note A_3, 12
	note E_3, 24
	endsub

; music subroutine
MusicSub_5EEA:
	rest 12
	note A_2, 24
	note A_2, 12
	note D_3, 24
	note E_3, 60
	endsub

; music subroutine
MusicSub_5EF5:
	load_wave 3
	instrument $b8, $60, $40
	fixed_length 12
	callsub 1, MusicSub_5F07
	note G_2
	callsub 1, MusicSub_5F07
	note A_2
	variable_length
	endsub

; music subroutine
MusicSub_5F07:
	note A_2
	note A_2
	rest
	note A_2
	rest
	note A_2
	rest
	endsub

; music subroutine
MusicSub_5F0F:
	instrument $f0, $70, $40
	callsub 2, MusicSub_5F23
	volume 6
	callsub 2, MusicSub_5F23
	volume 5
	callsub 2, MusicSub_5F23
	volume 4
	callsub 2, MusicSub_5F23
	endsub

; music subroutine
MusicSub_5F23:
	fixed_length 6
	note A_3
	note A_2
	note G_3
	note A_2
	variable_length
	endsub

; music stream, song $0c channel 4 (Koco Channel, Riverbank Riot, Surface Tension); song $20 channel 4 (song $0c entered after its intro)
Music0C_Ch4:
	callsub 1, MusicSub_5F2F
	jumpback Music0C_Ch4

; music subroutine
MusicSub_5F2F:
	fixed_length 6
	callsub 1, MusicSub_5F44
	envelope $32
	note NOISE_63
	callsub 1, MusicSub_5F5F
	callsub 1, MusicSub_5F44
	envelope $11
	note NOISE_48
	callsub 1, MusicSub_5F5F
	variable_length
	endsub

; music subroutine
MusicSub_5F44:
	callsub 1, MusicSub_5F62
	envelope $32
	note NOISE_63
	envelope $82
	callsub 1, MusicSub_5706
	envelope $53
	note NOISE_63
	callsub 1, MusicSub_5F5F
	callsub 1, MusicSub_5F62
	envelope $32
	note NOISE_63
	callsub 1, MusicSub_5706
	endsub

; music subroutine
MusicSub_5F5F:
	envelope $23
	note NOISE_66

; music subroutine
MusicSub_5F62:
	callsub 1, MusicSub_5706
	envelope $23
	note NOISE_66
	endsub

; music subroutine
MusicSub_5F69:
	transpose 0
	envelope $52
	endsub

; music stream, song $04 channel 1 (world map (02:5bd6))
Music04_Ch1:
	transpose 0
	duty 2, $52
	callsub 1, MusicSub_5FA7
	callsub 7, MusicSub_5FA5
	rest 216
	rest 192
	duty 2, $46
	callsub 1, MusicSub_5FB2
	duty 2, $38
	note F_3, 192
	note G#3, 96
	note A#3, 48
	note D#3, 48
	note F_3, 240
	rest 48
	note A#2, 48
	note D#2, 48
	duty 1, $62
	callsub 1, MusicSub_5FDB
	duty 0, $43
	callsub 1, MusicSub_5FDB
	duty 1, $32
	callsub 1, MusicSub_600E
	rest 96
	jumpback Music04_Ch1

; music subroutine
MusicSub_5FA5:
	rest 24

; music subroutine
MusicSub_5FA7:
	callsub 3, MusicSub_5FAB
	endsub

; music subroutine
MusicSub_5FAB:
	note F_3, 8
	note C_4, 8
	note F_3, 8
	endsub

; music subroutine
MusicSub_5FB2:
	callsub 3, MusicSub_5FCD
	note D_4, 18
	note D#4, 15
	note D_4, 15
	callsub 3, MusicSub_5FD4
	note C_4, 48
	callsub 3, MusicSub_5FCD
	note D_4, 18
	note G_4, 15
	note D_4, 15
	callsub 4, MusicSub_5FD4
	endsub

; music subroutine
MusicSub_5FCD:
	note D#4, 18
	note C_4, 15
	note D#4, 15
	endsub

; music subroutine
MusicSub_5FD4:
	note C_4, 16
	note F_3, 17
	note C_4, 15
	endsub

; music subroutine
MusicSub_5FDB:
	callsub 1, MusicSub_6018
	note F_2, 12
	fixed_length 6
	note G#2
	note F_2
	note C_3
	note D#3
	variable_length
	add_transpose 12
	endsub

; music stream, song $04 channel 2 (world map (02:5bd6))
Music04_Ch2:
	transpose 0
	duty 0, $27
	callsub 2, MusicSub_5FA5
	duty 1, $36
	callsub 2, MusicSub_5FA5
	duty 0, $36
	callsub 2, MusicSub_5FA5
	duty 1, $27
	callsub 2, MusicSub_5FA5
	duty 0, $62
	callsub 4, MusicSub_600E
	callsub 2, MusicSub_6027
	callsub 8, MusicSub_600E
	callsub 2, MusicSub_4F1C
	jumpback Music04_Ch2

; music subroutine
MusicSub_600E:
	callsub 1, MusicSub_6018

; music subroutine
MusicSub_6011:
	note F_2, 12
	note F_2, 12
	note F_2, 12
	endsub

; music subroutine
MusicSub_6018:
	note F_2, 12

; music subroutine
MusicSub_601A:
	note F_2, 6
	note F_2, 6

; music subroutine
MusicSub_601E:
	note F_2, 12
	note F_2, 6
	note F_2, 12
	note F_2, 6
	endsub

; music subroutine
MusicSub_6027:
	duty 1, $48
	note G#2, 96
	note A#2, 48
	note D#2, 48
	duty 0, $62
	note F_3, 12
	callsub 1, MusicSub_601A
	callsub 1, MusicSub_6011
	callsub 1, MusicSub_600E
	endsub

; music stream, song $04 channel 3 (world map (02:5bd6))
Music04_Ch3:
	transpose 0
	load_wave 3
	instrument $ea, $60, $40
	callsub 8, MusicSub_6067
	load_wave 6
	instrument $a8, $40, $40
	callsub 1, MusicSub_607A
	load_wave 3
	instrument $ea, $60, $40
	callsub 8, MusicSub_6067
	load_wave 6
	instrument $a8, $40, $40
	callsub 2, MusicSub_607A
	callsub 4, MusicSub_6067
	jumpback Music04_Ch3

; music subroutine
MusicSub_6067:
	note F_2, 12
	callsub 1, MusicSub_6070
	callsub 1, MusicSub_6011
	endsub

; music subroutine
MusicSub_6070:
	volume 7
	note F_2, 6
	note F_2, 6
	volume 6
	callsub 1, MusicSub_601E
	endsub

; music subroutine
MusicSub_607A:
	note F_2, 24
	note F_2, 36
	note D#2, 36
	note F_2, 24
	note F_2, 36
	note G#2, 12
	note F_2, 12
	note A#2, 12
	note F_2, 24
	note F_2, 36
	note D#2, 36
	note F_2, 24
	note F_2, 24
	note F_2, 12
	note D#2, 36
	endsub

; music stream, song $04 channel 4 (world map (02:5bd6))
Music04_Ch4:
	callsub 6, MusicSub_60A4
	callsub 8, MusicSub_60EA
	callsub 2, MusicSub_60A4
	jumpback Music04_Ch4

; music subroutine
MusicSub_60A4:
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	envelope $13
	callsub 1, MusicSub_60F5
	note NOISE_63, 12
	envelope $13
	callsub 1, MusicSub_60FF
	fixed_length 6
	envelope $61
	note NOISE_48
	note NOISE_48
	note NOISE_48
	note NOISE_48
	note NOISE_48
	note NOISE_48
	variable_length
	endsub

; music subroutine
MusicSub_60C0:
	callsub 1, MusicSub_60C7
	callsub 1, MusicSub_5701
	endsub

; music subroutine
MusicSub_60C7:
	callsub 1, MusicSub_5701
	envelope $22
	note NOISE_66, 6
	note NOISE_66, 6
	callsub 1, MusicSub_5701
	envelope $22
	note NOISE_66, 6
	note NOISE_66, 6
	callsub 1, MusicSub_5A52
	note NOISE_63, 6
	envelope $22
	note NOISE_66, 6
	note NOISE_66, 12
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	endsub

; music subroutine
MusicSub_60EA:
	callsub 1, MusicSub_60C0
	callsub 1, MusicSub_60C7
	envelope $22
	note NOISE_66, 12
	endsub

; music subroutine
MusicSub_60F5:
	callsub 1, MusicSub_60FF
	note NOISE_66, 12
	note NOISE_66, 12
	note NOISE_66, 12
	endsub

; music subroutine
MusicSub_60FF:
	note NOISE_66, 6
	note NOISE_66, 6
	note NOISE_66, 12
	note NOISE_66, 6
	note NOISE_66, 12
	note NOISE_66, 6
	endsub

; music stream, song $1c channel 1 (save screen / Wrinkly (02:6d62))
Music1C_Ch1:
	transpose 0
	rest 192
	callsub 1, MusicSub_611E

Music1C_Ch1_Loop:
	callsub 1, MusicSub_611E
	add_transpose -2
	callsub 1, MusicSub_611E
	add_transpose 2
	jumpback Music1C_Ch1_Loop

; music subroutine
MusicSub_611E:
	fixed_length 12
	duty 0, $55
	note A_4
	duty 2, $36
	note A_4
	duty 0, $37
	note A_4
	duty 1, $27
	note A_4
	duty 0, $27
	note A_4
	duty 2, $17
	note A_4
	duty 0, $17
	note A_4
	variable_length
	duty 2, $17
	note A_4, 108
	endsub

; music stream, song $1c channel 2 (save screen / Wrinkly (02:6d62))
Music1C_Ch2:
	transpose 0
	rest 192
	callsub 1, MusicSub_614D

Music1C_Ch2_Loop:
	callsub 1, MusicSub_614D
	add_transpose -2
	callsub 1, MusicSub_614D
	add_transpose 2
	jumpback Music1C_Ch2_Loop

; music subroutine
MusicSub_614D:
	fixed_length 12
	duty 2, $55
	note G_4
	duty 0, $36
	note D_4
	duty 1, $37
	note G_4
	duty 2, $27
	note D_4
	duty 1, $27
	note G_4
	duty 2, $17
	note D_4
	duty 1, $17
	note G_4
	variable_length
	duty 2, $17
	note D_4, 108
	endsub

; music stream, song $1c channel 3 (save screen / Wrinkly (02:6d62))
Music1C_Ch3:
	transpose 0
	instrument $c6, $40, $40
	load_wave 2
	callsub 2, MusicSub_6188

Music1C_Ch3_Loop:
	instrument $d0, $40, $40
	fixed_length 12
	callsub 2, MusicSub_6197
	callsub 1, MusicSub_61A0
	note B_2
	callsub 1, MusicSub_61A0
	note C_3
	variable_length
	jumpback Music1C_Ch3_Loop

; music subroutine
MusicSub_6188:
	note D_3, 24
	note D_3, 42
	note C_3, 12
	note D_3, 6
	note F_3, 12
	note D_3, 24
	note D_3, 72
	endsub

; music subroutine
MusicSub_6197:
	note D_3
	note C_3
	note D_3
	note A_2
	note G_2
	note C_3
	note A_2
	note G_2
	endsub

; music subroutine
MusicSub_61A0:
	note C_3
	note G_3
	note F_3
	note D_3
	note E_3
	note C_3
	note A#2
	endsub

; music stream, song $1c channel 4 (save screen / Wrinkly (02:6d62))
Music1C_Ch4:
	callsub 1, MusicSub_61AD
	jumpback Music1C_Ch4

; music subroutine
MusicSub_61AD:
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	envelope $21
	note NOISE_66, 6
	note NOISE_66, 6
	endsub

; music stream, song $0d channel 1 (Karbine Kaos, Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard)
Music0D_Ch1:
	transpose 0
	callsub 4, MusicSub_61F7

; music stream, song $21 channel 1 (song $0d entered after its intro)
Music21_Ch1:
	transpose -12
	callsub 1, MusicSub_6246
	duty 2, $58
	rest 144
	vibrato_delayed 3, 1, 3, 40
	note B_4, 240
	vibrato_off
	callsub 6, MusicSub_6220
	add_transpose -12
	callsub 2, MusicSub_6220
	duty 2, $58
	vibrato_delayed 3, 1, 3, 40
	pitch_slide 3, 8, 8, 0, 0
	note A_4, 192
	vibrato_off
	add_transpose 12
	callsub 8, MusicSub_6201
	add_transpose -12
	duty 1, $62
	callsub 2, MusicSub_622D
	callsub 1, MusicSub_6246
	jumpback Music0D_Ch1

; music subroutine
MusicSub_61F7:
	fixed_length 6
	callsub 2, MusicSub_6211
	callsub 1, MusicSub_6205
	rest 48
	endsub

; music subroutine
MusicSub_6201:
	fixed_length 6
	callsub 2, MusicSub_620A

; music subroutine
MusicSub_6205:
	callsub 4, MusicSub_620F
	variable_length
	endsub

; music subroutine
MusicSub_620A:
	duty 0, $a2
	note B_2
	duty 0, $81

; music subroutine
MusicSub_620F:
	note B_2
	endsub

; music subroutine
MusicSub_6211:
	duty 0, $64
	note B_2
	duty 0, $42
	note B_2
	endsub

; music subroutine
MusicSub_6218:
	fixed_length 6
	callsub 2, MusicSub_6211
	callsub 1, MusicSub_6205
	endsub

; music subroutine
MusicSub_6220:
	fixed_length 4
	duty 2, $73
	note B_4
	note D_5
	note B_4
	duty 2, $72
	note F_5
	note E_5
	note D_5
	variable_length
	endsub

; music subroutine
MusicSub_622D:
	note B_3, 6
	callsub 3, MusicSub_623D
	note B_4, 6
	note A_4, 6
	note B_4, 6
	note B_3, 12
	note B_3, 12
	endsub

; music subroutine
MusicSub_623D:
	note B_4, 6
	note A_4, 6
	note B_4, 6
	note B_3, 30
	endsub

; music subroutine
MusicSub_6246:
	rest 96
	duty 2, $64
	add_transpose 6
	callsub 1, MusicSub_62E6
	add_transpose 4
	callsub 1, MusicSub_62E6
	add_transpose 2
	callsub 1, MusicSub_62E6
	endsub

; music stream, song $0d channel 2 (Karbine Kaos, Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard)
Music0D_Ch2:
	callsub 2, MusicSub_4F1C

; music stream, song $21 channel 2 (song $0d entered after its intro)
Music21_Ch2:
	transpose -12
	duty 1, $73
	add_transpose 5
	callsub 4, MusicSub_62E6
	add_transpose 7
	callsub 8, MusicSub_6201
	duty 0, $68
	note B_2, 72
	note A_2, 24
	duty 0, $94
	note B_2, 6
	note B_2, 54
	note B_2, 6
	note B_2, 12
	note A_2, 18
	duty 0, $68
	note G_2, 108
	duty 0, $a3
	note G_2, 6
	note G_2, 18
	note G_2, 24
	note G_2, 6
	note G_2, 18
	note A_2, 12
	add_transpose 12
	callsub 8, MusicSub_6218
	add_transpose -12
	duty 1, $65
	callsub 4, MusicSub_62A4
	duty 1, $73
	add_transpose -7
	callsub 4, MusicSub_62E6
	jumpback Music0D_Ch2

; music subroutine
MusicSub_62A4:
	fixed_length 6
	note B_2
	note B_3
	note B_3
	note B_2
	note B_2
	note C_3
	note C_3
	fixed_length 12
	note B_2
	note B_3
	note B_3
	fixed_length 6
	note B_2
	note C_3
	note B_2
	variable_length
	endsub

; music stream, song $0d channel 3 (Karbine Kaos, Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard)
Music0D_Ch3:
	transpose 0
	rest 192
	load_wave 2
	instrument $dc, $50, $40
	callsub 2, MusicSub_62A4

; music stream, song $21 channel 3 (song $0d entered after its intro)
Music21_Ch3:
	transpose 0
	callsub 4, MusicSub_62E0
	callsub 1, MusicSub_62F5
	callsub 7, MusicSub_6333
	add_transpose 2
	callsub 1, MusicSub_6333
	add_transpose -2
	callsub 1, MusicSub_62F5
	callsub 8, MusicSub_6333
	callsub 4, MusicSub_62E0
	jumpback Music0D_Ch3

; music subroutine
MusicSub_62E0:
	load_wave 3
	instrument $d0, $60, $40

; music subroutine
MusicSub_62E6:
	note F#3, 12
	note F#3, 24
	note F#3, 6
	note F#3, 6
	note F#3, 12
	note F#3, 24
	note F#3, 12
	endsub

; music subroutine
MusicSub_62F5:
	load_wave 2
	instrument $c0, $40, $40
	callsub 1, MusicSub_6324
	note D_3
	note B_2
	note F_3
	note F_3
	note E_3
	note D_3
	variable_length
	callsub 1, MusicSub_6324
	note D_3
	variable_length
	note B_2, 12
	note D_3, 6
	note F_3, 12
	callsub 1, MusicSub_6324
	note C#3
	note B_2
	note F#3
	note A_3
	note E_3
	note D_3
	variable_length
	callsub 1, MusicSub_6324
	note D_3
	variable_length
	note A_2, 12
	note B_2, 18
	endsub

; music subroutine
MusicSub_6324:
	note B_2, 12
	note D_3, 6
	note B_2, 6
	note F_3, 12
	note E_3, 6
	note D_3, 12
	fixed_length 6
	note B_2
	endsub

; music subroutine
MusicSub_6333:
	load_wave 6
	instrument $df, $20, $40
	fixed_length 6
	note B_2
	volume 4
	note B_2
	volume 2
	note B_2
	volume 4
	note B_2
	note B_2
	note B_2
	note B_2
	note B_2
	variable_length
	endsub

; music stream, song $0d channel 4 (Karbine Kaos, Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard); song $21 channel 4 (song $0d entered after its intro)
Music0D_Ch4:
	transpose 0
	fixed_length 6
	envelope $94
	note NOISE_63
	callsub 1, MusicSub_6364
	callsub 1, MusicSub_6361
	envelope $94
	note NOISE_63
	callsub 1, MusicSub_5706
	envelope $32
	note NOISE_66
	note NOISE_66
	callsub 1, MusicSub_6361
	jumpback Music0D_Ch4

; music subroutine
MusicSub_6361:
	callsub 1, MusicSub_5706

; music subroutine
MusicSub_6364:
	envelope $32
	note NOISE_66
	note NOISE_66
	note NOISE_66
	endsub

; music stream, song $0e channel 2 (Minky Mischief, Redwood Rampage, Simian Shimmy)
Music0E_Ch2:
	transpose 0
	callsub 1, MusicSub_6394

; music stream, song $22 channel 2 (song $0e entered after its intro)
Music22_Ch2:
	callsub 2, MusicSub_4F1C
	transpose 0
	callsub 2, MusicSub_63D7
	callsub 1, MusicSub_6394
	fixed_length 6
	callsub 1, MusicSub_63A7
	duty 2, $82
	rest
	note C_4
	note D_4
	note C_4
	note D#4
	note D_4
	variable_length
	duty 2, $48
	note F#4, 48
	duty 2, $44
	note F_4, 6
	note D#4, 6
	callsub 4, MusicSub_63F5
	jumpback Music0E_Ch2

; music subroutine
MusicSub_6394:
	fixed_length 6
	callsub 1, MusicSub_63A7
	callsub 1, MusicSub_63CA
	note F#4
	callsub 1, MusicSub_63C5
	note F#4
	duty 2, $52
	note D_4
	note D#4
	note C_4
	variable_length
	endsub

; music subroutine
MusicSub_63A7:
	callsub 1, MusicSub_63CA
	note G_4
	callsub 1, MusicSub_63C5
	note G_4
	callsub 1, MusicSub_63C5
	note G#4
	callsub 1, MusicSub_63C5
	note G#4
	callsub 1, MusicSub_63C5
	note G_4
	callsub 1, MusicSub_63C5
	note G_4
	duty 2, $52
	note D_4
	note D#4
	note C_4
	endsub

; music subroutine
MusicSub_63C5:
	duty 2, $52
	note D_4
	note D#4
	note C_4

; music subroutine
MusicSub_63CA:
	duty 2, $83
	callsub 1, MusicSub_63D2
	duty 0, $48
	endsub

; music subroutine
MusicSub_63D2:
	note C_4
	note D_4
	note D#4
	note C_4
	endsub

; music subroutine
MusicSub_63D7:
	duty 1, $85
	callsub 3, MusicSub_63E8
	fixed_length 24
	note C_3
	note C_3
	note C_3
	fixed_length 6
	note C_3
	note D#3
	note C_3
	note A#2
	variable_length
	endsub

; music subroutine
MusicSub_63E8:
	note C_3, 24
	note C_3, 24
	note C_3, 24
	note C_3, 12
	note C_3, 6
	note A#2, 6
	endsub

; music subroutine
MusicSub_63F5:
	add_transpose -12
	fixed_length 6
	duty 1, $84
	callsub 4, MusicSub_63D2
	duty 0, $72
	callsub 4, MusicSub_63D2
	variable_length
	add_transpose 12
	endsub

; music stream, song $0e channel 1 (Minky Mischief, Redwood Rampage, Simian Shimmy)
Music0E_Ch1:
	callsub 2, MusicSub_4F1C

; music stream, song $22 channel 1 (song $0e entered after its intro)
Music22_Ch1:
	transpose 0
	callsub 2, MusicSub_63F5
	duty 2, $68
	vibrato_delayed 2, 1, 1, 30
	note C_4, 72
	note G_4, 12
	note C_5, 12
	note A#4, 48
	note A_4, 24
	note G_4, 12
	note F_4, 12
	note G_4, 192
	note D#4, 72
	note F_4, 12
	note D#4, 12
	note D_4, 36
	note C_4, 24
	note A#3, 24
	note C_4, 192
	rest 12
	duty 1, $78
	fixed_length 96
	note C_3
	note G#2
	note G_2
	duty 1, $58
	note C_3
	duty 2, $88
	note G_3
	note G#3
	note G_3
	variable_length
	note F_3, 12
	note G_3, 84
	vibrato_off
	callsub 4, MusicSub_4F1C
	duty 2, $62
	callsub 32, MusicSub_6454
	jumpback Music22_Ch1

; music subroutine
MusicSub_6454:
	note C_3, 6
	note C_2, 6
	endsub

; music stream, song $0e channel 3 (Minky Mischief, Redwood Rampage, Simian Shimmy)
Music0E_Ch3:
	transpose 0
	load_wave 6
	rest 192
	callsub 8, MusicSub_646A

; music stream, song $22 channel 3 (song $0e entered after its intro)
Music22_Ch3:
	transpose 0
	load_wave 6
	callsub 112, MusicSub_646A
	jumpback Music0E_Ch3

; music subroutine
MusicSub_646A:
	instrument $c0, $50, $40
	note C_3, 12
	instrument $e0, $40, $40
	note C_3, 6
	note C_3, 6
	endsub

; music stream, song $0e channel 4 (Minky Mischief, Redwood Rampage, Simian Shimmy)
Music0E_Ch4:
	transpose 0
	callsub 2, MusicSub_648D

; music stream, song $22 channel 4 (song $0e entered after its intro)
Music22_Ch4:
	transpose 0
	callsub 1, MusicSub_648D
	note NOISE_63, 96
	fixed_length 12
	callsub 1, MusicSub_6499
	callsub 6, MusicSub_64AB
	jumpback Music0E_Ch4

; music subroutine
MusicSub_648D:
	envelope $12
	note NOISE_63, 72
	fixed_length 12
	envelope $a3
	note NOISE_63
	envelope $74
	note NOISE_63

; music subroutine
MusicSub_6499:
	envelope $55
	note NOISE_63
	note NOISE_63
	envelope $46
	note NOISE_63
	note NOISE_63
	envelope $37
	note NOISE_63
	note NOISE_63
	envelope $28
	note NOISE_63
	note NOISE_63
	variable_length
	endsub

; music subroutine
MusicSub_64AB:
	envelope $42
	callsub 1, MusicSub_64BA
	callsub 1, MusicSub_64C2
	callsub 1, MusicSub_64BA
	callsub 1, MusicSub_64CA
	endsub

; music subroutine
MusicSub_64BA:
	callsub 1, MusicSub_64D8
	note NOISE_66, 36
	note NOISE_66, 12
	endsub

; music subroutine
MusicSub_64C2:
	callsub 1, MusicSub_64E1
	note NOISE_66, 6
	note NOISE_66, 6
	endsub

; music subroutine
MusicSub_64CA:
	callsub 1, MusicSub_64E1
	fixed_length 2
	envelope $41
	note NOISE_66
	note NOISE_66
	note NOISE_66
	note NOISE_66
	note NOISE_66
	note NOISE_66
	variable_length
	endsub

; music subroutine
MusicSub_64D8:
	note NOISE_66, 24
	note NOISE_66, 12

; music subroutine
MusicSub_64DC:
	note NOISE_66, 6
	note NOISE_66, 6
	endsub

; music subroutine
MusicSub_64E1:
	note NOISE_66, 24
	callsub 1, MusicSub_64D8
	callsub 1, MusicSub_64DC
	endsub

; music stream, song $0f channel 1 (Vertigo Verge, Rockface Chase, Clifftop Critters)
Music0F_Ch1:
	callsub 2, MusicSub_4F1C
	rest 96

; music stream, song $23 channel 1 (song $0f entered after its intro)
Music23_Ch1:
	transpose 0
	duty 2, $68
	callsub 1, MusicSub_6540
	rest 192
	transpose -12
	duty 0, $74
	add_transpose 19
	callsub 1, MusicSub_6642
	rest 192
	callsub 1, MusicSub_6642
	rest 174
	transpose -12
	duty 0, $74
	vibrato_delayed 2, 1, 1, 10
	duty 2, $88
	callsub 1, MusicSub_65E6
	note D#5, 88
	rest 2
	duty 1, $78
	callsub 1, MusicSub_65E6
	note C#5, 6
	note D#5, 6
	note A#5, 36
	fixed_length 12
	note B_5
	note A#5
	note G#5
	note F#5
	duty 2, $88
	fixed_length 4
	note A#4
	note C#5
	note D#5
	variable_length
	note F#5, 36
	note G#5, 12
	note F_5, 12
	note C#5, 36
	note D#5, 96
	rest 96
	vibrato_off
	jumpback Music0F_Ch1

; music subroutine
MusicSub_6540:
	vibrato_delayed 2, 1, 1, 10
	note C_5, 36
	note A#4, 24
	note C_5, 24
	note F_4, 12
	pitch_slide_alt 5, 8, -8, 0, 79
	note G_4, 96
	note A#4, 36
	note A_4, 24
	note F_4, 24
	pitch_slide_alt 3, 8, -8, 0, 90
	note C_4, 108
	vibrato_off
	endsub

; music subroutine
MusicSub_6565:
	fixed_length 6
	callsub 1, MusicSub_6589
	fixed_length 12
	note D#4
	fixed_length 6
	callsub 1, MusicSub_658A
	note D#4
	callsub 1, MusicSub_6589
	note B_4
	note D#4
	note A#4
	note D#4
	note G#4
	duty 1, $54
	callsub 1, MusicSub_6591
	duty 1, $36
	callsub 1, MusicSub_6591
	duty 1, $27
	callsub 1, MusicSub_6591
	endsub

; music subroutine
MusicSub_6589:
	note D#5

; music subroutine
MusicSub_658A:
	note D#4
	note F#4
	note D#4
	note G#4
	note D#4
	note A#4
	endsub

; music subroutine
MusicSub_6591:
	note D#5
	note A#4
	note F#4
	note D#4
	endsub

; music stream, song $0f channel 2 (Vertigo Verge, Rockface Chase, Clifftop Critters)
Music0F_Ch2:
	callsub 2, MusicSub_4F1C
	rest 96

; music stream, song $23 channel 2 (song $0f entered after its intro)
Music23_Ch2:
	rest 18
	transpose 0
	duty 2, $28
	callsub 1, MusicSub_6540
	rest 174
	transpose -12
	duty 0, $74
	callsub 1, MusicSub_65D2
	rest 192
	callsub 1, MusicSub_65D2
	rest 192
	transpose -12
	duty 0, $74
	add_transpose 19
	add_transpose -12
	duty 1, $63
	callsub 1, MusicSub_6565
	callsub 1, MusicSub_6591
	variable_length
	rest 120
	duty 1, $63
	callsub 1, MusicSub_6565
	add_transpose 12
	variable_length
	rest 48
	jumpback Music0F_Ch2

; music subroutine
MusicSub_65D2:
	callsub 1, MusicSub_65DD
	note C_5, 12
	callsub 3, MusicSub_65DD
	note C_5, 12
	endsub

; music subroutine
MusicSub_65DD:
	note C_5, 12
	note C_5, 12
	note C_5, 12
	note C_5, 6
	endsub

; music subroutine
MusicSub_65E6:
	note A#4, 6
	note C#5, 6
	note D#5, 6
	note F#5, 36
	note G#5, 12
	note F_5, 24
	note C#5, 12
	endsub

; music stream, song $0f channel 3 (Vertigo Verge, Rockface Chase, Clifftop Critters)
Music0F_Ch3:
	transpose 0
	load_wave 6
	rest 84
	callsub 1, MusicSub_6679
	callsub 1, MusicSub_6680

; music stream, song $23 channel 3 (song $0f entered after its intro)
Music23_Ch3:
	transpose 0
	load_wave 6
	callsub 1, MusicSub_6680
	callsub 1, MusicSub_663E
	callsub 1, MusicSub_6680
	callsub 1, MusicSub_663E
	callsub 2, MusicSub_6624
	add_transpose -9
	callsub 1, MusicSub_663E
	rest 180
	note A#2, 6
	note B_2, 6
	callsub 1, MusicSub_663E
	rest 96
	jumpback Music0F_Ch3

; music subroutine
MusicSub_6624:
	fixed_length 6
	callsub 3, MusicSub_6633
	fixed_length 3
	callsub 2, MusicSub_6633
	fixed_length 6
	callsub 4, MusicSub_6633
	variable_length
	endsub

; music subroutine
MusicSub_6633:
	instrument $e0, $50, $40
	note C_3
	instrument $ed, $40, $40
	note C_3
	endsub

; music subroutine
MusicSub_663E:
	instrument $cf, $40, $40

; music subroutine
MusicSub_6642:
	note C_3, 12
	note C_3, 12
	note C_3, 12
	note C_3, 6
	note D#3, 12
	note D#3, 12
	note D#3, 12
	note D#3, 12
	note D#3, 6
	note D_3, 12
	note D_3, 12
	note D_3, 12
	note A#2, 6
	note C_3, 12
	note C_3, 12
	note C_3, 12
	note A#2, 6
	note C_3, 12
	endsub

; music subroutine
MusicSub_6667:
	instrument $f1, $40, $40
	fixed_length 6
	callsub 3, MusicSub_6633
	fixed_length 3
	callsub 2, MusicSub_6633
	fixed_length 6
	callsub 3, MusicSub_6633
	variable_length

; music subroutine
MusicSub_6679:
	instrument $90, $40, $40
	note A#2, 12
	endsub

; music subroutine
MusicSub_6680:
	callsub 3, MusicSub_6624
	callsub 1, MusicSub_6667
	endsub

; music stream, song $0f channel 4 (Vertigo Verge, Rockface Chase, Clifftop Critters)
Music0F_Ch4:
	callsub 5, MusicSub_66C2

; music stream, song $23 channel 4 (song $0f entered after its intro)
Music23_Ch4:
	callsub 4, MusicSub_66C2
	callsub 1, MusicSub_66DA
	callsub 4, MusicSub_66C2
	callsub 1, MusicSub_66DA
	callsub 2, MusicSub_66C2
	callsub 1, MusicSub_66DA
	callsub 2, MusicSub_66C2
	callsub 1, MusicSub_66DA
	callsub 1, MusicSub_66FA
	callsub 1, MusicSub_6708
	fixed_length 6
	note NOISE_66
	note NOISE_66
	note NOISE_66
	fixed_length 3
	note NOISE_66
	note NOISE_66
	callsub 1, MusicSub_52DD
	callsub 4, MusicSub_6B04
	envelope $34
	note NOISE_63
	note NOISE_63
	envelope $44
	note NOISE_63
	note NOISE_63
	variable_length
	jumpback Music0F_Ch4

; music subroutine
MusicSub_66C2:
	callsub 1, MusicSub_66CF
	callsub 1, MusicSub_6708
	callsub 1, MusicSub_66CF
	callsub 1, MusicSub_66FA
	endsub

; music subroutine
MusicSub_66CF:
	callsub 1, MusicSub_56FB
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	note NOISE_63, 6
	endsub

; music subroutine
MusicSub_66DA:
	callsub 12, MusicSub_66E6
	note NOISE_66, 6
	note NOISE_66, 6
	callsub 6, MusicSub_66EB
	endsub

; music subroutine
MusicSub_66E6:
	callsub 1, MusicSub_52DD
	note NOISE_66, 6

; music subroutine
MusicSub_66EB:
	note NOISE_66, 3
	note NOISE_66, 3
	endsub

; music subroutine data never reached from any song
UnusedMusic_66F0:
	callsub 1, MusicSub_66FA
	callsub 1, MusicSub_6708
	callsub 2, MusicSub_66FA
	endsub

; music subroutine
MusicSub_66FA:
	fixed_length 6
	envelope $42
	note NOISE_66
	note NOISE_66
	callsub 1, MusicSub_5F69
	note NOISE_63
	envelope $42
	note NOISE_66
	variable_length
	endsub

; music subroutine
MusicSub_6708:
	fixed_length 6
	envelope $42
	note NOISE_66
	note NOISE_66
	fixed_length 3
	callsub 1, MusicSub_5A52
	note NOISE_63
	callsub 1, MusicSub_52DD
	note NOISE_66
	note NOISE_66
	note NOISE_66
	variable_length
	endsub

; music stream, song $10 channel 1 (Seabed Shanty, Coral Quarrel, Deep Reef Grief)
Music10_Ch1:
	transpose 0
	callsub 2, MusicSub_6763

; music stream, song $24 channel 1 (song $10 entered after its intro)
Music24_Ch1:
	transpose 0
	callsub 6, MusicSub_6763
	transpose -12
	duty 2, $48
	callsub 1, MusicSub_6780
	duty 1, $56
	note D_6, 16
	note G_5, 8
	note D_6, 8
	note G_5, 142
	duty 1, $48
	note C_6, 18
	duty 1, $56
	note D_6, 16
	duty 2, $56
	note G_5, 8
	note D_6, 8
	note G_5, 160
	duty 2, $55
	add_transpose -12
	callsub 2, MusicSub_67A2
	callsub 1, MusicSub_681A
	callsub 1, MusicSub_67A5
	callsub 1, MusicSub_67A2
	add_transpose 12
	add_transpose 1
	duty 1, $48
	callsub 1, MusicSub_6780
	transpose 0
	callsub 2, MusicSub_6763
	jumpback Music24_Ch1

; music subroutine
MusicSub_6763:
	fixed_length 8
	duty 0, $66
	note G_3
	duty 0, $36
	note G_3
	note G_3
	note G_3
	note G_3
	note G_3
	note G_3
	duty 0, $55
	note G_3
	duty 1, $56
	note G_3
	duty 0, $37
	note G_3
	duty 0, $45
	note G_3
	duty 0, $46
	note G_3
	variable_length
	endsub

; music subroutine
MusicSub_6780:
	vibrato_delayed 2, 1, 1, 10
	note D_6, 80
	note D#6, 16
	note D_6, 32
	note C_6, 16
	note G_5, 80
	fixed_length 16
	note A#5
	note A#5
	note A_5
	note G_5
	variable_length
	note A_5, 8
	note G_5, 8
	note D_5, 80
	note D_6, 96
	note C_6, 96
	vibrato_off
	endsub

; music subroutine
MusicSub_67A2:
	callsub 1, MusicSub_680B

; music subroutine
MusicSub_67A5:
	duty 2, $15
	note G_5, 8
	duty 2, $54
	callsub 1, MusicSub_6811
	fixed_length 8
	duty 2, $15
	note G_5
	duty 2, $54
	note A#5
	note A_5
	note A#5
	note G_5
	note A#5
	variable_length
	endsub

; music stream, song $10 channel 2 (Seabed Shanty, Coral Quarrel, Deep Reef Grief)
Music10_Ch2:
	transpose -12
	add_transpose -7
	callsub 2, MusicSub_6763

; music stream, song $24 channel 2 (song $10 entered after its intro)
Music24_Ch2:
	transpose -12
	add_transpose -7
	callsub 6, MusicSub_6763
	add_transpose 10
	callsub 1, MusicSub_6763
	add_transpose -1
	callsub 1, MusicSub_6763
	add_transpose 1
	callsub 1, MusicSub_6763
	add_transpose -1
	callsub 3, MusicSub_6763
	add_transpose 1
	callsub 1, MusicSub_6763
	add_transpose -1
	callsub 1, MusicSub_6763
	add_transpose 10
	callsub 2, MusicSub_6763
	duty 1, $44
	callsub 71, MusicSub_688C
	note G_2, 24
	add_transpose -24
	duty 0, $72
	callsub 2, MusicSub_6838
	callsub 1, MusicSub_6846
	note G#4, 8
	note G#5, 8
	note G#4, 16
	add_transpose 17
	callsub 2, MusicSub_6763
	jumpback Music24_Ch2

; music subroutine
MusicSub_680B:
	note D_5, 8
	callsub 1, MusicSub_6811
	endsub

; music subroutine
MusicSub_6811:
	note A#5, 8
	note A_5, 8
	note A#5, 8
	note G_5, 16
	endsub

; music subroutine
MusicSub_681A:
	note D#5, 8
	callsub 1, MusicSub_6811
	endsub

; music subroutine
MusicSub_6820:
	note A#4, 8
	callsub 1, MusicSub_6811
	endsub

; music subroutine
MusicSub_6826:
	fixed_length 8
	note D_5
	note A#5
	note A_5
	note A#5
	variable_length
	note F#5, 16
	endsub

; music subroutine
MusicSub_682F:
	fixed_length 8
	note D#5
	note A_5
	note G_5
	note A_5
	variable_length
	note F#5, 16
	endsub

; music subroutine
MusicSub_6838:
	callsub 1, MusicSub_6846
	callsub 1, MusicSub_683F
	endsub

; music subroutine
MusicSub_683F:
	note G#4, 7
	note G#5, 9
	note G#4, 32
	endsub

; music subroutine
MusicSub_6846:
	note G#4, 16
	note G#4, 32
	callsub 1, MusicSub_683F
	duty 0, $12
	note G#2, 48
	duty 0, $72
	endsub

; music stream, song $10 channel 3 (Seabed Shanty, Coral Quarrel, Deep Reef Grief)
Music10_Ch3:
	rest 192

; music stream, song $24 channel 3 (song $10 entered after its intro)
Music24_Ch3:
	transpose -12
	load_wave 1
	instrument $e0, $60, $40
	callsub 2, MusicSub_688F
	callsub 2, MusicSub_680B
	callsub 2, MusicSub_681A
	callsub 4, MusicSub_6820
	variable_length
	transpose 0
	load_wave 6
	instrument $c9, $50, $40
	callsub 72, MusicSub_688C
	add_transpose 1
	instrument $c5, $50, $40
	callsub 72, MusicSub_688C
	add_transpose 4
	instrument $c9, $50, $40
	callsub 24, MusicSub_688C
	jumpback Music24_Ch3

; music subroutine
MusicSub_688C:
	note G_2, 8
	endsub

; music subroutine
MusicSub_688F:
	callsub 2, MusicSub_680B
	callsub 2, MusicSub_681A
	callsub 2, MusicSub_6820
	callsub 2, MusicSub_681A
	callsub 2, MusicSub_6826
	callsub 2, MusicSub_682F
	endsub

; music stream, song $10 channel 4 (Seabed Shanty, Coral Quarrel, Deep Reef Grief)
Music10_Ch4:
	transpose 0
	rest 162
	fixed_length 2
	envelope $21
	callsub 2, MusicSub_68BD
	envelope $41
	callsub 2, MusicSub_68BD
	envelope $61
	callsub 1, MusicSub_68BD
	variable_length

; music stream, song $24 channel 4 (song $10 entered after its intro)
Music24_Ch4:
	transpose 0
	callsub 15, MusicSub_68C1
	jumpback Music24_Ch4

; music subroutine
MusicSub_68BD:
	note NOISE_48
	note NOISE_48
	note NOISE_48
	endsub

; music subroutine
MusicSub_68C1:
	envelope $71
	note NOISE_48, 24
	note NOISE_48, 16
	note NOISE_48, 8
	callsub 1, MusicSub_5A52
	note NOISE_63, 48
	envelope $71
	note NOISE_48, 8
	note NOISE_48, 16
	note NOISE_48, 16
	fixed_length 8
	note NOISE_48
	callsub 1, MusicSub_5A52
	note NOISE_63
	callsub 1, MusicSub_52D6
	note NOISE_66
	note NOISE_66
	note NOISE_66
	variable_length
	envelope $37
	note NOISE_66, 16
	endsub

; music stream, song $12 channel 1 (Black Ice Blitz, Whiplash Dash)
Music12_Ch1:
	transpose 0
	duty 1, $72
	callsub 1, MusicSub_6955
	callsub 2, MusicSub_6957
	callsub 1, MusicSub_695F
	note D_4
	variable_length

; music stream, song $26 channel 1 (song $12 entered after its intro)
Music26_Ch1:
	transpose 0
	callsub 1, MusicSub_6970
	add_transpose -1
	callsub 1, MusicSub_69E0
	callsub 1, MusicSub_69E8
	callsub 1, MusicSub_69E0
	add_transpose 3
	duty 1, $72
	fixed_length 6
	rest
	callsub 3, MusicSub_6957
	callsub 1, MusicSub_695F
	note D_4
	variable_length
	callsub 1, MusicSub_698C
	callsub 1, MusicSub_69B2
	add_transpose -1
	callsub 1, MusicSub_6A00
	variable_length
	transpose 0
	duty 1, $72
	fixed_length 6
	rest
	callsub 2, MusicSub_6957
	variable_length
	duty 0, $64
	rest 6
	callsub 3, MusicSub_6A1A
	callsub 1, MusicSub_6A20
	note F_4, 6
	add_transpose -2
	callsub 1, MusicSub_698C
	add_transpose -2
	callsub 2, MusicSub_69B2
	add_transpose -1
	callsub 1, MusicSub_69B2
	variable_length
	rest 192
	transpose 0
	duty 1, $72
	fixed_length 6
	rest
	callsub 3, MusicSub_6957
	callsub 1, MusicSub_695F
	note D_4
	variable_length
	jumpback Music26_Ch1

; music subroutine
MusicSub_6955:
	fixed_length 6
	note D_4

; music subroutine
MusicSub_6957:
	callsub 1, MusicSub_695F
	fixed_length 12
	note D_4
	fixed_length 6
	endsub

; music subroutine
MusicSub_695F:
	note D_4
	note F_4
	note D_4
	note F_4
	note D_4
	note G_4
	fixed_length 12
	note A_4
	fixed_length 6
	note D_4
	note E_4
	note D_4
	note F_4
	note D_4
	note C_4
	endsub

; music subroutine
MusicSub_6970:
	callsub 1, MusicSub_698C
	callsub 1, MusicSub_69B2
	callsub 1, MusicSub_69E8
	fixed_length 6
	callsub 1, MusicSub_69E0
	fixed_length 12
	callsub 2, MusicSub_69E0
	fixed_length 6
	callsub 1, MusicSub_69DC
	fixed_length 12
	callsub 1, MusicSub_69DC
	endsub

; music subroutine
MusicSub_698C:
	duty 2, $58
	note D_4, 54
	fixed_length 6
	callsub 1, MusicSub_69EC
	callsub 1, MusicSub_69D8
	callsub 1, MusicSub_69F6
	callsub 1, MusicSub_69D8
	callsub 1, MusicSub_69EC
	callsub 1, MusicSub_69D8
	callsub 1, MusicSub_69F6
	fixed_length 12
	callsub 1, MusicSub_69D8
	fixed_length 6
	callsub 2, MusicSub_69D8
	add_transpose -2
	endsub

; music subroutine
MusicSub_69B2:
	fixed_length 3
	callsub 1, MusicSub_69D8
	fixed_length 9
	callsub 1, MusicSub_69E8
	fixed_length 6
	callsub 1, MusicSub_69DC
	fixed_length 12
	callsub 2, MusicSub_69DC
	fixed_length 6
	callsub 1, MusicSub_69D8
	fixed_length 12
	callsub 1, MusicSub_69D8
	callsub 1, MusicSub_69E0
	callsub 1, MusicSub_69E8
	callsub 1, MusicSub_69E4
	endsub

; music subroutine
MusicSub_69D8:
	duty 2, $92
	note D_4
	endsub

; music subroutine
MusicSub_69DC:
	duty 2, $73
	note D_4
	endsub

; music subroutine
MusicSub_69E0:
	duty 2, $64
	note D_4
	endsub

; music subroutine
MusicSub_69E4:
	duty 2, $45
	note D_4
	endsub

; music subroutine
MusicSub_69E8:
	duty 2, $37
	note D_4
	endsub

; music subroutine
MusicSub_69EC:
	callsub 1, MusicSub_69D8
	callsub 1, MusicSub_69F6
	callsub 1, MusicSub_69E8
	endsub

; music subroutine
MusicSub_69F6:
	callsub 1, MusicSub_69DC
	callsub 1, MusicSub_69E0
	callsub 1, MusicSub_69E4
	endsub

; music subroutine
MusicSub_6A00:
	fixed_length 12
	callsub 1, MusicSub_69E8
	fixed_length 6
	callsub 1, MusicSub_69E0
	fixed_length 12
	callsub 2, MusicSub_69E0
	fixed_length 6
	callsub 1, MusicSub_69E0
	add_transpose -2
	fixed_length 12
	callsub 4, MusicSub_69DC
	endsub

; music subroutine
MusicSub_6A1A:
	callsub 1, MusicSub_6A20
	note F_4, 18
	endsub

; music subroutine
MusicSub_6A20:
	note G#4, 12
	note G#4, 12
	note A#4, 6
	note C_5, 18
	note G_4, 12
	note G#4, 12
	note D#4, 6
	endsub

; music stream, song $12 channel 2 (Black Ice Blitz, Whiplash Dash)
Music12_Ch2:
	transpose 0
	duty 1, $63
	callsub 16, MusicSub_6A7D

; music stream, song $26 channel 2 (song $12 entered after its intro)
Music26_Ch2:
	transpose 0
	add_transpose -5
	callsub 1, MusicSub_6970
	callsub 1, MusicSub_69E0
	callsub 1, MusicSub_69E8
	callsub 1, MusicSub_69E0
	add_transpose 7
	duty 1, $63
	callsub 16, MusicSub_6A7D
	variable_length
	add_transpose -5
	callsub 1, MusicSub_698C
	callsub 1, MusicSub_69B2
	callsub 1, MusicSub_6A00
	transpose 0
	duty 1, $63
	callsub 8, MusicSub_6A7D
	duty 0, $83
	callsub 4, MusicSub_6AC0
	add_transpose 3
	callsub 1, MusicSub_698C
	callsub 1, MusicSub_69B2
	add_transpose -1
	callsub 2, MusicSub_69B2
	transpose -12
	callsub 8, MusicSub_6A84
	transpose 0
	duty 1, $63
	callsub 16, MusicSub_6A7D
	variable_length
	jumpback Music26_Ch2

; music subroutine
MusicSub_6A7D:
	fixed_length 6
	note D_2
	note D_2
	note D_3
	note D_2
	variable_length
	endsub

; music subroutine
MusicSub_6A84:
	fixed_length 6
	note D_4
	note G_4
	note F_4
	note G_4
	variable_length
	endsub

; music stream, song $12 channel 3 (Black Ice Blitz, Whiplash Dash)
Music12_Ch3:
	transpose 0
	load_wave 3
	callsub 8, MusicSub_6ADF

; music stream, song $26 channel 3 (song $12 entered after its intro)
Music26_Ch3:
	transpose 0
	load_wave 3
	callsub 16, MusicSub_6AD3
	callsub 8, MusicSub_6ADF
	callsub 16, MusicSub_6AD3
	callsub 4, MusicSub_6ADF
	instrument $e0, $40, $40
	callsub 4, MusicSub_6AC0
	add_transpose -9
	callsub 16, MusicSub_6AD3
	add_transpose 2
	callsub 4, MusicSub_6AD3
	instrument $e0, $60, $40
	add_transpose -17
	callsub 8, MusicSub_6A84
	transpose 12
	callsub 16, MusicSub_6AD3
	jumpback Music26_Ch3

; music subroutine
MusicSub_6AC0:
	note F_2, 12
	note F_2, 12
	note F_2, 12
	note F_2, 6
	note F_2, 12
	note F_2, 6
	note F_2, 12
	note F_2, 12
	note F_2, 12
	endsub

; music subroutine
MusicSub_6AD3:
	instrument $e0, $60, $40
	add_transpose 24
	callsub 1, MusicSub_6A7D
	add_transpose -24
	endsub

; music subroutine
MusicSub_6ADF:
	instrument $81, $40, $40
	fixed_length 12
	volume 4
	note D_2
	volume 6
	note D_2
	note D_2
	note D_2
	variable_length
	endsub

; music stream, song $12 channel 4 (Black Ice Blitz, Whiplash Dash)
Music12_Ch4:
	rest 144
	callsub 1, MusicSub_5A52
	fixed_length 3
	callsub 15, MusicSub_6B04
	variable_length
	note NOISE_63, 15

Music12_Ch4_Loop:
	callsub 1, MusicSub_6B06
	jumpback Music12_Ch4_Loop

; music stream, song $26 channel 4 (song $12 entered after its intro)
Music26_Ch4:
	rest 12
	jumpback Music12_Ch4_Loop

; music subroutine
MusicSub_6B04:
	note NOISE_63
	endsub

; music subroutine
MusicSub_6B06:
	callsub 1, MusicSub_5A52
	note NOISE_63, 24
	endsub

; music stream, song $1e channel 1 (game over (03:7662))
Music1E_Ch1:
	duty 2, $94
	callsub 1, MusicSub_6B12
	music_end

; music subroutine
MusicSub_6B12:
	transpose 12
	note F_4, 36
	note F_4, 12
	note G_4, 12
	note A_4, 12
	note E_4, 48
	note A_4, 12
	note G_4, 12
	note A_4, 24
	note D_4, 24
	note D_4, 24
	note C#4, 12
	note B_3, 12
	note A_3, 48
	note F_4, 36
	note F_4, 12
	note G_4, 12
	note A_4, 12
	note E_4, 48
	note A_4, 24
	note D_5, 24
	note F_4, 24
	note G_4, 24
	note C#4, 7
	note E_4, 8
	note A_4, 60
	endsub

; music stream, song $1e channel 2 (game over (03:7662))
Music1E_Ch2:
	duty 2, $57
	rest 18
	callsub 1, MusicSub_6B12
	music_end

; music stream, song $1e channel 3 (game over (03:7662))
Music1E_Ch3:
	instrument $c0, $60, $40
	rest 27
	load_wave 1
	callsub 1, MusicSub_6B12
	music_end

; music stream, song $1e channel 4 (game over (03:7662))
Music1E_Ch4:
	music_end

; music stream, song $1a channel 1 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch1:
	transpose 0
	duty 1, $a1
	note A#4, 6
	fixed_length 12
	note C_4
	note D#4
	note F_4
	note F#4
	note G_4
	variable_length
	note A#4, 6
	note C_5, 12
	note A#4, 6
	note C_5, 12
	note D#5, 18
	note C_5, 6
	note F_4, 8
	note F#4, 4
	note G_4, 8
	duty 1, $63
	note D#4, 24
	duty 1, $36
	note F_4, 8
	note F#4, 4
	note G_4, 8
	note D#4, 104
	music_end

; music stream, song $1a channel 2 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch2:
	transpose 0
	duty 2, $a1
	note A#2, 6
	callsub 1, MusicSub_6B9F
	music_end

; music stream, song $1a channel 3 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch3:
	transpose 0
	instrument $cc, $50, $40
	load_wave 2
	rest 6
	callsub 1, MusicSub_6B9F
	music_end

; music subroutine
MusicSub_6B9F:
	fixed_length 12
	note C_3
	note D#3
	note F_3
	note F#3
	note G_3
	variable_length
	note A#3, 6
	note G_3, 12
	note A#3, 6
	note G_3, 12
	note D#3, 18
	note C_4, 6
	note C_3, 8
	note A#2, 4
	note C_3, 8
	note D#2, 24
	note C_3, 8
	note A#2, 4
	note C_3, 8
	note D#2, 104
	endsub

; music stream, song $1a channel 4 (jingle played on level exit (03:579f, 05:7a04))
Music1A_Ch4:
	transpose 0
	rest 18
	envelope $61
	note NOISE_66, 24
	note NOISE_66, 24
	note NOISE_66, 24
	note NOISE_66, 30
	note NOISE_66, 6
	note NOISE_66, 8
	note NOISE_66, 4
	note NOISE_66, 8
	envelope $86
	note NOISE_63, 24
	envelope $41
	note NOISE_66, 8
	note NOISE_66, 4
	note NOISE_66, 8
	note NOISE_66, 4
	envelope $46
	note NOISE_63, 148
	music_end

; music stream, song $08 channel 1 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch1:
	duty 2, $84
	callsub 1, MusicSub_6BF8
	note F_5, 15
	note D_5, 3
	note D#5, 165
	music_end

; music subroutine
MusicSub_6BF8:
	note F_4, 3
	note D_4, 9
	note F_4, 3
	note G_4, 9
	note G#4, 3
	note A_4, 9
	note C_5, 3
	note D_5, 9
	endsub

; music stream, song $08 channel 2 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch2:
	duty 2, $47
	rest 9
	callsub 1, MusicSub_6BF8
	note F_5, 9
	fixed_length 2
	callsub 7, MusicSub_6C1B
	variable_length
	note C_4, 126
	music_end

; music subroutine
MusicSub_6C1B:
	note C_4
	note A_3
	endsub

; music stream, song $08 channel 3 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch3:
	rest 3
	transpose 0
	instrument $81, $40, $40
	load_wave 6
	note A#2, 12
	note A#2, 12
	note C_3, 12
	note C_3, 9
	note F_2, 27
	instrument $81, $60, $40
	note F_2, 24
	note F_2, 152
	music_end

; music stream, song $08 channel 4 (success jingle (03:4a66, 03:4ab7, 05:5e2e))
Music08_Ch4:
	callsub 1, MusicSub_5A52
	note NOISE_63, 3
	envelope $71
	note NOISE_48, 12
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	envelope $71
	note NOISE_48, 9
	callsub 1, MusicSub_5A52
	note NOISE_63, 3
	note NOISE_63, 9
	note NOISE_63, 15
	note NOISE_63, 9
	note NOISE_63, 9
	envelope $51
	fixed_length 2
	callsub 8, MusicSub_6B04
	variable_length
	envelope $91
	note NOISE_63, 126
	music_end

; music stream, song $09 channel 1 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch1:
	transpose 0
	duty 1, $83
	callsub 1, MusicSub_6C6C
	music_end

; music subroutine
MusicSub_6C6C:
	note D#4, 4
	note E_4, 4
	note F_4, 16
	note E_4, 8
	note D#4, 16
	note C#4, 24
	note C_4, 8
	note A#3, 24
	note G#3, 96
	endsub

; music stream, song $09 channel 2 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch2:
	transpose 0
	duty 1, $47
	rest 18
	callsub 1, MusicSub_6C6C
	music_end

; music stream, song $09 channel 3 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch3:
	transpose -12
	instrument $81, $60, $40
	load_wave 3
	rest 8
	note G#3, 40
	note A#3, 32
	note C#4, 24
	note C_4, 96
	music_end

; music stream, song $09 channel 4 (bonus stage failed jingle (00:0eb8, 05:481d, 05:5157))
Music09_Ch4:
	rest 8
	callsub 1, MusicSub_5A52
	note NOISE_63, 24
	note NOISE_63, 16
	note NOISE_63, 8
	note NOISE_63, 16
	note NOISE_63, 8
	note NOISE_63, 24
	note NOISE_63, 96
	music_end

; music stream, song $1d channel 1 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch1:
	rest 96

Music1D_Ch1_Loop:
	transpose 0
	duty 2, $83
	add_transpose -12
	callsub 1, MusicSub_6D07
	add_transpose 12
	rest 96
	duty 0, $93
	callsub 1, MusicSub_6D52
	duty 2, $83
	add_transpose -12
	callsub 1, MusicSub_6D07
	duty 2, $66
	note G_4, 12
	note G_4, 12
	note G_4, 7
	note F_4, 65
	duty 2, $67
	callsub 3, MusicSub_6D69
	note D_5, 24
	duty 2, $56
	note D_5, 24
	duty 2, $47
	note D_5, 24
	duty 2, $37
	note D_5, 24
	add_transpose 12
	duty 1, $84
	add_transpose -9
	callsub 1, MusicSub_6D07
	add_transpose 9
	rest 96
	duty 0, $93
	callsub 1, MusicSub_6D52
	callsub 1, MusicSub_6D5A
	duty 0, $74
	note C_3, 24
	note D_3, 12
	note C_3, 7
	note D_3, 77
	jumpback Music1D_Ch1_Loop

; music subroutine
MusicSub_6D07:
	rest 12
	note D_5, 8
	note A_4, 4
	note C_5, 10
	note C#5, 2
	note D_5, 7
	note A_4, 5
	note G_5, 7
	note A_5, 4
	note F_5, 1
	note F#5, 6
	note D_5, 12
	note D_5, 30
	note D_5, 7
	note A_4, 5
	note C_5, 12
	note D_5, 7
	note A_4, 5
	note C_5, 4
	note B_4, 4
	note C_5, 10
	note A_4, 12
	note G_4, 7
	note F#4, 23
	note D_5, 7
	note A_4, 5
	note C_5, 10
	note C#5, 3
	note D_5, 5
	note A_4, 4
	note F#5, 3
	note G_5, 11
	note A_5, 4
	note F_5, 4
	note F#5, 10
	note E_5, 6
	note D_5, 12
	endsub

; music subroutine
MusicSub_6D52:
	callsub 1, MusicSub_6D5A
	note C_3, 18
	note D_2, 102
	endsub

; music subroutine
MusicSub_6D5A:
	note D_3, 18
	note D_3, 72
	note D_2, 90
	note C_3, 12
	note D_3, 12
	note C_3, 6
	note D_3, 54
	endsub

; music subroutine
MusicSub_6D69:
	note G_5, 18
	note F#5, 42
	note A_4, 7
	note C_5, 12
	note A_4, 5
	note C_5, 12
	endsub

; music stream, song $1d channel 2 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch2:
	rest 96

Music1D_Ch2_Loop:
	transpose 0
	duty 1, $92
	rest 12
	callsub 1, MusicSub_6DD0
	duty 0, $65
	add_transpose -12
	callsub 3, MusicSub_6DC4
	note D_5, 96
	duty 1, $57
	callsub 3, MusicSub_6DCB
	rest 108
	add_transpose 12
	duty 1, $92
	add_transpose 3
	callsub 1, MusicSub_6DA2
	note D_3, 24
	add_transpose -3
	callsub 1, MusicSub_6DD0
	jumpback Music1D_Ch2_Loop

; music subroutine
MusicSub_6DA2:
	callsub 1, MusicSub_6DAF
	callsub 1, MusicSub_6DB7
	callsub 1, MusicSub_6DAF
	callsub 3, MusicSub_6DC1
	endsub

; music subroutine
MusicSub_6DAF:
	callsub 3, MusicSub_6DC1
	note D_3, 7
	note D_3, 17
	endsub

; music subroutine
MusicSub_6DB7:
	callsub 2, MusicSub_6DC1
	note D_3, 18
	note D_3, 12
	note D_3, 18
	endsub

; music subroutine
MusicSub_6DC1:
	note D_3, 24
	endsub

; music subroutine
MusicSub_6DC4:
	note G_5, 18
	note F#5, 48
	note C_5, 30
	endsub

; music subroutine
MusicSub_6DCB:
	note D_5, 18
	note C_5, 78
	endsub

; music subroutine
MusicSub_6DD0:
	callsub 1, MusicSub_6DA2
	note D_3, 24
	callsub 1, MusicSub_6DA2
	note D_3, 12
	endsub

; music stream, song $1d channel 3 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch3:
	transpose 0
	instrument $c8, $40, $40
	load_wave 2
	callsub 1, MusicSub_6E0A

Music1D_Ch3_Loop:
	callsub 3, MusicSub_6E1C
	callsub 3, MusicSub_6E03
	callsub 1, MusicSub_6E0A
	add_transpose 3
	callsub 3, MusicSub_6E1C
	callsub 1, MusicSub_6E0A
	add_transpose -3
	callsub 3, MusicSub_6E1C
	callsub 1, MusicSub_6E03
	callsub 1, MusicSub_6E0A
	jumpback Music1D_Ch3_Loop

; music subroutine
MusicSub_6E03:
	callsub 1, MusicSub_6E0A
	callsub 3, MusicSub_6E1C
	endsub

; music subroutine
MusicSub_6E0A:
	note D_4, 6
	fixed_length 12
	note D_3
	note E_2
	note F#2
	note G_2
	fixed_length 6
	note A_2
	note A_3
	note C_4
	note C_3
	note A_3
	note C_4
	note C#3
	variable_length
	endsub

; music subroutine
MusicSub_6E1C:
	note D_4, 12
	note D_3, 7
	note C_2, 5
	note D_2, 12
	note C_2, 7
	note D_2, 5
	note D_3, 12
	note A_3, 7
	note C_4, 12
	note A_3, 5
	note C_4, 12
	endsub

; music stream, song $1d channel 4 (game completed, credits and other screens (05:5c09, 05:5d5b, 05:677c, 03:771e))
Music1D_Ch4:
	rest 84
	callsub 1, MusicSub_6E42

Music1D_Ch4_Loop:
	callsub 1, MusicSub_6E3D
	jumpback Music1D_Ch4_Loop

; music subroutine
MusicSub_6E3D:
	callsub 1, MusicSub_5A52
	note NOISE_63, 12

; music subroutine
MusicSub_6E42:
	callsub 1, MusicSub_52D6
	note NOISE_66, 7
	note NOISE_66, 5
	endsub

; music stream, song $1b channel 1 (Barbos Bastion, Bleak Magic, Arich Attack, Krazy Kaos, K. Rool Duel, K. Rool's Last Stand)
Music1B_Ch1:
	transpose 0
	duty 2, $48
	vibrato_delayed 1, 1, 2, 10
	rest 192
	note D_5, 144
	vibrato_off
	duty 2, $58
	pitch_slide 2, 4, 11, 0, 2
	note F_4, 32
	duty 2, $48
	note G_4, 16

Music1B_Ch1_Loop:
	callsub 1, MusicSub_6E84
	callsub 2, MusicSub_6ED6
	add_transpose 1
	callsub 1, MusicSub_6E84
	add_transpose 3
	callsub 1, MusicSub_6F10
	add_transpose -16
	duty 0, $62
	callsub 2, MusicSub_6EFD
	rest 96
	transpose 0
	callsub 2, MusicSub_4F1C
	jumpback Music1B_Ch1_Loop

; music subroutine
MusicSub_6E84:
	fixed_length 6
	callsub 1, MusicSub_6EAB
	callsub 3, MusicSub_6EBB
	callsub 1, MusicSub_6EAB
	callsub 2, MusicSub_6EBB
	duty 2, $61
	note D#5
	duty 2, $25
	note D_5
	duty 2, $61
	note D_5
	duty 2, $25
	note D#5
	duty 2, $61
	note C_5
	duty 2, $25
	note D_5

; music subroutine
MusicSub_6EA3:
	duty 2, $61
	note A#4
	duty 2, $25
	note C_5
	variable_length
	endsub

; music subroutine
MusicSub_6EAB:
	callsub 1, MusicSub_6EC9

; music subroutine
MusicSub_6EAE:
	duty 2, $61
	note C_5
	duty 2, $25
	note A#4
	duty 2, $61
	note D_5
	duty 2, $25
	note C_5
	endsub

; music subroutine
MusicSub_6EBB:
	duty 2, $25
	note C_5
	note D_5
	duty 2, $61
	note A#4
	duty 2, $25
	note D_5
	callsub 1, MusicSub_6EAE
	endsub

; music subroutine
MusicSub_6EC9:
	duty 2, $61
	note G_5
	duty 2, $25
	note A#4
	duty 2, $61
	note A#4
	duty 2, $25
	note G_5
	endsub

; music subroutine
MusicSub_6ED6:
	fixed_length 12
	duty 0, $72
	note G_3
	note G_3
	callsub 3, MusicSub_6EF6
	duty 0, $72
	rest
	note G_3
	callsub 3, MusicSub_6EF6
	duty 0, $72
	note F_3
	note G_3
	callsub 6, MusicSub_6EF6
	fixed_length 6
	duty 0, $62
	note G_3
	note A#3
	note C_4
	note D_4
	variable_length
	endsub

; music subroutine
MusicSub_6EF6:
	duty 0, $43
	note G_3
	duty 0, $82
	note G_3
	endsub

; music subroutine
MusicSub_6EFD:
	callsub 3, MusicSub_6F09
	fixed_length 6
	note G_4
	note F#4
	note D_4
	note E_4
	variable_length
	add_transpose -12
	endsub

; music subroutine
MusicSub_6F09:
	note E_4, 12
	note E_4, 6
	note E_4, 6
	endsub

; music subroutine
MusicSub_6F10:
	fixed_length 6
	callsub 1, MusicSub_6F33
	callsub 3, MusicSub_6F43
	callsub 1, MusicSub_6F33
	callsub 2, MusicSub_6F43
	duty 2, $61
	note D#5
	duty 2, $25
	note C#5
	duty 2, $61
	note C#5
	duty 2, $25
	note D#5
	duty 2, $61
	note C_5
	duty 2, $25
	note C#5
	callsub 1, MusicSub_6EA3
	endsub

; music subroutine
MusicSub_6F33:
	callsub 1, MusicSub_6EC9

; music subroutine
MusicSub_6F36:
	duty 2, $61
	note C_5
	duty 2, $25
	note A#4
	duty 2, $61
	note C#5
	duty 2, $25
	note C_5
	endsub

; music subroutine
MusicSub_6F43:
	duty 2, $25
	note C_5
	note C#5
	duty 2, $61
	note A#4
	duty 2, $25
	note C#5
	callsub 1, MusicSub_6F36
	endsub

; music stream, song $1b channel 2 (Barbos Bastion, Bleak Magic, Arich Attack, Krazy Kaos, K. Rool Duel, K. Rool's Last Stand)
Music1B_Ch2:
	transpose 0
	callsub 1, MusicSub_6F6C
	callsub 3, MusicSub_6F6C
	add_transpose 1
	callsub 1, MusicSub_6F6C
	add_transpose 3
	callsub 1, MusicSub_6F6C
	add_transpose -4
	rest 192
	callsub 4, MusicSub_6F87
	transpose 0
	jumpback Music1B_Ch2

; music subroutine
MusicSub_6F6C:
	fixed_length 6
	callsub 1, MusicSub_6F79
	callsub 29, MusicSub_6F80
	callsub 2, MusicSub_6F79
	variable_length
	endsub

; music subroutine
MusicSub_6F79:
	duty 1, $61
	note G_3
	duty 1, $45
	note G_3
	endsub

; music subroutine
MusicSub_6F80:
	duty 1, $52
	note G_3
	duty 1, $43
	note G_3
	endsub

; music subroutine
MusicSub_6F87:
	fixed_length 6
	note E_2
	note G_2
	note A_2
	note B_2
	add_transpose 12
	variable_length
	endsub

; music stream, song $1b channel 3 (Barbos Bastion, Bleak Magic, Arich Attack, Krazy Kaos, K. Rool Duel, K. Rool's Last Stand)
Music1B_Ch3:
	transpose 0
	instrument $81, $40, $40
	load_wave 6
	callsub 1, MusicSub_6FE2
	add_transpose -4
	callsub 1, MusicSub_6FE2
	add_transpose 4

Music1B_Ch3_Loop:
	instrument $d0, $50, $40
	callsub 1, MusicSub_6FEF
	instrument $91, $50, $40
	callsub 2, MusicSub_700C
	instrument $d0, $50, $40
	callsub 4, MusicSub_702C
	add_transpose 3
	callsub 4, MusicSub_702C
	add_transpose -18
	instrument $91, $40, $40
	callsub 1, MusicSub_6FE2
	rest 96
	transpose 0
	instrument $81, $40, $40
	callsub 1, MusicSub_6FE2
	instrument $ba, $50, $40
	fixed_length 24
	callsub 4, MusicSub_6FED
	instrument $f0, $50, $40
	fixed_length 6
	callsub 16, MusicSub_6FED
	variable_length
	jumpback Music1B_Ch3_Loop

; music subroutine
MusicSub_6FE2:
	fixed_length 24
	volume 4
	note G_3
	volume 5

; music subroutine
MusicSub_6FE7:
	callsub 7, MusicSub_6FED
	variable_length
	endsub

; music subroutine
MusicSub_6FED:
	note G_3
	endsub

; music subroutine
MusicSub_6FEF:
	fixed_length 12
	volume 3
	note G_2
	note G_2
	callsub 7, MusicSub_7007
	note F_2
	note G_2
	callsub 3, MusicSub_7007
	callsub 3, MusicSub_7007
	fixed_length 6
	note G_2
	note A#2
	note C_3
	note D_3
	variable_length
	endsub

; music subroutine
MusicSub_7007:
	volume 5
	note G_2
	volume 3
	note G_2
	endsub

; music subroutine
MusicSub_700C:
	fixed_length 24
	rest
	volume 3
	note G_2
	volume 6
	note G_2
	volume 5
	note G_2
	volume 6
	note G_2
	note G_2
	variable_length
	note G_2, 12
	volume 3
	note G_2, 10
	rest 2
	note G_2, 20
	rest 4
	add_transpose -16
	callsub 1, MusicSub_6FE2
	add_transpose 16
	endsub

; music subroutine
MusicSub_702C:
	fixed_length 12
	volume 3
	note G#2
	volume 5
	note G#2
	volume 4
	note G#2
	volume 6
	note G#2
	note G#2
	note G#2
	note G#2
	note G#2
	variable_length
	endsub

; music stream, song $1b channel 4 (Barbos Bastion, Bleak Magic, Arich Attack, Krazy Kaos, K. Rool Duel, K. Rool's Last Stand)
Music1B_Ch4:
	transpose 0
	rest 192
	rest 168
	fixed_length 3
	envelope $13
	callsub 1, MusicSub_70A3
	envelope $23
	callsub 1, MusicSub_70A3

Music1B_Ch4_Loop:
	fixed_length 6
	callsub 4, MusicSub_70A8
	callsub 3, MusicSub_70C2
	callsub 1, MusicSub_570B
	callsub 1, MusicSub_70BC
	callsub 2, MusicSub_70B9
	callsub 1, MusicSub_570B
	envelope $33
	note NOISE_66
	callsub 1, MusicSub_570B
	envelope $33
	note NOISE_66
	callsub 2, MusicSub_70B9
	callsub 1, MusicSub_7100
	variable_length
	callsub 1, MusicSub_70CF
	callsub 1, MusicSub_7100
	envelope $33
	callsub 4, MusicSub_70A3
	variable_length
	rest 12
	envelope $81
	callsub 7, MusicSub_70FD
	note NOISE_63, 12
	fixed_length 6
	callsub 2, MusicSub_70B9
	variable_length
	envelope $25
	note NOISE_66, 24
	fixed_length 3
	envelope $13
	callsub 1, MusicSub_70A3
	envelope $23
	callsub 1, MusicSub_70A3
	variable_length
	transpose 0
	fixed_length 6
	callsub 4, MusicSub_70A8
	jumpback Music1B_Ch4_Loop

; music subroutine
MusicSub_70A3:
	note NOISE_66

; music subroutine
MusicSub_70A4:
	note NOISE_66
	note NOISE_66
	note NOISE_66
	endsub

; music subroutine
MusicSub_70A8:
	callsub 1, MusicSub_70B9

; music subroutine
MusicSub_70AB:
	callsub 2, MusicSub_70B9
	envelope $33
	note NOISE_66
	envelope $22
	note NOISE_66
	note NOISE_66
	envelope $33
	note NOISE_66
	endsub

; music subroutine
MusicSub_70B9:
	envelope $33
	note NOISE_66

; music subroutine
MusicSub_70BC:
	envelope $22
	callsub 1, MusicSub_70A4
	endsub

; music subroutine
MusicSub_70C2:
	callsub 1, MusicSub_570B
	callsub 1, MusicSub_70BC
	callsub 1, MusicSub_70AB
	callsub 1, MusicSub_70A8
	endsub

; music subroutine
MusicSub_70CF:
	envelope $65
	note NOISE_48, 156
	callsub 1, MusicSub_70EF
	envelope $65
	note NOISE_48, 168
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	envelope $33
	note NOISE_63, 12
	envelope $65
	note NOISE_48, 156
	callsub 1, MusicSub_70EF
	envelope $65
	note NOISE_48, 96
	endsub

; music subroutine
MusicSub_70EF:
	callsub 1, MusicSub_5A52
	note NOISE_63, 12
	envelope $33
	note NOISE_63, 12
	envelope $82
	note NOISE_63, 12
	endsub

; music subroutine
MusicSub_70FD:
	note NOISE_63, 24
	endsub

; music subroutine
MusicSub_7100:
	fixed_length 3
	envelope $13
	callsub 2, MusicSub_70A3
	envelope $23
	callsub 2, MusicSub_70A3
	endsub

; music stream, song $13 channel 1 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble)
Music13_Ch1:
	transpose -12
	rest 188
	duty 1, $93
	note F#4, 4

; music stream, song $27 channel 1 (song $13 entered after its intro)
Music27_Ch1:
	transpose -12
	duty 1, $93
	note G_4, 12
	note C_4, 12
	note D#4, 12
	note C_4, 12
	note F_4, 12
	note C_4, 8
	note F#4, 12
	note C_4, 4
	note G_4, 92
	duty 1, $56
	note C_4, 36
	note C_4, 48
	note D_4, 4
	note D_4, 8
	note F_4, 4
	note A_4, 12
	note G_4, 92
	note C_4, 12
	note C_4, 12
	note C_4, 4
	duty 0, $56
	note D#4, 8
	note F_4, 4
	note F_4, 2
	note F#4, 10
	note F_4, 2
	note F#4, 10
	note F_4, 8
	note D#4, 28
	rest 240
	rest 236
	duty 2, $83
	note A#3, 4
	callsub 3, MusicSub_7207
	note C_4, 2
	note D#4, 2
	note C_4, 2
	note D#4, 18
	callsub 3, MusicSub_7207
	note A#4, 8
	duty 0, $75
	note C_4, 4
	note D#4, 8
	note F_4, 4
	note F#4, 8
	note F_4, 4
	note F#4, 8
	note F_4, 4
	note F#4, 8
	note F_4, 4
	note D#4, 8
	note A#3, 4
	note C_4, 8
	note D#4, 4
	note F#4, 8
	note C_4, 4
	note F_4, 2
	note F#4, 6
	note F_4, 4
	note D#4, 12
	note C_4, 30
	note C_5, 2
	note C#5, 4
	note D_5, 8
	note A#4, 4
	note C_5, 8
	note D#5, 4
	note F#5, 12
	note F#5, 8
	note F_5, 16
	duty 1, $74
	note C_5, 8
	note F#4, 4
	note F_4, 8
	note F#4, 4
	note F_4, 8
	note D#4, 12
	note C_4, 36
	duty 0, $65
	note A#4, 4
	note C_5, 8
	note D#5, 4
	note F#5, 12
	note F#5, 8
	note F_5, 4
	note F#5, 8
	note F_5, 4
	note C_5, 12
	note D#5, 12
	note C_5, 12
	note C_5, 24
	note G_4, 8
	note A#4, 4
	note B_4, 8
	note C_5, 4
	note F_4, 2
	note F#4, 6
	note F_4, 4
	note D#4, 12
	fixed_length 3
	callsub 6, MusicSub_7210
	note C_4
	variable_length
	note C_3, 9
	rest 192
	transpose 0
	duty 2, $64
	note G_3, 12
	note C_3, 8
	note F_3, 4
	note F#3, 8
	note F_3, 4
	note D#3, 8
	note C_3, 22
	note C_3, 2
	note F#3, 2
	note G_3, 2
	note C_4, 24
	jumpback Music13_Ch1

; music subroutine
MusicSub_7207:
	note C_4, 8
	note D#4, 4
	note F#4, 8
	note G_4, 4
	endsub

; music subroutine
MusicSub_7210:
	note C_4
	note C_3
	endsub

; music stream, song $13 channel 2 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble)
Music13_Ch2:
	rest 192

; music stream, song $27 channel 2 (song $13 entered after its intro)
Music27_Ch2:
	transpose -12
	rest 176
	duty 2, $74
	note C_5, 36
	note C_5, 48
	note F_4, 4
	note G_4, 8
	note A#4, 4
	note C_5, 2
	note D_5, 10
	note C_5, 92
	note C_5, 12
	note C_5, 12
	note C_5, 4
	duty 1, $75
	note A#4, 8
	note C_5, 4
	note C_5, 2
	note C#5, 10
	note C_5, 2
	note C#5, 10
	note C_5, 8
	note A#4, 28
	rest 192
	rest 96
	duty 1, $58
	note C_3, 84
	note C_4, 8
	note A#3, 4
	note C_4, 84
	note C_5, 8
	note A#4, 4
	duty 0, $57
	note C_5, 192
	rest 96
	duty 2, $64
	note F_5, 4
	note F#5, 2
	note G_5, 4
	note A#5, 2
	fixed_length 3
	add_transpose 24
	callsub 7, MusicSub_7210
	add_transpose -24
	variable_length
	note C_6, 4
	note C_5, 10
	note F#5, 4
	note F_5, 8
	note F#5, 4
	note F_5, 8
	note D#5, 100
	note F_4, 4
	note F#4, 2
	note G_4, 4
	note A#4, 2
	fixed_length 3
	add_transpose 12
	callsub 9, MusicSub_7210
	add_transpose -12
	variable_length
	note F_4, 2
	note F#4, 4
	note F_4, 8
	note F#4, 4
	note F_4, 8
	note D#4, 16
	note C_4, 8
	note F#3, 4
	note F_3, 8
	note F#3, 4
	note F_3, 8
	note D#3, 4
	note C_3, 44
	duty 0, $64
	note F#4, 4
	note G_4, 12
	note C_4, 8
	note F_4, 4
	note F#4, 8
	note F_4, 4
	note D#4, 8
	note C_4, 52
	duty 1, $64
	transpose 0
	callsub 3, MusicSub_72C9
	note G_2, 8
	note C_3, 112
	jumpback Music13_Ch2

; music subroutine
MusicSub_72C9:
	note G_2, 12
	note G_2, 8
	note F#2, 4
	endsub

; music stream, song $13 channel 3 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble)
Music13_Ch3:
	rest 192

; music stream, song $27 channel 3 (song $13 entered after its intro)
Music27_Ch3:
	rest 92
	load_wave 2
	transpose 0
	instrument $c0, $40, $40
	note C_4, 4
	note C_3, 12
	note D#3, 12
	note F_3, 12
	note F#3, 24
	note F#3, 8
	note G_3, 4
	note F_3, 8
	note D#3, 4
	note C_3, 8
	note A#2, 4
	instrument $81, $40, $40
	note C_3, 24
	volume 6
	note C_3, 24
	note C_3, 12
	volume 4
	note A#2, 8
	note C_3, 4
	note C#3, 12
	note C#2, 12
	note C_3, 24
	volume 6
	note C_3, 12
	volume 4
	note D#3, 8
	note C_3, 4
	note G_2, 24
	note A#2, 24
	instrument $c8, $40, $40
	note C_3, 12
	instrument $a8, $40, $40
	note C_3, 60
	note G_2, 8
	note C_3, 4
	note D#3, 8
	note F_3, 4
	note F_3, 4
	note F#3, 8
	note F_3, 4
	note F#3, 8
	note F_3, 8
	note D#3, 60
	note F_3, 4
	instrument $c0, $40, $40
	callsub 1, MusicSub_734F
	volume 6
	callsub 1, MusicSub_734F
	instrument $a8, $40, $40
	fixed_length 24
	callsub 10, MusicSub_7364
	variable_length
	rest 192
	jumpback Music13_Ch3

; music subroutine
MusicSub_734F:
	note G_3, 12
	note G_2, 12
	note A#2, 12
	note C_3, 20
	note C_3, 4
	note C#3, 8
	note D_3, 4
	note C_3, 8
	note A#2, 4
	note G_2, 12
	endsub

; music subroutine
MusicSub_7364:
	note C_3
	note A#2
	note G#2
	note G_2
	endsub

; music stream, song $13 channel 4 (Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble)
Music13_Ch4:
	callsub 1, MusicSub_739E

; music stream, song $27 channel 4 (song $13 entered after its intro)
Music27_Ch4:
	callsub 3, MusicSub_739E
	callsub 1, MusicSub_73C0
	callsub 4, MusicSub_73B7
	fixed_length 4
	callsub 6, MusicSub_6B04
	variable_length
	envelope $42
	note NOISE_66, 4
	fixed_length 2
	envelope $71
	callsub 4, MusicSub_6B04
	variable_length
	envelope $42
	note NOISE_66, 12
	callsub 46, MusicSub_73CA
	note NOISE_63, 20
	note NOISE_63, 4
	fixed_length 2
	envelope $42
	note NOISE_66
	envelope $71
	callsub 5, MusicSub_6B04
	variable_length
	jumpback Music13_Ch4

; music subroutine
MusicSub_739E:
	callsub 1, MusicSub_73C0
	callsub 5, MusicSub_73B7
	callsub 1, MusicSub_73AC
	callsub 1, MusicSub_73B7
	endsub

; music subroutine
MusicSub_73AC:
	envelope $32
	note NOISE_66, 8
	envelope $51
	note NOISE_63, 4
	envelope $63
	endsub

; music subroutine
MusicSub_73B7:
	note NOISE_63, 8
	envelope $52
	note NOISE_63, 4
	envelope $62
	endsub

; music subroutine
MusicSub_73C0:
	callsub 1, MusicSub_73AC
	callsub 6, MusicSub_73B7
	callsub 2, MusicSub_73AC
	endsub

; music subroutine
MusicSub_73CA:
	callsub 1, MusicSub_5A52
	note NOISE_63, 24
	endsub

; music stream, song $14 channel 1 (never requested)
Music14_Ch1:
	rest 192
	rest 96
	callsub 1, MusicSub_740E

; music stream, song $28 channel 1 (song $14 entered after its intro; never requested)
Music28_Ch1:
	callsub 1, MusicSub_746E
	add_transpose -20
	callsub 1, MusicSub_7499
	transpose 0
	callsub 1, MusicSub_74B3
	add_transpose -4
	callsub 1, MusicSub_74B3
	add_transpose -8
	callsub 1, MusicSub_7499
	add_transpose 12
	callsub 1, MusicSub_746E
	add_transpose -8
	duty 1, $73
	callsub 1, MusicSub_744F
	note D_4, 30
	add_transpose -12
	note G_3, 6
	callsub 1, MusicSub_744F
	note D_4, 36
	add_transpose -12
	callsub 1, MusicSub_74A7
	callsub 1, MusicSub_740E
	jumpback Music28_Ch1

; music subroutine
MusicSub_740E:
	transpose 0
	duty 2, $81

; music subroutine
MusicSub_7411:
	fixed_length 6
	note C_3
	note D#3
	note C_3
	note F_3
	note C_3
	note F#3
	note C_3
	note G_3
	note C_3
	note A#3
	note C_3
	note A#3
	note C_4
	note A#3
	note G_3
	note C_4
	variable_length
	endsub

; music subroutine
MusicSub_7424:
	callsub 1, MusicSub_743C
	callsub 1, MusicSub_7444
	callsub 1, MusicSub_743C
	note D_4, 6
	note G_4, 48
	note D#5, 6
	note D_5, 6
	callsub 1, MusicSub_743C
	callsub 1, MusicSub_7444
	endsub

; music subroutine
MusicSub_743C:
	fixed_length 6
	note C_4
	note D#4
	note F_4
	note G_4
	note A#4
	variable_length
	endsub

; music subroutine
MusicSub_7444:
	note C_5, 30
	note D#5, 6
	note D_5, 12
	note C_5, 6
	note A#4, 12
	endsub

; music subroutine
MusicSub_744F:
	note F_4, 6
	note G_4, 12
	note D#4, 6
	note F_4, 12
	note D_4, 6
	note D#4, 12
	note C_4, 6
	endsub

; music subroutine
MusicSub_745E:
	fixed_length 6
	note C_5
	note D#5
	note C_5
	note F_5
	note C_5
	note F#5
	callsub 5, MusicSub_746B
	variable_length
	endsub

; music subroutine
MusicSub_746B:
	note C_5
	note G_5
	endsub

; music subroutine
MusicSub_746E:
	transpose -12
	duty 0, $73
	callsub 1, MusicSub_7424
	note C_5, 6
	note C_5, 30
	note C_5, 6
	note C_5, 30
	fixed_length 3
	duty 1, $71
	note C_5
	note A#4
	note A_4
	note G#4
	note D_4
	note C_4
	note A#3
	note A_3
	variable_length
	duty 1, $73
	add_transpose -4
	callsub 1, MusicSub_7424
	add_transpose 24
	duty 0, $62
	callsub 1, MusicSub_7411
	endsub

; music subroutine
MusicSub_7499:
	duty 1, $74
	callsub 1, MusicSub_744F
	note D_4, 30
	note G_3, 6
	callsub 1, MusicSub_744F
	note D_4, 36

; music subroutine
MusicSub_74A7:
	callsub 1, MusicSub_744F
	note D_4, 6
	note C_4, 6
	note D#4, 12
	note F_4, 12
	endsub

; music subroutine
MusicSub_74B3:
	duty 2, $81
	callsub 1, MusicSub_7411
	duty 0, $52
	callsub 1, MusicSub_745E
	endsub

; music stream, song $14 channel 2 (never requested)
Music14_Ch2:
	transpose -12
	callsub 8, MusicSub_74EA

; music stream, song $28 channel 2 (song $14 entered after its intro; never requested)
Music28_Ch2:
	transpose -12
	callsub 8, MusicSub_74EA
	add_transpose -4
	callsub 8, MusicSub_74EA
	add_transpose 4
	callsub 10, MusicSub_74EA
	add_transpose -4
	callsub 4, MusicSub_74EA
	add_transpose 4
	callsub 14, MusicSub_74EA
	add_transpose -4
	callsub 8, MusicSub_74EA
	add_transpose 4
	callsub 8, MusicSub_74EA
	jumpback Music28_Ch2

; music subroutine
MusicSub_74EA:
	fixed_length 6
	duty 1, $82
	note C_4
	callsub 2, MusicSub_74F6
	duty 1, $62
	note C_4
	variable_length
	endsub

; music subroutine
MusicSub_74F6:
	duty 1, $55
	note C_4
	duty 1, $44
	note C_4
	duty 1, $46
	note C_4
	endsub

; music stream, song $14 channel 3 (never requested)
Music14_Ch3:
	rest 192
	instrument $91, $40, $40
	load_wave 2
	transpose -7
	fixed_length 12
	note G_3
	volume 6
	callsub 5, MusicSub_6FED
	transpose 0
	variable_length
	note C_3, 6
	instrument $c8, $40, $40
	note C_3, 12
	note C_3, 102

; music stream, song $28 channel 3 (song $14 entered after its intro; never requested)
Music28_Ch3:
	transpose 0
	callsub 2, MusicSub_7568
	add_transpose -4
	callsub 2, MusicSub_7568
	add_transpose 4
	callsub 1, MusicSub_758A
	callsub 1, MusicSub_7568
	add_transpose -4
	callsub 1, MusicSub_7568
	add_transpose 4
	callsub 1, MusicSub_758A
	callsub 2, MusicSub_7568
	add_transpose -4
	callsub 2, MusicSub_7568
	add_transpose 16
	volume 6
	callsub 1, MusicSub_75AA
	note C_4, 18
	note C_2, 12
	note C_2, 6
	add_transpose -12
	callsub 1, MusicSub_75AA
	callsub 1, MusicSub_75B7
	add_transpose -12
	callsub 1, MusicSub_75AA
	add_transpose 12
	note C_3, 12
	note C_3, 6
	note C_3, 6
	note C_3, 6
	note C_3, 102
	jumpback Music28_Ch3

; music subroutine
MusicSub_7568:
	instrument $c1, $40, $40
	note C_3, 6
	callsub 1, MusicSub_7583
	note C_3, 60
	callsub 1, MusicSub_7583
	volume 4
	note A#2, 6
	callsub 1, MusicSub_7583
	volume 4
	note C_3, 6
	volume 6
	note C_3, 78
	endsub

; music subroutine
MusicSub_7583:
	volume 4
	note C_3, 6
	volume 6
	note C_3, 6
	endsub

; music subroutine
MusicSub_758A:
	instrument $da, $50, $40
	callsub 1, MusicSub_75AA
	callsub 1, MusicSub_75B7
	callsub 1, MusicSub_75AA
	callsub 1, MusicSub_75B7
	callsub 1, MusicSub_75AA
	note C_4, 12
	fixed_length 6
	note C_4
	note C_3
	note C_4
	note C_3
	variable_length
	instrument $c1, $40, $40
	endsub

; music subroutine
MusicSub_75AA:
	note C_4, 6
	note C_4, 12
	note C_4, 6
	note C_4, 12
	note C_4, 6
	note C_4, 18
	endsub

; music subroutine
MusicSub_75B7:
	note C_4, 18
	note C_3, 12
	note C_3, 6
	endsub

; music stream, song $14 channel 4 (never requested)
Music14_Ch4:
	callsub 2, MusicSub_4F1C

; music stream, song $28 channel 4 (song $14 entered after its intro; never requested)
Music28_Ch4:
	transpose 0
	callsub 3, MusicSub_4F1C
	rest 144
	envelope $61
	fixed_length 3
	callsub 16, MusicSub_75F8
	variable_length
	callsub 1, MusicSub_75FA
	callsub 32, MusicSub_763A
	callsub 1, MusicSub_75FA
	callsub 60, MusicSub_763A
	envelope $61
	fixed_length 3
	callsub 16, MusicSub_75F8
	fixed_length 24
	envelope $77
	note NOISE_63
	envelope $67
	note NOISE_63
	envelope $57
	note NOISE_63
	variable_length
	envelope $47
	note NOISE_63, 120
	rest 192
	jumpback Music28_Ch4

; music subroutine
MusicSub_75F8:
	note NOISE_63
	endsub

; music subroutine
MusicSub_75FA:
	callsub 3, MusicSub_762D
	note NOISE_63, 12
	envelope $42
	note NOISE_66, 6
	envelope $54
	note NOISE_63, 6
	callsub 3, MusicSub_762D
	envelope $34
	note NOISE_66, 12
	note NOISE_66, 12
	callsub 2, MusicSub_762D
	envelope $34
	fixed_length 6
	note NOISE_66
	note NOISE_66
	note NOISE_66
	note NOISE_66
	envelope $54
	note NOISE_63
	envelope $34
	note NOISE_66
	variable_length
	envelope $51
	note NOISE_66, 3
	note NOISE_66, 3
	callsub 1, MusicSub_5A52
	note NOISE_63, 6
	endsub

; music subroutine
MusicSub_762D:
	envelope $92
	note NOISE_63, 12
	envelope $61
	note NOISE_63, 6
	note NOISE_63, 6
	envelope $92
	endsub

; music subroutine
MusicSub_763A:
	envelope $46
	note NOISE_63, 6
	envelope $13
	note NOISE_66, 3
	note NOISE_66, 3
	endsub

; music stream, song $15 channel 1 (Polar Pitfalls, Tundra Blunda, Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music15_Ch1:
	transpose 0
	duty 2, $51
	fixed_length 6
	callsub 9, MusicSub_76B8

Music29_Ch1_Loop:
	transpose 0
	duty 2, $52
	fixed_length 6
	rest
	note C_4
	callsub 1, MusicSub_76D8
	add_transpose 12
	callsub 1, MusicSub_76D8
	duty 2, $43
	callsub 2, MusicSub_76DB
	duty 2, $24
	callsub 2, MusicSub_76DB
	add_transpose -12
	variable_length
	callsub 1, MusicSub_770B
	duty 2, $62
	fixed_length 6
	rest
	note C_4
	add_transpose -12
	callsub 1, MusicSub_76D8
	add_transpose 12
	duty 2, $52
	callsub 1, MusicSub_76D8
	add_transpose 12
	duty 2, $42
	callsub 1, MusicSub_76DB
	duty 2, $52
	callsub 3, MusicSub_76E0
	transpose 0
	variable_length
	callsub 1, MusicSub_770B
	callsub 2, MusicSub_4F1C
	duty 2, $72
	callsub 1, MusicSub_76E6
	duty 1, $65
	callsub 1, MusicSub_76E6
	duty 0, $56
	callsub 1, MusicSub_76E6
	duty 2, $47
	callsub 1, MusicSub_76E6
	duty 2, $82
	add_transpose -12
	callsub 3, MusicSub_76FC
	duty 2, $56
	callsub 1, MusicSub_76FC
	jumpback Music15_Ch1

; music stream, song $29 channel 1 (song $15 entered after its intro)
Music29_Ch1:
	callsub 5, MusicSub_4F1C
	jumpback Music29_Ch1_Loop

; music subroutine
MusicSub_76B8:
	callsub 1, MusicSub_76CF
	note A#3
	callsub 1, MusicSub_76D4
	callsub 3, MusicSub_76CF
	note A#3
	callsub 1, MusicSub_76D4
	note D#4
	callsub 1, MusicSub_76D4
	note D_4
	callsub 1, MusicSub_76D4
	endsub

; music subroutine
MusicSub_76CF:
	note C_4
	callsub 1, MusicSub_76D4
	endsub

; music subroutine
MusicSub_76D4:
	note G_4
	note A#4
	note C_5
	endsub

; music subroutine
MusicSub_76D8:
	note D_4
	note D#4
	note F_4

; music subroutine
MusicSub_76DB:
	note G_4
	note G#4
	note A#4
	note C_5
	endsub

; music subroutine
MusicSub_76E0:
	add_transpose -12
	callsub 1, MusicSub_76DB
	endsub

; music subroutine
MusicSub_76E6:
	note C_4, 6
	note G_4, 6
	note F_4, 6
	note G_4, 12
	note G_4, 6
	note A#4, 18
	fixed_length 6
	note G_4
	note F_4
	note G_4
	note D#4
	note G_4
	note D_4
	note G_4
	variable_length
	endsub

; music subroutine
MusicSub_76FC:
	callsub 1, MusicSub_7702
	note C_6, 60
	endsub

; music subroutine
MusicSub_7702:
	fixed_length 6
	note C_5
	note D_5
	note D#5
	note C_5
	note G_5
	note C_5
	variable_length
	endsub

; music subroutine
MusicSub_770B:
	duty 1, $97
	note C_4, 24
	note D_4, 12
	note D#4, 156
	note G_3, 24
	note F_3, 12
	note C_3, 156
	endsub

; music stream, song $15 channel 2 (Polar Pitfalls, Tundra Blunda, Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music15_Ch2:
	rest 12
	transpose 0
	duty 2, $24
	fixed_length 6
	callsub 5, MusicSub_76B8
	callsub 1, MusicSub_76CF
	note A#3
	callsub 1, MusicSub_76D4
	callsub 1, MusicSub_76CF
	note C_4
	note G_4

Music29_Ch2_Loop:
	transpose 0
	fixed_length 6
	duty 2, $24
	callsub 19, MusicSub_777E
	variable_length
	duty 2, $58
	note C_3, 82
	rest 2
	note C_3, 12
	note D_3, 96
	note D#3, 82
	rest 2
	note D#3, 12
	note F_3, 96
	rest 12
	duty 2, $53
	callsub 1, MusicSub_76E6
	duty 1, $44
	callsub 1, MusicSub_76E6
	duty 0, $35
	callsub 1, MusicSub_76E6
	duty 2, $26
	callsub 1, MusicSub_76E6
	duty 1, $44
	rest 36
	callsub 2, MusicSub_76FC
	duty 1, $65
	add_transpose -12
	callsub 1, MusicSub_76FC
	duty 0, $37
	callsub 1, MusicSub_7702
	note C_6, 12
	jumpback Music15_Ch2

; music stream, song $29 channel 2 (song $15 entered after its intro)
Music29_Ch2:
	rest 204
	rest 84
	jumpback Music29_Ch2_Loop

; music subroutine
MusicSub_777E:
	callsub 2, MusicSub_778F
	duty 0, $47
	note G_2
	rest
	callsub 1, MusicSub_778F
	duty 0, $66
	note G_2
	duty 0, $47
	note C_3
	endsub

; music subroutine
MusicSub_778F:
	duty 0, $66
	note G_3
	duty 0, $47
	note C_3
	note G_3
	duty 0, $38
	note C_3
	endsub

; music stream, song $15 channel 3 (Polar Pitfalls, Tundra Blunda, Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music15_Ch3:
	transpose 0
	instrument $81, $50, $40
	load_wave 2
	fixed_length 24
	add_transpose -7
	note G_3
	volume 6
	callsub 1, MusicSub_6FE7
	add_transpose -5
	load_wave 3
	instrument $8a, $60, $40
	note C_4, 24
	note D_4, 12
	note D#4, 24
	note D#4, 12
	note G_4, 24
	note A#4, 24
	note A_4, 12
	note G_4, 24
	instrument $c9, $70, $40
	note A_4, 12
	callsub 3, MusicSub_7802
	instrument $95, $70, $40
	note G_4, 240
	instrument $8a, $60, $40
	note C_4, 24
	note D_4, 12
	note D#4, 24
	note D_4, 12
	note C_4, 24
	add_transpose 12

; music stream, song $29 channel 3 (song $15 entered after its intro)
Music29_Ch3:
	transpose 0
	load_wave 2
	instrument $95, $40, $40
	callsub 2, MusicSub_7807
	callsub 1, MusicSub_780A
	callsub 1, MusicSub_7834
	rest 12
	instrument $98, $50, $40
	callsub 15, MusicSub_7852
	note C_3, 12
	callsub 1, MusicSub_7834
	jumpback Music15_Ch3

; music subroutine
MusicSub_7802:
	note G_4, 12
	note A_4, 12
	endsub

; music subroutine
MusicSub_7807:
	callsub 1, MusicSub_7815

; music subroutine
MusicSub_780A:
	callsub 2, MusicSub_7815
	callsub 1, MusicSub_781D
	note A#3, 12
	note C_4, 12
	endsub

; music subroutine
MusicSub_7815:
	callsub 1, MusicSub_781D
	note G_3, 12
	note A#3, 12
	endsub

; music subroutine
MusicSub_781D:
	note C_3, 24
	volume 6
	note C_3, 24
	note C_3, 24
	volume 4
	note C_3, 12
	note A#2, 12
	note C_3, 24
	volume 6
	note C_3, 24
	volume 4
	note F_3, 12
	note C_3, 12
	endsub

; music subroutine
MusicSub_7834:
	callsub 10, MusicSub_783D
	note C_3, 12
	note C_3, 12
	endsub

; music subroutine
MusicSub_783D:
	instrument $d0, $40, $40
	note C_3, 12
	note C_3, 12
	instrument $e0, $40, $40
	note C_3, 6
	note C_3, 6
	instrument $d0, $40, $40
	endsub

; music subroutine
MusicSub_7852:
	note C_3, 24
	endsub

; music stream, song $15 channel 4 (Polar Pitfalls, Tundra Blunda, Rocketeer Rally, Footloose Falls, Rickety Rapids)
Music15_Ch4:
	callsub 4, MusicSub_4F1C

; music stream, song $29 channel 4 (song $15 entered after its intro)
Music29_Ch4:
	transpose 0
	callsub 2, MusicSub_4F1C
	rest 12
	envelope $72
	fixed_length 24
	callsub 7, MusicSub_6B04
	variable_length
	note NOISE_63, 12
	callsub 10, MusicSub_787C
	rest 12
	envelope $62
	fixed_length 24
	callsub 31, MusicSub_6B04
	variable_length
	note NOISE_63, 12
	jumpback Music15_Ch4

; music subroutine
MusicSub_787C:
	callsub 1, MusicSub_78AA
	note NOISE_66, 12
	callsub 1, MusicSub_78B0
	callsub 1, MusicSub_78AA
	envelope $72
	note NOISE_63, 12
	callsub 1, MusicSub_78B0
	callsub 1, MusicSub_78AA
	note NOISE_66, 12
	callsub 1, MusicSub_78B0
	note NOISE_66, 6
	note NOISE_66, 6
	envelope $91
	fixed_length 3
	callsub 4, MusicSub_6B04
	variable_length
	envelope $72
	note NOISE_63, 12
	callsub 1, MusicSub_78B0
	endsub

; music subroutine
MusicSub_78AA:
	envelope $41
	note NOISE_66, 6
	note NOISE_66, 6

; music subroutine
MusicSub_78B0:
	envelope $76
	note NOISE_63, 6
	envelope $41
	note NOISE_66, 6
	endsub

; music stream, song $16 channel 1 (Stalagmite Frights, Haunted Hollows, Ghoulish Grotto, Ugly Ducting)
Music16_Ch1:
	rest 192
	transpose -12
	duty 2, $b3
	callsub 1, MusicSub_7906
	transpose 0
	duty 2, $66
	callsub 1, MusicSub_7906

; music stream, song $2a channel 1 (song $16 entered after its intro)
Music2A_Ch1:
	transpose 0
	rest 192
	callsub 1, MusicSub_7923
	callsub 1, MusicSub_794C
	callsub 1, MusicSub_7985
	callsub 1, MusicSub_794C
	callsub 1, MusicSub_7985
	duty 0, $a1
	callsub 1, MusicSub_79B1
	duty 2, $82
	callsub 1, MusicSub_79B1
	callsub 1, MusicSub_79C9
	duty 0, $a1
	callsub 1, MusicSub_79B1
	duty 2, $82
	callsub 1, MusicSub_79B1
	callsub 1, MusicSub_794C
	callsub 1, MusicSub_7985
	duty 2, $57
	callsub 1, MusicSub_7906
	callsub 2, MusicSub_4F1C
	duty 2, $57
	callsub 1, MusicSub_7906
	jumpback Music2A_Ch1

; music subroutine
MusicSub_7906:
	callsub 1, MusicSub_7917
	note G_3, 12
	callsub 4, MusicSub_7920
	callsub 1, MusicSub_7917
	note A#3, 12
	callsub 4, MusicSub_7920
	endsub

; music subroutine
MusicSub_7917:
	note C_3, 12
	note G_3, 24
	note G_3, 24
	note G_3, 24
	endsub

; music subroutine
MusicSub_7920:
	note G#3, 24
	endsub

; music subroutine
MusicSub_7923:
	duty 2, $52
	callsub 1, MusicSub_7941
	note G_4
	note F#4
	note F_4
	note E_4
	note D#4
	note D_4
	note C#4
	add_transpose -12
	duty 0, $53
	callsub 1, MusicSub_7941
	add_transpose 12
	note A_3
	note G#3
	note G_3
	note G#3
	note A_3
	note A#3
	note B_3
	variable_length
	endsub

; music subroutine
MusicSub_7941:
	fixed_length 6
	note C_4
	note C#4
	note D_4
	note D#4
	note E_4
	note F_4
	note F#4
	note G_4
	note G#4
	endsub

; music subroutine
MusicSub_794C:
	callsub 1, MusicSub_7967
	fixed_length 12
	callsub 3, MusicSub_797E
	note A#4
	note C_5
	variable_length
	callsub 1, MusicSub_7967
	note A#4, 24
	note A#4, 24
	note A#4, 24
	note A#4, 12
	duty 2, $83
	note C_5, 12
	endsub

; music subroutine
MusicSub_7967:
	duty 2, $86
	note D_5, 12
	note E_5, 12
	duty 2, $75
	note C_5, 13
	duty 2, $76
	note G_4, 35
	note C_5, 12
	duty 2, $84
	note G_4, 12
	duty 2, $75
	endsub

; music subroutine
MusicSub_797E:
	note A#4
	duty 2, $64
	note G_4
	duty 2, $75
	endsub

; music subroutine
MusicSub_7985:
	fixed_length 12
	callsub 8, MusicSub_79A1
	duty 2, $87
	note G#3
	callsub 3, MusicSub_79A8
	note D_4
	duty 2, $83
	note D_4
	note E_4
	duty 2, $65
	note C_4
	note D_4
	note E_4
	duty 2, $56
	note C_4
	note D_4
	note E_4
	variable_length
	endsub

; music subroutine
MusicSub_79A1:
	duty 0, $85
	note G_3
	duty 0, $73
	note C_3
	endsub

; music subroutine
MusicSub_79A8:
	duty 2, $74
	note D_4
	duty 2, $84
	note D_4
	duty 2, $74
	endsub

; music subroutine
MusicSub_79B1:
	fixed_length 12
	callsub 1, MusicSub_79C2
	callsub 2, MusicSub_79C1
	callsub 1, MusicSub_79C6
	callsub 2, MusicSub_79C5
	variable_length
	endsub

; music subroutine
MusicSub_79C1:
	note C_4

; music subroutine
MusicSub_79C2:
	note C_3
	note G_3
	endsub

; music subroutine
MusicSub_79C5:
	note C_4

; music subroutine
MusicSub_79C6:
	note C_3
	note F_3
	endsub

; music subroutine
MusicSub_79C9:
	duty 2, $68
	add_transpose -12
	note D#4, 12
	note D_4, 24
	note D#4, 72
	note D_4, 12
	note D#4, 12
	note F_4, 12
	note D#4, 24
	note D_4, 12
	note C_4, 12
	note D#4, 12
	note D_4, 24
	note D#4, 72
	note F_4, 12
	note G_4, 12
	note G#4, 12
	note A#4, 24
	note C_5, 12
	note C_5, 12
	add_transpose 12
	endsub

; music stream, song $16 channel 2 (Stalagmite Frights, Haunted Hollows, Ghoulish Grotto, Ugly Ducting)
Music16_Ch2:
	transpose 0
	callsub 1, MusicSub_7A15
	callsub 19, MusicSub_7A19

Music16_Ch2_Loop:
	callsub 67, MusicSub_7A19
	fixed_length 6
	callsub 1, MusicSub_7A25
	callsub 1, MusicSub_7923
	callsub 1, MusicSub_7A15
	callsub 31, MusicSub_7A19
	jumpback Music16_Ch2_Loop

; music stream, song $2a channel 2 (song $16 entered after its intro)
Music2A_Ch2:
	transpose 0
	rest 12
	jumpback Music16_Ch2_Loop

; music subroutine
MusicSub_7A15:
	duty 1, $54
	note C_4, 12

; music subroutine
MusicSub_7A19:
	fixed_length 6
	callsub 1, MusicSub_7A25
	duty 1, $54
	note C_4
	duty 1, $43
	note C_4
	variable_length
	endsub

; music subroutine
MusicSub_7A25:
	duty 1, $52
	note C_3
	duty 1, $43
	note C_4
	duty 1, $52
	note C_3
	duty 1, $42
	note C_3
	duty 1, $54
	note C_4
	duty 1, $42
	note C_3
	endsub

; music stream, song $16 channel 3 (Stalagmite Frights, Haunted Hollows, Ghoulish Grotto, Ugly Ducting)
Music16_Ch3:
	callsub 3, MusicSub_4F1C

; music stream, song $2a channel 3 (song $16 entered after its intro)
Music2A_Ch3:
	transpose 0
	load_wave 6
	callsub 1, MusicSub_7A43
	jumpback Music2A_Ch3

; music subroutine
MusicSub_7A43:
	instrument $bd, $30, $40
	callsub 1, MusicSub_7A54
	volume 3
	note C_3, 12
	volume 5
	note C_3, 36
	callsub 1, MusicSub_7A5B
	endsub

; music subroutine
MusicSub_7A54:
	note C_3, 12
	volume 5
	note C_3, 24
	note C_3, 12

; music subroutine
MusicSub_7A5B:
	note C_3, 12
	volume 6
	note C_3, 36
	endsub

; music stream, song $16 channel 4 (Stalagmite Frights, Haunted Hollows, Ghoulish Grotto, Ugly Ducting)
Music16_Ch4:
	callsub 4, MusicSub_4F1C
	rest 144
	callsub 1, MusicSub_5A52
	fixed_length 6
	callsub 8, MusicSub_6B04

; music stream, song $2a channel 4 (song $16 entered after its intro)
Music2A_Ch4:
	callsub 13, MusicSub_7A73
	jumpback Music2A_Ch4

; music subroutine
MusicSub_7A73:
	fixed_length 12
	callsub 1, MusicSub_7A83
	callsub 1, MusicSub_7A98
	callsub 1, MusicSub_7A83
	callsub 1, MusicSub_7AAA
	variable_length
	endsub

; music subroutine
MusicSub_7A83:
	callsub 1, MusicSub_7A8E
	note NOISE_66
	note NOISE_66
	note NOISE_66
	callsub 1, MusicSub_5A52
	note NOISE_63
	endsub

; music subroutine
MusicSub_7A8E:
	callsub 1, MusicSub_5A52
	note NOISE_63
	envelope $22
	note NOISE_66
	note NOISE_66
	note NOISE_66
	endsub

; music subroutine
MusicSub_7A98:
	callsub 1, MusicSub_7A8E
	callsub 1, MusicSub_5A52
	note NOISE_63
	envelope $22
	note NOISE_66
	callsub 1, MusicSub_5A52
	note NOISE_63
	envelope $33
	note NOISE_63
	endsub

; music subroutine
MusicSub_7AAA:
	callsub 1, MusicSub_7A8E
	fixed_length 6
	callsub 1, MusicSub_5A52
	note NOISE_63
	note NOISE_63
	envelope $41
	note NOISE_66
	callsub 1, MusicSub_5A52
	note NOISE_63
	envelope $41
	note NOISE_66
	callsub 1, MusicSub_5A52
	callsub 3, MusicSub_6B04
	endsub

; music stream, song $06 channel 1 (bonus stage intro text (05:6296))
Music06_Ch1:
	transpose 0
	rest 15

Music06_Ch1_Loop:
	duty 0, $64
	callsub 1, MusicSub_7AE7
	note F#4, 20
	note G_4, 16
	duty 2, $83
	note A_3, 12
	note A_3, 24
	duty 0, $64
	callsub 1, MusicSub_7AE7
	note F#4, 24
	fixed_length 8
	note G_4
	note F#4
	note G_4
	note G#4
	note A_4
	note A#4
	variable_length
	jumpback Music06_Ch1_Loop

; music subroutine
MusicSub_7AE7:
	rest 8
	note E_4, 16
	note F#4, 20
	note G_4, 16
	note F#4, 12
	note E_4, 8
	note F#4, 24
	note E_4, 16
	endsub

; music stream, song $06 channel 2 (bonus stage intro text (05:6296))
Music06_Ch2:
	transpose 0
	rest 15

Music06_Ch2_Loop:
	duty 1, $64
	callsub 1, MusicSub_7B15
	note D_4, 20
	note E_4, 16
	rest 36
	callsub 1, MusicSub_7B15
	note D_4, 24
	fixed_length 8
	note C#4
	note G_3
	note G#3
	note A_3
	note A#3
	note B_3
	variable_length
	jumpback Music06_Ch2_Loop

; music subroutine
MusicSub_7B15:
	rest 8
	note C#4, 16
	note D_4, 20
	note E_4, 16
	note D_4, 12
	note C#4, 8
	note D_4, 24
	note C#4, 16
	endsub

; music stream, song $06 channel 3 (bonus stage intro text (05:6296))
Music06_Ch3:
	transpose 0
	load_wave 3
	instrument $c0, $50, $40
	note E_2, 3
	note G_2, 8
	note G#2, 4

Music06_Ch3_Loop:
	callsub 3, MusicSub_7B45
	fixed_length 12
	callsub 4, MusicSub_7B54
	fixed_length 8
	note A_2
	note A_2
	note A#2
	note B_2
	note C_3
	note C#3
	variable_length
	jumpback Music06_Ch3_Loop

; music subroutine
MusicSub_7B45:
	fixed_length 12
	callsub 6, MusicSub_7B54
	variable_length
	note A_2, 8
	note E_2, 4
	note G_2, 8
	note G#2, 4
	endsub

; music subroutine
MusicSub_7B54:
	note A_2
	endsub

; music stream, song $06 channel 4 (bonus stage intro text (05:6296))
Music06_Ch4:
	callsub 1, MusicSub_5A52
	note NOISE_63, 3
	fixed_length 4
	callsub 3, MusicSub_6B04
	variable_length

Music06_Ch4_Loop:
	callsub 14, MusicSub_7B6E
	callsub 1, MusicSub_5A52
	fixed_length 8
	callsub 6, MusicSub_6B04
	variable_length
	jumpback Music06_Ch4_Loop

; music subroutine
MusicSub_7B6E:
	envelope $71
	note NOISE_48, 9
	envelope $15
	note NOISE_66, 3
	callsub 1, MusicSub_5A52
	note NOISE_63, 9
	envelope $13
	note NOISE_66, 3
	endsub

; music stream, song $07 channel 1 (bonus stages (header byte $f3 + $14))
Music07_Ch1:
	rest 8

Music07_Ch1_Loop:
	transpose 0
	duty 1, $73
	note B_4, 10
	note B_4, 16
	duty 0, $75
	note D_3, 22
	duty 1, $73
	note B_4, 10
	note B_4, 16
	duty 0, $77
	note D_3, 32
	duty 1, $74
	note D_4, 6
	note E_4, 10
	note G_4, 48
	note D_4, 6
	note D#4, 10
	note E_4, 16
	note G_4, 32
	note E_4, 6
	note G_4, 10
	note A_4, 2
	note A#4, 14
	note A_4, 2
	note A#4, 14
	note A#4, 6
	note A_4, 10
	note G_4, 6
	note E_4, 16
	note G_4, 10
	duty 2, $74
	note A_3, 6
	note A#3, 10
	note B_3, 16
	duty 1, $74
	note D_4, 6
	note E_4, 10
	note G_4, 32
	note G_4, 16
	note D_4, 6
	note D#4, 10
	note E_4, 32
	note G_4, 16
	note E_4, 6
	note G_4, 10
	note A_4, 2
	note A#4, 14
	note A_4, 2
	note A#4, 14
	note A#4, 6
	note A_4, 10
	note G_4, 6
	note E_4, 10
	duty 0, $82
	note A_4, 2
	note A#4, 14
	note A#4, 16
	note A#4, 6
	note A_4, 10
	note G_4, 6
	note E_4, 10
	duty 1, $74
	note A_4, 2
	note A#4, 14
	note A_4, 2
	note A#4, 14
	note A#4, 6
	note A_4, 10
	note G_4, 6
	note A_4, 10
	note A#4, 6
	note B_4, 10
	note D_5, 6
	note D#5, 10
	note E_5, 32
	duty 2, $93
	note A#3, 6
	note B_3, 10
	note D_4, 16
	note A#3, 6
	note B_3, 10
	note D_4, 6
	note G_3, 10
	note G#3, 6
	note A_3, 10
	note G_3, 6
	note E_3, 10
	note G_3, 32
	note A_3, 6
	note A#3, 10
	note A#3, 6
	note A_3, 5
	note G_3, 6
	note E_3, 5
	note G_3, 10
	note D_3, 6
	note E_3, 10
	note G_3, 16
	duty 0, $83
	note A_3, 6
	note A#3, 10
	note B_3, 6
	note D_4, 10
	note D#4, 6
	note E_4, 10
	note G_4, 32
	duty 1, $74
	note G_4, 16
	note D_4, 6
	note D#4, 10
	note E_4, 32
	note G_4, 16
	note E_4, 6
	note G_4, 10
	note A_4, 2
	note A#4, 14
	note A_4, 2
	note A#4, 14
	note A#4, 6
	note A_4, 10
	note G_4, 6
	note E_4, 10
	duty 0, $82
	note A_4, 2
	note A#4, 14
	note A#4, 16
	note A#4, 6
	note A_4, 10
	note G_4, 6
	note E_4, 10
	duty 1, $74
	note A_4, 2
	note A#4, 14
	note A_4, 2
	note A#4, 14
	note A#4, 6
	note A_4, 10
	note G_4, 6
	note A_4, 10
	note A#4, 6
	note B_4, 10
	note D_5, 6
	note D#5, 10
	note E_5, 16
	duty 0, $85
	note D_5, 6
	note E_5, 10
	note G_5, 32
	note G_4, 16
	note D_5, 6
	note E_5, 10
	note G_5, 32
	note G_4, 16
	note D_5, 6
	note E_5, 16
	note G_5, 16
	note G_5, 16
	note G_5, 10
	note G_5, 16
	note G_5, 54
	note D_4, 10
	note D#4, 6
	note E_4, 10
	note G_4, 16
	note E_4, 6
	note G_4, 16
	note E_4, 10
	note G_4, 16
	note E_4, 6
	note G_4, 16
	note E_4, 10
	note G_4, 6
	note A_4, 10
	note A#4, 6
	note B_4, 16
	note A_4, 16
	note G_4, 10
	note E_4, 16
	note D_4, 54
	note D_4, 10
	note D#4, 6
	note E_4, 10
	note G_4, 16
	note E_4, 6
	note G_4, 16
	note E_4, 10
	note G_4, 16
	note E_4, 6
	note G_4, 16
	note E_4, 10
	note G_4, 6
	note G#4, 5
	note A_4, 6
	note A#4, 5
	music_jump Music07_Ch1_Loop

; music stream, song $07 channel 2 (bonus stages (header byte $f3 + $14))
Music07_Ch2:
	rest 8

Music07_Ch2_Loop:
	transpose 0
	duty 0, $74
	note C_4, 10
	note C_4, 38
	note C_4, 10
	note C_4, 38
	rest 234
	duty 2, $74
	note F#3, 6
	note F#3, 10
	note G_3, 16
	note A#3, 6
	note B_3, 10
	note D_4, 32
	duty 0, $84
	note D_4, 64
	note C_4, 214
	duty 2, $74
	note F_4, 10
	note F#4, 6
	note G_4, 10
	note A_4, 6
	note A#4, 10
	note B_4, 214
	duty 0, $84
	rest 106
	note D_4, 64
	note C_4, 214
	duty 2, $57
	note A_3, 10
	note A#3, 6
	note B_3, 10
	note D_4, 6
	note D#4, 10
	note E_4, 16
	rest 48
	duty 0, $84
	note D_4, 64
	note E_4, 38
	note D_4, 16
	note D_4, 16
	note E_4, 10
	note E_4, 16
	note D_4, 214
	rest 240
	jumpback Music07_Ch2_Loop

; music stream, song $07 channel 3 (bonus stages (header byte $f3 + $14))
Music07_Ch3:
	rest 8

Music07_Ch3_Loop:
	transpose 0
	load_wave 3
	instrument $c0, $40, $40
	note F#3, 10
	note F#3, 16
	instrument $90, $40, $40
	note D_2, 22
	instrument $c0, $40, $40
	note F#3, 10
	note F#3, 16
	instrument $81, $40, $40
	note D_2, 54
	instrument $bc, $50, $40
	callsub 2, MusicSub_7DB5
	note G_2
	note G_2
	note A_2
	note B_2
	callsub 3, MusicSub_7DD8
	note F#2
	note G_2
	note G_2
	variable_length
	note C_3, 10
	note C_3, 16
	note G_2, 16
	note G_2, 6
	fixed_length 16
	note G_2
	note A_2
	note B_2
	callsub 8, MusicSub_7DD8
	add_transpose -5
	callsub 8, MusicSub_7DD8
	add_transpose 5
	callsub 8, MusicSub_7DD8
	variable_length
	jumpback Music07_Ch3_Loop

; music subroutine
MusicSub_7DB5:
	fixed_length 16
	callsub 1, MusicSub_7DDA
	note A_2
	callsub 1, MusicSub_7DDB
	note D_2
	note D_2
	note E_2
	note F#2
	callsub 2, MusicSub_7DDA
	note A_2
	note D_2
	note A_2
	note B_2
	callsub 8, MusicSub_7DD8
	add_transpose 2
	callsub 5, MusicSub_7DD8
	add_transpose -2
	note D_2
	note E_2
	note F#2
	endsub

; music subroutine
MusicSub_7DD8:
	note C_3
	endsub

; music subroutine
MusicSub_7DDA:
	note G_2

; music subroutine
MusicSub_7DDB:
	note E_2
	note D_2
	note E_2
	endsub

; music stream, song $07 channel 4 (bonus stages (header byte $f3 + $14))
Music07_Ch4:
	callsub 1, MusicSub_5A52
	note NOISE_63, 4
	note NOISE_63, 4

Music07_Ch4_Loop:
	callsub 1, MusicSub_5A52
	note NOISE_63, 10
	note NOISE_63, 16
	envelope $71
	note NOISE_48, 14
	callsub 1, MusicSub_7DFF
	note NOISE_48, 32
	callsub 1, MusicSub_7E14
	callsub 15, MusicSub_7E0D
	jumpback Music07_Ch4_Loop

; music subroutine
MusicSub_7DFF:
	callsub 1, MusicSub_5A52
	note NOISE_63, 4
	note NOISE_63, 4
	note NOISE_63, 10
	note NOISE_63, 16
	envelope $71
	endsub

; music subroutine
MusicSub_7E0D:
	callsub 3, MusicSub_7E20
	envelope $71
	note NOISE_48, 10

; music subroutine
MusicSub_7E14:
	callsub 1, MusicSub_5A52
	note NOISE_63, 6
	note NOISE_63, 10
	envelope $23
	note NOISE_66, 6
	endsub

; music subroutine
MusicSub_7E20:
	envelope $71
	note NOISE_48, 10
	envelope $25
	note NOISE_66, 6
	callsub 1, MusicSub_5A52
	note NOISE_63, 10
	envelope $23
	note NOISE_66, 6
	endsub
IF !_JP

; unused end of bank: leftover non-zero bytes that differ in every build (zero-filled in the Japanese GBC version)
Bank01Garbage:
	leftover $01ce
ELIF _JP

; zero fill
Bank01Padding:
	ds 462, $00
ENDC
