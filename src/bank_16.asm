SECTION "Bank 16", ROMX[$4000], BANK[$16]
	db BANK(@)

Map_SeabedShanty:
	asset "Map_SeabedShanty"

Map_CoralQuarrel:
	asset "Map_CoralQuarrel"

Map_DeepReefGrief:
	asset "Map_DeepReefGrief"

Map_BarbosBastion:
	asset "Map_BarbosBastion"

Map_TotalRekoil:
	asset "Map_TotalRekoil"

Map_LiftshaftLottery:
	asset "Map_LiftshaftLottery"

Map_MillerInstinct:
	asset "Map_MillerInstinct"

Map_BarrelBoulevard:
	asset "Map_BarrelBoulevard"

Map_RiverbankRiot:
	asset "Map_RiverbankRiot"
IF !_PROTO

Padding_16:
	leftover $0019
ELIF _PROTO

Padding_16:
	leftover $0026
ENDC
