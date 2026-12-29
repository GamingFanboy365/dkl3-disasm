IF _JP

SECTION "Bank 22", ROMX[$4000], BANK[$22]
	baserom $3741

Func_22_7741_JP:
	ld a, $01
	ldh [rVBK], a
	ld hl, $9c00
	ld a, $07
	ld b, $40
.l774c_jp:
	ld [hl+], a
	dec b
	jr nz, .l774c_jp
	xor a, a
	ldh [rVBK], a
	ret

Func_22_7754_JP:
	ld a, $01
	ldh [rVBK], a
	ld hl, $9c00
	ld a, $06
	ld b, $12
.l775f_jp:
	ld [hl+], a
	dec b
	jr nz, .l775f_jp
	ld a, $07
	ld [hl+], a
	ld [hl], a
	ld hl, $9c20
	ld a, $06
	ld b, $12
.l776e_jp:
	ld [hl+], a
	dec b
	jr nz, .l776e_jp
	ld a, $07
	ld [hl+], a
	ld [hl], a
	xor a, a
	ldh [rVBK], a
	ret

Func_22_777a_JP:
	ldh a, [rKEY1]
	bit 7, a
	ret nz
	ldh a, [rIE]
	push af
	xor a, a
	ldh [rIF], a
	ldh [rIE], a
	ldh a, [rP1]
	or a, $30
	ldh [rP1], a
	ldh a, [rKEY1]
	ld a, $01
	ldh [rKEY1], a
	ei
	di
	stop
	pop af
	ldh [rIE], a
	ret
	ds 2149, $00
ENDC
