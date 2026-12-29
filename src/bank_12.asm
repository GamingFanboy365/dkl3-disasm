SECTION "Bank 12", ROMX[$4000], BANK[$12]
	baserom $0001

Tiles_Coral:
	baserom $0794
IF _US || _PROTO

Tiles_Mill:
	baserom $09c4

Tiles_Cave:
	baserom $0b57
ELIF _REVA

Tiles_Mill:
	baserom $09c5

Tiles_Cave:
	baserom $0b58
ELIF _JAPANESE

Tiles_Mill:
	baserom $09c5

Tiles_Cave:
	baserom $0b57
ENDC

Tiles_River:
	baserom $09c2
IF _US || _PROTO

Tiles_Stilt:
	baserom $0bde
ELIF _REVA || _JPPROTO || _JP

Tiles_Stilt:
	baserom $0bdf
ENDC

Tiles_Jungle:
	baserom_rest
