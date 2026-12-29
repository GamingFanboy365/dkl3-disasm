SECTION "Bank 18", ROMX[$4000], BANK[$18]
	db BANK(@)

Map_RocketeerRally:
	asset "Map_RocketeerRally"

Map_SeabedShanty_Bonus1:
	asset "Map_SeabedShanty_Bonus1"

Map_SeabedShanty_Bonus2:
	asset "Map_SeabedShanty_Bonus2"

Map_CoralQuarrel_Bonus1:
	asset "Map_CoralQuarrel_Bonus1"

Map_CoralQuarrel_Bonus2:
	asset "Map_CoralQuarrel_Bonus2"

Map_DeepReefGrief_Bonus1:
	asset "Map_DeepReefGrief_Bonus1"

Map_DeepReefGrief_Bonus2:
	asset "Map_DeepReefGrief_Bonus2"

Map_TotalRekoil_Bonus1:
	asset "Map_TotalRekoil_Bonus1"

Map_TotalRekoil_Bonus2:
	asset "Map_TotalRekoil_Bonus2"

Map_LiftshaftLottery_Bonus1:
	asset "Map_LiftshaftLottery_Bonus1"

Map_LiftshaftLottery_Bonus2:
	asset "Map_LiftshaftLottery_Bonus2"

Map_MillerInstinct_Bonus1:
	asset "Map_MillerInstinct_Bonus1"

Map_MillerInstinct_Bonus2:
	asset "Map_MillerInstinct_Bonus2"

Map_KocoChannel_Bonus1:
	asset "Map_KocoChannel_Bonus1"

Map_KocoChannel_Bonus2:
	asset "Map_KocoChannel_Bonus2"

Map_RiverbankRiot_Bonus1:
	asset "Map_RiverbankRiot_Bonus1"

Map_RiverbankRiot_Bonus2:
	asset "Map_RiverbankRiot_Bonus2"

Map_SurfaceTension_Bonus1:
	asset "Map_SurfaceTension_Bonus1"

Map_SurfaceTension_Bonus2:
	asset "Map_SurfaceTension_Bonus2"

Map_PolarPitfalls_Bonus1:
	asset "Map_PolarPitfalls_Bonus1"

Map_PolarPitfalls_Bonus2:
	asset "Map_PolarPitfalls_Bonus2"

Map_TundraBlunda_Bonus1:
	asset "Map_TundraBlunda_Bonus1"

Map_TundraBlunda_Bonus2:
	asset "Map_TundraBlunda_Bonus2"

Map_BlackIceBlitz_Bonus2:
	asset "Map_BlackIceBlitz_Bonus2"

Map_BlackIceBlitz_Bonus1:
	asset "Map_BlackIceBlitz_Bonus1"

Map_RedWharf_Bonus1:
	asset "Map_RedWharf_Bonus1"

Map_RedWharf_Bonus2:
	asset "Map_RedWharf_Bonus2"

Map_FordKnocks_Bonus1:
	asset "Map_FordKnocks_Bonus1"

Map_FordKnocks_Bonus2:
	asset "Map_FordKnocks_Bonus2"

Map_JettyJitters_Bonus1:
	asset "Map_JettyJitters_Bonus1"

Map_JettyJitters_Bonus2:
	asset "Map_JettyJitters_Bonus2"

Map_MinkyMischief_Bonus1:
	asset "Map_MinkyMischief_Bonus1"

Map_MinkyMischief_Bonus2:
	asset "Map_MinkyMischief_Bonus2"

Map_RedwoodRampage_Bonus1:
	asset "Map_RedwoodRampage_Bonus1"

Map_RedwoodRampage_Bonus2:
	asset "Map_RedwoodRampage_Bonus2"

Map_SimianShimmy_Bonus1:
	asset "Map_SimianShimmy_Bonus1"

Map_SimianShimmy_Bonus2:
	asset "Map_SimianShimmy_Bonus2"

Map_VertigoVerge_Bonus1:
	asset "Map_VertigoVerge_Bonus1"

Map_VertigoVerge_Bonus2:
	asset "Map_VertigoVerge_Bonus2"

Map_RockfaceChase_Bonus1:
	asset "Map_RockfaceChase_Bonus1"

Map_RockfaceChase_Bonus2:
	asset "Map_RockfaceChase_Bonus2"

Map_ClifftopCritters_Bonus1:
	asset "Map_ClifftopCritters_Bonus1"

Map_ClifftopCritters_Bonus2:
	asset "Map_ClifftopCritters_Bonus2"

Map_SeabedShanty_Warp:
	asset "Map_SeabedShanty_Warp"

Map_TotalRekoil_Warp:
	asset "Map_TotalRekoil_Warp"

Map_LiftshaftLottery_Warp:
	asset "Map_LiftshaftLottery_Warp"

Map_KocoChannel_Warp:
	asset "Map_KocoChannel_Warp"

Map_RedWharf_Warp:
	asset "Map_RedWharf_Warp"

Map_FordKnocks_Warp:
	asset "Map_FordKnocks_Warp"

Map_FootlooseFalls:
	asset "Map_FootlooseFalls"

Map_RicketyRapids:
	asset "Map_RicketyRapids"

Map_RocketeerRally_Bonus1:
	asset "Map_RocketeerRally_Bonus1"

Map_RocketeerRally_Bonus2:
	asset "Map_RocketeerRally_Bonus2"

Map_FootlooseFalls_Bonus1:
	asset "Map_FootlooseFalls_Bonus1"

Map_FootlooseFalls_Bonus2:
	asset "Map_FootlooseFalls_Bonus2"

Map_RicketyRapids_Bonus1:
	asset "Map_RicketyRapids_Bonus1"

Map_RicketyRapids_Bonus2:
	asset "Map_RicketyRapids_Bonus2"

Map_SimianShimmy:
	asset "Map_SimianShimmy"

Map_StalagmiteFrights_Bonus1:
	asset "Map_StalagmiteFrights_Bonus1"

Map_StalagmiteFrights_Bonus2:
	asset "Map_StalagmiteFrights_Bonus2"

Map_HauntedHollows_Bonus1:
	asset "Map_HauntedHollows_Bonus1"

Map_HauntedHollows_Bonus2:
	asset "Map_HauntedHollows_Bonus2"

Map_GhoulishGrotto_Bonus1:
	asset "Map_GhoulishGrotto_Bonus1"

Map_GhoulishGrotto_Bonus2:
	asset "Map_GhoulishGrotto_Bonus2"

Map_StalagmiteFrights:
	asset "Map_StalagmiteFrights"
IF _US || _REVA || _JPPROTO

Padding_18:
	leftover $00f5
ELIF _PROTO

Padding_18:
	leftover $00f4
ELIF _JP

Padding_18:
	ds 245, $00
ENDC
