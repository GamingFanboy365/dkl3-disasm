SECTION "Bank 17", ROMX[$4000], BANK[$17]
	db BANK(@)

Map_RedWharf:
	asset "Map_RedWharf"

Map_FordKnocks:
	asset "Map_FordKnocks"

Map_JettyJitters:
	asset "Map_JettyJitters"

Map_BlackIceBlitz:
	asset "Map_BlackIceBlitz"

Map_PolarPitfalls:
	asset "Map_PolarPitfalls"

Map_TundraBlunda:
	asset "Map_TundraBlunda"

Map_MinkyMischief:
	asset "Map_MinkyMischief"

Map_RedwoodRampage:
	asset "Map_RedwoodRampage"

Map_ArichAttack:
	asset "Map_ArichAttack"

Map_JungleJeopardy:
	asset "Map_JungleJeopardy"

Map_TropicalTightropes:
	asset "Map_TropicalTightropes"

Map_RainforestRumble:
	asset "Map_RainforestRumble"

Map_JungleJeopardy_Bonus1:
	asset "Map_JungleJeopardy_Bonus1"

Map_JungleJeopardy_Bonus2:
	asset "Map_JungleJeopardy_Bonus2"

Map_TropicalTightropes_Bonus1:
	asset "Map_TropicalTightropes_Bonus1"

Map_TropicalTightropes_Bonus2:
	asset "Map_TropicalTightropes_Bonus2"

Map_RainforestRumble_Bonus1:
	asset "Map_RainforestRumble_Bonus1"

Map_RainforestRumble_Bonus2:
	asset "Map_RainforestRumble_Bonus2"

Map_UglyDucting_Bonus1:
	asset "Map_UglyDucting_Bonus1"

Map_UglyDucting_Bonus2:
	asset "Map_UglyDucting_Bonus2"

Map_WhiplashDash_Bonus1:
	asset "Map_WhiplashDash_Bonus1"

Map_WhiplashDash_Bonus2:
	asset "Map_WhiplashDash_Bonus2"

Map_WhiplashDash:
	asset "Map_WhiplashDash"
IF _US

Padding_17:
	leftover $009c
ELIF _REVA || _JPPROTO

Padding_17:
	leftover $0083
ELIF _PROTO

Padding_17:
	leftover $00a4
ELIF _JP

Padding_17:
	ds 131, $00
ENDC
