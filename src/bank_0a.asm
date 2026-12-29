SECTION "Bank 0a", ROMX[$4000], BANK[$0a]
	db BANK(@)

Sprite_Dixie24:
	db 5 ; frames
	sprite_frame 5, Tiles_Dixie24_0
	sprite_frame 5, Tiles_Dixie24_1
	sprite_frame 5, Tiles_Dixie24_2
	sprite_frame 5, Tiles_Dixie24_3
	sprite_frame 5, Tiles_Dixie24_4
	db -23, -11,  16, 2,  -16, 6,  16, 1,  -18, 4
	db -23, -11,  16, 2,  -16, 6,  16, 1,  -18, 4
	db -23, -11,  16, 2,  -16, 6,  16, 1,  -18, 4
	db -23, -11,  16, 2,  -16, 6,  16, 1,  -18, 4
	db -23, -11,  16, 2,  -16, 6,  16, 1,  -18, 4

SpritePadding_0a:
	leftover $001d

Tiles_Dixie24_0:
	asset "Tiles_Dixie24_0"

Tiles_Dixie24_1:
	asset "Tiles_Dixie24_1"

Tiles_Dixie24_2:
	asset "Tiles_Dixie24_2"

Tiles_Dixie24_3:
	asset "Tiles_Dixie24_3"

Tiles_Dixie24_4:
	asset "Tiles_Dixie24_4"

Sprite_Dixie25:
	db 6 ; frames
	sprite_frame 8, Tiles_Dixie25_0
	sprite_frame 8, Tiles_Dixie25_1
	sprite_frame 7, Tiles_Dixie25_2
	sprite_frame 8, Tiles_Dixie25_3
	sprite_frame 7, Tiles_Dixie25_4
	sprite_frame 7, Tiles_Dixie25_5
	db -30, -23,  4, 8,  16, 2,  -16, 6,  16, 0,  -14, 8
	db 16, -2,  -20, 9
	db -19, -24,  -9, 6,  2, 8,  16, -3,  -16, 11,  16, -3
	db -16, 11,  16, -3
	db -20, -28,  -4, 8,  0, 8,  -1, 8,  16, -1,  -17, 9
	db 16, -1
	db -27, -25,  3, 8,  -1, 8,  -1, 8,  16, -6,  -16, 14
	db 16, -6,  -15, 14
	db -26, -16,  16, 3,  -16, 5,  0, 8,  16, -4,  -14, 12
	db 4, 8
	db -26, -12,  16, 0,  -15, 8,  16, 0,  -15, 8,  1, 8
	db 1, 8

SpritePadding_0a_2:
	leftover $0013

Tiles_Dixie25_0:
	asset "Tiles_Dixie25_0"

Tiles_Dixie25_1:
	asset "Tiles_Dixie25_1"

Tiles_Dixie25_2:
	asset "Tiles_Dixie25_2"

Tiles_Dixie25_3:
	asset "Tiles_Dixie25_3"

Tiles_Dixie25_4:
	asset "Tiles_Dixie25_4"

Tiles_Dixie25_5:
	asset "Tiles_Dixie25_5"

Sprite_Dixie26:
	db 16 ; frames
	sprite_frame 6, Tiles_Dixie26_0
	sprite_frame 5, Tiles_Dixie26_1
	sprite_frame 6, Tiles_Dixie26_2
	sprite_frame 6, Tiles_Dixie26_3
	sprite_frame 6, Tiles_Dixie26_4
	sprite_frame 5, Tiles_Dixie26_5
	sprite_frame 5, Tiles_Dixie26_6
	sprite_frame 6, Tiles_Dixie26_7
	sprite_frame 7, Tiles_Dixie26_8
	sprite_frame 7, Tiles_Dixie26_9
	sprite_frame 7, Tiles_Dixie26_10
	sprite_frame 7, Tiles_Dixie26_11
	sprite_frame 7, Tiles_Dixie26_12
	sprite_frame 7, Tiles_Dixie26_13
	sprite_frame 6, Tiles_Dixie26_14
	sprite_frame 6, Tiles_Dixie26_15
	db -25, -10,  16, 2,  -17, 4,  16, 2,  -16, 6,  21, -4
	db -31, -7,  16, -1,  -16, 7,  16, 0,  -7, 8
	db -40, -7,  16, -1,  -8, 6,  16, -3,  -11, 11,  11, -3
	db -21, -12,  -5, 3,  16, 5,  -16, 3,  16, -1,  -16, 9
	db -19, -13,  -6, 4,  16, 4,  -18, 4,  16, -1,  -17, 9
	db -18, -12,  -8, 2,  -5, 8,  16, -2,  -17, 10
	db -34, -12,  16, -1,  -16, 9,  16, -1,  -17, 9
	db -27, -18,  -2, 5,  12, 1,  -16, 7,  15, 1,  -16, 7
	db -33, -19,  -6, 6,  22, 1,  -16, 7,  16, 1,  -17, 4
	db 22, 1
	db -45, -22,  8, 8,  27, 4,  -20, 4,  16, 0,  -16, 8
	db 16, 0
	db -45, -20,  4, 7,  28, 5,  -16, -2,  15, 6,  -16, 2
	db 13, 6
	db -47, -17,  16, 0,  0, 8,  16, 0,  -15, 8,  16, 0
	db -5, 8
	db -42, -19,  12, 3,  2, 8,  16, 2,  -17, 6,  16, -2
	db -4, 8
	db -34, -20,  2, 5,  5, 8,  16, 1,  -16, 7,  16, -2
	db -5, 8
	db -16, -16,  -4, 8,  16, 0,  -19, 8,  16, 0,  -16, 8
	db -17, -16,  -4, 5,  0, 8,  16, -1,  -16, 9,  16, -1

SpritePadding_0a_3:
	leftover $0009

Tiles_Dixie26_0:
	asset "Tiles_Dixie26_0"

Tiles_Dixie26_1:
	asset "Tiles_Dixie26_1"

Tiles_Dixie26_2:
	asset "Tiles_Dixie26_2"

Tiles_Dixie26_3:
	asset "Tiles_Dixie26_3"

Tiles_Dixie26_4:
	asset "Tiles_Dixie26_4"

Tiles_Dixie26_5:
	asset "Tiles_Dixie26_5"

Tiles_Dixie26_6:
	asset "Tiles_Dixie26_6"

Tiles_Dixie26_7:
	asset "Tiles_Dixie26_7"

Tiles_Dixie26_8:
	asset "Tiles_Dixie26_8"

Tiles_Dixie26_9:
	asset "Tiles_Dixie26_9"

Tiles_Dixie26_10:
	asset "Tiles_Dixie26_10"

Tiles_Dixie26_11:
	asset "Tiles_Dixie26_11"

Tiles_Dixie26_12:
	asset "Tiles_Dixie26_12"

Tiles_Dixie26_13:
	asset "Tiles_Dixie26_13"

Tiles_Dixie26_14:
	asset "Tiles_Dixie26_14"

Tiles_Dixie26_15:
	asset "Tiles_Dixie26_15"

Sprite_Dixie27:
	db 3 ; frames
	sprite_frame 5, Tiles_Dixie27_0
	sprite_frame 4, Tiles_Dixie27_1
	sprite_frame 4, Tiles_Dixie27_2
	db -25, -9,  15, 2,  -16, 2,  16, 5,  -13, 3
	db -26, -6,  16, 1,  -14, 7,  16, -2
	db -26, -3,  16, -2,  -13, 6,  16, 0

SpritePadding_0a_4:
	leftover $001c

Tiles_Dixie27_0:
	asset "Tiles_Dixie27_0"

Tiles_Dixie27_1:
	asset "Tiles_Dixie27_1"

Tiles_Dixie27_2:
	asset "Tiles_Dixie27_2"

Sprite_Dixie28:
	db 8 ; frames
	sprite_frame 5, Tiles_Dixie28_0
	sprite_frame 6, Tiles_Dixie28_1
	sprite_frame 5, Tiles_Dixie28_2
	sprite_frame 4, Tiles_Dixie28_3
	sprite_frame 5, Tiles_Dixie28_4
	sprite_frame 5, Tiles_Dixie28_5
	sprite_frame 4, Tiles_Dixie28_6
	sprite_frame 6, Tiles_Dixie28_7
	db -25, -17,  10, -1,  -9, 9,  15, -1,  -4, 7
	db -24, -17,  16, 0,  -17, 8,  16, 0,  -8, 8,  16, 0
	db -17, -14,  -8, 2,  16, 3,  -16, 5,  16, 3
	db -23, -12,  14, 3,  -16, 5,  16, 3
	db -24, -11,  9, -1,  -9, 9,  16, -2,  0, 7
	db -23, -14,  16, 3,  -18, 5,  16, 0,  -8, 3
	db -23, -16,  -2, 8,  16, -4,  -5, 8
	db -23, -18,  16, 0,  -18, 8,  16, 0,  -10, 8,  16, 0

SpritePadding_0a_5:
	leftover $0017

Tiles_Dixie28_0:
	asset "Tiles_Dixie28_0"

Tiles_Dixie28_1:
	asset "Tiles_Dixie28_1"

Tiles_Dixie28_2:
	asset "Tiles_Dixie28_2"

Tiles_Dixie28_3:
	asset "Tiles_Dixie28_3"

Tiles_Dixie28_4:
	asset "Tiles_Dixie28_4"

Tiles_Dixie28_5:
	asset "Tiles_Dixie28_5"

Tiles_Dixie28_6:
	asset "Tiles_Dixie28_6"

Tiles_Dixie28_7:
	asset "Tiles_Dixie28_7"

Sprite_Dixie29:
	db 3 ; frames
	sprite_frame 5, Tiles_Dixie29_0
	sprite_frame 5, Tiles_Dixie29_1
	sprite_frame 4, Tiles_Dixie29_2
	db -26, -13,  16, 1,  -15, 7,  16, 0,  -9, 4
	db -25, -12,  16, 2,  -16, 6,  16, 2,  0, 2
	db -24, -8,  16, 0,  -13, 7,  16, 0

SpritePadding_0a_6:
	leftover $001a

Tiles_Dixie29_0:
	asset "Tiles_Dixie29_0"

Tiles_Dixie29_1:
	asset "Tiles_Dixie29_1"

Tiles_Dixie29_2:
	asset "Tiles_Dixie29_2"

Sprite_Dixie2A:
	db 16 ; frames
	sprite_frame 6, Tiles_Dixie2A_0
	sprite_frame 5, Tiles_Dixie2A_1
	sprite_frame 5, Tiles_Dixie2A_2
	sprite_frame 6, Tiles_Dixie2A_3
	sprite_frame 6, Tiles_Dixie2A_4
	sprite_frame 6, Tiles_Dixie2A_5
	sprite_frame 5, Tiles_Dixie2A_6
	sprite_frame 6, Tiles_Dixie2A_7
	sprite_frame 6, Tiles_Dixie2A_8
	sprite_frame 6, Tiles_Dixie2A_9
	sprite_frame 8, Tiles_Dixie2A_10
	sprite_frame 6, Tiles_Dixie2A_11
	sprite_frame 5, Tiles_Dixie2A_12
	sprite_frame 5, Tiles_Dixie2A_13
	sprite_frame 5, Tiles_Dixie2A_14
	sprite_frame 5, Tiles_Dixie2A_15
	db -24, -10,  16, 0,  -17, 4,  16, 0,  -13, 8,  16, 0
	db -11, -14,  2, 8,  -16, -5,  15, 13,  -15, -5
	db -13, -12,  -12, 3,  16, 4,  -16, 4,  16, 4
	db -25, -7,  16, 2,  -18, 2,  16, 0,  -13, 8,  16, 0
	db -28, -9,  16, 3,  -15, 5,  16, 1,  -15, 7,  16, 1
	db -27, -16,  0, 8,  16, 2,  -16, 5,  16, 0,  -4, 8
	db -25, -19,  -2, 8,  1, 8,  15, -5,  -3, 8
	db -25, -11,  16, 0,  -17, 6,  16, -3,  -17, 11,  16, -3
	db -24, -10,  12, 1,  -16, 7,  16, 1,  -16, 7,  -7, 8
	db -27, -13,  16, 0,  -16, 8,  16, 0,  -14, 7,  16, -4
	db -15, -23,  -9, 5,  -2, 8,  16, -1,  -16, 9,  16, -2
	db -15, 10,  16, -2
	db -26, -6,  16, 0,  -16, 8,  16, 0,  -15, 6,  16, -2
	db -24, -5,  16, 0,  -19, 5,  16, 1,  -15, 7
	db -23, -5,  16, 0,  -18, 4,  16, 1,  -14, 7
	db -25, -9,  16, 3,  -16, 5,  16, 2,  -14, 5
	db -25, -10,  16, 2,  -15, 6,  16, 2,  -14, 4

SpritePadding_0a_7:
	leftover $0019

Tiles_Dixie2A_0:
	asset "Tiles_Dixie2A_0"

Tiles_Dixie2A_1:
	asset "Tiles_Dixie2A_1"

Tiles_Dixie2A_2:
	asset "Tiles_Dixie2A_2"

Tiles_Dixie2A_3:
	asset "Tiles_Dixie2A_3"

Tiles_Dixie2A_4:
	asset "Tiles_Dixie2A_4"

Tiles_Dixie2A_5:
	asset "Tiles_Dixie2A_5"

Tiles_Dixie2A_6:
	asset "Tiles_Dixie2A_6"

Tiles_Dixie2A_7:
	asset "Tiles_Dixie2A_7"

Tiles_Dixie2A_8:
	asset "Tiles_Dixie2A_8"

Tiles_Dixie2A_9:
	asset "Tiles_Dixie2A_9"

Tiles_Dixie2A_10:
	asset "Tiles_Dixie2A_10"

Tiles_Dixie2A_11:
	asset "Tiles_Dixie2A_11"

Tiles_Dixie2A_12:
	asset "Tiles_Dixie2A_12"

Tiles_Dixie2A_13:
	asset "Tiles_Dixie2A_13"

Tiles_Dixie2A_14:
	asset "Tiles_Dixie2A_14"

Tiles_Dixie2A_15:
	asset "Tiles_Dixie2A_15"

Sprite_Dixie2B:
	db 8 ; frames
	sprite_frame 4, Tiles_Dixie2B_0
	sprite_frame 5, Tiles_Dixie2B_1
	sprite_frame 5, Tiles_Dixie2B_2
	sprite_frame 5, Tiles_Dixie2B_3
	sprite_frame 4, Tiles_Dixie2B_4
	sprite_frame 4, Tiles_Dixie2B_5
	sprite_frame 5, Tiles_Dixie2B_6
	sprite_frame 4, Tiles_Dixie2B_7
	db -27, -10,  16, 1,  -16, 6,  16, 1
	db -27, -10,  7, -1,  -7, 9,  16, -4,  0, 7
	db -27, -13,  -1, 5,  16, 6,  -16, 2,  16, 3
	db -28, -11,  16, -1,  -16, 9,  16, -4,  0, 8
	db -27, -10,  16, 0,  -16, 8,  16, 0
	db -27, -9,  16, 0,  -17, 6,  16, -1
	db -29, -11,  16, 0,  -12, 8,  16, 0,  -18, 8
	db -27, -10,  16, -1,  -16, 9,  16, -3

SpritePadding_0a_8:
	leftover $001f

Tiles_Dixie2B_0:
	asset "Tiles_Dixie2B_0"

Tiles_Dixie2B_1:
	asset "Tiles_Dixie2B_1"

Tiles_Dixie2B_2:
	asset "Tiles_Dixie2B_2"

Tiles_Dixie2B_3:
	asset "Tiles_Dixie2B_3"

Tiles_Dixie2B_4:
	asset "Tiles_Dixie2B_4"

Tiles_Dixie2B_5:
	asset "Tiles_Dixie2B_5"

Tiles_Dixie2B_6:
	asset "Tiles_Dixie2B_6"

Tiles_Dixie2B_7:
	asset "Tiles_Dixie2B_7"

Sprite_Dixie2C:
	db 3 ; frames
	sprite_frame 6, Tiles_Dixie2C_0
	sprite_frame 5, Tiles_Dixie2C_1
	sprite_frame 5, Tiles_Dixie2C_2
	db -23, -11,  16, 0,  -15, 8,  16, 0,  -15, 8,  16, 0
	db -18, -8,  16, 2,  -16, 6,  16, 2,  -13, 3
	db -16, -8,  16, 0,  -16, 8,  16, 0,  -11, 8

SpritePadding_0a_9:
	leftover $0016

Tiles_Dixie2C_0:
	asset "Tiles_Dixie2C_0"

Tiles_Dixie2C_1:
	asset "Tiles_Dixie2C_1"

Tiles_Dixie2C_2:
	asset "Tiles_Dixie2C_2"

Sprite_Squitter5D:
	db 13 ; frames
	sprite_frame 6, Tiles_Squitter5D_0
	sprite_frame 7, Tiles_Squitter5D_1
	sprite_frame 7, Tiles_Squitter5D_2
	sprite_frame 6, Tiles_Squitter5D_3
	sprite_frame 6, Tiles_Squitter5D_4
	sprite_frame 6, Tiles_Squitter5D_5
	sprite_frame 7, Tiles_Squitter5D_6
	sprite_frame 7, Tiles_Squitter5D_7
	sprite_frame 6, Tiles_Squitter5D_8
	sprite_frame 7, Tiles_Squitter5D_9
	sprite_frame 6, Tiles_Squitter5D_10
	sprite_frame 5, Tiles_Squitter5D_11
	sprite_frame 10, Tiles_Squitter5D_12
	db -14, -16,  -2, 8,  3, 7,  3, 5,  -7, 6,  10, 8
	db -2, -17,  -14, 2,  -1, 8,  16, 4,  -16, 4,  0, 8
	db 9, 8
	db -15, -17,  -3, 8,  16, 0,  -14, 8,  16, 0,  -13, 8
	db 1, 8
	db -7, -18,  -10, 7,  1, 8,  15, -2,  -11, 10,  -5, 8
	db -17, -18,  1, 8,  16, 2,  -15, 6,  4, 8,  3, 8
	db -18, -16,  1, 8,  16, -2,  -13, 10,  2, 8,  1, 7
	db -17, -15,  16, 0,  -17, 8,  16, -5,  -11, 13,  0, 8
	db -5, 8
	db -1, -15,  -16, 2,  16, 1,  -16, 7,  6, 8,  0, 8
	db -11, 8
	db -14, -16,  -2, 8,  3, 2,  3, 8,  2, 8,  2, 8
	db -16, -14,  15, -2,  -15, 10,  16, 0,  -11, 8,  2, 8
	db 2, 8
	db -15, -16,  -2, 8,  4, 7,  2, 8,  2, 8,  5, 2
	db -16, -16,  -1, 8,  3, 8,  2, 8,  3, 8
	db -17, -22,  -4, 8,  16, -3,  -16, 11,  16, -3,  -16, 11
	db 16, -3,  -16, 11,  16, -3,  0, 8

SpritePadding_0a_10:
	leftover $000c

Tiles_Squitter5D_0:
	asset "Tiles_Squitter5D_0"

Tiles_Squitter5D_1:
	asset "Tiles_Squitter5D_1"

Tiles_Squitter5D_2:
	asset "Tiles_Squitter5D_2"

Tiles_Squitter5D_3:
	asset "Tiles_Squitter5D_3"

Tiles_Squitter5D_4:
	asset "Tiles_Squitter5D_4"

Tiles_Squitter5D_5:
	asset "Tiles_Squitter5D_5"

Tiles_Squitter5D_6:
	asset "Tiles_Squitter5D_6"

Tiles_Squitter5D_7:
	asset "Tiles_Squitter5D_7"

Tiles_Squitter5D_8:
	asset "Tiles_Squitter5D_8"

Tiles_Squitter5D_9:
	asset "Tiles_Squitter5D_9"

Tiles_Squitter5D_10:
	asset "Tiles_Squitter5D_10"

Tiles_Squitter5D_11:
	asset "Tiles_Squitter5D_11"

Tiles_Squitter5D_12:
	asset "Tiles_Squitter5D_12"
IF !_JP

Padding_0a:
	leftover $0060
ELIF _JP

Padding_0a:
	ds 96, $00
ENDC
