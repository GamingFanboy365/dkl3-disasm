SECTION "Bank 1c", ROMX[$4000], BANK[$1c]

; copied to $D000 (copy is 2688 bytes, so it also takes the first 10 bytes of 1c:4a76)
MusicSequenceData:
	baserom $0240

; unused song data, assembled for WRAM $d240-$d496 (copied there by 00:378a): 4 looping channel streams at d240/d2fe/d379/d40b plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_2:
	baserom $0257

; unused song data, assembled for WRAM $d497-$d648 (copied there by 00:378a): 4 looping channel streams at d497/d517/d59a/d612 plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_3:
	baserom $01b2

; unused song data, assembled for WRAM $d649-$d863 (copied there by 00:378a): 4 looping channel streams at d649/d741/d7ce/d82b plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_4:
	baserom $021b

; unused song data, assembled for WRAM $d864-$da74 (copied there by 00:378a): 4 looping channel streams at d864/d8f4/d962/da07 plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_5:
	baserom $0211

; single $00 after the last overlay song
MusicOverlayPadding:
	baserom $0001
IF _US || _PROTO

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 178 tiles; Sheepy Shop background, with TELEPORT sign (02:6ec1); ends with 1 zero pad byte
SheepyShopTiles:
	baserom $075a
ELIF _REVA || _JPPROTO || _JP

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 178 tiles; Sheepy Shop background, with TELEPORT sign (02:6ec1); ends with 1 zero pad byte
SheepyShopTiles:
	baserom $075b
ENDC

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 161 tiles; world map tileset, world 5 (LostWorld), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_LostWorld:
	baserom $07ae
IF _US || _PROTO

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 46 tiles; file select / save screen panels (02:7c7b); ends with 1 zero pad byte
FileSelectTiles:
	baserom $01f2

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 99 tiles; BASH THE BADDIES bonus intro picture, stage type 2 (05:6224); ends with 1 zero pad byte
BashTheBaddiesTiles:
	baserom $0416

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 6, the overview map that links the six worlds, loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_Overview:
	baserom $0aed
ELIF _REVA

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 46 tiles; file select / save screen panels (02:7c7b); ends with 1 zero pad byte
FileSelectTiles:
	baserom $01f1

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 99 tiles; BASH THE BADDIES bonus intro picture, stage type 2 (05:6224); ends with 1 zero pad byte
BashTheBaddiesTiles:
	baserom $0417

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 6, the overview map that links the six worlds, loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_Overview:
	baserom $0aee
ELIF _JAPANESE

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 46 tiles; file select / save screen panels (02:7c7b); ends with 1 zero pad byte
FileSelectTiles:
	baserom $036f

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 99 tiles; BASH THE BADDIES bonus intro picture, stage type 2 (05:6224); ends with 1 zero pad byte
BashTheBaddiesTiles:
	baserom $0417

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 6, the overview map that links the six worlds, loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_Overview:
	baserom $0aee
ENDC

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 208 tiles; Wrinkly Refuge (save cave) background (02:6d30); ends with 1 zero pad byte
WrinklyRefugeTiles:
	baserom $08d1

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 44 tiles; wooden frame with TIME ATTACK heading (05:574f); ends with 1 zero pad byte
TimeAttackMenuTiles:
	baserom $024f

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 122 tiles; K. Rool portrait screen opened by 00:0523 (03:76a7); ends with 2 zero pad bytes
KRoolPictureTiles:
	baserom $04f0

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 94 tiles; 103% trophy of the congratulations screen (05:5bbb); ends with 1 zero pad byte
TrophyTiles:
	baserom $03b0
IF _ENGLISH

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; Sheepy Shop (02:6ecb)
SheepyShopTilemap:
	baserom $00b3

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank1cGarbage:
	baserom_rest
ELIF _JPPROTO

Padding_1c:
	baserom_rest
ELIF _JP

Padding_1c:
	ds 77, $00
ENDC
