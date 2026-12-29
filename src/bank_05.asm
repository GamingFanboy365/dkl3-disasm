SECTION "Bank 05", ROMX[$4000], BANK[$05]
	db BANK(@)
IF _JPPROTO

Jump_05_4001_jpproto:
	ld a, $31
	call Func_05_5b85
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call Func_05_5a6a
	ld a, $32
	call Func_05_5b85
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
	ld a, [wDE8D]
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
	ld a, [wDE8C]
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
	ld hl, wDC80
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
	ld hl, wDD80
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
	call Func_05_5b85
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call Func_05_5a6a
	ld a, $32
	call Func_05_5b85
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ret
ENDC

Func_05_4001:
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l4011
	call FarRunEndingScene
	xor a, a
	ld [wGameBeaten], a
IF _ENGLISH
	jp Jump_05_5a87
ELIF _JAPANESE
	jp Jump_05_4001_jpproto
ENDC
.l4011:
	call FarRunWorldMap
	ld a, $28
	ldh [hFFA6], a
IF _ENGLISH
	ld a, $01
	call Func_05_6702
	ld a, $00
	call Func_05_6702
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
	call Func_00_3927
	ld hl, $9100
	call Func_00_3724
	ld hl, $9340
	call Func_00_3754
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wTextTileBase], a
	call Func_00_36f1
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
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l40a9_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l40a9_jpproto
	call Func_00_340f
	call Func_00_336d
	call Func_00_378a
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_39b4
	ld hl, wC5CA
	ld d, $04
	call Func_00_397b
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
	call Func_00_2231
	call Func_00_39d6
	call Func_05_417d_JPProto
	call FarRunObjects
	call Func_00_3403
	ld a, [wTextTileBase]
	and a, a
	jr z, .l4138_jpproto
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_3935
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
	ld bc, wC5CA
	ld d, $04
	call Func_00_3935
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l40e8_jpproto
	call Func_00_39ba
	call Func_00_3a31
	xor a, a
	jp Func_00_3998
.l416b_jpproto:
	call Func_00_2231
	call Func_00_39d6
	call FarRunObjects
	call Func_00_3403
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
	ld [wTextTileBase], a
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
	call Func_00_397b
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
	ld [wTextTileBase], a
	ld [wClockFrames], a
	ret

Func_05_41de_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call Func_00_3927
	call Func_00_04d6_JPProto
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wTextTileBase], a
	call Func_00_36f1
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
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l422b_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l422b_jpproto
	call Func_00_340f
	call Func_00_336d
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call Func_00_249f
	call Func_00_378a
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_39b4
	ld hl, wC5CA
	ld d, $04
	call Func_00_397b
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
	call Func_00_2231
	call Func_00_39d6
	call Func_05_430a_JPProto
	call FarRunObjects
	call Func_00_3403
	ld a, [wTextTileBase]
	and a, a
	jr z, .l42c5_jpproto
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_3935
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
	ld bc, wC5CA
	ld d, $04
	call Func_00_3935
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l4275_jpproto
	call Func_00_39ba
	call Func_00_3a31
	xor a, a
	jp Func_00_3998
.l42f8_jpproto:
	call Func_00_2231
	call Func_00_39d6
	call FarRunObjects
	call Func_00_3403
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
	ld [wTextTileBase], a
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
	call Func_00_397b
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
	ld [wTextTileBase], a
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
	db $00, $02, $54, $2e, $42, $45, $43, $48

Data_05_4500_JPProto:
	db "TEL", $ff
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
	call Func_00_3927
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $5bfb
	call Func_00_3b9d_JP
	ld hl, $9100
	call Func_00_3724
	ld hl, $9340
	call Func_00_3754
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wTextTileBase], a
	call Func_00_36f1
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
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l40a9_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l40a9_jpproto
	call Func_00_340f
	call Func_00_336d
	call Func_00_378a
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_37ea_JP
	ld hl, wC5CA
	ld d, $04
	call Func_00_397b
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
	call Func_00_2231
	call Func_00_39d6
	call Func_05_417d_JPProto
	call FarRunObjects
	call Func_00_3403
	ld a, [wTextTileBase]
	and a, a
	jr z, .l4138_jpproto
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_3935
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
	ld bc, wC5CA
	ld d, $04
	call Func_00_3935
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l40e8_jpproto
	call Func_00_3800_JP
	call Func_00_3a31
	jp Unused_00_3988
.l416b_jpproto:
	call Func_00_2231
	call Func_00_39d6
	call FarRunObjects
	call Func_00_3403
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
	ld [wTextTileBase], a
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
	call Func_00_397b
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
	ld [wTextTileBase], a
	ld [wClockFrames], a
	ret

Func_05_41de_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call Func_00_3927
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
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
	ld [wTextTileBase], a
	call Func_00_36f1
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
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l422b_jpproto:
	ld [hl+], a
	dec e
	jr nz, .l422b_jpproto
	call Func_00_340f
	call Func_00_336d
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call Func_00_249f
	call Func_00_378a
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_37ea_JP
	ld hl, wC5CA
	ld d, $04
	call Func_00_397b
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
	call Func_00_2231
	call Func_00_39d6
	call Func_05_430a_JPProto
	call FarRunObjects
	call Func_00_3403
	ld a, [wTextTileBase]
	and a, a
	jr z, .l42c5_jpproto
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_3935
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
	ld bc, wC5CA
	ld d, $04
	call Func_00_3935
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l4275_jpproto
	call Func_00_3800_JP
	call Func_00_3a31
	jp Unused_00_3988
.l42f8_jpproto:
	call Func_00_2231
	call Func_00_39d6
	call FarRunObjects
	call Func_00_3403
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
	ld [wTextTileBase], a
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
	call Func_00_397b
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
	ld [wTextTileBase], a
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
	db $68, $ff, $0a, $fe, $0a, $02, $4d, $48, $44, $73, $4f, $76, $ff, $0a, $fe

Data_05_4904_JP:
	db $0a, $02, $4d, $4a, $76, $48, $4d, $ff
	db $0a, $fe, $0a, $ff
ENDC

Func_05_4033:
	ret

Func_05_4034:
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

Func_05_4052:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hFFE1], a
	ldh [hTimeAttack], a
	ldh [hFFF9], a
	ldh [hShopNoSkip], a
	ld a, $ff
	ld [wDEA1], a
	ld de, $9000
	ld hl, $55fa
	ld a, $14
	call Func_00_3a55
	call Func_00_3927
	ld hl, wC000
	ld d, $14
	call Func_00_397b
	ld bc, $7a00
	ld hl, $9800
	ld a, $1b
	call Func_00_3ab0
	call Func_00_36d7
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call Func_00_39b4
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call Func_00_39e7
.l40a8:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_386b
	call Func_05_4169
	call Func_00_39d6
	call PlayQueuedSfx
	ld b, $90
	call Func_00_3655
	call hFF80
	ld b, $24
	call Func_00_3913
	ld hl, wDE9E
	inc [hl]
	ld a, [hl]
	and a, $3f
	jr nz, .l40db
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr z, .l40fb
.l40db:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l40a8
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call Func_00_39ba
	xor a, a
	jp Func_00_3998
.l40fb:
	call Func_00_3a31
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call Func_00_39ba
	xor a, a
	call Func_00_3998
	ld a, $04
	ldh [hFFAA], a
	xor a, a
	ldh [hFFAB], a
	ldh [hFFB3], a
	ldh [hFFA9], a
	ldh [hFFAD], a
	ldh [hFFE5], a
	dec a
	ldh [hCheckpointLevel], a
	ldh [hFFE1], a
	ld hl, hShopNoSkip
	ld a, [hl]
	and a, $03
	inc [hl]
	ld e, a
	ld hl, Data_05_415d
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl]
	ldh [hFFA6], a
	ld a, e
	sla a
	ld hl, Data_05_4161
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld hl, hFFE2
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld a, $01
	ldh [hFFE4], a
	xor a, a
	ldh [hFFAC], a
	xor a, a
	ld [wDE9E], a
	ld [wGfxPhase], a
	call FarPlayLevel
	jp Func_05_4052

Data_05_415d:
	db $0e, $17, $23, $02

Data_05_4161:
	db $73, $ba, $74, $da, $77, $07, $77, $ab

Func_05_4169:
	ld a, [wDEA2]
	and a, a
	ret z
	swap a
	cp a, $01
	jr z, .l4184
	res 0, a
	and a, a
	ret z
	ld b, a
	ld hl, wD100
	ldh a, [hShopNoSkip]
	ld l, a
	inc a
	ldh [hShopNoSkip], a
	ld [hl], b
	ret
.l4184:
	ld hl, wD100
	ld bc, Data_05_41b8
	call Func_05_4196
	ld bc, Data_05_41be
	call Func_05_4196
	ld bc, Data_05_41c4

Func_05_4196:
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

Data_05_41b8:
	db $04, $04, $04, $08, $02, $01

Data_05_41be:
	db $04, $08, $08, $04, $02, $02

Data_05_41c4:
	db $06, $04, $08, $02, $02, $08, $04, $04, $08, $04, $08, $02, $04, $08, $02, $05
ELIF _REVA

Func_05_4052:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hFFE1], a
	ldh [hTimeAttack], a
	ldh [hFFF9], a
	ldh [hShopNoSkip], a
	ld a, $ff
	ld [wDEA1], a
	ld de, $9000
	ld hl, $55fb
	ld a, $14
	call Func_00_3a55
	call Func_00_3927
	ld hl, wC000
	ld d, $14
	call Func_00_397b
	ld bc, $7a00
	ld hl, $9800
	ld a, $1b
	call Func_00_3ab0
	call Func_00_36d7
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call Func_00_39b4
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call Func_00_39e7
.l40a8:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_386b
	call Func_05_4169
	call Func_00_39d6
	call PlayQueuedSfx
	ld b, $90
	call Func_00_3655
	call hFF80
	ld b, $24
	call Func_00_3913
	ld hl, wDE9E
	inc [hl]
	ld a, [hl]
	and a, $3f
	jr nz, .l40db
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr z, .l40fb
.l40db:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l40a8
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call Func_00_39ba
	xor a, a
	jp Func_00_3998
.l40fb:
	call Func_00_3a31
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call Func_00_39ba
	xor a, a
	call Func_00_3998
	ld a, $04
	ldh [hFFAA], a
	xor a, a
	ldh [hFFAB], a
	ldh [hFFB3], a
	ldh [hFFA9], a
	ldh [hFFAD], a
	ldh [hFFE5], a
	dec a
	ldh [hCheckpointLevel], a
	ldh [hFFE1], a
	ld hl, hShopNoSkip
	ld a, [hl]
	and a, $03
	inc [hl]
	ld e, a
	ld hl, Data_05_415d
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl]
	ldh [hFFA6], a
	ld a, e
	sla a
	ld hl, Data_05_4161_RevA
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld hl, hFFE2
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld a, $01
	ldh [hFFE4], a
	xor a, a
	ldh [hFFAC], a
	xor a, a
	ld [wDE9E], a
	ld [wGfxPhase], a
	call FarPlayLevel
	jp Func_05_4052

Data_05_415d:
	db $0e, $17, $23, $02

Data_05_4161_RevA:
	db $73, $59, $74, $79, $76, $a6, $77, $4a

Func_05_4169:
	ld a, [wDEA2]
	and a, a
	ret z
	swap a
	cp a, $01
	jr z, .l4184
	res 0, a
	and a, a
	ret z
	ld b, a
	ld hl, wD100
	ldh a, [hShopNoSkip]
	ld l, a
	inc a
	ldh [hShopNoSkip], a
	ld [hl], b
	ret
.l4184:
	ld hl, wD100
	ld bc, Data_05_41b8
	call Func_05_4196
	ld bc, Data_05_41be
	call Func_05_4196
	ld bc, Data_05_41c4

Func_05_4196:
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

Data_05_41b8:
	db $04, $04, $04, $08, $02, $01

Data_05_41be:
	db $04, $08, $08, $04, $02, $02

Data_05_41c4:
	db $06, $04, $08, $02, $02, $08, $04, $04, $08, $04, $08, $02, $04, $08, $02, $05
ELIF _JPPROTO

Func_05_4052:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hFFE1], a
	ldh [hTimeAttack], a
	ldh [hFFF9], a
	ldh [hShopNoSkip], a
	ld a, $ff
	ld [wDEA1], a
	ld de, $9000
	ld hl, Jump_05_4def
	ld a, $14
	call Func_00_3a55
	call Func_00_3927
	ld hl, wC000
	ld d, $14
	call Func_00_397b
	ld bc, Data_05_79ff_JPProto
	ld hl, $9800
	ld a, $1b
	call Func_00_3ab0
	call Func_00_36d7
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call Func_00_39b4
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call Func_00_39e7
.l40a8:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_386b
	call Func_05_4169
	call Func_00_39d6
	call PlayQueuedSfx
	ld b, $90
	call Func_00_3655
	call hFF80
	ld b, $24
	call Func_00_3913
	ld hl, wDE9E
	inc [hl]
	ld a, [hl]
	and a, $3f
	jr nz, .l40db
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr z, .l40fb
.l40db:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l40a8
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call Func_00_39ba
	xor a, a
	jp Func_00_3998
.l40fb:
	call Func_00_3a31
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call Func_00_39ba
	xor a, a
	call Func_00_3998
	ld a, $04
	ldh [hFFAA], a
	xor a, a
	ldh [hFFAB], a
	ldh [hFFB3], a
	ldh [hFFA9], a
	ldh [hFFAD], a
	ldh [hFFE5], a
	dec a
	ldh [hCheckpointLevel], a
	ldh [hFFE1], a
	ld hl, hShopNoSkip
	ld a, [hl]
	and a, $03
	inc [hl]
	ld e, a
	ld hl, Data_05_415d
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
	ld hl, hFFE2
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld a, $01
	ldh [hFFE4], a
	xor a, a
	ldh [hFFAC], a
	xor a, a
	ld [wDE9E], a
	ld [wGfxPhase], a
	call FarPlayLevel
	jp Func_05_4052

Data_05_415d:
	db $0e, $17, $23, $02

Data_05_496c_JPProto:
	db $73, $5d, $74, $7d, $76, $aa, $77, $4e

Func_05_4169:
	ld a, [wDEA2]
	and a, a
	ret z
	swap a
	cp a, $01
	jr z, .l4184
	res 0, a
	and a, a
	ret z
	ld b, a
	ld hl, wD100
	ldh a, [hShopNoSkip]
	ld l, a
	inc a
	ldh [hShopNoSkip], a
	ld [hl], b
	ret
.l4184:
	ld hl, wD100
	ld bc, Data_05_41b8
	call Func_05_4196
	ld bc, Data_05_41be
	call Func_05_4196
	ld bc, Data_05_41c4

Func_05_4196:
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

Data_05_41b8:
	db $04, $04, $04, $08, $02, $01

Data_05_41be:
	db $04, $08, $08, $04, $02, $02

Data_05_41c4:
	db $06, $04, $08, $02, $02, $08, $04, $04, $08, $04, $08, $02, $04, $08, $02, $05
ENDC

Func_05_41d4:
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
	jr nz, .l4236
.l4231:
	ld a, $01
	ld [wGameBeaten], a
.l4236:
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

Func_05_4258:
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

Func_05_426a:
	ld a, [wLevelEndTimer]
	and a, a
	jr nz, .l4277
ELIF _JPPROTO
	ret

Func_05_4258:
	ld a, [wLevelEndTimer]
	and a, a
	jr nz, .l4277
ELIF _JP
	ret

Func_05_426a:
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
	ld hl, wDF8F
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

Func_05_429b:
	ld a, e
	cp a, l
	jp z, .l43d6
	ld a, [de]
	inc a
	jp z, .l43d6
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
	jp .l43db
.l42ca:
	pop de
	push de
	ld a, e
	add a, $17
	ld e, a
	ld a, [de]
	dec e
	bit 4, a
	jp nz, .l43d4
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
	jp .l43d4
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
	ld [wTeleporting], a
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
	jr z, .l43d4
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
	jr nz, .l43d4
	ld a, e
	add a, $f8
	ld e, a
	inc e
	ld a, [de]
	set 0, a
	set 3, a
	ld [de], a
	jr .l43d4
.l43a1:
	cp a, $09
	jr nz, .l43b4
	ld a, e
	add a, $08
	ld e, a
	ld a, [de]
	cp a, $29
	jr nz, .l43d4
	ld a, e
	add a, $f8
	ld e, a
	jr .l43c0
.l43b4:
	cp a, $0e
	jr z, .l43c0
	sub a, $02
	jr c, .l43d4
	cp a, $06
	jr nc, .l43d4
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
.l43d4:
	pop de
	pop bc
.l43d6:
	ld a, e
	add a, $20
	ld e, a
	ret
.l43db:
	ld a, [wTemp]
	bit 0, a
	jr nz, .l43fa
	ld a, [de]
	sub a, b
	add a, $09
	cp a, $12
	jr nc, .l43d4
	inc de
	ld a, [de]
	sub a, c
	push hl
	ld hl, wTemp2
	add a, [hl]
	pop hl
	cp a, $19
	jr nc, .l43d4
	jp .l42ca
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
	jr nc, .l43d4
	inc de
	ld a, [de]
	sub a, c
	add a, $0f
	cp a, $1b
	jr nc, .l43d4
	jp .l42ca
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
	jr nc, .l43d4
	inc de
	ld a, [de]
	sub a, c
	add a, $11
	cp a, $1c
	jp nc, .l43d4
	jp .l42ca

Func_05_4444:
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
	call Func_00_249f
.l445a:
	xor a, a
	ld [wPlatformTimer], a
	ld [wPlatformSlot], a
	ld [wClimbingOntoRope], a
	ld [wPlayerLeaving], a
	ld [wStageCleared], a
	ld [wFlatFloorMode], a
	ld [wGameBeaten], a
	ld [wC5F4], a
	ld [wLevelEndTimer], a
	ld [wC5F0], a
	ldh [hFFF0], a
	ldh [hFFFA], a
	ldh [hBonusEndTimer], a
	ld [wExitLevel], a
	ldh [hOnRopeOrPlatform], a
	dec a
	ld [wExitCode], a
	call Func_05_477b
	ld a, $ff
	ld [wDrawnBananas], a
	ld a, $07
	ldh [rWX], a
	ldh a, [hHudLine]
	dec a
	ldh [rWY], a
	ret

Func_05_449a:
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

Func_05_44b9:
	ldh a, [hTimeAttack]
	and a, a
	ret nz
	ld hl, wDF50
	ld a, [hl]
	and a, a
	jr z, .l44c8
	dec a
	ld [hl], a
	jr .l44d1
.l44c8:
	ld hl, wDF53
	ld a, [hl]
	and a, a
	jr z, .l44d1
	dec a
	ld [hl], a
.l44d1:
	ld a, [wGfxPhase]
	and a, a
	jr z, .l453f
	ld hl, wDF52
	ld a, [hl]
	ld d, a
	ld a, [wDF51]
	cp a, d
	jr z, .l453f
	ld [hl], a
	ld a, [wDF54]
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
	ld a, [wDF51]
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
	call Func_00_3423
	and a, a
	pop hl
	jr nz, .l453a
	ld bc, $0020
	add hl, bc
	ld b, h
	ld c, l
	ld a, [wDF51]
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
	call Func_00_3423
	and a, a
	jr nz, .l453a
	ld a, $01
	ld [wDF55], a
	jr .l453f
.l453a:
	ld hl, wDF50
	inc [hl]
	ret
.l453f:
	ld a, [wDF55]
	and a, a
	ret z
	ld a, [wDF53]
	and a, a
	jr z, .l455f
	sub a, $0a
	ld e, a
	ld a, [wDF54]
	and a, a
	ret z
	ld h, a
IF _JP
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
	ld d, $58
	ld l, $00
	ld bc, Data_05_456f
	ld a, $02
	jp Func_00_2192
.l455f:
	ld a, [wDF54]
	and a, a
	ret z
	call Func_00_273d
	xor a, a
	ld [wDF54], a
	ld [wDF55], a
	ret

Data_05_456f:
	db $00, $fc, $00, $08
IF !_PROTO

Func_05_4573:
	ld hl, hFFB1
	xor a, a
	ld [hl+], a
	ld [hl], a
	ld [wClockFrames], a
	ld hl, wC5F9
	ld a, $ff
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ret
ENDC

Func_05_4585:
	ldh a, [hTimeAttack]
	and a, a
	jp z, Jump_05_461a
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
	ld hl, wC5F9
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
.l45a5:
	ld hl, $8e20
	ld a, [wC5F9]
	ld c, a
	ldh a, [hFFB1]
	call Func_05_45fb
	ld a, [wC5FA]
	swap a
	and a, $0f
	ld c, a
	ldh a, [hFFB2]
	swap a
	call Func_05_45fb
	ld a, [wC5FA]
	and a, $0f
	ld c, a
	ldh a, [hFFB2]
	call Func_05_45fb
	ld a, [wC5FB]
	swap a
	and a, $0f
	ld c, a
	ld a, [wClockFrames]
	ld e, a
	ld d, $00
	push hl
	ld hl, Data_05_4642
	add hl, de
	ld a, [hl]
	pop hl
	ld [wC5FB], a
	push af
	swap a
	call Func_05_45fb
	ld c, $ff
	pop af
	call Func_05_45fb
	ld hl, hFFB1
	ld bc, wC5F9
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ret

Func_05_45fb:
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
	call Func_00_1d54
	pop hl
.l4611:
	ld a, l
	add a, $10
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ret

Jump_05_461a:
	ld hl, wDED4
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

Data_05_4642:
	db $00, $01, $03, $05, $07, $08, $10, $12, $13, $15, $17, $18, $20, $22, $23, $25
	db $27, $28, $30, $32, $33, $35, $37, $38, $40, $42, $43, $45, $47, $48, $50, $52
	db $53, $55, $57, $58, $60, $62, $63, $65, $67, $68, $70, $72, $73, $75, $77, $78
	db $80, $82, $83, $85, $87, $88, $90, $92, $93, $95, $97, $99

Func_05_467e:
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
	jr z, .l46bd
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
	jp Func_00_3423
IF _US || _REVA
.l46bd:
	ld hl, Data_05_4b74
ELIF _PROTO || _JPPROTO || _JP
.l46bd:
	ld hl, $4b74
ENDC
	ld d, $1f
	ld bc, $8e20
	ld e, $04
	jp Func_00_3423

Func_05_46ca:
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

Func_05_46d9:
	ldh a, [hFFF8]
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
	dwbe Func_05_4755
	dwbe Func_05_4724
	dwbe Func_05_46ef

Func_05_46ef:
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
	jp Func_00_3423

Func_05_4724:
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
	jp Func_00_3423

Func_05_4755:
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
	jp Func_00_3423

Func_05_4779:
	ret
IF !_JP

Func_05_477a:
	ret
ENDC

Func_05_477b:
	ld a, [wBlankTimer]
	and a, a
	ret nz
	ld a, [wDF7B]
	inc a
	ret z
IF !_JP
	ld b, $1b
	call Func_00_3909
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
	ldh a, [hFFEC]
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
	call Func_00_3909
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

Func_05_47e0:
	ld a, [wC5EC]
	cp a, $03
	ret nc
	ld a, $01
	call Func_00_26a0
	ld [wC5EF], a
	ld a, $ff
	ld [wC5F0], a
	ret
IF !_JP

Func_05_47f4:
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
	jr nz, .l4840
	ld hl, wC5ED
	ld a, [hl]
	and a, a
	jr z, .l481b
	sub a, $01
	daa
	ld [hl], a
	jr .l4840
.l481b:
	ld a, $09
	call Func_00_39e7
	ld a, $01
	ld [wExitLevel], a
	ld a, $2f
	ldh [hBonusEndTimer], a
	ld a, $03
	ld [wExitCode], a
	ld a, [wCharacterBeforeBonus]
	cp a, $02
	jp nc, .l4840
IF !_PROTO
	ld b, a
	ld hl, wDF00
	ld a, [hl]
	cp a, $02
	jr c, .l4840
	ld [hl], b
ELIF _PROTO
	ld [wDF00], a
ENDC
.l4840:
	ld a, [wC5EF]
	and a, a
	ret z
	ld a, [wGfxPhase]
	and a, a
IF !_JP
	jr z, .l48a9
ELIF _JP
	jr z, .l5042_jp
ENDC
	ld hl, wC5F0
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
	ld a, [wC5EF]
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
	call Func_00_3423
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
	call Func_00_3423
	and a, a
IF !_JP
	jr z, .l48a9
ELIF _JP
	jr z, .l5042_jp
ENDC
.l48a4:
	ld hl, wC5F0
	dec [hl]
	ret
IF _JP
.l5042_jp:
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
.l48a9:
	ld a, [wC5EF]
	ld h, a
	ld e, $14
	ld d, $94
	ld l, $00
	ld bc, Data_05_48bb
	ld a, $02
	jp Func_00_2192

Data_05_48bb:
	db $00, $fc, $00, $08

Func_05_48bf:
	ld hl, wDEF8
	ld a, [hl]
	ld d, a
	and a, a
	jr z, .l48d5
	dec a
	ld [hl], a
	ld hl, wDEF9
	ld a, [hl]
	cp a, $1e
	jr z, .l48de
	inc a
	ld [hl], a
	jr .l48de
.l48d5:
	ld hl, wDEF9
	ld a, [hl]
	and a, a
	jr z, .l48de
	dec a
	ld [hl], a
.l48de:
	ld a, [wDEF9]
	and a, a
	jr nz, .l48f0
	ld hl, wDEF7
	ld b, [hl]
	xor a, a
	ld [hl], a
	ld a, b
	and a, a
	ret z
	jp Func_00_273d
.l48f0:
	sub a, $0a
	ld e, a
	ld hl, wKongLetters
	ld d, [hl]
	ld a, [wDEF8]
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
	ld [wDEF9], a
.l4911:
	ld e, $00
	ld a, [wDEF9]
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
	call z, Func_05_4a07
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
	call z, Func_05_4a07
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
	call z, Func_05_4a07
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
	call z, Func_05_49a6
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
	call Func_05_4a0f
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
	call Func_05_4a0f
	pop hl
	dec d
	jr nz, .l4998
	pop hl
	ld sp, hl
	ret

Func_05_49a6:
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
	call nz, Func_05_4a0f
	ld a, $48
	ld b, $04
	bit 1, d
	call nz, Func_05_4a0f
	ld a, $58
	ld b, $08
	bit 2, d
	call nz, Func_05_4a0f
	ld a, $68
	ld b, $0c
	bit 3, d
	call nz, Func_05_4a0f
	ret
.l49e2:
	ld a, $68
	ld b, $0c
	bit 3, d
	call nz, Func_05_4a0f
	ld a, $58
	ld b, $08
	bit 2, d
	call nz, Func_05_4a0f
	ld a, $48
	ld b, $04
	bit 1, d
	call nz, Func_05_4a0f
	ld a, $38
	ld b, $00
	bit 0, d
	call nz, Func_05_4a0f
	ret

Func_05_4a07:
	push af
	ld a, $08
	ld [wSfxRequest2], a
	pop af
	ret

Func_05_4a0f:
	push de
	ld d, a
IF _JP
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
	ld a, [wDEF7]
	add a, b
	ld h, a
	ld bc, Data_05_4a22
	ld a, $02
	ld l, $00
	call Func_00_2192
	pop de
	ret

Data_05_4a22:
	db $00, $fc, $00, $08

Func_05_4a26:
	ldh a, [hBonusEndTimer]
	and a, a
	ret z
	call Func_00_39d6
	call Func_00_386b
	ld b, $00
	call Func_00_3655
	ld hl, wDE9E
	inc [hl]
	call Func_05_4a40
	and a, a
	jr nz, Func_05_4a26
	ret

Func_05_4a40:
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

Func_05_4a4f:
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

Func_05_4a64:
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
	ld hl, wDF50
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

Func_05_4a89:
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
.l4aa4:
	call Func_00_39d6
	call Func_00_386b
	ld b, $00
	call Func_00_3655
IF !_JP
	ld b, $6f
	call Func_00_3909
ELIF _JP
	call Func_05_477b
ENDC
	ld a, [wDEA2]
	bit 2, a
	jr nz, .l4ac5
.l4abb:
	bit 3, a
	jr z, .l4aa4
	ld a, $09
	ld [wSfxRequest2], a
	ret
.l4ac5:
	ld hl, wDEA2
	res 2, [hl]
	ldh a, [hTimeAttack]
	and a, a
	jr nz, Jump_05_4afc
	ld a, [wC5EC]
	cp a, $fe
	jr z, .l4ad8
	inc a
	ret nz
.l4ad8:
	ld hl, wDEA1
	ldh a, [hFFE9]
	bit 0, a
	jr z, .l4abb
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

Unused_05_4af3:
	ld a, $01
	ld [wExitLevel], a
	ld [wStageCleared], a
	ret

Jump_05_4afc:
	ld a, $01
	ld [wExitLevel], a
	ret
IF _US || _REVA
	db $4b, $08, $4b, $34, $4b, $34, $ff
ELIF _PROTO
	db $4a, $ef, $4b, $1b, $4b, $1b, $ff
ELIF _JPPROTO
	db $53, $13, $53, $3f, $53, $3f, $ff
ELIF _JP
	db $52, $a9, $52, $d5, $52, $d5, $ff
ENDC
	db $02, $14, $00, $19, $02, $1c, $00, $22, $01, $2d, $00, $33, $01, $79, $00, $83
	db $01, $91, $00, $96, $01, $a3, $00, $ae, $03, $b2, $00, $b6, $01, $c5, $00, $d6
IF _US || _REVA
	db $03, $dc, $00, $e9, $03, $ec, $00, $fa, $03, $ff, $00, $14, $00, $ff, $00, $4b
	db $3e, $4b, $3e, $4b, $3e, $03, $00, $11

Data_05_4b41:
	db $01, $18, $00, $24, $01, $2e, $00, $30, $01, $33, $00, $35, $01, $38, $00, $3e
	db $01, $4e, $00, $53, $01, $55, $00, $62, $01, $63, $00, $65, $01, $66, $00, $68
	db $01, $6b, $00, $6d, $01, $71, $00, $7b, $01, $83, $00, $8d, $01, $90, $00, $94
	db $01, $99, $00

Data_05_4b74:
	db $9c, $01, $a7, $00
ELIF _PROTO
	db $03, $dc, $00, $e9, $03, $ec, $00, $fa, $03, $ff, $00, $14, $00, $ff, $00, $4b
	db $25, $4b, $25, $4b, $25, $03, $00, $11, $01, $18, $00, $24, $01, $2e, $00, $30
	db $01, $33, $00, $35, $01, $38, $00, $3e, $01, $4e, $00, $53, $01, $55, $00, $62
	db $01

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

Func_05_4b78:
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
	ld hl, Data_05_4bda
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
	ld hl, Data_05_4bd4
ELIF _PROTO
	ld hl, Data_05_4bbb_Proto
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

Data_05_4bd4:
	db $4b, $e6, $4b, $ec, $4b, $f6

Data_05_4bda:
	db $4b, $fc, $4c, $00, $4c, $02, $4c, $04, $4c, $06, $4c, $08, $0a, $00, $50, $1e
	db $ff, $23, $0a, $0f, $4b, $19, $50, $19, $ac, $28, $ff, $28, $0a, $00, $50, $0a
	db $ff, $0a, $0a, $1e, $ff, $23, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2
ELIF _PROTO

Data_05_4bbb_Proto:
	db $4b, $cd, $4b, $d3, $4b, $dd

Data_05_4bc1_Proto:
	db $4b, $e3, $4b

Data_05_4bc4_Proto:
	db $e7, $4b, $e9, $4b, $eb, $4b, $ed, $4b, $ef, $0a, $00, $50, $1e, $ff
	db $23, $0a, $0f, $4b, $19, $50, $19, $ac, $28, $ff
	db $28, $0a, $00, $50, $0a, $ff
	db $0a, $0a, $1e, $ff, $23, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2
ELIF _JPPROTO

Data_05_53df_JPProto:
	db $53, $f1, $53, $f7, $54, $01

Data_05_53e5_JPProto:
	db $54, $07, $54, $0b, $54, $0d, $54, $0f, $54, $11, $54, $13, $0a, $00, $50, $1e
	db $ff, $23, $0a, $0f, $4b, $19, $50, $19, $ac, $28, $ff, $28, $0a, $00, $50, $0a
	db $ff, $0a, $0a, $1e, $ff, $23, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2
ELIF _JP

Data_05_5375_JP:
	db $53, $87, $53, $8d, $53, $97

Data_05_537b_JP:
	db $53, $9d, $53, $a1, $53, $a3, $53, $a5, $53, $a7, $53, $a9, $0a, $00, $50, $1e
	db $ff, $23, $0a, $0f, $4b, $19, $50, $19, $ac, $28, $ff, $28, $0a, $00, $50, $0a
	db $ff, $0a, $0a, $1e, $ff, $23, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2, $ff, $e2
ENDC

Func_05_4c0a:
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
	jp nz, Jump_05_4c4d
	ld a, [wDF7B]
	inc a
	jp z, Jump_05_4c4d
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
	jr nz, Jump_05_4c4d
	ld hl, wPlayerContact
	set 0, [hl]
	set 5, [hl]

Jump_05_4c4d:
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
	jp Jump_05_4e74

Func_05_4c67:
	ld hl, wC5CA
	ld a, $ff
	ld e, $06
.l4c6e:
	ld [hl+], a
	inc hl
	inc hl
	dec e
	jr nz, .l4c6e
	ld a, $14
	ld [wC5C9], a
	xor a, a
	ld [wC5E2], a
	ret

Func_05_4c7e:
	ld a, [wParticleType]
	inc a
	ret z
	dec a
	ld b, a
	ld hl, wC5C9
	ld a, [hl]
	and a, a
	jr z, .l4c90
	dec [hl]
	jp .l4cc8
.l4c90:
	ld b, $80
	call Func_00_380d
	and a, $07
	add a, $07
	ld [wC5C9], a
	ld hl, wC5CA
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
	call Func_00_380d
	ld b, a
	and a, $3f
	ld a, [wC5C8]
	add a, $41
	add a, b
	cp a, $96
	jr c, .l4cc0
	add a, $64
.l4cc0:
	ld [wC5C8], a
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
	call Func_00_3423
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
	ldh a, [hSGBFlag]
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
	ld hl, wC5CA
	call Func_05_4d15
	call Func_05_4d15
	call Func_05_4d15
	call Func_05_4d15
	call Func_05_4d15

Func_05_4d15:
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
	ld bc, Data_05_4d51
	ld l, $00
	ld a, $01
	call Func_00_2192
	pop hl
	ret

Data_05_4d51:
	db $04, $0a

Func_05_4d53:
	ld a, [wDF7B]
	cp a, $ff
	ret z
	ldh a, [hFFF1]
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
	ld a, [wDF7B]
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
	ld hl, wC5CA
	ld e, $04
	ld a, $ff
.l4db4:
	ld [hl+], a
	inc hl
	inc hl
	dec e
	jr nz, .l4db4
	ret

Func_05_4dbb:
	ld a, [wDF7B]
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
	jr nz, Jump_05_4e1c
ELIF _JP
	jr nz, Jump_05_55bd_jp
ENDC
	ld b, h
	ld c, l
	ld hl, wC5C9
	ld a, [hl]
	and a, a
	jr z, .l4de2
	dec a
	ld [hl], a
IF !_JP
	jr Jump_05_4e1c
ELIF _JP
	jr Jump_05_55bd_jp
ENDC
.l4de2:
	call Func_00_380d
	and a, $0f
	add a, $1e
	ld [hl], a
	ld hl, wC5CA
	ld e, $04

Jump_05_4def:
	ld a, [hl+]
	inc a
	jr z, .l4dfa
	inc hl
	inc hl
	dec e
	jr nz, Jump_05_4def
IF !_JP
	jr Jump_05_4e1c
ELIF _JP
	jr Jump_05_55bd_jp
ENDC
.l4dfa:
	ld a, $7f
	ld [hl-], a
	call Func_00_380d
	ld d, a
	and a, $3f
	ld a, [wC5C8]
	add a, $37
	add a, d
	cp a, $8c
	jr c, .l4e0f
	add a, $64
.l4e0f:
	ld [wC5C8], a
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

Jump_05_55bd_jp:
	ld a, $03
	ld [wSpriteAttributes], a
ENDC

Jump_05_4e1c:
	ld hl, wC5CA
	call Func_05_4e28
	call Func_05_4e28
	call Func_05_4e28

Func_05_4e28:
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
	ld bc, Data_05_4e6a
	ld l, $00
	ld a, $01
	call Func_00_2192
	pop hl
	ret

Data_05_4e6a:
	db $04, $0a

Func_05_4e6c:
	xor a, a
	ld [wC5F4], a
	ld [wC5F4], a
	ret

Jump_05_4e74:
	ld a, [wC5F4]
	ld b, a
	ld a, [wC5F4]
	cp a, b
	ret z
	ld [wC5F4], a
	ld bc, $0000
	ld de, $0000
	ld a, $00
	jp Func_00_249f

Func_05_4e8b:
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

Func_05_4f18:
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
	jp .l514e
.l4f48:
	ld l, $1a
	ld a, [hl]
	swap a
	and a, $0f
	jp z, .l5277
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
	jp z, .l5277
	cp a, $09
	jp z, .l5277
	cp a, $0f
	jr nz, .l4f81
	bit 4, c
	jp nz, .l4ff9
	jp .l5277
.l4f81:
	cp a, $0c
	jr nz, .l4f8e
	ld l, $29
	res 1, [hl]
	res 2, [hl]
	jp .l5277
.l4f8e:
	cp a, $0a
	jp z, .l5075
	cp a, $0b
	jp z, .l50aa
	bit 6, c
	jp z, .l4fb2
	ld a, $1a
	ld [wSfxRequest2], a
	bit 4, c
	jp nz, .l4ff9
	ld l, $00
	ld a, [hl]
	cp a, $06
	jp z, .l4ff9
	jp .l5277
.l4fb2:
	cp a, $05
	jp z, .l514e
	cp a, $02
	jr nz, .l4fc4
	bit 4, c
	jr nz, .l4fc4
	bit 5, c
	jp z, .l514e
.l4fc4:
	cp a, $03
	jr nz, .l4fd2
	bit 5, c
	jp nz, .l514e
	bit 4, c
	jp z, .l514e
.l4fd2:
	cp a, $04
	jr nz, .l4fe0
	bit 4, c
	jp nz, .l514e
	bit 5, c
	jp z, .l514e
.l4fe0:
	cp a, $06
	jp nz, .l4fe8
	jp .l50f0
.l4fe8:
	cp a, $07
	jp z, .l5277
	cp a, $0e
	jp nz, .l4ff9
	bit 4, c
	jp z, .l50f0
	jr .l4ff9
.l4ff9:
	ld l, $12
	bit 4, [hl]
	jp z, .l5277
	ld l, $00
	ld a, [hl]
	cp a, $06
	jr z, .l5016
	cp a, $04
	jp z, .l5277
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $04
	jp z, .l5277
.l5016:
	cp a, $0a
	jr c, .l5032
	cp a, $11
	jp c, .l5277
	cp a, $18
	jr nz, .l5032
	ld l, $00
	ld a, [hl]
	cp a, $02
	jr nz, .l5032
	ld a, $1a
	ld [wSfxRequest2], a
	jp .l5277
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
	jp .l5277
.l5075:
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
	jp .l5277
.l50aa:
	ld l, $00
	ld a, [hl]
	and a, $fe
	jp nz, .l5277
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $19
	jp nc, .l5277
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
	jp .l5277
.l50f0:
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
	jp .l5277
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
	jp .l5277
.l514e:
	ld a, [wC5EC]
	cp a, $03
	jr nc, .l5186
	ld a, $09
	call Func_00_39e7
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
	jp nz, .l5277
	ldh a, [hFFAD]
	bit 0, a
	jr nz, .l51a1
	push hl
	ld a, $19
	call Func_00_39e7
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
	jp nz, .l5277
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
	call Func_00_249f
	ld hl, wDF00
	jr .l5277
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
.l5277:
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

Func_05_533a:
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

Func_05_5371:
	xor a, a
	ld [wDE8E], a
	call Func_05_533a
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
	ld hl, wDE8E
	set 0, [hl]
	ld hl, wBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wDE88
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wDE8A
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	dec de
	ld hl, $0014
	add hl, bc
	ld b, h
	ld c, l
IF !_JP
	jp Jump_00_2f8a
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
	ld hl, wDE8E
	set 1, [hl]
	ld hl, wBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wDE88
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wDE8A
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	dec de
	dec bc
IF !_JP
	jp Jump_00_2f8a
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
	ld hl, wDE8E
	set 0, [hl]
	ld hl, wDE88
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wDE8A
	ld a, d
	ld [hl+], a
	ld [hl], e
	dec bc
	ld hl, $0010
	add hl, de
	ld d, h
	ld e, l
IF !_JP
	jp Func_00_2feb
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
	ld hl, wDE8E
	set 1, [hl]
	ld hl, wDE88
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wDE8A
	ld a, d
	ld [hl+], a
	ld [hl], e
	dec bc
	dec de
IF !_JP
	jp Func_00_2feb
ELIF _JP
	jp Jump_00_3ce2_jp
ENDC

Func_05_542f:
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
	ld a, [wDE93]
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
	ld [wDE93], a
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
	call Func_05_5675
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
	call Func_05_5675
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

Func_05_5675:
	push bc
	push hl
	call Func_05_569e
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
	call Func_05_569e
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

Func_05_569e:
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

Func_05_56b7:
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

Func_05_5702:
	ld a, $31
	call Func_05_5b85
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
	ld [wC5FE], a
	dec a
	ld [wScrollX], a
	ld [wDE81], a
	ld [wScrollY], a
	call Func_05_59fe
.l572d:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [hFFE1], a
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
	ld hl, $7344
ELIF _REVA
	ld hl, $7346
ELIF _JPPROTO
	ld hl, Data_05_74c4_JPProto
ELIF _JP
	ld hl, Data_05_74c4_JP
ENDC
	ld a, $1c
	call Func_00_3a55
	call Func_00_3927
	ld hl, wC000
	ld d, $14
	call Func_00_397b
IF _US || _PROTO
	ld bc, $7ad1
ELIF _REVA
	ld bc, $7ada
ELIF _JAPANESE
	ld bc, $7ad9
ENDC
	ld hl, $9800
	ld a, $1b
	call Func_00_3ab0
	ld hl, $8a00
	call Func_00_3724
	ld hl, $8ba0
	call Func_00_3743
	ld hl, $8c40
	call Func_00_3754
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
	call Func_00_3927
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
	call Func_00_36f1
IF _ENGLISH
	call Func_05_5880
ELIF _JAPANESE
	call Func_05_58a3
ENDC
	call Func_05_59b9
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $02
	call Func_00_39e7
.l579c:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_386b
	call Func_00_39d6
	call Func_05_5813
	call hFF80
IF !_JP
	ld b, $24
	call Func_00_3913
ENDC
	ld a, [wShopDone]
	and a, a
	jp z, .l579c
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
IF _JP
	ld a, $00
	call Func_00_39e7
ENDC
	call Func_00_3a31
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
IF !_JP
	call Func_00_39ba
ENDC
	ld a, $ff
	ldh [hCheckpointLevel], a
	ld [wExitCode], a
IF !_JP
	xor a, a
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ldh a, [hShopNoSkip]
	cp a, $0c
	jr nz, .l5804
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
.l5804:
	call PlayLevel
ELIF _JP
.l5804:
	call Func_00_0237
ENDC
	ld a, [wC5FE]
	and a, a
	jr z, .l5810
	call Func_05_5ba5
.l5810:
	jp .l572d

Func_05_5813:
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
	call Func_00_3655
	ldh a, [hShopNoSkip]
	call Func_05_5864
	xor a, a
	ld [hl], a
	ld a, [wTemp]
	ldh [hShopNoSkip], a
	call Func_05_5864
	ld a, $d0
	ld [hl], a
	ld a, [wDEA2]
	and a, $03
	ret z
	ld [wShopDone], a
	ld hl, Data_05_5874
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

Func_05_5864:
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

Data_05_5874:
	db $0d, $04, $0a, $07, $00, $11, $14, $1f, $17, $18, $1c, $23
IF _ENGLISH

Func_05_5880:
	ld d, $0f
	ld hl, $9862
	ld bc, Data_05_5951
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
	call Func_05_5b94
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
	call Func_05_5931
	ld a, $c9
	ld [hl+], a
	call Func_05_5931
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
	call Func_05_593e
	ld a, $c9
	ld [hl+], a
	ld a, [bc]
	ld [wTemp], a
	call Func_05_593e
ENDC
.l5902:
	ld a, $24
	call Func_05_5b94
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

Func_05_5931:
	ld a, $0a
	ld [$0000], a
	ld a, [bc]
	ld [wTemp], a
	xor a, a
	ld [$0000], a

Func_05_593e:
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

Data_05_5951:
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

Func_05_59b9:
	ld a, $01
	ldh [hTimeAttack], a
	ldh [hFFAD], a
	ld [wPartnerIconDirty], a
	ld e, $03
	ld hl, hFFB0
	ld bc, wC5F6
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

Func_05_59d4:
	ld hl, wC5BD
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	push de

Func_05_59db:
	ld bc, sA350
	call Func_05_59f7
	call Func_05_59fe
	ld bc, sA383
	call Func_05_59f7
	call Func_05_59fe
	ld bc, sA3B6
	call Func_05_59f7
	call Func_05_59fe
	pop bc

Func_05_59f7:
	ld hl, wC5BD
	ld [hl], b
	inc l
	ld [hl], c
ELIF _PROTO
	ret

Func_05_59db:
	ld bc, sA350
	call Func_05_59f7
	call Func_05_59fe
	ld bc, sA383
	call Func_05_59f7
	call Func_05_59fe
	ld bc, sA3B6
	call Func_05_59f7
	call Func_05_59fe
	ret

Func_05_59f7:
	ld hl, wC5BD
	ld [hl], b
	inc l
	ld [hl], c
ENDC
	ret

Func_05_59fe:
	call Func_05_5a6a
	ld a, $32
	call Func_05_5b85
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, b
	cp a, c
	ret z
	ld a, $00
	call Func_05_5b85
	ld e, $24
	ld bc, Data_05_5a46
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

Func_05_5a33:
	call Func_05_5a6a
	ld a, $32
	call Func_05_5b85
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ret

Data_05_5a46:
	db $00, $48, $00, $01, $30, $00, $00, $53, $00, $00, $55, $00, $01, $20, $00, $01
	db $22, $00, $01, $20, $00, $01, $40, $00, $02, $00, $00, $01, $45, $00, $00, $58
IF !_PROTO
	db $00, $00, $46, $00
ELIF _PROTO
	db $00, $00, $45, $00
ENDC

Func_05_5a6a:
	ld e, $32
	ld a, $00
	call Func_05_5b85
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

Jump_05_5a87:
	ld a, $31
	call Func_05_5b85
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call Func_05_5a6a
	ld a, $32
	call Func_05_5b85
	ld a, $0a
	ld [$0000], a
ELIF _JAPANESE

Func_05_61c9_JPProto:
	ld hl, wC5BD
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	push de
	ld bc, sA350
	call Func_05_61ec_JPProto
	call Func_05_59fe
	ld bc, sA383
	call Func_05_61ec_JPProto
	call Func_05_59fe
	ld bc, sA3B6
	call Func_05_61ec_JPProto
	call Func_05_59fe
	pop bc

Func_05_61ec_JPProto:
	ld hl, wC5BD
	ld [hl], b
	inc l
ENDC
	ld [hl], c
IF _ENGLISH
	xor a, a
	ld [$0000], a
ENDC
	ret

Func_05_5aaa:
	ldh a, [hTimeAttack]
	and a, a
	ret z
	ld a, $ff
	ld [wScrollX], a
	ld a, [wStageCleared]
	and a, a
	jp z, .l5b72
	ldh a, [hFFB2]
	ld [wDE81], a
	ld a, [wClockFrames]
	ld e, a
	ld d, $00
	ld hl, Data_05_4642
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
	call Func_05_5b85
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
	jp nc, .l5b71
	jp .l5b22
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
	jp nc, .l5b71
	jp .l5b22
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
	jp nc, .l5b71
.l5b22:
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
	ld hl, Data_05_4642
	add hl, de
	ld a, [hl]
	pop hl
	ld [hl], a
	ldh a, [hShopNoSkip]
	ld c, a
	ld b, $00
	ld a, $24
	call Func_05_5b85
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
	ld [wC5FE], a
.l5b68:
	ld [hl], e
	xor a, a
	ld [$0000], a
	call Func_05_5a33
	push hl
.l5b71:
	pop hl
.l5b72:
	ld e, $03
	ld hl, hFFB0
	ld bc, wC5F6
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

Func_05_5b85:
	push bc
	push de
	ld c, a
	ld b, $00
	ld hl, wC5BD
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	pop de
	pop bc
	ret

Func_05_5b94:
	push hl
	push de
	ld c, a
	ld b, $00
	ld hl, wC5BD
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	pop de
	pop hl
	ret

Func_05_5ba5:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ld [wC5FE], a
	ldh [rSCY], a
	ldh [rSCX], a
	ldh [hFFE1], a
	ldh [hFFDF], a
	ld de, $9000
IF _US
	ld hl, Anim_05_7a83
ELIF _REVA
	ld hl, Anim_05_7a85
ELIF _PROTO
	ld hl, Func_05_7aac
ELIF _JPPROTO
	ld hl, $7c03
ELIF _JP
	ld hl, Data_05_7c03_JP
ENDC
	ld a, $1c
	call Func_00_3a55
	call Func_00_3927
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
	call Func_00_3ab0
IF _ENGLISH
	ld hl, $8a00
	call Func_00_3724
	ld hl, $8ba0
	call Func_00_3743
	ld hl, $8c40
	call Func_00_3754
	ld c, $a0
	ld hl, $99e0
	ld de, Data_05_5c47
	call ConvertText
	ld c, $a0
	ld hl, $9a00
	ld de, Data_05_5c5a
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
	call Func_00_3927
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
	call Func_00_3697
	call BlankPalettes
	ld a, $f0
	ld [wInBonusStage], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $1d
	call Func_00_39e7
.l5c0c:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_386b
	call Func_00_39d6
	ld b, $90
	call Func_00_3655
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
	call Func_00_39ba
ELIF _JP
	call Func_00_3800_JP
ENDC
	call Func_00_3a31
IF _US || _REVA
	xor a, a
	jp Func_00_3998

Data_05_5c47:
	db "  CONGRATULATION"
	db $53, $2c, $ff

Data_05_5c5a:
	db "  GAME COMPLETED"
	db $21, $ff
ELIF _PROTO
	xor a, a
	jp Func_00_3998

Data_05_5c47:
	db "  CONGRATULATION"
	db $53, $2c, $ff

Data_05_5c5a:
	db "  GAME COMPLETED"
	db $20, $21, $ff
ELIF _JPPROTO
	xor a, a
	jp Func_00_3998
ELIF _JP
	jp Unused_00_3988
ENDC

Func_05_5c6c:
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
	call Func_00_249f
	ret

Func_05_5cbc:
	ld a, [wDF7B]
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
	call Func_00_249f
.l5d10:
	ld a, $01
.l5d12:
	ld [wDF2A], a
	ret

Func_05_5d16:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ld [wDE92], a
	ld [wDE93], a
	call Func_00_3927
	call Func_00_2231
	ld d, $04
	ld hl, $9a40
	call Func_00_397b
	ld de, $9000
IF _ENGLISH
	ld hl, $4500
ELIF _JPPROTO
	ld hl, Data_05_4500_JPProto
ELIF _JP
	ld hl, $41b7
ENDC
	ld a, $14
	call Func_00_3a55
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
	call Func_00_3ab0
	ld de, $80a0
IF _US || _REVA
	ld hl, Jump_05_4c4d
ELIF _PROTO || _JPPROTO
	ld hl, $4c4d
ELIF _JP
	ld hl, Data_05_4904_JP
ENDC
	ld a, $14
IF !_JP
	call Func_00_3a55
ELIF _JP
	call Func_00_3a55
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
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
	call Func_00_36f1
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	call Func_05_5f7e
	ld b, $00
	call SetHudHeight
	call Func_00_340f
	call Func_00_336d
	ld a, $12
	ld [wC5C2], a
	ldh a, [hFFAE]
	ld c, a
	ld b, $00
	ld hl, Data_05_5e70
	add hl, bc
	ld a, [hl]
	ld [wC5E4], a
	xor a, a
	ld [wC5E5], a
	ld [wC5E6], a
	ld [wC5E7], a
	ld [wCardGameWon], a
	dec a
	ld [wParticleType], a
	ld [wParticleRise], a
	ld a, $04
	ldh [rSCY], a
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	xor a, a
	ld [wDEA1], a
	ld a, $90
	ldh [rWY], a
.l5da8:
	ld a, $04
	ldh [rSCX], a
	call Func_00_386b
	call Func_00_39d6
	call PlayQueuedSfx
	call Func_00_2231
	call Func_05_5e77
	call Func_05_5ff2
	call Func_00_33ee
	call Func_05_6082
	call Func_05_6071
	ld a, [wCardGameWon]
	and a, a
	jr nz, .l5e16
	ld a, [wC5C2]
	and a, a
	jr nz, .l5ddd
	ld a, [wParticleRise]
	and a, a
	jp z, .l5e5a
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
	ld hl, Data_05_5e70
	add hl, bc
	ld a, [hl]
	ld [wC5E4], a
	ld a, [wC5C2]
	dec a
	ld [wC5C2], a
	and a, a
	jr nz, .l5e0d
	ld a, $09
	call Func_00_39e7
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
	jp z, .l5e5a
	ld a, [wCardGameWon]
	and a, a
	jp nz, .l5e3b
	call Func_05_5fe3
	cp a, $01
	jr nz, .l5e3b
	ld a, $08
	call Func_00_39e7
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
	jp .l5da8
.l5e56:
	ld [hl], a
	jp .l5da8
.l5e5a:
	ld hl, rLCDC
	res 0, [hl]
	res 1, [hl]
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
IF !_JP
	xor a, a
	jp Func_00_3998
ELIF _JP
	jp Unused_00_3988
ENDC

Data_05_5e70:
	db $fa, $f0, $dc, $c8, $af, $af, $af

Func_05_5e77:
	ld a, [wParticleRise]
	cp a, $ff
	jr z, .l5e83
	dec a
	ld [wParticleRise], a
	ret
.l5e83:
	ld a, [wC5E5]
	ld b, a
	ld a, [wC5E6]
	ld c, a
	ld a, [wDEA2]
	bit 0, a
	jp z, .l5f18
	call Func_05_5fd4
	bit 7, [hl]
	jp z, .l5f18
	ld [wTemp], a
	ld a, [wC5E7]
	and a, a
	jr z, .l5ef6
	ld a, b
	ld [wC5E0], a
	ld a, c
	ld [wC5E1], a
	push bc
	call Func_05_5fd4
	ld a, [hl]
	and a, $0f
	ld d, a
	ld a, [wC5DE]
	ld b, a
	ld a, [wC5DF]
	ld c, a
	call Func_05_5fd4
	ld a, [wC5E7]
	ld [wParticleType], a
	xor a, a
	ld [wC5E7], a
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
	ld a, [wC5E7]
	ld [wParticleType], a
	inc a
	ld [wC5E7], a
	ld a, b
	ld [wC5DE], a
	ld a, c
	ld [wC5DF], a
	ld a, $07
	ld [wSfxRequest1], a
.l5f0d:
	call Func_05_6013
	ld a, [wC5E5]
	ld b, a
	ld a, [wC5E6]
	ld c, a
.l5f18:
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
	ld [wC5E5], a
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
	ld bc, Data_05_5f76
	ld a, $04
	call Func_00_2192
	ret

Data_05_5f76:
	db $00, $00, $00, $18, $20, $e8, $00, $18

Func_05_5f7e:
	ld a, [wDE9E]
	xor a, $37
	ld [wDEAA], a
	call Func_00_3837
	ld d, $03
	ld hl, wC5CA
	call Func_00_397b
	ld d, $02
	ld hl, wScrollX
	call Func_00_397b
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
	call Func_05_5fb4
	pop hl
	ld a, d
	jp .l5fa2
.l5fb1:
	ld a, e
	jr .l5f9b

Func_05_5fb4:
	call Func_00_380d
	and a, $7f
.l5fb9:
	cp a, $14
	jr c, .l5fc2
	sub a, $14
	jp .l5fb9
.l5fc2:
	ld hl, wC5CA
	ld b, $00
	ld c, a
	add hl, bc
	ld a, [hl]
	bit 7, a
	jp nz, Func_05_5fb4
	ld a, e
	or a, $80
	ld [hl], a
	ret

Func_05_5fd4:
	ld a, c
	add a, a
	add a, a
	add a, c
	add a, b
	ld hl, wC5CA
	add a, l
	jp nc, .l5fe1
	inc h
.l5fe1:
	ld l, a
	ret

Func_05_5fe3:
	ld hl, wC5CA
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

Func_05_5ff2:
	ld a, [wParticleRise]
	and a, a
	ret nz
	xor a, a
	ld [wParticleType], a
	ld a, [wC5DE]
	ld b, a
	ld a, [wC5DF]
	ld c, a
	call Func_05_6013
	ld a, $01
	ld [wParticleType], a
	ld a, [wC5E0]
	ld b, a
	ld a, [wC5E1]
	ld c, a

Func_05_6013:
	call Func_05_5fd4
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
	ld de, Data_05_60c0
	bit 7, a
	jp nz, .l604f
	ld de, Data_05_60c9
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
	ld bc, wC5C8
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
	ld hl, wC5F4
.l606d:
	ld [hl], d
	inc hl
	ld [hl], e
	ret

Func_05_6071:
	ld a, [wParticleRise]
	and a, a
	ret nz
	xor a, a
	ld [wParticleType], a
	call Func_05_6082
	ld a, $01
	ld [wParticleType], a

Func_05_6082:
	ld a, [wParticleType]
	bit 7, a
	ret nz
	and a, a
	jr z, .l6096
	ld hl, wC5F4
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
	ld hl, wC5C8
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

Data_05_60c0:
	db $09, $0a, $0b, $0d, $0e, $0f, $10, $11, $12

Data_05_60c9:
	db $19, $1a, $1b, $1c, $1d, $1e, $1f, $20, $21, $22, $23, $24, $25, $26, $27, $28
	db $29, $2a, $2b, $2c, $2d, $2e, $2f, $30, $31, $32, $33, $34, $35, $36, $37, $38
	db "9:;<=>?@ABCDEFGH"
	db "IJKLMNOPQRSTUVWX"
	db $59, $5a, $5b, $5c, $5d, $5e, $5f, $60, $61, $62, $63, $64, $65, $66, $67, $68
	db $69, $6a, $6b, $6c, $6d, $6e, $6f, $70, $71, $72

Func_05_6123:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
IF _ENGLISH
	ld [wLevelProperties], a
	ld de, $9000
	ld hl, $41b7
	ld a, $14
	call Func_00_3a55
	call Func_00_3927
	ld a, $14
	ld bc, $4476
	ld hl, $9800
	call Func_00_3ab0
	ld hl, $8a00
	call Func_00_3724
	ld hl, $8ba0
	call Func_00_3743
	ld hl, $8c40
	call Func_00_3754
	ld hl, $8bd0
	ld bc, Data_05_61dc
	ld e, $20
.l6165:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l6165
	ld c, $a0
	ld de, Data_05_61b2
	ld hl, $9980
	call ConvertText
	ld c, $a0
	ld de, Data_05_61c7
	ld hl, $99a0
	call ConvertText
	call Func_00_365b
	call BlankPalettes
	call Func_00_39b4
	ld a, $b4
	ld [wTemp], a
	ld a, $00
	call Func_00_39e7
.l6194:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_39d6
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr nz, .l6194
	call Func_00_3a31
	call Func_00_39ba
	xor a, a
	jp Func_00_3998

Data_05_61b2:
	db " DONKEY KONG LAN"
	db $44, $33, $34, $5d, $ff

Data_05_61c7:
	db $40, $31, $39, $39, $35, $2d, $31, $39, $39, $37, $20, $20, $4e, $49, $4e, $54
	db "ENDO", $ff

Data_05_61dc:
	db $1f, $1f, $09, $0f, $09, $0d, $09, $0d, $09, $0d, $09, $0d, $1f, $1f, $00, $0f
	db $f0, $f0, $20, $f8, $20, $b0, $20, $b0, $20, $b0, $20, $b0, $f0, $f0, $00, $f8

Func_05_61fc:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
ELIF _JPPROTO
	ld [wLevelProperties], a
	ld de, $9000
	ld hl, $41b7
	ld a, $14
	call Func_00_3a55
	call Func_00_3927
	ld a, $14
	ld bc, Data_05_4476_JPProto
	ld hl, $9800
	call Func_00_3ab0
	ld hl, $8a00
	call Func_00_3724
	ld hl, $8ba0
	call Func_00_3743
	ld hl, $8c40
	call Func_00_3754
	ld hl, $8bd0
	ld bc, Data_05_61dc
	ld e, $20
.l6165:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l6165
	ld c, $a0
	ld de, Data_05_61b2
	ld hl, $9980
	call ConvertText
	ld c, $a0
	ld de, Data_05_61c7
	ld hl, $99a0
	call ConvertText
	call Func_00_365b
	call BlankPalettes
	call Func_00_39b4
	ld a, $b4
	ld [wTemp], a
	ld a, $00
	call Func_00_39e7
.l6194:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_39d6
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr nz, .l6194
	call Func_00_3a31
	call Func_00_39ba
	xor a, a
	jp Func_00_3998

Data_05_61b2:
	db " DONKEY KONG LAN"
	db $44, $20, $32, $5d, $ff

Data_05_61c7:
	db $40, $31, $39, $39, $35, $2d, $31, $39, $39, $37, $20, $20, $4e, $49, $4e, $54
	db "ENDO", $ff

Data_05_61dc:
	db $1f, $1f, $09, $0f, $09, $0d, $09, $0d, $09, $0d, $09, $0d, $1f, $1f, $00, $0f
	db $f0, $f0, $20, $f8, $20, $b0, $20, $b0, $20, $b0, $20, $b0, $f0, $f0, $00, $f8

Func_05_61fc:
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
	call Func_00_3724
	ld hl, $8c40
	call Func_00_3754
ENDC
	ld a, [wC5EC]
	cp a, $02
	jr nz, .l623f
	ld de, $9000
IF _ENGLISH
	ld hl, $5b70
ELIF _JAPANESE
	ld hl, $5cee
ENDC
	ld a, $1c
	call Func_00_3a55
	call Func_00_3927
	ld a, $1b
IF _US || _PROTO
	ld bc, $7c55
ELIF _REVA
	ld bc, Data_05_7c5e_RevA
ELIF _JPPROTO
	ld bc, Data_05_7edd
ELIF _JP
	ld bc, Data_05_7c5d_JP
ENDC
	ld hl, $9822
	call Func_00_3ab0
IF _ENGLISH
	ld de, Data_05_62e1
	jr .l6280
ELIF _JPPROTO
	ld bc, $6531
	jr .l6986_jpproto
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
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
IF _US
	ld hl, Data_05_7b78
ELIF _REVA
	ld hl, $7b17
ELIF _PROTO
	ld hl, $7b78
ELIF _JPPROTO
	ld hl, $7b1b
ELIF _JP
	ld hl, $77d2
ENDC
	ld a, $14
	call Func_00_3a55
	call Func_00_3927
	ld a, $1b
IF !_JP
	ld bc, Data_05_7f6f
ELIF _JP
	ld bc, Data_05_7f7b_JP
ENDC
	ld hl, $9823
	call Func_00_3ab0
IF _ENGLISH
	ld de, Data_05_62f4
	jr .l6280
ELIF _JPPROTO
	ld bc, $654c
	jr .l6986_jpproto
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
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
IF _US || _PROTO
	ld hl, $6659
ELIF _REVA
	ld hl, $65f6
ELIF _JPPROTO
	ld hl, $65fb
ELIF _JP
	ld hl, $62b2
ENDC
	ld a, $14
	call Func_00_3a55
	call Func_00_3927
	ld a, $1b
IF !_JP
	ld bc, Data_05_7f0a
ELIF _JP
	ld bc, Data_05_7f16_JP
ENDC
	ld hl, $9823
	call Func_00_3ab0
IF _ENGLISH
	ld de, Data_05_6307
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
	call Func_00_3927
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
	call Func_00_3935
	ld bc, wD200_JPProto
	ld hl, $8a00
	ld d, $0d
	call Func_00_3935
ELIF _JP
	call Func_00_0524_JPProto
	pop bc
	ld d, $a0
	ld hl, $9a01
	call Func_00_0524_JPProto
	ld hl, $9a04
	ld bc, wMapRowPointers
	ld d, $04
	call Func_00_3935
	ld bc, wD200_JP
	ld hl, $8a00
	ld d, $0d
	call Func_00_3935
ENDC
	call Func_00_378a
	call Func_00_3685
	call BlankPalettes
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $06
	call Func_00_39e7
	ld bc, $0251
.l629c:
	push bc
	ld b, $90
	call Func_00_3655
	xor a, a
	ldh [rSCY], a
	call UpdateFadeIn
	call Func_00_386b
	call Func_00_39d6
	ld b, $78
	call Func_00_3655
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
	jr nz, .l629c
	cp a, b
	jr nz, .l629c
.l62d4:
	xor a, a
	ldh [rSCY], a
	call Func_00_3a31
IF _ENGLISH
	call Func_00_39ba
	xor a, a
	jp Func_00_3998

Data_05_62e1:
	db "BASH THE BADDIES"
	db $21, $21, $ff

Data_05_62f4:
	db "COLLECT THE STAR"
	db $53, $21, $ff

Data_05_6307:
	db " FIND THE TOKEN!"
	db $21, $20, $ff
ELIF _JPPROTO
	call Func_00_39ba
	xor a, a
	jp Func_00_3998
ELIF _JP
	call Func_00_3800_JP
	jp Unused_00_3988
ENDC

Func_05_631a:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	set 2, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ld [wTextScrollY], a
	call Func_00_3927
IF _ENGLISH
	ld hl, $8a00
	call Func_00_3724
	ld hl, $8ba0
	call Func_00_3743
	ld hl, $8c40
	call Func_00_3754
	call Func_00_3697
	ld de, Data_05_63a8
	ld hl, $98c3
	ld c, $a0
	call ConvertText
	ld de, Data_05_63b6
	ld hl, $9903
	call ConvertText
	ld de, Data_05_63c5
	ld hl, $9923
	call ConvertText
ELIF _JPPROTO
	ld hl, $6576
	ld de, $9000
	ld bc, $98c3
	ld a, $03
	ld [wTemp], a
	call Func_00_0513_JPProto
	call Func_00_3697
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	xor a, a
	ldh [rVBK], a
	ld hl, $658f
	ld de, $9000
	ld bc, $98c3
	ld a, $03
	ld [wTemp], a
	call Func_00_0513_JPProto
	call Func_00_3697
ENDC
	ld hl, rLCDC
	res 5, [hl]
	call BlankPalettes
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $00
	call Func_00_39e7
.l6370:
	ld b, $00
	call Func_00_3655
	call Func_00_386b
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
	call Func_00_364a
	call Func_00_3634
	ei
IF !_JP
	call Func_00_3a31
	call Func_00_39ba
ELIF _JP
	call Func_00_3a31
ENDC
	ld hl, rLCDC
	res 1, [hl]
IF !_JP
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	xor a, a
	pop bc
	ret
IF _ENGLISH

Data_05_63a8:
	db " DELETE GAME:", $ff

Data_05_63b6:
	db "PRESS START TO", $ff

Data_05_63c5:
	db "   CONFIRM", $ff
ENDC

Func_05_63d0:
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
	ld [wSkipMusicIntro], a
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

Func_05_641a:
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
	dwbe Func_05_6436
	dwbe Func_05_64c6
	dwbe Func_05_6573
	dwbe Func_05_65bb
	dwbe Func_05_65fa
	dwbe Func_05_65e2
	dwbe Func_05_65df

Func_05_6436:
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
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9370
	ld e, $01
	ld d, $1f
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9490
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l6482:
	ld bc, $8aa0
	ld de, $8b70
	call Func_05_66a7
	call Func_05_661b
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64c5
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	ld bc, $94c0
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l64c5:
	ret

Func_05_64c6:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64fd
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $9550
	ld e, $02
	ld d, $1f
	call Func_00_3423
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
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $94f0
	ld e, $01
	ld d, $1f
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $95e0
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l6549:
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l6570
	call Func_00_380d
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
	call Func_00_341b
.l6570:
	jp Func_05_661b

Func_05_6573:
	ld bc, $9550
	call Func_05_6682
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l65af
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $94e0
	ld e, $01
	ld d, $1f
	call Func_00_341b
.l65af:
	ld bc, $88b0
	ld de, $89d0
	call Func_05_6647
	jp Func_05_661b

Func_05_65bb:
	ld bc, $94e0
	ld de, $95a0
	call Func_05_6647
	ld bc, $8910
	call Func_05_6682
	ld bc, $8b00
	ld de, $8b50
	call Func_05_66a7
	ld bc, $9540
	ld de, $95d0
	call Func_05_66d9
	jp Func_05_661b

Func_05_65df:
	jp Func_05_661b

Func_05_65e2:
	ld bc, $89b0
	ld de, $89e0
	call Func_05_66a7
	ld bc, $88e0
	call Func_05_6682
	ld bc, $92f0
	ld de, $9370
	jp Func_05_66d9

Func_05_65fa:
	ld bc, $9540
	ld de, $9610
	call Func_05_6647
	ld bc, $8be0
	ld de, $8ce0
	call Func_05_66a7
	ld bc, $8c60
	call Func_05_6682
	ld bc, $9520
	ld de, $95d0
	call Func_05_66d9

Func_05_661b:
	ld hl, wDF8C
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
	jp Func_00_3423

Func_05_6647:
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	jp Func_00_341b

Func_05_6682:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	ret nz
	push bc
	call Func_00_380d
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
	jp Func_00_341b

Func_05_66a7:
	ld a, [wDE9E]
	and a, $03
	and a, a
	ret nz
	push de
	push bc
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp Func_00_3423

Func_05_66d9:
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp Func_00_341b

Func_05_6702:
	push af
	ld [wTeleporting], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call Func_00_3927
	ld hl, $9100
	call Func_00_3724
	ld hl, $9340
	call Func_00_3754
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wTextTileBase], a
	call Func_00_36f1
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
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l675c:
	ld [hl+], a
	dec e
	jr nz, .l675c
	call Func_00_340f
	call Func_00_336d
	ld a, [wTeleporting]
	and a, a
	jr z, .l6777
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call Func_00_249f
.l6777:
	call Func_00_378a
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_39b4
	ld hl, wC5CA
	ld d, $04
	call Func_00_397b
	xor a, a
	ld [wTextTimer], a
	pop af
	ld bc, Data_05_6bac
	and a, a
	jr nz, .l67a4
	ld bc, Data_05_68a9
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
.l67b3:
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
	call Func_00_2231
	call Func_00_39d6
	call Func_05_6848
	call FarRunObjects
	call Func_00_3403
	ld a, [wTextTileBase]
	and a, a
	jr z, .l6803
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_3935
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
	ld bc, wC5CA
	ld d, $04
	call Func_00_3935
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l67b3
	call Func_00_39ba
	call Func_00_3a31
	xor a, a
	jp Func_00_3998
.l6836:
	call Func_00_2231
	call Func_00_39d6
	call FarRunObjects
	call Func_00_3403
	call UpdateFadeIn
	jp z, .l67b3

Func_05_6848:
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
	call Func_05_688e
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_397b
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

Func_05_688e:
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
	ld [wTextTileBase], a
	ld [wClockFrames], a
	ret

Data_05_68a9:
	baserom $0303

Data_05_6bac:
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

Func_05_641a:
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
	dwbe Func_05_6436
	dwbe Func_05_64c6
	dwbe Func_05_6573
	dwbe Func_05_65bb
	dwbe Func_05_65fa
	dwbe Func_05_65e2
	dwbe Func_05_65df

Func_05_6436:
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
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9370
	ld e, $01
	ld d, $1f
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9490
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l6482:
	ld bc, $8aa0
	ld de, $8b70
	call Func_05_66a7
	call Func_05_661b
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64c5
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	ld bc, $94c0
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l64c5:
	ret

Func_05_64c6:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64fd
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $9550
	ld e, $02
	ld d, $1f
	call Func_00_3423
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
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $94f0
	ld e, $01
	ld d, $1f
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $95e0
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l6549:
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l6570
	call Func_00_380d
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
	call Func_00_341b
.l6570:
	jp Func_05_661b

Func_05_6573:
	ld bc, $9550
	call Func_05_6682
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l65af
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $94e0
	ld e, $01
	ld d, $1f
	call Func_00_341b
.l65af:
	ld bc, $88b0
	ld de, $89d0
	call Func_05_6647
	jp Func_05_661b

Func_05_65bb:
	ld bc, $94e0
	ld de, $95a0
	call Func_05_6647
	ld bc, $8910
	call Func_05_6682
	ld bc, $8b00
	ld de, $8b50
	call Func_05_66a7
	ld bc, $9540
	ld de, $95d0
	call Func_05_66d9
	jp Func_05_661b

Func_05_65df:
	jp Func_05_661b

Func_05_65e2:
	ld bc, $89b0
	ld de, $89e0
	call Func_05_66a7
	ld bc, $88e0
	call Func_05_6682
	ld bc, $92f0
	ld de, $9370
	jp Func_05_66d9

Func_05_65fa:
	ld bc, $9540
	ld de, $9610
	call Func_05_6647
	ld bc, $8be0
	ld de, $8ce0
	call Func_05_66a7
	ld bc, $8c60
	call Func_05_6682
	ld bc, $9520
	ld de, $95d0
	call Func_05_66d9

Func_05_661b:
	ld hl, wDF8C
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
	jp Func_00_3423

Func_05_6647:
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	jp Func_00_341b

Func_05_6682:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	ret nz
	push bc
	call Func_00_380d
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
	jp Func_00_341b

Func_05_66a7:
	ld a, [wDE9E]
	and a, $03
	and a, a
	ret nz
	push de
	push bc
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp Func_00_3423

Func_05_66d9:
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp Func_00_341b

Func_05_6702:
	push af
	ld [wTeleporting], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call Func_00_3927
	ld hl, $9100
	call Func_00_3724
	ld hl, $9340
	call Func_00_3754
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wTextTileBase], a
	call Func_00_36f1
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
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l675c:
	ld [hl+], a
	dec e
	jr nz, .l675c
	call Func_00_340f
	call Func_00_336d
	ld a, [wTeleporting]
	and a, a
	jr z, .l6777
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call Func_00_249f
.l6777:
	call Func_00_378a
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_39b4
	ld hl, wC5CA
	ld d, $04
	call Func_00_397b
	xor a, a
	ld [wTextTimer], a
	pop af
	ld bc, Data_05_6bac
	and a, a
	jr nz, .l67a4
	ld bc, Data_05_68a9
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
.l67b3:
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
	call Func_00_2231
	call Func_00_39d6
	call Func_05_6848
	call FarRunObjects
	call Func_00_3403
	ld a, [wTextTileBase]
	and a, a
	jr z, .l6803
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_3935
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
	ld bc, wC5CA
	ld d, $04
	call Func_00_3935
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l67b3
	call Func_00_39ba
	call Func_00_3a31
	xor a, a
	jp Func_00_3998
.l6836:
	call Func_00_2231
	call Func_00_39d6
	call FarRunObjects
	call Func_00_3403
	call UpdateFadeIn
	jp .l67b3

Func_05_6848:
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
	call Func_05_688e
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_397b
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

Func_05_688e:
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
	ld [wTextTileBase], a
	ld [wClockFrames], a
	ret

Data_05_68a9:
	baserom $0303

Data_05_6bac:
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

Func_05_641a:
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
	dwbe Func_05_6436
	dwbe Func_05_64c6
	dwbe Func_05_6573
	dwbe Func_05_65bb
	dwbe Func_05_65fa
	dwbe Func_05_65e2
	dwbe Func_05_65df

Func_05_6436:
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
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9370
	ld e, $01
	ld d, $1f
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $9490
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l6482:
	ld bc, $8aa0
	ld de, $8b70
	call Func_05_66a7
	call Func_05_661b
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64c5
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	ld bc, $94c0
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l64c5:
	ret

Func_05_64c6:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	jp nz, .l64fd
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $9550
	ld e, $02
	ld d, $1f
	call Func_00_3423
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
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $94f0
	ld e, $01
	ld d, $1f
	call Func_00_341b
	ld b, $00
	ld c, $30
	add hl, bc
	ld bc, $95e0
	ld e, $01
	ld d, $1f
	call Func_00_3423
.l6549:
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l6570
	call Func_00_380d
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
	call Func_00_341b
.l6570:
	jp Func_05_661b

Func_05_6573:
	ld bc, $9550
	call Func_05_6682
	ld a, [wDE9E]
	and a, $03
	and a, a
	jp nz, .l65af
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	ld bc, $94e0
	ld e, $01
	ld d, $1f
	call Func_00_341b
.l65af:
	ld bc, $88b0
	ld de, $89d0
	call Func_05_6647
	jp Func_05_661b

Func_05_65bb:
	ld bc, $94e0
	ld de, $95a0
	call Func_05_6647
	ld bc, $8910
	call Func_05_6682
	ld bc, $8b00
	ld de, $8b50
	call Func_05_66a7
	ld bc, $9540
	ld de, $95d0
	call Func_05_66d9
	jp Func_05_661b

Func_05_65df:
	jp Func_05_661b

Func_05_65e2:
	ld bc, $89b0
	ld de, $89e0
	call Func_05_66a7
	ld bc, $88e0
	call Func_05_6682
	ld bc, $92f0
	ld de, $9370
	jp Func_05_66d9

Func_05_65fa:
	ld bc, $9540
	ld de, $9610
	call Func_05_6647
	ld bc, $8be0
	ld de, $8ce0
	call Func_05_66a7
	ld bc, $8c60
	call Func_05_6682
	ld bc, $9520
	ld de, $95d0
	call Func_05_66d9

Func_05_661b:
	ld hl, wDF8C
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
	jp Func_00_3423

Func_05_6647:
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $01
	ld d, $1f
	jp Func_00_341b

Func_05_6682:
	ld a, [wDE9E]
	and a, $03
	cp a, $02
	ret nz
	push bc
	call Func_00_380d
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
	jp Func_00_341b

Func_05_66a7:
	ld a, [wDE9E]
	and a, $03
	and a, a
	ret nz
	push de
	push bc
	call Func_00_380d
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
	call Func_00_341b
	ld b, $00
	ld c, $20
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp Func_00_3423

Func_05_66d9:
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
	call Func_00_341b
	ld b, $00
	ld c, $10
	add hl, bc
	pop bc
	ld e, $02
	ld d, $1f
	jp Func_00_341b

Func_05_6702:
	push af
	ld [wTeleporting], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	call Func_00_3927
	ld hl, $9100
	call Func_00_3724
	ld hl, $9340
	call Func_00_3754
	xor a, a
	ld [wScreenFlashes], a
	ld [wClockFrames], a
	ld [wDF7D], a
	ld [wShopDone], a
	ld [wTextTileBase], a
	call Func_00_36f1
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
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l675c:
	ld [hl+], a
	dec e
	jr nz, .l675c
	call Func_00_340f
	call Func_00_336d
	ld a, [wTeleporting]
	and a, a
	jr z, .l6777
	ld bc, $0080
	ld de, $0050
	ld a, $54
	call Func_00_249f
.l6777:
	call Func_00_378a
	ld a, $1d
	call Func_00_39e7
	call BlankPalettes
	ld a, $01
	ld [wBlankTimer], a
	ld a, $47
	ldh [rLCDC], a
	call Func_00_39b4
	ld hl, wC5CA
	ld d, $04
	call Func_00_397b
	xor a, a
	ld [wTextTimer], a
	pop af
	ld bc, Data_05_6bac
	and a, a
	jr nz, .l67a4
	ld bc, Data_05_68a9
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
.l67b3:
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
	call Func_00_2231
	call Func_00_39d6
	call Func_05_6848
	call FarRunObjects
	call Func_00_3403
	ld a, [wTextTileBase]
	and a, a
	jr z, .l6803
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_3935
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
	ld bc, wC5CA
	ld d, $04
	call Func_00_3935
	call UpdateFadeIn
	ld a, [wShopDone]
	and a, a
	jr z, .l67b3
	call Func_00_39ba
	call Func_00_3a31
	xor a, a
	jp Func_00_3998
.l6836:
	call Func_00_2231
	call Func_00_39d6
	call FarRunObjects
	call Func_00_3403
	call UpdateFadeIn
	jp z, .l67b3

Func_05_6848:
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
	call Func_05_688e
	xor a, a
	ld [wTextTileBase], a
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
	call Func_00_397b
	pop de
	ld hl, wCollectibles
	add hl, bc
	ld c, $10
	call ConvertText
	ld h, d
	ld l, e

Func_05_688e:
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
	ld [wTextTileBase], a
	ld [wClockFrames], a
	ret

Data_05_68a9:
	baserom $0303

Data_05_6bac:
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

Func_05_6d76:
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
	ld [wDF8D], a
	ld bc, Data_05_7162
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l6d99
	ld bc, Data_05_701a
.l6d99:
	call Func_05_7d2c
	ld c, $05
	call Func_05_7ecd
IF _ENGLISH
	ld bc, Data_05_7244
ELIF _JAPANESE
	ld bc, Data_05_6f8f_JPProto
ENDC
	jp Func_05_7ec0

Func_05_6da7:
	ld h, d
	ld l, e
	ld de, Data_05_6dbd
	push hl
	call Func_05_7d4c
	pop hl
	push hl
	call Func_05_6fb4
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_6dbd:
	dwbe Func_05_6dd1
	dwbe Func_05_7c61
	dwbe Func_05_6efb
	dwbe Func_05_6df6
	dwbe Func_05_6e1e
	dwbe Func_05_6f5e
	dwbe Func_05_6e8c
	dwbe Func_05_6f2f
	dwbe Func_05_6e7a
	dwbe Func_05_6e2a

Func_05_6dd1:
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
	call Func_05_7ecd
	ret

Func_05_6df6:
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

Func_05_6e1e:
	pop hl
	bit 4, e
	ret z
	call Func_05_6e36
	ld a, $53
	jp Func_00_249f

Func_05_6e2a:
	pop hl
	bit 4, e
	ret z
	call Func_05_6e36
	ld a, $55
	jp Func_00_249f

Func_05_6e36:
	inc c
	inc c
	ld a, [bc]
	dec c
	dec c
	ldh [hFFD8], a
	res 4, e
	ld [hl], e
	ld a, $0f
	ld [hl], a
IF _US || _REVA
	ld bc, Data_05_7284
ELIF _PROTO
	ld bc, Data_05_725b_Proto
ELIF _JPPROTO
	ld bc, Data_05_6fcf_JPProto
ELIF _JP
	ld bc, Data_05_6f49_JP
ENDC
	call Func_05_7ec0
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
	ldh [hFFD7], a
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

Func_05_6e7a:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, $1a
	ld [wSfxRequest1], a
IF _US || _REVA
	ld bc, Data_05_7270
ELIF _PROTO
	ld bc, Data_05_7247_Proto
ELIF _JPPROTO
	ld bc, Data_05_6fbb_JPProto
ELIF _JP
	ld bc, Data_05_6f35_JP
ENDC
	jp Func_05_7ec0

Func_05_6e8c:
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
	jp Jump_05_6ed4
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
	ld bc, Data_05_7255
ELIF _PROTO
	ld bc, Data_05_722c_Proto
ELIF _JPPROTO
	ld bc, Data_05_6fa0_JPProto
ELIF _JP
	ld bc, Data_05_6f1a_JP
ENDC
	jp Func_05_7ec0

Jump_05_6ed4:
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

Func_05_6efb:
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
	ld bc, Data_05_727c
ELIF _PROTO
	ld bc, Data_05_7253_Proto
ELIF _JPPROTO
	ld bc, Data_05_6fc7_JPProto
ELIF _JP
	ld bc, Data_05_6f41_JP
ENDC
	jp Func_05_7ec0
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

Func_05_6f2f:
	pop hl
	bit 4, e
	jr nz, .l6f48
	push hl
	call Func_05_7dee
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
	jp Jump_05_79ee
.l6f48:
	res 4, e
	ld [hl], e
	ld c, $00
	call Func_05_7ecd
	ld bc, Data_05_6f59
	ld de, Data_05_6f59
	jp Jump_05_7dd3

Data_05_6f59:
	db $14, $10, $14, $04, $ff

Func_05_6f5e:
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
	jr nz, Func_05_6faa
	ld bc, $00f0
	ld de, $00d8
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l6f9c
	ld de, $00e0
	ld bc, $00b0
.l6f9c:
	ld a, $01
	ld [wDF8D], a
	call Func_05_6faa
	ld a, $0e
	call Func_00_249f
	ret

Func_05_6faa:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret

Func_05_6fb4:
	ld a, [wDF8D]
	and a, a
	ret z
IF _US || _REVA
	ld de, Data_05_7006
ELIF _PROTO
	ld de, Data_05_6fdd_Proto
ELIF _JPPROTO
	ld de, Data_05_6d51_JPProto
ELIF _JP
	ld de, Data_05_6ccb_JP
ENDC
	ldh a, [hFFA6]
	cp a, $28
	jr z, .l6fc5
IF _US || _REVA
	ld de, Data_05_7010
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
	ld [wDF8D], a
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

Data_05_7006:
	db $71, $62, $71, $84, $71, $c4, $71, $ec, $72, $36

Data_05_7010:
	db $70, $1a, $70, $4c, $70, $8e, $70, $f4, $71, $3e
ELIF _PROTO

Data_05_6fdd_Proto:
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

Data_05_701a:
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

Data_05_7162:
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

Data_05_7244:
	db $81, $69, $03, $07, $0b, $0f, $0f, $0f, $0f, $0f, $0f, $0b, $07, $03, $80, $72
	db $44

Data_05_7255:
	db $84, $08, $13, $17, $13, $17, $13, $17, $13, $17, $13, $16, $83, $72, $57, $82
	db $00, $00, $91, $00, $97, $00, $85, $8f, $80, $72, $44

Data_05_7270:
	db $84, $03, $13, $17, $83, $72, $72, $85, $8f, $80, $72, $44

Data_05_727c:
	db $11, $15, $90, $15, $11, $80, $72, $44

Data_05_7284:
	db $1b, $80, $72, $44, $03, $07, $0b, $0f, $80, $72, $8c, $97, $bd, $91, $dd, $17
ELIF _PROTO

Data_05_7244:
	db $81, $69, $03, $07, $0b, $0f, $0f, $0f, $0f, $0f, $0f, $0b, $07, $03, $80, $72
	db $1b

Data_05_722c_Proto:
	db $84, $08, $13, $17, $13, $17, $13, $17, $13, $17, $13, $16, $83, $72, $2e, $82
	db $00, $00, $91, $00, $97, $00, $85, $8f, $80, $72, $1b

Data_05_7247_Proto:
	db $84, $03, $13, $17, $83, $72, $49, $85, $8f, $80, $72, $1b

Data_05_7253_Proto:
	db $11, $15, $90, $15, $11, $80, $72, $1b

Data_05_725b_Proto:
	db $1b, $80, $72, $1b, $03, $07, $0b, $0f, $80, $72, $63, $97, $bd, $91, $dd, $17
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
ENDC
	db $82, $ec, $0a, $17, $17, $17, $17, $95

Func_05_729c:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 1, [hl]
	xor a, a
	ld [wDF8C], a
	ld [wDF8D], a
	ld [wMapAutoWalkTable], a
	ld bc, Data_05_747c
	call Func_05_7d2c
	ld c, $05
	call Func_05_7ecd
	ld bc, Data_05_7598
	jp Func_05_7ec0

Func_05_72c0:
	ld h, d
	ld l, e
	ld de, Data_05_72d6
	push hl
	call Func_05_7d4c
	pop hl
	push hl
	call Func_05_7429
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_72d6:
	dwbe Func_05_72e6
	dwbe Func_05_7300
	dwbe Func_05_7383
	dwbe Func_05_733d
	dwbe Func_05_73e0
	dwbe Func_05_735a
	dwbe Func_05_7c61
	dwbe Func_05_732b

Func_05_72e6:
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

Func_05_7300:
	pop hl
	res 4, e
	ld [hl], e
	xor a, a
	ld [wDF8D], a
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

Func_05_732b:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, $1a
	ld [wSfxRequest1], a
IF _US || _REVA
	ld bc, Data_05_759c
ELIF _PROTO
	ld bc, Data_05_7573_Proto
ELIF _JPPROTO
	ld bc, Data_05_72e7_JPProto
ELIF _JP
	ld bc, Data_05_7261_JP
ENDC
	jp Func_05_7ec0

Func_05_733d:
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
	call Func_05_7ecd
	ld bc, Data_05_75ab
	call Func_05_7ec0
	jp Jump_05_79ee

Func_05_735a:
	pop hl
	bit 4, e
	jr nz, .l737a
	ld a, $01
	ld [wDF8D], a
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
	ld bc, Data_05_75a3
ELIF _PROTO
	ld bc, Data_05_757a_Proto
ELIF _JPPROTO
	ld bc, Data_05_72ee_JPProto
ELIF _JP
	ld bc, Data_05_7268_JP
ENDC
	jp Func_05_7ec0

Func_05_7383:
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
	ld hl, Data_05_73c2
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, hFFD7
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
	jp Func_00_249f

Data_05_73c2:
	db $05, $92, $00, $44, $00, $a6, $0b, $97, $00, $4b, $00, $a9, $17, $a6, $00, $4f
	db $00, $a9, $33, $bc, $00, $53, $00, $ae, $48, $c6, $00, $56, $00, $b3

Func_05_73e0:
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
	jr nz, Func_05_741f
	ld a, l
	and a, $e0
	add a, $09
	ld bc, $00ca
	ld de, $00a2
	call Func_05_741f
	ld a, $0e
	jp Func_00_249f

Func_05_741f:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $0f
	ld [hl], a
	ret

Func_05_7429:
	ld a, [wDF8D]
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
	ld [wDF8D], a
	ld a, [wMapAutoWalkTable]
	inc a
	ld [wMapAutoWalkTable], a
	sla a
IF _US || _REVA
	ld de, Data_05_7472
ELIF _PROTO
	ld de, Data_05_7449_Proto
ELIF _JPPROTO
	ld de, Data_05_71bd_JPProto
ELIF _JP
	ld de, Data_05_7137_JP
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

Data_05_7472:
	db $74, $7c, $74, $ac, $74, $f4, $75, $3e, $75, $96
ELIF _PROTO

Data_05_7449_Proto:
	db $74, $53, $74, $83, $74, $cb, $75, $15, $75, $6d
ELIF _JPPROTO

Data_05_71bd_JPProto:
	db $71, $c7, $71, $f7, $72, $3f, $72, $89, $72, $e1
ELIF _JP

Data_05_7137_JP:
	db $71, $41, $71, $71, $71, $b9, $72, $03, $72, $5b
ENDC

Data_05_747c:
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

Data_05_7598:
	db $81, $68, $00, $95
IF _US || _REVA

Data_05_759c:
	db $17, $17, $85, $8f, $80, $75, $98

Data_05_75a3:
	db $97, $d8, $82, $00, $28, $80, $75, $98
ELIF _PROTO

Data_05_7573_Proto:
	db $17, $17, $85, $8f, $80, $75, $6f

Data_05_757a_Proto:
	db $97, $d8, $82, $00, $28, $80, $75, $6f
ELIF _JPPROTO

Data_05_72e7_JPProto:
	db $17, $17, $85, $8f, $80, $72, $e3

Data_05_72ee_JPProto:
	db $97, $d8, $82, $00, $28, $80, $72, $e3
ELIF _JP

Data_05_7261_JP:
	db $17, $17, $85, $8f, $80, $72, $5d

Data_05_7268_JP:
	db $97, $d8, $82, $00, $28, $80, $72, $5d
ENDC

Data_05_75ab:
	db $97, $bd, $91, $dd, $17, $82, $ec, $0a, $17, $17, $17, $17, $95

Func_05_75b8:
	ld h, d
	ld l, e
	xor a, a
	ld [wShopScriptPtr], a
	ld [wDF8C], a
IF !_JP
	ld bc, Data_05_77f6
ELIF _JP
	ld bc, Data_05_74be_JP
ENDC
	call Func_05_7d2c
	ld c, $03
	call Func_05_7ecd
IF _US || _REVA
	ld bc, Data_05_7878
ELIF _PROTO
	ld bc, Data_05_784f_Proto
ELIF _JPPROTO
	ld bc, Data_05_75c3_JPProto
ELIF _JP
	ld bc, Data_05_7540_JP
ENDC
	jp Func_05_7ec0

Func_05_75d2:
	ld h, d
	ld l, e
	ld de, Data_05_75e8
	push hl
	call Func_05_7d4c
	pop hl
	push hl
	call Func_05_76b3
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_75e8:
	dwbe Func_05_75f8
	dwbe Func_05_7668
	dwbe Func_05_7612
	dwbe Func_05_7696
	dwbe Func_05_77b1
	dwbe Func_05_7735
	dwbe Func_05_7c61
	dwbe Func_05_777a

Func_05_75f8:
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

Func_05_7612:
	pop hl
	bit 4, e
	ret z
	inc c
	inc c
	ld a, [bc]
	ld [wTemp], a
	dec c
	dec c
	ldh [hFFD7], a
	res 4, e
	ld [hl], e
	ld c, $03
	call Func_05_7ecd
	ld bc, Data_05_7876
	call Func_05_7ec0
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
	jp Func_00_249f

Func_05_7668:
	pop hl
	bit 4, e
	ret z
	inc c
	inc c
	ld a, [bc]
	dec c
	dec c
	ldh [hFFD7], a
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
	jp Func_00_249f

Func_05_7696:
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
	call Func_05_7ecd
IF _US || _REVA
	ld bc, Data_05_78a3
ELIF _PROTO
	ld bc, Data_05_787a_Proto
ELIF _JPPROTO
	ld bc, Data_05_75ee_JPProto
ELIF _JP
	ld bc, Data_05_756b_JP
ENDC
	call Func_05_7ec0
	jp Jump_05_79ee

Func_05_76b3:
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
	jp Func_05_7ecd
.l76de:
	pop hl
	call Func_05_7ecd
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	bit 1, [hl]
	ret z
	ld a, [wDF8C]
IF _JP
	cp a, $03
	ret nc
ENDC
	inc a
	ld [wDF8C], a
	sla a
IF _US || _REVA
	ld de, Data_05_772d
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
	call Func_05_7ecd
	ld bc, Data_05_7880
	jp Func_05_7ec0
	db $c9
IF _US || _REVA

Data_05_772d:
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

Func_05_7735:
	pop hl
	bit 4, e
	jr nz, .l774f
	push hl
	call Func_05_7dee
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
	call Func_05_7ecd
IF _US || _REVA
	ld bc, Data_05_7878
ELIF _PROTO
	ld bc, Data_05_784f_Proto
ELIF _JPPROTO
	ld bc, Data_05_75c3_JPProto
ELIF _JP
	ld bc, Data_05_7540_JP
ENDC
	call Func_05_7ec0
IF !_JPPROTO
	ld bc, Data_05_776b
	ld de, Data_05_776b
ELIF _JPPROTO
	ld bc, Data_05_74b6_JPProto
	ld de, Data_05_74b6_JPProto
ENDC
	jp Jump_05_7dd3
IF !_JPPROTO

Data_05_776b:
	db $11, $19, $11, $1f, $08, $1f, $11, $1f, $1b, $1f, $11, $1f, $11, $17, $ff
ELIF _JPPROTO

Data_05_74b6_JPProto:
	db $11, $19, $11, $1f, $08, $1f, $11, $1f, $1b, $1f, $11, $1f, $11, $17

Data_05_74c4_JPProto:
	db $ff
ENDC

Func_05_777a:
	pop hl
	bit 4, e
	jr nz, .l7791
	push hl
	call Func_05_7dee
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
	call Func_05_7ecd
	ld bc, Data_05_77a2
	ld de, Data_05_77a2
	jp Jump_05_7dd3

Data_05_77a2:
	db $11, $1b, $09, $1b, $1a, $1b, $09, $1b, $1a, $1b, $11, $1b, $11, $14, $ff

Func_05_77b1:
	pop hl
	bit 4, e
	jr nz, .l77cb
	push hl
	call Func_05_7dee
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
	call Func_05_7ecd
IF _US || _REVA
	ld bc, Data_05_7878
ELIF _PROTO
	ld bc, Data_05_784f_Proto
ELIF _JPPROTO
	ld bc, Data_05_75c3_JPProto
ELIF _JP
	ld bc, Data_05_7540_JP
ENDC
	call Func_05_7ec0
	ld a, $01
	ld [wShopScriptPtr], a
	ld bc, Data_05_77e7
	ld de, Data_05_77e7
	jp Jump_05_7dd3

Data_05_77e7:
	db $11, $20, $08, $20, $1b, $20, $08, $20, $1b, $20, $11, $20, $11, $17, $ff
IF !_JP

Data_05_77f6:
	db $00, $0a, $01, $00, $01, $01, $00, $19, $01, $00, $01, $01, $00, $23, $05, $00
	db $00, $10, $02, $00, $02, $01, $01, $00, $00, $40, $02, $00, $02, $01, $00, $10
	db $01, $01, $00, $40, $05, $00, $06, $d8, $00, $64, $04, $00, $00, $28, $01, $00
	db $01, $01, $00, $14, $05, $00, $00, $0a, $02, $00, $02, $01, $00, $10, $01, $01
	db $00, $40, $02, $00, $02, $01, $00, $10, $01, $00, $00, $40, $05, $00, $06, $da
	db $00, $64, $04, $00, $00, $28, $01, $00, $01, $01, $00, $14, $05, $00, $02, $00
	db $02, $01, $00, $10, $01, $01, $00, $1e, $02, $00, $02, $01, $00, $10, $01, $00
	db $00, $28, $05, $00, $06, $de, $00, $64, $04, $00, $00, $28, $07, $00, $03, $00
ELIF _JP

Data_05_74be_JP:
	db $00, $0a, $01, $00, $01, $01

Data_05_74c4_JP:
	db $00, $19, $01, $00, $01, $01, $00, $23, $05, $00, $00, $10, $02, $00, $02, $01
	db $01, $00, $00, $40, $02, $00, $02, $01, $00, $10, $01, $01, $00, $40, $05, $00
	db $06, $d8, $00, $64, $04, $00, $00, $28, $01, $00, $01, $01, $00, $14, $05, $00
	db $00, $0a, $02, $00, $02, $01, $00, $10, $01, $01, $00

Data_05_74ff_JP:
	db $40, $02, $00, $02, $01, $00, $10, $01, $00, $00, $40, $05, $00, $06, $da, $00
	db $64, $04, $00, $00, $28, $01, $00, $01, $01, $00, $14, $05, $00, $02, $00, $02
	db $01, $00, $10, $01, $01, $00, $1e, $02, $00, $02, $01, $00, $10, $01, $00, $00
	db $28, $05, $00, $06, $de, $00, $64, $04, $00, $00, $28, $07, $00, $03, $00
ENDC

Data_05_7876:
	db $00, $95
IF _US || _REVA

Data_05_7878:
	db $81, $64, $01, $05, $09, $80, $78, $7a
ELIF _PROTO

Data_05_784f_Proto:
	db $81, $64, $01, $05, $09, $80, $78, $51
ELIF _JPPROTO

Data_05_75c3_JPProto:
	db $81, $64, $01, $05, $09, $80, $75, $c5
ELIF _JP

Data_05_7540_JP:
	db $81, $64, $01, $05, $09, $80, $75, $42
ENDC

Data_05_7880:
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

Data_05_78a3:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $78, $aa, $96
ELIF _PROTO

Data_05_787a_Proto:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $78, $81, $96
ELIF _JPPROTO

Data_05_75ee_JPProto:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $75, $f5, $96
ELIF _JP

Data_05_756b_JP:
	db $81, $64, $82, $00, $0a, $84, $08, $9c, $03, $9c, $03, $83, $75, $72, $96
ENDC

Func_05_78b2:
	ld h, d
	ld l, e
	ld a, $01
	ld [wDF8C], a
	ld bc, Anim_05_7a33
	call Func_05_7d2c
	ld c, $05
	call Func_05_7ecd
	ld bc, Anim_05_7a61
	jp Func_05_7ec0

Func_05_78ca:
	ld h, d
	ld l, e
	ld de, Data_05_78db
	push hl
	call Func_05_7d4c
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_78db:
	dwbe Func_05_78e7
	dwbe Func_05_7901
	dwbe Func_05_7925
	dwbe Func_05_7913
	dwbe Func_05_793e
	dwbe Func_05_79b8

Func_05_78e7:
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

Func_05_7901:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld c, $05
	call Func_05_7ecd
	ld bc, Anim_05_7a65
	jp Func_05_7ec0

Func_05_7913:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, $1a
	ld [wSfxRequest1], a
	ld bc, Anim_05_7a80
	jp Func_05_7ec0

Func_05_7925:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	ld a, l
	add a, $f7
	ld l, a
	ld c, $00
	call Func_05_7ecd
	ld bc, Anim_05_7a98
	call Func_05_7ec0
	jp Jump_05_79ee

Func_05_793e:
	pop hl
	bit 4, e
	jr nz, .l7990
	ld a, [wDF8D]
	inc a
	ld [wDF8D], a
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
	ld a, [wDF8C]
	ld b, $04
	sub a, b
	ld [wDF8C], a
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
	ld a, [wTeleporting]
	and a, a
	ret z
	xor a, a
	ld [wTeleporting], a
	ld c, $00
	call Func_05_7ecd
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
	ld a, [wDF8C]
	ld b, $04
	add a, b
	ld [wDF8C], a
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
	jp Func_00_249f

Func_05_79b8:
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
	ld hl, Data_05_79e8
	add hl, de
	ld a, [hl+]
	ldh [hFFD7], a
	ld a, [hl]
	ldh [hFFD8], a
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
	jp Func_00_249f

Data_05_79e8:
	db $ec, $f6, $e2, $00, $ec, $0a

Jump_05_79ee:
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
	call Func_00_39e7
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
	ldh [hFFD7], a
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $15
	jp Func_00_249f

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

Anim_05_7a83:
	frame 1, 3

Anim_05_7a84:
	frame 2, 3

Anim_05_7a85:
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

Func_05_7aac:
	ld h, d
	ld l, e
	ld a, $00
	ld [wDF8C], a
	ld bc, Data_05_7c82
	call Func_05_7d2c
	ld c, $00
	call Func_05_7ecd
	ld bc, Data_05_7ce8
	jp Func_05_7ec0

Func_05_7ac4:
	ld h, d
	ld l, e
	ld de, Data_05_7ad5
	push hl
	call Func_05_7d4c
	pop hl
	ld a, l
	add a, $17
	ld l, a
	res 0, [hl]
	ret

Data_05_7ad5:
	dwbe Func_05_7b1f
	dwbe Func_05_7b39
	dwbe Func_05_7c05
	dwbe Func_05_7b7b
	dwbe Func_05_7c20
	dwbe Func_05_7c61
	dwbe Func_05_7ae3

Func_05_7ae3:
	pop hl
	bit 4, e
	jr nz, .l7af4
	ld a, l
	add a, $ec
	ld l, a
	ld a, $9c
	ld [wTemp], a
	jp Jump_05_6ed4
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
	call Func_05_7ecd
IF _US || _REVA
	ld bc, Data_05_7d07
ELIF _PROTO
	ld bc, Data_05_7cde_Proto
ELIF _JPPROTO
	ld bc, Data_05_7a52_JPProto
ELIF _JP
	ld bc, Data_05_79cf_JP
ENDC
	jp Func_05_7ec0

Func_05_7b1f:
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

Func_05_7b39:
	pop hl
	bit 4, e
	jr nz, .l7b55
	push hl
	call Func_05_7dee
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
	call Func_05_7ecd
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
	ld bc, Data_05_7cf6
ELIF _PROTO
	ld bc, Data_05_7ccd_Proto
ELIF _JPPROTO
	ld bc, Data_05_7a41_JPProto
ELIF _JP
	ld bc, Data_05_79be_JP
ENDC
	call Func_05_7ec0
IF _US
.l7b6d:
	ld bc, Data_05_7b76
	ld de, Data_05_7b76
ELIF !_US
.l7b6d:
	ld bc, Data_05_7b76_RevA
	ld de, Data_05_7b76_RevA
ENDC
	jp Jump_05_7dd3
IF _US

Data_05_7b76:
	db $11, $0e

Data_05_7b78:
	db $11, $0e, $ff
ELIF !_US

Data_05_7b76_RevA:
	db $11, $0e, $11, $0e, $ff
ENDC

Func_05_7b7b:
	pop hl
	bit 4, e
	jr nz, .l7bc5
	push hl
	call Func_05_7dee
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
	call Func_05_7ecd
IF _US || _REVA
	ld bc, Data_05_7d07
ELIF _PROTO
	ld bc, Data_05_7cde_Proto
ELIF _JPPROTO
	ld bc, Data_05_7a52_JPProto
ELIF _JP
	ld bc, Data_05_79cf_JP
ENDC
	call Func_05_7ec0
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
	call Func_05_7ecd
	ld bc, Data_05_7be7
	ld de, Data_05_7be7
	ld a, [wDF8C]
	cpl
	and a, $01
	ld [wDF8C], a
	jr z, .l7be4
	ld bc, Data_05_7bf6
	ld de, Data_05_7bf6
.l7be4:
	jp Jump_05_7dd3

Data_05_7be7:
	db $11, $06, $0d, $06, $0d, $1a, $11, $06, $17, $06, $17, $17, $11, $0e, $ff

Data_05_7bf6:
	db $11, $06, $17, $06, $17, $17, $11, $06, $0d, $06, $0d, $1a, $11, $0e, $ff

Func_05_7c05:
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
	call Func_05_7ecd
IF _US || _REVA
	ld bc, Data_05_7d20
ELIF _PROTO
	ld bc, Data_05_7cf7_Proto
ELIF _JPPROTO
	ld bc, Data_05_7a6b_JPProto
ELIF _JP
	ld bc, Data_05_79e8_JP
ENDC
	call Func_05_7ec0
	jp Jump_05_79ee

Func_05_7c20:
	pop hl
	bit 4, e
	ret z
	res 4, e
	ld [hl], e
	push bc
IF _US || _REVA
	ld bc, Data_05_7cec
ELIF _PROTO
	ld bc, Data_05_7cc3_Proto
ELIF _JPPROTO
	ld bc, Data_05_7a37_JPProto
ELIF _JP
	ld bc, Data_05_79b4_JP
ENDC
	call Func_05_7ec0
	pop bc
	inc c
	inc c
	ld a, [bc]
	ld e, a
	ld d, $00
	push hl
IF !_REVA
	ld hl, Data_05_7c57
ELIF _REVA
	ld hl, Data_05_7c57_RevA
ENDC
	add hl, de
	ld a, [hl+]
	ldh [hFFD7], a
	ld a, [hl]
	ldh [hFFD8], a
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
	jp Func_00_249f
IF !_REVA

Data_05_7c57:
	db $05, $0f, $fb, $0f, $0f, $0a, $f1, $0f, $00, $0f
ELIF _REVA

Data_05_7c57_RevA:
	db $05, $0f, $fb, $0f, $0f, $0a, $f1

Data_05_7c5e_RevA:
	db $0f, $00, $0f
ENDC

Func_05_7c61:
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

Data_05_7c82:
	db $01, $00, $04, $00, $00, $0a, $04, $02, $00, $64, $03, $00, $05, $f2, $01, $01
	db $06, $00, $01, $00, $04, $00, $00, $0a, $04, $02, $00, $0a, $04, $04, $00, $64
	db $03, $00, $05, $ee, $01, $01, $06, $00, $01, $00, $04, $00, $00, $0a, $04, $02
IF !_JPPROTO
	db $00, $0a, $04, $04, $00, $0a, $04, $06, $00, $64, $03, $00, $05, $ea, $01, $01
	db $06, $00, $01, $00, $04, $00, $00, $0a, $04, $02, $00, $0a, $04, $04, $00, $0a
	db $04, $06, $00, $28, $04, $04, $00, $0a, $04, $06, $00, $64, $03, $00, $05, $e2
	db $01, $01, $06, $00, $02, $00
ELIF _JPPROTO
	db $00, $0a

Data_05_79ff_JPProto:
	db $04, $04, $00, $0a, $04, $06, $00, $64, $03, $00, $05, $ea, $01, $01, $06, $00
	db $01, $00, $04, $00, $00, $0a, $04, $02, $00, $0a, $04, $04, $00, $0a, $04, $06
	db $00, $28, $04, $04, $00, $0a, $04, $06, $00, $64, $03, $00, $05, $e2, $01, $01
	db $06, $00, $02, $00
ENDC

Data_05_7ce8:
	db $81, $4c, $00, $95
IF _US || _REVA

Data_05_7cec:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $7c, $e8

Data_05_7cf6:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $7c, $f8, $00, $80, $7c
	db $e8

Data_05_7d07:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $7d, $09, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $7c, $e8

Data_05_7d20:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $7d, $25, $96
ELIF _PROTO

Data_05_7cc3_Proto:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $7c, $bf

Data_05_7ccd_Proto:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $7c, $cf, $00, $80, $7c
	db $bf

Data_05_7cde_Proto:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $7c, $e0, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $7c, $bf

Data_05_7cf7_Proto:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $7c, $fc, $96
ELIF _JPPROTO

Data_05_7a37_JPProto:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $7a, $33

Data_05_7a41_JPProto:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $7a, $43, $00, $80, $7a
	db $33

Data_05_7a52_JPProto:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $7a, $54, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $7a, $33

Data_05_7a6b_JPProto:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $7a, $70, $96
ELIF _JP

Data_05_79b4_JP:
	db $03, $07, $0b, $07, $03, $85, $8f, $80, $79, $b0

Data_05_79be_JP:
	db $84, $03, $02, $0c, $06, $0c, $0a, $0c, $06, $0c, $83, $79, $c0, $00, $80, $79
	db $b0

Data_05_79cf_JP:
	db $84, $08, $02, $06, $0a, $06, $02, $06, $0a, $06, $83, $79, $d1, $82, $00, $00
	db $91, $00, $97, $00, $85, $8f, $80, $79, $b0

Data_05_79e8_JP:
	db $82, $00, $32, $84, $05, $00, $04, $08, $83, $79, $ed, $96
ENDC

Func_05_7d2c:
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

Func_05_7d4c:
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

Unused_05_7d8a:
	push af
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hFFD7], a
	bit 0, a
	ld a, d
	jr z, .l7d9b
	dec a
	cpl
.l7d9b:
	ldh [hFFD8], a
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
	jp Func_00_249f

Jump_05_7dd3:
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
	ld hl, wC5E5
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl], c
	ld a, $ff
	ld [wC5E7], a
	pop hl
	ret

Func_05_7dee:
	push hl
	ld hl, wC5E5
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
	call Func_05_7e7c
	sub a, b
	dec a
	cpl
	sla a
	ld b, a
	call Func_05_7e7c
	sub a, c
	dec a
	cpl
	sla a
	ld c, a
	ld a, l
	and a, $e0
	add a, $12
	ld l, a
	ld a, [wC5E7]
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
	ld hl, wC5E5
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	inc bc
	inc bc
	ld a, c
	ld [hl-], a
	ld [hl], b
	ld a, $ff
	ld [wC5E7], a
	pop hl
.l7e6d:
	xor a, a
	ret
.l7e6f:
	xor a, a
	ld [wC5E7], a
	ld [hl], b
	inc l
	ld [hl], c
	xor a, a
	ret
.l7e78:
	ld a, $01
	pop hl
	ret

Func_05_7e7c:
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

Unused_05_7e89:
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

Func_05_7ec0:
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

Func_05_7ecd:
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

Data_05_7edd:
	baserom $002d

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _REVA

Data_05_7edd:
	baserom $0036

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _PROTO

Data_05_7edd:
	baserom $0056

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _JPPROTO
	baserom $0035

Data_05_7edd:
	baserom $02b9

Data_05_7f0a:
	baserom $0065

Data_05_7f6f:
	baserom_rest
ELIF _JP
	ds 94, $00

Data_05_7c03_JP:
	ds 90, $00

Data_05_7c5d_JP:
	ds 697, $00

Data_05_7f16_JP:
	ds 101, $00

Data_05_7f7b_JP:
	ds 133, $00
ENDC
