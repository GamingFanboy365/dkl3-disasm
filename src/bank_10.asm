SECTION "Bank 10", ROMX[$4000], BANK[$10]

; bank number byte ($10)
BankNumber10:
	db BANK(@)
IF !_JP

; 8 big-endian pointers in bank 10: level headers, maps, tilesets, metatiles, object sets, object layouts, bonus headers, bonus object layouts
LevelMasterTable:
	dwbe LevelHeaderPointers
ELIF _JP

; 8 big-endian pointers in bank 10: level headers, maps, tilesets, metatiles, object sets, object layouts, bonus headers, bonus object layouts
LevelMasterTable:
	dwbe LevelHeaderPointers_2
ENDC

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
IF !_JP

LevelHeaderPointers:
	dwbe LevelHeader_SeabedShanty

LevelHeaderPointers_2:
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
ELIF _JP

LevelHeaderPointers:
	dwbe LevelPalettePointers

LevelHeaderPointers_2:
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
ENDC

LevelHeader_TotalRekoil:
	db $03, $00, $00, $00, $11, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $30, $32, $07, $15 ; start X/Y, star barrel X/Y
	db $30, $32, $32, $06, $0e, $05 ; return X/Y after bonus 1, bonus 2, warp
	db $06, $07, $c9 ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $01, $01 ; facing after each return
	db $06, $80 ; Y below which the player dies ($ffff = none)

LevelHeader_LiftshaftLottery:
	db $04, $00, $00, $00, $11, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $05, $45, $1c, $17 ; start X/Y, star barrel X/Y
	db $1a, $30, $03, $0c, $03, $16 ; return X/Y after bonus 1, bonus 2, warp
	db $08, $09, $ca ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $00, $00 ; facing after each return
	db $08, $e0 ; Y below which the player dies ($ffff = none)

LevelHeader_MillerInstinct:
	db $05, $00, $00, $00, $11, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $6d, $10, $43 ; start X/Y, star barrel X/Y
	db $10, $63, $0d, $15, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $0a, $0b, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $01, $01 ; facing after each return
	db $0d, $e0 ; Y below which the player dies ($ffff = none)

LevelHeader_BlackIceBlitz:
	db $09, $01, $01, $01, $12, $ff, $00 ; map, tileset, objects, flags, music, water row, particles
	db $02, $05, $6a, $07 ; start X/Y, star barrel X/Y
	db $ea, $04, $c6, $05, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $17, $16, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $00, $01 ; facing after each return
	db $01, $a0 ; Y below which the player dies ($ffff = none)

LevelHeader_PolarPitfalls:
	db $0a, $01, $01, $01, $15, $ff, $00 ; map, tileset, objects, flags, music, water row, particles
	db $02, $03, $74, $04 ; start X/Y, star barrel X/Y
	db $57, $06, $a1, $06, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $12, $13, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $01 ; facing after each return
	db $01, $e0 ; Y below which the player dies ($ffff = none)

LevelHeader_TundraBlunda:
	db $0b, $01, $01, $01, $15, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $0a, $03, $76, $04 ; start X/Y, star barrel X/Y
	db $02, $03, $50, $06, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $14, $15, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $01 ; facing after each return
	db $01, $80 ; Y below which the player dies ($ffff = none)

LevelHeader_BleakMagic:
	db $27, $01, $01, $09, $1b, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $04, $06, $00, $00 ; start X/Y, star barrel X/Y
	db $00, $00, $00, $00, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $ff, $ff, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $40 ; Y below which the player dies ($ffff = none)

LevelHeader_RedWharf:
	db $0c, $02, $02, $00, $0b, $08, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $07, $53, $04 ; start X/Y, star barrel X/Y
	db $4a, $07, $84, $07, $93, $06 ; return X/Y after bonus 1, bonus 2, warp
	db $18, $19, $cc ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $c0 ; Y below which the player dies ($ffff = none)

LevelHeader_FordKnocks:
	db $0d, $02, $02, $00, $0b, $08, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $05, $66, $04 ; start X/Y, star barrel X/Y
	db $31, $04, $7c, $02, $ba, $05 ; return X/Y after bonus 1, bonus 2, warp
	db $1a, $1b, $cd ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $c0 ; Y below which the player dies ($ffff = none)

LevelHeader_JettyJitters:
	db $0e, $02, $02, $00, $0b, $08, $ff ; map, tileset, objects, flags, music, water row, particles
	db $08, $05, $65, $04 ; start X/Y, star barrel X/Y
	db $97, $03, $54, $05, $ba, $05 ; return X/Y after bonus 1, bonus 2, warp
	db $1c, $1d, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $c0 ; Y below which the player dies ($ffff = none)

LevelHeader_KocoChannel:
	db $06, $03, $03, $00, $0c, $08, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $07, $4d, $0a ; start X/Y, star barrel X/Y
	db $47, $03, $89, $07, $9f, $05 ; return X/Y after bonus 1, bonus 2, warp
	db $0c, $0d, $cb ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $c0 ; Y below which the player dies ($ffff = none)

LevelHeader_RiverbankRiot:
	db $07, $03, $03, $00, $0c, $0c, $ff ; map, tileset, objects, flags, music, water row, particles
	db $05, $04, $5a, $09 ; start X/Y, star barrel X/Y
	db $12, $0f, $90, $0f, $9f, $05 ; return X/Y after bonus 1, bonus 2, warp
	db $0e, $0f, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $02, $40 ; Y below which the player dies ($ffff = none)

LevelHeader_SurfaceTension:
	db $08, $03, $03, $00, $0c, $09, $ff ; map, tileset, objects, flags, music, water row, particles
	db $0a, $08, $6c, $07 ; start X/Y, star barrel X/Y
	db $02, $06, $4c, $05, $9f, $05 ; return X/Y after bonus 1, bonus 2, warp
	db $10, $11, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $e0 ; Y below which the player dies ($ffff = none)

LevelHeader_SeabedShanty:
	db $00, $04, $04, $00, $10, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $04, $02, $10, $25 ; start X/Y, star barrel X/Y
	db $0b, $43, $33, $43, $43, $39 ; return X/Y after bonus 1, bonus 2, warp
	db $00, $01, $c8 ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $09, $00 ; Y below which the player dies ($ffff = none)

LevelHeader_CoralQuarrel:
	db $01, $04, $04, $00, $10, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $45, $2c, $3d ; start X/Y, star barrel X/Y
	db $1c, $3b, $08, $17, $06, $04 ; return X/Y after bonus 1, bonus 2, warp
	db $02, $03, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $01, $01 ; facing after each return
	db $09, $20 ; Y below which the player dies ($ffff = none)

LevelHeader_DeepReefGrief:
	db $02, $04, $04, $00, $10, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $07, $36, $0b ; start X/Y, star barrel X/Y
	db $22, $02, $41, $33, $08, $17 ; return X/Y after bonus 1, bonus 2, warp
	db $04, $05, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $00, $01 ; facing after each return
	db $09, $60 ; Y below which the player dies ($ffff = none)

LevelHeader_BarbosBastion:
	db $24, $04, $04, $00, $1b, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $03, $00, $00 ; start X/Y, star barrel X/Y
	db $00, $00, $00, $00, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $ff, $ff, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $20 ; Y below which the player dies ($ffff = none)

LevelHeader_MinkyMischief:
	db $0f, $05, $05, $00, $0e, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $2e, $1f, $23 ; start X/Y, star barrel X/Y
	db $1b, $24, $3c, $01, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $1e, $1f, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $06, $20 ; Y below which the player dies ($ffff = none)

LevelHeader_RedwoodRampage:
	db $10, $05, $05, $00, $0e, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $03, $1f, $0a ; start X/Y, star barrel X/Y
	db $03, $14, $28, $19, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $20, $21, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $05, $00 ; Y below which the player dies ($ffff = none)

LevelHeader_SimianShimmy:
	db $11, $05, $05, $08, $0e, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $3e, $20, $1a, $1f ; start X/Y, star barrel X/Y
	db $23, $12, $12, $06, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $22, $23, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $01, $00 ; facing after each return
	db $04, $60 ; Y below which the player dies ($ffff = none)

LevelHeader_ArichAttack:
	db $25, $05, $05, $00, $1b, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $06, $00, $00 ; start X/Y, star barrel X/Y
	db $00, $00, $00, $00, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $ff, $ff, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $20 ; Y below which the player dies ($ffff = none)

LevelHeader_VertigoVerge:
	db $12, $06, $06, $00, $0f, $ff, $01 ; map, tileset, objects, flags, music, water row, particles
	db $02, $05, $09, $3c ; start X/Y, star barrel X/Y
	db $0d, $22, $09, $5f, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $24, $25, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $01, $00 ; facing after each return
	db $0c, $60 ; Y below which the player dies ($ffff = none)

LevelHeader_RockfaceChase:
	db $13, $06, $06, $00, $0f, $ff, $01 ; map, tileset, objects, flags, music, water row, particles
	db $02, $43, $15, $1b ; start X/Y, star barrel X/Y
	db $0a, $25, $33, $04, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $26, $27, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $01, $00 ; facing after each return
	db $08, $a0 ; Y below which the player dies ($ffff = none)

LevelHeader_ClifftopCritters:
	db $14, $06, $06, $08, $0f, $ff, $01 ; map, tileset, objects, flags, music, water row, particles
	db $20, $04, $14, $2b ; start X/Y, star barrel X/Y
	db $09, $16, $07, $66, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $28, $29, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $0e, $80 ; Y below which the player dies ($ffff = none)

LevelHeader_RocketeerRally:
	db $15, $07, $07, $08, $15, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $17, $6d, $0e, $2e ; start X/Y, star barrel X/Y
	db $18, $5c, $06, $0d, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $2a, $2b, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $0e, $00 ; Y below which the player dies ($ffff = none)

LevelHeader_FootlooseFalls:
	db $16, $07, $07, $00, $15, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $51, $1c, $2b ; start X/Y, star barrel X/Y
	db $18, $33, $2c, $03, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $2c, $2d, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $01, $00 ; facing after each return
	db $0a, $80 ; Y below which the player dies ($ffff = none)

LevelHeader_RicketyRapids:
	db $17, $07, $07, $08, $15, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $48, $36, $29, $1f ; start X/Y, star barrel X/Y
	db $32, $21, $03, $05, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $2e, $2f, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $00, $00 ; facing after each return
	db $07, $60 ; Y below which the player dies ($ffff = none)

LevelHeader_StalagmiteFrights:
	db $18, $08, $08, $00, $16, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $15, $60, $14 ; start X/Y, star barrel X/Y
	db $3f, $06, $05, $21, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $30, $31, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $05, $20 ; Y below which the player dies ($ffff = none)

LevelHeader_HauntedHollows:
	db $19, $08, $08, $48, $16, $25, $ff ; map, tileset, objects, flags, music, water row, particles
	db $3a, $2d, $24, $1b ; start X/Y, star barrel X/Y
	db $1e, $31, $18, $13, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $32, $33, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $00, $00 ; facing after each return
	db $07, $20 ; Y below which the player dies ($ffff = none)

LevelHeader_GhoulishGrotto:
	db $1a, $08, $08, $00, $16, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $08, $1a, $2b ; start X/Y, star barrel X/Y
	db $1b, $22, $20, $35, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $34, $35, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $01, $00 ; facing after each return
	db $08, $e0 ; Y below which the player dies ($ffff = none)

LevelHeader_KRoolsLastStand:
	db $29, $08, $08, $00, $1b, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $06, $07, $00, $00 ; start X/Y, star barrel X/Y
	db $00, $00, $00, $00, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $ff, $ff, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $60 ; Y below which the player dies ($ffff = none)

LevelHeader_JungleJeopardy:
	db $1b, $09, $09, $00, $13, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $04, $86, $05 ; start X/Y, star barrel X/Y
	db $3d, $07, $c5, $07, $02, $02 ; return X/Y after bonus 1, bonus 2, warp
	db $36, $37, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $01 ; facing after each return
	db $01, $60 ; Y below which the player dies ($ffff = none)

LevelHeader_TropicalTightropes:
	db $1c, $09, $09, $00, $13, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $05, $04, $5e, $06 ; start X/Y, star barrel X/Y
	db $5a, $06, $e7, $01, $02, $02 ; return X/Y after bonus 1, bonus 2, warp
	db $38, $39, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $01, $01 ; facing after each return
	db $01, $80 ; Y below which the player dies ($ffff = none)

LevelHeader_RainforestRumble:
	db $1d, $09, $09, $00, $13, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $10, $04, $65, $03 ; start X/Y, star barrel X/Y
	db $d4, $03, $10, $04, $10, $04 ; return X/Y after bonus 1, bonus 2, warp
	db $3a, $3b, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $01 ; facing after each return
	db $01, $40 ; Y below which the player dies ($ffff = none)

LevelHeader_KarbineKaos:
	db $1e, $0a, $0a, $00, $0d, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $06, $27, $15 ; start X/Y, star barrel X/Y
	db $41, $06, $1d, $28, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $3c, $3d, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $00, $01 ; facing after each return
	db $05, $40 ; Y below which the player dies ($ffff = none)

LevelHeader_BazukaBombard:
	db $1f, $0a, $0a, $00, $0d, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $44, $2a, $25 ; start X/Y, star barrel X/Y
	db $08, $30, $3f, $16, $02, $02 ; return X/Y after bonus 1, bonus 2, warp
	db $3e, $3f, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $01, $01 ; facing after each return
	db $08, $c0 ; Y below which the player dies ($ffff = none)

LevelHeader_KuchukaKarnage:
	db $20, $0a, $0a, $00, $0d, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $26, $2c, $14 ; start X/Y, star barrel X/Y
	db $4c, $1f, $04, $08, $02, $02 ; return X/Y after bonus 1, bonus 2, warp
	db $40, $41, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $01 ; facing after each return
	db $05, $40 ; Y below which the player dies ($ffff = none)

LevelHeader_BarrelBoulevard:
	db $21, $0a, $0a, $08, $0d, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $1b, $06, $0a, $24 ; start X/Y, star barrel X/Y
	db $33, $17, $2f, $45, $02, $02 ; return X/Y after bonus 1, bonus 2, warp
	db $42, $43, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $00, $01 ; facing after each return
IF !_PROTO
	db $ff, $ff ; Y below which the player dies ($ffff = none)
ELIF _PROTO
	db $0a, $00 ; Y below which the player dies ($ffff = none)
ENDC

LevelHeader_KrazyKaos:
	db $26, $0a, $0a, $00, $1b, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $09, $00, $00 ; start X/Y, star barrel X/Y
	db $00, $00, $00, $00, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $ff, $ff, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $80 ; Y below which the player dies ($ffff = none)

LevelHeader_UglyDucting:
	db $22, $0b, $0b, $40, $16, $1d, $ff ; map, tileset, objects, flags, music, water row, particles
	db $22, $2f, $12, $1a ; start X/Y, star barrel X/Y
	db $04, $2b, $2d, $0d, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $44, $45, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $01, $01 ; facing after each return
	db $06, $60 ; Y below which the player dies ($ffff = none)

LevelHeader_WhiplashDash:
	db $23, $0b, $0b, $00, $12, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $04, $6c, $06 ; start X/Y, star barrel X/Y
	db $be, $04, $be, $04, $02, $02 ; return X/Y after bonus 1, bonus 2, warp
	db $46, $47, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $01, $01, $01 ; facing after each return
	db $01, $a0 ; Y below which the player dies ($ffff = none)

LevelHeader_KRoolDuel:
	db $28, $0b, $0b, $40, $1b, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $04, $02, $00, $00 ; start X/Y, star barrel X/Y
	db $00, $00, $00, $00, $00, $00 ; return X/Y after bonus 1, bonus 2, warp
	db $ff, $ff, $ff ; stage IDs of bonus 1, bonus 2, warp ($ff = none)
	db $00, $00, $00 ; facing after each return
	db $01, $40 ; Y below which the player dies ($ffff = none)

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
	db $30, $00, $00, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $20, $04 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $00, $e0 ; start X/Y, Y below which the player dies

StageHeader_TotalRekoil_Bonus2:
	db $31, $00, $00, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $22 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $01, $20 ; start X/Y, Y below which the player dies

StageHeader_LiftshaftLottery_Bonus1:
	db $32, $00, $00, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $35, $33 ; stage type, time limit (BCD), item count (BCD)
	db $04, $0e, $02, $00 ; start X/Y, Y below which the player dies

StageHeader_LiftshaftLottery_Bonus2:
	db $33, $00, $00, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $30, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $0c, $01, $e0 ; start X/Y, Y below which the player dies

StageHeader_MillerInstinct_Bonus1:
	db $34, $00, $00, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $30, $36 ; stage type, time limit (BCD), item count (BCD)
	db $02, $03, $01, $80 ; start X/Y, Y below which the player dies

StageHeader_MillerInstinct_Bonus2:
	db $35, $00, $00, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $07, $0b, $01, $a0 ; start X/Y, Y below which the player dies

StageHeader_TotalRekoil_Warp:
	db $73, $00, $00, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $10, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $00, $e0 ; start X/Y, Y below which the player dies

StageHeader_LiftshaftLottery_Warp:
	db $74, $00, $00, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $10, $00 ; stage type, time limit (BCD), item count (BCD)
	db $04, $04, $01, $00 ; start X/Y, Y below which the player dies

StageHeader_RedWharf_Bonus1:
	db $42, $02, $02, $00, $f3, $04, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $15, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $03, $01, $20 ; start X/Y, Y below which the player dies

StageHeader_RedWharf_Bonus2:
	db $43, $02, $02, $00, $f3, $08, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $15, $15 ; stage type, time limit (BCD), item count (BCD)
	db $02, $07, $01, $a0 ; start X/Y, Y below which the player dies

StageHeader_FordKnocks_Bonus1:
	db $44, $02, $02, $00, $f3, $07, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $15, $02 ; stage type, time limit (BCD), item count (BCD)
	db $02, $06, $02, $07 ; start X/Y, Y below which the player dies

; 2 surplus bytes $01,$60 at the end of a 16-byte stage header; never read (see notes)
StageHeader_FordKnocks_Bonus1_Extra:
	baserom $0002

StageHeader_FordKnocks_Bonus2:
	db $45, $02, $02, $00, $f3, $09, $ff ; map, tileset, objects, flags, music, water row, particles
IF !_PROTO
	db $02, $15, $04 ; stage type, time limit (BCD), item count (BCD)
ELIF _PROTO
	db $02, $15, $05 ; stage type, time limit (BCD), item count (BCD)
ENDC
	db $02, $02, $02, $04 ; start X/Y, Y below which the player dies

; 2 surplus bytes $01,$00 at the end of a 16-byte stage header; never read (see notes)
StageHeader_FordKnocks_Bonus2_Extra:
	baserom $0002

StageHeader_JettyJitters_Bonus1:
	db $46, $02, $02, $00, $f3, $07, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $80 ; start X/Y, Y below which the player dies

StageHeader_JettyJitters_Bonus2:
	db $47, $02, $02, $00, $f3, $09, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $40, $63 ; stage type, time limit (BCD), item count (BCD)
	db $08, $08, $01, $c0 ; start X/Y, Y below which the player dies

StageHeader_RedWharf_Warp:
	db $76, $02, $02, $00, $f3, $07, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $10, $00 ; stage type, time limit (BCD), item count (BCD)
	db $03, $04, $00, $e0 ; start X/Y, Y below which the player dies

StageHeader_FordKnocks_Warp:
	db $77, $02, $02, $00, $f3, $05, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $10, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_KocoChannel_Bonus1:
	db $36, $03, $03, $00, $f3, $06, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $a0 ; start X/Y, Y below which the player dies

StageHeader_KocoChannel_Bonus2:
	db $37, $03, $03, $00, $f3, $04, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $35, $30 ; stage type, time limit (BCD), item count (BCD)
	db $02, $03, $01, $60 ; start X/Y, Y below which the player dies

StageHeader_RiverbankRiot_Bonus1:
	db $38, $03, $03, $00, $f3, $06, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_RiverbankRiot_Bonus2:
	db $39, $03, $03, $00, $f3, $0f, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $25, $06 ; stage type, time limit (BCD), item count (BCD)
	db $02, $03, $01, $c0 ; start X/Y, Y below which the player dies

StageHeader_SurfaceTension_Bonus1:
	db $3a, $03, $03, $00, $f3, $06, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $15, $04 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $60 ; start X/Y, Y below which the player dies

StageHeader_SurfaceTension_Bonus2:
	db $3b, $03, $03, $00, $f3, $07, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $25, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $a0 ; start X/Y, Y below which the player dies

StageHeader_KocoChannel_Warp:
	db $75, $03, $03, $00, $f3, $05, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $10, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $00, $e0 ; start X/Y, Y below which the player dies

StageHeader_SeabedShanty_Bonus1:
	db $2a, $04, $04, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $30, $05 ; stage type, time limit (BCD), item count (BCD)
	db $0b, $06, $02, $00 ; start X/Y, Y below which the player dies

StageHeader_SeabedShanty_Bonus2:
	db $2b, $04, $04, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $30, $42 ; stage type, time limit (BCD), item count (BCD)
	db $03, $0b, $02, $00 ; start X/Y, Y below which the player dies

StageHeader_CoralQuarrel_Bonus1:
	db $2c, $04, $04, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $03, $03, $01, $20 ; start X/Y, Y below which the player dies

StageHeader_CoralQuarrel_Bonus2:
	db $2d, $04, $04, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $12 ; stage type, time limit (BCD), item count (BCD)
	db $03, $04, $01, $a0 ; start X/Y, Y below which the player dies

StageHeader_DeepReefGrief_Bonus1:
	db $2e, $04, $04, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $30, $32 ; stage type, time limit (BCD), item count (BCD)
	db $0a, $03, $02, $00 ; start X/Y, Y below which the player dies

StageHeader_DeepReefGrief_Bonus2:
	db $2f, $04, $04, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $40, $00 ; stage type, time limit (BCD), item count (BCD)
	db $03, $04, $02, $60 ; start X/Y, Y below which the player dies

StageHeader_SeabedShanty_Warp:
	db $72, $04, $04, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $03, $10, $00 ; stage type, time limit (BCD), item count (BCD)
	db $04, $04, $01, $20 ; start X/Y, Y below which the player dies

StageHeader_PolarPitfalls_Bonus1:
	db $3c, $01, $01, $01, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $15, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $06, $01, $20 ; start X/Y, Y below which the player dies

StageHeader_PolarPitfalls_Bonus2:
	db $3d, $01, $01, $01, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $15, $04 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $c0 ; start X/Y, Y below which the player dies

StageHeader_TundraBlunda_Bonus1:
	db $3e, $01, $01, $01, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $25, $03 ; stage type, time limit (BCD), item count (BCD)
	db $02, $07, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_TundraBlunda_Bonus2:
	db $3f, $01, $01, $01, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $80 ; start X/Y, Y below which the player dies

StageHeader_BlackIceBlitz_Bonus2:
	db $40, $01, $01, $01, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $10, $18 ; stage type, time limit (BCD), item count (BCD)
	db $03, $03, $01, $20 ; start X/Y, Y below which the player dies

StageHeader_BlackIceBlitz_Bonus1:
	db $41, $01, $01, $01, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $15, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $07, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_MinkyMischief_Bonus1:
	db $48, $05, $05, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $22 ; stage type, time limit (BCD), item count (BCD)
	db $09, $13, $02, $c0 ; start X/Y, Y below which the player dies

StageHeader_MinkyMischief_Bonus2:
	db $49, $05, $05, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $40, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $0d, $02, $20 ; start X/Y, Y below which the player dies

StageHeader_RedwoodRampage_Bonus1:
	db $4a, $05, $05, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $30, $00 ; stage type, time limit (BCD), item count (BCD)
	db $03, $1a, $03, $a0 ; start X/Y, Y below which the player dies

StageHeader_RedwoodRampage_Bonus2:
	db $4b, $05, $05, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $40, $08 ; stage type, time limit (BCD), item count (BCD)
	db $03, $0c, $03, $60 ; start X/Y, Y below which the player dies

StageHeader_SimianShimmy_Bonus1:
	db $4c, $05, $05, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $27 ; stage type, time limit (BCD), item count (BCD)
	db $03, $0e, $02, $20 ; start X/Y, Y below which the player dies

StageHeader_SimianShimmy_Bonus2:
	db $4d, $05, $05, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $40, $00 ; stage type, time limit (BCD), item count (BCD)
	db $03, $0e, $02, $40 ; start X/Y, Y below which the player dies

StageHeader_VertigoVerge_Bonus1:
	db $4e, $06, $06, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $30, $11 ; stage type, time limit (BCD), item count (BCD)
	db $04, $0a, $01, $80 ; start X/Y, Y below which the player dies

StageHeader_VertigoVerge_Bonus2:
	db $4f, $06, $06, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $0b, $10, $02, $40 ; start X/Y, Y below which the player dies

StageHeader_RockfaceChase_Bonus1:
	db $50, $06, $06, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $20, $05 ; stage type, time limit (BCD), item count (BCD)
	db $07, $06, $01, $60 ; start X/Y, Y below which the player dies

StageHeader_RockfaceChase_Bonus2:
	db $51, $06, $06, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $27 ; stage type, time limit (BCD), item count (BCD)
	db $03, $09, $02, $00 ; start X/Y, Y below which the player dies

StageHeader_ClifftopCritters_Bonus1:
	db $52, $06, $06, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $08 ; stage type, time limit (BCD), item count (BCD)
	db $0a, $0a, $01, $80 ; start X/Y, Y below which the player dies

StageHeader_ClifftopCritters_Bonus2:
	db $53, $06, $06, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $30, $00 ; stage type, time limit (BCD), item count (BCD)
	db $05, $16, $03, $00 ; start X/Y, Y below which the player dies

StageHeader_RocketeerRally_Bonus1:
	db $54, $07, $07, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $40, $08 ; stage type, time limit (BCD), item count (BCD)
	db $06, $15, $03, $00 ; start X/Y, Y below which the player dies

StageHeader_RocketeerRally_Bonus2:
	db $55, $07, $07, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $25, $06 ; stage type, time limit (BCD), item count (BCD)
	db $07, $18, $03, $60 ; start X/Y, Y below which the player dies

StageHeader_FootlooseFalls_Bonus1:
	db $56, $07, $07, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $35, $18 ; stage type, time limit (BCD), item count (BCD)
	db $03, $11, $02, $80 ; start X/Y, Y below which the player dies

StageHeader_FootlooseFalls_Bonus2:
	db $57, $07, $07, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $03, $12, $02, $a0 ; start X/Y, Y below which the player dies

StageHeader_RicketyRapids_Bonus1:
	db $58, $07, $07, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $30, $00 ; stage type, time limit (BCD), item count (BCD)
	db $06, $14, $ff, $ff ; start X/Y, Y below which the player dies

StageHeader_RicketyRapids_Bonus2:
	db $59, $07, $07, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $06 ; stage type, time limit (BCD), item count (BCD)
	db $07, $14, $ff, $ff ; start X/Y, Y below which the player dies

StageHeader_StalagmiteFrights_Bonus1:
	db $5a, $08, $08, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $03, $07, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_StalagmiteFrights_Bonus2:
	db $5b, $08, $08, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $30, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $0d, $02, $00 ; start X/Y, Y below which the player dies

StageHeader_HauntedHollows_Bonus1:
	db $5c, $08, $08, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $12 ; stage type, time limit (BCD), item count (BCD)
	db $02, $07, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_HauntedHollows_Bonus2:
	db $5d, $08, $08, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $40, $09 ; stage type, time limit (BCD), item count (BCD)
IF !_PROTO
	db $03, $06, $01, $80 ; start X/Y, Y below which the player dies
ELIF _PROTO
	db $03, $06, $01, $60 ; start X/Y, Y below which the player dies
ENDC

StageHeader_GhoulishGrotto_Bonus1:
	db $5e, $08, $08, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $20 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $03, $40 ; start X/Y, Y below which the player dies

StageHeader_GhoulishGrotto_Bonus2:
	db $5f, $08, $08, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $30, $05 ; stage type, time limit (BCD), item count (BCD)
	db $02, $08, $01, $60 ; start X/Y, Y below which the player dies

StageHeader_JungleJeopardy_Bonus1:
	db $60, $09, $09, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $18 ; stage type, time limit (BCD), item count (BCD)
	db $04, $01, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_JungleJeopardy_Bonus2:
	db $61, $09, $09, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $30, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $00 ; start X/Y, Y below which the player dies

StageHeader_TropicalTightropes_Bonus1:
	db $62, $09, $09, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $35, $09 ; stage type, time limit (BCD), item count (BCD)
	db $1b, $07, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_TropicalTightropes_Bonus2:
	db $63, $09, $09, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $15, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $00 ; start X/Y, Y below which the player dies

StageHeader_RainforestRumble_Bonus1:
	db $64, $09, $09, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $12 ; stage type, time limit (BCD), item count (BCD)
	db $16, $03, $02, $00 ; start X/Y, Y below which the player dies

StageHeader_RainforestRumble_Bonus2:
	db $65, $09, $09, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $04 ; stage type, time limit (BCD), item count (BCD)
	db $13, $07, $01, $e0 ; start X/Y, Y below which the player dies

StageHeader_KarbineKaos_Bonus1:
	db $66, $0a, $0a, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $30, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $40 ; start X/Y, Y below which the player dies

StageHeader_KarbineKaos_Bonus2:
	db $67, $0a, $0a, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $09 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $20 ; start X/Y, Y below which the player dies

StageHeader_BazukaBombard_Bonus1:
	db $68, $0a, $0a, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $11 ; stage type, time limit (BCD), item count (BCD)
	db $03, $21, $04, $80 ; start X/Y, Y below which the player dies

StageHeader_BazukaBombard_Bonus2:
	db $69, $0a, $0a, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $20, $06 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $01, $c0 ; start X/Y, Y below which the player dies

StageHeader_KuchukaKarnage_Bonus1:
	db $6a, $0a, $0a, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $18 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $01, $00 ; start X/Y, Y below which the player dies

StageHeader_KuchukaKarnage_Bonus2:
	db $6b, $0a, $0a, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $13 ; stage type, time limit (BCD), item count (BCD)
	db $03, $1a, $03, $80 ; start X/Y, Y below which the player dies

StageHeader_BarrelBoulevard_Bonus1:
	db $6c, $0a, $0a, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $20, $16 ; stage type, time limit (BCD), item count (BCD)
	db $02, $0a, $01, $c0 ; start X/Y, Y below which the player dies

StageHeader_BarrelBoulevard_Bonus2:
	db $6d, $0a, $0a, $08, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $00, $20, $00 ; stage type, time limit (BCD), item count (BCD)
	db $02, $08, $01, $c0 ; start X/Y, Y below which the player dies

StageHeader_UglyDucting_Bonus1:
	db $6e, $0b, $0b, $00, $f3, $00, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $30, $19 ; stage type, time limit (BCD), item count (BCD)
	db $02, $10, $02, $60 ; start X/Y, Y below which the player dies

StageHeader_UglyDucting_Bonus2:
	db $6f, $0b, $0b, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $02, $20, $05 ; stage type, time limit (BCD), item count (BCD)
	db $02, $0a, $01, $a0 ; start X/Y, Y below which the player dies

StageHeader_WhiplashDash_Bonus1:
	db $70, $0b, $0b, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $35, $09 ; stage type, time limit (BCD), item count (BCD)
	db $02, $04, $00, $e0 ; start X/Y, Y below which the player dies

StageHeader_WhiplashDash_Bonus2:
	db $71, $0b, $0b, $00, $f3, $ff, $ff ; map, tileset, objects, flags, music, water row, particles
	db $01, $10, $15 ; stage type, time limit (BCD), item count (BCD)
	db $02, $05, $01, $20 ; start X/Y, Y below which the player dies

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
IF !_PROTO

ObjectLayout_Coral:
	baserom $0108
ELIF _PROTO

ObjectLayout_Coral:
	baserom $0105
ENDC

ObjectLayout_Mill:
	baserom $013e

ObjectLayout_River:
	baserom $0123
IF !_PROTO

ObjectLayout_Stilt:
	baserom $015c
ELIF _PROTO

ObjectLayout_Stilt:
	baserom $0159
ENDC

ObjectLayout_Snow:
	baserom $0129

ObjectLayout_Tree:
	baserom $017d

ObjectLayout_Cliff:
	baserom $00cf
IF !_PROTO

ObjectLayout_Falls:
	baserom $017d
ELIF _PROTO

ObjectLayout_Falls:
	baserom $017a
ENDC

ObjectLayout_Cave:
	baserom $0123
IF !_PROTO

ObjectLayout_Jungle:
	baserom $0105

ObjectLayout_Machine:
	baserom $013e

ObjectLayout_Tube:
	baserom $0114
ELIF _PROTO

ObjectLayout_Jungle:
	baserom $00f9

ObjectLayout_Machine:
	baserom $0132

ObjectLayout_Tube:
	baserom $010e
ENDC

BonusObjectLayout_Coral:
	baserom $0060
IF !_PROTO

BonusObjectLayout_Mill:
	baserom $005a
ELIF _PROTO

BonusObjectLayout_Mill:
	baserom $0057
ENDC

BonusObjectLayout_River:
	baserom $0057
IF !_PROTO

BonusObjectLayout_Stilt:
	baserom $0063
ELIF _PROTO

BonusObjectLayout_Stilt:
	baserom $0060
ENDC

BonusObjectLayout_Snow:
	baserom $004e

BonusObjectLayout_Tree:
	baserom $0078
IF !_PROTO

BonusObjectLayout_Cliff:
	baserom $0039

BonusObjectLayout_Falls:
	baserom $005a
ELIF _PROTO

BonusObjectLayout_Cliff:
	baserom $0036

BonusObjectLayout_Falls:
	baserom $0057
ENDC

BonusObjectLayout_Cave:
	baserom $0066

BonusObjectLayout_Jungle:
	baserom $0054

BonusObjectLayout_Machine:
	baserom $005d
IF _US || _REVA || _JPPROTO

BonusObjectLayout_Tube:
	baserom $0042
ELIF _PROTO

BonusObjectLayout_Tube:
	baserom $0045
ELIF _JP

BonusObjectLayout_Tube:
	baserom $0048
ENDC

SpriteSet_00:
	baserom $0048

SpriteSet_01:
	baserom $0020

SpriteSet_02:
	baserom $0038

SpriteSet_03:
	baserom $0030

SpriteSet_04:
	baserom $0010

SpriteSet_05:
	baserom $0030

SpriteSet_06:
	baserom $0040

SpriteSet_07:
	baserom $0020

SpriteSet_08:
	baserom $00e0

SpriteSet_09:
	baserom $0080

SpriteSet_10:
	baserom $0028

SpriteSet_11:
	baserom $0028

SpriteSet_12:
	baserom $0038

SpriteSet_13:
	baserom $0048

SpriteSet_14:
	baserom $0018

SpriteSet_15:
	baserom $0140

SpriteSet_16:
	baserom $0008

SpriteSet_17:
	baserom $0140

SpriteSet_18:
	baserom $0020

SpriteSet_19:
	baserom $0038

SpriteSet_20:
	baserom $0020

SpriteSet_21:
	baserom $0018

SpriteSet_22:
	baserom $00a0

SpriteSet_23:
	baserom $0040

SpriteSet_24:
	baserom $0038

SpriteSet_25:
	baserom $0028

SpriteSet_26:
	baserom $0010

SpriteSet_27:
	baserom $0038

SpriteSet_28:
	baserom $0030

SpriteSet_29:
	baserom $0030

SpriteSet_30:
	baserom $0008

SpriteSet_31:
	baserom $0028

SpriteSet_32:
	baserom $0078

SpriteSet_33:
	baserom $0028

SpriteSet_34:
	baserom $0028

SpriteSet_35:
	baserom $0068

SpriteSet_36:
	baserom $0010

SpriteSet_37:
	baserom $0028

MetatileProps_Snow:
	baserom $019c

MetatileProps_Coral:
	baserom $00c8

MetatileProps_Mill:
	baserom $01b4

MetatileProps_River:
	baserom $01a0

MetatileProps_Stilt:
	baserom $01fc

MetatileProps_Tree:
	baserom $01ac

MetatileProps_Cliff:
	baserom $013c

MetatileProps_Falls:
	baserom $0130

MetatileProps_Cave:
	baserom $011c

MetatileProps_Jungle:
	baserom $0114

MetatileProps_Machine:
	baserom $017c

MetatileProps_Tube:
	baserom $01a8
IF _US || _REVA || _JPPROTO

Map_UglyDucting:
	baserom $046f

Padding_10:
	baserom_rest
ELIF _PROTO

Map_UglyDucting:
	baserom $0471

Padding_10:
	baserom_rest
ELIF _JP

Map_UglyDucting:
	baserom $046f

Padding_10:
	ds 393, $00
ENDC
