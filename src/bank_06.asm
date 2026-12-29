SECTION "Bank 06", ROMX[$4000], BANK[$06]
IF _US || _REVA || _PROTO || _JPPROTO || _JP
	db BANK(@)
ENDC

SpriteFramePointers:
	farptr Sprite_NikNak
	farptr Sprite_Kobble
	farptr Sprite_Koco
	farptr Sprite_Krimp
	farptr Sprite_Skidda
	farptr Sprite_BootyBird
	farptr Sprite_Klasp
	farptr Sprite_Krusha
	farptr Sprite_SteelKeg
	farptr Sprite_Bazza
	farptr Sprite_BountyBass
	farptr Sprite_GoalFlagComplete
	farptr Sprite_BoxPlatform
	farptr Sprite_Lurchin
	farptr Sprite_GoalFlag
	farptr Sprite_Bristles
	farptr Sprite_Nid
	farptr Sprite_AcornAndEgg
	farptr Sprite_ReKoil
	farptr Sprite_Minky
	farptr Sprite_Lemguin
	farptr Sprite_Buzz
	farptr Sprite_Krumple
	farptr Sprite_Koin
	farptr Sprite_Sneek
	farptr Sprite_VerticalMover
	farptr Sprite_CrumblingPlatform
	farptr Sprite_BoosterBarrel
	farptr Sprite_SteerableBarrel
	farptr Sprite_Kopter
	farptr Sprite_Barbos
	farptr Sprite_Kuchuka
	farptr Sprite_Bomb
	farptr Sprite_BlinkingBarrelCannon
	farptr Sprite_Dixie22
	farptr Sprite_Dixie23
	farptr Sprite_Dixie24
	farptr Sprite_Dixie25
	farptr Sprite_Dixie26
	farptr Sprite_Dixie27
	farptr Sprite_Dixie28
	farptr Sprite_Dixie29
	farptr Sprite_Dixie2A
	farptr Sprite_Dixie2B
	farptr Sprite_Dixie2C
	farptr Sprite_Dixie2D
	farptr Sprite_Bazuka
	farptr Sprite_Wrinkly
	farptr Sprite_UnusedArrow
	farptr Sprite_EllieWaterShot
	farptr Sprite_Dixie32
	farptr Sprite_Dixie33
	farptr Sprite_Karbine
	farptr Sprite_KongLetters
	farptr Sprite_BearCoin
	farptr Sprite_BonusCoin
	farptr Sprite_DKCoin
	farptr Sprite_SmallWatchCoin
	farptr Sprite_BananaBunch
	farptr Sprite_Balloon
	farptr Sprite_Puff
	farptr Sprite_BarrelCannon
	farptr Sprite_TNTBarrel
	farptr Sprite_Dixie3F
	farptr Sprite_Dixie40
	farptr Sprite_Dixie41
	farptr Sprite_Dixie42
	farptr Sprite_BarrelPieces
	farptr Sprite_Fireball
	farptr Sprite_Bear
	farptr Sprite_Watch
	farptr Sprite_Kiddy47
	farptr Sprite_Kiddy48
	farptr Sprite_Kiddy49
	farptr Sprite_Kiddy4A
	farptr Sprite_Kiddy4B
	farptr Sprite_Arich
	farptr Sprite_Kiddy4D
	farptr Sprite_Kiddy4E
	farptr Sprite_Kiddy4F
	farptr Sprite_ArichShot
	farptr Sprite_Kiddy51
	farptr Sprite_Kiddy52
	farptr Sprite_Ellie53
	farptr Sprite_Ellie54
	farptr Sprite_Ellie55
	farptr Sprite_Kiddy56
	farptr Sprite_Kiddy57
	farptr Sprite_Kiddy58
	farptr Sprite_Kiddy59
	farptr Sprite_UnusedTailedFigure
	farptr Sprite_Kiddy5B
	farptr Sprite_Kiddy5C
	farptr Sprite_Squitter5D
	farptr Sprite_Squitter5E
	farptr Sprite_Squawks
	farptr Sprite_Kiddy60
	farptr Sprite_Enguarde
	farptr Sprite_Toboggan
	farptr Sprite_Web
	farptr Sprite_Kaos
	farptr Sprite_KaosFlame
	farptr Sprite_KaosBar
	farptr Sprite_Splash
	farptr Sprite_Bleak
	farptr Sprite_BaronKRoolenstein
	farptr Sprite_WoodenBarrel
	farptr Sprite_Lightning
	db $00, $00, $00
	farptr Sprite_BonusAndWarpBarrel
	farptr Sprite_StarBarrel
	farptr Sprite_Blank
	farptr Sprite_UnusedMarkedBarrels
	farptr Sprite_DKBarrel
	farptr Sprite_NoAnimalSign
	farptr Sprite_AnimalBarrels
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr Sprite_KiddyToboggan
	farptr Sprite_DixieToboggan
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr Sprite_UnusedDust
	db $00, $00, $00
	farptr Sprite_CoinOutlines
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr Sprite_UnusedParrot
	db $00, $00, $00
	db $00, $00, $00
	db $00, $00, $00
	farptr Sprite_UnusedHornedAnimal
	db $00, $00, $00

Sprite_Barbos:
	db 8 ; frames
	sprite_frame 15, Tiles_Barbos_0
	sprite_frame 15, Tiles_Barbos_1
	sprite_frame 14, Tiles_Barbos_2
	sprite_frame 14, Tiles_Barbos_3
	sprite_frame 14, Tiles_Barbos_4
	sprite_frame 13, Tiles_Barbos_5
	sprite_frame 13, Tiles_Barbos_6
	sprite_frame 11, Tiles_Barbos_7
	db -29, -27,  44, 0,  -51, 5,  16, 0,  31, 0,  16, 0
	db -65, 8,  16, 0,  27, 0,  16, 0,  -60, 8,  16, 0
	db 16, 0,  16, 0,  16, 0
	db -27, -27,  40, 0,  -47, 5,  16, 0,  27, 0,  16, 0
	db -61, 8,  16, 0,  25, 0,  16, 0,  -58, 8,  16, 0
	db 16, 0,  16, 0,  16, 0
	db -25, -27,  35, 0,  -42, 5,  16, 3,  23, -3,  -41, 8
	db 16, 0,  19, 0,  16, -2,  -52, 10,  16, 0,  16, 0
	db 16, 0,  4, -2
	db -23, -27,  32, 0,  -39, 5,  16, 0,  19, 0,  16, 0
	db -54, 8,  16, 0,  16, 0,  16, 0,  -48, 8,  16, 0
	db 16, 0,  16, 0
	db -21, -27,  28, 0,  -35, 5,  16, 0,  16, 0,  -35, 8
	db 16, 0,  16, 0,  16, 0,  -48, 8,  16, 0,  16, 0
	db 16, 0,  3, -10
	db -19, -27,  24, 0,  -31, 5,  16, 0,  16, 0,  -35, 8
	db 16, 0,  16, 0,  16, 0,  -48, 8,  16, 0,  16, 0
	db 16, 0
	db -17, -27,  20, 0,  -27, 5,  16, 0,  16, 3,  -35, 5
	db 16, 0,  16, 0,  16, -2,  -48, 10,  16, 0,  16, 0
	db 16, -2
	db -14, -27,  16, 0,  -23, 5,  16, 0,  16, 0,  -35, 8
	db 16, 0,  16, 0,  -32, 8,  16, 0,  16, 0

SpritePadding_06:
	leftover $0011

Tiles_Barbos_0:
	asset "Tiles_Barbos_0"

Tiles_Barbos_1:
	asset "Tiles_Barbos_1"

Tiles_Barbos_2:
	asset "Tiles_Barbos_2"

Tiles_Barbos_3:
	asset "Tiles_Barbos_3"

Tiles_Barbos_4:
	asset "Tiles_Barbos_4"

Tiles_Barbos_5:
	asset "Tiles_Barbos_5"

Tiles_Barbos_6:
	asset "Tiles_Barbos_6"

Tiles_Barbos_7:
	asset "Tiles_Barbos_7"

Sprite_CrumblingPlatform:
	db 6 ; frames
	sprite_frame 7, Tiles_CrumblingPlatform_0
	sprite_frame 7, Tiles_CrumblingPlatform_1
	sprite_frame 7, Tiles_CrumblingPlatform_2
	sprite_frame 7, Tiles_CrumblingPlatform_3
	sprite_frame 7, Tiles_CrumblingPlatform_4
	sprite_frame 7, Tiles_CrumblingPlatform_5
	db -2, -14,  14, 2,  -16, 1,  16, 7,  -16, 1,  16, 7
	db -16, 1
	db -4, -14,  16, 1,  -16, 7,  16, 1,  -16, 7,  16, 1
	db -15, 2
	db -4, -14,  16, 1,  -16, 7,  16, 1,  -16, 7,  16, 1
	db -15, 2
	db -4, -14,  16, 1,  -16, 7,  16, 1,  -16, 7,  16, 1
	db -15, 2
	db -3, -14,  15, 2,  -16, 6,  16, 2,  -16, 6,  16, 2
	db -16, 1
	db -3, -14,  15, 2,  -16, 1,  16, 7,  -16, 1,  16, 7
	db -16, 1

SpritePadding_06_2:
	leftover $0019

Tiles_CrumblingPlatform_0:
	asset "Tiles_CrumblingPlatform_0"

Tiles_CrumblingPlatform_1:
	asset "Tiles_CrumblingPlatform_1"

Tiles_CrumblingPlatform_2:
	asset "Tiles_CrumblingPlatform_2"

Tiles_CrumblingPlatform_3:
	asset "Tiles_CrumblingPlatform_3"

Tiles_CrumblingPlatform_4:
	asset "Tiles_CrumblingPlatform_4"

Tiles_CrumblingPlatform_5:
	asset "Tiles_CrumblingPlatform_5"

Sprite_Koin:
	db 15 ; frames
	sprite_frame 8, Tiles_Koin_0
	sprite_frame 8, Tiles_Koin_1
	sprite_frame 8, Tiles_Koin_2
	sprite_frame 9, Tiles_Koin_3
	sprite_frame 8, Tiles_Koin_4
	sprite_frame 8, Tiles_Koin_5
	sprite_frame 8, Tiles_Koin_6
	sprite_frame 9, Tiles_Koin_7
	sprite_frame 7, Tiles_Koin_8
	sprite_frame 8, Tiles_Koin_9
	sprite_frame 9, Tiles_Koin_10
	sprite_frame 8, Tiles_Koin_11
	sprite_frame 9, Tiles_Koin_12
	sprite_frame 9, Tiles_Koin_12
	sprite_frame 9, Tiles_Koin_12
	db 16, -12,  -15, 9,  16, -1,  15, -4,  -28, 12,  16, 0
	db -16, 5,  16, 1
	db 17, -12,  -18, 6,  16, 1,  16, -2,  -32, 9,  16, 1
	db -15, 7,  16, 1
	db 18, -12,  -17, 6,  16, 2,  16, 0,  -30, 6,  16, 2
	db -16, 6,  10, 2
	db 1, -7,  17, -5,  -15, 13,  14, -5,  16, 0,  -30, 13
	db 18, -12,  -12, 16,  10, -8
	db 0, -9,  18, -3,  -17, 8,  16, 0,  16, -3,  -33, 11
	db 16, 0,  -13, 8
	db 2, -10,  19, -2,  -22, 10,  16, -5,  16, 0,  -32, 13
	db 16, -5,  -12, 10
	db 1, -11,  18, -1,  -21, 8,  16, 0,  16, -3,  -31, 8
	db 22, 0,  -27, 8
	db -1, -12,  16, 0,  16, 4,  -32, 4,  16, 0,  16, 0
	db -32, 8,  22, -3,  -31, 5
	db -1, -9,  16, -2,  16, 0,  -32, 10,  16, -2,  -23, 8
	db 29, -1
	db -1, -11,  18, -3,  -19, 11,  16, -3,  16, 3,  -31, 6
	db 15, -1,  15, 3
	db -10, -10,  19, -4,  -11, 8,  16, 0,  -18, 7,  16, 1
	db -16, 7,  16, 1,  -32, -10
	db -2, -12,  -3, 8,  16, -4,  -13, 8,  16, 0,  -20, 8
	db 16, -2,  17, -14
	db -6, -14,  16, -1,  -16, 9,  16, -1,  16, -4,  -32, 13
	db 16, -1,  16, -4,  -20, 9
	db -6, -14,  16, -1,  -16, 9,  16, -1,  16, -4,  -32, 13
	db 16, -1,  16, -4,  -20, 9
	db -6, -14,  16, -1,  -16, 9,  16, -1,  16, -4,  -32, 13
	db 16, -1,  16, -4,  -20, 9

SpritePadding_06_3:
	leftover $0018

Tiles_Koin_0:
	asset "Tiles_Koin_0"

Tiles_Koin_1:
	asset "Tiles_Koin_1"

Tiles_Koin_2:
	asset "Tiles_Koin_2"

Tiles_Koin_3:
	asset "Tiles_Koin_3"

Tiles_Koin_4:
	asset "Tiles_Koin_4"

Tiles_Koin_5:
	asset "Tiles_Koin_5"

Tiles_Koin_6:
	asset "Tiles_Koin_6"

Tiles_Koin_7:
	asset "Tiles_Koin_7"

Tiles_Koin_8:
	asset "Tiles_Koin_8"

Tiles_Koin_9:
	asset "Tiles_Koin_9"

Tiles_Koin_10:
	asset "Tiles_Koin_10"

Tiles_Koin_11:
	asset "Tiles_Koin_11"

Tiles_Koin_12:
	asset "Tiles_Koin_12"

UnreferencedSpriteTiles_06:
	asset "UnreferencedSpriteTiles_06"

Sprite_BoosterBarrel:
	db 4 ; frames
	sprite_frame 8, Tiles_BoosterBarrel_0
	sprite_frame 8, Tiles_BoosterBarrel_1
	sprite_frame 8, Tiles_BoosterBarrel_2
	sprite_frame 9, Tiles_BoosterBarrel_3
	db -18, -11,  16, 0,  -16, 8,  16, 0,  16, -3,  -32, 10
	db 16, 0,  16, -4
	db -18, -11,  16, 0,  16, 6,  -32, 2,  16, 0,  -16, 7
	db 16, 0,  16, -3
	db -18, -11,  16, 0,  16, 3,  -32, 5,  16, 0,  16, 3
	db -32, 4,  16, 0
	db -18, -11,  16, 0,  16, 3,  -32, 5,  16, 0,  32, 0
	db -48, 7,  16, 0,  16, -4

SpritePadding_06_4:
	leftover $0011

Tiles_BoosterBarrel_0:
	asset "Tiles_BoosterBarrel_0"

Tiles_BoosterBarrel_1:
	asset "Tiles_BoosterBarrel_1"

Tiles_BoosterBarrel_2:
	asset "Tiles_BoosterBarrel_2"

Tiles_BoosterBarrel_3:
	asset "Tiles_BoosterBarrel_3"

Sprite_SteerableBarrel:
	db 1 ; frames
	sprite_frame 6, Tiles_SteerableBarrel_0
	db -16, -12,  16, 0,  -16, 8,  16, 0,  -16, 8,  16, 0

SpritePadding_06_5:
	leftover $0010

Tiles_SteerableBarrel_0:
	asset "Tiles_SteerableBarrel_0"

Sprite_Kopter:
	db 11 ; frames
	sprite_frame 5, Tiles_Kopter_0
	sprite_frame 8, Tiles_Kopter_1
	sprite_frame 7, Tiles_Kopter_2
	sprite_frame 5, Tiles_Kopter_3
	sprite_frame 8, Tiles_Kopter_4
	sprite_frame 7, Tiles_Kopter_5
	sprite_frame 8, Tiles_Kopter_6
	sprite_frame 8, Tiles_Kopter_7
	sprite_frame 8, Tiles_Kopter_8
	sprite_frame 8, Tiles_Kopter_9
	sprite_frame 8, Tiles_Kopter_10
	db 17, -14,  -20, 6,  16, 0,  -21, 8,  16, 0
	db 15, -24,  -1, 8,  -17, 11,  16, -3,  -16, 7,  16, 1
	db -10, 7,  -5, 8
	db -1, -16,  -7, 8,  16, 0,  -19, 4,  16, 4,  7, 8
	db 2, 5
	db -3, -10,  16, -2,  -16, 10,  16, -2,  0, 6
	db -2, -26,  2, 8,  -12, 11,  16, -3,  -13, 6,  16, 1
	db 6, 8,  1, 8
	db -4, -17,  -5, 10,  16, -3,  -14, 8,  16, 0,  4, 8
	db 4, 6
	db -17, -15,  16, 3,  16, 1,  -14, 7,  -2, 3,  17, 0
	db -33, 9,  16, -1
	db -19, -13,  16, -1,  16, 0,  -11, 7,  -2, 8,  16, -2
	db -32, 11,  16, -1
	db -24, -21,  16, 0,  13, 5,  1, 8,  -4, 8,  16, 0
	db -36, 7,  16, 1
	db -17, -24,  15, 8,  16, -1,  -8, 3,  -27, 17,  26, -9
	db -10, 11,  10, -3
	db -16, -18,  25, 2,  -23, 6,  16, 2,  -17, 6,  23, -1
	db -11, 6,  16, -1

SpritePadding_06_6:
	leftover $001e

Tiles_Kopter_0:
	asset "Tiles_Kopter_0"

Tiles_Kopter_1:
	asset "Tiles_Kopter_1"

Tiles_Kopter_2:
	asset "Tiles_Kopter_2"

Tiles_Kopter_3:
	asset "Tiles_Kopter_3"

Tiles_Kopter_4:
	asset "Tiles_Kopter_4"

Tiles_Kopter_5:
	asset "Tiles_Kopter_5"

Tiles_Kopter_6:
	asset "Tiles_Kopter_6"

Tiles_Kopter_7:
	asset "Tiles_Kopter_7"

Tiles_Kopter_8:
	asset "Tiles_Kopter_8"

Tiles_Kopter_9:
	asset "Tiles_Kopter_9"

Tiles_Kopter_10:
	asset "Tiles_Kopter_10"

Sprite_ArichShot:
	db 4 ; frames
	sprite_frame 1, Tiles_ArichShot_0
	sprite_frame 1, Tiles_ArichShot_1
	sprite_frame 1, Tiles_ArichShot_2
	sprite_frame 1, Tiles_ArichShot_3
	db -3, -2
	db -3, -2
	db -3, -2
	db -3, -2

SpritePadding_06_7:
	leftover $000b

Tiles_ArichShot_0:
	asset "Tiles_ArichShot_0"

Tiles_ArichShot_1:
	asset "Tiles_ArichShot_1"

Tiles_ArichShot_2:
	asset "Tiles_ArichShot_2"

Tiles_ArichShot_3:
	asset "Tiles_ArichShot_3"

Sprite_Arich:
	db 4 ; frames
	sprite_frame 12, Tiles_Arich_0
	sprite_frame 12, Tiles_Arich_1
	sprite_frame 12, Tiles_Arich_2
	sprite_frame 1, Tiles_Arich_3
	db -19, 18,  12, -6,  -16, -2,  -8, -8,  0, -8,  16, 10
	db 0, -8,  -11, -10,  16, 2,  -9, -9,  5, -3,  11, 3
	db -20, -21,  16, 4,  -24, 4,  16, 0,  -19, 8,  16, 0
	db -15, 8,  16, 0,  -8, 8,  16, 0,  -10, 5,  6, -38
	db -20, -21,  16, 0,  -24, 8,  16, 0,  16, 0,  -35, 8
	db 16, 0,  -15, 8,  16, 0,  -8, 8,  13, -2,  -6, 6
	db 0, 0

SpritePadding_06_8:
	leftover $0009

Tiles_Arich_0:
	asset "Tiles_Arich_0"

Tiles_Arich_1:
	asset "Tiles_Arich_1"

Tiles_Arich_2:
	asset "Tiles_Arich_2"

Tiles_BaronKRoolenstein_4:
	asset "Tiles_BaronKRoolenstein_4"
IF !_JP

Padding_06:
	leftover $01a0
ELIF _JP

; 8 OBJ palettes x 4 little-endian RGB555 colours
Padding_06:
	db $00, $00, $0b, $00, $1f, $00, $bf, $52, $00, $00, $20, $11, $80, $2a, $d3, $6b
	db $00, $00, $0a, $24, $18, $60, $7f, $76, $00, $00, $c0, $24, $20, $7e, $91, $77
	db $00, $00, $6d, $00, $dc, $01, $ff, $3a, $00, $00, $89, $20, $50, $41, $99, $66
	db $00, $00, $4b, $01, $94, $02, $ff
	db $1f, $00, $00, $4c, $00, $d9, $00, $3f, $57

; one OBJ palette number (0-7) per sprite id
SpritePaletteTable:
	db $00, $01, $00, $02, $01, $07, $00, $01, $05, $01, $07, $07, $05, $05, $07, $00
	db $07, $05, $06, $05, $05, $01, $03, $01, $05, $07, $05, $07, $07, $01, $05, $02
	db $05, $07, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $05, $04
	db $06, $03, $04, $04, $05, $06, $05, $04, $06, $03, $06, $00, $05, $07, $07, $04
	db $04, $04, $04, $07, $05, $07, $05, $04, $04, $04, $04, $04, $00, $04, $04, $04
	db $00, $04, $04, $05, $05, $05, $04, $04, $04, $04, $00, $04, $04, $00, $00, $01
	db $04, $03, $04, $05, $01, $00, $05, $05, $05, $01, $07, $03, $00, $07, $07, $00
	db $07, $07, $07, $07, $00, $00, $00, $04, $04, $00, $00, $00, $00, $00, $05, $00
	db $00, $00, $00, $02, $00, $00, $00, $05, $00

; 64 bytes to OCPD
LoadSpritePalettes:
	ld hl, Padding_06
	ld a, $80
	ldh [rOCPS], a
	ld b, $40
.l7f32_jp:
	ld a, [hl+]
	ldh [rOCPD], a
	dec b
	jr nz, .l7f32_jp
	ret

; fills OCPD with $ff (white)
BlankSpritePalettes:
	ld a, $80
	ldh [rOCPS], a
	ld b, $40
	ld a, $ff
.l7f41_jp:
	ldh [rOCPD], a
	dec b
	jr nz, .l7f41_jp
	ret

; zero fill
Bank06Padding:
	ds 185, $00
ENDC
