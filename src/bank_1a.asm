SECTION "Bank 1a", ROMX[$4000], BANK[$1a]
	db BANK(@)

Map_HauntedHollows:
	asset "Map_HauntedHollows"

Map_GhoulishGrotto:
	asset "Map_GhoulishGrotto"

Map_VertigoVerge:
	asset "Map_VertigoVerge"

Map_RockfaceChase:
	asset "Map_RockfaceChase"

Map_ClifftopCritters:
	asset "Map_ClifftopCritters"

Map_SurfaceTension:
	asset "Map_SurfaceTension"

Map_KocoChannel:
	asset "Map_KocoChannel"

Map_KarbineKaos:
	asset "Map_KarbineKaos"

Map_KuchukaKarnage:
	asset "Map_KuchukaKarnage"

Map_BazukaBombard:
	asset "Map_BazukaBombard"

Map_KarbineKaos_Bonus1:
	asset "Map_KarbineKaos_Bonus1"

Map_KarbineKaos_Bonus2:
	asset "Map_KarbineKaos_Bonus2"

Map_BazukaBombard_Bonus1:
	asset "Map_BazukaBombard_Bonus1"

Map_BazukaBombard_Bonus2:
	asset "Map_BazukaBombard_Bonus2"

Map_KuchukaKarnage_Bonus1:
	asset "Map_KuchukaKarnage_Bonus1"

Map_KuchukaKarnage_Bonus2:
	asset "Map_KuchukaKarnage_Bonus2"

Map_BarrelBoulevard_Bonus1:
	asset "Map_BarrelBoulevard_Bonus1"

Map_BarrelBoulevard_Bonus2:
	asset "Map_BarrelBoulevard_Bonus2"

Map_KrazyKaos:
	asset "Map_KrazyKaos"

Map_BleakMagic:
	asset "Map_BleakMagic"

Map_KRoolDuel:
	asset "Map_KRoolDuel"

Map_KRoolsLastStand:
	asset "Map_KRoolsLastStand"
IF _US || _REVA || _JPPROTO

Padding_1a:
	leftover $01a1
ELIF _PROTO

Padding_1a:
	leftover $0195
ELIF _JP

Padding_1a:
	ds 417, $00
ENDC
