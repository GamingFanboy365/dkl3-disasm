SECTION "Bank 12", ROMX[$4000], BANK[$12]
	db BANK(@)

Tiles_Mill:
	asset "Tiles_Mill"

Tiles_Snow:
	asset "Tiles_Snow"

Tiles_Cave:
	asset "Tiles_Cave"

Tiles_Stilt:
	asset "Tiles_Stilt"

Tiles_Coral:
	asset "Tiles_Coral"

Tiles_Jungle:
	asset "Tiles_Jungle"
IF !_JP

Padding_12:
	baserom_rest
ELIF _JP

Padding_12:
	ds 713, $00
ENDC
