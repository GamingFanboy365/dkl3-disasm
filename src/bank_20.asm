IF _JP

SECTION "Bank 20", ROMX[$4000], BANK[$20]

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Stilt:
	baserom $007f

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Tree:
	baserom $0f81

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_River:
	baserom $006a

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Jungle:
	baserom $0f96

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Falls:
	baserom $004c

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Cliff:
	baserom $004f

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Cave:
	baserom $0f65

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Mill:
	baserom $006d

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Snow:
	baserom_rest
ENDC
