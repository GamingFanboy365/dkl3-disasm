SECTION "Bank 15", ROMX[$4000], BANK[$15]

Metatiles_Machine:
	metatile_plane "Metatiles_Machine", 95, 0

Metatiles_Coral:
	metatile_plane "Metatiles_Coral", 50, 0

Metatiles_Tube:
	metatile_plane "Metatiles_Tube", 106, 0
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 1
	metatile_plane "Metatiles_Coral", 50, 1
	metatile_plane "Metatiles_Tube", 106, 1
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 2
	metatile_plane "Metatiles_Coral", 50, 2
	metatile_plane "Metatiles_Tube", 106, 2
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 3
	metatile_plane "Metatiles_Coral", 50, 3
	metatile_plane "Metatiles_Tube", 106, 3
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 4
	metatile_plane "Metatiles_Coral", 50, 4
	metatile_plane "Metatiles_Tube", 106, 4
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 5
	metatile_plane "Metatiles_Coral", 50, 5
	metatile_plane "Metatiles_Tube", 106, 5
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 6
	metatile_plane "Metatiles_Coral", 50, 6
	metatile_plane "Metatiles_Tube", 106, 6
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 7
	metatile_plane "Metatiles_Coral", 50, 7
	metatile_plane "Metatiles_Tube", 106, 7
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 8
	metatile_plane "Metatiles_Coral", 50, 8
	metatile_plane "Metatiles_Tube", 106, 8
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 9
	metatile_plane "Metatiles_Coral", 50, 9
	metatile_plane "Metatiles_Tube", 106, 9
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 10
	metatile_plane "Metatiles_Coral", 50, 10
	metatile_plane "Metatiles_Tube", 106, 10
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 11
	metatile_plane "Metatiles_Coral", 50, 11
	metatile_plane "Metatiles_Tube", 106, 11
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 12
	metatile_plane "Metatiles_Coral", 50, 12
	metatile_plane "Metatiles_Tube", 106, 12
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 13
	metatile_plane "Metatiles_Coral", 50, 13
	metatile_plane "Metatiles_Tube", 106, 13
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 14
	metatile_plane "Metatiles_Coral", 50, 14
	metatile_plane "Metatiles_Tube", 106, 14
IF !_JP
	leftover $0005
ELIF _JP
	ds 5, $00
ENDC
	metatile_plane "Metatiles_Machine", 95, 15
	metatile_plane "Metatiles_Coral", 50, 15
	metatile_plane "Metatiles_Tube", 106, 15
IF !_JP

Padding_15:
	leftover $3005
ELIF _JP

Padding_15:
	ds 12293, $00
ENDC
