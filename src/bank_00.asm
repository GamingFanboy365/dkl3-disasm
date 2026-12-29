SECTION "Bank 00", ROM0[$0000]
IF _US
	db $dc, $73, $8a, $48, $24, $34, $12, $a9, $d0, $fe, $81, $76, $49, $f2, $82, $ff
	db $1e, $eb, $06, $42, $52, $7c, $04, $bd, $48, $86, $c0, $5b, $01, $d8, $48, $9b
	db $db, $4e, $27, $59, $9c, $36, $22, $cb, $01, $11, $35, $59, $10, $13, $a2, $7f
	db $bd, $b7, $05, $09, $22, $bf, $02, $79, $c3, $b0, $b9, $7f, $30, $a6, $91, $fb
ELIF _REVA
	db $00, $60, $80, $48, $00, $e6, $00, $b0, $41, $f4, $03, $f4, $40, $bc, $00, $5f
	db $ad, $8a, $00, $62, $00, $0a, $01, $10, $00, $25, $00, $29, $00, $50, $40, $de
	db $f7, $0c, $00, $11, $8c, $76, $00, $47, $01, $11, $01, $dd, $80, $37, $02, $bf
	db $8d, $55, $01, $80, $00, $bb, $8a, $71, $c3, $b0, $b9, $1d, $10, $02, $40, $ce
ELIF _PROTO
	db $01, $10, $02, $10, $03, $10, $04, $10, $05, $10, $06, $10, $07, $10, $08, $10
	db $09, $10, $0a, $10, $0b, $10, $0c, $10, $01, $10, $02, $10, $03, $10, $04, $10
	db $05, $10, $06, $10, $07, $10, $08, $10, $09, $10, $0a, $10, $0b, $10, $0c, $10
	db $01, $10, $02, $10, $03, $10, $04, $10, $c3, $b0, $b9, $10, $07, $10, $08, $10
ELIF _JPPROTO
	db $d4, $73, $80, $48, $20, $34, $02, $a9, $91, $e6, $81, $76, $01, $f6, $82, $ff
	db $1e, $aa, $0e, $66, $42, $bc, $05, $bd, $48, $87, $c0, $5b, $01, $d8, $48, $9b
	db $db, $4e, $24, $59, $98, $b6, $22, $c9, $21, $15, $21, $c9, $10, $13, $82, $7f
	db $bd, $b7, $05, $99, $20, $bf, $02, $79, $c3, $b0, $b9, $7f, $32, $a6, $81, $fb
ELIF _JP
	ds 64, $00
ENDC
	push hl
	ld hl, rLCDC
	set 1, [hl]
	pop hl
	reti
	jp Jump_00_360d
IF _US
	db $4f, $c0, $ce, $82, $7f
ELIF _REVA
	db $07, $40, $4c, $00, $f5
ELIF _PROTO
	db $10, $13, $10, $14, $10
ELIF _JPPROTO
	db $47, $c0, $4e, $82, $77
ELIF _JP
	db $00, $00, $00, $00, $00
ENDC
	reti
IF _US
	db $ff, $02, $b3, $42, $1e, $00, $fb, $d9, $74, $1b, $5b, $06, $30, $10, $7f, $dd
	db $3b, $08, $e6, $58, $1b, $21, $d4, $28, $c6, $91, $c1, $8c, $c2, $8a, $c6, $ee
	db $53, $0c, $ec, $70, $38, $25, $bb, $23, $3b, $01, $6c, $03, $f1, $11, $fc, $21
	db $6b, $20, $71, $20, $a8, $3c, $5f, $02, $1d, $1a, $fa, $10, $3f, $01, $d5, $54
	db $3f, $15, $96, $89, $ba, $64, $76, $06, $d7, $3e, $5d, $4e, $bb, $20, $bf, $75
	db $ee, $b9, $f9, $84, $35, $04, $d3, $09, $fd, $34, $df, $5e, $f4, $07, $fe, $b4
	db $bc, $86, $f4, $ba, $1b, $45, $a8, $5c, $b9, $26, $ae, $42, $b1, $01, $52, $bd
	db $7c, $29, $bc, $08, $15, $1b, $da, $01, $eb, $51, $ff
	db $02, $39, $b9, $5e, $1b, $7f, $a8, $3a, $0c, $eb, $94, $6f, $00, $77, $a5, $7f
	db $54, $f9, $ac, $ff
	db $03, $5d, $89, $b7, $22, $6e, $a0, $a5, $81, $de, $21, $f6, $0c, $57, $40, $b7
	db $3f, $dd, $91, $ff, $85, $c7, $28, $d6, $00, $fd, $9c, $6e, $e0, $ff, $77, $45
ELIF _REVA
	db $d4, $00, $11, $00, $5c, $00, $60, $d9, $a0, $00, $1c, $00, $b0, $00, $73, $d9
	db $5b, $00, $64, $08, $7a, $40, $d2, $08, $82, $00, $05, $1a, $01, $00, $fe, $ef
	db $50, $08, $ac, $60, $19, $00, $d6, $41, $12, $00, $86, $81, $13, $00, $de, $00
	db $e8, $3e, $70, $22, $44, $2f, $df, $97, $77, $36, $62, $76, $7b, $09, $7f, $d4
	db $3a, $df, $be, $cf, $bb, $65, $be, $db, $fb, $ab, $fd, $0e, $fb, $2b, $be, $f7
	db $ef, $3d, $fb, $73, $7f, $0c, $1b, $0c, $f7, $3c, $cf, $5f, $f7, $0f, $df, $b9
	db $ff, $ee, $fc, $b4, $df, $4e, $a2, $5d, $ef, $76, $e8, $d3, $bb, $3d, $ff, $b7
	db $ee, $69, $e8, $d2, $3f, $97, $ea, $85, $e9, $7b, $fb, $06, $fb, $ba, $da, $57
	db $5f, $b8, $fa, $4c, $fb, $ba, $ef, $30, $bf, $bf, $7f, $dd, $f9, $ad, $ff
	db $cb, $7f, $9b, $f7, $f6, $ff, $93, $bd, $f1, $fd, $7f, $ff, $f1, $57, $c9, $ff
	db $ef, $ef, $65, $ff, $85, $d7, $28, $76, $63, $6b, $5f, $ee, $ee, $f7, $77, $f7
ELIF _PROTO
	db $10, $16, $10, $17, $10, $18, $10, $d9, $10, $0e, $10, $0f, $10, $10, $10, $11
	db $10, $12, $10, $13, $10, $14, $10, $15, $10, $16, $10, $17, $10, $18, $10, $0d
	db $10, $0e, $10, $0f, $10, $10, $10, $11, $10, $12, $10, $13, $10, $14, $10, $19
	db $10, $1a, $10, $1b, $10, $1c, $10, $1d, $10, $1e, $10, $1f, $10, $20, $10, $21
	db $10, $22, $10, $23, $10, $24, $10, $19, $10, $1a, $10, $1b, $10, $1c, $10, $1d
	db $10, $1e, $10, $1f, $10, $20, $10, $21, $10, $22, $10, $23, $10, $24, $10, $19
	db $10, $1a, $10, $1b, $10, $1c, $10, $1d, $10, $1e, $10, $1f, $10, $20, $10, $25
	db $10, $26, $10, $27, $10, $28, $10, $29, $14, $2a, $14, $2b, $14, $2c, $14, $2d
	db $14, $2e, $14, $2b, $14, $2c, $14, $2d, $14, $2c, $14, $2d, $14, $2e, $14, $2f
	db $14, $30, $14, $2b, $14, $2c, $14, $2d, $14, $2e, $14, $2f, $14, $30, $14, $2b
	db $14, $2c, $14, $31, $14, $32, $14, $33, $10, $34, $10, $35, $10, $36, $10
ELIF _JPPROTO
	db $d7, $02, $b3, $02, $1e, $00, $eb, $d9, $34, $19, $d9, $8a, $18, $10, $7f, $dd
	db $2a, $08, $ac, $50, $4b, $21, $d4, $08, $c6, $94, $c1, $8c, $c7, $82, $c6, $ef
	db $53, $2c, $ac, $30, $38, $25, $bb, $82, $3b, $00, $64, $83, $f1, $11, $fe, $00
	db $6b, $20, $51, $20, $ab, $2c, $de, $02, $3d, $1a, $7a, $10, $3d, $01, $d5, $56
	db $3b, $97, $96, $89, $ab, $74, $7f, $06, $df, $3e, $7f, $4f, $bf, $22, $bf, $f5
	db $ee, $b9, $fd, $86, $b7, $04, $d3, $0d, $fd, $34, $dd, $3e, $f4, $2f, $ff, $b4
	db $ef, $b6, $f4, $ba, $5b, $47, $a2, $54, $b3, $a6, $ae, $52, $b3, $01, $d6, $bf
	db $fc, $29, $b8, $08, $35, $13, $c8, $01, $eb, $51, $bd, $02, $b9, $b9, $5f, $9b
	db $7f, $a8, $3a, $0c, $eb, $96, $6f, $00, $75, $ad, $7f, $54, $f1, $ac, $ff
	db $03, $5d, $8b, $b7, $23, $7e, $24, $b7, $80, $de, $21, $fe, $4c, $d7, $48, $27
	db $7f, $cf, $91, $fe, $05, $c6, $28, $d6, $04, $7f, $9c, $7e, $e0, $ff, $77, $e5
ELIF _JP
	db $00, $00, $00, $00, $00, $00, $00, $d9, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
ENDC
	nop
	jp Start
	cartridge_header

Start:
	ld sp, wDFFF
IF _JP
	cp a, $11
	ld a, $23
	ld [$2000], a
	jp nz, Jump_23_6c47_jp
ENDC
	jp Jump_00_37a3

Jump_00_0156:
	ld a, $03
IF _PROTO
	ld [$2000], a
	call Func_03_759e
	ld a, $05
ELIF _JP
	ld [$2000], a
	call Func_03_759e
	ld a, $22
ENDC
	ld [$2000], a
IF _US || _REVA || _JPPROTO
	call Func_03_759e
	ld a, $04
ELIF _PROTO
	call Func_05_59db
	ld a, $04
ELIF _JP
	call Func_22_777a_JP
	ld a, $06
ENDC
	ld [$2000], a
IF !_JP
	call Func_04_40a2
	call Func_04_41c7
ELIF _JP
	call Func_06_7f29_JP
ENDC

Jump_00_0169:
	ld sp, wDFFF
IF !_JP
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	call Func_00_3837
IF !_JP
	ldh a, [hFFA1]
	and a, a
	ld a, $1b
	jr nz, .l017a
	cpl
.l017a:
	ldh [hFFEF], a
.l017c:
	ld a, $05
ELIF _JP
.l0181_jp:
	ld a, $24
ENDC
	ld [$2000], a
IF !_JP
	call Func_05_6123
.l0184:
	ld a, $05
ELIF _JP
	call Func_24_5845_JP
.l0189_jp:
	ld a, $23
ENDC
	ld [$2000], a
IF !_JP
	call Func_05_4052
ELIF _JP
	call Func_23_6ceb_JP
ENDC
	ldh a, [hFFF9]
	bit 0, a
	jr z, .l019f
	xor a, a
	ldh [hFFAE], a
	ld a, $05
	ld [$2000], a
	call Func_05_5d16
IF !_JP
	jr .l0184
ELIF _JP
	jr .l0189_jp
ENDC
.l019f:
	xor a, a
	ldh [hFFAF], a
	ld a, $02
IF !_PROTO
	ld [$2000], a
	call Func_02_7c50
	ld a, $05
ENDC
	ld [$2000], a
IF _US || _REVA
	call Func_05_59d4
ELIF _PROTO
	call Func_02_7c50
ELIF _JAPANESE
	call Func_05_61c9_JPProto
ENDC
.l01b2:
	ld a, $05
	ld [$2000], a
	call Func_05_5702
IF _ENGLISH
	ld a, $05
	ld [$2000], a
ENDC
	call Func_05_63d0
.l01c2:
	xor a, a
	ld [wC5B5], a
	dec a
	ldh [hFFA7], a
.l01c9:
	ld a, $02
	ld [$2000], a
IF _ENGLISH
	call Func_02_5b5a
ELIF _JAPANESE
	call Func_02_5b5a_JPProto
ENDC
	ldh a, [hFFA6]
	cp a, $ff
	jr z, .l01c2
	cp a, $fd
	jr nz, .l01e5
IF _ENGLISH
	ld a, $02
	ld [$2000], a
ENDC
	call Func_02_6e2c
	jr .l01c2
.l01e5:
	cp a, $fe
	jr nz, .l01f3
IF _ENGLISH
	ld a, $02
	ld [$2000], a
ENDC
	call Func_02_6ce3
	jr .l01c2
IF !_JP
.l01f3:
	call Func_00_022d
ELIF _JP
.l01f3:
	call Func_00_0237
ENDC
	ld a, [wC5B8]
	and a, a
	jr nz, .l020c
	ldh a, [hFFAA]
	and a, a
	jr nz, .l01c9
	ld a, $03
	ld [$2000], a
	call Func_03_7624
IF !_JP
	jp .l017c
ELIF _JP
	jp .l0181_jp
ENDC
.l020c:
	ld a, $02
	ld [$2000], a
	call Func_02_7c41
	ld a, $05
	ld [$2000], a
	call Func_05_4001
	ldh a, [hFFA6]
	cp a, $28
	jr nz, .l01b2
IF _ENGLISH
	jr .l01c9

Func_00_0224:
	call Func_00_022d
	ld a, $05
ELIF _JPPROTO
	jp .l01c9

Func_00_0224:
	call Func_00_022d
	ld a, $05
ELIF _JP
	jp .l01c9

Func_00_0224:
	call Func_00_0237
	ld a, $23
ENDC
	ld [$2000], a
	ret
IF !_JP

Func_00_022d:
	ld b, $05
	ld a, $04
	ld [$2000], a
	call Func_04_4232
ENDC

Func_00_0237:
	xor a, a
	ldh [hFFDF], a
	ldh a, [hFFA6]
	cp a, $24
	jr c, .l0244
	ld a, $01
	ldh [hFFDF], a
.l0244:
	ldh a, [hFFDF]
	and a, a
IF !_JP
	jr z, .l025e
ELIF _JP
	jr z, .l0268
ENDC
	ld a, $01
	ldh [hFFAD], a
	call Func_00_378a
IF !_JP
	ld b, $04
	call Func_04_421d
	ld b, $05
	call Func_04_421d
ENDC
	ld b, $08
	jr .l026a
IF !_JP
.l025e:
	ld b, $02
	call Func_04_421d
	ld b, $03
	call Func_04_421d
ENDC
.l0268:
	ld b, $00
.l026a:
	call Func_00_0595
	ld a, $05
	ld [$2000], a
	call Func_05_4a64
	ld hl, $9c00
	ld d, $0c
	call Func_00_397b
	xor a, a
	ld [wDF23], a
	ldh a, [hFFA6]
	call Func_00_3055
	ldh a, [hFFA6]
	ld b, a
	ldh a, [hFFA7]
	cp a, b
	ld b, $00
	jr nz, .l0297
	ldh a, [hFFA8]
	ld [wDF23], a
	ld b, $01
.l0297:
	ldh a, [hFFAC]
	call Func_00_11c6
	ld c, $00
	ldh a, [hFFA6]
	cp a, $22
	jr z, .l02a8
	cp a, $19
	jr nz, .l02b0
.l02a8:
	ld b, a
	ldh a, [hFFA7]
	cp a, b
	jr z, .l02b0
	ld c, $02
.l02b0:
	ld a, c
	ld [wDF9D], a
	ld hl, wDF62
	res 3, [hl]
	ld hl, sA31C
	ldh a, [hFFA6]
	add a, l
	ld l, a
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, b
	ldh [hFFE9], a
	ld a, $ff
	ld [wC5EC], a
.l02d2:
	ld a, $01
	ld [wC5BB], a
	call Func_00_0636
	call Func_00_1d64
	ld a, $05
	ld [$2000], a
	call Func_05_542f
	call Func_00_33ba
	call Func_00_2609
	call Func_00_336d
	ld a, $05
	ld [$2000], a
	call Func_05_4c67
	call Func_05_4d53
	call Func_05_4e6c
	call Func_05_4779
	call Func_05_4444
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $06
	ld [wDFA1], a
	ld a, [wDF00]
	cp a, $04
	jr nz, .l031b
	ld hl, wDF0F
	ld a, $ba
	ld [hl+], a
.l031b:
	ld a, [wDF9D]
	and a, a
	jr z, .l033e
	ld a, [wDE9E]
	cp a, $05
IF !_JP
	jr c, .l033e
	ld a, [wDE9E]
	cp a, $06
	jr nc, .l033e
ELIF _JP
	jr nz, .l033e
ENDC
	xor a, a
	ldh [hFFEB], a
	ld a, [wDF9D]
	dec a
	ld [wDF9D], a
IF !_JP
	ld b, $6f
	call Func_00_3909
ENDC
.l033e:
	call Func_00_2231
	call Func_00_386b
	ld a, $05
	ld [$2000], a
IF !_JPPROTO
	call Func_05_426a
ELIF _JPPROTO
	call Func_05_4258
ENDC
	call Func_05_46d9
	call Func_05_467e
	call Func_00_39d6
	call Func_00_064d
	call Func_00_1c78
	ld a, $05
	ld [$2000], a
	call Func_05_44b9
	call Func_05_48bf
	call Func_00_06ec
	ld a, $05
	ld [$2000], a
	call Func_05_542f
	call Func_00_0d9e
	call Func_00_14ab
	call Func_00_2da6
	call Func_00_1e02
	ld a, $05
	ld [$2000], a
	call Func_05_4c0a
	call Func_05_4c7e
	call Func_05_4dbb
IF !_JP
	call Func_05_47f4
	call Func_05_477a
	call Func_00_338a
ELIF _JP
	call Func_05_47f8
	call Func_00_338a
ENDC
	ld a, $05
	ld [$2000], a
	call Func_05_46ca
	call Func_05_56b7
	call Func_05_5c6c
	call Func_05_4a89
	call Func_05_4a4f
	call Func_05_4a40
	call Func_00_0612
	call Func_00_05a4
	ld a, $05
	ld [$2000], a
IF _ENGLISH
	call Func_05_4258
ELIF _JAPANESE
	call Func_05_4a94_JPProto
ENDC
	ld a, [wDF5A]
	and a, a
	jp z, .l031b
	ld a, $05
	ld [$2000], a
	call Func_05_4a26
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
IF !_JP
	ld hl, rLCDC
	res 1, [hl]
ENDC
	ld a, $00
IF !_JP
	call Func_00_39e7
	call Func_00_3a31
	call Func_00_39ba
ELIF _JP
	call Func_00_39e7
	call Func_00_3a31
ENDC
	ld hl, rLCDC
	res 5, [hl]
	res 1, [hl]
	xor a, a
	ld [wC5F5], a
IF !_JP
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ld a, $05
	ld [$2000], a
	call Func_05_5aaa
IF _ENGLISH
	ld a, $05
	ld [$2000], a
ENDC
	call Func_05_4e8b
	ld a, [wC5B1]
	inc a
	jr nz, .l0438
	ld a, [wC5EC]
	cp a, $fe
	jr z, .l040e
	inc a
	jr nz, .l043d
.l040e:
	ld a, [wDF6E]
	and a, a
	jr z, .l041d
	ld a, $05
	ld [$2000], a
	call Func_05_41d4
	ret
.l041d:
	ld bc, sA31C
	ldh a, [hFFA6]
	add a, c
	ld c, a
	ld a, $0a
	ld [$0000], a
	ldh a, [hFFE9]
	ld [bc], a
	xor a, a
	ld [$0000], a
	ld hl, hFFAA
	ld a, [hl]
	and a, a
	ret z
	dec [hl]
	ret
.l0438:
	dec a
	cp a, $03
	jr c, .l049c
.l043d:
	ld a, [wDF6E]
	and a, a
	jr z, .l046f
	ldh a, [hFFA5]
	ld b, a
	ld c, $08
	and a, a
	jr z, .l0453
	ld c, $10
	cp a, $01
	jr z, .l0453
	ld c, $20
.l0453:
	ldh a, [hFFE9]
	or a, c
	ld c, a
	ld e, $00
	ld d, $03
.l045b:
	bit 3, a
	jr z, .l0460
	inc e
.l0460:
	srl a
	dec d
	jr nz, .l045b
	ldh a, [hFFEA]
	cp a, e
	jr nz, .l046c
	set 6, c
.l046c:
	ld a, c
	ldh [hFFE9], a
.l046f:
	ld a, [wC5EC]
	cp a, $01
	jr nz, .l047a
	ldh a, [hFFED]
	ldh [hFFAB], a
.l047a:
	ld a, [wDF00]
	push af
	ld a, $05
	ld [$2000], a
	call Func_05_4a64
	ldh a, [hFFA4]
	call Func_00_3055
	ldh a, [hFFA5]
	add a, $02
	ld b, a
	pop af
	call Func_00_11c6
	ld a, $fe
	ld [wC5EC], a
	jp .l02d2
.l049c:
	ldh [hFFA5], a
	ld hl, wC5AA
	add a, l
	ld l, a
	ld a, [hl]
	cp a, $ff
	jr nz, .l04a9
	xor a, a
.l04a9:
	set 7, a
	ld b, a
	ld a, [wDF00]
	push af
	push bc
	ld a, $05
	ld [$2000], a
	call Func_05_4a64
	ldh a, [hFFA6]
	ldh [hFFA4], a
	pop af
	push af
	call Func_00_31df
	ld a, $05
	ld [$2000], a
IF !_JP
	call Func_05_61fc
ELIF _JP
	call Func_05_6123
ENDC
	pop af
	call Func_00_3055
	call Func_00_378a
IF !_JP
	ld b, $02
	ld a, $04
	ld [$2000], a
	call Func_04_421d
	ld b, $03
	call Func_04_421d
ENDC
	ld b, $00
	pop af
	call Func_00_11c6
	jp .l02d2
IF _JAPANESE

Func_00_04d6_JPProto:
	ld a, $1f
	ld [$2000], a
	call Func_1f_659f_JPProto
	jr Jump_00_04fb

Func_00_04e0_JPProto:
	ld a, $05
	ld [$2000], a
	call Func_05_631a
	jr Jump_00_0509
ENDC

Func_00_04e9:
	ld a, $02
	ld [$2000], a
	call Func_02_7ee5
	jr Jump_00_04fb

Func_00_04f3:
	ld a, $02
	ld [$2000], a
IF _ENGLISH
	call Func_02_5b5a
ELIF _JAPANESE
	call Func_02_5b5a_JPProto
ENDC

Jump_00_04fb:
	ld a, $05
IF _JAPANESE
	jr Jump_00_050b

Func_00_0500_JPProto:
	ld a, $1f
ENDC
	ld [$2000], a
IF _JAPANESE
	call Func_1f_5600_JPProto
	jr Jump_00_0509

Func_00_050a_JPProto:
	ld a, $1f
	ld [$2000], a
	call Func_1f_57d6_JPProto
	ret

Func_00_0513_JPProto:
	call Func_00_050a_JPProto
	jr Jump_00_04fb

Func_00_0518_JPProto:
	call Func_00_050a_JPProto
	ld a, $03
	jr Jump_00_050b

Func_00_051f_JPProto:
	call Func_00_0529_JPProto
	jr Jump_00_0509

Func_00_0524_JPProto:
	call Func_00_0529_JPProto
	jr Jump_00_04fb

Func_00_0529_JPProto:
	ld a, $1f
	ld [$2000], a
	call Func_1f_56e8_JPProto
ENDC
	ret

Func_00_0501:
	ld a, $05
	ld [$2000], a
	call Func_05_5d16

Jump_00_0509:
	ld a, $02

Jump_00_050b:
	ld [$2000], a
	ret

Func_00_050f:
	ld a, $03
	ld [$2000], a
	call Func_03_755b
	jr Jump_00_0509

Func_00_0519:
	ld a, $03
	ld [$2000], a
	call Func_03_78fd
	jr Jump_00_0509

Func_00_0523:
	ld a, $03
	ld [$2000], a
	call Func_03_7694
	jr Jump_00_0509

Func_00_052d:
	push bc
	ldh a, [rLY]
IF !_JP
	cp a, $20
ELIF _JP
	cp a, $08
ENDC
	jr c, .l053d
	cp a, $91
	jr nc, .l053d
	ld b, $91
	call Func_00_3655
.l053d:
	ld a, [wC5B1]
	cp a, $03
	jr nz, .l0566
	ld a, [wDF5A]
	and a, a
	jr z, .l0566
	ld a, [wDF13]
	cp a, $a3
	jr nz, .l0566
	ld a, $80
	ld [wDF13], a
	ld a, $05
	ld [$2000], a
	call Func_05_477b
	call Func_00_39d6
	call Func_00_064d
	pop bc
	ret
.l0566:
	ld a, $05
	ld [$2000], a
	call Func_05_477b
	call Func_00_386b
	ld a, $05
	ld [$2000], a
IF !_JPPROTO
	call Func_05_426a
ELIF _JPPROTO
	call Func_05_4258
ENDC
	call Func_00_39d6
	call Func_00_064d
	call Func_00_06ec
	call Func_00_14ab
	ld a, $05
	ld [$2000], a
	call Func_05_46ca
	call Func_05_56b7
	call Func_05_5c6c
	pop bc
	ret

Func_00_0595:
	ld a, $80
	sub a, b
	ldh [hFFE6], a
	ld a, $0e
	add a, b
	ldh [hFFE7], a
	add a, $09
	ldh [hFFE8], a
	ret

Func_00_05a4:
	ld a, [wDF69]
	and a, a
	ret nz
	ld a, [wDEA2]
	bit 2, a
	ret z
	ld hl, wDF13
	ld a, [hl]
	and a, $7f
	cp a, $23
	jr z, .l05bb
	and a, a
	ret nz
.l05bb:
	ldh a, [hFFAD]
	and a, a
	ret z
	ld l, $00
	ld a, [hl]
	and a, $fe
	ret nz
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	call Func_00_12c6
	call Func_00_1285
	ld hl, hFFAC
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld hl, wDF13
	ld a, $ab
	ld [hl], a
	ld a, $0e
	ld [wDF57], a
	ld a, $01
	ld [wDF6B], a
	ret

Func_00_05e9:
	ld c, a
	ld a, [$4000]
	push af
	ld a, c
	push af
	call Func_00_12c6
	call Func_00_1285
	pop af
	cp a, $07
	jr z, .l0600
	ld a, $01
	ld [wDF6B], a
.l0600:
	ld a, [wDF00]
	cp a, $07
	jr z, .l060d
	ld hl, wDF30
	ld a, $3c
	ld [hl], a
.l060d:
	pop af
	ld [$2000], a
	ret

Func_00_0612:
	ld hl, wDF6A
	ld a, [hl]
	and a, a
	ret z
	dec [hl]
	dec a
	ret nz
IF !_JP
	ldh a, [hFFEF]
	ldh [hFFEE], a
	ld a, [wDF62]
	bit 7, a
	jr nz, .l062b
	ld b, $1b
	call Func_00_3909
.l062b:
	ld b, $6c
	call Func_00_3913
	ld b, $1c
	call Func_00_391d
ELIF _JP
	ld b, $91
	call Func_00_3655
	call Func_00_3bae_JP
	ld a, [$4000]
	push af
	ld a, $06
	ld [$2000], a
	call Func_06_7f29_JP
	pop af
	ld [$2000], a
ENDC
	ret

Func_00_0636:
	ld a, $05
	ld [wDF6A], a
IF !_JP
	ld b, $ff
	call Func_00_3909
	ldh [hFFEE], a
	ld b, $ff
	call Func_00_3913
	ld b, $ff
	call Func_00_391d
ENDC
	ret

Func_00_064d:
	ld a, [wDF56]
	and a, a
	jr z, .l065b
	ld l, a
	call Func_00_3a0a
	xor a, a
	ld [wDF56], a
.l065b:
	ld a, [wDF57]
	and a, a
	jr z, .l0669
	ld l, a
	call Func_00_3a25
	xor a, a
	ld [wDF57], a
.l0669:
	ld a, [wDF58]
	and a, a
	jr z, .l0677
	ld l, a
	call Func_00_3a29
	xor a, a
	ld [wDF58], a
.l0677:
	ld a, [wDF59]
	and a, a
	ret z
	ld l, a
	xor a, a
	ld [wDF59], a
	jp Jump_00_3a2d

Func_00_0684:
	ld a, [de]
	inc de
	cp a, $ff
	ret z
	sub a, $20
	ret c
	push hl
	ld hl, Data_00_06aa
	add a, l
	jr nc, .l0694
	inc h
.l0694:
	ld l, a
	ld a, [hl]
	pop hl
	bit 7, a
	jr nz, .l069f
	add a, c
	ld [hl+], a
	jr Func_00_0684
.l069f:
	cp a, $ff
	jr nz, .l06a6
	inc hl
	jr Func_00_0684
.l06a6:
	xor a, a
	ld [hl+], a
	jr Func_00_0684

Data_00_06aa:
	db $ff, $25, $ff, $fe, $ff, $26, $ff, $27, $ff, $ff, $ff, $ff, $28, $2a, $29, $24
	db $1a, $1b, $1c, $1d, $1e, $1f, $20, $21, $22, $23, $2b, $2c, $ff, $ff, $ff, $2d
	db $2e, $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $ff, $ff, $32, $ff, $2f
	db $ff, $30

Func_00_06ec:
	ld hl, wDF69
	ld a, [hl]
	and a, a
	jr z, .l06f5
	dec [hl]
	ret
.l06f5:
	call Func_00_2570
	call Func_00_0ef8
	call Func_00_1120
	ld a, $05
	ld [$2000], a
	call Func_05_4b78
	xor a, a
	ld [wC5C2], a
	ld [wC5C3], a
	ld [wC5C1], a
	ld a, $05
	ld [$2000], a
	call Func_05_5cbc
	call Func_00_071c
	ret

Func_00_071c:
	ld a, $02
	ld [$2000], a
	ld a, [wDF6A]
	and a, a
	jr z, .l072b
	xor a, a
	ld [wDEA1], a
.l072b:
	ld a, [wDEA1]
	ld b, a
	ld a, [wDEA2]
	ld c, a
	ld hl, wDF09
	bit 0, [hl]
	jr z, .l075a
	ld a, b
	and a, $cf
	bit 4, b
	jr z, .l0743
	set 5, a
.l0743:
	bit 5, b
	jr z, .l0749
	set 4, a
.l0749:
	ld b, a
	ld a, c
	and a, $cf
	bit 4, c
	jr z, .l0753
	set 5, a
.l0753:
	bit 5, c
	jr z, .l0759
	set 4, a
.l0759:
	ld c, a
.l075a:
	ld a, b
	ld [wDEA4], a
	ld a, c
	ld [wDEA5], a
	ld l, $13
	ld a, [hl]
	and a, $7f
	add a, a
	ld c, a
	ld b, $00
	ld hl, .l077a
	push hl
	ld hl, wDF5D
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl
.l077a:
	ld l, $1a
	res 0, [hl]
	ld l, $13
	ld a, [hl]
	and a, $7f
	jr z, .l078d
	cp a, $1a
	jr z, .l078d
	ld l, $1a
	res 1, [hl]
.l078d:
	ld l, $29
	cp a, $04
	jr z, .l0795
	res 1, [hl]
.l0795:
	cp a, $01
	jr z, .l079b
	res 3, [hl]
.l079b:
	ld de, wDF13
	ld a, [de]
	bit 7, a
	jr z, .l07c0
	and a, $7f
	ld [de], a
	add a, a
	ld c, a
	ld b, $00
	ld hl, wDF5F
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	xor a, a
	ld e, $1c
	ld [de], a
	ld a, [hl+]
	ld l, [hl]
	ld e, $16
	ld [de], a
	inc e
	ld a, l
	ld [de], a
	inc e
	xor a, a
	ld [de], a
.l07c0:
	ld a, $05
	ld [$2000], a
	call Func_05_449a
	ld a, $02
	ld [$2000], a
	call Func_00_1308
	ld a, $05
	ld [$2000], a
	call Func_05_4f18
	ld hl, wDF9F
	inc [hl]
	ld a, $02
	ld [$2000], a
	ld hl, wDF13
	ld a, [hl]
	and a, $7f
	cp a, $17
	jr nz, .l07f1
	ld l, $1b
	ld a, $0a
	ld [hl], a
	ret
.l07f1:
	ld l, $12
	ld c, [hl]
	ld l, $1e
	ld d, [hl]
	ld l, $1a
	bit 1, [hl]
	jr z, .l07ff
	ld d, $00
.l07ff:
	ld l, $1a
	bit 1, [hl]
	jr nz, .l0811
	ld l, $12
	ld a, [hl]
	and a, $0c
	jr z, .l0811
	ld a, [wDF9C]
	add a, d
	ld d, a
.l0811:
	ld l, $00
	ld a, [hl]
	cp a, $07
	jr nz, .l0824
	ld b, $35
	ld l, $0e
	bit 7, [hl]
	jr z, .l083b
	ld b, $03
	jr .l083b
.l0824:
	ld l, $15
	bit 1, [hl]
	jr nz, .l0830
	bit 0, [hl]
	ld l, $2d
	jr nz, .l0832
.l0830:
	ld l, $2e
.l0832:
	ld b, [hl]
	ld l, $2a
	ld a, [hl]
	and a, a
	jr z, .l083b
	ld b, $05
.l083b:
	ld a, b
	ld [wDEAB], a
	swap a
	and a, $0f
	ld b, a
	ld a, [wDE9E]
	and a, b
	jr z, .l0851
	ld l, $10
	ld b, $00
	ld a, [hl-]
	jr .l088b
.l0851:
	ld l, $10
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	add a, d
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l0862
	sub a, b
	jr .l0875
.l0862:
	sub a, b
	bit 7, b
	jr nz, .l086f
	bit 7, a
	jr nz, .l0875
	ld a, $80
	jr .l0875
.l086f:
	bit 7, a
	jr z, .l0875
	ld a, $7f
.l0875:
	and a, a
	jr z, .l088b
	ld e, a
	ld a, [wDEAB]
	and a, $0f
	jr z, .l0885
.l0880:
	sra e
	dec a
	jr nz, .l0880
.l0885:
	ld a, e
	and a, a
	jr nz, .l088b
	ld a, $01
.l088b:
	add a, b
	ld d, a
	inc l
	ld [hl+], a
	ld l, $27
	ld a, [hl]
	and a, a
	jr z, .l08b7
	dec a
	ld [hl], a
	and a, a
	jr z, .l08b7
	ld l, $00
	ld a, [hl]
	cp a, $06
	jr nz, .l08aa
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $03
	jr z, .l08b1
.l08aa:
	ld a, [wDEA4]
	bit 0, a
	jr z, .l08b7
.l08b1:
	ld l, $11
	ld a, [hl-]
	ld e, a
	jr .l08fa
.l08b7:
	ld l, $11
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	bit 1, c
	jr z, .l08c3
	add a, $46
.l08c3:
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l08cd
	sub a, b
	jr .l08e0
.l08cd:
	sub a, b
	bit 7, b
	jr nz, .l08da
	bit 7, a
	jr nz, .l08e0
	ld a, $80
	jr .l08e0
.l08da:
	bit 7, a
	jr z, .l08e0
	ld a, $7f
.l08e0:
	and a, a
	jr z, .l08f5
	bit 7, a
	jr nz, .l08ef
	cp a, $05
	jr c, .l08f5
	ld a, $04
	jr .l08f5
.l08ef:
	cp a, $fd
	jr nc, .l08f5
	ld a, $fd
.l08f5:
	add a, b
	ld e, a
	cp a, b
	inc l
	ld [hl-], a
.l08fa:
	ld l, $0c
	ld a, [hl]
	add a, d
	ld d, a
	and a, $0f
	ld [hl+], a
	sra d
	sra d
	sra d
	sra d
	ld a, [hl]
	add a, e
	ld e, a
	and a, $0f
	ld [hl], a
	sra e
	sra e
	sra e
	sra e
	ld l, $12
	ld a, [hl]
	ld [wDEBE], a
	ld l, $1a
	bit 3, a
	jp nz, Jump_00_0d43
	bit 2, a
	jp nz, Jump_00_0c06
	ld l, $05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call Func_00_2832
	ld hl, wDF00
	ld a, [wDEBE]
	bit 1, a
	jr z, .l096e
	ld l, $13
	ld a, [hl]
	cp a, $23
	jr nc, .l0953
	cp a, $1b
	jr z, .l0953
	cp a, $05
	jr nc, .l096e
	cp a, $04
	jr z, .l0978
.l0953:
	ld l, $10
	ld a, [hl]
	and a, $80
	rlca
	ld l, $09
	add a, [hl]
	jr z, .l0968
	cp a, $02
	jr z, .l0968
	xor a, a
	ld l, $10
	ld [hl], a
	jr .l0978
.l0968:
	ld l, $1a
	set 1, [hl]
	jr .l0978
.l096e:
	ld l, $05
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
.l0978:
	ld l, $15
	ld a, [wDEBE]
	ld d, a
	ld [hl-], a
	ld a, [wDF62]
	and a, $01
	ld bc, Data_00_0bd9
	and a, a
	jr z, .l098d
	ld bc, Data_00_0be9
.l098d:
	ld a, [wDEC0]
	ld [hl], a
	ld e, a
	and a, $0f
	add a, c
	ld c, a
	ld a, $00
	adc a, b
	ld b, a
	ld a, [bc]
	ld [hl], a
	bit 0, d
	jr z, .l09a6
	ld l, $1f
	ld [hl], e
	ld l, $1e
	ld [hl], a
.l09a6:
	ld l, $14
	ld [hl], e
	ld a, [wDECA]
	bit 7, a
	jr z, .l09b1
	xor a, a
.l09b1:
	ld l, $1b
	ld [hl], a
	cp a, $0a
	jr c, .l09bc
	ld l, $1e
	xor a, a
	ld [hl], a
.l09bc:
	ld l, $00
	ld a, [hl]
	cp a, $03
	jr z, .l09cb
	cp a, $04
	jr z, .l09cb
	cp a, $07
	jr nz, .l09d2
.l09cb:
	ld l, $1e
	xor a, a
	ld [hl], a
	jp .l0bd8
.l09d2:
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $23
	jr c, .l09ea
	ld l, $15
	bit 1, [hl]
	jr z, .l09e3
	ld l, $10
.l09e3:
	ld l, $1e
	xor a, a
	ld [hl], a
	jp .l0bd8
.l09ea:
	ld l, $00
	ld a, [hl]
	and a, $fe
	jr nz, .l0a45
	ld b, $80
	ld l, $13
	ld a, [hl]
	and a, $7f
	ld c, a
	cp a, $02
	jr c, .l0a45
	cp a, $0a
	jr c, .l0a17
	cp a, $15
	jr z, .l0a17
	cp a, $18
	jr z, .l0a17
	cp a, $1b
	jr z, .l0a15
	cp a, $22
	jr z, .l0a15
	cp a, $1c
	jr nz, .l0a45
.l0a15:
	ld b, $9a
.l0a17:
	ld l, $15
	bit 4, [hl]
	jr z, .l0a45
	bit 1, [hl]
	ld l, $13
	jr nz, .l0a36
	ld l, $11
	bit 7, [hl]
	jr nz, .l0a45
	ld l, $13
	ld [hl], b
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $10
	ld [hl], a
	jp .l0bd8
.l0a36:
	ld a, $ac
	ld [hl], a
	ld l, $10
	ld a, [hl]
	and a, $80
	rlca
	ld l, $09
	ld [hl], a
	jp .l0bd8
.l0a45:
	ld a, [wC5C0]
	inc a
	jr z, .l0a66
	dec a
	bit 7, a
	jr z, .l0a66
	ld a, [wC5C1]
	and a, a
	jr z, .l0a66
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $14
	jp nc, .l0bd8
	ld a, $ad
	ld [hl], a
	jp .l0bd8
.l0a66:
	ld l, $14
	ld b, [hl]
	ld l, $0e
	ld a, [hl]
	swap a
	xor a, b
	ld b, a
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $15
	jr z, .l0a8d
	cp a, $16
	jr z, .l0a8d
	cp a, $18
	jr z, .l0a8d
	bit 3, b
	jr z, .l0a89
	cp a, $05
	jr c, .l0ac2
.l0a89:
	cp a, $0a
	jr nc, .l0ac2
.l0a8d:
	ld l, $15
	bit 0, [hl]
	jr z, .l0af4
	ld l, $14
	ld e, [hl]
	ld l, $11
	bit 7, [hl]
	jr nz, .l0af4
	bit 2, e
	jr z, .l0af4
	ld l, $13
	ld a, [hl]
	cp a, $08
	jr z, .l0af4
	ld a, $88
	ld [hl], a
	ld a, e
	cpl
	swap a
	rlca
	and a, $01
	ld l, $09
	ld b, [hl]
	ld [hl], a
	cp a, b
	jr z, .l0abc
	ld l, $29
	res 4, [hl]
.l0abc:
	ld l, $10
	xor a, a
	ld [hl], a
	jr .l0af4
.l0ac2:
	cp a, $1d
	jr z, .l0ace
	cp a, $1c
	jr z, .l0ace
	cp a, $22
	jr nz, .l0af4
.l0ace:
	ld l, $15
	bit 0, [hl]
	jr z, .l0af4
	ld l, $14
	ld e, [hl]
	ld l, $11
	bit 7, [hl]
	jr nz, .l0af4
	bit 2, e
	jr z, .l0af4
	ld l, $13
	ld a, $a1
	ld [hl], a
	ld a, e
	cpl
	swap a
	rlca
	and a, $01
	ld l, $09
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
.l0af4:
	ld l, $00
	ld a, [hl]
	and a, $fe
	jp nz, .l0bd8
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $14
	jp z, .l0bd8
	cp a, $19
	jp nc, .l0bd8
	ld l, $12
	bit 2, [hl]
	jp nz, .l0bd8
	ld l, $15
	bit 6, [hl]
	jr z, .l0b41
	ld a, [wDEA4]
	bit 7, a
	jr z, .l0b41
	ld l, $06
	ld a, [hl]
	sub a, $07
	and a, $0f
	cp a, $09
	jr nc, .l0b94
	ld a, [hl]
	and a, $f0
	or a, $0b
	ld [hl], a
	ld l, $12
	set 2, [hl]
	ld a, $91
	ld l, $13
	ld [hl], a
	ld a, $01
	ld [wDF61], a
	jp .l0bd8
.l0b41:
	ld l, $15
	bit 3, [hl]
	jr z, .l0b94
	ldh a, [hFFA6]
	cp a, $0f
	jr c, .l0b64
	cp a, $15
	jr nc, .l0b64
	ld l, $06
	ld a, [hl]
	sub a, $00
	and a, $0f
	cp a, $10
	jr nc, .l0b94
	ld a, [hl]
	and a, $f0
	or a, $03
	ld [hl], a
	jr .l0b75
.l0b64:
	ld l, $06
	ld a, [hl]
	sub a, $07
	and a, $0f
	cp a, $09
	jr nc, .l0b94
	ld a, [hl]
	and a, $f0
	or a, $0b
	ld [hl], a
.l0b75:
	ld l, $12
	set 2, [hl]
	xor a, a
	ld l, $0e
	ld [hl], a
	ld l, $10
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld a, $ba
	ld l, $0f
	ld [hl], a
	ld a, $8a
	ld l, $13
	ld [hl], a
	ld a, $1e
	ld l, $1b
	ld [hl], a
	jr .l0bd8
.l0b94:
	ld l, $15
	bit 2, [hl]
	jr z, .l0bd8
	bit 3, [hl]
	jr nz, .l0bd8
	ld a, [wDEC3]
	bit 4, a
	jr nz, .l0bd8
	ld l, $11
	bit 7, [hl]
	jr nz, .l0bd8
	ld l, $08
	ld a, [hl]
	and a, $1f
	cp a, $1a
	jr c, .l0bd8
	ld a, [hl]
	and a, $e0
	or a, $1f
	ld [hl], a
	ld l, $12
	set 2, [hl]
	set 3, [hl]
	xor a, a
	ld l, $0e
	ld [hl], a
	ld l, $10
	ld l, $11
	ld [hl], a
	ld a, $ba
	ld l, $0f
	ld [hl], a
	ld a, $8f
	ld l, $13
	ld [hl], a
	ld a, $1e
	ld l, $1b
	ld [hl], a
.l0bd8:
	ret

Data_00_0bd9:
	db $00, $00, $00, $00, $f4, $dd, $dd, $00, $00, $00, $00, $00, $0c, $23, $23, $00

Data_00_0be9:
	db $00, $fe, $fc, $fa, $f8, $e2, $e2, $00, $00, $02, $04, $06, $08, $1e, $1e, $00

Func_00_0bf9:
	ld l, $09
	ld b, [hl]
	ld l, $0e
	bit 0, b
	jr z, .l0c04
	dec a
	cpl
.l0c04:
	ld [hl], a
	ret

Jump_00_0c06:
	ld a, [wDF61]
	and a, a
	jr z, .l0c13
	xor a, a
	ld [wDF61], a
	ld l, $11
	ld [hl], a
.l0c13:
	ld a, $01
	ldh [hFFF7], a
	ld l, $07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $00
	bit 7, e
	jr z, .l0c23
	dec d
.l0c23:
	add hl, de
	ld d, h
	ld e, l
	ld hl, wDF05
	ld b, [hl]
	inc l
	ld c, [hl]
	call Func_00_2cfe
	ld hl, wDF15
	ld [hl], a
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $11
	jr nz, .l0c4c
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	ld l, $15
	bit 4, [hl]
	ret z
	ld a, $8a
	ld l, $13
	ld [hl], a
	ret
.l0c4c:
	ld l, $15
	ld a, [hl]
	bit 7, a
	jr z, .l0c6a
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	ld a, $af
	ld l, $0f
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld l, $12
	res 2, [hl]
	ld a, $85
	ld l, $13
	ld [hl], a
	ret
.l0c6a:
	bit 4, a
	jr z, .l0c75
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	jr .l0c90
.l0c75:
	ld l, $11
	bit 7, [hl]
	jr nz, .l0c90
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	ld l, $12
	res 2, [hl]
	ld l, $13
	ld a, $86
	ld [hl], a
	xor a, a
	ld l, $15
	ld [hl], a
	jp .l0d15
.l0c90:
	ld a, [wDEA4]
	bit 5, a
	jr z, .l0cdf
	ld a, [wDEC8]
	ld l, $09
	bit 0, [hl]
	jr z, .l0ca3
	ld a, [wDEC9]
.l0ca3:
	bit 3, a
	jr z, .l0cdf
	ld a, [wDEC7]
	bit 3, a
	jr nz, .l0cb0
	jr .l0cdf
.l0cb0:
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $0d
	jr z, .l0cdf
	ld l, $07
	ld b, [hl]
	inc l
	ld c, [hl]
	dec bc
	dec bc
	dec bc
	dec bc
	ld a, c
	and a, $1f
	cp a, $1c
	jr c, .l0cdf
	ld a, c
	and a, $e0
	or a, $1f
	ld [hl], a
	dec l
	ld [hl], b
	ld l, $12
	set 3, [hl]
	ld a, $8f
	ld l, $13
	ld [hl], a
	call Func_00_0d1b
	jr .l0d15
.l0cdf:
	ld a, [wDEC4]
	ld b, a
	ld a, [wDEC5]
	ld c, a
	ld l, $09
	bit 0, [hl]
	jr z, .l0cee
	ld b, c
.l0cee:
	bit 4, b
	jr z, .l0d15
	ld a, [wDEA4]
	bit 5, a
	jr z, .l0d15
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $0d
	jr z, .l0d15
	call Func_00_0d1b
	xor a, a
	ld l, $0f
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld l, $12
	res 2, [hl]
	ld a, $8e
	ld l, $13
	ld [hl], a
.l0d15:
	ld l, $1b
	ld a, $1e
	ld [hl], a
	ret

Func_00_0d1b:
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	bit 0, a
	ld l, $06
	ld a, [hl]
	jr nz, .l0d36
	and a, $f0
	add a, $11
	jr nc, .l0d34
	ld l, $05
	inc [hl]
	ld l, $06
.l0d34:
	ld [hl], a
	ret
.l0d36:
	and a, $f0
	add a, $ff
	jr c, .l0d41
	ld l, $05
	dec [hl]
	ld l, $06
.l0d41:
	ld [hl], a
	ret

Jump_00_0d43:
	ld l, $05
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld e, d
	ld d, $00
	bit 7, e
	jr z, .l0d50
	dec d
.l0d50:
	add hl, de
	ld b, h
	ld c, l
	push bc
	ld hl, wDF07
	ld d, [hl]
	inc l
	ld e, [hl]
	call Func_00_2cfe
	pop de
	ld hl, wDF00
	bit 3, a
	jr z, .l0d6c
	ld l, $05
	ld [hl], d
	inc l
	ld [hl], e
	jr .l0d6e
.l0d6c:
	jr .l0d98
.l0d6e:
	ld a, [wDEC6]
	bit 4, a
	jr z, .l0d98
	ld l, $06
	ld a, [hl]
	sub a, $07
	and a, $0f
	cp a, $09
	jr nc, .l0d98
	ld a, [hl]
	and a, $f0
	or a, $0b
	ld [hl], a
	ld l, $07
	ld b, [hl]
	inc l
	ld c, [hl]
	inc bc
	ld [hl], c
	dec l
	ld [hl], b
	ld l, $12
	res 3, [hl]
	ld a, $8a
	ld l, $13
	ld [hl], a
.l0d98:
	ld l, $1b
	ld a, $1e
	ld [hl], a
	ret

Func_00_0d9e:
	ld h, $df
	ld a, [wDEB4]
	and a, a
	jr nz, .l0e17
	ld l, $0a
	ld a, [hl]
	bit 7, a
	jr nz, .l0e17
	ld e, a
	or a, $80
	ld [hl+], a
	ld d, [hl]
	call Func_00_2287
	push hl
	push de
	push af
	ld d, $00
	ld a, e
	add a, a
	add a, e
	ld e, a
	add hl, de
	ld a, [hl+]
	add a, a
	ld e, a
	ld a, [hl+]
	ld c, [hl]
	ld b, $00
	rra
	rr b
	rra
	rr b
	rra
	rr b
	ld d, a
	swap c
	ld a, c
	rlca
	and a, $1f
	or a, b
	ld h, a
	ld a, c
	rlca
	and a, $e0
	ld l, a
	ld bc, $8000
	call Func_00_3423
	pop af
	pop de
	pop hl
	ld bc, wDF01
	push af
	ld a, d
	ld [bc], a
	inc c
	pop af
	sub a, e
	ld c, a
	add a, a
	add a, c
	ld c, a
	ld d, e
	ld e, $00
	ld a, d
	and a, a
	jr z, .l0e02
.l0dfa:
	ld a, [hl+]
	add a, e
	ld e, a
	inc hl
	inc hl
	dec d
	jr nz, .l0dfa
.l0e02:
	ld a, [hl]
	sla e
	rl d
	add hl, de
	ld b, $00
	add hl, bc
	ld bc, wDF02
	ld d, a
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	inc c
	ld a, d
	ld [bc], a
.l0e17:
	ld hl, wDF69
	ld a, [hl]
	and a, a
	ret nz
	ld hl, wDF1A
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $2b
IF !_JP
	jr z, .l0e46
ELIF _JP
	jr z, .l0e28_jp
ENDC
	ld l, $30
	ld a, [hl]
	and a, a
IF !_JP
	jr z, .l0e46
ELIF _JP
	jr z, .l0e28_jp
ENDC
	ld a, [wDE9E]
	bit 0, a
	jr z, .l0e3a
	dec [hl]
.l0e3a:
	ld b, a
	ld a, [hl]
	cp a, $05
IF !_JP
	jr c, .l0e46
ELIF _JP
	jr c, .l0e28_jp
ENDC
	ld a, b
	and a, $07
	cp a, $02
	ret c
IF !_JP
.l0e46:
	xor a, a
	ld [wDED0], a
ELIF _JP
.l0e28_jp:
	ld l, $0b
	ld c, [hl]
	call Func_00_3b41_JP
	ld h, $df
ENDC
	ld l, $01
	ld a, [hl+]
	ld [$2000], a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	push af
	ld d, $00
	ld l, $09
	ld e, [hl]
	push de
	push bc
	dec l
	ld a, [hl-]
	ld e, a
	ld a, [hl-]
	ld d, a
	ld a, [hl-]
	ld c, a
	ld b, [hl]
	ld a, [wC5B9]
	and a, a
	jr nz, .l0e77
	ld a, [wDF63]
	cp a, d
	jr nz, .l0e77
	ld a, [wDF64]
	cp a, e
	jr c, .l0ea4
.l0e77:
	ld hl, wDE91
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	and a, a
	jr z, .l0e87
	ld a, l
	cp a, $20
	jr nc, .l0ea0
.l0e87:
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wDE8F
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l0ee3
	ld a, l
	sub a, $28
	ld d, a
	pop bc
	pop hl
	pop af
	jp Func_00_2192
.l0ea0:
	bit 7, h
	jr nz, .l0ee3
.l0ea4:
	ld a, [wC5F3]
	and a, a
	jr nz, .l0ef4
	ld a, $01
	ld [wDF67], a
	ld a, [wC5EC]
	cp a, $03
	jr nc, .l0ed3
	ld a, $09
	call Func_00_39e7
	ld a, [wC5F1]
	cp a, $02
	jr nc, .l0ecc
IF !_PROTO
	ld b, a
	ld hl, wDF00
	ld a, [hl]
	cp a, $02
	jr c, .l0ecc
	ld [hl], b
ELIF _PROTO
	ld [wDF00], a
ENDC
.l0ecc:
	ld a, $2f
	ld [wC5F3], a
	jr .l0ef4
.l0ed3:
	ld a, $19
	call Func_00_39e7
	xor a, a
	ld [wDF2D], a
	ld a, $34
	ld [wC5F3], a
	jr .l0ef4
.l0ee3:
	ld a, [wDF67]
	and a, a
	jr z, .l0ef4
	ld a, [wDF6E]
	and a, a
	jr nz, .l0ef4
	ld a, $01
	ld [wDF5A], a
.l0ef4:
	pop bc
	pop hl
	pop af
	ret

Func_00_0ef8:
	ld a, [wDE9E]
	and a, $01
	add a, a
	ld [wDEAB], a
	ld hl, wDF22
	ld a, [hl]
	and a, a
	jr z, .l0f0a
	dec [hl]
	ret
.l0f0a:
	ld l, $1a
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $14
	ret z
	cp a, $17
	ret z
	cp a, $1e
	jr nz, .l0f22
	ldh a, [hFFDF]
	and a, a
	ret nz
.l0f22:
	ld l, $09
	ld d, [hl]
	ld l, $0b
	ld a, [hl]
	ld b, $00
	add a, a
	ld c, a
	jr nc, .l0f2f
	inc b
IF _ENGLISH
.l0f2f:
	ld hl, Data_1f_5404
ELIF _JAPANESE
.l0f2f:
	ld hl, Data_1f_5404_JPProto
ENDC
	ld a, $1f
	ld [$2000], a
	add hl, bc
	ld a, [hl+]
	bit 0, d
	jr z, .l0f3f
	swap a
.l0f3f:
	ld de, wDECC
	ld b, a
	and a, $0f
	add a, a
	inc a
	ld [de], a
	inc de
	ld a, b
	swap a
	and a, $0f
	add a, a
	cpl
	ld [de], a
	inc de
	ld a, [hl+]
	ld b, a
	and a, $0f
	add a, a
	inc a
	ld [de], a
	inc de
	ld a, b
	swap a
	and a, $0f
	add a, a
	cpl
	ld [de], a
	ld a, [wDEAB]
	add a, a
	add a, a
	ld e, a
	ld d, $00
	ld hl, hFFB7
	add hl, de
	ld b, h
	ld c, l
	swap a
	and a, $f0
	ld d, $c1
	ld e, a
	xor a, a
	ld [wDEAB], a
	ld l, $04
.l0f7d:
	push de
	push bc
	push hl
	call Func_00_0f90
	pop hl
	pop bc
	pop de
	inc c
	inc c
	ld a, e
	add a, $20
	ld e, a
	dec l
	jr nz, .l0f7d
	ret

Func_00_0f90:
	ld a, [de]
	inc a
	jr nz, .l0f95
	ret
.l0f95:
	ld a, e
	add a, $16
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	cp a, $09
	ret z
	cp a, $0f
	jr nz, .l0fad
	ld l, a
	ld a, [wDF12]
	bit 4, a
	ld a, l
	ret z
.l0fad:
	cp a, $0d
	ret z
	ld l, a
	ld a, e
	add a, $01
	ld e, a
	ld a, [de]
	bit 4, a
	jr z, .l0fbb
	ret
.l0fbb:
	ld a, [bc]
	ld l, a
	inc bc
	ld a, [bc]
	ld c, a
	ld b, l
	ld a, e
	add a, $07
	ld e, a
	ld a, [de]
	cp a, $0d
	jr nz, .l0fdc
	ld a, b
	add a, $07
	cp a, $0f
	ld a, $00
	ret nc
	ld a, c
	add a, $0a
	cp a, $0c
	ld a, $00
	ret nc
	jr .l102e
.l0fdc:
	ld a, e
	add a, $f8
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	cp a, $08
	jr nz, .l102e
	ld a, e
	and a, $e0
	ld e, a
	ld a, [wC5F2]
	and a, a
	jr z, .l0ff9
	ld a, [wDEFD]
	cp a, e
	jr nz, .l102c
.l0ff9:
	ld a, e
	add a, $17
	ld e, a
	ld a, [de]
	res 0, a
	ld [de], a
	ld a, [de]
	bit 5, a
	jr nz, .l102c
	ld a, b
	add a, $07
	cp a, $0f
	jr nc, .l102c
	ld a, c
	add a, $05
	cp a, $0a
	jr nc, .l102c
	ld a, [wDF11]
	bit 7, a
	jr nz, .l102c
	ld a, [de]
	set 0, a
	ld [de], a
	ld a, $04
	ld [wDEFC], a
	ldh [hFFF7], a
	ld a, e
	and a, $e0
	ld [wDEFD], a
.l102c:
	xor a, a
	ret
.l102e:
	ld hl, $5404
	ld a, e
	and a, $e0
	add a, $0f
	ld e, a
	ld a, [de]
	push de
	ld d, $00
	add a, a
	ld e, a
	jr nc, .l1040
	inc d
.l1040:
	add hl, de
	pop de
	push de
	ld a, e
	add a, $fe
	ld e, a
	ld a, [de]
	bit 0, a
	ld a, [hl+]
	jr z, .l104f
	swap a
.l104f:
	push hl
	ld d, a
	bit 7, b
	jr nz, .l106d
	ld a, [wDECC]
	ld h, a
	cp a, b
	jr nc, .l1083
	ld a, d
	swap a
	and a, $0f
	add a, a
	cpl
	add a, b
	jr nc, .l1083
	cp a, h
	jr c, .l1083
	pop hl
	pop de
	xor a, a
	ret
.l106d:
	ld a, [wDECD]
	ld h, a
	cp a, b
	jr c, .l1083
	ld a, d
	and a, $0f
	add a, a
	inc a
	add a, b
	jr c, .l1083
	cp a, h
	jr nc, .l1083
	pop hl
	pop de
	xor a, a
	ret
.l1083:
	pop hl
	ld a, [hl+]
	ld d, a
	bit 7, c
	jr nz, .l10a1
	ld a, [wDECE]
	ld h, a
	cp a, c
	jr nc, .l10b6
	ld a, d
	swap a
	and a, $0f
	add a, a
	cpl
	add a, c
	jr nc, .l10b6
	cp a, h
	jr c, .l10b6
	pop de
	xor a, a
	ret
.l10a1:
	ld a, [wDECF]
	ld h, a
	cp a, c
	jr c, .l10b6
	ld a, d
	and a, $0f
	add a, a
	inc a
	add a, c
	jr c, .l10b6
	cp a, h
	jr nc, .l10b6
	pop de
	xor a, a
	ret
.l10b6:
	pop de
	push bc
	ld hl, wDF13
	ld a, [hl]
	ld l, $12
	and a, $7f
	cp a, $09
	jr nz, .l10cf
	ld a, c
	bit 7, a
	jr z, .l10cf
	add a, $05
	jr c, .l10cf
	res 4, [hl]
.l10cf:
	ld a, e
	and a, $e0
	add a, $17
	ld e, a
	ld a, [de]
	ld b, a
	and a, $f0
	ld c, a
	ld a, [hl]
	swap a
	add a, a
	and a, $0f
	or a, c
	or a, $01
	ld [de], a
	dec e
	ld a, [de]
	and a, $f0
	ld c, a
	swap a
	cp a, $0a
	jr c, .l10fb
	cp a, $0c
	jr nc, .l10fb
	ld a, e
	and a, $e0
	ld l, $24
	ld [hl], a
	jr .l1112
.l10fb:
	ld b, a
	ld l, $1a
	ld a, [hl]
	and a, $f0
	ld a, b
	jr z, .l1112
	cp a, $02
	jr c, .l1110
	cp a, $08
	jr z, .l1110
	cp a, $09
	jr nz, .l1110
.l1110:
	pop bc
	ret
.l1112:
	pop de
	ld l, $20
	ld [hl], d
	inc l
	ld [hl], e
	ld l, $1a
	ld a, [hl]
	and a, $0f
	or a, c
	ld [hl], a
	ret

Func_00_1120:
	ld a, [wC5F3]
	and a, a
	ret nz
	ld a, $05
	ld [$2000], a
	ld a, [wDF28]
	inc a
	jr z, .l1168
	ld a, [wDF13]
	and a, $7f
	cp a, $19
	jr nz, .l1142
	ld a, [wDF0A]
	and a, $0f
	cp a, $03
	jr c, .l1168
.l1142:
	ld a, $01
	ld [wDEAB], a
	ld a, [wDF28]
	ld d, $c1
	ld e, a
	ld hl, hFFB7
	swap a
	and a, $0f
	add a, l
	ld l, a
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld h, d
	ld l, e
	ld de, wC100
	ld a, $08
.l1160:
	push af
	call Func_05_429b
	pop af
	dec a
	jr nz, .l1160
.l1168:
	xor a, a
	ld [wDEAB], a
	ld hl, wC100
	ld a, l
.l1170:
	ld l, a
	push hl
	ld a, [hl]
	inc a
	jr z, .l11bf
	ld a, l
	add a, $16
	ld l, a
	ld a, [hl]
	and a, $f0
	cp a, $d0
	jr nz, .l11bf
	ld de, hFFB7
	ld a, l
	and a, $e0
	ld l, a
	swap a
	and a, $0f
	add a, e
	ld e, a
	ld a, [de]
	inc e
	ld b, a
	ld a, [de]
	ld c, a
	cp a, $7f
	jr nz, .l119c
	ld a, b
	cp a, $7f
	jr z, .l11bf
.l119c:
	ld a, [wDE9E]
	and a, $01
	add a, a
	swap a
	ld d, $c1
	ld e, a
	call Func_05_429b
	ld a, e
	add a, $20
	ld e, a
	call Func_05_429b
	ld a, e
	add a, $20
	ld e, a
	call Func_05_429b
	ld a, e
	add a, $20
	ld e, a
	call Func_05_429b
.l11bf:
	pop hl
	ld a, l
	add a, $20
	jr nz, .l1170
	ret

Func_00_11c6:
	push bc
	call Func_00_12c6
	call Func_00_1285
	pop bc
	ld a, $ff
	ld [wDEAB], a
	ld a, b
	cp a, $02
	jr c, .l11e3
	ld hl, wC5AD
	dec a
	dec a
	add a, l
	ld l, a
	ld a, [hl+]
	ld [wDEAB], a
.l11e3:
	ld hl, wC5A0
	ld a, b
	add a, a
	add a, l
	ld l, a
	ld a, [hl+]
	ld c, a
	ld a, [hl-]
	ld e, a
	ld a, $0f
	push hl
	call Func_00_12a3
	ld e, a
	pop hl
	ld a, [hl+]
	swap a
	ld c, a
	and a, $0f
	ld b, a
	ld a, c
	rlca
	rl b
	and a, $e0
	or a, $0f
	ld c, a
	push hl
	ld hl, wDF05
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
IF !_JP
	ld hl, hFFB0
ELIF _JP
	ld hl, hFFB1
ENDC
	add hl, bc
	call Func_00_125f
	ld a, h
	ld [wDE80], a
	ld a, l
	and a, $f8
	add a, $04
	ld [wDE81], a
	pop hl
	xor a, a
	ld [wDE93], a
	ld a, [hl+]
	swap a
	ld c, a
	and a, $0f
	ld b, a
	ld a, c
	rlca
	rl b
	and a, $e0
	or a, e
	ld c, a
	ld hl, wDF07
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
IF !_JP
	ld hl, hFFB0
ELIF _JP
	ld hl, hFFB1
ENDC
	add hl, bc
	call Func_00_125f
	ld a, h
	ld [wDE82], a
	ld a, l
	and a, $f8
	ld [wDE83], a
	call Func_00_126e
	ld a, [wDEAB]
	bit 7, a
	jr nz, .l125e
	ld hl, wDF09
	ld a, [wDEAB]
	ld [hl+], a
.l125e:
	ret

Func_00_125f:
	bit 7, h
	jr nz, .l126a
	ld a, h
	and a, a
	ret nz
	ld a, l
	cp a, $20
	ret nc
.l126a:
	ld hl, $0020
	ret

Func_00_126e:
	ld a, $03
	ld [$2000], a
	call Func_03_7500
	ret

Func_00_1277:
	ld a, $05
	ld [$2000], a
IF _ENGLISH
	call Func_05_641a
ELIF _JAPANESE
	call Func_05_4033
ENDC
	ld a, $02
	ld [$2000], a
	ret

Func_00_1285:
	ld a, [wDF00]
	ld hl, CharacterStateTables
	add a, a
	add a, a
	add a, l
	ld l, a
	ld a, $02
	ld [$2000], a
	ld bc, wDF5D
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ret

Func_00_12a3:
	ld [wDEC1], a
	ld b, $00
	ld d, $00
	ld hl, wC600
	add hl, de
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	ld hl, wDF77
	ld a, [hl+]
	ld [wDEAC], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call Func_00_2c62
	ret c
	ld a, $0f
	ret

Func_00_12c6:
	add a, a
	add a, a
	add a, a
	ld c, a
	ld b, $00
	ld hl, Data_02_4021
	add hl, bc
	ld a, $02
	ld [$2000], a
	ld bc, wDF13
	ld a, [hl+]
	or a, $80
	ld [bc], a
	ld c, $2f
	ld a, [hl+]
	ld [bc], a
	ld c, $00
	ld a, [hl+]
	ld [bc], a
	ld a, [hl+]
	ld a, [wDF62]
	and a, $01
	jr z, .l12ee
	inc hl
	inc hl
.l12ee:
	ld c, $2d
	ld a, [hl+]
	ld [bc], a
	ld c, $2e
	ld a, [hl+]
	ld [bc], a
	ret

Func_00_12f7:
	ld b, a
	ld a, [$4000]
	push af
	ld a, b
	call Func_00_12c6
	call Func_00_1285
	pop af
	ld [$2000], a
	ret

Func_00_1308:
	ld hl, wDF18
	ld a, [hl]
	and a, a
	jr z, .l1314
	dec a
	jr z, .l1314
	ld [hl], a
	ret
.l1314:
	dec l
	ld a, [hl-]
	ld h, [hl]
	ld l, a
	ld b, $df
.l131a:
	ld a, [hl+]
	bit 7, a
	jp z, .l1493
	cp a, $95
	jr nz, .l1328
	dec hl
	jp .l14a3
.l1328:
	cp a, $94
	jr z, .l138c
	cp a, $93
	jp z, .l1463
	cp a, $91
	jp z, .l1405
	cp a, $97
	jp z, .l13fe
	cp a, $90
	jp z, .l13c2
	cp a, $83
	jp z, .l143e
	cp a, $84
	jr z, .l13b4
	cp a, $85
	jr z, .l13a7
	cp a, $86
	jr z, .l139d
	cp a, $87
	jp z, .l1428
	cp a, $89
	jp z, .l1418
	cp a, $88
	jr z, .l13bb
	cp a, $82
	jp z, .l1450
	cp a, $80
	jr z, .l13d2
	cp a, $81
	jr z, .l13d8
	cp a, $92
	jr z, .l13df
	cp a, $96
	jp z, .l148f
	cp a, $9b
	jp z, .l13ea
	cp a, $9c
	jp z, .l1489
	cp a, $9d
	jr z, .l1385
	jr .l131a
.l1385:
	ld a, [hl+]
	ld c, $27
	ld [bc], a
	jp .l131a
.l138c:
	ld a, [hl+]
	ld e, a
	ld a, [wDEA3]
	cp a, $05
	jp c, .l131a
	ld c, $18
	ld a, e
	ld [bc], a
	jp .l14a3
.l139d:
	ld c, $1a
	ld a, [bc]
	set 0, a
	ld [bc], a
	dec hl
	jp .l14a3
.l13a7:
	ld c, $13
	ld a, [hl+]
	ld [bc], a
	ld c, $1c
	xor a, a
	ld [bc], a
	dec hl
	dec hl
	jp .l14a3
.l13b4:
	ld c, $19
	ld a, [hl+]
	ld [bc], a
	jp .l131a
.l13bb:
	ld c, $0f
	ld a, [hl+]
	ld [bc], a
	jp .l131a
.l13c2:
	ld c, $09
	ld a, [bc]
	inc a
	and a, $01
	ld [bc], a
	ld c, $29
	ld a, [bc]
	set 3, a
	ld [bc], a
	jp .l131a
.l13d2:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp .l131a
.l13d8:
	ld c, $0b
	ld a, [hl+]
	ld [bc], a
	jp .l131a
.l13df:
	ld a, [hl+]
	ld c, $1c
	ld [bc], a
	ld a, [hl+]
	ld c, $1d
	ld [bc], a
	jp .l131a
.l13ea:
	ld a, [hl]
	dec hl
	ld c, $1a
	and a, a
	ld a, [bc]
	jr z, .l13f8
	res 2, a
	ld [bc], a
	jp .l14a3
.l13f8:
	set 2, a
	ld [bc], a
	jp .l14a3
.l13fe:
	ld a, [hl+]
	ld c, $11
	ld [bc], a
	jp .l131a
.l1405:
	ld c, $09
	ld a, [bc]
	ld c, $10
	bit 0, a
	ld a, [hl+]
	jr z, .l1411
	dec a
	cpl
.l1411:
	ld [bc], a
	ld c, $0e
	ld [bc], a
	jp .l131a
.l1418:
	ld c, $09
	ld a, [bc]
	ld c, $0e
	bit 0, a
	ld a, [hl+]
	jr z, .l1424
	dec a
	cpl
.l1424:
	ld [bc], a
	jp .l131a
.l1428:
	ld a, [hl+]
	ld d, a
	ld c, $15
	ld a, [bc]
	bit 0, a
	jp nz, .l131a
	ld c, $1b
	ld a, [bc]
	cp a, d
	jp c, .l131a
	dec hl
	dec hl
	jp .l14a3
.l143e:
	ld c, $19
	ld a, [bc]
	dec a
	jr z, .l144b
	ld [bc], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp .l131a
.l144b:
	inc hl
	inc hl
	jp .l131a
.l1450:
	ld c, $09
	ld a, [bc]
	ld c, $0e
	bit 0, a
	ld a, [hl+]
	jr z, .l145c
	dec a
	cpl
.l145c:
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	jp .l131a
.l1463:
	ld a, [hl+]
	cp a, $00
	jr z, .l147c
	cp a, $01
	jr z, .l146f
	jp .l13d2
.l146f:
	ld a, [wDEA4]
	bit 1, a
	jp nz, .l13d2
	inc hl
	inc hl
	jp .l131a
.l147c:
	ld c, $15
	ld a, [bc]
	bit 0, a
	jp z, .l13d2
	inc hl
	inc hl
	jp .l131a
.l1489:
	ld a, [hl+]
	ld c, $18
	ld [bc], a
	jr .l14a3
.l148f:
	dec hl
	jp .l14a3
.l1493:
	ld d, a
	ld c, $0a
	rra
	rra
	and a, $1f
	ld [bc], a
	ld c, $18
	ld a, d
	and a, $03
	add a, $03
	ld [bc], a
.l14a3:
	ld c, $16
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	ret

Func_00_14ab:
	call Func_00_15ba
	call Func_00_14cb
	call Func_00_1877
	call Func_00_17c5
	call Func_00_1aa1
	ld a, [wDF13]
	and a, $7f
	cp a, $2b
	call nz, Func_00_191f
	call Func_00_1760
	call Func_00_165d
	ret

Func_00_14cb:
	ld de, $0000
	ld hl, wDECC
	ld b, h
	ld c, l
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld de, $0014
	ld a, [wDF00]
	cp a, $06
	jr nz, .l14e9
	ld de, $0021
.l14e9:
	cp a, $04
	jr nz, .l14f0
	ld de, $000f
.l14f0:
	ld a, [wDF13]
	and a, $7f
	cp a, $23
	jr z, .l14fd
	cp a, $24
	jr nz, .l1500
.l14fd:
	ld de, $000f
.l1500:
	ld hl, wDECE
	ld b, h
	ld c, l
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld a, [wDE9E]
	and a, $03
	ld c, a
	add a, a
	add a, a
	add a, c
	add a, a
	add a, a
	add a, a
	ld c, a
	ld b, $c2
	ld e, $05
.l151f:
	ld a, [bc]
	inc a
	jr z, .l159e
	push de
	push bc
	ld a, c
	add a, $07
	ld c, a
	ld a, [bc]
	and a, a
	jr nz, .l159c
	ld a, c
	sub a, $07
	ld c, a
	ld hl, wDECC
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	inc c
	inc c
	inc c
	ld a, [bc]
	ld h, a
	inc c
	ld a, [bc]
	ld l, a
	add hl, de
	ld de, $0017
	add hl, de
	ld a, h
	and a, a
	jr nz, .l159c
	ld a, l
	cp a, $2e
	jr nc, .l159c
	ld hl, wDECE
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	inc c
	ld a, [bc]
	ld h, a
	inc c
	ld a, [bc]
	ld l, a
	add hl, de
	ld a, h
	and a, a
	jr nz, .l159c
	ld a, l
	cp a, $21
	jr nc, .l159c
	inc c
	ld a, $01
	ld [bc], a
	pop hl
	ld a, l
	add a, $03
	ld l, a
	push hl
	call Func_00_15a7
	pop hl
	ld [hl], d
	inc l
	ld [hl], e
	inc l
	ld a, e
	swap a
	and a, $0f
	sra a
	dec a
	cpl
	ld e, a
	ld a, d
	swap a
	and a, $0f
	sra a
	jr nz, .l1589
	inc a
.l1589:
	dec a
	cpl
	ld d, a
	ld [hl], d
	inc l
	ld [hl], e
	inc l
	ld a, $78
	ld [wDED2], a
	ld a, $07
	ld [wDF57], a
	pop de
	ret
.l159c:
	pop bc
	pop de
.l159e:
	ld a, c
	add a, $08
	ld c, a
	dec e
	jp nz, .l151f
	ret

Func_00_15a7:
	ld a, [$4000]
	push af
	ld a, $05
	ld [$2000], a
	call Func_05_4034
	ld b, a
	pop af
	ld [$2000], a
	ld a, b
	ret

Func_00_15ba:
	ld hl, wDF05
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	dec hl
	ld de, wDECC
	ld a, h
	cpl
	ld [de], a
	inc de
	ld a, l
	cpl
	ld [de], a
	ld hl, wDF07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	dec hl
	ld de, wDECE
	ld a, h
	cpl
	ld [de], a
	inc de
	ld a, l
	cpl
	ld [de], a
	ld a, [wDE9E]
	and a, $01
	add a, a
	add a, a
	add a, a
	ld e, a
	ld d, $00
	ld hl, hFFB7
	add hl, de
	ld b, h
	ld c, l
	swap a
	and a, $f0
	ld d, $c1
	ld e, a
	jr .l15f6
.l15f6:
	push de
	call Func_00_1616
	pop de
	inc bc
	ld a, e
	add a, $20
	ld e, a
	push de
	call Func_00_1616
	pop de
	inc bc
	ld a, e
	add a, $20
	ld e, a
	push de
	call Func_00_1616
	pop de
	inc bc
	ld a, e
	add a, $20
	ld e, a
	jr Func_00_1616

Func_00_1616:
	ld a, [de]
	inc a
	jr nz, .l161c
	inc bc
	ret
.l161c:
	ld a, e
	add a, $09
	ld e, a
	ld hl, wDECC
	call Func_00_162a
	inc bc
	ld hl, wDECE

Func_00_162a:
	push bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [de]
	ld b, a
	inc e
	ld a, [de]
	ld c, a
	inc e
	add hl, bc
	pop bc
	sra h
	rr l
	ld a, h
	and a, a
	jr z, .l164b
	inc a
	jr z, .l1654
	bit 7, h
	ld a, $7f
	jr z, .l1649
	ld a, $80
.l1649:
	ld [bc], a
	ret
.l164b:
	ld a, l
	bit 7, a
	jr z, .l1652
	ld a, $7f
.l1652:
	ld [bc], a
	ret
.l1654:
	ld a, l
	bit 7, a
	jr nz, .l165b
	ld a, $80
.l165b:
	ld [bc], a
	ret

Func_00_165d:
	ld hl, wDE84
	ld a, [hl+]
	ld b, a
	ld c, [hl]
IF !_JP
	ld hl, hFFFC
ELIF _JP
	ld hl, hFFFC_JP
ENDC
	add hl, bc
	ld b, h
	ld c, l
	push bc
	sra b
	rr c
	sra b
	rr c
	ld a, c
	ld [wDE96], a
	ld [wDEFA], a
	pop bc
	ld hl, wDE86
	ld a, [hl+]
	ld d, a
	ld e, [hl]
IF !_JP
	ld hl, hFFFC
ELIF _JP
	ld hl, hFFFC_JP
ENDC
	add hl, de
	ld d, h
	ld e, l
	push de
	sra d
	rr e
	sra d
	rr e
	ld a, e
	ld [wDE97], a
	ld [wDEFB], a
	ld a, [wC5EB]
	sub a, e
	jr nz, .l169e
	pop de
	ret
.l169e:
	cp a, $07
	jr c, .l16a4
	ld a, $07
.l16a4:
	ld [wDEAB], a
	pop de
	ld hl, wDE95
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	jr z, .l16e9
	ld a, [wDE98]
	ld l, a
	ld a, [wDE96]
	ld [wDE98], a
	sub a, l
	ret z
	bit 7, a
	jr z, .l16d9
.l16c2:
	call Func_00_3039
	ld a, [wC5EA]
	ld c, a
	ld b, $00
	ld a, [wDEAB]
	ld d, a
.l16cf:
	bit 7, [hl]
	call nz, Func_00_1718
	add hl, bc
	dec d
	jr nz, .l16cf
	ret
.l16d9:
	ld a, [wDE96]
	add a, $06
	ld [wDE96], a
	ld hl, $0018
	add hl, bc
	ld b, h
	ld c, l
	jr .l16c2
.l16e9:
	ld a, [wDE99]
	ld l, a
	ld a, [wDE97]
	ld [wDE99], a
	sub a, l
	ret z
	bit 7, a
	jr z, .l1708
.l16f9:
	call Func_00_3039
	ld d, $07
.l16fe:
	bit 7, [hl]
	call nz, Func_00_172d
	inc hl
	dec d
	jr nz, .l16fe
	ret
.l1708:
	ld a, [wDE97]
	add a, $06
	ld [wDE97], a
	ld hl, $0018
	add hl, de
	ld d, h
	ld e, l
	jr .l16f9

Func_00_1718:
	push de
	ld a, [wDEAB]
	sub a, d
	ld d, a
	ld a, [wDE97]
	add a, d
	ld [wDE9B], a
	ld a, [wDE96]
	ld [wDE9A], a
	jr Jump_00_173f

Func_00_172d:
	push de
	ld a, $07
	sub a, d
	ld d, a
	ld a, [wDE96]
	add a, d
	ld [wDE9A], a
	ld a, [wDE97]
	ld [wDE9B], a

Jump_00_173f:
	push bc
	push hl
	ld b, h
	ld c, l
	ld hl, wDED5
	ld a, [hl]
	and a, $07
	inc [hl]
	inc l
	inc l
	add a, a
	add a, a
	add a, l
	ld l, a
	ld [hl], b
	inc l
	ld [hl], c
	inc l
	ld a, [wDE9A]
	ld [hl+], a
	ld a, [wDE9B]
	ld [hl+], a
	pop hl
	pop bc
	pop de
	ret

Func_00_1760:
	ld hl, wDED5
	ld a, [hl+]
	and a, $07
	ld b, a
	ld a, [hl]
	and a, $07
	cp a, b
	ret z
	inc [hl]
	inc l
	add a, a
	add a, a
	add a, l
	ld l, a
	ld b, [hl]
	inc l
	ld c, [hl]
	inc l
	ld a, [hl+]
	ld [wDE9A], a
	ld a, [hl+]
	ld [wDE9B], a
	ld h, b
	ld l, c
	ld a, h
	sub a, $c6
	ld b, a
	ld e, b
	ld d, $00
	ld hl, wDB80
	add hl, de
	ld a, [hl]
	ld e, a
	ld hl, sA400
	add hl, de
	add hl, de
	add hl, de
	ld a, $0a
	ld [$0000], a
.l1798:
	ld a, [hl+]
	cp a, c
	jr z, .l17a6
	inc hl
	inc hl
	ld a, [hl+]
	cp a, c
	jr z, .l17a6
	inc hl
	inc hl
	jr .l1798
.l17a6:
	ld a, [hl+]
	ld b, a
	ld d, h
	ld e, l
	xor a, a
	ld [$0000], a
	ld c, b
	ld b, $00
	ld hl, wDF71
	ld a, [hl+]
	ld [$2000], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	add hl, bc
	add hl, bc
	inc hl
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	jp Jump_00_22a8

Func_00_17c5:
	ld hl, wC100
	ld e, $08
	ld a, [wDE9C]
	inc a
	cp a, e
	jr nz, .l17d2
	xor a, a
.l17d2:
	ld [wDE9C], a
	ld c, a
	swap c
	ld b, $00
	sla c
	rl b
	add hl, bc
	ld a, [hl]
	inc a
	ret z
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $5d
	ret z
	ldh a, [hFFDF]
	and a, a
	jr z, .l17f3
	ld a, l
	and a, $e0
	ret z
.l17f3:
	ld a, l
	add a, $01
	ld l, a
	bit 7, [hl]
	ret nz
	add a, $f8
	ld l, a
	bit 4, [hl]
	jr z, .l1806
	add a, $ff
	ld l, a
	jr .l182e
.l1806:
	add a, $ff
	ld l, a
	bit 3, [hl]
	jr z, .l182e
	swap a
	and a, $0e
IF !_JP
	add a, $c7
ELIF _JP
	add a, $c6
ENDC
	ld e, a
	ld d, $ff
	ld a, [wDEFA]
	ld b, a
	ld a, [de]
	sub a, b
	jr c, .l182e
	cp a, $07
	jr nc, .l182e
	inc e
	ld a, [wDEFB]
	ld b, a
	ld a, [de]
	sub a, b
	jr c, .l182e
	cp a, $07
	ret c
.l182e:
	ld a, l
	add a, $f3
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	push hl
	ld de, hFFD0
	ld hl, wDE8F
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1850
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1850
	jr .l186d
.l1850:
	pop hl
	push hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld de, hFFD0
	ld hl, wDE91
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1875
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1875
.l186d:
	pop hl
	ld a, l
	and a, $e0
	ld l, a
	jp Func_00_2596
.l1875:
	pop hl
	ret

Func_00_1877:
	ld hl, wC200
	ld e, $14
	ld a, [wDE9D]
	inc a
	cp a, e
	jr nz, .l1884
	xor a, a
.l1884:
	ld [wDE9D], a
	and a, a
	jr nz, .l188b
	nop
.l188b:
	swap a
	rra
	add a, l
	ld l, a
	ld a, [hl]
	inc a
	ret z
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	and a, a
	ret nz
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	push hl
	ld de, hFFD0
	ld hl, wDE8F
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l18ba
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l18d9
.l18ba:
	pop hl
	push hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld de, hFFD0
	ld hl, wDE91
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l18d7
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l18d9
.l18d7:
	pop hl
	ret
.l18d9:
	pop hl
	ld a, l
	and a, $f8
	ld l, a
	ld a, $0a
	ld [$0000], a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, [hl]
	ld b, a
	ld c, a
	and a, a
	ld a, [de]
	jr nz, .l18f2
	res 0, a
	jr .l18fc
.l18f2:
	rrca
	dec b
	jr nz, .l18f2
	res 0, a
.l18f8:
	rlca
	dec c
	jr nz, .l18f8
.l18fc:
	ld [de], a
	xor a, a
	ld [$0000], a
	dec l
	dec l
	ld a, $ff
	ld [hl], a
	ret

Func_00_1907:
	ld a, [$4000]
	push af
	call Func_00_071c
	call Func_00_0d9e

Jump_00_1911:
	call Func_00_191f
	pop af
	ld [$2000], a
	ret

Func_00_1919:
	ld a, [$4000]
	push af
	jr Jump_00_1911

Func_00_191f:
	ld hl, wC100
	ld bc, wC0B0
	ld e, $08
.l1927:
	push de
	ld a, [hl]
	inc a
	jp z, .l1a8f
	push bc
	push hl
	ld a, l
	srl a
	srl a
	add a, $a0
	ld [wC5E9], a
	push hl
	ld hl, wDE9E
	bit 0, [hl]
	jr z, .l194b
	ld h, $c2
	add a, $04
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l194b
	dec [hl]
.l194b:
	pop hl
	ld d, h
	ld e, l
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	ld c, a
	add a, a
	add a, c
	ld c, a
	ld b, $00
	jr nc, .l195c
	inc b
.l195c:
	ld hl, ObjectUpdatePointers
	add hl, bc
	ld bc, .l1973
	push bc
	ld a, $03
	ld [$2000], a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, c
	ld [$2000], a
	jp hl
.l1973:
	pop hl
	push hl
	call Func_00_1aca
	pop hl
	push hl
	ld a, l
	add a, $16
	ld l, a
	ld c, [hl]
	sub a, $02
	ld l, a
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l1990
	sub a, b
	jr .l19a3
.l1990:
	sub a, b
	bit 7, b
	jr nz, .l199d
	bit 7, a
	jr nz, .l19a3
	ld a, $80
	jr .l19a3
.l199d:
	bit 7, a
	jr z, .l19a3
	ld a, $7f
.l19a3:
	and a, a
	jr z, .l19b0
	sra a
	sra a
	sra a
	jr nz, .l19b0
	ld a, $01
.l19b0:
	add a, b
	ld d, a
	inc l
	ld [hl+], a
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	bit 1, c
	jr z, .l19be
	add a, $46
.l19be:
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l19c8
	sub a, b
	jr .l19db
.l19c8:
	sub a, b
	bit 7, b
	jr nz, .l19d5
	bit 7, a
	jr nz, .l19db
	ld a, $80
	jr .l19db
.l19d5:
	bit 7, a
	jr z, .l19db
	ld a, $7f
.l19db:
	and a, a
	jr z, .l19f0
	bit 7, a
	jr nz, .l19ea
	cp a, $04
	jr c, .l19f0
	ld a, $03
	jr .l19f0
.l19ea:
	cp a, $fd
	jr nc, .l19f0
	ld a, $fd
.l19f0:
	add a, b
	ld e, a
	cp a, b
	inc l
	ld [hl-], a
	ld a, l
	sub a, $04
	ld l, a
	ld a, d
	and a, a
	jr z, .l1a0b
	ld a, [hl]
	add a, d
	ld d, a
	and a, $0f
	ld [hl], a
	sra d
	sra d
	sra d
	sra d
.l1a0b:
	inc l
	ld a, e
	and a, a
	jr z, .l1a1e
	ld a, [hl]
	add a, e
	ld e, a
	and a, $0f
	ld [hl], a
	sra e
	sra e
	sra e
	sra e
.l1a1e:
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl]
	ld [wDEAB], a
	ld a, l
	add a, $09
	ld l, a
	ld a, [hl+]
	ld [wDEBE], a
	ld a, [hl-]
	ld [wDEBF], a
	ld a, l
	add a, $f3
	ld l, a
	push hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [$4000]
	push af
	call Func_00_276c
	pop af
	ld [$2000], a
	pop hl
	push hl
	ld a, l
	add a, $15
	ld l, a
	pop hl
	ld a, [wDEBE]
	bit 1, a
	jr nz, .l1a61
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	jr .l1a65
.l1a61:
	inc l
	inc l
	inc l
	inc l
.l1a65:
	ld a, l
	add a, $0b
	ld l, a
	ld a, [wDEC0]
	ld [hl+], a
	ld a, [wDEBE]
	ld [hl+], a
	pop hl
	pop bc
	push bc
	push hl
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl+]
	ld d, a
	ld a, l
	add a, $05
	ld l, a
	ld e, [hl]
	set 7, [hl]
	inc l
	ld a, d
	ld d, [hl]
	ld l, a
	ld a, e
	rla
	jr c, .l1a8d
	call Func_00_2252
.l1a8d:
	pop hl
	pop bc
.l1a8f:
	ld a, c
	add a, $06
	ld c, a
	ld a, l
	add a, $20
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	pop de
	dec e
	jp nz, .l1927
	ret

Func_00_1aa1:
	ld a, $1f
	ld [$2000], a
	ld hl, wDECB
	ld a, [hl]
	inc a
	and a, $1f
	ld [hl], a
	sra a
	sra a
IF _ENGLISH
	ld hl, Data_1f_492c
ELIF _JAPANESE
	ld hl, Data_1f_492c_JPProto
ENDC
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ld d, a
	and a, $01
	swap a
	rlca
	ld e, a
	ld a, d
	and a, $fe
	ld hl, wDF5B
	ld [hl+], a
	ld [hl], e
	ret

Func_00_1aca:
	push hl
	ld a, l
	add a, $1c
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l1ad9
	dec a
	jr z, .l1ad9
	ld [hl], a
	pop hl
	ret
.l1ad9:
	ld b, h
	ld c, l
	dec c
	ld a, [bc]
	ld l, a
	dec c
	ld a, [bc]
	ld h, a

Jump_00_1ae1:
	pop bc
	ld a, [hl+]
	bit 7, a
	jp z, Jump_00_1c53
	cp a, $9c
	jp z, Jump_00_1c31
	push bc
	cp a, $80
	jr z, .l1b3f
	cp a, $81
	jr z, .l1b44
	cp a, $82
	jp z, .l1be0
	cp a, $83
	jp z, .l1bcc
	cp a, $84
	jr z, .l1b81
	cp a, $95
	jr z, .l1b3d
	cp a, $90
	jr z, .l1b75
	cp a, $99
	jp z, .l1b94
	cp a, $96
	jr z, .l1b63
	cp a, $85
	jr z, .l1b4c
	cp a, $97
	jp z, .l1ba0
	cp a, $91
	jp z, .l1bb0
	cp a, $98
	jr z, .l1b8a
	cp a, $93
	jp z, .l1bfe
	cp a, $9a
	jp z, .l1b56
	cp a, $9e
	jp z, Jump_00_1c3d
	cp a, $9f
	jp z, Jump_00_1c48
	jr Jump_00_1ae1
.l1b3d:
	pop bc
	ret
.l1b3f:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jr Jump_00_1ae1
.l1b44:
	ld a, c
	add a, $0f
	ld c, a
	ld a, [hl+]
	ld [bc], a
	jr Jump_00_1ae1
.l1b4c:
	ld a, c
	add a, $1f
	ld c, a
	ld a, [hl+]
	and a, $7f
	ld [bc], a
	jr Jump_00_1ae1
.l1b56:
	push hl
	ld hl, hFFAA
	ld a, [hl]
	inc a
	jr z, .l1b5f
	ld [hl], a
.l1b5f:
	pop hl
	jp Jump_00_1ae1
.l1b63:
	push bc
	push hl
	ld h, b
	ld l, c
	ld a, $de
	ld [hl+], a
	ld a, $ab
	ld [hl-], a
	call Func_00_2596
	pop hl
	pop bc
	jp Jump_00_1ae1
.l1b75:
	ld a, c
	add a, $0d
	ld c, a
	ld a, [bc]
	inc a
	and a, $01
	ld [bc], a
	jp Jump_00_1ae1
.l1b81:
	ld a, c
	add a, $1d
	ld c, a
	ld a, [hl+]
	ld [bc], a
	jp Jump_00_1ae1
.l1b8a:
	ld a, [hl+]
	push af
	call Func_00_1c24
	pop af
	ld [de], a
	jp Jump_00_1ae1
.l1b94:
	call Func_00_1c24
	ld a, [de]
	and a, a
	jp z, Jump_00_1ae1
	inc hl
	jp Jump_00_1ae1
.l1ba0:
	ld a, c
	add a, $15
	ld c, a
	ld a, [hl+]
	ld d, a
	ld [bc], a
	ld a, c
	add a, $fe
	ld c, a
	ld a, d
	ld [bc], a
	jp Jump_00_1ae1
.l1bb0:
	ld a, c
	add a, $0d
	ld c, a
	ld a, [bc]
	bit 0, a
	ld a, [hl+]
	jr z, .l1bbc
	dec a
	cpl
.l1bbc:
	ld d, a
	ld a, c
	add a, $07
	ld c, a
	ld a, d
	ld [bc], a
	ld a, c
	add a, $fe
	ld c, a
	ld a, d
	ld [bc], a
	jp Jump_00_1ae1
.l1bcc:
	ld a, c
	add a, $1d
	ld c, a
	ld a, [bc]
	dec a
	jr z, .l1bdb
	ld [bc], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp Jump_00_1ae1
.l1bdb:
	inc hl
	inc hl
	jp Jump_00_1ae1
.l1be0:
	ld a, c
	add a, $0d
	ld c, a
	ld a, [bc]
	bit 0, a
	jr z, .l1bf2
	ld a, c
	add a, $05
	ld c, a
	ld a, [hl+]
	dec a
	cpl
	jr .l1bf7
.l1bf2:
	ld a, c
	add a, $05
	ld c, a
	ld a, [hl+]
.l1bf7:
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	jp Jump_00_1ae1
.l1bfe:
	ld a, [hl+]
	cp a, $02
	jr z, .l1c0a
	cp a, $03
	jr z, .l1c17
	jp .l1b3f
.l1c0a:
	call Func_00_1c24
	ld a, [de]
	and a, a
	jp z, .l1b3f
	inc hl
	inc hl
	jp Jump_00_1ae1
.l1c17:
	call Func_00_1c24
	ld a, [de]
	and a, a
	jp nz, .l1b3f
	inc hl
	inc hl
	jp Jump_00_1ae1

Func_00_1c24:
	ld a, c
	and a, $e0
	srl a
	srl a
	add a, $a4
	ld e, a
	ld d, $c2
	ret

Jump_00_1c31:
	ld a, c
	add a, $1c
	ld c, a
	ld a, [hl+]
	and a, $03
	add a, $03
	ld [bc], a
	jr Func_00_1c6c

Jump_00_1c3d:
	ld a, c
	add a, $16
	ld c, a
	ld a, [bc]
	res 0, a
	ld [bc], a
	jp Jump_00_1ae1

Jump_00_1c48:
	ld a, [hl+]
	ld de, wDF56
	add a, e
	ld e, a
	ld a, [hl+]
	ld [de], a
	jp Jump_00_1ae1

Jump_00_1c53:
	ld d, a
	call Func_00_1c6c
	ld a, c
	sub a, $0d
	ld c, a
	ld a, d
	rra
	rra
	and a, $1f
	ld [bc], a
	ld a, c
	add a, $0e
	ld c, a
	ld a, d
	and a, $03
	add a, $03
	ld [bc], a
	ret

Func_00_1c6c:
	ld a, c
	and a, $e0
	add a, $1a
	ld c, a
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	ret

Func_00_1c78:
	ldh a, [hFFFB]
	and a, a
	ret nz
	ld a, [wDEB4]
	and a, a
	jr z, .l1ccc
	ld hl, wDED3
	ld a, [hl]
	ld d, a
	ldh a, [hFFAB]
	cp a, d
	jr z, .l1ccc
	ld [hl], a
	ld d, a
	ld a, [wC5EC]
	cp a, $01
	jr nz, .l1c99
	ld a, [wC5EE]
	ld d, a
.l1c99:
	ld a, d
	push af
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
IF _ENGLISH
	ld hl, $474c
ELIF _JPPROTO
	ld hl, Data_05_474c_JPProto
ELIF _JP
	ld hl, Data_05_474c_JP
ENDC
	add hl, bc
	ld bc, $8e80
	ld d, $1f
	ld e, $02
	call Func_00_3423
	pop af
	swap a
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
IF _ENGLISH
	ld hl, $474c
ELIF _JPPROTO
	ld hl, Data_05_474c_JPProto
ELIF _JP
	ld hl, Data_05_474c_JP
ENDC
	add hl, bc
	ld bc, $8ea0
	ld d, $1f
	ld e, $02
	call Func_00_3423
.l1ccc:
	ld hl, wDED2
	ld a, [hl]
	ld d, a
	and a, a
	jr z, .l1ce3
	dec a
	ld [hl], a
	ld hl, wDED1
	ld a, [hl]
	cp a, $1e
	jr z, .l1ced
	inc a
	inc a
	ld [hl], a
	jr .l1ced
.l1ce3:
	ld hl, wDED1
	ld a, [hl]
	and a, a
	jr z, .l1ced
	dec a
	dec a
	ld [hl], a
.l1ced:
	ld a, [wDED1]
	and a, a
	ret z
	sub a, $0a
	ld e, a
	ld d, $19
	push de
IF _JP
	ld a, $06
	ld [wDED0], a
ENDC
	ld a, [wC5EC]
	cp a, $01
	jr z, .l1d27
	ld a, $1f
	ld [$2000], a
IF _ENGLISH
	ld hl, Data_1f_492c
ELIF _JAPANESE
	ld hl, Data_1f_492c_JPProto
ENDC
	ld a, [wDECB]
	sra a
	sra a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ld h, a
	and a, $01
	ld l, a
	ld a, h
	and a, $fe
	ld h, a
	ld d, $0f
	ld bc, Data_00_1d50
	ld a, $01
	call Func_00_2192
	jr .l1d41
.l1d27:
	ld hl, $7800
	ld a, [wDE9E]
	bit 3, a
	jr z, .l1d33
	ld h, $7c
.l1d33:
	ld bc, Data_00_1d50
	ld a, $02
	ld d, $0f
	call Func_00_2192
	pop de
	ld d, $1e
	push de
.l1d41:
	pop de
	dec e
	dec e
	ld h, $e8
	ld l, $00
	ld bc, Data_00_1d50
	ld a, $02
	jp Func_00_2192

Data_00_1d50:
	db $00, $fc, $00, $08

Func_00_1d54:
	ld a, $1f
	ld [$2000], a
	ld d, $01
	call Func_00_3935
	ld a, $05
	ld [$2000], a
	ret

Func_00_1d64:
	ldh a, [hFFFB]
	and a, a
	jr z, .l1d95
IF _US || _REVA || _JPPROTO
	ld a, $05
	ld [$2000], a
	call Func_05_4573
ELIF _PROTO
	ld hl, wC5F9
	ld a, $ff
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
ELIF _JP
	ld a, $05
	ld [$2000], a
	call Func_05_4573
	ld a, $22
	ld [$2000], a
	call Func_22_7741_JP
ENDC
	ld hl, $9c01
	ld a, $e2
	ld b, $e7
	ld [hl+], a
	inc a
	ld [hl], b
	inc hl
	ld [hl+], a
	inc a
	ld [hl+], a
	inc a
	ld [hl], b
	inc hl
	ld [hl+], a
	inc a
	ld [hl+], a
	ld a, $1f
	ld [$2000], a
IF _ENGLISH
	ld bc, Data_1f_4ea4
ELIF _JAPANESE
	ld bc, Data_1f_48ac
ENDC
	ld d, $01
	ld hl, $8e70
IF !_PROTO
	jp Func_00_3935
ELIF _PROTO
	call Func_00_3935
	ret
ENDC
.l1d95:
	ld a, $1f
	ld [$2000], a
IF _ENGLISH
	ld bc, Data_1f_488c
ELIF _JAPANESE
	ld bc, Data_1f_488c_JPProto
ENDC
	ld d, $02
	ld hl, $8e60
	call Func_00_3935
	ldh a, [hFFAA]
	ld [wDED4], a
	dec a
	cp a, $13
	jr c, .l1db1
	ld a, $12
.l1db1:
	and a, a
	jr z, .l1dc9
	ld e, a
	ld d, a
	ld hl, $9c00
	ld a, $e6
.l1dbb:
	ld [hl+], a
	dec e
	jr nz, .l1dbb
	ld e, d
	ld hl, $9c20
	ld a, $e7
.l1dc5:
	ld [hl+], a
	dec e
	jr nz, .l1dc5
.l1dc9:
	ld hl, $9c12
	ld a, $e2
	ld [hl+], a
	ld a, $e4
	ld [hl+], a
	ld hl, $9c32
	dec a
	ld [hl+], a
	ld a, $e5
	ld [hl+], a
IF _JP
	ld a, $22
	ld [$2000], a
	call Func_22_7754_JP
ENDC
	ld a, $01
	ld [wDF6B], a
	ret

Func_00_1de0:
	ld [wDF51], a
	ld a, $ff
	ld [wDF52], a
	ld a, [wDF54]
	and a, a
	jr nz, .l1df7
	ld a, $01
	call Func_00_26a0
	and a, a
	ld [wDF54], a
.l1df7:
	ld a, $3c
	ld [wDF50], a
	ld a, $1e
	ld [wDF53], a
	ret
IF !_JP

Func_00_1e02:
	call Func_00_2091
ELIF _JP

Func_00_1e02:
	call Func_00_2095
ENDC
	call Func_00_1e09
	ret

Func_00_1e09:
	ld a, [wDE9E]
	bit 0, a
	jr nz, .l1e2d
	ld hl, wC100
	ld bc, wC0B0
	ld e, $08
.l1e18:
	ld a, [hl]
	inc a
	call nz, Func_00_1e49
	ld a, c
	add a, $06
	ld c, a
	ld a, l
	add a, $20
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l1e18
	ret
.l1e2d:
	ld hl, wC1E0
	ld bc, wC0DA
	ld e, $08
.l1e35:
	ld a, [hl]
	inc a
	call nz, Func_00_1e49
	ld a, c
	sub a, $06
	ld c, a
	ld a, l
	sub a, $20
	ld l, a
	jr nc, .l1e45
	dec h
.l1e45:
	dec e
	jr nz, .l1e35
	ret

Func_00_1e49:
	push de
	push bc
	push hl
IF !_JP
	xor a, a
	ld [wDED0], a
ENDC
	ld a, l
IF !_JP
	add a, $1e
ELIF _JP
	add a, $0f
ENDC
	ld l, a
IF !_JP
	ld a, [hl]
	cp a, $33
	jr nz, .l1e60
.l1e59:
	ld a, $10
	ld [wDED0], a
	jr .l1e64
.l1e60:
	cp a, $36
	jr z, .l1e59
.l1e64:
	ld a, l
	add a, $f0
	ld l, a
ELIF _JP
	ld a, [hl-]
	push bc
	push hl
	ld c, a
	call Func_00_3b41_JP
	pop hl
	pop bc
ENDC
	ld a, [hl]
	rlca
	jr nc, .l1eb0
	rlca
	jr c, .l1eb0
	ld a, [bc]
	and a, a
	jr nz, .l1eb0
	ld a, [hl]
	or a, $c0
	ld [hl+], a
	and a, $3f
	ld e, a
	ld d, [hl]
	ld a, l
	add a, $f4
	ld c, a
	ld b, h
	call Func_00_2287
	push af
	ld a, d
	ld [bc], a
	inc c
	pop af
	push bc
	sub a, e
	ld c, a
	add a, a
	add a, c
	ld c, a
	ld d, e
	ld e, $00
	ld a, d
	and a, a
	jr z, .l1e9d
.l1e95:
	ld a, [hl+]
	add a, e
	ld e, a
	inc hl
	inc hl
	dec d
	jr nz, .l1e95
.l1e9d:
	ld a, [hl]
	sla e
	rl d
	add hl, de
	ld b, $00
	add hl, bc
	pop bc
	ld d, a
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	inc c
	ld a, d
	ld [bc], a
.l1eb0:
	pop hl
	push hl
	ld a, l
	add a, $17
	ld l, a
	bit 5, [hl]
	jr nz, .l1f2d
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	cp a, $07
	jr z, .l1f31
	cp a, $08
	jp z, .l1fb2
	cp a, $14
	jp z, .l1fb2
	ld a, l
	add a, $e5
	ld l, a
.l1ed1:
	ld a, [hl+]
	ld [$2000], a
	and a, a
	jr z, .l1f2d
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	push af
	ld a, [hl+]
	ld d, a
	inc l
	inc l
	inc l
	inc l
	inc l
	ld e, [hl]
	push de
	push bc
.l1ee8:
	ld a, l
	add a, $12
	ld l, a
	bit 7, [hl]
	jr z, .l1ef9
	add a, $eb
	ld l, a
	ld d, [hl]
	inc l
	inc l
	ld e, [hl]
	jr .l1f21
.l1ef9:
	add a, $ed
	ld l, a
	ld a, [hl-]
	ld e, a
	ld a, [hl-]
	ld d, a
	ld a, [hl-]
	ld c, a
	ld b, [hl]
	ld hl, wDE91
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	and a, a
	jr nz, .l1f29
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wDE8F
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l1f29
	ld a, l
	sub a, $28
	ld d, a
.l1f21:
	pop bc
	pop hl
	pop af
.l1f24:
	call Func_00_2192
	jr .l1f2d
.l1f29:
	add sp, 6
	pop hl
	push hl
.l1f2d:
	pop hl
	pop bc
	pop de
	ret
.l1f31:
	ld a, l
	add a, $e9
	ld l, a
	ld d, [hl]
	ld e, $00
	add a, $18
	ld l, a
	ld a, [hl]
	and a, $3f
	add a, a
	add a, a
	add a, d
	ld d, a
	bit 7, [hl]
	jr nz, .l1f54
	ld bc, Data_00_2053
	ld a, l
	add a, $ee
	ld l, a
	ld a, $02
	push af
	push de
	push bc
	jr .l1ee8
.l1f54:
	push de
	ld a, [hl]
	and a, $3f
	swap a
	add a, $38
	ld b, a
	ld c, $1c
	ld a, l
	add a, $eb
	ld l, a
	call Func_00_2057
	or a, c
	jr z, .l1f76
	ld a, $32
	ld [wDEF8], a
	ld a, $02
	ld bc, Data_00_2053
	pop hl
	jr .l1f24
.l1f76:
	ld a, l
	add a, $0a
	ld l, a
	ld a, [hl]
	and a, $7f
	ld b, $01
	jr z, .l1f86
.l1f81:
	rl b
	dec a
	jr nz, .l1f81
.l1f86:
	ld a, [wDF23]
	or a, b
	ld [wDF23], a
	push de
	ld a, l
	and a, $e0
	ld l, a
	ld a, $ff
	ld [hl], a
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	ld b, a
	ld a, [wDEF7]
	cp a, b
	jr z, .l1fa5
	ld a, b
	call Func_00_273d
.l1fa5:
	pop de
	ld a, $02
	ld bc, Data_00_2053
	pop hl
	call Func_00_2192
	jp .l1f2d
.l1fb2:
	ld a, l
	add a, $01
	ld l, a
	bit 7, [hl]
	jr nz, .l1fc0
	add a, $e4
	ld l, a
	jp .l1ed1
.l1fc0:
	bit 6, [hl]
	jr nz, .l2004
	ld b, $48
	ld c, $1c
	ld a, l
	add a, $eb
	ld l, a
	call Func_00_2057
	or a, c
	jr z, .l1fd9
	ld a, l
	add a, $ee
	ld l, a
	jp .l1ed1
.l1fd9:
	ld a, l
	add a, $0a
	ld l, a
	set 6, [hl]
	ld a, [hl]
	and a, $3f
	push hl
	ld hl, hFFB3
	add a, l
	ld l, a
	ld a, [hl]
	ld c, a
	call Func_00_1de0
	ld a, c
	cp a, $99
	jr z, .l1ff6
	add a, $01
	daa
	ld [hl], a
.l1ff6:
	pop hl
	ld a, l
	add a, $fe
	ld l, a
	ld e, $3c
	ld [hl], e
	add a, $e6
	ld l, a
	jp .l1ed1
.l2004:
	ld a, l
	ld e, a
	add a, $fe
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l2030
	dec a
	ld [hl], a
	ld b, a
	push hl
	cp a, $1e
	jr nz, .l2022
	ld l, e
	ld a, [hl]
	and a, $3f
	ld hl, hFFB3
	add a, l
	ld l, a
	ld a, [hl]
	ld [wDF51], a
.l2022:
	pop hl
	ld a, [wDF50]
	cp a, b
	jr nz, .l2041
	ld a, l
	add a, $e6
	ld l, a
	jp .l1ed1
.l2030:
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l2041
	dec a
	ld [hl], a
	ld a, l
	add a, $f7
	ld l, a
	jp .l1ed1
.l2041:
	ld a, l
	and a, $e0
	ld l, a
	ld a, $ff
	ld [hl], a
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	call Func_00_273d
	jp .l1f2d

Data_00_2053:
	db $f8, $fc, $00, $08

Func_00_2057:
	ld d, [hl]
	ld a, b
	sub a, d
	jr z, .l206c
	jr c, .l2066
	ld b, $0f
	cp a, b
	jr nc, .l206c
	ld a, b
	jr .l206c
.l2066:
	ld b, $f1
	cp a, b
	jr c, .l206c
	ld a, b
.l206c:
	ld b, a
	inc l
	inc l
	ld e, [hl]
	inc l
	ld a, c
	sub a, e
	jr z, .l2085
	jr c, .l207f
	ld c, $0f
	cp a, c
	jr nc, .l2085
	ld a, c
	jr .l2085
.l207f:
	ld c, $f1
	cp a, c
	jr c, .l2085
	ld a, c
.l2085:
	ld c, a
	ld a, l
	add a, $05
	ld l, a
	ld a, b
	ld [hl+], a
	ld [hl], c
	inc l
	ld [hl+], a
	ld [hl], c
	ret
IF !_JP

Func_00_2091:
	xor a, a
	ld [wDED0], a
ENDC

Func_00_2095:
	ld hl, wC200
	ld e, $14
.l209a:
	ld a, [hl]
	inc a
	call nz, Func_00_20ab
	ld a, l
	add a, $08
	ld l, a
	dec e
	jr nz, .l209a
IF !_JP
	xor a, a
	ld [wDED0], a
ENDC
	ret

Func_00_20ab:
	push de
	push hl
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	and a, a
	jp nz, Jump_00_2138
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wDE91
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	and a, a
	jr nz, Jump_00_211b
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wDE8F
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, h
	and a, a
	jr nz, Jump_00_211b
	ld a, l
	sub a, $28
	ld d, a
	cp a, $a8
	jr nc, Jump_00_211b

Jump_00_20e3:
	ld hl, wDF5B
	ld b, [hl]
	inc l
	ld c, [hl]
	ld a, [wC5EC]
	cp a, $01
IF !_JP
	jr z, Jump_00_211e
ELIF _JP
	jr z, Jump_00_2106_jp
	ld a, $06
	or a, c
	ld c, a
ENDC
	ld hl, wDEBB
	ld l, [hl]
	inc l
	jr z, Jump_00_211b
	dec l
	ld h, $c0
	ld a, d
	sub a, $04
	ld d, a
	ld a, e
	sub a, $0c
	ld e, a
	ld [hl], e
	inc l
	ld [hl], d
	inc l
	ld [hl], b
	inc l
	ld [hl], c
	inc l
	ld a, l
	cp a, $a0
	jr z, .l2116
	ld [wDEBB], a
	xor a, a
	ld [hl], a
	jr Jump_00_211b
.l2116:
	ld a, $ff
	ld [wDEBB], a

Jump_00_211b:
	pop hl
	pop de
	ret
IF _JP

Jump_00_2106_jp:
	ld a, $06
	ld [wDED0], a
ENDC

Jump_00_211e:
	ld hl, $7800
	ld a, [wDE9E]
	bit 3, a
	jr z, .l212a
	ld h, $7c
.l212a:
	ld bc, Data_00_2134
	ld a, $02
	call Func_00_2192
	jr Jump_00_211b

Data_00_2134:
	db $f2, $fc, $00, $08

Jump_00_2138:
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	add a, d
	ld d, a
	ld a, [hl]
	add a, e
	ld e, a
	dec l
	dec l
	ld [hl], e
	dec l
	ld [hl], d
	ld a, d
	cp a, $b4
	jr nc, .l2155
	ld a, e
	cp a, $a0
	jr c, Jump_00_20e3
.l2155:
	ld a, l
	sub a, $03
	ld l, a
	ld a, $ff
	ld [hl], a
	ld a, [wC5EC]
	cp a, $01
	jr nz, .l2176
	ld hl, wC5EE
	ld a, [hl]
	and a, a
	jr z, .l2176
	sub a, $01
	daa
	ld [hl], a
	and a, a
	jr nz, .l2176
	ld a, $0e
	ld [wDF57], a
.l2176:
	ld hl, hFFAB
	ld a, [hl]
	cp a, $99
	jr nz, .l218a
	xor a, a
	ld [hl], a
	ld hl, hFFAA
	ld a, [hl]
	inc a
	jr z, Jump_00_211b
	ld [hl], a
	jr Jump_00_211b
.l218a:
	add a, $01
	daa
	ld [hl], a
	jr Jump_00_211b
IF !_JP
	db $f0, $fc
ENDC

Func_00_2192:
	and a, a
	ret z
	push af
	ld a, b
	ld b, l
	ld [wC5C4], a
	ld a, c
	ld c, h
	ld [wC5C5], a
	pop af
	ld hl, wDEBB
	ld l, [hl]
	inc l
	ret z
	dec l
	add a, a
	add a, a
	push af
	add a, l
	cp a, $a0
	ld l, a
	jr c, .l21c5
	ld a, l
	sub a, $a0
	ld l, a
	pop af
	sub a, l
	jr z, .l21bf
	push af
	ld a, $ff
	ld l, $a0
	jr .l21c5
.l21bf:
	ld a, $ff
	ld [wDEBB], a
	ret
.l21c5:
	ld [wDEBB], a
	ld h, $c0
	pop af
	di
	ld [wDEAE], sp
	ld sp, hl
	ld [wDEAD], a
	ld a, [wC5C4]
	ld h, a
	ld a, [wC5C5]
	ld l, a
	swap b
	ld a, b
	rlca
	and a, $f0
	ld b, a
	ld a, [wDED0]
	or a, b
	ld b, a
	ld a, [wDEAD]
	srl a
	add a, c
	ld [wC5C4], a
	bit 5, b
	jr nz, .l220a
.l21f4:
	ld a, [hl+]
	add a, e
	ld e, a
	ld a, [hl+]
	add a, d
	ld d, a
	cp a, $a8
	jr nc, .l2200
	push bc
	push de
.l2200:
	inc c
	inc c
	ld a, [wC5C4]
	cp a, c
	jr nz, .l21f4
	jr .l2226
.l220a:
	ld a, d
	sub a, $07
	ld d, a
.l220e:
	ld a, [hl+]
	add a, e
	ld e, a
	ld a, [hl+]
	dec a
	cpl
	add a, d
	ld d, a
	cp a, $a8
	jr nc, .l221c
	push bc
	push de
.l221c:
	inc c
	inc c
	ld a, [wC5C4]
	cp a, c
	jr nz, .l220e
	jr .l2226
.l2226:
	ld a, [wDEAE]
	ld l, a
	ld a, [wDEAF]
	ld h, a
	ld sp, hl
	ei
	ret

Func_00_2231:
	xor a, a
	ld [wDEBB], a
	ld hl, wC000
	ld e, $0a
	xor a, a
.l223b:
	ld [hl+], a
	inc l
	inc l
	inc l
	ld [hl+], a
	inc l
	inc l
	inc l
	ld [hl+], a
	inc l
	inc l
	inc l
	ld [hl+], a
	inc l
	inc l
	inc l
	dec e
	jr nz, .l223b
	ld a, $ff
	ld [hl+], a
	ret

Func_00_2252:
	ld a, $01
	ld [bc], a
	inc c
	inc c
	ld a, l
	ld [bc], a
	dec c
	call Func_00_2287
	ld d, $00
	ld a, e
	add a, a
	add a, e
	ld e, a
	add hl, de
	ld a, [hl+]
	add a, a
	ld [bc], a
	inc c
	inc c
	ld a, [hl+]
	ld e, [hl]
	ld d, $00
	rra
	rr d
	rra
	rr d
	rra
	rr d
	ld [bc], a
	inc c
	swap e
	ld a, e
	rlca
	and a, $1f
	or a, d
	ld [bc], a
	inc c
	ld a, e
	rlca
	and a, $e0
	ld [bc], a
	ret

Func_00_2287:
	ld a, $06
	ld hl, $4001
	ld [$2000], a
	push bc
	ld b, $00
	ld c, d
	add hl, bc
	add hl, bc
	add hl, bc
	pop bc
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, d
	ld [$2000], a
	ld a, [hl+]
	dec a
	cp a, e
	jr nc, .l22a6
	ld e, a
.l22a6:
	inc a
	ret

Jump_00_22a8:
	push de
	push af
	ld a, $10
	ld [$2000], a
	ld hl, Data_10_4009
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	ld a, b
	call Func_00_3353
	pop af
	ld b, $00
	rla
	rl b
	rla
	rl b
	rla
	rl b
	ld c, a
	add hl, bc
	ld a, [hl]
	and a, a
	jp z, .l2402
	ld b, h
	ld c, l
	ld hl, hFFD7
	ld e, $04
.l22d5:
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l22d5
	ld hl, hFFD7
	pop de
	ld a, $0a
	ld [$0000], a
	ld a, [de]
	bit 0, a
	jr z, .l22f3
	xor a, a
	ld [$0000], a
	ld a, $ff
	ret
.l22f3:
	push de
	xor a, a
	ld [$0000], a
	push hl
	ld hl, wC100
	ld e, $08
	ld bc, $0020
	ld d, $ff
.l2303:
	ld a, [hl]
	cp a, d
	jr z, .l230f
	add hl, bc
	dec e
	jr nz, .l2303
	add sp, 4
	ld a, d
	ret
.l230f:
	pop bc
	push hl
	ld a, [bc]
	ld e, a
	ld a, $1f
	ld [$2000], a
	ld hl, $4001
	xor a, a
	sla e
	rla
	sla e
	rla
	ld d, a
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld a, l
	add a, $07
	ld l, a
	ld a, [de]
	call Func_00_26a0
	and a, a
	jr nz, .l2336
	pop de
	ld a, $ff
	ret
.l2336:
	ld [hl+], a
	ld [hl+], a
	push de
	ld a, l
	swap a
	and a, $0e
IF !_JP
	add a, $c7
ELIF _JP
	add a, $c6
ENDC
	ld e, a
	ld d, $ff
	ld a, [wDE9A]
	ld [de], a
	inc e
	ld a, [wDE9B]
	ld [de], a
	ld a, l
	swap a
	and a, $0e
IF !_JP
	add a, $b7
ELIF _JP
	add a, $b6
ENDC
	ld e, a
	ld d, $ff
	ld a, $7f
	ld [de], a
	inc e
	ld [de], a
	di
	pop de
	ld a, l
	and a, $e0
	ld l, a
	pop de
	add sp, -4
	ei
	ld a, $0a
	ld [$0000], a
	ld a, [de]
	set 0, a
	ld [de], a
	xor a, a
	ld [$0000], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl], a
	ld a, l
	add a, $06
	ld l, a
	inc bc
	ld a, [wDE9A]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, [bc]
	swap a
	rlca
	and a, $1e
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	ld a, [wDE9B]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, [bc]
	rlca
	and a, $1e
	jr nz, .l23b4
	ldh a, [hFFE0]
.l23b4:
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld a, $c0
	ld [hl+], a
	ld e, $0b
	xor a, a
.l23c2:
	ld [hl+], a
	dec e
	jr nz, .l23c2
	pop de
	add sp, 2
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, $1f
	ld [$2000], a
	inc de
	inc de
	ld a, [de]
	ld [hl+], a
	ld [hl], a
	xor a, a
	ld [hl-], a
	dec de
	ld a, [de]
	ld d, h
	ld e, l
	inc bc
	push bc
	ld b, $00
	ld hl, $4001
	ld c, a
	add a, a
	add a, c
	ld c, a
	jr nc, .l23ed
	inc b
.l23ed:
	add hl, bc
	ld a, $03
	ld [$2000], a
	ld a, e
	and a, $e0
	ld e, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, c
	ld [$2000], a
	pop bc
	jp hl
.l2402:
	inc l
	ld a, [hl+]
	ld c, a
	ld b, $00
	pop de
	ld a, $0a
	ld [$0000], a
	ld a, [de]
	push af
	xor a, a
	ld [$0000], a
	pop af
	push bc
.l2415:
	bit 0, a
	jr nz, .l241e
	call Func_00_2436
	set 0, a
.l241e:
	inc b
	inc hl
	rrca
	dec c
	jr nz, .l2415
	pop bc
.l2425:
	rlca
	dec c
	jr nz, .l2425
	push af
	ld a, $0a
	ld [$0000], a
	pop af
	ld [de], a
	xor a, a
	ld [$0000], a
	ret

Func_00_2436:
	push af
	push hl
	push bc
	push de
	ld a, [hl]
	push af
	ld hl, wC200
	ld e, $14
	ld bc, $0008
	ld d, $ff
.l2446:
	ld a, [hl]
	cp a, d
	jr z, .l2452
	add hl, bc
	dec e
	jr nz, .l2446
	add sp, 6
	jr .l249a
.l2452:
	pop af
	di
	pop de
	pop bc
	add sp, -4
	ei
	ld [hl], d
	inc l
	ld [hl], e
	inc l
	ld [hl], b
	inc l
	ld c, a
	ld a, [wDE9A]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, c
	swap a
	rlca
	and a, $1e
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	ld a, [wDE9B]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, c
	rlca
	and a, $1e
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
.l249a:
	pop de
	pop bc
	pop hl
	pop af
	ret

Func_00_249f:
	push hl
	ld h, a
	ld a, [$4000]
	push af
	ld a, h
	call Func_00_24b5
	inc a
	jr nz, .l24ae
	ld l, $ff
.l24ae:
	pop af
	ld [$2000], a
	ld a, l
	pop hl
	ret

Func_00_24b5:
	push bc
	push de
	push af
	ld hl, wC100
	ld e, $08
	ld bc, $0020
	ld d, $ff
.l24c2:
	ld a, [hl]
	cp a, d
	jr z, .l24ce
	add hl, bc
	dec e
	jr nz, .l24c2
	add sp, 6
	ld a, d
	ret
.l24ce:
	pop af
	push hl
	ld e, a
	ld a, $1f
	ld [$2000], a
	ld hl, $4001
	xor a, a
	sla e
	rla
	sla e
	rla
	ld d, a
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld a, l
	add a, $07
	ld l, a
	ld a, [de]
	call Func_00_26a0
	and a, a
	jr nz, .l24f5
	add sp, 4
	ld a, $ff
	ret
.l24f5:
	ld [hl+], a
	ld [hl+], a
	push de
	ld a, l
	swap a
	and a, $0e
IF !_JP
	add a, $b7
ELIF _JP
	add a, $b6
ENDC
	ld e, a
	ld d, $ff
	ld a, $7f
	ld [de], a
	inc e
	ld [de], a
	ld a, l
	and a, $e0
	ld l, a
	ld de, wDEAB
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl], a
	di
	pop de
	pop de
	pop bc
	add sp, -6
	ei
	ld a, l
	add a, $06
	ld l, a
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld a, $c0
	ld [hl+], a
	ld e, $0b
	xor a, a
.l2530:
	ld [hl+], a
	dec e
	jr nz, .l2530
	pop de
	add sp, 4
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, $1f
	ld [$2000], a
	inc de
	inc de
	ld a, [de]
	ld [hl+], a
	ld [hl], a
	xor a, a
	ld [hl-], a
	dec de
	ld a, [de]
	ld d, h
	ld e, l
	ld b, $00
	ld hl, $4001
	ld c, a
	add a, a
	add a, c
	ld c, a
	jr nc, .l2559
	inc b
.l2559:
	add hl, bc
	ld a, $03
	ld [$2000], a
	ld a, e
	and a, $e0
	ld e, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, c
	ld [$2000], a
	ld bc, hFFD7
	jp hl

Func_00_2570:
	ld hl, wDF28
	ld a, [hl]
	inc a
	jr z, .l2581
	dec a
	ld e, a
	ld d, $c1
	ld a, [de]
	inc a
	ret nz
	dec a
	ld [hl], a
	ret
.l2581:
	ld l, $00
	ld a, [hl]
	and a, $fe
	ret nz
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $19
	ret c
	cp a, $20
	ret nc
	ld a, $80
	ld [hl], a
	ret

Func_00_2596:
	ld e, l
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $05
	jr nz, .l25b1
	ld a, [wDF00]
	and a, $fe
	jr z, .l25b1
	ld a, [wC5F4]
	and a, a
	jr z, .l25b1
	dec a
	ld [wC5F4], a
.l25b1:
	ld l, e
	ld e, l
	ld a, l
	add a, $17
	ld l, a
	bit 4, [hl]
	ld l, e
	jr z, .l25d9
	ld a, [wC5EC]
	cp a, $01
	jr z, .l25fe
	ld a, [wC5EE]
	and a, a
	jr z, .l25fe
	sub a, $01
	daa
	ld [wC5EE], a
	and a, a
	jr nz, .l25fe
	ld a, $0e
	ld [wDF57], a
	jr .l25fe
.l25d9:
	ld a, $0a
	ld [$0000], a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, [hl]
	ld b, a
	ld c, a
	and a, a
	ld a, [de]
	jr nz, .l25ed
	res 0, a
	jr .l25f7
.l25ed:
	rrca
	dec b
	jr nz, .l25ed
	res 0, a
	rlca
	dec c
	jr nz, .l25ed
.l25f7:
	ld [de], a
	xor a, a
	ld [$0000], a
	dec l
	dec l
.l25fe:
	ld a, $ff
	ld [hl], a
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	jp Func_00_273d

Func_00_2609:
	xor a, a
	ld [wDF69], a
	inc a
	ld [wDF68], a
	ld hl, wC100
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l261b:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l261b
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l2626:
	ld [hl+], a
	dec e
	jr nz, .l2626
	ld hl, wC200
	ld e, $14
	ld a, $ff
	ld bc, $0007
.l2634:
	ld [hl+], a
	add hl, bc
	dec e
	jr nz, .l2634
	ld hl, hFFB7
	ld e, $08
	ld a, $7f
.l2640:
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l2640
	ld hl, wDED5
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld a, $05
	ld [$2000], a
	call Func_05_47e0
	call Func_00_265b
	xor a, a
	ld [wDF68], a
	ret

Func_00_265b:
	ld hl, wDE86
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	push bc
	ld a, $08
.l2664:
	push af
	ld hl, wDE86
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	sra d
	rr e
	sra d
	rr e
	ld a, e
	ld [wDE99], a
	ld a, $01
	ld [wDE95], a
	call Func_00_165d
	ld a, $08
.l2681:
	push af
	call Func_00_1760
	pop af
	dec a
	jr nz, .l2681
	ld hl, wDE87
	ld a, [hl]
	add a, $04
	ld [hl-], a
	ld a, [hl]
	adc a, $00
	ld [hl], a
	pop af
	dec a
	jr nz, .l2664
	pop bc
	ld hl, wDE86
	ld a, b
	ld [hl+], a
	ld [hl], c
	ret

Func_00_26a0:
	push hl
	push bc
	push de
	and a, a
	jr nz, .l26ab
	ld a, $01
	jp .l272d
.l26ab:
	rra
	jr c, .l26cf
	rra
	jr nc, .l2702
	ld hl, wC2E0
	ld e, $06
	ld d, $00
.l26b8:
	ld a, [hl+]
	and a, a
	jr nz, .l26c1
	ld a, [hl-]
	and a, a
	jr z, .l26ca
	inc l
.l26c1:
	inc l
	inc d
	inc d
	dec e
	jr nz, .l26b8
	xor a, a
	jr .l272d
.l26ca:
	ld a, $02
	ld [hl], a
	jr .l2725
.l26cf:
	ld hl, wC2E0
	ld e, $06
	ld d, $00
.l26d6:
	ld a, [hl+]
	add a, [hl]
	dec a
	jr z, .l26f6
	inc l
	inc d
	inc d
	dec e
	jr nz, .l26d6
	ld hl, wC2E0
	ld e, $06
	ld d, $00
.l26e8:
	ld a, [hl]
	and a, a
	jr z, .l26fd
	inc l
	inc l
	inc d
	inc d
	dec e
	jr nz, .l26e8
	xor a, a
	jr .l272d
.l26f6:
	dec l
	ld a, [hl]
	and a, a
	jr z, .l26fd
	inc l
	inc d
.l26fd:
	ld a, $01
	ld [hl], a
	jr .l2725
.l2702:
	ld hl, wC2E0
	ld e, $04
	ld d, $00
.l2709:
	xor a, a
	add a, [hl]
	inc l
	add a, [hl]
	inc l
	add a, [hl]
	inc l
	add a, [hl]
	and a, a
	jr z, .l271d
	dec l
	inc d
	inc d
	dec e
	jr nz, .l2709
	xor a, a
	jr .l272d
.l271d:
	dec l
	ld a, $02
	ld [hl-], a
	dec l
	ld a, $04
	ld [hl], a
.l2725:
	ld hl, Data_00_2731
	ld e, d
	ld d, $00
	add hl, de
	ld a, [hl]
.l272d:
	pop de
	pop bc
	pop hl
	ret

Data_00_2731:
	db $14, $1e, $28, $32, $3c, $46, $50, $5a, $64, $6e, $ec, $f6

Func_00_273d:
	push hl
	push de
	push bc
	ld c, a
	ld e, $00
	ld hl, Data_00_2731
	ld d, $0c
.l2748:
	ld a, [hl+]
	cp a, c
	jr z, .l2754
	inc e
	dec d
	jr nz, .l2748
	ld a, $ff
	jr .l2768
.l2754:
	ld d, $00
	ld hl, wC2E0
	add hl, de
	ld a, [hl]
	and a, a
	jr nz, .l2762
	ld a, $ff
	jr .l2768
.l2762:
	ld d, a
	xor a, a
.l2764:
	ld [hl+], a
	dec d
	jr nz, .l2764
.l2768:
	pop bc
	pop de
	pop hl
	ret

Func_00_276c:
	push hl
	push bc
	push de
	xor a, a
	ld [wDEC0], a
	ld a, d
	ld [wDEBC], a
	ld a, e
	ld [wDEBD], a
	ld a, d
	ld d, h
	ld e, l
	ld l, a
	ld h, $00
	bit 7, l
	jr z, .l2786
	dec h
.l2786:
	add hl, bc
	ld b, h
	ld c, l
	ld a, [wDEBE]
	bit 0, a
	jr z, .l27f2
	call Func_00_2ae6
	jp nc, Jump_00_290f
	pop hl
	ld l, a
	push hl
	ld a, l
	bit 7, a
	jr z, .l27a0
	dec a
	cpl
.l27a0:
	cp a, $06
	jr c, .l27b8
	ld a, [wDEC0]
	and a, a
	ld a, $e0
	ld [wDEC0], a
	jr nz, .l27b8
	ld a, $e0
	ld [wDEC0], a
	res 2, e
	jr .l27d0
.l27b8:
	res 2, e
	ld a, [wDEC0]
	ld d, a
	bit 7, d
	jr z, .l27d8
	ld c, e
	rrc c
	ld a, [wDEBC]
	and a, a
	jr z, .l27d8
	xor a, c
	and a, $80
	jr nz, .l27d8
.l27d0:
	xor a, a
	pop hl
	ld l, a
	push hl
	set 2, e
	jr .l27d8
.l27d8:
	ld a, d
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wDEC0], a
	sla e
	set 0, e
	ld a, e
	ld [wDEBE], a
	jp Jump_00_29a3
.l27f2:
	ld a, [wDEBF]
	bit 6, a
	jr nz, .l2803
	xor a, a
	ld [wDEBE], a
	ld [wDEC0], a
	jp Jump_00_29a3
.l2803:
	ld a, [wDEBC]
	and a, a
	jr z, .l2819
	ld hl, $0008
	ld a, [wDEAB]
	bit 0, a
	jr z, .l2816
IF !_JP
	ld hl, hFFF8
ELIF _JP
	ld hl, hFFF9
ENDC
.l2816:
	add hl, bc
	ld b, h
	ld c, l
.l2819:
	call Func_00_2bc6
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	ld a, [hl+]
	ld [wDEC0], a
	ld a, [hl+]
	and a, $f8
	ld [wDEBE], a
	jp Jump_00_29a3

Func_00_2832:
	push hl
	push bc
	push de
	xor a, a
	ld [wC5F2], a
	ld a, $60
	ld [wDECA], a
	xor a, a
	ld [wDEC0], a
	ld a, [wDEBE]
	bit 0, a
	jp z, .l2905
	ld a, d
	ld [wDEBC], a
	ld a, e
	ld [wDEBD], a
	ld a, d
	ld d, h
	ld e, l
	ld l, a
	ld h, $00
	bit 7, l
	jr z, .l285d
	dec h
.l285d:
	add hl, bc
	ld b, h
	ld c, l
	call Func_00_29bd
	jp nc, Jump_00_292c
	pop hl
	ld l, a
	push hl
	ld a, l
	bit 7, a
	jr z, .l2870
	dec a
	cpl
.l2870:
	ld d, a
	ld a, [wDF00]
	cp a, $07
	ld a, d
	jr nz, .l2885
	cp a, $0a
	jr nc, .l28bc
	res 2, e
	ld a, [wDEC0]
	ld d, a
	jr .l28a2
.l2885:
	cp a, $06
	jr nc, .l28bc
	res 2, e
	ld a, [wDEC0]
	ld d, a
	bit 7, d
	jr z, .l28a2
	ld c, e
	rrc c
	ld a, [wDEBC]
	xor a, c
	and a, $80
	jr nz, .l28a2
	set 2, e
	jr .l28a2
.l28a2:
	ld a, d
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wDEC0], a
	sla e
	set 0, e
	ld a, e
	ld [wDEBE], a
	jp Jump_00_29a3
.l28bc:
	pop hl
	ld h, $00
	ld a, [wDEBD]
	ld l, a
	push hl
	di
	pop hl
	pop bc
	pop de
	add sp, -6
	ei
	ld a, [wDEBF]
	push af
	call Func_00_29bd
	pop bc
	jr c, .l28e3
	ld a, b
	and a, $60
	jr z, Jump_00_2934
	ld a, b
	set 2, a
	ld [wDEBF], a
	jp Jump_00_2934
.l28e3:
	pop hl
	ld l, a
	push hl
	set 2, e
	ld a, [wDEC0]
	ld d, a
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wDEC0], a
	sla e
	set 0, e
	ld a, e
	ld [wDEBE], a
	jp Jump_00_29a3
.l2905:
	xor a, a
	ld [wDEC0], a
	ld [wDEBE], a
	jp Jump_00_29a3

Jump_00_290f:
	ld a, [wDEC0]
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wDEC0], a
	ld a, [wDEBF]
	rrca
	and a, $7c
	ld [wDEBE], a
	jp Jump_00_29a3

Jump_00_292c:
	ld a, [wDEBF]
	res 2, a
	ld [wDEBF], a

Jump_00_2934:
	ld a, [wDEC0]
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wDEC0], a
	ld a, [wDEBF]
	rrca
	and a, $7e
	ld [wDEBE], a
	ld a, [wDEFC]
	and a, a
	jr z, Jump_00_29a3
	pop hl
	pop bc
	pop de
	bit 7, l
	jr nz, Jump_00_29a6
	push hl
	ld h, $c1
	ld a, [wDEFD]
	add a, $0b
	ld l, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, [hl+]
	cp a, $2a
	jr nz, .l2990
	dec de
	dec de
	dec de
	dec de
	dec de
	ld a, [wDEA4]
	and a, $30
	jr nz, .l2990
	xor a, a
	ld [wDEC0], a
	ld [wDECA], a
	ld a, $01
	ld [wDEBE], a
	ld [wC5F2], a
	pop hl
	ld a, h
	ret
.l2990:
	xor a, a
	ld [wDEC0], a
	ld [wDECA], a
	ld a, $01
	ld [wDEBE], a
	ld [wC5F2], a
	pop hl
	ld a, h
	jr Jump_00_29b1

Jump_00_29a3:
	pop hl
	pop bc
	pop de

Jump_00_29a6:
	ld a, h
	ld h, $00
	bit 7, l
	jr z, .l29ae
	dec h
.l29ae:
	add hl, de
	ld d, h
	ld e, l

Jump_00_29b1:
	ld h, $00
	ld l, a
	bit 7, a
	jr z, .l29b9
	dec h
.l29b9:
	add hl, bc
	ld b, h
	ld c, l
	ret

Func_00_29bd:
	ld a, [wC5B9]
	and a, a
	jp nz, Jump_00_2bac
	call Func_00_2bc6
	and a, a
	jr z, .l29fa
	ld e, a
	xor a, a
	ld [wDEBF], a
	ld [wDEBE], a
	ld [wDEC0], a
	ld a, e
	cp a, $02
	jr z, .l29e5
	cp a, $03
	jr z, .l29f4
	ld a, $0b
	ld de, $f000
	scf
	ret
.l29e5:
	ld a, $02
	ld [wDF67], a
	ld a, [wDEC2]
	dec a
	cpl
	ld de, $1000
	scf
	ret
.l29f4:
	ld de, $0000
	scf
	ccf
	ret
.l29fa:
	push hl
	ld a, [wC5EB]
	sub a, e
	ld e, a
	ld a, [wC5EA]
	dec a
	cpl
	add a, c
	ld c, a
	jr c, .l2a0a
	dec b
.l2a0a:
	inc e
	ld hl, wDF7C
	ld d, $05
.l2a10:
	ld a, [bc]
	ld [hl+], a
	dec e
	jr z, .l2a23
	ld a, [wC5EA]
	add a, c
	ld c, a
	ld a, $00
	adc a, b
	ld b, a
	dec d
	jr nz, .l2a10
	jr .l2a2a
.l2a23:
	dec d
	jr z, .l2a2a
.l2a26:
	ld [hl+], a
	dec d
	jr nz, .l2a26
.l2a2a:
	pop hl
	ld bc, wDF7D
	push bc
	ld a, [bc]
	and a, $7f
	push hl
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	inc hl
	ld a, [hl]
	ld [wDEBF], a
	pop hl
	inc bc
	push hl
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	inc hl
	ld a, [hl]
	ld [wDEC3], a
	pop hl
	dec bc
	ld a, [wDEBF]
	bit 1, a
	jr z, .l2a5b
	xor a, a
	jr .l2a5e
.l2a5b:
	dec bc
	ld a, $e0
.l2a5e:
	push af
	call Func_00_2c62
	jr c, .l2a73
.l2a64:
	inc bc
	pop af
	add a, $20
	cp a, $60
	jr nz, .l2a5e
	ld a, $60
	ld [wDECA], a
	jr .l2ab0
.l2a73:
	di
	push bc
	add sp, 2
	ld b, a
	pop af
	add a, b
	ld b, a
	ld a, [wDEC2]
	ld c, a
	ld a, b
	sub a, c
	ld [wDECA], a
	bit 2, e
	jr z, .l2a96
	bit 7, a
	jr z, .l2a96
	cp a, $fc
	jr nc, .l2a96
	add sp, -4
	pop bc
	ei
	jr .l2a64
.l2a96:
	ei
	push de
	ld b, a
	ld a, d
	and a, $e0
	ld [wDEC0], a
	ld a, [wDEBD]
	ld d, a
	ld a, b
	dec a
	sub a, d
	pop de
	bit 7, a
	jr z, .l2ab0
	ld a, b
	dec a
	pop bc
	scf
	ret
.l2ab0:
	pop bc
	push bc
	call Func_00_2cb0
	jr nc, .l2aba
	pop bc
	jr .l2aca
.l2aba:
	pop bc
	dec bc
	call Func_00_2cb0
	jr nc, .l2ac5
	sub a, $20
	jr .l2aca
.l2ac5:
	ld a, $01
	scf
	ccf
	ret
.l2aca:
	ld b, a
	ld a, [wDEC2]
	ld c, a
	ld a, b
	sub a, c
	ld b, a
	ld a, d
	and a, $e0
	ld [wDEC0], a
	ld a, [wDEBD]
	sub a, b
	bit 7, a
	jr z, .l2ae3
	ld a, b
	scf
	ret
.l2ae3:
	scf
	ccf
	ret

Func_00_2ae6:
	ld a, [wC5B9]
	and a, a
	jp nz, Jump_00_2bac
	call Func_00_2bc6
	and a, a
	jr z, .l2b28
	ld e, a
	xor a, a
	ld [wDEBF], a
	ld [wDEBE], a
	ld [wDEC0], a
	ld a, e
	cp a, $02
	jr z, .l2b18
	cp a, $03
	jr z, .l2b22
	pop de
	pop hl
	ld h, $00
	push hl
	push de
	xor a, a
	ld [wDEBC], a
	ld a, $06
	ld de, $f000
	scf
	ret
.l2b18:
	ld a, [wDEC2]
	dec a
	cpl
	ld de, $1000
	scf
	ret
.l2b22:
	ld de, $0000
	scf
	ccf
	ret
.l2b28:
	push hl
	ld a, [wC5EB]
	sub a, e
	ld e, a
	ld a, [wC5EA]
	dec a
	cpl
	add a, c
	ld c, a
	jr c, .l2b38
	dec b
.l2b38:
	inc e
	ld hl, wDF7C
	ld d, $03
.l2b3e:
	ld a, [bc]
	ld [hl+], a
	dec e
	jr z, .l2b51
	ld a, [wC5EA]
	add a, c
	ld c, a
	ld a, $00
	adc a, b
	ld b, a
	dec d
	jr nz, .l2b3e
	jr .l2b58
.l2b51:
	dec d
	jr z, .l2b58
.l2b54:
	ld [hl+], a
	dec d
	jr nz, .l2b54
.l2b58:
	ld bc, wDF7C
	pop hl
	call Func_00_2c62
	jr nc, .l2b65
	sub a, $20
	jr .l2b7d
.l2b65:
	inc bc
	call Func_00_2c62
	jr c, .l2b7d
	inc bc
	call Func_00_2c62
	jr nc, .l2b75
	add a, $20
	jr .l2b7d
.l2b75:
	ld a, $20
	ld [wDECA], a
	scf
	ccf
	ret
.l2b7d:
	ld b, a
	ld a, [wDEC2]
	ld c, a
	ld a, b
	sub a, c
	ld [wDECA], a
	bit 2, e
	jr z, .l2b93
	bit 7, a
	jr z, .l2b93
	cp a, $fc
	jr c, .l2ba9
.l2b93:
	ld b, a
	ld a, d
	and a, $e0
	ld [wDEC0], a
	ld a, [wDEBD]
	ld d, a
	ld a, b
	dec a
	sub a, d
	bit 7, a
	jr z, .l2ba9
	ld a, b
	dec a
	scf
	ret
.l2ba9:
	scf
	ccf
	ret

Jump_00_2bac:
	xor a, a
	ld [wDEC0], a
	ld [wDEBF], a
	ld a, $01
	ld [wDECA], a
	ld a, $01
	ld [wDEBE], a
	ld a, l
	pop bc
	pop hl
	ld l, $00
	push hl
	jp Jump_00_29a3

Func_00_2bc6:
	ld a, c
	and a, $1f
	ld [wDEC1], a
	ld a, e
	and a, $1f
	ld [wDEC2], a
	sra b
	rr c
	sra b
	rr c
	sra b
	rr c
	ld a, b
	rra
	rr c
	rra
	rr c
	ld b, $00
	ld a, c
	cp a, $01
	jr z, .l2c48
.l2bec:
	ld a, [wC5EA]
	dec a
	cp a, c
	jr z, .l2c52
.l2bf3:
	bit 7, d
	jr nz, .l2c5f
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	ld a, d
	rra
	rr e
	rra
	rr e
	ld d, $00
	ld a, [wC5EB]
	add a, $02
	cp a, e
	jr z, .l2c5c
	jr c, .l2c5f
	sub a, $02
	cp a, e
	jr z, .l2c1d
	jr nc, .l2c1f
.l2c1d:
	ld e, a
	dec e
.l2c1f:
	ld a, e
	and a, a
	jr z, .l2c5f
	ld hl, wC600
	add hl, de
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	push bc
	ld hl, wDF77
	ld a, [hl+]
	ld [$2000], a
	ld [wDEAC], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [wDEC1]
	bit 4, a
	jr z, .l2c45
	inc hl
	inc hl
.l2c45:
	pop bc
	xor a, a
	ret
.l2c48:
	ld a, [wDEC1]
	bit 4, a
	jr nz, .l2bec
	ld a, $01
	ret
.l2c52:
	ld a, [wDEC1]
	bit 4, a
	jr z, .l2bf3
	ld a, $01
	ret
.l2c5c:
	ld a, $02
	ret
.l2c5f:
	ld a, $03
	ret

Func_00_2c62:
	push hl
	ld a, [wDEAC]
	ld [$2000], a
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	ld a, [hl+]
	ld e, [hl]
	and a, a
	jr z, .l2cac
	bit 1, [hl]
	jr nz, .l2cac
	ld d, a
	ld a, [wDEC1]
	and a, $0f
	bit 0, e
	jr z, .l2c88
	cpl
	add a, $10
.l2c88:
	ld l, a
	ld a, d
	rra
	and a, $70
	add a, l
	ld l, a
	ld h, $42
	ld a, $1f
	ld [$2000], a
	ld a, d
	and a, $1f
	add a, a
	add a, a
	sub a, $40
	add a, [hl]
	cpl
	add a, $21
	jr nc, .l2cac
	bit 5, a
	jr z, .l2ca9
	ld a, $20
.l2ca9:
	pop hl
	scf
	ret
.l2cac:
	pop hl
	scf
	ccf
	ret

Func_00_2cb0:
	push hl
	ld a, [wDEAC]
	ld [$2000], a
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	ld a, [hl+]
	ld e, [hl]
	and a, a
	jr z, .l2cfa
	bit 1, [hl]
	jr z, .l2cfa
	ld d, a
	ld a, [wDEC1]
	and a, $0f
	bit 0, e
	jr z, .l2cd6
	cpl
	add a, $10
.l2cd6:
	ld l, a
	ld a, d
	rra
	and a, $70
	add a, l
	ld l, a
	ld h, $42
	ld a, $1f
	ld [$2000], a
	ld a, d
	and a, $1f
	add a, a
	add a, a
	sub a, $40
	add a, [hl]
	bit 7, a
	jr z, .l2cf1
	xor a, a
.l2cf1:
	cp a, $20
	jr c, .l2cf8
	ld a, $20
	scf
.l2cf8:
	pop hl
	ret
.l2cfa:
	pop hl
	scf
	ccf
	ret

Func_00_2cfe:
	push de
	ld a, c
	and a, $1f
	ld [wDEC1], a
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra b
	rr c
	sra b
	rr c
	sra b
	rr c
	di
	push bc
	push de
	call Func_00_3039
	ld b, h
	ld c, l
	ld hl, wDF77
	ld a, [hl+]
	ld [$2000], a
	ld [wDEAC], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [wDEC1]
	bit 4, a
	jr z, .l2d3b
	inc hl
	inc hl
.l2d3b:
	dec bc
	call Func_00_2d98
	ld [wDEC4], a
	inc bc
	call Func_00_2d98
	ld [wDEC3], a
	inc bc
	call Func_00_2d98
	ld [wDEC5], a
	push bc
	push hl
	add sp, 4
	pop de
	pop bc
	ld hl, $0004
	add hl, de
	ld d, h
	ld e, l
	call Func_00_3039
	ld b, h
	ld c, l
	add sp, -8
	pop hl
	call Func_00_2d98
	ld [wDEC6], a
	pop bc
	add sp, 4
	dec bc
	ld a, [wC5EA]
	dec a
	cpl
	add a, c
	ld c, a
	jr c, .l2d78
	dec b
.l2d78:
	call Func_00_2d98
	ld [wDEC7], a
	inc bc
	call Func_00_2d98
	ld [wDEC9], a
	dec bc
	dec bc
	call Func_00_2d98
	ld [wDEC8], a
	ld hl, wDEC3
	ld a, [hl]
	inc hl
	ld b, [hl]
	inc hl
	ld c, [hl]
	pop de
	ei
	ret

Func_00_2d98:
	push hl
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	inc hl
	ld a, [hl]
	pop hl
	ret

Func_00_2da6:
	ld hl, wDEB5
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, $08
	ld [wDEAC], a
.l2db1:
	ld a, [hl]
	and a, a
	jr z, .l2de3
	rla
	jr nc, .l2dbf
	ld hl, wC0B0
	ld a, [hl]
	and a, a
	jr z, .l2de3
.l2dbf:
	push hl
	inc hl
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	ld [wDEB8], a
	swap a
	ld c, a
	and a, $0f
	or a, $80
	ld b, a
	ld a, c
	and a, $f0
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call Func_00_3423
	and a, a
	jr z, .l2de1
	pop hl
	jr .l2df0
.l2de1:
	pop hl
	ld [hl], a
.l2de3:
	ld bc, $0006
	add hl, bc
	ld a, [wDEAC]
	dec a
	ld [wDEAC], a
	jr nz, .l2db1
.l2df0:
	ld a, h
	ld [wDEB5], a
	ld a, l
	ld [wDEB6], a
	ret

Jump_00_2df9:
	xor a, a
	ld [wDE93], a
	ld a, [wDE81]
	ldh [rSCX], a
	ld a, [wDE83]
	ldh [rSCY], a
IF !_JP
	call Func_00_2f34
ELIF _JP
	ld a, $05
	ld [$2000], a
	call Func_05_406b_JP
ENDC
	ld a, $05
	ld [$2000], a
	call Func_05_533a
	ld hl, wDE84
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wDE86
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wDE88
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wDE8A
	ld a, d
	ld [hl+], a
	ld [hl], e
	dec bc
	dec de
	ld a, $13
.l2e2e:
	push af
	push de
	push bc
IF !_JP
	call Func_00_2feb
ELIF _JP
	call Func_00_3bd2_JP
ENDC
	call Func_00_2ec4
	call wDC80
IF _JP
	pop bc
	pop de
	push de
	push bc
	call Func_00_3bf1_JP
	call Func_00_2ec4
	ld hl, wDC83_JP
	ld a, $a9
	ld [hl+], a
	ld a, $df
	ld [hl], a
	ld a, $01
	ldh [rVBK], a
	call wDC80
	ld a, $00
	ldh [rVBK], a
	ld hl, wDC83_JP
	ld a, $d8
	ld [hl+], a
	ld a, $db
	ld [hl], a
ENDC
	pop bc
	pop de
	inc de
	pop af
	dec a
	jr nz, .l2e2e
	ret

Func_00_2e42:
	ld hl, wDE9E
	bit 0, [hl]
	jp nz, Func_00_2ec4
	ld a, [wDE8D]
	ld b, a
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	rla
	rl d
	ld e, a
	ld a, [wDE8C]
	ld l, a
	ld h, $98
	add hl, de
	ld a, h
	ld [wDD88], a
	ld a, l
	ld [wDD87], a
	ld a, $20
	sub a, b
	cp a, $13
	jr c, .l2e73
	ld a, $12
.l2e73:
	add a, a
	add a, a
	ld hl, wDD89
	ld c, a
	ld b, $00
	add hl, bc
	ld a, $21
	ld [hl+], a
	ld a, [wDE8C]
	ld [hl+], a
	ld a, $98
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ret
IF !_JP

Func_00_2e89:
	ld hl, wDE9E
	bit 0, [hl]
	jp nz, Func_00_2f05
	ld a, [wDE8D]
	ld b, a
	ld a, $20
	sub a, b
	cp a, $13
	jr c, .l2e9e
	ld a, $12
.l2e9e:
	add a, a
	add a, a
	ld hl, wDD89
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, Data_00_2eb7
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

Data_00_2eb7:
	db $0a, $0c, $77, $19

Data_00_2ebb:
	db $11, $20, $00, $01, $d8, $db, $21, $00, $00
ENDC

Func_00_2ec4:
	ld a, [wDE8D]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	rla
	rl d
	ld e, a
	ld a, [wDE8C]
	ld b, a
	ld l, a
	ld h, $98
	add hl, de
	ld a, h
	ld [wDC87], a
	ld a, l
	ld [wDC86], a
	ld a, $20
	sub a, b
	cp a, $17
	jr c, .l2eed
	ld a, $16
.l2eed:
	ld b, a
	add a, a
	add a, b
	ld hl, wDC88
	ld c, a
	ld b, $00
	add hl, bc
	ld a, $21
	ld [hl+], a
	ld a, [wDC86]
	and a, $e0
	ld [hl+], a
	ld a, [wDC87]
	ld [hl+], a
	ret
IF !_JP

Func_00_2f05:
	ld a, [wDE8C]
	ld b, a
	ld a, $20
	sub a, b
	cp a, $17
	jr c, .l2f12
	ld a, $16
.l2f12:
	ld b, a
	add a, a
	add a, b
	ld hl, wDC88
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, Data_00_2f29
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

Data_00_2f29:
	db $0a, $0c, $22

Data_00_2f2c:
	db $1e, $e0, $01, $d8, $db, $21, $00, $00

Func_00_2f34:
	ld hl, wDC80
	ld bc, Data_00_2f2c
	ld e, $08
.l2f3c:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l2f3c
	ld e, $17
.l2f44:
	ld bc, Data_00_2f29
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	dec e
	jr nz, .l2f44
	ld a, $c9
	ld [hl+], a
	ld hl, wDD80
	ld bc, Data_00_2ebb
	ld e, $09
.l2f5d:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l2f5d
	ld e, $13
.l2f65:
	ld bc, Data_00_2eb7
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
	jr nz, .l2f65
	ld a, $c9
	ld [hl+], a
	ret

Func_00_2f7a:
	ld a, [wDE8E]
ELIF _JP

Func_00_2f05:
	ld a, [wDE8E]
ENDC
	and a, a
	ret z
	ld hl, wDE9E
	bit 0, [hl]
	jp nz, wDC80
	jp wDD80
IF !_JP

Jump_00_2f8a:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wDE8D], a
	ld a, c
	and a, $1f
	ld [wDE8C], a
	call Func_00_3039
	pop de
	pop bc
	ld a, c
	and a, $03
	ld d, a
	ld a, e
	and a, $03
	dec a
	cpl
	ld bc, wDBD8
	add a, c
	ld c, a
	ld e, $06
	ld a, [wDBD2]
	ld [$2000], a
.l2fb3:
	ld a, [hl]
	and a, $7f
	push hl
	ld hl, wDBD0
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	pop hl
	ld a, [wC5EA]
	add a, l
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l2fb3
	ret

Func_00_2feb:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wDE8D], a
	ld a, c
	and a, $1f
	ld [wDE8C], a
	call Func_00_3039
	pop de
	pop bc
	ld a, e
	and a, $03
	add a, a
	add a, a
	ld d, a
	ld a, c
	and a, $03
	dec a
	cpl
	ld bc, wDBD8
	add a, c
	ld c, a
	ld e, $07
	ld a, [wDBD2]
	ld [$2000], a
.l3016:
	ld a, [hl+]
	and a, $7f
	push hl
	ld hl, wDBD0
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	pop hl
	dec e
	jr nz, .l3016
	ret
ENDC

Func_00_3039:
	ld a, b
	rra
	rr c
	rra
	rr c
	ld b, $00
	ld a, d
	rra
	rr e
	rra
	rr e
	ld d, $00
	ld hl, wC600
	add hl, de
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ret

Func_00_3055:
	bit 7, a
	jr nz, .l306b
	add a, a
	ld c, a
	ld b, $00
	ld a, $10
	ld [$2000], a
	ld hl, $4001
	xor a, a
	ld [wDF7A], a
	jr .l307e
.l306b:
	and a, $7f
	add a, a
	ld c, a
	ld b, $00
	ld a, $01
	ld [wDF7A], a
	ld a, $10
	ld [$2000], a
	ld hl, Data_10_400d
.l307e:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	push hl
	call Func_00_326d
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl]
	push hl
	push af
	call Func_00_3319
	pop af
IF _ENGLISH
	ld hl, Data_1f_5514
ELIF _JPPROTO
	ld hl, Data_1f_5514_JPProto
ELIF _JP
	push af
	call Func_00_3b78_JP
	pop af
	ld hl, Data_1f_5514_JP
ENDC
	ld c, a
	ld b, $00
	add hl, bc
	ld a, $1f
	ld [$2000], a
	ld a, [hl]
	ldh [hFFF8], a
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	push hl
	push af
	call Func_00_3340
	pop af
	ld b, a
	ld a, $1f
	ld [$2000], a
	ld hl, Data_1f_4300
	ld e, b
	ld d, $00
	add hl, de
	ld a, [hl]
	ldh [hFFE0], a
IF !_JP
	ldh a, [hFFA6]
	add a, $06
ELIF _JP
	ld hl, wDBFB_JP
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
ENDC
	ld b, a
IF !_JP
	ld a, $04
	ld [$2000], a
	call Func_04_4232
ELIF _JP
	ld a, [hl]
	ld l, c
	ld h, b
	call Func_00_3b9d_JP
ENDC
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	push hl
	call Func_00_321d
	pop hl
	xor a, a
	ldh [hFFEC], a
	dec a
	ldh [hFFF1], a
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	ld [wDF62], a
	bit 6, a
	jr z, .l30f8
	ld a, $01
	ldh [hFFEC], a
.l30f8:
	ld a, $10
	ld [$2000], a
	ld a, [wC5BB]
	and a, a
	jr z, .l310c
	xor a, a
	ld [wC5BB], a
	ld a, [hl+]
	add a, $14
	jr .l310d
.l310c:
	ld a, [hl+]
.l310d:
	push hl
	call Func_00_39e7
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	ld [wDF7B], a
	inc a
	jr z, .l3140
	push hl
	ld a, $1f
	ld [$2000], a
IF _ENGLISH
	ld bc, $4bd4
	ldh a, [hFFA1]
	and a, a
	jr z, .l312f
	ld bc, Data_1f_4be4
ELIF _JPPROTO
	ld bc, $4bd4
	ldh a, [hFFA1]
	and a, a
	jr z, .l312f
	ld bc, Data_1f_4be4_JPProto
ELIF _JP
	ld bc, Data_1f_4be4_JPProto
ENDC
.l312f:
	ld hl, $8e10
	ld d, $01
	call Func_00_3935
	ld hl, $8e00
	ld d, $02
	call Func_00_397b
	pop hl
.l3140:
	ld a, $10
	ld [$2000], a
	ldh a, [hFFEC]
	and a, a
	jr z, .l3151
	ld a, [hl+]
	ldh [hFFF1], a
	ld a, $ff
	jr .l3152
.l3151:
	ld a, [hl+]
.l3152:
	ld [wC5C0], a
	inc a
	jr z, .l3162
	push hl
	ld hl, $8e10
	ld d, $02
	call Func_00_397b
	pop hl
.l3162:
	ld a, $10
	ld [$2000], a
	ld bc, wC5A0
	ld a, [wDF7A]
	and a, a
	jr nz, .l3190
	ld e, $10
.l3172:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec e
	jr nz, .l3172
	call Func_00_31d6
	ld hl, wC5AA
	ld c, $00
	ld d, $03
.l3182:
	ld a, [hl+]
	bit 7, a
	jr nz, .l3188
	inc c
.l3188:
	dec d
	jr nz, .l3182
	ld a, c
	ldh [hFFEA], a
	jr .l31c6
.l3190:
	inc hl
	inc hl
	inc hl
	ld e, $02
.l3195:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec e
	jr nz, .l3195
	call Func_00_31d6
	ld h, b
	ld l, c
	xor a, a
	ld e, $0b
.l31a3:
	ld [hl+], a
	dec e
	jr nz, .l31a3
	ld a, [wC5EC]
	cp a, $01
	jr nz, .l31c6
	ld hl, hFFAB
	ld a, [hl]
	ldh [hFFED], a
	xor a, a
	ld [hl], a
	ld a, $1f
	ld [$2000], a
IF _ENGLISH
	ld bc, Data_1f_4934
ELIF _JAPANESE
	ld bc, Data_1f_4934_JPProto
ENDC
	ld hl, $8780
	ld d, $08
	jp Func_00_3935
.l31c6:
	ld a, $1f
	ld [$2000], a
IF _ENGLISH
	ld bc, Data_1f_48ac
ELIF _JAPANESE
	ld bc, Data_1f_48ac_JPProto
ENDC
	ld hl, $8780
	ld d, $08
	jp Func_00_3935

Func_00_31d6:
	ld a, [hl+]
	ld [wDF63], a
	ld a, [hl+]
	ld [wDF64], a
	ret

Func_00_31df:
	and a, $7f
	add a, a
	ld c, a
	ld b, $00
	ld a, $10
	ld [$2000], a
	ld hl, Data_10_400d
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld bc, $0007
	add hl, bc
	ld a, [hl+]
	ld [wC5EC], a
	ld a, [hl+]
	ld [wC5ED], a
	ld a, [hl+]
	ld [wC5EE], a
	ret

Unused_00_3205:
	push af
	ld hl, $4009
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call Func_00_3353
	ld bc, wDF74
	ld [bc], a
	inc bc
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ret

Func_00_321d:
	push af
	ld hl, $400b
	ld a, [wDF7A]
	and a, a
	jr z, .l322a
	ld hl, Data_10_400f
.l322a:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call Func_00_3353
	ld bc, wDF71
	ld [bc], a
	inc bc
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld a, $0a
	ld [$0000], a
	ld b, h
	ld c, l
	ld hl, sA400
.l3247:
	ld a, [hl+]
	cp a, $ff
	jr z, .l3268
	ld d, a
	ld a, [hl]
	ld e, a
	dec hl
	ld [hl+], a
	ld a, [de]
	and a, $7f
	ld [hl+], a
	inc hl
	push hl
	push bc
	ld h, b
	ld l, c
	ld c, a
	ld b, $00
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hl]
	or a, $80
	pop bc
	pop hl
	ld [de], a
	jr .l3247
.l3268:
	xor a, a
	ld [$0000], a
	ret

Func_00_326d:
	push af
	ld hl, Data_10_4003
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call Func_00_3353
	push af
	ld a, [hl+]
	ld [wC5EA], a
	ld e, a
	ld d, $00
	ld a, [hl+]
	ld [wC5EB], a
	add a, $04
	ld c, a
	ld b, $00
	push hl
	ld hl, wC600
	add hl, bc
	add hl, bc
	ld bc, wC600
	ld a, [wC5EB]
.l3297:
	push af
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	inc bc
	add hl, de
	pop af
	dec a
	jr nz, .l3297
	ld h, b
	ld l, c
	dec hl
	dec hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld d, $04
.l32ad:
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	dec d
	jr nz, .l32ad
	pop de
	pop af
	push hl
	call Func_00_3bc4
	xor a, a
	ld [hl+], a
	ld a, $ff
	ld [hl], a
	ld b, d
	ld c, e
	ld a, [bc]
	cp a, $e0
	jr nz, .l32c7
	inc bc
.l32c7:
	pop hl
	ld de, sA400
	ld a, $0a
	ld [$0000], a
.l32d0:
	ld a, [hl+]
	bit 7, a
	jr z, .l32d0
	inc a
	jr z, .l32e8
	dec hl
	ld a, [bc]
	inc bc
	ld [hl], a
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	inc de
	xor a, a
	ld [de], a
	inc de
	inc hl
	jr .l32d0
.l32e8:
	ld a, $ff
	ld [de], a
	ld hl, sA400
	ld de, wDB80
	ld c, $00
	ld b, $c6
.l32f5:
	ld a, [hl]
	cp a, $ff
	jr z, .l3314
	cp a, b
	jr z, .l3303
	inc b
	ld a, c
	ld [de], a
	inc de
	jr .l32f5
.l3303:
	ld a, c
	ld [de], a
	inc de
.l3306:
	ld a, [hl+]
	inc hl
	inc hl
	inc c
	cp a, b
	jr z, .l3306
	dec c
	inc b
	dec hl
	dec hl
	dec hl
	jr .l32f5
.l3314:
	xor a, a
	ld [$0000], a
	ret

Func_00_3319:
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
	ld hl, Data_10_4007
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld bc, wDBD0
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld bc, wDF77
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ret

Func_00_3340:
	push af
	ld hl, Data_10_4005
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call Func_00_3353
	ld de, $9000
	jp Func_00_3a55

Func_00_3353:
	push bc
	ld b, a
	add a, a
	add a, b
	ld b, $00
	jr nc, .l335c
	inc b
.l335c:
	ld c, a
	add hl, bc
	ld a, d
	ld [$2000], a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, d
	ld [$2000], a
	pop bc
	ret

Func_00_336d:
	xor a, a
	ld [wDEB7], a
	ld e, $08
	ld hl, wC0B0
	ld a, h
	ld [wDEB5], a
	ld a, l
	ld [wDEB6], a
	ld bc, $0006
	xor a, a
.l3382:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l3382
	dec a
	ld [hl], a
	ret

Func_00_338a:
	ld a, $05
	ld [$2000], a
	call Func_05_5371
	call Func_00_2e42
	call Func_00_3472
	call Func_00_3545
IF !_JP
	call Func_00_2f7a
ELIF _JP
	call Func_00_2f05
	call Func_00_2e42
	ld hl, wDE9E
	bit 0, [hl]
	ld hl, wDC83_JP
	jr nz, .l3263_jp
	ld hl, wDD84_JP
.l3263_jp:
	ld a, $a9
	ld [hl+], a
	ld a, $df
	ld [hl], a
	ld a, $01
	ldh [rVBK], a
	call Func_00_2f05
	ld a, $00
	ldh [rVBK], a
	ld hl, wDE9E
	bit 0, [hl]
	ld hl, wDC83_JP
	jr nz, .l3281_jp
	ld hl, wDD84_JP
.l3281_jp:
	ld a, $d8
	ld [hl+], a
	ld a, $db
	ld [hl], a
ENDC
	ld a, [wDE81]
	ldh [rSCX], a
	ld a, [wDE83]
	ldh [rSCY], a
	ld a, $05
	ld [$2000], a
	call Func_05_4585
	call Func_05_477b
	call Func_00_34e4
IF !_JP
	call Func_00_2e89
ELIF _JP
	ld a, $05
	ld [$2000], a
	call Func_05_4001_JP
ENDC
	ret

Func_00_33ba:
	call Func_00_34f5
	call Func_00_34e4
	call Func_00_35f3
	call Func_00_363f
	jp Jump_00_2df9

Func_00_33c9:
	ld a, [$4000]
	push af
	call Func_00_2da6
	call Func_00_1e09
	call Func_00_3472
	ld b, $78
	call Func_00_3655
	ld a, [wC5E8]
	ldh [rSCY], a
	call Func_00_353f
	xor a, a
	ldh [rSCY], a
	call Func_00_34e4
	pop af
	ld [$2000], a
	ret

Func_00_33ee:
	ld a, [$4000]
	push af
	call Func_00_2da6

Jump_00_33f5:
	call Func_00_3472
	call Func_00_353f
	call Func_00_34e4
	pop af
	ld [$2000], a
	ret

Func_00_3403:
	ld a, [$4000]
	push af
	call Func_00_2da6
	call Func_00_1e09
	jr Jump_00_33f5

Func_00_340f:
	call Func_00_34f5
	call Func_00_34e4
	call Func_00_35f3
	jp Func_00_363f

Func_00_341b:
	push hl
	call Func_00_3423
	ld b, $00
	pop hl
	ret

Func_00_3423:
	push bc
	ldh a, [hFFE8]
	ld b, a
	ld a, [wC300]
	cp a, b
	jr c, .l3431
	ld a, $ff
	pop bc
	ret
.l3431:
	add a, e
	ld [wDEBA], a
	sub a, b
	pop bc
	jr z, .l343e
	jr c, .l343e
	ld a, $ff
	ret
.l343e:
	push hl
	ld hl, wDEB0
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	xor a, a
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, b
	ld [hl+], a
	pop bc
	ld a, c
	ld [hl+], a
	ld a, b
	ld [hl+], a
	dec e
	jr z, .l345f
	ld a, $01
	ld bc, $0005
.l345a:
	ld [hl+], a
	add hl, bc
	dec e
	jr nz, .l345a
.l345f:
	ld a, $ff
	ld [hl], a
	ld a, [wDEBA]
	ld [wC300], a
	ld a, h
	ld [wDEB0], a
	ld a, l
	ld [wDEB1], a
	xor a, a
	ret

Func_00_3472:
	ldh a, [hFFE7]
	ld b, a
	ld a, [wC300]
	sub a, b
	jr nc, .l347c
	xor a, a
.l347c:
	ld hl, wC3C0
	and a, a
	jr z, .l34d7
	ld e, a
	ldh a, [hFFE7]
	add a, a
	ld b, a
	add a, a
	add a, b
	ld bc, wC301
	add a, c
	jr nc, .l3490
	inc b
.l3490:
	ld c, a
	ld a, [bc]
	and a, a
	ld d, a
	ld a, $ff
	ld [bc], a
	ld a, d
.l3498:
	and a, a
	jr z, .l34b2
	ld a, $18
	ld [hl+], a
	ld a, $09
	ld [hl+], a
	ld a, $31
	add a, l
	ld l, a
	jr nc, .l34a8
	inc h
.l34a8:
	ld a, c
	add a, $06
	ld c, a
	ld a, [bc]
	dec e
	jr nz, .l3498
	jr .l34d7
.l34b2:
	inc c
	ld a, $3e
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, $ea
	ld [hl+], a
	inc hl
	inc hl
	inc hl
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	inc hl
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, $28
	add a, l
	ld l, a
	jr nc, .l34d3
	inc h
.l34d3:
	ld a, [bc]
	dec e
	jr nz, .l3498
IF _US || _REVA
.l34d7:
	ld bc, $353c
ELIF _PROTO
.l34d7:
	ld bc, $3536
ELIF _JPPROTO
.l34d7:
	ld bc, $356d
ELIF _JP
.l34d7:
	ld bc, $342a
ENDC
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

Func_00_34e4:
	xor a, a
	ld hl, wC300
	ld [hl+], a
	ld a, h
	ld [wDEB0], a
	ld a, l
	ld [wDEB1], a
	ld a, $ff
	ld [hl], a
	ret

Func_00_34f5:
	ld hl, wC3C0
	ld e, $09
.l34fa:
	ld d, $0b
	ld bc, Unused_00_352c
.l34ff:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec d
	jr nz, .l34ff
	ld d, $08
IF _US || _REVA
.l3507:
	ld bc, $3537
ELIF _PROTO
.l3507:
	ld bc, $3531
ELIF _JPPROTO
.l3507:
	ld bc, $3568
ELIF _JP
.l3507:
	ld bc, $3425
ENDC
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
	jr nz, .l3507
	dec e
	jr nz, .l34fa
IF _US || _REVA
	ld bc, $353c
ELIF _PROTO
	ld bc, $3536
ELIF _JPPROTO
	ld bc, $356d
ELIF _JP
	ld bc, $342a
ENDC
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

Unused_00_352c:
	ld a, $00
	ld [$2000], a
	ld hl, $0000
	ld sp, $0000
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	jp Unused_00_35dd

Func_00_353f:
	ldh a, [hFFE6]
	dec a
	ld b, a
IF !_JP
	jr Jump_00_355c
ELIF _JP
	jr Jump_00_355e
ENDC

Func_00_3545:
	ldh a, [hFFE6]
	dec a
	ld b, a
	ldh a, [rLY]
IF !_JP
	cp a, $20
	jr c, .l3552
ELIF _JP
	cp a, $08
	jr c, .l3554
ENDC
	cp a, b
IF !_JP
	jr c, Jump_00_355c
.l3552:
	push bc
	pop bc
ELIF _JP
	jr c, Jump_00_355e
ENDC
.l3554:
	call Func_00_052d
	dec b
	call Func_00_3655
	inc b
IF !_JP

Jump_00_355c:
	push bc
	pop bc
ENDC

Jump_00_355e:
	call Func_00_3655
	xor a, a
	ldh [rSCX], a
IF !_JP
	push bc
	pop bc
ENDC
	halt
IF _JP
	nop
ENDC
	di
	call Func_00_356d
	ei
	ret

Func_00_356d:
	call hFF80
IF !_JP
	nop
	nop
	nop
	nop
	nop
	nop
ENDC
	jr .l3586
.l3578:
	ld h, d
	ld l, e
	cp a, $ff
	jr z, .l35d1
IF !_JP
	ld a, $02
.l3580:
	dec a
	jr nz, .l3580
	nop
	jr .l35a7
ELIF _JP
	jr .l3483_jp
ENDC
.l3586:
	ld a, $fb
	ldh [hFFA0], a
	ld [wDEAE], sp
.l358d:
	ld d, h
	ld e, l
	ld c, $a0
	ldh a, [c]
	add a, $06
	ldh [c], a
	ld l, a
	ld h, $c3
	ld a, [hl]
	and a, a
	jr nz, .l3578
	ld sp, hl
	pop af
	ld [$2000], a
	pop de
	pop hl
	ld sp, hl
	ld h, d
	ld l, e
IF !_JP
	nop
ELIF _JP
.l3483_jp:
	ldh a, [rSTAT]
	and a, $03
	jr z, .l3483_jp
.l3489_jp:
	ldh a, [rSTAT]
	and a, $03
	jr nz, .l3489_jp
ENDC
.l35a7:
	pop de
	pop bc
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, b
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld [hl], d
	inc hl
	jr .l358d
.l35d1:
	ld c, $41
	ld b, $03
.l35d5:
	ldh a, [c]
	and a, b
	dec a
	jr nz, .l35d5
	jp wC3C0

Unused_00_35dd:
	ld a, [wDEB4]
	inc a
	cp a, $03
	jr nz, .l35e6
	xor a, a
.l35e6:
	ld [wDEB4], a
	ld a, [wDEAE]
	ld l, a
	ld a, [wDEAF]
	ld h, a
	ld sp, hl
	ret

Func_00_35f3:
	ld a, $c8
	ldh [rLYC], a
	ld a, $40
	ldh [rSTAT], a
	ld hl, rIF
	res 1, [hl]
	ld hl, rIE
	set 1, [hl]
	xor a, a
	ldh [hFFEB], a
	ldh a, [hFFE6]
	ldh [rLYC], a
	ret

Jump_00_360d:
	push af
	push hl
	ldh a, [hFFEB]
	and a, a
IF !_JP
	jr nz, .l3620
ELIF _JP
	jr nz, .l3504_jp
ENDC
	ld hl, rLCDC
	res 1, [hl]
IF !_JP
	ldh a, [hFFEE]
	ldh [rBGP], a
ENDC
.l361d:
	pop hl
	pop af
	reti
IF !_JP
.l3620:
	push bc
ELIF _JP
.l3504_jp:
	ldh a, [rSTAT]
	and a, $03
	jr nz, .l3504_jp
	ldh a, [hFFA6]
	cp a, $19
	jr nz, .l351e_jp
	ld a, $86
	ldh [rBCPS], a
	ld a, $ef
	ldh [rBCPD], a
	ld a, $5d
	ldh [rBCPD], a
	jr .l3621
.l351e_jp:
	ld a, $82
	ldh [rBCPS], a
	ld a, $29
	ldh [rBCPD], a
	ld a, $00
	ldh [rBCPD], a
ENDC
.l3621:
	xor a, a
	ldh [hFFEB], a
	ldh a, [hFFE6]
	ldh [rLYC], a
IF !_JP
	push bc
	pop bc
	push bc
	pop bc
	ld b, $6f
	call Func_00_3909
	pop bc
ENDC
	jr .l361d

Func_00_3634:
	ld hl, rIF
	res 1, [hl]
	ld hl, rIE
	res 1, [hl]
	ret

Func_00_363f:
	ld hl, rIF
	res 0, [hl]
	ld hl, rIE
	set 0, [hl]
	ret

Func_00_364a:
	ld hl, rIF
	res 0, [hl]
	ld hl, rIE
	res 0, [hl]
	ret

Func_00_3655:
	ldh a, [rLY]
	cp a, b
	jr nz, Func_00_3655
	ret

Func_00_365b:
	ld a, [$4000]
	push af
IF _ENGLISH
	ld a, $04
	ld [$2000], a
	ld b, $03
	call Func_04_4232
	ld b, $01
	call Func_04_421d
	jp Jump_00_3704
ELIF _JPPROTO
	ld a, $04
	ld [$2000], a
	ld b, $03
	call Func_04_4232
	ld b, $01
	jp Jump_00_3701
ELIF _JP
	jp Jump_00_3704
ENDC

Func_00_3671:
	ld a, [$4000]
	push af
IF _ENGLISH
	ld a, $04
	ld [$2000], a
	call Func_04_4232
	ld b, $02
	call Func_04_421d
	jp Jump_00_3704
ELIF _JPPROTO
	ld a, $04
	ld [$2000], a
	call Func_04_4232
	ld b, $02
	jr Jump_00_3701
ELIF _JP
	jr Jump_00_3704
ENDC

Func_00_3685:
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld a, [wC5EC]
	ld b, $39
	add a, b
	ld b, a
	jr Jump_00_36fc
ELIF _JP
	jr Jump_00_3704
ENDC

Func_00_3697:
	xor a, a
	ld [wDF8E], a
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld b, $04
	call Func_04_4232
	ld b, $00
	call Func_04_421d
ENDC
	ld bc, $0000
	ld de, $0070
	xor a, a
IF !_PROTO
	ld [wDF62], a
ELIF _PROTO
	ld [wDF62], a
	ld [wC5C2], a
	ld [wC5C3], a
	ld [wC5C1], a
ENDC
	dec a
	ld [wDF7B], a
	ld [wC5C0], a
	ld hl, wDF05
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	ldh a, [hFFAC]
	call Func_00_12c6
	call Func_00_1285
	call Func_00_126e
	jr Jump_00_3704

Func_00_36d7:
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld b, $01
	call Func_04_4232
	ld b, $02
	call Func_04_4232
	ld b, $00
	call Func_04_46bf
ENDC
	jr Jump_00_3704

Func_00_36f1:
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld b, $04

Jump_00_36fc:
	call Func_04_4232
	ld b, $00

Jump_00_3701:
	call Func_04_421d
ENDC

Jump_00_3704:
	pop af
	ld [$2000], a
	ret

Func_00_3709:
	ld a, [$4000]
	push af
IF _ENGLISH
	ld a, $04
	ld [$2000], a
	ld b, $38
	jr Jump_00_36fc

Func_00_3716:
	ld a, $05
	ld [$2000], a
	call Func_05_631a
	ld a, $02
	ld [$2000], a
	ret
ELIF _JPPROTO
	ld a, $04
	ld [$2000], a
	ld b, $38
	jr Jump_00_36fc
ELIF _JP
	jr Jump_00_3704
ENDC

Func_00_3724:
	ld a, [$4000]
	push af
	ld a, $1f
	ld [$2000], a
IF _ENGLISH
	ld bc, Data_1f_4bf4
ELIF _JAPANESE
	ld bc, Data_1f_488c
ENDC
	ld de, $00cf

Jump_00_3733:
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec de
	bit 7, d
	jr z, Jump_00_3733
	pop af
	ld [$2000], a
	ret

Func_00_3743:
	ld a, [$4000]
	push af
	ld a, $1f
	ld [$2000], a
	ld bc, $4d94
	ld de, $004f
	jr Jump_00_3733

Func_00_3754:
	ld a, [$4000]
	push af
	ld a, $1f
	ld [$2000], a
	ld bc, $4e34
	ld de, $0077
	jr Jump_00_3733

Func_00_3765:
	ld a, [wDE9E]
	ld b, a
	and a, $07
	ret nz
	ld a, b
	ld b, $00
	and a, $18
	add a, a
	add a, a
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld hl, wD000
	add hl, bc
	ld d, $02
	ld bc, $8e00
	ld e, $08
	jp Func_00_3423

Func_00_378a:
	ld a, [$4000]
	push af
	ld a, $1c
	ld [$2000], a
	ld bc, Data_1c_4000
	ld hl, wD000
	ld d, $a8
	call Func_00_3949
	pop af
	ld [$2000], a
	ret

Jump_00_37a3:
	ld b, $91
.l37a5:
	ldh a, [rLY]
	cp a, b
	jr nz, .l37a5
	xor a, a
	ldh [rLCDC], a
	xor a, a
	ldh [rIE], a
	xor a, a
	ld hl, wC000
.l37b4:
	ld [hl+], a
	bit 5, h
	jr z, .l37b4
	ld hl, hFF80
	ld de, $007e
.l37bf:
	ld [hl+], a
	dec de
	bit 7, d
	jr z, .l37bf
	ld hl, $8000
	ld de, $1fff
.l37cb:
	ld [hl+], a
	dec de
	bit 7, d
	jr z, .l37cb
IF !_JP
	ld a, $6c
	ldh [rOBP0], a
	ld a, $1c
	ldh [rOBP1], a
	ld a, $1b
	ldh [rBGP], a
ENDC
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [rLYC], a
	ld a, [$007f]
	ldh [rWY], a
	ld a, [$0007]
	ldh [rWX], a
	ld hl, Unused_00_37ff
	ld bc, hFF80
	ld d, $0f
.l37f6:
	ld a, [hl+]
	ld [bc], a
	inc c
	dec d
	jr nz, .l37f6
	jp Jump_00_0156

Unused_00_37ff:
	ld a, $c0
	ldh [rDMA], a
	ld a, $27
.l3805:
	dec a
	jr nz, .l3805
	nop
	nop
	nop
	nop
	ret

Func_00_380d:
	push bc
	push hl
	ld a, [wDEA7]
	ld c, a
	add a, a
	ld a, [wDEA9]
	ld h, a
	ld a, [wDEA8]
	ld l, a
	rl l
	rl h
	xor a, h
	ld [wDEA7], a
	ld a, c
	ld [wDEA9], a
	xor a, l
	ld c, a
	ld a, [wDEA6]
	ld [wDEA8], a
	ld a, c
	ld [wDEA6], a
	pop hl
	pop bc
	ret

Func_00_3837:
	ld a, [wDEAA]
	ld [wDEA6], a
	add a, $2e
	ld [wDEA7], a
	add a, $57
	ld [wDEA8], a
	cpl
	ld [wDEA9], a
	ret

Jump_00_384c:
	di
	call Func_00_364a
	call Func_00_3634
	ei
	ld hl, rLCDC
	res 5, [hl]
	res 4, [hl]
	res 1, [hl]
IF !_JP
	ld a, $00
	ldh [rBGP], a
	ldh [rOBP0], a
	ldh [rOBP1], a
ENDC
	call Func_00_3a31
	jp Jump_00_0169

Func_00_386b:
	di
	ld a, $20
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	cpl
	and a, $0f
	swap a
	ld b, a
	ld a, $10
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	cpl
	and a, $0f
	or a, b
	ld c, a
	ld a, [wDEA1]
	cpl
	and a, c
	ld [wDEA2], a
	ld a, c
	ld [wDEA1], a
	ld a, $30
	ldh [rP1], a
	ei
	ld a, c
	and a, $0f
	cp a, $0f
	jp z, Jump_00_384c
	ld a, c
	bit 0, a
	ld a, [wDEA3]
	jr nz, .l38b2
	ld a, $ff
.l38b2:
	inc a
	bit 7, a
	ret nz
	ld [wDEA3], a
	ld a, [wDF6A]
	and a, a
	jr z, .l38c3
	xor a, a
	ld [wDEA2], a
.l38c3:
	ldh a, [hFFE1]
	and a, a
	ret z
	ld a, [wDEA2]
	and a, $0f
	jr z, .l38d3
	ld a, $01
	ld [wDF5A], a
.l38d3:
	ld hl, hFFE4
	ld a, [hl]
	dec a
	jr z, .l38e5
	ld [hl], a
	ldh a, [hFFE5]
	ld [wDEA1], a
	xor a, a
	ld [wDEA2], a
	ret
.l38e5:
	ld a, $14
	ld [$2000], a
IF !_JP
	ld hl, hFFE2
ELIF _JP
	ld hl, hFFE1_JP
ENDC
	ld a, [hl+]
	ld d, a
	ld a, [hl-]
	ld e, a
	ld a, [de]
	ld c, a
	ldh a, [hFFE5]
	cpl
	and a, c
	ld [wDEA2], a
	ld a, c
	ld [wDEA1], a
	ldh [hFFE5], a
	inc de
	ld a, [de]
	ldh [hFFE4], a
	inc de
	ld a, d
	ld [hl+], a
	ld [hl], e
	ret
IF !_JP

Func_00_3909:
	ldh a, [hFFA1]
	and a, a
	ld a, b
	jr nz, .l3910
	cpl
.l3910:
	ldh [rBGP], a
	ret

Func_00_3913:
	ldh a, [hFFA1]
	and a, a
	ld a, b
	jr nz, .l391a
	cpl
.l391a:
	ldh [rOBP0], a
	ret

Func_00_391d:
	ldh a, [hFFA1]
	and a, a
	ld a, b
	jr nz, .l3924
	cpl
.l3924:
	ldh [rOBP1], a
	ret
ENDC

Func_00_3927:
	ld hl, $9800
	ld b, $ff
	xor a, a
.l392d:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec b
	jr nz, .l392d
	ret

Func_00_3935:
	sla d
	sla d
.l3939:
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
	jr nz, .l3939
	ret

Func_00_3949:
	ld e, d
	ld d, $00
	sla e
	rl d
	sla e
	rl d
	dec de
.l3955:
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
	dec de
	bit 7, d
	jr z, .l3955
	ret
IF _ENGLISH

Unused_00_3967:
	ld hl, $0000
	ld b, $00
	ld e, $08
.l396e:
	rr a
	jr nc, .l3973
	add hl, bc
.l3973:
	sla c
	rl b
	dec e
	jr nz, .l396e
	ret
ENDC

Func_00_397b:
	xor a, a
.l397c:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec d
	jr nz, .l397c
IF _ENGLISH
	ret

Unused_00_3988:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
	ld c, $44
.l3990:
	ldh a, [c]
	cp a, $91
	jr c, .l3990
	res 7, [hl]
	ret

Func_00_3998:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
ELIF _JPPROTO
	ret

Func_00_3998:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
ELIF _JP
	ret

Unused_00_3988:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
ENDC
	ld d, a
	ld b, $93
	call Func_00_3655
IF !_JP
	ld a, d
	ldh [rBGP], a
ENDC
	ld b, $92
	call Func_00_3655
	ld b, $91
	call Func_00_3655
	res 7, [hl]
	ret
IF _JP

Func_00_37ea_JP:
	ld a, [$4000]
	push af
	ld a, $06
	ld [$2000], a
	call Func_06_7f39_JP
	pop af
	ld [$2000], a
ENDC

Func_00_39b4:
	ld hl, rLCDC
	set 7, [hl]
	ret
IF !_JP

Func_00_39ba:
	ld c, $1e
	ld b, $04
.l39be:
	ldh a, [rLY]
	and a, a
	jr nz, .l39be
	dec c
	jr nz, .l39be
	ldh a, [rBGP]
	sla a
	sla a
	and a, $fc
	ldh [rBGP], a
	ld c, $1e
	dec b
	jr nz, .l39be
ELIF _JP

Func_00_3800_JP:
	ld b, $91
	call Func_00_3655
	ld a, [$4000]
	push af
	ld a, $06
	ld [$2000], a
	call Func_06_7f39_JP
	call Func_00_3ba7_JP
	pop af
	ld [$2000], a
ENDC
	ret

Func_00_39d6:
	ld a, [$4000]
	push af
	ld a, $01
	ld [$2000], a
	call Func_01_4004
	pop af
	ld [$2000], a
	ret

Func_00_39e7:
	ld b, a
	ld a, [$4000]
	push af
	ld a, $01
	ld [$2000], a
	ld a, b
	call Func_01_4001
	xor a, a
	ldh [$ff10], a
	ld a, $80
	ldh [$ff1a], a
IF _JP
	ld a, $80
	ldh [rNR52], a
	ld a, $77
	ldh [rNR50], a
ENDC
	ld a, $ff
IF !_JP
	ldh [rNR52], a
	ldh [rNR50], a
ENDC
	ldh [rNR51], a
	pop af
	ld [$2000], a
	ret
	db $af

Func_00_3a0a:
	ld b, $db

Jump_00_3a0c:
	ld a, [$4000]
	push af
	ld a, $01
	ld [$2000], a
	ld a, l
	and a, a
	jr z, .l3a1d
	dec a
	rla
	set 0, a
.l3a1d:
	call Func_01_400a
	pop af
	ld [$2000], a
	ret

Func_00_3a25:
	ld b, $dc
	jr Jump_00_3a0c

Func_00_3a29:
	ld b, $dd
	jr Jump_00_3a0c

Jump_00_3a2d:
	ld b, $de
	jr Jump_00_3a0c

Func_00_3a31:
	xor a, a
	ldh [rNR52], a
	ld hl, wDB00
	ld d, $0f
	call Func_00_397b
	ld hl, wDC00
	ld d, $0f
	call Func_00_397b
	ld hl, wDD00
	ld d, $0f
	call Func_00_397b
	ld hl, wDE00
	ld d, $0f
	call Func_00_397b
	ret

Func_00_3a55:
	ld c, a
	ld a, [$4000]
	push af
	ld a, c
	di
	ld [$2000], a
	ld a, [hl+]
	ld [wDEAD], a
	ld [wDEAE], sp
	ld sp, hl
	ld l, e
	ld e, l
	ld l, $fe
.l3a6b:
	pop bc
	dec sp
	ld b, $08
	jr .l3a75
.l3a71:
	ld l, [hl]
.l3a72:
	dec b
	jr z, .l3a6b
.l3a75:
	ld h, $3f
	ld a, [hl]
	dec h
	rl c
	jr c, .l3a80
	dec h
	swap a
.l3a80:
	rla
	jr c, .l3a71
	ld a, [hl]
	ld [de], a
	inc e
	ld l, $fe
	ld a, e
	and a, $0f
	jr nz, .l3a72
	xor a, e
	jr nz, .l3a98
	inc d
	ld a, d
	cp a, $98
	jr nz, .l3a98
	ld d, $88
.l3a98:
	ld a, [wDEAD]
	dec a
	ld [wDEAD], a
	jr nz, .l3a72
	ld a, [wDEAE]
	ld l, a
	ld a, [wDEAF]
	ld h, a
	ld sp, hl
	ei
	pop af
	ld [$2000], a
	ret

Func_00_3ab0:
	ld e, a
	ld a, [$4000]
	push af
	ld a, e
	ld [$2000], a
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
	ld a, $01
	ld [wDEA0], a
.l3ac4:
	push de
	push hl
.l3ac6:
	push de
	ld e, a
	call Func_00_3b2d
	ld a, e
	ld [hl+], a
	pop de
	dec e
	jr nz, .l3ac6
	pop hl
	ld de, $0020
	add hl, de
	pop de
	dec d
	jr nz, .l3ac4
	pop af
	ld [$2000], a
	ret

Unused_00_3adf:
	ld e, a
	ld a, [$4000]
	push af
	ld a, e
	ld [$2000], a
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
	ld a, $01
	ld [wDEA0], a
.l3af3:
	push de
.l3af4:
	push de
	ld e, a
	call Func_00_3b2d
	ld a, e
	ld [hl+], a
	pop de
	dec e
	jr nz, .l3af4
	pop de
	dec d
	jr nz, .l3af3
	pop af
	ld [$2000], a
	ret
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
	ld a, $01
	ld [wDEA0], a
.l3b13:
	push de
	push hl
.l3b15:
	push de
	ld e, a
	call Func_00_3b2d
	ld a, e
	add a, $80
	ld [hl-], a
	ld a, e
	pop de
	dec e
	jr nz, .l3b15
	pop hl
	ld de, $0020
	add hl, de
	pop de
	dec d
	jr nz, .l3b13
	ret

Func_00_3b2d:
	ld a, [wDEA0]
	ld d, a
	ld a, [wDE9F]
	dec d
	jr nz, .l3b3b
	ld a, [bc]
	ld d, $08
	inc bc
.l3b3b:
	rra
	jr c, .l3b59
	dec d
	jr nz, .l3b45
	ld a, [bc]
	ld d, $08
	inc bc
.l3b45:
	rra
	jr c, .l3b50
	ld [wDE9F], a
	ld a, d
	ld [wDEA0], a
	ret
.l3b50:
	ld [wDE9F], a
	ld a, d
	ld [wDEA0], a
	dec e
	ret
.l3b59:
	dec d
	jr nz, .l3b60
	ld a, [bc]
	ld d, $08
	inc bc
.l3b60:
	rra
	jr c, .l3b6c
	ld [wDE9F], a
	ld a, d
	ld [wDEA0], a
	inc e
	ret
.l3b6c:
	dec d
	jr nz, .l3b73
	ld a, [bc]
	ld d, $08
	inc bc
.l3b73:
	rra
	rr e
	dec d
	jr nz, .l3b7d
	ld a, [bc]
	ld d, $08
	inc bc
.l3b7d:
	rra
	rr e
	dec d
	jr nz, .l3b87
	ld a, [bc]
	ld d, $08
	inc bc
.l3b87:
	rra
	rr e
	dec d
	jr nz, .l3b91
	ld a, [bc]
	ld d, $08
	inc bc
.l3b91:
	rra
	rr e
	dec d
	jr nz, .l3b9b
	ld a, [bc]
	ld d, $08
	inc bc
.l3b9b:
	rra
	rr e
	dec d
	jr nz, .l3ba5
	ld a, [bc]
	ld d, $08
	inc bc
.l3ba5:
	rra
	rr e
	dec d
	jr nz, .l3baf
	ld a, [bc]
	ld d, $08
	inc bc
.l3baf:
	rra
	rr e
	dec d
	jr nz, .l3bb9
	ld a, [bc]
	ld d, $08
	inc bc
.l3bb9:
	rra
	rr e
	ld [wDE9F], a
	ld a, d
	ld [wDEA0], a
	ret

Func_00_3bc4:
	ld [$2000], a
	ld c, $f0

Jump_00_3bc9:
	call Func_00_3ced
	cp a, $0c
	jr nc, .l3c2a
	ld b, a
	swap b
	call Func_00_3ced
	or a, b
	cp a, $be
	jr z, .l3be0
	jr nc, .l3bfd
	ld [hl+], a
	jr Jump_00_3bc9
.l3be0:
	call Func_00_3ced
	ld b, a
	swap b
	call Func_00_3ced
	or a, b
	ld [wDEAB], a
	call Func_00_3ced
	add a, $03
	ld b, a
	ld a, [wDEAB]
.l3bf6:
	ld [hl+], a
	inc a
	dec b
	jr nz, .l3bf6
	jr Jump_00_3bc9
.l3bfd:
	call Func_00_3ced
	ld b, a
	swap b
	call Func_00_3ced
	or a, b
	ld [wDEAB], a
	call Func_00_3ced
	ld b, a
	swap b
	call Func_00_3ced
	or a, b
	ld [wDEAC], a
	call Func_00_3ced
	add a, $02
	ld b, a
.l3c1d:
	ld a, [wDEAB]
	ld [hl+], a
	ld a, [wDEAC]
	ld [hl+], a
	dec b
	jr nz, .l3c1d
	jr Jump_00_3bc9
.l3c2a:
	sub a, $0d
	jr nc, .l3c79
	xor a, a
	ld [wDEAC], a
	call Func_00_3ced
	ld b, a
	swap b
	call Func_00_3ced
	or a, b
	ld [wDEAB], a
	rra
	jr nc, .l3c48
	call Func_00_3ced
	ld [wDEAC], a
.l3c48:
	call Func_00_3ced
	cp a, $0f
	jr nz, .l3c59
	call Func_00_3ced
	ld b, a
	swap b
	call Func_00_3ced
	or a, b
.l3c59:
	add a, $04
	ld b, a
	push de
	ld a, [wDEAC]
	srl a
	ld d, a
	ld a, [wDEAB]
	rra
	ld e, a
	ld a, l
	sub a, e
	ld e, a
	ld a, h
	sbc a, d
	ld d, a
	dec de
.l3c6f:
	ld a, [de]
	inc de
	ld [hl+], a
	dec b
	jr nz, .l3c6f
	pop de
	jp Jump_00_3bc9
.l3c79:
	jr nz, .l3c9a
	call Func_00_3ced
	swap a
	ld b, a
	call Func_00_3ced
	push hl
	ld l, a
	swap l
	call Func_00_3ced
	or a, l
	pop hl
	push af
	ld a, $13
	push bc
	call Func_00_3cb1
	pop af
	ld b, a
	pop af
	inc a
	jr .l3cab
.l3c9a:
	dec a
	jr nz, Jump_00_3cbf
	call Func_00_3ced
	cp a, $0e
	ret z
	swap a
	ld b, a
	call Func_00_3ced
	add a, $04
.l3cab:
	call Func_00_3cb1
	jp Jump_00_3bc9

Func_00_3cb1:
	ld [hl], b
	ld b, a
.l3cb3:
	call Func_00_3ced
	or a, [hl]
	ld [hl+], a
	and a, $f0
	ld [hl], a
	dec b
	jr nz, .l3cb3
	ret

Jump_00_3cbf:
	call Func_00_3ced
	ld b, a
	swap b
	call Func_00_3ced
	or a, b
	ld [wDEAB], a
	call Func_00_3ced
	bit 3, a
	jr nz, .l3cd7
	add a, $03
	jr .l3ce2
.l3cd7:
	and a, $07
	swap a
	ld b, a
	call Func_00_3ced
	or a, b
	add a, $0b
.l3ce2:
	ld b, a
	ld a, [wDEAB]
.l3ce6:
	ld [hl+], a
	dec b
	jr nz, .l3ce6
	jp Jump_00_3bc9

Func_00_3ced:
	ld a, [de]
	and a, c
	swap c
	bit 7, c
	jr nz, .l3cf8
	swap a
	ret
.l3cf8:
	inc de
	ret
IF _JP

Func_00_3b41_JP:
	ld a, $06
	ld hl, $7ea0
	ld [$2000], a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ld [wDED0], a
	ret

Func_00_3b51_JP:
	ld e, a
	ld a, [$4000]
	push af
	ld a, e
	ld [$2000], a
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
.l3b60_jp:
	push de
	push hl
.l3b62_jp:
	push de
	ld a, [bc]
	inc bc
	ld [hl+], a
	pop de
	dec e
	jr nz, .l3b62_jp
	pop hl
	ld de, $0020
	add hl, de
	pop de
	dec d
	jr nz, .l3b60_jp
	pop af
	ld [$2000], a
	ret

Func_00_3b78_JP:
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
	ld hl, LevelHeaderPointers
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld bc, wDBF8_JP
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ld bc, wDBFB_JP
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ret

Func_00_3b9d_JP:
	ld bc, wDFA4_JP
	ld [bc], a
	dec bc
	ld a, h
	ld [bc], a
	dec bc
	ld a, l
	ld [bc], a

Func_00_3ba7_JP:
	ld a, $21
	ld hl, $5c3b
	jr Jump_00_3bb8_jp

Func_00_3bae_JP:
	ld bc, wDFA2_JP
	ld a, [bc]
	ld l, a
	inc bc
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]

Jump_00_3bb8_jp:
	ld b, a
	ld a, [$4000]
	push af
	ld a, b
	ld [$2000], a
	ld a, $80
	ldh [rBCPS], a
	ld b, $40
.l3bc7_jp:
	ld a, [hl+]
	ldh [rBCPD], a
	dec b
	jr nz, .l3bc7_jp
	pop af
	ld [$2000], a
	ret

Func_00_3bd2_JP:
	call Func_00_3c10_JP
	ld bc, wDBD8_JP
	add a, c
	ld c, a
	ld e, $07
	ld a, [wDBD2_JP]
	ld [$2000], a
.l3be2_jp:
	ld a, [hl+]
	and a, $7f
	push hl
	ld hl, wDBD0
	call Func_00_3c2f_JP
	pop hl
	dec e
	jr nz, .l3be2_jp
	ret

Func_00_3bf1_JP:
	call Func_00_3c10_JP
	ld bc, wDFA9_JP
	add a, c
	ld c, a
	ld e, $07
	ld a, [wDBFA_JP]
	ld [$2000], a
.l3c01_jp:
	ld a, [hl+]
	and a, $7f
	push hl
	ld hl, wDBF8_JP
	call Func_00_3c2f_JP
	pop hl
	dec e
	jr nz, .l3c01_jp
	ret

Func_00_3c10_JP:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wDE8D], a
	ld a, c
	and a, $1f
	ld [wDE8C], a
	call Func_00_3039
	pop de
	pop bc
	ld a, e
	and a, $03
	add a, a
	add a, a
	ld d, a
	ld a, c
	and a, $03
	dec a
	cpl
	ret

Func_00_3c2f_JP:
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ret

Jump_00_3c47_jp:
	call Func_00_3c97_JP
	ld bc, wDBD8_JP
	add a, c
	ld c, a
	ld e, $06
	ld a, [wDBD2_JP]
	ld [$2000], a
.l3c57_jp:
	ld a, [hl]
	and a, $7f
	push hl
	ld hl, wDBD0
	call Func_00_3cb4_JP
	pop hl
	ld a, [wC5EA]
	add a, l
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l3c57_jp
	ret

Func_00_3c6f_JP:
	call Func_00_3c97_JP
	ld bc, wDFA9_JP
	add a, c
	ld c, a
	ld e, $06
	ld a, [wDBFA_JP]
	ld [$2000], a
.l3c7f_jp:
	ld a, [hl]
	and a, $7f
	push hl
	ld hl, wDBF8_JP
	call Func_00_3cb4_JP
	pop hl
	ld a, [wC5EA]
	add a, l
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l3c7f_jp
	ret

Func_00_3c97_JP:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wDE8D], a
	ld a, c
	and a, $1f
	ld [wDE8C], a
	call Func_00_3039
	pop de
	pop bc
	ld a, c
	and a, $03
	ld d, a
	ld a, e
	and a, $03
	dec a
	cpl
	ret

Func_00_3cb4_JP:
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ret

Jump_00_3cd8_jp:
	push bc
	push de
	call Func_00_3c6f_JP
	pop de
	pop bc
	jp Jump_00_3c47_jp

Jump_00_3ce2_jp:
	push bc
	push de
	call Func_00_3bf1_JP
	pop de
	pop bc
	jp Func_00_3bd2_JP
ENDC
	baserom_rest
