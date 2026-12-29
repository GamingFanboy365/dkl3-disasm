SECTION "Bank 14", ROMX[$4000], BANK[$14]

; bank number byte ($14), read back by routines that restore the bank
BankNumber14:
	db BANK(@)

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 32x18; world map screen, world 5 (LostWorld), via 02:6149
WorldMapTilemap_LostWorld:
	asset "WorldMapTilemap_LostWorld"
IF !_JP

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 73 tiles; boot screen with Rareware and Nintendo logos (05:6135); ends with 1 zero pad byte
CopyrightScreenTiles:
	asset "CopyrightScreenTiles"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; boot screen (05:6142)
CopyrightScreenTilemap:
	asset "CopyrightScreenTilemap"
ENDC

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 115 tiles; card matching game background, face-down cards with the R logo (05:5d35); ends with 2 zero pad bytes
MatchingGameTiles:
	asset "MatchingGameTiles"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 21x18; 20-card board and status row (05:5d3f)
MatchingGameTilemap:
	asset "MatchingGameTilemap"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 8 tiles; four corner pieces of the card cursor, loaded to $80a0 (05:5d4b); ends with 2 zero pad bytes
MatchingGameCursorTiles:
	asset "MatchingGameCursorTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 199 tiles; GAME OVER picture (03:7637); ends with 1 zero pad byte
GameOverTiles:
	asset "GameOverTiles"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 16x18; GAME OVER picture (03:7644)
GameOverTilemap:
	asset "GameOverTilemap"
IF !_JP

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 212 tiles; title screen (05:406e); ends with 1 zero pad byte
TitleScreenTiles:
	asset "TitleScreenTiles"
ELIF _JP

OldTitleTiles:
	asset "OldTitleTiles"
ENDC

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; world map walking sprite when hKong = 0 (Kiddy): 8 frames of 16x16 (8x16 OBJ order), loaded to $80a0 (02:604f); ends with 1 zero pa
MapSpriteTiles_Kiddy:
	asset "MapSpriteTiles_Kiddy"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; world map walking sprite when hKong != 0 (Dixie): 8 frames of 16x16 (02:6057); ends with 1 zero pad byte
MapSpriteTiles_Dixie:
	asset "MapSpriteTiles_Dixie"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; spinning round object, the player marker when $DF8E != 0 (set on entering the overview map, 02:719f): 8 frames of 16x16 (02:603d); 
MapSpriteTiles_Overview:
	asset "MapSpriteTiles_Overview"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 32 tiles; K. Rool map sprite used when $C5B8 != 0 (set after the K. Rool Duel / Last Stand levels $28/$29): 8 frames of 16x16 (02:6046); ends
MapSpriteTiles_KRool:
	asset "MapSpriteTiles_KRool"

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x16; START banner scene (02:7f4d)
TimeAttackUnlockTilemap:
	asset "TimeAttackUnlockTilemap"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 90 tiles; FIND THE TOKEN bonus intro picture, stage type 0 (05:6267); ends with 1 zero pad byte
FindTheTokenTiles:
	asset "FindTheTokenTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 204 tiles; START banner scene, shown once after K Rools Last Stand is beaten, when the player is given the six watches (02:7f43); ends with 1
TimeAttackUnlockTiles:
	asset "TimeAttackUnlockTiles"

; single $f0 byte before the first demo; not read (demo pointer is 14:73ba)
DemoInputPrefix:
	db $f0

; demo input recording 0: (buttons, frames) pairs, read by the joypad routine
DemoInput0:
	demo_input PAD_NONE, 70
	demo_input PAD_RIGHT, 5
	demo_input PAD_RIGHT | PAD_B, 187
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 103
	demo_input PAD_RIGHT, 5
	demo_input PAD_RIGHT | PAD_B, 10
	demo_input PAD_RIGHT | PAD_B | PAD_A, 10
	demo_input PAD_RIGHT | PAD_B, 65
	demo_input PAD_RIGHT | PAD_B | PAD_A, 4
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 51
	demo_input PAD_RIGHT | PAD_B | PAD_A, 37
	demo_input PAD_RIGHT | PAD_B, 33
	demo_input PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_RIGHT | PAD_B, 5
	demo_input PAD_B, 10
	demo_input PAD_RIGHT | PAD_B, 23
	demo_input PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 1
	demo_input PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_RIGHT | PAD_B, 17
	demo_input PAD_B, 13
	demo_input PAD_RIGHT | PAD_B, 17
	demo_input PAD_B, 2
	demo_input PAD_RIGHT | PAD_B, 6
	demo_input PAD_RIGHT | PAD_B | PAD_A, 15
	demo_input PAD_RIGHT | PAD_B, 5
	demo_input PAD_B, 2
	demo_input PAD_LEFT | PAD_B, 19
	demo_input PAD_B, 8
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_RIGHT | PAD_B, 54
	demo_input PAD_RIGHT | PAD_B | PAD_A, 13
	demo_input PAD_RIGHT | PAD_B, 103
	demo_input PAD_RIGHT, 5
	demo_input PAD_RIGHT | PAD_B, 127
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 93
	demo_input PAD_RIGHT | PAD_B | PAD_A, 4
	demo_input PAD_RIGHT | PAD_B, 27
	demo_input PAD_B, 8
	demo_input PAD_B | PAD_A, 4
	demo_input PAD_RIGHT | PAD_B | PAD_A, 4
	demo_input PAD_RIGHT | PAD_B, 38
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 5
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 66
	demo_input PAD_RIGHT | PAD_B | PAD_A, 3
	demo_input PAD_RIGHT | PAD_B, 34
	demo_input PAD_B, 2
	demo_input PAD_NONE, 6
	demo_input PAD_RIGHT, 5
	demo_input PAD_RIGHT | PAD_B, 27
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 18
	demo_input PAD_B, 6
	demo_input PAD_RIGHT | PAD_B, 38
	demo_input PAD_RIGHT, 4
	demo_input PAD_RIGHT | PAD_B, 5
	demo_input PAD_RIGHT | PAD_B | PAD_A, 21
	demo_input PAD_RIGHT | PAD_B, 43
	demo_input PAD_RIGHT, 5
	demo_input PAD_RIGHT | PAD_B, 43
	demo_input PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_RIGHT | PAD_B, 9
	demo_input PAD_B, 9
	demo_input PAD_LEFT | PAD_B, 11
	demo_input PAD_B, 14
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 27
	demo_input PAD_B, 7
	demo_input PAD_RIGHT | PAD_B, 14
	demo_input PAD_RIGHT | PAD_B | PAD_A, 30
	demo_input PAD_RIGHT | PAD_B, 51
	demo_input PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_RIGHT | PAD_B, 14
	demo_input PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 3
	demo_input PAD_B, 12
	demo_input PAD_RIGHT | PAD_B, 7
	demo_input PAD_RIGHT | PAD_B | PAD_A, 30
	demo_input PAD_RIGHT | PAD_B, 65
	demo_input PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_RIGHT | PAD_B, 18
	demo_input PAD_B, 11
	demo_input PAD_RIGHT | PAD_B, 16
	demo_input PAD_RIGHT | PAD_B | PAD_A, 4
	demo_input PAD_RIGHT | PAD_B, 119
	demo_input PAD_B, 18
	demo_input PAD_RIGHT | PAD_B, 9
	demo_input PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_B, 13
	demo_input PAD_RIGHT | PAD_B, 64
	demo_input PAD_RIGHT, 8
	demo_input PAD_RIGHT | PAD_B, 116
	demo_input PAD_RIGHT | PAD_B | PAD_A, 15
	demo_input PAD_RIGHT | PAD_B, 9
	demo_input PAD_RIGHT, 6
	demo_input PAD_RIGHT | PAD_B, 13
	demo_input PAD_RIGHT, 8
	demo_input PAD_RIGHT | PAD_B, 21
	demo_input PAD_NONE, 3
	demo_input PAD_RIGHT, 6
	demo_input PAD_RIGHT | PAD_B, 47
	demo_input PAD_RIGHT, 4
	demo_input PAD_NONE, 4
	demo_input PAD_RIGHT, 10
	demo_input PAD_RIGHT | PAD_B, 100
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 86
	demo_input PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_RIGHT | PAD_B, 25
	demo_input PAD_B, 11
	demo_input PAD_RIGHT | PAD_B, 21
	demo_input PAD_RIGHT | PAD_B | PAD_A, 3
	demo_input PAD_RIGHT | PAD_B, 18
	demo_input PAD_B, 8
	demo_input PAD_LEFT | PAD_B, 12
	demo_input PAD_B, 1
	demo_input PAD_RIGHT | PAD_B, 27
	demo_input PAD_RIGHT | PAD_B | PAD_A, 7
	demo_input PAD_RIGHT | PAD_B, 6
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 46
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 12
	demo_input PAD_RIGHT | PAD_B | PAD_A, 19
	demo_input PAD_RIGHT | PAD_B, 67
	demo_input PAD_RIGHT | PAD_B | PAD_A, 14
	demo_input PAD_RIGHT | PAD_B, 113
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 15
	demo_input PAD_RIGHT, 6
	demo_input PAD_RIGHT | PAD_B, 109
	demo_input PAD_RIGHT, 12
	demo_input PAD_RIGHT | PAD_B, 78
	demo_input PAD_RIGHT, 1
	demo_input PAD_NONE, 233
	db $13, $f0 ; leftover, not played

; demo input recording 1: (buttons, frames) pairs, read by the joypad routine
DemoInput1:
	demo_input PAD_NONE, 21
	demo_input PAD_LEFT, 4
	demo_input PAD_LEFT | PAD_B, 25
	demo_input PAD_LEFT | PAD_B | PAD_A, 11
	demo_input PAD_LEFT | PAD_B, 13
	demo_input PAD_B, 9
	demo_input PAD_LEFT | PAD_B, 24
	demo_input PAD_LEFT, 4
	demo_input PAD_LEFT | PAD_B, 19
	demo_input PAD_B, 10
	demo_input PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 12
	demo_input PAD_B | PAD_A, 6
	demo_input PAD_B, 15
	demo_input PAD_LEFT | PAD_B, 14
	demo_input PAD_LEFT, 5
	demo_input PAD_LEFT | PAD_B, 43
	demo_input PAD_LEFT | PAD_B | PAD_A, 13
	demo_input PAD_LEFT | PAD_B, 29
	demo_input PAD_B, 15
	demo_input PAD_LEFT | PAD_B, 13
	demo_input PAD_LEFT | PAD_B | PAD_A, 6
	demo_input PAD_B | PAD_A, 5
	demo_input PAD_B, 234
	demo_input PAD_LEFT | PAD_B, 14
	demo_input PAD_LEFT | PAD_B | PAD_A, 29
	demo_input PAD_LEFT | PAD_B, 71
	demo_input PAD_LEFT, 6
	demo_input PAD_LEFT | PAD_B, 14
	demo_input PAD_B, 15
	demo_input PAD_LEFT | PAD_B, 87
	demo_input PAD_LEFT | PAD_B | PAD_A, 17
	demo_input PAD_LEFT | PAD_B, 20
	demo_input PAD_B, 16
	demo_input PAD_B | PAD_A, 2
	demo_input PAD_LEFT | PAD_B | PAD_A, 9
	demo_input PAD_LEFT | PAD_B, 25
	demo_input PAD_B, 16
	demo_input PAD_LEFT | PAD_B, 7
	demo_input PAD_LEFT | PAD_B | PAD_A, 11
	demo_input PAD_LEFT | PAD_B, 14
	demo_input PAD_B, 12
	demo_input PAD_LEFT | PAD_B, 8
	demo_input PAD_B, 5
	demo_input PAD_B | PAD_A, 2
	demo_input PAD_LEFT | PAD_B | PAD_A, 13
	demo_input PAD_LEFT | PAD_B, 50
	demo_input PAD_LEFT | PAD_B | PAD_A, 6
	demo_input PAD_LEFT | PAD_B, 19
	demo_input PAD_B, 36
	demo_input PAD_LEFT | PAD_B, 9
	demo_input PAD_LEFT | PAD_B | PAD_A, 42
	demo_input PAD_LEFT | PAD_B, 24
	demo_input PAD_LEFT | PAD_B | PAD_A, 37
	demo_input PAD_LEFT | PAD_B, 64
	demo_input PAD_B, 71
	demo_input PAD_RIGHT | PAD_B, 75
	demo_input PAD_RIGHT | PAD_B | PAD_A, 32
	demo_input PAD_RIGHT | PAD_B, 13
	demo_input PAD_B, 6
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_RIGHT | PAD_B | PAD_A, 16
	demo_input PAD_RIGHT | PAD_B, 56
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 17
	demo_input PAD_B, 15
	demo_input PAD_RIGHT | PAD_B, 18
	demo_input PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_RIGHT | PAD_B, 17
	demo_input PAD_B, 24
	demo_input PAD_RIGHT | PAD_B, 211
	demo_input PAD_RIGHT | PAD_B | PAD_A, 7
	demo_input PAD_RIGHT | PAD_B, 15
	demo_input PAD_B, 16
	demo_input PAD_RIGHT | PAD_B, 19
	demo_input PAD_B, 24
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_B, 41
	demo_input PAD_B | PAD_A, 10
	demo_input PAD_RIGHT | PAD_B | PAD_A, 35
	demo_input PAD_RIGHT | PAD_B, 26
	demo_input PAD_B, 10
	demo_input PAD_RIGHT | PAD_B, 3
	demo_input PAD_RIGHT | PAD_B | PAD_A, 43
	demo_input PAD_RIGHT | PAD_B, 47
	demo_input PAD_RIGHT | PAD_B | PAD_A, 42
	demo_input PAD_RIGHT | PAD_B, 55
	demo_input PAD_RIGHT | PAD_B | PAD_A, 7
	demo_input PAD_RIGHT | PAD_B, 20
	demo_input PAD_B, 11
	demo_input PAD_RIGHT | PAD_B, 12
	demo_input PAD_RIGHT | PAD_B | PAD_A, 40
	demo_input PAD_RIGHT | PAD_B, 18
	demo_input PAD_B, 22
	demo_input PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 41
	demo_input PAD_RIGHT | PAD_B, 36
	demo_input PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_B | PAD_A, 8
	demo_input PAD_B, 34
	demo_input PAD_LEFT | PAD_B, 17
	demo_input PAD_B, 88
	demo_input PAD_LEFT | PAD_B | PAD_A, 44
	demo_input PAD_LEFT | PAD_B, 25
	demo_input PAD_B, 14
	demo_input PAD_LEFT | PAD_B, 2
	demo_input PAD_LEFT | PAD_B | PAD_A, 54
	demo_input PAD_LEFT | PAD_B, 8
	demo_input PAD_B, 18
	demo_input PAD_LEFT | PAD_B, 24
	demo_input PAD_B, 8
	demo_input PAD_LEFT | PAD_B, 83
	demo_input PAD_LEFT, 5
	demo_input PAD_LEFT | PAD_B, 18
	demo_input PAD_LEFT | PAD_B | PAD_A, 35
	demo_input PAD_LEFT | PAD_B, 65
	demo_input PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_B | PAD_A, 1
	demo_input PAD_B, 31
	demo_input PAD_LEFT | PAD_B, 20
	demo_input PAD_LEFT | PAD_B | PAD_A, 7
	demo_input PAD_LEFT | PAD_B, 16
	demo_input PAD_B, 44
	demo_input PAD_LEFT | PAD_B, 108
	demo_input PAD_LEFT | PAD_B | PAD_A, 16
	demo_input PAD_LEFT | PAD_B, 9
	demo_input PAD_B, 46
	demo_input PAD_LEFT | PAD_B, 103
	demo_input PAD_LEFT | PAD_B | PAD_A, 29
	demo_input PAD_LEFT | PAD_B, 98
	demo_input PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_LEFT | PAD_B, 11
	demo_input PAD_B, 20
	demo_input PAD_LEFT | PAD_B, 9
	demo_input PAD_B, 20
	demo_input PAD_LEFT | PAD_B, 1
	demo_input PAD_LEFT | PAD_B | PAD_A, 44
	demo_input PAD_LEFT | PAD_B, 13
	demo_input PAD_B, 12
	demo_input PAD_LEFT | PAD_B, 4
	demo_input PAD_LEFT | PAD_B | PAD_A, 54
	demo_input PAD_B, 123
	demo_input PAD_RIGHT | PAD_B, 7
	demo_input PAD_RIGHT | PAD_B | PAD_A, 46
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_B, 19
	demo_input PAD_RIGHT | PAD_B, 6
	demo_input PAD_RIGHT | PAD_B | PAD_A, 47
	demo_input PAD_RIGHT | PAD_B, 22
	demo_input PAD_B, 8
	demo_input PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 19
	demo_input PAD_RIGHT | PAD_B, 3
	demo_input PAD_B, 115
	demo_input PAD_RIGHT | PAD_B, 55
	demo_input PAD_B, 7
	demo_input PAD_RIGHT | PAD_B, 26
	demo_input PAD_RIGHT | PAD_B | PAD_A, 22
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_B, 16
	demo_input PAD_B | PAD_A, 4
	demo_input PAD_RIGHT | PAD_B | PAD_A, 10
	demo_input PAD_RIGHT | PAD_B, 26
	demo_input PAD_B, 21
	demo_input PAD_B | PAD_A, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 37
	demo_input PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 11
	demo_input PAD_RIGHT | PAD_B, 17
	demo_input PAD_B, 20
	demo_input PAD_RIGHT | PAD_B, 24
	demo_input PAD_B, 11
	demo_input PAD_RIGHT | PAD_B, 15
	demo_input PAD_B, 35
	demo_input PAD_B | PAD_A, 7
	demo_input PAD_RIGHT | PAD_B | PAD_A, 39
	demo_input PAD_RIGHT | PAD_B, 36
	demo_input PAD_RIGHT | PAD_B | PAD_A, 42
	demo_input PAD_RIGHT | PAD_B, 30
	demo_input PAD_B, 2
	demo_input PAD_RIGHT | PAD_B, 1
	demo_input PAD_RIGHT | PAD_B | PAD_A, 37
	demo_input PAD_RIGHT | PAD_B, 41
	demo_input PAD_RIGHT | PAD_B | PAD_A, 26
	demo_input PAD_RIGHT | PAD_B, 100
	demo_input PAD_B, 13
	demo_input PAD_RIGHT | PAD_B, 10
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 16
	demo_input PAD_B, 14
	demo_input PAD_RIGHT | PAD_B, 19
	demo_input PAD_RIGHT | PAD_B | PAD_A, 23
	demo_input PAD_B | PAD_A, 3
	demo_input PAD_B, 46
	demo_input PAD_RIGHT | PAD_B, 1
	demo_input PAD_RIGHT | PAD_B | PAD_A, 57
	demo_input PAD_RIGHT | PAD_B, 6
	demo_input PAD_B, 108
	demo_input PAD_LEFT | PAD_B, 44
	demo_input PAD_B, 7
	demo_input PAD_RIGHT | PAD_B | PAD_A, 24
	demo_input PAD_B | PAD_A, 8
	demo_input PAD_LEFT | PAD_B | PAD_A, 6
	demo_input PAD_LEFT, 5
	demo_input PAD_LEFT | PAD_B, 39
	demo_input PAD_LEFT, 16
	demo_input PAD_LEFT | PAD_B, 6
	demo_input PAD_LEFT | PAD_B | PAD_A, 21
	demo_input PAD_LEFT, 5
	demo_input PAD_LEFT | PAD_B, 34
	demo_input PAD_LEFT, 10
	demo_input PAD_LEFT | PAD_B, 153
	demo_input PAD_LEFT | PAD_B | PAD_A, 22
	demo_input PAD_LEFT | PAD_B, 28
	demo_input PAD_B, 13
	demo_input PAD_B | PAD_A, 10
	demo_input PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_LEFT | PAD_B, 45
	demo_input PAD_LEFT | PAD_B | PAD_A, 11
	demo_input PAD_LEFT | PAD_B, 69
	demo_input PAD_LEFT | PAD_B | PAD_A, 12
	demo_input PAD_LEFT | PAD_B, 7
	demo_input PAD_LEFT, 6
	demo_input PAD_NONE, 13
	demo_input PAD_LEFT, 4
	demo_input PAD_NONE, 13
	demo_input PAD_B, 5
	demo_input PAD_LEFT | PAD_B, 2
	demo_input PAD_LEFT | PAD_B | PAD_A, 20
	demo_input PAD_LEFT | PAD_B, 76
	demo_input PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_LEFT | PAD_B, 23
	demo_input PAD_B, 18
	demo_input PAD_LEFT | PAD_B, 3
	demo_input PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_LEFT | PAD_B, 2
	demo_input PAD_B, 14
	demo_input PAD_LEFT | PAD_B, 6
	demo_input PAD_B, 19
	demo_input PAD_LEFT | PAD_B, 11
	demo_input PAD_B, 100
	demo_input PAD_RIGHT | PAD_B, 34
	demo_input PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 149
	demo_input PAD_RIGHT | PAD_B | PAD_A, 11
	demo_input PAD_RIGHT | PAD_B, 9
	demo_input PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 7
	demo_input PAD_B, 14
	demo_input PAD_RIGHT | PAD_B, 62
	demo_input PAD_B, 20
	demo_input PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 7
	demo_input PAD_RIGHT | PAD_B, 115
	demo_input PAD_RIGHT | PAD_B | PAD_A, 17
	demo_input PAD_RIGHT | PAD_B, 53
	demo_input PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_RIGHT | PAD_B, 81
	demo_input PAD_RIGHT | PAD_B | PAD_A, 14
	demo_input PAD_RIGHT | PAD_B, 5
	demo_input PAD_B, 7
	demo_input PAD_RIGHT | PAD_B, 5
	demo_input PAD_B, 23
	demo_input PAD_RIGHT | PAD_B, 26
	demo_input PAD_B, 27
	demo_input PAD_RIGHT | PAD_B, 5
	demo_input PAD_B, 29
	demo_input PAD_RIGHT | PAD_B, 1
	demo_input PAD_RIGHT | PAD_B | PAD_A, 24
	demo_input PAD_RIGHT | PAD_B, 32
	demo_input PAD_B, 30
	demo_input PAD_RIGHT | PAD_B, 48
	demo_input PAD_B, 26
	demo_input PAD_RIGHT | PAD_B, 60
	demo_input PAD_B, 5
	demo_input PAD_NONE, 165
	db $f0 ; leftover, not played

; demo input recording 2: (buttons, frames) pairs, read by the joypad routine
DemoInput2:
	demo_input PAD_NONE, 38
	demo_input PAD_B, 187
	demo_input PAD_B | PAD_A, 11
	demo_input PAD_B, 60
	demo_input PAD_B | PAD_A, 32
	demo_input PAD_B, 59
	demo_input PAD_B | PAD_A, 7
	demo_input PAD_B, 65
	demo_input PAD_B | PAD_A, 30
	demo_input PAD_B, 36
	demo_input PAD_B | PAD_A, 25
	demo_input PAD_B, 27
	demo_input PAD_B | PAD_A, 11
	demo_input PAD_B, 100
	demo_input PAD_B | PAD_A, 8
	demo_input PAD_B, 53
	demo_input PAD_B | PAD_A, 29
	demo_input PAD_B, 49
	demo_input PAD_B | PAD_A, 9
	demo_input PAD_B, 45
	demo_input PAD_B | PAD_A, 9
	demo_input PAD_B, 84
	demo_input PAD_B | PAD_A, 26
	demo_input PAD_B, 29
	demo_input PAD_B | PAD_A, 15
	demo_input PAD_B, 33
	demo_input PAD_RIGHT | PAD_B, 156
	demo_input PAD_RIGHT | PAD_B | PAD_A, 7
	demo_input PAD_RIGHT | PAD_B, 16
	demo_input PAD_B, 23
	demo_input PAD_NONE, 6
	demo_input PAD_B, 57
	demo_input PAD_RIGHT | PAD_B, 12
	demo_input PAD_RIGHT | PAD_B | PAD_A, 22
	demo_input PAD_RIGHT | PAD_B, 11
	demo_input PAD_B, 23
	demo_input PAD_RIGHT | PAD_B, 12
	demo_input PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_RIGHT | PAD_B, 42
	demo_input PAD_B, 34
	demo_input PAD_RIGHT | PAD_B | PAD_A, 29
	demo_input PAD_RIGHT | PAD_B, 46
	demo_input PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_RIGHT | PAD_B, 7
	demo_input PAD_B, 143
	demo_input PAD_B | PAD_A, 7
	demo_input PAD_B, 64
	demo_input PAD_B | PAD_A, 26
	demo_input PAD_B, 37
	demo_input PAD_RIGHT | PAD_B, 63
	demo_input PAD_B, 13
	demo_input PAD_B | PAD_A, 7
	demo_input PAD_B, 86
	demo_input PAD_B | PAD_A, 6
	demo_input PAD_B, 66
	demo_input PAD_B | PAD_A, 11
	demo_input PAD_B, 225
	demo_input PAD_B | PAD_A, 1
	demo_input PAD_B, 48
	demo_input PAD_B | PAD_A, 7
	demo_input PAD_B, 42
	demo_input PAD_B | PAD_A, 8
	demo_input PAD_B, 68
	demo_input PAD_B | PAD_A, 11
	demo_input PAD_B, 53
	demo_input PAD_B | PAD_A, 16
	demo_input PAD_B, 26
	demo_input PAD_B | PAD_A, 11
	demo_input PAD_RIGHT | PAD_B, 11
	demo_input PAD_RIGHT, 5
	demo_input PAD_RIGHT | PAD_B, 19
	demo_input PAD_RIGHT, 14
	demo_input PAD_RIGHT | PAD_B, 34
	demo_input PAD_B, 127
	demo_input PAD_LEFT | PAD_B, 6
	demo_input PAD_B, 22
	demo_input PAD_B | PAD_A, 8
	demo_input PAD_B, 63
	demo_input PAD_LEFT | PAD_B, 48
	demo_input PAD_B, 10
	demo_input PAD_NONE, 244
	db $02, $f0 ; leftover, not played

; demo input recording 3: (buttons, frames) pairs, read by the joypad routine
DemoInput3:
	demo_input PAD_NONE, 29
	demo_input PAD_RIGHT | PAD_B, 4
	demo_input PAD_B, 2
	demo_input PAD_LEFT | PAD_B, 6
	demo_input PAD_B, 1
	demo_input PAD_RIGHT | PAD_B, 7
	demo_input PAD_RIGHT | PAD_B | PAD_A, 12
	demo_input PAD_RIGHT | PAD_B, 4
	demo_input PAD_RIGHT | PAD_B | PAD_A, 12
	demo_input PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 11
	demo_input PAD_RIGHT | PAD_B, 63
	demo_input PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_RIGHT | PAD_B, 13
	demo_input PAD_DOWN | PAD_B | PAD_A, 2
	demo_input PAD_B | PAD_A, 1
	demo_input PAD_LEFT | PAD_B | PAD_A, 9
	demo_input PAD_LEFT | PAD_B, 2
	demo_input PAD_B, 1
	demo_input PAD_DOWN | PAD_B, 2
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 35
	demo_input PAD_DOWN | PAD_B, 6
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 41
	demo_input PAD_DOWN | PAD_B, 4
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 31
	demo_input PAD_DOWN | PAD_B, 3
	demo_input PAD_LEFT | PAD_B, 9
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 68
	demo_input PAD_LEFT | PAD_B, 8
	demo_input PAD_B, 11
	demo_input PAD_DOWN | PAD_B, 1
	demo_input PAD_B, 1
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 11
	demo_input PAD_RIGHT | PAD_B, 33
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 4
	demo_input PAD_DOWN | PAD_B, 11
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 17
	demo_input PAD_RIGHT | PAD_B, 54
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 22
	demo_input PAD_DOWN | PAD_B, 12
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 101
	demo_input PAD_DOWN | PAD_B, 11
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 37
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_LEFT | PAD_B, 6
	demo_input PAD_B, 26
	demo_input PAD_DOWN | PAD_B, 1
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 14
	demo_input PAD_DOWN | PAD_B, 10
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 37
	demo_input PAD_DOWN | PAD_B, 6
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 35
	demo_input PAD_DOWN | PAD_B, 18
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 14
	demo_input PAD_DOWN | PAD_B, 4
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 17
	demo_input PAD_RIGHT | PAD_B, 51
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 33
	demo_input PAD_RIGHT | PAD_B, 1
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 1
	demo_input PAD_RIGHT | PAD_B, 75
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_UP | PAD_B, 1
	demo_input PAD_UP | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_B | PAD_A, 23
	demo_input PAD_UP | PAD_B, 7
	demo_input PAD_UP | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 5
	demo_input PAD_RIGHT | PAD_B, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 18
	demo_input PAD_UP | PAD_B, 2
	demo_input PAD_UP | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_B, 3
	demo_input PAD_UP | PAD_LEFT | PAD_B, 4
	demo_input PAD_LEFT | PAD_B, 9
	demo_input PAD_UP | PAD_LEFT | PAD_B, 3
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B, 6
	demo_input PAD_LEFT | PAD_B, 17
	demo_input PAD_UP | PAD_LEFT | PAD_B, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_LEFT | PAD_B, 2
	demo_input PAD_UP | PAD_B, 3
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 1
	demo_input PAD_UP | PAD_LEFT | PAD_B, 1
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 7
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B, 1
	demo_input PAD_UP | PAD_B, 6
	demo_input PAD_UP | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 1
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 31
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 1
	demo_input PAD_UP | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_LEFT | PAD_B, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_B, 10
	demo_input PAD_UP | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 1
	demo_input PAD_LEFT | PAD_B | PAD_A, 3
	demo_input PAD_LEFT | PAD_B, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B, 4
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_LEFT | PAD_B, 13
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B, 4
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_LEFT | PAD_B, 2
	demo_input PAD_UP | PAD_B, 3
	demo_input PAD_UP | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 19
	demo_input PAD_RIGHT | PAD_B, 24
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 5
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 2
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_LEFT | PAD_B, 13
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_B, 12
	demo_input PAD_UP | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 1
	demo_input PAD_LEFT | PAD_B | PAD_A, 5
	demo_input PAD_LEFT | PAD_B, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_LEFT | PAD_B, 3
	demo_input PAD_UP | PAD_B, 3
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 9
	demo_input PAD_UP | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 1
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_LEFT | PAD_B, 3
	demo_input PAD_UP | PAD_B, 2
	demo_input PAD_UP | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_B, 6
	demo_input PAD_UP | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 2
	demo_input PAD_LEFT | PAD_B | PAD_A, 5
	demo_input PAD_LEFT | PAD_B, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B, 3
	demo_input PAD_UP | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_B, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_LEFT | PAD_B, 2
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_B, 13
	demo_input PAD_UP | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_B, 6
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_LEFT | PAD_B, 3
	demo_input PAD_UP | PAD_B, 3
	demo_input PAD_UP | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B, 6
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_B, 7
	demo_input PAD_UP | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_B, 9
	demo_input PAD_UP | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_B | PAD_A, 5
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_B, 9
	demo_input PAD_UP | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B, 2
	demo_input PAD_UP | PAD_B, 22
	demo_input PAD_UP | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 8
	demo_input PAD_RIGHT | PAD_B, 52
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 1
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 12
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_RIGHT | PAD_B, 84
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 27
	demo_input PAD_B, 6
	demo_input PAD_LEFT | PAD_B, 16
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 9
	demo_input PAD_LEFT | PAD_B, 30
	demo_input PAD_B, 2
	demo_input PAD_DOWN | PAD_B, 15
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 6
	demo_input PAD_RIGHT | PAD_B, 17
	demo_input PAD_B, 13
	demo_input PAD_DOWN | PAD_B, 4
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 3
	demo_input PAD_LEFT | PAD_B, 16
	demo_input PAD_LEFT | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_B | PAD_A, 1
	demo_input PAD_LEFT | PAD_B, 12
	demo_input PAD_DOWN | PAD_B, 27
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 3
	demo_input PAD_DOWN | PAD_B, 7
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 34
	demo_input PAD_DOWN | PAD_B, 7
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 41
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 3
	demo_input PAD_RIGHT | PAD_B, 52
	demo_input PAD_RIGHT | PAD_B | PAD_A, 1
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 1
	demo_input PAD_RIGHT | PAD_B, 11
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 16
	demo_input PAD_RIGHT | PAD_B, 10
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 30
	demo_input PAD_RIGHT | PAD_B, 3
	demo_input PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_RIGHT | PAD_B, 20
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 2
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 8
	demo_input PAD_RIGHT | PAD_B, 10
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 24
	demo_input PAD_DOWN | PAD_B, 3
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 43
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 19
	demo_input PAD_DOWN | PAD_B, 1
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 1
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 48
	demo_input PAD_DOWN | PAD_B, 14
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 14
	demo_input PAD_DOWN | PAD_B, 12
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 11
	demo_input PAD_DOWN | PAD_B, 6
	demo_input PAD_B, 2
	demo_input PAD_DOWN | PAD_B, 1
	demo_input PAD_B, 22
	demo_input PAD_DOWN | PAD_B, 23
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 16
	demo_input PAD_B, 8
	demo_input PAD_RIGHT | PAD_B, 11
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 7
	demo_input PAD_DOWN | PAD_B, 10
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 25
	demo_input PAD_DOWN | PAD_B, 13
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 11
	demo_input PAD_DOWN | PAD_B, 20
	demo_input PAD_DOWN | PAD_B | PAD_A, 2
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B | PAD_A, 2
	demo_input PAD_RIGHT | PAD_B | PAD_A, 1
	demo_input PAD_B | PAD_A, 2
	demo_input PAD_B, 2
	demo_input PAD_LEFT | PAD_B, 7
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 46
	demo_input PAD_LEFT | PAD_B, 17
	demo_input PAD_LEFT | PAD_B | PAD_A, 9
	demo_input PAD_LEFT | PAD_B, 167
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 18
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 35
	demo_input PAD_RIGHT | PAD_B, 12
	demo_input PAD_B, 1
	demo_input PAD_DOWN | PAD_B, 1
	demo_input PAD_B, 1
	demo_input PAD_LEFT | PAD_B, 11
	demo_input PAD_B, 1
	demo_input PAD_DOWN | PAD_B, 2
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 45
	demo_input PAD_RIGHT | PAD_B, 19
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 1
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 17
	demo_input PAD_LEFT | PAD_B, 19
	demo_input PAD_DOWN | PAD_B, 16
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 5
	demo_input PAD_DOWN | PAD_B, 2
	demo_input PAD_B, 1
	demo_input PAD_RIGHT | PAD_B, 18
	demo_input PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_RIGHT | PAD_B, 11
	demo_input PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_RIGHT | PAD_B, 9
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 15
	demo_input PAD_RIGHT | PAD_B, 59
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 2
	demo_input PAD_DOWN | PAD_B, 3
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 8
	demo_input PAD_DOWN | PAD_B, 8
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 17
	demo_input PAD_RIGHT | PAD_B, 23
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 13
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 10
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 1
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_B, 2
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 15
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 19
	demo_input PAD_UP | PAD_B, 17
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 30
	demo_input PAD_UP | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_LEFT | PAD_B, 9
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_LEFT | PAD_B, 10
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B, 16
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 36
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_UP | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 3
	demo_input PAD_RIGHT | PAD_B, 22
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 53
	demo_input PAD_DOWN | PAD_B, 4
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 43
	demo_input PAD_DOWN | PAD_B, 8
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 28
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 1
	demo_input PAD_LEFT | PAD_B, 5
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 1
	demo_input PAD_DOWN | PAD_B, 10
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 12
	demo_input PAD_DOWN | PAD_B, 4
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 12
	demo_input PAD_DOWN | PAD_B, 4
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 11
	demo_input PAD_DOWN | PAD_B, 7
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 2
	demo_input PAD_DOWN | PAD_B, 5
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 21
	demo_input PAD_DOWN | PAD_B, 6
	demo_input PAD_DOWN | PAD_LEFT | PAD_B, 4
	demo_input PAD_DOWN | PAD_B, 10
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 3
	demo_input PAD_DOWN | PAD_B, 1
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 11
	demo_input PAD_DOWN | PAD_B, 3
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 10
	demo_input PAD_RIGHT | PAD_B, 33
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 9
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 9
	demo_input PAD_RIGHT | PAD_B, 72
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 18
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_B, 6
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 11
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_B | PAD_A, 5
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 14
	demo_input PAD_UP | PAD_B, 1
	demo_input PAD_UP | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_LEFT | PAD_B, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_LEFT | PAD_B, 9
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_LEFT | PAD_B, 6
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_LEFT | PAD_B, 12
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_LEFT | PAD_B, 10
	demo_input PAD_UP | PAD_B, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 14
	demo_input PAD_RIGHT | PAD_B, 8
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 25
	demo_input PAD_RIGHT | PAD_B, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 7
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 6
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 5
	demo_input PAD_UP | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_B, 4
	demo_input PAD_UP | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 3
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 2
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 8
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 4
	demo_input PAD_UP | PAD_RIGHT | PAD_B | PAD_A, 9
	demo_input PAD_UP | PAD_B, 5
	demo_input PAD_UP | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_B | PAD_A, 2
	demo_input PAD_UP | PAD_B, 16
	demo_input PAD_B, 1
	demo_input PAD_LEFT | PAD_B, 1
	demo_input PAD_LEFT | PAD_B | PAD_A, 4
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 7
	demo_input PAD_UP | PAD_LEFT | PAD_B, 8
	demo_input PAD_UP | PAD_B, 3
	demo_input PAD_UP | PAD_LEFT | PAD_B, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 6
	demo_input PAD_UP | PAD_LEFT | PAD_B, 22
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 3
	demo_input PAD_UP | PAD_LEFT | PAD_B, 11
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_LEFT | PAD_B, 5
	demo_input PAD_UP | PAD_LEFT | PAD_B | PAD_A, 10
	demo_input PAD_UP | PAD_LEFT | PAD_B, 8
	demo_input PAD_UP | PAD_B, 2
	demo_input PAD_UP | PAD_RIGHT | PAD_B, 2
	demo_input PAD_RIGHT | PAD_B, 7
	demo_input PAD_DOWN | PAD_RIGHT | PAD_B, 28
	demo_input PAD_RIGHT | PAD_B, 5
	demo_input PAD_RIGHT, 4
	demo_input PAD_NONE, 178
	db $e0 ; leftover, not played

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 93 tiles; COLLECT THE STARS bonus intro picture, stage type 1 (05:6246); ends with 1 zero pad byte
CollectTheStarsTiles:
	asset "CollectTheStarsTiles"
IF _US || _PROTO

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank14Garbage:
	leftover $00b5
ELIF _REVA

Padding_14:
	leftover $0116
ELIF _JPPROTO

SheepyShopTilemap:
	asset "SheepyShopTilemap"

Padding_14:
	leftover $005f
ELIF _JP

SheepyShopTilemap:
	asset "SheepyShopTilemap"

Padding_14:
	ds 936, $00
ENDC
