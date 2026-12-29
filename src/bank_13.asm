SECTION "Bank 13", ROMX[$4000], BANK[$13]
	db BANK(@)

Tiles_Falls:
	asset "Tiles_Falls"

Tiles_Cliff:
	asset "Tiles_Cliff"

Tiles_Machine:
	asset "Tiles_Machine"

Tiles_River:
	asset "Tiles_River"

Tiles_Tree:
	asset "Tiles_Tree"

Tiles_Tube:
	asset "Tiles_Tube"
IF !_JP

Padding_13:
	baserom_rest
ELIF _JP

Padding_13:
	ds 124, $00
ENDC
