SECTION "Bank 0b", ROMX[$4000], BANK[$0b]
	db BANK(@)

Sprite_Squitter5E:
	db 5 ; frames
	sprite_frame 6, Tiles_Squitter5E_0
	sprite_frame 5, Tiles_Squitter5E_1
	sprite_frame 7, Tiles_Squitter5E_2
	sprite_frame 7, Tiles_Squitter5E_3
	sprite_frame 7, Tiles_Squitter5E_4
	db -16, -12,  15, -1,  -14, 9,  16, 0,  -12, 8,  -6, 8
	db -14, -13,  0, 8,  16, 0,  -12, 8,  1, 8
	db -14, -15,  16, 0,  -16, 8,  16, 0,  -11, 8,  -7, 8
	db 14, 4
	db -6, -16,  -8, 5,  16, 3,  -15, 5,  16, 3,  -16, 5
	db 8, 8
	db -13, -12,  16, -3,  -16, 11,  16, -6,  -13, 14,  13, -6
	db -7, 12

SpritePadding_0b:
	leftover $000f

Tiles_Squitter5E_0:
	asset "Tiles_Squitter5E_0"

Tiles_Squitter5E_1:
	asset "Tiles_Squitter5E_1"

Tiles_Squitter5E_2:
	asset "Tiles_Squitter5E_2"

Tiles_Squitter5E_3:
	asset "Tiles_Squitter5E_3"

Tiles_Squitter5E_4:
	asset "Tiles_Squitter5E_4"

Sprite_Dixie2D:
	db 8 ; frames
	sprite_frame 6, Tiles_Dixie2D_0
	sprite_frame 7, Tiles_Dixie2D_1
	sprite_frame 6, Tiles_Dixie2D_2
	sprite_frame 6, Tiles_Dixie2D_3
	sprite_frame 6, Tiles_Dixie2D_4
	sprite_frame 5, Tiles_Dixie2D_5
	sprite_frame 5, Tiles_Dixie2D_6
	sprite_frame 6, Tiles_Dixie2D_7
	db -20, -18,  0, 8,  16, -1,  -16, 9,  16, -1,  -8, 8
	db -19, -18,  16, 0,  -16, 8,  16, 0,  -12, 8,  3, 8
	db 13, -5
	db -21, -17,  16, 0,  -12, 8,  3, 8,  16, 0,  -14, 8
	db -19, -18,  16, 0,  -12, 8,  16, 0,  -15, 8,  2, 8
	db -16, -18,  16, 0,  -15, 8,  16, 0,  -16, 8,  3, 8
	db -13, -19,  -2, 8,  16, 0,  -16, 8,  3, 8
	db -18, -19,  1, 8,  1, 8,  15, -4,  -11, 11
	db -18, -18,  0, 8,  18, 6,  -16, 0,  14, -2,  -10, 10

SpritePadding_0b_2:
	leftover $0009

Tiles_Dixie2D_0:
	asset "Tiles_Dixie2D_0"

Tiles_Dixie2D_1:
	asset "Tiles_Dixie2D_1"

Tiles_Dixie2D_2:
	asset "Tiles_Dixie2D_2"

Tiles_Dixie2D_3:
	asset "Tiles_Dixie2D_3"

Tiles_Dixie2D_4:
	asset "Tiles_Dixie2D_4"

Tiles_Dixie2D_5:
	asset "Tiles_Dixie2D_5"

Tiles_Dixie2D_6:
	asset "Tiles_Dixie2D_6"

Tiles_Dixie2D_7:
	asset "Tiles_Dixie2D_7"

Sprite_Dixie32:
	db 8 ; frames
	sprite_frame 4, Tiles_Dixie32_0
	sprite_frame 4, Tiles_Dixie32_1
	sprite_frame 5, Tiles_Dixie32_2
	sprite_frame 5, Tiles_Dixie32_3
	sprite_frame 5, Tiles_Dixie32_4
	sprite_frame 4, Tiles_Dixie32_5
	sprite_frame 5, Tiles_Dixie32_6
	sprite_frame 4, Tiles_Dixie32_7
	db -14, -11,  -2, 5,  16, 0,  -15, 8
	db -17, -11,  16, 0,  -16, 8,  5, 5
	db -19, -12,  4, 12,  12, -5,  4, 4,  -20, -3
	db -19, -10,  16, 3,  -16, 5,  19, -3,  -16, 6
	db -11, -11,  -6, 5,  16, 3,  -16, 5,  16, -3
	db -14, -10,  -1, 8,  16, 0,  -16, 5
	db -18, -9,  16, 0,  -14, 5,  16, 0,  -9, 7
	db -16, -10,  -2, 8,  16, -6,  -1, 8

SpritePadding_0b_3:
	leftover $001f

Tiles_Dixie32_0:
	asset "Tiles_Dixie32_0"

Tiles_Dixie32_1:
	asset "Tiles_Dixie32_1"

Tiles_Dixie32_2:
	asset "Tiles_Dixie32_2"

Tiles_Dixie32_3:
	asset "Tiles_Dixie32_3"

Tiles_Dixie32_4:
	asset "Tiles_Dixie32_4"

Tiles_Dixie32_5:
	asset "Tiles_Dixie32_5"

Tiles_Dixie32_6:
	asset "Tiles_Dixie32_6"

Tiles_Dixie32_7:
	asset "Tiles_Dixie32_7"

Sprite_Dixie33:
	db 13 ; frames
	sprite_frame 6, Tiles_Dixie33_0
	sprite_frame 7, Tiles_Dixie33_1
	sprite_frame 6, Tiles_Dixie33_2
	sprite_frame 6, Tiles_Dixie33_3
	sprite_frame 6, Tiles_Dixie33_4
	sprite_frame 7, Tiles_Dixie33_5
	sprite_frame 6, Tiles_Dixie33_6
	sprite_frame 7, Tiles_Dixie33_7
	sprite_frame 7, Tiles_Dixie33_8
	sprite_frame 6, Tiles_Dixie33_9
	sprite_frame 6, Tiles_Dixie33_10
	sprite_frame 6, Tiles_Dixie33_11
	sprite_frame 6, Tiles_Dixie33_12
	db -21, -22,  -4, 8,  16, 0,  -14, 8,  16, 0,  -10, 8
	db -32, -25,  7, 8,  16, 0,  -11, 8,  -4, 8,  16, -5
	db -5, 8
	db -21, -25,  1, 8,  0, 8,  16, 0,  -13, 8,  16, 0
	db -25, -27,  9, 8,  -4, 8,  16, 0,  -11, 8,  -11, 3
	db -15, -26,  2, 8,  -6, 8,  16, 0,  -9, 8,  -12, 5
	db -12, -27,  0, 8,  -6, 8,  16, 0,  -14, 8,  16, 0
	db -11, 8
	db -16, -31,  1, 8,  4, 8,  1, 8,  -1, 8,  6, 5
	db -6, -30,  -6, 8,  -3, 8,  16, 0,  -13, 8,  6, 8
	db 3, 8
	db -15, -20,  -4, 8,  16, 0,  -17, 8,  16, 0,  -3, 8
	db 2, 8
	db -6, -15,  -13, 8,  16, 0,  -16, 8,  16, 0,  -3, 8
	db -6, -16,  -13, 7,  16, 1,  -16, 7,  16, 1,  -3, 7
	db -6, -16,  -13, 8,  16, 0,  -16, 8,  16, 0,  -3, 8
	db -6, -16,  -13, 8,  16, 0,  -16, 8,  16, 0,  -3, 8

SpritePadding_0b_4:
	leftover $0014

Tiles_Dixie33_0:
	asset "Tiles_Dixie33_0"

Tiles_Dixie33_1:
	asset "Tiles_Dixie33_1"

Tiles_Dixie33_2:
	asset "Tiles_Dixie33_2"

Tiles_Dixie33_3:
	asset "Tiles_Dixie33_3"

Tiles_Dixie33_4:
	asset "Tiles_Dixie33_4"

Tiles_Dixie33_5:
	asset "Tiles_Dixie33_5"

Tiles_Dixie33_6:
	asset "Tiles_Dixie33_6"

Tiles_Dixie33_7:
	asset "Tiles_Dixie33_7"

Tiles_Dixie33_8:
	asset "Tiles_Dixie33_8"

Tiles_Dixie33_9:
	asset "Tiles_Dixie33_9"

Tiles_Dixie33_10:
	asset "Tiles_Dixie33_10"

Tiles_Dixie33_11:
	asset "Tiles_Dixie33_11"

Tiles_Dixie33_12:
	asset "Tiles_Dixie33_12"

Sprite_KongLetters:
	db 1 ; frames
	sprite_frame 8, Tiles_KongLetters_0
	db 0, 0,  0, 0,  0, 0,  0, 0,  0, 0,  0, 0
	db 0, 0,  0, 0

SpritePadding_0b_5:
	leftover $000c

Tiles_KongLetters_0:
	asset "Tiles_KongLetters_0"

Sprite_BearCoin:
	db 8 ; frames
	sprite_frame 4, Tiles_BearCoin_0
	sprite_frame 4, Tiles_BearCoin_1
	sprite_frame 4, Tiles_BearCoin_2
	sprite_frame 4, Tiles_BearCoin_3
	sprite_frame 3, Tiles_BearCoin_4
	sprite_frame 2, Tiles_BearCoin_5
	sprite_frame 3, Tiles_BearCoin_6
	sprite_frame 4, Tiles_BearCoin_7
	db -10, -9,  16, 2,  -16, 6,  5, 2
	db -10, -9,  16, 2,  -16, 6,  4, 2
	db -10, -9,  16, 2,  -16, 6,  5, 2
	db -10, -8,  16, 1,  -28, 6,  16, 1
	db -10, -6,  16, 1,  -15, 7
	db -10, -4,  16, 0
	db -10, -6,  16, 2,  -15, 2
	db -9, -7,  16, 2,  -29, 2,  16, 3

SpritePadding_0b_6:
	leftover $000f

Tiles_BearCoin_0:
	asset "Tiles_BearCoin_0"

Tiles_BearCoin_1:
	asset "Tiles_BearCoin_1"

Tiles_BearCoin_2:
	asset "Tiles_BearCoin_2"

Tiles_BearCoin_3:
	asset "Tiles_BearCoin_3"

Tiles_BearCoin_4:
	asset "Tiles_BearCoin_4"

Tiles_BearCoin_5:
	asset "Tiles_BearCoin_5"

Tiles_BearCoin_6:
	asset "Tiles_BearCoin_6"

Tiles_BearCoin_7:
	asset "Tiles_BearCoin_7"

Sprite_SmallWatchCoin:
	db 8 ; frames
	sprite_frame 2, Tiles_SmallWatchCoin_0
	sprite_frame 2, Tiles_SmallWatchCoin_1
	sprite_frame 2, Tiles_SmallWatchCoin_2
	sprite_frame 2, Tiles_SmallWatchCoin_3
	sprite_frame 2, Tiles_SmallWatchCoin_4
	sprite_frame 1, Tiles_SmallWatchCoin_5
	sprite_frame 1, Tiles_SmallWatchCoin_6
	sprite_frame 2, Tiles_SmallWatchCoin_7
	db -8, -6,  0, 8
	db -8, -7,  0, 8
	db -8, -7,  0, 8
	db -8, -6,  -1, 5
	db -8, -4,  2, 8
	db -8, -1
	db -8, -2
	db -8, -5,  1, 8

SpritePadding_0b_7:
	leftover $000b

Tiles_SmallWatchCoin_0:
	asset "Tiles_SmallWatchCoin_0"

Tiles_SmallWatchCoin_1:
	asset "Tiles_SmallWatchCoin_1"

Tiles_SmallWatchCoin_2:
	asset "Tiles_SmallWatchCoin_2"

Tiles_SmallWatchCoin_3:
	asset "Tiles_SmallWatchCoin_3"

Tiles_SmallWatchCoin_4:
	asset "Tiles_SmallWatchCoin_4"

Tiles_SmallWatchCoin_5:
	asset "Tiles_SmallWatchCoin_5"

Tiles_SmallWatchCoin_6:
	asset "Tiles_SmallWatchCoin_6"

Tiles_SmallWatchCoin_7:
	asset "Tiles_SmallWatchCoin_7"

Sprite_DKCoin:
	db 8 ; frames
	sprite_frame 2, Tiles_DKCoin_0
	sprite_frame 4, Tiles_DKCoin_1
	sprite_frame 6, Tiles_DKCoin_2
	sprite_frame 6, Tiles_DKCoin_3
	sprite_frame 6, Tiles_DKCoin_4
	sprite_frame 6, Tiles_DKCoin_5
	sprite_frame 6, Tiles_DKCoin_6
	sprite_frame 4, Tiles_DKCoin_7
	db -14, -2,  16, 0
	db -14, -7,  16, 0,  -16, 6,  16, -1
	db -10, -10,  16, 1,  -20, 3,  16, 0,  -16, 8,  16, 0
	db -13, -12,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -14, -12,  16, 1,  -16, 7,  16, 1,  -15, 7,  16, 0
	db -13, -11,  16, 0,  -17, 8,  16, 0,  -15, 8,  16, 0
	db -12, -9,  16, 1,  -18, 3,  16, 0,  -16, 8,  16, 0
	db -14, -5,  16, 0,  -15, 4,  16, 0

SpritePadding_0b_8:
	leftover $0017

Tiles_DKCoin_0:
	asset "Tiles_DKCoin_0"

Tiles_DKCoin_1:
	asset "Tiles_DKCoin_1"

Tiles_DKCoin_2:
	asset "Tiles_DKCoin_2"

Tiles_DKCoin_3:
	asset "Tiles_DKCoin_3"

Tiles_DKCoin_4:
	asset "Tiles_DKCoin_4"

Tiles_DKCoin_5:
	asset "Tiles_DKCoin_5"

Tiles_DKCoin_6:
	asset "Tiles_DKCoin_6"

Tiles_DKCoin_7:
	asset "Tiles_DKCoin_7"

Sprite_BonusCoin:
	db 8 ; frames
	sprite_frame 4, Tiles_BonusCoin_0
	sprite_frame 4, Tiles_BonusCoin_1
	sprite_frame 4, Tiles_BonusCoin_2
	sprite_frame 4, Tiles_BonusCoin_3
	sprite_frame 3, Tiles_BonusCoin_4
	sprite_frame 2, Tiles_BonusCoin_5
	sprite_frame 3, Tiles_BonusCoin_6
	sprite_frame 4, Tiles_BonusCoin_7
	db -10, -7,  16, 2,  -16, 6,  6, 2
	db -10, -8,  16, 3,  -16, 5,  4, 3
	db -10, -7,  16, 2,  -16, 6,  5, 1
	db -10, -6,  16, 1,  -16, 6,  16, -2
	db -10, -4,  16, 1,  -16, 2
	db -10, -2,  16, 0
	db -10, -4,  16, 2,  -16, 1
	db -10, -6,  16, 2,  -16, 5,  16, -1

SpritePadding_0b_9:
	leftover $000f

Tiles_BonusCoin_0:
	asset "Tiles_BonusCoin_0"

Tiles_BonusCoin_1:
	asset "Tiles_BonusCoin_1"

Tiles_BonusCoin_2:
	asset "Tiles_BonusCoin_2"

Tiles_BonusCoin_3:
	asset "Tiles_BonusCoin_3"

Tiles_BonusCoin_4:
	asset "Tiles_BonusCoin_4"

Tiles_BonusCoin_5:
	asset "Tiles_BonusCoin_5"

Tiles_BonusCoin_6:
	asset "Tiles_BonusCoin_6"

Tiles_BonusCoin_7:
	asset "Tiles_BonusCoin_7"

Sprite_BananaBunch:
	db 4 ; frames
	sprite_frame 3, Tiles_BananaBunch_0
	sprite_frame 3, Tiles_BananaBunch_1
	sprite_frame 2, Tiles_BananaBunch_2
	sprite_frame 2, Tiles_BananaBunch_3
	db -8, -5,  2, 8,  3, 8
	db -8, -6,  2, 8,  6, 8
	db -8, -8,  0, 8
	db -9, -9,  1, 8

SpritePadding_0b_10:
	leftover $001f

Tiles_BananaBunch_0:
	asset "Tiles_BananaBunch_0"

Tiles_BananaBunch_1:
	asset "Tiles_BananaBunch_1"

Tiles_BananaBunch_2:
	asset "Tiles_BananaBunch_2"

Tiles_BananaBunch_3:
	asset "Tiles_BananaBunch_3"

Sprite_Balloon:
	db 3 ; frames
	sprite_frame 5, Tiles_Balloon_0
	sprite_frame 5, Tiles_Balloon_1
	sprite_frame 1, Tiles_Balloon_2
	db -18, -11,  21, 10,  -21, -2,  16, -2,  -13, 8
	db -18, -10,  14, 2,  -14, 6,  20, -2,  -16, 4
	db 0, 0

Tiles_Balloon_2:
	asset "Tiles_Balloon_2"

Tiles_Balloon_0:
	asset "Tiles_Balloon_0"

Tiles_Balloon_1:
	asset "Tiles_Balloon_1"

Sprite_Puff:
	db 8 ; frames
	sprite_frame 3, Tiles_Puff_0
	sprite_frame 4, Tiles_Puff_1
	sprite_frame 5, Tiles_Puff_2
	sprite_frame 5, Tiles_Puff_3
	sprite_frame 5, Tiles_Puff_4
	sprite_frame 5, Tiles_Puff_5
	sprite_frame 5, Tiles_Puff_6
	sprite_frame 3, Tiles_Puff_7
	db -8, -8,  0, 8,  4, 8
	db -9, -8,  -1, 8,  16, 0,  -12, 8
	db -10, -9,  16, 0,  -16, 8,  16, 0,  -15, 8
	db -11, -8,  16, 0,  -16, 8,  16, 0,  -14, 8
	db -11, -10,  16, 3,  -16, 5,  16, 3,  -16, 5
	db -11, -9,  16, 0,  -16, 8,  16, 0,  -14, 8
	db -11, -9,  16, 0,  -16, 8,  16, 0,  -14, 8
	db -8, -9,  -2, 8,  3, 8

SpritePadding_0b_11:
	leftover $0001

Tiles_Puff_0:
	asset "Tiles_Puff_0"

Tiles_Puff_1:
	asset "Tiles_Puff_1"

Tiles_Puff_2:
	asset "Tiles_Puff_2"

Tiles_Puff_3:
	asset "Tiles_Puff_3"

Tiles_Puff_4:
	asset "Tiles_Puff_4"

Tiles_Puff_5:
	asset "Tiles_Puff_5"

Tiles_Puff_6:
	asset "Tiles_Puff_6"

Tiles_Puff_7:
	asset "Tiles_Puff_7"

Sprite_BarrelCannon:
	db 16 ; frames
	sprite_frame 8, Tiles_BarrelCannon_0
	sprite_frame 10, Tiles_BarrelCannon_1
	sprite_frame 9, Tiles_BarrelCannon_2
	sprite_frame 8, Tiles_BarrelCannon_3
	sprite_frame 8, Tiles_BarrelCannon_4
	sprite_frame 9, Tiles_BarrelCannon_5
	sprite_frame 9, Tiles_BarrelCannon_6
	sprite_frame 10, Tiles_BarrelCannon_7
	sprite_frame 8, Tiles_BarrelCannon_8
	sprite_frame 10, Tiles_BarrelCannon_9
	sprite_frame 9, Tiles_BarrelCannon_10
	sprite_frame 8, Tiles_BarrelCannon_11
	sprite_frame 8, Tiles_BarrelCannon_12
	sprite_frame 9, Tiles_BarrelCannon_13
	sprite_frame 9, Tiles_BarrelCannon_14
	sprite_frame 10, Tiles_BarrelCannon_15
	db -17, -12,  16, 0,  16, 5,  -32, 3,  16, 0,  15, 4
	db -31, 4,  16, 0
	db -8, -14,  16, 0,  -26, 5,  16, 3,  16, 0,  -32, 5
	db 16, 0,  -14, 8,  16, -2,  14, -8
	db -8, -17,  -7, 8,  16, -5,  -16, 13,  16, -5,  -16, 13
	db 8, 2,  8, -8,  -32, -1
	db -9, -17,  12, 4,  -16, 4,  -2, 8,  16, -4,  -16, 12
	db 16, -4,  -5, 7
	db -11, -15,  16, 0,  -18, 8,  16, 0,  -16, 8,  16, 0
	db -15, 8,  16, 0
	db -14, -17,  16, 0,  -16, 8,  16, 0,  -15, 8,  16, 0
	db -14, 8,  16, 0,  -12, 8
	db -15, -17,  16, 0,  -18, 8,  16, 0,  -14, 8,  16, 0
	db -11, 8,  16, 0,  -8, 8
	db -16, -14,  16, 0,  -18, 8,  16, 0,  16, 0,  -31, 8
	db 16, 0,  15, -4,  -21, 9,  16, -1
	db -17, -12,  16, 0,  -16, 8,  16, 0,  16, -3,  -32, 11
	db 16, 0,  16, -4
	db -8, -14,  16, 0,  -26, 5,  16, 3,  16, 0,  -32, 5
	db 16, 3,  16, -5,  -29, 10,  16, -2
	db -9, -17,  8, 2,  -16, 6,  16, 2,  -16, 6,  16, 2
	db -16, 6,  10, 2,  22, -16
	db -11, -17,  14, 3,  -16, 5,  14, 3,  -16, 5,  16, 3
	db -16, 5,  11, 2
	db -11, -15,  16, 0,  -18, 8,  16, 0,  -16, 8,  16, 0
	db -15, 8,  16, 0
	db -14, -17,  16, 0,  -16, 8,  16, 0,  -15, 8,  16, 0
	db -14, 8,  16, 0,  -12, 8
	db -15, -17,  16, 0,  -18, 8,  16, 0,  -14, 8,  16, 0
	db -11, 8,  16, 0,  -8, 8
	db -16, -15,  16, 2,  -18, 6,  16, 0,  16, 2,  -32, 6
	db 16, 0,  16, 0,  -23, 8,  16, 0

SpritePadding_0b_12:
	leftover $0013

Tiles_BarrelCannon_0:
	asset "Tiles_BarrelCannon_0"

Tiles_BarrelCannon_1:
	asset "Tiles_BarrelCannon_1"

Tiles_BarrelCannon_2:
	asset "Tiles_BarrelCannon_2"

Tiles_BarrelCannon_3:
	asset "Tiles_BarrelCannon_3"

Tiles_BarrelCannon_4:
	asset "Tiles_BarrelCannon_4"

Tiles_BarrelCannon_5:
	asset "Tiles_BarrelCannon_5"

Tiles_BarrelCannon_6:
	asset "Tiles_BarrelCannon_6"

Tiles_BarrelCannon_7:
	asset "Tiles_BarrelCannon_7"
IF !_JP

Padding_0b:
	leftover $02c0
ELIF _JP

Padding_0b:
	ds 704, $00
ENDC
