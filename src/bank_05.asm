SECTION "Bank 05", ROMX[$4000], BANK[$05]

; bank number byte
Bank05Number:
	db BANK(@)
IF _JPPROTO

Jump_05_4001_jpproto:
	ld a, $31
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call CalcTimeAttackChecksum
	ld a, $32
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ret
ELIF _JP

Func_05_4001_JP:
	ld hl, wDE9E
	bit 0, [hl]
	jp nz, Jump_05_403c_jp
	ld a, [wStripRow]
	ld b, a
	ld a, $20
	sub a, b
	cp a, $13
	jr c, .l4016_jp
	ld a, $12
.l4016_jp:
	add a, a
	add a, a
	ld hl, wDD89
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, Data_05_402f_JP
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ret

Data_05_402f_JP:
	db $0a, $0c, $77, $19

Data_05_4033_JP:
	db $11, $20, $00, $01, $d8, $db, $21, $00, $00

Jump_05_403c_jp:
	ld a, [wStripColumn]
	ld b, a
	ld a, $20
	sub a, b
	cp a, $17
	jr c, .l4049_jp
	ld a, $16
.l4049_jp:
	ld b, a
	add a, a
	add a, b
	ld hl, wDC88
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, Data_05_4060_JP
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ret

Data_05_4060_JP:
	db $0a, $0c, $22

Data_05_4063_JP:
	db $1e, $e0, $01, $d8, $db, $21, $00, $00

Func_05_406b_JP:
	ld hl, wRowDrawCode
	ld bc, Data_05_4063_JP
	ld e, $08
.l4073_jp:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l4073_jp
	ld e, $17
.l407b_jp:
	ld bc, Data_05_4060_JP
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	dec e
	jr nz, .l407b_jp
	ld a, $c9
	ld [hl+], a
	ld hl, wColumnDrawCode
	ld bc, Data_05_4033_JP
	ld e, $09
.l4094_jp:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l4094_jp
	ld e, $13
.l409c_jp:
	ld bc, Data_05_402f_JP
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	dec e
	jr nz, .l409c_jp
	ld a, $c9
	ld [hl+], a
	ret

Jump_05_4001_jpproto:
	ld a, $31
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call CalcTimeAttackChecksum
	ld a, $32
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ret
ENDC

; after a K. Rool fight: K. Rool Duel runs cast and staff rolls and moves the player to the overworld; Last Stand runs its ending and unlocks Time Attack
HandleGameCompletion:
	ldh a, [hFFA6]
	cp a, $28
	jr z, RunDuelEnding
	call FarRunEndingScene
	xor a, a
	ld [wGameBeaten], a
IF _ENGLISH
	jp UnlockTimeAttack
ELIF _JAPANESE
	jp Jump_05_4001_jpproto
ENDC

; level $28: overworld scene, cast roll (a=1), staff roll (a=0), then world 6 node 4
RunDuelEnding:
	call FarRunWorldMap
	ld a, $28
	ldh [hFFA6], a
IF _ENGLISH
	ld a, $01
	call RunCreditsRoll
	ld a, $00
	call RunCreditsRoll
ELIF _JAPANESE
	call Func_05_41de_JPProto
	call Func_05_4053_JPProto
ENDC
	xor a, a
	ld [wGameBeaten], a
	ld a, $06
	ldh [hFFAE], a
	ld a, $04
	ldh [hFFAF], a
	ld a, $01
	ld [wMapAutoWalk], a
IF _JPPROTO
	ret

Func_05_4053_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call ClearTilemaps
	ld hl, $9100
	call LoadLetterTiles
	ld hl, $9340
	call LoadPunctuationTiles
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wCollisionColumn], a
	call SetSgbMenu
	ld b, $08
	call SetHudHeight
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l409e_jpproto:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l409e_jpproto
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l40a9_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l40a9_jpproto
	call InitTileTransfers
	call ClearSpriteTileQueue
	call LoadMusicData
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call EnableLCD
	ld hl, wParticles
	ld d, $04
	call ClearMemory8
	xor a, a
	ld [wTextTimer], a
	ld bc, Data_05_4370_JPProto
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld de, $9a60
	ld hl, wTextReady
	ld [hl], d
	inc hl
	ld [hl], e
.l40e8_jpproto:
	ld hl, wScreenFlashes
	ld a, [hl]
	and a, a
	jr z, .l40f2_jpproto
	dec [hl]
	jr .l416b_jpproto
.l40f2_jpproto:
	ld hl, wDE9E
	inc [hl]
	bit 0, [hl]
	jr nz, .l416b_jpproto
	ldh a, [rSCY]
	inc a
	ldh [rSCY], a
	call ClearOamBuffer
	call UpdateSound
	call Func_05_417d_JPProto
	call FarRunObjects
	call UpdateScreenWithObjects
	ld a, [wCollisionColumn]
	and a, a
	jr z, .l4138_jpproto
	xor a, a
	ld [wCollisionColumn], a
	ld hl, $9800
	ldh a, [rSCY]
	add a, $a0
	srl a
	srl a
	srl a
	and a, a
	jr z, .l4130_jpproto
	ld d, a
	ld bc, $0020
.l412c_jpproto:
	add hl, bc
	dec d
	jr nz, .l412c_jpproto
.l4130_jpproto:
	ld bc, wCollectibles
	ld d, $02
	call CopyTiles
.l4138_jpproto:
	ld hl, $9800
	ldh a, [rSCY]
	sub a, $10
	srl a
	srl a
	srl a
	and a, a
	jr z, .l4150_jpproto
	ld d, a
	ld bc, $0020
.l414c_jpproto:
	add hl, bc
	dec d
	jr nz, .l414c_jpproto
.l4150_jpproto:
	ld bc, wParticles
	ld d, $04
	call CopyTiles
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l40e8_jpproto
	call FadeToWhite
	call SilenceSound
	xor a, a
	jp DisableLCD
.l416b_jpproto:
	call ClearOamBuffer
	call UpdateSound
	call FarRunObjects
	call UpdateScreenWithObjects
	call UpdateFadeIn
	jp .l40e8_jpproto

Func_05_417d_JPProto:
	ld hl, wTextTimer
	ld a, [hl]
	and a, a
	jr z, .l4186_jpproto
	dec [hl]
	ret
.l4186_jpproto:
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr nz, .l4195_jpproto
	ld [wShopDone], a
	ret
.l4195_jpproto:
	cp a, $fe
	jr nz, .l41a9_jpproto
	ld a, $3c
	ld [wScreenFlashes], a
	call Func_05_41c3_JPProto
	xor a, a
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret
.l41a9_jpproto:
	ld d, h
	ld e, l
	ld c, a
	ld b, $00
	ld hl, wCollectibles
	push de
	ld d, $04
	call ClearMemory8
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

Func_05_41c3_JPProto:
	ld a, [hl+]
	inc a
	and a, a
	add a, a
	add a, a
	add a, a
	dec a
	ld [wTextTimer], a
	ld b, h
	ld c, l
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $01
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret

Func_05_41de_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call ClearTilemaps
	call Func_00_04d6_JPProto
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wCollisionColumn], a
	call SetSgbMenu
	ld b, $08
	call SetHudHeight
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l4220_jpproto:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l4220_jpproto
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l422b_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l422b_jpproto
	call InitTileTransfers
	call ClearSpriteTileQueue
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call SpawnObject
	call LoadMusicData
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call EnableLCD
	ld hl, wParticles
	ld d, $04
	call ClearMemory8
	xor a, a
	ld [wTextTimer], a
	ld bc, Data_05_46d6_JPProto
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld de, $9a60
	ld hl, wTextReady
	ld [hl], d
	inc hl
	ld [hl], e
.l4275_jpproto:
	ld hl, wScreenFlashes
	ld a, [hl]
	and a, a
	jr z, .l427f_jpproto
	dec [hl]
	jr .l42f8_jpproto
.l427f_jpproto:
	ld hl, wDE9E
	inc [hl]
	bit 0, [hl]
	jr nz, .l42f8_jpproto
	ldh a, [rSCY]
	inc a
	ldh [rSCY], a
	call ClearOamBuffer
	call UpdateSound
	call Func_05_430a_JPProto
	call FarRunObjects
	call UpdateScreenWithObjects
	ld a, [wCollisionColumn]
	and a, a
	jr z, .l42c5_jpproto
	xor a, a
	ld [wCollisionColumn], a
	ld hl, $9800
	ldh a, [rSCY]
	add a, $a0
	srl a
	srl a
	srl a
	and a, a
	jr z, .l42bd_jpproto
	ld d, a
	ld bc, $0020
.l42b9_jpproto:
	add hl, bc
	dec d
	jr nz, .l42b9_jpproto
.l42bd_jpproto:
	ld bc, wCollectibles
	ld d, $02
	call CopyTiles
.l42c5_jpproto:
	ld hl, $9800
	ldh a, [rSCY]
	sub a, $10
	srl a
	srl a
	srl a
	and a, a
	jr z, .l42dd_jpproto
	ld d, a
	ld bc, $0020
.l42d9_jpproto:
	add hl, bc
	dec d
	jr nz, .l42d9_jpproto
.l42dd_jpproto:
	ld bc, wParticles
	ld d, $04
	call CopyTiles
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l4275_jpproto
	call FadeToWhite
	call SilenceSound
	xor a, a
	jp DisableLCD
.l42f8_jpproto:
	call ClearOamBuffer
	call UpdateSound
	call FarRunObjects
	call UpdateScreenWithObjects
	call UpdateFadeIn
	jp .l4275_jpproto

Func_05_430a_JPProto:
	ld hl, wTextTimer
	ld a, [hl]
	and a, a
	jr z, .l4313_jpproto
	dec [hl]
	ret
.l4313_jpproto:
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr nz, .l4322_jpproto
	ld [wShopDone], a
	ret
.l4322_jpproto:
	cp a, $fe
	jr nz, .l4336_jpproto
	ld a, $3c
	ld [wScreenFlashes], a
	call Func_05_4355_JPProto
	xor a, a
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret
.l4336_jpproto:
	ld d, h
	ld e, l
	ld c, a
	ld b, $00
	ld hl, wCollectibles
	push de
	ld d, $04
	call ClearMemory8
	pop de
	ld hl, wCollectibles
	add hl, bc
.l4349_jpproto:
	ld a, [de]
	inc de
	cp a, $ff
	jr z, .l4353_jpproto
	inc a
	ld [hl+], a
	jr .l4349_jpproto
.l4353_jpproto:
	ld h, d
	ld l, e

Func_05_4355_JPProto:
	ld a, [hl+]
	inc a
	and a, a
	add a, a
	add a, a
	add a, a
	dec a
	ld [wTextTimer], a
	ld b, h
	ld c, l
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $01
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret

Data_05_4370_JPProto:
	db $02, $20, $ff, $00, $02, $47, $41, $4d, $45, $20, $44, $45, $56, $45, $4c, $4f
	db "PMENT", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $2d, $ff, $01, $02, $50, $52, $4f, $47, $52, $41, $4d, $4d, $45, $52, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02, $49
	db ".MANDERS", $ff
	db $03, $02, $47, $41, $4d, $45, $20, $44, $45, $53, $49, $47, $4e, $45, $52, $53
	db $ff, $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $ff, $01, $02, $47, $2e, $52, $49, $43, $48, $41, $52, $44, $53, $ff, $00
	db $02, $48, $2e, $57, $41, $52, $44, $ff
	db $03, $02, $47, $52, $41, $50, $48, $49, $43, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02, $4b, $2e, $57
	db "OOD", $ff
	db $03, $02, $4d, $55, $53, $49, $43, $20, $41, $4e, $44, $20, $53, $4f, $55, $4e
	db $44, $ff
	db $00, $02, $2d, $2d

Data_05_442c_JPProto:
	db $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02
	db "E.FISCHER", $ff
	db $03, $02, $47, $41, $4d, $45, $20, $53, $54, $4f, $52, $59, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02, $4c
	db ".LOVEDAY", $ff
	db $03, $02, $54, $45, $53, $54, $49, $4e, $47, $20

Data_05_4476_JPProto:
	db "RARE UK", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $ff, $01, $02, $4d, $2e, $50, $45, $4e, $4e, $59, $ff, $00, $02

Data_05_449c_JPProto:
	db "G.JONES", $ff
	db $00, $02, $4a, $2e, $57, $49, $4c, $4c, $49, $41, $4d, $53, $ff
	db $00, $02, $44, $2e, $57, $4f, $4e, $47, $ff
	db $00, $02, $47, $2e, $48, $4f, $4f, $44, $ff
	db $03, $02, $54, $45, $53, $54, $49, $4e, $47, $20, $4e, $4f, $41, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02
	db "M.KELBAUGH", $ff
	db $00, $02, $53, $2e, $4f, $53, $42, $4f, $52, $4e, $45, $ff
	db $00, $02, $54, $2e, $42, $45, $43, $48, $54, $45, $4c, $ff
	db $00, $02, $4b, $2e, $42, $55, $43, $48

Data_05_450c_JPProto:
	db "ANAN", $ff
	db $00, $02, $43, $2e, $4e, $45, $45, $44, $48, $41, $4d, $ff
	db $00, $02, $42, $2e, $53, $4d, $49, $54, $48, $ff
	db $00, $02, $44, $2e, $42, $52, $49, $44, $47, $48, $41, $4d, $ff
	db $00, $02, $52, $2e, $4a, $4f, $48, $4e, $53, $4f, $4e, $ff
	db $00, $02, $54, $2e, $48, $45, $52, $54, $5a, $4f, $47, $ff

Data_05_454c_JPProto:
	db $00, $02, $43, $2e, $44, $4f, $4c, $41, $4e, $ff
	db $00, $02, $4d, $2e, $46, $4f, $52, $52, $45, $53, $54, $ff
	db $00, $02, $53, $2e, $48, $4f, $53, $49, $45, $52, $ff
	db $00, $02, $41, $2e, $4d, $59, $45, $52, $53, $ff
	db $00, $02, $43, $2e, $50, $48, $49, $4c, $4c, $49, $50, $53, $ff
	db $00, $02, $45, $2e, $52, $49, $44, $47, $45, $57, $41, $59, $ff
	db $03, $02, $53, $50, $45, $43, $49, $41, $4c, $20, $54, $48, $41, $4e, $4b, $53
	db $ff, $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $ff, $01, $02, $50, $2e, $4d, $41, $43, $48, $41, $43, $45, $4b, $ff, $00
	db $02, $52, $2e, $48, $41, $52, $52, $49, $53, $4f, $4e, $ff
	db $00, $02, $43, $2e, $54, $49, $4c, $4c, $45, $59, $ff
	db $00, $02, $53, $2e, $46, $41, $52, $4d, $45, $52, $ff
	db $00, $02, $54, $2e, $53, $54, $41, $4d, $50, $45, $52, $ff
	db $00, $02, $43, $2e, $53, $54, $41, $4d, $50, $45, $52, $ff
	db $00, $02, $4a, $2e, $48, $4f, $43, $48, $42, $45, $52, $47, $ff
	db $00, $02, $4d, $2e, $41, $52, $41, $4b, $41, $57, $41, $ff
	db $00, $02, $48, $2e, $4c, $49, $4e, $43, $4f, $4c, $4e, $ff
	db $00, $02, $4b, $2e, $4c, $4f, $42, $42, $ff
	db $00, $02, $41, $2e, $57, $49, $4c, $4c, $49, $41, $4d, $53, $ff
	db $03, $02, $4a, $41, $50, $41, $4e, $45, $53, $45, $ff
	db $00, $02, $54, $52, $41, $4e, $53, $4c, $41, $54, $49, $4f, $4e, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02
	db "H.YAMAGAMI", $ff
	db $00, $02, $4b, $2e, $4e, $49, $53, $48, $49, $4d, $55, $52, $41, $ff
	db $00, $02, $45, $2e, $4b, $4f, $42, $41, $59, $41, $53, $48, $49, $ff
	db $00, $02, $53, $55, $50, $45, $52, $20, $4d, $41, $52, $49, $4f, $20, $43, $4c
	db "UB", $ff
	db $11, $04, $50, $52, $45, $53, $45, $4e, $54, $45, $44, $20, $42, $59, $ff
	db $00, $06, $4e, $49, $4e, $54, $45, $4e, $44, $4f, $ff
	db $11, $05, $50, $52, $4f, $44, $55, $43, $45, $44, $20, $42, $59, $ff
	db $00, $08, $52, $41, $52, $45, $ff
	db $11, $05, $54, $48, $45, $20, $45, $4e, $44, $20, $3f, $ff
	db $14, $ff

Data_05_46d6_JPProto:
	db $02, $47, $74, $4d, $53, $ff
	db $00, $02, $ff, $14, $02, $2a, $27, $01, $22, $11, $25, $ff, $00, $02, $ff, $14
	db $02, $4d, $d0, $76, $48, $ff
	db $0a, $fe, $0a, $02, $5b, $4a, $44, $5c, $ff
	db $0a, $fe, $0a, $02, $69, $65, $ff, $0a, $fe, $0a, $02, $d0, $73, $48, $54, $73
	db $48, $ff
	db $0a, $fe, $0a, $02, $48, $5b, $60, $6d, $ff
	db $0a, $fe, $0a, $02, $4d, $47, $73, $66, $ff
	db $0a, $fe, $0a, $02, $4a, $6b, $5c, $ff
	db $0a, $fe, $0a, $02, $4a, $4a, $ff
	db $0a, $fe, $0a, $02, $6b, $76, $52, $71, $76, $69, $76, $68, $ff
	db $0a, $fe, $0a, $02, $48, $5c, $76, $4c, $74, $ff
	db $0a, $fe, $0a, $02, $48, $50, $74

Data_05_474c_JPProto:
	db $46, $ff
	db $0a, $fe, $0a, $02, $69, $45, $60, $52, $71, $69, $4d, $ff
	db $0a, $fe, $0a, $02, $5b, $5a, $76, $50, $ff
	db $0a, $fe, $0a, $02, $69, $73, $83, $76, $ff, $0a, $fe, $0a, $02, $48, $5a, $4d
	db $6d, $ff, $0a, $fe, $0a, $02, $6b, $5b, $73, $4d, $5c, $65, $ff, $0a, $fe, $0a
	db $02, $d0, $73, $68, $ff, $0a, $fe, $0a, $02, $48, $5a, $60, $6d, $5c, $ff, $0a
	db $fe, $0a, $02, $5d, $60, $cb, $60, $ff, $0a, $fe, $0a, $02, $58, $60, $47, $76
	db $ff, $0a, $fe, $0a, $02, $4a, $6d, $4f, $76, $ff, $0a, $fe, $0a, $02, $69, $65
	db $76, $46, $ff
	db $0a, $fe, $0a, $02, $46, $76, $6a, $60, $ff
	db $0a, $fe, $14, $02, $6c, $4d, $0f, $10, $ff
	db $00, $02, $ff, $14, $02, $69, $76, $6c, $4d, $ff, $0a, $fe, $0a, $02, $6b, $5b
	db $76, $48, $ff
	db $0a, $fe, $0a, $02, $43, $5b, $73, $48, $ff
	db $0a, $fe, $0a, $02, $46, $bd, $4d, $ff
	db $0a, $fe, $0a, $02, $48, $5c, $76, $5c, $ff
	db $0a, $fe, $14, $02, $14, $05, $1d, $0f, $10, $ff, $00, $02, $ff, $14, $02, $5b
	db $60, $48, $5b, $76, $ff
	db $0a, $fe, $0a, $02, $48, $57, $0a, $2c, $ff
	db $0a, $fe, $0a, $02, $d1, $5b, $76, $ff, $0a, $fe, $0a, $02, $d1, $60, $ca, $76
	db $68, $ff, $0a, $fe, $0a, $02, $4d, $48, $44, $73, $4f, $76, $ff, $0a, $fe, $0a
	db $02, $4d, $4a, $76, $48, $4d, $ff
	db $0a, $fe, $0a, $ff
ELIF _JP
	ret

Func_05_4053_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call ClearTilemaps
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $5bfb
	call Func_00_3b9d_JP
	ld hl, $9100
	call LoadLetterTiles
	ld hl, $9340
	call LoadPunctuationTiles
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wCollisionColumn], a
	call SetSgbMenu
	ld b, $08
	call SetHudHeight
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l409e_jpproto:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l409e_jpproto
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l40a9_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l40a9_jpproto
	call InitTileTransfers
	call ClearSpriteTileQueue
	call LoadMusicData
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_37ea_JP
	ld hl, wParticles
	ld d, $04
	call ClearMemory8
	xor a, a
	ld [wTextTimer], a
	ld bc, Data_05_4370_JPProto
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld de, $9a60
	ld hl, wTextReady
	ld [hl], d
	inc hl
	ld [hl], e
.l40e8_jpproto:
	ld hl, wScreenFlashes
	ld a, [hl]
	and a, a
	jr z, .l40f2_jpproto
	dec [hl]
	jr .l416b_jpproto
.l40f2_jpproto:
	ld hl, wDE9E
	inc [hl]
	bit 0, [hl]
	jr nz, .l416b_jpproto
	ldh a, [rSCY]
	inc a
	ldh [rSCY], a
	call ClearOamBuffer
	call UpdateSound
	call Func_05_417d_JPProto
	call FarRunObjects
	call UpdateScreenWithObjects
	ld a, [wCollisionColumn]
	and a, a
	jr z, .l4138_jpproto
	xor a, a
	ld [wCollisionColumn], a
	ld hl, $9800
	ldh a, [rSCY]
	add a, $a0
	srl a
	srl a
	srl a
	and a, a
	jr z, .l4130_jpproto
	ld d, a
	ld bc, $0020
.l412c_jpproto:
	add hl, bc
	dec d
	jr nz, .l412c_jpproto
.l4130_jpproto:
	ld bc, wCollectibles
	ld d, $02
	call CopyTiles
.l4138_jpproto:
	ld hl, $9800
	ldh a, [rSCY]
	sub a, $10
	srl a
	srl a
	srl a
	and a, a
	jr z, .l4150_jpproto
	ld d, a
	ld bc, $0020
.l414c_jpproto:
	add hl, bc
	dec d
	jr nz, .l414c_jpproto
.l4150_jpproto:
	ld bc, wParticles
	ld d, $04
	call CopyTiles
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l40e8_jpproto
	call Func_00_3800_JP
	call SilenceSound
	jp UnusedLcdOff
.l416b_jpproto:
	call ClearOamBuffer
	call UpdateSound
	call FarRunObjects
	call UpdateScreenWithObjects
	call UpdateFadeIn
	jp .l40e8_jpproto

Func_05_417d_JPProto:
	ld hl, wTextTimer
	ld a, [hl]
	and a, a
	jr z, .l4186_jpproto
	dec [hl]
	ret
.l4186_jpproto:
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr nz, .l4195_jpproto
	ld [wShopDone], a
	ret
.l4195_jpproto:
	cp a, $fe
	jr nz, .l41a9_jpproto
	ld a, $3c
	ld [wScreenFlashes], a
	call Func_05_41c3_JPProto
	xor a, a
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret
.l41a9_jpproto:
	ld d, h
	ld e, l
	ld c, a
	ld b, $00
	ld hl, wCollectibles
	push de
	ld d, $04
	call ClearMemory8
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

Func_05_41c3_JPProto:
	ld a, [hl+]
	inc a
	and a, a
	add a, a
	add a, a
	add a, a
	dec a
	ld [wTextTimer], a
	ld b, h
	ld c, l
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $01
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret

Func_05_41de_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call ClearTilemaps
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $5bfb
	call Func_00_3b9d_JP
	call Func_00_04d6_JPProto
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wCollisionColumn], a
	call SetSgbMenu
	ld b, $08
	call SetHudHeight
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l4220_jpproto:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l4220_jpproto
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l422b_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l422b_jpproto
	call InitTileTransfers
	call ClearSpriteTileQueue
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call SpawnObject
	call LoadMusicData
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_37ea_JP
	ld hl, wParticles
	ld d, $04
	call ClearMemory8
	xor a, a
	ld [wTextTimer], a
	ld bc, Data_05_46d6_JPProto
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld de, $9a60
	ld hl, wTextReady
	ld [hl], d
	inc hl
	ld [hl], e
.l4275_jpproto:
	ld hl, wScreenFlashes
	ld a, [hl]
	and a, a
	jr z, .l427f_jpproto
	dec [hl]
	jr .l42f8_jpproto
.l427f_jpproto:
	ld hl, wDE9E
	inc [hl]
	bit 0, [hl]
	jr nz, .l42f8_jpproto
	ldh a, [rSCY]
	inc a
	ldh [rSCY], a
	call ClearOamBuffer
	call UpdateSound
	call Func_05_430a_JPProto
	call FarRunObjects
	call UpdateScreenWithObjects
	ld a, [wCollisionColumn]
	and a, a
	jr z, .l42c5_jpproto
	xor a, a
	ld [wCollisionColumn], a
	ld hl, $9800
	ldh a, [rSCY]
	add a, $a0
	srl a
	srl a
	srl a
	and a, a
	jr z, .l42bd_jpproto
	ld d, a
	ld bc, $0020
.l42b9_jpproto:
	add hl, bc
	dec d
	jr nz, .l42b9_jpproto
.l42bd_jpproto:
	ld bc, wCollectibles
	ld d, $02
	call CopyTiles
.l42c5_jpproto:
	ld hl, $9800
	ldh a, [rSCY]
	sub a, $10
	srl a
	srl a
	srl a
	and a, a
	jr z, .l42dd_jpproto
	ld d, a
	ld bc, $0020
.l42d9_jpproto:
	add hl, bc
	dec d
	jr nz, .l42d9_jpproto
.l42dd_jpproto:
	ld bc, wParticles
	ld d, $04
	call CopyTiles
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l4275_jpproto
	call Func_00_3800_JP
	call SilenceSound
	jp UnusedLcdOff
.l42f8_jpproto:
	call ClearOamBuffer
	call UpdateSound
	call FarRunObjects
	call UpdateScreenWithObjects
	call UpdateFadeIn
	jp .l4275_jpproto

Func_05_430a_JPProto:
	ld hl, wTextTimer
	ld a, [hl]
	and a, a
	jr z, .l4313_jpproto
	dec [hl]
	ret
.l4313_jpproto:
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr nz, .l4322_jpproto
	ld [wShopDone], a
	ret
.l4322_jpproto:
	cp a, $fe
	jr nz, .l4336_jpproto
	ld a, $3c
	ld [wScreenFlashes], a
	call Func_05_4355_JPProto
	xor a, a
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret
.l4336_jpproto:
	ld d, h
	ld e, l
	ld c, a
	ld b, $00
	ld hl, wCollectibles
	push de
	ld d, $04
	call ClearMemory8
	pop de
	ld hl, wCollectibles
	add hl, bc
.l4349_jpproto:
	ld a, [de]
	inc de
	cp a, $ff
	jr z, .l4353_jpproto
	inc a
	ld [hl+], a
	jr .l4349_jpproto
.l4353_jpproto:
	ld h, d
	ld l, e

Func_05_4355_JPProto:
	ld a, [hl+]
	inc a
	and a, a
	add a, a
	add a, a
	add a, a
	dec a
	ld [wTextTimer], a
	ld b, h
	ld c, l
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $01
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret

Data_05_4370_JPProto:
	db $02, $20, $ff, $00, $02, $47, $41, $4d, $45, $20, $44, $45, $56, $45, $4c, $4f
	db "PMENT", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $2d, $ff, $01, $02, $50, $52, $4f, $47, $52, $41, $4d, $4d, $45, $52, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02, $49
	db ".MANDERS", $ff
	db $03, $02, $47, $41, $4d, $45, $20, $44, $45, $53, $49

Data_05_449c_JP:
	db "GNERS", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $ff, $01, $02, $47, $2e, $52, $49, $43, $48, $41, $52, $44, $53, $ff, $00, $02
	db "H.WARD", $ff
	db $03, $02, $47, $52, $41, $50, $48, $49, $43, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02, $4b, $2e, $57
	db "OOD", $ff
	db $03, $02, $4d, $55, $53, $49, $43, $20, $41, $4e, $44, $20, $53, $4f, $55, $4e
	db $44, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $ff

Data_05_450c_JP:
	db $01, $02, $45, $2e, $46, $49, $53, $43, $48, $45, $52, $ff
	db $03, $02, $47, $41, $4d, $45, $20, $53, $54, $4f, $52, $59, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02, $4c
	db ".LOVEDAY", $ff
	db $03, $02, $54, $45, $53, $54, $49, $4e, $47, $20, $52, $41, $52, $45

Data_05_454c_JP:
	db " UK", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $ff, $01, $02, $4d, $2e, $50, $45, $4e, $4e, $59, $ff, $00, $02, $47, $2e
	db "JONES", $ff
	db $00, $02, $4a, $2e, $57, $49, $4c, $4c, $49, $41, $4d, $53, $ff
	db $00, $02, $44, $2e, $57, $4f, $4e, $47, $ff
	db $00, $02, $47, $2e, $48, $4f, $4f, $44, $ff
	db $03, $02, $54, $45, $53, $54, $49, $4e, $47, $20, $4e, $4f, $41, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02
	db "M.KELBAUGH", $ff
	db $00, $02, $53, $2e, $4f, $53, $42, $4f, $52, $4e, $45, $ff
	db $00, $02, $54, $2e, $42, $45, $43, $48, $54, $45, $4c, $ff
	db $00, $02, $4b, $2e, $42, $55, $43, $48, $41, $4e, $41, $4e, $ff
	db $00, $02, $43, $2e, $4e, $45, $45, $44, $48, $41, $4d, $ff
	db $00, $02, $42, $2e, $53, $4d, $49, $54, $48, $ff
	db $00, $02, $44, $2e, $42, $52, $49, $44, $47, $48, $41, $4d, $ff
	db $00, $02, $52, $2e, $4a, $4f, $48, $4e, $53, $4f, $4e, $ff
	db $00, $02, $54, $2e, $48, $45, $52, $54, $5a, $4f, $47, $ff

Data_05_454c_JPProto:
	db $00, $02, $43, $2e, $44, $4f, $4c, $41, $4e, $ff
	db $00, $02, $4d, $2e, $46, $4f, $52, $52, $45, $53, $54, $ff
	db $00, $02, $53, $2e, $48, $4f, $53, $49, $45, $52, $ff
	db $00, $02, $41, $2e, $4d, $59, $45, $52, $53, $ff
	db $00, $02, $43, $2e, $50, $48, $49, $4c, $4c, $49, $50, $53, $ff
	db $00, $02, $45, $2e, $52, $49, $44, $47, $45, $57, $41, $59, $ff
	db $03, $02, $53, $50, $45, $43, $49, $41, $4c, $20, $54, $48, $41, $4e, $4b, $53
	db $ff, $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d
	db $2d, $ff, $01, $02, $50, $2e, $4d, $41, $43, $48, $41, $43, $45, $4b, $ff, $00
	db $02, $52, $2e, $48, $41, $52, $52, $49, $53, $4f, $4e, $ff
	db $00, $02, $43, $2e, $54, $49, $4c, $4c, $45, $59, $ff
	db $00, $02, $53, $2e, $46, $41, $52, $4d, $45, $52, $ff
	db $00, $02, $54, $2e, $53, $54, $41, $4d, $50, $45, $52, $ff
	db $00, $02, $43, $2e, $53, $54, $41, $4d, $50, $45, $52, $ff
	db $00, $02, $4a, $2e, $48, $4f, $43, $48, $42, $45, $52, $47, $ff
	db $00, $02, $4d, $2e, $41, $52, $41, $4b, $41, $57, $41, $ff
	db $00, $02, $48, $2e, $4c, $49, $4e, $43, $4f, $4c, $4e, $ff
	db $00, $02, $4b, $2e, $4c, $4f, $42, $42, $ff
	db $00, $02, $41, $2e, $57, $49, $4c, $4c, $49, $41, $4d, $53, $ff
	db $03, $02, $4a, $41, $50, $41, $4e, $45, $53, $45, $ff
	db $00, $02, $54, $52, $41, $4e, $53, $4c, $41, $54, $49, $4f, $4e, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $01, $02
	db "H.YAMAGAMI", $ff
	db $00, $02, $4b, $2e, $4e, $49, $53, $48, $49, $4d, $55, $52, $41, $ff
	db $00, $02

Data_05_474c_JP:
	db "E.KOBAYASHI", $ff
	db $00, $02, $53, $55, $50, $45, $52, $20, $4d, $41, $52, $49, $4f, $20, $43, $4c
	db "UB", $ff
	db $11, $04, $50, $52, $45, $53, $45, $4e, $54, $45, $44, $20, $42, $59, $ff
	db $00, $06, $4e, $49, $4e, $54, $45, $4e, $44, $4f, $ff
	db $11, $05, $50, $52, $4f, $44, $55, $43, $45, $44, $20, $42, $59, $ff
	db $00, $08, $52, $41, $52, $45, $ff
	db $11, $05, $54, $48, $45, $20, $45, $4e, $44, $20, $3f, $ff
	db $14, $ff

Data_05_46d6_JPProto:
	db $02, $47, $74, $4d, $53, $ff
	db $00, $02, $ff, $14, $02, $2a, $27, $01, $22, $11, $25, $ff, $00, $02, $ff, $14
	db $02, $4d, $d0, $76, $48, $ff
	db $0a, $fe, $0a, $02, $5b, $4a, $44, $5c, $ff
	db $0a, $fe, $0a, $02, $69, $65, $ff, $0a, $fe, $0a, $02, $d0, $73, $48, $54, $73
	db $48, $ff
	db $0a, $fe, $0a, $02, $48, $5b, $60, $6d, $ff
	db $0a, $fe, $0a, $02, $4d, $47, $73, $66, $ff
	db $0a, $fe, $0a, $02, $4a, $6b, $5c

Data_05_47f8_JP:
	db $ff, $0a, $fe, $0a, $02, $4a, $4a, $ff, $0a, $fe, $0a, $02, $6b, $76, $52, $71
	db $76, $69, $76, $68, $ff, $0a, $fe, $0a, $02, $48, $5c, $76, $4c, $74, $ff, $0a
	db $fe, $0a, $02, $48, $50, $74, $46, $ff
	db $0a, $fe, $0a, $02, $69, $45, $60, $52, $71, $69, $4d, $ff
	db $0a, $fe, $0a, $02, $5b, $5a, $76, $50, $ff
	db $0a, $fe, $0a, $02, $69, $73, $83, $76, $ff, $0a, $fe, $0a, $02, $48, $5a, $4d
	db $6d, $ff, $0a, $fe, $0a, $02, $6b, $5b, $73, $4d, $5c, $65, $ff, $0a, $fe, $0a
	db $02, $d0, $73, $68, $ff, $0a, $fe, $0a, $02, $48, $5a, $60, $6d, $5c, $ff, $0a
	db $fe, $0a, $02, $5d, $60, $cb, $60, $ff, $0a, $fe, $0a, $02, $58, $60, $47, $76
	db $ff, $0a, $fe, $0a, $02, $4a, $6d, $4f, $76, $ff, $0a, $fe, $0a, $02, $69, $65
	db $76, $46, $ff
	db $0a, $fe, $0a, $02, $46, $76, $6a, $60, $ff
	db $0a, $fe, $14, $02, $6c, $4d, $0f, $10, $ff
	db $00, $02, $ff, $14, $02, $69, $76, $6c, $4d, $ff, $0a, $fe, $0a, $02, $6b, $5b
	db $76, $48, $ff
	db $0a, $fe, $0a, $02, $43, $5b, $73, $48, $ff
	db $0a, $fe, $0a, $02, $46, $bd, $4d, $ff
	db $0a, $fe, $0a, $02, $48, $5c, $76, $5c, $ff
	db $0a, $fe, $14, $02, $14, $05, $1d, $0f, $10, $ff, $00, $02, $ff, $14, $02, $5b
	db $60, $48, $5b, $76, $ff
	db $0a, $fe, $0a, $02, $48, $57, $0a, $2c, $ff
	db $0a, $fe, $0a, $02, $d1, $5b, $76, $ff, $0a, $fe, $0a, $02, $d1, $60, $ca, $76
	db $68, $ff, $0a, $fe, $0a, $02, $4d, $48, $44, $73, $4f, $76, $ff, $0a, $fe, $0a
	db $02, $4d, $4a, $76, $48, $4d, $ff
	db $0a, $fe, $0a, $ff
ENDC

Func_05_4033:
	ret

; hl -> X.be, Y.be; returns d/e = position relative to the camera minus $28/$20
WorldToScreenCoords:
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wScreenOffsetY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, l
	sub a, $28
	ld d, a
	ret
IF _US || _PROTO

; loads the title screen and its music, runs the input loop
TitleScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hDemoActive], a
	ldh [hTimeAttack], a
	ldh [hFFF9], a
	ldh [hShopNoSkip], a
	ld a, $ff
	ld [wDEA1], a
	ld de, $9000
	ld hl, TitleScreenTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld hl, wC000
	ld d, $14
	call ClearMemory8
	ld bc, TitleScreenTilemap
	ld hl, $9800
	ld a, $1b
	call DecompressTilemap
	call SetSgbTitle
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call EnableLCD
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call PlayMusic

; A, B or Start leaves; wTemp0 counts $1A ticks of 64 frames before a demo starts
TitleScreenLoop:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call TitleLogInput
	call UpdateSound
	call PlayQueuedSfx
	ld b, $90
	call WaitForScanline
	call hFF80
	ld b, $24
	call SetOBP0
	ld hl, wDE9E
	inc [hl]
	ld a, [hl]
	and a, $3f
	jr nz, .l40db
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr z, StartTitleDemo
.l40db:
	ld a, [wDEA2]
	and a, $0b
	jr z, TitleScreenLoop
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call FadeToWhite
	xor a, a
	jp DisableLCD

; title timeout: resets counters, picks demo hTitleInputCount & 3 and plays it
StartTitleDemo:
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call FadeToWhite
	xor a, a
	call DisableLCD
	ld a, $04
	ldh [hFFAA], a
	xor a, a
	ldh [hFFAB], a
	ldh [hFFB3], a
	ldh [hFFA9], a
	ldh [hFFAD], a
	ldh [hDemoButtons], a
	dec a
	ldh [hCheckpointLevel], a
	ldh [hDemoActive], a
	ld hl, hShopNoSkip
	ld a, [hl]
	and a, $03
	inc [hl]
	ld e, a
	ld hl, DemoLevels
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl]
	ldh [hFFA6], a
	ld a, e
	sla a
	ld hl, DemoRecordingPointers
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld hl, hDemoPointer
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld a, $01
	ldh [hDemoFrames], a
	xor a, a
	ldh [hFFAC], a
	xor a, a
	ld [wDE9E], a
	ld [wGfxPhase], a
	call FarPlayLevel
	jp TitleScreen

; level ids 0e 17 23 02
DemoLevels:
	db $0e, $17, $23, $02

; 4 big-endian pointers into bank $14: 73ba 74da 7707 77ab
DemoRecordingPointers:
	db $73, $ba, $74, $da, $77, $07, $77, $ab

; stores every d-pad/Select press in the $D100 ring; Right alone submits the code
TitleLogInput:
	ld a, [wDEA2]
	and a, a
	ret z
	swap a
	cp a, $01
	jr z, CheckAllCheatCodes
	res 0, a
	and a, a
	ret z
	ld b, a
	ld hl, wTitleInputRing
	ldh a, [hShopNoSkip]
	ld l, a
	inc a
	ldh [hShopNoSkip], a
	ld [hl], b
	ret

; tests the three title codes in turn
CheckAllCheatCodes:
	ld hl, wTitleInputRing
	ld bc, CheatCode_CardGame
	call CheckCheatCode
	ld bc, CheatCode_FiftyLives
	call CheckCheatCode
	ld bc, CheatCode_UnlockLevels

; bc -> count, presses, flag; on a match with the last presses ORs the flag into hCheatFlags and plays sound 4
CheckCheatCode:
	ld a, [bc]
	inc bc
	ld d, a
	ld e, a
	ldh a, [hShopNoSkip]
	sub a, d
	ld l, a
.l419e:
	ld a, [bc]
	inc bc
	cp a, [hl]
	jr nz, .l41a4
	dec e
.l41a4:
	inc l
	dec d
	jr nz, .l419e
	ld a, e
	and a, a
	ret nz
	ld a, [bc]
	ld b, a
	ldh a, [hFFF9]
	or a, b
	ldh [hFFF9], a
	ld a, $04
	ld [wSfxRequest1], a
	ret

; count, presses (1 Right, 2 Left, 4 Up, 8 Down), flag: Up Up Down Left, flag 1
CheatCode_CardGame:
	db $04, $04, $04, $08, $02, $01

; Down Down Up Left, flag 2
CheatCode_FiftyLives:
	db $04, $08, $08, $04, $02, $02

; Up Down Left Left Down Up, flag 4
CheatCode_UnlockLevels:
	db $06, $04, $08, $02, $02, $08, $04, $04

; 08 04 08 02 04 08 02 05: not read by any code
CheatCodeRemnant_Unused:
	db $08, $04, $08, $02, $04, $08, $02, $05
ELIF _REVA

; loads the title screen and its music, runs the input loop
TitleScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hDemoActive], a
	ldh [hTimeAttack], a
	ldh [hFFF9], a
	ldh [hShopNoSkip], a
	ld a, $ff
	ld [wDEA1], a
	ld de, $9000
	ld hl, TitleScreenTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld hl, wC000
	ld d, $14
	call ClearMemory8
	ld bc, TitleScreenTilemap
	ld hl, $9800
	ld a, $1b
	call DecompressTilemap
	call SetSgbTitle
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call EnableLCD
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call PlayMusic

; A, B or Start leaves; wTemp0 counts $1A ticks of 64 frames before a demo starts
TitleScreenLoop:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call TitleLogInput
	call UpdateSound
	call PlayQueuedSfx
	ld b, $90
	call WaitForScanline
	call hFF80
	ld b, $24
	call SetOBP0
	ld hl, wDE9E
	inc [hl]
	ld a, [hl]
	and a, $3f
	jr nz, .l40db
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr z, StartTitleDemo
.l40db:
	ld a, [wDEA2]
	and a, $0b
	jr z, TitleScreenLoop
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call FadeToWhite
	xor a, a
	jp DisableLCD

; title timeout: resets counters, picks demo hTitleInputCount & 3 and plays it
StartTitleDemo:
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call FadeToWhite
	xor a, a
	call DisableLCD
	ld a, $04
	ldh [hFFAA], a
	xor a, a
	ldh [hFFAB], a
	ldh [hFFB3], a
	ldh [hFFA9], a
	ldh [hFFAD], a
	ldh [hDemoButtons], a
	dec a
	ldh [hCheckpointLevel], a
	ldh [hDemoActive], a
	ld hl, hShopNoSkip
	ld a, [hl]
	and a, $03
	inc [hl]
	ld e, a
	ld hl, DemoLevels
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl]
	ldh [hFFA6], a
	ld a, e
	sla a
	ld hl, DemoRecordingPointers_2
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld hl, hDemoPointer
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld a, $01
	ldh [hDemoFrames], a
	xor a, a
	ldh [hFFAC], a
	xor a, a
	ld [wDE9E], a
	ld [wGfxPhase], a
	call FarPlayLevel
	jp TitleScreen

; level ids 0e 17 23 02
DemoLevels:
	db $0e, $17, $23, $02

DemoRecordingPointers_2:
	db $73, $59, $74, $79, $76, $a6, $77, $4a

; stores every d-pad/Select press in the $D100 ring; Right alone submits the code
TitleLogInput:
	ld a, [wDEA2]
	and a, a
	ret z
	swap a
	cp a, $01
	jr z, CheckAllCheatCodes
	res 0, a
	and a, a
	ret z
	ld b, a
	ld hl, wTitleInputRing
	ldh a, [hShopNoSkip]
	ld l, a
	inc a
	ldh [hShopNoSkip], a
	ld [hl], b
	ret

; tests the three title codes in turn
CheckAllCheatCodes:
	ld hl, wTitleInputRing
	ld bc, CheatCode_CardGame
	call CheckCheatCode
	ld bc, CheatCode_FiftyLives
	call CheckCheatCode
	ld bc, CheatCode_UnlockLevels

; bc -> count, presses, flag; on a match with the last presses ORs the flag into hCheatFlags and plays sound 4
CheckCheatCode:
	ld a, [bc]
	inc bc
	ld d, a
	ld e, a
	ldh a, [hShopNoSkip]
	sub a, d
	ld l, a
.l419e:
	ld a, [bc]
	inc bc
	cp a, [hl]
	jr nz, .l41a4
	dec e
.l41a4:
	inc l
	dec d
	jr nz, .l419e
	ld a, e
	and a, a
	ret nz
	ld a, [bc]
	ld b, a
	ldh a, [hFFF9]
	or a, b
	ldh [hFFF9], a
	ld a, $04
	ld [wSfxRequest1], a
	ret

; count, presses (1 Right, 2 Left, 4 Up, 8 Down), flag: Up Up Down Left, flag 1
CheatCode_CardGame:
	db $04, $04, $04, $08, $02, $01

; Down Down Up Left, flag 2
CheatCode_FiftyLives:
	db $04, $08, $08, $04, $02, $02

; Up Down Left Left Down Up, flag 4
CheatCode_UnlockLevels:
	db $06, $04, $08, $02, $02, $08, $04, $04

; 08 04 08 02 04 08 02 05: not read by any code
CheatCodeRemnant_Unused:
	db $08, $04, $08, $02, $04, $08, $02, $05
ELIF _JPPROTO

; loads the title screen and its music, runs the input loop
TitleScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hDemoActive], a
	ldh [hTimeAttack], a
	ldh [hFFF9], a
	ldh [hShopNoSkip], a
	ld a, $ff
	ld [wDEA1], a
	ld de, $9000
	ld hl, TitleScreenTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld hl, wC000
	ld d, $14
	call ClearMemory8
	ld bc, TitleScreenTilemap
	ld hl, $9800
	ld a, $1b
	call DecompressTilemap
	call SetSgbTitle
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call EnableLCD
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call PlayMusic

; A, B or Start leaves; wTemp0 counts $1A ticks of 64 frames before a demo starts
TitleScreenLoop:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call TitleLogInput
	call UpdateSound
	call PlayQueuedSfx
	ld b, $90
	call WaitForScanline
	call hFF80
	ld b, $24
	call SetOBP0
	ld hl, wDE9E
	inc [hl]
	ld a, [hl]
	and a, $3f
	jr nz, .l40db
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr z, StartTitleDemo
.l40db:
	ld a, [wDEA2]
	and a, $0b
	jr z, TitleScreenLoop
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call FadeToWhite
	xor a, a
	jp DisableLCD

; title timeout: resets counters, picks demo hTitleInputCount & 3 and plays it
StartTitleDemo:
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call FadeToWhite
	xor a, a
	call DisableLCD
	ld a, $04
	ldh [hFFAA], a
	xor a, a
	ldh [hFFAB], a
	ldh [hFFB3], a
	ldh [hFFA9], a
	ldh [hFFAD], a
	ldh [hDemoButtons], a
	dec a
	ldh [hCheckpointLevel], a
	ldh [hDemoActive], a
	ld hl, hShopNoSkip
	ld a, [hl]
	and a, $03
	inc [hl]
	ld e, a
	ld hl, DemoLevels
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl]
	ldh [hFFA6], a
	ld a, e
	sla a
	ld hl, Data_05_496c_JPProto
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld hl, hDemoPointer
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld a, $01
	ldh [hDemoFrames], a
	xor a, a
	ldh [hFFAC], a
	xor a, a
	ld [wDE9E], a
	ld [wGfxPhase], a
	call FarPlayLevel
	jp TitleScreen

; level ids 0e 17 23 02
DemoLevels:
	db $0e, $17, $23, $02

Data_05_496c_JPProto:
	db $73, $5d, $74, $7d, $76, $aa, $77, $4e

; stores every d-pad/Select press in the $D100 ring; Right alone submits the code
TitleLogInput:
	ld a, [wDEA2]
	and a, a
	ret z
	swap a
	cp a, $01
	jr z, CheckAllCheatCodes
	res 0, a
	and a, a
	ret z
	ld b, a
	ld hl, wTitleInputRing
	ldh a, [hShopNoSkip]
	ld l, a
	inc a
	ldh [hShopNoSkip], a
	ld [hl], b
	ret

; tests the three title codes in turn
CheckAllCheatCodes:
	ld hl, wTitleInputRing
	ld bc, CheatCode_CardGame
	call CheckCheatCode
	ld bc, CheatCode_FiftyLives
	call CheckCheatCode
	ld bc, Data_05_49cf_JPProto

; bc -> count, presses, flag; on a match with the last presses ORs the flag into hCheatFlags and plays sound 4
CheckCheatCode:
	ld a, [bc]
	inc bc
	ld d, a
	ld e, a
	ldh a, [hShopNoSkip]
	sub a, d
	ld l, a
.l419e:
	ld a, [bc]
	inc bc
	cp a, [hl]
	jr nz, .l41a4
	dec e
.l41a4:
	inc l
	dec d
	jr nz, .l419e
	ld a, e
	and a, a
	ret nz
	ld a, [bc]
	ld b, a
	ldh a, [hFFF9]
	or a, b
	ldh [hFFF9], a
	ld a, $04
	ld [wSfxRequest1], a
	ret

; count, presses (1 Right, 2 Left, 4 Up, 8 Down), flag: Up Up Down Left, flag 1
CheatCode_CardGame:
	db $04, $04, $04, $08, $02, $01

; Down Down Up Left, flag 2
CheatCode_FiftyLives:
	db $04, $08, $08, $04, $02, $02

Data_05_49cf_JPProto:
	db $06, $04, $08, $02, $02, $08, $04, $04, $08, $04, $08, $02, $04, $08, $02, $05
ENDC

; updates hLevelFlags on a finished level (bit 6 all bonuses, bit 7 finishing Kong) and writes them to SRAM $A31C+level; for bosses also flags the world
SaveLevelCompletion:
	ldh a, [hFFE9]
	ld c, a
	ldh a, [hBonusCount]
	and a, a
	jr nz, .l41de
	set 6, c
.l41de:
	bit 0, c
	jr nz, .l41eb
	res 7, c
	ldh a, [hFFAC]
	and a, a
	jr z, .l41eb
	set 7, c
.l41eb:
	ld a, c
	ldh [hFFE9], a
	and a, $42
	cp a, $42
	jr nz, .l41f9
	ld a, $01
	ld [wMapAutoWalk], a
.l41f9:
	ld bc, sLevelFlags
	ldh a, [hFFA6]
	add a, c
	ld c, a
	ld a, $0a
	ld [$0000], a
	ld a, [bc]
	ld [wTemp], a
	ldh a, [hFFE9]
	set 0, a
	ld [bc], a
	xor a, a
	ld [$0000], a
	ld a, [wTemp]
	and a, $42
	cp a, $42
	jr nz, .l421f
	xor a, a
	ld [wMapAutoWalk], a
.l421f:
	ldh a, [hFFDF]
	and a, a
	ret z
	xor a, a
	ld [wGameBeaten], a
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l4231
	cp a, $29
	jr nz, SaveBossDefeated
.l4231:
	ld a, $01
	ld [wGameBeaten], a

; sets bit 0 of SRAM $A30D+world and returns the player to the overworld
SaveBossDefeated:
	ld bc, sMapFlags
	ldh a, [hFFAE]
	add a, c
	ld c, a
	ld a, $0a
	ld [$0000], a
	ld a, [bc]
	or a, $01
	ld [bc], a
	xor a, a
	ld [$0000], a
	ldh a, [hFFAE]
	ldh [hFFAF], a
	ld a, $06
	ldh [hFFAE], a
	ld a, $01
	ld [wMapAutoWalk], a
IF _ENGLISH
	ret

; DE9E every frame; DF2B and DF31 only when the tile-update phase is 0
TickFrameCounters:
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l4265
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l4265:
	ld hl, wDE9E
	inc [hl]
	ret

; clears the pad while an exit timer or hurt sequence runs; also runs wInputFreeze
HandleControlLock:
	ld a, [wLevelEndTimer]
	and a, a
	jr nz, .l4277
ELIF _JPPROTO
	ret

; DE9E every frame; DF2B and DF31 only when the tile-update phase is 0
TickFrameCounters:
	ld a, [wLevelEndTimer]
	and a, a
	jr nz, .l4277
ELIF _JP
	ret

; clears the pad while an exit timer or hurt sequence runs; also runs wInputFreeze
HandleControlLock:
	ld a, [wLevelEndTimer]
	and a, a
	jr nz, .l4277
ENDC
	ld a, [wPlayerLeaving]
	cp a, $02
	jr nz, .l427e
.l4277:
	xor a, a
	ld [wDEA1], a
	ld [wDEA2], a
.l427e:
	ld hl, wInputFreeze
	ld a, [hl]
	and a, a
IF _ENGLISH
	jp z, .l429a
ELIF _JAPANESE
	jp z, .l4a93_jpproto
ENDC
	push af
	xor a, a
	ld [wDEA1], a
	ld [wDEA2], a
	pop af
	dec a
	ld [hl], a
	and a, a
IF _ENGLISH
	jp nz, .l429a
ELIF _JAPANESE
	jp nz, .l4a93_jpproto
ENDC
	ld hl, wPlayerPhysics
	set 0, [hl]
IF _JAPANESE
.l4a93_jpproto:
	ret

Func_05_4a94_JPProto:
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l4aa1_jpproto
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l4aa1_jpproto:
	ld hl, wDE9E
	inc [hl]
ENDC
.l429a:
	ret

; does object l (thrown/launched) overlap object de? e advances to the next slot
CheckProjectileHit:
	ld a, e
	cp a, l
	jp z, Jump_05_43d6
	ld a, [de]
	inc a
	jp z, Jump_05_43d6
	push bc
	push de
	push bc
	push de
	ld b, $0d
	ld a, e
	add a, $1e
	ld e, a
	ld a, [de]
	cp a, $32
	jp nz, .l42b7
	ld b, $23
.l42b7:
	ld a, b
	ld [wTemp2], a
	pop de
	pop bc
	ld a, e
	swap a
	and a, $0f
	ld de, hObjectDistances
	add a, e
	ld e, a
	jp Jump_05_43db

; marks victim and projectile when object l hits object de, by object kind
ApplyProjectileHit:
	pop de
	push de
	ld a, e
	add a, $17
	ld e, a
	ld a, [de]
	dec e
	bit 4, a
	jp nz, Jump_05_43d4
	push de
	ld a, e
	and a, $e0
	add a, $1e
	ld e, a
	ld a, [de]
	pop de
	cp a, $32
	jr nz, .l4348
	push hl
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $1b
	jr nz, .l4344
	ld a, l
	add a, $01
	ld l, a
	ld a, [hl]
	cp a, $01
	jr z, .l4344
	ld a, e
	and a, $e0
	add a, $0e
	ld e, a
	ld a, [de]
	and a, $0f
	cp a, $08
	jr nc, .l432e
	ld a, l
	add a, $ee
	ld l, a
	ld b, [hl]
	ld a, e
	add a, $ff
	ld e, a
	ld a, [de]
	cp a, b
	jr z, .l432e
.l4313:
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	jp nz, .l4325
	ld a, $06
	ld [wSfxRequest2], a
	set 0, [hl]
.l4325:
	ld a, l
	add a, $08
	ld l, a
	ld a, $05
	ld [hl], a
	jr .l4344
.l432e:
	ld a, l
	and a, $e0
	add a, $14
	ld l, a
	ld a, [hl]
	and a, a
	jp z, .l4313
	ld a, e
	and a, $e0
	add a, $17
	ld l, a
	ld h, d
	set 0, [hl]
	set 3, [hl]
.l4344:
	pop hl
	jp Jump_05_43d4
.l4348:
	ldh a, [hFFA6]
	and a, $7f
	cp a, $24
	jr nz, .l4370
	push de
	ld a, e
	and a, $e0
	add a, $1e
	ld e, a
	ld a, [de]
	pop de
	cp a, $3b
	jr nz, .l4370
	push de
	and a, $e0
	add a, $16
	ld e, a
	ld a, [de]
	pop de
	swap a
	and a, $0f
	jr z, .l4370
	ld a, $01
	ld [wMenuState8E], a
.l4370:
	ld a, [de]
	swap a
	and a, $0f
	cp a, $0c
	jr nz, .l4388
	ld a, e
	add a, $09
	ld e, a
	ld a, [de]
	bit 1, a
	jr z, Jump_05_43d4
	ld a, e
	add a, $f7
	ld e, a
	jr .l43c0
.l4388:
	and a, a
	jr nz, .l43a1
	ld a, e
	add a, $08
	ld e, a
	ld a, [de]
	cp a, $39
	jr nz, Jump_05_43d4
	ld a, e
	add a, $f8
	ld e, a
	inc e
	ld a, [de]
	set 0, a
	set 3, a
	ld [de], a
	jr Jump_05_43d4
.l43a1:
	cp a, $09
	jr nz, .l43b4
	ld a, e
	add a, $08
	ld e, a
	ld a, [de]
	cp a, $29
	jr nz, Jump_05_43d4
	ld a, e
	add a, $f8
	ld e, a
	jr .l43c0
.l43b4:
	cp a, $0e
	jr z, .l43c0
	sub a, $02
	jr c, Jump_05_43d4
	cp a, $06
	jr nc, Jump_05_43d4
.l43c0:
	inc e
	ld a, [de]
	set 0, a
	set 3, a
	ld [de], a
	push hl
	ld a, l
	add a, $17
	ld l, a
	set 0, [hl]
	ld a, $1a
	ld [wSfxRequest2], a
	pop hl

Jump_05_43d4:
	pop de
	pop bc

Jump_05_43d6:
	ld a, e
	add a, $20
	ld e, a
	ret

Jump_05_43db:
	ld a, [wTemp]
	bit 0, a
	jr nz, .l43fa
	ld a, [de]
	sub a, b
	add a, $09
	cp a, $12
	jr nc, Jump_05_43d4
	inc de
	ld a, [de]
	sub a, c
	push hl
	ld hl, wTemp2
	add a, [hl]
	pop hl
	cp a, $19
	jr nc, Jump_05_43d4
	jp ApplyProjectileHit
.l43fa:
	ld a, [wDF00]
	cp a, $01
	jr z, .l4422
	ld a, [wPlayerFacing]
	bit 0, a
	jr z, .l440e
	ld a, [de]
	sub a, b
	dec a
	cpl
	jr .l4410
.l440e:
	ld a, [de]
	sub a, b
.l4410:
	add a, $05
	cp a, $12
	jr nc, Jump_05_43d4
	inc de
	ld a, [de]
	sub a, c
	add a, $0f
	cp a, $1b
	jr nc, Jump_05_43d4
	jp ApplyProjectileHit
.l4422:
	ld a, [wPlayerFacing]
	bit 0, a
	jr z, .l442f
	ld a, [de]
	sub a, b
	dec a
	cpl
	jr .l4431
.l442f:
	ld a, [de]
	sub a, b
.l4431:
	add a, $0a
	cp a, $1b
	jr nc, Jump_05_43d4
	inc de
	ld a, [de]
	sub a, c
	add a, $11
	cp a, $1c
	jp nc, Jump_05_43d4
	jp ApplyProjectileHit

; clears per-stage player and stage variables before play, then sets WX/WY
ResetPlayerVars:
	ld hl, wDF00
	ld a, [hl]
	cp a, $07
	jr nz, .l445a
	ld l, $05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $31
	call SpawnObject
.l445a:
	xor a, a
	ld [wPlatformTimer], a
	ld [wPlatformSlot], a
	ld [wClimbingOntoRope], a
	ld [wPlayerLeaving], a
	ld [wStageCleared], a
	ld [wFlatFloorMode], a
	ld [wGameBeaten], a
	ld [wType5ObjectCount], a
	ld [wLevelEndTimer], a
	ld [wDrawnBonusTimer], a
	ldh [hFFF0], a
	ldh [hFFFA], a
	ldh [hBonusEndTimer], a
	ld [wExitLevel], a
	ldh [hOnRopeOrPlatform], a
	dec a
	ld [wExitCode], a
	call UpdateWaterlinePalette
	ld a, $ff
	ld [wDrawnBananas], a
	ld a, $07
	ldh [rWX], a
	ldh a, [hHudLine]
	dec a
	ldh [rWY], a
	ret

; if DF1C (delay) is set and the player is grounded, switches to state DF1D once DF1B reaches the delay
RunQueuedPlayerState:
	ld hl, wLandTriggerDistance
	ld a, [hl+]
	and a, a
	ret z
	ld d, a
	ld c, [hl]
	ld l, $14
	bit 2, [hl]
	ret nz
	ld l, $11
	bit 7, [hl]
	ret nz
	ld l, $1b
	ld a, [hl]
	cp a, d
	ret nc
	ld l, $1c
	xor a, a
	ld [hl], a
	ld l, $13
	ld [hl], c
	ret

; slides the collectable counter in and out and draws its two BCD digits
UpdateItemCounterPopup:
	ldh a, [hTimeAttack]
	and a, a
	ret nz
	ld hl, wCoinCounterTimer
	ld a, [hl]
	and a, a
	jr z, .l44c8
	dec a
	ld [hl], a
	jr .l44d1
.l44c8:
	ld hl, wCoinCounterDelay
	ld a, [hl]
	and a, a
	jr z, .l44d1
	dec a
	ld [hl], a
.l44d1:
	ld a, [wGfxPhase]
	and a, a
	jr z, .l453f
	ld hl, wDrawnCoinCounter
	ld a, [hl]
	ld d, a
	ld a, [wCoinCounterValue]
	cp a, d
	jr z, .l453f
	ld [hl], a
	ld a, [wCoinCounterTiles]
	and a, a
	jr z, .l453f
	swap a
	ld b, a
	and a, $f0
	ld c, a
	ld a, b
	and a, $0f
	or a, $80
	ld b, a
	push bc
	ld a, [wCoinCounterValue]
	and a, $f0
	ld e, a
	ld d, $00
	sla e
	rl d
IF _ENGLISH
	ld hl, $474c
ELIF _JPPROTO
	ld hl, Data_05_474c_JPProto
ELIF _JP
	ld hl, Data_05_474c_JP
ENDC
	add hl, de
	ld d, $1f
	ld e, $02
	call QueueTileTransfer
	and a, a
	pop hl
	jr nz, .l453a
	ld bc, $0020
	add hl, bc
	ld b, h
	ld c, l
	ld a, [wCoinCounterValue]
	swap a
	and a, $f0
	ld e, a
	ld d, $00
	sla e
	rl d
IF _ENGLISH
	ld hl, $474c
ELIF _JPPROTO
	ld hl, Data_05_474c_JPProto
ELIF _JP
	ld hl, Data_05_474c_JP
ENDC
	add hl, de
	ld d, $1f
	ld e, $02
	call QueueTileTransfer
	and a, a
	jr nz, .l453a
	ld a, $01
	ld [wPopupReady], a
	jr .l453f
.l453a:
	ld hl, wCoinCounterTimer
	inc [hl]
	ret
.l453f:
	ld a, [wPopupReady]
	and a, a
	ret z
	ld a, [wCoinCounterDelay]
	and a, a
	jr z, .l455f
	sub a, $0a
	ld e, a
	ld a, [wCoinCounterTiles]
	and a, a
	ret z
	ld h, a
IF _JP
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
	ld d, $58
	ld l, $00
	ld bc, ItemCounterDigitOffsets
	ld a, $02
	jp DrawMetasprite
.l455f:
	ld a, [wCoinCounterTiles]
	and a, a
	ret z
	call FreeSpriteTiles
	xor a, a
	ld [wCoinCounterTiles], a
	ld [wPopupReady], a
	ret

; (X, Y) offsets of two sprite tiles
ItemCounterDigitOffsets:
	db $00, $fc, $00, $08
IF !_PROTO

; clears minutes, seconds and frames and marks the HUD digits dirty
ResetStageTimer:
	ld hl, hFFB1
	xor a, a
	ld [hl+], a
	ld [hl], a
	ld [wClockFrames], a
	ld hl, wTimerDigitsShown
	ld a, $ff
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ret
ENDC

; Time Attack: redraws the timer digits; otherwise the lives row
UpdateHUD:
	ldh a, [hTimeAttack]
	and a, a
	jp z, UpdateLivesIcons
	ld a, [wDE9E]
	cp a, $04
	jr z, .l4597
	ld a, $ff
	ld [wC5FA], a
.l4597:
	ld a, [wLevelEndTimer]
	and a, a
	jr z, .l45a5
	ld a, $ff
	ld hl, wTimerDigitsShown
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
.l45a5:
	ld hl, $8e20
	ld a, [wTimerDigitsShown]
	ld c, a
	ldh a, [hFFB1]
	call DrawTimerDigit
	ld a, [wC5FA]
	swap a
	and a, $0f
	ld c, a
	ldh a, [hFFB2]
	swap a
	call DrawTimerDigit
	ld a, [wC5FA]
	and a, $0f
	ld c, a
	ldh a, [hFFB2]
	call DrawTimerDigit
	ld a, [wC5FB]
	swap a
	and a, $0f
	ld c, a
	ld a, [wClockFrames]
	ld e, a
	ld d, $00
	push hl
	ld hl, FramesToHundredths
	add hl, de
	ld a, [hl]
	pop hl
	ld [wC5FB], a
	push af
	swap a
	call DrawTimerDigit
	ld c, $ff
	pop af
	call DrawTimerDigit
	ld hl, hFFB1
	ld bc, wTimerDigitsShown
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ret

; a = digit, c = digit already shown; copies the digit tile to hl if it changed, hl += $10
DrawTimerDigit:
	and a, $0f
	cp a, c
	jp z, .l4611
	swap a
	push hl
	ld bc, $4d94
	add a, c
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	call CopyTileFromBank1F
	pop hl
.l4611:
	ld a, l
	add a, $10
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ret

; adds one life icon (tiles $E6/$E7) per frame while fewer are shown than hLives, up to $13
UpdateLivesIcons:
	ld hl, wDrawnLives
	ld d, [hl]
	ldh a, [hFFAA]
	cp a, d
	ret z
	inc d
	ldh a, [rLY]
	cp a, $a0
	ret nc
	ld [hl], d
	dec d
	ld a, d
	cp a, $13
	ret nc
	ld h, $9c
	dec a
	ld l, a
	ld a, $e6
	ld [hl], a
	ld a, l
	add a, $20
	ld l, a
	ld a, $e7
	ld [hl], a
	ld a, $0e
	ld [wSfxRequest2], a
	ret

; BCD hundredths of a second for frame counts 0-59
FramesToHundredths:
	db $00, $01, $03, $05, $07, $08, $10, $12, $13, $15, $17, $18, $20, $22, $23, $25
	db $27, $28, $30, $32, $33, $35, $37, $38, $40, $42, $43, $45, $47, $48, $50, $52
	db $53, $55, $57, $58, $60, $62, $63, $65, $67, $68, $70, $72, $73, $75, $77, $78
	db $80, $82, $83, $85, $87, $88, $90, $92, $93, $95, $97, $99

; after a Kong change draws the partner icon, or a blank icon when there is no partner
UpdatePartnerIcon:
	ldh a, [hTimeAttack]
	and a, a
	ret nz
	ld a, [wGfxPhase]
	dec a
	ret nz
	ld hl, wPartnerIconDirty
	ld a, [hl]
	and a, a
	ret z
	xor a, a
	ld [hl], a
	ld hl, hFFAD
	bit 0, [hl]
	jr z, DrawEmptyPartnerIcon
	ld hl, wDF00
	ld a, [hl]
	cp a, $07
	jr nz, .l46a0
	ldh a, [hFFAC]
.l46a0:
	swap a
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
	sla c
	rl b
IF _US || _REVA
	ld hl, Jump_05_49b4
ELIF _PROTO || _JPPROTO || _JP
	ld hl, $49b4
ENDC
	add hl, bc
	ld d, $1f
	ld bc, $8e20
	ld e, $04
	jp QueueTileTransfer
IF _US || _REVA

; partner icon used when hHits bit 0 is clear
DrawEmptyPartnerIcon:
	ld hl, Data_05_4b74
ELIF _PROTO || _JPPROTO || _JP

; partner icon used when hHits bit 0 is clear
DrawEmptyPartnerIcon:
	ld hl, $4b74
ENDC
	ld d, $1f
	ld bc, $8e20
	ld e, $04
	jp QueueTileTransfer

; counts wPlatformTimer down and clears DF1A bit 1 at zero
TickPlatformTimer:
	ld hl, wPlatformTimer
	ld a, [hl]
	and a, a
	ret z
	dec a
	ld [hl], a
	ret nz
	ld hl, wPlayerFlags
	res 1, [hl]
	ret

; dispatches on hTileAnimType; 0 returns before the jump
AnimateLevelTiles:
	ldh a, [hTileAnimType]
	and a, a
	ret z
	ld hl, Data_05_46e9
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl

Data_05_46e9:
	dwbe AnimateSurfaceTiles_Unused
	dwbe AnimateWaterfallTiles
	dwbe AnimateRopeTiles

; scrolls the moving-rope tile at $9320; direction and presence follow wRopeSpeed
AnimateRopeTiles:
	ld a, [wGfxPhase]
	cp a, $01
	ret nz
	ld a, [wDF2B]
	bit 0, a
	ret z
	ld a, [wLevelWind]
	and a, a
	ret z
	ld b, a
	ld a, [wDE9E]
	bit 7, b
	jp nz, .l470b
	cpl
	inc a
.l470b:
	sla a
	sla a
	sla a
	and a, $30
	ld c, a
	ld b, $00
IF _ENGLISH
	ld hl, $450c
ELIF _JPPROTO
	ld hl, Data_05_450c_JPProto
ELIF _JP
	ld hl, Data_05_450c_JP
ENDC
	add hl, bc
	ld d, $1f
	ld bc, $9320
	ld e, $01
	jp QueueTileTransfer

; four waterfall tiles at $95E0, 8 phases
AnimateWaterfallTiles:
	ld a, [wGfxPhase]
	cp a, $01
	ret nz
	ld a, [wDF2B]
	bit 0, a
	ret z
	ld c, $00
	ld a, [wDE9E]
	cpl
	inc a
	sla a
	push af
	and a, $30
	ld c, a
	ld b, $00
	pop af
IF !_JPPROTO
	ld hl, $442c
ELIF _JPPROTO
	ld hl, Data_05_442c_JPProto
ENDC
	bit 3, a
	jr nz, .l474a
IF _ENGLISH
	ld hl, $449c
ELIF _JPPROTO
	ld hl, Data_05_449c_JPProto
ELIF _JP
	ld hl, Data_05_449c_JP
ENDC
.l474a:
	add hl, bc
	ld d, $1f
	ld bc, $95e0
	ld e, $04
	jp QueueTileTransfer

; table entry 0: two-frame surface animation at $8D70, unreachable because type 0 returns early
AnimateSurfaceTiles_Unused:
	ld a, [wGfxPhase]
	cp a, $01
	ret nz
	ld a, [wDF2B]
	bit 0, a
	ret z
	ld c, $00
	bit 1, a
	jr z, .l4769
	ld c, $40
.l4769:
	ld b, $00
IF _ENGLISH
	ld hl, $454c
ELIF _JPPROTO
	ld hl, Data_05_454c_JPProto
ELIF _JP
	ld hl, Data_05_454c_JP
ENDC
	add hl, bc
	ld d, $1f
	ld bc, $8d70
	ld e, $04
	jp QueueTileTransfer

; empty; called once at stage start
StubInitHook:
	ret
IF !_JP

; empty; called every gameplay frame
StubFrameHook:
	ret
ENDC

; computes the scanline of the water surface and arms the LYC palette split
UpdateWaterlinePalette:
	ld a, [wBlankTimer]
	and a, a
	ret nz
	ld a, [wWaterRow]
	inc a
	ret z
IF !_JP
	ld b, $1b
	call SetBGP
ELIF _JP
	ldh a, [hFFA6]
	cp a, $19
	jr nz, .l4ef8_jp
	ld a, $86
	ldh [rBCPS], a
	ld a, $52
	ldh [rBCPD], a
	ld a, $6a
	ldh [rBCPD], a
	jr .l478a
.l4ef8_jp:
	cp a, $22
	jr nz, .l478a
	ld a, $82
	ldh [rBCPS], a
	ld a, $ad
	ldh [rBCPD], a
	ld a, $00
	ldh [rBCPD], a
ENDC
.l478a:
	ldh a, [hWaterSplitEnabled]
	and a, a
	ret z
	ld hl, wWaterLine
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wScrollY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, $0086
	add hl, de
	add hl, bc
	bit 7, h
	jr nz, .l47dc
	ld a, h
	and a, a
IF !_JP
	jr nz, .l47d7
ELIF _JP
	jr nz, .l4f55_jp
ENDC
	ld a, $80
	sub a, l
IF !_JP
	jr c, .l47d7
ELIF _JP
	jr c, .l4f55_jp
ENDC
	ld b, a
	ldh a, [hHudLine]
	dec a
	dec a
	cp a, b
	jr c, .l47dc
	ld a, b
	cp a, $03
IF !_JP
	jr c, .l47d7
ELIF _JP
	jr c, .l4f55_jp
ENDC
	ldh a, [rLY]
	ld c, a
	ldh a, [hHudLine]
	dec a
	dec a
	cp a, c
	jr nc, .l47cf
	ld a, c
	sub a, $02
	ld c, a
	jr nc, .l47cb
	ld c, $00
.l47cb:
	ld a, b
	cp a, c
IF !_JP
	jr nc, .l47d7
ELIF _JP
	jr nc, .l4f55_jp
ENDC
.l47cf:
	ld a, b
	ldh [rLYC], a
	ld a, $01
	ldh [hWaterLineActive], a
	ret
IF !_JP
.l47d7:
	ld b, $6f
	call SetBGP
ELIF _JP
.l4f55_jp:
	ldh a, [hFFA6]
	cp a, $19
	jr nz, .l4f69_jp
	ld a, $86
	ldh [rBCPS], a
	ld a, $ef
	ldh [rBCPD], a
	ld a, $5d
	ldh [rBCPD], a
	jr .l47dc
.l4f69_jp:
	cp a, $22
	jr nz, .l47dc
	ld a, $82
	ldh [rBCPS], a
	ld a, $29
	ldh [rBCPD], a
	ld a, $00
	ldh [rBCPD], a
ENDC
.l47dc:
	xor a, a
	ldh [hWaterLineActive], a
	ret

; bonus types 0-2: allocates sprite tiles for the timer digits
InitBonusTimerDisplay:
	ld a, [wC5EC]
	cp a, $03
	ret nc
	ld a, $01
	call AllocSpriteTiles
	ld [wBonusTimerTiles], a
	ld a, $ff
	ld [wDrawnBonusTimer], a
	ret
IF !_JP

; every 64 frames counts wBonusTimer down in BCD; at 0 ends the bonus stage
UpdateBonusTimer:
	xor a, a
	ld [wSpriteAttributes], a
ENDC

Func_05_47f8:
	ldh a, [hBonusEndTimer]
	and a, a
	ret nz
	ld a, [wLevelEndTimer]
	and a, a
	ret nz
	ld a, [wC5EC]
	cp a, $03
	ret nc
	ld a, [wDE9E]
	and a, $3f
	jr nz, DrawBonusTimer
	ld hl, wC5ED
	ld a, [hl]
	and a, a
	jr z, .l481b
	sub a, $01
	daa
	ld [hl], a
	jr DrawBonusTimer
.l481b:
	ld a, $09
	call PlayMusic
	ld a, $01
	ld [wExitLevel], a
	ld a, $2f
	ldh [hBonusEndTimer], a
	ld a, $03
	ld [wExitCode], a
	ld a, [wCharacterBeforeBonus]
	cp a, $02
	jp nc, DrawBonusTimer
IF !_PROTO
	ld b, a
	ld hl, wDF00
	ld a, [hl]
	cp a, $02
	jr c, DrawBonusTimer
	ld [hl], b
ELIF _PROTO
	ld [wDF00], a
ENDC

; redraws changed digits and the timer sprite
DrawBonusTimer:
	ld a, [wBonusTimerTiles]
	and a, a
	ret z
	ld a, [wGfxPhase]
	and a, a
IF !_JP
	jr z, .l48a9
ELIF _JP
	jr z, .l5042_jp
ENDC
	ld hl, wDrawnBonusTimer
	ld a, [hl]
	ld d, a
	ld a, [wC5ED]
	cp a, d
IF !_JP
	jr z, .l48a9
ELIF _JP
	jr z, .l5042_jp
ENDC
	ld [hl], a
	ld a, [wBonusTimerTiles]
	swap a
	ld b, a
	and a, $f0
	ld c, a
	ld a, b
	and a, $0f
	or a, $80
	ld b, a
	push bc
	ld a, [wC5ED]
	and a, $f0
	ld e, a
	ld d, $00
	sla e
	rl d
IF _ENGLISH
	ld hl, $474c
ELIF _JPPROTO
	ld hl, Data_05_474c_JPProto
ELIF _JP
	ld hl, Data_05_474c_JP
ENDC
	add hl, de
	ld d, $1f
	ld e, $02
	call QueueTileTransfer
	and a, a
	pop hl
	jr nz, .l48a4
	ld bc, $0020
	add hl, bc
	ld b, h
	ld c, l
	ld a, [wC5ED]
	swap a
	and a, $f0
	ld e, a
	ld d, $00
	sla e
	rl d
IF _ENGLISH
	ld hl, $474c
ELIF _JPPROTO
	ld hl, Data_05_474c_JPProto
ELIF _JP
	ld hl, Data_05_474c_JP
ENDC
	add hl, de
	ld d, $1f
	ld e, $02
	call QueueTileTransfer
	and a, a
IF !_JP
	jr z, .l48a9
ELIF _JP
	jr z, .l5042_jp
ENDC
.l48a4:
	ld hl, wDrawnBonusTimer
	dec [hl]
	ret
IF _JP
.l5042_jp:
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
.l48a9:
	ld a, [wBonusTimerTiles]
	ld h, a
	ld e, $14
	ld d, $94
	ld l, $00
	ld bc, BonusTimerDigitOffsets
	ld a, $02
	jp DrawMetasprite

; (X, Y) offsets of two sprite tiles
BonusTimerDigitOffsets:
	db $00, $fc, $00, $08

; slides the KONG letters in and out, draws the collected ones
UpdateKongLetters:
	ld hl, wKongLetterTimer
	ld a, [hl]
	ld d, a
	and a, a
	jr z, .l48d5
	dec a
	ld [hl], a
	ld hl, wKongLetterSlide
	ld a, [hl]
	cp a, $1e
	jr z, .l48de
	inc a
	ld [hl], a
	jr .l48de
.l48d5:
	ld hl, wKongLetterSlide
	ld a, [hl]
	and a, a
	jr z, .l48de
	dec a
	ld [hl], a
.l48de:
	ld a, [wKongLetterSlide]
	and a, a
	jr nz, AnimateKongComplete
	ld hl, wKongLetterTiles
	ld b, [hl]
	xor a, a
	ld [hl], a
	ld a, b
	and a, a
	ret z
	jp FreeSpriteTiles

; all four letters collected: they fly off one by one, then an extra life is given
AnimateKongComplete:
	sub a, $0a
	ld e, a
	ld hl, wKongLetters
	ld d, [hl]
	ld a, [wKongLetterTimer]
	and a, a
	jp nz, Jump_05_49b4
	ld a, d
	and a, $0f
	cp a, $0f
	jp nz, Jump_05_49b4
	bit 4, d
	jr nz, .l4911
	set 4, [hl]
	ld a, $78
	ld [wKongLetterSlide], a
.l4911:
	ld e, $00
	ld a, [wKongLetterSlide]
	ld d, a
	ld a, $78
	sub a, d
	add a, a
	ld d, a
	ld a, $38
	add a, d
	ld b, $00
	jr c, .l4926
	inc e
	ld c, a
	push bc
.l4926:
	ld a, d
	cp a, $50
	call z, PlayKongLetterSound
	ld a, d
	sub a, $28
	jr nc, .l4933
	ld a, $00
.l4933:
	ld d, a
	ld a, $48
	add a, d
	ld b, $04
	jr c, .l493e
	inc e
	ld c, a
	push bc
.l493e:
	ld a, d
	cp a, $46
	call z, PlayKongLetterSound
	ld a, d
	sub a, $28
	jr nc, .l494b
	ld a, $00
.l494b:
	ld d, a
	ld a, $58
	add a, d
	ld b, $08
	jr c, .l493e
	inc e
	ld c, a
	push bc
	ld a, d
	cp a, $3c
	call z, PlayKongLetterSound
	ld a, d
	sub a, $28
	jr nc, .l4963
	ld a, $00
.l4963:
	ld d, a
	ld a, $68
	add a, d
	ld b, $0c
	jr c, .l496e
	inc e
	ld c, a
	push bc
.l496e:
	ld a, d
	cp a, $32
	call z, AwardExtraLife
	ld a, e
	and a, a
	ret z
	ld a, [wDE9E]
	and a, $01
	jr nz, .l498a
	ld d, e
	ld e, $14
.l4981:
	pop bc
	ld a, c
	call DrawKongLetter_2
	dec d
	jr nz, .l4981
	ret
.l498a:
	ld hl, sp + 0
	ld d, $00
	sla e
	add hl, de
	push hl
	sra e
	ld d, e
	ld e, $14
	dec hl
.l4998:
	ld a, [hl-]
	ld b, a
	ld a, [hl-]
	push hl
	call DrawKongLetter_2
	pop hl
	dec d
	jr nz, .l4998
	pop hl
	ld sp, hl
	ret

; increments hLives unless it is $FF, plays sound $0E
AwardExtraLife:
	ld hl, hFFAA
	ld a, [hl]
	inc a
	jr z, .l49ae
	ld [hl], a
.l49ae:
	ld a, $0e
	ld [wSfxRequest2], a
	ret

Jump_05_49b4:
	res 4, [hl]
	ld a, [wDE9E]
	and a, $01
	jr nz, .l49e2
	ld a, $38
	ld b, $00
	bit 0, d
	call nz, DrawKongLetter_2
	ld a, $48
	ld b, $04
	bit 1, d
	call nz, DrawKongLetter_2
	ld a, $58
	ld b, $08
	bit 2, d
	call nz, DrawKongLetter_2
	ld a, $68
	ld b, $0c
	bit 3, d
	call nz, DrawKongLetter_2
	ret
.l49e2:
	ld a, $68
	ld b, $0c
	bit 3, d
	call nz, DrawKongLetter_2
	ld a, $58
	ld b, $08
	bit 2, d
	call nz, DrawKongLetter_2
	ld a, $48
	ld b, $04
	bit 1, d
	call nz, DrawKongLetter_2
	ld a, $38
	ld b, $00
	bit 0, d
	call nz, DrawKongLetter_2
	ret

; sound 8 as each letter leaves
PlayKongLetterSound:
	push af
	ld a, $08
	ld [wSfxRequest2], a
	pop af
	ret

; a = X, b = letter tile offset
DrawKongLetter_2:
	push de
	ld d, a
IF _JP
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
	ld a, [wKongLetterTiles]
	add a, b
	ld h, a
	ld bc, KongLetterOffsets_2
	ld a, $02
	ld l, $00
	call DrawMetasprite
	pop de
	ret

; (X, Y) offsets of two sprite tiles
KongLetterOffsets_2:
	db $00, $fc, $00, $08

; runs frames until hExitTimer reaches 0
WaitExitTimer:
	ldh a, [hBonusEndTimer]
	and a, a
	ret z
	call UpdateSound
	call ReadJoypad
	ld b, $00
	call WaitForScanline
	ld hl, wDE9E
	inc [hl]
	call TickExitTimer
	and a, a
	jr nz, WaitExitTimer
	ret

; every fourth frame decrements hExitTimer
TickExitTimer:
	ld a, [wDE9E]
	and a, $03
	ret nz
	ld hl, hBonusEndTimer
	ld a, [hl]
	and a, a
	ret z
	dec a
	ld [hl], a
	ret

; every fourth frame decrements wDeathTimer; at 0 leaves the stage
TickDeathTimer:
	ld a, [wDE9E]
	and a, $03
	ret nz
	ld hl, wLevelEndTimer
	ld a, [hl]
	and a, a
	ret z
	dec a
	ld [hl], a
	ret nz
	ld a, $01
	ld [wExitLevel], a
	ret

; clears C000-C59F, DE80-DEFD and DF50-DFA1
ClearStageRam:
	ld hl, wC000
	ld bc, $0167
	xor a, a
.l4a6b:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec bc
	bit 7, b
	jr z, .l4a6b
	ld hl, wScrollX
	ld c, $7e
	xor a, a
.l4a7a:
	ld [hl+], a
	dec c
	jr nz, .l4a7a
	ld hl, wCoinCounterTimer
IF !_JP
	ld c, $52
ELIF _JP
	ld c, $55
ENDC
	xor a, a
.l4a84:
	ld [hl+], a
	dec c
	jr nz, .l4a84
	ret

; Start pauses; Start resumes; Select leaves a finished level, or a Time Attack run
HandlePause:
	ld a, [wDEA2]
	bit 3, a
	ret z
	ld a, [wLevelEndTimer]
	and a, a
	ret nz
	ld a, [wDF13]
	and a, $7f
	cp a, $14
	ret z
	ld a, $09
	ld [wSfxRequest2], a
	call PlayQueuedSfx

Jump_05_4aa4:
	call UpdateSound
	call ReadJoypad
	ld b, $00
	call WaitForScanline
IF !_JP
	ld b, $6f
	call SetBGP
ELIF _JP
	call UpdateWaterlinePalette
ENDC
	ld a, [wDEA2]
	bit 2, a
	jr nz, PauseSelectPressed

Jump_05_4abb:
	bit 3, a
	jr z, Jump_05_4aa4
	ld a, $09
	ld [wSfxRequest2], a
	ret

; Select while paused: exit rules and the refunded life
PauseSelectPressed:
	ld hl, wDEA2
	res 2, [hl]
	ldh a, [hTimeAttack]
	and a, a
	jr nz, QuitTimeAttackRun
	ld a, [wC5EC]
	cp a, $fe
	jr z, .l4ad8
	inc a
	ret nz
.l4ad8:
	ld hl, wDEA1
	ldh a, [hFFE9]
	bit 0, a
	jr z, Jump_05_4abb
	ld a, $01
	ld [wExitLevel], a
	ld a, [wStageCleared]
	and a, a
	ret nz
	ld hl, hFFAA
	ld a, [hl]
	inc a
	ret z
	ld [hl], a
	ret

; sets both wStageExit and wLevelComplete; nothing reaches it
ForceLevelComplete_Unused:
	ld a, $01
	ld [wExitLevel], a
	ld [wStageCleared], a
	ret

; Select while paused in Time Attack
QuitTimeAttackRun:
	ld a, $01
	ld [wExitLevel], a
	ret
IF _US || _REVA

; 3 big-endian pointers, then (last column, value 0-3) pairs; same shape as the rope tables, no reader
OldColumnTables1_Unused:
	db $4b, $08, $4b, $34, $4b, $34, $ff
ELIF _PROTO

OldColumnTables1_Unused_2:
	db $4a, $ef, $4b, $1b, $4b, $1b, $ff
ELIF _JPPROTO
	db $53, $13, $53, $3f, $53, $3f, $ff
ELIF _JP
	db $52, $a9, $52, $d5, $52, $d5, $ff
ENDC
	db $02, $14, $00, $19, $02, $1c, $00, $22, $01, $2d, $00, $33, $01, $79, $00, $83
	db $01, $91, $00, $96, $01, $a3, $00, $ae, $03, $b2, $00, $b6, $01, $c5, $00, $d6
IF _US || _REVA
	db $03, $dc, $00, $e9, $03, $ec, $00, $fa, $03, $ff, $00, $14, $00, $ff, $00

; 3 big-endian pointers (all to $4B3E), then (last column, value 0/1) pairs; no reader
OldColumnTables2_Unused:
	db $4b, $3e, $4b, $3e, $4b, $3e, $03, $00, $11

Data_05_4b41:
	db $01, $18, $00, $24, $01, $2e, $00, $30, $01, $33, $00, $35, $01, $38, $00, $3e
	db $01, $4e, $00, $53, $01, $55, $00, $62, $01, $63, $00, $65, $01, $66, $00, $68
	db $01, $6b, $00, $6d, $01, $71, $00, $7b, $01, $83, $00, $8d, $01, $90, $00, $94
	db $01, $99, $00

Data_05_4b74:
	db $9c, $01, $a7, $00
ELIF _PROTO
	db $03, $dc, $00, $e9, $03, $ec, $00, $fa, $03, $ff, $00, $14, $00, $ff, $00

OldColumnTables2_Unused_2:
	db $4b, $25, $4b, $25, $4b, $25, $03, $00, $11, $01, $18, $00, $24, $01, $2e, $00
	db $30, $01, $33, $00, $35, $01, $38, $00, $3e, $01, $4e, $00, $53, $01, $55, $00
	db $62, $01

Data_05_4b41_Proto:
	db $63, $00, $65, $01, $66, $00, $68, $01, $6b, $00, $6d, $01, $71, $00, $7b, $01
	db $83, $00, $8d, $01, $90, $00, $94, $01, $99, $00, $9c, $01, $a7, $00
ELIF _JPPROTO
	db $03, $dc, $00, $e9, $03, $ec, $00, $fa, $03, $ff, $00, $14, $00, $ff, $00, $53
	db $49, $53, $49, $53, $49, $03, $00, $11, $01, $18, $00, $24, $01, $2e, $00, $30
	db $01, $33, $00, $35, $01, $38, $00, $3e, $01, $4e, $00, $53, $01, $55, $00, $62
	db $01, $63, $00, $65, $01, $66, $00, $68, $01, $6b, $00, $6d, $01, $71, $00, $7b
	db $01, $83, $00, $8d, $01, $90, $00, $94, $01, $99, $00, $9c, $01, $a7, $00
ELIF _JP
	db $03, $dc, $00, $e9, $03, $ec, $00, $fa, $03, $ff, $00, $14, $00, $ff, $00, $52
	db $df, $52, $df, $52, $df, $03, $00, $11, $01, $18, $00, $24, $01, $2e, $00, $30
	db $01, $33, $00, $35, $01, $38, $00, $3e, $01, $4e, $00, $53, $01, $55, $00, $62
	db $01, $63, $00, $65, $01, $66, $00, $68, $01, $6b, $00, $6d, $01, $71, $00, $7b
	db $01, $83, $00, $8d, $01, $90, $00, $94, $01, $99, $00, $9c, $01, $a7, $00
ENDC

; levels $1B-$1D: looks up the moving-rope speed for the player's map column
UpdateRopeSpeed:
	ldh a, [hFFA6]
	sub a, $1b
	ret c
	cp a, $03
	ret nc
	ld a, [wC5EC]
	bit 7, a
	jp nz, .l4b9c
	ldh a, [hBonusIndex]
	ld b, a
	ldh a, [hFFA6]
	sub a, $1b
	add a, a
	add a, b
	sla a
	ld c, a
	ld b, $00
IF _US || _REVA
	ld hl, RopeSpeedPointers_Bonus
ELIF _PROTO
	ld hl, Data_05_4bc1_Proto
ELIF _JPPROTO
	ld hl, Data_05_53e5_JPProto
ELIF _JP
	ld hl, Data_05_537b_JP
ENDC
	jp .l4ba8
.l4b9c:
	ldh a, [hFFA6]
	sub a, $1b
	sla a
	ld c, a
	ld b, $00
IF _US || _REVA
	ld hl, RopeSpeedPointers
ELIF _PROTO
	ld hl, RopeSpeedPointers_2
ELIF _JPPROTO
	ld hl, Data_05_53df_JPProto
ELIF _JP
	ld hl, Data_05_5375_JP
ENDC
.l4ba8:
	add hl, bc
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wDF05
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, $0008
	add hl, de
	sra h
	rr l
	ld a, h
	swap a
	and a, $f0
	ld h, a
	ld a, l
	swap a
	and a, $0f
	or a, h
	ld d, a
	ld h, b
	ld l, c
.l4bc9:
	ld a, [hl+]
	ld e, [hl]
	inc hl
	cp a, d
	jr c, .l4bc9
	ld a, e
	ld [wLevelWind], a
	ret
IF _US || _REVA

; 3 big-endian pointers for levels $1B, $1C, $1D
RopeSpeedPointers:
	db $4b, $e6, $4b, $ec, $4b, $f6

; 6 big-endian pointers: level*2 + bonus stage number
RopeSpeedPointers_Bonus:
	db $4b, $fc, $4c, $00, $4c, $02, $4c, $04, $4c, $06, $4c, $08
ELIF _PROTO

RopeSpeedPointers_2:
	db $4b, $cd, $4b, $d3, $4b, $dd

Data_05_4bc1_Proto:
	db $4b, $e3, $4b

Data_05_4bc4_Proto:
	db $e7, $4b, $e9, $4b, $eb, $4b, $ed, $4b, $ef
ELIF _JPPROTO

Data_05_53df_JPProto:
	db $53, $f1, $53, $f7, $54, $01

Data_05_53e5_JPProto:
	db $54, $07, $54, $0b, $54, $0d, $54, $0f, $54, $11, $54, $13
ELIF _JP

Data_05_5375_JP:
	db $53, $87, $53, $8d, $53, $97

Data_05_537b_JP:
	db $53, $9d, $53, $a1, $53, $a3, $53, $a5, $53, $a7, $53, $a9
ENDC

; (last 32-px column, signed speed) pairs; the last pair of each list has column $FF
RopeSpeedData:
	db $0a, $00, $50, $1e, $ff
	db $23, $0a, $0f, $4b, $19, $50, $19, $ac, $28, $ff
	db $28, $0a, $00, $50, $0a, $ff
	db $0a, $0a, $1e, $ff, $23, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2

; cycles wAnimCounter 6-8 and marks Squitter hurt in water and the toboggan hurt after a crash
UpdateHazardTouch:
	ld a, [wDE9E]
	and a, $07
	cp a, $07
	jp nz, .l4c22
	ld a, [wDFA1]
	inc a
	cp a, $09
	jp nz, .l4c1f
	ld a, $06
.l4c1f:
	ld [wDFA1], a
.l4c22:
	ld a, [wDF00]
	cp a, $05
	jp nz, .l4c4d
	ld a, [wWaterRow]
	inc a
	jp z, .l4c4d
	ld hl, wWaterLine
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wDF07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
IF !_JP
	ld de, hShopNoSkip
ELIF _JP
	ld de, hFFFC_JP
ENDC
	add hl, de
	add hl, bc
	bit 7, h
	jr nz, .l4c4d
	ld hl, wPlayerContact
	set 0, [hl]
	set 5, [hl]
.l4c4d:
	ld a, [wDF00]
	cp a, $07
	jp nz, .l4c64
	ld a, [wPlayerContact]
	cp a, $03
	jp nz, .l4c64
	ld hl, wPlayerContact
	set 0, [hl]
	set 5, [hl]
.l4c64:
	jp DisabledSpawnCheck

; frees all six weather particles
InitWeather:
	ld hl, wParticles
	ld a, $ff
	ld e, $06
.l4c6e:
	ld [hl+], a
	inc hl
	inc hl
	dec e
	jr nz, .l4c6e
	ld a, $14
	ld [wParticleTimer], a
	xor a, a
	ld [wC5E2], a
	ret

; spawns and moves snow (type 0) or rain (type 1) particles
UpdateWeather:
	ld a, [wParticleType]
	inc a
	ret z
	dec a
	ld b, a
	ld hl, wParticleTimer
	ld a, [hl]
	and a, a
	jr z, .l4c90
	dec [hl]
	jp .l4cc8
.l4c90:
	ld b, $80
	call Random
	and a, $07
	add a, $07
	ld [wParticleTimer], a
	ld hl, wParticles
	ld e, $06
.l4ca1:
	ld a, [hl+]
	inc a
	jr z, .l4cac
	inc hl
	inc hl
	dec e
	jr nz, .l4ca1
	jr .l4cc8
.l4cac:
	xor a, a
	ld [hl-], a
	call Random
	ld b, a
	and a, $3f
	ld a, [wParticleSpawnX]
	add a, $41
	add a, b
	cp a, $96
	jr c, .l4cc0
	add a, $64
.l4cc0:
	ld [wParticleSpawnX], a
	ld [hl+], a
	inc hl
	ld a, $01
	ld [hl+], a
.l4cc8:
	ld a, [wDE9E]
	ld b, a
	and a, $ff
	jr nz, .l4ce6
	ld d, $1f
	ld hl, $4bb4
	ld a, [wParticleType]
	and a, a
	jr z, .l4cde
IF !_PROTO
	ld hl, $4bc4
ELIF _PROTO
	ld hl, Data_05_4bc4_Proto
ENDC
.l4cde:
	ld bc, $8e00
	ld e, $01
	call QueueTileTransfer
.l4ce6:
	ld a, [wC5C2]
	ld b, a
	bit 7, a
	jr nz, .l4cf4
	cp a, $0a
IF !_JP
	jr c, .l4d03
	jr .l4cf8
ELIF _JP
	jr c, .l549f_jp
	jr .l4cfd
ENDC
.l4cf4:
	add a, $0a
IF !_JP
	jr c, .l4d03
.l4cf8:
	ldh a, [hPlainGameBoy]
	and a, a
	jr z, .l4cff
ELIF _JP
	jr c, .l549f_jp
ENDC
.l4cfd:
	sra b
.l4cff:
	ld a, b
IF !_JP
	ld [wC5E2], a
ELIF _JP
	ld [wC5E2], a
.l549f_jp:
	ld a, $03
	ld [wSpriteAttributes], a
ENDC
.l4d03:
	ld hl, wParticles
	call UpdateWeatherParticle
	call UpdateWeatherParticle
	call UpdateWeatherParticle
	call UpdateWeatherParticle
	call UpdateWeatherParticle

; moves one particle down 4 and left 1, draws it
UpdateWeatherParticle:
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	inc b
	ret z
	push hl
	dec hl
	dec hl
	dec b
	ld a, c
	add a, $04
	jr nc, .l4d2b
	dec hl
	ld a, $ff
	ld [hl], a
	pop hl
	ret
.l4d2b:
	ld [hl-], a
	dec b
	ld a, b
	ld [hl], a
	ld a, [wCameraStepX]
	ld c, a
	ld a, [hl]
	sub a, c
	ld [hl+], a
	ld d, a
	ld a, [wCameraStepY]
	ld c, a
	ld a, [hl]
	sub a, c
	inc a
	ld [hl+], a
	ld e, a
	ld bc, $0000
	ld h, $e0
	ld bc, WeatherParticleOffset
	ld l, $00
	ld a, $01
	call DrawMetasprite
	pop hl
	ret

; (X, Y) offset of one sprite tile
WeatherParticleOffset:
	db $04, $0a

; stores the water height as a negated world Y and frees the bubbles
InitWaterLevel:
	ld a, [wWaterRow]
	cp a, $ff
	ret z
	ldh a, [hWaterOffset]
	cp a, $ff
	jr z, .l4d8f
	ld a, [wC5EC]
	cp a, $fe
	jr nz, .l4d6c
	inc a
	ld [wC5EC], a
	jr .l4d74
.l4d6c:
	ldh a, [hFFA6]
	ld b, a
	ldh a, [hCheckpointLevel]
	cp a, b
	jr nz, .l4d8f
.l4d74:
	ld hl, wDF07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, l
	sra h
	rra
	sra h
	rra
	sra h
	rra
	sra h
	rra
	sra h
	rra
	inc a
	inc a
	inc a
	jr .l4d92
.l4d8f:
	ld a, [wWaterRow]
.l4d92:
	swap a
	ld c, a
	and a, $0f
	ld b, a
	ld a, c
	and a, $f0
	sla a
	rl b
	add a, $10
	jr nc, .l4da4
	inc b
.l4da4:
	cpl
	ld [wC5E4], a
	ld a, b
	cpl
	ld [wWaterLine], a
	ld hl, wParticles
	ld e, $04
	ld a, $ff
.l4db4:
	ld [hl+], a
	inc hl
	inc hl
	dec e
	jr nz, .l4db4
	ret

; spawns rising bubbles below the water line
UpdateBubbles:
	ld a, [wWaterRow]
	inc a
	ret z
	ld hl, wWaterLine
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wScrollY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, $0080
	add hl, de
	add hl, bc
	bit 7, h
IF !_JP
	jr nz, .l4e1c
ELIF _JP
	jr nz, .l55bd_jp
ENDC
	ld b, h
	ld c, l
	ld hl, wParticleTimer
	ld a, [hl]
	and a, a
	jr z, .l4de2
	dec a
	ld [hl], a
IF !_JP
	jr .l4e1c
ELIF _JP
	jr .l55bd_jp
ENDC
.l4de2:
	call Random
	and a, $0f
	add a, $1e
	ld [hl], a
	ld hl, wParticles
	ld e, $04
.l4def:
	ld a, [hl+]
	inc a
	jr z, .l4dfa
	inc hl
	inc hl
	dec e
	jr nz, .l4def
IF !_JP
	jr .l4e1c
ELIF _JP
	jr .l55bd_jp
ENDC
.l4dfa:
	ld a, $7f
	ld [hl-], a
	call Random
	ld d, a
	and a, $3f
	ld a, [wParticleSpawnX]
	add a, $37
	add a, d
	cp a, $8c
	jr c, .l4e0f
	add a, $64
.l4e0f:
	ld [wParticleSpawnX], a
	ld [hl+], a
	inc hl
	ld a, $ff
	inc b
	dec b
	jr nz, .l4e1b
	ld a, c
.l4e1b:
	ld [hl+], a
IF _JP
.l55bd_jp:
	ld a, $03
	ld [wSpriteAttributes], a
ENDC
.l4e1c:
	ld hl, wParticles
	call UpdateBubble
	call UpdateBubble
	call UpdateBubble

; moves one bubble up and to the left, draws it, frees it at the surface
UpdateBubble:
	ld a, [hl+]
	inc hl
	inc hl
	inc a
	jr nz, .l4e2f
	ret
.l4e2f:
	push hl
	dec hl
	dec hl
	ld a, [hl]
	bit 7, a
	jr nz, .l4e43
	dec a
	ld [hl+], a
	ld a, [hl-]
	and a, a
	jr z, .l4e43
	dec a
	inc hl
	ld [hl-], a
	dec hl
	jr .l4e49
.l4e43:
	dec hl
	ld a, $ff
	ld [hl], a
	pop hl
	ret
.l4e49:
	ld a, [wCameraStepX]
	ld c, a
	ld a, [hl]
	sub a, c
	ld [hl+], a
	ld d, a
	ld a, [wCameraStepY]
	ld c, a
	ld a, [hl]
	sub a, c
	ld [hl+], a
	ld e, a
	ld bc, $0000
	ld h, $e0
	ld bc, BubbleOffset
	ld l, $00
	ld a, $01
	call DrawMetasprite
	pop hl
	ret

; (X, Y) offset of one sprite tile
BubbleOffset:
	db $04, $0a

; clears C5F4
InitDisabledSpawn:
	xor a, a
	ld [wType5ObjectCount], a
	ld [wType5ObjectCount], a
	ret

; compares C5F4 with itself, so the spawn of object 0 behind it never happens
DisabledSpawnCheck:
	ld a, [wType5ObjectCount]
	ld b, a
	ld a, [wType5ObjectCount]
	cp a, b
	ret z
	ld [wType5ObjectCount], a
	ld bc, $0000
	ld de, $0000
	ld a, $00
	jp SpawnObject

; on leaving a stage credits bananas, KONG letters and coins still being collected
CreditPendingPickups:
	ld hl, wCollectibles
	ld e, $14
.l4e90:
	ld a, [hl]
	inc a
	jr z, .l4eb6
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l4eb6
	push hl
	ld hl, hFFAB
	ld a, [hl]
	cp a, $99
	jr nc, .l4eab
	add a, $01
	daa
	ld [hl], a
	jr .l4eb5
.l4eab:
	xor a, a
	ld [hl], a
	ld hl, hFFAA
	ld a, [hl]
	inc a
	jr z, .l4eb5
	ld [hl], a
.l4eb5:
	pop hl
.l4eb6:
	ld a, l
	and a, $f8
	add a, $08
	ld l, a
	dec e
	jr nz, .l4e90
	ld hl, wObjects
	ld bc, $0020
.l4ec5:
	push hl
	ld a, [hl]
	inc a
	jr z, .l4f11
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $07
	jr z, .l4ef6
	cp a, $14
	jr nz, .l4f11
	ld a, l
	add a, $01
	ld l, a
	bit 7, [hl]
	jr z, .l4f11
	bit 6, [hl]
	jr nz, .l4f11
	ld a, [hl]
	and a, $3f
	ld hl, hFFB3
	add a, l
	ld l, a
	ld a, [hl]
	cp a, $99
	jr z, .l4f11
	add a, $01
	daa
	ld [hl], a
	jr .l4f11
.l4ef6:
	ld a, l
	add a, $01
	ld l, a
	bit 7, [hl]
	jr z, .l4f11
	ld a, [hl]
	and a, $7f
	ld b, $01
	jr z, .l4f0a
.l4f05:
	rl b
	dec a
	jr nz, .l4f05
.l4f0a:
	ld a, [wKongLetters]
	or a, b
	ld [wKongLetters], a
.l4f11:
	pop hl
	add hl, bc
	ld a, l
	and a, a
	jr nz, .l4ec5
	ret

; acts on the collision type in the high nibble of DF1A
HandlePlayerCollision:
	ld a, [wPlayerLeaving]
	and a, a
	ret nz
	ld a, [wLevelEndTimer]
	and a, a
	ret nz
	ld hl, wPlayerContact
	ld a, [hl]
	and a, $03
	jr z, .l4f48
	ld l, $2f
	ld b, [hl]
	ld l, $13
	ld a, [hl]
	cp a, b
	jr z, .l4f48
	ld l, $00
	ld a, [hl]
	cp a, $07
	ld l, $15
	bit 5, [hl]
	jr z, .l4f48
	ld l, $09
	ld a, [hl]
	rrca
	ld l, $20
	ld [hl], a
	jp HurtPlayer
.l4f48:
	ld l, $1a
	ld a, [hl]
	swap a
	and a, $0f
	jp z, UpdatePlayerAirFlags
	ld b, a
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $14
	ret z
	ld l, $1a
	ld a, [hl]
	and a, $0f
	ld [hl], a
	ld l, $29
	set 1, [hl]
	set 2, [hl]
	ld l, $12
	ld c, [hl]
	ld a, b
	cp a, $08
	jp z, UpdatePlayerAirFlags
	cp a, $09
	jp z, UpdatePlayerAirFlags
	cp a, $0f
	jr nz, .l4f81
	bit 4, c
	jp nz, BounceOffEnemy
	jp UpdatePlayerAirFlags
.l4f81:
	cp a, $0c
	jr nz, .l4f8e
	ld l, $29
	res 1, [hl]
	res 2, [hl]
	jp UpdatePlayerAirFlags
.l4f8e:
	cp a, $0a
	jp z, Jump_05_5075
	cp a, $0b
	jp z, Jump_05_50aa
	bit 6, c
	jp z, .l4fb2
	ld a, $1a
	ld [wSfxRequest2], a
	bit 4, c
	jp nz, BounceOffEnemy
	ld l, $00
	ld a, [hl]
	cp a, $06
	jp z, BounceOffEnemy
	jp UpdatePlayerAirFlags
.l4fb2:
	cp a, $05
	jp z, HurtPlayer
	cp a, $02
	jr nz, .l4fc4
	bit 4, c
	jr nz, .l4fc4
	bit 5, c
	jp z, HurtPlayer
.l4fc4:
	cp a, $03
	jr nz, .l4fd2
	bit 5, c
	jp nz, HurtPlayer
	bit 4, c
	jp z, HurtPlayer
.l4fd2:
	cp a, $04
	jr nz, .l4fe0
	bit 4, c
	jp nz, HurtPlayer
	bit 5, c
	jp z, HurtPlayer
.l4fe0:
	cp a, $06
	jp nz, .l4fe8
	jp KnockPlayerBack
.l4fe8:
	cp a, $07
	jp z, UpdatePlayerAirFlags
	cp a, $0e
	jp nz, BounceOffEnemy
	bit 4, c
	jp z, KnockPlayerBack
	jr BounceOffEnemy

; gives the player a bounce; stronger while A is held
BounceOffEnemy:
	ld l, $12
	bit 4, [hl]
	jp z, UpdatePlayerAirFlags
	ld l, $00
	ld a, [hl]
	cp a, $06
	jr z, .l5016
	cp a, $04
	jp z, UpdatePlayerAirFlags
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $04
	jp z, UpdatePlayerAirFlags
.l5016:
	cp a, $0a
	jr c, .l5032
	cp a, $11
	jp c, UpdatePlayerAirFlags
	cp a, $18
	jr nz, .l5032
	ld l, $00
	ld a, [hl]
	cp a, $02
	jr nz, .l5032
	ld a, $1a
	ld [wSfxRequest2], a
	jp UpdatePlayerAirFlags
.l5032:
	ld l, $13
	ld a, $95
	ld [hl], a
	xor a, a
	ld l, $27
	ld [hl], a
	ld l, $00
	ld a, [hl]
	cp a, $06
	jr nz, .l504f
	ld b, $8c
	ld a, [wForwardInput]
	bit 0, a
	jr z, .l505a
	ld b, $82
	jr .l505a
.l504f:
	ld b, $9b
	ld a, [wForwardInput]
	bit 0, a
	jr z, .l505a
	ld b, $91
.l505a:
	ld a, b
	ld l, $11
	ld [hl], a
	ld l, $0f
	add a, $46
	ld [hl], a
	ld l, $30
	ld a, [hl]
	cp a, $05
	jr nc, .l506d
	ld a, $05
	ld [hl], a
.l506d:
	ld a, $1a
	ld [wSfxRequest2], a
	jp UpdatePlayerAirFlags

Jump_05_5075:
	xor a, a
	ld l, $0e
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld l, $13
	ld a, $97
	ld [hl], a
	ld l, $12
	res 1, [hl]
	ld l, $24
	ld a, [hl]
	ld b, $c1
	add a, $1f
	ld c, a
	ld a, $01
	ld [bc], a
	ld a, c
	add a, $f7
	ld c, a
	ld a, [bc]
	and a, $0f
	ld [bc], a
	ld a, c
	and a, $e0
	srl a
	srl a
	add a, $a4
	ld c, a
	ld b, $c2
	ld a, $0a
	ld [bc], a
	jp UpdatePlayerAirFlags

Jump_05_50aa:
	ld l, $00
	ld a, [hl]
	and a, $fe
	jp nz, UpdatePlayerAirFlags
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $19
	jp nc, UpdatePlayerAirFlags
	xor a, a
	ld l, $0e
	ld [hl+], a
	ld a, $ba
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld l, $24
	ld a, [hl]
	ld b, $c1
	add a, $09
	ld c, a
	ld e, $04
	ld l, $05
.l50d2:
	ld a, [bc]
	inc c
	ld [hl+], a
	dec e
	jr nz, .l50d2
	ld a, c
	add a, $12
	ld c, a
	ld a, $01
	ld [bc], a
	ld a, c
	add a, $f7
	ld c, a
	ld a, [bc]
	and a, $0f
	ld [bc], a
	ld l, $13
	ld a, [hl]
	ld a, $a0
	ld [hl], a
	jp UpdatePlayerAirFlags

; pushes the player away without damage; half strength in K. Rool Duel
KnockPlayerBack:
	ld l, $00
	ld a, [hl]
	cp a, $07
	jr nz, .l5113
	ld l, $20
	ld a, $f6
	bit 7, [hl]
	jr z, .l5101
	ld a, $0a
.l5101:
	ld l, $10
	ld b, [hl]
	add a, b
	ld [hl], a
	ld l, $22
	ld a, $0a
	ld [hl], a
	ld a, $06
	ld [wSfxRequest2], a
	jp UpdatePlayerAirFlags
.l5113:
	ld l, $20
	ld b, $dd
	bit 7, [hl]
	jr z, .l511d
	ld b, $23
.l511d:
	ldh a, [hFFA6]
	cp a, $28
	jr nz, .l5125
	sra b
.l5125:
	ld l, $10
	ld [hl], b
	ld l, $0e
	ld [hl], b
	xor a, a
	ld l, $27
	ld [hl], a
	ld b, $ba
	ldh a, [hFFA6]
	cp a, $28
	jr nz, .l5139
	sra b
.l5139:
	ld l, $11
	ld [hl], b
	ld l, $13
	ld a, $96
	ld [hl], a
	ld l, $22
	ld a, $0a
	ld [hl], a
	ld a, $06
	ld [wSfxRequest2], a
	jp UpdatePlayerAirFlags

; ends a bonus stage, or loses the partner Kong, or loses a life
HurtPlayer:
	ld a, [wC5EC]
	cp a, $03
	jr nc, .l5186
	ld a, $09
	call PlayMusic
	ld a, [wCharacterBeforeBonus]
	cp a, $02
	jp nc, .l516e
IF !_PROTO
	ld b, a
	ld a, [wDF00]
	cp a, $02
	jr c, .l516e
	ld a, b
ENDC
	ld [wDF00], a
.l516e:
	ld a, $2f
	ldh [hBonusEndTimer], a
	xor a, a
	ld [wC5ED], a
	ld a, $01
	ld [wExitLevel], a
	ld a, $80
	ld [wDF13], a
	ld a, $03
	ld [wExitCode], a
	ret
.l5186:
	ld l, $30
	ld a, [hl]
	and a, a
	jp nz, UpdatePlayerAirFlags
	ldh a, [hFFAD]
	bit 0, a
	jr nz, .l51a1
	push hl
	ld a, $19
	call PlayMusic
	ld a, $34
	ld [wLevelEndTimer], a
	pop hl
	jr .l51a6
.l51a1:
	ld a, $04
	ld [wSfxRequest2], a
.l51a6:
	ld l, $00
	ld a, [hl]
	and a, $fe
	jr z, .l51fd
	ld l, $12
	res 2, [hl]
	res 3, [hl]
	ld l, $20
	ld a, [hl]
	rlca
	and a, $01
	ld l, $09
	ld [hl], a
	ld a, $f3
	call SetPlayerForwardSpeed
	ld a, $c4
	ld l, $11
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ldh a, [hFFAD]
	bit 0, a
	jr nz, .l51da
	ld a, $01
	ld [wPlayerLeaving], a
	ld l, $12
	res 0, [hl]
	jr .l51fd
.l51da:
	xor a, a
	ldh [hFFAD], a
	ld a, $01
	ld [wPartnerIconDirty], a
	ld l, $30
	ld a, $4b
	ld [hl], a
	ld l, $13
	ld a, $ab
	ld [hl], a
	ld l, $00
	ld a, [hl]
	cp a, $07
	jp nz, UpdatePlayerAirFlags
	ldh a, [hFFAC]
	inc a
	and a, $01
	ldh [hFFAC], a
	jr .l5238
.l51fd:
	ld hl, hFFAD
	bit 0, [hl]
	jr z, .l524c
	res 0, [hl]
	ld hl, wPlayerPhysics
	res 2, [hl]
	res 3, [hl]
	ld a, $01
	ld [wPartnerIconDirty], a
	ld l, $00
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	call FarChangeCharacter
	ld hl, hFFAC
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld a, $04
	ld [wSfxRequest2], a
	ld hl, wDF13
	ld a, $ae
	ld [hl], a
	ld l, $11
	xor a, a
	ld [hl], a
	ld l, $30
	ld a, $4b
	ld [hl], a
.l5238:
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $0f
	call SpawnObject
	ld hl, wDF00
	jr UpdatePlayerAirFlags
.l524c:
	ld hl, wPlayerPhysics
	res 2, [hl]
	res 3, [hl]
	ld l, $20
	ld a, [hl]
	rlca
	and a, $01
	ld l, $09
	ld [hl], a
	ld a, $f3
	call SetPlayerForwardSpeed
	ld a, $c4
	ld l, $11
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ld l, $28
	ld a, $ff
	ld [hl], a
	ld hl, wPlayerDefaultState
	ld a, [hl]
	or a, $80
	ld l, $13
	ld [hl], a

; recomputes DF12 bits 4-6 (stomping, rolling, invincible) from state and speed
UpdatePlayerAirFlags:
	ld l, $00
	ld a, [hl]
	cp a, $03
	jp z, .l5307
	cp a, $04
	jp z, .l5319
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $23
	jp nc, .l5307
	ld c, a
	ld l, $12
	res 4, [hl]
	res 5, [hl]
	cp a, $07
	jr nz, .l529b
	set 4, [hl]
.l529b:
	cp a, $08
	jr nz, .l52a1
	set 4, [hl]
.l52a1:
	ld l, $00
	ld a, [hl]
	ld l, $12
	ld a, [hl]
	and a, $0c
	jr nz, .l52df
	ld l, $15
	bit 0, [hl]
	jr nz, .l52d4
	ld l, $30
	ld a, [hl]
	and a, a
	jr z, .l52bd
	ld l, $12
	bit 6, [hl]
	jr nz, .l52ce
.l52bd:
	ld l, $11
	ld a, [hl]
	bit 7, a
	jr z, .l52ce
	add a, $14
	jr nc, .l52d4
	ld l, $0f
	bit 7, [hl]
	jr nz, .l52d4
.l52ce:
	ld l, $12
	set 4, [hl]
	jr .l52df
.l52d4:
	ld l, $12
	ld a, c
	cp a, $04
	jr nz, .l52df
	set 5, [hl]
	res 4, [hl]
.l52df:
	ld l, $30
	ld a, [hl]
	cp a, $01
	jr nz, .l52ea
	ld l, $12
	res 6, [hl]
.l52ea:
	ld l, $00
	ld a, [hl]
	ld l, $12
	cp a, $02
	jr z, .l5306
	cp a, $06
	ret nz
	ld l, $30
	ld a, [hl]
	ld l, $12
	and a, a
	jr nz, .l5300
	res 6, [hl]
.l5300:
	bit 4, [hl]
	ret z
	set 6, [hl]
	ret
.l5306:
	ret
.l5307:
	ld l, $12
	res 4, [hl]
	res 5, [hl]
	ld l, $30
	ld a, [hl]
	and a, a
	jr nz, .l52df
	ld l, $12
	res 6, [hl]
	jr .l52df
.l5319:
	ld l, $30
	ld a, [hl]
	and a, a
	jr nz, .l5323
	ld l, $12
	res 4, [hl]
.l5323:
	ld l, $13
	ld a, [hl]
	ld l, $12
	and a, $7f
	cp a, $04
	jr z, .l5332
	cp a, $02
	jr nz, .l5307
.l5332:
	set 4, [hl]
	res 5, [hl]
	res 6, [hl]
	jr .l52df

; camera pixels to 8-pixel tile coordinates in DE84-DE87
CalcCameraTiles:
	ld hl, wDE81
	ld a, [hl-]
	ld b, [hl]
	add a, $04
	ld c, a
	ld a, b
	adc a, $00
	rra
	rr c
	rra
	rr c
	rra
	rr c
	and a, $1f
	ld hl, wBlockScrollX
	ld [hl+], a
	ld [hl], c
	ld hl, wDE83
	ld a, [hl-]
	ld b, [hl]
	add a, $04
	ld c, a
	ld a, b
	adc a, $00
	rra
	rr c
	rra
	rr c
	rra
	rr c
	and a, $1f
	ld hl, wBlockScrollY
	ld [hl+], a
	ld [hl], c
	ret

; alternates between streaming a map column and a map row when the camera moves
ScrollMapEdge:
	xor a, a
	ld [wStripPending], a
	call CalcCameraTiles
	ld a, [wDE9E]
	bit 0, a
	jr nz, .l53d7
	ld a, [wDE89]
	ld b, a
	ld a, [wDE85]
	cp a, b
	ret z
	jr c, .l53b3
	cp a, $ff
	jr nz, .l5392
	ld a, b
	and a, a
	jr z, .l53bb
.l5392:
	ld hl, wStripPending
	set 0, [hl]
	ld hl, wBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wLastBlockScrollX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wLastBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	dec de
	ld hl, $0014
	add hl, bc
	ld b, h
	ld c, l
IF !_JP
	jp FetchMapColumn
ELIF _JP
	jp Jump_00_3cd8_jp
ENDC
.l53b3:
	and a, a
	jr nz, .l53bb
	ld a, b
	cp a, $ff
	jr z, .l5392
.l53bb:
	ld hl, wStripPending
	set 1, [hl]
	ld hl, wBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wLastBlockScrollX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wLastBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	dec de
	dec bc
IF !_JP
	jp FetchMapColumn
ELIF _JP
	jp Jump_00_3cd8_jp
ENDC
.l53d7:
	ld a, [wDE8B]
	ld b, a
	ld a, [wDE87]
	cp a, b
	ret z
	jr c, .l540b
	cp a, $ff
	jr nz, .l53ea
	ld a, b
	and a, a
	jr z, .l5413
.l53ea:
	ld hl, wStripPending
	set 0, [hl]
	ld hl, wLastBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wLastBlockScrollY
	ld a, d
	ld [hl+], a
	ld [hl], e
	dec bc
	ld hl, $0010
	add hl, de
	ld d, h
	ld e, l
IF !_JP
	jp FetchMapRow
ELIF _JP
	jp Jump_00_3ce2_jp
ENDC
.l540b:
	and a, a
	jr nz, .l5413
	ld a, b
	cp a, $ff
	jr z, .l53ea
.l5413:
	ld hl, wStripPending
	set 1, [hl]
	ld hl, wLastBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wLastBlockScrollY
	ld a, d
	ld [hl+], a
	ld [hl], e
	dec bc
	dec de
IF !_JP
	jp FetchMapRow
ELIF _JP
	jp Jump_00_3ce2_jp
ENDC

; follows the player with look-ahead, at most 4-5 px per frame, clamped to the map
UpdateCamera:
	ld a, [wPlayerLeaving]
	and a, a
	jr z, .l543d
	xor a, a
	ld [wCameraStepX], a
	ld [wCameraStepY], a
	ret
.l543d:
	ld hl, wPlayerContact
	bit 0, [hl]
	jr z, .l544d
	ld a, [wPlatformTimer]
	and a, a
	jr nz, .l544d
	xor a, a
	ldh [hOnRopeOrPlatform], a
.l544d:
	ld l, $05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	push bc
	ld e, $b0
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $0e
	jp z, .l54ef
	cp a, $20
	jp z, .l54ef
	ld a, [wCameraLookahead]
	ld b, a
	ld l, $09
	bit 0, [hl]
	ld a, $50
	jr z, .l5473
	ld a, $b0
.l5473:
	ld l, $15
	bit 2, [hl]
	jr nz, .l5481
	ld l, $12
	bit 2, [hl]
	jr z, .l5481
	cpl
	inc a
.l5481:
	add a, $0a
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l548d
	sub a, b
	jr .l54a0
.l548d:
	sub a, b
	bit 7, b
	jr nz, .l549a
	bit 7, a
	jr nz, .l54a0
	ld a, $80
	jr .l54a0
.l549a:
	bit 7, a
	jr z, .l54a0
	ld a, $7f
.l54a0:
	and a, a
	jr z, .l54bf
	sra a
	sra a
	sra a
	jr nz, .l54ad
	ld a, $01
.l54ad:
	bit 7, a
	jr nz, .l54b9
	cp a, $03
	jr c, .l54bf
	ld a, $02
	jr .l54bf
.l54b9:
	cp a, $fd
	jr nc, .l54bf
	ld a, $fe
.l54bf:
	add a, b
	ld [wCameraLookahead], a
	sra a
	sra a
	sub a, $50
	push af
	ld d, $00
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l54dc
	dec d
	cp a, $d8
	jr nc, .l54e2
	ld a, $d8
	jr .l54e2
.l54dc:
	cp a, $28
	jr c, .l54e2
	ld a, $28
.l54e2:
	ld e, a
	pop af
	ld h, $00
	bit 7, a
	jr z, .l54eb
	dec h
.l54eb:
	ld l, a
	add hl, de
	jr .l54f7
.l54ef:
	ld l, e
	ld h, $00
	bit 7, l
	jr z, .l54f7
	dec h
.l54f7:
	pop bc
	add hl, bc
	push hl
	ld a, $00
	ld hl, wPlayerPhysics
	bit 3, [hl]
	jr nz, .l5562
	bit 2, [hl]
	jr z, .l550a
	xor a, a
	jr .l5562
.l550a:
	ld l, $00
	ld a, [hl]
	cp a, $03
	jr z, .l552d
	cp a, $04
	jr z, .l5526
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $2d
	jr z, .l5526
	cp a, $23
	jr c, .l553a
	cp a, $2b
	jr nc, .l553a
.l5526:
	ld l, $1b
	ld a, $0f
	ld [hl], a
	jr .l5554
.l552d:
	ldh a, [hFFA6]
	cp a, $23
	jr nz, .l5526
	ld l, $1b
	ld a, $2d
	ld [hl], a
	jr .l5554
.l553a:
	ld l, $1b
	cp a, $17
	jr nz, .l5545
	ld a, $17
	ld [hl], a
	jr .l5554
.l5545:
	cp a, $20
	jr nz, .l554e
	ld a, $32
	ld [hl], a
	jr .l5554
.l554e:
	cp a, $0e
	ld a, $00
	jr z, .l5562
.l5554:
	ld l, $1b
	ld a, [hl]
	cp a, $46
	jr c, .l5562
	ld a, [wDE94]
	and a, a
	jr z, .l5562
	dec a
.l5562:
	ld [wDE94], a
	ld l, $07
	ld d, [hl]
	inc l
	ld e, [hl]
	ld l, a
	ld h, $00
	bit 7, l
	jr z, .l5572
	dec h
.l5572:
	add hl, de
IF !_JP
	ld bc, hFFAB
ELIF _JP
	ld bc, hFFAC
ENDC
	add hl, bc
	pop bc
	push hl
	ld h, b
	ld l, c
	ld a, [wScrollX]
	ld b, a
	ld a, [wDE81]
	ld c, a
	ld d, b
	ld e, c
	dec de
	ld a, d
	cpl
	ld d, a
	ld a, e
	cpl
	ld e, a
	add hl, de
	sra h
	rr l
	sra h
	rr l
	sra h
	rr l
	bit 7, l
	jr nz, .l55a6
	ld a, l
	cp a, $05
	jr c, .l55ad
	ld l, $04
	jr .l55ad
.l55a6:
	ld a, l
	add a, $04
	jr c, .l55ad
	ld l, $fc
.l55ad:
	ld a, l
	ld [wCameraStepX], a
	add hl, bc
	ld b, $00
	ld a, [wLevelWidth]
	sub a, $05
	call ClampCameraAxis
	and a, a
	jr z, .l55c3
	xor a, a
	ld [wCameraStepX], a
.l55c3:
	ld a, h
	ld [wScrollX], a
	ld a, l
	ld [wDE81], a
	ld bc, $0030
	dec hl
	ld a, h
	cpl
	ld h, a
	ld a, l
	cpl
	ld l, a
	add hl, bc
	ld a, h
	ld [wScreenOffsetX], a
	ld a, l
	ld [wDE90], a
	ld hl, hFFFA
	ld a, [hl]
	and a, a
	jr z, .l55e6
	dec [hl]
.l55e6:
	pop hl
	ldh a, [hOnRopeOrPlatform]
	and a, a
	jr z, .l5611
	ld a, [wLevelProperties]
	bit 5, a
	jr z, .l5611
	ld a, [wDF13]
	and a, $7f
	cp a, $05
	jr z, .l5600
	cp a, $1c
	jr nz, .l5605
.l5600:
	ld a, $0b
	ldh [hFFFA], a
	ret
.l5605:
	cp a, $06
	jr z, .l560d
	cp a, $1d
	jr nz, .l5611
.l560d:
	ldh a, [hFFFA]
	and a, a
	ret nz
.l5611:
	ld a, [wScrollY]
	ld b, a
	ld a, [wDE83]
	ld c, a
	ld d, b
	ld e, c
	dec de
	ld a, d
	cpl
	ld d, a
	ld a, e
	cpl
	ld e, a
	add hl, de
	sra h
	rr l
	sra h
	rr l
	sra h
	rr l
	bit 7, l
	jr nz, .l563c
	ld a, l
	cp a, $05
	jr c, .l5643
	ld l, $04
	jr .l5643
.l563c:
	ld a, l
	add a, $04
	jr c, .l5643
	ld l, $fc
.l5643:
	ld a, l
	ld [wCameraStepY], a
	add hl, bc
	ld b, $00
	ld a, [wLevelHeight]
	sub a, $04
	call ClampCameraAxis
	and a, a
	jr z, .l5659
	xor a, a
	ld [wCameraStepY], a
.l5659:
	ld a, h
	ld [wScrollY], a
	ld a, l
	ld [wDE83], a
	ld bc, $0030
	dec hl
	ld a, h
	cpl
	ld h, a
	ld a, l
	cpl
	ld l, a
	add hl, bc
	ld a, h
	ld [wScreenOffsetY], a
	ld a, l
	ld [wDE92], a
	ret

; clamps hl to the range 0..-(blocks*32); a=1 if clamped
ClampCameraAxis:
	push bc
	push hl
	call BlocksToNegPixels
	add hl, bc
	pop hl
	jr nc, .l5688
	ld a, b
	cpl
	ld h, a
	ld a, c
	cpl
	ld l, a
	ld a, $01
	pop bc
	ret
.l5688:
	pop bc
	ld a, b
	add a, $01
	push hl
	call BlocksToNegPixels
	add hl, bc
	pop hl
	ld a, $00
	ret c
	ld a, b
	cpl
	ld h, a
	ld a, c
	cpl
	ld l, a
	ld a, $01
	ret

; bc = -(a*32) helper for the map limits
BlocksToNegPixels:
	swap a
	ld b, a
	and a, $f0
	cpl
	ld c, a
	ld a, b
	and a, $0f
	cpl
	ld b, a
	sla c
	rl b
	ld a, c
	add a, $01
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	ret

; 60 frames per second into H:M:S BCD; Time Attack stops at 9:59
UpdateGameTimer:
	ld a, [wLevelEndTimer]
	and a, a
	ret nz
	ld hl, wClockFrames
	ld a, [hl]
	inc a
	cp a, $3c
	jr nc, .l56c7
	ld [hl], a
	ret
.l56c7:
	xor a, a
	ld [hl], a
	ldh a, [hTimeAttack]
	and a, a
	jr z, .l56de
	ldh a, [hFFB1]
	cp a, $09
	jr nz, .l56de
	ldh a, [hFFB2]
	cp a, $59
	jr nz, .l56de
	ld a, $3b
	ld [hl], a
	ret
.l56de:
	ld hl, hFFB2
	ld a, [hl]
	add a, $01
	daa
	cp a, $60
	jr nc, .l56eb
	ld [hl], a
	ret
.l56eb:
	xor a, a
	ld [hl-], a
	ld a, [hl]
	add a, $01
	daa
	cp a, $60
	jr nc, .l56f7
	ld [hl], a
	ret
.l56f7:
	xor a, a
	ld [hl-], a
	ld a, [hl]
	cp a, $99
	ret z
	add a, $01
	daa
	ld [hl], a
	ret

; does nothing unless the current file unlocked it; runs the course menu until RE-ENTER GAME is chosen
TimeAttackMenu:
	ld a, $31
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	ld a, [hl]
	ld [wLevelWind], a
	ldh [hTimeAttack], a
	xor a, a
	ld [$0000], a
	ldh a, [hTimeAttack]
	and a, a
	ret z
	xor a, a
	ldh [hShopNoSkip], a
	ld [wTimeAttackAllBeaten], a
	dec a
	ld [wScrollX], a
	ld [wDE81], a
	ld [wScrollY], a
	call ValidateTimeAttackSave

; rebuilds the menu screen after each run
TimeAttackMenuInit:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hDemoActive], a
	ldh [hFFDF], a
	ld [wShopDone], a
	ld a, $ff
	ld [wDEA1], a
	ld a, $01
	ldh [hFFAC], a
	inc a
	ldh [hFFAA], a
	ld de, $9000
IF _US || _PROTO
	ld hl, TimeAttackMenuTiles
ELIF _REVA || _JPPROTO || _JP
	ld hl, TimeAttackScreen_Tiles
ENDC
	ld a, $1c
	call DecompressTiles
	call ClearTilemaps
	ld hl, wC000
	ld d, $14
	call ClearMemory8
	ld bc, TimeAttackMenuTilemap
	ld hl, $9800
	ld a, $1b
	call DecompressTilemap
	ld hl, $8a00
	call LoadLetterTiles
	ld hl, $8ba0
	call LoadDigitTiles
	ld hl, $8c40
	call LoadPunctuationTiles
IF _JPPROTO
	ld hl, $64cb
	ld de, $9300
	ld bc, $9862
	ld a, $02
	ld [wTemp], a
	call Func_00_0513_JPProto
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, $5615
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $56fb
	call Func_00_3b9d_JP
	ld hl, $64e4
	ld de, $9300
	ld bc, $9862
	ld a, $02
	ld [wTemp], a
	call Func_00_0513_JPProto
ENDC
	call SetSgbMenu
IF _ENGLISH
	call DrawTimeAttackMenu
ELIF _JAPANESE
	call Func_05_58a3
ENDC
	call BeginTimeAttack
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
IF !_JP
	call EnableLCD
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $02
	call PlayMusic

; waits for a selection
TimeAttackMenuLoop:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call UpdateSound
	call TimeAttackMenuInput
	call hFF80
IF !_JP
	ld b, $24
	call SetOBP0
ENDC
	ld a, [wShopDone]
	and a, a
	jp z, TimeAttackMenuLoop
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
IF _JP
	ld a, $00
	call PlayMusic
ENDC
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
IF !_JP
	call FadeToWhite
ENDC
	ld a, $ff
	ldh [hCheckpointLevel], a
	ld [wExitCode], a
IF !_JP
	xor a, a
	call DisableLCD
ELIF _JP
	call UnusedLcdOff
ENDC
	ldh a, [hShopNoSkip]
	cp a, $0c
	jr nz, TimeAttackPlayCourse
	ld c, $06
	ldh a, [hSaveFileOffset]
	add a, c
	ld c, a
	ld b, $00
	ld hl, sA000
	add hl, bc
	ld bc, hFFB0
	ld e, $03
	ld a, $0a
	ld [$0000], a
.l57f8:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec e
	jp nz, .l57f8
	xor a, a
	ld [$0000], a
	ret
IF !_JP

; plays the course, then shows the congratulations once when all 12 are beaten
TimeAttackPlayCourse:
	call PlayLevel
ELIF _JP

; plays the course, then shows the congratulations once when all 12 are beaten
TimeAttackPlayCourse:
	call Func_00_0237
ENDC
	ld a, [wTimeAttackAllBeaten]
	and a, a
	jr z, .l5810
	call TimeAttackCompleteScreen
.l5810:
	jp TimeAttackMenuInit

; moves the cursor over 13 lines and picks the level id
TimeAttackMenuInput:
	ldh a, [hShopNoSkip]
	ld hl, wDEA2
	bit 7, [hl]
	jr z, .l5822
	inc a
	cp a, $0d
	jr nz, .l5822
	xor a, a
.l5822:
	bit 6, [hl]
	jr z, .l582d
	dec a
	cp a, $ff
	jr nz, .l582d
	ld a, $0c
.l582d:
	ld [wTemp], a
	ld b, $90
	call WaitForScanline
	ldh a, [hShopNoSkip]
	call TimeAttackCursorAddr
	xor a, a
	ld [hl], a
	ld a, [wTemp]
	ldh [hShopNoSkip], a
	call TimeAttackCursorAddr
	ld a, $d0
	ld [hl], a
	ld a, [wDEA2]
	and a, $03
	ret z
	ld [wShopDone], a
	ld hl, TimeAttackLevels
	ld b, $00
	ldh a, [hShopNoSkip]
	cp a, $0d
	jr nz, .l585e
	ld a, $ff
	ret
.l585e:
	ld c, a
	add hl, bc
	ld a, [hl]
	ldh [hFFA6], a
	ret

; hl = $9861 + a*32
TimeAttackCursorAddr:
	swap a
	ld b, $00
	sla a
	ld c, a
	ld a, b
	adc a, $00
	ld b, a
	ld hl, $9861
	add hl, bc
	ret

; level id for each course line
TimeAttackLevels:
	db $0d, $04, $0a, $07, $00, $11, $14, $1f, $17, $18, $1c, $23
IF _ENGLISH

; course names, best times, last time and beaten marks
DrawTimeAttackMenu:
	ld d, $0f
	ld hl, $9862
	ld bc, TimeAttackMenuText
.l5888:
	ld a, [bc]
	inc bc
	cp a, $ff
	jp z, .l5895
	add a, $5f
	ld [hl+], a
	jp .l5888
.l5895:
	ld a, l
	and a, $e0
	add a, $22
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec d
	jp nz, .l5888
ENDC

Func_05_58a3:
	ld a, $00
	call GetTimeAttackSaveBC
	ld hl, $986c
	ld d, $0c
.l58ad:
	ld a, $0a
	ld [$0000], a
	ld a, [bc]
	ld [wTemp], a
	xor a, a
	ld [$0000], a
	ld a, [wTemp]
	and a, $0f
	add a, $ba
	ld [hl+], a
	inc bc
	ld a, $cb
	ld [hl+], a
	call DrawSramBcdByte
	ld a, $c9
	ld [hl+], a
	call DrawSramBcdByte
	ld a, l
	and a, $e0
	add a, $2c
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec d
	jp nz, .l58ad
IF _ENGLISH
	ld hl, $9a2c
	ld bc, wScrollX
	ld a, [bc]
	inc bc
	bit 7, a
	jr nz, .l5902
	and a, $0f
	add a, $ba
	ld [hl+], a
	ld a, $cb
	ld [hl+], a
	ld a, [bc]
	ld [wTemp], a
	call DrawBcdByte
	ld a, $c9
	ld [hl+], a
	ld a, [bc]
	ld [wTemp], a
	call DrawBcdByte
ENDC
.l5902:
	ld a, $24
	call GetTimeAttackSaveBC
	ld hl, $986a
	ld d, $0c
.l590c:
	ld a, $0a
	ld [$0000], a
	ld a, [bc]
	ld [wTemp], a
	xor a, a
	ld [$0000], a
	ld a, [wTemp]
	bit 0, a
	jr z, .l5923
	ld a, $c5
	ld [hl], a
.l5923:
	inc bc
	ld a, l
	add a, $20
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec d
	jp nz, .l590c
	ret

; reads one BCD byte at [bc] in SRAM and draws it
DrawSramBcdByte:
	ld a, $0a
	ld [$0000], a
	ld a, [bc]
	ld [wTemp], a
	xor a, a
	ld [$0000], a

; draws wTemp0 as two digit tiles
DrawBcdByte:
	ld a, [wTemp]
	push af
	swap a
	and a, $0f
	add a, $ba
	ld [hl+], a
	pop af
	and a, $0f
	add a, $ba
	ld [hl+], a
	inc bc
	ret
IF _ENGLISH

; 15 $FF-terminated lines, tile = character + $5F ($A1 blank, $6B hyphen): 12 course names, RE-ENTER GAME, empty, LAST TIME
TimeAttackMenuText:
	db "STILT", $ff
	db "MILL", $ff
	db "SNOW", $ff
	db "RIVER", $ff
	db "CORAL", $ff
	db "TREE", $ff
	db "CLIFF", $ff
	db "MACHINE", $ff
	db "FALLS", $ff
	db "CAVE", $ff
	db "JUNGLE", $ff
	db "TUBE", $ff
	db $a1, $52, $45, $6b, $45, $4e, $54, $45, $52, $a1, $47, $41, $4d, $45, $ff
	db $ff, $4c, $41, $53, $54, $a1, $54, $49, $4d, $45, $a1, $6b, $6c, $6b, $6b, $6a
	db $6b, $6b, $ff
ENDC

; saves the play clock in wSavedClock and clears it
BeginTimeAttack:
	ld a, $01
	ldh [hTimeAttack], a
	ldh [hFFAD], a
	ld [wPartnerIconDirty], a
	ld e, $03
	ld hl, hFFB0
	ld bc, wSavedClock
.l59ca:
	ld a, [hl]
	ld [bc], a
	inc bc
	xor a, a
	ld [hl+], a
	dec e
	jp nz, .l59ca
IF _US || _REVA
	ret

; checks the Time Attack block of all three files
ValidateTimeAttackSaves:
	ld hl, wTimeAttackSavePtr
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	push de

Func_05_59db:
	ld bc, sA350
	call SetTimeAttackSavePtr
	call ValidateTimeAttackSave
	ld bc, sA383
	call SetTimeAttackSavePtr
	call ValidateTimeAttackSave
	ld bc, sA3B6
	call SetTimeAttackSavePtr
	call ValidateTimeAttackSave
	pop bc

; stores bc in wTimeAttackSavePtr
SetTimeAttackSavePtr:
	ld hl, wTimeAttackSavePtr
	ld [hl], b
	inc l
	ld [hl], c
ELIF _PROTO
	ret

Func_05_59db:
	ld bc, sA350
	call SetTimeAttackSavePtr
	call ValidateTimeAttackSave
	ld bc, sA383
	call SetTimeAttackSavePtr
	call ValidateTimeAttackSave
	ld bc, sA3B6
	call SetTimeAttackSavePtr
	call ValidateTimeAttackSave
	ret

; stores bc in wTimeAttackSavePtr
SetTimeAttackSavePtr:
	ld hl, wTimeAttackSavePtr
	ld [hl], b
	inc l
	ld [hl], c
ENDC
	ret

; on a checksum mismatch installs the default times and clears flags
ValidateTimeAttackSave:
	call CalcTimeAttackChecksum
	ld a, $32
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, b
	cp a, c
	ret z
	ld a, $00
	call GetTimeAttackSaveHL
	ld e, $24
	ld bc, TimeAttackDefaultTimes
	ld a, $0a
	ld [$0000], a
.l5a22:
	ld a, [bc]
	ld [hl+], a
	inc bc
	dec e
	jr nz, .l5a22
	ld e, $0e
	xor a, a
.l5a2b:
	ld [hl+], a
	dec e
	jr nz, .l5a2b
	xor a, a
	ld [$0000], a

; recomputes and stores byte $32
SaveTimeAttackChecksum:
	call CalcTimeAttackChecksum
	ld a, $32
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ret

; 12 x (minutes, seconds, hundredths) BCD
TimeAttackDefaultTimes:
	db $00, $48, $00, $01, $30, $00, $00, $53, $00, $00, $55, $00, $01, $20, $00, $01
	db $22, $00, $01, $20, $00, $01, $40, $00, $02, $00, $00, $01, $45, $00, $00, $58
IF !_PROTO
	db $00, $00, $46, $00
ELIF _PROTO
	db $00, $00, $45, $00
ENDC

; c = $57 - sum of the first 50 bytes
CalcTimeAttackChecksum:
	ld e, $32
	ld a, $00
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	xor a, a
.l5a77:
	add a, [hl]
	inc hl
	dec e
	jp nz, .l5a77
	cpl
	inc a
IF !_PROTO
	add a, $57
ELIF _PROTO
	add a, $4f
ENDC
	ld c, a
	xor a, a
	ld [$0000], a
	ret
IF _ENGLISH

; sets byte $31 of the file's Time Attack block and fixes the checksum
UnlockTimeAttack:
	ld a, $31
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call CalcTimeAttackChecksum
	ld a, $32
	call GetTimeAttackSaveHL
	ld a, $0a
	ld [$0000], a
ELIF _JAPANESE

Func_05_61c9_JPProto:
	ld hl, wTimeAttackSavePtr
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	push de
	ld bc, sA350
	call Func_05_61ec_JPProto
	call ValidateTimeAttackSave
	ld bc, sA383
	call Func_05_61ec_JPProto
	call ValidateTimeAttackSave
	ld bc, sA3B6
	call Func_05_61ec_JPProto
	call ValidateTimeAttackSave
	pop bc

Func_05_61ec_JPProto:
	ld hl, wTimeAttackSavePtr
	ld [hl], b
	inc l
ENDC
	ld [hl], c
IF _ENGLISH
	xor a, a
	ld [$0000], a
ENDC
	ret

; stores a new best time, marks the course beaten and swaps the play clock back
SaveTimeAttackResult:
	ldh a, [hTimeAttack]
	and a, a
	ret z
	ld a, $ff
	ld [wScrollX], a
	ld a, [wStageCleared]
	and a, a
	jp z, SwapPlayClock
	ldh a, [hFFB2]
	ld [wDE81], a
	ld a, [wClockFrames]
	ld e, a
	ld d, $00
	ld hl, FramesToHundredths
	add hl, de
	ld a, [hl]
	ld [wScrollY], a
	ldh a, [hShopNoSkip]
	ld b, a
	sla a
	add a, b
	ld c, a
	ld b, $00
	ld a, $00
	call GetTimeAttackSaveHL
	add hl, bc
	push hl
	ld a, $0a
	ld [$0000], a
	ld c, [hl]
	xor a, a
	ld [$0000], a
	ldh a, [hFFB1]
	ld [wScrollX], a
	cp a, c
	jp z, .l5af6
	jp nc, Jump_05_5b71
	jp StoreTimeAttackRecord
.l5af6:
	inc hl
	ld a, $0a
	ld [$0000], a
	ld c, [hl]
	xor a, a
	ld [$0000], a
	ldh a, [hFFB2]
	ld [wDE81], a
	cp a, c
	jp z, .l5b10
	jp nc, Jump_05_5b71
	jp StoreTimeAttackRecord
.l5b10:
	inc hl
	ld a, $0a
	ld [$0000], a
	ld c, [hl]
	xor a, a
	ld [$0000], a
IF _US || _PROTO
	ld a, [wClockFrames]
ELIF _REVA || _JPPROTO || _JP
	ld a, [wScrollY]
ENDC
	cp a, c
	jp nc, Jump_05_5b71

; writes the time, counts beaten courses, requests the congratulations at 12
StoreTimeAttackRecord:
	pop hl
	ld bc, hFFB1
	ld a, $0a
	ld [$0000], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	ld a, [wClockFrames]
	ld e, a
	ld d, $00
	push hl
	ld hl, FramesToHundredths
	add hl, de
	ld a, [hl]
	pop hl
	ld [hl], a
	ldh a, [hShopNoSkip]
	ld c, a
	ld b, $00
	ld a, $24
	call GetTimeAttackSaveHL
	push hl
	add hl, bc
	set 0, [hl]
	pop hl
	ld d, $0c
	ld e, $00
.l5b51:
	bit 0, [hl]
	jr z, .l5b56
	inc e
.l5b56:
	inc hl
	dec d
	jr nz, .l5b51
	ld a, e
	cp a, $0c
	jr nz, .l5b68
	ld a, [hl]
	cp a, e
	jr z, .l5b68
	ld a, $01
	ld [wTimeAttackAllBeaten], a
.l5b68:
	ld [hl], e
	xor a, a
	ld [$0000], a
	call SaveTimeAttackChecksum
	push hl

Jump_05_5b71:
	pop hl

; exchanges the H:M:S clock with wSavedClock
SwapPlayClock:
	ld e, $03
	ld hl, hFFB0
	ld bc, wSavedClock
.l5b7a:
	ld d, [hl]
	ld a, [bc]
	ld [hl+], a
	ld a, d
	ld [bc], a
	inc bc
	dec e
	jp nz, .l5b7a
	ret

; hl = Time Attack save block + a
GetTimeAttackSaveHL:
	push bc
	push de
	ld c, a
	ld b, $00
	ld hl, wTimeAttackSavePtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	pop de
	pop bc
	ret

; bc = Time Attack save block + a
GetTimeAttackSaveBC:
	push hl
	push de
	ld c, a
	ld b, $00
	ld hl, wTimeAttackSavePtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	pop de
	pop hl
	ret

; congratulations picture, waits for A, B or Start
TimeAttackCompleteScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ld [wTimeAttackAllBeaten], a
	ldh [rSCY], a
	ldh [rSCX], a
	ldh [hDemoActive], a
	ldh [hFFDF], a
	ld de, $9000
	ld hl, TrophyTiles
	ld a, $1c
	call DecompressTiles
	call ClearTilemaps
	ld a, $1b
IF _US
	ld bc, Anim_05_7a84
ELIF _REVA
	ld bc, Anim_05_7a8d
ELIF _PROTO
	ld bc, $7a84
ELIF _JAPANESE
	ld bc, $7a8c
ENDC
	ld hl, $9824
	call DecompressTilemap
IF _ENGLISH
	ld hl, $8a00
	call LoadLetterTiles
	ld hl, $8ba0
	call LoadDigitTiles
	ld hl, $8c40
	call LoadPunctuationTiles
	ld c, $a0
	ld hl, $99e0
	ld de, Text_Congratulations
	call ConvertText
	ld c, $a0
	ld hl, $9a00
	ld de, Text_GameCompleted
	call ConvertText
ELIF _JPPROTO
	ld hl, $64aa
	ld de, $9600
	ld bc, $99e2
	ld a, $02
	ld [wTemp], a
	call Func_00_0513_JPProto
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, $5470
	ld hl, $9824
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $567b
	call Func_00_3b9d_JP
	ld hl, $64c3
	ld de, $9600
	ld bc, $99e2
	ld a, $02
	ld [wTemp], a
	call Func_00_0513_JPProto
ENDC
	call SetupMenuScreen
	call BlankPalettes
	ld a, $f0
	ld [wInBonusStage], a
IF !_JP
	call EnableLCD
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $1d
	call PlayMusic
.l5c0c:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call UpdateSound
	ld b, $90
	call WaitForScanline
	ld hl, wTemp2
	inc [hl]
	ld a, [hl]
	and a, $03
	jr nz, .l5c36
	ld hl, wTemp
	ld a, [hl]
	cp a, $03
	jr nc, .l5c31
	inc [hl]
.l5c31:
	ld c, a
	ld b, $00
	add hl, bc
	ld b, [hl]
.l5c36:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l5c0c
IF !_JP
	call FadeToWhite
ELIF _JP
	call Func_00_3800_JP
ENDC
	call SilenceSound
IF _US || _REVA
	xor a, a
	jp DisableLCD

; "  CONGRATULATIONS,"
Text_Congratulations:
	db "  CONGRATULATION"
	db $53, $2c, $ff

; "  GAME COMPLETED!"
Text_GameCompleted:
	db "  GAME COMPLETED"
	db $21, $ff
ELIF _PROTO
	xor a, a
	jp DisableLCD

; "  CONGRATULATIONS,"
Text_Congratulations:
	db "  CONGRATULATION"
	db $53, $2c, $ff

; "  GAME COMPLETED!"
Text_GameCompleted:
	db "  GAME COMPLETED"
	db $20, $21, $ff
ELIF _JPPROTO
	xor a, a
	jp DisableLCD
ELIF _JP
	jp UnusedLcdOff
ENDC

; B as Squitter spawns object $1E every $22 frames
HandleSquitterWebShot:
	ld hl, wShopDone
	ld a, [hl]
	and a, a
	jr z, .l5c75
	dec [hl]
	ret
.l5c75:
	ld a, [wForwardInputPressed]
	bit 1, a
	ret z
	ld hl, wDF00
	ld a, [hl]
	cp a, $05
	ret nz
	ld a, $22
	ld [wShopDone], a
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $09
	ret nc
	ld l, $28
	ld a, [hl]
	inc a
	ret nz
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
IF !_JP
	ld de, hTimeAttack
ELIF _JP
	ld de, hShopNoSkip
ENDC
	add hl, de
	ld d, h
	ld e, l
	ld h, b
	ld l, c
	ld bc, $0006
	ld a, [wPlayerFacing]
	bit 0, a
	jr z, .l5cb3
IF !_JP
	ld bc, hFFFA
ELIF _JP
	ld bc, hTimeAttack
ENDC
.l5cb3:
	add hl, bc
	ld b, h
	ld c, l
	ld a, $1e
	call SpawnObject
	ret

; sets wPlayerSubmerged and switches a Kong to swimming
CheckPlayerInWater:
	ld a, [wWaterRow]
	inc a
	ret z
	ld hl, wWaterLine
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wDF07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
IF !_JP
	ld de, hShopNoSkip
ELIF _JP
	ld de, hFFFC_JP
ENDC
	add hl, de
	add hl, bc
	bit 7, h
	ld a, $00
	jr nz, .l5d12
	ld hl, wDF00
	ld a, [hl]
	cp a, $04
	jr z, .l5d10
	and a, $fe
	ret nz
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $23
	jr nc, .l5d10
	cp a, $14
	jr z, .l5d10
	cp a, $17
	jr z, .l5d10
	cp a, $18
	jr z, .l5d10
	ld a, $a3
	ld [hl], a
	ld l, $11
	xor a, a
	ld [hl], a
	ld l, $25
	ld [hl], a
	ld l, $05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $13
	call SpawnObject
.l5d10:
	ld a, $01
.l5d12:
	ld [wPlayerSubmerged], a
	ret

; 20-card pairs game; hWorld sets the speed
CardMatchGame:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ld [wDE92], a
	ld [wCameraLookahead], a
	call ClearTilemaps
	call ClearOamBuffer
	ld d, $04
	ld hl, $9a40
	call ClearMemory8
	ld de, $9000
IF !_JP
	ld hl, MatchingGameTiles
ELIF _JP
	ld hl, CopyrightScreenTiles
ENDC
	ld a, $14
	call DecompressTiles
	ld a, $14
IF _US || _REVA
	ld bc, Data_05_4b41
ELIF _PROTO
	ld bc, Data_05_4b41_Proto
ELIF _JPPROTO
	ld bc, $4b41
ELIF _JP
	ld bc, Data_05_47f8_JP
ENDC
	ld hl, $9800
	call DecompressTilemap
	ld de, $80a0
	ld hl, MatchingGameCursorTiles
	ld a, $14
IF !_JP
	call DecompressTiles
ELIF _JP
	call DecompressTiles
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, $75c5
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $5bbb
	call Func_00_3b9d_JP
ENDC
	call hFF80
	call SetSgbMenu
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	call ShuffleCards
	ld b, $00
	call SetHudHeight
	call InitTileTransfers
	call ClearSpriteTileQueue
	ld a, $12
	ld [wC5C2], a
	ldh a, [hFFAE]
	ld c, a
	ld b, $00
	ld hl, CardMatchTickLengths
	add hl, bc
	ld a, [hl]
	ld [wC5E4], a
	xor a, a
	ld [wBossPathPtr], a
	ld [wC5E6], a
	ld [wBossPathNewPoint], a
	ld [wCardGameWon], a
	dec a
	ld [wParticleType], a
	ld [wParticleRise], a
	ld a, $04
	ldh [rSCY], a
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call EnableLCD
ELIF _JP
	call Func_00_37ea_JP
ENDC
	xor a, a
	ld [wDEA1], a
	ld a, $90
	ldh [rWY], a

; main loop of the pairs game
CardMatchLoop:
	ld a, $04
	ldh [rSCX], a
	call ReadJoypad
	call UpdateSound
	call PlayQueuedSfx
	call ClearOamBuffer
	call CardMatchInput
	call HideMismatchedCards
	call UpdateScreenTilesOnly
	call DrawQueuedCard
	call DrawBothFlippedCards
	ld a, [wCardGameWon]
	and a, a
	jr nz, .l5e16
	ld a, [wC5C2]
	and a, a
	jr nz, .l5ddd
	ld a, [wParticleRise]
	and a, a
	jp z, CardMatchExit
	jp .l5e3b
.l5ddd:
	ld a, [wC5E4]
	dec a
	ld [wC5E4], a
	and a, a
	jr nz, .l5e16
	ldh a, [hFFAE]
	ld c, a
	ld b, $00
	ld hl, CardMatchTickLengths
	add hl, bc
	ld a, [hl]
	ld [wC5E4], a
	ld a, [wC5C2]
	dec a
	ld [wC5C2], a
	and a, a
	jr nz, .l5e0d
	ld a, $09
	call PlayMusic
	ld a, $c8
	ld [wParticleRise], a
	ld hl, $9a21
	xor a, a
	ld [hl], a
.l5e0d:
	ld hl, $9a21
	ld b, $00
	ld c, a
	add hl, bc
	xor a, a
	ld [hl], a
.l5e16:
	ld a, [wParticleRise]
	cp a, $3c
	jp z, CardMatchExit
	ld a, [wCardGameWon]
	and a, a
	jp nz, .l5e3b
	call AreAllCardsFaceUp
	cp a, $01
	jr nz, .l5e3b
	ld a, $08
	call PlayMusic
	ld a, $dc
	ld [wParticleRise], a
	ld a, $01
	ld [wCardGameWon], a
.l5e3b:
	call UpdateFadeIn
	ld hl, wDE9E
	inc [hl]
	ld hl, wDE92
	ld a, [hl]
	inc a
	cp a, $3c
	jr nz, .l5e56
	xor a, a
	ld [hl], a
	inc hl
	ld a, [hl]
	add a, $01
	daa
	ld [hl], a
	jp CardMatchLoop
.l5e56:
	ld [hl], a
	jp CardMatchLoop

; screen off and back
CardMatchExit:
	ld hl, rLCDC
	res 0, [hl]
	res 1, [hl]
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
	call SilenceSound
IF !_JP
	xor a, a
	jp DisableLCD
ELIF _JP
	jp UnusedLcdOff
ENDC

; frames per time-bar step for worlds 0-6: FA F0 DC C8 AF AF AF
CardMatchTickLengths:
	db $fa, $f0, $dc, $c8, $af, $af, $af

; A turns a card; the d-pad moves the cursor and wraps
CardMatchInput:
	ld a, [wParticleRise]
	cp a, $ff
	jr z, .l5e83
	dec a
	ld [wParticleRise], a
	ret
.l5e83:
	ld a, [wBossPathPtr]
	ld b, a
	ld a, [wC5E6]
	ld c, a
	ld a, [wDEA2]
	bit 0, a
	jp z, CardMatchMoveCursor
	call GetCardAddr
	bit 7, [hl]
	jp z, CardMatchMoveCursor
	ld [wTemp], a
	ld a, [wBossPathNewPoint]
	and a, a
	jr z, .l5ef6
	ld a, b
	ld [wC5E0], a
	ld a, c
	ld [wC5E1], a
	push bc
	call GetCardAddr
	ld a, [hl]
	and a, $0f
	ld d, a
	ld a, [wC5DE]
	ld b, a
	ld a, [wC5DF]
	ld c, a
	call GetCardAddr
	ld a, [wBossPathNewPoint]
	ld [wParticleType], a
	xor a, a
	ld [wBossPathNewPoint], a
	ld a, [hl]
	and a, $0f
	pop bc
	cp a, d
	jr nz, .l5eea
	push af
	ld hl, wScrollY
	ld a, [wScrollX]
	ld e, a
	inc a
	ld [wScrollX], a
	ld d, $00
	pop af
	add hl, de
	or a, $80
	ld [hl], a
	ld a, $12
	ld [wSfxRequest1], a
	jr .l5f0d
.l5eea:
	ld a, $3b
	ld [wParticleRise], a
	ld a, $1a
	ld [wSfxRequest1], a
	jr .l5f0d
.l5ef6:
	ld a, [wBossPathNewPoint]
	ld [wParticleType], a
	inc a
	ld [wBossPathNewPoint], a
	ld a, b
	ld [wC5DE], a
	ld a, c
	ld [wC5DF], a
	ld a, $07
	ld [wSfxRequest1], a
.l5f0d:
	call FlipCard
	ld a, [wBossPathPtr]
	ld b, a
	ld a, [wC5E6]
	ld c, a

; d-pad handling and cursor sprite
CardMatchMoveCursor:
	ld a, [wDEA2]
	bit 7, a
	jr z, .l5f20
	inc c
.l5f20:
	bit 6, a
	jr z, .l5f25
	dec c
.l5f25:
	bit 5, a
	jr z, .l5f2a
	dec b
.l5f2a:
	bit 4, a
	jr z, .l5f2f
	inc b
.l5f2f:
	ld a, b
	cp a, $ff
	jr nz, .l5f36
	ld a, $04
.l5f36:
	cp a, $05
	jr nz, .l5f3b
	xor a, a
.l5f3b:
	ld b, a
	ld a, c
	cp a, $ff
	jr nz, .l5f43
	ld a, $03
.l5f43:
	cp a, $04
	jr nz, .l5f48
	xor a, a
.l5f48:
	ld c, a
	ld [wC5E6], a
	ld a, b
	ld [wBossPathPtr], a
	swap a
	sla a
	add a, $08
	ld d, a
	ld a, c
	swap a
	sla a
	add a, $08
	ld e, a
IF !_JP
	ld a, $e4
	ldh [rOBP0], a
ENDC
	ld a, [wDE9E]
	and a, $08
	ret nz
IF _JP
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
	ld h, $0a
	ld l, $00
	ld bc, CardCursorOffsets
	ld a, $04
	call DrawMetasprite
	ret

; 4 (X, Y) sprite offsets, the corners of a card
CardCursorOffsets:
	db $00, $00, $00, $18, $20, $e8, $00, $18

; places two of each value 0-9 at random free positions, face down
ShuffleCards:
	ld a, [wDE9E]
	xor a, $37
	ld [wRandomSeed], a
	call SeedRandom
	ld d, $03
	ld hl, wParticles
	call ClearMemory8
	ld d, $02
	ld hl, wScrollX
	call ClearMemory8
	ld a, $ff
.l5f9b:
	inc a
	cp a, $0a
	ret z
	ld e, a
	ld a, $02
.l5fa2:
	and a, a
	jp z, .l5fb1
	push hl
	dec a
	ld d, a
	call PlaceCardRandomly
	pop hl
	ld a, d
	jp .l5fa2
.l5fb1:
	ld a, e
	jr .l5f9b

; e = value
PlaceCardRandomly:
	call Random
	and a, $7f
.l5fb9:
	cp a, $14
	jr c, .l5fc2
	sub a, $14
	jp .l5fb9
.l5fc2:
	ld hl, wParticles
	ld b, $00
	ld c, a
	add hl, bc
	ld a, [hl]
	bit 7, a
	jp nz, PlaceCardRandomly
	ld a, e
	or a, $80
	ld [hl], a
	ret

; b = column, c = row; hl = wCards + c*5 + b
GetCardAddr:
	ld a, c
	add a, a
	add a, a
	add a, c
	add a, b
	ld hl, wParticles
	add a, l
	jp nc, .l5fe1
	inc h
.l5fe1:
	ld l, a
	ret

; a=1 when no card has bit 7 set
AreAllCardsFaceUp:
	ld hl, wParticles
	ld e, $14
	xor a, a
.l5fe9:
	bit 7, [hl]
	ret nz
	inc hl
	dec e
	jr nz, .l5fe9
	inc a
	ret

; after the delay turns both picked cards over again
HideMismatchedCards:
	ld a, [wParticleRise]
	and a, a
	ret nz
	xor a, a
	ld [wParticleType], a
	ld a, [wC5DE]
	ld b, a
	ld a, [wC5DF]
	ld c, a
	call FlipCard
	ld a, $01
	ld [wParticleType], a
	ld a, [wC5E0]
	ld b, a
	ld a, [wC5E1]
	ld c, a

; toggles bit 7 and queues the tilemap redraw
FlipCard:
	call GetCardAddr
	push hl
	ld a, b
	add a, a
	add a, a
	ld b, a
	ld a, c
	swap a
	sla a
	sla a
	ld e, a
	ld d, $00
	ld hl, $9821
	add hl, de
	add hl, de
	ld a, b
	add a, l
	ld l, a
	pop de
	ld a, [de]
	ld c, a
	and a, $7f
	ld b, a
	ld a, c
	cpl
	and a, $80
	add a, b
	ld [de], a
	ld de, CardBackTiles
	bit 7, a
	jp nz, .l604f
	ld de, CardFaceTiles
	ld a, b
	swap a
	srl a
	add a, b
	add a, e
	ld e, a
	jr nc, .l604f
	inc d
.l604f:
	ld a, [wParticleType]
	and a, a
	jr nz, .l6062
	ld bc, wParticleSpawnX
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld hl, wC5E2
	jr .l606d
.l6062:
	ld bc, wOnPlatform
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld hl, wType5ObjectCount
.l606d:
	ld [hl], d
	inc hl
	ld [hl], e
	ret

; draws both queued cards after a mismatch
DrawBothFlippedCards:
	ld a, [wParticleRise]
	and a, a
	ret nz
	xor a, a
	ld [wParticleType], a
	call DrawQueuedCard
	ld a, $01
	ld [wParticleType], a

; copies a 3x3 card into the background map
DrawQueuedCard:
	ld a, [wParticleType]
	bit 7, a
	ret nz
	and a, a
	jr z, .l6096
	ld hl, wType5ObjectCount
	ld d, [hl]
	inc hl
	ld e, [hl]
	ld hl, wOnPlatform
	jr .l609f
.l6096:
	ld hl, wC5E2
	ld d, [hl]
	inc hl
	ld e, [hl]
	ld hl, wParticleSpawnX
.l609f:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, $03
.l60a4:
	ld b, a
	ld a, [de]
	ld [hl+], a
	inc de
	ld a, [de]
	ld [hl+], a
	inc de
	ld a, [de]
	ld [hl+], a
	inc de
	ld a, $1d
	add a, l
	ld l, a
	jr nc, .l60b5
	inc h
.l60b5:
	ld a, b
	dec a
	and a, a
	jr nz, .l60a4
	ld a, $ff
	ld [wParticleType], a
	ret

; 3x3 tile numbers of a face-down card
CardBackTiles:
	db $09, $0a, $0b, $0d, $0e, $0f, $10, $11, $12

; 10 cards of 3x3 tile numbers ($19-$72)
CardFaceTiles:
	db $19, $1a, $1b, $1c, $1d, $1e, $1f, $20, $21, $22, $23, $24, $25, $26, $27, $28
	db $29, $2a, $2b, $2c, $2d, $2e, $2f, $30, $31, $32, $33, $34, $35, $36, $37, $38
	db "9:;<=>?@ABCDEFGH"
	db "IJKLMNOPQRSTUVWX"
	db $59, $5a, $5b, $5c, $5d, $5e, $5f, $60, $61, $62, $63, $64, $65, $66, $67, $68
	db $69, $6a, $6b, $6c, $6d, $6e, $6f, $70, $71, $72

; company screens and copyright text for $B4 frames
CopyrightScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
IF _ENGLISH
	ld [wLevelProperties], a
	ld de, $9000
	ld hl, CopyrightScreenTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld a, $14
	ld bc, $4476
	ld hl, $9800
	call DecompressTilemap
	ld hl, $8a00
	call LoadLetterTiles
	ld hl, $8ba0
	call LoadDigitTiles
	ld hl, $8c40
	call LoadPunctuationTiles
	ld hl, $8bd0
	ld bc, CopyrightGlyphTiles
	ld e, $20
.l6165:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l6165
	ld c, $a0
	ld de, Text_Copyright1
	ld hl, $9980
	call ConvertText
	ld c, $a0
	ld de, Text_Copyright2
	ld hl, $99a0
	call ConvertText
	call SetSgbScreen3
	call BlankPalettes
	call EnableLCD
	ld a, $b4
	ld [wTemp], a
	ld a, $00
	call PlayMusic
.l6194:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call UpdateSound
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr nz, .l6194
	call SilenceSound
	call FadeToWhite
	xor a, a
	jp DisableLCD

; " DONKEY KONG LAND34]" in font codes
Text_Copyright1:
	db " DONKEY KONG LAN"
	db $44, $33, $34, $5d, $ff

; "@1995-1997  NINTENDO" in font codes
Text_Copyright2:
	db $40, $31, $39, $39, $35, $2d, $31, $39, $39, $37, $20, $20, $4e, $49, $4e, $54
	db "ENDO", $ff

; two 2bpp tiles copied to $8BD0
CopyrightGlyphTiles:
	db $1f, $1f, $09, $0f, $09, $0d, $09, $0d, $09, $0d, $09, $0d, $1f, $1f, $00, $0f
	db $f0, $f0, $20, $f8, $20, $b0, $20, $b0, $20, $b0, $20, $b0, $f0, $f0, $00, $f8

; FIND THE TOKEN / COLLECT THE STARS / BASH THE BADDIES by stage type; warps return at once
BonusStageIntroScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
ELIF _JPPROTO
	ld [wLevelProperties], a
	ld de, $9000
	ld hl, CopyrightScreenTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld a, $14
	ld bc, Data_05_4476_JPProto
	ld hl, $9800
	call DecompressTilemap
	ld hl, $8a00
	call LoadLetterTiles
	ld hl, $8ba0
	call LoadDigitTiles
	ld hl, $8c40
	call LoadPunctuationTiles
	ld hl, $8bd0
	ld bc, CopyrightGlyphTiles
	ld e, $20
.l6165:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l6165
	ld c, $a0
	ld de, Text_Copyright1
	ld hl, $9980
	call ConvertText
	ld c, $a0
	ld de, Text_Copyright2
	ld hl, $99a0
	call ConvertText
	call SetSgbScreen3
	call BlankPalettes
	call EnableLCD
	ld a, $b4
	ld [wTemp], a
	ld a, $00
	call PlayMusic
.l6194:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call UpdateSound
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr nz, .l6194
	call SilenceSound
	call FadeToWhite
	xor a, a
	jp DisableLCD

; " DONKEY KONG LAND34]" in font codes
Text_Copyright1:
	db " DONKEY KONG LAN"
	db $44, $20, $32, $5d, $ff

; "@1995-1997  NINTENDO" in font codes
Text_Copyright2:
	db $40, $31, $39, $39, $35, $2d, $31, $39, $39, $37, $20, $20, $4e, $49, $4e, $54
	db "ENDO", $ff

; two 2bpp tiles copied to $8BD0
CopyrightGlyphTiles:
	db $1f, $1f, $09, $0f, $09, $0d, $09, $0d, $09, $0d, $09, $0d, $1f, $1f, $00, $0f
	db $f0, $f0, $20, $f8, $20, $b0, $20, $b0, $20, $b0, $20, $b0, $f0, $f0, $00, $f8

; FIND THE TOKEN / COLLECT THE STARS / BASH THE BADDIES by stage type; warps return at once
BonusStageIntroScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
ENDC
	ldh [rWY], a
IF _JPPROTO
	ld a, $01
	ld [wC5C0_JPProto], a
ELIF _JP
	ld a, $01
	ld [wC5C0_JP], a
ENDC
	ld a, $07
	ldh [rWX], a
IF _ENGLISH
	ld hl, $8a00
	call LoadLetterTiles
	ld hl, $8c40
	call LoadPunctuationTiles
ENDC
	ld a, [wC5EC]
	cp a, $02
	jr nz, .l623f
	ld de, $9000
IF _US || _PROTO
	ld hl, BashTheBaddiesTiles
ELIF _REVA || _JPPROTO || _JP
	ld hl, GroupPicture_Tiles
ENDC
	ld a, $1c
	call DecompressTiles
	call ClearTilemaps
	ld a, $1b
IF _US || _PROTO
	ld bc, $7c55
ELIF _REVA
	ld bc, Data_05_7c5e_RevA
ELIF _JPPROTO
	ld bc, Data_05_7c5d_JPProto
ELIF _JP
	ld bc, Data_05_7c5d_JP
ENDC
	ld hl, $9822
	call DecompressTilemap
IF _ENGLISH
	ld de, Text_BashTheBaddies
	jr .l6280
ELIF _JPPROTO
	ld bc, $6531
	jr .l6986_jpproto
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, $4ebd
	ld hl, $9822
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $557b
	call Func_00_3b9d_JP
	ld bc, $654a
	jr .l6986_jpproto
ENDC
.l623f:
	cp a, $01
	jr nz, .l6261
	ld de, $9000
	ld hl, CollectTheStarsTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld a, $1b
IF !_JP
	ld bc, Data_05_7f6f
ELIF _JP
	ld bc, Data_05_7f7b_JP
ENDC
	ld hl, $9823
	call DecompressTilemap
IF _ENGLISH
	ld de, Text_CollectTheStars
	jr .l6280
ELIF _JPPROTO
	ld bc, $654c
	jr .l6986_jpproto
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, $5532
	ld hl, $9823
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $56bb
	call Func_00_3b9d_JP
	ld bc, $6565
	jr .l6986_jpproto
ENDC
.l6261:
	cp a, $00
	ret nz
	ld de, $9000
	ld hl, FindTheTokenTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld a, $1b
IF !_JP
	ld bc, Data_05_7f0a
ELIF _JP
	ld bc, Data_05_7f16_JP
ENDC
	ld hl, $9823
	call DecompressTilemap
IF _ENGLISH
	ld de, Text_FindTheToken
.l6280:
	ld c, $a0
ELIF _JPPROTO
	ld bc, $6561
.l6986_jpproto:
	push bc
	ld d, $a0
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, Data_05_74ff_JP
	ld hl, $9823
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $5b7b
	call Func_00_3b9d_JP
	ld bc, $657a
.l6986_jpproto:
	push bc
	ld d, $a0
ENDC
	ld hl, $9a01
IF _ENGLISH
	call ConvertText
ELIF _JPPROTO
	call Func_00_0524_JPProto
	pop bc
	ld d, $a0
	ld hl, $9a01
	call Func_00_0524_JPProto
	ld hl, $9a04
	ld bc, wMapRowPointers
	ld d, $04
	call CopyTiles
	ld bc, wD200_JPProto
	ld hl, $8a00
	ld d, $0d
	call CopyTiles
ELIF _JP
	call Func_00_0524_JPProto
	pop bc
	ld d, $a0
	ld hl, $9a01
	call Func_00_0524_JPProto
	ld hl, $9a04
	ld bc, wMapRowPointers
	ld d, $04
	call CopyTiles
	ld bc, wD200_JP
	ld hl, $8a00
	ld d, $0d
	call CopyTiles
ENDC
	call LoadMusicData
	call SetSgbBonusPalette
	call BlankPalettes
IF !_JP
	call EnableLCD
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $06
	call PlayMusic
	ld bc, $0251

; up to about 593 frames, or until A, B or Start; shakes the picture
BonusStageIntroLoop:
	push bc
	ld b, $90
	call WaitForScanline
	xor a, a
	ldh [rSCY], a
	call UpdateFadeIn
	call ReadJoypad
	call UpdateSound
	ld b, $78
	call WaitForScanline
	ld a, $fe
	ld hl, wDE9E
	inc [hl]
	bit 3, [hl]
	jr z, .l62bf
	ld a, $02
.l62bf:
	ldh [rSCY], a
	ld a, [wDEA2]
	and a, $0b
	jr z, .l62cb
	pop bc
	jr .l62d4
.l62cb:
	pop bc
	dec bc
	xor a, a
	cp a, c
	jr nz, BonusStageIntroLoop
	cp a, b
	jr nz, BonusStageIntroLoop
.l62d4:
	xor a, a
	ldh [rSCY], a
	call SilenceSound
IF _ENGLISH
	call FadeToWhite
	xor a, a
	jp DisableLCD

; stage type 2
Text_BashTheBaddies:
	db "BASH THE BADDIES"
	db $21, $21, $ff

; stage type 1
Text_CollectTheStars:
	db "COLLECT THE STAR"
	db $53, $21, $ff

; stage type 0
Text_FindTheToken:
	db " FIND THE TOKEN!"
	db $21, $20, $ff
ELIF _JPPROTO
	call FadeToWhite
	xor a, a
	jp DisableLCD
ELIF _JP
	call Func_00_3800_JP
	jp UnusedLcdOff
ENDC

; returns b=0 when Start is pressed, $FF for any other button
ConfirmDeleteGame:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	set 2, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ld [wMenuScrollY], a
	call ClearTilemaps
IF _ENGLISH
	ld hl, $8a00
	call LoadLetterTiles
	ld hl, $8ba0
	call LoadDigitTiles
	ld hl, $8c40
	call LoadPunctuationTiles
	call SetupMenuScreen
	ld de, Text_DeleteGame
	ld hl, $98c3
	ld c, $a0
	call ConvertText
	ld de, Text_PressStartTo
	ld hl, $9903
	call ConvertText
	ld de, Text_Confirm
	ld hl, $9923
	call ConvertText
ELIF _JPPROTO
	ld hl, $6576
	ld de, $9000
	ld bc, $98c3
	ld a, $03
	ld [wTemp], a
	call Func_00_0513_JPProto
	call SetupMenuScreen
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	xor a, a
	ldh [rVBK], a
	ld hl, $658f
	ld de, $9000
	ld bc, $98c3
	ld a, $03
	ld [wTemp], a
	call Func_00_0513_JPProto
	call SetupMenuScreen
ENDC
	ld hl, rLCDC
	res 5, [hl]
	call BlankPalettes
IF !_JP
	call EnableLCD
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $00
	call PlayMusic
.l6370:
	ld b, $00
	call WaitForScanline
	call ReadJoypad
	call UpdateFadeIn
	ld a, [wDEA2]
	and a, $0f
	jr z, .l6370
	ld a, [wDEA1]
	and a, $0f
	ld b, $ff
	cp a, $08
	jr nz, .l638e
	inc b
.l638e:
	push bc
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
IF !_JP
	call SilenceSound
	call FadeToWhite
ELIF _JP
	call SilenceSound
ENDC
	ld hl, rLCDC
	res 1, [hl]
IF !_JP
	call DisableLCD
ELIF _JP
	call UnusedLcdOff
ENDC
	xor a, a
	pop bc
	ret
IF _ENGLISH

; " DELETE GAME:"
Text_DeleteGame:
	db " DELETE GAME:", $ff

; "PRESS START TO"
Text_PressStartTo:
	db "PRESS START TO", $ff

; "   CONFIRM"
Text_Confirm:
	db "   CONFIRM", $ff
ENDC

; applies the level-unlock and 50-lives codes, otherwise 5 lives; resets world, level and counters
InitPlaySession:
	ldh a, [hFFF9]
	bit 2, a
	jr z, .l63ea
	ld hl, sLevelFlags
	ld b, $2a
	ld a, $0a
	ld [$0000], a
.l63e0:
	set 0, [hl]
	inc hl
	dec b
	jr nz, .l63e0
	xor a, a
	ld [$0000], a
.l63ea:
	ldh a, [hFFF9]
	bit 1, a
	jr z, .l63f4
	ld a, $32
	jr .l63f6
.l63f4:
	ld a, $05
.l63f6:
	ldh [hFFAA], a
	ld a, $06
	ldh [hFFAE], a
	xor a, a
IF _JP
	ld [wLostWorldGateFlags], a
ENDC
	ldh [hFFA6], a
	ld [wMusicOffsetFlag], a
	ldh [hFFAB], a
	ldh [hFFB3], a
	ldh [hFFA9], a
	ld [wStageCleared], a
	ld [wMapAutoWalk], a
	ldh [hTimeAttack], a
	dec a
	ldh [hFFA6], a
	ldh [hCheckpointLevel], a
	ld a, $01
	ldh [hFFAC], a
	ret
IF _US

; per-world map tile animation, a table of seven routines
AnimateWorldMap:
	ldh a, [hFFAE]
	ld hl, Data_05_6428
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl

Data_05_6428:
	dwbe AnimateMapWorld0
	dwbe AnimateMapWorld1
	dwbe AnimateMapWorld2
	dwbe AnimateMapWorld3
	dwbe AnimateMapWorld4
	dwbe AnimateMapWorld5
	dwbe AnimateMapOverworld

; Cape Codswallop
AnimateMapWorld0:
	ld a, [wDE9E]
	and a, $07
	and a, a
	jp nz, .l6482
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l644a
	xor a, a
.l644a:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $4f24
	add hl, bc
	ld d, $1f
	ld bc, $9290
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9370
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9490
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l6482:
	ld bc, $8aa0
	ld de, $8b70
	call AnimateMapBlink
	call AnimateMapSea
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64c5
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l64a6
	ld c, $20
.l64a6:
	ld b, $00
	ld hl, $5174
	add hl, bc
	ld bc, $9390
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	ld bc, $94c0
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l64c5:
	ret

; Primate Plains
AnimateMapWorld1:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64fd
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l64de
	ld c, $40
.l64de:
	ld b, $00
	ld hl, $51b4
	add hl, bc
	ld bc, $9490
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $9550
	ld e, $02
	ld d, $1f
	call QueueTileTransfer
.l64fd:
	ld a, [wDE9E]
	and a, $07
	and a, a
	jp nz, .l6549
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l6511
	xor a, a
.l6511:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $5274
	add hl, bc
	ld d, $1f
	ld bc, $9400
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $94f0
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $95e0
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l6549:
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l6570
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l6560
	ld c, $20
.l6560:
	ld b, $00
	ld hl, $5304
	add hl, bc
	ld bc, $88e0
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
.l6570:
	jp AnimateMapSea

; Blackforest Plateau
AnimateMapWorld2:
	ld bc, $9550
	call AnimateMapFlicker
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l65af
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l6590
	ld c, $30
.l6590:
	ld b, $00
	ld hl, $5344
	add hl, bc
	ld bc, $9410
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $94e0
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
.l65af:
	ld bc, $88b0
	ld de, $89d0
	call AnimateMapThreeFrame
	jp AnimateMapSea

; Great Ape Lakes
AnimateMapWorld3:
	ld bc, $94e0
	ld de, $95a0
	call AnimateMapThreeFrame
	ld bc, $8910
	call AnimateMapFlicker
	ld bc, $8b00
	ld de, $8b50
	call AnimateMapBlink
	ld bc, $9540
	ld de, $95d0
	call AnimateMapTwoFrame
	jp AnimateMapSea

; sea only
AnimateMapOverworld:
	jp AnimateMapSea

; The Lost World
AnimateMapWorld5:
	ld bc, $89b0
	ld de, $89e0
	call AnimateMapBlink
	ld bc, $88e0
	call AnimateMapFlicker
	ld bc, $92f0
	ld de, $9370
	jp AnimateMapTwoFrame

; Tin Can Valley
AnimateMapWorld4:
	ld bc, $9540
	ld de, $9610
	call AnimateMapThreeFrame
	ld bc, $8be0
	ld de, $8ce0
	call AnimateMapBlink
	ld bc, $8c60
	call AnimateMapFlicker
	ld bc, $9520
	ld de, $95d0
	call AnimateMapTwoFrame

; five sea tiles at $9010, 4 frames, 12 ticks each
AnimateMapSea:
	ld hl, wBossVar1
	ld a, [hl]
	inc a
	cp a, $0c
	jp nz, .l6629
	inc hl
	inc [hl]
	dec hl
	xor a, a
.l6629:
	ld [hl+], a
	ld a, [hl]
	and a, $03
	ld hl, $5034
	ld b, $00
	ld c, $50
.l6634:
	and a, a
	jp z, .l663d
	dec a
	add hl, bc
	jp .l6634
.l663d:
	ld bc, $9010
	ld e, $05
	ld d, $1f
	jp QueueTileTransfer

; two tiles, 3 frames, 8 ticks each; bc and de are the tile addresses
AnimateMapThreeFrame:
	ld a, [wDE9E]
	and a, $07
	and a, a
	ret nz
	push de
	push bc
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l665b
	xor a, a
.l665b:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $53a4
	add hl, bc
	ld d, $1f
	pop bc
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	jp QueueTileTransferKeepHL

; two tiles, alternate frame shown 1 time in 4 at random
AnimateMapFlicker:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	ret nz
	push bc
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l6699
	ld c, $20
.l6699:
	ld b, $00
	ld hl, $5234
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransferKeepHL

; two tile pairs, alternate frame shown 1 time in 16 at random
AnimateMapBlink:
	ld a, [wDE9E]
	and a, $03
	and a, a
	ret nz
	push de
	push bc
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l66be
	ld c, $40
.l66be:
	ld b, $00
	ld hl, $4fb4
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransfer

; three tiles, toggled every 16 ticks
AnimateMapTwoFrame:
	push de
	push bc
	ld c, $00
	ld a, [wDE9E]
	and a, $10
	jp nz, .l66e7
	ld c, $30
.l66e7:
	ld b, $00
	ld hl, $46ec
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransferKeepHL

; a=0 staff credits, a=1 cast with animated characters
RunCreditsRoll:
	push af
	ld [wMenuState8E], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call ClearTilemaps
	ld hl, $9100
	call LoadLetterTiles
	ld hl, $9340
	call LoadPunctuationTiles
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wCollisionColumn], a
	call SetSgbMenu
	ld b, $08
	call SetHudHeight
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l6751:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l6751
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l675c:
	ld [hl+], a
	dec e
	jr nz, .l675c
	call InitTileTransfers
	call ClearSpriteTileQueue
	ld a, [wMenuState8E]
	and a, a
	jr z, .l6777
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call SpawnObject
.l6777:
	call LoadMusicData
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call EnableLCD
	ld hl, wParticles
	ld d, $04
	call ClearMemory8
	xor a, a
	ld [wTextTimer], a
	pop af
	ld bc, CastRollScript
	and a, a
	jr nz, .l67a4
	ld bc, StaffRollScript
.l67a4:
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld de, $9a60
	ld hl, wTextReady
	ld [hl], d
	inc hl
	ld [hl], e

; scrolls one pixel on every other frame
CreditsRollLoop:
	ld hl, wScreenFlashes
	ld a, [hl]
	and a, a
	jr z, .l67bd
	dec [hl]
	jr .l6836
.l67bd:
	ld hl, wDE9E
	inc [hl]
	bit 0, [hl]
	jr nz, .l6836
	ldh a, [rSCY]
	inc a
	ldh [rSCY], a
	call ClearOamBuffer
	call UpdateSound
	call CreditsNextLine
	call FarRunObjects
	call UpdateScreenWithObjects
	ld a, [wCollisionColumn]
	and a, a
	jr z, .l6803
	xor a, a
	ld [wCollisionColumn], a
	ld hl, $9800
	ldh a, [rSCY]
	add a, $a0
	srl a
	srl a
	srl a
	and a, a
	jr z, .l67fb
	ld d, a
	ld bc, $0020
.l67f7:
	add hl, bc
	dec d
	jr nz, .l67f7
.l67fb:
	ld bc, wCollectibles
	ld d, $02
	call CopyTiles
.l6803:
	ld hl, $9800
	ldh a, [rSCY]
	sub a, $10
	srl a
	srl a
	srl a
	and a, a
	jr z, .l681b
	ld d, a
	ld bc, $0020
.l6817:
	add hl, bc
	dec d
	jr nz, .l6817
.l681b:
	ld bc, wParticles
	ld d, $04
	call CopyTiles
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, CreditsRollLoop
	call FadeToWhite
	call SilenceSound
	xor a, a
	jp DisableLCD
.l6836:
	call ClearOamBuffer
	call UpdateSound
	call FarRunObjects
	call UpdateScreenWithObjects
	call UpdateFadeIn
	jp z, CreditsRollLoop

; reads the next script record into the scroll buffer
CreditsNextLine:
	ld hl, wTextTimer
	ld a, [hl]
	and a, a
	jr z, .l6851
	dec [hl]
	ret
.l6851:
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr nz, .l6860
	ld [wShopDone], a
	ret
.l6860:
	cp a, $fe
	jr nz, .l6874
	ld a, $3c
	ld [wScreenFlashes], a
	call CreditsSetDelay
	xor a, a
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret
.l6874:
	ld d, h
	ld e, l
	ld c, a
	ld b, $00
	ld hl, wCollectibles
	push de
	ld d, $04
	call ClearMemory8
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

; reads the delay byte and advances wCreditsPtr
CreditsSetDelay:
	ld a, [hl+]
	inc a
	and a, a
	add a, a
	add a, a
	add a, a
	dec a
	ld [wTextTimer], a
	ld b, h
	ld c, l
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $01
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret

; records: column, text, $FF, delay; $FE, delay = pause and next character; $FF = end. Line wait is delay*8+7 ticks
StaffRollScript:
	baserom $0303

; same format; $FE advances the animated character
CastRollScript:
	db $02, $54, $48, $45, $20, $43, $41, $53, $54, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $42, $41, $44
	db "DIES", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $53, $4e, $45, $45
	db $4b, $ff
	db $0a, $fe, $0a, $02, $52, $45, $4b, $4f, $49, $4c, $ff
	db $0a, $fe, $0a, $02, $42, $55, $5a, $5a, $ff
	db $0a, $fe, $0a, $02, $4e, $49, $4b, $4e, $41, $4b, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $49, $4d, $50, $ff
	db $0a, $fe, $0a, $02, $53, $4b, $49, $44, $44, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $42, $42, $4c, $45, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $43, $4f, $ff
	db $0a, $fe, $0a, $02, $42, $4f, $4f, $54, $59, $20, $42, $49, $52, $44, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $55, $53, $48, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $55, $43, $48, $55, $4b, $41, $ff
	db $0a, $fe, $0a, $02, $42, $4f, $55, $4e, $54, $59, $20, $42, $41, $53, $53, $ff
	db $0a, $fe, $0a, $02, $4c, $55, $52, $43, $48, $49, $4e, $ff
	db $0a, $fe, $0a, $02, $42, $41, $5a, $5a, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $4c, $41, $53, $50, $ff
	db $0a, $fe, $0a, $02, $42, $52, $49, $53, $54, $4c, $45, $53, $ff
	db $0a, $fe, $0a, $02, $4e, $49, $44, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $55, $4d, $50, $4c, $45, $ff
	db $0a, $fe, $0a, $02, $4c, $45, $4d, $47, $55, $49, $4e, $ff
	db $0a, $fe, $0a, $02, $4d, $49, $4e, $4b, $59, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $50, $54, $45, $52, $ff
	db $0a, $fe, $0a, $02, $42, $41, $5a, $55, $4b, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $41, $52, $42, $49, $4e, $45, $ff
	db $0a, $fe, $14, $02, $42, $4f, $53, $53, $45, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $42, $41, $52, $42, $4f
	db $53, $ff
	db $0a, $fe, $0a, $02, $42, $4c, $45, $41, $4b, $ff
	db $0a, $fe, $0a, $02, $41, $52, $49, $43, $48, $ff
	db $0a, $fe, $0a, $02, $4b, $41, $4f, $53, $ff
	db $0a, $fe, $0a, $02, $4b, $2e, $52, $4f, $4f, $4c, $ff
	db $0a, $fe, $14, $02, $47, $4f, $4f, $44, $49, $45, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $57, $52, $49, $4e
	db "KLY", $ff
	db $0a, $fe, $0a, $02, $42, $45, $41, $52, $ff
	db $0a, $fe, $0a, $02, $45, $4c, $4c, $49, $45, $ff
	db $0a, $fe, $0a, $02, $45, $4e, $47, $55, $41, $52, $44, $45, $ff
	db $0a, $fe, $0a, $02, $53, $51, $55, $49, $54, $54, $45, $52, $ff
	db $0a, $fe, $0a, $02, $53, $51, $55, $41, $57, $4b, $53, $ff
	db $0a, $fe, $0a, $ff
ELIF _REVA

; per-world map tile animation, a table of seven routines
AnimateWorldMap:
	ldh a, [hFFAE]
	ld hl, Data_05_6428
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl

Data_05_6428:
	dwbe AnimateMapWorld0
	dwbe AnimateMapWorld1
	dwbe AnimateMapWorld2
	dwbe AnimateMapWorld3
	dwbe AnimateMapWorld4
	dwbe AnimateMapWorld5
	dwbe AnimateMapOverworld

; Cape Codswallop
AnimateMapWorld0:
	ld a, [wDE9E]
	and a, $07
	and a, a
	jp nz, .l6482
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l644a
	xor a, a
.l644a:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $4f24
	add hl, bc
	ld d, $1f
	ld bc, $9290
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9370
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9490
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l6482:
	ld bc, $8aa0
	ld de, $8b70
	call AnimateMapBlink
	call AnimateMapSea
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64c5
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l64a6
	ld c, $20
.l64a6:
	ld b, $00
	ld hl, $5174
	add hl, bc
	ld bc, $9390
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	ld bc, $94c0
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l64c5:
	ret

; Primate Plains
AnimateMapWorld1:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64fd
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l64de
	ld c, $40
.l64de:
	ld b, $00
	ld hl, $51b4
	add hl, bc
	ld bc, $9490
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $9550
	ld e, $02
	ld d, $1f
	call QueueTileTransfer
.l64fd:
	ld a, [wDE9E]
	and a, $07
	and a, a
	jp nz, .l6549
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l6511
	xor a, a
.l6511:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $5274
	add hl, bc
	ld d, $1f
	ld bc, $9400
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $94f0
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $95e0
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l6549:
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l6570
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l6560
	ld c, $20
.l6560:
	ld b, $00
	ld hl, $5304
	add hl, bc
	ld bc, $88e0
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
.l6570:
	jp AnimateMapSea

; Blackforest Plateau
AnimateMapWorld2:
	ld bc, $9550
	call AnimateMapFlicker
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l65af
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l6590
	ld c, $30
.l6590:
	ld b, $00
	ld hl, $5344
	add hl, bc
	ld bc, $9410
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $94e0
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
.l65af:
	ld bc, $88b0
	ld de, $89d0
	call AnimateMapThreeFrame
	jp AnimateMapSea

; Great Ape Lakes
AnimateMapWorld3:
	ld bc, $94e0
	ld de, $95a0
	call AnimateMapThreeFrame
	ld bc, $8910
	call AnimateMapFlicker
	ld bc, $8b00
	ld de, $8b50
	call AnimateMapBlink
	ld bc, $9540
	ld de, $95d0
	call AnimateMapTwoFrame
	jp AnimateMapSea

; sea only
AnimateMapOverworld:
	jp AnimateMapSea

; The Lost World
AnimateMapWorld5:
	ld bc, $89b0
	ld de, $89e0
	call AnimateMapBlink
	ld bc, $88e0
	call AnimateMapFlicker
	ld bc, $92f0
	ld de, $9370
	jp AnimateMapTwoFrame

; Tin Can Valley
AnimateMapWorld4:
	ld bc, $9540
	ld de, $9610
	call AnimateMapThreeFrame
	ld bc, $8be0
	ld de, $8ce0
	call AnimateMapBlink
	ld bc, $8c60
	call AnimateMapFlicker
	ld bc, $9520
	ld de, $95d0
	call AnimateMapTwoFrame

; five sea tiles at $9010, 4 frames, 12 ticks each
AnimateMapSea:
	ld hl, wBossVar1
	ld a, [hl]
	inc a
	cp a, $0c
	jp nz, .l6629
	inc hl
	inc [hl]
	dec hl
	xor a, a
.l6629:
	ld [hl+], a
	ld a, [hl]
	and a, $03
	ld hl, $5034
	ld b, $00
	ld c, $50
.l6634:
	and a, a
	jp z, .l663d
	dec a
	add hl, bc
	jp .l6634
.l663d:
	ld bc, $9010
	ld e, $05
	ld d, $1f
	jp QueueTileTransfer

; two tiles, 3 frames, 8 ticks each; bc and de are the tile addresses
AnimateMapThreeFrame:
	ld a, [wDE9E]
	and a, $07
	and a, a
	ret nz
	push de
	push bc
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l665b
	xor a, a
.l665b:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $53a4
	add hl, bc
	ld d, $1f
	pop bc
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	jp QueueTileTransferKeepHL

; two tiles, alternate frame shown 1 time in 4 at random
AnimateMapFlicker:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	ret nz
	push bc
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l6699
	ld c, $20
.l6699:
	ld b, $00
	ld hl, $5234
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransferKeepHL

; two tile pairs, alternate frame shown 1 time in 16 at random
AnimateMapBlink:
	ld a, [wDE9E]
	and a, $03
	and a, a
	ret nz
	push de
	push bc
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l66be
	ld c, $40
.l66be:
	ld b, $00
	ld hl, $4fb4
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransfer

; three tiles, toggled every 16 ticks
AnimateMapTwoFrame:
	push de
	push bc
	ld c, $00
	ld a, [wDE9E]
	and a, $10
	jp nz, .l66e7
	ld c, $30
.l66e7:
	ld b, $00
	ld hl, $46ec
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransferKeepHL

; a=0 staff credits, a=1 cast with animated characters
RunCreditsRoll:
	push af
	ld [wMenuState8E], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call ClearTilemaps
	ld hl, $9100
	call LoadLetterTiles
	ld hl, $9340
	call LoadPunctuationTiles
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wCollisionColumn], a
	call SetSgbMenu
	ld b, $08
	call SetHudHeight
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l6751:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l6751
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l675c:
	ld [hl+], a
	dec e
	jr nz, .l675c
	call InitTileTransfers
	call ClearSpriteTileQueue
	ld a, [wMenuState8E]
	and a, a
	jr z, .l6777
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call SpawnObject
.l6777:
	call LoadMusicData
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call EnableLCD
	ld hl, wParticles
	ld d, $04
	call ClearMemory8
	xor a, a
	ld [wTextTimer], a
	pop af
	ld bc, CastRollScript
	and a, a
	jr nz, .l67a4
	ld bc, StaffRollScript
.l67a4:
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld de, $9a60
	ld hl, wTextReady
	ld [hl], d
	inc hl
	ld [hl], e

; scrolls one pixel on every other frame
CreditsRollLoop:
	ld hl, wScreenFlashes
	ld a, [hl]
	and a, a
	jr z, .l67bd
	dec [hl]
	jr .l6836
.l67bd:
	ld hl, wDE9E
	inc [hl]
	bit 0, [hl]
	jr nz, .l6836
	ldh a, [rSCY]
	inc a
	ldh [rSCY], a
	call ClearOamBuffer
	call UpdateSound
	call CreditsNextLine
	call FarRunObjects
	call UpdateScreenWithObjects
	ld a, [wCollisionColumn]
	and a, a
	jr z, .l6803
	xor a, a
	ld [wCollisionColumn], a
	ld hl, $9800
	ldh a, [rSCY]
	add a, $a0
	srl a
	srl a
	srl a
	and a, a
	jr z, .l67fb
	ld d, a
	ld bc, $0020
.l67f7:
	add hl, bc
	dec d
	jr nz, .l67f7
.l67fb:
	ld bc, wCollectibles
	ld d, $02
	call CopyTiles
.l6803:
	ld hl, $9800
	ldh a, [rSCY]
	sub a, $10
	srl a
	srl a
	srl a
	and a, a
	jr z, .l681b
	ld d, a
	ld bc, $0020
.l6817:
	add hl, bc
	dec d
	jr nz, .l6817
.l681b:
	ld bc, wParticles
	ld d, $04
	call CopyTiles
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, CreditsRollLoop
	call FadeToWhite
	call SilenceSound
	xor a, a
	jp DisableLCD
.l6836:
	call ClearOamBuffer
	call UpdateSound
	call FarRunObjects
	call UpdateScreenWithObjects
	call UpdateFadeIn
	jp CreditsRollLoop

; reads the next script record into the scroll buffer
CreditsNextLine:
	ld hl, wTextTimer
	ld a, [hl]
	and a, a
	jr z, .l6851
	dec [hl]
	ret
.l6851:
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr nz, .l6860
	ld [wShopDone], a
	ret
.l6860:
	cp a, $fe
	jr nz, .l6874
	ld a, $3c
	ld [wScreenFlashes], a
	call CreditsSetDelay
	xor a, a
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret
.l6874:
	ld d, h
	ld e, l
	ld c, a
	ld b, $00
	ld hl, wCollectibles
	push de
	ld d, $04
	call ClearMemory8
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

; reads the delay byte and advances wCreditsPtr
CreditsSetDelay:
	ld a, [hl+]
	inc a
	and a, a
	add a, a
	add a, a
	add a, a
	dec a
	ld [wTextTimer], a
	ld b, h
	ld c, l
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $01
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret

; records: column, text, $FF, delay; $FE, delay = pause and next character; $FF = end. Line wait is delay*8+7 ticks
StaffRollScript:
	baserom $0303

; same format; $FE advances the animated character
CastRollScript:
	db $02, $54, $48, $45, $20, $43, $41, $53, $54, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $42, $41, $44
	db "DIES", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $53, $4e, $45, $45
	db $4b, $ff
	db $0a, $fe, $0a, $02, $52, $45, $4b, $4f, $49, $4c, $ff
	db $0a, $fe, $0a, $02, $42, $55, $5a, $5a, $ff
	db $0a, $fe, $0a, $02, $4e, $49, $4b, $4e, $41, $4b, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $49, $4d, $50, $ff
	db $0a, $fe, $0a, $02, $53, $4b, $49, $44, $44, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $42, $42, $4c, $45, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $43, $4f, $ff
	db $0a, $fe, $0a, $02, $42, $4f, $4f, $54, $59, $20, $42, $49, $52, $44, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $55, $53, $48, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $55, $43, $48, $55, $4b, $41, $ff
	db $0a, $fe, $0a, $02, $42, $4f, $55, $4e, $54, $59, $20, $42, $41, $53, $53, $ff
	db $0a, $fe, $0a, $02, $4c, $55, $52, $43, $48, $49, $4e, $ff
	db $0a, $fe, $0a, $02, $42, $41, $5a, $5a, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $4c, $41, $53, $50, $ff
	db $0a, $fe, $0a, $02, $42, $52, $49, $53, $54, $4c, $45, $53, $ff
	db $0a, $fe, $0a, $02, $4e, $49, $44, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $55, $4d, $50, $4c, $45, $ff
	db $0a, $fe, $0a, $02, $4c, $45, $4d, $47, $55, $49, $4e, $ff
	db $0a, $fe, $0a, $02, $4d, $49, $4e, $4b, $59, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $50, $54, $45, $52, $ff
	db $0a, $fe, $0a, $02, $42, $41, $5a, $55, $4b, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $41, $52, $42, $49, $4e, $45, $ff
	db $0a, $fe, $14, $02, $42, $4f, $53, $53, $45, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $42, $41, $52, $42, $4f
	db $53, $ff
	db $0a, $fe, $0a, $02, $42, $4c, $45, $41, $4b, $ff
	db $0a, $fe, $0a, $02, $41, $52, $49, $43, $48, $ff
	db $0a, $fe, $0a, $02, $4b, $41, $4f, $53, $ff
	db $0a, $fe, $0a, $02, $4b, $2e, $52, $4f, $4f, $4c, $ff
	db $0a, $fe, $14, $02, $47, $4f, $4f, $44, $49, $45, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $57, $52, $49, $4e
	db "KLY", $ff
	db $0a, $fe, $0a, $02, $42, $45, $41, $52, $ff
	db $0a, $fe, $0a, $02, $45, $4c, $4c, $49, $45, $ff
	db $0a, $fe, $0a, $02, $45, $4e, $47, $55, $41, $52, $44, $45, $ff
	db $0a, $fe, $0a, $02, $53, $51, $55, $49, $54, $54, $45, $52, $ff
	db $0a, $fe, $0a, $02, $53, $51, $55, $41, $57, $4b, $53, $ff
	db $0a, $fe, $0a, $ff
ELIF _PROTO

; per-world map tile animation, a table of seven routines
AnimateWorldMap:
	ldh a, [hFFAE]
	ld hl, Data_05_6428
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl

Data_05_6428:
	dwbe AnimateMapWorld0
	dwbe AnimateMapWorld1
	dwbe AnimateMapWorld2
	dwbe AnimateMapWorld3
	dwbe AnimateMapWorld4
	dwbe AnimateMapWorld5
	dwbe AnimateMapOverworld

; Cape Codswallop
AnimateMapWorld0:
	ld a, [wDE9E]
	and a, $07
	and a, a
	jp nz, .l6482
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l644a
	xor a, a
.l644a:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $4f24
	add hl, bc
	ld d, $1f
	ld bc, $9290
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9370
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9490
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l6482:
	ld bc, $8aa0
	ld de, $8b70
	call AnimateMapBlink
	call AnimateMapSea
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64c5
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l64a6
	ld c, $20
.l64a6:
	ld b, $00
	ld hl, $5174
	add hl, bc
	ld bc, $9390
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	ld bc, $94c0
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l64c5:
	ret

; Primate Plains
AnimateMapWorld1:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64fd
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l64de
	ld c, $40
.l64de:
	ld b, $00
	ld hl, $51b4
	add hl, bc
	ld bc, $9490
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $9550
	ld e, $02
	ld d, $1f
	call QueueTileTransfer
.l64fd:
	ld a, [wDE9E]
	and a, $07
	and a, a
	jp nz, .l6549
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l6511
	xor a, a
.l6511:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $5274
	add hl, bc
	ld d, $1f
	ld bc, $9400
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $94f0
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $95e0
	ld e, $01
	ld d, $1f
	call QueueTileTransfer
.l6549:
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l6570
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l6560
	ld c, $20
.l6560:
	ld b, $00
	ld hl, $5304
	add hl, bc
	ld bc, $88e0
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
.l6570:
	jp AnimateMapSea

; Blackforest Plateau
AnimateMapWorld2:
	ld bc, $9550
	call AnimateMapFlicker
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l65af
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l6590
	ld c, $30
.l6590:
	ld b, $00
	ld hl, $5344
	add hl, bc
	ld bc, $9410
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $94e0
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
.l65af:
	ld bc, $88b0
	ld de, $89d0
	call AnimateMapThreeFrame
	jp AnimateMapSea

; Great Ape Lakes
AnimateMapWorld3:
	ld bc, $94e0
	ld de, $95a0
	call AnimateMapThreeFrame
	ld bc, $8910
	call AnimateMapFlicker
	ld bc, $8b00
	ld de, $8b50
	call AnimateMapBlink
	ld bc, $9540
	ld de, $95d0
	call AnimateMapTwoFrame
	jp AnimateMapSea

; sea only
AnimateMapOverworld:
	jp AnimateMapSea

; The Lost World
AnimateMapWorld5:
	ld bc, $89b0
	ld de, $89e0
	call AnimateMapBlink
	ld bc, $88e0
	call AnimateMapFlicker
	ld bc, $92f0
	ld de, $9370
	jp AnimateMapTwoFrame

; Tin Can Valley
AnimateMapWorld4:
	ld bc, $9540
	ld de, $9610
	call AnimateMapThreeFrame
	ld bc, $8be0
	ld de, $8ce0
	call AnimateMapBlink
	ld bc, $8c60
	call AnimateMapFlicker
	ld bc, $9520
	ld de, $95d0
	call AnimateMapTwoFrame

; five sea tiles at $9010, 4 frames, 12 ticks each
AnimateMapSea:
	ld hl, wBossVar1
	ld a, [hl]
	inc a
	cp a, $0c
	jp nz, .l6629
	inc hl
	inc [hl]
	dec hl
	xor a, a
.l6629:
	ld [hl+], a
	ld a, [hl]
	and a, $03
	ld hl, $5034
	ld b, $00
	ld c, $50
.l6634:
	and a, a
	jp z, .l663d
	dec a
	add hl, bc
	jp .l6634
.l663d:
	ld bc, $9010
	ld e, $05
	ld d, $1f
	jp QueueTileTransfer

; two tiles, 3 frames, 8 ticks each; bc and de are the tile addresses
AnimateMapThreeFrame:
	ld a, [wDE9E]
	and a, $07
	and a, a
	ret nz
	push de
	push bc
	ld hl, wShopScriptPtr
	ld a, [hl]
	inc a
	cp a, $03
	jp c, .l665b
	xor a, a
.l665b:
	ld [hl], a
	sla a
	sla a
	sla a
	sla a
	sla a
	ld b, $00
	ld c, a
	ld hl, $53a4
	add hl, bc
	ld d, $1f
	pop bc
	ld e, $01
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	jp QueueTileTransferKeepHL

; two tiles, alternate frame shown 1 time in 4 at random
AnimateMapFlicker:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	ret nz
	push bc
	call Random
	ld c, $00
	and a, $03
	cp a, $01
	jp nz, .l6699
	ld c, $20
.l6699:
	ld b, $00
	ld hl, $5234
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransferKeepHL

; two tile pairs, alternate frame shown 1 time in 16 at random
AnimateMapBlink:
	ld a, [wDE9E]
	and a, $03
	and a, a
	ret nz
	push de
	push bc
	call Random
	ld c, $00
	and a, $0f
	cp a, $07
	jp nz, .l66be
	ld c, $40
.l66be:
	ld b, $00
	ld hl, $4fb4
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $20
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransfer

; three tiles, toggled every 16 ticks
AnimateMapTwoFrame:
	push de
	push bc
	ld c, $00
	ld a, [wDE9E]
	and a, $10
	jp nz, .l66e7
	ld c, $30
.l66e7:
	ld b, $00
	ld hl, $46ec
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	call QueueTileTransferKeepHL
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp QueueTileTransferKeepHL

; a=0 staff credits, a=1 cast with animated characters
RunCreditsRoll:
	push af
	ld [wMenuState8E], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call ClearTilemaps
	ld hl, $9100
	call LoadLetterTiles
	ld hl, $9340
	call LoadPunctuationTiles
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wCollisionColumn], a
	call SetSgbMenu
	ld b, $08
	call SetHudHeight
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l6751:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l6751
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l675c:
	ld [hl+], a
	dec e
	jr nz, .l675c
	call InitTileTransfers
	call ClearSpriteTileQueue
	ld a, [wMenuState8E]
	and a, a
	jr z, .l6777
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call SpawnObject
.l6777:
	call LoadMusicData
	ld a, $1d
	call PlayMusic
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call EnableLCD
	ld hl, wParticles
	ld d, $04
	call ClearMemory8
	xor a, a
	ld [wTextTimer], a
	pop af
	ld bc, CastRollScript
	and a, a
	jr nz, .l67a4
	ld bc, StaffRollScript
.l67a4:
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld de, $9a60
	ld hl, wTextReady
	ld [hl], d
	inc hl
	ld [hl], e

; scrolls one pixel on every other frame
CreditsRollLoop:
	ld hl, wScreenFlashes
	ld a, [hl]
	and a, a
	jr z, .l67bd
	dec [hl]
	jr .l6836
.l67bd:
	ld hl, wDE9E
	inc [hl]
	bit 0, [hl]
	jr nz, .l6836
	ldh a, [rSCY]
	inc a
	ldh [rSCY], a
	call ClearOamBuffer
	call UpdateSound
	call CreditsNextLine
	call FarRunObjects
	call UpdateScreenWithObjects
	ld a, [wCollisionColumn]
	and a, a
	jr z, .l6803
	xor a, a
	ld [wCollisionColumn], a
	ld hl, $9800
	ldh a, [rSCY]
	add a, $a0
	srl a
	srl a
	srl a
	and a, a
	jr z, .l67fb
	ld d, a
	ld bc, $0020
.l67f7:
	add hl, bc
	dec d
	jr nz, .l67f7
.l67fb:
	ld bc, wCollectibles
	ld d, $02
	call CopyTiles
.l6803:
	ld hl, $9800
	ldh a, [rSCY]
	sub a, $10
	srl a
	srl a
	srl a
	and a, a
	jr z, .l681b
	ld d, a
	ld bc, $0020
.l6817:
	add hl, bc
	dec d
	jr nz, .l6817
.l681b:
	ld bc, wParticles
	ld d, $04
	call CopyTiles
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, CreditsRollLoop
	call FadeToWhite
	call SilenceSound
	xor a, a
	jp DisableLCD
.l6836:
	call ClearOamBuffer
	call UpdateSound
	call FarRunObjects
	call UpdateScreenWithObjects
	call UpdateFadeIn
	jp z, CreditsRollLoop

; reads the next script record into the scroll buffer
CreditsNextLine:
	ld hl, wTextTimer
	ld a, [hl]
	and a, a
	jr z, .l6851
	dec [hl]
	ret
.l6851:
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr nz, .l6860
	ld [wShopDone], a
	ret
.l6860:
	cp a, $fe
	jr nz, .l6874
	ld a, $3c
	ld [wScreenFlashes], a
	call CreditsSetDelay
	xor a, a
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret
.l6874:
	ld d, h
	ld e, l
	ld c, a
	ld b, $00
	ld hl, wCollectibles
	push de
	ld d, $04
	call ClearMemory8
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

; reads the delay byte and advances wCreditsPtr
CreditsSetDelay:
	ld a, [hl+]
	inc a
	and a, a
	add a, a
	add a, a
	add a, a
	dec a
	ld [wTextTimer], a
	ld b, h
	ld c, l
	ld hl, wTextPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $01
	ld [wCollisionColumn], a
	ld [wClockFrames], a
	ret

; records: column, text, $FF, delay; $FE, delay = pause and next character; $FF = end. Line wait is delay*8+7 ticks
StaffRollScript:
	baserom $0303

; same format; $FE advances the animated character
CastRollScript:
	db $02, $54, $48, $45, $20, $43, $41, $53, $54, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $42, $41, $44
	db "DIES", $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $53, $4e, $45, $45
	db $4b, $ff
	db $0a, $fe, $0a, $02, $52, $45, $4b, $4f, $49, $4c, $ff
	db $0a, $fe, $0a, $02, $42, $55, $5a, $5a, $ff
	db $0a, $fe, $0a, $02, $4e, $49, $4b, $4e, $41, $4b, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $49, $4d, $50, $ff
	db $0a, $fe, $0a, $02, $53, $4b, $49, $44, $44, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $42, $42, $4c, $45, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $43, $4f, $ff
	db $0a, $fe, $0a, $02, $42, $4f, $4f, $54, $59, $20, $42, $49, $52, $44, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $55, $53, $48, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $55, $43, $48, $55, $4b, $41, $ff
	db $0a, $fe, $0a, $02, $42, $4f, $55, $4e, $54, $59, $20, $42, $41, $53, $53, $ff
	db $0a, $fe, $0a, $02, $4c, $55, $52, $43, $48, $49, $4e, $ff
	db $0a, $fe, $0a, $02, $42, $41, $5a, $5a, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $4c, $41, $53, $50, $ff
	db $0a, $fe, $0a, $02, $42, $52, $49, $53, $54, $4c, $45, $53, $ff
	db $0a, $fe, $0a, $02, $4e, $49, $44, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $55, $4d, $50, $4c, $45, $ff
	db $0a, $fe, $0a, $02, $4c, $45, $4d, $47, $55, $49, $4e, $ff
	db $0a, $fe, $0a, $02, $4d, $49, $4e, $4b, $59, $ff
	db $0a, $fe, $0a, $02, $4b, $4f, $50, $54, $45, $52, $ff
	db $0a, $fe, $0a, $02, $42, $41, $5a, $55, $4b, $41, $ff
	db $0a, $fe, $0a, $02, $4b, $41, $52, $42, $49, $4e, $45, $ff
	db $0a, $fe, $14, $02, $42, $4f, $53, $53, $45, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $42, $41, $52, $42, $4f
	db $53, $ff
	db $0a, $fe, $0a, $02, $42, $4c, $45, $41, $4b, $ff
	db $0a, $fe, $0a, $02, $41, $52, $49, $43, $48, $ff
	db $0a, $fe, $0a, $02, $4b, $41, $4f, $53, $ff
	db $0a, $fe, $0a, $02, $4b, $52, $4f, $4f, $4c, $ff
	db $0a, $fe, $14, $02, $47, $4f, $4f, $44, $49, $45, $53, $ff
	db $00, $02, $2d, $2d, $2d, $2d, $2d, $2d, $2d, $ff, $14, $02, $57, $52, $49, $4e
	db "KLY", $ff
	db $0a, $fe, $0a, $02, $42, $45, $41, $52, $ff
	db $0a, $fe, $0a, $02, $45, $4c, $4c, $49, $45, $ff
	db $0a, $fe, $0a, $02, $45, $4e, $47, $55, $41, $52, $44, $45, $ff
	db $0a, $fe, $0a, $02, $53, $51, $55, $49, $54, $54, $45, $52, $ff
	db $0a, $fe, $0a, $02, $53, $51, $55, $41, $57, $4b, $53, $ff
	db $0a, $fe, $0a, $ff
ENDC

; object $52
KRoolInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	res 1, [hl]
	ld a, e
	add a, $0d
	ld l, a
	ld a, $01
	ld [hl], a
	xor a, a
	ld [wMapAutoWalkTable], a
	ld [wBossVulnerable], a
	ld bc, KRoolDuelScript
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l6d99
	ld bc, KRoolLastStandScript
.l6d99:
	call BossSetScript
	ld c, $05
	call SetObjectCollisionType
IF _ENGLISH
	ld bc, KRoolIdleAnim
ELIF _JAPANESE
	ld bc, Data_05_6f8f_JPProto
ENDC
	jp SetObjectAnimation

; object $52
KRoolUpdate:
	ld h, d
	ld l, e
	ld de, Data_05_6dbd
	push hl
	call BossRunState
	pop hl
	push hl
	call KRoolCheckHit
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_6dbd:
	dwbe KRoolWait
	dwbe BossScriptJump
	dwbe KRoolDash
	dwbe KRoolMoveToHeight
	dwbe KRoolFireStraight
	dwbe KRoolSpawnBarrel
	dwbe KRoolBounceAway
	dwbe KRoolDefeat
	dwbe KRoolHurt
	dwbe KRoolFireLobbed

; state 0: counts the parameter down
KRoolWait:
	ld a, c
	add a, $04
	ld c, a
	pop hl
	bit 4, e
	jr nz, .l6de1
	ld a, [bc]
	and a, a
	ret nz
	ld a, $0f
	ld [hl], a
	ret
.l6de1:
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	res 1, [hl]
	dec c
	dec c
	ld a, [bc]
	inc c
	inc c
	ld [bc], a
	ld c, $05
	call SetObjectCollisionType
	ret

; state 3: moves 1 px per frame to Y = parameter
KRoolMoveToHeight:
	pop hl
	bit 4, e
	ld [hl], e
	inc c
	inc c
	ld a, [bc]
	ld c, a
	ld a, l
	add a, $ec
	ld l, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	bit 0, d
	jr nz, .l6e0f
	ld a, e
	cp a, c
	jr z, .l6e16
	jr c, .l6e11
.l6e0f:
	dec de
	dec de
.l6e11:
	inc de
	ld a, e
	ld [hl-], a
	ld [hl], d
	ret
.l6e16:
	ld a, l
	add a, $13
	ld l, a
	ld a, $0f
	ld [hl], a
	ret

; state 4: object $53, parameter = speed
KRoolFireStraight:
	pop hl
	bit 4, e
	ret z
	call KRoolPrepareShot
	ld a, $53
	jp SpawnObject

; state 9: object $55, parameter = speed
KRoolFireLobbed:
	pop hl
	bit 4, e
	ret z
	call KRoolPrepareShot
	ld a, $55
	jp SpawnObject

; shared spawn position (24 px in front, 10 px up) and firing animation
KRoolPrepareShot:
	inc c
	inc c
	ld a, [bc]
	dec c
	dec c
	ldh [hSpawnParam1], a
	res 4, e
	ld [hl], e
	ld a, $0f
	ld [hl], a
IF _US || _REVA
	ld bc, KRoolFireAnim
ELIF _PROTO
	ld bc, Data_05_725b_Proto
ELIF _JPPROTO
	ld bc, Data_05_6fcf_JPProto
ELIF _JP
	ld bc, Data_05_6f49_JP
ENDC
	call SetObjectAnimation
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $f6
	add a, e
	ld e, a
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	push hl
	ld h, b
	ld l, c
	ld bc, $0018
	bit 0, a
	jr z, .l6e70
IF !_JP
	ld bc, hVramQueueMax
ELIF _JP
	ld bc, hFFE9
ENDC
.l6e70:
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	ld a, $04
	ld [wSfxRequest1], a
	ret

; state 8: flashing animation and sound $1A
KRoolHurt:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, $1a
	ld [wSfxRequest1], a
IF _US || _REVA
	ld bc, KRoolHurtAnim
ELIF _PROTO
	ld bc, Data_05_7247_Proto
ELIF _JPPROTO
	ld bc, Data_05_6fbb_JPProto
ELIF _JP
	ld bc, Data_05_6f35_JP
ENDC
	jp SetObjectAnimation

; state 6: thrown around the room until he leaves the top, then stops
KRoolBounceAway:
	pop hl
	bit 4, e
	jr nz, .l6eb0
	ld a, l
	add a, $ec
	ld l, a
	bit 0, [hl]
	jr z, .l6ea8
	ld a, l
	add a, $14
	ld l, a
	ld a, $0f
	ld [hl], a
	ld a, l
	add a, $f3
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl], a
	ret
.l6ea8:
	ld a, $b0
	ld [wTemp], a
	jp BounceOffRoomEdges
.l6eb0:
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	set 1, [hl]
	ld a, l
	add a, $f7
	ld l, a
	ld c, [hl]
	ld a, l
	add a, $05
	ld l, a
	ld b, $ec
	bit 0, c
	jr nz, .l6eca
	ld b, $14
.l6eca:
	ld a, b
	ld [hl+], a
	ld a, $46
IF _US || _REVA
	ld bc, KRoolBounceAnim
ELIF _PROTO
	ld bc, KRoolBounceAnim_2
ELIF _JPPROTO
	ld bc, Data_05_6fa0_JPProto
ELIF _JP
	ld bc, Data_05_6f1a_JP
ENDC
	jp SetObjectAnimation

; reverses X at walls and sets Y speed on the floor
BounceOffRoomEdges:
	ld a, l
	add a, $0e
	ld l, a
	bit 0, [hl]
	ret z
	bit 1, [hl]
	jr nz, .l6ee8
	ld a, l
	add a, $fc
	ld l, a
	ld a, [wTemp]
	ld [hl], a
	ret
.l6ee8:
	ld a, l
	add a, $f4
	ld l, a
	ld a, [hl]
	cpl
	and a, $01
	ld [hl], a
	ld a, l
	add a, $05
	ld l, a
	ld a, [hl]
	cpl
	ld [hl+], a
	inc l
	ld [hl], a
	ret

; state 2: runs forward at speed $28 until a wall, then turns
KRoolDash:
	pop hl
	bit 4, e
	jr nz, .l6f1a
	ld a, l
	add a, $fa
	ld l, a
	bit 0, [hl]
	ret z
	ld a, l
	add a, $f9
	ld l, a
	xor a, a
	ld [hl], a
	ld a, l
	add a, $0d
	ld l, a
	ld a, $0f
	ld [hl], a
IF _US || _REVA
	ld bc, KRoolTurnAnim
ELIF _PROTO
	ld bc, Data_05_7253_Proto
ELIF _JPPROTO
	ld bc, Data_05_6fc7_JPProto
ELIF _JP
	ld bc, Data_05_6f41_JP
ENDC
	jp SetObjectAnimation
.l6f1a:
	res 4, e
	ld [hl], e
	ld c, $d8
	ld a, l
	add a, $ee
	ld l, a
	bit 0, [hl]
	jr nz, .l6f29
	ld c, $28
.l6f29:
	ld a, l
	add a, $05
	ld l, a
	ld [hl], c
	ret

; state 7: follows a short path, then BossDefeated
KRoolDefeat:
	pop hl
	bit 4, e
	jr nz, .l6f48
	push hl
	call BossFollowPath
	pop hl
	and a, a
	ret z
	ld a, $0f
	ld [hl], a
	ld a, l
	add a, $f3
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl], a
	jp BossDefeated
.l6f48:
	res 4, e
	ld [hl], e
	ld c, $00
	call SetObjectCollisionType
	ld bc, KRoolDefeatPath
	ld de, KRoolDefeatPath
	jp BossSetPath

; (X, Y) in 8-px units, $FF ends
KRoolDefeatPath:
	db $14, $10, $14, $04, $ff

; state 5: opens the vulnerable phase and drops a barrel unless one exists
KRoolSpawnBarrel:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	push hl
	ld hl, wC11E
	ld e, $08
	ld b, $00
.l6f6d:
	ld a, [hl]
	cp a, $0d
	jr nz, .l6f7e
	push hl
	ld a, l
	and a, $e0
	ld l, a
	ld a, [hl]
	pop hl
	cp a, $ff
	jr z, .l6f7e
	inc b
.l6f7e:
	ld a, l
	add a, $20
	ld l, a
	dec e
	jr nz, .l6f6d
	pop hl
	ld a, b
	and a, a
	jr nz, BossAdvanceScript
	ld bc, $00f0
	ld de, $00d8
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l6f9c
	ld de, $00e0
	ld bc, $00b0
.l6f9c:
	ld a, $01
	ld [wBossVulnerable], a
	call BossAdvanceScript
	ld a, $0e
	call SpawnObject
	ret

; sets the state to $0F so the next command is fetched
BossAdvanceScript:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret

; a barrel hit in the vulnerable phase counts and switches to the next script
KRoolCheckHit:
	ld a, [wBossVulnerable]
	and a, a
	ret z
IF _US || _REVA
	ld de, KRoolDuelPhaseScripts
ELIF _PROTO
	ld de, KRoolDuelPhaseScripts_2
ELIF _JPPROTO
	ld de, Data_05_6d51_JPProto
ELIF _JP
	ld de, Data_05_6ccb_JP
ENDC
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l6fc5
IF _US || _REVA
	ld de, KRoolLastStandPhaseScripts
ELIF _PROTO
	ld de, Data_05_6fe7_Proto
ELIF _JPPROTO
	ld de, Data_05_6d5b_JPProto
ELIF _JP
	ld de, Data_05_6cd5_JP
ENDC
.l6fc5:
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	bit 3, [hl]
	ret z
	xor a, a
	ld [wBossVulnerable], a
	ld a, [wMapAutoWalkTable]
	inc a
	ld [wMapAutoWalkTable], a
	sla a
	add a, e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld a, [de]
	ld [wTemp], a
	inc de
	ld a, [de]
	ld [wTemp2], a
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [wTemp]
	ld [bc], a
	inc bc
	ld a, [wTemp2]
	ld [bc], a
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret
IF _US || _REVA

; 5 big-endian script pointers, index = hits taken
KRoolDuelPhaseScripts:
	db $71, $62, $71, $84, $71, $c4, $71, $ec, $72, $36

; 5 big-endian script pointers, index = hits taken
KRoolLastStandPhaseScripts:
	db $70, $1a, $70, $4c, $70, $8e, $70, $f4, $71, $3e
ELIF _PROTO

KRoolDuelPhaseScripts_2:
	db $71, $39, $71, $5b, $71, $9b, $71, $c3, $72, $0d

Data_05_6fe7_Proto:
	db $6f, $f1, $70, $23, $70, $65, $70, $cb, $71, $15
ELIF _JPPROTO

Data_05_6d51_JPProto:
	db $6e, $ad, $6e, $cf, $6f, $0f, $6f, $37, $6f, $81

Data_05_6d5b_JPProto:
	db $6d, $65, $6d, $97, $6d, $d9, $6e, $3f, $6e, $89
ELIF _JP

Data_05_6ccb_JP:
	db $6e, $27, $6e, $49, $6e, $89, $6e, $b1, $6e, $fb

Data_05_6cd5_JP:
	db $6c, $df, $6d, $11, $6d, $53, $6d, $b9, $6e, $03
ENDC

; boss script: (state, parameter) pairs; phases at 701A, 704C, 708E, 70F4, 713E
KRoolLastStandScript:
	db $00, $32, $03, $be, $02, $00, $00, $28, $03, $de, $02, $00, $03, $be, $00, $14
	db $09, $1e, $00, $14, $09, $14, $00, $14, $03, $ae, $02, $00, $00, $1e, $09, $1e
	db $00, $14, $09, $14, $00, $14, $05, $00, $00, $3c, $03, $be, $02, $00, $00, $28
	db $01, $d4, $08, $00, $06, $00, $00, $0a, $03, $be, $02, $00, $00, $14, $09, $1e
	db $00, $14, $09, $28, $00, $14, $09, $11, $00, $14, $09, $32, $00, $14, $09, $3c
	db $00, $1e, $03, $de, $02, $00, $00, $14, $03, $be, $09, $1e, $00, $14, $09, $28
	db $00, $14, $09, $11, $00, $14, $09, $32, $00, $14, $09, $3c, $00, $1e, $05, $00
	db $00, $14, $01, $c4, $08, $00, $06, $00, $00, $28, $03, $ce, $02, $00, $00, $14
	db $03, $de, $02, $00, $00, $14, $03, $de, $00, $1e, $04, $23, $00, $1e, $04, $23
	db $00, $1e, $03, $be, $04, $28, $00, $1e, $04, $28, $00, $1e, $03, $de, $04, $23
	db $00, $28, $04, $23, $00, $28, $03, $de, $02, $00, $00, $14, $03, $de, $00, $1e
	db $04, $23, $00, $1e, $04, $23, $00, $1e, $03, $be, $04, $28, $00, $1e, $04, $28
	db $00, $1e, $03, $de, $04, $23, $00, $28, $04, $23, $00, $28, $05, $00, $03, $be
	db $02, $00, $00, $14, $02, $00, $00, $14, $01, $9e, $08, $00, $06, $00, $00, $0a
	db $03, $be, $02, $00, $00, $14, $09, $28, $00, $0a, $03, $ae, $00, $0a, $09, $32
	db $00, $1e, $09, $14, $00, $0a, $03, $be, $00, $0a, $09, $1e, $00, $32, $03, $ae
	db $02, $00, $00, $14, $09, $1e, $00, $0a, $03, $de, $00, $1e, $04, $32, $00, $1e
	db $04, $1e, $00, $0a, $03, $be, $00, $0a, $09, $28, $00, $0a, $02, $00, $05, $00
	db $00, $3c, $01, $ba, $08, $00, $06, $00, $00, $0a, $03, $be, $09, $28, $09, $32
	db $00, $0a, $03, $de, $02, $00, $00, $0a, $03, $be, $09, $28, $09, $32, $00, $64
	db $07, $00, $00, $64, $00, $64, $00, $64

; boss script: phases at 7162, 7184, 71C4, 71EC, 7236
KRoolDuelScript:
	db $00, $32, $03, $ae, $02, $00, $00, $14, $04, $32, $00, $14, $03, $ae, $02, $00
	db $00, $1e, $04, $32, $00, $14, $05, $00, $00, $3c, $03, $ae, $02, $00, $00, $28
	db $01, $de, $08, $00, $06, $00, $00, $0a, $03, $ae, $02, $00, $03, $ae, $00, $14
	db $04, $32, $03, $be, $00, $14, $04, $28, $03, $ce, $00, $14, $04, $1e, $00, $14
	db $03, $ae, $00, $14, $02, $00, $00, $14, $03, $ae, $00, $14, $04, $32, $03, $be
	db $00, $14, $04, $28, $03, $ce, $00, $14, $04, $1e, $00, $3c, $05, $00, $00, $28
	db $01, $c4, $08, $00, $06, $00, $00, $0a, $03, $ae, $02, $00, $00, $14, $03, $ae
	db $02, $00, $00, $14, $03, $ce, $00, $14, $04, $28, $00, $14, $04, $1e, $00, $14
	db $04, $14, $00, $3c, $05, $00, $00, $3c, $01, $dc, $08, $00, $06, $00, $00, $0a
	db $03, $ae, $02, $00, $00, $14, $04, $28, $00, $0a, $03, $ce, $00, $0a, $04, $32
	db $00, $1e, $04, $32, $00, $0a, $03, $ae, $00, $0a, $04, $28, $00, $32, $03, $ae
	db $02, $00, $00, $14, $04, $28, $00, $0a, $03, $ce, $00, $0a, $04, $32, $00, $1e
	db $04, $32, $00, $0a, $03, $ae, $00, $0a, $04, $28, $00, $0a, $02, $00, $05, $00
	db $00, $3c, $01, $ba, $08, $00, $06, $00, $00, $0a, $07, $00, $00, $64, $00, $64
	db $00, $64
IF _US || _REVA

; animation script (sprite $69)
KRoolIdleAnim:
	db $81, $69, $03, $07, $0b, $0f, $0f, $0f, $0f, $0f, $0f, $0b, $07, $03, $80, $72
	db $44

; animation script
KRoolBounceAnim:
	db $84, $08, $13, $17, $13, $17, $13, $17, $13, $17, $13, $16, $83, $72, $57, $82
	db $00, $00, $91, $00, $97, $00, $85, $8f, $80, $72, $44

; animation script
KRoolHurtAnim:
	db $84, $03, $13, $17, $83, $72, $72, $85, $8f, $80, $72, $44

; animation script, flips halfway
KRoolTurnAnim:
	db $11, $15, $90, $15, $11, $80, $72, $44

; animation script
KRoolFireAnim:
	db $1b, $80, $72, $44

; frames 0-3, then a jump to itself; no reference
KRoolAnim1_Unused:
	db $03, $07, $0b, $0f, $80, $72, $8c

; knocked-away sequence shaped like BleakDefeatAnim; no reference
KRoolAnim2_Unused:
	db $97, $bd, $91, $dd, $17, $82, $ec, $0a, $17, $17, $17, $17, $95
ELIF _PROTO

; animation script (sprite $69)
KRoolIdleAnim:
	db $81, $69, $03, $07, $0b, $0f, $0f, $0f, $0f, $0f, $0f, $0b, $07, $03, $80, $72
	db $1b

KRoolBounceAnim_2:
	db $84, $08, $13, $17, $13, $17, $13, $17, $13, $17, $13, $16, $83, $72, $2e, $82
	db $00, $00, $91, $00, $97, $00, $85, $8f, $80, $72, $1b

Data_05_7247_Proto:
	db $84, $03, $13, $17, $83, $72, $49, $85, $8f, $80, $72, $1b

Data_05_7253_Proto:
	db $11, $15, $90, $15, $11, $80, $72, $1b

Data_05_725b_Proto:
	db $1b, $80, $72, $1b, $03, $07, $0b, $0f, $80, $72, $63

; knocked-away sequence shaped like BleakDefeatAnim; no reference
KRoolAnim2_Unused:
	db $97, $bd, $91, $dd, $17, $82, $ec, $0a, $17, $17, $17, $17, $95
ELIF _JPPROTO

Data_05_6f8f_JPProto:
	db $81, $69, $03, $07, $0b, $0f, $0f, $0f, $0f, $0f, $0f, $0b, $07, $03, $80, $6f
	db $8f

Data_05_6fa0_JPProto:
	db $84, $08, $13, $17, $13, $17, $13, $17, $13, $17, $13, $16, $83, $6f, $a2, $82
	db $00, $00, $91, $00, $97, $00, $85, $8f, $80, $6f, $8f

Data_05_6fbb_JPProto:
	db $84, $03, $13, $17, $83, $6f, $bd, $85, $8f, $80, $6f, $8f

Data_05_6fc7_JPProto:
	db $11, $15, $90, $15, $11, $80, $6f, $8f

Data_05_6fcf_JPProto:
	db $1b, $80, $6f, $8f, $03, $07, $0b, $0f, $80, $6f, $d7, $97, $bd, $91, $dd, $17
	db $82, $ec, $0a, $17, $17, $17, $17, $95
ELIF _JP

Data_05_6f8f_JPProto:
	db $81, $69, $03, $07, $0b, $0f, $0f, $0f, $0f, $0f, $0f, $0b, $07, $03, $80, $6f
	db $09

Data_05_6f1a_JP:
	db $84, $08, $13, $17, $13, $17, $13, $17, $13, $17, $13, $16, $83, $6f, $1c, $82
	db $00, $00, $91, $00, $97, $00, $85, $8f, $80, $6f, $09

Data_05_6f35_JP:
	db $84, $03, $13, $17, $83, $6f, $37, $85, $8f, $80, $6f, $09

Data_05_6f41_JP:
	db $11, $15, $90, $15, $11, $80, $6f, $09

Data_05_6f49_JP:
	db $1b, $80, $6f, $09, $03, $07, $0b, $0f, $80, $6f, $51, $97, $bd, $91, $dd, $17
	db $82, $ec, $0a, $17, $17, $17, $17, $95
ENDC

; object $50
BleakInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 1, [hl]
	xor a, a
	ld [wBossVar1], a
	ld [wBossVulnerable], a
	ld [wMapAutoWalkTable], a
	ld bc, BleakScript
	call BossSetScript
	ld c, $05
	call SetObjectCollisionType
	ld bc, BleakIdleAnim
	jp SetObjectAnimation

; object $50
BleakUpdate:
	ld h, d
	ld l, e
	ld de, Data_05_72d6
	push hl
	call BossRunState
	pop hl
	push hl
	call BleakCheckHit
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_72d6:
	dwbe BleakWait
	dwbe BleakAim
	dwbe BleakThrow
	dwbe BleakDefeat
	dwbe BleakSpawnBarrel
	dwbe BleakJump
	dwbe BossScriptJump
	dwbe BleakHurt

; state 0
BleakWait:
	ld a, c
	add a, $04
	ld c, a
	pop hl
	bit 4, e
	jr nz, .l72f6
	ld a, [bc]
	and a, a
	ret nz
	ld a, $0f
	ld [hl], a
	ret
.l72f6:
	res 4, e
	ld [hl], e
	dec c
	dec c
	ld a, [bc]
	inc c
	inc c
	ld [bc], a
	ret

; state 1: steps the pose toward the parameter (0-4) and closes the vulnerable phase
BleakAim:
	pop hl
	res 4, e
	ld [hl], e
	xor a, a
	ld [wBossVulnerable], a
	ld a, [wDE9E]
	and a, $03
	ret nz
	inc bc
	inc bc
	ld a, [bc]
	ld e, a
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, $0f
	cp a, e
	jr z, .l7323
	jr c, .l7320
	dec a
	dec a
.l7320:
	inc a
	ld [hl], a
	ret
.l7323:
	ld a, l
	add a, $11
	ld l, a
	ld a, $0f
	ld [hl], a
	ret

; state 7
BleakHurt:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, $1a
	ld [wSfxRequest1], a
IF _US || _REVA
	ld bc, BleakHurtAnim
ELIF _PROTO
	ld bc, BleakHurtAnim_2
ELIF _JPPROTO
	ld bc, BleakHurtAnim_3
ELIF _JP
	ld bc, BleakHurtAnim_4
ENDC
	jp SetObjectAnimation

; state 3
BleakDefeat:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	res 0, [hl]
	set 1, [hl]
	ld c, $00
	call SetObjectCollisionType
	ld bc, BleakDefeatAnim
	call SetObjectAnimation
	jp BossDefeated

; state 5: hops; vulnerable from here until the next aim
BleakJump:
	pop hl
	bit 4, e
	jr nz, .l737a
	ld a, $01
	ld [wBossVulnerable], a
	ld a, l
	add a, $f6
	ld l, a
	bit 7, [hl]
	ret nz
	ld a, l
	add a, $04
	ld l, a
	bit 0, [hl]
	ret z
	ld a, l
	add a, $06
	ld l, a
	ld a, $0f
	ld [hl], a
	ret
.l737a:
	res 4, e
	ld [hl], e
IF _US || _REVA
	ld bc, BleakJumpAnim
ELIF _PROTO
	ld bc, Data_05_757a_Proto
ELIF _JPPROTO
	ld bc, Data_05_72ee_JPProto
ELIF _JP
	ld bc, Data_05_7268_JP
ENDC
	jp SetObjectAnimation

; state 2: object $51 with speed and position taken from the pose
BleakThrow:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, $0f
	sla a
	ld b, a
	sla a
	add a, b
	push hl
	ld hl, BleakThrowTable
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, hSpawnParam0
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	pop hl
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ld a, $04
	ld [wSfxRequest1], a
	ld a, $51
	jp SpawnObject

; 5 poses x (X speed, Y speed, X.be, Y.be) for object $51
BleakThrowTable:
	db $05, $92, $00, $44, $00, $a6, $0b, $97, $00, $4b, $00, $a9, $17, $a6, $00, $4f
	db $00, $a9, $33, $bc, $00, $53, $00, $ae, $48, $c6, $00, $56, $00, $b3

; state 4: drops a barrel unless one exists
BleakSpawnBarrel:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	push hl
	ld hl, wC11E
	ld e, $08
	ld b, $00
.l73ef:
	ld a, [hl]
	cp a, $0d
	jr nz, .l7400
	push hl
	ld a, l
	and a, $e0
	ld l, a
	ld a, [hl]
	pop hl
	cp a, $ff
	jr z, .l7400
	inc b
.l7400:
	ld a, l
	add a, $20
	ld l, a
	dec e
	jr nz, .l73ef
	pop hl
	ld a, b
	and a, a
	jr nz, BleakAdvanceScript
	ld a, l
	and a, $e0
	add a, $09
	ld bc, $00ca
	ld de, $00a2
	call BleakAdvanceScript
	ld a, $0e
	jp SpawnObject

; same as BossAdvanceScript
BleakAdvanceScript:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret

; a barrel hit in the vulnerable phase selects the next script
BleakCheckHit:
	ld a, [wBossVulnerable]
	and a, a
	ret z
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	bit 3, [hl]
	ret z
	xor a, a
	ld [wBossVulnerable], a
	ld a, [wMapAutoWalkTable]
	inc a
	ld [wMapAutoWalkTable], a
	sla a
IF _US || _REVA
	ld de, BleakPhaseScripts
ELIF _PROTO
	ld de, BleakPhaseScripts_2
ELIF _JPPROTO
	ld de, BleakPhaseScripts_3
ELIF _JP
	ld de, BleakPhaseScripts_4
ENDC
	add a, e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld a, [de]
	ld [wTemp], a
	inc de
	ld a, [de]
	ld [wTemp2], a
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [wTemp]
	ld [bc], a
	inc bc
	ld a, [wTemp2]
	ld [bc], a
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret
IF _US || _REVA

; 5 big-endian script pointers, index = hits taken
BleakPhaseScripts:
	db $74, $7c, $74, $ac, $74, $f4, $75, $3e, $75, $96
ELIF _PROTO

BleakPhaseScripts_2:
	db $74, $53, $74, $83, $74, $cb, $75, $15, $75, $6d
ELIF _JPPROTO

BleakPhaseScripts_3:
	db $71, $c7, $71, $f7, $72, $3f, $72, $89, $72, $e1
ELIF _JP

BleakPhaseScripts_4:
	db $71, $41, $71, $71, $71, $b9, $72, $03, $72, $5b
ENDC

; boss script: phases at 747C, 74AC, 74F4, 753E, 7596
BleakScript:
	db $00, $28, $01, $00, $02, $00, $00, $28, $01, $02, $02, $00, $00, $28, $01, $03
	db $02, $00, $00, $28, $04, $00, $05, $00, $00, $0a, $05, $00, $00, $0a, $05, $00
	db $00, $0a, $05, $00, $00, $0a, $05, $00, $00, $0a, $05, $00, $00, $0a, $06, $d0
	db $07, $00, $01, $00, $02, $00, $00, $0a, $01, $01, $02, $00, $00, $0a, $01, $02
	db $02, $00, $00, $0a, $01, $04, $00, $28, $01, $04, $02, $00, $00, $28, $01, $03
	db $02, $00, $00, $28, $01, $02, $02, $00, $00, $28, $01, $01, $02, $00, $00, $28
	db $04, $00, $05, $00, $00, $0a, $05, $00, $00, $0a, $05, $00, $00, $0a, $05, $00
	db $00, $0a, $05, $00, $00, $0a, $06, $ce, $07, $00, $01, $00, $02, $00, $00, $0a
	db $01, $01, $02, $00, $00, $0a, $01, $02, $02, $00, $00, $0a, $01, $04, $00, $28
	db $01, $00, $02, $00, $00, $28, $01, $01, $02, $00, $00, $28, $01, $02, $02, $00
	db $00, $28, $01, $03, $02, $00, $00, $28, $01, $04, $02, $00, $00, $28, $04, $00
	db $05, $00, $00, $0a, $05, $00, $00, $0a, $05, $00, $00, $0a, $05, $00, $00, $0a
	db $06, $cc, $07, $00, $01, $00, $02, $00, $00, $0a, $01, $01, $02, $00, $00, $0a
	db $01, $02, $02, $00, $00, $0a, $01, $04, $00, $28, $01, $00, $02, $00, $00, $28
	db $01, $01, $02, $00, $00, $28, $01, $02, $02, $00, $00, $28, $01, $03, $02, $00
	db $00, $28, $01, $04, $02, $00, $00, $28, $01, $02, $02, $00, $00, $28, $01, $01
	db $02, $00, $00, $3c, $01, $04, $02, $00, $00, $28, $04, $00, $05, $00, $00, $0a
	db $05, $00, $00, $0a, $05, $00, $00, $0a, $06, $be, $03, $00

; animation script (sprite $68)
BleakIdleAnim:
	db $81, $68, $00, $95
IF _US || _REVA

; animation script
BleakHurtAnim:
	db $17, $17, $85, $8f, $80, $75, $98

; animation script
BleakJumpAnim:
	db $97, $d8, $82, $00, $28, $80, $75, $98
ELIF _PROTO

BleakHurtAnim_2:
	db $17, $17, $85, $8f, $80, $75, $6f

Data_05_757a_Proto:
	db $97, $d8, $82, $00, $28, $80, $75, $6f
ELIF _JPPROTO

BleakHurtAnim_3:
	db $17, $17, $85, $8f, $80, $72, $e3

Data_05_72ee_JPProto:
	db $97, $d8, $82, $00, $28, $80, $72, $e3
ELIF _JP

BleakHurtAnim_4:
	db $17, $17, $85, $8f, $80, $72, $5d

Data_05_7268_JP:
	db $97, $d8, $82, $00, $28, $80, $72, $5d
ENDC

; animation script, ends in despawn-type command $95
BleakDefeatAnim:
	db $97, $bd, $91, $dd, $17, $82, $ec, $0a, $17, $17, $17, $17, $95

; object $4D
KaosInit:
	ld h, d
	ld l, e
	xor a, a
	ld [wShopScriptPtr], a
	ld [wBossVar1], a
	ld bc, KaosScript
	call BossSetScript
	ld c, $03
	call SetObjectCollisionType
IF _US || _REVA
	ld bc, KaosIdleAnim
ELIF _PROTO
	ld bc, KaosIdleAnim_2
ELIF _JPPROTO
	ld bc, KaosIdleAnim_3
ELIF _JP
	ld bc, KaosIdleAnim_4
ENDC
	jp SetObjectAnimation

; object $4D
KaosUpdate:
	ld h, d
	ld l, e
	ld de, Data_05_75e8
	push hl
	call BossRunState
	pop hl
	push hl
	call KaosCheckHit
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_75e8:
	dwbe KaosWait
	dwbe KaosFireFromCenter
	dwbe KaosFireFromSide
	dwbe KaosDefeat
	dwbe KaosPatrolPathB
	dwbe KaosPatrolPathA
	dwbe BossScriptJump
	dwbe KaosFinalPath

; state 0
KaosWait:
	ld a, c
	add a, $04
	ld c, a
	pop hl
	bit 4, e
	jr nz, .l7608
	ld a, [bc]
	and a, a
	ret nz
	ld a, $0f
	ld [hl], a
	ret
.l7608:
	res 4, e
	ld [hl], e
	dec c
	dec c
	ld a, [bc]
	inc c
	inc c
	ld [bc], a
	ret

; state 2: object $4F, 14 px left or right, 8 px down
KaosFireFromSide:
	pop hl
	bit 4, e
	ret z
	inc c
	inc c
	ld a, [bc]
	ld [wTemp], a
	dec c
	dec c
	ldh [hSpawnParam0], a
	res 4, e
	ld [hl], e
	ld c, $03
	call SetObjectCollisionType
	ld bc, KaosFireAnim
	call SetObjectAnimation
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ld h, d
	ld l, e
	ld e, $08
	ld d, $00
	add hl, de
	push hl
	pop de
	ld h, b
	ld l, c
	ld bc, $000e
	ld a, [wTemp]
	and a, a
	jr z, .l765b
	ld bc, hFFF2
.l765b:
	add hl, bc
	push hl
	pop bc
	ld a, $04
	ld [wSfxRequest1], a
	ld a, $4f
	jp SpawnObject

; state 1: object $4E at his own position
KaosFireFromCenter:
	pop hl
	bit 4, e
	ret z
	inc c
	inc c
	ld a, [bc]
	dec c
	dec c
	ldh [hSpawnParam0], a
	res 4, e
	ld [hl], e
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ld a, $04
	ld [wSfxRequest1], a
	ld a, $4e
	jp SpawnObject

; state 3
KaosDefeat:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	res 0, [hl]
	set 1, [hl]
	ld c, $00
	call SetObjectCollisionType
IF _US || _REVA
	ld bc, KaosDefeatAnim
ELIF _PROTO
	ld bc, KaosDefeatAnim_2
ELIF _JPPROTO
	ld bc, KaosDefeatAnim_3
ELIF _JP
	ld bc, KaosDefeatAnim_4
ENDC
	call SetObjectAnimation
	jp BossDefeated

; stomp on Kaos while he is stationary; harmful to touch from below
KaosCheckHit:
	ld a, [wShopScriptPtr]
	and a, a
	ret nz
	ld a, l
	add a, $16
	ld l, a
	ld a, [hl]
	swap a
	and a, $0f
	cp a, $00
	ret z
	push hl
	ld a, l
	swap a
	and a, $0e
	ld c, a
	ld b, $00
	ld hl, hFFB8
	add hl, bc
	ld a, [hl+]
	ld c, $03
	bit 7, a
	jr z, .l76de
	ld c, $05
	pop hl
	jp SetObjectCollisionType
.l76de:
	pop hl
	call SetObjectCollisionType
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	bit 1, [hl]
	ret z
	ld a, [wBossVar1]
IF _JP
	cp a, $03
	ret nc
ENDC
	inc a
	ld [wBossVar1], a
	sla a
IF _US || _REVA
	ld de, KaosPhaseScripts
ELIF _PROTO
	ld de, Data_05_7704_Proto
ELIF _JPPROTO
	ld de, Data_05_7478_JPProto
ELIF _JP
	ld de, Data_05_73f5_JP
ENDC
	add a, e
	ld e, a
	ld a, d
	adc a, $00
	ld d, a
	ld a, [de]
	ld [wTemp], a
	inc de
	ld a, [de]
	ld [wTemp2], a
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [wTemp]
	ld [bc], a
	inc bc
	ld a, [wTemp2]
	ld [bc], a
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ld c, $00
	call SetObjectCollisionType
	ld bc, KaosHurtAnim
	jp SetObjectAnimation

; unreachable ret after a tail jump
KaosStrayRet:
	db $c9
IF _US || _REVA

; 4 big-endian script pointers, index = hits taken
KaosPhaseScripts:
	db $77, $f6, $78, $1e, $78, $46, $78, $6c
ELIF _PROTO

Data_05_7704_Proto:
	db $77, $cd, $77, $f5, $78, $1d, $78, $43
ELIF _JPPROTO

Data_05_7478_JPProto:
	db $75, $41, $75, $69, $75, $91, $75, $b7
ELIF _JP

Data_05_73f5_JP:
	db $74, $be, $74, $e6, $75, $0e, $75, $34
ENDC

; state 5: flies KaosPathA
KaosPatrolPathA:
	pop hl
	bit 4, e
	jr nz, .l774f
	push hl
	call BossFollowPath
	pop hl
	and a, a
	ret z
	ld a, $0f
	ld [hl], a
	ld a, l
	add a, $f3
	ld l, a
	xor a, a
	ld [wShopScriptPtr], a
	ld [hl+], a
	ld [hl], a
	ret
.l774f:
	res 4, e
	ld [hl], e
	ld a, $01
	ld [wShopScriptPtr], a
	ld c, $05
	call SetObjectCollisionType
IF _US || _REVA
	ld bc, KaosIdleAnim
ELIF _PROTO
	ld bc, KaosIdleAnim_2
ELIF _JPPROTO
	ld bc, KaosIdleAnim_3
ELIF _JP
	ld bc, KaosIdleAnim_4
ENDC
	call SetObjectAnimation
	ld bc, KaosPathA
	ld de, KaosPathA
	jp BossSetPath

; (X, Y) in 8-px units, $FF ends
KaosPathA:
	db $11, $19, $11, $1f, $08, $1f, $11, $1f, $1b, $1f, $11, $1f, $11, $17, $ff

; state 7: flies KaosPathFinal
KaosFinalPath:
	pop hl
	bit 4, e
	jr nz, .l7791
	push hl
	call BossFollowPath
	pop hl
	and a, a
	ret z
	ld a, $0f
	ld [hl], a
	ld a, l
	add a, $f3
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl], a
	ret
.l7791:
	res 4, e
	ld [hl], e
	ld c, $00
	call SetObjectCollisionType
	ld bc, KaosPathFinal
	ld de, KaosPathFinal
	jp BossSetPath

; (X, Y) in 8-px units, $FF ends
KaosPathFinal:
	db $11, $1b, $09, $1b, $1a, $1b, $09, $1b, $1a, $1b, $11, $1b, $11, $14, $ff

; state 4: flies KaosPathB
KaosPatrolPathB:
	pop hl
	bit 4, e
	jr nz, .l77cb
	push hl
	call BossFollowPath
	pop hl
	and a, a
	ret z
	ld a, $0f
	ld [hl], a
	ld a, l
	add a, $f3
	ld l, a
	xor a, a
	ld [wShopScriptPtr], a
	ld [hl+], a
	ld [hl], a
	ret
.l77cb:
	res 4, e
	ld [hl], e
	ld c, $05
	call SetObjectCollisionType
IF _US || _REVA
	ld bc, KaosIdleAnim
ELIF _PROTO
	ld bc, KaosIdleAnim_2
ELIF _JPPROTO
	ld bc, KaosIdleAnim_3
ELIF _JP
	ld bc, KaosIdleAnim_4
ENDC
	call SetObjectAnimation
	ld a, $01
	ld [wShopScriptPtr], a
	ld bc, KaosPathB
	ld de, KaosPathB
	jp BossSetPath

; (X, Y) in 8-px units, $FF ends
KaosPathB:
	db $11, $20, $08, $20, $1b, $20, $08, $20, $1b, $20, $11, $20, $11, $17, $ff

; boss script: phases at 77F6, 781E, 7846, 786C
KaosScript:
	db $00, $0a, $01, $00, $01, $01, $00, $19, $01, $00, $01, $01, $00, $23, $05, $00
	db $00, $10, $02, $00, $02, $01, $01, $00, $00, $40, $02, $00, $02, $01, $00, $10
	db $01, $01, $00, $40, $05, $00, $06, $d8, $00, $64, $04, $00, $00, $28, $01, $00
	db $01, $01, $00, $14, $05, $00, $00, $0a, $02, $00, $02, $01, $00, $10, $01, $01
IF !_JP
	db $00, $40, $02, $00, $02, $01, $00, $10, $01, $00, $00, $40, $05, $00, $06, $da
	db $00, $64, $04, $00, $00, $28, $01, $00, $01, $01, $00, $14, $05, $00, $02, $00
	db $02, $01, $00, $10, $01, $01, $00, $1e, $02, $00, $02, $01, $00, $10, $01, $00
	db $00, $28, $05, $00, $06, $de, $00, $64, $04, $00, $00, $28, $07, $00, $03, $00
ELIF _JP
	db $00

Data_05_74ff_JP:
	db $40, $02, $00, $02, $01, $00, $10, $01, $00, $00, $40, $05, $00, $06, $da, $00
	db $64, $04, $00, $00, $28, $01, $00, $01, $01, $00, $14, $05, $00, $02, $00, $02
	db $01, $00, $10, $01, $01, $00, $1e, $02, $00, $02, $01, $00, $10, $01, $00, $00
	db $28, $05, $00, $06, $de, $00, $64, $04, $00, $00, $28, $07, $00, $03, $00
ENDC

; animation script: holds frame 0
KaosFireAnim:
	db $00, $95
IF _US || _REVA

; animation script (sprite $64)
KaosIdleAnim:
	db $81, $64, $01, $05, $09, $80, $78, $7a
ELIF _PROTO

KaosIdleAnim_2:
	db $81, $64, $01, $05, $09, $80, $78, $51
ELIF _JPPROTO

KaosIdleAnim_3:
	db $81, $64, $01, $05, $09, $80, $75, $c5
ELIF _JP

KaosIdleAnim_4:
	db $81, $64, $01, $05, $09, $80, $75, $42
ENDC

; animation script
KaosHurtAnim:
	db $81, $64, $84, $08, $82, $14, $00, $91, $14, $01, $0d, $05, $82, $ec, $00, $91
IF _US || _REVA
	db $ec, $0d, $09, $0d, $83, $78, $84, $82, $14, $00, $91, $14, $03, $82, $00, $00
ELIF _PROTO
	db $ec, $0d, $09, $0d, $83, $78, $5b, $82, $14, $00, $91, $14, $03, $82, $00, $00
ELIF _JPPROTO
	db $ec, $0d, $09, $0d, $83, $75, $cf, $82, $14, $00, $91, $14, $03, $82, $00, $00
ELIF _JP
	db $ec, $0d, $09, $0d, $83, $75, $4c, $82, $14, $00, $91, $14, $03, $82, $00, $00
ENDC
	db $91, $00, $95
IF _US || _REVA

; animation script
KaosDefeatAnim:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $78, $aa, $96
ELIF _PROTO

KaosDefeatAnim_2:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $78, $81, $96
ELIF _JPPROTO

KaosDefeatAnim_3:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $75, $f5, $96
ELIF _JP

KaosDefeatAnim_4:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $75, $72, $96
ENDC

; object $3C
BarbosInit:
	ld h, d
	ld l, e
	ld a, $01
	ld [wBossVar1], a
	ld bc, Anim_05_7a33
	call BossSetScript
	ld c, $05
	call SetObjectCollisionType
	ld bc, Anim_05_7a61
	jp SetObjectAnimation

; object $3C
BarbosUpdate:
	ld h, d
	ld l, e
	ld de, Data_05_78db
	push hl
	call BossRunState
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_78db:
	dwbe BarbosWait
	dwbe BarbosSpin
	dwbe BarbosDefeat
	dwbe BarbosHurt
	dwbe BarbosLurchinPhase
	dwbe BarbosFireSpine

; state 0
BarbosWait:
	ld a, c
	add a, $04
	ld c, a
	pop hl
	bit 4, e
	jr nz, .l78f7
	ld a, [bc]
	and a, a
	ret nz
	ld a, $0f
	ld [hl], a
	ret
.l78f7:
	res 4, e
	ld [hl], e
	dec c
	dec c
	ld a, [bc]
	inc c
	inc c
	ld [bc], a
	ret

; state 1: turning animation
BarbosSpin:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld c, $05
	call SetObjectCollisionType
	ld bc, Anim_05_7a65
	jp SetObjectAnimation

; state 3
BarbosHurt:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, $1a
	ld [wSfxRequest1], a
	ld bc, Anim_05_7a80
	jp SetObjectAnimation

; state 2
BarbosDefeat:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	ld c, $00
	call SetObjectCollisionType
	ld bc, Anim_05_7a98
	call SetObjectAnimation
	jp BossDefeated

; state 4: spawns a Lurchin (object $38) and waits until one is knocked into him; respawns it if it is lost
BarbosLurchinPhase:
	pop hl
	bit 4, e
	jr nz, .l7990
	ld a, [wBossVulnerable]
	inc a
	ld [wBossVulnerable], a
	cp a, $03
	jr nz, .l796f
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [bc]
	ld d, a
	inc bc
	ld a, [bc]
	ld e, a
	dec de
	dec de
	dec de
	dec de
	ld a, e
	ld [bc], a
	dec bc
	ld a, d
	ld [bc], a
	ld a, [wBossVar1]
	ld b, $04
	sub a, b
	ld [wBossVar1], a
	ld a, $0f
	ld [hl], a
	ret
.l796f:
	ld a, l
	add a, $f8
	ld l, a
	bit 0, [hl]
	ret z
	res 0, [hl]
	ld a, [wMenuState8E]
	and a, a
	ret z
	xor a, a
	ld [wMenuState8E], a
	ld c, $00
	call SetObjectCollisionType
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret
.l7990:
	res 4, e
	ld [hl], e
	ld a, [wBossVar1]
	ld b, $04
	add a, b
	ld [wBossVar1], a
	ld a, $ff
	ld [wShopScriptPtr], a
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $04
	ld [wSfxRequest1], a
	ld a, $38
	jp SpawnObject

; state 5: object $57, parameter selects one of three directions
BarbosFireSpine:
	pop hl
	bit 4, e
	ret z
	ld e, $0f
	ld [hl], e
	inc c
	inc c
	ld a, [bc]
	ld e, a
	ld d, $00
	push hl
	ld hl, BarbosSpineVelocities
	add hl, de
	ld a, [hl+]
	ldh [hSpawnParam0], a
	ld a, [hl]
	ldh [hSpawnParam1], a
	pop hl
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $04
	ld [wSfxRequest1], a
	ld a, $57
	jp SpawnObject

; 3 x (X speed, Y speed) for object $57
BarbosSpineVelocities:
	db $ec, $f6, $e2, $00, $ec, $0a

; shared end of every boss: completes the level, music $1A, spawns the reward object $15
BossDefeated:
	ld a, [wLevelEndTimer]
	and a, a
	ret nz
	ld a, $2d
	ld [wLevelEndTimer], a
	ld a, $01
	ld [wStageCleared], a
	ld a, $0e
	ld [wSfxRequest1], a
	ld a, $1a
	call PlayMusic
	ld d, $01
	ldh a, [hFFAE]
	ld c, a
	ld b, $00
	ld hl, sA340
	add hl, bc
	ld a, $0a
	ld [$0000], a
	bit 6, [hl]
	jr z, .l7a1d
	ld d, $00
.l7a1d:
	xor a, a
	ld [$0000], a
	ld a, d
	ldh [hSpawnParam0], a
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $15
	jp SpawnObject

Anim_05_7a33:
	frame 0, 3
	frame 2, 5
	frame 0, 4
	frame 0, 3
	frame 1, 3
	frame 0, 3
	frame 0, 6
	frame 0, 3
	frame 0, 4
	frame 0, 3
	frame 1, 4
	frame 0, 3
	frame 1, 4
	frame 1, 3
	frame 1, 4
	frame 0, 5
	frame 0, 3
	frame 7, 5
	frame 1, 3
	frame 0, 3
	frame 0, 6
	frame 0, 3
	frame 0, 4
	frame 0, 3
	frame 1, 4
	frame 0, 3
	frame 1, 4
	frame 1, 3
	frame 1, 4
	frame 0, 5
	frame 0, 3
	frame 7, 5
	frame 1, 3
	frame 0, 3
	frame 0, 6
	frame 0, 3
	frame 1, 4
	frame 0, 3
	frame 1, 4
	frame 1, 3
	frame 1, 4
	frame 0, 5
	frame 0, 3
	frame 10, 3
	frame 0, 5
	frame 0, 3

Anim_05_7a61:
	anim_sprite $1e
	frame 0, 3
	anim_end

Anim_05_7a65:
	anim_sprite $1e
	anim_setloop $03

Anim_05_7a69:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	frame 6, 6
	frame 5, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_loop Anim_05_7a69
	frame 0, 6
	anim_state $8f
	anim_jump Anim_05_7a61

Anim_05_7a80:
	anim_setloop $03

Anim_05_7a82:
	frame 0, 3
	frame 1, 3

Anim_05_7a84:
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 6, 3
	frame 5, 3
	frame 4, 3

Anim_05_7a8d:
	frame 3, 3
	frame 2, 3
	frame 1, 3
	anim_loop Anim_05_7a82
	anim_state $8f
	anim_jump Anim_05_7a61

Anim_05_7a98:
	anim_sprite $1e
	anim_velocity $0a, $00
	frame 1, 5
	frame 2, 5
	frame 3, 5
	frame 4, 5
	frame 5, 5
	frame 6, 5
	frame 7, 5
	anim_setloop $05

Anim_05_7aa6:
	anim_wait $03
	anim_loop Anim_05_7aa6
	anim_despawn

; object $4B
ArichInit:
	ld h, d
	ld l, e
	ld a, $00
	ld [wBossVar1], a
	ld bc, ArichScript
	call BossSetScript
	ld c, $00
	call SetObjectCollisionType
	ld bc, ArichIdleAnim
	jp SetObjectAnimation

; object $4B
ArichUpdate:
	ld h, d
	ld l, e
	ld de, Data_05_7ad5
	push hl
	call BossRunState
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_7ad5:
	dwbe ArichWait
	dwbe ArichReturn
	dwbe ArichDefeat
	dwbe ArichSwoop
	dwbe ArichSpit
	dwbe BossScriptJump
	dwbe ArichBounceAway

; state 6: bounces around the room
ArichBounceAway:
	pop hl
	bit 4, e
	jr nz, .l7af4
	ld a, l
	add a, $ec
	ld l, a
	ld a, $9c
	ld [wTemp], a
	jp BounceOffRoomEdges
.l7af4:
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	set 0, [hl]
	set 1, [hl]
	ld a, l
	add a, $f7
	ld l, a
	ld c, [hl]
	ld a, l
	add a, $05
	ld l, a
	ld b, $f6
	bit 0, c
	jr nz, .l7b10
	ld b, $0a
.l7b10:
	ld a, b
	ld [hl+], a
	ld a, $46
	ld c, $05
	call SetObjectCollisionType
IF _US || _REVA
	ld bc, ArichHurtAnim
ELIF _PROTO
	ld bc, ArichHurtAnim_2
ELIF _JPPROTO
	ld bc, ArichHurtAnim_3
ELIF _JP
	ld bc, ArichHurtAnim_4
ENDC
	jp SetObjectAnimation

; state 0
ArichWait:
	ld a, c
	add a, $04
	ld c, a
	pop hl
	bit 4, e
	jr nz, .l7b2f
	ld a, [bc]
	and a, a
	ret nz
	ld a, $0f
	ld [hl], a
	ret
.l7b2f:
	res 4, e
	ld [hl], e
	dec c
	dec c
	ld a, [bc]
	inc c
	inc c
	ld [bc], a
	ret

; state 1: flies back to the start; parameter 1 uses the hurt animation
ArichReturn:
	pop hl
	bit 4, e
	jr nz, .l7b55
	push hl
	call BossFollowPath
	pop hl
	and a, a
	ret z
	ld a, $0f
	ld [hl], a
	ld a, l
	add a, $f3
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl], a
	ld c, $00
	call SetObjectCollisionType
	ret
.l7b55:
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	res 0, [hl]
	res 1, [hl]
	inc c
	inc c
	ld a, [bc]
	cp a, $01
	jr nz, .l7b6d
IF _US || _REVA
	ld bc, ArichReturnAnim
ELIF _PROTO
	ld bc, ArichReturnAnim_2
ELIF _JPPROTO
	ld bc, ArichReturnAnim_3
ELIF _JP
	ld bc, ArichReturnAnim_4
ENDC
	call SetObjectAnimation
.l7b6d:
	ld bc, ArichReturnPath
	ld de, ArichReturnPath
	jp BossSetPath

; (X, Y) in 8-px units, $FF ends
ArichReturnPath:
	db $11, $0e, $11, $0e, $ff

; state 3: alternates between two attack paths; a stomp breaks the loop
ArichSwoop:
	pop hl
	bit 4, e
	jr nz, .l7bc5
	push hl
	call BossFollowPath
	pop hl
	and a, a
	jr nz, .l7bba
	ld a, l
	add a, $f8
	ld l, a
	bit 0, [hl]
	ret z
	bit 1, [hl]
	ret z
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [bc]
	ld d, a
	inc bc
	ld a, [bc]
	ld e, a
	ld a, $02
	add a, e
	jr nc, .l7ba3
	dec d
.l7ba3:
	ld [bc], a
	dec bc
	ld a, d
	ld [bc], a
	ld a, l
	add a, $08
	ld l, a
	ld a, $0f
	ld [hl], a
	ld c, $00
	call SetObjectCollisionType
IF _US || _REVA
	ld bc, ArichHurtAnim
ELIF _PROTO
	ld bc, ArichHurtAnim_2
ELIF _JPPROTO
	ld bc, ArichHurtAnim_3
ELIF _JP
	ld bc, ArichHurtAnim_4
ENDC
	call SetObjectAnimation
	ret
.l7bba:
	ld a, $0f
	ld [hl], a
	ld a, l
	add a, $f3
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl], a
	ret
.l7bc5:
	res 4, e
	ld [hl], e
IF _US || _PROTO
	ld c, $02
ELIF _REVA || _JPPROTO || _JP
	ld c, $03
ENDC
	call SetObjectCollisionType
	ld bc, ArichSwoopPathA
	ld de, ArichSwoopPathA
	ld a, [wBossVar1]
	cpl
	and a, $01
	ld [wBossVar1], a
	jr z, .l7be4
	ld bc, ArichSwoopPathB
	ld de, ArichSwoopPathB
.l7be4:
	jp BossSetPath

; (X, Y) in 8-px units, $FF ends
ArichSwoopPathA:
	db $11, $06, $0d, $06, $0d, $1a, $11, $06, $17, $06, $17, $17, $11, $0e, $ff

; mirror image of path A
ArichSwoopPathB:
	db $11, $06, $17, $06, $17, $17, $11, $06, $0d, $06, $0d, $1a, $11, $0e, $ff

; state 2
ArichDefeat:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	res 0, [hl]
	ld c, $00
	call SetObjectCollisionType
IF _US || _REVA
	ld bc, ArichDefeatAnim
ELIF _PROTO
	ld bc, ArichDefeatAnim_2
ELIF _JPPROTO
	ld bc, ArichDefeatAnim_3
ELIF _JP
	ld bc, ArichDefeatAnim_4
ENDC
	call SetObjectAnimation
	jp BossDefeated

; state 4: object $4C, parameter = offset into ArichSpitVelocities
ArichSpit:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	push bc
IF _US || _REVA
	ld bc, ArichSpitAnim
ELIF _PROTO
	ld bc, ArichSpitAnim_2
ELIF _JPPROTO
	ld bc, ArichSpitAnim_3
ELIF _JP
	ld bc, ArichSpitAnim_4
ENDC
	call SetObjectAnimation
	pop bc
	inc c
	inc c
	ld a, [bc]
	ld e, a
	ld d, $00
	push hl
IF !_REVA
	ld hl, ArichSpitVelocities
ELIF _REVA
	ld hl, ArichSpitVelocities_2
ENDC
	add hl, de
	ld a, [hl+]
	ldh [hSpawnParam0], a
	ld a, [hl]
	ldh [hSpawnParam1], a
	pop hl
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld de, $0069
	ld a, $04
	ld [wSfxRequest1], a
	ld a, $4c
	jp SpawnObject
IF !_REVA

; 5 x (X speed, Y speed) for object $4C; the fifth (straight down) is never used
ArichSpitVelocities:
	db $05, $0f, $fb, $0f, $0f, $0a, $f1, $0f, $00, $0f
ELIF _REVA

ArichSpitVelocities_2:
	db $05, $0f, $fb, $0f, $0f, $0a, $f1

Data_05_7c5e_RevA:
	db $0f, $00, $0f
ENDC

; adds the signed parameter to the script pointer (always backwards)
BossScriptJump:
	pop hl
	inc c
	inc c
	ld a, [bc]
	ld [wTemp], a
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [bc]
	ld d, a
	inc bc
	ld a, [bc]
	ld e, a
	ld a, [wTemp]
	add a, e
	jr c, .l7c7a
	dec d
.l7c7a:
	ld [bc], a
	dec bc
	ld a, d
	ld [bc], a
	ld a, $0f
	ld [hl], a
	ret

; boss script, one list; every phase loops until a stomp skips the jump
ArichScript:
	db $01, $00, $04, $00, $00, $0a, $04, $02, $00, $64, $03, $00, $05, $f2, $01, $01
	db $06, $00, $01, $00, $04, $00, $00, $0a, $04, $02, $00, $0a, $04, $04, $00, $64
	db $03, $00, $05, $ee, $01, $01, $06, $00, $01, $00, $04, $00, $00, $0a, $04, $02
	db $00, $0a, $04, $04, $00, $0a, $04, $06, $00, $64, $03, $00, $05, $ea, $01, $01
	db $06, $00, $01, $00, $04, $00, $00, $0a, $04, $02, $00, $0a, $04, $04, $00, $0a
	db $04, $06, $00, $28, $04, $04, $00, $0a, $04, $06, $00, $64, $03, $00, $05, $e2
	db $01, $01, $06, $00, $02, $00

; animation script (sprite $4C)
ArichIdleAnim:
	db $81, $4c, $00, $95
IF _US || _REVA

; animation script
ArichSpitAnim:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $7c, $e8

; animation script
ArichReturnAnim:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $7c, $f8, $00, $80, $7c
	db $e8

; animation script
ArichHurtAnim:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $7d, $09, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $7c, $e8

; animation script
ArichDefeatAnim:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $7d, $25, $96
ELIF _PROTO

ArichSpitAnim_2:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $7c, $bf

ArichReturnAnim_2:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $7c, $cf, $00, $80, $7c
	db $bf

ArichHurtAnim_2:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $7c, $e0, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $7c, $bf

ArichDefeatAnim_2:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $7c, $fc, $96
ELIF _JPPROTO

ArichSpitAnim_3:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $7a, $33

ArichReturnAnim_3:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $7a, $43, $00, $80, $7a
	db $33

ArichHurtAnim_3:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $7a, $54, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $7a, $33

ArichDefeatAnim_3:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $7a, $70, $96
ELIF _JP

ArichSpitAnim_4:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $79, $b0

ArichReturnAnim_4:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $79, $c0, $00, $80, $79
	db $b0

ArichHurtAnim_4:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $79, $d1, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $79, $b0

ArichDefeatAnim_4:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $79, $ed, $96
ENDC

; stores script bc in the object's $C2A0 block, clears its variables, state $0F
BossSetScript:
	ld a, l
	and a, $e0
	ld l, a
	push hl
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	pop hl
	ld a, l
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret

; de = state table; state $0F fetches the next two script bytes, then calls the state
BossRunState:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [hl]
	ld [wTemp], a
	cp a, $0f
	jr z, .l7d73
	and a, $0f
	add a, a
	push hl
	add a, e
	jr nc, .l7d68
	inc d
.l7d68:
	ld e, a
	ld a, [de]
	ld h, a
	inc de
	ld a, [de]
	ld l, a
	ld a, [wTemp]
	ld e, a
	jp hl
.l7d73:
	push hl
	ld a, [bc]
	ld h, a
	inc c
	ld a, [bc]
	ld l, a
	inc c
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	ld [bc], a
	dec c
	ld a, l
	ld [bc], a
	dec c
	ld a, h
	ld [bc], a
	pop hl
	ld a, e
	or a, $10
	ld [hl], a
	ret

; spawn helper with offsets b/c mirrored by facing; no caller
SpawnObjectAtOffset_Unused:
	push af
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	bit 0, a
	ld a, d
	jr z, .l7d9b
	dec a
	cpl
.l7d9b:
	ldh [hSpawnParam1], a
	ld a, e
	ldh [hFFD9], a
	ld e, c
	ld d, $00
	bit 7, e
	jr z, .l7da8
	dec d
.l7da8:
	ld c, b
	ld b, $00
	bit 7, c
	jr z, .l7db0
	dec b
.l7db0:
	bit 0, [hl]
	jr z, .l7dba
	ld a, b
	cpl
	ld b, a
	ld a, c
	cpl
	ld c, a
.l7dba:
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	push hl
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	inc l
	push hl
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld d, h
	ld e, l
	pop hl
	pop af
	jp SpawnObject

; bc = path when facing one way, de = the other; starts at the first point
BossSetPath:
	push hl
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	bit 0, [hl]
	jr z, .l7de0
	ld b, d
	ld c, e
.l7de0:
	ld hl, wBossPathPtr
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl], c
	ld a, $ff
	ld [wBossPathNewPoint], a
	pop hl
	ret

; steers toward the current path point; a=1 at the end of the path
BossFollowPath:
	push hl
	ld hl, wBossPathPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [hl+]
	cp a, $ff
	jr z, .l7e78
	ld b, a
	ld a, [hl]
	ld c, a
	pop hl
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	call ReadTileCoord
	sub a, b
	dec a
	cpl
	sla a
	ld b, a
	call ReadTileCoord
	sub a, c
	dec a
	cpl
	sla a
	ld c, a
	ld a, l
	and a, $e0
	add a, $12
	ld l, a
	ld a, [wBossPathNewPoint]
	inc a
	jr z, .l7e6f
	ld a, [hl]
	and a, a
	jr z, .l7e2f
	ld d, a
	xor a, b
	bit 7, a
	ld a, d
	jr z, .l7e2f
	xor a, a
	ld [hl], a
.l7e2f:
	ld e, a
	inc l
	ld a, [hl]
	and a, a
	jr z, .l7e3e
	ld d, a
	xor a, c
	bit 7, a
	ld a, d
	jr z, .l7e3e
	xor a, a
	ld [hl], a
.l7e3e:
	and a, a
	jr nz, .l7e4c
	ld a, b
	bit 7, a
	jr z, .l7e48
	dec a
	cpl
.l7e48:
	cp a, $04
	jr c, .l7e5b
.l7e4c:
	ld a, e
	and a, a
	jr nz, .l7e6d
	ld a, c
	bit 7, a
	jr z, .l7e57
	dec a
	cpl
.l7e57:
	cp a, $06
	jr nc, .l7e6d
.l7e5b:
	push hl
	ld hl, wBossPathPtr
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	inc bc
	inc bc
	ld a, c
	ld [hl-], a
	ld [hl], b
	ld a, $ff
	ld [wBossPathNewPoint], a
	pop hl
.l7e6d:
	xor a, a
	ret
.l7e6f:
	xor a, a
	ld [wBossPathNewPoint], a
	ld [hl], b
	inc l
	ld [hl], c
	xor a, a
	ret
.l7e78:
	ld a, $01
	pop hl
	ret

; reads a big-endian coordinate at hl and divides it by 8
ReadTileCoord:
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	sra d
	rra
	sra d
	rra
	sra d
	rra
	ret

; adds parameter*2 to the script pointer; no caller
BossScriptJumpByWords_Unused:
	ld a, [bc]
	ld h, a
	inc c
	ld a, [bc]
	ld l, a
	inc c
	ld a, [bc]
	add a, a
	ld e, a
	ld d, $00
	bit 7, a
	jr z, .l7e99
	dec d
.l7e99:
	add hl, de
	dec c
	ld a, l
	ld [bc], a
	dec c
	ld a, h
	ld [bc], a
	ret
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld a, l
	add a, $05
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ret
	ld a, l
	and a, $e0
	add a, $12
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ret

; writes script bc to object +$1A/+$1B, clears the delay
SetObjectAnimation:
	ld a, l
	and a, $e0
	add a, $1a
	ld l, a
	ld [hl], b
	inc l
	ld [hl], c
	inc l
	xor a, a
	ld [hl], a
	ret

; c = new high nibble of object +$16
SetObjectCollisionType:
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	ld a, [hl]
	and a, $0f
	ld b, a
	ld a, c
	swap a
	or a, b
	ld [hl], a
	ret
IF _US

; unused tail of the bank: memory residue, no structure and no reference
Bank05Padding:
	baserom $002d

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _REVA

; unused tail of the bank: memory residue, no structure and no reference
Bank05Padding:
	baserom $0036

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _PROTO

; unused tail of the bank: memory residue, no structure and no reference
Bank05Padding:
	baserom $0056

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _JPPROTO

; unused tail of the bank: memory residue, no structure and no reference
Bank05Padding:
	baserom $0035

Data_05_7c5d_JPProto:
	baserom $02b9

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _JP

Bank05Padding_2:
	ds 184, $00

Data_05_7c5d_JP:
	ds 697, $00

Data_05_7f16_JP:
	ds 101, $00

Data_05_7f7b_JP:
	ds 133, $00
ENDC
