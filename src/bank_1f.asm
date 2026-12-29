SECTION "Bank 1f", ROMX[$4000], BANK[$1f]

; bank number byte ($1f)
BankNumber1f:
	db BANK(@)

; 88 entries x 4 bytes, object types $00-$57: VRAM allocation class passed to 00:26a0 (0,1,2,4), index into the routine table 03:4001 (3-byte pointers), initial value copied to object fields +$1e/+$1f, 
ObjectDefinitions:
	object_def 0, OBJTYPE_SNEEK, OBJTYPE_SNEEK ; OBJ_UNUSED_00
	object_def 2, OBJTYPE_SNEEK, OBJTYPE_SNEEK ; OBJ_SNEEK
	object_def 2, OBJTYPE_REKOIL, OBJTYPE_REKOIL ; OBJ_REKOIL
	object_def 2, OBJTYPE_BUZZ, OBJTYPE_BUZZ ; OBJ_BUZZ
	object_def 2, OBJTYPE_BUZZ_VERTICAL, OBJTYPE_BUZZ_VERTICAL ; OBJ_BUZZ_VERTICAL
	object_def 2, OBJTYPE_NIKNAK, OBJTYPE_NIKNAK ; OBJ_NIKNAK
	object_def 2, OBJTYPE_KRIMP, OBJTYPE_KRIMP ; OBJ_KRIMP
	object_def 2, OBJTYPE_SKIDDA, OBJTYPE_SKIDDA ; OBJ_SKIDDA
	object_def 2, OBJTYPE_KONG_LETTER, OBJTYPE_KONG_LETTER ; OBJ_KONG_LETTER
	object_def 1, OBJTYPE_EXTRA_LIFE_BALLOON, OBJTYPE_EXTRA_LIFE_BALLOON ; OBJ_EXTRA_LIFE_BALLOON
	object_def 2, OBJTYPE_BANANA_BUNCH, OBJTYPE_BANANA_BUNCH ; OBJ_BANANA_BUNCH
	object_def 2, OBJTYPE_BONUS_BARREL, OBJTYPE_BONUS_BARREL ; OBJ_BONUS_BARREL
	object_def 2, OBJTYPE_STAR_BARREL, OBJTYPE_STAR_BARREL ; OBJ_STAR_BARREL
	object_def 2, OBJTYPE_DK_BARREL, OBJTYPE_DK_BARREL ; OBJ_DK_BARREL
	object_def 2, OBJTYPE_WOODEN_BARREL, OBJTYPE_WOODEN_BARREL ; OBJ_WOODEN_BARREL
	object_def 2, OBJTYPE_DEFEATED_KONG, OBJTYPE_DEFEATED_KONG ; OBJ_DEFEATED_KONG
	object_def 2, OBJTYPE_BONUS_STAGE_COIN, OBJTYPE_BONUS_STAGE_COIN ; OBJ_BONUS_STAGE_COIN
	object_def 2, OBJTYPE_BONUS_STAGE_COIN, OBJTYPE_BONUS_STAGE_COIN ; OBJ_BONUS_STAGE_COIN_2
	object_def 2, OBJTYPE_BONUS_STAGE_COIN, OBJTYPE_BONUS_STAGE_COIN ; OBJ_BONUS_STAGE_COIN_3
	object_def 2, OBJTYPE_WATER_SPLASH, OBJTYPE_WATER_SPLASH ; OBJ_WATER_SPLASH
	object_def 2, OBJTYPE_KOBBLE, OBJTYPE_KOBBLE ; OBJ_KOBBLE
	object_def 1, OBJTYPE_COIN, OBJTYPE_COIN ; OBJ_COIN
	object_def 1, OBJTYPE_KOCO, OBJTYPE_KOCO ; OBJ_KOCO
	object_def 1, OBJTYPE_KOCO_VERTICAL, OBJTYPE_KOCO_VERTICAL ; OBJ_KOCO_VERTICAL
	object_def 2, OBJTYPE_BOOTY_BIRD, OBJTYPE_BOOTY_BIRD ; OBJ_BOOTY_BIRD
	object_def 2, OBJTYPE_BOOTY_BIRD_WALKER, OBJTYPE_BOOTY_BIRD_WALKER ; OBJ_BOOTY_BIRD_WALKER
	object_def 2, OBJTYPE_KRUSHA, OBJTYPE_KRUSHA ; OBJ_KRUSHA
	object_def 2, OBJTYPE_BARREL_CANNON, OBJTYPE_BARREL_CANNON ; OBJ_BARREL_CANNON
	object_def 2, OBJTYPE_STEEL_KEG, OBJTYPE_STEEL_KEG ; OBJ_STEEL_KEG
	object_def 2, OBJTYPE_ANIMAL_BARREL, OBJTYPE_ANIMAL_BARREL ; OBJ_ANIMAL_BARREL
	object_def 1, OBJTYPE_SQUITTER_WEB, OBJTYPE_SQUITTER_WEB ; OBJ_SQUITTER_WEB
	object_def 1, OBJTYPE_NO_ANIMAL_SIGN, OBJTYPE_NO_ANIMAL_SIGN ; OBJ_NO_ANIMAL_SIGN
	object_def 2, OBJTYPE_MILL_PLATFORM, OBJTYPE_MILL_PLATFORM ; OBJ_MILL_PLATFORM
	object_def 2, OBJTYPE_BOUNTY_BASS, OBJTYPE_BOUNTY_BASS ; OBJ_BOUNTY_BASS
	object_def 2, OBJTYPE_GOAL_FLAG, OBJTYPE_GOAL_FLAG ; OBJ_GOAL_FLAG
	object_def 2, OBJTYPE_BAZZA, OBJTYPE_BAZZA ; OBJ_BAZZA
	object_def 1, OBJTYPE_EXIT_TRIGGER, OBJTYPE_EXIT_TRIGGER ; OBJ_EXIT_TRIGGER
	object_def 2, OBJTYPE_LURCHIN, OBJTYPE_LURCHIN ; OBJ_LURCHIN
	object_def 1, OBJTYPE_BAZZA_SPAWNER, OBJTYPE_BAZZA_SPAWNER ; OBJ_BAZZA_SPAWNER
	object_def 2, OBJTYPE_COIN, OBJTYPE_COIN ; OBJ_COIN_2
	object_def 2, OBJTYPE_KLASP, OBJTYPE_KLASP ; OBJ_KLASP
	object_def 2, OBJTYPE_BRISTLES, OBJTYPE_BRISTLES ; OBJ_BRISTLES
	object_def 1, OBJTYPE_SQUAWKS_EGG, OBJTYPE_SQUAWKS_EGG ; OBJ_SQUAWKS_EGG
	object_def 2, OBJTYPE_NID, OBJTYPE_NID ; OBJ_NID
	object_def 2, OBJTYPE_KRUMPLE, OBJTYPE_KRUMPLE ; OBJ_KRUMPLE
	object_def 2, OBJTYPE_KLASP_2, OBJTYPE_KLASP_2 ; OBJ_KLASP_2
	object_def 1, OBJTYPE_INVISIBLE_NO_ANIMAL_SIGN, OBJTYPE_INVISIBLE_NO_ANIMAL_SIGN ; OBJ_INVISIBLE_NO_ANIMAL_SIGN
	object_def 2, OBJTYPE_LEMGUIN, OBJTYPE_LEMGUIN ; OBJ_LEMGUIN
	object_def 1, OBJTYPE_LEMGUIN_SPAWNER, OBJTYPE_LEMGUIN_SPAWNER ; OBJ_LEMGUIN_SPAWNER
	object_def 2, OBJTYPE_TOBOGGAN_RIDER, OBJTYPE_TOBOGGAN_RIDER ; OBJ_TOBOGGAN_RIDER
	object_def 2, OBJTYPE_TOBOGGAN, OBJTYPE_TOBOGGAN ; OBJ_TOBOGGAN
	object_def 2, OBJTYPE_KOIN, OBJTYPE_KOIN ; OBJ_KOIN
	object_def 1, OBJTYPE_MINKY, OBJTYPE_MINKY ; OBJ_MINKY
	object_def 2, OBJTYPE_VERTICAL_MOVER, OBJTYPE_VERTICAL_MOVER ; OBJ_VERTICAL_MOVER
	object_def 2, OBJTYPE_MINKY_ACORN, OBJTYPE_MINKY_ACORN ; OBJ_MINKY_ACORN
	object_def 2, OBJTYPE_CRUMBLING_PLATFORM, OBJTYPE_CRUMBLING_PLATFORM ; OBJ_CRUMBLING_PLATFORM
	object_def 1, OBJTYPE_BARBOS_HOMING_LURCHIN, OBJTYPE_BARBOS_HOMING_LURCHIN ; OBJ_BARBOS_HOMING_LURCHIN
	object_def 2, OBJTYPE_BOOSTER_BARREL, OBJTYPE_BOOSTER_BARREL ; OBJ_BOOSTER_BARREL
	object_def 2, OBJTYPE_STEERABLE_BARREL, OBJTYPE_STEERABLE_BARREL ; OBJ_STEERABLE_BARREL
	object_def 2, OBJTYPE_KOPTER, OBJTYPE_KOPTER ; OBJ_KOPTER
	object_def 4, OBJTYPE_BARBOS, OBJTYPE_BARBOS ; OBJ_BARBOS
	object_def 2, OBJTYPE_KUCHUKA, OBJTYPE_KUCHUKA ; OBJ_KUCHUKA
	object_def 1, OBJTYPE_KUCHUKA_BOMB, OBJTYPE_KUCHUKA_BOMB ; OBJ_KUCHUKA_BOMB
	object_def 2, OBJTYPE_BAZUKA, OBJTYPE_BAZUKA ; OBJ_BAZUKA
	object_def 2, OBJTYPE_BLINKING_BARREL_CANNON, OBJTYPE_BLINKING_BARREL_CANNON ; OBJ_BLINKING_BARREL_CANNON
	object_def 2, OBJTYPE_BAZUKA_BARREL, OBJTYPE_BAZUKA_BARREL ; OBJ_BAZUKA_BARREL
	object_def 2, OBJTYPE_WRINKLY, OBJTYPE_WRINKLY ; OBJ_WRINKLY
	object_def 1, OBJTYPE_FILE_SELECT_CURSOR, OBJTYPE_FILE_SELECT_CURSOR ; OBJ_FILE_SELECT_CURSOR
	object_def 1, OBJTYPE_ELLIE_WATER_SHOT, OBJTYPE_ELLIE_WATER_SHOT ; OBJ_ELLIE_WATER_SHOT
	object_def 1, OBJTYPE_KARBINE, OBJTYPE_KARBINE ; OBJ_KARBINE
	object_def 1, OBJTYPE_KARBINE_FOLLOWER, OBJTYPE_KARBINE_FOLLOWER ; OBJ_KARBINE_FOLLOWER
	object_def 2, OBJTYPE_KARBINE_FIREBALL, OBJTYPE_KARBINE_FIREBALL ; OBJ_KARBINE_FIREBALL
	object_def 2, OBJTYPE_BEAR, OBJTYPE_BEAR ; OBJ_BEAR
	object_def 2, OBJTYPE_IDLE_DIXIE, OBJTYPE_IDLE_DIXIE ; OBJ_IDLE_DIXIE
	object_def 2, OBJTYPE_REWARD_ITEM, OBJTYPE_REWARD_ITEM ; OBJ_REWARD_ITEM
	object_def 4, OBJTYPE_ARICH, OBJTYPE_ARICH ; OBJ_ARICH
	object_def 1, OBJTYPE_ARICH_SHOT, OBJTYPE_ARICH_SHOT ; OBJ_ARICH_SHOT
	object_def 4, OBJTYPE_KAOS, OBJTYPE_KAOS ; OBJ_KAOS
	object_def 2, OBJTYPE_KAOS_FLAME, OBJTYPE_KAOS_FLAME ; OBJ_KAOS_FLAME
	object_def 2, OBJTYPE_KAOS_BAR, OBJTYPE_KAOS_BAR ; OBJ_KAOS_BAR
	object_def 4, OBJTYPE_BLEAK, OBJTYPE_BLEAK ; OBJ_BLEAK
	object_def 2, OBJTYPE_BLEAK_SNOWBALL, OBJTYPE_BLEAK_SNOWBALL ; OBJ_BLEAK_SNOWBALL
	object_def 4, OBJTYPE_K_ROOL, OBJTYPE_K_ROOL ; OBJ_K_ROOL
	object_def 2, OBJTYPE_K_ROOL_LIGHTNING, OBJTYPE_K_ROOL_LIGHTNING ; OBJ_K_ROOL_LIGHTNING
	object_def 4, OBJTYPE_CAST_MEMBER, OBJTYPE_CAST_MEMBER ; OBJ_CAST_MEMBER
	object_def 1, OBJTYPE_K_ROOL_BOMB, OBJTYPE_K_ROOL_BOMB ; OBJ_K_ROOL_BOMB
	object_def 4, OBJTYPE_BARON_K_ROOLENSTEIN, OBJTYPE_BARON_K_ROOLENSTEIN ; OBJ_BARON_K_ROOLENSTEIN
	object_def 1, OBJTYPE_BARBOS_LURCHIN_SHOT, OBJTYPE_BARBOS_LURCHIN_SHOT ; OBJ_BARBOS_LURCHIN_SHOT
IF _ENGLISH

; unreferenced filler that aligns the slope tables to $4200; random bytes that differ in every build
Bank1fPageAlignGarbage:
	leftover $009f
ELIF _JPPROTO

; unreferenced filler that aligns the slope tables to $4200; random bytes that differ in every build
Bank1fPageAlign:
	leftover $009f
ELIF _JP

; zero fill
Bank1fPageAlign:
	ds 159, $00
ENDC

; 8 rows x 16 bytes: surface height per pixel column of a sloped tile. Row = collision byte bits 5-7, column = X&15 (mirrored when flag bit 0 is set) (00:2c8f, 00:2cdd)
SlopeHeightTables:
	db  4,  4,  4,  4,  4,  4,  4,  4,  4,  4,  4,  4,  4,  4,  4,  4 ; FLAT
	db  1,  1,  1,  1,  2,  2,  2,  2,  3,  3,  3,  3,  4,  4,  4,  4 ; SLOPE_1_4
	db  1,  1,  2,  2,  3,  3,  4,  4,  5,  5,  6,  6,  7,  7,  8,  8 ; SLOPE_1_2
	db  1,  2,  3,  4,  5,  6,  7,  8,  9, 10, 11, 12, 13, 14, 15, 16 ; SLOPE_1_1
	db  2,  3,  5,  6,  8,  9, 11, 12, 14, 15, 17, 18, 20, 21, 23, 24 ; SLOPE_3_2
	db  2,  4,  6,  8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 32 ; SLOPE_2_1
	db  4,  8, 12, 16, 20, 24, 28, 32, 36, 40, 44, 48, 52, 56, 60, 64 ; SLOPE_4_1
	db 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32 ; WALL

; 64 pairs (cos, sin), amplitude 255, covering 0 to 90 degrees; no code reads it
UnusedCosSinTable:
	db 255,   0,  254,   6,  254,  12,  254,  18 ; 0.0-4.2 degrees
	db 253,  24,  253,  31,  252,  37,  251,  43 ; 5.6-9.8 degrees
	db 250,  49,  248,  55,  247,  61,  245,  68 ; 11.2-15.5 degrees
	db 244,  74,  242,  79,  240,  85,  237,  91 ; 16.9-21.1 degrees
	db 235,  97,  233, 103,  230, 109,  227, 114 ; 22.5-26.7 degrees
	db 224, 120,  221, 125,  218, 131,  215, 136 ; 28.1-32.3 degrees
	db 212, 141,  208, 146,  204, 151,  201, 156 ; 33.8-38.0 degrees
	db 197, 161,  193, 166,  188, 171,  184, 175 ; 39.4-43.6 degrees
	db 180, 180,  175, 184,  171, 188,  166, 193 ; 45.0-49.2 degrees
	db 161, 197,  156, 201,  151, 204,  146, 208 ; 50.6-54.8 degrees
	db 141, 212,  136, 215,  131, 218,  125, 221 ; 56.2-60.5 degrees
	db 120, 224,  114, 227,  109, 230,  103, 233 ; 61.9-66.1 degrees
	db  97, 235,   91, 237,   85, 240,   79, 242 ; 67.5-71.7 degrees
	db  74, 244,   68, 245,   61, 247,   55, 248 ; 73.1-77.3 degrees
	db  49, 250,   43, 251,   37, 252,   31, 253 ; 78.8-83.0 degrees
	db  24, 253,   18, 254,   12, 254,    6, 254 ; 84.4-88.6 degrees

; 12 bytes, one per level tileset, stored in hFFE0: Y offset within the metatile for objects whose layout byte has no Y offset of its own (00:30be, 00:23b2)
TilesetObjectYOffsets:
	db 0 ; Mill
	db 12 ; Snow
	db 12 ; Stilt
	db 18 ; River
	db 12 ; Coral
	db 18 ; Tree
	db 12 ; Cliff
	db 12 ; Falls
	db 12 ; Cave
	db 12 ; Jungle
	db 0 ; Machine
	db 24 ; Tube

; uncompressed 2bpp; 8 tiles, 4 frames of a 2-tile water surface wave; no code reads them
UnusedAnimTiles_Waves:
	asset "UnusedAnimTiles_Waves"

; uncompressed 2bpp; 10 tiles: a 2-tile bubble or ripple that grows and breaks up (4 frames) plus 2 blank tiles; no code reads them
UnusedAnimTiles_Ripple:
	asset "UnusedAnimTiles_Ripple"

; uncompressed 2bpp; 7 tiles; 4-tile window sliding by 1 tile per frame, copied to $95e0 in tileset 7 levels when bit 3 of the doubled frame counter is set (05:4740)
WaterfallAnimTilesA:
	asset "WaterfallAnimTilesA"

; uncompressed 2bpp; 7 tiles, the alternate set for the same $95e0 tiles (05:4747)
WaterfallAnimTilesB:
	asset "WaterfallAnimTilesB"

; uncompressed 2bpp; 4 frames x 1 tile of a horizontally moving strip, copied to $9320 in tileset 9 levels; direction and activity follow $DF9C (05:4716)
JungleRopeAnimTiles:
	asset "JungleRopeAnimTiles"

; uncompressed 2bpp; 2 frames x 4 tiles for $8d70; only 05:476b points here and that handler (05:4755, index 0) can never run because 05:46dc returns when the index is 0
UnusedAnimTiles_8D70:
	asset "UnusedAnimTiles_8D70"

; uncompressed 2bpp; 8 tiles, 4 two-tile frames of a flickering flame or light; no code reads them
UnusedAnimTiles_Flicker:
	asset "UnusedAnimTiles_Flicker"

; uncompressed 2bpp; 10 tiles of white specks on black, last 2 blank; no code reads them
UnusedAnimTiles_Twinkle:
	asset "UnusedAnimTiles_Twinkle"

; uncompressed 2bpp; 2 frames x 3 tiles, world maps 3, 4 and 5 (05:66e9)
MapAnimTiles_SharedD:
	asset "MapAnimTiles_SharedD"

; uncompressed 2bpp; digits 0-9, 2 tiles each (8x16 OBJ order), for banana, bonus timer and coin counters (00:1ca4, 02:73dc, 05:4502, 05:4873)
HudDigits8x16:
	asset "HudDigits8x16"

; uncompressed 2bpp; 2 tiles, heart-shaped life icon drawn once per life in the window, copied to $8e60 (00:1d9a)
HudLifeIconTiles:
	asset "HudLifeIconTiles"

; uncompressed 2bpp; 4 frames of 8x16, copied to $8780 when a stage loads (00:31cb)
BananaTiles:
	asset "BananaTiles"

; 8 frames, 4 game frames each: tile number (even) with bit 0 = X flip
CollectibleSpinFrames:
	db $78, $7a, $7c, $7e, $7f, $7d, $7b, $79

; uncompressed 2bpp; 4 tile pairs (8x16), replace the banana tiles at $8780 in Collect the Stars stages (00:31bb)
BonusStarTiles:
	asset "BonusStarTiles"

; uncompressed 2bpp; 7 icons x 4 tiles (16x16), indexed by character $DF00 (0-6: Kiddy, Dixie, Ellie, Squawks, Enguarde, Squitter, and the unused Rattly), copied to $8e20 (05:46af)
HudCharacterIconTiles:
	asset "HudCharacterIconTiles"

; uncompressed 2bpp; 4 blank tiles, clears the character icon at $8e20 (05:46bd)
HudBlankIconTiles:
	ds 64, $00

; uncompressed 2bpp; 1 tile, particle for weather type 0, copied to $8e00 (05:4cd2)
WeatherTile_Snow:
	asset "WeatherTile_Snow"

; uncompressed 2bpp; 1 tile, particle for other weather types, copied to $8e00 (05:4cdb)
WeatherTile_Rain:
	asset "WeatherTile_Rain"

; uncompressed 2bpp; 1 tile, bubble for $8e10 in stages with water, used when hSGBFlag = 0 (00:3124)
BubbleTile_SGB:
	asset "BubbleTile_SGB"

; uncompressed 2bpp; 1 tile, lighter bubble used when hSGBFlag != 0 (00:312c)
BubbleTile_DMG:
	asset "BubbleTile_DMG"

; uncompressed 2bpp; 26 tiles A-Z (copied by 00:3724)
FontLetters:
	asset "FontLetters"

; uncompressed 2bpp; 10 tiles 0-9 (copied by 00:3743; single digits by 05:4604)
FontDigits:
	asset "FontDigits"

; uncompressed 2bpp; 7 tiles: slash, !, %, apostrophe, comma, period, dash; 00:3754 copies 15 tiles starting here
FontPunctuation:
	asset "FontPunctuation"

; uncompressed 2bpp; 1 tile, colon; also copied alone to $8e70 for the time attack clock (00:1d8a)
FontColon:
	asset "FontColon"

; uncompressed 2bpp; 7 tiles: semicolon, ?, copyright sign, down, right and up arrows, hanging strip
FontSymbols:
	asset "FontSymbols"

; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9290/$9370/$9490 (05:6456)
MapAnimTiles_World0A:
	asset "MapAnimTiles_World0A"

; uncompressed 2bpp; 2 frames x 4 tiles, world maps 0, 3, 4 and 5 (05:66c0)
MapAnimTiles_SharedA:
	asset "MapAnimTiles_SharedA"

; uncompressed 2bpp; 4 frames x 5 tiles of water for $9010, all world maps (05:662d)
MapAnimTiles_Water:
	asset "MapAnimTiles_Water"

; uncompressed 2bpp; 2 frames x 2 tiles for $9390/$94c0 (05:64a8)
MapAnimTiles_World0B:
	asset "MapAnimTiles_World0B"

; uncompressed 2bpp; 2 frames x 4 tiles for $9490/$9550 (05:64e0)
MapAnimTiles_World1A:
	asset "MapAnimTiles_World1A"

; uncompressed 2bpp; 2 frames x 2 tiles, world maps 2, 3, 4 and 5 (05:669b)
MapAnimTiles_SharedB:
	asset "MapAnimTiles_SharedB"

; uncompressed 2bpp; 3 groups x 3 frames x 1 tile for $9400/$94f0/$95e0 (05:651d)
MapAnimTiles_World1B:
	asset "MapAnimTiles_World1B"

; uncompressed 2bpp; 2 frames x 2 tiles for $88e0 (05:6562)
MapAnimTiles_World1C:
	asset "MapAnimTiles_World1C"

; uncompressed 2bpp; 2 frames x 3 tiles for $9410/$94e0 (05:6592)
MapAnimTiles_World2:
	asset "MapAnimTiles_World2"

; uncompressed 2bpp; 3 frames x 2 tiles, world maps 2, 3 and 4 (05:6669)
MapAnimTiles_SharedC:
	asset "MapAnimTiles_SharedC"

; 136 records x 2, indexed by sprite set: nibbles for forward/backward extent, then down/up extent, in units of 4 pixels
SpriteHitboxes:
	hitbox 1, 1, 1, 0 ; SPR_NIKNAK
	hitbox 2, 2, 8, 0 ; SPR_KOBBLE
	hitbox 1, 1, 0, 0 ; SPR_KOCO
	hitbox 1, 3, 2, 0 ; SPR_KRIMP
	hitbox 2, 2, 8, 0 ; SPR_SKIDDA
	hitbox 4, 2, 3, 2 ; SPR_BOOTY_BIRD
	hitbox 1, 1, 5, 1 ; SPR_KLASP
	hitbox 2, 2, 7, 0 ; SPR_KRUSHA
	hitbox 3, 3, 6, 0 ; SPR_STEEL_KEG
	hitbox 2, 2, 0, 0 ; SPR_BAZZA
	hitbox 3, 2, 1, 1 ; SPR_BOUNTY_BASS
	hitbox 2, 2, 6, 0 ; SPR_GOAL_FLAG_COMPLETE
	hitbox 10, 7, 5, 2 ; SPR_BOX_PLATFORM
	hitbox 1, 1, 2, 0 ; SPR_LURCHIN
	hitbox 2, 2, 6, 0 ; SPR_GOAL_FLAG
	hitbox 2, 2, 3, 0 ; SPR_BRISTLES
	hitbox 1, 1, 2, 5 ; SPR_NID
	hitbox 0, 0, 0, 0 ; SPR_ACORN_AND_EGG
	hitbox 1, 1, 6, 0 ; SPR_REKOIL
	hitbox 0, 0, 0, 0 ; SPR_MINKY
	hitbox 2, 2, 1, 0 ; SPR_LEMGUIN
	hitbox 0, 0, 1, 1 ; SPR_BUZZ
	hitbox 2, 2, 8, 0 ; SPR_KRUMPLE
	hitbox 6, 2, 0, 6 ; SPR_KOIN
	hitbox 2, 2, 2, 0 ; SPR_SNEEK
	hitbox 1, 0, 4, 4 ; SPR_VERTICAL_MOVER
	hitbox 2, 2, 0, 0 ; SPR_CRUMBLING_PLATFORM
	hitbox 2, 2, 0, 0 ; SPR_BOOSTER_BARREL
	hitbox 0, 0, 0, 0 ; SPR_STEERABLE_BARREL
	hitbox 4, 4, 0, 6 ; SPR_KOPTER
	hitbox 2, 1, 8, 8 ; SPR_BARBOS
	hitbox 0, 0, 0, 0 ; SPR_KUCHUKA
	hitbox 1, 1, 0, 0 ; SPR_BOMB
	hitbox 2, 2, 3, 0 ; SPR_BLINKING_BARREL_CANNON
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_22
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_23
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_24
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_25
	hitbox 2, 2, 6, 1 ; SPR_DIXIE_26
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_27
	hitbox 2, 0, 6, 0 ; SPR_DIXIE_28
	hitbox 2, 0, 6, 0 ; SPR_DIXIE_29
	hitbox 2, 3, 6, 0 ; SPR_DIXIE_2A
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_2B
	hitbox 2, 2, 4, 0 ; SPR_DIXIE_2C
	hitbox 2, 2, 4, 0 ; SPR_DIXIE_2D
	hitbox 0, 0, 0, 0 ; SPR_BAZUKA
	hitbox 0, 0, 0, 0 ; SPR_WRINKLY
	hitbox 2, 2, 1, 0 ; SPR_UNUSED_ARROW
	hitbox 1, 1, 1, 1 ; SPR_ELLIE_WATER_SHOT
	hitbox 3, 3, 3, 1 ; SPR_DIXIE_32
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_33
	hitbox 0, 0, 0, 0 ; SPR_KARBINE
	hitbox 1, 1, 1, 1 ; SPR_KONG_LETTERS
	hitbox 2, 2, 2, 2 ; SPR_BEAR_COIN
	hitbox 2, 2, 0, 0 ; SPR_BONUS_COIN
	hitbox 2, 2, 2, 2 ; SPR_DK_COIN
	hitbox 2, 2, 0, 0 ; SPR_SMALL_WATCH_COIN
	hitbox 1, 1, 1, 1 ; SPR_BANANA_BUNCH
	hitbox 1, 1, 2, 2 ; SPR_BALLOON
	hitbox 0, 0, 0, 0 ; SPR_PUFF
	hitbox 2, 2, 0, 0 ; SPR_BARREL_CANNON
	hitbox 1, 4, 2, 4 ; SPR_TNT_BARREL
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_3F
	hitbox 2, 1, 6, 0 ; SPR_DIXIE_40
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_41
	hitbox 2, 2, 6, 0 ; SPR_DIXIE_42
	hitbox 2, 2, 6, 0 ; SPR_BARREL_PIECES
	hitbox 2, 2, 2, 1 ; SPR_FIREBALL
	hitbox 2, 2, 0, 6 ; SPR_BEAR
	hitbox 2, 2, 8, 0 ; SPR_WATCH
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_47
	hitbox 2, 2, 4, 0 ; SPR_KIDDY_48
	hitbox 2, 0, 6, 0 ; SPR_KIDDY_49
	hitbox 2, 0, 6, 0 ; SPR_KIDDY_4A
	hitbox 2, 3, 6, 0 ; SPR_KIDDY_4B
	hitbox 5, 5, 5, 0 ; SPR_ARICH
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_4D
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_4E
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_4F
	hitbox 1, 1, 0, 0 ; SPR_ARICH_SHOT
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_51
	hitbox 2, 2, 3, 0 ; SPR_KIDDY_52
	hitbox 3, 4, 6, 0 ; SPR_ELLIE_53
	hitbox 3, 4, 6, 0 ; SPR_ELLIE_54
	hitbox 4, 5, 6, 2 ; SPR_ELLIE_55
	hitbox 2, 2, 4, 0 ; SPR_KIDDY_56
	hitbox 2, 2, 4, 0 ; SPR_KIDDY_57
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_58
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_59
	hitbox 2, 2, 6, 0 ; SPR_UNUSED_TAILED_FIGURE
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_5B
	hitbox 2, 2, 6, 0 ; SPR_KIDDY_5C
	hitbox 2, 2, 4, 1 ; SPR_SQUITTER_5D
	hitbox 2, 2, 4, 1 ; SPR_SQUITTER_5E
	hitbox 2, 2, 4, 0 ; SPR_SQUAWKS
	hitbox 2, 2, 6, 1 ; SPR_KIDDY_60
	hitbox 2, 2, 3, 1 ; SPR_ENGUARDE
	hitbox 2, 2, 8, 0 ; SPR_TOBOGGAN
	hitbox 2, 2, 4, 0 ; SPR_WEB
	hitbox 1, 1, 2, 4 ; SPR_KAOS
	hitbox 0, 8, 1, 1 ; SPR_KAOS_FLAME
	hitbox 15, 15, 0, 0 ; SPR_KAOS_BAR
	hitbox 0, 0, 0, 0 ; SPR_SPLASH
	hitbox 2, 2, 10, 0 ; SPR_BLEAK
	hitbox 2, 3, 7, 2 ; SPR_BARON_K_ROOLENSTEIN
	hitbox 1, 1, 2, 0 ; SPR_WOODEN_BARREL
	hitbox 4, 4, 1, 1 ; SPR_LIGHTNING
	hitbox 3, 3, 4, 0 ; $6c
	hitbox 1, 1, 1, 1 ; SPR_BONUS_AND_WARP_BARREL
	hitbox 1, 1, 1, 1 ; SPR_STAR_BARREL
	hitbox 0, 0, 0, 0 ; SPR_BLANK
	hitbox 2, 2, 2, 0 ; SPR_UNUSED_MARKED_BARRELS
	hitbox 1, 1, 1, 1 ; SPR_DK_BARREL
	hitbox 0, 0, 0, 0 ; SPR_NO_ANIMAL_SIGN
	hitbox 0, 0, 0, 0 ; SPR_ANIMAL_BARRELS
	hitbox 2, 2, 6, 0 ; $74
	hitbox 0, 0, 0, 0 ; $75
	hitbox 2, 2, 10, 0 ; $76
IF !_PROTO
	hitbox 4, 3, 8, 0 ; SPR_KIDDY_TOBOGGAN
	hitbox 4, 3, 8, 0 ; SPR_DIXIE_TOBOGGAN
ELIF _PROTO
	hitbox 3, 3, 8, 0 ; SPR_KIDDY_TOBOGGAN
	hitbox 3, 3, 8, 0 ; SPR_DIXIE_TOBOGGAN
ENDC
	hitbox 0, 0, 0, 0 ; $79
	hitbox 0, 0, 0, 0 ; $7a
	hitbox 0, 0, 0, 0 ; $7b
	hitbox 0, 0, 0, 0 ; SPR_UNUSED_DUST
	hitbox 0, 0, 0, 0 ; $7d
	hitbox 0, 0, 0, 0 ; SPR_COIN_OUTLINES
	hitbox 0, 0, 0, 0 ; $7f
	hitbox 0, 0, 0, 0 ; $80
	hitbox 0, 0, 2, 0 ; $81
	hitbox 0, 0, 0, 0 ; $82
	hitbox 0, 0, 0, 0 ; SPR_UNUSED_PARROT
	hitbox 2, 2, 15, 15 ; $84
	hitbox 2, 2, 2, 0 ; $85
	hitbox 2, 2, 2, 0 ; $86
	hitbox 2, 4, 6, 0 ; SPR_UNUSED_HORNED_ANIMAL

; 12 bytes, one per metatile set, stored in hFFF8: 0 none, 1 waterfall (05:4724), 2 moving rope (05:46ef) (00:309c)
MetatileSetAnimTypes:
	db 0 ; Mill
	db 0 ; Snow
	db 0 ; Stilt
	db 0 ; River
	db 0 ; Coral
	db 0 ; Tree
	db 0 ; Cliff
	db 1 ; Falls
	db 0 ; Cave
	db 2 ; Jungle
	db 0 ; Machine
	db 0 ; Tube
IF _ENGLISH

; unused end of bank: 10976 leftover random bytes that differ in every build
Bank1fGarbage:
	leftover $2ae0
ELIF _JPPROTO

; unused, leftover bytes
Bank1fTextAlign:
	leftover $00e0

; bc=text, d=first tile, hl=VRAM: expands the text on the first call, then uploads one character per call; wC5C0 = state
TypeTextChar_JP:
	ld a, [wParticleSpawnX]
	and a, a
	jr z, .l560b_jpproto
	dec a
	ld [wParticleSpawnX], a
	ret
.l560b_jpproto:
	ld a, [wTextPrintState_JPProto]
	cp a, $01
	jp z, .l5693_jpproto
	and a, a
	ret z
	ld b, $90
	call WaitForScanline
	ld hl, wParticleRise
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, wTimeAttackAllBeaten
	ld a, [wCardGameWon]
	inc a
	ld [wCardGameWon], a
	add a, e
	jr nc, .l562e_jpproto
	inc d
.l562e_jpproto:
	ld e, a
	ld a, [de]
	cp a, $fe
	jr nz, .l563a_jpproto
	xor a, a
	ld [wTextPrintState_JPProto], a
	jr .l568f_jpproto
.l563a_jpproto:
	cp a, $ff
	jr nz, .l565c_jpproto
	ld a, l
	and a, $e0
	add a, $20
	and a, a
	jr nz, .l5647_jpproto
	inc h
.l5647_jpproto:
	ld l, a
	ld a, [wCardGameWon]
	and a, $e0
	add a, $20
	ld [wCardGameWon], a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	jr .l568f_jpproto
.l565c_jpproto:
	ld [hl+], a
	ld b, a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	ld a, b
	and a, $0f
	swap a
	ld l, a
	ld a, b
	and a, $f0
	swap a
	add a, $80
	ld h, a
	ld a, [wCollisionColumn]
	ld c, a
	ld a, b
	sub a, c
	ld b, $00
	ld c, a
	push hl
	ld hl, wTextGlyphTiles_JPProto
	ld d, $10
.l5683_jpproto:
	add hl, bc
	dec d
	jr nz, .l5683_jpproto
	ld b, h
	ld c, l
	pop hl
	ld d, $01
	call CopyTiles
.l568f_jpproto:
	call UpdateSound
	ret
.l5693_jpproto:
	push bc
	push de
	push hl
	call ClearDialogueRows_JP
	pop hl
	pop de
	pop bc
	push hl
	ld hl, wMapRowPointers
.l56a0_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l56b2_jpproto
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l56a0_jpproto
	inc h
	jr .l56a0_jpproto
.l56b2_jpproto:
	cp a, $fe
	jr z, .l56ba_jpproto
	add a, d
	ld [hl+], a
	jr .l56a0_jpproto
.l56ba_jpproto:
	ld [hl+], a
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JPProto
.l56c2_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l56d7_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l56c2_jpproto
.l56d7_jpproto:
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $02
	ld [wTextPrintState_JPProto], a
	ret

; same text format, whole text at once
DrawWholeText_JP:
	ld a, [wTextPrintState_JPProto]
	cp a, $02
	jr z, .l56f4_jpproto
	and a, a
	ret z
	jp ClearTextRows_JP
.l56f4_jpproto:
	push hl
	call ExpandText_JP
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	jp UploadText_JP

; font + character code * 16
GetGlyphAddress_JP:
	push bc
	ld c, a
	swap a
	and a, $0f
	ld b, a
	ld a, c
	swap a
	and a, $f0
	ld c, a
	ld hl, JapaneseFont
	add hl, bc
	pop bc
	ret

; copies one 16-byte glyph
CopyGlyph_JP:
	push bc
	ld b, $04
.l571c_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l571c_jpproto
	pop bc
	ret

; layout bytes to $C600, unique glyph tiles to $D200
ExpandText_JP:
	ld hl, wMapRowPointers
.l5730_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l5741_jpproto
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l5730_jpproto
	inc h
	jr .l5730_jpproto
.l5741_jpproto:
	cp a, $fe
	jr z, .l5749_jpproto
	add a, d
	ld [hl+], a
	jr .l5730_jpproto
.l5749_jpproto:
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JPProto
.l5750_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l5765_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l5750_jpproto
.l5765_jpproto:
	ret

; clears the row buffer at $C600 and uploads it
ClearTextRows_JP:
	push hl
	ld a, $02
	ld [wTextPrintState_JPProto], a
	ld hl, wMapRowPointers
	ld e, $08
	xor a, a
.l5772_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l5772_jpproto
	ld hl, wMapRowPointers
	ld d, $00
	pop bc
	ld e, $04
	jp QueueTileTransfer

; clears $60 bytes of the row buffer at $C660
ClearDialogueRows_JP:
	push hl
	ld hl, wDialogueRows_JPProto
	ld e, $0c
	xor a, a
.l578f_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l578f_jpproto
	ld a, $02
	ld [wTextPrintState_JPProto], a
	ld hl, wDialogueRows_JPProto
	ld d, $00
	pop bc
	ld e, $09
	jp QueueTileTransfer

; queues the glyph tiles for $8df0 and the text rows
UploadText_JP:
	ld a, [wTextPrintState_JPProto]
	cp a, $02
	ret nz
	push bc
	ld hl, wTextGlyphTiles_JPProto
	ld bc, $8df0
	ld d, $00
	ld a, [wParticleType]
	ld e, a
	call QueueTileTransfer
	pop bc
	push af
	ld hl, wMapRowPointers
	ld d, $00
	ld e, $04
	call QueueTileTransfer
	pop bc
	and a, a
	ret nz
	ld a, b
	and a, a
	ret nz
	ld [wTextPrintState_JPProto], a
	ret

; glyph list ($ff), then tile rows ($ff between rows, $fe end); wDEAB = columns added on each new row
DrawTextBlock_JP:
	push bc
.l57d7_jpproto:
	ld a, [hl+]
	cp a, $ff
	jr z, .l57e6_jpproto
	push hl
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	pop hl
	jr .l57d7_jpproto
.l57e6_jpproto:
	pop de
	ld a, [wTemp]
	ld b, a
.l57eb_jpproto:
	ld a, [hl+]
	cp a, $fe
	ret z
	cp a, $ff
	jr z, .l57f7_jpproto
	ld [de], a
	inc de
	jr .l57eb_jpproto
.l57f7_jpproto:
	ld a, e
	and a, $e0
	add a, $20
	jr nc, .l57ff_jpproto
	inc d
.l57ff_jpproto:
	add a, b
	ld e, a
	jr .l57eb_jpproto

; single byte between the code and the first text; no reference found
TextEngineTailByte:
	db $c9

; text: layout, $fe, glyph codes, $ff: クマさんのお店
Name_SheepyShop:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $57, $0a, $2c, $17, $04, $8a
	db $ff

; text: layout, $fe, glyph codes, $ff: リンクリーのかくれが
Name_WrinklyRefuge:
	db $00, $01, $02, $00, $03, $04, $05, $06, $07, $08, $ff, $fe, $5b, $60, $48, $76
	db $17, $05, $07, $28, $2d, $ff

; text: layout, $fe, glyph codes, $ff: 赤いふなつきば
Name_RedWharf:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $8b, $01, $1a, $14, $11, $06, $3a
	db $ff

; text: layout, $fe, glyph codes, $ff: バッザーの湖
Name_SeabedShanty:
	db $00, $01, $02, $03, $04, $05, $ff, $fe, $69, $73, $83, $76, $17, $a1, $ff

; text: layout, $fe, glyph codes, $ff: フォードノックス
Name_FordKnocks:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $56, $72, $76, $68, $55, $73
	db "HM", $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル
Name_TotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $03, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a
	db $44, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ
Name_KocoChannel:
	db $00, $00, $01, $02, $03, $04, $ff, $fe, $4a, $17, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: 命がけのリフト
Name_LiftshaftLottery:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $90, $2d, $08, $17, $5b, $56, $53
	db $ff

; text: layout, $fe, glyph codes, $ff: みさきのばんにん@バーボス
Name_BarbosBastion:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1e
	db $0a, $06, $17, $3a, $2c, $15, $2c, $cf, $69, $76, $6c, $4d, $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森
Name_CoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $fe, $4b, $60, $63, $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: ミンキーのいたずら
Name_MinkyMischief:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $58, $60, $47, $76, $17
	db $01, $0f, $34, $25, $ff

; text: layout, $fe, glyph codes, $ff: クラスプロープ
Name_JettyJitters:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $5a, $4d, $6d, $5e, $76, $6d
	db $ff

; text: layout, $fe, glyph codes, $ff: とめられない@とまらない
Name_BlackIceBlitz:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $13, $20
	db $25, $28, $14, $01, $cf, $13, $1d, $25, $14, $01, $ff

; text: layout, $fe, glyph codes, $ff: かわべの大あばれ
Name_RiverbankRiot:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $05, $2a, $3d, $17, $93, $00
	db $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや
Name_MillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $4d, $4a
	db $76, $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $ff

; text: layout, $fe, glyph codes, $ff: ゆきのかいじん@ブリーク
Name_BleakMagic:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $23, $06
	db $17, $05, $01, $33, $2c, $cf, $6b, $5b, $76, $48, $ff

; text: layout, $fe, glyph codes, $ff: タルでたきのぼり
Name_RocketeerRally:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $38, $0f, $06, $17
	db $3e, $26, $ff

; text: layout, $fe, glyph codes, $ff: クラクラがけっぷち
Name_VertigoVerge:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5a, $48, $5a, $2d
	db $08, $3f, $cd, $10, $ff

; text: layout, $fe, glyph codes, $ff: ゆきやまのおとし穴
Name_PolarPitfalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $23, $06, $22, $1d, $17
	db $04, $13, $0b, $94, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ
Name_SurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $06, $07, $ff, $fe, $19, $42, $02, $20
	db $2c, $17, $68, $47, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ
Name_TundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a
	db $ff

; text: layout, $fe, glyph codes, $ff: レッドウッドで大あばれ
Name_RedwoodRampage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $5d, $73, $68
	db $45, $73, $68, $38, $93, $00, $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: どくグモ@アリック
Name_ArichAttack:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $39, $07, $61, $ce, $cf
	db "C[sH", $ff

; text: layout, $fe, glyph codes, $ff: きけんなジャングル
Name_JungleJeopardy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $06, $08, $2c, $14, $64
	db $74, $60, $61, $5c, $ff

; text: layout, $fe, glyph codes, $ff: 足元にきをつけろ
Name_FootlooseFalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $95, $96, $15, $06, $2b, $11
	db $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ
Name_DeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $fe, $a1, $17, $20, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン
Name_KarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $56
	db $70, $44, $43, $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $ff

; text: layout, $fe, glyph codes, $ff: 木のぼり大さくせん
Name_SimianShimmy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $b2, $17, $3e, $26, $93
	db $0a, $07, $0d, $2c, $ff

; text: layout, $fe, glyph codes, $ff: 雨のロッククライミング
Name_RockfaceChase:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $99, $17, $5e
	db "sHHZDX`a", $ff

; text: layout, $fe, glyph codes, $ff: ふくしゅうのマシン@カオス
Name_KrazyKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1a
	db $07, $0b, $41, $02, $17, $57, $4c, $60, $cf, $46, $bd, $4d, $ff

; text: layout, $fe, glyph codes, $ff: とこなつのタイトロープ
Name_TropicalTightropes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $13, $09, $14
	db $11, $17, $4f, $44, $53, $5e, $76, $6d, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ
Name_ClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $48, $5b
	db $56, $53, $73, $6d, $cf, $48, $5b, $4f, $76, $65, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ
Name_RicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $14, $2d, $28, $15, $ba
	db $2b, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: タルタルパニック
Name_BazukaBombard:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $4f, $5c, $cc, $d0
	db $73, $48, $ff

; text: layout, $fe, glyph codes, $ff: ブリキ山のちかすいろ
Name_UglyDucting:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $6b, $5b, $47, $9a
	db $17, $10, $05, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: おばけタルのどうくつ
Name_StalagmiteFrights:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $04, $3a, $08, $4f
	db $5c, $17, $39, $02, $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: たいけつ!!クルール
Name_KRoolDuel:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $0f, $01, $08, $11
	db $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター
Name_WhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $66, $48, $53, $4a, $76, $4d
	db $4f, $76, $ff

; text: layout, $fe, glyph codes, $ff: クチャカのぎゃくしゅう
Name_KuchukaKarnage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $48, $50, $74
	db $46, $17, $2e, $40, $07, $0b, $41, $02, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう
Name_HauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $ff

; text: layout, $fe, glyph codes, $ff: エリーといっしょ
Name_RainforestRumble:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $d1, $5b, $76, $13, $01, $3f
	db $0b, $42, $ff

; text: layout, $fe, glyph codes, $ff: タルストリート
Name_BarrelBoulevard:
	db $00, $01, $02, $03, $04, $05, $03, $ff, $fe, $4f, $5c, $4d, $53, $5b, $76, $ff

; text: layout, $fe, glyph codes, $ff: ぶきみなどうくつ
Name_GhoulishGrotto:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $3c, $06, $1e, $14, $39, $02
	db $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: さいごのたいけつ!!クルール
Name_KRoolsLastStand:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $fe
	db $0a, $01, $31, $17, $0f, $01, $08, $11, $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: コットントップみさき
Name_CapeCodswallop:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $4a, $73, $53, $60
	db $53, $73, $6d, $1e, $0a, $06, $ff

; text: layout, $fe, glyph codes, $ff: クレミス大へいげん
Name_PrimatePlains:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5d, $58, $4d, $93
	db $1b, $01, $30, $2c, $ff

; text: layout, $fe, glyph codes, $ff: クレムウッドの森
Name_BlackforestPlateau:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $48, $5d, $59, $45, $73, $68
	db $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: オランガタンガ湖
Name_GreatApeLakes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $bd, $5a, $60, $ca, $4f, $60
	db $ca, $a1, $ff

; text: layout, $fe, glyph codes, $ff: ブリキのけいこく
Name_TinCanValley:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $6b, $5b, $47, $17, $08, $01
	db $09, $07, $ff

; text: layout, $fe, glyph codes, $ff: ロストワールド
Name_TheLostWorld:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5e, $4d, $53, $5f, $76, $5c, $68
	db $ff

; text: layout, $fe, glyph codes, $ff: うわーっ!きみのポケット / ふくらんでるな / トランプする?
TextPlayCards:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $ff, $fe, $02, $2a
	db $76, $3f, $81, $06, $1e, $17, $6f, $49, $73, $53, $1a, $07, $25, $2c, $38, $27
	db $14, $53, $5a, $60, $6d, $0c, $27, $82, $ff

; text: layout, $fe, glyph codes, $ff: さいふのひもが / かたいやつだな / べつにかまわないけどさ
TextKeepingTightGrip:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $0a, $01, $1a
	db $17, $19, $21, $2d, $05, $0f, $01, $22, $11, $37, $14, $3d, $11, $15, $05, $1d
	db $2a, $14, $01, $08, $39, $0a, $ff

; text: layout, $fe, glyph codes, $ff: ああ、ざんねん / またチャレンジしてね!
TextCardsLost:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $fe, $00, $00, $84, $32, $2c, $16, $2c, $1d, $0f, $50, $74
	db $5d, $60, $64, $0b, $12, $16, $81, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚で@また / プレーできるよ / ぼくだって生活かかっているんだよ!
TextPlayAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $ff, $fe, $4a, $44, $60, $c5, $ab, $38, $cf, $1d, $0f, $6d, $5d
	db $76, $38, $06, $27, $24, $3e, $07, $37, $3f, $12, $9f, $a0, $05, $05, $3f, $12
	db $01, $27, $2c, $37, $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: なかなかうまいじゃないか / さて、きみのために何を / あつめてあげられるかな
TextCardsWon:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $ff, $fe, $14, $05, $14, $05, $02, $1d, $01, $33, $40, $14
	db $01, $05, $0a, $12, $84, $06, $1e, $17, $0f, $20, $15, $bb, $2b, $00, $11, $20
	db $12, $00, $30, $25, $28, $27, $05, $14, $ff

; text: layout, $fe, glyph codes, $ff: たったの@@秒で / できたようだな!
TextCardsTime:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $fe, $0f, $3f, $0f, $17, $cf, $cf, $bc, $38, $38, $06, $0f, $24, $02
	db $37, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: そんなにはやくできたのを / みたことがない!
TextCardsRecord:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $0e, $2c, $14, $15, $18, $22, $07, $38, $06
	db $0f, $17, $2b, $1e, $0f, $09, $13, $2d, $14, $01, $81, $ff

; text: layout, $fe, glyph codes, $ff: きろくをやぶったようだな / タイトルで@上上下左右と / 入力しよう
TextCheatCode:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $ff, $18, $19, $1a, $1b, $1c, $ff
	db $fe, $06, $29, $07, $2b, $22, $3c, $3f, $0f, $24, $02, $37, $14, $4f, $44, $53
	db $5c, $38, $cf, $85, $85, $86, $87, $88, $13, $be, $bf, $0b, $24, $02, $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル / 左に行って / ジャンプするんだ
HintTotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $11, $12, $13, $14, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a, $44
	db $5c, $87, $15, $89, $3f, $12, $64, $74, $60, $6d, $0c, $27, $2c, $37, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ / スクイッターをみつけて / 左に向かえ
HintKocoChannel:
	db $00, $01, $02, $03, $04, $05, $ff, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $11, $12, $13, $14, $15, $ff, $fe, $4a, $4a, $17, $0c, $01, $29
	db $4d, $48, $44, $73, $4f, $76, $2b, $1e, $11, $08, $12, $87, $15, $a3, $05, $03
	db $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森 / Oの文字の下を / 行け
HintCoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d
	db $ff, $fe, $4b, $60, $63, $17, $9b, $7d, $17, $a4, $a5, $17, $86, $2b, $89, $08
	db $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや / コインからはなれて / 右に行け
HintMillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $ff, $fe, $4d, $4a, $76
	db $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $4a, $44, $60, $05, $25, $18, $14
	db $28, $12, $88, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ / スタートから / 左に行け
HintTundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a, $4d, $4f, $76, $53
	db $05, $25, $87, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ / KOをかくまえに / おちろ
HintSurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $ff, $fe, $19, $42, $02, $20, $2c, $17, $68
	db $47, $68, $47, $7c, $7d, $2b, $05, $07, $1d, $03, $15, $04, $10, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ / Oの文字のところを / 右にまがれ
HintDeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $ff, $fe, $a1, $17, $20, $01, $29, $7d, $17, $a4, $a5
	db $17, $13, $09, $29, $2b, $88, $15, $1d, $2d, $28, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン / これはちょっと / むずかしいよ
HintKarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $14, $15, $16, $17, $18, $19, $ff, $fe, $56, $70
	db $44, $43, $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $09, $28, $18, $10, $42
	db $3f, $13, $1f, $34, $05, $0b, $01, $24, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ / ほしがみえるまえに / ころべ
HintRicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $ff, $fe, $14, $2d, $28, $15, $ba, $2b, $11
	db $08, $29, $1c, $0b, $2d, $1e, $03, $27, $1d, $03, $15, $09, $29, $3d, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ / Gをみつけて / 左に向かえ
HintClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $ff, $fe, $48, $5b, $56, $53, $73
	db $6d, $cf, $48, $5b, $4f, $76, $65, $7a, $2b, $1e, $11, $08, $12, $87, $15, $a3
	db $05, $03, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター / さいしょに目にするものの / もっと先にむかえ
HintWhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $14, $15, $16, $17, $18, $19, $1a, $1b, $ff, $fe
	db $66, $48, $53, $4a, $76, $4d, $4f, $76, $0a, $01, $0b, $42, $15, $a6, $15, $0c
	db $27, $21, $17, $17, $21, $3f, $13, $a7, $15, $1f, $05, $03, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう / クルーシャのあたまの / 上をみろ
HintHauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $48, $5c, $76, $4c
	db $74, $17, $00, $0f, $1d, $17, $85, $2b, $1e, $29, $ff

; text: layout, $fe, glyph codes, $ff: あく友コングたちじゃないか! / 何だい、いったい!
TextBearGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $fe, $00, $07, $a8, $4a, $60, $61
	db $0f, $10, $33, $40, $14, $01, $05, $81, $bb, $37, $01, $84, $01, $3f, $0f, $01
	db $81, $ff

; text: layout, $fe, glyph codes, $ff: ずいぶんといえから / とおくに来たもんだな / どうしたんだい?
TextBearGreeting2:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $34
	db $01, $3c, $2c, $13, $01, $03, $05, $25, $13, $04, $07, $15, $b5, $0f, $21, $2c
	db $37, $14, $39, $02, $0b, $0f, $2c, $37, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: 役に立つじょうほうがあるんだけど / どうだい、コイン2枚 / つかう気はあるかい?
TextSellHint:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e, $0f
	db $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $ff, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $22, $23, $ff, $fe, $a9, $15, $aa, $11, $33, $42, $02, $1c
	db $02, $2d, $00, $27, $2c, $37, $08, $39, $39, $02, $37, $01, $84, $4a, $44, $60
	db $c2, $ab, $11, $05, $02, $ba, $18, $00, $27, $05, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚でしんテレポートの / テストドライブができるよ
TextSellTeleport:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $ff, $fe, $4a, $44, $60
	db $c5, $ab, $38, $0b, $2c, $52, $5d, $6f, $76, $53, $17, $52, $4d, $53, $68, $5a
	db $44, $6b, $2d, $38, $06, $27, $24, $ff

; text: layout, $fe, glyph codes, $ff: よっしゃ!さあのった! / けぶかいアトムにさようならしな!
TextTeleportGo:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $24, $3f
	db $0b, $40, $81, $0a, $00, $17, $3f, $0f, $81, $08, $3c, $05, $01, $43, $53, $59
	db $15, $0a, $24, $02, $14, $25, $0b, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: ごめん、コングたち / こいつうごかなくなっちゃった / あとでトライして
TextTeleportBroken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $31, $20, $2c, $84, $4a, $60, $61, $0f, $10, $09, $01, $11, $02
	db $31, $05, $14, $07, $14, $3f, $10, $40, $3f, $0f, $00, $13, $38, $53, $5a, $44
	db $0b, $12, $ff

; text: layout, $fe, glyph codes, $ff: ボーナスコインを@@こ / みせてくれ!
TextNeedBonusCoins:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $fe, $6c, $76, $54, $4d, $4a, $44, $60, $2b, $cf, $cf, $09, $1e
	db $0d, $12, $07, $28, $81, $ff

; text: layout, $fe, glyph codes, $ff: @@?はい@@@@@@@いいえ
TextMenuYesNo:
	db $ff, $00, $00, $01, $02, $03, $04, $00, $00, $00, $00, $00, $00, $05, $06, $07
	db $ff, $fe, $cf, $d3, $18, $01, $cf, $01, $01, $03, $ff

; text: layout, $fe, glyph codes, $ff: およよ@ぎんこうにあったお金 / 全部つかっちゃったのか
TextNoCredit:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $04, $24, $24, $cf
	db $2e, $2c, $09, $02, $15, $00, $3f, $0f, $04, $af, $ad, $ae, $11, $05, $3f, $10
	db $40, $3f, $0f, $17, $05, $ff

; text: layout, $fe, glyph codes, $ff: ここをとおりかかったら、 / またよっていきな
TextPopInAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $09, $09, $2b, $13, $04, $26, $05, $05, $3f
	db $0f, $25, $84, $1d, $0f, $24, $3f, $12, $01, $06, $14, $ff

; text: layout, $fe, glyph codes, $ff: しんじられん! / やっかいなコングたちに / またやられちまった
TextKRoolBeaten:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $0b
	db $2c, $33, $25, $28, $2c, $81, $22, $3f, $05, $01, $14, $4a, $60, $61, $0f, $10
	db $15, $1d, $0f, $22, $25, $28, $10, $1d, $3f, $0f, $ff

; text: layout, $fe, glyph codes, $ff: この時計をもってきな / でもおれのタイムにはかてないけどね
TextKRoolWatches:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $09, $17
	db $b6, $b7, $2b, $21, $3f, $12, $06, $14, $38, $21, $04, $28, $17, $4f, $44, $59
	db $15, $18, $05, $12, $14, $01, $08, $39, $16, $ff

; text: layout, $fe, glyph codes, $ff: @@?セーブ@@@@@@やめる
TextMenuSaveLeave:
	db $ff, $00, $00, $07, $01, $02, $03, $08, $00, $00, $00, $00, $00, $04, $05, $06
	db $ff, $fe, $cf, $4e, $76, $6b, $22, $20, $27, $d3, $cf, $ff

; text: layout, $fe, glyph codes, $ff: ドンキーじゃないかい? / あれファンキーかな? / いや、ディディーよ!
TextWrinklyGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $68, $60, $47, $76, $33, $40, $14, $01, $05, $01, $82, $00, $28
	db $56, $70, $60, $47, $76, $05, $14, $82, $01, $22, $84, $67, $71, $67, $71, $76
	db $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: あのクレムリンのやつらから / 目をはなさないほうがいいわよ
TextWrinklySaved:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $00, $17
	db $48, $5d, $59, $5b, $60, $17, $22, $11, $25, $05, $25, $a6, $2b, $18, $14, $0a
	db $14, $01, $1c, $02, $2d, $01, $01, $2a, $24, $ff

; text block: glyph codes, $ff, tile rows, $fe: たったそれだけのコインでロストワールドに行けるとおもっているんだろ?はっ!大きなまちがいさかんがえなおしたらどうだいとろいやつだな
TextLostWorldGate1:
	db $0f, $3f, $0f, $0e, $28, $37, $08, $17, $4a, $44, $60, $38, $5e, $4d, $53, $5f
	db $76, $5c, $68, $15, $89, $08, $27, $13, $04, $21, $3f, $12, $01, $27, $2c, $37
	db $29, $82, $18, $3f, $81, $93, $06, $14, $1d, $10, $2d, $01, $0a, $05, $2c, $2d
	db $03, $14, $04, $0b, $0f, $25, $39, $02, $37, $01, $13, $29, $01, $22, $11, $37
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $92, $93, $ff, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $9e, $9f, $a0, $a1, $ff, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ff, $ad, $ae, $af, $b0, $b1, $b2, $b3, $b4, $b5, $b6, $b7, $b8, $b9, $ff
	db $ba, $bb, $bc, $bd, $be, $bf, $c0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: じょうできだ@みくびっていたようだなロストワールドへよく来たつかまえられるもんなら、つかまえてみな
TextLostWorldGate2:
	db $33, $42, $02, $38, $06, $37, $cf, $1e, $07, $3b, $3f, $12, $01, $0f, $24, $02
	db $37, $14, $5e, $4d, $53, $5f, $76, $5c, $68, $1b, $24, $07, $b5, $0f, $11, $05
	db $1d, $03, $25, $28, $27, $21, $2c, $14, $25, $84, $11, $05, $1d, $03, $12, $1e
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $ff, $92, $93, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $ff, $9e, $9f, $a0, $a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ad, $ae, $af, $b0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計を6こみつけて、おれとしょうぶしな
TextLostWorldGate3:
	db $b6, $b7, $2b, $c6, $09, $1e, $11, $08, $12, $84, $04, $28, $13, $0b, $42, $02
	db $3c, $0b, $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $ff, $8a
	db $8b, $8c, $8d, $8e, $8f, $90, $91, $92, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計を6こみつけたのだなじゅうぶんつよいとおもうなら、かかってこい
TextLostWorldGate4:
	db $b6, $b7, $2b, $c6, $09, $1e, $11, $08, $0f, $17, $37, $14, $33, $41, $02, $3c
	db $2c, $11, $24, $01, $13, $04, $21, $02, $14, $25, $84, $05, $05, $3f, $12, $09
	db $01, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $ff, $8c
	db $8d, $8e, $8f, $90, $91, $92, $93, $94, $95, $96, $97, $98, $99, $9a, $ff, $9b
	db $9c, $9d, $9e, $9f, $a0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: おめでとう、ゲームしゅうりょう
TextTimeAttackComplete:
	db $04, $20, $38, $13, $02, $84, $62, $76, $59, $0b, $41, $02, $26, $42, $02, $ff
	db $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6a, $6b, $6c, $6d, $6e, $ff
	db $fe

; text block: glyph codes, $ff, tile rows, $fe: はとばこやゆきやま川サンゴ木がけこうばたきほら穴ジャングルちかどうゲームにもどるさいごのタイム
TextTimeAttackCourses:
	db $18, $13, $3a, $09, $22, $23, $06, $22, $1d, $92, $4b, $60, $63, $b2, $2d, $08
	db $09, $02, $3a, $0f, $06, $1c, $25, $94, $64, $74, $60, $61, $5c, $10, $05, $39
	db $02, $62, $76, $59, $15, $21, $39, $27, $0a, $01, $31, $17, $4f, $44, $59, $ff
	db $30, $31, $32, $ff, $33, $34, $ff, $35, $36, $37, $38, $ff, $39, $ff, $3a, $3b
	db $3c, $ff, $3d, $ff, $3e, $3f, $ff, $40, $41, $42, $ff, $43, $44, $ff, $45, $46
	db $47, $ff
	db "HIJKL", $ff
	db "MNOP", $ff
	db "QRSTUVW", $ff
	db $fe

; text: layout, $fe, glyph codes, $ff: わるいやつらをやっつけろ
TextBashTheBaddies:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $2a, $27
	db $01, $22, $11, $25, $2b, $22, $3f, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: ほしをあつめよう!
TextCollectTheStars:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $1c, $0b, $2b, $00, $11
	db $20, $24, $02, $81, $ff

; text: layout, $fe, glyph codes, $ff: コインをさがせ!!
TextFindTheToken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $4a, $44, $60, $2b, $0a
	db $2d, $0d, $81, $81, $ff

; text block for the delete-game prompt (glyph codes, tile rows)
TextEraseGamePrompt:
	db $cf, $62, $76, $59, $2b, $08, $0c, $4d, $4f, $76, $53, $2b, $b3, $0b, $12, $08
	db $3f, $12, $01, $ff, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b
	db $0c, $0d, $0e, $0f, $10, $11, $12, $ff, $fe

; glyphs $00-$7e to $9010, $7f and up to $8800, blank tile at $9000
LoadKanaFont_JP:
	ld hl, JapaneseFont_From7f
	ld de, $8800
	ld bc, $00fe
.l65a8_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65a8_jpproto
	ld de, $9000
	ld b, $10
	xor a, a
.l65c9_jpproto:
	ld [de], a
	inc de
	dec b
	jr nz, .l65c9_jpproto
	ld hl, JapaneseFont
	ld b, $fe
.l65d3_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65d3_jpproto
	ret

; unused, leftover bytes
Bank1fFontAlign:
	leftover $0011

; 212 uncompressed 2bpp tiles: kana, letters, kanji, digits; code = tile index
JapaneseFont:
	asset "JapaneseFont"

; the same font from tile $7f on, loaded to $8800
JapaneseFont_From7f:
	asset "JapaneseFont_From7f"

; unused, leftover bytes
Bank1fPadding:
	leftover $0cc0
ELIF _JP

; zero fill
Bank1fTextAlign:
	ds 224, $00

; bc=text, d=first tile, hl=VRAM: expands the text on the first call, then uploads one character per call; wC5C0 = state
TypeTextChar_JP:
	ld a, [wParticleSpawnX]
	and a, a
	jr z, .l560b_jpproto
	dec a
	ld [wParticleSpawnX], a
	ret
.l560b_jpproto:
	ld a, [wTextPrintState_JP]
	cp a, $01
	jp z, .l5693_jpproto
	and a, a
	ret z
	ld b, $90
	call WaitForScanline
	ld hl, wParticleRise
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, wTimeAttackAllBeaten
	ld a, [wCardGameWon]
	inc a
	ld [wCardGameWon], a
	add a, e
	jr nc, .l562e_jpproto
	inc d
.l562e_jpproto:
	ld e, a
	ld a, [de]
	cp a, $fe
	jr nz, .l563a_jpproto
	xor a, a
	ld [wTextPrintState_JP], a
	jr .l568f_jpproto
.l563a_jpproto:
	cp a, $ff
	jr nz, .l565c_jpproto
	ld a, l
	and a, $e0
	add a, $20
	and a, a
	jr nz, .l5647_jpproto
	inc h
.l5647_jpproto:
	ld l, a
	ld a, [wCardGameWon]
	and a, $e0
	add a, $20
	ld [wCardGameWon], a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	jr .l568f_jpproto
.l565c_jpproto:
	ld [hl+], a
	ld b, a
	ld de, wParticleRise
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	ld a, b
	and a, $0f
	swap a
	ld l, a
	ld a, b
	and a, $f0
	swap a
	add a, $80
	ld h, a
	ld a, [wCollisionColumn]
	ld c, a
	ld a, b
	sub a, c
	ld b, $00
	ld c, a
	push hl
	ld hl, wTextGlyphTiles_JP
	ld d, $10
.l5683_jpproto:
	add hl, bc
	dec d
	jr nz, .l5683_jpproto
	ld b, h
	ld c, l
	pop hl
	ld d, $01
	call CopyTiles
.l568f_jpproto:
	call UpdateSound
	ret
.l5693_jpproto:
	push bc
	push de
	push hl
	call ClearDialogueRows_JP
	pop hl
	pop de
	pop bc
	push hl
	ld hl, wMapRowPointers
.l56a0_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l56b2_jpproto
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l56a0_jpproto
	inc h
	jr .l56a0_jpproto
.l56b2_jpproto:
	cp a, $fe
	jr z, .l56ba_jpproto
	add a, d
	ld [hl+], a
	jr .l56a0_jpproto
.l56ba_jpproto:
	ld [hl+], a
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JP
.l56c2_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l56d7_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l56c2_jpproto
.l56d7_jpproto:
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	ld a, $02
	ld [wTextPrintState_JP], a
	ret

; same text format, whole text at once
DrawWholeText_JP:
	ld a, [wTextPrintState_JP]
	cp a, $02
	jr z, .l56f4_jpproto
	and a, a
	ret z
	jp ClearTextRows_JP
.l56f4_jpproto:
	push hl
	call ExpandText_JP
	xor a, a
	ld [wCardGameWon], a
	ld hl, wParticleRise
	pop bc
	ld [hl], b
	inc hl
	ld [hl], c
	jp UploadText_JP

; font + character code * 16
GetGlyphAddress_JP:
	push bc
	ld c, a
	swap a
	and a, $0f
	ld b, a
	ld a, c
	swap a
	and a, $f0
	ld c, a
	ld hl, JapaneseFont
	add hl, bc
	pop bc
	ret

; copies one 16-byte glyph
CopyGlyph_JP:
	push bc
	ld b, $04
.l571c_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l571c_jpproto
	pop bc
	ret

; layout bytes to $C600, unique glyph tiles to $D200
ExpandText_JP:
	ld hl, wMapRowPointers
.l5730_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr nz, .l5741_jpproto
	ld a, l
	and a, $e0
	add a, $20
	ld l, a
	jr nc, .l5730_jpproto
	inc h
	jr .l5730_jpproto
.l5741_jpproto:
	cp a, $fe
	jr z, .l5749_jpproto
	add a, d
	ld [hl+], a
	jr .l5730_jpproto
.l5749_jpproto:
	xor a, a
	ld [wParticleType], a
	ld de, wTextGlyphTiles_JP
.l5750_jpproto:
	ld a, [bc]
	inc bc
	cp a, $ff
	jr z, .l5765_jpproto
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	ld a, [wParticleType]
	inc a
	ld [wParticleType], a
	jr .l5750_jpproto
.l5765_jpproto:
	ret

; clears the row buffer at $C600 and uploads it
ClearTextRows_JP:
	push hl
	ld a, $02
	ld [wTextPrintState_JP], a
	ld hl, wMapRowPointers
	ld e, $08
	xor a, a
.l5772_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l5772_jpproto
	ld hl, wMapRowPointers
	ld d, $00
	pop bc
	ld e, $04
	jp QueueTileTransfer

; clears $60 bytes of the row buffer at $C660
ClearDialogueRows_JP:
	push hl
	ld hl, wDialogueRows_JP
	ld e, $0c
	xor a, a
.l578f_jpproto:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l578f_jpproto
	ld a, $02
	ld [wTextPrintState_JP], a
	ld hl, wDialogueRows_JP
	ld d, $00
	pop bc
	ld e, $09
	jp QueueTileTransfer

; queues the glyph tiles for $8df0 and the text rows
UploadText_JP:
	ld a, [wTextPrintState_JP]
	cp a, $02
	ret nz
	push bc
	ld hl, wTextGlyphTiles_JP
	ld bc, $8df0
	ld d, $00
	ld a, [wParticleType]
	ld e, a
	call QueueTileTransfer
	pop bc
	push af
	ld hl, wMapRowPointers
	ld d, $00
	ld e, $04
	call QueueTileTransfer
	pop bc
	and a, a
	ret nz
	ld a, b
	and a, a
	ret nz
	ld [wTextPrintState_JP], a
	ret

; glyph list ($ff), then tile rows ($ff between rows, $fe end); wDEAB = columns added on each new row
DrawTextBlock_JP:
	push bc
.l57d7_jpproto:
	ld a, [hl+]
	cp a, $ff
	jr z, .l57e6_jpproto
	push hl
	call GetGlyphAddress_JP
	call CopyGlyph_JP
	pop hl
	jr .l57d7_jpproto
.l57e6_jpproto:
	pop de
	ld a, [wTemp]
	ld b, a
.l57eb_jpproto:
	ld a, [hl+]
	cp a, $fe
	ret z
	cp a, $ff
	jr z, .l57f7_jpproto
	ld [de], a
	inc de
	jr .l57eb_jpproto
.l57f7_jpproto:
	ld a, e
	and a, $e0
	add a, $20
	jr nc, .l57ff_jpproto
	inc d
.l57ff_jpproto:
	add a, b
	ld e, a
	jr .l57eb_jpproto

; single byte between the code and the first text; no reference found
TextEngineTailByte:
	db $c9

; text: layout, $fe, glyph codes, $ff: クマさんのお店
Name_SheepyShop:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $57, $0a, $2c, $17, $04, $8a
	db $ff

; text: layout, $fe, glyph codes, $ff: リンクリーのかくれが
Name_WrinklyRefuge:
	db $00, $01, $02, $00, $03, $04, $05, $06, $07, $08, $ff, $fe, $5b, $60, $48, $76
	db $17, $05, $07, $28, $2d, $ff

; text: layout, $fe, glyph codes, $ff: 赤いふなつきば
Name_RedWharf:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $8b, $01, $1a, $14, $11, $06, $3a
	db $ff

; text: layout, $fe, glyph codes, $ff: バッザーの湖
Name_SeabedShanty:
	db $00, $01, $02, $03, $04, $05, $ff, $fe, $69, $73, $83, $76, $17, $a1, $ff

; text: layout, $fe, glyph codes, $ff: フォードノックス
Name_FordKnocks:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $56, $72, $76, $68, $55, $73
	db "HM", $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル
Name_TotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $03, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a
	db $44, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ
Name_KocoChannel:
	db $00, $00, $01, $02, $03, $04, $ff, $fe, $4a, $17, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: 命がけのリフト
Name_LiftshaftLottery:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $90, $2d, $08, $17, $5b, $56, $53
	db $ff

; text: layout, $fe, glyph codes, $ff: みさきのばんにん@バーボス
Name_BarbosBastion:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1e
	db $0a, $06, $17, $3a, $2c, $15, $2c, $cf, $69, $76, $6c, $4d, $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森
Name_CoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $fe, $4b, $60, $63, $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: ミンキーのいたずら
Name_MinkyMischief:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $58, $60, $47, $76, $17
	db $01, $0f, $34, $25, $ff

; text: layout, $fe, glyph codes, $ff: クラスプロープ
Name_JettyJitters:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $48, $5a, $4d, $6d, $5e, $76, $6d
	db $ff

; text: layout, $fe, glyph codes, $ff: とめられない@とまらない
Name_BlackIceBlitz:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $13, $20
	db $25, $28, $14, $01, $cf, $13, $1d, $25, $14, $01, $ff

; text: layout, $fe, glyph codes, $ff: かわべの大あばれ
Name_RiverbankRiot:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $05, $2a, $3d, $17, $93, $00
	db $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや
Name_MillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $4d, $4a
	db $76, $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $ff

; text: layout, $fe, glyph codes, $ff: ゆきのかいじん@ブリーク
Name_BleakMagic:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $23, $06
	db $17, $05, $01, $33, $2c, $cf, $6b, $5b, $76, $48, $ff

; text: layout, $fe, glyph codes, $ff: タルでたきのぼり
Name_RocketeerRally:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $38, $0f, $06, $17
	db $3e, $26, $ff

; text: layout, $fe, glyph codes, $ff: クラクラがけっぷち
Name_VertigoVerge:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5a, $48, $5a, $2d
	db $08, $3f, $cd, $10, $ff

; text: layout, $fe, glyph codes, $ff: ゆきやまのおとし穴
Name_PolarPitfalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $23, $06, $22, $1d, $17
	db $04, $13, $0b, $94, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ
Name_SurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $06, $07, $ff, $fe, $19, $42, $02, $20
	db $2c, $17, $68, $47, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ
Name_TundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a
	db $ff

; text: layout, $fe, glyph codes, $ff: レッドウッドで大あばれ
Name_RedwoodRampage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $5d, $73, $68
	db $45, $73, $68, $38, $93, $00, $3a, $28, $ff

; text: layout, $fe, glyph codes, $ff: どくグモ@アリック
Name_ArichAttack:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $39, $07, $61, $ce, $cf
	db "C[sH", $ff

; text: layout, $fe, glyph codes, $ff: きけんなジャングル
Name_JungleJeopardy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $06, $08, $2c, $14, $64
	db $74, $60, $61, $5c, $ff

; text: layout, $fe, glyph codes, $ff: 足元に気をつけろ
Name_FootlooseFalls:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $95, $96, $15, $ba, $2b, $11
	db $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ
Name_DeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $fe, $a1, $17, $20, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン
Name_KarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $56
	db $70, $44, $43, $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $ff

; text: layout, $fe, glyph codes, $ff: 木のぼり大さくせん
Name_SimianShimmy:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $b2, $17, $3e, $26, $93
	db $0a, $07, $0d, $2c, $ff

; text: layout, $fe, glyph codes, $ff: 雨のロッククライミング
Name_RockfaceChase:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $99, $17, $5e
	db "sHHZDX`a", $ff

; text: layout, $fe, glyph codes, $ff: ふくしゅうのマシン@カオス
Name_KrazyKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $1a
	db $07, $0b, $41, $02, $17, $57, $4c, $60, $cf, $46, $bd, $4d, $ff

; text: layout, $fe, glyph codes, $ff: とこなつのタイトロープ
Name_TropicalTightropes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $13, $09, $14
	db $11, $17, $4f, $44, $53, $5e, $76, $6d, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ
Name_ClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $48, $5b
	db $56, $53, $73, $6d, $cf, $48, $5b, $4f, $76, $65, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ
Name_RicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $14, $2d, $28, $15, $ba
	db $2b, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: タルタルパニック
Name_BazukaBombard:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $4f, $5c, $4f, $5c, $cc, $d0
	db $73, $48, $ff

; text: layout, $fe, glyph codes, $ff: ブリキ山のちかすいろ
Name_UglyDucting:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $6b, $5b, $47, $9a
	db $17, $10, $05, $0c, $01, $29, $ff

; text: layout, $fe, glyph codes, $ff: おばけタルのどうくつ
Name_StalagmiteFrights:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $04, $3a, $08, $4f
	db $5c, $17, $39, $02, $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: たいけつ!!クルール
Name_KRoolDuel:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $0f, $01, $08, $11
	db $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター
Name_WhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $66, $48, $53, $4a, $76, $4d
	db $4f, $76, $ff

; text: layout, $fe, glyph codes, $ff: クチャカのぎゃくしゅう
Name_KuchukaKarnage:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $fe, $48, $50, $74
	db $46, $17, $2e, $40, $07, $0b, $41, $02, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう
Name_HauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $ff

; text: layout, $fe, glyph codes, $ff: エリーといっしょ
Name_RainforestRumble:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $d1, $5b, $76, $13, $01, $3f
	db $0b, $42, $ff

; text: layout, $fe, glyph codes, $ff: タルストリート
Name_BarrelBoulevard:
	db $00, $01, $02, $03, $04, $05, $03, $ff, $fe, $4f, $5c, $4d, $53, $5b, $76, $ff

; text: layout, $fe, glyph codes, $ff: ぶきみなどうくつ
Name_GhoulishGrotto:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $3c, $06, $1e, $14, $39, $02
	db $07, $11, $ff

; text: layout, $fe, glyph codes, $ff: さいごのたいけつ!!クルール
Name_KRoolsLastStand:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $fe
	db $0a, $01, $31, $17, $0f, $01, $08, $11, $81, $81, $48, $5c, $76, $5c, $ff

; text: layout, $fe, glyph codes, $ff: コットントップみさき
Name_CapeCodswallop:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $fe, $4a, $73, $53, $60
	db $53, $73, $6d, $1e, $0a, $06, $ff

; text: layout, $fe, glyph codes, $ff: クレミス大へいげん
Name_PrimatePlains:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $48, $5d, $58, $4d, $93
	db $1b, $01, $30, $2c, $ff

; text: layout, $fe, glyph codes, $ff: クレムウッドの森
Name_BlackforestPlateau:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $48, $5d, $59, $45, $73, $68
	db $17, $9b, $ff

; text: layout, $fe, glyph codes, $ff: オランガタンガ湖
Name_GreatApeLakes:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $bd, $5a, $60, $ca, $4f, $60
	db $ca, $a1, $ff

; text: layout, $fe, glyph codes, $ff: ブリキのけいこく
Name_TinCanValley:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $fe, $6b, $5b, $47, $17, $08, $01
	db $09, $07, $ff

; text: layout, $fe, glyph codes, $ff: ロストワールド
Name_TheLostWorld:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $fe, $5e, $4d, $53, $5f, $76, $5c, $68
	db $ff

; text: layout, $fe, glyph codes, $ff: うわーっ!きみのポケット / ふくらんでるな / トランプする?
TextPlayCards:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $ff, $fe, $02, $2a
	db $76, $3f, $81, $06, $1e, $17, $6f, $49, $73, $53, $1a, $07, $25, $2c, $38, $27
	db $14, $53, $5a, $60, $6d, $0c, $27, $82, $ff

; text: layout, $fe, glyph codes, $ff: さいふのひもが / かたいやつだな / べつにかまわないけどさ
TextKeepingTightGrip:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $0a, $01, $1a
	db $17, $19, $21, $2d, $05, $0f, $01, $22, $11, $37, $14, $3d, $11, $15, $05, $1d
	db $2a, $14, $01, $08, $39, $0a, $ff

; text: layout, $fe, glyph codes, $ff: ああ、ざんねん / またチャレンジしてね!
TextCardsLost:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $fe, $00, $00, $84, $32, $2c, $16, $2c, $1d, $0f, $50, $74
	db $5d, $60, $64, $0b, $12, $16, $81, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚で@また / プレーできるよ / ぼくだって生活かかっているんだよ!
TextPlayAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $ff, $fe, $4a, $44, $60, $c5, $ab, $38, $cf, $1d, $0f, $6d, $5d
	db $44, $38, $06, $27, $24, $3e, $07, $37, $3f, $12, $9f, $a0, $05, $05, $3f, $12
	db $01, $27, $2c, $37, $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: なかなかうまいじゃないか / さて、きみのために何を / あつめてあげられるかな
TextCardsWon:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $ff, $fe, $14, $05, $14, $05, $02, $1d, $01, $33, $40, $14
	db $01, $05, $0a, $12, $84, $06, $1e, $17, $0f, $20, $15, $bb, $2b, $00, $11, $20
	db $12, $00, $30, $25, $28, $27, $05, $14, $ff

; text: layout, $fe, glyph codes, $ff: たったの@@秒で / できたようだな!
TextCardsTime:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $ff, $fe, $0f, $3f, $0f, $17, $cf, $cf, $bc, $38, $38, $06, $0f, $24, $02
	db $37, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: そんなにはやくできたのを / みたことがない!
TextCardsRecord:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $0e, $2c, $14, $15, $18, $22, $07, $38, $06
	db $0f, $17, $2b, $1e, $0f, $09, $13, $2d, $14, $01, $81, $ff

; text: layout, $fe, glyph codes, $ff: きろくをやぶったようだな / タイトルで@上上下左右と / 入力しよう
TextCheatCode:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $ff, $18, $19, $1a, $1b, $1c, $ff
	db $fe, $06, $29, $07, $2b, $22, $3c, $3f, $0f, $24, $02, $37, $14, $4f, $44, $53
	db $5c, $38, $cf, $85, $85, $86, $87, $88, $13, $be, $bf, $0b, $24, $02, $ff

; text: layout, $fe, glyph codes, $ff: トータルリコイル / 左に行って / ジャンプするんだ
HintTotalRekoil:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $11, $12, $13, $14, $ff, $fe, $53, $76, $4f, $5c, $5b, $4a, $44
	db $5c, $87, $15, $89, $3f, $12, $64, $74, $60, $6d, $0c, $27, $2c, $37, $ff

; text: layout, $fe, glyph codes, $ff: ココのすいろ / スクイッターをみつけて / 左に向かえ
HintKocoChannel:
	db $00, $01, $02, $03, $04, $05, $ff, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $11, $12, $13, $14, $15, $ff, $fe, $4a, $4a, $17, $0c, $01, $29
	db $4d, $48, $44, $73, $4f, $76, $2b, $1e, $11, $08, $12, $87, $15, $a3, $05, $03
	db $ff

; text: layout, $fe, glyph codes, $ff: サンゴの森 / Oの文字の下を / 行け
HintCoralQuarrel:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d
	db $ff, $fe, $4b, $60, $63, $17, $9b, $7d, $17, $a4, $a5, $17, $86, $2b, $89, $08
	db $ff

; text: layout, $fe, glyph codes, $ff: スコークスのすいしゃごや / コインからはなれて / 右に行け
HintMillerInstinct:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $ff, $fe, $4d, $4a, $76
	db $48, $4d, $17, $0c, $01, $0b, $40, $31, $22, $4a, $44, $60, $05, $25, $18, $14
	db $28, $12, $88, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: レンギンのにわ / スタートから / 左に行け
HintTundraBlunda:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $ff, $0d
	db $0e, $0f, $10, $ff, $fe, $5d, $60, $cb, $60, $17, $15, $2a, $4d, $4f, $76, $53
	db $05, $25, $87, $15, $89, $08, $ff

; text: layout, $fe, glyph codes, $ff: ひょうめんのドキドキ / KOをかくまえに / おちろ
HintSurfaceTension:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $11, $12, $13, $ff, $fe, $19, $42, $02, $20, $2c, $17, $68, $47
	db $68, $47, $7d, $2b, $13, $27, $1d, $03, $15, $04, $10, $29, $ff

; text: layout, $fe, glyph codes, $ff: 湖のめいろ / Oの文字のところを / 右にまがれ
HintDeepReefGrief:
	db $00, $01, $02, $03, $04, $ff, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $ff, $fe, $a1, $17, $20, $01, $29, $7d, $17, $a4, $a5
	db $17, $13, $09, $29, $2b, $88, $15, $1d, $2d, $28, $ff

; text: layout, $fe, glyph codes, $ff: ファイアーボール@カービン / これはちょっと / むずかしいよ
HintKarbineKaos:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $14, $15, $16, $17, $ff, $fe, $56, $70, $44, $43
	db $76, $6c, $76, $5c, $cf, $46, $76, $6a, $60, $4d, $48, $44, $73, $4f, $76, $38
	db $85, $15, $01, $08, $ff

; text: layout, $fe, glyph codes, $ff: ながれに気をつけろ / ほしがみえるまえに / ころべ
HintRicketyRapids:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $ff, $fe, $14, $2d, $28, $15, $ba, $2b, $11
	db $08, $29, $1c, $0b, $2d, $1e, $03, $27, $1d, $03, $15, $04, $10, $29, $ff

; text: layout, $fe, glyph codes, $ff: クリフトップ@クリターズ / Gをみつけて / 左に向かえ
HintClifftopCritters:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $ff, $fe, $48, $5b, $56, $53, $73
	db $6d, $cf, $48, $5b, $4f, $76, $65, $7a, $2b, $1e, $11, $08, $12, $87, $15, $a3
	db $05, $03, $ff

; text: layout, $fe, glyph codes, $ff: ダクトコースター / コイン1つで / まんぞくするな
HintWhiplashDash:
	db $00, $01, $02, $03, $04, $05, $06, $07, $ff, $08, $09, $0a, $0b, $0c, $0d, $ff
	db $0e, $0f, $10, $11, $12, $13, $14, $ff, $fe, $66, $48, $53, $4a, $76, $4d, $4f
	db $76, $4a, $44, $60, $c1, $11, $38, $1d, $2c, $36, $07, $0c, $27, $14, $ff

; text: layout, $fe, glyph codes, $ff: あんこくのしょうにゅうどう / クルーシャのあたまの / 上をみろ
HintHauntedHollows:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $ff, $fe, $00
	db $2c, $09, $07, $17, $0b, $42, $02, $15, $41, $02, $39, $02, $48, $5c, $76, $4c
	db $74, $17, $00, $0f, $1d, $17, $85, $2b, $1e, $29, $ff

; text: layout, $fe, glyph codes, $ff: あく友コングたちじゃないか! / 何だい、いったい!
TextBearGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $fe, $00, $07, $a8, $4a, $60, $61
	db $0f, $10, $33, $40, $14, $01, $05, $81, $bb, $37, $01, $84, $01, $3f, $0f, $01
	db $81, $ff

; text: layout, $fe, glyph codes, $ff: ずいぶんといえから / とおくに来たもんだな / どうしたんだい?
TextBearGreeting2:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $ff, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $34
	db $01, $3c, $2c, $13, $01, $03, $05, $25, $13, $04, $07, $15, $b5, $0f, $21, $2c
	db $37, $14, $39, $02, $0b, $0f, $2c, $37, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: 役に立つじょうほうがあるんだけど / どうだい、コイン2枚 / つかう気はあるかい?
TextSellHint:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $0e, $0f
	db $ff, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $ff, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $22, $23, $ff, $fe, $a9, $15, $aa, $11, $33, $42, $02, $1c
	db $02, $2d, $00, $27, $2c, $37, $08, $39, $39, $02, $37, $01, $84, $4a, $44, $60
	db $c2, $ab, $11, $05, $02, $ba, $18, $00, $27, $05, $01, $82, $ff

; text: layout, $fe, glyph codes, $ff: コイン5枚でテレポートの / テストドライブができるよ
TextSellTeleport:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $ff, $fe, $4a, $44, $60, $c5, $ab
	db $38, $52, $5d, $6f, $76, $53, $17, $52, $4d, $53, $68, $5a, $44, $6b, $2d, $38
	db $06, $27, $24, $ff

; text: layout, $fe, glyph codes, $ff: よっしゃ!さあのった! / けぶかいアトムにさようならしな!
TextTeleportGo:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $24, $3f
	db $0b, $40, $81, $0a, $00, $17, $3f, $0f, $81, $08, $3c, $05, $01, $43, $53, $59
	db $15, $0a, $24, $02, $14, $25, $0b, $14, $81, $ff

; text: layout, $fe, glyph codes, $ff: ごめん、コングたち / こいつうごかなくなっちゃった / あとでトライして
TextTeleportBroken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $ff, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $31, $20, $2c, $84, $4a, $60, $61, $0f, $10, $09, $01, $11, $02
	db $31, $05, $14, $07, $14, $3f, $10, $40, $3f, $0f, $00, $13, $38, $53, $5a, $44
	db $0b, $12, $ff

; text: layout, $fe, glyph codes, $ff: ボーナスコインを@@こ / みせてくれ!
TextNeedBonusCoins:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $ff, $fe, $6c, $76, $54, $4d, $4a, $44, $60, $2b, $cf, $cf, $09, $1e
	db $0d, $12, $07, $28, $81, $ff

; text: layout, $fe, glyph codes, $ff: @@?はい@@@@@@@いいえ
TextMenuYesNo:
	db $ff, $00, $00, $01, $02, $03, $04, $00, $00, $00, $00, $00, $00, $05, $06, $07
	db $ff, $fe, $cf, $d3, $18, $01, $cf, $01, $01, $03, $ff

; text: layout, $fe, glyph codes, $ff: およよ@ぎんこうにあったお金 / 全部つかっちゃったのか
TextNoCredit:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $0d, $ff, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff, $fe, $04, $24, $24, $cf
	db $2e, $2c, $09, $02, $15, $00, $3f, $0f, $04, $af, $ad, $ae, $11, $05, $3f, $10
	db $40, $3f, $0f, $17, $05, $ff

; text: layout, $fe, glyph codes, $ff: ここをとおりかかったら、 / またよっていきな
TextPopInAgain:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $ff, $fe, $09, $09, $2b, $13, $04, $26, $05, $05, $3f
	db $0f, $25, $84, $1d, $0f, $24, $3f, $12, $01, $06, $14, $ff

; text: layout, $fe, glyph codes, $ff: しんじられん! / やっかいなコングたちに / またやられちまった
TextKRoolBeaten:
	db $00, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $ff, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $0b
	db $2c, $33, $25, $28, $2c, $81, $22, $3f, $05, $01, $14, $4a, $60, $61, $0f, $10
	db $15, $1d, $0f, $22, $25, $28, $10, $1d, $3f, $0f, $ff

; text: layout, $fe, glyph codes, $ff: この時計をもってきな / でもおれのタイムにはかてないけどね
TextKRoolWatches:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff, $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $09, $17
	db $b6, $b7, $2b, $21, $3f, $12, $06, $14, $04, $28, $17, $4f, $44, $59, $15, $18
	db $05, $12, $14, $01, $37, $29, $02, $2d, $14, $ff

; text: layout, $fe, glyph codes, $ff: @@?セーブ@@@@@@やめる
TextMenuSaveLeave:
	db $ff, $00, $00, $07, $01, $02, $03, $08, $00, $00, $00, $00, $00, $04, $05, $06
	db $ff, $fe, $cf, $4e, $76, $6b, $22, $20, $27, $d3, $cf, $ff

; text: layout, $fe, glyph codes, $ff: ドンキーじゃないかい? / あれファンキーかな? / いや、ディディーよ!
TextWrinklyGreeting1:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $ff, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $ff, $15, $16, $17, $18, $19, $1a, $1b, $1c, $1d
	db $1e, $ff, $fe, $68, $60, $47, $76, $33, $40, $14, $01, $05, $01, $82, $00, $28
	db $56, $70, $60, $47, $76, $05, $14, $82, $01, $22, $84, $67, $71, $67, $71, $76
	db $24, $81, $ff

; text: layout, $fe, glyph codes, $ff: あのクレムリンのやつらから / 目をはなさないほうがいいわよ
TextWrinklySaved:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $0c, $ff, $0d, $0e
	db $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $ff, $fe, $00, $17
	db $48, $5d, $59, $5b, $60, $17, $22, $11, $25, $05, $25, $a6, $2b, $18, $14, $0a
	db $14, $01, $1c, $02, $2d, $01, $01, $2a, $24, $ff

; text block: glyph codes, $ff, tile rows, $fe: たったそれだけのコインでロストワールドに行けるとおもっているんだろ?はっ!大きなまちがいさかんがえなおしたらどうだいとろいやつだな
TextLostWorldGate1:
	db $0f, $3f, $0f, $0e, $28, $37, $08, $17, $4a, $44, $60, $38, $5e, $4d, $53, $5f
	db $76, $5c, $68, $15, $89, $08, $27, $13, $04, $21, $3f, $12, $01, $27, $2c, $37
	db $29, $82, $18, $3f, $81, $93, $06, $14, $1d, $10, $2d, $01, $0a, $05, $2c, $2d
	db $03, $14, $04, $0b, $0f, $25, $39, $02, $37, $01, $13, $29, $01, $22, $11, $37
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $92, $93, $ff, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $9e, $9f, $a0, $a1, $ff, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ff, $ad, $ae, $af, $b0, $b1, $b2, $b3, $b4, $b5, $b6, $b7, $b8, $b9, $ff
	db $ba, $bb, $bc, $bd, $be, $bf, $c0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: じょうできだ@みくびっていたようだなロストワールドへよく来たつかまえられるもんなら、つかまえてみな
TextLostWorldGate2:
	db $33, $42, $02, $38, $06, $37, $cf, $1e, $07, $3b, $3f, $12, $01, $0f, $24, $02
	db $37, $14, $5e, $4d, $53, $5f, $76, $5c, $68, $1b, $24, $07, $b5, $0f, $0f, $39
	db $26, $11, $08, $27, $21, $2c, $14, $25, $84, $0f, $39, $26, $11, $01, $12, $1e
	db $14, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d
	db $8e, $8f, $90, $91, $ff, $92, $93, $94, $95, $96, $97, $98, $99, $9a, $9b, $9c
	db $9d, $ff, $9e, $9f, $a0, $a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab
	db $ac, $ad, $ae, $af, $b0, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計6ことDKコインをぜんぶもってきたのかそれならおれがあいてしてやるぜ
TextLostWorldGate3:
	db $b6, $b7, $c6, $09, $13, $79, $7c, $4a, $44, $60, $2b, $35, $2c, $3c, $21, $3f
	db $12, $06, $0f, $17, $05, $0e, $28, $14, $25, $04, $28, $2d, $00, $01, $12, $0b
	db $12, $22, $27, $35, $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a
	db $ff, $8b, $8c, $8d, $8e, $8f, $90, $91, $92, $93, $94, $ff, $95, $96, $97, $98
	db $99, $9a, $9b, $9c, $9d, $9e, $9f, $a0, $a1, $a2, $a3, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: 時計6ことDKコインをぜんぶみつけたなじゅうぶんつよいとおもうなら、かかってこい
TextLostWorldGate4:
	db $b6, $b7, $c6, $09, $13, $79, $7c, $4a, $44, $60, $2b, $35, $2c, $3c, $1e, $11
	db $08, $0f, $14, $33, $41, $02, $3c, $2c, $11, $24, $01, $13, $04, $21, $02, $14
	db $25, $84, $05, $05, $3f, $12, $09, $01, $ff, $80, $81, $82, $83, $84, $85, $86
	db $87, $88, $89, $8a, $8b, $8c, $8d, $8e, $8f, $90, $91, $92, $ff, $93, $94, $95
	db $96, $97, $98, $99, $9a, $9b, $9c, $9d, $9e, $9f, $a0, $a1, $ff, $a2, $a3, $a4
	db $a5, $a6, $a7, $ff, $fe

; text block: glyph codes, $ff, tile rows, $fe: おめでとう、ゲームしゅうりょう
TextTimeAttackComplete:
	db $04, $20, $38, $13, $02, $84, $62, $76, $59, $0b, $41, $02, $26, $42, $02, $ff
	db $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6a, $6b, $6c, $6d, $6e, $ff
	db $fe

; text block: glyph codes, $ff, tile rows, $fe: はとばこやゆきやま川サンゴ木がけこうばたきほら穴ジャングルちかどうゲームにもどるさいごのタイム
TextTimeAttackCourses:
	db $18, $13, $3a, $09, $22, $23, $06, $22, $1d, $92, $4b, $60, $63, $b2, $2d, $08
	db $09, $02, $3a, $0f, $06, $1c, $25, $94, $64, $74, $60, $61, $5c, $10, $05, $39
	db $02, $62, $76, $59, $15, $21, $39, $27, $0a, $01, $31, $17, $4f, $44, $59, $ff
	db $30, $31, $32, $ff, $33, $34, $ff, $35, $36, $37, $38, $ff, $39, $ff, $3a, $3b
	db $3c, $ff, $3d, $ff, $3e, $3f, $ff, $40, $41, $42, $ff, $43, $44, $ff, $45, $46
	db $47, $ff
	db "HIJKL", $ff
	db "MNOP", $ff
	db "QRSTUVW", $ff
	db $fe

; text: layout, $fe, glyph codes, $ff: わるいやつらをやっつけろ
TextBashTheBaddies:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $fe, $2a, $27
	db $01, $22, $11, $25, $2b, $22, $3f, $11, $08, $29, $ff

; text: layout, $fe, glyph codes, $ff: ほしをあつめよう!
TextCollectTheStars:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $1c, $0b, $2b, $00, $11
	db $20, $24, $02, $81, $ff

; text: layout, $fe, glyph codes, $ff: コインをさがせ!!
TextFindTheToken:
	db $00, $01, $02, $03, $04, $05, $06, $07, $08, $ff, $fe, $4a, $44, $60, $2b, $0a
	db $2d, $0d, $81, $81, $ff

; text block for the delete-game prompt (glyph codes, tile rows)
TextEraseGamePrompt:
	db $cf, $62, $76, $59, $2b, $08, $0c, $4d, $4f, $76, $53, $2b, $b3, $0b, $12, $08
	db $3f, $12, $01, $ff, $01, $02, $03, $04, $05, $06, $ff, $07, $08, $09, $0a, $0b
	db $0c, $0d, $0e, $0f, $10, $11, $12, $ff, $fe

; glyphs $00-$7e to $9010, $7f and up to $8800, blank tile at $9000
LoadKanaFont_JP:
	ld hl, JapaneseFont_From7f
	ld de, $8800
	ld bc, $00fe
.l65a8_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65a8_jpproto
	ld de, $9000
	ld b, $10
	xor a, a
.l65c9_jpproto:
	ld [de], a
	inc de
	dec b
	jr nz, .l65c9_jpproto
	ld hl, JapaneseFont
	ld b, $fe
.l65d3_jpproto:
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	ld a, [hl+]
	ld [de], a
	inc de
	dec b
	jr nz, .l65d3_jpproto
	ret

; zero fill
Bank1fFontAlign:
	ds 248, $00

; 212 uncompressed 2bpp tiles: kana, letters, kanji, digits; code = tile index
JapaneseFont:
	asset "JapaneseFont"

; the same font from tile $7f on, loaded to $8800
JapaneseFont_From7f:
	asset "JapaneseFont_From7f"

; zero fill
Bank1fPadding:
	ds 3008, $00
ENDC
