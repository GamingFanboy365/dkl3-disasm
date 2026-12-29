SECTION "Bank 1a", ROMX[$4000], BANK[$1a]
	db BANK(@)
IF !_PROTO

Map_HauntedHollows:
	baserom $05a9
ELIF _PROTO

Map_HauntedHollows:
	baserom $05aa
ENDC

Map_GhoulishGrotto:
	baserom $078e

Map_VertigoVerge:
	baserom $052d
IF !_PROTO

Map_RockfaceChase:
	baserom $060e
ELIF _PROTO

Map_RockfaceChase:
	baserom $0607
ENDC

Map_ClifftopCritters:
	baserom $0668

Map_SurfaceTension:
	baserom $0384

Map_KocoChannel:
	baserom $0398
IF !_PROTO

Map_KarbineKaos:
	baserom $0570

Map_KuchukaKarnage:
	baserom $061b

Map_BazukaBombard:
	baserom $06d9
ELIF _PROTO

Map_KarbineKaos:
	baserom $0565

Map_KuchukaKarnage:
	baserom $061e

Map_BazukaBombard:
	baserom $06f6
ENDC

Map_KarbineKaos_Bonus1:
	baserom $0076

Map_KarbineKaos_Bonus2:
	baserom $0072

Map_BazukaBombard_Bonus1:
	baserom $00ab
IF !_PROTO

Map_BazukaBombard_Bonus2:
	baserom $00e8
ELIF _PROTO

Map_BazukaBombard_Bonus2:
	baserom $00e5
ENDC

Map_KuchukaKarnage_Bonus1:
	baserom $0099

Map_KuchukaKarnage_Bonus2:
	baserom $00cb

Map_BarrelBoulevard_Bonus1:
	baserom $008a

Map_BarrelBoulevard_Bonus2:
	baserom $009a

Map_KrazyKaos:
	baserom $003f

Map_BleakMagic:
	baserom $0032

Map_KRoolDuel:
	baserom $003d

Map_KRoolsLastStand:
	baserom $0053
IF !_JP

Padding_1a:
	baserom_rest
ELIF _JP

Padding_1a_2:
	ds 417, $00
ENDC
