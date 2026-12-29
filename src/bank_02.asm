SECTION "Bank 02", ROMX[$4000], BANK[$02]

; bank number
Bank02Number:
	db BANK(@)

; 8 characters x (handler table, animation table), big-endian; entry 6 (Rattly) is 0,0
CharacterStateTables:
	dwbe KiddyStateHandlers
	dwbe KiddyStateAnims
	dwbe DixieStateHandlers
	dwbe DixieStateAnims
	dwbe EllieStateHandlers
	dwbe EllieStateAnims
	dwbe SquawksStateHandlers
	dwbe SquawksStateAnims
	dwbe EnguardeStateHandlers
	dwbe EnguardeStateAnims
	dwbe SquitterStateHandlers
	dwbe SquitterStateAnims
	dwbe 0
	dwbe 0
	dwbe TobogganStateHandlers
	dwbe TobogganStateAnims

; 8 records x 8: start state, default state, character id, unused 0, ground accel, air accel, ground accel on ice, air accel on ice
CharacterParams:
	db $00, $14, $00, $00, $03, $03, $03, $03, $00, $14, $01, $00, $03, $03, $08, $03
	db $00, $14, $02, $00, $13, $03, $35, $03, $00, $14, $03, $00, $13, $13, $13, $13
	db $00, $14, $04, $00, $15, $15, $15, $15, $00, $14, $05, $00, $03, $03, $33, $03
	db $00, $14, $06, $00, $03, $03, $33, $03, $00, $14, $07, $00, $35, $03, $35, $03

; 44 big-endian handler pointers, index = wPlayerState & $7f; 0 = state does not exist
SquawksStateHandlers:
	dwbe SquawksState_Fly
	dwbe SquawksState_SpitEgg
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Defeated
	dwbe PlayerState_Bounce
	dwbe PlayerState_DoNothing
	dwbe PlayerState_InBarrel
	dwbe SwimmerFlierState_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Swim
	dwbe PlayerState_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_DoNothing

; 44 big-endian player animation script pointers, same index as the handler table
SquawksStateAnims:
	dwbe SquawksAnim_Fly
	dwbe SquawksAnim_SpitEgg
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe SquawksAnim_Defeated
	dwbe SquawksAnim_Launched
	dwbe SquawksAnim_KnockbackSwap
	dwbe PlayerAnim_InBarrel
	dwbe SquawksAnim_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerAnim_Swim
	dwbe PlayerAnim_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe SquawksAnim_KnockbackSwap

; hover; B spits an egg, A flaps up; level $23 (Whiplash Dash) uses separate constant-lift code; states: Squawks $00
SquawksState_Fly:
	ld hl, wPlayerFacing
	ld c, $00
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l4125
	ld c, $19
	bit 1, a
	jr z, .l4125
	ld c, $23
.l4125:
	ld a, c
	call SetPlayerForwardSpeed
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l413b
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l413b:
	ld a, [hFFA6]
	cp a, $23
	jr z, .l41b0
	ld a, [wForwardInputPressed]
	bit 1, a
	jp z, .l4155
	ld a, [wShopDone]
	and a, a
	jr nz, .l4155
	ld l, $13
	ld a, $81
	ld [hl], a
.l4155:
	ld l, $25
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l4171
	ld a, [wForwardInput]
	ld b, a
	ld a, $1e
	bit 7, b
	jr z, .l416a
	sub a, $0f
.l416a:
	bit 6, b
	jr z, .l4170
	add a, $0f
.l4170:
	ld [hl], a
.l4171:
	ld l, $15
	bit 0, [hl]
	jr z, .l4181
	ld l, $14
	bit 4, [hl]
	jr z, .l4181
	ld l, $25
	xor a, a
	ld [hl], a
.l4181:
	ld c, $ce
	ld a, [wForwardInput]
	bit 7, a
	jr z, .l418c
	ld c, $d8
.l418c:
	ld b, $01
	ld l, $25
	ld a, [hl]
	and a, a
	jr z, .l419e
	ld b, $02
	dec a
	ld [hl], a
	ld c, $c4
	dec a
	cpl
	add a, c
	ld c, a
.l419e:
	ld l, $0f
	ld [hl], c
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	add a, b
	and a, $07
	ld [hl], a
	ret
.l41b0:
	ld a, [wForwardInput]
	ld c, a
	ld a, $0d
	ld b, $01
	bit 7, c
	jr z, .l41be
	add a, $06
.l41be:
	bit 6, c
	jr z, .l41c6
	sub a, $06
	ld b, $02
.l41c6:
	add a, $ba
	ld l, $0f
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	add a, b
	and a, $07
	ld [hl], a
	ret

; player animation script; states: Squawks $00
SquawksAnim_Fly:
	panim_sprite $5f
	panim_end

; on frame $0b spawns object $2a (egg) and sets a $14-frame cooldown; states: Squawks $01
SquawksState_SpitEgg:
	ld a, [wShopDone]
	and a, a
	ret nz
	ld hl, wPlayerFrame
	ld a, [hl]
	and a, $0f
	cp a, $0b
	ret nz
	ld a, $14
	ld [wShopDone], a
	ld a, $07
	ld [wSfxRequest2], a
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld de, hFFF4
	add hl, de
	ld d, h
	ld e, l
IF _US || _REVA || _JPPROTO
	ld hl, hFFF5
	ld a, [wPlayerFacing]
	and a, a
	jr nz, .l4211
	ld hl, $000b
.l4211:
	push bc
	ld b, h
	ld c, l
	pop hl
	add hl, bc
	ld b, h
	ld c, l
ELIF _JP
	ld hl, hBonusEndTimer
	ld a, [wPlayerFacing]
	and a, a
	jr nz, .l4211
	ld hl, $000b
.l4211:
	push bc
	ld b, h
	ld c, l
	pop hl
	add hl, bc
	ld b, h
	ld c, l
ENDC
	ld a, $2a
IF !_PROTO
	jp Func_00_249f
ELIF _PROTO
	call Func_00_249f
	ret
ENDC

; player animation script; states: Squawks $01
SquawksAnim_SpitEgg:
	panim_sprite $5f
	frame 7, 3
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 12, 3
	panim_state $80

; Launched state shared by Squawks and Enguarde; returns to state 0 when both launch timers expire; states: Squawks $18, Enguarde $18
SwimmerFlierState_Launched:
	call PlayerState_Launched
	ld hl, wLaunchTimerY
	ld a, [hl]
	and a, a
	ret nz
	ld l, $26
	ld a, [hl]
	and a, a
	ret nz
	ld l, $13
	ld a, $80
	ld [hl], a
	ret

; player animation script; states: Squawks $15, Squawks $18
SquawksAnim_Launched:
	panim_sprite $5f

; loop point inside SquawksAnim_Launched
SquawksAnim_Launched_Loop:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_jump SquawksAnim_Launched_Loop

; player animation script; states: Squawks $14
SquawksAnim_Defeated:
	panim_sprite $5f
	panim_velocity $f3, $00
	frame 13, 6
	frame 13, 6
	panim_end

; player animation script; states: Squawks $16, Squawks $2b
SquawksAnim_KnockbackSwap:
	panim_sprite $5f
	panim_velocity $ec, $00
	frame 13, 6
	frame 13, 6
	panim_state $80

; 44 big-endian handler pointers, index = wPlayerState & $7f; 0 = state does not exist
EnguardeStateHandlers:
	dwbe EnguardeState_Swim
	dwbe EnguardeState_Turn
	dwbe EnguardeState_Stab
	dwbe EnguardeState_Swim
	dwbe EnguardeState_Stab
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Defeated
	dwbe PlayerState_Bounce
	dwbe EnguardeState_Turn
	dwbe PlayerState_InBarrel
	dwbe SwimmerFlierState_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe EnguardeState_Swim
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe EnguardeState_Turn

; 44 big-endian player animation script pointers, same index as the handler table
EnguardeStateAnims:
	dwbe EnguardeAnim_Swim
	dwbe EnguardeAnim_Turn
	dwbe EnguardeAnim_Stab
	dwbe EnguardeAnim_Swim
	dwbe EnguardeAnim_StabAlt
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe EnguardeAnim_Defeated
	dwbe EnguardeAnim_BounceLaunched
	dwbe EnguardeAnim_KnockbackSwap
	dwbe PlayerAnim_InBarrel
	dwbe EnguardeAnim_BounceLaunched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe EnguardeAnim_Swim
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe EnguardeAnim_KnockbackSwap

; player animation script; states: Enguarde $04
EnguardeAnim_StabAlt:
	panim_xvel $3f
	frame 13, 3
	panim_setloop $06

; loop point inside EnguardeAnim_StabAlt
EnguardeAnim_StabAlt_Loop:
	frame 0, 3
	frame 2, 3
	frame 4, 3
	panim_loop EnguardeAnim_StabAlt_Loop
	panim_state $80

; horizontal/vertical swim, A starts a stab; states: Enguarde $00, Enguarde $03, Enguarde $23
EnguardeState_Swim:
	ld hl, wPlayerFacing
	ld c, $00
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l4323
	ld c, $1e
.l4323:
	ld a, c
	call SetPlayerForwardSpeed
	call EnguardeVerticalControl
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l433a
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $13
	ld a, $81
	ld [hl], a
.l433a:
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l4346
	ld l, $13
	ld a, $82
	ld [hl], a
.l4346:
	ld b, $01
	ld l, $2b
	ld a, [hl]
	and a, b
	ret nz
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

; eases Y speed one unit per frame toward up $9c / down $d8 / neutral $ba; clamps at the water surface
EnguardeVerticalControl:
	ld l, $11
	ld d, $00
	ld e, $ba
	ld c, $ba
	ld a, [wForwardInput]
	bit 6, a
	jr z, .l4377
	ld c, $9c
	bit 7, [hl]
	jr nz, .l4377
	ld [hl], d
	ld l, $0f
	ld [hl], e
	ld l, $11
.l4377:
	bit 7, a
	jr z, .l4385
	ld c, $d8
	bit 7, [hl]
	jr z, .l4385
	ld [hl], d
	ld l, $0f
	ld [hl], e
.l4385:
	ld l, $0f
	ld b, [hl]
	ld a, c
	ld e, a
	xor a, b
	bit 7, a
	ld a, e
	jr nz, .l4393
	sub a, b
	jr .l43a6
.l4393:
	sub a, b
	bit 7, b
	jr nz, .l43a0
	bit 7, a
	jr nz, .l43a6
	ld a, $80
	jr .l43a6
.l43a0:
	bit 7, a
	jr z, .l43a6
	ld a, $7f
.l43a6:
	and a, a
	jr z, .l43b3
	bit 7, a
	jr nz, .l43b1
	ld a, $01
	jr .l43b3
.l43b1:
	ld a, $ff
.l43b3:
	add a, b
	ld l, $0f
	ld [hl], a
	ld l, $2a
	ld a, [hl]
	and a, a
	ret nz
	ld l, $0f
	ld a, [hl]
	add a, $46
	bit 7, a
	ret z
	ld a, $ba
	ld [hl], a
	ld l, $11
	ld a, $00
	ld [hl], a
	ret

; player animation script; states: Enguarde $00, Enguarde $03, Enguarde $23
EnguardeAnim_Swim:
	panim_sprite $61
	panim_end

; stops X, keeps him below the surface; also used for knockback and swap spin; states: Enguarde $01, Enguarde $16, Enguarde $2b
EnguardeState_Turn:
	ld hl, wDF10
	xor a, a
	ld [hl], a
	ld l, $2a
	ld a, [hl]
	and a, a
	ret nz
	ld l, $0f
	ld a, [hl]
	add a, $46
	bit 7, a
	ret z
	ld a, $ba
	ld [hl], a
	ld l, $11
	ld a, $00
	ld [hl], a
	ret

; player animation script; states: Enguarde $01
EnguardeAnim_Turn:
	panim_sprite $61
	frame 8, 3
	frame 9, 3
	panim_flip
	frame 0, 3
	panim_state $80

; plays wall-hit sound $1a on contact, keeps vertical control; states: Enguarde $02, Enguarde $04
EnguardeState_Stab:
	ld hl, wPlayerFlags
	ld a, [hl]
	swap a
	and a, $0f
	jr z, .l4402
	ld a, $1a
	ld [wSfxRequest2], a
.l4402:
	jp EnguardeVerticalControl

; player animation script; states: Enguarde $02
EnguardeAnim_Stab:
	panim_sprite $61
	frame 10, 3
	frame 11, 3
	frame 12, 3
	frame 11, 3
	panim_xvel $23
	frame 13, 3
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 4
	frame 4, 5
	panim_state $80

; player animation script; states: Enguarde $15, Enguarde $18
EnguardeAnim_BounceLaunched:
	panim_sprite $61

; loop point inside EnguardeAnim_BounceLaunched
EnguardeAnim_BounceLaunched_Loop:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_jump EnguardeAnim_BounceLaunched_Loop

; player animation script; states: Enguarde $14
EnguardeAnim_Defeated:
	panim_sprite $61
	panim_velocity $f1, $fb
	frame 15, 6
	frame 15, 6
	panim_end

; player animation script; states: Enguarde $16, Enguarde $2b
EnguardeAnim_KnockbackSwap:
	panim_sprite $61
	panim_velocity $c9, $b5
	frame 15, 6
	frame 15, 6
	panim_yvel $00
	frame 15, 6
	panim_state $80

; 44 big-endian handler pointers, index = wPlayerState & $7f; 0 = state does not exist
EllieStateHandlers:
	dwbe EllieState_Idle
	dwbe PlayerState_Turn
	dwbe EllieState_Walk
	dwbe EllieState_Walk
	dwbe EllieState_WaterSpray
	dwbe DixieEllieState_Jump
	dwbe DixieEllieState_Fall
	dwbe EllieState_Land
	dwbe PlayerState_Slide
	dwbe EllieState_WaterSpray
	dwbe EllieState_LaunchedSpray
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Defeated
	dwbe PlayerState_Bounce
	dwbe PlayerState_Knockback
	dwbe PlayerState_InBarrel
	dwbe EllieState_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Swim
	dwbe PlayerState_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_DoNothing

; 44 big-endian player animation script pointers, same index as the handler table
EllieStateAnims:
	dwbe EllieAnim_Idle
	dwbe EllieAnim_Turn
	dwbe EllieAnim_Walk
	dwbe EllieAnim_Walk
	dwbe EllieAnim_WaterSpray
	dwbe EllieAnim_Jump
	dwbe EllieAnim_Fall
	dwbe EllieAnim_Land
	dwbe EllieAnim_Slide
	dwbe EllieAnim_WaterSpray
	dwbe EllieAnim_LaunchedSpray
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe EllieAnim_Defeated
	dwbe EllieAnim_BounceKnockback
	dwbe EllieAnim_BounceKnockback
	dwbe PlayerAnim_InBarrel
	dwbe EllieAnim_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerAnim_Swim
	dwbe PlayerAnim_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe EllieAnim_SwapSpin

; ground transitions; if a hit is pending loads $84 but returns without storing it (missing ld [hl],a); states: Ellie $00
EllieState_Idle:
	ld hl, wPlayerFlags
	ld a, [hl]
	swap a
	and a, $0f
	jr z, .l44f5
	ld l, $13
	ld a, $84
	ret
.l44f5:
	ld b, $3f
	ld l, $1a
	bit 1, [hl]
	jr z, .l4503
	ld l, $29
	res 4, [hl]
	ld b, $0f
.l4503:
	jp CheckStateTransitions

; walk and run share this handler; states: Ellie $02, Ellie $03
EllieState_Walk:
	ld hl, wPlayerFlags
	ld a, [hl]
	swap a
	and a, $0f
	jr z, Jump_02_4516
	ld l, $13
	ld a, $84
	ld [hl], a
	ret

Jump_02_4516:
	ld hl, wPlayerFlags
	bit 1, [hl]
	jr z, .l4523
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4523:
	ld b, $0f
	call CheckStateTransitions
	ld c, $00
	ld a, [wForwardInput]
	and a, $12
	cp a, $10
	jr nz, .l4535
	ld c, $23
.l4535:
	cp a, $12
	jr nz, .l453b
	ld c, $23
.l453b:
	ld a, c
	call SetPlayerForwardSpeed
	and a, a
	jr nz, .l4557
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $07
	jr nz, .l4557
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l4557
	ld a, $80
	ld l, $13
	ld [hl], a
	ret
.l4557:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l4560
	dec a
	cpl
.l4560:
	ld b, $01
	ld c, $01
	cp a, $1e
	jr nc, .l456a
	ld c, $00
.l456a:
	cp a, $10
	jr nc, .l4570
	ld b, $02
.l4570:
	cp a, $08
	jr nc, .l4576
	ld b, $03
.l4576:
	ld l, $31
	ld a, [hl]
	cp a, b
	jr c, .l45a2
	xor a, a
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l45a2
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	bit 1, c
	jr z, .l458f
	inc a
.l458f:
	bit 0, c
	jr z, .l459f
	cp a, $02
	jr nz, .l4599
	ld a, $03
.l4599:
	cp a, $05
	jr nz, .l459f
	ld a, $06
.l459f:
	and a, $07
	ld [hl], a
.l45a2:
	ret

; only runs the Launched handler: no water shot is created; states: Ellie $0a
EllieState_LaunchedSpray:
	call PlayerState_Launched
	ret

; on frame 9 spawns object $44 (water shot) with cooldown; states: Ellie $04, Ellie $09
EllieState_WaterSpray:
	ld a, [wShopDone]
	and a, a
	ret nz
	ld hl, wPlayerFrame
	ld a, [hl]
	and a, $0f
	cp a, $09
	ret nz
	ld a, $14
	ld [wShopDone], a
	ld a, $07
	ld [wSfxRequest2], a
	ld hl, wDF05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld h, b
	ld l, c
	ld bc, $001c
	ld a, [wPlayerFacing]
	and a, a
	jp z, .l45d8
IF !_JP
	ld bc, hFFE4
ELIF _JP
	ld bc, hFFE5
ENDC
.l45d8:
	add hl, bc
	ld b, h
	ld c, l
	ld h, d
	ld l, e
IF !_JP
	ld de, hFFF5
ELIF _JP
	ld de, hBonusEndTimer
ENDC
	add hl, de
	ld d, h
	ld e, l
	ld a, $44
	call Func_00_249f
	ld hl, wPlayerFrame
	ld a, [hl]
	and a, $0f
	cp a, $09
	jr nz, .l45fb
	ld l, $15
	bit 0, [hl]
	ret z
	ld l, $0e
	xor a, a
	ld [hl], a
.l45fb:
	ret

; clamps speed to $23 then re-checks ground transitions; states: Ellie $07
EllieState_Land:
	ld l, $10
	call ClampSpeedEllie
	ld l, $0e
	call ClampSpeedEllie
	ld l, $15
	bit 0, [hl]
	ret z
	ld b, $3e
	jp CheckStateTransitions

; clamps [hl] to +-$23
ClampSpeedEllie:
	ld a, [hl]
	bit 7, a
	jr z, .l4617
	dec a
	cpl
.l4617:
	ld b, $23
	cp a, b
	jr c, .l461d
	ld a, b
.l461d:
	bit 7, [hl]
	jr z, .l4623
	dec a
	cpl
.l4623:
	ld [hl], a
	ret

; Launched handler plus B -> state $0a; states: Ellie $18
EllieState_Launched:
	call PlayerState_Launched
	ld a, [wForwardInput]
	bit 1, a
	ret z
	ld l, $13
	ld a, $8a
	ld [hl], a
	ld l, $0a
	ld a, $89
	ld [hl], a
	ret

; player animation script; states: Ellie $00
EllieAnim_Idle:
	panim_sprite $54
	panim_velocity $00, $00

; loop point inside EllieAnim_Idle
EllieAnim_Idle_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	panim_jump EllieAnim_Idle_Loop

; player animation script; states: Ellie $01
EllieAnim_Turn:
	panim_sprite $53
	panim_velocity $0d, $00
	frame 14, 3
	panim_flip
	frame 14, 3
	panim_state $80

; player animation script; states: Ellie $02, Ellie $03
EllieAnim_Walk:
	panim_velocity $19, $00
	panim_sprite $53
	frame 0, 3
	panim_end

; player animation script; states: Ellie $04, Ellie $09
EllieAnim_WaterSpray:
	panim_sprite $53
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 12, 3
	panim_state $80

; player animation script; states: Ellie $0a
EllieAnim_LaunchedSpray:
	panim_sprite $55
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	panim_sfx $0f, $87
	frame 12, 3
	panim_end

; player animation script; states: Ellie $05
EllieAnim_Jump:
	panim_sprite $55
	panim_xspeed $00
	frame 0, 3
	panim_27 $07
	frame 1, 3
	frame 2, 3
	frame 2, 6
	panim_sfx $0f, $87
	frame 2, 6
	frame 2, 6
	frame 2, 6
	panim_state $86

; player animation script; states: Ellie $06
EllieAnim_Fall:
	panim_sprite $55
	panim_xspeed $00
	panim_sfx $0f, $80
	frame 2, 3
	panim_end

; player animation script; states: Ellie $07
EllieAnim_Land:
	panim_sprite $55
	frame 2, 3
	frame 2, 3
	frame 2, 3
	panim_xtarget $00
	panim_state $80

; player animation script; states: Ellie $08
EllieAnim_Slide:
	panim_sprite $55

; loop point inside EllieAnim_Slide
EllieAnim_Slide_Loop:
	frame 2, 3
	panim_velocity $00, $00
	panim_jump EllieAnim_Slide_Loop

; player animation script; states: Ellie $15, Ellie $16
EllieAnim_BounceKnockback:
	panim_sprite $55
	frame 2, 3
	frame 2, 6
	panim_xspeed $00
	frame 2, 6
	frame 2, 3
	panim_sfx $0f, $87
	frame 2, 3
	panim_end

; player animation script; states: Ellie $18
EllieAnim_Launched:
	panim_sprite $55
	frame 2, 3
	frame 2, 6
	frame 2, 6
	frame 2, 3
	panim_sfx $0f, $87
	frame 2, 3
	panim_end

; player animation script; states: Ellie $14
EllieAnim_Defeated:
	panim_sprite $54
	panim_velocity $f3, $00
	frame 4, 6
	frame 4, 6
	panim_end

; player animation script; states: Ellie $2b
EllieAnim_SwapSpin:
	panim_sprite $54
	frame 4, 6
	panim_yvel $00
	panim_velocity $05, $00
	frame 4, 6
	frame 4, 6
	panim_state $80

; 44 big-endian handler pointers, index = wPlayerState & $7f; 0 = state does not exist
SquitterStateHandlers:
	dwbe SquitterState_Idle
	dwbe PlayerState_Turn
	dwbe SquitterState_Walk
	dwbe SquitterState_Walk
	dwbe SquitterState_WebShot
	dwbe KiddySquitterState_Jump
	dwbe KiddySquitterState_Fall
	dwbe SquitterState_Land
	dwbe PlayerState_Slide
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Defeated
	dwbe PlayerState_Bounce
	dwbe PlayerState_Knockback
	dwbe PlayerState_InBarrel
	dwbe PlayerState_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Swim
	dwbe PlayerState_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_DoNothing

; 44 big-endian player animation script pointers, same index as the handler table
SquitterStateAnims:
	dwbe SquitterAnim_Idle
	dwbe SquitterAnim_Turn
	dwbe SquitterAnim_Walk
	dwbe SquitterAnim_Walk
	dwbe SquitterAnim_WebShot
	dwbe SquitterAnim_Jump
	dwbe SquitterAnim_Fall
	dwbe SquitterAnim_Land
	dwbe SquitterAnim_Slide
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe SquitterAnim_Defeated
	dwbe SquitterAnim_BounceKnockback
	dwbe SquitterAnim_BounceKnockback
	dwbe PlayerAnim_InBarrel
	dwbe SquitterAnim_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerAnim_Swim
	dwbe PlayerAnim_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe SquitterAnim_SwapSpin

; states: Squitter $07
SquitterState_Land:
	ld hl, wDF29
	bit 4, [hl]
	jr nz, .l4786
	ld l, $10
	call ClampSpeedSquitter
	ld l, $0e
	call ClampSpeedSquitter
.l4786:
	ld l, $15
	bit 0, [hl]
	ret z
	ld b, $3e
	jp CheckStateTransitions

; clamps [hl] to +-$23 (copy)
ClampSpeedSquitter:
	ld a, [hl]
	bit 7, a
	jr z, .l4797
	dec a
	cpl
.l4797:
	ld b, $23
	cp a, b
	jr c, .l479d
	ld a, b
.l479d:
	bit 7, [hl]
	jr z, .l47a3
	dec a
	cpl
.l47a3:
	ld [hl], a
	ret

; walk and run; states: Squitter $02, Squitter $03
SquitterState_Walk:
	ld hl, wPlayerFlags
	res 0, [hl]
	jp Jump_02_4516

; states: Squitter $00
SquitterState_Idle:
	ld hl, wPlayerFlags
	ld b, $3f
	bit 1, [hl]
	jr z, .l47b8
	ld b, $0f
.l47b8:
	jp CheckStateTransitions

; player animation script; states: Squitter $00
SquitterAnim_Idle:
	panim_sprite $5d
	panim_velocity $00, $00

; loop point inside SquitterAnim_Idle
SquitterAnim_Idle_Loop:
	frame 8, 6
	frame 9, 6
	frame 10, 6
	frame 11, 6
	frame 10, 6
	frame 9, 6
	panim_jump SquitterAnim_Idle_Loop

; player animation script; states: Squitter $01
SquitterAnim_Turn:
	panim_sprite $5d
	panim_velocity $00, $00
	frame 8, 3
	panim_flip
	frame 8, 3
	panim_state $80

; player animation script; states: Squitter $02, Squitter $03
SquitterAnim_Walk:
	panim_velocity $19, $00
	panim_sprite $5d
	frame 0, 3
	panim_end

; ret; the web itself is spawned by 05:5c6c; states: Squitter $04
SquitterState_WebShot:
	ret

; player animation script; states: Squitter $04
SquitterAnim_WebShot:
	panim_state $80

; player animation script; states: Squitter $05
SquitterAnim_Jump:
	panim_sprite $5e
	panim_xspeed $00
	frame 1, 3
	panim_27 $07
	frame 2, 3
	frame 3, 3
	frame 4, 6
	frame 4, 6
	panim_sfx $0f, $87
	frame 4, 6
	frame 4, 6
	frame 4, 6
	frame 4, 6
	panim_state $86

; player animation script; states: Squitter $06
SquitterAnim_Fall:
	panim_sprite $5e
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 4, 3
	panim_end

; player animation script; states: Squitter $07
SquitterAnim_Land:
	panim_sprite $5e
	frame 3, 3
	frame 2, 3
	frame 1, 3
	frame 0, 3
	panim_xtarget $00
	panim_state $80

; player animation script; states: Squitter $08
SquitterAnim_Slide:
	panim_sprite $5e

; loop point inside SquitterAnim_Slide
SquitterAnim_Slide_Loop:
	frame 4, 3
	panim_velocity $00, $00
	panim_jump SquitterAnim_Slide_Loop

; player animation script; states: Squitter $15, Squitter $16
SquitterAnim_BounceKnockback:
	panim_sprite $5e
	frame 3, 3
	frame 4, 6
	panim_xspeed $00
	frame 4, 6
	frame 4, 3
	panim_sfx $0f, $87
	frame 4, 3
	panim_end

; player animation script; states: Squitter $18
SquitterAnim_Launched:
	panim_sprite $5e
	frame 3, 3
	frame 4, 6
	frame 4, 6
	frame 4, 3
	panim_sfx $0f, $87
	frame 4, 3
	panim_end

; player animation script; states: Squitter $14
SquitterAnim_Defeated:
	panim_sprite $5d
	panim_velocity $f3, $00
	frame 12, 6
	panim_end

; player animation script; states: Squitter $2b
SquitterAnim_SwapSpin:
	panim_sprite $5d
	frame 12, 6
	panim_yvel $00
	panim_velocity $fb, $00
	frame 12, 6
	frame 12, 6
	panim_state $80

; 44 big-endian handler pointers, index = wPlayerState & $7f; 0 = state does not exist
TobogganStateHandlers:
	dwbe TobogganState_Ride
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe TobogganState_Jump
	dwbe TobogganState_Fall
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe TobogganState_Defeated
	dwbe TobogganState_Fall
	dwbe TobogganState_Fall
	dwbe PlayerState_InBarrel
	dwbe PlayerState_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_Swim
	dwbe PlayerState_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe TobogganState_Defeated

; 44 big-endian player animation script pointers, same index as the handler table
TobogganStateAnims:
	dwbe TobogganAnim_Ride
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe TobogganAnim_Jump
	dwbe TobogganAnim_Fall
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe TobogganAnim_Defeated
	dwbe TobogganAnim_Fall
	dwbe TobogganAnim_Fall
	dwbe PlayerAnim_InBarrel
	dwbe TobogganAnim_Launched
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerAnim_Swim
	dwbe PlayerAnim_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe TobogganAnim_SwapSpin

; frame from slope, constant target X speed $32; states: Toboggan $00
TobogganState_Ride:
	call SetTobogganSprite
	ld hl, wPlayerFacing
	res 0, [hl]
	ld hl, wDF00
	ld b, $03
	call CheckStateTransitions
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $15
	bit 0, [hl]
	ret z
	ld l, $14
	ld a, [hl]
	and a, $0f
	bit 3, a
	jr z, .l490f
	and a, $07
	dec a
	cpl
.l490f:
	add a, $06
	bit 7, a
	jr z, .l4916
	xor a, a
.l4916:
	cp a, $0b
	jr c, .l491c
	ld a, $0a
.l491c:
	ld b, a
	ld l, $0a
	ld a, [hl]
	and a, $3f
	cp a, b
	ld a, b
	jr z, .l4927
	ld [hl], a
.l4927:
	dec a
	ld b, $00
	ld c, a
	ld d, $00
	ld hl, UnusedTobogganSlopeSpeeds
	ld e, $16
	bit 5, a
	jr z, .l4938
	ld e, $00
.l4938:
	add hl, de
	add hl, bc
	ld a, [hl]
	ld hl, wPlayerTargetXVel
	ld a, $32
	ld [hl], a
	ld l, $0f
	ld a, $28
	ld [hl], a
	ld a, [wLevelEndTimer]
	and a, a
	ret z
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $10
	ld [hl], a
	ret

; 2 x 22 bytes, speed per slope frame; the value read is immediately overwritten with $32, so the table has no effect
UnusedTobogganSlopeSpeeds:
	db $1e, $1e, $1e, $1e, $1c, $1c, $16, $13, $10, $10, $10, $26, $26, $26, $26, $23
	db $23, $1c, $18, $15, $15, $15, $2f, $2f, $2f, $2f, $2b, $2b, $22, $1e, $1a, $1a
	db $1a, $37, $37, $37, $37, $32, $32, $28, $23, $1e, $1e, $1e

; wPlayerSprite = $77 + hKong
SetTobogganSprite:
	ld hl, wDF0B
	ld a, [hFFAC]
	add a, $77
	ld [hl], a
	ret

; player animation script: frame 5 + end
TobogganAnim_Ride:
	db $17, $95

; only refreshes the sprite; states: Toboggan $05
TobogganState_Jump:
	jp SetTobogganSprite

; player animation script; states: Toboggan $05
TobogganAnim_Jump:
	panim_yvel $bf
	panim_xspeed $28
	frame 8, 3
	panim_27 $07
	frame 8, 3
	frame 8, 3
	frame 8, 6
	frame 8, 6
	panim_sfx $0f, $80
	frame 8, 6
	frame 8, 6
	frame 8, 6
	frame 8, 6
	panim_state $80

; air steering using TobogganAirSpeeds; also knockback/bounce; states: Toboggan $06, Toboggan $15, Toboggan $16
TobogganState_Fall:
	call SetTobogganSprite
	ld d, $00
	ld hl, TobogganAirSpeedsRocketeer
	ld a, [hFFA6]
	cp a, $15
	jr z, .l49b4
	ld hl, TobogganAirSpeeds
.l49b4:
	ld e, $01
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l49bf
	ld e, $02
.l49bf:
	bit 5, a
	jr z, .l49c5
	ld e, $00
.l49c5:
	add hl, de
	ld a, [hl]
	ld hl, wPlayerTargetXVel
	ld [hl], a
	ld l, $0a
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld a, [hl]
	and a, $3f
	cp a, $08
	ret z
	jr nc, .l49dd
	inc a
	ld [hl], a
	ret
.l49dd:
	dec a
	ld [hl], a
	ret

; level $15: back/neutral/forward = $1c,$23,$2b
TobogganAirSpeedsRocketeer:
	frame 7, 3

; other levels: $23,$2b,$32 (overlaps the previous table)
TobogganAirSpeeds:
	frame 8, 6
	frame 10, 6
	frame 12, 5

; player animation script; states: Toboggan $06, Toboggan $15, Toboggan $16
TobogganAnim_Fall:
	panim_xspeed $00
	panim_sfx $0f, $80
	panim_end
	panim_sfx $0f, $80
	panim_end

; player animation script; states: Toboggan $18
TobogganAnim_Launched:
	panim_sfx $0f, $80
	frame 8, 6
	panim_end

; sprite refresh, faces right; also used for swap spin; states: Toboggan $14, Toboggan $2b
TobogganState_Defeated:
	call SetTobogganSprite
	ld hl, wPlayerFacing
	res 0, [hl]
	ret

; player animation script; states: Toboggan $14
TobogganAnim_Defeated:
	panim_velocity $f3, $00
	frame 8, 6
	panim_end

; player animation script; states: Toboggan $2b
TobogganAnim_SwapSpin:
	frame 8, 6
	panim_yvel $00
	panim_velocity $fb, $00
	frame 8, 6
	frame 8, 6
	panim_state $80

; 47 big-endian handler pointers, index = wPlayerState & $7f; 0 = state does not exist
KiddyStateHandlers:
	dwbe KongState_Idle
	dwbe PlayerState_Turn
	dwbe KongState_Walk
	dwbe KongState_Run
	dwbe KongState_Attack
	dwbe KiddySquitterState_Jump
	dwbe KiddySquitterState_Fall
	dwbe KongState_Land
	dwbe PlayerState_Slide
	dwbe KongState_HelicopterSpin
	dwbe KongState_ClimbIdle
	dwbe KongState_ClimbUp
	dwbe KongState_ClimbDown
	dwbe KongState_ClimbTurn
	dwbe KongState_ClimbDismount
	dwbe KongState_HangIdle
	dwbe KongState_HangMove
	dwbe KongState_ClimbEnterFromTop
	dwbe KongState_Duck
	dwbe KongState_StandUp
	dwbe PlayerState_Defeated
	dwbe PlayerState_Bounce
	dwbe PlayerState_Knockback
	dwbe PlayerState_InBarrel
	dwbe PlayerState_Launched
	dwbe KongState_PickUp
	dwbe KongState_CarryIdle
	dwbe KongState_CarryWalk
	dwbe KongState_CarryJump
	dwbe KongState_CarryFall
	dwbe KongState_Throw
	dwbe KongState_PutDown
	dwbe KongState_SnapToObject
	dwbe KongState_CarrySlide
	dwbe KongState_CarryLand
	dwbe PlayerState_Swim
	dwbe PlayerState_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_DoNothing
	dwbe KongState_WallCling
	dwbe KongState_Updraft
	dwbe PlayerState_DoNothing

; 47 big-endian player animation script pointers, same index as the handler table
KiddyStateAnims:
	dwbe KiddyAnim_Idle
	dwbe KiddyAnim_Turn
	dwbe KiddyAnim_Walk
	dwbe KiddyAnim_Run
	dwbe KiddyAnim_Roll
	dwbe KiddyAnim_Jump
	dwbe KiddyAnim_Fall
	dwbe KiddyAnim_Land
	dwbe KiddyAnim_Slide
	dwbe KongAnim_HelicopterSpin
	dwbe KiddyAnim_ClimbIdle
	dwbe KiddyAnim_ClimbUpDown
	dwbe KiddyAnim_ClimbUpDown
	dwbe KiddyAnim_ClimbTurn
	dwbe KiddyAnim_ClimbDismount
	dwbe KiddyAnim_HangIdle
	dwbe KiddyAnim_HangMove
	dwbe KiddyAnim_ClimbEnterFromTop
	dwbe KiddyAnim_Duck
	dwbe KiddyAnim_StandUp
	dwbe KiddyAnim_Defeated
	dwbe KiddyAnim_Bounce
	dwbe KiddyAnim_Knockback
	dwbe PlayerAnim_InBarrel
	dwbe KiddyAnim_Launched
	dwbe KiddyAnim_PickUp
	dwbe KiddyAnim_CarryIdle
	dwbe KiddyAnim_CarryWalk
	dwbe KiddyAnim_CarryJump
	dwbe KiddyAnim_CarryFall
	dwbe KiddyAnim_Throw
	dwbe KiddyAnim_PutDown
	dwbe KiddyAnim_SnapToObject
	dwbe KiddyAnim_CarrySlide
	dwbe KiddyAnim_CarryLand
	dwbe KiddyAnim_Swim
	dwbe KiddyAnim_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe KongAnim_SwapSpin
	dwbe KiddyAnim_WallCling
	dwbe KiddyAnim_Updraft
	dwbe KongAnim_TagInSpin

; no B action in the air; states: Kiddy $05, Squitter $05
KiddySquitterState_Jump:
	ld b, $86
	ld hl, wPlayerContact
	bit 0, [hl]
	jr z, .l4add
	dec l
	bit 4, [hl]
	jr z, .l4add
	ld l, $13
	ld [hl], b
	xor a, a
	ld l, $11
	ld [hl], a
	ret
.l4add:
	ld l, $13
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l4afa
	call UnhidePlayer
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $29
	res 4, [hl]
	jr .l4b1a
.l4afa:
	ld a, [wForwardInput]
	ld l, $14
	bit 2, [hl]
	ld l, $13
	jr nz, .l4b10
	and a, $12
	cp a, $12
	jr nz, .l4b10
	ld a, $28
	jp SetPlayerForwardSpeed
.l4b10:
	bit 4, a
	jr z, .l4b1a
	ld a, $23
	call SetPlayerForwardSpeed
	ret
.l4b1a:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

; states: Kiddy $06, Squitter $06
KiddySquitterState_Fall:
	ld hl, wPlayerFacing
	ld a, [wForwardInput]
	bit 5, a
	jr z, Jump_02_4b45
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $29
	res 4, [hl]
	ret

; unreachable: forward+B while falling would set target X speed $2d
UnusedKiddyFallBoost:
	ld a, [wForwardInput]
	and a, $12
	cp a, $12
	jr nz, Jump_02_4b45
	ld a, $2d
	jp SetPlayerForwardSpeed

Jump_02_4b45:
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l4b51
	ld a, $1e
	jp SetPlayerForwardSpeed
.l4b51:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

; player animation script; states: Kiddy $00
KiddyAnim_Idle:
	panim_velocity $00, $00
	panim_sprite $5b

; loop point inside KiddyAnim_Idle
KiddyAnim_Idle_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 5, 6
	frame 6, 6
	frame 5, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	panim_jump KiddyAnim_Idle_Loop

; player animation script; states: Kiddy $01
KiddyAnim_Turn:
	panim_velocity $00, $00
	panim_sprite $58
	frame 0, 3
	panim_flip
	frame 0, 3
	panim_state $80

; player animation script; states: Kiddy $03
KiddyAnim_Run:
	panim_velocity $23, $00
	panim_sprite $59
	frame 0, 3
	panim_end

; player animation script; states: Kiddy $02
KiddyAnim_Walk:
	panim_velocity $19, $00
	panim_sprite $47
	frame 0, 3
	panim_end

; player animation script; states: Kiddy $12
KiddyAnim_Duck:
	panim_sprite $48
	panim_velocity $00, $00
	frame 0, 3
	frame 1, 3

; loop point inside KiddyAnim_Duck
KiddyAnim_Duck_Loop:
	frame 2, 3
	panim_jump KiddyAnim_Duck_Loop

; player animation script; states: Kiddy $13
KiddyAnim_StandUp:
	panim_sprite $48
	panim_velocity $00, $00
	frame 1, 3
	frame 0, 3
	panim_state $80

; player animation script; states: Kiddy $04
KiddyAnim_Roll:
	panim_sprite $4b
	frame 1, 3
	frame 2, 3

; loop point inside KiddyAnim_Roll
KiddyAnim_Roll_Loop:
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	frame 9, 3
	frame 10, 3
	panim_jumpif $00, KiddyAnim_Roll_Loop
	panim_velocity $00, $00
	frame 11, 3
	frame 12, 6
	panim_state $80

; player animation script; states: Kiddy $0a
KiddyAnim_ClimbIdle:
	panim_sprite $49
	panim_velocity $00, $ba

; loop point inside KiddyAnim_ClimbIdle
KiddyAnim_ClimbIdle_Loop:
	frame 0, 3
	panim_jump KiddyAnim_ClimbIdle_Loop

; player animation script; states: Kiddy $0b, Kiddy $0c
KiddyAnim_ClimbUpDown:
	panim_sprite $49
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

; player animation script; states: Kiddy $0d
KiddyAnim_ClimbTurn:
	panim_velocity $00, $ba
	panim_sprite $4a
	frame 0, 3
	frame 2, 3
	panim_flip
	frame 2, 3
	frame 0, 3
	panim_state $8a

; player animation script; states: Kiddy $15
KiddyAnim_Bounce:
	panim_sprite $4b

; loop point inside KiddyAnim_Bounce
KiddyAnim_Bounce_Loop:
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_xspeed $00
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	panim_jump KiddyAnim_Bounce_Loop

; player animation script; states: Kiddy $18
KiddyAnim_Launched:
	panim_sprite $4b

; loop point inside KiddyAnim_Launched
KiddyAnim_Launched_Loop:
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_sfx $0f, $87
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_sfx $0f, $87
	frame 8, 3
	panim_jump KiddyAnim_Launched_Loop

; player animation script; states: Kiddy $20
KiddyAnim_SnapToObject:
	panim_velocity $00, $ba
	panim_sprite $4c
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_end

; player animation script; states: Kiddy $14
KiddyAnim_Defeated:
	panim_sprite $51
	frame 0, 6
	panim_xspeed $00
	frame 1, 6
	frame 1, 6
	frame 1, 6
	frame 2, 3
	frame 3, 3

; loop point inside KiddyAnim_Defeated
KiddyAnim_Defeated_Loop:
	frame 4, 3
	panim_jumpif $00, KiddyAnim_Defeated_Loop
	panim_xvel $00
	frame 5, 6
	frame 6, 6
	frame 7, 6
	frame 8, 6
	frame 9, 6
	frame 10, 6
	frame 11, 6
	frame 12, 6
	frame 13, 6
	frame 14, 6
	frame 14, 6

Anim_02_4c11:
	frame 15, 6
	frame 15, 6
	panim_setloop $0c

; loop point inside KiddyAnim_Defeated
KiddyAnim_Defeated_Loop2:
	frame 16, 3
	frame 17, 3
	frame 18, 3
	frame 19, 3
	panim_loop KiddyAnim_Defeated_Loop2
	panim_stop

; player animation script; states: Kiddy $19
KiddyAnim_PickUp:
	panim_velocity $00, $00
	panim_sprite $4d
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_state $9a

; player animation script; states: Kiddy $1a
KiddyAnim_CarryIdle:
	panim_sprite $4e
	panim_velocity $00, $00
	frame 0, 6
	panim_end

; player animation script; states: Kiddy $1b
KiddyAnim_CarryWalk:
	panim_velocity $1e, $00
	panim_sprite $4e
	frame 0, 3
	panim_end

; player animation script; states: Kiddy $1c
KiddyAnim_CarryJump:
	panim_sprite $4e
	panim_xspeed $00
	panim_wait $03
	panim_27 $07
	panim_wait $12
	panim_sfx $05, $9d
	panim_end

; player animation script; states: Kiddy $1d
KiddyAnim_CarryFall:
	panim_sprite $4e
	panim_xspeed $00
	panim_sfx $0f, $9a
	panim_end

; player animation script; states: Kiddy $1e
KiddyAnim_Throw:
	panim_velocity $00, $ba
	panim_sprite $4f
	frame 0, 3
	frame 1, 3
	frame 2, 6
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_velocity $00, $00
	frame 8, 3
	frame 9, 3
	frame 10, 3
	panim_state $80

; player animation script; states: Kiddy $1f
KiddyAnim_PutDown:
	panim_velocity $00, $00
	panim_sprite $4d
	frame 4, 3
	frame 3, 3
	frame 2, 3
	frame 1, 3
	frame 0, 3
	panim_state $80

; player animation script; states: Kiddy $22
KiddyAnim_CarryLand:
	panim_sprite $4e
	panim_xspeed $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	panim_state $9a

; player animation script; states: Kiddy $21
KiddyAnim_CarrySlide:
	panim_sprite $4e

; loop point inside KiddyAnim_CarrySlide
KiddyAnim_CarrySlide_Loop:
	frame 5, 3
	panim_velocity $00, $00
	panim_jump KiddyAnim_CarrySlide_Loop

; player animation script; states: Kiddy $23
KiddyAnim_Swim:
	panim_sprite $52
	panim_end

; player animation script; states: Kiddy $24
KiddyAnim_SwimTurn:
	panim_sprite $57
	frame 0, 3
	frame 1, 3
	panim_flip
	frame 0, 3
	panim_state $a3

; player animation script; states: Kiddy $0f
KiddyAnim_HangIdle:
	panim_sprite $5c
	frame 7, 3
	panim_end

; player animation script; states: Kiddy $10
KiddyAnim_HangMove:
	panim_sprite $5c
	frame 0, 3
	panim_end

; player animation script; states: Kiddy $05
KiddyAnim_Jump:
	panim_sprite $60
	panim_xspeed $14
	frame 0, 3
	panim_27 $07
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 7, 6
	frame 7, 6
	frame 8, 6
	frame 8, 6
	panim_state $86

; player animation script; states: Kiddy $06
KiddyAnim_Fall:
	panim_sprite $60
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 9, 3
	panim_end

; player animation script; states: Kiddy $07
KiddyAnim_Land:
	panim_sprite $60
	frame 8, 3
	frame 9, 3
	frame 10, 3
	panim_xtarget $00
	panim_state $80

; player animation script; states: Kiddy $08
KiddyAnim_Slide:
	panim_sprite $60

; loop point inside KiddyAnim_Slide
KiddyAnim_Slide_Loop:
	frame 7, 3
	panim_velocity $00, $00
	panim_jump KiddyAnim_Slide_Loop

; player animation script; states: Kiddy $16
KiddyAnim_Knockback:
	panim_sprite $60
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 6, 3
	frame 7, 6
	panim_velocity $00, $00
	panim_end

; player animation script; states: Kiddy $11
KiddyAnim_ClimbEnterFromTop:
	panim_sprite $60
	panim_xspeed $00
	frame 6, 3
	frame 7, 3
	panim_end

; player animation script; states: Kiddy $0e
KiddyAnim_ClimbDismount:
	panim_sprite $60
	panim_velocity $28, $ba
	frame 0, 3
	frame 2, 3
	frame 4, 3
	frame 6, 3
	frame 8, 3
	panim_state $86

; 47 big-endian handler pointers, index = wPlayerState & $7f; 0 = state does not exist
DixieStateHandlers:
	dwbe KongState_Idle
	dwbe PlayerState_Turn
	dwbe KongState_Walk
	dwbe KongState_Run
	dwbe KongState_Attack
	dwbe DixieEllieState_Jump
	dwbe DixieEllieState_Fall
	dwbe KongState_Land
	dwbe PlayerState_Slide
	dwbe KongState_HelicopterSpin
	dwbe KongState_ClimbIdle
	dwbe KongState_ClimbUp
	dwbe KongState_ClimbDown
	dwbe KongState_ClimbTurn
	dwbe KongState_ClimbDismount
	dwbe KongState_HangIdle
	dwbe KongState_HangMove
	dwbe KongState_ClimbEnterFromTop
	dwbe KongState_Duck
	dwbe KongState_StandUp
	dwbe PlayerState_Defeated
	dwbe PlayerState_Bounce
	dwbe PlayerState_Knockback
	dwbe PlayerState_InBarrel
	dwbe PlayerState_Launched
	dwbe KongState_PickUp
	dwbe KongState_CarryIdle
	dwbe KongState_CarryWalk
	dwbe KongState_CarryJump
	dwbe KongState_CarryFall
	dwbe KongState_Throw
	dwbe KongState_PutDown
	dwbe KongState_SnapToObject
	dwbe KongState_CarrySlide
	dwbe KongState_CarryLand
	dwbe PlayerState_Swim
	dwbe PlayerState_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe PlayerState_DoNothing
	dwbe KongState_WallCling
	dwbe KongState_Updraft
	dwbe PlayerState_DoNothing

; 47 big-endian player animation script pointers, same index as the handler table
DixieStateAnims:
	dwbe DixieAnim_Idle
	dwbe DixieAnim_Turn
	dwbe DixieAnim_Walk
	dwbe DixieAnim_Run
	dwbe DixieAnim_PonytailSpin
	dwbe DixieAnim_Jump
	dwbe DixieAnim_Fall
	dwbe DixieAnim_Land
	dwbe DixieAnim_Slide
	dwbe KongAnim_HelicopterSpin
	dwbe DixieAnim_ClimbIdle
	dwbe DixieAnim_ClimbUpDown
	dwbe DixieAnim_ClimbUpDown
	dwbe DixieAnim_ClimbTurn
	dwbe DixieAnim_ClimbDismount
	dwbe DixieAnim_HangIdle
	dwbe DixieAnim_HangMove
	dwbe DixieAnim_ClimbEnterFromTop
	dwbe DixieAnim_Duck
	dwbe DixieAnim_StandUp
	dwbe DixieAnim_Defeated
	dwbe DixieAnim_Bounce
	dwbe DixieAnim_Knockback
	dwbe PlayerAnim_InBarrel
	dwbe DixieAnim_Launched
	dwbe DixieAnim_PickUp
	dwbe DixieAnim_CarryIdle
	dwbe DixieAnim_CarryWalk
	dwbe DixieAnim_CarryJump
	dwbe DixieAnim_CarryFall
	dwbe DixieAnim_Throw
	dwbe DixieAnim_PutDown
	dwbe DixieAnim_SnapToObject
	dwbe DixieAnim_CarrySlide
	dwbe DixieAnim_CarryLand
	dwbe PlayerAnim_Swim
	dwbe PlayerAnim_SwimTurn
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe 0
	dwbe KongAnim_SwapSpin
	dwbe DixieAnim_WallCling
	dwbe DixieAnim_Updraft
	dwbe KongAnim_TagInSpin

; states: Kiddy $00, Dixie $00
KongState_Idle:
	call TryPickUpObject
	ld hl, wPlayerContact
	bit 4, [hl]
	jr nz, .l4db8
	ld l, $1a
	ld b, $bf
	bit 1, [hl]
	jr z, .l4dba
	ld b, $8f
	jr .l4dba
.l4db8:
	ld b, $0a
.l4dba:
	call CheckStateTransitions
	ld l, $13
	ld a, [hl]
	cp a, $84
	ret nz
	ld a, $0f
	jp SetPlayerForwardSpeed

; player animation script; states: Dixie $00
DixieAnim_Idle:
	panim_velocity $00, $00
	panim_sprite $24

; loop point inside DixieAnim_Idle
DixieAnim_Idle_Loop:
	frame 0, 6
	frame 1, 6
	frame 2, 6
	frame 3, 6
	frame 4, 6
	frame 3, 6
	frame 2, 6
	frame 1, 6
	panim_setloop $0a

; loop point inside DixieAnim_Idle
DixieAnim_Idle_Loop2:
	frame 0, 6
	panim_loop DixieAnim_Idle_Loop2
	panim_jump DixieAnim_Idle_Loop

; flips facing, then sets walk/run target speed $19/$23; states: Kiddy $01, Dixie $01, Ellie $01, Squitter $01
PlayerState_Turn:
	ld b, $07
	call CheckStateTransitions
	ld l, $29
	res 4, [hl]
	ld l, $15
	bit 4, [hl]
	jr z, .l4df4
	ld l, $10
	xor a, a
	ld [hl], a
	ld l, $0e
	ld [hl], a
.l4df4:
	ld l, $13
	ld a, [hl]
	and a, $7f
	cp a, $01
	jr z, .l4e0a
	ld l, $29
	bit 3, [hl]
	jr nz, .l4e0a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l4e0a:
	ld d, $19
	ld e, $23
	ld c, $00
	ld a, [wDEA1]
	bit 4, a
	jr z, .l4e1f
	ld c, d
	bit 1, a
	jr z, .l4e2e
	ld c, e
	jr .l4e2e
.l4e1f:
	bit 5, a
	jr z, .l4e2e
	ld c, d
	bit 1, a
	jr z, .l4e29
	ld c, e
.l4e29:
	ld a, c
	dec a
	cpl
	jr .l4e2f
.l4e2e:
	ld a, c
.l4e2f:
	ld l, $0e
	ld [hl], a
	ld l, $1a
	res 1, [hl]
	ret

; player animation script; states: Dixie $01
DixieAnim_Turn:
	panim_sprite $27
	frame 1, 3
	panim_flip
	frame 1, 3
	panim_state $80

; target speed $19; animation rate from X speed; states: Kiddy $02, Dixie $02
KongState_Walk:
	call TryPickUpObject
	ld hl, wPlayerFlags
	bit 1, [hl]
	jr z, .l4e4e
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4e4e:
	ld b, $8f
	call CheckStateTransitions
	ld c, $00
	ld a, [wForwardInput]
	and a, $12
	cp a, $10
	jr nz, .l4e60
	ld c, $19
.l4e60:
	ld a, c
	call SetPlayerForwardSpeed
	and a, a
	jr nz, .l4e80
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $03
	jr z, .l4e74
	cp a, $07
	jr nz, .l4e80
.l4e74:
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l4e80
	ld a, $80
	ld l, $13
	ld [hl], a
	ret
.l4e80:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l4e89
	dec a
	cpl
.l4e89:
	ld b, $01
	cp a, $10
	jr nc, .l4e91
	ld b, $01
.l4e91:
	cp a, $08
	jr nc, .l4e97
	ld b, $02
.l4e97:
	ld l, $31
	ld a, [hl]
	cp a, b
	jr c, .l4eae
	xor a, a
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l4eae
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
.l4eae:
	ld l, $13
	ld a, [hl]
	cp a, $84
	ret nz
	ld a, $23
	jp SetPlayerForwardSpeed

; player animation script; states: Dixie $02
DixieAnim_Walk:
	panim_velocity $19, $00
	panim_sprite $22
	frame 0, 3
	panim_end

; target speed $23; animation rate from X speed; states: Kiddy $03, Dixie $03
KongState_Run:
	call TryPickUpObject
	ld hl, wPlayerFlags
	bit 1, [hl]
	jr z, .l4ed0
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4ed0:
	ld b, $af
	call CheckStateTransitions
	ld c, $00
	ld a, [wForwardInput]
	and a, $12
	cp a, $12
	jr nz, .l4ee2
	ld c, $23
.l4ee2:
	ld a, c
	call SetPlayerForwardSpeed
	and a, a
	jr nz, .l4f02
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $03
	jr z, .l4ef6
	cp a, $07
	jr nz, .l4f02
.l4ef6:
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l4f02
	ld a, $80
	ld l, $13
	ld [hl], a
	ret
.l4f02:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l4f0b
	dec a
	cpl
.l4f0b:
	ld b, $01
	cp a, $18
	jr nc, .l4f13
	ld b, $01
.l4f13:
	cp a, $0c
	jr nc, .l4f19
	ld b, $02
.l4f19:
	ld l, $31
	ld a, [hl]
	cp a, b
	jr c, .l4f30
	xor a, a
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l4f30
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
.l4f30:
	ld l, $13
	ld a, [hl]
	cp a, $84
	jr nz, .l4f3c
	ld a, $23
	call SetPlayerForwardSpeed
.l4f3c:
	ld a, [hl]
	cp a, $80
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $3f
	cp a, $07
	ret z
	ld l, $13
	ld a, $03
	ld [hl], a
	ret

; player animation script; states: Dixie $03
DixieAnim_Run:
	panim_velocity $23, $00
	panim_sprite $23
	frame 0, 3
	panim_end

; Kiddy roll / Dixie ponytail spin; may leave a ledge for $14 (Kiddy) or $05 (Dixie) frames; enemy hit with B held repeats and adds $0a speed up to $32; states: Kiddy $04, Dixie $04
KongState_Attack:
	ld hl, wDF00
	ld d, $14
	ld a, [hl]
	and a, a
	jr z, .l4f60
	ld d, $05
.l4f60:
	ld l, $15
	bit 0, [hl]
	jr z, .l4f75
	ld l, $2c
	xor a, a
	ld [hl], a
.l4f6a:
	ld l, $0f
	xor a, a
	ld [hl], a
	ld a, $46
	ld l, $11
	ld [hl], a
	jr .l4f96
.l4f75:
	bit 1, [hl]
	jr z, .l4f7f
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l4f7f:
	ld l, $2c
	ld a, [hl]
	ld c, a
	cp a, d
	jr z, .l4f6a
	inc [hl]
	and a, a
	jr nz, .l4f8e
	ld l, $11
	xor a, a
	ld [hl], a
.l4f8e:
	ld l, $0f
	ld a, $ba
	sla c
	add a, c
	ld [hl], a
.l4f96:
	ld l, $29
	bit 1, [hl]
	jr z, .l4fd0
	res 1, [hl]
	ld l, $30
	ld a, [hl]
	and a, a
	jr nz, .l4fd0
	ld a, $1a
	ld [wSfxRequest2], a
	ld a, [wForwardInput]
	bit 1, a
	jr z, .l4fd0
	ld l, $13
	ld a, $84
	ld [hl], a
	ld l, $0e
	ld a, [hl]
	bit 7, a
	jr nz, .l4fc6
	cp a, $32
	ret nc
	add a, $0a
	ld [hl], a
	ld l, $10
	ld [hl], a
	ret
.l4fc6:
	cp a, $ce
	ret c
	sub a, $0a
	ld [hl], a
	ld l, $10
	ld [hl], a
	ret
.l4fd0:
	ld l, $0a
	ld a, [hl]
	and a, $1f
	cp a, $01
	jr z, .l4fee
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l4fee
	ld l, $13
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l4fee:
	ld a, [wForwardInput]
	bit 5, a
	ret z
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $0e
	ld a, [hl]
	dec a
	cpl
	ld [hl+], a
	inc l
	xor a, a
	ld [hl+], a
	ld l, $1a
	res 1, [hl]
	ret

; player animation script; states: Dixie $04
DixieAnim_PonytailSpin:
	panim_sprite $2a
	frame 1, 3
	frame 2, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	frame 9, 3
	panim_jumpif $00, DixieAnim_PonytailSpin_Loop
	frame 10, 3
	frame 11, 3
	panim_velocity $00, $00
	frame 12, 3
	frame 13, 3
	frame 14, 3
	frame 15, 3
	panim_state $80

; loop point inside DixieAnim_PonytailSpin
DixieAnim_PonytailSpin_Loop:
	panim_sprite $25
	frame 0, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	panim_jumpif $00, DixieAnim_PonytailSpin_Loop
	panim_sprite $2a
	frame 10, 3
	frame 11, 3
	panim_velocity $00, $00
	frame 12, 3
	frame 13, 3
	frame 14, 3
	frame 15, 3
	panim_state $80

; B in the air -> state 9 (helicopter spin / water spray); states: Dixie $05, Ellie $05
DixieEllieState_Jump:
	ld hl, wPlayerContact
	bit 0, [hl]
	jr z, .l5050
	dec l
	bit 4, [hl]
	jr z, .l5050
	ld l, $13
	ld a, $86
	ld [hl], a
	xor a, a
	ld l, $11
	ld [hl], a
	ret
.l5050:
	ld l, $13
	ld a, [wForwardInputPressed]
	bit 1, a
	jr z, .l5061
	ld a, $89
	ld [hl], a
	ld l, $11
	xor a, a
	ld [hl], a
	ret
.l5061:
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l5078
	call UnhidePlayer
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
	jr .l5098
.l5078:
	ld a, [wForwardInput]
	ld l, $14
	bit 2, [hl]
	ld l, $13
	jr nz, .l508e
	and a, $12
	cp a, $12
	jr nz, .l508e
	ld a, $28
	jp SetPlayerForwardSpeed
.l508e:
	bit 4, a
	jr z, .l5098
	ld a, $23
	call SetPlayerForwardSpeed
	ret
.l5098:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

; player animation script; states: Dixie $05
DixieAnim_Jump:
	panim_sprite $26
	panim_xspeed $14
	frame 2, 3
	panim_27 $07
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	panim_xspeed $00
	panim_sfx $0f, $87
	frame 8, 3
	frame 9, 3
	frame 10, 6
	frame 10, 6
	frame 10, 6
	panim_state $86

; states: Dixie $06, Ellie $06
DixieEllieState_Fall:
	ld hl, wPlayerFacing
	ld a, [wForwardInput]
	bit 5, a
	jr z, Jump_02_50d8
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
	ret

; unreachable: forward+B while falling would set target X speed $28
UnusedDixieFallBoost:
	ld a, [wForwardInput]
	and a, $12
	cp a, $12
	jr nz, Jump_02_50d8
	ld a, $28
	jp SetPlayerForwardSpeed

Jump_02_50d8:
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l50e4
	ld a, $23
	jp SetPlayerForwardSpeed
.l50e4:
	ld l, $0e
	xor a, a
	ld [hl], a
	ret

; player animation script; states: Dixie $06
DixieAnim_Fall:
	panim_sprite $26
	panim_xspeed $00
	panim_sfx $0f, $87

; loop point inside DixieAnim_Fall
DixieAnim_Fall_Loop:
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 10, 3
	panim_jump DixieAnim_Fall_Loop

; states: Kiddy $07, Dixie $07
KongState_Land:
	ld hl, wDF10
	call ClampSpeedKong
	ld l, $0e
	call ClampSpeedKong
	ld l, $15
	bit 0, [hl]
	jr z, .l510d
	ld b, $3e
	jp CheckStateTransitions
.l510d:
	ld b, $04
	jp CheckStateTransitions

; clamps [hl] to +-$23 (copy)
ClampSpeedKong:
	ld a, [hl]
	bit 7, a
	jr z, .l5119
	dec a
	cpl
.l5119:
	ld b, $23
	cp a, b
	jr c, .l511f
	ld a, b
.l511f:
	bit 7, [hl]
	jr z, .l5125
	dec a
	cpl
.l5125:
	ld [hl], a
	ret

; player animation script; states: Dixie $07
DixieAnim_Land:
	frame 13, 3
	frame 14, 3
	frame 15, 3
	panim_xtarget $00
	panim_state $80

; steep slope: when wPlayerSlope bit 2 clears -> Land with X speed +-$20; states: Kiddy $08, Dixie $08, Ellie $08, Squitter $08
PlayerState_Slide:
	ld hl, wPlayerSlope
	ld a, [hl]
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, $87
	ld [hl], a
	ld b, $20
	ld l, $09
	bit 0, [hl]
	jr z, .l5144
	ld b, $e0
.l5144:
	ld l, $10
	ld [hl], b
	ret

; player animation script; states: Dixie $08
DixieAnim_Slide:
	panim_sprite $26

; loop point inside DixieAnim_Slide
DixieAnim_Slide_Loop:
	frame 10, 3
	panim_velocity $00, $00
	panim_jump DixieAnim_Slide_Loop

; target fall speed $c4 while B is held; reachable only by Dixie; states: Kiddy $09, Dixie $09
KongState_HelicopterSpin:
	ld hl, wPlayerContact
	bit 0, [hl]
	jr z, .l517c
	ld l, $14
	bit 4, [hl]
	jr nz, .l517c
	ld l, $10
	xor a, a
	ld [hl], a
	ld l, $0e
	ld [hl], a
	ld l, $1e
	ld [hl], a
	ld l, $15
	bit 1, [hl]
	jp nz, StartSlide
	ld l, $14
	bit 2, [hl]
	jp nz, StartSlide
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l517c:
	ld a, $c4
	ld l, $0f
	ld [hl], a
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l5196
	call UnhidePlayer
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
.l5196:
	ld c, $00
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l51a1
	ld c, $23
.l51a1:
	ld a, c
	call SetPlayerForwardSpeed
	ld a, [wForwardInput]
	bit 1, a
	ld l, $13
	ret nz
	ld a, $80
	ld [hl], a
	ret

; player animation script; states: Kiddy $09, Dixie $09
KongAnim_HelicopterSpin:
	panim_sprite $25

; loop point inside KongAnim_HelicopterSpin
KongAnim_HelicopterSpin_Loop:
	frame 0, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	panim_jump KongAnim_HelicopterSpin_Loop

; states: Kiddy $0a, Dixie $0a
KongState_ClimbIdle:
	ld hl, wDF13
	ld a, [wForwardInput]
	and a, $21
	cp a, $21
	jp z, ClimbJumpOff
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l51d7
	ld a, $8d
	ld [hl], a
	ld l, $29
	res 3, [hl]
	ret
.l51d7:
	bit 7, a
	jr z, .l51df
	ld a, $8c
	ld [hl], a
	ret
.l51df:
	bit 6, a
	ret z
	ld a, $8b
	ld [hl], a
	ret

; player animation script; states: Dixie $0a
DixieAnim_ClimbIdle:
	panim_sprite $28
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

; B = faster; states: Kiddy $0b, Dixie $0b
KongState_ClimbUp:
	ld hl, wDF00
	ld a, [wForwardInput]
	ld l, $13
	and a, $21
	cp a, $21
	jp z, ClimbJumpOff
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l520b
	ld a, $8d
	ld [hl], a
	ld l, $29
	res 3, [hl]
	ret
.l520b:
	bit 7, a
	jr z, .l5213
	ld a, $8c
	ld [hl], a
	ret
.l5213:
	ld c, $ba
	ld a, [wForwardInput]
	bit 6, a
	jr z, .l5224
	ld c, $ab
	bit 1, a
	jr z, .l5224
	ld c, $a1
.l5224:
	ld l, $0f
	ld [hl], c
	ld a, c
	add a, $46
	jr nz, .l523f
	ld l, $11
	ld a, [hl]
	and a, a
	jr nz, .l523f
	ld l, $0a
	ld a, [hl]
	and a, $07
	jr nz, .l523f
	ld l, $13
	ld a, $8a
	ld [hl], a
	ret
.l523f:
	ld l, $11
	ld a, [hl]
	bit 7, a
	jr z, .l5248
	dec a
	cpl
.l5248:
	ld c, $00
	ld b, $01
	push af
	ld a, [hFFAC]
	and a, a
	jp nz, .l5255
	inc b
.l5255:
	pop af
	cp a, $0f
	jr nc, .l525e
	ld b, $02
	ld c, $01
.l525e:
	cp a, $08
	jr nc, .l5264
	ld b, $03
.l5264:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	bit 0, c
	jr nz, .l5286
	cp a, $02
	jr nz, .l5281
	inc a
.l5281:
	cp a, $06
	jr nz, .l5286
	inc a
.l5286:
	ld [hl], a
	ret

; player animation script; states: Dixie $0b, Dixie $0c
DixieAnim_ClimbUpDown:
	panim_sprite $28
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

; B = faster; states: Kiddy $0c, Dixie $0c
KongState_ClimbDown:
	ld hl, wDF00
	ld l, $13
	ld a, [wForwardInput]
	and a, $21
	cp a, $21
	jp z, ClimbJumpOff
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l52ad
	ld a, $8d
	ld [hl], a
	ld l, $29
	res 3, [hl]
	ret
.l52ad:
	bit 6, a
	jr z, .l52b5
	ld a, $8b
	ld [hl], a
	ret
.l52b5:
	ld c, $ba
	ld a, [wForwardInput]
	bit 7, a
	jr z, .l52c6
	ld c, $c9
	bit 1, a
	jr z, .l52c6
	ld c, $d3
.l52c6:
	ld l, $0f
	ld [hl], c
	ld a, c
	add a, $46
	jr nz, .l52e3
	ld l, $11
	ld a, [hl]
	and a, a
	jr nz, .l52e3
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $01
	jr nz, .l52e3
	ld l, $13
	ld a, $8a
	ld [hl], a
	ret
.l52e3:
	ld l, $11
	ld a, [hl]
	bit 7, a
	jr z, .l52ec
	dec a
	cpl
.l52ec:
	ld c, $00
	ld b, $01
	push af
	ld a, [hFFAC]
	and a, a
	jp nz, .l52f9
	inc b
.l52f9:
	pop af
	cp a, $0f
	jr nc, .l5302
	ld b, $02
	ld c, $01
.l5302:
	cp a, $08
	jr nc, .l5308
	ld b, $03
.l5308:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	dec a
	and a, $07
	bit 0, c
	jr nz, .l532a
	cp a, $02
	jr nz, .l5325
	dec a
.l5325:
	cp a, $06
	jr nz, .l532a
	dec a
.l532a:
	ld [hl], a
	ret

; A jumps off in the held direction; states: Kiddy $0d, Dixie $0d
KongState_ClimbTurn:
	ld hl, wDF00
	ld a, [wForwardInput]
	bit 0, a
	ret z
	ld l, $29
	bit 3, [hl]
	jr nz, .l5343
	bit 5, a
	ret z
	ld l, $13
	jp ClimbJumpOff
.l5343:
	bit 4, a
	ret z
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $13
	jp ClimbJumpOff

; player animation script; states: Dixie $0d
DixieAnim_ClimbTurn:
	panim_velocity $00, $ba
	panim_sprite $29
	frame 0, 3
	frame 2, 3
	panim_flip
	frame 2, 3
	frame 0, 3
	panim_state $8a

; ret; states: Kiddy $0e, Dixie $0e
KongState_ClimbDismount:
	ret

; player animation script; states: Dixie $0e
DixieAnim_ClimbDismount:
	panim_sprite $26
	panim_velocity $28, $ba
	frame 4, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	frame 9, 3
	frame 10, 3
	frame 11, 3
	panim_state $86

; ret; states: Kiddy $11, Dixie $11
KongState_ClimbEnterFromTop:
	ret

; player animation script; states: Dixie $11
DixieAnim_ClimbEnterFromTop:
	panim_sprite $26
	panim_xspeed $00
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 10, 3
	panim_end

; hanging from a horizontal rope: Down+A drops, A jumps; states: Kiddy $0f, Dixie $0f
KongState_HangIdle:
	ld hl, wDF13
	ld a, [wForwardInput]
	and a, $81
	cp a, $81
	jp z, HangDrop
	ld a, [wForwardInputPressed]
	bit 0, a
	jp nz, HangJump
	ld a, [wForwardInput]
	and a, $30
	ret z
	ld a, $90
	ld [hl], a
	ret

; player animation script; states: Dixie $0f
DixieAnim_HangIdle:
	panim_sprite $2b
	panim_velocity $00, $ba

; loop point inside DixieAnim_HangIdle
DixieAnim_HangIdle_Loop:
	frame 0, 3
	panim_jump DixieAnim_HangIdle_Loop

; B = faster; states: Kiddy $10, Dixie $10
KongState_HangMove:
	ld hl, wDF00
	ld a, [hl]
	ld [wTemp], a
	ld hl, wDF13
	ld a, [wForwardInput]
	and a, $81
	cp a, $81
	jp z, HangDrop
	ld a, [wForwardInputPressed]
	bit 0, a
	jp nz, HangJump
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l53c9
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l53c9:
	ld c, $00
	ld a, [wForwardInput]
	and a, $12
	cp a, $10
	jr nz, .l53d6
	ld c, $0f
.l53d6:
	cp a, $12
	jr nz, .l53dc
	ld c, $1e
.l53dc:
	ld a, c
	call SetPlayerForwardSpeed
	and a, a
	jr nz, .l53f8
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $07
	jr nz, .l53f8
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l53f8
	ld a, $8f
	ld l, $13
	ld [hl], a
	ret
.l53f8:
	ld a, [wTemp]
	bit 0, a
	jp z, .l541e
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l5409
	dec a
	cpl
.l5409:
	ld b, $01
	ld c, $01
	cp a, $11
	jr nc, .l5415
	ld b, $02
	ld c, $00
.l5415:
	cp a, $08
	jr nc, .l541b
	ld b, $03
.l541b:
	jp .l5439
.l541e:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l5427
	dec a
	cpl
.l5427:
	ld b, $02
	ld c, $01
	cp a, $11
	jr nc, .l5433
	ld b, $03
	ld c, $00
.l5433:
	cp a, $08
	jr nc, .l5439
	ld b, $04
.l5439:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

; player animation script; states: Dixie $10
DixieAnim_HangMove:
	panim_sprite $2b
	panim_velocity $00, $ba
	frame 0, 3
	panim_end

; released Down on frame 2 -> StandUp; states: Kiddy $12, Dixie $12
KongState_Duck:
	ld hl, wDF00
	ld b, $07
	call CheckStateTransitions
	call SlideOutOfDuck
	ld l, $0a
	ld a, [hl]
	and a, $1f
	cp a, $02
	ret nz
	ld a, [wForwardInput]
	bit 7, a
	ret nz
	ld l, $13
	ld a, $93
	ld [hl], a
	ret

; when state was just set to $84, applies target speed $14 (d-pad held) or 0
SlideOutOfDuck:
	ld l, $13
	ld a, [hl]
	cp a, $84
	ret nz
	ld c, $00
	ld a, [wDEA1]
	and a, $30
	jr z, .l5486
	ld c, $14
.l5486:
	jp SetPlayerForwardSpeed

; player animation script; states: Dixie $12
DixieAnim_Duck:
	panim_sprite $2c
	panim_velocity $00, $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	panim_end

; states: Kiddy $13, Dixie $13
KongState_StandUp:
	ld hl, wDF00
	ld b, $07
	call CheckStateTransitions
	jr SlideOutOfDuck

; player animation script; states: Dixie $13
DixieAnim_StandUp:
	panim_sprite $2c
	panim_velocity $00, $00
	frame 1, 3
	frame 0, 3
	panim_state $80

; ret; death animation only; states: Kiddy $14, Dixie $14, Ellie $14, Squawks $14, Enguarde $14, Squitter $14
PlayerState_Defeated:
	ret

; player animation script; states: Dixie $14
DixieAnim_Defeated:
	panim_sprite $33
	frame 0, 6
	panim_xspeed $00
	frame 1, 6
	frame 1, 6
	frame 1, 6
	frame 2, 3
	frame 3, 3

; loop point inside DixieAnim_Defeated
DixieAnim_Defeated_Loop:
	frame 4, 3
	panim_jumpif $00, DixieAnim_Defeated_Loop
	panim_xvel $00
	frame 5, 4
	frame 6, 4
	frame 7, 4
	frame 8, 4
	frame 9, 4
	panim_setloop $0a

; loop point inside DixieAnim_Defeated
DixieAnim_Defeated_Loop2:
	frame 10, 6
	frame 11, 6
	frame 12, 6
	panim_loop DixieAnim_Defeated_Loop2
	panim_stop

; after stomping an enemy; air steering at $1e until landing; states: Kiddy $15, Dixie $15, Ellie $15, Squawks $15, Enguarde $15, Squitter $15
PlayerState_Bounce:
	ld hl, wDF11
	bit 7, [hl]
	jr nz, .l54d8
	ld l, $15
	bit 0, [hl]
	jr z, .l54d8
	ld l, $13
	ld a, $80
	ld [hl], a
	ret
.l54d8:
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l54ed
	call UnhidePlayer
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
.l54ed:
	ld c, $00
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l54f8
	ld c, $1e
.l54f8:
	ld a, c
	jp SetPlayerForwardSpeed

; player animation script; states: Dixie $15
DixieAnim_Bounce:
	panim_sprite $32

; loop point inside DixieAnim_Bounce
DixieAnim_Bounce_Loop:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	panim_xspeed $00
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_jump DixieAnim_Bounce_Loop

; ret; states: Kiddy $16, Dixie $16, Ellie $16, Squitter $16
PlayerState_Knockback:
	ret

; player animation script; states: Dixie $16
DixieAnim_Knockback:
	panim_sprite $26
	panim_xspeed $00
	panim_sfx $0f, $87

; loop point inside DixieAnim_Knockback
DixieAnim_Knockback_Loop:
	frame 9, 3
	frame 10, 3
	frame 11, 3
	frame 10, 3
	panim_velocity $00, $00
	panim_jump DixieAnim_Knockback_Loop

; clears wPlayerFlags bit 4; states: Kiddy $17, Dixie $17, Ellie $17, Squawks $17, Enguarde $17, Squitter $17, Toboggan $17
PlayerState_InBarrel:
	ld hl, wDF29
	res 4, [hl]
	ret

; player animation script: sprite $3c, 8 frames, then flag $9b,00 (sets $df1a bit 2: hidden)
PlayerAnim_InBarrel:
	db $81, $3c, $00, $04, $08, $0c, $10, $14, $18, $1c, $9b, $00

; counts down wLaunchTimerY / wLaunchTimerX, then gives back air steering; states: Kiddy $18, Dixie $18, Squitter $18, Toboggan $18
PlayerState_Launched:
	ld hl, wLaunchTimerY
	ld a, [hl]
	and a, a
	jr z, .l5539
	dec [hl]
	jr .l5548
.l5539:
	ld l, $0f
	res 0, [hl]
	ld a, [hl]
	and a, a
	jr z, .l5548
	cp a, $44
	jr c, .l5548
	add a, $02
	ld [hl], a
.l5548:
	ld hl, wLaunchTimerX
	ld a, [hl]
	and a, a
	jr z, .l5551
	dec [hl]
	ret
.l5551:
	ld l, $29
	bit 0, [hl]
	jr z, .l557c
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr nz, .l556d
	cp a, $1e
	jr c, .l557c
	ld a, [wDEA1]
	bit 5, a
	ret z
	ld l, $0e
	dec [hl]
	dec [hl]
	ret
.l556d:
	cp a, $e2
	jr nc, .l557c
	ld a, [wDEA1]
	bit 4, a
	ret z
	ld l, $0e
	inc [hl]
	inc [hl]
	ret
.l557c:
	ld l, $29
	res 0, [hl]
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l5595
	call UnhidePlayer
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
.l5595:
	ld c, $00
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l55a0
	ld c, $1e
.l55a0:
	ld a, c
	jp SetPlayerForwardSpeed

; player animation script; states: Dixie $18
DixieAnim_Launched:
	panim_sprite $32

; loop point inside DixieAnim_Launched
DixieAnim_Launched_Loop:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	panim_sfx $0f, $87
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_sfx $0f, $87
	frame 7, 3
	panim_jump DixieAnim_Launched_Loop

; ret; states: Kiddy $19, Dixie $19
KongState_PickUp:
	ret

; player animation script; states: Dixie $19
DixieAnim_PickUp:
	panim_velocity $00, $00
	panim_sprite $3f
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	panim_state $9a

; release B: throw, or put down with Down held; states: Kiddy $1a, Dixie $1a
KongState_CarryIdle:
	ld hl, wPlayerContact
	ld a, [hl]
	bit 0, a
	jr nz, .l55d4
	ld l, $13
	ld a, $9d
	ld [hl], a
	ret
.l55d4:
	ld l, $13
	ld a, [wForwardInput]
	bit 1, a
	jr nz, .l55e9
	bit 7, a
	jr nz, .l55e5
	ld a, $9e
	ld [hl], a
	ret
.l55e5:
	ld a, $9f
	ld [hl], a
	ret
.l55e9:
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l55fc
	ld a, $9c
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l55fc:
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l560f
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $1a
	res 1, [hl]
	ret
.l560f:
	ld l, $15
	bit 4, [hl]
	ret nz
	bit 4, a
	ret z
	ld l, $1a
	bit 1, [hl]
	ret nz
	ld l, $13
	ld a, $9b
	ld [hl], a
	ret

; player animation script; states: Dixie $1a
DixieAnim_CarryIdle:
	panim_sprite $42
	panim_velocity $00, $00

; loop point inside DixieAnim_CarryIdle
DixieAnim_CarryIdle_Loop:
	frame 0, 6
	frame 0, 6
	frame 1, 6
	frame 1, 6
	frame 2, 6
	frame 2, 6
	frame 1, 6
	frame 1, 6
	panim_jump DixieAnim_CarryIdle_Loop

; states: Kiddy $1b, Dixie $1b
KongState_CarryWalk:
	ld hl, wPlayerContact
	ld a, [hl]
	bit 0, a
	jr nz, .l5640
	ld l, $13
	ld a, $9d
	ld [hl], a
	ret
.l5640:
	ld l, $13
	ld a, [wForwardInput]
	bit 1, a
	jr nz, .l5655
	bit 7, a
	jr nz, .l5651
	ld a, $9e
	ld [hl], a
	ret
.l5651:
	ld a, $9f
	ld [hl], a
	ret
.l5655:
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l5668
	ld a, $9c
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l5668:
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l567e
	ld a, $9a
	ld [hl], a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ld l, $1a
	res 1, [hl]
	ret
.l567e:
	ld l, $1a
	bit 1, [hl]
	jr z, .l5691
	ld l, $13
	ld a, $9a
	ld [hl], a
	ld l, $10
	xor a, a
	ld [hl], a
	ld l, $0e
	ld [hl], a
	ret
.l5691:
	ld c, $00
	ld a, [wForwardInput]
	and a, $30
	jr z, .l569c
	ld c, $1e
.l569c:
	ld a, c
	call SetPlayerForwardSpeed
	and a, a
	jr nz, .l56bc
	ld l, $0a
	ld a, [hl]
	and a, $07
	cp a, $03
	jr z, .l56b0
	cp a, $07
	jr nz, .l56bc
.l56b0:
	ld l, $10
	ld a, [hl]
	and a, a
	jr nz, .l56bc
	ld a, $9a
	ld l, $13
	ld [hl], a
	ret
.l56bc:
	ld l, $10
	ld a, [hl]
	bit 7, a
	jr z, .l56c5
	dec a
	cpl
.l56c5:
	ld b, $00
	cp a, $10
	jr nc, .l56cd
	ld b, $01
.l56cd:
	cp a, $08
	jr nc, .l56d3
	ld b, $02
.l56d3:
	ld l, $31
	ld a, [hl]
	cp a, b
	ret c
	xor a, a
	ld [hl], a
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

; player animation script; states: Dixie $1b
DixieAnim_CarryWalk:
	panim_velocity $1e, $00
	panim_sprite $40
	frame 0, 3
	panim_end

; states: Kiddy $1c, Dixie $1c
KongState_CarryJump:
	ld hl, wDF11
	ld a, [hl]
	cp a, $0a
	jr nc, Jump_02_56fe
	ld a, $9d
	ld hl, wDF13
	ld [hl], a

Jump_02_56fe:
	ld hl, wDF13
	ld a, [wForwardInput]
	bit 1, a
	jr nz, .l570c
	ld a, $9e
	ld [hl], a
	ret
.l570c:
	bit 5, a
	jr z, .l5718
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ret
.l5718:
	bit 4, a
	ld a, $00
	jr z, .l5720
	ld a, $1e
.l5720:
	call SetPlayerForwardSpeed
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $3f
	inc a
	and a, $07
	ld [hl], a
	ret

; player animation script; states: Dixie $1c
DixieAnim_CarryJump:
	panim_sprite $40
	panim_xspeed $00
	panim_wait $03
	panim_27 $07
	panim_wait $12
	panim_sfx $05, $9d
	panim_end

; jumps into CarryJump after its apex test; states: Kiddy $1d, Dixie $1d
KongState_CarryFall:
	jr Jump_02_56fe

; player animation script; states: Dixie $1d
DixieAnim_CarryFall:
	panim_sprite $40
	panim_xspeed $00
	panim_sfx $0f, $9a
	panim_end

; ret; states: Kiddy $1e, Dixie $1e
KongState_Throw:
	ret

; player animation script; states: Dixie $1e
DixieAnim_Throw:
	panim_velocity $00, $ba
	panim_sprite $41
	frame 0, 3
	frame 1, 3
	frame 2, 6
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	frame 8, 3
	panim_velocity $00, $00
	frame 9, 3
	frame 10, 3
	frame 11, 3
	panim_state $80

; ret; states: Kiddy $1f, Dixie $1f
KongState_PutDown:
	ret

; player animation script; states: Dixie $1f
DixieAnim_PutDown:
	panim_velocity $00, $00
	panim_sprite $3f
	frame 6, 3
	frame 5, 3
	frame 4, 3
	frame 3, 3
	frame 2, 3
	frame 1, 3
	frame 0, 3
	panim_state $80

; no code ever stores state $22; states: Kiddy $22, Dixie $22
KongState_CarryLand:
	ld hl, wPlayerContact
	bit 0, [hl]
	ret z
	ld l, $13
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l578b
	ld a, $9c
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l578b:
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l579a
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
	ret
.l579a:
	bit 4, a
	ret z
	ld a, $9b
	ld [hl], a
	ret

; player animation script; states: Dixie $22
DixieAnim_CarryLand:
	panim_sprite $40
	panim_xtarget $00
	frame 0, 3
	frame 1, 3
	frame 2, 3
	panim_state $9a

; states: Kiddy $21, Dixie $21
KongState_CarrySlide:
	ld hl, wPlayerSlope
	ld a, [hl]
	bit 2, [hl]
	ret nz
	ld l, $13
	ld a, $9a
	ld [hl], a
	ret

; player animation script; states: Dixie $21
DixieAnim_CarrySlide:
	panim_sprite $40

; loop point inside DixieAnim_CarrySlide
DixieAnim_CarrySlide_Loop:
	frame 5, 3
	panim_velocity $00, $00
	panim_jump DixieAnim_CarrySlide_Loop

; ret; entered only through collision class $0b, which no object uses; states: Kiddy $20, Dixie $20
KongState_SnapToObject:
	ret

; player animation script; states: Dixie $20
DixieAnim_SnapToObject:
	panim_velocity $00, $ba
	panim_sprite $45
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	panim_end

; A = stroke ($3c timer, -$14 with Down, +$14 with Up); at the surface A jumps out; states: Kiddy $23, Dixie $23, Ellie $23, Squawks $23, Squitter $23, Toboggan $23
PlayerState_Swim:
	ld hl, wPlayerFacing
	ld c, $00
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l57df
	ld c, $0f
	bit 1, a
	jr z, .l57df
	ld c, $14
.l57df:
	ld l, $25
	ld a, [hl]
	cp a, $2d
	jr c, .l57ed
	ld a, c
	and a, a
	jr z, .l57ed
	add a, $06
	ld c, a
.l57ed:
	ld a, c
	call SetPlayerForwardSpeed
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l5801
	ld l, $0e
	xor a, a
	ld [hl], a
	ld l, $13
	ld a, $a4
	ld [hl], a
.l5801:
	ld l, $25
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l581d
	ld a, [wForwardInput]
	ld b, a
	ld a, $3c
	bit 7, b
	jr z, .l5816
	sub a, $14
.l5816:
	bit 6, b
	jr z, .l581c
	add a, $14
.l581c:
	ld [hl], a
.l581d:
	ld l, $15
	bit 0, [hl]
	jr z, .l582d
	ld l, $14
	bit 4, [hl]
	jr z, .l582d
	ld l, $25
	xor a, a
	ld [hl], a
.l582d:
	ld c, $c4
	ld a, [wForwardInput]
	bit 7, a
	jr z, .l5838
	ld c, $ce
.l5838:
	ld b, $01
	ld l, $25
	ld a, [hl]
	and a, a
	jr z, .l584a
	dec a
	ld [hl], a
	ld c, $c4
	sra a
	dec a
	cpl
	add a, c
	ld c, a
.l584a:
	ld l, $2a
	ld a, [hl]
	and a, a
	jr nz, .l5879
	bit 7, c
	jr z, .l5879
	ld a, [wForwardInput]
	bit 0, a
	jr z, .l5877
	ld l, $13
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ld l, $05
	ld a, [hl+]
	ld b, a
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld d, a
	ld e, [hl]
	ld a, $13
	call Func_00_249f
	ret
.l5877:
	ld c, $00
.l5879:
	ld l, $0f
	ld [hl], c
	ld l, $31
	ld a, [hl]
	and a, b
	ret nz
	ld a, [wGfxPhase]
	and a, a
	ret nz
	ld l, $0a
	ld a, [hl]
	and a, $0f
	inc a
	and a, $07
	ld [hl], a
	ret

; player animation script; states: Dixie $23, Ellie $23, Squawks $23, Squitter $23, Toboggan $23
PlayerAnim_Swim:
	panim_sprite $2d
	panim_end

; ret; states: Kiddy $24, Dixie $24, Ellie $24, Squawks $24, Squitter $24, Toboggan $24
PlayerState_SwimTurn:
	ret

; player animation script; states: Dixie $24, Ellie $24, Squawks $24, Squitter $24, Toboggan $24
PlayerAnim_SwimTurn:
	panim_sprite $56
	frame 0, 3
	frame 1, 3
	panim_flip
	frame 0, 3
	panim_state $a3

; ret; used for states $16, $2b, $2e where only animation and physics run; states: Kiddy $2b, Kiddy $2e, Dixie $2b, Dixie $2e, Ellie $2b, Squawks $16, Squawks $2b, Squitter $2b
PlayerState_DoNothing:
	ret

; player animation script; states: Kiddy $2b, Dixie $2b
KongAnim_SwapSpin:
	panim_velocity $00, $ba
	panim_yvel $00
	panim_sprite $3c
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_state $80

; player animation script; states: Kiddy $2e, Dixie $2e
KongAnim_TagInSpin:
	panim_velocity $00, $ba
	panim_xvel $00
	panim_yvel $00
	panim_sprite $3c
	panim_setloop $02

; loop point inside KongAnim_TagInSpin
KongAnim_TagInSpin_Loop:
	frame 0, 3
	frame 1, 3
	frame 2, 3
	frame 3, 3
	frame 4, 3
	frame 5, 3
	frame 6, 3
	frame 7, 3
	panim_loop KongAnim_TagInSpin_Loop
	panim_yvel $af
	panim_state $85

; only pressing away + A (jump) leaves it; states: Kiddy $2c, Dixie $2c
KongState_WallCling:
	ld hl, wDF13
	ld a, [wForwardInput]
	bit 5, a
	ret z
	ld b, $02
	jp CheckStateTransitions

; player animation script; states: Dixie $2c
DixieAnim_WallCling:
	panim_velocity $00, $ba
	panim_xvel $00
	panim_yvel $00
	panim_sprite $74
	frame 0, 3
	panim_end

; player animation script; states: Kiddy $2c
KiddyAnim_WallCling:
	panim_velocity $00, $ba
	panim_xvel $00
	panim_yvel $00
	panim_sprite $74
	frame 1, 3
	panim_end

; rides an updraft while wUpdraftActive is set, Up/Down vary lift; never entered (see notes); states: Kiddy $2d, Dixie $2d
KongState_Updraft:
	ld hl, wPlayerFacing
	ld c, $00
	ld a, [wForwardInput]
	bit 4, a
	jr z, .l5900
	ld c, $0f
	bit 1, a
	jr z, .l5900
	ld c, $14
.l5900:
	ld a, c
	call SetPlayerForwardSpeed
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l5912
	ld l, $09
	ld a, [hl]
	inc a
	and a, $01
	ld [hl], a
.l5912:
	ld a, [wParticleRise]
	and a, a
	jr z, .l5945
	ld l, $11
	bit 7, [hl]
	ld l, $0f
	jr z, .l5933
	ld b, $b2
	ld a, [wForwardInput]
	bit 7, a
	jr z, .l592b
	ld b, $b6
.l592b:
	bit 6, a
	jr z, .l5931
	ld b, $ae
.l5931:
	ld [hl], b
	ret
.l5933:
	ld l, $11
	ld a, [hl]
	cp a, $1e
	jr c, .l593d
	ld a, $1e
	ld [hl], a
.l593d:
	dec a
	ld [hl], a
	add a, $ba
	ld l, $0f
	ld [hl], a
	ret
.l5945:
	ld l, $27
	ld a, [hl]
	and a, a
	jr nz, .l594f
	ld a, $0f
	ld [hl], a
	ret
.l594f:
	cp a, $01
	ret nz
	xor a, a
	ld [hl], a
	ld l, $13
	ld a, $86
	ld [hl], a
	ret

; player animation script; states: Dixie $2d
DixieAnim_Updraft:
	add a, c
	inc d
	inc bc
	rlca
	dec bc
	rrca
	inc de
	add a, b
	ld e, c
IF !_PROTO
	ld e, l
ELIF _PROTO
	ld c, e
ENDC

; player animation script; states: Kiddy $2d
KiddyAnim_Updraft:
	add a, c
	inc d
	rla
	dec de
	rra
	inc hl
	daa
	add a, b
	ld e, c
IF !_PROTO
	ld h, a
ELIF _PROTO
	ld d, l
ENDC
	ld c, a
	ld a, d
	ld [wTemp], a
	push hl
	ld hl, hObjectDistances
	ld de, wObjects
.l597a:
	ld a, [de]
	inc a
	jr z, .l59d2
	push de
	ld a, e
	add a, $16
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	pop de
	cp a, $0c
	jr nz, .l599a
	push de
	ld a, e
	add a, $1f
	ld e, a
	ld a, [de]
	pop de
	bit 1, a
	jr z, .l59d2
	jr .l59a6
.l599a:
	cp a, $02
	jr c, .l59d2
	cp a, $0e
	jr nc, .l59a6
	cp a, $08
	jr nc, .l59d2
.l59a6:
	ld a, [wPlayerFacing]
	bit 0, a
	ld a, [hl]
	jr z, .l59b0
	dec a
	cpl
.l59b0:
	bit 7, a
	jr nz, .l59d2
	cp a, b
	jr nc, .l59d2
	push de
	ld a, [wTemp]
	ld d, a
	inc l
	ld a, [hl-]
	bit 7, a
	jr z, .l59c4
	dec a
	cpl
.l59c4:
	cp a, d
	pop de
	jr nc, .l59d2
	ld a, c
	or a, $80
	ld [wDF13], a
	pop hl
	ccf
	scf
	ret
.l59d2:
	inc l
	inc l
	ld a, e
	add a, $20
	ld e, a
	jr nc, .l597a
	pop hl
	ccf
	ret

; B held: scans the 8 object slots for collision class 9, $0d or $0f within dx -3..$0e and dy -7..6 (units of 2 px, relative to facing), sets state $99 (PickUp) and drops the caller's return address
TryPickUpObject:
	ld a, [wForwardInput]
	bit 1, a
	ret z
	push hl
	ld hl, hObjectDistances
	ld de, wObjects
.l59ea:
	ld a, [de]
	inc a
	jr z, .l5a50
	push de
	ld a, e
	add a, $1e
	ld e, a
	ld a, [de]
	cp a, $1b
	jp nz, .l5a08
	ld a, e
	add a, $01
	ld e, a
	ld a, [de]
	and a, a
	jr z, .l5a13
	cp a, $03
	jr z, .l5a13
	pop de
	jr .l5a50
.l5a08:
	ld a, e
	add a, $01
	ld e, a
	ld a, [de]
	and a, a
	jr z, .l5a13
	pop de
	jr .l5a50
.l5a13:
	ld a, e
	add a, $f7
	ld e, a
	ld a, [de]
	swap a
	and a, $0f
	cp a, $09
	pop de
	jr z, .l5a29
	cp a, $0d
	jr z, .l5a29
	cp a, $0f
	jr nz, .l5a50
.l5a29:
	ld a, [wPlayerFacing]
	bit 0, a
	ld a, [hl]
	jr z, .l5a33
	dec a
	cpl
.l5a33:
	add a, $03
	cp a, $12
	jr nc, .l5a50
	inc l
	ld a, [hl-]
	add a, $07
	cp a, $0e
	jr nc, .l5a50
	ld a, $99
	ld [wDF13], a
	ld a, e
	add a, $1f
	ld e, a
	ld a, $01
	ld [de], a
	add sp, 4
	ret
.l5a50:
	inc l
	inc l
	ld a, e
	add a, $20
	ld e, a
	jr nc, .l59ea
	pop hl
	ret

; clears climb/hang bits, state Fall
HangDrop:
	ld l, $12
	res 2, [hl]
	res 3, [hl]
	ld l, $13
	ld a, $86
	ld [hl], a
	ret

; clears climb/hang bits, state Jump with Y speed $af
HangJump:
	ld l, $12
	res 2, [hl]
	res 3, [hl]
	ld l, $13
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret

; leaves the rope: Jump, flips facing, snaps X to the adjacent tile, X speed $28
ClimbJumpOff:
	ld l, $12
	res 2, [hl]
	ld l, $13
	ld a, $85
	ld [hl], a
	ld a, $af
	ld l, $0f
	ld [hl], a
	ld l, $11
	ld [hl], a
	ld l, $09
	ld a, [hl]
	add a, $01
	and a, $01
	ld [hl], a
	bit 0, a
	ld l, $06
	ld a, [hl]
	jr nz, .l5aa8
	and a, $f0
	add a, $11
	jr nc, .l5aa5
	ld l, $05
	inc [hl]
	ld l, $06
.l5aa5:
	ld [hl], a
	jr .l5ab4
.l5aa8:
	and a, $f0
	add a, $ff
	jr c, .l5ab3
	ld l, $05
	dec [hl]
	ld l, $06
.l5ab3:
	ld [hl], a
.l5ab4:
	ld a, $28
	jp SetPlayerForwardSpeed

; state Slide ($88), facing taken from the slope direction
StartSlide:
	ld l, $14
	ld a, [hl]
	cpl
	swap a
	rlca
	and a, $01
	ld l, $09
	ld [hl], a
	ld a, $88
	ld l, $13
	ld [hl], a
	ret

; if wPlayerFlags1a bit 2 (hidden, set by the in-barrel animation) is set, clears it and zeroes X speed
UnhidePlayer:
	ld l, $1a
	bit 2, [hl]
	ret z
	res 2, [hl]
	ld l, $10
	xor a, a
	ld [hl], a
	ret

; b = allowed transitions: bit0 airborne->Fall, 1 A->Jump, 2 B->Attack, 3 back->Turn, 4 forward+B->Run, 5 forward->Walk, 6 neutral->Idle, 7 down->Duck
CheckStateTransitions:
	ld hl, wDF00
	ld l, $13
	bit 0, b
	jr z, .l5aed
	ld l, $15
	ld a, [hl]
	bit 0, a
	jr nz, .l5aed
	ld l, $13
	ld a, $86
	ld [hl], a
	ret
.l5aed:
	ld l, $13
	bit 1, b
	jr z, .l5b06
	ld a, [wForwardInputPressed]
	bit 0, a
	jr z, .l5b06
	ld a, $85
	ld [hl], a
	ld l, $11
	ld a, $af
	ld [hl], a
	ld l, $0f
	ld [hl], a
	ret
.l5b06:
	bit 2, b
	jr z, .l5b15
	ld a, [wForwardInputPressed]
	bit 1, a
	jr z, .l5b15
	ld a, $84
	ld [hl], a
	ret
.l5b15:
	bit 3, b
	jr z, .l5b24
	ld a, [wForwardInput]
	bit 5, a
	jr z, .l5b24
	ld a, $81
	ld [hl], a
	ret
.l5b24:
	bit 4, b
	jr z, .l5b32
	and a, $12
	cp a, $12
	jr nz, .l5b32
	ld a, $83
	ld [hl], a
	ret
.l5b32:
	bit 5, b
	jr z, .l5b40
	and a, $12
	cp a, $10
	jr nz, .l5b40
	ld a, $82
	ld [hl], a
	ret
.l5b40:
	ld a, [wForwardInput]
	bit 7, b
	jr z, .l5b4f
	bit 7, a
	jr z, .l5b4f
	ld a, $92
	ld [hl], a
	ret
.l5b4f:
	bit 6, b
	ret z
	and a, $30
	ret nz
	ld a, $80
	ld [hl], a
	ret
IF _US

; padding before WorldMapMain; value differs in every build ($6f in US 1.0)
Bank02Pad5b59:
	db $6f
ELIF _REVA
	db $5d
ELIF _PROTO
	db $79, $22
ELIF _JPPROTO
	db $7f

Func_02_5b5a_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
ELIF _JP
	db $00

Func_02_5b5a_JPProto:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
ENDC

; world map: copies SRAM $a300 to $cf00, draws the current map, runs it until a node is chosen; result in hLevelId ($fd Bear shop, $fe Wrinkly, $ff = map changed)
WorldMapMain:
	xor a, a
IF _ENGLISH
	ld [wDE9E], a
ELIF _JPPROTO
	ld [wDE9E], a
	inc a
	ld [wC5C0_JPProto], a
ELIF _JP
	ld [wDE9E], a
	inc a
	ld [wC5C0_JP], a
ENDC
	call UpdateWorldCompletionFlags
	ld hl, sWorkSave
	ld bc, wMapSaveCopy
	ld e, $28
	ld a, $0a
	ld [$0000], a
.l5b6e:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l5b6e
	xor a, a
	ld [$0000], a
	ld a, [wGameBeaten]
	and a, a
	jr z, .l5b8e
	ld a, $01
	ld [wMapAutoWalk], a
	ld a, $06
	ldh [hFFAE], a
	ld a, $04
	ldh [hFFAF], a
.l5b8e:
	ld a, [wMapAutoWalk]
	and a, a
	jr z, .l5ba2
	ldh a, [hFFAF]
	cp a, $08
	jr nz, .l5ba2
	ldh a, [hFFAE]
	ldh [hFFAF], a
	ld a, $06
	ldh [hFFAE], a
.l5ba2:
	call InitWorldMap
	ld a, [wMapCoordTable]
	ld h, a
	ld a, [wDF91]
	ld l, a
	ldh a, [hFFAF]
	add a, a
	add a, l
	jr nc, .l5bb4
	inc h
.l5bb4:
	ld l, a
	ld a, [hl+]
	ld [wScrollX], a
	ld a, [hl+]
	ld [wScrollY], a
	ld b, $00
	call SetHudHeight
	call Func_00_340f
	call Func_00_336d
	call LoadMapGraphics
	call hFF80
	call Func_00_3671
	call BlankPalettes
	ld a, $04
	call Func_00_39e7
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5bf4
	ld a, [wCF44]
	bit 6, a
	jr z, .l5bf4
	ld hl, $997a
	ld a, $db
	ld [hl+], a
	inc a
	ld [hl], a
	inc a
	ld l, $9a
	ld [hl+], a
	inc a
	ld [hl], a
.l5bf4:
	call LoadMapPathPtr
	call LoadMapLinkPtr
	call FindFurthestMapNode
	ld d, $02
	ld hl, $8000
	call Func_00_397b
	ld a, $80
	ldh [rWY], a
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $1e
	ld [wLevelEndTimer], a
	xor a, a
	ld [wDEA1], a

WorldMapLoop_2:
	call UpdateMapScroll
	ld a, [wLevelEndTimer]
	and a, a
	jr z, .l5c2e
	dec a
	ld [wLevelEndTimer], a
	and a, a
	jr nz, .l5c3c
	call QueueMapAutoWalk
	jr .l5c3c
.l5c2e:
	call Func_00_386b
	ld a, [wGameBeaten]
	and a, a
	jr z, .l5c3c
	ld a, $03
	ld [wDEA1], a
.l5c3c:
	call Func_00_39d6
	call Func_00_2231
	call HandleMapInput
	call HandleMapInput
	call DrawMapPlayerIcon
	call FarAnimateWorldMap
IF _ENGLISH
	call DrawMapNodeName
ELIF _JAPANESE
	call Func_02_5f7a
ENDC
	call Func_00_33ee
IF _ENGLISH
	ld bc, wObjects
	ld hl, $9c00
	ld d, $04
	call Func_00_3935
ELIF _JAPANESE
	call UpdateMapScroll
	call UpdateMapScroll
ENDC
	call UpdateFadeIn
	ld hl, wDE9E
	inc [hl]
	ld bc, hFFA6
	ld a, [bc]
	bit 7, a
	jr z, WorldMapLoop_2
	and a, $7f
	ld [bc], a
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
IF !_JP
	ld c, $02
	ld b, $04
.l5c80:
	push bc
	call UpdateMapScroll
	ld b, $7f
	call Func_00_3655
	xor a, a
	ldh [rSCX], a
	inc a
	ldh [rSCY], a
	ld hl, rLCDC
	set 4, [hl]
	res 1, [hl]
	ld b, $90
	call Func_00_3655
	ld hl, rLCDC
	res 4, [hl]
	set 1, [hl]
	pop bc
	dec c
	jr nz, .l5c80
	ldh a, [rBGP]
	sla a
	sla a
	and a, $fc
	ldh [rBGP], a
	ld c, $02
	dec b
	jr nz, .l5c80
ENDC
	ld hl, rLCDC
	res 5, [hl]
	res 1, [hl]
IF !_JP
	xor a, a
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ldh a, [hFFA6]
	cp a, $7e
	jr nz, .l5ccf
	ldh a, [hFFAE]
	ld a, $06
	ld a, $fd
	ldh [hFFA6], a
	ret
.l5ccf:
	cp a, $7d
	jr nz, .l5cd8
	ld a, $fe
	ldh [hFFA6], a
	ret
.l5cd8:
	ld a, [wGameBeaten]
	and a, a
	ret nz
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5d0d
	ldh a, [hFFA6]
	cp a, $05
	jr nz, .l5d01
	ld a, [wLostWorldGateFlags]
	bit 1, a
	jr nz, .l5d01
	call FarRunLostWorldGate
	ld a, [wLostWorldGateFlags]
	bit 1, a
	jr nz, .l5d01
	ldh a, [hFFB5]
	cp a, $35
IF _ENGLISH
	jp c, WorldMapMain
ELIF _JAPANESE
	jp c, Func_02_5b5a_JPProto
ENDC
.l5d01:
	ldh a, [hFFA6]
	ldh [hFFAE], a
	ld a, $ff
	ldh [hFFA6], a
	xor a, a
	ldh [hFFAF], a
	ret
.l5d0d:
	cp a, $05
	ret nz
	ldh a, [hFFA6]
	cp a, $29
	ret nz
	ld a, [wLostWorldGateFlags]
	bit 0, a
	ret nz
	call FarRunLostWorldGate
IF !_PROTO
	ldh a, [hFFB5]
	cp a, $42
	jr nz, .l5d2a
	ldh a, [hFFB6]
ELIF _PROTO
	ldh a, [hFFB6]
ENDC
	cp a, $06
	jr nc, .l5d2d
IF _ENGLISH
.l5d2a:
	jp WorldMapMain
ELIF _JAPANESE
.l5d2a:
	jp Func_02_5b5a_JPProto
ENDC
.l5d2d:
	ret

; after clearing a new level, injects the d-pad direction from the auto-walk table into wHeldButtons
QueueMapAutoWalk:
	xor a, a
	ld [wDEA1], a
	ld a, [wMapAutoWalk]
	and a, a
	ret z
	ld a, [wMapAutoWalkTable]
	ld h, a
	ld a, [wDF93]
	ld l, a
	ldh a, [hFFAF]
	and a, $3f
	add a, l
	jr nc, .l5d47
	inc h
.l5d47:
	ld l, a
	ld a, [hl+]
	ld [wDEA1], a
	xor a, a
	ld [wMapAutoWalk], a
	ret

; counts nodes until the first level that is not cleared; result in $df7a, the limit for forward travel
FindFurthestMapNode:
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5d6f
	xor a, a
.l5d58:
	ld [wInBonusStage], a
	add a, $24
	cp a, $2a
	ret z
	ld bc, wCF1C
	add a, c
	ld c, a
	ld a, [bc]
	bit 0, a
	ret z
	ld a, [wInBonusStage]
	inc a
	jr .l5d58
.l5d6f:
	xor a, a
.l5d70:
	ld [wInBonusStage], a
	and a, $3f
	push af
	ld a, [wMapNodeTable]
	ld h, a
	ld a, [wDF9B]
	ld l, a
	pop af
	add a, l
	jr nc, .l5d83
	inc h
.l5d83:
	ld l, a
	ld a, [hl+]
	bit 7, a
	jr z, .l5d9f
	cp a, $ff
	ret z
	cp a, $fe
	jr z, .l5d9f
	cp a, $fd
	jr z, .l5d9f
	and a, $7f
	ld bc, wCF1C
	add a, c
	ld c, a
	ld a, [bc]
	bit 0, a
	ret z
.l5d9f:
	ld a, [wInBonusStage]
	inc a
	jr .l5d70

DrawMapPlayerIcon:
	ld a, [wScrollX]
	ld d, a
	cp a, $b0
	jr c, .l5db2
	sub a, $60
	ld d, a
	jr .l5dba
.l5db2:
	ld a, [wCameraStepX]
	cp a, $50
	jr nz, .l5dba
	ld d, a
.l5dba:
	ld a, [wScrollY]
	add a, $1e
	ld e, a
	ldh a, [hFFAC]
	and a, a
	jr nz, .l5dc7
	inc e
	inc e
.l5dc7:
	ld hl, wDF83
	ld a, [hl]
	and a, $01
	ld l, a
	ld a, [wDE9E]
	and a, $1c
	add a, $0a
	ld h, a
	ld bc, MapPlayerIconLayout
	ld a, l
	and a, a
IF !_JP
	jr z, .l5de1
ELIF _JP
	jr z, .l5db0_jp
ENDC
	ld a, d
	add a, $10
	ld d, a
IF _JP
.l5db0_jp:
	ld a, $04
	ld [wSpriteAttributes], a
ENDC
.l5de1:
	ld a, $02
IF !_PROTO
	jp Func_00_2192
ELIF _PROTO
	call Func_00_2192
	ret
ENDC

; 2 x (dy,dx) signed offsets
MapPlayerIconLayout:
	db $f8, $00, $00, $08

; rSCX = clamp(map X - $50, 0, $60)
UpdateMapScroll:
	xor a, a
	ldh [rSCX], a
	ld [wCameraStepX], a
	ld hl, wScrollX
	ld a, [hl]
	cp a, $50
	jr c, .l5e07
	sub a, $50
	cp a, $60
	jr c, .l5e00
	ld a, $60
.l5e00:
	ldh [rSCX], a
	ld a, $50
	ld [wCameraStepX], a
.l5e07:
	xor a, a
	ld d, a
	ld hl, wTextTimer
	ld e, [hl]
	inc hl
	ld a, [hl]
	and a, a
	jr z, .l5e18
	ld a, e
	cpl
	inc a
	ld e, a
	ld d, $ff
.l5e18:
	ret

; moves along a path in progress, or reads d-pad / A at a node
HandleMapInput:
	ld a, [wMapMoving]
	and a, a
	jp nz, MapAdvancePath
	ld a, [wDEA1]
	and a, a
	ret z
	ld d, a
	ld bc, wMapLinkPtr
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld a, d
	bit 6, a
	jr nz, MapTryMove
	inc hl
	bit 7, a
	jr nz, MapTryMove
	inc hl
	bit 5, a
	jr nz, MapTryMove
	inc hl
	bit 4, a
	jr nz, MapTryMove
	bit 0, a
	ret z
	ld a, [wMapNodeTable]
	ld h, a
	ld a, [wDF9B]
	ld l, a
	ldh a, [hFFAF]
	add a, l
	jr nc, .l5e53
	inc h
.l5e53:
	ld l, a
	ld a, [hl+]
	and a, a
	ret z
	ld bc, hFFA6
	ld [bc], a
	xor a, a
	ld [wTeleporting], a
	ret

; b = signed node delta from the link table; forward moves need the node to be unlocked
MapTryMove:
	ld b, [hl]
	ld a, b
	and a, a
	ret z
	bit 7, a
	jr z, .l5e84
	ld hl, hFFAF
	ld a, [hl]
	add a, b
	ld [hl], a
	ld bc, wMapPathPtr
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	dec bc
	dec hl
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld a, $01
	ld [wMapPathReversed], a
IF _ENGLISH
	jr .l5e99
ELIF _JAPANESE
	jr .l5e9f_jpproto
ENDC
.l5e84:
	call LoadMapPathPtr
	ld hl, wInBonusStage
	ld c, [hl]
	ld hl, hFFAF
	ld a, [hl]
	bit 7, b
	jr nz, .l5e95
	cp a, c
	ret z
.l5e95:
	add a, b
	ld [hl], a
	ld a, $01
IF _JPPROTO
.l5e9f_jpproto:
	ld [wC5C0_JPProto], a
ELIF _JP
.l5e9f_jpproto:
	ld [wC5C0_JP], a
ENDC
.l5e99:
	ld [wMapMoving], a
	ld [wDF86], a

MapAdvancePath:
	ld hl, wDF86
	ld a, [hl]
	dec a
	ld [hl], a
	and a, a
	jr nz, .l5ed0
	ld a, [wMapPathReversed]
	and a, a
	jr z, .l5eb9
	call PrevMapPathSegment
	ld a, [wDF86]
	cp a, $ff
	ret nz
	jr .l5ec2
.l5eb9:
	call NextMapPathSegment
	ld a, [wTextTimer]
	cp a, $ff
	ret nz
.l5ec2:
	xor a, a
	ld [wMapMoving], a
	ld [wMapPathReversed], a
	call LoadMapLinkPtr
	call LoadMapPathPtr
	ret
.l5ed0:
	ld hl, wTextTimer
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld hl, wScrollX
	call AddMapVelocity
	ld hl, wDF84
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld hl, wScrollY

; [hl] 8.8 position += or -= b/256, sign in a
AddMapVelocity:
	ld d, [hl]
	inc hl
	and a, a
	jr nz, .l5ef1
	ld a, [hl]
	add a, b
	jr nc, .l5ef6
	inc d
	jr .l5ef6
.l5ef1:
	ld a, [hl]
	sub a, b
	jr nc, .l5ef6
	dec d
.l5ef6:
	ld [hl], a
	dec hl
	ld [hl], d
	ret

; wMapPathPtr = path list for the node hMapNode
LoadMapPathPtr:
	push bc
	ld a, [wMapPathTable]
	ld b, a
	ld a, [wDF99]
	ld c, a
	ldh a, [hFFAF]
	sla a
	ld hl, wMapPathPtr
	add a, c
	jr nc, .l5f0e
	inc b
.l5f0e:
	ld c, a
	ld a, [bc]
	ld [hl], a
	inc bc
	inc hl
	ld a, [bc]
	ld [hl], a
	pop bc
	ret

; wMapLinkPtr = link record (4 bytes) for hMapNode
LoadMapLinkPtr:
	ld a, [wMapLinkTable]
	ld b, a
	ld a, [wDF95]
	ld c, a
	ldh a, [hFFAF]
	sla a
	sla a
	ld hl, wMapLinkPtr
	add a, c
	jr nc, .l5f2c
	inc b
.l5f2c:
	ld c, a
	ld [hl], b
	inc hl
	ld [hl], c
	ret

; copies the next 5-byte segment
NextMapPathSegment:
	ld bc, wMapPathPtr
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wTextTimer
	ld d, $05
.l5f3e:
	ld a, [hl+]
	ld [bc], a
	inc bc
	dec d
	jr nz, .l5f3e
	ld bc, wMapPathPtr
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ret

; steps back one 5-byte segment and inverts both signs
PrevMapPathSegment:
	ld bc, wMapPathPtr
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	dec hl
	dec hl
	dec hl
	dec hl
	dec hl
	dec bc
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	ld bc, wTextTimer
	ld d, $02
.l5f65:
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	cpl
	ld [bc], a
	inc bc
	dec d
	jr nz, .l5f65
	ld a, [hl+]
	ld [bc], a
	ret
IF _ENGLISH

; two name lines plus completion marks: level flag bit 6 -> tiles $f9/$fa, bit 1 (DK coin) -> $fb-$fe
DrawMapNodeName:
	ld hl, wObjects
	ld d, $08
	call Func_00_397b
ENDC

Func_02_5f7a:
	ld a, [wMapNameTable]
	ld h, a
	ld a, [wDF97]
	ld l, a
	ldh a, [hFFAF]
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
IF _ENGLISH
	ld e, [hl]
	ld d, a
	ld hl, wC104
	ld c, $df
	call ConvertText
	ld hl, wC124
	ld c, $df
	call ConvertText
ELIF _JAPANESE
	ld b, a
	ld c, [hl]
	ld d, $df
	ld hl, $9c00
	call Func_00_051f_JPProto
ENDC
	ld a, [wMapNodeTable]
	ld h, a
	ld a, [wDF9B]
	ld l, a
	ldh a, [hFFAF]
	and a, $3f
	add a, l
	jr nc, .l5fac
	inc h
.l5fac:
	ld l, a
	ld a, [hl+]
	cp a, $fd
	ret z
	cp a, $fe
	jr nz, .l5fc2
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, wCF16
	add hl, de
	ld b, h
	ld c, l
	jr .l5fdc
.l5fc2:
	and a, $7f
	ld bc, wCF1C
	ld [wTemp], a
	ld e, $00
	ldh a, [hFFAE]
	cp a, $06
	jr nz, .l5fd7
	ld bc, wCF0D
	ld e, $01
.l5fd7:
	ld a, [wTemp]
	add a, c
	ld c, a
.l5fdc:
	ld a, [bc]
	bit 0, e
	jr nz, .l5fe5
	bit 0, a
	jr z, .l5ff6
.l5fe5:
	bit 6, a
	jr z, .l5ff6
	push af
	ld hl, wC110
	ld a, $f9
	ld [hl], a
	ld hl, wC130
	inc a
	ld [hl], a
	pop af
.l5ff6:
	bit 1, a
	ret z
	ld a, $fb
	ld hl, wC111
	ld [hl+], a
	inc a
	inc a
	ld [hl+], a
	ld hl, wC131
	dec a
	ld [hl+], a
	inc a
	inc a
	ld [hl+], a
	ret

; tiles and tilemap from MapGraphicsTable; Kiddy/Dixie icon tiles, ending and teleport variants
LoadMapGraphics:
	ld d, $04
	ld hl, $9a40
	call Func_00_397b
	ldh a, [hFFAE]
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
IF _US || _PROTO
	ld hl, MapGraphicsTable
ELIF _REVA
	ld hl, MapGraphicsTable_2
ELIF _JAPANESE
	ld hl, Data_02_613c_JPProto
ENDC
	add hl, bc
	push hl
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld a, e
	ld de, $9000
	call Func_00_3a55
	pop hl
	inc hl
	inc hl
	inc hl
	ld a, [hl+]
	ld e, a
	ld a, [hl+]
	ld c, [hl]
	ld b, a
	ld hl, $9800
	ld a, e
	call Func_00_3ab0
IF _US
	ld hl, MapAutoWalkTinCanValley
ELIF _REVA
	ld hl, Data_02_6240_RevA
ELIF _PROTO
	ld hl, Data_02_62a3_Proto
ELIF _JPPROTO
	ld hl, Data_02_6245_JPProto
ELIF _JP
	ldh a, [hFFAE]
	add a, a
	ld b, a
	add a, a
	add a, b
	ld c, a
	ld b, $00
	ld hl, Data_02_616f_JP
	add hl, bc
	push hl
	ld a, $01
	ldh [rVBK], a
	push hl
	call Func_00_3927
	ld d, $08
	ld hl, $9c00
	call Func_00_397b
	pop hl
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	pop hl
	inc hl
	inc hl
	inc hl
	ld a, [hl+]
	ld c, a
	ld a, [hl+]
	ld b, a
	ld a, [hl]
	ld l, c
	ld h, b
	call Func_00_3b9d_JP
	ld hl, $5efc
ENDC
	ld a, [wTeleporting]
	and a, a
	jr nz, .l605a
IF _US
	ld hl, Data_02_63f3
ELIF _REVA
	ld hl, Data_02_6390_RevA
ELIF _PROTO
	ld hl, Data_02_63f3_Proto
ELIF _JPPROTO
	ld hl, Data_02_6395_JPProto
ELIF _JP
	ld hl, $604c
ENDC
	ld a, [wGameBeaten]
	and a, a
	jr nz, .l605a
IF _US || _PROTO
	ld hl, $5f88
ELIF _REVA
	ld hl, $5f25
ELIF _JPPROTO
	ld hl, $5f2a
ELIF _JP
	ld hl, $5be1
ENDC
	ldh a, [hFFAC]
	and a, a
	jr z, .l605a
IF _US
	ld hl, InitWorldMap
ELIF _REVA
	ld hl, $608c
ELIF _PROTO
	ld hl, $60ef
ELIF _JPPROTO
	ld hl, $6091
ELIF _JP
	ld hl, $5d48
ENDC
.l605a:
	ld a, $14
	ld de, $80a0
IF _ENGLISH
	call Func_00_3a55
	ld hl, $8df0
	call Func_00_3724
ELIF _JAPANESE
	call Func_00_3a55
ENDC
	ld de, $8f90
IF _ENGLISH
	ld hl, $71a1
ELIF _JPPROTO
	ld hl, Data_02_71a0_JPProto
ELIF _JP
	ld hl, Data_02_71a0_JP
ENDC
	ld a, $1b
	call Func_00_3a55
	ldh a, [hFFAE]
	add a, $30
	ld b, a
	ret

; for each of the 7 maps ANDs bits 6 and 1 of every node into SRAM $a30d+map (bosses are exempt from the DK coin bit)
UpdateWorldCompletionFlags:
	xor a, a
	ld [wTemp2], a
.l607d:
	push af
IF _US || _REVA
	ld hl, MapNodeTables
ELIF _PROTO
	ld hl, MapNodeTables_2
ELIF _JPPROTO
	ld hl, MapNodeTables_3
ELIF _JP
	ld hl, MapNodeTables_4
ENDC
	sla a
	add a, l
	jr nc, .l6087
	inc h
.l6087:
	ld l, a
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld c, $42
.l608d:
	ld a, [hl+]
	cp a, $ff
	jr z, .l60cb
	cp a, $fe
	jr z, .l60e6
	bit 7, a
	jr z, .l608d
	and a, $7f
	cp a, $2b
	jr nc, .l608d
	push hl
	ld hl, sLevelFlags
.l60a4:
	ld [wTemp], a
	ld e, a
	ld d, $00
	add hl, de
	ld a, $0a
	ld [$0000], a
	ld d, [hl]
	xor a, a
	ld [$0000], a
	pop hl
	bit 6, d
	jr nz, .l60bc
	res 6, c
.l60bc:
	ld a, [wTemp]
	cp a, $24
	jr nc, .l608d
	bit 1, d
	jr nz, .l608d
	res 1, c
	jr .l608d
.l60cb:
	pop af
	ld b, a
	ld hl, sMapFlags
	add a, l
	ld l, a
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ld a, b
	inc a
	ld [wTemp2], a
	cp a, $07
	jr nz, .l607d
	ret
.l60e6:
	push hl
	ld a, [wTemp2]
	ld hl, sShopFlags
	jr .l60a4

; window, RNG seed and the six table pointers for the current map
InitWorldMap:
	ld a, $e7
	ld [wDEAA], a
	call Func_00_3837
	ld a, $1e
	ld [wLevelEndTimer], a
	ld a, $07
	ldh [rWX], a
	ld a, $80
	ldh [rWY], a
	xor a, a
	ld [wShopScriptPtr], a
	ld [wDF8C], a
	ld [wDF8D], a
	ld [wMapPathReversed], a
	ldh [hFFA6], a
	inc a
	ldh [rSCY], a
	ldh a, [hFFAE]
	sla a
	ld d, $00
	ld e, a
IF _US || _REVA
	ld hl, MapNodeCoordTables
ELIF _PROTO
	ld hl, MapNodeCoordTables_2
ELIF _JPPROTO
	ld hl, MapNodeCoordTables_3
ELIF _JP
	ld hl, MapNodeCoordTables_4
ENDC
	ld bc, wMapCoordTable
	call CopyMapTablePtr
IF _US || _REVA
	ld hl, MapAutoWalkTables
ELIF _PROTO
	ld hl, MapAutoWalkTables_2
ELIF _JPPROTO
	ld hl, MapAutoWalkTables_3
ELIF _JP
	ld hl, MapAutoWalkTables_4
ENDC
	call CopyMapTablePtr
IF _US || _REVA
	ld hl, MapLinkTables
ELIF _PROTO
	ld hl, MapLinkTables_2
ELIF _JPPROTO
	ld hl, Data_02_6166_JPProto
ELIF _JP
	ld hl, Data_02_6199_JP
ENDC
	call CopyMapTablePtr
IF _US || _REVA
	ld hl, MapNameTables
ELIF _PROTO
	ld hl, MapNameTables_2
ELIF _JPPROTO
	ld hl, MapNameTables_3
ELIF _JP
	ld hl, MapNameTables_4
ENDC
	call CopyMapTablePtr
IF _US || _REVA
	ld hl, MapPathTables
ELIF _PROTO
	ld hl, MapPathTables_2
ELIF _JPPROTO
	ld hl, MapPathTables_3
ELIF _JP
	ld hl, MapPathTables_4
ENDC
	call CopyMapTablePtr
IF _US || _REVA
	ld hl, MapNodeTables
ELIF _PROTO
	ld hl, MapNodeTables_2
ELIF _JPPROTO
	ld hl, MapNodeTables_3
ELIF _JP
	ld hl, MapNodeTables_4
ENDC

; [bc] = word hl[de]
CopyMapTablePtr:
	add hl, de
	ld a, [hl+]
	ld [bc], a
	inc bc
	ld a, [hl+]
	ld [bc], a
	inc bc
	ret
IF _US

; 7 maps x (tiles bank, ptr hi, lo, tilemap bank, ptr hi, lo)
MapGraphicsTable:
	db $1b, $40, $00, $1b, $71, $f5, $1b, $4a, $bb, $1b, $73, $60, $1b, $54, $e1, $1b
	db $75, $1e, $1b, $5e, $b8, $1b, $76, $d5, $1b, $67, $82, $1b, $78, $7a, $1c, $51
	db $d0, $14, $40, $01, $1c, $5f, $86, $1b, $7c, $af

; 7 big-endian pointers to node link tables, index hWorld (6 = overworld)
MapLinkTables:
	db $61, $81, $61, $a5, $61, $c9, $61, $ed, $62, $11, $62, $35, $62, $59
ELIF _REVA

MapGraphicsTable_2:
	db $1b, $40, $00, $1b, $71, $f5, $1b, $4a, $bc, $1b, $73, $60, $1b, $54, $e1, $1b
	db $75, $1e, $1b, $5e, $b8, $1b, $76, $d5, $1b, $67, $82, $1b, $78, $7a, $1c, $51
	db $d1, $14, $40, $01, $1c, $5f, $87, $1b, $7c, $b8

; 7 big-endian pointers to node link tables, index hWorld (6 = overworld)
MapLinkTables:
	db $61, $81, $61, $a5, $61, $c9, $61, $ed, $62, $11, $62, $35, $62, $59
ELIF _PROTO

; 7 maps x (tiles bank, ptr hi, lo, tilemap bank, ptr hi, lo)
MapGraphicsTable:
	db $1b, $40, $00, $1b, $71, $f5, $1b, $4a, $bb, $1b, $73, $60, $1b, $54, $e1, $1b
	db $75, $1e, $1b, $5e, $b8, $1b, $76, $d5, $1b, $67, $82, $1b, $78, $7a, $1c, $51
	db $d0, $14, $40, $01, $1c, $5f, $86, $1b, $7c, $af

MapLinkTables_2:
	db $61, $6b, $61, $8f, $61, $b3, $61, $d7, $61, $fb, $62, $1f, $62, $43
ELIF _JPPROTO

Data_02_613c_JPProto:
	db $1b, $40, $00, $1b, $71, $f4, $1b, $4a, $bb, $1b, $73, $5f, $1b, $54, $e0, $1b
	db $75, $1d, $1b, $5e, $b7, $1b, $76, $d4, $1b, $67, $81, $1b, $78, $79, $1c, $51
	db $d1, $14, $40, $01, $1c, $61, $05, $1b, $7c, $b7

Data_02_6166_JPProto:
	db $61, $74, $61, $98, $61, $bc, $61, $e0, $62, $04, $62, $28, $62, $4c
ELIF _JP

Data_02_613c_JPProto:
	db $1b, $40, $00, $1b, $71, $f4, $1b, $4a, $bb, $1b, $73, $5f, $1b, $54, $e0, $1b
	db $75, $1d, $1b, $5e, $b7, $1b, $76, $d4, $1b, $67, $81, $1b, $78, $79, $1c, $51
	db $d1, $14, $40, $01, $1c, $61, $05, $1b, $7c, $b7

Data_02_616f_JP:
	db $cd, $65, $22, $fb, $58, $21, $8b, $63, $22, $bb, $58, $21, $49, $61, $22, $7b
	db $58, $21, $07, $5f, $22, $3b, $58, $21, $c5, $5c, $22, $fb, $57, $21, $c1, $58
	db $22, $7b, $57, $21, $bd, $72, $22, $3b, $5b, $21

Data_02_6199_JP:
	db $61, $a7, $61, $cb, $61, $ef, $62, $13, $62, $37, $62, $5b, $62, $7f
ENDC

; 9 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksCapeCodswallop:
	db $01, $00, $01, $00, $01, $ff, $01, $ff, $00, $ff, $01, $ff, $00, $00, $01, $ff
	db $00, $01, $01, $ff, $ff, $01, $01, $ff, $01, $ff, $01, $ff, $01, $ff, $ff, $01
	db $00, $00, $00, $ff

; 9 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksPrimatePlains:
	db $00, $01, $01, $00, $ff, $01, $00, $00, $01, $ff, $01, $ff, $00, $ff, $01, $00
	db $00, $00, $01, $ff, $ff, $01, $ff, $01, $00, $00, $ff, $01, $01, $ff, $00, $00
	db $00, $ff, $ff, $00
IF !_JP

; 9 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksBlackforestPlateau:
	db $01, $00, $00, $00, $01, $ff, $ff, $00, $00, $ff, $ff, $01, $00, $00, $ff, $01
	db $00, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $00, $01, $00, $00, $ff, $01
	db $00, $ff, $00, $00
ELIF _JP

MapLinksBlackforestPlateau_2:
	db $01, $00, $00, $00, $01, $ff, $ff, $00

Data_02_61f7_JP:
	db $00, $ff, $ff, $01, $00, $00, $ff, $01, $00, $00, $ff, $01, $00, $01, $ff, $01
	db $ff, $00, $00, $01, $00, $00, $ff, $01, $00, $ff, $00, $00
ENDC

; 9 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksGreatApeLakes:
	db $00, $00, $00, $01, $00, $01, $ff, $00, $ff, $00, $ff, $01, $00, $00, $ff, $01
	db $00, $00, $ff, $01, $00, $ff, $ff, $01, $01, $ff, $00, $00, $01, $ff, $00, $00
	db $00, $ff, $00, $00

; 9 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksTinCanValley:
	db $00, $00, $00, $01, $00, $01, $ff, $01, $ff, $01, $01, $00, $ff, $01, $00, $00
	db $ff, $00, $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $00, $ff, $ff, $01
	db $ff, $00, $ff, $00
IF _US || _PROTO || _JP

; 9 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksLostWorld:
	db $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $00, $01
	db $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00, $00, $01, $ff, $01, $ff
	db $00, $ff, $ff, $00
ELIF _REVA

MapLinksLostWorld_2:
	db $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff

Data_02_6240_RevA:
	db $01, $ff, $00, $00, $01, $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00
	db $00, $01, $ff, $01, $ff, $00, $ff, $ff, $00
ELIF _JPPROTO

; 9 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksLostWorld:
	db $00, $01, $00, $01, $ff, $00, $ff, $01, $00, $01, $ff, $01, $ff, $00, $00, $01
	db $00, $00, $ff, $01, $01, $00, $ff, $01, $01, $ff, $00, $00, $01

Data_02_6245_JPProto:
	db $ff, $01, $ff, $00, $ff, $ff, $00
ENDC

; 6 nodes x 4 signed node deltas in the order Up, Down, Left, Right (0 = blocked)
MapLinksOverworld:
	db $01, $00, $01, $00, $01, $00, $01, $ff, $00, $ff, $ff, $01, $00, $00, $ff, $01
	db $00, $01, $ff, $01, $ff, $00, $ff, $00
IF _US || _REVA

; 7 big-endian pointers to auto-walk tables, index hWorld (6 = overworld)
MapAutoWalkTables:
	db $62, $7f, $62, $88, $62, $91, $62, $9a, $62, $a3, $62, $ac, $62, $b5
ELIF _PROTO

MapAutoWalkTables_2:
	db $62, $69, $62, $72, $62, $7b, $62, $84, $62, $8d, $62, $96, $62, $9f
ELIF _JPPROTO

MapAutoWalkTables_3:
	db $62, $72, $62, $7b, $62, $84, $62, $8d, $62, $96, $62, $9f, $62, $a8
ELIF _JP

MapAutoWalkTables_4:
	db $62, $a5, $62, $ae, $62, $b7, $62, $c0, $62, $c9, $62, $d2, $62, $db
ENDC

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkCapeCodswallop:
	db $20, $20, $20, $20, $20, $20, $20, $10, $00

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkPrimatePlains:
	db $20, $80, $20, $20, $20, $80, $10, $40, $00

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkBlackforestPlateau:
	db $40, $40, $10, $10, $10, $10, $10, $10, $00

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkGreatApeLakes:
	db $10, $80, $10, $10, $10, $10, $40, $40, $00

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkTinCanValley:
	db $10, $10, $80, $80, $10, $10, $10, $10, $00

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkLostWorld:
	db $10, $10, $10, $10, $10, $10, $40, $40, $00
IF _US || _REVA

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkOverworld:
	db $40, $40, $10, $10, $80, $00

; 7 big-endian pointers to node coordinate tables, index hWorld (6 = overworld)
MapNodeCoordTables:
	db $62, $c9, $62, $db, $62, $ed, $62, $ff, $63, $11, $63, $23, $63, $35
ELIF _PROTO

MapAutoWalkOverworld_2:
	db $40, $40, $10, $10

Data_02_62a3_Proto:
	db $80, $00

MapNodeCoordTables_2:
	db $62, $b3, $62, $c5, $62, $d7, $62, $e9, $62, $fb, $63, $0d, $63, $1f
ELIF _JPPROTO

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkOverworld:
	db $40, $40, $10, $10, $80, $00

MapNodeCoordTables_3:
	db $62, $bc, $62, $ce, $62, $e0, $62, $f2, $63, $04, $63, $16, $63, $28
ELIF _JP

; joypad direction injected after first clearing node n ($10 right, $20 left, $40 up, $80 down)
MapAutoWalkOverworld:
	db $40, $40, $10, $10, $80, $00

MapNodeCoordTables_4:
	db $62, $ef, $63, $01, $63, $13, $63, $25, $63, $37, $63, $49, $63, $5b
ENDC

; 9 x (X, Y) pixel position
MapNodeCoordsCapeCodswallop:
	db $e1, $5a, $c4, $39, $ab, $18, $83, $1f, $60, $21, $4a, $36, $1e, $4d, $3e, $30
	db $22, $04

; 9 x (X, Y) pixel position
MapNodeCoordsPrimatePlains:
	db $ee, $fa, $e6, $42, $a7, $5c, $8d, $22, $6f, $1f, $55, $3e, $18, $3f, $3e, $12
	db $47, $08

; 9 x (X, Y) pixel position
MapNodeCoordsBlackforestPlateau:
	db $3a, $44, $4b, $2e, $53, $18, $74, $11, $95, $10, $bd, $18, $bc, $35, $d7, $35
	db $f7, $23

; 9 x (X, Y) pixel position
MapNodeCoordsGreatApeLakes:
	db $14, $2a, $59, $35, $53, $4a, $92, $46, $a5, $50, $d9, $3e, $e7, $3e, $e4, $21
	db $e4, $04

; 9 x (X, Y) pixel position
MapNodeCoordsTinCanValley:
	db $1b, $02, $49, $0a, $64, $2c, $27, $3d, $2b, $55, $6b, $5a, $94, $5a, $d2, $20
	db $e3, $35

; 9 x (X, Y) pixel position
MapNodeCoordsLostWorld:
	db $24, $2c, $37, $3b, $86, $22, $6f, $52, $94, $56, $c2, $58, $d1, $49, $c6, $32
	db $e9, $fe

; 6 x (X, Y) pixel position
MapNodeCoordsOverworld:
	db $d0, $6a, $2d, $47, $3d, $18, $61, $17, $b4, $18, $d5, $4b
IF _US || _REVA

; 7 big-endian pointers to node content tables, index hWorld (6 = overworld)
MapNodeTables:
	db $63, $4f, $63, $59, $63, $63, $63, $6d, $63, $77, $63, $81, $63, $8b
ELIF _PROTO

MapNodeTables_2:
	db $63, $39, $63, $43, $63, $4d, $63, $57, $63, $61, $63, $6b, $63, $75
ELIF _JPPROTO

MapNodeTables_3:
	db $63, $42, $63, $4c, $63, $56, $63, $60, $63, $6a, $63, $74, $63, $7e
ELIF _JP

MapNodeTables_4:
	db $63, $75, $63, $7f, $63, $89, $63, $93, $63, $9d, $63, $a7, $63, $b1
ENDC

; 9 bytes: $80|level id, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesCapeCodswallop:
	db $8c, $80, $fd, $8d, $83, $fe, $86, $84, $a4, $ff

; 9 bytes: $80|level id, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesPrimatePlains:
	db $81, $8f, $8e, $fd, $89, $fe, $87, $85, $a5, $ff

; 9 bytes: $80|level id, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesBlackforestPlateau:
	db $95, $92, $8a, $fe, $88, $fd, $8b, $90, $a6, $ff

; 9 bytes: $80|level id, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesGreatApeLakes:
	db $9b, $96, $82, $fd, $fe, $9e, $91, $93, $a7, $ff

; 9 bytes: $80|level id, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesTinCanValley:
	db $9c, $94, $97, $9f, $fe, $fd, $a2, $98, $a8, $ff

; 9 bytes: $80|level id, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesLostWorld:
	db $a3, $a0, $99, $9d, $fd, $fe, $a1, $9a, $a9, $ff
IF _US

; 6 bytes: $80|world, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesOverworld:
	db $80, $81, $82, $83, $84, $85, $ff

; 7 big-endian pointers to path list tables, index hWorld (6 = overworld)
MapPathTables:
	db $63, $a0, $64, $70, $65, $87, $66, $21, $66, $c5, $67, $73, $68, $17

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsCapeCodswallop:
	db $63, $b8, $63, $c8, $63, $e2, $63, $f7, $64, $11, $64, $21, $64, $36, $64, $50
	db $64, $6a
ELIF _REVA

MapNodesOverworld_2:
	db $80, $81, $82, $83, $84

Data_02_6390_RevA:
	db $85, $ff

; 7 big-endian pointers to path list tables, index hWorld (6 = overworld)
MapPathTables:
	db $63, $a0, $64, $70, $65, $87, $66, $21, $66, $c5, $67, $73, $68, $17

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsCapeCodswallop:
	db $63, $b8, $63, $c8, $63, $e2, $63, $f7, $64, $11, $64, $21, $64, $36, $64, $50
	db $64, $6a
ELIF _PROTO

; 6 bytes: $80|world, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesOverworld:
	db $80, $81, $82, $83, $84, $85, $ff

MapPathTables_2:
	db $63, $8a, $64, $5a, $65, $71, $66, $0b, $66, $af, $67, $5d, $68, $01, $63, $a2
	db $63, $b2, $63, $cc, $63, $e1, $63, $fb, $64, $0b, $64, $20, $64, $3a, $64, $54
ELIF _JPPROTO

; 6 bytes: $80|world, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesOverworld:
	db $80, $81, $82, $83, $84, $85, $ff

MapPathTables_3:
	db $63, $93, $64, $63, $65, $7a, $66, $14, $66, $b8, $67, $66, $68, $0a, $63, $ab

Data_02_6395_JPProto:
	db $63, $bb, $63, $d5, $63, $ea, $64, $04, $64, $14, $64, $29, $64, $43, $64, $5d
ELIF _JP

; 6 bytes: $80|world, $fd = Wrinkly, $fe = Bear shop; $ff end
MapNodesOverworld:
	db $80, $81, $82, $83, $84, $85, $ff

MapPathTables_4:
	db $63, $c6, $64, $96, $65, $ad, $66, $47, $66, $eb, $67, $99, $68, $3d, $63, $de
	db $63, $ee, $64, $08, $64, $1d, $64, $37, $64, $47, $64, $5c, $64, $76, $64, $90
ENDC

; segment list in front of node 0; not reachable because node 0 has no link of -1
MapPathCapeCodswallopEntry:
	db $26, $ff, $7f, $ff, $3c, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop0:
	db $4c, $ff
	db $60, $ff, $40, $20, $ff, $00, $ff, $20, $4e, $ff, $68, $ff, $16, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop1:
	db $4d, $ff
	db $63, $ff, $17, $00, $ff, $7e, $ff, $10, $48, $ff, $6c, $ff, $0e, $54, $ff, $60
	db $ff, $17, $70, $ff, $40, $ff, $10, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop2:
	db $82, $ff, $00, $ff, $18, $69, $ff, $4d, $00, $26, $75, $ff, $34, $ff, $14, $84
IF _US
	db $ff

Data_02_63f3:
	db $00, $00, $0b, $ff
ELIF !_US
	db $ff, $00, $00, $0b, $ff
ENDC

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop3:
	db $84, $ff, $00, $00, $0b, $75, $ff, $34, $00, $14, $56, $ff, $56, $00, $0c, $80
IF !_PROTO
	db $ff, $00, $00, $16, $65, $ff, $57, $ff, $12, $ff
ELIF _PROTO
	db $ff, $00

Data_02_63f3_Proto:
	db $00, $16, $65, $ff, $57, $ff, $12, $ff
ENDC

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop4:
	db $80, $ff, $10, $ff, $10, $5a, $ff, $5a, $00, $1c, $2d, $ff, $75, $00, $1c, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop5:
	db $3c, $ff, $84, $00, $2b, $78, $ff, $32, $00, $1a, $7e, $ff, $07, $ff, $24, $72
	db $ff, $39, $ff, $0d, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop6:
	db $84, $ff, $6e, $ff, $17, $9a, $00, $6e, $ff, $17, $82, $00, $1a, $ff, $14, $82
	db $00, $14, $ff, $1a, $68, $00, $4e, $ff, $14, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop7:
	db $3c, $00, $6c, $ff, $2b, $09, $00, $87, $ff, $20, $4e, $00, $6c, $ff, $30, $7f
	db $ff, $10, $00, $32, $7d, $ff, $1b, $00, $3c, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathCapeCodswallop8:
	db $00, $00, $00, $ff, $ff, $ff
IF _US || _REVA

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsPrimatePlains:
	db $64, $88, $64, $a2, $64, $c6, $64, $f4, $64, $fa, $65, $14, $65, $51, $65, $75
	db $65, $80
ELIF _PROTO

MapPathsPrimatePlains_2:
	db $64, $72, $64, $8c, $64, $b0, $64, $de, $64, $e4, $64, $fe, $65, $3b, $65, $5f
	db $65, $6a
ELIF _JPPROTO

MapPathsPrimatePlains_3:
	db $64, $7b, $64, $95, $64, $b9, $64, $e7, $64, $ed, $65, $07, $65, $44, $65, $68
	db $65, $73
ELIF _JP

MapPathsPrimatePlains_4:
	db $64, $ae, $64, $c8, $64, $ec, $65, $1a, $65, $20, $65, $3a, $65, $77, $65, $9b
	db $65, $a6
ENDC

; segment list in front of node 0; not reachable because node 0 has no link of -1
MapPathPrimatePlainsEntry:
	db $00, $00, $00, $ff, $ff, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains0:
	db $2a, $ff, $93, $00, $55, $2c, $00, $79, $00, $17, $2c, $ff, $79, $00, $17, $3a
	db $00, $74, $00, $09, $82, $00, $00, $00, $0a, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains1:
	db $1a, $00, $82, $00, $0a, $68, $00, $4e, $00, $14, $0e, $ff
	db $7e, $00, $12, $84, $ff, $84, $00, $17, $78, $ff, $28, $00, $20, $87, $ff, $05
	db $00, $33, $72, $ff, $3c, $ff, $2b, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains2:
	db $6c, $ff, $48, $ff, $15, $46, $ff, $70, $ff, $12, $68, $ff, $40, $ff, $20, $78
	db $ff, $1e, $ff, $33, $38, $00, $70, $ff, $12, $68, $00, $4e, $ff, $14, $79, $00
	db $37, $ff, $17, $39, $00, $72, $ff, $0d, $0e, $ff, $7e, $ff, $12, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains3:
	db $7c, $ff, $0c, $ff, $40, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains4:
	db $78, $ff, $20, $00, $20, $77, $ff, $31, $00, $25, $38, $ff, $70, $00, $12, $16
	db $00, $79, $00, $17, $78, $00, $2d, $00, $11, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains5:
	db $46, $00, $69, $00, $07, $00, $00, $84, $00, $17, $62, $ff
	db $54, $00, $12, $6c, $ff
	db $48, $00, $0e, $30, $ff
	db $78, $00, $15, $68, $ff, $4e, $00, $14, $75, $ff, $00, $00, $58, $72, $ff, $48
IF _US || _PROTO || _JP
	db $ff, $2b, $09, $ff, $7e, $ff, $1c, $80, $00, $80, $ff, $10, $6c, $00, $3c, $ff
	db $15, $82, $00, $00, $00, $0a, $ff
ELIF _REVA
	db $ff

Data_02_653b_RevA:
	db $2b, $09, $ff, $7e, $ff, $1c, $80, $00, $80, $ff, $10, $6c, $00, $3c, $ff, $15
	db $82, $00, $00, $00, $0a, $ff
ELIF _JPPROTO
	db $ff, $2b, $09, $ff, $7e, $ff, $1c, $80, $00, $80, $ff, $10, $6c, $00, $3c, $ff
	db $15, $82, $00

Data_02_6540_JPProto:
	db $00, $00, $0a, $ff
ENDC

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains6:
	db $82, $00, $00, $00, $0a, $78, $00, $30, $00, $15, $7e, $00, $23, $ff, $25, $51
	db $00, $6c, $ff, $1c, $18, $00, $7e, $ff, $2b, $0e, $ff, $7e, $ff, $12, $6c, $ff
	db $48, $ff
	db $0e, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains7:
	db $20, $00, $80, $ff, $10, $77, $00, $33, $ff, $0f, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathPrimatePlains8:
	db $00, $00, $00, $ff, $ff, $00, $ff
IF _US

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsBlackforestPlateau:
	db $65, $9f, $65, $af, $65, $bf, $65, $ca, $65, $df, $65, $ef, $66, $04, $66, $0f
	db $66, $1a

; segment list in front of node 0; not reachable because node 0 has no link of -1
MapPathBlackforestPlateauEntry:
	db $cc, $ff, $99, $ff, $0f

Data_02_659e:
	db $ff
ELIF _REVA

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsBlackforestPlateau:
	db $65, $9f, $65, $af, $65, $bf, $65, $ca, $65, $df, $65, $ef, $66, $04, $66, $0f
	db $66, $1a

MapPathBlackforestPlateauEntry_2:
	db $cc, $ff, $99, $ff, $0f, $ff
ELIF _PROTO

MapPathsBlackforestPlateau_2:
	db $65, $89, $65, $99, $65, $a9, $65, $b4, $65, $c9, $65, $d9, $65, $ee, $65, $f9
	db $66, $04

MapPathBlackforestPlateauEntry_2:
	db $cc, $ff, $99, $ff, $0f, $ff
ELIF _JPPROTO

MapPathsBlackforestPlateau_3:
	db $65, $92, $65, $a2, $65, $b2, $65, $bd, $65, $d2, $65, $e2, $65, $f7, $66, $02
	db $66, $0d

MapPathBlackforestPlateauEntry_2:
	db $cc, $ff, $99, $ff, $0f, $ff
ELIF _JP

MapPathsBlackforestPlateau_4:
	db $65, $c5, $65, $d5, $65, $e5, $65, $f0, $66, $05, $66, $15, $66, $2a, $66, $35
	db $66, $40

MapPathBlackforestPlateauEntry_2:
	db $cc, $ff, $99, $ff, $0f, $ff
ENDC

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau0:
	db $06, $ff, $82, $ff, $14, $07, $ff, $82, $ff, $14, $f7, $00, $1a, $ff, $14, $ff
IF !_PROTO

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau1:
	db $d8, $00, $90, $ff, $07, $39, $ff, $f7, $ff, $0d, $a0, $00, $c8, $ff, $0a, $ff
ELIF _PROTO

MapPathBlackforestPlateau1_2:
	db $d8, $00, $90, $ff, $07

Data_02_659e_Proto:
	db $39, $ff, $f7, $ff, $0d, $a0, $00, $c8, $ff, $0a, $ff
ENDC

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau2:
	db $84, $00, $18, $ff, $40, $0e, $00, $1c, $ff, $12, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau3:
	db $84, $00, $dc, $00, $06, $82, $00, $06, $ff, $28, $e0, $00, $70, $ff, $09, $80
	db $00, $00, $00, $08, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau4:
	db $80, $00, $00, $00, $08, $f0, $00, $60, $00, $0b, $fc, $00, $24, $00, $1c, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau5:
	db $46, $ff
	db $f5, $00, $07, $66, $00, $ee, $00, $08, $78, $ff, $dc, $00, $0d, $80, $00, $e0
	db $00, $08, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau6:
	db $fc, $00, $18, $00, $15, $fc, $00, $38, $ff, $09, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau7:
	db $f0, $00, $64, $ff, $24, $60, $ff, $f0, $ff, $05, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathBlackforestPlateau8:
	db $00, $00, $00, $00, $ff, $00, $ff
IF _US || _REVA

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsGreatApeLakes:
	db $66, $39, $66, $5d, $66, $63, $66, $73, $66, $83, $66, $9d, $66, $a8, $66, $b8
	db $66, $be
ELIF _PROTO

MapPathsGreatApeLakes_2:
	db $66, $23, $66, $47, $66, $4d, $66, $5d, $66, $6d, $66, $87, $66, $92, $66, $a2
	db $66, $a8
ELIF _JPPROTO

MapPathsGreatApeLakes_3:
	db $66, $2c, $66, $50, $66, $56, $66, $66, $66, $76, $66, $90, $66, $9b, $66, $ab
	db $66, $b1
ELIF _JP

MapPathsGreatApeLakes_4:
	db $66, $5f, $66, $83, $66, $89, $66, $99, $66, $a9, $66, $c3, $66, $ce, $66, $de
	db $66, $e4
ENDC

; segment list in front of node 0; not reachable because node 0 has no link of -1
MapPathGreatApeLakesEntry:
	db $00, $00, $00, $00, $00, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes0:
	db $20, $00, $80, $00, $10, $7d, $00, $0a, $ff, $33, $84, $00, $00, $00, $15, $5a
IF !_JP
	db $00, $5a, $ff
ELIF _JP
	db $00

Data_02_6670_JP:
	db $5a, $ff
ENDC
	db $09, $82, $00, $00, $00, $1a, $1c, $00, $7e, $00, $12, $80, $00, $00, $00, $20
	db $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes1:
	db $1e, $ff, $73, $00, $30, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes2:
	db $c4, $00, $03, $ff, $25, $c4, $00, $04, $ff, $25, $78, $00, $2d, $ff, $11, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes3:
	db $12, $00, $7e, $00, $0e, $87, $00, $09, $00, $1c, $68, $00, $4e, $00, $0a, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes4:
	db $78, $00, $30, $ff, $0b, $82, $00, $0a, $ff, $33, $72, $00, $18, $ff, $2b, $6e
	db $00, $42, $ff
	db $0c, $10, $ff, $80, $ff, $10, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes5:
	db $77, $00, $33, $00, $0f, $78, $00, $2d, $ff, $11, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes6:
	db $78, $ff, $28, $ff, $0d, $16, $00, $79, $ff, $17, $00, $00, $88, $ff, $20, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes7:
	db $00, $00, $78, $ff, $40, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathGreatApeLakes8:
	db $00, $00, $00, $00, $ff, $00, $ff
IF _US || _REVA

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsTinCanValley:
	db $66, $dd, $66, $ed, $66, $f8, $67, $17, $67, $22, $67, $3c, $67, $4c, $67, $61
	db $67, $6c
ELIF _PROTO

MapPathsTinCanValley_2:
	db $66, $c7, $66, $d7, $66, $e2, $67, $01, $67, $0c, $67, $26, $67, $36, $67, $4b
	db $67, $56
ELIF _JPPROTO

MapPathsTinCanValley_3:
	db $66, $d0, $66, $e0, $66, $eb, $67, $0a, $67, $15, $67, $2f, $67, $3f, $67, $54
	db $67, $5f
ELIF _JP

MapPathsTinCanValley_4:
	db $67, $03, $67, $13, $67, $1e, $67, $3d, $67, $48, $67, $62, $67, $72, $67, $87
	db $67, $92
ENDC

; segment list in front of node 0; not reachable because node 0 has no link of -1
MapPathTinCanValleyEntry:
	db $00, $00, $00, $00, $00, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley0:
	db $4b, $00, $69, $00, $11, $90, $00, $04, $ff
	db $40, $77, $00, $33, $00, $0f, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley1:
	db $8c, $00, $19, $00, $33, $00, $00, $78, $00, $40, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley2:
	db $80, $ff, $08, $ff, $20, $78, $ff, $24, $ff, $15, $82, $ff, $14, $00, $1a, $75
	db $ff, $27, $00, $14, $51, $ff, $6c, $00, $1c, $69, $ff, $4b, $00, $11, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley3:
	db $37, $00, $79, $00, $17, $09, $ff, $7e, $00, $1c, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley4:
	db $7e, $00, $00, $00, $0c, $40, $00, $70, $00, $10, $78, $00, $00, $00, $41, $78
	db $00, $1e, $00, $1a, $7e, $00, $2d, $ff, $1c, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley5:
	db $5a, $00, $5a, $00, $0e, $96, $00, $0c, $ff
	db $26, $78, $00, $18, $ff, $20, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley6:
	db $60, $00, $3c, $ff, $80, $37, $00, $6e, $ff, $17, $14, $00, $82, $ff, $1a, $68
	db $00, $4e, $ff
	db $14, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley7:
	db $58, $00, $58, $00, $17, $46, $00, $62, $00, $25, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathTinCanValley8:
	db $00, $00, $00, $00, $ff, $00, $ff
IF _US || _REVA

; 9 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsLostWorld:
	db $67, $8b, $67, $96, $67, $ab, $67, $bb, $67, $c6, $67, $d6, $67, $e1, $67, $ec
	db $68, $10
ELIF _PROTO

MapPathsLostWorld_2:
	db $67, $75, $67, $80, $67, $95, $67, $a5, $67, $b0, $67, $c0, $67, $cb, $67, $d6
	db $67, $fa
ELIF _JPPROTO

MapPathsLostWorld_3:
	db $67, $7e, $67, $89, $67, $9e, $67, $ae, $67, $b9, $67, $c9, $67, $d4, $67, $df
	db $68, $03
ELIF _JP

MapPathsLostWorld_4:
	db $67, $b1, $67, $bc, $67, $d1, $67, $e1, $67, $ec, $67, $fc, $68, $07, $68, $12
	db $68, $36
ENDC

; segment list in front of node 0; not reachable because node 0 has no link of -1
MapPathLostWorldEntry:
	db $00, $00, $00, $00, $00, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld0:
	db $21, $00, $79, $00, $17, $77, $00, $23, $00, $25, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld1:
	db $85, $00, $1c, $00, $25, $78, $00, $18, $ff, $2b, $5f, $00, $64, $ff, $33, $73
	db $00, $19, $ff, $33, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld2:
	db $48, $00, $70, $00, $20, $5a, $ff
	db $48, $00, $55, $21, $ff
	db $79, $00, $17, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld3:
	db $7e, $00, $31, $00, $25, $78, $00, $12, $ff, $2b, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld4:
	db $6e, $00, $42, $00, $0c, $7e, $00, $15, $ff
	db $3c, $78, $00, $28, $00, $1a, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld5:
	db $2d, $00, $78, $ff, $11, $68, $00, $40, $ff, $20, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld6:
	db $24, $ff, $75, $ff, $1c, $50, $ff, $64, $ff, $1a, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld7:
	db $79, $ff, $16, $00, $17, $5a, $ff, $5a, $ff, $1a, $00, $00, $78, $ff, $33, $5a
	db $00, $5a, $ff
	db $1c, $8c, $00, $0f, $ff, $33, $e4, $00, $78, $ff, $0b, $e4, $00, $78, $ff, $0b
	db $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathLostWorld8:
	db $00, $00, $00, $00, $ff, $00, $ff
IF _US || _REVA

; 6 pointers; path n leads from node n to n+1, the bytes before it are walked backwards
MapPathsOverworld:
	db $68, $29, $68, $5c, $68, $71, $68, $7c, $68, $96, $68, $a1
ELIF _PROTO

MapPathsOverworld_2:
	db $68, $13, $68, $46, $68, $5b, $68, $66, $68, $80, $68, $8b
ELIF _JPPROTO

MapPathsOverworld_3:
	db $68, $1c, $68, $4f, $68, $64, $68, $6f, $68, $89, $68, $94
ELIF _JP

MapPathsOverworld_4:
	db $68, $4f, $68, $82, $68, $97, $68, $a2, $68, $bc, $68, $c7
ENDC

; segment list in front of node 0; not reachable because node 0 has no link of -1
MapPathOverworldEntry:
	db $00, $00, $00, $00, $00, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathOverworld0:
	db $66, $ff, $6c, $ff, $2b, $7c, $ff, $1f, $00, $08, $5c, $ff, $5c, $ff, $0b, $00
	db $00, $80, $ff, $08, $5f, $ff, $50, $ff, $33, $82, $ff, $00, $00, $1a, $6e, $ff
	db $58, $00, $17, $78, $ff
	db $10, $ff, $20, $81, $ff, $03, $ff, $56, $6f, $ff, $00, $ff, $5f, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathOverworld1:
	db $82, $ff, $00, $ff, $14, $60, $ff, $50, $ff, $10, $00, $00, $84, $ff, $17, $6c
	db $00, $68, $ff, $4b, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathOverworld2:
	db $6c, $00, $48, $ff
	db $0e, $7c, $00, $08, $00, $40, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathOverworld3:
	db $7b, $00, $00, $00, $52, $6c, $00, $3c, $00, $2b, $7e, $00, $15, $ff
	db $0c, $5a, $00, $5a, $ff
	db $11, $80, $00, $10, $ff, $20, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathOverworld4:
	db $21, $00, $78, $00, $53, $64, $00, $38, $00, $3a, $ff

; path segments of 5 bytes (dX/256, sign, dY/256, sign, frames), $ff end
MapPathOverworld5:
	db $00, $00, $00, $00, $ff, $00, $ff
IF _US

; 7 big-endian pointers to level name tables, index hWorld (6 = overworld)
MapNameTables:
	db $68, $b6, $68, $c8, $68, $da, $68, $ec, $68, $fe, $69, $10, $69, $22

; 60 big-endian pointers, 9 per world and 6 for the overworld
LevelNamePointers:
	dwbe Name_RedWharf
	dwbe Name_SeabedShanty
	dwbe Name_WrinklyRefuge
	dwbe Name_FordKnocks
	dwbe Name_TotalRekoil
	dwbe Name_SheepyShop
	dwbe Name_KocoChannel
	dwbe Name_LiftshaftLottery
	dwbe Name_BarbosBastion
	dwbe Name_CoralQuarrel
	dwbe Name_MinkyMischief
	dwbe Name_JettyJitters
	dwbe Name_WrinklyRefuge
	dwbe Name_BlackIceBlitz
	dwbe Name_SheepyShop
	dwbe Name_RiverbankRiot
	dwbe Name_MillerInstinct
	dwbe Name_BleakMagic
	dwbe Name_RocketeerRally
	dwbe Name_VertigoVerge
	dwbe Name_PolarPitfalls
	dwbe Name_SheepyShop
	dwbe Name_SurfaceTension
	dwbe Name_WrinklyRefuge
	dwbe Name_TundraBlunda
	dwbe Name_RedwoodRampage
	dwbe Name_ArichAttack
	dwbe Name_JungleJeopardy
	dwbe Name_FootlooseFalls
	dwbe Name_DeepReefGrief
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_KarbineKaos
	dwbe Name_SimianShimmy
	dwbe Name_RockfaceChase
	dwbe Name_KrazyKaos
	dwbe Name_TropicalTightropes
	dwbe Name_ClifftopCritters
	dwbe Name_RicketyRapids
	dwbe Name_BazukaBombard
	dwbe Name_SheepyShop
	dwbe Name_WrinklyRefuge
	dwbe Name_UglyDucting
	dwbe Name_StalagmiteFrights
	dwbe Name_KRoolDuel
	dwbe Name_WhiplashDash
	dwbe Name_KuchukaKarnage
	dwbe Name_HauntedHollows
	dwbe Name_RainforestRumble
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_BarrelBoulevard
	dwbe Name_GhoulishGrotto
	dwbe Name_KRoolsLastStand
	dwbe Name_CapeCodswallop
	dwbe Name_PrimatePlains
	dwbe Name_BlackforestPlateau
	dwbe Name_GreatApeLakes
	dwbe Name_TinCanValley
	dwbe Name_TheLostWorld

; name strings: two $ff-terminated lines each
Name_SheepyShop:
	db "  SHEEPY", $ff
	db "   SHOP", $ff

Name_WrinklyRefuge:
	db "  WRINKLY", $ff
	db "  REFUGE", $ff

Name_RedWharf:
	db $20, $20, $20, $20, $52, $45, $44, $ff
	db "   WHARF", $ff

Name_SeabedShanty:
	db "  SEABED", $ff
	db "  SHANTY", $ff

Name_FordKnocks:
	db "   FORD", $ff
	db "  KNOCKS", $ff

Name_TotalRekoil:
	db "  TOTAL", $ff
	db "  REKOIL", $ff

Name_KocoChannel:
	db "   KOCO", $ff
	db "  CHANNEL", $ff

Name_LiftshaftLottery:
	db " LIFTSHAFT", $ff
	db "  LOTTERY", $ff

Name_BarbosBastion:
	db "  BARBOS", $ff
	db "  BASTION", $ff

Name_CoralQuarrel:
	db "   CORAL", $ff
	db "  QUARREL", $ff

Name_MinkyMischief:
	db "   MINKY", $ff
	db " MISCHIEF", $ff

Name_JettyJitters:
	db "   JETTY", $ff
	db "  JITTERS", $ff

Name_BlackIceBlitz:
	db " BLACK ICE", $ff
	db $20, $20

Data_02_6a17:
	db " BLITZ", $ff

Name_RiverbankRiot:
	db " RIVERBANK", $ff
	db "   RIOT", $ff

Name_MillerInstinct:
	db "  MILLER", $ff
	db " INSTINCT", $ff

Name_BleakMagic:
	db "   BLEAK", $ff
	db "   MAGIC", $ff

Name_RocketeerRally:
	db " ROCKETEER", $ff
	db "   RALLY", $ff

Name_VertigoVerge:
	db "  VERTIGO"

Data_02_6a73:
	db $ff, "   VERGE", $ff

Name_PolarPitfalls:
	db "   POLAR", $ff
	db " PITFALLS", $ff

Name_SurfaceTension:
	db "  SURFACE", $ff
	db "  TENSION", $ff

Name_TundraBlunda:
	db "  TUNDRA", $ff
	db "  BLUNDA", $ff

Name_RedwoodRampage:
	db "  REDWOOD", $ff
	db "  RAMPAGE", $ff

Name_ArichAttack:
	db "   ARICH", $ff
	db "  ATTACK", $ff

Name_JungleJeopardy:
	db "  JUNGLE", $ff
	db " JEOPARDY", $ff

Name_FootlooseFalls:
	db " FOOTLOOSE", $ff
	db "   FALLS", $ff

Name_DeepReefGrief:
	db " DEEP REEF", $ff
	db "   GRIEF", $ff

Name_KarbineKaos:
	db "  KARBINE", $ff
	db "   KAOS", $ff

Name_SimianShimmy:
	db "  SIMIAN", $ff
	db "  SHIMMY", $ff

Name_RockfaceChase:
	db " ROCKFACE", $ff
	db "   CHASE", $ff

Name_KrazyKaos:
	db "  KRAZY", $ff
	db "   KAOS", $ff

Name_TropicalTightropes:
	db " TROPICAL", $ff
	db "TIGHTROPES", $ff

Name_ClifftopCritters:
	db " CLIFFTOP", $ff
	db " CRITTERS", $ff

Name_RicketyRapids:
	db "  RICKETY", $ff
	db "  RAPIDS", $ff

Name_BazukaBombard:
	db "  BAZUKA", $ff
	db " BOMBARD", $ff

Name_UglyDucting:
	db "   UGLY", $ff
	db " DUCTING", $ff

Name_StalagmiteFrights:
	db "STALAGMITE", $ff
	db "  FRIGHTS", $ff

Name_KRoolDuel:
	db "  K ROOL", $ff
	db "   DUEL", $ff

Name_WhiplashDash:
	db " WHIPLASH", $ff
	db "   DASH", $ff

Name_KuchukaKarnage:
	db "  KUCHUKA", $ff
	db "  KARNAGE", $ff

Name_HauntedHollows:
	db "  HAUNTED", $ff
	db "  HOLLOWS", $ff

Name_RainforestRumble:
	db "RAINFOREST", $ff
	db "  RUMBLE", $ff

Name_BarrelBoulevard:
	db "  BARREL", $ff
	db " BOULEVARD", $ff

Name_GhoulishGrotto:
	db " GHOULISH", $ff
	db "  GROTTO", $ff

Name_KRoolsLastStand:
	db " K ROOLS", $ff
	db "LAST STAND", $ff

Name_CapeCodswallop:
	db "   CAPE", $ff
	db "CODSWALLOP", $ff

Name_PrimatePlains:
	db "  PRIMATE", $ff
	db "  PLAINS", $ff

Name_BlackforestPlateau:
	db "BLACKFOREST", $ff
	db "  PLATEAU", $ff

Name_GreatApeLakes:
	db " GREAT APE", $ff
	db "   LAKES", $ff

Name_TinCanValley:
	db "  TIN CAN", $ff
	db "  VALLEY", $ff

Name_TheLostWorld:
	db "  THE LOST", $ff
	db "   WORLD", $ff
ELIF _REVA

; 7 big-endian pointers to level name tables, index hWorld (6 = overworld)
MapNameTables:
	db $68, $b6, $68, $c8, $68, $da, $68, $ec, $68, $fe, $69, $10, $69, $22

; 60 big-endian pointers, 9 per world and 6 for the overworld
LevelNamePointers:
	dwbe Name_RedWharf
	dwbe Name_SeabedShanty
	dwbe Name_WrinklyRefuge
	dwbe Name_FordKnocks
	dwbe Name_TotalRekoil
	dwbe Name_SheepyShop
	dwbe Name_KocoChannel
	dwbe Name_LiftshaftLottery
	dwbe Name_BarbosBastion
	dwbe Name_CoralQuarrel
	dwbe Name_MinkyMischief
	dwbe Name_JettyJitters
	dwbe Name_WrinklyRefuge
	dwbe Name_BlackIceBlitz
	dwbe Name_SheepyShop
	dwbe Name_RiverbankRiot
	dwbe Name_MillerInstinct
	dwbe Name_BleakMagic
	dwbe Name_RocketeerRally
	dwbe Name_VertigoVerge_2
	dwbe Name_PolarPitfalls
	dwbe Name_SheepyShop
	dwbe Name_SurfaceTension
	dwbe Name_WrinklyRefuge
	dwbe Name_TundraBlunda
	dwbe Name_RedwoodRampage
	dwbe Name_ArichAttack
	dwbe Name_JungleJeopardy
	dwbe Name_FootlooseFalls
	dwbe Name_DeepReefGrief
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_KarbineKaos
	dwbe Name_SimianShimmy
	dwbe Name_RockfaceChase
	dwbe Name_KrazyKaos
	dwbe Name_TropicalTightropes
	dwbe Name_ClifftopCritters
	dwbe Name_RicketyRapids
	dwbe Name_BazukaBombard
	dwbe Name_SheepyShop
	dwbe Name_WrinklyRefuge
	dwbe Name_UglyDucting
	dwbe Name_StalagmiteFrights
	dwbe Name_KRoolDuel
	dwbe Name_WhiplashDash
	dwbe Name_KuchukaKarnage
	dwbe Name_HauntedHollows
	dwbe Name_RainforestRumble
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_BarrelBoulevard
	dwbe Name_GhoulishGrotto
	dwbe Name_KRoolsLastStand
	dwbe Name_CapeCodswallop
	dwbe Name_PrimatePlains
	dwbe Name_BlackforestPlateau
	dwbe Name_GreatApeLakes
	dwbe Name_TinCanValley
	dwbe Name_TheLostWorld

; name strings: two $ff-terminated lines each
Name_SheepyShop:
	db "  SHEEPY", $ff
	db "   SHOP", $ff

Name_WrinklyRefuge:
	db "  WRINKLY", $ff
	db "  REFUGE", $ff

Name_RedWharf:
	db $20, $20, $20, $20, $52, $45, $44, $ff
	db "   WHARF", $ff

Name_SeabedShanty:
	db "  SEABED", $ff
	db "  SHANTY", $ff

Name_FordKnocks:
	db "   FORD", $ff
	db "  KNOCKS", $ff

Name_TotalRekoil:
	db "  TOTAL", $ff
	db "  REKOIL", $ff

Name_KocoChannel:
	db "   KOCO", $ff
	db "  CHANNEL", $ff

Name_LiftshaftLottery:
	db " LIFTSHAFT", $ff
	db $20

Data_02_69b5_RevA:
	db " LOTTERY", $ff

Name_BarbosBastion:
	db "  BARBOS", $ff
	db "  BASTION", $ff

Name_CoralQuarrel:
	db "   CORAL", $ff
	db "  QUARREL", $ff

Name_MinkyMischief:
	db "   MINKY", $ff
	db " MISCHIEF", $ff

Name_JettyJitters:
	db "   JETTY", $ff
	db "  JITTERS", $ff

Name_BlackIceBlitz:
	db " BLACK ICE", $ff
	db "   BLITZ", $ff

Name_RiverbankRiot:
	db " RIVERBANK", $ff
	db "   RIOT", $ff

Name_MillerInstinct:
	db "  MILLER", $ff
	db " INSTINCT", $ff

Name_BleakMagic:
	db "   BLEAK", $ff
	db "   MAGIC", $ff

Name_RocketeerRally:
	db " ROCKETEER", $ff
	db "   RALLY", $ff

Name_VertigoVerge_2:
	db "  VERTIGO", $ff
	db $20

Data_02_6a75_RevA:
	db "  VERGE", $ff

Name_PolarPitfalls:
	db "   POLAR", $ff
	db " PITFALLS", $ff

Name_SurfaceTension:
	db "  SURFACE", $ff
	db "  TENSION", $ff

Name_TundraBlunda:
	db "  TUNDRA", $ff
	db "  BLUNDA", $ff

Name_RedwoodRampage:
	db "  REDWOOD", $ff
	db "  RAMPAGE", $ff

Name_ArichAttack:
	db "   ARICH", $ff
	db "  ATTACK", $ff

Name_JungleJeopardy:
	db "  JUNGLE", $ff
	db " JEOPARDY", $ff

Name_FootlooseFalls:
	db " FOOTLOOSE", $ff
	db "   FALLS", $ff

Name_DeepReefGrief:
	db " DEEP REEF", $ff
	db "   GRIEF", $ff

Name_KarbineKaos:
	db "  KARBINE", $ff
	db "   KAOS", $ff

Name_SimianShimmy:
	db "  SIMIAN", $ff
	db "  SHIMMY", $ff

Name_RockfaceChase:
	db " ROCKFACE", $ff
	db "   CHASE", $ff

Name_KrazyKaos:
	db "  KRAZY", $ff
	db "   KAOS", $ff

Name_TropicalTightropes:
	db " TROPICAL", $ff
	db "TIGHTROPES", $ff

Name_ClifftopCritters:
	db " CLIFFTOP", $ff
	db " CRITTERS", $ff

Name_RicketyRapids:
	db "  RICKETY", $ff
	db "  RAPIDS", $ff

Name_BazukaBombard:
	db "  BAZUKA", $ff
	db " BOMBARD", $ff

Name_UglyDucting:
	db "   UGLY", $ff
	db " DUCTING", $ff

Name_StalagmiteFrights:
	db "STALAGMITE", $ff
	db "  FRIGHTS", $ff

Name_KRoolDuel:
	db "  K ROOL", $ff
	db "   DUEL", $ff

Name_WhiplashDash:
	db " WHIPLASH", $ff
	db "   DASH", $ff

Name_KuchukaKarnage:
	db "  KUCHUKA", $ff
	db "  KARNAGE", $ff

Name_HauntedHollows:
	db "  HAUNTED", $ff
	db "  HOLLOWS", $ff

Name_RainforestRumble:
	db "RAINFOREST", $ff
	db "  RUMBLE", $ff

Name_BarrelBoulevard:
	db "  BARREL", $ff
	db " BOULEVARD", $ff

Name_GhoulishGrotto:
	db " GHOULISH", $ff
	db "  GROTTO", $ff

Name_KRoolsLastStand:
	db " K ROOLS", $ff
	db "LAST STAND", $ff

Name_CapeCodswallop:
	db "   CAPE", $ff
	db "CODSWALLOP", $ff

Name_PrimatePlains:
	db "  PRIMATE", $ff
	db "  PLAINS", $ff

Name_BlackforestPlateau:
	db "BLACKFOREST", $ff
	db "  PLATEAU", $ff

Name_GreatApeLakes:
	db " GREAT APE", $ff
	db "   LAKES", $ff

Name_TinCanValley:
	db "  TIN CAN", $ff
	db "  VALLEY", $ff

Name_TheLostWorld:
	db "  THE LOST", $ff
	db "   WORLD", $ff
ELIF _PROTO

MapNameTables_2:
	db $68, $a0, $68, $b2, $68, $c4, $68, $d6, $68, $e8, $68, $fa, $69, $0c

; 60 big-endian pointers, 9 per world and 6 for the overworld
LevelNamePointers:
	dwbe Name_RedWharf
	dwbe Name_SeabedShanty
	dwbe Name_WrinklyRefuge
	dwbe Name_FordKnocks
	dwbe Name_TotalRekoil
	dwbe Name_SheepyShop
	dwbe Name_KocoChannel
	dwbe Name_LiftshaftLottery
	dwbe Name_BarbosBastion
	dwbe Name_CoralQuarrel
	dwbe Name_MinkyMischief
	dwbe Name_JettyJitters
	dwbe Name_WrinklyRefuge
	dwbe Name_BlackIceBlitz
	dwbe Name_SheepyShop
	dwbe Name_RiverbankRiot
	dwbe Name_MillerInstinct
	dwbe Name_BleakMagic
	dwbe Name_RocketeerRally
	dwbe Name_VertigoVerge_2
	dwbe Name_PolarPitfalls
	dwbe Name_SheepyShop
	dwbe Name_SurfaceTension
	dwbe Name_WrinklyRefuge
	dwbe Name_TundraBlunda
	dwbe Name_RedwoodRampage
	dwbe Name_ArichAttack
	dwbe Name_JungleJeopardy
	dwbe Name_FootlooseFalls
	dwbe Name_DeepReefGrief
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_KarbineKaos
	dwbe Name_SimianShimmy
	dwbe Name_RockfaceChase
	dwbe Name_KrazyKaos
	dwbe Name_TropicalTightropes
	dwbe Name_ClifftopCritters
	dwbe Name_RicketyRapids
	dwbe Name_BazukaBombard
	dwbe Name_SheepyShop
	dwbe Name_WrinklyRefuge
	dwbe Name_UglyDucting
	dwbe Name_StalagmiteFrights
	dwbe Name_KRoolDuel
	dwbe Name_WhiplashDash
	dwbe Name_KuchukaKarnage
	dwbe Name_HauntedHollows
	dwbe Name_RainforestRumble
	dwbe Name_WrinklyRefuge
	dwbe Name_SheepyShop
	dwbe Name_BarrelBoulevard
	dwbe Name_GhoulishGrotto
	dwbe Name_KRoolsLastStand
	dwbe Name_CapeCodswallop
	dwbe Name_PrimatePlains
	dwbe Name_BlackforestPlateau
	dwbe Name_GreatApeLakes
	dwbe Name_TinCanValley
	dwbe Name_TheLostWorld

; name strings: two $ff-terminated lines each
Name_SheepyShop:
	db "  SHEEPY", $ff
	db "   SHOP", $ff

Name_WrinklyRefuge:
	db "  WRINKLY", $ff
	db "  REFUGE", $ff

Name_RedWharf:
	db $20, $20, $20, $20, $52, $45, $44, $ff
	db "   WHARF", $ff

Name_SeabedShanty:
	db "  SEABED", $ff
	db "  SHANTY", $ff

Name_FordKnocks:
	db "   FORD", $ff
	db "  KNOCKS", $ff

Name_TotalRekoil:
	db "  TOTAL", $ff
	db "  REKOIL", $ff

Name_KocoChannel:
	db "   KOCO", $ff
	db "  CHANNEL", $ff

Name_LiftshaftLottery:
	db " LIFTSHAFT", $ff
	db "  LOTTERY", $ff

Name_BarbosBastion:
	db "  BARBOS", $ff
	db "  BASTION", $ff

Name_CoralQuarrel:
	db "   CORAL", $ff
	db "  QUARREL", $ff

Name_MinkyMischief:
	db "   MINKY", $ff
	db " MISCHIEF", $ff

Name_JettyJitters:
	db "   JETTY", $ff
	db "  JITTERS", $ff

Name_BlackIceBlitz:
	db " BLACK ICE", $ff
	db "   BLITZ", $ff

Name_RiverbankRiot:
	db " RIVERBANK", $ff
	db $20, $20, $20, $52

Data_02_6a17_Proto:
	db "IOT", $ff

Name_MillerInstinct:
	db "  MILLER", $ff
	db " INSTINCT", $ff

Name_BleakMagic:
	db "   BLEAK", $ff
	db "   MAGIC", $ff

Name_RocketeerRally:
	db " ROCKETEER", $ff
	db "   RALLY", $ff

Name_VertigoVerge_2:
	db "  VERTIGO", $ff
	db "   VERGE", $ff

Name_PolarPitfalls:
	db "   POLAR", $ff
	db " PI"

Data_02_6a73_Proto:
	db "TFALLS", $ff

Name_SurfaceTension:
	db "  SURFACE", $ff
	db "  TENSION", $ff

Name_TundraBlunda:
	db "  TUNDRA", $ff
	db "  BLUNDA", $ff

Name_RedwoodRampage:
	db "  REDWOOD", $ff
	db "  RAMPAGE", $ff

Name_ArichAttack:
	db "   ARICH", $ff
	db "  ATTACK", $ff

Name_JungleJeopardy:
	db "  JUNGLE", $ff
	db " JEOPARDY", $ff

Name_FootlooseFalls:
	db " FOOTLOOSE", $ff
	db "   FALLS", $ff

Name_DeepReefGrief:
	db " DEEP REEF", $ff
	db "   GRIEF", $ff

Name_KarbineKaos:
	db "  KARBINE", $ff
	db "   KAOS", $ff

Name_SimianShimmy:
	db "  SIMIAN", $ff
	db "  SHIMMY", $ff

Name_RockfaceChase:
	db " ROCKFACE", $ff
	db "   CHASE", $ff

Name_KrazyKaos:
	db "  KRAZY", $ff
	db "   KAOS", $ff

Name_TropicalTightropes:
	db " TROPICAL", $ff
	db "TIGHTROPES", $ff

Name_ClifftopCritters:
	db " CLIFFTOP", $ff
	db " CRITTERS", $ff

Name_RicketyRapids:
	db "  RICKETY", $ff
	db "  RAPIDS", $ff

Name_BazukaBombard:
	db "  BAZUKA", $ff
	db " BOMBARD", $ff

Name_UglyDucting:
	db "   UGLY", $ff
	db " DUCTING", $ff

Name_StalagmiteFrights:
	db "STALAGMITE", $ff
	db "  FRIGHTS", $ff

Name_KRoolDuel:
	db "  K ROOL", $ff
	db "   DUEL", $ff

Name_WhiplashDash:
	db " WHIPLASH", $ff
	db "   DASH", $ff

Name_KuchukaKarnage:
	db "  KUCHUKA", $ff
	db "  KARNAGE", $ff

Name_HauntedHollows:
	db "  HAUNTED", $ff
	db "  HOLLOWS", $ff

Name_RainforestRumble:
	db "RAINFOREST", $ff
	db "  RUMBLE", $ff

Name_BarrelBoulevard:
	db "  BARREL", $ff
	db " BOULEVARD", $ff

Name_GhoulishGrotto:
	db " GHOULISH", $ff
	db "  GROTTO", $ff

Name_KRoolsLastStand:
	db " K ROOLS", $ff
	db "LAST STAND", $ff

Name_CapeCodswallop:
	db "   CAPE", $ff
	db "CODSWALLOP", $ff

Name_PrimatePlains:
	db "  PRIMATE", $ff
	db "  PLAINS", $ff

Name_BlackforestPlateau:
	db "BLACKFOREST", $ff
	db "  PLATEAU", $ff

Name_GreatApeLakes:
	db " GREAT APE", $ff
	db "   LAKES", $ff

Name_TinCanValley:
	db "  TIN CAN", $ff
	db "  VALLEY", $ff

Name_TheLostWorld:
	db "  THE LOST", $ff
	db "   WORLD", $ff
ELIF _JPPROTO

MapNameTables_3:
	db $68, $a9, $68, $bb, $68, $cd, $68, $df, $68, $f1, $69, $03, $69, $15, $58, $2b
	db $58, $3c, $58, $15, $58, $4b, $58, $5e, $58, $04, $58, $70, $58, $7e, $58, $8f
	db $58, $ac, $58, $b9, $58, $ce, $58, $15, $58, $df, $58, $04, $58, $fa, $59, $0d
	db $59, $28, $59, $43, $59, $56, $59, $6b, $58, $04, $59, $80, $58, $15, $59, $95
	db $59, $a6, $59, $bf, $59, $d4, $59, $e9, $59, $fc, $58, $15, $58, $04, $5a, $09
	db $5a, $26, $5a, $3b, $5a, $54, $5a, $71, $5a, $8a, $5a, $a5, $5a, $ba, $58, $04
	db $58, $15, $5a, $cd, $5a, $e4, $5a, $fb, $5b, $12, $5b, $25, $5b, $3e, $5b, $5b
	db $58, $15, $58, $04, $5b, $6e, $5b, $7e, $5b, $91, $5b, $b0, $5b, $c7, $5b, $dc
	db $5b, $ef, $5c, $02, $5c, $15
ELIF _JP

MapNameTables_4:
	db $68, $dc, $68, $ee, $69, $00, $69, $12, $69, $24, $69, $36, $69, $48, $58, $2b
	db $58, $3c, $58, $15, $58, $4b, $58, $5e, $58, $04, $58, $70, $58, $7e, $58, $8f
	db $58, $ac, $58, $b9, $58, $ce, $58, $15, $58, $df, $58, $04, $58, $fa, $59, $0d
	db $59, $28, $59, $43, $59, $56, $59, $6b, $58, $04, $59, $80, $58, $15, $59, $95
	db $59, $a6, $59, $bf, $59, $d4, $59, $e9, $59, $fc, $58, $15, $58, $04, $5a, $09
	db $5a, $26, $5a, $3b, $5a, $54, $5a, $71, $5a, $8a, $5a, $a5, $5a, $ba, $58, $04
	db $58, $15, $5a, $cd, $5a, $e4, $5a, $fb, $5b, $12, $5b, $25, $5b, $3e, $5b, $5b
	db $58, $15, $58, $04, $5b, $6e, $5b, $7e, $5b, $91, $5b, $b0, $5b, $c7, $5b, $dc
	db $5b, $ef, $5c, $02, $5c, $15
ENDC

; Wrinkly scene: SAVE / LEAVE menu
WrinklyRefugeMain:
	xor a, a
	ldh [hShopNoSkip], a
IF _US || _REVA
	ld bc, WrinklyScript_Welcome
	jr Jump_02_6cf0

; same scene, speech after saving
WrinklyRefugeAfterSave:
	ld bc, WrinklyScript_Saved
ELIF _PROTO
	ld bc, WrinklyScript_Welcome_2
	jr Jump_02_6cf0

; same scene, speech after saving
WrinklyRefugeAfterSave:
	ld bc, Data_02_7b76_Proto
ELIF _JPPROTO
	ld bc, Data_02_7198_JPProto
	jr Jump_02_692e_jpproto

; same scene, speech after saving
WrinklyRefugeAfterSave:
	ld bc, Data_02_71a3_JPProto
ELIF _JP
	ld bc, Data_02_7209_JP
	jr Jump_02_692e_jpproto

; same scene, speech after saving
WrinklyRefugeAfterSave:
	ld bc, Data_02_7214_JP
ENDC
	ld a, $01
IF _ENGLISH

Jump_02_6cf0:
	ld [wDE81], a
ELIF _JPPROTO

Jump_02_692e_jpproto:
	ld [wDE81], a
	ld a, $32
	ld [wC5C8], a
	xor a, a

Jump_02_6cf0:
	ld [wC5C0_JPProto], a
ELIF _JP

Jump_02_692e_jpproto:
	ld [wDE81], a
	ld a, $32
	ld [wC5C8], a
	xor a, a

Jump_02_6cf0:
	ld [wC5C0_JP], a
ENDC
	ld hl, wShopScriptPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wInBonusStage], a
	ld [wShopDone], a
	ld [wShopDoAction], a
	inc a
	ld [wFlatFloorMode], a
	ld [wTextReady], a
	ld a, $b4
	ld [wTextTimer], a
	call ResetSceneScroll
	ld a, $07
	ldh [rWX], a
	ld a, $80
	ldh [rWY], a
	ld d, $04
	ld hl, $9a40
	call Func_00_397b
	ld de, $9000
IF _US
	ld hl, Data_02_6a73
ELIF _REVA
	ld hl, Data_02_6a75_RevA
ELIF _PROTO
	ld hl, Data_02_6a73_Proto
ELIF _JAPANESE
	ld hl, $6bf3
ENDC
	ld a, $1c
	call Func_00_3a55
	ld a, $1b
IF _US || _PROTO
	ld bc, $7e41
ELIF _REVA
	ld bc, $7e4a
ELIF _JPPROTO
	ld bc, Data_02_7e49_JPProto
ELIF _JP
	ld bc, Data_02_7e49_JP
ENDC
	ld hl, $9800
	call Func_00_3ab0
IF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, Data_02_6abb_JP
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $59bb
	call Func_00_3b9d_JP
ENDC
	ld a, $c2
	ld [wTextTileBase], a
IF _ENGLISH
	ld hl, $8c20
	call Func_00_3724
	ld hl, $8dc0
	call Func_00_3743
	ld hl, $8e60
	call Func_00_3754
ENDC
	call hFF80
	call BlankPalettes
	ld a, $1c
	call Func_00_39e7
	ld a, $98
	ldh [rWY], a
	xor a, a
	ld [wDEA1], a
	ld b, $00
IF _ENGLISH
	call SetHudHeight
	call Func_00_3697
ELIF _JAPANESE
	call SetHudHeight
	call Func_00_3697
	call Func_02_6a58_JPProto
ENDC
	ld a, [wDE81]
	and a, a
	jr z, .l6d80
	ld a, $28
	ld [wDF06], a
.l6d80:
	call ClearSceneObjects
	call Func_00_340f
	call Func_00_336d
	ld bc, $0052
	ld de, $0050
	ld a, $42
	call Func_00_249f
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC

WrinklyRefugeLoop:
	call Func_00_2231
	call Func_00_386b
	call SceneControlPlayer
	ld a, [wDEA2]
	and a, $cf
	ld [wDEA2], a
	call Func_00_39d6
	call PlayQueuedSfx
	call FarUpdatePlayerAndObjects
IF _ENGLISH
	call RunShopScript
ELIF _JAPANESE
	call Func_02_6c30_JPProto
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld a, [wTextTileBase]
	ld d, a
	ld hl, $99e0
	call Func_00_0500_JPProto
ENDC
	call Func_00_33c9
	call UpdateFadeIn
	ld hl, wDE9E
	inc [hl]
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l6dcf
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l6dcf:
	ld a, [wShopDone]
	and a, a
	jr z, WrinklyRefugeLoop
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
	call Func_00_3a31
IF !_JP
	call Func_00_39ba
ENDC
	ld hl, rLCDC
	res 1, [hl]
IF !_JP
	xor a, a
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ld a, [wShopDoAction]
	and a, a
	ret z
	call SaveGameScreen
	jp WrinklyRefugeAfterSave

ResetSceneScroll:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wTextScrollY], a
	ldh [hFFE9], a
	ld [wPlayerFreezeTimer], a
	ret
IF _JPPROTO

Func_02_6a58_JPProto:
	ld bc, Data_02_6a63_JPProto
	ld hl, $8ff0
	ld d, $01
	jp Func_00_3935

Data_02_6a63_JPProto:
	db $60, $00, $70, $20, $78, $30, $7c, $38, $7c, $38, $78, $30, $70, $20, $60, $00
ELIF _JP

Func_02_6a58_JPProto:
	ld bc, Data_02_6ab2_JP
	ld hl, $8ff0
	ld d, $01
	jp Func_00_3935

Data_02_6ab2_JP:
	db $60, $00, $70, $20, $78, $30, $7c, $38, $7c

Data_02_6abb_JP:
	db $38, $78, $30, $70, $20, $60, $00
ENDC

; runs the won or lost script after the card game
SheepyShopAfterCards:
	ld a, $01
	ld [wDE81], a
	ldh [hShopNoSkip], a
	ld hl, wShopScriptPtr
IF _US || _REVA
	ld bc, ShopScript_CardsLost
ELIF _PROTO
	ld bc, Data_02_7ab3_Proto
ELIF _JPPROTO
	ld bc, Data_02_7157_JPProto
ELIF _JP
	ld bc, Data_02_71c8_JP
ENDC
	ld a, [wCardGameWon]
	and a, a
	jr z, .l6e27
	ld a, $8a
	ld [wDE8C], a
IF _US || _REVA
	ld bc, ShopScript_CardsWon
ELIF _PROTO
	ld bc, Data_02_7aa1_Proto
ELIF _JPPROTO
	ld bc, Data_02_7145_JPProto
ELIF _JP
	ld bc, Data_02_71b6_JP
ENDC
.l6e27:
	ld [hl], b
	inc hl
	ld [hl], c
IF _US || _REVA
	jr Jump_02_6e87
ELIF _PROTO
	jp Jump_02_6e87
ELIF _JAPANESE
	jr Jump_02_6aee_jpproto
ENDC

; Bear shop; picks the script from the shop flags at $a316+world and the bonus coin count
SheepyShopMain:
	xor a, a
	ldh [hShopNoSkip], a
	ld hl, sBestCardTime
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, b
	and a, a
	jr nz, .l6e4c
	ld a, $0a
	ld [$0000], a
	ld a, $31
	ld [hl], a
	xor a, a
	ld [$0000], a
.l6e4c:
	xor a, a
	ld [wDE81], a
IF _US || _REVA
	ld bc, ShopScript_PlayAgain
ELIF _PROTO
	ld bc, Data_02_7ab7_Proto
ELIF _JPPROTO
	ld bc, Data_02_715b_JPProto
ELIF _JP
	ld bc, Data_02_71cc_JP
ENDC
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sShopFlags
	add hl, de
	ld a, $0a
	ld [$0000], a
	ld a, [hl]
	and a, $01
	jr nz, .l6e7d
IF _US || _REVA
	ld bc, ShopScript_NotEnoughBonusCoins
ELIF _PROTO
	ld bc, ShopScript_NotEnoughBonusCoins_2
ELIF _JPPROTO
	ld bc, Data_02_70f2_JPProto
ELIF _JP
	ld bc, Data_02_7163_JP
ENDC
	ld de, BonusCoinRequirements
	ldh a, [hFFAE]
	add a, e
	jr nc, .l6e72
	inc d
.l6e72:
	ld e, a
	ld a, [de]
	ld d, a
	ldh a, [hFFB4]
	cp a, d
	jr c, .l6e7d
IF _US || _REVA
	ld bc, ShopScript_OfferCards
ELIF _PROTO
	ld bc, Data_02_7a72_Proto
ELIF _JPPROTO
	ld bc, Data_02_7116_JPProto
ELIF _JP
	ld bc, Data_02_7187_JP
ENDC
.l6e7d:
	xor a, a
	ld [$0000], a
	ld hl, wShopScriptPtr
	ld [hl], b
	inc hl
	ld [hl], c
IF _JPPROTO

Jump_02_6aee_jpproto:
	ld a, $32
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JPProto], a
ELIF _JP

Jump_02_6aee_jpproto:
	ld a, $32
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JP], a
ENDC

Jump_02_6e87:
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ld [wScrollX], a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wInBonusStage], a
	ld [wShopDone], a
	ld [wShopDoAction], a
	inc a
	ld [wFlatFloorMode], a
	ld [wTextReady], a
	ld a, $b4
	ld [wTextTimer], a
	call ResetSceneScroll
	ld a, $07
	ldh [rWX], a
	ld a, $80
	ldh [rWY], a
	ld d, $04
	ld hl, $9a40
	call Func_00_397b
	ld de, $9000
	ld hl, $4a76
	ld a, $1c
	call Func_00_3a55
IF _US || _PROTO
	ld a, $1c
	ld bc, $7e33
ELIF _REVA
	ld a, $1c
	ld bc, $7e35
ELIF _JPPROTO
	ld a, $14
	ld bc, Data_02_7fff_RevA
ELIF _JP
	ld a, $14
	ld bc, Data_02_7bbd_JPProto
ENDC
	ld hl, $9800
	call Func_00_3ab0
IF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, Anim_02_4c11
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $54fb
	call Func_00_3b9d_JP
ENDC
	ld a, $b4
	ld [wTextTileBase], a
IF _ENGLISH
	ld hl, $8b40
	call Func_00_3724
	ld hl, $8ce0
	call Func_00_3743
	ld hl, $8d80
	call Func_00_3754
ENDC
	call hFF80
	call BlankPalettes
	ld a, $05
	call Func_00_39e7
	ld a, $98
	ldh [rWY], a
	xor a, a
	ld [wDEA1], a
	ld b, $00
IF _ENGLISH
	call SetHudHeight
	call Func_00_3697
ELIF _JAPANESE
	call SetHudHeight
	call Func_00_3697
	call Func_02_6a58_JPProto
ENDC
	ld a, [wDE81]
	and a, a
	jr z, .l6f11
	ld a, $28
	ld [wDF06], a
.l6f11:
	call ClearSceneObjects
	call Func_00_340f
	call Func_00_336d
	ld bc, $0074
	ld de, $003f
	ld a, $48
	call Func_00_249f
	call InitBearCoinCounter
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC

SheepyShopLoop:
	call Func_00_2231
	call Func_00_386b
	call SceneControlPlayer
	call UpdateBearCoinCounter
	ld a, [wDEA2]
	and a, $cf
	ld [wDEA2], a
	call Func_00_39d6
	call PlayQueuedSfx
	call FarUpdatePlayerAndObjects
IF _ENGLISH
	call RunShopScript
ELIF _JAPANESE
	call Func_02_6c30_JPProto
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld a, [wTextTileBase]
	ld d, a
	ld hl, $99e0
	call Func_00_0500_JPProto
ENDC
	call Func_00_33c9
	call UpdateFadeIn
	ld hl, wDE9E
	inc [hl]
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l6f66
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l6f66:
	ld a, [wShopDone]
	and a, a
	jr z, SheepyShopLoop
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
IF !_JP
	call Func_00_3a31
	call Func_00_39ba
ELIF _JP
	call Func_00_3a31
ENDC
	ld hl, rLCDC
	res 1, [hl]
	xor a, a
	ld [wMapAutoWalk], a
IF !_JP
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ld a, [wShopDoAction]
	and a, a
	ret z
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sShopFlags
	add hl, de
	ld a, $0a
	ld [$0000], a
	set 0, [hl]
	xor a, a
	ld [$0000], a
	call FarRunCardGame
	xor a, a
	ld [wShopDoAction], a
	jp SheepyShopAfterCards
IF _JAPANESE

Data_02_6c1e_JPProto:
	db $a0, $80, $20, $10, $30, $20, $40, $50, $60, $00, $70, $70
ENDC

; BCD per world
BonusCoinRequirements:
	db $08, $21, $32, $45, $60, $77
IF _JPPROTO

Func_02_6c30_JPProto:
	ld a, [wC5C0_JPProto]
	and a, a
	jr z, RunShopScript
	xor a, a
	ld [wClimbingOntoRope], a
ELIF _JP

Func_02_6c30_JPProto:
	ld a, [wC5C0_JP]
	and a, a
	jr z, RunShopScript
	xor a, a
	ld [wClimbingOntoRope], a
ENDC

; interpreter: opcode < $80 through ShopScriptOps; $80-$84 = menu choice
RunShopScript:
	ld hl, wShopScriptPtr
	ld b, [hl]
	inc hl
	ld c, [hl]
	ld a, [bc]
	inc bc
	bit 7, a
	jp nz, ShopHandleChoice
	and a, $7f
	add a, a
	ld hl, ShopScriptOps
	ld e, a
	ld d, $00
	add hl, de
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	jp hl

; 12 handlers
ShopScriptOps:
	dwbe ShopOp_TextRandom
	dwbe ShopOp_Text
	dwbe ShopOp_MenuText
	dwbe ShopOp_Hint
	dwbe ShopOp_End
	dwbe ShopOp_Teleport
	dwbe ShopOp_Skip3
	dwbe ShopOp_GivePrizes
	dwbe ShopOp_TextSeconds
	dwbe ShopOp_CheckRecord
	dwbe ShopOp_SkipIfNoTeleport
	dwbe ShopOp_TextCoinsNeeded

; 0b ptr: text with the required bonus coins inserted
ShopOp_TextCoinsNeeded:
	ld a, [wTextReady]
	and a, a
IF _ENGLISH
	jp z, ShopWaitText
ELIF _JAPANESE
	jp z, .l6c85_jpproto
ENDC
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wTextPtr
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call DrawShopText
IF _ENGLISH
	ld b, $90
	call Func_00_3655
	ld hl, $99ee
	ld b, $ce
	ld de, BonusCoinRequirements
ELIF _JPPROTO
	ret
.l6c85_jpproto:
	ld hl, wD280_JPProto
	ld de, Data_02_6c1e_JPProto
ELIF _JP
	ret
.l6c85_jpproto:
	ld hl, wD280_JP
	ld de, Data_02_6c1e_JPProto
ENDC
	ldh a, [hFFAE]
IF _JAPANESE
	add a, a
ENDC
	add a, e
	jr nc, .l700c
	inc d
.l700c:
	ld e, a
	ld a, [de]
IF _ENGLISH
	push af
	swap a
	and a, $0f
	add a, b
	ld [hl+], a
	pop af
	and a, $0f
	add a, b
	ld [hl+], a
	call Func_00_39d6
ELIF _JAPANESE
	call Func_02_6c9f_JPProto
	inc de
	ld a, [de]
	call Func_02_6c9f_JPProto
ENDC
	jp ShopWaitText
IF _JAPANESE

Func_02_6c9f_JPProto:
	push de
	ld de, Data_02_7fec_Proto
	add a, e
	ld e, a
	jr nc, .l6ca8_jpproto
	inc d
.l6ca8_jpproto:
	ld c, $10
.l6caa_jpproto:
	ld a, [de]
	inc de
	ld [hl+], a
	dec c
	jr nz, .l6caa_jpproto
	pop de
	ret
ENDC

; 0a: if the teleporter is out of order skips $0f bytes (the whole offer)
ShopOp_SkipIfNoTeleport:
	ld a, $0a
	ld [$0000], a
	ld a, [sA340]
	ld [wTemp], a
	xor a, a
	ld [$0000], a
	ld a, [wTemp]
	bit 6, a
	jp nz, ShopScriptAdvance1
	ld c, $0f
	jp AdvanceShopScript

; 09 ptr: if the time beats $a315 stores it, queues 5 prizes and shows the text; else skips 7 bytes
ShopOp_CheckRecord:
	ld a, [wTextReady]
	and a, a
	jp z, ShopWaitText
	ld hl, sBestCardTime
	ld a, $0a
	ld [$0000], a
	ld b, [hl]
	xor a, a
	ld [$0000], a
	ld a, [wDE93]
	cp a, b
	jp nc, .l7085
	ld c, a
	ld a, $0a
	ld [$0000], a
	ld [hl], c
	xor a, a
	ld [$0000], a
	ld a, $01
	ld [wDE81], a
	xor a, a
	ld [wScrollX], a
	ld hl, wScrollY
	ld a, $82
	ld e, $05
.l7072:
	ld [hl+], a
	dec e
	jp nz, .l7072
	xor a, a
	ld e, $06
.l707a:
	ld [hl+], a
	dec e
	jp nz, .l707a
IF _JPPROTO
	push de
	push hl
	ld de, Data_02_7082_JPProto
	ld hl, wTextPtr
	ld [hl], d
	inc hl
	ld [hl], e
	pop hl
	pop de
ELIF _JP
	push de
	push hl
	ld de, Data_02_70f3_JP
	ld hl, wTextPtr
	ld [hl], d
	inc hl
	ld [hl], e
	pop hl
	pop de
ENDC
	call DrawShopText
	jp ShopWaitText
.l7085:
	ld c, $07
	call AdvanceShopScript
	ld a, $01
	ld [wTextReady], a
	ld a, $b4
	ld [wTextTimer], a
	ret

; 08 ptr: text with the card game time inserted
ShopOp_TextSeconds:
	ld a, [wTextReady]
	and a, a
IF _ENGLISH
	jp z, ShopWaitText
ELIF _JAPANESE
	jp z, .l6d4b_jpproto
ENDC
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wTextPtr
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
IF _ENGLISH
	call DrawShopText
	ld b, $90
	call Func_00_3655
	ld hl, $9a06
	ld b, $ce
ELIF _JPPROTO
	jp DrawShopText
.l6d4b_jpproto:
	ld hl, wD240_JPProto
ELIF _JP
	jp DrawShopText
.l6d4b_jpproto:
	ld hl, wD240_JP
ENDC
	ld a, [wDE93]
	push af
IF _JAPANESE
	and a, $f0
	call Func_02_6c9f_JPProto
	pop af
ENDC
	swap a
IF _ENGLISH
	and a, $0f
	add a, b
	ld [hl+], a
	pop af
	and a, $0f
	add a, b
	ld [hl+], a
	call Func_00_39d6
ELIF _JAPANESE
	and a, $f0
	call Func_02_6c9f_JPProto
ENDC
	jp ShopWaitText

; 07: walks the matched cards at $de82 and spawns a prize object ($4a) for each
ShopOp_GivePrizes:
	ld a, [wDE81]
	and a, a
	ret z
	ldh a, [hFFAE]
	ld e, a
	ld d, $00
	ld hl, sShopFlags
	add hl, de
	ld a, $0a
	ld [$0000], a
	ld a, [hl]
	ld [wTemp], a
	xor a, a
	ld [$0000], a
	ld hl, wScrollY
	ld a, [wScrollX]
	ld c, a
	cp a, $0b
	jp z, ShopScriptAdvance1
	inc a
	ld [wScrollX], a
	ld b, $00
	add hl, bc
	bit 7, [hl]
	ret z
	ld a, [wGameBeaten]
	and a, a
	jr z, .l7106
	ld a, $04
	jr .l7122
.l7106:
	ld a, [hl]
	and a, $0f
	cp a, $03
	jr nz, .l7113
	ld hl, wTemp
	bit 1, [hl]
	ret nz
.l7113:
	cp a, $0a
	jr nz, .l711f
	ld hl, wTemp
	bit 6, [hl]
	ret nz
	jr .l7122
.l711f:
	cp a, $04
	ret nc
.l7122:
	ldh [hFFD7], a
	ld a, $4a
	ld bc, $0074
	ld de, $003f
IF !_PROTO
	jp Func_00_249f
ELIF _PROTO
	call Func_00_249f
	ret
ENDC

ShopScriptAdvance1:
	ld c, $01
	call AdvanceShopScript
	ld a, $01
	ld [wTextReady], a
	ld a, $b4
	ld [wTextTimer], a
	xor a, a
	ldh [hShopNoSkip], a
	ret

; 06: skips the next 3-byte op
ShopOp_Skip3:
	ld c, $04
	call AdvanceShopScript
	ld a, $01
	ld [wTextReady], a
	xor a, a
	ld [wTextTimer], a
	ret

; wShopScriptPtr += c
AdvanceShopScript:
	ld hl, wShopScriptPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld b, $00
	add hl, bc
	ld a, h
	ld c, l
	ld hl, wShopScriptPtr
	ld [hl+], a
	ld [hl], c
	ret

; 05 ptr: works only when Barbos's Bastion flag bit 6 ($a340) is set, else shows the out-of-order text
ShopOp_Teleport:
	ld a, [wTextReady]
	and a, a
	ret z
	xor a, a
	ld [wTextReady], a
	ld a, $0a
	ld [$0000], a
	ld a, [sA340]
	ld [wTemp], a
	xor a, a
	ld [$0000], a
	ld a, [wTemp]
	bit 6, a
	jr nz, .l7195
IF _ENGLISH
	ld hl, TextTeleportBroken
ELIF _JPPROTO
	ld hl, Data_02_70db_JPProto
ELIF _JP
	ld hl, Data_02_714c_JP
ENDC
	ld bc, wTextPtr
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call DrawShopText
	ld a, $01
	ld [wInBonusStage], a
	ret
.l7195:
	ldh a, [hFFAE]
	ldh [hFFAF], a
	ld a, $06
	ldh [hFFAE], a
	ld a, $01
	ld [wTeleporting], a

; 04: the Kong walks out (in the ending: sets $df9d instead)
ShopOp_End:
	ld a, [wGameBeaten]
	and a, a
	jr z, .l71ae
	ld a, $01
	ld [wScreenFlashes], a
	ret
.l71ae:
	ld a, $01
	ld [wInBonusStage], a
	ret

; 03 ptr: hint table[world*2 + toggle]
ShopOp_Hint:
	ld a, [wTextReady]
	and a, a
	jr z, ShopWaitText
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ldh a, [hFFAE]
	add a, a
	add a, a
	ld c, a
	ld a, [wHintToggle]
	cpl
	and a, $01
	ld [wHintToggle], a
	add a, a
	add a, c
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld bc, wTextPtr
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	jp DrawShopText

; 02 ptr: like Text but clears the timer and cursor; followed by a choice byte
ShopOp_MenuText:
	xor a, a
	ld [wTextTimer], a
	ld [wClockFrames], a

; 01 ptr
ShopOp_Text:
	ld a, [wTextReady]
	and a, a
	jr z, ShopWaitText
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld bc, wTextPtr
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call DrawShopText
	jr ShopWaitText

; 00 ptr: one of 4 text pointers, chosen by wFrameCounter & 3
ShopOp_TextRandom:
	ld a, [wTextReady]
	and a, a
	jr z, ShopWaitText
	ld a, [bc]
	ld h, a
	inc bc
	ld a, [bc]
	ld l, a
	ld a, [wDE9E]
	and a, $03
	add a, a
	ld c, a
	ld b, $00
	add hl, bc
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	ld bc, wTextPtr
	ld a, h
	ld [bc], a
	inc bc
	ld a, l
	ld [bc], a
	call DrawShopText
IF _ENGLISH

; timer or button press advances by 3; pressing Left leaves the shop
ShopWaitText:
	ld a, [wDE9E]
ELIF _JPPROTO

; timer or button press advances by 3; pressing Left leaves the shop
ShopWaitText:
	ld a, [wC5C0_JPProto]
	and a, a
	ret nz
	ld a, [wDE9E]
ELIF _JP

; timer or button press advances by 3; pressing Left leaves the shop
ShopWaitText:
	ld a, [wC5C0_JP]
	and a, a
	ret nz
	ld a, [wDE9E]
ENDC
	and a, $01
	ld c, a
	ld hl, wTextTimer
	ld a, [wInBonusStage]
	and a, a
	jr nz, .l724f
	ldh a, [hShopNoSkip]
	and a, a
	jr nz, .l7244
	ld a, [wClimbingOntoRope]
	bit 5, a
	jr z, .l7244
	ld a, $01
	ld [wInBonusStage], a
	ret
.l7244:
	bit 0, a
	jr z, .l724f
	ld a, [wAHeldFrames]
	cp a, $01
	jr z, .l7253
.l724f:
	ld a, [hl]
	sub a, c
	ld [hl], a
	ret nz
.l7253:
	ld a, $b4
	ld [hl], a
	ld hl, wShopScriptPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	inc hl
	inc hl
	ld a, h
	ld c, l
	ld hl, wShopScriptPtr
	ld [hl+], a
	ld [hl], c
	ld a, $01
	ld [wTextReady], a
	ld hl, wAHeldFrames
	inc [hl]
	ret

; Left/Right moves the cursor, A confirms
ShopHandleChoice:
	and a, $7f
	ld [wLevelWind], a
	xor a, a
	ld [wTextScrollY], a
	ld a, [wClimbingOntoRope]
	bit 0, a
	jr z, .l7287
	ld a, [wAHeldFrames]
	cp a, $01
IF !_PROTO
	jr z, .l72b0
ELIF _PROTO
	jp z, .l72b0
ENDC
.l7287:
	ld c, $01
	ld a, [wClimbingOntoRope]
	bit 4, a
IF _US || _REVA
	jr nz, .l7295
ELIF _PROTO
	jp nz, .l7295
ELIF _JAPANESE
	jr nz, .l6f31_jpproto
ENDC
	ld c, $00
	bit 5, a
	ret z
IF _ENGLISH
.l7295:
	ld a, [wTextTileBase]
	add a, $30
	ld b, a
ELIF _JAPANESE
.l6f31_jpproto:
	ld b, $ff
ENDC
	ld a, c
	ld [wClockFrames], a
	ld c, $00
	cp a, $01
IF !_PROTO
	jr nz, .l72a8
ELIF _PROTO
	jp nz, .l72a8
ENDC
	ld a, b
	ld b, c
	ld c, a
.l72a8:
	ld hl, $9a02
	ld [hl], b
	ld l, $0b
	ld [hl], c
	ret
.l72b0:
	ld a, [wClockFrames]
	and a, a
	jr nz, ShopChoiceDone
	ld a, [wLevelWind]
	cp a, $00
	jr z, .l7308
	cp a, $01
	jr z, .l72fb
	cp a, $02
	jr z, .l72de
	cp a, $03
	jr z, .l72d3
	ld a, $01
	ld [wShopDoAction], a
	ld [wShopDone], a
	jr ShopChoiceDone
.l72d3:
	ldh a, [hFFB3]
	cp a, $05
	jr c, ShopChoiceCannotAfford
	sub a, $05
	daa
	ldh [hFFB3], a
.l72de:
	ld bc, BonusCoinRequirements
	ldh a, [hFFAE]
	add a, c
	jr nc, .l72e7
	inc b
.l72e7:
	ld c, a
	ld a, [bc]
	ld b, a
	ldh a, [hFFB4]
	cp a, b
	jr c, ShopChoiceCannotAfford
	ld a, $01
	ld [wShopDoAction], a
	ld a, $01
	ld [wShopDone], a
	jr ShopChoiceDone
.l72fb:
	ldh a, [hFFB3]
	cp a, $05
	jr c, ShopChoiceCannotAfford
	sub a, $05
	daa
	ldh [hFFB3], a
	jr ShopChoiceDone
.l7308:
	ldh a, [hFFB3]
	cp a, $02
	jr c, ShopChoiceCannotAfford
	sub a, $02
	daa
	ldh [hFFB3], a
	jr ShopChoiceDone

; script += 5
ShopChoiceCannotAfford:
	ld hl, wShopScriptPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	jr Jump_02_7336

; script += 1 for YES, += 8 for NO
ShopChoiceDone:
	ld hl, wShopScriptPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [wClockFrames]
	and a, a
	jr z, Jump_02_7336
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl

Jump_02_7336:
	ld a, h
	ld c, l
	ld hl, wShopScriptPtr
	ld [hl+], a
	ld [hl], c
	ld a, $01
	ld [wTextReady], a
	ld a, $b4
	ld [wTextTimer], a
	ret

; first byte = line count (1-3), then $ff-terminated lines; leaves wTextPtr after the text
DrawShopText:
	xor a, a
	ld [wTextScrollY], a
IF _ENGLISH
	xor a, a
	ld [wTextReady], a
ELIF _JPPROTO
	ld [wTextReady], a
	inc a
	ld [wC5C0_JPProto], a
ELIF _JP
	ld [wTextReady], a
	inc a
	ld [wC5C0_JP], a
ENDC
	ld hl, wMapRowPointers
	ld d, $0c
IF _ENGLISH
	call Func_00_397b
	ld a, [wTextPtr]
	ld d, a
	ld a, [wDF7F]
	ld e, a
	ld a, [wTextTileBase]
	ld c, a
	ld a, [de]
	inc de
	cp a, $01
	jr z, .l7388
	cp a, $02
	jr z, .l7382
	ld hl, wMapRowPointers
	call ConvertText
	ld hl, wC620
	call ConvertText
	ld hl, wC640
	call ConvertText
	jr .l738e
.l7382:
	ld hl, wMapRowPointers
	call ConvertText
.l7388:
	ld hl, wC620
	call ConvertText
.l738e:
	ld a, d
	ld [wTextPtr], a
	ld a, e
	ld [wDF7F], a
	ld b, $90
	call Func_00_3655
	ld bc, wMapRowPointers
	ld hl, $99e0
	ld d, $06
	call Func_00_3935
	call Func_00_39d6
ELIF _JAPANESE
	call Func_00_397b
	ret
ENDC

Func_02_73a9:
	ret

; spawns object $15 and forces a redraw
InitBearCoinCounter:
	ld bc, hFFD7
	ld a, $00
	ld [bc], a
	ld bc, $000a
	ld de, $000a
	ld a, $15
	call Func_00_249f
	ld a, $ff
	ld [wDrawnBananas], a
	ret

; streams the two digit tiles of hBearCoins and draws them
UpdateBearCoinCounter:
	ld a, [wGfxPhase]
	and a, a
IF !_JP
	jr z, .l7411
ELIF _JP
	jr z, .l70c8_jp
ENDC
	ld hl, wDrawnBananas
	ld a, [hl]
	ld d, a
	ldh a, [hFFB3]
	cp a, d
IF !_JP
	jr z, .l7411
ELIF _JP
	jr z, .l70c8_jp
ENDC
	ld [hl], a
	push af
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
	ld hl, $474c
	add hl, bc
	ld bc, $8e80
	ld d, $1f
	ld e, $02
	call Func_00_3423
	pop bc
	and a, a
	jr nz, .l740b
	ld a, b
	swap a
	and a, $f0
	ld c, a
	ld b, $00
	sla c
	rl b
	ld hl, $474c
	add hl, bc
	ld bc, $8ea0
	ld d, $1f
	ld e, $02
	call Func_00_3423
	and a, a
IF !_JP
	jr z, .l7411
ELIF _JP
	jr z, .l70c8_jp
ENDC
.l740b:
	ld a, $ff
	ld [wDrawnBananas], a
	ret
IF _JP
.l70c8_jp:
	ld a, $06
	ld [wSpriteAttributes], a
ENDC
.l7411:
	ld e, $12
	ld d, $1f
	ld h, $e8
	ld l, $00
	ld bc, CoinCounterLayout
	ld a, $02
	jp Func_00_2192

; 2 x (dy,dx)
CoinCounterLayout:
	db $00, $fc, $00, $08
IF _US

; text, 3 line(s): "WHOA! YOUR POCKETS / ARE BULGING! WANT / TO PLAY CARDS?"
TextPlayCards:
	db $03, $57, $48, $4f, $41, $21, $20, $59, $4f, $55, $52, $20, $50, $4f, $43, $4b
	db "ETS", $ff
	db "ARE BULGING! WAN"
	db $54, $ff
	db "  TO PLAY CARDS?"
	db $ff

; text, 3 line(s): "KEEPING A TIGHT / GRIP ON THE WALLET / HUH? NO PROBLEM."
TextKeepingTightGrip:
	db $03, $20, $20, $4b, $45, $45, $50, $49, $4e, $47, $20, $41, $20, $54, $49, $47
	db "HT", $ff
	db " GRIP ON THE WAL"
	db "LET", $ff
	db "  HUH? NO PROBLE"
	db $4d, $2e, $ff

; text, 2 line(s): "OUCH! CLOSE, BUT NO / BANANA. BAD LUCK!"
TextCardsLost:
	db $02, $4f, $55, $43, $48, $21, $20, $43, $4c, $4f, $53, $45, $2c, $20, $42, $55
	db "T NO", $ff
	db " BANANA. BAD LUC"
	db $4b, $21, $ff

; text, 3 line(s): "5 COINS TO PLAY / AGAIN. HEY, I GOTTA / MAKE A LIVING TOO!"
TextPlayAgain:
	db $03, $20, $20, $35, $20, $43, $4f, $49, $4e, $53, $20, $54, $4f, $20, $50, $4c
	db "AY", $ff
	db "AGAIN. HEY, I GO"
	db "TTA", $ff
	db " MAKE A LIVING T"
	db "OO!", $ff

; text, 3 line(s): "GREAT GOING! LET'S / SEE WHAT I CAN / RUSTLE UP FOR YOU .."
TextCardsWon:
	db $03, $20, $47, $52, $45, $41, $54, $20, $47, $4f, $49, $4e, $47, $21, $20, $4c
	db "ET'S", $ff
	db "  SEE WHAT I CAN"
	db $ff, "RUSTLE UP FOR Y"
	db $4f, $55, $20, $2e, $2e, $ff

; text, 2 line(s): "AND IT ONLY TOOK / YOU    SECONDS!"
TextCardsTime:
	db $02, $20, $20, $41, $4e, $44, $20, $49, $54, $20, $4f, $4e, $4c, $59, $20, $54
	db "OOK", $ff
	db "  YOU    SECONDS"
	db $21, $ff

; text, 2 line(s): "I'VE NEVER SEEN IT / DONE THAT FAST!"
TextCardsRecord:
	db $02, $49, $27, $56, $45, $20, $4e, $45, $56, $45, $52, $20, $53, $45, $45, $4e
	db " IT", $ff
	db " DONE THAT FAST!"
	db $ff

; text, 3 line(s): "YOU'VE BEATEN THE / RECORD, ON THE TITLE / ENTER THIS: UUDLR"
TextCheatCode:
	db $03, $20, $59, $4f, $55, $27, $56, $45, $20, $42, $45, $41, $54, $45, $4e, $20
	db "THE", $ff
	db "RECORD, ON THE T"
	db "ITLE", $ff
	db "ENTER THIS: UUDL"
	db $52, $ff

; 12 pointers: 2 hints per world, alternating
HintTextPointers:
	db $75, $d2, $76, $07, $76, $3a, $76, $6f, $76, $a3, $76, $d2, $77, $03, $77, $33
	db $77, $64, $77, $99, $77, $ce, $77, $fc

; text, 3 line(s): "TOTAL REKOIL, / GO TO THE LEFT AND / JUMP INTO THE AIR."
HintTotalRekoil:
	db $03, $54, $4f, $54, $41, $4c, $20, $52, $45, $4b, $4f, $49, $4c, $2c, $ff
	db "GO TO THE LEFT A"
	db "ND", $ff
	db "JUMP INTO THE AI"
	db $52, $2e, $ff

; text, 3 line(s): "KOCO CHANNEL, / FIND SQUITTER AND / HEAD TO THE LEFT."
HintKocoChannel:
	db $03, $4b, $4f, $43, $4f, $20, $43, $48, $41, $4e, $4e, $45, $4c, $2c, $ff
	db "FIND SQUITTER AN"
	db $44, $ff
	db "HEAD TO THE LEFT"
	db $2e, $ff

; text, 3 line(s): "CORAL QUARREL, / BELOW THE LETTER O / IS THE WAY TO GO."
HintCoralQuarrel:
	db $03, $43, $4f, $52, $41, $4c, $20, $51, $55, $41, $52, $52, $45, $4c, $2c, $ff
	db "BELOW THE LETTER"
	db $20, $4f, $ff
	db "IS THE WAY TO GO"
	db $2e, $ff

; text, 3 line(s): "MILLER INSTINCT, / MOVE AWAY TO THE / RIGHT FROM KOIN."
HintMillerInstinct:
	db $03, $4d, $49, $4c, $4c, $45, $52, $20, $49, $4e, $53, $54, $49, $4e, $43, $54
	db ",", $ff, "MOVE AWAY TO T"
	db "HE", $ff
	db "RIGHT FROM KOIN."
	db $ff

; text, 3 line(s): "TUNDRA BLUNDA, / FROM THE START GO / TO THE LEFT."
HintTundraBlunda:
	db $03, $54, $55, $4e, $44, $52, $41, $20, $42, $4c, $55, $4e, $44, $41, $2c, $ff
	db "FROM THE START G"
	db $4f, $ff
	db "TO THE LEFT.", $ff

; text, 3 line(s): "SURFACE TENSION, / DROP DOWN BEFORE / YOU SPELL KO."
HintSurfaceTension:
	db $03, $53, $55, $52, $46, $41, $43, $45, $20, $54, $45, $4e, $53, $49, $4f, $4e
	db ",", $ff, "DROP DOWN BEFO"
	db "RE", $ff
	db "YOU SPELL KO.", $ff

; text, 3 line(s): "DEEP REEF GRIEF, / TAKE A RIGHT AT / THE LETTER O."
HintDeepReefGrief:
	db $03, $44, $45, $45, $50, $20, $52, $45, $45, $46, $20, $47, $52, $49, $45, $46
	db ",", $ff, "TAKE A RIGHT A"
	db $54, $ff
	db "THE LETTER O.", $ff

; text, 3 line(s): "KARBINE KAOS, / YOU WILL NEED HELP / WITH THIS ONE."
HintKarbineKaos:
	db $03, $4b, $41, $52, $42, $49, $4e, $45, $20, $4b, $41, $4f, $53, $2c, $ff
	db "YOU WILL NEED HE"
	db "LP", $ff
	db "WITH THIS ONE.", $ff

; text, 3 line(s): "RICKETY RAPIDS, / TAKE THE FALL / BEFORE YOU SEE STARS."
HintRicketyRapids:
	db $03, $52, $49, $43, $4b, $45, $54, $59, $20, $52, $41, $50, $49, $44, $53, $2c
	db $ff, "TAKE THE FALL", $ff, "B"
	db "EFORE YOU SEE ST"
	db "ARS.", $ff

; text, 3 line(s): "CLIFFTOP CRITTERS, / FIND THE G AND / HEAD TO THE LEFT"
HintClifftopCritters:
	db $03, $43, $4c, $49, $46, $46, $54, $4f, $50, $20, $43, $52, $49, $54, $54, $45
	db "RS,", $ff
	db "FIND THE G AND ", $ff
	db "HEAD TO THE LEFT"
	db $ff

; text, 3 line(s): "WHIPLASH DASH, / GO BEYOND WHAT / YOU FIRST SEE."
HintWhiplashDash:
	db $03, $57, $48, $49, $50, $4c, $41, $53, $48, $20, $44, $41, $53, $48, $2c, $ff
	db "GO BEYOND WHAT", $ff
	db "YOU FIRST SEE.", $ff

; text, 3 line(s): "HAUNTED HOLLOWS, / LOOK ABOVE / KRUSHA'S HEAD."
HintHauntedHollows:
	db $03, $48, $41, $55, $4e, $54, $45, $44, $20, $48, $4f, $4c, $4c, $4f, $57, $53
	db ",", $ff, "LOOK ABOVE", $ff, "KRU"
	db "SHA'S HEAD.", $ff

; 4 pointers (2 texts, each twice)
BearGreetingPointers:
	db $78, $30, $78, $6b, $78, $30, $78, $6b

; text, 3 line(s): "IF IT ISN'T MY BIG / BAD KONG PALS! / GREAT TO SEE YOU!"
TextBearGreeting1:
	db $03, $20, $49, $46, $20, $49, $54, $20, $49, $53, $4e, $27, $54, $20, $4d, $59
	db " BIG", $ff
	db "   BAD KONG PALS"
	db "!", $ff, "  GREAT TO SEE"
	db " YOU!", $ff

; text, 3 line(s): "YOU ARE QUITE / A WAY FROM HOME. / WHAT GIVES?"
TextBearGreeting2:
	db $03, $20, $20, $20, $59, $4f, $55, $20, $41, $52, $45, $20, $51, $55, $49, $54
	db $45, $ff
	db "  A WAY FROM HOM"
	db $45, $2e, $ff
	db "    WHAT GIVES?", $ff

; text, 3 line(s): "CAN I TEMPT YOU TO / SPEND 2 COINS ON / SOME USEFUL INFO?"
TextSellHint:
	db $03, $43, $41, $4e, $20, $49, $20, $54, $45, $4d, $50, $54, $20, $59, $4f, $55
	db " TO", $ff
	db " SPEND 2 COINS O"
	db $4e, $ff
	db "SOME USEFUL INFO"
	db $3f, $ff

; text, 3 line(s): "5 COINS WILL BUY / YOU A TEST DRIVE IN / MY NEW TELEPORT..."
TextSellTeleport:
	db $03, $20, $20, $35, $20, $43, $4f, $49, $4e, $53, $20, $57, $49, $4c, $4c, $20
	db "BUY", $ff
	db "YOU A TEST DRIVE"
	db " IN", $ff
	db " MY NEW TELEPORT"
	db $2e, $2e, $2e, $ff

; text, 3 line(s): "GREAT! HOP IN AND / WAVE YOUR HAIRY / ATOMS GOODBYE!"
TextTeleportGo:
	db $03, $20, $47, $52, $45, $41, $54, $21, $20, $48, $4f, $50, $20, $49, $4e, $20
	db "AND", $ff
	db "  WAVE YOUR HAIR"
	db $59, $ff
	db "  ATOMS GOODBYE!"
	db $ff

; text, 3 line(s): "SORRY KONGS. IT'S / STOPPED WORKING. / TRY AGAIN LATER."
TextTeleportBroken:
	db $03, $20, $53, $4f, $52, $52, $59, $20, $4b, $4f, $4e, $47, $53, $2e, $20, $49
	db "T'S", $ff
	db "  STOPPED WORKIN"
	db $47, $2e, $ff
	db "  TRY AGAIN LATE"
	db $52, $2e, $ff

; text, 2 line(s): "I NEED TO SEE XX OF / THOSE BONUS COINS!"
TextNeedBonusCoins:
	db $02, $49, $20, $4e, $45, $45, $44, $20, $54, $4f, $20, $53, $45, $45, $20, $58
	db "X OF", $ff
	db " THOSE BONUS COI"
	db "NS!", $ff

; text, 1 line(s): "aYES      NO"
TextMenuYesNo:
	db $01, $20, $20, $61, $59, $45, $53, $20, $20, $20, $20, $20, $20, $4e, $4f, $20
	db $ff

; 4 pointers (2 texts, each twice)
NoCreditPointers:
	db $79, $c7, $79, $ff, $79, $c7, $79, $ff

; text, 3 line(s): "SORRY CHIMPS, / YOUR CREDIT WON'T / STRETCH THAT FAR."
TextNoCredit1:
	db $03, $20, $20, $20, $53, $4f, $52, $52, $59, $20, $43, $48, $49, $4d, $50, $53
	db ",", $ff, " YOUR CREDIT W"
	db "ON'T", $ff
	db " STRETCH THAT FA"
	db $52, $2e, $ff

; text, 3 line(s): "UH-OH. LOOKS LIKE / YOU'VE BLOWN YOUR / BANK BALANCE."
TextNoCredit2:
	db $03, $20, $55, $48, $2d, $4f, $48, $2e, $20, $4c, $4f, $4f, $4b, $53, $20, $4c
	db "IKE", $ff
	db " YOU'VE BLOWN YO"
	db "UR", $ff
	db "   BANK BALANCE."
	db $ff

; text, 2 line(s): "POP IN AGAIN IF / YOU'RE PASSING BY..."
TextPopInAgain:
	db $02, $20, $20, $50, $4f, $50, $20, $49, $4e, $20, $41, $47, $41, $49, $4e, $20
	db "IF", $ff
	db "YOU'RE PASSING B"
	db $59, $2e, $2e, $2e, $ff

; shop script; first visits without the required bonus coins
ShopScript_NotEnoughBonusCoins:
	db $00, $78, $28, $01, $78, $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79
	db $bf, $0a, $01, $78, $d8, $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf
	db $0b, $79, $85, $04

; shop script; card game not played yet, enough bonus coins
ShopScript_OfferCards:
	db $01, $74, $25, $02, $79, $ae, $82, $03, $75, $ba, $06, $01, $74, $5c, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

; shop script
ShopScript_CardsWon:
	db $01, $74, $f9, $07, $08, $75, $34, $09, $75, $5a, $07, $01, $75, $7f, $01, $7a
	db $37, $04

; shop script; falls through into ShopScript_PlayAgain
ShopScript_CardsLost:
	db $01, $74, $96, $07

; shop script; card game already played: 5 bear coins
ShopScript_PlayAgain:
	db $01, $74, $be, $02, $79, $ae, $83, $03, $75, $ba, $06, $00, $79, $bf, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

; shop script; King K. Rool farewell
EndingScript:
	db $01, $7b, $02, $01, $7b, $3f, $07, $01, $7b, $3f, $04

; text, 3 line(s): "I DON'T BELIEVE IT, / YOU PESKY KONGS HAVE / BEATEN ME AGAIN..."
TextKRoolBeaten:
	db $03, $49, $20, $44, $4f, $4e, $27, $54, $20, $42, $45, $4c, $49, $45, $56, $45
	db " IT,", $ff
	db "YOU PESKY KONGS "
	db "HAVE", $ff
	db "BEATEN ME AGAIN."
	db $2e, $2e, $ff

; text, 3 line(s): "TAKE MY SIX WATCHES / AND SEE IF YOU CAN / BEAT THE TIME TRIAL."
TextKRoolWatches:
	db $03, $54, $41, $4b, $45, $20, $4d, $59, $20, $53, $49, $58, $20, $57, $41, $54
	db "CHES", $ff
	db "AND SEE IF YOU C"
	db "AN", $ff
	db "BEAT THE TIME TR"
	db "IAL.", $ff

; shop script; the last 4 bytes (05 7914 06) are never executed
WrinklyScript_Welcome:
	db $00, $7b, $9f, $02, $7b, $8b, $84, $05, $79, $14, $06

; shop script
WrinklyScript_Saved:
	db $01, $7c, $1a, $04

; text, 1 line(s): "aSAVE     LEAVE"
TextMenuSaveLeave:
	db $01, $20, $20, $61, $53, $41, $56, $45, $20, $20, $20, $20, $20, $4c, $45, $41
	db "VE ", $ff

; 4 pointers (2 texts, each twice)
WrinklyGreetingPointers:
	db $7b, $a7, $7b, $e0, $7b, $a7, $7b, $e0

; text, 3 line(s): "WHY, IF IT ISN'T / DONKEY - OR IS IT / FUNKY? NO, DIDDY!"
TextWrinklyGreeting1:
	db $03, $20, $57, $48, $59, $2c, $20, $49, $46, $20, $49, $54, $20, $49

Data_02_7bb5:
	db "SN'T", $ff
	db " DONKEY - OR IS "
	db "IT", $ff
	db " FUNKY? NO, DIDD"
	db $59, $21, $ff

; text, 3 line(s): "TEA'S READY - I'LL / SAVE YOUR GAME / WHILE YOU DRINK IT."
TextWrinklyGreeting2:
	db $03, $20, $54, $45, $41, $27, $53, $20, $52, $45, $41, $44, $59, $20, $2d, $20
	db "I'LL", $ff
	db "  SAVE YOUR GAME"
	db $ff, "WHILE YOU DRINK"
	db " IT.", $ff

; text, 2 line(s): "KEEP AN EYE OUT FOR / THOSE KREMLINS."
TextWrinklySaved:
	db $02, $4b, $45, $45, $50, $20, $41, $4e, $20, $45, $59, $45, $20, $4f, $55, $54
	db " FOR", $ff
	db "  THOSE KREMLINS"
	db $2e, $ff
ELIF _REVA

; text, 3 line(s): "WHOA! YOUR POCKETS / ARE BULGING! WANT / TO PLAY CARDS?"
TextPlayCards:
	db $03, $57, $48, $4f, $41, $21, $20, $59, $4f, $55, $52, $20, $50, $4f, $43, $4b
	db "ETS", $ff
	db "ARE BULGING! WAN"
	db $54, $ff
	db "  TO PLAY CARDS?"
	db $ff

; text, 3 line(s): "KEEPING A TIGHT / GRIP ON THE WALLET / HUH? NO PROBLEM."
TextKeepingTightGrip:
	db $03, $20, $20, $4b, $45, $45, $50, $49, $4e, $47, $20, $41, $20, $54, $49, $47
	db "HT", $ff
	db " GRIP ON THE WAL"
	db "LET", $ff
	db "  HUH? NO PROBLE"
	db $4d, $2e, $ff

; text, 2 line(s): "OUCH! CLOSE, BUT NO / BANANA. BAD LUCK!"
TextCardsLost:
	db $02, $4f, $55, $43, $48, $21, $20, $43, $4c, $4f, $53, $45, $2c, $20, $42, $55
	db "T NO", $ff
	db " BANANA. BAD LUC"
	db $4b, $21, $ff

; text, 3 line(s): "5 COINS TO PLAY / AGAIN. HEY, I GOTTA / MAKE A LIVING TOO!"
TextPlayAgain:
	db $03, $20, $20, $35, $20, $43, $4f, $49, $4e, $53, $20, $54, $4f, $20, $50, $4c
	db "AY", $ff
	db "AGAIN. HEY, I GO"
	db "TTA", $ff
	db " MAKE A LIVING T"
	db "OO!", $ff

; text, 3 line(s): "GREAT GOING! LET'S / SEE WHAT I CAN / RUSTLE UP FOR YOU .."
TextCardsWon:
	db $03, $20, $47, $52, $45, $41, $54, $20, $47, $4f, $49, $4e, $47, $21, $20, $4c
	db "ET'S", $ff
	db "  SEE WHAT I CAN"
	db $ff, "RUSTLE UP FOR Y"
	db $4f, $55, $20, $2e, $2e, $ff

; text, 2 line(s): "AND IT ONLY TOOK / YOU    SECONDS!"
TextCardsTime:
	db $02, $20, $20, $41, $4e, $44, $20, $49, $54, $20, $4f, $4e, $4c, $59, $20, $54
	db "OOK", $ff
	db "  YOU    SECONDS"
	db $21, $ff

; text, 2 line(s): "I'VE NEVER SEEN IT / DONE THAT FAST!"
TextCardsRecord:
	db $02, $49, $27, $56, $45, $20, $4e, $45, $56, $45, $52, $20, $53, $45, $45, $4e
	db " IT", $ff
	db " DONE THAT FAST!"
	db $ff

; text, 3 line(s): "YOU'VE BEATEN THE / RECORD, ON THE TITLE / ENTER THIS: UUDLR"
TextCheatCode:
	db $03, $20, $59, $4f, $55, $27, $56, $45, $20, $42, $45, $41, $54, $45, $4e, $20
	db "THE", $ff
	db "RECORD, ON THE T"
	db "ITLE", $ff
	db "ENTER THIS: UUDL"
	db $52, $ff

; 12 pointers: 2 hints per world, alternating
HintTextPointers:
	db $75, $d2, $76, $07, $76, $3a, $76, $6f, $76, $a3, $76, $d2, $77, $03, $77, $33
	db $77, $64, $77, $99, $77, $ce, $77, $fc

; text, 3 line(s): "TOTAL REKOIL, / GO TO THE LEFT AND / JUMP INTO THE AIR."
HintTotalRekoil:
	db $03, $54, $4f, $54, $41, $4c, $20, $52, $45, $4b, $4f, $49, $4c, $2c, $ff
	db "GO TO THE LEFT A"
	db "ND", $ff
	db "JUMP INTO THE AI"
	db $52, $2e, $ff

; text, 3 line(s): "KOCO CHANNEL, / FIND SQUITTER AND / HEAD TO THE LEFT."
HintKocoChannel:
	db $03, $4b, $4f, $43, $4f, $20, $43, $48, $41, $4e, $4e, $45, $4c, $2c, $ff
	db "FIND SQUITTER AN"
	db $44, $ff
	db "HEAD TO THE LEFT"
	db $2e, $ff

; text, 3 line(s): "CORAL QUARREL, / BELOW THE LETTER O / IS THE WAY TO GO."
HintCoralQuarrel:
	db $03, $43, $4f, $52, $41, $4c, $20, $51, $55, $41, $52, $52, $45, $4c, $2c, $ff
	db "BELOW THE LETTER"
	db $20, $4f, $ff
	db "IS THE WAY TO GO"
	db $2e, $ff

; text, 3 line(s): "MILLER INSTINCT, / MOVE AWAY TO THE / RIGHT FROM KOIN."
HintMillerInstinct:
	db $03, $4d, $49, $4c, $4c, $45, $52, $20, $49, $4e, $53, $54, $49, $4e, $43, $54
	db ",", $ff, "MOVE AWAY TO T"
	db "HE", $ff
	db "RIGHT FROM KOIN."
	db $ff

; text, 3 line(s): "TUNDRA BLUNDA, / FROM THE START GO / TO THE LEFT."
HintTundraBlunda:
	db $03, $54, $55, $4e, $44, $52, $41, $20, $42, $4c, $55, $4e, $44, $41, $2c, $ff
	db "FROM THE START G"
	db $4f, $ff
	db "TO THE LEFT.", $ff

; text, 3 line(s): "SURFACE TENSION, / DROP DOWN BEFORE / YOU SPELL KO."
HintSurfaceTension:
	db $03, $53, $55, $52, $46, $41, $43, $45, $20, $54, $45, $4e, $53, $49, $4f, $4e
	db ",", $ff, "DROP DOWN BEFO"
	db "RE", $ff
	db "YOU SPELL KO.", $ff

; text, 3 line(s): "DEEP REEF GRIEF, / TAKE A RIGHT AT / THE LETTER O."
HintDeepReefGrief:
	db $03, $44, $45, $45, $50, $20, $52, $45, $45, $46, $20, $47, $52, $49, $45, $46
	db ",", $ff, "TAKE A RIGHT A"
	db $54, $ff
	db "THE LETTER O.", $ff

; text, 3 line(s): "KARBINE KAOS, / YOU WILL NEED HELP / WITH THIS ONE."
HintKarbineKaos:
	db $03, $4b, $41, $52, $42, $49, $4e, $45, $20, $4b, $41, $4f, $53, $2c, $ff
	db "YOU WILL NEED HE"
	db "LP", $ff
	db "WITH THIS ONE.", $ff

; text, 3 line(s): "RICKETY RAPIDS, / TAKE THE FALL / BEFORE YOU SEE STARS."
HintRicketyRapids:
	db $03, $52, $49, $43, $4b, $45, $54, $59, $20, $52, $41, $50, $49, $44, $53, $2c
	db $ff, "TAKE THE FALL", $ff, "B"
	db "EFORE YOU SEE ST"
	db "ARS.", $ff

; text, 3 line(s): "CLIFFTOP CRITTERS, / FIND THE G AND / HEAD TO THE LEFT"
HintClifftopCritters:
	db $03, $43, $4c, $49, $46, $46, $54, $4f, $50, $20, $43, $52, $49, $54, $54, $45
	db "RS,", $ff
	db "FIND THE G AND ", $ff
	db "HEAD TO THE LEFT"
	db $ff

; text, 3 line(s): "WHIPLASH DASH, / GO BEYOND WHAT / YOU FIRST SEE."
HintWhiplashDash:
	db $03, $57, $48, $49, $50, $4c, $41, $53, $48, $20, $44, $41, $53, $48, $2c, $ff
	db "GO BEYOND WHAT", $ff
	db "YOU FIRST SEE.", $ff

; text, 3 line(s): "HAUNTED HOLLOWS, / LOOK ABOVE / KRUSHA'S HEAD."
HintHauntedHollows:
	db $03, $48, $41, $55, $4e, $54, $45, $44, $20, $48, $4f, $4c, $4c, $4f, $57, $53
	db ",", $ff, "LOOK ABOVE", $ff, "KRU"
	db "SHA'S HEAD.", $ff

; 4 pointers (2 texts, each twice)
BearGreetingPointers:
	db $78, $30, $78, $6b, $78, $30, $78, $6b

; text, 3 line(s): "IF IT ISN'T MY BIG / BAD KONG PALS! / GREAT TO SEE YOU!"
TextBearGreeting1:
	db $03, $20, $49, $46, $20, $49, $54, $20, $49, $53, $4e, $27, $54, $20, $4d, $59
	db " BIG", $ff
	db "   BAD KONG PALS"
	db "!", $ff, "  GREAT TO SEE"
	db " YOU!", $ff

; text, 3 line(s): "YOU ARE QUITE / A WAY FROM HOME. / WHAT GIVES?"
TextBearGreeting2:
	db $03, $20, $20, $20, $59, $4f, $55, $20, $41, $52, $45, $20, $51, $55, $49, $54
	db $45, $ff
	db "  A WAY FROM HOM"
	db $45, $2e, $ff
	db "    WHAT GIVES?", $ff

; text, 3 line(s): "CAN I TEMPT YOU TO / SPEND 2 COINS ON / SOME USEFUL INFO?"
TextSellHint:
	db $03, $43, $41, $4e, $20, $49, $20, $54, $45, $4d, $50, $54, $20, $59, $4f, $55
	db " TO", $ff
	db " SPEND 2 COINS O"
	db $4e, $ff
	db "SOME USEFUL INFO"
	db $3f, $ff

; text, 3 line(s): "5 COINS WILL BUY / YOU A TEST DRIVE IN / MY NEW TELEPORT..."
TextSellTeleport:
	db $03, $20, $20, $35, $20, $43, $4f, $49, $4e, $53, $20, $57, $49, $4c, $4c, $20
	db "BUY", $ff
	db "YOU A TEST DRIVE"
	db " IN", $ff
	db " MY NEW TELEPORT"
	db $2e, $2e, $2e, $ff

; text, 3 line(s): "GREAT! HOP IN AND / WAVE YOUR HAIRY / ATOMS GOODBYE!"
TextTeleportGo:
	db $03, $20, $47, $52, $45, $41, $54, $21, $20, $48, $4f, $50, $20, $49, $4e, $20
	db "AND", $ff
	db "  WAVE YOUR HAIR"
	db $59, $ff
	db "  ATOMS GOODBYE!"
	db $ff

; text, 3 line(s): "SORRY KONGS. IT'S / STOPPED WORKING. / TRY AGAIN LATER."
TextTeleportBroken:
	db $03, $20, $53, $4f, $52, $52, $59, $20, $4b, $4f, $4e, $47, $53, $2e, $20, $49
	db "T'S", $ff
	db "  STOPPED WORKIN"
	db $47, $2e, $ff
	db "  TRY AGAIN LATE"
	db $52, $2e, $ff

; text, 2 line(s): "I NEED TO SEE XX OF / THOSE BONUS COINS!"
TextNeedBonusCoins:
	db $02, $49, $20, $4e, $45, $45, $44, $20, $54, $4f, $20, $53, $45, $45, $20, $58
	db "X OF", $ff
	db " THOSE BONUS COI"
	db "NS!", $ff

; text, 1 line(s): "aYES      NO"
TextMenuYesNo:
	db $01, $20, $20, $61, $59, $45, $53, $20, $20, $20, $20, $20, $20, $4e, $4f, $20
	db $ff

; 4 pointers (2 texts, each twice)
NoCreditPointers:
	db $79, $c7, $79, $ff, $79, $c7, $79, $ff

; text, 3 line(s): "SORRY CHIMPS, / YOUR CREDIT WON'T / STRETCH THAT FAR."
TextNoCredit1:
	db $03, $20, $20, $20, $53, $4f, $52, $52, $59, $20, $43, $48, $49, $4d, $50, $53
	db ",", $ff, " YOUR CREDIT W"
	db "ON'T", $ff
	db " STRETCH THAT FA"
	db $52, $2e, $ff

; text, 3 line(s): "UH-OH. LOOKS LIKE / YOU'VE BLOWN YOUR / BANK BALANCE."
TextNoCredit2:
	db $03, $20, $55, $48, $2d, $4f, $48, $2e, $20, $4c, $4f, $4f, $4b, $53, $20, $4c
	db "IKE", $ff
	db " YOU'VE BLOWN YO"
	db "UR", $ff
	db "   BANK BALANCE."
	db $ff

; text, 2 line(s): "POP IN AGAIN IF / YOU'RE PASSING BY..."
TextPopInAgain:
	db $02, $20, $20, $50, $4f, $50, $20, $49, $4e, $20, $41, $47, $41, $49, $4e, $20
	db "IF", $ff
	db "YOU'RE PASSING B"
	db $59, $2e, $2e, $2e, $ff

; shop script; first visits without the required bonus coins
ShopScript_NotEnoughBonusCoins:
	db $00, $78, $28, $01, $78, $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79
	db $bf, $0a, $01, $78, $d8, $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf
	db $0b, $79, $85, $04

; shop script; card game not played yet, enough bonus coins
ShopScript_OfferCards:
	db $01, $74, $25, $02, $79, $ae, $82, $03, $75, $ba, $06, $01, $74, $5c, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

; shop script
ShopScript_CardsWon:
	db $01, $74, $f9, $07, $08, $75, $34, $09, $75, $5a, $07, $01, $75, $7f, $01, $7a
	db $37, $04

; shop script; falls through into ShopScript_PlayAgain
ShopScript_CardsLost:
	db $01, $74, $96, $07

; shop script; card game already played: 5 bear coins
ShopScript_PlayAgain:
	db $01, $74, $be, $02, $79, $ae, $83, $03, $75, $ba, $06, $00, $79, $bf, $01, $78
	db $a0, $02, $79, $ae, $80, $03, $75, $ba, $06, $00, $79, $bf, $0a, $01, $78, $d8
	db $02, $79, $ae, $81, $05, $79, $14, $06, $00, $79, $bf, $01, $7a, $37, $04

; shop script; King K. Rool farewell
EndingScript:
	db $01, $7b, $02, $01, $7b, $3f, $07, $01, $7b, $3f, $04

; text, 3 line(s): "I DON'T BELIEVE IT, / YOU PESKY KONGS HAVE / BEATEN ME AGAIN..."
TextKRoolBeaten:
	db $03, $49, $20, $44, $4f, $4e, $27, $54, $20, $42, $45, $4c, $49, $45, $56, $45
	db " IT,", $ff
	db "YOU PESKY KONGS "
	db "HAVE", $ff
	db "BEATEN ME AGAIN."
	db $2e, $2e, $ff

; text, 3 line(s): "TAKE MY SIX WATCHES / AND SEE IF YOU CAN / BEAT THE TIME TRIAL."
TextKRoolWatches:
	db $03, $54, $41, $4b, $45, $20, $4d, $59, $20, $53, $49, $58, $20, $57, $41, $54
	db "CHES", $ff
	db "AND SEE IF YOU C"
	db "AN", $ff
	db "BEAT THE TIME TR"
	db "IAL.", $ff

; shop script; the last 4 bytes (05 7914 06) are never executed
WrinklyScript_Welcome:
	db $00, $7b, $9f, $02, $7b, $8b, $84, $05, $79, $14, $06

; shop script
WrinklyScript_Saved:
	db $01, $7c, $1a, $04

; text, 1 line(s): "aSAVE     LEAVE"
TextMenuSaveLeave:
	db $01, $20, $20, $61, $53, $41, $56, $45, $20, $20, $20, $20, $20, $4c, $45, $41
	db "VE ", $ff

; 4 pointers (2 texts, each twice)
WrinklyGreetingPointers:
	db $7b, $a7, $7b, $e0, $7b, $a7, $7b, $e0

TextWrinklyGreeting1_2:
	db $03, $20, $57, $48, $59, $2c, $20, $49, $46, $20, $49, $54, $20, $49, $53, $4e
	db $27, $54, $ff
	db " DON"

Data_02_7bbe_RevA:
	db "KEY - OR IS IT", $ff
	db " FUNKY? NO, DIDD"
	db $59, $21, $ff

; text, 3 line(s): "TEA'S READY - I'LL / SAVE YOUR GAME / WHILE YOU DRINK IT."
TextWrinklyGreeting2:
	db $03, $20, $54, $45, $41, $27, $53, $20, $52, $45, $41, $44, $59, $20, $2d, $20
	db "I'LL", $ff
	db "  SAVE YOUR GAME"
	db $ff, "WHILE YOU DRINK"
	db " IT.", $ff

; text, 2 line(s): "KEEP AN EYE OUT FOR / THOSE KREMLINS."
TextWrinklySaved:
	db $02, $4b, $45, $45, $50, $20, $41, $4e, $20, $45, $59, $45, $20, $4f, $55, $54
	db " FOR", $ff
	db "  THOSE KREMLINS"
	db $2e, $ff
ELIF _PROTO

; text, 3 line(s): "WHOA! YOUR POCKETS / ARE BULGING! WANT / TO PLAY CARDS?"
TextPlayCards:
	db $03, $57, $48, $4f, $41, $21, $20, $59, $4f, $55, $52, $20, $50, $4f, $43, $4b
	db "ETS", $ff
	db "ARE BULGING! WAN"
	db $54, $ff
	db "  TO PLAY CARDS?"
	db $ff

; text, 3 line(s): "KEEPING A TIGHT / GRIP ON THE WALLET / HUH? NO PROBLEM."
TextKeepingTightGrip:
	db $03, $20, $20, $4b, $45, $45, $50, $49, $4e, $47, $20, $41, $20, $54, $49, $47
	db "HT", $ff
	db " GRIP ON THE WAL"
	db "LET", $ff
	db "  HUH? NO PROBLE"
	db $4d, $2e, $ff

; text, 2 line(s): "OUCH! CLOSE, BUT NO / BANANA. BAD LUCK!"
TextCardsLost:
	db $02, $4f, $55, $43, $48, $21, $20, $43, $4c, $4f, $53, $45, $2c, $20, $42, $55
	db "T NO", $ff
	db " BANANA. BAD LUC"
	db $4b, $21, $ff

; text, 3 line(s): "5 COINS TO PLAY / AGAIN. HEY, I GOTTA / MAKE A LIVING TOO!"
TextPlayAgain:
	db $03, $20, $20, $35, $20, $43, $4f, $49, $4e, $53, $20, $54, $4f, $20, $50, $4c
	db "AY", $ff
	db "AGAIN. HEY, I GO"
	db "TTA", $ff
	db " MAKE A LIVING T"
	db "OO!", $ff

; text, 3 line(s): "GREAT GOING! LET'S / SEE WHAT I CAN / RUSTLE UP FOR YOU .."
TextCardsWon:
	db $03, $20, $47, $52, $45, $41, $54, $20, $47, $4f, $49, $4e, $47, $21, $20, $4c
	db "ET'S", $ff
	db "  SEE WHAT I CAN"
	db $ff, "RUSTLE UP FOR Y"
	db $4f, $55, $20, $2e, $2e, $ff

; text, 2 line(s): "AND IT ONLY TOOK / YOU    SECONDS!"
TextCardsTime:
	db $02, $20, $20, $41, $4e, $44, $20, $49, $54, $20, $4f, $4e, $4c, $59, $20, $54
	db "OOK", $ff
	db "  YOU XX SECONDS"
	db $21, $ff

; text, 2 line(s): "I'VE NEVER SEEN IT / DONE THAT FAST!"
TextCardsRecord:
	db $02, $49, $27, $56, $45, $20, $4e, $45, $56, $45, $52, $20, $53, $45, $45, $4e
	db " IT", $ff
	db " DONE THAT FAST!"
	db $ff

; text, 3 line(s): "YOU'VE BEATEN THE / RECORD, ON THE TITLE / ENTER THIS: UUDLR"
TextCheatCode:
	db $03, $20, $59, $4f, $55, $27, $56, $45, $20, $42, $45, $41, $54, $45, $4e, $20
	db "THE", $ff
	db "RECORD, ON THE T"
	db "ITLE", $ff
	db "ENTER THIS: UUDL"
	db $52, $ff

HintTextPointers_2:
	db $75, $c1, $75, $f6, $76, $29, $76, $5e, $76, $92, $76, $c1, $76, $f2, $77, $22
	db $77, $53, $77, $88, $77, $bd, $77, $eb

; text, 3 line(s): "TOTAL REKOIL, / GO TO THE LEFT AND / JUMP INTO THE AIR."
HintTotalRekoil:
	db $03, $54, $4f, $54, $41, $4c, $20, $52, $45, $4b, $4f, $49, $4c, $2c, $ff
	db "GO TO THE LEFT A"
	db "ND", $ff
	db "JUMP INTO THE AI"
	db $52, $2e, $ff

; text, 3 line(s): "KOCO CHANNEL, / FIND SQUITTER AND / HEAD TO THE LEFT."
HintKocoChannel:
	db $03, $4b, $4f, $43, $4f, $20, $43, $48, $41, $4e, $4e, $45, $4c, $2c, $ff
	db "FIND SQUITTER AN"
	db $44, $ff
	db "HEAD TO THE LEFT"
	db $2e, $ff

; text, 3 line(s): "CORAL QUARREL, / BELOW THE LETTER O / IS THE WAY TO GO."
HintCoralQuarrel:
	db $03, $43, $4f, $52, $41, $4c, $20, $51, $55, $41, $52, $52, $45, $4c, $2c, $ff
	db "BELOW THE LETTER"
	db $20, $4f, $ff
	db "IS THE WAY TO GO"
	db $2e, $ff

; text, 3 line(s): "MILLER INSTINCT, / MOVE AWAY TO THE / RIGHT FROM KOIN."
HintMillerInstinct:
	db $03, $4d, $49, $4c, $4c, $45, $52, $20, $49, $4e, $53, $54, $49, $4e, $43, $54
	db ",", $ff, "MOVE AWAY TO T"
	db "HE", $ff
	db "RIGHT FROM KOIN."
	db $ff

; text, 3 line(s): "TUNDRA BLUNDA, / FROM THE START GO / TO THE LEFT."
HintTundraBlunda:
	db $03, $54, $55, $4e, $44, $52, $41, $20, $42, $4c, $55, $4e, $44, $41, $2c, $ff
	db "FROM THE START G"
	db $4f, $ff
	db "TO THE LEFT.", $ff

; text, 3 line(s): "SURFACE TENSION, / DROP DOWN BEFORE / YOU SPELL KO."
HintSurfaceTension:
	db $03, $53, $55, $52, $46, $41, $43, $45, $20, $54, $45, $4e, $53, $49, $4f, $4e
	db ",", $ff, "DROP DOWN BEFO"
	db "RE", $ff
	db "YOU SPELL KO.", $ff

; text, 3 line(s): "DEEP REEF GRIEF, / TAKE A RIGHT AT / THE LETTER O."
HintDeepReefGrief:
	db $03, $44, $45, $45, $50, $20, $52, $45, $45, $46, $20, $47, $52, $49, $45, $46
	db ",", $ff, "TAKE A RIGHT A"
	db $54, $ff
	db "THE LETTER O.", $ff

; text, 3 line(s): "KARBINE KAOS, / YOU WILL NEED HELP / WITH THIS ONE."
HintKarbineKaos:
	db $03, $4b, $41, $52, $42, $49, $4e, $45, $20, $4b, $41, $4f, $53, $2c, $ff
	db "YOU WILL NEED HE"
	db "LP", $ff
	db "WITH THIS ONE.", $ff

; text, 3 line(s): "RICKETY RAPIDS, / TAKE THE FALL / BEFORE YOU SEE STARS."
HintRicketyRapids:
	db $03, $52, $49, $43, $4b, $45, $54, $59, $20, $52, $41, $50, $49, $44, $53, $2c
	db $ff, "TAKE THE FALL", $ff, "B"
	db "EFORE YOU SEE ST"
	db "ARS.", $ff

; text, 3 line(s): "CLIFFTOP CRITTERS, / FIND THE G AND / HEAD TO THE LEFT"
HintClifftopCritters:
	db $03, $43, $4c, $49, $46, $46, $54, $4f, $50, $20, $43, $52, $49, $54, $54, $45
	db "RS,", $ff
	db "FIND THE G AND ", $ff
	db "HEAD TO THE LEFT"
	db $ff

; text, 3 line(s): "WHIPLASH DASH, / GO BEYOND WHAT / YOU FIRST SEE."
HintWhiplashDash:
	db $03, $57, $48, $49, $50, $4c, $41, $53, $48, $20, $44, $41, $53, $48, $2c, $ff
	db "GO BEYOND WHAT", $ff
	db "YOU FIRST SEE.", $ff

; text, 3 line(s): "HAUNTED HOLLOWS, / LOOK ABOVE / KRUSHA'S HEAD."
HintHauntedHollows:
	db $03, $48, $41, $55, $4e, $54, $45, $44, $20, $48, $4f, $4c, $4c, $4f, $57, $53
	db ",", $ff, "LOOK ABOVE", $ff, "KRU"
	db "SHA'S HEAD.", $ff

BearGreetingPointers_2:
	db $78, $1f, $78, $5a, $78, $1f, $78, $5a

; text, 3 line(s): "IF IT ISN'T MY BIG / BAD KONG PALS! / GREAT TO SEE YOU!"
TextBearGreeting1:
	db $03, $20, $49, $46, $20, $49, $54, $20, $49, $53, $4e, $27, $54, $20, $4d, $59
	db " BIG", $ff
	db "   BAD KONG PALS"
	db "!", $ff, "  GREAT TO SEE"
	db " YOU!", $ff

; text, 3 line(s): "YOU ARE QUITE / A WAY FROM HOME. / WHAT GIVES?"
TextBearGreeting2:
	db $03, $20, $20, $20, $59, $4f, $55, $20, $41, $52, $45, $20, $51, $55, $49, $54
	db $45, $ff
	db "  A WAY FROM HOM"
	db $45, $2e, $ff
	db "    WHAT GIVES?", $ff

; text, 3 line(s): "CAN I TEMPT YOU TO / SPEND 2 COINS ON / SOME USEFUL INFO?"
TextSellHint:
	db $03, $43, $41, $4e, $20, $49, $20, $54, $45, $4d, $50, $54, $20, $59, $4f, $55
	db " TO", $ff
	db " SPEND 2 COINS O"
	db $4e, $ff
	db "SOME USEFUL INFO"
	db $3f, $ff

; text, 3 line(s): "5 COINS WILL BUY / YOU A TEST DRIVE IN / MY NEW TELEPORT..."
TextSellTeleport:
	db $03, $20, $20, $35, $20, $43, $4f, $49, $4e, $53, $20, $57, $49, $4c, $4c, $20
	db "BUY", $ff
	db "YOU A TEST DRIVE"
	db " IN", $ff
	db " MY NEW TELEPORT"
	db $2e, $2e, $2e, $ff

; text, 3 line(s): "GREAT! HOP IN AND / WAVE YOUR HAIRY / ATOMS GOODBYE!"
TextTeleportGo:
	db $03, $20, $47, $52, $45, $41, $54, $21, $20, $48, $4f, $50, $20, $49, $4e, $20
	db "AND", $ff
	db "  WAVE YOUR HAIR"
	db $59, $ff
	db "  ATOMS GOODBYE!"
	db $ff

; text, 3 line(s): "SORRY KONGS. IT'S / STOPPED WORKING. / TRY AGAIN LATER."
TextTeleportBroken:
	db $03, $20, $53, $4f, $52, $52, $59, $20, $4b, $4f, $4e, $47, $53, $2e, $20, $49
	db "T'S", $ff
	db "  STOPPED WORKIN"
	db $47, $2e, $ff
	db "  TRY AGAIN LATE"
	db $52, $2e, $ff

; text, 2 line(s): "I NEED TO SEE XX OF / THOSE BONUS COINS!"
TextNeedBonusCoins:
	db $02, $49, $20, $4e, $45, $45, $44, $20, $54, $4f, $20, $53, $45, $45, $20, $58
	db "X OF", $ff
	db " THOSE BONUS COI"
	db "NS!", $ff

; text, 1 line(s): "aYES      NO"
TextMenuYesNo:
	db $01, $20, $20, $61, $59, $45, $53, $20, $20, $20, $20, $20, $20, $4e, $4f, $20
	db $ff

NoCreditPointers_2:
	db $79, $b6, $79, $ee, $79, $b6, $79, $ee

; text, 3 line(s): "SORRY CHIMPS, / YOUR CREDIT WON'T / STRETCH THAT FAR."
TextNoCredit1:
	db $03, $20, $20, $20, $53, $4f, $52, $52, $59, $20, $43, $48, $49, $4d, $50, $53
	db ",", $ff, " YOUR CREDIT W"
	db "ON'T", $ff
	db " STRETCH THAT FA"
	db $52, $2e, $ff

; text, 3 line(s): "UH-OH. LOOKS LIKE / YOU'VE BLOWN YOUR / BANK BALANCE."
TextNoCredit2:
	db $03, $20, $55, $48, $2d, $4f, $48, $2e, $20, $4c, $4f, $4f, $4b, $53, $20, $4c
	db "IKE", $ff
	db " YOU'VE BLOWN YO"
	db "UR", $ff
	db "   BANK BALANCE."
	db $ff

; text, 2 line(s): "POP IN AGAIN IF / YOU'RE PASSING BY..."
TextPopInAgain:
	db $02, $20, $20, $50, $4f, $50, $20, $49, $4e, $20, $41, $47, $41, $49, $4e, $20
	db "IF", $ff
	db "YOU'RE PASSING B"
	db $59, $2e, $2e, $2e, $ff

ShopScript_NotEnoughBonusCoins_2:
	db $00, $78, $17, $01, $78, $8f, $02, $79, $9d, $80, $03, $75, $a9, $06, $00, $79
	db $ae, $0a, $01, $78, $c7, $02, $79, $9d, $81, $05, $79, $03, $06, $00, $79, $ae
	db $0b, $79, $74, $04

Data_02_7a72_Proto:
	db $01, $74, $14, $02, $79, $9d, $82, $03, $75, $a9, $06, $01, $74, $4b, $01, $78
	db $8f, $02, $79, $9d, $80, $03, $75, $a9, $06, $00, $79, $ae, $0a, $01, $78, $c7
	db $02, $79, $9d, $81, $05, $79, $03, $06, $00, $79, $ae, $01, $7a, $26, $04

Data_02_7aa1_Proto:
	db $01, $74, $e8, $07, $08, $75, $23, $09, $75, $49, $07, $01, $75, $6e, $01, $7a
	db $26, $04

Data_02_7ab3_Proto:
	db $01, $74, $85, $07

Data_02_7ab7_Proto:
	db $01, $74, $ad, $02, $79, $9d, $83, $03, $75, $a9, $06, $00, $79, $ae, $01, $78
	db $8f, $02, $79, $9d, $80, $03, $75, $a9, $06, $00, $79, $ae, $0a, $01, $78, $c7
	db $02, $79, $9d, $81, $05, $79, $03, $06, $00, $79, $ae, $01, $7a, $26, $04

Data_02_7ae6_Proto:
	db $01, $7a, $f1, $01, $7b, $2e, $07, $01, $7b, $2e, $04

; text, 3 line(s): "I DON'T BELIEVE IT, / YOU PESKY KONGS HAVE / BEATEN ME AGAIN..."
TextKRoolBeaten:
	db $03, $49, $20, $44, $4f, $4e, $27, $54, $20, $42, $45, $4c, $49, $45, $56, $45
	db " IT,", $ff
	db "YOU PESKY KONGS "
	db "HAVE", $ff
	db "BEATEN ME AGAIN."
	db $2e, $2e, $ff

; text, 3 line(s): "TAKE MY SIX WATCHES / AND SEE IF YOU CAN / BEAT THE TIME TRIAL."
TextKRoolWatches:
	db $03, $54, $41, $4b, $45, $20, $4d, $59, $20, $53, $49, $58, $20, $57, $41, $54
	db "CHES", $ff
	db "AND SEE IF YOU C"
	db "AN", $ff
	db "BEAT THE TIME TR"
	db "IAL.", $ff

WrinklyScript_Welcome_2:
	db $00, $7b, $8e, $02, $7b, $7a, $84, $05, $79, $03, $06

Data_02_7b76_Proto:
	db $01, $7c, $09, $04

; text, 1 line(s): "aSAVE     LEAVE"
TextMenuSaveLeave:
	db $01, $20, $20, $61, $53, $41, $56, $45, $20, $20, $20, $20, $20, $4c, $45, $41
	db "VE ", $ff

WrinklyGreetingPointers_2:
	db $7b, $96, $7b, $cf, $7b, $96, $7b, $cf

TextWrinklyGreeting1_2:
	db $03, $20, $57, $48, $59, $2c, $20, $49, $46, $20, $49, $54, $20, $49, $53, $4e
	db $27, $54, $ff
	db " DONKEY - OR"

Data_02_7bb5_Proto:
	db " IS IT", $ff
	db " FUNKY? NO, DIDD"
	db $59, $21, $ff

; text, 3 line(s): "TEA'S READY - I'LL / SAVE YOUR GAME / WHILE YOU DRINK IT."
TextWrinklyGreeting2:
	db $03, $20, $54, $45, $41, $27, $53, $20, $52, $45, $41, $44, $59, $20, $2d, $20
	db "I'LL", $ff
	db "  SAVE YOUR GAME"
	db $ff, "WHILE YOU DRINK"
	db " IT.", $ff

; text, 2 line(s): "KEEP AN EYE OUT FOR / THOSE KREMLINS."
TextWrinklySaved:
	db $02, $4b, $45, $45, $50, $20, $41, $4e, $20, $45, $59, $45, $20, $4f, $55, $54
	db " FOR", $ff
	db "  THOSE KREMLINS"
	db $2e, $ff
ELIF _JPPROTO

Data_02_7070_JPProto:
	db $03, $5c, $26, $03, $5c, $5f, $03, $5c, $96, $03, $5c, $be, $03, $5d, $05, $02
	db $5d, $4e

Data_02_7082_JPProto:
	db $02, $5d, $72, $03, $5d, $9e, $70, $a0, $70, $a3, $70, $a6, $70, $a9, $70, $ac
	db $70, $af, $70, $b2, $70, $b5, $70, $b8, $70, $bb, $70, $be, $70, $c1, $03, $5d
	db $dd, $03, $5e, $0c, $03, $5e, $3d, $03, $5e, $5e, $03, $5e, $95, $03, $5e, $bc
	db $03, $5e, $eb, $03, $5f, $16, $03, $5f, $4f, $03, $5f, $7e, $03, $5f, $b1, $03
	db $5f, $ee, $70, $cc, $70, $cf, $70, $cc, $70, $cf, $03, $60, $29, $03, $60, $5b
	db $03, $60, $96, $03, $60, $e3, $03, $61, $1b

Data_02_70db_JPProto:
	db $03, $61, $55, $02, $61, $98, $01, $61, $be, $70, $ec, $70, $ec, $70, $ec, $70
	db $ec, $03, $61, $d9, $02, $62, $0f

Data_02_70f2_JPProto:
	db $00, $70, $c4, $01, $70, $d2, $02, $70, $e1, $80, $03, $70, $88, $06, $00, $70
	db $e4, $0a, $01, $70, $d5, $02, $70, $e1, $81, $05, $70, $d8, $06, $00, $70, $e4
	db $0b, $70, $de, $04

Data_02_7116_JPProto:
	db $01, $70, $70, $02, $70, $e1, $82, $03, $70, $88, $06, $01, $70, $73, $01, $70
	db $d2, $02, $70, $e1, $80, $03, $70, $88, $06, $00, $70, $e4, $0a, $01, $70, $d5
	db $02, $70, $e1, $81, $05, $70, $d8, $06, $00, $70, $e4, $01, $70, $ef, $04

Data_02_7145_JPProto:
	db $01, $70, $7c, $07, $08, $70, $7f, $09, $70, $82, $07, $01, $70, $85, $01, $70
	db $ef, $04

Data_02_7157_JPProto:
	db $01, $70, $76, $07

Data_02_715b_JPProto:
	db $01, $70, $79, $02, $70, $e1, $83, $03, $70, $88, $06, $00, $70, $e4, $01, $70
	db $d2, $02, $70, $e1, $80, $03, $70, $88, $06, $00, $70, $e4, $0a, $01, $70, $d5
	db $02, $70, $e1, $81, $05, $70, $d8, $06, $00, $70, $e4, $01, $70, $ef, $04

Data_02_718a_JPProto:
	db $01, $71, $92, $07, $01, $71, $95, $04, $03, $62, $3b, $03, $62, $76

Data_02_7198_JPProto:
	db $00, $71, $aa, $02, $71, $a7, $84, $05

Data_02_71a0_JPProto:
	db $70, $d8, $06

Data_02_71a3_JPProto:
	db $01, $71, $b8, $04, $01, $62, $b0, $71, $b2, $71, $b5, $71, $b2, $71, $b5, $03
	db $62, $cc, $03, $62, $cc, $02, $63, $0f
ELIF _JP

Data_02_7070_JPProto:
	db $03, $5c, $26, $03, $5c, $5f, $03, $5c, $96, $03, $5c, $be, $03, $5d, $05, $02
	db $5d, $4e

Data_02_70f3_JP:
	db $02, $5d, $72, $03, $5d, $9e, $71, $11, $71, $14, $71, $17, $71, $1a, $71, $1d
	db $71, $20, $71, $23, $71, $26, $71, $29, $71, $2c, $71, $2f, $71, $32, $03, $5d
	db $dd, $03, $5e, $0c, $03, $5e, $3d, $03, $5e, $5e, $03, $5e, $95, $03, $5e, $bc
	db $03, $5e, $e9, $03, $5f, $14, $03, $5f, $49, $03, $5f, $78, $03, $5f, $ab, $03
	db $5f, $da, $71, $3d, $71, $40, $71, $3d, $71, $40, $03, $60, $15, $03, $60, $47
	db $03, $60, $82, $03, $60, $cf, $03, $61, $03

Data_02_714c_JP:
	db $03, $61, $3d, $02, $61, $80, $01, $61, $a6, $71, $5d, $71, $5d, $71, $5d, $71
	db $5d, $03, $61, $c1, $02, $61, $f7

Data_02_7163_JP:
	db $00, $71, $35, $01, $71, $43, $02, $71, $52, $80, $03, $70, $f9, $06, $00, $71
	db $55, $0a, $01, $71, $46, $02, $71, $52, $81, $05, $71, $49, $06, $00, $71, $55
	db $0b, $71, $4f, $04

Data_02_7187_JP:
	db $01, $70, $e1, $02, $71, $52, $82, $03, $70, $f9, $06, $01, $70, $e4, $01, $71
	db $43, $02, $71, $52, $80, $03, $70, $f9, $06

Data_02_71a0_JP:
	db $00, $71, $55, $0a, $01, $71, $46, $02, $71, $52, $81, $05, $71, $49, $06, $00
	db $71, $55, $01, $71, $60, $04

Data_02_71b6_JP:
	db $01, $70, $ed, $07, $08, $70, $f0, $09, $70, $f3, $07, $01, $70, $f6, $01, $71
	db $60, $04

Data_02_71c8_JP:
	db $01, $70, $e7, $07

Data_02_71cc_JP:
	db $01, $70, $ea, $02, $71, $52, $83, $03, $70, $f9, $06, $00, $71, $55, $01, $71
	db $43, $02, $71, $52, $80, $03, $70, $f9, $06, $00, $71, $55, $0a, $01, $71, $46
	db $02, $71, $52, $81, $05, $71, $49, $06, $00, $71, $55, $01, $71, $60, $04

Data_02_71fb_JP:
	db $01, $72, $03, $07, $01, $72, $06, $04, $03, $62, $23, $03, $62, $5e

Data_02_7209_JP:
	db $00, $72, $1b, $02, $72, $18, $84, $05, $71, $49, $06

Data_02_7214_JP:
	db $01, $72, $29, $04, $01, $62, $98, $72, $23, $72, $26, $72, $23, $72, $26, $03
	db $62, $b4, $03, $62, $b4, $02, $62, $f7
ENDC

; saves with hWorld = 4 without opening the save screen
SaveGameAfterKRool:
	ld a, $02
	ld [wFileSelectMode], a
	ld a, $04
	ldh [hFFAE], a
	call CopySaveFilesToWram
	jp WriteSaveFile

; file select in load mode (Select toggles to CLEAR GAME)
LoadGameScreen:
	call CopySaveFilesToWram
	xor a, a
	ld [wFileSelectMode], a
	jr FileSelectMain

; file select in save mode; writes the save first
SaveGameScreen:
	ld a, $02
	ld [wFileSelectMode], a
	call CopySaveFilesToWram
	call WriteSaveFile
	ld a, $01

FileSelectMain:
	ld [wPartnerIconDirty], a
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wTextScrollY], a
	ld de, $9000
IF _US || _PROTO
	ld hl, $597e
ELIF _REVA || _JPPROTO || _JP
	ld hl, $597f
ENDC
	ld a, $1c
	call Func_00_3a55
	call Func_00_3927
	ld hl, $88a0
	call Func_00_3724
	ld hl, $8a00
	call Func_00_3743
	ld hl, $8aa0
	call Func_00_3754
	ld bc, $8a00
	ld hl, $8b80
	call BuildTallDigitTiles
	ld a, $1b
IF _US
	ld bc, Data_02_7bb5
ELIF _REVA
	ld bc, Data_02_7bbe_RevA
ELIF _PROTO
	ld bc, Data_02_7bb5_Proto
ELIF _JPPROTO
	ld bc, Data_02_7bbd_JPProto
ELIF _JP
	ld bc, Data_02_7bbd_JP
ENDC
	ld hl, $9800
IF !_JP
	call Func_00_3ab0
ELIF _JP
	call Func_00_3ab0
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, $5306
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $563b
	call Func_00_3b9d_JP
ENDC
	call FarPrintFileSlots
	ld b, $00
	call SetHudHeight
	call Func_00_3697
	call ClearSceneObjects
	call Func_00_340f
	call Func_00_336d
	ld bc, $0094
	ld de, $004a
	ld a, $43
	call Func_00_249f
	xor a, a
	ld [wInBonusStage], a
	ld [wShopDone], a
	inc a
	ld [wFlatFloorMode], a
	call BlankPalettes
	ld a, $47
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC
	ld a, $03
	call Func_00_39e7

FileSelectLoop:
	call Func_00_2231
	call Func_00_386b
	call Func_00_39d6
	call PlayQueuedSfx
	call Func_00_3765
	call FarRunObjects
	call Func_00_33c9
	call FarPrintFileMenuAction
	call UpdateFadeIn
	ld hl, wDE9E
	inc [hl]
	ld a, [wPartnerIconDirty]
	and a, a
	jr nz, .l7d1a
	ld a, [wDEA2]
	bit 2, a
	jr z, .l7d1a
	ld a, [wFileSelectMode]
	inc a
	and a, $01
	ld [wFileSelectMode], a
.l7d1a:
	ld a, [wDEA2]
	and a, $0b
	jr z, FileSelectLoop
	ld a, [wFileSelectMode]
	cp a, $01
	jr nz, .l7d39
IF _ENGLISH
	call FadeOutScene
	call Func_00_3716
ELIF _JPPROTO
	call FadeOutScene
	call Func_00_04e0_JPProto
ELIF _JP
	call Func_02_7344_JP
	call Func_00_04e0_JPProto
ENDC
	inc b
	call nz, EraseSaveFile
	xor a, a
	ld [wFileSelectMode], a
	jp LoadGameScreen
.l7d39:
	call LoadSaveFile
IF _JP

Func_02_7344_JP:
	call Func_00_3800_JP
ENDC

FadeOutScene:
	di
	call Func_00_364a
	call Func_00_3634
	ei
IF !_JP
	call Func_00_3a31
	call Func_00_39ba
ELIF _JP
	call Func_00_3a31
ENDC
	ld hl, rLCDC
	res 1, [hl]
	xor a, a
IF !_JP
	jp Func_00_3998
ELIF _JP
	jp Unused_00_3988
ENDC

; makes 10 8x16 digits: 8 blank bytes, 16 tile bytes, 8 blank bytes
BuildTallDigitTiles:
	ld d, $0a
.l7d55:
	call Clear8Bytes
	ld e, $08
.l7d5a:
	ld a, [bc]
	inc bc
	ld [hl+], a
	ld a, [bc]
	inc bc
	ld [hl+], a
	dec e
	jr nz, .l7d5a
	call Clear8Bytes
	dec d
	jr nz, .l7d55
	ret

Clear8Bytes:
	xor a, a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ld [hl+], a
	ret

; $a000-$a0ef (3 files x $50) -> $c600
CopySaveFilesToWram:
	ld hl, sA000
	ld e, $50
	ld bc, wMapRowPointers
	ld a, $0a
	ld [$0000], a
.l7d81:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7d81
	xor a, a
	ld [$0000], a
	ret

; work area $a300 + hLives.. ($ffac-$ffb6) -> selected file, then checksum and 3 copies
WriteSaveFile:
	ld bc, sWorkSave
	ld hl, wMapRowPointers
	ldh a, [hSaveFileOffset]
	add a, l
	ld l, a
	ld e, $28
	push hl
	ld a, $0a
	ld [$0000], a
.l7da4:
	ld a, [bc]
	inc c
	ld [hl+], a
	ld a, [bc]
	inc c
	ld [hl+], a
	dec e
	jr nz, .l7da4
	xor a, a
	ld [$0000], a
	pop bc
	inc c
	inc c
	ld hl, hFFAC
	ld e, $0b
.l7db9:
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7db9
	jr ChecksumAndStoreFile

; 16-bit big-endian sum of the $4e bytes after the checksum
ChecksumAndStoreFile:
	ld hl, wMapRowPointers
	ldh a, [hSaveFileOffset]
	add a, l
	ld l, a
	push hl
	inc l
	inc l
	ld b, $00
	ld e, $4e
	xor a, a
.l7dd0:
	add a, [hl]
	jr nc, .l7dd4
	inc b
.l7dd4:
	inc hl
	dec e
	jr nz, .l7dd0
	ld c, a
	xor a, a
	ld [$0000], a
	pop hl
	ld a, b
	ld [hl+], a
	ld a, c
	ld [hl-], a
	ld bc, sA000
	ldh a, [hSaveFileOffset]
	add a, c
	ld c, a
	call StoreFileCopy
	inc b
	call StoreFileCopy
	inc b

; 80 bytes hl -> bc in SRAM
StoreFileCopy:
	push hl
	push bc
	ld a, $0a
	ld [$0000], a
	ld e, $28
.l7dfa:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7dfa
	xor a, a
	ld [$0000], a
	pop bc
	pop hl
	ret

; zeroes the file and corrupts the matching time-attack checksum so that record resets as well
EraseSaveFile:
	ldh a, [hSaveFileOffset]
	ld hl, wMapRowPointers
	add a, l
	ld l, a
	ld a, $0a
	ld [$0000], a
	xor a, a
	ld e, $28
.l7e19:
	ld [hl+], a
	ld [hl+], a
	dec e
	jr nz, .l7e19
	xor a, a
	ld [$0000], a
	ld hl, sA381
	ldh a, [hSaveFileOffset]
	and a, a
	jr z, .l7e34
	ld hl, sA3B4
	cp a, $50
	jr z, .l7e34
	ld hl, sA3E7
.l7e34:
	ld a, $0a
	ld [$0000], a
	xor a, a
IF !_PROTO
	ld [hl+], a
	ld a, [hl]
	cpl
ENDC
	ld [hl], a
	xor a, a
	ld [$0000], a
IF !_PROTO
	jp ChecksumAndStoreFile
ELIF _PROTO
	jr ChecksumAndStoreFile
ENDC

; selected file -> $a300 and $ffac-$ffb6; returns to the overworld map at the saved world
LoadSaveFile:
	ld a, [wPartnerIconDirty]
	and a, a
	ret nz
	ld bc, sWorkSave
	ldh a, [hSaveFileOffset]
	ld hl, wMapRowPointers
	add a, l
	ld l, a
	push hl
	ld a, $0a
	ld [$0000], a
	ld e, $28
.l7e5c:
	ld a, [hl+]
	ld [bc], a
	inc c
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7e5c
	xor a, a
	ld [$0000], a
	pop hl
	inc hl
	inc hl
	ld bc, hFFAC
	ld e, $0b
.l7e71:
	ld a, [hl+]
	ld [bc], a
	inc c
	dec e
	jr nz, .l7e71
	ldh a, [hFFAE]
	ldh [hFFAF], a
	ld a, $06
	ldh [hFFAE], a
	ret

; hides real input from the player code and walks the Kong in, to the left exit, or right into the teleporter
SceneControlPlayer:
	ld hl, wDEA2
	ld a, [hl]
	ld [wClimbingOntoRope], a
	xor a, a
	ld [hl], a
	ld hl, wDEA1
	ld a, [hl]
	ld [wRawHeldButtons], a
	xor a, a
	ld [hl], a
	ld [wForwardInputPressed], a
	ld a, [wInBonusStage]
	and a, a
	jr nz, .l7ea4
	ld a, [wDF06]
	cp a, $28
	ret nc
	set 4, [hl]
	ret
.l7ea4:
	ld a, [wDF06]
	bit 7, a
	jr nz, .l7eb7
	ld a, [wTeleporting]
	and a, a
	jr z, .l7eb4
	set 4, [hl]
	ret
.l7eb4:
	set 5, [hl]
	ret
.l7eb7:
	ld a, $01
	ld [wShopDone], a
	ret

; resets camera offsets to $30, empties the 8 object slots and tile allocations
ClearSceneObjects:
	ld bc, $0030
	ld hl, wScreenOffsetX
	ld a, b
	ld [hl+], a
	ld [hl], c
	ld hl, wScreenOffsetY
	ld [hl+], a
	ld [hl], c
	ld hl, wObjects
	ld e, $08
	ld bc, $0020
	ld a, $ff
.l7ed5:
	ld [hl], a
	add hl, bc
	dec e
	jr nz, .l7ed5
	ld hl, wC2E0
	ld e, $0c
	xor a, a
.l7ee0:
	ld [hl+], a
	dec e
	jr nz, .l7ee0
	ret

; after beating the final fight: sets hWatches to $12, saves, runs EndingScript; does nothing if already $12
KRoolFarewellScene:
	ldh a, [hFFB6]
	cp a, $12
	ret z
IF _JPPROTO
	ld a, $01
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JPProto], a
ELIF _JP
	ld a, $01
	ld [wC5C8], a
	xor a, a
	ld [wC5C0_JP], a
ENDC
	ld a, $12
	ldh [hFFB6], a
	call SaveGameAfterKRool
	xor a, a
	ld [wScreenFlashes], a
IF _US || _REVA
	ld bc, EndingScript
ELIF _PROTO
	ld bc, Data_02_7ae6_Proto
ELIF _JPPROTO
	ld bc, Data_02_718a_JPProto
ELIF _JP
	ld bc, Data_02_71fb_JP
ENDC
	ld hl, wShopScriptPtr
	ld [hl], b
	inc hl
	ld [hl], c
	ld hl, rLCDC
	set 0, [hl]
	res 1, [hl]
	xor a, a
	ldh [hFFAC], a
	ldh [rSCY], a
	ldh [rSCX], a
	ld [wInBonusStage], a
	ld [wShopDone], a
	inc a
	ld [wFlatFloorMode], a
	ld [wTextReady], a
	ld a, $b4
	ld [wTextTimer], a
	ld a, $01
	ld [wDE81], a
	xor a, a
	ld [wScrollX], a
	ld hl, wScrollY
	ld a, $82
	ld e, $06
.l7f2e:
	ld [hl+], a
	dec e
IF !_PROTO
	jr nz, .l7f2e
ELIF _PROTO
	jp nz, .l7f2e
ENDC
	xor a, a
	ld e, $03
.l7f35:
	ld [hl+], a
	dec e
IF !_PROTO
	jr nz, .l7f35
ELIF _PROTO
	jp nz, .l7f35
ENDC
	call ResetSceneScroll
	ld a, $07
	ldh [rWX], a
	ld de, $9000
IF _US
	ld hl, Data_02_6a17
ELIF _REVA
	ld hl, Data_02_69b5_RevA
ELIF _PROTO
	ld hl, Data_02_6a17_Proto
ELIF _JPPROTO
	ld hl, $69b9
ELIF _JP
	ld hl, Data_02_6670_JP
ENDC
	ld a, $14
	call Func_00_3a55
	ld a, $14
IF _US
	ld bc, Data_02_659e
ELIF _REVA
	ld bc, Data_02_653b_RevA
ELIF _PROTO
	ld bc, Data_02_659e_Proto
ELIF _JPPROTO
	ld bc, Data_02_6540_JPProto
ELIF _JP
	ld bc, Data_02_61f7_JP
ENDC
	ld hl, $9800
	call Func_00_3ab0
IF _JP
	ld a, $01
	ldh [rVBK], a
	call Func_00_3927
	ld a, $22
	ld bc, CharacterStateTables
	ld hl, $9800
	call Func_00_3b51_JP
	xor a, a
	ldh [rVBK], a
	ld a, $21
	ld hl, $52fb
	call Func_00_3b9d_JP
ENDC
	ld a, $cc
	ld [wTextTileBase], a
IF _ENGLISH
	ld hl, $8cc0
	call Func_00_3724
	ld hl, $8f00
	call Func_00_3754
ENDC
	call hFF80
	call BlankPalettes
	ld a, $05
	call Func_00_39e7
	ld a, $98
	ldh [rWY], a
	xor a, a
	ld [wDEA1], a
	ld b, $08
	call SetHudHeight
	call Func_00_3697
	ld a, $28
	ld [wDF06], a
	call ClearSceneObjects
	call Func_00_340f
	call Func_00_336d
	ld bc, $0074
	ld de, $003f
	ld a, $56
	call Func_00_249f
	ld bc, $0010
	ld de, $0078
	ld a, $43
	call Func_00_249f
	ld a, $67
	ldh [rLCDC], a
IF !_JP
	call Func_00_39b4
ELIF _JP
	call Func_00_37ea_JP
ENDC

KRoolFarewellLoop:
	call Func_00_2231
	call Func_00_386b
	call SceneControlPlayer
	ld a, [wDEA2]
	and a, $0f
	ld [wDEA2], a
	call Func_00_39d6
	call FarUpdatePlayerAndObjects
IF _ENGLISH
	call RunShopScript
ELIF _JAPANESE
	call Func_02_6c30_JPProto
	ld hl, wTextPtr
	ld a, [hl+]
	ld l, [hl]
	ld h, a
	inc hl
	ld a, [hl+]
	ld b, a
	ld c, [hl]
	ld a, [wTextTileBase]
	ld d, a
	ld hl, $99e0
	call Func_00_0500_JPProto
ENDC
	call Func_00_3403
	call UpdateFadeIn
	ld hl, wDE9E
	inc [hl]
	ld a, [wGfxPhase]
	and a, a
	jr nz, .l7fde
	ld hl, wDF2B
	inc [hl]
	ld l, $31
	inc [hl]
.l7fde:
	ld a, [wShopDone]
	and a, a
	jr z, KRoolFarewellLoop
IF _JP
	call Func_00_3800_JP
ENDC
	di
	call Func_00_364a
	call Func_00_3634
	ei
IF !_JP
	call Func_00_3a31
	call Func_00_39ba
ELIF _JP
	call Func_00_3a31
ENDC
	ld hl, rLCDC
	res 1, [hl]
	xor a, a
	ld [wMapAutoWalk], a
IF !_JP
	call Func_00_3998
ELIF _JP
	call Unused_00_3988
ENDC
	ret
IF _US

; last byte of the bank, unused
Bank02Pad7fff:
	baserom_rest
ELIF _REVA

Data_02_7fff_RevA:
	baserom_rest
ELIF _PROTO

Data_02_7fec_Proto:
	baserom $0003

; last byte of the bank, unused
Bank02Pad7fff:
	baserom $0001

Data_02_7fff_RevA:
	baserom_rest
ELIF _JPPROTO

Data_02_7fec_Proto:
	baserom $0633

Data_02_7bbd_JPProto:
	baserom $002e

; last byte of the bank, unused
Bank02Pad7fff:
	baserom $0001

Data_02_7bec_JPProto:
	baserom $025d

Data_02_7e49_JPProto:
	baserom $00a5

Data_02_7fff_RevA:
	baserom_rest
ELIF _JP

Data_02_7fec_Proto:
	baserom $0570

Data_02_7bbd_JPProto:
	baserom $0018

Data_02_7bbd_JP:
	ds 652, $00

Data_02_7e49_JP:
	ds 439, $00
ENDC
