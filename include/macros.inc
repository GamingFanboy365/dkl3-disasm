; ---------------------------------------------------------------------------
; Raw data still taken from the user's own ROM (never committed).
; Sections sit at fixed addresses, so the file offset follows from @.
; ---------------------------------------------------------------------------
MACRO baserom ; length
	INCBIN BASEROM, BANK(@) * $4000 + (@ & $3fff), \1
ENDM

MACRO baserom_rest ; everything up to the end of the bank
	INCBIN BASEROM, BANK(@) * $4000 + (@ & $3fff), $4000 - (@ & $3fff)
ENDM

; Graphics or a map, packed from its editable file in data/VERSION/ (see docs/editing_assets.md)
MACRO asset ; name
	INCBIN STRCAT(ASSETS, \1, ".bin")
ENDM

; One of the 16 pages of a metatile set: byte n of every 4x4 block, from data/VERSION/metatiles/
MACRO metatile_plane ; name, number of metatiles, byte 0-15
	INCBIN STRCAT(ASSETS, \1, ".bin"), (\2) * (\3), \2
ENDM

; Bytes that belong to nothing: whatever was in the memory of the machine that built the ROM. They differ
; between builds and only matter for a byte-exact copy.
IF !DEF(LEFTOVERS)
DEF LEFTOVERS EQUS "{BASEROM}"
ENDC
MACRO leftover ; length
	INCBIN LEFTOVERS, BANK(@) * $4000 + (@ & $3fff), \1
ENDM

; The game stores most pointers big-endian.
MACRO dwbe ; address
	db HIGH(\1), LOW(\1)
ENDM

MACRO farptr ; label -> bank, high, low
	db BANK(\1), HIGH(\1), LOW(\1)
ENDM

MACRO farptr_le ; label -> low, high, bank
	db LOW(\1), HIGH(\1), BANK(\1)
ENDM

; ---------------------------------------------------------------------------
; Animation scripts. A byte below $80 shows a frame: (frame << 2) | (ticks - 3).
; Anything else is a command. Objects and the player have separate interpreters.
; ---------------------------------------------------------------------------
MACRO frame ; frame, ticks (3-6)
	db (\1) << 2 | ((\2) - 3)
ENDM

; Objects (interpreter in bank 0)
MACRO anim_jump
	db $80, HIGH(\1), LOW(\1)
ENDM
MACRO anim_sprite
	db $81, \1
ENDM
MACRO anim_velocity
	db $82, \1, \2
ENDM
MACRO anim_loop
	db $83, HIGH(\1), LOW(\1)
ENDM
MACRO anim_setloop
	db $84, \1
ENDM
MACRO anim_state
	db $85, \1
ENDM
MACRO anim_flip
	db $90
ENDM
MACRO anim_xvel
	db $91, \1
ENDM
MACRO anim_jumpif
	db $93, \1, HIGH(\2), LOW(\2)
ENDM
MACRO anim_end
	db $95
ENDM
MACRO anim_despawn
	db $96
ENDM
MACRO anim_yvel
	db $97, \1
ENDM
MACRO anim_settimer
	db $98, \1
ENDM
MACRO anim_skipiftimer
	db $99
ENDM
MACRO anim_extralife
	db $9a
ENDM
MACRO anim_wait
	db $9c, \1
ENDM
MACRO anim_nocollide
	db $9e
ENDM
MACRO anim_sfx
	db $9f, \1, \2
ENDM

; Player (interpreter in bank 0)
MACRO panim_jump
	db $80, HIGH(\1), LOW(\1)
ENDM
MACRO panim_sprite
	db $81, \1
ENDM
MACRO panim_velocity
	db $82, \1, \2
ENDM
MACRO panim_loop
	db $83, HIGH(\1), LOW(\1)
ENDM
MACRO panim_setloop
	db $84, \1
ENDM
MACRO panim_state
	db $85, \1
ENDM
MACRO panim_hold
	db $86
ENDM
MACRO panim_waitair
	db $87, \1
ENDM
MACRO panim_ytarget
	db $88, \1
ENDM
MACRO panim_xtarget
	db $89, \1
ENDM
MACRO panim_flip
	db $90
ENDM
MACRO panim_xvel
	db $91, \1
ENDM
MACRO panim_landing
	db $92, \1, \2
ENDM
MACRO panim_jumpif
	db $93, \1, HIGH(\2), LOW(\2)
ENDM
MACRO panim_fastwait
	db $94, \1
ENDM
MACRO panim_end
	db $95
ENDM
MACRO panim_stop
	db $96
ENDM
MACRO panim_yvel
	db $97, \1
ENDM
MACRO panim_flag
	db $9b, \1
ENDM
MACRO panim_wait
	db $9c, \1
ENDM
MACRO panim_jumphold
	db $9d, \1
ENDM

; ---------------------------------------------------------------------------
; Cartridge header ($0104-$014f). The logo comes from the base ROM.
; ---------------------------------------------------------------------------
MACRO cartridge_header
NintendoLogo:
	db $ce, $ed, $66, $66, $cc, $0d, $00, $0b, $03, $73, $00, $83, $00, $0c, $00, $0d
	db $00, $08, $11, $1f, $88, $89, $00, $0e, $dc, $cc, $6e, $e6, $dd, $dd, $d9, $99
	db $bb, $bb, $67, $63, $6e, $0e, $ec, $cc, $dd, $dc, $99, $9f, $bb, $b9, $33, $3e
IF _US
	db "DONKEYKONGLAND " ; title
	db $33 ; CGB flag / last title byte
	db $30, $31 ; new licensee
	db $03 ; SGB flag
	db $03 ; cartridge type
	db $04 ; ROM size
	db $02 ; RAM size
	db $01 ; destination
	db $33 ; old licensee
	db $00 ; mask ROM version
	db $db ; header checksum
	db $f1, $ba ; global checksum
ELIF _REVA
	db "DONKEYKONGLAND " ; title
	db $33 ; CGB flag / last title byte
	db $30, $31 ; new licensee
	db $03 ; SGB flag
	db $03 ; cartridge type
	db $04 ; ROM size
	db $02 ; RAM size
	db $01 ; destination
	db $33 ; old licensee
	db $01 ; mask ROM version
	db $da ; header checksum
	db $3b, $41 ; global checksum
ELIF _PROTO
	db "DONKEYKONGLAND " ; title
	db $33 ; CGB flag / last title byte
	db $ad, $3e ; new licensee
	db $03 ; SGB flag
	db $03 ; cartridge type
	db $04 ; ROM size
	db $02 ; RAM size
	db $01 ; destination
	db $33 ; old licensee
	db $00 ; mask ROM version
	db $51 ; header checksum
	db $c9, $5a ; global checksum
ELIF _JPPROTO
	db "DONKEYKONGLAND " ; title
	db $32 ; CGB flag / last title byte
	db $30, $31 ; new licensee
	db $03 ; SGB flag
	db $03 ; cartridge type
	db $04 ; ROM size
	db $02 ; RAM size
	db $00 ; destination
	db $33 ; old licensee
	db $00 ; mask ROM version
	db $dd ; header checksum
	db $b6, $ac ; global checksum
ELIF _JP
	db "DONKEY KONGAD3J" ; title
	db $c0 ; CGB flag / last title byte
	db $30, $31 ; new licensee
	db $00 ; SGB flag
	db $1b ; cartridge type
	db $05 ; ROM size
	db $02 ; RAM size
	db $00 ; destination
	db $33 ; old licensee
	db $00 ; mask ROM version
	db $56 ; header checksum
	db $83, $98 ; global checksum
ENDC
ENDM

; ---------------------------------------------------------------------------
; Metasprites. Each sprite is a frame count, one sprite_frame per frame, then
; one (Y, X) pair per 8x16 tile, relative to the previous tile.
; ---------------------------------------------------------------------------
MACRO sprite_frame ; number of 8x16 tiles, tile graphics (32-byte aligned)
	db \1
	db BANK(\2) << 3 | HIGH(\2) >> 5, LOW(\2 >> 5)
ENDM
