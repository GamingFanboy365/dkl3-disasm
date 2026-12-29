; Macros for data tables. Constants are in include/constants/.

; ---------------------------------------------------------------------------
; Level objects (bank $10)
; ---------------------------------------------------------------------------
; Object in a group record (8 bytes). x and y are pixels inside the 32x32 block, in
; steps of 2; y = 0 uses the tileset's entry in TilesetObjectYOffsets. Up to 6
; parameters follow (see include/constants/objects.inc); missing ones are 0.
MACRO object ; object, x, y, parameters
	db \1, ((\2) / 2) << 4 | (\3) / 2
	SHIFT 3
	REPT 6
		IF _NARG > 0
			db \1
			SHIFT
		ELSE
			db 0
		ENDC
	ENDR
ENDM

; Group of 1-6 collectibles (bananas, or stars in a star stage), 8 bytes
MACRO collectibles ; x, y, x, y, ...
	db 0, _NARG / 2
	DEF _left = 6 - _NARG / 2
	REPT _NARG / 2
		db ((\1) / 2) << 4 | (\2) / 2
		SHIFT 2
	ENDR
	ds _left, 0
ENDM

; A map block with bit 7 set holds an index into the tileset's object layout: the
; metatile to draw there and the group record that spawns with it.
MACRO map_object ; metatile, group set (LevelSpriteSetPointers index), group
	db \1, \2, \3
ENDM

; ---------------------------------------------------------------------------
; Collision (bank $10): 4 bytes per metatile, a (shape, flags) pair for the left and
; the right 16 pixels. The floor is at height + SlopeHeightTables[slope][x] pixels
; above the bottom of the block; ceilings are measured down from the top.
; ---------------------------------------------------------------------------
DEF OPEN       EQU -1 ; no floor or ceiling
DEF FLAT       EQU 0
DEF SLOPE_1_4  EQU 1 ; rise / run
DEF SLOPE_1_2  EQU 2
DEF SLOPE_1_1  EQU 3
DEF SLOPE_3_2  EQU 4
DEF SLOPE_2_1  EQU 5
DEF SLOPE_4_1  EQU 6
DEF WALL       EQU 7

DEF COL_MIRROR   EQU $01 ; slope falls to the right
DEF COL_CEILING  EQU $02 ; solid from below instead of above
DEF COL_ONE_WAY  EQU $04 ; can be passed from below
DEF COL_ROPE_H   EQU $08 ; horizontal rope
DEF COL_ROPE_V   EQU $10 ; vertical rope
DEF COL_STICKY   EQU $20 ; not used by any tileset
DEF COL_HAZARD   EQU $40
DEF COL_ROPE_TOP EQU $80 ; not used by any tileset

MACRO collision ; slope, height, flags (left half), slope, height, flags (right half)
	REPT 2
		IF (\1) < 0
			db 0, \3
		ELSE
			db (\1) << 5 | ((\2) / 4 + 16), \3
		ENDC
		SHIFT 3
	ENDR
ENDM

; ---------------------------------------------------------------------------
; Object definitions and hitboxes (bank $1f)
; ---------------------------------------------------------------------------
MACRO object_def ; sprite tile units, init type, first update type
	db \1, \2, \3, 0
ENDM

; Each extent n reaches 2n+1 pixels from the object position (2n+1 up or left).
MACRO hitbox ; left, right, up, down
	db (\1) << 4 | (\2), (\3) << 4 | (\4)
ENDM

; ---------------------------------------------------------------------------
; Colours: RGB555, little-endian, 5 bits per component
; ---------------------------------------------------------------------------
MACRO rgb ; r, g, b, r, g, b, ...
	REPT _NARG / 3
		dw (\1) | (\2) << 5 | (\3) << 10
		SHIFT 3
	ENDR
ENDM

; ---------------------------------------------------------------------------
; Super Game Boy packets (bank $04): a length byte, then the packet without its
; zero padding. The low 3 bits of the first packet byte are the packet count (1).
; ---------------------------------------------------------------------------
DEF SGB_PAL01    EQU $00 << 3
DEF SGB_PAL23    EQU $01 << 3
DEF SGB_ATTR_BLK EQU $04 << 3
DEF SGB_ATTR_DIV EQU $06 << 3
DEF SGB_ICON_EN  EQU $0e << 3
DEF SGB_DATA_SND EQU $0f << 3
DEF SGB_MLT_REQ  EQU $11 << 3
DEF SGB_CHR_TRN  EQU $13 << 3
DEF SGB_PCT_TRN  EQU $14 << 3
DEF SGB_MASK_EN  EQU $17 << 3
DEF SGB_PAL_PRI  EQU $19 << 3

MACRO sgb_packet ; command, parameters
	db _NARG, (\1) | 1
	SHIFT
	REPT _NARG
		db \1
		SHIFT
	ENDR
ENDM

MACRO sgb_data_snd ; SNES bank, address, bytes
	db _NARG + 3, SGB_DATA_SND | 1, LOW(\2), HIGH(\2), \1, _NARG - 2
	SHIFT 2
	REPT _NARG
		db \1
		SHIFT
	ENDR
ENDM

; Followed by 7 colours: the shared colour 0, then colours 1-3 of both palettes
MACRO sgb_palettes ; SGB_PAL01 or SGB_PAL23
	db 15, (\1) | 1
ENDM

; ---------------------------------------------------------------------------
; Demo recordings (bank $14) and title screen codes
; ---------------------------------------------------------------------------
DEF PAD_NONE   EQU $00
DEF PAD_A      EQU $01
DEF PAD_B      EQU $02
DEF PAD_SELECT EQU $04
DEF PAD_START  EQU $08
DEF PAD_RIGHT  EQU $10
DEF PAD_LEFT   EQU $20
DEF PAD_UP     EQU $40
DEF PAD_DOWN   EQU $80

MACRO demo_input ; held buttons, frames
	db \1, \2
ENDM

; The title screen logs d-pad presses as the high nibble of the joypad byte; Right
; submits the code. A match sets the given flags.
MACRO title_code ; flags, PAD_x, PAD_x, ...
	DEF _flags = \1
	SHIFT
	db _NARG
	REPT _NARG
		db (\1) >> 4
		SHIFT
	ENDR
	db _flags
ENDM

; ---------------------------------------------------------------------------
; Credits (bank $05)
; ---------------------------------------------------------------------------
MACRO credits_line ; column, text, delay
	db \1, \2, $ff, \3
ENDM
MACRO credits_actor ; delay; pause and bring on the next actor
	db $fe, \1
ENDM
MACRO credits_end
	db $ff
ENDM

; ---------------------------------------------------------------------------
; Game Boy Color attribute maps: one digit per tile, the palette number 0-7
; ---------------------------------------------------------------------------
NEWCHARMAP attributes
	CHARMAP "0", 0
	CHARMAP "1", 1
	CHARMAP "2", 2
	CHARMAP "3", 3
	CHARMAP "4", 4
	CHARMAP "5", 5
	CHARMAP "6", 6
	CHARMAP "7", 7
SETCHARMAP main

MACRO attr_row ; "digits"
	PUSHC attributes
	db \1
	POPC
ENDM
