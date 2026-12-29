SECTION "Bank 0e", ROMX[$4000], BANK[$0e]
	db BANK(@)

Sprite_Lightning:
	db 2 ; frames
	sprite_frame 6, Tiles_Lightning_0
	sprite_frame 6, Tiles_Lightning_1
	db -8, -24,  3, 8,  -3, 7,  -2, 8,  2, 8,  -1, 8
	db -4, -24,  1, 7,  -5, 8,  0, 8,  1, 8,  2, 8

Tiles_Lightning_0:
	asset "Tiles_Lightning_0"

Tiles_Lightning_1:
	asset "Tiles_Lightning_1"

Sprite_Kiddy52:
	db 8 ; frames
	sprite_frame 6, Tiles_Kiddy52_0
	sprite_frame 8, Tiles_Kiddy52_1
	sprite_frame 7, Tiles_Kiddy52_2
	sprite_frame 8, Tiles_Kiddy52_3
	sprite_frame 8, Tiles_Kiddy52_4
	sprite_frame 8, Tiles_Kiddy52_5
	sprite_frame 8, Tiles_Kiddy52_6
	sprite_frame 7, Tiles_Kiddy52_7
	db -11, -20,  -6, 8,  16, 0,  -17, 8,  0, 8,  -3, 1
	db -15, -19,  -2, 8,  24, -1,  -24, 9,  16, -7,  -19, 15
	db 16, -7,  -6, 8
	db -18, -21,  0, 8,  2, 8,  16, 0,  -19, 8,  16, -3
	db -12, 8
	db -17, -22,  0, 8,  1, 8,  -2, 8,  16, -5,  -14, 13
	db 14, -5,  -3, 8
	db -16, -20,  -1, 8,  4, 8,  -16, 0,  17, 8,  -16, 0
	db 18, 8,  -3, 8
	db -16, -16,  -1, 8,  -9, 8,  16, -3,  -16, 11,  16, -3
	db 0, 8,  5, 8
	db -14, -15,  -2, 8,  16, 0,  -18, 8,  16, 0,  -15, 8
	db 16, -4,  0, 8
	db -9, -18,  -8, 8,  16, -1,  -18, 9,  15, 1,  -16, 7
	db 16, 1

SpritePadding_0e:
	leftover $000f

Tiles_Kiddy52_0:
	asset "Tiles_Kiddy52_0"

Tiles_Kiddy52_1:
	asset "Tiles_Kiddy52_1"

Tiles_Kiddy52_2:
	asset "Tiles_Kiddy52_2"

Tiles_Kiddy52_3:
	asset "Tiles_Kiddy52_3"

Tiles_Kiddy52_4:
	asset "Tiles_Kiddy52_4"

Tiles_Kiddy52_5:
	asset "Tiles_Kiddy52_5"

Tiles_Kiddy52_6:
	asset "Tiles_Kiddy52_6"

Tiles_Kiddy52_7:
	asset "Tiles_Kiddy52_7"

Sprite_Kiddy56:
	db 2 ; frames
	sprite_frame 4, Tiles_Kiddy56_0
	sprite_frame 4, Tiles_Kiddy56_1
	db -16, -15,  6, -1,  -4, 9,  2, 8
	db -4, -15,  -10, 13,  -2, -6,  6, 14

SpritePadding_0e_2:
	leftover $0009

Tiles_Kiddy56_0:
	asset "Tiles_Kiddy56_0"

Tiles_Kiddy56_1:
	asset "Tiles_Kiddy56_1"

Sprite_Kiddy57:
	db 2 ; frames
	sprite_frame 8, Tiles_Kiddy57_0
	sprite_frame 7, Tiles_Kiddy57_1
	db -19, -19,  5, 8,  16, 0,  -18, 4,  16, 0,  -19, 8
	db 16, 0,  -10, 8
	db -11, -18,  -4, 4,  12, 6,  -16, 2,  16, 6,  -16, 2
	db 10, 6

SpritePadding_0e_3:
	leftover $001b

Tiles_Kiddy57_0:
	asset "Tiles_Kiddy57_0"

Tiles_Kiddy57_1:
	asset "Tiles_Kiddy57_1"

Sprite_Kiddy58:
	db 2 ; frames
	sprite_frame 7, Tiles_Kiddy58_0
	sprite_frame 7, Tiles_Kiddy58_1
	db -32, -13,  16, -1,  -16, 9,  16, -1,  -10, 8,  16, 0
	db 4, 6
	db -31, -18,  16, 0,  -13, 8,  16, 0,  -13, 8,  16, -4
	db -1, 8

SpritePadding_0e_4:
	leftover $001d

Tiles_Kiddy58_0:
	asset "Tiles_Kiddy58_0"

Tiles_Kiddy58_1:
	asset "Tiles_Kiddy58_1"

Sprite_Kiddy59:
	db 9 ; frames
	sprite_frame 8, Tiles_Kiddy59_0
	sprite_frame 8, Tiles_Kiddy59_1
	sprite_frame 7, Tiles_Kiddy59_2
	sprite_frame 7, Tiles_Kiddy59_3
	sprite_frame 7, Tiles_Kiddy59_4
	sprite_frame 7, Tiles_Kiddy59_5
	sprite_frame 7, Tiles_Kiddy59_6
	sprite_frame 6, Tiles_Kiddy59_7
	sprite_frame 6, Tiles_Kiddy59_8
	db -17, -19,  -14, 8,  16, 0,  -16, 8,  16, 0,  -19, 8
	db 16, 0,  -5, 2
	db -16, -19,  -7, 8,  16, 0,  -21, 8,  16, 0,  -14, 8
	db 16, 0,  -4, 8
	db -20, -17,  -9, 8,  16, 0,  -17, 8,  16, 0,  -12, 8
	db 16, 0
	db -30, -13,  16, -4,  -17, 12,  16, -4,  -17, 11,  17, -3
	db -1, 2
	db -32, -16,  16, -1,  -18, 9,  16, -1,  -16, 9,  16, -1
	db -6, 3
	db -22, -23,  -7, 8,  16, 0,  -16, 8,  16, 0,  -19, 8
	db 10, 2
	db -24, -25,  -1, 8,  16, 4,  -16, 4,  11, 3,  -16, 5
	db 1, 4
	db -18, -17,  -5, 5,  16, -1,  -22, 9,  16, -1,  -15, 9
	db -16, -18,  -6, 7,  16, 0,  -21, 8,  16, -1,  -15, 9

SpritePadding_0e_5:
	leftover $0006

Tiles_Kiddy59_0:
	asset "Tiles_Kiddy59_0"

Tiles_Kiddy59_1:
	asset "Tiles_Kiddy59_1"

Tiles_Kiddy59_2:
	asset "Tiles_Kiddy59_2"

Tiles_Kiddy59_3:
	asset "Tiles_Kiddy59_3"

Tiles_Kiddy59_4:
	asset "Tiles_Kiddy59_4"

Tiles_Kiddy59_5:
	asset "Tiles_Kiddy59_5"

Tiles_Kiddy59_6:
	asset "Tiles_Kiddy59_6"

Tiles_Kiddy59_7:
	asset "Tiles_Kiddy59_7"

Tiles_Kiddy59_8:
	asset "Tiles_Kiddy59_8"

Sprite_Kiddy5B:
	db 7 ; frames
	sprite_frame 6, Tiles_Kiddy5B_0
	sprite_frame 6, Tiles_Kiddy5B_1
	sprite_frame 6, Tiles_Kiddy5B_2
	sprite_frame 6, Tiles_Kiddy5B_3
	sprite_frame 6, Tiles_Kiddy5B_4
	sprite_frame 6, Tiles_Kiddy5B_5
	sprite_frame 6, Tiles_Kiddy5B_6
	db -24, -13,  16, 0,  -20, 8,  16, -1,  -18, 9,  16, -1
	db -23, -13,  16, 0,  -21, 8,  16, -1,  -20, 9,  16, -1
	db -22, -13,  16, 0,  -21, 7,  16, 0,  -22, 8,  16, 0
	db -22, -12,  16, -1,  -19, 7,  16, 0,  -25, 7,  16, 1
	db -22, -12,  16, -1,  -19, 7,  16, 0,  -25, 7,  16, 1
	db -22, -12,  16, -1,  -19, 7,  16, 0,  -25, 7,  16, 1
	db -22, -12,  16, -1,  -19, 7,  16, 0,  -25, 7,  16, 1

SpritePadding_0e_6:
	leftover $0016

Tiles_Kiddy5B_0:
	asset "Tiles_Kiddy5B_0"

Tiles_Kiddy5B_1:
	asset "Tiles_Kiddy5B_1"

Tiles_Kiddy5B_2:
	asset "Tiles_Kiddy5B_2"

Tiles_Kiddy5B_3:
	asset "Tiles_Kiddy5B_3"

Tiles_Kiddy5B_4:
	asset "Tiles_Kiddy5B_4"

Tiles_Kiddy5B_5:
	asset "Tiles_Kiddy5B_5"

Tiles_Kiddy5B_6:
	asset "Tiles_Kiddy5B_6"

Sprite_Krumple:
	db 18 ; frames
	sprite_frame 8, Tiles_Krumple_0
	sprite_frame 8, Tiles_Krumple_1
	sprite_frame 8, Tiles_Krumple_2
	sprite_frame 8, Tiles_Krumple_3
	sprite_frame 9, Tiles_Krumple_4
	sprite_frame 8, Tiles_Krumple_5
	sprite_frame 8, Tiles_Krumple_6
	sprite_frame 7, Tiles_Krumple_7
	sprite_frame 8, Tiles_Krumple_8
	sprite_frame 8, Tiles_Krumple_9
	sprite_frame 8, Tiles_Krumple_10
	sprite_frame 8, Tiles_Krumple_11
	sprite_frame 8, Tiles_Krumple_12
	sprite_frame 9, Tiles_Krumple_13
	sprite_frame 9, Tiles_Krumple_14
	sprite_frame 9, Tiles_Krumple_15
	sprite_frame 8, Tiles_Krumple_16
	sprite_frame 9, Tiles_Krumple_17
	db -26, -8,  17, -3,  -20, 6,  11, 2,  -16, 6,  16, 2
	db 16, -1,  -32, 7
	db -29, -10,  16, -2,  -21, 10,  16, -2,  -17, 10,  16, -2
	db 16, -2,  -30, 9
	db -30, -11,  16, 0,  -18, 8,  16, 0,  15, 2,  -34, 5
	db 16, 1,  -16, 7
	db -30, -11,  16, 2,  -17, 6,  16, 0,  16, -2,  -35, 9
	db 16, 1,  -16, 7
	db -29, -11,  16, 1,  -17, 7,  16, 1,  12, 1,  -32, 4
	db 16, 2,  -16, 6,  20, -4
	db -29, -11,  15, 4,  -16, 3,  16, 4,  16, -1,  -37, 4
	db 16, 1,  -16, 7
	db -30, -11,  16, 4,  -18, 3,  16, 0,  16, 1,  -35, 7
	db 16, 0,  -17, 6
	db -29, -9,  16, 1,  -17, 4,  16, 3,  -21, 3,  16, 2
	db -15, 6
	db -26, -10,  16, 3,  -20, -1,  11, 4,  16, 5,  -32, -1
	db 16, 4,  -16, 4
	db -30, -10,  16, 2,  16, 0,  -37, 4,  16, 0,  -16, 8
	db 16, 0,  16, -2
	db -31, -11,  27, 6,  -32, 2,  16, -5,  -16, 12,  16, -4
	db 16, 1,  -16, 7
	db -36, -11,  16, 1,  16, 5,  -32, 2,  16, 1,  -16, 7
	db 16, 1,  17, -5
	db -37, -11,  16, 1,  16, 5,  -32, 2,  16, 1,  18, 3
	db -34, 4,  16, 1
	db -12, -15,  -16, 3,  15, 5,  -18, 3,  11, 2,  -16, 6
	db 16, 2,  16, -2,  -32, 8
	db -16, -20,  -8, 5,  -5, 8,  16, -1,  -16, 9,  16, -1
	db -19, 9,  16, -1,  -26, 8
	db -26, -23,  0, 8,  16, 3,  -16, 5,  5, 3,  -4, 5
	db 4, 3,  -4, 5,  -1, 8
	db -23, -24,  1, 8,  0, 8,  -4, 7,  16, 1,  -15, 7
	db 16, 1,  -12, 6
	db -22, -26,  2, 8,  -4, 6,  -2, 8,  16, -2,  -22, 13
	db 16, -5,  15, 2,  -16, 6

SpritePadding_0e_7:
	leftover $0001

Tiles_Krumple_0:
	asset "Tiles_Krumple_0"

Tiles_Krumple_1:
	asset "Tiles_Krumple_1"

Tiles_Krumple_2:
	asset "Tiles_Krumple_2"

Tiles_Krumple_3:
	asset "Tiles_Krumple_3"

Tiles_Krumple_4:
	asset "Tiles_Krumple_4"

Tiles_Krumple_5:
	asset "Tiles_Krumple_5"

Tiles_Krumple_6:
	asset "Tiles_Krumple_6"

Tiles_Krumple_7:
	asset "Tiles_Krumple_7"

Tiles_Krumple_8:
	asset "Tiles_Krumple_8"

Tiles_Krumple_9:
	asset "Tiles_Krumple_9"

Tiles_Krumple_13:
	asset "Tiles_Krumple_13"

Tiles_Krumple_14:
	asset "Tiles_Krumple_14"

Tiles_Krumple_15:
	asset "Tiles_Krumple_15"

Tiles_Krumple_16:
	asset "Tiles_Krumple_16"

Tiles_Krumple_17:
	asset "Tiles_Krumple_17"

Tiles_Krumple_10:
	asset "Tiles_Krumple_10"

Tiles_Krumple_11:
	asset "Tiles_Krumple_11"

Tiles_Krumple_12:
	asset "Tiles_Krumple_12"

Sprite_DixieToboggan:
	db 11 ; frames
	sprite_frame 8, Tiles_DixieToboggan_0
	sprite_frame 8, Tiles_DixieToboggan_0
	sprite_frame 8, Tiles_DixieToboggan_0
	sprite_frame 8, Tiles_DixieToboggan_3
	sprite_frame 8, Tiles_DixieToboggan_4
	sprite_frame 8, Tiles_DixieToboggan_5
	sprite_frame 8, Tiles_DixieToboggan_5
	sprite_frame 9, Tiles_DixieToboggan_7
	sprite_frame 8, Tiles_DixieToboggan_8
	sprite_frame 8, Tiles_DixieToboggan_8
	sprite_frame 8, Tiles_DixieToboggan_8
	db -16, -11,  -5, 4,  15, 2,  -16, 6,  16, 2,  -12, 6
	db 15, 2,  -16, 6
	db -16, -11,  -5, 4,  15, 2,  -16, 6,  16, 2,  -12, 6
	db 15, 2,  -16, 6
	db -16, -11,  -5, 4,  15, 2,  -16, 6,  16, 2,  -12, 6
	db 15, 2,  -16, 6
	db -21, -10,  7, -3,  -4, 11,  13, -3,  -17, 11,  16, -3
	db -17, 11,  16, -3
	db -19, -14,  16, 0,  -16, 8,  16, 0,  -22, 8,  16, 0
	db -17, 8,  16, 0
	db -15, -15,  16, 0,  -24, 8,  16, 0,  -21, 8,  16, 0
	db -16, 8,  16, 0
	db -15, -15,  16, 0,  -24, 8,  16, 0,  -21, 8,  16, 0
	db -16, 8,  16, 0
	db -11, -16,  16, 4,  -32, 3,  16, 1,  -28, 7,  16, 0
	db 0, 8,  16, -7,  -3, 8
	db -23, -17,  16, 0,  -22, 8,  16, 0,  16, 0,  -28, 8
	db 16, 0,  -6, 8
	db -23, -17,  16, 0,  -22, 8,  16, 0,  16, 0,  -28, 8
	db 16, 0,  -6, 8
	db -23, -17,  16, 0,  -22, 8,  16, 0,  16, 0,  -28, 8
	db 16, 0,  -6, 8

SpritePadding_0e_8:
	leftover $000c

Tiles_DixieToboggan_0:
	asset "Tiles_DixieToboggan_0"

Tiles_DixieToboggan_3:
	asset "Tiles_DixieToboggan_3"

Tiles_DixieToboggan_4:
	asset "Tiles_DixieToboggan_4"

Tiles_DixieToboggan_5:
	asset "Tiles_DixieToboggan_5"

Tiles_DixieToboggan_7:
	asset "Tiles_DixieToboggan_7"

Tiles_DixieToboggan_8:
	asset "Tiles_DixieToboggan_8"

Sprite_KiddyToboggan:
	db 11 ; frames
	sprite_frame 9, Tiles_KiddyToboggan_0
	sprite_frame 9, Tiles_KiddyToboggan_0
	sprite_frame 9, Tiles_KiddyToboggan_0
	sprite_frame 9, Tiles_KiddyToboggan_3
	sprite_frame 9, Tiles_KiddyToboggan_4
	sprite_frame 9, Tiles_KiddyToboggan_5
	sprite_frame 9, Tiles_KiddyToboggan_5
	sprite_frame 9, Tiles_KiddyToboggan_7
	sprite_frame 9, Tiles_KiddyToboggan_8
	sprite_frame 9, Tiles_KiddyToboggan_8
	sprite_frame 9, Tiles_KiddyToboggan_8
	db -19, -11,  13, 7,  -16, 0,  19, 8,  -16, 0,  -6, 8
	db 16, -1,  -14, 8,  30, -12
	db -19, -11,  13, 7,  -16, 0,  19, 8,  -16, 0,  -6, 8
	db 16, -1,  -14, 8,  30, -12
	db -19, -11,  13, 7,  -16, 0,  19, 8,  -16, 0,  -6, 8
	db 16, -1,  -14, 8,  30, -12
	db -19, -13,  -2, 8,  16, -2,  -16, 10,  16, -2,  -23, 6
	db 16, 4,  7, -2,  -23, 6
	db -27, -13,  16, -1,  -16, 9,  16, -1,  -32, 12,  32, -4
	db -16, 9,  0, -8,  16, 7
	db 1, -15,  -30, 5,  16, 3,  -16, 5,  -16, 2,  32, 1
	db -16, 5,  16, 3,  -2, -24
	db 1, -15,  -30, 5,  16, 3,  -16, 5,  -16, 2,  32, 1
	db -16, 5,  16, 3,  -2, -24
	db -24, -16,  16, 0,  -34, 9,  16, -1,  16, 0,  -18, 8
	db 16, 0,  -2, 8,  -16, -7
	db -30, -14,  16, -3,  16, 0,  -32, 11,  16, -3,  16, 0
	db -19, 8,  16, 0,  -14, 8
	db -30, -14,  16, -3,  16, 0,  -32, 11,  16, -3,  16, 0
	db -19, 8,  16, 0,  -14, 8
	db -30, -14,  16, -3,  16, 0,  -32, 11,  16, -3,  16, 0
	db -19, 8,  16, 0,  -14, 8

SpritePadding_0e_9:
	leftover $0018

Tiles_KiddyToboggan_0:
	asset "Tiles_KiddyToboggan_0"

Tiles_KiddyToboggan_3:
	asset "Tiles_KiddyToboggan_3"

Tiles_KiddyToboggan_4:
	asset "Tiles_KiddyToboggan_4"

Tiles_KiddyToboggan_5:
	asset "Tiles_KiddyToboggan_5"

Tiles_KiddyToboggan_7:
	asset "Tiles_KiddyToboggan_7"

Tiles_KiddyToboggan_8:
	asset "Tiles_KiddyToboggan_8"

Padding_0e:
	leftover $0020
