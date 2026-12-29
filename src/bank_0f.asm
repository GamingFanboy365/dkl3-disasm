SECTION "Bank 0f", ROMX[$4000], BANK[$0f]
	db BANK(@)

Sprite_Kiddy60:
	db 11 ; frames
	sprite_frame 7, Tiles_Kiddy60_0
	sprite_frame 6, Tiles_Kiddy60_1
	sprite_frame 6, Tiles_Kiddy60_2
	sprite_frame 6, Tiles_Kiddy60_3
	sprite_frame 7, Tiles_Kiddy60_4
	sprite_frame 7, Tiles_Kiddy60_5
	sprite_frame 8, Tiles_Kiddy60_6
	sprite_frame 7, Tiles_Kiddy60_7
	sprite_frame 7, Tiles_Kiddy60_8
	sprite_frame 7, Tiles_Kiddy60_9
	sprite_frame 6, Tiles_Kiddy60_10
	db -7, -16,  -16, 3,  16, 5,  -16, 3,  16, 5,  -16, 3
	db 0, -20
	db -18, -15,  -3, 2,  15, 3,  -16, 5,  16, 3,  -15, 5
	db -16, -16,  -5, 2,  15, 6,  -16, 2,  14, 6,  -16, 2
	db -25, -15,  16, -1,  -16, 9,  16, -1,  -17, 9,  16, -1
	db -20, -17,  16, 2,  -18, 5,  16, 0,  -21, 8,  16, -1
	db -14, 5
	db -20, -18,  16, 0,  -17, 8,  16, 0,  -22, 7,  16, 1
	db -14, 6
	db -21, -20,  16, 0,  -16, 8,  16, 0,  -22, 8,  16, -1
	db -16, 9,  16, -1
	db -13, -22,  -9, 3,  15, 8,  -16, 0,  -3, 8,  16, 0
	db -15, 8
	db -20, -18,  10, -2,  -16, 8,  16, 2,  -16, 6,  16, 1
	db -15, 7
	db -20, -16,  16, 0,  -18, 8,  16, 0,  -21, 4,  23, -1
	db -23, 9
	db -23, -14,  16, 1,  -16, 7,  16, 1,  -22, 2,  0, 8

SpritePadding_0f:
	leftover $0009

Tiles_Kiddy60_0:
	asset "Tiles_Kiddy60_0"

Tiles_Kiddy60_1:
	asset "Tiles_Kiddy60_1"

Tiles_Kiddy60_2:
	asset "Tiles_Kiddy60_2"

Tiles_Kiddy60_3:
	asset "Tiles_Kiddy60_3"

Tiles_Kiddy60_4:
	asset "Tiles_Kiddy60_4"

Tiles_Kiddy60_5:
	asset "Tiles_Kiddy60_5"

Tiles_Kiddy60_6:
	asset "Tiles_Kiddy60_6"

Tiles_Kiddy60_7:
	asset "Tiles_Kiddy60_7"

Tiles_Kiddy60_8:
	asset "Tiles_Kiddy60_8"

Tiles_Kiddy60_9:
	asset "Tiles_Kiddy60_9"

Tiles_Kiddy60_10:
	asset "Tiles_Kiddy60_10"

Sprite_Enguarde:
	db 16 ; frames
	sprite_frame 8, Tiles_Enguarde_0
	sprite_frame 8, Tiles_Enguarde_1
	sprite_frame 8, Tiles_Enguarde_2
	sprite_frame 6, Tiles_Enguarde_3
	sprite_frame 6, Tiles_Enguarde_4
	sprite_frame 8, Tiles_Enguarde_5
	sprite_frame 8, Tiles_Enguarde_6
	sprite_frame 8, Tiles_Enguarde_7
	sprite_frame 6, Tiles_Enguarde_8
	sprite_frame 5, Tiles_Enguarde_9
	sprite_frame 7, Tiles_Enguarde_10
	sprite_frame 6, Tiles_Enguarde_11
	sprite_frame 5, Tiles_Enguarde_12
	sprite_frame 9, Tiles_Enguarde_13
	sprite_frame 8, Tiles_Enguarde_14
	sprite_frame 5, Tiles_Enguarde_15
	db -16, -19,  16, 0,  -11, 8,  16, 0,  -29, 8,  16, 0
	db -5, 8,  8, 8
	db -15, -17,  16, 0,  -25, 8,  16, 0,  -14, 8,  16, 0
	db -6, 8,  7, 8
	db -16, -15,  16, 0,  -24, 8,  16, 0,  -8, 8,  16, 0
	db -8, 8,  4, 8
	db -10, -14,  -15, 8,  16, 0,  -5, 8,  7, 8,  3, 8
	db -10, -14,  -15, 8,  16, 0,  -4, 8,  6, 8,  3, 8
	db -15, -18,  16, 0,  -12, 8,  -14, 5,  16, -2,  -4, 8
	db 5, 8,  3, 8
	db -16, -21,  16, 0,  -11, 8,  -14, 8,  16, -3,  -4, 8
	db 0, 8,  9, 8
	db -16, -21,  16, 0,  -10, 8,  -14, 7,  16, 1,  -5, 7
	db 7, 5,  1, 8
	db -16, -17,  16, 0,  -11, 8,  -13, 8,  16, 0,  -5, 8
	db -5, -18,  -8, 7,  16, 6,  -26, 2,  16, 0
	db -16, -19,  16, 0,  -10, 8,  -15, 3,  16, 3,  -4, 5
	db 7, 8
	db -15, -19,  16, 0,  -13, 8,  -11, 4,  16, 4,  -6, 4
	db -15, -19,  16, 0,  -24, 8,  16, 0,  -6, 8
	db -16, -25,  16, 0,  -11, 8,  -14, 8,  16, 0,  -13, 8
	db 16, 0,  -6, 8,  7, 8
	db -16, -22,  16, 0,  -11, 8,  -14, 8,  16, -2,  -4, 8
	db 2, 8,  7, 8
	db -16, -14,  16, 0,  -11, 7,  -5, 8,  16, -1

SpritePadding_0f_2:
	leftover $0011

Tiles_Enguarde_0:
	asset "Tiles_Enguarde_0"

Tiles_Enguarde_1:
	asset "Tiles_Enguarde_1"

Tiles_Enguarde_2:
	asset "Tiles_Enguarde_2"

Tiles_Enguarde_3:
	asset "Tiles_Enguarde_3"

Tiles_Enguarde_4:
	asset "Tiles_Enguarde_4"

Tiles_Enguarde_5:
	asset "Tiles_Enguarde_5"

Tiles_Enguarde_6:
	asset "Tiles_Enguarde_6"

Tiles_Enguarde_7:
	asset "Tiles_Enguarde_7"

Tiles_Enguarde_8:
	asset "Tiles_Enguarde_8"

Tiles_Enguarde_9:
	asset "Tiles_Enguarde_9"

Tiles_Enguarde_10:
	asset "Tiles_Enguarde_10"

Tiles_Enguarde_11:
	asset "Tiles_Enguarde_11"

Tiles_Enguarde_12:
	asset "Tiles_Enguarde_12"

Tiles_Enguarde_13:
	asset "Tiles_Enguarde_13"

Tiles_Enguarde_14:
	asset "Tiles_Enguarde_14"

Tiles_Enguarde_15:
	asset "Tiles_Enguarde_15"

Sprite_Kiddy5C:
	db 8 ; frames
	sprite_frame 8, Tiles_Kiddy5C_0
	sprite_frame 7, Tiles_Kiddy5C_1
	sprite_frame 9, Tiles_Kiddy5C_2
	sprite_frame 9, Tiles_Kiddy5C_3
	sprite_frame 8, Tiles_Kiddy5C_4
	sprite_frame 7, Tiles_Kiddy5C_5
	sprite_frame 8, Tiles_Kiddy5C_6
	sprite_frame 10, Tiles_Kiddy5C_7
	db -22, -18,  6, 7,  -12, 8,  16, 0,  12, -4,  -30, 10
	db 16, -1,  16, -2
	db -33, -9,  20, -3,  -17, 7,  16, -1,  16, -2,  -16, 10
	db 16, -2
	db -35, -16,  5, 4,  16, 4,  -11, 4,  16, 0,  16, 0
	db -42, 8,  16, 0,  16, 0
	db -29, -15,  5, 8,  16, 0,  -20, 7,  16, -3,  16, 4
	db -33, 7,  16, -3,  16, -1
	db -33, -2,  16, -5,  16, 6,  -37, 3,  21, -1,  11, 3
	db 5, -13,  11, 11
	db -32, -11,  16, 1,  16, 1,  -16, 5,  16, -1,  -16, 9
	db 16, -1
	db -32, -15,  8, 2,  8, 5,  16, -2,  -16, 10,  16, -2
	db -17, 8,  16, -3
	db -32, -20,  6, 5,  17, 5,  16, 2,  -32, 1,  16, 2
	db -16, 6,  10, 2,  22, -4,  -38, 10

SpritePadding_0f_3:
	leftover $0003

Tiles_Kiddy5C_1:
	asset "Tiles_Kiddy5C_1"

Tiles_Kiddy5C_2:
	asset "Tiles_Kiddy5C_2"

Tiles_Kiddy5C_3:
	asset "Tiles_Kiddy5C_3"

Tiles_Kiddy5C_4:
	asset "Tiles_Kiddy5C_4"

Tiles_Kiddy5C_5:
	asset "Tiles_Kiddy5C_5"

Tiles_Kiddy5C_6:
	asset "Tiles_Kiddy5C_6"

Tiles_Kiddy5C_7:
	asset "Tiles_Kiddy5C_7"

Tiles_Kiddy5C_0:
	asset "Tiles_Kiddy5C_0"

Sprite_UnusedMarkedBarrels:
	db 6 ; frames
	sprite_frame 6, Tiles_UnusedMarkedBarrels_0
	sprite_frame 6, Tiles_UnusedMarkedBarrels_1
	sprite_frame 6, Tiles_UnusedMarkedBarrels_2
	sprite_frame 6, Tiles_UnusedMarkedBarrels_3
	sprite_frame 6, Tiles_UnusedMarkedBarrels_4
	sprite_frame 6, Tiles_UnusedMarkedBarrels_5
	db -17, -11,  16, 0,  -16, 8,  16, 0,  -15, 8,  16, 0
	db -17, -11,  16, 0,  -16, 8,  16, 0,  -15, 8,  16, 0
	db -17, -11,  16, 0,  -16, 8,  16, 0,  -15, 8,  16, 0
	db -25, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -16, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -25, -12,  -1, 8,  1, 8,  16, -16,  -1, 8,  1, 8

SpritePadding_0f_4:
	leftover $0005

Tiles_UnusedMarkedBarrels_0:
	asset "Tiles_UnusedMarkedBarrels_0"

Tiles_UnusedMarkedBarrels_1:
	asset "Tiles_UnusedMarkedBarrels_1"

Tiles_UnusedMarkedBarrels_2:
	asset "Tiles_UnusedMarkedBarrels_2"

Tiles_UnusedMarkedBarrels_4:
	asset "Tiles_UnusedMarkedBarrels_4"

Tiles_UnusedMarkedBarrels_3:
	asset "Tiles_UnusedMarkedBarrels_3"

Tiles_UnusedMarkedBarrels_5:
	asset "Tiles_UnusedMarkedBarrels_5"

Sprite_UnusedParrot:
	db 6 ; frames
	sprite_frame 6, Tiles_UnusedParrot_0
	sprite_frame 5, Tiles_UnusedParrot_1
	sprite_frame 5, Tiles_UnusedParrot_2
	sprite_frame 5, Tiles_UnusedParrot_3
	sprite_frame 5, Tiles_UnusedParrot_4
	sprite_frame 6, Tiles_UnusedParrot_5
	db -27, -12,  8, 8,  8, -6,  -8, 14,  16, -6,  -18, 10
	db -24, -13,  13, 5,  -5, 8,  16, -3,  -17, 11
	db -22, -13,  11, 5,  -5, 8,  16, -3,  -17, 11
	db -24, -13,  12, 5,  12, 4,  -16, 4,  -1, 8
	db -15, -12,  1, 8,  15, -3,  -19, 11,  -3, 4
	db -27, -12,  4, 4,  16, 0,  -16, 8,  16, -1,  -12, 9

SpritePadding_0f_5:
	leftover $000d

Tiles_UnusedParrot_0:
	asset "Tiles_UnusedParrot_0"

Tiles_UnusedParrot_1:
	asset "Tiles_UnusedParrot_1"

Tiles_UnusedParrot_2:
	asset "Tiles_UnusedParrot_2"

Tiles_UnusedParrot_3:
	asset "Tiles_UnusedParrot_3"

Tiles_UnusedParrot_4:
	asset "Tiles_UnusedParrot_4"

Tiles_UnusedParrot_5:
	asset "Tiles_UnusedParrot_5"

Sprite_GoalFlag:
	db 12 ; frames
	sprite_frame 8, Tiles_GoalFlagComplete_0
	sprite_frame 8, Tiles_GoalFlag_1
	sprite_frame 8, Tiles_GoalFlag_2
	sprite_frame 9, Tiles_GoalFlag_3
	sprite_frame 9, Tiles_GoalFlag_4
	sprite_frame 9, Tiles_GoalFlag_5
	sprite_frame 9, Tiles_GoalFlag_6
	sprite_frame 9, Tiles_GoalFlag_7
	sprite_frame 9, Tiles_GoalFlag_8
	sprite_frame 9, Tiles_GoalFlag_9
	sprite_frame 9, Tiles_GoalFlag_10
	sprite_frame 9, Tiles_GoalFlag_11
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -14, 2
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -15, 5
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -21, 5
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -25, 5
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -31, 6
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -33, 6
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -34, 6
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -35, 5
	db -58, -6,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0,  -35, 5

SpritePadding_0f_6:
	leftover $0009

Tiles_GoalFlag_4:
	asset "Tiles_GoalFlag_4"

Tiles_GoalFlag_5:
	asset "Tiles_GoalFlag_5"

Tiles_GoalFlag_6:
	asset "Tiles_GoalFlag_6"

Tiles_GoalFlag_7:
	asset "Tiles_GoalFlag_7"

Tiles_GoalFlag_8:
	asset "Tiles_GoalFlag_8"

Tiles_GoalFlag_9:
	asset "Tiles_GoalFlag_9"

Tiles_GoalFlag_10:
	asset "Tiles_GoalFlag_10"

Tiles_GoalFlag_11:
	asset "Tiles_GoalFlag_11"

Tiles_GoalFlag_1:
	asset "Tiles_GoalFlag_1"

Tiles_GoalFlag_2:
	asset "Tiles_GoalFlag_2"

Tiles_GoalFlag_3:
	asset "Tiles_GoalFlag_3"

Sprite_Kaos:
	db 4 ; frames
	sprite_frame 13, Tiles_Kaos_0
	sprite_frame 14, Tiles_Kaos_1
	sprite_frame 14, Tiles_Kaos_2
	sprite_frame 1, Tiles_Arich_3
	db -21, -15,  16, 0,  16, 3,  -32, 5,  16, 0,  16, 3
	db -48, -11,  16, 16,  16, 0,  -12, 7,  16, 0,  12, -4
	db -48, -2
	db -21, -15,  16, 0,  16, 3,  -32, 5,  16, 0,  16, 3
	db -32, 5,  16, 0,  16, 3,  -48, -2,  20, 6,  16, 0
	db -36, -14,  0, -5
	db -21, -15,  16, 0,  -16, 8,  16, 0,  16, -5,  -32, 13
	db 16, 0,  16, -5,  -28, 12,  16, 0,  12, -4,  -48, -15
	db 0, 8,  0, 5
	db 0, 0

SpritePadding_0f_7:
	leftover $0002

Sprite_KaosFlame:
	db 4 ; frames
	sprite_frame 3, Tiles_KaosFlame_0
	sprite_frame 3, Tiles_KaosFlame_1
	sprite_frame 3, Tiles_KaosFlame_2
	sprite_frame 3, Tiles_KaosFlame_3
	db -11, 12,  7, 1,  0, 8
	db -11, 12,  3, 8,  4, 5
	db -11, 12,  3, 8,  4, 7
	db -12, 12,  3, 8,  5, 8

Sprite_KaosBar:
	db 4 ; frames
	sprite_frame 3, Tiles_KaosBar_0
	sprite_frame 3, Tiles_KaosBar_1
	sprite_frame 2, Tiles_KaosBar_2
	sprite_frame 1, Tiles_KaosBar_3
	db -14, 0,  13, 8,  -13, 3
	db -1, 0,  -13, 3,  14, 6
	db -1, 0,  -13, 4
	db -1, 0

SpritePadding_0f_8:
	leftover $0019

Tiles_Kaos_0:
	asset "Tiles_Kaos_0"

Tiles_Kaos_1:
	asset "Tiles_Kaos_1"

Tiles_KaosFlame_0:
	asset "Tiles_KaosFlame_0"

Tiles_KaosFlame_1:
	asset "Tiles_KaosFlame_1"

Tiles_KaosBar_0:
	asset "Tiles_KaosBar_0"

Tiles_KaosBar_1:
	asset "Tiles_KaosBar_1"

Tiles_KaosBar_2:
	asset "Tiles_KaosBar_2"

Tiles_KaosBar_3:
	asset "Tiles_KaosBar_3"

Tiles_BaronKRoolenstein_6:
	asset "Tiles_BaronKRoolenstein_6"
IF !_JP

Padding_0f:
	leftover $0040
ELIF _JP

Padding_0f:
	ds 64, $00
ENDC
