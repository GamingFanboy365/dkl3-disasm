; Songs: argument of PlayMusic, index into SongChannelPointers (bank $01). Level songs are
; named after the tileset they are used with. $1f-$2a are $0b-$16 without their intro.
DEF SONG_SILENCE                     EQU $00
DEF SONG_SILENCE_2                   EQU $01 ; never requested
DEF SONG_TITLE                       EQU $02
DEF SONG_FILE_SELECT                 EQU $03
DEF SONG_WORLD_MAP                   EQU $04
DEF SONG_BEAR_SHOP                   EQU $05
DEF SONG_BONUS_INTRO                 EQU $06
DEF SONG_BONUS_STAGE                 EQU $07
DEF SONG_SUCCESS                     EQU $08 ; jingle
DEF SONG_BONUS_FAILED                EQU $09 ; jingle
DEF SONG_SILENCE_3                   EQU $0a ; never requested
DEF SONG_STILT                       EQU $0b ; Red Wharf, Ford Knocks, Jetty Jitters
DEF SONG_RIVER                       EQU $0c ; Koco Channel, Riverbank Riot, Surface Tension
DEF SONG_MACHINE                     EQU $0d ; Karbine Kaos, Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard
DEF SONG_TREE                        EQU $0e ; Minky Mischief, Redwood Rampage, Simian Shimmy
DEF SONG_CLIFF                       EQU $0f ; Vertigo Verge, Rockface Chase, Clifftop Critters
DEF SONG_CORAL                       EQU $10 ; Seabed Shanty, Coral Quarrel, Deep Reef Grief
DEF SONG_MILL                        EQU $11 ; Total Rekoil, Liftshaft Lottery, Miller Instinct
DEF SONG_BLITZ                       EQU $12 ; Black Ice Blitz, Whiplash Dash
DEF SONG_JUNGLE                      EQU $13 ; Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble
DEF SONG_UNUSED_14                   EQU $14 ; never requested
DEF SONG_SNOW_AND_FALLS              EQU $15 ; Polar Pitfalls, Tundra Blunda, Rocketeer Rally, Footloose Falls, Rickety Rapids
DEF SONG_CAVE                        EQU $16 ; Stalagmite Frights, Haunted Hollows, Ghoulish Grotto, Ugly Ducting
DEF SONG_SILENCE_4                   EQU $17 ; never requested
DEF SONG_SILENCE_5                   EQU $18 ; never requested
DEF SONG_LIFE_LOST                   EQU $19 ; jingle
DEF SONG_LEVEL_EXIT                  EQU $1a ; jingle
DEF SONG_BOSS                        EQU $1b ; the six boss stages
DEF SONG_WRINKLY                     EQU $1c
DEF SONG_ENDING                      EQU $1d
DEF SONG_GAME_OVER                   EQU $1e
DEF SONG_SKIP_INTRO                  EQU $14 ; added to the header value once wSkipMusicIntro is set
