IF _JP

SECTION "Bank 24", ROMX[$4000], BANK[$24]

; bank number byte
BankNumber24:
	db BANK(@)

; 128 2bpp tiles
LogoTiles1:
	asset "LogoTiles1"

; 128 2bpp tiles
LogoTiles2:
	asset "LogoTiles2"

; 32x32 tile map with size bytes
LogoTilemap:
	asset "LogoTilemap"

; 32x32 attribute map with size bytes
LogoAttributeMap:
	db 32, 32 ; width, height
	attr_row "33333333333333333333000000000000"
	attr_row "33333333333334333333000000000000"
	attr_row "33333331111124333333000000000000"
	attr_row "33333332000014333333000000000000"
	attr_row "33333332111124333333000000000000"
	attr_row "33333330000024333333000000000000"
	attr_row "33333332000024333333000000000000"
	attr_row "33333332222224333333000000000000"
	attr_row "33333332222224333333000000000000"
	attr_row "33333330000004333333000000000000"
	attr_row "66666444444444466666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666677777777766666000000000000"
	attr_row "66666677777777766666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666444444444466666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "66666677777777766666000000000000"
	attr_row "66666677777777766666000000000000"
	attr_row "66666666666666666666000000000000"
	attr_row "00000000000000000000000000000000"
	attr_row "00000000000000000000000000000000"
	attr_row "00000000000000000000000000000000"
	attr_row "00000000000000000000000000000000"
	attr_row "00000000000000000000000000000000"
	attr_row "00000000000000000000000000000000"

; 8 BG palettes
LogoPalettes:
	rgb  0, 0, 6,   6, 3,20,  15,15, 0,  31,28, 0
	rgb  0, 0, 6,   6, 3,20,  15,15, 0,  31,31,31
	rgb  0, 0, 6,   6, 3,20,  15,15, 0,  31,23, 0
	rgb  0, 0, 0,  31,23, 0,  31,28, 0,  31,31,31
	rgb  0, 0, 0,  15,15, 0,  31,23, 0,  31,31,31
	rgb  0, 0, 6,   6, 3,20,  15,15, 0,  31,23, 0
	rgb  0, 0, 0,   6, 3,20,  31,31,31,  31,31,31
	rgb  0, 0, 0,  31, 0, 0,  31,16,16,  31,31,31

; colour Rareware logo and copyright for $b4 frames (US 05:6123)
ShowLogoScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ld [wLevelProperties], a
	ld a, $24
	ld bc, LogoTilemap
	ld hl, $9800
	call CopyAttributeMap
	ld bc, LogoTiles1
	ld hl, $8800
	ld d, $80
	call CopyTilesLong
	ld bc, LogoTiles2
	ld hl, $9000
	ld d, $80
	call CopyTilesLong
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $24
	ld bc, LogoAttributeMap
	ld hl, $9800
	call CopyAttributeMap
	xor a, a
	ldh [rVBK], a
	ld a, $24
	ld hl, LogoPalettes
	call SetBGPalettePointer
	call SetSgbScreen3
	call BlankPalettes
	call EnableLCD_BlankOBJPalettes
	ld a, $b4
	ld [wTemp], a
	ld a, $00
	call PlayMusic
.l58a5_jp:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call UpdateSound
	ld a, [wTemp]
	dec a
	ld [wTemp], a
	jr nz, .l58a5_jp
	call SilenceSound
	call BlankPalettesGBC
	jp WaitAndDisableLCD

; zero fill
Bank24Padding:
	ds 10046, $00
ENDC
