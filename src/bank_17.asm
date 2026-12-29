SECTION "Bank 17", ROMX[$4000], BANK[$17]
	db BANK(@)

Map_RedWharf:
	baserom $03df
IF !_PROTO

Map_FordKnocks:
	baserom $0595
ELIF _PROTO

Map_FordKnocks:
	baserom $059a
ENDC

Map_JettyJitters:
	baserom $04fb

Map_BlackIceBlitz:
	baserom $05e7
IF _US

Map_PolarPitfalls:
	baserom $05a8

Map_TundraBlunda:
	baserom $0457

Map_MinkyMischief:
	baserom $0631

Map_RedwoodRampage:
	baserom $04b2
ELIF _REVA || _JPPROTO || _JP

Map_PolarPitfalls:
	baserom $05a8

Map_TundraBlunda:
	baserom $0470

Map_MinkyMischief:
	baserom $0631

Map_RedwoodRampage:
	baserom $04b2
ELIF _PROTO

Map_PolarPitfalls:
	baserom $05a9

Map_TundraBlunda:
	baserom $0457

Map_MinkyMischief:
	baserom $062a

Map_RedwoodRampage:
	baserom $04b0
ENDC

Map_ArichAttack:
	baserom $002b

Map_JungleJeopardy:
	baserom $04a0
IF !_PROTO

Map_TropicalTightropes:
	baserom $049d
ELIF _PROTO

Map_TropicalTightropes:
	baserom $049f
ENDC

Map_RainforestRumble:
	baserom $0403

Map_JungleJeopardy_Bonus1:
	baserom $00a3

Map_JungleJeopardy_Bonus2:
	baserom $0089

Map_TropicalTightropes_Bonus1:
	baserom $0090

Map_TropicalTightropes_Bonus2:
	baserom $007f

Map_RainforestRumble_Bonus1:
	baserom $00ab

Map_RainforestRumble_Bonus2:
	baserom $00b8

Map_UglyDucting_Bonus1:
	baserom $00ac
IF !_PROTO

Map_UglyDucting_Bonus2:
	baserom $006d
ELIF _PROTO

Map_UglyDucting_Bonus2:
	baserom $006b
ENDC

Map_WhiplashDash_Bonus1:
	baserom $0035

Map_WhiplashDash_Bonus2:
	baserom $007b
IF _US || _REVA || _JPPROTO

Map_WhiplashDash:
	baserom $0359

Padding_17:
	baserom_rest
ELIF _PROTO

Map_WhiplashDash:
	baserom $0354

Padding_17:
	baserom_rest
ELIF _JP

Map_WhiplashDash:
	baserom $0359

Padding_17_2:
	ds 131, $00
ENDC
