SECTION "Bank 1e", ROMX[$4000], BANK[$1e]
	db BANK(@)

SpritePadding_1e:
	leftover $001f

Sprite_Kobble:
	db 10 ; frames
	sprite_frame 8, Tiles_Kobble_0
	sprite_frame 8, Tiles_Kobble_1
	sprite_frame 7, Tiles_Kobble_2
	sprite_frame 7, Tiles_Kobble_3
	sprite_frame 8, Tiles_Kobble_4
	sprite_frame 7, Tiles_Kobble_5
	sprite_frame 7, Tiles_Kobble_6
	sprite_frame 7, Tiles_Kobble_7
	sprite_frame 7, Tiles_Kobble_8
	sprite_frame 8, Tiles_Kobble_9
	db -3, -12,  -23, 1,  7, 2,  -10, 8,  16, -1,  -19, 9
	db 16, -1,  -23, 9
	db -24, -11,  16, 0,  -20, 8,  16, -1,  -16, 9,  16, -1
	db -29, 2,  3, 8
	db -24, -10,  16, 0,  -19, 8,  16, 0,  -20, 8,  16, 0
	db -22, 8
	db -25, -9,  16, 1,  -20, 5,  16, 0,  -19, 8,  15, 2
	db -21, 6
	db -26, -11,  16, 0,  -19, 8,  16, 0,  -20, 7,  31, -3
	db -31, 11,  16, -6
	db -25, -9,  16, 1,  -19, 5,  16, 0,  -20, 8,  16, 2
	db -16, 6
	db -24, -9,  16, 2,  -19, 5,  16, -1,  -20, 9,  16, -1
	db -22, 9
	db -24, -10,  16, 1,  -20, 7,  16, 0,  -19, 8,  16, -1
	db -23, 9
	db -26, -10,  16, 0,  -21, 8,  16, 0,  -17, 8,  16, 0
	db 17, -8
	db -30, -11,  16, 0,  16, 0,  -34, 8,  16, 0,  16, 0
	db -27, 8,  16, 0

SpritePadding_1e_2:
	leftover $000d

Tiles_Kobble_0:
	asset "Tiles_Kobble_0"

Tiles_Kobble_1:
	asset "Tiles_Kobble_1"

Tiles_Kobble_2:
	asset "Tiles_Kobble_2"

Tiles_Kobble_3:
	asset "Tiles_Kobble_3"

Tiles_Kobble_4:
	asset "Tiles_Kobble_4"

Tiles_Kobble_5:
	asset "Tiles_Kobble_5"

Tiles_Kobble_6:
	asset "Tiles_Kobble_6"

Tiles_Kobble_7:
	asset "Tiles_Kobble_7"

Tiles_Kobble_8:
	asset "Tiles_Kobble_8"

Tiles_Kobble_9:
	asset "Tiles_Kobble_9"

Sprite_Kiddy4F:
	db 11 ; frames
	sprite_frame 7, Tiles_Kiddy4F_0
	sprite_frame 7, Tiles_Kiddy4F_1
	sprite_frame 9, Tiles_Kiddy4F_2
	sprite_frame 8, Tiles_Kiddy4F_3
	sprite_frame 8, Tiles_Kiddy4F_4
	sprite_frame 7, Tiles_Kiddy4F_5
	sprite_frame 7, Tiles_Kiddy4F_6
	sprite_frame 8, Tiles_Kiddy4F_7
	sprite_frame 7, Tiles_Kiddy4F_8
	sprite_frame 8, Tiles_Kiddy4F_9
	sprite_frame 8, Tiles_Kiddy4F_10
	db -30, -10,  16, -2,  -16, 10,  16, -4,  -19, 12,  19, -4
	db 2, 8
	db -14, -11,  -16, 2,  16, 6,  -16, 2,  16, 6,  -20, 2
	db 20, 5
	db -16, -9,  16, 2,  -32, 0,  16, 5,  -16, 3,  16, 5
	db -20, 3,  20, 5,  16, -15
	db -31, -6,  16, -2,  -16, 10,  16, -2,  -18, 10,  18, -2
	db -24, 6,  24, 1
	db -7, -8,  -15, 2,  10, 6,  -16, 2,  21, 6,  -24, 2
	db 28, 1,  -28, 7
	db -29, -4,  14, -4,  -14, 12,  16, -6,  -12, 14,  12, -6
	db -12, 12
	db -19, -8,  15, 1,  -16, 7,  16, 1,  -19, 7,  16, 1
	db -15, 7
	db -25, -7,  16, -1,  -16, 9,  16, -1,  -16, 9,  16, -1
	db -16, 9,  16, -6
	db -17, -11,  -4, 8,  16, 0,  -23, 8,  16, 0,  -16, 8
	db 16, 0
	db -20, -13,  -12, 9,  16, -1,  -16, 9,  16, -1,  -16, 9
	db 16, -1,  0, 8
	db -27, -7,  16, -5,  -16, 8,  16, 0,  -16, 8,  16, 0
	db -14, 8,  -4, 8

SpritePadding_1e_3:
	leftover $0016

Tiles_Kiddy4F_0:
	asset "Tiles_Kiddy4F_0"

Tiles_Kiddy4F_1:
	asset "Tiles_Kiddy4F_1"

Tiles_Kiddy4F_2:
	asset "Tiles_Kiddy4F_2"

Tiles_Kiddy4F_3:
	asset "Tiles_Kiddy4F_3"

Tiles_Kiddy4F_4:
	asset "Tiles_Kiddy4F_4"

Tiles_Kiddy4F_5:
	asset "Tiles_Kiddy4F_5"

Tiles_Kiddy4F_6:
	asset "Tiles_Kiddy4F_6"

Tiles_Kiddy4F_7:
	asset "Tiles_Kiddy4F_7"

Tiles_Kiddy4F_8:
	asset "Tiles_Kiddy4F_8"

Tiles_Kiddy4F_9:
	asset "Tiles_Kiddy4F_9"

Tiles_Kiddy4F_10:
	asset "Tiles_Kiddy4F_10"

Sprite_Koco:
	db 14 ; frames
	sprite_frame 3, Tiles_Koco_0
	sprite_frame 3, Tiles_Koco_1
	sprite_frame 3, Tiles_Koco_2
	sprite_frame 3, Tiles_Koco_3
	sprite_frame 3, Tiles_Koco_4
	sprite_frame 3, Tiles_Koco_5
	sprite_frame 3, Tiles_Koco_6
	sprite_frame 3, Tiles_Koco_7
	sprite_frame 3, Tiles_Koco_8
	sprite_frame 2, Tiles_Koco_9
	sprite_frame 3, Tiles_Koco_10
	sprite_frame 3, Tiles_Koco_11
	sprite_frame 3, Tiles_Koco_12
	sprite_frame 3, Tiles_Koco_13
	db -6, -15,  0, 8,  -5, 5
	db -5, -16,  -2, 8,  -4, 6
	db -5, -16,  -2, 8,  -4, 6
	db -5, -16,  -2, 8,  -4, 5
	db -6, -14,  0, 8,  -5, 3
	db -4, -15,  -3, 8,  -4, 4
	db -5, -16,  -2, 8,  -4, 6
	db -5, -15,  -2, 8,  -4, 5
	db -11, -12,  4, 8,  5, 1
	db -11, -7,  6, 6
	db -6, -15,  0, 5,  -5, 8
	db -3, -16,  -4, 6,  -4, 8
	db -3, -16,  -5, 6,  -3, 8
	db 2, -15,  -10, 4,  -2, 8

SpritePadding_1e_4:
	leftover $0003

Tiles_Koco_0:
	asset "Tiles_Koco_0"

Tiles_Koco_1:
	asset "Tiles_Koco_1"

Tiles_Koco_2:
	asset "Tiles_Koco_2"

Tiles_Koco_3:
	asset "Tiles_Koco_3"

Tiles_Koco_4:
	asset "Tiles_Koco_4"

Tiles_Koco_5:
	asset "Tiles_Koco_5"

Tiles_Koco_6:
	asset "Tiles_Koco_6"

Tiles_Koco_7:
	asset "Tiles_Koco_7"

Tiles_Koco_8:
	asset "Tiles_Koco_8"

Tiles_Koco_9:
	asset "Tiles_Koco_9"

Tiles_Koco_10:
	asset "Tiles_Koco_10"

Tiles_Koco_11:
	asset "Tiles_Koco_11"

Tiles_Koco_12:
	asset "Tiles_Koco_12"

Tiles_Koco_13:
	asset "Tiles_Koco_13"

Sprite_BootyBird:
	db 16 ; frames
	sprite_frame 8, Tiles_BootyBird_0
	sprite_frame 8, Tiles_BootyBird_1
	sprite_frame 7, Tiles_BootyBird_2
	sprite_frame 7, Tiles_BootyBird_3
	sprite_frame 7, Tiles_BootyBird_4
	sprite_frame 7, Tiles_BootyBird_5
	sprite_frame 8, Tiles_BootyBird_6
	sprite_frame 8, Tiles_BootyBird_7
	sprite_frame 7, Tiles_BootyBird_8
	sprite_frame 7, Tiles_BootyBird_9
	sprite_frame 7, Tiles_BootyBird_10
	sprite_frame 8, Tiles_BootyBird_11
	sprite_frame 8, Tiles_BootyBird_12
	sprite_frame 6, Tiles_BootyBird_13
	sprite_frame 3, Tiles_BootyBird_14
	sprite_frame 3, Tiles_BootyBird_15
	db -18, -19,  16, 7,  -16, 9,  16, -1,  -25, 5,  16, 3
	db -5, 5,  -2, -20
	db -16, -19,  -2, 8,  16, 0,  -16, 8,  16, 0,  -25, 8
	db 16, 0,  -5, 4
	db -25, -19,  13, 5,  16, 6,  -16, 2,  16, 4,  -16, 4
	db -3, 8
	db -24, -20,  12, 6,  16, 4,  -16, 4,  16, 4,  -16, 4
	db -3, 8
	db -21, -20,  9, 8,  16, 3,  -16, 5,  16, 2,  -16, 6
	db -4, 6
	db -21, -20,  9, 8,  16, 4,  -16, 4,  16, 4,  -16, 4
	db -4, 6
	db -24, -21,  5, 8,  16, 1,  -16, 7,  16, 1,  -16, 7
	db 16, 1,  -13, 6
	db -20, -20,  1, 8,  16, 0,  -16, 8,  16, 0,  -24, 6
	db 16, 2,  -5, 5
	db -25, -15,  13, 4,  16, 4,  -16, 4,  16, -1,  -24, 7
	db 16, 1
	db -19, -14,  16, 4,  -14, 4,  16, 0,  -11, 8,  16, -3
	db -23, 7
	db -19, -20,  7, 8,  -8, 4,  16, -1,  -17, 9,  16, -1
	db -8, 8
	db -19, -20,  -1, 8,  16, 0,  -16, 8,  16, 0,  -16, 8
	db 16, -4,  -3, 8
	db -23, -21,  2, 8,  16, 0,  -16, 8,  16, 0,  -24, 5
	db 16, 3,  -3, 6
	db -17, -17,  7, 8,  16, 0,  -22, 8,  16, 0,  -6, 7
	db -7, -14,  -1, 8,  -2, 8
	db -5, -10,  1, 8,  -10, 2

SpritePadding_1e_5:
	leftover $0015

Tiles_BootyBird_0:
	asset "Tiles_BootyBird_0"

Tiles_BootyBird_1:
	asset "Tiles_BootyBird_1"

Tiles_BootyBird_2:
	asset "Tiles_BootyBird_2"

Tiles_BootyBird_3:
	asset "Tiles_BootyBird_3"

Tiles_BootyBird_4:
	asset "Tiles_BootyBird_4"

Tiles_BootyBird_5:
	asset "Tiles_BootyBird_5"

Tiles_BootyBird_6:
	asset "Tiles_BootyBird_6"

Tiles_BootyBird_7:
	asset "Tiles_BootyBird_7"

Tiles_BootyBird_8:
	asset "Tiles_BootyBird_8"

Tiles_BootyBird_9:
	asset "Tiles_BootyBird_9"

Tiles_BootyBird_10:
	asset "Tiles_BootyBird_10"

Tiles_BootyBird_11:
	asset "Tiles_BootyBird_11"

Tiles_BootyBird_12:
	asset "Tiles_BootyBird_12"

Tiles_BootyBird_13:
	asset "Tiles_BootyBird_13"

Tiles_BootyBird_14:
	asset "Tiles_BootyBird_14"

Tiles_BootyBird_15:
	asset "Tiles_BootyBird_15"

Sprite_Lurchin:
	db 11 ; frames
	sprite_frame 4, Tiles_Lurchin_0
	sprite_frame 5, Tiles_Lurchin_1
	sprite_frame 5, Tiles_Lurchin_2
	sprite_frame 6, Tiles_Lurchin_3
	sprite_frame 6, Tiles_Lurchin_4
	sprite_frame 6, Tiles_Lurchin_5
	sprite_frame 6, Tiles_Lurchin_6
	sprite_frame 6, Tiles_Lurchin_7
	sprite_frame 6, Tiles_Lurchin_8
	sprite_frame 5, Tiles_Lurchin_9
	sprite_frame 3, Tiles_Lurchin_10
	db -11, -10,  0, 8,  16, -2,  -13, 7
	db -11, -10,  16, 0,  -17, 8,  16, 0,  -13, 8
	db -12, -10,  16, 0,  -17, 8,  16, 0,  -13, 5
	db -13, -10,  16, 0,  -17, 8,  16, 0,  -13, 8,  16, 0
	db -14, -10,  16, 0,  -17, 7,  16, -1,  -22, 7,  23, 0
	db -15, -10,  17, 0,  -18, 8,  16, 0,  -22, 5,  25, 0
	db -16, -10,  16, 0,  -16, 8,  16, 0,  -23, 5,  27, 0
	db -17, -10,  16, 0,  -16, 8,  16, 0,  -23, 5,  29, 3
	db -14, -10,  6, -3,  -6, 11,  16, -3,  0, 8,  -13, 3
	db -12, -10,  16, 0,  -16, 8,  16, 0,  -14, 6
	db -9, -8,  -1, 8,  5, 1

SpritePadding_1e_6:
	leftover $000a

Tiles_Lurchin_0:
	asset "Tiles_Lurchin_0"

Tiles_Lurchin_1:
	asset "Tiles_Lurchin_1"

Tiles_Lurchin_2:
	asset "Tiles_Lurchin_2"

Tiles_Lurchin_3:
	asset "Tiles_Lurchin_3"

Tiles_Lurchin_4:
	asset "Tiles_Lurchin_4"

Tiles_Lurchin_5:
	asset "Tiles_Lurchin_5"

Tiles_Lurchin_6:
	asset "Tiles_Lurchin_6"

Tiles_Lurchin_7:
	asset "Tiles_Lurchin_7"

Tiles_Lurchin_8:
	asset "Tiles_Lurchin_8"

Tiles_Lurchin_9:
	asset "Tiles_Lurchin_9"

Tiles_Lurchin_10:
	asset "Tiles_Lurchin_10"

Sprite_BoxPlatform:
	db 1 ; frames
	sprite_frame 9, Tiles_BoxPlatform_0
	db 18, -17,  -16, 0,  -6, 5,  16, 3,  -16, 5,  16, 3
	db -16, 5,  16, 3,  -16, 5

SpritePadding_1e_7:
	leftover $000a

Tiles_BoxPlatform_0:
	asset "Tiles_BoxPlatform_0"

Sprite_SteelKeg:
	db 9 ; frames
	sprite_frame 6, Tiles_SteelKeg_0
	sprite_frame 6, Tiles_SteelKeg_1
	sprite_frame 5, Tiles_SteelKeg_2
	sprite_frame 5, Tiles_SteelKeg_3
	sprite_frame 5, Tiles_SteelKeg_4
	sprite_frame 5, Tiles_SteelKeg_4
	sprite_frame 5, Tiles_SteelKeg_6
	sprite_frame 5, Tiles_SteelKeg_7
	sprite_frame 5, Tiles_SteelKeg_8
	db -23, -10,  16, 0,  -16, 8,  16, 0,  -14, 3,  16, 0
	db -22, -10,  16, 0,  -16, 8,  16, 0,  -14, 4,  16, -2
	db -19, -10,  16, 3,  -17, 5,  16, 0,  -15, 4
	db -20, -10,  16, 1,  -16, 7,  16, 1,  -13, 3
	db -21, -10,  16, 2,  -16, 6,  16, 2,  -12, 2
	db -21, -10,  16, 2,  -16, 6,  16, 2,  -12, 2
	db -21, -10,  16, 1,  -16, 7,  16, 1,  -12, 2
	db -20, -10,  16, 2,  -16, 3,  16, 5,  -15, 2
	db -20, -10,  16, 2,  -16, 6,  16, 2,  -13, 2

SpritePadding_1e_8:
	leftover $0006

Tiles_SteelKeg_0:
	asset "Tiles_SteelKeg_0"

Tiles_SteelKeg_1:
	asset "Tiles_SteelKeg_1"

Tiles_SteelKeg_2:
	asset "Tiles_SteelKeg_2"

Tiles_SteelKeg_3:
	asset "Tiles_SteelKeg_3"

Tiles_SteelKeg_4:
	asset "Tiles_SteelKeg_4"

Tiles_SteelKeg_6:
	asset "Tiles_SteelKeg_6"

Tiles_SteelKeg_7:
	asset "Tiles_SteelKeg_7"

Tiles_SteelKeg_8:
	asset "Tiles_SteelKeg_8"

Sprite_Bleak:
	db 6 ; frames
	sprite_frame 13, Tiles_Bleak_0
	sprite_frame 12, Tiles_Bleak_1
	sprite_frame 13, Tiles_Bleak_2
	sprite_frame 13, Tiles_Bleak_3
	sprite_frame 13, Tiles_Bleak_4
	sprite_frame 13, Tiles_Bleak_5
	db -39, -16,  16, 3,  16, 4,  -46, 0,  14, -2,  32, 10
	db -46, 0,  16, -2,  14, -3,  22, 7,  -52, 6,  16, -2
	db 16, -3
	db -40, -15,  16, 0,  16, 6,  -34, 2,  16, 0,  16, 0
	db -40, 8,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db -32, -17,  16, 3,  -23, 2,  14, 3,  16, 0,  -32, 5
	db 16, 3,  16, 0,  -37, 5,  16, -3,  29, 0,  -45, 11
	db 16, -3
	db -37, -18,  16, -1,  -18, 9,  16, -1,  16, 2,  -32, 7
	db 16, -1,  16, 2,  -35, 7,  16, -1,  25, -4,  -47, 13
	db 16, -1
	db -28, -20,  -11, 10,  4, -4,  16, 2,  -20, 10,  16, -4
	db 16, -3,  -32, 15,  16, -4,  16, -3,  -32, 15,  16, -4
	db 22, -9
	db -60, -15,  28, -5,  -28, 13,  16, -7,  16, -1,  16, 0
	db -48, 18,  16, -9,  16, -1,  16, 0,  -32, 9,  16, -1
	db 16, 0

SpritePadding_1e_9:
	leftover $0013

Tiles_Bleak_0:
	asset "Tiles_Bleak_0"

Tiles_Bleak_1:
	asset "Tiles_Bleak_1"

Tiles_Bleak_2:
	asset "Tiles_Bleak_2"

Tiles_Bleak_3:
	asset "Tiles_Bleak_3"

Padding_1e:
	leftover $0020
