SECTION "Bank 14", ROMX[$4000], BANK[$14]
	baserom $01b7
IF _US || _PROTO

Data_14_41b7:
	baserom $0349

Data_14_4500:
	baserom $074d

Data_14_4c4d:
	baserom $0046

Data_14_4c93:
	baserom $0967

Data_14_55fa:
	baserom $098e

Data_14_5f88:
	baserom $0167

Data_14_60ef:
	baserom $0304

Data_14_63f3:
	baserom $0266

Data_14_6659:
	baserom $03be

Data_14_6a17:
	baserom $1161

Data_14_7b78:
	baserom_rest
ELIF _REVA

Data_14_41b7:
	baserom $0349

Data_14_4500:
	baserom $074d

Data_14_4c4d:
	baserom $0046

Data_14_4c93:
	baserom $0968

Data_14_55fa:
	baserom $092a

Data_14_5f88:
	baserom $0167

Data_14_60ef:
	baserom $0304

Data_14_63f3:
	baserom $0266

Data_14_6659:
	baserom $03bf

Data_14_6a17:
	baserom $1162

Data_14_7b78:
	baserom_rest
ELIF _JPPROTO

Data_14_41b7:
	baserom $0349

Data_14_4500:
	baserom $074d

Data_14_4c4d:
	baserom $0046

Data_14_4c93:
	baserom $0967

Data_14_55fa:
	baserom $0930

Data_14_5f88:
	baserom $0167

Data_14_60ef:
	baserom $0304

Data_14_63f3:
	baserom $0266

Data_14_6659:
	baserom $03be

Data_14_6a17:
	baserom $1162

Data_14_7b78:
	baserom_rest
ELIF _JP

Data_14_41b7:
	baserom $074d

Data_14_4500:
	baserom $0046

Data_14_4c4d:
	baserom $1297

Data_14_4c93:
	baserom $0167

Data_14_55fa:
	baserom $0304

Data_14_5f88:
	baserom $0266

Data_14_60ef:
	baserom $03be

Data_14_63f3:
	baserom $1162

Data_14_6659:
	baserom_rest
ENDC
