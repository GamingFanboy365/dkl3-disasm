SECTION "Bank 18", ROMX[$4000], BANK[$18]
	db BANK(@)

Map_RocketeerRally:
	baserom $046c

Map_SeabedShanty_Bonus1:
	baserom $00e0

Map_SeabedShanty_Bonus2:
	baserom $0109

Map_CoralQuarrel_Bonus1:
	baserom $0096

Map_CoralQuarrel_Bonus2:
	baserom $00b6

Map_DeepReefGrief_Bonus1:
	baserom $00bf

Map_DeepReefGrief_Bonus2:
	baserom $00b4
IF !_PROTO

Map_TotalRekoil_Bonus1:
	baserom $0058
ELIF _PROTO

Map_TotalRekoil_Bonus1:
	baserom $0059
ENDC

Map_TotalRekoil_Bonus2:
	baserom $0074

Map_LiftshaftLottery_Bonus1:
	baserom $008d

Map_LiftshaftLottery_Bonus2:
	baserom $00c1

Map_MillerInstinct_Bonus1:
	baserom $00ca

Map_MillerInstinct_Bonus2:
	baserom $004a

Map_KocoChannel_Bonus1:
	baserom $00c1

Map_KocoChannel_Bonus2:
	baserom $00da

Map_RiverbankRiot_Bonus1:
	baserom $0092

Map_RiverbankRiot_Bonus2:
	baserom $008c

Map_SurfaceTension_Bonus1:
	baserom $0067

Map_SurfaceTension_Bonus2:
	baserom $00ad

Map_PolarPitfalls_Bonus1:
	baserom $00a8
IF !_PROTO

Map_PolarPitfalls_Bonus2:
	baserom $00cb
ELIF _PROTO

Map_PolarPitfalls_Bonus2:
	baserom $00c7
ENDC

Map_TundraBlunda_Bonus1:
	baserom $0094

Map_TundraBlunda_Bonus2:
	baserom $00c7

Map_BlackIceBlitz_Bonus2:
	baserom $00d4

Map_BlackIceBlitz_Bonus1:
	baserom $0093

Map_RedWharf_Bonus1:
	baserom $00a8

Map_RedWharf_Bonus2:
	baserom $0086

Map_FordKnocks_Bonus1:
	baserom $00a0
IF !_PROTO

Map_FordKnocks_Bonus2:
	baserom $0047
ELIF _PROTO

Map_FordKnocks_Bonus2:
	baserom $0073
ENDC

Map_JettyJitters_Bonus1:
	baserom $00d5
IF !_PROTO

Map_JettyJitters_Bonus2:
	baserom $00f3
ELIF _PROTO

Map_JettyJitters_Bonus2:
	baserom $00f2
ENDC

Map_MinkyMischief_Bonus1:
	baserom $00b4

Map_MinkyMischief_Bonus2:
	baserom $00e6
IF !_PROTO

Map_RedwoodRampage_Bonus1:
	baserom $00c8
ELIF _PROTO

Map_RedwoodRampage_Bonus1:
	baserom $00c9
ENDC

Map_RedwoodRampage_Bonus2:
	baserom $00d7

Map_SimianShimmy_Bonus1:
	baserom $00be

Map_SimianShimmy_Bonus2:
	baserom $0123
IF !_PROTO

Map_VertigoVerge_Bonus1:
	baserom $0050
ELIF _PROTO

Map_VertigoVerge_Bonus1:
	baserom $0054
ENDC

Map_VertigoVerge_Bonus2:
	baserom $00b2

Map_RockfaceChase_Bonus1:
	baserom $00e4

Map_RockfaceChase_Bonus2:
	baserom $00a6

Map_ClifftopCritters_Bonus1:
	baserom $0060

Map_ClifftopCritters_Bonus2:
	baserom $008d

Map_SeabedShanty_Warp:
	baserom $006c

Map_TotalRekoil_Warp:
	baserom $003e

Map_LiftshaftLottery_Warp:
	baserom $004e

Map_KocoChannel_Warp:
	baserom $001f

Map_RedWharf_Warp:
	baserom $003e

Map_FordKnocks_Warp:
	baserom $0054
IF !_PROTO

Map_FootlooseFalls:
	baserom $0517
ELIF _PROTO

Map_FootlooseFalls:
	baserom $0510
ENDC

Map_RicketyRapids:
	baserom $057e

Map_RocketeerRally_Bonus1:
	baserom $0084

Map_RocketeerRally_Bonus2:
	baserom $0066
IF !_PROTO

Map_FootlooseFalls_Bonus1:
	baserom $0085
ELIF _PROTO

Map_FootlooseFalls_Bonus1:
	baserom $0089
ENDC

Map_FootlooseFalls_Bonus2:
	baserom $0051

Map_RicketyRapids_Bonus1:
	baserom $007d

Map_RicketyRapids_Bonus2:
	baserom $0072
IF !_PROTO

Map_SimianShimmy:
	baserom $0403
ELIF _PROTO

Map_SimianShimmy:
	baserom $03fb
ENDC

Map_StalagmiteFrights_Bonus1:
	baserom $00b8
IF !_PROTO

Map_StalagmiteFrights_Bonus2:
	baserom $00fd
ELIF _PROTO

Map_StalagmiteFrights_Bonus2:
	baserom $00fe
ENDC

Map_HauntedHollows_Bonus1:
	baserom $00a3
IF !_PROTO

Map_HauntedHollows_Bonus2:
	baserom $0126
ELIF _PROTO

Map_HauntedHollows_Bonus2:
	baserom $0104
ENDC

Map_GhoulishGrotto_Bonus1:
	baserom $00c2

Map_GhoulishGrotto_Bonus2:
	baserom $007e

Map_StalagmiteFrights:
	baserom $06a8
IF !_JP

Padding_18:
	baserom_rest
ELIF _JP

Padding_18_2:
	ds 245, $00
ENDC
