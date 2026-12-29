SECTION "Bank 00", ROM0[$0000]
IF _US

; filler over the RST vectors, never executed normally. RST $38 ($0038) holds `jp $B9B0`, an address in cartridge RAM, probably a development leftover
RstPadding:
	db $dc, $73, $8a, $48, $24, $34, $12, $a9, $d0, $fe, $81, $76, $49, $f2, $82, $ff
	db $1e, $eb, $06, $42, $52, $7c, $04, $bd, $48, $86, $c0, $5b, $01, $d8, $48, $9b
	db $db, $4e, $27, $59, $9c, $36, $22, $cb, $01, $11, $35, $59, $10, $13, $a2, $7f
	db $bd, $b7, $05, $09, $22, $bf, $02, $79, $c3, $b0, $b9, $7f, $30, $a6, $91, $fb
ELIF _REVA

RstPadding:
	db $00, $60, $80, $48, $00, $e6, $00, $b0, $41, $f4, $03, $f4, $40, $bc, $00, $5f
	db $ad, $8a, $00, $62, $00, $0a, $01, $10, $00, $25, $00, $29, $00, $50, $40, $de
	db $f7, $0c, $00, $11, $8c, $76, $00, $47, $01, $11, $01, $dd, $80, $37, $02, $bf
	db $8d, $55, $01, $80, $00, $bb, $8a, $71, $c3, $b0, $b9, $1d, $10, $02, $40, $ce
ELIF _PROTO

RstPadding:
	db $01, $10, $02, $10, $03, $10, $04, $10, $05, $10, $06, $10, $07, $10, $08, $10
	db $09, $10, $0a, $10, $0b, $10, $0c, $10, $01, $10, $02, $10, $03, $10, $04, $10
	db $05, $10, $06, $10, $07, $10, $08, $10, $09, $10, $0a, $10, $0b, $10, $0c, $10
	db $01, $10, $02, $10, $03, $10, $04, $10, $c3, $b0, $b9, $10, $07, $10, $08, $10
ELIF _JPPROTO

RstPadding:
	db $d4, $73, $80, $48, $20, $34, $02, $a9, $91, $e6, $81, $76, $01, $f6, $82, $ff
	db $1e, $aa, $0e, $66, $42, $bc, $05, $bd, $48, $87, $c0, $5b, $01, $d8, $48, $9b
	db $db, $4e, $24, $59, $98, $b6, $22, $c9, $21, $15, $21, $c9, $10, $13, $82, $7f
	db $bd, $b7, $05, $99, $20, $bf, $02, $79, $c3, $b0, $b9, $7f, $32, $a6, $81, $fb
ELIF _JP

RstPadding:
	ds 64, $00
ENDC
	push hl
	ld hl, rLCDC
	set 1, [hl]
	pop hl
	reti
	jp StatInterruptHandler
IF _US

; filler between the STAT and timer vectors
VectorPadding1:
	db $4f, $c0, $ce, $82, $7f
ELIF _REVA

VectorPadding1:
	db $07, $40, $4c, $00, $f5
ELIF _PROTO
	db $10, $13, $10, $14, $10
ELIF _JPPROTO
	db $47, $c0, $4e, $82, $77
ELIF _JP
	db $00, $00, $00, $00, $00
ENDC
	reti
IF _US

; filler up to the cartridge entry point (covers the serial and joypad vectors, which are never enabled)
VectorPadding2:
	db $ff, $02, $b3, $42, $1e, $00, $fb, $d9, $74, $1b, $5b, $06, $30, $10, $7f, $dd
	db $3b, $08, $e6, $58, $1b, $21, $d4, $28, $c6, $91, $c1, $8c, $c2, $8a, $c6, $ee
	db $53, $0c, $ec, $70, $38, $25, $bb, $23, $3b, $01, $6c, $03, $f1, $11, $fc, $21
	db $6b, $20, $71, $20, $a8, $3c, $5f, $02, $1d, $1a, $fa, $10, $3f, $01, $d5, $54
	db $3f, $15, $96, $89, $ba, $64, $76, $06, $d7, $3e, $5d, $4e, $bb, $20, $bf, $75
	db $ee, $b9, $f9, $84, $35, $04, $d3, $09, $fd, $34, $df, $5e, $f4, $07, $fe, $b4
	db $bc, $86, $f4, $ba, $1b, $45, $a8, $5c, $b9, $26, $ae, $42, $b1, $01, $52, $bd
	db $7c, $29, $bc, $08, $15, $1b, $da, $01, $eb, $51, $ff
	db $02, $39, $b9, $5e, $1b, $7f, $a8, $3a, $0c, $eb, $94, $6f, $00, $77, $a5, $7f
	db $54, $f9, $ac, $ff
	db $03, $5d, $89, $b7, $22, $6e, $a0, $a5, $81, $de, $21, $f6, $0c, $57, $40, $b7
	db $3f, $dd, $91, $ff, $85, $c7, $28, $d6, $00, $fd, $9c, $6e, $e0, $ff, $77, $45
ELIF _REVA
	db $d4, $00, $11, $00, $5c, $00, $60, $d9, $a0, $00, $1c, $00, $b0, $00, $73, $d9
	db $5b, $00, $64, $08, $7a, $40, $d2, $08, $82, $00, $05, $1a, $01, $00, $fe, $ef
	db $50, $08, $ac, $60, $19, $00, $d6, $41, $12, $00, $86, $81, $13, $00, $de, $00
	db $e8, $3e, $70, $22, $44, $2f, $df, $97, $77, $36, $62, $76, $7b, $09, $7f, $d4
	db $3a, $df, $be, $cf, $bb, $65, $be, $db, $fb, $ab, $fd, $0e, $fb, $2b, $be, $f7
	db $ef, $3d, $fb, $73, $7f, $0c, $1b, $0c, $f7, $3c, $cf, $5f, $f7, $0f, $df, $b9
	db $ff, $ee, $fc, $b4, $df, $4e, $a2, $5d, $ef, $76, $e8, $d3, $bb, $3d, $ff, $b7
	db $ee, $69, $e8, $d2, $3f, $97, $ea, $85, $e9, $7b, $fb, $06, $fb, $ba, $da, $57
	db $5f, $b8, $fa, $4c, $fb, $ba, $ef, $30, $bf, $bf, $7f, $dd, $f9, $ad, $ff
	db $cb, $7f, $9b, $f7, $f6, $ff, $93, $bd, $f1, $fd, $7f, $ff, $f1, $57, $c9, $ff
	db $ef, $ef, $65, $ff, $85, $d7, $28, $76, $63, $6b, $5f, $ee, $ee, $f7, $77, $f7
ELIF _PROTO
	db $10, $16, $10, $17, $10, $18, $10, $d9, $10, $0e, $10, $0f, $10, $10, $10, $11
	db $10, $12, $10, $13, $10, $14, $10, $15, $10, $16, $10, $17, $10, $18, $10, $0d
	db $10, $0e, $10, $0f, $10, $10, $10, $11, $10, $12, $10, $13, $10, $14, $10, $19
	db $10, $1a, $10, $1b, $10, $1c, $10, $1d, $10, $1e, $10, $1f, $10, $20, $10, $21
	db $10, $22, $10, $23, $10, $24, $10, $19, $10, $1a, $10, $1b, $10, $1c, $10, $1d
	db $10, $1e, $10, $1f, $10, $20, $10, $21, $10, $22, $10, $23, $10, $24, $10, $19
	db $10, $1a, $10, $1b, $10, $1c, $10, $1d, $10, $1e, $10, $1f, $10, $20, $10, $25
	db $10, $26, $10, $27, $10, $28, $10, $29, $14, $2a, $14, $2b, $14, $2c, $14, $2d
	db $14, $2e, $14, $2b, $14, $2c, $14, $2d, $14, $2c, $14, $2d, $14, $2e, $14, $2f
	db $14, $30, $14, $2b, $14, $2c, $14, $2d, $14, $2e, $14, $2f, $14, $30, $14, $2b
	db $14, $2c, $14, $31, $14, $32, $14, $33, $10, $34, $10, $35, $10, $36, $10
ELIF _JPPROTO
	db $d7, $02, $b3, $02, $1e, $00, $eb, $d9, $34, $19, $d9, $8a, $18, $10, $7f, $dd
	db $2a, $08, $ac, $50, $4b, $21, $d4, $08, $c6, $94, $c1, $8c, $c7, $82, $c6, $ef
	db $53, $2c, $ac, $30, $38, $25, $bb, $82, $3b, $00, $64, $83, $f1, $11, $fe, $00
	db $6b, $20, $51, $20, $ab, $2c, $de, $02, $3d, $1a, $7a, $10, $3d, $01, $d5, $56
	db $3b, $97, $96, $89, $ab, $74, $7f, $06, $df, $3e, $7f, $4f, $bf, $22, $bf, $f5
	db $ee, $b9, $fd, $86, $b7, $04, $d3, $0d, $fd, $34, $dd, $3e, $f4, $2f, $ff, $b4
	db $ef, $b6, $f4, $ba, $5b, $47, $a2, $54, $b3, $a6, $ae, $52, $b3, $01, $d6, $bf
	db $fc, $29, $b8, $08, $35, $13, $c8, $01, $eb, $51, $bd, $02, $b9, $b9, $5f, $9b
	db $7f, $a8, $3a, $0c, $eb, $96, $6f, $00, $75, $ad, $7f, $54, $f1, $ac, $ff
	db $03, $5d, $8b, $b7, $23, $7e, $24, $b7, $80, $de, $21, $fe, $4c, $d7, $48, $27
	db $7f, $cf, $91, $fe, $05, $c6, $28, $d6, $04, $7f, $9c, $7e, $e0, $ff, $77, $e5
ELIF _JP
	db $00, $00, $00, $00, $00, $00, $00, $d9, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
ENDC
	nop
	jp Start
	cartridge_header

; cartridge entry: set the stack and jump to the hardware init at $37A3
Start:
	ld sp, wDFFF
IF _JP
	cp a, $11
	ld a, $23
	ld [$2000], a
	jp nz, ShowGBCOnlyScreen
ENDC
	jp ColdBootInit

; after hardware init: verify the save files, detect Super Game Boy and send its border
InitGame:
	ld a, $03
IF _PROTO
	ld [$2000], a
	call VerifySaveFiles
	ld a, $05
ELIF _JP
	ld [$2000], a
	call VerifySaveFiles
	ld a, $22
ENDC
	ld [$2000], a
IF _US || _REVA || _JPPROTO
	call VerifySaveFiles
	ld a, $04
ELIF _PROTO
	call ValidateAllTimeAttackSaves
	ld a, $04
ELIF _JP
	call EnableDoubleSpeed
	ld a, $06
ENDC
	ld [$2000], a
IF !_JP
	call InitSGB
	call LoadSGBBorder
ELIF _JP
	call LoadSpritePalettes
ENDC

; also reached from the A+B+Select+Start check; resets the stack and goes back to the title sequence
SoftReset:
	ld sp, wDFFF
IF !_JP
	call DisableLCD
ELIF _JP
	call WaitAndDisableLCD
ENDC
	call SeedRandom
IF !_JP
	ldh a, [hPlainGameBoy]
	and a, a
	ld a, $1b
	jr nz, StoreDefaultPalette
	cpl

; hDefaultBGP = $1B, complemented when not on SGB
StoreDefaultPalette:
	ldh [hDefaultPalette], a

; copyright screen, then falls into the title loop; also the target after a game over
ShowCopyrightAndTitle:
	ld a, $05
ELIF _JP

; colour logo screen in bank $24, then the title
ShowLogoAndTitle_GBC:
	ld a, $24
ENDC
	ld [$2000], a
IF !_JP
	call CopyrightScreen

; title screen; with cheat bit 0 set it runs the 05:5D16 mini-game and returns to the title
TitleLoop:
	ld a, $05
ELIF _JP
	call ShowLogoScreen

TitleLoop:
	ld a, $23
ENDC
	ld [$2000], a
IF !_JP
	call TitleScreen
ELIF _JP
	call TitleScreen_GBC
ENDC
	ldh a, [hFFF9]
	bit 0, a
	jr z, FileSelect
	xor a, a
	ldh [hFFAE], a
	ld a, $05
	ld [$2000], a
	call CardMatchGame
	jr TitleLoop

; file select, best time validation
FileSelect:
	xor a, a
	ldh [hFFAF], a
	ld a, $02
IF !_PROTO
	ld [$2000], a
	call LoadGameScreen
	ld a, $05
ENDC
	ld [$2000], a
IF !_PROTO
	call ValidateTimeAttackSaves
ELIF _PROTO
	call LoadGameScreen
ENDC

; time attack menu if enabled, apply the unlock-everything cheat, then the map
StartFile:
	ld a, $05
	ld [$2000], a
	call TimeAttackMenu
IF _ENGLISH
	ld a, $05
	ld [$2000], a
ENDC
	call InitPlaySession

; forget the checkpoint level ($FFA7 = $FF) and open the map
EnterWorldMap:
	xor a, a
	ld [wMapMoving], a
	dec a
	ldh [hCheckpointLevel], a

; run the map, then act on hLevel: $FF reopen map, $FD Bear's shack, $FE Wrinkly's refuge, else a level
WorldMapLoop:
	ld a, $02
	ld [$2000], a
IF _ENGLISH
	call WorldMapMain
ELIF _JAPANESE
	call WorldMapMain_2
ENDC
	ldh a, [hFFA6]
	cp a, $ff
	jr z, EnterWorldMap
	cp a, $fd
	jr nz, WorldMapCheckWrinkly
IF _ENGLISH
	ld a, $02
	ld [$2000], a
ENDC
	call SheepyShopMain
	jr EnterWorldMap

; hLevel = $FE enters Wrinkly's refuge
WorldMapCheckWrinkly:
	cp a, $fe
	jr nz, PlaySelectedLevel
IF _ENGLISH
	ld a, $02
	ld [$2000], a
ENDC
	call WrinklyRefugeMain
	jr EnterWorldMap
IF !_JP

; play hLevel; afterwards go to ending, map or game over
PlaySelectedLevel:
	call PlayLevel
ELIF _JP

; play hLevel; afterwards go to ending, map or game over
PlaySelectedLevel:
	call PlayLevelMain
ENDC
	ld a, [wGameBeaten]
	and a, a
	jr nz, GameBeaten
	ldh a, [hFFAA]
	and a, a
	jr nz, WorldMapLoop
	ld a, $03
	ld [$2000], a
	call ShowGameOverScreen
IF !_JP
	jp ShowCopyrightAndTitle
ELIF _JP
	jp ShowLogoAndTitle_GBC
ENDC

; wGameBeaten set: save, ending sequence, then back to the file (or straight to the map after K.Rool Duel)
GameBeaten:
	ld a, $02
	ld [$2000], a
	call SaveGameAfterKRool
	ld a, $05
	ld [$2000], a
	call HandleGameCompletion
	ldh a, [hFFA6]
	cp a, $28
	jr nz, StartFile
IF _ENGLISH
	jr WorldMapLoop

; PlayLevel wrapper that restores bank 5 (attract mode demo)
FarPlayLevel:
	call PlayLevel
	ld a, $05
ELIF _JPPROTO
	jp WorldMapLoop

; PlayLevel wrapper that restores bank 5 (attract mode demo)
FarPlayLevel:
	call PlayLevel
	ld a, $05
ELIF _JP
	jp WorldMapLoop

; PlayLevel wrapper that restores bank 5 (attract mode demo)
FarPlayLevel:
	call PlayLevelMain
	ld a, $23
ENDC
	ld [$2000], a
	ret
IF !_JP

; play level hLevel from palette/header loading until the player leaves it, bonus stages included
PlayLevel:
	ld b, $05
	ld a, $04
	ld [$2000], a
	call SendSGBPalette
ENDC

; play the level in hLevel; bosses (levels $24 and up) set hFFDF first
PlayLevelMain:
	xor a, a
	ldh [hFFDF], a
	ldh a, [hFFA6]
	cp a, $24
	jr c, PlayLevelLoadPalettes
	ld a, $01
	ldh [hFFDF], a

; SGB palettes/attributes; bosses (levels $24+) use another set and start with one hit
PlayLevelLoadPalettes:
	ldh a, [hFFDF]
	and a, a
IF !_JP
	jr z, PlayLevelNormalSetup
ELIF _JP
	jr z, PlayLevelSkipSGB
ENDC
	ld a, $01
	ldh [hFFAD], a
	call LoadMusicData
IF !_JP
	ld b, $04
	call SendSGBAttributes
	ld b, $05
	call SendSGBAttributes
ENDC
	ld b, $08
	jr PlayLevelLoadHeader
IF !_JP

; non-boss SGB packets, HUD height 0
PlayLevelNormalSetup:
	ld b, $02
	call SendSGBAttributes
	ld b, $03
	call SendSGBAttributes
ENDC

PlayLevelSkipSGB:
	ld b, $00

; clear level RAM, load the level header and choose start or checkpoint position
PlayLevelLoadHeader:
	call SetHudHeight
	ld a, $05
	ld [$2000], a
	call ClearStageRam
	ld hl, $9c00
	ld d, $0c
	call ClearMemory8
	xor a, a
	ld [wKongLetters], a
	ldh a, [hFFA6]
	call LoadStage
	ldh a, [hFFA6]
	ld b, a
	ldh a, [hCheckpointLevel]
	cp a, b
	ld b, $00
	jr nz, PlayLevelPlacePlayer
	ldh a, [hCheckpointLetters]
	ld [wKongLetters], a
	ld b, $01

; place the current Kong at start position b
PlayLevelPlacePlayer:
	ldh a, [hFFAC]
	call PlacePlayer
	ld c, $00
	ldh a, [hFFA6]
	cp a, $22
	jr z, .l02a8
	cp a, $19
	jr nz, PlayLevelReadFlags
.l02a8:
	ld b, a
	ldh a, [hCheckpointLevel]
	cp a, b
	jr z, PlayLevelReadFlags
	ld c, $02

; store the flash count and read the level's save flags into hLevelFlags
PlayLevelReadFlags:
	ld a, c
	ld [wScreenFlashes], a
	ld hl, wLevelProperties
	res 3, [hl]
	ld hl, sLevelFlags
	ldh a, [hFFA6]
	add a, l
	ld l, a
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, b
	ldh [hFFE9], a
	ld a, $ff
	ld [wC5EC], a

; common start for a level, a bonus stage and the return from a bonus stage
StartStage:
	ld a, $01
	ld [wMusicOffsetFlag], a
	call BlankPalettes
	call InitWindowHud
	ld a, $05
	ld [$2000], a
	call UpdateCamera
	call InitScreen
	call InitObjects
	call ClearSpriteTileQueue
	ld a, $05
	ld [$2000], a
	call InitWeather
	call InitWaterLevel
	call InitDisabledSpawn
	call StubInitHook
	call ResetPlayerVars
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call EnableLCD
ELIF _JP
	call EnableLCD_BlankOBJPalettes
ENDC
	ld a, $06
	ld [wDFA1], a
	ld a, [wDF00]
	cp a, $04
	jr nz, LevelLoop
	ld hl, wPlayerTargetYVel
	ld a, $ba
	ld [hl+], a

; one iteration per frame until wExitLevel is set
LevelLoop:
	ld a, [wScreenFlashes]
	and a, a
	jr z, LevelLoopBody
	ld a, [wDE9E]
	cp a, $05
IF !_JP
	jr c, LevelLoopBody
	ld a, [wDE9E]
	cp a, $06
	jr nc, LevelLoopBody
ELIF _JP
	jr nz, LevelLoopBody
ENDC
	xor a, a
	ldh [hWaterLineActive], a
	ld a, [wScreenFlashes]
	dec a
	ld [wScreenFlashes], a
IF !_JP
	ld b, $6f
	call SetBGP
ENDC

; joypad, sound, player, objects, HUD, VBlank transfer, pause, camera
LevelLoopBody:
	call ClearOamBuffer
	call ReadJoypad
	ld a, $05
	ld [$2000], a
IF !_JPPROTO
	call HandleControlLock
ELIF _JPPROTO
	call TickFrameCounters
ENDC
	call AnimateLevelTiles
	call UpdatePartnerIcon
	call UpdateSound
	call PlayQueuedSfx
	call UpdateBananaHud
	ld a, $05
	ld [$2000], a
	call UpdateItemCounterPopup
	call UpdateKongLetters
	call UpdatePlayer
	ld a, $05
	ld [$2000], a
	call UpdateCamera
	call DrawPlayer
	call UpdateObjects
	call ProcessSpriteTileQueue
	call DrawObjects
	ld a, $05
	ld [$2000], a
	call UpdateHazardTouch
	call UpdateWeather
	call UpdateBubbles
IF !_JP
	call UpdateBonusTimer
	call StubFrameHook
	call UpdateScreen
ELIF _JP
	call CountDownBonusTimer
	call UpdateScreen
ENDC
	ld a, $05
	ld [$2000], a
	call TickPlatformTimer
	call UpdateGameTimer
	call HandleSquitterWebShot
	call HandlePause
	call TickDeathTimer
	call TickExitTimer
	call UpdateFadeIn
	call CheckTagPartner
	ld a, $05
	ld [$2000], a
IF _ENGLISH
	call TickFrameCounters
ELIF _JAPANESE
	call TickFrameCounters_2
ENDC
	ld a, [wExitLevel]
	and a, a
	jp z, LevelLoop
	ld a, $05
	ld [$2000], a
	call WaitExitTimer
IF _JP
	call BlankPalettesGBC
ENDC
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
IF !_JP
	ld hl, rLCDC
	res 1, [hl]
ENDC
	ld a, $00
IF !_JP
	call PlayMusic
	call SilenceSound
	call FadeToWhite
ELIF _JP
	call PlayMusic
	call SilenceSound
ENDC
	ld hl, rLCDC
	res 5, [hl]
	res 1, [hl]
	xor a, a
	ld [wMapAutoWalk], a
IF !_JP
	call DisableLCD
ELIF _JP
	call WaitAndDisableLCD
ENDC
	ld a, $05
	ld [$2000], a
	call SaveTimeAttackResult
IF _ENGLISH
	ld a, $05
	ld [$2000], a
ENDC
	call CreditPendingPickups
	ld a, [wExitCode]
	inc a
	jr nz, LeaveViaExitCode
	ld a, [wC5EC]
	cp a, $fe
	jr z, LeaveNormalLevel
	inc a
	jr nz, LeaveBonusStage

; no bonus exit was taken: level cleared, or life lost
LeaveNormalLevel:
	ld a, [wStageCleared]
	and a, a
	jr z, LoseLife
	ld a, $05
	ld [$2000], a
	call SaveLevelCompletion
	ret

; store hLevelFlags in SRAM $A31C+level and take one life (not below 0)
LoseLife:
	ld bc, sLevelFlags
	ldh a, [hFFA6]
	add a, c
	ld c, a
	ld a, $0a
	ld [$0000], a
	ldh a, [hFFE9]
	ld [bc], a
	xor a, a
	ld [$0000], a
	ld hl, hFFAA
	ld a, [hl]
	and a, a
	ret z
	dec [hl]
	ret

; exit code 0-2 enters that bonus stage, 3 ends the bonus stage
LeaveViaExitCode:
	dec a
	cp a, $03
	jr c, EnterBonusStage

; on success set the bonus's bit (3/4/5) in hLevelFlags, and bit 6 when all of the level's bonuses are done
LeaveBonusStage:
	ld a, [wStageCleared]
	and a, a
	jr z, ReturnFromBonusStage
	ldh a, [hBonusIndex]
	ld b, a
	ld c, $08
	and a, a
	jr z, .l0453
	ld c, $10
	cp a, $01
	jr z, .l0453
	ld c, $20
.l0453:
	ldh a, [hFFE9]
	or a, c
	ld c, a
	ld e, $00
	ld d, $03

; count bits 3-5 of the level flags into e
CountClearedBonuses:
	bit 3, a
	jr z, .l0460
	inc e
.l0460:
	srl a
	dec d
	jr nz, CountClearedBonuses
	ldh a, [hBonusCount]
	cp a, e
	jr nz, .l046c
	set 6, c
.l046c:
	ld a, c
	ldh [hFFE9], a

; restore the banana count after a star stage, reload the parent level, start at position 2+bonus index
ReturnFromBonusStage:
	ld a, [wC5EC]
	cp a, $01
	jr nz, .l047a
	ldh a, [hSavedBananas]
	ldh [hFFAB], a
.l047a:
	ld a, [wDF00]
	push af
	ld a, $05
	ld [$2000], a
	call ClearStageRam
	ldh a, [hParentLevel]
	call LoadStage
	ldh a, [hBonusIndex]
	add a, $02
	ld b, a
	pop af
	call PlacePlayer
	ld a, $fe
	ld [wC5EC], a
	jp StartStage

; load the bonus stage level, show its instruction screen and place the player
EnterBonusStage:
	ldh [hBonusIndex], a
	ld hl, wBonusStageIds
	add a, l
	ld l, a
	ld a, [hl]
	cp a, $ff
	jr nz, .l04a9
	xor a, a
.l04a9:
	set 7, a
	ld b, a
	ld a, [wDF00]
	push af
	push bc
	ld a, $05
	ld [$2000], a
	call ClearStageRam
	ldh a, [hFFA6]
	ldh [hParentLevel], a
	pop af
	push af
	call LoadBonusRules
	ld a, $05
	ld [$2000], a
IF !_JP
	call BonusStageIntroScreen
ELIF _JP
	call CopyrightScreen
ENDC
	pop af
	call LoadStage
	call LoadMusicData
IF !_JP
	ld b, $02
	ld a, $04
	ld [$2000], a
	call SendSGBAttributes
	ld b, $03
	call SendSGBAttributes
ENDC
	ld b, $00
	pop af
	call PlacePlayer
	jp StartStage
IF _JAPANESE

; loads the full Japanese font (1f:659f proto, 1f:65b8 final), returns to bank 5 (both Japanese builds)
FarLoadKanaFont_JP:
	ld a, $1f
	ld [$2000], a
	call LoadKanaFont_JP
	jr ReturnToBank5

FarSetupLostWorldFile:
	ld a, $05
	ld [$2000], a
	call ConfirmDeleteGame
	jr ReturnToBank2
ENDC

; bank 2 scene at 02:7EE5 (saves first), returns to bank 5
FarRunEndingScene:
	ld a, $02
	ld [$2000], a
	call KRoolFarewellScene
	jr ReturnToBank5

; world map call for bank 5
FarRunWorldMap:
	ld a, $02
	ld [$2000], a
IF _ENGLISH
	call WorldMapMain
ELIF _JAPANESE
	call WorldMapMain_2
ENDC

; tail shared by the bank 5 trampolines
ReturnToBank5:
	ld a, $05
IF _JAPANESE
	jr ReturnToBank2.l050b

; one step of the character-by-character dialogue printer (1f:5600), returns to bank 2 (both Japanese builds)
FarTypeTextChar_JP:
	ld a, $1f
ENDC
	ld [$2000], a
IF _JAPANESE
	call TypeTextChar_JP
	jr ReturnToBank2

; DrawTextBlock in bank 1f; caller restores the bank (both Japanese builds)
FarDrawTextBlock_JP:
	ld a, $1f
	ld [$2000], a
	call DrawTextBlock_JP
	ret

; DrawTextBlock, returns to bank 5 (both Japanese builds)
FarDrawTextBlock_Bank5_JP:
	call FarDrawTextBlock_JP
	jr ReturnToBank5

; DrawTextBlock, returns to bank 3 (both Japanese builds)
FarDrawTextBlock_Bank3_JP:
	call FarDrawTextBlock_JP
	ld a, $03
	jr ReturnToBank2.l050b

; DrawWholeText, returns to bank 2 (both Japanese builds)
FarDrawWholeText_Bank2_JP:
	call FarDrawWholeText_JP
	jr ReturnToBank2

; DrawWholeText, returns to bank 5 (both Japanese builds)
FarDrawWholeText_Bank5_JP:
	call FarDrawWholeText_JP
	jr ReturnToBank5

; DrawWholeText in bank 1f; caller restores the bank (both Japanese builds)
FarDrawWholeText_JP:
	ld a, $1f
	ld [$2000], a
	call DrawWholeText_JP
ENDC
	ret

; 05:5D16 mini-game call for bank 2 (Bear's shack)
FarRunCardGame:
	ld a, $05
	ld [$2000], a
	call CardMatchGame

; tail shared by the bank 2 trampolines
ReturnToBank2:
	ld a, $02
.l050b:
	ld [$2000], a
	ret

; print the menu action selected by $DF64 (03:755B)
FarPrintFileMenuAction:
	ld a, $03
	ld [$2000], a
	call DrawFileSelectHeading
	jr ReturnToBank2

; print the three file slots (03:78FD)
FarPrintFileSlots:
	ld a, $03
	ld [$2000], a
	call DrawFileSelectInfo
	jr ReturnToBank2

; K.Rool's DK coin / watch message screen (03:7694)
FarRunLostWorldGate:
	ld a, $03
	ld [$2000], a
	call ShowLostWorldScreen
	jr ReturnToBank2

; extra logic pass (input, sound, player, objects) without drawing, used when the previous frame overran the VBlank transfer line
RunCatchUpFrame:
	push bc
	ldh a, [rLY]
IF !_JP
	cp a, $20
ELIF _JP
	cp a, $08
ENDC
	jr c, .l053d
	cp a, $91
	jr nc, .l053d
	ld b, $91
	call WaitForScanline
.l053d:
	ld a, [wExitCode]
	cp a, $03
	jr nz, RunCatchUpFrameNormal
	ld a, [wExitLevel]
	and a, a
	jr z, RunCatchUpFrameNormal
	ld a, [wDF13]
	cp a, $a3
	jr nz, RunCatchUpFrameNormal
	ld a, $80
	ld [wDF13], a
	ld a, $05
	ld [$2000], a
	call UpdateWaterlinePalette
	call UpdateSound
	call PlayQueuedSfx
	pop bc
	ret

; usual path of RunCatchUpFrame
RunCatchUpFrameNormal:
	ld a, $05
	ld [$2000], a
	call UpdateWaterlinePalette
	call ReadJoypad
	ld a, $05
	ld [$2000], a
IF !_JPPROTO
	call HandleControlLock
ELIF _JPPROTO
	call TickFrameCounters
ENDC
	call UpdateSound
	call PlayQueuedSfx
	call UpdatePlayer
	call UpdateObjects
	ld a, $05
	ld [$2000], a
	call TickPlatformTimer
	call UpdateGameTimer
	call HandleSquitterWebShot
	pop bc
	ret

; b = extra status bar lines: sets hHudLine = $80-b, hVramQueueLimit = $0E+b, hVramQueueMax = $17+b
SetHudHeight:
	ld a, $80
	sub a, b
	ldh [hHudLine], a
	ld a, $0e
	add a, b
	ldh [hVramQueueLimit], a
	add a, $09
	ldh [hVramQueueMax], a
	ret

; Select pressed while idle (or in state $23) and the partner is present: swap Dixie and Kiddy
CheckTagPartner:
	ld a, [wPlayerFreezeTimer]
	and a, a
	ret nz
	ld a, [wDEA2]
	bit 2, a
	ret z
	ld hl, wDF13
	ld a, [hl]
	and a, $7f
	cp a, $23
	jr z, .l05bb
	and a, a
	ret nz
.l05bb:
	ldh a, [hFFAD]
	and a, a
	ret z
	ld l, $00
	ld a, [hl]
	and a, $fe
	ret nz
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	call LoadCharacterParams
	call LoadStateTablePointers
	ld hl, hFFAC
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld hl, wDF13
	ld a, $ab
	ld [hl], a
	ld a, $0e
	ld [wSfxRequest2], a
	ld a, $01
	ld [wPartnerIconDirty], a
	ret

; switch to character a (animal barrel, toboggan); $3C frames of invincibility unless it is the toboggan
ChangeCharacter:
	ld c, a
	ld a, [$4000]
	push af
	ld a, c
	push af
	call LoadCharacterParams
	call LoadStateTablePointers
	pop af
	cp a, $07
	jr z, .l0600
	ld a, $01
	ld [wPartnerIconDirty], a
.l0600:
	ld a, [wDF00]
	cp a, $07
	jr z, .l060d
	ld hl, wDF30
	ld a, $3c
	ld [hl], a
.l060d:
	pop af
	ld [$2000], a
	ret

; count down wBlankTimer; when it reaches 0 set the normal palettes
UpdateFadeIn:
	ld hl, wBlankTimer
	ld a, [hl]
	and a, a
	ret z
	dec [hl]
	dec a
	ret nz
IF !_JP
	ldh a, [hDefaultPalette]
	ldh [hHudPalette], a
	ld a, [wLevelProperties]
	bit 7, a
	jr nz, .l062b
	ld b, $1b
	call SetBGP
.l062b:
	ld b, $6c
	call SetOBP0
	ld b, $1c
	call SetOBP1
ELIF _JP
	ld b, $91
	call WaitForScanline
	call LoadBGPalettesFromPointer
	ld a, [$4000]
	push af
	ld a, $06
	ld [$2000], a
	call LoadSpritePalettes
	pop af
	ld [$2000], a
ENDC
	ret

; blank all palettes for 5 frames
BlankPalettes:
	ld a, $05
	ld [wBlankTimer], a
IF !_JP
	ld b, $ff
	call SetBGP
	ldh [hHudPalette], a
	ld b, $ff
	call SetOBP0
	ld b, $ff
	call SetOBP1
ENDC
	ret

; play and clear the four queued sound effect requests
PlayQueuedSfx:
	ld a, [wSfxRequest1]
	and a, a
	jr z, .l065b
	ld l, a
	call PlaySfxChannel1
	xor a, a
	ld [wSfxRequest1], a
.l065b:
	ld a, [wSfxRequest2]
	and a, a
	jr z, .l0669
	ld l, a
	call PlaySfxChannel2
	xor a, a
	ld [wSfxRequest2], a
.l0669:
	ld a, [wSfxRequest3]
	and a, a
	jr z, .l0677
	ld l, a
	call PlaySfxChannel3
	xor a, a
	ld [wSfxRequest3], a
.l0677:
	ld a, [wSfxRequest4]
	and a, a
	ret z
	ld l, a
	xor a, a
	ld [wSfxRequest4], a
	jp PlaySfxChannel4

; convert $FF-terminated ASCII at de to tile numbers (base c) at hl; unmapped characters leave the tile alone
ConvertText:
	ld a, [de]
	inc de
	cp a, $ff
	ret z
	sub a, $20
	ret c
	push hl
	ld hl, TextCharMap
	add a, l
	jr nc, .l0694
	inc h
.l0694:
	ld l, a
	ld a, [hl]
	pop hl
	bit 7, a
	jr nz, ConvertTextSpecial
	add a, c
	ld [hl+], a
	jr ConvertText

; $FF = skip a tile, other values with bit 7 = write blank tile 0
ConvertTextSpecial:
	cp a, $ff
	jr nz, .l06a6
	inc hl
	jr ConvertText
.l06a6:
	xor a, a
	ld [hl+], a
	jr ConvertText

; one byte per ASCII code $20-$61: tile offset, $FF = skip, other bit 7 values ('#') = tile 0. A-Z = $00-$19, 0-9 = $1A-$23
TextCharMap:
	db $ff ; " "
	db $25 ; "!"
	db $ff ; """
	db $fe ; "#"
	db $ff ; "$"
	db $26 ; "%"
	db $ff ; "&"
	db $27 ; "'"
	db $ff ; "("
	db $ff ; ")"
	db $ff ; "*"
	db $ff ; "+"
	db $28 ; ","
	db $2a ; "-"
	db $29 ; "."
	db $24 ; "/"
	db $1a ; "0"
	db $1b ; "1"
	db $1c ; "2"
	db $1d ; "3"
	db $1e ; "4"
	db $1f ; "5"
	db $20 ; "6"
	db $21 ; "7"
	db $22 ; "8"
	db $23 ; "9"
	db $2b ; ":"
	db $2c ; ";"
	db $ff ; "<"
	db $ff ; "="
	db $ff ; ">"
	db $2d ; "?"
	db $2e ; "@"
	db $00 ; "A"
	db $01 ; "B"
	db $02 ; "C"
	db $03 ; "D"
	db $04 ; "E"
	db $05 ; "F"
	db $06 ; "G"
	db $07 ; "H"
	db $08 ; "I"
	db $09 ; "J"
	db $0a ; "K"
	db $0b ; "L"
	db $0c ; "M"
	db $0d ; "N"
	db $0e ; "O"
	db $0f ; "P"
	db $10 ; "Q"
	db $11 ; "R"
	db $12 ; "S"
	db $13 ; "T"
	db $14 ; "U"
	db $15 ; "V"
	db $16 ; "W"
	db $17 ; "X"
	db $18 ; "Y"
	db $19 ; "Z"
	db $ff ; "["
	db $ff ; "\"
	db $32 ; "]"
	db $ff ; "^"
	db $2f ; "_"
	db $ff ; "`"
	db $30 ; "a"

; full player step: carried object, object collision, state machine, movement; skipped while wPlayerFreezeTimer runs
UpdatePlayer:
	ld hl, wPlayerFreezeTimer
	ld a, [hl]
	and a, a
	jr z, .l06f5
	dec [hl]
	ret
.l06f5:
	call CheckCarriedObjectGone
	call CheckPlayerObjectCollision
	call CheckObjectObjectCollision
	ld a, $05
	ld [$2000], a
	call UpdateRopeSpeed
	xor a, a
	ld [wC5C2], a
	ld [wCardGameWon], a
	ld [wParticleRise], a
	ld a, $05
	ld [$2000], a
	call CheckPlayerInWater
	call UpdatePlayerState
	ret

; make facing-relative input, run the state handler, animation, acceleration and tile movement
UpdatePlayerState:
	ld a, $02
	ld [$2000], a
	ld a, [wBlankTimer]
	and a, a
	jr z, .l072b
	xor a, a
	ld [wDEA1], a
.l072b:
	ld a, [wDEA1]
	ld b, a
	ld a, [wDEA2]
	ld c, a
	ld hl, wPlayerFacing
	bit 0, [hl]
	jr z, RunPlayerStateHandler
	ld a, b
	and a, $cf
	bit 4, b
	jr z, .l0743
	set 5, a
.l0743:
	bit 5, b
	jr z, .l0749
	set 4, a
.l0749:
	ld b, a
	ld a, c
	and a, $cf
	bit 4, c
	jr z, .l0753
	set 5, a
.l0753:
	bit 5, c
	jr z, .l0759
	set 4, a
.l0759:
	ld c, a

; jump through the character's handler table with the state number
RunPlayerStateHandler:
	ld a, b
	ld [wForwardInput], a
	ld a, c
	ld [wForwardInputPressed], a
	ld l, $13
	ld a, [hl]
	and a, $7f
	add a, a
	ld c, a
	ld b, $00
	ld hl, AfterPlayerStateHandler
	push hl
	ld hl, wStateHandlerTable
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl

; return point of all state handlers: clear per-state flags
AfterPlayerStateHandler:
	ld l, $1a
	res 0, [hl]
	ld l, $13
	ld a, [hl]
	and a, $7f
	jr z, .l078d
	cp a, $1a
	jr z, .l078d
	ld l, $1a
	res 1, [hl]
.l078d:
	ld l, $29
	cp a, $04
	jr z, .l0795
	res 1, [hl]
.l0795:
	cp a, $01
	jr z, StartPlayerStateAnim
	res 3, [hl]

; state bit 7 set: clear it and load the new state's animation script
StartPlayerStateAnim:
	ld de, wDF13
	ld a, [de]
	bit 7, a
	jr z, RunPlayerAnimAndPhysics
	and a, $7f
	ld [de], a
	add a, a
	ld c, a
	ld b, $00
	ld hl, wStateAnimTable
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	xor a, a
	ld e, $1c
	ld [de], a
	ld a, [hl+]
	ld l, [hl]
	ld e, $16
	ld [de], a
	inc e
	ld a, l
	ld [de], a
	inc e
	xor a, a
	ld [de], a

; landing trigger, animation step, damage/contact handling, then velocity
RunPlayerAnimAndPhysics:
	ld a, $05
	ld [$2000], a
	call RunQueuedPlayerState
	ld a, $02
	ld [$2000], a
	call UpdatePlayerAnim
	ld a, $05
	ld [$2000], a
	call HandlePlayerCollision
	ld hl, wUnusedPlayerCounter
	inc [hl]
	ld a, $02
	ld [$2000], a
	ld hl, wDF13
	ld a, [hl]
	and a, $7f
	cp a, $17
	jr nz, UpdatePlayerXVelocity
	ld l, $1b
	ld a, $0a
	ld [hl], a
	ret

; accelerate toward the target X velocity; slope push and, on a rope, the speed of the moving rope are added to the target
UpdatePlayerXVelocity:
	ld l, $12
	ld c, [hl]
	ld l, $1e
	ld d, [hl]
	ld l, $1a
	bit 1, [hl]
	jr z, .l07ff
	ld d, $00
.l07ff:
	ld l, $1a
	bit 1, [hl]
	jr nz, .l0811
	ld l, $12
	ld a, [hl]
	and a, $0c
	jr z, .l0811
	ld a, [wRopeSpeed]
	add a, d
	ld d, a
.l0811:
	ld l, $00
	ld a, [hl]
	cp a, $07
	jr nz, .l0824
	ld b, $35
	ld l, $0e
	bit 7, [hl]
	jr z, ApplyPlayerXAccel
	ld b, $03
	jr ApplyPlayerXAccel
.l0824:
	ld l, $15
	bit 1, [hl]
	jr nz, .l0830
	bit 0, [hl]
	ld l, $2d
	jr nz, .l0832
.l0830:
	ld l, $2e
.l0832:
	ld b, [hl]
	ld l, $2a
	ld a, [hl]
	and a, a
	jr z, ApplyPlayerXAccel
	ld b, $05

; b = acceleration byte: high nibble frame mask, low nibble shift
ApplyPlayerXAccel:
	ld a, b
	ld [wTemp], a
	swap a
	and a, $0f
	ld b, a
	ld a, [wDE9E]
	and a, b
	jr z, .l0851
	ld l, $10
	ld b, $00
	ld a, [hl-]
	jr UpdatePlayerYVelocity
.l0851:
	ld l, $10
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	add a, d
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l0862
	sub a, b
	jr .l0875
.l0862:
	sub a, b
	bit 7, b
	jr nz, .l086f
	bit 7, a
	jr nz, .l0875
	ld a, $80
	jr .l0875
.l086f:
	bit 7, a
	jr z, .l0875
	ld a, $7f
.l0875:
	and a, a
	jr z, UpdatePlayerYVelocity
	ld e, a
	ld a, [wTemp]
	and a, $0f
	jr z, .l0885
.l0880:
	sra e
	dec a
	jr nz, .l0880
.l0885:
	ld a, e
	and a, a
	jr nz, UpdatePlayerYVelocity
	ld a, $01

; store X velocity, then apply gravity unless A is still held within wJumpHoldTimer
UpdatePlayerYVelocity:
	add a, b
	ld d, a
	inc l
	ld [hl+], a
	ld l, $27
	ld a, [hl]
	and a, a
	jr z, ApplyPlayerGravity
	dec a
	ld [hl], a
	and a, a
	jr z, ApplyPlayerGravity
	ld l, $00
	ld a, [hl]
	cp a, $06
	jr nz, .l08aa
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $03
	jr z, .l08b1
.l08aa:
	ld a, [wForwardInput]
	bit 0, a
	jr z, ApplyPlayerGravity
.l08b1:
	ld l, $11
	ld a, [hl-]
	ld e, a
	jr MovePlayer

; accelerate toward target Y velocity (+$46 with gravity on), at most +4 / -3 per frame
ApplyPlayerGravity:
	ld l, $11
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	bit 1, c
	jr z, .l08c3
	add a, $46
.l08c3:
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l08cd
	sub a, b
	jr .l08e0
.l08cd:
	sub a, b
	bit 7, b
	jr nz, .l08da
	bit 7, a
	jr nz, .l08e0
	ld a, $80
	jr .l08e0
.l08da:
	bit 7, a
	jr z, .l08e0
	ld a, $7f
.l08e0:
	and a, a
	jr z, .l08f5
	bit 7, a
	jr nz, .l08ef
	cp a, $05
	jr c, .l08f5
	ld a, $04
	jr .l08f5
.l08ef:
	cp a, $fd
	jr nc, .l08f5
	ld a, $fd
.l08f5:
	add a, b
	ld e, a
	cp a, b
	inc l
	ld [hl-], a

; split velocity into 1/16 pixel remainder and whole pixels, then move free, on a rope or along a horizontal rope
MovePlayer:
	ld l, $0c
	ld a, [hl]
	add a, d
	ld d, a
	and a, $0f
	ld [hl+], a
	sra d
	sra d
	sra d
	sra d
	ld a, [hl]
	add a, e
	ld e, a
	and a, $0f
	ld [hl], a
	sra e
	sra e
	sra e
	sra e
	ld l, $12
	ld a, [hl]
	ld [wCollisionFlags], a
	ld l, $1a
	bit 3, a
	jp nz, MovePlayerOnHorizontalRope
	bit 2, a
	jp nz, MovePlayerOnVerticalRope
	ld l, $05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call MovePlayerWithCollision
	ld hl, wDF00
	ld a, [wCollisionFlags]
	bit 1, a
	jr z, StorePlayerPosition
	ld l, $13
	ld a, [hl]
	cp a, $23
	jr nc, .l0953
	cp a, $1b
	jr z, .l0953
	cp a, $05
	jr nc, StorePlayerPosition
	cp a, $04
	jr z, HandlePlayerTileContact
.l0953:
	ld l, $10
	ld a, [hl]
	and a, $80
	rlca
	ld l, $09
	add a, [hl]
	jr z, SetWallRunFlag
	cp a, $02
	jr z, SetWallRunFlag
	xor a, a
	ld l, $10
	ld [hl], a
	jr HandlePlayerTileContact

; velocity and facing agree: set bit 1 of wPlayerFlags instead of zeroing velocity
SetWallRunFlag:
	ld l, $1a
	set 1, [hl]
	jr HandlePlayerTileContact

; write back bc/de as player position
StorePlayerPosition:
	ld l, $05
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a

; store collision result and slope type, then react to it
HandlePlayerTileContact:
	ld l, $15
	ld a, [wCollisionFlags]
	ld d, a
	ld [hl-], a
	ld a, [wLevelProperties]
	and a, $01
	ld bc, SlopePushTable
	and a, a
	jr z, .l098d
	ld bc, SlopePushTableIce
.l098d:
	ld a, [wSlopeType]
	ld [hl], a
	ld e, a
	and a, $0f
	add a, c
	ld c, a
	ld a, $00
	adc a, b
	ld b, a
	ld a, [bc]
	ld [hl], a
	bit 0, d
	jr z, .l09a6
	ld l, $1f
	ld [hl], e
	ld l, $1e
	ld [hl], a
.l09a6:
	ld l, $14
	ld [hl], e
	ld a, [wFloorDistance]
	bit 7, a
	jr z, .l09b1
	xor a, a
.l09b1:
	ld l, $1b
	ld [hl], a
	cp a, $0a
	jr c, .l09bc
	ld l, $1e
	xor a, a
	ld [hl], a
.l09bc:
	ld l, $00
	ld a, [hl]
	cp a, $03
	jr z, .l09cb
	cp a, $04
	jr z, .l09cb
	cp a, $07
	jr nz, PlayerTileReactions
.l09cb:
	ld l, $1e
	xor a, a
	ld [hl], a
	jp MovePlayerDone

; state $23 and above get no slope or rope reactions
PlayerTileReactions:
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $23
	jr c, .l09ea
	ld l, $15
	bit 1, [hl]
	jr z, .l09e3
	ld l, $10
.l09e3:
	ld l, $1e
	xor a, a
	ld [hl], a
	jp MovePlayerDone
.l09ea:
	ld l, $00
	ld a, [hl]
	and a, $fe
	jr nz, CheckUpdraft
	ld b, $80
	ld l, $13
	ld a, [hl]
	and a, $7f
	ld c, a
	cp a, $02
	jr c, CheckUpdraft
	cp a, $0a
	jr c, CheckStickySurface
	cp a, $15
	jr z, CheckStickySurface
	cp a, $18
	jr z, CheckStickySurface
	cp a, $1b
	jr z, .l0a15
	cp a, $22
	jr z, .l0a15
	cp a, $1c
	jr nz, CheckUpdraft
.l0a15:
	ld b, $9a

; sticky tile: landing stops the Kong; touching a wall clings to it (state $2C)
CheckStickySurface:
	ld l, $15
	bit 4, [hl]
	jr z, CheckUpdraft
	bit 1, [hl]
	ld l, $13
	jr nz, .l0a36
	ld l, $11
	bit 7, [hl]
	jr nz, CheckUpdraft
	ld l, $13
	ld [hl], b
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $10
	ld [hl], a
	jp MovePlayerDone
.l0a36:
	ld a, $ac
	ld [hl], a
	ld l, $10
	ld a, [hl]
	and a, $80
	rlca
	ld l, $09
	ld [hl], a
	jp MovePlayerDone

; unused: would enter the floating state $2D when wParticleType has bit 7 set and wParticleRise is nonzero; no level does
CheckUpdraft:
	ld a, [wParticleType]
	inc a
	jr z, CheckSteepSlope
	dec a
	bit 7, a
	jr z, CheckSteepSlope
	ld a, [wParticleRise]
	and a, a
	jr z, CheckSteepSlope
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $14
	jp nc, MovePlayerDone
	ld a, $ad
	ld [hl], a
	jp MovePlayerDone

; start sliding (state 8) on slope types with bit 2 set
CheckSteepSlope:
	ld l, $14
	ld b, [hl]
	ld l, $0e
	ld a, [hl]
	swap a
	xor a, b
	ld b, a
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $15
	jr z, .l0a8d
	cp a, $16
	jr z, .l0a8d
	cp a, $18
	jr z, .l0a8d
	bit 3, b
	jr z, .l0a89
	cp a, $05
	jr c, CheckSteepSlopeCarrying
.l0a89:
	cp a, $0a
	jr nc, CheckSteepSlopeCarrying
.l0a8d:
	ld l, $15
	bit 0, [hl]
	jr z, CheckRopes
	ld l, $14
	ld e, [hl]
	ld l, $11
	bit 7, [hl]
	jr nz, CheckRopes
	bit 2, e
	jr z, CheckRopes
	ld l, $13
	ld a, [hl]
	cp a, $08
	jr z, CheckRopes
	ld a, $88
	ld [hl], a
	ld a, e
	cpl
	swap a
	rlca
	and a, $01
	ld l, $09
	ld b, [hl]
	ld [hl], a
	cp a, b
	jr z, .l0abc
	ld l, $29
	res 4, [hl]
.l0abc:
	ld l, $10
	xor a, a
	ld [hl], a
	jr CheckRopes

; same for the carrying states: state $21
CheckSteepSlopeCarrying:
	cp a, $1d
	jr z, .l0ace
	cp a, $1c
	jr z, .l0ace
	cp a, $22
	jr nz, CheckRopes
.l0ace:
	ld l, $15
	bit 0, [hl]
	jr z, CheckRopes
	ld l, $14
	ld e, [hl]
	ld l, $11
	bit 7, [hl]
	jr nz, CheckRopes
	bit 2, e
	jr z, CheckRopes
	ld l, $13
	ld a, $a1
	ld [hl], a
	ld a, e
	cpl
	swap a
	rlca
	and a, $01
	ld l, $09
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a

; Dixie/Kiddy only: grab ropes when not carrying
CheckRopes:
	ld l, $00
	ld a, [hl]
	and a, $fe
	jp nz, MovePlayerDone
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $14
	jp z, MovePlayerDone
	cp a, $19
	jp nc, MovePlayerDone
	ld l, $12
	bit 2, [hl]
	jp nz, MovePlayerDone
	ld l, $15
	bit 6, [hl]
	jr z, CheckVerticalRope
	ld a, [wForwardInput]
	bit 7, a
	jr z, CheckVerticalRope
	ld l, $06
	ld a, [hl]
	sub a, $07
	and a, $0f
	cp a, $09
	jr nc, CheckHorizontalRope
	ld a, [hl]
	and a, $f0
	or a, $0b
	ld [hl], a
	ld l, $12
	set 2, [hl]
	ld a, $91
	ld l, $13
	ld [hl], a
	ld a, $01
	ld [wClimbingOntoRope], a
	jp MovePlayerDone

; centre on the rope and start climbing (state $0A)
CheckVerticalRope:
	ld l, $15
	bit 3, [hl]
	jr z, CheckHorizontalRope
	ldh a, [hFFA6]
	cp a, $0f
	jr c, SnapToRopeCentre
	cp a, $15
	jr nc, SnapToRopeCentre
	ld l, $06
	ld a, [hl]
	sub a, $00
	and a, $0f
	cp a, $10
	jr nc, CheckHorizontalRope
	ld a, [hl]
	and a, $f0
	or a, $03
	ld [hl], a
	jr StartClimbing

; rope at X offset $0B of the 16 pixel cell
SnapToRopeCentre:
	ld l, $06
	ld a, [hl]
	sub a, $07
	and a, $0f
	cp a, $09
	jr nc, CheckHorizontalRope
	ld a, [hl]
	and a, $f0
	or a, $0b
	ld [hl], a

; set the rope flag, zero velocities, state $0A
StartClimbing:
	ld l, $12
	set 2, [hl]
	xor a, a
	ld l, $0e
	ld [hl], a
	ld l, $10
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld a, $ba
	ld l, $0f
	ld [hl], a
	ld a, $8a
	ld l, $13
	ld [hl], a
	ld a, $1e
	ld l, $1b
	ld [hl], a
	jr MovePlayerDone

; hang from a horizontal rope when not rising and within 6 pixels (state $0F)
CheckHorizontalRope:
	ld l, $15
	bit 2, [hl]
	jr z, MovePlayerDone
	bit 3, [hl]
	jr nz, MovePlayerDone
	ld a, [wTileAttrCentre]
	bit 4, a
	jr nz, MovePlayerDone
	ld l, $11
	bit 7, [hl]
	jr nz, MovePlayerDone
	ld l, $08
	ld a, [hl]
	and a, $1f
	cp a, $1a
	jr c, MovePlayerDone
	ld a, [hl]
	and a, $e0
	or a, $1f
	ld [hl], a
	ld l, $12
	set 2, [hl]
	set 3, [hl]
	xor a, a
	ld l, $0e
	ld [hl], a
	ld l, $10
	ld l, $11
	ld [hl], a
	ld a, $ba
	ld l, $0f
	ld [hl], a
	ld a, $8f
	ld l, $13
	ld [hl], a
	ld a, $1e
	ld l, $1b
	ld [hl], a

; common return
MovePlayerDone:
	ret

; signed velocity per slope type (0-15)
SlopePushTable:
	db $00, $00, $00, $00, $f4, $dd, $dd, $00, $00, $00, $00, $00, $0c, $23, $23, $00

; signed velocity per slope type (0-15), slippery levels
SlopePushTableIce:
	db $00, $fe, $fc, $fa, $f8, $e2, $e2, $00, $00, $02, $04, $06, $08, $1e, $1e, $00

; target X velocity = a in the facing direction
SetPlayerForwardSpeed:
	ld l, $09
	ld b, [hl]
	ld l, $0e
	bit 0, b
	jr z, .l0c04
	dec a
	cpl
.l0c04:
	ld [hl], a
	ret

; climb: move Y, leave at the top or bottom, or switch to a horizontal rope or a neighbouring rope
MovePlayerOnVerticalRope:
	ld a, [wClimbingOntoRope]
	and a, a
	jr z, .l0c13
	xor a, a
	ld [wClimbingOntoRope], a
	ld l, $11
	ld [hl], a
.l0c13:
	ld a, $01
	ldh [hOnRopeOrPlatform], a
	ld l, $07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $00
	bit 7, e
	jr z, .l0c23
	dec d
.l0c23:
	add hl, de
	ld d, h
	ld e, l
	ld hl, wDF05
	ld b, [hl]
	inc l
	ld c, [hl]
	call GetSurroundingAttributes
	ld hl, wPlayerContact
	ld [hl], a
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $11
	jr nz, CheckRopeTop
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	ld l, $15
	bit 4, [hl]
	ret z
	ld a, $8a
	ld l, $13
	ld [hl], a
	ret

; tile attribute bit 7: hop off the top of the rope (state 5)
CheckRopeTop:
	ld l, $15
	ld a, [hl]
	bit 7, a
	jr z, CheckStillOnRope
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	ld a, $af
	ld l, $0f
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld l, $12
	res 2, [hl]
	ld a, $85
	ld l, $13
	ld [hl], a
	ret

; tile attribute bit 4 missing while moving down: fall (state 6)
CheckStillOnRope:
	bit 4, a
	jr z, .l0c75
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	jr CheckRopeSideways
.l0c75:
	ld l, $11
	bit 7, [hl]
	jr nz, CheckRopeSideways
	ld l, $07
	ld [hl], d
	inc l
	ld [hl], e
	ld l, $12
	res 2, [hl]
	ld l, $13
	ld a, $86
	ld [hl], a
	xor a, a
	ld l, $15
	ld [hl], a
	jp ClimbingDone

; holding away from the facing direction: transfer to a horizontal rope
CheckRopeSideways:
	ld a, [wForwardInput]
	bit 5, a
	jr z, CheckNeighbourRope
	ld a, [wTileAttrAboveLeft]
	ld l, $09
	bit 0, [hl]
	jr z, .l0ca3
	ld a, [wTileAttrAboveRight]
.l0ca3:
	bit 3, a
	jr z, CheckNeighbourRope
	ld a, [wTileAttrAbove]
	bit 3, a
	jr nz, .l0cb0
	jr CheckNeighbourRope
.l0cb0:
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $0d
	jr z, CheckNeighbourRope
	ld l, $07
	ld b, [hl]
	inc l
	ld c, [hl]
	dec bc
	dec bc
	dec bc
	dec bc
	ld a, c
	and a, $1f
	cp a, $1c
	jr c, CheckNeighbourRope
	ld a, c
	and a, $e0
	or a, $1f
	ld [hl], a
	dec l
	ld [hl], b
	ld l, $12
	set 3, [hl]
	ld a, $8f
	ld l, $13
	ld [hl], a
	call TurnAroundRope
	jr ClimbingDone

; holding away with a vertical rope in the next column: jump over to it (state $0E)
CheckNeighbourRope:
	ld a, [wTileAttrLeft]
	ld b, a
	ld a, [wTileAttrRight]
	ld c, a
	ld l, $09
	bit 0, [hl]
	jr z, .l0cee
	ld b, c
.l0cee:
	bit 4, b
	jr z, ClimbingDone
	ld a, [wForwardInput]
	bit 5, a
	jr z, ClimbingDone
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $0d
	jr z, ClimbingDone
	call TurnAroundRope
	xor a, a
	ld l, $0f
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld l, $12
	res 2, [hl]
	ld a, $8e
	ld l, $13
	ld [hl], a

; reset floor distance to $1E while on a rope
ClimbingDone:
	ld l, $1b
	ld a, $1e
	ld [hl], a
	ret

; flip facing and move the player to the other side of the 16 pixel column
TurnAroundRope:
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	bit 0, a
	ld l, $06
	ld a, [hl]
	jr nz, .l0d36
	and a, $f0
	add a, $11
	jr nc, .l0d34
	ld l, $05
	inc [hl]
	ld l, $06
.l0d34:
	ld [hl], a
	ret
.l0d36:
	and a, $f0
	add a, $ff
	jr c, .l0d41
	ld l, $05
	dec [hl]
	ld l, $06
.l0d41:
	ld [hl], a
	ret

; move X while tile attribute bit 3 continues; switch to a vertical rope when one is reached
MovePlayerOnHorizontalRope:
	ld l, $05
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld e, d
	ld d, $00
	bit 7, e
	jr z, .l0d50
	dec d
.l0d50:
	add hl, de
	ld b, h
	ld c, l
	push bc
	ld hl, wDF07
	ld d, [hl]
	inc l
	ld e, [hl]
	call GetSurroundingAttributes
	pop de
	ld hl, wDF00
	bit 3, a
	jr z, .l0d6c
	ld l, $05
	ld [hl], d
	inc l
	ld [hl], e
	jr .l0d6e
.l0d6c:
	jr HangingDone
.l0d6e:
	ld a, [wTileAttrBelow]
	bit 4, a
	jr z, HangingDone
	ld l, $06
	ld a, [hl]
	sub a, $07
	and a, $0f
	cp a, $09
	jr nc, HangingDone
	ld a, [hl]
	and a, $f0
	or a, $0b
	ld [hl], a
	ld l, $07
	ld b, [hl]
	inc l
	ld c, [hl]
	inc bc
	ld [hl], c
	dec l
	ld [hl], b
	ld l, $12
	res 3, [hl]
	ld a, $8a
	ld l, $13
	ld [hl], a

; reset floor distance to $1E
HangingDone:
	ld l, $1b
	ld a, $1e
	ld [hl], a
	ret

; queue the tiles of a new animation frame, then draw the player and check for falling out of the level
DrawPlayer:
	ld h, $df
	ld a, [wGfxPhase]
	and a, a
	jr nz, DrawPlayerSprite
	ld l, $0a
	ld a, [hl]
	bit 7, a
	jr nz, DrawPlayerSprite
	ld e, a
	or a, $80
	ld [hl+], a
	ld d, [hl]
	call GetSpriteFrameTable
	push hl
	push de
	push af
	ld d, $00
	ld a, e
	add a, a
	add a, e
	ld e, a
	add hl, de
	ld a, [hl+]
	add a, a
	ld e, a
	ld a, [hl+]
	ld c, [hl]
	ld b, $00
	rra
	rr b
	rra
	rr b
	rra
	rr b
	ld d, a
	swap c
	ld a, c
	rlca
	and a, $1f
	or a, b
	ld h, a
	ld a, c
	rlca
	and a, $e0
	ld l, a
	ld bc, $8000
	call QueueTileTransfer
	pop af
	pop de
	pop hl
	ld bc, wPlayerFrameBank
	push af
	ld a, d
	ld [bc], a
	inc c
	pop af
	sub a, e
	ld c, a
	add a, a
	add a, c
	ld c, a
	ld d, e
	ld e, $00
	ld a, d
	and a, a
	jr z, .l0e02
.l0dfa:
	ld a, [hl+]
	add a, e
	ld e, a
	inc hl
	inc hl
	dec d
	jr nz, .l0dfa
.l0e02:
	ld a, [hl]
	sla e
	rl d
	add hl, de
	ld b, $00
	add hl, bc
	ld bc, wPlayerFramePtr
	ld d, a
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	inc c
	ld a, d
	ld [bc], a

; skip while hidden, blink while invincible, convert to screen position and draw
DrawPlayerSprite:
	ld hl, wPlayerFreezeTimer
	ld a, [hl]
	and a, a
	ret nz
	ld hl, wPlayerFlags
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $2b
IF !_JP
	jr z, .l0e46
ELIF _JP
	jr z, .l0e28_jp
ENDC
	ld l, $30
	ld a, [hl]
	and a, a
IF !_JP
	jr z, .l0e46
ELIF _JP
	jr z, .l0e28_jp
ENDC
	ld a, [wDE9E]
	bit 0, a
	jr z, .l0e3a
	dec [hl]
.l0e3a:
	ld b, a
	ld a, [hl]
	cp a, $05
IF !_JP
	jr c, .l0e46
ELIF _JP
	jr c, .l0e28_jp
ENDC
	ld a, b
	and a, $07
	cp a, $02
	ret c
IF !_JP
.l0e46:
	xor a, a
	ld [wSpriteAttributes], a
ELIF _JP
.l0e28_jp:
	ld l, $0b
	ld c, [hl]
	call SetSpritePaletteById
	ld h, $df
ENDC
	ld l, $01
	ld a, [hl+]
	ld [$2000], a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	push af
	ld d, $00
	ld l, $09
	ld e, [hl]
	push de
	push bc
	dec l
	ld a, [hl-]
	ld e, a
	ld a, [hl-]
	ld d, a
	ld a, [hl-]
	ld c, a
	ld b, [hl]
	ld a, [wFlatFloorMode]
	and a, a
	jr nz, .l0e77
	ld a, [wLevelBottom]
	cp a, d
	jr nz, .l0e77
	ld a, [wLevelBottomLo]
	cp a, e
	jr c, PlayerFellOut
.l0e77:
	ld hl, wScreenOffsetY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	and a, a
	jr z, .l0e87
	ld a, l
	cp a, $20
	jr nc, .l0ea0
.l0e87:
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, h
	and a, a
	jr nz, PlayerOffScreen
	ld a, l
	sub a, $28
	ld d, a
	pop bc
	pop hl
	pop af
	jp DrawMetasprite
.l0ea0:
	bit 7, h
	jr nz, PlayerOffScreen

; below the level: death music and exit timer (or failed bonus stage)
PlayerFellOut:
	ld a, [wLevelEndTimer]
	and a, a
	jr nz, PlayerOffScreen.l0ef4
	ld a, $01
	ld [wPlayerLeaving], a
	ld a, [wC5EC]
	cp a, $03
	jr nc, PlayerFellOutNormal
	ld a, $09
	call PlayMusic
	ld a, [wCharacterBeforeBonus]
	cp a, $02
	jr nc, .l0ecc
IF !_PROTO
	ld b, a
	ld hl, wDF00
	ld a, [hl]
	cp a, $02
	jr c, .l0ecc
	ld [hl], b
ELIF _PROTO
	ld [wDF00], a
ENDC
.l0ecc:
	ld a, $2f
	ld [wLevelEndTimer], a
	jr PlayerOffScreen.l0ef4

; normal level: start the death timer
PlayerFellOutNormal:
	ld a, $19
	call PlayMusic
	xor a, a
	ld [wPlayerGroundAccel], a
	ld a, $34
	ld [wLevelEndTimer], a
	jr PlayerOffScreen.l0ef4

; off screen after dying: leave the level at once
PlayerOffScreen:
	ld a, [wPlayerLeaving]
	and a, a
	jr z, .l0ef4
	ld a, [wStageCleared]
	and a, a
	jr nz, .l0ef4
	ld a, $01
	ld [wExitLevel], a
.l0ef4:
	pop bc
	pop hl
	pop af
	ret

; test the player's hitbox against 4 of the 8 objects, alternating each frame
CheckPlayerObjectCollision:
	ld a, [wDE9E]
	and a, $01
	add a, a
	ld [wTemp], a
	ld hl, wContactTimer
	ld a, [hl]
	and a, a
	jr z, CheckPlayerObjectCollisionActive
	dec [hl]
	ret

; contact timer expired: skip hidden, defeated and barrel states, fetch the hitbox
CheckPlayerObjectCollisionActive:
	ld l, $1a
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $14
	ret z
	cp a, $17
	ret z
	cp a, $1e
	jr nz, .l0f22
	ldh a, [hFFDF]
	and a, a
	ret nz
.l0f22:
	ld l, $09
	ld d, [hl]
	ld l, $0b
	ld a, [hl]
	ld b, $00
	add a, a
	ld c, a
	jr nc, .l0f2f
	inc b
.l0f2f:
	ld hl, SpriteHitboxes
	ld a, $1f
	ld [$2000], a
	add hl, bc
	ld a, [hl+]
	bit 0, d
	jr z, .l0f3f
	swap a
.l0f3f:
	ld de, wPlayerBox
	ld b, a
	and a, $0f
	add a, a
	inc a
	ld [de], a
	inc de
	ld a, b
	swap a
	and a, $0f
	add a, a
	cpl
	ld [de], a
	inc de
	ld a, [hl+]
	ld b, a
	and a, $0f
	add a, a
	inc a
	ld [de], a
	inc de
	ld a, b
	swap a
	and a, $0f
	add a, a
	cpl
	ld [de], a
	ld a, [wTemp]
	add a, a
	add a, a
	ld e, a
	ld d, $00
	ld hl, hObjectDistances
	add hl, de
	ld b, h
	ld c, l
	swap a
	and a, $f0
	ld d, $c1
	ld e, a
	xor a, a
	ld [wTemp], a
	ld l, $04

; next object slot
PlayerObjectCollisionLoop:
	push de
	push bc
	push hl
	call CollidePlayerWithObject
	pop hl
	pop bc
	pop de
	inc c
	inc c
	ld a, e
	add a, $20
	ld e, a
	dec l
	jr nz, PlayerObjectCollisionLoop
	ret

; one object slot (de) against the player; bc = its distance entry
CollidePlayerWithObject:
	ld a, [de]
	inc a
	jr nz, .l0f95
	ret
.l0f95:
	ld a, e
	add a, $16
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	cp a, $09
	ret z
	cp a, $0f
	jr nz, .l0fad
	ld l, a
	ld a, [wPlayerPhysics]
	bit 4, a
	ld a, l
	ret z
.l0fad:
	cp a, $0d
	ret z
	ld l, a
	ld a, e
	add a, $01
	ld e, a
	ld a, [de]
	bit 4, a
	jr z, CollidePlayerWithObjectBox
	ret

; read half distances; type $0D uses a fixed box, category 8 is a platform
CollidePlayerWithObjectBox:
	ld a, [bc]
	ld l, a
	inc bc
	ld a, [bc]
	ld c, a
	ld b, l
	ld a, e
	add a, $07
	ld e, a
	ld a, [de]
	cp a, $0d
	jr nz, CheckPlatformContact
	ld a, b
	add a, $07
	cp a, $0f
	ld a, $00
	ret nc
	ld a, c
	add a, $0a
	cp a, $0c
	ld a, $00
	ret nc
	jr CollideHitboxes

; stand on platform objects: sets wPlatformSlot and a 4 frame wPlatformTimer
CheckPlatformContact:
	ld a, e
	add a, $f8
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	cp a, $08
	jr nz, CollideHitboxes
	ld a, e
	and a, $e0
	ld e, a
	ld a, [wOnPlatform]
	and a, a
	jr z, .l0ff9
	ld a, [wPlatformSlot]
	cp a, e
	jr nz, .l102c
.l0ff9:
	ld a, e
	add a, $17
	ld e, a
	ld a, [de]
	res 0, a
	ld [de], a
	ld a, [de]
	bit 5, a
	jr nz, .l102c
	ld a, b
	add a, $07
	cp a, $0f
	jr nc, .l102c
	ld a, c
	add a, $05
	cp a, $0a
	jr nc, .l102c
	ld a, [wDF11]
	bit 7, a
	jr nz, .l102c
	ld a, [de]
	set 0, a
	ld [de], a
	ld a, $04
	ld [wPlatformTimer], a
	ldh [hOnRopeOrPlatform], a
	ld a, e
	and a, $e0
	ld [wPlatformSlot], a
.l102c:
	xor a, a
	ret

; general box test with SpriteHitboxes
CollideHitboxes:
	ld hl, SpriteHitboxes
	ld a, e
	and a, $e0
	add a, $0f
	ld e, a
	ld a, [de]
	push de
	ld d, $00
	add a, a
	ld e, a
	jr nc, .l1040
	inc d
.l1040:
	add hl, de
	pop de
	push de
	ld a, e
	add a, $fe
	ld e, a
	ld a, [de]
	bit 0, a
	ld a, [hl+]
	jr z, .l104f
	swap a
.l104f:
	push hl
	ld d, a
	bit 7, b
	jr nz, .l106d
	ld a, [wPlayerBox]
	ld h, a
	cp a, b
	jr nc, CollideHitboxesY
	ld a, d
	swap a
	and a, $0f
	add a, a
	cpl
	add a, b
	jr nc, CollideHitboxesY
	cp a, h
	jr c, CollideHitboxesY
	pop hl
	pop de
	xor a, a
	ret
.l106d:
	ld a, [wDECD]
	ld h, a
	cp a, b
	jr c, CollideHitboxesY
	ld a, d
	and a, $0f
	add a, a
	inc a
	add a, b
	jr c, CollideHitboxesY
	cp a, h
	jr nc, CollideHitboxesY
	pop hl
	pop de
	xor a, a
	ret

; vertical half of the box test
CollideHitboxesY:
	pop hl
	ld a, [hl+]
	ld d, a
	bit 7, c
	jr nz, .l10a1
	ld a, [wDECE]
	ld h, a
	cp a, c
	jr nc, PlayerTouchedObject
	ld a, d
	swap a
	and a, $0f
	add a, a
	cpl
	add a, c
	jr nc, PlayerTouchedObject
	cp a, h
	jr c, PlayerTouchedObject
	pop de
	xor a, a
	ret
.l10a1:
	ld a, [wDECF]
	ld h, a
	cp a, c
	jr c, PlayerTouchedObject
	ld a, d
	and a, $0f
	add a, a
	inc a
	add a, c
	jr c, PlayerTouchedObject
	cp a, h
	jr nc, PlayerTouchedObject
	pop de
	xor a, a
	ret

; record contact flags in the object and its category/distance in the player struct
PlayerTouchedObject:
	pop de
	push bc
	ld hl, wDF13
	ld a, [hl]
	ld l, $12
	and a, $7f
	cp a, $09
	jr nz, .l10cf
	ld a, c
	bit 7, a
	jr z, .l10cf
	add a, $05
	jr c, .l10cf
	res 4, [hl]
.l10cf:
	ld a, e
	and a, $e0
	add a, $17
	ld e, a
	ld a, [de]
	ld b, a
	and a, $f0
	ld c, a
	ld a, [hl]
	swap a
	add a, a
	and a, $0f
	or a, c
	or a, $01
	ld [de], a
	dec e
	ld a, [de]
	and a, $f0
	ld c, a
	swap a
	cp a, $0a
	jr c, .l10fb
	cp a, $0c
	jr nc, .l10fb
	ld a, e
	and a, $e0
	ld l, $24
	ld [hl], a
	jr StoreContactDistance
.l10fb:
	ld b, a
	ld l, $1a
	ld a, [hl]
	and a, $f0
	ld a, b
	jr z, StoreContactDistance
	cp a, $02
	jr c, .l1110
	cp a, $08
	jr z, .l1110
	cp a, $09
	jr nz, .l1110
.l1110:
	pop bc
	ret

; wContactX/Y and contact category
StoreContactDistance:
	pop de
	ld l, $20
	ld [hl], d
	inc l
	ld [hl], e
	ld l, $1a
	ld a, [hl]
	and a, $0f
	or a, c
	ld [hl], a
	ret

; hits caused by the carried object and by category $D objects (thrown items, projectiles)
CheckObjectObjectCollision:
	ld a, [wLevelEndTimer]
	and a, a
	ret nz
	ld a, $05
	ld [$2000], a
	ld a, [wCarriedSlot]
	inc a
	jr z, CheckThrownObjectHits
	ld a, [wDF13]
	and a, $7f
	cp a, $19
	jr nz, CheckCarriedObjectHits
	ld a, [wPlayerFrame]
	and a, $0f
	cp a, $03
	jr c, CheckThrownObjectHits

; carried object against all 8 slots
CheckCarriedObjectHits:
	ld a, $01
	ld [wTemp], a
	ld a, [wCarriedSlot]
	ld d, $c1
	ld e, a
	ld hl, hObjectDistances
	swap a
	and a, $0f
	add a, l
	ld l, a
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld h, d
	ld l, e
	ld de, wObjects
	ld a, $08
.l1160:
	push af
	call CheckProjectileHit
	pop af
	dec a
	jr nz, .l1160

; every category $D object against 4 of the 8 slots per frame
CheckThrownObjectHits:
	xor a, a
	ld [wTemp], a
	ld hl, wObjects
	ld a, l
.l1170:
	ld l, a
	push hl
	ld a, [hl]
	inc a
	jr z, .l11bf
	ld a, l
	add a, $16
	ld l, a
	ld a, [hl]
	and a, $f0
	cp a, $d0
	jr nz, .l11bf
	ld de, hObjectDistances
	ld a, l
	and a, $e0
	ld l, a
	swap a
	and a, $0f
	add a, e
	ld e, a
	ld a, [de]
	inc e
	ld b, a
	ld a, [de]
	ld c, a
	cp a, $7f
	jr nz, .l119c
	ld a, b
	cp a, $7f
	jr z, .l11bf
.l119c:
	ld a, [wDE9E]
	and a, $01
	add a, a
	swap a
	ld d, $c1
	ld e, a
	call CheckProjectileHit
	ld a, e
	add a, $20
	ld e, a
	call CheckProjectileHit
	ld a, e
	add a, $20
	ld e, a
	call CheckProjectileHit
	ld a, e
	add a, $20
	ld e, a
	call CheckProjectileHit
.l11bf:
	pop hl
	ld a, l
	add a, $20
	jr nz, .l1170
	ret

; a = character, b = start position (0 start, 1 checkpoint, 2-4 bonus return): set up player and camera on the ground
PlacePlayer:
	push bc
	call LoadCharacterParams
	call LoadStateTablePointers
	pop bc
	ld a, $ff
	ld [wTemp], a
	ld a, b
	cp a, $02
	jr c, .l11e3
	ld hl, wBonusReturnFacing
	dec a
	dec a
	add a, l
	ld l, a
	ld a, [hl+]
	ld [wTemp], a
.l11e3:
	ld hl, wStartPositions
	ld a, b
	add a, a
	add a, l
	ld l, a
	ld a, [hl+]
	ld c, a
	ld a, [hl-]
	ld e, a
	ld a, $0f
	push hl
	call GetGroundHeightInBlock
	ld e, a
	pop hl
	ld a, [hl+]
	swap a
	ld c, a
	and a, $0f
	ld b, a
	ld a, c
	rlca
	rl b
	and a, $e0
	or a, $0f
	ld c, a
	push hl
	ld hl, wDF05
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
IF !_JP
	ld hl, hFFB0
ELIF _JP
	ld hl, hFFB1
ENDC
	add hl, bc
	call ClampCameraStart
	ld a, h
	ld [wScrollX], a
	ld a, l
	and a, $f8
	add a, $04
	ld [wDE81], a
	pop hl
	xor a, a
	ld [wCameraLookahead], a
	ld a, [hl+]
	swap a
	ld c, a
	and a, $0f
	ld b, a
	ld a, c
	rlca
	rl b
	and a, $e0
	or a, e
	ld c, a
	ld hl, wDF07
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
IF !_JP
	ld hl, hFFB0
ELIF _JP
	ld hl, hFFB1
ENDC
	add hl, bc
	call ClampCameraStart
	ld a, h
	ld [wScrollY], a
	ld a, l
	and a, $f8
	ld [wDE83], a
	call FarResetPlayerVars
	ld a, [wTemp]
	bit 7, a
	jr nz, .l125e
	ld hl, wPlayerFacing
	ld a, [wTemp]
	ld [hl+], a
.l125e:
	ret

; limit hl to at least $0020
ClampCameraStart:
	bit 7, h
	jr nz, .l126a
	ld a, h
	and a, a
	ret nz
	ld a, l
	cp a, $20
	ret nc
.l126a:
	ld hl, $0020
	ret

; 03:7500, clears the player struct for a new stage
FarResetPlayerVars:
	ld a, $03
	ld [$2000], a
	call InitPlayerState
	ret

; per-world map animation (05:641A)
FarAnimateWorldMap:
	ld a, $05
	ld [$2000], a
IF _ENGLISH
	call AnimateWorldMap
ELIF _JAPANESE
	call EmptyRoutine05
ENDC
	ld a, $02
	ld [$2000], a
	ret

; copy the character's handler and animation table pointers from CharacterStateTables
LoadStateTablePointers:
	ld a, [wDF00]
	ld hl, CharacterStateTables
	add a, a
	add a, a
	add a, l
	ld l, a
	ld a, $02
	ld [$2000], a
	ld bc, wStateHandlerTable
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ret

; c/e = map block column/row: ground height at the start position, $0F if none
GetGroundHeightInBlock:
	ld [wPosInBlockX], a
	ld b, $00
	ld d, $00
	ld hl, wMapRowPointers
	add hl, de
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	ld hl, wBlockCollision
	ld a, [hl+]
	ld [wTemp2], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call GetFloorHeight
	ret c
	ld a, $0f
	ret

; a = character: start state, default state and acceleration bytes from the 8-byte table at 02:4021
LoadCharacterParams:
	add a, a
	add a, a
	add a, a
	ld c, a
	ld b, $00
	ld hl, CharacterParams
	add hl, bc
	ld a, $02
	ld [$2000], a
	ld bc, wDF13
	ld a, [hl+]
	or a, $80
	ld [bc], a
	ld c, $2f
	ld a, [hl+]
	ld [bc], a
	ld c, $00
	ld a, [hl+]
	ld [bc], a
	ld a, [hl+]
	ld a, [wLevelProperties]
	and a, $01
	jr z, .l12ee
	inc hl
	inc hl
.l12ee:
	ld c, $2d
	ld a, [hl+]
	ld [bc], a
	ld c, $2e
	ld a, [hl+]
	ld [bc], a
	ret

; LoadCharacterParams + LoadStateTablePointers with bank restored
FarChangeCharacter:
	ld b, a
	ld a, [$4000]
	push af
	ld a, b
	call LoadCharacterParams
	call LoadStateTablePointers
	pop af
	ld [$2000], a
	ret

; player animation interpreter: wait for the frame timer, then run commands until a frame or stop command
UpdatePlayerAnim:
	ld hl, wPlayerAnimTimer
	ld a, [hl]
	and a, a
	jr z, .l1314
	dec a
	jr z, .l1314
	ld [hl], a
	ret
.l1314:
	dec l
	ld a, [hl-]
	ld h, [hl]
	ld l, a
	ld b, $df

; bytes $00-$7F are frames (%0ffffftt: frame f, 3+t frames), $80+ are commands
PlayerAnimNextCommand:
	ld a, [hl+]
	bit 7, a
	jp z, PlayerAnim_Frame
	cp a, $95
	jr nz, .l1328
	dec hl
	jp PlayerAnim_SavePointer
.l1328:
	cp a, $94
	jr z, PlayerAnim_WaitIfAHeld
	cp a, $93
	jp z, PlayerAnim_JumpIf
	cp a, $91
	jp z, PlayerAnim_XSpeed
	cp a, $97
	jp z, PlayerAnim_YSpeed
	cp a, $90
	jp z, PlayerAnim_Flip
	cp a, $83
	jp z, PlayerAnim_Loop
	cp a, $84
	jr z, PlayerAnim_SetLoop
	cp a, $85
	jr z, PlayerAnim_SetState
	cp a, $86
	jr z, PlayerAnim_Finish
	cp a, $87
	jp z, PlayerAnim_WaitForFloor
	cp a, $89
	jp z, PlayerAnim_XTarget
	cp a, $88
	jr z, PlayerAnim_YTarget
	cp a, $82
	jp z, PlayerAnim_Velocity
	cp a, $80
	jr z, PlayerAnim_Jump
	cp a, $81
	jr z, PlayerAnim_Sprite
	cp a, $92
	jr z, PlayerAnim_LandTrigger
	cp a, $96
	jp z, PlayerAnim_Stop
	cp a, $9b
	jp z, PlayerAnim_Hide
	cp a, $9c
	jp z, PlayerAnim_Wait
	cp a, $9d
	jr z, PlayerAnim_JumpHold
	jr PlayerAnimNextCommand

; $9D n: frames during which holding A suspends gravity
PlayerAnim_JumpHold:
	ld a, [hl+]
	ld c, $27
	ld [bc], a
	jp PlayerAnimNextCommand

; $94 n: if A has been held for at least 5 frames, wait n frames
PlayerAnim_WaitIfAHeld:
	ld a, [hl+]
	ld e, a
	ld a, [wAHeldFrames]
	cp a, $05
	jp c, PlayerAnimNextCommand
	ld c, $18
	ld a, e
	ld [bc], a
	jp PlayerAnim_SavePointer

; $86: set the animation finished flag and stop here
PlayerAnim_Finish:
	ld c, $1a
	ld a, [bc]
	set 0, a
	ld [bc], a
	dec hl
	jp PlayerAnim_SavePointer

; $85 n: change player state
PlayerAnim_SetState:
	ld c, $13
	ld a, [hl+]
	ld [bc], a
	ld c, $1c
	xor a, a
	ld [bc], a
	dec hl
	dec hl
	jp PlayerAnim_SavePointer

; $84 n: set loop counter
PlayerAnim_SetLoop:
	ld c, $19
	ld a, [hl+]
	ld [bc], a
	jp PlayerAnimNextCommand

; $88 n: target Y velocity
PlayerAnim_YTarget:
	ld c, $0f
	ld a, [hl+]
	ld [bc], a
	jp PlayerAnimNextCommand

; $90: flip facing
PlayerAnim_Flip:
	ld c, $09
	ld a, [bc]
	inc a
	and a, $01
	ld [bc], a
	ld c, $29
	ld a, [bc]
	set 3, a
	ld [bc], a
	jp PlayerAnimNextCommand

; $80 addr: jump
PlayerAnim_Jump:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp PlayerAnimNextCommand

; $81 n: sprite set
PlayerAnim_Sprite:
	ld c, $0b
	ld a, [hl+]
	ld [bc], a
	jp PlayerAnimNextCommand

; $92 d,s: change to state s when falling within d pixels of the floor
PlayerAnim_LandTrigger:
	ld a, [hl+]
	ld c, $1c
	ld [bc], a
	ld a, [hl+]
	ld c, $1d
	ld [bc], a
	jp PlayerAnimNextCommand

; $9B n: n=0 hides the player, else shows; stops here
PlayerAnim_Hide:
	ld a, [hl]
	dec hl
	ld c, $1a
	and a, a
	ld a, [bc]
	jr z, .l13f8
	res 2, a
	ld [bc], a
	jp PlayerAnim_SavePointer
.l13f8:
	set 2, a
	ld [bc], a
	jp PlayerAnim_SavePointer

; $97 n: current Y velocity
PlayerAnim_YSpeed:
	ld a, [hl+]
	ld c, $11
	ld [bc], a
	jp PlayerAnimNextCommand

; $91 n: current and target X velocity in the facing direction
PlayerAnim_XSpeed:
	ld c, $09
	ld a, [bc]
	ld c, $10
	bit 0, a
	ld a, [hl+]
	jr z, .l1411
	dec a
	cpl
.l1411:
	ld [bc], a
	ld c, $0e
	ld [bc], a
	jp PlayerAnimNextCommand

; $89 n: target X velocity in the facing direction
PlayerAnim_XTarget:
	ld c, $09
	ld a, [bc]
	ld c, $0e
	bit 0, a
	ld a, [hl+]
	jr z, .l1424
	dec a
	cpl
.l1424:
	ld [bc], a
	jp PlayerAnimNextCommand

; $87 d: stop here until grounded or the floor is nearer than d pixels
PlayerAnim_WaitForFloor:
	ld a, [hl+]
	ld d, a
	ld c, $15
	ld a, [bc]
	bit 0, a
	jp nz, PlayerAnimNextCommand
	ld c, $1b
	ld a, [bc]
	cp a, d
	jp c, PlayerAnimNextCommand
	dec hl
	dec hl
	jp PlayerAnim_SavePointer

; $83 addr: loop
PlayerAnim_Loop:
	ld c, $19
	ld a, [bc]
	dec a
	jr z, .l144b
	ld [bc], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp PlayerAnimNextCommand
.l144b:
	inc hl
	inc hl
	jp PlayerAnimNextCommand

; $82 x,y: target X (facing relative) and Y velocity
PlayerAnim_Velocity:
	ld c, $09
	ld a, [bc]
	ld c, $0e
	bit 0, a
	ld a, [hl+]
	jr z, .l145c
	dec a
	cpl
.l145c:
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	jp PlayerAnimNextCommand

; $93 c,addr: c=0 jump while airborne, c=1 jump while B is held, else always
PlayerAnim_JumpIf:
	ld a, [hl+]
	cp a, $00
	jr z, .l147c
	cp a, $01
	jr z, .l146f
	jp PlayerAnim_Jump
.l146f:
	ld a, [wForwardInput]
	bit 1, a
	jp nz, PlayerAnim_Jump
	inc hl
	inc hl
	jp PlayerAnimNextCommand
.l147c:
	ld c, $15
	ld a, [bc]
	bit 0, a
	jp z, PlayerAnim_Jump
	inc hl
	inc hl
	jp PlayerAnimNextCommand

; $9C n: keep the frame for n frames
PlayerAnim_Wait:
	ld a, [hl+]
	ld c, $18
	ld [bc], a
	jr PlayerAnim_SavePointer

; $96: stop here
PlayerAnim_Stop:
	dec hl
	jp PlayerAnim_SavePointer

; show frame
PlayerAnim_Frame:
	ld d, a
	ld c, $0a
	rra
	rra
	and a, $1f
	ld [bc], a
	ld c, $18
	ld a, d
	and a, $03
	add a, $03
	ld [bc], a

; store the script pointer and return
PlayerAnim_SavePointer:
	ld c, $16
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	ret

; per-frame object step: distances, collectibles, despawning, object logic, map spawning
UpdateObjects:
	call UpdateObjectDistances
	call CheckCollectibles
	call DespawnFarCollectibles
	call DespawnFarObjects
	call AnimateCollectibles
	ld a, [wDF13]
	and a, $7f
	cp a, $2b
	call nz, RunObjects
	call ProcessSpawnQueue
	call ScanMapForObjects
	ret

; test the player against 5 of the 20 collectible slots per frame; a touched one flies to the HUD
CheckCollectibles:
	ld de, $0000
	ld hl, wPlayerBox
	ld b, h
	ld c, l
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld de, $0014
	ld a, [wDF00]
	cp a, $06
	jr nz, .l14e9
	ld de, $0021
.l14e9:
	cp a, $04
	jr nz, .l14f0
	ld de, $000f
.l14f0:
	ld a, [wDF13]
	and a, $7f
	cp a, $23
	jr z, .l14fd
	cp a, $24
	jr nz, .l1500
.l14fd:
	ld de, $000f
.l1500:
	ld hl, wDECE
	ld b, h
	ld c, l
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld a, [wDE9E]
	and a, $03
	ld c, a
	add a, a
	add a, a
	add a, c
	add a, a
	add a, a
	add a, a
	ld c, a
	ld b, $c2
	ld e, $05
.l151f:
	ld a, [bc]
	inc a
	jr z, .l159e
	push de
	push bc
	ld a, c
	add a, $07
	ld c, a
	ld a, [bc]
	and a, a
	jr nz, .l159c
	ld a, c
	sub a, $07
	ld c, a
	ld hl, wPlayerBox
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	inc c
	inc c
	inc c
	ld a, [bc]
	ld h, a
	inc c
	ld a, [bc]
	ld l, a
	add hl, de
	ld de, $0017
	add hl, de
	ld a, h
	and a, a
	jr nz, .l159c
	ld a, l
	cp a, $2e
	jr nc, .l159c
	ld hl, wDECE
	ld a, [hl+]
	ld e, [hl]
	ld d, a
	inc c
	ld a, [bc]
	ld h, a
	inc c
	ld a, [bc]
	ld l, a
	add hl, de
	ld a, h
	and a, a
	jr nz, .l159c
	ld a, l
	cp a, $21
	jr nc, .l159c
	inc c
	ld a, $01
	ld [bc], a
	pop hl
	ld a, l
	add a, $03
	ld l, a
	push hl
	call FarGetScreenPosition
	pop hl
	ld [hl], d
	inc l
	ld [hl], e
	inc l
	ld a, e
	swap a
	and a, $0f
	sra a
	dec a
	cpl
	ld e, a
	ld a, d
	swap a
	and a, $0f
	sra a
	jr nz, .l1589
	inc a
.l1589:
	dec a
	cpl
	ld d, a
	ld [hl], d
	inc l
	ld [hl], e
	inc l
	ld a, $78
	ld [wBananaHudTimer], a
	ld a, $07
	ld [wSfxRequest2], a
	pop de
	ret
.l159c:
	pop bc
	pop de
.l159e:
	ld a, c
	add a, $08
	ld c, a
	dec e
	jp nz, .l151f
	ret

; screen position of a world position (05:4034)
FarGetScreenPosition:
	ld a, [$4000]
	push af
	ld a, $05
	ld [$2000], a
	call WorldToScreenCoords
	ld b, a
	pop af
	ld [$2000], a
	ld a, b
	ret

; half distances (x,y) from the player to 4 of the 8 objects per frame, into hObjectDistances
UpdateObjectDistances:
	ld hl, wDF05
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	dec hl
	ld de, wPlayerBox
	ld a, h
	cpl
	ld [de], a
	inc de
	ld a, l
	cpl
	ld [de], a
	ld hl, wDF07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	dec hl
	ld de, wDECE
	ld a, h
	cpl
	ld [de], a
	inc de
	ld a, l
	cpl
	ld [de], a
	ld a, [wDE9E]
	and a, $01
	add a, a
	add a, a
	add a, a
	ld e, a
	ld d, $00
	ld hl, hObjectDistances
	add hl, de
	ld b, h
	ld c, l
	swap a
	and a, $f0
	ld d, $c1
	ld e, a
	jr .l15f6
.l15f6:
	push de
	call UpdateObjectDistance
	pop de
	inc bc
	ld a, e
	add a, $20
	ld e, a
	push de
	call UpdateObjectDistance
	pop de
	inc bc
	ld a, e
	add a, $20
	ld e, a
	push de
	call UpdateObjectDistance
	pop de
	inc bc
	ld a, e
	add a, $20
	ld e, a
	jr UpdateObjectDistance

; one object slot
UpdateObjectDistance:
	ld a, [de]
	inc a
	jr nz, .l161c
	inc bc
	ret
.l161c:
	ld a, e
	add a, $09
	ld e, a
	ld hl, wPlayerBox
	call StoreHalfDistance
	inc bc
	ld hl, wDECE

; (object - player) / 2 clamped to -128..127
StoreHalfDistance:
	push bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [de]
	ld b, a
	inc e
	ld a, [de]
	ld c, a
	inc e
	add hl, bc
	pop bc
	sra h
	rr l
	ld a, h
	and a, a
	jr z, .l164b
	inc a
	jr z, .l1654
	bit 7, h
	ld a, $7f
	jr z, .l1649
	ld a, $80
.l1649:
	ld [bc], a
	ret
.l164b:
	ld a, l
	bit 7, a
	jr z, .l1652
	ld a, $7f
.l1652:
	ld [bc], a
	ret
.l1654:
	ld a, l
	bit 7, a
	jr nz, .l165b
	ld a, $80
.l165b:
	ld [bc], a
	ret

; look for object markers (map bytes with bit 7) in the row or column that scrolled into range
ScanMapForObjects:
	ld hl, wBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
IF !_JP
	ld hl, hShopNoSkip
ELIF _JP
	ld hl, hFFFC_JP
ENDC
	add hl, bc
	ld b, h
	ld c, l
	push bc
	sra b
	rr c
	sra b
	rr c
	ld a, c
	ld [wScanBlockX], a
	ld [wCameraBlockX], a
	pop bc
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
IF !_JP
	ld hl, hShopNoSkip
ELIF _JP
	ld hl, hFFFC_JP
ENDC
	add hl, de
	ld d, h
	ld e, l
	push de
	sra d
	rr e
	sra d
	rr e
	ld a, e
	ld [wScanBlockY], a
	ld [wCameraBlockY], a
	ld a, [wLevelHeight]
	sub a, e
	jr nz, .l169e
	pop de
	ret
.l169e:
	cp a, $07
	jr c, .l16a4
	ld a, $07
.l16a4:
	ld [wTemp], a
	pop de
	ld hl, wObjectScanPhase
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	jr z, ScanMapRow
	ld a, [wLastScanBlockX]
	ld l, a
	ld a, [wScanBlockX]
	ld [wLastScanBlockX], a
	sub a, l
	ret z
	bit 7, a
	jr z, .l16d9
.l16c2:
	call GetMapCellAddress
	ld a, [wLevelWidth]
	ld c, a
	ld b, $00
	ld a, [wTemp]
	ld d, a
.l16cf:
	bit 7, [hl]
	call nz, QueueColumnObject
	add hl, bc
	dec d
	jr nz, .l16cf
	ret
.l16d9:
	ld a, [wScanBlockX]
	add a, $06
	ld [wScanBlockX], a
	ld hl, $0018
	add hl, bc
	ld b, h
	ld c, l
	jr .l16c2

; vertical scroll: check a row of 7 blocks
ScanMapRow:
	ld a, [wLastScanBlockY]
	ld l, a
	ld a, [wScanBlockY]
	ld [wLastScanBlockY], a
	sub a, l
	ret z
	bit 7, a
	jr z, .l1708
.l16f9:
	call GetMapCellAddress
	ld d, $07
.l16fe:
	bit 7, [hl]
	call nz, QueueRowObject
	inc hl
	dec d
	jr nz, .l16fe
	ret
.l1708:
	ld a, [wScanBlockY]
	add a, $06
	ld [wScanBlockY], a
	ld hl, $0018
	add hl, de
	ld d, h
	ld e, l
	jr .l16f9

; queue the marker found while scanning a column
QueueColumnObject:
	push de
	ld a, [wTemp]
	sub a, d
	ld d, a
	ld a, [wScanBlockY]
	add a, d
	ld [wSpawnBlockY], a
	ld a, [wScanBlockX]
	ld [wSpawnBlockX], a
	jr QueueObjectSpawn

; queue the marker found while scanning a row
QueueRowObject:
	push de
	ld a, $07
	sub a, d
	ld d, a
	ld a, [wScanBlockX]
	add a, d
	ld [wSpawnBlockX], a
	ld a, [wScanBlockY]
	ld [wSpawnBlockY], a

; append map pointer and block x,y to the 8-entry spawn queue
QueueObjectSpawn:
	push bc
	push hl
	ld b, h
	ld c, l
	ld hl, wSpawnQueueHead
	ld a, [hl]
	and a, $07
	inc [hl]
	inc l
	inc l
	add a, a
	add a, a
	add a, l
	ld l, a
	ld [hl], b
	inc l
	ld [hl], c
	inc l
	ld a, [wSpawnBlockX]
	ld [hl+], a
	ld a, [wSpawnBlockY]
	ld [hl+], a
	pop hl
	pop bc
	pop de
	ret

; take one queued marker, find its entry in the SRAM list at $A400 and spawn the level object
ProcessSpawnQueue:
	ld hl, wSpawnQueueHead
	ld a, [hl+]
	and a, $07
	ld b, a
	ld a, [hl]
	and a, $07
	cp a, b
	ret z
	inc [hl]
	inc l
	add a, a
	add a, a
	add a, l
	ld l, a
	ld b, [hl]
	inc l
	ld c, [hl]
	inc l
	ld a, [hl+]
	ld [wSpawnBlockX], a
	ld a, [hl+]
	ld [wSpawnBlockY], a
	ld h, b
	ld l, c
	ld a, h
	sub a, $c6
	ld b, a
	ld e, b
	ld d, $00
	ld hl, wMapObjectIndex
	add hl, de
	ld a, [hl]
	ld e, a
	ld hl, sA400
	add hl, de
	add hl, de
	add hl, de
	ld a, $0a
	ld [$0000], a

; search 3-byte entries for the marker's low address byte
FindMapObjectLoop:
	ld a, [hl+]
	cp a, c
	jr z, .l17a6
	inc hl
	inc hl
	ld a, [hl+]
	cp a, c
	jr z, .l17a6
	inc hl
	inc hl
	jr FindMapObjectLoop
.l17a6:
	ld a, [hl+]
	ld b, a
	ld d, h
	ld e, l
	xor a, a
	ld [$0000], a
	ld c, b
	ld b, $00
	ld hl, wLevelObjects
	ld a, [hl+]
	ld [$2000], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	add hl, bc
	add hl, bc
	inc hl
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	jp SpawnMapObject

; check one object slot per frame and free it when it is far off screen
DespawnFarObjects:
	ld hl, wObjects
	ld e, $08
	ld a, [wDespawnObjectSlot]
	inc a
	cp a, e
	jr nz, .l17d2
	xor a, a
.l17d2:
	ld [wDespawnObjectSlot], a
	ld c, a
	swap c
	ld b, $00
	sla c
	rl b
	add hl, bc
	ld a, [hl]
	inc a
	ret z
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $5d
	ret z
	ldh a, [hFFDF]
	and a, a
	jr z, .l17f3
	ld a, l
	and a, $e0
	ret z
.l17f3:
	ld a, l
	add a, $01
	ld l, a
	bit 7, [hl]
	ret nz
	add a, $f8
	ld l, a
	bit 4, [hl]
	jr z, .l1806
	add a, $ff
	ld l, a
	jr .l182e
.l1806:
	add a, $ff
	ld l, a
	bit 3, [hl]
	jr z, .l182e
	swap a
	and a, $0e
IF !_JP
	add a, $c7
ELIF _JP
	add a, $c6
ENDC
	ld e, a
	ld d, $ff
	ld a, [wCameraBlockX]
	ld b, a
	ld a, [de]
	sub a, b
	jr c, .l182e
	cp a, $07
	jr nc, .l182e
	inc e
	ld a, [wCameraBlockY]
	ld b, a
	ld a, [de]
	sub a, b
	jr c, .l182e
	cp a, $07
	ret c
.l182e:
	ld a, l
	add a, $f3
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	push hl
	ld de, hFFD0
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1850
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1850
	jr .l186d
.l1850:
	pop hl
	push hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld de, hFFD0
	ld hl, wScreenOffsetY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1875
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr z, .l1875
.l186d:
	pop hl
	ld a, l
	and a, $e0
	ld l, a
	jp DespawnObject
.l1875:
	pop hl
	ret

; check one collectible slot per frame, free it off screen and clear its spawned bit
DespawnFarCollectibles:
	ld hl, wCollectibles
	ld e, $14
	ld a, [wDespawnCollectibleSlot]
	inc a
	cp a, e
	jr nz, .l1884
	xor a, a
.l1884:
	ld [wDespawnCollectibleSlot], a
	and a, a
	jr nz, .l188b
	nop
.l188b:
	swap a
	rra
	add a, l
	ld l, a
	ld a, [hl]
	inc a
	ret z
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	and a, a
	ret nz
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	push hl
	ld de, hFFD0
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l18ba
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l18d9
.l18ba:
	pop hl
	push hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld de, hFFD0
	ld hl, wScreenOffsetY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	add hl, bc
	ld a, h
	and a, a
	jr z, .l18d7
	ld bc, $0060
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l18d9
.l18d7:
	pop hl
	ret
.l18d9:
	pop hl
	ld a, l
	and a, $f8
	ld l, a
	ld a, $0a
	ld [$0000], a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, [hl]
	ld b, a
	ld c, a
	and a, a
	ld a, [de]
	jr nz, .l18f2
	res 0, a
	jr .l18fc
.l18f2:
	rrca
	dec b
	jr nz, .l18f2
	res 0, a
.l18f8:
	rlca
	dec c
	jr nz, .l18f8
.l18fc:
	ld [de], a
	xor a, a
	ld [$0000], a
	dec l
	dec l
	ld a, $ff
	ld [hl], a
	ret

; player, player sprite and objects for the shop screens
FarUpdatePlayerAndObjects:
	ld a, [$4000]
	push af
	call UpdatePlayerState
	call DrawPlayer
.l1911:
	call RunObjects
	pop af
	ld [$2000], a
	ret

; RunObjects with the caller's bank restored
FarRunObjects:
	ld a, [$4000]
	push af
	jr FarUpdatePlayerAndObjects.l1911

; for all 8 slots: behaviour routine, animation, velocity, tile movement, tile upload
RunObjects:
	ld hl, wObjects
	ld bc, wObjectSprites
	ld e, $08
.l1927:
	push de
	ld a, [hl]
	inc a
	jp z, NextObject
	push bc
	push hl
	ld a, l
	srl a
	srl a
	add a, $a0
	ld [wObjectExtraPtr], a
	push hl
	ld hl, wDE9E
	bit 0, [hl]
	jr z, .l194b
	ld h, $c2
	add a, $04
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l194b
	dec [hl]
.l194b:
	pop hl
	ld d, h
	ld e, l
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	ld c, a
	add a, a
	add a, c
	ld c, a
	ld b, $00
	jr nc, .l195c
	inc b
.l195c:
	ld hl, ObjectUpdatePointers
	add hl, bc
	ld bc, AfterObjectUpdate
	push bc
	ld a, $03
	ld [$2000], a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, c
	ld [$2000], a
	jp hl

; return point of behaviour routines
AfterObjectUpdate:
	pop hl
	push hl
	call UpdateObjectAnim
	pop hl
	push hl
	ld a, l
	add a, $16
	ld l, a
	ld c, [hl]
	sub a, $02
	ld l, a
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l1990
	sub a, b
	jr .l19a3
.l1990:
	sub a, b
	bit 7, b
	jr nz, .l199d
	bit 7, a
	jr nz, .l19a3
	ld a, $80
	jr .l19a3
.l199d:
	bit 7, a
	jr z, .l19a3
	ld a, $7f
.l19a3:
	and a, a
	jr z, UpdateObjectYVelocity
	sra a
	sra a
	sra a
	jr nz, UpdateObjectYVelocity
	ld a, $01

; store X velocity (acceleration = difference/8), then the same limited gravity as the player
UpdateObjectYVelocity:
	add a, b
	ld d, a
	inc l
	ld [hl+], a
	ld a, [hl-]
	ld b, a
	dec l
	ld a, [hl+]
	bit 1, c
	jr z, .l19be
	add a, $46
.l19be:
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l19c8
	sub a, b
	jr .l19db
.l19c8:
	sub a, b
	bit 7, b
	jr nz, .l19d5
	bit 7, a
	jr nz, .l19db
	ld a, $80
	jr .l19db
.l19d5:
	bit 7, a
	jr z, .l19db
	ld a, $7f
.l19db:
	and a, a
	jr z, MoveObject
	bit 7, a
	jr nz, .l19ea
	cp a, $04
	jr c, MoveObject
	ld a, $03
	jr MoveObject
.l19ea:
	cp a, $fd
	jr nc, MoveObject
	ld a, $fd

; split velocity into subpixels and pixels, then collide with the level
MoveObject:
	add a, b
	ld e, a
	cp a, b
	inc l
	ld [hl-], a
	ld a, l
	sub a, $04
	ld l, a
	ld a, d
	and a, a
	jr z, .l1a0b
	ld a, [hl]
	add a, d
	ld d, a
	and a, $0f
	ld [hl], a
	sra d
	sra d
	sra d
	sra d
.l1a0b:
	inc l
	ld a, e
	and a, a
	jr z, .l1a1e
	ld a, [hl]
	add a, e
	ld e, a
	and a, $0f
	ld [hl], a
	sra e
	sra e
	sra e
	sra e
.l1a1e:
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl]
	ld [wTemp], a
	ld a, l
	add a, $09
	ld l, a
	ld a, [hl+]
	ld [wCollisionFlags], a
	ld a, [hl-]
	ld [wTileAttributes], a
	ld a, l
	add a, $f3
	ld l, a
	push hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [$4000]
	push af
	call MoveObjectWithCollision
	pop af
	ld [$2000], a
	pop hl
	push hl
	ld a, l
	add a, $15
	ld l, a
	pop hl
	ld a, [wCollisionFlags]
	bit 1, a
	jr nz, .l1a61
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	jr StoreObjectTileContact
.l1a61:
	inc l
	inc l
	inc l
	inc l

; store slope type and collision result
StoreObjectTileContact:
	ld a, l
	add a, $0b
	ld l, a
	ld a, [wSlopeType]
	ld [hl+], a
	ld a, [wCollisionFlags]
	ld [hl+], a
	pop hl
	pop bc
	push bc
	push hl
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl+]
	ld d, a
	ld a, l
	add a, $05
	ld l, a
	ld e, [hl]
	set 7, [hl]
	inc l
	ld a, d
	ld d, [hl]
	ld l, a
	ld a, e
	rla
	jr c, .l1a8d
	call QueueSpriteFrame
.l1a8d:
	pop hl
	pop bc

; advance to the next slot
NextObject:
	ld a, c
	add a, $06
	ld c, a
	ld a, l
	add a, $20
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	pop de
	dec e
	jp nz, RunObjects.l1927
	ret

; advance the shared 32-frame spin of collectibles
AnimateCollectibles:
	ld a, $1f
	ld [$2000], a
	ld hl, wCollectibleAnimClock
	ld a, [hl]
	inc a
	and a, $1f
	ld [hl], a
	sra a
	sra a
	ld hl, CollectibleSpinFrames
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ld d, a
	and a, $01
	swap a
	rlca
	ld e, a
	ld a, d
	and a, $fe
	ld hl, wCollectibleTile
	ld [hl+], a
	ld [hl], e
	ret

; object animation interpreter
UpdateObjectAnim:
	push hl
	ld a, l
	add a, $1c
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l1ad9
	dec a
	jr z, .l1ad9
	ld [hl], a
	pop hl
	ret
.l1ad9:
	ld b, h
	ld c, l
	dec c
	ld a, [bc]
	ld l, a
	dec c
	ld a, [bc]
	ld h, a

; same byte format as the player's scripts, partly different commands
ObjectAnimNextCommand:
	pop bc
	ld a, [hl+]
	bit 7, a
	jp z, ObjectAnim_Frame
	cp a, $9c
	jp z, ObjectAnim_Wait
	push bc
	cp a, $80
	jr z, ObjectAnim_Jump
	cp a, $81
	jr z, ObjectAnim_Sprite
	cp a, $82
	jp z, ObjectAnim_Velocity
	cp a, $83
	jp z, ObjectAnim_Loop
	cp a, $84
	jr z, ObjectAnim_SetLoop
	cp a, $95
	jr z, ObjectAnim_Stop
	cp a, $90
	jr z, ObjectAnim_Flip
	cp a, $99
	jp z, ObjectAnim_SkipUnlessTimerDone
	cp a, $96
	jr z, ObjectAnim_Remove
	cp a, $85
	jr z, ObjectAnim_SetState
	cp a, $97
	jp z, ObjectAnim_YVelocity
	cp a, $91
	jp z, ObjectAnim_XVelocity
	cp a, $98
	jr z, ObjectAnim_SetTimer
	cp a, $93
	jp z, ObjectAnim_JumpIf
	cp a, $9a
	jp z, ObjectAnim_ExtraLife
	cp a, $9e
	jp z, ObjectAnim_NoTileCollision
	cp a, $9f
	jp z, ObjectAnim_QueueSfx
	jr ObjectAnimNextCommand

; $95: return without saving the pointer
ObjectAnim_Stop:
	pop bc
	ret

; $80 addr
ObjectAnim_Jump:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jr ObjectAnimNextCommand

; $81 n: sprite set
ObjectAnim_Sprite:
	ld a, c
	add a, $0f
	ld c, a
	ld a, [hl+]
	ld [bc], a
	jr ObjectAnimNextCommand

; $85 n: object state
ObjectAnim_SetState:
	ld a, c
	add a, $1f
	ld c, a
	ld a, [hl+]
	and a, $7f
	ld [bc], a
	jr ObjectAnimNextCommand

; $9A: add a life (max $FF)
ObjectAnim_ExtraLife:
	push hl
	ld hl, hFFAA
	ld a, [hl]
	inc a
	jr z, .l1b5f
	ld [hl], a
.l1b5f:
	pop hl
	jp ObjectAnimNextCommand

; $96: free the slot without clearing its spawned bit, so it does not come back
ObjectAnim_Remove:
	push bc
	push hl
	ld h, b
	ld l, c
	ld a, $de
	ld [hl+], a
	ld a, $ab
	ld [hl-], a
	call DespawnObject
	pop hl
	pop bc
	jp ObjectAnimNextCommand

; $90: flip facing
ObjectAnim_Flip:
	ld a, c
	add a, $0d
	ld c, a
	ld a, [bc]
	inc a
	and a, $01
	ld [bc], a
	jp ObjectAnimNextCommand

; $84 n
ObjectAnim_SetLoop:
	ld a, c
	add a, $1d
	ld c, a
	ld a, [hl+]
	ld [bc], a
	jp ObjectAnimNextCommand

; $98 n: set the object's countdown timer
ObjectAnim_SetTimer:
	ld a, [hl+]
	push af
	call GetObjectTimerPointer
	pop af
	ld [de], a
	jp ObjectAnimNextCommand

; $99: skip the next byte while the timer runs
ObjectAnim_SkipUnlessTimerDone:
	call GetObjectTimerPointer
	ld a, [de]
	and a, a
	jp z, ObjectAnimNextCommand
	inc hl
	jp ObjectAnimNextCommand

; $97 n: current and target Y velocity
ObjectAnim_YVelocity:
	ld a, c
	add a, $15
	ld c, a
	ld a, [hl+]
	ld d, a
	ld [bc], a
	ld a, c
	add a, $fe
	ld c, a
	ld a, d
	ld [bc], a
	jp ObjectAnimNextCommand

; $91 n: current and target X velocity in the facing direction
ObjectAnim_XVelocity:
	ld a, c
	add a, $0d
	ld c, a
	ld a, [bc]
	bit 0, a
	ld a, [hl+]
	jr z, .l1bbc
	dec a
	cpl
.l1bbc:
	ld d, a
	ld a, c
	add a, $07
	ld c, a
	ld a, d
	ld [bc], a
	ld a, c
	add a, $fe
	ld c, a
	ld a, d
	ld [bc], a
	jp ObjectAnimNextCommand

; $83 addr
ObjectAnim_Loop:
	ld a, c
	add a, $1d
	ld c, a
	ld a, [bc]
	dec a
	jr z, .l1bdb
	ld [bc], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp ObjectAnimNextCommand
.l1bdb:
	inc hl
	inc hl
	jp ObjectAnimNextCommand

; $82 x,y: target velocities
ObjectAnim_Velocity:
	ld a, c
	add a, $0d
	ld c, a
	ld a, [bc]
	bit 0, a
	jr z, .l1bf2
	ld a, c
	add a, $05
	ld c, a
	ld a, [hl+]
	dec a
	cpl
	jr .l1bf7
.l1bf2:
	ld a, c
	add a, $05
	ld c, a
	ld a, [hl+]
.l1bf7:
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	jp ObjectAnimNextCommand

; $93 c,addr: c=2 jump if the timer is 0, c=3 if it is running, else always
ObjectAnim_JumpIf:
	ld a, [hl+]
	cp a, $02
	jr z, .l1c0a
	cp a, $03
	jr z, .l1c17
	jp ObjectAnim_Jump
.l1c0a:
	call GetObjectTimerPointer
	ld a, [de]
	and a, a
	jp z, ObjectAnim_Jump
	inc hl
	inc hl
	jp ObjectAnimNextCommand
.l1c17:
	call GetObjectTimerPointer
	ld a, [de]
	and a, a
	jp nz, ObjectAnim_Jump
	inc hl
	inc hl
	jp ObjectAnimNextCommand

; de = $C2A4 + slot*8
GetObjectTimerPointer:
	ld a, c
	and a, $e0
	srl a
	srl a
	add a, $a4
	ld e, a
	ld d, $c2
	ret

; $9C n: wait 3+(n&3) frames
ObjectAnim_Wait:
	ld a, c
	add a, $1c
	ld c, a
	ld a, [hl+]
	and a, $03
	add a, $03
	ld [bc], a
	jr SaveObjectAnimPointer

; $9E: clear physics bit 0
ObjectAnim_NoTileCollision:
	ld a, c
	add a, $16
	ld c, a
	ld a, [bc]
	res 0, a
	ld [bc], a
	jp ObjectAnimNextCommand

; $9F i,n: queue sound n in sfx request i
ObjectAnim_QueueSfx:
	ld a, [hl+]
	ld de, wSfxRequest1
	add a, e
	ld e, a
	ld a, [hl+]
	ld [de], a
	jp ObjectAnimNextCommand

; show frame
ObjectAnim_Frame:
	ld d, a
	call SaveObjectAnimPointer
	ld a, c
	sub a, $0d
	ld c, a
	ld a, d
	rra
	rra
	and a, $1f
	ld [bc], a
	ld a, c
	add a, $0e
	ld c, a
	ld a, d
	and a, $03
	add a, $03
	ld [bc], a
	ret

; store the script pointer
SaveObjectAnimPointer:
	ld a, c
	and a, $e0
	add a, $1a
	ld c, a
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	ret

; banana (or stars-left) counter: queues 2 BCD digits (1f:474c, 32 bytes each) and slides the counter in/out; off in time attack
UpdateBananaHud:
	ldh a, [hTimeAttack]
	and a, a
	ret nz
	ld a, [wGfxPhase]
	and a, a
	jr z, .l1ccc
	ld hl, wDrawnBananas
	ld a, [hl]
	ld d, a
	ldh a, [hFFAB]
	cp a, d
	jr z, .l1ccc
	ld [hl], a
	ld d, a
	ld a, [wC5EC]
	cp a, $01
	jr nz, .l1c99
	ld a, [wC5EE]
	ld d, a
.l1c99:
	ld a, d
	push af
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
	ld hl, HudDigits8x16
	add hl, bc
	ld bc, $8e80
	ld d, $1f
	ld e, $02
	call QueueTileTransfer
	pop af
	swap a
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
	ld hl, HudDigits8x16
	add hl, bc
	ld bc, $8ea0
	ld d, $1f
	ld e, $02
	call QueueTileTransfer
.l1ccc:
	ld hl, wBananaHudTimer
	ld a, [hl]
	ld d, a
	and a, a
	jr z, .l1ce3
	dec a
	ld [hl], a
	ld hl, wBananaHudY
	ld a, [hl]
	cp a, $1e
	jr z, .l1ced
	inc a
	inc a
	ld [hl], a
	jr .l1ced
.l1ce3:
	ld hl, wBananaHudY
	ld a, [hl]
	and a, a
	jr z, .l1ced
	dec a
	dec a
	ld [hl], a
.l1ced:
	ld a, [wBananaHudY]
	and a, a
	ret z
	sub a, $0a
	ld e, a
	ld d, $19
	push de
IF _JP
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
	ld a, [wC5EC]
	cp a, $01
	jr z, .l1d27
	ld a, $1f
	ld [$2000], a
	ld hl, CollectibleSpinFrames
	ld a, [wCollectibleAnimClock]
	sra a
	sra a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ld h, a
	and a, $01
	ld l, a
	ld a, h
	and a, $fe
	ld h, a
	ld d, $0f
	ld bc, BananaHudOffsets
	ld a, $01
	call DrawMetasprite
	jr .l1d41
.l1d27:
	ld hl, $7800
	ld a, [wDE9E]
	bit 3, a
	jr z, .l1d33
	ld h, $7c
.l1d33:
	ld bc, BananaHudOffsets
	ld a, $02
	ld d, $0f
	call DrawMetasprite
	pop de
	ld d, $1e
	push de
.l1d41:
	pop de
	dec e
	dec e
	ld h, $e8
	ld l, $00
	ld bc, BananaHudOffsets
	ld a, $02
	jp DrawMetasprite

; 2 x (dy,dx) signed sprite offsets
BananaHudOffsets:
	db $00, $fc, $00, $08

; copies 1 tile bc->hl from bank 1f, then restores bank 5
CopyTileFromBank1F:
	ld a, $1f
	ld [$2000], a
	ld d, $01
	call CopyTiles
	ld a, $05
	ld [$2000], a
	ret

; draws the window: lives icons, or the clock layout in time attack
InitWindowHud:
	ldh a, [hTimeAttack]
	and a, a
	jr z, InitWindowHudLives
IF _US || _REVA || _JPPROTO
	ld a, $05
	ld [$2000], a
	call ResetStageTimer
ELIF _PROTO
	ld hl, wTimerDigitsShown
	ld a, $ff
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
ELIF _JP
	ld a, $05
	ld [$2000], a
	call ResetStageTimer
	ld a, $22
	ld [$2000], a
	call SetHudAttributes
ENDC
	ld hl, $9c01
	ld a, $e2
	ld b, $e7
	ld [hl+], a
	inc a
	ld [hl], b
	inc hl
	ld [hl+], a
	inc a
	ld [hl+], a
	inc a
	ld [hl], b
	inc hl
	ld [hl+], a
	inc a
	ld [hl+], a
	ld a, $1f
	ld [$2000], a
	ld bc, FontColon
	ld d, $01
	ld hl, $8e70
IF !_PROTO
	jp CopyTiles
ELIF _PROTO
	call CopyTiles
	ret
ENDC

; lives icons: lives-1 capped at 18, tiles $E6/$E7
InitWindowHudLives:
	ld a, $1f
	ld [$2000], a
	ld bc, HudLifeIconTiles
	ld d, $02
	ld hl, $8e60
	call CopyTiles
	ldh a, [hFFAA]
	ld [wDrawnLives], a
	dec a
	cp a, $13
	jr c, .l1db1
	ld a, $12
.l1db1:
	and a, a
	jr z, .l1dc9
	ld e, a
	ld d, a
	ld hl, $9c00
	ld a, $e6
.l1dbb:
	ld [hl+], a
	dec e
	jr nz, .l1dbb
	ld e, d
	ld hl, $9c20
	ld a, $e7
.l1dc5:
	ld [hl+], a
	dec e
	jr nz, .l1dc5
.l1dc9:
	ld hl, $9c12
	ld a, $e2
	ld [hl+], a
	ld a, $e4
	ld [hl+], a
	ld hl, $9c32
	dec a
	ld [hl+], a
	ld a, $e5
	ld [hl+], a
IF _JP
	ld a, $22
	ld [$2000], a
	call SetHudAttributes_Palette6
ENDC
	ld a, $01
	ld [wPartnerIconDirty], a
	ret

; a=old BCD count; starts the on-screen coin counter for 60 frames, allocating tiles once
ShowCoinCounter:
	ld [wCoinCounterValue], a
	ld a, $ff
	ld [wDrawnCoinCounter], a
	ld a, [wCoinCounterTiles]
	and a, a
	jr nz, .l1df7
	ld a, $01
	call AllocSpriteTiles
	and a, a
	ld [wCoinCounterTiles], a
.l1df7:
	ld a, $3c
	ld [wCoinCounterTimer], a
	ld a, $1e
	ld [wCoinCounterDelay], a
	ret
IF !_JP

; draws bananas/stars, then the object slots
DrawObjects:
	call DrawCollectibles
ELIF _JP

; draws bananas/stars, then the object slots
DrawObjects:
	call DrawAllCollectibles
ENDC
	call DrawObjectSlots
	ret

; draws 8 slots at C100; order reverses every other frame so OAM overflow flickers
DrawObjectSlots:
	ld a, [wDE9E]
	bit 0, a
	jr nz, .l1e2d
	ld hl, wObjects
	ld bc, wObjectSprites
	ld e, $08
.l1e18:
	ld a, [hl]
	inc a
	call nz, DrawObject
	ld a, c
	add a, $06
	ld c, a
	ld a, l
	add a, $20
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l1e18
	ret
.l1e2d:
	ld hl, wC1E0
	ld bc, wC0DA
	ld e, $08
.l1e35:
	ld a, [hl]
	inc a
	call nz, DrawObject
	ld a, c
	sub a, $06
	ld c, a
	ld a, l
	sub a, $20
	ld l, a
	jr nc, .l1e45
	dec h
.l1e45:
	dec e
	jr nz, .l1e35
	ret

; requests new frame tiles if needed, then draws the slot's metasprite relative to the camera
DrawObject:
	push de
	push bc
	push hl
IF !_JP
	xor a, a
	ld [wSpriteAttributes], a
ENDC
	ld a, l
IF !_JP
	add a, $1e
ELIF _JP
	add a, $0f
ENDC
	ld l, a
IF !_JP
	ld a, [hl]
	cp a, $33
	jr nz, .l1e60
.l1e59:
	ld a, $10
	ld [wSpriteAttributes], a
	jr .l1e64
.l1e60:
	cp a, $36
	jr z, .l1e59
.l1e64:
	ld a, l
	add a, $f0
	ld l, a
ELIF _JP
	ld a, [hl-]
	push bc
	push hl
	ld c, a
	call SetSpritePaletteById
	pop hl
	pop bc
ENDC
	ld a, [hl]
	rlca
	jr nc, .l1eb0
	rlca
	jr c, .l1eb0
	ld a, [bc]
	and a, a
	jr nz, .l1eb0
	ld a, [hl]
	or a, $c0
	ld [hl+], a
	and a, $3f
	ld e, a
	ld d, [hl]
	ld a, l
	add a, $f4
	ld c, a
	ld b, h
	call GetSpriteFrameTable
	push af
	ld a, d
	ld [bc], a
	inc c
	pop af
	push bc
	sub a, e
	ld c, a
	add a, a
	add a, c
	ld c, a
	ld d, e
	ld e, $00
	ld a, d
	and a, a
	jr z, .l1e9d
.l1e95:
	ld a, [hl+]
	add a, e
	ld e, a
	inc hl
	inc hl
	dec d
	jr nz, .l1e95
.l1e9d:
	ld a, [hl]
	sla e
	rl d
	add hl, de
	ld b, $00
	add hl, bc
	pop bc
	ld d, a
	ld a, h
	ld [bc], a
	inc c
	ld a, l
	ld [bc], a
	inc c
	ld a, d
	ld [bc], a
.l1eb0:
	pop hl
	push hl
	ld a, l
	add a, $17
	ld l, a
	bit 5, [hl]
	jr nz, .l1f2d
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	cp a, $07
	jr z, DrawKongLetter
	cp a, $08
	jp z, DrawCoinObject
	cp a, $14
	jp z, DrawCoinObject
	ld a, l
	add a, $e5
	ld l, a
.l1ed1:
	ld a, [hl+]
	ld [$2000], a
	and a, a
	jr z, .l1f2d
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	push af
	ld a, [hl+]
	ld d, a
	inc l
	inc l
	inc l
	inc l
	inc l
	ld e, [hl]
	push de
	push bc
.l1ee8:
	ld a, l
	add a, $12
	ld l, a
	bit 7, [hl]
	jr z, .l1ef9
	add a, $eb
	ld l, a
	ld d, [hl]
	inc l
	inc l
	ld e, [hl]
	jr .l1f21
.l1ef9:
	add a, $ed
	ld l, a
	ld a, [hl-]
	ld e, a
	ld a, [hl-]
	ld d, a
	ld a, [hl-]
	ld c, a
	ld b, [hl]
	ld hl, wScreenOffsetY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	and a, a
	jr nz, .l1f29
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l1f29
	ld a, l
	sub a, $28
	ld d, a
.l1f21:
	pop bc
	pop hl
	pop af
.l1f24:
	call DrawMetasprite
	jr .l1f2d
.l1f29:
	add sp, 6
	pop hl
	push hl
.l1f2d:
	pop hl
	pop bc
	pop de
	ret

; object type 7: when collected flies to its HUD place, then sets its bit in DF23
DrawKongLetter:
	ld a, l
	add a, $e9
	ld l, a
	ld d, [hl]
	ld e, $00
	add a, $18
	ld l, a
	ld a, [hl]
	and a, $3f
	add a, a
	add a, a
	add a, d
	ld d, a
	bit 7, [hl]
	jr nz, .l1f54
	ld bc, KongLetterOffsets
	ld a, l
	add a, $ee
	ld l, a
	ld a, $02
	push af
	push de
	push bc
	jr DrawObject.l1ee8
.l1f54:
	push de
	ld a, [hl]
	and a, $3f
	swap a
	add a, $38
	ld b, a
	ld c, $1c
	ld a, l
	add a, $eb
	ld l, a
	call HomeTowardScreenPos
	or a, c
	jr z, .l1f76
	ld a, $32
	ld [wKongLetterTimer], a
	ld a, $02
	ld bc, KongLetterOffsets
	pop hl
	jr DrawObject.l1f24
.l1f76:
	ld a, l
	add a, $0a
	ld l, a
	ld a, [hl]
	and a, $7f
	ld b, $01
	jr z, .l1f86
.l1f81:
	rl b
	dec a
	jr nz, .l1f81
.l1f86:
	ld a, [wKongLetters]
	or a, b
	ld [wKongLetters], a
	push de
	ld a, l
	and a, $e0
	ld l, a
	ld a, $ff
	ld [hl], a
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	ld b, a
	ld a, [wKongLetterTiles]
	cp a, b
	jr z, .l1fa5
	ld a, b
	call FreeSpriteTiles
.l1fa5:
	pop de
	ld a, $02
	ld bc, KongLetterOffsets
	pop hl
	call DrawMetasprite
	jp DrawObject.l1f2d

; object types 8 and $14: when collected flies up, adds 1 (BCD, max 99) to FFB3+n and shows the counter
DrawCoinObject:
	ld a, l
	add a, $01
	ld l, a
	bit 7, [hl]
	jr nz, .l1fc0
	add a, $e4
	ld l, a
	jp DrawObject.l1ed1
.l1fc0:
	bit 6, [hl]
	jr nz, .l2004
	ld b, $48
	ld c, $1c
	ld a, l
	add a, $eb
	ld l, a
	call HomeTowardScreenPos
	or a, c
	jr z, .l1fd9
	ld a, l
	add a, $ee
	ld l, a
	jp DrawObject.l1ed1
.l1fd9:
	ld a, l
	add a, $0a
	ld l, a
	set 6, [hl]
	ld a, [hl]
	and a, $3f
	push hl
	ld hl, hFFB3
	add a, l
	ld l, a
	ld a, [hl]
	ld c, a
	call ShowCoinCounter
	ld a, c
	cp a, $99
	jr z, .l1ff6
	add a, $01
	daa
	ld [hl], a
.l1ff6:
	pop hl
	ld a, l
	add a, $fe
	ld l, a
	ld e, $3c
	ld [hl], e
	add a, $e6
	ld l, a
	jp DrawObject.l1ed1
.l2004:
	ld a, l
	ld e, a
	add a, $fe
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l2030
	dec a
	ld [hl], a
	ld b, a
	push hl
	cp a, $1e
	jr nz, .l2022
	ld l, e
	ld a, [hl]
	and a, $3f
	ld hl, hFFB3
	add a, l
	ld l, a
	ld a, [hl]
	ld [wCoinCounterValue], a
.l2022:
	pop hl
	ld a, [wCoinCounterTimer]
	cp a, b
	jr nz, .l2041
	ld a, l
	add a, $e6
	ld l, a
	jp DrawObject.l1ed1
.l2030:
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l2041
	dec a
	ld [hl], a
	ld a, l
	add a, $f7
	ld l, a
	jp DrawObject.l1ed1
.l2041:
	ld a, l
	and a, $e0
	ld l, a
	ld a, $ff
	ld [hl], a
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	call FreeSpriteTiles
	jp DrawObject.l1f2d

; 2 x (dy,dx) signed sprite offsets
KongLetterOffsets:
	db $f8, $fc, $00, $08

; moves the object at most 15 px per axis toward b,c; returns b=dx c=dy, both 0 on arrival
HomeTowardScreenPos:
	ld d, [hl]
	ld a, b
	sub a, d
	jr z, .l206c
	jr c, .l2066
	ld b, $0f
	cp a, b
	jr nc, .l206c
	ld a, b
	jr .l206c
.l2066:
	ld b, $f1
	cp a, b
	jr c, .l206c
	ld a, b
.l206c:
	ld b, a
	inc l
	inc l
	ld e, [hl]
	inc l
	ld a, c
	sub a, e
	jr z, .l2085
	jr c, .l207f
	ld c, $0f
	cp a, c
	jr nc, .l2085
	ld a, c
	jr .l2085
.l207f:
	ld c, $f1
	cp a, c
	jr c, .l2085
	ld a, c
.l2085:
	ld c, a
	ld a, l
	add a, $05
	ld l, a
	ld a, b
	ld [hl+], a
	ld [hl], c
	inc l
	ld [hl+], a
	ld [hl], c
	ret
IF !_JP

; draws the 20 banana/star slots at C200
DrawCollectibles:
	xor a, a
	ld [wSpriteAttributes], a
ENDC

; draw all 20 collectible slots
DrawAllCollectibles:
	ld hl, wCollectibles
	ld e, $14
.l209a:
	ld a, [hl]
	inc a
	call nz, DrawCollectible
	ld a, l
	add a, $08
	ld l, a
	dec e
	jr nz, .l209a
IF !_JP
	xor a, a
	ld [wSpriteAttributes], a
ENDC
	ret

; one 8x16 sprite (banana) or a 2-sprite star; culls off-screen ones
DrawCollectible:
	push de
	push hl
	ld a, l
	add a, $07
	ld l, a
	ld a, [hl]
	and a, a
	jp nz, FlyCollectedBanana
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wScreenOffsetY
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld a, h
	and a, a
	jr nz, .l211b
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, h
	and a, a
	jr nz, .l211b
	ld a, l
	sub a, $28
	ld d, a
	cp a, $a8
	jr nc, .l211b
.l20e3:
	ld hl, wCollectibleTile
	ld b, [hl]
	inc l
	ld c, [hl]
	ld a, [wC5EC]
	cp a, $01
IF !_JP
	jr z, DrawCollectibleStar
ELIF _JP
	jr z, DrawObjectsUsePalette6
	ld a, $06
	or a, c
	ld c, a
ENDC
	ld hl, wOamOffset
	ld l, [hl]
	inc l
	jr z, .l211b
	dec l
	ld h, $c0
	ld a, d
	sub a, $04
	ld d, a
	ld a, e
	sub a, $0c
	ld e, a
	ld [hl], e
	inc l
	ld [hl], d
	inc l
	ld [hl], b
	inc l
	ld [hl], c
	inc l
	ld a, l
	cp a, $a0
	jr z, .l2116
	ld [wOamOffset], a
	xor a, a
	ld [hl], a
	jr .l211b
.l2116:
	ld a, $ff
	ld [wOamOffset], a
.l211b:
	pop hl
	pop de
	ret
IF _JP

; sets $DED0 to OBJ palette 6 before the shared drawing code
DrawObjectsUsePalette6:
	ld a, $06
	ld [wSpriteAttributes], a
ENDC

DrawCollectibleStar:
	ld hl, $7800
	ld a, [wDE9E]
	bit 3, a
	jr z, DrawCollectibleStarOffsets
	ld h, $7c

DrawCollectibleStarOffsets:
	ld bc, StarOffsets
	ld a, $02
	call DrawMetasprite
	jr DrawCollectible.l211b

; 2 x (dy,dx) signed sprite offsets
StarOffsets:
	db $f2, $fc, $00, $08

; collected banana flies off by its stored velocity, then is counted
FlyCollectedBanana:
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	add a, d
	ld d, a
	ld a, [hl]
	add a, e
	ld e, a
	dec l
	dec l
	ld [hl], e
	dec l
	ld [hl], d
	ld a, d
	cp a, $b4
	jr nc, .l2155
	ld a, e
	cp a, $a0
	jr c, DrawCollectible.l20e3
.l2155:
	ld a, l
	sub a, $03
	ld l, a
	ld a, $ff
	ld [hl], a
	ld a, [wC5EC]
	cp a, $01
	jr nz, AddBanana
	ld hl, wC5EE
	ld a, [hl]
	and a, a
	jr z, AddBanana
	sub a, $01
	daa
	ld [hl], a
	and a, a
	jr nz, AddBanana
	ld a, $0e
	ld [wSfxRequest2], a

; BCD; at 99 wraps to 0 and gives a life
AddBanana:
	ld hl, hFFAB
	ld a, [hl]
	cp a, $99
	jr nz, .l218a
	xor a, a
	ld [hl], a
	ld hl, hFFAA
	ld a, [hl]
	inc a
	jr z, DrawCollectible.l211b
	ld [hl], a
	jr DrawCollectible.l211b
.l218a:
	add a, $01
	daa
	ld [hl], a
	jr DrawCollectible.l211b
IF !_JP

; unreferenced $f0,$fc
UnusedSpriteOffset:
	db $f0, $fc
ENDC

; a=8x16 sprite count, d=x, e=y, h=tile, l=attributes, bc=(dy,dx) list; appends to OAM at DEBB
DrawMetasprite:
	and a, a
	ret z
	push af
	ld a, b
	ld b, l
	ld [wMetaspriteTemp], a
	ld a, c
	ld c, h
	ld [wC5C5], a
	pop af
	ld hl, wOamOffset
	ld l, [hl]
	inc l
	ret z
	dec l
	add a, a
	add a, a
	push af
	add a, l
	cp a, $a0
	ld l, a
	jr c, .l21c5
	ld a, l
	sub a, $a0
	ld l, a
	pop af
	sub a, l
	jr z, .l21bf
	push af
	ld a, $ff
	ld l, $a0
	jr .l21c5
.l21bf:
	ld a, $ff
	ld [wOamOffset], a
	ret
.l21c5:
	ld [wOamOffset], a
	ld h, $c0
	pop af
	di
	ld [wSavedSP], sp
	ld sp, hl
	ld [wSpriteCountTemp], a
	ld a, [wMetaspriteTemp]
	ld h, a
	ld a, [wC5C5]
	ld l, a
	swap b
	ld a, b
	rlca
	and a, $f0
	ld b, a
	ld a, [wSpriteAttributes]
	or a, b
	ld b, a
	ld a, [wSpriteCountTemp]
	srl a
	add a, c
	ld [wMetaspriteTemp], a
	bit 5, b
	jr nz, .l220a
.l21f4:
	ld a, [hl+]
	add a, e
	ld e, a
	ld a, [hl+]
	add a, d
	ld d, a
	cp a, $a8
	jr nc, .l2200
	push bc
	push de
.l2200:
	inc c
	inc c
	ld a, [wMetaspriteTemp]
	cp a, c
	jr nz, .l21f4
	jr .l2226
.l220a:
	ld a, d
	sub a, $07
	ld d, a
.l220e:
	ld a, [hl+]
	add a, e
	ld e, a
	ld a, [hl+]
	dec a
	cpl
	add a, d
	ld d, a
	cp a, $a8
	jr nc, .l221c
	push bc
	push de
.l221c:
	inc c
	inc c
	ld a, [wMetaspriteTemp]
	cp a, c
	jr nz, .l220e
	jr .l2226
.l2226:
	ld a, [wSavedSP]
	ld l, a
	ld a, [wDEAF]
	ld h, a
	ld sp, hl
	ei
	ret

; Y=0 for 40 entries, resets DEBB
ClearOamBuffer:
	xor a, a
	ld [wOamOffset], a
	ld hl, wC000
	ld e, $0a
	xor a, a
.l223b:
	ld [hl+], a
	inc l
	inc l
	inc l
	ld [hl+], a
	inc l
	inc l
	inc l
	ld [hl+], a
	inc l
	inc l
	inc l
	ld [hl+], a
	inc l
	inc l
	inc l
	dec e
	jr nz, .l223b
	ld a, $ff
	ld [hl+], a
	ret

; fills a 6-byte C0B0 entry for sprite d frame e
QueueSpriteFrame:
	ld a, $01
	ld [bc], a
	inc c
	inc c
	ld a, l
	ld [bc], a
	dec c
	call GetSpriteFrameTable
	ld d, $00
	ld a, e
	add a, a
	add a, e
	ld e, a
	add hl, de
	ld a, [hl+]
	add a, a
	ld [bc], a
	inc c
	inc c
	ld a, [hl+]
	ld e, [hl]
	ld d, $00
	rra
	rr d
	rra
	rr d
	rra
	rr d
	ld [bc], a
	inc c
	swap e
	ld a, e
	rlca
	and a, $1f
	or a, d
	ld [bc], a
	inc c
	ld a, e
	rlca
	and a, $e0
	ld [bc], a
	ret

; 06:4001 far pointer for sprite d; clamps frame e; a=frame count
GetSpriteFrameTable:
	ld a, $06
	ld hl, $4001
	ld [$2000], a
	push bc
	ld b, $00
	ld c, d
	add hl, bc
	add hl, bc
	add hl, bc
	pop bc
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, d
	ld [$2000], a
	ld a, [hl+]
	dec a
	cp a, e
	jr nc, .l22a6
	ld e, a
.l22a6:
	inc a
	ret

; b=object group set, a=group: reads the 8-byte record from 10:4009 and creates the object unless its SRAM bit is set
SpawnMapObject:
	push de
	push af
	ld a, $10
	ld [$2000], a
	ld hl, LevelSpriteSetPointersPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	ld a, b
	call GetFarPointer
	pop af
	ld b, $00
	rla
	rl b
	rla
	rl b
	rla
	rl b
	ld c, a
	add hl, bc
	ld a, [hl]
	and a, a
	jp z, SpawnCollectibleGroup
	ld b, h
	ld c, l
	ld hl, hSpawnParam0
	ld e, $04
.l22d5:
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l22d5
	ld hl, hSpawnParam0
	pop de
	ld a, $0a
	ld [$0000], a
	ld a, [de]
	bit 0, a
	jr z, .l22f3
	xor a, a
	ld [$0000], a
	ld a, $ff
	ret
.l22f3:
	push de
	xor a, a
	ld [$0000], a
	push hl
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld d, $ff
.l2303:
	ld a, [hl]
	cp a, d
	jr z, .l230f
	add hl, bc
	dec e
	jr nz, .l2303
	add sp, 4
	ld a, d
	ret
.l230f:
	pop bc
	push hl
	ld a, [bc]
	ld e, a
	ld a, $1f
	ld [$2000], a
	ld hl, $4001
	xor a, a
	sla e
	rla
	sla e
	rla
	ld d, a
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld a, l
	add a, $07
	ld l, a
	ld a, [de]
	call AllocSpriteTiles
	and a, a
	jr nz, .l2336
	pop de
	ld a, $ff
	ret
.l2336:
	ld [hl+], a
	ld [hl+], a
	push de
	ld a, l
	swap a
	and a, $0e
IF !_JP
	add a, $c7
ELIF _JP
	add a, $c6
ENDC
	ld e, a
	ld d, $ff
	ld a, [wSpawnBlockX]
	ld [de], a
	inc e
	ld a, [wSpawnBlockY]
	ld [de], a
	ld a, l
	swap a
	and a, $0e
IF !_JP
	add a, $b7
ELIF _JP
	add a, $b6
ENDC
	ld e, a
	ld d, $ff
	ld a, $7f
	ld [de], a
	inc e
	ld [de], a
	di
	pop de
	ld a, l
	and a, $e0
	ld l, a
	pop de
	add sp, -4
	ei
	ld a, $0a
	ld [$0000], a
	ld a, [de]
	set 0, a
	ld [de], a
	xor a, a
	ld [$0000], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl], a
	ld a, l
	add a, $06
	ld l, a
	inc bc
	ld a, [wSpawnBlockX]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, [bc]
	swap a
	rlca
	and a, $1e
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	ld a, [wSpawnBlockY]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, [bc]
	rlca
	and a, $1e
	jr nz, .l23b4
	ldh a, [hDefaultObjectY]
.l23b4:
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld a, $c0
	ld [hl+], a
	ld e, $0b
	xor a, a
.l23c2:
	ld [hl+], a
	dec e
	jr nz, .l23c2
	pop de
	add sp, 2
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, $1f
	ld [$2000], a
	inc de
	inc de
	ld a, [de]
	ld [hl+], a
	ld [hl], a
	xor a, a
	ld [hl-], a
	dec de
	ld a, [de]
	ld d, h
	ld e, l
	inc bc
	push bc
	ld b, $00
	ld hl, $4001
	ld c, a
	add a, a
	add a, c
	ld c, a
	jr nc, .l23ed
	inc b
.l23ed:
	add hl, bc
	ld a, $03
	ld [$2000], a
	ld a, e
	and a, $e0
	ld e, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, c
	ld [$2000], a
	pop bc
	jp hl

; record byte0=0: count byte, then one packed position per banana, 1 collected bit each
SpawnCollectibleGroup:
	inc l
	ld a, [hl+]
	ld c, a
	ld b, $00
	pop de
	ld a, $0a
	ld [$0000], a
	ld a, [de]
	push af
	xor a, a
	ld [$0000], a
	pop af
	push bc
.l2415:
	bit 0, a
	jr nz, .l241e
	call SpawnCollectible
	set 0, a
.l241e:
	inc b
	inc hl
	rrca
	dec c
	jr nz, .l2415
	pop bc
.l2425:
	rlca
	dec c
	jr nz, .l2425
	push af
	ld a, $0a
	ld [$0000], a
	pop af
	ld [de], a
	xor a, a
	ld [$0000], a
	ret

; puts one banana/star in a free C200 slot
SpawnCollectible:
	push af
	push hl
	push bc
	push de
	ld a, [hl]
	push af
	ld hl, wCollectibles
	ld e, $14
	ld bc, $0008
	ld d, $ff
.l2446:
	ld a, [hl]
	cp a, d
	jr z, .l2452
	add hl, bc
	dec e
	jr nz, .l2446
	add sp, 6
	jr .l249a
.l2452:
	pop af
	di
	pop de
	pop bc
	add sp, -4
	ei
	ld [hl], d
	inc l
	ld [hl], e
	inc l
	ld [hl], b
	inc l
	ld c, a
	ld a, [wSpawnBlockX]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, c
	swap a
	rlca
	and a, $1e
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	ld a, [wSpawnBlockY]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	ld e, a
	sla e
	rl d
	ld a, c
	rlca
	and a, $1e
	or a, e
	ld e, a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
.l249a:
	pop de
	pop bc
	pop hl
	pop af
	ret

; a=object id, bc=X, de=Y; bank preserved; returns slot low byte or $FF
SpawnObject:
	push hl
	ld h, a
	ld a, [$4000]
	push af
	ld a, h
	call SpawnObjectCore
	inc a
	jr nz, .l24ae
	ld l, $ff
.l24ae:
	pop af
	ld [$2000], a
	ld a, l
	pop hl
	ret

; as SpawnObject without saving the bank
SpawnObjectCore:
	push bc
	push de
	push af
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld d, $ff
.l24c2:
	ld a, [hl]
	cp a, d
	jr z, .l24ce
	add hl, bc
	dec e
	jr nz, .l24c2
	add sp, 6
	ld a, d
	ret
.l24ce:
	pop af
	push hl
	ld e, a
	ld a, $1f
	ld [$2000], a
	ld hl, $4001
	xor a, a
	sla e
	rla
	sla e
	rla
	ld d, a
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld a, l
	add a, $07
	ld l, a
	ld a, [de]
	call AllocSpriteTiles
	and a, a
	jr nz, .l24f5
	add sp, 4
	ld a, $ff
	ret
.l24f5:
	ld [hl+], a
	ld [hl+], a
	push de
	ld a, l
	swap a
	and a, $0e
IF !_JP
	add a, $b7
ELIF _JP
	add a, $b6
ENDC
	ld e, a
	ld d, $ff
	ld a, $7f
	ld [de], a
	inc e
	ld [de], a
	ld a, l
	and a, $e0
	ld l, a
	ld de, wTemp
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld [hl], a
	di
	pop de
	pop de
	pop bc
	add sp, -6
	ei
	ld a, l
	add a, $06
	ld l, a
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld a, $c0
	ld [hl+], a
	ld e, $0b
	xor a, a
.l2530:
	ld [hl+], a
	dec e
	jr nz, .l2530
	pop de
	add sp, 4
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, $1f
	ld [$2000], a
	inc de
	inc de
	ld a, [de]
	ld [hl+], a
	ld [hl], a
	xor a, a
	ld [hl-], a
	dec de
	ld a, [de]
	ld d, h
	ld e, l
	ld b, $00
	ld hl, $4001
	ld c, a
	add a, a
	add a, c
	ld c, a
	jr nc, .l2559
	inc b
.l2559:
	add hl, bc
	ld a, $03
	ld [$2000], a
	ld a, e
	and a, $e0
	ld e, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, c
	ld [$2000], a
	ld bc, hSpawnParam0
	jp hl

; clears DF28 when its slot was freed; Kiddy/Dixie in carrying states $19-$1f get state 0 with bit 7
CheckCarriedObjectGone:
	ld hl, wCarriedSlot
	ld a, [hl]
	inc a
	jr z, .l2581
	dec a
	ld e, a
	ld d, $c1
	ld a, [de]
	inc a
	ret nz
	dec a
	ld [hl], a
	ret
.l2581:
	ld l, $00
	ld a, [hl]
	and a, $fe
	ret nz
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $19
	ret c
	cp a, $20
	ret nc
	ld a, $80
	ld [hl], a
	ret

; frees slot hl, its sprite tiles and its SRAM spawned bit; counts down baddies left
DespawnObject:
	ld e, l
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $05
	jr nz, .l25b1
	ld a, [wDF00]
	and a, $fe
	jr z, .l25b1
	ld a, [wType5ObjectCount]
	and a, a
	jr z, .l25b1
	dec a
	ld [wType5ObjectCount], a
.l25b1:
	ld l, e
	ld e, l
	ld a, l
	add a, $17
	ld l, a
	bit 4, [hl]
	ld l, e
	jr z, .l25d9
	ld a, [wC5EC]
	cp a, $01
	jr z, .l25fe
	ld a, [wC5EE]
	and a, a
	jr z, .l25fe
	sub a, $01
	daa
	ld [wC5EE], a
	and a, a
	jr nz, .l25fe
	ld a, $0e
	ld [wSfxRequest2], a
	jr .l25fe
.l25d9:
	ld a, $0a
	ld [$0000], a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, [hl]
	ld b, a
	ld c, a
	and a, a
	ld a, [de]
	jr nz, .l25ed
	res 0, a
	jr .l25f7
.l25ed:
	rrca
	dec b
	jr nz, .l25ed
	res 0, a
	rlca
	dec c
	jr nz, .l25ed
.l25f7:
	ld [de], a
	xor a, a
	ld [$0000], a
	dec l
	dec l
.l25fe:
	ld a, $ff
	ld [hl], a
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	jp FreeSpriteTiles

; empties object, collectible, tile and spawn-queue tables, then spawns what is on screen
InitObjects:
	xor a, a
	ld [wPlayerFreezeTimer], a
	inc a
	ld [wInitialSpawn], a
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l261b:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l261b
	ld hl, wSpriteTileUnits
	ld e, $0c
	xor a, a
.l2626:
	ld [hl+], a
	dec e
	jr nz, .l2626
	ld hl, wCollectibles
	ld e, $14
	ld a, $ff
	ld bc, $0007
.l2634:
	ld [hl+], a
	add hl, bc
	dec e
	jr nz, .l2634
	ld hl, hObjectDistances
	ld e, $08
	ld a, $7f
.l2640:
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l2640
	ld hl, wSpawnQueueHead
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld a, $05
	ld [$2000], a
	call InitBonusTimerDisplay
	call SpawnInitialObjects
	xor a, a
	ld [wInitialSpawn], a
	ret

; runs the map scan across the start screen
SpawnInitialObjects:
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	push bc
	ld a, $08
.l2664:
	push af
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	sra d
	rr e
	sra d
	rr e
	ld a, e
	ld [wLastScanBlockY], a
	ld a, $01
	ld [wObjectScanPhase], a
	call ScanMapForObjects
	ld a, $08
.l2681:
	push af
	call ProcessSpawnQueue
	pop af
	dec a
	jr nz, .l2681
	ld hl, wDE87
	ld a, [hl]
	add a, $04
	ld [hl-], a
	ld a, [hl]
	adc a, $00
	ld [hl], a
	pop af
	dec a
	jr nz, .l2664
	pop bc
	ld hl, wBlockScrollY
	ld a, b
	ld [hl+], a
	ld [hl], c
	ret

; a=size class (0 none, 1 = 10 tiles, 2 = 20, 4 = 40); returns first tile number or 0
AllocSpriteTiles:
	push hl
	push bc
	push de
	and a, a
	jr nz, .l26ab
	ld a, $01
	jp .l272d
.l26ab:
	rra
	jr c, .l26cf
	rra
	jr nc, .l2702
	ld hl, wSpriteTileUnits
	ld e, $06
	ld d, $00
.l26b8:
	ld a, [hl+]
	and a, a
	jr nz, .l26c1
	ld a, [hl-]
	and a, a
	jr z, .l26ca
	inc l
.l26c1:
	inc l
	inc d
	inc d
	dec e
	jr nz, .l26b8
	xor a, a
	jr .l272d
.l26ca:
	ld a, $02
	ld [hl], a
	jr .l2725
.l26cf:
	ld hl, wSpriteTileUnits
	ld e, $06
	ld d, $00
.l26d6:
	ld a, [hl+]
	add a, [hl]
	dec a
	jr z, .l26f6
	inc l
	inc d
	inc d
	dec e
	jr nz, .l26d6
	ld hl, wSpriteTileUnits
	ld e, $06
	ld d, $00
.l26e8:
	ld a, [hl]
	and a, a
	jr z, .l26fd
	inc l
	inc l
	inc d
	inc d
	dec e
	jr nz, .l26e8
	xor a, a
	jr .l272d
.l26f6:
	dec l
	ld a, [hl]
	and a, a
	jr z, .l26fd
	inc l
	inc d
.l26fd:
	ld a, $01
	ld [hl], a
	jr .l2725
.l2702:
	ld hl, wSpriteTileUnits
	ld e, $04
	ld d, $00
.l2709:
	xor a, a
	add a, [hl]
	inc l
	add a, [hl]
	inc l
	add a, [hl]
	inc l
	add a, [hl]
	and a, a
	jr z, .l271d
	dec l
	inc d
	inc d
	dec e
	jr nz, .l2709
	xor a, a
	jr .l272d
.l271d:
	dec l
	ld a, $02
	ld [hl-], a
	dec l
	ld a, $04
	ld [hl], a
.l2725:
	ld hl, SpriteTileBases
	ld e, d
	ld d, $00
	add hl, de
	ld a, [hl]
.l272d:
	pop de
	pop bc
	pop hl
	ret

; first tile number of each ten-tile unit: $14,$1e..$82
SpriteTileBases:
	db $14, $1e, $28, $32, $3c, $46, $50, $5a, $64, $6e, $ec, $f6

; a=first tile number
FreeSpriteTiles:
	push hl
	push de
	push bc
	ld c, a
	ld e, $00
	ld hl, SpriteTileBases
	ld d, $0c
.l2748:
	ld a, [hl+]
	cp a, c
	jr z, .l2754
	inc e
	dec d
	jr nz, .l2748
	ld a, $ff
	jr .l2768
.l2754:
	ld d, $00
	ld hl, wSpriteTileUnits
	add hl, de
	ld a, [hl]
	and a, a
	jr nz, .l2762
	ld a, $ff
	jr .l2768
.l2762:
	ld d, a
	xor a, a
.l2764:
	ld [hl+], a
	dec d
	jr nz, .l2764
.l2768:
	pop bc
	pop de
	pop hl
	ret

; bc=X de=Y h=... adds the step in hl/DEBC/DEBD and resolves the floor
MoveObjectWithCollision:
	push hl
	push bc
	push de
	xor a, a
	ld [wSlopeType], a
	ld a, d
	ld [wMoveX], a
	ld a, e
	ld [wMoveY], a
	ld a, d
	ld d, h
	ld e, l
	ld l, a
	ld h, $00
	bit 7, l
	jr z, .l2786
	dec h
.l2786:
	add hl, bc
	ld b, h
	ld c, l
	ld a, [wCollisionFlags]
	bit 0, a
	jr z, .l27f2
	call CheckObjectFloor
	jp nc, MovePlayerWithCollision.l290f
	pop hl
	ld l, a
	push hl
	ld a, l
	bit 7, a
	jr z, .l27a0
	dec a
	cpl
.l27a0:
	cp a, $06
	jr c, .l27b8
	ld a, [wSlopeType]
	and a, a
	ld a, $e0
	ld [wSlopeType], a
	jr nz, .l27b8
	ld a, $e0
	ld [wSlopeType], a
	res 2, e
	jr .l27d0
.l27b8:
	res 2, e
	ld a, [wSlopeType]
	ld d, a
	bit 7, d
	jr z, .l27d8
	ld c, e
	rrc c
	ld a, [wMoveX]
	and a, a
	jr z, .l27d8
	xor a, c
	and a, $80
	jr nz, .l27d8
.l27d0:
	xor a, a
	pop hl
	ld l, a
	push hl
	set 2, e
	jr .l27d8
.l27d8:
	ld a, d
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wSlopeType], a
	sla e
	set 0, e
	ld a, e
	ld [wCollisionFlags], a
	jp MovePlayerWithCollision.l29a3
.l27f2:
	ld a, [wTileAttributes]
	bit 6, a
	jr nz, .l2803
	xor a, a
	ld [wCollisionFlags], a
	ld [wSlopeType], a
	jp MovePlayerWithCollision.l29a3
.l2803:
	ld a, [wMoveX]
	and a, a
	jr z, .l2819
	ld hl, $0008
	ld a, [wTemp]
	bit 0, a
	jr z, .l2816
IF !_JP
	ld hl, hTileAnimType
ELIF _JP
	ld hl, hFFF9
ENDC
.l2816:
	add hl, bc
	ld b, h
	ld c, l
.l2819:
	call GetCollisionCell
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	ld a, [hl+]
	ld [wSlopeType], a
	ld a, [hl+]
	and a, $f8
	ld [wCollisionFlags], a
	jp MovePlayerWithCollision.l29a3

; same for the player, with platform and ceiling handling
MovePlayerWithCollision:
	push hl
	push bc
	push de
	xor a, a
	ld [wOnPlatform], a
	ld a, $60
	ld [wFloorDistance], a
	xor a, a
	ld [wSlopeType], a
	ld a, [wCollisionFlags]
	bit 0, a
	jp z, .l2905
	ld a, d
	ld [wMoveX], a
	ld a, e
	ld [wMoveY], a
	ld a, d
	ld d, h
	ld e, l
	ld l, a
	ld h, $00
	bit 7, l
	jr z, .l285d
	dec h
.l285d:
	add hl, bc
	ld b, h
	ld c, l
	call CheckPlayerFloor
	jp nc, .l292c
	pop hl
	ld l, a
	push hl
	ld a, l
	bit 7, a
	jr z, .l2870
	dec a
	cpl
.l2870:
	ld d, a
	ld a, [wDF00]
	cp a, $07
	ld a, d
	jr nz, .l2885
	cp a, $0a
	jr nc, .l28bc
	res 2, e
	ld a, [wSlopeType]
	ld d, a
	jr .l28a2
.l2885:
	cp a, $06
	jr nc, .l28bc
	res 2, e
	ld a, [wSlopeType]
	ld d, a
	bit 7, d
	jr z, .l28a2
	ld c, e
	rrc c
	ld a, [wMoveX]
	xor a, c
	and a, $80
	jr nz, .l28a2
	set 2, e
	jr .l28a2
.l28a2:
	ld a, d
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wSlopeType], a
	sla e
	set 0, e
	ld a, e
	ld [wCollisionFlags], a
	jp .l29a3
.l28bc:
	pop hl
	ld h, $00
	ld a, [wMoveY]
	ld l, a
	push hl
	di
	pop hl
	pop bc
	pop de
	add sp, -6
	ei
	ld a, [wTileAttributes]
	push af
	call CheckPlayerFloor
	pop bc
	jr c, .l28e3
	ld a, b
	and a, $60
	jr z, .l2934
	ld a, b
	set 2, a
	ld [wTileAttributes], a
	jp .l2934
.l28e3:
	pop hl
	ld l, a
	push hl
	set 2, e
	ld a, [wSlopeType]
	ld d, a
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wSlopeType], a
	sla e
	set 0, e
	ld a, e
	ld [wCollisionFlags], a
	jp .l29a3
.l2905:
	xor a, a
	ld [wSlopeType], a
	ld [wCollisionFlags], a
	jp .l29a3
.l290f:
	ld a, [wSlopeType]
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wSlopeType], a
	ld a, [wTileAttributes]
	rrca
	and a, $7c
	ld [wCollisionFlags], a
	jp .l29a3
.l292c:
	ld a, [wTileAttributes]
	res 2, a
	ld [wTileAttributes], a
.l2934:
	ld a, [wSlopeType]
	srl e
	rra
	srl e
	rra
	rra
	rra
	rra
	and a, $1f
	ld [wSlopeType], a
	ld a, [wTileAttributes]
	rrca
	and a, $7e
	ld [wCollisionFlags], a
	ld a, [wPlatformTimer]
	and a, a
	jr z, .l29a3
	pop hl
	pop bc
	pop de
	bit 7, l
	jr nz, .l29a6
	push hl
	ld h, $c1
	ld a, [wPlatformSlot]
	add a, $0b
	ld l, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, [hl+]
	cp a, $2a
	jr nz, .l2990
	dec de
	dec de
	dec de
	dec de
	dec de
	ld a, [wForwardInput]
	and a, $30
	jr nz, .l2990
	xor a, a
	ld [wSlopeType], a
	ld [wFloorDistance], a
	ld a, $01
	ld [wCollisionFlags], a
	ld [wOnPlatform], a
	pop hl
	ld a, h
	ret
.l2990:
	xor a, a
	ld [wSlopeType], a
	ld [wFloorDistance], a
	ld a, $01
	ld [wCollisionFlags], a
	ld [wOnPlatform], a
	pop hl
	ld a, h
	jr .l29b1
.l29a3:
	pop hl
	pop bc
	pop de
.l29a6:
	ld a, h
	ld h, $00
	bit 7, l
	jr z, .l29ae
	dec h
.l29ae:
	add hl, de
	ld d, h
	ld e, l
.l29b1:
	ld h, $00
	ld l, a
	bit 7, a
	jr z, .l29b9
	dec h
.l29b9:
	add hl, bc
	ld b, h
	ld c, l
	ret

; looks up to 5 cells; carry = position must be corrected by a
CheckPlayerFloor:
	ld a, [wFlatFloorMode]
	and a, a
	jp nz, UseFlatFloor
	call GetCollisionCell
	and a, a
	jr z, .l29fa
	ld e, a
	xor a, a
	ld [wTileAttributes], a
	ld [wCollisionFlags], a
	ld [wSlopeType], a
	ld a, e
	cp a, $02
	jr z, .l29e5
	cp a, $03
	jr z, .l29f4
	ld a, $0b
	ld de, $f000
	scf
	ret
.l29e5:
	ld a, $02
	ld [wPlayerLeaving], a
	ld a, [wPosInBlockY]
	dec a
	cpl
	ld de, $1000
	scf
	ret
.l29f4:
	ld de, $0000
	scf
	ccf
	ret
.l29fa:
	push hl
	ld a, [wLevelHeight]
	sub a, e
	ld e, a
	ld a, [wLevelWidth]
	dec a
	cpl
	add a, c
	ld c, a
	jr c, .l2a0a
	dec b
.l2a0a:
	inc e
	ld hl, wCollisionColumn
	ld d, $05
.l2a10:
	ld a, [bc]
	ld [hl+], a
	dec e
	jr z, .l2a23
	ld a, [wLevelWidth]
	add a, c
	ld c, a
	ld a, $00
	adc a, b
	ld b, a
	dec d
	jr nz, .l2a10
	jr .l2a2a
.l2a23:
	dec d
	jr z, .l2a2a
.l2a26:
	ld [hl+], a
	dec d
	jr nz, .l2a26
.l2a2a:
	pop hl
	ld bc, wCastIndex
	push bc
	ld a, [bc]
	and a, $7f
	push hl
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	inc hl
	ld a, [hl]
	ld [wTileAttributes], a
	pop hl
	inc bc
	push hl
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	inc hl
	ld a, [hl]
	ld [wTileAttrCentre], a
	pop hl
	dec bc
	ld a, [wTileAttributes]
	bit 1, a
	jr z, .l2a5b
	xor a, a
	jr .l2a5e
.l2a5b:
	dec bc
	ld a, $e0
.l2a5e:
	push af
	call GetFloorHeight
	jr c, .l2a73
.l2a64:
	inc bc
	pop af
	add a, $20
	cp a, $60
	jr nz, .l2a5e
	ld a, $60
	ld [wFloorDistance], a
	jr .l2ab0
.l2a73:
	di
	push bc
	add sp, 2
	ld b, a
	pop af
	add a, b
	ld b, a
	ld a, [wPosInBlockY]
	ld c, a
	ld a, b
	sub a, c
	ld [wFloorDistance], a
	bit 2, e
	jr z, .l2a96
	bit 7, a
	jr z, .l2a96
	cp a, $fc
	jr nc, .l2a96
	add sp, -4
	pop bc
	ei
	jr .l2a64
.l2a96:
	ei
	push de
	ld b, a
	ld a, d
	and a, $e0
	ld [wSlopeType], a
	ld a, [wMoveY]
	ld d, a
	ld a, b
	dec a
	sub a, d
	pop de
	bit 7, a
	jr z, .l2ab0
	ld a, b
	dec a
	pop bc
	scf
	ret
.l2ab0:
	pop bc
	push bc
	call GetCeilingHeight
	jr nc, .l2aba
	pop bc
	jr .l2aca
.l2aba:
	pop bc
	dec bc
	call GetCeilingHeight
	jr nc, .l2ac5
	sub a, $20
	jr .l2aca
.l2ac5:
	ld a, $01
	scf
	ccf
	ret
.l2aca:
	ld b, a
	ld a, [wPosInBlockY]
	ld c, a
	ld a, b
	sub a, c
	ld b, a
	ld a, d
	and a, $e0
	ld [wSlopeType], a
	ld a, [wMoveY]
	sub a, b
	bit 7, a
	jr z, .l2ae3
	ld a, b
	scf
	ret
.l2ae3:
	scf
	ccf
	ret

; 3-cell version for objects
CheckObjectFloor:
	ld a, [wFlatFloorMode]
	and a, a
	jp nz, UseFlatFloor
	call GetCollisionCell
	and a, a
	jr z, .l2b28
	ld e, a
	xor a, a
	ld [wTileAttributes], a
	ld [wCollisionFlags], a
	ld [wSlopeType], a
	ld a, e
	cp a, $02
	jr z, .l2b18
	cp a, $03
	jr z, .l2b22
	pop de
	pop hl
	ld h, $00
	push hl
	push de
	xor a, a
	ld [wMoveX], a
	ld a, $06
	ld de, $f000
	scf
	ret
.l2b18:
	ld a, [wPosInBlockY]
	dec a
	cpl
	ld de, $1000
	scf
	ret
.l2b22:
	ld de, $0000
	scf
	ccf
	ret
.l2b28:
	push hl
	ld a, [wLevelHeight]
	sub a, e
	ld e, a
	ld a, [wLevelWidth]
	dec a
	cpl
	add a, c
	ld c, a
	jr c, .l2b38
	dec b
.l2b38:
	inc e
	ld hl, wCollisionColumn
	ld d, $03
.l2b3e:
	ld a, [bc]
	ld [hl+], a
	dec e
	jr z, .l2b51
	ld a, [wLevelWidth]
	add a, c
	ld c, a
	ld a, $00
	adc a, b
	ld b, a
	dec d
	jr nz, .l2b3e
	jr .l2b58
.l2b51:
	dec d
	jr z, .l2b58
.l2b54:
	ld [hl+], a
	dec d
	jr nz, .l2b54
.l2b58:
	ld bc, wCollisionColumn
	pop hl
	call GetFloorHeight
	jr nc, .l2b65
	sub a, $20
	jr .l2b7d
.l2b65:
	inc bc
	call GetFloorHeight
	jr c, .l2b7d
	inc bc
	call GetFloorHeight
	jr nc, .l2b75
	add a, $20
	jr .l2b7d
.l2b75:
	ld a, $20
	ld [wFloorDistance], a
	scf
	ccf
	ret
.l2b7d:
	ld b, a
	ld a, [wPosInBlockY]
	ld c, a
	ld a, b
	sub a, c
	ld [wFloorDistance], a
	bit 2, e
	jr z, .l2b93
	bit 7, a
	jr z, .l2b93
	cp a, $fc
	jr c, .l2ba9
.l2b93:
	ld b, a
	ld a, d
	and a, $e0
	ld [wSlopeType], a
	ld a, [wMoveY]
	ld d, a
	ld a, b
	dec a
	sub a, d
	bit 7, a
	jr z, .l2ba9
	ld a, b
	dec a
	scf
	ret
.l2ba9:
	scf
	ccf
	ret

; C5B9 set: treat the ground as flat, no map lookup
UseFlatFloor:
	xor a, a
	ld [wSlopeType], a
	ld [wTileAttributes], a
	ld a, $01
	ld [wFloorDistance], a
	ld a, $01
	ld [wCollisionFlags], a
	ld a, l
	pop bc
	pop hl
	ld l, $00
	push hl
	jp MovePlayerWithCollision.l29a3

; bc,de position -> bc=map cell, hl=collision property table; a=0 ok, 1 side, 2 below, 3 above
GetCollisionCell:
	ld a, c
	and a, $1f
	ld [wPosInBlockX], a
	ld a, e
	and a, $1f
	ld [wPosInBlockY], a
	sra b
	rr c
	sra b
	rr c
	sra b
	rr c
	ld a, b
	rra
	rr c
	rra
	rr c
	ld b, $00
	ld a, c
	cp a, $01
	jr z, .l2c48
.l2bec:
	ld a, [wLevelWidth]
	dec a
	cp a, c
	jr z, .l2c52
.l2bf3:
	bit 7, d
	jr nz, .l2c5f
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	ld a, d
	rra
	rr e
	rra
	rr e
	ld d, $00
	ld a, [wLevelHeight]
	add a, $02
	cp a, e
	jr z, .l2c5c
	jr c, .l2c5f
	sub a, $02
	cp a, e
	jr z, .l2c1d
	jr nc, .l2c1f
.l2c1d:
	ld e, a
	dec e
.l2c1f:
	ld a, e
	and a, a
	jr z, .l2c5f
	ld hl, wMapRowPointers
	add hl, de
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	push bc
	ld hl, wBlockCollision
	ld a, [hl+]
	ld [$2000], a
	ld [wTemp2], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [wPosInBlockX]
	bit 4, a
	jr z, .l2c45
	inc hl
	inc hl
.l2c45:
	pop bc
	xor a, a
	ret
.l2c48:
	ld a, [wPosInBlockX]
	bit 4, a
	jr nz, .l2bec
	ld a, $01
	ret
.l2c52:
	ld a, [wPosInBlockX]
	bit 4, a
	jr z, .l2bf3
	ld a, $01
	ret
.l2c5c:
	ld a, $02
	ret
.l2c5f:
	ld a, $03
	ret

; height in the cell from slope table 1f:4200; carry = solid here; ignores ceiling cells
GetFloorHeight:
	push hl
	ld a, [wTemp2]
	ld [$2000], a
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	ld a, [hl+]
	ld e, [hl]
	and a, a
	jr z, .l2cac
	bit 1, [hl]
	jr nz, .l2cac
	ld d, a
	ld a, [wPosInBlockX]
	and a, $0f
	bit 0, e
	jr z, .l2c88
	cpl
	add a, $10
.l2c88:
	ld l, a
	ld a, d
	rra
	and a, $70
	add a, l
	ld l, a
	ld h, $42
	ld a, $1f
	ld [$2000], a
	ld a, d
	and a, $1f
	add a, a
	add a, a
	sub a, $40
	add a, [hl]
	cpl
	add a, $21
	jr nc, .l2cac
	bit 5, a
	jr z, .l2ca9
	ld a, $20
.l2ca9:
	pop hl
	scf
	ret
.l2cac:
	pop hl
	scf
	ccf
	ret

; same for cells with property bit 1 set
GetCeilingHeight:
	push hl
	ld a, [wTemp2]
	ld [$2000], a
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	ld a, [hl+]
	ld e, [hl]
	and a, a
	jr z, .l2cfa
	bit 1, [hl]
	jr z, .l2cfa
	ld d, a
	ld a, [wPosInBlockX]
	and a, $0f
	bit 0, e
	jr z, .l2cd6
	cpl
	add a, $10
.l2cd6:
	ld l, a
	ld a, d
	rra
	and a, $70
	add a, l
	ld l, a
	ld h, $42
	ld a, $1f
	ld [$2000], a
	ld a, d
	and a, $1f
	add a, a
	add a, a
	sub a, $40
	add a, [hl]
	bit 7, a
	jr z, .l2cf1
	xor a, a
.l2cf1:
	cp a, $20
	jr c, .l2cf8
	ld a, $20
	scf
.l2cf8:
	pop hl
	ret
.l2cfa:
	pop hl
	scf
	ccf
	ret

; property byte of the centre cell and its neighbours to DEC3-DEC9
GetSurroundingAttributes:
	push de
	ld a, c
	and a, $1f
	ld [wPosInBlockX], a
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra b
	rr c
	sra b
	rr c
	sra b
	rr c
	di
	push bc
	push de
	call GetMapCellAddress
	ld b, h
	ld c, l
	ld hl, wBlockCollision
	ld a, [hl+]
	ld [$2000], a
	ld [wTemp2], a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, [wPosInBlockX]
	bit 4, a
	jr z, .l2d3b
	inc hl
	inc hl
.l2d3b:
	dec bc
	call GetCellAttribute
	ld [wTileAttrLeft], a
	inc bc
	call GetCellAttribute
	ld [wTileAttrCentre], a
	inc bc
	call GetCellAttribute
	ld [wTileAttrRight], a
	push bc
	push hl
	add sp, 4
	pop de
	pop bc
	ld hl, $0004
	add hl, de
	ld d, h
	ld e, l
	call GetMapCellAddress
	ld b, h
	ld c, l
	add sp, -8
	pop hl
	call GetCellAttribute
	ld [wTileAttrBelow], a
	pop bc
	add sp, 4
	dec bc
	ld a, [wLevelWidth]
	dec a
	cpl
	add a, c
	ld c, a
	jr c, .l2d78
	dec b
.l2d78:
	call GetCellAttribute
	ld [wTileAttrAbove], a
	inc bc
	call GetCellAttribute
	ld [wTileAttrAboveRight], a
	dec bc
	dec bc
	call GetCellAttribute
	ld [wTileAttrAboveLeft], a
	ld hl, wTileAttrCentre
	ld a, [hl]
	inc hl
	ld b, [hl]
	inc hl
	ld c, [hl]
	pop de
	ei
	ret

; property byte of cell bc
GetCellAttribute:
	push hl
	ld a, [bc]
	and a, $7f
	add a, a
	ld e, a
	ld d, $00
	add hl, de
	add hl, de
	inc hl
	ld a, [hl]
	pop hl
	ret

; moves waiting C0B0 entries into the VRAM transfer queue
ProcessSpriteTileQueue:
	ld hl, wSpriteQueueCursor
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, $08
	ld [wTemp2], a
.l2db1:
	ld a, [hl]
	and a, a
	jr z, .l2de3
	rla
	jr nc, .l2dbf
	ld hl, wObjectSprites
	ld a, [hl]
	and a, a
	jr z, .l2de3
.l2dbf:
	push hl
	inc hl
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	ld [wDEB8], a
	swap a
	ld c, a
	and a, $0f
	or a, $80
	ld b, a
	ld a, c
	and a, $f0
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	call QueueTileTransfer
	and a, a
	jr z, .l2de1
	pop hl
	jr .l2df0
.l2de1:
	pop hl
	ld [hl], a
.l2de3:
	ld bc, $0006
	add hl, bc
	ld a, [wTemp2]
	dec a
	ld [wTemp2], a
	jr nz, .l2db1
.l2df0:
	ld a, h
	ld [wSpriteQueueCursor], a
	ld a, l
	ld [wDEB6], a
	ret

; sets scroll and draws the first 19 map rows
DrawInitialMap:
	xor a, a
	ld [wCameraLookahead], a
	ld a, [wDE81]
	ldh [rSCX], a
	ld a, [wDE83]
	ldh [rSCY], a
IF !_JP
	call BuildMapDrawRoutines
ELIF _JP
	ld a, $05
	ld [$2000], a
	call BuildMapDrawRoutines_JP
ENDC
	ld a, $05
	ld [$2000], a
	call CalcCameraTiles
	ld hl, wBlockScrollX
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld hl, wBlockScrollY
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld hl, wLastBlockScrollX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wLastBlockScrollY
	ld a, d
	ld [hl+], a
	ld [hl], e
	dec bc
	dec de
	ld a, $13
.l2e2e:
	push af
	push de
	push bc
IF !_JP
	call FetchMapRow
ELIF _JP
	call FetchMapRowTilesGBC
ENDC
	call PatchRowDrawRoutine
	call wRowDrawCode
IF _JP
	pop bc
	pop de
	push de
	push bc
	call FetchMapRowAttributes
	call PatchRowDrawRoutine
	ld hl, wRowDrawSource
	ld a, $a9
	ld [hl+], a
	ld a, $df
	ld [hl], a
	ld a, $01
	ldh [rVBK], a
	call wRowDrawCode
	ld a, $00
	ldh [rVBK], a
	ld hl, wRowDrawSource
	ld a, $d8
	ld [hl+], a
	ld a, $db
	ld [hl], a
ENDC
	pop bc
	pop de
	inc de
	pop af
	dec a
	jr nz, .l2e2e
	ret

; sets the address and the tilemap-wrap jump in the column (even frame) or row routine
PatchMapDrawRoutine:
	ld hl, wDE9E
	bit 0, [hl]
	jp nz, PatchRowDrawRoutine
	ld a, [wStripRow]
	ld b, a
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	rla
	rl d
	ld e, a
	ld a, [wStripColumn]
	ld l, a
	ld h, $98
	add hl, de
	ld a, h
	ld [wDD88], a
	ld a, l
	ld [wDD87], a
	ld a, $20
	sub a, b
	cp a, $13
	jr c, .l2e73
	ld a, $12
.l2e73:
	add a, a
	add a, a
	ld hl, wDD89
	ld c, a
	ld b, $00
	add hl, bc
	ld a, $21
	ld [hl+], a
	ld a, [wStripColumn]
	ld [hl+], a
	ld a, $98
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ret
IF !_JP

; undoes the wrap patch for the column routine
RestoreMapDrawRoutine:
	ld hl, wDE9E
	bit 0, [hl]
	jp nz, RestoreRowDrawRoutine
	ld a, [wStripRow]
	ld b, a
	ld a, $20
	sub a, b
	cp a, $13
	jr c, .l2e9e
	ld a, $12
.l2e9e:
	add a, a
	add a, a
	ld hl, wDD89
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, ColumnDrawStep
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
	ret

; code template
ColumnDrawStep:
	db $0a, $0c, $77, $19

; code template
ColumnDrawHeader:
	db $11, $20, $00, $01, $d8, $db, $21, $00, $00
ENDC

; row half of PatchMapDrawRoutine
PatchRowDrawRoutine:
	ld a, [wStripRow]
	swap a
	ld e, a
	and a, $0f
	ld d, a
	ld a, e
	and a, $f0
	rla
	rl d
	ld e, a
	ld a, [wStripColumn]
	ld b, a
	ld l, a
	ld h, $98
	add hl, de
	ld a, h
	ld [wDC87], a
	ld a, l
	ld [wDC86], a
	ld a, $20
	sub a, b
	cp a, $17
	jr c, .l2eed
	ld a, $16
.l2eed:
	ld b, a
	add a, a
	add a, b
	ld hl, wDC88
	ld c, a
	ld b, $00
	add hl, bc
	ld a, $21
	ld [hl+], a
	ld a, [wDC86]
	and a, $e0
	ld [hl+], a
	ld a, [wDC87]
	ld [hl+], a
	ret
IF !_JP

; row half of RestoreMapDrawRoutine
RestoreRowDrawRoutine:
	ld a, [wStripColumn]
	ld b, a
	ld a, $20
	sub a, b
	cp a, $17
	jr c, .l2f12
	ld a, $16
.l2f12:
	ld b, a
	add a, a
	add a, b
	ld hl, wDC88
	ld c, a
	ld b, $00
	add hl, bc
	ld bc, RowDrawStep
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ret

; code template
RowDrawStep:
	db $0a, $0c, $22

; code template
RowDrawHeader:
	db $1e, $e0, $01, $d8, $db, $21, $00, $00

; writes the unrolled row (DC80, 23 tiles) and column (DD80, 19 tiles) copy code to WRAM
BuildMapDrawRoutines:
	ld hl, wRowDrawCode
	ld bc, RowDrawHeader
	ld e, $08
.l2f3c:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l2f3c
	ld e, $17
.l2f44:
	ld bc, RowDrawStep
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	dec e
	jr nz, .l2f44
	ld a, $c9
	ld [hl+], a
	ld hl, wColumnDrawCode
	ld bc, ColumnDrawHeader
	ld e, $09
.l2f5d:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l2f5d
	ld e, $13
.l2f65:
	ld bc, ColumnDrawStep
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
	ld [hl+], a
	dec e
	jr nz, .l2f65
	ld a, $c9
	ld [hl+], a
	ret

; calls DC80 or DD80 when DE8E says a strip is pending
RunMapDrawRoutine:
	ld a, [wStripPending]
ELIF _JP

; row half of RestoreMapDrawRoutine
RestoreRowDrawRoutine:
	ld a, [wStripPending]
ENDC
	and a, a
	ret z
	ld hl, wDE9E
	bit 0, [hl]
	jp nz, wRowDrawCode
	jp wColumnDrawCode
IF !_JP

; bc=tile X, de=tile Y: expands 6 metatiles to 24 tiles at DBD8
FetchMapColumn:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wStripRow], a
	ld a, c
	and a, $1f
	ld [wStripColumn], a
	call GetMapCellAddress
	pop de
	pop bc
	ld a, c
	and a, $03
	ld d, a
	ld a, e
	and a, $03
	dec a
	cpl
	ld bc, wMapStrip
	add a, c
	ld c, a
	ld e, $06
	ld a, [wMetatileBank]
	ld [$2000], a
.l2fb3:
	ld a, [hl]
	and a, $7f
	push hl
	ld hl, wMetatilePlanes
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	pop hl
	ld a, [wLevelWidth]
	add a, l
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l2fb3
	ret

; expands 7 metatiles to 28 tiles at DBD8
FetchMapRow:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wStripRow], a
	ld a, c
	and a, $1f
	ld [wStripColumn], a
	call GetMapCellAddress
	pop de
	pop bc
	ld a, e
	and a, $03
	add a, a
	add a, a
	ld d, a
	ld a, c
	and a, $03
	dec a
	cpl
	ld bc, wMapStrip
	add a, c
	ld c, a
	ld e, $07
	ld a, [wMetatileBank]
	ld [$2000], a
.l3016:
	ld a, [hl+]
	and a, $7f
	push hl
	ld hl, wMetatilePlanes
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	pop hl
	dec e
	jr nz, .l3016
	ret
ENDC

; bc,de tile coordinates -> hl map cell
GetMapCellAddress:
	ld a, b
	rra
	rr c
	rra
	rr c
	ld b, $00
	ld a, d
	rra
	rr e
	rra
	rr e
	ld d, $00
	ld hl, wMapRowPointers
	add hl, de
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ret

; a=level id, or bonus id with bit 7: reads the header and loads map, tiles, objects, music
LoadStage:
	bit 7, a
	jr nz, .l306b
	add a, a
	ld c, a
	ld b, $00
	ld a, $10
	ld [$2000], a
	ld hl, $4001
	xor a, a
	ld [wInBonusStage], a
	jr .l307e
.l306b:
	and a, $7f
	add a, a
	ld c, a
	ld b, $00
	ld a, $01
	ld [wInBonusStage], a
	ld a, $10
	ld [$2000], a
	ld hl, BonusHeaderPointersPtr
.l307e:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	push hl
	call LoadMap
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl]
	push hl
	push af
	call LoadMetatilePointers
	pop af
IF _JP
	push af
	call LoadTilesetColorPointers
	pop af
ENDC
	ld hl, MetatileSetAnimTypes
	ld c, a
	ld b, $00
	add hl, bc
	ld a, $1f
	ld [$2000], a
	ld a, [hl]
	ldh [hTileAnimType], a
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	push hl
	push af
	call LoadTileset
	pop af
	ld b, a
	ld a, $1f
	ld [$2000], a
	ld hl, TilesetObjectYOffsets
	ld e, b
	ld d, $00
	add hl, de
	ld a, [hl]
	ldh [hDefaultObjectY], a
IF !_JP
	ldh a, [hFFA6]
	add a, $06
ELIF _JP
	ld hl, wLevelBGPalettePtr
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
ENDC
	ld b, a
IF !_JP
	ld a, $04
	ld [$2000], a
	call SendSGBPalette
ELIF _JP
	ld a, [hl]
	ld l, c
	ld h, b
	call SetBGPalettePointer
ENDC
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	push hl
	call LoadObjectLayout
	pop hl
	xor a, a
	ldh [hWaterSplitEnabled], a
	dec a
	ldh [hWaterOffset], a
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	ld [wLevelProperties], a
	bit 6, a
	jr z, .l30f8
	ld a, $01
	ldh [hWaterSplitEnabled], a
.l30f8:
	ld a, $10
	ld [$2000], a
	ld a, [wMusicOffsetFlag]
	and a, a
	jr z, .l310c
	xor a, a
	ld [wMusicOffsetFlag], a
	ld a, [hl+]
	add a, $14
	jr .l310d
.l310c:
	ld a, [hl+]
.l310d:
	push hl
	call PlayMusic
	pop hl
	ld a, $10
	ld [$2000], a
	ld a, [hl+]
	ld [wWaterRow], a
	inc a
	jr z, .l3140
	push hl
	ld a, $1f
	ld [$2000], a
IF !_JP
	ld bc, BubbleTile_SGB
	ldh a, [hPlainGameBoy]
	and a, a
	jr z, .l312f
ENDC
	ld bc, BubbleTile_DMG
.l312f:
	ld hl, $8e10
	ld d, $01
	call CopyTiles
	ld hl, $8e00
	ld d, $02
	call ClearMemory8
	pop hl
.l3140:
	ld a, $10
	ld [$2000], a
	ldh a, [hWaterSplitEnabled]
	and a, a
	jr z, .l3151
	ld a, [hl+]
	ldh [hWaterOffset], a
	ld a, $ff
	jr .l3152
.l3151:
	ld a, [hl+]
.l3152:
	ld [wParticleType], a
	inc a
	jr z, .l3162
	push hl
	ld hl, $8e10
	ld d, $02
	call ClearMemory8
	pop hl
.l3162:
	ld a, $10
	ld [$2000], a
	ld bc, wStartPositions
	ld a, [wInBonusStage]
	and a, a
	jr nz, .l3190
	ld e, $10
.l3172:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec e
	jr nz, .l3172
	call ReadPitHeight
	ld hl, wBonusStageIds
	ld c, $00
	ld d, $03
.l3182:
	ld a, [hl+]
	bit 7, a
	jr nz, .l3188
	inc c
.l3188:
	dec d
	jr nz, .l3182
	ld a, c
	ldh [hBonusCount], a
	jr LoadBananaTiles
.l3190:
	inc hl
	inc hl
	inc hl
	ld e, $02
.l3195:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec e
	jr nz, .l3195
	call ReadPitHeight
	ld h, b
	ld l, c
	xor a, a
	ld e, $0b
.l31a3:
	ld [hl+], a
	dec e
	jr nz, .l31a3
	ld a, [wC5EC]
	cp a, $01
	jr nz, LoadBananaTiles
	ld hl, hFFAB
	ld a, [hl]
	ldh [hSavedBananas], a
	xor a, a
	ld [hl], a
	ld a, $1f
	ld [$2000], a
	ld bc, BonusStarTiles
	ld hl, $8780
	ld d, $08
	jp CopyTiles

LoadBananaTiles:
	ld a, $1f
	ld [$2000], a
	ld bc, BananaTiles
	ld hl, $8780
	ld d, $08
	jp CopyTiles

; big-endian word to DF63/64
ReadPitHeight:
	ld a, [hl+]
	ld [wLevelBottom], a
	ld a, [hl+]
	ld [wLevelBottomLo], a
	ret

; header +7..+9: type, BCD time, BCD count
LoadBonusRules:
	and a, $7f
	add a, a
	ld c, a
	ld b, $00
	ld a, $10
	ld [$2000], a
	ld hl, BonusHeaderPointersPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld bc, $0007
	add hl, bc
	ld a, [hl+]
	ld [wC5EC], a
	ld a, [hl+]
	ld [wC5ED], a
	ld a, [hl+]
	ld [wC5EE], a
	ret

; dead code: far pointer from 10:4009 to DF74-76
UnusedLoadObjectSetPointer:
	push af
	ld hl, $4009
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call GetFarPointer
	ld bc, wUnusedObjectSetPointer
	ld [bc], a
	inc bc
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ret

; replaces each object cell of the map with layout[id*3] with bit 7 set and saves the id in the SRAM list
LoadObjectLayout:
	push af
	ld hl, $400b
	ld a, [wInBonusStage]
	and a, a
	jr z, .l322a
	ld hl, BonusObjectLayoutPointersPtr
.l322a:
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call GetFarPointer
	ld bc, wLevelObjects
	ld [bc], a
	inc bc
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld a, $0a
	ld [$0000], a
	ld b, h
	ld c, l
	ld hl, sA400
.l3247:
	ld a, [hl+]
	cp a, $ff
	jr z, .l3268
	ld d, a
	ld a, [hl]
	ld e, a
	dec hl
	ld [hl+], a
	ld a, [de]
	and a, $7f
	ld [hl+], a
	inc hl
	push hl
	push bc
	ld h, b
	ld l, c
	ld c, a
	ld b, $00
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hl]
	or a, $80
	pop bc
	pop hl
	ld [de], a
	jr .l3247
.l3268:
	xor a, a
	ld [$0000], a
	ret

; decompresses the map, builds row pointers (C600), object list (SRAM A400) and page index (DB80)
LoadMap:
	push af
	ld hl, LevelMapPointersPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call GetFarPointer
	push af
	ld a, [hl+]
	ld [wLevelWidth], a
	ld e, a
	ld d, $00
	ld a, [hl+]
	ld [wLevelHeight], a
	add a, $04
	ld c, a
	ld b, $00
	push hl
	ld hl, wMapRowPointers
	add hl, bc
	add hl, bc
	ld bc, wMapRowPointers
	ld a, [wLevelHeight]
.l3297:
	push af
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	inc bc
	add hl, de
	pop af
	dec a
	jr nz, .l3297
	ld h, b
	ld l, c
	dec hl
	dec hl
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld d, $04
.l32ad:
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	dec d
	jr nz, .l32ad
	pop de
	pop af
	push hl
	call DecompressMap
	xor a, a
	ld [hl+], a
	ld a, $ff
	ld [hl], a
	ld b, d
	ld c, e
	ld a, [bc]
	cp a, $e0
	jr nz, .l32c7
	inc bc
.l32c7:
	pop hl
	ld de, sA400
	ld a, $0a
	ld [$0000], a
.l32d0:
	ld a, [hl+]
	bit 7, a
	jr z, .l32d0
	inc a
	jr z, .l32e8
	dec hl
	ld a, [bc]
	inc bc
	ld [hl], a
	ld a, h
	ld [de], a
	inc de
	ld a, l
	ld [de], a
	inc de
	xor a, a
	ld [de], a
	inc de
	inc hl
	jr .l32d0
.l32e8:
	ld a, $ff
	ld [de], a
	ld hl, sA400
	ld de, wMapObjectIndex
	ld c, $00
	ld b, $c6
.l32f5:
	ld a, [hl]
	cp a, $ff
	jr z, .l3314
	cp a, b
	jr z, .l3303
	inc b
	ld a, c
	ld [de], a
	inc de
	jr .l32f5
.l3303:
	ld a, c
	ld [de], a
	inc de
.l3306:
	ld a, [hl+]
	inc hl
	inc hl
	inc c
	cp a, b
	jr z, .l3306
	dec c
	inc b
	dec hl
	dec hl
	dec hl
	jr .l32f5
.l3314:
	xor a, a
	ld [$0000], a
	ret

; 10:4007 record of 6 bytes to DBD0-D2 and DF77-79
LoadMetatilePointers:
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
	ld hl, LevelMetatilePointersPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld bc, wMetatilePlanes
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld bc, wBlockCollision
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ret

; decompresses tileset a to $9000
LoadTileset:
	push af
	ld hl, LevelTilesetPointersPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld d, $10
	pop af
	call GetFarPointer
	ld de, $9000
	jp DecompressTiles

; hl=table of 3-byte bank,hi,lo in bank d, a=index -> a=bank, hl=address, bank selected
GetFarPointer:
	push bc
	ld b, a
	add a, a
	add a, b
	ld b, $00
	jr nc, .l335c
	inc b
.l335c:
	ld c, a
	add hl, bc
	ld a, d
	ld [$2000], a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, d
	ld [$2000], a
	pop bc
	ret

ClearSpriteTileQueue:
	xor a, a
	ld [wDEB7], a
	ld e, $08
	ld hl, wObjectSprites
	ld a, h
	ld [wSpriteQueueCursor], a
	ld a, l
	ld [wDEB6], a
	ld bc, $0006
	xor a, a
.l3382:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l3382
	dec a
	ld [hl], a
	ret

; per-frame: scroll, prepare transfers, wait for the HUD line, copy to VRAM, draw map strip
UpdateScreen:
	ld a, $05
	ld [$2000], a
	call ScrollMapEdge
	call PatchMapDrawRoutine
	call PatchTransferCode
	call FlushAtHudLineScrolled
IF !_JP
	call RunMapDrawRoutine
ELIF _JP
	call RestoreRowDrawRoutine
	call PatchMapDrawRoutine
	ld hl, wDE9E
	bit 0, [hl]
	ld hl, wRowDrawSource
	jr nz, .l3263_jp
	ld hl, wColumnDrawSource
.l3263_jp:
	ld a, $a9
	ld [hl+], a
	ld a, $df
	ld [hl], a
	ld a, $01
	ldh [rVBK], a
	call RestoreRowDrawRoutine
	ld a, $00
	ldh [rVBK], a
	ld hl, wDE9E
	bit 0, [hl]
	ld hl, wRowDrawSource
	jr nz, .l3281_jp
	ld hl, wColumnDrawSource
.l3281_jp:
	ld a, $d8
	ld [hl+], a
	ld a, $db
	ld [hl], a
ENDC
	ld a, [wDE81]
	ldh [rSCX], a
	ld a, [wDE83]
	ldh [rSCY], a
	ld a, $05
	ld [$2000], a
	call UpdateHUD
	call UpdateWaterlinePalette
	call ClearTransferQueue
IF !_JP
	call RestoreMapDrawRoutine
ELIF _JP
	ld a, $05
	ld [$2000], a
	call RestoreMapDrawRoutine_JP
ENDC
	ret

; transfer code, queue, interrupts, then DrawInitialMap
InitScreen:
	call BuildTransferCode
	call ClearTransferQueue
	call EnableStatInterrupt
	call EnableVBlankInterrupt
	jp DrawInitialMap

; frame update for menus with a scroll split at line $78
UpdateMenuScreen:
	ld a, [$4000]
	push af
	call ProcessSpriteTileQueue
	call DrawObjectSlots
	call PatchTransferCode
	ld b, $78
	call WaitForScanline
	ld a, [wMenuScrollY]
	ldh [rSCY], a
	call FlushAtHudLine
	xor a, a
	ldh [rSCY], a
	call ClearTransferQueue
	pop af
	ld [$2000], a
	ret

; frame update without drawing objects
UpdateScreenTilesOnly:
	ld a, [$4000]
	push af
	call ProcessSpriteTileQueue

FinishMenuFrame:
	call PatchTransferCode
	call FlushAtHudLine
	call ClearTransferQueue
	pop af
	ld [$2000], a
	ret

; frame update that draws objects but does no scroll
UpdateScreenWithObjects:
	ld a, [$4000]
	push af
	call ProcessSpriteTileQueue
	call DrawObjectSlots
	jr FinishMenuFrame

InitTileTransfers:
	call BuildTransferCode
	call ClearTransferQueue
	call EnableStatInterrupt
	jp EnableVBlankInterrupt

; as QueueTileTransfer but keeps hl and sets b=0
QueueTileTransferKeepHL:
	push hl
	call QueueTileTransfer
	ld b, $00
	pop hl
	ret

; d=bank, hl=source, bc=VRAM address, e=tiles; a=0 queued, $FF full
QueueTileTransfer:
	push bc
	ldh a, [hVramQueueMax]
	ld b, a
	ld a, [wTransferCount]
	cp a, b
	jr c, .l3431
	ld a, $ff
	pop bc
	ret
.l3431:
	add a, e
	ld [wNewTransferCount], a
	sub a, b
	pop bc
	jr z, .l343e
	jr c, .l343e
	ld a, $ff
	ret
.l343e:
	push hl
	ld hl, wTransferWritePtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	xor a, a
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, b
	ld [hl+], a
	pop bc
	ld a, c
	ld [hl+], a
	ld a, b
	ld [hl+], a
	dec e
	jr z, .l345f
	ld a, $01
	ld bc, $0005
.l345a:
	ld [hl+], a
	add hl, bc
	dec e
	jr nz, .l345a
.l345f:
	ld a, $ff
	ld [hl], a
	ld a, [wNewTransferCount]
	ld [wTransferCount], a
	ld a, h
	ld [wTransferWritePtr], a
	ld a, l
	ld [wDEB1], a
	xor a, a
	ret

; writes bank, source and destination of the queued tiles into the C3C0 copy code
PatchTransferCode:
	ldh a, [hVramQueueLimit]
	ld b, a
	ld a, [wTransferCount]
	sub a, b
	jr nc, .l347c
	xor a, a
.l347c:
	ld hl, wTransferCode
	and a, a
	jr z, .l34d7
	ld e, a
	ldh a, [hVramQueueLimit]
	add a, a
	ld b, a
	add a, a
	add a, b
	ld bc, wTransferQueue
	add a, c
	jr nc, .l3490
	inc b
.l3490:
	ld c, a
	ld a, [bc]
	and a, a
	ld d, a
	ld a, $ff
	ld [bc], a
	ld a, d
.l3498:
	and a, a
	jr z, .l34b2
	ld a, $18
	ld [hl+], a
	ld a, $09
	ld [hl+], a
	ld a, $31
	add a, l
	ld l, a
	jr nc, .l34a8
	inc h
.l34a8:
	ld a, c
	add a, $06
	ld c, a
	ld a, [bc]
	dec e
	jr nz, .l3498
	jr .l34d7
.l34b2:
	inc c
	ld a, $3e
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, $ea
	ld [hl+], a
	inc hl
	inc hl
	inc hl
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	inc hl
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, $28
	add a, l
	ld l, a
	jr nc, .l34d3
	inc h
.l34d3:
	ld a, [bc]
	dec e
	jr nz, .l3498
IF _US || _REVA
.l34d7:
	ld bc, $353c
ELIF _PROTO
.l34d7:
	ld bc, $3536
ELIF _JPPROTO
.l34d7:
	ld bc, $356d
ELIF _JP
.l34d7:
	ld bc, $342a
ENDC
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ret

ClearTransferQueue:
	xor a, a
	ld hl, wTransferCount
	ld [hl+], a
	ld a, h
	ld [wTransferWritePtr], a
	ld a, l
	ld [wDEB1], a
	ld a, $ff
	ld [hl], a
	ret

; expands the copy template 9 times at C3C0 (51 bytes per tile)
BuildTransferCode:
	ld hl, wTransferCode
	ld e, $09
.l34fa:
	ld d, $0b
	ld bc, TransferCodeTemplate
.l34ff:
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec d
	jr nz, .l34ff
	ld d, $08
IF _US || _REVA
.l3507:
	ld bc, $3537
ELIF _PROTO
.l3507:
	ld bc, $3531
ELIF _JPPROTO
.l3507:
	ld bc, $3568
ELIF _JP
.l3507:
	ld bc, $3425
ENDC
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
	jr nz, .l3507
	dec e
	jr nz, .l34fa
IF _US || _REVA
	ld bc, $353c
ELIF _PROTO
	ld bc, $3536
ELIF _JPPROTO
	ld bc, $356d
ELIF _JP
	ld bc, $342a
ENDC
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ret

; 11-byte header copied to WRAM: bank switch, ld hl, ld sp
TransferCodeTemplate:
	ld a, $00
	ld [$2000], a
	ld hl, $0000
	ld sp, $0000
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	jp TransferCodeReturn

; waits for line FFE6-1, then FlushTileTransfers
FlushAtHudLine:
	ldh a, [hHudLine]
	dec a
	ld b, a
IF !_JP
	jr FlushAtHudLineScrolled.l355c
ELIF _JP
	jr FlushAtHudLineScrolled.l355e
ENDC

; same, and clears SCX for the window area
FlushAtHudLineScrolled:
	ldh a, [hHudLine]
	dec a
	ld b, a
	ldh a, [rLY]
IF !_JP
	cp a, $20
	jr c, .l3552
ELIF _JP
	cp a, $08
	jr c, .l3554
ENDC
	cp a, b
IF !_JP
	jr c, .l355c
.l3552:
	push bc
	pop bc
ELIF _JP
	jr c, .l355e
ENDC
.l3554:
	call RunCatchUpFrame
	dec b
	call WaitForScanline
	inc b
IF !_JP
.l355c:
	push bc
	pop bc
ENDC
.l355e:
	call WaitForScanline
	xor a, a
	ldh [rSCX], a
IF !_JP
	push bc
	pop bc
ENDC
	halt
IF _JP
	nop
ENDC
	di
	call FlushTileTransfers
	ei
	ret

; OAM DMA, then runs the queued copies with SP as source pointer
FlushTileTransfers:
	call hFF80
IF !_JP
	nop
	nop
	nop
	nop
	nop
	nop
ENDC
	jr .l3586
.l3578:
	ld h, d
	ld l, e
	cp a, $ff
	jr z, .l35d1
IF !_JP
	ld a, $02
.l3580:
	dec a
	jr nz, .l3580
	nop
	jr .l35a7
ELIF _JP
	jr .l3483_jp
ENDC
.l3586:
	ld a, $fb
	ldh [hTransferCursor], a
	ld [wSavedSP], sp
.l358d:
	ld d, h
	ld e, l
	ld c, $a0
	ldh a, [c]
	add a, $06
	ldh [c], a
	ld l, a
	ld h, $c3
	ld a, [hl]
	and a, a
	jr nz, .l3578
	ld sp, hl
	pop af
	ld [$2000], a
	pop de
	pop hl
	ld sp, hl
	ld h, d
	ld l, e
IF !_JP
	nop
ELIF _JP
.l3483_jp:
	ldh a, [rSTAT]
	and a, $03
	jr z, .l3483_jp
.l3489_jp:
	ldh a, [rSTAT]
	and a, $03
	jr nz, .l3489_jp
ENDC
.l35a7:
	pop de
	pop bc
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, b
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld a, d
	ld [hl+], a
	pop de
	ld a, e
	ld [hl+], a
	ld [hl], d
	inc hl
	jr .l358d
.l35d1:
	ld c, $41
	ld b, $03
.l35d5:
	ldh a, [c]
	and a, b
	dec a
	jr nz, .l35d5
	jp wTransferCode

; end of the WRAM copy code: DEB4=(DEB4+1) mod 3, restores SP
TransferCodeReturn:
	ld a, [wGfxPhase]
	inc a
	cp a, $03
	jr nz, .l35e6
	xor a, a
.l35e6:
	ld [wGfxPhase], a
	ld a, [wSavedSP]
	ld l, a
	ld a, [wDEAF]
	ld h, a
	ld sp, hl
	ret

; LYC interrupt at line FFE6
EnableStatInterrupt:
	ld a, $c8
	ldh [rLYC], a
	ld a, $40
	ldh [rSTAT], a
	ld hl, rIF
	res 1, [hl]
	ld hl, rIE
	set 1, [hl]
	xor a, a
	ldh [hWaterLineActive], a
	ldh a, [hHudLine]
	ldh [rLYC], a
	ret

; STAT vector: hides sprites and sets the HUD palette, or the water-line palette split
StatInterruptHandler:
	push af
	push hl
	ldh a, [hWaterLineActive]
	and a, a
IF !_JP
	jr nz, StatWaterLine
ELIF _JP
	jr nz, StatWaterLine_GBC
ENDC
	ld hl, rLCDC
	res 1, [hl]
IF !_JP
	ldh a, [hHudPalette]
	ldh [rBGP], a
ENDC
.l361d:
	pop hl
	pop af
	reti
IF !_JP

; sets BGP to $6f (inverted off SGB) at the water surface
StatWaterLine:
	push bc
ELIF _JP

; waits for HBlank, then writes one BG colour below the water line in levels $19 and $22
StatWaterLine_GBC:
	ldh a, [rSTAT]
	and a, $03
	jr nz, StatWaterLine_GBC
	ldh a, [hFFA6]
	cp a, $19
	jr nz, .l351e_jp
	ld a, $86
	ldh [rBCPS], a
	ld a, $ef
	ldh [rBCPD], a
	ld a, $5d
	ldh [rBCPD], a
	jr StatWaterLineDone
.l351e_jp:
	ld a, $82
	ldh [rBCPS], a
	ld a, $29
	ldh [rBCPD], a
	ld a, $00
	ldh [rBCPD], a
ENDC

; switch the LYC interrupt from the water line to the status bar
StatWaterLineDone:
	xor a, a
	ldh [hWaterLineActive], a
	ldh a, [hHudLine]
	ldh [rLYC], a
IF !_JP
	push bc
	pop bc
	push bc
	pop bc
	ld b, $6f
	call SetBGP
	pop bc
ENDC
	jr StatInterruptHandler.l361d

DisableStatInterrupt:
	ld hl, rIF
	res 1, [hl]
	ld hl, rIE
	res 1, [hl]
	ret

EnableVBlankInterrupt:
	ld hl, rIF
	res 0, [hl]
	ld hl, rIE
	set 0, [hl]
	ret

DisableVBlankInterrupt:
	ld hl, rIF
	res 0, [hl]
	ld hl, rIE
	res 0, [hl]
	ret

; busy-waits for LY == b
WaitForScanline:
	ldh a, [rLY]
	cp a, b
	jr nz, WaitForScanline
	ret

; SGB palette 3, attributes 1
SetSgbScreen3:
	ld a, [$4000]
	push af
IF _ENGLISH
	ld a, $04
	ld [$2000], a
	ld b, $03
	call SendSGBPalette
	ld b, $01
	call SendSGBAttributes
	jp RestoreBankReturn
ELIF _JPPROTO
	ld a, $04
	ld [$2000], a
	ld b, $03
	call SendSGBPalette
	ld b, $01
	jp SendSgbPaletteAndAttributes.l3701
ELIF _JP
	jp RestoreBankReturn
ENDC

; SGB palette b, attributes 2
SetSgbScreenB:
	ld a, [$4000]
	push af
IF _ENGLISH
	ld a, $04
	ld [$2000], a
	call SendSGBPalette
	ld b, $02
	call SendSGBAttributes
	jp RestoreBankReturn
ELIF _JPPROTO
	ld a, $04
	ld [$2000], a
	call SendSGBPalette
	ld b, $02
	jr SendSgbPaletteAndAttributes.l3701
ELIF _JP
	jr RestoreBankReturn
ENDC

; SGB palette $39+stage type
SetSgbBonusPalette:
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld a, [wC5EC]
	ld b, $39
	add a, b
	ld b, a
	jr SendSgbPaletteAndAttributes
ELIF _JP
	jr RestoreBankReturn
ENDC

; SGB menu palette, clears level state and loads the current Kong's parameters
SetupMenuScreen:
	xor a, a
	ld [wMenuState8E], a
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld b, $04
	call SendSGBPalette
	ld b, $00
	call SendSGBAttributes
ENDC
	ld bc, $0000
	ld de, $0070
	xor a, a
IF !_PROTO
	ld [wLevelProperties], a
ELIF _PROTO
	ld [wLevelProperties], a
	ld [wC5C2], a
	ld [wCardGameWon], a
	ld [wParticleRise], a
ENDC
	dec a
	ld [wWaterRow], a
	ld [wParticleType], a
	ld hl, wDF05
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld a, d
	ld [hl+], a
	ld a, e
	ld [hl+], a
	ldh a, [hFFAC]
	call LoadCharacterParams
	call LoadStateTablePointers
	call FarResetPlayerVars
	jr RestoreBankReturn

; SGB palettes 1 and 2 and packet 0 of 04:46bf
SetSgbTitle:
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld b, $01
	call SendSGBPalette
	ld b, $02
	call SendSGBPalette
	ld b, $00
	call SendSGBAttributeMap
ENDC
	jr RestoreBankReturn

; SGB palette 4
SetSgbMenu:
	ld a, [$4000]
	push af
IF !_JP
	ld a, $04
	ld [$2000], a
	ld b, $04

SendSgbPaletteAndAttributes:
	call SendSGBPalette
	ld b, $00
.l3701:
	call SendSGBAttributes
ENDC

RestoreBankReturn:
	pop af
	ld [$2000], a
	ret

SetSgbPalette38:
	ld a, [$4000]
	push af
IF _ENGLISH
	ld a, $04
	ld [$2000], a
	ld b, $38
	jr SendSgbPaletteAndAttributes

; calls 05:631a from bank 2
FarSetupLostWorldFile:
	ld a, $05
	ld [$2000], a
	call ConfirmDeleteGame
	ld a, $02
	ld [$2000], a
	ret
ELIF _JPPROTO
	ld a, $04
	ld [$2000], a
	ld b, $38
	jr SendSgbPaletteAndAttributes
ELIF _JP
	jr RestoreBankReturn
ENDC

; 26 tiles from 1f:4bf4
LoadLetterTiles:
	ld a, [$4000]
	push af
	ld a, $1f
	ld [$2000], a
	ld bc, FontLetters
	ld de, $00cf

CopyFontTiles:
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec de
	bit 7, d
	jr z, CopyFontTiles
	pop af
	ld [$2000], a
	ret

; 10 tiles from 1f:4d94
LoadDigitTiles:
	ld a, [$4000]
	push af
	ld a, $1f
	ld [$2000], a
	ld bc, FontDigits
	ld de, $004f
	jr CopyFontTiles

; 15 tiles from 1f:4e34
LoadPunctuationTiles:
	ld a, [$4000]
	push af
	ld a, $1f
	ld [$2000], a
	ld bc, FontPunctuation
	ld de, $0077
	jr CopyFontTiles

; every 8 frames copies 8 tiles from D000+128*n to $8e00
AnimateMenuTiles:
	ld a, [wDE9E]
	ld b, a
	and a, $07
	ret nz
	ld a, b
	ld b, $00
	and a, $18
	add a, a
	add a, a
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld hl, wD000
	add hl, bc
	ld d, $02
	ld bc, $8e00
	ld e, $08
	jp QueueTileTransfer

; copies $A80 bytes from 1c:4000 to D000
LoadMusicData:
	ld a, [$4000]
	push af
	ld a, $1c
	ld [$2000], a
	ld bc, MusicSequenceData
	ld hl, wD000
	ld d, $a8
	call CopyTilesLong
	pop af
	ld [$2000], a
	ret

; LCD off, clears WRAM, HRAM and VRAM, default palettes, copies the DMA routine
ColdBootInit:
	ld b, $91
.l37a5:
	ldh a, [rLY]
	cp a, b
	jr nz, .l37a5
	xor a, a
	ldh [rLCDC], a
	xor a, a
	ldh [rIE], a
	xor a, a
	ld hl, wC000
.l37b4:
	ld [hl+], a
	bit 5, h
	jr z, .l37b4
	ld hl, hFF80
	ld de, $007e
.l37bf:
	ld [hl+], a
	dec de
	bit 7, d
	jr z, .l37bf
	ld hl, $8000
	ld de, $1fff
.l37cb:
	ld [hl+], a
	dec de
	bit 7, d
	jr z, .l37cb
IF !_JP
	ld a, $6c
	ldh [rOBP0], a
	ld a, $1c
	ldh [rOBP1], a
	ld a, $1b
	ldh [rBGP], a
ENDC
	xor a, a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh [rLYC], a
	ld a, [$007f]
	ldh [rWY], a
	ld a, [$0007]
	ldh [rWX], a
	ld hl, OamDmaTemplate
	ld bc, hFF80
	ld d, $0f
.l37f6:
	ld a, [hl+]
	ld [bc], a
	inc c
	dec d
	jr nz, .l37f6
	jp InitGame

; 15 bytes copied to $FF80: OAM DMA from $C000
OamDmaTemplate:
	ld a, $c0
	ldh [rDMA], a
	ld a, $27
.l3805:
	dec a
	jr nz, .l3805
	nop
	nop
	nop
	nop
	ret

; returns a pseudo random byte
Random:
	push bc
	push hl
	ld a, [wDEA7]
	ld c, a
	add a, a
	ld a, [wDEA9]
	ld h, a
	ld a, [wDEA8]
	ld l, a
	rl l
	rl h
	xor a, h
	ld [wDEA7], a
	ld a, c
	ld [wDEA9], a
	xor a, l
	ld c, a
	ld a, [wRandomState]
	ld [wDEA8], a
	ld a, c
	ld [wRandomState], a
	pop hl
	pop bc
	ret

SeedRandom:
	ld a, [wRandomSeed]
	ld [wRandomState], a
	add a, $2e
	ld [wDEA7], a
	add a, $57
	ld [wDEA8], a
	cpl
	ld [wDEA9], a
	ret

; A+B+Select+Start: interrupts off, silence, restart
SoftResetByButtons:
	di
	call DisableVBlankInterrupt
	call DisableStatInterrupt
	ei
	ld hl, rLCDC
	res 5, [hl]
	res 4, [hl]
	res 1, [hl]
IF !_JP
	ld a, $00
	ldh [rBGP], a
	ldh [rOBP0], a
	ldh [rOBP1], a
ENDC
	call SilenceSound
	jp SoftReset

; DEA1 held, DEA2 pressed, DEA3 A-held frames; also plays back demo input
ReadJoypad:
	di
	ld a, $20
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	cpl
	and a, $0f
	swap a
	ld b, a
	ld a, $10
	ldh [rP1], a
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	ldh a, [rP1]
	cpl
	and a, $0f
	or a, b
	ld c, a
	ld a, [wDEA1]
	cpl
	and a, c
	ld [wDEA2], a
	ld a, c
	ld [wDEA1], a
	ld a, $30
	ldh [rP1], a
	ei
	ld a, c
	and a, $0f
	cp a, $0f
	jp z, SoftResetByButtons
	ld a, c
	bit 0, a
	ld a, [wAHeldFrames]
	jr nz, .l38b2
	ld a, $ff
.l38b2:
	inc a
	bit 7, a
	ret nz
	ld [wAHeldFrames], a
	ld a, [wBlankTimer]
	and a, a
	jr z, ReadDemoInput
	xor a, a
	ld [wDEA2], a

; demo mode: any face button ends it, otherwise next (buttons,frames) pair
ReadDemoInput:
	ldh a, [hDemoActive]
	and a, a
	ret z
	ld a, [wDEA2]
	and a, $0f
	jr z, .l38d3
	ld a, $01
	ld [wExitLevel], a
.l38d3:
	ld hl, hDemoFrames
	ld a, [hl]
	dec a
	jr z, ReadNextDemoPair
	ld [hl], a
	ldh a, [hDemoButtons]
	ld [wDEA1], a
	xor a, a
	ld [wDEA2], a
	ret

; reads the pair from bank $14
ReadNextDemoPair:
	ld a, $14
	ld [$2000], a
IF !_JP
	ld hl, hDemoPointer
ELIF _JP
	ld hl, hDemoInputPtr_JP
ENDC
	ld a, [hl+]
	ld d, a
	ld a, [hl-]
	ld e, a
	ld a, [de]
	ld c, a
	ldh a, [hDemoButtons]
	cpl
	and a, c
	ld [wDEA2], a
	ld a, c
	ld [wDEA1], a
	ldh [hDemoButtons], a
	inc de
	ld a, [de]
	ldh [hDemoFrames], a
	inc de
	ld a, d
	ld [hl+], a
	ld [hl], e
	ret
IF !_JP

; b = shades; complemented on a plain Game Boy
SetBGP:
	ldh a, [hPlainGameBoy]
	and a, a
	ld a, b
	jr nz, .l3910
	cpl
.l3910:
	ldh [rBGP], a
	ret

SetOBP0:
	ldh a, [hPlainGameBoy]
	and a, a
	ld a, b
	jr nz, .l391a
	cpl
.l391a:
	ldh [rOBP0], a
	ret

SetOBP1:
	ldh a, [hPlainGameBoy]
	and a, a
	ld a, b
	jr nz, .l3924
	cpl
.l3924:
	ldh [rOBP1], a
	ret
ENDC

ClearTilemaps:
	ld hl, $9800
	ld b, $ff
	xor a, a
.l392d:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec b
	jr nz, .l392d
	ret

; d tiles from bc to hl
CopyTiles:
	sla d
	sla d
.l3939:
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
	jr nz, .l3939
	ret

; as CopyTiles, 16*d bytes with a 16-bit count
CopyTilesLong:
	ld e, d
	ld d, $00
	sla e
	rl d
	sla e
	rl d
	dec de
.l3955:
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
	dec de
	bit 7, d
	jr z, .l3955
	ret
IF _ENGLISH

; dead code: hl = a * c
UnusedMultiply:
	ld hl, $0000
	ld b, $00
	ld e, $08
.l396e:
	rr a
	jr nc, .l3973
	add hl, bc
.l3973:
	sla c
	rl b
	dec e
	jr nz, .l396e
	ret
ENDC

; clears d*8 bytes at hl
ClearMemory8:
	xor a, a
.l397c:
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	dec d
	jr nz, .l397c
IF _ENGLISH
	ret

; waits for LY >= $91, then turns the LCD off; only the Japanese release calls it
WaitAndDisableLCD:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
	ld c, $44
.l3990:
	ldh a, [c]
	cp a, $91
	jr c, .l3990
	res 7, [hl]
	ret

; a=BGP to set in VBlank; then LCD off
DisableLCD:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
ELIF _JPPROTO
	ret

; a=BGP to set in VBlank; then LCD off
DisableLCD:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
ELIF _JP
	ret

; waits for LY >= $91, then turns the LCD off; only the Japanese release calls it
WaitAndDisableLCD:
	ld hl, rLCDC
	bit 7, [hl]
	ret z
ENDC
	ld d, a
	ld b, $93
	call WaitForScanline
IF !_JP
	ld a, d
	ldh [rBGP], a
ENDC
	ld b, $92
	call WaitForScanline
	ld b, $91
	call WaitForScanline
	res 7, [hl]
	ret
IF _JP

; fills the sprite palettes with white, then falls into EnableLCD
EnableLCD_BlankOBJPalettes:
	ld a, [$4000]
	push af
	ld a, $06
	ld [$2000], a
	call BlankSpritePalettes
	pop af
	ld [$2000], a
ENDC

EnableLCD:
	ld hl, rLCDC
	set 7, [hl]
	ret
IF !_JP

; 4 palette steps, 30 frames apart
FadeToWhite:
	ld c, $1e
	ld b, $04
.l39be:
	ldh a, [rLY]
	and a, a
	jr nz, .l39be
	dec c
	jr nz, .l39be
	ldh a, [rBGP]
	sla a
	sla a
	and a, $fc
	ldh [rBGP], a
	ld c, $1e
	dec b
	jr nz, .l39be
ELIF _JP

; waits for LY $91, then fills all OBJ and BG palettes with white; replaces the monochrome FadeToWhite
BlankPalettesGBC:
	ld b, $91
	call WaitForScanline
	ld a, [$4000]
	push af
	ld a, $06
	ld [$2000], a
	call BlankSpritePalettes
	call LoadWhiteBGPalettes
	pop af
	ld [$2000], a
ENDC
	ret

; calls 01:4004
UpdateSound:
	ld a, [$4000]
	push af
	ld a, $01
	ld [$2000], a
	call UpdateSoundEntry
	pop af
	ld [$2000], a
	ret

; a=song
PlayMusic:
	ld b, a
	ld a, [$4000]
	push af
	ld a, $01
	ld [$2000], a
	ld a, b
	call StartSongEntry
	xor a, a
	ldh [$ff10], a
	ld a, $80
	ldh [$ff1a], a
IF _JP
	ld a, $80
	ldh [rNR52], a
	ld a, $77
	ldh [rNR50], a
ENDC
	ld a, $ff
IF !_JP
	ldh [rNR52], a
	ldh [rNR50], a
ENDC
	ldh [rNR51], a
	pop af
	ld [$2000], a
	ret

; $af, unreachable
UnusedByte3a09:
	db $af

; l=sound; channel block $DB00
PlaySfxChannel1:
	ld b, $db
.l3a0c:
	ld a, [$4000]
	push af
	ld a, $01
	ld [$2000], a
	ld a, l
	and a, a
	jr z, .l3a1d
	dec a
	rla
	set 0, a
.l3a1d:
	call StartSfx
	pop af
	ld [$2000], a
	ret

; channel block $DC00
PlaySfxChannel2:
	ld b, $dc
	jr PlaySfxChannel1.l3a0c

; channel block $DD00
PlaySfxChannel3:
	ld b, $dd
	jr PlaySfxChannel1.l3a0c

; channel block $DE00
PlaySfxChannel4:
	ld b, $de
	jr PlaySfxChannel1.l3a0c

; sound off and clears the 4 channel blocks
SilenceSound:
	xor a, a
	ldh [rNR52], a
	ld hl, wDB00
	ld d, $0f
	call ClearMemory8
	ld hl, wDC00
	ld d, $0f
	call ClearMemory8
	ld hl, wDD00
	ld d, $0f
	call ClearMemory8
	ld hl, wDE00
	ld d, $0f
	call ClearMemory8
	ret

; a=bank, hl=source, de=VRAM; static Huffman
DecompressTiles:
	ld c, a
	ld a, [$4000]
	push af
	ld a, c
	di
	ld [$2000], a
	ld a, [hl+]
	ld [wSpriteCountTemp], a
	ld [wSavedSP], sp
	ld sp, hl
	ld l, e
	ld e, l
	ld l, $fe
.l3a6b:
	pop bc
	dec sp
	ld b, $08
	jr .l3a75
.l3a71:
	ld l, [hl]
.l3a72:
	dec b
	jr z, .l3a6b
.l3a75:
	ld h, $3f
	ld a, [hl]
	dec h
	rl c
	jr c, .l3a80
	dec h
	swap a
.l3a80:
	rla
	jr c, .l3a71
	ld a, [hl]
	ld [de], a
	inc e
	ld l, $fe
	ld a, e
	and a, $0f
	jr nz, .l3a72
	xor a, e
	jr nz, .l3a98
	inc d
	ld a, d
	cp a, $98
	jr nz, .l3a98
	ld d, $88
.l3a98:
	ld a, [wSpriteCountTemp]
	dec a
	ld [wSpriteCountTemp], a
	jr nz, .l3a72
	ld a, [wSavedSP]
	ld l, a
	ld a, [wDEAF]
	ld h, a
	ld sp, hl
	ei
	pop af
	ld [$2000], a
	ret

; a=bank, bc=source, hl=tilemap; delta coded
DecompressTilemap:
	ld e, a
	ld a, [$4000]
	push af
	ld a, e
	ld [$2000], a
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
	ld a, $01
	ld [wBitsLeft], a
.l3ac4:
	push de
	push hl
.l3ac6:
	push de
	ld e, a
	call ReadTilemapDelta
	ld a, e
	ld [hl+], a
	pop de
	dec e
	jr nz, .l3ac6
	pop hl
	ld de, $0020
	add hl, de
	pop de
	dec d
	jr nz, .l3ac4
	pop af
	ld [$2000], a
	ret

; dead code: DecompressTilemap without the $20 row stride
UnusedDecompressTilemapPacked:
	ld e, a
	ld a, [$4000]
	push af
	ld a, e
	ld [$2000], a
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
	ld a, $01
	ld [wBitsLeft], a
.l3af3:
	push de
.l3af4:
	push de
	ld e, a
	call ReadTilemapDelta
	ld a, e
	ld [hl+], a
	pop de
	dec e
	jr nz, .l3af4
	pop de
	dec d
	jr nz, .l3af3
	pop af
	ld [$2000], a
	ret
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
	ld a, $01
	ld [wBitsLeft], a
.l3b13:
	push de
	push hl
.l3b15:
	push de
	ld e, a
	call ReadTilemapDelta
	ld a, e
	add a, $80
	ld [hl-], a
	ld a, e
	pop de
	dec e
	jr nz, .l3b15
	pop hl
	ld de, $0020
	add hl, de
	pop de
	dec d
	jr nz, .l3b13
	ret

; e=previous tile -> next tile
ReadTilemapDelta:
	ld a, [wBitsLeft]
	ld d, a
	ld a, [wBitBuffer]
	dec d
	jr nz, .l3b3b
	ld a, [bc]
	ld d, $08
	inc bc
.l3b3b:
	rra
	jr c, .l3b59
	dec d
	jr nz, .l3b45
	ld a, [bc]
	ld d, $08
	inc bc
.l3b45:
	rra
	jr c, .l3b50
	ld [wBitBuffer], a
	ld a, d
	ld [wBitsLeft], a
	ret
.l3b50:
	ld [wBitBuffer], a
	ld a, d
	ld [wBitsLeft], a
	dec e
	ret
.l3b59:
	dec d
	jr nz, .l3b60
	ld a, [bc]
	ld d, $08
	inc bc
.l3b60:
	rra
	jr c, .l3b6c
	ld [wBitBuffer], a
	ld a, d
	ld [wBitsLeft], a
	inc e
	ret
.l3b6c:
	dec d
	jr nz, .l3b73
	ld a, [bc]
	ld d, $08
	inc bc
.l3b73:
	rra
	rr e
	dec d
	jr nz, .l3b7d
	ld a, [bc]
	ld d, $08
	inc bc
.l3b7d:
	rra
	rr e
	dec d
	jr nz, .l3b87
	ld a, [bc]
	ld d, $08
	inc bc
.l3b87:
	rra
	rr e
	dec d
	jr nz, .l3b91
	ld a, [bc]
	ld d, $08
	inc bc
.l3b91:
	rra
	rr e
	dec d
	jr nz, .l3b9b
	ld a, [bc]
	ld d, $08
	inc bc
.l3b9b:
	rra
	rr e
	dec d
	jr nz, .l3ba5
	ld a, [bc]
	ld d, $08
	inc bc
.l3ba5:
	rra
	rr e
	dec d
	jr nz, .l3baf
	ld a, [bc]
	ld d, $08
	inc bc
.l3baf:
	rra
	rr e
	dec d
	jr nz, .l3bb9
	ld a, [bc]
	ld d, $08
	inc bc
.l3bb9:
	rra
	rr e
	ld [wBitBuffer], a
	ld a, d
	ld [wBitsLeft], a
	ret

; level map; stops at $EE
DecompressMap:
	ld [$2000], a
	ld c, $f0
.l3bc9:
	call ReadNibble
	cp a, $0c
	jr nc, .l3c2a
	ld b, a
	swap b
	call ReadNibble
	or a, b
	cp a, $be
	jr z, .l3be0
	jr nc, .l3bfd
	ld [hl+], a
	jr .l3bc9
.l3be0:
	call ReadNibble
	ld b, a
	swap b
	call ReadNibble
	or a, b
	ld [wTemp], a
	call ReadNibble
	add a, $03
	ld b, a
	ld a, [wTemp]
.l3bf6:
	ld [hl+], a
	inc a
	dec b
	jr nz, .l3bf6
	jr .l3bc9
.l3bfd:
	call ReadNibble
	ld b, a
	swap b
	call ReadNibble
	or a, b
	ld [wTemp], a
	call ReadNibble
	ld b, a
	swap b
	call ReadNibble
	or a, b
	ld [wTemp2], a
	call ReadNibble
	add a, $02
	ld b, a
.l3c1d:
	ld a, [wTemp]
	ld [hl+], a
	ld a, [wTemp2]
	ld [hl+], a
	dec b
	jr nz, .l3c1d
	jr .l3bc9
.l3c2a:
	sub a, $0d
	jr nc, .l3c79
	xor a, a
	ld [wTemp2], a
	call ReadNibble
	ld b, a
	swap b
	call ReadNibble
	or a, b
	ld [wTemp], a
	rra
	jr nc, .l3c48
	call ReadNibble
	ld [wTemp2], a
.l3c48:
	call ReadNibble
	cp a, $0f
	jr nz, .l3c59
	call ReadNibble
	ld b, a
	swap b
	call ReadNibble
	or a, b
.l3c59:
	add a, $04
	ld b, a
	push de
	ld a, [wTemp2]
	srl a
	ld d, a
	ld a, [wTemp]
	rra
	ld e, a
	ld a, l
	sub a, e
	ld e, a
	ld a, h
	sbc a, d
	ld d, a
	dec de
.l3c6f:
	ld a, [de]
	inc de
	ld [hl+], a
	dec b
	jr nz, .l3c6f
	pop de
	jp .l3bc9
.l3c79:
	jr nz, .l3c9a
	call ReadNibble
	swap a
	ld b, a
	call ReadNibble
	push hl
	ld l, a
	swap l
	call ReadNibble
	or a, l
	pop hl
	push af
	ld a, $13
	push bc
	call WriteSharedNibbleRun
	pop af
	ld b, a
	pop af
	inc a
	jr .l3cab
.l3c9a:
	dec a
	jr nz, WriteSharedNibbleRun.l3cbf
	call ReadNibble
	cp a, $0e
	ret z
	swap a
	ld b, a
	call ReadNibble
	add a, $04
.l3cab:
	call WriteSharedNibbleRun
	jp .l3bc9

; b bytes with a common high nibble
WriteSharedNibbleRun:
	ld [hl], b
	ld b, a
.l3cb3:
	call ReadNibble
	or a, [hl]
	ld [hl+], a
	and a, $f0
	ld [hl], a
	dec b
	jr nz, .l3cb3
	ret
.l3cbf:
	call ReadNibble
	ld b, a
	swap b
	call ReadNibble
	or a, b
	ld [wTemp], a
	call ReadNibble
	bit 3, a
	jr nz, .l3cd7
	add a, $03
	jr .l3ce2
.l3cd7:
	and a, $07
	swap a
	ld b, a
	call ReadNibble
	or a, b
	add a, $0b
.l3ce2:
	ld b, a
	ld a, [wTemp]
.l3ce6:
	ld [hl+], a
	dec b
	jr nz, .l3ce6
	jp DecompressMap.l3bc9

; next nibble, high first
ReadNibble:
	ld a, [de]
	and a, c
	swap c
	bit 7, c
	jr nz, .l3cf8
	swap a
	ret
.l3cf8:
	inc de
	ret
IF _US

; 18 ff 40 db 8f a6: filler, differs per version, not referenced
UnusedFiller3cfa:
	leftover $0006

; node n: value for bit 0 (next node, or output byte)
HuffmanZeroBranch:
	db $ad, $59, $4d, $5b, $6b, $ac, $9a, $d5, $52, $75, $53, $ca, $c5, $a9, $d6, $54
	db $6a, $a6, $2b, $8a, $b2, $d4, $96, $92, $29, $5d, $49, $a5, $cd, $da, $a2, $57
	db $4c, $b1, $99, $ba, $62, $93, $02, $42, $bd, $72, $bb, $64, $e9, $d3, $5c, $76
	db $ea, $05, $b4, $06, $3a, $97, $26, $07, $58, $a8, $08, $09, $46, $b6, $0b, $7a
	db $31, $0e, $10, $ce, $af, $f5, $5e, $24, $db, $47, $13, $14, $1a, $33, $16, $79
	db $48, $e2, $18, $9c, $c2, $b7, $1b, $1c, $67, $1d, $de, $27, $b8, $12, $21, $4f
	db $bc, $e6, $1d, $25, $98, $11, $41, $28, $f2, $2a, $2b, $86, $2d, $50, $30, $c4
	db $32, $33, $0b, $77, $b0, $13, $ee, $84, $e8, $3a, $2f, $09, $88, $3d, $3e, $40
	db $90, $17, $d0, $45, $47, $49, $4a, $5f, $a0, $87, $4f, $51, $53, $55, $56, $83
	db $58, $59, $c7, $5b, $3e, $1e, $7c, $5e, $5f, $61, $62, $64, $8f, $1c, $68, $69
	db $6b, $81, $6e, $0e, $70, $cf, $73, $75, $77, $78, $7a, $f3, $18, $7d, $7e, $70
	db $81, $0c, $83, $85, $87, $89, $f7, $9f, $8c, $8d, $8e, $90, $92, $93, $95, $96
	db $98, $99, $fd, $9c, $9e, $9f, $a0, $a2, $02, $a5, $a7, $bf, $aa, $ac, $ad, $af
	db $b1, $10, $b4, $b6, $b8, $ba, $bc, $be, $c0, $07, $f0, $c3, $c4, $f8, $3f, $fc
	db $e0, $ca, $cb, $cc, $cd, $fe, $d0, $d1, $d2, $d4, $d6, $d8, $da, $dc, $de, $e0
ELIF _REVA

; 18 ff 40 db 8f a6: filler, differs per version, not referenced
UnusedFiller3cfa:
	leftover $0006

HuffmanZeroBranch:
	db $ad, $59, $4d, $5b, $55, $6b, $9a, $35, $52, $75, $89, $ab, $6d, $a9, $53, $c5
	db $54, $a6, $ae, $b3, $85, $d4, $96, $92, $29, $5d, $8d, $c9, $da, $01, $34, $a3
	db $a2, $74, $ba, $8e, $62, $93, $a5, $bb, $72, $e9, $bd, $9b, $03, $d3, $22, $ea
	db $04, $b4, $42, $cb, $2c, $68, $15, $ed, $94, $58, $08, $09, $46, $0a, $0b, $0c
	db $31, $0e, $af, $10, $11, $44, $24, $f5, $c6, $12, $cc, $61, $33, $1a, $37, $16
	db $17, $18, $39, $48, $e2, $1b, $b7, $67, $de, $3d, $7d, $1e, $b8, $21, $21, $bc
	db $22, $dc, $23, $24, $ec, $26, $98, $27, $c8, $29, $0a, $11, $2d, $0d, $2f, $c4
	db $1b, $32, $33, $34, $b0, $ee, $84, $e8, $13, $6f, $3a, $09, $3c, $3d, $88, $40
	db $42, $17, $43, $45, $47, $e1, $4a, $4c, $4d, $4e, $a0, $51, $53, $83, $55, $57
	db $58, $59, $c7, $3e, $5c, $e3, $7c, $5e, $60, $05, $63, $8f, $66, $3c, $c3, $69
	db $6b, $6c, $6d, $6e, $70, $72, $73, $75, $77, $e7, $7a, $f3, $7b, $7d, $7e, $7f
	db $80, $82, $83, $85, $87, $60, $f7, $9f, $06, $8d, $8e, $90, $fb, $93, $df, $95
	db $97, $98, $9a, $9c, $9e, $9f, $a0, $a2, $02, $a5, $a7, $bf, $aa, $ac, $ad, $af
	db $b1, $10, $b4, $b6, $b8, $ba, $bc, $be, $c0, $07, $c2, $c3, $c4, $f8, $3f, $c7
	db $c8, $7f, $cb, $cc, $cd, $fe, $d0, $d1, $d2, $d4, $d6, $d8, $da, $dc, $de, $e0
ELIF _PROTO

Padding_00:
	leftover $0003

; node n: value for bit 0 (next node, or output byte)
HuffmanZeroBranch:
	db $ad, $59, $4d, $5b, $6b, $ac, $9a, $d5, $52, $75, $53, $ca, $c5, $a9, $d6, $54
	db $6a, $a6, $2b, $8a, $b2, $d4, $96, $92, $29, $5d, $49, $a5, $cd, $da, $a2, $57
	db $4c, $b1, $99, $ba, $62, $93, $02, $42, $bd, $72, $bb, $64, $e9, $d3, $5c, $76
	db $ea, $05, $b4, $06, $3a, $97, $26, $07, $58, $a8, $08, $09, $46, $b6, $0b, $7a
	db $31, $0e, $10, $ce, $af, $f5, $5e, $24, $db, $47, $13, $14, $1a, $33, $16, $79
	db $48, $e2, $18, $9c, $c2, $b7, $1b, $1c, $67, $1d, $de, $27, $b8, $12, $21, $4f
	db $bc, $e6, $1d, $25, $98, $11, $41, $28, $f2, $2a, $2b, $86, $2d, $50, $30, $c4
	db $32, $33, $0b, $77, $b0, $13, $ee, $84, $e8, $3a, $2f, $09, $88, $3d, $3e, $40
	db $90, $17, $d0, $45, $47, $49, $4a, $5f, $a0, $87, $4f, $51, $53, $55, $56, $83
	db $58, $59, $c7, $5b, $3e, $1e, $7c, $5e, $5f, $61, $62, $64, $8f, $1c, $68, $69
	db $6b, $81, $6e, $0e, $70, $cf, $73, $75, $77, $78, $7a, $f3, $18, $7d, $7e, $70
	db $81, $0c, $83, $85, $87, $89, $f7, $9f, $8c, $8d, $8e, $90, $92, $93, $95, $96
	db $98, $99, $fd, $9c, $9e, $9f, $a0, $a2, $02, $a5, $a7, $bf, $aa, $ac, $ad, $af
	db $b1, $10, $b4, $b6, $b8, $ba, $bc, $be, $c0, $07, $f0, $c3, $c4, $f8, $3f, $fc
	db $e0, $ca, $cb, $cc, $cd, $fe, $d0, $d1, $d2, $d4, $d6, $d8, $da, $dc, $de, $e0
ELIF _JPPROTO

Padding_00:
	leftover $000e

; node n: value for bit 0; Japanese tree, differs from US
HuffmanZeroBranch:
	db $ad, $59, $4d, $5b, $55, $6b, $9a, $35, $56, $d1, $25, $6d, $a9, $53, $c5, $d6
	db $a6, $ae, $54, $b3, $b2, $4b, $96, $92, $29, $5d, $8d, $a5, $da, $d2, $d9, $57
	db $a1, $eb, $99, $b1, $8e, $93, $bb, $62, $8b, $6e, $66, $2e, $4e, $d3, $22, $ea
	db $05, $26, $06, $32, $97, $2c, $68, $07, $dd, $a8, $08, $d7, $b6, $46, $36, $0c
	db $7a, $0e, $0f, $ce, $16, $f5, $5e, $c6, $47, $12, $13, $33, $1a, $37, $79, $28
	db $3b, $19, $9c, $1a, $82, $63, $48, $b7, $3d, $1d, $7d, $1e, $b8, $21, $23, $bc
	db $e6, $86, $23, $24, $ec, $19, $26, $27, $f2, $0a, $11, $c8, $2d, $0d, $30, $1b
	db $31, $32, $77, $b0, $0b, $35, $84, $37, $38, $2f, $3a, $09, $3c, $3d, $88, $40
	db $42, $17, $43, $45, $47, $48, $4a, $4b, $a0, $4d, $4f, $51, $83, $c1, $55, $fa
	db $14, $59, $5b, $5c, $e3, $7e, $1e, $5f, $60, $c3, $62, $64, $65, $67, $3c, $69
	db $6b, $6c, $6d, $38, $70, $72, $73, $75, $77, $e7, $7a, $7b, $18, $7d, $7e, $0c
	db $70, $82, $83, $85, $87, $60, $f7, $9f, $8c, $8d, $8e, $90, $fb, $93, $94, $96
	db $fd, $99, $9a, $9c, $9e, $20, $04, $a2, $a4, $a5, $a7, $bf, $aa, $ac, $40, $af
	db $b1, $10, $b4, $b6, $b8, $ba, $bc, $be, $c0, $07, $c2, $c3, $c4, $c5, $3f, $c7
	db $c8, $7f, $cb, $cc, $cd, $fe, $d0, $d1, $d2, $d4, $d6, $d8, $da, $dc, $de, $e0
ELIF _JP

; c = sprite id: OBJ palette number from SpritePaletteTable to $DED0
SetSpritePaletteById:
	ld a, $06
	ld hl, $7ea0
	ld [$2000], a
	ld b, $00
	add hl, bc
	ld a, [hl]
	ld [wSpriteAttributes], a
	ret

; a:bc = uncompressed map (width, height, bytes), hl = tilemap address; caller selects VRAM bank 1
CopyAttributeMap:
	ld e, a
	ld a, [$4000]
	push af
	ld a, e
	ld [$2000], a
	ld a, [bc]
	inc bc
	ld e, a
	ld a, [bc]
	inc bc
	ld d, a
.l3b60_jp:
	push de
	push hl
.l3b62_jp:
	push de
	ld a, [bc]
	inc bc
	ld [hl+], a
	pop de
	dec e
	jr nz, .l3b62_jp
	pop hl
	ld de, $0020
	add hl, de
	pop de
	dec d
	jr nz, .l3b60_jp
	pop af
	ld [$2000], a
	ret

; a = tileset: far pointers of its attribute table ($DBF8) and BG palettes ($DBFB)
LoadTilesetColorPointers:
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
	ld hl, LevelPalettePointersPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld bc, wAttributeTablePtr
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ld bc, wLevelBGPalettePtr
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	ret

; a:hl = BG palettes to show when the screen fades in; blanks the palettes meanwhile
SetBGPalettePointer:
	ld bc, wBGPaletteBank
	ld [bc], a
	dec bc
	ld a, h
	ld [bc], a
	dec bc
	ld a, l
	ld [bc], a

; loads the all-white palette block 21:5c3b
LoadWhiteBGPalettes:
	ld a, $21
	ld hl, $5c3b
	jr LoadBGPalettes

; loads the palettes at the pointer in $DFA2
LoadBGPalettesFromPointer:
	ld bc, wBGPalettePtr
	ld a, [bc]
	ld l, a
	inc bc
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]

; a:hl = 64 bytes (8 palettes) to BCPD
LoadBGPalettes:
	ld b, a
	ld a, [$4000]
	push af
	ld a, b
	ld [$2000], a
	ld a, $80
	ldh [rBCPS], a
	ld b, $40
.l3bc7_jp:
	ld a, [hl+]
	ldh [rBCPD], a
	dec b
	jr nz, .l3bc7_jp
	pop af
	ld [$2000], a
	ret

; tile numbers of one map row to the strip buffer $DBD8
FetchMapRowTilesGBC:
	call SetupMapRowFetch
	ld bc, wTileStripBuffer
	add a, c
	ld c, a
	ld e, $07
	ld a, [wMetatileBank_JP]
	ld [$2000], a
.l3be2_jp:
	ld a, [hl+]
	and a, $7f
	push hl
	ld hl, wMetatilePlanes
	call ExpandMetatileRow
	pop hl
	dec e
	jr nz, .l3be2_jp
	ret

; attributes of one map row to the strip buffer $DFA9
FetchMapRowAttributes:
	call SetupMapRowFetch
	ld bc, wAttributeStripBuffer
	add a, c
	ld c, a
	ld e, $07
	ld a, [wAttributeTableBank]
	ld [$2000], a
.l3c01_jp:
	ld a, [hl+]
	and a, $7f
	push hl
	ld hl, wAttributeTablePtr
	call ExpandMetatileRow
	pop hl
	dec e
	jr nz, .l3c01_jp
	ret

; map cell address and row inside the metatile
SetupMapRowFetch:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wStripRow], a
	ld a, c
	and a, $1f
	ld [wStripColumn], a
	call GetMapCellAddress
	pop de
	pop bc
	ld a, e
	and a, $03
	add a, a
	add a, a
	ld d, a
	ld a, c
	and a, $03
	dec a
	cpl
	ret

; 4 bytes of one metatile row, planes $100 apart
ExpandMetatileRow:
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	ld [bc], a
	inc c
	ret

; tile numbers of one map column to $DBD8
FetchMapColumnTilesGBC:
	call SetupMapColumnFetch
	ld bc, wTileStripBuffer
	add a, c
	ld c, a
	ld e, $06
	ld a, [wMetatileBank_JP]
	ld [$2000], a
.l3c57_jp:
	ld a, [hl]
	and a, $7f
	push hl
	ld hl, wMetatilePlanes
	call ExpandMetatileColumn
	pop hl
	ld a, [wLevelWidth]
	add a, l
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l3c57_jp
	ret

; attributes of one map column to $DFA9
FetchMapColumnAttributes:
	call SetupMapColumnFetch
	ld bc, wAttributeStripBuffer
	add a, c
	ld c, a
	ld e, $06
	ld a, [wAttributeTableBank]
	ld [$2000], a
.l3c7f_jp:
	ld a, [hl]
	and a, $7f
	push hl
	ld hl, wAttributeTablePtr
	call ExpandMetatileColumn
	pop hl
	ld a, [wLevelWidth]
	add a, l
	ld l, a
	ld a, $00
	adc a, h
	ld h, a
	dec e
	jr nz, .l3c7f_jp
	ret

; map cell address and column inside the metatile
SetupMapColumnFetch:
	push bc
	push de
	ld a, e
	and a, $1f
	ld [wStripRow], a
	ld a, c
	and a, $1f
	ld [wStripColumn], a
	call GetMapCellAddress
	pop de
	pop bc
	ld a, c
	and a, $03
	ld d, a
	ld a, e
	and a, $03
	dec a
	cpl
	ret

; 4 bytes of one metatile column, planes $400 apart
ExpandMetatileColumn:
	add a, [hl]
	inc l
	ld h, [hl]
	ld l, a
	ld a, h
	add a, d
	ld h, a
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ld a, [hl]
	inc h
	inc h
	inc h
	inc h
	ld [bc], a
	inc c
	ret

; column tiles, then column attributes
FetchMapColumnGBC:
	push bc
	push de
	call FetchMapColumnAttributes
	pop de
	pop bc
	jp FetchMapColumnTilesGBC

; row tiles, then row attributes
FetchMapRowGBC:
	push bc
	push de
	call FetchMapRowAttributes
	pop de
	pop bc
	jp FetchMapRowTilesGBC

; zero fill up to the Huffman tables
Bank00Padding3cec:
	leftover $0014

; node n: value for bit 0; Japanese tree, differs from US
HuffmanZeroBranch:
	db $ad, $59, $4d, $5b, $55, $6b, $9a, $35, $56, $d1, $25, $6d, $a9, $53, $c5, $d6
	db $a6, $ae, $54, $b3, $b2, $4b, $96, $92, $29, $5d, $8d, $a5, $da, $d2, $d9, $57
	db $a1, $eb, $99, $b1, $8e, $93, $bb, $62, $8b, $6e, $66, $2e, $4e, $d3, $22, $ea
	db $05, $26, $06, $32, $97, $2c, $68, $07, $dd, $a8, $08, $d7, $b6, $46, $36, $0c
	db $7a, $0e, $0f, $ce, $16, $f5, $5e, $c6, $47, $12, $13, $33, $1a, $37, $79, $28
	db $3b, $19, $9c, $1a, $82, $63, $48, $b7, $3d, $1d, $7d, $1e, $b8, $21, $23, $bc
	db $e6, $86, $23, $24, $ec, $19, $26, $27, $f2, $0a, $11, $c8, $2d, $0d, $30, $1b
	db $31, $32, $77, $b0, $0b, $35, $84, $37, $38, $2f, $3a, $09, $3c, $3d, $88, $40
	db $42, $17, $43, $45, $47, $48, $4a, $4b, $a0, $4d, $4f, $51, $83, $c1, $55, $fa
	db $14, $59, $5b, $5c, $e3, $7e, $1e, $5f, $60, $c3, $62, $64, $65, $67, $3c, $69
	db $6b, $6c, $6d, $38, $70, $72, $73, $75, $77, $e7, $7a, $7b, $18, $7d, $7e, $0c
	db $70, $82, $83, $85, $87, $60, $f7, $9f, $8c, $8d, $8e, $90, $fb, $93, $94, $96
	db $fd, $99, $9a, $9c, $9e, $20, $04, $a2, $a4, $a5, $a7, $bf, $aa, $ac, $40, $af
	db $b1, $10, $b4, $b6, $b8, $ba, $bc, $be, $c0, $07, $c2, $c3, $c4, $c5, $3f, $c7
	db $c8, $7f, $cb, $cc, $cd, $fe, $d0, $d1, $d2, $d4, $d6, $d8, $da, $dc, $de, $e0
ENDC
	db $e2, $e4, $e6, $e8, $ea, $ec, $ee, $f0, $f2, $f4, $f6, $ff, $00, $fa, $fc, $00
IF _US || _PROTO

; node n: value for bit 1
HuffmanOneBranch:
	db $b5, $4a, $51, $65, $55, $5a, $35, $45, $56, $d1, $89, $ab, $95, $aa, $25, $69
	db $6d, $ae, $85, $2a, $b3, $4b, $00, $91, $2d, $b9, $d2, $c9, $8d, $01, $34, $a1
	db $a3, $74, $d9, $eb, $8e, $a7, $8b, $4e, $6e, $9b, $22, $66, $2e, $03, $e5, $a4
	db $04, $2c, $cb, $32, $68, $15, $9d, $dd, $ed, $6c, $94, $d7, $43, $0a, $0c, $0d
	db $36, $0f, $16, $71, $11, $44, $9e, $73, $12, $c6, $cc, $28, $15, $61, $37, $17
	db $8c, $3b, $39, $19, $1a, $82, $7d, $3d, $7b, $63, $1e, $1f, $20, $21, $22, $23
	db $23, $24, $dc, $ec, $26, $e4, $27, $c8, $29, $0a, $19, $2c, $2e, $2f, $be, $31
	db $d8, $1b, $0d, $34, $35, $36, $37, $38, $39, $6f, $3b, $f4, $3c, $f6, $3f, $41
	db $42, $43, $44, $46, $48, $e1, $4b, $4c, $4d, $4e, $50, $52, $54, $c1, $14, $57
	db $fa, $5a, $7e, $5c, $e3, $5d, $f1, $05, $60, $c3, $63, $65, $66, $67, $3c, $6a
	db $6c, $6d, $38, $6f, $71, $72, $74, $76, $e7, $79, $30, $7b, $7c, $f9, $7f, $80
	db $82, $78, $84, $86, $88, $60, $8a, $8b, $06, $ef, $8f, $91, $fb, $94, $df, $97
	db $08, $9a, $9b, $9d, $20, $04, $a1, $a3, $a4, $a6, $a8, $a9, $ab, $40, $ae, $b0
	db $b2, $b3, $b5, $b7, $b9, $bb, $bd, $bf, $c1, $c2, $0f, $1f, $c5, $c6, $c7, $c8
	db $c9, $7f, $03, $c0, $ce, $cf, $01, $80, $d3, $d5, $d7, $d9, $db, $dd, $df, $e1
ELIF _REVA

HuffmanOneBranch:
	db $b5, $4a, $51, $65, $5a, $ac, $d5, $45, $56, $d1, $25, $ca, $95, $aa, $6a, $d6
	db $69, $2b, $8a, $2a, $b2, $4b, $00, $b9, $2d, $cd, $91, $d2, $49, $d9, $57, $a1
	db $eb, $99, $64, $b1, $02, $4c, $a7, $4e, $8b, $6e, $66, $2e, $5c, $e5, $a4, $76
	db $05, $26, $06, $32, $3a, $97, $9d, $07, $dd, $a8, $6c, $d7, $b6, $43, $36, $0d
	db $7a, $0f, $71, $ce, $16, $5e, $9e, $73, $db, $47, $13, $14, $15, $28, $79, $8c
	db $3b, $19, $9c, $82, $1a, $63, $1c, $7b, $27, $1d, $c2, $1f, $20, $23, $12, $e6
	db $4f, $86, $1d, $41, $25, $19, $e4, $28, $f2, $2a, $2b, $2c, $2e, $50, $30, $31
	db $be, $d8, $77, $35, $0b, $36, $37, $38, $39, $2f, $3b, $f4, $f6, $3e, $3f, $41
	db $90, $d0, $44, $46, $48, $49, $4b, $5f, $87, $4f, $50, $52, $54, $c1, $56, $14
	db $fa, $5a, $5b, $7e, $f1, $5d, $1e, $5f, $61, $62, $64, $65, $1c, $67, $68, $6a
	db $81, $0e, $38, $6f, $71, $cf, $74, $76, $78, $79, $30, $18, $7c, $f9, $0c, $70
	db $81, $78, $84, $86, $88, $89, $8a, $8b, $8c, $ef, $8f, $91, $92, $94, $08, $96
	db $fd, $99, $9b, $9d, $20, $04, $a1, $a3, $a4, $a6, $a8, $a9, $ab, $40, $ae, $b0
	db $b2, $b3, $b5, $b7, $b9, $bb, $bd, $bf, $c1, $f0, $0f, $1f, $c5, $c6, $fc, $e0
	db $c9, $ca, $03, $c0, $ce, $cf, $01, $80, $d3, $d5, $d7, $d9, $db, $dd, $df, $e1
ELIF _JAPANESE

; node n: value for bit 1; Japanese tree, differs from US
HuffmanOneBranch:
	db $b5, $4a, $51, $65, $5a, $ac, $d5, $45, $75, $89, $ab, $95, $aa, $6a, $ca, $69
	db $2b, $52, $8a, $85, $2a, $d4, $00, $b9, $2d, $cd, $91, $c9, $49, $01, $34, $a3
	db $a2, $74, $ba, $64, $02, $a7, $bd, $72, $e9, $4c, $9b, $03, $5c, $e5, $a4, $04
	db $b4, $76, $cb, $3a, $15, $9d, $ed, $94, $58, $42, $6c, $09, $43, $0a, $0b, $31
	db $0d, $af, $71, $10, $9e, $11, $73, $db, $cc, $24, $61, $14, $15, $44, $16, $17
	db $18, $39, $8c, $e2, $1b, $1c, $67, $de, $7b, $27, $c2, $1f, $20, $21, $12, $22
	db $4f, $dc, $1d, $41, $25, $e4, $98, $28, $29, $2a, $2b, $2c, $2e, $2f, $be, $c4
	db $d8, $50, $33, $34, $ee, $36, $e8, $13, $39, $6f, $f4, $3b, $f6, $3e, $3f, $41
	db $90, $d0, $44, $46, $e1, $49, $5f, $4c, $87, $4e, $50, $52, $53, $54, $56, $57
	db $58, $5a, $c7, $f1, $5d, $3e, $5e, $05, $61, $7c, $63, $8f, $66, $1c, $68, $6a
	db $81, $0e, $6e, $6f, $71, $cf, $74, $76, $78, $79, $f3, $30, $7c, $f9, $7f, $80
	db $81, $78, $84, $86, $88, $89, $8a, $8b, $06, $ef, $8f, $91, $92, $df, $95, $97
	db $98, $08, $9b, $9d, $9f, $a0, $a1, $a3, $02, $a6, $a8, $a9, $ab, $ad, $ae, $b0
	db $b2, $b3, $b5, $b7, $b9, $bb, $bd, $bf, $c1, $f0, $0f, $1f, $f8, $c6, $fc, $e0
	db $c9, $ca, $03, $c0, $ce, $cf, $01, $80, $d3, $d5, $d7, $d9, $db, $dd, $df, $e1
ENDC
	db $e3, $e5, $e7, $e9, $eb, $ed, $ef, $f1, $f3, $f5, $f7, $f8, $f9, $fb, $fd, $00

; node n: bit 3 = bit-0 value is a node, bit 7 = bit-1 value is a node; root is node $fe, entry $ff unused
HuffmanNodeFlags:
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
IF _US || _PROTO
	db $00, $00, $00, $00, $00, $00, $80, $00, $00, $00, $00, $00, $00, $80, $00, $00
	db $00, $00, $00, $00, $00, $00, $08, $00, $00, $00, $00, $00, $00, $80, $00, $00
	db $80, $08, $00, $08, $00, $00, $00, $08, $00, $00, $08, $08, $00, $80, $88, $80
	db $00, $88, $08, $00, $80, $00, $00, $00, $80, $00, $08, $08, $80, $00, $08, $80
	db $00, $00, $08, $80, $80, $00, $08, $08, $00, $08, $80, $80, $80, $80, $80, $00
	db $80, $80, $00, $08, $80, $00, $80, $08, $80, $08, $08, $80, $88, $80, $08, $80
	db $08, $08, $00, $80, $80, $80, $80, $80, $80, $08, $80, $00, $80, $08, $88, $88
	db $80, $80, $80, $88, $88, $08, $88, $80, $80, $80, $88, $88, $88, $08, $08, $80
	db $08, $88, $00, $88, $00, $80, $00, $08, $88, $08, $88, $88, $80, $80, $08, $88
	db $88, $80, $08, $80, $88, $80, $88, $88, $08, $88, $08, $80, $80, $08, $88, $80
	db $88, $00, $88, $88, $88, $08, $80, $80, $08, $08, $88, $88, $08, $88, $08, $88
	db $08, $88, $80, $88, $08, $08, $88, $88, $80, $88, $88, $80, $88, $08, $88, $88
	db $88, $80, $88, $88, $88, $88, $88, $88, $88, $80, $00, $08, $88, $80, $80, $80
	db $80, $08, $08, $08, $88, $80, $08, $08, $88, $88, $88, $88, $88, $88, $88, $88
ELIF _REVA
	db $00, $00, $00, $00, $00, $00, $80, $00, $00, $00, $00, $00, $00, $08, $00, $00
	db $00, $00, $00, $00, $80, $00, $00, $00, $00, $00, $00, $00, $08, $00, $00, $00
	db $88, $00, $80, $00, $00, $00, $00, $80, $00, $00, $08, $08, $00, $08, $08, $88
	db $00, $88, $00, $08, $08, $00, $00, $00, $00, $08, $80, $80, $80, $00, $00, $08
	db $08, $88, $00, $00, $80, $08, $80, $00, $00, $80, $00, $88, $80, $00, $08, $00
	db $08, $00, $08, $08, $80, $08, $00, $88, $00, $88, $80, $80, $88, $00, $88, $80
	db $00, $08, $08, $88, $00, $80, $80, $80, $80, $00, $88, $00, $08, $88, $80, $88
	db $08, $00, $88, $88, $88, $80, $88, $08, $08, $88, $80, $88, $88, $00, $88, $08
	db $08, $88, $80, $00, $08, $80, $00, $88, $88, $80, $88, $80, $08, $80, $80, $88
	db $08, $08, $08, $88, $88, $08, $88, $88, $88, $80, $08, $00, $88, $08, $08, $08
	db $88, $08, $88, $88, $88, $80, $80, $80, $80, $08, $88, $88, $80, $88, $00, $88
	db $08, $88, $88, $88, $08, $08, $88, $88, $80, $88, $88, $80, $88, $08, $88, $88
	db $88, $80, $88, $88, $88, $88, $88, $88, $88, $00, $08, $08, $88, $80, $00, $08
	db $88, $80, $08, $08, $88, $80, $08, $08, $88, $88, $88, $88, $88, $88, $88, $88
ELIF _JAPANESE
	db $00, $00, $00, $00, $00, $00, $80, $00, $00, $00, $00, $00, $00, $80, $00, $00
	db $00, $00, $00, $00, $80, $00, $00, $00, $00, $00, $00, $80, $00, $00, $00, $80
	db $08, $00, $08, $00, $00, $00, $00, $08, $00, $00, $08, $80, $00, $80, $80, $08
	db $80, $08, $08, $80, $00, $80, $00, $00, $00, $08, $08, $80, $80, $00, $80, $80
	db $80, $08, $00, $08, $80, $80, $00, $00, $00, $08, $00, $88, $80, $80, $00, $80
	db $00, $00, $08, $08, $80, $00, $08, $88, $80, $80, $80, $80, $88, $80, $08, $00
	db $08, $08, $80, $80, $00, $88, $00, $08, $88, $00, $08, $80, $08, $88, $80, $88
	db $08, $00, $88, $88, $08, $88, $08, $88, $00, $88, $88, $88, $80, $80, $88, $80
	db $80, $88, $08, $08, $80, $00, $80, $08, $88, $00, $88, $08, $88, $08, $80, $88
	db $08, $08, $88, $80, $88, $08, $88, $88, $88, $80, $08, $08, $80, $08, $88, $80
	db $80, $08, $88, $88, $88, $80, $80, $80, $08, $08, $88, $88, $80, $08, $88, $88
	db $80, $08, $88, $88, $88, $80, $80, $88, $08, $88, $88, $80, $88, $88, $80, $88
	db $88, $80, $88, $88, $88, $88, $88, $88, $88, $00, $08, $08, $08, $88, $00, $08
	db $88, $80, $08, $08, $88, $80, $08, $08, $88, $88, $88, $88, $88, $88, $88, $88
ENDC
	db $88, $88, $88, $88, $88, $88, $88, $88, $88, $88, $88, $80, $80, $88, $88, $00
