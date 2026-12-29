SECTION "Bank 09", ROMX[$4000], BANK[$09]
	db BANK(@)

SpritePadding_09:
	leftover $001f

Tiles_BaronKRoolenstein_0:
	asset "Tiles_BaronKRoolenstein_0"

Tiles_BaronKRoolenstein_1:
	asset "Tiles_BaronKRoolenstein_1"

Sprite_UnusedTailedFigure:
	db 1 ; frames
	sprite_frame 5, Tiles_UnusedTailedFigure_0
	db -20, -16,  -4, 7,  16, -1,  -17, 9,  16, -1

SpritePadding_09_2:
	leftover $0012

Tiles_UnusedTailedFigure_0:
	asset "Tiles_UnusedTailedFigure_0"

Sprite_DKBarrel:
	db 8 ; frames
	sprite_frame 6, Tiles_DKBarrel_0
	sprite_frame 6, Tiles_DKBarrel_1
	sprite_frame 6, Tiles_DKBarrel_2
	sprite_frame 6, Tiles_DKBarrel_3
	sprite_frame 6, Tiles_DKBarrel_4
	sprite_frame 6, Tiles_DKBarrel_5
	sprite_frame 6, Tiles_DKBarrel_6
	sprite_frame 6, Tiles_DKBarrel_7
	db -19, -11,  16, 0,  -13, 8,  16, 0,  -15, 7,  16, 0
	db -18, -10,  16, 0,  -13, 8,  16, 0,  -15, 7,  16, -1
	db -17, -9,  16, 0,  -13, 8,  16, 0,  -15, 7,  16, -1
	db -19, -11,  16, 0,  -13, 8,  16, 0,  -15, 7,  16, -1
	db -15, -14,  16, 0,  -17, 7,  16, 0,  -19, 7,  16, 1
	db -16, -14,  16, 1,  -17, 6,  16, 0,  -19, 8,  16, 0
	db -16, -14,  16, 1,  -17, 6,  16, 0,  -21, 8,  16, 0
	db -15, -12,  16, 0,  -18, 6,  16, 0,  -19, 8,  16, 0

SpritePadding_09_3:
	leftover $0007

Tiles_DKBarrel_0:
	asset "Tiles_DKBarrel_0"

Tiles_DKBarrel_1:
	asset "Tiles_DKBarrel_1"

Tiles_DKBarrel_2:
	asset "Tiles_DKBarrel_2"

Tiles_DKBarrel_3:
	asset "Tiles_DKBarrel_3"

Tiles_DKBarrel_4:
	asset "Tiles_DKBarrel_4"

Tiles_DKBarrel_5:
	asset "Tiles_DKBarrel_5"

Tiles_DKBarrel_6:
	asset "Tiles_DKBarrel_6"

Tiles_DKBarrel_7:
	asset "Tiles_DKBarrel_7"

Sprite_Dixie22:
	db 8 ; frames
	sprite_frame 5, Tiles_Dixie22_0
	sprite_frame 6, Tiles_Dixie22_1
	sprite_frame 5, Tiles_Dixie22_2
	sprite_frame 5, Tiles_Dixie22_3
	sprite_frame 6, Tiles_Dixie22_4
	sprite_frame 6, Tiles_Dixie22_5
	sprite_frame 6, Tiles_Dixie22_6
	sprite_frame 6, Tiles_Dixie22_7
	db -24, -12,  16, 3,  -16, 5,  16, 3,  -12, 5
	db -23, -12,  14, -1,  -14, 9,  16, -1,  -14, 9,  16, -1
	db -22, -13,  0, 8,  16, -1,  -16, 9,  16, -2
	db -23, -12,  0, 8,  16, -4,  -15, 12,  15, -4
	db -32, -9,  16, -3,  -8, 8,  16, 0,  -13, 8,  16, -2
	db -32, -10,  16, -2,  -7, 8,  16, -4,  -16, 12,  16, -4
	db -22, -13,  16, 4,  -16, 4,  16, 4,  -16, 4,  9, 1
	db -9, -14,  -14, 2,  16, 6,  -16, 2,  18, 7,  -16, 1

SpritePadding_09_4:
	leftover $000d

Tiles_Dixie22_0:
	asset "Tiles_Dixie22_0"

Tiles_Dixie22_1:
	asset "Tiles_Dixie22_1"

Tiles_Dixie22_2:
	asset "Tiles_Dixie22_2"

Tiles_Dixie22_3:
	asset "Tiles_Dixie22_3"

Tiles_Dixie22_4:
	asset "Tiles_Dixie22_4"

Tiles_Dixie22_5:
	asset "Tiles_Dixie22_5"

Tiles_Dixie22_6:
	asset "Tiles_Dixie22_6"

Tiles_Dixie22_7:
	asset "Tiles_Dixie22_7"

Sprite_Dixie23:
	db 8 ; frames
	sprite_frame 6, Tiles_Dixie23_0
	sprite_frame 6, Tiles_Dixie23_1
	sprite_frame 5, Tiles_Dixie23_2
	sprite_frame 7, Tiles_Dixie23_3
	sprite_frame 7, Tiles_Dixie23_4
	sprite_frame 6, Tiles_Dixie23_5
	sprite_frame 6, Tiles_Dixie23_6
	sprite_frame 6, Tiles_Dixie23_7
	db -16, -13,  -5, 3,  16, 5,  -16, 3,  16, 5,  -15, 3
	db -19, -13,  -3, 3,  16, 5,  -16, 3,  16, 5,  -11, 3
	db -24, -12,  0, 8,  16, -2,  -7, 4,  0, 8
	db -30, -15,  6, 8,  16, -2,  -16, 9,  16, -1,  -16, 9
	db 16, -1
	db -21, -18,  16, 4,  -16, 4,  0, 8,  16, 0,  -14, 8
	db 11, 8
	db -19, -17,  -1, 8,  16, 0,  -16, 8,  -1, 8,  16, 0
	db -16, -17,  -4, 8,  16, 5,  -16, 3,  16, 1,  -21, 7
	db -18, -16,  -2, 8,  16, 0,  -16, 8,  16, 0,  -19, 6

SpritePadding_09_5:
	leftover $0005

Tiles_Dixie23_0:
	asset "Tiles_Dixie23_0"

Tiles_Dixie23_1:
	asset "Tiles_Dixie23_1"

Tiles_Dixie23_2:
	asset "Tiles_Dixie23_2"

Tiles_Dixie23_3:
	asset "Tiles_Dixie23_3"

Tiles_Dixie23_4:
	asset "Tiles_Dixie23_4"

Tiles_Dixie23_5:
	asset "Tiles_Dixie23_5"

Tiles_Dixie23_6:
	asset "Tiles_Dixie23_6"

Tiles_Dixie23_7:
	asset "Tiles_Dixie23_7"

Sprite_NikNak:
	db 15 ; frames
	sprite_frame 6, Tiles_NikNak_0
	sprite_frame 6, Tiles_NikNak_1
	sprite_frame 6, Tiles_NikNak_2
	sprite_frame 6, Tiles_NikNak_3
	sprite_frame 6, Tiles_NikNak_4
	sprite_frame 6, Tiles_NikNak_5
	sprite_frame 5, Tiles_NikNak_6
	sprite_frame 6, Tiles_NikNak_7
	sprite_frame 5, Tiles_NikNak_8
	sprite_frame 5, Tiles_NikNak_9
	sprite_frame 4, Tiles_NikNak_10
	sprite_frame 3, Tiles_NikNak_11
	sprite_frame 5, Tiles_NikNak_12
	sprite_frame 3, Tiles_NikNak_13
	sprite_frame 3, Tiles_NikNak_14
	db -15, -10,  -4, 7,  16, -1,  -16, 9,  -6, 8,  22, -9
	db -22, -8,  16, 2,  -18, 6,  16, 0,  -3, 4,  -13, 8
	db -25, -7,  16, 0,  -16, 7,  16, -4,  -2, 8,  -13, 8
	db -20, -8,  16, 2,  -19, 6,  16, -4,  -4, 8,  -12, 8
	db -19, -10,  0, 8,  16, -5,  -15, 13,  -4, 6,  19, -11
	db -20, -8,  16, 0,  -22, 8,  16, -4,  -1, 8,  -11, 7
	db -25, -6,  16, 0,  -12, 8,  16, 0,  -6, 8
	db -22, -8,  16, 2,  -18, 6,  16, -4,  -3, 8,  -12, 8
	db -21, -8,  -2, 8,  16, -5,  -5, 8,  -12, 8
	db -23, -6,  16, 1,  -16, 3,  16, 4,  -16, 4
	db -10, -8,  0, 8,  2, 8,  -10, 3
	db -8, -8,  -1, 8,  -6, 6
	db -15, -6,  16, 3,  -16, 5,  16, -1,  -21, 7
	db -10, -5,  -1, 8,  -4, 3
	db -11, -6,  1, 8,  5, 4

SpritePadding_09_6:
	leftover $001c

Tiles_NikNak_0:
	asset "Tiles_NikNak_0"

Tiles_NikNak_1:
	asset "Tiles_NikNak_1"

Tiles_NikNak_2:
	asset "Tiles_NikNak_2"

Tiles_NikNak_3:
	asset "Tiles_NikNak_3"

Tiles_NikNak_4:
	asset "Tiles_NikNak_4"

Tiles_NikNak_5:
	asset "Tiles_NikNak_5"

Tiles_NikNak_6:
	asset "Tiles_NikNak_6"

Tiles_NikNak_7:
	asset "Tiles_NikNak_7"

Tiles_NikNak_8:
	asset "Tiles_NikNak_8"

Tiles_NikNak_9:
	asset "Tiles_NikNak_9"

Tiles_NikNak_10:
	asset "Tiles_NikNak_10"

Tiles_NikNak_11:
	asset "Tiles_NikNak_11"

Tiles_NikNak_12:
	asset "Tiles_NikNak_12"

Tiles_NikNak_13:
	asset "Tiles_NikNak_13"

Tiles_NikNak_14:
	asset "Tiles_NikNak_14"

Sprite_StarBarrel:
	db 8 ; frames
	sprite_frame 6, Tiles_StarBarrel_0
	sprite_frame 6, Tiles_StarBarrel_1
	sprite_frame 6, Tiles_StarBarrel_2
	sprite_frame 6, Tiles_StarBarrel_3
	sprite_frame 6, Tiles_StarBarrel_4
	sprite_frame 6, Tiles_StarBarrel_5
	sprite_frame 6, Tiles_StarBarrel_6
	sprite_frame 6, Tiles_StarBarrel_7
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -15, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0

SpritePadding_09_7:
	leftover $0007

Tiles_StarBarrel_0:
	asset "Tiles_StarBarrel_0"

Tiles_StarBarrel_1:
	asset "Tiles_StarBarrel_1"

Tiles_StarBarrel_2:
	asset "Tiles_StarBarrel_2"

Tiles_StarBarrel_3:
	asset "Tiles_StarBarrel_3"

Tiles_StarBarrel_4:
	asset "Tiles_StarBarrel_4"

Tiles_StarBarrel_5:
	asset "Tiles_StarBarrel_5"

Tiles_StarBarrel_6:
	asset "Tiles_StarBarrel_6"

Tiles_StarBarrel_7:
	asset "Tiles_StarBarrel_7"

Sprite_Splash:
	db 4 ; frames
	sprite_frame 2, Tiles_Splash_0
	sprite_frame 3, Tiles_Splash_1
	sprite_frame 5, Tiles_Splash_2
	sprite_frame 5, Tiles_Splash_3
	db -8, -4,  -14, 1
	db -12, -10,  -1, 7,  -11, 3
	db -21, -18,  -1, 8,  6, 8,  2, 8,  2, 3
	db -7, -18,  -3, 6,  0, 8,  -7, 8,  -2, 5

SpritePadding_09_8:
	leftover $0015

Tiles_Splash_0:
	asset "Tiles_Splash_0"

Tiles_Splash_1:
	asset "Tiles_Splash_1"

Tiles_Splash_2:
	asset "Tiles_Splash_2"

Tiles_Splash_3:
	asset "Tiles_Splash_3"

Sprite_BonusAndWarpBarrel:
	db 2 ; frames
	sprite_frame 8, Tiles_BonusAndWarpBarrel_0
	sprite_frame 9, Tiles_BonusAndWarpBarrel_1
	db -18, -12,  16, 0,  16, 5,  -32, 3,  16, 0,  16, 4
	db -32, 4,  16, 0
	db -18, -11,  16, 0,  16, 5,  -32, 3,  16, -2,  16, 6
	db -32, 4,  16, -2,  -2, 3

SpritePadding_09_9:
	leftover $0017

Tiles_BonusAndWarpBarrel_0:
	asset "Tiles_BonusAndWarpBarrel_0"

Tiles_BonusAndWarpBarrel_1:
	asset "Tiles_BonusAndWarpBarrel_1"

Sprite_Blank:
	db 1 ; frames
	sprite_frame 1, Tiles_Arich_3
	db 0, 0

SpritePadding_09_10:
	leftover $001a

Tiles_Arich_3:
	asset "Tiles_Arich_3"

Sprite_UnusedDust:
	db 4 ; frames
	sprite_frame 2, Tiles_UnusedDust_0
	sprite_frame 2, Tiles_UnusedDust_1
	sprite_frame 2, Tiles_UnusedDust_2
	sprite_frame 2, Tiles_UnusedDust_3
	db -3, -1,  -1, 8
	db -3, -1,  -1, 8
	db -3, -1,  0, 8
	db -3, -1,  0, 8

SpritePadding_09_11:
	leftover $0003

Tiles_UnusedDust_0:
	asset "Tiles_UnusedDust_0"

Tiles_UnusedDust_1:
	asset "Tiles_UnusedDust_1"

Tiles_UnusedDust_2:
	asset "Tiles_UnusedDust_2"

Tiles_UnusedDust_3:
	asset "Tiles_UnusedDust_3"

Sprite_Nid:
	db 8 ; frames
	sprite_frame 3, Tiles_Nid_0
	sprite_frame 3, Tiles_Nid_1
	sprite_frame 3, Tiles_Nid_2
	sprite_frame 5, Tiles_Nid_3
	sprite_frame 6, Tiles_Nid_4
	sprite_frame 6, Tiles_Nid_5
	sprite_frame 6, Tiles_Nid_6
	sprite_frame 5, Tiles_Nid_7
	db -5, -11,  -1, 8,  -3, 7
	db -8, -11,  2, 8,  0, 7
	db -7, -11,  0, 8,  0, 7
	db -8, -11,  16, 3,  -16, 5,  0, 7,  16, -3
	db -8, -11,  16, 0,  -16, 8,  16, 0,  -16, 7,  16, 0
	db -8, -11,  16, 1,  -16, 7,  16, 0,  -16, 7,  16, -1
	db -8, -11,  16, 0,  -16, 8,  16, -3,  -16, 10,  16, -2
	db -8, -11,  16, 3,  -16, 5,  0, 7,  16, -4

SpritePadding_09_12:
	leftover $001d

Tiles_Nid_0:
	asset "Tiles_Nid_0"

Tiles_Nid_1:
	asset "Tiles_Nid_1"

Tiles_Nid_2:
	asset "Tiles_Nid_2"

Tiles_Nid_3:
	asset "Tiles_Nid_3"

Tiles_Nid_4:
	asset "Tiles_Nid_4"

Tiles_Nid_5:
	asset "Tiles_Nid_5"

Tiles_Nid_6:
	asset "Tiles_Nid_6"

Tiles_Nid_7:
	asset "Tiles_Nid_7"

Sprite_Squawks:
	db 14 ; frames
	sprite_frame 6, Tiles_Squawks_0
	sprite_frame 5, Tiles_Squawks_1
	sprite_frame 6, Tiles_Squawks_2
	sprite_frame 6, Tiles_Squawks_3
	sprite_frame 6, Tiles_Squawks_4
	sprite_frame 7, Tiles_Squawks_5
	sprite_frame 6, Tiles_Squawks_6
	sprite_frame 6, Tiles_Squawks_7
	sprite_frame 6, Tiles_Squawks_8
	sprite_frame 6, Tiles_Squawks_9
	sprite_frame 6, Tiles_Squawks_10
	sprite_frame 7, Tiles_Squawks_11
	sprite_frame 7, Tiles_Squawks_12
	sprite_frame 7, Tiles_Squawks_13
	db -21, -16,  0, 8,  16, 0,  -17, 8,  16, 0,  -15, 8
	db -10, -16,  -6, 8,  -4, 8,  16, -4,  -16, 12
	db -10, -16,  -6, 8,  16, 0,  -21, 8,  16, 0,  -16, 8
	db -12, -16,  -5, 8,  16, 0,  -20, 8,  16, 0,  -16, 8
	db -18, -16,  0, 8,  16, 2,  -19, 6,  16, -4,  -16, 11
	db -24, -16,  -3, 6,  16, 1,  -15, 7,  16, 1,  -16, 7
	db 11, 1
	db -23, -16,  -4, 7,  16, 0,  -15, 8,  16, 0,  -13, 8
	db -11, -16,  -20, 7,  16, 1,  -16, 7,  16, 1,  -8, 7
	db -30, -11,  21, -4,  -20, 12,  15, -6,  -10, 14,  11, -6
	db -30, -12,  23, -3,  -22, 9,  16, -3,  -16, 11,  16, -3
	db -28, -12,  19, -3,  -19, 11,  16, -3,  0, 7,  -16, 4
	db -27, -13,  17, -3,  -16, 11,  15, -4,  -13, 12,  14, -4
	db -13, 8
	db -14, -17,  -11, 2,  16, 8,  -16, 0,  16, 8,  -16, 0
	db -1, 8
	db -24, -15,  18, 2,  -20, 4,  16, 0,  -15, 8,  16, 0
	db -10, 8

SpritePadding_09_13:
	leftover $0007

Tiles_Squawks_0:
	asset "Tiles_Squawks_0"

Tiles_Squawks_1:
	asset "Tiles_Squawks_1"

Tiles_Squawks_2:
	asset "Tiles_Squawks_2"

Tiles_Squawks_3:
	asset "Tiles_Squawks_3"

Tiles_Squawks_4:
	asset "Tiles_Squawks_4"

Tiles_Squawks_5:
	asset "Tiles_Squawks_5"

Tiles_Squawks_6:
	asset "Tiles_Squawks_6"

Tiles_Squawks_7:
	asset "Tiles_Squawks_7"

Tiles_Squawks_8:
	asset "Tiles_Squawks_8"

Tiles_Squawks_9:
	asset "Tiles_Squawks_9"

Tiles_Squawks_10:
	asset "Tiles_Squawks_10"

Tiles_Squawks_11:
	asset "Tiles_Squawks_11"

Tiles_Squawks_12:
	asset "Tiles_Squawks_12"

Tiles_Squawks_13:
	asset "Tiles_Squawks_13"
IF !_JP

Padding_09:
	leftover $0140
ELIF _JP

Padding_09:
	ds 320, $00
ENDC
