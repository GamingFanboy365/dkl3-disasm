SECTION "Bank 06", ROMX[$4000], BANK[$06]
IF _US || _REVA || _PROTO || _JPPROTO || _JP
	db BANK(@)
ENDC

SpriteFramePointers:
	farptr SpriteFrames_00
	farptr SpriteFrames_01
	farptr SpriteFrames_02
	farptr SpriteFrames_03
	farptr SpriteFrames_04
	farptr SpriteFrames_05
	farptr SpriteFrames_06
	farptr SpriteFrames_07
	farptr SpriteFrames_08
	farptr SpriteFrames_09
	farptr SpriteFrames_0A
	farptr SpriteFrames_0B
	farptr SpriteFrames_0C
	farptr SpriteFrames_0D
	farptr SpriteFrames_0E
	farptr SpriteFrames_0F
	farptr SpriteFrames_10
	farptr SpriteFrames_11
	farptr SpriteFrames_12
	farptr SpriteFrames_13
	farptr SpriteFrames_14
	farptr SpriteFrames_15
	farptr SpriteFrames_16
	farptr SpriteFrames_17
	farptr SpriteFrames_18
	farptr SpriteFrames_19
	farptr SpriteFrames_1A
	farptr SpriteFrames_1B
IF !_JP
	farptr SpriteFrames_1C
ELIF _JP
	farptr SpriteFrames_1C_2
ENDC
	farptr SpriteFrames_1D
	farptr SpriteFrames_1E
	farptr SpriteFrames_1F
	farptr SpriteFrames_20
	farptr SpriteFrames_21
	farptr SpriteFrames_22
	farptr SpriteFrames_23
	farptr SpriteFrames_24
	farptr SpriteFrames_25
	farptr SpriteFrames_26
	farptr SpriteFrames_27
	farptr SpriteFrames_28
	farptr SpriteFrames_29
	farptr SpriteFrames_2A
	farptr SpriteFrames_2B
	farptr SpriteFrames_2C
	farptr SpriteFrames_2D
	farptr SpriteFrames_2E
	farptr SpriteFrames_2F
	farptr SpriteFrames_30
	farptr SpriteFrames_31
	farptr SpriteFrames_32
	farptr SpriteFrames_33
	farptr SpriteFrames_34
	farptr SpriteFrames_35
	farptr SpriteFrames_36
	farptr SpriteFrames_37
	farptr SpriteFrames_38
	farptr SpriteFrames_39
	farptr SpriteFrames_3A
	farptr SpriteFrames_3B
	farptr SpriteFrames_3C
	farptr SpriteFrames_3D
	farptr SpriteFrames_3E
	farptr SpriteFrames_3F
	farptr SpriteFrames_40
	farptr SpriteFrames_41
	farptr SpriteFrames_42
	farptr SpriteFrames_43
	farptr SpriteFrames_44
	farptr SpriteFrames_45
	farptr SpriteFrames_46
	farptr SpriteFrames_47
	farptr SpriteFrames_48
	farptr SpriteFrames_49
	farptr SpriteFrames_4A
	farptr SpriteFrames_4B
	farptr SpriteFrames_4C
	farptr SpriteFrames_4D
	farptr SpriteFrames_4E
	farptr SpriteFrames_4F
IF !_JP
	farptr SpriteFrames_50
ELIF _JP
	farptr SpriteFrames_50_2
ENDC
	farptr SpriteFrames_51
	farptr SpriteFrames_52
	farptr SpriteFrames_53
	farptr SpriteFrames_54
	farptr SpriteFrames_55
	farptr SpriteFrames_56
	farptr SpriteFrames_57
	farptr SpriteFrames_58
	farptr SpriteFrames_59
	farptr SpriteFrames_5A
	farptr SpriteFrames_5B
	farptr SpriteFrames_5C
	farptr SpriteFrames_5D
	farptr SpriteFrames_5E
	farptr SpriteFrames_5F
	farptr SpriteFrames_60
	farptr SpriteFrames_61
	farptr SpriteFrames_62
	farptr SpriteFrames_63
	farptr SpriteFrames_64
	farptr SpriteFrames_65
	farptr SpriteFrames_66
	farptr SpriteFrames_67
	farptr SpriteFrames_68
	farptr SpriteFrames_69
	farptr SpriteFrames_6A
	farptr SpriteFrames_6B
	db $00, $00, $00
	farptr SpriteFrames_6D
	farptr SpriteFrames_6E
	farptr SpriteFrames_6F
	farptr SpriteFrames_70
	farptr SpriteFrames_71
	farptr SpriteFrames_72
	farptr SpriteFrames_73
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr SpriteFrames_77
	farptr SpriteFrames_78
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr SpriteFrames_7C
	db $00, $00, $00
	farptr SpriteFrames_7E
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr SpriteFrames_83
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr SpriteFrames_87
	db $00, $00, $00

SpriteFrames_1E:
	baserom $0ea4

SpriteFrames_1A:
	baserom $05c0

SpriteFrames_17:
	baserom $1140

SpriteFrames_1B:
	baserom $0480
IF !_JP

SpriteFrames_1C:
	baserom $00e0
ELIF _JP

SpriteFrames_1C_2:
	db $01, $06, $33, $5f, $f0, $f4, $10, $00, $f0, $08, $10, $00, $f0, $08, $10, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $03, $00, $0f, $0c, $13, $08, $37, $08, $37, $40, $3f, $4f, $3f, $6f, $1f
	db $77, $0f, $7e, $01, $7c, $03, $7c, $03, $f9, $07, $fd, $07, $f6, $0d, $ef, $1c
	db $fc, $1f, $df, $3f, $3f, $7f, $7f, $7f, $3f, $7f, $7f, $3f, $5f, $3f, $6c, $1f
	db $3f, $0c, $37, $0c, $3f, $04, $3f, $00, $1f, $00, $0f, $00, $07, $00, $01, $00
	db $00, $ff, $3f, $c0, $3f, $c0, $3f, $c0, $3f, $c0, $3e, $c1, $ff, $ff, $ff, $ff
	db $ff, $ff, $7e, $ff, $00, $ff, $3b, $c7, $ff, $ff, $ff, $ff, $ff, $ff, $18, $ff
	db $7d, $9f, $bd, $df, $bd, $df, $bd, $df, $bd, $df, $bd, $df, $bd, $df, $bc, $df
	db $e7, $18, $ff, $00, $ff, $00, $fc, $03, $ff, $00, $fc, $03, $ff, $00, $ff, $00
	db $00, $c0, $c0, $30, $f0, $08, $e8, $18, $fc, $3c, $fc, $fc, $fc, $fc, $f8, $fc
	db $f8, $fc, $0c, $fe, $08, $fe, $80, $fe, $b2, $ec, $a0, $fe, $b0, $fe, $3c, $fe
	db $fc, $fe, $fe, $fe, $fe, $fe, $fe, $fe, $fc, $fe, $fa, $fc, $fc, $f8, $30, $fc
	db $e0, $3c, $fc, $20, $54, $a8, $70, $88, $f8, $00, $f0, $00, $e0, $00, $80, $00
ENDC

SpriteFrames_1D:
	baserom $0ae0
IF !_JP

SpriteFrames_50:
	baserom $00a0

SpriteFrames_4C:
	baserom_rest
ELIF _JP

SpriteFrames_50_2:
	db $04, $01, $33, $bd, $01, $33, $be, $01, $33, $bf, $01, $33, $c0, $fd, $fe, $fd
	db $fe, $fd, $fe, $fd, $fe, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $30, $30, $78, $74, $f8, $64, $f8, $8c, $70, $58, $20, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $38, $00, $0c, $70, $64, $f8, $70, $fc, $34, $78, $08, $30, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $68, $10, $c0, $3c, $98, $7c, $b8, $7c, $30, $78, $00, $30, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $70, $b0, $78, $38, $fc, $98, $7c, $c0, $38, $70, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

SpriteFrames_4C:
	baserom $0640

Data_06_7e60_JP:
	db $00, $00, $0b, $00, $1f, $00, $bf, $52, $00, $00, $20, $11, $80, $2a, $d3, $6b
	db $00, $00, $0a, $24, $18, $60, $7f, $76, $00, $00, $c0, $24, $20, $7e, $91, $77
	db $00, $00, $6d, $00, $dc, $01, $ff, $3a, $00, $00, $89, $20, $50, $41, $99, $66
	db $00, $00, $4b, $01, $94, $02, $ff
	db $1f, $00, $00, $4c, $00, $d9, $00, $3f, $57, $00, $01, $00, $02, $01, $07, $00
	db $01, $05, $01, $07, $07, $05, $05, $07, $00, $07, $05, $06, $05, $05, $01, $03
	db $01, $05, $07, $05, $07, $07, $01, $05, $02, $05, $07, $04, $04, $04, $04, $04
	db $04, $04, $04, $04, $04, $04, $04, $05, $04, $06, $03, $04, $04, $05, $06, $05
	db $04, $06, $03, $06, $00, $05, $07, $07, $04, $04, $04, $04, $07, $05, $07, $05
	db $04, $04, $04, $04, $04, $00, $04, $04, $04, $00, $04, $04, $05, $05, $05, $04
	db $04, $04, $04, $00, $04, $04, $00, $00, $01, $04, $03, $04, $05, $01, $00, $05
	db $05, $05, $01, $07, $03, $00, $07, $07, $00, $07, $07, $07, $07, $00, $00, $00
	db $04, $04, $00, $00, $00, $00, $00, $05, $00, $00, $00, $00, $02, $00, $00, $00
	db $05, $00

Func_06_7f29_JP:
	ld hl, Data_06_7e60_JP
	ld a, $80
	ldh [rOCPS], a
	ld b, $40
.l7f32_jp:
	ld a, [hl+]
	ldh [rOCPD], a
	dec b
	jr nz, .l7f32_jp
	ret

Func_06_7f39_JP:
	ld a, $80
	ldh [rOCPS], a
	ld b, $40
	ld a, $ff
.l7f41_jp:
	ldh [rOCPD], a
	dec b
	jr nz, .l7f41_jp
	ret
	ds 185, $00
ENDC
