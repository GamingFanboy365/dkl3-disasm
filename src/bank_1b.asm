SECTION "Bank 1b", ROMX[$4000], BANK[$1b]
IF _US || _PROTO

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 0 (CapeCodswallop), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_CapeCodswallop:
	baserom $0abb

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 220 tiles; world map tileset, world 1 (PrimatePlains), loaded to $9000 via 02:6149; ends with 2 zero pad bytes
WorldMapTiles_PrimatePlains:
	baserom $0a26
ELIF _REVA

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 0 (CapeCodswallop), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_CapeCodswallop:
	baserom $0abc

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 220 tiles; world map tileset, world 1 (PrimatePlains), loaded to $9000 via 02:6149; ends with 2 zero pad bytes
WorldMapTiles_PrimatePlains:
	baserom $0a25
ELIF _JAPANESE

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 0 (CapeCodswallop), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_CapeCodswallop:
	baserom $0abb

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 220 tiles; world map tileset, world 1 (PrimatePlains), loaded to $9000 via 02:6149; ends with 2 zero pad bytes
WorldMapTiles_PrimatePlains:
	baserom $0a25
ENDC

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 218 tiles; world map tileset, world 2 (BlackforestPlateau), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_BlackforestPlateau:
	baserom $09d7

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 184 tiles; world map tileset, world 3 (GreatApeLakes), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_GreatApeLakes:
	baserom $08ca

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 4 (TinCanValley), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_TinCanValley:
	baserom $0a1f

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 6 tiles; exclamation mark and DK coin sprite tiles, loaded to $8f90 on world maps (02:606b); ends with 1 zero pad byte
WorldMapIconTiles:
	baserom $0054

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 0 (CapeCodswallop), via 02:6149
WorldMapTilemap_CapeCodswallop:
	baserom $016b

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 1 (PrimatePlains), via 02:6149
WorldMapTilemap_PrimatePlains:
	baserom $01be

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 2 (BlackforestPlateau), via 02:6149
WorldMapTilemap_BlackforestPlateau:
	baserom $01b7

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 3 (GreatApeLakes), via 02:6149
WorldMapTilemap_GreatApeLakes:
	baserom $01a5

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 4 (TinCanValley), via 02:6149
WorldMapTilemap_TinCanValley:
	baserom $0186
IF _US || _PROTO

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; title screen (05:4081)
TitleScreenTilemap:
	baserom $0084
ELIF _REVA || _JPPROTO

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; title screen (05:4081)
TitleScreenTilemap:
	baserom $008d
ELIF _JP

OldTitleTilemap:
	baserom $008d
ENDC

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 12x16; 103% trophy (05:5bc8)
TrophyTilemap:
	baserom $004d

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; TIME ATTACK framed screen (05:5762)
TimeAttackMenuTilemap:
	baserom $0094

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 16x12; K. Rool portrait screen (03:76b4)
KRoolPictureTilemap:
	baserom $0050

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; file select / save screen (02:7ca3)
FileSelectTilemap:
	baserom $00a0

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 15x13; BASH THE BADDIES bonus intro (05:6231)
BashTheBaddiesTilemap:
	baserom $005a

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 6, the overview map that links the six worlds, via 02:6149
WorldMapTilemap_Overview:
	baserom $0192
IF _ENGLISH

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x16; Wrinkly Refuge (02:6d3a)
WrinklyRefugeTilemap:
	baserom $00c9
ELIF _JAPANESE

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x16; Wrinkly Refuge (02:6d3a)
WrinklyRefugeTilemap:
	baserom $00cd
ENDC

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 14x14; FIND THE TOKEN bonus intro (05:6274)
FindTheTokenTilemap:
	baserom $0065

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 15x15; COLLECT THE STARS bonus intro (05:6253)
CollectTheStarsTilemap:
	baserom $005d

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank1bGarbage:
	baserom_rest
