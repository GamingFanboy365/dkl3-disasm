IF _JP

SECTION "Bank 23", ROMX[$4000], BANK[$23]
	db BANK(@)

Data_23_4001_JP:
	baserom $0800

Data_23_4801_JP:
	baserom $0800

UncompressedMapLoadedAt23:
	baserom $0402

UncompressedMapLoadedAt23_2:
	baserom $0402

Data_23_5805_JP:
	db $00, $00, $16, $01, $3f, $02, $3f, $4b, $00, $00, $1f, $14, $3f, $02, $df, $03
	db $00, $00, $a0, $36, $3f, $02, $ff, $7f, $00, $00, $0d, $18, $1f, $70, $df, $71
	db $00, $00, $e0, $48, $3f, $02, $60, $7e, $00, $00, $16, $01, $3f, $02, $60, $7e
	db $00, $00, $16, $01, $3f, $02, $df, $71, $00, $00, $16, $01, $3f, $02, $ff, $7f

Data_23_5845_JP:
	baserom $0800

Data_23_6045_JP:
	baserom $0800

UncompressedMapLoadedAt23_3:
	baserom $0402

Jump_23_6c47_jp:
	ld b, $91
.l6c49_jp:
	ldh a, [rLY]
	cp a, b
	jr nz, .l6c49_jp
	xor a, a
	ldh [rLCDC], a
	xor a, a
	ldh [rIE], a
	xor a, a
	ld hl, wC000
.l6c58_jp:
	ld [hl+], a
	bit 5, h
	jr z, .l6c58_jp
	ld hl, hFF80
	ld de, $007e
.l6c63_jp:
	ld [hl+], a
	dec de
	bit 7, d
	jr z, .l6c63_jp
	ld hl, $8000
	ld de, $1fff
.l6c6f_jp:
	ld [hl+], a
	dec de
	bit 7, d
	jr z, .l6c6f_jp
	ld a, $6c
	ldh [rOBP0], a
	ld a, $1c
	ldh [rOBP1], a
	ld a, $1b
	ldh [rBGP], a
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [rLYC], a
	ld a, [$007f]
	ldh [rWY], a
	ld a, [$0007]
	ldh [rWX], a
	ld hl, $3682
	ld bc, hFF80
	ld d, $0f
.l6c9a_jp:
	ld a, [hl+]
	ld [bc], a
	inc c
	dec d
	jr nz, .l6c9a_jp
	ld sp, wDFFF
	call UnusedLcdOff
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ld bc, Data_23_5845_JP
	ld hl, $8800
	ld d, $80
	call CopyTilesLong
	ld bc, Data_23_6045_JP
	ld hl, $9000
	ld d, $80
	call CopyTilesLong
	ld a, $23
	ld bc, UncompressedMapLoadedAt23_3
	ld hl, $9800
	call Func_00_3b51_JP
	ld a, $e4
	ldh [rBGP], a
	ld hl, rLCDC
	set 7, [hl]
	ld a, $00
	call PlayMusic
.l6ce1_jp:
	ld b, $00
	call WaitForScanline
	call UpdateSound
	jr .l6ce1_jp

Func_23_6ceb_JP:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ld [hDemoActive], a
	ld [hTimeAttack], a
	ld [hFFF9], a
	ld [hShopNoSkip], a
	ld a, $ff
	ld [wDEA1], a
	ld bc, Data_23_4001_JP
	ld hl, $8800
	ld d, $80
	call CopyTilesLong
	ld bc, Data_23_4801_JP
	ld hl, $9000
	ld d, $80
	call CopyTilesLong
	call ClearTilemaps
	ld hl, wC000
	ld d, $14
	call ClearMemory8
	ld a, $23
	ld bc, UncompressedMapLoadedAt23
	ld hl, $9800
	call Func_00_3b51_JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $23
	ld bc, UncompressedMapLoadedAt23_2
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $23
	ld hl, Data_23_5805_JP
	call Func_00_3b9d_JP
	call SetSgbTitle
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call Func_00_37ea_JP
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call PlayMusic
.l6d6d_jp:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call Func_23_6e32_JP
	call UpdateSound
	call PlayQueuedSfx
	ld b, $90
	call WaitForScanline
	call hFF80
	ld hl, wDE9E
	inc [hl]
	ld a, [hl]
	and a, $3f
	jr nz, .l6d9b_jp
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr z, .l6dba_jp
.l6d9b_jp:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l6d6d_jp
	call Func_00_3800_JP
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
	call SilenceSound
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	jp UnusedLcdOff
.l6dba_jp:
	call SilenceSound
	call Func_00_3800_JP
	ld hl, rLCDC
	res 1, [hl]
	set 2, [hl]
	call UnusedLcdOff
	ld a, $04
	ld [hFFAA], a
	xor a, a
	ld [hFFAB], a
	ld [hFFB3], a
	ld [hFFA9], a
	ld [hFFAD], a
	ld [hDemoButtons], a
	dec a
	ld [hCheckpointLevel], a
	ld [hDemoActive], a
	ld hl, hShopNoSkip
	ld a, [hl]
	and a, $03
	inc [hl]
	ld e, a
	ld hl, Data_23_6e26_JP
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl]
	ld [hFFA6], a
	ld a, e
	sla a
	ld hl, Data_23_6e2a_JP
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld hl, hFFE1_JP
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld a, $01
	ld [hDemoFrames], a
	xor a, a
	ld [hFFAC], a
	xor a, a
	ld [wDE9E], a
	ld [wGfxPhase], a
	call FarPlayLevel
	jp Func_23_6ceb_JP

Data_23_6e26_JP:
	db $0e, $17, $23, $02

Data_23_6e2a_JP:
	db $70, $14, $71, $34, $73, $61, $74, $05

Func_23_6e32_JP:
	ld a, [wDEA2]
	and a, a
	ret z
	swap a
	cp a, $01
	jr z, .l6e4f_jp
	res 0, a
	and a, a
	ret z
	ld b, a
	ld hl, wD100_JP
	ld a, [hShopNoSkip]
	ld l, a
	inc a
	ld [hShopNoSkip], a
	ld [hl], b
	ret
.l6e4f_jp:
	ld hl, wD100_JP
	ld bc, Data_23_6e86_JP
	call Func_23_6e61_JP
	ld bc, Data_23_6e8c_JP
	call Func_23_6e61_JP
	ld bc, Data_23_6e92_JP

Func_23_6e61_JP:
	ld a, [bc]
	inc bc
	ld d, a
	ld e, a
	ld a, [hShopNoSkip]
	sub a, d
	ld l, a
.l6e6a_jp:
	ld a, [bc]
	inc bc
	cp a, [hl]
	jr nz, .l6e70_jp
	dec e
.l6e70_jp:
	inc l
	dec d
	jr nz, .l6e6a_jp
	ld a, e
	and a, a
	ret nz
	ld a, [bc]
	ld b, a
	ld a, [hFFF9]
	or a, b
	ld [hFFF9], a
	ld a, $04
	ld [wSfxRequest1], a
	ret

Data_23_6e86_JP:
	baserom $0006

Data_23_6e8c_JP:
	baserom $0006

Data_23_6e92_JP:
	baserom_rest
ENDC
