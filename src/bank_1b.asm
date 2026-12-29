SECTION "Bank 1b", ROMX[$4000], BANK[$1b]

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 0 (CapeCodswallop), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_CapeCodswallop:
	asset "WorldMapTiles_CapeCodswallop"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 220 tiles; world map tileset, world 1 (PrimatePlains), loaded to $9000 via 02:6149; ends with 2 zero pad bytes
WorldMapTiles_PrimatePlains:
	asset "WorldMapTiles_PrimatePlains"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 218 tiles; world map tileset, world 2 (BlackforestPlateau), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_BlackforestPlateau:
	asset "WorldMapTiles_BlackforestPlateau"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 184 tiles; world map tileset, world 3 (GreatApeLakes), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_GreatApeLakes:
	asset "WorldMapTiles_GreatApeLakes"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 4 (TinCanValley), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_TinCanValley:
	asset "WorldMapTiles_TinCanValley"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 6 tiles; exclamation mark and DK coin sprite tiles, loaded to $8f90 on world maps (02:606b); ends with 1 zero pad byte
WorldMapIconTiles:
	asset "WorldMapIconTiles"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 0 (CapeCodswallop), via 02:6149
WorldMapTilemap_CapeCodswallop:
	asset "WorldMapTilemap_CapeCodswallop"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 1 (PrimatePlains), via 02:6149
WorldMapTilemap_PrimatePlains:
	asset "WorldMapTilemap_PrimatePlains"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 2 (BlackforestPlateau), via 02:6149
WorldMapTilemap_BlackforestPlateau:
	asset "WorldMapTilemap_BlackforestPlateau"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 3 (GreatApeLakes), via 02:6149
WorldMapTilemap_GreatApeLakes:
	asset "WorldMapTilemap_GreatApeLakes"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 4 (TinCanValley), via 02:6149
WorldMapTilemap_TinCanValley:
	asset "WorldMapTilemap_TinCanValley"
IF !_JP

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; title screen (05:4081)
TitleScreenTilemap:
	asset "TitleScreenTilemap"
ELIF _JP

OldTitleTilemap:
	asset "OldTitleTilemap"
ENDC

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 12x16; 103% trophy (05:5bc8)
TrophyTilemap:
	asset "TrophyTilemap"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; TIME ATTACK framed screen (05:5762)
TimeAttackMenuTilemap:
	asset "TimeAttackMenuTilemap"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 16x12; K. Rool portrait screen (03:76b4)
KRoolPictureTilemap:
	asset "KRoolPictureTilemap"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; file select / save screen (02:7ca3)
FileSelectTilemap:
	asset "FileSelectTilemap"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 15x13; BASH THE BADDIES bonus intro (05:6231)
BashTheBaddiesTilemap:
	asset "BashTheBaddiesTilemap"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 6, the overview map that links the six worlds, via 02:6149
WorldMapTilemap_Overview:
	asset "WorldMapTilemap_Overview"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x16; Wrinkly Refuge (02:6d3a)
WrinklyRefugeTilemap:
	asset "WrinklyRefugeTilemap"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 14x14; FIND THE TOKEN bonus intro (05:6274)
FindTheTokenTilemap:
	asset "FindTheTokenTilemap"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 15x15; COLLECT THE STARS bonus intro (05:6253)
CollectTheStarsTilemap:
	asset "CollectTheStarsTilemap"
IF _US || _PROTO

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank1bGarbage:
	leftover $0034
ELIF _REVA

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank1bGarbage:
	leftover $002b
ELIF _JAPANESE

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank1bGarbage:
	leftover $0028
ENDC
