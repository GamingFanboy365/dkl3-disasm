SECTION "Bank 12", ROMX[$4000], BANK[$12]
	db BANK(@)

Tiles_Mill:
	baserom $0794
IF _US || _PROTO

Tiles_Snow:
	baserom $09c4

Tiles_Cave:
	baserom $0b57
ELIF _REVA

Tiles_Snow:
	baserom $09c5

Tiles_Cave:
	baserom $0b58
ELIF _JAPANESE

Tiles_Snow:
	baserom $09c5

Tiles_Cave:
	baserom $0b57
ENDC

Tiles_Stilt:
	baserom $09c2
IF _US || _PROTO

Tiles_Coral:
	baserom $0bde
ELIF _REVA || _JPPROTO || _JP

Tiles_Coral:
	baserom $0bdf
ENDC

Tiles_Jungle:
	baserom $0ae5
IF !_JP

Padding_12:
	baserom_rest
ELIF _JP

Padding_12_2:
	ds 713, $00
ENDC
