SECTION "Bank 10", ROMX[$4000], BANK[$10]

; bank number byte ($10)
BankNumber10:
	db BANK(@)

; 8 big-endian pointers in bank 10: level headers, maps, tilesets, metatiles, object sets, object layouts, bonus headers, bonus object layouts
LevelMasterTable:
	dwbe LevelHeaderPointers

LevelMapPointersPtr:
	dwbe LevelMapPointers

LevelTilesetPointersPtr:
	dwbe LevelTilesetPointers

LevelMetatilePointersPtr:
	dwbe LevelMetatilePointers

LevelSpriteSetPointersPtr:
	dwbe LevelSpriteSetPointers
	dwbe LevelObjectLayoutPointers

BonusHeaderPointersPtr:
	dwbe BonusHeaderPointers

BonusObjectLayoutPointersPtr:
	dwbe BonusObjectLayoutPointers
IF _JP

LevelPalettePointersPtr:
	dwbe LevelPalettePointers
ENDC

LevelHeaderPointers:
	dwbe LevelHeader_SeabedShanty
	dwbe LevelHeader_CoralQuarrel
	dwbe LevelHeader_DeepReefGrief
	dwbe LevelHeader_TotalRekoil
	dwbe LevelHeader_LiftshaftLottery
	dwbe LevelHeader_MillerInstinct
	dwbe LevelHeader_KocoChannel
	dwbe LevelHeader_RiverbankRiot
	dwbe LevelHeader_SurfaceTension
	dwbe LevelHeader_BlackIceBlitz
	dwbe LevelHeader_PolarPitfalls
	dwbe LevelHeader_TundraBlunda
	dwbe LevelHeader_RedWharf
	dwbe LevelHeader_FordKnocks
	dwbe LevelHeader_JettyJitters
	dwbe LevelHeader_MinkyMischief
	dwbe LevelHeader_RedwoodRampage
	dwbe LevelHeader_SimianShimmy
	dwbe LevelHeader_VertigoVerge
	dwbe LevelHeader_RockfaceChase
	dwbe LevelHeader_ClifftopCritters
	dwbe LevelHeader_RocketeerRally
	dwbe LevelHeader_FootlooseFalls
	dwbe LevelHeader_RicketyRapids
	dwbe LevelHeader_StalagmiteFrights
	dwbe LevelHeader_HauntedHollows
	dwbe LevelHeader_GhoulishGrotto
	dwbe LevelHeader_JungleJeopardy
	dwbe LevelHeader_TropicalTightropes
	dwbe LevelHeader_RainforestRumble
	dwbe LevelHeader_KarbineKaos
	dwbe LevelHeader_BazukaBombard
	dwbe LevelHeader_KuchukaKarnage
	dwbe LevelHeader_BarrelBoulevard
	dwbe LevelHeader_UglyDucting
	dwbe LevelHeader_WhiplashDash
	dwbe LevelHeader_BarbosBastion
	dwbe LevelHeader_BleakMagic
	dwbe LevelHeader_ArichAttack
	dwbe LevelHeader_KrazyKaos
	dwbe LevelHeader_KRoolDuel
	dwbe LevelHeader_KRoolsLastStand

LevelHeader_TotalRekoil:
	db MAP_TOTAL_REKOIL, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db SONG_MILL, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 48, 50,  7, 21 ; start X/Y, star barrel X/Y
	db 48, 50,  50, 6,  14, 5 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_TOTAL_REKOIL_BONUS_1, STAGE_TOTAL_REKOIL_BONUS_2, STAGE_NOT_COUNTED | STAGE_TOTAL_REKOIL_WARP ; bonus 1, bonus 2, warp
	db 0, 1, 1 ; facing after each return
	dwbe $0680 ; Y below which the player dies

LevelHeader_LiftshaftLottery:
	db MAP_LIFTSHAFT_LOTTERY, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db SONG_MILL, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 5, 69,  28, 23 ; start X/Y, star barrel X/Y
	db 26, 48,  3, 12,  3, 22 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_LIFTSHAFT_LOTTERY_BONUS_1, STAGE_LIFTSHAFT_LOTTERY_BONUS_2, STAGE_NOT_COUNTED | STAGE_LIFTSHAFT_LOTTERY_WARP ; bonus 1, bonus 2, warp
	db 1, 0, 0 ; facing after each return
	dwbe $08e0 ; Y below which the player dies

LevelHeader_MillerInstinct:
	db MAP_MILLER_INSTINCT, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db SONG_MILL, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 109,  16, 67 ; start X/Y, star barrel X/Y
	db 16, 99,  13, 21,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_MILLER_INSTINCT_BONUS_1, STAGE_MILLER_INSTINCT_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 1, 1 ; facing after each return
	dwbe $0de0 ; Y below which the player dies

LevelHeader_BlackIceBlitz:
	db MAP_BLACK_ICE_BLITZ, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db SONG_BLITZ, NO_WATER, PARTICLES_SNOW ; song, water row, particles
	db 2, 5,  106, 7 ; start X/Y, star barrel X/Y
	db 234, 4,  198, 5,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_BLACK_ICE_BLITZ_BONUS_1, STAGE_BLACK_ICE_BLITZ_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 0, 1 ; facing after each return
	dwbe $01a0 ; Y below which the player dies

LevelHeader_PolarPitfalls:
	db MAP_POLAR_PITFALLS, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db SONG_SNOW_AND_FALLS, NO_WATER, PARTICLES_SNOW ; song, water row, particles
	db 2, 3,  116, 4 ; start X/Y, star barrel X/Y
	db 87, 6,  161, 6,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_POLAR_PITFALLS_BONUS_1, STAGE_POLAR_PITFALLS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 1 ; facing after each return
	dwbe $01e0 ; Y below which the player dies

LevelHeader_TundraBlunda:
	db MAP_TUNDRA_BLUNDA, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db SONG_SNOW_AND_FALLS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 10, 3,  118, 4 ; start X/Y, star barrel X/Y
	db 2, 3,  80, 6,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_TUNDRA_BLUNDA_BONUS_1, STAGE_TUNDRA_BLUNDA_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 1 ; facing after each return
	dwbe $0180 ; Y below which the player dies

LevelHeader_BleakMagic:
	db MAP_BLEAK_MAGIC, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE | STAGEF_FACE_LEFT ; properties
	db SONG_BOSS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 4, 6,  0, 0 ; start X/Y, star barrel X/Y
	db 0, 0,  0, 0,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_NONE, STAGE_NONE, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0140 ; Y below which the player dies

LevelHeader_RedWharf:
	db MAP_RED_WHARF, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db SONG_STILT, 8, PARTICLES_NONE ; song, water row, particles
	db 2, 7,  83, 4 ; start X/Y, star barrel X/Y
	db 74, 7,  132, 7,  147, 6 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_RED_WHARF_BONUS_1, STAGE_RED_WHARF_BONUS_2, STAGE_NOT_COUNTED | STAGE_RED_WHARF_WARP ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $01c0 ; Y below which the player dies

LevelHeader_FordKnocks:
	db MAP_FORD_KNOCKS, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db SONG_STILT, 8, PARTICLES_NONE ; song, water row, particles
	db 3, 5,  102, 4 ; start X/Y, star barrel X/Y
	db 49, 4,  124, 2,  186, 5 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_FORD_KNOCKS_BONUS_1, STAGE_FORD_KNOCKS_BONUS_2, STAGE_NOT_COUNTED | STAGE_FORD_KNOCKS_WARP ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $01c0 ; Y below which the player dies

LevelHeader_JettyJitters:
	db MAP_JETTY_JITTERS, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db SONG_STILT, 8, PARTICLES_NONE ; song, water row, particles
	db 8, 5,  101, 4 ; start X/Y, star barrel X/Y
	db 151, 3,  84, 5,  186, 5 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_JETTY_JITTERS_BONUS_1, STAGE_JETTY_JITTERS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $01c0 ; Y below which the player dies

LevelHeader_KocoChannel:
	db MAP_KOCO_CHANNEL, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db SONG_RIVER, 8, PARTICLES_NONE ; song, water row, particles
	db 2, 7,  77, 10 ; start X/Y, star barrel X/Y
	db 71, 3,  137, 7,  159, 5 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_KOCO_CHANNEL_BONUS_1, STAGE_KOCO_CHANNEL_BONUS_2, STAGE_NOT_COUNTED | STAGE_KOCO_CHANNEL_WARP ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $01c0 ; Y below which the player dies

LevelHeader_RiverbankRiot:
	db MAP_RIVERBANK_RIOT, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db SONG_RIVER, 12, PARTICLES_NONE ; song, water row, particles
	db 5, 4,  90, 9 ; start X/Y, star barrel X/Y
	db 18, 15,  144, 15,  159, 5 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_RIVERBANK_RIOT_BONUS_1, STAGE_RIVERBANK_RIOT_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0240 ; Y below which the player dies

LevelHeader_SurfaceTension:
	db MAP_SURFACE_TENSION, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db SONG_RIVER, 9, PARTICLES_NONE ; song, water row, particles
	db 10, 8,  108, 7 ; start X/Y, star barrel X/Y
	db 2, 6,  76, 5,  159, 5 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_SURFACE_TENSION_BONUS_1, STAGE_SURFACE_TENSION_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $01e0 ; Y below which the player dies

LevelHeader_SeabedShanty:
	db MAP_SEABED_SHANTY, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db SONG_CORAL, 0, PARTICLES_NONE ; song, water row, particles
	db 4, 2,  16, 37 ; start X/Y, star barrel X/Y
	db 11, 67,  51, 67,  67, 57 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_SEABED_SHANTY_BONUS_1, STAGE_SEABED_SHANTY_BONUS_2, STAGE_NOT_COUNTED | STAGE_SEABED_SHANTY_WARP ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0900 ; Y below which the player dies

LevelHeader_CoralQuarrel:
	db MAP_CORAL_QUARREL, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db SONG_CORAL, 0, PARTICLES_NONE ; song, water row, particles
	db 2, 69,  44, 61 ; start X/Y, star barrel X/Y
	db 28, 59,  8, 23,  6, 4 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_CORAL_QUARREL_BONUS_1, STAGE_CORAL_QUARREL_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 1, 1 ; facing after each return
	dwbe $0920 ; Y below which the player dies

LevelHeader_DeepReefGrief:
	db MAP_DEEP_REEF_GRIEF, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db SONG_CORAL, 0, PARTICLES_NONE ; song, water row, particles
	db 2, 7,  54, 11 ; start X/Y, star barrel X/Y
	db 34, 2,  65, 51,  8, 23 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_DEEP_REEF_GRIEF_BONUS_1, STAGE_DEEP_REEF_GRIEF_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 0, 1 ; facing after each return
	dwbe $0960 ; Y below which the player dies

LevelHeader_BarbosBastion:
	db MAP_BARBOS_BASTION, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db SONG_BOSS, 0, PARTICLES_NONE ; song, water row, particles
	db 3, 3,  0, 0 ; start X/Y, star barrel X/Y
	db 0, 0,  0, 0,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_NONE, STAGE_NONE, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0120 ; Y below which the player dies

LevelHeader_MinkyMischief:
	db MAP_MINKY_MISCHIEF, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db SONG_TREE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 3, 46,  31, 35 ; start X/Y, star barrel X/Y
	db 27, 36,  60, 1,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_MINKY_MISCHIEF_BONUS_1, STAGE_MINKY_MISCHIEF_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0620 ; Y below which the player dies

LevelHeader_RedwoodRampage:
	db MAP_REDWOOD_RAMPAGE, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db SONG_TREE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 3, 3,  31, 10 ; start X/Y, star barrel X/Y
	db 3, 20,  40, 25,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_REDWOOD_RAMPAGE_BONUS_1, STAGE_REDWOOD_RAMPAGE_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0500 ; Y below which the player dies

LevelHeader_SimianShimmy:
	db MAP_SIMIAN_SHIMMY, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db SONG_TREE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 62, 32,  26, 31 ; start X/Y, star barrel X/Y
	db 35, 18,  18, 6,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_SIMIAN_SHIMMY_BONUS_1, STAGE_SIMIAN_SHIMMY_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 1, 0 ; facing after each return
	dwbe $0460 ; Y below which the player dies

LevelHeader_ArichAttack:
	db MAP_ARICH_ATTACK, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db SONG_BOSS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 3, 6,  0, 0 ; start X/Y, star barrel X/Y
	db 0, 0,  0, 0,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_NONE, STAGE_NONE, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0120 ; Y below which the player dies

LevelHeader_VertigoVerge:
	db MAP_VERTIGO_VERGE, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db SONG_CLIFF, NO_WATER, PARTICLES_RAIN ; song, water row, particles
	db 2, 5,  9, 60 ; start X/Y, star barrel X/Y
	db 13, 34,  9, 95,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_VERTIGO_VERGE_BONUS_1, STAGE_VERTIGO_VERGE_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 1, 0 ; facing after each return
	dwbe $0c60 ; Y below which the player dies

LevelHeader_RockfaceChase:
	db MAP_ROCKFACE_CHASE, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db SONG_CLIFF, NO_WATER, PARTICLES_RAIN ; song, water row, particles
	db 2, 67,  21, 27 ; start X/Y, star barrel X/Y
	db 10, 37,  51, 4,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_ROCKFACE_CHASE_BONUS_1, STAGE_ROCKFACE_CHASE_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 1, 0 ; facing after each return
	dwbe $08a0 ; Y below which the player dies

LevelHeader_ClifftopCritters:
	db MAP_CLIFFTOP_CRITTERS, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db SONG_CLIFF, NO_WATER, PARTICLES_RAIN ; song, water row, particles
	db 32, 4,  20, 43 ; start X/Y, star barrel X/Y
	db 9, 22,  7, 102,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_CLIFFTOP_CRITTERS_BONUS_1, STAGE_CLIFFTOP_CRITTERS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0e80 ; Y below which the player dies

LevelHeader_RocketeerRally:
	db MAP_ROCKETEER_RALLY, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db SONG_SNOW_AND_FALLS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 23, 109,  14, 46 ; start X/Y, star barrel X/Y
	db 24, 92,  6, 13,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_ROCKETEER_RALLY_BONUS_1, STAGE_ROCKETEER_RALLY_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0e00 ; Y below which the player dies

LevelHeader_FootlooseFalls:
	db MAP_FOOTLOOSE_FALLS, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db 0 ; properties
	db SONG_SNOW_AND_FALLS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 81,  28, 43 ; start X/Y, star barrel X/Y
	db 24, 51,  44, 3,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_FOOTLOOSE_FALLS_BONUS_1, STAGE_FOOTLOOSE_FALLS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 1, 0 ; facing after each return
	dwbe $0a80 ; Y below which the player dies

LevelHeader_RicketyRapids:
	db MAP_RICKETY_RAPIDS, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db SONG_SNOW_AND_FALLS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 72, 54,  41, 31 ; start X/Y, star barrel X/Y
	db 50, 33,  3, 5,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_RICKETY_RAPIDS_BONUS_1, STAGE_RICKETY_RAPIDS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 0, 0 ; facing after each return
	dwbe $0760 ; Y below which the player dies

LevelHeader_StalagmiteFrights:
	db MAP_STALAGMITE_FRIGHTS, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db SONG_CAVE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 21,  96, 20 ; start X/Y, star barrel X/Y
	db 63, 6,  5, 33,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_STALAGMITE_FRIGHTS_BONUS_1, STAGE_STALAGMITE_FRIGHTS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0520 ; Y below which the player dies

LevelHeader_HauntedHollows:
	db MAP_HAUNTED_HOLLOWS, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db STAGEF_FACE_LEFT | STAGEF_WATER_PALETTE ; properties
	db SONG_CAVE, 37, PARTICLES_NONE ; song, water row, particles
	db 58, 45,  36, 27 ; start X/Y, star barrel X/Y
	db 30, 49,  24, 19,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_HAUNTED_HOLLOWS_BONUS_1, STAGE_HAUNTED_HOLLOWS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 0, 0 ; facing after each return
	dwbe $0720 ; Y below which the player dies

LevelHeader_GhoulishGrotto:
	db MAP_GHOULISH_GROTTO, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db SONG_CAVE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 8,  26, 43 ; start X/Y, star barrel X/Y
	db 27, 34,  32, 53,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_GHOULISH_GROTTO_BONUS_1, STAGE_GHOULISH_GROTTO_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 1, 0 ; facing after each return
	dwbe $08e0 ; Y below which the player dies

LevelHeader_KRoolsLastStand:
	db MAP_K_ROOLS_LAST_STAND, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db SONG_BOSS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 6, 7,  0, 0 ; start X/Y, star barrel X/Y
	db 0, 0,  0, 0,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_NONE, STAGE_NONE, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0160 ; Y below which the player dies

LevelHeader_JungleJeopardy:
	db MAP_JUNGLE_JEOPARDY, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db 0 ; properties
	db SONG_JUNGLE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 4,  134, 5 ; start X/Y, star barrel X/Y
	db 61, 7,  197, 7,  2, 2 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_JUNGLE_JEOPARDY_BONUS_1, STAGE_JUNGLE_JEOPARDY_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 1 ; facing after each return
	dwbe $0160 ; Y below which the player dies

LevelHeader_TropicalTightropes:
	db MAP_TROPICAL_TIGHTROPES, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db 0 ; properties
	db SONG_JUNGLE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 5, 4,  94, 6 ; start X/Y, star barrel X/Y
	db 90, 6,  231, 1,  2, 2 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_TROPICAL_TIGHTROPES_BONUS_1, STAGE_TROPICAL_TIGHTROPES_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 1, 1 ; facing after each return
	dwbe $0180 ; Y below which the player dies

LevelHeader_RainforestRumble:
	db MAP_RAINFOREST_RUMBLE, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db 0 ; properties
	db SONG_JUNGLE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 16, 4,  101, 3 ; start X/Y, star barrel X/Y
	db 212, 3,  16, 4,  16, 4 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_RAINFOREST_RUMBLE_BONUS_1, STAGE_RAINFOREST_RUMBLE_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 1 ; facing after each return
	dwbe $0140 ; Y below which the player dies

LevelHeader_KarbineKaos:
	db MAP_KARBINE_KAOS, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db SONG_MACHINE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 6,  39, 21 ; start X/Y, star barrel X/Y
	db 65, 6,  29, 40,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_KARBINE_KAOS_BONUS_1, STAGE_KARBINE_KAOS_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 0, 1 ; facing after each return
	dwbe $0540 ; Y below which the player dies

LevelHeader_BazukaBombard:
	db MAP_BAZUKA_BOMBARD, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db SONG_MACHINE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 68,  42, 37 ; start X/Y, star barrel X/Y
	db 8, 48,  63, 22,  2, 2 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_BAZUKA_BOMBARD_BONUS_1, STAGE_BAZUKA_BOMBARD_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 1, 1 ; facing after each return
	dwbe $08c0 ; Y below which the player dies

LevelHeader_KuchukaKarnage:
	db MAP_KUCHUKA_KARNAGE, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db SONG_MACHINE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 38,  44, 20 ; start X/Y, star barrel X/Y
	db 76, 31,  4, 8,  2, 2 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_KUCHUKA_KARNAGE_BONUS_1, STAGE_KUCHUKA_KARNAGE_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 1 ; facing after each return
	dwbe $0540 ; Y below which the player dies

LevelHeader_BarrelBoulevard:
	db MAP_BARREL_BOULEVARD, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db SONG_MACHINE, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 27, 6,  10, 36 ; start X/Y, star barrel X/Y
	db 51, 23,  47, 69,  2, 2 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_BARREL_BOULEVARD_BONUS_1, STAGE_BARREL_BOULEVARD_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 0, 1 ; facing after each return
IF !_PROTO
	dwbe $ffff ; Y below which the player dies
ELIF _PROTO
	dwbe $0a00 ; Y below which the player dies
ENDC

LevelHeader_KrazyKaos:
	db MAP_KRAZY_KAOS, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db SONG_BOSS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 2, 9,  0, 0 ; start X/Y, star barrel X/Y
	db 0, 0,  0, 0,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_NONE, STAGE_NONE, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0180 ; Y below which the player dies

LevelHeader_UglyDucting:
	db MAP_UGLY_DUCTING, TILESET_TUBE, TILESET_TUBE ; map, tileset, object layout
	db STAGEF_WATER_PALETTE ; properties
	db SONG_CAVE, 29, PARTICLES_NONE ; song, water row, particles
	db 34, 47,  18, 26 ; start X/Y, star barrel X/Y
	db 4, 43,  45, 13,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_UGLY_DUCTING_BONUS_1, STAGE_UGLY_DUCTING_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 1, 1 ; facing after each return
	dwbe $0660 ; Y below which the player dies

LevelHeader_WhiplashDash:
	db MAP_WHIPLASH_DASH, TILESET_TUBE, TILESET_TUBE ; map, tileset, object layout
	db 0 ; properties
	db SONG_BLITZ, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 3, 4,  108, 6 ; start X/Y, star barrel X/Y
	db 190, 4,  190, 4,  2, 2 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_WHIPLASH_DASH_BONUS_1, STAGE_WHIPLASH_DASH_BONUS_2, STAGE_NONE ; bonus 1, bonus 2, warp
	db 1, 1, 1 ; facing after each return
	dwbe $01a0 ; Y below which the player dies

LevelHeader_KRoolDuel:
	db MAP_K_ROOL_DUEL, TILESET_TUBE, TILESET_TUBE ; map, tileset, object layout
	db STAGEF_WATER_PALETTE ; properties
	db SONG_BOSS, NO_WATER, PARTICLES_NONE ; song, water row, particles
	db 4, 2,  0, 0 ; start X/Y, star barrel X/Y
	db 0, 0,  0, 0,  0, 0 ; return X/Y after bonus 1, bonus 2, warp
	db STAGE_NONE, STAGE_NONE, STAGE_NONE ; bonus 1, bonus 2, warp
	db 0, 0, 0 ; facing after each return
	dwbe $0140 ; Y below which the player dies

BonusHeaderPointers:
	dwbe StageHeader_SeabedShanty_Bonus1
	dwbe StageHeader_SeabedShanty_Bonus2
	dwbe StageHeader_CoralQuarrel_Bonus1
	dwbe StageHeader_CoralQuarrel_Bonus2
	dwbe StageHeader_DeepReefGrief_Bonus1
	dwbe StageHeader_DeepReefGrief_Bonus2
	dwbe StageHeader_TotalRekoil_Bonus1
	dwbe StageHeader_TotalRekoil_Bonus2
	dwbe StageHeader_LiftshaftLottery_Bonus1
	dwbe StageHeader_LiftshaftLottery_Bonus2
	dwbe StageHeader_MillerInstinct_Bonus1
	dwbe StageHeader_MillerInstinct_Bonus2
	dwbe StageHeader_KocoChannel_Bonus1
	dwbe StageHeader_KocoChannel_Bonus2
	dwbe StageHeader_RiverbankRiot_Bonus1
	dwbe StageHeader_RiverbankRiot_Bonus2
	dwbe StageHeader_SurfaceTension_Bonus1
	dwbe StageHeader_SurfaceTension_Bonus2
	dwbe StageHeader_PolarPitfalls_Bonus1
	dwbe StageHeader_PolarPitfalls_Bonus2
	dwbe StageHeader_TundraBlunda_Bonus1
	dwbe StageHeader_TundraBlunda_Bonus2
	dwbe StageHeader_BlackIceBlitz_Bonus2
	dwbe StageHeader_BlackIceBlitz_Bonus1
	dwbe StageHeader_RedWharf_Bonus1
	dwbe StageHeader_RedWharf_Bonus2
	dwbe StageHeader_FordKnocks_Bonus1
	dwbe StageHeader_FordKnocks_Bonus2
	dwbe StageHeader_JettyJitters_Bonus1
	dwbe StageHeader_JettyJitters_Bonus2
	dwbe StageHeader_MinkyMischief_Bonus1
	dwbe StageHeader_MinkyMischief_Bonus2
	dwbe StageHeader_RedwoodRampage_Bonus1
	dwbe StageHeader_RedwoodRampage_Bonus2
	dwbe StageHeader_SimianShimmy_Bonus1
	dwbe StageHeader_SimianShimmy_Bonus2
	dwbe StageHeader_VertigoVerge_Bonus1
	dwbe StageHeader_VertigoVerge_Bonus2
	dwbe StageHeader_RockfaceChase_Bonus1
	dwbe StageHeader_RockfaceChase_Bonus2
	dwbe StageHeader_ClifftopCritters_Bonus1
	dwbe StageHeader_ClifftopCritters_Bonus2
	dwbe StageHeader_RocketeerRally_Bonus1
	dwbe StageHeader_RocketeerRally_Bonus2
	dwbe StageHeader_FootlooseFalls_Bonus1
	dwbe StageHeader_FootlooseFalls_Bonus2
	dwbe StageHeader_RicketyRapids_Bonus1
	dwbe StageHeader_RicketyRapids_Bonus2
	dwbe StageHeader_StalagmiteFrights_Bonus1
	dwbe StageHeader_StalagmiteFrights_Bonus2
	dwbe StageHeader_HauntedHollows_Bonus1
	dwbe StageHeader_HauntedHollows_Bonus2
	dwbe StageHeader_GhoulishGrotto_Bonus1
	dwbe StageHeader_GhoulishGrotto_Bonus2
	dwbe StageHeader_JungleJeopardy_Bonus1
	dwbe StageHeader_JungleJeopardy_Bonus2
	dwbe StageHeader_TropicalTightropes_Bonus1
	dwbe StageHeader_TropicalTightropes_Bonus2
	dwbe StageHeader_RainforestRumble_Bonus1
	dwbe StageHeader_RainforestRumble_Bonus2
	dwbe StageHeader_KarbineKaos_Bonus1
	dwbe StageHeader_KarbineKaos_Bonus2
	dwbe StageHeader_BazukaBombard_Bonus1
	dwbe StageHeader_BazukaBombard_Bonus2
	dwbe StageHeader_KuchukaKarnage_Bonus1
	dwbe StageHeader_KuchukaKarnage_Bonus2
	dwbe StageHeader_BarrelBoulevard_Bonus1
	dwbe StageHeader_BarrelBoulevard_Bonus2
	dwbe StageHeader_UglyDucting_Bonus1
	dwbe StageHeader_UglyDucting_Bonus2
	dwbe StageHeader_WhiplashDash_Bonus1
	dwbe StageHeader_WhiplashDash_Bonus2
	dwbe StageHeader_SeabedShanty_Warp
	dwbe StageHeader_TotalRekoil_Warp
	dwbe StageHeader_LiftshaftLottery_Warp
	dwbe StageHeader_KocoChannel_Warp
	dwbe StageHeader_RedWharf_Warp
	dwbe StageHeader_FordKnocks_Warp

StageHeader_TotalRekoil_Bonus1:
	db MAP_TOTAL_REKOIL_BONUS_1, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $20, $04 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $00e0 ; Y below which the player dies

StageHeader_TotalRekoil_Bonus2:
	db MAP_TOTAL_REKOIL_BONUS_2, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $22 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $0120 ; Y below which the player dies

StageHeader_LiftshaftLottery_Bonus1:
	db MAP_LIFTSHAFT_LOTTERY_BONUS_1, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $35, $33 ; kind, time limit (BCD), item count (BCD)
	db 4, 14 ; start X/Y
	dwbe $0200 ; Y below which the player dies

StageHeader_LiftshaftLottery_Bonus2:
	db MAP_LIFTSHAFT_LOTTERY_BONUS_2, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $30, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 12 ; start X/Y
	dwbe $01e0 ; Y below which the player dies

StageHeader_MillerInstinct_Bonus1:
	db MAP_MILLER_INSTINCT_BONUS_1, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $30, $36 ; kind, time limit (BCD), item count (BCD)
	db 2, 3 ; start X/Y
	dwbe $0180 ; Y below which the player dies

StageHeader_MillerInstinct_Bonus2:
	db MAP_MILLER_INSTINCT_BONUS_2, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 7, 11 ; start X/Y
	dwbe $01a0 ; Y below which the player dies

StageHeader_TotalRekoil_Warp:
	db MAP_TOTAL_REKOIL_WARP, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_WARP, $10, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $00e0 ; Y below which the player dies

StageHeader_LiftshaftLottery_Warp:
	db MAP_LIFTSHAFT_LOTTERY_WARP, TILESET_MILL, TILESET_MILL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_WARP, $10, $00 ; kind, time limit (BCD), item count (BCD)
	db 4, 4 ; start X/Y
	dwbe $0100 ; Y below which the player dies

StageHeader_RedWharf_Bonus1:
	db MAP_RED_WHARF_BONUS_1, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 4, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $15, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 3 ; start X/Y
	dwbe $0120 ; Y below which the player dies

StageHeader_RedWharf_Bonus2:
	db MAP_RED_WHARF_BONUS_2, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 8, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $15, $15 ; kind, time limit (BCD), item count (BCD)
	db 2, 7 ; start X/Y
	dwbe $01a0 ; Y below which the player dies

StageHeader_FordKnocks_Bonus1:
	db MAP_FORD_KNOCKS_BONUS_1, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 7, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $15, $02 ; kind, time limit (BCD), item count (BCD)
	db 2, 6 ; start X/Y
	dwbe $0207 ; Y below which the player dies

; 2 surplus bytes $01,$60 at the end of a 16-byte stage header; never read (see notes)
StageHeader_FordKnocks_Bonus1_Extra:
	dwbe $0160 ; never read; possibly a leftover Y limit

StageHeader_FordKnocks_Bonus2:
	db MAP_FORD_KNOCKS_BONUS_2, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 9, PARTICLES_NONE ; song, water row, particles
IF !_PROTO
	db STAGE_BASH_THE_BADDIES, $15, $04 ; kind, time limit (BCD), item count (BCD)
ELIF _PROTO
	db STAGE_BASH_THE_BADDIES, $15, $05 ; kind, time limit (BCD), item count (BCD)
ENDC
	db 2, 2 ; start X/Y
	dwbe $0204 ; Y below which the player dies

; 2 surplus bytes $01,$00 at the end of a 16-byte stage header; never read (see notes)
StageHeader_FordKnocks_Bonus2_Extra:
	dwbe $0100 ; never read; possibly a leftover Y limit

StageHeader_JettyJitters_Bonus1:
	db MAP_JETTY_JITTERS_BONUS_1, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 7, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0180 ; Y below which the player dies

StageHeader_JettyJitters_Bonus2:
	db MAP_JETTY_JITTERS_BONUS_2, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 9, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $40, $63 ; kind, time limit (BCD), item count (BCD)
	db 8, 8 ; start X/Y
	dwbe $01c0 ; Y below which the player dies

StageHeader_RedWharf_Warp:
	db MAP_RED_WHARF_WARP, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 7, PARTICLES_NONE ; song, water row, particles
	db STAGE_WARP, $10, $00 ; kind, time limit (BCD), item count (BCD)
	db 3, 4 ; start X/Y
	dwbe $00e0 ; Y below which the player dies

StageHeader_FordKnocks_Warp:
	db MAP_FORD_KNOCKS_WARP, TILESET_STILT, TILESET_STILT ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 5, PARTICLES_NONE ; song, water row, particles
	db STAGE_WARP, $10, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_KocoChannel_Bonus1:
	db MAP_KOCO_CHANNEL_BONUS_1, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 6, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $01a0 ; Y below which the player dies

StageHeader_KocoChannel_Bonus2:
	db MAP_KOCO_CHANNEL_BONUS_2, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 4, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $35, $30 ; kind, time limit (BCD), item count (BCD)
	db 2, 3 ; start X/Y
	dwbe $0160 ; Y below which the player dies

StageHeader_RiverbankRiot_Bonus1:
	db MAP_RIVERBANK_RIOT_BONUS_1, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 6, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_RiverbankRiot_Bonus2:
	db MAP_RIVERBANK_RIOT_BONUS_2, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 15, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $25, $06 ; kind, time limit (BCD), item count (BCD)
	db 2, 3 ; start X/Y
	dwbe $01c0 ; Y below which the player dies

StageHeader_SurfaceTension_Bonus1:
	db MAP_SURFACE_TENSION_BONUS_1, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 6, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $15, $04 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0160 ; Y below which the player dies

StageHeader_SurfaceTension_Bonus2:
	db MAP_SURFACE_TENSION_BONUS_2, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 7, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $25, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $01a0 ; Y below which the player dies

StageHeader_KocoChannel_Warp:
	db MAP_KOCO_CHANNEL_WARP, TILESET_RIVER, TILESET_RIVER ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 5, PARTICLES_NONE ; song, water row, particles
	db STAGE_WARP, $10, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $00e0 ; Y below which the player dies

StageHeader_SeabedShanty_Bonus1:
	db MAP_SEABED_SHANTY_BONUS_1, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $30, $05 ; kind, time limit (BCD), item count (BCD)
	db 11, 6 ; start X/Y
	dwbe $0200 ; Y below which the player dies

StageHeader_SeabedShanty_Bonus2:
	db MAP_SEABED_SHANTY_BONUS_2, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $30, $42 ; kind, time limit (BCD), item count (BCD)
	db 3, 11 ; start X/Y
	dwbe $0200 ; Y below which the player dies

StageHeader_CoralQuarrel_Bonus1:
	db MAP_CORAL_QUARREL_BONUS_1, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 3, 3 ; start X/Y
	dwbe $0120 ; Y below which the player dies

StageHeader_CoralQuarrel_Bonus2:
	db MAP_CORAL_QUARREL_BONUS_2, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $12 ; kind, time limit (BCD), item count (BCD)
	db 3, 4 ; start X/Y
	dwbe $01a0 ; Y below which the player dies

StageHeader_DeepReefGrief_Bonus1:
	db MAP_DEEP_REEF_GRIEF_BONUS_1, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $30, $32 ; kind, time limit (BCD), item count (BCD)
	db 10, 3 ; start X/Y
	dwbe $0200 ; Y below which the player dies

StageHeader_DeepReefGrief_Bonus2:
	db MAP_DEEP_REEF_GRIEF_BONUS_2, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $40, $00 ; kind, time limit (BCD), item count (BCD)
	db 3, 4 ; start X/Y
	dwbe $0260 ; Y below which the player dies

StageHeader_SeabedShanty_Warp:
	db MAP_SEABED_SHANTY_WARP, TILESET_CORAL, TILESET_CORAL ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_WARP, $10, $00 ; kind, time limit (BCD), item count (BCD)
	db 4, 4 ; start X/Y
	dwbe $0120 ; Y below which the player dies

StageHeader_PolarPitfalls_Bonus1:
	db MAP_POLAR_PITFALLS_BONUS_1, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $15, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 6 ; start X/Y
	dwbe $0120 ; Y below which the player dies

StageHeader_PolarPitfalls_Bonus2:
	db MAP_POLAR_PITFALLS_BONUS_2, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $15, $04 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $01c0 ; Y below which the player dies

StageHeader_TundraBlunda_Bonus1:
	db MAP_TUNDRA_BLUNDA_BONUS_1, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $25, $03 ; kind, time limit (BCD), item count (BCD)
	db 2, 7 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_TundraBlunda_Bonus2:
	db MAP_TUNDRA_BLUNDA_BONUS_2, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0180 ; Y below which the player dies

StageHeader_BlackIceBlitz_Bonus2:
	db MAP_BLACK_ICE_BLITZ_BONUS_2, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $10, $18 ; kind, time limit (BCD), item count (BCD)
	db 3, 3 ; start X/Y
	dwbe $0120 ; Y below which the player dies

StageHeader_BlackIceBlitz_Bonus1:
	db MAP_BLACK_ICE_BLITZ_BONUS_1, TILESET_SNOW, TILESET_SNOW ; map, tileset, object layout
	db STAGEF_ICE ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $15, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 7 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_MinkyMischief_Bonus1:
	db MAP_MINKY_MISCHIEF_BONUS_1, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $22 ; kind, time limit (BCD), item count (BCD)
	db 9, 19 ; start X/Y
	dwbe $02c0 ; Y below which the player dies

StageHeader_MinkyMischief_Bonus2:
	db MAP_MINKY_MISCHIEF_BONUS_2, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $40, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 13 ; start X/Y
	dwbe $0220 ; Y below which the player dies

StageHeader_RedwoodRampage_Bonus1:
	db MAP_REDWOOD_RAMPAGE_BONUS_1, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $30, $00 ; kind, time limit (BCD), item count (BCD)
	db 3, 26 ; start X/Y
	dwbe $03a0 ; Y below which the player dies

StageHeader_RedwoodRampage_Bonus2:
	db MAP_REDWOOD_RAMPAGE_BONUS_2, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $40, $08 ; kind, time limit (BCD), item count (BCD)
	db 3, 12 ; start X/Y
	dwbe $0360 ; Y below which the player dies

StageHeader_SimianShimmy_Bonus1:
	db MAP_SIMIAN_SHIMMY_BONUS_1, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $27 ; kind, time limit (BCD), item count (BCD)
	db 3, 14 ; start X/Y
	dwbe $0220 ; Y below which the player dies

StageHeader_SimianShimmy_Bonus2:
	db MAP_SIMIAN_SHIMMY_BONUS_2, TILESET_TREE, TILESET_TREE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $40, $00 ; kind, time limit (BCD), item count (BCD)
	db 3, 14 ; start X/Y
	dwbe $0240 ; Y below which the player dies

StageHeader_VertigoVerge_Bonus1:
	db MAP_VERTIGO_VERGE_BONUS_1, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $30, $11 ; kind, time limit (BCD), item count (BCD)
	db 4, 10 ; start X/Y
	dwbe $0180 ; Y below which the player dies

StageHeader_VertigoVerge_Bonus2:
	db MAP_VERTIGO_VERGE_BONUS_2, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 11, 16 ; start X/Y
	dwbe $0240 ; Y below which the player dies

StageHeader_RockfaceChase_Bonus1:
	db MAP_ROCKFACE_CHASE_BONUS_1, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $20, $05 ; kind, time limit (BCD), item count (BCD)
	db 7, 6 ; start X/Y
	dwbe $0160 ; Y below which the player dies

StageHeader_RockfaceChase_Bonus2:
	db MAP_ROCKFACE_CHASE_BONUS_2, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $27 ; kind, time limit (BCD), item count (BCD)
	db 3, 9 ; start X/Y
	dwbe $0200 ; Y below which the player dies

StageHeader_ClifftopCritters_Bonus1:
	db MAP_CLIFFTOP_CRITTERS_BONUS_1, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $08 ; kind, time limit (BCD), item count (BCD)
	db 10, 10 ; start X/Y
	dwbe $0180 ; Y below which the player dies

StageHeader_ClifftopCritters_Bonus2:
	db MAP_CLIFFTOP_CRITTERS_BONUS_2, TILESET_CLIFF, TILESET_CLIFF ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $30, $00 ; kind, time limit (BCD), item count (BCD)
	db 5, 22 ; start X/Y
	dwbe $0300 ; Y below which the player dies

StageHeader_RocketeerRally_Bonus1:
	db MAP_ROCKETEER_RALLY_BONUS_1, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $40, $08 ; kind, time limit (BCD), item count (BCD)
	db 6, 21 ; start X/Y
	dwbe $0300 ; Y below which the player dies

StageHeader_RocketeerRally_Bonus2:
	db MAP_ROCKETEER_RALLY_BONUS_2, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $25, $06 ; kind, time limit (BCD), item count (BCD)
	db 7, 24 ; start X/Y
	dwbe $0360 ; Y below which the player dies

StageHeader_FootlooseFalls_Bonus1:
	db MAP_FOOTLOOSE_FALLS_BONUS_1, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $35, $18 ; kind, time limit (BCD), item count (BCD)
	db 3, 17 ; start X/Y
	dwbe $0280 ; Y below which the player dies

StageHeader_FootlooseFalls_Bonus2:
	db MAP_FOOTLOOSE_FALLS_BONUS_2, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 3, 18 ; start X/Y
	dwbe $02a0 ; Y below which the player dies

StageHeader_RicketyRapids_Bonus1:
	db MAP_RICKETY_RAPIDS_BONUS_1, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $30, $00 ; kind, time limit (BCD), item count (BCD)
	db 6, 20 ; start X/Y
	dwbe $ffff ; Y below which the player dies

StageHeader_RicketyRapids_Bonus2:
	db MAP_RICKETY_RAPIDS_BONUS_2, TILESET_FALLS, TILESET_FALLS ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $06 ; kind, time limit (BCD), item count (BCD)
	db 7, 20 ; start X/Y
	dwbe $ffff ; Y below which the player dies

StageHeader_StalagmiteFrights_Bonus1:
	db MAP_STALAGMITE_FRIGHTS_BONUS_1, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 3, 7 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_StalagmiteFrights_Bonus2:
	db MAP_STALAGMITE_FRIGHTS_BONUS_2, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $30, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 13 ; start X/Y
	dwbe $0200 ; Y below which the player dies

StageHeader_HauntedHollows_Bonus1:
	db MAP_HAUNTED_HOLLOWS_BONUS_1, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $12 ; kind, time limit (BCD), item count (BCD)
	db 2, 7 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_HauntedHollows_Bonus2:
	db MAP_HAUNTED_HOLLOWS_BONUS_2, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $40, $09 ; kind, time limit (BCD), item count (BCD)
	db 3, 6 ; start X/Y
IF !_PROTO
	dwbe $0180 ; Y below which the player dies
ELIF _PROTO
	dwbe $0160 ; Y below which the player dies
ENDC

StageHeader_GhoulishGrotto_Bonus1:
	db MAP_GHOULISH_GROTTO_BONUS_1, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $20 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $0340 ; Y below which the player dies

StageHeader_GhoulishGrotto_Bonus2:
	db MAP_GHOULISH_GROTTO_BONUS_2, TILESET_CAVE, TILESET_CAVE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $30, $05 ; kind, time limit (BCD), item count (BCD)
	db 2, 8 ; start X/Y
	dwbe $0160 ; Y below which the player dies

StageHeader_JungleJeopardy_Bonus1:
	db MAP_JUNGLE_JEOPARDY_BONUS_1, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $18 ; kind, time limit (BCD), item count (BCD)
	db 4, 1 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_JungleJeopardy_Bonus2:
	db MAP_JUNGLE_JEOPARDY_BONUS_2, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $30, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0100 ; Y below which the player dies

StageHeader_TropicalTightropes_Bonus1:
	db MAP_TROPICAL_TIGHTROPES_BONUS_1, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $35, $09 ; kind, time limit (BCD), item count (BCD)
	db 27, 7 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_TropicalTightropes_Bonus2:
	db MAP_TROPICAL_TIGHTROPES_BONUS_2, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $15, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0100 ; Y below which the player dies

StageHeader_RainforestRumble_Bonus1:
	db MAP_RAINFOREST_RUMBLE_BONUS_1, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $12 ; kind, time limit (BCD), item count (BCD)
	db 22, 3 ; start X/Y
	dwbe $0200 ; Y below which the player dies

StageHeader_RainforestRumble_Bonus2:
	db MAP_RAINFOREST_RUMBLE_BONUS_2, TILESET_JUNGLE, TILESET_JUNGLE ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $04 ; kind, time limit (BCD), item count (BCD)
	db 19, 7 ; start X/Y
	dwbe $01e0 ; Y below which the player dies

StageHeader_KarbineKaos_Bonus1:
	db MAP_KARBINE_KAOS_BONUS_1, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $30, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0140 ; Y below which the player dies

StageHeader_KarbineKaos_Bonus2:
	db MAP_KARBINE_KAOS_BONUS_2, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $09 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0120 ; Y below which the player dies

StageHeader_BazukaBombard_Bonus1:
	db MAP_BAZUKA_BOMBARD_BONUS_1, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $11 ; kind, time limit (BCD), item count (BCD)
	db 3, 33 ; start X/Y
	dwbe $0480 ; Y below which the player dies

StageHeader_BazukaBombard_Bonus2:
	db MAP_BAZUKA_BOMBARD_BONUS_2, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $20, $06 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $01c0 ; Y below which the player dies

StageHeader_KuchukaKarnage_Bonus1:
	db MAP_KUCHUKA_KARNAGE_BONUS_1, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $18 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $0100 ; Y below which the player dies

StageHeader_KuchukaKarnage_Bonus2:
	db MAP_KUCHUKA_KARNAGE_BONUS_2, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $13 ; kind, time limit (BCD), item count (BCD)
	db 3, 26 ; start X/Y
	dwbe $0380 ; Y below which the player dies

StageHeader_BarrelBoulevard_Bonus1:
	db MAP_BARREL_BOULEVARD_BONUS_1, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $20, $16 ; kind, time limit (BCD), item count (BCD)
	db 2, 10 ; start X/Y
	dwbe $01c0 ; Y below which the player dies

StageHeader_BarrelBoulevard_Bonus2:
	db MAP_BARREL_BOULEVARD_BONUS_2, TILESET_MACHINE, TILESET_MACHINE ; map, tileset, object layout
	db STAGEF_FACE_LEFT ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_FIND_THE_TOKEN, $20, $00 ; kind, time limit (BCD), item count (BCD)
	db 2, 8 ; start X/Y
	dwbe $01c0 ; Y below which the player dies

StageHeader_UglyDucting_Bonus1:
	db MAP_UGLY_DUCTING_BONUS_1, TILESET_TUBE, TILESET_TUBE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), 0, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $30, $19 ; kind, time limit (BCD), item count (BCD)
	db 2, 16 ; start X/Y
	dwbe $0260 ; Y below which the player dies

StageHeader_UglyDucting_Bonus2:
	db MAP_UGLY_DUCTING_BONUS_2, TILESET_TUBE, TILESET_TUBE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_BASH_THE_BADDIES, $20, $05 ; kind, time limit (BCD), item count (BCD)
	db 2, 10 ; start X/Y
	dwbe $01a0 ; Y below which the player dies

StageHeader_WhiplashDash_Bonus1:
	db MAP_WHIPLASH_DASH_BONUS_1, TILESET_TUBE, TILESET_TUBE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $35, $09 ; kind, time limit (BCD), item count (BCD)
	db 2, 4 ; start X/Y
	dwbe $00e0 ; Y below which the player dies

StageHeader_WhiplashDash_Bonus2:
	db MAP_WHIPLASH_DASH_BONUS_2, TILESET_TUBE, TILESET_TUBE ; map, tileset, object layout
	db 0 ; properties
	db LOW(SONG_BONUS_STAGE - SONG_SKIP_INTRO), NO_WATER, PARTICLES_NONE ; song, water row, particles
	db STAGE_COLLECT_THE_STARS, $10, $15 ; kind, time limit (BCD), item count (BCD)
	db 2, 5 ; start X/Y
	dwbe $0120 ; Y below which the player dies

LevelMapPointers:
	farptr Map_SeabedShanty
	farptr Map_CoralQuarrel
	farptr Map_DeepReefGrief
	farptr Map_TotalRekoil
	farptr Map_LiftshaftLottery
	farptr Map_MillerInstinct
	farptr Map_KocoChannel
	farptr Map_RiverbankRiot
	farptr Map_SurfaceTension
	farptr Map_BlackIceBlitz
	farptr Map_PolarPitfalls
	farptr Map_TundraBlunda
	farptr Map_RedWharf
	farptr Map_FordKnocks
	farptr Map_JettyJitters
	farptr Map_MinkyMischief
	farptr Map_RedwoodRampage
	farptr Map_SimianShimmy
	farptr Map_VertigoVerge
	farptr Map_RockfaceChase
	farptr Map_ClifftopCritters
	farptr Map_RocketeerRally
	farptr Map_FootlooseFalls
	farptr Map_RicketyRapids
	farptr Map_StalagmiteFrights
	farptr Map_HauntedHollows
	farptr Map_GhoulishGrotto
	farptr Map_JungleJeopardy
	farptr Map_TropicalTightropes
	farptr Map_RainforestRumble
	farptr Map_KarbineKaos
	farptr Map_BazukaBombard
	farptr Map_KuchukaKarnage
	farptr Map_BarrelBoulevard
	farptr Map_UglyDucting
	farptr Map_WhiplashDash
	farptr Map_BarbosBastion
	farptr Map_ArichAttack
	farptr Map_KrazyKaos
	farptr Map_BleakMagic
	farptr Map_KRoolDuel
	farptr Map_KRoolsLastStand
	farptr Map_SeabedShanty_Bonus1
	farptr Map_SeabedShanty_Bonus2
	farptr Map_CoralQuarrel_Bonus1
	farptr Map_CoralQuarrel_Bonus2
	farptr Map_DeepReefGrief_Bonus1
	farptr Map_DeepReefGrief_Bonus2
	farptr Map_TotalRekoil_Bonus1
	farptr Map_TotalRekoil_Bonus2
	farptr Map_LiftshaftLottery_Bonus1
	farptr Map_LiftshaftLottery_Bonus2
	farptr Map_MillerInstinct_Bonus1
	farptr Map_MillerInstinct_Bonus2
	farptr Map_KocoChannel_Bonus1
	farptr Map_KocoChannel_Bonus2
	farptr Map_RiverbankRiot_Bonus1
	farptr Map_RiverbankRiot_Bonus2
	farptr Map_SurfaceTension_Bonus1
	farptr Map_SurfaceTension_Bonus2
	farptr Map_PolarPitfalls_Bonus1
	farptr Map_PolarPitfalls_Bonus2
	farptr Map_TundraBlunda_Bonus1
	farptr Map_TundraBlunda_Bonus2
	farptr Map_BlackIceBlitz_Bonus2
	farptr Map_BlackIceBlitz_Bonus1
	farptr Map_RedWharf_Bonus1
	farptr Map_RedWharf_Bonus2
	farptr Map_FordKnocks_Bonus1
	farptr Map_FordKnocks_Bonus2
	farptr Map_JettyJitters_Bonus1
	farptr Map_JettyJitters_Bonus2
	farptr Map_MinkyMischief_Bonus1
	farptr Map_MinkyMischief_Bonus2
	farptr Map_RedwoodRampage_Bonus1
	farptr Map_RedwoodRampage_Bonus2
	farptr Map_SimianShimmy_Bonus1
	farptr Map_SimianShimmy_Bonus2
	farptr Map_VertigoVerge_Bonus1
	farptr Map_VertigoVerge_Bonus2
	farptr Map_RockfaceChase_Bonus1
	farptr Map_RockfaceChase_Bonus2
	farptr Map_ClifftopCritters_Bonus1
	farptr Map_ClifftopCritters_Bonus2
	farptr Map_RocketeerRally_Bonus1
	farptr Map_RocketeerRally_Bonus2
	farptr Map_FootlooseFalls_Bonus1
	farptr Map_FootlooseFalls_Bonus2
	farptr Map_RicketyRapids_Bonus1
	farptr Map_RicketyRapids_Bonus2
	farptr Map_StalagmiteFrights_Bonus1
	farptr Map_StalagmiteFrights_Bonus2
	farptr Map_HauntedHollows_Bonus1
	farptr Map_HauntedHollows_Bonus2
	farptr Map_GhoulishGrotto_Bonus1
	farptr Map_GhoulishGrotto_Bonus2
	farptr Map_JungleJeopardy_Bonus1
	farptr Map_JungleJeopardy_Bonus2
	farptr Map_TropicalTightropes_Bonus1
	farptr Map_TropicalTightropes_Bonus2
	farptr Map_RainforestRumble_Bonus1
	farptr Map_RainforestRumble_Bonus2
	farptr Map_KarbineKaos_Bonus1
	farptr Map_KarbineKaos_Bonus2
	farptr Map_BazukaBombard_Bonus1
	farptr Map_BazukaBombard_Bonus2
	farptr Map_KuchukaKarnage_Bonus1
	farptr Map_KuchukaKarnage_Bonus2
	farptr Map_BarrelBoulevard_Bonus1
	farptr Map_BarrelBoulevard_Bonus2
	farptr Map_UglyDucting_Bonus1
	farptr Map_UglyDucting_Bonus2
	farptr Map_WhiplashDash_Bonus1
	farptr Map_WhiplashDash_Bonus2
	farptr Map_SeabedShanty_Warp
	farptr Map_TotalRekoil_Warp
	farptr Map_LiftshaftLottery_Warp
	farptr Map_KocoChannel_Warp
	farptr Map_RedWharf_Warp
	farptr Map_FordKnocks_Warp

LevelTilesetPointers:
	farptr Tiles_Mill
	farptr Tiles_Snow
	farptr Tiles_Stilt
	farptr Tiles_River
	farptr Tiles_Coral
	farptr Tiles_Tree
	farptr Tiles_Cliff
	farptr Tiles_Falls
	farptr Tiles_Cave
	farptr Tiles_Jungle
	farptr Tiles_Machine
	farptr Tiles_Tube

LevelMetatilePointers:
	farptr_le Metatiles_Mill
	farptr MetatileProps_Mill
	farptr_le Metatiles_Snow
	farptr MetatileProps_Snow
	farptr_le Metatiles_Stilt
	farptr MetatileProps_Stilt
	farptr_le Metatiles_River
	farptr MetatileProps_River
	farptr_le Metatiles_Coral
	farptr MetatileProps_Coral
	farptr_le Metatiles_Tree
	farptr MetatileProps_Tree
	farptr_le Metatiles_Cliff
	farptr MetatileProps_Cliff
	farptr_le Metatiles_Falls
	farptr MetatileProps_Falls
	farptr_le Metatiles_Cave
	farptr MetatileProps_Cave
	farptr_le Metatiles_Jungle
	farptr MetatileProps_Jungle
	farptr_le Metatiles_Machine
	farptr MetatileProps_Machine
	farptr_le Metatiles_Tube
	farptr MetatileProps_Tube
IF _JP

; 12 tilesets x (attribute table pointer LE, bank, palette pointer LE, bank)
LevelPalettePointers:
	farptr_le GBCBlockAttributes_Mill
	farptr_le GBCPalettes_Mill
	farptr_le GBCBlockAttributes_Snow
	farptr_le GBCPalettes_Snow
	farptr_le GBCBlockAttributes_Stilt
	farptr_le GBCPalettes_Stilt
	farptr_le GBCBlockAttributes_River
	farptr_le GBCPalettes_River
	farptr_le GBCBlockAttributes_Coral
	farptr_le GBCPalettes_Coral
	farptr_le GBCBlockAttributes_Tree
	farptr_le GBCPalettes_Tree
	farptr_le GBCBlockAttributes_Cliff
	farptr_le GBCPalettes_Cliff
	farptr_le GBCBlockAttributes_Falls
	farptr_le GBCPalettes_Falls
	farptr_le GBCBlockAttributes_Cave
	farptr_le GBCPalettes_Cave
	farptr_le GBCBlockAttributes_Jungle
	farptr_le GBCPalettes_Jungle
	farptr_le GBCBlockAttributes_Machine
	farptr_le GBCPalettes_Machine
	farptr_le GBCBlockAttributes_Tube
	farptr_le GBCPalettes_Tube
ENDC

LevelSpriteSetPointers:
	farptr SpriteSet_00
	farptr SpriteSet_01
	farptr SpriteSet_02
	farptr SpriteSet_03
	farptr SpriteSet_04
	farptr SpriteSet_05
	farptr SpriteSet_06
	farptr SpriteSet_07
	farptr SpriteSet_08
	farptr SpriteSet_09
	farptr SpriteSet_10
	farptr SpriteSet_11
	farptr SpriteSet_12
	farptr SpriteSet_13
	farptr SpriteSet_14
	farptr SpriteSet_15
	farptr SpriteSet_16
	farptr SpriteSet_17
	farptr SpriteSet_18
	farptr SpriteSet_19
	farptr SpriteSet_20
	farptr SpriteSet_21
	farptr SpriteSet_22
	farptr SpriteSet_23
	farptr SpriteSet_24
	farptr SpriteSet_25
	farptr SpriteSet_26
	farptr SpriteSet_27
	farptr SpriteSet_28
	farptr SpriteSet_29
	farptr SpriteSet_30
	farptr SpriteSet_31
	farptr SpriteSet_32
	farptr SpriteSet_33
	farptr SpriteSet_34
	farptr SpriteSet_35
	farptr SpriteSet_36
	farptr SpriteSet_37

LevelObjectLayoutPointers:
	farptr ObjectLayout_Mill
	farptr ObjectLayout_Snow
	farptr ObjectLayout_Stilt
	farptr ObjectLayout_River
	farptr ObjectLayout_Coral
	farptr ObjectLayout_Tree
	farptr ObjectLayout_Cliff
	farptr ObjectLayout_Falls
	farptr ObjectLayout_Cave
	farptr ObjectLayout_Jungle
	farptr ObjectLayout_Machine
	farptr ObjectLayout_Tube

BonusObjectLayoutPointers:
	farptr BonusObjectLayout_Mill
	farptr BonusObjectLayout_Snow
	farptr BonusObjectLayout_Stilt
	farptr BonusObjectLayout_River
	farptr BonusObjectLayout_Coral
	farptr BonusObjectLayout_Tree
	farptr BonusObjectLayout_Cliff
	farptr BonusObjectLayout_Falls
	farptr BonusObjectLayout_Cave
	farptr BonusObjectLayout_Jungle
	farptr BonusObjectLayout_Machine
	farptr BonusObjectLayout_Tube

ObjectLayout_Coral:
	map_object $13, 8, 2 ; BONUS_BARREL
	map_object $14, 8, 3 ; BONUS_BARREL
	map_object $08, 8, 9 ; DK_BARREL
	map_object $08, 8, 8 ; STAR_BARREL
	map_object $07, 8, 19 ; NO_ANIMAL_SIGN
	map_object $08, 8, 12 ; ANIMAL_BARREL
	map_object $1e, 12, 1 ; KOCO
	map_object $08, 12, 1 ; KOCO
	map_object $07, 9, 14 ; 3 collectibles
	map_object $08, 9, 6 ; 6 collectibles
	map_object $15, 22, 0 ; BAZZA_SPAWNER
	map_object $25, 22, 5 ; BAZZA_SPAWNER
	map_object $07, 20, 1 ; BOUNTY_BASS
	map_object $18, 12, 5 ; KOCO
	map_object $1b, 12, 6 ; KOCO_VERTICAL
	map_object $18, 12, 0 ; KOCO_VERTICAL
	map_object $1a, 15, 2 ; BARREL_CANNON
	map_object $03, 15, 18 ; BARREL_CANNON
	map_object $27, 21, 1 ; LURCHIN
	map_object $24, 21, 1 ; LURCHIN
	map_object $0f, 8, 16 ; GOAL_FLAG
	map_object $08, 8, 2 ; BONUS_BARREL
	map_object $08, 8, 3 ; BONUS_BARREL
	map_object $08, 7, 2 ; KONG_LETTER
	map_object $1e, 8, 7 ; BONUS_BARREL
	map_object $08, 21, 0 ; LURCHIN
	map_object $08, 9, 15 ; 6 collectibles
	map_object $08, 9, 7 ; 6 collectibles
	map_object $15, 22, 2 ; BAZZA_SPAWNER
	map_object $25, 22, 9 ; BAZZA_SPAWNER
	map_object $25, 22, 15 ; BAZZA_SPAWNER
	map_object $25, 22, 16 ; BAZZA_SPAWNER
	map_object $14, 8, 19 ; NO_ANIMAL_SIGN
	map_object $08, 8, 21 ; STAR_BARREL
	map_object $10, 9, 12 ; 3 collectibles
	map_object $13, 9, 0 ; 1 collectible
	map_object $24, 9, 0 ; 1 collectible
	map_object $08, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $27, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $08, 8, 14 ; ANIMAL_BARREL
	map_object $09, 15, 17 ; BARREL_CANNON
	map_object $08, 17, 38 ; BARREL_CANNON
	map_object $1f, 15, 36 ; BARREL_CANNON
	map_object $21, 17, 32 ; BARREL_CANNON
	map_object $05, 15, 39 ; BARREL_CANNON
	map_object $07, 20, 3 ; BOUNTY_BASS
	map_object $0a, 15, 2 ; BARREL_CANNON
IF !_PROTO
	map_object $16, 15, 0 ; BARREL_CANNON
ENDC
	map_object $08, 12, 5 ; KOCO
	map_object $08, 8, 11 ; EXTRA_LIFE_BALLOON
	map_object $08, 9, 0 ; 1 collectible
	map_object $13, 10, 1 ; COIN
	map_object $08, 9, 8 ; 6 collectibles
	map_object $08, 9, 14 ; 3 collectibles
	map_object $08, 9, 2 ; 3 collectibles
	map_object $06, 12, 5 ; KOCO
	map_object $08, 20, 1 ; BOUNTY_BASS
	map_object $1e, 10, 0 ; COIN_2
	map_object $08, 7, 0 ; KONG_LETTER
	map_object $08, 7, 1 ; KONG_LETTER
	map_object $23, 7, 2 ; KONG_LETTER
	map_object $08, 7, 3 ; KONG_LETTER
	map_object $08, 21, 2 ; LURCHIN
	map_object $1b, 21, 1 ; LURCHIN
	map_object $06, 8, 9 ; DK_BARREL
	map_object $07, 12, 5 ; KOCO
	map_object $25, 22, 6 ; BAZZA_SPAWNER
	map_object $08, 21, 1 ; LURCHIN
	map_object $15, 22, 1 ; BAZZA_SPAWNER
	map_object $00, 22, 3 ; BAZZA_SPAWNER
	map_object $25, 22, 7 ; BAZZA_SPAWNER
	map_object $25, 22, 8 ; BAZZA_SPAWNER
	map_object $15, 22, 17 ; BAZZA_SPAWNER
	map_object $15, 22, 3 ; BAZZA_SPAWNER
	map_object $10, 9, 2 ; 3 collectibles
	map_object $26, 8, 7 ; BONUS_BARREL
	map_object $15, 22, 4 ; BAZZA_SPAWNER
	map_object $08, 20, 0 ; BOUNTY_BASS
	map_object $20, 21, 1 ; LURCHIN
	map_object $08, 10, 1 ; COIN
	map_object $14, 9, 0 ; 1 collectible
	map_object $1c, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $08, 10, 1 ; COIN
	map_object $08, 34, 0 ; BARBOS
	map_object $13, 8, 12 ; ANIMAL_BARREL
	map_object $08, 10, 0 ; COIN_2
	map_object $11, 15, 2 ; BARREL_CANNON
	map_object $19, 17, 38 ; BARREL_CANNON

ObjectLayout_Mill:
	map_object $01, 15, 32 ; BARREL_CANNON
	map_object $4e, 17, 6 ; BARREL_CANNON
	map_object $4e, 8, 2 ; BONUS_BARREL
	map_object $0d, 10, 4 ; KOIN
	map_object $29, 16, 0 ; STEEL_KEG
	map_object $01, 8, 3 ; BONUS_BARREL
	map_object $0f, 9, 1 ; 3 collectibles
	map_object $15, 0, 4 ; SNEEK
	map_object $01, 8, 8 ; STAR_BARREL
	map_object $68, 7, 2 ; KONG_LETTER
	map_object $05, 10, 1 ; COIN
	map_object $01, 7, 3 ; KONG_LETTER
	map_object $01, 13, 4 ; BOOTY_BIRD
	map_object $15, 16, 0 ; STEEL_KEG
	map_object $16, 1, 2 ; REKOIL
	map_object $15, 11, 2 ; KOBBLE
	map_object $01, 9, 3 ; 3 collectibles
IF !_PROTO
	map_object $1d, 19, 3 ; MILL_PLATFORM
ELIF _PROTO
	map_object $26, 19, 3 ; MILL_PLATFORM
ENDC
	map_object $16, 0, 0 ; SNEEK
	map_object $01, 9, 7 ; 6 collectibles
	map_object $05, 9, 14 ; 3 collectibles
	map_object $23, 13, 8 ; BOOTY_BIRD
	map_object $5d, 8, 7 ; BONUS_BARREL
	map_object $16, 8, 16 ; GOAL_FLAG
	map_object $01, 2, 0 ; BUZZ
	map_object $01, 13, 2 ; BOOTY_BIRD
	map_object $0f, 9, 2 ; 3 collectibles
	map_object $01, 17, 39 ; BARREL_CANNON
	map_object $01, 2, 5 ; BUZZ
	map_object $0a, 3, 0 ; BUZZ_VERTICAL
	map_object $15, 11, 1 ; KOBBLE
	map_object $01, 9, 15 ; 6 collectibles
	map_object $01, 9, 2 ; 3 collectibles
	map_object $05, 9, 3 ; 3 collectibles
	map_object $2c, 9, 4 ; 3 collectibles
	map_object $15, 24, 1 ; BRISTLES
	map_object $07, 3, 0 ; BUZZ_VERTICAL
	map_object $01, 17, 16 ; BARREL_CANNON
	map_object $01, 10, 1 ; COIN
	map_object $15, 24, 2 ; BRISTLES
	map_object $0c, 8, 5 ; BONUS_BARREL
	map_object $5d, 8, 5 ; BONUS_BARREL
	map_object $0f, 3, 4 ; BUZZ_VERTICAL
	map_object $3f, 2, 5 ; BUZZ
	map_object $6c, 2, 0 ; BUZZ
	map_object $01, 8, 9 ; DK_BARREL
	map_object $14, 0, 4 ; SNEEK
	map_object $01, 10, 1 ; COIN
	map_object $0f, 19, 2 ; MILL_PLATFORM
	map_object $16, 1, 2 ; REKOIL
	map_object $15, 0, 3 ; SNEEK
	map_object $1d, 8, 9 ; DK_BARREL
	map_object $01, 13, 8 ; BOOTY_BIRD
	map_object $1d, 10, 1 ; COIN
	map_object $05, 8, 9 ; DK_BARREL
	map_object $0f, 19, 2 ; MILL_PLATFORM
	map_object $01, 9, 4 ; 3 collectibles
	map_object $05, 19, 3 ; MILL_PLATFORM
	map_object $01, 19, 2 ; MILL_PLATFORM
	map_object $01, 19, 4 ; MILL_PLATFORM
	map_object $0d, 8, 9 ; DK_BARREL
	map_object $01, 7, 0 ; KONG_LETTER
	map_object $01, 7, 1 ; KONG_LETTER
	map_object $0a, 2, 0 ; BUZZ
	map_object $01, 9, 0 ; 1 collectible
	map_object $01, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $0a, 9, 2 ; 3 collectibles
	map_object $15, 1, 0 ; REKOIL
	map_object $15, 1, 0 ; REKOIL
	map_object $01, 8, 9 ; DK_BARREL
	map_object $13, 0, 4 ; SNEEK
	map_object $16, 16, 0 ; STEEL_KEG
	map_object $0f, 19, 1 ; MILL_PLATFORM
	map_object $16, 1, 3 ; REKOIL
	map_object $0a, 2, 5 ; BUZZ
	map_object $4e, 9, 0 ; 1 collectible
	map_object $01, 8, 20 ; ANIMAL_BARREL
	map_object $16, 8, 15 ; NO_ANIMAL_SIGN
	map_object $16, 1, 1 ; REKOIL
	map_object $5d, 8, 3 ; BONUS_BARREL
	map_object $01, 3, 0 ; BUZZ_VERTICAL
	map_object $1b, 9, 7 ; 6 collectibles
	map_object $01, 9, 14 ; 3 collectibles
	map_object $01, 7, 2 ; KONG_LETTER
	map_object $01, 19, 5 ; MILL_PLATFORM
	map_object $01, 19, 6 ; MILL_PLATFORM
	map_object $26, 19, 5 ; MILL_PLATFORM
	map_object $16, 14, 0 ; KRUSHA
	map_object $01, 15, 24 ; BARREL_CANNON
	map_object $01, 15, 4 ; BARREL_CANNON
	map_object $14, 1, 3 ; REKOIL
	map_object $01, 19, 1 ; MILL_PLATFORM
	map_object $1d, 15, 0 ; BARREL_CANNON
	map_object $01, 8, 21 ; STAR_BARREL
	map_object $01, 8, 5 ; BONUS_BARREL
	map_object $01, 17, 6 ; BARREL_CANNON
	map_object $01, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $15, 1, 1 ; REKOIL
	map_object $01, 19, 1 ; MILL_PLATFORM
	map_object $03, 7, 0 ; KONG_LETTER
	map_object $0c, 10, 4 ; KOIN
	map_object $01, 19, 3 ; MILL_PLATFORM
	map_object $5a, 19, 3 ; MILL_PLATFORM
	map_object $15, 24, 5 ; BRISTLES
	map_object $1d, 9, 2 ; 3 collectibles
	map_object $07, 9, 5 ; 2 collectibles

ObjectLayout_River:
	map_object $05, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $1a, 4, 0 ; NIKNAK
	map_object $01, 8, 1 ; BANANA_BUNCH
	map_object $60, 12, 1 ; KOCO
	map_object $36, 9, 14 ; 3 collectibles
	map_object $04, 4, 0 ; NIKNAK
	map_object $10, 0, 0 ; SNEEK
	map_object $2f, 9, 3 ; 3 collectibles
	map_object $25, 10, 1 ; COIN
	map_object $08, 7, 3 ; KONG_LETTER
	map_object $03, 8, 13 ; ANIMAL_BARREL
	map_object $2b, 8, 15 ; NO_ANIMAL_SIGN
	map_object $5f, 12, 1 ; KOCO
	map_object $09, 8, 9 ; DK_BARREL
	map_object $60, 8, 9 ; DK_BARREL
	map_object $60, 8, 8 ; STAR_BARREL
	map_object $1a, 9, 14 ; 3 collectibles
	map_object $1a, 9, 2 ; 3 collectibles
	map_object $1a, 9, 6 ; 6 collectibles
	map_object $09, 0, 4 ; SNEEK
	map_object $2b, 5, 1 ; KRIMP
	map_object $25, 12, 5 ; KOCO
	map_object $37, 12, 5 ; KOCO
	map_object $44, 4, 0 ; NIKNAK
	map_object $10, 8, 18 ; NO_ANIMAL_SIGN
	map_object $4b, 4, 0 ; NIKNAK
	map_object $1a, 17, 33 ; BARREL_CANNON
	map_object $36, 8, 2 ; BONUS_BARREL
	map_object $1a, 7, 1 ; KONG_LETTER
	map_object $1a, 7, 2 ; KONG_LETTER
	map_object $02, 8, 9 ; DK_BARREL
	map_object $60, 21, 2 ; LURCHIN
	map_object $1a, 9, 4 ; 3 collectibles
	map_object $34, 16, 0 ; STEEL_KEG
	map_object $0d, 0, 4 ; SNEEK
	map_object $1a, 9, 0 ; 1 collectible
	map_object $3f, 10, 1 ; COIN
	map_object $01, 4, 0 ; NIKNAK
	map_object $60, 9, 0 ; 1 collectible
	map_object $1a, 8, 2 ; BONUS_BARREL
	map_object $1a, 17, 25 ; BARREL_CANNON
	map_object $02, 3, 5 ; BUZZ_VERTICAL
	map_object $1a, 3, 3 ; BUZZ_VERTICAL
	map_object $01, 3, 3 ; BUZZ_VERTICAL
	map_object $1a, 8, 6 ; BONUS_BARREL
	map_object $1a, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $05, 10, 4 ; KOIN
	map_object $1a, 17, 36 ; BARREL_CANNON
	map_object $25, 15, 2 ; BARREL_CANNON
	map_object $48, 8, 11 ; EXTRA_LIFE_BALLOON
	map_object $1a, 7, 0 ; KONG_LETTER
	map_object $02, 7, 1 ; KONG_LETTER
	map_object $1a, 13, 2 ; BOOTY_BIRD
	map_object $53, 8, 2 ; BONUS_BARREL
	map_object $25, 8, 3 ; BONUS_BARREL
	map_object $25, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $25, 8, 11 ; EXTRA_LIFE_BALLOON
	map_object $37, 12, 1 ; KOCO
	map_object $02, 9, 0 ; 1 collectible
	map_object $1a, 15, 32 ; BARREL_CANNON
	map_object $1a, 17, 30 ; BARREL_CANNON
	map_object $03, 10, 1 ; COIN
	map_object $1a, 9, 3 ; 3 collectibles
	map_object $0d, 0, 4 ; SNEEK
	map_object $1a, 9, 8 ; 6 collectibles
	map_object $10, 8, 16 ; GOAL_FLAG
	map_object $36, 12, 5 ; KOCO
	map_object $1a, 8, 7 ; BONUS_BARREL
	map_object $01, 10, 4 ; KOIN
	map_object $11, 16, 0 ; STEEL_KEG
	map_object $1a, 17, 0 ; BARREL_CANNON
	map_object $1a, 17, 26 ; BARREL_CANNON
	map_object $02, 8, 8 ; STAR_BARREL
	map_object $60, 21, 1 ; LURCHIN
	map_object $11, 11, 1 ; KOBBLE
	map_object $36, 20, 0 ; BOUNTY_BASS
	map_object $3e, 20, 1 ; BOUNTY_BASS
	map_object $1a, 3, 0 ; BUZZ_VERTICAL
	map_object $1a, 15, 2 ; BARREL_CANNON
	map_object $1a, 9, 14 ; 3 collectibles
	map_object $10, 24, 0 ; BRISTLES
	map_object $11, 5, 0 ; KRIMP
	map_object $11, 26, 0 ; KRUMPLE
	map_object $1a, 4, 1 ; NIKNAK
	map_object $01, 4, 1 ; NIKNAK
	map_object $3e, 9, 10 ; 3 collectibles
	map_object $02, 3, 0 ; BUZZ_VERTICAL
	map_object $2f, 3, 0 ; BUZZ_VERTICAL
	map_object $0c, 24, 3 ; BRISTLES
	map_object $1a, 8, 9 ; DK_BARREL
	map_object $1a, 8, 1 ; BANANA_BUNCH
	map_object $48, 4, 0 ; NIKNAK
	map_object $1a, 17, 2 ; BARREL_CANNON
	map_object $1a, 10, 1 ; COIN
	map_object $2f, 3, 5 ; BUZZ_VERTICAL
	map_object $0c, 24, 6 ; BRISTLES
	map_object $25, 10, 1 ; COIN

ObjectLayout_Stilt:
	map_object $01, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $08, 8, 9 ; DK_BARREL
	map_object $01, 17, 6 ; BARREL_CANNON
	map_object $01, 9, 0 ; 1 collectible
	map_object $04, 11, 1 ; KOBBLE
	map_object $04, 0, 2 ; SNEEK
	map_object $6a, 9, 6 ; 6 collectibles
	map_object $03, 0, 2 ; SNEEK
	map_object $56, 7, 1 ; KONG_LETTER
	map_object $56, 9, 0 ; 1 collectible
	map_object $0b, 0, 4 ; SNEEK
	map_object $01, 8, 8 ; STAR_BARREL
	map_object $02, 11, 1 ; KOBBLE
	map_object $27, 0, 4 ; SNEEK
	map_object $1c, 11, 1 ; KOBBLE
	map_object $01, 15, 2 ; BARREL_CANNON
	map_object $0b, 16, 0 ; STEEL_KEG
	map_object $01, 17, 16 ; BARREL_CANNON
	map_object $00, 17, 6 ; BARREL_CANNON
	map_object $01, 9, 3 ; 3 collectibles
	map_object $01, 9, 4 ; 3 collectibles
	map_object $01, 4, 0 ; NIKNAK
	map_object $01, 8, 2 ; BONUS_BARREL
	map_object $03, 0, 5 ; SNEEK
	map_object $56, 9, 14 ; 3 collectibles
	map_object $01, 8, 9 ; DK_BARREL
	map_object $02, 0, 6 ; SNEEK
	map_object $3a, 10, 1 ; COIN
	map_object $56, 7, 0 ; KONG_LETTER
	map_object $01, 7, 1 ; KONG_LETTER
	map_object $1a, 17, 2 ; BARREL_CANNON
	map_object $72, 17, 33 ; BARREL_CANNON
	map_object $45, 9, 7 ; 6 collectibles
	map_object $45, 12, 2 ; KOCO
	map_object $4d, 12, 3 ; KOCO
	map_object $56, 12, 5 ; KOCO
	map_object $42, 12, 1 ; KOCO
	map_object $05, 0, 5 ; SNEEK
	map_object $42, 8, 15 ; NO_ANIMAL_SIGN
	map_object $01, 3, 2 ; BUZZ_VERTICAL
	map_object $03, 11, 1 ; KOBBLE
	map_object $4d, 21, 0 ; LURCHIN
	map_object $56, 21, 1 ; LURCHIN
	map_object $04, 11, 3 ; KOBBLE
	map_object $03, 11, 3 ; KOBBLE
	map_object $01, 8, 11 ; EXTRA_LIFE_BALLOON
	map_object $3a, 23, 0 ; KLASP
	map_object $04, 0, 5 ; SNEEK
	map_object $04, 16, 0 ; STEEL_KEG
	map_object $01, 17, 1 ; BARREL_CANNON
	map_object $01, 8, 3 ; BONUS_BARREL
	map_object $01, 9, 6 ; 6 collectibles
	map_object $3d, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $01, 17, 35 ; BARREL_CANNON
	map_object $01, 17, 25 ; BARREL_CANNON
	map_object $01, 17, 33 ; BARREL_CANNON
	map_object $50, 15, 2 ; BARREL_CANNON
	map_object $56, 9, 3 ; 3 collectibles
	map_object $56, 10, 1 ; COIN
IF !_PROTO
	map_object $02, 0, 5 ; SNEEK
ENDC
	map_object $1c, 0, 2 ; SNEEK
	map_object $01, 7, 0 ; KONG_LETTER
	map_object $03, 11, 0 ; KOBBLE
	map_object $3a, 9, 0 ; 1 collectible
	map_object $05, 11, 1 ; KOBBLE
	map_object $01, 9, 8 ; 6 collectibles
	map_object $49, 8, 2 ; BONUS_BARREL
	map_object $05, 0, 2 ; SNEEK
	map_object $03, 8, 10 ; WOODEN_BARREL
	map_object $01, 7, 2 ; KONG_LETTER
	map_object $02, 8, 3 ; BONUS_BARREL
	map_object $01, 7, 3 ; KONG_LETTER
	map_object $01, 10, 1 ; COIN
	map_object $01, 10, 4 ; KOIN
	map_object $17, 16, 0 ; STEEL_KEG
	map_object $01, 17, 1 ; BARREL_CANNON
	map_object $2e, 11, 1 ; KOBBLE
	map_object $0a, 0, 4 ; SNEEK
	map_object $01, 3, 0 ; BUZZ_VERTICAL
	map_object $3a, 9, 14 ; 3 collectibles
	map_object $01, 8, 1 ; BANANA_BUNCH
	map_object $01, 9, 2 ; 3 collectibles
	map_object $01, 9, 7 ; 6 collectibles
	map_object $6b, 9, 7 ; 6 collectibles
	map_object $60, 8, 7 ; BONUS_BARREL
	map_object $47, 8, 12 ; ANIMAL_BARREL
	map_object $1a, 17, 2 ; BARREL_CANNON
	map_object $1a, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $1a, 9, 0 ; 1 collectible
	map_object $4a, 8, 3 ; BONUS_BARREL
	map_object $3a, 3, 0 ; BUZZ_VERTICAL
	map_object $02, 0, 5 ; SNEEK
	map_object $4f, 12, 1 ; KOCO
	map_object $01, 15, 32 ; BARREL_CANNON
	map_object $01, 15, 35 ; BARREL_CANNON
	map_object $01, 8, 7 ; BONUS_BARREL
	map_object $03, 8, 16 ; GOAL_FLAG
	map_object $2a, 15, 32 ; BARREL_CANNON
	map_object $5a, 17, 2 ; BARREL_CANNON
	map_object $2e, 16, 0 ; STEEL_KEG
	map_object $3f, 8, 3 ; BONUS_BARREL
	map_object $3a, 23, 1 ; KLASP
	map_object $3a, 23, 2 ; KLASP
	map_object $3a, 23, 3 ; KLASP
	map_object $3a, 23, 0 ; KLASP
	map_object $3a, 23, 5 ; KLASP
	map_object $3a, 23, 4 ; KLASP
	map_object $3a, 23, 6 ; KLASP
	map_object $69, 9, 3 ; 3 collectibles
	map_object $56, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $1c, 11, 1 ; KOBBLE
	map_object $1f, 8, 9 ; DK_BARREL
	map_object $53, 15, 2 ; BARREL_CANNON
	map_object $50, 15, 2 ; BARREL_CANNON
	map_object $53, 15, 2 ; BARREL_CANNON
	map_object $42, 15, 0 ; BARREL_CANNON

ObjectLayout_Snow:
	map_object $4c, 8, 8 ; STAR_BARREL
	map_object $14, 7, 0 ; KONG_LETTER
	map_object $2f, 7, 1 ; KONG_LETTER
	map_object $01, 7, 2 ; KONG_LETTER
	map_object $13, 7, 3 ; KONG_LETTER
	map_object $50, 10, 4 ; KOIN
	map_object $07, 8, 16 ; GOAL_FLAG
	map_object $1b, 9, 4 ; 3 collectibles
	map_object $42, 3, 0 ; BUZZ_VERTICAL
	map_object $01, 18, 3 ; BARREL_CANNON
	map_object $01, 10, 1 ; COIN
	map_object $13, 5, 1 ; KRIMP
	map_object $3d, 15, 16 ; BARREL_CANNON
	map_object $3d, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $07, 6, 1 ; SKIDDA
	map_object $4a, 9, 14 ; 3 collectibles
	map_object $07, 5, 2 ; KRIMP
	map_object $07, 16, 0 ; STEEL_KEG
	map_object $03, 6, 0 ; SKIDDA
	map_object $3a, 7, 1 ; KONG_LETTER
	map_object $07, 5, 0 ; KRIMP
	map_object $4a, 8, 8 ; STAR_BARREL
	map_object $5b, 27, 1 ; LEMGUIN_SPAWNER
	map_object $5b, 27, 3 ; LEMGUIN_SPAWNER
	map_object $49, 9, 14 ; 3 collectibles
	map_object $06, 6, 5 ; SKIDDA
	map_object $4e, 7, 2 ; KONG_LETTER
	map_object $01, 9, 5 ; 2 collectibles
	map_object $0f, 16, 0 ; STEEL_KEG
	map_object $01, 9, 0 ; 1 collectible
	map_object $4a, 8, 9 ; DK_BARREL
	map_object $52, 9, 0 ; 1 collectible
	map_object $4a, 17, 18 ; BARREL_CANNON
	map_object $07, 8, 18 ; NO_ANIMAL_SIGN
	map_object $52, 9, 3 ; 3 collectibles
	map_object $01, 7, 1 ; KONG_LETTER
	map_object $16, 4, 0 ; NIKNAK
	map_object $04, 7, 0 ; KONG_LETTER
	map_object $07, 10, 1 ; COIN
	map_object $04, 3, 3 ; BUZZ_VERTICAL
	map_object $2d, 9, 3 ; 3 collectibles
	map_object $4c, 15, 3 ; BARREL_CANNON
	map_object $16, 4, 0 ; NIKNAK
	map_object $06, 9, 0 ; 1 collectible
	map_object $13, 9, 1 ; 3 collectibles
	map_object $03, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $01, 3, 0 ; BUZZ_VERTICAL
	map_object $01, 3, 1 ; BUZZ_VERTICAL
	map_object $4a, 7, 3 ; KONG_LETTER
	map_object $07, 34, 3 ; BLEAK
	map_object $01, 15, 38 ; BARREL_CANNON
	map_object $04, 6, 7 ; SKIDDA
	map_object $06, 14, 0 ; KRUSHA
	map_object $3d, 8, 2 ; BONUS_BARREL
	map_object $3d, 9, 0 ; 1 collectible
	map_object $3d, 15, 4 ; BARREL_CANNON
	map_object $3d, 15, 2 ; BARREL_CANNON
	map_object $3d, 8, 3 ; BONUS_BARREL
	map_object $3d, 3, 0 ; BUZZ_VERTICAL
	map_object $01, 9, 8 ; 6 collectibles
	map_object $27, 6, 2 ; SKIDDA
	map_object $26, 9, 3 ; 3 collectibles
	map_object $01, 8, 9 ; DK_BARREL
	map_object $4d, 8, 9 ; DK_BARREL
	map_object $30, 15, 2 ; BARREL_CANNON
	map_object $53, 17, 2 ; BARREL_CANNON
	map_object $07, 0, 0 ; SNEEK
	map_object $02, 9, 3 ; 3 collectibles
	map_object $05, 9, 4 ; 3 collectibles
	map_object $4e, 15, 33 ; BARREL_CANNON
	map_object $4a, 8, 5 ; BONUS_BARREL
	map_object $01, 9, 3 ; 3 collectibles
	map_object $01, 4, 0 ; NIKNAK
	map_object $4c, 15, 34 ; BARREL_CANNON
	map_object $4a, 8, 6 ; BONUS_BARREL
	map_object $14, 5, 1 ; KRIMP
	map_object $49, 4, 0 ; NIKNAK
	map_object $51, 9, 3 ; 3 collectibles
	map_object $4a, 10, 1 ; COIN
	map_object $07, 16, 0 ; STEEL_KEG
	map_object $5b, 27, 2 ; LEMGUIN_SPAWNER
	map_object $07, 5, 3 ; KRIMP
	map_object $07, 8, 25 ; TOBOGGAN
	map_object $03, 3, 2 ; BUZZ_VERTICAL
	map_object $01, 3, 2 ; BUZZ_VERTICAL
	map_object $03, 8, 9 ; DK_BARREL
	map_object $01, 3, 0 ; BUZZ_VERTICAL
	map_object $4e, 9, 3 ; 3 collectibles
	map_object $52, 9, 4 ; 3 collectibles
	map_object $5b, 27, 0 ; LEMGUIN_SPAWNER
	map_object $24, 9, 4 ; 3 collectibles
	map_object $32, 15, 2 ; BARREL_CANNON
	map_object $5e, 15, 2 ; BARREL_CANNON
	map_object $5e, 9, 14 ; 3 collectibles
	map_object $5e, 15, 0 ; BARREL_CANNON
	map_object $07, 9, 8 ; 6 collectibles
	map_object $06, 9, 14 ; 3 collectibles
	map_object $07, 3, 2 ; BUZZ_VERTICAL
	map_object $07, 34, 3 ; BLEAK

ObjectLayout_Tree:
	map_object $24, 0, 0 ; SNEEK
	map_object $26, 0, 6 ; SNEEK
	map_object $22, 0, 0 ; SNEEK
	map_object $30, 8, 18 ; NO_ANIMAL_SIGN
	map_object $08, 8, 20 ; ANIMAL_BARREL
	map_object $03, 15, 0 ; BARREL_CANNON
	map_object $03, 10, 4 ; KOIN
	map_object $23, 8, 16 ; GOAL_FLAG
	map_object $36, 9, 4 ; 3 collectibles
	map_object $08, 3, 0 ; BUZZ_VERTICAL
	map_object $08, 9, 6 ; 6 collectibles
	map_object $08, 9, 4 ; 3 collectibles
	map_object $08, 9, 3 ; 3 collectibles
	map_object $04, 8, 2 ; BONUS_BARREL
	map_object $02, 10, 1 ; COIN
	map_object $1e, 2, 5 ; BUZZ
	map_object $04, 9, 8 ; 6 collectibles
	map_object $03, 9, 14 ; 3 collectibles
	map_object $12, 7, 1 ; KONG_LETTER
	map_object $08, 7, 0 ; KONG_LETTER
	map_object $08, 4, 0 ; NIKNAK
	map_object $04, 3, 1 ; BUZZ_VERTICAL
	map_object $02, 3, 4 ; BUZZ_VERTICAL
	map_object $03, 2, 0 ; BUZZ
	map_object $03, 9, 0 ; 1 collectible
	map_object $23, 0, 6 ; SNEEK
	map_object $12, 24, 3 ; BRISTLES
	map_object $14, 25, 2 ; NID
	map_object $12, 25, 2 ; NID
	map_object $44, 9, 3 ; 3 collectibles
	map_object $5c, 0, 5 ; SNEEK
	map_object $03, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $4f, 3, 3 ; BUZZ_VERTICAL
	map_object $08, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $02, 7, 1 ; KONG_LETTER
	map_object $26, 25, 2 ; NID
	map_object $1b, 3, 3 ; BUZZ_VERTICAL
	map_object $26, 24, 0 ; BRISTLES
	map_object $20, 24, 0 ; BRISTLES
	map_object $1a, 9, 3 ; 3 collectibles
	map_object $26, 16, 0 ; STEEL_KEG
	map_object $08, 7, 3 ; KONG_LETTER
	map_object $08, 8, 6 ; BONUS_BARREL
	map_object $08, 9, 14 ; 3 collectibles
	map_object $1e, 9, 14 ; 3 collectibles
	map_object $08, 3, 4 ; BUZZ_VERTICAL
	map_object $24, 8, 18 ; NO_ANIMAL_SIGN
	map_object $4c, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $23, 0, 0 ; SNEEK
	map_object $47, 25, 0 ; NID
	map_object $14, 25, 1 ; NID
	map_object $20, 10, 1 ; COIN
	map_object $12, 8, 9 ; DK_BARREL
	map_object $08, 4, 1 ; NIKNAK
	map_object $08, 8, 2 ; BONUS_BARREL
	map_object $08, 8, 21 ; STAR_BARREL
	map_object $1f, 28, 2 ; VERTICAL_MOVER
	map_object $1f, 28, 4 ; VERTICAL_MOVER
	map_object $1f, 7, 0 ; KONG_LETTER
	map_object $1e, 28, 5 ; VERTICAL_MOVER
	map_object $5b, 24, 5 ; BRISTLES
	map_object $08, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $33, 8, 18 ; NO_ANIMAL_SIGN
	map_object $1b, 8, 9 ; DK_BARREL
	map_object $02, 8, 3 ; BONUS_BARREL
	map_object $27, 8, 16 ; GOAL_FLAG
	map_object $22, 25, 0 ; NID
	map_object $1e, 2, 0 ; BUZZ
	map_object $1f, 9, 2 ; 3 collectibles
	map_object $02, 9, 15 ; 6 collectibles
	map_object $02, 9, 2 ; 3 collectibles
	map_object $03, 9, 3 ; 3 collectibles
	map_object $08, 15, 0 ; BARREL_CANNON
	map_object $08, 15, 38 ; BARREL_CANNON
	map_object $47, 16, 0 ; STEEL_KEG
	map_object $08, 9, 2 ; 3 collectibles
	map_object $08, 8, 8 ; STAR_BARREL
	map_object $20, 25, 0 ; NID
	map_object $5d, 0, 6 ; SNEEK
	map_object $30, 0, 2 ; SNEEK
	map_object $08, 7, 2 ; KONG_LETTER
	map_object $1b, 2, 4 ; BUZZ
	map_object $08, 3, 2 ; BUZZ_VERTICAL
	map_object $27, 0, 0 ; SNEEK
	map_object $08, 9, 0 ; 1 collectible
	map_object $26, 25, 0 ; NID
	map_object $12, 0, 5 ; SNEEK
	map_object $04, 8, 9 ; DK_BARREL
	map_object $3b, 2, 5 ; BUZZ
	map_object $03, 8, 20 ; ANIMAL_BARREL
	map_object $27, 8, 18 ; NO_ANIMAL_SIGN
	map_object $08, 3, 4 ; BUZZ_VERTICAL
	map_object $59, 0, 5 ; SNEEK
	map_object $08, 8, 9 ; DK_BARREL
	map_object $5b, 24, 2 ; BRISTLES
	map_object $08, 2, 5 ; BUZZ
	map_object $04, 9, 4 ; 3 collectibles
	map_object $02, 9, 3 ; 3 collectibles
	map_object $1b, 4, 1 ; NIKNAK
	map_object $27, 0, 2 ; SNEEK
	map_object $2f, 2, 5 ; BUZZ
	map_object $08, 4, 1 ; NIKNAK
	map_object $02, 7, 2 ; KONG_LETTER
	map_object $08, 10, 4 ; KOIN
	map_object $02, 8, 3 ; BONUS_BARREL
	map_object $2c, 8, 20 ; ANIMAL_BARREL
	map_object $08, 3, 1 ; BUZZ_VERTICAL
	map_object $08, 3, 4 ; BUZZ_VERTICAL
	map_object $5c, 25, 2 ; NID
	map_object $08, 9, 7 ; 6 collectibles
	map_object $08, 13, 7 ; BOOTY_BIRD
	map_object $08, 17, 16 ; BARREL_CANNON
	map_object $02, 17, 16 ; BARREL_CANNON
	map_object $08, 8, 3 ; BONUS_BARREL
	map_object $08, 17, 33 ; BARREL_CANNON
	map_object $08, 7, 1 ; KONG_LETTER
	map_object $19, 8, 20 ; ANIMAL_BARREL
	map_object $27, 0, 5 ; SNEEK
	map_object $04, 29, 3 ; MINKY
	map_object $02, 29, 0 ; MINKY
	map_object $27, 34, 1 ; ARICH
	map_object $26, 8, 10 ; WOODEN_BARREL
	map_object $03, 2, 3 ; BUZZ
	map_object $03, 15, 16 ; BARREL_CANNON
	map_object $23, 25, 2 ; NID
	map_object $1b, 9, 14 ; 3 collectibles
	map_object $43, 7, 3 ; KONG_LETTER

ObjectLayout_Cliff:
	map_object $49, 10, 0 ; COIN_2
	map_object $31, 16, 0 ; STEEL_KEG
	map_object $02, 8, 16 ; GOAL_FLAG
	map_object $49, 17, 24 ; BARREL_CANNON
	map_object $49, 8, 8 ; STAR_BARREL
	map_object $4a, 8, 9 ; DK_BARREL
	map_object $4b, 7, 0 ; KONG_LETTER
	map_object $4b, 7, 1 ; KONG_LETTER
	map_object $4a, 9, 14 ; 3 collectibles
	map_object $10, 9, 2 ; 3 collectibles
	map_object $4b, 3, 0 ; BUZZ_VERTICAL
	map_object $03, 26, 1 ; KRUMPLE
	map_object $45, 9, 3 ; 3 collectibles
	map_object $49, 9, 8 ; 6 collectibles
	map_object $2d, 0, 8 ; SNEEK
	map_object $4a, 8, 2 ; BONUS_BARREL
	map_object $02, 11, 2 ; KOBBLE
	map_object $1e, 23, 2 ; KLASP
	map_object $1e, 3, 3 ; BUZZ_VERTICAL
	map_object $4a, 8, 3 ; BONUS_BARREL
	map_object $4b, 9, 2 ; 3 collectibles
	map_object $03, 5, 0 ; KRIMP
	map_object $4b, 3, 4 ; BUZZ_VERTICAL
	map_object $1e, 7, 3 ; KONG_LETTER
	map_object $1e, 9, 1 ; 3 collectibles
	map_object $4b, 2, 6 ; BUZZ
	map_object $4a, 17, 16 ; BARREL_CANNON
	map_object $2d, 0, 8 ; SNEEK
	map_object $33, 8, 2 ; BONUS_BARREL
	map_object $4b, 7, 2 ; KONG_LETTER
	map_object $4b, 17, 7 ; BARREL_CANNON
	map_object $4b, 17, 6 ; BARREL_CANNON
	map_object $4a, 33, 0 ; KOPTER
	map_object $4b, 33, 0 ; KOPTER
	map_object $4b, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $4b, 14, 0 ; KRUSHA
	map_object $03, 24, 1 ; BRISTLES
	map_object $33, 7, 2 ; KONG_LETTER
	map_object $49, 7, 3 ; KONG_LETTER
	map_object $1e, 3, 2 ; BUZZ_VERTICAL
	map_object $4a, 9, 0 ; 1 collectible
	map_object $02, 11, 1 ; KOBBLE
	map_object $10, 3, 0 ; BUZZ_VERTICAL
	map_object $4a, 10, 1 ; COIN
	map_object $4a, 9, 7 ; 6 collectibles
	map_object $3f, 8, 3 ; BONUS_BARREL
	map_object $4b, 10, 0 ; COIN_2
	map_object $03, 16, 0 ; STEEL_KEG
	map_object $10, 2, 0 ; BUZZ
	map_object $03, 14, 0 ; KRUSHA
	map_object $1e, 23, 0 ; KLASP
	map_object $4a, 2, 0 ; BUZZ
	map_object $1e, 23, 5 ; KLASP
	map_object $1e, 23, 0 ; KLASP
	map_object $4b, 4, 0 ; NIKNAK
	map_object $03, 1, 1 ; REKOIL
	map_object $4b, 17, 2 ; BARREL_CANNON
	map_object $4a, 17, 3 ; BARREL_CANNON
	map_object $4a, 17, 36 ; BARREL_CANNON
	map_object $0c, 9, 2 ; 3 collectibles
	map_object $1e, 23, 1 ; KLASP
	map_object $4b, 17, 4 ; BARREL_CANNON
	map_object $4b, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $4b, 3, 1 ; BUZZ_VERTICAL
	map_object $1e, 2, 1 ; BUZZ
	map_object $4a, 3, 3 ; BUZZ_VERTICAL
	map_object $03, 8, 16 ; GOAL_FLAG
	map_object $25, 9, 0 ; 1 collectible
	map_object $4b, 10, 4 ; KOIN

ObjectLayout_Falls:
	map_object $12, 8, 16 ; GOAL_FLAG
	map_object $08, 3, 3 ; BUZZ_VERTICAL
	map_object $02, 3, 2 ; BUZZ_VERTICAL
	map_object $03, 3, 1 ; BUZZ_VERTICAL
	map_object $03, 3, 2 ; BUZZ_VERTICAL
	map_object $08, 3, 2 ; BUZZ_VERTICAL
	map_object $08, 2, 5 ; BUZZ
	map_object $08, 17, 0 ; BARREL_CANNON
	map_object $12, 0, 0 ; SNEEK
	map_object $08, 13, 2 ; BOOTY_BIRD
	map_object $08, 31, 0 ; BOOSTER_BARREL
	map_object $08, 32, 0 ; STEERABLE_BARREL
	map_object $02, 31, 0 ; BOOSTER_BARREL
	map_object $02, 31, 0 ; BOOSTER_BARREL
	map_object $0c, 17, 16 ; BARREL_CANNON
	map_object $08, 9, 2 ; 3 collectibles
	map_object $08, 7, 1 ; KONG_LETTER
	map_object $0a, 7, 0 ; KONG_LETTER
	map_object $08, 8, 9 ; DK_BARREL
	map_object $12, 11, 1 ; KOBBLE
	map_object $01, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $03, 10, 1 ; COIN
	map_object $02, 3, 4 ; BUZZ_VERTICAL
	map_object $08, 31, 1 ; BOOSTER_BARREL
	map_object $12, 16, 0 ; STEEL_KEG
	map_object $08, 31, 2 ; BOOSTER_BARREL
	map_object $12, 24, 2 ; BRISTLES
	map_object $12, 7, 2 ; KONG_LETTER
	map_object $08, 31, 3 ; BOOSTER_BARREL
	map_object $03, 31, 3 ; BOOSTER_BARREL
	map_object $12, 26, 1 ; KRUMPLE
	map_object $08, 9, 14 ; 3 collectibles
	map_object $08, 32, 4 ; STEERABLE_BARREL
	map_object $08, 32, 7 ; STEERABLE_BARREL
	map_object $03, 32, 7 ; STEERABLE_BARREL
	map_object $0a, 10, 4 ; KOIN
	map_object $08, 32, 8 ; STEERABLE_BARREL
	map_object $02, 32, 4 ; STEERABLE_BARREL
	map_object $0c, 32, 4 ; STEERABLE_BARREL
	map_object $04, 32, 9 ; STEERABLE_BARREL
	map_object $02, 8, 3 ; BONUS_BARREL
	map_object $08, 32, 12 ; STEERABLE_BARREL
	map_object $08, 9, 7 ; 6 collectibles
	map_object $03, 32, 5 ; STEERABLE_BARREL
	map_object $03, 17, 6 ; BARREL_CANNON
	map_object $08, 17, 6 ; BARREL_CANNON
	map_object $08, 15, 0 ; BARREL_CANNON
	map_object $25, 8, 26 ; ANIMAL_BARREL
	map_object $0b, 31, 2 ; BOOSTER_BARREL
	map_object $13, 11, 2 ; KOBBLE
	map_object $03, 33, 1 ; KOPTER
	map_object $0b, 33, 2 ; KOPTER
	map_object $08, 31, 3 ; BOOSTER_BARREL
	map_object $08, 31, 4 ; BOOSTER_BARREL
	map_object $03, 10, 4 ; KOIN
	map_object $09, 32, 13 ; STEERABLE_BARREL
	map_object $03, 17, 38 ; BARREL_CANNON
	map_object $0a, 9, 7 ; 6 collectibles
	map_object $0b, 9, 14 ; 3 collectibles
	map_object $06, 24, 5 ; BRISTLES
	map_object $12, 11, 3 ; KOBBLE
	map_object $12, 0, 4 ; SNEEK
	map_object $0b, 17, 16 ; BARREL_CANNON
	map_object $0a, 9, 12 ; 3 collectibles
	map_object $08, 3, 4 ; BUZZ_VERTICAL
	map_object $01, 4, 0 ; NIKNAK
	map_object $08, 3, 0 ; BUZZ_VERTICAL
	map_object $08, 2, 1 ; BUZZ
	map_object $08, 4, 1 ; NIKNAK
	map_object $08, 17, 38 ; BARREL_CANNON
	map_object $0a, 19, 0 ; MILL_PLATFORM
	map_object $08, 2, 0 ; BUZZ
	map_object $12, 0, 6 ; SNEEK
	map_object $08, 9, 4 ; 3 collectibles
	map_object $08, 8, 2 ; BONUS_BARREL
	map_object $08, 4, 0 ; NIKNAK
	map_object $08, 9, 0 ; 1 collectible
	map_object $0a, 9, 0 ; 1 collectible
	map_object $0c, 9, 0 ; 1 collectible
	map_object $0b, 31, 1 ; BOOSTER_BARREL
	map_object $0b, 31, 2 ; BOOSTER_BARREL
	map_object $02, 9, 0 ; 1 collectible
	map_object $08, 8, 8 ; STAR_BARREL
	map_object $08, 8, 13 ; ANIMAL_BARREL
	map_object $08, 9, 15 ; 6 collectibles
	map_object $12, 8, 18 ; NO_ANIMAL_SIGN
	map_object $08, 8, 3 ; BONUS_BARREL
	map_object $04, 10, 4 ; KOIN
	map_object $08, 9, 8 ; 6 collectibles
	map_object $08, 7, 3 ; KONG_LETTER
	map_object $08, 32, 1 ; STEERABLE_BARREL
	map_object $08, 32, 5 ; STEERABLE_BARREL
	map_object $08, 32, 6 ; STEERABLE_BARREL
	map_object $02, 32, 4 ; STEERABLE_BARREL
	map_object $02, 32, 0 ; STEERABLE_BARREL
	map_object $02, 3, 0 ; BUZZ_VERTICAL
	map_object $13, 1, 3 ; REKOIL
	map_object $08, 32, 9 ; STEERABLE_BARREL
	map_object $08, 32, 10 ; STEERABLE_BARREL
	map_object $08, 31, 4 ; BOOSTER_BARREL
	map_object $08, 3, 3 ; BUZZ_VERTICAL
	map_object $08, 31, 2 ; BOOSTER_BARREL
	map_object $02, 32, 11 ; STEERABLE_BARREL
	map_object $08, 32, 11 ; STEERABLE_BARREL
	map_object $03, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $03, 32, 6 ; STEERABLE_BARREL
	map_object $22, 0, 4 ; SNEEK
	map_object $11, 26, 1 ; KRUMPLE
	map_object $11, 0, 0 ; SNEEK
	map_object $08, 3, 0 ; BUZZ_VERTICAL
	map_object $13, 14, 0 ; KRUSHA
	map_object $13, 11, 2 ; KOBBLE
	map_object $0b, 9, 0 ; 1 collectible
	map_object $0b, 8, 9 ; DK_BARREL
	map_object $08, 30, 0 ; CRUMBLING_PLATFORM
	map_object $02, 30, 0 ; CRUMBLING_PLATFORM
	map_object $01, 30, 0 ; CRUMBLING_PLATFORM
	map_object $04, 30, 0 ; CRUMBLING_PLATFORM
	map_object $08, 8, 21 ; STAR_BARREL
	map_object $03, 17, 0 ; BARREL_CANNON
	map_object $03, 8, 26 ; ANIMAL_BARREL
	map_object $13, 8, 15 ; NO_ANIMAL_SIGN
	map_object $12, 26, 1 ; KRUMPLE
	map_object $08, 7, 0 ; KONG_LETTER
	map_object $08, 32, 13 ; STEERABLE_BARREL
	map_object $08, 9, 12 ; 3 collectibles
IF !_PROTO
	map_object $03, 17, 39 ; BARREL_CANNON
ENDC

ObjectLayout_Cave:
	map_object $44, 7, 0 ; KONG_LETTER
	map_object $44, 7, 1 ; KONG_LETTER
	map_object $01, 7, 2 ; KONG_LETTER
	map_object $3e, 7, 3 ; KONG_LETTER
	map_object $01, 8, 2 ; BONUS_BARREL
	map_object $01, 8, 3 ; BONUS_BARREL
	map_object $0c, 10, 4 ; KOIN
	map_object $02, 8, 21 ; STAR_BARREL
	map_object $01, 2, 0 ; BUZZ
	map_object $02, 2, 5 ; BUZZ
	map_object $09, 3, 2 ; BUZZ_VERTICAL
	map_object $08, 1, 3 ; REKOIL
	map_object $01, 17, 3 ; BARREL_CANNON
	map_object $01, 17, 4 ; BARREL_CANNON
	map_object $01, 10, 1 ; COIN
	map_object $08, 1, 1 ; REKOIL
	map_object $01, 17, 1 ; BARREL_CANNON
	map_object $02, 7, 3 ; KONG_LETTER
	map_object $01, 21, 1 ; LURCHIN
	map_object $01, 8, 1 ; BANANA_BUNCH
	map_object $01, 12, 1 ; KOCO
	map_object $02, 12, 5 ; KOCO
	map_object $02, 21, 1 ; LURCHIN
	map_object $09, 14, 0 ; KRUSHA
	map_object $01, 35, 8 ; BLINKING_BARREL_CANNON
	map_object $02, 8, 3 ; BONUS_BARREL
	map_object $01, 35, 11 ; BLINKING_BARREL_CANNON
	map_object $01, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $0c, 35, 0 ; BLINKING_BARREL_CANNON
	map_object $01, 35, 9 ; BLINKING_BARREL_CANNON
	map_object $03, 35, 9 ; BLINKING_BARREL_CANNON
	map_object $02, 35, 0 ; BLINKING_BARREL_CANNON
	map_object $04, 3, 2 ; BUZZ_VERTICAL
	map_object $09, 26, 1 ; KRUMPLE
	map_object $01, 35, 10 ; BLINKING_BARREL_CANNON
	map_object $01, 17, 38 ; BARREL_CANNON
	map_object $01, 35, 11 ; BLINKING_BARREL_CANNON
	map_object $08, 5, 0 ; KRIMP
	map_object $02, 35, 7 ; BLINKING_BARREL_CANNON
	map_object $08, 24, 2 ; BRISTLES
	map_object $01, 9, 7 ; 6 collectibles
	map_object $01, 9, 14 ; 3 collectibles
	map_object $01, 2, 6 ; BUZZ
	map_object $06, 3, 2 ; BUZZ_VERTICAL
	map_object $0d, 3, 2 ; BUZZ_VERTICAL
	map_object $05, 3, 2 ; BUZZ_VERTICAL
	map_object $08, 24, 2 ; BRISTLES
	map_object $08, 26, 0 ; KRUMPLE
	map_object $17, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $00, 8, 8 ; STAR_BARREL
	map_object $02, 8, 9 ; DK_BARREL
	map_object $08, 8, 16 ; GOAL_FLAG
	map_object $01, 17, 2 ; BARREL_CANNON
	map_object $09, 8, 18 ; NO_ANIMAL_SIGN
	map_object $01, 8, 13 ; ANIMAL_BARREL
	map_object $04, 31, 2 ; BOOSTER_BARREL
	map_object $01, 9, 0 ; 1 collectible
	map_object $01, 2, 5 ; BUZZ
	map_object $08, 16, 0 ; STEEL_KEG
	map_object $01, 3, 3 ; BUZZ_VERTICAL
	map_object $04, 3, 0 ; BUZZ_VERTICAL
	map_object $01, 8, 9 ; DK_BARREL
	map_object $01, 20, 1 ; BOUNTY_BASS
	map_object $01, 17, 0 ; BARREL_CANNON
	map_object $01, 17, 39 ; BARREL_CANNON
	map_object $0c, 14, 2 ; KUCHUKA
	map_object $01, 17, 37 ; BARREL_CANNON
	map_object $02, 8, 20 ; ANIMAL_BARREL
	map_object $01, 35, 8 ; BLINKING_BARREL_CANNON
	map_object $01, 35, 10 ; BLINKING_BARREL_CANNON
	map_object $01, 3, 4 ; BUZZ_VERTICAL
	map_object $01, 9, 15 ; 6 collectibles
	map_object $01, 9, 2 ; 3 collectibles
	map_object $01, 17, 33 ; BARREL_CANNON
	map_object $08, 0, 3 ; SNEEK
	map_object $09, 26, 0 ; KRUMPLE
	map_object $09, 9, 0 ; 1 collectible
	map_object $08, 24, 1 ; BRISTLES
	map_object $0c, 14, 1 ; KUCHUKA
	map_object $04, 9, 9 ; 3 collectibles
	map_object $02, 9, 0 ; 1 collectible
	map_object $01, 33, 0 ; KOPTER
	map_object $1d, 17, 25 ; BARREL_CANNON
	map_object $03, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $05, 8, 2 ; BONUS_BARREL
	map_object $2f, 3, 5 ; BUZZ_VERTICAL
	map_object $27, 3, 3 ; BUZZ_VERTICAL
	map_object $01, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $08, 0, 1 ; SNEEK
	map_object $08, 11, 1 ; KOBBLE
	map_object $01, 9, 6 ; 6 collectibles
	map_object $08, 0, 5 ; SNEEK
	map_object $08, 5, 2 ; KRIMP
	map_object $02, 8, 8 ; STAR_BARREL
	map_object $01, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $01, 34, 4 ; K_ROOL
	map_object $44, 8, 13 ; ANIMAL_BARREL

ObjectLayout_Jungle:
	map_object $08, 8, 8 ; STAR_BARREL
	map_object $19, 8, 16 ; GOAL_FLAG
	map_object $11, 7, 0 ; KONG_LETTER
	map_object $01, 7, 1 ; KONG_LETTER
	map_object $11, 7, 2 ; KONG_LETTER
	map_object $01, 7, 3 ; KONG_LETTER
	map_object $10, 8, 9 ; DK_BARREL
	map_object $01, 8, 3 ; BONUS_BARREL
	map_object $25, 3, 0 ; BUZZ_VERTICAL
	map_object $1a, 24, 1 ; BRISTLES
	map_object $25, 10, 1 ; COIN
	map_object $25, 8, 1 ; BANANA_BUNCH
	map_object $25, 3, 2 ; BUZZ_VERTICAL
	map_object $19, 0, 5 ; SNEEK
	map_object $19, 9, 0 ; 1 collectible
	map_object $01, 9, 0 ; 1 collectible
	map_object $08, 4, 0 ; NIKNAK
	map_object $10, 36, 0 ; BAZUKA
	map_object $10, 10, 1 ; COIN
	map_object $1a, 1, 3 ; REKOIL
	map_object $10, 36, 1 ; BAZUKA
	map_object $08, 8, 3 ; BONUS_BARREL
	map_object $01, 15, 37 ; BARREL_CANNON
	map_object $01, 15, 6 ; BARREL_CANNON
	map_object $13, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $13, 8, 1 ; BANANA_BUNCH
	map_object $10, 3, 2 ; BUZZ_VERTICAL
	map_object $08, 17, 33 ; BARREL_CANNON
	map_object $0d, 3, 0 ; BUZZ_VERTICAL
	map_object $19, 5, 2 ; KRIMP
	map_object $05, 8, 9 ; DK_BARREL
	map_object $0a, 17, 32 ; BARREL_CANNON
	map_object $10, 17, 33 ; BARREL_CANNON
	map_object $10, 8, 26 ; ANIMAL_BARREL
	map_object $13, 8, 20 ; ANIMAL_BARREL
	map_object $12, 2, 1 ; BUZZ
	map_object $1d, 8, 8 ; STAR_BARREL
	map_object $08, 4, 1 ; NIKNAK
	map_object $12, 18, 3 ; BARREL_CANNON
	map_object $10, 7, 1 ; KONG_LETTER
	map_object $13, 3, 0 ; BUZZ_VERTICAL
	map_object $09, 2, 0 ; BUZZ
	map_object $1a, 8, 15 ; NO_ANIMAL_SIGN
IF !_PROTO
	map_object $25, 7, 2 ; KONG_LETTER
	map_object $12, 9, 11 ; 3 collectibles
	map_object $09, 15, 0 ; BARREL_CANNON
	map_object $09, 17, 7 ; BARREL_CANNON
ENDC
	map_object $13, 8, 2 ; BONUS_BARREL
	map_object $2a, 0, 4 ; SNEEK
	map_object $2d, 0, 4 ; SNEEK
	map_object $19, 11, 1 ; KOBBLE
	map_object $01, 9, 3 ; 3 collectibles
	map_object $19, 14, 0 ; KRUSHA
	map_object $09, 9, 0 ; 1 collectible
	map_object $05, 9, 0 ; 1 collectible
	map_object $08, 17, 17 ; BARREL_CANNON
	map_object $13, 15, 2 ; BARREL_CANNON
	map_object $3b, 15, 2 ; BARREL_CANNON
	map_object $12, 15, 1 ; BARREL_CANNON
	map_object $05, 15, 1 ; BARREL_CANNON
	map_object $3c, 9, 0 ; 1 collectible
	map_object $1a, 1, 1 ; REKOIL
	map_object $10, 9, 13 ; 1 collectible
	map_object $10, 10, 4 ; KOIN
	map_object $19, 16, 0 ; STEEL_KEG
	map_object $11, 9, 8 ; 6 collectibles
	map_object $10, 9, 14 ; 3 collectibles
	map_object $01, 17, 2 ; BARREL_CANNON
	map_object $01, 17, 35 ; BARREL_CANNON
	map_object $13, 15, 4 ; BARREL_CANNON
	map_object $13, 15, 0 ; BARREL_CANNON
	map_object $3c, 17, 16 ; BARREL_CANNON
	map_object $1c, 9, 0 ; 1 collectible
	map_object $25, 3, 2 ; BUZZ_VERTICAL
	map_object $11, 10, 1 ; COIN
	map_object $13, 8, 2 ; BONUS_BARREL
	map_object $14, 9, 0 ; 1 collectible
	map_object $13, 9, 0 ; 1 collectible
	map_object $19, 8, 15 ; NO_ANIMAL_SIGN
	map_object $11, 7, 3 ; KONG_LETTER
	map_object $1a, 26, 1 ; KRUMPLE
	map_object $01, 15, 1 ; BARREL_CANNON
	map_object $25, 3, 2 ; BUZZ_VERTICAL
	map_object $1a, 24, 2 ; BRISTLES
	map_object $25, 9, 0 ; 1 collectible
	map_object $3a, 8, 3 ; BONUS_BARREL
	map_object $12, 3, 0 ; BUZZ_VERTICAL

ObjectLayout_Machine:
	map_object $0b, 8, 27 ; GOAL_FLAG
	map_object $0b, 36, 0 ; BAZUKA
	map_object $03, 37, 0 ; KARBINE
	map_object $4e, 7, 0 ; KONG_LETTER
	map_object $03, 7, 1 ; KONG_LETTER
	map_object $01, 7, 2 ; KONG_LETTER
	map_object $03, 7, 3 ; KONG_LETTER
	map_object $03, 8, 2 ; BONUS_BARREL
	map_object $0c, 16, 0 ; STEEL_KEG
	map_object $01, 8, 8 ; STAR_BARREL
	map_object $01, 8, 21 ; STAR_BARREL
	map_object $01, 17, 24 ; BARREL_CANNON
	map_object $03, 9, 0 ; 1 collectible
	map_object $13, 11, 1 ; KOBBLE
	map_object $03, 2, 1 ; BUZZ
	map_object $03, 17, 8 ; BARREL_CANNON
	map_object $03, 17, 39 ; BARREL_CANNON
	map_object $24, 17, 1 ; BARREL_CANNON
	map_object $25, 17, 7 ; BARREL_CANNON
	map_object $03, 17, 35 ; BARREL_CANNON
	map_object $03, 37, 1 ; KARBINE
	map_object $0b, 36, 1 ; BAZUKA
	map_object $01, 17, 16 ; BARREL_CANNON
	map_object $03, 17, 37 ; BARREL_CANNON
	map_object $4e, 23, 1 ; KLASP
	map_object $01, 7, 0 ; KONG_LETTER
	map_object $01, 7, 1 ; KONG_LETTER
	map_object $13, 16, 0 ; STEEL_KEG
	map_object $03, 17, 32 ; BARREL_CANNON
	map_object $0b, 9, 14 ; 3 collectibles
	map_object $13, 14, 0 ; KRUSHA
	map_object $1c, 9, 4 ; 3 collectibles
	map_object $03, 17, 2 ; BARREL_CANNON
	map_object $03, 4, 0 ; NIKNAK
	map_object $03, 17, 4 ; BARREL_CANNON
	map_object $58, 9, 0 ; 1 collectible
	map_object $01, 3, 3 ; BUZZ_VERTICAL
	map_object $03, 8, 9 ; DK_BARREL
	map_object $03, 9, 3 ; 3 collectibles
	map_object $2c, 19, 1 ; MILL_PLATFORM
	map_object $01, 9, 3 ; 3 collectibles
	map_object $2c, 19, 3 ; MILL_PLATFORM
	map_object $03, 2, 5 ; BUZZ
	map_object $04, 15, 6 ; BARREL_CANNON
	map_object $19, 15, 6 ; BARREL_CANNON
	map_object $1a, 9, 0 ; 1 collectible
	map_object $2e, 15, 38 ; BARREL_CANNON
	map_object $10, 23, 5 ; KLASP
	map_object $03, 17, 34 ; BARREL_CANNON
	map_object $03, 17, 1 ; BARREL_CANNON
	map_object $32, 19, 2 ; MILL_PLATFORM
	map_object $57, 17, 32 ; BARREL_CANNON
	map_object $03, 34, 2 ; KAOS
	map_object $5c, 24, 1 ; BRISTLES
IF !_PROTO
	map_object $01, 9, 4 ; 3 collectibles
	map_object $2d, 8, 2 ; BONUS_BARREL
ENDC
	map_object $03, 8, 3 ; BONUS_BARREL
	map_object $03, 8, 21 ; STAR_BARREL
	map_object $01, 8, 9 ; DK_BARREL
	map_object $07, 10, 1 ; COIN
	map_object $01, 8, 13 ; ANIMAL_BARREL
	map_object $13, 8, 18 ; NO_ANIMAL_SIGN
	map_object $03, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $0b, 10, 4 ; KOIN
	map_object $13, 1, 1 ; REKOIL
	map_object $03, 15, 36 ; BARREL_CANNON
	map_object $13, 24, 1 ; BRISTLES
	map_object $13, 26, 0 ; KRUMPLE
	map_object $03, 19, 2 ; MILL_PLATFORM
	map_object $0d, 0, 7 ; SNEEK
	map_object $03, 3, 4 ; BUZZ_VERTICAL
	map_object $13, 0, 6 ; SNEEK
	map_object $24, 17, 35 ; BARREL_CANNON
	map_object $03, 19, 4 ; MILL_PLATFORM
	map_object $03, 37, 4 ; KARBINE_FOLLOWER
	map_object $03, 19, 0 ; MILL_PLATFORM
	map_object $01, 17, 39 ; BARREL_CANNON
	map_object $18, 19, 1 ; MILL_PLATFORM
	map_object $03, 18, 3 ; BARREL_CANNON
	map_object $01, 19, 0 ; MILL_PLATFORM
	map_object $01, 37, 1 ; KARBINE
	map_object $01, 37, 0 ; KARBINE
	map_object $03, 19, 1 ; MILL_PLATFORM
	map_object $03, 8, 5 ; BONUS_BARREL
	map_object $25, 19, 2 ; MILL_PLATFORM
	map_object $13, 24, 2 ; BRISTLES
	map_object $03, 17, 33 ; BARREL_CANNON
	map_object $03, 7, 2 ; KONG_LETTER
	map_object $03, 3, 1 ; BUZZ_VERTICAL
	map_object $03, 10, 1 ; COIN
	map_object $4e, 23, 4 ; KLASP
	map_object $4e, 3, 0 ; BUZZ_VERTICAL
	map_object $03, 9, 4 ; 3 collectibles
	map_object $0b, 14, 1 ; KUCHUKA
	map_object $4e, 9, 14 ; 3 collectibles
	map_object $03, 9, 2 ; 3 collectibles
	map_object $18, 17, 32 ; BARREL_CANNON
	map_object $2c, 15, 0 ; BARREL_CANNON
	map_object $1a, 15, 2 ; BARREL_CANNON
	map_object $1a, 15, 4 ; BARREL_CANNON
	map_object $1a, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $1a, 10, 1 ; COIN
	map_object $01, 17, 24 ; BARREL_CANNON
	map_object $09, 8, 27 ; GOAL_FLAG
IF !_PROTO
	map_object $4c, 15, 6 ; BARREL_CANNON
	map_object $38, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
ENDC

ObjectLayout_Tube:
	map_object $0d, 8, 9 ; DK_BARREL
	map_object $16, 8, 2 ; BONUS_BARREL
	map_object $16, 8, 8 ; STAR_BARREL
	map_object $1e, 8, 27 ; GOAL_FLAG
	map_object $1e, 8, 3 ; BONUS_BARREL
	map_object $16, 8, 20 ; ANIMAL_BARREL
	map_object $16, 3, 0 ; BUZZ_VERTICAL
	map_object $0e, 3, 0 ; BUZZ_VERTICAL
	map_object $17, 21, 1 ; LURCHIN
	map_object $0e, 21, 1 ; LURCHIN
	map_object $1a, 12, 5 ; KOCO
	map_object $1f, 10, 1 ; COIN
	map_object $12, 8, 1 ; BANANA_BUNCH
	map_object $13, 8, 1 ; BANANA_BUNCH
	map_object $1e, 8, 19 ; NO_ANIMAL_SIGN
	map_object $16, 10, 4 ; KOIN
	map_object $13, 21, 1 ; LURCHIN
	map_object $16, 9, 0 ; 1 collectible
	map_object $3d, 3, 2 ; BUZZ_VERTICAL
	map_object $5b, 3, 2 ; BUZZ_VERTICAL
	map_object $3d, 9, 3 ; 3 collectibles
	map_object $59, 9, 3 ; 3 collectibles
	map_object $13, 3, 5 ; BUZZ_VERTICAL
	map_object $12, 2, 3 ; BUZZ
	map_object $59, 9, 3 ; 3 collectibles
	map_object $06, 0, 0 ; SNEEK
	map_object $1e, 8, 25 ; TOBOGGAN
	map_object $12, 17, 4 ; BARREL_CANNON
	map_object $1e, 17, 2 ; BARREL_CANNON
	map_object $22, 17, 4 ; BARREL_CANNON
	map_object $1e, 9, 0 ; 1 collectible
	map_object $16, 8, 9 ; DK_BARREL
	map_object $38, 17, 4 ; BARREL_CANNON
	map_object $5b, 3, 2 ; BUZZ_VERTICAL
	map_object $5c, 3, 2 ; BUZZ_VERTICAL
	map_object $1e, 10, 1 ; COIN
	map_object $16, 3, 2 ; BUZZ_VERTICAL
	map_object $04, 3, 2 ; BUZZ_VERTICAL
	map_object $5a, 9, 12 ; 3 collectibles
	map_object $54, 3, 2 ; BUZZ_VERTICAL
	map_object $3c, 17, 33 ; BARREL_CANNON
	map_object $0f, 3, 2 ; BUZZ_VERTICAL
	map_object $1f, 5, 1 ; KRIMP
	map_object $1f, 3, 2 ; BUZZ_VERTICAL
	map_object $1e, 34, 4 ; K_ROOL
	map_object $1e, 3, 2 ; BUZZ_VERTICAL
	map_object $15, 17, 2 ; BARREL_CANNON
	map_object $17, 17, 2 ; BARREL_CANNON
	map_object $1e, 8, 9 ; DK_BARREL
	map_object $12, 7, 0 ; KONG_LETTER
	map_object $1e, 7, 2 ; KONG_LETTER
	map_object $13, 7, 1 ; KONG_LETTER
	map_object $15, 7, 3 ; KONG_LETTER
	map_object $16, 20, 0 ; BOUNTY_BASS
	map_object $22, 9, 4 ; 3 collectibles
	map_object $23, 9, 3 ; 3 collectibles
	map_object $1e, 16, 0 ; STEEL_KEG
	map_object $12, 15, 36 ; BARREL_CANNON
	map_object $13, 15, 36 ; BARREL_CANNON
	map_object $1e, 12, 2 ; KOCO
	map_object $16, 12, 5 ; KOCO
	map_object $34, 21, 1 ; LURCHIN
	map_object $52, 21, 1 ; LURCHIN
	map_object $12, 21, 1 ; LURCHIN
	map_object $05, 0, 0 ; SNEEK
	map_object $55, 3, 4 ; BUZZ_VERTICAL
	map_object $51, 3, 4 ; BUZZ_VERTICAL
	map_object $1e, 11, 2 ; KOBBLE
	map_object $1b, 9, 4 ; 3 collectibles
	map_object $1e, 5, 1 ; KRIMP
	map_object $16, 3, 4 ; BUZZ_VERTICAL
	map_object $35, 3, 0 ; BUZZ_VERTICAL
	map_object $15, 17, 8 ; BARREL_CANNON
	map_object $1f, 7, 1 ; KONG_LETTER
	map_object $1e, 7, 0 ; KONG_LETTER
	map_object $00, 4, 0 ; NIKNAK
	map_object $23, 18, 3 ; BARREL_CANNON
	map_object $1f, 8, 2 ; BONUS_BARREL
	map_object $38, 8, 3 ; BONUS_BARREL
	map_object $1e, 15, 4 ; BARREL_CANNON
	map_object $67, 3, 2 ; BUZZ_VERTICAL
	map_object $3f, 9, 4 ; 3 collectibles
	map_object $3d, 3, 2 ; BUZZ_VERTICAL
	map_object $3e, 3, 2 ; BUZZ_VERTICAL
	map_object $5e, 9, 3 ; 3 collectibles
	map_object $0e, 17, 4 ; BARREL_CANNON
	map_object $1e, 7, 3 ; KONG_LETTER
	map_object $1e, 7, 2 ; KONG_LETTER
	map_object $12, 8, 20 ; ANIMAL_BARREL
	map_object $2d, 15, 3 ; BARREL_CANNON
IF !_PROTO
	map_object $01, 15, 7 ; BARREL_CANNON
	map_object $05, 15, 6 ; BARREL_CANNON
ENDC

BonusObjectLayout_Coral:
	map_object $08, 8, 14 ; ANIMAL_BARREL
	map_object $07, 20, 0 ; BOUNTY_BASS
	map_object $08, 12, 1 ; KOCO
	map_object $08, 10, 3 ; BONUS_STAGE_COIN
	map_object $08, 9, 14 ; 3 collectibles
	map_object $1e, 9, 14 ; 3 collectibles
	map_object $08, 9, 2 ; 3 collectibles
	map_object $08, 3, 0 ; BUZZ_VERTICAL
	map_object $06, 21, 0 ; LURCHIN
	map_object $1e, 21, 0 ; LURCHIN
	map_object $06, 8, 17 ; EXIT_TRIGGER
	map_object $08, 9, 3 ; 3 collectibles
	map_object $08, 9, 4 ; 3 collectibles
	map_object $06, 9, 14 ; 3 collectibles
	map_object $18, 9, 2 ; 3 collectibles
	map_object $13, 9, 2 ; 3 collectibles
	map_object $08, 8, 17 ; EXIT_TRIGGER
	map_object $08, 9, 1 ; 3 collectibles
	map_object $08, 21, 1 ; LURCHIN
	map_object $15, 22, 3 ; BAZZA_SPAWNER
	map_object $07, 8, 19 ; NO_ANIMAL_SIGN
	map_object $08, 9, 8 ; 6 collectibles
	map_object $25, 22, 17 ; BAZZA_SPAWNER
	map_object $08, 21, 2 ; LURCHIN
	map_object $08, 9, 7 ; 6 collectibles
	map_object $08, 9, 0 ; 1 collectible
	map_object $08, 9, 12 ; 3 collectibles
	map_object $1f, 12, 5 ; KOCO
	map_object $1f, 20, 1 ; BOUNTY_BASS
	map_object $06, 12, 2 ; KOCO
	map_object $06, 10, 3 ; BONUS_STAGE_COIN
	map_object $08, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN

BonusObjectLayout_Mill:
	map_object $12, 0, 4 ; SNEEK
	map_object $01, 3, 0 ; BUZZ_VERTICAL
	map_object $15, 16, 0 ; STEEL_KEG
	map_object $0d, 1, 0 ; REKOIL
	map_object $16, 0, 2 ; SNEEK
	map_object $0d, 10, 3 ; BONUS_STAGE_COIN
	map_object $01, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $01, 9, 8 ; 6 collectibles
	map_object $0a, 9, 2 ; 3 collectibles
	map_object $15, 1, 0 ; REKOIL
	map_object $01, 9, 4 ; 3 collectibles
	map_object $04, 10, 3 ; BONUS_STAGE_COIN
	map_object $0a, 3, 0 ; BUZZ_VERTICAL
	map_object $15, 1, 3 ; REKOIL
	map_object $0a, 2, 0 ; BUZZ
	map_object $05, 9, 14 ; 3 collectibles
	map_object $01, 9, 0 ; 1 collectible
	map_object $01, 8, 1 ; BANANA_BUNCH
	map_object $0c, 9, 14 ; 3 collectibles
	map_object $16, 11, 0 ; KOBBLE
	map_object $0e, 9, 8 ; 6 collectibles
	map_object $0d, 9, 14 ; 3 collectibles
	map_object $0d, 8, 17 ; EXIT_TRIGGER
	map_object $0f, 19, 3 ; MILL_PLATFORM
	map_object $01, 18, 3 ; BARREL_CANNON
	map_object $01, 10, 3 ; BONUS_STAGE_COIN
	map_object $15, 8, 18 ; NO_ANIMAL_SIGN
	map_object $05, 18, 0 ; BARREL_CANNON
	map_object $16, 8, 18 ; NO_ANIMAL_SIGN
IF !_PROTO
	map_object $15, 0, 0 ; SNEEK
ENDC

BonusObjectLayout_River:
	map_object $60, 12, 1 ; KOCO
	map_object $03, 10, 3 ; BONUS_STAGE_COIN
	map_object $11, 1, 0 ; REKOIL
	map_object $60, 8, 14 ; ANIMAL_BARREL
	map_object $25, 8, 19 ; NO_ANIMAL_SIGN
	map_object $1a, 8, 1 ; BANANA_BUNCH
	map_object $5f, 9, 14 ; 3 collectibles
	map_object $60, 9, 14 ; 3 collectibles
	map_object $1a, 4, 0 ; NIKNAK
	map_object $1a, 10, 3 ; BONUS_STAGE_COIN
	map_object $03, 3, 0 ; BUZZ_VERTICAL
	map_object $1a, 9, 0 ; 1 collectible
	map_object $1a, 3, 0 ; BUZZ_VERTICAL
	map_object $03, 3, 5 ; BUZZ_VERTICAL
	map_object $02, 4, 0 ; NIKNAK
	map_object $08, 4, 0 ; NIKNAK
	map_object $01, 9, 14 ; 3 collectibles
	map_object $09, 8, 17 ; EXIT_TRIGGER
	map_object $02, 8, 9 ; DK_BARREL
	map_object $25, 12, 5 ; KOCO
	map_object $60, 12, 5 ; KOCO
	map_object $11, 8, 18 ; NO_ANIMAL_SIGN
	map_object $02, 3, 0 ; BUZZ_VERTICAL
	map_object $1a, 9, 3 ; 3 collectibles
	map_object $02, 9, 3 ; 3 collectibles
	map_object $10, 0, 0 ; SNEEK
	map_object $60, 10, 3 ; BONUS_STAGE_COIN
	map_object $60, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $25, 12, 1 ; KOCO

BonusObjectLayout_Stilt:
	map_object $46, 12, 0 ; KOCO_VERTICAL
	map_object $42, 12, 0 ; KOCO_VERTICAL
	map_object $67, 10, 3 ; BONUS_STAGE_COIN
	map_object $01, 18, 2 ; BARREL_CANNON
	map_object $01, 9, 2 ; 3 collectibles
	map_object $01, 9, 3 ; 3 collectibles
	map_object $01, 9, 4 ; 3 collectibles
	map_object $01, 9, 7 ; 6 collectibles
	map_object $1d, 0, 4 ; SNEEK
	map_object $06, 0, 0 ; SNEEK
	map_object $01, 9, 0 ; 1 collectible
	map_object $01, 8, 17 ; EXIT_TRIGGER
	map_object $01, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $06, 10, 3 ; BONUS_STAGE_COIN
	map_object $2d, 0, 4 ; SNEEK
	map_object $01, 2, 0 ; BUZZ
IF !_PROTO
	map_object $76, 9, 14 ; 3 collectibles
ENDC
	map_object $01, 9, 8 ; 6 collectibles
	map_object $01, 9, 6 ; 6 collectibles
	map_object $01, 9, 14 ; 3 collectibles
	map_object $01, 13, 4 ; BOOTY_BIRD
	map_object $02, 8, 10 ; WOODEN_BARREL
	map_object $05, 0, 5 ; SNEEK
	map_object $04, 0, 0 ; SNEEK
	map_object $1d, 0, 2 ; SNEEK
	map_object $04, 26, 0 ; KRUMPLE
	map_object $56, 9, 7 ; 6 collectibles
	map_object $56, 9, 14 ; 3 collectibles
	map_object $3d, 9, 2 ; 3 collectibles
	map_object $01, 9, 15 ; 6 collectibles
	map_object $19, 9, 14 ; 3 collectibles
	map_object $45, 12, 1 ; KOCO
	map_object $02, 0, 5 ; SNEEK

BonusObjectLayout_Snow:
	map_object $4a, 10, 3 ; BONUS_STAGE_COIN
	map_object $03, 9, 3 ; 3 collectibles
	map_object $04, 9, 4 ; 3 collectibles
	map_object $13, 9, 14 ; 3 collectibles
	map_object $14, 9, 8 ; 6 collectibles
	map_object $03, 6, 0 ; SKIDDA
	map_object $23, 6, 0 ; SKIDDA
	map_object $26, 6, 0 ; SKIDDA
	map_object $14, 9, 14 ; 3 collectibles
	map_object $2d, 9, 3 ; 3 collectibles
	map_object $07, 5, 0 ; KRIMP
	map_object $04, 3, 5 ; BUZZ_VERTICAL
	map_object $07, 8, 18 ; NO_ANIMAL_SIGN
	map_object $1b, 9, 4 ; 3 collectibles
	map_object $01, 17, 6 ; BARREL_CANNON
	map_object $4b, 17, 0 ; BARREL_CANNON
	map_object $06, 5, 1 ; KRIMP
	map_object $01, 10, 3 ; BONUS_STAGE_COIN
	map_object $07, 26, 0 ; KRUMPLE
	map_object $07, 14, 0 ; KRUSHA
	map_object $01, 3, 0 ; BUZZ_VERTICAL
	map_object $5b, 27, 1 ; LEMGUIN_SPAWNER
	map_object $07, 8, 25 ; TOBOGGAN
	map_object $13, 9, 14 ; 3 collectibles
	map_object $01, 3, 2 ; BUZZ_VERTICAL
	map_object $07, 8, 10 ; WOODEN_BARREL

BonusObjectLayout_Tree:
	map_object $42, 25, 4 ; NID
	map_object $45, 25, 0 ; NID
	map_object $04, 9, 2 ; 3 collectibles
	map_object $02, 9, 2 ; 3 collectibles
	map_object $08, 9, 2 ; 3 collectibles
	map_object $08, 10, 3 ; BONUS_STAGE_COIN
	map_object $1f, 9, 2 ; 3 collectibles
	map_object $1e, 2, 0 ; BUZZ
	map_object $08, 3, 4 ; BUZZ_VERTICAL
	map_object $03, 2, 1 ; BUZZ
	map_object $1b, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $03, 7, 0 ; KONG_LETTER
	map_object $23, 25, 0 ; NID
	map_object $23, 25, 1 ; NID
	map_object $23, 25, 0 ; NID
	map_object $23, 25, 3 ; NID
	map_object $14, 25, 2 ; NID
	map_object $03, 2, 0 ; BUZZ
	map_object $03, 2, 5 ; BUZZ
	map_object $08, 3, 0 ; BUZZ_VERTICAL
	map_object $02, 29, 0 ; MINKY
	map_object $04, 29, 3 ; MINKY
	map_object $45, 25, 2 ; NID
	map_object $08, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $08, 3, 0 ; BUZZ_VERTICAL
	map_object $03, 9, 0 ; 1 collectible
	map_object $08, 9, 0 ; 1 collectible
	map_object $23, 8, 18 ; NO_ANIMAL_SIGN
	map_object $20, 8, 18 ; NO_ANIMAL_SIGN
	map_object $21, 8, 22 ; INVISIBLE_NO_ANIMAL_SIGN
	map_object $08, 8, 20 ; ANIMAL_BARREL
	map_object $04, 10, 3 ; BONUS_STAGE_COIN
	map_object $23, 25, 4 ; NID
	map_object $14, 25, 1 ; NID
	map_object $12, 25, 1 ; NID
	map_object $08, 9, 8 ; 6 collectibles
	map_object $08, 9, 14 ; 3 collectibles
	map_object $1e, 2, 5 ; BUZZ
	map_object $5c, 0, 5 ; SNEEK
	map_object $08, 10, 3 ; BONUS_STAGE_COIN

BonusObjectLayout_Cliff:
	map_object $1e, 23, 0 ; KLASP
	map_object $1e, 23, 1 ; KLASP
	map_object $1e, 23, 4 ; KLASP
	map_object $1e, 9, 14 ; 3 collectibles
	map_object $49, 10, 3 ; BONUS_STAGE_COIN
	map_object $1e, 9, 0 ; 1 collectible
	map_object $10, 2, 0 ; BUZZ
	map_object $49, 2, 5 ; BUZZ
	map_object $2d, 0, 6 ; SNEEK
	map_object $49, 33, 1 ; KOPTER
IF !_PROTO
	map_object $25, 10, 3 ; BONUS_STAGE_COIN
ENDC
	map_object $02, 0, 6 ; SNEEK
	map_object $02, 16, 0 ; STEEL_KEG
	map_object $03, 5, 0 ; KRIMP
	map_object $49, 3, 0 ; BUZZ_VERTICAL
	map_object $4b, 9, 0 ; 1 collectible
	map_object $10, 9, 0 ; 1 collectible
	map_object $4a, 18, 0 ; BARREL_CANNON
	map_object $00, 19, 1 ; MILL_PLATFORM

BonusObjectLayout_Falls:
	map_object $08, 32, 0 ; STEERABLE_BARREL
	map_object $08, 9, 0 ; 1 collectible
	map_object $08, 3, 2 ; BUZZ_VERTICAL
	map_object $08, 3, 3 ; BUZZ_VERTICAL
	map_object $08, 10, 3 ; BONUS_STAGE_COIN
	map_object $08, 31, 0 ; BOOSTER_BARREL
	map_object $08, 30, 0 ; CRUMBLING_PLATFORM
	map_object $0b, 10, 3 ; BONUS_STAGE_COIN
	map_object $09, 30, 1 ; BOOSTER_BARREL
	map_object $08, 30, 3 ; BOOSTER_BARREL
	map_object $08, 30, 4 ; BOOSTER_BARREL
	map_object $08, 30, 5 ; BOOSTER_BARREL
	map_object $08, 30, 6 ; STEERABLE_BARREL
	map_object $08, 32, 4 ; STEERABLE_BARREL
	map_object $08, 32, 2 ; STEERABLE_BARREL
	map_object $00, 32, 13 ; STEERABLE_BARREL
	map_object $0a, 31, 0 ; BOOSTER_BARREL
	map_object $02, 17, 0 ; BARREL_CANNON
	map_object $0a, 9, 15 ; 6 collectibles
	map_object $0b, 9, 4 ; 3 collectibles
	map_object $08, 9, 15 ; 6 collectibles
	map_object $08, 17, 22 ; BARREL_CANNON
	map_object $08, 18, 0 ; BARREL_CANNON
	map_object $08, 17, 18 ; BARREL_CANNON
	map_object $08, 17, 31 ; BARREL_CANNON
	map_object $01, 31, 3 ; BOOSTER_BARREL
	map_object $08, 17, 23 ; BARREL_CANNON
	map_object $08, 32, 3 ; STEERABLE_BARREL
	map_object $08, 9, 10 ; 3 collectibles
IF !_PROTO
	map_object $08, 17, 39 ; BARREL_CANNON
ENDC

BonusObjectLayout_Cave:
	map_object $08, 1, 1 ; REKOIL
	map_object $01, 33, 0 ; KOPTER
	map_object $01, 33, 1 ; KOPTER
	map_object $17, 10, 3 ; BONUS_STAGE_COIN
	map_object $01, 30, 0 ; CRUMBLING_PLATFORM
	map_object $01, 3, 2 ; BUZZ_VERTICAL
	map_object $01, 9, 0 ; 1 collectible
	map_object $01, 10, 1 ; COIN
	map_object $03, 9, 2 ; 3 collectibles
	map_object $04, 9, 2 ; 3 collectibles
	map_object $01, 17, 3 ; BARREL_CANNON
	map_object $01, 17, 4 ; BARREL_CANNON
	map_object $01, 17, 2 ; BARREL_CANNON
	map_object $01, 17, 0 ; BARREL_CANNON
	map_object $01, 17, 33 ; BARREL_CANNON
	map_object $45, 14, 1 ; KUCHUKA
	map_object $01, 17, 37 ; BARREL_CANNON
	map_object $0c, 35, 9 ; BLINKING_BARREL_CANNON
	map_object $03, 3, 2 ; BUZZ_VERTICAL
	map_object $01, 3, 3 ; BUZZ_VERTICAL
	map_object $01, 10, 3 ; BONUS_STAGE_COIN
	map_object $04, 10, 3 ; BONUS_STAGE_COIN
	map_object $0c, 8, 13 ; ANIMAL_BARREL
	map_object $01, 3, 1 ; BUZZ_VERTICAL
	map_object $08, 8, 18 ; NO_ANIMAL_SIGN
	map_object $01, 9, 0 ; 1 collectible
	map_object $0c, 14, 2 ; KUCHUKA
	map_object $0c, 14, 1 ; KUCHUKA
	map_object $04, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $03, 8, 9 ; DK_BARREL
	map_object $01, 18, 3 ; BARREL_CANNON
	map_object $0c, 35, 9 ; BLINKING_BARREL_CANNON
	map_object $02, 10, 3 ; BONUS_STAGE_COIN
	map_object $04, 3, 2 ; BUZZ_VERTICAL

BonusObjectLayout_Jungle:
	map_object $19, 10, 3 ; BONUS_STAGE_COIN
	map_object $25, 9, 1 ; 3 collectibles
	map_object $01, 9, 4 ; 3 collectibles
	map_object $12, 3, 0 ; BUZZ_VERTICAL
	map_object $12, 3, 1 ; BUZZ_VERTICAL
	map_object $13, 3, 4 ; BUZZ_VERTICAL
	map_object $10, 17, 32 ; BARREL_CANNON
	map_object $25, 3, 4 ; BUZZ_VERTICAL
	map_object $3d, 17, 6 ; BARREL_CANNON
	map_object $13, 9, 0 ; 1 collectible
	map_object $12, 9, 0 ; 1 collectible
	map_object $12, 17, 0 ; BARREL_CANNON
	map_object $09, 17, 0 ; BARREL_CANNON
	map_object $08, 17, 39 ; BARREL_CANNON
	map_object $12, 30, 0 ; CRUMBLING_PLATFORM
	map_object $10, 10, 3 ; BONUS_STAGE_COIN
	map_object $16, 9, 4 ; 3 collectibles
	map_object $25, 9, 0 ; 1 collectible
	map_object $10, 36, 0 ; BAZUKA
	map_object $10, 36, 1 ; BAZUKA
	map_object $08, 17, 37 ; BARREL_CANNON
	map_object $09, 17, 36 ; BARREL_CANNON
	map_object $12, 17, 4 ; BARREL_CANNON
	map_object $12, 17, 6 ; BARREL_CANNON
	map_object $25, 3, 0 ; BUZZ_VERTICAL
	map_object $02, 10, 3 ; BONUS_STAGE_COIN
	map_object $3d, 17, 7 ; BARREL_CANNON
	map_object $13, 17, 0 ; BARREL_CANNON

BonusObjectLayout_Machine:
	map_object $03, 9, 0 ; 1 collectible
	map_object $03, 37, 4 ; KARBINE_FOLLOWER
	map_object $03, 37, 0 ; KARBINE
	map_object $0b, 10, 3 ; BONUS_STAGE_COIN
	map_object $03, 9, 8 ; 6 collectibles
	map_object $03, 9, 14 ; 3 collectibles
	map_object $03, 18, 2 ; BARREL_CANNON
	map_object $03, 17, 0 ; BARREL_CANNON
	map_object $0b, 9, 14 ; 3 collectibles
	map_object $0b, 36, 1 ; BAZUKA
	map_object $03, 37, 0 ; KARBINE
	map_object $0b, 14, 2 ; KUCHUKA
	map_object $04, 36, 0 ; BAZUKA
	map_object $07, 36, 1 ; BAZUKA
	map_object $01, 8, 20 ; ANIMAL_BARREL
	map_object $03, 8, 0 ; EXTRA_LIFE_BALLOON
	map_object $03, 17, 6 ; BARREL_CANNON
	map_object $03, 17, 1 ; BARREL_CANNON
	map_object $03, 17, 7 ; BARREL_CANNON
	map_object $03, 17, 2 ; BARREL_CANNON
	map_object $03, 17, 33 ; BARREL_CANNON
	map_object $13, 1, 3 ; REKOIL
	map_object $13, 0, 2 ; SNEEK
	map_object $03, 13, 4 ; BOOTY_BIRD
	map_object $03, 9, 2 ; 3 collectibles
	map_object $13, 8, 15 ; NO_ANIMAL_SIGN
	map_object $13, 0, 8 ; SNEEK
	map_object $03, 31, 0 ; BOOSTER_BARREL
	map_object $13, 0, 5 ; SNEEK
	map_object $03, 3, 1 ; BUZZ_VERTICAL
	map_object $03, 3, 0 ; BUZZ_VERTICAL

BonusObjectLayout_Tube:
	map_object $1e, 8, 25 ; TOBOGGAN
	map_object $17, 10, 3 ; BONUS_STAGE_COIN
	map_object $1e, 8, 15 ; NO_ANIMAL_SIGN
	map_object $14, 9, 1 ; 3 collectibles
	map_object $1f, 9, 14 ; 3 collectibles
	map_object $16, 3, 2 ; BUZZ_VERTICAL
	map_object $16, 14, 1 ; KUCHUKA
	map_object $17, 14, 2 ; KUCHUKA
	map_object $16, 10, 3 ; BONUS_STAGE_COIN
	map_object $12, 18, 3 ; BARREL_CANNON
	map_object $12, 9, 2 ; 3 collectibles
	map_object $13, 9, 2 ; 3 collectibles
	map_object $15, 12, 2 ; KOCO
	map_object $16, 12, 5 ; KOCO
	map_object $16, 18, 3 ; BARREL_CANNON
	map_object $15, 18, 3 ; BARREL_CANNON
	map_object $1e, 9, 0 ; 1 collectible
	map_object $16, 8, 13 ; ANIMAL_BARREL
	map_object $16, 3, 0 ; BUZZ_VERTICAL
	map_object $16, 3, 4 ; BUZZ_VERTICAL
	map_object $17, 8, 20 ; ANIMAL_BARREL
	map_object $17, 8, 9 ; DK_BARREL
IF _PROTO
	db $83, $c5, $0c ; filler
ELIF _JP
	db $00, $00, $00, $00, $00, $00 ; filler
ENDC

SpriteSet_00:
	object OBJ_SNEEK, 14, 0,  1, 1, -1, 1 ; 0
	object OBJ_SNEEK, 14, 0,  1, 1, -2, 2 ; 1
	object OBJ_SNEEK, 14, 0,  1 ; 2
	object OBJ_SNEEK, 14, 0 ; 3
	object OBJ_SNEEK, 14, 0,  1, 2, -1, 1 ; 4
	object OBJ_SNEEK, 14, 0,  0, 3 ; 5
	object OBJ_SNEEK, 14, 0,  1, 3 ; 6
	object OBJ_SNEEK, 14, 0,  1, 1, 0, 1 ; 7
	object OBJ_SNEEK, 14, 0,  0, 1, -1 ; 8

SpriteSet_01:
	object OBJ_REKOIL, 14, 0,  1, 0, $ba ; 0
	object OBJ_REKOIL, 14, 0,  1, 1, $ba, $19 ; 1
	object OBJ_REKOIL, 14, 0,  0, 0, $ba ; 2
	object OBJ_REKOIL, 14, 0,  0, 1, $ba, $19 ; 3

SpriteSet_02:
	object OBJ_BUZZ, 14, 10,  1, 1, -1, 1 ; 0
	object OBJ_BUZZ, 14, 10,  1, 1, -2, 2 ; 1
	object OBJ_BUZZ, 14, 10,  1, 0, -2, 2 ; 2
	object OBJ_BUZZ, 14, 10,  0, 0, -2, 2 ; 3
	object OBJ_BUZZ, 14, 10,  1, 1 ; 4
	object OBJ_BUZZ, 14, 10,  0, 1, -1, 1 ; 5
	object OBJ_BUZZ, 14, 10,  1, 1, -1 ; 6

SpriteSet_03:
	object OBJ_BUZZ_VERTICAL, 14, 10,  1, 0, -1, 1, -8, 8 ; 0
	object OBJ_BUZZ_VERTICAL, 14, 10,  1, 0, -2, 2, -8, 8 ; 1
	object OBJ_BUZZ_VERTICAL, 14, 10,  1 ; 2
	object OBJ_BUZZ_VERTICAL, 14, 10 ; 3
	object OBJ_BUZZ_VERTICAL, 14, 10,  0, 0, -1, 1, -8, 8 ; 4
	object OBJ_BUZZ_VERTICAL, 14, 10,  1, 0, -1, 0, -8, 8 ; 5

SpriteSet_04:
	object OBJ_NIKNAK, 14, 4,  1 ; 0
	object OBJ_NIKNAK, 14, 4 ; 1

SpriteSet_05:
	object OBJ_KRIMP, 30, 12,  1, 2, -1, 1 ; 0
	object OBJ_KRIMP, 30, 22,  1, 2, 0, 1 ; 1
	object OBJ_KRIMP, 30, 12,  1, 2, -2, 2 ; 2
	object OBJ_KRIMP, 30, 22,  0, 2, 0, 1 ; 3
	object OBJ_KRIMP, 30, 12,  1, 1, -1, 1 ; 4
	object OBJ_KRIMP, 30, 12,  1, 1, -2, 2 ; 5

SpriteSet_06:
	object OBJ_SKIDDA, 30, 0,  1, 2, 0, 1 ; 0
	object OBJ_SKIDDA, 30, 0,  1, 2, -1, 1 ; 1
	object OBJ_SKIDDA, 30, 0,  0, 2, -2, 1 ; 2
	object OBJ_SKIDDA, 30, 0,  1, 2, -1, 2 ; 3
	object OBJ_SKIDDA, 30, 0,  1 ; 4
	object OBJ_SKIDDA, 30, 0,  0, 3 ; 5
	object OBJ_SKIDDA, 30, 0,  1, 2, -1 ; 6
	object OBJ_SKIDDA, 30, 0,  0, 2, -1 ; 7

SpriteSet_07:
	object OBJ_KONG_LETTER, 14, 14 ; 0
	object OBJ_KONG_LETTER, 14, 14,  1 ; 1
	object OBJ_KONG_LETTER, 14, 14,  2 ; 2
	object OBJ_KONG_LETTER, 14, 14,  3 ; 3

SpriteSet_08:
	object OBJ_EXTRA_LIFE_BALLOON, 14, 14 ; 0
	object OBJ_BANANA_BUNCH, 14, 14 ; 1
	object OBJ_BONUS_BARREL, 14, 14 ; 2
	object OBJ_BONUS_BARREL, 14, 14,  1 ; 3
	object OBJ_BONUS_BARREL, 14, 14,  2 ; 4
	object OBJ_BONUS_BARREL, 14, 14,  0, $80 ; 5
	object OBJ_BONUS_BARREL, 14, 14,  1, $80 ; 6
	object OBJ_BONUS_BARREL, 14, 14,  2, $80 ; 7
	object OBJ_STAR_BARREL, 14, 14 ; 8
	object OBJ_DK_BARREL, 14, 14 ; 9
	object OBJ_WOODEN_BARREL, 14, 0 ; 10
	object OBJ_EXTRA_LIFE_BALLOON, 14, 14,  $80 ; 11
	object OBJ_ANIMAL_BARREL, 14, 14,  4 ; 12
	object OBJ_ANIMAL_BARREL, 14, 14,  5 ; 13
	object OBJ_ANIMAL_BARREL, 14, 14,  $14 ; 14
	object OBJ_NO_ANIMAL_SIGN, 14, 0,  1, $ff ; 15
	object OBJ_GOAL_FLAG, 14, 10,  1 ; 16
	object OBJ_EXIT_TRIGGER, 14, 30,  3 ; 17
	object OBJ_NO_ANIMAL_SIGN, 14, 0,  0, $ff ; 18
	object OBJ_NO_ANIMAL_SIGN, 14, 26,  0, $ff ; 19
	object OBJ_ANIMAL_BARREL, 14, 14,  3 ; 20
	object OBJ_STAR_BARREL, 14, 14,  1 ; 21
	object OBJ_INVISIBLE_NO_ANIMAL_SIGN, 14, 0,  0, $ff ; 22
	object OBJ_ANIMAL_BARREL, 14, 14,  7 ; 23
	object OBJ_TOBOGGAN_RIDER, 14, 14 ; 24
	object OBJ_TOBOGGAN, 14, 14 ; 25
	object OBJ_ANIMAL_BARREL, 14, 14,  2 ; 26
	object OBJ_GOAL_FLAG, 14, 20,  1 ; 27

SpriteSet_09:
	collectibles 16, 16 ; 0
	collectibles 4, 0,  16, 0,  26, 0 ; 1
	collectibles 14, 4,  14, 16,  14, 26 ; 2
	collectibles 4, 26,  16, 16,  26, 4 ; 3
	collectibles 4, 4,  16, 16,  26, 26 ; 4
	collectibles 8, 8,  24, 24 ; 5
	collectibles 16, 26,  16, 4,  28, 4,  2, 4,  8, 16,  24, 16 ; 6
	collectibles 4, 16,  26, 16,  26, 28,  26, 2,  16, 8,  16, 24 ; 7
	collectibles 26, 16,  4, 16,  4, 28,  4, 2,  16, 8,  16, 24 ; 8
	collectibles 4, 8,  16, 12,  26, 20 ; 9
	collectibles 26, 8,  16, 12,  4, 20 ; 10
	collectibles 4, 4,  12, 16,  16, 26 ; 11
	collectibles 26, 4,  20, 16,  16, 26 ; 12
	collectibles 0, 16 ; 13
	collectibles 4, 20,  16, 20,  26, 20 ; 14
	collectibles 16, 4,  16, 26,  28, 26,  2, 26,  8, 16,  24, 16 ; 15

SpriteSet_10:
	object OBJ_COIN_2, 14, 14,  2 ; 0
	object OBJ_COIN, 14, 14 ; 1
	object OBJ_COIN, 14, 14,  1 ; 2
	object OBJ_BONUS_STAGE_COIN, 14, 14,  1 ; 3
	object OBJ_KOIN, 14, 0 ; 4

SpriteSet_11:
	object OBJ_KOBBLE, 30, 0,  1 ; 0
	object OBJ_KOBBLE, 30, 0,  0, 3 ; 1
	object OBJ_KOBBLE, 30, 0,  1, 3 ; 2
	object OBJ_KOBBLE, 30, 0,  1, 1, -1, 1 ; 3
	object OBJ_KOBBLE, 30, 0 ; 4

SpriteSet_12:
	object OBJ_KOCO_VERTICAL, 14, 0,  1 ; 0
	object OBJ_KOCO, 14, 0,  1, 1, -1, 1 ; 1
	object OBJ_KOCO, 14, 0,  1, 1, -2, 2 ; 2
	object OBJ_KOCO, 14, 0,  1 ; 3
	object OBJ_KOCO, 14, 0 ; 4
	object OBJ_KOCO, 14, 0,  0, 1, -1, 1 ; 5
	object OBJ_KOCO_VERTICAL, 14, 0 ; 6

SpriteSet_13:
	object OBJ_BOOTY_BIRD, 14, 0,  1, 0, 3 ; 0
	object OBJ_BOOTY_BIRD, 14, 0,  1, 0, 6 ; 1
	object OBJ_BOOTY_BIRD, 14, 0,  1, 0, 9 ; 2
	object OBJ_BOOTY_BIRD, 14, 0,  1, 0, $0c ; 3
	object OBJ_BOOTY_BIRD, 14, 0,  1, 0, $0f ; 4
	object OBJ_BOOTY_BIRD, 14, 0,  1, 0, $15 ; 5
	object OBJ_BOOTY_BIRD_WALKER, 14, 0,  1, 1, -1, 1 ; 6
	object OBJ_BOOTY_BIRD, 14, 0,  0, 0, 6 ; 7
	object OBJ_BOOTY_BIRD, 14, 0,  0, 0, $0f ; 8

SpriteSet_14:
	object OBJ_KRUSHA, 14, 0 ; 0
	object OBJ_KUCHUKA, 14, 0 ; 1
	object OBJ_KUCHUKA, 14, 0,  1 ; 2

SpriteSet_15:
	object OBJ_BARREL_CANNON, 14, 14,  $80 ; 0
	object OBJ_BARREL_CANNON, 14, 14,  $80, 0, 0, $22 ; 1
	object OBJ_BARREL_CANNON, 14, 14,  $80, 0, 0, $44 ; 2
	object OBJ_BARREL_CANNON, 14, 14,  $80, 0, 0, $66 ; 3
	object OBJ_BARREL_CANNON, 14, 14,  $80, 0, 0, $88 ; 4
	object OBJ_BARREL_CANNON, 14, 14,  $80, 0, 0, $aa ; 5
	object OBJ_BARREL_CANNON, 14, 14,  $80, 0, 0, $cc ; 6
	object OBJ_BARREL_CANNON, 14, 14,  $80, 0, 0, $ee ; 7
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1 ; 8
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1, 0, $22 ; 9
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1, 0, $44 ; 10
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1, 0, $66 ; 11
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1, 0, $88 ; 12
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1, 0, $aa ; 13
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1, 0, $cc ; 14
	object OBJ_BARREL_CANNON, 14, 14,  $80, 1, 0, $ee ; 15
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2 ; 16
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2, 0, $22 ; 17
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2, 0, $44 ; 18
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2, 0, $66 ; 19
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2, 0, $88 ; 20
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2, 0, $aa ; 21
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2, 0, $cc ; 22
	object OBJ_BARREL_CANNON, 14, 14,  $80, 2, 0, $ee ; 23
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3 ; 24
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3, 0, $22 ; 25
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3, 0, $44 ; 26
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3, 0, $66 ; 27
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3, 0, $88 ; 28
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3, 0, $aa ; 29
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3, 0, $cc ; 30
	object OBJ_BARREL_CANNON, 14, 14,  $80, 3, 0, $ee ; 31
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4 ; 32
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4, 0, $22 ; 33
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4, 0, $44 ; 34
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4, 0, $66 ; 35
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4, 0, $88 ; 36
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4, 0, $aa ; 37
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4, 0, $cc ; 38
	object OBJ_BARREL_CANNON, 14, 14,  $80, 4, 0, $ee ; 39

SpriteSet_16:
	object OBJ_STEEL_KEG, 14, 0 ; 0

SpriteSet_17:
	object OBJ_BARREL_CANNON, 14, 14 ; 0
	object OBJ_BARREL_CANNON, 14, 14,  0, 0, 0, $22 ; 1
	object OBJ_BARREL_CANNON, 14, 14,  0, 0, 0, $44 ; 2
	object OBJ_BARREL_CANNON, 14, 14,  0, 0, 0, $66 ; 3
	object OBJ_BARREL_CANNON, 14, 14,  0, 0, 0, $88 ; 4
	object OBJ_BARREL_CANNON, 14, 14,  0, 0, 0, $aa ; 5
	object OBJ_BARREL_CANNON, 14, 14,  0, 0, 0, $cc ; 6
	object OBJ_BARREL_CANNON, 14, 14,  0, 0, 0, $ee ; 7
	object OBJ_BARREL_CANNON, 14, 14,  0, 1 ; 8
	object OBJ_BARREL_CANNON, 14, 14,  0, 1, 0, $22 ; 9
	object OBJ_BARREL_CANNON, 14, 14,  0, 1, 0, $44 ; 10
	object OBJ_BARREL_CANNON, 14, 14,  0, 1, 0, $66 ; 11
	object OBJ_BARREL_CANNON, 14, 14,  0, 1, 0, $88 ; 12
	object OBJ_BARREL_CANNON, 14, 14,  0, 1, 0, $aa ; 13
	object OBJ_BARREL_CANNON, 14, 14,  0, 1, 0, $cc ; 14
	object OBJ_BARREL_CANNON, 14, 14,  0, 1, 0, $ee ; 15
	object OBJ_BARREL_CANNON, 14, 14,  0, 2 ; 16
	object OBJ_BARREL_CANNON, 14, 14,  0, 2, 0, $22 ; 17
	object OBJ_BARREL_CANNON, 14, 14,  0, 2, 0, $44 ; 18
	object OBJ_BARREL_CANNON, 14, 14,  0, 2, 0, $66 ; 19
	object OBJ_BARREL_CANNON, 14, 14,  0, 2, 0, $88 ; 20
	object OBJ_BARREL_CANNON, 14, 14,  0, 2, 0, $aa ; 21
	object OBJ_BARREL_CANNON, 14, 14,  0, 2, 0, $cc ; 22
	object OBJ_BARREL_CANNON, 14, 14,  0, 2, 0, $ee ; 23
	object OBJ_BARREL_CANNON, 14, 14,  0, 3 ; 24
	object OBJ_BARREL_CANNON, 14, 14,  0, 3, 0, $22 ; 25
	object OBJ_BARREL_CANNON, 14, 14,  0, 3, 0, $44 ; 26
	object OBJ_BARREL_CANNON, 14, 14,  0, 3, 0, $66 ; 27
	object OBJ_BARREL_CANNON, 14, 14,  0, 3, 0, $88 ; 28
	object OBJ_BARREL_CANNON, 14, 14,  0, 3, 0, $aa ; 29
	object OBJ_BARREL_CANNON, 14, 14,  0, 3, 0, $cc ; 30
	object OBJ_BARREL_CANNON, 14, 14,  0, 3, 0, $ee ; 31
	object OBJ_BARREL_CANNON, 14, 14,  0, 4 ; 32
	object OBJ_BARREL_CANNON, 14, 14,  0, 4, 0, $22 ; 33
	object OBJ_BARREL_CANNON, 14, 14,  0, 4, 0, $44 ; 34
	object OBJ_BARREL_CANNON, 14, 14,  0, 4, 0, $66 ; 35
	object OBJ_BARREL_CANNON, 14, 14,  0, 4, 0, $88 ; 36
	object OBJ_BARREL_CANNON, 14, 14,  0, 4, 0, $aa ; 37
	object OBJ_BARREL_CANNON, 14, 14,  0, 4, 0, $cc ; 38
	object OBJ_BARREL_CANNON, 14, 14,  0, 4, 0, $ee ; 39

SpriteSet_18:
	object OBJ_BARREL_CANNON, 14, 14,  4 ; 0
	object OBJ_BARREL_CANNON, 14, 14,  4, 1 ; 1
	object OBJ_BARREL_CANNON, 14, 14,  4, 2 ; 2
	object OBJ_BARREL_CANNON, 14, 14,  4, 3 ; 3

SpriteSet_19:
	object OBJ_MILL_PLATFORM, 18, 0,  1, 0, 0, 0, -16, 16 ; 0
	object OBJ_MILL_PLATFORM, 18, 0,  1, 0, -1, 1, -16, 16 ; 1
	object OBJ_MILL_PLATFORM, 18, 0,  1, 0, -2, 2, -16, 16 ; 2
	object OBJ_MILL_PLATFORM, 18, 0,  1, 0, -5, 1, -16, 16 ; 3
	object OBJ_MILL_PLATFORM, 18, 0,  1, 0, -4, 4, -16, 16 ; 4
	object OBJ_MILL_PLATFORM, 18, 0,  1, 0, -4, 2, -16, 16 ; 5
	object OBJ_MILL_PLATFORM, 18, 0,  1, 0, -2, 5, -16, 16 ; 6

SpriteSet_20:
	object OBJ_BOUNTY_BASS, 14, 10,  1, 1, -1, 1 ; 0
	object OBJ_BOUNTY_BASS, 14, 10,  0, 1, -1, 1 ; 1
	object OBJ_BOUNTY_BASS, 14, 10,  1, 1, -2, 2 ; 2
	object OBJ_BOUNTY_BASS, 14, 10,  0, 1, -2, 2 ; 3

SpriteSet_21:
	object OBJ_LURCHIN, 14, 10,  1 ; 0
	object OBJ_LURCHIN, 14, 10,  1, 0, -1, 1, -8, 8 ; 1
	object OBJ_LURCHIN, 14, 10,  1, 0, -2, 2, -8, 8 ; 2

SpriteSet_22:
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $5a, $ff ; 0
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $6e, $ff ; 1
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $82, $7f ; 2
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $ff, $ff ; 3
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $78, $3f ; 4
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $5a, $7f ; 5
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $fa, $ff ; 6
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $d0, $3f ; 7
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $e1, $7f ; 8
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $46, $7f ; 9
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $5a, $ff ; 10
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $6e, $ff ; 11
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $78, $7f ; 12
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $78, $3f ; 13
	object OBJ_BAZZA_SPAWNER, 8, 20,  1, 0, $78, $3f ; 14
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $82, $ff ; 15
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $6e, $7f ; 16
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $f0, $3f ; 17
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $e1, $7f ; 18
	object OBJ_BAZZA_SPAWNER, 24, 20,  0, 0, $78, $3f ; 19

SpriteSet_23:
	object OBJ_KLASP, 14, 30,  1, 1, -1, 1 ; 0
	object OBJ_KLASP, 14, 30,  1, 1, -5, 2 ; 1
	object OBJ_KLASP, 14, 30,  1, 1, -4 ; 2
	object OBJ_KLASP, 14, 30,  1, 1, -5 ; 3
	object OBJ_KLASP, 14, 30,  1, 1, -3, 1 ; 4
	object OBJ_KLASP, 14, 30,  1, 1, -3 ; 5
	object OBJ_KLASP, 14, 30,  1, 1, -7 ; 6
	object OBJ_KLASP_2, 14, 30 ; 7

SpriteSet_24:
	object OBJ_BRISTLES, 14, 0,  1, 1, -1, 1 ; 0
	object OBJ_BRISTLES, 14, 0,  1, 3 ; 1
	object OBJ_BRISTLES, 14, 0,  0, 3 ; 2
	object OBJ_BRISTLES, 14, 0,  1 ; 3
	object OBJ_BRISTLES, 14, 0 ; 4
	object OBJ_BRISTLES, 14, 0,  0, 1, -1, 1 ; 5
	object OBJ_BRISTLES, 14, 0,  1, 2, -2, 2 ; 6

SpriteSet_25:
	object OBJ_NID, 14, 0,  1, 0, $b0 ; 0
	object OBJ_NID, 14, 0,  1, 0, $a6 ; 1
	object OBJ_NID, 14, 0,  1, 0, $9c ; 2
	object OBJ_NID, 14, 0,  1, 0, $92 ; 3
	object OBJ_NID, 14, 0,  1, 0, $88 ; 4

SpriteSet_26:
	object OBJ_KRUMPLE, 14, 0,  1, 1, -1, 1 ; 0
	object OBJ_KRUMPLE, 14, 0,  0, 1, -1, 1 ; 1

SpriteSet_27:
	object OBJ_LEMGUIN_SPAWNER, 14, 0,  1, $3f ; 0
	object OBJ_LEMGUIN_SPAWNER, 14, 0,  1, $7f ; 1
	object OBJ_LEMGUIN_SPAWNER, 14, 0,  1, $ff ; 2
	object OBJ_LEMGUIN_SPAWNER, 14, 0,  0, $3f ; 3
	object OBJ_LEMGUIN_SPAWNER, 14, 0,  0, $7f ; 4
	object OBJ_LEMGUIN_SPAWNER, 14, 0,  0, $ff ; 5
	object OBJ_LEMGUIN, 14, 0,  1 ; 6

SpriteSet_28:
	object OBJ_VERTICAL_MOVER, 16, 0,  1 ; 0
	object OBJ_VERTICAL_MOVER, 16, 0,  1, 0, -1, 1, -16, 16 ; 1
	object OBJ_VERTICAL_MOVER, 16, 0,  1, 0, -2, 2, -16, 16 ; 2
	object OBJ_VERTICAL_MOVER, 22, 0 ; 3
	object OBJ_VERTICAL_MOVER, 22, 0,  0, 0, -1, 1, -16, 16 ; 4
	object OBJ_VERTICAL_MOVER, 22, 0,  0, 0, -2, 2, -16, 16 ; 5

SpriteSet_29:
	object OBJ_MINKY, 0, 20,  0, $3f ; 0
	object OBJ_MINKY, 0, 20,  0, $3f ; 1
	object OBJ_MINKY, 0, 20,  0, $3f ; 2
	object OBJ_MINKY, 30, 20,  1, $3f ; 3
	object OBJ_MINKY, 30, 20,  1, $3f ; 4
	object OBJ_MINKY, 30, 20,  1, $3f ; 5

SpriteSet_30:
	object OBJ_CRUMBLING_PLATFORM, 14, 0 ; 0

SpriteSet_31:
	object OBJ_BOOSTER_BARREL, 14, 0,  $32 ; 0
	object OBJ_BOOSTER_BARREL, 14, 0,  $6e ; 1
	object OBJ_BOOSTER_BARREL, 14, 0,  $55 ; 2
	object OBJ_BOOSTER_BARREL, 14, 0,  $28 ; 3
	object OBJ_BOOSTER_BARREL, 14, 0,  $0a ; 4

SpriteSet_32:
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -1, 2 ; 0
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -2, 1 ; 1
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -3 ; 2
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -4, 4 ; 3
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -1, 4 ; 4
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -1, 1 ; 5
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -2 ; 6
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -4, 1 ; 7
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, 0, 2 ; 8
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -1, 8 ; 9
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -8, 1 ; 10
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -1, 13 ; 11
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, -1, 10 ; 12
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1, 0, 4 ; 13
	object OBJ_STEERABLE_BARREL, 14, 0,  1, 1 ; 14

SpriteSet_33:
	object OBJ_KOPTER, 14, 0,  0, $0a ; 0
	object OBJ_KOPTER, 14, 0,  5, $0a ; 1
	object OBJ_KOPTER, 14, 0,  5, $0a ; 2
	object OBJ_KOPTER, 14, 0,  5, $0a ; 3
	object OBJ_KOPTER, 14, 0,  $fb, $0a ; 4

SpriteSet_34:
	object OBJ_BARBOS, 30, 0 ; 0
	object OBJ_ARICH, 30, 0 ; 1
	object OBJ_KAOS, 14, 14 ; 2
	object OBJ_BLEAK, 30, 10 ; 3
	object OBJ_K_ROOL, 14, 14 ; 4

SpriteSet_35:
	object OBJ_BLINKING_BARREL_CANNON, 14, 0 ; 0
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  2 ; 1
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  4 ; 2
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  6 ; 3
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  8 ; 4
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $0a ; 5
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $0c ; 6
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $0e ; 7
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $ff ; 8
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $ff, 8 ; 9
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $ff, $10 ; 10
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $ff, $18 ; 11
	object OBJ_BLINKING_BARREL_CANNON, 14, 0,  $ff, $20 ; 12

SpriteSet_36:
	object OBJ_BAZUKA, 14, 0 ; 0
	object OBJ_BAZUKA, 14, 0,  1 ; 1

SpriteSet_37:
	object OBJ_KARBINE, 14, 0,  $ff ; 0
	object OBJ_KARBINE, 14, 0,  $7f ; 1
	object OBJ_KARBINE, 14, 0,  $ff, $80 ; 2
	object OBJ_KARBINE, 14, 0,  $7f, $40 ; 3
	object OBJ_KARBINE_FOLLOWER, 14, 0,  $ff ; 4

MetatileProps_Snow:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, 0,  SLOPE_1_2, 0, 0 ; $02
	collision SLOPE_1_2, 8, 0,  SLOPE_1_2, 16, 0 ; $03
	collision SLOPE_1_2, 16, COL_MIRROR,  SLOPE_1_2, 8, COL_MIRROR ; $04
	collision SLOPE_1_2, 0, COL_MIRROR,  OPEN, 0, 0 ; $05
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $06
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $07
	collision FLAT, 12, 0,  SLOPE_2_1, -16, COL_MIRROR ; $08
	collision OPEN, 0, COL_MIRROR,  OPEN, 0, 0 ; $09
	collision OPEN, 0, 0,  OPEN, 0, COL_CEILING ; $0a
	collision OPEN, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $0b
	collision FLAT, 0, COL_CEILING,  OPEN, 0, COL_CEILING ; $0c
	collision OPEN, 0, COL_CEILING,  OPEN, 0, 0 ; $0d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0e
	collision SLOPE_2_1, -20, 0,  SLOPE_1_4, 12, 0 ; $0f
	collision FLAT, 28, 0,  SLOPE_2_1, 16, COL_MIRROR ; $10
	collision OPEN, 0, COL_MIRROR,  OPEN, 0, 0 ; $11
	collision SLOPE_1_2, 8, COL_MIRROR,  FLAT, 4, 0 ; $12
	collision FLAT, 4, 0,  FLAT, 4, 0 ; $13
	collision FLAT, 4, 0,  FLAT, 4, 0 ; $14
	collision FLAT, 4, 0,  SLOPE_1_2, 8, 0 ; $15
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $16
	collision SLOPE_2_1, 12, 0,  FLAT, 28, 0 ; $17
	collision FLAT, 28, 0,  FLAT, 60, COL_MIRROR ; $18
	collision FLAT, 12, COL_MIRROR,  FLAT, 12, 0 ; $19
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $1a
	collision SLOPE_1_1, 0, COL_MIRROR,  OPEN, 0, 0 ; $1b
	collision FLAT, 60, 0,  FLAT, 28, 0 ; $1c
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $1d
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $1e
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $1f
	collision FLAT, 12, 0,  SLOPE_1_2, 8, COL_MIRROR ; $20
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $21
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $22
	collision FLAT, 60, 0,  SLOPE_1_1, 16, COL_MIRROR ; $23
	collision SLOPE_1_1, 0, COL_MIRROR,  OPEN, 0, 0 ; $24
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $25
	collision OPEN, 0, 0,  SLOPE_1_1, 0, 0 ; $26
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $27
	collision SLOPE_1_2, 16, COL_MIRROR | COL_CEILING,  SLOPE_1_1, 0, COL_MIRROR | COL_CEILING ; $28
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $29
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2b
	collision FLAT, 28, 0,  SLOPE_1_1, 16, COL_MIRROR ; $2c
	collision OPEN, 0, 0,  SLOPE_1_1, 0, 0 ; $2d
	collision SLOPE_1_1, 16, 0,  FLAT, 28, 0 ; $2e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $30
	collision SLOPE_1_2, 8, 0,  FLAT, 12, 0 ; $31
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $32
IF _US || _PROTO
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $33
ELIF _REVA || _JPPROTO || _JP
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $33
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $34
	collision SLOPE_1_1, 16, 0,  FLAT, 28, 0 ; $35
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $36
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $37
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $38
	collision SLOPE_1_1, 0, COL_CEILING,  SLOPE_1_1, 16, COL_CEILING ; $39
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3d
IF _US || _PROTO
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3e
ELIF _REVA || _JPPROTO || _JP
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $3e
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $40
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $41
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $42
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $43
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $44
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $45
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $46
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $47
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $48
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $49
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $50
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $51
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $52
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $53
	collision FLAT, 12, 0,  FLAT, 28, 0 ; $54
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $55
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $56
	collision FLAT, 28, 0,  FLAT, 12, 0 ; $57
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $58
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $59
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $5a
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $5b
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $5c
	collision FLAT, 4, COL_CEILING,  SLOPE_1_2, 8, COL_CEILING ; $5d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $60
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $61
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $62
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $63
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $64
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $65
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $66

MetatileProps_Coral:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $01
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $02
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $03
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $04
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $05
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $06
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $07
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $09
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $0a
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $0b
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $0c
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $0d
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $0e
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $0f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $10
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $11
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $12
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $13
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $14
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $15
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $16
	collision FLAT, 32, COL_CEILING,  FLAT, 28, COL_CEILING ; $17
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $18
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $19
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $1a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1b
	collision SLOPE_1_1, 16, COL_MIRROR,  SLOPE_1_1, 0, COL_MIRROR ; $1c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $20
	collision SLOPE_1_1, 0, COL_CEILING,  SLOPE_1_1, 16, COL_CEILING ; $21
	collision SLOPE_1_1, 16, COL_MIRROR | COL_CEILING,  SLOPE_1_1, 0, COL_MIRROR | COL_CEILING ; $22
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $23
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $24
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $25
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $26
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $27
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $28
	collision SLOPE_1_1, 0, 0,  SLOPE_1_1, 16, 0 ; $29
	collision OPEN, 0, 0,  OPEN, 0, COL_CEILING ; $2a
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $2b
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $2c
	collision FLAT, 0, COL_CEILING,  SLOPE_1_4, 0, COL_MIRROR | COL_CEILING ; $2d
	collision SLOPE_1_4, 0, COL_CEILING,  SLOPE_1_4, 4, COL_CEILING ; $2e
	collision SLOPE_1_4, 4, COL_MIRROR | COL_CEILING,  SLOPE_1_4, 0, COL_MIRROR | COL_CEILING ; $2f
	collision SLOPE_1_4, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $30
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $31

MetatileProps_Mill:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, COL_ROPE_V,  OPEN, 0, 0 ; $04
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $05
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $06
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $07
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $09
	collision OPEN, 0, COL_ROPE_V,  OPEN, 0, 0 ; $0a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $10
	collision OPEN, 0, 0,  SLOPE_1_2, -4, 0 ; $11
	collision SLOPE_1_2, 4, 0,  SLOPE_1_2, 12, 0 ; $12
	collision SLOPE_1_2, 20, 0,  FLAT, 24, 0 ; $13
	collision FLAT, 24, 0,  FLAT, 24, 0 ; $14
	collision FLAT, 24, COL_ONE_WAY,  FLAT, 24, COL_ONE_WAY ; $15
	collision FLAT, 24, COL_ONE_WAY,  FLAT, 24, COL_ONE_WAY ; $16
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $17
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $18
	collision FLAT, 24, 0,  SLOPE_1_2, 28, 0 ; $19
	collision FLAT, 60, 0,  FLAT, 28, 0 ; $1a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1d
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $1e
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $1f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $20
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $21
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $22
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $23
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $24
	collision FLAT, 24, 0,  SLOPE_1_4, 24, COL_MIRROR ; $25
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $26
	collision FLAT, 28, 0,  FLAT, 24, 0 ; $27
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $28
	collision SLOPE_1_4, 24, COL_ONE_WAY,  FLAT, 24, COL_ONE_WAY ; $29
	collision FLAT, 24, 0,  FLAT, 24, 0 ; $2a
	collision FLAT, 24, COL_MIRROR,  SLOPE_1_2, 20, COL_MIRROR ; $2b
	collision SLOPE_1_2, 12, COL_MIRROR,  SLOPE_1_2, 4, COL_MIRROR ; $2c
	collision SLOPE_1_2, -4, COL_MIRROR,  OPEN, 0, 0 ; $2d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2f
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $30
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $31
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $32
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $33
	collision FLAT, 28, 0,  FLAT, 60, 0 ; $34
	collision SLOPE_1_2, 28, COL_MIRROR,  FLAT, 24, 0 ; $35
	collision FLAT, 24, COL_ONE_WAY,  SLOPE_1_4, 24, COL_MIRROR | COL_ONE_WAY ; $36
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $37
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $38
	collision FLAT, 28, 0,  FLAT, 28, COL_MIRROR ; $39
	collision FLAT, 24, 0,  FLAT, 24, 0 ; $3a
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $3b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $40
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $41
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $42
	collision FLAT, 28, COL_CEILING,  FLAT, 28, 0 ; $43
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $44
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $45
	collision FLAT, 32, COL_CEILING,  FLAT, 32, COL_CEILING ; $46
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $47
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $48
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $49
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4a
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $4b
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $4c
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $4d
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $4e
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $4f
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $50
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $51
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $52
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $53
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $54
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $55
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $56
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $57
	collision FLAT, 60, COL_CEILING,  FLAT, 60, COL_CEILING ; $58
	collision FLAT, 28, COL_CEILING,  SLOPE_1_1, 24, COL_MIRROR | COL_CEILING ; $59
	collision OPEN, 0, COL_CEILING,  OPEN, 0, COL_CEILING ; $5a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5c
	collision SLOPE_1_4, 0, COL_CEILING,  SLOPE_1_4, 4, COL_CEILING ; $5d
	collision SLOPE_1_4, 4, COL_MIRROR | COL_CEILING,  SLOPE_1_4, 0, COL_MIRROR | COL_CEILING ; $5e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5f
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $60
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $61
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $62
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $63
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $64
	collision SLOPE_1_4, 24, 0,  FLAT, 24, 0 ; $65
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $66
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $67
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $68
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $69
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $6a
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $6b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $6c

MetatileProps_River:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $04
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $05
	collision FLAT, 12, 0,  SLOPE_1_4, 12, COL_MIRROR ; $06
	collision SLOPE_1_4, 12, 0,  FLAT, 12, 0 ; $07
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $09
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0b
	collision SLOPE_1_4, 0, 0,  SLOPE_1_4, 4, 0 ; $0c
	collision SLOPE_1_4, 8, 0,  SLOPE_1_4, 12, 0 ; $0d
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $0e
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $0f
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $10
	collision FLAT, 12, COL_MIRROR,  FLAT, 12, 0 ; $11
	collision SLOPE_1_4, 16, 0,  SLOPE_1_4, 20, 0 ; $12
	collision SLOPE_1_4, 24, 0,  SLOPE_1_4, 28, 0 ; $13
	collision FLAT, 60, 0,  FLAT, 60, 0 ; $14
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $15
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $16
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $17
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $18
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $19
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1d
IF !_PROTO
	collision FLAT, 60, 0,  FLAT, 28, 0 ; $1e
ELIF _PROTO
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $1e
ENDC
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $1f
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $20
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $21
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $22
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $23
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $24
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $25
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $26
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $27
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $28
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $29
	collision SLOPE_1_4, 12, COL_MIRROR,  SLOPE_1_4, 8, COL_MIRROR ; $2a
	collision SLOPE_1_4, 4, COL_MIRROR,  SLOPE_1_4, 0, COL_MIRROR ; $2b
	collision OPEN, 0, COL_MIRROR,  OPEN, 0, 0 ; $2c
	collision FLAT, 20, 0,  FLAT, 20, 0 ; $2d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2f
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $30
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $31
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $32
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $33
	collision SLOPE_1_4, 28, COL_MIRROR,  SLOPE_1_4, 24, COL_MIRROR ; $34
	collision SLOPE_1_4, 20, COL_MIRROR,  SLOPE_1_4, 16, COL_MIRROR ; $35
	collision SLOPE_1_4, 0, COL_CEILING,  SLOPE_1_4, 4, COL_CEILING ; $36
	collision SLOPE_1_4, 8, COL_CEILING,  SLOPE_1_4, 12, COL_CEILING ; $37
	collision SLOPE_4_1, -52, 0,  FLAT, 12, 0 ; $38
	collision FLAT, 12, 0,  SLOPE_4_1, -48, COL_MIRROR ; $39
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3a
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $3b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3c
	collision FLAT, 60, 0,  FLAT, 28, 0 ; $3d
	collision SLOPE_1_4, 0, 0,  SLOPE_1_4, 4, 0 ; $3e
	collision SLOPE_1_4, 8, 0,  SLOPE_1_4, 12, 0 ; $3f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $40
	collision OPEN, 0, 0,  SLOPE_4_1, -48, 0 ; $41
	collision SLOPE_2_1, -16, COL_MIRROR,  OPEN, 0, 0 ; $42
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $43
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $44
	collision SLOPE_4_1, -52, 0,  SLOPE_4_1, 12, 0 ; $45
	collision FLAT, 28, COL_MIRROR,  SLOPE_4_1, -40, COL_MIRROR ; $46
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $47
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $48
	collision OPEN, 0, 0,  SLOPE_4_1, -20, 0 ; $49
	collision SLOPE_4_1, -4, COL_MIRROR,  OPEN, 0, 0 ; $4a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4c
	collision SLOPE_4_1, -16, 0,  FLAT, 28, 0 ; $4d
	collision FLAT, 60, 0,  SLOPE_4_1, -12, COL_MIRROR ; $4e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4f
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $50
	collision SLOPE_4_1, 20, 0,  OPEN, 0, 0 ; $51
	collision FLAT, 28, 0,  SLOPE_4_1, 24, COL_MIRROR ; $52
	collision FLAT, 12, COL_MIRROR,  FLAT, 12, 0 ; $53
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $54
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $55
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $56
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $57
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $58
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $59
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5a
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $5b
	collision SLOPE_1_4, 12, COL_MIRROR | COL_CEILING,  SLOPE_1_4, 8, COL_MIRROR | COL_CEILING ; $5c
	collision SLOPE_1_4, 4, COL_MIRROR | COL_CEILING,  SLOPE_1_4, 0, COL_MIRROR | COL_CEILING ; $5d
	collision SLOPE_1_4, 12, COL_MIRROR,  SLOPE_1_4, 8, COL_MIRROR ; $5e
	collision SLOPE_1_4, 4, COL_MIRROR,  SLOPE_1_4, 0, COL_MIRROR ; $5f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $60
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $61
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $62
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $63
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $64
	collision FLAT, 28, COL_MIRROR,  FLAT, 28, COL_MIRROR | COL_CEILING ; $65
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $66
	collision FLAT, 28, COL_CEILING,  FLAT, 28, 0 ; $67

MetatileProps_Stilt:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, COL_CEILING,  OPEN, 0, 0 ; $01
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $02
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $03
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $04
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $05
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $06
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $07
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision OPEN, 0, 0,  SLOPE_1_2, -4, 0 ; $09
	collision SLOPE_1_2, 4, 0,  SLOPE_1_2, 12, 0 ; $0a
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $0b
	collision OPEN, 0, 0,  SLOPE_1_2, -4, 0 ; $0c
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $0d
	collision FLAT, 16, 0,  OPEN, 0, 0 ; $0e
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $0f
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $10
	collision SLOPE_1_2, 20, 0,  SLOPE_1_2, 28, 0 ; $11
	collision FLAT, 28, COL_MIRROR | COL_CEILING,  SLOPE_1_2, 24, COL_MIRROR | COL_CEILING ; $12
	collision SLOPE_1_2, 4, 0,  SLOPE_1_2, 12, 0 ; $13
	collision SLOPE_1_2, 20, 0,  SLOPE_1_2, 28, 0 ; $14
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $15
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $16
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $17
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $18
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $19
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1b
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $1c
	collision SLOPE_1_2, 12, COL_MIRROR,  SLOPE_1_2, 4, COL_MIRROR ; $1d
	collision SLOPE_1_2, -4, COL_MIRROR,  OPEN, 0, 0 ; $1e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1f
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $20
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $21
	collision OPEN, 0, COL_MIRROR,  OPEN, 0, 0 ; $22
	collision OPEN, 0, 0,  SLOPE_1_1, 8, 0 ; $23
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $24
	collision FLAT, 28, 0,  FLAT, 28, COL_CEILING ; $25
	collision SLOPE_1_2, 28, COL_MIRROR,  SLOPE_1_2, 20, COL_MIRROR ; $26
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $27
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $28
	collision FLAT, 0, COL_CEILING,  FLAT, 28, 0 ; $29
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2a
	collision OPEN, 0, 0,  FLAT, 0, COL_CEILING ; $2b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2c
	collision SLOPE_1_2, 12, COL_MIRROR,  SLOPE_1_2, 4, COL_MIRROR ; $2d
	collision FLAT, 20, COL_ONE_WAY,  FLAT, 20, COL_ONE_WAY ; $2e
	collision SLOPE_1_4, 20, COL_MIRROR,  OPEN, 0, 0 ; $2f
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $30
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $31
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $32
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $33
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_H ; $34
	collision OPEN, 0, COL_CEILING,  OPEN, 0, COL_CEILING ; $35
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $36
	collision FLAT, 0, COL_MIRROR | COL_CEILING,  OPEN, 0, 0 ; $37
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $38
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $39
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $3a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3b
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, 0 ; $3c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3e
	collision OPEN, 0, COL_CEILING,  OPEN, 0, COL_CEILING ; $3f
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $40
	collision FLAT, 28, 0,  OPEN, 0, COL_MIRROR | COL_CEILING ; $41
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $42
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $43
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $44
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $45
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $46
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $47
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $48
	collision FLAT, 28, COL_MIRROR,  OPEN, 0, 0 ; $49
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4a
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $4b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4f
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $50
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $51
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $52
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $53
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $54
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $55
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $56
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $57
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $58
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $59
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5a
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $5b
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $5c
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $5d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5f
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $60
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $61
	collision FLAT, 12, 0,  SLOPE_1_1, 0, COL_MIRROR ; $62
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $63
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $64
	collision FLAT, 28, 0,  FLAT, 8, COL_CEILING ; $65
	collision FLAT, 12, COL_CEILING,  FLAT, 12, COL_CEILING ; $66
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $67
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $68
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $69
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $6a
	collision FLAT, 0, COL_CEILING,  OPEN, 0, COL_CEILING | COL_ONE_WAY | COL_HAZARD ; $6b
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $6c
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $6d
	collision FLAT, 20, COL_CEILING,  SLOPE_1_2, 24, COL_CEILING | COL_ONE_WAY ; $6e
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $6f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $70
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $71
	collision FLAT, 28, COL_MIRROR,  OPEN, 0, 0 ; $72
	collision FLAT, 8, COL_CEILING,  FLAT, 28, 0 ; $73
	collision FLAT, 20, COL_CEILING,  FLAT, 28, COL_CEILING ; $74
	collision FLAT, 28, COL_CEILING,  FLAT, 20, COL_CEILING ; $75
	collision OPEN, 0, 0,  FLAT, 0, COL_CEILING ; $76
	collision FLAT, 20, COL_CEILING,  FLAT, 20, COL_CEILING ; $77
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $78
	collision FLAT, 36, 0,  FLAT, 20, COL_CEILING ; $79
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $7a
	collision FLAT, 0, COL_CEILING,  OPEN, 0, 0 ; $7b
	collision FLAT, 60, 0,  FLAT, 60, 0 ; $7c
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $7d
	collision FLAT, 28, COL_CEILING,  FLAT, 20, COL_CEILING ; $7e

MetatileProps_Tree:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $01
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $04
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $05
	collision OPEN, 0, 0,  FLAT, 16, COL_ONE_WAY ; $06
IF !_PROTO
	collision SLOPE_1_4, 20, 0,  FLAT, 28, 0 ; $07
ELIF _PROTO
	collision SLOPE_1_4, 20, COL_ONE_WAY,  FLAT, 28, 0 ; $07
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $09
IF !_PROTO
	collision FLAT, 28, 0,  SLOPE_1_4, 28, COL_MIRROR ; $0a
	collision FLAT, 24, COL_ONE_WAY,  OPEN, 0, COL_ONE_WAY ; $0b
ELIF _PROTO
	collision FLAT, 28, 0,  SLOPE_1_4, 28, COL_MIRROR | COL_ONE_WAY ; $0a
	collision FLAT, 24, COL_ONE_WAY,  OPEN, 0, 0 ; $0b
ENDC
	collision FLAT, 12, COL_ONE_WAY,  OPEN, 0, 0 ; $0c
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $0d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0e
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $0f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $10
	collision OPEN, 0, 0,  FLAT, 28, COL_ONE_WAY ; $11
IF !_PROTO
	collision SLOPE_1_4, 16, COL_MIRROR,  FLAT, 12, COL_ONE_WAY ; $12
	collision FLAT, 28, 0,  SLOPE_1_4, 16, COL_MIRROR ; $13
	collision FLAT, 12, COL_ONE_WAY,  SLOPE_1_4, 16, 0 ; $14
ELIF _PROTO
	collision SLOPE_1_4, 16, COL_MIRROR | COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $12
	collision FLAT, 28, 0,  SLOPE_1_4, 16, COL_MIRROR | COL_ONE_WAY ; $13
	collision FLAT, 12, 0,  SLOPE_1_4, 16, 0 ; $14
ENDC
	collision FLAT, 28, COL_ONE_WAY,  OPEN, 0, 0 ; $15
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $16
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $17
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $18
	collision OPEN, 0, 0,  FLAT, 0, COL_CEILING ; $19
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1c
	collision FLAT, 0, COL_CEILING,  OPEN, 0, 0 ; $1d
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_V ; $1e
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_V ; $1f
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $20
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $21
IF !_PROTO
	collision SLOPE_1_4, 16, COL_MIRROR | COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $22
ELIF _PROTO
	collision SLOPE_1_4, 16, COL_MIRROR,  FLAT, 12, 0 ; $22
ENDC
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $23
IF !_PROTO
	collision FLAT, 12, COL_ONE_WAY,  SLOPE_1_4, 16, COL_ONE_WAY ; $24
ELIF _PROTO
	collision FLAT, 12, 0,  SLOPE_1_4, 16, 0 ; $24
ENDC
	collision FLAT, 12, COL_MIRROR,  FLAT, 12, 0 ; $25
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $26
IF !_PROTO
	collision FLAT, 12, 0,  FLAT, 12, COL_ONE_WAY ; $27
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  FLAT, 0, COL_CEILING ; $28
ELIF _PROTO
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $27
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $28
ENDC
	collision SLOPE_1_2, 4, COL_CEILING,  FLAT, 28, 0 ; $29
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $2a
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $2b
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $2c
	collision FLAT, 28, 0,  SLOPE_1_2, 4, COL_MIRROR | COL_CEILING ; $2d
IF !_PROTO
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_MIRROR | COL_CEILING ; $2e
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $2f
ELIF _PROTO
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $2e
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $2f
ENDC
	collision FLAT, 12, COL_MIRROR | COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $30
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $31
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $32
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $33
IF !_PROTO
	collision OPEN, 0, 0,  FLAT, 12, 0 ; $34
	collision FLAT, 12, 0,  FLAT, -24, COL_MIRROR | COL_ONE_WAY ; $35
ELIF _PROTO
	collision OPEN, 0, 0,  FLAT, 12, COL_ONE_WAY ; $34
	collision FLAT, 12, COL_ONE_WAY,  FLAT, -24, COL_MIRROR ; $35
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $36
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $37
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $38
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $39
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3a
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $3b
IF !_PROTO
	collision OPEN, 0, COL_ONE_WAY,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $3c
ELIF _PROTO
	collision OPEN, 0, 0,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $3c
ENDC
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  OPEN, 0, 0 ; $3d
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_V ; $3e
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_V ; $3f
	collision FLAT, 16, COL_ONE_WAY,  OPEN, 0, 0 ; $40
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $41
IF !_PROTO
	collision SLOPE_1_4, 16, COL_MIRROR,  FLAT, 12, COL_ONE_WAY ; $42
ELIF _PROTO
	collision SLOPE_1_4, 16, COL_MIRROR | COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $42
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $43
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $44
IF !_PROTO
	collision FLAT, 12, COL_ONE_WAY,  SLOPE_1_4, 16, 0 ; $45
ELIF _PROTO
	collision FLAT, 12, COL_ONE_WAY,  SLOPE_1_4, 16, COL_ONE_WAY ; $45
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $46
	collision SLOPE_1_4, 20, COL_MIRROR | COL_ONE_WAY,  FLAT, 16, COL_ONE_WAY ; $47
	collision OPEN, 0, COL_ONE_WAY,  FLAT, 16, COL_ONE_WAY ; $48
	collision FLAT, 16, COL_ONE_WAY,  SLOPE_1_4, 20, COL_ONE_WAY ; $49
IF !_PROTO
	collision SLOPE_1_1, 4, COL_MIRROR | COL_CEILING,  FLAT, 0, COL_CEILING ; $4a
ELIF _PROTO
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $4a
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4c
IF !_PROTO
	collision FLAT, 0, COL_CEILING,  SLOPE_1_1, 4, COL_CEILING ; $4d
ELIF _PROTO
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $4d
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4f
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_V ; $50
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $51
IF !_PROTO
	collision SLOPE_1_4, 16, 0,  FLAT, 28, 0 ; $52
	collision FLAT, 0, COL_CEILING,  OPEN, 0, 0 ; $53
ELIF _PROTO
	collision SLOPE_1_4, 16, COL_ONE_WAY,  FLAT, 28, 0 ; $52
	collision FLAT, 0, COL_CEILING | COL_ONE_WAY,  OPEN, 0, 0 ; $53
ENDC
	collision FLAT, 0, COL_CEILING,  FLAT, 28, 0 ; $54
	collision FLAT, 28, 0,  FLAT, 0, COL_CEILING ; $55
IF !_PROTO
	collision OPEN, 0, 0,  SLOPE_1_4, 0, COL_CEILING ; $56
ELIF _PROTO
	collision OPEN, 0, 0,  FLAT, 0, COL_CEILING | COL_ONE_WAY ; $56
ENDC
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $57
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $58
IF !_PROTO
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $59
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $5a
	collision FLAT, 12, 0,  FLAT, 12, COL_ONE_WAY ; $5b
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, 0 ; $5c
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $5d
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $5e
ELIF _PROTO
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $59
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $5a
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $5b
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $5c
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $5d
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $5e
ENDC
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $5f
IF !_PROTO
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $60
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $61
ELIF _PROTO
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $60
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $61
ENDC
	collision FLAT, 16, 0,  FLAT, 16, 0 ; $62
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $63
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $64
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $65
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $66
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $67
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $68
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $69
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $6a

MetatileProps_Cliff:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  SLOPE_1_1, 0, 0 ; $01
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $02
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $03
	collision SLOPE_1_1, 0, COL_MIRROR,  OPEN, 0, 0 ; $04
	collision FLAT, 28, COL_CEILING,  SLOPE_1_2, 28, COL_MIRROR | COL_CEILING ; $05
	collision SLOPE_1_1, 24, COL_CEILING,  FLAT, 28, COL_CEILING ; $06
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $07
	collision FLAT, 20, COL_CEILING,  SLOPE_1_4, 20, COL_MIRROR | COL_CEILING ; $08
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $09
	collision FLAT, 60, 0,  FLAT, 60, 0 ; $0a
	collision FLAT, 28, 0,  FLAT, 28, COL_CEILING ; $0b
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $0c
	collision FLAT, 28, 0,  SLOPE_3_2, -12, COL_MIRROR | COL_CEILING ; $0d
	collision SLOPE_1_1, 0, COL_MIRROR | COL_CEILING,  OPEN, 0, COL_MIRROR | COL_CEILING ; $0e
	collision SLOPE_1_1, 4, COL_MIRROR | COL_CEILING,  SLOPE_1_1, -12, COL_MIRROR | COL_CEILING ; $0f
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_V ; $10
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $11
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $12
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $13
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $14
	collision FLAT, 28, 0,  OPEN, 0, COL_ROPE_H ; $15
	collision SLOPE_1_1, -8, COL_CEILING,  FLAT, 28, 0 ; $16
	collision OPEN, 0, COL_ROPE_H,  FLAT, 28, 0 ; $17
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_V ; $18
	collision OPEN, 0, 0,  SLOPE_1_1, 4, COL_CEILING ; $19
	collision FLAT, 16, COL_CEILING,  SLOPE_1_4, 20, COL_CEILING ; $1a
	collision FLAT, 20, COL_CEILING,  SLOPE_1_4, 20, COL_MIRROR | COL_CEILING ; $1b
	collision SLOPE_1_1, 4, COL_MIRROR | COL_CEILING,  OPEN, 0, 0 ; $1c
	collision FLAT, 28, 0,  OPEN, 0, COL_ROPE_H ; $1d
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $1e
	collision OPEN, 0, COL_ROPE_H,  FLAT, 28, 0 ; $1f
	collision FLAT, 28, COL_CEILING,  SLOPE_1_1, 24, COL_MIRROR | COL_CEILING ; $20
	collision SLOPE_1_1, 8, COL_MIRROR | COL_CEILING,  SLOPE_1_1, -8, COL_MIRROR | COL_CEILING ; $21
	collision SLOPE_1_1, -8, COL_CEILING,  SLOPE_3_2, 8, COL_CEILING ; $22
	collision SLOPE_1_1, 24, COL_CEILING,  OPEN, 0, 0 ; $23
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $24
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $25
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $26
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $27
	collision FLAT, 28, 0,  SLOPE_1_1, -8, COL_MIRROR | COL_CEILING ; $28
	collision SLOPE_1_2, 0, COL_CEILING,  SLOPE_1_2, 8, COL_CEILING ; $29
	collision SLOPE_1_1, -16, COL_CEILING,  SLOPE_3_2, 0, COL_CEILING ; $2a
	collision SLOPE_1_1, -8, COL_CEILING,  SLOPE_1_1, 8, COL_CEILING ; $2b
	collision FLAT, 28, 0,  FLAT, 12, COL_ONE_WAY ; $2c
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $2d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2e
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 28, 0 ; $2f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $30
	collision FLAT, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $31
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $32
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $33
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $34
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $35
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $36
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $37
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $38
	collision OPEN, 0, 0,  SLOPE_1_1, 0, 0 ; $39
	collision FLAT, 28, 0,  SLOPE_1_1, 16, COL_MIRROR ; $3a
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $3b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3d
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $3e
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $3f
	collision OPEN, 0, 0,  SLOPE_1_1, 0, 0 ; $40
	collision SLOPE_1_1, 16, 0,  FLAT, 28, 0 ; $41
	collision FLAT, 32, 0,  SLOPE_1_1, 16, COL_MIRROR ; $42
	collision SLOPE_1_1, 0, COL_MIRROR,  OPEN, 0, 0 ; $43
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $44
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $45
	collision OPEN, 0, 0,  SLOPE_1_1, 0, 0 ; $46
	collision SLOPE_1_1, 0, COL_MIRROR,  OPEN, 0, 0 ; $47
	collision SLOPE_1_1, 16, 0,  FLAT, 28, 0 ; $48
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $49
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4c
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $4d
	collision SLOPE_1_1, -8, COL_CEILING | COL_ROPE_H,  FLAT, 28, 0 ; $4e

MetatileProps_Falls:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $04
	collision FLAT, 12, COL_ONE_WAY,  SLOPE_1_4, 12, COL_MIRROR | COL_ONE_WAY ; $05
	collision SLOPE_1_4, 20, COL_MIRROR,  SLOPE_1_4, 16, COL_MIRROR ; $06
	collision SLOPE_1_4, 12, COL_MIRROR,  SLOPE_1_4, 8, COL_MIRROR ; $07
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $09
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0c
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $0d
	collision SLOPE_1_4, 4, COL_MIRROR,  SLOPE_1_4, 0, COL_MIRROR ; $0e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0f
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $10
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $11
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $12
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $13
	collision FLAT, 12, 0,  FLAT, 12, 0 ; $14
	collision SLOPE_1_4, 12, COL_ONE_WAY,  FLAT, 12, COL_ONE_WAY ; $15
	collision SLOPE_1_4, 8, 0,  SLOPE_1_4, 12, 0 ; $16
	collision SLOPE_1_4, 16, 0,  SLOPE_1_4, 20, 0 ; $17
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $18
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $19
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $1a
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $1b
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $1c
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $1d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1e
	collision SLOPE_1_4, 0, 0,  SLOPE_1_4, 4, 0 ; $1f
	collision FLAT, 4, 0,  FLAT, 4, 0 ; $20
	collision FLAT, 4, 0,  FLAT, 4, 0 ; $21
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $22
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $23
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $24
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $25
	collision FLAT, 12, 0,  SLOPE_1_1, 0, COL_MIRROR ; $26
	collision SLOPE_1_1, 16, COL_MIRROR,  FLAT, 12, 0 ; $27
	collision FLAT, 28, COL_MIRROR,  FLAT, 28, 0 ; $28
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $29
	collision SLOPE_1_2, 24, 0,  FLAT, 28, COL_MIRROR ; $2a
	collision FLAT, 28, COL_MIRROR,  FLAT, 28, COL_MIRROR ; $2b
	collision FLAT, 20, COL_MIRROR,  FLAT, 20, 0 ; $2c
	collision FLAT, 20, COL_MIRROR,  FLAT, 20, 0 ; $2d
	collision FLAT, 8, COL_CEILING,  FLAT, 8, COL_CEILING ; $2e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2f
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $30
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $31
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $32
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $33
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $34
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $35
	collision FLAT, 28, 0,  SLOPE_2_1, 0, COL_MIRROR ; $36
	collision SLOPE_1_2, 24, 0,  FLAT, 28, 0 ; $37
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $38
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $39
	collision SLOPE_1_1, 0, COL_MIRROR,  OPEN, 0, 0 ; $3a
	collision SLOPE_1_1, 0, 0,  FLAT, 12, 0 ; $3b
	collision SLOPE_1_4, 60, 0,  SLOPE_2_1, 0, COL_MIRROR ; $3c
	collision OPEN, 0, 0,  FLAT, 0, COL_CEILING ; $3d
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $3e
	collision FLAT, 60, 0,  FLAT, 60, 0 ; $3f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $40
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $41
	collision SLOPE_1_4, 28, COL_MIRROR,  SLOPE_1_4, 24, COL_MIRROR ; $42
	collision SLOPE_1_4, 24, 0,  SLOPE_1_4, 28, 0 ; $43
	collision FLAT, 12, 0,  SLOPE_1_1, 16, 0 ; $44
	collision OPEN, 0, 0,  SLOPE_1_1, 0, 0 ; $45
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $46
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $47
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $48
	collision SLOPE_2_1, 0, 0,  FLAT, 28, 0 ; $49
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4b

MetatileProps_Cave:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $04
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $05
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $06
	collision FLAT, 60, 0,  FLAT, 28, 0 ; $07
	collision FLAT, 20, 0,  FLAT, 20, 0 ; $08
	collision FLAT, 20, 0,  FLAT, 20, 0 ; $09
	collision SLOPE_1_2, 0, COL_MIRROR,  OPEN, 0, 0 ; $0a
	collision OPEN, 0, 0,  SLOPE_1_2, 0, 0 ; $0b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0e
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $0f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $10
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $11
	collision FLAT, 12, COL_CEILING,  FLAT, 12, COL_CEILING ; $12
	collision FLAT, 12, COL_CEILING,  FLAT, 12, COL_CEILING ; $13
	collision FLAT, 12, COL_CEILING,  FLAT, 12, COL_CEILING ; $14
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $15
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $16
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $17
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $18
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $19
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $20
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $21
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $22
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $23
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $24
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $25
	collision FLAT, 20, 0,  FLAT, 20, 0 ; $26
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $27
	collision FLAT, 60, 0,  OPEN, 0, 0 ; $28
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $29
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2a
	collision SLOPE_1_2, 16, COL_MIRROR,  OPEN, 0, 0 ; $2b
	collision OPEN, 0, 0,  SLOPE_1_2, 16, 0 ; $2c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2e
	collision OPEN, 0, COL_MIRROR,  OPEN, 0, COL_MIRROR ; $2f
	collision FLAT, 12, COL_CEILING,  FLAT, 12, COL_CEILING ; $30
	collision FLAT, 12, COL_CEILING,  FLAT, 12, COL_CEILING ; $31
	collision SLOPE_1_2, 16, COL_MIRROR,  SLOPE_1_2, 8, COL_MIRROR ; $32
	collision FLAT, 28, 0,  FLAT, 20, 0 ; $33
	collision FLAT, 20, 0,  FLAT, 28, 0 ; $34
	collision SLOPE_1_2, 8, 0,  SLOPE_1_2, 16, 0 ; $35
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $36
	collision FLAT, 20, 0,  SLOPE_1_4, 20, COL_MIRROR ; $37
	collision OPEN, 0, 0,  OPEN, 0, COL_CEILING | COL_ONE_WAY ; $38
	collision OPEN, 0, 0,  OPEN, 0, COL_CEILING ; $39
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3a
	collision FLAT, 28, 0,  SLOPE_1_2, 24, COL_MIRROR ; $3b
	collision SLOPE_1_2, 24, 0,  FLAT, 28, 0 ; $3c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3d
	collision OPEN, 0, COL_MIRROR,  OPEN, 0, 0 ; $3e
	collision FLAT, 60, 0,  FLAT, 28, 0 ; $3f
	collision OPEN, 0, COL_MIRROR | COL_CEILING,  OPEN, 0, 0 ; $40
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $41
	collision FLAT, 12, COL_MIRROR | COL_CEILING,  FLAT, 12, COL_CEILING ; $42
	collision FLAT, 12, COL_CEILING,  FLAT, 12, COL_CEILING ; $43
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $44
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $45
	collision FLAT, 20, 0,  FLAT, 20, 0 ; $46

MetatileProps_Jungle:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $04
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $05
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $06
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $07
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $09
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0d
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, 0 ; $0e
	collision OPEN, 0, 0,  OPEN, 0, COL_ROPE_H ; $0f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $10
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $11
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $12
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $13
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $14
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $15
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $16
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $17
	collision SLOPE_1_2, 16, 0,  FLAT, 20, 0 ; $18
	collision FLAT, 20, COL_MIRROR,  FLAT, 20, COL_MIRROR ; $19
	collision FLAT, 20, 0,  FLAT, 20, 0 ; $1a
	collision FLAT, 20, 0,  SLOPE_1_2, 16, COL_MIRROR ; $1b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1f
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $20
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $21
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $22
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $23
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $24
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $25
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $26
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $27
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $28
	collision SLOPE_1_4, 0, 0,  SLOPE_1_4, 4, 0 ; $29
	collision SLOPE_1_4, 8, 0,  SLOPE_1_4, 12, 0 ; $2a
	collision SLOPE_1_4, 16, 0,  SLOPE_1_4, 20, 0 ; $2b
	collision SLOPE_1_4, 20, COL_MIRROR,  SLOPE_1_4, 16, COL_MIRROR ; $2c
	collision SLOPE_1_4, 12, COL_MIRROR,  SLOPE_1_4, 8, COL_MIRROR ; $2d
	collision SLOPE_1_4, 4, COL_MIRROR,  SLOPE_1_4, 0, COL_MIRROR ; $2e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2f
	collision SLOPE_1_4, 24, 0,  SLOPE_1_4, 28, 0 ; $30
	collision FLAT, 28, 0,  FLAT, 60, 0 ; $31
	collision FLAT, 60, 0,  FLAT, 60, 0 ; $32
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $33
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $34
	collision FLAT, 60, 0,  FLAT, 60, 0 ; $35
	collision FLAT, 60, 0,  FLAT, 60, 0 ; $36
	collision SLOPE_1_4, 28, COL_MIRROR,  SLOPE_1_4, 24, COL_MIRROR ; $37
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $38
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $39
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3f
	collision SLOPE_1_1, 8, COL_MIRROR,  SLOPE_1_1, -8, COL_MIRROR ; $40
	collision FLAT, 60, 0,  SLOPE_1_1, 24, COL_MIRROR ; $41
	collision SLOPE_1_1, 24, 0,  FLAT, 28, 0 ; $42
	collision SLOPE_1_1, -8, 0,  SLOPE_1_1, 8, 0 ; $43
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $44

MetatileProps_Machine:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, COL_MIRROR,  OPEN, 0, COL_MIRROR ; $04
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $05
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $06
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $07
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $08
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $09
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0b
	collision FLAT, 24, COL_ONE_WAY,  FLAT, 24, COL_ONE_WAY ; $0c
	collision FLAT, 24, COL_ONE_WAY,  OPEN, 0, COL_MIRROR ; $0d
	collision OPEN, 0, 0,  FLAT, 24, COL_ONE_WAY ; $0e
	collision FLAT, 24, COL_ONE_WAY,  FLAT, 24, COL_ONE_WAY ; $0f
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $10
	collision FLAT, 24, 0,  FLAT, 24, 0 ; $11
	collision FLAT, 24, COL_MIRROR,  FLAT, 24, 0 ; $12
	collision FLAT, 24, 0,  FLAT, 24, 0 ; $13
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $14
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $15
	collision FLAT, 20, COL_CEILING,  FLAT, 20, COL_CEILING ; $16
	collision FLAT, 20, COL_CEILING,  FLAT, 20, COL_CEILING ; $17
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $18
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $19
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1a
	collision FLAT, 28, 0,  FLAT, 28, COL_MIRROR ; $1b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1d
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $1e
	collision FLAT, 20, COL_CEILING,  FLAT, 20, COL_CEILING ; $1f
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $20
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $21
	collision FLAT, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $22
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $23
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $24
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $25
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $26
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $27
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $28
	collision OPEN, 0, COL_HAZARD,  OPEN, 0, 0 ; $29
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2a
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $2b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2d
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $2e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $30
	collision OPEN, 0, COL_CEILING,  OPEN, 0, COL_CEILING ; $31
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $32
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $33
	collision FLAT, 24, 0,  FLAT, 24, COL_HAZARD ; $34
	collision FLAT, 24, COL_HAZARD,  FLAT, 24, COL_HAZARD ; $35
	collision FLAT, 24, COL_HAZARD,  FLAT, 24, COL_HAZARD ; $36
	collision FLAT, 24, COL_HAZARD,  FLAT, 24, 0 ; $37
	collision FLAT, 20, COL_CEILING,  SLOPE_3_2, 0, COL_MIRROR | COL_CEILING ; $38
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $39
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3a
IF !_PROTO
	collision SLOPE_3_2, 0, COL_CEILING,  FLAT, 20, COL_CEILING ; $3b
ELIF _PROTO
	collision SLOPE_1_1, 8, COL_CEILING,  FLAT, 20, COL_CEILING ; $3b
ENDC
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $40
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $41
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $42
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $43
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $44
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $45
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $46
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $47
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $48
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $49
	collision SLOPE_1_4, 24, COL_MIRROR | COL_CEILING,  FLAT, 20, COL_CEILING ; $4a
	collision FLAT, 20, COL_CEILING,  SLOPE_1_4, 24, COL_CEILING ; $4b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4d
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $4e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $50
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $51
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $52
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $53
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $54
	collision OPEN, 0, COL_ROPE_H,  OPEN, 0, COL_ROPE_H ; $55
	collision SLOPE_1_1, 4, COL_MIRROR | COL_CEILING,  FLAT, 0, COL_CEILING ; $56
	collision FLAT, 0, COL_CEILING,  SLOPE_1_1, 4, COL_CEILING ; $57
	collision OPEN, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $58
	collision FLAT, 0, COL_CEILING,  OPEN, 0, COL_CEILING | COL_ONE_WAY ; $59
	collision FLAT, 0, COL_CEILING,  SLOPE_1_1, 4, COL_CEILING ; $5a
	collision OPEN, 0, 0,  FLAT, 0, COL_CEILING ; $5b
	collision SLOPE_1_4, 28, COL_MIRROR,  FLAT, 24, 0 ; $5c
	collision FLAT, 24, 0,  SLOPE_1_4, 28, 0 ; $5d
	collision FLAT, 24, 0,  FLAT, 24, 0 ; $5e

MetatileProps_Tube:
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $00
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $01
	collision OPEN, 0, COL_CEILING,  OPEN, 0, COL_CEILING ; $02
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $03
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $04
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $05
	collision FLAT, 28, COL_CEILING,  OPEN, 0, 0 ; $06
	collision OPEN, 0, 0,  FLAT, 28, COL_CEILING ; $07
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $08
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $09
	collision SLOPE_1_2, 8, COL_MIRROR | COL_CEILING,  FLAT, 4, COL_CEILING ; $0a
	collision FLAT, 4, COL_CEILING,  SLOPE_1_2, 8, COL_CEILING ; $0b
	collision FLAT, 0, COL_CEILING,  FLAT, 0, COL_CEILING ; $0c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $0f
	collision FLAT, 28, 0,  SLOPE_1_4, 4, COL_MIRROR | COL_CEILING ; $10
	collision SLOPE_1_4, 4, COL_CEILING,  FLAT, 28, 0 ; $11
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $12
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $13
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $14
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $15
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $16
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $17
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $18
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $19
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1b
	collision FLAT, 28, 0,  FLAT, 28, 0 ; $1c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $1d
	collision FLAT, 0, 0,  FLAT, 0, 0 ; $1e
	collision FLAT, 0, 0,  FLAT, 0, 0 ; $1f
	collision FLAT, 28, 0,  OPEN, 0, 0 ; $20
	collision OPEN, 0, 0,  FLAT, 28, 0 ; $21
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $22
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $23
	collision SLOPE_1_2, 28, COL_MIRROR | COL_CEILING,  SLOPE_1_2, 20, COL_MIRROR | COL_CEILING ; $24
	collision SLOPE_1_2, 12, COL_MIRROR | COL_CEILING,  SLOPE_1_2, 4, COL_MIRROR | COL_CEILING ; $25
	collision SLOPE_1_2, 4, COL_CEILING,  SLOPE_1_2, 12, COL_CEILING ; $26
	collision SLOPE_1_2, 20, COL_CEILING,  SLOPE_1_2, 28, COL_CEILING ; $27
	collision FLAT, 28, 0,  FLAT, 0, 0 ; $28
	collision SLOPE_1_4, 4, 0,  FLAT, 28, 0 ; $29
	collision FLAT, 4, 0,  FLAT, 4, 0 ; $2a
	collision FLAT, 4, 0,  FLAT, 4, 0 ; $2b
	collision SLOPE_1_2, -4, COL_MIRROR | COL_CEILING,  OPEN, 0, 0 ; $2c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $2e
	collision OPEN, 0, 0,  SLOPE_1_2, -4, COL_CEILING ; $2f
	collision SLOPE_1_2, 4, 0,  SLOPE_1_2, 12, 0 ; $30
	collision SLOPE_1_2, 20, 0,  SLOPE_1_2, 28, 0 ; $31
	collision SLOPE_1_2, 28, COL_MIRROR,  SLOPE_1_2, 20, COL_MIRROR ; $32
	collision SLOPE_1_2, 12, COL_MIRROR,  SLOPE_1_2, 4, COL_MIRROR ; $33
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $34
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $35
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $36
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $37
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $38
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $39
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3c
	collision OPEN, 0, 0,  SLOPE_1_2, -4, 0 ; $3d
	collision SLOPE_1_2, -4, COL_MIRROR,  OPEN, 0, 0 ; $3e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $3f
	collision FLAT, 60, COL_CEILING,  SLOPE_1_4, 28, COL_MIRROR | COL_CEILING ; $40
	collision SLOPE_1_4, 24, COL_MIRROR | COL_CEILING,  SLOPE_1_4, 20, COL_MIRROR | COL_CEILING ; $41
	collision SLOPE_1_4, 16, COL_MIRROR | COL_CEILING,  SLOPE_1_4, 12, COL_MIRROR | COL_CEILING ; $42
	collision SLOPE_1_4, 8, COL_MIRROR | COL_CEILING,  SLOPE_1_4, 4, COL_MIRROR | COL_CEILING ; $43
	collision SLOPE_1_4, 4, COL_CEILING,  SLOPE_1_4, 8, COL_CEILING ; $44
	collision SLOPE_1_4, 12, COL_CEILING,  SLOPE_1_4, 16, COL_CEILING ; $45
	collision SLOPE_1_4, 20, COL_CEILING,  SLOPE_1_4, 24, COL_CEILING ; $46
	collision SLOPE_1_4, 28, COL_CEILING,  FLAT, 28, COL_CEILING ; $47
	collision SLOPE_1_4, 0, COL_MIRROR | COL_CEILING,  OPEN, 0, 0 ; $48
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $49
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4a
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4b
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $4e
	collision OPEN, 0, 0,  SLOPE_1_4, 0, COL_CEILING ; $4f
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $50
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $51
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $52
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $53
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $54
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $55
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $56
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $57
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $58
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $59
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5a
	collision OPEN, 0, 0,  SLOPE_1_4, 0, 0 ; $5b
	collision SLOPE_1_4, 0, COL_MIRROR,  SLOPE_1_4, -4, COL_MIRROR ; $5c
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5d
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5e
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $5f
	collision SLOPE_1_4, 4, 0,  SLOPE_1_4, 8, 0 ; $60
	collision SLOPE_1_4, 12, 0,  SLOPE_1_4, 16, 0 ; $61
	collision SLOPE_1_4, 20, 0,  SLOPE_1_4, 24, 0 ; $62
	collision SLOPE_1_4, 28, 0,  FLAT, 28, 0 ; $63
	collision FLAT, 28, 0,  SLOPE_1_4, 28, COL_MIRROR ; $64
	collision SLOPE_1_4, 24, COL_MIRROR,  SLOPE_1_4, 20, COL_MIRROR ; $65
	collision SLOPE_1_4, 16, COL_MIRROR,  SLOPE_1_4, 12, COL_MIRROR ; $66
	collision SLOPE_1_4, 8, COL_MIRROR,  SLOPE_1_4, 4, COL_MIRROR ; $67
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $68
	collision OPEN, 0, 0,  OPEN, 0, 0 ; $69

Map_UglyDucting:
	asset "Map_UglyDucting"
IF _US || _REVA || _JPPROTO

Padding_10:
	leftover $01d9
ELIF _PROTO

Padding_10:
	leftover $0207
ELIF _JP

Padding_10:
	ds 393, $00
ENDC
