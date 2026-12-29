SECTION "Bank 1c", ROMX[$4000], BANK[$1c]

Data_1c_4000:
	baserom $0a76
IF _US || _PROTO

Data_1c_4a76:
	baserom $0f08

Data_1c_597e:
	baserom $01f2

Data_1c_5b70:
	baserom $0f03
ELIF _REVA

Data_1c_4a76:
	baserom $0f09

Data_1c_597e:
	baserom $01f1

Data_1c_5b70:
	baserom $0f05
ELIF _JAPANESE

Data_1c_4a76:
	baserom $0f09

Data_1c_597e:
	baserom $036f

Data_1c_5b70:
	baserom $0f05
ENDC

Data_1c_6a73:
	baserom $08d1

Data_1c_7344:
	baserom $024f

Data_1c_7593:
	baserom $04f0

Data_1c_7a83:
	baserom_rest
