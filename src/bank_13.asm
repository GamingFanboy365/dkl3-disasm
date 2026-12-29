SECTION "Bank 13", ROMX[$4000], BANK[$13]
	baserom $0001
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

Tiles_Snow:
	baserom $0ae2
IF _US || _PROTO

Tiles_Tree:
	baserom $0aba
ELIF _REVA || _JPPROTO || _JP

Tiles_Tree:
	baserom $0abb
ENDC

Tiles_Tube:
	baserom_rest
