SECTION "Bank 04", ROMX[$4000], BANK[$04]
IF _US || _PROTO
	db BANK(@)

Data_04_4001:
	baserom $0088

Data_04_4089:
	baserom $0003

Data_04_408c:
	baserom $0003

Data_04_408f:
	baserom $0003

Data_04_4092:
	baserom $0003

Data_04_4095:
	baserom $0003

Data_04_4098:
	baserom $000a

Func_04_40a2:
	ld hl, Data_04_408f
	call Func_04_4159
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr nz, .l40de
	ld a, $20
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ld a, $10
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr z, .l40df
.l40de:
	xor a, a
.l40df:
	ld [hFFA1], a
	ld hl, Data_04_408c
	call Func_04_4159
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, Data_04_4001
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	ld hl, Data_04_4089
	call Func_04_4159
	ld hl, Data_04_4098
	call Func_04_4159
	ret

Func_04_4115:
	ld a, [hl+]
	and a, a
	ret z

Func_04_4118:
	di
	ld c, $00
	ld b, a
	push af
	xor a, a
	ldh [c], a
	ld a, $30
	ldh [c], a
.l4122:
	ld a, [hl+]
	ld e, $08
	ld d, a
.l4126:
	ld a, $10
	bit 0, d
	jr nz, .l412e
	ld a, $20
.l412e:
	ldh [c], a
	ld a, $30
	ldh [c], a
	rr d
	dec e
	jr nz, .l4126
	dec b
	jr nz, .l4122
	pop af
	ld b, a
	ld a, $10
	sub a, b
	jr z, .l4151
	ld b, a
	sla b
	sla b
	sla b
.l4148:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	dec b
	jr nz, .l4148
.l4151:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	ei
	ret

Func_04_4159:
	call Func_04_4115
	ld c, $05
	jr Func_04_41b8

Func_04_4160:
	ld a, [hFFA1]
	and a, a
	ret nz
	di
	push hl
	ld hl, rLCDC
	res 7, [hl]
	pop hl
	ld a, $e4
	ldh [rBGP], a
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	push de
	ld a, [$4000]
	ld de, $9000
	call Func_00_3a55
	ld hl, $9800
	ld de, $000c
	ld a, $00
	ld c, $0d
.l418a:
	ld b, $14
.l418c:
	ld [hl+], a
	inc a
	dec b
	jr nz, .l418c
	add hl, de
	dec c
	jr nz, .l418a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	res 2, [hl]
	res 3, [hl]
	res 4, [hl]
	res 5, [hl]
	res 6, [hl]
	set 7, [hl]
	pop hl
	call Func_04_4115
	ld c, $05
	call Func_04_41b8
	ld hl, rLCDC
	res 7, [hl]
	ei
	ret

Func_04_41b8:
	ld de, $06d6
.l41bb:
	nop
	nop
	nop
	dec de
	ld a, d
	or a, e
	jr nz, .l41bb
	dec c
	jr nz, Func_04_41b8
	ret

Func_04_41c7:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, Data_04_4095
	call Func_04_4159
	ld a, $04
	ld [$2000], a
	ld hl, Data_04_47a2
	ld de, Data_04_423d
	call Func_04_4160
	ld hl, Data_04_5414
	ld de, Data_04_4240
	call Func_04_4160
	ld de, Data_04_4243
	ld hl, Data_04_5ffe
	call Func_04_4160
	ld hl, rLCDC
	res 7, [hl]
	ld hl, $9000
	ld bc, $03ff
	xor a, a
.l41fe:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec bc
	bit 7, b
	jr z, .l41fe
	ld hl, rLCDC
	set 7, [hl]
	set 0, [hl]
	ld c, $05
	call Func_04_41b8
	ld a, $ff
	ldh [rBGP], a
	ld hl, Data_04_4092
	jp Func_04_4159

Func_04_421d:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld a, b
	ld hl, Data_04_4245

Jump_04_4226:
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call Func_04_4159
	ret

Func_04_4232:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld a, b
	ld hl, Data_04_4283
	jr Jump_04_4226

Data_04_423d:
	baserom $0003

Data_04_4240:
	baserom $0003

Data_04_4243:
	baserom $0002

Data_04_4245:
	baserom $003e

Data_04_4283:
	baserom $043c

Func_04_46bf:
	ld d, a
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, wMapRowPointers
	ld a, $3e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld a, $68
	ld [hl+], a
	ld a, $01
	ld [hl+], a
	xor a, a
	ld [hl+], a
	push hl
	ld hl, Data_04_4746
	ld c, d
	ld b, $00
	add hl, bc
	add hl, bc
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	pop hl
	ld d, $12
.l46e5:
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
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec d
	jr nz, .l46e5
	ld a, $10
	ld hl, wMapRowPointers
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC610
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC620
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC630
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC640
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC650
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ret

Data_04_4746:
	baserom $005c

Data_04_47a2:
	baserom $0c72

Data_04_5414:
	baserom $0bea

Data_04_5ffe:
	baserom_rest
ELIF _REVA
	db BANK(@)

Data_04_4001:
	baserom $0088

Data_04_4089:
	baserom $0003

Data_04_408c:
	baserom $0003

Data_04_408f:
	baserom $0003

Data_04_4092:
	baserom $0003

Data_04_4095:
	baserom $0003

Data_04_4098:
	baserom $000a

Func_04_40a2:
	ld hl, Data_04_408f
	call Func_04_4159
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr nz, .l40de
	ld a, $20
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ld a, $10
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr z, .l40df
.l40de:
	xor a, a
.l40df:
	ld [hFFA1], a
	ld hl, Data_04_408c
	call Func_04_4159
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, Data_04_4001
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	ld hl, Data_04_4089
	call Func_04_4159
	ld hl, Data_04_4098
	call Func_04_4159
	ret

Func_04_4115:
	ld a, [hl+]
	and a, a
	ret z

Func_04_4118:
	di
	ld c, $00
	ld b, a
	push af
	xor a, a
	ldh [c], a
	ld a, $30
	ldh [c], a
.l4122:
	ld a, [hl+]
	ld e, $08
	ld d, a
.l4126:
	ld a, $10
	bit 0, d
	jr nz, .l412e
	ld a, $20
.l412e:
	ldh [c], a
	ld a, $30
	ldh [c], a
	rr d
	dec e
	jr nz, .l4126
	dec b
	jr nz, .l4122
	pop af
	ld b, a
	ld a, $10
	sub a, b
	jr z, .l4151
	ld b, a
	sla b
	sla b
	sla b
.l4148:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	dec b
	jr nz, .l4148
.l4151:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	ei
	ret

Func_04_4159:
	call Func_04_4115
	ld c, $05
	jr Func_04_41b8

Func_04_4160:
	ld a, [hFFA1]
	and a, a
	ret nz
	di
	push hl
	ld hl, rLCDC
	res 7, [hl]
	pop hl
	ld a, $e4
	ldh [rBGP], a
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	push de
	ld a, [$4000]
	ld de, $9000
	call Func_00_3a55
	ld hl, $9800
	ld de, $000c
	ld a, $00
	ld c, $0d
.l418a:
	ld b, $14
.l418c:
	ld [hl+], a
	inc a
	dec b
	jr nz, .l418c
	add hl, de
	dec c
	jr nz, .l418a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	res 2, [hl]
	res 3, [hl]
	res 4, [hl]
	res 5, [hl]
	res 6, [hl]
	set 7, [hl]
	pop hl
	call Func_04_4115
	ld c, $05
	call Func_04_41b8
	ld hl, rLCDC
	res 7, [hl]
	ei
	ret

Func_04_41b8:
	ld de, $06d6
.l41bb:
	nop
	nop
	nop
	dec de
	ld a, d
	or a, e
	jr nz, .l41bb
	dec c
	jr nz, Func_04_41b8
	ret

Func_04_41c7:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, Data_04_4095
	call Func_04_4159
	ld a, $04
	ld [$2000], a
	ld hl, Data_04_47a2
	ld de, Data_04_423d
	call Func_04_4160
	ld hl, Data_04_5414
	ld de, Data_04_4240
	call Func_04_4160
	ld de, Data_04_4243
	ld hl, Data_04_5ffe
	call Func_04_4160
	ld hl, rLCDC
	res 7, [hl]
	ld hl, $9000
	ld bc, $03ff
	xor a, a
.l41fe:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec bc
	bit 7, b
	jr z, .l41fe
	ld hl, rLCDC
	set 7, [hl]
	set 0, [hl]
	ld c, $05
	call Func_04_41b8
	ld a, $ff
	ldh [rBGP], a
	ld hl, Data_04_4092
	jp Func_04_4159

Func_04_421d:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld a, b
	ld hl, Data_04_4245

Jump_04_4226:
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call Func_04_4159
	ret

Func_04_4232:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld a, b
	ld hl, Data_04_4283
	jr Jump_04_4226

Data_04_423d:
	baserom $0003

Data_04_4240:
	baserom $0003

Data_04_4243:
	baserom $0002

Data_04_4245:
	baserom $003e

Data_04_4283:
	baserom $043c

Func_04_46bf:
	ld d, a
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, wMapRowPointers
	ld a, $3e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld a, $68
	ld [hl+], a
	ld a, $01
	ld [hl+], a
	xor a, a
	ld [hl+], a
	push hl
	ld hl, Data_04_4746
	ld c, d
	ld b, $00
	add hl, bc
	add hl, bc
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	pop hl
	ld d, $12
.l46e5:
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
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec d
	jr nz, .l46e5
	ld a, $10
	ld hl, wMapRowPointers
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC610
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC620
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC630
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC640
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC650
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ret

Data_04_4746:
	baserom $005c

Data_04_47a2:
	baserom $0c70

Data_04_5414:
	baserom $0be9

Data_04_5ffe:
	baserom_rest
ELIF _JPPROTO
	db BANK(@)

Data_04_4001:
	baserom $0088

Data_04_4089:
	baserom $0003

Data_04_408c:
	baserom $0003

Data_04_408f:
	baserom $0003

Data_04_4092:
	baserom $0003

Data_04_4095:
	baserom $0003

Data_04_4098:
	baserom $000a

Func_04_40a2:
	ld hl, Data_04_408f
	call Func_04_4159
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr nz, .l40de
	ld a, $20
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ld a, $10
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr z, .l40df
.l40de:
	xor a, a
.l40df:
	ld [hFFA1], a
	ld hl, Data_04_408c
	call Func_04_4159
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, Data_04_4001
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	call Func_04_4159
	ld hl, Data_04_4089
	call Func_04_4159
	ld hl, Data_04_4098
	call Func_04_4159
	ret

Func_04_4115:
	ld a, [hl+]
	and a, a
	ret z

Func_04_4118:
	di
	ld c, $00
	ld b, a
	push af
	xor a, a
	ldh [c], a
	ld a, $30
	ldh [c], a
.l4122:
	ld a, [hl+]
	ld e, $08
	ld d, a
.l4126:
	ld a, $10
	bit 0, d
	jr nz, .l412e
	ld a, $20
.l412e:
	ldh [c], a
	ld a, $30
	ldh [c], a
	rr d
	dec e
	jr nz, .l4126
	dec b
	jr nz, .l4122
	pop af
	ld b, a
	ld a, $10
	sub a, b
	jr z, .l4151
	ld b, a
	sla b
	sla b
	sla b
.l4148:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	dec b
	jr nz, .l4148
.l4151:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	ei
	ret

Func_04_4159:
	call Func_04_4115
	ld c, $05
	jr Func_04_41b8

Func_04_4160:
	ld a, [hFFA1]
	and a, a
	ret nz
	di
	push hl
	ld hl, rLCDC
	res 7, [hl]
	pop hl
	ld a, $e4
	ldh [rBGP], a
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	push de
	ld a, [$4000]
	ld de, $9000
	call Func_00_3a55
	ld hl, $9800
	ld de, $000c
	ld a, $00
	ld c, $0d
.l418a:
	ld b, $14
.l418c:
	ld [hl+], a
	inc a
	dec b
	jr nz, .l418c
	add hl, de
	dec c
	jr nz, .l418a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	res 2, [hl]
	res 3, [hl]
	res 4, [hl]
	res 5, [hl]
	res 6, [hl]
	set 7, [hl]
	pop hl
	call Func_04_4115
	ld c, $05
	call Func_04_41b8
	ld hl, rLCDC
	res 7, [hl]
	ei
	ret

Func_04_41b8:
	ld de, $06d6
.l41bb:
	nop
	nop
	nop
	dec de
	ld a, d
	or a, e
	jr nz, .l41bb
	dec c
	jr nz, Func_04_41b8
	ret

Func_04_41c7:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, Data_04_4095
	call Func_04_4159
	ld a, $04
	ld [$2000], a
	ld hl, Data_04_47a2
	ld de, Data_04_423d
	call Func_04_4160
	ld hl, Data_04_5414
	ld de, Data_04_4240
	call Func_04_4160
	ld de, Data_04_4243
	ld hl, Data_04_5ffe
	call Func_04_4160
	ld hl, rLCDC
	res 7, [hl]
	ld hl, $9000
	ld bc, $03ff
	xor a, a
.l41fe:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec bc
	bit 7, b
	jr z, .l41fe
	ld hl, rLCDC
	set 7, [hl]
	set 0, [hl]
	ld c, $05
	call Func_04_41b8
	ld a, $ff
	ldh [rBGP], a
	ld hl, Data_04_4092
	jp Func_04_4159

Func_04_421d:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld a, b
	ld hl, Data_04_4245

Jump_04_4226:
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call Func_04_4159
	ret

Func_04_4232:
	ld a, [hFFA1]
	and a, a
	ret nz
	ld a, b
	ld hl, Data_04_4283
	jr Jump_04_4226

Data_04_423d:
	baserom $0003

Data_04_4240:
	baserom $0003

Data_04_4243:
	baserom $0002

Data_04_4245:
	baserom $003e

Data_04_4283:
	baserom $043c

Func_04_46bf:
	ld d, a
	ld a, [hFFA1]
	and a, a
	ret nz
	ld hl, wMapRowPointers
	ld a, $3e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld a, $68
	ld [hl+], a
	ld a, $01
	ld [hl+], a
	xor a, a
	ld [hl+], a
	push hl
	ld hl, Data_04_4746
	ld c, d
	ld b, $00
	add hl, bc
	add hl, bc
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	pop hl
	ld d, $12
.l46e5:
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
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec d
	jr nz, .l46e5
	ld a, $10
	ld hl, wMapRowPointers
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC110
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC620
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC130
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC640
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ld a, $10
	ld hl, wC650
	call Func_04_4118
	ld c, $04
	call Func_04_41b8
	ret

Data_04_4746:
	baserom $005c

Data_04_47a2:
	baserom $0c71

Data_04_5414:
	baserom $0bea

Data_04_5ffe:
	baserom_rest
ELIF _JP
	ds 16384, $00
ENDC
