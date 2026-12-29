; RAM, HRAM and SRAM symbols. Generated names are the US v1.0 address; other builds may differ.
DEF sA000                    EQU $a000
DEF sA050                    EQU $a050
DEF sA0A0                    EQU $a0a0
DEF sWorkSave                EQU $a300 ; current game, same layout as a save file
DEF sMapFlags                EQU $a30d ; 7 bytes, one per map: bit 0 boss cleared, 1 all DK coins, 6 everything complete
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
DEF wC2E0                    EQU $c2e0
DEF wC300                    EQU $c300
DEF wC301                    EQU $c301
DEF wC3C0                    EQU $c3c0
DEF wStartPositions          EQU $c5a0 ; 5 x,y pairs in 32 pixel block units: start, checkpoint, return from bonus 1-3
DEF wBonusStageIds           EQU $c5aa ; 3 bonus stage numbers of this level, $FF = none
DEF wBonusReturnFacing       EQU $c5ad ; 3 facing values used after each bonus stage
DEF wExitCode                EQU $c5b1 ; $FF none, 0-2 bonus stage entered, 3 bonus stage finished
DEF wMapMoving               EQU $c5b5 ; world map: 1 while walking a path
DEF wMapPathReversed         EQU $c5b6 ; world map: path is walked backwards
DEF wGameBeaten              EQU $c5b8 ; set after clearing K.Rool Duel or K.Rool's Last Stand
DEF wFlatFloorMode           EQU $c5b9 ; nonzero on shop/menu screens: movement uses no level map
DEF wClockFrames             EQU $c5ba ; frame counter (0-59) of the play time clock
DEF wSkipMusicIntro          EQU $c5bb ; non-zero: 00:30ec adds $14 to the stage music id (intro-less version); set at 00:02d4 on every stage start, cleared at 05:63ff
DEF wHintToggle              EQU $c5bc ; alternates between the two hints of a world
DEF wC5BD                    EQU $c5bd
DEF wLostWorldGateFlags      EQU $c5bf ; bit 1 = 35 DK coin check passed, bit 0 = Last Stand check passed
IF _ENGLISH
DEF wParticleType            EQU $c5c0 ; falling particles from the level header: 0 snow, 1 leaves, $FF none (reused by the card game)
ELIF _JAPANESE
DEF wParticleType            EQU $c5c1 ; falling particles from the level header: 0 snow, 1 leaves, $FF none (reused by the card game)
ENDC
DEF wC5C0_JPProto            EQU $c5c0
DEF wC5C0_JP                 EQU $c5c0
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
DEF wC5C4                    EQU $c5c4
ELIF _JAPANESE
DEF wC5C4                    EQU $c5c5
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
DEF wC5C8                    EQU $c5c8
ELIF _JAPANESE
DEF wC5C8                    EQU $c5c9
ENDC
IF _ENGLISH
DEF wC5C9                    EQU $c5c9
ELIF _JAPANESE
DEF wC5C9                    EQU $c5ca
ENDC
IF _ENGLISH
DEF wC5CA                    EQU $c5ca
ELIF _JAPANESE
DEF wC5CA                    EQU $c5cb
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
DEF wC5E5                    EQU $c5e5
ELIF _JAPANESE
DEF wC5E5                    EQU $c5e6
ENDC
IF _ENGLISH
DEF wC5E6                    EQU $c5e6
ELIF _JAPANESE
DEF wC5E6                    EQU $c5e7
ENDC
IF _ENGLISH
DEF wC5E7                    EQU $c5e7
ELIF _JAPANESE
DEF wC5E7                    EQU $c5e8
ENDC
IF _ENGLISH
DEF wTextScrollY             EQU $c5e8 ; rSCY for the text area below the split
ELIF _JAPANESE
DEF wTextScrollY             EQU $c5e9 ; rSCY for the text area below the split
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
DEF wC5EF                    EQU $c5ef
ELIF _JAPANESE
DEF wC5EF                    EQU $c5f0
ENDC
IF _ENGLISH
DEF wC5F0                    EQU $c5f0
ELIF _JAPANESE
DEF wC5F0                    EQU $c5f1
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
DEF wC5F4                    EQU $c5f4
ELIF _JAPANESE
DEF wC5F4                    EQU $c5f5
ENDC
IF _ENGLISH
DEF wMapAutoWalk             EQU $c5f5 ; 1 makes the map walk to the next node by itself
ELIF _JAPANESE
DEF wMapAutoWalk             EQU $c5f6 ; 1 makes the map walk to the next node by itself
ENDC
IF _ENGLISH
DEF wC5F6                    EQU $c5f6
ELIF _JAPANESE
DEF wC5F6                    EQU $c5f7
ENDC
IF _ENGLISH
DEF wC5F9                    EQU $c5f9
ELIF _JAPANESE
DEF wC5F9                    EQU $c5fa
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
DEF wC5FC                    EQU $c5fc
ELIF _JAPANESE
DEF wC5FC                    EQU $c5fd
ENDC
IF _ENGLISH
DEF wC5FE                    EQU $c5fe
ELIF _JAPANESE
DEF wC5FE                    EQU $c5ff
ENDC
DEF wMapRowPointers          EQU $c600 ; big-endian pointer per map row, the last row repeated 4 times; the level map itself follows
DEF wC610                    EQU $c610
DEF wC620                    EQU $c620
DEF wC630                    EQU $c630
DEF wC640                    EQU $c640
DEF wC650                    EQU $c650
DEF wC660_JPProto            EQU $c660
DEF wC660_JP                 EQU $c660
DEF wC6A0                    EQU $c6a0
DEF wMapSaveCopy             EQU $cf00 ; copy of SRAM $a300-$a34f used by the map
DEF wCF0D                    EQU $cf0d
DEF wCF16                    EQU $cf16
DEF wCF1C                    EQU $cf1c
DEF wCF44                    EQU $cf44
DEF wD000                    EQU $d000
DEF wD100                    EQU $d100
DEF wD100_JP                 EQU $d100
DEF wD200_JPProto            EQU $d200
DEF wD200_JP                 EQU $d200
DEF wD240_JPProto            EQU $d240
DEF wD240_JP                 EQU $d240
DEF wD280_JPProto            EQU $d280
DEF wD280_JP                 EQU $d280
DEF wMusicTempoPhase         EQU $daf6 ; tempo accumulator
DEF wMusicTempo              EQU $daf7 ; added to the phase every update
DEF wMusicTickFlag           EQU $daf8 ; bit 7 = phase overflowed, one music tick this update
DEF wMusicSweep              EQU $dafb ; NR10 value written while channel 1 has no SFX
DEF wDB00                    EQU $db00
DEF wSoundCh1SfxActive       EQU $db39 ; non-zero (2*id-1) while a sound effect owns the channel
DEF wMapObjectIndex          EQU $db80 ; per map page ($C6xx up): index of its first entry in the SRAM list at $A400
DEF wDBD0                    EQU $dbd0
DEF wDBD2                    EQU $dbd2
DEF wDBD2_JP                 EQU $dbd2
DEF wDBD8                    EQU $dbd8
DEF wDBD8_JP                 EQU $dbd8
DEF wDBF8_JP                 EQU $dbf8
DEF wDBFA_JP                 EQU $dbfa
DEF wDBFB_JP                 EQU $dbfb
DEF wDC00                    EQU $dc00
DEF wDC80                    EQU $dc80
DEF wDC83_JP                 EQU $dc83
DEF wDC86                    EQU $dc86
DEF wDC87                    EQU $dc87
DEF wDC88                    EQU $dc88
DEF wDD00                    EQU $dd00
DEF wDD80                    EQU $dd80
DEF wDD84_JP                 EQU $dd84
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
DEF wDE88                    EQU $de88
DEF wDE89                    EQU $de89
DEF wDE8A                    EQU $de8a
DEF wDE8B                    EQU $de8b
DEF wDE8C                    EQU $de8c
DEF wDE8D                    EQU $de8d
DEF wDE8E                    EQU $de8e
DEF wScreenOffsetX           EQU $de8f ; added to a world X to get screen X + $30 (BE word)
DEF wDE90                    EQU $de90
DEF wScreenOffsetY           EQU $de91 ; added to a world Y to get screen Y + $30 (BE word)
DEF wDE92                    EQU $de92
DEF wDE93                    EQU $de93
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
DEF wDE9F                    EQU $de9f
DEF wDEA0                    EQU $dea0
DEF wDEA1                    EQU $dea1
DEF wDEA2                    EQU $dea2
DEF wAHeldFrames             EQU $dea3 ; number of frames A has been held
DEF wForwardInput            EQU $dea4 ; held buttons with Left/Right swapped to Backward (bit 5)/Forward (bit 4)
DEF wForwardInputPressed     EQU $dea5 ; newly pressed buttons, same mapping
DEF wDEA6                    EQU $dea6
DEF wDEA7                    EQU $dea7
DEF wDEA8                    EQU $dea8
DEF wDEA9                    EQU $dea9
DEF wDEAA                    EQU $deaa
DEF wTemp                    EQU $deab ; general scratch byte
DEF wTemp2                   EQU $deac ; scratch byte, often a saved bank
DEF wDEAD                    EQU $dead
DEF wSavedSP                 EQU $deae ; stack pointer saved while SP is used for fast copies
DEF wDEAF                    EQU $deaf
DEF wDEB0                    EQU $deb0
DEF wDEB1                    EQU $deb1
DEF wGfxPhase                EQU $deb4 ; 0-2, advanced after each VBlank transfer; staggers tile uploads
DEF wDEB5                    EQU $deb5
DEF wDEB6                    EQU $deb6
DEF wDEB7                    EQU $deb7
DEF wDEB8                    EQU $deb8
DEF wDEBA                    EQU $deba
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
DEF wDED1                    EQU $ded1
DEF wBananaHudTimer          EQU $ded2 ; set to $78 when a collectible is touched
DEF wDrawnBananas            EQU $ded3 ; banana count last drawn in the HUD
DEF wDED4                    EQU $ded4
DEF wSpawnQueueHead          EQU $ded5 ; write counter
DEF wDEF7                    EQU $def7
DEF wDEF8                    EQU $def8
DEF wDEF9                    EQU $def9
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
DEF wDF2A                    EQU $df2a
DEF wDF2B                    EQU $df2b
DEF wPlayerGroundAccel       EQU $df2d ; high nibble frame mask, low nibble shift
DEF wPlayerDefaultState      EQU $df2f ; state restored after damage
DEF wDF30                    EQU $df30
DEF wDF50                    EQU $df50
DEF wDF51                    EQU $df51
DEF wDF52                    EQU $df52
DEF wDF53                    EQU $df53
DEF wDF54                    EQU $df54
DEF wDF55                    EQU $df55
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
DEF wFileSelectMode          EQU $df64 ; 0 load, 1 clear, 2 save (reused in levels)
DEF wShopDoAction            EQU $df65 ; shop left by buying the card game / saving
DEF wPlayerLeaving           EQU $df67 ; 1 dying, 2 leaving through an exit; ignores input effects and collisions
DEF wDF68                    EQU $df68
DEF wPlayerFreezeTimer       EQU $df69 ; player is neither updated nor drawn while nonzero
DEF wBlankTimer              EQU $df6a ; frames until the palettes are switched on; input is ignored meanwhile
DEF wPartnerIconDirty        EQU $df6b ; reload the partner icon tiles
DEF wStageCleared            EQU $df6e ; 1 when the level or bonus stage was completed
DEF wRawHeldButtons          EQU $df6f ; shops: real held buttons
DEF wShopDone                EQU $df70 ; scene loop ends when non-zero
DEF wLevelObjects            EQU $df71 ; bank and BE pointer of the level's object list
DEF wDF74                    EQU $df74
DEF wBlockCollision          EQU $df77 ; bank and BE pointer of the block collision table (4 bytes per block: shape, attributes for left and right half)
DEF wInBonusStage            EQU $df7a ; 1 when the loaded header is a bonus stage header
DEF wDF7B                    EQU $df7b
DEF wTextTileBase            EQU $df7c ; first tile of the font
DEF wDF7D                    EQU $df7d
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
DEF wDF8C                    EQU $df8c
DEF wDF8D                    EQU $df8d
DEF wTeleporting             EQU $df8e ; leave the Bear shop to the right through the teleporter
DEF wDF8F                    EQU $df8f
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
DEF wLevelWind               EQU $df9c ; wind in levels $1B-$1D, chosen by player X (05:4B78); signed value added to the player's target X velocity in the air and on the ground
DEF wScreenFlashes           EQU $df9d ; remaining screen flashes (Ugly Ducting and Haunted Hollows)
DEF wUnusedPlayerCounter     EQU $df9f ; incremented on every player update, never read
DEF wDFA1                    EQU $dfa1
DEF wDFA2_JP                 EQU $dfa2
DEF wDFA4_JP                 EQU $dfa4
DEF wDFA9_JP                 EQU $dfa9
DEF wDFFF                    EQU $dfff
DEF hFF80                    EQU $ff80
DEF hFFA0                    EQU $ffa0
DEF hSGBFlag                 EQU $ffa1 ; 0 = running on Super Game Boy, 3 = not; set by 04:40df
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
DEF hFFD7                    EQU $ffd7
ELIF _JP
DEF hFFD7                    EQU $ffd6
ENDC
IF !_JP
DEF hFFD8                    EQU $ffd8
ELIF _JP
DEF hFFD8                    EQU $ffd7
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
DEF hFFE0                    EQU $ffe0
ELIF _JP
DEF hFFE0                    EQU $ffdf
ENDC
IF !_JP
DEF hFFE1                    EQU $ffe1
ELIF _JP
DEF hFFE1                    EQU $ffe0
ENDC
DEF hFFE1_JP                 EQU $ffe1
DEF hFFE2                    EQU $ffe2
IF !_JP
DEF hFFE4                    EQU $ffe4
ELIF _JP
DEF hFFE4                    EQU $ffe3
ENDC
IF !_JP
DEF hFFE5                    EQU $ffe5
ELIF _JP
DEF hFFE5                    EQU $ffe4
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
DEF hFFEC                    EQU $ffec
ELIF _JP
DEF hFFEC                    EQU $ffeb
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
DEF hFFF1                    EQU $fff1
ELIF _JP
DEF hFFF1                    EQU $fff0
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
DEF hFFF8                    EQU $fff8
ELIF _JP
DEF hFFF8                    EQU $fff7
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
