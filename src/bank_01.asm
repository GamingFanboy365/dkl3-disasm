SECTION "Bank 01", ROMX[$4000], BANK[$01]
	db BANK(@)

Func_01_4001:
	jp Jump_01_4177

Func_01_4004:
	jp Jump_01_41c2
	db $c3, $a1, $46

Func_01_400a:
	ld h, b
	ld l, $39
	ld [hl], a
	and a, $fe
	ld l, a
	ld h, $00
	ld de, Data_01_48ae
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
	jp Jump_01_411b

Func_01_4031:
	ld l, $3a
	ld a, [hl+]
	add a, [hl]
	ld [hl+], a
	jr nc, .l40a2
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
	jr c, .l4091
	and a, $7f
	jr z, .l4063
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
.l4063:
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
.l4089:
	ld l, $3e
	ld c, [hl]
	ld l, $4d
	jp Jump_01_4341
.l4091:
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
.l40a2:
	ld l, $42
	ld a, [hl]
	and a, a
	jr z, .l40e3
	ld l, $45
	ld a, [hl]
	and a, a
	jr z, .l40b1
	dec [hl]
	jr nz, .l40e3
.l40b1:
	ld l, $46
	dec [hl]
	jr nz, .l40e3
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
.l40e3:
	ld l, $48
	ld a, [hl]
	and a, a
	jp z, .l4089
	ld l, $4b
	dec [hl]
	jp nz, .l4089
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
	jp nz, .l4089
	dec l
	ld a, [hl+]
	ld [hl+], a
	xor a, a
	sub a, [hl]
	ld [hl], a
	jp .l4089

Unused_01_4114:
	ld l, $39
	ld [hl], $00
	jp Jump_01_43cc

Jump_01_411b:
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

Jump_01_4134:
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

Unused_01_4144:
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
	jr Jump_01_4134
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
	jr Jump_01_4134
	ld a, [de]
	ldh [$ff10], a
	jr Jump_01_4134

Jump_01_4177:
	ld c, a
	xor a, a
	ld b, a
	ld hl, Data_01_4d71
	add hl, bc
	ld [wDAFB], a
	ld [wDAF6], a
	ld a, [hl]
	ld [wDAF7], a
	ld l, c
	ld h, $00
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, Data_01_4d9c
	add hl, bc
	ld e, l
	ld d, h
	ld h, $db
.l4196:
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
	jr c, .l4196
	ret

Jump_01_41c2:
	ld hl, wDAF7
	ld a, [hl-]
	add a, [hl]
	ld [hl+], a
	inc hl
	rra
	ld [hl], a
	ld h, $db
.l41cd:
	ld l, $1f
	ld a, [hl]
	and a, a
	call nz, Func_01_4220
	ld l, $39
	ld a, [hl]
	and a, a
	call nz, Func_01_4031
	inc h
	ld a, h
	cp a, $df
	jr nz, .l41cd
	ld de, $ff11
	ld h, $db
.l41e6:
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
	jr c, .l41e6
	ld a, [wDB39]
	and a, a
	ret nz
	ld a, [wDAFB]
	ldh [$ff10], a
	ret

Func_01_4220:
	ld a, [wDAF8]
	cp a, $80
	jp c, Jump_01_4327
	ld l, $20
	dec [hl]
	ret nz
	ld l, $2c
	ld [hl], $00
	ld l, $59
	ld a, [hl-]
	or a, a
	jr z, .l423a
	ld a, [hl+]
	dec [hl]
	jr Jump_01_425c
.l423a:
	ld l, $21
	ld e, [hl]
	inc l
	ld d, [hl]
.l423f:
	ld a, [de]
	inc de
	cp a, $80
	jr nc, Jump_01_4255
	ld b, h
	add a, a
	add a, $0a
	ld l, a
	ld h, $48
	ld a, [hl+]
	ld h, [hl]
	ld l, a
	call Func_01_4254
	jr .l423f

Func_01_4254:
	jp hl

Jump_01_4255:
	jr z, Jump_01_42ae

Jump_01_4257:
	ld l, $21
	ld [hl], e
	inc l
	ld [hl], d

Jump_01_425c:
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

Jump_01_4289:
	ld l, $39
	ld a, [hl]
	and a, a
	call z, Func_01_4334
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

Jump_01_42ae:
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
	jr Jump_01_4289

Func_01_42bf:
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

Func_01_42fd:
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

Jump_01_4327:
	call Func_01_42bf
	call Func_01_42fd
	ld l, $39
	ld a, [hl]
	and a, a
	jr z, Jump_01_433c
	ret

Func_01_4334:
	ld l, $56
	ld [hl], $80
	ld l, $51
	ld [hl], $0f

Jump_01_433c:
	ld l, $2a
	ld c, [hl]
	ld l, $23

Jump_01_4341:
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

Func_01_435a:
	ld h, b
	ld a, [de]
	ld [wDAFB], a
	inc de
	ret

Func_01_4361:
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

Func_01_4379:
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

Func_01_438d:
	push bc
	ld a, [de]
	call Func_01_46b2
	pop hl
	inc de
	ret

Func_01_4395:
	call Func_01_43ae
	and a, $f0

Jump_01_439a:
	ld c, a
	ldh a, [rNR51]
	and a, b
	or a, c
	ldh [rNR51], a
	ret

Func_01_43a2:
	call Func_01_43ae
	and a, $0f
	jr Jump_01_439a

Func_01_43a9:
	call Func_01_43ae
	jr Jump_01_439a

Func_01_43ae:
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
	db $ee, $dd, $bb, $77

Func_01_43c1:
	ld h, b
	ld l, $1f
	ld [hl], $00
	pop af
	ld l, $21
	ld [hl], e
	inc l
	ld [hl], d

Jump_01_43cc:
	ld l, $53
	ld [hl], $00
	ld l, $56
	ld [hl], $80
	ld l, $51
	ld [hl], $0f
	ret

Func_01_43d9:
	ld h, d
	ld l, e
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld h, b
	ret

Func_01_43e0:
	ld h, b
	ld a, [de]
	add a, e
	ld e, a
	ld a, $ff
	adc a, d
	ld d, a
	ret

Func_01_43e9:
	ld a, $80
	jr Jump_01_43f2

Func_01_43ed:
	ld a, $40
	jr Jump_01_43f2

Func_01_43f1:
	xor a, a

Jump_01_43f2:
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

Func_01_43ff:
	ld h, b
	ld l, $24
	ld a, [de]
	inc de
	ld [hl], a
	and a, $f0
	ld l, $2b
	ld [hl], a
	ret

Func_01_440b:
	ld h, b
	ld l, $23
	ld a, [de]
	ld [hl], a
	inc de
	ret

Func_01_4412:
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

Func_01_4428:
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

Func_01_4437:
	ld c, $01
	jr Jump_01_4456

Func_01_443b:
	ld c, $02
	jr Jump_01_4456

Func_01_443f:
	ld c, $03
	jr Jump_01_4456

Func_01_4443:
	ld c, $04
	jr Jump_01_4456

Func_01_4447:
	ld c, $06
	jr Jump_01_4456

Func_01_444b:
	ld c, $08
	jr Jump_01_4456

Func_01_444f:
	ld c, $10
	jr Jump_01_4456

Func_01_4453:
	ld a, [de]
	inc de
	ld c, a

Jump_01_4456:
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

Func_01_446d:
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

Func_01_447b:
	ld h, b
	ld l, $28
	ld [hl], $00
	ld l, $61
	ld e, [hl]
	inc l
	ld d, [hl]
	ret

Func_01_4486:
	call Func_01_43ae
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

Func_01_4496:
	ld h, b
	ld l, $57
	ld [hl], $00

Func_01_449b:
	ld h, b
	ld l, $27
	ld [hl], $00

Func_01_44a0:
	ld h, b
	ld l, $61
	ld e, [hl]
	inc l
	ld d, [hl]
	ret

Func_01_44a7:
	ld h, b
	ld l, $28
	ld [hl], $00
	jr Jump_01_44c5

Func_01_44ae:
	call Func_01_43ae
	ld c, a
	ldh a, [rNR51]
	and a, b
	or a, c
	ldh [rNR51], a
	jr Jump_01_44c5

Func_01_44ba:
	ld h, b
	ld l, $57
	ld [hl], $00

Func_01_44bf:
	ld h, b
	ld l, $27
	ld [hl], $00

Func_01_44c4:
	ld h, b

Jump_01_44c5:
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

Func_01_44de:
	ld a, $01
	jr Jump_01_44f4

Func_01_44e2:
	ld a, $02
	jr Jump_01_44f4

Func_01_44e6:
	ld a, $06
	jr Jump_01_44f4

Func_01_44ea:
	ld a, $08
	jr Jump_01_44f4

Func_01_44ee:
	ld a, $04
	jr Jump_01_44f4

Func_01_44f2:
	ld a, [de]
	inc de

Jump_01_44f4:
	ld h, b
	ld l, $27
	ld [hl], a
	ret

Func_01_44f9:
	ld h, b
	ld l, $57
	ld [hl], $00
	ld l, $27
	ld [hl], $00
	ret

Func_01_4503:
	ld h, b
	ld l, $27
	ld [hl], $00
	ret

Func_01_4509:
	call Func_01_4513
	ld a, [de]
	inc de
	ld [bc], a
	ld l, $33
	ld [hl], a
	ret

Func_01_4513:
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

Func_01_452d:
	ld h, b
	ld l, $32
	ld [hl], $00
	ret

Func_01_4533:
	ld h, b
	ld a, [de]
	ld l, $5a
	ld [hl], a
	inc de
	ret

Func_01_453a:
	ld l, $5e
	jr Jump_01_4540

Func_01_453e:
	ld l, $5b

Jump_01_4540:
	ld h, b
	ld a, [de]
	inc de
	ld [hl+], a
	ld [hl], e
	inc l
	ld [hl], d
	ret

Func_01_4548:
	ld l, $5e
	jr Jump_01_454e

Func_01_454c:
	ld l, $5b

Jump_01_454e:
	ld h, b
	dec [hl]
	ret z
	inc l
	ld e, [hl]
	inc l
	ld d, [hl]
	ret

Func_01_4556:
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
	jp Jump_01_4257

Func_01_4565:
	ld a, $48
	jr Jump_01_456f

Func_01_4569:
	ld a, $5a
	jr Jump_01_456f

Func_01_456d:
	ld a, [de]
	inc de

Jump_01_456f:
	ld h, b
	ld l, $57
	ld [hl], a
	ld l, $2b
	swap a
	and a, $f0
	ld [hl], a
	ret

Func_01_457b:
	ld a, $10
	jr Jump_01_45b5

Func_01_457f:
	ld a, $30
	jr Jump_01_45b5

Func_01_4583:
	ld a, $40
	jr Jump_01_45b5

Func_01_4587:
	ld a, $50
	jr Jump_01_45b5

Func_01_458b:
	ld a, $60
	jr Jump_01_45b5

Func_01_458f:
	ld a, $70
	jr Jump_01_45b5

Func_01_4593:
	ld a, $80
	jr Jump_01_45b5

Func_01_4597:
	ld a, $90
	jr Jump_01_45b5

Func_01_459b:
	ld a, $a0
	jr Jump_01_45b5

Func_01_459f:
	ld a, $b0
	jr Jump_01_45b5

Func_01_45a3:
	ld a, $c0
	jr Jump_01_45b5

Func_01_45a7:
	ld a, $d0
	jr Jump_01_45b5

Func_01_45ab:
	ld a, $e0
	jr Jump_01_45b5

Func_01_45af:
	ld a, $f0
	jr Jump_01_45b5

Func_01_45b3:
	ld a, $20

Jump_01_45b5:
	ld h, b
	ld l, $2b
	ld [hl], a
	ld l, $57
	ld [hl], $00
	ret

Func_01_45be:
	ld h, b
	ld l, $57
	ld [hl], $00
	ret

Func_01_45c4:
	ld h, b
	ld a, [de]
	ld [wDAF7], a
	inc de
	ret

Func_01_45cb:
	ld h, b
	ld a, [wDAF7]
	ld c, a
	ld a, [de]
	add a, c
	ld [wDAF7], a
	inc de
	ret

Func_01_45d7:
	ld h, b
	ld l, $28
	ld [hl], $00
	ret

Func_01_45dd:
	ld h, b
	ld l, $28
	ld [hl], $0c
	ret

Func_01_45e3:
	ld h, b
	ld a, [de]
	ld l, $28
	ld [hl], a
	inc de
	ret

Func_01_45ea:
	ld h, b
	ld l, $28
	ld a, [de]
	add a, [hl]
	ld [hl], a
	inc de
	ret

Func_01_45f2:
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
	db $af, $e0, $26, $e0, $25, $e0, $10, $3e, $80, $e0, $1a, $3e, $ff, $e0, $24, $3e
	db $10

Func_01_46b2:
	ld l, a
	xor a, a
	ld h, a
	ld bc, Data_01_46f2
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

Data_01_46f2:
	db $01, $23, $45, $67, $89, $ab, $cd, $ef, $fe, $dc, $ba, $98, $76, $54, $32, $10
	db $02, $46, $8a, $ce, $ec, $a8, $64, $20, $02, $46, $8a, $ce, $ec, $a8, $64, $20
	db $00, $00, $00, $00, $00, $00, $00, $00, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $00, $00, $00, $00, $ff, $ff, $ff, $ff, $00, $00, $00, $00, $ff, $ff, $ff, $ff
	db $00, $00, $ff, $ff, $00, $00, $ff, $ff, $00, $00, $ff, $ff, $00, $00, $ff, $ff
	db $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
	db $00, $11, $22, $33, $44, $55, $66, $77, $88, $99, $aa, $bb, $cc, $dd, $ee, $ff
	db $ff, $ee, $dd, $cc, $bb, $aa, $99, $88, $77, $66, $55, $44, $33, $22, $11, $00
	db $ff, $00, $ee, $11, $dd, $22, $cc, $33, $bb, $44, $aa, $55, $99, $66, $88, $77
	db $80, $80, $f4, $80, $d7, $01, $d8, $01, $d9, $01, $00, $80, $80, $b4, $80, $d5
	db $01, $d6, $01, $00, $80, $80, $68, $80, $e0, $03, $00, $60, $00, $f0, $80, $90
	db $01, $94, $01, $98, $01, $9c, $01, $00, $80, $80, $d1, $80, $d5, $02, $00, $80
	db $80, $b1, $80, $d5, $04, $00, $ff, $80, $f0, $80, $98, $01, $88, $01, $90, $01
	db $80, $01, $00, $90, $00, $f0, $80, $e0, $02, $d0, $02, $e0, $02, $00, $80, $00
	db $f0, $80, $90, $03, $80, $01, $8c, $03, $80, $01, $88, $03, $80, $01, $84, $03
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $14, $41
	db $1b, $41, $5e, $41, $44, $41, $72, $41

SoundCommandPointers:
	dw Func_01_43c1
	dw Func_01_43d9
	dw Func_01_43e0
	dw Func_01_4412
	dw Func_01_4453
	dw Func_01_44c4
	dw Func_01_4395
	dw Func_01_43a2
	dw Func_01_43a9
	dw Func_01_435a
	dw Func_01_44f2
	dw Func_01_4503
	dw Func_01_4513
	dw Func_01_452d
	dw Func_01_4361
	dw Func_01_4361
	dw Func_01_4379
	dw Func_01_45c4
	dw Func_01_45cb
	dw Func_01_45e3
	dw Func_01_45ea
	dw Func_01_45f2
	dw Func_01_4509
	dw Func_01_457b
	dw Func_01_45b3
	dw Func_01_457f
	dw Func_01_4583
	dw Func_01_4587
	dw Func_01_458b
	dw Func_01_458f
	dw Func_01_4593
	dw Func_01_4597
	dw Func_01_459b
	dw Func_01_459f
	dw Func_01_45a3
	dw Func_01_45a7
	dw Func_01_45ab
	dw Func_01_45af
	dw Func_01_4437
	dw Func_01_443b
	dw Func_01_4443
	dw Func_01_4447
	dw Func_01_4428
	dw Func_01_44e2
	dw Func_01_44de
	dw Func_01_444b
	dw Func_01_44ea
	dw Func_01_444f
	dw 0
	dw Func_01_443f
	dw Func_01_44bf
	dw Func_01_43f1
	dw Func_01_43ed
	dw Func_01_43e9
	dw Func_01_456d
	dw Func_01_45be
	dw Func_01_44e6
	dw Func_01_44ba
	dw Func_01_4548
	dw Func_01_438d
	dw Func_01_4569
	dw Func_01_4565
	dw Func_01_44ae
	dw Func_01_43ff
	dw Func_01_440b
	dw Func_01_44ee
	dw 0
	dw Func_01_44f9
	dw Func_01_4556
	dw Func_01_4533
	dw Func_01_453e
	dw Func_01_454c
	dw Func_01_44a7
	dw Func_01_446d
	dw Func_01_44a0
	dw Func_01_449b
	dw Func_01_4496
	dw Func_01_4486
	dw Func_01_447b
	dw Func_01_45d7
	dw Func_01_45dd
	dw Func_01_453a

Data_01_48ae:
	baserom $04c3

Data_01_4d71:
	baserom $002b

Data_01_4d9c:
	baserom_rest
