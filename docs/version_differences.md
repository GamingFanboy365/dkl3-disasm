# Differences between the five builds

This repository builds five versions of the game. This page lists what changed between them: first in short lists for players, then in detail with ROM addresses and source labels.

| Short name | Build | Version flags in the source |
|---|---|---|
| English prototype | English version older than v1.0 | `_PROTO`, `_ENGLISH` |
| v1.0 | English, version byte 0 | `_US`, `_ENGLISH` |
| v1.1 | English, version byte 1 | `_REVA`, `_ENGLISH` |
| Japanese prototype | Japanese version for the original Game Boy, named "Donkey Kong Land 2" | `_JPPROTO`, `_JAPANESE` |
| Game Boy Color release | the Japanese game for Game Boy Color only | `_JP`, `_JAPANESE` |

**How sure is each claim?** Every change below carries one of these marks.

- **Seen**: watched running in an emulator. Some of these runs used a temporary test copy that starts straight in a level or screen, or had values in memory changed by hand.
- **Data**: the decoded data of the ROMs was compared (maps, texts, pictures, tables). The change was not looked at in play.
- **Code**: read in the program only. The described effect follows from the code but was not watched.

The emulator used has no Super Game Boy support, so nothing about the Super Game Boy was seen running.

`python3 tools/check_differences.py` recomputes the main claims from the ROMs in a few seconds. `--list proto us` prints every single stage difference between two builds.

Addresses are written `bank:address`. When only one address is given it is the one in v1.0, unless the text names another build.

## The builds

| | English prototype | v1.0 | v1.1 | Japanese prototype | Game Boy Color release |
|---|---|---|---|---|---|
| Title in the header | `DONKEYKONGLAND 3` | `DONKEYKONGLAND 3` | `DONKEYKONGLAND 3` | `DONKEYKONGLAND 2` | `DONKEY KONG` + code `AD3J` |
| Size | 512 KiB | 512 KiB | 512 KiB | 512 KiB | 1 MiB |
| Color flag (`$0143`) | none | none | none | none | `$C0`, Color only |
| Super Game Boy flag (`$0146`) | `$03`, yes | `$03`, yes | `$03`, yes | `$03`, yes | `$00`, no |
| Cartridge type (`$0147`) | `$03`, MBC1 with battery | `$03` | `$03` | `$03` | `$1B`, MBC5 with battery |
| Publisher code (`$0144`) | bytes `$AD $3E`, not a valid code | `01` | `01` | `01` | `01` |
| Destination (`$014A`) | `$01`, outside Japan | `$01` | `$01` | `$00`, Japan | `$00`, Japan |
| Version byte (`$014C`) | 0 | 0 | 1 | 0 | 0 |

In the first four ROMs the title fills all 16 bytes, so its last character sits where the Color flag would be. That character is a digit, which does not count as a Color flag.

| Build | SHA-1 |
|---|---|
| English prototype | `9d17bc07bd3c48f8bb8a3315faf817d055417f53` |
| v1.0 | `a33f10194b5b228863c04abd0e65c7cc5d73fc3e` |
| v1.1 | `a6ce883727212e1afb45b48431a46cfbc6f7f6ef` |
| Japanese prototype | `af66548c1a96468dae76e61823e9a9fe439c227c` |
| Game Boy Color release | `55b133b739a5472d477336647cb9ec97b7fa85a2` |

The copyright screens read "1995-1997" in the first four builds and "1997,2000" in the Game Boy Color release (seen). Nintendo's [Japanese Game Boy product list](https://www.nintendo.co.jp/n02/dmg/index.html) gives 28 January 2000 for the Game Boy Color release.

## In short

### v1.0 to v1.1

- New title picture: "DONKEY KONG LAND" on one line with a large "III" below it.
- The end of Tundra Blunda is three blocks longer. In v1.0 the map simply stops at the last steel keg.
- The hollow ground under steep snow slopes was filled in.
- On an original Game Boy, the credits could be skipped entirely in v1.0. Fixed.
- Rolling into Arich during a swoop now hurts the player.
- A tie in Time Attack is now decided correctly to the hundredth of a second.

### English prototype to v1.0

- K. Rool's Last Stand now needs all 42 DK Coins as well as the six watches. The prototype asks for the watches only.
- Two levels lacked KONG letters in the prototype: Tropical Tightropes (N and G) and Kuchuka Karnage (O and G).
- 20 levels and 15 bonus stages were changed, mostly by moving or removing single enemies, barrels and bananas.
- Trees, one river wall and one factory block got corrected solid edges.
- The time to beat in the last Time Attack course went from 0:45 to 0:46.
- Four texts were reworded or tidied.
- Several small code fixes: Squawks's egg position, the Kong after a failed bonus stage, erased save files, the completion percentage.

### v1.1 to the Japanese versions

- All texts are Japanese and are typed out letter by letter with a new font. Most level names are new names, not translations.
- No level or bonus stage was changed.
- The moving tiles on the world map are gone.
- The Time Attack menu no longer shows the last time.
- The credits gained a section for the Japanese translation.

### Japanese prototype to the Game Boy Color release

- Full colour. The game no longer runs on an original Game Boy and shows a notice there instead.
- No Super Game Boy support.
- New name: "Donkey Kong GB: Dinky Kong & Dixie Kong" instead of "Donkey Kong Land 2".
- New title and logo screens.
- Four hints and several other lines were rewritten. K. Rool now says that the DK Coins are needed too.

## v1.0 to v1.1

| Change | v1.0 | v1.1 | Where | Checked |
|---|---|---|---|---|
| Title screen | "DONKEY KONG", then "LAND III" in small letters | "DONKEY KONG LAND" on one line, large "III" | `TitleScreenTiles` `14:55FA` / `14:55FB` (212 / 200 tiles), `TitleScreenTilemap` `1B:7A00` | Seen |
| Title colours on Super Game Boy | coloured area starts at row 7 | starts at row 8, to fit the new picture | `SGBAttributeMap_Title` `04:4748` | Data |
| End of Tundra Blunda | 215 blocks wide | 218 blocks wide | `Map_TundraBlunda` `17:59FF` | Seen |
| Ground under steep snow slopes | blocks `$33` and `$3E` are empty | the same blocks are solid | `MetatileProps_Snow` `10:6898` | Seen |
| Credits | may end at once | always play | `CreditsRollLoop` `05:6845`: `jp z` became `jp` | Seen |
| Arich's swoop | rolling into Arich is safe | rolling into Arich hurts | `ArichSwoop` `05:7BC8`: collision type 2 became 3 | Rule seen, fight only read |
| Time Attack tie | compares hundredths with a raw frame count | compares hundredths with hundredths | `SaveTimeAttackResult` `05:5B1B` | Code |

**Tundra Blunda.** The goal flag is at block 205 of the map; behind it are a Koin and a steel keg at block 214, the last column in v1.0. There the player is stopped by the edge of the map right at the keg. v1.1 adds two blocks of ground with a fence, then a drop in front of a cliff. Falling into that drop costs a life. The first 215 columns, all objects and the level header are identical.

**Snow slopes.** The two blocks are the filling just below a steep slope. They look like solid snow in both versions, and they are used in Black Ice Blitz, Polar Pitfalls, Tundra Blunda and both bonus stages of Polar Pitfalls. In a test in Polar Pitfalls the player was placed inside this filling and made to jump. In v1.0 the player sank one block deeper and stayed stuck in the ground; in v1.1 the player stopped at the higher block, or came back out on top of the slope. No natural way into the filling was found or searched for.

**Credits.** The roll starts with a short fade. When that fade ends, v1.0 checks a processor flag that no longer says what the code expects. On an original Game Boy, if the frame counter is even at that moment, the routine leaves the loop and the whole roll is over before a single line is shown. With an odd counter, or with the Super Game Boy setting, the roll plays normally. The test ran `RunCreditsRoll` on its own with each combination: v1.0 and the English prototype returned at once in this one case, v1.1 never did. The Japanese versions have new credit routines.

**Arich.** Collision type 2 hurts unless the player jumps on the enemy or rolls into it. Type 3 hurts unless the player jumps on it. This rule was seen by giving both types to a rolling player (`HandlePlayerCollision`). The fight itself was not played.

**What is not a change.** Many bytes differ without any effect in play. The table that unpacks pictures was rebuilt, so nearly every packed picture has different bytes and some start one byte later; unpacked, only the title picture differs. The unused space between the interrupt vectors and at the ends of banks holds different leftovers. Texts, sounds, objects and the Super Game Boy border are the same.

## English prototype to v1.0

### Rules and code

| Change | English prototype | v1.0 | Where | Checked |
|---|---|---|---|---|
| K. Rool's Last Stand | needs 6 watches | needs 6 watches and exactly 42 DK Coins | `WorldMapLoop_2` `02:5D11`, `ShowLostWorldScreen` `03:7694` | K. Rool's answer seen with 41 and 42 coins; entry only read |
| Time to beat, Tube course (Whiplash Dash) | 0:45.00 | 0:46.00 | `TimeAttackDefaultTimes` `05:5A46` (prototype `05:5A1D`) | Seen |
| Checking the Time Attack records | all files when the game starts | only the chosen file | `InitGame`, `FileSelect`; `ValidateAllTimeAttackSaves` `05:59DB`, `ValidateTimeAttackSaves` `05:59D4` | Code |
| Kong after losing a bonus stage or a hit there | always set back to the Kong that entered | set back only if the player is an animal | `PlayerFellOut` `00:0EA4`, `CountDownBonusTimer` `05:47F8`, `HurtPlayer` `05:514E` | Code |
| Squawks's egg | appears at the middle of the bird | appears 11 pixels further forward | `SquawksState_SpitEgg` `02:4205` | Code |
| Erasing a save file | the Time Attack record can still pass as valid | its check byte is made wrong on purpose, so it is rejected | `EraseSaveFile` `02:7E0A` | Code |
| Completion percentage | the Time Attack bonus is always added | added only when the rest is complete (97%) | `DrawCompletion` `03:7A35` | Code |
| Extra life balloon | plays four more frames before the puff | goes straight to the puff | `ExtraLifeBalloonUpdate`, `BalloonCollectAnim` `03:459A` (prototype `03:4587`) | Code |
| Bonus coin in bonus stages | can be taken while the stage is already ending | ignored once the end timer runs | `BonusStageCoinUpdate` `03:4A8E` | Code |
| Stage timer | digits cleared directly | full reset by a new routine | `InitWindowHud`, `ResetStageTimer` `05:4573` | Code |
| Menu screens | also clear three more variables | do not | `SetupMenuScreen` `00:3697` | Code |
| Nid | one status byte is left as it was | the byte is cleared when Nid appears; effect not known | `NidInit` in bank `$03` | Code |
| Kiddy and Dixie on the toboggan | hit box reaches 12 pixels to each side | 16 pixels to one side, 12 to the other | `SpriteHitboxes`, sprites `$77` and `$78`, `1F:54F2` and `1F:54F4`: `$33` became `$43` | Data |

### Texts

| Label | English prototype | v1.0 | Checked |
|---|---|---|---|
| `TextFinalNeedCoins` `03:783B` | DOUBLE OR NOTHING / WHAT DO YOU SAY ? / FIND SIX WATCHES / AND STAKE THEM / AGAINST MINE... | DOUBLE OR NOTHING / WHAT DO YOU SAY ? / COME BACK WITH SIX / WATCHES AND ALL / THE DK COINS... | Seen |
| `TextFinalReady` `03:789C` | SO, YOU HAVE FOUND / THE SIX WATCHES. / COME AND HAVE A GO / IF YOU THINK YOU'RE / TOUGH ENOUGH. | SO, YOU HAVE FOUND / ALL MY SECRETS. / COME AND HAVE A GO / IF YOU THINK YOU'RE / TOUGH ENOUGH. | Seen |
| `TextCardsTime` `02:7534` | AND IT ONLY TOOK / YOU XX SECONDS! | the XX is blank; the game writes the number there | Data |
| `Text_GameCompleted` `05:5C5A` | GAME COMPLETED ! | GAME COMPLETED! | Data |
| `CastRollScript` `05:6BAC` | KROOL | K.ROOL | Data |

### Solid edges of blocks

A block is 32 by 32 pixels and has a left and a right half. For each half the ROM stores a shape and some flags. The most common change is flag `$04`, which makes a floor one that can be jumped through from below.

| Table | Blocks changed | Used in | Checked |
|---|---|---|---|
| `MetatileProps_Tree` `10:704C` (prototype `10:701C`) | 30 blocks: mostly flag `$04` or its counterpart switched on or off. Blocks `$4A`, `$4D` and `$56` also got a new shape in one half | Minky Mischief, Redwood Rampage, Simian Shimmy, Arich Attack and tree bonus stages | Data |
| `MetatileProps_River` `10:6CB0` (prototype `10:6C80`) | block `$1E`: left half was empty, now has a shape | Koco Channel, Riverbank Riot, Surface Tension | Data |
| `MetatileProps_Machine` `10:7694` (prototype `10:7664`) | block `$3B`: left half has another shape (`$72` to `$90`) | the four factory levels | Data |

### Levels

Positions are blocks counted from the top left corner, starting at (0,0). All rows are **Data**. The two rows with a star were also **seen**, by starting both versions at that spot.

| Level | What v1.0 changed |
|---|---|
| Seabed Shanty | three barrel cannons moved: (49,55) to (50,55), and the pair (52,55), (53,4) replaced by (52,1), (52,4); 23 blocks redrawn around them |
| Total Rekoil | one banana removed at (47,46); 16 blocks |
| Liftshaft Lottery | letter G moved from (13,14) to (25,13) |
| Miller Instinct | three Bristles at (10,59), (12,43) and (14,43) move differently; 10 blocks |
| Riverbank Riot | 17 blocks |
| Polar Pitfalls | barrel cannon at (156,12) removed, the one at (151,12) set up differently |
| Ford Knocks | the extra life balloon at (131,7) removed, the one at (115,6) moved up one block; two bananas removed; two Sneeks and a Lurchin moved |
| Minky Mischief | Nid at (66,36) and four bananas next to it removed; a Minky moved up one block; 12 blocks |
| Redwood Rampage | Sneek at (36,23) removed; a Buzz moved down one block; 2 blocks |
| Simian Shimmy | bonus barrel moved from (19,4) to (17,4); Minky at (31,15) removed, another moved down two blocks; one banana fewer |
| Rockface Chase | Klasp at (18,15) removed |
| Footloose Falls | barrel cannon at (49,22) removed, the one at (49,24) aimed differently |
| Haunted Hollows | Lurchin at (35,39) removed; Koin and steel keg moved one block left; 34 blocks |
| Tropical Tightropes | letter N added at (164,3) in place of a banana bunch, letter G added at (218,1); one of four bear coins removed (224,6); goal flag, bonus barrel, Bazuka, ReKoil and several cannons near the end moved; 20 blocks |
| Karbine Kaos | one row taller (41 to 42); a third bear coin added at (11,3); Karbine, ReKoil, balloon and Squitter barrel moved; a "no animal" sign with no picture added at (61,20); three bananas removed |
| Bazuka Bombard | both bonus barrels moved, (15,44) to (11,43) and (57,14) to (54,14); two barrel cannons and five bananas removed; Karbine moved, with a changed setting; 61 blocks |
| Kuchuka Karnage * | letters G at (71,7) and O at (80,23) added where the prototype has bananas; N moved to (14,6); a Bazuka removed; a barrel cannon added at (77,10); goal flag and Koin moved |
| Barrel Boulevard * | four rows shorter (83 to 79), with everything below moved up; one Klasp removed; one Bristles changed; the prototype has a line at which falling is deadly (`$0A00`), v1.0 has none |
| Ugly Ducting | Buzz at (47,12) removed |
| Whiplash Dash | two barrel cannons added near the end, (191,9) and (194,9) |

Item totals that changed in levels:

| Level | Item | Prototype | v1.0 |
|---|---|---|---|
| Tropical Tightropes | KONG letters | 2 (K, O) | 4 |
| Kuchuka Karnage | KONG letters | 2 (K, N) | 4 |
| Tropical Tightropes | bear coins | 4 | 3 |
| Karbine Kaos | bear coins | 2 | 3 |
| Ford Knocks | extra life balloons | 3 | 2 |
| Tropical Tightropes | banana bunches | 2 | 1 |
| Tropical Tightropes | single bananas | 35 | 32 |
| Bazuka Bombard | single bananas | 102 | 97 |
| Minky Mischief | single bananas | 116 | 112 |
| Karbine Kaos | single bananas | 79 | 76 |
| Kuchuka Karnage | single bananas | 97 | 94 |
| Ford Knocks | single bananas | 75 | 73 |
| Total Rekoil | single bananas | 94 | 93 |
| Simian Shimmy | single bananas | 78 | 77 |
| Barrel Boulevard | single bananas | 150 | 151 |

The number of bonus barrels and Koins is the same in every level.

### Bonus stages

All rows are **Data**.

| Bonus stage | What v1.0 changed |
|---|---|
| Total Rekoil 1 | 21 to 23 blocks wide; bonus coin further right, Sneek changed |
| Surface Tension 2 | bonus coin from (3,9) to (1,9) |
| Polar Pitfalls 2 | 29 to 30 blocks wide; bonus coin one block further right |
| Ford Knocks 2 | rebuilt: 24 by 7 to 20 by 6 blocks, five Sneeks to four, and the number to defeat from 5 to 4 |
| Jetty Jitters 2 | nine stars moved three blocks left |
| Redwood Rampage 1 | one block |
| Vertigo Verge 1 | one of four Klasps removed, one moved; bonus coin moved |
| Vertigo Verge 2 | bonus coin moved one block; one block redrawn |
| Rockface Chase 1 | one Buzz moved |
| Footloose Falls 1 | one of four crumbling platforms removed; a booster barrel replaced by a barrel cannon |
| Stalagmite Frights 2 | bonus coin moved one block |
| Haunted Hollows 2 | 10 to 11 rows; the deadly line below moved from `$0160` to `$0180` |
| Jungle Jeopardy 2 | Bazuka moved from (24,4) to (32,4) and turned round |
| Bazuka Bombard 2 | one star removed (19 to 18) |
| Ugly Ducting 2 | one Buzz moved two blocks |

**What is not a change.** Other maps, such as Coral Quarrel or Red Wharf, have different bytes but give the same level: only the numbering of their object groups moved. The prototype fills unused space with counting patterns instead of leftovers. A number of jumps and calls are written in a longer form with the same result. The title screen, pictures, sprites, sound and credits (apart from the name above) are the same.

## v1.1 to the Japanese versions

Both Japanese versions contain all the v1.1 fixes, and all 120 stages (42 levels, 72 bonus stages, 6 warp rooms) decode to exactly the same maps, objects and headers as in v1.1 (**Data**).

| Change | English versions | Japanese versions | Where (Japanese prototype / Color release) | Checked |
|---|---|---|---|---|
| Text | capital letters, whole text at once | kana, some kanji, digits and letters from a 212-character font, one character at a time | printer `1F:5600`, texts from `1F:5C26`, level names from `1F:5804` | Language and font seen, typing effect read |
| World map | five tiles are animated | nothing moves | `AnimateWorldMap` `05:641A`; now `EmptyRoutine05` `05:483E` / `05:4910` | Seen |
| Time Attack menu | bottom line "LAST TIME" with the last result | no such line, although the word さいごのタイム ("last time") is still in the data | `TextTimeAttackCourses` | Seen |
| Bear's refusal | two texts, "SORRY CHIMPS…" and "UH-OH…" | one text | `TextNoCredit` `1F:61C1` | Data |
| Wrinkly's welcome | two texts | one; the tea line is gone | `TextWrinklyGreeting1` `1F:62B4` | Data |
| Bear on arrival | moves | stands still at first | `03:682E` | Code |
| File select headings | written with the letter font | stored as pictures (46 to 73 tiles) | `FileSelectTiles` `1C:597F` | Seen |
| Credits | one routine for cast and staff | two routines, Japanese cast names | `RunCastRoll_JP` `05:41DE` / `05:429F`, `RunStaffRoll_JP` `05:4053` / `05:4103` | Data |
| Translation staff | none | new section, see below | `StaffCreditsText_JP` `05:4370` / `05:4442` | Data |
| Unused routines | an unused multiplication routine is present | removed | bank `$00` | Code |

The bonus coins Bear asks for (8, 21, 32, 45, 60 and 77) and the button codes of the title screen are the same (**Data**).

The new credits section reads JAPANESE TRANSLATION: H.YAMAGAMI, K.NISHIMURA, E.KOBAYASHI, SUPER MARIO CLUB. The rest of the staff list matches the English one name for name.

### Level names

"Meaning" is a plain translation of the Japanese name. All names are **Data**; the map name コットントップみさき was also seen. Footloose Falls is given as in the Color release; the prototype writes き in kana.

| English | Japanese | Meaning |
|---|---|---|
| Cape Codswallop | コットントップみさき | Cotton Top Cape |
| Seabed Shanty | バッザーの湖 | Bazza's Lake |
| Coral Quarrel | サンゴの森 | Coral Forest |
| Deep Reef Grief | 湖のめいろ | Lake Maze |
| Red Wharf | 赤いふなつきば | Red Dock |
| Ford Knocks | フォードノックス | Ford Knocks |
| Jetty Jitters | クラスプロープ | Klasp Rope |
| Total Rekoil | トータルリコイル | Total Recoil |
| Liftshaft Lottery | 命がけのリフト | Lift at the Risk of Your Life |
| Miller Instinct | スコークスのすいしゃごや | Squawks's Water Mill |
| Koco Channel | ココのすいろ | Koco's Waterway |
| Riverbank Riot | かわべの大あばれ | Riverside Rampage |
| Surface Tension | ひょうめんのドキドキ | Thrills at the Surface |
| Black Ice Blitz | とめられない とまらない | Can't Stop It, Won't Stop |
| Polar Pitfalls | ゆきやまのおとし穴 | Pitfalls of the Snowy Mountain |
| Tundra Blunda | レンギンのにわ | Lemguin's Garden |
| Minky Mischief | ミンキーのいたずら | Minky's Mischief |
| Redwood Rampage | レッドウッドで大あばれ | Rampage in the Redwoods |
| Simian Shimmy | 木のぼり大さくせん | The Great Tree-Climbing Plan |
| Vertigo Verge | クラクラがけっぷち | Dizzy Cliff Edge |
| Rockface Chase | 雨のロッククライミング | Rock Climbing in the Rain |
| Clifftop Critters | クリフトップ クリターズ | Clifftop Critters |
| Rocketeer Rally | タルでたきのぼり | Up the Waterfall by Barrel |
| Footloose Falls | 足元に気をつけろ | Watch Your Step |
| Rickety Rapids | ながれに気をつけろ | Watch Out for the Current |
| Stalagmite Frights | おばけタルのどうくつ | Cave of the Ghost Barrels |
| Haunted Hollows | あんこくのしょうにゅうどう | Pitch-Dark Dripstone Cave |
| Ghoulish Grotto | ぶきみなどうくつ | Eerie Cave |
| Jungle Jeopardy | きけんなジャングル | Dangerous Jungle |
| Tropical Tightropes | とこなつのタイトロープ | Tightrope of Endless Summer |
| Rainforest Rumble | エリーといっしょ | Together with Ellie |
| Karbine Kaos | ファイアーボール カービン | Fireball Karbine |
| Bazuka Bombard | タルタルパニック | Barrel Barrel Panic |
| Kuchuka Karnage | クチャカのぎゃくしゅう | Kuchuka Strikes Back |
| Barrel Boulevard | タルストリート | Barrel Street |
| Ugly Ducting | ブリキ山のちかすいろ | Underground Waterway of Tin Mountain |
| Whiplash Dash | ダクトコースター | Duct Coaster |
| Barbos's Bastion | みさきのばんにん バーボス | Guardian of the Cape, Barbos |
| Bleak Magic | ゆきのかいじん ブリーク | Snow Phantom, Bleak |
| Arich Attack | どくグモ アリック | Poison Spider, Arich |
| Krazy Kaos | ふくしゅうのマシン カオス | Machine of Revenge, Kaos |
| K. Rool Duel | たいけつ!!クルール | Showdown!! K. Rool |
| K. Rool's Last Stand | さいごのたいけつ!!クルール | Final Showdown!! K. Rool |
| Primate Plains | クレミス大へいげん | Great Plains of Kremis |
| Blackforest Plateau | クレムウッドの森 | Kremwood Forest |
| Great Ape Lakes | オランガタンガ湖 | Lake Orangatanga |
| Tin Can Valley | ブリキのけいこく | Tin Valley |
| The Lost World | ロストワールド | Lost World |
| Sheepy Shop | クマさんのお店 | Mr. Bear's Shop |
| Wrinkly Refuge | リンクリーのかくれが | Wrinkly's Hideaway |

### Bear's hints

The Japanese texts are from the Color release. Rows with a star read differently in the prototype; see the last chapter. All rows are **Data**.

| Level | English hint | Japanese hint | Meaning |
|---|---|---|---|
| Total Rekoil | Go to the left and jump into the air | 左に行って ジャンプするんだ | Go left and jump |
| Koco Channel | Find Squitter and head to the left | スクイッターをみつけて 左に向かえ | Find Squitter and head left |
| Coral Quarrel | Below the letter O is the way to go | Oの文字の下を 行け | Go below the letter O |
| Miller Instinct | Move away to the right from Koin | コインからはなれて 右に行け | Move away from Koin and go right |
| Tundra Blunda | From the start go to the left | スタートから 左に行け | From the start, go left |
| Surface Tension * | Drop down before you spell KO | Oをとるまえに おちろ | Drop down before you take the O |
| Deep Reef Grief | Take a right at the letter O | Oの文字のところを 右にまがれ | Turn right at the letter O |
| Karbine Kaos * | You will need help with this one | スクイッターで 上にいけ | Go up with Squitter |
| Rickety Rapids * | Take the fall before you see stars | ほしがみえるまえに おちろ | Drop down before you see stars |
| Clifftop Critters | Find the G and head to the left | Gをみつけて 左に向かえ | Find the G and head left |
| Whiplash Dash * | Go beyond what you first see | コイン1つで まんぞくするな | Don't be satisfied with one coin |
| Haunted Hollows | Look above Krusha's head | クルーシャのあたまの 上をみろ | Look above Krusha's head |

## Japanese prototype to the Game Boy Color release

### Hardware, screens and code

| Change | Japanese prototype | Game Boy Color release | Where (Color release) | Checked |
|---|---|---|---|---|
| Colour | four shades of grey | full colour for levels, sprites, maps and menus | `LevelPalettePointers` `10:4B39`, screen colours in banks `$21` and `$22`, sprite colours `06:7EA0` | Seen |
| Original Game Boy | runs | shows only a notice | `ShowGBCOnlyScreen` `23:6C47` | Seen |
| Super Game Boy | border and colours | removed; bank `$04`, which held them, is empty | header, bank `$04` | Data |
| Processor speed | normal | double | `22:777A` | Code |
| First screen | "DONKEY KONG LAND 2, 1995-1997 NINTENDO" | "1997,2000 Nintendo. Game by Rare." and "DONKEYKONG GB DINKYKONG & DIXIEYKONG", spelled that way | bank `$24` (code at `24:5845`); prototype `Text_Copyright1` `05:68CF` | Seen |
| Title | "DONKEY KONG LAND 2" in English letters | ドンキーコングGB ディンキーコング&ディクシーコング | bank `$23` (code at `23:6CEB`) | Seen |
| Old title picture | in use | still in the ROM, never shown | `OldTitleTiles` `14:52B1`, `OldTitleTilemap` `1B:79FF` | Data |
| Fades | grey steps | cut to a white palette | bank `$00`, from `00:3800` | Code |
| Water line | shading change | colour change below the line, in Haunted Hollows and Ugly Ducting | `StatInterruptHandler` in bank `$00` | Code |
| Kaos | no upper limit in the hit check | the check ignores values of 3 and more | `KaosCheckHit` `05:7378` | Code |
| New game | the flags of the Lost World gate are kept | cleared when play starts | `InitPlaySession` `05:69EE` | Code |
| Time Attack menu | cursor flashes, music continues on leaving | no flashing, music stops | `TimeAttackMenu` `05:5EA8` | Code |
| Sound setup | also routes the unused cartridge sound input | does not; the volume is the same | `PlayMusic` `00:382A` | Code |
| Catch-up when the game is slow | from screen line `$20` | from screen line `$08` | `RunCatchUpFrame` in bank `$00` | Code |
| Unused space | leftovers | zeros; banks `$25` to `$3F` are empty | whole ROM | Data |

The notice on an original Game Boy reads:

> ドンキーコングGB ディンキーコング&ディクシーコング
> このカートリッジは ゲームボーイカラーせんようです
> ゲームボーイカラーで しようしてください

"Donkey Kong GB: Dinky Kong & Dixie Kong. This cartridge is for Game Boy Color only. Please use it with a Game Boy Color." The picture below shows Dixie and Kiddy, who is called Dinky in Japan.

The colour data also has 17 screen colour maps and palettes that nothing was found to use (**Code**).

### Texts

Marked "Seen" where the text was watched; the others are **Data**. Addresses are those of the Color release.

| Label | Prototype | Color release |
|---|---|---|
| `Name_FootlooseFalls` `1F:59E9` | 足元にきをつけろ | 足元に気をつけろ: same words, 気 now in kanji |
| `TextPlayAgain` `1F:5CBE` | プレーできるよ "you can play" | プレイできるよ: same meaning, other spelling |
| `HintSurfaceTension` `1F:5EBC` | KOをかくまえに おちろ "Drop down before you write KO" | Oをとるまえに おちろ "Drop down before you take the O" |
| `HintKarbineKaos` `1F:5F14` | これはちょっと むずかしいよ "This one is a bit difficult" | スクイッターで 上にいけ "Go up with Squitter" |
| `HintRicketyRapids` `1F:5F49` | ほしがみえるまえに ころべ "Fall over before you see stars" | ほしがみえるまえに おちろ "Drop down before you see stars" |
| `HintWhiplashDash` `1F:5FAB` | さいしょに目にするものの もっと先にむかえ "Go further than what you see first" | コイン1つで まんぞくするな "Don't be satisfied with one coin" |
| `TextSellTeleport` `1F:60CF` | コイン5枚でしんテレポートの… "for 5 coins, a test drive of the new teleport" | コイン5枚でテレポートの…: "new" dropped |
| `TextKRoolWatches` `1F:625E` | でもおれのタイムにはかてないけどね "but you can't beat my time, you know" | おれのタイムにはかてないだろうがな "though I doubt you can beat my time" |
| `TextLostWorldGate2` `1F:63BA` | つかまえられるもんなら、つかまえてみな "Catch me if you can" | たどりつけるもんなら、たどりついてみな "Reach me if you can" |
| `TextLostWorldGate3` `1F:6421` (seen) | 時計を6こみつけて、おれとしょうぶしな "Find six watches and fight me" | 時計6ことDKコインをぜんぶもってきたのか それならおれがあいてしてやるぜ "So you brought six watches and all the DK Coins? Then I'll take you on" |
| `TextLostWorldGate4` `1F:646E` (seen) | 時計を6こみつけたのだな… "So you found six watches…" | 時計6ことDKコインをぜんぶみつけたな… "So you found six watches and all the DK Coins…" |

Two points about K. Rool's Last Stand:

- The prototype's text mentions only the watches, like the English prototype, but its code already wants the 42 DK Coins as well. With 41 coins and six watches K. Rool still says "find six watches" (seen).
- In the Color release, `TextLostWorldGate3` is the answer shown while something is still **missing**, yet it is worded as if the player had brought everything (seen with 41 coins and with five watches).

The staff list and cast names are the same in both Japanese versions.
