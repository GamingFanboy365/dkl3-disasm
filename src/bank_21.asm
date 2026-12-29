IF _JP

SECTION "Bank 21", ROMX[$4000], BANK[$21]

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Machine:
	metatile_plane "GBCBlockAttributes_Machine", 95, 0

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Coral:
	metatile_plane "GBCBlockAttributes_Coral", 50, 0

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Tube:
	metatile_plane "GBCBlockAttributes_Tube", 106, 0
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 1
	metatile_plane "GBCBlockAttributes_Coral", 50, 1
	metatile_plane "GBCBlockAttributes_Tube", 106, 1
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 2
	metatile_plane "GBCBlockAttributes_Coral", 50, 2
	metatile_plane "GBCBlockAttributes_Tube", 106, 2
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 3
	metatile_plane "GBCBlockAttributes_Coral", 50, 3
	metatile_plane "GBCBlockAttributes_Tube", 106, 3
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 4
	metatile_plane "GBCBlockAttributes_Coral", 50, 4
	metatile_plane "GBCBlockAttributes_Tube", 106, 4
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 5
	metatile_plane "GBCBlockAttributes_Coral", 50, 5
	metatile_plane "GBCBlockAttributes_Tube", 106, 5
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 6
	metatile_plane "GBCBlockAttributes_Coral", 50, 6
	metatile_plane "GBCBlockAttributes_Tube", 106, 6
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 7
	metatile_plane "GBCBlockAttributes_Coral", 50, 7
	metatile_plane "GBCBlockAttributes_Tube", 106, 7
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 8
	metatile_plane "GBCBlockAttributes_Coral", 50, 8
	metatile_plane "GBCBlockAttributes_Tube", 106, 8
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 9
	metatile_plane "GBCBlockAttributes_Coral", 50, 9
	metatile_plane "GBCBlockAttributes_Tube", 106, 9
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 10
	metatile_plane "GBCBlockAttributes_Coral", 50, 10
	metatile_plane "GBCBlockAttributes_Tube", 106, 10
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 11
	metatile_plane "GBCBlockAttributes_Coral", 50, 11
	metatile_plane "GBCBlockAttributes_Tube", 106, 11
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 12
	metatile_plane "GBCBlockAttributes_Coral", 50, 12
	metatile_plane "GBCBlockAttributes_Tube", 106, 12
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 13
	metatile_plane "GBCBlockAttributes_Coral", 50, 13
	metatile_plane "GBCBlockAttributes_Tube", 106, 13
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 14
	metatile_plane "GBCBlockAttributes_Coral", 50, 14
	metatile_plane "GBCBlockAttributes_Tube", 106, 14
	ds 5, $00
	metatile_plane "GBCBlockAttributes_Machine", 95, 15
	metatile_plane "GBCBlockAttributes_Coral", 50, 15
	metatile_plane "GBCBlockAttributes_Tube", 106, 15

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Coral:
	rgb  0, 0, 0,   0, 6,11,   0,17,23,  18,23,28
	rgb  0, 0, 0,   0, 6,11,   0,17,23,  31, 0,25
	rgb  0, 0, 0,   0, 6,11,  31,10,14,  18,23,28
	rgb 13, 0, 5,  25, 5,16,  31,14,26,  18,23,28
	rgb  0, 0, 0,   0, 6,11,   0,17,23,  22, 7,31
	rgb  0, 0, 0,  13, 7, 2,  26,15, 3,  18,23,28
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Mill:
	rgb  0, 0, 0,   8,11,10,  16,19,21,  22,23,14
	rgb  0, 0, 0,  10,10,10,  19,19,18,  22,23,14
	rgb  0, 0, 0,   9, 6, 0,  17,12, 0,  27,23,11
	rgb  0, 0, 0,   9, 6, 0,  17,12, 0,  22,23,14
	rgb  0, 0, 0,  12,13, 1,  18,19, 8,  22,23,14
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_River:
	rgb  0, 0, 0,  10, 6, 0,  19,12, 2,  27,26,13
	rgb  0, 0, 0,   8, 8, 0,   8,17, 0,  27,26,13
	rgb  0, 0, 0,  10, 6, 0,   8,17, 0,  27,26,13
	rgb  0, 0, 0,   1, 9, 7,   7,15,13,  14,22,20
	rgb  0, 0, 0,   0,11, 5,   9,22,11,  24,25,19
	rgb  0, 0, 0,  11, 7, 0,   9,22,11,  24,25,19
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Snow:
	rgb  4, 2, 4,   4,13,12,  14,25,24,  21,31,31
	rgb  4, 2, 4,  11, 8, 0,  22,15, 4,  21,31,31
	rgb  4, 2, 4,   3, 9, 0,  10,21, 0,  21,31,31
	rgb  4, 2, 4,   8, 8, 8,  18,18,18,  21,31,31
	rgb  4, 2, 4,   8, 8, 8,  14,24,23,  21,31,31
	rgb  4, 2, 4,  11, 8, 0,  22,15, 4,  31,28,21
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Stilt:
	rgb  5, 0, 0,  11, 7, 0,  19,11, 0,   9,20,31
	rgb  5, 0, 0,  11, 7, 0,  19,11, 0,  24,19,12
	rgb 31,31,31,  31,31,31,  12,25,31,   9,20,31
	rgb  5, 0, 0,   9, 9, 8,  18,18,18,   9,20,31
	rgb  0,11, 9,   5,19,17,  11,25,21,  17,31,27
	rgb  0, 3, 3,   3,10, 8,   3,15,11,  31,31,31
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Tree:
	rgb  0, 0, 0,  13, 9, 1,  19,15, 3,  27,25,14
	rgb  0, 0, 0,  11, 2, 0,  20, 9, 4,  17,29,23
	rgb  0, 0, 0,   0, 9, 1,   4,19, 6,  17,29,23
	rgb  0, 0, 0,  11, 7, 0,  17,13, 1,  27,25,14
	rgb  0, 0, 0,  11, 2, 0,  20, 9, 4,  31,22,17
	rgb  0, 0, 0,   9, 5, 0,  15,11, 1,  17,13, 3
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Cliff:
	rgb  0, 0, 0,  12, 7, 0,  23,15, 4,  26,24,14
	rgb  0, 0, 0,   4,11, 0,  10,21, 0,  26,24,14
	rgb  0, 0, 0,  12, 4, 2,  21,10, 7,  26,24,14
	rgb  0, 0, 0,  11,10, 0,  21,19, 4,  26,24,14
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Falls:
	rgb  0, 0, 0,  13, 8, 0,  21,16, 8,  29,24,14
	rgb  0, 0, 0,   5, 9, 0,   7,19, 0,  24,27, 0
	rgb  0, 0, 0,  13, 8, 0,  21,16, 8,  24,27, 0
	rgb  0, 0, 0,   7, 2, 0,  13, 8, 2,  19,14, 7
	rgb  0, 0, 0,   6,12,31,  10,16,31,  14,20,31
	rgb  0, 0, 0,  13, 8, 0,  10,16,31,  14,20,31
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Cave:
	rgb  3, 0, 0,   2, 2,12,   9, 9,19,  18,18,26
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Jungle:
	rgb  0, 0, 0,   3, 8, 0,   8,17, 0,  20,23,17
	rgb  0, 0, 0,  11, 6, 0,  21,11, 0,  29,21,11
	rgb  0, 0, 0,  11, 6, 0,  21,11, 0,  20,23,17
	rgb  0, 0, 0,   3, 8, 0,  14,15,13,  20,23,17
	rgb  0, 0, 0,   3, 8, 0,  15,12, 0,  25,23, 9
	rgb  0, 0, 0,   3, 8, 0,   8,17, 0,  20,23,17
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Machine:
	rgb  0, 0, 0,  10,10, 0,  16,17, 0,  30,31,17
	rgb  0, 0, 0,  13, 5, 2,  21,13, 5,  30,31,17
	rgb  0, 0, 0,  10,10, 0,  16,17, 0,  31,31, 0
	rgb  0, 0, 0,   9, 6, 1,  16,13, 1,  30,31,17
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb 31,31,31,  31,31,31,  31,31,31,  31,31,31
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Tube:
	rgb  0, 0, 0,  13, 5, 0,  21,10, 0,  31,20, 5
	rgb  0, 0, 0,   8, 4, 8,  15,11,15,  31,31,31
	rgb  0, 0, 0,   8, 4, 8,  21,10, 0,  31,31,31
	rgb  0, 0, 0,  11, 6, 0,  18,13, 1,  29,24, 8
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  18, 0, 0,  30, 0, 0,  31,31,31
	rgb  0, 0, 0,  22, 9, 0,  30,24,10,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_KRoolFarewell:
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  31,30,29
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  12,21,31
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,  20,15, 6,  29,25,18

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused01:
	rgb  6, 2, 0,  24, 6, 0,  31,11, 0,  31,21,12
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused02:
	rgb  0, 0, 0,   0, 4,16,   0,10,28,  31,31,31
	rgb  0, 0, 0,   0, 8, 6,   4,17,17,   0,19,31
	rgb  0, 0, 0,   8, 8, 5,  16,14,11,   0,19,31
	rgb  0, 0, 0,   8, 8, 5,  16,14,11,  31,31,27
	rgb  0, 0, 0,   8, 8, 5,   0,10,28,  31,31,27
	rgb  0, 0, 0,   0, 8, 6,   4,17,17,  21,27,25
	rgb  0, 0, 0,  17, 8, 0,  23,14, 0,  31,31,27
	rgb  0, 0, 0,  17, 8, 0,   0,10,28,  31,26,19

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused03:
	rgb  0, 0, 0,   0, 8,11,   0,11,26,  31,31,31
	rgb  0, 0, 0,   0, 9, 9,   7,20,13,  26,31,22
	rgb 31,31,31,  31,31,31,  19,27,31,   0,21,31
	rgb  0, 0, 0,  12, 7, 0,  20,13, 5,  30,23,14
	rgb  0, 0, 0,   0, 9, 9,   7,20,13,   0,21,31
	rgb  0, 0, 0,  12, 7, 0,  20,13, 5,   0,21,31
	rgb  0, 0, 0,   0, 9, 9,   0,11,26,  30,23,14
	rgb  0, 0, 0,   0, 9, 9,  20,13, 5,  30,23,14

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_LostWorldGate:
	rgb  0, 0, 0,   6, 6, 6,  16,15,15,  31,31,31
	rgb  0, 0, 0,   0,10, 2,   0,18, 4,  11,26,15
	rgb  0, 0, 0,   0,10, 2,   0,18, 4,  31,31,31
	rgb  0, 0, 0,  12, 5, 0,  21,12, 1,  31,31,31
	rgb  0, 0, 0,   0,10, 2,  16,15,15,  31,31,31
	rgb  0, 0, 0,  12, 5, 0,  16,15,15,  31,31,31
	rgb  0, 0, 0,   6, 6, 6,  16,15,15,  31,31,31
	rgb  0, 0, 0,   6, 6, 6,  16,15,15,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused05:
	rgb  0, 0, 0,   8, 8, 8,  22,22,22,  31,31,31
	rgb  0, 0, 0,  31,31,31,  18,27,31,   0,19,31
	rgb  0, 0, 0,   8, 8, 5,  16,14,11,   0,19,31
	rgb  0, 0, 0,   8, 8, 5,  16,14,11,  26,26,21
	rgb  0, 0, 0,   8, 8, 5,  31,31, 0,   0,19,31
	rgb  0, 0, 0,   0, 8, 6,   4,17,17,  26,26,21
	rgb  0, 0, 0,  31,31,31,   0,10,28,  31,31,31
	rgb  0, 0, 0,   0, 8, 6,   0,10,28,   0,19,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused06:
	rgb  5, 2, 0,   0,11, 2,   3,24, 9,  26,30,31
	rgb  5, 2, 0,   8, 9, 0,  19,18, 4,  31,29,19
	rgb  5, 2, 0,   8, 8, 8,  17,17,18,  26,30,31
	rgb  5, 2, 0,   8, 9, 0,  19,18, 4,  31,29, 0
	rgb  5, 2, 0,  12, 6, 0,  21,14, 7,  31,29,18
	rgb  5, 2, 0,  12, 6, 0,  21,14, 7,  26,30,31
	rgb  0, 0, 0,  26,30,31,   3,24, 9,  31,31,31
	rgb  0, 0, 0,   8, 8, 8,  17,17,18,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused07:
	rgb  3, 3, 0,  15, 7, 0,  24,15, 4,  31,26,18
	rgb  3, 3, 0,  31,31,31,  17,24,31,   7,17,31
	rgb  3, 3, 0,  15, 7, 0,  24,15, 4,   7,17,31
	rgb  3, 3, 0,   0,11, 0,   9,23, 0,   7,17,31
	rgb  3, 3, 0,   0,11, 0,   9,23, 0,  27,27,18
	rgb  3, 3, 0,  15, 7, 0,   9,23, 0,  31,26,18
	rgb  3, 3, 0,   0,11, 0,   9,23, 0,  31,26,18
	rgb  3, 3, 0,  15, 7, 0,  20,25,28,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_SheepyShop:
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb 31, 0, 0,  14, 5, 0,  31,27, 0,  31,31,31
	rgb  4, 2, 0,  14, 5, 0,  28,12, 0,  31,31,31
	rgb  4, 2, 0,  11, 1, 1,  22, 9, 9,  31,23,23
	rgb  4, 2, 0,  14, 5, 0,  28,12, 0,  31,24,10
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused09:
	rgb  0, 0, 0,   8, 8, 8,  16,16,16,  31,31,31
	rgb  0, 0, 0,   8, 8, 8,  16,16,16,  31,31,31
	rgb  0, 0, 0,  11, 5, 0,  22,11, 4,  31,31,31
	rgb  0, 0, 0,  11, 5, 0,  16,16,16,  31,31,31
	rgb  0, 0, 0,   8, 8, 8,  22,11, 4,  31,27,17
	rgb  0, 0, 0,   8, 8, 8,  22,11, 4,  31,31,31
	rgb  0, 0, 0,  11, 5, 0,  22,11, 4,  31,27,17
	rgb  0, 0, 0,   8, 8, 8,  16,16,16,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_BashTheBaddies:
	rgb  0, 0, 0,  19, 0, 9,  31, 0,20,  31,19,28
	rgb  0, 0, 0,  15, 5, 1,  22,12, 0,  31,30,19
	rgb  0, 0, 0,   2,16,31,  11,23,31,  23,30,31
	rgb  0, 0, 0,  13,11, 0,  31,29, 0,  31,31,20
	rgb  0, 0, 0,   2,16,31,  22,12, 0,  23,30,31
	rgb  0, 0, 0,  15, 5, 1,  22,12, 0,  31,31,31
	rgb  0, 0, 0,  19, 0, 9,  22,12, 0,  31,19,28
	rgb  0, 0, 0,  13,11, 0,  31, 0,20,  31,19,28

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused11:
	rgb  0, 0, 0,  31, 0, 0,  31,20, 0,  31,30, 0
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused12:
	rgb  0, 0, 0,   0,13, 0,   0,16,31,  31,31,31
	rgb  0, 0, 0,   0,13, 0,  10,19, 0,  24,31,15
	rgb  0, 0, 0,   0,13, 0,  10,19, 0,  31,31, 7
	rgb  0, 0, 0,   0,13, 0,   4,23,12,  31,31,31
	rgb  0, 0, 0,   0,13, 0,   0,16,31,  31,31,31
	rgb  0, 0, 0,   0,13, 0,   4,23,12,  31,31,31
	rgb  0, 0, 0,   8, 8, 7,   0,16,31,  31,31,31
	rgb  0, 0, 0,   8, 8, 7,  18,19,17,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_FileSelect:
	rgb  0, 0, 0,   7, 7, 0,  17,17, 0,  31,31, 0
	rgb  0, 0, 0,  12, 5, 0,  23,12, 0,  31,24,17
	rgb  0, 0, 0,  31, 0, 0,  31,18,22,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_TimeAttackComplete:
	rgb  0, 0, 0,   6, 6, 0,  15,16, 0,  31,31, 0
	rgb  0, 0, 0,  11, 5, 0,  15,16, 0,  31,31, 0
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_CollectTheStars:
	rgb  0, 0, 0,   8, 8, 8,  21,21,21,  31,31,31
	rgb  0, 0, 0,  12, 4, 0,  22,11, 0,  31,25,16
	rgb  0, 0, 0,   0,14,28,  11,15,21,  22,28,31
	rgb  0, 0, 0,  16, 0, 8,  31, 5,18,  31,18,27
	rgb  0, 0, 0,  12, 4, 0,  22,11, 0,  31,31,31
	rgb  0, 0, 0,  27, 0, 0,  31,15,15,  31,31,31
	rgb  0, 0, 0,  12, 4, 0,  22,16, 5,  31,31, 0
	rgb  0, 0, 0,  14, 9, 0,  21,18, 8,  31,30, 0

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_TimeAttackMenu:
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  15, 7, 0,  25,15, 0,  31,24,18
	rgb  0, 0, 0,   9, 9, 0,  19,19, 0,  31,29, 0
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused17:
	rgb  0, 0, 0,  10,10,10,   0,13,31,  31,31,31
	rgb  0, 0, 0,  16, 7, 0,  25,14, 0,  31,25,16
	rgb  0, 0, 0,  16, 7, 0,   0,13,31,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  16, 7, 0,  20,20,20,  31,31,31
	rgb  0, 0, 0,  16, 7, 0,  25,14, 0,  31,31,31
	rgb  0, 0, 0,  16, 7, 0,   0,13,31,  31,25,16
	rgb  0, 0, 0,  10,10,10,  15,22,31,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap5:
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  31,31,31
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   7, 8, 6,   9,20, 0,  29,25,17
	rgb  0, 0, 0,   7, 8, 6,  15,16,12,  26,27,25
	rgb  0, 0, 0,  17, 3, 0,  20,15, 6,  29,25,17
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,   9,20, 0,  29,25,18

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused19:
	rgb  0, 0, 0,   1, 6,10,   8,15,20,  31,31,31
	rgb  0, 0, 0,  15, 8, 0,  25,15, 0,  31,27,19
	rgb  0, 0, 0,  15, 8, 0,   8,15,20,  31,31,31
	rgb  0, 0, 0,   1, 6,10,   8,15,20,  23,28,31
	rgb  0, 0, 0,   0,12, 0,   8,15,20,   8,24,16
	rgb  0, 0, 0,  15, 8, 0,  25,15, 0,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap4:
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  31,31,31
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  12,21,31
	rgb  0, 0, 0,  31,30,29,   7,14,23,  12,21,31
	rgb  0, 0, 0,  17, 3, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,  20,15, 6,  29,25,18

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap3:
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  31,31,31
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  12,21,31
	rgb  0, 0, 0,  31,30,29,   7,14,23,  12,21,31
	rgb  0, 0, 0,  17, 3, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,  20,15, 6,  29,25,18

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap2:
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  31,31,31
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  12,21,31
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  12,21,31
	rgb  0, 0, 0,  31,30,29,   7,14,23,  12,21,31
	rgb  0, 0, 0,   0,13, 4,  20,16, 7,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  29,25,18

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap1:
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  31,31,31
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  12,21,31
	rgb  0, 0, 0,   0,11, 0,   7,14,23,  12,21,31
	rgb  0, 0, 0,  17, 3, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  29,25,18

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap0:
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  31,31,31
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  12,21,31
	rgb  0, 0, 0,   0,11, 0,   7,14,23,  12,21,31
	rgb  0, 0, 0,  17, 3, 0,  20,15, 6,  12,21,31
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  27,24,18

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found; its size and colours fit the unreferenced monochrome title 14:52b1 + 1b:79ff
ScreenPalettes_OldTitle:
	rgb  0, 0, 0,  31, 0, 0,  29,16, 0,  31,30, 0
	rgb  0, 0, 0,  12, 4, 0,  29,16, 0,  31,26,17
	rgb  0, 0, 0,  17,15, 0,  31,27, 5,  31,31,20
	rgb  0, 0, 0,  23, 4,10,  31, 9,20,  31,21,28
	rgb  0, 0, 0,  12, 4, 0,  29,16, 0,  31,31,31
	rgb  0, 0, 0,  31, 0, 0,  31,15,15,  31,31,31
	rgb  0, 0, 0,  12, 4, 0,  23,22, 0,  31,31,15
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused26:
	rgb  0, 0, 0,  12, 7, 0,  24,17, 6,  31,27,21
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WrinklyRefuge:
	rgb  5, 2, 0,  11, 5, 1,  21,12, 0,  31,31,31
	rgb  5, 2, 0,   0,12, 0,  24,10, 7,  31,31,31
	rgb  5, 2, 0,  10, 0,17,  20, 7,28,  31,31,31
	rgb  5, 2, 0,  15, 0, 0,  21,12, 0,  31,31,31
	rgb  5, 2, 0,  17, 6, 3,  24,10, 7,  31,24,24
	rgb  5, 2, 0,  17, 6, 3,  24,10, 7,  31,31,18
	rgb  5, 2, 0,  11, 6, 0,  24,10, 7,  31,31,31
	rgb  0, 0, 0,   7, 7, 7,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused28:
	rgb  0, 0, 0,   0,12, 5,   0,25,15,  31,31,31
	rgb  0, 0, 0,  13, 8, 3,  24,16,10,  31,29,25
	rgb  0, 0, 0,   6, 6,13,   8, 8,31,  23,27,31
	rgb  0, 0, 0,  31, 0, 0,  31, 0, 0,  31,31,31
	rgb  0, 0, 0,  10,10, 0,  20,20, 0,  31,31, 0
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused29:
	rgb  0, 0, 0,   0, 4,13,  20,20,20,  31,31,31
	rgb  0, 0, 0,  12, 6, 0,  21,12, 1,  31,27,19
	rgb  0, 0, 0,   0,12, 7,  21,12, 1,  31,27,19
	rgb  0, 0, 0,   0,12, 7,   3,20, 9,  18,28,19
	rgb  0, 0, 0,  21, 0, 0,  21,12, 1,  31,30, 0
	rgb  0, 0, 0,  12, 6, 0,  21,12, 1,  31,30, 0
	rgb  0, 0, 0,   0,12, 7,  21,12, 1,  31,30, 0
	rgb  0, 0, 0,   0, 4,13,   3,20, 9,  18,28,19

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused30:
	rgb  0, 0, 0,  12, 4, 2,  20,10, 0,  30,31,29
	rgb  0, 4, 6,   5, 9, 6,  19,19, 7,  30,31,29
	rgb  0, 0, 0,  12, 4, 2,  20,10, 0,  31,25,18
	rgb  0, 0, 0,  12, 4, 2,  11,11, 3,   0, 6, 6
	rgb  0, 0, 0,  21, 1, 0,  20,10, 0,  31,25,18
	rgb  0, 0, 0,   5, 5,16,  20,10, 0,  30,31,29
	rgb  0, 0, 0,   9, 9, 9,  18,18,18,  31,31,31
	rgb  0, 0, 0,   9, 9, 9,  18,18,18,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused31:
	rgb  0, 0, 0,   4, 4,13,  12,12,21,  26,26,20
	rgb  0, 0, 0,   4, 4,13,  12,12,21,  31,30, 0
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_GameOver:
	rgb  0, 0, 0,  15, 5, 0,  24,12, 0,  31,26,20
	rgb  0, 0, 0,  15, 5, 0,  24,12, 0,  31,31,31
	rgb  0, 0, 0,  15, 5, 0,   4,15,28,  13,25,31
	rgb  0, 0, 0,  15, 5, 0,  31, 8,22,  31,21,25
	rgb  0, 0, 0,  15, 5, 0,  18,17, 0,  31,29, 0
	rgb  0, 0, 0,  10, 0, 0,  31, 0, 1,  31,31,31
	rgb  0, 0, 0,   0,10, 0,   0,31, 0,  31,31,31
	rgb  0, 0, 0,   0, 0,17,  11, 9,31,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap6:
	rgb  0, 0, 0,  11, 8, 0,   9,20, 0,  31,31,31
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,  17, 3, 0,   9,20, 0,  29,25,18
	rgb  0, 0, 0,   0,11, 0,   9,20, 0,  12,21,31
	rgb  0, 0, 0,   0,11, 0,   7,14,23,  12,21,31
	rgb  0, 0, 0,  17, 3, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  29,25,18
	rgb  0, 0, 0,  11, 8, 0,  20,15, 6,  12,21,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_FindTheToken:
	rgb  0, 0, 0,  17, 0, 9,  31, 0,21,  31,18,26
	rgb  0, 0, 0,  13, 6, 0,  23,13, 0,  31,26,18
	rgb  0, 0, 0,   0,10,20,   0,18,30,  23,30,31
	rgb  0, 0, 0,  15,15, 0,  31,31, 0,  31,31,21
	rgb  0, 0, 0,  15, 5, 0,  14,25,31,  23,30,31
	rgb  0, 0, 0,   9, 9, 0,  28,25, 0,  31,31,22
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_CardGame:
	rgb  5, 1, 0,  15, 8, 0,  23,13, 0,  31,29, 0
	rgb  0, 0, 0,   9, 8, 0,  16,16, 3,  31,29, 0
	rgb  0, 0, 0,  11, 0, 0,  31, 0, 0,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; 8 BG palettes
ScreenPalettes_Credits:
	rgb  0, 0, 0,   0,13,31,   0,13,31,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31
	rgb  0, 0, 0,  10,10,10,  20,20,20,  31,31,31

; all $ff
WhitePalettes:
	ds 64, $ff

; zero fill
Bank21Padding:
	ds 9093, $00
ENDC
