SECTION "Bank 02", ROMX[$4000], BANK[$02]
	db BANK(@)

CharacterStateTables:
	dwbe KiddyStateHandlers
	dwbe KiddyStateAnims
	dwbe DixieStateHandlers
	dwbe DixieStateAnims
	dwbe EllieStateHandlers
	dwbe EllieStateAnims
	dwbe SquawksStateHandlers
	dwbe SquawksStateAnims
	dwbe EnguardeStateHandlers
	dwbe EnguardeStateAnims
	dwbe SquitterStateHandlers
	dwbe SquitterStateAnims
	dwbe 0
	dwbe 0
	dwbe TobogganStateHandlers
	dwbe TobogganStateAnims

Data_02_4021:
	db $00, $14, $00, $00, $03, $03, $03, $03, $00, $14, $01, $00, $03, $03, $08, $03
	db $00, $14, $02, $00, $13, $03, $35, $03, $00, $14, $03, $00, $13, $13, $13, $13
	db $00, $14, $04, $00, $15, $15, $15, $15, $00, $14, $05, $00, $03, $03, $33, $03
	db $00, $14, $06, $00, $03, $03, $33, $03, $00, $14, $07, $00, $35, $03, $35, $03

SquawksStateHandlers:
	dwbe Func_02_4111
	dwbe Func_02_41dd
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_54a5
	dwbe Func_02_54c5
	dwbe Func_02_589c
	dwbe Func_02_551d
	dwbe Func_02_4227
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_57cb
	dwbe Func_02_5893
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_589c

SquawksStateAnims:
	dwbe Anim_02_41da
	dwbe Anim_02_421d
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_4247
	dwbe Anim_02_423b
	dwbe Anim_02_424f
	dwbe Data_02_5523
	dwbe Anim_02_423b
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_5890
	dwbe Anim_02_5894
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_424f

Func_02_4111:
	ld hl, wDF09
	ld c, $00
	ld a, [wDEA4]
	bit 4, a
	jr z, .l4125
	ld c, $19
	bit 1, a
	jr z, .l4125
	ld c, $23
.l4125:
	ld a, c
	call Func_00_0bf9
	ld a, [wDEA4]
	bit 5, a
	jr z, .l413b
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l413b:
	ld a, [hFFA6]
	cp a, $23
	jr z, .l41b0
	ld a, [wDEA5]
	bit 1, a
	jp z, .l4155
	ld a, [wDF70]
	and a, a
	jr nz, .l4155
	ld l, $13
	ld a, $81
	ld [hl], a
.l4155:
	ld l, $25
	ld a, [wDEA5]
	bit 0, a
	jr z, .l4171
	ld a, [wDEA4]
	ld b, a
	ld a, $1e
	bit 7, b
	jr z, .l416a
	sub a, $0f
.l416a:
	bit 6, b
	jr z, .l4170
	add a, $0f
.l4170:
	ld [hl], a
.l4171:
	ld l, $15
	bit 0, [hl]
	jr z, .l4181
	ld l, $14
	bit 4, [hl]
	jr z, .l4181
	ld l, $25
	xor a, a
	ld [hl], a
.l4181:
	ld c, $ce
	ld a, [wDEA4]
	bit 7, a
	jr z, .l418c
	ld c, $d8
.l418c:
	ld b, $01
	ld l, $25
	ld a, [hl]
	and a, a
	jr z, .l419e
	ld b, $02
	dec a
	ld [hl], a
	ld c, $c4
	dec a
	cpl
	add a, c
	ld c, a
.l419e:
	ld l, $0f
	ld [hl], c
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	add a, b
	and a, $07
	ld [hl], a
	ret
.l41b0:
	ld a, [wDEA4]
	ld c, a
	ld a, $0d
	ld b, $01
	bit 7, c
	jr z, .l41be
	add a, $06
.l41be:
	bit 6, c
	jr z, .l41c6
	sub a, $06
	ld b, $02
.l41c6:
	add a, $ba
	ld l, $0f
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	add a, b
	and a, $07
	ld [hl], a
	ret

Anim_02_41da:
	panim_sprite $5f
	panim_end

Func_02_41dd:
	ld a, [wDF70]
	and a, a
	ret nz
	ld hl, wDF0A
	ld a, [hl]
	and a, $0f
	cp a, $0b
	ret nz
	ld a, $14
	ld [wDF70], a
	ld a, $07
	ld [wDF57], a
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, hFFF4
	add hl, de
	ld d, h
	ld e, l
IF _US || _REVA || _JPPROTO
	ld hl, hFFF5
	ld a, [wDF09]
	and a, a
	jr nz, .l4211
	ld hl, $000b
.l4211:
	push bc
	ld b, h
	ld c, l
	pop hl
	add hl, bc
	ld b, h
	ld c, l
ELIF _JP
	ld hl, hFFF6
	ld a, [wDF09]
	and a, a
	jr nz, .l4211
	ld hl, $000b
.l4211:
	push bc
	ld b, h
	ld c, l
	pop hl
	add hl, bc
	ld b, h
	ld c, l
ENDC
	ld a, $2a
IF !_PROTO
	jp Func_00_249f
ELIF _PROTO
	call Func_00_249f
	ret
ENDC

Anim_02_421d:
	panim_sprite $5f
	frame 7, 3
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 12, 3
	panim_state $80

Func_02_4227:
	call Func_02_552f
	ld hl, wDF25
	ld a, [hl]
	and a, a
	ret nz
	ld l, $26
	ld a, [hl]
	and a, a
	ret nz
	ld l, $13
	ld a, $80
	ld [hl], a
	ret

Anim_02_423b:
	panim_sprite $5f

Anim_02_423d:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_jump Anim_02_423d

Anim_02_4247:
	panim_sprite $5f
	panim_velocity $f3, $00
	frame 13, 6
	frame 13, 6
	panim_end

Anim_02_424f:
	panim_sprite $5f
	panim_velocity $ec, $00
	frame 13, 6
	frame 13, 6
	panim_state $80

EnguardeStateHandlers:
	dwbe Func_02_4315
	dwbe Func_02_43d0
	dwbe Func_02_43f3
	dwbe Func_02_4315
	dwbe Func_02_43f3
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_54a5
	dwbe Func_02_54c5
	dwbe Func_02_43d0
	dwbe Func_02_551d
	dwbe Func_02_4227
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_4315
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_43d0

EnguardeStateAnims:
	dwbe Anim_02_43cd
	dwbe Anim_02_43eb
	dwbe Anim_02_4405
	dwbe Anim_02_43cd
	dwbe Anim_02_4308
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_4422
	dwbe Anim_02_4415
	dwbe Anim_02_442a
	dwbe Data_02_5523
	dwbe Anim_02_4415
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_43cd
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_442a

Anim_02_4308:
	panim_xvel $3f
	frame 13, 3
	panim_setloop $06

Anim_02_430d:
	frame 0, 3
	frame 2, 3
	frame 4, 3
	panim_loop Anim_02_430d
	panim_state $80

Func_02_4315:
	ld hl, wDF09
	ld c, $00
	ld a, [wDEA4]
	bit 4, a
	jr z, .l4323
	ld c, $1e
.l4323:
	ld a, c
	call Func_00_0bf9
	call Func_02_435c
	ld a, [wDEA4]
	bit 5, a
	jr z, .l433a
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $13
	ld a, $81
	ld [hl], a
.l433a:
	ld a, [wDEA5]
	bit 0, a
	jr z, .l4346
	ld l, $13
	ld a, $82
	ld [hl], a
.l4346:
	ld b, $01
	ld l, $2b
	ld a, [hl]
	and a, b
	ret nz
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

Func_02_435c:
	ld l, $11
	ld d, $00
	ld e, $ba
	ld c, $ba
	ld a, [wDEA4]
	bit 6, a
	jr z, .l4377
	ld c, $9c
	bit 7, [hl]
	jr nz, .l4377
	ld [hl], d
	ld l, $0f
	ld [hl], e
	ld l, $11
.l4377:
	bit 7, a
	jr z, .l4385
	ld c, $d8
	bit 7, [hl]
	jr z, .l4385
	ld [hl], d
	ld l, $0f
	ld [hl], e
.l4385:
	ld l, $0f
	ld b, [hl]
	ld a, c
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l4393
	sub a, b
	jr .l43a6
.l4393:
	sub a, b
	bit 7, b
	jr nz, .l43a0
	bit 7, a
	jr nz, .l43a6
	ld a, $80
	jr .l43a6
.l43a0:
	bit 7, a
	jr z, .l43a6
	ld a, $7f
.l43a6:
	and a, a
	jr z, .l43b3
	bit 7, a
	jr nz, .l43b1
	ld a, $01
	jr .l43b3
.l43b1:
	ld a, $ff
.l43b3:
	add a, b
	ld l, $0f
	ld [hl], a
	ld l, $2a
	ld a, [hl]
	and a, a
	ret nz
	ld l, $0f
	ld a, [hl]
	add a, $46
	bit 7, a
	ret z
	ld a, $ba
	ld [hl], a
	ld l, $11
	ld a, $00
	ld [hl], a
	ret

Anim_02_43cd:
	panim_sprite $61
	panim_end

Func_02_43d0:
	ld hl, wDF10
	xor a, a
	ld [hl], a
	ld l, $2a
	ld a, [hl]
	and a, a
	ret nz
	ld l, $0f
	ld a, [hl]
	add a, $46
	bit 7, a
	ret z
	ld a, $ba
	ld [hl], a
	ld l, $11
	ld a, $00
	ld [hl], a
	ret

Anim_02_43eb:
	panim_sprite $61
	frame 8, 3
	frame 9, 3
	panim_flip
	frame 0, 3
	panim_state $80

Func_02_43f3:
	ld hl, wDF1A
	ld a, [hl]
	swap a
	and a, $0f
	jr z, .l4402
	ld a, $1a
	ld [wDF57], a
.l4402:
	jp Func_02_435c

Anim_02_4405:
	panim_sprite $61
	frame 10, 3
	frame 11, 3
	frame 12, 3
	frame 11, 3
	panim_xvel $23
	frame 13, 3
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 4
	frame 4, 5
	panim_state $80

Anim_02_4415:
	panim_sprite $61

Anim_02_4417:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_jump Anim_02_4417

Anim_02_4422:
	panim_sprite $61
	panim_velocity $f1, $fb
	frame 15, 6
	frame 15, 6
	panim_end

Anim_02_442a:
	panim_sprite $61
	panim_velocity $c9, $b5
	frame 15, 6
	frame 15, 6
	panim_yvel $00
	frame 15, 6
	panim_state $80

EllieStateHandlers:
	dwbe Func_02_44e6
	dwbe Func_02_4dde
	dwbe Func_02_4506
	dwbe Func_02_4506
	dwbe Func_02_45a7
	dwbe Func_02_503a
	dwbe Func_02_50b6
	dwbe Func_02_45fc
	dwbe Func_02_512e
	dwbe Func_02_45a7
	dwbe Func_02_45a3
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_54a5
	dwbe Func_02_54c5
	dwbe Func_02_550b
	dwbe Func_02_551d
	dwbe Func_02_4625
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_57cb
	dwbe Func_02_5893
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_589c

EllieStateAnims:
	dwbe Anim_02_4639
	dwbe Anim_02_4647
	dwbe Anim_02_4651
	dwbe Anim_02_4651
	dwbe Anim_02_4658
	dwbe Anim_02_466c
	dwbe Anim_02_467e
	dwbe Anim_02_4687
	dwbe Anim_02_4690
	dwbe Anim_02_4658
	dwbe Anim_02_4661
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_46b1
	dwbe Anim_02_4699
	dwbe Anim_02_4699
	dwbe Data_02_5523
	dwbe Anim_02_46a6
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_5890
	dwbe Anim_02_5894
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_46b9

Func_02_44e6:
	ld hl, wDF1A
	ld a, [hl]
	swap a
	and a, $0f
	jr z, .l44f5
	ld l, $13
	ld a, $84
	ret
.l44f5:
	ld b, $3f
	ld l, $1a
	bit 1, [hl]
	jr z, .l4503
	ld l, $29
	res 4, [hl]
	ld b, $0f
.l4503:
	jp Func_02_5ad7

Func_02_4506:
	ld hl, wDF1A
	ld a, [hl]
	swap a
	and a, $0f
	jr z, Jump_02_4516
	ld l, $13
	ld a, $84
	ld [hl], a
	ret

Jump_02_4516:
	ld hl, wDF1A
	bit 1, [hl]
	jr z, .l4523
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4523:
	ld b, $0f
	call Func_02_5ad7
	ld c, $00
	ld a, [wDEA4]
	and a, $12
	cp a, $10
	jr nz, .l4535
	ld c, $23
.l4535:
	cp a, $12
	jr nz, .l453b
	ld c, $23
.l453b:
	ld a, c
	call Func_00_0bf9
	and a, a
	jr nz, .l4557
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $07
	jr nz, .l4557
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l4557
	ld a, $80
	ld l, $13
	ld [hl], a
	ret
.l4557:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l4560
	dec a
	cpl
.l4560:
	ld b, $01
	ld c, $01
	cp a, $1e
	jr nc, .l456a
	ld c, $00
.l456a:
	cp a, $10
	jr nc, .l4570
	ld b, $02
.l4570:
	cp a, $08
	jr nc, .l4576
	ld b, $03
.l4576:
	ld l, $31
	ld a, [hl]
	cp a, b
	jr c, .l45a2
	xor a, a
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	jr nz, .l45a2
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	bit 1, c
	jr z, .l458f
	inc a
.l458f:
	bit 0, c
	jr z, .l459f
	cp a, $02
	jr nz, .l4599
	ld a, $03
.l4599:
	cp a, $05
	jr nz, .l459f
	ld a, $06
.l459f:
	and a, $07
	ld [hl], a
.l45a2:
	ret

Func_02_45a3:
	call Func_02_552f
	ret

Func_02_45a7:
	ld a, [wDF70]
	and a, a
	ret nz
	ld hl, wDF0A
	ld a, [hl]
	and a, $0f
	cp a, $09
	ret nz
	ld a, $14
	ld [wDF70], a
	ld a, $07
	ld [wDF57], a
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld h, b
	ld l, c
	ld bc, $001c
	ld a, [wDF09]
	and a, a
	jp z, .l45d8
IF !_JP
	ld bc, hFFE4
ELIF _JP
	ld bc, hFFE5
ENDC
.l45d8:
	add hl, bc
	ld b, h
	ld c, l
	ld h, d
	ld l, e
IF !_JP
	ld de, hFFF5
ELIF _JP
	ld de, hFFF6
ENDC
	add hl, de
	ld d, h
	ld e, l
	ld a, $44
	call Func_00_249f
	ld hl, wDF0A
	ld a, [hl]
	and a, $0f
	cp a, $09
	jr nz, .l45fb
	ld l, $15
	bit 0, [hl]
	ret z
	ld l, $0e
	xor a, a
	ld [hl], a
.l45fb:
	ret

Func_02_45fc:
	ld l, $10
	call Func_02_4610
	ld l, $0e
	call Func_02_4610
	ld l, $15
	bit 0, [hl]
	ret z
	ld b, $3e
	jp Func_02_5ad7

Func_02_4610:
	ld a, [hl]
	bit 7, a
	jr z, .l4617
	dec a
	cpl
.l4617:
	ld b, $23
	cp a, b
	jr c, .l461d
	ld a, b
.l461d:
	bit 7, [hl]
	jr z, .l4623
	dec a
	cpl
.l4623:
	ld [hl], a
	ret

Func_02_4625:
	call Func_02_552f
	ld a, [wDEA4]
	bit 1, a
	ret z
	ld l, $13
	ld a, $8a
	ld [hl], a
	ld l, $0a
	ld a, $89
	ld [hl], a
	ret

Anim_02_4639:
	panim_sprite $54
	panim_velocity $00, $00

Anim_02_463e:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	panim_jump Anim_02_463e

Anim_02_4647:
	panim_sprite $53
	panim_velocity $0d, $00
	frame 14, 3
	panim_flip
	frame 14, 3
	panim_state $80

Anim_02_4651:
	panim_velocity $19, $00
	panim_sprite $53
	frame 0, 3
	panim_end

Anim_02_4658:
	panim_sprite $53
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 12, 3
	panim_state $80

Anim_02_4661:
	panim_sprite $55
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	panim_sfx $0f, $87
	frame 12, 3
	panim_end

Anim_02_466c:
	panim_sprite $55
	panim_xspeed $00
	frame 0, 3
	panim_27 $07
	frame 1, 3
	frame 2, 3
	frame 2, 6
	panim_sfx $0f, $87
	frame 2, 6
	frame 2, 6
	frame 2, 6
	panim_state $86

Anim_02_467e:
	panim_sprite $55
	panim_xspeed $00
	panim_sfx $0f, $80
	frame 2, 3
	panim_end

Anim_02_4687:
	panim_sprite $55
	frame 2, 3
	frame 2, 3
	frame 2, 3
	panim_xtarget $00
	panim_state $80

Anim_02_4690:
	panim_sprite $55

Anim_02_4692:
	frame 2, 3
	panim_velocity $00, $00
	panim_jump Anim_02_4692

Anim_02_4699:
	panim_sprite $55
	frame 2, 3
	frame 2, 6
	panim_xspeed $00
	frame 2, 6
	frame 2, 3
	panim_sfx $0f, $87
	frame 2, 3
	panim_end

Anim_02_46a6:
	panim_sprite $55
	frame 2, 3
	frame 2, 6
	frame 2, 6
	frame 2, 3
	panim_sfx $0f, $87
	frame 2, 3
	panim_end

Anim_02_46b1:
	panim_sprite $54
	panim_velocity $f3, $00
	frame 4, 6
	frame 4, 6
	panim_end

Anim_02_46b9:
	panim_sprite $54
	frame 4, 6
	panim_yvel $00
	panim_velocity $05, $00
	frame 4, 6
	frame 4, 6
	panim_state $80

SquitterStateHandlers:
	dwbe Func_02_47ad
	dwbe Func_02_4dde
	dwbe Func_02_47a5
	dwbe Func_02_47a5
	dwbe Func_02_47da
	dwbe Func_02_4ac7
	dwbe Func_02_4b1f
	dwbe Func_02_4775
	dwbe Func_02_512e
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_54a5
	dwbe Func_02_54c5
	dwbe Func_02_550b
	dwbe Func_02_551d
	dwbe Func_02_552f
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_57cb
	dwbe Func_02_5893
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_589c

SquitterStateAnims:
	dwbe Anim_02_47bb
	dwbe Anim_02_47c9
	dwbe Anim_02_47d3
	dwbe Anim_02_47d3
	dwbe Anim_02_47db
	dwbe Anim_02_47dd
	dwbe Anim_02_47f1
	dwbe Anim_02_47fa
	dwbe Anim_02_4804
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_4825
	dwbe Anim_02_480d
	dwbe Anim_02_480d
	dwbe Data_02_5523
	dwbe Anim_02_481a
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_5890
	dwbe Anim_02_5894
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_482c

Func_02_4775:
	ld hl, wDF29
	bit 4, [hl]
	jr nz, .l4786
	ld l, $10
	call Func_02_4790
	ld l, $0e
	call Func_02_4790
.l4786:
	ld l, $15
	bit 0, [hl]
	ret z
	ld b, $3e
	jp Func_02_5ad7

Func_02_4790:
	ld a, [hl]
	bit 7, a
	jr z, .l4797
	dec a
	cpl
.l4797:
	ld b, $23
	cp a, b
	jr c, .l479d
	ld a, b
.l479d:
	bit 7, [hl]
	jr z, .l47a3
	dec a
	cpl
.l47a3:
	ld [hl], a
	ret

Func_02_47a5:
	ld hl, wDF1A
	res 0, [hl]
	jp Jump_02_4516

Func_02_47ad:
	ld hl, wDF1A
	ld b, $3f
	bit 1, [hl]
	jr z, .l47b8
	ld b, $0f
.l47b8:
	jp Func_02_5ad7

Anim_02_47bb:
	panim_sprite $5d
	panim_velocity $00, $00

Anim_02_47c0:
	frame 8, 6
	frame 9, 6
	frame 10, 6
	frame 11, 6
	frame 10, 6
	frame 9, 6
	panim_jump Anim_02_47c0

Anim_02_47c9:
	panim_sprite $5d
	panim_velocity $00, $00
	frame 8, 3
	panim_flip
	frame 8, 3
	panim_state $80

Anim_02_47d3:
	panim_velocity $19, $00
	panim_sprite $5d
	frame 0, 3
	panim_end

Func_02_47da:
	ret

Anim_02_47db:
	panim_state $80

Anim_02_47dd:
	panim_sprite $5e
	panim_xspeed $00
	frame 1, 3
	panim_27 $07
	frame 2, 3
	frame 3, 3
	frame 4, 6
	frame 4, 6
	panim_sfx $0f, $87
	frame 4, 6
	frame 4, 6
	frame 4, 6
	frame 4, 6
	panim_state $86

Anim_02_47f1:
	panim_sprite $5e
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 4, 3
	panim_end

Anim_02_47fa:
	panim_sprite $5e
	frame 3, 3
	frame 2, 3
	frame 1, 3
	frame 0, 3
	panim_xtarget $00
	panim_state $80

Anim_02_4804:
	panim_sprite $5e

Anim_02_4806:
	frame 4, 3
	panim_velocity $00, $00
	panim_jump Anim_02_4806

Anim_02_480d:
	panim_sprite $5e
	frame 3, 3
	frame 4, 6
	panim_xspeed $00
	frame 4, 6
	frame 4, 3
	panim_sfx $0f, $87
	frame 4, 3
	panim_end

Anim_02_481a:
	panim_sprite $5e
	frame 3, 3
	frame 4, 6
	frame 4, 6
	frame 4, 3
	panim_sfx $0f, $87
	frame 4, 3
	panim_end

Anim_02_4825:
	panim_sprite $5d
	panim_velocity $f3, $00
	frame 12, 6
	panim_end

Anim_02_482c:
	panim_sprite $5d
	frame 12, 6
	panim_yvel $00
	panim_velocity $fb, $00
	frame 12, 6
	frame 12, 6
	panim_state $80

TobogganStateHandlers:
	dwbe Func_02_48e8
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_498b
	dwbe Func_02_49a2
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_49f3
	dwbe Func_02_49a2
	dwbe Func_02_49a2
	dwbe Func_02_551d
	dwbe Func_02_552f
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_57cb
	dwbe Func_02_5893
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_49f3

TobogganStateAnims:
	dwbe Data_02_4989
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_498e
	dwbe Anim_02_49e4
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_49fc
	dwbe Anim_02_49e4
	dwbe Anim_02_49e4
	dwbe Data_02_5523
	dwbe Anim_02_49ee
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_5890
	dwbe Anim_02_5894
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_4a01

Func_02_48e8:
	call Func_02_497f
	ld hl, wDF09
	res 0, [hl]
	ld hl, wDF00
	ld b, $03
	call Func_02_5ad7
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $15
	bit 0, [hl]
	ret z
	ld l, $14
	ld a, [hl]
	and a, $0f
	bit 3, a
	jr z, .l490f
	and a, $07
	dec a
	cpl
.l490f:
	add a, $06
	bit 7, a
	jr z, .l4916
	xor a, a
.l4916:
	cp a, $0b
	jr c, .l491c
	ld a, $0a
.l491c:
	ld b, a
	ld l, $0a
	ld a, [hl]
	and a, $3f
	cp a, b
	ld a, b
	jr z, .l4927
	ld [hl], a
.l4927:
	dec a
	ld b, $00
	ld c, a
	ld d, $00
	ld hl, Data_02_4953
	ld e, $16
	bit 5, a
	jr z, .l4938
	ld e, $00
.l4938:
	add hl, de
	add hl, bc
	ld a, [hl]
	ld hl, wDF0E
	ld a, $32
	ld [hl], a
	ld l, $0f
	ld a, $28
	ld [hl], a
	ld a, [wC5F3]
	and a, a
	ret z
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $10
	ld [hl], a
	ret

Data_02_4953:
	db $1e, $1e, $1e, $1e, $1c, $1c, $16, $13, $10, $10, $10, $26, $26, $26, $26, $23
	db $23, $1c, $18, $15, $15, $15, $2f, $2f, $2f, $2f, $2b, $2b, $22, $1e, $1a, $1a
	db $1a, $37, $37, $37, $37, $32, $32, $28, $23, $1e, $1e, $1e

Func_02_497f:
	ld hl, wDF0B
	ld a, [hFFAC]
	add a, $77
	ld [hl], a
	ret

Data_02_4989:
	db $17, $95

Func_02_498b:
	jp Func_02_497f

Anim_02_498e:
	panim_yvel $bf
	panim_xspeed $28
	frame 8, 3
	panim_27 $07
	frame 8, 3
	frame 8, 3
	frame 8, 6
	frame 8, 6
	panim_sfx $0f, $80
	frame 8, 6
	frame 8, 6
	frame 8, 6
	frame 8, 6
	panim_state $80

Func_02_49a2:
	call Func_02_497f
	ld d, $00
	ld hl, Anim_02_49e0
	ld a, [hFFA6]
	cp a, $15
	jr z, .l49b4
	ld hl, Anim_02_49e1
.l49b4:
	ld e, $01
	ld a, [wDEA4]
	bit 4, a
	jr z, .l49bf
	ld e, $02
.l49bf:
	bit 5, a
	jr z, .l49c5
	ld e, $00
.l49c5:
	add hl, de
	ld a, [hl]
	ld hl, wDF0E
	ld [hl], a
	ld l, $0a
	ld a, [wDEB4]
	and a, a
	ret nz
	ld a, [hl]
	and a, $3f
	cp a, $08
	ret z
	jr nc, .l49dd
	inc a
	ld [hl], a
	ret
.l49dd:
	dec a
	ld [hl], a
	ret

Anim_02_49e0:
	frame 7, 3

Anim_02_49e1:
	frame 8, 6
	frame 10, 6
	frame 12, 5

Anim_02_49e4:
	panim_xspeed $00
	panim_sfx $0f, $80
	panim_end
	panim_sfx $0f, $80
	panim_end

Anim_02_49ee:
	panim_sfx $0f, $80
	frame 8, 6
	panim_end

Func_02_49f3:
	call Func_02_497f
	ld hl, wDF09
	res 0, [hl]
	ret

Anim_02_49fc:
	panim_velocity $f3, $00
	frame 8, 6
	panim_end

Anim_02_4a01:
	frame 8, 6
	panim_yvel $00
	panim_velocity $fb, $00
	frame 8, 6
	frame 8, 6
	panim_state $80

KiddyStateHandlers:
	dwbe Func_02_4da2
	dwbe Func_02_4dde
	dwbe Func_02_4e3e
	dwbe Func_02_4ec0
	dwbe Func_02_4f55
	dwbe Func_02_4ac7
	dwbe Func_02_4b1f
	dwbe Func_02_50f7
	dwbe Func_02_512e
	dwbe Func_02_5151
	dwbe Func_02_51bb
	dwbe Func_02_51ed
	dwbe Func_02_528f
	dwbe Func_02_532c
	dwbe Func_02_535e
	dwbe Func_02_5377
	dwbe Func_02_539f
	dwbe Func_02_536d
	dwbe Func_02_5456
	dwbe Func_02_5492
	dwbe Func_02_54a5
	dwbe Func_02_54c5
	dwbe Func_02_550b
	dwbe Func_02_551d
	dwbe Func_02_552f
	dwbe Func_02_55b7
	dwbe Func_02_55c6
	dwbe Func_02_5632
	dwbe Func_02_56f0
	dwbe Func_02_5740
	dwbe Func_02_574a
	dwbe Func_02_5761
	dwbe Func_02_57c0
	dwbe Func_02_57aa
	dwbe Func_02_5770
	dwbe Func_02_57cb
	dwbe Func_02_5893
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_589c
	dwbe Func_02_58c8
	dwbe Func_02_58ec
	dwbe Func_02_589c

KiddyStateAnims:
	dwbe Anim_02_4b56
	dwbe Anim_02_4b6a
	dwbe Anim_02_4b7b
	dwbe Anim_02_4b74
	dwbe Anim_02_4b96
	dwbe Anim_02_4c93
	dwbe Anim_02_4cab
	dwbe Anim_02_4cb4
	dwbe Anim_02_4cbd
	dwbe Anim_02_51b1
	dwbe Anim_02_4bad
	dwbe Anim_02_4bb6
	dwbe Anim_02_4bb6
	dwbe Anim_02_4bbd
	dwbe Anim_02_4cda
	dwbe Anim_02_4c8b
	dwbe Anim_02_4c8f
	dwbe Anim_02_4cd3
	dwbe Anim_02_4b82
	dwbe Anim_02_4b8d
	dwbe Anim_02_4bf5
	dwbe Anim_02_4bc9
	dwbe Anim_02_4cc6
	dwbe Data_02_5523
	dwbe Anim_02_4bd8
	dwbe Anim_02_4c1d
	dwbe Anim_02_4c29
	dwbe Anim_02_4c30
	dwbe Anim_02_4c37
	dwbe Anim_02_4c45
	dwbe Anim_02_4c4d
	dwbe Anim_02_4c62
	dwbe Anim_02_4beb
	dwbe Anim_02_4c77
	dwbe Anim_02_4c6e
	dwbe Anim_02_4c80
	dwbe Anim_02_4c83
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_589d
	dwbe Anim_02_58e1
	dwbe Jump_02_5964
	dwbe Anim_02_58ae

Func_02_4ac7:
	ld b, $86
	ld hl, wDF15
	bit 0, [hl]
	jr z, .l4add
	dec l
	bit 4, [hl]
	jr z, .l4add
	ld l, $13
	ld [hl], b
	xor a, a
	ld l, $11
	ld [hl], a
	ret
.l4add:
	ld l, $13
	ld a, [wDEA4]
	bit 5, a
	jr z, .l4afa
	call Func_02_5acb
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $29
	res 4, [hl]
	jr .l4b1a
.l4afa:
	ld a, [wDEA4]
	ld l, $14
	bit 2, [hl]
	ld l, $13
	jr nz, .l4b10
	and a, $12
	cp a, $12
	jr nz, .l4b10
	ld a, $28
	jp Func_00_0bf9
.l4b10:
	bit 4, a
	jr z, .l4b1a
	ld a, $23
	call Func_00_0bf9
	ret
.l4b1a:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

Func_02_4b1f:
	ld hl, wDF09
	ld a, [wDEA4]
	bit 5, a
	jr z, Jump_02_4b45
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $29
	res 4, [hl]
	ret

Unused_02_4b37:
	ld a, [wDEA4]
	and a, $12
	cp a, $12
	jr nz, Jump_02_4b45
	ld a, $2d
	jp Func_00_0bf9

Jump_02_4b45:
	ld a, [wDEA4]
	bit 4, a
	jr z, .l4b51
	ld a, $1e
	jp Func_00_0bf9
.l4b51:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

Anim_02_4b56:
	panim_velocity $00, $00
	panim_sprite $5b

Anim_02_4b5b:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 5, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	panim_jump Anim_02_4b5b

Anim_02_4b6a:
	panim_velocity $00, $00
	panim_sprite $58
	frame 0, 3
	panim_flip
	frame 0, 3
	panim_state $80

Anim_02_4b74:
	panim_velocity $23, $00
	panim_sprite $59
	frame 0, 3
	panim_end

Anim_02_4b7b:
	panim_velocity $19, $00
	panim_sprite $47
	frame 0, 3
	panim_end

Anim_02_4b82:
	panim_sprite $48
	panim_velocity $00, $00
	frame 0, 3
	frame 1, 3

Anim_02_4b89:
	frame 2, 3
	panim_jump Anim_02_4b89

Anim_02_4b8d:
	panim_sprite $48
	panim_velocity $00, $00
	frame 1, 3
	frame 0, 3
	panim_state $80

Anim_02_4b96:
	panim_sprite $4b
	frame 1, 3
	frame 2, 3

Anim_02_4b9a:
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	frame 9, 3
	frame 10, 3
	panim_jumpif $00, Anim_02_4b9a
	panim_velocity $00, $00
	frame 11, 3
	frame 12, 6
	panim_state $80

Anim_02_4bad:
	panim_sprite $49
	panim_velocity $00, $ba

Anim_02_4bb2:
	frame 0, 3
	panim_jump Anim_02_4bb2

Anim_02_4bb6:
	panim_sprite $49
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

Anim_02_4bbd:
	panim_velocity $00, $ba
	panim_sprite $4a
	frame 0, 3
	frame 2, 3
	panim_flip
	frame 2, 3
	frame 0, 3
	panim_state $8a

Anim_02_4bc9:
	panim_sprite $4b

Anim_02_4bcb:
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_xspeed $00
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	panim_jump Anim_02_4bcb

Anim_02_4bd8:
	panim_sprite $4b

Anim_02_4bda:
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_sfx $0f, $87
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_sfx $0f, $87
	frame 8, 3
	panim_jump Anim_02_4bda

Anim_02_4beb:
	panim_velocity $00, $ba
	panim_sprite $4c
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_end

Anim_02_4bf5:
	panim_sprite $51
	frame 0, 6
	panim_xspeed $00
	frame 1, 6
	frame 1, 6
	frame 1, 6
	frame 2, 3
	frame 3, 3

Anim_02_4bff:
	frame 4, 3
	panim_jumpif $00, Anim_02_4bff
	panim_xvel $00
	frame 5, 6
	frame 6, 6
	frame 7, 6
	frame 8, 6
	frame 9, 6
	frame 10, 6
	frame 11, 6
	frame 12, 6
	frame 13, 6
	frame 14, 6
	frame 14, 6

Anim_02_4c11:
	frame 15, 6
	frame 15, 6
	panim_setloop $0c

Anim_02_4c15:
	frame 16, 3
	frame 17, 3
	frame 18, 3
	frame 19, 3
	panim_loop Anim_02_4c15
	panim_stop

Anim_02_4c1d:
	panim_velocity $00, $00
	panim_sprite $4d
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_state $9a

Anim_02_4c29:
	panim_sprite $4e
	panim_velocity $00, $00
	frame 0, 6
	panim_end

Anim_02_4c30:
	panim_velocity $1e, $00
	panim_sprite $4e
	frame 0, 3
	panim_end

Anim_02_4c37:
	panim_sprite $4e
	panim_xspeed $00
	panim_wait $03
	panim_27 $07
	panim_wait $12
	panim_sfx $05, $9d
	panim_end

Anim_02_4c45:
	panim_sprite $4e
	panim_xspeed $00
	panim_sfx $0f, $9a
	panim_end

Anim_02_4c4d:
	panim_velocity $00, $ba
	panim_sprite $4f
	frame 0, 3
	frame 1, 3
	frame 2, 6
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_velocity $00, $00
	frame 8, 3
	frame 9, 3
	frame 10, 3
	panim_state $80

Anim_02_4c62:
	panim_velocity $00, $00
	panim_sprite $4d
	frame 4, 3
	frame 3, 3
	frame 2, 3
	frame 1, 3
	frame 0, 3
	panim_state $80

Anim_02_4c6e:
	panim_sprite $4e
	panim_xspeed $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	panim_state $9a

Anim_02_4c77:
	panim_sprite $4e

Anim_02_4c79:
	frame 5, 3
	panim_velocity $00, $00
	panim_jump Anim_02_4c79

Anim_02_4c80:
	panim_sprite $52
	panim_end

Anim_02_4c83:
	panim_sprite $57
	frame 0, 3
	frame 1, 3
	panim_flip
	frame 0, 3
	panim_state $a3

Anim_02_4c8b:
	panim_sprite $5c
	frame 7, 3
	panim_end

Anim_02_4c8f:
	panim_sprite $5c
	frame 0, 3
	panim_end

Anim_02_4c93:
	panim_sprite $60
	panim_xspeed $14
	frame 0, 3
	panim_27 $07
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 7, 6
	frame 7, 6
	frame 8, 6
	frame 8, 6
	panim_state $86

Anim_02_4cab:
	panim_sprite $60
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 9, 3
	panim_end

Anim_02_4cb4:
	panim_sprite $60
	frame 8, 3
	frame 9, 3
	frame 10, 3
	panim_xtarget $00
	panim_state $80

Anim_02_4cbd:
	panim_sprite $60

Anim_02_4cbf:
	frame 7, 3
	panim_velocity $00, $00
	panim_jump Anim_02_4cbf

Anim_02_4cc6:
	panim_sprite $60
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 6, 3
	frame 7, 6
	panim_velocity $00, $00
	panim_end

Anim_02_4cd3:
	panim_sprite $60
	panim_xspeed $00
	frame 6, 3
	frame 7, 3
	panim_end

Anim_02_4cda:
	panim_sprite $60
	panim_velocity $28, $ba
	frame 0, 3
	frame 2, 3
	frame 4, 3
	frame 6, 3
	frame 8, 3
	panim_state $86

DixieStateHandlers:
	dwbe Func_02_4da2
	dwbe Func_02_4dde
	dwbe Func_02_4e3e
	dwbe Func_02_4ec0
	dwbe Func_02_4f55
	dwbe Func_02_503a
	dwbe Func_02_50b6
	dwbe Func_02_50f7
	dwbe Func_02_512e
	dwbe Func_02_5151
	dwbe Func_02_51bb
	dwbe Func_02_51ed
	dwbe Func_02_528f
	dwbe Func_02_532c
	dwbe Func_02_535e
	dwbe Func_02_5377
	dwbe Func_02_539f
	dwbe Func_02_536d
	dwbe Func_02_5456
	dwbe Func_02_5492
	dwbe Func_02_54a5
	dwbe Func_02_54c5
	dwbe Func_02_550b
	dwbe Func_02_551d
	dwbe Func_02_552f
	dwbe Func_02_55b7
	dwbe Func_02_55c6
	dwbe Func_02_5632
	dwbe Func_02_56f0
	dwbe Func_02_5740
	dwbe Func_02_574a
	dwbe Func_02_5761
	dwbe Func_02_57c0
	dwbe Func_02_57aa
	dwbe Func_02_5770
	dwbe Func_02_57cb
	dwbe Func_02_5893
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Func_02_589c
	dwbe Func_02_58c8
	dwbe Func_02_58ec
	dwbe Func_02_589c

DixieStateAnims:
	dwbe Anim_02_4dc8
	dwbe Anim_02_4e37
	dwbe Anim_02_4eb9
	dwbe Anim_02_4f4e
	dwbe Anim_02_5009
	dwbe Anim_02_509d
	dwbe Anim_02_50e9
	dwbe Anim_02_5127
	dwbe Anim_02_5148
	dwbe Anim_02_51b1
	dwbe Anim_02_51e6
	dwbe Anim_02_5288
	dwbe Anim_02_5288
	dwbe Anim_02_5352
	dwbe Anim_02_535f
	dwbe Anim_02_5396
	dwbe Anim_02_544f
	dwbe Anim_02_536e
	dwbe Anim_02_5489
	dwbe Anim_02_549c
	dwbe Anim_02_54a6
	dwbe Anim_02_54fc
	dwbe Anim_02_550c
	dwbe Data_02_5523
	dwbe Anim_02_55a4
	dwbe Anim_02_55b8
	dwbe Anim_02_5622
	dwbe Anim_02_56e9
	dwbe Anim_02_5732
	dwbe Anim_02_5742
	dwbe Anim_02_574b
	dwbe Anim_02_5762
	dwbe Anim_02_57c1
	dwbe Anim_02_57b7
	dwbe Anim_02_57a1
	dwbe Anim_02_5890
	dwbe Anim_02_5894
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe Anim_02_589d
	dwbe Anim_02_58d6
	dwbe Unused_02_595a
	dwbe Anim_02_58ae

Func_02_4da2:
	call Func_02_59dd
	ld hl, wDF15
	bit 4, [hl]
	jr nz, .l4db8
	ld l, $1a
	ld b, $bf
	bit 1, [hl]
	jr z, .l4dba
	ld b, $8f
	jr .l4dba
.l4db8:
	ld b, $0a
.l4dba:
	call Func_02_5ad7
	ld l, $13
	ld a, [hl]
	cp a, $84
	ret nz
	ld a, $0f
	jp Func_00_0bf9

Anim_02_4dc8:
	panim_velocity $00, $00
	panim_sprite $24

Anim_02_4dcd:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	panim_setloop $0a

Anim_02_4dd7:
	frame 0, 6
	panim_loop Anim_02_4dd7
	panim_jump Anim_02_4dcd

Func_02_4dde:
	ld b, $07
	call Func_02_5ad7
	ld l, $29
	res 4, [hl]
	ld l, $15
	bit 4, [hl]
	jr z, .l4df4
	ld l, $10
	xor a, a
	ld [hl], a
	ld l, $0e
	ld [hl], a
.l4df4:
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $01
	jr z, .l4e0a
	ld l, $29
	bit 3, [hl]
	jr nz, .l4e0a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l4e0a:
	ld d, $19
	ld e, $23
	ld c, $00
	ld a, [wDEA1]
	bit 4, a
	jr z, .l4e1f
	ld c, d
	bit 1, a
	jr z, .l4e2e
	ld c, e
	jr .l4e2e
.l4e1f:
	bit 5, a
	jr z, .l4e2e
	ld c, d
	bit 1, a
	jr z, .l4e29
	ld c, e
.l4e29:
	ld a, c
	dec a
	cpl
	jr .l4e2f
.l4e2e:
	ld a, c
.l4e2f:
	ld l, $0e
	ld [hl], a
	ld l, $1a
	res 1, [hl]
	ret

Anim_02_4e37:
	panim_sprite $27
	frame 1, 3
	panim_flip
	frame 1, 3
	panim_state $80

Func_02_4e3e:
	call Func_02_59dd
	ld hl, wDF1A
	bit 1, [hl]
	jr z, .l4e4e
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4e4e:
	ld b, $8f
	call Func_02_5ad7
	ld c, $00
	ld a, [wDEA4]
	and a, $12
	cp a, $10
	jr nz, .l4e60
	ld c, $19
.l4e60:
	ld a, c
	call Func_00_0bf9
	and a, a
	jr nz, .l4e80
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $03
	jr z, .l4e74
	cp a, $07
	jr nz, .l4e80
.l4e74:
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l4e80
	ld a, $80
	ld l, $13
	ld [hl], a
	ret
.l4e80:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l4e89
	dec a
	cpl
.l4e89:
	ld b, $01
	cp a, $10
	jr nc, .l4e91
	ld b, $01
.l4e91:
	cp a, $08
	jr nc, .l4e97
	ld b, $02
.l4e97:
	ld l, $31
	ld a, [hl]
	cp a, b
	jr c, .l4eae
	xor a, a
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	jr nz, .l4eae
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
.l4eae:
	ld l, $13
	ld a, [hl]
	cp a, $84
	ret nz
	ld a, $23
	jp Func_00_0bf9

Anim_02_4eb9:
	panim_velocity $19, $00
	panim_sprite $22
	frame 0, 3
	panim_end

Func_02_4ec0:
	call Func_02_59dd
	ld hl, wDF1A
	bit 1, [hl]
	jr z, .l4ed0
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4ed0:
	ld b, $af
	call Func_02_5ad7
	ld c, $00
	ld a, [wDEA4]
	and a, $12
	cp a, $12
	jr nz, .l4ee2
	ld c, $23
.l4ee2:
	ld a, c
	call Func_00_0bf9
	and a, a
	jr nz, .l4f02
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $03
	jr z, .l4ef6
	cp a, $07
	jr nz, .l4f02
.l4ef6:
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l4f02
	ld a, $80
	ld l, $13
	ld [hl], a
	ret
.l4f02:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l4f0b
	dec a
	cpl
.l4f0b:
	ld b, $01
	cp a, $18
	jr nc, .l4f13
	ld b, $01
.l4f13:
	cp a, $0c
	jr nc, .l4f19
	ld b, $02
.l4f19:
	ld l, $31
	ld a, [hl]
	cp a, b
	jr c, .l4f30
	xor a, a
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	jr nz, .l4f30
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
.l4f30:
	ld l, $13
	ld a, [hl]
	cp a, $84
	jr nz, .l4f3c
	ld a, $23
	call Func_00_0bf9
.l4f3c:
	ld a, [hl]
	cp a, $80
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $3f
	cp a, $07
	ret z
	ld l, $13
	ld a, $03
	ld [hl], a
	ret

Anim_02_4f4e:
	panim_velocity $23, $00
	panim_sprite $23
	frame 0, 3
	panim_end

Func_02_4f55:
	ld hl, wDF00
	ld d, $14
	ld a, [hl]
	and a, a
	jr z, .l4f60
	ld d, $05
.l4f60:
	ld l, $15
	bit 0, [hl]
	jr z, .l4f75
	ld l, $2c
	xor a, a
	ld [hl], a
.l4f6a:
	ld l, $0f
	xor a, a
	ld [hl], a
	ld a, $46
	ld l, $11
	ld [hl], a
	jr .l4f96
.l4f75:
	bit 1, [hl]
	jr z, .l4f7f
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4f7f:
	ld l, $2c
	ld a, [hl]
	ld c, a
	cp a, d
	jr z, .l4f6a
	inc [hl]
	and a, a
	jr nz, .l4f8e
	ld l, $11
	xor a, a
	ld [hl], a
.l4f8e:
	ld l, $0f
	ld a, $ba
	sla c
	add a, c
	ld [hl], a
.l4f96:
	ld l, $29
	bit 1, [hl]
	jr z, .l4fd0
	res 1, [hl]
	ld l, $30
	ld a, [hl]
	and a, a
	jr nz, .l4fd0
	ld a, $1a
	ld [wDF57], a
	ld a, [wDEA4]
	bit 1, a
	jr z, .l4fd0
	ld l, $13
	ld a, $84
	ld [hl], a
	ld l, $0e
	ld a, [hl]
	bit 7, a
	jr nz, .l4fc6
	cp a, $32
	ret nc
	add a, $0a
	ld [hl], a
	ld l, $10
	ld [hl], a
	ret
.l4fc6:
	cp a, $ce
	ret c
	sub a, $0a
	ld [hl], a
	ld l, $10
	ld [hl], a
	ret
.l4fd0:
	ld l, $0a
	ld a, [hl]
	and a, $1f
	cp a, $01
	jr z, .l4fee
	ld a, [wDEA5]
	bit 0, a
	jr z, .l4fee
	ld l, $13
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l4fee:
	ld a, [wDEA4]
	bit 5, a
	ret z
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $0e
	ld a, [hl]
	dec a
	cpl
	ld [hl+], a
	inc l
	xor a, a
	ld [hl+], a
	ld l, $1a
	res 1, [hl]
	ret

Anim_02_5009:
	panim_sprite $2a
	frame 1, 3
	frame 2, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	frame 9, 3
	panim_jumpif $00, Anim_02_5022
	frame 10, 3
	frame 11, 3
	panim_velocity $00, $00
	frame 12, 3
	frame 13, 3
	frame 14, 3
	frame 15, 3
	panim_state $80

Anim_02_5022:
	panim_sprite $25
	frame 0, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	panim_jumpif $00, Anim_02_5022
	panim_sprite $2a
	frame 10, 3
	frame 11, 3
	panim_velocity $00, $00
	frame 12, 3
	frame 13, 3
	frame 14, 3
	frame 15, 3
	panim_state $80

Func_02_503a:
	ld hl, wDF15
	bit 0, [hl]
	jr z, .l5050
	dec l
	bit 4, [hl]
	jr z, .l5050
	ld l, $13
	ld a, $86
	ld [hl], a
	xor a, a
	ld l, $11
	ld [hl], a
	ret
.l5050:
	ld l, $13
	ld a, [wDEA5]
	bit 1, a
	jr z, .l5061
	ld a, $89
	ld [hl], a
	ld l, $11
	xor a, a
	ld [hl], a
	ret
.l5061:
	ld a, [wDEA4]
	bit 5, a
	jr z, .l5078
	call Func_02_5acb
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
	jr .l5098
.l5078:
	ld a, [wDEA4]
	ld l, $14
	bit 2, [hl]
	ld l, $13
	jr nz, .l508e
	and a, $12
	cp a, $12
	jr nz, .l508e
	ld a, $28
	jp Func_00_0bf9
.l508e:
	bit 4, a
	jr z, .l5098
	ld a, $23
	call Func_00_0bf9
	ret
.l5098:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

Anim_02_509d:
	panim_sprite $26
	panim_xspeed $14
	frame 2, 3
	panim_27 $07
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 8, 3
	frame 9, 3
	frame 10, 6
	frame 10, 6
	frame 10, 6
	panim_state $86

Func_02_50b6:
	ld hl, wDF09
	ld a, [wDEA4]
	bit 5, a
	jr z, Jump_02_50d8
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
	ret

Unused_02_50ca:
	ld a, [wDEA4]
	and a, $12
	cp a, $12
	jr nz, Jump_02_50d8
	ld a, $28
	jp Func_00_0bf9

Jump_02_50d8:
	ld a, [wDEA4]
	bit 4, a
	jr z, .l50e4
	ld a, $23
	jp Func_00_0bf9
.l50e4:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

Anim_02_50e9:
	panim_sprite $26
	panim_xspeed $00
	panim_sfx $0f, $87

Anim_02_50f0:
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 10, 3
	panim_jump Anim_02_50f0

Func_02_50f7:
	ld hl, wDF10
	call Func_02_5112
	ld l, $0e
	call Func_02_5112
	ld l, $15
	bit 0, [hl]
	jr z, .l510d
	ld b, $3e
	jp Func_02_5ad7
.l510d:
	ld b, $04
	jp Func_02_5ad7

Func_02_5112:
	ld a, [hl]
	bit 7, a
	jr z, .l5119
	dec a
	cpl
.l5119:
	ld b, $23
	cp a, b
	jr c, .l511f
	ld a, b
.l511f:
	bit 7, [hl]
	jr z, .l5125
	dec a
	cpl
.l5125:
	ld [hl], a
	ret

Anim_02_5127:
	frame 13, 3
	frame 14, 3
	frame 15, 3
	panim_xtarget $00
	panim_state $80

Func_02_512e:
	ld hl, wDF14
	ld a, [hl]
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, $87
	ld [hl], a
	ld b, $20
	ld l, $09
	bit 0, [hl]
	jr z, .l5144
	ld b, $e0
.l5144:
	ld l, $10
	ld [hl], b
	ret

Anim_02_5148:
	panim_sprite $26

Anim_02_514a:
	frame 10, 3
	panim_velocity $00, $00
	panim_jump Anim_02_514a

Func_02_5151:
	ld hl, wDF15
	bit 0, [hl]
	jr z, .l517c
	ld l, $14
	bit 4, [hl]
	jr nz, .l517c
	ld l, $10
	xor a, a
	ld [hl], a
	ld l, $0e
	ld [hl], a
	ld l, $1e
	ld [hl], a
	ld l, $15
	bit 1, [hl]
	jp nz, Jump_02_5ab9
	ld l, $14
	bit 2, [hl]
	jp nz, Jump_02_5ab9
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l517c:
	ld a, $c4
	ld l, $0f
	ld [hl], a
	ld a, [wDEA4]
	bit 5, a
	jr z, .l5196
	call Func_02_5acb
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
.l5196:
	ld c, $00
	ld a, [wDEA4]
	bit 4, a
	jr z, .l51a1
	ld c, $23
.l51a1:
	ld a, c
	call Func_00_0bf9
	ld a, [wDEA4]
	bit 1, a
	ld l, $13
	ret nz
	ld a, $80
	ld [hl], a
	ret

Anim_02_51b1:
	panim_sprite $25

Anim_02_51b3:
	frame 0, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	panim_jump Anim_02_51b3

Func_02_51bb:
	ld hl, wDF13
	ld a, [wDEA4]
	and a, $21
	cp a, $21
	jp z, Jump_02_5a7a
	ld a, [wDEA4]
	bit 4, a
	jr z, .l51d7
	ld a, $8d
	ld [hl], a
	ld l, $29
	res 3, [hl]
	ret
.l51d7:
	bit 7, a
	jr z, .l51df
	ld a, $8c
	ld [hl], a
	ret
.l51df:
	bit 6, a
	ret z
	ld a, $8b
	ld [hl], a
	ret

Anim_02_51e6:
	panim_sprite $28
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

Func_02_51ed:
	ld hl, wDF00
	ld a, [wDEA4]
	ld l, $13
	and a, $21
	cp a, $21
	jp z, Jump_02_5a7a
	ld a, [wDEA4]
	bit 4, a
	jr z, .l520b
	ld a, $8d
	ld [hl], a
	ld l, $29
	res 3, [hl]
	ret
.l520b:
	bit 7, a
	jr z, .l5213
	ld a, $8c
	ld [hl], a
	ret
.l5213:
	ld c, $ba
	ld a, [wDEA4]
	bit 6, a
	jr z, .l5224
	ld c, $ab
	bit 1, a
	jr z, .l5224
	ld c, $a1
.l5224:
	ld l, $0f
	ld [hl], c
	ld a, c
	add a, $46
	jr nz, .l523f
	ld l, $11
	ld a, [hl]
	and a, a
	jr nz, .l523f
	ld l, $0a
	ld a, [hl]
	and a, $07
	jr nz, .l523f
	ld l, $13
	ld a, $8a
	ld [hl], a
	ret
.l523f:
	ld l, $11
	ld a, [hl]
	bit 7, a
	jr z, .l5248
	dec a
	cpl
.l5248:
	ld c, $00
	ld b, $01
	push af
	ld a, [hFFAC]
	and a, a
	jp nz, .l5255
	inc b
.l5255:
	pop af
	cp a, $0f
	jr nc, .l525e
	ld b, $02
	ld c, $01
.l525e:
	cp a, $08
	jr nc, .l5264
	ld b, $03
.l5264:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	bit 0, c
	jr nz, .l5286
	cp a, $02
	jr nz, .l5281
	inc a
.l5281:
	cp a, $06
	jr nz, .l5286
	inc a
.l5286:
	ld [hl], a
	ret

Anim_02_5288:
	panim_sprite $28
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

Func_02_528f:
	ld hl, wDF00
	ld l, $13
	ld a, [wDEA4]
	and a, $21
	cp a, $21
	jp z, Jump_02_5a7a
	ld a, [wDEA4]
	bit 4, a
	jr z, .l52ad
	ld a, $8d
	ld [hl], a
	ld l, $29
	res 3, [hl]
	ret
.l52ad:
	bit 6, a
	jr z, .l52b5
	ld a, $8b
	ld [hl], a
	ret
.l52b5:
	ld c, $ba
	ld a, [wDEA4]
	bit 7, a
	jr z, .l52c6
	ld c, $c9
	bit 1, a
	jr z, .l52c6
	ld c, $d3
.l52c6:
	ld l, $0f
	ld [hl], c
	ld a, c
	add a, $46
	jr nz, .l52e3
	ld l, $11
	ld a, [hl]
	and a, a
	jr nz, .l52e3
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $01
	jr nz, .l52e3
	ld l, $13
	ld a, $8a
	ld [hl], a
	ret
.l52e3:
	ld l, $11
	ld a, [hl]
	bit 7, a
	jr z, .l52ec
	dec a
	cpl
.l52ec:
	ld c, $00
	ld b, $01
	push af
	ld a, [hFFAC]
	and a, a
	jp nz, .l52f9
	inc b
.l52f9:
	pop af
	cp a, $0f
	jr nc, .l5302
	ld b, $02
	ld c, $01
.l5302:
	cp a, $08
	jr nc, .l5308
	ld b, $03
.l5308:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	dec a
	and a, $07
	bit 0, c
	jr nz, .l532a
	cp a, $02
	jr nz, .l5325
	dec a
.l5325:
	cp a, $06
	jr nz, .l532a
	dec a
.l532a:
	ld [hl], a
	ret

Func_02_532c:
	ld hl, wDF00
	ld a, [wDEA4]
	bit 0, a
	ret z
	ld l, $29
	bit 3, [hl]
	jr nz, .l5343
	bit 5, a
	ret z
	ld l, $13
	jp Jump_02_5a7a
.l5343:
	bit 4, a
	ret z
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $13
	jp Jump_02_5a7a

Anim_02_5352:
	panim_velocity $00, $ba
	panim_sprite $29
	frame 0, 3
	frame 2, 3
	panim_flip
	frame 2, 3
	frame 0, 3
	panim_state $8a

Func_02_535e:
	ret

Anim_02_535f:
	panim_sprite $26
	panim_velocity $28, $ba
	frame 4, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	panim_state $86

Func_02_536d:
	ret

Anim_02_536e:
	panim_sprite $26
	panim_xspeed $00
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 10, 3
	panim_end

Func_02_5377:
	ld hl, wDF13
	ld a, [wDEA4]
	and a, $81
	cp a, $81
	jp z, Jump_02_5a5a
	ld a, [wDEA5]
	bit 0, a
	jp nz, Jump_02_5a66
	ld a, [wDEA4]
	and a, $30
	ret z
	ld a, $90
	ld [hl], a
	ret

Anim_02_5396:
	panim_sprite $2b
	panim_velocity $00, $ba

Anim_02_539b:
	frame 0, 3
	panim_jump Anim_02_539b

Func_02_539f:
	ld hl, wDF00
	ld a, [hl]
	ld [wDEAB], a
	ld hl, wDF13
	ld a, [wDEA4]
	and a, $81
	cp a, $81
	jp z, Jump_02_5a5a
	ld a, [wDEA5]
	bit 0, a
	jp nz, Jump_02_5a66
	ld a, [wDEA4]
	bit 5, a
	jr z, .l53c9
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l53c9:
	ld c, $00
	ld a, [wDEA4]
	and a, $12
	cp a, $10
	jr nz, .l53d6
	ld c, $0f
.l53d6:
	cp a, $12
	jr nz, .l53dc
	ld c, $1e
.l53dc:
	ld a, c
	call Func_00_0bf9
	and a, a
	jr nz, .l53f8
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $07
	jr nz, .l53f8
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l53f8
	ld a, $8f
	ld l, $13
	ld [hl], a
	ret
.l53f8:
	ld a, [wDEAB]
	bit 0, a
	jp z, .l541e
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l5409
	dec a
	cpl
.l5409:
	ld b, $01
	ld c, $01
	cp a, $11
	jr nc, .l5415
	ld b, $02
	ld c, $00
.l5415:
	cp a, $08
	jr nc, .l541b
	ld b, $03
.l541b:
	jp .l5439
.l541e:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l5427
	dec a
	cpl
.l5427:
	ld b, $02
	ld c, $01
	cp a, $11
	jr nc, .l5433
	ld b, $03
	ld c, $00
.l5433:
	cp a, $08
	jr nc, .l5439
	ld b, $04
.l5439:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

Anim_02_544f:
	panim_sprite $2b
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

Func_02_5456:
	ld hl, wDF00
	ld b, $07
	call Func_02_5ad7
	call Func_02_5475
	ld l, $0a
	ld a, [hl]
	and a, $1f
	cp a, $02
	ret nz
	ld a, [wDEA4]
	bit 7, a
	ret nz
	ld l, $13
	ld a, $93
	ld [hl], a
	ret

Func_02_5475:
	ld l, $13
	ld a, [hl]
	cp a, $84
	ret nz
	ld c, $00
	ld a, [wDEA1]
	and a, $30
	jr z, .l5486
	ld c, $14
.l5486:
	jp Func_00_0bf9

Anim_02_5489:
	panim_sprite $2c
	panim_velocity $00, $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	panim_end

Func_02_5492:
	ld hl, wDF00
	ld b, $07
	call Func_02_5ad7
	jr Func_02_5475

Anim_02_549c:
	panim_sprite $2c
	panim_velocity $00, $00
	frame 1, 3
	frame 0, 3
	panim_state $80

Func_02_54a5:
	ret

Anim_02_54a6:
	panim_sprite $33
	frame 0, 6
	panim_xspeed $00
	frame 1, 6
	frame 1, 6
	frame 1, 6
	frame 2, 3
	frame 3, 3

Anim_02_54b0:
	frame 4, 3
	panim_jumpif $00, Anim_02_54b0
	panim_xvel $00
	frame 5, 4
	frame 6, 4
	frame 7, 4
	frame 8, 4
	frame 9, 4
	panim_setloop $0a

Anim_02_54be:
	frame 10, 6
	frame 11, 6
	frame 12, 6
	panim_loop Anim_02_54be
	panim_stop

Func_02_54c5:
	ld hl, wDF11
	bit 7, [hl]
	jr nz, .l54d8
	ld l, $15
	bit 0, [hl]
	jr z, .l54d8
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l54d8:
	ld a, [wDEA4]
	bit 5, a
	jr z, .l54ed
	call Func_02_5acb
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
.l54ed:
	ld c, $00
	ld a, [wDEA4]
	bit 4, a
	jr z, .l54f8
	ld c, $1e
.l54f8:
	ld a, c
	jp Func_00_0bf9

Anim_02_54fc:
	panim_sprite $32

Anim_02_54fe:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	panim_xspeed $00
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_jump Anim_02_54fe

Func_02_550b:
	ret

Anim_02_550c:
	panim_sprite $26
	panim_xspeed $00
	panim_sfx $0f, $87

Anim_02_5513:
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 10, 3
	panim_velocity $00, $00
	panim_jump Anim_02_5513

Func_02_551d:
	ld hl, wDF29
	res 4, [hl]
	ret

Data_02_5523:
	db $81, $3c, $00, $04, $08, $0c, $10, $14, $18, $1c, $9b, $00

Func_02_552f:
	ld hl, wDF25
	ld a, [hl]
	and a, a
	jr z, .l5539
	dec [hl]
	jr .l5548
.l5539:
	ld l, $0f
	res 0, [hl]
	ld a, [hl]
	and a, a
	jr z, .l5548
	cp a, $44
	jr c, .l5548
	add a, $02
	ld [hl], a
.l5548:
	ld hl, wDF26
	ld a, [hl]
	and a, a
	jr z, .l5551
	dec [hl]
	ret
.l5551:
	ld l, $29
	bit 0, [hl]
	jr z, .l557c
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr nz, .l556d
	cp a, $1e
	jr c, .l557c
	ld a, [wDEA1]
	bit 5, a
	ret z
	ld l, $0e
	dec [hl]
	dec [hl]
	ret
.l556d:
	cp a, $e2
	jr nc, .l557c
	ld a, [wDEA1]
	bit 4, a
	ret z
	ld l, $0e
	inc [hl]
	inc [hl]
	ret
.l557c:
	ld l, $29
	res 0, [hl]
	ld a, [wDEA4]
	bit 5, a
	jr z, .l5595
	call Func_02_5acb
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
.l5595:
	ld c, $00
	ld a, [wDEA4]
	bit 4, a
	jr z, .l55a0
	ld c, $1e
.l55a0:
	ld a, c
	jp Func_00_0bf9

Anim_02_55a4:
	panim_sprite $32

Anim_02_55a6:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	panim_sfx $0f, $87
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_sfx $0f, $87
	frame 7, 3
	panim_jump Anim_02_55a6

Func_02_55b7:
	ret

Anim_02_55b8:
	panim_velocity $00, $00
	panim_sprite $3f
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_state $9a

Func_02_55c6:
	ld hl, wDF15
	ld a, [hl]
	bit 0, a
	jr nz, .l55d4
	ld l, $13
	ld a, $9d
	ld [hl], a
	ret
.l55d4:
	ld l, $13
	ld a, [wDEA4]
	bit 1, a
	jr nz, .l55e9
	bit 7, a
	jr nz, .l55e5
	ld a, $9e
	ld [hl], a
	ret
.l55e5:
	ld a, $9f
	ld [hl], a
	ret
.l55e9:
	ld a, [wDEA5]
	bit 0, a
	jr z, .l55fc
	ld a, $9c
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l55fc:
	ld a, [wDEA4]
	bit 5, a
	jr z, .l560f
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $1a
	res 1, [hl]
	ret
.l560f:
	ld l, $15
	bit 4, [hl]
	ret nz
	bit 4, a
	ret z
	ld l, $1a
	bit 1, [hl]
	ret nz
	ld l, $13
	ld a, $9b
	ld [hl], a
	ret

Anim_02_5622:
	panim_sprite $42
	panim_velocity $00, $00

Anim_02_5627:
	frame 0, 6
	frame 0, 6
	frame 1, 6
	frame 1, 6
	frame 2, 6
	frame 2, 6
	frame 1, 6
	frame 1, 6
	panim_jump Anim_02_5627

Func_02_5632:
	ld hl, wDF15
	ld a, [hl]
	bit 0, a
	jr nz, .l5640
	ld l, $13
	ld a, $9d
	ld [hl], a
	ret
.l5640:
	ld l, $13
	ld a, [wDEA4]
	bit 1, a
	jr nz, .l5655
	bit 7, a
	jr nz, .l5651
	ld a, $9e
	ld [hl], a
	ret
.l5651:
	ld a, $9f
	ld [hl], a
	ret
.l5655:
	ld a, [wDEA5]
	bit 0, a
	jr z, .l5668
	ld a, $9c
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l5668:
	ld a, [wDEA4]
	bit 5, a
	jr z, .l567e
	ld a, $9a
	ld [hl], a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $1a
	res 1, [hl]
	ret
.l567e:
	ld l, $1a
	bit 1, [hl]
	jr z, .l5691
	ld l, $13
	ld a, $9a
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
	ld l, $0e
	ld [hl], a
	ret
.l5691:
	ld c, $00
	ld a, [wDEA4]
	and a, $30
	jr z, .l569c
	ld c, $1e
.l569c:
	ld a, c
	call Func_00_0bf9
	and a, a
	jr nz, .l56bc
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $03
	jr z, .l56b0
	cp a, $07
	jr nz, .l56bc
.l56b0:
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l56bc
	ld a, $9a
	ld l, $13
	ld [hl], a
	ret
.l56bc:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l56c5
	dec a
	cpl
.l56c5:
	ld b, $00
	cp a, $10
	jr nc, .l56cd
	ld b, $01
.l56cd:
	cp a, $08
	jr nc, .l56d3
	ld b, $02
.l56d3:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

Anim_02_56e9:
	panim_velocity $1e, $00
	panim_sprite $40
	frame 0, 3
	panim_end

Func_02_56f0:
	ld hl, wDF11
	ld a, [hl]
	cp a, $0a
	jr nc, Jump_02_56fe
	ld a, $9d
	ld hl, wDF13
	ld [hl], a

Jump_02_56fe:
	ld hl, wDF13
	ld a, [wDEA4]
	bit 1, a
	jr nz, .l570c
	ld a, $9e
	ld [hl], a
	ret
.l570c:
	bit 5, a
	jr z, .l5718
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ret
.l5718:
	bit 4, a
	ld a, $00
	jr z, .l5720
	ld a, $1e
.l5720:
	call Func_00_0bf9
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $3f
	inc a
	and a, $07
	ld [hl], a
	ret

Anim_02_5732:
	panim_sprite $40
	panim_xspeed $00
	panim_wait $03
	panim_27 $07
	panim_wait $12
	panim_sfx $05, $9d
	panim_end

Func_02_5740:
	jr Jump_02_56fe

Anim_02_5742:
	panim_sprite $40
	panim_xspeed $00
	panim_sfx $0f, $9a
	panim_end

Func_02_574a:
	ret

Anim_02_574b:
	panim_velocity $00, $ba
	panim_sprite $41
	frame 0, 3
	frame 1, 3
	frame 2, 6
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	panim_velocity $00, $00
	frame 9, 3
	frame 10, 3
	frame 11, 3
	panim_state $80

Func_02_5761:
	ret

Anim_02_5762:
	panim_velocity $00, $00
	panim_sprite $3f
	frame 6, 3
	frame 5, 3
	frame 4, 3
	frame 3, 3
	frame 2, 3
	frame 1, 3
	frame 0, 3
	panim_state $80

Func_02_5770:
	ld hl, wDF15
	bit 0, [hl]
	ret z
	ld l, $13
	ld a, [wDEA5]
	bit 0, a
	jr z, .l578b
	ld a, $9c
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l578b:
	ld a, [wDEA4]
	bit 5, a
	jr z, .l579a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ret
.l579a:
	bit 4, a
	ret z
	ld a, $9b
	ld [hl], a
	ret

Anim_02_57a1:
	panim_sprite $40
	panim_xtarget $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	panim_state $9a

Func_02_57aa:
	ld hl, wDF14
	ld a, [hl]
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, $9a
	ld [hl], a
	ret

Anim_02_57b7:
	panim_sprite $40

Anim_02_57b9:
	frame 5, 3
	panim_velocity $00, $00
	panim_jump Anim_02_57b9

Func_02_57c0:
	ret

Anim_02_57c1:
	panim_velocity $00, $ba
	panim_sprite $45
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_end

Func_02_57cb:
	ld hl, wDF09
	ld c, $00
	ld a, [wDEA4]
	bit 4, a
	jr z, .l57df
	ld c, $0f
	bit 1, a
	jr z, .l57df
	ld c, $14
.l57df:
	ld l, $25
	ld a, [hl]
	cp a, $2d
	jr c, .l57ed
	ld a, c
	and a, a
	jr z, .l57ed
	add a, $06
	ld c, a
.l57ed:
	ld a, c
	call Func_00_0bf9
	ld a, [wDEA4]
	bit 5, a
	jr z, .l5801
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $13
	ld a, $a4
	ld [hl], a
.l5801:
	ld l, $25
	ld a, [wDEA5]
	bit 0, a
	jr z, .l581d
	ld a, [wDEA4]
	ld b, a
	ld a, $3c
	bit 7, b
	jr z, .l5816
	sub a, $14
.l5816:
	bit 6, b
	jr z, .l581c
	add a, $14
.l581c:
	ld [hl], a
.l581d:
	ld l, $15
	bit 0, [hl]
	jr z, .l582d
	ld l, $14
	bit 4, [hl]
	jr z, .l582d
	ld l, $25
	xor a, a
	ld [hl], a
.l582d:
	ld c, $c4
	ld a, [wDEA4]
	bit 7, a
	jr z, .l5838
	ld c, $ce
.l5838:
	ld b, $01
	ld l, $25
	ld a, [hl]
	and a, a
	jr z, .l584a
	dec a
	ld [hl], a
	ld c, $c4
	sra a
	dec a
	cpl
	add a, c
	ld c, a
.l584a:
	ld l, $2a
	ld a, [hl]
	and a, a
	jr nz, .l5879
	bit 7, c
	jr z, .l5879
	ld a, [wDEA4]
	bit 0, a
	jr z, .l5877
	ld l, $13
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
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
	ret
.l5877:
	ld c, $00
.l5879:
	ld l, $0f
	ld [hl], c
	ld l, $31
	ld a, [hl]
	and a, b
	ret nz
	ld a, [wDEB4]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

Anim_02_5890:
	panim_sprite $2d
	panim_end

Func_02_5893:
	ret

Anim_02_5894:
	panim_sprite $56
	frame 0, 3
	frame 1, 3
	panim_flip
	frame 0, 3
	panim_state $a3

Func_02_589c:
	ret

Anim_02_589d:
	panim_velocity $00, $ba
	panim_yvel $00
	panim_sprite $3c
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_state $80

Anim_02_58ae:
	panim_velocity $00, $ba
	panim_xvel $00
	panim_yvel $00
	panim_sprite $3c
	panim_setloop $02

Anim_02_58b9:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_loop Anim_02_58b9
	panim_yvel $af
	panim_state $85

Func_02_58c8:
	ld hl, wDF13
	ld a, [wDEA4]
	bit 5, a
	ret z
	ld b, $02
	jp Func_02_5ad7

Anim_02_58d6:
	panim_velocity $00, $ba
	panim_xvel $00
	panim_yvel $00
	panim_sprite $74
	frame 0, 3
	panim_end

Anim_02_58e1:
	panim_velocity $00, $ba
	panim_xvel $00
	panim_yvel $00
	panim_sprite $74
	frame 1, 3
	panim_end

Func_02_58ec:
	ld hl, wDF09
	ld c, $00
	ld a, [wDEA4]
	bit 4, a
	jr z, .l5900
	ld c, $0f
	bit 1, a
	jr z, .l5900
	ld c, $14
.l5900:
	ld a, c
	call Func_00_0bf9
	ld a, [wDEA4]
	bit 5, a
	jr z, .l5912
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l5912:
	ld a, [wC5C1]
	and a, a
	jr z, .l5945
	ld l, $11
	bit 7, [hl]
	ld l, $0f
	jr z, .l5933
	ld b, $b2
	ld a, [wDEA4]
	bit 7, a
	jr z, .l592b
	ld b, $b6
.l592b:
	bit 6, a
	jr z, .l5931
	ld b, $ae
.l5931:
	ld [hl], b
	ret
.l5933:
	ld l, $11
	ld a, [hl]
	cp a, $1e
	jr c, .l593d
	ld a, $1e
	ld [hl], a
.l593d:
	dec a
	ld [hl], a
	add a, $ba
	ld l, $0f
	ld [hl], a
	ret
.l5945:
	ld l, $27
	ld a, [hl]
	and a, a
	jr nz, .l594f
	ld a, $0f
	ld [hl], a
	ret
.l594f:
	cp a, $01
	ret nz
	xor a, a
	ld [hl], a
	ld l, $13
	ld a, $86
	ld [hl], a
	ret

Unused_02_595a:
	add a, c
	inc d
	inc bc
	rlca
	dec bc
	rrca
	inc de
	add a, b
	ld e, c
IF !_PROTO
	ld e, l
ELIF _PROTO
	ld c, e
ENDC

Jump_02_5964:
	add a, c
	inc d
	rla
	dec de
	rra
	inc hl
	daa
	add a, b
	ld e, c
IF !_PROTO
	ld h, a
ELIF _PROTO
	ld d, l
ENDC
	ld c, a
	ld a, d
	ld [wDEAB], a
	push hl
	ld hl, hFFB7
	ld de, wC100
.l597a:
	ld a, [de]
	inc a
	jr z, .l59d2
	push de
	ld a, e
	add a, $16
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	pop de
	cp a, $0c
	jr nz, .l599a
	push de
	ld a, e
	add a, $1f
	ld e, a
	ld a, [de]
	pop de
	bit 1, a
	jr z, .l59d2
	jr .l59a6
.l599a:
	cp a, $02
	jr c, .l59d2
	cp a, $0e
	jr nc, .l59a6
	cp a, $08
	jr nc, .l59d2
.l59a6:
	ld a, [wDF09]
	bit 0, a
	ld a, [hl]
	jr z, .l59b0
	dec a
	cpl
.l59b0:
	bit 7, a
	jr nz, .l59d2
	cp a, b
	jr nc, .l59d2
	push de
	ld a, [wDEAB]
	ld d, a
	inc l
	ld a, [hl-]
	bit 7, a
	jr z, .l59c4
	dec a
	cpl
.l59c4:
	cp a, d
	pop de
	jr nc, .l59d2
	ld a, c
	or a, $80
	ld [wDF13], a
	pop hl
	ccf
	scf
	ret
.l59d2:
	inc l
	inc l
	ld a, e
	add a, $20
	ld e, a
	jr nc, .l597a
	pop hl
	ccf
	ret

Func_02_59dd:
	ld a, [wDEA4]
	bit 1, a
	ret z
	push hl
	ld hl, hFFB7
	ld de, wC100
.l59ea:
	ld a, [de]
	inc a
	jr z, .l5a50
	push de
	ld a, e
	add a, $1e
	ld e, a
	ld a, [de]
	cp a, $1b
	jp nz, .l5a08
	ld a, e
	add a, $01
	ld e, a
	ld a, [de]
	and a, a
	jr z, .l5a13
	cp a, $03
	jr z, .l5a13
	pop de
	jr .l5a50
.l5a08:
	ld a, e
	add a, $01
	ld e, a
	ld a, [de]
	and a, a
	jr z, .l5a13
	pop de
	jr .l5a50
.l5a13:
	ld a, e
	add a, $f7
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	cp a, $09
	pop de
	jr z, .l5a29
	cp a, $0d
	jr z, .l5a29
	cp a, $0f
	jr nz, .l5a50
.l5a29:
	ld a, [wDF09]
	bit 0, a
	ld a, [hl]
	jr z, .l5a33
	dec a
	cpl
.l5a33:
	add a, $03
	cp a, $12
	jr nc, .l5a50
	inc l
	ld a, [hl-]
	add a, $07
	cp a, $0e
	jr nc, .l5a50
	ld a, $99
	ld [wDF13], a
	ld a, e
	add a, $1f
	ld e, a
	ld a, $01
	ld [de], a
	add sp, 4
	ret
.l5a50:
	inc l
	inc l
	ld a, e
	add a, $20
	ld e, a
	jr nc, .l59ea
	pop hl
	ret

Jump_02_5a5a:
	ld l, $12
	res 2, [hl]
	res 3, [hl]
	ld l, $13
	ld a, $86
	ld [hl], a
	ret

Jump_02_5a66:
	ld l, $12
	res 2, [hl]
	res 3, [hl]
	ld l, $13
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret

Jump_02_5a7a:
	ld l, $12
	res 2, [hl]
	ld l, $13
	ld a, $85
	ld [hl], a
	ld a, $af
	ld l, $0f
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld l, $09
	ld a, [hl]
	add a, $01
	and a, $01
	ld [hl], a
	bit 0, a
	ld l, $06
	ld a, [hl]
	jr nz, .l5aa8
	and a, $f0
	add a, $11
	jr nc, .l5aa5
	ld l, $05
	inc [hl]
	ld l, $06
.l5aa5:
	ld [hl], a
	jr .l5ab4
.l5aa8:
	and a, $f0
	add a, $ff
	jr c, .l5ab3
	ld l, $05
	dec [hl]
	ld l, $06
.l5ab3:
	ld [hl], a
.l5ab4:
	ld a, $28
	jp Func_00_0bf9

Jump_02_5ab9:
	ld l, $14
	ld a, [hl]
	cpl
	swap a
	rlca
	and a, $01
	ld l, $09
	ld [hl], a
	ld a, $88
	ld l, $13
	ld [hl], a
	ret

Func_02_5acb:
	ld l, $1a
	bit 2, [hl]
	ret z
	res 2, [hl]
	ld l, $10
	xor a, a
	ld [hl], a
	ret

Func_02_5ad7:
	ld hl, wDF00
	ld l, $13
	bit 0, b
	jr z, .l5aed
	ld l, $15
	ld a, [hl]
	bit 0, a
	jr nz, .l5aed
	ld l, $13
	ld a, $86
	ld [hl], a
	ret
.l5aed:
	ld l, $13
	bit 1, b
	jr z, .l5b06
	ld a, [wDEA5]
	bit 0, a
	jr z, .l5b06
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l5b06:
	bit 2, b
	jr z, .l5b15
	ld a, [wDEA5]
	bit 1, a
	jr z, .l5b15
	ld a, $84
	ld [hl], a
	ret
.l5b15:
	bit 3, b
	jr z, .l5b24
	ld a, [wDEA4]
	bit 5, a
	jr z, .l5b24
	ld a, $81
	ld [hl], a
	ret
.l5b24:
	bit 4, b
	jr z, .l5b32
	and a, $12
	cp a, $12
	jr nz, .l5b32
	ld a, $83
	ld [hl], a
	ret
.l5b32:
	bit 5, b
	jr z, .l5b40
	and a, $12
	cp a, $10
	jr nz, .l5b40
	ld a, $82
	ld [hl], a
	ret
.l5b40:
	ld a, [wDEA4]
	bit 7, b
	jr z, .l5b4f
	bit 7, a
	jr z, .l5b4f
	ld a, $92
	ld [hl], a
	ret
.l5b4f:
	bit 6, b
	ret z
	and a, $30
	ret nz
	ld a, $80
	ld [hl], a
	ret
IF _US
	db $6f
ELIF _REVA
	db $5d
ELIF _PROTO
	db $79, $22
ELIF _JPPROTO
	db $7f

Func_02_5b5a_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
ELIF _JP
	db $00

Func_02_5b5a_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
ENDC

Func_02_5b5a:
	xor a, a
IF _ENGLISH
	ld [wDE9E], a
ELIF _JPPROTO
	ld [wDE9E], a
	inc a
	ld [wC5C0_JPProto], a
ELIF _JP
	ld [wDE9E], a
	inc a
	ld [wC5C0_JP], a
ENDC
	call Func_02_6079
	ld hl, sA300
	ld bc, wCF00
	ld e, $28
	ld a, $0a
	ld [$0000], a
.l5b6e:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l5b6e
	xor a, a
	ld [$0000], a
	ld a, [wC5B8]
	and a, a
	jr z, .l5b8e
	ld a, $01
	ld [wC5F5], a
	ld a, $06
	ldh [hFFAE], a
	ld a, $04
	ldh [hFFAF], a
.l5b8e:
	ld a, [wC5F5]
	and a, a
	jr z, .l5ba2
	ldh a, [hFFAF]
	cp a, $08
	jr nz, .l5ba2
	ldh a, [hFFAE]
	ldh [hFFAF], a
	ld a, $06
	ldh [hFFAE], a
.l5ba2:
	call Func_02_60ef
	ld a, [wDF90]
	ld h, a
	ld a, [wDF91]
	ld l, a
	ldh a, [hFFAF]
	add a, a
	add a, l
	jr nc, .l5bb4
	inc h
.l5bb4:
	ld l, a
	ld a, [hl+]
	ld [wDE80], a
	ld a, [hl+]
	ld [wDE82], a
	ld b, $00
	call Func_00_0595
	call Func_00_340f
	call Func_00_336d
	call Func_02_600b
	call hFF80
	call Func_00_3671
	call Func_00_0636
	ld a, $04
	call Func_00_39e7
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5bf4
	ld a, [wCF44]
	bit 6, a
	jr z, .l5bf4
	ld hl, $997a
	ld a, $db
	ld [hl+], a
	inc a
	ld [hl], a
	inc a
	ld l, $9a
	ld [hl+], a
	inc a
	ld [hl], a
.l5bf4:
	call Func_02_5efa
	call Func_02_5f17
	call Func_02_5d51
	ld d, $02
	ld hl, $8000
	call Func_00_397b
	ld a, $80
	ldh [rWY], a
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $1e
	ld [wC5F3], a
	xor a, a
	ld [wDEA1], a
.l5c19:
	call Func_02_5dea
	ld a, [wC5F3]
	and a, a
	jr z, .l5c2e
	dec a
	ld [wC5F3], a
	and a, a
	jr nz, .l5c3c
	call Func_02_5d2e
	jr .l5c3c
.l5c2e:
	call Func_00_386b
	ld a, [wC5B8]
	and a, a
	jr z, .l5c3c
	ld a, $03
	ld [wDEA1], a
.l5c3c:
	call Func_00_39d6
	call Func_00_2231
	call Func_02_5e19
	call Func_02_5e19
	call Func_02_5da5
	call Func_00_1277
IF _ENGLISH
	call Func_02_5f72
ELIF _JAPANESE
	call Func_02_5f7a
ENDC
	call Func_00_33ee
IF _ENGLISH
	ld bc, wC100
	ld hl, $9c00
	ld d, $04
	call Func_00_3935
ELIF _JAPANESE
	call Func_02_5dea
	call Func_02_5dea
ENDC
	call Func_00_0612
	ld hl, wDE9E
	inc [hl]
	ld bc, hFFA6
	ld a, [bc]
	bit 7, a
	jr z, .l5c19
	and a, $7f
	ld [bc], a
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
IF !_JP
	ld c, $02
	ld b, $04
.l5c80:
	push bc
	call Func_02_5dea
	ld b, $7f
	call Func_00_3655
	xor a, a
	ldh [rSCX], a
	inc a
	ldh [rSCY], a
	ld hl, rLCDC
	set 4, [hl]
	res 1, [hl]
	ld b, $90
	call Func_00_3655
	ld hl, rLCDC
	res 4, [hl]
	set 1, [hl]
	pop bc
	dec c
	jr nz, .l5c80
	ldh a, [rBGP]
	sla a
	sla a
	and a, $fc
	ldh [rBGP], a
	ld c, $02
	dec b
	jr nz, .l5c80
ENDC
	ld hl, rLCDC
	res 5, [hl]
	res 1, [hl]
IF !_JP
	xor a, a
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ldh a, [hFFA6]
	cp a, $7e
	jr nz, .l5ccf
	ldh a, [hFFAE]
	ld a, $06
	ld a, $fd
	ldh [hFFA6], a
	ret
.l5ccf:
	cp a, $7d
	jr nz, .l5cd8
	ld a, $fe
	ldh [hFFA6], a
	ret
.l5cd8:
	ld a, [wC5B8]
	and a, a
	ret nz
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5d0d
	ldh a, [hFFA6]
	cp a, $05
	jr nz, .l5d01
	ld a, [wC5BF]
	bit 1, a
	jr nz, .l5d01
	call Func_00_0523
	ld a, [wC5BF]
	bit 1, a
	jr nz, .l5d01
	ldh a, [hFFB5]
	cp a, $35
IF _ENGLISH
	jp c, Func_02_5b5a
ELIF _JAPANESE
	jp c, Func_02_5b5a_JPProto
ENDC
.l5d01:
	ldh a, [hFFA6]
	ldh [hFFAE], a
	ld a, $ff
	ldh [hFFA6], a
	xor a, a
	ldh [hFFAF], a
	ret
.l5d0d:
	cp a, $05
	ret nz
	ldh a, [hFFA6]
	cp a, $29
	ret nz
	ld a, [wC5BF]
	bit 0, a
	ret nz
	call Func_00_0523
IF !_PROTO
	ldh a, [hFFB5]
	cp a, $42
	jr nz, .l5d2a
	ldh a, [hFFB6]
ELIF _PROTO
	ldh a, [hFFB6]
ENDC
	cp a, $06
	jr nc, .l5d2d
IF _ENGLISH
.l5d2a:
	jp Func_02_5b5a
ELIF _JAPANESE
.l5d2a:
	jp Func_02_5b5a_JPProto
ENDC
.l5d2d:
	ret

Func_02_5d2e:
	xor a, a
	ld [wDEA1], a
	ld a, [wC5F5]
	and a, a
	ret z
	ld a, [wDF92]
	ld h, a
	ld a, [wDF93]
	ld l, a
	ldh a, [hFFAF]
	and a, $3f
	add a, l
	jr nc, .l5d47
	inc h
.l5d47:
	ld l, a
	ld a, [hl+]
	ld [wDEA1], a
	xor a, a
	ld [wC5F5], a
	ret

Func_02_5d51:
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5d6f
	xor a, a
.l5d58:
	ld [wDF7A], a
	add a, $24
	cp a, $2a
	ret z
	ld bc, wCF1C
	add a, c
	ld c, a
	ld a, [bc]
	bit 0, a
	ret z
	ld a, [wDF7A]
	inc a
	jr .l5d58
.l5d6f:
	xor a, a
.l5d70:
	ld [wDF7A], a
	and a, $3f
	push af
	ld a, [wDF9A]
	ld h, a
	ld a, [wDF9B]
	ld l, a
	pop af
	add a, l
	jr nc, .l5d83
	inc h
.l5d83:
	ld l, a
	ld a, [hl+]
	bit 7, a
	jr z, .l5d9f
	cp a, $ff
	ret z
	cp a, $fe
	jr z, .l5d9f
	cp a, $fd
	jr z, .l5d9f
	and a, $7f
	ld bc, wCF1C
	add a, c
	ld c, a
	ld a, [bc]
	bit 0, a
	ret z
.l5d9f:
	ld a, [wDF7A]
	inc a
	jr .l5d70

Func_02_5da5:
	ld a, [wDE80]
	ld d, a
	cp a, $b0
	jr c, .l5db2
	sub a, $60
	ld d, a
	jr .l5dba
.l5db2:
	ld a, [wC5C6]
	cp a, $50
	jr nz, .l5dba
	ld d, a
.l5dba:
	ld a, [wDE82]
	add a, $1e
	ld e, a
	ldh a, [hFFAC]
	and a, a
	jr nz, .l5dc7
	inc e
	inc e
.l5dc7:
	ld hl, wDF83
	ld a, [hl]
	and a, $01
	ld l, a
	ld a, [wDE9E]
	and a, $1c
	add a, $0a
	ld h, a
	ld bc, Data_02_5de6
	ld a, l
	and a, a
IF !_JP
	jr z, .l5de1
ELIF _JP
	jr z, .l5db0_jp
ENDC
	ld a, d
	add a, $10
	ld d, a
IF _JP
.l5db0_jp:
	ld a, $04
	ld [wDED0], a
ENDC
.l5de1:
	ld a, $02
IF !_PROTO
	jp Func_00_2192
ELIF _PROTO
	call Func_00_2192
	ret
ENDC

Data_02_5de6:
	db $f8, $00, $00, $08

Func_02_5dea:
	xor a, a
	ldh [rSCX], a
	ld [wC5C6], a
	ld hl, wDE80
	ld a, [hl]
	cp a, $50
	jr c, .l5e07
	sub a, $50
	cp a, $60
	jr c, .l5e00
	ld a, $60
.l5e00:
	ldh [rSCX], a
	ld a, $50
	ld [wC5C6], a
.l5e07:
	xor a, a
	ld d, a
	ld hl, wDF82
	ld e, [hl]
	inc hl
	ld a, [hl]
	and a, a
	jr z, .l5e18
	ld a, e
	cpl
	inc a
	ld e, a
	ld d, $ff
.l5e18:
	ret

Func_02_5e19:
	ld a, [wC5B5]
	and a, a
	jp nz, .l5e9f
	ld a, [wDEA1]
	and a, a
	ret z
	ld d, a
	ld bc, wDF89
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld a, d
	bit 6, a
	jr nz, .l5e60
	inc hl
	bit 7, a
	jr nz, .l5e60
	inc hl
	bit 5, a
	jr nz, .l5e60
	inc hl
	bit 4, a
	jr nz, .l5e60
	bit 0, a
	ret z
	ld a, [wDF9A]
	ld h, a
	ld a, [wDF9B]
	ld l, a
	ldh a, [hFFAF]
	add a, l
	jr nc, .l5e53
	inc h
.l5e53:
	ld l, a
	ld a, [hl+]
	and a, a
	ret z
	ld bc, hFFA6
	ld [bc], a
	xor a, a
	ld [wDF8E], a
	ret
.l5e60:
	ld b, [hl]
	ld a, b
	and a, a
	ret z
	bit 7, a
	jr z, .l5e84
	ld hl, hFFAF
	ld a, [hl]
	add a, b
	ld [hl], a
	ld bc, wDF87
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	dec bc
	dec hl
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld a, $01
	ld [wC5B6], a
IF _ENGLISH
	jr .l5e99
ELIF _JAPANESE
	jr .l5e9f_jpproto
ENDC
.l5e84:
	call Func_02_5efa
	ld hl, wDF7A
	ld c, [hl]
	ld hl, hFFAF
	ld a, [hl]
	bit 7, b
	jr nz, .l5e95
	cp a, c
	ret z
.l5e95:
	add a, b
	ld [hl], a
	ld a, $01
IF _JPPROTO
.l5e9f_jpproto:
	ld [wC5C0_JPProto], a
ELIF _JP
.l5e9f_jpproto:
	ld [wC5C0_JP], a
ENDC
.l5e99:
	ld [wC5B5], a
	ld [wDF86], a
.l5e9f:
	ld hl, wDF86
	ld a, [hl]
	dec a
	ld [hl], a
	and a, a
	jr nz, .l5ed0
	ld a, [wC5B6]
	and a, a
	jr z, .l5eb9
	call Func_02_5f4d
	ld a, [wDF86]
	cp a, $ff
	ret nz
	jr .l5ec2
.l5eb9:
	call Func_02_5f31
	ld a, [wDF82]
	cp a, $ff
	ret nz
.l5ec2:
	xor a, a
	ld [wC5B5], a
	ld [wC5B6], a
	call Func_02_5f17
	call Func_02_5efa
	ret
.l5ed0:
	ld hl, wDF82
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld hl, wDE80
	call Func_02_5ee5
	ld hl, wDF84
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld hl, wDE82

Func_02_5ee5:
	ld d, [hl]
	inc hl
	and a, a
	jr nz, .l5ef1
	ld a, [hl]
	add a, b
	jr nc, .l5ef6
	inc d
	jr .l5ef6
.l5ef1:
	ld a, [hl]
	sub a, b
	jr nc, .l5ef6
	dec d
.l5ef6:
	ld [hl], a
	dec hl
	ld [hl], d
	ret

Func_02_5efa:
	push bc
	ld a, [wDF98]
	ld b, a
	ld a, [wDF99]
	ld c, a
	ldh a, [hFFAF]
	sla a
	ld hl, wDF87
	add a, c
	jr nc, .l5f0e
	inc b
.l5f0e:
	ld c, a
	ld a, [bc]
	ld [hl], a
	inc bc
	inc hl
	ld a, [bc]
	ld [hl], a
	pop bc
	ret

Func_02_5f17:
	ld a, [wDF94]
	ld b, a
	ld a, [wDF95]
	ld c, a
	ldh a, [hFFAF]
	sla a
	sla a
	ld hl, wDF89
	add a, c
	jr nc, .l5f2c
	inc b
.l5f2c:
	ld c, a
	ld [hl], b
	inc hl
	ld [hl], c
	ret

Func_02_5f31:
	ld bc, wDF87
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wDF82
	ld d, $05
.l5f3e:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec d
	jr nz, .l5f3e
	ld bc, wDF87
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ret

Func_02_5f4d:
	ld bc, wDF87
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	dec hl
	dec hl
	dec hl
	dec hl
	dec hl
	dec bc
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld bc, wDF82
	ld d, $02
.l5f65:
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	cpl
	ld [bc], a
	inc bc
	dec d
	jr nz, .l5f65
	ld a, [hl+]
	ld [bc], a
	ret
IF _ENGLISH

Func_02_5f72:
	ld hl, wC100
	ld d, $08
	call Func_00_397b
ENDC

Func_02_5f7a:
	ld a, [wDF96]
	ld h, a
	ld a, [wDF97]
	ld l, a
	ldh a, [hFFAF]
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
IF _ENGLISH
	ld e, [hl]
	ld d, a
	ld hl, wC104
	ld c, $df
	call Func_00_0684
	ld hl, wC124
	ld c, $df
	call Func_00_0684
ELIF _JAPANESE
	ld b, a
	ld c, [hl]
	ld d, $df
	ld hl, $9c00
	call Func_00_051f_JPProto
ENDC
	ld a, [wDF9A]
	ld h, a
	ld a, [wDF9B]
	ld l, a
	ldh a, [hFFAF]
	and a, $3f
	add a, l
	jr nc, .l5fac
	inc h
.l5fac:
	ld l, a
	ld a, [hl+]
	cp a, $fd
	ret z
	cp a, $fe
	jr nz, .l5fc2
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, wCF16
	add hl, de
	ld b, h
	ld c, l
	jr .l5fdc
.l5fc2:
	and a, $7f
	ld bc, wCF1C
	ld [wDEAB], a
	ld e, $00
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5fd7
	ld bc, wCF0D
	ld e, $01
.l5fd7:
	ld a, [wDEAB]
	add a, c
	ld c, a
.l5fdc:
	ld a, [bc]
	bit 0, e
	jr nz, .l5fe5
	bit 0, a
	jr z, .l5ff6
.l5fe5:
	bit 6, a
	jr z, .l5ff6
	push af
	ld hl, wC110
	ld a, $f9
	ld [hl], a
	ld hl, wC130
	inc a
	ld [hl], a
	pop af
.l5ff6:
	bit 1, a
	ret z
	ld a, $fb
	ld hl, wC111
	ld [hl+], a
	inc a
	inc a
	ld [hl+], a
	ld hl, wC131
	dec a
	ld [hl+], a
	inc a
	inc a
	ld [hl+], a
	ret

Func_02_600b:
	ld d, $04
	ld hl, $9a40
	call Func_00_397b
	ldh a, [hFFAE]
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
IF _US || _PROTO
	ld hl, Data_02_6149
ELIF _REVA
	ld hl, Data_02_6149_RevA
ELIF _JAPANESE
	ld hl, Data_02_613c_JPProto
ENDC
	add hl, bc
	push hl
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, e
	ld de, $9000
	call Func_00_3a55
	pop hl
	inc hl
	inc hl
	inc hl
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	ld hl, $9800
	ld a, e
	call Func_00_3ab0
IF _US
	ld hl, Data_02_62a3
ELIF _REVA
	ld hl, Data_02_6240_RevA
ELIF _PROTO
	ld hl, Data_02_62a3_Proto
ELIF _JPPROTO
	ld hl, Data_02_6245_JPProto
ELIF _JP
	ldh a, [hFFAE]
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
	ld hl, Data_02_616f_JP
	add hl, bc
	push hl
	ld a, $01
	ldh [rVBK], a
	push hl
	call Func_00_3927
	ld d, $08
	ld hl, $9c00
	call Func_00_397b
	pop hl
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	pop hl
	inc hl
	inc hl
	inc hl
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld l, c
	ld h, b
	call Func_00_3b9d_JP
	ld hl, $5efc
ENDC
	ld a, [wDF8E]
	and a, a
	jr nz, .l605a
IF _US
	ld hl, Data_02_63f3
ELIF _REVA
	ld hl, Data_02_6390_RevA
ELIF _PROTO
	ld hl, Data_02_63f3_Proto
ELIF _JPPROTO
	ld hl, Data_02_6395_JPProto
ELIF _JP
	ld hl, $604c
ENDC
	ld a, [wC5B8]
	and a, a
	jr nz, .l605a
IF _US || _PROTO
	ld hl, $5f88
ELIF _REVA
	ld hl, $5f25
ELIF _JPPROTO
	ld hl, $5f2a
ELIF _JP
	ld hl, $5be1
ENDC
	ldh a, [hFFAC]
	and a, a
	jr z, .l605a
IF _US
	ld hl, Func_02_60ef
ELIF _REVA
	ld hl, $608c
ELIF _PROTO
	ld hl, $60ef
ELIF _JPPROTO
	ld hl, $6091
ELIF _JP
	ld hl, $5d48
ENDC
.l605a:
	ld a, $14
	ld de, $80a0
IF _ENGLISH
	call Func_00_3a55
	ld hl, $8df0
	call Func_00_3724
ELIF _JAPANESE
	call Func_00_3a55
ENDC
	ld de, $8f90
IF _ENGLISH
	ld hl, $71a1
ELIF _JPPROTO
	ld hl, Data_02_71a0_JPProto
ELIF _JP
	ld hl, Data_02_71a0_JP
ENDC
	ld a, $1b
	call Func_00_3a55
	ldh a, [hFFAE]
	add a, $30
	ld b, a
	ret

Func_02_6079:
	xor a, a
	ld [wDEAC], a
.l607d:
	push af
IF _US || _REVA
	ld hl, Data_02_6341
ELIF _PROTO
	ld hl, Data_02_632b_Proto
ELIF _JPPROTO
	ld hl, Data_02_6334_JPProto
ELIF _JP
	ld hl, Data_02_6367_JP
ENDC
	sla a
	add a, l
	jr nc, .l6087
	inc h
.l6087:
	ld l, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld c, $42
.l608d:
	ld a, [hl+]
	cp a, $ff
	jr z, .l60cb
	cp a, $fe
	jr z, .l60e6
	bit 7, a
	jr z, .l608d
	and a, $7f
	cp a, $2b
	jr nc, .l608d
	push hl
	ld hl, sA31C
.l60a4:
	ld [wDEAB], a
	ld e, a
	ld d, $00
	add hl, de
	ld a, $0a
	ld [$0000], a
	ld d, [hl]
	xor a, a
	ld [$0000], a
	pop hl
	bit 6, d
	jr nz, .l60bc
	res 6, c
.l60bc:
	ld a, [wDEAB]
	cp a, $24
	jr nc, .l608d
	bit 1, d
	jr nz, .l608d
	res 1, c
	jr .l608d
.l60cb:
	pop af
	ld b, a
	ld hl, sA30D
	add a, l
	ld l, a
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ld a, b
	inc a
	ld [wDEAC], a
	cp a, $07
	jr nz, .l607d
	ret
.l60e6:
	push hl
	ld a, [wDEAC]
	ld hl, sA316
	jr .l60a4

Func_02_60ef:
	ld a, $e7
	ld [wDEAA], a
	call Func_00_3837
	ld a, $1e
	ld [wC5F3], a
	ld a, $07
	ldh [rWX], a
	ld a, $80
	ldh [rWY], a
	xor a, a
	ld [wDF8B], a
	ld [wDF8C], a
	ld [wDF8D], a
	ld [wC5B6], a
	ldh [hFFA6], a
	inc a
	ldh [rSCY], a
	ldh a, [hFFAE]
	sla a
	ld d, $00
	ld e, a
IF _US || _REVA
	ld hl, Data_02_62bb
ELIF _PROTO
	ld hl, Data_02_62a5_Proto
ELIF _JPPROTO
	ld hl, Data_02_62ae_JPProto
ELIF _JP
	ld hl, Data_02_62e1_JP
ENDC
	ld bc, wDF90
	call Func_02_6141
IF _US || _REVA
	ld hl, Data_02_6271
ELIF _PROTO
	ld hl, Data_02_625b_Proto
ELIF _JPPROTO
	ld hl, Data_02_6264_JPProto
ELIF _JP
	ld hl, Data_02_6297_JP
ENDC
	call Func_02_6141
IF _US || _REVA
	ld hl, Data_02_6173
ELIF _PROTO
	ld hl, Data_02_615d_Proto
ELIF _JPPROTO
	ld hl, Data_02_6166_JPProto
ELIF _JP
	ld hl, Data_02_6199_JP
ENDC
	call Func_02_6141
IF _US || _REVA
	ld hl, Data_02_68a8
ELIF _PROTO
	ld hl, Data_02_6892_Proto
ELIF _JPPROTO
	ld hl, Data_02_689b_JPProto
ELIF _JP
	ld hl, Data_02_68ce_JP
ENDC
	call Func_02_6141
IF _US || _REVA
	ld hl, Data_02_6392
ELIF _PROTO
	ld hl, Data_02_637c_Proto
ELIF _JPPROTO
	ld hl, Data_02_6385_JPProto
ELIF _JP
	ld hl, Data_02_659e
ENDC
	call Func_02_6141
IF _US || _REVA
	ld hl, Data_02_6341
ELIF _PROTO
	ld hl, Data_02_632b_Proto
ELIF _JPPROTO
	ld hl, Data_02_6334_JPProto
ELIF _JP
	ld hl, Data_02_6367_JP
ENDC

Func_02_6141:
	add hl, de
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ret
IF _US

Data_02_6149:
	db $1b, $40, $00, $1b, $71, $f5, $1b, $4a, $bb, $1b, $73, $60, $1b, $54, $e1, $1b
	db $75, $1e, $1b, $5e, $b8, $1b, $76, $d5, $1b, $67, $82, $1b, $78, $7a, $1c, $51
	db $d0, $14, $40, $01, $1c, $5f, $86, $1b, $7c, $af

Data_02_6173:
	db $61, $81, $61, $a5, $61, $c9, $61, $ed, $62, $11, $62, $35, $62, $59, $01, $00
ELIF _REVA

Data_02_6149_RevA:
	db $1b, $40, $00, $1b, $71, $f5, $1b, $4a, $bc, $1b, $73, $60, $1b, $54, $e1, $1b
	db $75, $1e, $1b, $5e, $b8, $1b, $76, $d5, $1b, $67, $82, $1b, $78, $7a, $1c, $51
	db $d1, $14, $40, $01, $1c, $5f, $87, $1b, $7c, $b8

Data_02_6173:
	db $61, $81, $61, $a5, $61, $c9, $61, $ed, $62, $11, $62, $35, $62, $59, $01, $00
ELIF _PROTO

Data_02_6149:
	db $1b, $40, $00, $1b, $71, $f5, $1b, $4a, $bb, $1b, $73, $60, $1b, $54, $e1, $1b
	db $75, $1e, $1b, $5e, $b8, $1b, $76, $d5, $1b, $67, $82, $1b, $78, $7a, $1c, $51
	db $d0, $14, $40, $01, $1c, $5f, $86, $1b, $7c, $af

Data_02_615d_Proto:
	db $61, $6b, $61, $8f, $61, $b3, $61, $d7, $61, $fb, $62, $1f, $62, $43, $01, $00
ELIF _JPPROTO

Data_02_613c_JPProto:
	db $1b, $40, $00, $1b, $71, $f4, $1b, $4a, $bb, $1b, $73, $5f, $1b, $54, $e0, $1b
	db $75, $1d, $1b, $5e, $b7, $1b, $76, $d4, $1b, $67, $81, $1b, $78, $79, $1c, $51
	db $d1, $14, $40, $01, $1c, $61, $05, $1b, $7c, $b7

Data_02_6166_JPProto:
	db $61, $74, $61, $98, $61, $bc, $61, $e0, $62, $04, $62, $28, $62, $4c, $01, $00
ELIF _JP

Data_02_613c_JPProto:
	db $1b, $40, $00, $1b, $71, $f4, $1b, $4a, $bb, $1b, $73, $5f, $1b, $54, $e0, $1b
	db $75, $1d, $1b, $5e, $b7, $1b, $76, $d4, $1b, $67, $81, $1b, $78, $79, $1c, $51
	db $d1, $14, $40, $01, $1c, $61, $05, $1b, $7c, $b7

Data_02_616f_JP:
	db $cd, $65, $22, $fb, $58, $21, $8b, $63, $22, $bb, $58, $21, $49, $61, $22, $7b
	db $58, $21, $07, $5f, $22, $3b, $58, $21, $c5, $5c, $22, $fb, $57, $21, $c1, $58
	db $22, $7b, $57, $21, $bd, $72, $22, $3b, $5b, $21

Data_02_6199_JP:
	db $61, $a7, $61, $cb, $61, $ef, $62, $13, $62, $37, $62, $5b, $62, $7f, $01, $00
ENDC
	db $01, $00, $01, $ff, $01, $ff, $00, $ff, $01, $ff, $00, $00, $01, $ff, $00, $01
	db $01, $ff, $ff, $01, $01, $ff, $01, $ff, $01, $ff, $01, $ff, $ff, $01, $00, $00
	db $00, $ff, $00, $01, $01, $00, $ff, $01, $00, $00, $01, $ff, $01, $ff, $00, $ff
	db $01, $00, $00, $00, $01, $ff, $ff, $01, $ff, $01, $00, $00, $ff, $01, $01, $ff
IF _US
	db $00, $00, $00, $ff, $ff, $00, $01, $00, $00, $00, $01, $ff, $ff, $00, $00, $ff
	db $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $00, $ff, $00, $00, $00, $00, $00, $01, $00, $01
	db $ff, $00, $ff, $00, $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $ff
	db $ff, $01, $01, $ff, $00, $00, $01, $ff, $00, $00, $00, $ff, $00, $00, $00, $00
	db $00, $01, $00, $01, $ff, $01, $ff, $01, $01, $00, $ff, $01, $00, $00, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $00, $ff, $ff, $01, $ff, $00
	db $ff, $00, $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00, $00, $01, $ff
	db $01, $ff, $00, $ff, $ff, $00, $01, $00, $01, $00, $01, $00, $01, $ff, $00, $ff
	db $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $ff, $00

Data_02_6271:
	db $62, $7f, $62, $88, $62, $91, $62, $9a, $62, $a3, $62, $ac, $62, $b5, $20, $20
ELIF _REVA
	db $00, $00, $00, $ff, $ff, $00, $01, $00, $00, $00, $01, $ff, $ff, $00, $00, $ff
	db $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $00, $ff, $00, $00, $00, $00, $00, $01, $00, $01
	db $ff, $00, $ff, $00, $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $ff
	db $ff, $01, $01, $ff, $00, $00, $01, $ff, $00, $00, $00, $ff, $00, $00, $00, $00
	db $00, $01, $00, $01, $ff, $01, $ff, $01, $01, $00, $ff, $01, $00, $00, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $00, $ff, $ff, $01, $ff, $00
	db $ff, $00, $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff

Data_02_6240_RevA:
	db $01, $ff, $00, $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00
	db $00, $01, $ff, $01, $ff, $00, $ff, $ff, $00, $01, $00, $01, $00, $01, $00, $01
	db $ff, $00, $ff, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $ff
	db $00

Data_02_6271:
	db $62, $7f, $62, $88, $62, $91, $62, $9a, $62, $a3, $62, $ac, $62, $b5, $20, $20
ELIF _PROTO
	db $00, $00, $00, $ff, $ff, $00, $01, $00, $00, $00, $01, $ff, $ff, $00, $00, $ff
	db $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $00, $ff, $00, $00, $00, $00, $00, $01, $00, $01
	db $ff, $00, $ff, $00, $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $ff
	db $ff, $01, $01, $ff, $00, $00, $01, $ff, $00, $00, $00, $ff, $00, $00, $00, $00
	db $00, $01, $00, $01, $ff, $01, $ff, $01, $01, $00, $ff, $01, $00, $00, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $00, $ff, $ff, $01, $ff, $00
	db $ff, $00, $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00, $00, $01, $ff
	db $01, $ff, $00, $ff, $ff, $00, $01, $00, $01, $00, $01, $00, $01, $ff, $00, $ff
	db $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $ff, $00

Data_02_625b_Proto:
	db $62, $69, $62, $72, $62, $7b, $62, $84, $62, $8d, $62, $96, $62, $9f, $20, $20
ELIF _JPPROTO
	db $00, $00, $00, $ff, $ff, $00, $01, $00, $00, $00, $01, $ff, $ff, $00, $00, $ff
	db $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $00, $ff, $00, $00, $00, $00, $00, $01, $00, $01
	db $ff, $00, $ff, $00, $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $ff
	db $ff, $01, $01, $ff, $00, $00, $01, $ff, $00, $00, $00, $ff, $00, $00, $00, $00
	db $00, $01, $00, $01, $ff, $01, $ff, $01, $01, $00, $ff, $01, $00, $00, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $00, $ff, $ff, $01, $ff, $00
	db $ff, $00, $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00
	db $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00, $00, $01

Data_02_6245_JPProto:
	db $ff, $01, $ff, $00, $ff, $ff, $00, $01, $00, $01, $00, $01, $00, $01, $ff, $00
	db $ff, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $ff, $00

Data_02_6264_JPProto:
	db $62, $72, $62, $7b, $62, $84, $62, $8d, $62, $96, $62, $9f, $62, $a8, $20, $20
ELIF _JP
	db $00, $00, $00, $ff, $ff, $00, $01, $00, $00, $00, $01, $ff, $ff, $00

Data_02_61f7_JP:
	db $00, $ff, $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01
	db $ff, $00, $00, $01, $00, $00, $ff, $01, $00, $ff, $00, $00, $00, $00, $00, $01
	db $00, $01, $ff, $00, $ff, $00, $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01
	db $00, $ff, $ff, $01, $01, $ff, $00, $00, $01, $ff, $00, $00, $00, $ff, $00, $00
	db $00, $00, $00, $01, $00, $01, $ff, $01, $ff, $01, $01, $00, $ff, $01, $00, $00
	db $ff, $00, $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $00, $ff, $ff, $01
	db $ff, $00, $ff, $00, $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff, $01
	db $ff, $00, $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00, $00
	db $01, $ff, $01, $ff, $00, $ff, $ff, $00, $01, $00, $01, $00, $01, $00, $01, $ff
	db $00, $ff, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $ff, $00

Data_02_6297_JP:
	db $62, $a5, $62, $ae, $62, $b7, $62, $c0, $62, $c9, $62, $d2, $62, $db, $20, $20
ENDC
	db $20, $20, $20, $20, $20, $10, $00, $20, $80, $20, $20, $20, $80, $10, $40, $00
	db $40, $40, $10, $10, $10, $10, $10, $10, $00, $10, $80, $10, $10, $10, $10, $40
IF _US
	db $40, $00

Data_02_62a3:
	db $10, $10, $80, $80, $10, $10, $10, $10, $00, $10, $10, $10, $10, $10, $10, $40
	db $40, $00, $40, $40, $10, $10, $80, $00

Data_02_62bb:
	db $62, $c9, $62, $db, $62, $ed, $62, $ff, $63, $11, $63, $23, $63, $35, $e1, $5a
ELIF _REVA
	db $40, $00, $10, $10, $80, $80, $10, $10, $10, $10, $00, $10, $10, $10, $10, $10
	db $10, $40, $40, $00, $40, $40, $10, $10, $80, $00

Data_02_62bb:
	db $62, $c9, $62, $db, $62, $ed, $62, $ff, $63, $11, $63, $23, $63, $35, $e1, $5a
ELIF _PROTO
	db $40, $00, $10, $10, $80, $80, $10, $10, $10, $10, $00, $10, $10, $10, $10, $10
	db $10, $40, $40, $00, $40, $40, $10, $10

Data_02_62a3_Proto:
	db $80, $00

Data_02_62a5_Proto:
	db $62, $b3, $62, $c5, $62, $d7, $62, $e9, $62, $fb, $63, $0d, $63, $1f, $e1, $5a
ELIF _JPPROTO
	db $40, $00, $10, $10, $80, $80, $10, $10, $10, $10, $00, $10, $10, $10, $10, $10
	db $10, $40, $40, $00, $40, $40, $10, $10, $80, $00

Data_02_62ae_JPProto:
	db $62, $bc, $62, $ce, $62, $e0, $62, $f2, $63, $04, $63, $16, $63, $28, $e1, $5a
ELIF _JP
	db $40, $00, $10, $10, $80, $80, $10, $10, $10, $10, $00, $10, $10, $10, $10, $10
	db $10, $40, $40, $00, $40, $40, $10, $10, $80, $00

Data_02_62e1_JP:
	db $62, $ef, $63, $01, $63, $13, $63, $25, $63, $37, $63, $49, $63, $5b, $e1, $5a
ENDC
	db $c4, $39, $ab, $18, $83, $1f, $60, $21, $4a, $36, $1e, $4d, $3e, $30, $22, $04
	db $ee, $fa, $e6, $42, $a7, $5c, $8d, $22, $6f, $1f, $55, $3e, $18, $3f, $3e, $12
	db $47, $08, $3a, $44, $4b, $2e, $53, $18, $74, $11, $95, $10, $bd, $18, $bc, $35
	db $d7, $35, $f7, $23, $14, $2a, $59, $35, $53, $4a, $92, $46, $a5, $50, $d9, $3e
	db $e7, $3e, $e4, $21, $e4, $04, $1b, $02, $49, $0a, $64, $2c, $27, $3d, $2b, $55
	db $6b, $5a, $94, $5a, $d2, $20, $e3, $35, $24, $2c, $37, $3b, $86, $22, $6f, $52
	db $94, $56, $c2, $58, $d1, $49, $c6, $32, $e9, $fe, $d0, $6a, $2d, $47, $3d, $18
	db $61, $17, $b4, $18, $d5, $4b
IF _US || _REVA

Data_02_6341:
	db $63, $4f, $63, $59, $63, $63, $63, $6d, $63, $77, $63, $81, $63, $8b, $8c, $80
ELIF _PROTO

Data_02_632b_Proto:
	db $63, $39, $63, $43, $63, $4d, $63, $57, $63, $61, $63, $6b, $63, $75, $8c, $80
ELIF _JPPROTO

Data_02_6334_JPProto:
	db $63, $42, $63, $4c, $63, $56, $63, $60, $63, $6a, $63, $74, $63, $7e, $8c, $80
ELIF _JP

Data_02_6367_JP:
	db $63, $75, $63, $7f, $63, $89, $63, $93, $63, $9d, $63, $a7, $63, $b1, $8c, $80
ENDC
	db $fd, $8d, $83, $fe, $86, $84, $a4, $ff, $81, $8f, $8e, $fd, $89, $fe, $87, $85
	db $a5, $ff, $95, $92, $8a, $fe, $88, $fd, $8b, $90, $a6, $ff, $9b, $96, $82, $fd
	db $fe, $9e, $91, $93, $a7, $ff, $9c, $94, $97, $9f, $fe, $fd, $a2, $98, $a8, $ff
IF _US
	db $a3, $a0, $99, $9d, $fd, $fe, $a1, $9a, $a9, $ff, $80, $81, $82, $83, $84, $85
	db $ff

Data_02_6392:
	db $63, $a0, $64, $70, $65, $87, $66, $21, $66, $c5, $67, $73, $68, $17, $63, $b8
	db $63, $c8, $63, $e2, $63, $f7, $64, $11, $64, $21, $64, $36, $64, $50, $64, $6a
	db $26, $ff, $7f, $ff, $3c, $ff, $4c, $ff, $60, $ff, $40, $20, $ff, $00, $ff, $20
	db $4e, $ff
	db $68, $ff, $16, $ff, $4d, $ff, $63, $ff, $17, $00, $ff, $7e, $ff, $10, $48, $ff
	db $6c, $ff, $0e, $54, $ff, $60, $ff, $17, $70, $ff, $40, $ff, $10, $ff, $82, $ff
	db $00, $ff, $18, $69, $ff, $4d, $00, $26, $75, $ff, $34, $ff, $14, $84, $ff

Data_02_63f3:
	db $00, $00, $0b, $ff, $84, $ff, $00, $00, $0b, $75, $ff, $34, $00, $14, $56, $ff
	db $56, $00, $0c, $80, $ff
	db $00, $00, $16, $65, $ff, $57, $ff, $12, $ff, $80, $ff, $10, $ff, $10, $5a, $ff
	db $5a, $00, $1c, $2d, $ff
	db $75, $00, $1c, $ff, $3c, $ff, $84, $00, $2b, $78, $ff, $32, $00, $1a, $7e, $ff
	db $07, $ff, $24, $72, $ff, $39, $ff, $0d, $ff, $84, $ff, $6e, $ff, $17, $9a, $00
	db $6e, $ff, $17, $82, $00, $1a, $ff, $14, $82, $00, $14, $ff, $1a, $68, $00, $4e
	db $ff, $14, $ff, $3c, $00, $6c, $ff, $2b, $09, $00, $87, $ff, $20, $4e, $00, $6c
	db $ff, $30, $7f, $ff, $10, $00, $32, $7d, $ff, $1b, $00, $3c, $ff, $00, $00, $00
	db $ff, $ff, $ff, $64, $88, $64, $a2, $64, $c6, $64, $f4, $64, $fa, $65, $14, $65
	db $51, $65, $75, $65, $80, $00, $00, $00, $ff
	db $ff, $ff, $2a, $ff, $93, $00, $55, $2c, $00, $79, $00, $17, $2c, $ff, $79, $00
	db $17, $3a, $00, $74, $00, $09, $82, $00, $00, $00, $0a, $ff, $1a, $00, $82, $00
	db $0a, $68, $00, $4e, $00, $14, $0e, $ff
	db $7e, $00, $12, $84, $ff, $84, $00, $17, $78, $ff, $28, $00, $20, $87, $ff, $05
	db $00, $33, $72, $ff, $3c, $ff, $2b, $ff, $6c, $ff, $48, $ff, $15, $46, $ff, $70
	db $ff, $12, $68, $ff, $40, $ff, $20, $78, $ff, $1e, $ff, $33, $38, $00, $70, $ff
	db $12, $68, $00, $4e, $ff
	db $14, $79, $00, $37, $ff, $17, $39, $00, $72, $ff, $0d, $0e, $ff, $7e, $ff, $12
	db $ff, $7c, $ff, $0c, $ff, $40, $ff, $78, $ff, $20, $00, $20, $77, $ff, $31, $00
	db $25, $38, $ff, $70, $00, $12, $16, $00, $79, $00, $17, $78, $00, $2d, $00, $11
	db $ff, $46, $00, $69, $00, $07, $00, $00, $84, $00, $17, $62, $ff, $54, $00, $12
	db $6c, $ff, $48, $00, $0e, $30, $ff, $78, $00, $15, $68, $ff, $4e, $00, $14, $75
	db $ff, $00, $00, $58, $72, $ff, $48, $ff, $2b, $09, $ff, $7e, $ff, $1c, $80, $00
	db $80, $ff, $10, $6c, $00, $3c, $ff, $15, $82, $00, $00, $00, $0a, $ff, $82, $00
	db $00, $00, $0a, $78, $00, $30, $00, $15, $7e, $00, $23, $ff, $25, $51, $00, $6c
	db $ff, $1c, $18, $00, $7e, $ff, $2b, $0e, $ff, $7e, $ff, $12, $6c, $ff, $48, $ff
	db $0e, $ff, $20, $00, $80, $ff, $10, $77, $00, $33, $ff, $0f, $ff, $00, $00, $00
	db $ff, $ff, $00, $ff, $65, $9f, $65, $af, $65, $bf, $65, $ca, $65, $df, $65, $ef
	db $66, $04, $66, $0f, $66, $1a, $cc, $ff, $99, $ff, $0f

Data_02_659e:
	baserom $030a

Data_02_68a8:
	db $68, $b6, $68, $c8, $68, $da, $68, $ec, $68, $fe, $69, $10, $69, $22

LevelNamePointers:
	dwbe Name_RedWharf
	dwbe Name_SeabedShanty
	dwbe Name_WrinklyRefuge
	dwbe Name_FordKnocks
	dwbe Name_TotalRekoil
	dwbe Name_SheepyShop
	dwbe Name_KocoChannel
	dwbe Name_LiftshaftLottery
	dwbe Name_BarbosBastion
	dwbe Name_CoralQuarrel
	dwbe Name_MinkyMischief
	dwbe Name_JettyJitters
	dwbe Name_WrinklyRefuge
	dwbe Name_BlackIceBlitz
	dwbe Name_SheepyShop
	dwbe Name_RiverbankRiot
	dwbe Name_MillerInstinct
	dwbe Name_BleakMagic
	dwbe Name_RocketeerRally
	dwbe Name_VertigoVerge
	dwbe Name_PolarPitfalls
	dwbe Name_SheepyShop
	dwbe Name_SurfaceTension
	dwbe Name_WrinklyRefuge
	dwbe Name_TundraBlunda
	dwbe Name_RedwoodRampage
	dwbe Name_ArichAttack
	dwbe Name_JungleJeopardy
	dwbe Name_FootlooseFalls
	dwbe Name_DeepReefGrief
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_KarbineKaos
	dwbe Name_SimianShimmy
	dwbe Name_RockfaceChase
	dwbe Name_KrazyKaos
	dwbe Name_TropicalTightropes
	dwbe Name_ClifftopCritters
	dwbe Name_RicketyRapids
	dwbe Name_BazukaBombard
	dwbe Name_SheepyShop
	dwbe Name_WrinklyRefuge
	dwbe Name_UglyDucting
	dwbe Name_StalagmiteFrights
	dwbe Name_KRoolDuel
	dwbe Name_WhiplashDash
	dwbe Name_KuchukaKarnage
	dwbe Name_HauntedHollows
	dwbe Name_RainforestRumble
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_BarrelBoulevard
	dwbe Name_GhoulishGrotto
	dwbe Name_KRoolsLastStand
	dwbe Name_CapeCodswallop
	dwbe Name_PrimatePlains
	dwbe Name_BlackforestPlateau
	dwbe Name_GreatApeLakes
	dwbe Name_TinCanValley
	dwbe Name_TheLostWorld

Name_SheepyShop:
	db "  SHEEPY", $ff
	db "   SHOP", $ff

Name_WrinklyRefuge:
	db "  WRINKLY", $ff
	db "  REFUGE", $ff

Name_RedWharf:
	db $20, $20, $20, $20, $52, $45, $44, $ff
	db "   WHARF", $ff

Name_SeabedShanty:
	db "  SEABED", $ff
	db "  SHANTY", $ff

Name_FordKnocks:
	db "   FORD", $ff
	db "  KNOCKS", $ff

Name_TotalRekoil:
	db "  TOTAL", $ff
	db "  REKOIL", $ff

Name_KocoChannel:
	db "   KOCO", $ff
	db "  CHANNEL", $ff

Name_LiftshaftLottery:
	db " LIFTSHAFT", $ff
	db "  LOTTERY", $ff

Name_BarbosBastion:
	db "  BARBOS", $ff
	db "  BASTION", $ff

Name_CoralQuarrel:
	db "   CORAL", $ff
	db "  QUARREL", $ff

Name_MinkyMischief:
	db "   MINKY", $ff
	db " MISCHIEF", $ff

Name_JettyJitters:
	db "   JETTY", $ff
	db "  JITTERS", $ff

Name_BlackIceBlitz:
	db " BLACK ICE", $ff
	db $20, $20

Data_02_6a17:
	db " BLITZ", $ff

Name_RiverbankRiot:
	db " RIVERBANK", $ff
	db "   RIOT", $ff

Name_MillerInstinct:
	db "  MILLER", $ff
	db " INSTINCT", $ff

Name_BleakMagic:
	db "   BLEAK", $ff
	db "   MAGIC", $ff

Name_RocketeerRally:
	db " ROCKETEER", $ff
	db "   RALLY", $ff

Name_VertigoVerge:
	db "  VERTIGO"

Data_02_6a73:
	db $ff, "   VERGE", $ff

Name_PolarPitfalls:
	db "   POLAR", $ff
	db " PITFALLS", $ff

Name_SurfaceTension:
	db "  SURFACE", $ff
	db "  TENSION", $ff

Name_TundraBlunda:
	db "  TUNDRA", $ff
	db "  BLUNDA", $ff

Name_RedwoodRampage:
	db "  REDWOOD", $ff
	db "  RAMPAGE", $ff

Name_ArichAttack:
	db "   ARICH", $ff
	db "  ATTACK", $ff

Name_JungleJeopardy:
	db "  JUNGLE", $ff
	db " JEOPARDY", $ff

Name_FootlooseFalls:
	db " FOOTLOOSE", $ff
	db "   FALLS", $ff

Name_DeepReefGrief:
	db " DEEP REEF", $ff
	db "   GRIEF", $ff

Name_KarbineKaos:
	db "  KARBINE", $ff
	db "   KAOS", $ff

Name_SimianShimmy:
	db "  SIMIAN", $ff
	db "  SHIMMY", $ff

Name_RockfaceChase:
	db " ROCKFACE", $ff
	db "   CHASE", $ff

Name_KrazyKaos:
	db "  KRAZY", $ff
	db "   KAOS", $ff

Name_TropicalTightropes:
	db " TROPICAL", $ff
	db "TIGHTROPES", $ff

Name_ClifftopCritters:
	db " CLIFFTOP", $ff
	db " CRITTERS", $ff

Name_RicketyRapids:
	db "  RICKETY", $ff
	db "  RAPIDS", $ff

Name_BazukaBombard:
	db "  BAZUKA", $ff
	db " BOMBARD", $ff

Name_UglyDucting:
	db "   UGLY", $ff
	db " DUCTING", $ff

Name_StalagmiteFrights:
	db "STALAGMITE", $ff
	db "  FRIGHTS", $ff

Name_KRoolDuel:
	db "  K ROOL", $ff
	db "   DUEL", $ff

Name_WhiplashDash:
	db " WHIPLASH", $ff
	db "   DASH", $ff

Name_KuchukaKarnage:
	db "  KUCHUKA", $ff
	db "  KARNAGE", $ff

Name_HauntedHollows:
	db "  HAUNTED", $ff
	db "  HOLLOWS", $ff

Name_RainforestRumble:
	db "RAINFOREST", $ff
	db "  RUMBLE", $ff

Name_BarrelBoulevard:
	db "  BARREL", $ff
	db " BOULEVARD", $ff

Name_GhoulishGrotto:
	db " GHOULISH", $ff
	db "  GROTTO", $ff

Name_KRoolsLastStand:
	db " K ROOLS", $ff
	db "LAST STAND", $ff

Name_CapeCodswallop:
	db "   CAPE", $ff
	db "CODSWALLOP", $ff

Name_PrimatePlains:
	db "  PRIMATE", $ff
	db "  PLAINS", $ff

Name_BlackforestPlateau:
	db "BLACKFOREST", $ff
	db "  PLATEAU", $ff

Name_GreatApeLakes:
	db " GREAT APE", $ff
	db "   LAKES", $ff

Name_TinCanValley:
	db "  TIN CAN", $ff
	db "  VALLEY", $ff

Name_TheLostWorld:
	db "  THE LOST", $ff
	db "   WORLD", $ff
ELIF _REVA
	db $a3, $a0, $99, $9d, $fd, $fe, $a1, $9a, $a9, $ff, $80, $81, $82, $83, $84

Data_02_6390_RevA:
	db $85, $ff

Data_02_6392:
	db $63, $a0, $64, $70, $65, $87, $66, $21, $66, $c5, $67, $73, $68, $17, $63, $b8
	db $63, $c8, $63, $e2, $63, $f7, $64, $11, $64, $21, $64, $36, $64, $50, $64, $6a
	db $26, $ff, $7f, $ff, $3c, $ff, $4c, $ff, $60, $ff, $40, $20, $ff, $00, $ff, $20
	db $4e, $ff
	db $68, $ff, $16, $ff, $4d, $ff, $63, $ff, $17, $00, $ff, $7e, $ff, $10, $48, $ff
	db $6c, $ff, $0e, $54, $ff, $60, $ff, $17, $70, $ff, $40, $ff, $10, $ff, $82, $ff
	db $00, $ff, $18, $69, $ff, $4d, $00, $26, $75, $ff, $34, $ff, $14, $84, $ff, $00
	db $00, $0b, $ff, $84, $ff, $00, $00, $0b, $75, $ff, $34, $00, $14, $56, $ff, $56
	db $00, $0c, $80, $ff, $00, $00, $16, $65, $ff, $57, $ff, $12, $ff, $80, $ff, $10
	db $ff, $10, $5a, $ff, $5a, $00, $1c, $2d, $ff, $75, $00, $1c, $ff, $3c, $ff, $84
	db $00, $2b, $78, $ff, $32, $00, $1a, $7e, $ff, $07, $ff, $24, $72, $ff, $39, $ff
	db $0d, $ff, $84, $ff, $6e, $ff, $17, $9a, $00, $6e, $ff, $17, $82, $00, $1a, $ff
	db $14, $82, $00, $14, $ff, $1a, $68, $00, $4e, $ff, $14, $ff, $3c, $00, $6c, $ff
	db $2b, $09, $00, $87, $ff, $20, $4e, $00, $6c, $ff, $30, $7f, $ff, $10, $00, $32
	db $7d, $ff, $1b, $00, $3c, $ff, $00, $00, $00, $ff, $ff, $ff, $64, $88, $64, $a2
	db $64, $c6, $64, $f4, $64, $fa, $65, $14, $65, $51, $65, $75, $65, $80, $00, $00
	db $00, $ff, $ff, $ff, $2a, $ff, $93, $00, $55, $2c, $00, $79, $00, $17, $2c, $ff
	db $79, $00, $17, $3a, $00, $74, $00, $09, $82, $00, $00, $00, $0a, $ff, $1a, $00
	db $82, $00, $0a, $68, $00, $4e, $00, $14, $0e, $ff
	db $7e, $00, $12, $84, $ff, $84, $00, $17, $78, $ff, $28, $00, $20, $87, $ff, $05
	db $00, $33, $72, $ff, $3c, $ff, $2b, $ff, $6c, $ff, $48, $ff, $15, $46, $ff, $70
	db $ff, $12, $68, $ff, $40, $ff, $20, $78, $ff, $1e, $ff, $33, $38, $00, $70, $ff
	db $12, $68, $00, $4e, $ff
	db $14, $79, $00, $37, $ff, $17, $39, $00, $72, $ff, $0d, $0e, $ff, $7e, $ff, $12
	db $ff, $7c, $ff, $0c, $ff, $40, $ff, $78, $ff, $20, $00, $20, $77, $ff, $31, $00
	db $25, $38, $ff, $70, $00, $12, $16, $00, $79, $00, $17, $78, $00, $2d, $00, $11
	db $ff, $46, $00, $69, $00, $07, $00, $00, $84, $00, $17, $62, $ff, $54, $00, $12
	db $6c, $ff, $48, $00, $0e, $30, $ff, $78, $00, $15, $68, $ff, $4e, $00, $14, $75
	db $ff, $00, $00, $58, $72, $ff, $48, $ff

Data_02_659e:
	baserom $036d

Data_02_68a8:
	db $68, $b6, $68, $c8, $68, $da, $68, $ec, $68, $fe, $69, $10, $69, $22

LevelNamePointers:
	dwbe Name_RedWharf
	dwbe Name_SeabedShanty
	dwbe Name_WrinklyRefuge
	dwbe Name_FordKnocks
	dwbe Name_TotalRekoil
	dwbe Name_SheepyShop
	dwbe Name_KocoChannel
	dwbe Name_LiftshaftLottery
	dwbe Name_BarbosBastion
	dwbe Name_CoralQuarrel
	dwbe Name_MinkyMischief
	dwbe Name_JettyJitters
	dwbe Name_WrinklyRefuge
	dwbe Name_BlackIceBlitz
	dwbe Name_SheepyShop
	dwbe Name_RiverbankRiot
	dwbe Name_MillerInstinct
	dwbe Name_BleakMagic
	dwbe Name_RocketeerRally
	dwbe Name_VertigoVerge_2
	dwbe Name_PolarPitfalls
	dwbe Name_SheepyShop
	dwbe Name_SurfaceTension
	dwbe Name_WrinklyRefuge
	dwbe Name_TundraBlunda
	dwbe Name_RedwoodRampage
	dwbe Name_ArichAttack
	dwbe Name_JungleJeopardy
	dwbe Name_FootlooseFalls
	dwbe Name_DeepReefGrief
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_KarbineKaos
	dwbe Name_SimianShimmy
	dwbe Name_RockfaceChase
	dwbe Name_KrazyKaos
	dwbe Name_TropicalTightropes
	dwbe Name_ClifftopCritters
	dwbe Name_RicketyRapids
	dwbe Name_BazukaBombard
	dwbe Name_SheepyShop
	dwbe Name_WrinklyRefuge
	dwbe Name_UglyDucting
	dwbe Name_StalagmiteFrights
	dwbe Name_KRoolDuel
	dwbe Name_WhiplashDash
	dwbe Name_KuchukaKarnage
	dwbe Name_HauntedHollows
	dwbe Name_RainforestRumble
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_BarrelBoulevard
	dwbe Name_GhoulishGrotto
	dwbe Name_KRoolsLastStand
	dwbe Name_CapeCodswallop
	dwbe Name_PrimatePlains
	dwbe Name_BlackforestPlateau
	dwbe Name_GreatApeLakes
	dwbe Name_TinCanValley
	dwbe Name_TheLostWorld

Name_SheepyShop:
	db "  SHEEPY", $ff
	db "   SHOP", $ff

Name_WrinklyRefuge:
	db "  WRINKLY", $ff
	db "  REFUGE", $ff

Name_RedWharf:
	db $20, $20, $20, $20, $52, $45, $44, $ff
	db "   WHARF", $ff

Name_SeabedShanty:
	db "  SEABED", $ff
	db "  SHANTY", $ff

Name_FordKnocks:
	db "   FORD", $ff
	db "  KNOCKS", $ff

Name_TotalRekoil:
	db "  TOTAL", $ff
	db "  REKOIL", $ff

Name_KocoChannel:
	db "   KOCO", $ff
	db "  CHANNEL", $ff

Name_LiftshaftLottery:
	db " LIFTSHAFT", $ff
	db $20

Data_02_69b5_RevA:
	db " LOTTERY", $ff

Name_BarbosBastion:
	db "  BARBOS", $ff
	db "  BASTION", $ff

Name_CoralQuarrel:
	db "   CORAL", $ff
	db "  QUARREL", $ff

Name_MinkyMischief:
	db "   MINKY", $ff
	db " MISCHIEF", $ff

Name_JettyJitters:
	db "   JETTY", $ff
	db "  JITTERS", $ff

Name_BlackIceBlitz:
	db " BLACK ICE", $ff
	db "   BLITZ", $ff

Name_RiverbankRiot:
	db " RIVERBANK", $ff
	db "   RIOT", $ff

Name_MillerInstinct:
	db "  MILLER", $ff
	db " INSTINCT", $ff

Name_BleakMagic:
	db "   BLEAK", $ff
	db "   MAGIC", $ff

Name_RocketeerRally:
	db " ROCKETEER", $ff
	db "   RALLY", $ff

Name_VertigoVerge_2:
	db "  VERTIGO", $ff
	db $20

Data_02_6a75_RevA:
	db "  VERGE", $ff

Name_PolarPitfalls:
	db "   POLAR", $ff
	db " PITFALLS", $ff

Name_SurfaceTension:
	db "  SURFACE", $ff
	db "  TENSION", $ff

Name_TundraBlunda:
	db "  TUNDRA", $ff
	db "  BLUNDA", $ff

Name_RedwoodRampage:
	db "  REDWOOD", $ff
	db "  RAMPAGE", $ff

Name_ArichAttack:
	db "   ARICH", $ff
	db "  ATTACK", $ff

Name_JungleJeopardy:
	db "  JUNGLE", $ff
	db " JEOPARDY", $ff

Name_FootlooseFalls:
	db " FOOTLOOSE", $ff
	db "   FALLS", $ff

Name_DeepReefGrief:
	db " DEEP REEF", $ff
	db "   GRIEF", $ff

Name_KarbineKaos:
	db "  KARBINE", $ff
	db "   KAOS", $ff

Name_SimianShimmy:
	db "  SIMIAN", $ff
	db "  SHIMMY", $ff

Name_RockfaceChase:
	db " ROCKFACE", $ff
	db "   CHASE", $ff

Name_KrazyKaos:
	db "  KRAZY", $ff
	db "   KAOS", $ff

Name_TropicalTightropes:
	db " TROPICAL", $ff
	db "TIGHTROPES", $ff

Name_ClifftopCritters:
	db " CLIFFTOP", $ff
	db " CRITTERS", $ff

Name_RicketyRapids:
	db "  RICKETY", $ff
	db "  RAPIDS", $ff

Name_BazukaBombard:
	db "  BAZUKA", $ff
	db " BOMBARD", $ff

Name_UglyDucting:
	db "   UGLY", $ff
	db " DUCTING", $ff

Name_StalagmiteFrights:
	db "STALAGMITE", $ff
	db "  FRIGHTS", $ff

Name_KRoolDuel:
	db "  K ROOL", $ff
	db "   DUEL", $ff

Name_WhiplashDash:
	db " WHIPLASH", $ff
	db "   DASH", $ff

Name_KuchukaKarnage:
	db "  KUCHUKA", $ff
	db "  KARNAGE", $ff

Name_HauntedHollows:
	db "  HAUNTED", $ff
	db "  HOLLOWS", $ff

Name_RainforestRumble:
	db "RAINFOREST", $ff
	db "  RUMBLE", $ff

Name_BarrelBoulevard:
	db "  BARREL", $ff
	db " BOULEVARD", $ff

Name_GhoulishGrotto:
	db " GHOULISH", $ff
	db "  GROTTO", $ff

Name_KRoolsLastStand:
	db " K ROOLS", $ff
	db "LAST STAND", $ff

Name_CapeCodswallop:
	db "   CAPE", $ff
	db "CODSWALLOP", $ff

Name_PrimatePlains:
	db "  PRIMATE", $ff
	db "  PLAINS", $ff

Name_BlackforestPlateau:
	db "BLACKFOREST", $ff
	db "  PLATEAU", $ff

Name_GreatApeLakes:
	db " GREAT APE", $ff
	db "   LAKES", $ff

Name_TinCanValley:
	db "  TIN CAN", $ff
	db "  VALLEY", $ff

Name_TheLostWorld:
	db "  THE LOST", $ff
	db "   WORLD", $ff
ELIF _PROTO
	db $a3, $a0, $99, $9d, $fd, $fe, $a1, $9a, $a9, $ff, $80, $81, $82, $83, $84, $85
	db $ff

Data_02_637c_Proto:
	db $63, $8a, $64, $5a, $65, $71, $66, $0b, $66, $af, $67, $5d, $68, $01, $63, $a2
	db $63, $b2, $63, $cc, $63, $e1, $63, $fb, $64, $0b, $64, $20, $64, $3a, $64, $54
	db $26, $ff, $7f, $ff, $3c, $ff, $4c, $ff, $60, $ff, $40, $20, $ff, $00, $ff, $20
	db $4e, $ff
	db $68, $ff, $16, $ff, $4d, $ff, $63, $ff, $17, $00, $ff, $7e, $ff, $10, $48, $ff
	db $6c, $ff, $0e, $54, $ff, $60, $ff, $17, $70, $ff, $40, $ff, $10, $ff, $82, $ff
	db $00, $ff, $18, $69, $ff, $4d, $00, $26, $75, $ff, $34, $ff, $14, $84, $ff, $00
	db $00, $0b, $ff, $84, $ff, $00, $00, $0b, $75, $ff, $34, $00, $14, $56, $ff, $56
	db $00, $0c, $80, $ff, $00

Data_02_63f3_Proto:
	db $00, $16, $65, $ff, $57, $ff, $12, $ff, $80, $ff, $10, $ff, $10, $5a, $ff, $5a
	db $00, $1c, $2d, $ff, $75, $00, $1c, $ff, $3c, $ff, $84, $00, $2b, $78, $ff, $32
	db $00, $1a, $7e, $ff, $07, $ff, $24, $72, $ff, $39, $ff, $0d, $ff, $84, $ff, $6e
	db $ff, $17, $9a, $00, $6e, $ff, $17, $82, $00, $1a, $ff, $14, $82, $00, $14, $ff
	db $1a, $68, $00, $4e, $ff
	db $14, $ff, $3c, $00, $6c, $ff, $2b, $09, $00, $87, $ff, $20, $4e, $00, $6c, $ff
	db $30, $7f, $ff, $10, $00, $32, $7d, $ff, $1b, $00, $3c, $ff, $00, $00, $00, $ff
	db $ff, $ff, $64, $72, $64, $8c, $64, $b0, $64, $de, $64, $e4, $64, $fe, $65, $3b
	db $65, $5f, $65, $6a, $00, $00, $00, $ff, $ff, $ff, $2a, $ff, $93, $00, $55, $2c
	db $00, $79, $00, $17, $2c, $ff, $79, $00, $17, $3a, $00, $74, $00, $09, $82, $00
	db $00, $00, $0a, $ff, $1a, $00, $82, $00, $0a, $68, $00, $4e, $00, $14, $0e, $ff
	db $7e, $00, $12, $84, $ff, $84, $00, $17, $78, $ff, $28, $00, $20, $87, $ff, $05
	db $00, $33, $72, $ff, $3c, $ff, $2b, $ff, $6c, $ff, $48, $ff, $15, $46, $ff, $70
	db $ff, $12, $68, $ff, $40, $ff, $20, $78, $ff, $1e, $ff, $33, $38, $00, $70, $ff
	db $12, $68, $00, $4e, $ff
	db $14, $79, $00, $37, $ff, $17, $39, $00, $72, $ff, $0d, $0e, $ff, $7e, $ff, $12
	db $ff, $7c, $ff, $0c, $ff, $40, $ff, $78, $ff, $20, $00, $20, $77, $ff, $31, $00
	db $25, $38, $ff, $70, $00, $12, $16, $00, $79, $00, $17, $78, $00, $2d, $00, $11
	db $ff, $46, $00, $69, $00, $07, $00, $00, $84, $00, $17, $62, $ff, $54, $00, $12
	db $6c, $ff, $48, $00, $0e, $30, $ff, $78, $00, $15, $68, $ff, $4e, $00, $14, $75
	db $ff, $00, $00, $58, $72, $ff, $48, $ff, $2b, $09, $ff, $7e, $ff, $1c, $80, $00
	db $80, $ff, $10, $6c, $00, $3c, $ff, $15, $82, $00, $00, $00, $0a, $ff, $82, $00
	db $00, $00, $0a, $78, $00, $30, $00, $15, $7e, $00, $23, $ff, $25, $51, $00, $6c
	db $ff, $1c, $18, $00, $7e, $ff, $2b, $0e, $ff, $7e, $ff, $12, $6c, $ff, $48, $ff
	db $0e, $ff, $20, $00, $80, $ff, $10, $77, $00, $33, $ff, $0f, $ff, $00, $00, $00
	db $ff, $ff, $00, $ff, $65, $89, $65, $99, $65, $a9, $65, $b4, $65, $c9, $65, $d9
	db $65, $ee, $65, $f9, $66, $04, $cc, $ff, $99, $ff, $0f, $ff, $06, $ff, $82, $ff
	db $14, $07, $ff, $82, $ff, $14, $f7, $00, $1a, $ff, $14, $ff, $d8, $00, $90, $ff
	db $07

Data_02_659e:
	baserom $02f4

Data_02_6892_Proto:
	db $68, $a0, $68, $b2, $68, $c4, $68, $d6, $68, $e8, $68, $fa, $69, $0c

LevelNamePointers:
	dwbe Name_RedWharf
	dwbe Name_SeabedShanty
	dwbe Name_WrinklyRefuge
	dwbe Name_FordKnocks
	dwbe Name_TotalRekoil
	dwbe Name_SheepyShop
	dwbe Name_KocoChannel
	dwbe Name_LiftshaftLottery
	dwbe Name_BarbosBastion
	dwbe Name_CoralQuarrel
	dwbe Name_MinkyMischief
	dwbe Name_JettyJitters
	dwbe Name_WrinklyRefuge
	dwbe Name_BlackIceBlitz
	dwbe Name_SheepyShop
	dwbe Name_RiverbankRiot
	dwbe Name_MillerInstinct
	dwbe Name_BleakMagic
	dwbe Name_RocketeerRally
	dwbe Name_VertigoVerge_2
	dwbe Name_PolarPitfalls
	dwbe Name_SheepyShop
	dwbe Name_SurfaceTension
	dwbe Name_WrinklyRefuge
	dwbe Name_TundraBlunda
	dwbe Name_RedwoodRampage
	dwbe Name_ArichAttack
	dwbe Name_JungleJeopardy
	dwbe Name_FootlooseFalls
	dwbe Name_DeepReefGrief
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_KarbineKaos
	dwbe Name_SimianShimmy
	dwbe Name_RockfaceChase
	dwbe Name_KrazyKaos
	dwbe Name_TropicalTightropes
	dwbe Name_ClifftopCritters
	dwbe Name_RicketyRapids
	dwbe Name_BazukaBombard
	dwbe Name_SheepyShop
	dwbe Name_WrinklyRefuge
	dwbe Name_UglyDucting
	dwbe Name_StalagmiteFrights
	dwbe Name_KRoolDuel
	dwbe Name_WhiplashDash
	dwbe Name_KuchukaKarnage
	dwbe Name_HauntedHollows
	dwbe Name_RainforestRumble
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_BarrelBoulevard
	dwbe Name_GhoulishGrotto
	dwbe Name_KRoolsLastStand
	dwbe Name_CapeCodswallop
	dwbe Name_PrimatePlains
	dwbe Name_BlackforestPlateau
	dwbe Name_GreatApeLakes
	dwbe Name_TinCanValley
	dwbe Name_TheLostWorld

Name_SheepyShop:
	db "  SHEEPY", $ff
	db "   SHOP", $ff

Name_WrinklyRefuge:
	db "  WRINKLY", $ff
	db "  REFUGE", $ff

Name_RedWharf:
	db $20, $20, $20, $20, $52, $45, $44, $ff
	db "   WHARF", $ff

Name_SeabedShanty:
	db "  SEABED", $ff
	db "  SHANTY", $ff

Name_FordKnocks:
	db "   FORD", $ff
	db "  KNOCKS", $ff

Name_TotalRekoil:
	db "  TOTAL", $ff
	db "  REKOIL", $ff

Name_KocoChannel:
	db "   KOCO", $ff
	db "  CHANNEL", $ff

Name_LiftshaftLottery:
	db " LIFTSHAFT", $ff
	db "  LOTTERY", $ff

Name_BarbosBastion:
	db "  BARBOS", $ff
	db "  BASTION", $ff

Name_CoralQuarrel:
	db "   CORAL", $ff
	db "  QUARREL", $ff

Name_MinkyMischief:
	db "   MINKY", $ff
	db " MISCHIEF", $ff

Name_JettyJitters:
	db "   JETTY", $ff
	db "  JITTERS", $ff

Name_BlackIceBlitz:
	db " BLACK ICE", $ff
	db "   BLITZ", $ff

Name_RiverbankRiot:
	db " RIVERBANK", $ff
	db $20, $20, $20, $52

Data_02_6a17_Proto:
	db "IOT", $ff

Name_MillerInstinct:
	db "  MILLER", $ff
	db " INSTINCT", $ff

Name_BleakMagic:
	db "   BLEAK", $ff
	db "   MAGIC", $ff

Name_RocketeerRally:
	db " ROCKETEER", $ff
	db "   RALLY", $ff

Name_VertigoVerge_2:
	db "  VERTIGO", $ff
	db "   VERGE", $ff

Name_PolarPitfalls:
	db "   POLAR", $ff
	db " PI"

Data_02_6a73_Proto:
	db "TFALLS", $ff

Name_SurfaceTension:
	db "  SURFACE", $ff
	db "  TENSION", $ff

Name_TundraBlunda:
	db "  TUNDRA", $ff
	db "  BLUNDA", $ff

Name_RedwoodRampage:
	db "  REDWOOD", $ff
	db "  RAMPAGE", $ff

Name_ArichAttack:
	db "   ARICH", $ff
	db "  ATTACK", $ff

Name_JungleJeopardy:
	db "  JUNGLE", $ff
	db " JEOPARDY", $ff

Name_FootlooseFalls:
	db " FOOTLOOSE", $ff
	db "   FALLS", $ff

Name_DeepReefGrief:
	db " DEEP REEF", $ff
	db "   GRIEF", $ff

Name_KarbineKaos:
	db "  KARBINE", $ff
	db "   KAOS", $ff

Name_SimianShimmy:
	db "  SIMIAN", $ff
	db "  SHIMMY", $ff

Name_RockfaceChase:
	db " ROCKFACE", $ff
	db "   CHASE", $ff

Name_KrazyKaos:
	db "  KRAZY", $ff
	db "   KAOS", $ff

Name_TropicalTightropes:
	db " TROPICAL", $ff
	db "TIGHTROPES", $ff

Name_ClifftopCritters:
	db " CLIFFTOP", $ff
	db " CRITTERS", $ff

Name_RicketyRapids:
	db "  RICKETY", $ff
	db "  RAPIDS", $ff

Name_BazukaBombard:
	db "  BAZUKA", $ff
	db " BOMBARD", $ff

Name_UglyDucting:
	db "   UGLY", $ff
	db " DUCTING", $ff

Name_StalagmiteFrights:
	db "STALAGMITE", $ff
	db "  FRIGHTS", $ff

Name_KRoolDuel:
	db "  K ROOL", $ff
	db "   DUEL", $ff

Name_WhiplashDash:
	db " WHIPLASH", $ff
	db "   DASH", $ff

Name_KuchukaKarnage:
	db "  KUCHUKA", $ff
	db "  KARNAGE", $ff

Name_HauntedHollows:
	db "  HAUNTED", $ff
	db "  HOLLOWS", $ff

Name_RainforestRumble:
	db "RAINFOREST", $ff
	db "  RUMBLE", $ff

Name_BarrelBoulevard:
	db "  BARREL", $ff
	db " BOULEVARD", $ff

Name_GhoulishGrotto:
	db " GHOULISH", $ff
	db "  GROTTO", $ff

Name_KRoolsLastStand:
	db " K ROOLS", $ff
	db "LAST STAND", $ff

Name_CapeCodswallop:
	db "   CAPE", $ff
	db "CODSWALLOP", $ff

Name_PrimatePlains:
	db "  PRIMATE", $ff
	db "  PLAINS", $ff

Name_BlackforestPlateau:
	db "BLACKFOREST", $ff
	db "  PLATEAU", $ff

Name_GreatApeLakes:
	db " GREAT APE", $ff
	db "   LAKES", $ff

Name_TinCanValley:
	db "  TIN CAN", $ff
	db "  VALLEY", $ff

Name_TheLostWorld:
	db "  THE LOST", $ff
	db "   WORLD", $ff
ELIF _JPPROTO
	db $a3, $a0, $99, $9d, $fd, $fe, $a1, $9a, $a9, $ff, $80, $81, $82, $83, $84, $85
	db $ff

Data_02_6385_JPProto:
	db $63, $93, $64, $63, $65, $7a, $66, $14, $66, $b8, $67, $66, $68, $0a, $63, $ab

Data_02_6395_JPProto:
	db $63, $bb, $63, $d5, $63, $ea, $64, $04, $64, $14, $64, $29, $64, $43, $64, $5d
	db $26, $ff, $7f, $ff, $3c, $ff, $4c, $ff, $60, $ff, $40, $20, $ff, $00, $ff, $20
	db $4e, $ff
	db $68, $ff, $16, $ff, $4d, $ff, $63, $ff, $17, $00, $ff, $7e, $ff, $10, $48, $ff
	db $6c, $ff, $0e, $54, $ff, $60, $ff, $17, $70, $ff, $40, $ff, $10, $ff, $82, $ff
	db $00, $ff, $18, $69, $ff, $4d, $00, $26, $75, $ff, $34, $ff, $14, $84, $ff, $00
	db $00, $0b, $ff, $84, $ff, $00, $00, $0b, $75, $ff, $34, $00, $14, $56, $ff, $56
	db $00, $0c, $80, $ff, $00, $00, $16, $65, $ff, $57, $ff, $12, $ff, $80, $ff, $10
	db $ff, $10, $5a, $ff, $5a, $00, $1c, $2d, $ff, $75, $00, $1c, $ff, $3c, $ff, $84
	db $00, $2b, $78, $ff, $32, $00, $1a, $7e, $ff, $07, $ff, $24, $72, $ff, $39, $ff
	db $0d, $ff, $84, $ff, $6e, $ff, $17, $9a, $00, $6e, $ff, $17, $82, $00, $1a, $ff
	db $14, $82, $00, $14, $ff, $1a, $68, $00, $4e, $ff, $14, $ff, $3c, $00, $6c, $ff
	db $2b, $09, $00, $87, $ff, $20, $4e, $00, $6c, $ff, $30, $7f, $ff, $10, $00, $32
	db $7d, $ff, $1b, $00, $3c, $ff, $00, $00, $00, $ff, $ff, $ff, $64, $7b, $64, $95
	db $64, $b9, $64, $e7, $64, $ed, $65, $07, $65, $44, $65, $68, $65, $73, $00, $00
	db $00, $ff, $ff, $ff, $2a, $ff, $93, $00, $55, $2c, $00, $79, $00, $17, $2c, $ff
	db $79, $00, $17, $3a, $00, $74, $00, $09, $82, $00, $00, $00, $0a, $ff, $1a, $00
	db $82, $00, $0a, $68, $00, $4e, $00, $14, $0e, $ff
	db $7e, $00, $12, $84, $ff, $84, $00, $17, $78, $ff, $28, $00, $20, $87, $ff, $05
	db $00, $33, $72, $ff, $3c, $ff, $2b, $ff, $6c, $ff, $48, $ff, $15, $46, $ff, $70
	db $ff, $12, $68, $ff, $40, $ff, $20, $78, $ff, $1e, $ff, $33, $38, $00, $70, $ff
	db $12, $68, $00, $4e, $ff
	db $14, $79, $00, $37, $ff, $17, $39, $00, $72, $ff, $0d, $0e, $ff, $7e, $ff, $12
	db $ff, $7c, $ff, $0c, $ff, $40, $ff, $78, $ff, $20, $00, $20, $77, $ff, $31, $00
	db $25, $38, $ff, $70, $00, $12, $16, $00, $79, $00, $17, $78, $00, $2d, $00, $11
	db $ff, $46, $00, $69, $00, $07, $00, $00, $84, $00, $17, $62, $ff, $54, $00, $12
	db $6c, $ff, $48, $00, $0e, $30, $ff, $78, $00, $15, $68, $ff, $4e, $00, $14, $75
	db $ff, $00, $00, $58, $72, $ff, $48, $ff, $2b, $09, $ff, $7e, $ff, $1c, $80, $00
	db $80, $ff, $10, $6c, $00, $3c, $ff, $15, $82, $00

Data_02_659e:
	baserom $035b

Data_02_689b_JPProto:
	db $68, $a9, $68, $bb, $68, $cd, $68, $df, $68, $f1, $69, $03, $69, $15, $58, $2b
	db $58, $3c, $58, $15, $58, $4b, $58, $5e, $58, $04, $58, $70, $58, $7e, $58, $8f
	db $58, $ac, $58, $b9, $58, $ce, $58, $15, $58, $df, $58, $04, $58, $fa, $59, $0d
	db $59, $28, $59, $43, $59, $56, $59, $6b, $58, $04, $59, $80, $58, $15, $59, $95
	db $59, $a6, $59, $bf, $59, $d4, $59, $e9, $59, $fc, $58, $15, $58, $04, $5a, $09
	db $5a, $26, $5a, $3b, $5a, $54, $5a, $71, $5a, $8a, $5a, $a5, $5a, $ba, $58, $04
	db $58, $15, $5a, $cd, $5a, $e4, $5a, $fb, $5b, $12, $5b, $25, $5b, $3e, $5b, $5b
	db $58, $15, $58, $04, $5b, $6e, $5b, $7e, $5b, $91, $5b, $b0, $5b, $c7, $5b, $dc
	db $5b, $ef, $5c, $02, $5c, $15
ELIF _JP
	db $a3, $a0, $99, $9d, $fd, $fe, $a1, $9a, $a9, $ff, $80, $81, $82, $83, $84, $85
	db $ff

Data_02_659e:
	baserom $02b8

Data_02_6670_JP:
	baserom $025e

Data_02_68ce_JP:
	db $68, $dc, $68, $ee, $69, $00, $69, $12, $69, $24, $69, $36, $69, $48, $58, $2b
	db $58, $3c, $58, $15, $58, $4b, $58, $5e, $58, $04, $58, $70, $58, $7e, $58, $8f
	db $58, $ac, $58, $b9, $58, $ce, $58, $15, $58, $df, $58, $04, $58, $fa, $59, $0d
	db $59, $28, $59, $43, $59, $56, $59, $6b, $58, $04, $59, $80, $58, $15, $59, $95
	db $59, $a6, $59, $bf, $59, $d4, $59, $e9, $59, $fc, $58, $15, $58, $04, $5a, $09
	db $5a, $26, $5a, $3b, $5a, $54, $5a, $71, $5a, $8a, $5a, $a5, $5a, $ba, $58, $04
	db $58, $15, $5a, $cd, $5a, $e4, $5a, $fb, $5b, $12, $5b, $25, $5b, $3e, $5b, $5b
	db $58, $15, $58, $04, $5b, $6e, $5b, $7e, $5b, $91, $5b, $b0, $5b, $c7, $5b, $dc
	db $5b, $ef, $5c, $02, $5c, $15
ENDC

Func_02_6ce3:
	xor a, a
	ldh [hFFFC], a
IF _US || _REVA
	ld bc, Data_02_7b7c
	jr .l6cf0
.l6ceb:
	ld bc, Data_02_7b87
ELIF _PROTO
	ld bc, Data_02_7b6b_Proto
	jr .l6cf0
.l6ceb:
	ld bc, Data_02_7b76_Proto
ELIF _JPPROTO
	ld bc, Data_02_7198_JPProto
	jr .l692e_jpproto
.l6ceb:
	ld bc, Data_02_71a3_JPProto
ELIF _JP
	ld bc, Data_02_7209_JP
	jr .l692e_jpproto
.l6ceb:
	ld bc, Data_02_7214_JP
ENDC
	ld a, $01
IF _ENGLISH
.l6cf0:
	ld [wDE81], a
ELIF _JPPROTO
.l692e_jpproto:
	ld [wDE81], a
	ld a, $32
	ld [wC5C8], a
	xor a, a
.l6cf0:
	ld [wC5C0_JPProto], a
ELIF _JP
.l692e_jpproto:
	ld [wDE81], a
	ld a, $32
	ld [wC5C8], a
	xor a, a
.l6cf0:
	ld [wC5C0_JP], a
ENDC
	ld hl, wDF8B
	ld [hl], b
	inc hl
	ld [hl], c
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wDF7A], a
	ld [wDF70], a
	ld [wDF65], a
	inc a
	ld [wC5B9], a
	ld [wDF80], a
	ld a, $b4
	ld [wDF82], a
	call Func_02_6df7
	ld a, $07
	ldh [rWX], a
	ld a, $80
	ldh [rWY], a
	ld d, $04
	ld hl, $9a40
	call Func_00_397b
	ld de, $9000
IF _US
	ld hl, Data_02_6a73
ELIF _REVA
	ld hl, Data_02_6a75_RevA
ELIF _PROTO
	ld hl, Data_02_6a73_Proto
ELIF _JAPANESE
	ld hl, $6bf3
ENDC
	ld a, $1c
	call Func_00_3a55
	ld a, $1b
IF _US || _PROTO
	ld bc, $7e41
ELIF _REVA
	ld bc, $7e4a
ELIF _JPPROTO
	ld bc, Data_02_7e49_JPProto
ELIF _JP
	ld bc, Data_02_7e49_JP
ENDC
	ld hl, $9800
	call Func_00_3ab0
IF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, Data_02_6abb_JP
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $59bb
	call Func_00_3b9d_JP
ENDC
	ld a, $c2
	ld [wDF7C], a
IF _ENGLISH
	ld hl, $8c20
	call Func_00_3724
	ld hl, $8dc0
	call Func_00_3743
	ld hl, $8e60
	call Func_00_3754
ENDC
	call hFF80
	call Func_00_0636
	ld a, $1c
	call Func_00_39e7
	ld a, $98
	ldh [rWY], a
	xor a, a
	ld [wDEA1], a
	ld b, $00
IF _ENGLISH
	call Func_00_0595
	call Func_00_3697
ELIF _JAPANESE
	call Func_00_0595
	call Func_00_3697
	call Func_02_6a58_JPProto
ENDC
	ld a, [wDE81]
	and a, a
	jr z, .l6d80
	ld a, $28
	ld [wDF06], a
.l6d80:
	call Func_02_7ebd
	call Func_00_340f
	call Func_00_336d
	ld bc, $0052
	ld de, $0050
	ld a, $42
	call Func_00_249f
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
.l6d9b:
	call Func_00_2231
	call Func_00_386b
	call Func_02_7e80
	ld a, [wDEA2]
	and a, $cf
	ld [wDEA2], a
	call Func_00_39d6
	call Func_00_064d
	call Func_00_1907
IF _ENGLISH
	call Func_02_6faf
ELIF _JAPANESE
	call Func_02_6c30_JPProto
	ld hl, wDF7E
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld a, [wDF7C]
	ld d, a
	ld hl, $99e0
	call Func_00_0500_JPProto
ENDC
	call Func_00_33c9
	call Func_00_0612
	ld hl, wDE9E
	inc [hl]
	ld a, [wDEB4]
	and a, a
	jr nz, .l6dcf
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l6dcf:
	ld a, [wDF70]
	and a, a
	jr z, .l6d9b
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
IF !_JP
	call Func_00_39ba
ENDC
	ld hl, rLCDC
	res 1, [hl]
IF !_JP
	xor a, a
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ld a, [wDF65]
	and a, a
	ret z
	call Func_02_7c59
	jp .l6ceb

Func_02_6df7:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wC5E8], a
	ldh [hFFE9], a
	ld [wDF69], a
	ret
IF _JPPROTO

Func_02_6a58_JPProto:
	ld bc, Data_02_6a63_JPProto
	ld hl, $8ff0
	ld d, $01
	jp Func_00_3935

Data_02_6a63_JPProto:
	db $60, $00, $70, $20, $78, $30, $7c, $38, $7c, $38, $78, $30, $70, $20, $60, $00
ELIF _JP

Func_02_6a58_JPProto:
	ld bc, Data_02_6ab2_JP
	ld hl, $8ff0
	ld d, $01
	jp Func_00_3935

Data_02_6ab2_JP:
	db $60, $00, $70, $20, $78, $30, $7c, $38, $7c

Data_02_6abb_JP:
	db $38, $78, $30, $70, $20, $60, $00
ENDC

Jump_02_6e0c:
	ld a, $01
	ld [wDE81], a
	ldh [hFFFC], a
	ld hl, wDF8B
IF _US || _REVA
	ld bc, Data_02_7ac4
ELIF _PROTO
	ld bc, Data_02_7ab3_Proto
ELIF _JPPROTO
	ld bc, Data_02_7157_JPProto
ELIF _JP
	ld bc, Data_02_71c8_JP
ENDC
	ld a, [wC5C3]
	and a, a
	jr z, .l6e27
	ld a, $8a
	ld [wDE8C], a
IF _US || _REVA
	ld bc, Data_02_7ab2
ELIF _PROTO
	ld bc, Data_02_7aa1_Proto
ELIF _JPPROTO
	ld bc, Data_02_7145_JPProto
ELIF _JP
	ld bc, Data_02_71b6_JP
ENDC
.l6e27:
	ld [hl], b
	inc hl
	ld [hl], c
IF _US || _REVA
	jr Jump_02_6e87
ELIF _PROTO
	jp Jump_02_6e87
ELIF _JAPANESE
	jr Jump_02_6aee_jpproto
ENDC

Func_02_6e2c:
	xor a, a
	ldh [hFFFC], a
	ld hl, sA315
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, b
	and a, a
	jr nz, .l6e4c
	ld a, $0a
	ld [$0000], a
	ld a, $31
	ld [hl], a
	xor a, a
	ld [$0000], a
.l6e4c:
	xor a, a
	ld [wDE81], a
IF _US || _REVA
	ld bc, Data_02_7ac8
ELIF _PROTO
	ld bc, Data_02_7ab7_Proto
ELIF _JPPROTO
	ld bc, Data_02_715b_JPProto
ELIF _JP
	ld bc, Data_02_71cc_JP
ENDC
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sA316
	add hl, de
	ld a, $0a
	ld [$0000], a
	ld a, [hl]
	and a, $01
	jr nz, .l6e7d
IF _US || _REVA
	ld bc, Data_02_7a5f
ELIF _PROTO
	ld bc, Data_02_7a4e_Proto
ELIF _JPPROTO
	ld bc, Data_02_70f2_JPProto
ELIF _JP
	ld bc, Data_02_7163_JP
ENDC
	ld de, Data_02_6fa9
	ldh a, [hFFAE]
	add a, e
	jr nc, .l6e72
	inc d
.l6e72:
	ld e, a
	ld a, [de]
	ld d, a
	ldh a, [hFFB4]
	cp a, d
	jr c, .l6e7d
IF _US || _REVA
	ld bc, Data_02_7a83
ELIF _PROTO
	ld bc, Data_02_7a72_Proto
ELIF _JPPROTO
	ld bc, Data_02_7116_JPProto
ELIF _JP
	ld bc, Data_02_7187_JP
ENDC
.l6e7d:
	xor a, a
	ld [$0000], a
	ld hl, wDF8B
	ld [hl], b
	inc hl
	ld [hl], c
IF _JPPROTO

Jump_02_6aee_jpproto:
	ld a, $32
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JPProto], a
ELIF _JP

Jump_02_6aee_jpproto:
	ld a, $32
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JP], a
ENDC

Jump_02_6e87:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ld [wDE80], a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wDF7A], a
	ld [wDF70], a
	ld [wDF65], a
	inc a
	ld [wC5B9], a
	ld [wDF80], a
	ld a, $b4
	ld [wDF82], a
	call Func_02_6df7
	ld a, $07
	ldh [rWX], a
	ld a, $80
	ldh [rWY], a
	ld d, $04
	ld hl, $9a40
	call Func_00_397b
	ld de, $9000
	ld hl, $4a76
	ld a, $1c
	call Func_00_3a55
IF _US || _PROTO
	ld a, $1c
	ld bc, $7e33
ELIF _REVA
	ld a, $1c
	ld bc, $7e35
ELIF _JPPROTO
	ld a, $14
	ld bc, Data_02_7fff
ELIF _JP
	ld a, $14
	ld bc, Data_02_7bbd_JPProto
ENDC
	ld hl, $9800
	call Func_00_3ab0
IF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, Anim_02_4c11
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $54fb
	call Func_00_3b9d_JP
ENDC
	ld a, $b4
	ld [wDF7C], a
IF _ENGLISH
	ld hl, $8b40
	call Func_00_3724
	ld hl, $8ce0
	call Func_00_3743
	ld hl, $8d80
	call Func_00_3754
ENDC
	call hFF80
	call Func_00_0636
	ld a, $05
	call Func_00_39e7
	ld a, $98
	ldh [rWY], a
	xor a, a
	ld [wDEA1], a
	ld b, $00
IF _ENGLISH
	call Func_00_0595
	call Func_00_3697
ELIF _JAPANESE
	call Func_00_0595
	call Func_00_3697
	call Func_02_6a58_JPProto
ENDC
	ld a, [wDE81]
	and a, a
	jr z, .l6f11
	ld a, $28
	ld [wDF06], a
.l6f11:
	call Func_02_7ebd
	call Func_00_340f
	call Func_00_336d
	ld bc, $0074
	ld de, $003f
	ld a, $48
	call Func_00_249f
	call Func_02_73aa
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
.l6f2f:
	call Func_00_2231
	call Func_00_386b
	call Func_02_7e80
	call Func_02_73c1
	ld a, [wDEA2]
	and a, $cf
	ld [wDEA2], a
	call Func_00_39d6
	call Func_00_064d
	call Func_00_1907
IF _ENGLISH
	call Func_02_6faf
ELIF _JAPANESE
	call Func_02_6c30_JPProto
	ld hl, wDF7E
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld a, [wDF7C]
	ld d, a
	ld hl, $99e0
	call Func_00_0500_JPProto
ENDC
	call Func_00_33c9
	call Func_00_0612
	ld hl, wDE9E
	inc [hl]
	ld a, [wDEB4]
	and a, a
	jr nz, .l6f66
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l6f66:
	ld a, [wDF70]
	and a, a
	jr z, .l6f2f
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
	xor a, a
	ld [wC5F5], a
IF !_JP
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ld a, [wDF65]
	and a, a
	ret z
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sA316
	add hl, de
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call Func_00_0501
	xor a, a
	ld [wDF65], a
	jp Jump_02_6e0c
IF _JAPANESE

Data_02_6c1e_JPProto:
	db $a0, $80, $20, $10, $30, $20, $40, $50, $60, $00, $70, $70
ENDC

Data_02_6fa9:
	db $08, $21, $32, $45, $60, $77
IF _JPPROTO

Func_02_6c30_JPProto:
	ld a, [wC5C0_JPProto]
	and a, a
	jr z, Func_02_6faf
	xor a, a
	ld [wDF61], a
ELIF _JP

Func_02_6c30_JPProto:
	ld a, [wC5C0_JP]
	and a, a
	jr z, Func_02_6faf
	xor a, a
	ld [wDF61], a
ENDC

Func_02_6faf:
	ld hl, wDF8B
	ld b, [hl]
	inc hl
	ld c, [hl]
	ld a, [bc]
	inc bc
	bit 7, a
	jp nz, Jump_02_7270
	and a, $7f
	add a, a
	ld hl, Data_02_6fca
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl

Data_02_6fca:
	dwbe Func_02_7200
	dwbe Func_02_71e8
	dwbe Func_02_71e1
	dwbe Func_02_71b4
	dwbe Func_02_71a2
	dwbe Func_02_7162
	dwbe Func_02_7142
	dwbe Func_02_70cb
	dwbe Func_02_7095
	dwbe Func_02_703c
	dwbe Func_02_7020
	dwbe Func_02_6fe2

Func_02_6fe2:
	ld a, [wDF80]
	and a, a
IF _ENGLISH
	jp z, Jump_02_7223
ELIF _JAPANESE
	jp z, .l6c85_jpproto
ENDC
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wDF7E
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call Func_02_7348
IF _ENGLISH
	ld b, $90
	call Func_00_3655
	ld hl, $99ee
	ld b, $ce
	ld de, Data_02_6fa9
ELIF _JPPROTO
	ret
.l6c85_jpproto:
	ld hl, wD280_JPProto
	ld de, Data_02_6c1e_JPProto
ELIF _JP
	ret
.l6c85_jpproto:
	ld hl, wD280_JP
	ld de, Data_02_6c1e_JPProto
ENDC
	ldh a, [hFFAE]
IF _JAPANESE
	add a, a
ENDC
	add a, e
	jr nc, .l700c
	inc d
.l700c:
	ld e, a
	ld a, [de]
IF _ENGLISH
	push af
	swap a
	and a, $0f
	add a, b
	ld [hl+], a
	pop af
	and a, $0f
	add a, b
	ld [hl+], a
	call Func_00_39d6
ELIF _JAPANESE
	call Func_02_6c9f_JPProto
	inc de
	ld a, [de]
	call Func_02_6c9f_JPProto
ENDC
	jp Jump_02_7223
IF _JAPANESE

Func_02_6c9f_JPProto:
	push de
	ld de, Data_02_758a_JPProto
	add a, e
	ld e, a
	jr nc, .l6ca8_jpproto
	inc d
.l6ca8_jpproto:
	ld c, $10
.l6caa_jpproto:
	ld a, [de]
	inc de
	ld [hl+], a
	dec c
	jr nz, .l6caa_jpproto
	pop de
	ret
ENDC

Func_02_7020:
	ld a, $0a
	ld [$0000], a
	ld a, [sA340]
	ld [wDEAB], a
	xor a, a
	ld [$0000], a
	ld a, [wDEAB]
	bit 6, a
	jp nz, Jump_02_712f
	ld c, $0f
	jp Func_02_7151

Func_02_703c:
	ld a, [wDF80]
	and a, a
	jp z, Jump_02_7223
	ld hl, sA315
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, [wDE93]
	cp a, b
	jp nc, .l7085
	ld c, a
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ld a, $01
	ld [wDE81], a
	xor a, a
	ld [wDE80], a
	ld hl, wDE82
	ld a, $82
	ld e, $05
.l7072:
	ld [hl+], a
	dec e
	jp nz, .l7072
	xor a, a
	ld e, $06
.l707a:
	ld [hl+], a
	dec e
	jp nz, .l707a
IF _JPPROTO
	push de
	push hl
	ld de, Data_02_7082_JPProto
	ld hl, wDF7E
	ld [hl], d
	inc hl
	ld [hl], e
	pop hl
	pop de
ELIF _JP
	push de
	push hl
	ld de, Data_02_70f3_JP
	ld hl, wDF7E
	ld [hl], d
	inc hl
	ld [hl], e
	pop hl
	pop de
ENDC
	call Func_02_7348
	jp Jump_02_7223
.l7085:
	ld c, $07
	call Func_02_7151
	ld a, $01
	ld [wDF80], a
	ld a, $b4
	ld [wDF82], a
	ret

Func_02_7095:
	ld a, [wDF80]
	and a, a
IF _ENGLISH
	jp z, Jump_02_7223
ELIF _JAPANESE
	jp z, .l6d4b_jpproto
ENDC
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wDF7E
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
IF _ENGLISH
	call Func_02_7348
	ld b, $90
	call Func_00_3655
	ld hl, $9a06
	ld b, $ce
ELIF _JPPROTO
	jp Func_02_7348
.l6d4b_jpproto:
	ld hl, wD240_JPProto
ELIF _JP
	jp Func_02_7348
.l6d4b_jpproto:
	ld hl, wD240_JP
ENDC
	ld a, [wDE93]
	push af
IF _JAPANESE
	and a, $f0
	call Func_02_6c9f_JPProto
	pop af
ENDC
	swap a
IF _ENGLISH
	and a, $0f
	add a, b
	ld [hl+], a
	pop af
	and a, $0f
	add a, b
	ld [hl+], a
	call Func_00_39d6
ELIF _JAPANESE
	and a, $f0
	call Func_02_6c9f_JPProto
ENDC
	jp Jump_02_7223

Func_02_70cb:
	ld a, [wDE81]
	and a, a
	ret z
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sA316
	add hl, de
	ld a, $0a
	ld [$0000], a
	ld a, [hl]
	ld [wDEAB], a
	xor a, a
	ld [$0000], a
	ld hl, wDE82
	ld a, [wDE80]
	ld c, a
	cp a, $0b
	jp z, Jump_02_712f
	inc a
	ld [wDE80], a
	ld b, $00
	add hl, bc
	bit 7, [hl]
	ret z
	ld a, [wC5B8]
	and a, a
	jr z, .l7106
	ld a, $04
	jr .l7122
.l7106:
	ld a, [hl]
	and a, $0f
	cp a, $03
	jr nz, .l7113
	ld hl, wDEAB
	bit 1, [hl]
	ret nz
.l7113:
	cp a, $0a
	jr nz, .l711f
	ld hl, wDEAB
	bit 6, [hl]
	ret nz
	jr .l7122
.l711f:
	cp a, $04
	ret nc
.l7122:
	ldh [hFFD7], a
	ld a, $4a
	ld bc, $0074
	ld de, $003f
IF !_PROTO
	jp Func_00_249f
ELIF _PROTO
	call Func_00_249f
	ret
ENDC

Jump_02_712f:
	ld c, $01
	call Func_02_7151
	ld a, $01
	ld [wDF80], a
	ld a, $b4
	ld [wDF82], a
	xor a, a
	ldh [hFFFC], a
	ret

Func_02_7142:
	ld c, $04
	call Func_02_7151
	ld a, $01
	ld [wDF80], a
	xor a, a
	ld [wDF82], a
	ret

Func_02_7151:
	ld hl, wDF8B
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld b, $00
	add hl, bc
	ld a, h
	ld c, l
	ld hl, wDF8B
	ld [hl+], a
	ld [hl], c
	ret

Func_02_7162:
	ld a, [wDF80]
	and a, a
	ret z
	xor a, a
	ld [wDF80], a
	ld a, $0a
	ld [$0000], a
	ld a, [sA340]
	ld [wDEAB], a
	xor a, a
	ld [$0000], a
	ld a, [wDEAB]
	bit 6, a
	jr nz, .l7195
IF _ENGLISH
	ld hl, Data_02_794b
ELIF _JPPROTO
	ld hl, Data_02_70db_JPProto
ELIF _JP
	ld hl, Data_02_714c_JP
ENDC
	ld bc, wDF7E
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call Func_02_7348
	ld a, $01
	ld [wDF7A], a
	ret
.l7195:
	ldh a, [hFFAE]
	ldh [hFFAF], a
	ld a, $06
	ldh [hFFAE], a
	ld a, $01
	ld [wDF8E], a

Func_02_71a2:
	ld a, [wC5B8]
	and a, a
	jr z, .l71ae
	ld a, $01
	ld [wDF9D], a
	ret
.l71ae:
	ld a, $01
	ld [wDF7A], a
	ret

Func_02_71b4:
	ld a, [wDF80]
	and a, a
	jr z, Jump_02_7223
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ldh a, [hFFAE]
	add a, a
	add a, a
	ld c, a
	ld a, [wC5BC]
	cpl
	and a, $01
	ld [wC5BC], a
	add a, a
	add a, c
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld bc, wDF7E
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	jp Func_02_7348

Func_02_71e1:
	xor a, a
	ld [wDF82], a
	ld [wC5BA], a

Func_02_71e8:
	ld a, [wDF80]
	and a, a
	jr z, Jump_02_7223
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wDF7E
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call Func_02_7348
	jr Jump_02_7223

Func_02_7200:
	ld a, [wDF80]
	and a, a
	jr z, Jump_02_7223
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld a, [wDE9E]
	and a, $03
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld bc, wDF7E
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call Func_02_7348
IF _ENGLISH

Jump_02_7223:
	ld a, [wDE9E]
ELIF _JPPROTO

Jump_02_7223:
	ld a, [wC5C0_JPProto]
	and a, a
	ret nz
	ld a, [wDE9E]
ELIF _JP

Jump_02_7223:
	ld a, [wC5C0_JP]
	and a, a
	ret nz
	ld a, [wDE9E]
ENDC
	and a, $01
	ld c, a
	ld hl, wDF82
	ld a, [wDF7A]
	and a, a
	jr nz, .l724f
	ldh a, [hFFFC]
	and a, a
	jr nz, .l7244
	ld a, [wDF61]
	bit 5, a
	jr z, .l7244
	ld a, $01
	ld [wDF7A], a
	ret
.l7244:
	bit 0, a
	jr z, .l724f
	ld a, [wDEA3]
	cp a, $01
	jr z, .l7253
.l724f:
	ld a, [hl]
	sub a, c
	ld [hl], a
	ret nz
.l7253:
	ld a, $b4
	ld [hl], a
	ld hl, wDF8B
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	inc hl
	inc hl
	ld a, h
	ld c, l
	ld hl, wDF8B
	ld [hl+], a
	ld [hl], c
	ld a, $01
	ld [wDF80], a
	ld hl, wDEA3
	inc [hl]
	ret

Jump_02_7270:
	and a, $7f
	ld [wDF9C], a
	xor a, a
	ld [wC5E8], a
	ld a, [wDF61]
	bit 0, a
	jr z, .l7287
	ld a, [wDEA3]
	cp a, $01
IF !_PROTO
	jr z, .l72b0
ELIF _PROTO
	jp z, .l72b0
ENDC
.l7287:
	ld c, $01
	ld a, [wDF61]
	bit 4, a
IF _US || _REVA
	jr nz, .l7295
ELIF _PROTO
	jp nz, .l7295
ELIF _JAPANESE
	jr nz, .l6f31_jpproto
ENDC
	ld c, $00
	bit 5, a
	ret z
IF _ENGLISH
.l7295:
	ld a, [wDF7C]
	add a, $30
	ld b, a
ELIF _JAPANESE
.l6f31_jpproto:
	ld b, $ff
ENDC
	ld a, c
	ld [wC5BA], a
	ld c, $00
	cp a, $01
IF !_PROTO
	jr nz, .l72a8
ELIF _PROTO
	jp nz, .l72a8
ENDC
	ld a, b
	ld b, c
	ld c, a
.l72a8:
	ld hl, $9a02
	ld [hl], b
	ld l, $0b
	ld [hl], c
	ret
.l72b0:
	ld a, [wC5BA]
	and a, a
	jr nz, .l7322
	ld a, [wDF9C]
	cp a, $00
	jr z, .l7308
	cp a, $01
	jr z, .l72fb
	cp a, $02
	jr z, .l72de
	cp a, $03
	jr z, .l72d3
	ld a, $01
	ld [wDF65], a
	ld [wDF70], a
	jr .l7322
.l72d3:
	ldh a, [hFFB3]
	cp a, $05
	jr c, .l7315
	sub a, $05
	daa
	ldh [hFFB3], a
.l72de:
	ld bc, Data_02_6fa9
	ldh a, [hFFAE]
	add a, c
	jr nc, .l72e7
	inc b
.l72e7:
	ld c, a
	ld a, [bc]
	ld b, a
	ldh a, [hFFB4]
	cp a, b
	jr c, .l7315
	ld a, $01
	ld [wDF65], a
	ld a, $01
	ld [wDF70], a
	jr .l7322
.l72fb:
	ldh a, [hFFB3]
	cp a, $05
	jr c, .l7315
	sub a, $05
	daa
	ldh [hFFB3], a
	jr .l7322
.l7308:
	ldh a, [hFFB3]
	cp a, $02
	jr c, .l7315
	sub a, $02
	daa
	ldh [hFFB3], a
	jr .l7322
.l7315:
	ld hl, wDF8B
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	jr .l7336
.l7322:
	ld hl, wDF8B
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [wC5BA]
	and a, a
	jr z, .l7336
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
.l7336:
	ld a, h
	ld c, l
	ld hl, wDF8B
	ld [hl+], a
	ld [hl], c
	ld a, $01
	ld [wDF80], a
	ld a, $b4
	ld [wDF82], a
	ret

Func_02_7348:
	xor a, a
	ld [wC5E8], a
IF _ENGLISH
	xor a, a
	ld [wDF80], a
ELIF _JPPROTO
	ld [wDF80], a
	inc a
	ld [wC5C0_JPProto], a
ELIF _JP
	ld [wDF80], a
	inc a
	ld [wC5C0_JP], a
ENDC
	ld hl, wC600
	ld d, $0c
IF _ENGLISH
	call Func_00_397b
	ld a, [wDF7E]
	ld d, a
	ld a, [wDF7F]
	ld e, a
	ld a, [wDF7C]
	ld c, a
	ld a, [de]
	inc de
	cp a, $01
	jr z, .l7388
	cp a, $02
	jr z, .l7382
	ld hl, wC600
	call Func_00_0684
	ld hl, wC620
	call Func_00_0684
	ld hl, wC640
	call Func_00_0684
	jr .l738e
.l7382:
	ld hl, wC600
	call Func_00_0684
.l7388:
	ld hl, wC620
	call Func_00_0684
.l738e:
	ld a, d
	ld [wDF7E], a
	ld a, e
	ld [wDF7F], a
	ld b, $90
	call Func_00_3655
	ld bc, wC600
	ld hl, $99e0
	ld d, $06
	call Func_00_3935
	call Func_00_39d6
ELIF _JAPANESE
	call Func_00_397b
	ret
ENDC

Func_02_73a9:
	ret

Func_02_73aa:
	ld bc, hFFD7
	ld a, $00
	ld [bc], a
	ld bc, $000a
	ld de, $000a
	ld a, $15
	call Func_00_249f
	ld a, $ff
	ld [wDED3], a
	ret

Func_02_73c1:
	ld a, [wDEB4]
	and a, a
IF !_JP
	jr z, .l7411
ELIF _JP
	jr z, .l70c8_jp
ENDC
	ld hl, wDED3
	ld a, [hl]
	ld d, a
	ldh a, [hFFB3]
	cp a, d
IF !_JP
	jr z, .l7411
ELIF _JP
	jr z, .l70c8_jp
ENDC
	ld [hl], a
	push af
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
	ld hl, $474c
	add hl, bc
	ld bc, $8e80
	ld d, $1f
	ld e, $02
	call Func_00_3423
	pop bc
	and a, a
	jr nz, .l740b
	ld a, b
	swap a
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
	ld hl, $474c
	add hl, bc
	ld bc, $8ea0
	ld d, $1f
	ld e, $02
	call Func_00_3423
	and a, a
IF !_JP
	jr z, .l7411
ELIF _JP
	jr z, .l70c8_jp
ENDC
.l740b:
	ld a, $ff
	ld [wDED3], a
	ret
IF _JP
.l70c8_jp:
	ld a, $06
	ld [wDED0], a
ENDC
.l7411:
	ld e, $12
	ld d, $1f
	ld h, $e8
	ld l, $00
IF _ENGLISH
	ld bc, Data_02_7421
ELIF _JAPANESE
	ld bc, Data_02_706c_JPProto
ENDC
	ld a, $02
	jp Func_00_2192
IF _US

Data_02_7421:
	baserom $052a

Data_02_794b:
	db $03, $20, $53, $4f, $52, $52, $59, $20, $4b, $4f, $4e, $47, $53, $2e, $20, $49
	db "T'S", $ff
	db "  STOPPED WORKIN"
	db $47, $2e, $ff
	db "  TRY AGAIN LATE"
	db $52, $2e, $ff
	db $02, $49, $20, $4e, $45, $45, $44, $20, $54, $4f, $20, $53, $45, $45, $20, $58
	db "X OF", $ff
	db " THOSE BONUS COI"
	db "NS!", $ff
	db $01, $20, $20, $61, $59, $45, $53, $20, $20, $20, $20, $20, $20, $4e, $4f, $20
	db $ff, $79, $c7, $79, $ff, $79, $c7, $79, $ff, $03, $20, $20, $20, $53, $4f, $52
	db "RY CHIMPS,", $ff
	db " YOUR CREDIT WON"
	db $27, $54, $ff
	db " STRETCH THAT FA"
	db $52, $2e, $ff
	db $03, $20, $55, $48, $2d, $4f, $48, $2e, $20, $4c, $4f, $4f, $4b, $53, $20, $4c
	db "IKE", $ff
	db " YOU'VE BLOWN YO"
	db "UR", $ff
	db "   BANK BALANCE."
	db $ff, $02, $20, $20, $50, $4f, $50, $20, $49, $4e, $20, $41, $47, $41, $49, $4e
	db " IF", $ff
	db "YOU'RE PASSING B"
	db $59, $2e, $2e, $2e, $ff

Data_02_7a5f:
	db $00, $78, $28, $01, $78, $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79
	db $bf, $0a, $01, $78, $d8, $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf
	db $0b, $79, $85, $04

Data_02_7a83:
	db $01, $74, $25, $02, $79, $ae, $82, $03, $75, $ba, $06, $01, $74, $5c, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

Data_02_7ab2:
	db $01, $74, $f9, $07, $08, $75, $34, $09, $75, $5a, $07, $01, $75, $7f, $01, $7a
	db $37, $04

Data_02_7ac4:
	db $01, $74, $96, $07

Data_02_7ac8:
	db $01, $74, $be, $02, $79, $ae, $83, $03, $75, $ba, $06, $00, $79, $bf, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

Data_02_7af7:
	db $01, $7b, $02, $01, $7b, $3f, $07, $01, $7b, $3f, $04, $03, $49, $20, $44, $4f
	db "N'T BELIEVE IT,", $ff
	db "YOU PESKY KONGS "
	db "HAVE", $ff
	db "BEATEN ME AGAIN."
	db $2e, $2e, $ff, $03, $54, $41, $4b, $45, $20, $4d, $59, $20, $53, $49, $58, $20
	db "WATCHES", $ff
	db "AND SEE IF YOU C"
	db "AN", $ff
	db "BEAT THE TIME TR"
	db "IAL.", $ff

Data_02_7b7c:
	db $00, $7b, $9f, $02, $7b, $8b, $84, $05, $79, $14, $06

Data_02_7b87:
	db $01, $7c, $1a, $04, $01, $20, $20, $61, $53, $41, $56, $45, $20, $20, $20, $20
	db " LEAVE ", $ff
	db $7b, $a7, $7b, $e0, $7b, $a7, $7b, $e0, $03, $20, $57, $48, $59, $2c, $20, $49
	db "F IT I"

Data_02_7bb5:
	db "SN'T", $ff
	db " DONKEY - OR IS "
	db "IT", $ff
	db " FUNKY? NO, DIDD"
	db $59, $21, $ff
	db $03, $20, $54, $45, $41, $27, $53, $20, $52, $45, $41, $44, $59, $20, $2d, $20
	db "I'LL", $ff
	db "  SAVE YOUR GAME"
	db $ff, "WHILE YOU DRINK"
	db " IT.", $ff
	db $02, $4b, $45, $45, $50, $20, $41, $4e, $20, $45, $59, $45, $20, $4f, $55, $54
	db " FOR", $ff
	db "  THOSE KREMLINS"
	db $2e, $ff
ELIF _REVA

Data_02_7421:
	baserom $052a

Data_02_794b:
	db $03, $20, $53, $4f, $52, $52, $59, $20, $4b, $4f, $4e, $47, $53, $2e, $20, $49
	db "T'S", $ff
	db "  STOPPED WORKIN"
	db $47, $2e, $ff
	db "  TRY AGAIN LATE"
	db $52, $2e, $ff
	db $02, $49, $20, $4e, $45, $45, $44, $20, $54, $4f, $20, $53, $45, $45, $20, $58
	db "X OF", $ff
	db " THOSE BONUS COI"
	db "NS!", $ff
	db $01, $20, $20, $61, $59, $45, $53, $20, $20, $20, $20, $20, $20, $4e, $4f, $20
	db $ff, $79, $c7, $79, $ff, $79, $c7, $79, $ff, $03, $20, $20, $20, $53, $4f, $52
	db "RY CHIMPS,", $ff
	db " YOUR CREDIT WON"
	db $27, $54, $ff
	db " STRETCH THAT FA"
	db $52, $2e, $ff
	db $03, $20, $55, $48, $2d, $4f, $48, $2e, $20, $4c, $4f, $4f, $4b, $53, $20, $4c
	db "IKE", $ff
	db " YOU'VE BLOWN YO"
	db "UR", $ff
	db "   BANK BALANCE."
	db $ff, $02, $20, $20, $50, $4f, $50, $20, $49, $4e, $20, $41, $47, $41, $49, $4e
	db " IF", $ff
	db "YOU'RE PASSING B"
	db $59, $2e, $2e, $2e, $ff

Data_02_7a5f:
	db $00, $78, $28, $01, $78, $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79
	db $bf, $0a, $01, $78, $d8, $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf
	db $0b, $79, $85, $04

Data_02_7a83:
	db $01, $74, $25, $02, $79, $ae, $82, $03, $75, $ba, $06, $01, $74, $5c, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

Data_02_7ab2:
	db $01, $74, $f9, $07, $08, $75, $34, $09, $75, $5a, $07, $01, $75, $7f, $01, $7a
	db $37, $04

Data_02_7ac4:
	db $01, $74, $96, $07

Data_02_7ac8:
	db $01, $74, $be, $02, $79, $ae, $83, $03, $75, $ba, $06, $00, $79, $bf, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

Data_02_7af7:
	db $01, $7b, $02, $01, $7b, $3f, $07, $01, $7b, $3f, $04, $03, $49, $20, $44, $4f
	db "N'T BELIEVE IT,", $ff
	db "YOU PESKY KONGS "
	db "HAVE", $ff
	db "BEATEN ME AGAIN."
	db $2e, $2e, $ff, $03, $54, $41, $4b, $45, $20, $4d, $59, $20, $53, $49, $58, $20
	db "WATCHES", $ff
	db "AND SEE IF YOU C"
	db "AN", $ff
	db "BEAT THE TIME TR"
	db "IAL.", $ff

Data_02_7b7c:
	db $00, $7b, $9f, $02, $7b, $8b, $84, $05, $79, $14, $06

Data_02_7b87:
	db $01, $7c, $1a, $04, $01, $20, $20, $61, $53, $41, $56, $45, $20, $20, $20, $20
	db " LEAVE ", $ff
	db $7b, $a7, $7b, $e0, $7b, $a7, $7b, $e0, $03, $20, $57, $48, $59, $2c, $20, $49
	db "F IT ISN'T", $ff
	db " DON"

Data_02_7bbe_RevA:
	db "KEY - OR IS IT", $ff
	db " FUNKY? NO, DIDD"
	db $59, $21, $ff
	db $03, $20, $54, $45, $41, $27, $53, $20, $52, $45, $41, $44, $59, $20, $2d, $20
	db "I'LL", $ff
	db "  SAVE YOUR GAME"
	db $ff, "WHILE YOU DRINK"
	db " IT.", $ff
	db $02, $4b, $45, $45, $50, $20, $41, $4e, $20, $45, $59, $45, $20, $4f, $55, $54
	db " FOR", $ff
	db "  THOSE KREMLINS"
	db $2e, $ff
ELIF _PROTO

Data_02_7421:
	baserom $052a

Data_02_794b:
	db $03, $20, $53, $4f, $52, $52, $59, $20, $4b, $4f, $4e, $47, $53, $2e, $20, $49
	db "T'S", $ff
	db "  STOPPED WORKIN"
	db $47, $2e, $ff
	db "  TRY AGAIN LATE"
	db $52, $2e, $ff
	db $02, $49, $20, $4e, $45, $45, $44, $20, $54, $4f, $20, $53, $45, $45, $20, $58
	db "X OF", $ff
	db " THOSE BONUS COI"
	db "NS!", $ff
	db $01, $20, $20, $61, $59, $45, $53, $20, $20, $20, $20, $20, $20, $4e, $4f, $20
	db $ff, $79, $b6, $79, $ee, $79, $b6, $79, $ee, $03, $20, $20, $20, $53, $4f, $52
	db "RY CHIMPS,", $ff
	db " YOUR CREDIT WON"
	db $27, $54, $ff
	db " STRETCH THAT FA"
	db $52, $2e, $ff
	db $03, $20, $55, $48, $2d, $4f, $48, $2e, $20, $4c, $4f, $4f, $4b, $53, $20, $4c
	db "IKE", $ff
	db " YOU'VE BLOWN YO"
	db "UR", $ff
	db "   BANK BALANCE."
	db $ff, $02, $20, $20, $50, $4f, $50, $20, $49, $4e, $20, $41, $47, $41, $49, $4e
	db " IF", $ff
	db "YOU'RE PASSING B"
	db $59, $2e, $2e, $2e, $ff

Data_02_7a4e_Proto:
	db $00, $78, $17, $01, $78, $8f, $02, $79, $9d, $80, $03, $75, $a9, $06, $00, $79
	db $ae, $0a, $01, $78, $c7, $02, $79, $9d, $81, $05, $79, $03, $06, $00, $79, $ae
	db $0b, $79, $74, $04

Data_02_7a72_Proto:
	db $01, $74, $14, $02, $79, $9d, $82, $03, $75, $a9, $06, $01, $74, $4b, $01, $78
	db $8f, $02, $79, $9d, $80, $03, $75, $a9, $06, $00, $79, $ae, $0a, $01, $78, $c7
	db $02, $79, $9d, $81, $05, $79, $03, $06, $00, $79, $ae, $01, $7a, $26, $04

Data_02_7aa1_Proto:
	db $01, $74, $e8, $07, $08, $75, $23, $09, $75, $49, $07, $01, $75, $6e, $01, $7a
	db $26, $04

Data_02_7ab3_Proto:
	db $01, $74, $85, $07

Data_02_7ab7_Proto:
	db $01, $74, $ad, $02, $79, $9d, $83, $03, $75, $a9, $06, $00, $79, $ae, $01, $78
	db $8f, $02, $79, $9d, $80, $03, $75, $a9, $06, $00, $79, $ae, $0a, $01, $78, $c7
	db $02, $79, $9d, $81, $05, $79, $03, $06, $00, $79, $ae, $01, $7a, $26, $04

Data_02_7ae6_Proto:
	db $01, $7a, $f1, $01, $7b, $2e, $07, $01, $7b, $2e, $04, $03, $49, $20, $44, $4f
	db "N'T BELIEVE IT,", $ff
	db "YOU PESKY KONGS "
	db "HAVE", $ff
	db "BEATEN ME AGAIN."
	db $2e, $2e, $ff, $03, $54, $41, $4b, $45, $20, $4d, $59, $20, $53, $49, $58, $20
	db "WATCHES", $ff
	db "AND SEE IF YOU C"
	db "AN", $ff
	db "BEAT THE TIME TR"
	db "IAL.", $ff

Data_02_7b6b_Proto:
	db $00, $7b, $8e, $02, $7b, $7a, $84, $05, $79, $03, $06

Data_02_7b76_Proto:
	db $01, $7c, $09, $04, $01, $20, $20, $61, $53, $41, $56, $45, $20, $20, $20, $20
	db " LEAVE ", $ff
	db $7b, $96, $7b, $cf, $7b, $96, $7b, $cf, $03, $20, $57, $48, $59, $2c, $20, $49
	db "F IT ISN'T", $ff
	db " DONKEY - OR"

Data_02_7bb5_Proto:
	db " IS IT", $ff
	db " FUNKY? NO, DIDD"
	db $59, $21, $ff
	db $03, $20, $54, $45, $41, $27, $53, $20, $52, $45, $41, $44, $59, $20, $2d, $20
	db "I'LL", $ff
	db "  SAVE YOUR GAME"
	db $ff, "WHILE YOU DRINK"
	db " IT.", $ff
	db $02, $4b, $45, $45, $50, $20, $41, $4e, $20, $45, $59, $45, $20, $4f, $55, $54
	db " FOR", $ff
	db "  THOSE KREMLINS"
	db $2e, $ff
ELIF _JPPROTO

Data_02_706c_JPProto:
	db $00, $fc, $00, $08, $03, $5c, $26, $03, $5c, $5f, $03, $5c, $96, $03, $5c, $be
	db $03, $5d, $05, $02, $5d, $4e

Data_02_7082_JPProto:
	db $02, $5d, $72, $03, $5d, $9e, $70, $a0, $70, $a3, $70, $a6, $70, $a9, $70, $ac
	db $70, $af, $70, $b2, $70, $b5, $70, $b8, $70, $bb, $70, $be, $70, $c1, $03, $5d
	db $dd, $03, $5e, $0c, $03, $5e, $3d, $03, $5e, $5e, $03, $5e, $95, $03, $5e, $bc
	db $03, $5e, $eb, $03, $5f, $16, $03, $5f, $4f, $03, $5f, $7e, $03, $5f, $b1, $03
	db $5f, $ee, $70, $cc, $70, $cf, $70, $cc, $70, $cf, $03, $60, $29, $03, $60, $5b
	db $03, $60, $96, $03, $60, $e3, $03, $61, $1b

Data_02_70db_JPProto:
	db $03, $61, $55, $02, $61, $98, $01, $61, $be, $70, $ec, $70, $ec, $70, $ec, $70
	db $ec, $03, $61, $d9, $02, $62, $0f

Data_02_70f2_JPProto:
	db $00, $70, $c4, $01, $70, $d2, $02, $70, $e1, $80, $03, $70, $88, $06, $00, $70
	db $e4, $0a, $01, $70, $d5, $02, $70, $e1, $81, $05, $70, $d8, $06, $00, $70, $e4
	db $0b, $70, $de, $04

Data_02_7116_JPProto:
	db $01, $70, $70, $02, $70, $e1, $82, $03, $70, $88, $06, $01, $70, $73, $01, $70
	db $d2, $02, $70, $e1, $80, $03, $70, $88, $06, $00, $70, $e4, $0a, $01, $70, $d5
	db $02, $70, $e1, $81, $05, $70, $d8, $06, $00, $70, $e4, $01, $70, $ef, $04

Data_02_7145_JPProto:
	db $01, $70, $7c, $07, $08, $70, $7f, $09, $70, $82, $07, $01, $70, $85, $01, $70
	db $ef, $04

Data_02_7157_JPProto:
	db $01, $70, $76, $07

Data_02_715b_JPProto:
	db $01, $70, $79, $02, $70, $e1, $83, $03, $70, $88, $06, $00, $70, $e4, $01, $70
	db $d2, $02, $70, $e1, $80, $03, $70, $88, $06, $00, $70, $e4, $0a, $01, $70, $d5
	db $02, $70, $e1, $81, $05, $70, $d8, $06, $00, $70, $e4, $01, $70, $ef, $04

Data_02_718a_JPProto:
	db $01, $71, $92, $07, $01, $71, $95, $04, $03, $62, $3b, $03, $62, $76

Data_02_7198_JPProto:
	db $00, $71, $aa, $02, $71, $a7, $84, $05

Data_02_71a0_JPProto:
	db $70, $d8, $06

Data_02_71a3_JPProto:
	db $01, $71, $b8, $04, $01, $62, $b0, $71, $b2, $71, $b5, $71, $b2, $71, $b5, $03
	db $62, $cc, $03, $62, $cc, $02, $63, $0f
ELIF _JP

Data_02_706c_JPProto:
	db $00, $fc, $00, $08, $03, $5c, $26, $03, $5c, $5f, $03, $5c, $96, $03, $5c, $be
	db $03, $5d, $05, $02, $5d, $4e

Data_02_70f3_JP:
	db $02, $5d, $72, $03, $5d, $9e, $71, $11, $71, $14, $71, $17, $71, $1a, $71, $1d
	db $71, $20, $71, $23, $71, $26, $71, $29, $71, $2c, $71, $2f, $71, $32, $03, $5d
	db $dd, $03, $5e, $0c, $03, $5e, $3d, $03, $5e, $5e, $03, $5e, $95, $03, $5e, $bc
	db $03, $5e, $e9, $03, $5f, $14, $03, $5f, $49, $03, $5f, $78, $03, $5f, $ab, $03
	db $5f, $da, $71, $3d, $71, $40, $71, $3d, $71, $40, $03, $60, $15, $03, $60, $47
	db $03, $60, $82, $03, $60, $cf, $03, $61, $03

Data_02_714c_JP:
	db $03, $61, $3d, $02, $61, $80, $01, $61, $a6, $71, $5d, $71, $5d, $71, $5d, $71
	db $5d, $03, $61, $c1, $02, $61, $f7

Data_02_7163_JP:
	db $00, $71, $35, $01, $71, $43, $02, $71, $52, $80, $03, $70, $f9, $06, $00, $71
	db $55, $0a, $01, $71, $46, $02, $71, $52, $81, $05, $71, $49, $06, $00, $71, $55
	db $0b, $71, $4f, $04

Data_02_7187_JP:
	db $01, $70, $e1, $02, $71, $52, $82, $03, $70, $f9, $06, $01, $70, $e4, $01, $71
	db $43, $02, $71, $52, $80, $03, $70, $f9, $06

Data_02_71a0_JP:
	db $00, $71, $55, $0a, $01, $71, $46, $02, $71, $52, $81, $05, $71, $49, $06, $00
	db $71, $55, $01, $71, $60, $04

Data_02_71b6_JP:
	db $01, $70, $ed, $07, $08, $70, $f0, $09, $70, $f3, $07, $01, $70, $f6, $01, $71
	db $60, $04

Data_02_71c8_JP:
	db $01, $70, $e7, $07

Data_02_71cc_JP:
	db $01, $70, $ea, $02, $71, $52, $83, $03, $70, $f9, $06, $00, $71, $55, $01, $71
	db $43, $02, $71, $52, $80, $03, $70, $f9, $06, $00, $71, $55, $0a, $01, $71, $46
	db $02, $71, $52, $81, $05, $71, $49, $06, $00, $71, $55, $01, $71, $60, $04

Data_02_71fb_JP:
	db $01, $72, $03, $07, $01, $72, $06, $04, $03, $62, $23, $03, $62, $5e

Data_02_7209_JP:
	db $00, $72, $1b, $02, $72, $18, $84, $05, $71, $49, $06

Data_02_7214_JP:
	db $01, $72, $29, $04, $01, $62, $98, $72, $23, $72, $26, $72, $23, $72, $26, $03
	db $62, $b4, $03, $62, $b4, $02, $62, $f7
ENDC

Func_02_7c41:
	ld a, $02
	ld [wDF64], a
	ld a, $04
	ldh [hFFAE], a
	call Func_02_7d74
	jp Func_02_7d92

Func_02_7c50:
	call Func_02_7d74
	xor a, a
	ld [wDF64], a
	jr Jump_02_7c66

Func_02_7c59:
	ld a, $02
	ld [wDF64], a
	call Func_02_7d74
	call Func_02_7d92
	ld a, $01

Jump_02_7c66:
	ld [wDF6B], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wC5E8], a
	ld de, $9000
IF _US || _PROTO
	ld hl, $597e
ELIF _REVA || _JPPROTO || _JP
	ld hl, $597f
ENDC
	ld a, $1c
	call Func_00_3a55
	call Func_00_3927
	ld hl, $88a0
	call Func_00_3724
	ld hl, $8a00
	call Func_00_3743
	ld hl, $8aa0
	call Func_00_3754
	ld bc, $8a00
	ld hl, $8b80
	call Func_02_7d53
	ld a, $1b
IF _US
	ld bc, Data_02_7bb5
ELIF _REVA
	ld bc, Data_02_7bbe_RevA
ELIF _PROTO
	ld bc, Data_02_7bb5_Proto
ELIF _JPPROTO
	ld bc, Data_02_7bbd_JPProto
ELIF _JP
	ld bc, Data_02_7bbd_JP
ENDC
	ld hl, $9800
IF !_JP
	call Func_00_3ab0
ELIF _JP
	call Func_00_3ab0
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, $5306
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $563b
	call Func_00_3b9d_JP
ENDC
	call Func_00_0519
	ld b, $00
	call Func_00_0595
	call Func_00_3697
	call Func_02_7ebd
	call Func_00_340f
	call Func_00_336d
	ld bc, $0094
	ld de, $004a
	ld a, $43
	call Func_00_249f
	xor a, a
	ld [wDF7A], a
	ld [wDF70], a
	inc a
	ld [wC5B9], a
	call Func_00_0636
	ld a, $47
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $03
	call Func_00_39e7
.l7ce5:
	call Func_00_2231
	call Func_00_386b
	call Func_00_39d6
	call Func_00_064d
	call Func_00_3765
	call Func_00_1919
	call Func_00_33c9
	call Func_00_050f
	call Func_00_0612
	ld hl, wDE9E
	inc [hl]
	ld a, [wDF6B]
	and a, a
	jr nz, .l7d1a
	ld a, [wDEA2]
	bit 2, a
	jr z, .l7d1a
	ld a, [wDF64]
	inc a
	and a, $01
	ld [wDF64], a
.l7d1a:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l7ce5
	ld a, [wDF64]
	cp a, $01
	jr nz, .l7d39
IF _ENGLISH
	call Func_02_7d3c
	call Func_00_3716
ELIF _JPPROTO
	call Func_02_7d3c
	call Func_00_04e0_JPProto
ELIF _JP
	call Func_02_7344_JP
	call Func_00_04e0_JPProto
ENDC
	inc b
	call nz, Func_02_7e0a
	xor a, a
	ld [wDF64], a
	jp Func_02_7c50
.l7d39:
	call Func_02_7e45
IF _JP

Func_02_7344_JP:
	call Func_00_3800_JP
ENDC

Func_02_7d3c:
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
	xor a, a
IF !_JP
	jp Func_00_3998
ELIF _JP
	jp Unused_00_3988
ENDC

Func_02_7d53:
	ld d, $0a
.l7d55:
	call Func_02_7d6a
	ld e, $08
.l7d5a:
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l7d5a
	call Func_02_7d6a
	dec d
	jr nz, .l7d55
	ret

Func_02_7d6a:
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ret

Func_02_7d74:
	ld hl, sA000
	ld e, $50
	ld bc, wC600
	ld a, $0a
	ld [$0000], a
.l7d81:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7d81
	xor a, a
	ld [$0000], a
	ret

Func_02_7d92:
	ld bc, sA300
	ld hl, wC600
	ldh a, [hFFA3]
	add a, l
	ld l, a
	ld e, $28
	push hl
	ld a, $0a
	ld [$0000], a
.l7da4:
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	dec e
	jr nz, .l7da4
	xor a, a
	ld [$0000], a
	pop bc
	inc c
	inc c
	ld hl, hFFAC
	ld e, $0b
.l7db9:
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7db9
	jr Jump_02_7dc1

Jump_02_7dc1:
	ld hl, wC600
	ldh a, [hFFA3]
	add a, l
	ld l, a
	push hl
	inc l
	inc l
	ld b, $00
	ld e, $4e
	xor a, a
.l7dd0:
	add a, [hl]
	jr nc, .l7dd4
	inc b
.l7dd4:
	inc hl
	dec e
	jr nz, .l7dd0
	ld c, a
	xor a, a
	ld [$0000], a
	pop hl
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl-], a
	ld bc, sA000
	ldh a, [hFFA3]
	add a, c
	ld c, a
	call Func_02_7df1
	inc b
	call Func_02_7df1
	inc b

Func_02_7df1:
	push hl
	push bc
	ld a, $0a
	ld [$0000], a
	ld e, $28
.l7dfa:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7dfa
	xor a, a
	ld [$0000], a
	pop bc
	pop hl
	ret

Func_02_7e0a:
	ldh a, [hFFA3]
	ld hl, wC600
	add a, l
	ld l, a
	ld a, $0a
	ld [$0000], a
	xor a, a
	ld e, $28
.l7e19:
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l7e19
	xor a, a
	ld [$0000], a
	ld hl, sA381
	ldh a, [hFFA3]
	and a, a
	jr z, .l7e34
	ld hl, sA3B4
	cp a, $50
	jr z, .l7e34
	ld hl, sA3E7
.l7e34:
	ld a, $0a
	ld [$0000], a
	xor a, a
IF !_PROTO
	ld [hl+], a
	ld a, [hl]
	cpl
ENDC
	ld [hl], a
	xor a, a
	ld [$0000], a
IF !_PROTO
	jp Jump_02_7dc1
ELIF _PROTO
	jr Jump_02_7dc1
ENDC

Func_02_7e45:
	ld a, [wDF6B]
	and a, a
	ret nz
	ld bc, sA300
	ldh a, [hFFA3]
	ld hl, wC600
	add a, l
	ld l, a
	push hl
	ld a, $0a
	ld [$0000], a
	ld e, $28
.l7e5c:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7e5c
	xor a, a
	ld [$0000], a
	pop hl
	inc hl
	inc hl
	ld bc, hFFAC
	ld e, $0b
.l7e71:
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7e71
	ldh a, [hFFAE]
	ldh [hFFAF], a
	ld a, $06
	ldh [hFFAE], a
	ret

Func_02_7e80:
	ld hl, wDEA2
	ld a, [hl]
	ld [wDF61], a
	xor a, a
	ld [hl], a
	ld hl, wDEA1
	ld a, [hl]
	ld [wDF6F], a
	xor a, a
	ld [hl], a
	ld [wDEA5], a
	ld a, [wDF7A]
	and a, a
	jr nz, .l7ea4
	ld a, [wDF06]
	cp a, $28
	ret nc
	set 4, [hl]
	ret
.l7ea4:
	ld a, [wDF06]
	bit 7, a
	jr nz, .l7eb7
	ld a, [wDF8E]
	and a, a
	jr z, .l7eb4
	set 4, [hl]
	ret
.l7eb4:
	set 5, [hl]
	ret
.l7eb7:
	ld a, $01
	ld [wDF70], a
	ret

Func_02_7ebd:
	ld bc, $0030
	ld hl, wDE8F
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wDE91
	ld [hl+], a
	ld [hl], c
	ld hl, wC100
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l7ed5:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l7ed5
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l7ee0:
	ld [hl+], a
	dec e
	jr nz, .l7ee0
	ret

Func_02_7ee5:
	ldh a, [hFFB6]
	cp a, $12
	ret z
IF _JPPROTO
	ld a, $01
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JPProto], a
ELIF _JP
	ld a, $01
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JP], a
ENDC
	ld a, $12
	ldh [hFFB6], a
	call Func_02_7c41
	xor a, a
	ld [wDF9D], a
IF _US || _REVA
	ld bc, Data_02_7af7
ELIF _PROTO
	ld bc, Data_02_7ae6_Proto
ELIF _JPPROTO
	ld bc, Data_02_718a_JPProto
ELIF _JP
	ld bc, Data_02_71fb_JP
ENDC
	ld hl, wDF8B
	ld [hl], b
	inc hl
	ld [hl], c
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [hFFAC], a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wDF7A], a
	ld [wDF70], a
	inc a
	ld [wC5B9], a
	ld [wDF80], a
	ld a, $b4
	ld [wDF82], a
	ld a, $01
	ld [wDE81], a
	xor a, a
	ld [wDE80], a
	ld hl, wDE82
	ld a, $82
	ld e, $06
.l7f2e:
	ld [hl+], a
	dec e
IF !_PROTO
	jr nz, .l7f2e
ELIF _PROTO
	jp nz, .l7f2e
ENDC
	xor a, a
	ld e, $03
.l7f35:
	ld [hl+], a
	dec e
IF !_PROTO
	jr nz, .l7f35
ELIF _PROTO
	jp nz, .l7f35
ENDC
	call Func_02_6df7
	ld a, $07
	ldh [rWX], a
	ld de, $9000
IF _US
	ld hl, Data_02_6a17
ELIF _REVA
	ld hl, Data_02_69b5_RevA
ELIF _PROTO
	ld hl, Data_02_6a17_Proto
ELIF _JPPROTO
	ld hl, $69b9
ELIF _JP
	ld hl, Data_02_6670_JP
ENDC
	ld a, $14
	call Func_00_3a55
	ld a, $14
IF !_JP
	ld bc, Data_02_659e
ELIF _JP
	ld bc, Data_02_61f7_JP
ENDC
	ld hl, $9800
	call Func_00_3ab0
IF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, CharacterStateTables
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $52fb
	call Func_00_3b9d_JP
ENDC
	ld a, $cc
	ld [wDF7C], a
IF _ENGLISH
	ld hl, $8cc0
	call Func_00_3724
	ld hl, $8f00
	call Func_00_3754
ENDC
	call hFF80
	call Func_00_0636
	ld a, $05
	call Func_00_39e7
	ld a, $98
	ldh [rWY], a
	xor a, a
	ld [wDEA1], a
	ld b, $08
	call Func_00_0595
	call Func_00_3697
	ld a, $28
	ld [wDF06], a
	call Func_02_7ebd
	call Func_00_340f
	call Func_00_336d
	ld bc, $0074
	ld de, $003f
	ld a, $56
	call Func_00_249f
	ld bc, $0010
	ld de, $0078
	ld a, $43
	call Func_00_249f
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
.l7fad:
	call Func_00_2231
	call Func_00_386b
	call Func_02_7e80
	ld a, [wDEA2]
	and a, $0f
	ld [wDEA2], a
	call Func_00_39d6
	call Func_00_1907
IF _ENGLISH
	call Func_02_6faf
ELIF _JAPANESE
	call Func_02_6c30_JPProto
	ld hl, wDF7E
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld a, [wDF7C]
	ld d, a
	ld hl, $99e0
	call Func_00_0500_JPProto
ENDC
	call Func_00_3403
	call Func_00_0612
	ld hl, wDE9E
	inc [hl]
	ld a, [wDEB4]
	and a, a
	jr nz, .l7fde
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l7fde:
	ld a, [wDF70]
	and a, a
	jr z, .l7fad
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
	xor a, a
	ld [wC5F5], a
IF !_JP
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ret
IF _ENGLISH

Data_02_7fff:
	baserom_rest
ELIF _JPPROTO

Data_02_758a_JPProto:
	baserom $0633

Data_02_7bbd_JPProto:
	baserom $028c

Data_02_7e49_JPProto:
	baserom $00a5

Data_02_7fff:
	baserom_rest
ELIF _JP

Data_02_758a_JPProto:
	baserom $0570

Data_02_7bbd_JPProto:
	baserom $0018

Data_02_7bbd_JP:
	ds 652, $00

Data_02_7e49_JP:
	ds 439, $00
ENDC
