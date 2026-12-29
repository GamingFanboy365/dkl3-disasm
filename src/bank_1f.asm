SECTION "Bank 1f", ROMX[$4000], BANK[$1f]
	baserom $0300

Data_1f_4300:
	baserom $058c
IF _ENGLISH

Data_1f_488c:
	baserom $0020

Data_1f_48ac:
	baserom $0080

; 8 frames, 4 game frames each: tile number (even) with bit 0 = X flip
CollectibleSpinFrames_2:
	baserom $0008

Data_1f_4934:
	baserom $02b0

Data_1f_4be4:
	baserom $0010

Data_1f_4bf4:
	baserom $02b0

Data_1f_4ea4:
	baserom $0560

; 136 records x 2, indexed by sprite set: nibbles for forward/backward extent, then down/up extent, in units of 4 pixels
SpriteHitboxes_2:
	baserom $0110
ELIF _JPPROTO

Data_1f_488c_JPProto:
	db $00, $00, $00, $00, $00, $00, $6c, $00, $92, $6c, $28, $fe, $50, $fe, $40, $fe
	db $40, $fe, $82, $7c, $82, $7c, $44, $38, $44, $38, $28, $10, $10, $00, $00, $00

Data_1f_48ac_JPProto:
	db $10, $00, $10, $20, $20, $18, $38, $50, $58, $30, $70, $38, $58, $3c, $5c, $38
	db $2c, $5e, $36, $0c, $1a, $24, $04, $18, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $10, $20, $30, $40, $70, $20, $70, $a0, $f0, $60, $b0, $68, $b8, $70
	db $54, $b8, $2d, $5e, $1a, $25, $04, $0a, $00, $00, $00, $00, $00, $00, $00, $00
	db $30, $00, $30, $40, $50, $20, $30, $e0, $f0, $60, $e0, $70, $b0, $78, $78, $b0
	db $58, $34, $3c, $58, $1c, $28, $0c, $10, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $20, $10, $20, $18, $38, $70, $78, $30, $78, $30, $70, $38, $70, $3c
	db $5c, $38, $3c, $58, $28, $1c, $10, $2c, $0c, $10, $00, $00, $00, $00, $00, $00

CollectibleSpinFrames:
	db $78, $7a, $7c, $7e, $7f, $7d, $7b, $79

Data_1f_4934_JPProto:
	baserom $02b0

Data_1f_4be4_JPProto:
	db $00, $00, $1c, $00, $22, $08, $22, $04, $22, $00, $1c, $00, $00, $00, $00, $00

Data_1f_488c:
	baserom $02b0

Data_1f_48ac:
	baserom $0560

SpriteHitboxes:
	db $11, $10, $22, $80, $11, $00, $13, $20, $22, $80, $42, $32, $11, $51, $22, $70
	db $33, $60, $22, $00, $32, $11, $22, $60, $a7, $52, $11, $20, $22, $60, $22, $30
	db $11, $25, $00, $00, $11, $60, $00, $00, $22, $10, $00, $11, $22, $80, $62, $06
	db $22, $20, $10, $44, $22, $00, $22, $00, $00, $00, $44, $06, $21, $88, $00, $00
	db $11, $00, $22, $30, $22, $60, $22, $60, $22, $60, $22, $60, $22, $61, $22, $60
	db $20, $60, $20, $60, $23, $60, $22, $60, $22, $40, $22, $40, $00, $00, $00, $00
	db $22, $10, $11, $11, $33, $31, $22, $60, $00, $00, $11, $11, $22, $22, $22, $00
	db $22, $22, $22, $00, $11, $11, $11, $22, $00, $00, $22, $00, $14, $24, $22, $60
	db $21, $60, $22, $60, $22, $60, $22, $60, $22, $21, $22, $06, $22, $80, $22, $60
	db $22, $40, $20, $60, $20, $60, $23, $60, $55, $50, $22, $60, $22, $60, $22, $60
	db $11, $00, $22, $60, $22, $30, $34, $60, $34, $60, $45, $62, $22, $40, $22, $40
	db $22, $60, $22, $60, $22, $60, $22, $60, $22, $60, $22, $41, $22, $41, $22, $40
	db $22, $61, $22, $31, $22, $80, $22, $40, $11, $24, $08, $11, $ff, $00, $00, $00
	db $22, $a0, $23, $72, $11, $20, $44, $11, $33, $40, $11, $11, $11, $11, $00, $00
	db $22, $20, $11, $11, $00, $00, $00, $00, $22, $60, $00, $00, $22, $a0, $43, $80
	db $43, $80, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $20, $00, $00, $00, $00, $22, $ff, $22, $20, $22, $20, $24, $60

Data_1f_5514_JPProto:
	db $00, $00, $00, $00, $00, $00, $00, $01, $00, $02, $00, $00, $c0, $ff, $20, $cf
	db $00, $af, $00, $ff, $26, $f9, $12, $fd, $00, $df, $20, $ff, $65, $ff, $08, $de
	db $02, $f9, $04, $ff, $08, $be, $14, $7b, $00, $ff, $23, $db, $a2, $ff, $06, $ff
	db $00, $79, $00, $ff, $22, $7f, $20, $c7, $02, $7f, $00, $ff, $a9, $bf, $01, $af
	db $00, $de, $10, $be, $80, $ad, $00, $f9, $00, $cf, $50, $ff
	db $78, $bf, $28, $ff, $00, $bb, $00, $7f, $02, $a6, $40, $ff, $34, $ff, $00, $ff
	db $fb, $ff, $c0, $fe, $10, $ff, $00, $bf, $00, $fb, $80, $f7, $c0, $ff, $00, $ff
	db $a3, $7f, $88, $fd, $41, $fb, $01, $fe, $00, $eb, $9c, $bf, $00, $ff
	db $80, $ff, $20, $ff, $49, $bf, $45, $d5, $02, $ff, $01, $ef, $58, $df, $04, $7f
	db $50, $ef, $d8, $cb, $2b, $fc, $a0, $fd, $40, $db, $00, $9f, $41, $ff
	db $48, $fd, $b2, $fe, $02, $f6, $29, $ff
	db $94, $bb, $00, $ff, $49, $bf, $05, $e7, $dd, $cc, $00, $ff, $04, $f5, $00, $bf
	db $00, $ff, $20, $df, $05, $fb, $00, $fc, $00, $f7, $a0, $7c, $10, $df, $41, $fd
	db $00, $ef, $00, $37, $90, $ff, $22, $ff, $4e, $f7, $05, $bf, $12, $fd, $01, $f5
	db $08, $bf, $02, $cf, $24, $fd, $00, $ff, $01, $7d, $25, $fd, $00, $f6, $22, $ff
	db $41, $ae, $24, $bd, $01, $bf, $00, $f5, $00, $7f, $08, $fe

Func_1f_5600_JPProto:
	ld a, [wC5C8]
	and a, a
	jr z, .l560b_jpproto
	dec a
	ld [wC5C8], a
	ret
.l560b_jpproto:
	ld a, [wC5C0_JPProto]
	cp a, $01
	jp z, .l5693_jpproto
	and a, a
	ret z
	ld b, $90
	call Func_00_3655
	ld hl, wParticleRise
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, wC5FE
	ld a, [wCardGameWon]
	inc a
	ld [wCardGameWon], a
	add a, e
	jr nc, .l562e_jpproto
	inc d
.l562e_jpproto:
	ld e, a
	ld a, [de]
	cp a, $fe
	jr nz, .l563a_jpproto
	xor a, a
	ld [wC5C0_JPProto], a
	jr .l568f_jpproto
.l563a_jpproto:
	cp a, $ff
	jr nz, .l565c_jpproto
	ld a, l
	and a, $e0
	add a, $20
	and a, a
	jr nz, .l5647_jpproto
	inc h
.l5647_jpproto:
	ld l, a
	ld a, [wCardGameWon]
	and a, $e0
	add a, $20
	ld [wCardGameWon], a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	jr .l568f_jpproto
.l565c_jpproto:
	ld [hl+], a
	ld b, a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	ld a, b
	and a, $0f
	swap a
	ld l, a
	ld a, b
	and a, $f0
	swap a
	add a, $80
	ld h, a
	ld a, [wTextTileBase]
	ld c, a
	ld a, b
	sub a, c
	ld b, $00
	ld c, a
	push hl
	ld hl, wD200_JPProto
	ld d, $10
.l5683_jpproto:
	add hl, bc
	dec d
	jr nz, .l5683_jpproto
	ld b, h
	ld c, l
	pop hl
	ld d, $01
	call Func_00_3935
.l568f_jpproto:
	call Func_00_39d6
	ret
.l5693_jpproto:
	push bc
	push de
	push hl
	call Func_1f_5788_JPProto
	pop hl
	pop de
	pop bc
	push hl
	ld hl, wMapRowPointers
.l56a0_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l56b2_jpproto
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l56a0_jpproto
	inc h
	jr .l56a0_jpproto
.l56b2_jpproto:
	cp a, $fe
	jr z, .l56ba_jpproto
	add a, d
	ld [hl+], a
	jr .l56a0_jpproto
.l56ba_jpproto:
	ld [hl+], a
	xor a, a
	ld [wParticleType], a
	ld de, wD200_JPProto
.l56c2_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l56d7_jpproto
	call Func_1f_5706_JPProto
	call Func_1f_5719_JPProto
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l56c2_jpproto
.l56d7_jpproto:
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $02
	ld [wC5C0_JPProto], a
	ret

Func_1f_56e8_JPProto:
	ld a, [wC5C0_JPProto]
	cp a, $02
	jr z, .l56f4_jpproto
	and a, a
	ret z
	jp Jump_1f_5766_jpproto
.l56f4_jpproto:
	push hl
	call Func_1f_572d_JPProto
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	jp Jump_1f_57aa_jpproto

Func_1f_5706_JPProto:
	push bc
	ld c, a
	swap a
	and a, $0f
	ld b, a
	ld a, c
	swap a
	and a, $f0
	ld c, a
	ld hl, Data_1f_4be4
	add hl, bc
	pop bc
	ret

Func_1f_5719_JPProto:
	push bc
	ld b, $04
.l571c_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l571c_jpproto
	pop bc
	ret

Func_1f_572d_JPProto:
	ld hl, wMapRowPointers
.l5730_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l5741_jpproto
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l5730_jpproto
	inc h
	jr .l5730_jpproto
.l5741_jpproto:
	cp a, $fe
	jr z, .l5749_jpproto
	add a, d
	ld [hl+], a
	jr .l5730_jpproto
.l5749_jpproto:
	xor a, a
	ld [wParticleType], a
	ld de, wD200_JPProto
.l5750_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l5765_jpproto
	call Func_1f_5706_JPProto
	call Func_1f_5719_JPProto
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l5750_jpproto
.l5765_jpproto:
	ret

Jump_1f_5766_jpproto:
	push hl
	ld a, $02
	ld [wC5C0_JPProto], a
	ld hl, wMapRowPointers
	ld e, $08
	xor a, a
.l5772_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l5772_jpproto
	ld hl, wMapRowPointers
	ld d, $00
	pop bc
	ld e, $04
	jp Func_00_3423

Func_1f_5788_JPProto:
	push hl
	ld hl, wC660_JPProto
	ld e, $0c
	xor a, a
.l578f_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l578f_jpproto
	ld a, $02
	ld [wC5C0_JPProto], a
	ld hl, wC660_JPProto
	ld d, $00
	pop bc
	ld e, $09
	jp Func_00_3423

Jump_1f_57aa_jpproto:
	ld a, [wC5C0_JPProto]
	cp a, $02
	ret nz
	push bc
	ld hl, wD200_JPProto
	ld bc, $8df0
	ld d, $00
	ld a, [wParticleType]
	ld e, a
	call Func_00_3423
	pop bc
	push af
	ld hl, wMapRowPointers
	ld d, $00
	ld e, $04
	call Func_00_3423
	pop bc
	and a, a
	ret nz
	ld a, b
	and a, a
	ret nz
	ld [wC5C0_JPProto], a
	ret

Func_1f_57d6_JPProto:
	push bc
.l57d7_jpproto:
	ld a, [hl+]
	cp a, $ff
	jr z, .l57e6_jpproto
	push hl
	call Func_1f_5706_JPProto
	call Func_1f_5719_JPProto
	pop hl
	jr .l57d7_jpproto
.l57e6_jpproto:
	pop de
	ld a, [wTemp]
	ld b, a
.l57eb_jpproto:
	ld a, [hl+]
	cp a, $fe
	ret z
	cp a, $ff
	jr z, .l57f7_jpproto
	ld [de], a
	inc de
	jr .l57eb_jpproto
.l57f7_jpproto:
	ld a, e
	and a, $e0
	add a, $20
	jr nc, .l57ff_jpproto
	inc d
.l57ff_jpproto:
	add a, b
	ld e, a
	jr .l57eb_jpproto
	baserom $0d9c

Func_1f_659f_JPProto:
	ld hl, Data_1f_5514
	ld de, $8800
	ld bc, $00fe
.l65a8_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65a8_jpproto
	ld de, $9000
	ld b, $10
	xor a, a
.l65c9_jpproto:
	ld [de], a
	inc de
	dec b
	jr nz, .l65c9_jpproto
	ld hl, Data_1f_4be4
	ld b, $fe
.l65d3_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65d3_jpproto
	ret

Data_1f_4934:
	baserom $0011

Data_1f_4be4:
	baserom $07f0
ELIF _JP

Data_1f_488c_JPProto:
	db $00, $00, $00, $00, $00, $00, $6c, $00, $92, $6c, $28, $fe, $50, $fe, $40, $fe
	db $40, $fe, $82, $7c, $82, $7c, $44, $38, $44, $38, $28, $10, $10, $00, $00, $00

Data_1f_48ac_JPProto:
	db $10, $00, $10, $20, $20, $18, $38, $50, $58, $30, $70, $38, $58, $3c, $5c, $38
	db $2c, $5e, $36, $0c, $1a, $24, $04, $18, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $10, $20, $30, $40, $70, $20, $70, $a0, $f0, $60, $b0, $68, $b8, $70
	db $54, $b8, $2d, $5e, $1a, $25, $04, $0a, $00, $00, $00, $00, $00, $00, $00, $00
	db $30, $00, $30, $40, $50, $20, $30, $e0, $f0, $60, $e0, $70, $b0, $78, $78, $b0
	db $58, $34, $3c, $58, $1c, $28, $0c, $10, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $20, $10, $20, $18, $38, $70, $78, $30, $78, $30, $70, $38, $70, $3c
	db $5c, $38, $3c, $58, $28, $1c, $10, $2c, $0c, $10, $00, $00, $00, $00, $00, $00

CollectibleSpinFrames:
	db $78, $7a, $7c, $7e, $7f, $7d, $7b, $79

Data_1f_4934_JPProto:
	baserom $02b0

Data_1f_4be4_JPProto:
	db $00, $00, $1c, $00, $22, $08, $22, $04, $22, $00, $1c, $00, $00, $00, $00, $00

Data_1f_488c:
	baserom $02b0

Data_1f_48ac:
	baserom $0560

SpriteHitboxes:
	db $11, $10, $22, $80, $11, $00, $13, $20, $22, $80, $42, $32, $11, $51, $22, $70
	db $33, $60, $22, $00, $32, $11, $22, $60, $a7, $52, $11, $20, $22, $60, $22, $30
	db $11, $25, $00, $00, $11, $60, $00, $00, $22, $10, $00, $11, $22, $80, $62, $06
	db $22, $20, $10, $44, $22, $00, $22, $00, $00, $00, $44, $06, $21, $88, $00, $00
	db $11, $00, $22, $30, $22, $60, $22, $60, $22, $60, $22, $60, $22, $61, $22, $60
	db $20, $60, $20, $60, $23, $60, $22, $60, $22, $40, $22, $40, $00, $00, $00, $00
	db $22, $10, $11, $11, $33, $31, $22, $60, $00, $00, $11, $11, $22, $22, $22, $00
	db $22, $22, $22, $00, $11, $11, $11, $22, $00, $00, $22, $00, $14, $24, $22, $60
	db $21, $60, $22, $60, $22, $60, $22, $60, $22, $21, $22, $06, $22, $80, $22, $60
	db $22, $40, $20, $60, $20, $60, $23, $60, $55, $50, $22, $60, $22, $60, $22, $60
	db $11, $00, $22, $60, $22, $30, $34, $60, $34, $60, $45, $62, $22, $40, $22, $40
	db $22, $60, $22, $60, $22, $60, $22, $60, $22, $60, $22, $41, $22, $41, $22, $40
	db $22, $61, $22, $31, $22, $80, $22, $40, $11, $24, $08, $11, $ff, $00, $00, $00
	db $22, $a0, $23, $72, $11, $20, $44, $11, $33, $40, $11, $11, $11, $11, $00, $00
	db $22, $20, $11, $11, $00, $00, $00, $00, $22, $60, $00, $00, $22, $a0, $43, $80
	db $43, $80, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $20, $00, $00, $00, $00, $22, $ff, $22, $20, $22, $20, $24, $60

Data_1f_5514_JP:
	db $00, $00, $00, $00, $00, $00, $00, $01, $00, $02, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

Func_1f_5600_JPProto:
	ld a, [wC5C8]
	and a, a
	jr z, .l560b_jpproto
	dec a
	ld [wC5C8], a
	ret
.l560b_jpproto:
	ld a, [wC5C0_JP]
	cp a, $01
	jp z, .l5693_jpproto
	and a, a
	ret z
	ld b, $90
	call Func_00_3655
	ld hl, wParticleRise
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, wC5FE
	ld a, [wCardGameWon]
	inc a
	ld [wCardGameWon], a
	add a, e
	jr nc, .l562e_jpproto
	inc d
.l562e_jpproto:
	ld e, a
	ld a, [de]
	cp a, $fe
	jr nz, .l563a_jpproto
	xor a, a
	ld [wC5C0_JP], a
	jr .l568f_jpproto
.l563a_jpproto:
	cp a, $ff
	jr nz, .l565c_jpproto
	ld a, l
	and a, $e0
	add a, $20
	and a, a
	jr nz, .l5647_jpproto
	inc h
.l5647_jpproto:
	ld l, a
	ld a, [wCardGameWon]
	and a, $e0
	add a, $20
	ld [wCardGameWon], a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	jr .l568f_jpproto
.l565c_jpproto:
	ld [hl+], a
	ld b, a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	ld a, b
	and a, $0f
	swap a
	ld l, a
	ld a, b
	and a, $f0
	swap a
	add a, $80
	ld h, a
	ld a, [wTextTileBase]
	ld c, a
	ld a, b
	sub a, c
	ld b, $00
	ld c, a
	push hl
	ld hl, wD200_JP
	ld d, $10
.l5683_jpproto:
	add hl, bc
	dec d
	jr nz, .l5683_jpproto
	ld b, h
	ld c, l
	pop hl
	ld d, $01
	call Func_00_3935
.l568f_jpproto:
	call Func_00_39d6
	ret
.l5693_jpproto:
	push bc
	push de
	push hl
	call Func_1f_5788_JPProto
	pop hl
	pop de
	pop bc
	push hl
	ld hl, wMapRowPointers
.l56a0_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l56b2_jpproto
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l56a0_jpproto
	inc h
	jr .l56a0_jpproto
.l56b2_jpproto:
	cp a, $fe
	jr z, .l56ba_jpproto
	add a, d
	ld [hl+], a
	jr .l56a0_jpproto
.l56ba_jpproto:
	ld [hl+], a
	xor a, a
	ld [wParticleType], a
	ld de, wD200_JP
.l56c2_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l56d7_jpproto
	call Func_1f_5706_JPProto
	call Func_1f_5719_JPProto
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l56c2_jpproto
.l56d7_jpproto:
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $02
	ld [wC5C0_JP], a
	ret

Func_1f_56e8_JPProto:
	ld a, [wC5C0_JP]
	cp a, $02
	jr z, .l56f4_jpproto
	and a, a
	ret z
	jp Jump_1f_5766_jpproto
.l56f4_jpproto:
	push hl
	call Func_1f_572d_JPProto
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	jp Jump_1f_57aa_jpproto

Func_1f_5706_JPProto:
	push bc
	ld c, a
	swap a
	and a, $0f
	ld b, a
	ld a, c
	swap a
	and a, $f0
	ld c, a
	ld hl, Data_1f_4934
	add hl, bc
	pop bc
	ret

Func_1f_5719_JPProto:
	push bc
	ld b, $04
.l571c_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l571c_jpproto
	pop bc
	ret

Func_1f_572d_JPProto:
	ld hl, wMapRowPointers
.l5730_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l5741_jpproto
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l5730_jpproto
	inc h
	jr .l5730_jpproto
.l5741_jpproto:
	cp a, $fe
	jr z, .l5749_jpproto
	add a, d
	ld [hl+], a
	jr .l5730_jpproto
.l5749_jpproto:
	xor a, a
	ld [wParticleType], a
	ld de, wD200_JP
.l5750_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l5765_jpproto
	call Func_1f_5706_JPProto
	call Func_1f_5719_JPProto
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l5750_jpproto
.l5765_jpproto:
	ret

Jump_1f_5766_jpproto:
	push hl
	ld a, $02
	ld [wC5C0_JP], a
	ld hl, wMapRowPointers
	ld e, $08
	xor a, a
.l5772_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l5772_jpproto
	ld hl, wMapRowPointers
	ld d, $00
	pop bc
	ld e, $04
	jp Func_00_3423

Func_1f_5788_JPProto:
	push hl
	ld hl, wC660_JP
	ld e, $0c
	xor a, a
.l578f_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l578f_jpproto
	ld a, $02
	ld [wC5C0_JP], a
	ld hl, wC660_JP
	ld d, $00
	pop bc
	ld e, $09
	jp Func_00_3423

Jump_1f_57aa_jpproto:
	ld a, [wC5C0_JP]
	cp a, $02
	ret nz
	push bc
	ld hl, wD200_JP
	ld bc, $8df0
	ld d, $00
	ld a, [wParticleType]
	ld e, a
	call Func_00_3423
	pop bc
	push af
	ld hl, wMapRowPointers
	ld d, $00
	ld e, $04
	call Func_00_3423
	pop bc
	and a, a
	ret nz
	ld a, b
	and a, a
	ret nz
	ld [wC5C0_JP], a
	ret

Func_1f_57d6_JPProto:
	push bc
.l57d7_jpproto:
	ld a, [hl+]
	cp a, $ff
	jr z, .l57e6_jpproto
	push hl
	call Func_1f_5706_JPProto
	call Func_1f_5719_JPProto
	pop hl
	jr .l57d7_jpproto
.l57e6_jpproto:
	pop de
	ld a, [wTemp]
	ld b, a
.l57eb_jpproto:
	ld a, [hl+]
	cp a, $fe
	ret z
	cp a, $ff
	jr z, .l57f7_jpproto
	ld [de], a
	inc de
	jr .l57eb_jpproto
.l57f7_jpproto:
	ld a, e
	and a, $e0
	add a, $20
	jr nc, .l57ff_jpproto
	inc d
.l57ff_jpproto:
	add a, b
	ld e, a
	jr .l57eb_jpproto
	baserom $0db5

Func_1f_659f_JPProto:
	ld hl, Data_1f_5514
	ld de, $8800
	ld bc, $00fe
.l65a8_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65a8_jpproto
	ld de, $9000
	ld b, $10
	xor a, a
.l65c9_jpproto:
	ld [de], a
	inc de
	dec b
	jr nz, .l65c9_jpproto
	ld hl, Data_1f_4934
	ld b, $fe
.l65d3_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65d3_jpproto
	ret
	ds 248, $00

Data_1f_4934:
	baserom $07f0
ENDC

Data_1f_5514:
	baserom_rest
