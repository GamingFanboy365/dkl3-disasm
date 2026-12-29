SECTION "Bank 13", ROMX[$4000], BANK[$13]
	db BANK(@)
IF _US || _PROTO

Tiles_Falls:
	baserom $0bdd

Tiles_Cliff:
	baserom $0ba9
ELIF _REVA

Tiles_Falls:
	baserom $0bdd

Tiles_Cliff:
	baserom $0ba8
ELIF _JAPANESE

Tiles_Falls:
	baserom $0bdc

Tiles_Cliff:
	baserom $0ba8
ENDC

Tiles_Machine:
	baserom $0a22

Tiles_River:
	baserom $0ae2
IF _US || _PROTO

Tiles_Tree:
	baserom $0aba

Tiles_Tube:
	baserom $0841

Padding_13:
	baserom_rest
ELIF _REVA

Tiles_Tree:
	baserom $0abb

Tiles_Tube:
	baserom $0841

Padding_13:
	baserom_rest
ELIF _JPPROTO

Tiles_Tree:
	baserom $0abb

Tiles_Tube:
	baserom $0840

Padding_13:
	baserom_rest
ELIF _JP

Tiles_Tree:
	baserom $0abb

Tiles_Tube:
	baserom $0840

Padding_13_2:
	ds 124, $00
ENDC
