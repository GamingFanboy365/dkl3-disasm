; Object definitions: index into ObjectDefinitions (bank $1f). SpawnObject and the
; group records in bank $10 use these. The parameters after the position are listed where known;
; bounds are 32-pixel blocks relative to the starting block.
DEF OBJ_UNUSED_00                    EQU $00
DEF OBJ_SNEEK                        EQU $01 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_REKOIL                       EQU $02 ; facing, 1 = turns after each jump, Y speed, X speed
DEF OBJ_BUZZ                         EQU $03 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_BUZZ_VERTICAL                EQU $04 ; facing, collision, top, bottom, up speed, down speed
DEF OBJ_NIKNAK                       EQU $05 ; facing, collision, top, bottom, up speed, down speed
DEF OBJ_KRIMP                        EQU $06 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_SKIDDA                       EQU $07 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_KONG_LETTER                  EQU $08 ; letter 0-3
DEF OBJ_EXTRA_LIFE_BALLOON           EQU $09 ; $80 starts hidden
DEF OBJ_BANANA_BUNCH                 EQU $0a
DEF OBJ_BONUS_BARREL                 EQU $0b ; 0-1 bonus exit, 2 warp; $80 starts hidden
DEF OBJ_STAR_BARREL                  EQU $0c
DEF OBJ_DK_BARREL                    EQU $0d
DEF OBJ_WOODEN_BARREL                EQU $0e
DEF OBJ_DEFEATED_KONG                EQU $0f
DEF OBJ_BONUS_STAGE_COIN             EQU $10 ; as COIN
DEF OBJ_BONUS_STAGE_COIN_2           EQU $11
DEF OBJ_BONUS_STAGE_COIN_3           EQU $12
DEF OBJ_WATER_SPLASH                 EQU $13
DEF OBJ_KOBBLE                       EQU $14 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_COIN                         EQU $15 ; 0 bear, 1 bonus, 2 DK, 3 watch
DEF OBJ_KOCO                         EQU $16 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_KOCO_VERTICAL                EQU $17 ; facing, collision, top, bottom, up speed, down speed
DEF OBJ_BOOTY_BIRD                   EQU $18 ; facing, collision, carried item (sprite frame)
DEF OBJ_BOOTY_BIRD_WALKER            EQU $19 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_KRUSHA                       EQU $1a
DEF OBJ_BARREL_CANNON                EQU $1b ; see BarrelCannonInit
DEF OBJ_STEEL_KEG                    EQU $1c
DEF OBJ_ANIMAL_BARREL                EQU $1d ; low digit character 2-5 or 7, high digit facing
DEF OBJ_SQUITTER_WEB                 EQU $1e
DEF OBJ_NO_ANIMAL_SIGN               EQU $1f ; facing, reward ($ff none)
DEF OBJ_MILL_PLATFORM                EQU $20 ; facing, collision, top, bottom, up speed, down speed
DEF OBJ_BOUNTY_BASS                  EQU $21 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_GOAL_FLAG                    EQU $22
DEF OBJ_BAZZA                        EQU $23 ; lifetime (2 bytes)
DEF OBJ_EXIT_TRIGGER                 EQU $24 ; exit number
DEF OBJ_LURCHIN                      EQU $25 ; facing, collision, top, bottom, up speed, down speed
DEF OBJ_BAZZA_SPAWNER                EQU $26 ; facing, lifetime of each Bazza (2 bytes), interval mask, first count
DEF OBJ_COIN_2                       EQU $27 ; as COIN
DEF OBJ_KLASP                        EQU $28 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_BRISTLES                     EQU $29 ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_SQUAWKS_EGG                  EQU $2a
DEF OBJ_NID                          EQU $2b ; facing, unused, Y speed
DEF OBJ_KRUMPLE                      EQU $2c ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_KLASP_2                      EQU $2d ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_INVISIBLE_NO_ANIMAL_SIGN     EQU $2e
DEF OBJ_LEMGUIN                      EQU $2f ; facing, mode (0 none, 1 bounds, 2 bounds and physics, 3 edges only), left, right
DEF OBJ_LEMGUIN_SPAWNER              EQU $30 ; facing, interval mask
DEF OBJ_TOBOGGAN_RIDER               EQU $31
DEF OBJ_TOBOGGAN                     EQU $32
DEF OBJ_KOIN                         EQU $33
DEF OBJ_MINKY                        EQU $34 ; facing, throw interval mask
DEF OBJ_VERTICAL_MOVER               EQU $35 ; facing, collision, top, bottom, up speed, down speed
DEF OBJ_MINKY_ACORN                  EQU $36
DEF OBJ_CRUMBLING_PLATFORM           EQU $37
DEF OBJ_BARBOS_HOMING_LURCHIN        EQU $38
DEF OBJ_BOOSTER_BARREL               EQU $39 ; fuel in frames
DEF OBJ_STEERABLE_BARREL             EQU $3a ; unused, unused, left, right
DEF OBJ_KOPTER                       EQU $3b ; X speed, Y speed
DEF OBJ_BARBOS                       EQU $3c
DEF OBJ_KUCHUKA                      EQU $3d
DEF OBJ_KUCHUKA_BOMB                 EQU $3e
DEF OBJ_BAZUKA                       EQU $3f
DEF OBJ_BLINKING_BARREL_CANNON       EQU $40 ; see BlinkingBarrelCannonInit
DEF OBJ_BAZUKA_BARREL                EQU $41
DEF OBJ_WRINKLY                      EQU $42
DEF OBJ_FILE_SELECT_CURSOR           EQU $43
DEF OBJ_ELLIE_WATER_SHOT             EQU $44
DEF OBJ_KARBINE                      EQU $45 ; interval mask
DEF OBJ_KARBINE_FOLLOWER             EQU $46
DEF OBJ_KARBINE_FIREBALL             EQU $47
DEF OBJ_BEAR                         EQU $48
DEF OBJ_IDLE_DIXIE                   EQU $49
DEF OBJ_REWARD_ITEM                  EQU $4a ; 0 bananas, 1 life, 2 bear coin, 3 DK coin, $0a watch
DEF OBJ_ARICH                        EQU $4b
DEF OBJ_ARICH_SHOT                   EQU $4c
DEF OBJ_KAOS                         EQU $4d
DEF OBJ_KAOS_FLAME                   EQU $4e
DEF OBJ_KAOS_BAR                     EQU $4f
DEF OBJ_BLEAK                        EQU $50
DEF OBJ_BLEAK_SNOWBALL               EQU $51 ; X speed, Y speed
DEF OBJ_K_ROOL                       EQU $52
DEF OBJ_K_ROOL_LIGHTNING             EQU $53 ; facing, X speed
DEF OBJ_CAST_MEMBER                  EQU $54
DEF OBJ_K_ROOL_BOMB                  EQU $55
DEF OBJ_BARON_K_ROOLENSTEIN          EQU $56
DEF OBJ_BARBOS_LURCHIN_SHOT          EQU $57 ; X speed, Y speed

; Object types: index into ObjectInitPointers and ObjectUpdatePointers (bank $03).
; An object slot holds the current update type at +$1e.
DEF OBJTYPE_SNEEK                    EQU $00
DEF OBJTYPE_REKOIL                   EQU $01
DEF OBJTYPE_BUZZ                     EQU $02
DEF OBJTYPE_BUZZ_VERTICAL            EQU $03
DEF OBJTYPE_NIKNAK                   EQU $04
DEF OBJTYPE_KRIMP                    EQU $05
DEF OBJTYPE_SKIDDA                   EQU $06
DEF OBJTYPE_KONG_LETTER              EQU $07
DEF OBJTYPE_EXTRA_LIFE_BALLOON       EQU $08
DEF OBJTYPE_BANANA_BUNCH             EQU $09
DEF OBJTYPE_BONUS_BARREL             EQU $0a
DEF OBJTYPE_STAR_BARREL              EQU $0b
DEF OBJTYPE_DK_BARREL                EQU $0c
DEF OBJTYPE_WOODEN_BARREL            EQU $0d
DEF OBJTYPE_DEFEATED_KONG            EQU $0e
DEF OBJTYPE_BONUS_STAGE_COIN         EQU $0f
DEF OBJTYPE_INERT                    EQU $10
DEF OBJTYPE_COLLECTED_BONUS_STAGE_COIN EQU $11
DEF OBJTYPE_WATER_SPLASH             EQU $12
DEF OBJTYPE_KOBBLE                   EQU $13
DEF OBJTYPE_COIN                     EQU $14
DEF OBJTYPE_KOCO                     EQU $15
DEF OBJTYPE_KOCO_VERTICAL            EQU $16
DEF OBJTYPE_BOOTY_BIRD               EQU $17
DEF OBJTYPE_BOOTY_BIRD_WALKER        EQU $18
DEF OBJTYPE_KRUSHA                   EQU $19
DEF OBJTYPE_BARREL_CANNON            EQU $1a
DEF OBJTYPE_STEEL_KEG                EQU $1b
DEF OBJTYPE_ANIMAL_BARREL            EQU $1c
DEF OBJTYPE_SQUITTER_WEB             EQU $1d
DEF OBJTYPE_NO_ANIMAL_SIGN           EQU $1e
DEF OBJTYPE_MILL_PLATFORM            EQU $1f
DEF OBJTYPE_BOUNTY_BASS              EQU $20
DEF OBJTYPE_GOAL_FLAG                EQU $21
DEF OBJTYPE_BAZZA                    EQU $22
DEF OBJTYPE_EXIT_TRIGGER             EQU $23
DEF OBJTYPE_LURCHIN                  EQU $24
DEF OBJTYPE_BAZZA_SPAWNER            EQU $25
DEF OBJTYPE_PUFF                     EQU $26
DEF OBJTYPE_KLASP                    EQU $27
DEF OBJTYPE_BRISTLES                 EQU $28
DEF OBJTYPE_SQUAWKS_EGG              EQU $29
DEF OBJTYPE_NID                      EQU $2a
DEF OBJTYPE_KRUMPLE                  EQU $2b
DEF OBJTYPE_KLASP_2                  EQU $2c
DEF OBJTYPE_INVISIBLE_NO_ANIMAL_SIGN EQU $2d
DEF OBJTYPE_LEMGUIN                  EQU $2e
DEF OBJTYPE_LEMGUIN_SPAWNER          EQU $2f
DEF OBJTYPE_TOBOGGAN_RIDER           EQU $30
DEF OBJTYPE_TOBOGGAN                 EQU $31
DEF OBJTYPE_KOIN                     EQU $32
DEF OBJTYPE_MINKY                    EQU $33
DEF OBJTYPE_VERTICAL_MOVER           EQU $34
DEF OBJTYPE_MINKY_ACORN              EQU $35
DEF OBJTYPE_CRUMBLING_PLATFORM       EQU $36
DEF OBJTYPE_BARBOS_HOMING_LURCHIN    EQU $37
DEF OBJTYPE_BOOSTER_BARREL           EQU $38
DEF OBJTYPE_STEERABLE_BARREL         EQU $39
DEF OBJTYPE_KOPTER                   EQU $3a
DEF OBJTYPE_BARBOS                   EQU $3b
DEF OBJTYPE_KUCHUKA                  EQU $3c
DEF OBJTYPE_KUCHUKA_BOMB             EQU $3d
DEF OBJTYPE_BAZUKA                   EQU $3e
DEF OBJTYPE_BLINKING_BARREL_CANNON   EQU $3f
DEF OBJTYPE_BAZUKA_BARREL            EQU $40
DEF OBJTYPE_WRINKLY                  EQU $41
DEF OBJTYPE_FILE_SELECT_CURSOR       EQU $42
DEF OBJTYPE_ELLIE_WATER_SHOT         EQU $43
DEF OBJTYPE_KARBINE                  EQU $44
DEF OBJTYPE_KARBINE_FOLLOWER         EQU $45
DEF OBJTYPE_KARBINE_FIREBALL         EQU $46
DEF OBJTYPE_BEAR                     EQU $47
DEF OBJTYPE_IDLE_DIXIE               EQU $48
DEF OBJTYPE_REWARD_ITEM              EQU $49
DEF OBJTYPE_ARICH                    EQU $4a
DEF OBJTYPE_ARICH_SHOT               EQU $4b
DEF OBJTYPE_KAOS                     EQU $4c
DEF OBJTYPE_KAOS_FLAME               EQU $4d
DEF OBJTYPE_KAOS_BAR                 EQU $4e
DEF OBJTYPE_BLEAK                    EQU $4f
DEF OBJTYPE_BLEAK_SNOWBALL           EQU $50
DEF OBJTYPE_K_ROOL                   EQU $51
DEF OBJTYPE_K_ROOL_LIGHTNING         EQU $52
DEF OBJTYPE_CAST_MEMBER              EQU $53
DEF OBJTYPE_K_ROOL_BOMB              EQU $54
DEF OBJTYPE_BARON_K_ROOLENSTEIN      EQU $55
DEF OBJTYPE_BARBOS_LURCHIN_SHOT      EQU $56
