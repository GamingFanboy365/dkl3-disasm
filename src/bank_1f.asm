SECTION "Bank 1f", ROMX[$4000], BANK[$1f]
IF _ENGLISH

; bank number byte ($1f)
BankNumber1f:
	db BANK(@)

; 88 entries x 4 bytes, object types $00-$57: VRAM allocation class passed to 00:26a0 (0,1,2,4), index into the routine table 03:4001 (3-byte pointers), initial value copied to object fields +$1e/+$1f, 
ObjectDefinitions:
	baserom $0160

; unreferenced filler that aligns the slope tables to $4200; random bytes that differ in every build
Bank1fPageAlignGarbage:
	baserom $009f

; 8 rows x 16 bytes: surface height per pixel column of a sloped tile. Row = collision byte bits 5-7, column = X&15 (mirrored when flag bit 0 is set) (00:2c8f, 00:2cdd)
SlopeHeightTables:
	baserom $0080

; 64 pairs (cos, sin), amplitude 255, covering 0 to 90 degrees; no code reads it
UnusedCosSinTable:
	baserom $0080

; 12 bytes, one per level tileset, stored in hFFE0: Y offset within the metatile for objects whose layout byte has no Y offset of its own (00:30be, 00:23b2)
TilesetObjectYOffsets:
	baserom $000c

; uncompressed 2bpp; 8 tiles, 4 frames of a 2-tile water surface wave; no code reads them
UnusedAnimTiles_Waves:
	asset "UnusedAnimTiles_Waves"

; uncompressed 2bpp; 10 tiles: a 2-tile bubble or ripple that grows and breaks up (4 frames) plus 2 blank tiles; no code reads them
UnusedAnimTiles_Ripple:
	asset "UnusedAnimTiles_Ripple"

; uncompressed 2bpp; 7 tiles; 4-tile window sliding by 1 tile per frame, copied to $95e0 in tileset 7 levels when bit 3 of the doubled frame counter is set (05:4740)
WaterfallAnimTilesA:
	asset "WaterfallAnimTilesA"

; uncompressed 2bpp; 7 tiles, the alternate set for the same $95e0 tiles (05:4747)
WaterfallAnimTilesB:
	asset "WaterfallAnimTilesB"

; uncompressed 2bpp; 4 frames x 1 tile of a horizontally moving strip, copied to $9320 in tileset 9 levels; direction and activity follow $DF9C (05:4716)
JungleRopeAnimTiles:
	asset "JungleRopeAnimTiles"

; uncompressed 2bpp; 2 frames x 4 tiles for $8d70; only 05:476b points here and that handler (05:4755, index 0) can never run because 05:46dc returns when the index is 0
UnusedAnimTiles_8D70:
	asset "UnusedAnimTiles_8D70"

; uncompressed 2bpp; 8 tiles, 4 two-tile frames of a flickering flame or light; no code reads them
UnusedAnimTiles_Flicker:
	asset "UnusedAnimTiles_Flicker"

; uncompressed 2bpp; 10 tiles of white specks on black, last 2 blank; no code reads them
UnusedAnimTiles_Twinkle:
	asset "UnusedAnimTiles_Twinkle"

; uncompressed 2bpp; 2 frames x 3 tiles, world maps 3, 4 and 5 (05:66e9)
MapAnimTiles_SharedD:
	asset "MapAnimTiles_SharedD"

; uncompressed 2bpp; digits 0-9, 2 tiles each (8x16 OBJ order), for banana, bonus timer and coin counters (00:1ca4, 02:73dc, 05:4502, 05:4873)
HudDigits8x16:
	asset "HudDigits8x16"

; uncompressed 2bpp; 2 tiles, heart-shaped life icon drawn once per life in the window, copied to $8e60 (00:1d9a)
HudLifeIconTiles:
	asset "HudLifeIconTiles"

; uncompressed 2bpp; 4 frames of 8x16, copied to $8780 when a stage loads (00:31cb)
BananaTiles:
	asset "BananaTiles"

; 8 frames, 4 game frames each: tile number (even) with bit 0 = X flip
CollectibleSpinFrames:
	baserom $0008

; uncompressed 2bpp; 4 tile pairs (8x16), replace the banana tiles at $8780 in Collect the Stars stages (00:31bb)
BonusStarTiles:
	asset "BonusStarTiles"

; uncompressed 2bpp; 7 icons x 4 tiles (16x16), indexed by character $DF00 (0-6: Kiddy, Dixie, Ellie, Squawks, Enguarde, Squitter, and the unused Rattly), copied to $8e20 (05:46af)
HudCharacterIconTiles:
	asset "HudCharacterIconTiles"
ELIF _JPPROTO

; identical to US; bank number byte ($1f)
BankNumber1f:
	db BANK(@)

; identical to US; 88 entries x 4 bytes, object types $00-$57: VRAM allocation class passed to 00:26a0 (0,1,2,4), index into the routine table 03:4001 (3-byte pointers), initial value copied to object f
ObjectDefinitions:
	db $00, $00, $00, $00, $02, $00, $00, $00, $02, $01, $01, $00, $02, $02, $02, $00
	db $02, $03, $03, $00, $02, $04, $04, $00, $02, $05, $05, $00, $02, $06, $06, $00
	db $02, $07, $07, $00, $01, $08, $08, $00, $02, $09, $09, $00, $02, $0a, $0a, $00
	db $02, $0b, $0b, $00, $02, $0c, $0c, $00, $02, $0d, $0d, $00, $02, $0e, $0e, $00
	db $02, $0f, $0f, $00, $02, $0f, $0f, $00, $02, $0f, $0f, $00, $02, $12, $12, $00
	db $02, $13, $13, $00, $01, $14, $14, $00, $01, $15, $15, $00, $01, $16, $16, $00
	db $02, $17, $17, $00, $02, $18, $18, $00, $02, $19, $19, $00, $02, $1a, $1a, $00
	db $02, $1b, $1b, $00, $02, $1c, $1c, $00, $01, $1d, $1d, $00, $01, $1e, $1e, $00
	db $02, $1f, $1f, $00, $02, $20, $20, $00, $02, $21, $21, $00, $02, $22, $22, $00
	db $01, $23, $23, $00, $02, $24, $24, $00, $01, $25, $25, $00, $02, $14, $14, $00
	db $02, $27, $27, $00, $02, $28, $28, $00, $01, $29, $29, $00, $02, $2a, $2a, $00
	db $02, $2b, $2b, $00, $02, $2c, $2c, $00, $01, $2d, $2d, $00, $02, $2e, $2e, $00
	db $01, $2f, $2f, $00, $02, $30, $30, $00, $02, $31, $31, $00, $02, $32, $32, $00
	db $01, $33, $33, $00, $02, $34, $34, $00, $02, $35, $35, $00, $02, $36, $36, $00
	db $01, $37, $37, $00, $02, $38, $38, $00, $02, $39, $39, $00, $02, $3a, $3a, $00
	db $04, $3b, $3b, $00, $02, $3c, $3c, $00, $01, $3d, $3d, $00, $02, $3e, $3e, $00
	db $02, $3f, $3f, $00, $02, $40, $40, $00, $02, $41, $41, $00, $01, $42, $42, $00
	db $01, $43, $43, $00, $01, $44, $44, $00, $01, $45, $45, $00, $02, $46, $46, $00
	db $02, $47, $47, $00, $02, $48, $48, $00, $02, $49, $49, $00, $04, $4a, $4a, $00
	db $01, $4b, $4b, $00, $04, $4c, $4c, $00, $02, $4d, $4d, $00, $02, $4e, $4e, $00
	db $04, $4f, $4f, $00, $02, $50, $50, $00, $04, $51, $51, $00, $02, $52, $52, $00
	db $04, $53, $53, $00, $01, $54, $54, $00, $04, $55, $55, $00, $01, $56, $56, $00

; unreferenced filler that aligns the slope tables to $4200; random bytes that differ in every build
Bank1fPageAlign:
	db $77, $66, $7f, $7c, $7f, $66, $77, $66, $77, $66, $33, $00, $3c, $3c, $7e, $66
	db $76, $60, $3f, $3c, $3f, $06, $77, $66, $3e, $3c, $1e, $00, $7e, $7e, $7f, $7e
	db $3f, $18, $1c, $18, $1c, $18, $1c, $18, $1c, $18, $0c, $00, $66, $66, $77, $66
	db $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $1e, $00, $66, $66, $77, $66
	db $77, $66, $77, $66, $3e, $3c, $3e, $3c, $1c, $18, $08, $00, $c6, $c6, $e7, $c6
	db $e7, $c6, $ff, $d6, $ff, $fe, $ff, $ee, $ef, $c6, $67, $00, $66, $66, $77, $66
	db $7f, $66, $3f, $3c, $7e, $7e, $7f, $66, $77, $66, $33, $00, $66, $66, $77, $66
	db $3f, $3c, $3e, $3c, $1e, $18, $1c, $18, $1c, $18, $0c, $00, $7e, $7e, $7f, $7e
	db $3f, $0c, $1e, $18, $3c, $30, $7e, $7e, $7f, $7e, $3f, $00, $3c, $3c, $7e, $66
	db $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $3e, $00, $18, $18, $3c

; identical to US; 8 rows x 16 bytes: surface height per pixel column of a sloped tile. Row = collision byte bits 5-7, column = X&15 (mirrored when flag bit 0 is set) (00:2c8f, 00:2cdd)
SlopeHeightTables:
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	db $01, $01, $01, $01, $02, $02, $02, $02, $03, $03, $03, $03, $04, $04, $04, $04
	db $01, $01, $02, $02, $03, $03, $04, $04, $05, $05, $06, $06, $07, $07, $08, $08
	db $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e, $0f, $10
	db $02, $03, $05, $06, $08, $09, $0b, $0c, $0e, $0f, $11, $12, $14, $15, $17, $18
	db $02, $04, $06, $08, $0a, $0c, $0e, $10, $12, $14, $16, $18, $1a, $1c, $1e, $20
	db $04, $08, $0c, $10, $14, $18, $1c, $20, $24, $28, $2c, $30, $34, $38, $3c, $40
	db $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20

; identical to US; 64 pairs (cos, sin), amplitude 255, covering 0 to 90 degrees; no code reads it
UnusedCosSinTable:
	db $ff, $00, $fe, $06, $fe, $0c, $fe, $12, $fd, $18, $fd, $1f, $fc, $25, $fb, $2b
	db $fa, $31, $f8, $37, $f7, $3d, $f5, $44, $f4, $4a, $f2, $4f, $f0, $55, $ed, $5b
	db $eb, $61, $e9, $67, $e6, $6d, $e3, $72, $e0, $78, $dd, $7d, $da, $83, $d7, $88
	db $d4, $8d, $d0, $92, $cc, $97, $c9, $9c, $c5, $a1, $c1, $a6, $bc, $ab, $b8, $af
	db $b4, $b4, $af, $b8, $ab, $bc, $a6, $c1, $a1, $c5, $9c, $c9, $97, $cc, $92, $d0
	db $8d, $d4, $88, $d7, $83, $da, $7d, $dd, $78, $e0, $72, $e3, $6d, $e6, $67, $e9
	db $61, $eb, $5b, $ed, $55, $f0, $4f, $f2, $4a, $f4, $44, $f5, $3d, $f7, $37, $f8
	db $31, $fa, $2b, $fb, $25, $fc, $1f, $fd, $18, $fd, $12, $fe, $0c, $fe, $06, $fe

; identical to US; 12 bytes, one per level tileset, stored in hFFE0: Y offset within the metatile for objects whose layout byte has no Y offset of its own (00:30be, 00:23b2)
TilesetObjectYOffsets:
	db $00, $0c, $0c, $12, $0c, $12, $0c, $0c, $0c, $0c, $00, $18

; identical to US; uncompressed 2bpp; 8 tiles, 4 frames of a 2-tile water surface wave; no code reads them
UnusedAnimTiles_Waves:
	db $ff, $ff, $ff, $ff, $ff, $ff, $c3, $c3, $78, $78, $ff, $0f, $ff, $e0, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $c3, $c3, $78, $78, $ff, $0f, $ff, $e0, $ff, $ff
	db $ff, $ff, $ff, $ff, $f8, $f8, $e6, $e6, $1f, $11, $ff, $cc, $ff, $3e, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $79, $79, $00, $00, $ff, $f3, $ff, $0c, $ff, $ff
	db $ff, $ff, $fe, $fe, $f9, $f9, $67, $64, $0f, $0b, $ff, $e7, $ff, $1f, $ff, $ff
	db $ff, $ff, $1f, $1f, $cf, $cf, $ce, $4e, $c1, $41, $ff, $79, $ff, $84, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $9e, $9e, $01, $01, $ff, $3c, $ff, $c3, $ff, $ff
	db $ff, $ff, $ff, $ff, $8f, $8f, $67, $67, $f0, $10, $ff, $cf, $ff, $e0, $ff, $ff

; identical to US; uncompressed 2bpp; 10 tiles: a 2-tile bubble or ripple that grows and breaks up (4 frames) plus 2 blank tiles; no code reads them
UnusedAnimTiles_Ripple:
	db $00, $ff, $00, $ff, $07, $f8, $38, $c7, $50, $af, $34, $cf, $0f, $f0, $01, $ff
	db $00, $ff, $00, $ff, $e0, $1f, $dc, $e3, $6b, $f5, $0d, $f3, $f6, $0f, $f8, $ff
	db $03, $fc, $0c, $f3, $12, $ef, $20, $df, $68, $9f, $36, $cf, $1f, $e0, $01, $ff
	db $c0, $3f, $30, $cf, $e8, $f7, $34, $fb, $06, $f9, $0d, $f3, $fe, $07, $f8, $ff
	db $24, $db, $08, $f7, $02, $ff, $a0, $5f, $48, $bf, $76, $8f, $9c, $63, $43, $bc
	db $a4, $5b, $10, $ef, $e7, $f8, $32, $fd, $02, $fd, $05, $fb, $3e, $c1, $fa, $3d
	db $40, $bf, $00, $ff, $06, $fb, $40, $ff, $01, $fe, $00, $ff, $00, $ff, $22, $df
	db $50, $ef, $00, $ff
	db $00, $ff, $01, $fe, $04, $ff, $20, $ff, $00, $ff, $04, $fb, $00, $ff, $00, $ff
	db $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
	db $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff

; identical to US; uncompressed 2bpp; 7 tiles; 4-tile window sliding by 1 tile per frame, copied to $95e0 in tileset 7 levels when bit 3 of the doubled frame counter is set (05:4740)
WaterfallAnimTilesA:
	db $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7
	db $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef, $da, $af, $de, $ab, $de, $ab, $fe, $ab
	db $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad, $7a, $ad, $3a, $ed, $ba, $6d, $b8, $6f
	db $b8, $6f, $3a, $ef, $6a, $bf, $ee, $bb, $ee, $bb, $ce, $bb, $ce, $bb, $de, $ab
	db $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7
	db $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef, $da, $af, $de, $ab, $de, $ab, $fe, $ab
	db $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad, $7a, $ad, $3a, $ed, $ba, $6d, $b8, $6f

; identical to US; uncompressed 2bpp; 7 tiles, the alternate set for the same $95e0 tiles (05:4747)
WaterfallAnimTilesB:
	db $ee, $bb, $ce, $bb, $ce, $bb, $de, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab
	db $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7, $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef
	db $da, $af, $de, $ab, $de, $ab, $fe, $ab, $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad
	db $7a, $ad, $3a, $ed, $ba, $6d, $b8, $6f, $b8, $6f, $3a, $ef, $6a, $bf, $ee, $bb
	db $ee, $bb, $ce, $bb, $ce, $bb, $de, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab
	db $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7, $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef
	db $da, $af, $de, $ab, $de, $ab, $fe, $ab, $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad

; identical to US; uncompressed 2bpp; 4 frames x 1 tile of a horizontally moving strip, copied to $9320 in tileset 9 levels; direction and activity follow $DF9C (05:4716)
JungleRopeAnimTiles:
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $aa, $44, $77, $00, $66, $00
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $55, $22, $bb, $00, $33, $00
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $aa, $11, $dd, $00, $99, $00
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $55, $88, $ee, $00, $cc, $00

; identical to US; uncompressed 2bpp; 2 frames x 4 tiles for $8d70; only 05:476b points here and that handler (05:4755, index 0) can never run because 05:46dc returns when the index is 0
UnusedAnimTiles_8D70:
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $43, $ff, $ff, $ff, $0e, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $be, $ff, $ff, $ff, $f3, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $cf, $ff, $ff, $ff, $5c, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $67, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $a1, $ff, $ff, $ff, $1d, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $df, $ff, $ff, $ff, $e6, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $67, $ff, $ff, $ff, $b8, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $b3, $ff, $ff, $ff, $ff, $ff

; identical to US; uncompressed 2bpp; 8 tiles, 4 two-tile frames of a flickering flame or light; no code reads them
UnusedAnimTiles_Flicker:
	db $ff, $ff, $cf, $ff, $ef, $f7, $f7, $ff, $eb, $f7, $d5, $eb, $8b, $fd, $fc, $bf
	db $7e, $bf, $b7, $6e, $7d, $be, $bc, $ff, $6f, $fd, $c9, $37, $a7, $db, $c7, $ff
	db $ff, $ff, $fb, $ff, $f3, $ff, $ef, $f7, $cf, $f7, $b1, $df, $b7, $db, $3e, $f9
	db $ed, $7e, $e7, $7e, $ff, $76, $76, $ff, $3d, $ff, $df, $b9, $d5, $fb, $9b, $e7
	db $ff, $ff, $ef, $ff, $ff, $ef, $f3, $ef, $8b, $f7, $fd, $db, $d9, $ef, $eb, $fd
	db $ff, $dd, $bd, $df, $3f, $fd, $f9, $7f, $79, $ff, $53, $bf, $ef, $97, $df, $e7
	db $ff, $ff, $df, $ff, $ff, $df, $df, $ff, $df, $e7, $8f, $f3, $bb, $fd, $af, $7d
	db $fe, $7d, $bc, $ff, $1c, $ff, $5e, $bd, $fb, $9d, $dd, $fb, $c7, $fb, $db, $e7

; identical to US; uncompressed 2bpp; 10 tiles of white specks on black, last 2 blank; no code reads them
UnusedAnimTiles_Twinkle:
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $fe, $fe, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $bf, $bf, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $f7, $f7, $ff, $ff, $ff, $ff, $ff, $ff, $fb, $fb, $ff, $ff
	db $ff, $ff, $ff, $ff, $6f, $6f, $ff, $ff, $ff, $ff, $bf, $bf, $ff, $ff, $ff, $ff
	db $ff, $ff, $df, $df, $ff, $ff, $ff, $ff, $ff, $ff, $ef, $ef, $ff, $ff, $ff, $ff
	db $ff, $ff, $ef, $ef, $ff, $ff, $fd, $fd, $ff, $ff, $ff, $ff, $df, $df, $ff, $ff
	db $7f, $7f, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $bf, $bf, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $fe, $fe, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff

; identical to US; uncompressed 2bpp; 2 frames x 3 tiles, world maps 3, 4 and 5 (05:66e9); unused here, the map animation code was removed
MapAnimTiles_SharedD:
	db $86, $fb, $7a, $91, $fc, $f3, $7f, $d7, $e7, $de, $e7, $de, $ef, $1e, $cf, $3a
	db $e7, $fe, $1f, $ee, $bf, $18, $7e, $98, $9e, $79, $18, $e7, $00, $ff, $33, $ff
	db $fe, $19, $fe, $7d, $7f, $a8, $fe, $60, $fa, $c5, $e2, $9d, $c0, $3f, $00, $ff
	db $86, $fb, $7a, $91, $fc, $f3, $79, $f7, $d3, $ff, $67, $de, $af, $5e, $5d, $be
	db $e6, $ff, $19, $ee, $bd, $1a, $7e, $98, $96, $79, $18, $e7, $00, $ff, $33, $ff
	db $f6, $1d, $fe, $75, $6f, $f0, $fe, $60, $ba, $c5, $e2, $9d, $c0, $3f, $00, $ff

; identical to US; uncompressed 2bpp; digits 0-9, 2 tiles each (8x16 OBJ order), for banana, bonus timer and coin counters (00:1ca4, 02:73dc, 05:4502, 05:4873)
HudDigits8x16:
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $ee, $44
	db $ee, $44, $ee, $44, $ee, $44, $ee, $44, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $38, $00, $58, $30, $b8, $70, $f8, $70, $f8, $10, $38, $10, $38, $10
	db $38, $10, $38, $10, $38, $10, $38, $10, $7c, $10, $fe, $7c, $fe, $7c, $fe, $00
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $04, $0e, $04, $0e, $04
	db $12, $0c, $1c, $08, $34, $18, $58, $30, $ae, $70, $fe, $7c, $fe, $7c, $fe, $00
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $04, $0e, $04, $14, $2e
	db $3c, $18, $14, $2e, $0e, $04, $ee, $04, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $e0, $00, $e0, $40, $e0, $40, $e0, $40, $ee, $40, $ee, $44, $ee, $44
	db $fe, $44, $fe, $7c, $fe, $7c, $fe, $04, $0e, $04, $0e, $04, $0e, $04, $0e, $00
	db $00, $00, $fe, $00, $fe, $7c, $fe, $7c, $fe, $40, $e0, $40, $f8, $40, $f4, $78
	db $ea, $1c, $16, $0c, $0e, $04, $ee, $04, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $38, $44, $3c, $fe, $fe, $64, $c6, $60, $e0, $40, $f8, $44, $d8, $7e
	db $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $fe, $00, $fe, $7c, $fe, $7c, $f8, $0e, $1c, $08, $0c, $18, $10, $3c
	db $38, $10, $18, $30, $20, $78, $70, $20, $30, $60, $40, $f0, $e0, $40, $c0, $20
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $54, $ee
	db $7c, $38, $54, $ee, $ee, $44, $ee, $44, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $d6, $6c
	db $fe, $7c, $36, $fc, $3e, $44, $0e, $04, $c6, $0c, $fe, $4c, $78, $fe, $38, $44

; identical to US; uncompressed 2bpp; 2 tiles, heart-shaped life icon drawn once per life in the window, copied to $8e60 (00:1d9a)
HudLifeIconTiles:
	db $00, $00, $00, $00, $00, $00, $6c, $00, $92, $6c, $28, $fe, $50, $fe, $40, $fe
	db $40, $fe, $82, $7c, $82, $7c, $44, $38, $44, $38, $28, $10, $10, $00, $00, $00

; identical to US; uncompressed 2bpp; 4 frames of 8x16, copied to $8780 when a stage loads (00:31cb)
BananaTiles:
	db $10, $00, $10, $20, $20, $18, $38, $50, $58, $30, $70, $38, $58, $3c, $5c, $38
	db $2c, $5e, $36, $0c, $1a, $24, $04, $18, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $10, $20, $30, $40, $70, $20, $70, $a0, $f0, $60, $b0, $68, $b8, $70
	db $54, $b8, $2d, $5e, $1a, $25, $04, $0a, $00, $00, $00, $00, $00, $00, $00, $00
	db $30, $00, $30, $40, $50, $20, $30, $e0, $f0, $60, $e0, $70, $b0, $78, $78, $b0
	db $58, $34, $3c, $58, $1c, $28, $0c, $10, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $20, $10, $20, $18, $38, $70, $78, $30, $78, $30, $70, $38, $70, $3c
	db $5c, $38, $3c, $58, $28, $1c, $10, $2c, $0c, $10, $00, $00, $00, $00, $00, $00

; identical to US; 8 bytes, tile number per animation step; bit 0 = flip horizontally (00:1ab2, 00:1d04)
BananaAnimFrames:
	db $78, $7a, $7c, $7e, $7f, $7d, $7b, $79

; identical to US; uncompressed 2bpp; 4 tile pairs (8x16), replace the banana tiles at $8780 in Collect the Stars stages (00:31bb)
BonusStarTiles:
	db $00, $00, $01, $01, $03, $03, $03, $03, $03, $03, $7f, $7f, $1f, $3f, $17, $0f
	db $07, $0f, $0e, $0f, $0f, $0c, $0c, $18, $08, $10, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $80, $80, $80, $80, $80, $f8, $fc, $f0, $f8, $d0, $e0
	db $c0, $e0, $e0, $e0, $e0, $60, $20, $70, $00, $30, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $18, $0c, $1c, $07, $0f, $07, $0f, $07, $0f, $1f, $1f
	db $3f, $3f, $41, $7f, $00, $03, $00, $03, $02, $01, $00, $01, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $30, $60, $60, $c0, $e0, $c0, $e0, $80, $e0, $e0, $f0
	db $f8, $f8, $0c, $fc, $00, $80, $00, $80, $00, $00, $00, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 7 icons x 4 tiles (16x16), indexed by character $DF00 (0-6: Kiddy, Dixie, Ellie, Squawks, Enguarde, Squitter, and the unused Rattly), copied to $8e20 (05:46af)
HudCharacterIconTiles:
	db $00, $00, $00, $00, $03, $00, $0f, $00, $1f, $00, $3f, $00, $3c, $03, $27, $3b
	db $35, $3b, $01, $1f, $0f, $0f, $07, $0f, $03, $0f, $05, $02, $00, $00, $00, $00
	db $00, $00, $00, $00, $e0, $00, $f0, $00, $f0, $00, $c0, $30, $00, $e0, $e0, $e0
	db $40, $e0, $a0, $40, $c0, $e0, $e0, $f0, $e0, $f0, $00, $e0, $00, $00, $00, $00
	db $00, $02, $06, $03, $0b, $07, $10, $0f, $10, $0f, $11, $0f, $19, $07, $14, $0f
	db $2f, $1f, $2b, $1f, $14, $0f, $0b, $06, $05, $03, $02, $01, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $80, $80, $c0, $20, $c0, $a0, $e0, $e0, $f0, $d0, $a0
	db $00, $f0, $f0, $f8, $f8, $f8, $f8, $00, $70, $88, $f0, $f0, $c0, $00, $00, $00
	db $00, $00, $00, $00, $00, $01, $00, $07, $01, $0f, $07, $0f, $07, $0f, $8b, $4d
	db $b9, $4f, $9f, $6f, $48, $3f, $5b, $3c, $2f, $18, $1e, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $c0, $e0, $16, $ee, $02, $fe, $06, $fe, $0c, $fe, $3c, $fc
	db $bc, $fc, $3c, $fc, $1c, $f8, $7c, $98, $f8, $10, $30, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $10, $30, $20, $78, $18, $64, $0e, $31, $07, $08
	db $0e, $01, $4d, $33, $03, $c7, $06, $01, $07, $06, $0d, $0b, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $30, $00, $50, $38, $90, $78, $2c, $f6, $3e, $fe
	db $d2, $be, $a0, $d2, $a0, $c0, $40, $80, $80, $00, $80, $80, $00, $00, $00, $00
	db $00, $00, $00, $01, $00, $01, $80, $01, $c0, $01, $42, $01, $68, $07, $40, $3f
	db $66, $0f, $43, $07, $40, $09, $80, $03, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $80, $00, $80, $c0, $20, $30, $f0, $b8, $e0, $b4, $c8
	db $1e, $ff, $8c, $f0, $f4, $fc, $20, $80, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $1c, $1c, $3e, $3e, $7f, $3f, $60, $2d, $56
	db $3b, $6c, $75, $6a, $fd, $d6, $7f, $b6, $07, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $78, $28, $28, $d4, $9c, $7a
	db $7e, $b2, $3b, $c7, $50, $e0, $70, $f8, $00, $00, $00, $00, $00, $00, $00, $00
	db $01, $03, $01, $03, $02, $01, $01, $03, $03, $01, $01, $03, $03, $01, $00, $01
	db $01, $01, $0a, $05, $14, $0f, $13, $0c, $1d, $03, $17, $0c, $1a, $07, $01, $10
	db $80, $80, $88, $7c, $18, $fc, $64, $98, $88, $88, $80, $80, $00, $80, $00, $80
	db $80, $80, $00, $80, $80, $00, $00, $00, $00, $80, $80, $00, $00, $80, $00, $00
ELIF _JP

; identical to US; bank number byte ($1f)
BankNumber1f:
	db BANK(@)

; identical to US; 88 entries x 4 bytes, object types $00-$57: VRAM allocation class passed to 00:26a0 (0,1,2,4), index into the routine table 03:4001 (3-byte pointers), initial value copied to object f
ObjectDefinitions:
	db $00, $00, $00, $00, $02, $00, $00, $00, $02, $01, $01, $00, $02, $02, $02, $00
	db $02, $03, $03, $00, $02, $04, $04, $00, $02, $05, $05, $00, $02, $06, $06, $00
	db $02, $07, $07, $00, $01, $08, $08, $00, $02, $09, $09, $00, $02, $0a, $0a, $00
	db $02, $0b, $0b, $00, $02, $0c, $0c, $00, $02, $0d, $0d, $00, $02, $0e, $0e, $00
	db $02, $0f, $0f, $00, $02, $0f, $0f, $00, $02, $0f, $0f, $00, $02, $12, $12, $00
	db $02, $13, $13, $00, $01, $14, $14, $00, $01, $15, $15, $00, $01, $16, $16, $00
	db $02, $17, $17, $00, $02, $18, $18, $00, $02, $19, $19, $00, $02, $1a, $1a, $00
	db $02, $1b, $1b, $00, $02, $1c, $1c, $00, $01, $1d, $1d, $00, $01, $1e, $1e, $00
	db $02, $1f, $1f, $00, $02, $20, $20, $00, $02, $21, $21, $00, $02, $22, $22, $00
	db $01, $23, $23, $00, $02, $24, $24, $00, $01, $25, $25, $00, $02, $14, $14, $00
	db $02, $27, $27, $00, $02, $28, $28, $00, $01, $29, $29, $00, $02, $2a, $2a, $00
	db $02, $2b, $2b, $00, $02, $2c, $2c, $00, $01, $2d, $2d, $00, $02, $2e, $2e, $00
	db $01, $2f, $2f, $00, $02, $30, $30, $00, $02, $31, $31, $00, $02, $32, $32, $00
	db $01, $33, $33, $00, $02, $34, $34, $00, $02, $35, $35, $00, $02, $36, $36, $00
	db $01, $37, $37, $00, $02, $38, $38, $00, $02, $39, $39, $00, $02, $3a, $3a, $00
	db $04, $3b, $3b, $00, $02, $3c, $3c, $00, $01, $3d, $3d, $00, $02, $3e, $3e, $00
	db $02, $3f, $3f, $00, $02, $40, $40, $00, $02, $41, $41, $00, $01, $42, $42, $00
	db $01, $43, $43, $00, $01, $44, $44, $00, $01, $45, $45, $00, $02, $46, $46, $00
	db $02, $47, $47, $00, $02, $48, $48, $00, $02, $49, $49, $00, $04, $4a, $4a, $00
	db $01, $4b, $4b, $00, $04, $4c, $4c, $00, $02, $4d, $4d, $00, $02, $4e, $4e, $00
	db $04, $4f, $4f, $00, $02, $50, $50, $00, $04, $51, $51, $00, $02, $52, $52, $00
	db $04, $53, $53, $00, $01, $54, $54, $00, $04, $55, $55, $00, $01, $56, $56, $00

; zero fill
Bank1fPageAlign:
	ds 159, $00

; identical to US; 8 rows x 16 bytes: surface height per pixel column of a sloped tile. Row = collision byte bits 5-7, column = X&15 (mirrored when flag bit 0 is set) (00:2c8f, 00:2cdd)
SlopeHeightTables:
	db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
	db $01, $01, $01, $01, $02, $02, $02, $02, $03, $03, $03, $03, $04, $04, $04, $04
	db $01, $01, $02, $02, $03, $03, $04, $04, $05, $05, $06, $06, $07, $07, $08, $08
	db $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e, $0f, $10
	db $02, $03, $05, $06, $08, $09, $0b, $0c, $0e, $0f, $11, $12, $14, $15, $17, $18
	db $02, $04, $06, $08, $0a, $0c, $0e, $10, $12, $14, $16, $18, $1a, $1c, $1e, $20
	db $04, $08, $0c, $10, $14, $18, $1c, $20, $24, $28, $2c, $30, $34, $38, $3c, $40
	db $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20

; identical to US; 64 pairs (cos, sin), amplitude 255, covering 0 to 90 degrees; no code reads it
UnusedCosSinTable:
	db $ff, $00, $fe, $06, $fe, $0c, $fe, $12, $fd, $18, $fd, $1f, $fc, $25, $fb, $2b
	db $fa, $31, $f8, $37, $f7, $3d, $f5, $44, $f4, $4a, $f2, $4f, $f0, $55, $ed, $5b
	db $eb, $61, $e9, $67, $e6, $6d, $e3, $72, $e0, $78, $dd, $7d, $da, $83, $d7, $88
	db $d4, $8d, $d0, $92, $cc, $97, $c9, $9c, $c5, $a1, $c1, $a6, $bc, $ab, $b8, $af
	db $b4, $b4, $af, $b8, $ab, $bc, $a6, $c1, $a1, $c5, $9c, $c9, $97, $cc, $92, $d0
	db $8d, $d4, $88, $d7, $83, $da, $7d, $dd, $78, $e0, $72, $e3, $6d, $e6, $67, $e9
	db $61, $eb, $5b, $ed, $55, $f0, $4f, $f2, $4a, $f4, $44, $f5, $3d, $f7, $37, $f8
	db $31, $fa, $2b, $fb, $25, $fc, $1f, $fd, $18, $fd, $12, $fe, $0c, $fe, $06, $fe

; identical to US; 12 bytes, one per level tileset, stored in hFFE0: Y offset within the metatile for objects whose layout byte has no Y offset of its own (00:30be, 00:23b2)
TilesetObjectYOffsets:
	db $00, $0c, $0c, $12, $0c, $12, $0c, $0c, $0c, $0c, $00, $18

; identical to US; uncompressed 2bpp; 8 tiles, 4 frames of a 2-tile water surface wave; no code reads them
UnusedAnimTiles_Waves:
	db $ff, $ff, $ff, $ff, $ff, $ff, $c3, $c3, $78, $78, $ff, $0f, $ff, $e0, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $c3, $c3, $78, $78, $ff, $0f, $ff, $e0, $ff, $ff
	db $ff, $ff, $ff, $ff, $f8, $f8, $e6, $e6, $1f, $11, $ff, $cc, $ff, $3e, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $79, $79, $00, $00, $ff, $f3, $ff, $0c, $ff, $ff
	db $ff, $ff, $fe, $fe, $f9, $f9, $67, $64, $0f, $0b, $ff, $e7, $ff, $1f, $ff, $ff
	db $ff, $ff, $1f, $1f, $cf, $cf, $ce, $4e, $c1, $41, $ff, $79, $ff, $84, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $9e, $9e, $01, $01, $ff, $3c, $ff, $c3, $ff, $ff
	db $ff, $ff, $ff, $ff, $8f, $8f, $67, $67, $f0, $10, $ff, $cf, $ff, $e0, $ff, $ff

; identical to US; uncompressed 2bpp; 10 tiles: a 2-tile bubble or ripple that grows and breaks up (4 frames) plus 2 blank tiles; no code reads them
UnusedAnimTiles_Ripple:
	db $00, $ff, $00, $ff, $07, $f8, $38, $c7, $50, $af, $34, $cf, $0f, $f0, $01, $ff
	db $00, $ff, $00, $ff, $e0, $1f, $dc, $e3, $6b, $f5, $0d, $f3, $f6, $0f, $f8, $ff
	db $03, $fc, $0c, $f3, $12, $ef, $20, $df, $68, $9f, $36, $cf, $1f, $e0, $01, $ff
	db $c0, $3f, $30, $cf, $e8, $f7, $34, $fb, $06, $f9, $0d, $f3, $fe, $07, $f8, $ff
	db $24, $db, $08, $f7, $02, $ff, $a0, $5f, $48, $bf, $76, $8f, $9c, $63, $43, $bc
	db $a4, $5b, $10, $ef, $e7, $f8, $32, $fd, $02, $fd, $05, $fb, $3e, $c1, $fa, $3d
	db $40, $bf, $00, $ff, $06, $fb, $40, $ff, $01, $fe, $00, $ff, $00, $ff, $22, $df
	db $50, $ef, $00, $ff
	db $00, $ff, $01, $fe, $04, $ff, $20, $ff, $00, $ff, $04, $fb, $00, $ff, $00, $ff
	db $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
	db $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff

; identical to US; uncompressed 2bpp; 7 tiles; 4-tile window sliding by 1 tile per frame, copied to $95e0 in tileset 7 levels when bit 3 of the doubled frame counter is set (05:4740)
WaterfallAnimTilesA:
	db $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7
	db $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef, $da, $af, $de, $ab, $de, $ab, $fe, $ab
	db $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad, $7a, $ad, $3a, $ed, $ba, $6d, $b8, $6f
	db $b8, $6f, $3a, $ef, $6a, $bf, $ee, $bb, $ee, $bb, $ce, $bb, $ce, $bb, $de, $ab
	db $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7
	db $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef, $da, $af, $de, $ab, $de, $ab, $fe, $ab
	db $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad, $7a, $ad, $3a, $ed, $ba, $6d, $b8, $6f

; identical to US; uncompressed 2bpp; 7 tiles, the alternate set for the same $95e0 tiles (05:4747)
WaterfallAnimTilesB:
	db $ee, $bb, $ce, $bb, $ce, $bb, $de, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab
	db $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7, $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef
	db $da, $af, $de, $ab, $de, $ab, $fe, $ab, $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad
	db $7a, $ad, $3a, $ed, $ba, $6d, $b8, $6f, $b8, $6f, $3a, $ef, $6a, $bf, $ee, $bb
	db $ee, $bb, $ce, $bb, $ce, $bb, $de, $ab, $fe, $ab, $fe, $ab, $fe, $ab, $fe, $ab
	db $b2, $ef, $aa, $f7, $aa, $f7, $aa, $f7, $a2, $ff, $a2, $ff, $ba, $ef, $b2, $ef
	db $da, $af, $de, $ab, $de, $ab, $fe, $ab, $fc, $ab, $fc, $ab, $fc, $ab, $fa, $ad

; identical to US; uncompressed 2bpp; 4 frames x 1 tile of a horizontally moving strip, copied to $9320 in tileset 9 levels; direction and activity follow $DF9C (05:4716)
JungleRopeAnimTiles:
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $aa, $44, $77, $00, $66, $00
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $55, $22, $bb, $00, $33, $00
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $aa, $11, $dd, $00, $99, $00
	db $ff, $ff, $ff, $ff, $00, $00, $00, $00, $00, $00, $55, $88, $ee, $00, $cc, $00

; identical to US; uncompressed 2bpp; 2 frames x 4 tiles for $8d70; only 05:476b points here and that handler (05:4755, index 0) can never run because 05:46dc returns when the index is 0
UnusedAnimTiles_8D70:
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $43, $ff, $ff, $ff, $0e, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $be, $ff, $ff, $ff, $f3, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $cf, $ff, $ff, $ff, $5c, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $67, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $a1, $ff, $ff, $ff, $1d, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $df, $ff, $ff, $ff, $e6, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $00, $ff, $ff, $ff, $67, $ff, $ff, $ff, $b8, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $b3, $ff, $ff, $ff, $ff, $ff

; identical to US; uncompressed 2bpp; 8 tiles, 4 two-tile frames of a flickering flame or light; no code reads them
UnusedAnimTiles_Flicker:
	db $ff, $ff, $cf, $ff, $ef, $f7, $f7, $ff, $eb, $f7, $d5, $eb, $8b, $fd, $fc, $bf
	db $7e, $bf, $b7, $6e, $7d, $be, $bc, $ff, $6f, $fd, $c9, $37, $a7, $db, $c7, $ff
	db $ff, $ff, $fb, $ff, $f3, $ff, $ef, $f7, $cf, $f7, $b1, $df, $b7, $db, $3e, $f9
	db $ed, $7e, $e7, $7e, $ff, $76, $76, $ff, $3d, $ff, $df, $b9, $d5, $fb, $9b, $e7
	db $ff, $ff, $ef, $ff, $ff, $ef, $f3, $ef, $8b, $f7, $fd, $db, $d9, $ef, $eb, $fd
	db $ff, $dd, $bd, $df, $3f, $fd, $f9, $7f, $79, $ff, $53, $bf, $ef, $97, $df, $e7
	db $ff, $ff, $df, $ff, $ff, $df, $df, $ff, $df, $e7, $8f, $f3, $bb, $fd, $af, $7d
	db $fe, $7d, $bc, $ff, $1c, $ff, $5e, $bd, $fb, $9d, $dd, $fb, $c7, $fb, $db, $e7

; identical to US; uncompressed 2bpp; 10 tiles of white specks on black, last 2 blank; no code reads them
UnusedAnimTiles_Twinkle:
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $fe, $fe, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $bf, $bf, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $f7, $f7, $ff, $ff, $ff, $ff, $ff, $ff, $fb, $fb, $ff, $ff
	db $ff, $ff, $ff, $ff, $6f, $6f, $ff, $ff, $ff, $ff, $bf, $bf, $ff, $ff, $ff, $ff
	db $ff, $ff, $df, $df, $ff, $ff, $ff, $ff, $ff, $ff, $ef, $ef, $ff, $ff, $ff, $ff
	db $ff, $ff, $ef, $ef, $ff, $ff, $fd, $fd, $ff, $ff, $ff, $ff, $df, $df, $ff, $ff
	db $7f, $7f, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $bf, $bf, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $fe, $fe, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff

; identical to US; uncompressed 2bpp; 2 frames x 3 tiles, world maps 3, 4 and 5 (05:66e9); unused here, the map animation code was removed
MapAnimTiles_SharedD:
	db $86, $fb, $7a, $91, $fc, $f3, $7f, $d7, $e7, $de, $e7, $de, $ef, $1e, $cf, $3a
	db $e7, $fe, $1f, $ee, $bf, $18, $7e, $98, $9e, $79, $18, $e7, $00, $ff, $33, $ff
	db $fe, $19, $fe, $7d, $7f, $a8, $fe, $60, $fa, $c5, $e2, $9d, $c0, $3f, $00, $ff
	db $86, $fb, $7a, $91, $fc, $f3, $79, $f7, $d3, $ff, $67, $de, $af, $5e, $5d, $be
	db $e6, $ff, $19, $ee, $bd, $1a, $7e, $98, $96, $79, $18, $e7, $00, $ff, $33, $ff
	db $f6, $1d, $fe, $75, $6f, $f0, $fe, $60, $ba, $c5, $e2, $9d, $c0, $3f, $00, $ff

; identical to US; uncompressed 2bpp; digits 0-9, 2 tiles each (8x16 OBJ order), for banana, bonus timer and coin counters (00:1ca4, 02:73dc, 05:4502, 05:4873)
HudDigits8x16:
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $ee, $44
	db $ee, $44, $ee, $44, $ee, $44, $ee, $44, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $38, $00, $58, $30, $b8, $70, $f8, $70, $f8, $10, $38, $10, $38, $10
	db $38, $10, $38, $10, $38, $10, $38, $10, $7c, $10, $fe, $7c, $fe, $7c, $fe, $00
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $04, $0e, $04, $0e, $04
	db $12, $0c, $1c, $08, $34, $18, $58, $30, $ae, $70, $fe, $7c, $fe, $7c, $fe, $00
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $04, $0e, $04, $14, $2e
	db $3c, $18, $14, $2e, $0e, $04, $ee, $04, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $e0, $00, $e0, $40, $e0, $40, $e0, $40, $ee, $40, $ee, $44, $ee, $44
	db $fe, $44, $fe, $7c, $fe, $7c, $fe, $04, $0e, $04, $0e, $04, $0e, $04, $0e, $00
	db $00, $00, $fe, $00, $fe, $7c, $fe, $7c, $fe, $40, $e0, $40, $f8, $40, $f4, $78
	db $ea, $1c, $16, $0c, $0e, $04, $ee, $04, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $38, $44, $3c, $fe, $fe, $64, $c6, $60, $e0, $40, $f8, $44, $d8, $7e
	db $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $fe, $00, $fe, $7c, $fe, $7c, $f8, $0e, $1c, $08, $0c, $18, $10, $3c
	db $38, $10, $18, $30, $20, $78, $70, $20, $30, $60, $40, $f0, $e0, $40, $c0, $20
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $54, $ee
	db $7c, $38, $54, $ee, $ee, $44, $ee, $44, $d6, $6c, $fe, $7c, $38, $fe, $38, $44
	db $00, $00, $38, $44, $38, $fe, $fe, $7c, $d6, $6c, $ee, $44, $ee, $44, $d6, $6c
	db $fe, $7c, $36, $fc, $3e, $44, $0e, $04, $c6, $0c, $fe, $4c, $78, $fe, $38, $44

; identical to US; uncompressed 2bpp; 2 tiles, heart-shaped life icon drawn once per life in the window, copied to $8e60 (00:1d9a)
HudLifeIconTiles:
	db $00, $00, $00, $00, $00, $00, $6c, $00, $92, $6c, $28, $fe, $50, $fe, $40, $fe
	db $40, $fe, $82, $7c, $82, $7c, $44, $38, $44, $38, $28, $10, $10, $00, $00, $00

; identical to US; uncompressed 2bpp; 4 frames of 8x16, copied to $8780 when a stage loads (00:31cb)
BananaTiles:
	db $10, $00, $10, $20, $20, $18, $38, $50, $58, $30, $70, $38, $58, $3c, $5c, $38
	db $2c, $5e, $36, $0c, $1a, $24, $04, $18, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $10, $20, $30, $40, $70, $20, $70, $a0, $f0, $60, $b0, $68, $b8, $70
	db $54, $b8, $2d, $5e, $1a, $25, $04, $0a, $00, $00, $00, $00, $00, $00, $00, $00
	db $30, $00, $30, $40, $50, $20, $30, $e0, $f0, $60, $e0, $70, $b0, $78, $78, $b0
	db $58, $34, $3c, $58, $1c, $28, $0c, $10, $00, $00, $00, $00, $00, $00, $00, $00
	db $10, $00, $20, $10, $20, $18, $38, $70, $78, $30, $78, $30, $70, $38, $70, $3c
	db $5c, $38, $3c, $58, $28, $1c, $10, $2c, $0c, $10, $00, $00, $00, $00, $00, $00

; identical to US; 8 bytes, tile number per animation step; bit 0 = flip horizontally (00:1ab2, 00:1d04)
BananaAnimFrames:
	db $78, $7a, $7c, $7e, $7f, $7d, $7b, $79

; identical to US; uncompressed 2bpp; 4 tile pairs (8x16), replace the banana tiles at $8780 in Collect the Stars stages (00:31bb)
BonusStarTiles:
	db $00, $00, $01, $01, $03, $03, $03, $03, $03, $03, $7f, $7f, $1f, $3f, $17, $0f
	db $07, $0f, $0e, $0f, $0f, $0c, $0c, $18, $08, $10, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $80, $80, $80, $80, $80, $f8, $fc, $f0, $f8, $d0, $e0
	db $c0, $e0, $e0, $e0, $e0, $60, $20, $70, $00, $30, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $18, $0c, $1c, $07, $0f, $07, $0f, $07, $0f, $1f, $1f
	db $3f, $3f, $41, $7f, $00, $03, $00, $03, $02, $01, $00, $01, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $30, $60, $60, $c0, $e0, $c0, $e0, $80, $e0, $e0, $f0
	db $f8, $f8, $0c, $fc, $00, $80, $00, $80, $00, $00, $00, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 7 icons x 4 tiles (16x16), indexed by character $DF00 (0-6: Kiddy, Dixie, Ellie, Squawks, Enguarde, Squitter, and the unused Rattly), copied to $8e20 (05:46af)
HudCharacterIconTiles:
	db $00, $00, $00, $00, $03, $00, $0f, $00, $1f, $00, $3f, $00, $3c, $03, $27, $3b
	db $35, $3b, $01, $1f, $0f, $0f, $07, $0f, $03, $0f, $05, $02, $00, $00, $00, $00
	db $00, $00, $00, $00, $e0, $00, $f0, $00, $f0, $00, $c0, $30, $00, $e0, $e0, $e0
	db $40, $e0, $a0, $40, $c0, $e0, $e0, $f0, $e0, $f0, $00, $e0, $00, $00, $00, $00
	db $00, $02, $06, $03, $0b, $07, $10, $0f, $10, $0f, $11, $0f, $19, $07, $14, $0f
	db $2f, $1f, $2b, $1f, $14, $0f, $0b, $06, $05, $03, $02, $01, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $80, $80, $c0, $20, $c0, $a0, $e0, $e0, $f0, $d0, $a0
	db $00, $f0, $f0, $f8, $f8, $f8, $f8, $00, $70, $88, $f0, $f0, $c0, $00, $00, $00
	db $00, $00, $00, $00, $00, $01, $00, $07, $01, $0f, $07, $0f, $07, $0f, $8b, $4d
	db $b9, $4f, $9f, $6f, $48, $3f, $5b, $3c, $2f, $18, $1e, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $c0, $e0, $16, $ee, $02, $fe, $06, $fe, $0c, $fe, $3c, $fc
	db $bc, $fc, $3c, $fc, $1c, $f8, $7c, $98, $f8, $10, $30, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $10, $30, $20, $78, $18, $64, $0e, $31, $07, $08
	db $0e, $01, $4d, $33, $03, $c7, $06, $01, $07, $06, $0d, $0b, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $30, $00, $50, $38, $90, $78, $2c, $f6, $3e, $fe
	db $d2, $be, $a0, $d2, $a0, $c0, $40, $80, $80, $00, $80, $80, $00, $00, $00, $00
	db $00, $00, $00, $01, $00, $01, $80, $01, $c0, $01, $42, $01, $68, $07, $40, $3f
	db $66, $0f, $43, $07, $40, $09, $80, $03, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $80, $00, $80, $c0, $20, $30, $f0, $b8, $e0, $b4, $c8
	db $1e, $ff, $8c, $f0, $f4, $fc, $20, $80, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $1c, $1c, $3e, $3e, $7f, $3f, $60, $2d, $56
	db $3b, $6c, $75, $6a, $fd, $d6, $7f, $b6, $07, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $78, $28, $28, $d4, $9c, $7a
	db $7e, $b2, $3b, $c7, $50, $e0, $70, $f8, $00, $00, $00, $00, $00, $00, $00, $00
	db $01, $03, $01, $03, $02, $01, $01, $03, $03, $01, $01, $03, $03, $01, $00, $01
	db $01, $01, $0a, $05, $14, $0f, $13, $0c, $1d, $03, $17, $0c, $1a, $07, $01, $10
	db $80, $80, $88, $7c, $18, $fc, $64, $98, $88, $88, $80, $80, $00, $80, $00, $80
	db $80, $80, $00, $80, $80, $00, $00, $00, $00, $80, $80, $00, $00, $80, $00, $00
ENDC

; uncompressed 2bpp; 4 blank tiles, clears the character icon at $8e20 (05:46bd)
HudBlankIconTiles:
	ds 64, $00
IF _ENGLISH

; uncompressed 2bpp; 1 tile, particle for weather type 0, copied to $8e00 (05:4cd2)
WeatherTile_Snow:
	asset "WeatherTile_Snow"

; uncompressed 2bpp; 1 tile, particle for other weather types, copied to $8e00 (05:4cdb)
WeatherTile_Rain:
	asset "WeatherTile_Rain"

; uncompressed 2bpp; 1 tile, bubble for $8e10 in stages with water, used when hSGBFlag = 0 (00:3124)
BubbleTile_SGB:
	asset "BubbleTile_SGB"

; uncompressed 2bpp; 1 tile, lighter bubble used when hSGBFlag != 0 (00:312c)
BubbleTile_DMG:
	asset "BubbleTile_DMG"

; uncompressed 2bpp; 26 tiles A-Z (copied by 00:3724)
FontLetters:
	asset "FontLetters"

; uncompressed 2bpp; 10 tiles 0-9 (copied by 00:3743; single digits by 05:4604)
FontDigits:
	asset "FontDigits"

; uncompressed 2bpp; 7 tiles: slash, !, %, apostrophe, comma, period, dash; 00:3754 copies 15 tiles starting here
FontPunctuation:
	asset "FontPunctuation"

; uncompressed 2bpp; 1 tile, colon; also copied alone to $8e70 for the time attack clock (00:1d8a)
FontColon:
	asset "FontColon"

; uncompressed 2bpp; 7 tiles: semicolon, ?, copyright sign, down, right and up arrows, hanging strip
FontSymbols:
	asset "FontSymbols"

; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9290/$9370/$9490 (05:6456)
MapAnimTiles_World0A:
	asset "MapAnimTiles_World0A"

; uncompressed 2bpp; 2 frames x 4 tiles, world maps 0, 3, 4 and 5 (05:66c0)
MapAnimTiles_SharedA:
	asset "MapAnimTiles_SharedA"

; uncompressed 2bpp; 4 frames x 5 tiles of water for $9010, all world maps (05:662d)
MapAnimTiles_Water:
	asset "MapAnimTiles_Water"

; uncompressed 2bpp; 2 frames x 2 tiles for $9390/$94c0 (05:64a8)
MapAnimTiles_World0B:
	asset "MapAnimTiles_World0B"

; uncompressed 2bpp; 2 frames x 4 tiles for $9490/$9550 (05:64e0)
MapAnimTiles_World1A:
	asset "MapAnimTiles_World1A"

; uncompressed 2bpp; 2 frames x 2 tiles, world maps 2, 3, 4 and 5 (05:669b)
MapAnimTiles_SharedB:
	asset "MapAnimTiles_SharedB"

; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9400/$94f0/$95e0 (05:651d)
MapAnimTiles_World1B:
	asset "MapAnimTiles_World1B"

; uncompressed 2bpp; 2 frames x 2 tiles for $88e0 (05:6562)
MapAnimTiles_World1C:
	asset "MapAnimTiles_World1C"

; uncompressed 2bpp; 2 frames x 3 tiles for $9410/$94e0 (05:6592)
MapAnimTiles_World2:
	asset "MapAnimTiles_World2"

; uncompressed 2bpp; 3 frames x 2 tiles, world maps 2, 3 and 4 (05:6669)
MapAnimTiles_SharedC:
	asset "MapAnimTiles_SharedC"

; 136 records x 2, indexed by sprite set: nibbles for forward/backward extent, then down/up extent, in units of 4 pixels
SpriteHitboxes:
	baserom $0110

; 12 bytes, one per metatile set, stored in hFFF8: 0 none, 1 waterfall (05:4724), 2 moving rope (05:46ef) (00:309c)
MetatileSetAnimTypes:
	baserom $000c

; unused end of bank: 10976 leftover random bytes that differ in every build
Bank1fGarbage:
	baserom_rest
ELIF _JPPROTO

; identical to US; uncompressed 2bpp; 1 tile, particle for weather type 0, copied to $8e00 (05:4cd2)
WeatherTile_Snow:
	db $00, $08, $08, $2a, $08, $00, $3e, $6b, $08, $00, $08, $2a, $00, $08, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, particle for other weather types, copied to $8e00 (05:4cdb)
WeatherTile_Rain:
	db $04, $00, $0c, $00, $14, $08, $24, $18, $14, $38, $2c, $10, $18, $00, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, bubble for $8e10 in stages with water, used when hSGBFlag = 0 (00:3124)
BubbleTile_SGB:
	db $00, $00, $00, $1c, $08, $2a, $04, $26, $00, $22, $00, $1c, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, lighter bubble used when hSGBFlag != 0 (00:312c)
BubbleTile_DMG:
	db $00, $00, $1c, $00, $22, $08, $22, $04, $22, $00, $1c, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 26 tiles A-Z (copied by 00:3724)
FontLetters:
	db $18, $18, $3c, $3c, $7e, $66, $77, $66, $7f, $7e, $77, $66, $77, $66, $33, $00
	db $7c, $7c, $7e, $66, $77, $66, $7f, $7c, $7e, $66, $77, $66, $7f, $7c, $3e, $00
	db $3c, $3c, $7e, $66, $7f, $66, $73, $60, $76, $66, $77, $66, $3f, $3c, $1e, $00
	db $7c, $7c, $7e, $66, $77, $66, $77, $66, $77, $66, $77, $66, $7f, $7c, $3e, $00
	db $7e, $7e, $7f, $60, $70, $60, $78, $78, $7c, $60, $70, $60, $7f, $7e, $3f, $00
	db $7e, $7e, $7f, $60, $70, $60, $78, $78, $7c, $60, $70, $60, $70, $60, $30, $00
	db $3c, $3c, $7e, $66, $77, $66, $73, $60, $76, $66, $7f, $66, $3f, $3e, $1f, $00
	db $66, $66, $77, $66, $77, $66, $7f, $7e, $7f, $66, $77, $66, $77, $66, $33, $00
	db $3c, $3c, $1e, $18, $1c, $18, $1c, $18, $1c, $18, $1c, $18, $3c, $3c, $1e, $00
	db $3c, $3c, $1e, $18, $1c, $18, $1c, $18, $1c, $18, $7c, $58, $7c, $70, $38, $00
	db $76, $66, $7f, $6e, $7f, $7c, $7e, $78, $7c, $7c, $7e, $6e, $7f, $66, $37, $00
	db $60, $60, $70, $60, $70, $60, $70, $60, $70, $60, $7e, $7e, $7f, $7e, $3f, $00
	db $e6, $c6, $ff, $ee, $ff, $fe, $ff, $d6, $f7, $c6, $e7, $c6, $e7, $c6, $63, $00
	db $66, $66, $77, $76, $7f, $76, $7f, $7e, $7f, $6e, $7f, $6e, $7f, $66, $37, $00
	db $3c, $3c, $7e, $66, $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $3e, $00
	db $7c, $7c, $7e, $66, $77, $66, $77, $66, $7e, $7c, $7c, $60, $70, $60, $30, $00
	db $3c, $3c, $7e, $66, $77, $66, $77, $66, $77, $66, $7f, $6e, $3f, $3e, $3f, $00
	db $7c, $7c, $7e, $66, $77, $66, $7f, $7c, $7f, $66, $77, $66, $77, $66, $33, $00
	db $3c, $3c, $7e, $66, $76, $60, $3f, $3c, $3f, $06, $77, $66, $3e, $3c, $1e, $00
	db $7e, $7e, $7f, $7e, $3f, $18, $1c, $18, $1c, $18, $1c, $18, $1c, $18, $0c, $00
	db $66, $66, $77, $66, $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $1e, $00
	db $66, $66, $77, $66, $77, $66, $77, $66, $3e, $3c, $3e, $3c, $1c, $18, $08, $00
	db $c6, $c6, $e7, $c6, $e7, $c6, $ff, $d6, $ff, $fe, $ff, $ee, $ef, $c6, $67, $00
	db $66, $66, $77, $66, $7f, $66, $3f, $3c, $7e, $7e, $7f, $66, $77, $66, $33, $00
	db $66, $66, $77, $66, $3f, $3c, $3e, $3c, $1e, $18, $1c, $18, $1c, $18, $0c, $00
	db $7e, $7e, $7f, $7e, $3f, $0c, $1e, $18, $3c, $30, $7e, $7e, $7f, $7e, $3f, $00

; identical to US; uncompressed 2bpp; 10 tiles 0-9 (copied by 00:3743; single digits by 05:4604)
FontDigits:
	db $3c, $3c, $7e, $66, $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $3e, $00
	db $18, $18, $3c, $38, $3c, $18, $1c, $18, $1c, $18, $3c, $3c, $3e, $3c, $3e, $00
	db $3c, $3c, $7e, $66, $76, $66, $3e, $0c, $1c, $18, $7f, $7e, $7f, $7e, $3e, $00
	db $3c, $3c, $7e, $66, $27, $06, $1f, $1c, $0e, $06, $67, $46, $3f, $3c, $3e, $00
	db $60, $60, $70, $60, $7c, $6c, $7e, $7e, $7f, $7e, $3f, $0c, $0e, $0c, $06, $00
	db $7e, $7e, $7f, $60, $70, $60, $7c, $7c, $3e, $06, $77, $66, $3f, $3c, $3e, $00
	db $3c, $3c, $7e, $66, $73, $60, $7c, $7c, $77, $66, $77, $66, $3f, $3c, $3e, $00
	db $7e, $7e, $3f, $06, $07, $06, $0f, $0c, $0e, $0c, $1e, $18, $1c, $18, $0c, $00
	db $3c, $3c, $7e, $66, $77, $66, $3f, $3c, $76, $66, $77, $66, $3f, $3c, $3e, $00
	db $3c, $3c, $7e, $66, $77, $66, $3f, $3e, $1f, $06, $77, $66, $3f, $3c, $1e, $00

; identical to US; uncompressed 2bpp; 7 tiles: slash, !, %, apostrophe, comma, period, dash; 00:3754 copies 15 tiles starting here
FontPunctuation:
	db $00, $00, $06, $06, $0f, $0e, $1f, $1c, $3e, $38, $7c, $70, $78, $60, $30, $00
	db $18, $18, $1c, $18, $1c, $18, $1c, $18, $0c, $00, $18, $18, $1c, $18, $0c, $00
	db $00, $00, $62, $62, $77, $64, $3e, $08, $1c, $10, $3e, $26, $77, $46, $23, $00
	db $06, $06, $07, $06, $03, $02, $07, $04, $02, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $06, $06, $07, $06, $03, $02, $06, $04
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $06, $06, $07, $06, $03, $00
	db $00, $00, $00, $00, $00, $00, $7e, $7e, $7f, $7e, $3f, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, colon; also copied alone to $8e70 for the time attack clock (00:1d8a)
FontColon:
	db $00, $00, $18, $18, $1c, $18, $0c, $00, $00, $00, $18, $18, $1c, $18, $0c, $00

; identical to US; uncompressed 2bpp; 7 tiles: semicolon, ?, copyright sign, down, right and up arrows, hanging strip
FontSymbols:
	db $00, $00, $18, $18, $1c, $18, $0c, $00, $18, $18, $1c, $18, $0c, $08, $18, $00
	db $3c, $3c, $7e, $66, $77, $66, $3f, $0c, $1e, $18, $0c, $00, $1c, $18, $0c, $00
	db $38, $38, $7c, $44, $fe, $9a, $ff
	db $a2, $df, $9a, $7f, $44, $3e, $38, $1c, $00, $00, $00, $00, $00, $00, $00, $7e
	db $7e, $3c, $3c, $18, $18, $00, $00, $00, $00, $60, $00, $70, $20, $78, $30, $7c
	db $38, $7c, $38, $78, $30, $70, $20, $60, $00, $00, $00, $00, $00, $18, $18, $3c
	db $3c, $7e, $7e, $00, $00, $00, $00, $00, $00, $ee, $ee, $55, $55, $55, $55, $51
	db $51, $00, $00, $00, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9290/$9370/$9490 (05:6456); unused here, the map animation code was removed
MapAnimTiles_World0A:
	db $00, $ff, $00, $ff, $00, $ff, $70, $07, $24, $19, $02, $1c, $80, $00, $89, $06
	db $00, $ff, $00, $ff, $00, $ff, $70, $07, $24, $01, $12, $0c, $8e, $00, $80, $00
	db $00, $ff, $00, $ff, $00, $ff, $70, $07, $3c, $01, $10, $00, $88, $06, $8f, $00
	db $86, $07, $60, $00, $f5, $02, $f6, $07, $f4, $00, $64, $03, $a7, $06, $c0, $00
	db $81, $06, $66, $07, $f4, $00, $f5, $02, $f6, $07, $66, $00, $a4, $03, $cc, $0e
	db $80, $00, $61, $06, $f6, $07, $f4, $00, $f5, $02, $66, $07, $a4, $00, $c9, $06
	db $1c, $00, $00, $00, $a0, $1c, $fe, $01, $c3, $05, $9f, $00, $9f, $00, $05, $1a
	db $00, $00, $00, $00, $a0, $1c, $fe, $01, $c3, $05, $9f, $00, $9f, $00, $05, $1a
	db $22, $1c, $00, $00, $a0, $1c, $fe, $01, $c3, $05, $9f, $00, $9f, $00, $05, $1a

; identical to US; uncompressed 2bpp; 2 frames x 4 tiles, world maps 0, 3, 4 and 5 (05:66c0); unused here, the map animation code was removed
MapAnimTiles_SharedA:
	db $26, $fc, $7b, $e6, $30, $8f, $c6, $09, $a3, $44, $b2, $41, $9c, $21, $86, $18
	db $93, $03, $31, $09, $55, $e0, $d2, $e0, $8b, $60, $ea, $00, $da, $00, $9a, $00
	db $a6, $28, $83, $0c, $41, $aa, $c0, $38, $c2, $3a, $f2, $0a, $f4, $08, $fd, $02
	db $2e, $00, $be, $00, $19, $a0, $a5, $04, $15, $a4, $13, $a0, $bf, $00, $2a, $80
	db $26, $fc, $7b, $e6, $30, $8f, $c6, $09, $a3, $44, $b2, $41, $9c, $21, $86, $18
	db $93, $03, $31, $09, $55, $e0, $d2, $e0, $8b, $60, $ea, $00, $da, $00, $9a, $00
	db $86, $08, $83, $0c, $41, $aa, $c0, $38, $c0, $38, $f0, $08, $f4, $08, $fd, $02
	db $2e, $00, $be, $00, $19, $a0, $a1, $00, $11, $a0, $13, $a0, $bf, $00, $2a, $80

; identical to US; uncompressed 2bpp; 4 frames x 5 tiles of water for $9010, all world maps (05:662d); unused here, the map animation code was removed
MapAnimTiles_Water:
	db $ff, $ff, $3c, $ff, $c7, $ff, $ba, $ff, $ff, $ff, $63, $ff, $ef, $ff, $1c, $ff
	db $e0, $ff, $5f, $ff, $e3, $ff, $5c, $ff, $ff, $ff, $60, $ff, $ef, $ff, $3a, $ff
	db $ff, $ff, $c0, $ff, $ff, $ff, $00, $ff, $ff, $ff, $87, $ff, $ff, $ff, $18, $ff
	db $ff, $ff, $be, $ff, $ff, $ff, $c2, $ff, $ff, $ff, $e0, $ff, $0f, $ff, $fe, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $9b, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $78, $ff, $e3, $ff, $5d, $ff, $ff, $ff, $b1, $ff, $df, $ff, $38, $ff
	db $c1, $ff, $bf, $ff, $f1, $ff, $2e, $ff, $ff, $ff, $b0, $ff, $df, $ff, $74, $ff
	db $ff, $ff, $80, $ff, $ff, $ff, $00, $ff, $ff, $ff, $43, $ff, $ff, $ff, $30, $ff
	db $ff, $ff, $7d, $ff, $ff, $ff, $e1, $ff, $ff, $ff, $f0, $ff, $1f, $ff, $fc, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $cd, $ff, $ff, $ff, $ff, $ff, $fe, $ff, $ff, $ff
	db $ff, $ff, $f1, $ff, $c7, $ff, $ba, $ff, $ff, $ff, $d8, $ff, $ef, $ff, $1c, $ff
	db $83, $ff, $7f, $ff, $e3, $ff, $5c, $ff, $ff, $ff, $d8, $ff, $ef, $ff, $3a, $ff
	db $ff, $ff, $00, $ff, $ff, $ff, $00, $ff, $ff, $ff, $21, $ff, $ff, $ff, $18, $ff
	db $ff, $ff, $fb, $ff, $ff, $ff, $c2, $ff, $ff, $ff, $f8, $ff, $0f, $ff, $fe, $ff
	db $ff, $ff, $fe, $ff, $ff, $ff, $9b, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $78, $ff, $8f, $ff, $74, $ff, $ff, $ff, $b1, $ff, $f7, $ff, $0e, $ff
	db $c1, $ff, $bf, $ff, $c7, $ff, $b8, $ff, $ff, $ff, $b0, $ff, $f7, $ff, $1d, $ff
	db $ff, $ff, $80, $ff, $ff, $ff, $01, $ff, $ff, $ff, $43, $ff, $ff, $ff, $0c, $ff
	db $ff, $ff, $7d, $ff, $ff, $ff, $84, $ff, $ff, $ff, $f0, $ff, $87, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $37, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff

; identical to US; uncompressed 2bpp; 2 frames x 2 tiles for $9390/$94c0 (05:64a8); unused here, the map animation code was removed
MapAnimTiles_World0B:
	db $09, $f6, $06, $f9, $00, $ff, $6f, $9f, $9f, $7f, $78, $ff, $6f, $f0, $db, $e4
	db $d1, $ee, $b1, $ce, $a1, $de, $a3, $dc, $2e, $d0, $a8, $50, $b0, $40, $14, $f8
	db $09, $f6, $06, $f9, $00, $ff, $6f, $9f, $9f, $7f, $78, $ff, $6f, $f0, $db, $e4
	db $d5, $ee, $bd, $ce, $bd, $de, $b3, $dc, $2e, $d0, $a8, $50, $b0, $40, $14, $f8

; identical to US; uncompressed 2bpp; 2 frames x 4 tiles for $9490/$9550 (05:64e0); unused here, the map animation code was removed
MapAnimTiles_World1A:
	db $b9, $fe, $50, $ff
	db $db, $e7, $27, $df, $de, $bf, $1b, $fc, $36, $f9, $74, $fb, $9e, $61, $07, $f8
	db $e3, $fc, $f0, $ff, $1d, $fe, $e5, $1e, $fd, $0e, $54, $8f, $ec, $f3, $e8, $f7
	db $e8, $f7, $0b, $f4, $6a, $94, $2c, $d0, $05, $fe, $06, $ff, $56, $8f, $56, $8f
	db $df, $07, $9d, $07, $14, $0f, $11, $0e, $24, $1f, $11, $ee, $b9, $fe, $50, $ff
	db $db, $e7, $27, $df, $de, $bf, $1b, $fc, $36, $f9, $75, $fb, $9e, $61, $07, $f8
	db $e3, $fc, $f0, $ff, $1d, $fe, $e5, $1e, $fd, $0e, $54, $8f, $ef, $f3, $ef, $f7
	db $ec, $f7, $0b, $f4, $6a, $94, $2c, $d0, $05, $fe, $06, $ff, $56, $8f, $56, $8f
	db $df, $07, $9d, $07, $14, $0f, $11, $0e, $24, $1f, $11, $ee

; identical to US; uncompressed 2bpp; 2 frames x 2 tiles, world maps 2, 3, 4 and 5 (05:669b); unused here, the map animation code was removed
MapAnimTiles_SharedB:
	db $0d, $fe, $3b, $fc, $3a, $fd, $76, $f9, $f4, $fb, $f4, $fb, $05, $fa, $35, $ca
	db $f2, $0f, $7e, $87, $2a, $c7, $2b, $c7, $2b, $c7, $6f, $83, $ce, $03, $0a, $07
	db $0d, $fe, $3b, $fc, $3a, $fd, $77, $f9, $f7, $fb, $f6, $fb, $05, $fa, $35, $ca
	db $f2, $0f, $7e, $87, $aa, $c7, $ab, $c7, $ab, $c7, $6f, $83, $ce, $03, $0a, $07

; identical to US; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9400/$94f0/$95e0 (05:651d); unused here, the map animation code was removed
MapAnimTiles_World1B:
	db $01, $ff, $01, $ff, $07, $ff, $0c, $ff, $1c, $ff, $30, $ff, $0e, $e0, $24, $98
	db $01, $ff, $01, $ff, $07, $ff, $0c, $ff, $1c, $ff, $30, $ff, $0e, $e0, $24, $80
	db $01, $ff, $01, $ff, $07, $ff, $0c, $ff, $1c, $ff, $30, $ff, $0e, $e0, $3c, $80
	db $40, $38, $01, $00, $91, $60, $61, $e0, $06, $00, $af, $40, $6f, $e0, $2f, $00
	db $48, $30, $71, $00, $01, $00, $81, $60, $66, $e0, $2f, $00, $af, $40, $6f, $e0
	db $08, $00, $11, $60, $f1, $00, $01, $00, $86, $60, $6f, $e0, $2f, $00, $af, $40
	db $26, $c0, $e5, $60, $03, $00, $38, $00, $44, $38, $05, $38, $7f, $80, $c3, $a0
	db $66, $00, $25, $c0, $33, $70, $00, $00, $44, $38, $05, $38, $7f, $80, $c3, $a0
	db $66, $e0, $25, $00, $93, $60, $44, $38, $00, $00, $05, $38, $7f, $80, $c3, $a0

; identical to US; uncompressed 2bpp; 2 frames x 2 tiles for $88e0 (05:6562); unused here, the map animation code was removed
MapAnimTiles_World1C:
	db $f1, $00, $1d, $60, $08, $15, $1d, $00, $18, $05, $18, $05, $1d, $00, $19, $84
	db $74, $01, $f5, $00, $cd, $00, $0d, $00, $8d, $00, $9d, $00, $fd, $00, $55, $00
	db $f1, $00, $1d, $60, $08, $15, $5d, $40, $58, $45, $58, $45, $5d, $40, $19, $84
	db $74, $01, $f5, $00, $cd, $00, $2d, $20, $ad, $20, $9d, $00, $fd, $00, $55, $00

; identical to US; uncompressed 2bpp; 2 frames x 3 tiles for $9410/$94e0 (05:6592); unused here, the map animation code was removed
MapAnimTiles_World2:
	db $f9, $02, $cd, $30, $fc, $00, $c7, $18, $c2, $05, $87, $40, $86, $41, $c6, $01
	db $b4, $00, $34, $00, $5c, $00, $7c, $00, $32, $40, $42, $00, $22, $40, $26, $40
	db $87, $40, $46, $e1, $e4, $f1, $e9, $f0, $fd, $f8, $fe, $f8, $fc, $ff
	db $ff, $ff, $f9, $02, $cd, $30, $fc, $00, $e7, $38, $fa, $3d, $bf, $78, $be, $79
	db $fe, $39, $b4, $00, $34, $00, $5c, $00, $7c, $00, $3e, $4c, $5e, $1c, $3e, $5c
	db $3e, $58, $bf, $78, $5e, $f9, $ec, $f9, $e9, $f0, $fd, $f8, $fe, $f8, $fc, $ff
	db $ff, $ff

; identical to US; uncompressed 2bpp; 3 frames x 2 tiles, world maps 2, 3 and 4 (05:6669); unused here, the map animation code was removed
MapAnimTiles_SharedC:
	db $3e, $ff, $e7, $ff, $00, $ff, $55, $ee, $e6, $bb, $f6, $ab, $fa, $af, $fb, $8c
	db $7f, $aa, $6f, $ba, $6e, $b3, $e6, $bb, $f6, $ab, $fa, $af, $fb, $8c, $99, $ee
	db $3e, $ff, $e7, $ff, $00, $ff, $fa, $af, $6f, $ba, $6e, $b3, $e6, $bb, $f6, $ab
	db $fa, $af, $fb, $8c, $99, $ee, $7f, $aa, $6f, $ba, $6e, $b3, $e6, $bb, $f6, $ab
	db $3e, $ff, $e7, $ff, $00, $ff, $fa, $af, $fb, $8c, $99, $ee, $7f, $aa, $6f, $ba
	db $6e, $b3, $e6, $bb, $f6, $ab, $fa, $af, $fb, $8c, $99, $ee, $7f, $aa, $6f, $ba

; identical to US; 136 entries x 2 bytes indexed by sprite id; four nibbles n give the box extents: byte 0 low/high = right/left (swapped when facing the other way), byte 1 = the two vertical extents; e
SpriteHitboxes:
	db $11, $10, $22, $80, $11, $00, $13, $20, $22, $80, $42, $32, $11, $51, $22, $70
	db $33, $60, $22, $00, $32, $11, $22, $60, $a7, $52, $11, $20, $22, $60, $22, $30
	db $11, $25, $00, $00, $11, $60, $00, $00, $22, $10, $00, $11, $22, $80, $62, $06
	db $22, $20, $10, $44, $22, $00, $22, $00, $00, $00, $44, $06, $21, $88, $00, $00
	db $11, $00, $22, $30, $22, $60, $22, $60, $22, $60, $22, $60, $22, $61, $22, $60
	db $20, $60, $20, $60, $23, $60, $22, $60, $22, $40, $22, $40, $00, $00, $00, $00
	db $22, $10, $11, $11, $33, $31, $22, $60, $00, $00, $11, $11, $22, $22, $22, $00
	db $22, $22, $22, $00, $11, $11, $11, $22, $00, $00, $22, $00, $14, $24, $22, $60
	db $21, $60, $22, $60, $22, $60, $22, $60, $22, $21, $22, $06, $22, $80, $22, $60
	db $22, $40, $20, $60, $20, $60, $23, $60, $55, $50, $22, $60, $22, $60, $22, $60
	db $11, $00, $22, $60, $22, $30, $34, $60, $34, $60, $45, $62, $22, $40, $22, $40
	db $22, $60, $22, $60, $22, $60, $22, $60, $22, $60, $22, $41, $22, $41, $22, $40
	db $22, $61, $22, $31, $22, $80, $22, $40, $11, $24, $08, $11, $ff, $00, $00, $00
	db $22, $a0, $23, $72, $11, $20, $44, $11, $33, $40, $11, $11, $11, $11, $00, $00
	db $22, $20, $11, $11, $00, $00, $00, $00, $22, $60, $00, $00, $22, $a0, $43, $80
	db $43, $80, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $20, $00, $00, $00, $00, $22, $ff, $22, $20, $22, $20, $24, $60

; identical to US; 12 bytes, one per metatile set, stored in hFFF8: 0 none, 1 waterfall (05:4724), 2 moving rope (05:46ef) (00:309c)
MetatileSetAnimTypes:
	db $00, $00, $00, $00, $00, $00, $00, $01, $00, $02, $00, $00

; unused, leftover bytes
Bank1fTextAlign:
	db $c0, $ff, $20, $cf, $00, $af, $00, $ff, $26, $f9, $12, $fd, $00, $df, $20, $ff
	db $65, $ff, $08, $de, $02, $f9, $04, $ff, $08, $be, $14, $7b, $00, $ff, $23, $db
	db $a2, $ff, $06, $ff, $00, $79, $00, $ff, $22, $7f, $20, $c7, $02, $7f, $00, $ff
	db $a9, $bf, $01, $af, $00, $de, $10, $be, $80, $ad, $00, $f9, $00, $cf, $50, $ff
	db $78, $bf, $28, $ff, $00, $bb, $00, $7f, $02, $a6, $40, $ff, $34, $ff, $00, $ff
	db $fb, $ff, $c0, $fe, $10, $ff, $00, $bf, $00, $fb, $80, $f7, $c0, $ff, $00, $ff
	db $a3, $7f, $88, $fd, $41, $fb, $01, $fe, $00, $eb, $9c, $bf, $00, $ff
	db $80, $ff, $20, $ff, $49, $bf, $45, $d5, $02, $ff, $01, $ef, $58, $df, $04, $7f
	db $50, $ef, $d8, $cb, $2b, $fc, $a0, $fd, $40, $db, $00, $9f, $41, $ff
	db $48, $fd, $b2, $fe, $02, $f6, $29, $ff
	db $94, $bb, $00, $ff, $49, $bf, $05, $e7, $dd, $cc, $00, $ff, $04, $f5, $00, $bf
	db $00, $ff, $20, $df, $05, $fb, $00, $fc, $00, $f7, $a0, $7c, $10, $df, $41, $fd
	db $00, $ef, $00, $37, $90, $ff, $22, $ff, $4e, $f7, $05, $bf, $12, $fd, $01, $f5
	db $08, $bf, $02, $cf, $24, $fd, $00, $ff, $01, $7d, $25, $fd, $00, $f6, $22, $ff
	db $41, $ae, $24, $bd, $01, $bf, $00, $f5, $00, $7f, $08, $fe

; bc=text, d=first tile, hl=VRAM: expands the text on the first call, then uploads one character per call; wC5C0 = state
TypeTextChar_JP:
	ld a, [wParticleSpawnX]
	and a, a
	jr z, .l560b_jpproto
	dec a
	ld [wParticleSpawnX], a
	ret
.l560b_jpproto:
	ld a, [wTextPrintState_JPProto]
	cp a, $01
	jp z, .l5693_jpproto
	and a, a
	ret z
	ld b, $90
	call WaitForScanline
	ld hl, wParticleRise
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, wTimeAttackAllBeaten
	ld a, [wCardGameWon]
	inc a
	ld [wCardGameWon], a
	add a, e
	jr nc, .l562e_jpproto
	inc d
.l562e_jpproto:
	ld e, a
	ld a, [de]
	cp a, $fe
	jr nz, .l563a_jpproto
	xor a, a
	ld [wTextPrintState_JPProto], a
	jr .l568f_jpproto
.l563a_jpproto:
	cp a, $ff
	jr nz, .l565c_jpproto
	ld a, l
	and a, $e0
	add a, $20
	and a, a
	jr nz, .l5647_jpproto
	inc h
.l5647_jpproto:
	ld l, a
	ld a, [wCardGameWon]
	and a, $e0
	add a, $20
	ld [wCardGameWon], a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	jr .l568f_jpproto
.l565c_jpproto:
	ld [hl+], a
	ld b, a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	ld a, b
	and a, $0f
	swap a
	ld l, a
	ld a, b
	and a, $f0
	swap a
	add a, $80
	ld h, a
	ld a, [wCollisionColumn]
	ld c, a
	ld a, b
	sub a, c
	ld b, $00
	ld c, a
	push hl
	ld hl, wTextGlyphTiles_JPProto
	ld d, $10
.l5683_jpproto:
	add hl, bc
	dec d
	jr nz, .l5683_jpproto
	ld b, h
	ld c, l
	pop hl
	ld d, $01
	call CopyTiles
.l568f_jpproto:
	call UpdateSound
	ret
.l5693_jpproto:
	push bc
	push de
	push hl
	call ClearDialogueRows_JP
	pop hl
	pop de
	pop bc
	push hl
	ld hl, wMapRowPointers
.l56a0_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l56b2_jpproto
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l56a0_jpproto
	inc h
	jr .l56a0_jpproto
.l56b2_jpproto:
	cp a, $fe
	jr z, .l56ba_jpproto
	add a, d
	ld [hl+], a
	jr .l56a0_jpproto
.l56ba_jpproto:
	ld [hl+], a
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JPProto
.l56c2_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l56d7_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l56c2_jpproto
.l56d7_jpproto:
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $02
	ld [wTextPrintState_JPProto], a
	ret

; same text format, whole text at once
DrawWholeText_JP:
	ld a, [wTextPrintState_JPProto]
	cp a, $02
	jr z, .l56f4_jpproto
	and a, a
	ret z
	jp ClearTextRows_JP
.l56f4_jpproto:
	push hl
	call ExpandText_JP
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	jp UploadText_JP

; font + character code * 16
GetGlyphAddress_JP:
	push bc
	ld c, a
	swap a
	and a, $0f
	ld b, a
	ld a, c
	swap a
	and a, $f0
	ld c, a
	ld hl, JapaneseFont
	add hl, bc
	pop bc
	ret

; copies one 16-byte glyph
CopyGlyph_JP:
	push bc
	ld b, $04
.l571c_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l571c_jpproto
	pop bc
	ret

; layout bytes to $C600, unique glyph tiles to $D200
ExpandText_JP:
	ld hl, wMapRowPointers
.l5730_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l5741_jpproto
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l5730_jpproto
	inc h
	jr .l5730_jpproto
.l5741_jpproto:
	cp a, $fe
	jr z, .l5749_jpproto
	add a, d
	ld [hl+], a
	jr .l5730_jpproto
.l5749_jpproto:
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JPProto
.l5750_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l5765_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l5750_jpproto
.l5765_jpproto:
	ret

; clears the row buffer at $C600 and uploads it
ClearTextRows_JP:
	push hl
	ld a, $02
	ld [wTextPrintState_JPProto], a
	ld hl, wMapRowPointers
	ld e, $08
	xor a, a
.l5772_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l5772_jpproto
	ld hl, wMapRowPointers
	ld d, $00
	pop bc
	ld e, $04
	jp QueueTileTransfer

; clears $60 bytes of the row buffer at $C660
ClearDialogueRows_JP:
	push hl
	ld hl, wDialogueRows_JPProto
	ld e, $0c
	xor a, a
.l578f_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l578f_jpproto
	ld a, $02
	ld [wTextPrintState_JPProto], a
	ld hl, wDialogueRows_JPProto
	ld d, $00
	pop bc
	ld e, $09
	jp QueueTileTransfer

; queues the glyph tiles for $8df0 and the text rows
UploadText_JP:
	ld a, [wTextPrintState_JPProto]
	cp a, $02
	ret nz
	push bc
	ld hl, wTextGlyphTiles_JPProto
	ld bc, $8df0
	ld d, $00
	ld a, [wParticleType]
	ld e, a
	call QueueTileTransfer
	pop bc
	push af
	ld hl, wMapRowPointers
	ld d, $00
	ld e, $04
	call QueueTileTransfer
	pop bc
	and a, a
	ret nz
	ld a, b
	and a, a
	ret nz
	ld [wTextPrintState_JPProto], a
	ret

; glyph list ($ff), then tile rows ($ff between rows, $fe end); wDEAB = columns added on each new row
DrawTextBlock_JP:
	push bc
.l57d7_jpproto:
	ld a, [hl+]
	cp a, $ff
	jr z, .l57e6_jpproto
	push hl
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	pop hl
	jr .l57d7_jpproto
.l57e6_jpproto:
	pop de
	ld a, [wTemp]
	ld b, a
.l57eb_jpproto:
	ld a, [hl+]
	cp a, $fe
	ret z
	cp a, $ff
	jr z, .l57f7_jpproto
	ld [de], a
	inc de
	jr .l57eb_jpproto
.l57f7_jpproto:
	ld a, e
	and a, $e0
	add a, $20
	jr nc, .l57ff_jpproto
	inc d
.l57ff_jpproto:
	add a, b
	ld e, a
	jr .l57eb_jpproto

; single byte between the code and the first text; no reference found
TextEngineTailByte:
	db $c9

; text: layout, $fe, glyph codes, $ff: クマさんのお店
Name_SheepyShop:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $57, $0a, $2c, $17, $04, $8a
	db $ff

; text: layout, $fe, glyph codes, $ff: リンクリーのかくれが
Name_WrinklyRefuge:
	db $00, $01, $02, $00, $03, $04, $05, $06, $07, $08, $ff, $fe, $5b, $60, $48, $76
	db $17, $05, $07, $28, $2d, $ff

; text: layout, $fe, glyph codes, $ff: 赤いふなつきば
Name_RedWharf:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $8b, $01, $1a, $14, $11, $06, $3a
	db $ff

; text: layout, $fe, glyph codes, $ff: バッザーの湖
Name_SeabedShanty:
	db $00, $01, $02, $03, $04, $05, $ff, $fe, $69, $73, $83, $76, $17, $a1, $ff

; text: layout, $fe, glyph codes, $ff: フォードノックス
Name_FordKnocks:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $56, $72, $76, $68, $55, $73
	db "HM", $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル
Name_TotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $03, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a
	db $44, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ
Name_KocoChannel:
	db $00, $00, $01, $02, $03, $04, $ff, $fe, $4a, $17, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: 命がけのリフト
Name_LiftshaftLottery:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $90, $2d, $08, $17, $5b, $56, $53
	db $ff

; text: layout, $fe, glyph codes, $ff: みさきのばんにん@バーボス
Name_BarbosBastion:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1e
	db $0a, $06, $17, $3a, $2c, $15, $2c, $cf, $69, $76, $6c, $4d, $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森
Name_CoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $fe, $4b, $60, $63, $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: ミンキーのいたずら
Name_MinkyMischief:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $58, $60, $47, $76, $17
	db $01, $0f, $34, $25, $ff

; text: layout, $fe, glyph codes, $ff: クラスプロープ
Name_JettyJitters:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $5a, $4d, $6d, $5e, $76, $6d
	db $ff

; text: layout, $fe, glyph codes, $ff: とめられない@とまらない
Name_BlackIceBlitz:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $13, $20
	db $25, $28, $14, $01, $cf, $13, $1d, $25, $14, $01, $ff

; text: layout, $fe, glyph codes, $ff: かわべの大あばれ
Name_RiverbankRiot:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $05, $2a, $3d, $17, $93, $00
	db $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや
Name_MillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $4d, $4a
	db $76, $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $ff

; text: layout, $fe, glyph codes, $ff: ゆきのかいじん@ブリーク
Name_BleakMagic:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $23, $06
	db $17, $05, $01, $33, $2c, $cf, $6b, $5b, $76, $48, $ff

; text: layout, $fe, glyph codes, $ff: タルでたきのぼり
Name_RocketeerRally:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $38, $0f, $06, $17
	db $3e, $26, $ff

; text: layout, $fe, glyph codes, $ff: クラクラがけっぷち
Name_VertigoVerge:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5a, $48, $5a, $2d
	db $08, $3f, $cd, $10, $ff

; text: layout, $fe, glyph codes, $ff: ゆきやまのおとし穴
Name_PolarPitfalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $23, $06, $22, $1d, $17
	db $04, $13, $0b, $94, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ
Name_SurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $06, $07, $ff, $fe, $19, $42, $02, $20
	db $2c, $17, $68, $47, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ
Name_TundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a
	db $ff

; text: layout, $fe, glyph codes, $ff: レッドウッドで大あばれ
Name_RedwoodRampage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $5d, $73, $68
	db $45, $73, $68, $38, $93, $00, $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: どくグモ@アリック
Name_ArichAttack:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $39, $07, $61, $ce, $cf
	db "C[sH", $ff

; text: layout, $fe, glyph codes, $ff: きけんなジャングル
Name_JungleJeopardy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $06, $08, $2c, $14, $64
	db $74, $60, $61, $5c, $ff

; text: layout, $fe, glyph codes, $ff: 足元にきをつけろ
Name_FootlooseFalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $95, $96, $15, $06, $2b, $11
	db $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ
Name_DeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $fe, $a1, $17, $20, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン
Name_KarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $56
	db $70, $44, $43, $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $ff

; text: layout, $fe, glyph codes, $ff: 木のぼり大さくせん
Name_SimianShimmy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $b2, $17, $3e, $26, $93
	db $0a, $07, $0d, $2c, $ff

; text: layout, $fe, glyph codes, $ff: 雨のロッククライミング
Name_RockfaceChase:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $99, $17, $5e
	db "sHHZDX`a", $ff

; text: layout, $fe, glyph codes, $ff: ふくしゅうのマシン@カオス
Name_KrazyKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1a
	db $07, $0b, $41, $02, $17, $57, $4c, $60, $cf, $46, $bd, $4d, $ff

; text: layout, $fe, glyph codes, $ff: とこなつのタイトロープ
Name_TropicalTightropes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $13, $09, $14
	db $11, $17, $4f, $44, $53, $5e, $76, $6d, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ
Name_ClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $48, $5b
	db $56, $53, $73, $6d, $cf, $48, $5b, $4f, $76, $65, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ
Name_RicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $14, $2d, $28, $15, $ba
	db $2b, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: タルタルパニック
Name_BazukaBombard:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $4f, $5c, $cc, $d0
	db $73, $48, $ff

; text: layout, $fe, glyph codes, $ff: ブリキ山のちかすいろ
Name_UglyDucting:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $6b, $5b, $47, $9a
	db $17, $10, $05, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: おばけタルのどうくつ
Name_StalagmiteFrights:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $04, $3a, $08, $4f
	db $5c, $17, $39, $02, $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: たいけつ!!クルール
Name_KRoolDuel:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $0f, $01, $08, $11
	db $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター
Name_WhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $66, $48, $53, $4a, $76, $4d
	db $4f, $76, $ff

; text: layout, $fe, glyph codes, $ff: クチャカのぎゃくしゅう
Name_KuchukaKarnage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $48, $50, $74
	db $46, $17, $2e, $40, $07, $0b, $41, $02, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう
Name_HauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $ff

; text: layout, $fe, glyph codes, $ff: エリーといっしょ
Name_RainforestRumble:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $d1, $5b, $76, $13, $01, $3f
	db $0b, $42, $ff

; text: layout, $fe, glyph codes, $ff: タルストリート
Name_BarrelBoulevard:
	db $00, $01, $02, $03, $04, $05, $03, $ff, $fe, $4f, $5c, $4d, $53, $5b, $76, $ff

; text: layout, $fe, glyph codes, $ff: ぶきみなどうくつ
Name_GhoulishGrotto:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $3c, $06, $1e, $14, $39, $02
	db $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: さいごのたいけつ!!クルール
Name_KRoolsLastStand:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $fe
	db $0a, $01, $31, $17, $0f, $01, $08, $11, $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: コットントップみさき
Name_CapeCodswallop:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $4a, $73, $53, $60
	db $53, $73, $6d, $1e, $0a, $06, $ff

; text: layout, $fe, glyph codes, $ff: クレミス大へいげん
Name_PrimatePlains:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5d, $58, $4d, $93
	db $1b, $01, $30, $2c, $ff

; text: layout, $fe, glyph codes, $ff: クレムウッドの森
Name_BlackforestPlateau:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $48, $5d, $59, $45, $73, $68
	db $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: オランガタンガ湖
Name_GreatApeLakes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $bd, $5a, $60, $ca, $4f, $60
	db $ca, $a1, $ff

; text: layout, $fe, glyph codes, $ff: ブリキのけいこく
Name_TinCanValley:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $6b, $5b, $47, $17, $08, $01
	db $09, $07, $ff

; text: layout, $fe, glyph codes, $ff: ロストワールド
Name_TheLostWorld:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5e, $4d, $53, $5f, $76, $5c, $68
	db $ff

; text: layout, $fe, glyph codes, $ff: うわーっ!きみのポケット / ふくらんでるな / トランプする?
TextPlayCards:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $ff, $fe, $02, $2a
	db $76, $3f, $81, $06, $1e, $17, $6f, $49, $73, $53, $1a, $07, $25, $2c, $38, $27
	db $14, $53, $5a, $60, $6d, $0c, $27, $82, $ff

; text: layout, $fe, glyph codes, $ff: さいふのひもが / かたいやつだな / べつにかまわないけどさ
TextKeepingTightGrip:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $0a, $01, $1a
	db $17, $19, $21, $2d, $05, $0f, $01, $22, $11, $37, $14, $3d, $11, $15, $05, $1d
	db $2a, $14, $01, $08, $39, $0a, $ff

; text: layout, $fe, glyph codes, $ff: ああ、ざんねん / またチャレンジしてね!
TextCardsLost:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $fe, $00, $00, $84, $32, $2c, $16, $2c, $1d, $0f, $50, $74
	db $5d, $60, $64, $0b, $12, $16, $81, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚で@また / プレーできるよ / ぼくだって生活かかっているんだよ!
TextPlayAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $ff, $fe, $4a, $44, $60, $c5, $ab, $38, $cf, $1d, $0f, $6d, $5d
	db $76, $38, $06, $27, $24, $3e, $07, $37, $3f, $12, $9f, $a0, $05, $05, $3f, $12
	db $01, $27, $2c, $37, $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: なかなかうまいじゃないか / さて、きみのために何を / あつめてあげられるかな
TextCardsWon:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $ff, $fe, $14, $05, $14, $05, $02, $1d, $01, $33, $40, $14
	db $01, $05, $0a, $12, $84, $06, $1e, $17, $0f, $20, $15, $bb, $2b, $00, $11, $20
	db $12, $00, $30, $25, $28, $27, $05, $14, $ff

; text: layout, $fe, glyph codes, $ff: たったの@@秒で / できたようだな!
TextCardsTime:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $fe, $0f, $3f, $0f, $17, $cf, $cf, $bc, $38, $38, $06, $0f, $24, $02
	db $37, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: そんなにはやくできたのを / みたことがない!
TextCardsRecord:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $0e, $2c, $14, $15, $18, $22, $07, $38, $06
	db $0f, $17, $2b, $1e, $0f, $09, $13, $2d, $14, $01, $81, $ff

; text: layout, $fe, glyph codes, $ff: きろくをやぶったようだな / タイトルで@上上下左右と / 入力しよう
TextCheatCode:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $ff, $18, $19, $1a, $1b, $1c, $ff
	db $fe, $06, $29, $07, $2b, $22, $3c, $3f, $0f, $24, $02, $37, $14, $4f, $44, $53
	db $5c, $38, $cf, $85, $85, $86, $87, $88, $13, $be, $bf, $0b, $24, $02, $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル / 左に行って / ジャンプするんだ
HintTotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $11, $12, $13, $14, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a, $44
	db $5c, $87, $15, $89, $3f, $12, $64, $74, $60, $6d, $0c, $27, $2c, $37, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ / スクイッターをみつけて / 左に向かえ
HintKocoChannel:
	db $00, $01, $02, $03, $04, $05, $ff, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $11, $12, $13, $14, $15, $ff, $fe, $4a, $4a, $17, $0c, $01, $29
	db $4d, $48, $44, $73, $4f, $76, $2b, $1e, $11, $08, $12, $87, $15, $a3, $05, $03
	db $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森 / Oの文字の下を / 行け
HintCoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d
	db $ff, $fe, $4b, $60, $63, $17, $9b, $7d, $17, $a4, $a5, $17, $86, $2b, $89, $08
	db $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや / コインからはなれて / 右に行け
HintMillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $ff, $fe, $4d, $4a, $76
	db $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $4a, $44, $60, $05, $25, $18, $14
	db $28, $12, $88, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ / スタートから / 左に行け
HintTundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a, $4d, $4f, $76, $53
	db $05, $25, $87, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ / KOをかくまえに / おちろ
HintSurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $ff, $fe, $19, $42, $02, $20, $2c, $17, $68
	db $47, $68, $47, $7c, $7d, $2b, $05, $07, $1d, $03, $15, $04, $10, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ / Oの文字のところを / 右にまがれ
HintDeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $ff, $fe, $a1, $17, $20, $01, $29, $7d, $17, $a4, $a5
	db $17, $13, $09, $29, $2b, $88, $15, $1d, $2d, $28, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン / これはちょっと / むずかしいよ
HintKarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $14, $15, $16, $17, $18, $19, $ff, $fe, $56, $70
	db $44, $43, $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $09, $28, $18, $10, $42
	db $3f, $13, $1f, $34, $05, $0b, $01, $24, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ / ほしがみえるまえに / ころべ
HintRicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $ff, $fe, $14, $2d, $28, $15, $ba, $2b, $11
	db $08, $29, $1c, $0b, $2d, $1e, $03, $27, $1d, $03, $15, $09, $29, $3d, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ / Gをみつけて / 左に向かえ
HintClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $ff, $fe, $48, $5b, $56, $53, $73
	db $6d, $cf, $48, $5b, $4f, $76, $65, $7a, $2b, $1e, $11, $08, $12, $87, $15, $a3
	db $05, $03, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター / さいしょに目にするものの / もっと先にむかえ
HintWhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $14, $15, $16, $17, $18, $19, $1a, $1b, $ff, $fe
	db $66, $48, $53, $4a, $76, $4d, $4f, $76, $0a, $01, $0b, $42, $15, $a6, $15, $0c
	db $27, $21, $17, $17, $21, $3f, $13, $a7, $15, $1f, $05, $03, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう / クルーシャのあたまの / 上をみろ
HintHauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $48, $5c, $76, $4c
	db $74, $17, $00, $0f, $1d, $17, $85, $2b, $1e, $29, $ff

; text: layout, $fe, glyph codes, $ff: あく友コングたちじゃないか! / 何だい、いったい!
TextBearGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $fe, $00, $07, $a8, $4a, $60, $61
	db $0f, $10, $33, $40, $14, $01, $05, $81, $bb, $37, $01, $84, $01, $3f, $0f, $01
	db $81, $ff

; text: layout, $fe, glyph codes, $ff: ずいぶんといえから / とおくに来たもんだな / どうしたんだい?
TextBearGreeting2:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $34
	db $01, $3c, $2c, $13, $01, $03, $05, $25, $13, $04, $07, $15, $b5, $0f, $21, $2c
	db $37, $14, $39, $02, $0b, $0f, $2c, $37, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: 役に立つじょうほうがあるんだけど / どうだい、コイン2枚 / つかう気はあるかい?
TextSellHint:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e, $0f
	db $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $ff, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $22, $23, $ff, $fe, $a9, $15, $aa, $11, $33, $42, $02, $1c
	db $02, $2d, $00, $27, $2c, $37, $08, $39, $39, $02, $37, $01, $84, $4a, $44, $60
	db $c2, $ab, $11, $05, $02, $ba, $18, $00, $27, $05, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚でしんテレポートの / テストドライブができるよ
TextSellTeleport:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $ff, $fe, $4a, $44, $60
	db $c5, $ab, $38, $0b, $2c, $52, $5d, $6f, $76, $53, $17, $52, $4d, $53, $68, $5a
	db $44, $6b, $2d, $38, $06, $27, $24, $ff

; text: layout, $fe, glyph codes, $ff: よっしゃ!さあのった! / けぶかいアトムにさようならしな!
TextTeleportGo:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $24, $3f
	db $0b, $40, $81, $0a, $00, $17, $3f, $0f, $81, $08, $3c, $05, $01, $43, $53, $59
	db $15, $0a, $24, $02, $14, $25, $0b, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: ごめん、コングたち / こいつうごかなくなっちゃった / あとでトライして
TextTeleportBroken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $31, $20, $2c, $84, $4a, $60, $61, $0f, $10, $09, $01, $11, $02
	db $31, $05, $14, $07, $14, $3f, $10, $40, $3f, $0f, $00, $13, $38, $53, $5a, $44
	db $0b, $12, $ff

; text: layout, $fe, glyph codes, $ff: ボーナスコインを@@こ / みせてくれ!
TextNeedBonusCoins:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $fe, $6c, $76, $54, $4d, $4a, $44, $60, $2b, $cf, $cf, $09, $1e
	db $0d, $12, $07, $28, $81, $ff

; text: layout, $fe, glyph codes, $ff: @@?はい@@@@@@@いいえ
TextMenuYesNo:
	db $ff, $00, $00, $01, $02, $03, $04, $00, $00, $00, $00, $00, $00, $05, $06, $07
	db $ff, $fe, $cf, $d3, $18, $01, $cf, $01, $01, $03, $ff

; text: layout, $fe, glyph codes, $ff: およよ@ぎんこうにあったお金 / 全部つかっちゃったのか
TextNoCredit:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $04, $24, $24, $cf
	db $2e, $2c, $09, $02, $15, $00, $3f, $0f, $04, $af, $ad, $ae, $11, $05, $3f, $10
	db $40, $3f, $0f, $17, $05, $ff

; text: layout, $fe, glyph codes, $ff: ここをとおりかかったら、 / またよっていきな
TextPopInAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $09, $09, $2b, $13, $04, $26, $05, $05, $3f
	db $0f, $25, $84, $1d, $0f, $24, $3f, $12, $01, $06, $14, $ff

; text: layout, $fe, glyph codes, $ff: しんじられん! / やっかいなコングたちに / またやられちまった
TextKRoolBeaten:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $0b
	db $2c, $33, $25, $28, $2c, $81, $22, $3f, $05, $01, $14, $4a, $60, $61, $0f, $10
	db $15, $1d, $0f, $22, $25, $28, $10, $1d, $3f, $0f, $ff

; text: layout, $fe, glyph codes, $ff: この時計をもってきな / でもおれのタイムにはかてないけどね
TextKRoolWatches:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $09, $17
	db $b6, $b7, $2b, $21, $3f, $12, $06, $14, $38, $21, $04, $28, $17, $4f, $44, $59
	db $15, $18, $05, $12, $14, $01, $08, $39, $16, $ff

; text: layout, $fe, glyph codes, $ff: @@?セーブ@@@@@@やめる
TextMenuSaveLeave:
	db $ff, $00, $00, $07, $01, $02, $03, $08, $00, $00, $00, $00, $00, $04, $05, $06
	db $ff, $fe, $cf, $4e, $76, $6b, $22, $20, $27, $d3, $cf, $ff

; text: layout, $fe, glyph codes, $ff: ドンキーじゃないかい? / あれファンキーかな? / いや、ディディーよ!
TextWrinklyGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $68, $60, $47, $76, $33, $40, $14, $01, $05, $01, $82, $00, $28
	db $56, $70, $60, $47, $76, $05, $14, $82, $01, $22, $84, $67, $71, $67, $71, $76
	db $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: あのクレムリンのやつらから / 目をはなさないほうがいいわよ
TextWrinklySaved:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $00, $17
	db $48, $5d, $59, $5b, $60, $17, $22, $11, $25, $05, $25, $a6, $2b, $18, $14, $0a
	db $14, $01, $1c, $02, $2d, $01, $01, $2a, $24, $ff

; text block: glyph codes, $ff, tile rows, $fe: たったそれだけのコインでロストワールドに行けるとおもっているんだろ?はっ!大きなまちがいさかんがえなおしたらどうだいとろいやつだな
TextLostWorldGate1:
	db $0f, $3f, $0f, $0e, $28, $37, $08, $17, $4a, $44, $60, $38, $5e, $4d, $53, $5f
	db $76, $5c, $68, $15, $89, $08, $27, $13, $04, $21, $3f, $12, $01, $27, $2c, $37
	db $29, $82, $18, $3f, $81, $93, $06, $14, $1d, $10, $2d, $01, $0a, $05, $2c, $2d
	db $03, $14, $04, $0b, $0f, $25, $39, $02, $37, $01, $13, $29, $01, $22, $11, $37
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $92, $93, $ff, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $9e, $9f, $a0, $a1, $ff, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ff, $ad, $ae, $af, $b0, $b1, $b2, $b3, $b4, $b5, $b6, $b7, $b8, $b9, $ff
	db $ba, $bb, $bc, $bd, $be, $bf, $c0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: じょうできだ@みくびっていたようだなロストワールドへよく来たつかまえられるもんなら、つかまえてみな
TextLostWorldGate2:
	db $33, $42, $02, $38, $06, $37, $cf, $1e, $07, $3b, $3f, $12, $01, $0f, $24, $02
	db $37, $14, $5e, $4d, $53, $5f, $76, $5c, $68, $1b, $24, $07, $b5, $0f, $11, $05
	db $1d, $03, $25, $28, $27, $21, $2c, $14, $25, $84, $11, $05, $1d, $03, $12, $1e
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $ff, $92, $93, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $ff, $9e, $9f, $a0, $a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ad, $ae, $af, $b0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計を6こみつけて、おれとしょうぶしな
TextLostWorldGate3:
	db $b6, $b7, $2b, $c6, $09, $1e, $11, $08, $12, $84, $04, $28, $13, $0b, $42, $02
	db $3c, $0b, $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $ff, $8a
	db $8b, $8c, $8d, $8e, $8f, $90, $91, $92, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計を6こみつけたのだなじゅうぶんつよいとおもうなら、かかってこい
TextLostWorldGate4:
	db $b6, $b7, $2b, $c6, $09, $1e, $11, $08, $0f, $17, $37, $14, $33, $41, $02, $3c
	db $2c, $11, $24, $01, $13, $04, $21, $02, $14, $25, $84, $05, $05, $3f, $12, $09
	db $01, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $ff, $8c
	db $8d, $8e, $8f, $90, $91, $92, $93, $94, $95, $96, $97, $98, $99, $9a, $ff, $9b
	db $9c, $9d, $9e, $9f, $a0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: おめでとう、ゲームしゅうりょう
TextTimeAttackComplete:
	db $04, $20, $38, $13, $02, $84, $62, $76, $59, $0b, $41, $02, $26, $42, $02, $ff
	db $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6a, $6b, $6c, $6d, $6e, $ff
	db $fe

; text block: glyph codes, $ff, tile rows, $fe: はとばこやゆきやま川サンゴ木がけこうばたきほら穴ジャングルちかどうゲームにもどるさいごのタイム
TextTimeAttackCourses:
	db $18, $13, $3a, $09, $22, $23, $06, $22, $1d, $92, $4b, $60, $63, $b2, $2d, $08
	db $09, $02, $3a, $0f, $06, $1c, $25, $94, $64, $74, $60, $61, $5c, $10, $05, $39
	db $02, $62, $76, $59, $15, $21, $39, $27, $0a, $01, $31, $17, $4f, $44, $59, $ff
	db $30, $31, $32, $ff, $33, $34, $ff, $35, $36, $37, $38, $ff, $39, $ff, $3a, $3b
	db $3c, $ff, $3d, $ff, $3e, $3f, $ff, $40, $41, $42, $ff, $43, $44, $ff, $45, $46
	db $47, $ff
	db "HIJKL", $ff
	db "MNOP", $ff
	db "QRSTUVW", $ff
	db $fe

; text: layout, $fe, glyph codes, $ff: わるいやつらをやっつけろ
TextBashTheBaddies:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $2a, $27
	db $01, $22, $11, $25, $2b, $22, $3f, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: ほしをあつめよう!
TextCollectTheStars:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $1c, $0b, $2b, $00, $11
	db $20, $24, $02, $81, $ff

; text: layout, $fe, glyph codes, $ff: コインをさがせ!!
TextFindTheToken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $4a, $44, $60, $2b, $0a
	db $2d, $0d, $81, $81, $ff

; text block for the delete-game prompt (glyph codes, tile rows)
TextEraseGamePrompt:
	db $cf, $62, $76, $59, $2b, $08, $0c, $4d, $4f, $76, $53, $2b, $b3, $0b, $12, $08
	db $3f, $12, $01, $ff, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b
	db $0c, $0d, $0e, $0f, $10, $11, $12, $ff, $fe

; glyphs $00-$7e to $9010, $7f and up to $8800, blank tile at $9000
LoadKanaFont_JP:
	ld hl, JapaneseFont_From7f
	ld de, $8800
	ld bc, $00fe
.l65a8_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65a8_jpproto
	ld de, $9000
	ld b, $10
	xor a, a
.l65c9_jpproto:
	ld [de], a
	inc de
	dec b
	jr nz, .l65c9_jpproto
	ld hl, JapaneseFont
	ld b, $fe
.l65d3_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65d3_jpproto
	ret

; unused, leftover bytes
Bank1fFontAlign:
	baserom $0011

; 212 uncompressed 2bpp tiles: kana, letters, kanji, digits; code = tile index
JapaneseFont:
	asset "JapaneseFont"

; the same font from tile $7f on, loaded to $8800
JapaneseFont_From7f:
	baserom $0550

; unused, leftover bytes
Bank1fPadding:
	baserom_rest
ELIF _JP

; identical to US; uncompressed 2bpp; 1 tile, particle for weather type 0, copied to $8e00 (05:4cd2)
WeatherTile_Snow:
	db $00, $08, $08, $2a, $08, $00, $3e, $6b, $08, $00, $08, $2a, $00, $08, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, particle for other weather types, copied to $8e00 (05:4cdb)
WeatherTile_Rain:
	db $04, $00, $0c, $00, $14, $08, $24, $18, $14, $38, $2c, $10, $18, $00, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, bubble for $8e10 in stages with water, used when hSGBFlag = 0 (00:3124)
BubbleTile_SGB:
	db $00, $00, $00, $1c, $08, $2a, $04, $26, $00, $22, $00, $1c, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, lighter bubble used when hSGBFlag != 0 (00:312c)
BubbleTile_DMG:
	db $00, $00, $1c, $00, $22, $08, $22, $04, $22, $00, $1c, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 26 tiles A-Z (copied by 00:3724)
FontLetters:
	db $18, $18, $3c, $3c, $7e, $66, $77, $66, $7f, $7e, $77, $66, $77, $66, $33, $00
	db $7c, $7c, $7e, $66, $77, $66, $7f, $7c, $7e, $66, $77, $66, $7f, $7c, $3e, $00
	db $3c, $3c, $7e, $66, $7f, $66, $73, $60, $76, $66, $77, $66, $3f, $3c, $1e, $00
	db $7c, $7c, $7e, $66, $77, $66, $77, $66, $77, $66, $77, $66, $7f, $7c, $3e, $00
	db $7e, $7e, $7f, $60, $70, $60, $78, $78, $7c, $60, $70, $60, $7f, $7e, $3f, $00
	db $7e, $7e, $7f, $60, $70, $60, $78, $78, $7c, $60, $70, $60, $70, $60, $30, $00
	db $3c, $3c, $7e, $66, $77, $66, $73, $60, $76, $66, $7f, $66, $3f, $3e, $1f, $00
	db $66, $66, $77, $66, $77, $66, $7f, $7e, $7f, $66, $77, $66, $77, $66, $33, $00
	db $3c, $3c, $1e, $18, $1c, $18, $1c, $18, $1c, $18, $1c, $18, $3c, $3c, $1e, $00
	db $3c, $3c, $1e, $18, $1c, $18, $1c, $18, $1c, $18, $7c, $58, $7c, $70, $38, $00
	db $76, $66, $7f, $6e, $7f, $7c, $7e, $78, $7c, $7c, $7e, $6e, $7f, $66, $37, $00
	db $60, $60, $70, $60, $70, $60, $70, $60, $70, $60, $7e, $7e, $7f, $7e, $3f, $00
	db $e6, $c6, $ff, $ee, $ff, $fe, $ff, $d6, $f7, $c6, $e7, $c6, $e7, $c6, $63, $00
	db $66, $66, $77, $76, $7f, $76, $7f, $7e, $7f, $6e, $7f, $6e, $7f, $66, $37, $00
	db $3c, $3c, $7e, $66, $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $3e, $00
	db $7c, $7c, $7e, $66, $77, $66, $77, $66, $7e, $7c, $7c, $60, $70, $60, $30, $00
	db $3c, $3c, $7e, $66, $77, $66, $77, $66, $77, $66, $7f, $6e, $3f, $3e, $3f, $00
	db $7c, $7c, $7e, $66, $77, $66, $7f, $7c, $7f, $66, $77, $66, $77, $66, $33, $00
	db $3c, $3c, $7e, $66, $76, $60, $3f, $3c, $3f, $06, $77, $66, $3e, $3c, $1e, $00
	db $7e, $7e, $7f, $7e, $3f, $18, $1c, $18, $1c, $18, $1c, $18, $1c, $18, $0c, $00
	db $66, $66, $77, $66, $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $1e, $00
	db $66, $66, $77, $66, $77, $66, $77, $66, $3e, $3c, $3e, $3c, $1c, $18, $08, $00
	db $c6, $c6, $e7, $c6, $e7, $c6, $ff, $d6, $ff, $fe, $ff, $ee, $ef, $c6, $67, $00
	db $66, $66, $77, $66, $7f, $66, $3f, $3c, $7e, $7e, $7f, $66, $77, $66, $33, $00
	db $66, $66, $77, $66, $3f, $3c, $3e, $3c, $1e, $18, $1c, $18, $1c, $18, $0c, $00
	db $7e, $7e, $7f, $7e, $3f, $0c, $1e, $18, $3c, $30, $7e, $7e, $7f, $7e, $3f, $00

; identical to US; uncompressed 2bpp; 10 tiles 0-9 (copied by 00:3743; single digits by 05:4604)
FontDigits:
	db $3c, $3c, $7e, $66, $77, $66, $77, $66, $77, $66, $77, $66, $3f, $3c, $3e, $00
	db $18, $18, $3c, $38, $3c, $18, $1c, $18, $1c, $18, $3c, $3c, $3e, $3c, $3e, $00
	db $3c, $3c, $7e, $66, $76, $66, $3e, $0c, $1c, $18, $7f, $7e, $7f, $7e, $3e, $00
	db $3c, $3c, $7e, $66, $27, $06, $1f, $1c, $0e, $06, $67, $46, $3f, $3c, $3e, $00
	db $60, $60, $70, $60, $7c, $6c, $7e, $7e, $7f, $7e, $3f, $0c, $0e, $0c, $06, $00
	db $7e, $7e, $7f, $60, $70, $60, $7c, $7c, $3e, $06, $77, $66, $3f, $3c, $3e, $00
	db $3c, $3c, $7e, $66, $73, $60, $7c, $7c, $77, $66, $77, $66, $3f, $3c, $3e, $00
	db $7e, $7e, $3f, $06, $07, $06, $0f, $0c, $0e, $0c, $1e, $18, $1c, $18, $0c, $00
	db $3c, $3c, $7e, $66, $77, $66, $3f, $3c, $76, $66, $77, $66, $3f, $3c, $3e, $00
	db $3c, $3c, $7e, $66, $77, $66, $3f, $3e, $1f, $06, $77, $66, $3f, $3c, $1e, $00

; identical to US; uncompressed 2bpp; 7 tiles: slash, !, %, apostrophe, comma, period, dash; 00:3754 copies 15 tiles starting here
FontPunctuation:
	db $00, $00, $06, $06, $0f, $0e, $1f, $1c, $3e, $38, $7c, $70, $78, $60, $30, $00
	db $18, $18, $1c, $18, $1c, $18, $1c, $18, $0c, $00, $18, $18, $1c, $18, $0c, $00
	db $00, $00, $62, $62, $77, $64, $3e, $08, $1c, $10, $3e, $26, $77, $46, $23, $00
	db $06, $06, $07, $06, $03, $02, $07, $04, $02, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $06, $06, $07, $06, $03, $02, $06, $04
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $06, $06, $07, $06, $03, $00
	db $00, $00, $00, $00, $00, $00, $7e, $7e, $7f, $7e, $3f, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 1 tile, colon; also copied alone to $8e70 for the time attack clock (00:1d8a)
FontColon:
	db $00, $00, $18, $18, $1c, $18, $0c, $00, $00, $00, $18, $18, $1c, $18, $0c, $00

; identical to US; uncompressed 2bpp; 7 tiles: semicolon, ?, copyright sign, down, right and up arrows, hanging strip
FontSymbols:
	db $00, $00, $18, $18, $1c, $18, $0c, $00, $18, $18, $1c, $18, $0c, $08, $18, $00
	db $3c, $3c, $7e, $66, $77, $66, $3f, $0c, $1e, $18, $0c, $00, $1c, $18, $0c, $00
	db $38, $38, $7c, $44, $fe, $9a, $ff
	db $a2, $df, $9a, $7f, $44, $3e, $38, $1c, $00, $00, $00, $00, $00, $00, $00, $7e
	db $7e, $3c, $3c, $18, $18, $00, $00, $00, $00, $60, $00, $70, $20, $78, $30, $7c
	db $38, $7c, $38, $78, $30, $70, $20, $60, $00, $00, $00, $00, $00, $18, $18, $3c
	db $3c, $7e, $7e, $00, $00, $00, $00, $00, $00, $ee, $ee, $55, $55, $55, $55, $51
	db $51, $00, $00, $00, $00, $00, $00, $00, $00

; identical to US; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9290/$9370/$9490 (05:6456); unused here, the map animation code was removed
MapAnimTiles_World0A:
	db $00, $ff, $00, $ff, $00, $ff, $70, $07, $24, $19, $02, $1c, $80, $00, $89, $06
	db $00, $ff, $00, $ff, $00, $ff, $70, $07, $24, $01, $12, $0c, $8e, $00, $80, $00
	db $00, $ff, $00, $ff, $00, $ff, $70, $07, $3c, $01, $10, $00, $88, $06, $8f, $00
	db $86, $07, $60, $00, $f5, $02, $f6, $07, $f4, $00, $64, $03, $a7, $06, $c0, $00
	db $81, $06, $66, $07, $f4, $00, $f5, $02, $f6, $07, $66, $00, $a4, $03, $cc, $0e
	db $80, $00, $61, $06, $f6, $07, $f4, $00, $f5, $02, $66, $07, $a4, $00, $c9, $06
	db $1c, $00, $00, $00, $a0, $1c, $fe, $01, $c3, $05, $9f, $00, $9f, $00, $05, $1a
	db $00, $00, $00, $00, $a0, $1c, $fe, $01, $c3, $05, $9f, $00, $9f, $00, $05, $1a
	db $22, $1c, $00, $00, $a0, $1c, $fe, $01, $c3, $05, $9f, $00, $9f, $00, $05, $1a

; identical to US; uncompressed 2bpp; 2 frames x 4 tiles, world maps 0, 3, 4 and 5 (05:66c0); unused here, the map animation code was removed
MapAnimTiles_SharedA:
	db $26, $fc, $7b, $e6, $30, $8f, $c6, $09, $a3, $44, $b2, $41, $9c, $21, $86, $18
	db $93, $03, $31, $09, $55, $e0, $d2, $e0, $8b, $60, $ea, $00, $da, $00, $9a, $00
	db $a6, $28, $83, $0c, $41, $aa, $c0, $38, $c2, $3a, $f2, $0a, $f4, $08, $fd, $02
	db $2e, $00, $be, $00, $19, $a0, $a5, $04, $15, $a4, $13, $a0, $bf, $00, $2a, $80
	db $26, $fc, $7b, $e6, $30, $8f, $c6, $09, $a3, $44, $b2, $41, $9c, $21, $86, $18
	db $93, $03, $31, $09, $55, $e0, $d2, $e0, $8b, $60, $ea, $00, $da, $00, $9a, $00
	db $86, $08, $83, $0c, $41, $aa, $c0, $38, $c0, $38, $f0, $08, $f4, $08, $fd, $02
	db $2e, $00, $be, $00, $19, $a0, $a1, $00, $11, $a0, $13, $a0, $bf, $00, $2a, $80

; identical to US; uncompressed 2bpp; 4 frames x 5 tiles of water for $9010, all world maps (05:662d); unused here, the map animation code was removed
MapAnimTiles_Water:
	db $ff, $ff, $3c, $ff, $c7, $ff, $ba, $ff, $ff, $ff, $63, $ff, $ef, $ff, $1c, $ff
	db $e0, $ff, $5f, $ff, $e3, $ff, $5c, $ff, $ff, $ff, $60, $ff, $ef, $ff, $3a, $ff
	db $ff, $ff, $c0, $ff, $ff, $ff, $00, $ff, $ff, $ff, $87, $ff, $ff, $ff, $18, $ff
	db $ff, $ff, $be, $ff, $ff, $ff, $c2, $ff, $ff, $ff, $e0, $ff, $0f, $ff, $fe, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $9b, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $78, $ff, $e3, $ff, $5d, $ff, $ff, $ff, $b1, $ff, $df, $ff, $38, $ff
	db $c1, $ff, $bf, $ff, $f1, $ff, $2e, $ff, $ff, $ff, $b0, $ff, $df, $ff, $74, $ff
	db $ff, $ff, $80, $ff, $ff, $ff, $00, $ff, $ff, $ff, $43, $ff, $ff, $ff, $30, $ff
	db $ff, $ff, $7d, $ff, $ff, $ff, $e1, $ff, $ff, $ff, $f0, $ff, $1f, $ff, $fc, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $cd, $ff, $ff, $ff, $ff, $ff, $fe, $ff, $ff, $ff
	db $ff, $ff, $f1, $ff, $c7, $ff, $ba, $ff, $ff, $ff, $d8, $ff, $ef, $ff, $1c, $ff
	db $83, $ff, $7f, $ff, $e3, $ff, $5c, $ff, $ff, $ff, $d8, $ff, $ef, $ff, $3a, $ff
	db $ff, $ff, $00, $ff, $ff, $ff, $00, $ff, $ff, $ff, $21, $ff, $ff, $ff, $18, $ff
	db $ff, $ff, $fb, $ff, $ff, $ff, $c2, $ff, $ff, $ff, $f8, $ff, $0f, $ff, $fe, $ff
	db $ff, $ff, $fe, $ff, $ff, $ff, $9b, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $78, $ff, $8f, $ff, $74, $ff, $ff, $ff, $b1, $ff, $f7, $ff, $0e, $ff
	db $c1, $ff, $bf, $ff, $c7, $ff, $b8, $ff, $ff, $ff, $b0, $ff, $f7, $ff, $1d, $ff
	db $ff, $ff, $80, $ff, $ff, $ff, $01, $ff, $ff, $ff, $43, $ff, $ff, $ff, $0c, $ff
	db $ff, $ff, $7d, $ff, $ff, $ff, $84, $ff, $ff, $ff, $f0, $ff, $87, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff, $ff, $37, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff

; identical to US; uncompressed 2bpp; 2 frames x 2 tiles for $9390/$94c0 (05:64a8); unused here, the map animation code was removed
MapAnimTiles_World0B:
	db $09, $f6, $06, $f9, $00, $ff, $6f, $9f, $9f, $7f, $78, $ff, $6f, $f0, $db, $e4
	db $d1, $ee, $b1, $ce, $a1, $de, $a3, $dc, $2e, $d0, $a8, $50, $b0, $40, $14, $f8
	db $09, $f6, $06, $f9, $00, $ff, $6f, $9f, $9f, $7f, $78, $ff, $6f, $f0, $db, $e4
	db $d5, $ee, $bd, $ce, $bd, $de, $b3, $dc, $2e, $d0, $a8, $50, $b0, $40, $14, $f8

; identical to US; uncompressed 2bpp; 2 frames x 4 tiles for $9490/$9550 (05:64e0); unused here, the map animation code was removed
MapAnimTiles_World1A:
	db $b9, $fe, $50, $ff
	db $db, $e7, $27, $df, $de, $bf, $1b, $fc, $36, $f9, $74, $fb, $9e, $61, $07, $f8
	db $e3, $fc, $f0, $ff, $1d, $fe, $e5, $1e, $fd, $0e, $54, $8f, $ec, $f3, $e8, $f7
	db $e8, $f7, $0b, $f4, $6a, $94, $2c, $d0, $05, $fe, $06, $ff, $56, $8f, $56, $8f
	db $df, $07, $9d, $07, $14, $0f, $11, $0e, $24, $1f, $11, $ee, $b9, $fe, $50, $ff
	db $db, $e7, $27, $df, $de, $bf, $1b, $fc, $36, $f9, $75, $fb, $9e, $61, $07, $f8
	db $e3, $fc, $f0, $ff, $1d, $fe, $e5, $1e, $fd, $0e, $54, $8f, $ef, $f3, $ef, $f7
	db $ec, $f7, $0b, $f4, $6a, $94, $2c, $d0, $05, $fe, $06, $ff, $56, $8f, $56, $8f
	db $df, $07, $9d, $07, $14, $0f, $11, $0e, $24, $1f, $11, $ee

; identical to US; uncompressed 2bpp; 2 frames x 2 tiles, world maps 2, 3, 4 and 5 (05:669b); unused here, the map animation code was removed
MapAnimTiles_SharedB:
	db $0d, $fe, $3b, $fc, $3a, $fd, $76, $f9, $f4, $fb, $f4, $fb, $05, $fa, $35, $ca
	db $f2, $0f, $7e, $87, $2a, $c7, $2b, $c7, $2b, $c7, $6f, $83, $ce, $03, $0a, $07
	db $0d, $fe, $3b, $fc, $3a, $fd, $77, $f9, $f7, $fb, $f6, $fb, $05, $fa, $35, $ca
	db $f2, $0f, $7e, $87, $aa, $c7, $ab, $c7, $ab, $c7, $6f, $83, $ce, $03, $0a, $07

; identical to US; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9400/$94f0/$95e0 (05:651d); unused here, the map animation code was removed
MapAnimTiles_World1B:
	db $01, $ff, $01, $ff, $07, $ff, $0c, $ff, $1c, $ff, $30, $ff, $0e, $e0, $24, $98
	db $01, $ff, $01, $ff, $07, $ff, $0c, $ff, $1c, $ff, $30, $ff, $0e, $e0, $24, $80
	db $01, $ff, $01, $ff, $07, $ff, $0c, $ff, $1c, $ff, $30, $ff, $0e, $e0, $3c, $80
	db $40, $38, $01, $00, $91, $60, $61, $e0, $06, $00, $af, $40, $6f, $e0, $2f, $00
	db $48, $30, $71, $00, $01, $00, $81, $60, $66, $e0, $2f, $00, $af, $40, $6f, $e0
	db $08, $00, $11, $60, $f1, $00, $01, $00, $86, $60, $6f, $e0, $2f, $00, $af, $40
	db $26, $c0, $e5, $60, $03, $00, $38, $00, $44, $38, $05, $38, $7f, $80, $c3, $a0
	db $66, $00, $25, $c0, $33, $70, $00, $00, $44, $38, $05, $38, $7f, $80, $c3, $a0
	db $66, $e0, $25, $00, $93, $60, $44, $38, $00, $00, $05, $38, $7f, $80, $c3, $a0

; identical to US; uncompressed 2bpp; 2 frames x 2 tiles for $88e0 (05:6562); unused here, the map animation code was removed
MapAnimTiles_World1C:
	db $f1, $00, $1d, $60, $08, $15, $1d, $00, $18, $05, $18, $05, $1d, $00, $19, $84
	db $74, $01, $f5, $00, $cd, $00, $0d, $00, $8d, $00, $9d, $00, $fd, $00, $55, $00
	db $f1, $00, $1d, $60, $08, $15, $5d, $40, $58, $45, $58, $45, $5d, $40, $19, $84
	db $74, $01, $f5, $00, $cd, $00, $2d, $20, $ad, $20, $9d, $00, $fd, $00, $55, $00

; identical to US; uncompressed 2bpp; 2 frames x 3 tiles for $9410/$94e0 (05:6592); unused here, the map animation code was removed
MapAnimTiles_World2:
	db $f9, $02, $cd, $30, $fc, $00, $c7, $18, $c2, $05, $87, $40, $86, $41, $c6, $01
	db $b4, $00, $34, $00, $5c, $00, $7c, $00, $32, $40, $42, $00, $22, $40, $26, $40
	db $87, $40, $46, $e1, $e4, $f1, $e9, $f0, $fd, $f8, $fe, $f8, $fc, $ff
	db $ff, $ff, $f9, $02, $cd, $30, $fc, $00, $e7, $38, $fa, $3d, $bf, $78, $be, $79
	db $fe, $39, $b4, $00, $34, $00, $5c, $00, $7c, $00, $3e, $4c, $5e, $1c, $3e, $5c
	db $3e, $58, $bf, $78, $5e, $f9, $ec, $f9, $e9, $f0, $fd, $f8, $fe, $f8, $fc, $ff
	db $ff, $ff

; identical to US; uncompressed 2bpp; 3 frames x 2 tiles, world maps 2, 3 and 4 (05:6669); unused here, the map animation code was removed
MapAnimTiles_SharedC:
	db $3e, $ff, $e7, $ff, $00, $ff, $55, $ee, $e6, $bb, $f6, $ab, $fa, $af, $fb, $8c
	db $7f, $aa, $6f, $ba, $6e, $b3, $e6, $bb, $f6, $ab, $fa, $af, $fb, $8c, $99, $ee
	db $3e, $ff, $e7, $ff, $00, $ff, $fa, $af, $6f, $ba, $6e, $b3, $e6, $bb, $f6, $ab
	db $fa, $af, $fb, $8c, $99, $ee, $7f, $aa, $6f, $ba, $6e, $b3, $e6, $bb, $f6, $ab
	db $3e, $ff, $e7, $ff, $00, $ff, $fa, $af, $fb, $8c, $99, $ee, $7f, $aa, $6f, $ba
	db $6e, $b3, $e6, $bb, $f6, $ab, $fa, $af, $fb, $8c, $99, $ee, $7f, $aa, $6f, $ba

; identical to US; 136 entries x 2 bytes indexed by sprite id; four nibbles n give the box extents: byte 0 low/high = right/left (swapped when facing the other way), byte 1 = the two vertical extents; e
SpriteHitboxes:
	db $11, $10, $22, $80, $11, $00, $13, $20, $22, $80, $42, $32, $11, $51, $22, $70
	db $33, $60, $22, $00, $32, $11, $22, $60, $a7, $52, $11, $20, $22, $60, $22, $30
	db $11, $25, $00, $00, $11, $60, $00, $00, $22, $10, $00, $11, $22, $80, $62, $06
	db $22, $20, $10, $44, $22, $00, $22, $00, $00, $00, $44, $06, $21, $88, $00, $00
	db $11, $00, $22, $30, $22, $60, $22, $60, $22, $60, $22, $60, $22, $61, $22, $60
	db $20, $60, $20, $60, $23, $60, $22, $60, $22, $40, $22, $40, $00, $00, $00, $00
	db $22, $10, $11, $11, $33, $31, $22, $60, $00, $00, $11, $11, $22, $22, $22, $00
	db $22, $22, $22, $00, $11, $11, $11, $22, $00, $00, $22, $00, $14, $24, $22, $60
	db $21, $60, $22, $60, $22, $60, $22, $60, $22, $21, $22, $06, $22, $80, $22, $60
	db $22, $40, $20, $60, $20, $60, $23, $60, $55, $50, $22, $60, $22, $60, $22, $60
	db $11, $00, $22, $60, $22, $30, $34, $60, $34, $60, $45, $62, $22, $40, $22, $40
	db $22, $60, $22, $60, $22, $60, $22, $60, $22, $60, $22, $41, $22, $41, $22, $40
	db $22, $61, $22, $31, $22, $80, $22, $40, $11, $24, $08, $11, $ff, $00, $00, $00
	db $22, $a0, $23, $72, $11, $20, $44, $11, $33, $40, $11, $11, $11, $11, $00, $00
	db $22, $20, $11, $11, $00, $00, $00, $00, $22, $60, $00, $00, $22, $a0, $43, $80
	db $43, $80, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $20, $00, $00, $00, $00, $22, $ff, $22, $20, $22, $20, $24, $60

; identical to US; 12 bytes, one per metatile set, stored in hFFF8: 0 none, 1 waterfall (05:4724), 2 moving rope (05:46ef) (00:309c)
MetatileSetAnimTypes:
	db $00, $00, $00, $00, $00, $00, $00, $01, $00, $02, $00, $00

; zero fill
Bank1fTextAlign:
	ds 224, $00

; bc=text, d=first tile, hl=VRAM: expands the text on the first call, then uploads one character per call; wC5C0 = state
TypeTextChar_JP:
	ld a, [wParticleSpawnX]
	and a, a
	jr z, .l560b_jpproto
	dec a
	ld [wParticleSpawnX], a
	ret
.l560b_jpproto:
	ld a, [wTextPrintState_JP]
	cp a, $01
	jp z, .l5693_jpproto
	and a, a
	ret z
	ld b, $90
	call WaitForScanline
	ld hl, wParticleRise
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, wTimeAttackAllBeaten
	ld a, [wCardGameWon]
	inc a
	ld [wCardGameWon], a
	add a, e
	jr nc, .l562e_jpproto
	inc d
.l562e_jpproto:
	ld e, a
	ld a, [de]
	cp a, $fe
	jr nz, .l563a_jpproto
	xor a, a
	ld [wTextPrintState_JP], a
	jr .l568f_jpproto
.l563a_jpproto:
	cp a, $ff
	jr nz, .l565c_jpproto
	ld a, l
	and a, $e0
	add a, $20
	and a, a
	jr nz, .l5647_jpproto
	inc h
.l5647_jpproto:
	ld l, a
	ld a, [wCardGameWon]
	and a, $e0
	add a, $20
	ld [wCardGameWon], a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	jr .l568f_jpproto
.l565c_jpproto:
	ld [hl+], a
	ld b, a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	ld a, b
	and a, $0f
	swap a
	ld l, a
	ld a, b
	and a, $f0
	swap a
	add a, $80
	ld h, a
	ld a, [wCollisionColumn]
	ld c, a
	ld a, b
	sub a, c
	ld b, $00
	ld c, a
	push hl
	ld hl, wTextGlyphTiles_JP
	ld d, $10
.l5683_jpproto:
	add hl, bc
	dec d
	jr nz, .l5683_jpproto
	ld b, h
	ld c, l
	pop hl
	ld d, $01
	call CopyTiles
.l568f_jpproto:
	call UpdateSound
	ret
.l5693_jpproto:
	push bc
	push de
	push hl
	call ClearDialogueRows_JP
	pop hl
	pop de
	pop bc
	push hl
	ld hl, wMapRowPointers
.l56a0_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l56b2_jpproto
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l56a0_jpproto
	inc h
	jr .l56a0_jpproto
.l56b2_jpproto:
	cp a, $fe
	jr z, .l56ba_jpproto
	add a, d
	ld [hl+], a
	jr .l56a0_jpproto
.l56ba_jpproto:
	ld [hl+], a
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JP
.l56c2_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l56d7_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l56c2_jpproto
.l56d7_jpproto:
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $02
	ld [wTextPrintState_JP], a
	ret

; same text format, whole text at once
DrawWholeText_JP:
	ld a, [wTextPrintState_JP]
	cp a, $02
	jr z, .l56f4_jpproto
	and a, a
	ret z
	jp ClearTextRows_JP
.l56f4_jpproto:
	push hl
	call ExpandText_JP
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	jp UploadText_JP

; font + character code * 16
GetGlyphAddress_JP:
	push bc
	ld c, a
	swap a
	and a, $0f
	ld b, a
	ld a, c
	swap a
	and a, $f0
	ld c, a
	ld hl, JapaneseFont
	add hl, bc
	pop bc
	ret

; copies one 16-byte glyph
CopyGlyph_JP:
	push bc
	ld b, $04
.l571c_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l571c_jpproto
	pop bc
	ret

; layout bytes to $C600, unique glyph tiles to $D200
ExpandText_JP:
	ld hl, wMapRowPointers
.l5730_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l5741_jpproto
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l5730_jpproto
	inc h
	jr .l5730_jpproto
.l5741_jpproto:
	cp a, $fe
	jr z, .l5749_jpproto
	add a, d
	ld [hl+], a
	jr .l5730_jpproto
.l5749_jpproto:
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JP
.l5750_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l5765_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l5750_jpproto
.l5765_jpproto:
	ret

; clears the row buffer at $C600 and uploads it
ClearTextRows_JP:
	push hl
	ld a, $02
	ld [wTextPrintState_JP], a
	ld hl, wMapRowPointers
	ld e, $08
	xor a, a
.l5772_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l5772_jpproto
	ld hl, wMapRowPointers
	ld d, $00
	pop bc
	ld e, $04
	jp QueueTileTransfer

; clears $60 bytes of the row buffer at $C660
ClearDialogueRows_JP:
	push hl
	ld hl, wDialogueRows_JP
	ld e, $0c
	xor a, a
.l578f_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l578f_jpproto
	ld a, $02
	ld [wTextPrintState_JP], a
	ld hl, wDialogueRows_JP
	ld d, $00
	pop bc
	ld e, $09
	jp QueueTileTransfer

; queues the glyph tiles for $8df0 and the text rows
UploadText_JP:
	ld a, [wTextPrintState_JP]
	cp a, $02
	ret nz
	push bc
	ld hl, wTextGlyphTiles_JP
	ld bc, $8df0
	ld d, $00
	ld a, [wParticleType]
	ld e, a
	call QueueTileTransfer
	pop bc
	push af
	ld hl, wMapRowPointers
	ld d, $00
	ld e, $04
	call QueueTileTransfer
	pop bc
	and a, a
	ret nz
	ld a, b
	and a, a
	ret nz
	ld [wTextPrintState_JP], a
	ret

; glyph list ($ff), then tile rows ($ff between rows, $fe end); wDEAB = columns added on each new row
DrawTextBlock_JP:
	push bc
.l57d7_jpproto:
	ld a, [hl+]
	cp a, $ff
	jr z, .l57e6_jpproto
	push hl
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	pop hl
	jr .l57d7_jpproto
.l57e6_jpproto:
	pop de
	ld a, [wTemp]
	ld b, a
.l57eb_jpproto:
	ld a, [hl+]
	cp a, $fe
	ret z
	cp a, $ff
	jr z, .l57f7_jpproto
	ld [de], a
	inc de
	jr .l57eb_jpproto
.l57f7_jpproto:
	ld a, e
	and a, $e0
	add a, $20
	jr nc, .l57ff_jpproto
	inc d
.l57ff_jpproto:
	add a, b
	ld e, a
	jr .l57eb_jpproto

; single byte between the code and the first text; no reference found
TextEngineTailByte:
	db $c9

; text: layout, $fe, glyph codes, $ff: クマさんのお店
Name_SheepyShop:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $57, $0a, $2c, $17, $04, $8a
	db $ff

; text: layout, $fe, glyph codes, $ff: リンクリーのかくれが
Name_WrinklyRefuge:
	db $00, $01, $02, $00, $03, $04, $05, $06, $07, $08, $ff, $fe, $5b, $60, $48, $76
	db $17, $05, $07, $28, $2d, $ff

; text: layout, $fe, glyph codes, $ff: 赤いふなつきば
Name_RedWharf:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $8b, $01, $1a, $14, $11, $06, $3a
	db $ff

; text: layout, $fe, glyph codes, $ff: バッザーの湖
Name_SeabedShanty:
	db $00, $01, $02, $03, $04, $05, $ff, $fe, $69, $73, $83, $76, $17, $a1, $ff

; text: layout, $fe, glyph codes, $ff: フォードノックス
Name_FordKnocks:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $56, $72, $76, $68, $55, $73
	db "HM", $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル
Name_TotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $03, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a
	db $44, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ
Name_KocoChannel:
	db $00, $00, $01, $02, $03, $04, $ff, $fe, $4a, $17, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: 命がけのリフト
Name_LiftshaftLottery:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $90, $2d, $08, $17, $5b, $56, $53
	db $ff

; text: layout, $fe, glyph codes, $ff: みさきのばんにん@バーボス
Name_BarbosBastion:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1e
	db $0a, $06, $17, $3a, $2c, $15, $2c, $cf, $69, $76, $6c, $4d, $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森
Name_CoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $fe, $4b, $60, $63, $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: ミンキーのいたずら
Name_MinkyMischief:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $58, $60, $47, $76, $17
	db $01, $0f, $34, $25, $ff

; text: layout, $fe, glyph codes, $ff: クラスプロープ
Name_JettyJitters:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $5a, $4d, $6d, $5e, $76, $6d
	db $ff

; text: layout, $fe, glyph codes, $ff: とめられない@とまらない
Name_BlackIceBlitz:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $13, $20
	db $25, $28, $14, $01, $cf, $13, $1d, $25, $14, $01, $ff

; text: layout, $fe, glyph codes, $ff: かわべの大あばれ
Name_RiverbankRiot:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $05, $2a, $3d, $17, $93, $00
	db $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや
Name_MillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $4d, $4a
	db $76, $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $ff

; text: layout, $fe, glyph codes, $ff: ゆきのかいじん@ブリーク
Name_BleakMagic:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $23, $06
	db $17, $05, $01, $33, $2c, $cf, $6b, $5b, $76, $48, $ff

; text: layout, $fe, glyph codes, $ff: タルでたきのぼり
Name_RocketeerRally:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $38, $0f, $06, $17
	db $3e, $26, $ff

; text: layout, $fe, glyph codes, $ff: クラクラがけっぷち
Name_VertigoVerge:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5a, $48, $5a, $2d
	db $08, $3f, $cd, $10, $ff

; text: layout, $fe, glyph codes, $ff: ゆきやまのおとし穴
Name_PolarPitfalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $23, $06, $22, $1d, $17
	db $04, $13, $0b, $94, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ
Name_SurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $06, $07, $ff, $fe, $19, $42, $02, $20
	db $2c, $17, $68, $47, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ
Name_TundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a
	db $ff

; text: layout, $fe, glyph codes, $ff: レッドウッドで大あばれ
Name_RedwoodRampage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $5d, $73, $68
	db $45, $73, $68, $38, $93, $00, $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: どくグモ@アリック
Name_ArichAttack:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $39, $07, $61, $ce, $cf
	db "C[sH", $ff

; text: layout, $fe, glyph codes, $ff: きけんなジャングル
Name_JungleJeopardy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $06, $08, $2c, $14, $64
	db $74, $60, $61, $5c, $ff

; text: layout, $fe, glyph codes, $ff: 足元に気をつけろ
Name_FootlooseFalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $95, $96, $15, $ba, $2b, $11
	db $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ
Name_DeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $fe, $a1, $17, $20, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン
Name_KarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $56
	db $70, $44, $43, $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $ff

; text: layout, $fe, glyph codes, $ff: 木のぼり大さくせん
Name_SimianShimmy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $b2, $17, $3e, $26, $93
	db $0a, $07, $0d, $2c, $ff

; text: layout, $fe, glyph codes, $ff: 雨のロッククライミング
Name_RockfaceChase:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $99, $17, $5e
	db "sHHZDX`a", $ff

; text: layout, $fe, glyph codes, $ff: ふくしゅうのマシン@カオス
Name_KrazyKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1a
	db $07, $0b, $41, $02, $17, $57, $4c, $60, $cf, $46, $bd, $4d, $ff

; text: layout, $fe, glyph codes, $ff: とこなつのタイトロープ
Name_TropicalTightropes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $13, $09, $14
	db $11, $17, $4f, $44, $53, $5e, $76, $6d, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ
Name_ClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $48, $5b
	db $56, $53, $73, $6d, $cf, $48, $5b, $4f, $76, $65, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ
Name_RicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $14, $2d, $28, $15, $ba
	db $2b, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: タルタルパニック
Name_BazukaBombard:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $4f, $5c, $cc, $d0
	db $73, $48, $ff

; text: layout, $fe, glyph codes, $ff: ブリキ山のちかすいろ
Name_UglyDucting:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $6b, $5b, $47, $9a
	db $17, $10, $05, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: おばけタルのどうくつ
Name_StalagmiteFrights:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $04, $3a, $08, $4f
	db $5c, $17, $39, $02, $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: たいけつ!!クルール
Name_KRoolDuel:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $0f, $01, $08, $11
	db $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター
Name_WhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $66, $48, $53, $4a, $76, $4d
	db $4f, $76, $ff

; text: layout, $fe, glyph codes, $ff: クチャカのぎゃくしゅう
Name_KuchukaKarnage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $48, $50, $74
	db $46, $17, $2e, $40, $07, $0b, $41, $02, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう
Name_HauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $ff

; text: layout, $fe, glyph codes, $ff: エリーといっしょ
Name_RainforestRumble:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $d1, $5b, $76, $13, $01, $3f
	db $0b, $42, $ff

; text: layout, $fe, glyph codes, $ff: タルストリート
Name_BarrelBoulevard:
	db $00, $01, $02, $03, $04, $05, $03, $ff, $fe, $4f, $5c, $4d, $53, $5b, $76, $ff

; text: layout, $fe, glyph codes, $ff: ぶきみなどうくつ
Name_GhoulishGrotto:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $3c, $06, $1e, $14, $39, $02
	db $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: さいごのたいけつ!!クルール
Name_KRoolsLastStand:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $fe
	db $0a, $01, $31, $17, $0f, $01, $08, $11, $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: コットントップみさき
Name_CapeCodswallop:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $4a, $73, $53, $60
	db $53, $73, $6d, $1e, $0a, $06, $ff

; text: layout, $fe, glyph codes, $ff: クレミス大へいげん
Name_PrimatePlains:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5d, $58, $4d, $93
	db $1b, $01, $30, $2c, $ff

; text: layout, $fe, glyph codes, $ff: クレムウッドの森
Name_BlackforestPlateau:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $48, $5d, $59, $45, $73, $68
	db $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: オランガタンガ湖
Name_GreatApeLakes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $bd, $5a, $60, $ca, $4f, $60
	db $ca, $a1, $ff

; text: layout, $fe, glyph codes, $ff: ブリキのけいこく
Name_TinCanValley:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $6b, $5b, $47, $17, $08, $01
	db $09, $07, $ff

; text: layout, $fe, glyph codes, $ff: ロストワールド
Name_TheLostWorld:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5e, $4d, $53, $5f, $76, $5c, $68
	db $ff

; text: layout, $fe, glyph codes, $ff: うわーっ!きみのポケット / ふくらんでるな / トランプする?
TextPlayCards:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $ff, $fe, $02, $2a
	db $76, $3f, $81, $06, $1e, $17, $6f, $49, $73, $53, $1a, $07, $25, $2c, $38, $27
	db $14, $53, $5a, $60, $6d, $0c, $27, $82, $ff

; text: layout, $fe, glyph codes, $ff: さいふのひもが / かたいやつだな / べつにかまわないけどさ
TextKeepingTightGrip:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $0a, $01, $1a
	db $17, $19, $21, $2d, $05, $0f, $01, $22, $11, $37, $14, $3d, $11, $15, $05, $1d
	db $2a, $14, $01, $08, $39, $0a, $ff

; text: layout, $fe, glyph codes, $ff: ああ、ざんねん / またチャレンジしてね!
TextCardsLost:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $fe, $00, $00, $84, $32, $2c, $16, $2c, $1d, $0f, $50, $74
	db $5d, $60, $64, $0b, $12, $16, $81, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚で@また / プレーできるよ / ぼくだって生活かかっているんだよ!
TextPlayAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $ff, $fe, $4a, $44, $60, $c5, $ab, $38, $cf, $1d, $0f, $6d, $5d
	db $44, $38, $06, $27, $24, $3e, $07, $37, $3f, $12, $9f, $a0, $05, $05, $3f, $12
	db $01, $27, $2c, $37, $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: なかなかうまいじゃないか / さて、きみのために何を / あつめてあげられるかな
TextCardsWon:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $ff, $fe, $14, $05, $14, $05, $02, $1d, $01, $33, $40, $14
	db $01, $05, $0a, $12, $84, $06, $1e, $17, $0f, $20, $15, $bb, $2b, $00, $11, $20
	db $12, $00, $30, $25, $28, $27, $05, $14, $ff

; text: layout, $fe, glyph codes, $ff: たったの@@秒で / できたようだな!
TextCardsTime:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $fe, $0f, $3f, $0f, $17, $cf, $cf, $bc, $38, $38, $06, $0f, $24, $02
	db $37, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: そんなにはやくできたのを / みたことがない!
TextCardsRecord:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $0e, $2c, $14, $15, $18, $22, $07, $38, $06
	db $0f, $17, $2b, $1e, $0f, $09, $13, $2d, $14, $01, $81, $ff

; text: layout, $fe, glyph codes, $ff: きろくをやぶったようだな / タイトルで@上上下左右と / 入力しよう
TextCheatCode:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $ff, $18, $19, $1a, $1b, $1c, $ff
	db $fe, $06, $29, $07, $2b, $22, $3c, $3f, $0f, $24, $02, $37, $14, $4f, $44, $53
	db $5c, $38, $cf, $85, $85, $86, $87, $88, $13, $be, $bf, $0b, $24, $02, $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル / 左に行って / ジャンプするんだ
HintTotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $11, $12, $13, $14, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a, $44
	db $5c, $87, $15, $89, $3f, $12, $64, $74, $60, $6d, $0c, $27, $2c, $37, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ / スクイッターをみつけて / 左に向かえ
HintKocoChannel:
	db $00, $01, $02, $03, $04, $05, $ff, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $11, $12, $13, $14, $15, $ff, $fe, $4a, $4a, $17, $0c, $01, $29
	db $4d, $48, $44, $73, $4f, $76, $2b, $1e, $11, $08, $12, $87, $15, $a3, $05, $03
	db $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森 / Oの文字の下を / 行け
HintCoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d
	db $ff, $fe, $4b, $60, $63, $17, $9b, $7d, $17, $a4, $a5, $17, $86, $2b, $89, $08
	db $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや / コインからはなれて / 右に行け
HintMillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $ff, $fe, $4d, $4a, $76
	db $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $4a, $44, $60, $05, $25, $18, $14
	db $28, $12, $88, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ / スタートから / 左に行け
HintTundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a, $4d, $4f, $76, $53
	db $05, $25, $87, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ / KOをかくまえに / おちろ
HintSurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $11, $12, $13, $ff, $fe, $19, $42, $02, $20, $2c, $17, $68, $47
	db $68, $47, $7d, $2b, $13, $27, $1d, $03, $15, $04, $10, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ / Oの文字のところを / 右にまがれ
HintDeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $ff, $fe, $a1, $17, $20, $01, $29, $7d, $17, $a4, $a5
	db $17, $13, $09, $29, $2b, $88, $15, $1d, $2d, $28, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン / これはちょっと / むずかしいよ
HintKarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $14, $15, $16, $17, $ff, $fe, $56, $70, $44, $43
	db $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $4d, $48, $44, $73, $4f, $76, $38
	db $85, $15, $01, $08, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ / ほしがみえるまえに / ころべ
HintRicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $ff, $fe, $14, $2d, $28, $15, $ba, $2b, $11
	db $08, $29, $1c, $0b, $2d, $1e, $03, $27, $1d, $03, $15, $04, $10, $29, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ / Gをみつけて / 左に向かえ
HintClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $ff, $fe, $48, $5b, $56, $53, $73
	db $6d, $cf, $48, $5b, $4f, $76, $65, $7a, $2b, $1e, $11, $08, $12, $87, $15, $a3
	db $05, $03, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター / コイン1つで / まんぞくするな
HintWhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $13, $14, $ff, $fe, $66, $48, $53, $4a, $76, $4d, $4f
	db $76, $4a, $44, $60, $c1, $11, $38, $1d, $2c, $36, $07, $0c, $27, $14, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう / クルーシャのあたまの / 上をみろ
HintHauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $48, $5c, $76, $4c
	db $74, $17, $00, $0f, $1d, $17, $85, $2b, $1e, $29, $ff

; text: layout, $fe, glyph codes, $ff: あく友コングたちじゃないか! / 何だい、いったい!
TextBearGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $fe, $00, $07, $a8, $4a, $60, $61
	db $0f, $10, $33, $40, $14, $01, $05, $81, $bb, $37, $01, $84, $01, $3f, $0f, $01
	db $81, $ff

; text: layout, $fe, glyph codes, $ff: ずいぶんといえから / とおくに来たもんだな / どうしたんだい?
TextBearGreeting2:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $34
	db $01, $3c, $2c, $13, $01, $03, $05, $25, $13, $04, $07, $15, $b5, $0f, $21, $2c
	db $37, $14, $39, $02, $0b, $0f, $2c, $37, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: 役に立つじょうほうがあるんだけど / どうだい、コイン2枚 / つかう気はあるかい?
TextSellHint:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e, $0f
	db $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $ff, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $22, $23, $ff, $fe, $a9, $15, $aa, $11, $33, $42, $02, $1c
	db $02, $2d, $00, $27, $2c, $37, $08, $39, $39, $02, $37, $01, $84, $4a, $44, $60
	db $c2, $ab, $11, $05, $02, $ba, $18, $00, $27, $05, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚でテレポートの / テストドライブができるよ
TextSellTeleport:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $ff, $fe, $4a, $44, $60, $c5, $ab
	db $38, $52, $5d, $6f, $76, $53, $17, $52, $4d, $53, $68, $5a, $44, $6b, $2d, $38
	db $06, $27, $24, $ff

; text: layout, $fe, glyph codes, $ff: よっしゃ!さあのった! / けぶかいアトムにさようならしな!
TextTeleportGo:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $24, $3f
	db $0b, $40, $81, $0a, $00, $17, $3f, $0f, $81, $08, $3c, $05, $01, $43, $53, $59
	db $15, $0a, $24, $02, $14, $25, $0b, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: ごめん、コングたち / こいつうごかなくなっちゃった / あとでトライして
TextTeleportBroken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $31, $20, $2c, $84, $4a, $60, $61, $0f, $10, $09, $01, $11, $02
	db $31, $05, $14, $07, $14, $3f, $10, $40, $3f, $0f, $00, $13, $38, $53, $5a, $44
	db $0b, $12, $ff

; text: layout, $fe, glyph codes, $ff: ボーナスコインを@@こ / みせてくれ!
TextNeedBonusCoins:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $fe, $6c, $76, $54, $4d, $4a, $44, $60, $2b, $cf, $cf, $09, $1e
	db $0d, $12, $07, $28, $81, $ff

; text: layout, $fe, glyph codes, $ff: @@?はい@@@@@@@いいえ
TextMenuYesNo:
	db $ff, $00, $00, $01, $02, $03, $04, $00, $00, $00, $00, $00, $00, $05, $06, $07
	db $ff, $fe, $cf, $d3, $18, $01, $cf, $01, $01, $03, $ff

; text: layout, $fe, glyph codes, $ff: およよ@ぎんこうにあったお金 / 全部つかっちゃったのか
TextNoCredit:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $04, $24, $24, $cf
	db $2e, $2c, $09, $02, $15, $00, $3f, $0f, $04, $af, $ad, $ae, $11, $05, $3f, $10
	db $40, $3f, $0f, $17, $05, $ff

; text: layout, $fe, glyph codes, $ff: ここをとおりかかったら、 / またよっていきな
TextPopInAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $09, $09, $2b, $13, $04, $26, $05, $05, $3f
	db $0f, $25, $84, $1d, $0f, $24, $3f, $12, $01, $06, $14, $ff

; text: layout, $fe, glyph codes, $ff: しんじられん! / やっかいなコングたちに / またやられちまった
TextKRoolBeaten:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $0b
	db $2c, $33, $25, $28, $2c, $81, $22, $3f, $05, $01, $14, $4a, $60, $61, $0f, $10
	db $15, $1d, $0f, $22, $25, $28, $10, $1d, $3f, $0f, $ff

; text: layout, $fe, glyph codes, $ff: この時計をもってきな / でもおれのタイムにはかてないけどね
TextKRoolWatches:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $09, $17
	db $b6, $b7, $2b, $21, $3f, $12, $06, $14, $04, $28, $17, $4f, $44, $59, $15, $18
	db $05, $12, $14, $01, $37, $29, $02, $2d, $14, $ff

; text: layout, $fe, glyph codes, $ff: @@?セーブ@@@@@@やめる
TextMenuSaveLeave:
	db $ff, $00, $00, $07, $01, $02, $03, $08, $00, $00, $00, $00, $00, $04, $05, $06
	db $ff, $fe, $cf, $4e, $76, $6b, $22, $20, $27, $d3, $cf, $ff

; text: layout, $fe, glyph codes, $ff: ドンキーじゃないかい? / あれファンキーかな? / いや、ディディーよ!
TextWrinklyGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $68, $60, $47, $76, $33, $40, $14, $01, $05, $01, $82, $00, $28
	db $56, $70, $60, $47, $76, $05, $14, $82, $01, $22, $84, $67, $71, $67, $71, $76
	db $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: あのクレムリンのやつらから / 目をはなさないほうがいいわよ
TextWrinklySaved:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $00, $17
	db $48, $5d, $59, $5b, $60, $17, $22, $11, $25, $05, $25, $a6, $2b, $18, $14, $0a
	db $14, $01, $1c, $02, $2d, $01, $01, $2a, $24, $ff

; text block: glyph codes, $ff, tile rows, $fe: たったそれだけのコインでロストワールドに行けるとおもっているんだろ?はっ!大きなまちがいさかんがえなおしたらどうだいとろいやつだな
TextLostWorldGate1:
	db $0f, $3f, $0f, $0e, $28, $37, $08, $17, $4a, $44, $60, $38, $5e, $4d, $53, $5f
	db $76, $5c, $68, $15, $89, $08, $27, $13, $04, $21, $3f, $12, $01, $27, $2c, $37
	db $29, $82, $18, $3f, $81, $93, $06, $14, $1d, $10, $2d, $01, $0a, $05, $2c, $2d
	db $03, $14, $04, $0b, $0f, $25, $39, $02, $37, $01, $13, $29, $01, $22, $11, $37
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $92, $93, $ff, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $9e, $9f, $a0, $a1, $ff, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ff, $ad, $ae, $af, $b0, $b1, $b2, $b3, $b4, $b5, $b6, $b7, $b8, $b9, $ff
	db $ba, $bb, $bc, $bd, $be, $bf, $c0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: じょうできだ@みくびっていたようだなロストワールドへよく来たつかまえられるもんなら、つかまえてみな
TextLostWorldGate2:
	db $33, $42, $02, $38, $06, $37, $cf, $1e, $07, $3b, $3f, $12, $01, $0f, $24, $02
	db $37, $14, $5e, $4d, $53, $5f, $76, $5c, $68, $1b, $24, $07, $b5, $0f, $0f, $39
	db $26, $11, $08, $27, $21, $2c, $14, $25, $84, $0f, $39, $26, $11, $01, $12, $1e
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $ff, $92, $93, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $ff, $9e, $9f, $a0, $a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ad, $ae, $af, $b0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計6ことDKコインをぜんぶもってきたのかそれならおれがあいてしてやるぜ
TextLostWorldGate3:
	db $b6, $b7, $c6, $09, $13, $79, $7c, $4a, $44, $60, $2b, $35, $2c, $3c, $21, $3f
	db $12, $06, $0f, $17, $05, $0e, $28, $14, $25, $04, $28, $2d, $00, $01, $12, $0b
	db $12, $22, $27, $35, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a
	db $ff, $8b, $8c, $8d, $8e, $8f, $90, $91, $92, $93, $94, $ff, $95, $96, $97, $98
	db $99, $9a, $9b, $9c, $9d, $9e, $9f, $a0, $a1, $a2, $a3, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計6ことDKコインをぜんぶみつけたなじゅうぶんつよいとおもうなら、かかってこい
TextLostWorldGate4:
	db $b6, $b7, $c6, $09, $13, $79, $7c, $4a, $44, $60, $2b, $35, $2c, $3c, $1e, $11
	db $08, $0f, $14, $33, $41, $02, $3c, $2c, $11, $24, $01, $13, $04, $21, $02, $14
	db $25, $84, $05, $05, $3f, $12, $09, $01, $ff, $80, $81, $82, $83, $84, $85, $86
	db $87, $88, $89, $8a, $8b, $8c, $8d, $8e, $8f, $90, $91, $92, $ff, $93, $94, $95
	db $96, $97, $98, $99, $9a, $9b, $9c, $9d, $9e, $9f, $a0, $a1, $ff, $a2, $a3, $a4
	db $a5, $a6, $a7, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: おめでとう、ゲームしゅうりょう
TextTimeAttackComplete:
	db $04, $20, $38, $13, $02, $84, $62, $76, $59, $0b, $41, $02, $26, $42, $02, $ff
	db $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6a, $6b, $6c, $6d, $6e, $ff
	db $fe

; text block: glyph codes, $ff, tile rows, $fe: はとばこやゆきやま川サンゴ木がけこうばたきほら穴ジャングルちかどうゲームにもどるさいごのタイム
TextTimeAttackCourses:
	db $18, $13, $3a, $09, $22, $23, $06, $22, $1d, $92, $4b, $60, $63, $b2, $2d, $08
	db $09, $02, $3a, $0f, $06, $1c, $25, $94, $64, $74, $60, $61, $5c, $10, $05, $39
	db $02, $62, $76, $59, $15, $21, $39, $27, $0a, $01, $31, $17, $4f, $44, $59, $ff
	db $30, $31, $32, $ff, $33, $34, $ff, $35, $36, $37, $38, $ff, $39, $ff, $3a, $3b
	db $3c, $ff, $3d, $ff, $3e, $3f, $ff, $40, $41, $42, $ff, $43, $44, $ff, $45, $46
	db $47, $ff
	db "HIJKL", $ff
	db "MNOP", $ff
	db "QRSTUVW", $ff
	db $fe

; text: layout, $fe, glyph codes, $ff: わるいやつらをやっつけろ
TextBashTheBaddies:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $2a, $27
	db $01, $22, $11, $25, $2b, $22, $3f, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: ほしをあつめよう!
TextCollectTheStars:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $1c, $0b, $2b, $00, $11
	db $20, $24, $02, $81, $ff

; text: layout, $fe, glyph codes, $ff: コインをさがせ!!
TextFindTheToken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $4a, $44, $60, $2b, $0a
	db $2d, $0d, $81, $81, $ff

; text block for the delete-game prompt (glyph codes, tile rows)
TextEraseGamePrompt:
	db $cf, $62, $76, $59, $2b, $08, $0c, $4d, $4f, $76, $53, $2b, $b3, $0b, $12, $08
	db $3f, $12, $01, $ff, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b
	db $0c, $0d, $0e, $0f, $10, $11, $12, $ff, $fe

; glyphs $00-$7e to $9010, $7f and up to $8800, blank tile at $9000
LoadKanaFont_JP:
	ld hl, JapaneseFont_From7f
	ld de, $8800
	ld bc, $00fe
.l65a8_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65a8_jpproto
	ld de, $9000
	ld b, $10
	xor a, a
.l65c9_jpproto:
	ld [de], a
	inc de
	dec b
	jr nz, .l65c9_jpproto
	ld hl, JapaneseFont
	ld b, $fe
.l65d3_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65d3_jpproto
	ret

; zero fill
Bank1fFontAlign:
	ds 248, $00

; 212 uncompressed 2bpp tiles: kana, letters, kanji, digits; code = tile index
JapaneseFont:
	asset "JapaneseFont"

; the same font from tile $7f on, loaded to $8800
JapaneseFont_From7f:
	baserom $0550

; zero fill
Bank1fPadding:
	ds 3008, $00
ENDC
