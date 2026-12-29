; RAM, HRAM and SRAM symbols. Generated names are the US v1.0 address; other builds may differ.
DEF sA000                    EQU $a000
DEF sA050                    EQU $a050
DEF sA0A0                    EQU $a0a0
DEF sWorkSave                EQU $a300 ; current game, same layout as a save file
DEF sMapFlags                EQU $a30d ; 7 bytes, one per map: bit 0 boss beaten (lost again at the next UpdateWorldCompletionFlags), 1 all DK coins, 6 everything complete
DEF sBestCardTime            EQU $a315 ; BCD seconds, default $31
DEF sShopFlags               EQU $a316 ; 6 bytes, one per world: bit 0 card game played, 1 DK coin won, 6 watch won
DEF sLevelFlags              EQU $a31c ; $2a bytes, one per level: bit 0 cleared, 1 DK coin, 3-5 bonus stages, 6 all bonuses, 7 cleared as Kiddy/Dixie
DEF sA340                    EQU $a340
DEF sA350                    EQU $a350
DEF sA381                    EQU $a381
DEF sA383                    EQU $a383
DEF sA3B4                    EQU $a3b4
DEF sA3B6                    EQU $a3b6
DEF sA3E7                    EQU $a3e7
DEF sA400                    EQU $a400
DEF wC000                    EQU $c000
DEF wObjectSprites           EQU $c0b0 ; 8 entries of 6 bytes, one per object slot: +0 upload flag, +2 tile base, remainder frame tile info
DEF wC0DA                    EQU $c0da
DEF wObjects                 EQU $c100 ; 8 slots x $20: +0/1 SRAM spawn byte ptr, +2 bit number, +8 tile base, +9/A X, +B/C Y, +D flags (bit 0 facing), +E frame (bit 7 = uploaded), +F sprite 
DEF wC104                    EQU $c104
IF _ENGLISH
DEF wC110                    EQU $c110
ELIF _JAPANESE
DEF wC110                    EQU $c610
ENDC
IF _ENGLISH
DEF wC111                    EQU $c111
ELIF _JAPANESE
DEF wC111                    EQU $c611
ENDC
DEF wC11E                    EQU $c11e
DEF wC124                    EQU $c124
IF _ENGLISH
DEF wC130                    EQU $c130
ELIF _JAPANESE
DEF wC130                    EQU $c630
ENDC
IF _ENGLISH
DEF wC131                    EQU $c131
ELIF _JAPANESE
DEF wC131                    EQU $c631
ENDC
DEF wC1E0                    EQU $c1e0
DEF wCollectibles            EQU $c200 ; 20 slots x 8: +0/1 SRAM spawn byte ptr, +2 bit number, +3/4 X, +5/6 Y (screen position and speed once collected), +7 collected flag
DEF wSpriteTileUnits         EQU $c2e0 ; 12 bytes: how many ten-tile units each allocation holds, 0 = free
DEF wTransferCount           EQU $c300 ; tiles queued for VRAM this frame
DEF wTransferQueue           EQU $c301 ; 6-byte entries: continue flag, bank, dest lo, dest hi, src lo, src hi; $FF ends
DEF wTransferCode            EQU $c3c0 ; generated VRAM copy code, 51 bytes per tile
DEF wStartPositions          EQU $c5a0 ; 5 x,y pairs in 32 pixel block units: start, checkpoint, return from bonus 1-3
DEF wBonusStageIds           EQU $c5aa ; 3 bonus stage numbers of this level, $FF = none
DEF wBonusReturnFacing       EQU $c5ad ; 3 facing values used after each bonus stage
DEF wExitCode                EQU $c5b1 ; $FF none, 0-2 bonus stage entered, 3 bonus stage finished
DEF wMapMoving               EQU $c5b5 ; world map: 1 while walking a path
DEF wMapPathReversed         EQU $c5b6 ; world map: path is walked backwards
DEF wGameBeaten              EQU $c5b8 ; set after clearing K.Rool Duel or K.Rool's Last Stand
DEF wFlatFloorMode           EQU $c5b9 ; nonzero on shop/menu screens: movement uses no level map
DEF wClockFrames             EQU $c5ba ; frame counter (0-59) of the play time clock
DEF wMusicOffsetFlag         EQU $c5bb ; nonzero: the next LoadStage adds $14 to the song id, then clears this
DEF wHintToggle              EQU $c5bc ; alternates between the two hints of a world
DEF wTimeAttackSavePtr       EQU $c5bd ; big-endian SRAM address: $A350, $A383 or $A3B6
DEF wLostWorldGateFlags      EQU $c5bf ; bit 1 = 35 DK coin check passed, bit 0 = Last Stand check passed
IF _ENGLISH
DEF wParticleType            EQU $c5c0 ; falling particles from the level header: 0 snow, 1 rain, $FF none (reused by the card game)
ELIF _JAPANESE
DEF wParticleType            EQU $c5c1 ; falling particles from the level header: 0 snow, 1 rain, $FF none (reused by the card game)
ENDC
DEF wTextPrintState_JPProto  EQU $c5c0
DEF wTextPrintState_JP       EQU $c5c0
IF _ENGLISH
DEF wParticleRise            EQU $c5c1 ; cleared every frame in levels; nonzero would allow the unused floating state (card game: end timer)
ELIF _JAPANESE
DEF wParticleRise            EQU $c5c2 ; cleared every frame in levels; nonzero would allow the unused floating state (card game: end timer)
ENDC
IF _ENGLISH
DEF wC5C2                    EQU $c5c2
ELIF _JAPANESE
DEF wC5C2                    EQU $c5c3
ENDC
IF _ENGLISH
DEF wCardGameWon             EQU $c5c3 ; card game result read by the shop (used for something else in levels)
ELIF _JAPANESE
DEF wCardGameWon             EQU $c5c4 ; card game result read by the shop (used for something else in levels)
ENDC
IF _ENGLISH
DEF wMetaspriteTemp          EQU $c5c4 ; scratch in DrawMetasprite
ELIF _JAPANESE
DEF wMetaspriteTemp          EQU $c5c5 ; scratch in DrawMetasprite
ENDC
IF _ENGLISH
DEF wC5C5                    EQU $c5c5
ELIF _JAPANESE
DEF wC5C5                    EQU $c5c6
ENDC
IF _ENGLISH
DEF wCameraStepX             EQU $c5c6 ; camera X movement this frame, -4..4
ELIF _JAPANESE
DEF wCameraStepX             EQU $c5c7 ; camera X movement this frame, -4..4
ENDC
IF _ENGLISH
DEF wCameraStepY             EQU $c5c7 ; camera Y movement this frame, -4..4
ELIF _JAPANESE
DEF wCameraStepY             EQU $c5c8 ; camera Y movement this frame, -4..4
ENDC
IF _ENGLISH
DEF wParticleSpawnX          EQU $c5c8 ; running X position for new weather particles and bubbles
ELIF _JAPANESE
DEF wParticleSpawnX          EQU $c5c9 ; running X position for new weather particles and bubbles
ENDC
IF _ENGLISH
DEF wParticleTimer           EQU $c5c9 ; frames to the next weather particle or bubble
ELIF _JAPANESE
DEF wParticleTimer           EQU $c5ca ; frames to the next weather particle or bubble
ENDC
IF _ENGLISH
DEF wParticles               EQU $c5ca ; weather and bubble slots of 3 bytes; also the 20 cards of the pairs game (bit 7 = face down)
ELIF _JAPANESE
DEF wParticles               EQU $c5cb ; weather and bubble slots of 3 bytes; also the 20 cards of the pairs game (bit 7 = face down)
ENDC
IF _ENGLISH
DEF wC5DE                    EQU $c5de
ELIF _JAPANESE
DEF wC5DE                    EQU $c5df
ENDC
IF _ENGLISH
DEF wC5DF                    EQU $c5df
ELIF _JAPANESE
DEF wC5DF                    EQU $c5e0
ENDC
IF _ENGLISH
DEF wC5E0                    EQU $c5e0
ELIF _JAPANESE
DEF wC5E0                    EQU $c5e1
ENDC
IF _ENGLISH
DEF wC5E1                    EQU $c5e1
ELIF _JAPANESE
DEF wC5E1                    EQU $c5e2
ENDC
IF _ENGLISH
DEF wC5E2                    EQU $c5e2
ELIF _JAPANESE
DEF wC5E2                    EQU $c5e3
ENDC
IF _ENGLISH
DEF wWaterLine               EQU $c5e3 ; level water line position (stored complemented, big-endian word)
ELIF _JAPANESE
DEF wWaterLine               EQU $c5e4 ; level water line position (stored complemented, big-endian word)
ENDC
IF _ENGLISH
DEF wC5E4                    EQU $c5e4
ELIF _JAPANESE
DEF wC5E4                    EQU $c5e5
ENDC
IF _ENGLISH
DEF wBossPathPtr             EQU $c5e5 ; big-endian pointer to the current path point; cursor column/row in the pairs game
ELIF _JAPANESE
DEF wBossPathPtr             EQU $c5e6 ; big-endian pointer to the current path point; cursor column/row in the pairs game
ENDC
IF _ENGLISH
DEF wC5E6                    EQU $c5e6
ELIF _JAPANESE
DEF wC5E6                    EQU $c5e7
ENDC
IF _ENGLISH
DEF wBossPathNewPoint        EQU $c5e7 ; $FF when a new path point was just selected
ELIF _JAPANESE
DEF wBossPathNewPoint        EQU $c5e8 ; $FF when a new path point was just selected
ENDC
IF _ENGLISH
DEF wMenuScrollY             EQU $c5e8 ; SCY used by UpdateMenuScreen
ELIF _JAPANESE
DEF wMenuScrollY             EQU $c5e9 ; SCY used by UpdateMenuScreen
ENDC
IF _ENGLISH
DEF wObjectExtraPtr          EQU $c5e9 ; low byte of the current object's wObjectExtra entry
ELIF _JAPANESE
DEF wObjectExtraPtr          EQU $c5ea ; low byte of the current object's wObjectExtra entry
ENDC
IF _ENGLISH
DEF wLevelWidth              EQU $c5ea ; level width in 32 pixel blocks
ELIF _JAPANESE
DEF wLevelWidth              EQU $c5eb ; level width in 32 pixel blocks
ENDC
IF _ENGLISH
DEF wLevelHeight             EQU $c5eb ; level height in 32 pixel blocks
ELIF _JAPANESE
DEF wLevelHeight             EQU $c5ec ; level height in 32 pixel blocks
ENDC
IF _ENGLISH
DEF wC5EC                    EQU $c5ec
ELIF _JAPANESE
DEF wC5EC                    EQU $c5ed
ENDC
IF _ENGLISH
DEF wC5ED                    EQU $c5ed
ELIF _JAPANESE
DEF wC5ED                    EQU $c5ee
ENDC
IF _ENGLISH
DEF wC5EE                    EQU $c5ee
ELIF _JAPANESE
DEF wC5EE                    EQU $c5ef
ENDC
IF _ENGLISH
DEF wBonusTimerTiles         EQU $c5ef ; sprite tile base of the bonus timer, 0 = none
ELIF _JAPANESE
DEF wBonusTimerTiles         EQU $c5f0 ; sprite tile base of the bonus timer, 0 = none
ENDC
IF _ENGLISH
DEF wDrawnBonusTimer         EQU $c5f0 ; last timer value drawn, $FF = redraw
ELIF _JAPANESE
DEF wDrawnBonusTimer         EQU $c5f1 ; last timer value drawn, $FF = redraw
ENDC
IF _ENGLISH
DEF wCharacterBeforeBonus    EQU $c5f1 ; character when the bonus barrel was entered
ELIF _JAPANESE
DEF wCharacterBeforeBonus    EQU $c5f2 ; character when the bonus barrel was entered
ENDC
IF _ENGLISH
DEF wOnPlatform              EQU $c5f2 ; 1 while standing on a platform object
ELIF _JAPANESE
DEF wOnPlatform              EQU $c5f3 ; 1 while standing on a platform object
ENDC
IF _ENGLISH
DEF wLevelEndTimer           EQU $c5f3 ; counts down every 4 frames; at 0 the level ends
ELIF _JAPANESE
DEF wLevelEndTimer           EQU $c5f4 ; counts down every 4 frames; at 0 the level ends
ENDC
IF _ENGLISH
DEF wType5ObjectCount        EQU $c5f4 ; decremented when an object of type 5 is removed (Kiddy/Dixie only)
ELIF _JAPANESE
DEF wType5ObjectCount        EQU $c5f5 ; decremented when an object of type 5 is removed (Kiddy/Dixie only)
ENDC
IF _ENGLISH
DEF wMapAutoWalk             EQU $c5f5 ; 1 makes the map walk to the next node by itself
ELIF _JAPANESE
DEF wMapAutoWalk             EQU $c5f6 ; 1 makes the map walk to the next node by itself
ENDC
IF _ENGLISH
DEF wSavedClock              EQU $c5f6 ; 3 bytes: play clock kept during Time Attack; holds the last run afterwards
ELIF _JAPANESE
DEF wSavedClock              EQU $c5f7 ; 3 bytes: play clock kept during Time Attack; holds the last run afterwards
ENDC
IF _ENGLISH
DEF wTimerDigitsShown        EQU $c5f9 ; 3 bytes: minutes, seconds, hundredths currently drawn
ELIF _JAPANESE
DEF wTimerDigitsShown        EQU $c5fa ; 3 bytes: minutes, seconds, hundredths currently drawn
ENDC
IF _ENGLISH
DEF wC5FA                    EQU $c5fa
ELIF _JAPANESE
DEF wC5FA                    EQU $c5fb
ENDC
IF _ENGLISH
DEF wC5FB                    EQU $c5fb
ELIF _JAPANESE
DEF wC5FB                    EQU $c5fc
ENDC
IF _ENGLISH
DEF wKegRebounded            EQU $c5fc ; 1 after a steel keg has bounced off one wall; a second wall ends it
ELIF _JAPANESE
DEF wKegRebounded            EQU $c5fd ; 1 after a steel keg has bounced off one wall; a second wall ends it
ENDC
IF _ENGLISH
DEF wTimeAttackAllBeaten     EQU $c5fe ; 1 = show the congratulations once
ELIF _JAPANESE
DEF wTimeAttackAllBeaten     EQU $c5ff ; 1 = show the congratulations once
ENDC
DEF wMapRowPointers          EQU $c600 ; big-endian pointer per map row, the last row repeated 4 times; the level map itself follows
DEF wC610                    EQU $c610
DEF wC620                    EQU $c620
DEF wC630                    EQU $c630
DEF wC640                    EQU $c640
DEF wC650                    EQU $c650
DEF wDialogueRows_JPProto    EQU $c660
DEF wDialogueRows_JP         EQU $c660
DEF wC6A0                    EQU $c6a0
DEF wMapSaveCopy             EQU $cf00 ; copy of SRAM $a300-$a34f used by the map
DEF wCF0D                    EQU $cf0d
DEF wCF16                    EQU $cf16
DEF wCF1C                    EQU $cf1c
DEF wCF44                    EQU $cf44
DEF wD000                    EQU $d000
DEF wTitleInputRing          EQU $d100 ; 256-byte ring of title-screen presses
DEF wTitleInputLog           EQU $d100
DEF wTextGlyphTiles_JPProto  EQU $d200
DEF wTextGlyphTiles_JP       EQU $d200
DEF wTextTimeDigits_JPProto  EQU $d240
DEF wTextTimeDigits_JP       EQU $d240
DEF wTextCoinDigits_JPProto  EQU $d280
DEF wTextCoinDigits_JP       EQU $d280
DEF wMusicTempoPhase         EQU $daf6 ; tempo accumulator
DEF wMusicTempo              EQU $daf7 ; added to the phase every update
DEF wMusicTickFlag           EQU $daf8 ; bit 7 = phase overflowed, one music tick this update
DEF wMusicSweep              EQU $dafb ; NR10 value written while channel 1 has no SFX
DEF wDB00                    EQU $db00
DEF wSoundCh1SfxActive       EQU $db39 ; non-zero (2*id-1) while a sound effect owns the channel
DEF wMapObjectIndex          EQU $db80 ; per map page ($C6xx up): index of its first entry in the SRAM list at $A400
DEF wMetatilePlanes          EQU $dbd0 ; metatile tile table: address lo, hi
DEF wMetatileBank            EQU $dbd2
DEF wMetatileBank_JP         EQU $dbd2
DEF wMapStrip                EQU $dbd8 ; expanded tiles of the strip to draw
DEF wTileStripBuffer         EQU $dbd8
DEF wAttributeTablePtr       EQU $dbf8
DEF wAttributeTableBank      EQU $dbfa
DEF wLevelBGPalettePtr       EQU $dbfb
DEF wDC00                    EQU $dc00
DEF wRowDrawCode             EQU $dc80 ; generated code
DEF wRowDrawSource           EQU $dc83
DEF wDC86                    EQU $dc86
DEF wDC87                    EQU $dc87
DEF wDC88                    EQU $dc88
DEF wDD00                    EQU $dd00
DEF wColumnDrawCode          EQU $dd80 ; generated code
DEF wColumnDrawSource        EQU $dd84
DEF wDD87                    EQU $dd87
DEF wDD88                    EQU $dd88
DEF wDD89                    EQU $dd89
DEF wDE00                    EQU $de00
DEF wScrollX                 EQU $de80 ; camera X (BE word)
DEF wDE81                    EQU $de81
DEF wScrollY                 EQU $de82 ; camera Y (BE word)
DEF wDE83                    EQU $de83
DEF wBlockScrollX            EQU $de84 ; camera X in 8 pixel tiles (BE word), used by the object scan
DEF wDE85                    EQU $de85
DEF wBlockScrollY            EQU $de86 ; camera Y in 8 pixel tiles (BE word)
DEF wDE87                    EQU $de87
DEF wLastBlockScrollX        EQU $de88 ; previous tile camera X, big-endian
DEF wDE89                    EQU $de89
DEF wLastBlockScrollY        EQU $de8a
DEF wDE8B                    EQU $de8b
DEF wStripColumn             EQU $de8c ; tilemap column of the strip
DEF wStripRow                EQU $de8d
DEF wStripPending            EQU $de8e
DEF wScreenOffsetX           EQU $de8f ; added to a world X to get screen X + $30 (BE word)
DEF wDE90                    EQU $de90
DEF wScreenOffsetY           EQU $de91 ; added to a world Y to get screen Y + $30 (BE word)
DEF wDE92                    EQU $de92
DEF wCameraLookahead         EQU $de93 ; horizontal look-ahead; BCD seconds in the pairs game
DEF wDE94                    EQU $de94
DEF wObjectScanPhase         EQU $de95 ; alternates column and row scans
DEF wScanBlockX              EQU $de96 ; block column being scanned
DEF wScanBlockY              EQU $de97 ; block row being scanned
DEF wLastScanBlockX          EQU $de98 ; previous camera block X
DEF wLastScanBlockY          EQU $de99 ; previous camera block Y
DEF wSpawnBlockX             EQU $de9a ; block X of the marker being queued or spawned
DEF wSpawnBlockY             EQU $de9b ; block Y of the marker being queued or spawned
DEF wDespawnObjectSlot       EQU $de9c ; object slot checked by DespawnFarObjects, 0-7
DEF wDespawnCollectibleSlot  EQU $de9d ; slot checked by DespawnFarCollectibles, 0-19
DEF wDE9E                    EQU $de9e
DEF wBitBuffer               EQU $de9f ; bit buffer of the tilemap decompressor
DEF wBitsLeft                EQU $dea0 ; bits left + 1
DEF wDEA1                    EQU $dea1
DEF wDEA2                    EQU $dea2
DEF wAHeldFrames             EQU $dea3 ; number of frames A has been held
DEF wForwardInput            EQU $dea4 ; held buttons with Left/Right swapped to Backward (bit 5)/Forward (bit 4)
DEF wForwardInputPressed     EQU $dea5 ; newly pressed buttons, same mapping
DEF wRandomState             EQU $dea6 ; 4 bytes
DEF wDEA7                    EQU $dea7
DEF wDEA8                    EQU $dea8
DEF wDEA9                    EQU $dea9
DEF wRandomSeed              EQU $deaa
DEF wTemp                    EQU $deab ; general scratch byte
DEF wTemp2                   EQU $deac ; scratch byte, often a saved bank
DEF wSpriteCountTemp         EQU $dead ; OAM bytes (DrawMetasprite) / tile count (DecompressTiles)
DEF wSavedSP                 EQU $deae ; stack pointer saved while SP is used for fast copies
DEF wDEAF                    EQU $deaf
DEF wTransferWritePtr        EQU $deb0 ; big-endian
DEF wDEB1                    EQU $deb1
DEF wGfxPhase                EQU $deb4 ; 0-2, advanced after each VBlank transfer; staggers tile uploads
DEF wSpriteQueueCursor       EQU $deb5 ; big-endian pointer into C0B0
DEF wDEB6                    EQU $deb6
DEF wDEB7                    EQU $deb7
DEF wDEB8                    EQU $deb8
DEF wNewTransferCount        EQU $deba ; scratch in QueueTileTransfer
DEF wOamOffset               EQU $debb ; next free byte in the OAM buffer, $FF = full
DEF wMoveX                   EQU $debc ; whole pixels to move in X, collision routine input
DEF wMoveY                   EQU $debd ; whole pixels to move in Y, collision routine input
DEF wCollisionFlags          EQU $debe ; in: physics flags; out: collision result (bit 0 ground, 1 wall, 2 horizontal rope, 3 vertical rope, 4 sticky, 5 hazard, 6 rope top)
DEF wTileAttributes          EQU $debf ; attribute byte of the touched block
DEF wSlopeType               EQU $dec0 ; slope type under the feet, low nibble indexes SlopePushTable
DEF wPosInBlockX             EQU $dec1 ; X within the 32 pixel block
DEF wPosInBlockY             EQU $dec2 ; Y within the 32 pixel block
DEF wTileAttrCentre          EQU $dec3 ; rope probe: attributes at the player
DEF wTileAttrLeft            EQU $dec4 ; rope probe: left
DEF wTileAttrRight           EQU $dec5 ; rope probe: right
DEF wTileAttrBelow           EQU $dec6 ; rope probe: 4 tiles lower
DEF wTileAttrAbove           EQU $dec7 ; rope probe: row above
DEF wTileAttrAboveLeft       EQU $dec8 ; rope probe: above left
DEF wTileAttrAboveRight      EQU $dec9 ; rope probe: above right
DEF wFloorDistance           EQU $deca ; pixels to the floor below, $60 = none found
DEF wCollectibleAnimClock    EQU $decb ; 0-31
DEF wPlayerBox               EQU $decc ; player hitbox (right, left, bottom, top); reused as negated player X/Y words while updating objects
DEF wDECD                    EQU $decd
DEF wDECE                    EQU $dece
DEF wDECF                    EQU $decf
DEF wSpriteAttributes        EQU $ded0 ; attribute bits ORed into every sprite drawn
DEF wBananaHudY              EQU $ded1 ; slide position, 0-$1e
DEF wBananaHudTimer          EQU $ded2 ; set to $78 when a collectible is touched
DEF wDrawnBananas            EQU $ded3 ; banana count last drawn in the HUD
DEF wDrawnLives              EQU $ded4
DEF wSpawnQueueHead          EQU $ded5 ; write counter
DEF wKongLetterTiles         EQU $def7 ; sprite tile slot of the letters, 0 = not loaded
DEF wKongLetterTimer         EQU $def8 ; frames the letters stay out
DEF wKongLetterSlide         EQU $def9 ; slide position
DEF wCameraBlockX            EQU $defa ; camera block X for the despawn check
DEF wCameraBlockY            EQU $defb ; camera block Y for the despawn check
DEF wPlatformTimer           EQU $defc ; 4 frame timer renewed while standing on a platform object
DEF wPlatformSlot            EQU $defd ; slot offset of that platform
DEF wDF00                    EQU $df00
DEF wPlayerFrameBank         EQU $df01 ; bank of the current sprite frame
DEF wPlayerFramePtr          EQU $df02 ; OAM layout of the current frame (BE word)
DEF wDF05                    EQU $df05
DEF wDF06                    EQU $df06
DEF wDF07                    EQU $df07
DEF wDF08                    EQU $df08
DEF wPlayerFacing            EQU $df09 ; 0 right, 1 left
DEF wPlayerFrame             EQU $df0a ; animation frame; bit 7 = tiles already queued
DEF wDF0B                    EQU $df0b
DEF wPlayerTargetXVel        EQU $df0e ; velocity the player accelerates toward
DEF wPlayerTargetYVel        EQU $df0f ; target Y velocity; $46 is added when gravity is on
DEF wDF10                    EQU $df10
DEF wDF11                    EQU $df11
DEF wPlayerPhysics           EQU $df12 ; bit 0 tile collision, 1 gravity, 2 on a rope, 3 rope is horizontal, 4 attacking
DEF wDF13                    EQU $df13
DEF wPlayerSlope             EQU $df14 ; slope type under the player
DEF wPlayerContact           EQU $df15 ; bit 0 ground, 1 wall, 2 horizontal rope, 3 vertical rope, 4 sticky, 5 hazard, 6 rope top
DEF wPlayerAnimTimer         EQU $df18 ; frames left for the current animation frame
DEF wPlayerFlags             EQU $df1a ; bit 0 animation finished, 1 pushing against a wall, 2 hidden; high nibble = category of the touched object
DEF wLandTriggerDistance     EQU $df1c ; see animation command $92; 0 = off
DEF wContactX                EQU $df20 ; half distance to the touched object, sign gives knockback direction
DEF wContactTimer            EQU $df22 ; object collision is off while nonzero
DEF wKongLetters             EQU $df23 ; bits 0-3 K,O,N,G collected; bit 4 = extra life given
DEF wLaunchTimerY            EQU $df25 ; barrel launch timer; swim/flap stroke timer
DEF wLaunchTimerX            EQU $df26 ; frames without air steering after a barrel launch
DEF wCarriedSlot             EQU $df28 ; slot offset of the carried object, $FF = none
DEF wDF29                    EQU $df29
DEF wPlayerSubmerged         EQU $df2a ; 1 while the player is below the water line
DEF wDF2B                    EQU $df2b
DEF wPlayerGroundAccel       EQU $df2d ; high nibble frame mask, low nibble shift
DEF wPlayerDefaultState      EQU $df2f ; state restored after damage
DEF wDF30                    EQU $df30
DEF wCoinCounterTimer        EQU $df50
DEF wCoinCounterValue        EQU $df51
DEF wDrawnCoinCounter        EQU $df52
DEF wCoinCounterDelay        EQU $df53 ; frames until the new value shows
DEF wCoinCounterTiles        EQU $df54
DEF wPopupReady              EQU $df55 ; 1 once the digits are loaded
DEF wSfxRequest1             EQU $df56 ; sound request, 0 = none
DEF wSfxRequest2             EQU $df57 ; sound request, 0 = none
DEF wSfxRequest3             EQU $df58 ; sound request, 0 = none
DEF wSfxRequest4             EQU $df59 ; sound request, 0 = none
DEF wExitLevel               EQU $df5a ; nonzero ends the level loop
DEF wCollectibleTile         EQU $df5b ; current tile of the spinning collectible
DEF wStateHandlerTable       EQU $df5d ; current character's handler table (BE word)
DEF wStateAnimTable          EQU $df5f ; current character's animation table (BE word)
DEF wClimbingOntoRope        EQU $df61 ; 1 for one frame after stepping down onto a rope top
DEF wLevelProperties         EQU $df62 ; bit 0 slippery, 3 start facing left (not used at checkpoints), 5 camera holds Y when jumping off a rope or platform (set in no header), 6 water line r
DEF wLevelBottom             EQU $df63 ; Y (BE word at DF63/DF64) below which the player falls out; DF64 doubles as file menu selection outside levels
DEF wLevelBottomLo           EQU $df64
DEF wShopDoAction            EQU $df65 ; shop left by buying the card game / saving
DEF wPlayerLeaving           EQU $df67 ; 1 dying, 2 leaving through an exit; ignores input effects and collisions
DEF wInitialSpawn            EQU $df68 ; 1 while InitObjects fills the first screen
DEF wPlayerFreezeTimer       EQU $df69 ; player is neither updated nor drawn while nonzero
DEF wBlankTimer              EQU $df6a ; frames until the palettes are switched on; input is ignored meanwhile
DEF wPartnerIconDirty        EQU $df6b ; reload the partner icon tiles
DEF wStageCleared            EQU $df6e ; 1 when the level or bonus stage was completed
DEF wRawHeldButtons          EQU $df6f ; shops: real held buttons
DEF wShopDone                EQU $df70 ; scene loop ends when non-zero
DEF wLevelObjects            EQU $df71 ; bank and BE pointer of the level's object list
DEF wUnusedObjectSetPointer  EQU $df74 ; written only by dead code 00:3205
DEF wBlockCollision          EQU $df77 ; bank and BE pointer of the block collision table (4 bytes per block: shape, attributes for left and right half)
DEF wInBonusStage            EQU $df7a ; 1 when the loaded header is a bonus stage header
DEF wWaterRow                EQU $df7b ; header +5, $FF = no water
DEF wCollisionColumn         EQU $df7c ; 5 map cells copied for the floor check
DEF wCastIndex               EQU $df7d ; line of the ending cast list; index into CastScripts
DEF wTextPtr                 EQU $df7e ; big-endian, DF7E-DF7F
DEF wDF7F                    EQU $df7f
DEF wTextReady               EQU $df80 ; 1 = next script text may be drawn
DEF wTextTimer               EQU $df82 ; shops: $b4 frames per text. Map: DF82-DF86 = current path segment
DEF wDF83                    EQU $df83
DEF wDF84                    EQU $df84
DEF wDF86                    EQU $df86
DEF wMapPathPtr              EQU $df87 ; big-endian
DEF wMapLinkPtr              EQU $df89 ; big-endian
DEF wShopScriptPtr           EQU $df8b ; big-endian, DF8B-DF8C
DEF wBossShotSpeed           EQU $df8c ; Barbos fight: homing speed (shared scratch)
DEF wBossVulnerable          EQU $df8d ; K. Rool and Bleak: 1 while a barrel hit counts; Barbos: frames without a Lurchin
DEF wMenuState8E             EQU $df8e ; cleared by SetupMenuScreen
DEF wInputFreeze             EQU $df8f ; frames the pad is ignored
DEF wMapCoordTable           EQU $df90 ; big-endian pointer for the current map
DEF wDF91                    EQU $df91
DEF wMapAutoWalkTable        EQU $df92 ; big-endian pointer for the current map
DEF wDF93                    EQU $df93
DEF wMapLinkTable            EQU $df94 ; big-endian pointer for the current map
DEF wDF95                    EQU $df95
DEF wMapNameTable            EQU $df96 ; big-endian pointer for the current map
DEF wDF97                    EQU $df97
DEF wMapPathTable            EQU $df98 ; big-endian pointer for the current map
DEF wDF99                    EQU $df99
DEF wMapNodeTable            EQU $df9a ; big-endian pointer for the current map
DEF wDF9B                    EQU $df9b
DEF wRopeSpeed               EQU $df9c ; speed of the moving ropes in levels $1B-$1D, chosen by player X (05:4b78); signed, added to the target X velocity while the player is on a rope; menus
DEF wScreenFlashes           EQU $df9d ; remaining screen flashes (Ugly Ducting and Haunted Hollows)
DEF wUnusedPlayerCounter     EQU $df9f ; incremented on every player update, never read
DEF wDFA1                    EQU $dfa1
DEF wBGPalettePtr            EQU $dfa2
DEF wBGPaletteBank           EQU $dfa4
DEF wAttributeStripBuffer    EQU $dfa9
DEF wDFFF                    EQU $dfff
DEF hFF80                    EQU $ff80
DEF hTransferCursor          EQU $ffa0 ; low byte of the next entry in the transfer queue
DEF hPlainGameBoy            EQU $ffa1 ; nonzero = not on a Super Game Boy (palettes complemented when 0)
IF !_JP
DEF hSaveFileOffset          EQU $ffa3 ; $00, $50 or $a0
ELIF _JP
DEF hSaveFileOffset          EQU $ffa2 ; $00, $50 or $a0
ENDC
IF !_JP
DEF hParentLevel             EQU $ffa4 ; level to return to after a bonus stage
ELIF _JP
DEF hParentLevel             EQU $ffa3 ; level to return to after a bonus stage
ENDC
IF !_JP
DEF hBonusIndex              EQU $ffa5 ; 0-2, which bonus of the level
ELIF _JP
DEF hBonusIndex              EQU $ffa4 ; 0-2, which bonus of the level
ENDC
IF !_JP
DEF hFFA6                    EQU $ffa6
ELIF _JP
DEF hFFA6                    EQU $ffa5
ENDC
IF !_JP
DEF hCheckpointLevel         EQU $ffa7 ; level whose checkpoint was reached, $FF = none
ELIF _JP
DEF hCheckpointLevel         EQU $ffa6 ; level whose checkpoint was reached, $FF = none
ENDC
IF !_JP
DEF hCheckpointLetters       EQU $ffa8 ; KONG letters held at the checkpoint
ELIF _JP
DEF hCheckpointLetters       EQU $ffa7 ; KONG letters held at the checkpoint
ENDC
IF !_JP
DEF hFFA9                    EQU $ffa9
ELIF _JP
DEF hFFA9                    EQU $ffa8
ENDC
IF !_JP
DEF hFFAA                    EQU $ffaa
ELIF _JP
DEF hFFAA                    EQU $ffa9
ENDC
IF !_JP
DEF hFFAB                    EQU $ffab
ELIF _JP
DEF hFFAB                    EQU $ffaa
ENDC
IF !_JP
DEF hFFAC                    EQU $ffac
ELIF _JP
DEF hFFAC                    EQU $ffab
ENDC
IF !_JP
DEF hFFAD                    EQU $ffad
ELIF _JP
DEF hFFAD                    EQU $ffac
ENDC
IF !_JP
DEF hFFAE                    EQU $ffae
ELIF _JP
DEF hFFAE                    EQU $ffad
ENDC
IF !_JP
DEF hFFAF                    EQU $ffaf
ELIF _JP
DEF hFFAF                    EQU $ffae
ENDC
IF !_JP
DEF hFFB0                    EQU $ffb0
ELIF _JP
DEF hFFB0                    EQU $ffaf
ENDC
IF !_JP
DEF hFFB1                    EQU $ffb1
ELIF _JP
DEF hFFB1                    EQU $ffb0
ENDC
IF !_JP
DEF hFFB2                    EQU $ffb2
ELIF _JP
DEF hFFB2                    EQU $ffb1
ENDC
IF !_JP
DEF hFFB3                    EQU $ffb3
ELIF _JP
DEF hFFB3                    EQU $ffb2
ENDC
IF !_JP
DEF hFFB4                    EQU $ffb4
ELIF _JP
DEF hFFB4                    EQU $ffb3
ENDC
IF !_JP
DEF hFFB5                    EQU $ffb5
ELIF _JP
DEF hFFB5                    EQU $ffb4
ENDC
IF !_JP
DEF hFFB6                    EQU $ffb6
ELIF _JP
DEF hFFB6                    EQU $ffb5
ENDC
IF !_JP
DEF hObjectDistances         EQU $ffb7 ; 8 x,y pairs: half distance from player to object, $7F = empty
ELIF _JP
DEF hObjectDistances         EQU $ffb6 ; 8 x,y pairs: half distance from player to object, $7F = empty
ENDC
IF !_JP
DEF hFFB8                    EQU $ffb8
ELIF _JP
DEF hFFB8                    EQU $ffb7
ENDC
DEF hFFD0                    EQU $ffd0
IF !_JP
DEF hSpawnParam0             EQU $ffd7 ; first parameter for a spawned object
ELIF _JP
DEF hSpawnParam0             EQU $ffd6 ; first parameter for a spawned object
ENDC
IF !_JP
DEF hSpawnParam1             EQU $ffd8 ; second parameter for a spawned object
ELIF _JP
DEF hSpawnParam1             EQU $ffd7 ; second parameter for a spawned object
ENDC
IF !_JP
DEF hFFD9                    EQU $ffd9
ELIF _JP
DEF hFFD9                    EQU $ffd8
ENDC
IF !_JP
DEF hFFDA                    EQU $ffda
ELIF _JP
DEF hFFDA                    EQU $ffd9
ENDC
IF !_JP
DEF hFFDF                    EQU $ffdf
ELIF _JP
DEF hFFDF                    EQU $ffde
ENDC
IF !_JP
DEF hDefaultObjectY          EQU $ffe0 ; sub-cell Y used when a record gives 0
ELIF _JP
DEF hDefaultObjectY          EQU $ffdf ; sub-cell Y used when a record gives 0
ENDC
IF !_JP
DEF hDemoActive              EQU $ffe1
ELIF _JP
DEF hDemoActive              EQU $ffe0
ENDC
DEF hDemoInputPtr_JP         EQU $ffe1
DEF hDemoPointer             EQU $ffe2 ; 2 bytes, big-endian, bank $14
IF !_JP
DEF hDemoFrames              EQU $ffe4 ; frames left in this pair
ELIF _JP
DEF hDemoFrames              EQU $ffe3 ; frames left in this pair
ENDC
IF !_JP
DEF hDemoButtons             EQU $ffe5
ELIF _JP
DEF hDemoButtons             EQU $ffe4
ENDC
IF !_JP
DEF hHudLine                 EQU $ffe6 ; scanline of the status bar
ELIF _JP
DEF hHudLine                 EQU $ffe5 ; scanline of the status bar
ENDC
IF !_JP
DEF hVramQueueLimit          EQU $ffe7 ; VRAM transfer limit derived from HUD height
ELIF _JP
DEF hVramQueueLimit          EQU $ffe6 ; VRAM transfer limit derived from HUD height
ENDC
IF !_JP
DEF hVramQueueMax            EQU $ffe8 ; largest number of queued VRAM transfers
ELIF _JP
DEF hVramQueueMax            EQU $ffe7 ; largest number of queued VRAM transfers
ENDC
IF !_JP
DEF hFFE9                    EQU $ffe9
ELIF _JP
DEF hFFE9                    EQU $ffe8
ENDC
IF !_JP
DEF hBonusCount              EQU $ffea ; number of bonus stages in the level
ELIF _JP
DEF hBonusCount              EQU $ffe9 ; number of bonus stages in the level
ENDC
IF !_JP
DEF hWaterLineActive         EQU $ffeb ; 1 when the next STAT interrupt is the water line, 0 for the status bar
ELIF _JP
DEF hWaterLineActive         EQU $ffea ; 1 when the next STAT interrupt is the water line, 0 for the status bar
ENDC
IF !_JP
DEF hWaterSplitEnabled       EQU $ffec ; header flag bit 6
ELIF _JP
DEF hWaterSplitEnabled       EQU $ffeb ; header flag bit 6
ENDC
IF !_JP
DEF hSavedBananas            EQU $ffed ; banana count kept during a star stage
ELIF _JP
DEF hSavedBananas            EQU $ffec ; banana count kept during a star stage
ENDC
DEF hHudPalette              EQU $ffee ; BGP value set at the status bar
DEF hDefaultPalette          EQU $ffef ; $1B, or its complement without SGB
IF !_JP
DEF hFFF0                    EQU $fff0
ELIF _JP
DEF hFFF0                    EQU $ffef
ENDC
IF !_JP
DEF hWaterOffset             EQU $fff1 ; header +6 when flag bit 6 is set, else $FF
ELIF _JP
DEF hWaterOffset             EQU $fff0 ; header +6 when flag bit 6 is set, else $FF
ENDC
DEF hFFF2                    EQU $fff2
DEF hFFF4                    EQU $fff4
DEF hFFF5                    EQU $fff5
IF !_JP
DEF hBonusEndTimer           EQU $fff6 ; end delay of a failed bonus stage
ELIF _JP
DEF hBonusEndTimer           EQU $fff5 ; end delay of a failed bonus stage
ENDC
IF !_JP
DEF hOnRopeOrPlatform        EQU $fff7 ; set by ropes and platform objects, cleared on solid ground; read only by the unused camera hold (wLevelProperties bit 5)
ELIF _JP
DEF hOnRopeOrPlatform        EQU $fff6 ; set by ropes and platform objects, cleared on solid ground; read only by the unused camera hold (wLevelProperties bit 5)
ENDC
IF !_JP
DEF hTileAnimType            EQU $fff8 ; 0 none, 1 Falls, 2 Jungle
ELIF _JP
DEF hTileAnimType            EQU $fff7 ; 0 none, 1 Falls, 2 Jungle
ENDC
IF !_JP
DEF hFFF9                    EQU $fff9
ELIF _JP
DEF hFFF9                    EQU $fff8
ENDC
IF !_JP
DEF hFFFA                    EQU $fffa
ELIF _JP
DEF hFFFA                    EQU $fff9
ENDC
IF !_JP
DEF hTimeAttack              EQU $fffb ; nonzero in time attack mode
ELIF _JP
DEF hTimeAttack              EQU $fffa ; nonzero in time attack mode
ENDC
IF !_JP
DEF hShopNoSkip              EQU $fffc ; shops: 1 = after the card game, Left does not leave
ELIF _JP
DEF hShopNoSkip              EQU $fffb ; shops: 1 = after the card game, Left does not leave
ENDC
DEF hFFFC_JP                 EQU $fffc
