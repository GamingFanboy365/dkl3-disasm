SECTION "Bank 1c", ROMX[$4000], BANK[$1c]

; copied to $D000 (copy is 2688 bytes, so it also takes the first 10 bytes of 1c:4a76)
MusicSequenceData:
	duty 2, $73
	note C_5, 4
	note D#5, 5
	note E_5, 3
	note D#5, 5
	note E_5, 3
	note D_5, 5
	note C_5, 3
	note B_4, 5
	note G#4, 3
	note A_4, 5
	note A_5, 8
	note G_5, 4
	note A_5, 15

UnusedMusic1_Ch1_Loop:
	duty 2, $72
	rest 8
	note A_4, 5
	note C_5, 3
	note D#5, 5
	note E_5, 3
	rest 5
	note G#4, 3
	note A_4, 5
	note C_5, 3
	note D#5, 5
	note E_5, 19
	note G_2, 8
	note A_4, 5
	note C_5, 3
	note D#5, 5
	note E_5, 3
	note D_5, 5
	note C_5, 3
	note D_5, 5
	duty 0, $73
	note A#4, 3
	note B_4, 5
	note D_5, 3
	note B_4, 5
	note A_4, 3
	note G#4, 8
	duty 2, $72
	rest 8
	note G#4, 5
	note A_4, 3
	note B_4, 5
	note D_5, 3
	rest 5
	note E_4, 3
	note G#4, 5
	note A_4, 3
	note B_4, 5
	note D_5, 16
	note C_5, 3
	note D#5, 5
	note E_5, 3
	note D#5, 5
	note E_5, 3
	note D#5, 5
	note D_5, 3
	note C_5, 5
	note B_4, 3
	note C_5, 5
	duty 2, $83
	note E_3, 3
	note A_3, 5
	note C_4, 3
	note D#4, 5
	note E_4, 3
	note D#4, 5
	note E_4, 3
	note C_4, 8
	duty 1, $83
	note A_5, 5
	note C_6, 3
	note D#6, 5
	note E_6, 3
	rest 4
	note G_6, 2
	note G#6, 2
	note A_6, 8
	note D_6, 8
	note C_6, 5
	note A_5, 3
	rest 4
	note C_6, 2
	note D#6, 2
	note E_6, 3
	note C_6, 3
	note D#6, 2
	note E_6, 3
	note C_6, 3
	note D#6, 2
	note A_6, 3
	note D#6, 3
	note C_6, 2
	note A_6, 3
	note D_6, 3
	note C_6, 2
	note D_6, 5
	duty 2, $72
	note A#4, 3
	note B_4, 5
	note D_5, 3
	note B_4, 5
	note A_4, 3
	note G#4, 8
	duty 1, $83
	rest 8
	note G#5, 3
	note A_5, 3
	note A#5, 2
	note B_5, 5
	note D_6, 3
	note D#6, 5
	note E_6, 3
	note G#6, 5
	note E_6, 3
	note D#6, 5
	note E_6, 3
	note D_6, 5
	note B_5, 3
	note A_5, 5
	duty 2, $72
	note C_5, 3
	note D#5, 5
	note E_5, 3
	note D#5, 5
	note E_5, 3
	note D#5, 5
	note D_5, 3
	note C_5, 5
	note B_4, 3
	note C_5, 5
	duty 1, $83
	note E_5, 3
	note G_5, 3
	note G#5, 3
	note A_5, 2
	note E_5, 5
	note D#5, 3
	note D_5, 5
	duty 2, $72
	note C_5, 3
	note D#5, 5
	note E_5, 3
	note D#5, 5
	note E_5, 3
	note D_5, 5
	note C_5, 3
	note B_4, 5
	note G#4, 3
	note A_4, 5
	note A_5, 8
	note G_5, 4
	note A_5, 15
	music_jump_ram UnusedMusic1_Ch1_Loop
	music_end

UnusedMusic1_Ch2:
	duty 1, $73
	note A_3, 8
	note C_4, 12
	note C_4, 8
	note B_3, 8
	rest 5
	note C_4, 11
	note C_4, 16

UnusedMusic1_Ch2_Loop:
	callsub_ram 2, UnusedMusicSub_416C
	callsub_ram 1, UnusedMusicSub_4173
	fixed_length 8
	note C_4
	note C_4
	note B_3
	note B_3
	variable_length
	note A_3, 5
	note C_4, 11
	note C_4, 8
	note B_3, 8
	callsub_ram 2, UnusedMusicSub_416C
	callsub_ram 1, UnusedMusicSub_4173
	callsub_ram 2, UnusedMusicSub_418E
	jumpback UnusedMusic1_Ch2_Loop
	music_end

UnusedMusicSub_416C:
	rest 5
	note C_4, 11
	note C_4, 16
	endsub

UnusedMusicSub_4173:
	duty 1, $60
	note C_4, 32
	duty 1, $73
	rest 5
	note B_3, 11
	note B_3, 8
	note B_3, 8
	rest 5
	note C_4, 11
	note B_3, 16
	rest 5
	note B_3, 11
	note C_4, 16
	endsub

UnusedMusicSub_418E:
	fixed_length 8
	note C_4
	note C_4
	note B_3
	note B_3
	variable_length
	note A_3, 32
	endsub

UnusedMusic1_Ch3:
	instrument $d0, $40, $40
	transpose 12
	load_wave 2
	volume 4
	note A_2, 4
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_41C4

UnusedMusic1_Ch3_Loop:
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_41CD
	callsub_ram 1, UnusedMusicSub_41D6
	callsub_ram 3, UnusedMusicSub_41DF
	variable_length
	callsub_ram 1, UnusedMusicSub_41E4
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_41CD
	callsub_ram 1, UnusedMusicSub_41D6
	callsub_ram 2, UnusedMusicSub_41DF
	callsub_ram 2, UnusedMusicSub_41EF
	variable_length
	jumpback UnusedMusic1_Ch3_Loop
	music_end

UnusedMusicSub_41C4:
	note E_2
	note E_2
	note F#2
	note G#2
	note A_2
	note E_2
	note F#2
	note G#2
	endsub

UnusedMusicSub_41CD:
	note A_2
	note A_2
	note E_2
	note E_2
	note A_2
	note E_2
	note F#2
	note G#2
	endsub

UnusedMusicSub_41D6:
	note A_2
	note A_2
	note C_3
	note C_3
	note B_2
	note G#2
	note A_2
	note B_2
	endsub

UnusedMusicSub_41DF:
	note E_2
	note G#2
	note A_2
	note B_2
	endsub

UnusedMusicSub_41E4:
	note A_2, 5
	note A_2, 3
	note E_2, 8
	note F#2, 8
	note G#2, 8
	endsub

UnusedMusicSub_41EF:
	note F_2
	note F_2
	note G#2
	note G#2
	note A_2
	note E_2
	note F#2
	note G#2
	endsub

UnusedMusic1_Ch4:
	envelope $82
	note NOISE_69, 4
	note NOISE_69, 5
	note NOISE_69, 3
	note NOISE_69, 5
	note NOISE_69, 3
	note NOISE_48, 5
	note NOISE_69, 3
	note NOISE_69, 5
	note NOISE_69, 3
	note NOISE_48, 8
	note NOISE_69, 5
	note NOISE_69, 3
	envelope $82
	note NOISE_69, 5
	note NOISE_69, 3
	note NOISE_69, 5
	note NOISE_69, 3

UnusedMusic1_Ch4_Loop:
	callsub_ram 34, UnusedMusicSub_4233
	envelope $81
	note NOISE_48, 8
	note NOISE_69, 5
	note NOISE_69, 3
	note NOISE_69, 5
	note NOISE_69, 3
	note NOISE_69, 5
	note NOISE_69, 3
	jumpback UnusedMusic1_Ch4_Loop
	music_end

UnusedMusicSub_4233:
	envelope $82
	note NOISE_48, 8
	envelope $52
	note NOISE_66, 5
	envelope $51
	note NOISE_66, 3
	endsub

; unused song data, assembled for WRAM $d240-$d496 (copied there by 00:378a): 4 looping channel streams at d240/d2fe/d379/d40b plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_2:
	rest 32

UnusedMusic2_Ch1_Loop:
	callsub_ram 2, UnusedMusicSub_42AE
	duty 0, $56
	callsub_ram 1, UnusedMusicSub_42DE
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_42E7
	variable_length
	rest 16
	note A#4, 8
	rest 16
	note A#4, 8
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_42E7
	variable_length
	callsub_ram 1, UnusedMusicSub_42DE
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_42E7
	variable_length
	fixed_length 8
	duty 1, $55
	note C_4
	note E_4
	note G_4
	note A#4
	note G_4
	note E_4
	note E_4
	note G_4
	note A#4
	note C_5
	note A#4
	note G_4
	note G_4
	note A#4
	note C_5
	note E_5
	note C_5
	note A#4
	note A#4
	note C_5
	note E_5
	note G_5
	note A#5
	note C_6
	variable_length
	callsub_ram 2, UnusedMusicSub_42AE
	duty 0, $85
	callsub_ram 2, UnusedMusicSub_42EE
	callsub_ram 2, UnusedMusicSub_42F3
	note F_5, 8
	note G_5, 8
	note G#5, 8
	note G_5, 24
	callsub_ram 2, UnusedMusicSub_42EE
	callsub_ram 1, UnusedMusicSub_42F3
	note C#6, 8
	note C_6, 8
	note A#5, 8
	note C_6, 16
	note G#5, 8
	note G#5, 8
	note A#5, 8
	note C_6, 8
	note A#5, 24
	jumpback UnusedMusic2_Ch1_Loop
	music_end

UnusedMusicSub_42AE:
	duty 1, $76
	fixed_length 8
	note C_4
	note F_4
	note G#4
	note C_5
	note G#4
	note F_4
	note C#5
	fixed_length 4
	duty 2, $77
	note G_5
	note G#5
	note A#5
	note C_6
	note C#6
	note C_6
	note A#5
	note G#5
	fixed_length 8
	note G_5
	duty 1, $67
	note C_4
	note F_4
	note G#4
	note C_5
	note G#4
	note F_4
	note A#4
	fixed_length 4
	duty 2, $77
	note E_5
	note F_5
	note G_5
	note G#5
	note A#5
	note G#5
	note G_5
	note F_5
	fixed_length 8
	note E_5
	pan_center
	variable_length
	endsub

UnusedMusicSub_42DE:
	rest 16
	note C_5, 8
	rest 16
	note C_5, 8
	endsub

UnusedMusicSub_42E7:
	rest
	note C_5
	note C_5
	note C_5
	note C_5
	note C_5
	endsub

UnusedMusicSub_42EE:
	note G#5, 16
	note F_5, 8
	endsub

UnusedMusicSub_42F3:
	note A#5, 8
	note G#5, 8
	note G_5, 8
	note G#5, 16
	note F_5, 8
	endsub

UnusedMusic2_Ch2:
	duty 2, $87
	rest 32

UnusedMusic2_Ch2_Loop:
	callsub_ram 2, UnusedMusicSub_433C
	duty 2, $85
	callsub_ram 1, UnusedMusicSub_436C
	note E_3, 16
	note E_3, 8
	note F_3, 16
	note G_3, 8
	note F_3, 24
	note C_3, 24
	callsub_ram 1, UnusedMusicSub_436C
	note E_3, 16
	note E_3, 8
	note F_3, 16
	note E_3, 24
	note F_3, 8
	note G_3, 16
	note F_3, 8
	note E_3, 16
	note E_3, 8
	note F_3, 16
	note G_3, 32
	note G#3, 24
	duty 2, $87
	callsub_ram 2, UnusedMusicSub_433C
	callsub_ram 2, UnusedMusicSub_4349
	jumpback UnusedMusic2_Ch2_Loop
	music_end

UnusedMusicSub_433C:
	rest 24
	note C_4, 24
	note C#4, 48
	rest 24
	note C_4, 24
	note A#3, 48
	endsub

UnusedMusicSub_4349:
	duty 0, $85
	note C_4, 16
	note C_4, 8
	note C_4, 16
	note C_4, 8
	note C#4, 16
	note C#4, 8
	note C_4, 16
	note C_4, 8
	note C#4, 16
	note C#4, 8
	note C_4, 16
	note C_4, 8
	note G#3, 16
	note G#3, 8
	note G_3, 16
	note G_3, 8
	endsub

UnusedMusicSub_436C:
	note F_3, 16
	note F_3, 8
	note G#3, 16
	note F_3, 8
	note G#3, 40
	note F_3, 8
	endsub

UnusedMusic2_Ch3:
	instrument $a0, $40, $40
	transpose 12
	load_wave 2
	volume 4
	rest 32

UnusedMusic2_Ch3_Loop:
	callsub_ram 8, UnusedMusicSub_43BF
	callsub_ram 1, UnusedMusicSub_4402
	callsub_ram 1, UnusedMusicSub_43F9
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_43F2
	variable_length
	callsub_ram 1, UnusedMusicSub_4402
	rest 192
	callsub_ram 8, UnusedMusicSub_43BF
	callsub_ram 1, UnusedMusicSub_43C8
	note G#3, 16
	note G#3, 8
	note G#3, 16
	note G#3, 8
	note A#3, 16
	note A#3, 8
	note G#3, 16
	note G#3, 8
	note C#3, 8
	note C_3, 8
	note A#2, 8
	note G#2, 24
	note F_2, 24
	note G_2, 8
	note E_2, 8
	note G_2, 8
	jumpback UnusedMusic2_Ch3_Loop
	music_end

UnusedMusicSub_43BF:
	note F_2, 24
	note F_2, 8
	note F_2, 8
	note F_2, 8
	endsub

UnusedMusicSub_43C8:
	note G#3, 16
	note G#3, 8
	note G#3, 16
	note G#3, 8
	note A#3, 16
	note A#3, 8
	note G#3, 16
	note G#3, 8
	note A#3, 16
	note A#3, 8
	note G#3, 16
	note G#3, 8
	note F_3, 16
	note F_3, 8
	note E_3, 16
	note E_3, 8
	endsub

UnusedMusicSub_43E9:
	rest 16
	note G#4, 8
	rest 16
	note G#4, 8
	endsub

UnusedMusicSub_43F2:
	rest
	note G#4
	note G#4
	note G#4
	note G#4
	note G#4
	endsub

UnusedMusicSub_43F9:
	rest 16
	note G_4, 8
	rest 16
	note G_4, 8
	endsub

UnusedMusicSub_4402:
	callsub_ram 1, UnusedMusicSub_43E9
	fixed_length 8
	callsub_ram 1, UnusedMusicSub_43F2
	variable_length
	endsub

UnusedMusic2_Ch4:
	callsub_ram 2, UnusedMusicSub_4450
	envelope $82
	fixed_length 2
	note NOISE_48
	note NOISE_48
	note NOISE_48
	note NOISE_48
	fixed_length 8
	note NOISE_48
	note NOISE_48
	note NOISE_48
	variable_length
	note NOISE_48, 16
	envelope $72
	callsub_ram 3, UnusedMusicSub_4479
	note NOISE_69, 24
	note NOISE_69, 8
	note NOISE_69, 4
	note NOISE_69, 4
	fixed_length 8
	note NOISE_69
	note NOISE_69
	note NOISE_69
	note NOISE_69
	variable_length
	note NOISE_69, 8
	callsub_ram 1, UnusedMusicSub_448A
	note NOISE_69, 8
	envelope $82
	fixed_length 2
	note NOISE_48
	note NOISE_48
	note NOISE_48
	note NOISE_48
	callsub_ram 2, UnusedMusicSub_4450
	envelope $82
	callsub_ram 1, UnusedMusicSub_445B
	rest 80
	rest 96
	rest 96
	rest 64
	jumpback UnusedMusic2_Ch4
	music_end

UnusedMusicSub_4450:
	envelope $82
	callsub_ram 1, UnusedMusicSub_445B
	envelope $72
	callsub_ram 3, UnusedMusicSub_446A
	endsub

UnusedMusicSub_445B:
	fixed_length 2
	note NOISE_48
	note NOISE_48
	note NOISE_48
	note NOISE_48
	variable_length
	note NOISE_48, 8
	note NOISE_48, 8
	note NOISE_48, 8
	note NOISE_48, 16
	endsub

UnusedMusicSub_446A:
	fixed_length 2
	note NOISE_69
	note NOISE_69
	note NOISE_69
	note NOISE_69
	variable_length
	note NOISE_69, 8
	note NOISE_69, 8
	note NOISE_69, 8
	note NOISE_69, 16
	endsub

UnusedMusicSub_4479:
	note NOISE_69, 24
	note NOISE_69, 8
	note NOISE_69, 4
	note NOISE_69, 4
	fixed_length 8
	note NOISE_69
	note NOISE_69
	note NOISE_69
	note NOISE_69
	variable_length
	note NOISE_69, 24
	endsub

UnusedMusicSub_448A:
	note NOISE_69, 4
	note NOISE_69, 4
	fixed_length 8
	note NOISE_69
	note NOISE_69
	note NOISE_69
	note NOISE_69
	variable_length
	note NOISE_69, 8
	endsub

; unused song data, assembled for WRAM $d497-$d648 (copied there by 00:378a): 4 looping channel streams at d497/d517/d59a/d612 plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_3:
	duty 1, $46
	rest 4
	callsub_ram 3, UnusedMusicSub_44F6
	rest 8
	fixed_length 4
	note D_5
	note E_5
	note F_5
	note G_5
	variable_length
	note A_5, 20
	rest 192
	rest 192
	duty 2, $56
	callsub_ram 2, UnusedMusicSub_44F6
	callsub_ram 1, UnusedMusicSub_4501
	callsub_ram 1, UnusedMusicSub_44F6
	callsub_ram 1, UnusedMusicSub_4501
	callsub_ram 1, UnusedMusicSub_44F6
	callsub_ram 1, UnusedMusicSub_450C
	callsub_ram 1, UnusedMusicSub_44F6
	duty 0, $85
	rest 32
	note A#5, 8
	note A#5, 8
	note A#5, 32
	note A_5, 8
	note G_5, 8
	note A_5, 96
	rest 32
	note A#5, 8
	note A#5, 8
	note A#5, 32
	note A_5, 8
	note G_5, 8
	note A_5, 32
	note A_5, 8
	note A_5, 8
	note A_5, 32
	note A_5, 8
	note A_5, 8
	note A_5, 24
	note G_5, 24
	note F_5, 24
	note E_5, 24
	jumpback UnusedMusicOverlay_3
	music_end

UnusedMusicSub_44F6:
	rest 8
	fixed_length 4
	note D_5
	note E_5
	note F_5
	note G_5
	variable_length
	note A_5, 24
	endsub

UnusedMusicSub_4501:
	rest 8
	fixed_length 4
	note D_5
	note E_5
	note F_5
	note G_5
	variable_length
	note A#5, 24
	endsub

UnusedMusicSub_450C:
	rest 8
	fixed_length 4
	note D_5
	note E_5
	note F_5
	note G_5
	variable_length
	note G#5, 24
	endsub

UnusedMusic3_Ch2:
	duty 0, $76
	callsub_ram 4, UnusedMusicSub_4543
	duty 1, $55
	callsub_ram 2, UnusedMusicSub_4537
	duty 2, $55
	fixed_length 8
	callsub_ram 2, UnusedMusicSub_4581
	note A_4
	note C#5
	note E_5
	note G_5
	note E_5
	note C#5
	note A_4
	note C#5
	note E_5
	note G_5
	note E_5
	note C#5
	variable_length
	jumpback UnusedMusic3_Ch2
	music_end

UnusedMusicSub_4537:
	duty 1, $55
	callsub_ram 1, UnusedMusicSub_454E
	callsub_ram 2, UnusedMusicSub_455F
	callsub_ram 1, UnusedMusicSub_4570
	endsub

UnusedMusicSub_4543:
	rest 8
	fixed_length 4
	note D_5
	note E_5
	note F_5
	note G_5
	variable_length
	note A_5, 24
	endsub

UnusedMusicSub_454E:
	note D_4, 16
	note F_4, 8
	note A_4, 16
	note D_5, 8
	note F_5, 16
	note D_5, 8
	note A_4, 16
	note F_4, 8
	endsub

UnusedMusicSub_455F:
	note G_4, 16
	note A#4, 8
	note D_5, 16
	note G_5, 8
	note F_5, 16
	note D_5, 8
	note A_4, 16
	note F_4, 8
	endsub

UnusedMusicSub_4570:
	note E_4, 16
	note G#4, 8
	note B_4, 16
	note E_5, 8
	note A_5, 16
	note G_5, 8
	note E_5, 16
	note C#5, 8
	endsub

UnusedMusicSub_4581:
	note A#4
	note D_5
	note F_5
	note A#5
	note F_5
	note D_5
	note A#4
	note D_5
	note G_5
	note A#5
	note G_5
	note D_5
	note A_4
	note C#5
	note E_5
	note G_5
	note E_5
	note C#5
	note A_4
	note C#5
	note E_5
	note G_5
	note E_5
	note C#5
	endsub

UnusedMusic3_Ch3:
	instrument $20, $40, $40
	transpose 12
	load_wave 2
	volume 4

UnusedMusic3_Ch3_Loop:
	note D_2, 48
	note F_2, 48
	note D_2, 40
	note A#2, 8
	note A_2, 48
	note D_2, 40
	note E_2, 8
	note F_2, 48
	note G_2, 24
	note F_2, 16
	note E_2, 8
	note F_2, 24
	note D_2, 24
	note G_2, 24
	note A_2, 16
	note A#2, 8
	note A_2, 24
	note F_2, 24
	note E_2, 24
	note F_2, 12
	note D_2, 12
	note E_2, 48
	note D_2, 40
	note E_2, 8
	note F_2, 48
	note G_2, 24
	note F_2, 16
	note E_2, 8
	note F_2, 24
	note D_2, 24
	note G_2, 24
	note A_2, 16
	note A#2, 8
	note A_2, 24
	note F_2, 24
	note E_2, 24
	note F_2, 12
	note G_2, 12
	note A_2, 48
	instrument $20, $40, $80
	volume 6
	note D_4, 48
	note D_4, 48
	note C#4, 96
	note D_4, 48
	note D_4, 48
	instrument $20, $40, $40
	volume 4
	fixed_length 24
	note A_2
	note A#2
	note A_2
	note G_2
	note A_2
	note G_2
	note F_2
	note E_2
	variable_length
	jumpback UnusedMusic3_Ch3_Loop
	music_end

UnusedMusic3_Ch4:
	callsub_ram 4, UnusedMusicSub_463A
	rest 192
	rest 192
	callsub_ram 4, UnusedMusicSub_463A
	envelope $81
	note NOISE_48, 8
	envelope $61
	fixed_length 4
	note NOISE_69
	note NOISE_69
	note NOISE_69
	note NOISE_69
	variable_length
	note NOISE_69, 16
	envelope $81
	note NOISE_48, 8
	callsub_ram 3, UnusedMusicSub_463A
	rest 192
	rest 192
	rest 96
	jumpback UnusedMusic3_Ch4
	music_end

UnusedMusicSub_463A:
	envelope $81
	note NOISE_48, 8
	envelope $61
	fixed_length 4
	note NOISE_69
	note NOISE_69
	note NOISE_69
	note NOISE_69
	variable_length
	note NOISE_69, 24
	endsub

; unused song data, assembled for WRAM $d649-$d863 (copied there by 00:378a): 4 looping channel streams at d649/d741/d7ce/d82b plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_4:
	fixed_length 8
	callsub_ram 16, UnusedMusicSub_46D1
	variable_length
	duty 2, $60
	note F_5, 12
	note E_5, 12
	note D_5, 8
	vibrato_delayed 4, 1, 1, 2
	note D_5, 24
	vibrato_off
	note D_5, 4
	note E_5, 4
	note F_5, 12
	note E_5, 12
	note D_5, 8
	note E_5, 12
	note F_5, 12
	note A_5, 8
	vibrato_delayed 4, 1, 1, 2
	note A_5, 24
	vibrato_off
	note F#5, 2
	note G_5, 2
	note F#5, 4
	vibrato_delayed 4, 1, 1, 2
	note D_5, 32
	vibrato_off
	callsub_ram 1, UnusedMusicSub_46EA
	duty 2, $60
	note F_5, 12
	note E_5, 12
	note D_5, 8
	vibrato_delayed 4, 1, 1, 2
	note D_5, 24
	vibrato_off
	note D_5, 4
	note E_5, 4
	note F_5, 12
	note G_5, 12
	note F_5, 8
	note G_5, 16
	note F_5, 8
	note G_5, 8
	vibrato_delayed 4, 1, 1, 8
	note A_5, 64
	vibrato_off
	callsub_ram 1, UnusedMusicSub_46EA
	duty 2, $50
	callsub_ram 1, UnusedMusicSub_4700
	note C_5, 8
	vibrato_delayed 4, 1, 1, 8
	note D_5, 64
	vibrato_off
	callsub_ram 1, UnusedMusicSub_4700
	note C_6, 8
	vibrato_delayed 4, 1, 1, 8
	note D_6, 64
	vibrato_off
	jumpback UnusedMusicOverlay_4
	music_end

UnusedMusicSub_46D1:
	duty 0, $47
	note D_5
	duty 1, $47
	note A_5
	duty 2, $47
	note D_6
	duty 0, $47
	note D_5
	duty 1, $47
	note A_5
	duty 2, $47
	note D_6
	duty 0, $47
	note D_5
	duty 1, $47
	note A_5
	endsub

UnusedMusicSub_46EA:
	duty 1, $73
	fixed_length 8
	note F#6
	note G_6
	note F#6
	note D_6
	note F#5
	note G_5
	note A_5
	note D_6
	variable_length
	endsub

UnusedMusicSub_46F7:
	pitch_slide 3, 5, 8, 0, 0
	note G#5
	note A_5
	endsub

UnusedMusicSub_4700:
	rest 8
	fixed_length 4
	callsub_ram 3, UnusedMusicSub_46F7
	pitch_slide 3, 5, 8, 0, 0
	note G#5
	variable_length
	vibrato_delayed 4, 1, 1, 8
	note A_5, 20
	vibrato_off
	note G_5, 4
	note F_5, 4
	vibrato_delayed 4, 1, 1, 8
	note G_5, 24
	vibrato_off
	note F_5, 8
	vibrato_delayed 4, 1, 1, 8
	note G_5, 32
	vibrato_off
	vibrato_delayed 4, 1, 1, 8
	note F_5, 24
	vibrato_off
	note G_5, 4
	note F_5, 4
	vibrato_delayed 4, 1, 1, 8
	note E_5, 24
	vibrato_off
	endsub

UnusedMusic4_Ch2:
	duty 2, $75
	rest 128
	rest 128
	alternate_volumes $47
	fixed_length 4
	callsub_ram 1, UnusedMusicSub_4763
	variable_length
	duty 0, $52
	callsub_ram 32, UnusedMusicSub_47A4
	duty 2, $75
	alternate_volumes $47
	fixed_length 4
	callsub_ram 2, UnusedMusicSub_47C4
	callsub_ram 2, UnusedMusicSub_4763
	variable_length
	jumpback UnusedMusic4_Ch2
	music_end

UnusedMusicSub_4763:
	note A_4
	rest
	note F#4
	note A_4
	note D_4
	note F#4
	note A_4
	note D_4
	note F_4
	note A_4
	note C_4
	note F_4
	note F_4
	note C_4
	note G_4
	note F_4
	note G_4
	note G_4
	note E_4
	note G_4
	note C_4
	note E_4
	note G_4
	note C_4
	note D_4
	note G_4
	note B_3
	note D_4
	note D_4
	note B_3
	note G_4
	note D_4
	note F_4
	note G_4
	note D_4
	note F_4
	note A#3
	note D_4
	note F_4
	note A#3
	note E_4
	note F_4
	note C_4
	note E_4
	note E_4
	note C_4
	note G_4
	note E_4
	note A_4
	note G_4
	note F#4
	note A_4
	note D_4
	note F#4
	note A_4
	note D_4
	note F#4
	note A_4
	note D_4
	note F#4
	note F#4
	note D_4
	note D_4
	note F#4
	endsub

UnusedMusicSub_47A4:
	note D_5, 8
	note D_5, 8
	endsub

UnusedMusicSub_47A9:
	note D_4
	rest
	note A#3
	note D_4
	note D_4
	note A#3
	note F_4
	note D_4
	endsub

UnusedMusicSub_47B2:
	note E_4
	rest
	note C_4
	note E_4
	note E_4
	note C_4
	note G_4
	note E_4
	endsub

UnusedMusicSub_47BB:
	note F#4
	rest
	note D_4
	note F#4
	note F#4
	note D_4
	note A_4
	note F#4
	endsub

UnusedMusicSub_47C4:
	callsub_ram 2, UnusedMusicSub_47A9
	callsub_ram 2, UnusedMusicSub_47B2
	callsub_ram 4, UnusedMusicSub_47BB
	endsub

UnusedMusic4_Ch3:
	instrument $a0, $40, $40
	transpose 12
	volume 4

UnusedMusic4_Ch3_Loop:
	fixed_length 8
	callsub_ram 8, UnusedMusicSub_47E7
	instrument $c0, $40, $40
	callsub_ram 2, UnusedMusicSub_4821
	callsub_ram 32, UnusedMusicSub_481E
	variable_length
	jumpback UnusedMusic4_Ch3_Loop
	music_end

UnusedMusicSub_47E7:
	load_wave 2
	note D_2
	load_wave 6
	note D_2
	load_wave 8
	note D_2
	load_wave 1
	note D_2
	load_wave 2
	note D_2
	load_wave 8
	note D_2
	load_wave 6
	note D_2
	load_wave 1
	note D_2
	load_wave 8
	note D_2
	load_wave 2
	note D_2
	load_wave 6
	note D_2
	load_wave 1
	note D_2
	load_wave 2
	note D_2
	load_wave 8
	note D_2
	load_wave 1
	note D_2
	load_wave 6
	note D_2
	endsub

UnusedMusicSub_4818:
	note A#2
	note A#2
	endsub

UnusedMusicSub_481B:
	note C_2
	note C_2
	endsub

UnusedMusicSub_481E:
	note D_2
	note D_2
	endsub

UnusedMusicSub_4821:
	callsub_ram 4, UnusedMusicSub_4818
	callsub_ram 4, UnusedMusicSub_481B
	callsub_ram 8, UnusedMusicSub_481E
	endsub

UnusedMusic4_Ch4:
	callsub_ram 32, UnusedMusicSub_483B
	fixed_length 8
	callsub_ram 4, UnusedMusicSub_4842
	callsub_ram 20, UnusedMusicSub_4853
	variable_length
	jumpback UnusedMusic4_Ch4
	music_end

UnusedMusicSub_483B:
	envelope $51
	note NOISE_66, 8
	note NOISE_66, 8
	endsub

UnusedMusicSub_4842:
	envelope $82
	note NOISE_48
	envelope $51
	note NOISE_66
	note NOISE_66
	envelope $82
	note NOISE_48
	envelope $51
	note NOISE_66
	note NOISE_66
	note NOISE_66
	note NOISE_66
	endsub

UnusedMusicSub_4853:
	envelope $82
	note NOISE_48
	note NOISE_69
	note NOISE_69
	note NOISE_48
	envelope $51
	note NOISE_66
	note NOISE_66
	envelope $82
	note NOISE_69
	envelope $51
	note NOISE_66
	endsub

; unused song data, assembled for WRAM $d864-$da74 (copied there by 00:378a): 4 looping channel streams at d864/d8f4/d962/da07 plus their subroutines; same byte format as the bank 1 songs
UnusedMusicOverlay_5:
	duty 0, $70
	callsub_ram 2, UnusedMusicSub_48BC
	note F#4, 4
	note C_5, 8
	note C#5, 4
	note C_5, 8
	note G#4, 16
	note F#4, 12
	note A#4, 8
	note G#4, 12
	note D#4, 16
	note G#4, 8
	note A#4, 4
	note C_5, 8
	note C#5, 4
	note C_5, 8
	note G#4, 12
	note F#4, 12
	callsub_ram 1, UnusedMusicSub_48BC
	note F#4, 4
	note C_5, 8
	note C#5, 4
	note C_5, 8
	note G#4, 16
	note F#4, 12
	note A#4, 8
	note G#4, 12
	note D#4, 16
	note C_4, 8
	note C#4, 4
	note D#4, 8
	rest 4
	duty 1, $83
	callsub_ram 2, UnusedMusicSub_48C9
	duty 2, $80
	note E_5, 36
	note D#5, 12
	note C#5, 36
	note B_4, 12
	note A_4, 72
	rest 8
	jumpback UnusedMusicOverlay_5
	music_end

UnusedMusicSub_48BC:
	note F#4, 4
	note C_5, 8
	note C#5, 4
	note C_5, 8
	note G#4, 12
	note F#4, 12
	endsub

UnusedMusicSub_48C9:
	rest 12
	note C#5, 12
	note E_5, 8
	note C#5, 16
	note E_5, 12
	note C#5, 8
	note E_5, 14
	rest 2
	note E_5, 8
	note E_5, 4
	rest 12
	note C#5, 12
	note E_5, 8
	note C#5, 12
	note E_5, 4
	rest 8
	note E_5, 4
	note F#5, 8
	note G#5, 4
	note F#5, 8
	note D#5, 16
	endsub

UnusedMusic5_Ch2:
	duty 2, $74
	rest 16

UnusedMusic5_Ch2_Loop:
	callsub_ram 1, UnusedMusicSub_4912
	callsub_ram 1, UnusedMusicSub_4926
	duty 0, $74
	callsub_ram 2, UnusedMusicSub_493E
	envelope $50
	note E_4, 164
	rest 4
	duty 2, $74
	note E_4, 8
	note E_4, 16
	jumpback UnusedMusic5_Ch2_Loop
	music_end

UnusedMusicSub_4912:
	callsub_ram 2, UnusedMusicSub_4959
	rest 8
	note C_5, 16
	note C#5, 12
	rest 8
	note D#5, 16
	note C#5, 12
	note C_5, 12
	rest 12
	endsub

UnusedMusicSub_4926:
	callsub_ram 2, UnusedMusicSub_4959
	rest 8
	note C_5, 16
	note C#5, 12
	rest 8
	note D#5, 16
	note C#5, 12
	note C_5, 8
	note C#5, 4
	note C_5, 8
	rest 4
	endsub

UnusedMusicSub_493E:
	note G#4, 20
	note G#4, 4
	rest 24
	note A_4, 20
	note A_4, 4
	rest 24
	note A#4, 20
	note A#4, 4
	rest 24
	fixed_length 8
	rest
	note C#5
	rest
	rest
	note C_5
	rest
	variable_length
	endsub

UnusedMusicSub_4959:
	rest 8
	note C_5, 16
	note C#5, 12
	rest 12
	endsub

UnusedMusic5_Ch3:
	instrument $e0, $40, $80
	transpose 12
	load_wave 2
	volume 4
	rest 16

UnusedMusic5_Ch3_Loop:
	callsub_ram 2, UnusedMusicSub_4983
	callsub_ram 2, UnusedMusicSub_49B0
	fixed_length 12
	callsub_ram 7, UnusedMusicSub_4980
	variable_length
	note B_2, 8
	note B_2, 16
	jumpback UnusedMusic5_Ch3_Loop
	music_end

UnusedMusicSub_4980:
	note F#2
	note F#2
	endsub

UnusedMusicSub_4983:
	note G#2, 12
	note G#2, 12
	note G#2, 12
	note F_2, 4
	note F#2, 4
	note G_2, 4
	note G#2, 8
	note G#2, 4
	note G#2, 12
	note G#2, 12
	rest 12
	note G#2, 12
	note G#2, 12
	note G#2, 12
	note G#2, 8
	note G#2, 12
	note G#2, 4
	note G#2, 12
	note G#2, 12
	note F_2, 4
	note F#2, 4
	note G_2, 4
	endsub

UnusedMusicSub_49B0:
	note C#3, 12
	note C#3, 12
	note C#3, 12
	note C#3, 8
	note C#3, 12
	note C#3, 4
	note C#3, 12
	note C#3, 12
	note C#3, 8
	note C#3, 4
	note C#3, 12
	note C#3, 12
	note C#3, 12
	note C#3, 8
	note A_2, 12
	note A_2, 4
	note A_2, 12
	note G#2, 12
	note G#2, 8
	note G#2, 4
	endsub

UnusedMusicSub_49D9:
	note G#2, 12
	note G#2, 12
	note G#2, 12
	note F_2, 4
	note F#2, 4
	note G_2, 4
	note G#2, 8
	note G#2, 4
	note G#2, 12
	note G#2, 12
	rest 12
	endsub

UnusedMusicSub_49F0:
	note G#2, 12
	note G#2, 12
	note G#2, 12
	note G#2, 8
	note G#2, 12
	note G#2, 4
	note G#2, 12
	note G#2, 12
	note F_2, 4
	note F#2, 4
	note G_2, 4
	endsub

UnusedMusic5_Ch4:
	rest 16

UnusedMusic5_Ch4_Loop:
	callsub_ram 4, UnusedMusicSub_4A29
	callsub_ram 11, UnusedMusicSub_4A5C
	envelope $82
	note NOISE_77, 8
	envelope $51
	note NOISE_66, 4
	envelope $51
	note NOISE_66, 8
	envelope $51
	note NOISE_66, 4
	envelope $82
	note NOISE_69, 8
	note NOISE_69, 16
	jumpback UnusedMusic5_Ch4_Loop
	music_end

UnusedMusicSub_4A29:
	envelope $82
	note NOISE_77, 8
	envelope $51
	note NOISE_66, 4
	note NOISE_66, 8
	note NOISE_66, 4
	envelope $82
	note NOISE_69, 8
	envelope $51
	note NOISE_66, 4
	note NOISE_66, 8
	note NOISE_66, 4
	envelope $82
	note NOISE_77, 8
	envelope $51
	note NOISE_66, 4
	note NOISE_66, 8
	note NOISE_66, 4
	envelope $82
	note NOISE_69, 8
	fixed_length 4
	envelope $51
	note NOISE_66
	envelope $61
	note NOISE_69
	note NOISE_69
	note NOISE_69
	variable_length
	endsub

UnusedMusicSub_4A5C:
	envelope $82
	note NOISE_77, 8
	envelope $51
	note NOISE_66, 4
	note NOISE_66, 8
	note NOISE_66, 4
	envelope $82
	note NOISE_69, 8
	envelope $51
	note NOISE_66, 4
	note NOISE_66, 8
	note NOISE_66, 4
	endsub

; single $00 after the last overlay song
MusicOverlayPadding:
	leftover $0001

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 178 tiles; Sheepy Shop background, with TELEPORT sign (02:6ec1); ends with 1 zero pad byte
SheepyShopTiles:
	asset "SheepyShopTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 161 tiles; world map tileset, world 5 (LostWorld), loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_LostWorld:
	asset "WorldMapTiles_LostWorld"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 46 tiles; file select / save screen panels (02:7c7b); ends with 1 zero pad byte
FileSelectTiles:
	asset "FileSelectTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 99 tiles; BASH THE BADDIES bonus intro picture, stage type 2 (05:6224); ends with 1 zero pad byte
BashTheBaddiesTiles:
	asset "BashTheBaddiesTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 223 tiles; world map tileset, world 6, the overview map that links the six worlds, loaded to $9000 via 02:6149; ends with 1 zero pad byte
WorldMapTiles_Overview:
	asset "WorldMapTiles_Overview"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 208 tiles; Wrinkly Refuge (save cave) background (02:6d30); ends with 1 zero pad byte
WrinklyRefugeTiles:
	asset "WrinklyRefugeTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 44 tiles; wooden frame with TIME ATTACK heading (05:574f); ends with 1 zero pad byte
TimeAttackMenuTiles:
	asset "TimeAttackMenuTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 122 tiles; K. Rool portrait screen opened by 00:0523 (03:76a7); ends with 2 zero pad bytes
KRoolPictureTiles:
	asset "KRoolPictureTiles"

; huffman tiles (00:3a55): count byte + MSB-first bitstream, 94 tiles; 103% trophy of the congratulations screen (05:5bbb); ends with 1 zero pad byte
TrophyTiles:
	asset "TrophyTiles"
IF _US || _PROTO

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; Sheepy Shop (02:6ecb)
SheepyShopTilemap:
	asset "SheepyShopTilemap"

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank1cGarbage:
	leftover $011a
ELIF _REVA

; bit-packed tilemap (00:3ab0): width, height, LSB-first bitstream, 20x18; Sheepy Shop (02:6ecb)
SheepyShopTilemap:
	asset "SheepyShopTilemap"

; unused end of bank: leftover non-zero bytes that differ between the US release and the US prototype
Bank1cGarbage:
	leftover $0118
ELIF _JPPROTO

Padding_1c:
	leftover $004d
ELIF _JP

Padding_1c:
	ds 77, $00
ENDC
