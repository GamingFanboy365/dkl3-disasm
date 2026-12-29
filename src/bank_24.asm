IF _JP

SECTION "Bank 24", ROMX[$4000], BANK[$24]
	db BANK(@)

Data_24_4001_JP:
	baserom $0800

Data_24_4801_JP:
	baserom $0800

Data_24_5001_JP:
	baserom $0402

Data_24_5403_JP:
	baserom $0402

Data_24_5805_JP:
	db $00, $18, $66, $50, $ef, $01, $9f, $03, $00, $18, $66, $50, $ef, $01, $ff
	db $7f, $00, $18, $66, $50, $ef, $01, $ff
	db $02, $00, $00, $ff, $02, $9f, $03, $ff, $7f, $00, $00, $ef, $01, $ff, $02, $ff
	db $7f, $00, $18, $66, $50, $ef, $01, $ff
	db $02, $00, $00, $66, $50, $ff
	db $7f, $ff, $7f, $00, $00, $1f, $00, $1f, $42, $ff, $7f

Func_24_5845_JP:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ld [wLevelProperties], a
	ld a, $24
	ld bc, Data_24_5001_JP
	ld hl, $9800
	call Func_00_3b51_JP
	ld bc, Data_24_4001_JP
	ld hl, $8800
	ld d, $80
	call Func_00_3949
	ld bc, Data_24_4801_JP
	ld hl, $9000
	ld d, $80
	call Func_00_3949
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $24
	ld bc, Data_24_5403_JP
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $24
	ld hl, Data_24_5805_JP
	call Func_00_3b9d_JP
	call Func_00_365b
	call BlankPalettes
	call Func_00_37ea_JP
	ld a, $b4
	ld [wTemp], a
	ld a, $00
	call Func_00_39e7
.l58a5_jp:
	ld b, $00
	call Func_00_3655
	call UpdateFadeIn
	call Func_00_39d6
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr nz, .l58a5_jp
	call Func_00_3a31
	call Func_00_3800_JP
	jp Unused_00_3988
	ds 10046, $00
ENDC
