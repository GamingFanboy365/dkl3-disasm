IF _JP

SECTION "Bank 25", ROMX[$4000], BANK[$25]

; banks $25-$3f, all zero
EmptyBanks25To3f:
	ds 16384, $00
ENDC
