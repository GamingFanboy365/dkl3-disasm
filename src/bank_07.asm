SECTION "Bank 07", ROMX[$4000], BANK[$07]
	db BANK(@)

Sprite_BaronKRoolenstein:
	db 7 ; frames
	sprite_frame 12, Tiles_BaronKRoolenstein_0
	sprite_frame 13, Tiles_BaronKRoolenstein_1
	sprite_frame 12, Tiles_BaronKRoolenstein_2
	sprite_frame 12, Tiles_BaronKRoolenstein_3
	sprite_frame 11, Tiles_BaronKRoolenstein_4
	sprite_frame 11, Tiles_BaronKRoolenstein_5
	sprite_frame 12, Tiles_BaronKRoolenstein_6
	db -32, -16,  16, 5,  -16, 3,  13, 5,  16, -4,  -32, 7
	db 16, 5,  16, -4,  -32, 7,  15, 5,  17, -4,  -5, 7
	db -36, -16,  15, 5,  -16, 3,  15, 5,  16, -6,  -32, 9
	db 16, 5,  16, -6,  -32, 9,  16, 5,  16, -6,  -24, 7
	db 16, 3
	db -24, -15,  16, 5,  -30, -2,  16, 5,  16, 5,  -32, -2
	db 16, 5,  16, 5,  -32, -2,  16, 5,  6, 5,  -22, -2
	db -25, -15,  8, 4,  -21, 0,  16, 4,  16, 4,  -32, 0
	db 16, 4,  -16, 4,  16, 4,  16, -4,  -30, 8,  20, 1
	db -37, -12,  16, 0,  -16, 8,  16, 0,  16, -5,  -33, 13
	db 16, 0,  16, -5,  -23, 13,  16, -5,  0, 8
	db -32, -14,  16, 0,  -22, 8,  16, 0,  16, 0,  -32, 8
	db 16, 0,  16, -6,  -23, 14,  16, -6,  -3, 8
	db -37, -15,  16, 0,  -16, 8,  16, 0,  16, -2,  -32, 10
	db 16, 0,  16, -2,  -32, 10,  16, 0,  16, -2,  -15, 10

SpritePadding_07:
	leftover $0003

Tiles_BaronKRoolenstein_2:
	asset "Tiles_BaronKRoolenstein_2"

Tiles_BaronKRoolenstein_3:
	asset "Tiles_BaronKRoolenstein_3"

Sprite_Skidda:
	db 8 ; frames
	sprite_frame 9, Tiles_Skidda_0
	sprite_frame 9, Tiles_Skidda_1
	sprite_frame 9, Tiles_Skidda_2
	sprite_frame 8, Tiles_Skidda_3
	sprite_frame 9, Tiles_Skidda_4
	sprite_frame 10, Tiles_Skidda_5
	sprite_frame 10, Tiles_Skidda_6
	sprite_frame 10, Tiles_Skidda_7
	db -22, -14,  -11, 5,  0, 8,  16, -8,  -32, 8,  13, 8
	db 19, -8,  -35, 4,  16, 10
	db -22, -13,  -18, 7,  16, -4,  16, 6,  -32, 6,  16, -4
	db -16, 9,  16, -1,  0, 8
	db -19, -13,  16, 0,  -27, 6,  16, 2,  -25, 6,  16, 0
	db 16, 3,  -32, 5,  16, -4
	db -22, -13,  -10, 7,  16, 0,  -23, 8,  16, 0,  16, -2
	db -33, 10,  16, 0
	db -26, -17,  -5, 8,  16, 0,  -25, 8,  16, 0,  16, 0
	db -31, 6,  16, 2,  0, 8
	db -19, -20,  -9, 4,  -11, 8,  16, 0,  15, 3,  -32, 5
	db 16, 0,  16, 2,  -21, 6,  8, 7
	db -40, -15,  18, 0,  -16, 8,  16, 0,  -18, 8,  16, 0
	db 16, -3,  -34, 11,  19, 0,  0, 6
	db -37, -18,  18, 3,  -16, 5,  -5, 8,  21, -5,  -24, 11
	db 16, -6,  16, 3,  -16, 5,  0, 8

SpritePadding_07_2:
	leftover $0013

Tiles_Skidda_0:
	asset "Tiles_Skidda_0"

Tiles_Skidda_1:
	asset "Tiles_Skidda_1"

Tiles_Skidda_2:
	asset "Tiles_Skidda_2"

Tiles_Skidda_3:
	asset "Tiles_Skidda_3"

Tiles_Skidda_4:
	asset "Tiles_Skidda_4"

Tiles_Skidda_5:
	asset "Tiles_Skidda_5"

Tiles_Skidda_6:
	asset "Tiles_Skidda_6"

Tiles_Skidda_7:
	asset "Tiles_Skidda_7"

Sprite_Krimp:
	db 11 ; frames
	sprite_frame 8, Tiles_Krimp_0
	sprite_frame 5, Tiles_Krimp_1
	sprite_frame 4, Tiles_Krimp_2
	sprite_frame 5, Tiles_Krimp_3
	sprite_frame 7, Tiles_Krimp_4
	sprite_frame 7, Tiles_Krimp_5
	sprite_frame 6, Tiles_Krimp_6
	sprite_frame 7, Tiles_Krimp_7
	sprite_frame 8, Tiles_Krimp_8
	sprite_frame 5, Tiles_Krimp_9
	sprite_frame 4, Tiles_Krimp_10
	db -30, -13,  16, 3,  0, 4,  0, 8,  0, 8,  0, 8
	db 16, -18,  0, 12
	db -31, -6,  16, -1,  2, 8,  2, 3,  0, 8
	db -19, -7,  5, 5,  0, 8,  1, 8
	db -29, -10,  14, 2,  -1, 8,  -2, 8,  0, 8
	db -14, -11,  -3, 8,  16, -4,  -23, 12,  16, -1,  -19, 9
	db 16, -1
	db -12, -12,  -2, 4,  -2, 8,  11, 6,  -16, 2,  13, 6
	db -16, 2
	db -10, -21,  -11, 6,  16, -3,  -21, 11,  16, 0,  -16, 8
	db -9, -19,  -11, 5,  16, -1,  -14, 9,  1, 8,  16, 1
	db -16, 7
	db -14, -17,  0, 8,  16, 5,  -21, 3,  16, 10,  16, -10
	db -16, 0,  -5, 8
	db -20, -8,  16, 0,  -11, 8,  -1, 8,  5, 4
	db -11, -10,  -9, 8,  16, 0,  -11, 7

SpritePadding_07_3:
	leftover $001a

Tiles_Krimp_0:
	asset "Tiles_Krimp_0"

Tiles_Krimp_1:
	asset "Tiles_Krimp_1"

Tiles_Krimp_2:
	asset "Tiles_Krimp_2"

Tiles_Krimp_3:
	asset "Tiles_Krimp_3"

Tiles_Krimp_4:
	asset "Tiles_Krimp_4"

Tiles_Krimp_5:
	asset "Tiles_Krimp_5"

Tiles_Krimp_6:
	asset "Tiles_Krimp_6"

Tiles_Krimp_7:
	asset "Tiles_Krimp_7"

Tiles_Krimp_8:
	asset "Tiles_Krimp_8"

Tiles_Krimp_9:
	asset "Tiles_Krimp_9"

Tiles_Krimp_10:
	asset "Tiles_Krimp_10"

Sprite_Kiddy51:
	db 20 ; frames
	sprite_frame 10, Tiles_Kiddy51_0
	sprite_frame 10, Tiles_Kiddy51_1
	sprite_frame 9, Tiles_Kiddy51_2
	sprite_frame 9, Tiles_Kiddy51_3
	sprite_frame 8, Tiles_Kiddy51_4
	sprite_frame 8, Tiles_Kiddy51_5
	sprite_frame 8, Tiles_Kiddy51_6
	sprite_frame 8, Tiles_Kiddy51_7
	sprite_frame 7, Tiles_Kiddy51_8
	sprite_frame 6, Tiles_Kiddy51_9
	sprite_frame 6, Tiles_Kiddy51_10
	sprite_frame 6, Tiles_Kiddy51_11
	sprite_frame 6, Tiles_Kiddy51_12
	sprite_frame 8, Tiles_Kiddy51_13
	sprite_frame 8, Tiles_Kiddy51_14
	sprite_frame 8, Tiles_Kiddy51_15
	sprite_frame 7, Tiles_Kiddy51_16
	sprite_frame 6, Tiles_Kiddy51_17
	sprite_frame 7, Tiles_Kiddy51_18
	sprite_frame 8, Tiles_Kiddy51_19
	db -29, -33,  -1, 8,  16, 0,  -14, 8,  16, 0,  -16, 8
	db 16, 0,  -6, 8,  18, 0,  -27, 8
	db -22, -39,  1, 8,  -2, 8,  16, 0,  -16, 8,  16, 0
	db -17, 8,  16, 0,  -18, 8,  22, 0
	db -2, -40,  -5, 5,  -8, 8,  16, 0,  -23, 8,  16, 0
	db -17, 8,  16, 0,  -14, 8
	db -8, -41,  -4, 7,  -5, 8,  16, 0,  -24, 7,  16, 1
	db -16, 7,  16, 1,  -16, 7
	db -15, -41,  -2, 7,  0, 8,  -16, 6,  16, 2,  -16, 6
	db 16, 2,  -11, 6
	db -25, -40,  4, 8,  -14, 10,  16, -2,  -16, 10,  16, -2
	db -12, 10,  12, -2
	db -30, -38,  5, 8,  -1, 7,  16, -2,  -17, 10,  16, -5
	db -16, 13,  16, -5
	db -27, -36,  2, 8,  16, 0,  -16, 8,  16, 0,  -16, 7
	db 16, 1,  -16, 7
	db -18, -32,  0, 8,  -1, 4,  16, 0,  -20, 8,  16, 0
	db -14, 8
	db -13, -27,  -3, 2,  0, 8,  14, 3,  -14, 13,  -2, -8
	db -19, -26,  21, 5,  -15, -4,  0, 8,  2, 8,  3, 8
	db -19, -25,  16, 1,  -16, 7,  16, 0,  -9, 8,  3, 8
	db -23, -23,  16, 0,  -16, 8,  16, 0,  -8, 8,  1, 6
	db -14, -26,  -17, 8,  16, 0,  -13, 8,  16, 0,  -13, 8
	db 16, 0,  0, 8
	db -20, -22,  -5, 8,  16, 0,  -19, 6,  16, 2,  -11, 6
	db 16, -1,  -10, 9
	db -22, -22,  1, 8,  16, 0,  -22, 3,  16, 5,  -15, 3
	db 18, 2,  -18, 6
	db -10, -13,  -16, 0,  7, -8,  -7, 16,  16, -6,  -5, 8
	db -9, 8
	db -18, -21,  -8, 8,  16, 0,  -16, 8,  16, 0,  -9, 8
	db -19, -21,  16, 0,  -23, 8,  16, 0,  -16, 8,  16, 0
	db -10, 8
	db -28, -19,  16, -3,  -16, 11,  16, -3,  -16, 11,  16, -3
	db -5, 8,  5, 1

SpritePadding_07_4:
	leftover $0011

Tiles_Kiddy51_0:
	asset "Tiles_Kiddy51_0"

Tiles_Kiddy51_1:
	asset "Tiles_Kiddy51_1"

Tiles_Kiddy51_2:
	asset "Tiles_Kiddy51_2"

Tiles_Kiddy51_3:
	asset "Tiles_Kiddy51_3"

Tiles_Kiddy51_4:
	asset "Tiles_Kiddy51_4"

Tiles_Kiddy51_5:
	asset "Tiles_Kiddy51_5"

Tiles_Kiddy51_6:
	asset "Tiles_Kiddy51_6"

Tiles_Kiddy51_7:
	asset "Tiles_Kiddy51_7"

Tiles_Kiddy51_8:
	asset "Tiles_Kiddy51_8"

Tiles_Kiddy51_9:
	asset "Tiles_Kiddy51_9"

Tiles_Kiddy51_10:
	asset "Tiles_Kiddy51_10"

Tiles_Kiddy51_11:
	asset "Tiles_Kiddy51_11"

Tiles_Kiddy51_12:
	asset "Tiles_Kiddy51_12"

Tiles_Kiddy51_13:
	asset "Tiles_Kiddy51_13"

Tiles_Kiddy51_14:
	asset "Tiles_Kiddy51_14"

Tiles_Kiddy51_15:
	asset "Tiles_Kiddy51_15"

Tiles_Kiddy51_16:
	asset "Tiles_Kiddy51_16"

Tiles_Kiddy51_17:
	asset "Tiles_Kiddy51_17"

Tiles_Kiddy51_18:
	asset "Tiles_Kiddy51_18"

Tiles_Kiddy51_19:
	asset "Tiles_Kiddy51_19"

Sprite_Karbine:
	db 8 ; frames
	sprite_frame 4, Tiles_Karbine_0
	sprite_frame 4, Tiles_Karbine_1
	sprite_frame 4, Tiles_Karbine_2
	sprite_frame 5, Tiles_Karbine_3
	sprite_frame 4, Tiles_Karbine_4
	sprite_frame 4, Tiles_Karbine_5
	sprite_frame 2, Tiles_Karbine_6
	sprite_frame 4, Tiles_Karbine_7
	db -26, -8,  16, 3,  -6, 3,  16, -1
	db -25, -9,  16, 4,  -16, 4,  14, 1
	db -22, -8,  16, 1,  -14, 7,  16, 1
	db -15, -9,  16, 4,  -16, 2,  16, 0,  -26, 7
	db -26, -9,  11, 3,  16, 2,  -16, 6
	db -14, -8,  16, 4,  -16, 4,  -10, 2
	db -14, -7,  0, 8
	db -12, -10,  -3, 5,  16, 1,  -24, 7

SpritePadding_07_5:
	leftover $0009

Tiles_Karbine_0:
	asset "Tiles_Karbine_0"

Tiles_Karbine_1:
	asset "Tiles_Karbine_1"

Tiles_Karbine_2:
	asset "Tiles_Karbine_2"

Tiles_Karbine_3:
	asset "Tiles_Karbine_3"

Tiles_Karbine_4:
	asset "Tiles_Karbine_4"

Tiles_Karbine_5:
	asset "Tiles_Karbine_5"

Tiles_Karbine_6:
	asset "Tiles_Karbine_6"

Tiles_Karbine_7:
	asset "Tiles_Karbine_7"

Sprite_Fireball:
	db 8 ; frames
	sprite_frame 1, Tiles_Fireball_0
	sprite_frame 2, Tiles_Fireball_1
	sprite_frame 2, Tiles_Fireball_2
	sprite_frame 3, Tiles_Fireball_3
	sprite_frame 4, Tiles_Fireball_4
	sprite_frame 5, Tiles_Fireball_5
	sprite_frame 6, Tiles_Fireball_6
	sprite_frame 6, Tiles_Fireball_7
	db -14, -4
	db -19, -6,  4, 4
	db -17, -6,  2, 5
	db -17, -8,  0, 8,  16, -4
	db -18, -8,  16, 2,  -16, 6,  6, 1
	db -19, -9,  16, 0,  -16, 8,  16, -2,  -13, 5
	db -20, -11,  16, 0,  -17, 8,  16, -4,  -14, 10,  14, -2
	db -28, -10,  16, -1,  -10, 8,  16, 0,  -14, 6,  16, 0

SpritePadding_07_6:
	leftover $000d

Tiles_Fireball_0:
	asset "Tiles_Fireball_0"

Tiles_Fireball_1:
	asset "Tiles_Fireball_1"

Tiles_Fireball_2:
	asset "Tiles_Fireball_2"

Tiles_Fireball_3:
	asset "Tiles_Fireball_3"

Tiles_Fireball_4:
	asset "Tiles_Fireball_4"

Tiles_Fireball_5:
	asset "Tiles_Fireball_5"

Tiles_Fireball_6:
	asset "Tiles_Fireball_6"

Tiles_Fireball_7:
	asset "Tiles_Fireball_7"

Sprite_Bear:
	db 5 ; frames
	sprite_frame 9, Tiles_Bear_0
	sprite_frame 9, Tiles_Bear_1
	sprite_frame 9, Tiles_Bear_2
	sprite_frame 8, Tiles_Bear_3
	sprite_frame 8, Tiles_Bear_4
	db -12, -16,  -12, 8,  16, 0,  -21, 8,  16, 0,  -15, 8
	db 16, 0,  -8, 8,  16, 0
	db -13, -17,  -11, 8,  16, 0,  -20, 8,  16, 0,  -17, 8
	db 16, 0,  -10, 8,  16, 0
	db -13, -17,  -11, 8,  16, 0,  -20, 8,  16, 0,  -17, 8
	db 16, 0,  -13, 8,  16, 0
	db -24, -17,  10, 8,  -12, 4,  14, 4,  -17, 4,  16, 4
	db -16, 4,  14, 4
	db -14, -17,  -8, 8,  -4, 4,  14, 4,  -17, 4,  16, 4
	db -16, 4,  14, 4

SpritePadding_07_7:
	leftover $001a

Tiles_Bear_0:
	asset "Tiles_Bear_0"

Tiles_Bear_1:
	asset "Tiles_Bear_1"

Tiles_Bear_2:
	asset "Tiles_Bear_2"

Tiles_Bear_3:
	asset "Tiles_Bear_3"

Tiles_Bear_4:
	asset "Tiles_Bear_4"

Sprite_Sneek:
	db 12 ; frames
	sprite_frame 5, Tiles_Sneek_0
	sprite_frame 5, Tiles_Sneek_1
	sprite_frame 5, Tiles_Sneek_2
	sprite_frame 5, Tiles_Sneek_3
	sprite_frame 5, Tiles_Sneek_4
	sprite_frame 5, Tiles_Sneek_5
	sprite_frame 5, Tiles_Sneek_6
	sprite_frame 5, Tiles_Sneek_7
	sprite_frame 4, Tiles_Sneek_8
	sprite_frame 3, Tiles_Sneek_9
	sprite_frame 5, Tiles_Sneek_10
	sprite_frame 7, Tiles_Sneek_11
	db -9, -19,  -4, 8,  0, 8,  -1, 8,  -5, 6
	db -9, -21,  -4, 8,  -1, 7,  1, 8,  -5, 8
	db -6, -21,  -7, 8,  -1, 8,  1, 8,  -5, 7
	db -9, -21,  -4, 8,  -1, 8,  0, 8,  -5, 7
	db -9, -19,  -4, 8,  0, 8,  -1, 8,  -6, 5
	db -9, -20,  -5, 8,  1, 8,  0, 8,  -6, 7
	db -6, -20,  -8, 8,  0, 8,  2, 8,  -6, 7
	db -9, -20,  -5, 8,  1, 8,  0, 8,  -6, 7
	db -12, -15,  -1, 8,  -1, 8,  -5, 6
	db -15, -9,  2, 8,  5, 3
	db -19, -2,  7, -6,  16, 3,  -21, 11,  14, -6
	db -21, -12,  16, 4,  -16, 4,  21, -5,  -16, 13,  11, -4
	db 2, 8

SpritePadding_07_8:
	leftover $0005

Tiles_Sneek_0:
	asset "Tiles_Sneek_0"

Tiles_Sneek_1:
	asset "Tiles_Sneek_1"

Tiles_Sneek_2:
	asset "Tiles_Sneek_2"

Tiles_Sneek_3:
	asset "Tiles_Sneek_3"

Tiles_Sneek_4:
	asset "Tiles_Sneek_4"

Tiles_Sneek_5:
	asset "Tiles_Sneek_5"

Tiles_Sneek_6:
	asset "Tiles_Sneek_6"

Tiles_Sneek_7:
	asset "Tiles_Sneek_7"
IF !_JP

Padding_07:
	leftover $00e0
ELIF _JP

Padding_07:
	ds 224, $00
ENDC
