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
	asset "LogoAttributeMap"

; 8 BG palettes
LogoPalettes:
	db $00, $18, $66, $50, $ef, $01, $9f, $03, $00, $18, $66, $50, $ef, $01, $ff
	db $7f, $00, $18, $66, $50, $ef, $01, $ff
	db $02, $00, $00, $ff, $02, $9f, $03, $ff, $7f, $00, $00, $ef, $01, $ff, $02, $ff
	db $7f, $00, $18, $66, $50, $ef, $01, $ff
	db $02, $00, $00, $66, $50, $ff
	db $7f, $ff, $7f, $00, $00, $1f, $00, $1f, $42, $ff, $7f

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
	jp UnusedLcdOff

; zero fill
Bank24Padding:
	ds 10046, $00
ENDC
