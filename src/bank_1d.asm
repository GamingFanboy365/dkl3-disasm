SECTION "Bank 1d", ROMX[$4000], BANK[$1d]
	db BANK(@)

SpritePadding_1d:
	leftover $001f

Sprite_Klasp:
	db 11 ; frames
	sprite_frame 8, Tiles_Klasp_0
	sprite_frame 8, Tiles_Klasp_1
	sprite_frame 8, Tiles_Klasp_2
	sprite_frame 8, Tiles_Klasp_3
	sprite_frame 8, Tiles_Klasp_4
	sprite_frame 8, Tiles_Klasp_5
	sprite_frame 8, Tiles_Klasp_6
	sprite_frame 8, Tiles_Klasp_7
	sprite_frame 8, Tiles_Klasp_8
	sprite_frame 8, Tiles_Klasp_9
	sprite_frame 8, Tiles_Klasp_10
	db -28, -7,  16, -2,  16, 2,  -32, 8,  16, -2,  16, 0
	db -18, 6,  16, 0
	db -28, -7,  16, -2,  16, 0,  -19, 5,  16, 0,  -32, 6
	db 16, 2,  16, 0
	db -28, -13,  16, 2,  16, 1,  -19, 5,  16, 0,  -32, 9
	db 16, -1,  16, 0
	db -35, -16,  30, 4,  -16, 1,  0, 5,  16, 0,  -28, 13
	db 28, -5,  -16, 0
	db -32, -11,  16, 1,  16, 0,  -18, 7,  16, 0,  -26, 8
	db 16, -2,  16, -2
	db -32, -8,  16, -1,  16, 0,  -32, 9,  16, -1,  16, 0
	db -16, 5,  16, 0
	db -28, -10,  16, 0,  16, 0,  -18, 5,  16, 0,  -30, 8
	db 16, 0,  16, 0
	db -28, -10,  16, 0,  16, 0,  -19, 6,  16, -2,  0, 8
	db -29, 1,  16, 0
	db -28, -10,  16, 0,  16, 1,  -20, 7,  16, -2,  -28, 7
	db 16, 0,  16, -1
	db -28, -10,  16, 0,  16, 0,  -19, 8,  16, 0,  -29, 5
	db 16, 0,  16, 0
	db -28, -10,  16, 0,  16, 0,  -19, 5,  16, 0,  -29, 8
	db 16, 0,  16, -1

SpritePadding_1d_2:
	leftover $000e

Tiles_Klasp_0:
	asset "Tiles_Klasp_0"

Tiles_Klasp_1:
	asset "Tiles_Klasp_1"

Tiles_Klasp_2:
	asset "Tiles_Klasp_2"

Tiles_Klasp_3:
	asset "Tiles_Klasp_3"

Tiles_Klasp_4:
	asset "Tiles_Klasp_4"

Tiles_Klasp_5:
	asset "Tiles_Klasp_5"

Tiles_Klasp_6:
	asset "Tiles_Klasp_6"

Tiles_Klasp_7:
	asset "Tiles_Klasp_7"

Tiles_Klasp_8:
	asset "Tiles_Klasp_8"

Tiles_Klasp_9:
	asset "Tiles_Klasp_9"

Tiles_Klasp_10:
	asset "Tiles_Klasp_10"

Sprite_GoalFlagComplete:
	db 13 ; frames
	sprite_frame 8, Tiles_GoalFlagComplete_0
	sprite_frame 8, Tiles_GoalFlagComplete_1
	sprite_frame 8, Tiles_GoalFlagComplete_2
	sprite_frame 9, Tiles_GoalFlagComplete_3
	sprite_frame 9, Tiles_GoalFlagComplete_4
	sprite_frame 9, Tiles_GoalFlagComplete_5
	sprite_frame 9, Tiles_GoalFlagComplete_6
	sprite_frame 9, Tiles_GoalFlagComplete_7
	sprite_frame 9, Tiles_GoalFlagComplete_8
	sprite_frame 9, Tiles_GoalFlagComplete_9
	sprite_frame 9, Tiles_GoalFlagComplete_10
	sprite_frame 9, Tiles_GoalFlagComplete_11
	sprite_frame 9, Tiles_GoalFlagComplete_12
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -19, 3
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -19, 5
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -19, 8
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -24, 8
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -29, 8
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -34, 8
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -39, 8
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -39, 8
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -38, 7
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -39, 7

SpritePadding_1d_3:
	leftover $0014

Tiles_GoalFlagComplete_5:
	asset "Tiles_GoalFlagComplete_5"

Tiles_GoalFlagComplete_6:
	asset "Tiles_GoalFlagComplete_6"

Tiles_GoalFlagComplete_7:
	asset "Tiles_GoalFlagComplete_7"

Tiles_GoalFlagComplete_8:
	asset "Tiles_GoalFlagComplete_8"

Tiles_GoalFlagComplete_9:
	asset "Tiles_GoalFlagComplete_9"

Tiles_GoalFlagComplete_10:
	asset "Tiles_GoalFlagComplete_10"

Tiles_GoalFlagComplete_11:
	asset "Tiles_GoalFlagComplete_11"

Tiles_GoalFlagComplete_12:
	asset "Tiles_GoalFlagComplete_12"

Tiles_GoalFlagComplete_4:
	asset "Tiles_GoalFlagComplete_4"

Tiles_GoalFlagComplete_3:
	asset "Tiles_GoalFlagComplete_3"

Tiles_GoalFlagComplete_2:
	asset "Tiles_GoalFlagComplete_2"

Tiles_GoalFlagComplete_1:
	asset "Tiles_GoalFlagComplete_1"

Tiles_GoalFlagComplete_0:
	asset "Tiles_GoalFlagComplete_0"

Sprite_Krusha:
	db 16 ; frames
	sprite_frame 6, Tiles_Krusha_0
	sprite_frame 6, Tiles_Krusha_1
	sprite_frame 7, Tiles_Krusha_2
	sprite_frame 8, Tiles_Krusha_3
	sprite_frame 9, Tiles_Krusha_4
	sprite_frame 9, Tiles_Krusha_5
	sprite_frame 9, Tiles_Krusha_6
	sprite_frame 9, Tiles_Krusha_7
	sprite_frame 9, Tiles_Krusha_8
	sprite_frame 8, Tiles_Krusha_9
	sprite_frame 9, Tiles_Krusha_10
	sprite_frame 9, Tiles_Krusha_11
	sprite_frame 9, Tiles_Krusha_12
	sprite_frame 9, Tiles_Krusha_13
	sprite_frame 9, Tiles_Krusha_14
	sprite_frame 9, Tiles_Krusha_15
	db -24, -10,  16, 0,  -16, 8,  16, 0,  -16, 5,  16, 0
	db -25, -10,  16, 0,  -16, 8,  16, 0,  -16, 6,  16, -1
	db -29, -10,  16, 0,  -16, 8,  16, 0,  16, -1,  -32, 7
	db 16, -1
	db -35, -6,  6, -4,  16, 0,  -22, 12,  16, -4,  16, 0
	db -32, 11,  16, -3
	db -30, -10,  16, 0,  -32, 5,  16, 3,  16, 0,  -32, 5
	db 16, 3,  16, 0,  -38, 4
	db -15, -13,  -33, 9,  17, -6,  15, 5,  -16, 3,  16, 5
	db -32, 3,  16, 0,  16, 0
	db -15, -13,  -32, 8,  16, -5,  16, 5,  -16, 11,  0, -8
	db 16, 5,  -32, 4,  32, -1
	db -19, -16,  -29, 10,  16, -3,  16, 1,  -16, 6,  16, 2
	db -32, 7,  16, -1,  16, 2
	db -47, -6,  16, -4,  16, -1,  -18, 9,  16, -1,  -32, 9
	db 16, 0,  16, -2,  16, -2
	db -32, -10,  16, 0,  -29, 7,  16, 0,  16, -1,  -36, 5
	db 16, 4,  16, -1
	db -31, -10,  16, 0,  -34, 8,  16, 0,  16, 0,  16, 0
	db -35, 7,  16, 0,  16, -2
	db -31, -10,  16, -1,  -34, 10,  16, -2,  16, 0,  16, 0
	db -41, 8,  16, 0,  16, -1
	db -40, -8,  16, -2,  16, 2,  -25, 6,  16, -2,  16, 3
	db -48, 1,  16, 6,  16, -2
	db -31, -10,  16, 0,  16, 2,  -48, 6,  16, 0,  16, -1
	db -34, 7,  16, 2,  16, -1
	db -47, -9,  16, -1,  16, 0,  -26, 5,  16, 0,  16, 0
	db -40, 7,  16, 1,  16, 0
	db -48, -10,  16, 0,  16, 0,  -16, 8,  16, 0,  -33, 5
	db 16, 0,  16, 0,  16, -2

SpritePadding_1d_4:
	leftover $0003

Tiles_Krusha_6:
	asset "Tiles_Krusha_6"

Tiles_Krusha_7:
	asset "Tiles_Krusha_7"

Tiles_Krusha_8:
	asset "Tiles_Krusha_8"

Tiles_Krusha_9:
	asset "Tiles_Krusha_9"

Tiles_Krusha_10:
	asset "Tiles_Krusha_10"

Tiles_Krusha_11:
	asset "Tiles_Krusha_11"

Tiles_Krusha_12:
	asset "Tiles_Krusha_12"

Tiles_Krusha_13:
	asset "Tiles_Krusha_13"

Tiles_Krusha_0:
	asset "Tiles_Krusha_0"

Tiles_Krusha_1:
	asset "Tiles_Krusha_1"

Tiles_Krusha_2:
	asset "Tiles_Krusha_2"

Tiles_Krusha_3:
	asset "Tiles_Krusha_3"

Tiles_Krusha_4:
	asset "Tiles_Krusha_4"

Tiles_Krusha_5:
	asset "Tiles_Krusha_5"

Tiles_Krusha_14:
	asset "Tiles_Krusha_14"

Tiles_Krusha_15:
	asset "Tiles_Krusha_15"

Sprite_Toboggan:
	db 11 ; frames
	sprite_frame 7, Tiles_Toboggan_0
	sprite_frame 7, Tiles_Toboggan_0
	sprite_frame 7, Tiles_Toboggan_2
	sprite_frame 7, Tiles_Toboggan_2
	sprite_frame 6, Tiles_Toboggan_4
	sprite_frame 7, Tiles_Toboggan_5
	sprite_frame 7, Tiles_Toboggan_5
	sprite_frame 6, Tiles_Toboggan_7
	sprite_frame 6, Tiles_Toboggan_7
	sprite_frame 6, Tiles_Toboggan_9
	sprite_frame 6, Tiles_Toboggan_9
	db -20, -11,  14, 6,  -16, 2,  16, 6,  -4, 2,  2, 6
	db 16, -5
	db -20, -11,  14, 6,  -16, 2,  16, 6,  -4, 2,  2, 6
	db 16, -5
	db -19, -13,  14, 5,  -16, 3,  16, 5,  -5, 3,  14, 6
	db -16, 2
	db -19, -13,  14, 5,  -16, 3,  16, 5,  -5, 3,  14, 6
	db -16, 2
	db -19, -14,  16, 0,  -9, 8,  0, 8,  -2, 8,  16, -2
	db -15, -15,  16, 0,  -10, 8,  -7, 8,  16, 0,  -16, 8
	db 16, 0
	db -15, -15,  16, 0,  -10, 8,  -7, 8,  16, 0,  -16, 8
	db 16, 0
	db -11, -17,  5, 5,  -5, 6,  -6, 8,  16, -1,  -13, 8
	db -11, -17,  5, 5,  -5, 6,  -6, 8,  16, -1,  -13, 8
	db -6, -17,  -4, 8,  16, 0,  -23, 8,  16, 0,  -14, 8
	db -6, -17,  -4, 8,  16, 0,  -23, 8,  16, 0,  -14, 8

SpritePadding_1d_5:
	leftover $000e

Tiles_Toboggan_0:
	asset "Tiles_Toboggan_0"

Tiles_Toboggan_2:
	asset "Tiles_Toboggan_2"

Tiles_Toboggan_4:
	asset "Tiles_Toboggan_4"

Tiles_Toboggan_5:
	asset "Tiles_Toboggan_5"

Tiles_Toboggan_7:
	asset "Tiles_Toboggan_7"

Tiles_Toboggan_9:
	asset "Tiles_Toboggan_9"

Sprite_Kuchuka:
	db 8 ; frames
	sprite_frame 6, Tiles_Kuchuka_0
	sprite_frame 6, Tiles_Kuchuka_1
	sprite_frame 7, Tiles_Kuchuka_2
	sprite_frame 7, Tiles_Kuchuka_3
	sprite_frame 7, Tiles_Kuchuka_4
	sprite_frame 6, Tiles_Kuchuka_5
	sprite_frame 6, Tiles_Kuchuka_6
	sprite_frame 6, Tiles_Kuchuka_7
	db 1, -10,  16, 0,  -11, 8,  16, 0,  -15, 5,  16, 0
	db 6, -10,  16, 0,  -16, 8,  16, 0,  -22, 7,  16, -2
	db 6, -10,  16, 0,  -18, 8,  16, 0,  -36, 7,  16, 0
	db 16, -2
	db 6, -10,  16, 0,  -16, 8,  16, 0,  -38, 7,  16, -2
	db 16, 0
	db 6, -10,  16, 0,  -36, 6,  16, 2,  16, 0,  -18, 5
	db 16, 0
	db 1, -10,  16, 0,  -12, 8,  16, 0,  -14, 5,  16, 0
	db 4, -10,  16, 0,  -17, 8,  16, 0,  -19, 5,  16, 0
	db 6, -10,  16, 0,  -16, 8,  16, 0,  -22, 5,  16, 0

SpritePadding_1d_6:
	leftover $0001

Tiles_Kuchuka_0:
	asset "Tiles_Kuchuka_0"

Tiles_Kuchuka_1:
	asset "Tiles_Kuchuka_1"

Tiles_Kuchuka_2:
	asset "Tiles_Kuchuka_2"

Tiles_Kuchuka_3:
	asset "Tiles_Kuchuka_3"

Tiles_Kuchuka_4:
	asset "Tiles_Kuchuka_4"

Tiles_Kuchuka_5:
	asset "Tiles_Kuchuka_5"

Tiles_Kuchuka_6:
	asset "Tiles_Kuchuka_6"

Tiles_Kuchuka_7:
	asset "Tiles_Kuchuka_7"

Sprite_Bomb:
	db 1 ; frames
	sprite_frame 1, Tiles_Bomb_0
	db -8, -3

SpritePadding_1d_7:
	leftover $001a

Tiles_Bomb_0:
	asset "Tiles_Bomb_0"

Sprite_Watch:
	db 8 ; frames
	sprite_frame 2, Tiles_Watch_0
	sprite_frame 5, Tiles_Watch_1
	sprite_frame 6, Tiles_Watch_2
	sprite_frame 5, Tiles_Watch_3
	sprite_frame 2, Tiles_Watch_4
	sprite_frame 5, Tiles_Watch_5
	sprite_frame 6, Tiles_Watch_6
	sprite_frame 5, Tiles_Watch_7
	db -17, -2,  16, 0
	db -14, -10,  13, 1,  -16, 5,  16, 3,  -10, 2
	db -11, -11,  16, 1,  -22, 5,  16, 0,  -11, 8,  16, -1
	db -16, -9,  16, 0,  -17, 8,  16, 0,  -6, 3
	db -17, -2,  16, 0
	db -12, -10,  11, 1,  -16, 5,  16, 3,  -10, 2
	db -12, -11,  16, 0,  -21, 8,  16, -2,  -10, 8,  16, -1
	db -16, -9,  16, 0,  -17, 8,  16, 0,  -6, 3

SpritePadding_1d_8:
	leftover $001f

Tiles_Watch_0:
	asset "Tiles_Watch_0"

Tiles_Watch_1:
	asset "Tiles_Watch_1"

Tiles_Watch_2:
	asset "Tiles_Watch_2"

Tiles_Watch_3:
	asset "Tiles_Watch_3"

Tiles_Watch_4:
	asset "Tiles_Watch_4"

Tiles_Watch_5:
	asset "Tiles_Watch_5"

Tiles_Watch_6:
	asset "Tiles_Watch_6"

Tiles_Watch_7:
	asset "Tiles_Watch_7"
IF !_JP

Padding_1d:
	leftover $00e0
ELIF _JP

Padding_1d:
	ds 224, $00
ENDC
