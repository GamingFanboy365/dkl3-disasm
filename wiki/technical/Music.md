# Music (technical)

<!-- categories: Technical, Game -->

The ROM holds the **music** as 43 table entries of four channels each. This page lists all of them. How a channel is stored and played is on [Sound engine](Sound_Engine.md); a list for players is on [Music](../casual/Music.md).

<!-- infobox -->
| Music | |
|---|---|
| Start a song | `PlayMusic`, `00:39e7`, song number in A |
| Tempos | `SongTempos`, `01:4d71`, 1 byte each |
| Channels | `SongChannelPointers`, `01:4d9c`, 8 bytes each |
| Constants | `include/constants/songs.inc` |

## Which song a stage plays

The fifth byte of a [level header](Level_Format.md) is the song number. When the same level is loaded again, `LoadStage` adds `$14` to it. The numbers `$1F` to `$2A` are the songs `$0B` to `$16` without their intro. All bonus headers hold `$F3`; plus `$14` this is `$07` in one byte, because `wMusicOffsetFlag` is always set there.

The boss song `$1B` becomes `$2F`, which lies past the end of the tempo table. That is why boss music is slower on a second try. See [Glitches](Glitches.md).

## Songs

The songs have no names in the ROM. A tempo of t gives t/256 ticks per frame. The addresses are in bank `01`: pulse 1, pulse 2, wave, noise.

| Song | Used for | Tempo | Channels |
|--:|---|--:|---|
| `$00` | Silence | `$01` | `47e2` `47e2` `47e2` `47e2` |
| `$01` | Silence, never requested | `$01` | `47e2` `47e2` `47e2` `47e2` |
| `$02` | Title screen, Time Attack menu | `$A9` | `5a56` `5b66` `5b6e` `5c17` |
| `$03` | File select | `$C0` | `570f` `57a8` `57ea` `5856` |
| `$04` | World map | `$E0` | `5f6d` `5fe9` `603d` `6099` |
| `$05` | Bear's shop and K. Rool's farewell | `$A0` | `58cd` `5997` `59a4` `5a02` |
| `$06` | Picture before a bonus stage | `$AC` | `7ac4` `7af8` `7b26` `7b56` |
| `$07` | All bonus stages and warp rooms | `$CC` | `7b80` `7d08` `7d65` `7ddf` |
| `$08` | Jingle: bonus stage or card game won | `$96` | `6bec` `6c09` `6c1e` `6c3a` |
| `$09` | Jingle: bonus stage or card game lost | `$DE` | `6c65` `6c7f` `6c88` `6c9b` |
| `$0A` | Silence, never requested | `$7D` | `47e2` `47e2` `47e2` `47e2` |
| `$0B` | Red Wharf, Ford Knocks, Jetty Jitters | `$D5` | `4fe5` `4f1f` `514d` `5294` |
| `$0C` | Koco Channel, Riverbank Riot, Surface Tension | `$B0` | `5c65` `5da3` `5e0f` `5f2a` |
| `$0D` | Karbine Kaos, Bazuka Bombard, Kuchuka Karnage, Barrel Boulevard | `$92` | `61b9` `625a` `62b7` `6347` |
| `$0E` | Minky Mischief, Redwood Rampage, Simian Shimmy | `$B0` | `6406` `636a` `6459` `6479` |
| `$0F` | Vertigo Verge, Rockface Chase, Clifftop Critters | `$88` | `64ea` `6596` `65f5` `6687` |
| `$10` | Seabed Shanty, Coral Quarrel, Deep Reef Grief | `$A8` | `671b` `67bb` `6854` `68a2` |
| `$11` | Total Rekoil, Liftshaft Lottery, Miller Instinct | `$9D` | `52e0` `548f` `554b` `5614` |
| `$12` | Black Ice Blitz, Whiplash Dash | `$C0` | `68e8` `6a2f` `6a8b` `6aed` |
| `$13` | Jungle Jeopardy, Tropical Tightropes, Rainforest Rumble | `$A0` | `710d` `7213` `72d0` `7369` |
| `$14` | Never requested | `$B0` | `73d0` `74be` `7500` `75be` |
| `$15` | Polar Pitfalls, Tundra Blunda, Rocketeer Rally, Footloose Falls, Rickety Rapids | `$D4` | `7645` `771a` `779a` `7855` |
| `$16` | Stalagmite Frights, Haunted Hollows, Ghoulish Grotto, Ugly Ducting | `$F0` | `78b9` `79f4` `7a38` `7a61` |
| `$17` | Silence, never requested | `$F0` | `47e2` `47e2` `47e2` `47e2` |
| `$18` | Silence, never requested | `$FA` | `47e2` `47e2` `47e2` `47e2` |
| `$19` | Jingle: life lost | `$FE` | `5646` `5677` `5693` `56bb` |
| `$1A` | Jingle: level finished, boss beaten | `$D8` | `6b5b` `6b89` `6b92` `6bc4` |
| `$1B` | The six boss stages | `$E8` | `6e4a` `6f51` `6f90` `703c` |
| `$1C` | Wrinkly Refuge | `$A5` | `610c` `613b` `616a` `61a8` |
| `$1D` | Credits, card game, Lost World gate, trophy screen | `$B0` | `6caf` `6d76` `6ddb` `6e33` |
| `$1E` | Game over | `$BC` | `6b0c` `6b46` `6b4e` `6b5a` |
| `$1F` | `$0B` without its intro | `$D5` | `4feb` `4f2b` `5159` `52a3` |
| `$20` | `$0C` without its intro | `$B0` | `5c69` `5da8` `5e17` `5f2a` |
| `$21` | `$0D` without its intro | `$92` | `61bd` `625d` `62c3` `6347` |
| `$22` | `$0E` without its intro | `$B0` | `6409` `636e` `6461` `647d` |
| `$23` | `$0F` without its intro | `$88` | `64ef` `659b` `6600` `668b` |
| `$24` | `$10` without its intro | `$A8` | `671f` `67c2` `6856` `68b6` |
| `$25` | `$11` without its intro | `$9D` | `52ea` `5499` `554f` `5614` |
| `$26` | `$12` without its intro | `$C0` | `68f6` `6a35` `6a91` `6b00` |
| `$27` | `$13` without its intro | `$A0` | `7115` `7215` `72d2` `736c` |
| `$28` | `$14` without its intro; never requested | `$B0` | `73d7` `74c3` `751e` `75c1` |
| `$29` | `$15` without its intro | `$D4` | `76b2` `7778` `77e1` `7858` |
| `$2A` | `$16` without its intro | `$F0` | `78c8` `7a10` `7a3b` `7a6d` |
| `$2F` | Boss stages from the second try on | `$E2` | `6e4a` `6f51` `6f90` `703c` |

Entries `$2B` to `$2E` have empty pointers and no tempo.

## Unused songs

| Address | Copied to | Channels |
|---|---|---|
| `1c:4000` | `$D000` | `d000` `d13c` `d197` `d1f8` |
| `1c:4240` | `$D240` | `d240` `d2fe` `d379` `d40b` |
| `1c:4497` | `$D497` | `d497` `d517` `d59a` `d612` |
| `1c:4649` | `$D649` | `d649` `d741` `d7ce` `d82b` |
| `1c:4864` | `$D864` | `d864` `d8f4` `d962` `da07` |

`LoadMusicData` (`00:378a`) copies this block to `$D000` before boss fights, bonus stages, the credits and a few other screens. The pointers in it are made for that place. No table entry leads to them, and no tempo is stored. Song `$14` and its version `$28` are complete but never requested.

## Differences between versions

All five builds hold the same songs, tempos and pointers at the same addresses.

## Listings

`python3 tools/extract_assets.py --only sound us` writes every song as a text listing and as a MIDI file.

## See also

- [Music](../casual/Music.md)
- [Sound engine](Sound_Engine.md)
- [Unused content](Unused_Content.md)
