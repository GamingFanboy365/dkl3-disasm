IF _JP

SECTION "Bank 20", ROMX[$4000], BANK[$20]

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Stilt:
	metatile_plane "GBCBlockAttributes_Stilt", 127, 0

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Tree:
	metatile_plane "GBCBlockAttributes_Tree", 107, 0
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 1
	metatile_plane "GBCBlockAttributes_Tree", 107, 1
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 2
	metatile_plane "GBCBlockAttributes_Tree", 107, 2
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 3
	metatile_plane "GBCBlockAttributes_Tree", 107, 3
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 4
	metatile_plane "GBCBlockAttributes_Tree", 107, 4
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 5
	metatile_plane "GBCBlockAttributes_Tree", 107, 5
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 6
	metatile_plane "GBCBlockAttributes_Tree", 107, 6
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 7
	metatile_plane "GBCBlockAttributes_Tree", 107, 7
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 8
	metatile_plane "GBCBlockAttributes_Tree", 107, 8
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 9
	metatile_plane "GBCBlockAttributes_Tree", 107, 9
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 10
	metatile_plane "GBCBlockAttributes_Tree", 107, 10
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 11
	metatile_plane "GBCBlockAttributes_Tree", 107, 11
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 12
	metatile_plane "GBCBlockAttributes_Tree", 107, 12
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 13
	metatile_plane "GBCBlockAttributes_Tree", 107, 13
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 14
	metatile_plane "GBCBlockAttributes_Tree", 107, 14
	ds 22, $00
	metatile_plane "GBCBlockAttributes_Stilt", 127, 15
	metatile_plane "GBCBlockAttributes_Tree", 107, 15
	ds 22, $00

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_River:
	metatile_plane "GBCBlockAttributes_River", 106, 0

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Jungle:
	metatile_plane "GBCBlockAttributes_Jungle", 69, 0
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 1
	metatile_plane "GBCBlockAttributes_Jungle", 69, 1
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 2
	metatile_plane "GBCBlockAttributes_Jungle", 69, 2
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 3
	metatile_plane "GBCBlockAttributes_Jungle", 69, 3
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 4
	metatile_plane "GBCBlockAttributes_Jungle", 69, 4
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 5
	metatile_plane "GBCBlockAttributes_Jungle", 69, 5
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 6
	metatile_plane "GBCBlockAttributes_Jungle", 69, 6
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 7
	metatile_plane "GBCBlockAttributes_Jungle", 69, 7
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 8
	metatile_plane "GBCBlockAttributes_Jungle", 69, 8
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 9
	metatile_plane "GBCBlockAttributes_Jungle", 69, 9
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 10
	metatile_plane "GBCBlockAttributes_Jungle", 69, 10
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 11
	metatile_plane "GBCBlockAttributes_Jungle", 69, 11
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 12
	metatile_plane "GBCBlockAttributes_Jungle", 69, 12
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 13
	metatile_plane "GBCBlockAttributes_Jungle", 69, 13
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 14
	metatile_plane "GBCBlockAttributes_Jungle", 69, 14
	ds 81, $00
	metatile_plane "GBCBlockAttributes_River", 106, 15
	metatile_plane "GBCBlockAttributes_Jungle", 69, 15
	ds 81, $00

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Falls:
	metatile_plane "GBCBlockAttributes_Falls", 76, 0

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Cliff:
	metatile_plane "GBCBlockAttributes_Cliff", 79, 0

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Cave:
	metatile_plane "GBCBlockAttributes_Cave", 71, 0
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 1
	metatile_plane "GBCBlockAttributes_Cliff", 79, 1
	metatile_plane "GBCBlockAttributes_Cave", 71, 1
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 2
	metatile_plane "GBCBlockAttributes_Cliff", 79, 2
	metatile_plane "GBCBlockAttributes_Cave", 71, 2
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 3
	metatile_plane "GBCBlockAttributes_Cliff", 79, 3
	metatile_plane "GBCBlockAttributes_Cave", 71, 3
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 4
	metatile_plane "GBCBlockAttributes_Cliff", 79, 4
	metatile_plane "GBCBlockAttributes_Cave", 71, 4
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 5
	metatile_plane "GBCBlockAttributes_Cliff", 79, 5
	metatile_plane "GBCBlockAttributes_Cave", 71, 5
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 6
	metatile_plane "GBCBlockAttributes_Cliff", 79, 6
	metatile_plane "GBCBlockAttributes_Cave", 71, 6
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 7
	metatile_plane "GBCBlockAttributes_Cliff", 79, 7
	metatile_plane "GBCBlockAttributes_Cave", 71, 7
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 8
	metatile_plane "GBCBlockAttributes_Cliff", 79, 8
	metatile_plane "GBCBlockAttributes_Cave", 71, 8
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 9
	metatile_plane "GBCBlockAttributes_Cliff", 79, 9
	metatile_plane "GBCBlockAttributes_Cave", 71, 9
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 10
	metatile_plane "GBCBlockAttributes_Cliff", 79, 10
	metatile_plane "GBCBlockAttributes_Cave", 71, 10
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 11
	metatile_plane "GBCBlockAttributes_Cliff", 79, 11
	metatile_plane "GBCBlockAttributes_Cave", 71, 11
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 12
	metatile_plane "GBCBlockAttributes_Cliff", 79, 12
	metatile_plane "GBCBlockAttributes_Cave", 71, 12
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 13
	metatile_plane "GBCBlockAttributes_Cliff", 79, 13
	metatile_plane "GBCBlockAttributes_Cave", 71, 13
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 14
	metatile_plane "GBCBlockAttributes_Cliff", 79, 14
	metatile_plane "GBCBlockAttributes_Cave", 71, 14
	ds 30, $00
	metatile_plane "GBCBlockAttributes_Falls", 76, 15
	metatile_plane "GBCBlockAttributes_Cliff", 79, 15
	metatile_plane "GBCBlockAttributes_Cave", 71, 15
	ds 30, $00

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Mill:
	metatile_plane "GBCBlockAttributes_Mill", 109, 0

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Snow:
	metatile_plane "GBCBlockAttributes_Snow", 103, 0
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 1
	metatile_plane "GBCBlockAttributes_Snow", 103, 1
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 2
	metatile_plane "GBCBlockAttributes_Snow", 103, 2
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 3
	metatile_plane "GBCBlockAttributes_Snow", 103, 3
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 4
	metatile_plane "GBCBlockAttributes_Snow", 103, 4
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 5
	metatile_plane "GBCBlockAttributes_Snow", 103, 5
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 6
	metatile_plane "GBCBlockAttributes_Snow", 103, 6
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 7
	metatile_plane "GBCBlockAttributes_Snow", 103, 7
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 8
	metatile_plane "GBCBlockAttributes_Snow", 103, 8
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 9
	metatile_plane "GBCBlockAttributes_Snow", 103, 9
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 10
	metatile_plane "GBCBlockAttributes_Snow", 103, 10
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 11
	metatile_plane "GBCBlockAttributes_Snow", 103, 11
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 12
	metatile_plane "GBCBlockAttributes_Snow", 103, 12
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 13
	metatile_plane "GBCBlockAttributes_Snow", 103, 13
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 14
	metatile_plane "GBCBlockAttributes_Snow", 103, 14
	ds 44, $00
	metatile_plane "GBCBlockAttributes_Mill", 109, 15
	metatile_plane "GBCBlockAttributes_Snow", 103, 15

Padding_20:
	leftover $002c
ENDC
