SECTION "Bank 03", ROMX[$4000], BANK[$03]

; bank number
Bank03Number:
	db BANK(@)

; 87 x 3-byte far pointers (bank, high, low), indexed by object type; 0 = none
ObjectInitPointers:
	farptr SneekInit
	farptr ReKoilInit
	farptr BuzzInit
	farptr BuzzVerticalInit
	farptr NikNakInit
	farptr KrimpInit
	farptr SkiddaInit
	farptr KongLetterInit
	farptr ExtraLifeBalloonInit
	farptr BananaBunchInit
	farptr BonusBarrelInit
	farptr StarBarrelInit
	farptr DKBarrelInit
	farptr WoodenBarrelInit
	farptr DefeatedKongInit
	farptr BonusStageCoinInit
	db 0, 0, 0
	db 0, 0, 0
	farptr WaterSplashInit
	farptr KobbleInit
	farptr CoinInit
	farptr KocoInit
	farptr KocoVerticalInit
	farptr BootyBirdInit
	farptr BootyBirdWalkerInit
	farptr KrushaInit
	farptr BarrelCannonInit
	farptr SteelKegInit
	farptr AnimalBarrelInit
	farptr SquitterWebInit
	farptr NoAnimalSignInit
	farptr MillPlatformInit
	farptr BountyBassInit
	farptr GoalFlagInit
	farptr BazzaInit
	farptr ExitTriggerInit
	farptr LurchinInit
	farptr BazzaSpawnerInit
	farptr WaterSplashUpdate
	farptr KlaspInit
	farptr BristlesInit
	farptr SquawksEggInit
	farptr NidInit
	farptr KrumpleInit
	farptr KlaspInit
	farptr InvisibleNoAnimalSignInit
	farptr LemguinInit
	farptr LemguinSpawnerInit
	farptr TobogganRiderInit
	farptr TobogganInit
	farptr KoinInit
	farptr MinkyInit
	farptr VerticalMoverInit
	farptr MinkyAcornInit
	farptr CrumblingPlatformInit
	farptr BarbosHomingLurchinInit
	farptr BoosterBarrelInit
	farptr SteerableBarrelInit
	farptr KopterInit
	farptr BarbosInit
	farptr KuchukaInit
	farptr KuchukaBombInit
	farptr BazukaInit
	farptr BlinkingBarrelCannonInit
	farptr BazukaBarrelInit
	farptr WrinklyInit
	farptr FileSelectCursorInit
	farptr EllieWaterShotInit
	farptr KarbineInit
	farptr KarbineInit
	farptr KarbineFireballInit
	farptr BearInit
	farptr IdleDixieInit
	farptr RewardItemInit
	farptr ArichInit
	farptr ArichShotInit
	farptr KaosInit
	farptr KaosFlameInit
	farptr KaosBarInit
	farptr BleakInit
	farptr BleakSnowballInit
	farptr KRoolInit
	farptr KRoolLightningInit
	farptr CastMemberInit
	farptr KRoolBombInit
	farptr BaronKRoolensteinInit
	farptr BarbosLurchinShotInit

; 87 x 3-byte far pointers (bank, high, low), indexed by object type
ObjectUpdatePointers:
	farptr SneekUpdate
	farptr ReKoilUpdate
	farptr BuzzUpdate
	farptr BuzzVerticalUpdate
	farptr NikNakUpdate
	farptr KrimpUpdate
	farptr SkiddaUpdate
	farptr KongLetterUpdate
	farptr ExtraLifeBalloonUpdate
	farptr BananaBunchUpdate
	farptr BonusBarrelUpdate
	farptr StarBarrelUpdate
	farptr DKBarrelUpdate
	farptr WoodenBarrelUpdate
	farptr DefeatedKongUpdate
	farptr BonusStageCoinUpdate
	farptr NoObjectUpdate
	farptr CollectedBonusStageCoinUpdate
	farptr WaterSplashUpdate
	farptr KobbleUpdate
	farptr CoinUpdate
	farptr KocoUpdate
	farptr KocoVerticalUpdate
	farptr BootyBirdUpdate
	farptr BootyBirdWalkerUpdate
	farptr KrushaUpdate
	farptr BarrelCannonUpdate
	farptr SteelKegUpdate
	farptr AnimalBarrelUpdate
	farptr SquitterWebUpdate
	farptr NoAnimalSignUpdate
	farptr MillPlatformUpdate
	farptr BountyBassUpdate
	farptr GoalFlagUpdate
	farptr BazzaUpdate
	farptr ExitTriggerUpdate
	farptr LurchinUpdate
	farptr BazzaSpawnerUpdate
	farptr WaterSplashUpdate
	farptr KlaspUpdate
	farptr BristlesUpdate
	farptr SquawksEggUpdate
	farptr NidUpdate
	farptr KrumpleUpdate
	farptr KlaspUpdate
	farptr NoAnimalSignUpdate
	farptr LemguinUpdate
	farptr LemguinSpawnerUpdate
	farptr TobogganRiderUpdate
	farptr TobogganUpdate
	farptr KoinUpdate
	farptr MinkyUpdate
	farptr VerticalMoverUpdate
	farptr MinkyAcornUpdate
	farptr CrumblingPlatformUpdate
	farptr BarbosHomingLurchinUpdate
	farptr BoosterBarrelUpdate
	farptr SteerableBarrelUpdate
	farptr KopterUpdate
	farptr BarbosUpdate
	farptr KuchukaUpdate
	farptr KuchukaBombUpdate
	farptr BazukaUpdate
	farptr BlinkingBarrelCannonUpdate
	farptr BazukaBarrelUpdate
	farptr WrinklyUpdate
	farptr FileSelectCursorUpdate
	farptr EllieWaterShotUpdate
	farptr KarbineUpdate
	farptr KarbineFollowerUpdate
	farptr KarbineFireballUpdate
	farptr WrinklyUpdate
	farptr WrinklyUpdate
	farptr RewardItemUpdate
	farptr ArichUpdate
	farptr ArichShotUpdate
	farptr KaosUpdate
	farptr KaosFlameUpdate
	farptr KaosBarUpdate
	farptr BleakUpdate
	farptr BleakSnowballUpdate
	farptr KRoolUpdate
	farptr KRoolLightningUpdate
	farptr CastMemberUpdate
	farptr KRoolBombUpdate
	farptr BaronKRoolensteinUpdate
	farptr BarbosLurchinShotUpdate

; type $12: splash; removed at once if the level has no water line
WaterSplashInit:
	ld h, d
	ld l, e
	ld a, [wWaterRow]
	and a, a
	jp nz, .l421a
	ld bc, SplashRemove
	jp SetObjectScript
.l421a:
	ld a, $27
	ld [wSfxRequest4], a
	ld bc, SplashAnim
	jp SetObjectScript

; type $12: nothing (shared with type 26)
WaterSplashUpdate:
	ret

; object animation script, sprite $67
SplashAnim:
	anim_sprite SPR_SPLASH
	frame 0, 6
	frame 1, 6
	frame 2, 6

; object animation script
SplashRemove:
	anim_despawn

; types $10 and $11 have no init; type $10 update does nothing
NoObjectUpdate:
	ret

; type $00: rat; walks and turns at edges
SneekInit:
	ld h, d
	ld l, e
	ld de, SneekAnim
	call InitHorizontalPatrol
	ld c, $02
	jp SetObjectHitType

; type $00: defeat check, then walk
SneekUpdate:
	ld h, d
	ld l, e
	ld bc, SneekDefeatAnim
	call CheckObjectDefeated
	ld bc, SneekTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $18
SneekAnim:
	anim_state $80
	anim_velocity $0f, $00
	anim_sprite SPR_SNEEK

SneekAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	anim_jump SneekAnim_Loop

; object animation script, sprite $18
SneekTurnAnim:
	anim_sprite SPR_SNEEK
	anim_velocity $00, $00
	frame 8, 3
	anim_flip
	frame 9, 3
	frame 8, 3
	anim_jump SneekAnim

; object animation script
SneekDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 10, 6
	anim_velocity $ec, $0a
	frame 11, 3
	anim_end

; type $02: saw-winged bee, horizontal patrol
BuzzInit:
	ld h, d
	ld l, e
	ld de, BuzzAnim
	call InitHorizontalPatrol
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	res 1, [hl]
	ld c, $05
	jp SetObjectHitType

; type $03: Buzz moving vertically between two bounds
BuzzVerticalInit:
	ld h, d
	ld l, e
	ld de, BuzzAnim_Loop
	call InitVerticalPatrol
	ld c, $05
	jp SetObjectHitType

; type $02: horizontal patrol between bounds
BuzzUpdate:
	ld h, d
	ld l, e
	ld bc, BuzzDefeatAnim
	call CheckObjectDefeated
	ld bc, BuzzTurnAnim
	jp TurnAtBoundsOrWall

; type $03: vertical patrol
BuzzVerticalUpdate:
	ld h, d
	ld l, e
	ld bc, BuzzDefeatAnim
	call CheckObjectDefeated
	ld bc, BuzzTurnAnim
	jp UpdateVerticalPatrol

; object animation script, sprite $15
BuzzAnim:
	anim_state $80
	anim_velocity $0a, $00

BuzzAnim_Loop:
	anim_sprite SPR_BUZZ

BuzzAnim_Loop2:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	anim_jump BuzzAnim_Loop2

; object animation script, sprite $15
BuzzTurnAnim:
	anim_sprite SPR_BUZZ
	anim_velocity $00, $00
	frame 8, 3
	frame 9, 3
	anim_flip
	frame 9, 3
	frame 8, 3
	anim_jump BuzzAnim

; object animation script
BuzzDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 10, 6
	anim_velocity $ec, $0a
	frame 11, 3
	anim_end

; type $01: bouncing Kremling
ReKoilInit:
	ld h, d
	ld l, e
	push bc
	ld a, e
	add a, $0b
	ld l, a
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	ld a, $f6
	add a, c
	ld c, a
	jr c, .l42e8
	dec b
.l42e8:
	ld [hl], c
	dec l
	ld [hl], b
	pop bc
	ld a, l
	add a, $02
	ld l, a
	ld a, [bc]
	inc bc
	ld [hl], a
	push hl
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	inc bc
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	pop hl
	ld a, l
	add a, $09
	ld l, a
	set 1, [hl]
	set 0, [hl]
	ld c, $02
	call SetObjectHitType
	ld bc, ReKoilAnim
	jp SetObjectScript

; type $01: bounces with a launch each time it lands
ReKoilUpdate:
	ld h, d
	ld l, e
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	push hl
	ld a, l
	add a, $0e
	ld l, a
	ld a, [hl]
	and a, $0f
	cp a, $03
	jr nz, .l4361
	ld a, l
	add a, $11
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l4361
	ld a, $01
	ld [hl], a
	ld a, l
	add a, $ee
	ld l, a
	ld d, [hl]
	ld a, [bc]
	inc bc
	cp a, $01
	jr nz, .l434c
	ld a, d
	inc a
	and a, $01
	ld [hl], a
	ld d, a
.l434c:
	ld a, l
	add a, $08
	ld l, a
	ld a, [bc]
	ld [hl-], a
	inc bc
	ld a, [bc]
	bit 0, d
	jr z, .l435a
	dec a
	cpl
.l435a:
	ld [hl-], a
	dec l
	ld [hl-], a
	ld a, $07
	ld [hl-], a
	ld [hl-], a
.l4361:
	pop hl
	ld a, l
	add a, $1f
	ld l, a
	ld a, [hl]
	cp a, $02
	jr nz, .l4379
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	jr z, .l4379
	ld bc, ReKoilAnim
	call SetObjectScript
.l4379:
	ld bc, ReKoilDefeatAnim
	call CheckObjectDefeated
	ret

; object animation script, sprite $12
ReKoilAnim:
	anim_state $80
	anim_sprite SPR_REKOIL
	anim_xvel $00
	anim_velocity $00, $00
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 12, 4
	frame 13, 4
	frame 14, 4
	frame 15, 4
	frame 16, 4
	anim_state $82
	frame 6, 4
	frame 7, 4
	frame 8, 4
	frame 9, 4
	frame 10, 4
	frame 11, 4
	frame 12, 4
	anim_end
	anim_sprite SPR_REKOIL

ReKoilAnim_Loop:
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 12, 4
	frame 13, 4
	frame 14, 4
	frame 15, 4
	frame 16, 4
	anim_jump ReKoilAnim_Loop

; object animation script
ReKoilDefeatAnim:
	anim_yvel $c7
	anim_xvel $ec
	frame 21, 4
	frame 22, 4
	frame 23, 4
	anim_velocity $f6, $0a
	frame 23, 6
	anim_end

; type $04: flying beetle, vertical patrol
NikNakInit:
	ld h, d
	ld l, e
	ld de, NikNakAnim
	call InitVerticalPatrol
	ld c, $02
	jp SetObjectHitType

; type $04: vertical patrol with a defeat check
NikNakUpdate:
	ld h, d
	ld l, e
	ld bc, NikNakDefeatAnim
	call CheckObjectDefeated
	ld bc, NikNakTurnAnim
	jp UpdateVerticalPatrol

; object animation script, sprite $00
NikNakAnim:
	anim_state $80
	anim_sprite SPR_NIKNAK

NikNakAnim_Loop:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	anim_jump NikNakAnim_Loop

; object animation script, sprite $00
NikNakTurnAnim:
	anim_sprite SPR_NIKNAK
	frame 8, 3
	frame 9, 3
	anim_flip
	frame 9, 3
	frame 8, 3
	anim_jump NikNakAnim

; object animation script
NikNakDefeatAnim:
	anim_yvel $ba
	anim_xvel $fa
	frame 10, 5
	frame 11, 5
	frame 12, 5
	anim_velocity $ec, $0a
	frame 13, 5
	frame 14, 3
	anim_end

; type $05: snapping walker
KrimpInit:
	ld h, d
	ld l, e
	ld de, KrimpAnim
	call InitHorizontalPatrol
	ld c, $03
	jp SetObjectHitType

; type $05: hit category follows the side the player is on
KrimpUpdate:
	ld h, d
	ld l, e
	ld a, [wDF00]
	cp a, $02
	jp c, .l441e
	ld bc, KrimpDefeatAnim
	call CheckObjectDefeated
	ld bc, KrimpTurnAnim
	jp TurnAtBoundsOrWall
.l441e:
	push hl
	ld a, e
	swap a
	and a, $0f
	ld hl, hObjectDistances
	add a, l
	ld l, a
	ld a, [hl]
	rlca
	pop hl
	ld c, $02
	push af
	ld a, l
	add a, $0d
	ld l, a
	pop af
	ld b, [hl]
	xor a, b
	bit 0, a
	jr z, .l443c
	ld c, $03
.l443c:
	call SetObjectHitType
	ld bc, KrimpDefeatAnim
	call CheckObjectDefeated
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	res 0, [hl]
	ld bc, KrimpTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $03
KrimpAnim:
	anim_state $80
	anim_velocity $0f, $00
	anim_sprite SPR_KRIMP

KrimpAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	anim_jump KrimpAnim_Loop

; object animation script
KrimpTurnAnim:
	anim_velocity $00, $00
	frame 9, 3
	frame 10, 3
	anim_flip
	frame 10, 3
	frame 9, 3
	anim_jump KrimpAnim

; object animation script
KrimpDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 6, 5
	frame 7, 5
	frame 8, 5
	anim_velocity $ec, $0a
	frame 8, 3
	anim_end

; type $06: skating Kremling of the ice levels
SkiddaInit:
	ld h, d
	ld l, e
	ld de, SkiddaAnim
	call InitHorizontalPatrol
	ld c, $02
	jp SetObjectHitType

; type $06: slides and turns at edges
SkiddaUpdate:
	ld h, d
	ld l, e
	ld bc, WalkerDefeatAnim
	call CheckObjectDefeated
	ld bc, SkiddaTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $04
SkiddaAnim:
	anim_state $80
	anim_velocity $0a, $00
	anim_sprite SPR_SKIDDA

SkiddaAnim_Loop:
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	anim_jump SkiddaAnim_Loop

; object animation script, sprite $04
SkiddaTurnAnim:
	anim_sprite SPR_SKIDDA
	anim_velocity $00, $00
	frame 4, 3
	anim_flip
	frame 5, 3
	frame 4, 3
	anim_jump SkiddaAnim

; object animation script, sprite $04
WalkerDefeatAnim:
	anim_sprite SPR_SKIDDA
	anim_yvel $bd
	anim_xvel $dd
	frame 6, 6
	anim_velocity $ec, $0a
	frame 7, 3
	anim_end

; type $07: K-O-N-G letter; argument 0-3 picks the letter
KongLetterInit:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld d, a
	and a, a
	ld a, [wKongLetters]
	jr z, .l44cf
.l44ca:
	srl a
	dec d
	jr nz, .l44ca
.l44cf:
	and a, $01
	jr z, KongLetterAnim.l44da
	ld bc, KongLetterAnim
	jp SetObjectScript

; object animation script
KongLetterAnim:
	anim_despawn
.l44da:
	ld a, e
	add a, $0e
	ld l, a
	xor a, a
	ld [hl+], a
	ld a, $35
	ld [hl+], a
	ld bc, KongLetterRemove
	jp SetObjectScript

; type $07: collect: sets a bit in $DF23
KongLetterUpdate:
	ld h, d
	ld l, e
	ld a, e
	add a, $1f
	ld l, a
	bit 7, [hl]
	jr nz, .l4543
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l4543
	ld a, e
	add a, $1f
	ld l, a
	set 7, [hl]
	ld a, $09
	ld [wSfxRequest2], a
	ld a, e
	add a, $07
	ld l, a
	ld a, [hl]
	ld b, a
	ld a, [wKongLetterTiles]
	and a, a
	jr nz, .l4516
	ld a, b
	ld [wKongLetterTiles], a
.l4516:
	ld a, $78
	ld [wKongLetterTimer], a
	inc l
	inc l
	push hl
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
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, l
	sub a, $28
	ld d, a
	pop hl
	xor a, a
	ld [hl+], a
	ld [hl], d
	inc l
	xor a, a
	ld [hl+], a
	ld [hl], e
.l4543:
	ret

; object animation script
KongLetterRemove:
	anim_end

; type $08: extra life balloon; argument bit 7 = drawn with blank frame
ExtraLifeBalloonInit:
	ld h, d
	ld l, e
	ldh a, [hTimeAttack]
	and a, a
	jp z, .l4553
	ld bc, RemoveObjectAnim
	jp SetObjectScript
.l4553:
	ld a, [bc]
	ld bc, BalloonHiddenAnim
	bit 7, a
	jp nz, .l455f
	ld bc, BalloonAnim
.l455f:
	jp SetObjectScript

; type $08: collect
ExtraLifeBalloonUpdate:
	ld h, d
	ld l, e
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l4586
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l4586
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
	ld a, $12
	ld [wSfxRequest4], a
IF !_PROTO
	ld bc, BalloonCollectAnim
ELIF _PROTO
	ld bc, BalloonCollectAnim_2
ENDC
	call SetObjectScript
.l4586:
	ret
IF _PROTO

BalloonCollectAnim_2:
	anim_extralife
	anim_sprite SPR_BALLOON
	frame 0, 6
	frame 1, 6
	frame 0, 6
	frame 1, 6
	anim_jump PuffAnim
ENDC

; object animation script, sprite $3B
BalloonAnim:
	anim_sprite SPR_BALLOON
	anim_velocity $00, $00

BalloonAnim_Loop:
	frame 0, 6
	frame 1, 6
	anim_jump BalloonAnim_Loop

; object animation script, sprite $3B
BalloonHiddenAnim:
	anim_sprite SPR_BALLOON
	anim_velocity $00, $00

BalloonHiddenAnim_Loop:
	frame 2, 3
	anim_jump BalloonHiddenAnim_Loop

; object animation script
BalloonCollectAnim:
	anim_extralife

; object animation script, sprite $3C
PuffAnim:
	anim_sprite SPR_PUFF
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	anim_despawn

; type $09: banana bunch worth 10
BananaBunchInit:
	ld h, d
	ld l, e
	ld bc, BananaBunchAnim
	ldh a, [hTimeAttack]
	and a, a
	jp z, .l45b4
	ld bc, RemoveObjectAnim
.l45b4:
	jp SetObjectScript

; type $09: collect and fly to the counter
BananaBunchUpdate:
	ld h, d
	ld l, e
	ld a, e
	add a, $1f
	ld l, a
	bit 6, [hl]
	jr nz, .l45d4
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	ld a, $08
	ld [wSfxRequest2], a
	ld a, e
	add a, $1f
	ld l, a
	set 6, [hl]
	ret
.l45d4:
	ld a, l
	add a, $f8
	ld l, a
	ld b, [hl]
	set 5, b
	ld a, [wDE9E]
	bit 3, a
	jp nz, .l45e5
	res 5, b
.l45e5:
	ld [hl], b
	and a, $03
	ret nz
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	inc a
	ld [hl], a
	and a, $3f
	cp a, $0b
	jr z, .l4652
	push hl
	ld hl, wCollectibles
	ld e, $14
	ld bc, $0008
	ld d, $ff
.l4601:
	ld a, [hl]
	cp a, d
	jr z, .l460b
	add hl, bc
	dec e
	jr nz, .l4601
	pop hl
	ret
.l460b:
	ld b, h
	ld c, l
	pop hl
	ld a, $de
	ld [bc], a
	ld a, $ab
	inc c
	ld [bc], a
	inc c
	xor a, a
	ld [bc], a
	inc c
	push bc
	push hl
	ld a, l
	add a, $ea
	ld l, a
	call FarGetScreenPosition
	pop hl
	pop bc
	ld [bc], a
	inc c
	ld a, e
	ld [bc], a
	inc c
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
	jr nz, .l463d
	inc a
.l463d:
	dec a
	cpl
	ld [bc], a
	inc c
	ld a, e
	ld [bc], a
	inc c
	ld a, $01
	ld [bc], a
	ld a, $78
	ld [wBananaHudTimer], a
	ld a, $07
	ld [wSfxRequest2], a
	ret
.l4652:
	ld a, l
	and a, $e0
	ld l, a
	ld a, $ff
	ld [hl], a
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	jp FreeSpriteTiles
	anim_yvel $d8
	anim_velocity $00, $28
	anim_xvel $e2

; object animation script, sprite $3A
BananaBunchAnim:
	anim_sprite SPR_BANANA_BUNCH
	frame 0, 5
	frame 1, 6
	frame 2, 6
	frame 3, 5
	frame 3, 5
	frame 2, 6
	frame 1, 6
	frame 0, 5
	anim_jump BananaBunchAnim

; type $0a: Bonus Barrel, or Warp Barrel when argument 0 is 2; argument 1 bit 7 = starts hidden
BonusBarrelInit:
	ld h, d
	ld l, e
	ldh a, [hTimeAttack]
	and a, a
	jp z, .l4683
	ld bc, RemoveObjectAnim
	jp SetObjectScript
.l4683:
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	ld [wTemp], a
	xor a, a
	ld [hl+], a
	pop hl
	ld a, l
	add a, $17
	ld l, a
	inc bc
	ld a, [bc]
	and a, a
	jr z, .l46a3
	set 5, [hl]
.l46a3:
	ld a, l
	add a, $ff
	ld l, a
	ld a, $a8
	ld [hl], a
	ld bc, BonusBarrelAnim
	ld a, [wTemp]
	cp a, $02
	jr nz, .l46b7
	ld bc, WarpBarrelAnim
.l46b7:
	jp SetObjectScript

; type $0a: player entry: stores the stage to enter
BonusBarrelUpdate:
	ld h, d
	ld l, e
	ld a, [wObjectExtraPtr]
	add a, $04
	ld c, a
	ld b, $c2
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	push hl
	ld a, l
	add a, $f8
	ld l, a
	res 5, [hl]
	pop hl
	ld a, [bc]
	and a, a
	ret nz
	push hl
	push bc
	ld b, h
	ld a, l
	add a, $ea
	ld c, a
	ld hl, wDF05
	ld e, $04
.l46e2:
	ld a, [bc]
	inc c
	ld [hl+], a
	dec e
	jr nz, .l46e2
	pop bc
	pop hl
	dec c
	dec c
	dec c
	ld a, $01
	ld [bc], a
	push hl
	call FirePlayerFromBarrel
	ld l, $12
	res 0, [hl]
	pop hl
	xor a, a
	ld [hl], a
	ld a, $02
	ld [wPlayerLeaving], a
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [bc]
	ld [wExitCode], a
	ld a, [wDF00]
	ld [wCharacterBeforeBonus], a
	ld a, c
	add a, $04
	ld c, a
	ld a, $14
	ld [bc], a
	ld c, $00
	call SetObjectHitType
	ret

; object animation script, sprite $6D
BonusBarrelAnim:
	anim_velocity $00, $00
	anim_sprite SPR_BONUS_AND_WARP_BARREL
	frame 0, 3
	anim_end

; object animation script, sprite $6D
WarpBarrelAnim:
	anim_velocity $00, $00
	anim_sprite SPR_BONUS_AND_WARP_BARREL
	frame 1, 3
	anim_end

; type $0b: checkpoint barrel, not shown once used
StarBarrelInit:
	ld h, d
	ld l, e
	ldh a, [hTimeAttack]
	and a, a
	jp z, .l4739
	ld bc, RemoveObjectAnim
	jp SetObjectScript
.l4739:
	ld a, [wInitialSpawn]
	and a, a
	jr z, .l4759
	ld a, [bc]
	ld [wPlayerFacing], a
	xor a, a
	ld [wInitialSpawn], a
	ld a, $23
	ld [wPlayerFreezeTimer], a
	ld bc, StarBarrelBreakAnim
	ld a, l
	add a, $1f
	ld l, a
	ld a, $02
	ld [hl], a
	jp SetObjectScript
.l4759:
	ld bc, StarBarrelAnim
	jp SetObjectScript

; type $0b: break: saves level, letters and character for a restart
StarBarrelUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l4792
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l4792
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
	ld a, $03
	ld [wSfxRequest4], a
	ldh a, [hFFA6]
	ldh [hCheckpointLevel], a
	ld a, [wKongLetters]
	ldh [hCheckpointLetters], a
	ld a, [wDF00]
	ldh [hFFA9], a
	ld bc, BarrelBreakAnim
	jp SetObjectScript
.l4792:
	ret

; object animation script, sprite $6E
StarBarrelAnim:
	anim_sprite SPR_STAR_BARREL

StarBarrelAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	anim_jump StarBarrelAnim_Loop

; object animation script, sprite $6E
StarBarrelBreakAnim:
	anim_sprite SPR_STAR_BARREL
	anim_xvel $04
	frame 0, 3
	anim_xvel $fb
	frame 0, 3
	anim_xvel $08
	frame 0, 3
	anim_xvel $f7
	frame 0, 3
	anim_xvel $0c
	frame 0, 3
	anim_xvel $f3
	frame 0, 6
	anim_xvel $10
	frame 0, 3
	anim_xvel $ef
	frame 0, 3
	anim_xvel $12
	frame 0, 3
	anim_xvel $f0
	frame 0, 3
	anim_xvel $12
	frame 0, 3
	anim_xvel $f7
	frame 0, 3
	anim_xvel $00
	anim_sfx $03, $03
	anim_jump BarrelBreakAnim

; type $0c: DK Barrel
DKBarrelInit:
	ld h, d
	ld l, e
	ld bc, DKBarrelAnim
	jp SetObjectScript

; type $0c: break: restores the partner Kong
DKBarrelUpdate:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	res 0, [hl]
	push hl
	ld hl, hFFAD
	bit 0, [hl]
	pop hl
	ret nz
	ld a, e
	add a, $1f
	ld l, a
	bit 0, [hl]
	ret nz
	set 0, [hl]
	ld a, $12
	ld [wSfxRequest4], a
	ld bc, BarrelBreakAnim
	call SetObjectScript
	ld hl, hFFAD
	set 0, [hl]
	ld a, $01
	ld [wPartnerIconDirty], a
	ret

; object animation script, sprite $71
DKBarrelAnim:
	anim_sprite SPR_DK_BARREL

DKBarrelAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	anim_jump DKBarrelAnim_Loop

; type $0d: barrel to pick up and throw
WoodenBarrelInit:
	call InitThrowableBarrel
	ld bc, WoodenBarrelAnim
	jp SetObjectScript

; type $0d: carry, throw, roll and break
WoodenBarrelUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	call CheckObjectBelowWater
	bit 0, b
	jp z, .l4830
	ld bc, SteelKegFallAnim
	jp SetObjectScript
.l4830:
	bit 6, [hl]
	ret nz
	ld a, [hl]
	ld l, e
	cp a, $02
	jr z, .l484a
	cp a, $03
	jr z, .l4880
	ret nc
	ld bc, BarrelBreakAnim
	ld d, $00
	ld e, $03
	ld a, $00
	jp HandleCarriedObject
.l484a:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l485e
	res 0, [hl]
	ld a, e
	add a, $1f
	ld l, a
	ld a, $03
	ld [hl], a
	jp .l489a
.l485e:
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	ret z
	ld a, e
	add a, $14
	ld l, a
	ld a, [hl]
	rlca
	and a, $01
	ld b, a
	ld a, e
	add a, $0d
	ld l, a
	ld [hl], b
	ld a, e
	add a, $1f
	ld l, a
	ld a, $03
	ld [hl], a
	ld bc, WoodenBarrelRollAnim
	jp SetObjectScript
.l4880:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l488d
	res 0, [hl]
	jp .l489a
.l488d:
	ld a, e
	add a, $19
	ld l, a
	bit 1, [hl]
	ret z
	ld a, e
	add a, $1f
	ld l, a
	set 6, [hl]
.l489a:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	set 6, [hl]
	ld a, $1a
	ld [wSfxRequest2], a
	ld bc, BarrelBreakAnim
	jp SetObjectScript

; object animation script, sprite $6A
WoodenBarrelAnim:
	anim_sprite SPR_WOODEN_BARREL
	anim_end

; object animation script, sprite $6A
WoodenBarrelRollAnim:
	anim_sprite SPR_WOODEN_BARREL
	anim_velocity $28, $00

WoodenBarrelRollAnim_Loop:
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	anim_jump WoodenBarrelRollAnim_Loop
	anim_end

; wrapper for IsObjectBelowWater used by thrown barrels
CheckObjectBelowWater:
	push hl
	push de
	call IsObjectBelowWater
	pop de
	pop hl
	ld bc, $0000
	and a, a
	ret z
	inc b
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret nz
	inc c
	set 0, [hl]
	dec hl
	res 0, [hl]
	ret

; shared by the wooden barrel and steel keg; loads the TNT sprite script, which both callers replace at once
InitThrowableBarrel:
	ld h, d
	ld a, e
	add a, $0e
	ld l, a
	xor a, a
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 0, [hl]
	ld c, $09
	call SetObjectHitType
	ld bc, TNTBarrelAnim
	jp SetObjectScript

; object animation script, sprite $3E
TNTBarrelAnim:
	anim_sprite SPR_TNT_BARREL
	anim_end

; object animation script, sprite $43
BarrelBreakAnim:
	anim_sprite SPR_BARREL_PIECES
	anim_xvel $00
	anim_yvel $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	anim_despawn

; launch the player out of a cannon
FirePlayerFromBarrel:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $02
	ld [hl], a
	call GetDirectionVelocity
	push bc
	ld a, [wObjectExtraPtr]
	inc a
	ld e, a
	ld d, $c2
	ld a, [de]
	ld e, a
	add a, a
	add a, e
	ld e, a
	ld d, $00
	ld hl, BarrelLaunchPresets
	add hl, de
	ld d, h
	ld e, l
	ld hl, wDF13
	ld a, $98
	ld [hl], a
	ld l, $1a
	res 2, [hl]
	ld l, $29
	set 0, [hl]
	ld l, $25
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, [de]
	and a, a
	jr z, .l4958
	cp a, $02
	jr z, .l4954
	ld a, b
	sra b
	sra b
	sub a, b
	ld b, a
	ld a, c
	sra c
	sra c
	sub a, c
	ld c, a
	jr .l4958
.l4954:
	sra b
	sra c
.l4958:
	ld l, $0e
	ld a, b
	ld [hl+], a
	ld a, c
	sub a, $46
	ld [hl+], a
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld l, $12
	set 1, [hl]
	ld a, $03
	ld [wSfxRequest4], a
	pop bc
	ld a, b
	swap a
	sla a
	swap a
	and a, $01
	ld l, $09
	ld [hl], a
	ret

; 16-way direction to X,Y speed
GetDirectionVelocity:
	push hl
	ld a, l
	and a, $e0
	add a, $0e
	ld l, a
	ld a, [hl]
	and a, $0f
	ld hl, DirectionVelocities
	ld b, $00
	bit 3, a
	jr nz, .l4997
	add a, a
	ld c, a
	add hl, bc
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	pop hl
	ret
.l4997:
	and a, $07
	ld c, a
	ld a, $08
	sub a, c
	add a, a
	ld c, a
	add hl, bc
	ld a, [hl+]
	dec a
	cpl
	ld b, a
	ld a, [hl+]
	ld c, a
	pop hl
	ret

; 5 x 3 bytes: [wLaunchTimerY, wLaunchTimerX, speed scale: 0 full, 1 three quarters, 2 half]; the cannon argument picks the entry
BarrelLaunchPresets:
	db $1e, $1e, $01, $64, $64, $01, $0f, $00, $01, $14, $00, $02, $00, $0f, $01

; 9 x (X speed, Y speed), signed: quarter circle, mirrored for the other directions
DirectionVelocities:
	db $00, $90, $2a, $99, $4f, $b1, $67, $d6, $70, $00, $67, $2a, $4f, $4f, $2a, $67
	db $00, $70

; type $0e: Kong flung off the screen after a hit
DefeatedKongInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [wContactX]
	rlca
	and a, $01
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	set 1, [hl]
	ld bc, DefeatedDixieAnim
	ldh a, [hFFAC]
	and a, a
	jr z, .l49e8
	ld bc, DefeatedKiddyAnim
.l49e8:
	jp SetObjectScript

; type $0e: nothing; the script does everything
DefeatedKongUpdate:
	ret

; object animation script, sprite $51
DefeatedKiddyAnim:
	anim_yvel $c4
	anim_velocity $f3, $c4
	anim_sprite SPR_KIDDY_51
	frame 0, 6
	anim_velocity $f3, $14
	frame 1, 6
	frame 1, 6
	frame 1, 6
	frame 2, 3
	frame 3, 3
	frame 4, 3
	anim_end

; object animation script, sprite $33
DefeatedDixieAnim:
	anim_yvel $c4
	anim_velocity $f3, $c4
	anim_sprite SPR_DIXIE_33
	frame 0, 6
	anim_velocity $f3, $14
	frame 1, 6
	frame 1, 6
	frame 1, 6
	frame 2, 3
	frame 3, 3
	frame 4, 3
	anim_end

; type $0f: bonus stage prize coin, built on CoinInit
BonusStageCoinInit:
	call CoinInit
	ld a, e
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $11
	jr nz, .l4a25
	ld a, $11
	ld [hl], a
	ld a, e
	add a, $1f
	ld l, a
	xor a, a
	ld [hl], a
.l4a25:
	ld a, e
	add a, $17
	ld l, a
	set 5, [hl]
	ret

; type $11: bonus coin already owned, still ends the stage
CollectedBonusStageCoinUpdate:
	ld a, [wC5EE]
	and a, a
	jr z, .l4a3a
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	res 0, [hl]
	ret
.l4a3a:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	bit 5, [hl]
	jr z, .l4a4d
	res 5, [hl]
	ld a, e
	add a, $0e
	ld l, a
	ld a, [hl]
	and a, $0f
	ld [hl], a
.l4a4d:
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret nz
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	res 0, [hl]
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
	ld a, $08
	call PlayMusic
	ld a, $23
	ld [wLevelEndTimer], a
	ld a, $03
	ld [wExitCode], a
	ld a, $01
	ld [wStageCleared], a
	ret

; type $0f: appears when $C5EE (targets left) is 0; taking it ends the stage
BonusStageCoinUpdate:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	ld a, [wC5EE]
	and a, a
	jr nz, .l4abb
	ld a, e
	add a, $17
	ld l, a
	bit 5, [hl]
IF !_PROTO
	jr z, .l4a8e
ELIF _PROTO
	jr z, .l4a93
ENDC
	res 5, [hl]
IF !_PROTO
.l4a8e:
	ld a, [wLevelEndTimer]
	and a, a
	ret nz
ENDC
.l4a93:
	call CoinUpdate
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	bit 7, [hl]
	ret z
	ld a, $2d
	ld [wLevelEndTimer], a
	ld a, $03
	ld [wExitCode], a
	ld a, $01
	ld [wStageCleared], a
	ld a, l
	add a, $ff
	ld l, a
	ld a, $08
	ld [hl], a
	ld a, $08
	call PlayMusic
	ret
.l4abb:
	ld a, e
	add a, $17
	ld l, a
	res 0, [hl]
	ret

; type $14: coin: argument 0 bear, 1 bonus, 2 DK, 3 watch
CoinInit:
	ld h, d
	ld l, e
	ld a, e
	add a, $0f
	ld l, a
	ld a, [bc]
	ld d, a
	add a, $36
	ld [hl], a
	ld a, e
	add a, $1f
	ld l, a
	ld [hl], d
	ld a, d
	cp a, $02
	jr nz, .l4adf
	ldh a, [hFFE9]
	bit 1, a
	jr nz, .l4b05
	jr .l4aff
.l4adf:
	cp a, $01
	jr nz, .l4aff
	ldh a, [hFFE9]
	ld b, a
	ldh a, [hBonusIndex]
	and a, a
	jr nz, .l4af1
	bit 3, b
	jr nz, .l4b12
	jr .l4aff
.l4af1:
	cp a, $01
	jr nz, .l4afb
	bit 4, b
	jr nz, .l4b12
	jr .l4aff
.l4afb:
	bit 5, b
	jr nz, .l4b12
.l4aff:
	ld bc, CoinSpinAnim
	jp SetObjectScript
.l4b05:
	ld a, e
	add a, $1e
	ld l, a
	ld a, $11
	ld [hl], a
	ld bc, CollectedDKCoinAnim
	jp SetObjectScript
.l4b12:
	ld a, e
	add a, $1e
	ld l, a
	ld a, $11
	ld [hl], a
	ld bc, CollectedBonusCoinAnim
	jp SetObjectScript

; type $14: collect; bonus and DK coins set a bit in $FFE9
CoinUpdate:
	ld h, d
	ld l, e
	ld a, e
	add a, $1f
	ld l, a
	bit 7, [hl]
	jr nz, .l4b91
	ldh a, [hFFA6]
	cp a, $03
	jp c, .l4b38
	ld a, [hl]
	and a, $7f
	cp a, $02
	jp z, .l4b40
.l4b38:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l4b91
.l4b40:
	ld a, e
	add a, $1f
	ld l, a
	set 7, [hl]
	ldh a, [hFFE9]
	ld b, a
	ld a, [hl]
	and a, $0f
	cp a, $02
	jr nz, .l4b54
	set 1, b
	jr .l4b5f
.l4b54:
	cp a, $01
	jr nz, .l4b5f
	ldh a, [hFFDF]
	and a, a
	jr z, .l4b5f
	set 2, b
.l4b5f:
	ld a, b
	ldh [hFFE9], a
	ld a, $09
	ld [wSfxRequest2], a
	ld a, l
	add a, $ea
	ld l, a
	push hl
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
	ld a, l
	sub a, $20
	ld e, a
	ld hl, wScreenOffsetX
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, bc
	ld a, l
	sub a, $28
	ld d, a
	pop hl
	xor a, a
	ld [hl+], a
	ld [hl], d
	inc l
	xor a, a
	ld [hl+], a
	ld [hl], e
.l4b91:
	ret
	anim_sprite SPR_DK_COIN
	anim_jump CoinRewardFlyAnim
	anim_sprite SPR_BEAR_COIN

; object animation script
CoinRewardFlyAnim:
	anim_yvel $d8
	anim_velocity $00, $28
	anim_xvel $e2

; object animation script
CoinSpinAnim:
	frame 0, 5
	frame 1, 5
	frame 2, 5
	frame 3, 5
	frame 4, 5
	frame 5, 5
	frame 6, 5
	frame 7, 5
	anim_jump CoinSpinAnim

; object animation script, sprite $7E
CollectedDKCoinAnim:
	anim_sprite SPR_COIN_OUTLINES
	frame 0, 3
	anim_end

; object animation script, sprite $7E
CollectedBonusCoinAnim:
	anim_sprite SPR_COIN_OUTLINES
	frame 1, 3
	anim_end

; type $13: walking Kremling
KobbleInit:
	ld h, d
	ld l, e
	ld de, KobbleAnim
	call InitHorizontalPatrol
	ld c, $02
	jp SetObjectHitType

; type $13: walk and turn at edges
KobbleUpdate:
	ld h, d
	ld l, e
	ld bc, WalkerDefeatAnim
	call CheckObjectDefeated
	ld bc, KobbleTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $01
KobbleAnim:
	anim_state $80
	anim_velocity $0a, $00
	anim_sprite SPR_KOBBLE

KobbleAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	anim_jump KobbleAnim_Loop

; object animation script, sprite $01
KobbleTurnAnim:
	anim_sprite SPR_KOBBLE
	anim_velocity $00, $00
	frame 1, 3
	anim_flip
	frame 1, 3
	frame 0, 3
	anim_jump KobbleAnim

; type $16: Koco with the vertical patrol setup (never placed)
KocoVerticalInit:
	ld h, d
	ld l, e
	ld de, KocoVerticalAnim
	call InitVerticalPatrol
	jp KocoInit.l4bff

; type $15: swimming fish
KocoInit:
	ld h, d
	ld l, e
	ld de, KocoAnim
	call InitHorizontalPatrol
.l4bff:
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	res 1, [hl]
	ld c, $02
	jp SetObjectHitType

; type $15: horizontal patrol
KocoUpdate:
	ld h, d
	ld l, e
	ld bc, KocoDefeatAnim
	call CheckObjectDefeated
	ld bc, KocoTurnAnim
	jp TurnAtBoundsOrWall

; type $16: vertical patrol
KocoVerticalUpdate:
	ld h, d
	ld l, e
	ld bc, KocoDefeatAnim
	call CheckObjectDefeated
	ret

; object animation script
KocoVerticalAnim:
	anim_velocity $00, $00
	anim_jump KocoSwimAnim

; object animation script
KocoAnim:
	anim_velocity $0a, $00

; object animation script, sprite $02
KocoSwimAnim:
	anim_state $80
	anim_sprite SPR_KOCO

KocoSwimAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	anim_jump KocoSwimAnim_Loop

; object animation script, sprite $02
KocoTurnAnim:
	anim_sprite SPR_KOCO
	anim_velocity $00, $00
	frame 8, 3
	frame 9, 3
	anim_flip
	frame 9, 3
	frame 8, 3
	anim_jump KocoAnim

; object animation script
KocoDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 10, 6
	anim_velocity $ec, $0a
	frame 11, 3
	frame 12, 3
	frame 13, 3
	anim_end

; type $17: hovering bird; argument 2 selects the carried item
BootyBirdInit:
	ld h, d
	ld l, e
	ld de, BootyBirdHoverAnim
	push bc
	call InitVerticalPatrol
	pop bc
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	inc bc
	inc bc
	ld a, [bc]
	dec bc
	dec bc
	ld [hl], a
	jp BootyBirdWalkerInit.l4c75

; type $18: horizontal Booty Bird without an item (never placed)
BootyBirdWalkerInit:
	ld h, d
	ld l, e
	ld de, BootyBirdFlyAnim
	call InitHorizontalPatrol
.l4c75:
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	res 1, [hl]
	ld c, $02
	jp SetObjectHitType

; type $17: drops its item when defeated
BootyBirdUpdate:
	ld h, d
	ld l, e
	push hl
	ld a, l
	add a, $17
	ld l, a
	ld a, [hl]
	bit 4, a
	jr z, .l4cd0
	bit 0, a
	jr nz, .l4cd0
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	and a, a
	jp z, .l4cd0
	push af
	xor a, a
	ld [hl], a
	pop af
	push hl
	ld hl, BootyBirdItemScript
	ld b, $00
	ld c, a
	add hl, bc
	ld a, [hl+]
	ldh [hSpawnParam0], a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	pop hl
	push bc
	push af
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	pop af
	call SpawnObject
	pop bc
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	ld a, b
	and a, a
	jp z, .l4cd0
	set 1, [hl]
.l4cd0:
	pop hl
	ld bc, BootyBirdDefeatAnim
	call CheckObjectDefeated
	ret

; type $18: horizontal patrol
BootyBirdWalkerUpdate:
	ld h, d
	ld l, e
	ld bc, BootyBirdDefeatAnim
	call CheckObjectDefeated
	ld bc, BootyBirdTurnAnim
	jp TurnAtBoundsOrWall
IF !_PROTO

; object animation script
BootyBirdHoverAnim:
	db $82, $00, $00, $80, $4c, $f1
ELIF _PROTO

BootyBirdHoverAnim:
	db $82, $00, $00, $80, $4c, $f6
ENDC

; object animation script
BootyBirdFlyAnim:
	db $82, $0a, $00, $85, $80, $81, $05, $03, $07, $0b, $0f, $13, $17, $1b, $1f, $80
IF !_PROTO
	db $4c, $f3

; object animation script
BootyBirdTurnAnim:
	db $81, $05, $82, $00, $00, $20, $24, $90, $24, $20, $80, $4c, $ec
ELIF _PROTO
	db $4c, $f8

BootyBirdTurnAnim:
	db $81, $05, $82, $00, $00, $20, $24, $90, $24, $20, $80, $4c, $f1
ENDC

; object animation script
BootyBirdDefeatAnim:
	db $97, $bd, $91, $dd, $2a, $2e, $32, $36, $82, $00, $00

BootyBirdItemScript:
	db $3a, $3e, $95

; 9 x 3 bytes [argument, physics flag, object def]; BootyBird argument 2 is the offset from $4D16 (03 = first)
BootyBirdItems:
	db $00, $00, $08, $01, $00, $08, $02, $00, $08, $03, $00, $08, $00, $00, $0a, $00
	db $00, $0a, $00, $01, $0e, $00, $01, $0a, $00, $00, $0a

; type $19: Kremling hiding in a barrel (Krusha in the ending cast list)
KrushaInit:
	ld h, d
	ld a, e
	add a, $0e
	ld l, a
	xor a, a
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 1, [hl]
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	xor a, a
	ld [hl+], a
	inc a
	inc a
	inc a
	ld a, $05
	ld [hl], a
	pop hl
	call KrushaSetHitType
	ld bc, KrushaHiddenAnim
	jp SetObjectScript

; type $19: pops up near the player, walks; can be carried like a barrel
KrushaUpdate:
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	push bc
	ld a, e
	swap a
	and a, $0e
	ld c, a
	ld b, $00
	ld hl, hObjectDistances
	add hl, bc
	ld a, [hl]
	ld [wTemp], a
	ld h, d
	ld l, e
	pop bc
	ld a, [bc]
	and a, a
	jr z, .l4d83
	jp .l4e10
.l4d83:
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	cp a, $03
	jp z, .l4db4
	ld a, e
	add a, $0f
	ld l, a
	ld a, $07
	ld [hl], a
	ld a, c
	add a, $04
	ld c, a
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l4dc0
	cp a, $02
	jr nz, .l4daa
	ld a, e
	add a, $17
	ld l, a
	set 4, [hl]
.l4daa:
	ld a, $50
	ld [bc], a
	ld a, e
	add a, $0f
	ld l, a
	ld a, $6a
	ld [hl], a
.l4db4:
	ld bc, BarrelBreakAnim
	ld d, $00
	ld e, $03
	ld a, $00
	jp HandleCarriedObject
.l4dc0:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l4de5
	res 0, [hl]
	bit 3, [hl]
	jr z, .l4de5
	ld a, e
	add a, $1f
	ld l, a
	ld a, $03
	ld [hl], a
	ld a, $03
	ld [wSfxRequest2], a
	ld c, $00
	call SetObjectHitType
	ld bc, BarrelBreakAnim
	jp SetObjectScript
.l4de5:
	ld a, [bc]
	and a, a
	jr nz, .l4db4
	ld a, [wTemp]
	bit 7, a
	jr z, .l4df2
	dec a
	cpl
.l4df2:
	cp a, $2d
	jr nc, .l4db4
	ld a, c
	sub a, $04
	ld c, a
	ld a, $01
	ld [bc], a
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 1, [hl]
	ld c, $00
	call SetObjectHitType
	ld bc, KrushaRiseAnim
	jp SetObjectScript
.l4e10:
	cp a, $01
	jp z, .l4ef1
	cp a, $02
	jp z, .l4ed7
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	ld a, [hl]
	swap a
	and a, $0f
	jr z, .l4e69
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l4e69
	res 0, [hl]
	bit 3, [hl]
	jr nz, .l4e5b
	bit 1, [hl]
	jr nz, .l4e5b
	ld a, e
	add a, $0d
	ld l, a
	ld a, [wContactX]
	cpl
	rlca
	and a, $01
	ld [hl], a
	ld d, $e2
	bit 0, [hl]
	jr z, .l4e4f
	ld d, $1e
.l4e4f:
	ld a, l
	add a, $05
	ld l, a
	ld a, d
	ld [hl+], a
	inc l
	ld [hl+], a
	ld d, $d8
	ld [hl], d
	ret
.l4e5b:
	ld a, $02
	ld [bc], a
	ld c, $00
	call SetObjectHitType
	ld bc, KrushaHideAnim
	jp SetObjectScript
.l4e69:
	ld a, [wDF13]
	and a, $7f
	cp a, $16
	jr z, .l4e7a
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	jr z, .l4eba
.l4e7a:
	ld b, $23
	bit 1, [hl]
	jr z, .l4e8a
	ld b, $0a
	ld a, e
	add a, $12
	ld l, a
	xor a, a
	ld [hl], a
	jr .l4eba
.l4e8a:
	ld a, e
	add a, $0d
	ld l, a
	ld a, [wTemp]
	bit 7, a
	jr z, .l4ea7
	res 0, [hl]
	ld a, l
	add a, $05
	ld l, a
	ld a, [hl]
	bit 7, a
	jr nz, .l4ea4
	cp a, b
	jr nc, .l4eba
	inc [hl]
.l4ea4:
	inc [hl]
	jr .l4eba
.l4ea7:
	ld a, b
	cpl
	ld b, a
	set 0, [hl]
	ld a, l
	add a, $05
	ld l, a
	ld a, [hl]
	bit 7, a
	jr z, .l4eb9
	cp a, b
	jr c, .l4eba
	dec [hl]
.l4eb9:
	dec [hl]
.l4eba:
	ld c, $00
	ld a, l
	and a, $e0
	add a, $19
	ld l, a
	bit 1, [hl]
	jr nz, .l4ed3
	bit 0, [hl]
	jr z, .l4ed3
	ld a, [wPlayerPhysics]
	and a, $0c
	jr nz, .l4ed3
	ld c, $0e
.l4ed3:
	call SetObjectHitType
	ret
.l4ed7:
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	xor a, a
	ld [hl], a
	ld [bc], a
	ld a, e
	add a, $17
	ld l, a
	res 0, [hl]
	ld a, c
	add a, $04
	ld c, a
	ld a, $50
	ld [bc], a
	jp KrushaSetHitType
.l4ef1:
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	ld a, e
	add a, $17
	ld l, a
	res 0, [hl]
	ld a, $03
	ld [bc], a
	ld c, $0e
	jp SetObjectHitType

; 9 (can be picked up) for Kiddy and Dixie, 7 for animals
KrushaSetHitType:
	ld c, $07
	ld a, [wDF00]
	and a, $fe
	jr nz, .l4f11
	ld c, $09
.l4f11:
	jp SetObjectHitType

; object animation script, sprite $07
KrushaHiddenAnim:
	anim_sprite SPR_KRUSHA
	frame 0, 3
	anim_end

; object animation script, sprite $07
KrushaWalkAnim:
	anim_sprite SPR_KRUSHA

KrushaWalkAnim_Loop:
	frame 6, 3
	frame 7, 3
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 12, 3
	frame 13, 3
	anim_jump KrushaWalkAnim_Loop

; object animation script, sprite $07
KrushaRiseAnim:
	anim_state $80
	anim_velocity $00, $00
	anim_sprite SPR_KRUSHA
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	anim_state $81
	anim_jump KrushaWalkAnim

; object animation script, sprite $07
KrushaHideAnim:
	anim_state $80
	anim_velocity $00, $00
	anim_sprite SPR_KRUSHA
	frame 5, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_state $81
	anim_jump KrushaHiddenAnim

; type $1a: barrel cannon with 16 directions
BarrelCannonInit:
	push de
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	res 5, [hl]
	ld a, [bc]
	bit 7, a
	jr z, .l4f57
	set 5, [hl]
.l4f57:
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	inc bc
	and a, $7f
	ld e, a
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld d, a
	swap a
	and a, $0f
	inc a
	ld [hl+], a
	ld a, d
	and a, $0f
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	swap a
	and a, $0f
	ld d, a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl], a
	dec l
	ld c, [hl]
	ld a, l
	sub a, $04
	ld l, a
	ld a, e
	and a, $03
	cp a, $01
	jr z, .l4f9f
	cp a, $02
	jr z, .l4fb4
	xor a, a
	ld b, a
	ld c, a
	jr .l4fc6
.l4f9f:
	ld a, [hl]
	dec a
	cpl
	ld e, a
	ld a, [wSpawnBlockX]
	add a, e
	ld [hl+], a
	ld a, [hl]
	ld e, a
	ld a, [wSpawnBlockX]
	add a, e
	ld [hl+], a
	ld b, c
	ld c, $00
	jr .l4fc6
.l4fb4:
	ld a, [hl]
	dec a
	cpl
	ld e, a
	ld a, [wSpawnBlockY]
	add a, e
	ld [hl+], a
	ld a, [hl]
	ld e, a
	ld a, [wSpawnBlockY]
	add a, e
	ld [hl+], a
	ld b, $00
.l4fc6:
	pop hl
	ld a, l
	add a, $12
	ld l, a
	ld [hl], b
	inc l
	ld [hl], c
	add a, $fc
	ld l, a
	ld [hl], d
	inc l
	ld a, $3d
	ld [hl], a
	ld a, l
	add a, $07
	ld l, a
	ld a, $a8
	ld [hl], a
	ld bc, BarrelCannonAnim
	jp SetObjectScript

; type $1a: movement, rotation, aiming and firing
BarrelCannonUpdate:
	ld h, d
	ld l, e
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l5004
	push hl
	ld a, [wObjectExtraPtr]
	add a, $05
	ld c, a
	ld b, $c2
	ld a, [bc]
	swap a
	and a, $0f
	ld b, a
	ld a, $00
	call RotateCannonToward
	pop hl
	jr .l500c
.l5004:
	push hl
	ld a, e
	add a, $17
	ld l, a
	res 5, [hl]
	pop hl
.l500c:
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [bc]
	and a, $03
	cp a, $00
	jr z, GetObjectColumn.l5070
	cp a, $02
	jr z, .l503b
	ld a, l
	add a, $ea
	ld l, a
	call GetObjectColumn
	ld a, l
	add a, $08
	ld l, a
	inc c
	inc c
	bit 7, [hl]
	jr nz, .l5035
.l502e:
	inc c
	ld a, [bc]
	cp a, e
	jr c, GetObjectColumn.l5066
	jr GetObjectColumn.l506a
.l5035:
	ld a, [bc]
	cp a, e
	jr nc, GetObjectColumn.l5066
	jr GetObjectColumn.l506a
.l503b:
	ld a, l
	add a, $ec
	ld l, a
	call GetObjectColumn
	ld a, l
	add a, $07
	ld l, a
	inc c
	inc c
	bit 7, [hl]
	jr nz, .l5035
	jr .l502e

; position / 32 of a 16-bit coordinate
GetObjectColumn:
	ld d, [hl]
	inc l
	ld e, [hl]
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	ret
.l5066:
	ld a, [hl]
	dec a
	cpl
	ld [hl], a
.l506a:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
.l5070:
	ld a, [hl]
	and a, a
	ret z
	cp a, $02
	jp nc, AimCannonByPad.l522b
	push hl
	ld b, h
	ld a, l
	add a, $ea
	ld c, a
	ld hl, wDF05
	ld e, $04
.l5083:
	ld a, [bc]
	inc c
	ld [hl+], a
	dec e
	jr nz, .l5083
	pop hl
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [bc]
	and a, $1c
	cp a, $04
	jp z, AimCannonByPad
	cp a, $08
	jp z, .l5160
	cp a, $0c
	jr z, .l50e7
	cp a, $00
	jr z, .l50be
	ld a, c
	add a, $05
	ld c, a
	push bc
	ld a, [bc]
	and a, $0f
	ld b, a
	ld a, $01
	call RotateCannonToward
	pop bc
	ret nz
	ld a, [wForwardInputPressed]
	bit 0, a
	ret z
	jp FirePlayerFromBarrel
.l50be:
	ld a, c
	add a, $05
	ld c, a
	push bc
	ld a, [bc]
	and a, $0f
	ld b, a
	ld a, $01
	call RotateCannonToward
	pop bc
	jr nz, .l50e2
	dec c
	ld a, [bc]
	and a, a
	ret nz
	push hl
	ld hl, wPlayerPhysics
	res 0, [hl]
	ld a, $12
	ld [wInputFreeze], a
	pop hl
	jp FirePlayerFromBarrel
.l50e2:
	dec c
	ld a, $07
	ld [bc], a
	ret
.l50e7:
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l5105
	ld a, c
	add a, $07
	ld c, a
	ld a, [bc]
	and a, a
	jr nz, .l5105
.l50f6:
	ld a, c
	and a, $f8
	ld c, a
	inc c
	inc c
	inc c
	ld a, [bc]
	inc c
	inc c
	inc c
	ld [bc], a
	jp FirePlayerFromBarrel
.l5105:
	ld a, c
	and a, $f8
	add a, $04
	ld c, a
	ld a, [bc]
	and a, a
	jr z, .l511d
	inc c
	inc c
	inc c
	ld a, [bc]
	and a, a
	ret z
	ld a, [wForwardInputPressed]
	bit 0, a
	ret z
	jr .l50f6
.l511d:
	ld a, [wDE9E]
	and a, $03
	ret nz
	ld a, l
	add a, $ef
	ld l, a
	push bc
	inc c
	inc c
	ld a, [bc]
	ld e, a
	dec c
	ld a, [bc]
	ld c, a
	and a, $0f
	ld b, a
	ld a, c
	swap a
	and a, $0f
	ld c, a
	ld a, [hl]
	add a, e
	and a, $0f
	ld [hl], a
	cp a, c
	jr z, .l5148
	cp a, b
	jr z, .l5153
	pop bc
	call PauseCannonAtStops
	ret
.l5148:
	pop bc
	ld a, $0a
	ld [bc], a
	dec c
	ld a, [bc]
	inc c
	inc c
	inc c
	ld [bc], a
	ret
.l5153:
	pop bc
	ld a, $0a
	ld [bc], a
	dec c
	ld a, [bc]
	dec a
	cpl
	inc c
	inc c
	inc c
	ld [bc], a
	ret
.l5160:
	ld a, [wForwardInputPressed]
	bit 0, a
	jp z, .l517f
	ld a, c
	add a, $07
	ld c, a
	ld a, [bc]
	and a, a
	jr nz, .l517f
.l5170:
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, $0e
	ld [hl], a
	ld a, c
	and a, $f8
	ld c, a
	jp FirePlayerFromBarrel
.l517f:
	ld a, c
	and a, $f8
	add a, $04
	ld c, a
	ld a, [bc]
	and a, a
	jr z, .l5197
	inc c
	inc c
	inc c
	ld a, [bc]
	and a, a
	ret z
	ld a, [wForwardInputPressed]
	bit 0, a
	ret z
	jr .l5170
.l5197:
	ld a, [wDE9E]
	and a, $03
	ret nz
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	inc a
	and a, $0f
	ld [hl], a
	call PauseCannonAtStops
	ret

; auto-rotating cannon waits 10 ticks at the diagonals (mode 1) or at up/down/left/right (mode 2)
PauseCannonAtStops:
	push bc
	inc c
	inc c
	inc c
	ld a, [bc]
	and a, a
	jr z, .l51e1
	cp a, $02
	jr z, .l51c9
	ld a, [hl]
	cp a, $02
	jr z, .l51dc
	cp a, $06
	jr z, .l51dc
	cp a, $0a
	jr z, .l51dc
	cp a, $0e
	jr z, .l51dc
	pop bc
	ret
.l51c9:
	ld a, [hl]
	cp a, $00
	jr z, .l51dc
	cp a, $04
	jr z, .l51dc
	cp a, $08
	jr z, .l51dc
	cp a, $0c
	jr z, .l51dc
	pop bc
	ret
.l51dc:
	pop bc
	ld a, $0a
	ld [bc], a
	ret
.l51e1:
	xor a, a
	pop bc
	ret

; left and right turn the cannon, A fires
AimCannonByPad:
	ld a, c
	add a, $05
	ld c, a
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l51fd
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, $0f
	ld [hl], a
	ld a, $00
	ld [bc], a
	jp FirePlayerFromBarrel
.l51fd:
	ld a, [wDE9E]
	and a, $07
	jr nz, .l521f
	ld a, [wDEA1]
	bit 5, a
	jr nz, .l5219
	bit 4, a
	jr nz, .l5211
	jr .l521f
.l5211:
	ld a, [bc]
	add a, $02
	and a, $0f
	ld [bc], a
	jr .l521f
.l5219:
	ld a, [bc]
	sub a, $02
	and a, $0f
	ld [bc], a
.l521f:
	push bc
	ld a, [bc]
	and a, $0f
	ld b, a
	ld a, $01
	call RotateCannonToward
	pop bc
	ret
.l522b:
	inc a
	ld [hl], a
	cp a, $19
	ret nz
	xor a, a
	ld [hl], a
	ld c, $0a
	jp SetObjectHitType

; turn one step towards direction b, rate mask in a
RotateCannonToward:
	push af
	ld a, l
	swap a
	srl a
	and a, $03
	ld c, a
	ld a, [wDE9E]
	add a, c
	ld c, a
	pop af
	and a, c
	jr nz, .l5270
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, $0f
	ld c, a
	ld a, b
	sub a, c
	ret z
	bit 7, a
	jr nz, .l526a
	cp a, $09
	jr nc, .l5263
.l525c:
	ld a, c
	inc a
	and a, $0f
	ld [hl], a
	inc a
	ret
.l5263:
	ld a, c
	dec a
	and a, $0f
	ld [hl], a
	inc a
	ret
.l526a:
	add a, $08
	jr c, .l5263
	jr .l525c
.l5270:
	ld a, l
	add a, $ef
	ld l, a
	ld a, [hl]
	and a, $0f
	ld c, a
	ld a, b
	sub a, c
	ret z
	ret

; object animation script
BarrelCannonAnim:
	anim_end

; type $1b: steel keg to throw or ride
SteelKegInit:
	xor a, a
	ld [wKegRebounded], a
	ld h, d
	ld l, e
	call InitThrowableBarrel
	ld bc, SteelKegAnim
	jp SetObjectScript

; type $1b: rolls and rebounds from a wall once ($C5FC)
SteelKegUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	cp a, $04
	ret z
	cp a, $05
	jp nz, .l52a9
	ld a, $04
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	ld bc, SteelKegFallAnim
	jp SetObjectScript
.l52a9:
	call CheckObjectBelowWater
	bit 0, b
	jp z, .l52ba
	bit 0, c
	ret nz
.l52b4:
	ld bc, SteelKegFallAnim
	jp SetObjectScript
.l52ba:
	ld a, [hl]
	ld l, e
	cp a, $02
	jr z, .l52dc
	cp a, $03
	jr z, .l52fe
	ret nc
	ld bc, SteelKegAnim
	call SetObjectScript
	ld c, $09
	call SetObjectHitType
	ld bc, SteelKegHitAnim
	ld d, $00
	ld e, $03
	ld a, $00
	jp HandleCarriedObject
.l52dc:
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	ret z
	ld a, e
	add a, $14
	ld l, a
	ld a, [hl]
	rlca
	and a, $01
	ld b, a
	ld a, e
	add a, $0d
	ld l, a
	ld [hl], b
	ld a, e
	add a, $1f
	ld l, a
	ld a, $03
	ld [hl], a
	ld bc, SteelKegRollAnim
	jp SetObjectScript
.l52fe:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l530d
	res 0, [hl]
	ld a, $1a
	ld [wSfxRequest2], a
.l530d:
	ld a, e
	add a, $19
	ld l, a
	bit 1, [hl]
	jr nz, .l531a
	xor a, a
	ld [wKegRebounded], a
	ret
.l531a:
	ld a, [wKegRebounded]
	and a, a
	jr z, .l5331
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	set 1, [hl]
	ld a, e
	add a, $1f
	ld l, a
	ld a, $04
	ld [hl], a
	jr .l52b4
.l5331:
	ld a, $01
	ld [wKegRebounded], a
	ld a, l
	and a, $e0
	add a, $14
	ld l, a
	xor a, a
	ld [hl], a
	ld bc, SteelKegReboundAnim
	jp SetObjectScript

; object animation script, sprite $08
SteelKegRollAnim:
	anim_sprite SPR_STEEL_KEG
	anim_velocity $28, $00

SteelKegRollAnim_Loop:
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	anim_jump SteelKegRollAnim_Loop

; object animation script
SteelKegReboundAnim:
	anim_flip
	anim_jump SteelKegRollAnim

; object animation script, sprite $08
SteelKegAnim:
	anim_sprite SPR_STEEL_KEG
	anim_end

; object animation script
SteelKegHitAnim:
	anim_state $84
	anim_yvel $e2
	anim_xvel $f1
	frame 8, 3
	anim_velocity $ec, $3c
	frame 8, 3
	anim_end

; object animation script
SteelKegFallAnim:
	anim_velocity $00, $28
	frame 8, 6
	frame 8, 3
	anim_end

; type $1c: animal barrel; low nibble = character 2-5, high nibble = facing
AnimalBarrelInit:
	ld h, d
	ld l, e
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl], a
	pop hl
	and a, $0f
	sub a, $02
	ld d, a
	ld a, e
	add a, $0f
	ld l, a
	ld a, $73
	ld [hl], a
	ld a, e
	add a, $0e
	ld l, a
	ld [hl], d
	ld c, $0a
	call SetObjectHitType
	ld bc, AnimalBarrelAnim
	jp SetObjectScript

; type $1c: player entry: changes character
AnimalBarrelUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	cp a, $01
	jr nz, .l53a7
	ld bc, AnimalBarrelBreakAnim
	jp SetObjectScript
.l53a7:
	cp a, $03
	ret nz
	ld a, $04
	ld [hl], a
	ld hl, wDF13
	ld a, $80
	ld [hl], a
	ld l, $1a
	res 2, [hl]
	ld l, $11
	xor a, a
	ld [hl], a
	ld l, $12
	set 0, [hl]
	set 1, [hl]
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, [bc]
	push af
	and a, $f0
	srl a
	srl a
	srl a
	srl a
	ld [wPlayerFacing], a
	pop af
	and a, $0f
	ld b, a
	ld a, [wDF00]
	cp a, b
	jr nz, .l53e4
	ld a, $01
	ldh [hFFAD], a
.l53e4:
	ld a, b
	cp a, $04
	jr nz, .l53f0
	ld l, $0f
	ld a, $ba
	ld [hl], a
	ld a, $04
.l53f0:
	jp ChangeCharacter

; object animation script
AnimalBarrelAnim:
	anim_end

; object animation script, sprite $43/$6F
AnimalBarrelBreakAnim:
	anim_state $82
	anim_xvel $04
	anim_wait $00
	anim_xvel $fb
	anim_wait $00
	anim_xvel $08
	anim_wait $00
	anim_xvel $f7
	anim_wait $00
	anim_xvel $0c
	anim_wait $00
	anim_xvel $f3
	anim_wait $03
	anim_xvel $10
	anim_wait $00
	anim_xvel $ef
	anim_wait $00
	anim_xvel $12
	anim_wait $00
	anim_xvel $f0
	anim_wait $00
	anim_xvel $12
	anim_wait $00
	anim_xvel $f7
	anim_wait $00
	anim_xvel $00
	anim_sfx $03, $03
	anim_state $83
	anim_sprite SPR_BARREL_PIECES
	anim_xvel $00
	anim_yvel $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	anim_sprite SPR_BLANK
	frame 0, 3
	anim_state $80
	anim_end

; type $1d: web shot by Squitter
SquitterWebInit:
	ld h, d
	ld l, e
	ld a, e
	add a, $14
	ld l, a
	ld a, [wDF10]
	ld b, a
	ld a, [wPlayerFacing]
	bit 0, a
	jr nz, .l545c
	ld a, $28
	bit 7, b
	jr nz, .l5463
	add a, b
	jr .l5463
.l545c:
	ld a, $d8
	bit 7, b
	jr z, .l5463
	add a, b
.l5463:
	ld [hl-], a
	dec l
	ld [hl-], a
	ld c, $0d
	call SetObjectHitType
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	ld a, [wPlayerFacing]
	ld [hl], a
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	add a, $04
	ld l, a
	ld h, $c2
	ld a, $11
	ld [hl], a
	pop hl
	ld a, l
	add a, $06
	ld l, a
	ld d, $00
	ld a, [wForwardInput]
	bit 7, a
	jr z, .l5497
	ld d, $14
.l5497:
	bit 6, a
	jr z, .l549d
	ld d, $ec
.l549d:
	ld [hl], d
	ld bc, WebShotAnim
	jp SetObjectScript

; type $1d: flies, then becomes a platform
SquitterWebUpdate:
	ld h, d
	ld l, e
	ld a, [wObjectExtraPtr]
	add a, $04
	ld c, a
	ld b, $c2
	ld a, l
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jp nz, .l5568
	ld a, e
	add a, $0b
	ld l, a
	ld a, [hl+]
	and a, a
	jr nz, .l54c4
	ld a, [hl+]
	cp a, $2c
	jr c, .l54eb
.l54c4:
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	ld a, e
	add a, $15
	ld l, a
	bit 7, [hl]
	jr z, .l54f3
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	jr z, .l54f3
	ld a, e
	add a, $18
	ld l, a
	ld a, [hl]
	and a, $07
	cp a, $02
	jr z, .l54f3
.l54eb:
	ld a, e
	add a, $13
	ld l, a
	xor a, a
	ld [hl+], a
	inc l
	ld [hl+], a
.l54f3:
	ld a, e
	add a, $19
	ld l, a
	bit 1, [hl]
	jr nz, .l5510
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l550c
	ld a, $1a
	ld [wSfxRequest2], a
	res 0, [hl]
	jr .l5510
.l550c:
	ld a, [bc]
	and a, a
	jr nz, .l5516
.l5510:
	ld bc, RemoveShotAnim
	jp SetObjectScript
.l5516:
	ld a, [wForwardInputPressed]
	bit 2, a
	ret z
	push hl
	ld a, $00
.l551f:
	ld l, a
	ld a, [hl]
	inc a
	jr z, .l5539
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $1d
	jr nz, .l5539
	ld a, l
	add a, $01
	ld l, a
	ld a, [hl]
	cp a, $01
	jr nz, .l5539
	ld a, $03
	ld [hl], a
.l5539:
	ld a, l
	and a, $e0
	add a, $20
	jr nz, .l551f
	pop hl
	ld a, $96
	ld [bc], a
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
	ld a, e
	add a, $0b
	ld l, a
	ld a, [hl+]
	ld d, a
	ld a, [hl-]
	ld e, a
	push hl
	ld hl, $0005
	add hl, de
	ld a, h
	ld e, l
	pop hl
	ld [hl+], a
	ld [hl], e
	ld c, $08
	call SetObjectHitType
	ld bc, WebPlatformAnim
	jp SetObjectScript
.l5568:
	cp a, $03
	jr z, .l5572
	cp a, $01
	ret nz
	ld a, [bc]
	and a, a
	ret nz
.l5572:
	ld a, e
	add a, $1f
	ld l, a
	ld a, $02
	ld [hl], a
	ld bc, WebVanishAnim
	jp SetObjectScript

; object animation script, sprite $63
WebShotAnim:
	anim_sprite SPR_WEB
	frame 0, 3
	anim_end

; object animation script
RemoveShotAnim:
	anim_despawn

; object animation script, sprite $63
WebPlatformAnim:
	anim_velocity $00, $00
	anim_sprite SPR_WEB
	frame 1, 6
	frame 2, 6
	frame 3, 3
	anim_end

; object animation script, sprite $63
WebVanishAnim:
	anim_velocity $00, $00
	anim_sprite SPR_WEB
	anim_setloop $03

WebVanishAnim_Loop:
	frame 2, 3
	frame 1, 3
	frame 2, 3
	frame 3, 6
	anim_loop WebVanishAnim_Loop
	frame 2, 3
	frame 1, 3
	anim_despawn
	anim_end

; type $2d: NoAnimalSign using the blank sprite
InvisibleNoAnimalSignInit:
	call NoAnimalSignInitCommon
	ld bc, InvisibleNoAnimalSignAnim
	jp SetObjectScript

; type $1e: No Animal sign
NoAnimalSignInit:
	call NoAnimalSignInitCommon
	ld bc, NoAnimalSignAnim
	jp SetObjectScript

; shared by the visible and invisible sign
NoAnimalSignInitCommon:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	inc c
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	pop hl
	ret

; type $1e: turns the animal back into the Kongs; can spawn a reward
NoAnimalSignUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret nz
	ld a, e
	swap a
	and a, $0f
	ld c, a
	ld b, $00
	ld a, e
	add a, $0d
	ld l, a
	bit 0, [hl]
	jr z, .l55f0
	ld hl, hObjectDistances
	add hl, bc
	ld a, [hl+]
	cpl
	jr .l55f5
.l55f0:
	ld hl, hObjectDistances
	add hl, bc
	ld a, [hl+]
.l55f5:
	bit 7, a
	ret z
	add a, $0a
	ret nc
	ld a, [hl+]
	bit 7, a
	jr z, .l5603
	add a, $0a
	ret nc
.l5603:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [wDF00]
	ld d, a
	and a, $fe
	ret z
	ld b, $c2
	ld a, [wObjectExtraPtr]
	add a, $02
	ld c, a
	ld a, [bc]
	and a, a
	jr z, .l561d
	cp a, d
	ret nz
.l561d:
	ld a, [wDF13]
	and a, $7f
	cp a, $14
	ret z
	ld a, $01
	ld [hl], a
	ld a, $0e
	ld [wSfxRequest2], a
	dec c
	dec c
	ld a, [bc]
	cp a, $ff
	jr z, .l5663
	push af
	inc c
	ld a, [bc]
	ld bc, hSpawnParam0
	ld [bc], a
	ld a, e
	add a, $0d
	ld l, a
	bit 0, [hl]
	ld bc, $0020
	jr z, .l5649
IF !_JP
	ld bc, hDefaultObjectY
ELIF _JP
	ld bc, hDemoActive
ENDC
.l5649:
	push bc
	ld a, e
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	pop hl
	add hl, bc
	ld b, h
	ld c, l
IF !_JP
	ld hl, hFFF0
ELIF _JP
	ld hl, hWaterOffset
ENDC
	add hl, de
	ld d, h
	ld e, l
	pop af
	call SpawnObject
.l5663:
	ld a, [wDF00]
	cp a, $07
	jr nz, .l568e
	ld hl, wDF07
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, hDemoPointer
	add hl, de
	ld d, h
	ld e, l
	ld hl, wDF07
	ld a, d
	ld [hl+], a
	ld [hl], e
	ld hl, wDF05
	ld a, [hl+]
	ld l, [hl]
	ld h, a
IF !_JP
	ld de, hWaterSplitEnabled
ELIF _JP
	ld de, hSavedBananas
ENDC
	add hl, de
	ld d, h
	ld e, l
	ld hl, wDF05
	ld a, d
	ld [hl+], a
	ld [hl], e
.l568e:
	ldh a, [hFFAC]
	call ChangeCharacter
	ld hl, wDF13
	ld a, $ab
	ld [hl], a
	ld l, $12
	res 6, [hl]
	ld l, $30
	xor a, a
	ld [hl], a
	ret

; object animation script, sprite $72
NoAnimalSignAnim:
	anim_sprite SPR_NO_ANIMAL_SIGN
	frame 0, 3
	anim_end

; object animation script, sprite $72
InvisibleNoAnimalSignAnim:
	anim_sprite SPR_NO_ANIMAL_SIGN
	frame 1, 3
	anim_end

; type $1f: box-shaped platform moving vertically
MillPlatformInit:
	ld h, d
	ld l, e
	ld de, MillPlatformAnim
	call InitVerticalPatrol
	ld a, l
	and a, $e0
	add a, $13
	ld l, a
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ld a, l
	add a, $fa
	ld l, a
	ld a, $00
	ld [hl], a
	ld c, $08
	jp SetObjectHitType

; type $1f: vertical patrol
MillPlatformUpdate:
	ld h, d
	ld l, e
	jp UpdateVerticalPatrol

; object animation script, sprite $0C
MillPlatformAnim:
	anim_state $80
	anim_sprite SPR_BOX_PLATFORM

MillPlatformAnim_Loop:
	frame 0, 3
	anim_jump MillPlatformAnim_Loop
	anim_end

; type $20: large fish
BountyBassInit:
	ld h, d
	ld l, e
	ld de, BountyBassAnim
	call InitHorizontalPatrol
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	res 1, [hl]
	ld c, $02
	jp SetObjectHitType

; type $20: horizontal patrol in water
BountyBassUpdate:
	ld h, d
	ld l, e
	ld bc, BountyBassDefeatAnim
	call CheckObjectDefeated
	ld bc, BountyBassTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $0A
BountyBassAnim:
	anim_state $80
	anim_velocity $0a, $00
	anim_sprite SPR_BOUNTY_BASS

BountyBassAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	anim_jump BountyBassAnim_Loop

; object animation script, sprite $0A
BountyBassTurnAnim:
	anim_sprite SPR_BOUNTY_BASS
	anim_velocity $04, $00
	frame 5, 3
	anim_flip
	frame 5, 3
	frame 4, 3
	anim_jump BountyBassAnim

; object animation script
BountyBassDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 6, 6
	anim_velocity $ec, $0a
	frame 7, 5
	frame 8, 5
	frame 9, 5
	frame 10, 3
	anim_end

; type $21: end of level flag; other sprite when $FFE9 & $1A = $1A
GoalFlagInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	res 1, [hl]
	ld bc, GoalFlagCompletedAnim
	jp SetObjectScript

; type $21: starts the level end sequence
GoalFlagUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret nz
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	res 0, [hl]
	ld bc, wDF13
	ld a, [bc]
	and a, $7f
	cp a, $1a
	ret z
	cp a, $1b
	ret z
	cp a, $1c
	ret z
	cp a, $1d
	ret z
	cp a, $1e
	ret z
	cp a, $1f
	ret z
	cp a, $22
	ret z
	ld a, [wOnPlatform]
	and a, a
	ret nz
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
	ld bc, GoalFlagRaiseAnim
	ldh a, [hFFE9]
	and a, $1a
	cp a, $1a
	jp nz, .l5777
	ld bc, GoalFlagCompletedRaiseAnim
.l5777:
	call SetObjectScript
	ldh a, [hFFA6]
	cp a, $04
	jr z, .l5785
	ld a, $02
	ld [wPlayerLeaving], a
.l5785:
	ld hl, wDF13
	ld l, $13
	ld a, $98
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl+], a
	ld l, $0e
	ld [hl+], a
	ld a, $ff
	ldh [hCheckpointLevel], a
	ld a, $01
	ld [wStageCleared], a
	ld a, $1a
	call PlayMusic
	ld a, $41
	ld [wLevelEndTimer], a
	ret

; turn every active object except the goal flag into an explosion
UnusedBlowUpAllObjects:
	ld d, $00
	ld h, $c1
	ld a, $20
.l57ae:
	ld l, a
	ld a, [hl]
	inc a
	jr z, .l57da
	ld a, l
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $21
	jr z, .l57da
	ld a, $03
	ld [wSfxRequest2], a
	ld a, $26
	ld [hl], a
	ld a, l
	add a, $f6
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl], a
	ld c, $00
	call SetObjectHitType
	ld bc, PuffAnim
	call SetObjectScript
	ld [hl], d
	inc d
.l57da:
	ld a, l
	and a, $e0
	add a, $20
	jr nc, .l57ae
	ret

; object animation script, sprite $0B
GoalFlagCompletedAnim:
	anim_sprite SPR_GOAL_FLAG_COMPLETE
	anim_velocity $00, $00
	frame 0, 3
	anim_end

; object animation script
GoalFlagCompletedRaiseAnim:
	anim_velocity $00, $00
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 6, 4
	frame 7, 4
	frame 8, 4

GoalFlagCompletedRaiseAnim_Loop:
	frame 9, 5
	frame 10, 5
	frame 11, 5
	frame 12, 5
	anim_jump GoalFlagCompletedRaiseAnim_Loop
	anim_end

; object animation script, sprite $0E
GoalFlagRaiseAnim:
	anim_sprite SPR_GOAL_FLAG
	anim_velocity $00, $00
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 6, 4
	frame 7, 4

GoalFlagRaiseAnim_Loop:
	frame 8, 5
	frame 9, 5
	frame 10, 5
	frame 11, 5
	anim_jump GoalFlagRaiseAnim_Loop
	anim_end

; type $23: invisible area that ends a stage; placed only in the six warp rooms
ExitTriggerInit:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	set 5, [hl]
	push hl
	ld a, e
	add a, $1f
	ld l, a
	ld a, [bc]
	swap a
	and a, $f0
	ld [hl], a
	pop hl
	ld c, $0c
	call SetObjectHitType
	ld bc, InvisibleAnim
	jp SetObjectScript

; type $23: writes exit code to $C5B1 and sets $DF5A
ExitTriggerUpdate:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	res 0, [hl]
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	swap a
	and a, $0f
	ld [wExitCode], a
	ld a, $01
	ld [wExitLevel], a
	ret

; object animation script, sprite $6F
InvisibleAnim:
	anim_sprite SPR_BLANK
	frame 0, 3
	anim_end

; type $24: spiny urchin, vertical patrol
LurchinInit:
	ld h, d
	ld l, e
	ld de, LurchinAnim
	call InitVerticalPatrol
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	res 1, [hl]
	ld c, $04
	jp SetObjectHitType

; type $24: can only be defeated while its shell is open
LurchinUpdate:
	ld h, d
	ld a, e
	add a, $0e
	ld l, a
	ld a, [hl]
	ld c, $02
	and a, $0f
	cp a, $04
	jr nc, .l5873
	ld c, $05
.l5873:
	call SetObjectHitType
	ld bc, LurchinDefeatAnim
	call CheckObjectDefeated
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	res 0, [hl]
	jp UpdateVerticalPatrol

; object animation script, sprite $0D
LurchinAnim:
	anim_state $80
	anim_sprite SPR_LURCHIN

LurchinAnim_Loop:
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 6, 4
	frame 7, 4
	frame 6, 4
	frame 5, 4
	frame 4, 4
	frame 3, 4
	frame 2, 4
	frame 1, 4
	anim_jump LurchinAnim_Loop

; object animation script
LurchinDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 8, 6
	anim_velocity $ec, $0a
	frame 9, 6
	frame 10, 6
	frame 11, 3
	anim_end

; type $25: invisible; arguments: facing, lifetime of each Bazza (2 bytes), interval mask, first count
BazzaSpawnerInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	inc c
	push hl
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	pop hl
	ld bc, InvisibleAnim
	jp SetObjectScript

; unreachable
UnusedRet1:
	ret

; type $25: spawns a Bazza at each interval
BazzaSpawnerUpdate:
	ld a, e
	srl a
	srl a
	add a, $a2
	ld l, a
	ld h, $c2
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	inc a
	ld [hl+], a
	dec a
	and a, b
	ret nz
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	ld a, $00
	ldh [hSpawnParam1], a
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [hl+]
	ldh [hFFD9], a
	ld a, [hl+]
	ldh [hFFDA], a
	ld a, $23
	call SpawnObject
	ret

; type $22: fish spawned by BazzaSpawner
BazzaInit:
	ld h, d
	ld l, e
	push bc
	push de
	ld de, BazzaAnim
	call InitHorizontalPatrol
	pop de
	pop bc
	push hl
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	inc c
	inc c
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	pop hl
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld c, $02
	jp SetObjectHitType

; type $22: swims and leaves
BazzaUpdate:
	ld h, d
	ld a, e
	add a, $12
	ld l, a
	ld c, [hl]
	ld a, l
	add a, $02
	ld l, a
	ld [hl], c
	push hl
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld b, [hl]
	inc hl
	ld c, [hl]
	xor a, a
	cp a, b
	jp nz, .l5960
	cp a, c
	jp z, UnusedRet10.l597e
.l5960:
	dec bc
	cp a, c
	jp nz, UnusedRet10.l5973
	pop hl
	ld a, l
	add a, $f8
	ld l, a
	set 5, [hl]
	ld bc, BazzaRemove
	jp SetObjectScript

; unreachable
UnusedRet10:
	ret
.l5973:
	ld [hl], c
	dec hl
	ld [hl], b
	pop hl
	ld bc, BazzaDefeatAnim
	call CheckObjectDefeated
	ret
.l597e:
	pop hl
	ret

; object animation script, sprite $09
BazzaAnim:
	anim_velocity $1a, $00
	anim_sprite SPR_BAZZA

BazzaAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	anim_jump BazzaAnim_Loop

; object animation script
BazzaDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 4, 6
	anim_velocity $ec, $0a
	frame 4, 5
	anim_end

; object animation script
BazzaRemove:
	anim_despawn

; type $27: Kremling in a barrel hanging from a rope
KlaspInit:
	ld h, d
	ld l, e
	ld de, KlaspAnim
	call InitHorizontalPatrol
	ld c, $05
	jp SetObjectHitType

; type $27: moves along the rope, blows up on contact
KlaspUpdate:
	ld h, d
	ld l, e
	ld a, l
	add a, $17
	ld l, a
	bit 4, [hl]
	jp nz, .l59bd
	bit 0, [hl]
	jr z, .l59bd
	res 0, [hl]
	set 4, [hl]
	ld bc, BarrelBreakAnim
	jp SetObjectScript
.l59bd:
	ld bc, KlaspTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $06
KlaspAnim:
	anim_state $80
	anim_velocity $0f, $00
	anim_sprite SPR_KLASP

KlaspAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	anim_jump KlaspAnim_Loop

; object animation script, sprite $06
KlaspTurnAnim:
	anim_sprite SPR_KLASP
	anim_velocity $00, $00
	frame 10, 3
	anim_flip
	frame 10, 3
	anim_jump KlaspAnim

; type $28: hedgehog
BristlesInit:
	ld h, d
	ld l, e
	ld a, l
	add a, $18
	ld l, a
	ld a, $16
	ld [hl+], a
	ld l, e
	ld de, BristlesAnim
	call InitHorizontalPatrol
	ld c, $04
	jp SetObjectHitType

; type $28: walks and rolls; hit category depends on side
BristlesUpdate:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	push hl
	ld a, e
	swap a
	and a, $0f
	ld hl, hObjectDistances
	add a, l
	ld l, a
	ld a, [hl]
	rlca
	pop hl
	ld c, $04
	ld b, [hl]
	xor a, b
	bit 0, a
	jr nz, .l5a10
	ld c, $05
.l5a10:
	call SetObjectHitType
	ld bc, BristlesDefeatAnim
	call CheckObjectDefeated
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	res 0, [hl]
	ld bc, BristlesTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $0F
BristlesAnim:
	anim_state $80
	anim_velocity $0c, $00
	anim_sprite SPR_BRISTLES

BristlesAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	anim_jump BristlesAnim_Loop

; object animation script, sprite $0F
BristlesTurnAnim:
	anim_sprite SPR_BRISTLES
	anim_velocity $00, $00
	frame 8, 3
	anim_flip
	frame 9, 3
	frame 8, 3
	anim_jump BristlesAnim

; object animation script, sprite $0F
BristlesDefeatAnim:
	anim_sprite SPR_BRISTLES
	anim_yvel $bd
	anim_xvel $ec
	frame 10, 6
	anim_velocity $f6, $0a
	frame 11, 3
	anim_end

; type $2a: bouncy insect that works as a trampoline
NidInit:
	ld h, d
IF !_PROTO
	ld a, e
	add a, $1f
	ld l, a
	xor a, a
	ld [hl], a
	ld a, e
ELIF _PROTO
	ld l, e
	ld a, l
ENDC
	add a, $0d
	ld l, a
	ld a, [bc]
	inc bc
	ld [hl], a
	push hl
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	inc bc
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	pop hl
	ld a, l
	add a, $09
	ld l, a
	set 1, [hl]
	set 0, [hl]
	ld c, $08
	call SetObjectHitType
	ld bc, NidAnim
	jp SetObjectScript

; type $2a: launches the player
NidUpdate:
	ld h, d
	ld l, e
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, l
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l5af5
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l5af5
	ld a, $01
	ld [hl], a
	ld a, l
	add a, $fa
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	push bc
	ld bc, NidBounceAnim
	call SetObjectScript
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld a, [hl+]
	ld a, [hl+]
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	dec bc
	dec bc
	dec bc
	dec bc
	dec bc
	ld a, b
	ld [wDF07], a
	ld a, c
	ld [wDF08], a
	pop bc
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	ld d, [hl]
	ld a, [bc]
	inc bc
	cp a, $01
	jr nz, .l5ae0
	ld a, d
	inc a
	and a, $01
	ld [hl], a
	ld d, a
.l5ae0:
	ld a, l
	add a, $08
	ld l, a
	ld a, [bc]
	ld [hl-], a
	inc bc
	ld a, [bc]
	bit 0, d
	jr z, .l5aee
	dec a
	cpl
.l5aee:
	ld [hl-], a
	dec l
	ld [hl-], a
	ld a, $07
	ld [hl-], a
	ld [hl-], a
.l5af5:
	ret

; object animation script, sprite $10
NidAnim:
	anim_state $80
	anim_sprite SPR_NID
	anim_xvel $00
	anim_velocity $00, $00
	frame 0, 3
	anim_end

; object animation script
NidBounceAnim:
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 6, 4
	anim_state $82
	frame 7, 4
	frame 6, 4
	frame 5, 4
	frame 4, 4
	frame 3, 4
	frame 2, 4
	anim_state $80
	frame 1, 4
	anim_state $80
	anim_end
	anim_sprite SPR_NID

NidCastAnim_Loop:
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 6, 4
	frame 7, 4
	frame 6, 4
	frame 5, 4
	frame 4, 4
	frame 3, 4
	frame 2, 4
	frame 1, 4
	anim_jump NidCastAnim_Loop

; type $29: egg shot by Squawks
SquawksEggInit:
	ld h, d
	ld l, e
	ld a, e
	add a, $16
	ld l, a
	set 1, [hl]
	set 0, [hl]
	ld a, e
	add a, $15
	ld l, a
	ld a, $e2
	ld [hl-], a
	ld a, [wDF10]
	ld b, a
	ld a, [wPlayerFacing]
	bit 0, a
	ld a, $28
	jr z, .l5b49
	ld a, $d8
.l5b49:
	add a, b
	ld [hl-], a
	dec l
	ld [hl-], a
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	add a, $04
	ld l, a
	ld h, $c2
	ld a, $14
	ld [hl], a
	pop hl
	ld c, $0d
	call SetObjectHitType
	ld bc, SquawksEggAnim
	jp SetObjectScript

; type $29: flies; breaks on contact
SquawksEggUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l5bb0
	ld a, e
	add a, $19
	ld l, a
	bit 1, [hl]
	jp z, .l5b83
	ld bc, SquawksEggRemove
	jp SetObjectScript
.l5b83:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l5bb0
	res 0, [hl]
	ld a, e
	add a, $12
	ld l, a
	xor a, a
	ld [hl], a
	ld a, e
	add a, $14
	ld l, a
	ld a, [hl]
	dec a
	cpl
	sra a
	sra a
	ld [hl], a
	ld c, $00
	call SetObjectHitType
	ld a, $1a
	ld [wSfxRequest2], a
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
.l5bb0:
	ld a, [wObjectExtraPtr]
	add a, $04
	ld c, a
	ld b, $c2
	ld a, [bc]
	and a, a
	ret nz
	ld bc, RemoveShotAnim
	jp SetObjectScript

; object animation script, sprite $11
SquawksEggAnim:
	anim_sprite SPR_ACORN_AND_EGG

SquawksEggAnim_Loop:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	anim_jump SquawksEggAnim_Loop

; object animation script
SquawksEggRemove:
	anim_despawn

; type $2b: large Kremling
KrumpleInit:
	ld h, d
	ld l, e
	ld de, KrumpleAnim
	call InitHorizontalPatrol
	push hl
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a4
	ld l, a
	ld h, $c2
	xor a, a
	ld [hl], a
	pop hl
	ld c, $07
	jp SetObjectHitType

; type $2b: walk; see KrumpleSetHitType
KrumpleUpdate:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	ld bc, KrumpleDefeatAnim
	call CheckObjectDefeated
	call KrumpleSetHitType
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	res 0, [hl]
	ld bc, KrumpleTurnAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $16
KrumpleAnim:
	anim_velocity $0a, $00
	anim_sprite SPR_KRUMPLE

KrumpleAnim_Loop:
	frame 0, 3
	frame 1, 3
	anim_skipiftimer
	frame 2, 3
	frame 3, 3
	frame 4, 3
	anim_skipiftimer
	frame 5, 3
	frame 6, 3
	frame 7, 3
	anim_skipiftimer
	frame 8, 3
	anim_jump KrumpleAnim_Loop

; object animation script
KrumpleTurnAnim:
	anim_velocity $00, $00
	frame 8, 3
	frame 9, 3
	anim_flip
	frame 9, 3
	frame 8, 3
	anim_state $80
	anim_jump KrumpleAnim

; object animation script, sprite $16
KrumpleDefeatAnim:
	anim_state $80
	anim_sprite SPR_KRUMPLE
	anim_yvel $dd
	anim_xvel $ec
	frame 13, 4
	frame 14, 4
	frame 15, 4
	frame 16, 4
	anim_velocity $f6, $00
	frame 17, 3
	anim_end

; Kiddy and Ellie can beat it, others bounce off
KrumpleSetHitType:
	ld a, [wPlayerPhysics]
	ld b, a
	ld c, $05
	ld a, [wDF00]
	cp a, $02
	jr z, .l5c55
	ldh a, [hFFAC]
	cp a, $01
	jr nz, .l5c55
	ld a, [wPlayerContact]
	bit 0, a
	jr nz, .l5c5d
	ld c, $06
	jr .l5c76
.l5c55:
	bit 4, b
	jr z, .l5c5d
	ld c, $02
	jr .l5c76
.l5c5d:
	ld a, [wPlayerContact]
	bit 0, a
	jr nz, .l5c68
	ld c, $06
	jr .l5c76
.l5c68:
	bit 5, b
	jr z, .l5c70
	ld c, $0e
	jr .l5c76
.l5c70:
	bit 6, b
	jr z, .l5c76
	ld c, $02
.l5c76:
	jp SetObjectHitType

; type $2e: sliding penguin (Lemguin in the ending cast list)
LemguinInit:
	ld h, d
	ld l, e
	ld de, LemguinAnim
	call InitHorizontalPatrol
	ld c, $03
	jp SetObjectHitType

; type $2e: slides and hops
LemguinUpdate:
	ld h, d
	ld l, e
	ld a, [wDF00]
	cp a, $02
	jp c, .l5c9c
	ld bc, LemguinDefeatAnim
	call CheckObjectDefeated
	ld bc, LemguinAnim
	jp TurnAtBoundsOrWall
.l5c9c:
	push hl
	ld a, e
	swap a
	and a, $0f
	ld hl, hObjectDistances
	add a, l
	ld l, a
	ld a, [hl]
	rlca
	pop hl
	ld c, $02
	push af
	ld a, l
	add a, $0d
	ld l, a
	pop af
	ld b, [hl]
	xor a, b
	bit 0, a
	jr z, .l5cba
	ld c, $03
.l5cba:
	call SetObjectHitType
	ld bc, LemguinDefeatAnim
	call CheckObjectDefeated
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jp z, .l5d17
	ld a, l
	add a, $fa
	ld l, a
	bit 1, [hl]
	jr z, .l5cec
	ld a, l
	add a, $fe
	ld l, a
	res 0, [hl]
	set 4, [hl]
	ld a, l
	add a, $ff
	ld l, a
	res 0, [hl]
	set 1, [hl]
	ld bc, LemguinDefeatAnim
	jp SetObjectScript
.l5cec:
	ld d, $04
	ld e, $01
	ld a, l
	add a, $f4
	ld l, a
	ld a, [hl]
	and a, a
	jp nz, .l5cfd
	ld d, $01
	ld e, $04
.l5cfd:
	ld a, [wDFA1]
	ld c, a
	ld a, l
	add a, $0b
	ld l, a
	ld a, [hl]
	and a, a
	jp z, .l5d11
	ld c, d
	cp a, $08
	jp c, .l5d11
	ld c, e
.l5d11:
	ld a, l
	add a, $f6
	ld l, a
	ld a, c
	ld [hl+], a
.l5d17:
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	res 0, [hl]
	ld bc, LemguinAnim
	jp TurnAtBoundsOrWall

; object animation script, sprite $14
LemguinAnim:
	anim_state $80
	anim_sprite SPR_LEMGUIN
	anim_velocity $1c, $00
	anim_yvel $d1
	frame 0, 5
	frame 1, 5
	frame 2, 5
	anim_velocity $1c, $0a
	frame 3, 5
	frame 4, 5
	frame 5, 5
	frame 6, 3
	anim_state $81
	anim_end
	anim_sprite SPR_LEMGUIN
	frame 0, 5
	frame 1, 5
	frame 2, 5
	frame 3, 5
	frame 4, 5
	frame 5, 5
	frame 6, 3
	anim_end

; object animation script
LemguinDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 9, 5
	frame 10, 5
	frame 11, 5
	anim_velocity $ec, $0a
	frame 12, 3
	anim_end

; type $2f: invisible; arguments: facing, interval mask
LemguinSpawnerInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	inc c
	push hl
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	xor a, a
	ld [hl+], a
	ld a, [bc]
	ld [hl+], a
	xor a, a
	ld [hl+], a
	pop hl
	ld bc, InvisibleAnim
	jp SetObjectScript

; unreachable
UnusedRet2:
	ret

; type $2f: spawns a Lemguin at each interval
LemguinSpawnerUpdate:
	ld a, e
	srl a
	srl a
	add a, $a1
	ld l, a
	ld h, $c2
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	inc a
	ld [hl+], a
	dec a
	and a, b
	ret nz
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	ld a, $00
	ldh [hSpawnParam1], a
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [hl+]
	ldh [hFFD9], a
	ld a, [hl+]
	ldh [hFFDA], a
	ld a, $2f
	call SpawnObject
	ret

; type $30: Kong on the toboggan (sprite $77 + $FFAC)
TobogganRiderInit:
	ld h, d
	ld a, e
	add a, $0f
	ld l, a
	ldh a, [hFFAC]
	add a, $77
	ld [hl], a
	ld c, $09
	call SetObjectHitType
	ld bc, InvisibleAnim
	jp SetObjectScript

; type $30: nothing; the older update below it is dead
TobogganRiderUpdate:
	ret

; keep the rider at the player; replaced by a bare RET
UnusedTobogganRiderUpdate:
	ld h, d
	ld a, e
	add a, $0f
	ld l, a
	ldh a, [hFFAC]
	add a, $77
	ld [hl], a
	ld a, e
	add a, $17
	ld l, a
	res 5, [hl]
	ld a, [wDF13]
	and a, $7f
	cp a, $17
	jr nz, .l5de5
	set 5, [hl]
.l5de5:
	ld a, e
	add a, $09
	ld l, a
	ld de, wDF05
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl], a
	ld a, [wDF00]
	and a, $fe
	jr nz, .l5e04
	ld bc, UnusedTobogganRiderRemove
	jp SetObjectScript
.l5e04:
	ld a, [wGfxPhase]
	cp a, $01
	ret nz
	ld a, l
	add a, $02
	ld l, a
	ld e, $0a
	ld a, [de]
	and a, $3f
	ld b, a
	ld a, [hl]
	and a, $3f
	cp a, b
	ld [hl], b
	ret
	frame 5, 3
	anim_end

; object animation script
UnusedTobogganRiderRemove:
	anim_despawn

; type $31: empty toboggan
TobogganInit:
	ld h, d
	ld l, e
	ld a, [wDF00]
	cp a, $07
	jr z, .l5e31
	ld c, $0a
	call SetObjectHitType
	ld bc, TobogganAnim
	jp SetObjectScript
.l5e31:
	jp DespawnObject

; type $31: player entry: character becomes 7
TobogganUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	ld a, [wGfxPhase]
	cp a, $02
	jr nz, .l5e7d
	ld a, e
	add a, $09
	ld e, a
	ld hl, wDF13
	ld a, $80
	ld [hl], a
	ld l, $05
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl], a
	ld l, $1a
	res 2, [hl]
	ld l, $11
	xor a, a
	ld [hl], a
	ld l, $12
	set 0, [hl]
	set 1, [hl]
	ld a, $07
	call ChangeCharacter
	ld hl, wPlayerContact
	set 0, [hl]
	ld l, $0a
	ld a, $05
	ld [hl], a
	ld l, $0b
	ld a, $62
	ld [hl], a
	ret
.l5e7d:
	ld a, [wDF00]
	cp a, $07
	ret nz
	ld a, e
	and a, $e0
	add a, $1e
	ld e, a
	ld a, [de]
	dec a
	ld [de], a
	ld a, e
	and a, $e0
	ld e, a
	jp TobogganRiderInit

; object animation script, sprite $62
TobogganAnim:
	anim_sprite SPR_TOBOGGAN
	frame 5, 3
	anim_end

; type $32: Kremling holding the DK coin as a shield
KoinInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	ld c, $08
	call SetObjectHitType
	ld bc, KoinAnim
	jp SetObjectScript

; type $32: always turns to the player through KoinFacingTable; drops the DK coin
KoinUpdate:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	ld a, [hl]
	bit 4, a
	ret nz
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl+]
	and a, a
	ret nz
	ld a, e
	swap a
	and a, $0e
	ld c, a
	ld b, $00
	ld hl, hObjectDistances
	add hl, bc
	ld a, [hl+]
	ld [wTemp], a
	ld a, [hl+]
	ld [wTemp2], a
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld b, $01
	ld a, [wTemp]
	bit 7, a
	jp z, .l5edb
	dec b
.l5edb:
	ld [hl], b
	ld a, [wTemp2]
	add a, $12
	bit 7, a
	jp z, .l5eeb
	ld b, $00
	jp .l5f06
.l5eeb:
	call Abs
	and a, $78
	sla a
	ld b, a
	ld a, [wTemp]
	call Abs
	and a, $78
	sla a
	swap a
	add a, b
	add a, $00
	ld l, a
	ld h, $74
	ld b, [hl]
.l5f06:
	ld h, d
	ld a, e
	and a, $e0
	add a, $0e
	ld l, a
	ld a, [hl]
	and a, $3f
	cp a, b
	jp z, .l5f15
	ld [hl], b
.l5f15:
	ld c, $08
	ld a, b
	cp a, $06
	jp nc, .l5f1f
	ld c, $06
.l5f1f:
	call SetObjectHitType
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	ld a, [hl]
	bit 4, a
	jr nz, .l5f75
	bit 0, a
	ret z
	ld e, a
	push hl
	ld a, l
	add a, $ff
	ld l, a
	ld a, [hl]
	swap a
	and a, $0f
	pop hl
	bit 3, e
	jr z, .l5f75
	res 0, [hl]
	set 4, [hl]
	ld de, wPlayerFacing
	ld a, [de]
	cpl
	and a, $01
	ld e, a
	ld a, l
	add a, $f6
	ld l, a
	ld [hl], e
	add a, $09
	ld l, a
	res 0, [hl]
	set 1, [hl]
	push hl
	ld a, l
	add a, $f3
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld a, $02
	ldh [hSpawnParam0], a
	ld a, $27
	call SpawnObject
	pop hl
	ld bc, KoinDefeatAnim
	jp SetObjectScript
.l5f75:
	ret

; absolute value of a
Abs:
	bit 7, a
	ret z
	cpl
	inc a
	ret

; object animation script, sprite $17
KoinAnim:
	anim_sprite SPR_KOIN
	anim_velocity $00, $00
	frame 0, 3
	anim_end

; object animation script
KoinDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 10, 5
	frame 11, 5
	frame 12, 5
	frame 13, 5
	anim_velocity $ec, $0a
	frame 14, 3
	anim_end

; type $33: monkey (Minky in the ending cast list)
MinkyInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	inc c
	push hl
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	pop hl
	ld bc, MinkyAnim
	jp SetObjectScript

; unreachable
UnusedRet3:
	ret

; type $33: throws an acorn
MinkyUpdate:
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	inc a
	ld [hl+], a
	dec a
	and a, b
	ret nz
	ld bc, wPlayerPhysics
	ld a, [bc]
	bit 2, a
	ret z
	ld a, e
	add a, $09
	ld l, a
	ld h, d
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	dec de
	dec de
	dec de
	dec de
	ld a, l
	add a, $00
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	ld a, $36
	call SpawnObject
	ld bc, MinkyThrowAnim
	jp SetObjectScript

; unreachable
UnusedRet4:
	ret

; object animation script, sprite $13
MinkyAnim:
	anim_sprite SPR_MINKY
	anim_velocity $00, $00
	frame 1, 3
	anim_end

; object animation script
MinkyThrowAnim:
	frame 2, 4
	frame 3, 4
	frame 0, 4
	anim_jump MinkyAnim

; object animation script, sprite $13
MinkyCastAnim:
	anim_sprite SPR_MINKY
	frame 2, 4
	frame 3, 4
	frame 0, 4
	anim_jump MinkyCastAnim

; type $34: vertically moving object, sprite $19 (Minky Mischief and Simian Shimmy)
VerticalMoverInit:
	ld h, d
	ld l, e
	ld de, VerticalMoverAnim
	call InitVerticalPatrol
	ld a, l
	and a, $e0
	add a, $13
	ld l, a
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ld c, $0d
	jp SetObjectHitType

; type $34: vertical patrol
VerticalMoverUpdate:
	ld h, d
	ld l, e
	jp UpdateVerticalPatrol

; object animation script, sprite $19
VerticalMoverAnim:
	anim_state $80
	anim_sprite SPR_VERTICAL_MOVER

VerticalMoverAnim_Loop:
	frame 0, 3
	anim_jump VerticalMoverAnim_Loop

; type $35: acorn thrown by Minky
MinkyAcornInit:
	ld h, d
	ld l, e
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	ld a, e
	add a, $15
	ld l, a
	xor a, a
	ld [hl-], a
	ld a, [bc]
	bit 0, a
	ld a, $28
	jr z, .l603a
	ld a, $d8
.l603a:
	ld [hl-], a
	dec l
	ld [hl-], a
	ld a, e
	add a, $13
	ld l, a
	xor a, a
	ld [hl+], a
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	add a, $04
	ld l, a
	ld h, $c2
	ld a, $14
	ld [hl], a
	pop hl
	ld c, $04
	call SetObjectHitType
	ld bc, SquawksEggAnim
	jp SetObjectScript

; type $35: flies; breaks on contact
MinkyAcornUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l60a4
	ld a, [wDE9E]
	bit 0, a
	jp z, .l6077
	ld a, e
	add a, $13
	ld l, a
	inc [hl]
.l6077:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l60a4
	res 0, [hl]
	ld a, e
	add a, $12
	ld l, a
	xor a, a
	ld [hl], a
	ld a, e
	add a, $14
	ld l, a
	ld a, [hl]
	dec a
	cpl
	sra a
	sra a
	ld [hl], a
	ld c, $00
	call SetObjectHitType
	ld a, $1a
	ld [wSfxRequest2], a
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
.l60a4:
	ld a, [wObjectExtraPtr]
	add a, $04
	ld c, a
	ld b, $c2
	ld a, [bc]
	and a, a
	ret nz
	ld bc, RemoveShotAnim
	jp SetObjectScript

; type $37: Lurchin guided at the player by Barbos
BarbosHomingLurchinInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld c, $05
	call SetObjectHitType
	ld bc, HomingLurchinAnim
	jp SetObjectScript

; type $37: homes using $DF8B/$DF8C
BarbosHomingLurchinUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	xor a, a
	ld [wBossVulnerable], a
	ld a, [wMenuState8E]
	and a, a
	jr z, .l60dd
	ld c, $00
	jp SetObjectHitType
.l60dd:
	ld a, [wShopScriptPtr]
	and a, a
	jp z, .l60eb
	dec a
	ld [wShopScriptPtr], a
	jp .l6160
.l60eb:
	ld a, [hl]
	cp a, $03
	ret z
	cp a, $01
	jp nz, .l6140
	ld a, e
	add a, $0e
	ld l, a
	ld a, [hl]
	ld c, $02
	and a, $0f
	cp a, $02
	jr nc, .l6103
	ld c, $05
.l6103:
	call SetObjectHitType
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	ld a, $1a
	ld [wSfxRequest2], a
	ld a, [wPlayerPhysics]
	bit 4, a
	ret z
	ld a, e
	add a, $1f
	ld l, a
	ld a, $03
	ld [hl], a
	ld a, e
	add a, $12
	ld l, a
	ld c, $3c
	ld a, [wDF10]
	bit 7, a
	jp z, .l612f
	ld c, $c4
.l612f:
	ld [hl], c
	ld a, l
	add a, $02
	ld l, a
	ld [hl], c
	ld c, $0d
	call SetObjectHitType
	ld bc, HomingLurchinHitAnim
	jp SetObjectScript
.l6140:
	cp a, $02
	jp nz, .l6152
	ld a, $ff
	ld [wShopScriptPtr], a
	xor a, a
	ld [hl], a
	ld bc, HomingLurchinAnim
	jp SetObjectScript
.l6152:
	ld a, $01
	ld [hl], a
	ld bc, HomingLurchinOpenAnim
	call SetObjectScript
	ld c, $02
	jp SetObjectHitType
.l6160:
	ld c, $05
	call SetObjectHitType
	ld a, e
	swap a
	and a, $0e
	push de
	ld c, a
	ld b, $00
	ld hl, hObjectDistances
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	ld a, [wBossShotSpeed]
	ld c, a
	ld a, [de]
	bit 7, a
	ld a, c
	jr nz, .l6180
	cpl
.l6180:
	ld b, a
	inc e
	ld a, [de]
	bit 7, a
	ld a, c
	jr nz, .l6189
	cpl
.l6189:
	ld c, a
	ld a, l
	add a, $12
	ld l, a
	ld a, b
	ld [hl+], a
	ld [hl], c
	push hl
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	res 0, [hl]
	pop hl
	ld a, [wShopScriptPtr]
	cp a, $3c
	ret nc
	dec l
	ld a, [hl]
	sra a
	ld [hl+], a
	ld a, [hl]
	sra a
	ld [hl], a
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	res 5, [hl]
	ld a, [wShopScriptPtr]
	and a, $04
	ret z
	set 5, [hl]
	ret

; object animation script, sprite $0D
HomingLurchinAnim:
	anim_state $80
	anim_sprite SPR_LURCHIN
	frame 0, 3
	anim_end

; object animation script
HomingLurchinOpenAnim:
	anim_velocity $00, $00
	anim_setloop $03

HomingLurchinOpenAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 7, 6
	frame 6, 6
	frame 5, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_loop HomingLurchinOpenAnim_Loop
	anim_state $82
	anim_end

; object animation script
HomingLurchinHitAnim:
	anim_end

; type $56: Lurchin fired in a straight line by Barbos; arguments: X and Y speed
BarbosLurchinShotInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld a, e
	add a, $12
	ld l, a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl], a
	ld c, $05
	call SetObjectHitType
	ld bc, LurchinShotAnim
	jp SetObjectScript

; type $56: nothing
BarbosLurchinShotUpdate:
	ret

; object animation script, sprite $0D
LurchinShotAnim:
	anim_state $80
	anim_sprite SPR_LURCHIN
	frame 0, 3
	anim_end

; type $36: platform that breaks when stood on
CrumblingPlatformInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	ld c, $08
	call SetObjectHitType
	ld bc, CrumblingPlatformAnim
	jp SetObjectScript

; type $36: waits for the player
CrumblingPlatformUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	bit 0, [hl]
	ret nz
	ld a, e
	add a, $0f
	ld l, a
	ld a, [hl]
	cp a, $6f
	jp nz, .l6223
.l6223:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	ld bc, CrumblingPlatformBreakAnim
	jp SetObjectScript

; object animation script, sprite $1A
CrumblingPlatformAnim:
	anim_sprite SPR_CRUMBLING_PLATFORM
	anim_velocity $00, $00
	anim_state $80
	frame 0, 3
	anim_end

; object animation script, sprite $6F
CrumblingPlatformBreakAnim:
	anim_state $81
	frame 1, 6
	frame 1, 6
	frame 2, 6
	frame 2, 6
	anim_velocity $00, $14
	frame 3, 6
	frame 3, 6
	frame 4, 6
	frame 4, 6
	frame 5, 6
	frame 5, 6
	anim_sprite SPR_BLANK
	anim_velocity $3c, $3c
	frame 0, 6
	frame 0, 6
	anim_end

; type $38: rocket barrel; argument = fuel in frames
BoosterBarrelInit:
	push de
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	xor a, a
	ld [hl+], a
	pop hl
	ld a, l
	add a, $16
	ld l, a
	ld a, $a8
	ld [hl], a
	ld bc, BoosterBarrelAnim
	jp SetObjectScript

; type $38: flight and steering
BoosterBarrelUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	cp a, $02
	jr z, .l62c8
	ld a, l
	add a, $f4
	ld l, a
	ld a, [hl]
	and a, a
	jp nz, .l628d
	ld a, $d8
	ld [hl], a
	ld bc, BoosterBarrelFlyAnim
	jp SetObjectScript
.l628d:
	ld de, wDF05
	ld a, l
	add a, $f6
	ld l, a
	ld a, [hl+]
	ld [de], a
	inc e
	ld a, [hl+]
	ld [de], a
	inc e
	ld a, [hl+]
	ld [de], a
	inc e
	ld a, [hl+]
	ld [de], a
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld e, a
	ld d, $c2
	ld a, [de]
	and a, a
	ret z
	dec a
	ld [de], a
	and a, a
	ret nz
	ld a, l
	and a, $e0
	add a, $15
	ld l, a
	xor a, a
	ld [hl], a
	ld a, l
	add a, $fe
	ld l, a
	xor a, a
	ld [hl], a
	ld a, l
	add a, $0c
	ld l, a
	ld a, $02
	ld [hl], a
	ret
.l62c8:
	ld a, l
	and a, $e0
	add a, $15
	ld l, a
	ld a, [hl]
	and a, a
	ret nz
	ld a, l
	add a, $fe
	ld l, a
	ld a, $32
	ld [hl], a
	ld b, $00
	ld c, $e7
	ld a, $0f
	ld [wTemp], a
	call LaunchPlayer
	ret

; object animation script, sprite $1B
BoosterBarrelAnim:
	anim_sprite SPR_BOOSTER_BARREL
	anim_velocity $00, $00

BoosterBarrelAnim_Loop:
	frame 0, 5
	frame 1, 5
	anim_jump BoosterBarrelAnim_Loop

; object animation script
BoosterBarrelFlyAnim:
	frame 2, 5
	frame 3, 5
	anim_jump BoosterBarrelFlyAnim

; type $39: barrel steered left and right between two bounds
SteerableBarrelInit:
	ld h, d
	ld l, e
	push de
	inc bc
	inc bc
	ld a, [wSpawnBlockX]
	ld [wTemp], a
	call StoreBarrelBounds
	ld bc, SteerableBarrelAnim
	call SetObjectScript
	ld a, [wObjectExtraPtr]
	add a, $a0
	ld l, a
	ld h, $c2
	xor a, a
	ld [hl+], a
	ld [hl+], a
	pop hl
	ld a, l
	add a, $16
	ld l, a
	ld a, $a8
	ld [hl], a
	ret

; type $39: follows the player between the bounds
SteerableBarrelUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	cp a, $02
	jp z, .l633d
	ld a, l
	add a, $ea
	ld l, a
	ld d, [hl]
	inc l
	ld e, [hl]
	ld a, [wDF10]
	ld b, a
	ld c, $e2
	xor a, a
	ld [wTemp], a
	jp LaunchPlayer
.l633d:
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	ld a, [wDF11]
	bit 7, a
	jp nz, .l634e
	ld a, $a8
	ld [hl], a
.l634e:
	ld a, l
	add a, $f3
	ld l, a
	ld de, wDF05
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld d, [hl]
	inc l
	ld e, [hl]
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	push bc
	ld a, [wObjectExtraPtr]
	add a, $06
	ld c, a
	ld b, $c2
	ld a, [bc]
	cp a, e
	jp c, .l6389
	pop bc
	jp .l638e
.l6389:
	inc bc
	ld a, [bc]
	cp a, e
	pop bc
	ret nc
.l638e:
	ld d, $00
	ld b, d
	sla a
	rl d
	sla a
	rl d
	sla a
	rl d
	sla a
	rl d
	sla a
	rl d
	ld e, a
	ld a, $1f
	add a, e
	ld e, a
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld [hl], d
	inc l
	ld [hl], e
	ret

; object animation script, sprite $1C
SteerableBarrelAnim:
	anim_sprite SPR_STEERABLE_BARREL
	anim_velocity $00, $00
	frame 0, 3

EmptyAnim03:
	anim_end

; put the player at an object and set launch speeds
LaunchPlayer:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $02
	ld [hl], a
	ld a, [wObjectExtraPtr]
	inc a
	ld e, a
	ld d, $c2
	ld a, [de]
	ld e, a
	add a, a
	add a, e
	ld e, a
	ld d, $00
	ld hl, BarrelLaunchPresets
	add hl, de
	ld d, h
	ld e, l
	ld hl, wDF13
	ld a, $98
	ld [hl], a
	ld l, $1a
	res 2, [hl]
	ld l, $29
	set 0, [hl]
	ld l, $25
	inc de
	ld a, $1e
	ld [hl+], a
	ld a, [wTemp]
	ld [hl+], a
	ld l, $0e
	xor a, a
	ld [hl+], a
	ld a, c
	sub a, $46
	ld [hl+], a
	xor a, a
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld l, $12
	set 1, [hl]
	ld a, $03
	ld [wSfxRequest4], a
	ret

; type $3a: spinning Kremling
KopterInit:
	ld h, d
	ld l, e
	push bc
	ld c, $03
	call SetObjectHitType
	ld bc, KopterAnim
	call SetObjectScript
	pop bc
	ld a, l
	and a, $e0
	add a, $12
	ld l, a
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $15
	ld l, a
	ld a, [bc]
	ld [hl+], a
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	set 0, [hl]
	res 1, [hl]
	ret

; type $3a: vertical flight
KopterUpdate:
	ld h, d
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	jr z, .l6455
	ld a, e
	add a, $17
	ld l, a
	set 0, [hl]
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	set 1, [hl]
	ld c, $00
	call SetObjectHitType
	ld bc, KopterDefeatAnim
	jp SetObjectScript
.l6455:
	ld bc, KopterDefeatAnim
	call CheckObjectDefeated
	ret

; object animation script, sprite $1D
KopterAnim:
	anim_state $80
	anim_sprite SPR_KOPTER

KopterAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6

KopterAnim_Start:
	frame 3, 6
	frame 4, 6
	frame 5, 6
	anim_jump KopterAnim_Loop

; object animation script
KopterDefeatAnim:
	anim_yvel $bd
	anim_xvel $dd
	frame 6, 4

KopterDefeatAnim_Start:
	frame 7, 4
	frame 8, 4
	frame 9, 4
	anim_velocity $ec, $0a
	frame 10, 3
	anim_end

; type $3c: bomb throwing Kremling in a barrel
KuchukaInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld c, $00
	call SetObjectHitType
	ld bc, KuchukaAnim
	jp SetObjectScript

; type $3c: throws a KuchukaBomb
KuchukaUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	xor a, a
	ld [hl], a
	ld a, e
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	dec de
	dec de
	dec de
	ld a, $3e
	jp SpawnObject

; unreachable
UnusedRet5:
	ret

; object animation script, sprite $1F
KuchukaAnim:
	anim_state $80
	anim_sprite SPR_KUCHUKA
	anim_velocity $00, $00

KuchukaAnim_Loop:
	frame 0, 5
	frame 1, 5
	frame 2, 5
	frame 3, 5
	frame 4, 5
	anim_state $81
	frame 5, 5
	frame 6, 5
	frame 7, 5
	frame 0, 5
	anim_setloop $08

KuchukaAnim_Loop2:
	anim_wait $03
	anim_wait $03
	anim_wait $03
	anim_loop KuchukaAnim_Loop2
	anim_jump KuchukaAnim_Loop

; type $54: bomb in the K. Rool fight
KRoolBombInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 1, [hl]
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld d, a
	inc bc
	ld a, e
	add a, $12
	ld l, a
	ld a, [bc]
	bit 0, d
	jr z, .l64f0
	cpl
	inc a
.l64f0:
	ld [hl+], a
	ld a, $1f
	ld [hl+], a
	ld a, $d8
	inc l
	ld [hl], a
	ld c, $05
	call SetObjectHitType
	ld bc, KRoolBombAnim
	jp SetObjectScript

; type $54: explodes
KRoolBombUpdate:
	ld h, d
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	ret z
	xor a, a
	ld [hl], a
	ld a, e
	add a, $14
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld a, $12
	ld [wSfxRequest4], a
	ld bc, BombExplodeAnim
	jp SetObjectScript

; type $3d: bomb thrown by Kuchuka
KuchukaBombInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 1, [hl]
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld c, $05
	call SetObjectHitType
	ld bc, KuchukaBombAnim
	jp SetObjectScript

; type $3d: explodes
KuchukaBombUpdate:
	ld h, d
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	ret z
	xor a, a
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	ld a, e
	add a, $14
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld a, $12
	ld [wSfxRequest4], a
	ld bc, BombExplodeAnim
	jp SetObjectScript

; object animation script, sprite $20
KuchukaBombAnim:
	anim_sprite SPR_BOMB
	frame 0, 3
	anim_yvel $bd
	anim_xvel $dd
	anim_wait $03
	anim_wait $03
	anim_velocity $ec, $0a
	anim_end

; object animation script
BombExplodeAnim:
	anim_velocity $00, $00
	anim_jump PuffAnim

; object animation script, sprite $20
KRoolBombAnim:
	anim_sprite SPR_BOMB
	frame 0, 3
	anim_wait $03
	anim_wait $03
	anim_end

; type $3f: barrel cannon that disappears every other 64 frames
BlinkingBarrelCannonInit:
	xor a, a
	ld [wTemp2], a
	ld h, d
	ld a, e
	add a, $0e
	ld l, a
	xor a, a
	ld [hl], a
	ld a, [bc]
	bit 7, a
	jp nz, .l6591
	ld [hl], a
	jp .l659c
.l6591:
	ld a, $01
	ld [wTemp2], a
	inc c
	ld a, [bc]
	dec c
	ld [wShopScriptPtr], a
.l659c:
	push de
	inc bc
	inc bc
	ld a, [wSpawnBlockX]
	ld [wTemp], a
	call StoreBarrelBounds
	ld bc, BlinkingCannonAnim
	call SetObjectScript
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld a, [wTemp2]
	ld [hl+], a
	ld a, [wShopScriptPtr]
	ld [hl], a
	pop hl
	ld a, l
	add a, $16
	ld l, a
	ld a, $a8
	ld [hl], a
	ld a, [wDE9E]
	ld [wRandomSeed], a
	call SeedRandom
	ret

; type $3f: blinking, random direction, firing
BlinkingBarrelCannonUpdate:
	ld hl, wType5ObjectCount
	ld a, [hl]
	and a, a
	jp z, .l65e0
	dec [hl]
.l65e0:
	ld a, [wDE9E]
	and a, $7f
	cp a, $20
	jp nz, .l660f
	ld a, e
	srl a
	srl a
	add a, $a2
	ld l, a
	ld h, $c2
	ld a, [hl]
	and a, a
	jp z, .l660f
	inc l
	ld c, [hl]
	ld h, d
	ld a, e
	add a, $0e
	ld l, a
	call Random
	sra a
	and a, $07
	ld b, $66
	add a, $b5
	add a, c
	ld c, a
	ld a, [bc]
	ld [hl], a
.l660f:
	ld h, d
	ld a, e
	add a, $17
	ld l, a
	res 5, [hl]
	ld a, [wDE9E]
	bit 6, a
	jp nz, .l6620
	set 5, [hl]
.l6620:
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jp z, .l6694
	cp a, $02
	jp z, .l6694
	push hl
	ld b, h
	ld a, l
	add a, $ea
	ld c, a
	ld hl, wDF05
	ld e, $04
.l6639:
	ld a, [bc]
	inc c
	ld [hl+], a
	dec e
	jr nz, .l6639
	pop hl
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld d, [hl]
	inc l
	ld e, [hl]
	ld a, [wDF10]
	ld b, a
	ld c, $e2
	ld a, $14
	ld [wTemp], a
	push hl
	call LaunchPlayer
	pop hl
	call GetDirectionVelocity
	push bc
	ld hl, wPlayerTargetXVel
	sra b
	sra c
	ld l, $0e
	ld a, b
	ld [hl+], a
	ld a, c
	sub a, $46
	ld [hl+], a
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	ld l, $25
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, [de]
	inc de
	ld [hl+], a
	ld a, $1e
	ld [wType5ObjectCount], a
	ld l, $1a
	res 2, [hl]
	ld l, $29
	set 0, [hl]
	ld l, $25
	pop bc
	ld a, b
	swap a
	sla a
	swap a
	and a, $01
	ld l, $09
	ld [hl], a
.l6694:
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	ld c, $00
	ld a, [wDE9E]
	bit 6, a
	jp z, .l66ad
	ld a, [wType5ObjectCount]
	and a, a
	jp nz, .l66ad
	ld c, $a8
.l66ad:
	ld [hl], c
	ret

; object animation script
BlinkingCannonAnim:
	db $82, $00, $00, $81, $21, $95

; 5 sets of 8 cannon directions (0-15), picked at random; set offset comes from the object data
RandomCannonDirections:
	db $00, $02, $04, $06, $08, $0a, $0c, $0e, $00, $00, $00, $02, $02, $0e, $0e, $08
	db $04, $04, $04, $02, $02, $06, $06, $0c, $08, $08, $08, $0a, $0a, $06, $06, $00
	db $0c, $0c, $0c, $0a, $0a, $0e, $0e, $04

; type $3e: cannon Kremling
BazukaInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld c, $08
	call SetObjectHitType
	ld bc, BazukaAnim
	jp SetObjectScript

; unreachable
UnusedRet6:
	ret

; type $3e: fires a BazukaBarrel; can be stood on
BazukaUpdate:
	ld c, $08
	ld h, d
	ld a, e
	add a, $0e
	ld l, a
	ld a, [hl]
	and a, $07
	cp a, $03
	jr nz, .l6700
	ld c, $06
.l6700:
	call SetObjectHitType
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret z
	xor a, a
	ld [hl], a
	ld a, $12
	ld [wSfxRequest4], a
	ld a, e
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	ld h, d
	ld l, e
	ld d, $00
	ld e, $14
	add hl, de
	ld d, h
	ld e, l
	ld a, $41
	jp SpawnObject

; unreachable
UnusedRet7:
	ret

; object animation script, sprite $2E
BazukaAnim:
	anim_state $80
	anim_sprite SPR_BAZUKA
	anim_velocity $00, $00

BazukaAnim_Loop:
	anim_state $81
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 5, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_setloop $02

BazukaAnim_Loop2:
	anim_wait $03
	anim_wait $03
	anim_wait $03
	anim_loop BazukaAnim_Loop2
	anim_jump BazukaAnim_Loop

; type $40: barrel fired by Bazuka
BazukaBarrelInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	res 1, [hl]
	ld c, $03
	call SetObjectHitType
	ld bc, BazukaBarrelAnim
	jp SetObjectScript

; type $40: flies; breaks on contact
BazukaBarrelUpdate:
	ld h, d
	ld a, e
	add a, $19
	ld l, a
	ld a, [hl]
	and a, a
	jp nz, .l6782
	ld bc, BarrelBreakAnim
	call CheckObjectDefeated
	ret
.l6782:
	ld a, $12
	ld [wSfxRequest4], a
	ld c, $00
	call SetObjectHitType
	ld bc, BarrelBreakAnim
	jp SetObjectScript

; object animation script, sprite $6A
BazukaBarrelAnim:
	anim_sprite SPR_WOODEN_BARREL
	anim_velocity $28, $00

BazukaBarrelAnim_Loop:
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	anim_jump BazukaBarrelAnim_Loop

; type $41: Wrinkly Kong in her save cave
WrinklyInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, $00
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld bc, WrinklyAnim
	jp SetObjectScript

; type $41: nothing (shared with types 47 and 48)
WrinklyUpdate:
	ret

; object animation script, sprite $2F
WrinklyAnim:
	anim_sprite SPR_WRINKLY
	anim_velocity $00, $00

WrinklyAnim_Loop:
	anim_setloop $08

WrinklyAnim_Loop2:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	anim_loop WrinklyAnim_Loop2
	anim_setloop $03

WrinklyAnim_Loop3:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	anim_loop WrinklyAnim_Loop3
	anim_jump WrinklyAnim_Loop

; type $55: Baron K. Roolenstein in the dialogue after the last boss
BaronKRoolensteinInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, $01
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld bc, KRoolensteinTalkAnim
	jp SetObjectScript

; type $55: flies off when $DF9D is set
BaronKRoolensteinUpdate:
	ld h, d
	ld l, e
	ld a, [wScreenFlashes]
	and a, a
	ret z
	ld a, e
	add a, $13
	ld l, a
	ld a, $ec
	ld [hl], a
	ld a, e
	add a, $0b
	ld l, a
	bit 7, [hl]
	ret z
	ld a, $01
	ld [wShopDone], a
	ret

; object animation script, sprite $69
KRoolensteinTalkAnim:
	anim_sprite SPR_BARON_K_ROOLENSTEIN
	anim_velocity $00, $00

KRoolensteinTalkAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 3, 6
	frame 3, 6
	frame 3, 6
	frame 3, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_jump KRoolensteinTalkAnim_Loop

; type $47: shopkeeper bear
BearInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, $00
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld bc, BearAnim
	jp SetObjectScript

; object animation script, sprite $45
BearAnim:
	anim_sprite SPR_BEAR
	anim_velocity $00, $00
IF _JAPANESE
	frame 0, 3
	anim_end
ENDC

BearAnim_Loop:
	anim_setloop $08

BearAnim_Loop2:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_loop BearAnim_Loop2
	anim_setloop $03

BearAnim_Loop3:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 3, 3
	frame 2, 3
	frame 1, 3
	anim_loop BearAnim_Loop3
	anim_jump BearAnim_Loop

; type $48: idle Dixie (never spawned)
IdleDixieInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	ld a, $01
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld bc, IdleDixieAnim
	jp SetObjectScript

; object animation script, sprite $24
IdleDixieAnim:
	anim_velocity $00, $00
	anim_sprite SPR_DIXIE_24

IdleDixieAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_setloop $0a

IdleDixieAnim_Loop2:
	frame 0, 6
	anim_loop IdleDixieAnim_Loop2
	anim_jump IdleDixieAnim_Loop

; type $42: Dixie as the file select cursor
FileSelectCursorInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	xor a, a
	ld [hl], a
	ld a, [wGameBeaten]
	and a, a
	jr nz, .l6887
	ld a, $01
	ld [hl], a
.l6887:
	ld a, e
	add a, $0c
	ld l, a
	ld a, [wGameBeaten]
	and a, a
	jr z, .l6895
	ld c, $6e
	jr .l68a4
.l6895:
	ldh a, [hSaveFileOffset]
	ld c, $72
	and a, a
	jr nz, .l689e
	ld c, $22
.l689e:
	cp a, $50
	jr nz, .l68a4
	ld c, $4a
.l68a4:
	ld [hl], c
	ld bc, CursorDixieAnim
	jp SetObjectScript

; type $42: moves between the files; sets hSaveFileOffset
FileSelectCursorUpdate:
	ld a, [wGameBeaten]
	and a, a
	ret nz
	ld bc, sA350
	ldh a, [hSaveFileOffset]
	and a, a
	jr z, .l68c2
	ld bc, sA383
	cp a, $50
	jr z, .l68c2
	ld bc, sA3B6
.l68c2:
	ld hl, wTimeAttackSavePtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld h, d
	ld a, e
	add a, $0c
	ld l, a
	ld a, [wDEA2]
	ld b, a
	ld a, [wPartnerIconDirty]
	and a, a
	jr z, .l68d9
	ld b, $00
.l68d9:
	ldh a, [hSaveFileOffset]
	and a, a
	jr z, .l68e6
	bit 6, b
	jr z, .l68e6
	sub a, $50
	jr .l68f2
.l68e6:
	cp a, $a0
	jr z, .l68f2
	bit 7, b
	jr z, .l68f2
	add a, $50
	jr .l68f2
.l68f2:
	ldh [hSaveFileOffset], a
	ld c, $72
	and a, a
	jr nz, .l68fb
	ld c, $22
.l68fb:
	cp a, $50
	jr nz, .l6901
	ld c, $4a
.l6901:
	ld a, [hl]
	cp a, c
	ret z
	jr c, .l6909
	dec [hl]
	dec [hl]
	ret
.l6909:
	inc [hl]
	inc [hl]
	ret

; object animation script, sprite $24
CursorDixieAnim:
	anim_sprite SPR_DIXIE_24

CursorDixieAnim_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_jump CursorDixieAnim_Loop

; type $43: water shot by Ellie
EllieWaterShotInit:
	ld h, d
	ld l, e
	ld a, e
	add a, $16
	ld l, a
	set 1, [hl]
	set 0, [hl]
	ld a, e
	add a, $0d
	ld l, a
	ld a, [wPlayerFacing]
	ld [hl], a
	ld a, e
	add a, $15
	ld l, a
	ld a, [wForwardInput]
	ld b, $d3
	bit 6, a
	jp z, .l6940
	ld b, $ab
	jp .l694a
.l6940:
	bit 7, a
	jp z, .l694a
	ld b, $00
	jp .l694a
.l694a:
	ld a, b
	ld [hl-], a
	ld a, [wDF10]
	ld b, a
	ld a, [wPlayerFacing]
	bit 0, a
	ld a, $28
	jr z, .l695b
	ld a, $d8
.l695b:
	add a, b
	ld [hl-], a
	dec l
	ld [hl-], a
	push hl
	ld a, e
	and a, $e0
	srl a
	srl a
	add a, $a0
	add a, $04
	ld l, a
	ld h, $c2
	ld a, $14
	ld [hl], a
	pop hl
	ld c, $0d
	call SetObjectHitType
	ld bc, WaterShotAnim
	jp SetObjectScript

; type $43: flies; ends on contact
EllieWaterShotUpdate:
	ld h, d
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	jr nz, .l69c0
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	jp z, .l6995
	ld bc, SquawksEggRemove
	jp SetObjectScript
.l6995:
	ld a, e
	add a, $17
	ld l, a
	bit 0, [hl]
	jr z, .l69c0
	res 0, [hl]
	ld a, e
	add a, $12
	ld l, a
	xor a, a
	ld a, e
	add a, $14
	ld l, a
	ld a, [hl]
	dec a
	cpl
	sra a
	sra a
	ld c, $00
	call SetObjectHitType
	ld a, $1a
	ld [wSfxRequest2], a
	ld a, e
	add a, $1f
	ld l, a
	ld a, $01
	ld [hl], a
.l69c0:
	ld a, [wObjectExtraPtr]
	add a, $04
	ld c, a
	ld b, $c2
	ld a, [bc]
	and a, a
	ret nz
	ld bc, RemoveShotAnim
	jp SetObjectScript

; object animation script, sprite $31
WaterShotAnim:
	anim_sprite SPR_ELLIE_WATER_SHOT
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	frame 4, 4
	frame 5, 4
	frame 6, 4
	frame 7, 4
	frame 8, 4
	frame 9, 4
	frame 10, 4
	frame 11, 4
	anim_despawn

; type $44: flying gunner
KarbineInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	push hl
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl+], a
	pop hl
	ld bc, KarbineAnim
	jp SetObjectScript

; unreachable
UnusedRet8:
	ret

; type $45: Karbine that follows the player vertically
KarbineFollowerUpdate:
	push de
	ld a, e
	swap a
	and a, $0e
	ld c, a
	ld b, $00
	ld hl, hFFB8
	add hl, bc
	ld a, [hl+]
	add a, $14
	jr nc, .l6a13
	ld a, $7f
.l6a13:
	ld [wTemp], a
	ld a, e
	add a, $13
	ld l, a
	ld h, d
	ld a, [wTemp]
	ld c, $ec
	bit 7, a
	jp z, .l6a27
	ld c, $14
.l6a27:
	ld a, c
	ld [hl], a
	pop de

; type $44: shoots fireballs
KarbineUpdate:
	push de
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	inc a
	ld [hl+], a
	dec a
	pop hl
	and a, b
	ret nz
	ld a, l
	add a, $09
	ld l, a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld a, [hl+]
	ld e, a
	inc de
	inc de
	inc de
	inc de
	push hl
	ld a, $47
	call SpawnObject
	pop hl
	ld bc, KarbineFireAnim
	jp SetObjectScript

; object animation script, sprite $34
KarbineAnim:
	anim_sprite SPR_KARBINE
	anim_velocity $00, $00

KarbineAnim_Loop:
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	anim_jump KarbineAnim_Loop

; object animation script, sprite $34
KarbineFireAnim:
	anim_sprite SPR_KARBINE
	frame 4, 4
	frame 5, 4
	frame 6, 4
	frame 7, 4
	frame 6, 4
	frame 5, 4
	frame 4, 4
	anim_jump KarbineAnim

; type $46: fireball shot by Karbine
KarbineFireballInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	set 0, [hl]
	set 1, [hl]
	ld bc, KarbineFireballAnim
	jp SetObjectScript

; type $46: flies
KarbineFireballUpdate:
	ld h, d
	ld a, e
	add a, $0e
	ld l, a
	ld a, [hl]
	ld c, $00
	and a, $0f
	cp a, $07
	jp nc, .l6a9a
	ld c, $05
	cp a, $03
	jp nc, .l6a9a
	ld c, $00
.l6a9a:
	call SetObjectHitType
	ld a, e
	add a, $19
	ld l, a
	bit 0, [hl]
	ret z
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	ld a, e
	add a, $13
	ld l, a
	ld a, $d8
	ld a, e
	add a, $15
	ld l, a
	ld a, $d8
	ld [hl], a
	ret

; object animation script, sprite $44
KarbineFireballAnim:
	anim_sprite SPR_FIREBALL
	anim_velocity $00, $00
	frame 0, 5
	frame 1, 5
	frame 2, 5
	frame 3, 5
	frame 4, 5
	frame 5, 5
	frame 6, 5
	frame 7, 5
	anim_end

; type $50: snowball thrown by Bleak; arguments: X and Y speed
BleakSnowballInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	set 1, [hl]
	ld a, e
	add a, $12
	ld l, a
	ld a, [bc]
	ld [hl+], a
	ld a, $00
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	ld [hl], a
	ld c, $05
	call SetObjectHitType
	ld bc, BleakSnowballAnim
	jp SetObjectScript

; type $50: nothing
BleakSnowballUpdate:
	ret

; object animation script, sprite $44
BleakSnowballAnim:
	anim_sprite SPR_FIREBALL
	frame 5, 3
	anim_end

; type $49: shop or bonus prize: 0 bananas, 1 life, 2 bear coin, 3 DK coin, $0A watch
RewardItemInit:
	xor a, a
	ld [wDE81], a
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	ld a, e
	add a, $1f
	ld l, a
	ld a, [bc]
	ld [hl], a
	cp a, $0a
	jr nz, .l6b04
	ld a, $04
.l6b04:
	sla a
	ld e, a
	ld d, $00
	push hl
	ld hl, RewardScripts
	add hl, de
	ld b, [hl]
	inc hl
	ld c, [hl]
	pop hl
	jp SetObjectScript
IF _US || _REVA

; 5 big-endian script pointers: bananas, life, bear coin, DK coin, watch
RewardScripts:
	db $46, $61, $6b, $b8, $4b, $97, $4b, $92, $6b, $b3
ELIF _PROTO

RewardScripts:
	db $46, $6b, $6b, $b8, $4b, $9c, $4b, $97, $6b, $b3
ELIF _JAPANESE

RewardScripts:
	db $46, $61, $6b, $ba, $4b, $97, $4b, $92, $6b, $b5
ENDC

; type $49: flies to the counter and is added there
RewardItemUpdate:
	ld h, d
	ld a, e
	add a, $0a
	ld l, a
	ld a, [hl]
	cp a, $32
	ret nc
	ld a, e
	add a, $1f
	ld l, a
	ld a, [hl]
	push af
	ld a, $04
	ld [hl], a
	pop af
	and a, a
	jr z, .l6b82
	cp a, $01
	jr z, .l6b9e
	cp a, $02
	jr z, .l6ba6
	cp a, $03
	jr z, .l6b69
	cp a, $0a
	jr z, .l6b50
	ld a, $01
	ld [wDE81], a
	ld bc, RemoveObjectAnim
	jp SetObjectScript
.l6b50:
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sShopFlags
	add hl, de
	ld a, $0a
	ld [$0000], a
	set 6, [hl]
	xor a, a
	ld [$0000], a
	ld hl, hFFB6
	inc [hl]
	ret
.l6b69:
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sShopFlags
	add hl, de
	ld a, $0a
	ld [$0000], a
	set 1, [hl]
	xor a, a
	ld [$0000], a
	ld hl, hFFB5
	jr .l6ba9
.l6b82:
	ld hl, hFFAB
	ld a, [hl]
	cp a, $90
	jr c, .l6b97
	sub a, $90
	ld [hl], a
	ld hl, hFFAA
	ld a, [hl]
	inc a
	jr z, .l6bb2
	ld [hl], a
	jr .l6bb2
.l6b97:
	add a, $0a
	daa
	ld [hl], a
	jp .l6bb2
.l6b9e:
	ld hl, hFFAA
	ld a, [hl]
	inc a
	ret z
	ld [hl], a
	ret
.l6ba6:
	ld hl, hFFB3
.l6ba9:
	ld a, [hl]
	cp a, $99
	jr z, .l6bb2
	add a, $01
	daa
	ld [hl], a
.l6bb2:
	ret
	anim_sprite SPR_WATCH
	anim_jump CoinRewardFlyAnim
	anim_sprite SPR_BALLOON
	anim_yvel $d8
	anim_velocity $00, $28
	anim_xvel $e2

; object animation script
LifeRewardAnim_Loop:
	frame 0, 6
	frame 1, 6
	anim_jump LifeRewardAnim_Loop

; object animation script
RemoveObjectAnim:
	anim_despawn

; type $4b: bouncing shot from Arich
ArichShotInit:
	ld h, d
	ld a, e
	add a, $12
	ld l, a
	ld a, [bc]
	ld [hl+], a
	inc bc
	ld a, [bc]
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	set 0, [hl]
	ld c, $05
	call SetObjectHitType
	ld bc, ArichShotAnim
	jp SetObjectScript

; type $4b: bounces
ArichShotUpdate:
	ld h, d
	ld a, e
	add a, $19
	ld l, a
	bit 1, [hl]
	jp nz, .l6bfd
	bit 0, [hl]
	ret z
	ld a, e
	add a, $15
	ld l, a
	xor a, a
	ld [hl], a
	ld a, e
	add a, $13
	jp .l6c06
.l6bfd:
	ld a, e
	add a, $14
	ld l, a
	xor a, a
	ld [hl], a
	ld a, e
	add a, $12
.l6c06:
	ld l, a
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ret

; object animation script, sprite $50
ArichShotAnim:
	anim_sprite SPR_ARICH_SHOT

ArichShotAnim_Loop:
	frame 0, 4
	frame 1, 4
	frame 2, 4
	frame 3, 4
	anim_jump ArichShotAnim_Loop

; type $4d: flame fired by KAOS (hit type 6: pushes the player away, no damage)
KaosFlameInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	set 0, [hl]
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld c, $06
	call SetObjectHitType
	ld bc, KaosFlameAnim
	jp SetObjectScript

; type $4d: nothing
KaosFlameUpdate:
	ld h, d
	ld l, e
	ret

; object animation script, sprite $65
KaosFlameAnim:
	anim_sprite SPR_KAOS_FLAME
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	anim_despawn

; type $4e: bar that extends from KAOS and retracts (category 8, can be stood on)
KaosBarInit:
	ld h, d
	ld a, e
	add a, $16
	ld l, a
	res 1, [hl]
	set 0, [hl]
	ld a, e
	add a, $0d
	ld l, a
	ld a, [bc]
	ld [hl], a
	ld c, $08
	call SetObjectHitType
	ld bc, KaosBarAnim
	jp SetObjectScript

; type $4e: nothing
KaosBarUpdate:
	ld h, d
	ld l, e
	ret

; object animation script, sprite $66
KaosBarAnim:
	anim_sprite SPR_KAOS_BAR
	frame 3, 6
	frame 3, 6
	frame 2, 6
	frame 2, 6
	frame 1, 6
	frame 1, 6
	frame 0, 6
	frame 0, 6
	frame 1, 6
	frame 1, 6
	frame 2, 6
	frame 2, 6
	frame 3, 6
	frame 3, 6
	anim_despawn

; type $52: electric bolt; arguments: facing, X speed
KRoolLightningInit:
	ld h, d
	ld l, e
	push hl
	ld a, e
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [bc]
	ld [wTemp], a
	inc c
	ld a, [bc]
	ld [wTemp2], a
	pop hl
	ld a, e
	add a, $0d
	ld l, a
	ld a, [wTemp]
	ld c, a
	ld [hl], a
	ld a, e
	add a, $12
	ld l, a
	ld a, [wTemp2]
	bit 0, c
	jr z, .l6c96
	cpl
	inc a
.l6c96:
	ld [hl], a
	ld a, e
	add a, $16
	ld l, a
	res 0, [hl]
	res 1, [hl]
	ld bc, KRoolLightningAnim
	call SetObjectScript
	ld c, $05
	jp SetObjectHitType

; type $52: nothing
KRoolLightningUpdate:
	ret

; object animation script, sprite $6B
KRoolLightningAnim:
	anim_sprite SPR_LIGHTNING

KRoolLightningAnim_Loop:
	frame 0, 3
	frame 1, 3
	anim_jump KRoolLightningAnim_Loop

; type $53: actor of the ending cast parade
CastMemberInit:
	ld h, d
	ld a, e
	add a, $0d
	ld l, a
	set 0, [hl]
	ld bc, InvisibleAnim
	jp SetObjectScript

; type $53: next script from CastScripts each time $C5BA is set
CastMemberUpdate:
	ld h, d
	ld l, e
	ld a, e
	add a, $0d
	ld e, a
	ld c, $80
	ld a, [wClockFrames]
	and a, a
	ret z
	xor a, a
	ld [wClockFrames], a
	push hl
	ld a, $01
	ld [de], a
	ld hl, wCastIndex
	ld a, [hl]
	cp a, $1d
	jr nz, .l6ce0
	ld c, $a0
	xor a, a
	ld [de], a
.l6ce0:
	ld a, e
	add a, $fd
	ld e, a
	ld a, c
	ld [de], a
	ld a, [hl]
	inc [hl]
	sla a
	ld hl, CastScripts
	add a, l
	jr nc, .l6cf1
	inc h
.l6cf1:
	ld l, a
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	pop hl
	jp SetObjectScript
IF _US || _REVA

; 44 big-endian script pointers, one for each line of the ending cast list; headings use InvisibleAnim
CastScripts:
	db $58, $4a, $58, $4a, $58, $4a, $58, $4a, $42, $4d, $43, $9e, $42, $b3, $43, $d5
	db $44, $58, $44, $9a, $4b, $d3, $4c, $2c, $4c, $f1, $4f, $18, $64, $b4, $56, $fe
	db $58, $87, $59, $83, $59, $c8, $5a, $2c, $5b, $16, $5c, $08, $5d, $3b, $5f, $f7
	db $64, $5c, $67, $35, $6a, $5b, $58, $4a, $58, $4a, $6d, $88, $6d, $9b, $6d, $a3
	db $6d, $ad, $6d, $b5, $58, $4a, $58, $4a, $67, $b5, $68, $29, $6d, $51, $6d, $5f
	db "mnm|XJXJ"

; object animation script
CastEllieAnim:
	db $81, $54, $82, $00, $00, $03, $07, $0b, $0f, $0b, $07, $80, $6d, $56

; object animation script
CastEnguardeAnim:
	db $81, $61, $28, $2c, $30, $2c, $34, $00, $04, $08, $0d, $12, $80, $6d, $5f

; object animation script
CastSquitterAnim:
	db $81, $5d, $82, $00, $00, $23, $27, $2b, $2f, $2b, $27, $80, $6d, $73

; object animation script
CastSquawksAnim:
	db $81, $5f, $00, $04, $08, $0c, $10, $14, $18, $80, $6d, $7e
ELIF _PROTO

CastScripts:
	db $58, $4f, $58, $4f, $58, $4f, $58, $4f, $42, $4d, $43, $9e, $42, $b3, $43, $d5
	db $44, $58, $44, $9a, $4b, $d8, $4c, $31, $4c, $f6, $4f, $1d, $64, $b4, $57, $03
	db $58, $8c, $59, $88, $59, $cd, $5a, $31, $5b, $16, $5c, $08, $5d, $3b, $5f, $f7
	db $64, $5c, $67, $35, $6a, $5b, $58, $4f, $58, $4f, $6d, $88, $6d, $9b, $6d, $a3
	db $6d, $ad, $6d, $b5, $58, $4f, $58, $4f, $67, $b5, $68, $29, $6d, $51, $6d, $5f
	db "mnm|XOXO"

; object animation script
CastEllieAnim:
	db $81, $54, $82, $00, $00, $03, $07, $0b, $0f, $0b, $07, $80, $6d, $56

; object animation script
CastEnguardeAnim:
	db $81, $61, $28, $2c, $30, $2c, $34, $00, $04, $08, $0d, $12, $80, $6d, $5f

; object animation script
CastSquitterAnim:
	db $81, $5d, $82, $00, $00, $23, $27, $2b, $2f, $2b, $27, $80, $6d, $73

; object animation script
CastSquawksAnim:
	db $81, $5f, $00, $04, $08, $0c, $10, $14, $18, $80, $6d, $7e
ELIF _JAPANESE

; 44 big-endian script pointers, one for each line of the ending cast list; headings use InvisibleAnim
CastScripts:
	db $58, $4a, $58, $4a, $58, $4a, $58, $4a, $42, $4d, $43, $9e, $42, $b3, $43, $d5
	db $44, $58, $44, $9a, $4b, $d3, $4c, $2c, $4c, $f1, $4f, $18, $64, $b4, $56, $fe
	db $58, $87, $59, $83, $59, $c8, $5a, $2c, $5b, $16, $5c, $08, $5d, $3b, $5f, $f7
	db $64, $5c, $67, $35, $6a, $5d, $58, $4a, $58, $4a, $6d, $8a, $6d, $9d, $6d, $a5
	db $6d, $af, $6d, $b7, $58, $4a, $58, $4a, $67, $b5, $68, $29, $6d, $53, $6d, $61
	db "mpm~XJXJ"

CastEllieAnim:
	db $81, $54, $82, $00, $00, $03, $07, $0b, $0f, $0b, $07, $80, $6d, $58

CastEnguardeAnim:
	db $81, $61, $28, $2c, $30, $2c, $34, $00, $04, $08, $0d, $12, $80, $6d, $61

CastSquitterAnim:
	db $81, $5d, $82, $00, $00, $23, $27, $2b, $2f, $2b, $27, $80, $6d, $75

CastSquawksAnim:
	db $81, $5f, $00, $04, $08, $0c, $10, $14, $18, $80, $6d, $80
ENDC

; object animation script
CastBarbosAnim:
	db $81, $1e, $03, $07, $0b, $0f, $13, $17, $1b, $1f, $1b, $17, $13, $0f, $0b, $07
IF _ENGLISH
	db $80, $6d, $8a

; object animation script
CastBleakAnim:
	db $81, $68, $03, $07, $80, $6d, $9d, $95

; object animation script
CastArichAnim:
	db $81, $4c, $03, $07, $0b, $07, $03, $80, $6d, $a3

; object animation script
CastKaosAnim:
	db $81, $64, $01, $05, $09, $80, $6d, $af
ELIF _JAPANESE
	db $80, $6d, $8c, $81, $68, $03, $07, $80, $6d, $9f, $95

CastArichAnim:
	db $81, $4c, $03, $07, $0b, $07, $03, $80, $6d, $a5, $81, $64, $01, $05, $09, $80
	db $6d, $b1
ENDC

; object animation script
CastKRoolAnim:
	db $81, $69, $03, $07, $0b, $0f, $0f, $0f, $0f, $0f, $0f, $0b, $07, $03, $80, $6d
IF _ENGLISH
	db $b5
ELIF _JAPANESE
	db $b7
ENDC

; states: 0 resting, 1 touched or carried, 2 thrown, 3 broken
HandleCarriedObject:
	ld [wTemp], a
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, [hl]
	cp a, $01
	jr z, UnusedRet9.l6df9
	cp a, $02
	jp z, UnusedRet9.l6f6b
	cp a, $03
	ret z
	ld a, l
	add a, $f3
	ld l, a
	push hl
	ld a, l
	add a, $06
	ld l, a
	ld a, [hl]
	and a, $0f
	ld c, a
	ld b, $00
IF _ENGLISH
	ld hl, $0bd9
ELIF _JPPROTO
	ld hl, $0c0a
ELIF _JP
	ld hl, $0bbb
ENDC
	add hl, bc
	ld a, [hl]
	pop hl
	ld [hl+], a
	inc l
	ld [hl+], a
	ld b, d
	jp StepFrameToward

; unreachable
UnusedRet9:
	ret
.l6df9:
	push de
	ld de, wCarriedSlot
	ld a, l
	add a, $f8
	ld l, a
	bit 0, [hl]
	jr z, .l6e29
	ld a, $ff
	ld [de], a
	ld e, $13
	ld a, [de]
	and a, $7f
	cp a, $19
	jr c, .l6e18
	cp a, $20
	jr nc, .l6e18
	ld a, $80
	ld [de], a
.l6e18:
	ld a, l
	and a, $e0
	add a, $09
	ld l, a
	ld e, $05
	ld a, [de]
	ld [hl+], a
	inc e
	ld a, [de]
	ld [hl+], a
	pop de
	jp .l6f97
.l6e29:
	ld a, l
	add a, $08
	ld l, a
	ld e, $13
	ld a, [de]
	and a, $7f
	cp a, $1a
	jp z, .l6ee1
	cp a, $1b
	jp z, .l6f00
	cp a, $1c
	jp z, .l6f00
	cp a, $1d
	jp z, .l6f00
	cp a, $21
	jp z, .l6f00
	cp a, $22
	jp z, .l6f00
	cp a, $1e
	jp z, .l6f0e
	cp a, $1f
	jr z, .l6eac
	cp a, $19
	jr z, .l6e6f
	pop de
	ld a, $02
	ld [hl], a
	ld a, l
	add a, $f7
	ld l, a
	set 1, [hl]
	res 0, [hl]
	ld a, $ff
	ld [wCarriedSlot], a
	ret
.l6e6f:
	ld a, l
	and a, $e0
	ld [wCarriedSlot], a
	ld a, l
	add a, $f7
	ld l, a
	res 1, [hl]
	res 0, [hl]
	ld a, l
	add a, $08
	ld l, a
	ld a, [hl]
	cp a, $29
	jr nz, .l6e91
	ld b, $c2
	ld a, [wObjectExtraPtr]
	add a, $04
	ld c, a
	ld a, $d2
	ld [bc], a
.l6e91:
	ld a, l
	add a, $f8
	ld l, a
	ld bc, KiddyPickUpOffsets
	ld a, [wDF00]
	and a, a
	jr z, .l6ea1
	ld bc, DixiePickUpOffsets
.l6ea1:
	call GetCarryOffset
	call MoveObjectToPlayer
	pop bc
	ld b, c
	jp StepFrameToward
.l6eac:
	ld a, $ff
	ld [wCarriedSlot], a
	ld a, l
	add a, $f7
	ld l, a
	set 1, [hl]
	set 0, [hl]
	ld a, l
	add a, $09
	ld l, a
	xor a, a
	ld [hl], a
	ld a, l
	add a, $ff
	ld l, a
	ld a, [hl]
	cp a, $29
	jr nz, .l6ed3
	ld b, $c2
	ld a, [wObjectExtraPtr]
	add a, $04
	ld c, a
	ld a, $3c
	ld [bc], a
.l6ed3:
	ld a, l
	add a, $eb
	ld l, a
	ld bc, wDF05
	ld a, [bc]
	ld [hl+], a
	inc c
	ld a, [bc]
	ld [hl], a
	pop bc
	ret
.l6ee1:
	ld bc, KiddyCarryIdleOffsets
	ld a, [wDF00]
	and a, a
	jr z, .l6eed
	ld bc, DixieCarryIdleOffsets
.l6eed:
	ld a, l
	add a, $f7
	ld l, a
	res 0, [hl]
	res 1, [hl]
	call GetCarryOffset
	call PlaceObjectAtPlayer
	pop bc
	ld b, c
	jp StepFrameToward
.l6f00:
	ld bc, KiddyCarryMoveOffsets
	ld a, [wDF00]
	and a, a
	jr z, .l6eed
	ld bc, DixieCarryMoveOffsets
	jr .l6eed
.l6f0e:
	pop bc
	ld a, l
	add a, $f7
	ld l, a
	set 1, [hl]
	ld bc, KiddyThrowOffsets
	ld a, [wDF00]
	and a, a
	jr z, .l6f21
	ld bc, DixieThrowOffsets
.l6f21:
	call GetCarryOffset
	ld a, c
	cp a, $64
	jr z, .l6f2c
	jp PlaceObjectAtPlayer
.l6f2c:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $02
	ld [hl], a
	push hl
	ld c, $0d
	call SetObjectHitType
	ld a, $ff
	ld [wCarriedSlot], a
	pop hl
	ld a, l
	add a, $f6
	ld l, a
	ld a, $ec
	ld [hl], a
	ld a, [wPlayerFacing]
	ld c, a
	ld a, l
	add a, $f8
	ld l, a
	ld [hl], c
	ld a, l
	add a, $07
	ld l, a
	ld a, $41
	bit 0, c
	jr z, .l6f5d
	dec a
	cpl
.l6f5d:
	ld [hl-], a
	dec l
	ld [hl], a
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	set 1, [hl]
	set 0, [hl]
	ret
.l6f6b:
	ld a, l
	and a, $e0
	add a, $1e
	ld l, a
	ld a, [hl]
	cp a, $19
	jp z, .l6f84
	ld a, l
	and a, $e0
	add a, $19
	ld l, a
	bit 1, [hl]
	jr nz, .l6f97
	jp .l6f8e
.l6f84:
	ld a, l
	and a, $e0
	add a, $19
	ld l, a
	bit 0, [hl]
	jr nz, .l6f97
.l6f8e:
	ld a, l
	add a, $fe
	ld l, a
	bit 0, [hl]
	jr nz, .l6f97
	ret
.l6f97:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, $03
	ld [hl], a
	ld a, l
	add a, $f7
	ld l, a
	ld a, [hl]
	and a, $f0
	ld [hl], a
	ld a, [wTemp]
	and a, a
	jr z, .l6fb5
	ld a, $04
	ld [wSfxRequest2], a
	jr .l6fba
.l6fb5:
	ld a, $03
	ld [wSfxRequest4], a
.l6fba:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	jp SetObjectScript

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
KiddyPickUpOffsets:
	db $0f, $00, $0d, $ff, $0c, $fe, $0b, $fc, $0a, $fa, $09, $f8, $08, $f6

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
KiddyCarryIdleOffsets:
	db $08, $f5, $08, $f5, $08, $f5

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
KiddyCarryMoveOffsets:
	db $07, $f6, $08, $f7, $07, $f7, $08, $f6, $07, $f5, $08, $f6, $07, $f7, $08, $f7

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
KiddyThrowOffsets:
	db $0d, $f7, $0f, $f5, $10, $f4, $12, $f5, $10, $fc, $0b, $fe, $08, $ff, $0e, $02
	db $14, $00, $19, $fc, $0e, $64

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
DixiePickUpOffsets:
	db $0f, $00, $0a, $fa, $08, $f6, $05, $f2, $04, $f0, $02, $ee, $01, $ed

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
DixieCarryIdleOffsets:
	db $00, $f0, $00, $ef, $00, $f0

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
DixieCarryMoveOffsets:
	db $01, $ef, $02, $ef, $01, $f0, $02, $f0, $01, $ef, $02, $ef, $01, $f0, $02, $f0

; signed (x,y) offsets of the carried object, one pair for each player frame; y = $64 marks the release frame of a throw
DixieThrowOffsets:
	db $00, $f0, $f8, $f0, $f0, $f0, $e6, $f0, $00, $f0, $00, $f0, $00, $64, $00, $64

; move the frame number one step to b every 4 frames
StepFrameToward:
	ld a, [wDE9E]
	and a, $03
	ret nz
	ld a, l
	and a, $e0
	add a, $0e
	ld l, a
	ld a, [hl]
	and a, $0f
	cp a, b
	ret z
	jr nc, .l7047
	inc a
	ld [hl], a
	ret
.l7047:
	dec a
	ld [hl], a
	ret

; carry x,y offset for the player frame, mirrored by facing
GetCarryOffset:
	push hl
	ld de, wPlayerFrame
	ld a, [de]
	and a, $3f
	add a, a
	ld h, b
	ld l, c
	ld b, $00
	ld c, a
	add hl, bc
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld e, $09
	ld a, [de]
	bit 0, a
	jr z, .l7066
	ld a, b
	dec a
	cpl
	ld b, a
.l7066:
	pop hl
	ret

; player position plus offset
PlaceObjectAtPlayer:
	ld a, l
	add a, $f3
	ld l, a
	ld e, $05
	push bc
	ld c, b
	ld b, $00
	bit 7, c
	jr z, .l7077
	dec b
.l7077:
	push hl
	ld a, [de]
	inc e
	ld h, a
	ld a, [de]
	inc e
	ld l, a
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl+], a
	pop bc
	ld b, $00
	bit 7, c
	jr z, .l708e
	dec b
.l708e:
	push hl
	ld a, [de]
	inc e
	ld h, a
	ld a, [de]
	inc e
	ld l, a
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl-], a
	ld a, l
	add a, $07
	ld l, a
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ret

; set speeds that carry the object to player plus offset
MoveObjectToPlayer:
	ld a, l
	add a, $f3
	ld l, a
	ld e, $05
	push bc
	ld c, b
	ld b, $00
	bit 7, c
	jr z, .l70b6
	dec b
.l70b6:
	push hl
	ld a, [de]
	inc e
	ld h, a
	ld a, [de]
	inc e
	ld l, a
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	ld a, [hl+]
	cpl
	ld l, [hl]
	ld h, a
	ld a, l
	cpl
	ld l, a
	add hl, bc
	ld b, l
	sla b
	sla b
	add sp, -2
	pop hl
	ld a, l
	add a, $09
	ld l, a
	ld [hl], b
	inc l
	inc l
	ld [hl], b
	add a, $f9
	ld l, a
	pop bc
	ld b, $00
	bit 7, c
	jr z, .l70e4
	dec b
.l70e4:
	push hl
	ld a, [de]
	inc e
	ld h, a
	ld a, [de]
	inc e
	ld l, a
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	ld a, [hl+]
	cpl
	ld l, [hl]
	ld h, a
	ld a, l
	cpl
	ld l, a
	add hl, bc
	ld b, l
	sla b
	sla b
	add sp, -2
	pop hl
	ld a, l
	add a, $08
	ld l, a
	ld [hl], b
	inc l
	inc l
	ld [hl], b
	ret

; unreachable
UnusedStartScriptIfTouched:
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	bit 0, [hl]
	ret z
	res 0, [hl]
	add sp, 2
	jp SetObjectScript

; compare attack bits with the hit category; on defeat start script bc and skip the caller
CheckObjectDefeated:
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	ld a, [hl]
	bit 4, a
	jr nz, .l7179
	bit 0, a
	ret z
	ld e, a
	push hl
	ld a, l
	add a, $ff
	ld l, a
	ld a, [hl]
	swap a
	and a, $0f
	pop hl
	bit 3, e
	jr nz, .l715c
	cp a, $05
	ret z
	cp a, $06
	ret z
	cp a, $02
	jr nz, .l7149
	bit 2, e
	jr nz, .l715c
	bit 1, e
	jr nz, .l715c
	ret
.l7149:
	cp a, $03
	jr z, .l7157
	cp a, $04
	jr z, .l7152
	ret
.l7152:
	bit 2, e
	jr nz, .l715c
	ret
.l7157:
	bit 1, e
	jr nz, .l715c
	ret
.l715c:
	res 0, [hl]
	set 4, [hl]
	ld de, wPlayerFacing
	ld a, [de]
	cpl
	and a, $01
	ld e, a
	ld a, l
	add a, $f6
	ld l, a
	ld [hl], e
	add a, $09
	ld l, a
	res 0, [hl]
	set 1, [hl]
	add sp, 2
	jp SetObjectScript
.l7179:
	add sp, 2
	ret

; arguments: facing, collision flag, top, bottom, up speed, down speed
InitVerticalPatrol:
	push de
	ld a, l
	add a, $0d
	ld l, a
	ld a, [bc]
	inc bc
	ld [hl], a
	ld a, l
	add a, $09
	ld l, a
	ld a, [bc]
	inc c
	cp a, $00
	jr nz, .l7193
	ld a, $08
	ld [hl], a
	jr .l7196
.l7193:
	ld a, $0c
	ld [hl], a
.l7196:
	call StoreVerticalBounds
	ld d, a
	ld a, l
	and a, $e0
	add a, $13
	ld l, a
	ld [hl], d
	ld a, l
	add a, $0c
	ld l, a
	xor a, a
	ld [hl], a
	pop bc
	jp SetObjectScript

; arguments: facing, mode (0 none, 1 bounds, 2 bounds + physics, 3+ edges only), bounds
InitHorizontalPatrol:
	push de
	ld a, l
	add a, $0d
	ld l, a
	ld a, [bc]
	inc bc
	ld [hl], a
	ld a, l
	add a, $09
	ld l, a
	ld a, [bc]
	inc c
	cp a, $00
	jr nz, .l71c2
	ld a, $03
	ld [hl], a
	jr .l71e2
.l71c2:
	cp a, $01
	jr nz, .l71cb
	ld a, $0c
	ld [hl], a
	jr .l71d2
.l71cb:
	cp a, $02
	jr nz, .l71d7
	ld a, $0f
	ld [hl], a
.l71d2:
	call StoreHorizontalBounds
	jr .l71e2
.l71d7:
	ld a, $08
	ld [hl], a
	ld a, l
	and a, $e0
	add a, $17
	ld l, a
	set 6, [hl]
.l71e2:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	xor a, a
	ld [hl], a
	pop bc
	jp SetObjectScript

; reverse at the top and bottom bounds
UpdateVerticalPatrol:
	ld a, l
	and a, $e0
	ld e, a
	add a, $16
	ld l, a
	bit 2, [hl]
	jr nz, .l722e
	ld a, l
	add a, $f5
	ld l, a
	ld d, [hl]
	inc l
	ld e, [hl]
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, l
	add a, $07
	ld l, a
	bit 7, [hl]
	jr nz, .l7228
	inc c
	ld a, [bc]
	cp a, e
	jr c, .l7254
	ret
.l7228:
	ld a, [bc]
	inc c
	cp a, e
	jr nc, .l7258
	ret
.l722e:
	ld a, l
	add a, $03
	ld l, a
	bit 4, [hl]
	jr z, .l723d
	ld a, l
	add a, $06
	ld l, a
	res 2, [hl]
	ret
.l723d:
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	inc c
	ld a, l
	add a, $06
	ld l, a
	bit 2, [hl]
	ret nz
	set 2, [hl]
	add a, $f4
	ld l, a
	bit 7, [hl]
	jr nz, .l7258
.l7254:
	inc c
	ld a, [bc]
	ld [hl+], a
	ret
.l7258:
	inc c
	inc c
	ld a, [bc]
	ld [hl+], a
	ret

; start turn script bc at a bound, wall or edge
TurnAtBoundsOrWall:
	ld a, l
	and a, $e0
	add a, $1f
	ld l, a
	ld a, [hl]
	and a, a
	ret nz
	ld a, l
	add a, $f7
	ld l, a
	bit 2, [hl]
	jr nz, .l7288
	bit 0, [hl]
	jr z, .l727b
	ld a, l
	add a, $03
	ld l, a
	bit 1, [hl]
	jr nz, .l72bd
	ret
.l727b:
	ld a, l
	add a, $02
	ld l, a
	ld a, [hl]
	and a, a
	jr z, .l72bd
	and a, $e0
	jr nz, .l72bd
	ret
.l7288:
	ld a, l
	add a, $f3
	ld l, a
	ld d, [hl]
	inc l
	ld e, [hl]
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	sra d
	rr e
	push bc
	ld a, [wObjectExtraPtr]
	ld c, a
	ld b, $c2
	ld a, l
	add a, $08
	ld l, a
	bit 7, [hl]
	jr nz, .l72b9
	inc c
	ld a, [bc]
	pop bc
	cp a, e
	jr c, .l72bd
	ret
.l72b9:
	ld a, [bc]
	cp a, e
	pop bc
	ret c
.l72bd:
	ld a, l
	and a, $e0
	add a, $14
	ld l, a
	xor a, a
	ld [hl], a
	ld a, l
	add a, $0b
	ld l, a
	ld a, $01
	ld [hl], a
	jp SetObjectScript

; unreachable
UnusedClearObjectTimer:
	push hl
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a4
	ld l, a
	ld h, $c2
	xor a, a
	ld [hl], a
	pop hl
	ret

; bounds relative to the spawn column
StoreHorizontalBounds:
	ld a, [wSpawnBlockX]
	ld [wTemp], a
	jr WritePatrolBounds

; bounds relative to the spawn row
StoreVerticalBounds:
	ld a, [wSpawnBlockY]
	ld [wTemp], a
	jr WriteVerticalPatrolData

WritePatrolBounds:
	push hl
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [wTemp]
	ld d, a
	ld a, [bc]
	dec a
	inc bc
	add a, d
	ld [hl+], a
	ld a, [bc]
	inc bc
	add a, d
	ld [hl+], a
	inc l
	inc l
	xor a, a
	ld [hl+], a
	pop hl
	ret

; bounds at extra data +6 and +7
StoreBarrelBounds:
	push hl
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a6
	ld l, a
	ld h, $c2
	ld a, [wTemp]
	ld d, a
	ld a, [bc]
	dec a
	inc bc
	add a, d
	ld [hl+], a
	ld a, [bc]
	inc bc
	add a, d
	ld [hl+], a
	pop hl
	ret

WriteVerticalPatrolData:
	push hl
	ld a, l
	and a, $e0
	srl a
	srl a
	add a, $a0
	ld l, a
	ld h, $c2
	ld a, [wTemp]
	ld d, a
	ld a, [bc]
	inc bc
	add a, d
	ld [hl+], a
	ld a, [bc]
	inc bc
	add a, d
	ld [hl+], a
	ld a, [bc]
	ld d, a
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	xor a, a
	ld [hl+], a
	pop hl
	ld a, d
	ret

; spawn an object at an offset mirrored by facing
UnusedSpawnRelative:
	push af
	ld a, l
	and a, $e0
	add a, $0d
	ld l, a
	ld a, [hl]
	ldh [hSpawnParam0], a
	bit 0, a
	ld a, d
	jr z, .l7362
	dec a
	cpl
.l7362:
	ldh [hSpawnParam1], a
	ld a, e
	ldh [hFFD9], a
	ld e, c
	ld d, $00
	bit 7, e
	jr z, .l736f
	dec d
.l736f:
	ld c, b
	ld b, $00
	bit 7, c
	jr z, .l7377
	dec b
.l7377:
	bit 0, [hl]
	jr z, .l7381
	ld a, b
	cpl
	ld b, a
	ld a, c
	cpl
	ld c, a
.l7381:
	ld a, l
	add a, $fc
	ld l, a
	ld a, [hl+]
	push hl
	ld l, [hl]
	ld h, a
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	inc l
	push hl
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	add hl, de
	ld d, h
	ld e, l
	pop hl
	pop af
	jp SpawnObject

; category c into the high nibble of object +$16
SetObjectHitType:
	ld a, l
	and a, $e0
	add a, $16
	ld l, a
	ld a, [hl]
	and a, $0f
	ld b, a
	ld a, c
	swap a
	or a, b
	ld [hl], a
	ret

; start animation script bc
SetObjectScript:
	ld a, l
	and a, $e0
	add a, $1a
	ld l, a
	ld [hl], b
	inc l
	ld [hl], c
	inc l
	xor a, a
	ld [hl], a
	ret

; 1 when under the water line
IsObjectBelowWater:
	ld a, [wWaterRow]
	inc a
	jp z, .l73db
	push hl
	ld hl, wWaterLine
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	pop hl
	ld a, l
	and a, $e0
	add a, $0b
	ld l, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
IF !_JP
	ld de, hShopNoSkip
ELIF _JP
	ld de, hFFFC_JP
ENDC
	add hl, de
	add hl, bc
	bit 7, h
	jr nz, .l73db
	ld a, $01
	ret
.l73db:
	xor a, a
	ret
IF _US

; leftover bytes before the page-aligned table
Filler73dd:
	db $df, $01, $ed, $85, $f7, $09, $ff, $81, $6e, $f8, $bb, $69, $f2, $78, $1f, $00
	db $c7, $30, $1b, $57, $eb, $0c, $fd, $b1, $b6, $10, $79, $02, $32, $2b, $7f, $2e
	db $77, $03, $ff
ELIF _REVA

Filler73dd:
	db $dd, $75, $ed, $df, $ff, $03, $ff, $e3, $fe, $c5, $af, $ee, $f7, $d5, $37, $2b
	db $f7, $7b, $5f, $87, $ef, $5d, $df, $ba, $eb, $52, $7e, $b2, $7b, $a9, $ff
	db $ee, $f7, $9f, $ff
ELIF _PROTO

Filler73dd:
	db $dd, $01, $ed, $c5, $f7, $09, $ff, $85, $6e, $fc, $bb, $68, $f3, $f8, $1f, $00
	db $c7, $30, $1b, $5f, $eb, $0c, $fd, $b0, $b6, $18, $79, $02, $7f, $a9, $7d, $ae
	db $77, $03, $ff
ELIF _JPPROTO

Filler73dd:
	db $ed, $cd, $f7, $0d, $ff, $85, $6e, $f8, $bb, $68, $f3, $f8, $1f, $00, $c7, $30
	db $5b, $9f, $eb, $0c, $fd, $b0, $b6, $50, $7d, $02, $33, $29, $7d, $ae, $7f, $03
	db $ff
ELIF _JP

Filler73dd:
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $00
ENDC

; 16 x 16 table [abs(dy)/8][abs(dx)/8] giving the Koin shield angle frame 0-9
KoinFacingTable:
	db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	db $07, $05, $03, $02, $02, $01, $01, $01, $01, $01, $00, $00, $00, $00, $00, $00
	db $08, $06, $04, $04, $03, $02, $02, $02, $01, $01, $01, $01, $01, $01, $01, $01
	db $09, $07, $06, $05, $04, $03, $03, $02, $02, $02, $02, $01, $01, $01, $01, $01
	db $09, $07, $06, $05, $05, $04, $03, $03, $03, $02, $02, $02, $02, $02, $01, $01
	db $09, $08, $07, $06, $06, $05, $05, $04, $04, $03, $03, $03, $03, $02, $02, $02
	db $09, $08, $07, $06, $05, $05, $04, $04, $03, $03, $03, $02, $02, $02, $02, $02
	db $09, $08, $08, $07, $06, $06, $05, $05, $04, $04, $04, $03, $03, $03, $03, $02
	db $09, $08, $08, $07, $06, $06, $05, $05, $05, $04, $04, $04, $03, $03, $03, $03
	db $09, $09, $08, $07, $07, $06, $06, $05, $05, $05, $04, $04, $04, $04, $03, $03
	db $09, $09, $08, $08, $07, $07, $06, $06, $05, $05, $05, $04, $04, $04, $04, $03
	db $09, $09, $08, $08, $07, $07, $06, $06, $06, $05, $05, $05, $04, $04, $04, $04
	db $09, $09, $08, $08, $07, $07, $06, $06, $06, $05, $05, $05, $05, $04, $04, $04
	db $09, $09, $08, $08, $08, $07, $07, $06, $06, $06, $05, $05, $05, $05, $04, $04
	db $09, $09, $08, $08, $08, $07, $07, $07, $06, $06, $06, $05, $05, $05, $05, $04
	db $09, $09, $09, $08, $08, $07, $07, $07, $06, $06, $06, $06, $05, $05, $05, $05

; clear the player struct at a stage start
InitPlayerState:
	ld hl, wPlayerPhysics
	ld a, $03
	ld [hl], a
	ld l, $1a
	ld e, $09
	xor a, a
.l750b:
	ld [hl+], a
	dec e
	jr nz, .l750b
	ld l, $24
	ld e, $09
.l7513:
	ld [hl+], a
	dec e
	jr nz, .l7513
	ld l, $0c
	ld e, $06
.l751b:
	ld [hl+], a
	dec e
	jr nz, .l751b
	ld a, [wLevelProperties]
	rrca
	rrca
	rrca
	and a, $01
	ld l, $09
	ld [hl], a
	xor a, a
	ld l, $14
	ld [hl], a
	ld a, $01
	ld l, $15
	ld [hl], a
	ld l, $28
	ld a, $ff
	ld [hl], a
	ld l, $29
	res 4, [hl]
	ld l, $30
	xor a, a
	ld [hl], a
	ld l, $00
	ld a, [hl]
	cp a, $04
	jp nz, .l754c
	xor a, a
	jp .l754e
.l754c:
	ld a, $23
.l754e:
	ld l, $11
	ld [hl], a
	ld l, $0b
	ld a, $3c
	ld [hl], a
	ld l, $0a
	xor a, a
	ld [hl], a
	ret

; heading picked by $DF64
DrawFileSelectHeading:
	ld hl, FileSelectHeadings
	ld a, [wLevelBottomLo]
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld e, [hl]
	ld d, a
IF _ENGLISH
	ld hl, $9a04
	ld c, $8a
	jp ConvertText

; 3 big-endian pointers, then "SELECT##GAME", "#CLEAR#GAME#", "#GAME#SAVED#", each ended by $FF (# = space)
FileSelectHeadings:
	db $75, $77, $75, $84, $75, $91, $53, $45, $4c, $45, $43, $54, $23, $23, $47, $41
	db "ME", $ff
	db "#CLEAR#GAME#", $ff
	db "#GAME#SAVED#", $ff
ELIF _JAPANESE
	ld hl, $9a03
.l756c_jpproto:
	ld a, [de]
	bit 7, a
	ret nz
	ld [hl+], a
	inc de
	jr .l756c_jpproto

FileSelectHeadings:
	db $75, $7a, $75, $89, $75, $98, $00, $2e, $2f, $30, $31, $32, $33, $34, $35, $36
	db $37, $38, $39, $00, $ff, $3a, $37, $35, $3b, $2e, $2f, $30, $31, $32, $3c, $3d
	db $3e, $3f, $39, $ff, $00, $40, $41, $42, $43, $44, $41, $45, $46, $47, $48, $37
	db $35, $00, $ff
ENDC

; at boot: check the three files
VerifySaveFiles:
	ld hl, sA000
	call RepairSaveFile
	ld hl, sA050
	call RepairSaveFile
	ld hl, sA0A0

; restore from either backup, or clear all copies
RepairSaveFile:
	push hl
	call CheckSaveChecksum
	jr z, .l75db
	inc h
	call CheckSaveChecksum
	jr nz, .l75be
	call CopySaveFile
	jr .l75db
.l75be:
	inc h
	call CheckSaveChecksum
	jr nz, .l75c9
	call CopySaveFile
	jr .l75db
.l75c9:
	pop hl
	push hl
	ld a, $0a
	ld [$0000], a
	xor a, a
	ld e, $50
.l75d3:
	ld [hl+], a
	dec e
	jr nz, .l75d3
	xor a, a
	ld [$0000], a
.l75db:
	pop hl
	push hl
	ld b, h
	inc b
	ld c, l
	call CopySaveFile
	pop hl
	ld b, h
	ld c, l
	inc b
	inc b

; copy $50 bytes
CopySaveFile:
	pop bc
	push bc
	ld a, $0a
	ld [$0000], a
	ld e, $50
.l75f1:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec e
	jr nz, .l75f1
	xor a, a
	ld [$0000], a
	ret

; zero flag set when the first two bytes match the sum of the other $4E
CheckSaveChecksum:
	push hl
	ld a, $0a
	ld [$0000], a
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	push bc
	ld b, $00
	ld e, $4e
	xor a, a
.l760c:
	add a, [hl]
	jr nc, .l7610
	inc b
.l7610:
	inc hl
	dec e
	jr nz, .l760c
	ld c, a
	xor a, a
	ld [$0000], a
	pop hl
	ld a, h
	cp a, b
	jr z, .l7620
	pop hl
	ret
.l7620:
	ld a, l
	cp a, c
	pop hl
	ret

; full screen picture shown when no lives are left
ShowGameOverScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ldh [hDemoActive], a
	ldh [hFFDF], a
	ld de, $9000
	ld hl, GameOverTiles
	ld a, $14
	call DecompressTiles
	call ClearTilemaps
	ld a, $14
	ld bc, GameOverTilemap
	ld hl, $9822
	call DecompressTilemap
IF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, AttributeMap_GameOver
	ld hl, $9822
	call CopyAttributeMap
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $5afb
	call SetBGPalettePointer
ENDC
	call SetupMenuScreen
	call BlankPalettes
	ld a, $f0
	ld [wInBonusStage], a
	ld a, $78
	ld [wTemp], a
IF !_JP
	call EnableLCD
ELIF _JP
	call EnableLCD_BlankOBJPalettes
ENDC
	ld a, $1e
	call PlayMusic
.l7665:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call UpdateSound
	ld b, $90
	call WaitForScanline
	ld hl, wTemp
	ld a, [hl]
	and a, a
	jr z, .l7683
	dec [hl]
	jp .l7665
.l7683:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l7665
IF !_JP
	call FadeToWhite
ELIF _JP
	call BlankPalettesGBC
ENDC
	call SilenceSound
IF !_JP
	xor a, a
	jp DisableLCD
ELIF _JP
	jp WaitAndDisableLCD
ENDC

; Lost World gate and last stage requirement messages
ShowLostWorldScreen:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ldh [hDemoActive], a
	ldh [hFFDF], a
	ld de, $9000
	ld hl, KRoolPictureTiles
	ld a, $1c
	call DecompressTiles
	call ClearTilemaps
	ld a, $1b
	ld bc, KRoolPictureTilemap
	ld hl, $9822
	call DecompressTilemap
IF _ENGLISH
	ld hl, $8a00
	call LoadLetterTiles
	ld hl, $8ba0
	call LoadDigitTiles
	ld hl, $8c40
	call LoadPunctuationTiles
ELIF _JP
	ld a, $01
	ldh [rVBK], a
	call ClearTilemaps
	ld a, $22
	ld bc, AttributeMap_LostWorldGate
	ld hl, $9822
	call CopyAttributeMap
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $53fb
	call SetBGPalettePointer
ENDC
	ld hl, wLostWorldGateFlags
	ld c, $a0
IF _ENGLISH
	ld de, TextLostWorldGate
ELIF _JPPROTO
	ld de, $6349
ELIF _JP
	ld de, $6331
ENDC
	ldh a, [hFFB5]
	cp a, $35
	jr c, .l76e2
	set 1, [hl]
IF _ENGLISH
	ld de, TextLostWorldOpen
ELIF _JPPROTO
	ld de, $63d2
ELIF _JP
	ld de, EmptyAnim03
ENDC
.l76e2:
	ldh a, [hFFA6]
	cp a, $29
IF _US || _REVA
	jr nz, .l76fc
	ld de, TextFinalNeedCoins
	ldh a, [hFFB5]
	cp a, $42
	jr nz, .l76fc
	ldh a, [hFFB6]
ELIF _PROTO
	jr nz, .l76fc
	ld de, TextFinalNeedCoins
	ldh a, [hFFB6]
ELIF _JPPROTO
	jr nz, .l76f1_jpproto
	ld de, $6439
	ldh a, [hFFB5]
	cp a, $42
	jr nz, .l76f1_jpproto
	ldh a, [hFFB6]
ELIF _JP
	jr nz, .l76f1_jpproto
	ld de, $6421
	ldh a, [hFFB5]
	cp a, $42
	jr nz, .l76f1_jpproto
	ldh a, [hFFB6]
ENDC
	cp a, $06
IF _ENGLISH
	jr nz, .l76fc
	ld de, TextFinalReady
	set 0, [hl]
.l76fc:
	ld hl, $99a0
	call DrawMessageLine
	call DrawMessageLine
	call DrawMessageLine
	call DrawMessageLine
	call DrawMessageLine
ELIF _JPPROTO
	jr nz, .l76f1_jpproto
	ld de, KopterAnim_Start
.l76f1_jpproto:
	ld h, d
	ld l, e
	ld de, $8800
	ld bc, $99a0
	ld a, $00
	ld [wTemp], a
	call FarDrawTextBlock_Bank3_JP
ELIF _JP
	jr nz, .l76f1_jpproto
	ld de, KopterDefeatAnim_Start
.l76f1_jpproto:
	ld h, d
	ld l, e
	ld de, $8800
	ld bc, $99a0
	ld a, $00
	ld [wTemp], a
	call FarDrawTextBlock_Bank3_JP
ENDC
	call SetSgbPalette38
	call BlankPalettes
	ld a, $f0
	ld [wInBonusStage], a
IF !_JP
	call EnableLCD
ELIF _JP
	call EnableLCD_BlankOBJPalettes
ENDC
	ld a, $1d
	call PlayMusic
.l7721:
	ld b, $00
	call WaitForScanline
	call UpdateFadeIn
	call ReadJoypad
	call UpdateSound
	ld b, $90
	call WaitForScanline
	ld hl, wTemp2
	inc [hl]
	ld a, [hl]
	and a, $03
	jr nz, .l774b
	ld hl, wTemp
	ld a, [hl]
	cp a, $03
	jr nc, .l7746
	inc [hl]
.l7746:
	ld c, a
	ld b, $00
	add hl, bc
	ld b, [hl]
.l774b:
	ld a, [wDEA2]
	and a, $0b
	jr z, .l7721
IF !_JP
	call FadeToWhite
ELIF _JP
	call BlankPalettesGBC
ENDC
	call SilenceSound
	xor a, a
IF _US || _REVA
	jp DisableLCD

; one 20 tile row of text
DrawMessageLine:
	push bc
	push hl
	push de
	call ConvertText
	pop de
	ld a, $14
	add a, e
	jr nc, .l7769
	inc d
.l7769:
	ld e, a
	pop hl
	ld a, $20
	add a, l
	jr nc, .l7771
	inc h
.l7771:
	ld l, a
	pop bc
	ret

; 5 lines of ASCII, each ended by $FF; shown with fewer than 35 DK coins
TextLostWorldGate:
	db " THINK YOU CAN G"
	db "ET ", $ff
	db "INTO THE LOST WO"
	db "RLD", $ff
	db " WITH THAT MANY "
	db "DK ", $ff
	db " COINS? HA! THIN"
	db $4b, $20, $ff
	db " AGAIN, NUMBSKUL"
	db $4c, $21, $ff

; 5 lines of ASCII, each ended by $FF; shown with 35 or more DK coins
TextLostWorldOpen:
	db "WELL DONE, IT SE"
	db "EMS", $ff
	db " I UNDERESTIMATE"
	db $44, $20, $20, $ff
	db "YOU. WELCOME TO "
	db "THE", $ff
	db "LOST WORLD, BUT "
	db "YOU", $ff
	db "WILL NEVER CATCH"
	db " ME.", $ff

; 5 lines of ASCII, each ended by $FF; last stage without 42 DK coins and 6 watches
TextFinalNeedCoins:
	db " DOUBLE OR NOTHI"
	db "NG ", $ff
	db " WHAT DO YOU SAY"
	db " ? ", $ff, " COME BACK W"
	db "ITH SIX", $ff
	db "  WATCHES AND AL"
	db $4c, $20, $20, $ff
	db " THE DK COINS..."
	db $ff

; 5 lines of ASCII, each ended by $FF; last stage with 42 DK coins and 6 watches
TextFinalReady:
	db " SO, YOU HAVE FO"
	db "UND", $ff
	db "   ALL MY SECRET"
	db $53, $2e, $20, $ff
	db " COME AND HAVE A"
	db " GO", $ff
	db "IF YOU THINK YOU"
	db "'RE", $ff
	db "   TOUGH ENOUGH."
	db $ff
ELIF _PROTO
	jp DisableLCD

; one 20 tile row of text
DrawMessageLine:
	push bc
	push hl
	push de
	call ConvertText
	pop de
	ld a, $14
	add a, e
	jr nc, .l7769
	inc d
.l7769:
	ld e, a
	pop hl
	ld a, $20
	add a, l
	jr nc, .l7771
	inc h
.l7771:
	ld l, a
	pop bc
	ret

; 5 lines of ASCII, each ended by $FF; shown with fewer than 35 DK coins
TextLostWorldGate:
	db " THINK YOU CAN G"
	db "ET ", $ff
	db "INTO THE LOST WO"
	db "RLD", $ff
	db " WITH THAT MANY "
	db "DK ", $ff
	db " COINS? HA! THIN"
	db $4b, $20, $ff
	db " AGAIN, NUMBSKUL"
	db $4c, $21, $ff

; 5 lines of ASCII, each ended by $FF; shown with 35 or more DK coins
TextLostWorldOpen:
	db "WELL DONE, IT SE"
	db "EMS", $ff
	db " I UNDERESTIMATE"
	db $44, $20, $20, $ff
	db "YOU. WELCOME TO "
	db "THE", $ff
	db "LOST WORLD, BUT "
	db "YOU", $ff
	db "WILL NEVER CATCH"
	db " ME.", $ff

; 5 lines of ASCII, each ended by $FF; last stage without 42 DK coins and 6 watches
TextFinalNeedCoins:
	db " DOUBLE OR NOTHI"
	db "NG ", $ff
	db " WHAT DO YOU SAY"
	db " ? ", $ff, " FIND SIX WA"
	db "TCHES  ", $ff
	db "  AND STAKE THEM"
	db "   ", $ff, "  AGAINST MI"
	db $4e, $45, $2e, $2e, $2e, $ff

; 5 lines of ASCII, each ended by $FF; last stage with 42 DK coins and 6 watches
TextFinalReady:
	db " SO, YOU HAVE FO"
	db "UND", $ff
	db "  THE SIX WATCHE"
	db $53, $2e, $20, $ff
	db " COME AND HAVE A"
	db " GO", $ff
	db "IF YOU THINK YOU"
	db "'RE", $ff
	db "   TOUGH ENOUGH."
	db $ff
ELIF _JPPROTO
	jp DisableLCD
ELIF _JP
	jp WaitAndDisableLCD
ENDC

; the three file panels
DrawFileSelectInfo:
	ld a, $80
	ld [wTemp], a
	ld hl, wMapRowPointers
	ld de, $9841
	call DrawFileInfo
	ld a, $b3
	ld [wTemp], a
	ld hl, wC650
	ld de, $98e1
	call DrawFileInfo
	ld a, $e6
	ld [wTemp], a
	ld hl, wC6A0
	ld de, $9981

; one file panel
DrawFileInfo:
	push hl
	push de
	ld hl, UnusedFileInfoRow1
	pop hl
	push hl
	ld de, $0040
	add hl, de
	ld d, h
	ld e, l
	ld hl, UnusedFileInfoRow2
	pop de
	pop hl
	call DrawCompletion
	and a, a
	jr nz, .l7949
	call DrawPlayTime
	call DrawBonusCoinCount
	call DrawDKCoinCount
	call DrawWatchCount
	ret
.l7949:
	ret

; unreachable bytes 06 10 2A 12 13 05 20 FA C9 = ld b,$10 / copy loop / ret, leftover code
Stray794a:
	db $06, $10, $2a, $12, $13, $05, $20, $fa, $c9

; BCD watches from file +$0C
DrawWatchCount:
	push de
	push hl
	ld a, e
	add a, $2f
	ld e, a
	jp nc, .l795d
	inc d
.l795d:
	ld a, l
	add a, $0c
	jr DrawTwoDigits

; BCD bonus coins from file +$0A
DrawBonusCoinCount:
	push de
	push hl
	ld a, e
	add a, $23
	ld e, a
	jp nc, .l796c
	inc d
.l796c:
	ld a, l
	add a, $0a
	jr DrawTwoDigits

; BCD DK coins from file +$0B
DrawDKCoinCount:
	push de
	push hl
	ld a, e
	add a, $29
	ld e, a
	jp nc, .l797b
	inc d
.l797b:
	ld a, l
	add a, $0b

; BCD byte as two digit tiles
DrawTwoDigits:
	ld l, a
	ld a, [hl]
	ld b, a
	ld h, d
	ld l, e
	ld de, $0020
	swap a
	and a, $0f
	add a, a
	add a, $b8
	push hl
	ld [hl], a
	inc a
	add hl, de
	ld [hl], a
	pop hl
	inc l
	ld a, b
	and a, $0f
	add a, a
	add a, $b8
	ld [hl], a
	inc a
	add hl, de
	ld [hl], a
	pop hl
	pop de
	ret

; file +6 and +7
DrawPlayTime:
	push de
	push hl
	ld a, l
	add a, $06
	ld l, a
	call DrawTimeDigits
	inc e
	call DrawTimeDigits
	pop hl
	pop de
	ret

; one BCD byte
DrawTimeDigits:
	ld a, [hl]
	swap a
	and a, $0f
	add a, $a0
	ld [de], a
	inc e
	ld a, [hl+]
	and a, $0f
	add a, $a0
	ld [de], a
	inc e
	ret

; completion percentage
DrawCompletion:
	push de
	push hl
	ld a, e
	add a, $06
	jr nc, .l79ca
	inc d
.l79ca:
	ld e, a
	ld a, l
	add a, $1c
	ld l, a
	push de
	ld d, $00
	ld b, $00
	ld c, $24
.l79d6:
	ld a, [hl+]
	bit 0, a
	jr z, .l79dd
	inc d
	inc d
.l79dd:
	bit 3, a
	jr z, .l79e2
	inc b
.l79e2:
	bit 4, a
	jr z, .l79e7
	inc b
.l79e7:
	bit 1, a
	jr z, .l79ed
	inc b
	inc b
.l79ed:
	dec c
	jr nz, .l79d6
	ld a, b
	srl a
	add a, d
	ld b, a
	pop de
	ld c, $05
.l79f8:
	ld a, [hl+]
	bit 0, a
	jr z, .l7a01
	inc b
	inc b
	inc b
	inc b
.l7a01:
	dec c
	jr nz, .l79f8
	ld a, [hl+]
	bit 0, a
	jr z, .l7a0f
	ld a, $08
	add a, b
	ld b, a
	and a, a
	ret z
.l7a0f:
	pop hl
	push hl
	ld a, l
	add a, $15
	ld l, a
	ld a, [hl+]
	cp a, $31
	jr nz, .l7a1a
.l7a1a:
	ld c, $06
.l7a1c:
	ld a, [hl+]
	bit 6, a
	jr z, .l7a23
	inc b
	inc b
.l7a23:
	bit 1, a
	jr z, .l7a28
	inc b
.l7a28:
	dec c
	jr nz, .l7a1c
	ld a, b
	srl a
	ld b, a
	ld a, l
	sub a, $10
	ld l, a
	ld a, [hl+]
	cp a, $12
	jr nz, .l7a3a
	inc b
	inc b
.l7a3a:
	ld a, b
	and a, a
	jr z, .l7a81
IF !_PROTO
	cp a, $61
	jr nz, .l7a5a
ENDC
	push af
	ld hl, sA350
	ld a, [wTemp]
	ld l, a
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, b
	srl a
	ld b, a
	pop af
	add a, b
.l7a5a:
	ld b, $00
.l7a5c:
	sub a, $0a
	jr c, .l7a63
	inc b
	jr .l7a5c
.l7a63:
	add a, $0a
	ld c, a
	ld a, b
	cp a, $0a
	jr nz, .l7a71
	xor a, a
	ld b, a
	ld a, $a1
	jr .l7a72
.l7a71:
	xor a, a
.l7a72:
	ld [de], a
	inc e
	ld a, b
	add a, $a0
	ld [de], a
	inc e
	ld a, c
	add a, $a0
	ld [de], a
	xor a, a
	pop hl
	pop de
	ret
.l7a81:
	ld a, $01
	pop hl
	pop de
	ret

; tile row, address loaded at 03:7926 and then overwritten without being read
UnusedFileInfoRow1:
	db $b0, $b0, $b1, $b0, $b0, $00, $b0, $b0, $b0, $ac, $00, $e0, $e2, $00, $00, $00, $00

; tile row, address loaded and then overwritten without being read
UnusedFileInfoRow2:
	db $00, $e5, $e7, $b0, $b0, $00, $e1, $e3, $b0, $b0, $00, $00, $b0, $b0, $b0, $ac, $00
IF _US || _REVA

; unused end of the bank, uninitialised bytes; differs in every build
EndFiller:
	leftover $0558
ELIF _PROTO

; unused end of the bank, uninitialised bytes; differs in every build
EndFiller:
	leftover $0561
ELIF _JPPROTO

; unused end of the bank, leftover bytes
Bank03Padding:
	leftover $0706
ELIF _JP

; zero fill
Bank03Padding:
	ds 1741, $00
ENDC
