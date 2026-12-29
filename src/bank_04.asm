SECTION "Bank 04", ROMX[$4000], BANK[$04]
IF _US || _PROTO

; bank number byte
Bank04Number:
	db BANK(@)

; length $10 + DATA_SND packet: 11 bytes to SNES $00:081b
SGBPacket_BiosPatch1:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0826
SGBPacket_BiosPatch2:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0831
SGBPacket_BiosPatch3:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:083c
SGBPacket_BiosPatch4:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0847
SGBPacket_BiosPatch5:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0852
SGBPacket_BiosPatch6:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:085d
SGBPacket_BiosPatch7:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0810
SGBPacket_BiosPatch8:
	baserom $0011

; length 2, PAL_PRI ($c9) 1
SGBPacket_PalPriority:
	baserom $0003

; length 2, MLT_REQ ($89) 0
SGBPacket_OnePlayer:
	baserom $0003

; length 2, MLT_REQ ($89) 1
SGBPacket_TwoPlayer:
	baserom $0003

; length 2, MASK_EN ($b9) 0
SGBPacket_MaskOff:
	baserom $0003

; length 2, MASK_EN ($b9) 2
SGBPacket_MaskFreeze:
	baserom $0003

; length 2, ICON_EN ($71) 1
SGBPacket_IconDisable:
	baserom $0003

; length 6, DATA_SND ($79) one zero byte to SNES $00:1700; no code refers to it
SGBPacket_UnusedDataSend:
	baserom $0007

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
	baserom $0003

; length 2, CHR_TRN ($99) tiles 128-255
SGBPacket_ChrTransfer1:
	baserom $0003

; length 1, PCT_TRN ($a1)
SGBPacket_PctTransfer:
	baserom $0002

; 6 big-endian packet pointers
SGBAttributePointers:
	baserom $000c

; length 8 + ATTR_BLK packet
SGBAttributePacket0:
	baserom $0009

; length 14 + ATTR_BLK packet
SGBAttributePacket1:
	baserom $000f

; length 3 + ATTR_DIV packet
SGBAttributePacket2:
	baserom $0004

; length 8 + ATTR_BLK packet
SGBAttributePacket3:
	baserom $0009

; length 3 + ATTR_DIV packet
SGBAttributePacket4:
	baserom $0004

; length 8 + ATTR_BLK packet
SGBAttributePacket5:
	baserom $0009

; 62 big-endian pointers: $00-$05 screens, $06-$2f level id + 6, $30-$37 world + $30, $38 screen at 03:770e, $39-$3d bonus type + $39
SGBPalettePointers:
	baserom $007c

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $39
SGBPalette_BonusType0:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3a
SGBPalette_BonusType1:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3b, $3c, $3d
SGBPalette_BonusType2:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $38
SGBPalette_Screen38:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $37
SGBPalette_World7:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $30
SGBPalette_World0:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $31
SGBPalette_World1:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $32
SGBPalette_World2:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $33
SGBPalette_World3:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $34
SGBPalette_World4:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $35
SGBPalette_World5:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $36
SGBPalette_World6:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $00
SGBPalette_Screen00:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $01
SGBPalette_Screen01:
	baserom $0010

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $02
SGBPalette_Screen02:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $03
SGBPalette_Screen03:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $04
SGBPalette_Screen04:
	baserom $0010

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $05
SGBPalette_Screen05:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0f
SGBPalette_BlackIceBlitz:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $10
SGBPalette_PolarPitfalls:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $11
SGBPalette_TundraBlunda:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $09
SGBPalette_TotalRekoil:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0a
SGBPalette_LiftshaftLottery:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0b
SGBPalette_MillerInstinct:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $21
SGBPalette_JungleJeopardy:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $22
SGBPalette_TropicalTightropes:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $23
SGBPalette_RainforestRumble:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $06
SGBPalette_SeabedShanty:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $07
SGBPalette_CoralQuarrel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $08
SGBPalette_DeepReefGrief:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0c
SGBPalette_KocoChannel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0d
SGBPalette_RiverbankRiot:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0e
SGBPalette_SurfaceTension:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $12
SGBPalette_RedWharf:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $13
SGBPalette_FordKnocks:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $14
SGBPalette_JettyJitters:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1e
SGBPalette_StalagmiteFrights:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1f
SGBPalette_HauntedHollows:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $20
SGBPalette_GhoulishGrotto:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $28
SGBPalette_UglyDucting:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $29
SGBPalette_WhiplashDash:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $24
SGBPalette_KarbineKaos:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $25
SGBPalette_BazukaBombard:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $26
SGBPalette_KuchukaKarnage:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $27
SGBPalette_BarrelBoulevard:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1b
SGBPalette_RocketeerRally:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1c
SGBPalette_FootlooseFalls:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1d
SGBPalette_RicketyRapids:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $18
SGBPalette_VertigoVerge:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $19
SGBPalette_RockfaceChase:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1a
SGBPalette_ClifftopCritters:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $15
SGBPalette_MinkyMischief:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $16
SGBPalette_RedwoodRampage:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $17
SGBPalette_SimianShimmy:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2a
SGBPalette_BarbosBastion:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2b
SGBPalette_BleakMagic:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2c
SGBPalette_ArichAttack:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2d
SGBPalette_KrazyKaos:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2e
SGBPalette_KRoolDuel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2f
SGBPalette_KRoolsLastStand:
	baserom $0010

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
	ld hl, wC610
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC620
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC630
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
	baserom $0002

; 20x18 cells x 2 bits, left to right, high bits first (title screen)
SGBAttributeMap_Title:
	baserom $005a

; compressed (00:3a55 format, tile count 0=256 then prefix-coded bytes): 4096 bytes = 128 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles0:
	baserom $0c72

; compressed: 3680 bytes = 115 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles1:
	baserom $0bea

; compressed: 2144 bytes = 32x32 SNES tilemap + 3 16-colour palettes, plus 1 spare byte
SGBBorderMap:
	baserom $05c5

; unused end of bank: leftover non-zero bytes that differ between builds
Bank04Garbage:
	baserom_rest
ELIF _REVA

; bank number byte
Bank04Number:
	db BANK(@)

; length $10 + DATA_SND packet: 11 bytes to SNES $00:081b
SGBPacket_BiosPatch1:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0826
SGBPacket_BiosPatch2:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0831
SGBPacket_BiosPatch3:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:083c
SGBPacket_BiosPatch4:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0847
SGBPacket_BiosPatch5:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0852
SGBPacket_BiosPatch6:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:085d
SGBPacket_BiosPatch7:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0810
SGBPacket_BiosPatch8:
	baserom $0011

; length 2, PAL_PRI ($c9) 1
SGBPacket_PalPriority:
	baserom $0003

; length 2, MLT_REQ ($89) 0
SGBPacket_OnePlayer:
	baserom $0003

; length 2, MLT_REQ ($89) 1
SGBPacket_TwoPlayer:
	baserom $0003

; length 2, MASK_EN ($b9) 0
SGBPacket_MaskOff:
	baserom $0003

; length 2, MASK_EN ($b9) 2
SGBPacket_MaskFreeze:
	baserom $0003

; length 2, ICON_EN ($71) 1
SGBPacket_IconDisable:
	baserom $0003

; length 6, DATA_SND ($79) one zero byte to SNES $00:1700; no code refers to it
SGBPacket_UnusedDataSend:
	baserom $0007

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
	baserom $0003

; length 2, CHR_TRN ($99) tiles 128-255
SGBPacket_ChrTransfer1:
	baserom $0003

; length 1, PCT_TRN ($a1)
SGBPacket_PctTransfer:
	baserom $0002

; 6 big-endian packet pointers
SGBAttributePointers:
	baserom $000c

; length 8 + ATTR_BLK packet
SGBAttributePacket0:
	baserom $0009

; length 14 + ATTR_BLK packet
SGBAttributePacket1:
	baserom $000f

; length 3 + ATTR_DIV packet
SGBAttributePacket2:
	baserom $0004

; length 8 + ATTR_BLK packet
SGBAttributePacket3:
	baserom $0009

; length 3 + ATTR_DIV packet
SGBAttributePacket4:
	baserom $0004

; length 8 + ATTR_BLK packet
SGBAttributePacket5:
	baserom $0009

; 62 big-endian pointers: $00-$05 screens, $06-$2f level id + 6, $30-$37 world + $30, $38 screen at 03:770e, $39-$3d bonus type + $39
SGBPalettePointers:
	baserom $007c

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $39
SGBPalette_BonusType0:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3a
SGBPalette_BonusType1:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3b, $3c, $3d
SGBPalette_BonusType2:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $38
SGBPalette_Screen38:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $37
SGBPalette_World7:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $30
SGBPalette_World0:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $31
SGBPalette_World1:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $32
SGBPalette_World2:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $33
SGBPalette_World3:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $34
SGBPalette_World4:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $35
SGBPalette_World5:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $36
SGBPalette_World6:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $00
SGBPalette_Screen00:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $01
SGBPalette_Screen01:
	baserom $0010

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $02
SGBPalette_Screen02:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $03
SGBPalette_Screen03:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $04
SGBPalette_Screen04:
	baserom $0010

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $05
SGBPalette_Screen05:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0f
SGBPalette_BlackIceBlitz:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $10
SGBPalette_PolarPitfalls:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $11
SGBPalette_TundraBlunda:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $09
SGBPalette_TotalRekoil:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0a
SGBPalette_LiftshaftLottery:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0b
SGBPalette_MillerInstinct:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $21
SGBPalette_JungleJeopardy:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $22
SGBPalette_TropicalTightropes:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $23
SGBPalette_RainforestRumble:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $06
SGBPalette_SeabedShanty:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $07
SGBPalette_CoralQuarrel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $08
SGBPalette_DeepReefGrief:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0c
SGBPalette_KocoChannel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0d
SGBPalette_RiverbankRiot:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0e
SGBPalette_SurfaceTension:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $12
SGBPalette_RedWharf:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $13
SGBPalette_FordKnocks:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $14
SGBPalette_JettyJitters:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1e
SGBPalette_StalagmiteFrights:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1f
SGBPalette_HauntedHollows:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $20
SGBPalette_GhoulishGrotto:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $28
SGBPalette_UglyDucting:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $29
SGBPalette_WhiplashDash:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $24
SGBPalette_KarbineKaos:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $25
SGBPalette_BazukaBombard:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $26
SGBPalette_KuchukaKarnage:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $27
SGBPalette_BarrelBoulevard:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1b
SGBPalette_RocketeerRally:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1c
SGBPalette_FootlooseFalls:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1d
SGBPalette_RicketyRapids:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $18
SGBPalette_VertigoVerge:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $19
SGBPalette_RockfaceChase:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1a
SGBPalette_ClifftopCritters:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $15
SGBPalette_MinkyMischief:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $16
SGBPalette_RedwoodRampage:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $17
SGBPalette_SimianShimmy:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2a
SGBPalette_BarbosBastion:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2b
SGBPalette_BleakMagic:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2c
SGBPalette_ArichAttack:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2d
SGBPalette_KrazyKaos:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2e
SGBPalette_KRoolDuel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2f
SGBPalette_KRoolsLastStand:
	baserom $0010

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
	ld hl, wC610
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC620
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC630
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
	baserom $0002

; 20x18 cells x 2 bits, left to right, high bits first (title screen)
SGBAttributeMap_Title:
	baserom $005a

; compressed (00:3a55 format, tile count 0=256 then prefix-coded bytes): 4096 bytes = 128 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles0:
	baserom $0c70

; compressed: 3680 bytes = 115 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles1:
	baserom $0be9

; compressed: 2144 bytes = 32x32 SNES tilemap + 3 16-colour palettes, plus 1 spare byte
SGBBorderMap:
	baserom $05c5

; unused end of bank: leftover non-zero bytes that differ between builds
Bank04Garbage:
	baserom_rest
ELIF _JPPROTO

; bank number byte
Bank04Number:
	db BANK(@)

; length $10 + DATA_SND packet: 11 bytes to SNES $00:081b
SGBPacket_BiosPatch1:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0826
SGBPacket_BiosPatch2:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0831
SGBPacket_BiosPatch3:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:083c
SGBPacket_BiosPatch4:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0847
SGBPacket_BiosPatch5:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0852
SGBPacket_BiosPatch6:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:085d
SGBPacket_BiosPatch7:
	baserom $0011

; length $10 + DATA_SND packet: 11 bytes to SNES $00:0810
SGBPacket_BiosPatch8:
	baserom $0011

; length 2, PAL_PRI ($c9) 1
SGBPacket_PalPriority:
	baserom $0003

; length 2, MLT_REQ ($89) 0
SGBPacket_OnePlayer:
	baserom $0003

; length 2, MLT_REQ ($89) 1
SGBPacket_TwoPlayer:
	baserom $0003

; length 2, MASK_EN ($b9) 0
SGBPacket_MaskOff:
	baserom $0003

; length 2, MASK_EN ($b9) 2
SGBPacket_MaskFreeze:
	baserom $0003

; length 2, ICON_EN ($71) 1
SGBPacket_IconDisable:
	baserom $0003

; length 6, DATA_SND ($79) one zero byte to SNES $00:1700; no code refers to it
SGBPacket_UnusedDataSend:
	baserom $0007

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
	baserom $0003

; length 2, CHR_TRN ($99) tiles 128-255
SGBPacket_ChrTransfer1:
	baserom $0003

; length 1, PCT_TRN ($a1)
SGBPacket_PctTransfer:
	baserom $0002

; 6 big-endian packet pointers
SGBAttributePointers:
	baserom $000c

; length 8 + ATTR_BLK packet
SGBAttributePacket0:
	baserom $0009

; length 14 + ATTR_BLK packet
SGBAttributePacket1:
	baserom $000f

; length 3 + ATTR_DIV packet
SGBAttributePacket2:
	baserom $0004

; length 8 + ATTR_BLK packet
SGBAttributePacket3:
	baserom $0009

; length 3 + ATTR_DIV packet
SGBAttributePacket4:
	baserom $0004

; length 8 + ATTR_BLK packet
SGBAttributePacket5:
	baserom $0009

; 62 big-endian pointers: $00-$05 screens, $06-$2f level id + 6, $30-$37 world + $30, $38 screen at 03:770e, $39-$3d bonus type + $39
SGBPalettePointers:
	baserom $007c

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $39
SGBPalette_BonusType0:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3a
SGBPalette_BonusType1:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $3b, $3c, $3d
SGBPalette_BonusType2:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $38
SGBPalette_Screen38:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $37
SGBPalette_World7:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $30
SGBPalette_World0:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $31
SGBPalette_World1:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $32
SGBPalette_World2:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $33
SGBPalette_World3:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $34
SGBPalette_World4:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $35
SGBPalette_World5:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $36
SGBPalette_World6:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $00
SGBPalette_Screen00:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $01
SGBPalette_Screen01:
	baserom $0010

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $02
SGBPalette_Screen02:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $03
SGBPalette_Screen03:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $04
SGBPalette_Screen04:
	baserom $0010

; length $0f + PAL23 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $05
SGBPalette_Screen05:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0f
SGBPalette_BlackIceBlitz:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $10
SGBPalette_PolarPitfalls:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $11
SGBPalette_TundraBlunda:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $09
SGBPalette_TotalRekoil:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0a
SGBPalette_LiftshaftLottery:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0b
SGBPalette_MillerInstinct:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $21
SGBPalette_JungleJeopardy:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $22
SGBPalette_TropicalTightropes:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $23
SGBPalette_RainforestRumble:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $06
SGBPalette_SeabedShanty:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $07
SGBPalette_CoralQuarrel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $08
SGBPalette_DeepReefGrief:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0c
SGBPalette_KocoChannel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0d
SGBPalette_RiverbankRiot:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $0e
SGBPalette_SurfaceTension:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $12
SGBPalette_RedWharf:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $13
SGBPalette_FordKnocks:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $14
SGBPalette_JettyJitters:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1e
SGBPalette_StalagmiteFrights:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1f
SGBPalette_HauntedHollows:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $20
SGBPalette_GhoulishGrotto:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $28
SGBPalette_UglyDucting:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $29
SGBPalette_WhiplashDash:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $24
SGBPalette_KarbineKaos:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $25
SGBPalette_BazukaBombard:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $26
SGBPalette_KuchukaKarnage:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $27
SGBPalette_BarrelBoulevard:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1b
SGBPalette_RocketeerRally:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1c
SGBPalette_FootlooseFalls:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1d
SGBPalette_RicketyRapids:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $18
SGBPalette_VertigoVerge:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $19
SGBPalette_RockfaceChase:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $1a
SGBPalette_ClifftopCritters:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $15
SGBPalette_MinkyMischief:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $16
SGBPalette_RedwoodRampage:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $17
SGBPalette_SimianShimmy:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2a
SGBPalette_BarbosBastion:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2b
SGBPalette_BleakMagic:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2c
SGBPalette_ArichAttack:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2d
SGBPalette_KrazyKaos:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2e
SGBPalette_KRoolDuel:
	baserom $0010

; length $0f + PAL01 packet: 7 little-endian RGB555 colours (shared colour 0, then 2 x 3); table index $2f
SGBPalette_KRoolsLastStand:
	baserom $0010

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
	ld hl, wC110
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC620
	call SendSGBPacket
	ld c, $04
	call SGBDelay
	ld a, $10
	ld hl, wC130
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
	baserom $0002

; 20x18 cells x 2 bits, left to right, high bits first (title screen)
SGBAttributeMap_Title:
	baserom $005a

; compressed (00:3a55 format, tile count 0=256 then prefix-coded bytes): 4096 bytes = 128 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles0:
	baserom $0c71

; compressed: 3680 bytes = 115 SNES 4bpp tiles, plus 1 spare byte
SGBBorderTiles1:
	baserom $0bea

; compressed: 2144 bytes = 32x32 SNES tilemap + 3 16-colour palettes, plus 1 spare byte
SGBBorderMap:
	baserom $05c5

; unused end of bank: leftover non-zero bytes that differ between builds
Bank04Garbage:
	baserom_rest
ELIF _JP

; all zero; the Super Game Boy bank was removed, bank number byte included
Bank04Empty:
	ds 16384, $00
ENDC
