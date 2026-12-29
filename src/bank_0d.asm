SECTION "Bank 0d", ROMX[$4000], BANK[$0d]
	db BANK(@)

Sprite_Kiddy48:
	db 3 ; frames
	sprite_frame 7, Tiles_Kiddy48_0
	sprite_frame 7, Tiles_Kiddy48_1
	sprite_frame 8, Tiles_Kiddy48_2
	db -30, -13,  16, -3,  -16, 11,  16, -3,  -16, 11,  16, -3
	db 0, 8
	db -14, -18,  0, 8,  -3, 4,  16, 4,  -16, 4,  3, 6
	db 10, 8
	db -13, -18,  -1, 8,  0, 8,  0, 8,  -16, -13,  23, 21
	db 6, 8,  -29, -21

SpritePadding_0d:
	leftover $0009

Tiles_Kiddy48_0:
	asset "Tiles_Kiddy48_0"

Tiles_Kiddy48_1:
	asset "Tiles_Kiddy48_1"

Tiles_Kiddy48_2:
	asset "Tiles_Kiddy48_2"

Sprite_Kiddy49:
	db 8 ; frames
	sprite_frame 8, Tiles_Kiddy49_0
	sprite_frame 7, Tiles_Kiddy49_1
	sprite_frame 7, Tiles_Kiddy49_2
	sprite_frame 8, Tiles_Kiddy49_3
	sprite_frame 7, Tiles_Kiddy49_4
	sprite_frame 7, Tiles_Kiddy49_5
	sprite_frame 8, Tiles_Kiddy49_6
	sprite_frame 8, Tiles_Kiddy49_7
	db -32, -15,  16, 0,  13, 3,  -32, 5,  16, 0,  16, 3
	db -39, 2,  26, 1
	db -32, -16,  16, 0,  16, 2,  -31, 6,  16, 0,  16, -2
	db -31, 8
	db -21, -22,  -13, 5,  16, 3,  -14, 5,  16, 3,  14, -2
	db -21, 7
	db -29, -18,  -14, 3,  16, 5,  16, 0,  -32, 3,  17, 5
	db 16, -1,  -3, -11
	db -29, -16,  16, 2,  -23, 4,  15, 2,  16, 2,  -32, 4
	db 26, 3
	db -33, -16,  16, 2,  16, 0,  -31, 6,  16, 0,  16, 0
	db -36, 6
	db -34, -18,  16, 1,  16, 0,  -31, 7,  16, 1,  16, 0
	db -27, 7,  0, 4
	db -38, -16,  16, -2,  16, 2,  -16, 5,  16, -2,  -32, 5
	db 16, 5,  -20, 5

SpritePadding_0d_2:
	leftover $000f

Tiles_Kiddy49_0:
	asset "Tiles_Kiddy49_0"

Tiles_Kiddy49_1:
	asset "Tiles_Kiddy49_1"

Tiles_Kiddy49_2:
	asset "Tiles_Kiddy49_2"

Tiles_Kiddy49_3:
	asset "Tiles_Kiddy49_3"

Tiles_Kiddy49_4:
	asset "Tiles_Kiddy49_4"

Tiles_Kiddy49_5:
	asset "Tiles_Kiddy49_5"

Tiles_Kiddy49_6:
	asset "Tiles_Kiddy49_6"

Tiles_Kiddy49_7:
	asset "Tiles_Kiddy49_7"

Sprite_Kiddy4A:
	db 3 ; frames
	sprite_frame 7, Tiles_Kiddy4A_0
	sprite_frame 7, Tiles_Kiddy4A_1
	sprite_frame 7, Tiles_Kiddy4A_2
	db -33, -16,  16, -1,  -22, 8,  16, 0,  16, 0,  -38, 7
	db 31, -1
	db -34, -16,  16, 0,  -21, 8,  16, 0,  16, 0,  -38, 6
	db 26, 0
	db -26, -11,  21, 6,  -32, -2,  16, -1,  15, 4,  -32, 5
	db 16, -1

SpritePadding_0d_3:
	leftover $000c

Tiles_Kiddy4A_0:
	asset "Tiles_Kiddy4A_0"

Tiles_Kiddy4A_1:
	asset "Tiles_Kiddy4A_1"

Tiles_Kiddy4A_2:
	asset "Tiles_Kiddy4A_2"

Sprite_Kiddy4B:
	db 13 ; frames
	sprite_frame 7, Tiles_Kiddy4B_0
	sprite_frame 6, Tiles_Kiddy4B_1
	sprite_frame 6, Tiles_Kiddy4B_2
	sprite_frame 6, Tiles_Kiddy4B_3
	sprite_frame 6, Tiles_Kiddy4B_4
	sprite_frame 6, Tiles_Kiddy4B_5
	sprite_frame 6, Tiles_Kiddy4B_6
	sprite_frame 6, Tiles_Kiddy4B_7
	sprite_frame 6, Tiles_Kiddy4B_8
	sprite_frame 7, Tiles_Kiddy4B_9
	sprite_frame 7, Tiles_Kiddy4B_10
	sprite_frame 7, Tiles_Kiddy4B_11
	sprite_frame 7, Tiles_Kiddy4B_12
	db -26, -13,  16, 2,  -16, 6,  16, 1,  -29, 5,  16, 2
	db 4, 5
	db -29, -11,  16, -1,  -16, 9,  16, -1,  -7, 9,  7, -1
	db -21, -12,  0, 8,  16, -5,  -16, 13,  16, -5,  -4, 8
	db -19, -13,  16, 0,  -18, 8,  16, -3,  -16, 11,  16, -3
	db -21, -14,  13, -1,  -13, 9,  16, -1,  -16, 9,  16, -1
	db -19, -14,  3, -1,  -3, 9,  16, -2,  -16, 10,  16, -2
	db -22, -15,  16, 2,  -16, 6,  16, 2,  -16, 6,  8, 2
	db -31, -10,  16, -3,  -10, 8,  16, 0,  -12, 8,  16, 0
	db -26, -11,  12, -1,  -12, 9,  16, -6,  -12, 14,  12, -6
	db -6, -13,  -15, 2,  16, 0,  -16, 8,  16, 0,  -26, 7
	db 16, 1
	db -8, -10,  0, 8,  -16, -7,  16, 15,  -16, -7,  7, 11
	db -7, -3
	db -6, -13,  -15, 2,  16, 0,  -16, 8,  16, 0,  -26, 7
	db 16, 1
	db -21, -13,  16, 0,  -18, 8,  16, -4,  -25, 12,  16, -4
	db -3, 6

SpritePadding_0d_4:
	leftover $0012

Tiles_Kiddy4B_0:
	asset "Tiles_Kiddy4B_0"

Tiles_Kiddy4B_1:
	asset "Tiles_Kiddy4B_1"

Tiles_Kiddy4B_2:
	asset "Tiles_Kiddy4B_2"

Tiles_Kiddy4B_3:
	asset "Tiles_Kiddy4B_3"

Tiles_Kiddy4B_4:
	asset "Tiles_Kiddy4B_4"

Tiles_Kiddy4B_5:
	asset "Tiles_Kiddy4B_5"

Tiles_Kiddy4B_6:
	asset "Tiles_Kiddy4B_6"

Tiles_Kiddy4B_7:
	asset "Tiles_Kiddy4B_7"

Tiles_Kiddy4B_8:
	asset "Tiles_Kiddy4B_8"

Tiles_Kiddy4B_9:
	asset "Tiles_Kiddy4B_9"

Tiles_Kiddy4B_10:
	asset "Tiles_Kiddy4B_10"

Tiles_Kiddy4B_11:
	asset "Tiles_Kiddy4B_11"

Tiles_Kiddy4B_12:
	asset "Tiles_Kiddy4B_12"

Sprite_Kiddy4E:
	db 8 ; frames
	sprite_frame 7, Tiles_Kiddy4E_0
	sprite_frame 8, Tiles_Kiddy4E_1
	sprite_frame 8, Tiles_Kiddy4E_2
	sprite_frame 7, Tiles_Kiddy4E_3
	sprite_frame 7, Tiles_Kiddy4E_4
	sprite_frame 7, Tiles_Kiddy4E_5
	sprite_frame 8, Tiles_Kiddy4E_6
	sprite_frame 7, Tiles_Kiddy4E_7
	db -33, -12,  16, -4,  -16, 10,  16, -2,  -19, 10,  19, -2
	db 0, 8
	db -30, -13,  16, 0,  -21, 8,  16, -3,  16, -2,  -34, 13
	db 20, -3,  -7, 8
	db -30, -14,  16, 0,  -20, 8,  16, 0,  16, 1,  -34, 7
	db 19, 0,  3, 6
	db -29, -14,  16, 0,  -20, 8,  16, 0,  -19, 8,  19, 0
	db 3, 6
	db -13, -17,  -16, 4,  12, 4,  -16, 3,  16, 5,  -18, 3
	db 19, 5
	db -29, -14,  16, 0,  -19, 8,  16, 0,  -20, 8,  16, 0
	db 7, 6
	db -30, -13,  16, 0,  -21, 8,  16, 0,  16, -2,  -33, 10
	db 19, -3,  0, 8
	db -29, -13,  16, 1,  -20, 6,  16, 1,  -19, 7,  19, 1
	db 3, 5

SpritePadding_0d_5:
	leftover $0011

Tiles_Kiddy4E_0:
	asset "Tiles_Kiddy4E_0"

Tiles_Kiddy4E_1:
	asset "Tiles_Kiddy4E_1"

Tiles_Kiddy4E_2:
	asset "Tiles_Kiddy4E_2"

Tiles_Kiddy4E_3:
	asset "Tiles_Kiddy4E_3"

Tiles_Kiddy4E_4:
	asset "Tiles_Kiddy4E_4"

Tiles_Kiddy4E_5:
	asset "Tiles_Kiddy4E_5"

Tiles_Kiddy4E_6:
	asset "Tiles_Kiddy4E_6"

Tiles_Kiddy4E_7:
	asset "Tiles_Kiddy4E_7"

Sprite_WoodenBarrel:
	db 9 ; frames
	sprite_frame 6, Tiles_WoodenBarrel_0
	sprite_frame 6, Tiles_WoodenBarrel_1
	sprite_frame 6, Tiles_WoodenBarrel_2
	sprite_frame 6, Tiles_WoodenBarrel_3
	sprite_frame 6, Tiles_WoodenBarrel_4
	sprite_frame 6, Tiles_WoodenBarrel_5
	sprite_frame 6, Tiles_WoodenBarrel_6
	sprite_frame 6, Tiles_WoodenBarrel_7
	sprite_frame 6, Tiles_WoodenBarrel_8
	db -25, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -26, -11,  16, 0,  -16, 8,  16, 0,  -15, 8,  16, 0
	db -23, -11,  16, 0,  -22, 8,  16, 0,  -10, 8,  16, 0
	db -32, -11,  16, 0,  -6, 8,  16, 0,  -26, 8,  16, 0
	db -31, -11,  16, 0,  -9, 8,  16, 0,  -23, 8,  16, 0
	db -25, -11,  16, 0,  -16, 8,  16, 0,  -14, 8,  16, 0
	db -24, -11,  16, 0,  -17, 8,  16, 0,  -13, 8,  16, 0
	db -24, -11,  16, 0,  -16, 8,  16, 0,  -14, 8,  16, 0
	db -24, -11,  16, 0,  -16, 8,  16, 0,  -14, 8,  16, 0

SpritePadding_0d_6:
	leftover $0018

Tiles_WoodenBarrel_0:
	asset "Tiles_WoodenBarrel_0"

Tiles_WoodenBarrel_1:
	asset "Tiles_WoodenBarrel_1"

Tiles_WoodenBarrel_2:
	asset "Tiles_WoodenBarrel_2"

Tiles_WoodenBarrel_3:
	asset "Tiles_WoodenBarrel_3"

Tiles_WoodenBarrel_4:
	asset "Tiles_WoodenBarrel_4"

Tiles_WoodenBarrel_5:
	asset "Tiles_WoodenBarrel_5"

Tiles_WoodenBarrel_6:
	asset "Tiles_WoodenBarrel_6"

Tiles_WoodenBarrel_7:
	asset "Tiles_WoodenBarrel_7"

Tiles_WoodenBarrel_8:
	asset "Tiles_WoodenBarrel_8"

Sprite_Kiddy47:
	db 8 ; frames
	sprite_frame 8, Tiles_Kiddy47_0
	sprite_frame 8, Tiles_Kiddy47_1
	sprite_frame 8, Tiles_Kiddy47_2
	sprite_frame 8, Tiles_Kiddy47_3
	sprite_frame 7, Tiles_Kiddy47_4
	sprite_frame 8, Tiles_Kiddy47_5
	sprite_frame 8, Tiles_Kiddy47_6
	sprite_frame 8, Tiles_Kiddy47_7
	db -28, -11,  16, -3,  -16, 11,  16, -3,  -16, 11,  16, -3
	db -6, 7,  0, 8
	db -32, -11,  16, -3,  -16, 11,  16, -3,  -16, 11,  16, -3
	db 0, 8,  12, 3
	db -17, -15,  -14, 7,  16, 1,  0, 8,  -16, -1,  16, 9
	db 11, 2,  -27, -5
	db -31, -11,  16, -4,  0, 8,  -16, 4,  16, 4,  -16, 4
	db 16, 4,  -10, 2
	db -16, -16,  -6, 6,  -9, 8,  16, -1,  -16, 9,  16, -1
	db 0, 8
	db -16, -17,  -6, 7,  16, 0,  -21, 8,  16, 0,  -14, 8
	db 16, 0,  -4, 5
	db -16, -17,  -5, 8,  16, 0,  -20, 8,  16, 0,  -14, 8
	db 16, 0,  -1, 8
	db -29, -13,  16, 0,  -16, 8,  16, 0,  -25, 6,  15, 2
	db 4, 5,  6, 8

SpritePadding_0d_7:
	leftover $0009

Tiles_Kiddy47_0:
	asset "Tiles_Kiddy47_0"

Tiles_Kiddy47_1:
	asset "Tiles_Kiddy47_1"

Tiles_Kiddy47_2:
	asset "Tiles_Kiddy47_2"

Tiles_Kiddy47_3:
	asset "Tiles_Kiddy47_3"

Tiles_Kiddy47_4:
	asset "Tiles_Kiddy47_4"

Tiles_Kiddy47_5:
	asset "Tiles_Kiddy47_5"

Tiles_Kiddy47_6:
	asset "Tiles_Kiddy47_6"

Tiles_Kiddy47_7:
	asset "Tiles_Kiddy47_7"

Sprite_Minky:
	db 5 ; frames
	sprite_frame 4, Tiles_Minky_0
	sprite_frame 3, Tiles_Minky_1
	sprite_frame 3, Tiles_Minky_2
	sprite_frame 4, Tiles_Minky_3
	sprite_frame 4, Tiles_Minky_4
	db -13, 0,  16, 0,  -9, 8,  4, 5
	db -13, 0,  16, 0,  -12, 5
	db -13, 0,  16, 0,  -9, 4
	db -13, 0,  16, 0,  -9, 8,  -5, 5
	db -13, 0,  16, 0,  -9, 8,  -5, 5

SpritePadding_0d_8:
	leftover $000c

Tiles_Minky_0:
	asset "Tiles_Minky_0"

Tiles_Minky_1:
	asset "Tiles_Minky_1"

Tiles_Minky_2:
	asset "Tiles_Minky_2"

Tiles_Minky_3:
	asset "Tiles_Minky_3"

Tiles_Minky_4:
	asset "Tiles_Minky_4"

Sprite_VerticalMover:
	db 1 ; frames
	sprite_frame 8, Tiles_VerticalMover_0
	db -19, -8,  16, 0,  16, 1,  -32, 7,  16, 0,  16, -1
	db -29, 3,  16, 0

SpritePadding_0d_9:
	leftover $000c

Tiles_VerticalMover_0:
	asset "Tiles_VerticalMover_0"

Sprite_Lemguin:
	db 13 ; frames
	sprite_frame 4, Tiles_Lemguin_0
	sprite_frame 5, Tiles_Lemguin_1
	sprite_frame 5, Tiles_Lemguin_2
	sprite_frame 6, Tiles_Lemguin_3
	sprite_frame 6, Tiles_Lemguin_4
	sprite_frame 6, Tiles_Lemguin_5
	sprite_frame 5, Tiles_Lemguin_6
	sprite_frame 5, Tiles_Lemguin_7
	sprite_frame 5, Tiles_Lemguin_8
	sprite_frame 6, Tiles_Lemguin_9
	sprite_frame 5, Tiles_Lemguin_10
	sprite_frame 6, Tiles_Lemguin_11
	sprite_frame 7, Tiles_Lemguin_12
	db -18, -9,  16, 0,  -20, 7,  16, -2
	db -12, -16,  -2, 7,  0, 8,  0, 8,  -10, 3
	db -20, -16,  6, 8,  -1, 8,  4, 8,  3, 4
	db -17, -14,  2, 8,  0, 8,  16, -3,  -14, 6,  6, 8
	db -14, -13,  -1, 8,  16, 3,  -16, 5,  9, 3,  2, 7
	db -16, -10,  0, 8,  16, -1,  -16, 9,  16, -1,  0, 6
	db -18, -15,  3, 8,  1, 8,  4, 8,  7, 4
	db -18, -15,  3, 8,  1, 8,  4, 8,  6, 3
	db -18, -15,  3, 8,  0, 8,  5, 8,  6, 4
	db -8, -15,  -7, 8,  16, 0,  -13, 8,  -2, 8,  10, 3
	db -17, -5,  11, -7,  -3, 15,  8, -7,  -9, 15
	db -14, -8,  14, -5,  -8, 13,  10, -5,  -14, 8,  -1, 8
	db -8, -11,  12, 1,  -16, 4,  14, 4,  -16, 4,  16, 4
	db -16, 4

SpritePadding_0d_10:
	leftover $000a

Tiles_Lemguin_0:
	asset "Tiles_Lemguin_0"

Tiles_Lemguin_1:
	asset "Tiles_Lemguin_1"

Tiles_Lemguin_2:
	asset "Tiles_Lemguin_2"

Tiles_Lemguin_3:
	asset "Tiles_Lemguin_3"

Tiles_Lemguin_4:
	asset "Tiles_Lemguin_4"

Tiles_Lemguin_5:
	asset "Tiles_Lemguin_5"

Tiles_Lemguin_6:
	asset "Tiles_Lemguin_6"

Tiles_Lemguin_7:
	asset "Tiles_Lemguin_7"

Tiles_Lemguin_8:
	asset "Tiles_Lemguin_8"

Tiles_Lemguin_9:
	asset "Tiles_Lemguin_9"

Tiles_Lemguin_10:
	asset "Tiles_Lemguin_10"

Tiles_Lemguin_11:
	asset "Tiles_Lemguin_11"

Tiles_Lemguin_12:
	asset "Tiles_Lemguin_12"

Tiles_BaronKRoolenstein_5:
	asset "Tiles_BaronKRoolenstein_5"
IF !_JP

Padding_0d:
	leftover $0040
ELIF _JP

Padding_0d:
	ds 64, $00
ENDC
