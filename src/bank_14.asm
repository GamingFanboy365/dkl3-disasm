SECTION "Bank 14", ROMX[$4000], BANK[$14]

; bank number byte ($14), read back by routines that restore the bank
BankNumber14:
	db BANK(@)

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 5 (LostWorld), via 02:6149
WorldMapTilemap_LostWorld:
	baserom $01b6
IF !_JP

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 73 tiles; boot screen with Rareware and Nintendo logos (05:6135); ends with 1 zero pad byte
CopyrightScreenTiles:
	baserom $02bf

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; boot screen (05:6142)
CopyrightScreenTilemap:
	baserom $008a

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 115 tiles; card matching game background, face-down cards with the R logo (05:5d35); ends with 2 zero pad bytes
MatchingGameTiles:
	baserom $0641
ELIF _JP

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 73 tiles; boot screen with Rareware and Nintendo logos (05:6135); ends with 1 zero pad byte
CopyrightScreenTiles:
	baserom $0641
ENDC

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 21x18; 20-card board and status row (05:5d3f)
MatchingGameTilemap:
	baserom $010c

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 8 tiles; four corner pieces of the card cursor, loaded to $80a0 (05:5d4b); ends with 2 zero pad bytes
MatchingGameCursorTiles:
	baserom $0046
IF !_REVA

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 199 tiles; GAME OVER picture (03:7637); ends with 1 zero pad byte
GameOverTiles:
	baserom $0901
ELIF _REVA

GameOverScreen_Tiles:
	baserom $0902
ENDC

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 16x18; GAME OVER picture (03:7644)
GameOverTilemap:
	baserom $0066
IF _US || _PROTO

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 212 tiles; title screen (05:406e); ends with 1 zero pad byte
TitleScreenTiles:
	baserom $098e

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; world map walking sprite when hKong = 0: 8 frames of 16x16 (8x16 OBJ order), loaded to $80a0 (02:604f); ends with 1 zero pad byte
MapSpriteTiles_Kong0:
	baserom $0167

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; world map walking sprite when hKong != 0: 8 frames of 16x16 (02:6057); ends with 1 zero pad byte
MapSpriteTiles_Kong1:
	baserom $01b4

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; spinning round craft used on the world map when $DF8E != 0: 8 frames of 16x16 (02:603d); ends with 1 zero pad byte
MapSpriteTiles_Vehicle:
	baserom $0150

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; K. Rool map sprite used when $C5B8 != 0 (set after the K. Rool Duel / Last Stand levels $28/$29): 8 frames of 16x16 (02:6046); ends
MapSpriteTiles_KRool:
	baserom $01ab
ELIF _REVA

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 212 tiles; title screen (05:406e); ends with 1 zero pad byte
TitleScreenTiles:
	baserom $092a

WorldMapAnimTiles_5f25:
	baserom $0167

WorldMapAnimTiles_608c:
	baserom $01b4

WorldMapAnimTiles_6240:
	baserom $0150

WorldMapAnimTiles_6390:
	baserom $01ab
ELIF _JPPROTO

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 212 tiles; title screen (05:406e); ends with 1 zero pad byte
TitleScreenTiles:
	baserom $0930

WorldMapAnimTiles_5f2a:
	baserom $0167

WorldMapAnimTiles_6091:
	baserom $01b4

WorldMapAnimTiles_6245:
	baserom $0150

WorldMapAnimTiles_6395:
	baserom $01ab
ELIF _JP

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 212 tiles; title screen (05:406e); ends with 1 zero pad byte
TitleScreenTiles:
	baserom $0930

WorldMapAnimTiles_5be1:
	baserom $0167

WorldMapAnimTiles_5d48:
	baserom $01b4

WorldMapAnimTiles_5efc:
	baserom $0150

WorldMapAnimTiles_604c:
	baserom $01ab
ENDC

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x16; START banner scene (02:7f4d)
TimeAttackUnlockTilemap:
	baserom $00bb
IF _US || _PROTO

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 90 tiles; FIND THE TOKEN bonus intro picture, stage type 0 (05:6267); ends with 1 zero pad byte
FindTheTokenTiles:
	baserom $03be

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 204 tiles; START banner scene, shown once after K Rools Last Stand is beaten, when the player is given the six watches (02:7f43); ends with 1
TimeAttackUnlockTiles:
	baserom $09a2
ELIF _REVA

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 90 tiles; FIND THE TOKEN bonus intro picture, stage type 0 (05:6267); ends with 1 zero pad byte
FindTheTokenTiles:
	baserom $03bf

StartGateScene_Tiles:
	baserom $09a3
ELIF _JAPANESE

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 90 tiles; FIND THE TOKEN bonus intro picture, stage type 0 (05:6267); ends with 1 zero pad byte
FindTheTokenTiles:
	baserom $03be

StartGateScene_Tiles:
	baserom $09a3
ENDC

; single $f0 byte before the first demo; not read (demo pointer is 14:73ba)
DemoLeadByte:
	baserom $0001

; demo input recording 0: (buttons, frames) pairs, read by the joypad routine
DemoInput0:
	baserom $0120

; demo input recording 1: (buttons, frames) pairs, read by the joypad routine
DemoInput1:
	baserom $022d

; demo input recording 2: (buttons, frames) pairs, read by the joypad routine
DemoInput2:
	baserom $00a4

; demo input recording 3: (buttons, frames) pairs, read by the joypad routine
DemoInput3:
	baserom $03cd

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 93 tiles; COLLECT THE STARS bonus intro picture, stage type 1 (05:6246); ends with 1 zero pad byte
CollectTheStarsTiles:
	baserom $03d3
IF _US || _PROTO

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank14Garbage:
	baserom_rest
ELIF _REVA

Padding_14:
	baserom_rest
ELIF _JPPROTO

LogCabinShop_Tilemap:
	baserom $00b3

Padding_14:
	baserom_rest
ELIF _JP

LogCabinShop_Tilemap:
	baserom $00b3

Padding_14_2:
	ds 936, $00
ENDC
