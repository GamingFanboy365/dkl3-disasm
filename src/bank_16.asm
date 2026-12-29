SECTION "Bank 16", ROMX[$4000], BANK[$16]
	db BANK(@)
IF !_PROTO

Map_SeabedShanty:
	baserom $0c01
ELIF _PROTO

Map_SeabedShanty:
	baserom $0c00
ENDC

Map_CoralQuarrel:
	baserom $0b9a

Map_DeepReefGrief:
	baserom $0c87

Map_BarbosBastion:
	baserom $0034
IF !_PROTO

Map_TotalRekoil:
	baserom $0437

Map_LiftshaftLottery:
	baserom $0605

Map_MillerInstinct:
	baserom $0495

Map_BarrelBoulevard:
	baserom $07e5

Map_RiverbankRiot:
	baserom $04da
ELIF _PROTO

Map_TotalRekoil:
	baserom $0430

Map_LiftshaftLottery:
	baserom $0603

Map_MillerInstinct:
	baserom $0493

Map_BarrelBoulevard:
	baserom $07e0

Map_RiverbankRiot:
	baserom $04de
ENDC

Padding_16:
	baserom_rest
