SECTION "Bank 04", ROMX[$4000], BANK[$04]
IF !_JP

; bank number byte
Bank04Number:
	db BANK(@)

; length $10 + DATA_SND packet: 11 bytes to SNES $00:081b
SGBPacket_BiosPatch1:
	sgb_data_snd $00, $081b,  $ea, $ea, $ea, $ea, $ea, $a9, $01, $cd, $4f, $0c, $d0

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0826
SGBPacket_BiosPatch2:
	sgb_data_snd $00, $0826,  $39, $cd, $48, $0c, $d0, $34, $a5, $c9, $c9, $80, $d0

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0831
SGBPacket_BiosPatch3:
	sgb_data_snd $00, $0831,  $0c, $a5, $ca, $c9, $7e, $d0, $06, $a5, $cb, $c9, $7e

; length $10 + DATA_SND packet: 11 bytes to SNES $00:083c
SGBPacket_BiosPatch4:
	sgb_data_snd $00, $083c,  $f0, $12, $a5, $c9, $c9, $c8, $d0, $1c, $a5, $ca, $c9

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0847
SGBPacket_BiosPatch5:
	sgb_data_snd $00, $0847,  $c4, $d0, $16, $a5, $cb, $c9, $05, $d0, $10, $a2, $28

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0852
SGBPacket_BiosPatch6:
	sgb_data_snd $00, $0852,  $a9, $e7, $9f, $01, $c0, $7e, $e8, $e8, $e8, $e8, $e0

; length $10 + DATA_SND packet: 11 bytes to SNES $00:085d
SGBPacket_BiosPatch7:
	sgb_data_snd $00, $085d,  $8c, $d0, $f4, $60, $00, $00, $00, $00, $00, $00, $00

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0810
SGBPacket_BiosPatch8:
	sgb_data_snd $00, $0810,  $4c, $20, $08, $ea, $ea, $ea, $ea, $ea, $60, $ea, $ea

; length 2, PAL_PRI ($c9) 1
SGBPacket_PalPriority:
	sgb_packet SGB_PAL_PRI, 1

; length 2, MLT_REQ ($89) 0
SGBPacket_OnePlayer:
	sgb_packet SGB_MLT_REQ, 0

; length 2, MLT_REQ ($89) 1
SGBPacket_TwoPlayer:
	sgb_packet SGB_MLT_REQ, 1

; length 2, MASK_EN ($b9) 0
SGBPacket_MaskOff:
	sgb_packet SGB_MASK_EN, 0

; length 2, MASK_EN ($b9) 2
SGBPacket_MaskFreeze:
	sgb_packet SGB_MASK_EN, 2

; length 2, ICON_EN ($71) 1
SGBPacket_IconDisable:
	sgb_packet SGB_ICON_EN, 1

; length 6, DATA_SND ($79) one zero byte to SNES $00:1700; no code refers to it
SGBPacket_UnusedDataSend:
	sgb_data_snd $00, $1700,  $00

; Send MLT_REQ 2P, detect a Super Game Boy through rP1, set hSGBFlag (0 = SGB present), then send the 8 BIOS patch packets, PAL_PRI and ICON_EN
InitSGB:
	ld hl, SGBPacket_TwoPlayer
	call SendPacketAndWait
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr nz, .l40de
	ld a, $20
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ld a, $10
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ld a, $30
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	and a, $03
	cp a, $03
	jr z, .l40df
.l40de:
	xor a, a
.l40df:
	ld [hPlainGameBoy], a
	ld hl, SGBPacket_OnePlayer
	call SendPacketAndWait
	ld a, [hPlainGameBoy]
	and a, a
	ret nz
	ld hl, SGBPacket_BiosPatch1
	call SendPacketAndWait
	call SendPacketAndWait
	call SendPacketAndWait
	call SendPacketAndWait
	call SendPacketAndWait
	call SendPacketAndWait
	call SendPacketAndWait
	call SendPacketAndWait
	ld hl, SGBPacket_PalPriority
	call SendPacketAndWait
	ld hl, SGBPacket_IconDisable
	call SendPacketAndWait
	ret

; Read length byte from HL and send that many bytes as one SGB packet
SendCountedPacket:
	ld a, [hl+]
	and a, a
	ret z

; Send A bytes at HL as one packet: reset pulse, bits LSB first, zero fill to 16 bytes, stop bit
SendSGBPacket:
	di
	ld c, $00
	ld b, a
	push af
	xor a, a
	ldh [c], a
	ld a, $30
	ldh [c], a

; One data byte
SendPacketByteLoop:
	ld a, [hl+]
	ld e, $08
	ld d, a

; One bit: $10 for 1, $20 for 0, then $30
SendPacketBitLoop:
	ld a, $10
	bit 0, d
	jr nz, .l412e
	ld a, $20
.l412e:
	ldh [c], a
	ld a, $30
	ldh [c], a
	rr d
	dec e
	jr nz, SendPacketBitLoop
	dec b
	jr nz, SendPacketByteLoop
	pop af
	ld b, a
	ld a, $10
	sub a, b
	jr z, SendPacketStopBit
	ld b, a
	sla b
	sla b
	sla b

; Send zero bits up to 128 bits
SendPacketZeroPad:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	dec b
	jr nz, SendPacketZeroPad

; Final 0 bit, interrupts back on
SendPacketStopBit:
	ld a, $20
	ldh [c], a
	ld a, $30
	ldh [c], a
	ei
	ret

; SendCountedPacket followed by a 5-unit delay
SendPacketAndWait:
	call SendCountedPacket
	ld c, $05
	jr SGBDelay

; SGB only: decompress data at HL to $9000, show it as a 20x13 tile map, send the *_TRN packet at DE, turn the LCD off
SGBTransferTiles:
	ld a, [hPlainGameBoy]
	and a, a
	ret nz
	di
	push hl
	ld hl, rLCDC
	res 7, [hl]
	pop hl
	ld a, $e4
	ldh [rBGP], a
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	push de
	ld a, [$4000]
	ld de, $9000
	call DecompressTiles
	ld hl, $9800
	ld de, $000c
	ld a, $00
	ld c, $0d
.l418a:
	ld b, $14
.l418c:
	ld [hl+], a
	inc a
	dec b
	jr nz, .l418c
	add hl, de
	dec c
	jr nz, .l418a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	res 2, [hl]
	res 3, [hl]
	res 4, [hl]
	res 5, [hl]
	res 6, [hl]
	set 7, [hl]
	pop hl
	call SendCountedPacket
	ld c, $05
	call SGBDelay
	ld hl, rLCDC
	res 7, [hl]
	ei
	ret

; Busy wait of C x $06d6 loops
SGBDelay:
	ld de, $06d6
.l41bb:
	nop
	nop
	nop
	dec de
	ld a, d
	or a, e
	jr nz, .l41bb
	dec c
	jr nz, SGBDelay
	ret

; SGB only: MASK_EN freeze, CHR_TRN 0 and 1, PCT_TRN, clear VRAM, MASK_EN cancel
LoadSGBBorder:
	ld a, [hPlainGameBoy]
	and a, a
	ret nz
	ld hl, SGBPacket_MaskFreeze
	call SendPacketAndWait
	ld a, $04
	ld [$2000], a
	ld hl, SGBBorderTiles0
	ld de, SGBPacket_ChrTransfer0
	call SGBTransferTiles
	ld hl, SGBBorderTiles1
	ld de, SGBPacket_ChrTransfer1
	call SGBTransferTiles
	ld de, SGBPacket_PctTransfer
	ld hl, SGBBorderMap
	call SGBTransferTiles
	ld hl, rLCDC
	res 7, [hl]
	ld hl, $9000
	ld bc, $03ff
	xor a, a
.l41fe:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec bc
	bit 7, b
	jr z, .l41fe
	ld hl, rLCDC
	set 7, [hl]
	set 0, [hl]
	ld c, $05
	call SGBDelay
	ld a, $ff
	ldh [rBGP], a
	ld hl, SGBPacket_MaskOff
	jp SendPacketAndWait

; SGB only: send attribute packet B from SGBAttributePointers
SendSGBAttributes:
	ld a, [hPlainGameBoy]
	and a, a
	ret nz
	ld a, b
	ld hl, SGBAttributePointers

; Send entry A of the big-endian pointer table at HL
SendPacketFromTable:
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call SendPacketAndWait
	ret

; SGB only: send palette packet B from SGBPalettePointers
SendSGBPalette:
	ld a, [hPlainGameBoy]
	and a, a
	ret nz
	ld a, b
	ld hl, SGBPalettePointers
	jr SendPacketFromTable

; length 2, CHR_TRN ($99) tiles 0-127
SGBPacket_ChrTransfer0:
	sgb_packet SGB_CHR_TRN, 0

; length 2, CHR_TRN ($99) tiles 128-255
SGBPacket_ChrTransfer1:
	sgb_packet SGB_CHR_TRN, 1

; length 1, PCT_TRN ($a1)
SGBPacket_PctTransfer:
	sgb_packet SGB_PCT_TRN

; 6 big-endian packet pointers
SGBAttributePointers:
	dwbe SGBAttributePacket0
	dwbe SGBAttributePacket1
	dwbe SGBAttributePacket2
	dwbe SGBAttributePacket3
	dwbe SGBAttributePacket4
	dwbe SGBAttributePacket5

; length 8 + ATTR_BLK packet
SGBAttributePacket0:
	sgb_packet SGB_ATTR_BLK, 1,  $03, $00, 0, 0, 19, 17

; length 14 + ATTR_BLK packet
SGBAttributePacket1:
	sgb_packet SGB_ATTR_BLK, 2,  $03, $05, 0, 0, 19, 11,  $03, $00, 0, 12, 19, 17

; length 3 + ATTR_DIV packet
SGBAttributePacket2:
	sgb_packet SGB_ATTR_DIV, $51, 16

; length 8 + ATTR_BLK packet
SGBAttributePacket3:
	sgb_packet SGB_ATTR_BLK, 1,  $02, $08, 18, 16, 19, 17

; length 3 + ATTR_DIV packet
SGBAttributePacket4:
	sgb_packet SGB_ATTR_DIV, $51, 15

; length 8 + ATTR_BLK packet
SGBAttributePacket5:
	sgb_packet SGB_ATTR_BLK, 1,  $02, $08, 18, 15, 19, 16

; 62 big-endian pointers: $00-$05 screens, $06-$2f level id + 6, $30-$37 world + $30, $38 screen at 03:770e, $39-$3d bonus type + $39
SGBPalettePointers:
	dwbe SGBPalette_Screen00
	dwbe SGBPalette_Screen01
	dwbe SGBPalette_Screen02
	dwbe SGBPalette_Screen03
	dwbe SGBPalette_Screen04
	dwbe SGBPalette_Screen05
	dwbe SGBPalette_SeabedShanty
	dwbe SGBPalette_CoralQuarrel
	dwbe SGBPalette_DeepReefGrief
	dwbe SGBPalette_TotalRekoil
	dwbe SGBPalette_LiftshaftLottery
	dwbe SGBPalette_MillerInstinct
	dwbe SGBPalette_KocoChannel
	dwbe SGBPalette_RiverbankRiot
	dwbe SGBPalette_SurfaceTension
	dwbe SGBPalette_BlackIceBlitz
	dwbe SGBPalette_PolarPitfalls
	dwbe SGBPalette_TundraBlunda
	dwbe SGBPalette_RedWharf
	dwbe SGBPalette_FordKnocks
	dwbe SGBPalette_JettyJitters
	dwbe SGBPalette_MinkyMischief
	dwbe SGBPalette_RedwoodRampage
	dwbe SGBPalette_SimianShimmy
	dwbe SGBPalette_VertigoVerge
	dwbe SGBPalette_RockfaceChase
	dwbe SGBPalette_ClifftopCritters
	dwbe SGBPalette_RocketeerRally
	dwbe SGBPalette_FootlooseFalls
	dwbe SGBPalette_RicketyRapids
	dwbe SGBPalette_StalagmiteFrights
	dwbe SGBPalette_HauntedHollows
	dwbe SGBPalette_GhoulishGrotto
	dwbe SGBPalette_JungleJeopardy
	dwbe SGBPalette_TropicalTightropes
	dwbe SGBPalette_RainforestRumble
	dwbe SGBPalette_KarbineKaos
	dwbe SGBPalette_BazukaBombard
	dwbe SGBPalette_KuchukaKarnage
	dwbe SGBPalette_BarrelBoulevard
	dwbe SGBPalette_UglyDucting
	dwbe SGBPalette_WhiplashDash
	dwbe SGBPalette_BarbosBastion
	dwbe SGBPalette_BleakMagic
	dwbe SGBPalette_ArichAttack
	dwbe SGBPalette_KrazyKaos
	dwbe SGBPalette_KRoolDuel
	dwbe SGBPalette_KRoolsLastStand
	dwbe SGBPalette_World0
	dwbe SGBPalette_World1
	dwbe SGBPalette_World2
	dwbe SGBPalette_World3
	dwbe SGBPalette_World4
	dwbe SGBPalette_World5
	dwbe SGBPalette_World6
	dwbe SGBPalette_World7
	dwbe SGBPalette_Screen38
	dwbe SGBPalette_BonusType0
	dwbe SGBPalette_BonusType1
	dwbe SGBPalette_BonusType2
	dwbe SGBPalette_BonusType2
	dwbe SGBPalette_BonusType2

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $39
SGBPalette_BonusType0:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   7, 0, 0,  21,13, 3,  31,31, 6
	rgb 15, 9, 6,  23,18,12,  31,26,19

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3a
SGBPalette_BonusType1:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 0, 7,  11,14,19,  22,28,31
	rgb 15, 9, 6,  23,18,12,  31,26,19

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3b, $3c, $3d
SGBPalette_BonusType2:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 9, 0,  10,19, 0,  21,29, 0
	rgb 15, 9, 6,  23,18,12,  31,26,19

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $38
SGBPalette_Screen38:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 3, 0,  10,13, 0,  23,29,12
	rgb 15, 9, 6,  23,18,12,  31,26,19

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $37
SGBPalette_World7:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  15, 9, 6,  23,18,12,  31,26,19
	rgb 15, 9, 6,  23,18,12,  31,26,19

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $30
SGBPalette_World0:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 9, 5,  10,20, 8,  20,31,10
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $31
SGBPalette_World1:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   2, 9, 4,  12,20, 7,  22,31,11
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $32
SGBPalette_World2:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  15, 8,15,  23,16,23,  31,24,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $33
SGBPalette_World3:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  11,14, 1,  21,23, 3,  31,31, 4
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $34
SGBPalette_World4:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 0,12,  10,13,22,  20,26,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $35
SGBPalette_World5:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   9, 0, 0,  20,13, 5,  31,26, 9
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $36
SGBPalette_World6:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 7,10,  10,18,21,  20,29,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $00
SGBPalette_Screen00:
	sgb_palettes SGB_PAL01
	rgb 31,31,31,  17,23,28,   0,12,25,   0, 0, 0
	rgb 24, 0, 0,  16, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $01
SGBPalette_Screen01:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   8, 0, 0,  17,11, 5,  27,22,10
	rgb  8, 0, 0,  17,11, 5,   7,14,23

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $02
SGBPalette_Screen02:
	sgb_palettes SGB_PAL23
	rgb  0, 0, 0,   8, 0, 0,  17,11, 5,  29,16,29
	rgb 17, 1, 0,  29, 1, 0,  29,29, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $03
SGBPalette_Screen03:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   8, 8, 8,  19,19,19,  30,30,30
	rgb  0, 0,11,   8,11,20,  31,24, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $04
SGBPalette_Screen04:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  13, 5, 4,  24,17,11,  31,28,19
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $05
SGBPalette_Screen05:
	sgb_palettes SGB_PAL23
	rgb  0, 0, 0,   0, 6,12,   0,12,25,  17,23,28
	rgb  0, 0, 0,   0, 0, 0,   0, 0, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0f
SGBPalette_BlackIceBlitz:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 8, 8,  12,20,17,  23,31,27
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $10
SGBPalette_PolarPitfalls:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 5, 9,  12,15,18,  23,26,27
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $11
SGBPalette_TundraBlunda:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   6, 5, 9,  15,13,18,  23,22,27
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $09
SGBPalette_TotalRekoil:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  14, 8, 0,  23,16, 0,  31,25, 0
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0a
SGBPalette_LiftshaftLottery:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  11, 7, 0,  17,12, 3,  22,17, 5
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0b
SGBPalette_MillerInstinct:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  11, 7, 4,  17,12, 8,  22,17,13
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $21
SGBPalette_JungleJeopardy:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   7, 6, 0,  14,16, 0,  21,23, 0
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $22
SGBPalette_TropicalTightropes:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  11, 9, 0,  16,16, 0,  20,23, 0
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $23
SGBPalette_RainforestRumble:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  12, 7, 0,  17,15, 0,  23,23, 0
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $06
SGBPalette_SeabedShanty:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  15, 8,13,  22,15,22,  29,23,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $07
SGBPalette_CoralQuarrel:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  17, 0, 8,  24,10,20,  31,20,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $08
SGBPalette_DeepReefGrief:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 8,10,  13,14,21,  26,20,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0c
SGBPalette_KocoChannel:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 8, 0,  12,13, 5,  25,19, 9
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0d
SGBPalette_RiverbankRiot:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 8, 3,   6,15, 6,  19,22,10
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0e
SGBPalette_SurfaceTension:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   9, 9, 0,  12,17, 6,  14,24,12
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $12
SGBPalette_RedWharf:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  10, 4, 2,  16,14,17,  22,24,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $13
SGBPalette_FordKnocks:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  10, 4, 2,  18,14,11,  27,24,21
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $14
SGBPalette_JettyJitters:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  11, 4, 2,  20,13, 8,  31,22,13
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1e
SGBPalette_StalagmiteFrights:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  12, 8, 0,  17,20, 8,  23,31,16
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1f
SGBPalette_HauntedHollows:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  12, 2,14,  20,12,17,  28,23,21
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $20
SGBPalette_GhoulishGrotto:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  13, 6, 0,  22,15, 3,  31,24, 6
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $28
SGBPalette_UglyDucting:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  14, 8,13,  23,16,22,  31,24,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $29
SGBPalette_WhiplashDash:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   1,12,13,  12,18,22,  22,24,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $24
SGBPalette_KarbineKaos:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  15, 8, 4,  23,20, 6,  31,31, 9
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $25
SGBPalette_BazukaBombard:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   3, 5, 7,  15,17,19,  26,29,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $26
SGBPalette_KuchukaKarnage:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  10, 4, 0,  21,15,12,  31,27,24
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $27
SGBPalette_BarrelBoulevard:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  13, 6, 0,  17,15,13,  19,24,26
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1b
SGBPalette_RocketeerRally:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0,11,10,   6,21,21,  24,31,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1c
SGBPalette_FootlooseFalls:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   0, 6,11,  12,19,19,  24,31,27
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1d
SGBPalette_RicketyRapids:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   9, 6, 0,  16,19,16,  24,31,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $18
SGBPalette_VertigoVerge:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   8, 8, 8,  12,10,16,  28,25,25
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $19
SGBPalette_RockfaceChase:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  12, 8, 8,  20,16,16,  28,25,25
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1a
SGBPalette_ClifftopCritters:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  12, 8,12,  17,16,19,  22,25,27
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $15
SGBPalette_MinkyMischief:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   4, 9, 0,  15,15, 5,  25,22,11
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $16
SGBPalette_RedwoodRampage:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  11, 1, 0,  18,10, 0,  25,19, 0
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $17
SGBPalette_SimianShimmy:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   7, 5, 0,  12,12, 0,  18,19, 0
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2a
SGBPalette_BarbosBastion:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   9,14,13,  17,22,22,  26,30,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2b
SGBPalette_BleakMagic:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   9,14,13,  17,22,22,  26,30,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2c
SGBPalette_ArichAttack:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,   3, 5, 7,  15,17,19,  26,29,31
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2d
SGBPalette_KrazyKaos:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  16, 7, 2,  24,13, 4,  31,23,14
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2e
SGBPalette_KRoolDuel:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  16, 7, 2,  24,13, 4,  31,23,14
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2f
SGBPalette_KRoolsLastStand:
	sgb_palettes SGB_PAL01
	rgb  0, 0, 0,  16, 7, 2,  24,13, 4,  31,23,14
	rgb 16, 0, 0,  24, 0, 0,  31,22, 0

; SGB only: build a 6-packet ATTR_CHR at $C600 from attribute map A and send it
SendSGBAttributeMap:
	ld d, a
	ld a, [hPlainGameBoy]
	and a, a
	ret nz
	ld hl, wMapRowPointers
	ld a, $3e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld a, $68
	ld [hl+], a
	ld a, $01
	ld [hl+], a
	xor a, a
	ld [hl+], a
	push hl
	ld hl, SGBAttributeMapPointers
	ld c, d
	ld b, $00
	add hl, bc
	add hl, bc
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	pop hl
	ld d, $12

; Copy 90 bytes (18 x 5) of 2-bit attributes
CopyAttributeMapLoop:
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec d
	jr nz, CopyAttributeMapLoop
	ld a, $10
	ld hl, wMapRowPointers
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
IF _ENGLISH
	ld hl, wC610
ELIF _JPPROTO
	ld hl, wC110
ENDC
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC620
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
IF _ENGLISH
	ld hl, wC630
ELIF _JPPROTO
	ld hl, wC130
ENDC
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC640
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC650
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ret

; 1 big-endian pointer
SGBAttributeMapPointers:
	dwbe SGBAttributeMap_Title

; 20x18 cells x 2 bits, left to right, high bits first (title screen)
SGBAttributeMap_Title:
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
IF _REVA || _JPPROTO
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
ENDC
	db %01_01_01_01, %01_01_00_00, %00_00_00_00, %00_00_00_00, %00_00_00_00
	db %01_01_01_01, %01_01_00_00, %00_00_00_00, %00_10_10_10, %00_00_00_00
	db %01_01_01_01, %01_00_00_00, %00_00_00_10, %10_10_10_10, %00_00_00_00
	db %01_01_01_01, %01_01_00_00, %00_10_10_00, %00_00_00_00, %00_00_00_00
	db %01_01_01_01, %01_00_00_00, %00_00_00_10, %00_00_00_00, %00_00_00_00
	db %01_01_01_01, %01_01_00_00, %00_00_10_00, %10_00_00_00, %00_00_00_00
	db %01_01_01_01, %01_01_00_00, %00_00_00_00, %00_00_00_00, %00_00_00_00
	db %01_11_11_11, %11_11_11_11, %11_11_11_11, %00_00_00_00, %00_00_00_00
IF _US || _PROTO || _JPPROTO
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
ENDC
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
IF _ENGLISH
	db %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11, %11_11_11_11
ENDC

; compressed (00:3a55 format, tile count 0=256 then prefix-coded bytes): 4096 bytes = 128 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles0:
	asset "SGBBorderTiles0"

; compressed: 3680 bytes = 115 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles1:
	asset "SGBBorderTiles1"

; compressed: 2144 bytes = 32x32 SNES tilemap + 3 16-colour palettes, plus 1 spare byte
SGBBorderMap:
	asset "SGBBorderMap"
IF _US || _PROTO

; unused end of bank: leftover non-zero bytes that differ between builds
Bank04Garbage:
	leftover $1a3d
ELIF _REVA

; unused end of bank: leftover non-zero bytes that differ between builds
Bank04Garbage:
	leftover $1a40
ELIF _JPPROTO

; unused end of bank: leftover non-zero bytes that differ between builds
Bank04Garbage:
	leftover $1a3e
ENDC
ELSE

; all zero; the Super Game Boy bank was removed, bank number byte included
Bank04Empty:
	ds 16384, $00
ENDC
