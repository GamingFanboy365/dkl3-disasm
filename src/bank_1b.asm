SECTION "Bank 1b", ROMX[$4000], BANK[$1b]
IF _US || _PROTO
	baserom $31a1

Data_1b_71a1:
	baserom $085f

Data_1b_7a00:
	baserom $00d1

Data_1b_7ad1:
	baserom_rest
ELIF _REVA
	baserom $31a1

Data_1b_71a1:
	baserom $085f

Data_1b_7a00:
	baserom $00da

Data_1b_7ad1:
	baserom_rest
ELIF _JPPROTO
	baserom $31a0

Data_1b_71a1:
	baserom $085f

Data_1b_7a00:
	baserom $00da

Data_1b_7ad1:
	baserom_rest
ELIF _JP
	baserom $31a0

Data_1b_71a1:
	baserom $0939

Data_1b_7a00:
	baserom_rest
ENDC
