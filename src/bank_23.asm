IF _JP

SECTION "Bank 23", ROMX[$4000], BANK[$23]

; bank number byte
BankNumber23:
	db BANK(@)

; 128 2bpp tiles
TitleTiles1_GBC:
	asset "TitleTiles1_GBC"

; 128 2bpp tiles
TitleTiles2_GBC:
	asset "TitleTiles2_GBC"

; 32x32 tile map with size bytes
TitleTilemap_GBC:
	asset "TitleTilemap_GBC"

; 32x32 attribute map with size bytes
TitleAttributeMap_GBC:
	asset "TitleAttributeMap_GBC"

; 8 BG palettes
TitlePalettes_GBC:
	db $00, $00, $16, $01, $3f, $02, $3f, $4b, $00, $00, $1f, $14, $3f, $02, $df, $03
	db $00, $00, $a0, $36, $3f, $02, $ff, $7f, $00, $00, $0d, $18, $1f, $70, $df, $71
	db $00, $00, $e0, $48, $3f, $02, $60, $7e, $00, $00, $16, $01, $3f, $02, $60, $7e
	db $00, $00, $16, $01, $3f, $02, $df, $71, $00, $00, $16, $01, $3f, $02, $ff, $7f

; 128 2bpp tiles
LockoutTiles1:
	asset "LockoutTiles1"

; 128 2bpp tiles
LockoutTiles2:
	asset "LockoutTiles2"

; 32x32 tile map with size bytes
LockoutTilemap:
	asset "LockoutTilemap"

; monochrome Game Boy lock-out: "this cartridge is for Game Boy Color only"; loops forever
ShowGBCOnlyScreen:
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
	ld bc, LockoutTiles1
	ld hl, $8800
	ld d, $80
	call CopyTilesLong
	ld bc, LockoutTiles2
	ld hl, $9000
	ld d, $80
	call CopyTilesLong
	ld a, $23
	ld bc, LockoutTilemap
	ld hl, $9800
	call CopyAttributeMap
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

; title screen with cheat input and attract demos (US 05:4052)
TitleScreen_GBC:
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
	ld bc, TitleTiles1_GBC
	ld hl, $8800
	ld d, $80
	call CopyTilesLong
	ld bc, TitleTiles2_GBC
	ld hl, $9000
	ld d, $80
	call CopyTilesLong
	call ClearTilemaps
	ld hl, wC000
	ld d, $14
	call ClearMemory8
	ld a, $23
	ld bc, TitleTilemap_GBC
	ld hl, $9800
	call CopyAttributeMap
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $23
	ld bc, TitleAttributeMap_GBC
	ld hl, $9800
	call CopyAttributeMap
	xor a, a
	ldh [rVBK], a
	ld a, $23
	ld hl, TitlePalettes_GBC
	call SetBGPalettePointer
	call SetSgbTitle
	call BlankPalettes
	ld hl, rLCDC
	set 1, [hl]
	res 2, [hl]
	res 5, [hl]
	call EnableLCD_BlankOBJPalettes
	ld a, $1a
	ld [wTemp], a
	ld a, $02
	call PlayMusic
.l6d6d_jp:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call RecordTitleInput_JP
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
	call BlankPalettesGBC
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
	call BlankPalettesGBC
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
	ld hl, TitleDemoLevels_JP
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl]
	ld [hFFA6], a
	ld a, e
	sla a
	ld hl, TitleDemoInputs_JP
	add a, l
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	ld hl, hDemoInputPtr_JP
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
	jp TitleScreen_GBC

; 4 level ids: Jetty Jitters, Rickety Rapids, Whiplash Dash, Deep Reef Grief
TitleDemoLevels_JP:
	db $0e, $17, $23, $02

; 4 big-endian pointers into bank $14: 7014 7134 7361 7405
TitleDemoInputs_JP:
	db $70, $14, $71, $34, $73, $61, $74, $05

; logs d-pad presses to $D100; compares the cheat codes when Right is pressed
RecordTitleInput_JP:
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
	ld hl, wTitleInputLog
	ld a, [hShopNoSkip]
	ld l, a
	inc a
	ld [hShopNoSkip], a
	ld [hl], b
	ret
.l6e4f_jp:
	ld hl, wTitleInputLog
	ld bc, CheatCode_CardGame
	call CheckCheatCode_JP
	ld bc, CheatCode_FiftyLives
	call CheckCheatCode_JP
	ld bc, CheatCode_UnlockLevels

; compares the last presses with one code; on a match sets its flag and plays a sound
CheckCheatCode_JP:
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

; count, presses, flag
CheatCode_CardGame:
	baserom $0006

; count, presses, flag
CheatCode_FiftyLives:
	baserom $0006

; count, presses, flag
CheatCode_UnlockLevels:
	baserom $0008

; 08 04 08 02 04 08 02 05, also after the US codes; unread
UnusedCheatBytes:
	baserom $0008

; zero fill
Bank23Padding:
	ds 4446, $00
ENDC
