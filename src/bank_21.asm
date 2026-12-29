IF _JP

SECTION "Bank 21", ROMX[$4000], BANK[$21]

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Machine:
	baserom $005f

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Coral:
	baserom $0032

; BG attributes per metatile: 16 planes (row*4+column) spaced $100 apart, interleaved with the other tilesets of the same $1000 block; length given is up to the next label
GBCBlockAttributes_Tube:
	baserom $0f6a

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Coral:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Mill:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_River:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Snow:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Stilt:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Tree:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Cliff:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Falls:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Cave:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Jungle:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Machine:
	baserom $0040

; 8 BG palettes x 4 little-endian RGB555 colours
GBCPalettes_Tube:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_KRoolFarewell:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused01:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused02:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused03:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_LostWorldGate:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused05:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused06:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused07:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_SheepyShop:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused09:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_BashTheBaddies:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused11:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused12:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_FileSelect:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_TimeAttackComplete:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_CollectTheStars:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_TimeAttackMenu:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused17:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap5:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused19:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap4:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap3:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap2:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap1:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap0:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found; its size and colours fit the unreferenced monochrome title 14:52b1 + 1b:79ff
ScreenPalettes_OldTitle:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused26:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WrinklyRefuge:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused28:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused29:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused30:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22; no reference found
ScreenPalettes_Unused31:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_GameOver:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_WorldMap6:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_FindTheToken:
	baserom $0040

; 8 BG palettes, pair with the attribute map of the same name in bank $22
ScreenPalettes_CardGame:
	baserom $0040

; 8 BG palettes
ScreenPalettes_Credits:
	baserom $0040

; all $ff
WhitePalettes:
	ds 64, $ff

; zero fill
Bank21Padding:
	ds 9093, $00
ENDC
