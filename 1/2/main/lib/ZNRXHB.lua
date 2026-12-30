-- ZNRXHB — A1
-- ID de ton icône (logo de l'application uniquement ; vide = lettre Z)
local ICON_ID = "127834571883834"

------------------------------------------------------------------------------
-- CATALOGUE DES PARTITIONS (nom, BPM, fichier, alias, catégories)
------------------------------------------------------------------------------
local KATALOG = {
    { n = "INTERSTELLAR", b = 80, f = "INTERSTELLAR", a = {"hans zimmer", "cinematic", "movie", "popular"}, c = {"epic", "beautiful", "movies/tv"} },
    { n = "RUSH E", b = 160, f = "RUSH_E", a = {"sheet music boss"}, c = {"memes"} },
    { n = "GOLDEN HOUR", b = 96, f = "GOLDEN_HOUR", a = {"jvke"}, c = {"beautiful", "best"} },
    { n = "CUPID", b = 120, f = "CUPID", a = {"love"}, c = {"pop/hiphop"} },
    { n = "RAT DANCE", b = 120, f = "RAT_DANCE", a = {"chess"}, c = {"memes"} },
    { n = "RUNAWAY", b = 160, f = "RUNAWAY", a = {"kanye", "popular", "rap", "hip"}, c = {"pop/hiphop"} },
    { n = "YOUR REALITY", b = 105, f = "YOUR_REALITY", a = {"ddlc", "doki doki literature club"}, c = {"video games", "beautiful", "best", "ddlc"} },
    { n = "ANOTHER LOVE", b = 123, f = "ANOTHER_LOVE", a = {"sad, love"}, c = {"sad", "best", "epic", "beautiful", "pop/hiphop"} },
    { n = "FINAL DUET", b = 84, f = "FINAL_DUET", a = {"omori"}, c = {"video games", "omori"} },
    { n = "EXPERIENCE", b = 92, f = "EXPERIENCE", a = {}, c = {"epic", "best", "beautiful"} },
    { n = "CAN YOU HEAR THE MUSIC", b = 75, f = "CAN_YOU_HEAR", a = {"oppenheimer", "popular"}, c = {"epic", "movies/tv"} },
    { n = "MERRY-GO-ROUND OF LIFE", b = 156, f = "HOWLS_MOVING_CASTLE", a = {"howl's moving castle", "merry-go-round", "ghibli"}, c = {"anime/jpop", "beautiful", "movies/tv"} },
    { n = "YOUNG GIRL A", b = 130, f = "YOUNG_GIRL_A", a = {"siinamota", "vocaloid"}, c = {"anime/jpop", "sad", "beautiful", "best"} },
    { n = "ARIA MATH", b = 84, f = "ARIA_MATH", a = {"c418"}, c = {"video games", "minecraft", "beautiful"} },
    { n = "ALL MY FELLAS", b = 160, f = "ALL_MY_FELLAS", a = {}, c = {"memes"} },
    { n = "THICK OF IT", b = 146, f = "THICK_OF_IT", a = {"nigga", "ksi", "shit", "popular"}, c = {"memes"} },
    { n = "IF I AM WITH YOU", b = 82, f = "IF_I_AM_WITH_YOU", a = {"jjk", "jujutsu kaisen", "hollow purple", "the honored one", "gojo satoru", "premature death"}, c = {"anime/jpop", "best", "beautiful", "peak", "movies/tv"} },
    { n = "CRADLES", b = 158, f = "CRADLES", a = {"ncs", "no copyright sounds", "sub urban"}, c = {"electronic"} },
    { n = "IDOL", b = 166, f = "IDOL", a = {"oshi no ko", "yoasobi"}, c = {"anime/jpop", "best", "movies/tv"} },
    { n = "RIVER FLOWS IN YOU", b = 137, f = "RIVER_FLOWS_IN_YOU", a = {}, c = {"sad"} },
    { n = "NOCTURNE OP. 9 NO. 2", b = 62, f = "NOCTURNE", a = {"frederic chopin"}, c = {"classical", "best"} },
    { n = "ISABELLA'S LULLABY", b = 112, f = "ISABELLAS_LULLABY", a = {}, c = {"video games"} },
    { n = "GIORNO'S THEME", b = 135, f = "GIORNO", a = {"giornos theme", "jojo's bizarre adventure"}, c = {"anime/jpop", "memes", "movies/tv"} },
    { n = "NEVER GONNA GIVE YOU UP", b = 113, f = "GIVE_UP", a = {"rick astley", "rickroll", "rick roll"}, c = {"memes", "pop/hiphop"} },
    { n = "UNRAVEL", b = 135, f = "UNRAVEL", a = {"tokyo ghoul"}, c = {"anime/jpop", "beautiful", "movies/tv"} },
    { n = "ETUDE OP. 25 NO. 11 (WINTER WIND)", b = 48, f = "WINTER_WIND", a = {"frederic chopin"}, c = {"classical"} },
    { n = "SWEATER WEATHER", b = 124, f = "SWEATER_WEATHER", a = {"the neighbourhood", "love", "popular"}, c = {"sad"} },
    { n = "VIVA LA VIDA", b = 138, f = "VIVA_LA_VIDA", a = {"coldplay"}, c = {"epic", "beautiful", "best", "peak"} },
    { n = "MOONLIGHT SONATA - THIRD MOVEMENT", b = 163, f = "WHAT_THE_FUCKK", a = {"ludwig van beethoven"}, c = {"classical", "best", "peak"} },
    { n = "NEVER MEANT TO BELONG", b = 66, f = "NEVER_MEANT", a = {"bleach"}, c = {"anime/jpop", "movies/tv"} },
    { n = "AVENGERS (EPIC COVER)", b = 120, f = "AVENGERS", a = {"movie", "hard"}, c = {"epic", "best", "movies/tv"} },
    { n = "BEETHOVEN VIRUS", b = 162, f = "BEETHOVEN_VIRUS", a = {"ludwig van beethoven"}, c = {"classical", "electronic", "best", "peak"} },
    { n = "LA CAMPANELLA", b = 107, f = "LA_CAMPANELLA", a = {"etude", "franz liszt"}, c = {"classical", "best", "peak", "beautiful"} },
    { n = "KEROSENE", b = 116, f = "KEROSENE", a = {"popular"}, c = {"electronic"} },
    { n = "RACING INTO THE NIGHT", b = 129, f = "RACING_INTO", a = {"yoasobi"}, c = {"anime/jpop", "best", "beautiful"} },
    { n = "I WILL SURVIVE", b = 80, f = "SURVIVE", a = {}, c = {"pop/hiphop", "best"} },
    { n = "MEGALOVANIA", b = 120, f = "MEGALOVANIA", a = {"popular"}, c = {"video games", "undertale", "memes"} },
    { n = "COCONUT MALL !!", b = 132, f = "COCONUT", a = {"mario kart"}, c = {"video games", "nintendo"} },
    { n = "FADED", b = 90, f = "FADED", a = {"ncs", "alan walker", "no copyright sounds"}, c = {"electronic", "sad"} },
    { n = "SOLAS", b = 120, f = "SOLAS", a = {"sad"}, c = {"beautiful"} },
    { n = "MARRIED LIFE", b = 83, f = "MARRIED", a = {"movie", "up theme"}, c = {"sad", "movies/tv"} },
    { n = "BAD PIGGIES", b = 156, f = "BAD_PIGGIES", a = {"angry birds"}, c = {"video games"} },
    { n = "ASGORE", b = 115, f = "ASGORE", a = {"toby fox"}, c = {"video games", "undertale"} },
    { n = "CARELESS WHISPER", b = 153, f = "CARELESS", a = {}, c = {"memes"} },
    { n = "I WANT IT THAT WAY", b = 122, f = "I_WANT", a = {"backstreet boys"}, c = {"pop/hiphop", "rock"} },
    { n = "IM STILL STANDING", b = 177, f = "IM_STILL", a = {"sing", "elton john"}, c = {"best", "rock", "movies/tv"} },
    { n = "HELLO X I LOVE YOU", b = 105, f = "HELLO", a = {"omfg"}, c = {"electronic"} },
    { n = "BAD APPLE!!", b = 138, f = "BAD_APPLE", a = {}, c = {"anime/jpop"} },
    { n = "FROM THE START", b = 82, f = "FR", a = {"laufey", "love", "popular"}, c = {"beautiful"} },
    { n = "DIE WITH A SMILE", b = 76, f = "DIE_WITH", a = {"lady gaga", "bruno mars"}, c = {"pop/hiphop", "sad", "beautiful", "best", "peak"} },
    { n = "FALLEN DOWN", b = 110, f = "FALLEN_DOWN", a = {}, c = {"video games", "undertale", "beautiful"} },
    { n = "AN ENIGMATIC ENCOUNTER", b = 50, f = "ENIGMATIC", a = {"undertale last breath", "toby fox"}, c = {"video games", "undertale", "best"} },
    { n = "DEATH WALTZ (WARNING)", b = 210, f = "DEATH_WALTZ", a = {}, c = {} },
    { n = "MIKU", b = 135, f = "MIKU", a = {"vocaloid"}, c = {"anime/jpop"} },
    { n = "A THOUSAND MILES", b = 100, f = "A_THOUSAND", a = {"popular"}, c = {"pop/hiphop"} },
    { n = "DANCE OF THE SUGAR PLUM FAIRY", b = 70, f = "SUGAR_PLUM", a = {"christmas", "hard"}, c = {"classical", "seasonal"} },
    { n = "AT THE SPEED OF LIGHT", b = 162, f = "SPEED_OF", a = {"gd", "bloodbath", "bloodlust"}, c = {"video games", "electronic", "epic", "best", "geometry dash"} },
    { n = "WET HANDS", b = 74, f = "WET_HANDS", a = {"c418"}, c = {"video games", "minecraft", "beautiful"} },
    { n = "SWEDEN", b = 44, f = "SWEDEN", a = {"c418"}, c = {"video games", "minecraft"} },
    { n = "SUBWOOFER LULLABY", b = 76, f = "SUBWOOFER", a = {"c418"}, c = {"video games", "minecraft"} },
    { n = "MICE ON VENUS", b = 56, f = "MICE_ON", a = {"c418"}, c = {"video games", "minecraft", "sad"} },
    { n = "DRY HANDS", b = 90, f = "DRY_HANDS", a = {"c418"}, c = {"video games", "minecraft", "beautiful"} },
    { n = "HAGGSTORM", b = 102, f = "HAGGSTORM", a = {"c418"}, c = {"video games", "minecraft"} },
    { n = "LIVING MICE", b = 74, f = "LIVING_MICE", a = {"c418"}, c = {"video games", "minecraft"} },
    { n = "KEY", b = 70, f = "KEY", a = {"c418"}, c = {"video games", "minecraft", "beautiful"} },
    { n = "MOOG CITY", b = 116, f = "MOOG_CITY", a = {"c418"}, c = {"video games", "minecraft", "beautiful", "best"} },
    { n = "MINECRAFT", b = 106, f = "MINECRAFT", a = {"c418"}, c = {"video games", "minecraft"} },
    { n = "UNDERTALE", b = 100, f = "UNDERTALE", a = {}, c = {"video games", "undertale", "best", "epic"} },
    { n = "HOPES AND DREAMS", b = 170, f = "HOPES_DREAMS", a = {"asriel"}, c = {"video games", "undertale", "best", "epic", "peak"} },
    { n = "NYEH HEH HEH!", b = 150, f = "NYEH", a = {"papyrus"}, c = {"video games", "undertale", "best"} },
    { n = "SPIDER DANCE", b = 115, f = "SPIDER_DANCE", a = {"muffet", "toby fox"}, c = {"video games", "undertale"} },
    { n = "HEARTACHE", b = 160, f = "HEARTACHE", a = {}, c = {"video games", "undertale"} },
    { n = "BATTLE AGAINST A TRUE HERO", b = 150, f = "BATTLE_AGAINST", a = {}, c = {"video games", "undertale"} },
    { n = "HIS THEME", b = 90, f = "HIS_THEME", a = {}, c = {"video games", "undertale"} },
    { n = "SNOWY", b = 120, f = "SNOWY", a = {}, c = {"video games", "undertale"} },
    { n = "SPEAR OF JUSTICE", b = 130, f = "SPEAR_OF", a = {}, c = {"video games", "undertale", "best"} },
    { n = "DOG SONG", b = 230, f = "DOG_SONG", a = {}, c = {"video games", "undertale"} },
    { n = "ONCE UPON A TIME", b = 65, f = "ONCE_UPON", a = {}, c = {"video games", "undertale"} },
    { n = "NOT A SLACKER ANYMORE", b = 145, f = "NOT_A_SLACKER", a = {}, c = {"video games", "undertale"} },
    { n = "SHOP", b = 77, f = "SHOP", a = {}, c = {"video games", "undertale"} },
    { n = "FINALE", b = 190, f = "FINALE", a = {"toby fox", "flowey"}, c = {"video games", "undertale"} },
    { n = "BY YOUR SIDE", b = 88, f = "BY_YOUR_SIDE", a = {}, c = {"video games", "omori"} },
    { n = "WORLDS END VALENTINE", b = 152, f = "WORLDS_END", a = {"omori"}, c = {"video games", "omori", "best"} },
    { n = "LOST LIBRARY", b = 62, f = "LOST_LIBRARY", a = {"omori"}, c = {"video games", "omori"} },
    { n = "BREADY, SET, GO!", b = 160, f = "BREADY", a = {}, c = {"video games", "omori", "best"} },
    { n = "IT MEANS EVERYTHING", b = 96, f = "IT_MEANS", a = {}, c = {"video games", "omori"} },
    { n = "UNDERWATER PROM QUEENS", b = 160, f = "UNDERWATER", a = {"omori"}, c = {"video games", "omori"} },
    { n = "WHERE WE PLAYED", b = 96, f = "WHERE_WE", a = {"omori"}, c = {"video games", "omori"} },
    { n = "MARI BOSS FIGHT", b = 169, f = "MARI_BOSS", a = {"omori"}, c = {"video games", "omori"} },
    { n = "GOOD MORNING (OMORI)", b = 90, f = "GOOD_MORNING", a = {"omori"}, c = {"video games", "omori"} },
    { n = "FUR ELISE", b = 72, f = "FUR_ELISE", a = {"ludwig van beethoven", "classical"}, c = {"classical"} },
    { n = "MOONLIGHT SONATA - FIRST MOVEMENT", b = 51, f = "MOONLIGHT", a = {"ludwig van beethoven"}, c = {"classical"} },
    { n = "FANTAISIE IMPROMPTU", b = 168, f = "FANTAISIE", a = {"frederic chopin"}, c = {"classical"} },
    { n = "DROWNING LOVE", b = 112, f = "DROWNING_LOVE", a = {"chasing kou"}, c = {"beautiful", "sad", "best", "peak", "movies/tv"} },
    { n = "CANON IN D", b = 100, f = "CANON_D", a = {}, c = {"classical"} },
    { n = "FREEDOM DIVE", b = 220, f = "FREEDOM_DIVE", a = {"xi"}, c = {"electronic"} },
    { n = "STAY", b = 85, f = "STAY", a = {"justin bieber", "kid laroi"}, c = {"pop/hiphop"} },
    { n = "TURKISH MARCH", b = 92, f = "TURKISH", a = {"mozart", "rondo alla turca"}, c = {"classical"} },
    { n = "SUPER MARIO BROS", b = 180, f = "SUPER_MARIOS", a = {}, c = {"video games", "nintendo", "memes"} },
    { n = "MII CHANNEL THEME", b = 114, f = "MII", a = {"wii"}, c = {"video games", "nintendo", "memes"} },
    { n = "LACRIMOSA (REQUIEM MVT.8)", b = 64, f = "LACRIMOSA", a = {"mozart", "noot noot"}, c = {"classical", "memes"} },
    { n = "DESPACITO", b = 89, f = "DESPACITO", a = {}, c = {"pop/hiphop", "memes"} },
    { n = "WE DONT TALK ABOUT BRUNO", b = 103, f = "WE_DONT", a = {"encanto"}, c = {} },
    { n = "HUNGARIAN DANCE NO. 5", b = 130, f = "HUNGARIAN", a = {}, c = {"classical"} },
    { n = "SKYFALL", b = 70, f = "SKYFALL", a = {"adele"}, c = {"epic", "best"} },
    { n = "THE ENTERTAINER", b = 60, f = "THE_ENTERTAINER", a = {}, c = {"memes", "best"} },
    { n = "DON'T STOP BELIEVIN'", b = 118, f = "DONT_STOP", a = {"journey"}, c = {"rock", "best"} },
    { n = "DREAM ON", b = 78, f = "DREAM_ON", a = {"aerosmith"}, c = {"rock"} },
    { n = "HIT THE ROAD, JACK", b = 60, f = "HIT_THE_ROAD", a = {"shake"}, c = {"rock"} },
    { n = "TOXIC (BOYWITHUKE)", b = 180, f = "TOXIC", a = {}, c = {"sad", "pop/hiphop"} },
    { n = "UNDERSTAND", b = 206, f = "UNDERSTAND", a = {"boywithuke"}, c = {"sad"} },
    { n = "SICK OF U", b = 185, f = "SICK_OF_U", a = {"boywithuke"}, c = {"sad"} },
    { n = "IDGAF", b = 196, f = "IDGAF", a = {"boywithuke", "blackbear"}, c = {"sad"} },
    { n = "EASY ON ME", b = 73, f = "EASY_ON_ME", a = {"adele"}, c = {"pop/hiphop"} },
    { n = "METAMORPHOSIS", b = 180, f = "METAMORPH", a = {}, c = {"phonk/funk"} },
    { n = "SWIMMING", b = 165, f = "SWIMMING", a = {"flawed mangoes", "dramamime"}, c = {"beautiful", "best"} },
    { n = "DRAMAMIME", b = 224, f = "DRAMAM", a = {"flawed mangoes"}, c = {"beautiful"} },
    { n = "LOST UMBRELLA", b = 133, f = "LOST_UMB", a = {"cute depressed", "vocaloid", "inabakumori"}, c = {"electronic", "anime/jpop"} },
    { n = "LOVELY BASTARDS", b = 150, f = "LOVELY_B", a = {}, c = {"memes", "best", "epic", "phonk/funk"} },
    { n = "TRAP ROYALTY", b = 151, f = "TRAP_R", a = {"fetty wap"}, c = {"memes", "epic", "best", "beautiful"} },
    { n = "MANGO MANGO MANGO", b = 110, f = "MANGOMANGOMANGO", a = {}, c = {"peak"} },
    { n = "DREAM FLOWER", b = 150, f = "DREAM_FL", a = {"klydix"}, c = {"electronic"} },
    { n = "LALALA", b = 130, f = "LALALA", a = {"bbno"}, c = {"pop/hiphop"} },
    { n = "THE BENONI", b = 180, f = "THE_BEN", a = {}, c = {"classical", "epic", "best"} },
    { n = "POKEMON MAIN THEME", b = 160, f = "POKEMON", a = {}, c = {"video games", "anime/jpop", "movies/tv"} },
    { n = "POKEMON RED AND BLUE", b = 180, f = "POKEMON_RED", a = {}, c = {"video games", "anime/jpop", "movies/tv"} },
    { n = "FLASHING LIGHTS", b = 100, f = "FLASHING", a = {"kanye west", "graduation"}, c = {"pop/hiphop", "epic", "beautiful"} },
    { n = "ALL GIRLS ARE THE SAME", b = 85, f = "ALL_GIRLS", a = {"juice wrld"}, c = {"pop/hiphop", "sad", "best"} },
    { n = "SAVE YOUR TEARS", b = 120, f = "SAVE_YOUR", a = {"weeknd"}, c = {"pop/hiphop", "sad"} },
    { n = "LIGHT'S THEME", b = 132, f = "LIGHTS", a = {"death note"}, c = {"anime/jpop"} },
    { n = "THE WORLD", b = 96, f = "THE_WORLD", a = {"death note"}, c = {"anime/jpop", "rock", "movies/tv"} },
    { n = "L'S THEME", b = 71, f = "L", a = {"death note"}, c = {"anime/jpop", "memes", "movies/tv"} },
    { n = "BLOODY MARY", b = 100, f = "BLOODY", a = {"lady gaga", "wednesday"}, c = {"pop/hiphop", "epic", "best"} },
    { n = "SPACE SONG", b = 75, f = "SPACE_SONG", a = {"beach house"}, c = {"sad", "pop/hiphop", "beautiful", "epic", "best"} },
    { n = "HEATHENS", b = 90, f = "HEATHENS", a = {"twenty one pilots", "suicide squad"}, c = {"sad"} },
    { n = "VAMPIRE", b = 135, f = "VAMPIRE", a = {"olivia rodrigo"}, c = {"pop/hiphop", "sad", "best"} },
    { n = "MARY ON A CROSS", b = 130, f = "MARY_ON", a = {}, c = {"rock"} },
    { n = "RUNNING UP THAT HILL", b = 108, f = "RUNNING_UP", a = {"stranger things"}, c = {"sad", "pop/hiphop", "movies/tv"} },
    { n = "DUMB DUMB", b = 118, f = "DUMB_DUMB", a = {"everyone is dumb"}, c = {"memes"} },
    { n = "MA MEILLEUR ENEMIE", b = 178, f = "MA_MEILLEUR", a = {"stromae", "arcane"}, c = {"movies/tv"} },
    { n = "SUZUME", b = 78, f = "SUZUME", a = {"radwimps"}, c = {"anime/jpop", "best", "beautiful", "movies/tv"} },
    { n = "CHRISTMAS KIDS", b = 152, f = "CHRISTMAS_KIDS", a = {"roar"}, c = {"sad"} },
    { n = "DARK BEACH", b = 130, f = "DARK_BEACH", a = {"pastel ghost"}, c = {"sad", "beautiful"} },
    { n = "FUKASHIGI NO CARTE", b = 90, f = "FUKASHIGI", a = {"bunny girl senpai"}, c = {"anime/jpop", "movies/tv"} },
    { n = "SPARKLE", b = 192, f = "SPARKLE", a = {"radwimps", "your name", "kimi no na wa"}, c = {"anime/jpop", "best", "beautiful", "movies/tv"} },
    { n = "SHIKAIRO DAYS", b = 182, f = "SHIKAIRO", a = {"my dear friend nokotan", "my deer friend nokotan"}, c = {"anime/jpop", "memes", "best", "movies/tv"} },
    { n = "WASHING MACHINE HEART", b = 114, f = "WASHING", a = {"mitski"}, c = {"sad", "beautiful", "best"} },
    { n = "CAN YOU HEAR THE MUSIC (EPIC VER.)", b = 102, f = "CAN_YOU_HEAR_EPIC", a = {"hans zimmer", "oppenheimer"}, c = {"epic", "best", "peak", "movies/tv"} },
    { n = "UNRAVEL (ANIMENZ ARR.)", b = 132, f = "UNRAVEL_EPIC", a = {"tokyo ghoul", "animenz", "unravel epic"}, c = {"epic", "best", "beautiful", "peak", "movies/tv"} },
    { n = "A SKY FULL OF STARS", b = 120, f = "A_SKY_FULL", a = {"coldplay"}, c = {"epic", "pop/hiphop", "electronic"} },
    { n = "THE NIGHTS", b = 128, f = "THE_NIGHTS", a = {"avicii"}, c = {"pop/hiphop", "electronic", "epic"} },
    { n = "BIRDS OF A FEATHER", b = 105, f = "BIRDS_OF_A", a = {"billie eilish"}, c = {"pop/hiphop", "beautiful"} },
    { n = "CAN'T LET GO", b = 160, f = "CANT_LET", a = {"gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "DEADLOCKED", b = 140, f = "DEADLOCKED", a = {"gd", "cant let go"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "DUVET", b = 91, f = "DUVET", a = {"boa"}, c = {"sad", "beautiful", "best"} },
    { n = "FIVE NIGHTS AT FREDDYS 1", b = 108, f = "FIVE_NIGHTS_1", a = {"fnaf", "five nights at freddys", "the living tombstone"}, c = {"video games", "electronic", "epic"} },
    { n = "IT'S BEEN SO LONG", b = 96, f = "ITS_BEEN_SO", a = {"the living tombstone", "five nights at freddys", "fnaf"}, c = {"video games", "electronic"} },
    { n = "STEREO MADNESS", b = 160, f = "STEREO_MADNESS", a = {"gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "SUNFLOWER", b = 90, f = "SUNFLOWER", a = {"spider man", "post malone"}, c = {"pop/hiphop", "beautiful", "best", "movies/tv"} },
    { n = "WAITING FOR LOVE", b = 129, f = "WAITING_FOR", a = {"avicii"}, c = {"pop/hiphop", "electronic", "best", "epic"} },
    { n = "WAKE ME UP", b = 110, f = "WAKE_ME", a = {"avicii"}, c = {"pop/hiphop", "electronic"} },
    { n = "GEOMETRY DASH THEME (DASH)", b = 128, f = "GEOMETRY_DASH", a = {"gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "ARUARIAN DANCE", b = 80, f = "ARUARIAN", a = {"nujabes"}, c = {"beautiful"} },
    { n = "DAYLIGHT", b = 130, f = "DAYLIGHT", a = {"david kushner"}, c = {"beautiful", "epic", "best"} },
    { n = "SHIAWASE (VIP)", b = 150, f = "SHIAWASE", a = {"tidal wave", "gd"}, c = {"electronic", "epic", "beautiful", "best", "geometry dash"} },
    { n = "EVERGREEN", b = 120, f = "EVERGREEN", a = {}, c = {"beautiful", "best"} },
    { n = "FREAKS", b = 175, f = "FREAKS", a = {"surf curse"}, c = {"sad", "rock", "beautiful"} },
    { n = "RESONANCE", b = 70, f = "RESONANCE", a = {"home"}, c = {"beautiful", "best"} },
    { n = "INSANE", b = 105, f = "INSANE", a = {"hazbin hotel"}, c = {"electronic"} },
    { n = "LEVELS", b = 122, f = "LEVELS", a = {"avicii"}, c = {"electronic", "best"} },
    { n = "MOOD", b = 91, f = "MOOD", a = {"24kgoldn"}, c = {"pop/hiphop", "best"} },
    { n = "SOMETHING JUST LIKE THIS", b = 103, f = "SOMETHING_JUST", a = {"the chainsmokers"}, c = {"pop/hiphop", "sad", "best", "beautiful"} },
    { n = "STRANGERS", b = 170, f = "STRANGERS", a = {"kenya grace"}, c = {"pop/hiphop", "sad", "best", "beautiful"} },
    { n = "TICKING", b = 77, f = "TICKING", a = {}, c = {"epic", "best", "beautiful"} },
    { n = "AFTER DARK", b = 140, f = "AFTER_DARK", a = {"mr kitty"}, c = {"sad", "beautiful"} },
    { n = "ANYONE CAN BE FIND LOVE (except you.)", b = 100, f = "ANYONE_CAN", a = {"breakcore"}, c = {"sad"} },
    { n = "BLUE (DA BA DEE)", b = 130, f = "BLUE", a = {"im blue", "im good"}, c = {"pop/hiphop"} },
    { n = "CLOUD 9", b = 128, f = "CLOUD_9", a = {"tobu", "ncs", "no copyright sounds"}, c = {"electronic"} },
    { n = "DAMNED (COD ZOMBIES)", b = 95, f = "DAMNED", a = {"cod zombies theme", "call of duty", "creepy"}, c = {"video games"} },
    { n = "ASTRONOMIA (COFFIN DANCE)", b = 120, f = "ASTRONAMIA", a = {"astronamia", "astromania"}, c = {"memes", "electronic"} },
    { n = "COUNTING STARS", b = 105, f = "COUNTING_STARS", a = {"one republic"}, c = {"pop/hiphop", "sad"} },
    { n = "SHAPE OF YOU", b = 190, f = "SHAPE_OF", a = {"ed sheeran"}, c = {"pop/hiphop"} },
    { n = "ENEMY", b = 77, f = "ENEMY", a = {"imagine dragons", "arcane"}, c = {"pop/hiphop"} },
    { n = "FLARE", b = 150, f = "FLARE", a = {"hensonn", "sahara"}, c = {"phonk/funk"} },
    { n = "THIS IS WHAT WINTER FEELS LIKE", b = 115, f = "THIS_IS_WHAT_WINTER", a = {"jvke", "golden hour"}, c = {"beautiful", "pop/hiphop", "best"} },
    { n = "HEAT WAVES", b = 81, f = "HEAT_WAVE", a = {"glass animals"}, c = {"pop/hiphop"} },
    { n = "HIGH HOPES", b = 164, f = "HIGH_HOPES", a = {"panic at the disco", "panic!", "house of memories"}, c = {"pop/hiphop", "epic"} },
    { n = "HOUSE OF MEMORIES", b = 112, f = "HOUSE_OF", a = {"panic at the disco", "panic!", "high hopes"}, c = {"pop/hiphop"} },
    { n = "IN THE NAME OF LOVE", b = 134, f = "IN_THE_NAME", a = {}, c = {"pop/hiphop", "electronic", "best", "epic", "beautiful"} },
    { n = "PAST LIVES", b = 110, f = "PAST_LIVES", a = {}, c = {"sad", "beautiful"} },
    { n = "SLAY", b = 120, f = "SLAY", a = {"eternxlz"}, c = {"phonk/funk"} },
    { n = "SNOWFALL", b = 96, f = "SNOWFALL", a = {"oneheart"}, c = {"beautiful", "sad", "best"} },
    { n = "RISE UP", b = 82, f = "RISE_UP", a = {"thefatrat", "ncs", "no copyright sounds"}, c = {"electronic", "epic"} },
    { n = "UNITY", b = 110, f = "UNITY", a = {"thefatrat", "ncs", "no copyright sounds"}, c = {"electronic", "best"} },
    { n = "MONODY", b = 107, f = "MONODY", a = {"ncs", "no copyright sounds", "thefatrat"}, c = {"electronic", "epic", "best"} },
    { n = "THIS IS WHAT HEARTBREAK FEELS LIKE", b = 50, f = "THIS_IS_WHAT_HEARTBREAK", a = {"jvke", "golden hour"}, c = {"sad", "pop/hiphop"} },
    { n = "CANDYLAND", b = 130, f = "CANDYLAND", a = {"tobu", "ncs", "no copyright sounds"}, c = {"electronic", "best", "best"} },
    { n = "AS IT WAS", b = 174, f = "AS_IT_WAS", a = {"harry styles"}, c = {"pop/hiphop", "best"} },
    { n = "CENTIMETER", b = 140, f = "CENTIMETER", a = {"rent a girlfriend", "rent-a-girlfriend"}, c = {"anime/jpop", "movies/tv"} },
    { n = "DETROIT: BECOME HUMAN - OPENING", b = 60, f = "DETROIT", a = {}, c = {"video games", "beautiful"} },
    { n = "THE GREAT FAIRY FOUNTAIN", b = 80, f = "THE_GREAT_FAIRY", a = {"zelda", "the legend of zelda"}, c = {"video games", "nintendo"} },
    { n = "IMMORTAL", b = 60, f = "IMMORTAL", a = {"playboi carti"}, c = {"pop/hiphop"} },
    { n = "XO TOUR LLIF3", b = 142, f = "XO_TOUR", a = {"lil uzi vert"}, c = {"pop/hiphop", "sad"} },
    { n = "THE ECSTASY OF GOLD", b = 85, f = "THE_ECSTASY_OF_GOLD", a = {"the good, the bad and the ugly", "the good the bad and the ugly"}, c = {"movies/tv", "epic", "beautiful"} },
    { n = "BLUE (YUNG KAI)", b = 92, f = "BLUE_YUNG", a = {}, c = {"beautiful", "best"} },
    { n = "HES A PIRATE", b = 207, f = "HES_A_PIRATE", a = {"hans zimmer", "pirates of the caribbean"}, c = {"epic", "best", "movies/tv"} },
    { n = "ITS RAINING TACOS", b = 120, f = "ITS_RAINING", a = {}, c = {"memes"} },
    { n = "LET ME LOVE YOU", b = 100, f = "LET_ME_LOVE", a = {"justin bieber", "dj snake"}, c = {"pop/hiphop", "best", "beautiful"} },
    { n = "HAPPIER", b = 100, f = "HAPPIER", a = {"marshmello", "bastille"}, c = {"pop/hiphop", "sad", "beautiful", "best"} },
    { n = "SANS.", b = 120, f = "SANS", a = {"undertale"}, c = {"video games", "undertale", "memes"} },
    { n = "THE SLAUGHTER CONTINUES", b = 150, f = "THE_SLAUGHTER_CONT", a = {"undertale last breath", "last breath"}, c = {"video games", "undertale"} },
    { n = "SONG THAT MIGHT PLAY WHEN YOU FIGHT SANS", b = 120, f = "SONG_THAT_MIGHT", a = {"undertale"}, c = {"video games", "undertale"} },
    { n = "ASSUMPTIONS", b = 126, f = "ASSUMPTIONS", a = {}, c = {"pop/hiphop", "memes", "electronic"} },
    { n = "DEATH BED", b = 120, f = "DEATH_BED", a = {"powfu", "beabadoobee"}, c = {"pop/hiphop", "sad", "beautiful"} },
    { n = "DAWN OF THE DOORS", b = 72, f = "DAWN_OF", a = {"doors", "roblox", "lsplash"}, c = {"video games"} },
    { n = "ELEVATOR JAM", b = 146, f = "ELEVATOR_JAM", a = {"doors", "roblox", "lsplash"}, c = {"video games"} },
    { n = "ELEVATOR JAM x HERE I COME", b = 146, f = "ELEVATOR_JAM_2", a = {"doors", "roblox", "lsplash"}, c = {"video games", "epic", "best"} },
    { n = "HERE I COME", b = 144, f = "HERE_I_COME", a = {"doors", "roblox", "lsplash"}, c = {"video games"} },
    { n = "MONTAGEM TOMADA", b = 120, f = "MONTAGEM_TOMADA", a = {}, c = {"phonk/funk"} },
    { n = "NOTION", b = 160, f = "NOTION", a = {"the rare occasions"}, c = {"rock", "sad"} },
    { n = "RISES THE MOON", b = 127, f = "RISES_THE", a = {"liana flores"}, c = {"sad", "beautiful"} },
    { n = "HIMITSU KOI GOKORO", b = 165, f = "HIMITSU_KOI_GOKORO", a = {"rent a girlfriend", "rent-a-girlfriend", "honeyworks"}, c = {"anime/jpop", "movies/tv"} },
    { n = "REN'AI (レンアイ)", b = 131, f = "LENAI", a = {"rent a girlfriend", "rent-a-girlfriend", "lenai", "renai"}, c = {"anime/jpop", "movies/tv"} },
    { n = "IDOL (EPIC VER.)", b = 166, f = "IDOL_EPIC", a = {"oshi no ko", "yoasobi"}, c = {"anime/jpop", "epic", "best", "movies/tv"} },
    { n = "ALL THE STARS", b = 120, f = "ALL_THE_STARS", a = {"kendrick lamar", "sza", "black panther"}, c = {"pop/hiphop", "beautiful", "best", "movies/tv"} },
    { n = "HOPE", b = 146, f = "HOPE", a = {"xxxtentacion"}, c = {"pop/hiphop", "sad", "beautiful", "best"} },
    { n = "ENTRY OF THE GLADIATORS", b = 220, f = "ENTRY_OF_THE", a = {"circus", "clown"}, c = {"classical", "memes"} },
    { n = "LUTHER", b = 128, f = "LUTHER", a = {"kendrick lamar", "sza", "GNX"}, c = {"pop/hiphop"} },
    { n = "MERRY-GO-ROUND OF LIFE - ANIMENZ", b = 130, f = "HOWLS_MOVING_CASTLE_2", a = {"howl's moving castle", "merry go round", "ghibli"}, c = {"anime/jpop", "beautiful", "best", "epic", "peak", "movies/tv"} },
    { n = "M@GICAL CURE! LOVE SHOT!", b = 120, f = "MAGICAL_CURE", a = {"miku", "vocaloid", "hatsune miku", "magical cure"}, c = {"anime/jpop"} },
    { n = "NOT LIKE US", b = 101, f = "NOT_LIKE_US", a = {"kendrick lamar", "drake"}, c = {"pop/hiphop", "memes"} },
    { n = "PEACHES", b = 92, f = "PEACHES", a = {"jack black", "bowser", "super mario bros"}, c = {"video games", "nintendo", "movies/tv"} },
    { n = "PRAYER", b = 75, f = "PRAYER", a = {"kendrick lamar", "damn"}, c = {"beautiful", "pop/hiphop"} },
    { n = "SEE YOU AGAIN (TYLER THE CREATOR)", b = 70, f = "SEE_YOU_AGAIN", a = {"tyler the creator", "kali urchis", "tyler, the creator", "flower boy"}, c = {"pop/hiphop", "sad", "beautiful"} },
    { n = "GANGSTA'S PARADISE", b = 80, f = "GANGSTAS_PARADISE", a = {"coolio"}, c = {"pop/hiphop", "memes", "beautiful", "best", "epic", "peak"} },
    { n = "ERIKA", b = 120, f = "ERIKA", a = {"nazi", "hitler", "german", "ww2", "world war 2"}, c = {"memes"} },
    { n = "ITS JUST A BURNING MEMORY", b = 74, f = "ITS_JUST_A_BURNING", a = {"the care taker", "the caretaker"}, c = {"creepy/weirdcore", "memes", "sad"} },
    { n = "ALL I WANT IS YOU", b = 143, f = "ALL_I_WANT_IS_YOU", a = {"rebzyyx"}, c = {"pop/hiphop", "sad", "best", "electronic"} },
    { n = "SOVIET UNION ANTHEM", b = 80, f = "SOVIET_UNION_ANTHEM", a = {}, c = {"memes"} },
    { n = "UNTITLED", b = 25, f = "UNTITLED", a = {"oobja main theme", "cooked"}, c = {"video games", "memes", "sad", "creepy/weirdcore"} },
    { n = "WEDDING MARCH", b = 115, f = "WEDDING_MARCH", a = {"wedding"}, c = {"memes", "beautiful", "classical"} },
    { n = "WHY DID I SAY OKIE-DOKIE", b = 113, f = "WHY_DID_I_SAY", a = {"doki doki literature club", "ddlc"}, c = {} },
    { n = "WII SPORTS THEME", b = 115, f = "WII_SPORTS_TITLE", a = {"wii sports title", "mii"}, c = {"video games", "memes", "nintendo", "epic"} },
    { n = "YOUNG GIRL A - EPIC VER.", b = 130, f = "YOUNG_GIRL_A_2", a = {"siinamota", "vocaloid"}, c = {"anime/jpop", "sad", "epic", "best", "beautiful", "peak"} },
    { n = "BLINDING LIGHTS", b = 171, f = "BLINDING_LIGHTS", a = {"the weeknd"}, c = {"pop/hiphop", "best"} },
    { n = "GOOFY AHH NPC MUSIC", b = 120, f = "GOOFY_AHH", a = {"whistle"}, c = {"memes", "epic", "best", "beautiful", "peak"} },
    { n = "GRAVITY FALLS", b = 120, f = "GRAVITY_FALLS", a = {}, c = {"memes", "best", "movies/tv"} },
    { n = "GYPSY WOMAN", b = 120, f = "GYPSY_WOMAN", a = {"crystal waters", "slickback", "slick back", "gipsy woman"}, c = {"memes", "pop/hiphop"} },
    { n = "I LIKE THE WAY YOU KISS ME", b = 151, f = "I_LIKE_THE_WAY_YOU", a = {"artemis"}, c = {"pop/hiphop", "sad", "best", "beautiful"} },
    { n = "ISOLATION", b = 100, f = "ISOLATION", a = {"limbo", "gd"}, c = {"best", "epic", "video games", "peak", "geometry dash"} },
    { n = "KAWAIKUTEGOMEN", b = 160, f = "KAWAIKUTEGOMEN", a = {"honeyworks", "sorry for being so cute", "kawaikutegomen"}, c = {"anime/jpop", "best"} },
    { n = "LIGHT SWITCH", b = 184, f = "LIGHT_SWITCH", a = {"charlie puth"}, c = {"pop/hiphop"} },
    { n = "SPECTRE", b = 128, f = "SPECTRE", a = {"alan walker", "ncs", "no copyright sounds", "smurf cat"}, c = {"electronic", "memes", "beautiful", "best"} },
    { n = "SUPER IDOL", b = 136, f = "SUPER_IDOL", a = {}, c = {"memes"} },
    { n = "THATS WHAT I WANT", b = 85, f = "THATS_WHAT_I_WANT", a = {"lil nas x"}, c = {"pop/hiphop"} },
    { n = "THE AMAZING DIGITAL CIRCUS", b = 110, f = "THE_AMAZING_DIGITAL", a = {"pomni"}, c = {"best", "movies/tv"} },
    { n = "JOCELYN FLORES", b = 136, f = "JOCELYN_FLORES", a = {"xxxtentacion"}, c = {"sad", "beautiful"} },
    { n = "FLY ME TO THE MOON", b = 140, f = "FLY_ME_TO_THE_MOON", a = {"frank sinatra", "love", "squid game", "jazz"}, c = {"classical", "beautiful"} },
    { n = "BAD HABIT", b = 80, f = "BAD_HABIT", a = {"steve lacy"}, c = {"pop/hiphop", "sad"} },
    { n = "SOMEBODY THAT I USED TO KNOW", b = 120, f = "SOMEBODY_THAT_I_USED", a = {"gotye"}, c = {"pop/hiphop", "sad"} },
    { n = "LEVAN POLKKA", b = 135, f = "LEVAN_POLKKA", a = {"hatsune miku", "vocaloid", "le van"}, c = {"memes"} },
    { n = "MY ORDINARY LIFE", b = 130, f = "MY_ORDINARY_LIFE", a = {"the living tombstone"}, c = {"electronic"} },
    { n = "RUINS", b = 138, f = "RUINS", a = {}, c = {"video games", "undertale"} },
    { n = "STEREO HEARTS", b = 96, f = "STEREO_HEARTS", a = {"gym class heroes", "adam levine"}, c = {"pop/hiphop", "best"} },
    { n = "STRANGER THINGS", b = 80, f = "STRANGER_THINGS", a = {}, c = {"movies/tv"} },
    { n = "HH", b = 150, f = "HH", a = {"kanye west", "heil hitler"}, c = {"memes", "peak"} },
    { n = "505", b = 140, f = "505", a = {"arctic monkeys", "artic monkeys"}, c = {"rock", "sad"} },
    { n = "BELIEVER", b = 188, f = "BELIEVER", a = {"imagine dragons"}, c = {"rock", "pop/hiphop", "epic"} },
    { n = "CLUBSTEP", b = 128, f = "CLUBSTEP", a = {"dj nate", "gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "EXPERIENCE FLOWS IN YOU", b = 85, f = "EXPERIENCE_FLOWS", a = {"tony ann", "river flows in you"}, c = {"beautiful", "best"} },
    { n = "FIELD OF MEMORIES", b = 130, f = "FIELD_OF_MEMORIES", a = {"waterflame", "stick war"}, c = {"video games", "electronic", "epic"} },
    { n = "SKELETAL SHENANIGANS", b = 158, f = "SKELETAL_SHENANIGANS", a = {"gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "GOD'S PLAN", b = 130, f = "GODS_PLAN", a = {"drake"}, c = {"pop/hiphop"} },
    { n = "HOTLINE BLING", b = 100, f = "HOTLINE_BLING", a = {"drake"}, c = {"pop/hiphop"} },
    { n = "I REALLY WANT TO STAY AT YOUR HOUSE", b = 128, f = "I_REALLY_WANT_TO_STAY", a = {"cyberpunk"}, c = {"movies/tv", "pop/hiphop", "beautiful", "electronic"} },
    { n = "ICARUS", b = 100, f = "ICARUS", a = {"tony ann"}, c = {"beautiful"} },
    { n = "LAVENDER TOWN", b = 120, f = "LAVENDER_TOWN", a = {"pokemon"}, c = {"video games", "memes", "creepy/weirdcore"} },
    { n = "ALONE", b = 142, f = "ALONE", a = {"marshmello"}, c = {"electronic"} },
    { n = "FRIENDS", b = 95, f = "FRIENDS", a = {"marshmello", "anne marie"}, c = {"pop/hiphop", "electronic"} },
    { n = "MIDDLE OF THE NIGHT", b = 93, f = "MIDDLE_OF_THE_NIGHT", a = {"elley duhe"}, c = {"pop/hiphop", "epic", "beautiful", "best"} },
    { n = "99.9", b = 180, f = "99DOT9", a = {"mob psycho 100"}, c = {"anime/jpop", "movies/tv"} },
    { n = "MY EYES", b = 120, f = "MY_EYES", a = {"travis scott", "utopia"}, c = {"pop/hiphop", "beautiful", "best"} },
    { n = "CRAB RAVE", b = 125, f = "CRAB_RAVE", a = {"no copyright sounds", "ncs", "noisestorm"}, c = {"memes", "electronic", "epic"} },
    { n = "ONE DANCE", b = 108, f = "ONE_DANCE", a = {"drake", "wizkid", "kyla"}, c = {"pop/hiphop"} },
    { n = "RAIN", b = 77, f = "RAIN", a = {"tony ann"}, c = {"beautiful", "best", "epic"} },
    { n = "RUSH OF LIFE", b = 122, f = "RUSH_OF_LIFE", a = {"tony ann"}, c = {"beautiful", "epic", "best", "peak"} },
    { n = "THE SEARCH", b = 120, f = "THE_SEARCH", a = {"nf"}, c = {"pop/hiphop", "epic", "beautiful", "best"} },
    { n = "MICHAEL MYERS", b = 144, f = "MICHAEL_MYERS", a = {"halloween"}, c = {"memes", "creepy/weirdcore"} },
    { n = "YUUSHA/THE BRAVE (勇者)", b = 208, f = "YUUSHA", a = {"yoasobi", "frieren", "sousou no frieren", "frieren beyond journey's end"}, c = {"anime/jpop"} },
    { n = "CAROL OF THE BELLS (EPIC VER.)", b = 135, f = "CAROL_OF_THE_BELLS_EPIC", a = {"christmas", "peter buka"}, c = {"classical", "epic", "beautiful", "best", "seasonal"} },
    { n = "CAROL OF THE BELLS", b = 50, f = "CAROL_OF_THE_BELLS", a = {"christmas"}, c = {"classical", "beautiful", "best", "seasonal"} },
    { n = "CLAIR DE LUNE", b = 48, f = "CLAIR_DE_LUNE", a = {"debussy"}, c = {"classical", "beautiful"} },
    { n = "OLD TOWN ROAD", b = 69, f = "OLD_TOWN_ROAD", a = {"lil nas x"}, c = {"pop/hiphop", "memes"} },
    { n = "HATSUNE MIKU NO GEKISHOU (激唱)", b = 200, f = "HATSUNE_MIKU_NO_GEKISHOU", a = {"hatsune miku", "vocaloid", "miku", "colorful stage", "project sekai"}, c = {"anime/jpop", "best", "epic"} },
    { n = "THE 4 SEASONS - AUTUMN", b = 80, f = "AUTUMN", a = {"the 4 seasons", "vivaldi", "the four seasons"}, c = {"classical"} },
    { n = "THE 4 SEASONS - WINTER", b = 136, f = "WINTER", a = {"the 4 seasons", "vivaldi", "the four seasons"}, c = {"classical", "best", "beautiful", "epic", "peak"} },
    { n = "THE 4 SEASONS - SPRING", b = 100, f = "SPRING", a = {"the 4 seasons", "vivaldi", "the four seasons"}, c = {"classical", "video games", "memes", "best"} },
    { n = "THE 4 SEASONS - SUMMER", b = 150, f = "SUMMER", a = {"the 4 seasons", "vivaldi", "the four seasons"}, c = {"classical", "epic", "best", "beautiful", "peak"} },
    { n = "TAKE ON ME", b = 169, f = "TAKE_ON_ME", a = {"a-ha"}, c = {"pop/hiphop"} },
    { n = "BIG FISH (大鱼)", b = 71, f = "BIG_FISH", a = {}, c = {"beautiful"} },
    { n = "NOPE YOUR TOO LATE I ALREADY DIED", b = 118, f = "NOPE_YOUR_TOO_LATE", a = {"wifiskeleton"}, c = {"rock", "sad"} },
    { n = "INVISIBLE (EDM)", b = 82, f = "INVISIBLE", a = {"ncs", "no copyright sounds"}, c = {"electronic", "beautiful", "best"} },
    { n = "PASSACAGLIA, SUITE NO. 7", b = 130, f = "PASSACAGLIA", a = {}, c = {"classical", "beautiful", "best"} },
    { n = "HAZY MOON", b = 120, f = "HAZY_MOON", a = {"minato", "hatsune miku"}, c = {"anime/jpop", "beautiful"} },
    { n = "TIME BACK", b = 120, f = "TIME_BACK", a = {}, c = {"movies/tv"} },
    { n = "TEST DRIVE", b = 120, f = "TEST_DRIVE", a = {"how to train your dragon", "john powell"}, c = {"epic", "movies/tv"} },
    { n = "TAKE FIVE", b = 166, f = "TAKE_FIVE", a = {"dave brubeck", "jazz"}, c = {} },
    { n = "HEART AFIRE", b = 100, f = "HEART_AFIRE", a = {"defqwop"}, c = {"epic", "beautiful", "best"} },
    { n = "LIEBESTRAUM NO. 3", b = 152, f = "LIEBESTRAUM_NO3", a = {"franz liszt"}, c = {"classical"} },
    { n = "ETUDE OP. 10 NO. 4 (TORRENT)", b = 190, f = "TORRENT", a = {"frederic chopin"}, c = {"classical", "epic", "best", "peak"} },
    { n = "ETUDE OP. 10 NO. 12 (REVOLUTIONARY)", b = 140, f = "REVOLUTIONARY", a = {"frederic chopin"}, c = {"classical", "best"} },
    { n = "CHOPIN - WALTZ OP. 64 NO. 2", b = 120, f = "WALTZ_IN_C_MINOR", a = {"frederic chopin", "waltz in c minor"}, c = {"classical"} },
    { n = "CHOPIN - PRELUDE OP. 28 NO. 4", b = 42, f = "PRELUDE_OP28", a = {"frederic chopin"}, c = {"classical"} },
    { n = "DIES IRAE (MESSA DA REQUIEM)", b = 160, f = "DIES_IRAE", a = {"giuseppe verdi"}, c = {"classical", "best", "peak", "epic"} },
    { n = "BACH - PRELUDE NO. 2", b = 145, f = "PRELUDE_NO2", a = {"johann sebastian bach"}, c = {"classical"} },
    { n = "SYMPHONY NO. 5", b = 120, f = "SYMPHONY_NO5", a = {"ludwig van beethoven", "5th symphony", "fifth symphony"}, c = {"classical"} },
    { n = "SONATA OP. 13 NO. 8 (PATHÉTIQUE)", b = 31, f = "PATHETIQUE", a = {"ludwig van beethoven", "sonata pathetique"}, c = {"classical"} },
    { n = "COMPTINE D'UN AUTRE ÉTÉ", b = 95, f = "COMPTINE_DUN_AUTRE_ETE", a = {"yann tiersen", "amelie"}, c = {"classical", "beautiful"} },
    { n = "DIES IRAE (REQUIEM MVT.3)", b = 160, f = "DIE_IRAE_III", a = {"mozart"}, c = {"classical"} },
    { n = "DIES IRAE (REQUIEM MVT.3) (EPIC VER.)", b = 160, f = "DIES_IRAE_III_2", a = {"mozart", "epic"}, c = {"classical", "epic", "best", "peak"} },
    { n = "PLANT VS ZOMBIES", b = 100, f = "PLANT_VS_ZOMBIES", a = {"pvz"}, c = {"video games", "memes"} },
    { n = "LOVE (W2E)", b = 68, f = "LOVE", a = {"wave to earth", "love."}, c = {"sad"} },
    { n = "STRESSED OUT", b = 170, f = "STRESSED_OUT", a = {"twenty one pilots", "21 pilots", "heathens"}, c = {"pop/hiphop", "best"} },
    { n = "CLOCKS", b = 132, f = "CLOCKS", a = {"coldplay"}, c = {"rock"} },
    { n = "GLASSY SKY", b = 68, f = "GLASSY_SKY", a = {"tokyo ghoul"}, c = {"anime/jpop", "sad", "movies/tv"} },
    { n = "PAYPHONE", b = 110, f = "PAYPHONE", a = {"maroon 5"}, c = {"pop/hiphop", "sad", "best", "beautiful"} },
    { n = "FOR THE DAMAGED CODA", b = 140, f = "FOR_THE_DAMAGED_CODA", a = {"evil morty", "rick and morty", "rick & morty"}, c = {"sad", "memes", "epic"} },
    { n = "PARADISE", b = 125, f = "PARADISE", a = {"coldplay"}, c = {"pop/hiphop"} },
    { n = "PLEAD (FORSAKEN)", b = 120, f = "PLEAD", a = {"roblox forsaken", "last man standing", "c00lkidd", "key after key", "007n7"}, c = {"video games", "electronic"} },
    { n = "READY OR NOT (FORSAKEN)", b = 160, f = "READY_OR_NOT", a = {"c00lkidd chase", "roblox forsaken", "key after key"}, c = {"video games", "electronic"} },
    { n = "FOR THE DAMAGED CODA (EPIC VER.)", b = 150, f = "FOR_THE_DAMAGED_CODA_2", a = {"evil morty", "rick and morty", "rick & morty"}, c = {"sad", "memes", "epic", "best", "peak"} },
    { n = "7 WEEKS & 3 DAYS", b = 130, f = "7_WEEKS_3_DAYS", a = {"7 days & 3 weeks"}, c = {"creepy/weirdcore"} },
    { n = "SEE YOU AGAIN (CHARLIE PUTH)", b = 60, f = "SEE_YOU_AGAIN_CHARLIE", a = {"charlie puth", "wiz khalifa"}, c = {"pop/hiphop", "sad", "beautiful"} },
    { n = "ANNIHILATE", b = 146, f = "ANNIHILATE", a = {"spider man", "spiderman", "spider-man", "metro boomin"}, c = {"pop/hiphop", "movies/tv"} },
    { n = "MY HEART WILL GO ON", b = 90, f = "MY_HEART_WILL_GO_ON", a = {"titanic", "celine dion"}, c = {"sad", "movies/tv", "beautiful", "best"} },
    { n = "NUMBERS", b = 100, f = "NUMBERS", a = {"temporex"}, c = {"creepy/weirdcore"} },
    { n = "NYAN CAT", b = 140, f = "NYAN_CAT", a = {}, c = {"memes", "best"} },
    { n = "OVERTAKEN", b = 105, f = "OVERTAKEN", a = {"one piece"}, c = {"anime/jpop", "movies/tv"} },
    { n = "GURENGE", b = 135, f = "GURENGE", a = {"lisa", "demon slayer"}, c = {"anime/jpop", "movies/tv", "best", "epic", "beautiful", "peak"} },
    { n = "CROSSING FIELD", b = 179, f = "CROSSING_FIELD", a = {"sword art online", "sao"}, c = {"anime/jpop", "movies/tv"} },
    { n = "UNTIL I FOUND YOU", b = 101, f = "UNTIL_I_FOUND_YOU", a = {"stephen sanchez"}, c = {"pop/hiphop", "sad", "beautiful", "best"} },
    { n = "OLD DOLL", b = 100, f = "OLD_DOLL", a = {"mad father"}, c = {"creepy/weirdcore"} },
    { n = "ONE PIECE - WE ARE!", b = 168, f = "WE_ARE", a = {}, c = {"anime/jpop", "movies/tv"} },
    { n = "RIGHTEOUS (MO BEATS)", b = 160, f = "RIGHTEOUS", a = {}, c = {"electronic"} },
    { n = "SILHOUETTE", b = 185, f = "SILHOUETTE", a = {"naruto shippuden"}, c = {"anime/jpop", "movies/tv"} },
    { n = "LET IT HAPPEN", b = 120, f = "LET_IT_HAPPEN", a = {"tame impala"}, c = {"rock", "beautiful"} },
    { n = "BEANIE", b = 135, f = "BEANIE", a = {"beanie chezile"}, c = {"sad"} },
    { n = "ALTALE", b = 90, f = "ALTALE", a = {}, c = {"electronic"} },
    { n = "LET ME DOWN SLOWLY", b = 75, f = "LET_ME_DOWN_SLOWLY", a = {"alec benjamin"}, c = {"sad"} },
    { n = "RUSH C", b = 60, f = "RUSH_C", a = {"sheet music boss"}, c = {} },
    { n = "RUSH F", b = 60, f = "RUSH_F", a = {"sheet music boss"}, c = {} },
    { n = "RUSH G", b = 60, f = "RUSH_G", a = {"sheet music boss"}, c = {} },
    { n = "BEAUTIFUL THINGS", b = 70, f = "BEAUTIFUL_THINGS", a = {"benson boone"}, c = {"rock", "pop/hiphop"} },
    { n = "OBLIVION (GRIMES)", b = 156, f = "OBLIVION", a = {"grimes"}, c = {"rock", "beautiful"} },
    { n = "A CYBER'S WORLD?", b = 117, f = "A_CYBERS_WORLD", a = {"toby fox"}, c = {"deltarune", "video games", "best"} },
    { n = "DEXTER - BLOOD THEME", b = 82, f = "DEXTER_BLOOD_THEME", a = {}, c = {"movies/tv"} },
    { n = "PASSO BEM SOLTO", b = 120, f = "PASSO_BEM_SOLTO", a = {}, c = {"phonk/funk"} },
    { n = "MINGLE (ROUND AND ROUND)", b = 105, f = "MINGLE", a = {"squid game"}, c = {"creepy/weirdcore", "movies/tv"} },
    { n = "LUX AETERNA", b = 70, f = "LUX_AETERNA", a = {"clint mansell", "requiem for a dream"}, c = {"movies/tv"} },
    { n = "FIELD OF HOPES AND DREAMS", b = 125, f = "FIELD_OF_HOPES_AND_DREAMS", a = {"toby fox"}, c = {"deltarune", "video games"} },
    { n = "CHAOS KING", b = 148, f = "CHAOS_KING", a = {"toby fox"}, c = {"deltarune", "video games"} },
    { n = "BIG SHOT", b = 280, f = "BIG_SHOT", a = {"toby fox"}, c = {"deltarune", "video games"} },
    { n = "THE WORLD REVOLVING", b = 190, f = "THE_WORLD_REVOLVING", a = {"toby fox"}, c = {"deltarune", "video games", "best"} },
    { n = "RUDE BUSTER", b = 140, f = "RUDE_BUSTER", a = {"toby fox"}, c = {"deltarune", "video games", "best"} },
    { n = "TIME FLOWS EVER ONWARD", b = 100, f = "TIME_FLOWS_EVER_ONWARD", a = {"frieren", "sousou no frieren", "frieren beyond journey's end"}, c = {"movies/tv", "anime/jpop"} },
    { n = "IDEA 10", b = 170, f = "IDEA_10", a = {"gibran alcocers"}, c = {"beautiful"} },
    { n = "CREEP", b = 100, f = "CREEP", a = {"radiohead"}, c = {"rock", "sad"} },
    { n = "MASTER OF PUPPETS", b = 220, f = "MASTER_OF_PUPPETS", a = {"metallica"}, c = {"rock"} },
    { n = "NOTHING ELSE MATTERS", b = 75, f = "NOTHING_ELSE_MATTERS", a = {"metallica"}, c = {"rock", "sad"} },
    { n = "MY LOVE MINE ALL MINE", b = 57, f = "MY_LOVE_ALL_MINE", a = {"mitski"}, c = {"sad", "best"} },
    { n = "NO SURPRISES", b = 80, f = "NO_SURPRISES", a = {"radiohead"}, c = {"rock", "sad"} },
    { n = "ORDER (ULTRAKILL)", b = 170, f = "ORDER", a = {"minos prime bossfight"}, c = {"video games", "best"} },
    { n = "RUNAWAY (AURORA)", b = 90, f = "RUNAWAY_AURORA", a = {}, c = {"sad", "beautiful", "best"} },
    { n = "IM NOT THE ONLY ONE", b = 80, f = "IM_NOT_THE_ONLY_ONE", a = {"sam smith"}, c = {"pop/hiphop", "sad"} },
    { n = "UNSTOPPABLE", b = 85, f = "UNSTOPPABLE", a = {"sia"}, c = {"pop/hiphop", "best"} },
    { n = "ZOMBIE", b = 164, f = "ZOMBIE", a = {"the cranberries"}, c = {"rock"} },
    { n = "MY CASTLE TOWN", b = 136, f = "MY_CASTLE_TOWN", a = {"toby fox"}, c = {"video games", "deltarune"} },
    { n = "SCARLET FOREST", b = 122, f = "SCARLET_FOREST", a = {"toby fox"}, c = {"video games", "deltarune"} },
    { n = "THE LEGEND", b = 110, f = "THE_LEGEND", a = {"toby fox"}, c = {"video games", "deltarune"} },
    { n = "ATTACK OF THE KILLER QUEEN", b = 144, f = "ATTACK_OF_THE_KILLER_QUEEN", a = {"toby fox", "mrbeast"}, c = {"video games", "deltarune", "best"} },
    { n = "BELLA CIAO", b = 136, f = "BELLA_CIAO", a = {}, c = {"movies/tv", "best"} },
    { n = "DAISY BELL", b = 120, f = "DAISY_BELL", a = {}, c = {"creepy/weirdcore"} },
    { n = "ORDINARY", b = 168, f = "ORDINARY", a = {"alex warren"}, c = {"pop/hiphop", "sad", "beautiful", "best"} },
    { n = "ETHEREAL", b = 132, f = "ETHEREAL", a = {"txmy"}, c = {"beautiful", "best"} },
    { n = "BOHEMIAN RHAPSODY", b = 80, f = "BOHEMIAN_RHAPSODY", a = {"queen"}, c = {"rock"} },
    { n = "RIPTIDE", b = 90, f = "RIPTIDE", a = {"vance joy"}, c = {"pop/hiphop"} },
    { n = "SAILOR SONG", b = 83, f = "SAILOR_SONG", a = {"gianna perez"}, c = {"sad"} },
    { n = "GIMME! GIMME! GIMME!", b = 116, f = "GIMME_GIMME_GIMME", a = {"abba"}, c = {"pop/hiphop"} },
    { n = "BARBIE GIRL", b = 136, f = "BARBIE_GIRL", a = {}, c = {"movies/tv", "memes"} },
    { n = "WHAT IS LOVE", b = 120, f = "WHAT_IS_LOVE", a = {"haddaway"}, c = {"pop/hiphop", "electronic"} },
    { n = "DRAGOSTEA DIN TEI (NUMA NUMA)", b = 130, f = "DRAGOSTEA_DIN_TEI", a = {"o-zone", "o zone"}, c = {"pop/hiphop", "electronic", "memes"} },
    { n = "STAYIN' ALIVE", b = 103, f = "STAYIN_ALIVE", a = {"the bee gees"}, c = {"pop/hiphop", "rock", "movies/tv"} },
    { n = "CLOSE EYES", b = 114, f = "CLOSE_EYES", a = {"closed eyes", "dvrst"}, c = {"phonk/funk"} },
    { n = "BOOM BOOM BOOM BOOM", b = 120, f = "BOOM_BOOM_BOOM_BOOM", a = {"vengaboys"}, c = {"pop/hiphop", "memes"} },
    { n = "FUNK ESTRANHO", b = 111, f = "FUNK_ESTRANHO", a = {"ALXIKE"}, c = {"phonk/funk"} },
    { n = "GUREN NO YUMIYA", b = 176, f = "GUREN_NO_YUMIYA", a = {"animenz", "attack on titan", "aot"}, c = {"movies/tv", "anime/jpop", "epic"} },
    { n = "IDEA 1", b = 160, f = "IDEA_1", a = {"gibran alcocer"}, c = {"classical"} },
    { n = "COMEDY", b = 88, f = "COMEDY", a = {}, c = {"movies/tv", "anime/jpop"} },
    { n = "LET IT GO", b = 74, f = "LET_IT_GO", a = {"elsa", "frozen", "disney"}, c = {"movies/tv", "memes", "best"} },
    { n = "BETTER OFF ALONE", b = 130, f = "BETTER_OFF_ALONE", a = {"a deejay", "deejay"}, c = {"electronic", "pop/hiphop"} },
    { n = "MY WAR", b = 140, f = "MY_WAR", a = {"boku no sensou", "attack on titan"}, c = {"movies/tv", "anime/jpop"} },
    { n = "AFRICA", b = 90, f = "AFRICA", a = {"toto"}, c = {"electronic", "memes"} },
    { n = "KICK BACK", b = 204, f = "KICK_BACK", a = {"chainsaw man"}, c = {"movies/tv", "anime/jpop"} },
    { n = "REVENGE (CREEPER)", b = 120, f = "REVENGE", a = {"creeper awww", "tryhardninja", "captainsparklez"}, c = {"video games", "memes", "best"} },
    { n = "SPECIALZ", b = 117, f = "SPECIALZ", a = {"jujutsu kaisen", "jjk"}, c = {"movies/tv", "anime/jpop"} },
    { n = "F1", b = 110, f = "F1", a = {"hans zimmer"}, c = {"movies/tv"} },
    { n = "MONTAGEM CORAL", b = 130, f = "MONTAGEM_CORAL", a = {}, c = {"phonk/funk"} },
    { n = "RUNNING IN THE 90S", b = 160, f = "RUNNING_IN_THE_90S", a = {"max coveri"}, c = {"electronic", "memes", "best"} },
    { n = "A CRUEL ANGEL'S THESIS", b = 76, f = "A_CRUEL_ANGELS_THESIS", a = {"neon genesis evangelion"}, c = {"movies/tv", "anime/jpop", "best"} },
    { n = "BLUE BIRD", b = 145, f = "BLUEBIRD", a = {"naruto shippuden"}, c = {"anime/jpop", "movies/tv"} },
    { n = "I'M INVINCIBLE", b = 192, f = "IM_INVINCIBLE", a = {"one piece film red"}, c = {"anime/jpop", "movies/tv"} },
    { n = "L'AMOUR TOUJOURS", b = 160, f = "LAMOUR_TOUJOURS", a = {"gigi d'agostino"}, c = {"sad", "memes"} },
    { n = "AXEL F", b = 130, f = "CRAZY_FROG", a = {"crazy frog"}, c = {"memes", "electronic"} },
    { n = "YOUR GAZE, CREPUSCULAR", b = 144, f = "YOUR_GAZE", a = {"the fragrant flower blooms with dignity", "Manazashi wa Hikari"}, c = {"anime/jpop", "movies/tv", "beautiful", "best"} },
    { n = "SHINZOU WO SASEGEYO!", b = 80, f = "SHINZOU_WO_SASEGEYO", a = {"attack on titan", "dedicate your heart"}, c = {"anime/jpop", "movies/tv"} },
    { n = "2 PHUT HON FUNK", b = 130, f = "2_PHUT_HON", a = {"salesman"}, c = {"phonk/funk", "best"} },
    { n = "I CAN'T HANDLE CHANGE", b = 120, f = "I_CANT_HANDLE_CHANGE", a = {"roar"}, c = {"sad", "rock"} },
    { n = "HANA NI NATTE", b = 200, f = "HANA_NI_NATTE", a = {"the apothecary diaries"}, c = {"anime/jpop", "movies/tv"} },
    { n = "IDEA 9", b = 195, f = "IDEA_9", a = {"gibran alcocer"}, c = {"classical"} },
    { n = "IDEA 22", b = 120, f = "IDEA_22", a = {"gibran alcocer"}, c = {"classical"} },
    { n = "90210", b = 70, f = "A90210", a = {"travis scott"}, c = {"pop/hiphop"} },
    { n = "I BROKE A STRING MAKING THIS PART", b = 120, f = "I_BROKE_A_STRING", a = {}, c = {"beautiful", "best", "epic"} },
    { n = "THE BEGINNING", b = 150, f = "THE_BEGINNING", a = {"flawed mangoes"}, c = {"beautiful"} },
    { n = "GYMNOPÉDIE NO. 1", b = 54, f = "GYMNOPEDIE_NO1", a = {"satie", "gymnopedie"}, c = {"classical"} },
    { n = "CRY FOR ME (feat. 愛海)", b = 92, f = "CRY_FOR_ME_MICHITA", a = {}, c = {"beautiful", "sad"} },
    { n = "DARK IS THE NIGHT", b = 120, f = "DARK_IS_THE_NIGHT", a = {"Nikita Bogoslovsky"}, c = {"sad"} },
    { n = "MY WAY", b = 80, f = "MY_WAY", a = {"frank sinatra"}, c = {} },
    { n = "STILL D.R.E.", b = 92, f = "STILL_DRE", a = {"snoop dogg", "still dre"}, c = {"pop/hiphop", "best"} },
    { n = "THE BLUE DANUBE", b = 120, f = "THE_BLUE_DANUBE", a = {"squid game"}, c = {"classical"} },
    { n = "NEVER BE ALONE", b = 105, f = "NEVER_BE_ALONE", a = {"fnaf", "five nights at freddy's", "shadrow"}, c = {"video games"} },
    { n = "RUDER BUSTER", b = 130, f = "RUDER_BUSTER", a = {"toby fox"}, c = {"video games", "deltarune"} },
    { n = "LOVER IS A DAY", b = 90, f = "LOVER_IS_A_DAY", a = {"cuco"}, c = {} },
    { n = "DANDELIONS", b = 100, f = "DANDELIONS", a = {}, c = {} },
    { n = "MY KIND OF WOMAN", b = 90, f = "MY_KIND_OF_WOMAN", a = {"mac demarco"}, c = {} },
    { n = "WHEN I MET YOU", b = 70, f = "WHEN_I_MET_YOU", a = {"apo hiking society"}, c = {} },
    { n = "SADNESS AND SORROW", b = 75, f = "SADNESS_AND_SORROW", a = {"naruto shippuden", "sadness & sorrow"}, c = {"anime/jpop", "movies/tv"} },
    { n = "THIS IS WHAT FALLING IN LOVE FEELS LIKE", b = 80, f = "THIS_IS_WHAT_FALLING_IN_LOVE", a = {"jvke"}, c = {"beautiful", "pop/hiphop"} },
    { n = "CHA-LA HEAD-CHA-LA", b = 154, f = "CHA_LA_HEAD_CHA_LA", a = {"dragon ball z"}, c = {"anime/jpop", "movies/tv", "best"} },
    { n = "UWA!! SO TEMPERATE♫", b = 130, f = "UWA_SO_TEMPERATE", a = {"toby fox"}, c = {"undertale", "video games"} },
    { n = "WE WERE ANGELS", b = 148, f = "WE_WERE_ANGELS", a = {"dragon ball z"}, c = {"anime/jpop", "movies/tv"} },
    { n = "WIEGE", b = 75, f = "WIEGE", a = {"alien stage"}, c = {"movies/tv"} },
    { n = "DEPARTURE!", b = 150, f = "DEPARTURE", a = {"hunter x hunter"}, c = {"movies/tv", "anime/jpop"} },
    { n = "RUE DES TROIS FRERES", b = 120, f = "RUE_DES_TROIS_FRERES", a = {}, c = {"classical"} },
    { n = "IT'S TV TIME!", b = 148, f = "ITS_TV_TIME", a = {"toby fox"}, c = {"deltarune", "video games"} },
    { n = "RACHMANINOFF - CONCERTO OP. 30 NO. 3", b = 150, f = "CONCERTO_OP30_NO3", a = {"rachmaninoff"}, c = {"classical"} },
    { n = "PEER GYNT OP. 46 NO. 1 (MORNING MOOD)", b = 72, f = "MORNING_MOOD", a = {"grow a garden"}, c = {"classical", "memes", "video games"} },
    { n = "LISZT - ETUDE NO. 3 (UN SOSPIRO)", b = 25, f = "ETUDE_NO3_UN_SOSPIRO", a = {"franz liszt"}, c = {"classical"} },
    { n = "SCHUBERT - SERENADE", b = 58, f = "SERENADE", a = {"franz liszt"}, c = {"classical"} },
    { n = "POLONAISE IN F SHARP MINOR OP. 44", b = 100, f = "POLONAISE", a = {"frederic chopin"}, c = {"classical"} },
    { n = "VIENNA", b = 120, f = "VIENNA", a = {"billy joel"}, c = {} },
    { n = "ONE SUMMER'S DAY", b = 78, f = "ONE_SUMMERS_DAY", a = {"spirited away", "studio ghibli", "joe hisaishi"}, c = {"beautiful", "movies/tv", "anime/jpop"} },
    { n = "LE MONDE", b = 100, f = "LE_MONDE", a = {}, c = {"best"} },
    { n = "JUDAS", b = 130, f = "JUDAS", a = {"lady gaga"}, c = {"pop/hiphop"} },
    { n = "GYMNOPÉDIE NO. 2", b = 48, f = "GYMONPEDIE_NO2", a = {"satie"}, c = {"classical"} },
    { n = "LIKE HIM (BEST PART)", b = 94, f = "LIKE_HIM_BEST", a = {"chromakopia", "tyler the creator"}, c = {"beautiful", "best", "peak", "pop/hiphop", "epic"} },
    { n = "WATERFALL", b = 70, f = "WATERFALL", a = {"toby fox"}, c = {"video games", "undertale"} },
    { n = "KISS THE RAIN", b = 58, f = "KISS_THE_RAIN", a = {"yiruma"}, c = {} },
    { n = "KAMADO TANJIRO NO UTA", b = 151, f = "KAMADO_TANJIRO_NO_UTA", a = {"demon slayer"}, c = {"anime/jpop", "movies/tv"} },
    { n = "ON MY WAY", b = 85, f = "ON_MY_WAY", a = {"alan walker", "ncs", "no copyright sounds"}, c = {"electronic"} },
    { n = "7 YEARS", b = 60, f = "A7_YEARS", a = {"lukas graham"}, c = {"pop/hiphop", "sad", "best"} },
    { n = "PIANO MAN", b = 80, f = "PIANO_MAN", a = {"billy joel"}, c = {} },
    { n = "NIGHT DANCER", b = 118, f = "NIGHT_DANCER", a = {"imase"}, c = {"pop/hiphop", "best"} },
    { n = "LET YOU BREAK MY HEART AGAIN", b = 73, f = "LET_YOU_BREAK_MY_HEART_AGAIN", a = {"laufey"}, c = {"sad"} },
    { n = "WHAT WAS I MADE FOR", b = 80, f = "WHAT_WAS_I_MADE_FOR", a = {"billie eilish"}, c = {"movies/tv", "pop/hiphop"} },
    { n = "SPAWN", b = 140, f = "SPAWN", a = {"toby fox"}, c = {"deltarune", "video games"} },
    { n = "ALL I WANT FOR CHRISTMAS IS YOU", b = 70, f = "ALL_I_WANT_FOR_CHRISTMAS_IS_YOU", a = {"mariah carey"}, c = {"pop/hiphop", "seasonal"} },
    { n = "IN HELL WE LIVE, LAMENT", b = 65, f = "IN_HELL_WE_LIVE", a = {"mili", "limbus company"}, c = {"video games"} },
    { n = "SPOOKY SCARY SKELETONS", b = 225, f = "SPOOKY_SCARY_SKELETONS", a = {"halloween"}, c = {"creepy/weirdcore", "best"} },
    { n = "A HOME FOR FLOWERS", b = 54, f = "A_HOME_FOR_FLOWERS", a = {}, c = {"omori", "video games"} },
    { n = "MONTAGEM XONADA", b = 130, f = "MONTAGEM_XONADA", a = {"MXZI"}, c = {"phonk/funk"} },
    { n = "BLACK KNIFE", b = 148, f = "BLACK_KNIFE", a = {"toby fox"}, c = {"deltarune", "video games"} },
    { n = "RENAI CIRCULATION", b = 120, f = "RENAI_CIRCULATION", a = {"bakemonogatari"}, c = {"anime/jpop", "memes", "best"} },
    { n = "CHIISANA KOI NO UTA", b = 100, f = "CHIISANA_KOI_NO_UTA", a = {}, c = {"anime/jpop", "movies/tv", "best"} },
    { n = "WHERE OUR BLUE IS", b = 152, f = "WHERE_OUR_BLUE_IS", a = {"tatsuya kitani", "jjk", "jujutsu kaisen"}, c = {"anime/jpop", "movies/tv"} },
    { n = "CHAMBER OF REFLECTION", b = 128, f = "CHAMBER_OF_REFLECTION", a = {"mac demarco"}, c = {"sad", "beautiful", "best"} },
    { n = "SWAN LAKE", b = 100, f = "SWAN_LAKE", a = {"tchaikovsky"}, c = {"classical"} },
    { n = "BUTCHER VANITY", b = 142, f = "BUTCHER_VANITY", a = {"vane lily", "forsaken", "roblox"}, c = {"video games"} },
    { n = "THIS IS HALLOWEEN", b = 160, f = "THIS_IS_HALLOWEEN", a = {}, c = {"creepy/weirdcore"} },
    { n = "CAN'T HELP FALLING IN LOVE", b = 120, f = "CANT_HELP_FALLING_IN_LOVE", a = {"elvis presley"}, c = {} },
    { n = "LIKE HIM", b = 94, f = "LIKE_HIM", a = {"tyler the creator", "chromakopia"}, c = {"pop/hiphop", "beautiful", "best"} },
    { n = "CRUCIFIED", b = 144, f = "CRUCIFIED", a = {"army of lovers"}, c = {"pop/hiphop"} },
    { n = "BLACK CATCHER", b = 88, f = "BLACK_CATCHER", a = {"black clover"}, c = {"anime/jpop", "movies/tv"} },
    { n = "LOVELY", b = 115, f = "LOVELY", a = {"billie eilish", "khalid"}, c = {"pop/hiphop"} },
    { n = "HEY KIDS", b = 87, f = "HEY_KIDS", a = {}, c = {"creepy/weirdcore"} },
    { n = "SNOWMAN", b = 105, f = "SNOWMAN", a = {"christmas", "sia"}, c = {"pop/hiphop"} },
    { n = "PIXEL PEEKER POLKA (DON'T TOUCH MY PIZZA)", b = 145, f = "PIXEL_PEEKER_POLKA", a = {"kevin macleod"}, c = {"memes"} },
    { n = "FAST", b = 86, f = "FAST", a = {"juice wrld"}, c = {"pop/hiphop", "sad"} },
    { n = "GYMNOPÉDIE NO. 3", b = 48, f = "GYMNOPEDIE_NO3", a = {"satie"}, c = {"classical"} },
    { n = "REFLECTIONS", b = 104, f = "REFLECTIONS", a = {"toshifumi hinata"}, c = {"anime/jpop", "best"} },
    { n = "LOVE STORY", b = 180, f = "LOVE_STORY", a = {"indila"}, c = {} },
    { n = "HELLO (ADELE)", b = 85, f = "HELLO_ADELE", a = {"adele"}, c = {"pop/hiphop"} },
    { n = "LET IT GO X LET HER GO", b = 120, f = "LET_IT_GO_X_LET_HER_GO", a = {"frozen"}, c = {} },
    { n = "I WONDER", b = 90, f = "I_WONDER", a = {"kanye west", "graduation"}, c = {"pop/hiphop", "beautiful", "best"} },
    { n = "RANSOM", b = 180, f = "RANSOM", a = {"lil tecca"}, c = {"pop/hiphop"} },
    { n = "LET HER GO", b = 120, f = "LET_HER_GO", a = {"passenger"}, c = {"memes", "pop/hiphop"} },
    { n = "TIMELESS", b = 120, f = "TIMELESS", a = {"the weeknd", "the weekend", "playboi carti"}, c = {"pop/hiphop"} },
    { n = "JUST THE TWO OF US", b = 120, f = "JUST_THE_TWO_OF_US", a = {"jazz"}, c = {} },
    { n = "TEK IT", b = 147, f = "TEK_IT", a = {"cafune"}, c = {} },
    { n = "FLY, MY WINGS", b = 72, f = "FLY_MY_WINGS", a = {"limbus company", "mili", "fly my wings"}, c = {"video games"} },
    { n = "AI♡SCREAM!", b = 135, f = "AI_SCREAM", a = {"aiscream", "ai scream"}, c = {"anime/jpop"} },
    { n = "HOLLOW KNIGHT MAIN THEME", b = 55, f = "HOLLOW_KNIGHT_MAIN_THEME", a = {}, c = {"video games"} },
    { n = "HIDE", b = 100, f = "HIDE", a = {"dorian concept", "hide dorian concept"}, c = {"beautiful"} },
    { n = "LAST GOODBYE", b = 180, f = "LAST_GOODBYE", a = {"toby fox"}, c = {"undertale", "video games", "best", "epic"} },
    { n = "DAD BATTLE (FNF)", b = 180, f = "DAD_BATTLE", a = {"friday night funkin", "kawai sprite"}, c = {"video games"} },
    { n = "YOUR POWER", b = 130, f = "YOUR_POWER", a = {"billie eilish"}, c = {"pop/hiphop"} },
    { n = "WE ARE NUMBER ONE", b = 168, f = "WE_ARE_NUMBER_ON", a = {}, c = {"memes"} },
    { n = "NEW HOME", b = 100, f = "NEW_HOME", a = {}, c = {} },
    { n = "DIE FOR YOU", b = 66, f = "DIE_FOR_YOU", a = {"the weeknd"}, c = {"pop/hiphop", "best"} },
    { n = "DIRTMOUTH", b = 87, f = "DIRTMOUTH", a = {"hollow knight"}, c = {"video games"} },
    { n = "NERVES (FNF VS GARCELLO)", b = 100, f = "NERVES", a = {"friday night funkin"}, c = {"video games"} },
    { n = "SWEET DREAMS", b = 125, f = "SWEET_DREAMS", a = {"sweet dreams are made of this"}, c = {"pop/hiphop", "best"} },
    { n = "HERO (LIMBUS COMPANY)", b = 220, f = "HERO", a = {"mili"}, c = {"video games", "best"} },
    { n = "SILLY BILLY (FNF)", b = 173, f = "SILLY_BILLY", a = {"friday night funkin"}, c = {"video games"} },
    { n = "VAN GOGH", b = 110, f = "VAN_GOGH", a = {}, c = {"classical", "beautiful"} },
    { n = "GONE ANGELS", b = 188, f = "GONE_ANGELS", a = {"limbus company", "mili"}, c = {"video games"} },
    { n = "ONE OF THE GIRLS", b = 88, f = "ONE_OF_THE_GIRLS", a = {"idol", "the weeknd"}, c = {"pop/hiphop", "movies/tv"} },
    { n = "ROI (VIDEOCLUB)", b = 110, f = "ROI", a = {}, c = {"pop/hiphop", "best"} },
    { n = "PASILYO", b = 125, f = "PASILYO", a = {"sunkissed lola"}, c = {} },
    { n = "ROBBERY", b = 80, f = "ROBBERY", a = {"juice wrld"}, c = {"pop/hiphop", "sad"} },
    { n = "CHILDREN", b = 137, f = "CHILDREN", a = {"robert miles"}, c = {"electronic", "sad", "best"} },
    { n = "CONGRATULATIONS", b = 60, f = "CONGRATULATIONS", a = {"mac miller"}, c = {"beautiful", "sad"} },
    { n = "IT'S RAINING SOMEWHERE ELSE", b = 96, f = "ITS_RAINING_SOMEWHERE_ELSE", a = {"toby fox"}, c = {"video games", "undertale"} },
    { n = "WE NOT LIKE YOU", b = 155, f = "WE_NOT_LIKE_U", a = {"nettspend"}, c = {"pop/hiphop", "memes"} },
    { n = "FLIGHT (MAN OF STEEL)", b = 80, f = "FLIGHT", a = {"hans zimmer"}, c = {"movies/tv"} },
    { n = "KEEP UP (ODETARI)", b = 135, f = "KEEP_UP", a = {}, c = {"pop/hiphop", "electronic"} },
    { n = "A TALE OF SIX TRILLION YEARS AND A NIGHT", b = 165, f = "A_TALE_OF_SIX", a = {"Rokuchonen to Ichiya Monogatari", "a tale of six trillion years and a night"}, c = {"electronic", "anime/jpop", "movies/tv"} },
    { n = "MULTO", b = 104, f = "MULTO", a = {"ghost", "cup of joe"}, c = {"pop/hiphop", "best"} },
    { n = "YLANG YLANG", b = 71, f = "YLANG_YLANG", a = {}, c = {"sad", "beautiful", "memes", "best"} },
    { n = "LAST CHRISTMAS", b = 120, f = "LAST_CHRISTMAS", a = {"wham"}, c = {"pop/hiphop", "best", "seasonal"} },
    { n = "CREEPIN'", b = 98, f = "CREEPIN", a = {"metro boomin", "the weeknd", "21 savage"}, c = {"pop/hiphop", "best"} },
    { n = "FEEL GOOD INC", b = 100, f = "FEEL_GOOD_INC", a = {"gorillaz"}, c = {"pop/hiphop", "rock", "best"} },
    { n = "ALL STAR", b = 100, f = "ALL_STAR", a = {"shrek", "smash mouth"}, c = {"movies/tv", "memes"} },
    { n = "SUPER SMASH BROS. ULTIMATE", b = 145, f = "SUPER_SMASH_BROS", a = {"super smash bros"}, c = {"video games"} },
    { n = "NEVER SEE ME AGAIN", b = 178, f = "NEVER_SEE_ME_AGAIN", a = {"kanye west"}, c = {"pop/hiphop", "best"} },
    { n = "BIRDLAND", b = 155, f = "BIRDLAND", a = {"jazz"}, c = {} },
    { n = "AMOUR PLASTIQUE", b = 120, f = "AMOUR_PLASTIQUE", a = {"napolean", "theres nothing we can do", "videoclub"}, c = {"sad", "memes"} },
    { n = "GEOMETRICAL DOMINATOR", b = 80, f = "GEOMETRICAL_DOMINATOR", a = {"gd", "waterflame"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "SLOW DANCING IN THE DARK", b = 89, f = "SLOW_DANCING_IN", a = {"joji"}, c = {"sad", "pop/hiphop"} },
    { n = "HOME (UNDERTALE)", b = 115, f = "HOME", a = {"toby fox"}, c = {"undertale", "video games"} },
    { n = "MRS MAGIC", b = 120, f = "MRS_MAGIC", a = {"strawberry guy"}, c = {} },
    { n = "CALL OUT MY NAME", b = 67, f = "CALL_OUT_MY_NAME", a = {"the weeknd"}, c = {"pop/hiphop"} },
    { n = "GOLDEN BROWN", b = 94, f = "GOLDEN_BROW", a = {"the stranglers"}, c = {"rock"} },
    { n = "THE REAL SLIM SHADY", b = 105, f = "THE_REAL_SLIM_SHADY", a = {"eminem"}, c = {"pop/hiphop"} },
    { n = "AROUND THE WORLD", b = 121, f = "AROUND_THE_WORLD", a = {"atc", "la la la"}, c = {"electronic", "pop/hiphop"} },
    { n = "ALL ROADS LEAD TO ROME", b = 120, f = "NEW_COMPUTERS", a = {"girlfriends", "new computers"}, c = {"memes", "best"} },
    { n = "TIME", b = 60, f = "TIME", a = {"hans zimmer", "inception"}, c = {"movies/tv", "beautiful", "epic"} },
    { n = "THIS IS WHAT SPACE FEELS LIKE", b = 130, f = "THIS_IS_WHAT_SPACE", a = {"jvke"}, c = {"beautiful", "pop/hiphop"} },
    { n = "PROPOSE (9LANA)", b = 126, f = "PROPOSE", a = {"Naishi no Pierced Earrings", "propose", "9lana", "vocaloid"}, c = {"anime/jpop", "best", "epic"} },
    { n = "BEAUTIFUL IN WHITE", b = 120, f = "BEAUTIFUL_IN_WHITE", a = {"westlife"}, c = {} },
    { n = "KISS OF DEATH", b = 122, f = "KISS_OF_DEATH", a = {"darling in the franxx", "darling and the franxx"}, c = {"anime/jpop", "beautiful", "best", "epic", "movies/tv"} },
    { n = "TRANSCEDENTAL ETUDE NO. 4 (MAZEPPA)", b = 120, f = "TRANSCEDENTAL_ETUDE_4", a = {"franz liszt"}, c = {"classical", "best", "epic"} },
    { n = "VOILÀ", b = 102, f = "VOILA", a = {"voila"}, c = {} },
    { n = "JINGLE BELLS", b = 110, f = "JINGLE_BELLS", a = {"holidays", "christmas", "one horse open sleigh"}, c = {"seasonal"} },
    { n = "SANTA CLAUS IS COMING TO TOWN", b = 120, f = "SANTA_CLAUS_IS_COMING", a = {"christmas", "holidays"}, c = {"seasonal"} },
    { n = "SINKING TOWN", b = 125, f = "SINKING_TOWN", a = {"sinking town", "shizumeru machi"}, c = {"anime/jpop", "best"} },
    { n = "JINGLE BELL ROCK", b = 138, f = "JINGLE_BELL_ROCK", a = {"christmas", "holidays"}, c = {"seasonal", "rock", "best"} },
    { n = "LIFE WILL CHANGE (PERSONA 5)", b = 130, f = "LIFE_WILL_CHANGE", a = {"persona 5"}, c = {"video games", "anime/jpop"} },
    { n = "TREACHERY (BLEACH)", b = 90, f = "TREACHERY", a = {}, c = {"anime/jpop", "movies/tv", "epic", "best"} },
    { n = "MERRY CHRISTMAS, MR LAWRENCE", b = 102, f = "MERRY_CHRISTMAS_MR_LAWRENCE", a = {"merry christmas mr lawrence", "holidays"}, c = {"anime/jpop"} },
    { n = "DECK THE HALLS", b = 144, f = "DECK_THE_HALLS", a = {"holidays", "christmas"}, c = {"seasonal", "beautiful"} },
    { n = "THE ABYSS", b = 70, f = "THE_ABYSS", a = {"the weeknd", "lana del ray"}, c = {"pop/hiphop"} },
    { n = "IN THE POOL", b = 91, f = "IN_THE_POOL", a = {"chainsaw man reze arc"}, c = {"anime/jpop", "movies/tv", "best"} },
    { n = "THANG DIEN", b = 120, f = "THANG_DIEN", a = {"justatea", "justatee"}, c = {} },
    { n = "HERE TO STAY (BLEACH)", b = 70, f = "HERE_TO_STAY", a = {}, c = {"anime/jpop", "movies/tv"} },
    { n = "ONCE UPON A DECEMBER", b = 120, f = "ONCE_UPON_A_DECEMBER", a = {"anastasia", "holidays", "christmas"}, c = {"seasonal", "movies/tv"} },
    { n = "LEAVE THE DOOR OPEN", b = 74, f = "LEAVE_THE_DOOR_OPEN", a = {"bruno mars"}, c = {"pop/hiphop"} },
    { n = "IRIS OUT", b = 135, f = "IRIS_OUT", a = {"reze arc", "chainsaw man reze arc"}, c = {"anime/jpop", "movies/tv"} },
    { n = "DIED IN YOUR ARMS", b = 123, f = "DIED_IN_YOUR_ARMS", a = {"i just died in your arms tonight", "cutting crew", "die in your arms"}, c = {"rock", "sad"} },
    { n = "I HATE U, I LOVE U", b = 90, f = "I_HATE_U_I_LOVE_U", a = {"gnash", "olivia o'brien"}, c = {"pop/hiphop", "sad"} },
    { n = "SAITAMA'S THEME", b = 84, f = "SAITAMAS_THEME", a = {"one punch man", "saitamas theme sad", "saitamas sad theme"}, c = {"anime/jpop", "movies/tv", "sad", "beautiful"} },
    { n = "FLIGHT OF THE BUMBLEBEE", b = 190, f = "FLIGHT_OF_THE_BUMBLEBEE", a = {}, c = {"classical"} },
    { n = "WE WISH YOU A MERRY CHRISTMAS", b = 160, f = "WE_WISH_YOU_A_MERRY", a = {"holidays", "christmas"}, c = {"seasonal"} },
    { n = "THIS IS HOME", b = 130, f = "THIS_IS_HOME", a = {"cavetown"}, c = {} },
    { n = "THE WINNER TAKES IT ALL", b = 126, f = "THE_WINNER_TAKES_IT_ALL", a = {"abba"}, c = {"pop/hiphop"} },
    { n = "THROUGH PATCHES OF VIOLET", b = 160, f = "THROUGH_PATCHES_OF_VIOLET", a = {"mili", "limbus company"}, c = {"video games", "electronic"} },
    { n = "BINKS' RUM", b = 120, f = "BINKS_RUM", a = {"one piece", "binks sake"}, c = {"anime/jpop", "movies/tv"} },
    { n = "HER", b = 216, f = "HER_JVKE", a = {"jvke", "golden hour"}, c = {"sad", "pop/hiphop", "beautiful"} },
    { n = "THEORY OF EVERYTHING", b = 240, f = "THEORY_OF_EVERYTHING", a = {"gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "CYCLES", b = 140, f = "CYCLES", a = {"djvi", "gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "XSTEP", b = 130, f = "XSTEP", a = {"djvi", "gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "JUMPER", b = 134, f = "JUMPER", a = {"waterflame", "gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "DRY OUT", b = 140, f = "DRY_OUT", a = {"DJVI", "gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "POLARGEIST", b = 163, f = "POLARGEIST", a = {"polergeist", "gd"}, c = {"video games", "geometry dash", "electronic"} },
    { n = "BASE AFTER BASE", b = 143, f = "BASE_AFTER_BASE", a = {"djvi", "gd"}, c = {"video games", "electronic", "geometry dash"} },
    { n = "ANIMATION WARRIOR THEME (ORBIT)", b = 190, f = "ANIMATION_WARRIOR_THEME", a = {"mindcap", "gd", "nighthawk22"}, c = {"video games", "electronic", "geometry dash", "best"} },
    { n = "BACK ON TRACK", b = 144, f = "BACK_ON_TRACK", a = {"djvi", "gd"}, c = {"geometry dash", "video games", "electronic", "best"} },
    { n = "KIDS (STRANGER THINGS)", b = 63, f = "KIDS", a = {}, c = {"movies/tv"} },
    { n = "POSTER BOY", b = 120, f = "POSTER_BOY", a = {"2hollis"}, c = {"pop/hiphop"} },
    { n = "EVERY LIVING BREATHING MOMENT", b = 50, f = "EVERY_LIVING_BREATHING", a = {}, c = {} },
    { n = "SAD!", b = 150, f = "SAD_XXX", a = {"xxxtentacion"}, c = {"pop/hiphop", "sad"} },
    { n = "AUGUST 10", b = 130, f = "AUGUST_10", a = {}, c = {"sad"} },
    { n = "TOOK HER TO THE O'", b = 80, f = "TOOK_HER_TO_THE_O", a = {"king von"}, c = {"pop/hiphop", "memes"} },
    { n = "LET GO (ARK PATROL)", b = 82, f = "LET_GO", a = {}, c = {} },
    { n = "SUCCESSION MAIN THEME", b = 144, f = "SUCCESSION_THEME", a = {"succession title theme"}, c = {"movies/tv", "memes"} },
    { n = "CUTE DEPRESSED", b = 150, f = "CUTE_DEPRESSED", a = {"lost umbrella", "brazilian funk"}, c = {"phonk/funk"} },
    { n = "FLOWER DANCE", b = 80, f = "FLOWER_DANCE", a = {"DJ okawari"}, c = {} },
    { n = "KILLSWITCH LULLABY", b = 125, f = "KILLSWITCH_LULLABY", a = {"flawed mangoes"}, c = {"beautiful", "best"} },
    { n = "ASCENSION", b = 125, f = "ASCENSION", a = {"tony ann"}, c = {"beautiful", "epic"} },
    { n = "BLIND SPOTS 2", b = 120, f = "BLIND_SPOTS_2", a = {"c418"}, c = {"video games", "minecraft"} },
    { n = "TETORIS", b = 167, f = "TETORIS", a = {"kasane teto"}, c = {"anime/jpop"} },
    { n = "MEANINGFUL LOVE", b = 78, f = "MEANINGFUL_LOVE", a = {}, c = {"memes"} },
    { n = "BEGINNING", b = 88, f = "BEGINNING", a = {"c418"}, c = {"minecraft", "video games"} },
    { n = "CORNFIELD CHASE", b = 100, f = "CORNFIELD_CHASE", a = {"interstellar", "hans zimmer"}, c = {"movies/tv", "epic", "beautiful"} },
    { n = "DREAM LANTERN", b = 85, f = "DREAM_LANTERN", a = {"sparkle", "your name", "radwimps", "kimi no na wa"}, c = {"anime/jpop", "beautiful", "best"} },
    { n = "TAKE ME BACK HOME (LOW CORTISOL)", b = 128, f = "TAKE_ME_BACK_HOME", a = {"Ai Đưa Em Về", "ai dua em ve", "cortisol"}, c = {"pop/hiphop", "best"} },
    { n = "NEVADA (IMPOSSIBLE)", b = 120, f = "NEVADA", a = {}, c = {"electronic"} },
    { n = "BLIND SPOTS", b = 100, f = "BLIND_SPOTS", a = {"c418"}, c = {"minecraft", "video games"} },
    { n = "BEGINNING 2", b = 100, f = "BEGINNING_2", a = {"c418"}, c = {"minecraft", "video games"} },
    { n = "DAIJOUBU!", b = 93, f = "DAIJOUBU", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "MY FEELINGS", b = 72, f = "MY_FEELINGS", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "BABYDOLL", b = 165, f = "BABYDOLL", a = {"dominic fike"}, c = {"rock", "pop/hiphop"} },
    { n = "I STILL LOVE YOU", b = 76, f = "I_STILL_LOVE_YOU", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "ILLUSIONARY DAYTIME", b = 90, f = "ILLUSIONARY_DAYTIME", a = {"trackmaker"}, c = {"electronic"} },
    { n = "MONTAGEM HIKARI", b = 125, f = "MONTAGEM_HIKARI", a = {}, c = {"phonk/funk"} },
    { n = "ALORS ON DANSE", b = 120, f = "ALORS_ON_DANSE", a = {"stromae"}, c = {"pop/hiphop", "electronic"} },
    { n = "POEM PANIC!", b = 110, f = "POEM_PANIC", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "ENGRAVINGS", b = 140, f = "ENGRAVINGS", a = {"ethan bortnick"}, c = {} },
    { n = "DOKI DOKI LITERATURE CLUB!", b = 110, f = "DOKI_DOKI_LITERATURE_CLUB", a = {}, c = {"video games", "ddlc"} },
    { n = "OHAYOU SAYORI!", b = 112, f = "OHAYOU_SAYORI", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "CHAMPAGNE COAST", b = 120, f = "CHAMPAGNE_COAST", a = {"blood orange"}, c = {} },
    { n = "PLAY WITH ME", b = 110, f = "PLAY_WITH_ME", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "BABY", b = 130, f = "BABY", a = {"justin bieber"}, c = {"pop/hiphop"} },
    { n = "NUKE POWDER (THINKING SPACE II)", b = 150, f = "NUKE_POWDER", a = {"thinking space 2"}, c = {"video games", "geometry dash", "electronic"} },
    { n = "FLUXXWAVE", b = 140, f = "FLUXXWAVE", a = {}, c = {"electronic"} },
    { n = "MY CONFESSION", b = 82, f = "MY_CONFESSION", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "NO BATIDÃO", b = 130, f = "NO_BATIDAO", a = {"no batidao", "brazilian funk", "zxkai", "slxughter"}, c = {"phonk/funk", "best"} },
    { n = "I WANT YOU TO TELL ME THE MOON IS BEAUTIFUL!", b = 159, f = "I_WANT_YOU_TO_TELL_ME", a = {}, c = {"anime/jpop"} },
    { n = "OKAY, EVERYONE!", b = 110, f = "OKAY_EVERYONE", a = {"doki doki literature club"}, c = {"video games", "ddlc"} },
    { n = "FIREWORKS", b = 95, f = "FIREWORKS", a = {"daoko"}, c = {"anime/jpop"} },
    { n = "SUPER SHY", b = 150, f = "SUPER_SHY", a = {"new jeans"}, c = {"pop/hiphop"} },
    { n = "CARAMELLDANSEN", b = 160, f = "CARAMELLDANSEN", a = {}, c = {"pop/hiphop", "electronic", "memes"} },
    { n = "JEOPARDY THEME", b = 120, f = "JEOPARDY_THEME", a = {}, c = {"memes"} },
    { n = "CALL ME MAYBE", b = 120, f = "CALL_ME_MAYBE", a = {}, c = {"pop/hiphop"} },
    { n = "DREITON - BEST PART", b = 80, f = "DREITON_BEST_PART", a = {"c418"}, c = {"minecraft", "video games", "beautiful", "best"} },
    { n = "SWEETLY", b = 118, f = "SWEETLY", a = {"lord kael"}, c = {} },
    { n = "HOMELANDER MASHUP", b = 60, f = "HOMELANDER_MASHUP", a = {"the boys", "finale"}, c = {"movies/tv"} },
    { n = "INSTUPENDO", b = 110, f = "INSTUPENDO", a = {"comfort chain"}, c = {} },
    { n = "IMPOSTER SYNDROME", b = 120, f = "IMPOSTER_SYNDROME", a = {"sidney gish"}, c = {"pop/hiphop"} },
    { n = "THUNDERSTRUCK", b = 133, f = "THUNDERSTRUCK", a = {"acdc"}, c = {"rock"} },
    { n = "CALL OF SILENCE", b = 120, f = "CALL_OF_SILENCE", a = {"attack on titan", "aot"}, c = {"anime/jpop", "movies/tv"} },
    { n = "CHARIOTS OF FIRE THEME", b = 126, f = "CHARIOTS_OF_FIRE", a = {}, c = {"memes", "movies/tv"} },
    { n = "THE X-FILES (ILLUMINATI THEME)", b = 120, f = "THE_X_FILES", a = {}, c = {"memes"} },
    { n = "AQUATIC AMBIENCE", b = 72, f = "AQUATIC_AMBIENCE", a = {"donkey kong"}, c = {"video games", "nintendo"} },
    { n = "JE TE LAISSERAI DES MOTS", b = 125, f = "JE_TE_LAISSERAI_DES_MOTS", a = {}, c = {"sad"} },
    { n = "YOUR LOVE IS MY DRUG", b = 120, f = "YOUR_LOVE_IS_MY_DRUG", a = {}, c = {"sad"} },
    { n = "VICTORY", b = 128, f = "VICTORY", a = {"two steps from hell"}, c = {"epic"} },
    { n = "VICTORY (BEST PART)", b = 120, f = "VICTORY_BEST_PART", a = {"two steps from hell"}, c = {"epic"} },
    { n = "STAY (ZEDD)", b = 107, f = "STAY_ZEDD", a = {"zedd", "alessia cara"}, c = {"electronic"} },
    { n = "A TOWN WITH AN OCEAN VIEW", b = 80, f = "A_TOWN_WITH_AN_OCEAN_VIEW", a = {"joe hisaishi", "kiki's delivery service"}, c = {"anime/jpop", "movies/tv"} },
    { n = "SNOWDIN TOWN", b = 120, f = "SNOWDIN_TOWN", a = {"toby fox"}, c = {"undertale", "video games"} },
    { n = "NEW DROP", b = 120, f = "NEW_DROP", a = {"don toliver"}, c = {"pop/hiphop"} },
    { n = "YARA YARA YA PHONK", b = 93, f = "YARA_YARA_YA_PHONK", a = {}, c = {"memes", "phonk/funk"} },
    { n = "CHEAP THRILLS", b = 92, f = "CHEAP_THRILLS", a = {"sia", "sean paul"}, c = {"pop/hiphop"} },
    { n = "SÃO PAULO", b = 125, f = "SAO_PAULO", a = {"the weeknd", "sau paulo"}, c = {"pop/hiphop"} },
    { n = "CLARITY", b = 130, f = "CLARITY_ZEDD", a = {"zedd"}, c = {"electronic", "best"} },
    { n = "SO EASY (TO FALL IN LOVE)", b = 141, f = "SO_EASY", a = {"olivia dean"}, c = {"pop/hiphop"} },
    { n = "HEXAGON FORCE", b = 164, f = "HEXAGON_FORCE", a = {"waterflame"}, c = {"geometry dash", "video games", "electronic"} },
    { n = "BACK TO FRIENDS", b = 92, f = "BACK_TO_FRIENDS", a = {"sombr"}, c = {"sad", "pop/hiphop", "rock"} },
    { n = "CLOSER", b = 93, f = "CLOSER", a = {"the chainsmokers", "halsey"}, c = {"pop/hiphop", "electronic", "best"} },
    { n = "RED SWAN", b = 132, f = "RED_SWAN", a = {"yoshiki", "hyde", "attack on titan", "aot"}, c = {"anime/jpop", "movies/tv"} },
    { n = "IN THE SEA", b = 102, f = "IN_THE_SEA", a = {"chainsaw man the movie", "chainsaw man reze arc"}, c = {"anime/jpop", "movies/tv", "best"} },
    { n = "EMPIRE STATE OF MIND", b = 80, f = "EMPIRE_STATE_OF_MIND", a = {"alicia keys", "jay z"}, c = {"pop/hiphop", "best"} },
    { n = "DATING FIGHT!", b = 140, f = "DATING_FIGHT", a = {"toby fox"}, c = {"undertale", "video games"} },
    { n = "EARRINGS", b = 80, f = "EARRINGS", a = {"malcom todd"}, c = {"pop/hiphop"} },
    { n = "CALIFORNIA GURLS", b = 125, f = "CALIFORNIA_GURLS", a = {"katy perry", "snoop dogg"}, c = {"pop/hiphop"} },
    { n = "LOSE MY MIND", b = 110, f = "LOSE_MY_MIND", a = {"don toliver", "doja cat", "f1", "f1 movie", "f1 the movie"}, c = {"pop/hiphop", "movies/tv", "best"} },
    { n = "ELECTROMAN ADVENTURES", b = 180, f = "ELECTROMAN_ADVENTURES", a = {"waterflame"}, c = {"video games", "geometry dash", "electronic"} },
    { n = "SELF AWARE", b = 80, f = "SELF_AWARE", a = {"temper city"}, c = {"rock", "pop/hiphop", "sad"} },
    { n = "WEATHERGIRL", b = 169, f = "WEATHERGIRL", a = {"flavor foley"}, c = {} },
    { n = "STUPID SONG", b = 127, f = "STUPID_SONG", a = {"olivia rodrigo"}, c = {"pop/hiphop"} },
    { n = "AM I DREAMING", b = 90, f = "AM_I_DREAMING", a = {"metro boomin", "asap rocky", "a$ap rocky", "roisee", "spider man across the spider verse"}, c = {"movies/tv", "pop/hiphop"} },
    { n = "BINARY DATA IV", b = 160, f = "BINARY_DATA_IV", a = {"alfonso peduto"}, c = {"beautiful", "best"} },
    { n = "TALKING TO THE MOON", b = 100, f = "TALKING_TO_THE_MOON", a = {"bruno mars"}, c = {"pop/hiphop"} },
    { n = "GUT GENUG (EPIC)", b = 122, f = "GUT_GENUG", a = {"du bist gut genug"}, c = {"memes", "epic"} },
    { n = "LIFE GOES ON", b = 160, f = "LIFE_GOES_ON", a = {"oliver tree"}, c = {"pop/hiphop", "best"} },
    { n = "JOIN US FOR A BITE", b = 86, f = "JOIN_US_FOR_A_BITE", a = {"fnaf", "five nights at freddys"}, c = {"video games"} },
    { n = "SOCIETY", b = 120, f = "SOCIETY", a = {"pathetic"}, c = {"geometry dash", "video games"} },
    { n = "SMOOTH CRIMINAL", b = 115, f = "SMOOTH_CRIMINAL", a = {"michael jackson"}, c = {"pop/hiphop"} },
    { n = "BILLIE JEAN", b = 125, f = "BILLIE_JEAN", a = {"michael jackson"}, c = {"pop/hiphop", "best"} },
    { n = "AWAKENING", b = 125, f = "AWAKENING", a = {"tony ann"}, c = {"beautiful"} },
    { n = "MISS YOU", b = 140, f = "MISS_YOU", a = {"oliver tree", "worth nothing"}, c = {"pop/hiphop", "electronic"} },
    { n = "MATADORA (MIGUEL)", b = 130, f = "MATADORA", a = {"miguel phonk"}, c = {"memes", "phonk/funk"} },
    { n = "DERNIÈRE DANSE", b = 120, f = "DERNIERE_DANSE", a = {"indila", "la derniere danse"}, c = {} },
    { n = "TIKI TIKI PHONK", b = 76, f = "TIKI_TIKI_PHONK", a = {}, c = {"memes", "phonk/funk"} },
    { n = "THRILLER", b = 120, f = "THRILLER", a = {"michael jackson"}, c = {"pop/hiphop"} },
    { n = "LOST WOODS", b = 120, f = "LOST_WOODS", a = {"the legend of zelda ocarina of time"}, c = {"video games", "nintendo"} },
    { n = "FLAMEWALL", b = 150, f = "FLAMEWALL", a = {"camellia"}, c = {"video games", "geometry dash", "epic", "best", "peak"} },
    { n = "ATHLETIC THEME", b = 150, f = "ATHLETIC_THEME", a = {"super mario world"}, c = {"video games", "nintendo", "best"} },
    { n = "TETRIS THEME", b = 140, f = "TETRIS_THEME", a = {}, c = {"video games", "memes"} },
    { n = "FUNKY TOWN", b = 120, f = "FUNKY_TOWN", a = {}, c = {"pop/hiphop", "memes"} },
    { n = "INSIDE OUT MAIN THEME", b = 120, f = "INSIDE_OUT_MAIN_THEME", a = {"joy"}, c = {"movies/tv", "beautiful"} },
    { n = "GUSTY GARDEN GALAXY", b = 152, f = "GUSTY_GARDEN_GALAXY", a = {"super mario galaxy"}, c = {"video games", "nintendo"} },
    { n = "NEW DONK CITY", b = 118, f = "NEW_DONK_CITY", a = {"super mario odyssey", "camman18"}, c = {"video games", "nintendo", "memes"} },
    { n = "APPROACHING CHAMPION CYNTHIA", b = 303, f = "APPROACHING_CHAMPION_CYNTHIA", a = {"pokemon diamond and pearl"}, c = {"video games"} },
    { n = "BEAUTY AND A BEAT", b = 120, f = "BEAUTY_AND_A_BEAT", a = {"justin bieber", "nicki manaj"}, c = {"pop/hiphop"} },
    { n = "OVERWORLD", b = 132, f = "OVERWORLD", a = {"super mario world"}, c = {"video games", "nintendo"} },
    { n = "DANCE MONKEY", b = 94, f = "DANCE_MONKEY", a = {"tones and i"}, c = {"pop/hiphop"} },
    { n = "GOURMET RACE", b = 186, f = "GOURMET_RACE", a = {"kirby super star ultra"}, c = {"video games", "best", "nintendo"} },
    { n = "HEDWIG'S THEME", b = 87, f = "HEDWIGS_THEME", a = {"harry potter"}, c = {"movies/tv"} },
    { n = "DRIFTVEIL CITY", b = 132, f = "DRIFTVEIL_CITY", a = {"pokemon", "toothless dancing"}, c = {"video games", "memes"} },
    { n = "THE FLOWER GARDEN", b = 80, f = "THE_FLOWER_GARDEN", a = {"joe hisaishi", "howl's moving castle"}, c = {"anime/jpop", "movies/tv"} },
    { n = "SONATA NO. 16 1ST MOVEMENT", b = 132, f = "SONATA_NO16_1STMOVEMENT", a = {"mozart"}, c = {"classical"} },
    { n = "SLIDER", b = 180, f = "SLIDER", a = {"super mario 64", "slide theme"}, c = {"video games", "nintendo"} },
    { n = "WE ARE CHARLIE KIRK", b = 67, f = "WE_ARE_CHARLIE_KIRK", a = {}, c = {"memes"} },
    { n = "MONKEYS SPINNING MONKEYS", b = 150, f = "MONKEYS_SPINNING_MONKEYS", a = {"kevin macleod"}, c = {"memes"} },
    { n = "PRELUDE OP. 23 NO. 5", b = 108, f = "PRELUDE_OP23_NO5", a = {"rachmaninoff"}, c = {"classical"} },
    { n = "BEAT IT", b = 137, f = "BEAT_IT", a = {"michael jackson"}, c = {"pop/hiphop"} },
    { n = "STALEMATE (GRIEF)", b = 85, f = "STALEMATE", a = {}, c = {"geometry dash", "video games", "electronic"} },
    { n = "クリスマスソング (BACK NUMBER)", b = 80, f = "BACK_NUMBER", a = {}, c = {"anime/jpop"} },
    { n = "I THOUGHT I SAW YOUR FACE TODAY", b = 140, f = "I_THOUGHT_I_SAW", a = {"she & him", "she and him"}, c = {} },
    { n = "ARABESQUE NO. 1", b = 120, f = "ARABESQUE_NO1", a = {"debussy"}, c = {"classical"} },
    { n = "WAY DOWN WE GO", b = 120, f = "WAY_DOWN_WE_GO", a = {}, c = {"rock"} },
    { n = "AIZO (JJK)", b = 180, f = "AIZO", a = {"king gnu", "jjk", "jujutsu kaisen"}, c = {"anime/jpop"} },
    { n = "GOOD LOOKING", b = 130, f = "GOOD_LOOKING", a = {"suki waterhouse"}, c = {} },
    { n = "STAIRWAY TO HEAVEN", b = 128, f = "STAIRWAY_TO_HEAVEN", a = {"led zeppelin"}, c = {"rock"} },
    { n = "EMPIRE", b = 120, f = "EMPIRE", a = {"ogryzek"}, c = {"phonk/funk"} },
    { n = "END THEME (5 CENTIMETERS PER SECOND)", b = 56, f = "END_THEME_5_CENTIMETERS", a = {}, c = {"anime/jpop", "sad"} },
    { n = "DANCE OF THE KNIGHTS", b = 120, f = "DANCE_OF_THE_KNIGHTS", a = {"the montagues and the capulets", "romeo and juliet"}, c = {"classical"} },
    { n = "WE ARE CHARLIE KIRK (BEST PART)", b = 67, f = "WE_ARE_CHARLIE_KIRK_BEST", a = {}, c = {"memes"} },
    { n = "FLOATING IN REVERIE", b = 90, f = "FLOATING_IN_REVERIE", a = {"Moayad Aljabal"}, c = {} },
    { n = "GOLDEN BROWN X LOVE STORY", b = 183, f = "GOLDEN_BROWN_X_LOVE_STORY", a = {"love story x golden brown"}, c = {"beautiful", "best", "peak", "rock"} },
    { n = "JOIN ME IN DEATH", b = 114, f = "JOIN_ME_IN_DEATH", a = {"him"}, c = {"rock"} },
    { n = "THE RUMBLING", b = 73, f = "THE_RUMBLING", a = {"sim", "aot", "attack on titan"}, c = {"movies/tv", "anime/jpop"} },
    { n = "RAISE UP YOUR BAT!", b = 115, f = "RAISE_UP_YOUR_BAT", a = {"toby fox"}, c = {"deltarune", "video games"} },
    { n = "PARFUM D'ÉTOILES", b = 70, f = "PARFUM_DETOILES", a = {"ichiko aoba", "parfum detoiles"}, c = {} },
    { n = "ALONE (ALAN WALKER)", b = 96, f = "ALONE_ALAN_WALKER", a = {}, c = {"electronic"} },
    { n = "ALONE, PART II", b = 88, f = "ALONE_PART_II", a = {"alan walker", "ava max", "alone part 2"}, c = {"electronic", "pop/hiphop", "best"} },
    { n = "DIALTONE", b = 130, f = "DIALTONE", a = {"toby fox"}, c = {"deltarune", "memes", "video games"} },
    { n = "NO ONE NOTICED", b = 100, f = "NO_ONE_NOTICED", a = {"the marias"}, c = {} },
    { n = "NEVER FORGET (BOCCHI THE ROCK)", b = 184, f = "NEVER_FORGET", a = {"Kessoku Band"}, c = {"anime/jpop", "movies/tv", "rock", "best"} },
    { n = "MEANINGFUL LOVE (INSTRUMENTAL)", b = 155, f = "MEANINGFUL_LOVE_INSTRUMENTAL", a = {"silo"}, c = {"beautiful", "peak"} },
    { n = "FLOW (NULLSCAPES)", b = 130, f = "FLOW", a = {"creo"}, c = {"electronic", "geometry dash"} },
    { n = "SOUNDSCAPE TO ARDO", b = 120, f = "SOUNDSCAPE_TO_ARDOR", a = {"shiro sagisu", "bleach 3"}, c = {"movies/tv", "anime/jpop"} },
    { n = "KONTON BOOGIE", b = 98, f = "KONTON_BOOGIE", a = {"jon-YAKITORY"}, c = {"electronic", "anime/jpop"} },
    { n = "LOOPING THE ROOMS", b = 162, f = "LOOPING_THE_ROOMS", a = {"rusino"}, c = {"anime/jpop", "electronic"} },
    { n = "THE ONE WHO'S RUNNING THE SHOW", b = 76, f = "THE_ONE_WHOS_RUNNING", a = {"caines song", "the amazing digital circus", "tadc", "caine's song"}, c = {"movies/tv"} },
    { n = "THE DISAPPEARANCE OF HATSUNE MIKU", b = 76, f = "THE_DISAPPEARANCE_OF_HATSUNE", a = {}, c = {"anime/jpop", "electronic"} },
    { n = "MOONLIGHT SONATA - SECOND MOVEMENT", b = 204, f = "MOONLIGHT_SONATA_2", a = {"ludwig van beethoven"}, c = {"classical"} },
    { n = "IT'S NOT LIKE I LIKE YOU!!", b = 232, f = "ITS_NOT_LIKE_I_LIKE_YOU", a = {"tsundere", "static-p", "amree"}, c = {"anime/jpop", "movies/tv"} },
    { n = "SEVEN NATION ARMY", b = 118, f = "SEVEN_NATION_ARMY", a = {}, c = {"rock", "epic", "best"} },
    { n = "RICOCHET LOVE (AMETHYST)", b = 165, f = "RICOCHET_LOVE", a = {"waterflame"}, c = {"video games", "geometry dash"} },
    { n = "WORLD'S SMALLEST VIOLIN", b = 80, f = "WORLDS_SMALLEST_VIOLIN", a = {"ajr"}, c = {} },
    { n = "THE PERFECT PAIR", b = 140, f = "PERFECT_PAIR", a = {"beabadoobee"}, c = {} },
    { n = "PAS DE DEUX - THE NUTCRACKER", b = 50, f = "PAS_DE_DEUX", a = {"Tchaikovsky", "the nutcracker suite"}, c = {"classical"} },
    { n = "SIS PUELLA MAGICA", b = 128, f = "SIS_PUELLA_MAGICA", a = {}, c = {"anime/jpop", "movies/tv"} },
    { n = "HUMAN NATURE", b = 168, f = "HUMAN_NATURE", a = {"michael jackson"}, c = {"pop/hiphop"} },
    { n = "MIA & SEBASTIAN'S THEME", b = 76, f = "MIA_AND_SEBASTIANS_THEME", a = {"la la land", "mia and sebastians theme"}, c = {"movies/tv"} },
    { n = "NUVOLE BIANCHE", b = 40, f = "NUVOLE_BIANCHE", a = {"ludovico einaudi"}, c = {"beautiful"} },
    { n = "MISERY", b = 120, f = "MISERY", a = {}, c = {} },
    { n = "SWORDLAND", b = 120, f = "SWORDLAND", a = {"sword art online", "sao"}, c = {"movies/tv", "anime/jpop"} },
    { n = "BALLADE NO. 1 OP. 23", b = 48, f = "BALLADE_NO1_OP23", a = {"chopin"}, c = {"classical"} },
    { n = "THE TRUTH UNTOLD", b = 113, f = "THE_TRUTH_UNTOLD", a = {"bts jungkook"}, c = {} },
    { n = "OCARINA OF TIME (TITLE THEME)", b = 72, f = "TITLE_THEME_OCARINA_OF_TIME", a = {"the legend of zelda ocarina of time"}, c = {"video games", "memes"} },
    { n = "ORANGE (YOUR LIE IN APRIL)", b = 84, f = "ORANGE", a = {"your lie in april"}, c = {"anime/jpop", "movies/tv", "nintendo"} },
    { n = "MY LIE (WATASHI NO USO)", b = 48, f = "MY_LIE", a = {"your lie in april"}, c = {"anime/jpop", "movies/tv"} },
    { n = "FAKE LOVE", b = 155, f = "FAKE_LOVE", a = {"bts"}, c = {} },
    { n = "HIDE AND SEEK", b = 120, f = "HIDE_AND_SEEK", a = {"vocaloid"}, c = {"anime/jpop"} },
    { n = "STILL WITH YOU", b = 175, f = "STILL_WITH_YOU", a = {"bts"}, c = {} },
    { n = "HIKARU NARA", b = 80, f = "HIKARU_NARA", a = {"your lie in april"}, c = {"movies/tv", "anime/jpop", "best"} },
    { n = "LA MARITZA", b = 76, f = "LA_MARITZA", a = {}, c = {} },
    { n = "VAGUE REASONS (NANAMI'S THEME)", b = 80, f = "VAGUE_REASONS", a = {"jujutsu kaisen", "jjk"}, c = {"anime/jpop", "movies/tv"} },
    { n = "UNHAPPY", b = 120, f = "UNHAPPY", a = {"s0rrow"}, c = {} },
    { n = "I NEED U", b = 155, f = "I_NEED_U", a = {"bts"}, c = {} },
    { n = "SPRING DAY", b = 110, f = "SPRING_DAY", a = {"bts"}, c = {} },
    { n = "NANDEMONAIYA (MITSUHA VER.)", b = 75, f = "NANDEMONAIYA", a = {"kimi no na wa", "your name", "radwimps"}, c = {"movies/tv", "anime/jpop"} },
    { n = "HAVA NAGILA", b = 96, f = "HAVA_NAGILA", a = {"jewish"}, c = {"memes"} },
    { n = "IDEA 15", b = 170, f = "IDEA_15", a = {"gibran alcocer"}, c = {"classical"} },
    { n = "IDEA 12", b = 100, f = "IDEA_12", a = {"gibran alcocer"}, c = {"classical"} },
    { n = "WILD SIDE", b = 134, f = "WILD_SIDE", a = {"beastars"}, c = {} },
    { n = "WHAT A WONDERFUL WORLD", b = 75, f = "WHAT_A_WONDERFUL_WORLD", a = {}, c = {} },
    { n = "MUTATION", b = 80, f = "MUTATION", a = {"c418"}, c = {"minecraft", "video games"} },
    { n = "CINDERELLA (KOMI CAN'T COMMUNICATE)", b = 130, f = "CINDERELLA", a = {"komi can't communicate", "somi-san wa komyushou desu", "cidergirl"}, c = {"movies/tv", "anime/jpop"} },
    { n = "HER'S", b = 100, f = "HERS", a = {"harvey"}, c = {} },
    { n = "EVERLONG", b = 158, f = "EVERLONG", a = {"foo fighters"}, c = {"rock"} },
    { n = "LOSE YOURSELF", b = 120, f = "LOSE_YOURSELF", a = {"eminem"}, c = {"pop/hiphop"} },
    { n = "晩餐歌 (BANSANKA)", b = 102, f = "BANSANKA", a = {"tuki"}, c = {} },
    { n = "RULER OF MY HEART", b = 90, f = "RULER_OF_MY_HEART", a = {"alien stage"}, c = {} },
    { n = "ASTURIAS", b = 264, f = "ASTURIAS", a = {}, c = {"best", "classical"} },
    { n = "WHEN I WAS YOUR MAN", b = 72, f = "WHEN_I_WAS_YOUR_MAN", a = {"bruno mars"}, c = {"pop/hiphop"} },
    { n = "HEROES TONIGHT", b = 124, f = "HEROES_TONIGHT", a = {"ncs", "no copyright sounds"}, c = {"electronic"} },
    { n = "MY HEART", b = 175, f = "MY_HEART", a = {"ncs", "no copyright sounds"}, c = {"electronic", "best"} },
    { n = "YURI ON ICE", b = 115, f = "YURI_ON_ICE", a = {}, c = {"anime/jpop", "movies/tv"} },
    { n = "ON & ON", b = 174, f = "ON_N_ON", a = {"on and on", "cartoon", "ncs", "no copyright sounds"}, c = {"electronic"} },
    { n = "STARBOY", b = 92, f = "STARBOY", a = {"the weeknd"}, c = {"pop/hiphop"} },
    { n = "PERFECT (ED SHEERAN)", b = 94, f = "PERFECT_ED", a = {}, c = {"pop/hiphop", "sad"} },
    { n = "GOODBYE DECLARATION", b = 170, f = "GOODBYE_DECLARATION", a = {"chinozo"}, c = {"anime/jpop"} },
    { n = "AISATSANA", b = 51, f = "AISATSANA", a = {"aphex twin"}, c = {} },
    { n = "BLANK SPACE", b = 100, f = "BLANK_SPACE", a = {"taylor swift"}, c = {"pop/hiphop"} },
    { n = "STRONGER THAN YOU", b = 95, f = "STRONGER_THAN_YOU", a = {"steven universe"}, c = {"movies/tv"} },
    { n = "CRY FOR ME", b = 132, f = "CRY_FOR_ME", a = {"ironmouse", "iron mouse"}, c = {"memes"} },
    { n = "I THINK OF YOU THE MOST", b = 120, f = "I_THINK_OF_YOU_THE_MOST", a = {"yung kai"}, c = {} },
    { n = "RUSH B", b = 70, f = "RUSH_B", a = {"sheet music boss"}, c = {} },
    { n = "FREEBIRD (BEST PART)", b = 165, f = "FREEBIRD_BEST", a = {"free bird best part"}, c = {"rock", "peak", "epic", "best"} },
    { n = "FLOWER MAN", b = 160, f = "FLOWER_MAN", a = {"toby fox"}, c = {"video games", "deltarune"} },
    { n = "INVINCIBLE", b = 100, f = "INVINCIBLE", a = {"ncs", "deaf kev", "no copyright sounds"}, c = {"electronic"} },
    { n = "TOO LITTLE TOO LATE", b = 75, f = "TOO_LITTLE_TOO_LATE", a = {"laufey"}, c = {} },
    { n = "LUNAR ABYSS", b = 136, f = "LUNAR_ABYSS", a = {}, c = {"video games", "electronic"} },
    { n = "SIGN OF THE TIMES", b = 60, f = "SIGN_OF_THE_TIMES", a = {"harry styles"}, c = {"pop/hiphop"} },
    { n = "SKY HIGH", b = 130, f = "SKY_HIGH", a = {"elektromania", "ncs", "no copyright sounds"}, c = {"electronic"} },
    { n = "LAGTRAIN", b = 147, f = "LAGTRAIN", a = {"inabakumori", "vocaloid"}, c = {"anime/jpop"} },
    { n = "ODE TO JOY (EPIC)", b = 150, f = "ODE_TO_JOY_EPIC", a = {"beethoven"}, c = {"classical"} },
    { n = "CRY FOR ME (BEST PART)", b = 132, f = "CRY_FOR_ME_BEST", a = {"ironmouse", "iron mouse"}, c = {"memes"} },
    { n = "FREEBIRD", b = 120, f = "FREEBIRD", a = {"free bird"}, c = {"rock"} },
    { n = "MIDNIGHT CITY", b = 105, f = "MIDNIGHT_CITY", a = {}, c = {"electronic"} },
    { n = "MIPHA'S THEME", b = 76, f = "MIPHAS_THEME", a = {"zelda breath of the wild"}, c = {"video games", "nintendo"} },
    { n = "SHAPE OF MY HEART", b = 80, f = "SHAPE_OF_MY_HEART", a = {}, c = {} },
    { n = "LOST IN PARADISE - EVANESCENCE", b = 120, f = "LOST_IN_PARADISE", a = {"evanescence"}, c = {} },
    { n = "DORAEMON NO UTA", b = 160, f = "DORAEMON_NO_UTA", a = {}, c = {"movies/tv"} },
    { n = "WOKE UP IN JAPAN", b = 120, f = "WOKE_UP_IN_JAPAN", a = {"friqtao"}, c = {} },
    { n = "JANE!", b = 143, f = "JANE", a = {"the long faces"}, c = {} },
    { n = "SPONGEBOB ENDING THEME", b = 140, f = "SPONGEBOB_ENDING", a = {"spongebob squarepants"}, c = {"movies/tv", "memes"} },
    { n = "WALTZ (\"THE SLEEPING BEAUTY\")", b = 240, f = "WALTZ_THE_SLEEPING_BEAUTY", a = {"tchaikovsky"}, c = {"classical"} },
    { n = "EVERY BREATH YOU TAKE", b = 125, f = "EVERY_BREATH_YOU_TAKE", a = {}, c = {"rock"} },
    { n = "TADA KOE HITOTSU (ONE VOICE)", b = 129, f = "TADA_KOE_HITOTSU", a = {"Rokudenashi"}, c = {"anime/jpop"} },
    { n = "NANMONEE", b = 160, f = "NANMONEE", a = {"chainsmoker cat"}, c = {"rock", "anime/jpop"} },
    { n = "THE MANDALORIAN", b = 90, f = "THE_MANDALORIAN", a = {"disney"}, c = {"movies/tv"} },
    { n = "SLEEPWALKING", b = 149, f = "SLEEPWALKING", a = {"bring me the horizon"}, c = {"rock"} },
    { n = "CHAOS CONSTRUCT", b = 180, f = "CHAOS_CONSTRUCT", a = {"azali"}, c = {"electronic"} },
    { n = "MONDSTADT NIGHT THEME", b = 150, f = "MONDSTADT_NIGHT_THEME", a = {"genshin impact"}, c = {"video games"} },
    { n = "ABSURDISM (BEST PART)", b = 120, f = "ABSURDISM_BEST_PART", a = {}, c = {"memes"} },
    { n = "CREDITS SONG FOR MY DEATH", b = 140, f = "CREDITS_SONG_FOR_MY_DEATH", a = {}, c = {"phonk/funk"} },
    { n = "THIS IS WHAT AUTUMN FEELS LIKE", b = 158, f = "THIS_IS_WHAT_AUTUMN_FEELS", a = {"jvke"}, c = {"pop/hiphop"} },
    { n = "TRACING THAT DREAM", b = 180, f = "TRACING_THAT_DREAM", a = {"yoasobi"}, c = {"anime/jpop", "new"} },
    { n = "SOUL OF CINDER", b = 135, f = "SOUL_OF_CINDER", a = {"dark souls 3"}, c = {"video games", "new"} },
    { n = "CLOUDS", b = 95, f = "CLOUDS", a = {"jvke"}, c = {"pop/hiphop", "new"} },
    { n = "MOON RIVER", b = 80, f = "MOON_RIVER", a = {}, c = {"new"} },
    { n = "LA PETITE FILLE DE LA MER", b = 92, f = "LA_PETITE_FILLE_DE_LA_MER", a = {}, c = {"new"} },
    { n = "LINUS AND LUCY", b = 160, f = "LINUS_AND_LUCY", a = {}, c = {"movies/tv", "new"} },
    { n = "GWYN, LORD OF CINDER", b = 120, f = "GWYN_LORD_OF_CINDER", a = {"dark souls"}, c = {"video games", "new"} },
    { n = "THE PINK PANTHER", b = 120, f = "THE_PINK_PANTHER", a = {}, c = {"memes", "movies/tv", "new"} },
    { n = "WIND (NARUTO)", b = 88, f = "WIND_NARUTO", a = {"akeboshi", "naruto ending"}, c = {"movies/tv", "anime/jpop", "new"} },
    { n = "PIGSTEP", b = 169, f = "PIGSTEP", a = {"lena raine"}, c = {"movies/tv", "minecraft", "new"} },
    { n = "DARKSIDE (ALAN WALKER)", b = 170, f = "DARKSIDE_ALAN", a = {}, c = {"electronic", "new"} },
    { n = "HYRULE CASTLE", b = 112, f = "HYRULE_CASTLE", a = {"the legend of zelda breath of the wild"}, c = {"video games", "nintendo", "new"} },
    { n = "TREAT YOU BETTER", b = 170, f = "TREAT_YOU_BETTER", a = {"shawn mendes"}, c = {"pop/hiphop", "best", "new"} },
    { n = "CON LENTITUD PODEROSA", b = 50, f = "CON_LENTITUD_PODEROSA", a = {"risk of rain 2"}, c = {"video games", "new"} },
}

local function ANCIEN_SCRIPT()
    return { Katalog = KATALOG }
end

--[[ ZNRXHB A1 ]]

local ZNRXHB = {}
ZNRXHB.__index = ZNRXHB
ZNRXHB.Name = "ZNRXHB"
ZNRXHB.Version = "A1"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInput = game:GetService("UserInputService")
local VirtualInput = game:GetService("VirtualInputManager")
local TK = Enum.KeyCode

---------------------------------------------------------------- Langues
local ORDRE = {
    "search", "all", "fav", "playlist", "shuffle", "loop", "categories", "ready", "playing", "paused",
    "loading", "error", "nosong", "choose", "songs", "playlistPlay", "clear", "emptyFav", "emptyList", "emptySearch",
    "favAdd", "favDel", "listAdd", "listDel", "listCleared", "dlFail", "stopped", "loopOn", "loopOff", "epic",
    "beautiful", "games", "movies", "classical", "electronic", "sad", "memes", "seasonal", "new", "best",
    "noCatalog",
}

local LANGUES = {
    en = "Search a song or artist|All songs|Favorites|Playlist|Shuffle|Random loop|Categories|Ready|Playing|Paused|Loading|Error|No song playing|Pick a song from the list|Songs|Play all|Clear|No favorites yet. Press the star on a song.|Your playlist is empty. Press + on a song.|No song found. Try another word.|Added to favorites|Removed from favorites|Added to playlist|Removed from playlist|Playlist cleared|Download failed|Playback stopped|Random loop on|Random loop off|Epic|Beautiful|Video games|Movies and TV|Classical|Electronic|Sad|Memes|Seasonal|New|Best|Song list missing: paste your first script at the top.",
    fr = "Chercher un titre ou un artiste|Toutes les musiques|Favoris|Playlist|Aléatoire|Boucle aléatoire|Catégories|Prêt|En lecture|En pause|Chargement|Erreur|Aucune musique en cours|Choisis une musique dans la liste|Musiques|Tout lire|Vider|Aucun favori. Appuie sur l’étoile d’une musique.|Ta playlist est vide. Appuie sur + sur une musique.|Aucune musique trouvée. Essaie un autre mot.|Ajoutée aux favoris|Retirée des favoris|Ajoutée à la playlist|Retirée de la playlist|Playlist vidée|Téléchargement impossible|Lecture arrêtée|Boucle aléatoire activée|Boucle aléatoire désactivée|Épique|Beau|Jeux vidéo|Films et séries|Classique|Électro|Triste|Mèmes|Saisonnier|Nouveautés|Les meilleures|Liste absente : colle ton premier script tout en haut.",
    es = "Buscar canción o artista|Todas las canciones|Favoritos|Lista|Aleatorio|Bucle aleatorio|Categorías|Listo|Reproduciendo|En pausa|Cargando|Error|Nada en reproducción|Elige una canción de la lista|Canciones|Reproducir todo|Vaciar|Sin favoritos. Pulsa la estrella de una canción.|Tu lista está vacía. Pulsa + en una canción.|No se encontró nada. Prueba otra palabra.|Añadida a favoritos|Quitada de favoritos|Añadida a la lista|Quitada de la lista|Lista vaciada|Error de descarga|Reproducción detenida|Bucle aleatorio activado|Bucle aleatorio desactivado|Épica|Bonita|Videojuegos|Cine y series|Clásica|Electrónica|Triste|Memes|De temporada|Novedades|Las mejores|Falta la lista: pega tu primer script arriba del todo.",
    pt = "Buscar música ou artista|Todas as músicas|Favoritos|Playlist|Aleatório|Repetição aleatória|Categorias|Pronto|Tocando|Pausado|Carregando|Erro|Nenhuma música tocando|Escolha uma música na lista|Músicas|Tocar tudo|Limpar|Sem favoritos. Toque na estrela de uma música.|Sua playlist está vazia. Toque em + em uma música.|Nada encontrado. Tente outra palavra.|Adicionada aos favoritos|Removida dos favoritos|Adicionada à playlist|Removida da playlist|Playlist limpa|Falha no download|Reprodução parada|Repetição aleatória ativada|Repetição aleatória desativada|Épica|Bonita|Videogames|Filmes e séries|Clássica|Eletrônica|Triste|Memes|Sazonal|Novidades|Melhores|Lista ausente: cole seu primeiro script no topo.",
    de = "Titel oder Künstler suchen|Alle Titel|Favoriten|Playlist|Zufall|Zufallsschleife|Kategorien|Bereit|Spielt|Pausiert|Lädt|Fehler|Kein Titel läuft|Wähle einen Titel aus der Liste|Titel|Alle spielen|Leeren|Noch keine Favoriten. Drücke den Stern bei einem Titel.|Deine Playlist ist leer. Drücke + bei einem Titel.|Nichts gefunden. Versuche ein anderes Wort.|Zu Favoriten hinzugefügt|Aus Favoriten entfernt|Zur Playlist hinzugefügt|Aus Playlist entfernt|Playlist geleert|Download fehlgeschlagen|Wiedergabe gestoppt|Zufallsschleife an|Zufallsschleife aus|Episch|Schön|Videospiele|Filme und Serien|Klassik|Elektro|Traurig|Memes|Saisonal|Neu|Beste|Liste fehlt: Füge dein erstes Skript ganz oben ein.",
    it = "Cerca brano o artista|Tutti i brani|Preferiti|Playlist|Casuale|Ciclo casuale|Categorie|Pronto|In riproduzione|In pausa|Caricamento|Errore|Nessun brano in corso|Scegli un brano dalla lista|Brani|Riproduci tutto|Svuota|Nessun preferito. Premi la stella di un brano.|La playlist è vuota. Premi + su un brano.|Nessun risultato. Prova un’altra parola.|Aggiunto ai preferiti|Rimosso dai preferiti|Aggiunto alla playlist|Rimosso dalla playlist|Playlist svuotata|Download non riuscito|Riproduzione fermata|Ciclo casuale attivo|Ciclo casuale disattivato|Epici|Belli|Videogiochi|Film e serie|Classica|Elettronica|Tristi|Meme|Stagionali|Novità|Migliori|Elenco mancante: incolla il primo script in cima.",
    ru = "Поиск песни или артиста|Все песни|Избранное|Плейлист|Случайная|Случайный повтор|Категории|Готово|Играет|Пауза|Загрузка|Ошибка|Ничего не играет|Выберите песню из списка|Песни|Играть всё|Очистить|Пока пусто. Нажмите звезду у песни.|Плейлист пуст. Нажмите + у песни.|Ничего не найдено. Попробуйте другое слово.|Добавлено в избранное|Убрано из избранного|Добавлено в плейлист|Убрано из плейлиста|Плейлист очищен|Ошибка загрузки|Воспроизведение остановлено|Случайный повтор включён|Случайный повтор выключен|Эпичные|Красивые|Видеоигры|Кино и сериалы|Классика|Электроника|Грустные|Мемы|Сезонные|Новинки|Лучшие|Нет списка: вставьте первый скрипт в самом верху.",
    ja = "曲名やアーティストを検索|すべての曲|お気に入り|プレイリスト|ランダム|ランダムループ|カテゴリー|準備完了|再生中|一時停止|読み込み中|エラー|再生中の曲はありません|リストから曲を選んでください|曲|すべて再生|クリア|お気に入りはまだありません。曲の星を押してください。|プレイリストは空です。曲の＋を押してください。|見つかりません。別の言葉を試してください。|お気に入りに追加しました|お気に入りから削除しました|プレイリストに追加しました|プレイリストから削除しました|プレイリストを空にしました|ダウンロードに失敗しました|再生を停止しました|ランダムループON|ランダムループOFF|壮大|美しい|ゲーム|映画・ドラマ|クラシック|エレクトロ|切ない|ミーム|季節|新着|ベスト|曲リストがありません。最初のスクリプトを一番上に貼り付けてください。",
    ko = "곡 또는 아티스트 검색|모든 곡|즐겨찾기|재생목록|랜덤|랜덤 반복|카테고리|준비됨|재생 중|일시정지|불러오는 중|오류|재생 중인 곡 없음|목록에서 곡을 선택하세요|곡|전체 재생|비우기|즐겨찾기가 없습니다. 곡의 별을 누르세요.|재생목록이 비었습니다. 곡의 +를 누르세요.|검색 결과가 없습니다. 다른 단어를 입력하세요.|즐겨찾기에 추가됨|즐겨찾기에서 삭제됨|재생목록에 추가됨|재생목록에서 삭제됨|재생목록을 비웠습니다|다운로드 실패|재생 중지됨|랜덤 반복 켜짐|랜덤 반복 꺼짐|웅장한|아름다운|게임|영화/드라마|클래식|일렉트로닉|슬픈|밈|시즌|신규|베스트|곡 목록이 없습니다. 첫 번째 스크립트를 맨 위에 붙여넣으세요.",
    ["zh-cn"] = "搜索歌曲或歌手|全部歌曲|收藏|播放列表|随机播放|随机循环|分类|就绪|播放中|已暂停|加载中|错误|当前没有播放|请从列表中选择歌曲|歌曲|全部播放|清空|还没有收藏。请点击歌曲的星标。|播放列表为空。请点击歌曲的 +。|未找到歌曲。请换个词试试。|已加入收藏|已取消收藏|已加入播放列表|已移出播放列表|播放列表已清空|下载失败|已停止播放|随机循环已开启|随机循环已关闭|史诗|优美|游戏|影视|古典|电子|伤感|梗曲|节日|最新|精选|缺少歌曲列表：请把第一个脚本粘贴到最上方。",
    ["zh-tw"] = "搜尋歌曲或歌手|全部歌曲|收藏|播放清單|隨機播放|隨機循環|分類|就緒|播放中|已暫停|載入中|錯誤|目前沒有播放|請從清單中選擇歌曲|歌曲|全部播放|清空|尚無收藏。請點歌曲的星號。|播放清單是空的。請點歌曲的 +。|找不到歌曲。請換個詞試試。|已加入收藏|已取消收藏|已加入播放清單|已移出播放清單|播放清單已清空|下載失敗|已停止播放|隨機循環已開啟|隨機循環已關閉|史詩|優美|遊戲|影視|古典|電子|感傷|迷因|節慶|最新|精選|缺少歌曲清單：請將第一個腳本貼到最上方。",
    id = "Cari lagu atau artis|Semua lagu|Favorit|Daftar putar|Acak|Putar acak terus|Kategori|Siap|Memutar|Dijeda|Memuat|Galat|Tidak ada lagu diputar|Pilih lagu dari daftar|Lagu|Putar semua|Kosongkan|Belum ada favorit. Tekan bintang pada lagu.|Daftar putar kosong. Tekan + pada lagu.|Lagu tidak ditemukan. Coba kata lain.|Ditambahkan ke favorit|Dihapus dari favorit|Ditambahkan ke daftar|Dihapus dari daftar|Daftar dikosongkan|Unduhan gagal|Pemutaran dihentikan|Putar acak aktif|Putar acak nonaktif|Epik|Indah|Gim video|Film dan TV|Klasik|Elektronik|Sedih|Meme|Musiman|Baru|Terbaik|Daftar lagu kosong: tempel skrip pertamamu di paling atas.",
    th = "ค้นหาเพลงหรือศิลปิน|เพลงทั้งหมด|รายการโปรด|เพลย์ลิสต์|สุ่ม|สุ่มวนซ้ำ|หมวดหมู่|พร้อม|กำลังเล่น|หยุดชั่วคราว|กำลังโหลด|ข้อผิดพลาด|ไม่มีเพลงที่กำลังเล่น|เลือกเพลงจากรายการ|เพลง|เล่นทั้งหมด|ล้าง|ยังไม่มีรายการโปรด กดดาวที่เพลง|เพลย์ลิสต์ว่าง กด + ที่เพลง|ไม่พบเพลง ลองคำอื่น|เพิ่มในรายการโปรดแล้ว|ลบจากรายการโปรดแล้ว|เพิ่มในเพลย์ลิสต์แล้ว|ลบจากเพลย์ลิสต์แล้ว|ล้างเพลย์ลิสต์แล้ว|ดาวน์โหลดไม่สำเร็จ|หยุดเล่นแล้ว|เปิดสุ่มวนซ้ำ|ปิดสุ่มวนซ้ำ|ยิ่งใหญ่|ไพเราะ|วิดีโอเกม|หนังและซีรีส์|คลาสสิก|อิเล็กทรอนิกส์|เศร้า|มีม|เทศกาล|ใหม่|ยอดเยี่ยม|ไม่มีรายการเพลง: วางสคริปต์แรกของคุณไว้บนสุด",
    vi = "Tìm bài hát hoặc nghệ sĩ|Tất cả bài hát|Yêu thích|Danh sách phát|Ngẫu nhiên|Lặp ngẫu nhiên|Thể loại|Sẵn sàng|Đang phát|Tạm dừng|Đang tải|Lỗi|Chưa phát bài nào|Chọn một bài trong danh sách|Bài hát|Phát tất cả|Xóa hết|Chưa có bài yêu thích. Nhấn ngôi sao.|Danh sách trống. Nhấn + ở một bài.|Không tìm thấy. Thử từ khác.|Đã thêm vào yêu thích|Đã bỏ yêu thích|Đã thêm vào danh sách|Đã xóa khỏi danh sách|Đã xóa danh sách|Tải xuống thất bại|Đã dừng phát|Bật lặp ngẫu nhiên|Tắt lặp ngẫu nhiên|Hùng tráng|Hay|Trò chơi|Phim ảnh|Cổ điển|Điện tử|Buồn|Meme|Theo mùa|Mới|Hay nhất|Thiếu danh sách: dán script đầu tiên lên đầu.",
    tr = "Şarkı veya sanatçı ara|Tüm şarkılar|Favoriler|Çalma listesi|Karışık|Rastgele döngü|Kategoriler|Hazır|Çalıyor|Duraklatıldı|Yükleniyor|Hata|Çalan şarkı yok|Listeden bir şarkı seç|Şarkılar|Tümünü çal|Temizle|Henüz favori yok. Bir şarkıdaki yıldıza bas.|Çalma listen boş. Bir şarkıda + tuşuna bas.|Şarkı bulunamadı. Başka bir kelime dene.|Favorilere eklendi|Favorilerden çıkarıldı|Listeye eklendi|Listeden çıkarıldı|Liste temizlendi|İndirme başarısız|Çalma durduruldu|Rastgele döngü açık|Rastgele döngü kapalı|Epik|Güzel|Video oyunları|Film ve dizi|Klasik|Elektronik|Hüzünlü|Mizah|Mevsimlik|Yeni|En iyiler|Liste yok: ilk betiğini en üste yapıştır.",
    pl = "Szukaj utworu lub artysty|Wszystkie utwory|Ulubione|Playlista|Losowo|Pętla losowa|Kategorie|Gotowe|Odtwarzanie|Pauza|Wczytywanie|Błąd|Nic nie gra|Wybierz utwór z listy|Utwory|Odtwórz całość|Wyczyść|Brak ulubionych. Naciśnij gwiazdkę przy utworze.|Playlista jest pusta. Naciśnij + przy utworze.|Nic nie znaleziono. Spróbuj innego słowa.|Dodano do ulubionych|Usunięto z ulubionych|Dodano do playlisty|Usunięto z playlisty|Playlista wyczyszczona|Pobieranie nieudane|Odtwarzanie zatrzymane|Pętla losowa włączona|Pętla losowa wyłączona|Epickie|Piękne|Gry wideo|Filmy i seriale|Klasyka|Elektroniczne|Smutne|Memy|Sezonowe|Nowości|Najlepsze|Brak listy: wklej pierwszy skrypt na samej górze.",
    ar = "ابحث عن أغنية أو فنان|كل الأغاني|المفضلة|قائمة التشغيل|عشوائي|تكرار عشوائي|الفئات|جاهز|قيد التشغيل|متوقف مؤقتًا|جارٍ التحميل|خطأ|لا توجد أغنية قيد التشغيل|اختر أغنية من القائمة|الأغاني|تشغيل الكل|مسح|لا توجد مفضلات بعد. اضغط على نجمة أغنية.|قائمتك فارغة. اضغط + على أغنية.|لم يتم العثور على شيء. جرّب كلمة أخرى.|أضيفت إلى المفضلة|أزيلت من المفضلة|أضيفت إلى القائمة|أزيلت من القائمة|تم مسح القائمة|فشل التنزيل|تم إيقاف التشغيل|التكرار العشوائي مفعّل|التكرار العشوائي متوقف|ملحمية|جميلة|ألعاب الفيديو|أفلام ومسلسلات|كلاسيكية|إلكترونية|حزينة|ميمز|موسمية|جديد|الأفضل|قائمة الأغاني مفقودة: الصق السكربت الأول في الأعلى.",
}

local TXT = {}
do
    local locale = "en"
    pcall(function()
        locale = string.lower(Players.LocalPlayer.LocaleId)
    end)
    local code = string.sub(locale, 1, 2)
    if code == "zh" then
        code = (locale:find("tw") or locale:find("hk") or locale:find("hant")) and "zh-tw" or "zh-cn"
    end
    local function decouper(s)
        local t = {}
        for mot in string.gmatch(s, "[^|]+") do
            t[#t + 1] = mot
        end
        return t
    end
    local choisi, anglais = decouper(LANGUES[code] or LANGUES.en), decouper(LANGUES.en)
    for i, cle in ipairs(ORDRE) do
        TXT[cle] = choisi[i] or anglais[i]
    end
end

do
    local cles = { "listen", "learn", "press", "nextKeys", "good", "errors", "skip", "restart", "done" }
    local t = {
        en = "Listen|Learn|Press|Next|Good!|Mistakes|Skip|Restart|Song finished",
        fr = "Écoute|Apprentissage|Appuie sur|Ensuite|Bien !|Erreurs|Passer|Recommencer|Morceau terminé",
        es = "Escuchar|Aprender|Pulsa|Después|¡Bien!|Errores|Saltar|Reiniciar|Canción terminada",
        pt = "Ouvir|Aprender|Aperte|Depois|Boa!|Erros|Pular|Recomeçar|Música concluída",
        de = "Anhören|Lernen|Drücke|Danach|Gut!|Fehler|Überspringen|Neu starten|Titel beendet",
        it = "Ascolta|Impara|Premi|Poi|Bene!|Errori|Salta|Ricomincia|Brano finito",
        ru = "Слушать|Учиться|Нажмите|Далее|Верно!|Ошибки|Пропустить|Заново|Песня пройдена",
        ja = "鑑賞|練習|押すキー|次|いいね！|ミス|スキップ|最初から|曲が終わりました",
        ko = "듣기|배우기|누르세요|다음|좋아요!|실수|건너뛰기|다시 시작|곡 완료",
        ["zh-cn"] = "聆听|学习|请按|接下来|很好！|错误|跳过|重新开始|歌曲完成",
        ["zh-tw"] = "聆聽|學習|請按|接下來|很好！|錯誤|略過|重新開始|歌曲完成",
        id = "Dengar|Belajar|Tekan|Berikutnya|Bagus!|Salah|Lewati|Ulangi|Lagu selesai",
        th = "ฟัง|ฝึกเล่น|กด|ถัดไป|ดีมาก!|ผิด|ข้าม|เริ่มใหม่|จบเพลงแล้ว",
        vi = "Nghe|Học|Nhấn|Tiếp theo|Tốt!|Lỗi|Bỏ qua|Chơi lại|Hết bài",
        tr = "Dinle|Öğren|Bas|Sırada|Güzel!|Hatalar|Atla|Yeniden başla|Şarkı bitti",
        pl = "Słuchaj|Nauka|Naciśnij|Następnie|Dobrze!|Błędy|Pomiń|Od nowa|Utwór ukończony",
        ar = "استماع|تعلّم|اضغط|التالي|أحسنت!|الأخطاء|تخطي|إعادة|انتهت الأغنية",
    }
    local locale = "en"
    pcall(function() locale = string.lower(Players.LocalPlayer.LocaleId) end)
    local code = string.sub(locale, 1, 2)
    if code == "zh" then
        code = (locale:find("tw") or locale:find("hk") or locale:find("hant")) and "zh-tw" or "zh-cn"
    end
    local i = 0
    for mot in string.gmatch(t[code] or t.en, "[^|]+") do
        i = i + 1
        TXT[cles[i]] = mot
    end
end

do
    local cles = { "settings", "muteAll", "muteOthers", "showStats" }
    local t = {
        en = "Settings|Mute all sounds (for me)|Mute other pianos|Show FPS and ping",
        fr = "Paramètres|Couper tous les sons (pour moi)|Couper les autres pianos|Afficher FPS et ping",
        es = "Ajustes|Silenciar todo (para mí)|Silenciar otros pianos|Mostrar FPS y ping",
        pt = "Ajustes|Silenciar tudo (para mim)|Silenciar outros pianos|Mostrar FPS e ping",
        de = "Einstellungen|Alle Töne stumm (für mich)|Andere Klaviere stumm|FPS und Ping anzeigen",
        it = "Impostazioni|Disattiva tutti i suoni (per me)|Silenzia gli altri piani|Mostra FPS e ping",
        ru = "Настройки|Выключить все звуки (у меня)|Заглушить чужие пианино|Показывать FPS и пинг",
        ja = "設定|すべての音を消す（自分のみ）|他のピアノを消す|FPSとPingを表示",
        ko = "설정|모든 소리 끄기 (나만)|다른 피아노 끄기|FPS와 핑 표시",
        ["zh-cn"] = "设置|关闭所有声音（仅自己）|屏蔽其他钢琴|显示 FPS 和延迟",
        ["zh-tw"] = "設定|關閉所有聲音（僅自己）|靜音其他鋼琴|顯示 FPS 和延遲",
        id = "Pengaturan|Matikan semua suara (untukku)|Bisukan piano lain|Tampilkan FPS dan ping",
        th = "ตั้งค่า|ปิดเสียงทั้งหมด (เฉพาะฉัน)|ปิดเสียงเปียโนคนอื่น|แสดง FPS และปิง",
        vi = "Cài đặt|Tắt mọi âm thanh (phía tôi)|Tắt đàn của người khác|Hiện FPS và ping",
        tr = "Ayarlar|Tüm sesleri kapat (bende)|Diğer piyanoları kapat|FPS ve ping göster",
        pl = "Ustawienia|Wycisz wszystko (u mnie)|Wycisz inne pianina|Pokaż FPS i ping",
        ar = "الإعدادات|كتم كل الأصوات (لي فقط)|كتم البيانو الآخر|إظهار FPS والبينغ",
    }
    local locale = "en"
    pcall(function() locale = string.lower(Players.LocalPlayer.LocaleId) end)
    local code = string.sub(locale, 1, 2)
    if code == "zh" then
        code = (locale:find("tw") or locale:find("hk") or locale:find("hant")) and "zh-tw" or "zh-cn"
    end
    local i = 0
    for mot in string.gmatch(t[code] or t.en, "[^|]+") do
        i = i + 1
        TXT[cles[i]] = mot
    end
end

---------------------------------------------------------------- Style
local C = {
    fond = Color3.fromRGB(26, 25, 23),
    panneau = Color3.fromRGB(34, 32, 29),
    survol = Color3.fromRGB(44, 41, 37),
    trait = Color3.fromRGB(56, 52, 46),
    ivoire = Color3.fromRGB(237, 232, 220),
    gris = Color3.fromRGB(154, 147, 133),
    laiton = Color3.fromRGB(205, 164, 88),
    rouge = Color3.fromRGB(212, 101, 87),
    ebene = Color3.fromRGB(16, 15, 14),
    vert = Color3.fromRGB(111, 184, 116),
    suivant = Color3.fromRGB(122, 104, 72),
}
local F_TITRE, F_FORT, F_TEXTE = Enum.Font.GothamBold, Enum.Font.GothamMedium, Enum.Font.Gotham
local H_LIGNE, LOT = 46, 40

local function creer(classe, parent, props)
    local o = Instance.new(classe)
    for k, v in pairs(props or {}) do
        o[k] = v
    end
    o.Parent = parent
    return o
end

local function coin(o, r)
    creer("UICorner", o, { CornerRadius = UDim.new(0, r or 6) })
end

local function cadre(parent, x, y, w, h, couleur, props)
    local p = { Position = UDim2.new(0, x, 0, y), Size = UDim2.new(0, w, 0, h), BorderSizePixel = 0 }
    if couleur then
        p.BackgroundColor3 = couleur
    else
        p.BackgroundTransparency = 1
    end
    for k, v in pairs(props or {}) do
        p[k] = v
    end
    return creer("Frame", parent, p)
end

local function texte(parent, x, y, w, h, contenu, taille, couleur, police, props)
    local p = {
        Position = UDim2.new(0, x, 0, y), Size = UDim2.new(0, w, 0, h), BackgroundTransparency = 1,
        Text = contenu, TextSize = taille, TextColor3 = couleur or C.ivoire, Font = police or F_TEXTE,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }
    for k, v in pairs(props or {}) do
        p[k] = v
    end
    return creer("TextLabel", parent, p)
end

local function bouton(parent, x, y, w, h, contenu, taille, fond, clic)
    local b = creer("TextButton", parent, {
        Position = UDim2.new(0, x, 0, y), Size = UDim2.new(0, w, 0, h), BorderSizePixel = 0,
        Text = contenu, TextSize = taille, TextColor3 = C.ivoire, Font = F_FORT, AutoButtonColor = false,
        BackgroundColor3 = fond or C.survol, BackgroundTransparency = fond and 0 or 1,
    })
    coin(b)
    if not fond then
        b.MouseEnter:Connect(function() b.BackgroundTransparency = 0 end)
        b.MouseLeave:Connect(function() b.BackgroundTransparency = 1 end)
    end
    if clic then
        b.MouseButton1Click:Connect(clic)
    end
    return b
end

local function icone(parent, x, y, taille)
    local carre = cadre(parent, x, y, taille, taille, C.laiton)
    coin(carre, 8)
    local id = tostring(ICON_ID):match("%d+")
    if id then
        carre.BackgroundTransparency = 1
        coin(creer("ImageLabel", carre, {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop,
            Image = "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420",
        }), 8)
    else
        texte(carre, 0, 0, taille, taille, "Z", taille * 0.6, C.ebene, F_TITRE,
            { TextXAlignment = Enum.TextXAlignment.Center })
    end
    return carre
end

---------------------------------------------------------------- Fichiers
local function telecharger(url)
    local ok, res = pcall(function() return game:HttpGet(url, true) end)
    if ok and type(res) == "string" then
        return res
    end
    ok, res = pcall(function() return game:HttpGet(url) end)
    if ok and type(res) == "string" then
        return res
    end
    return nil
end

local function lire(chemin)
    if type(readfile) ~= "function" then
        return nil
    end
    local ok, res = pcall(readfile, chemin)
    if ok and type(res) == "string" then
        return res
    end
    return nil
end

---------------------------------------------------------------- Catalogue
local EXCLUS = {}
local MOTS_CLES_CORRIGES = {}

local NOMS_CAT = {
    best = TXT.best, peak = "Peak", epic = TXT.epic, beautiful = TXT.beautiful,
    ["video games"] = TXT.games, ["movies/tv"] = TXT.movies, ["anime/jpop"] = "Anime / J-pop",
    ["pop/hiphop"] = "Pop / Hip-hop", classical = TXT.classical, electronic = TXT.electronic,
    sad = TXT.sad, memes = TXT.memes, rock = "Rock", undertale = "Undertale", deltarune = "Deltarune",
    minecraft = "Minecraft", nintendo = "Nintendo", ["geometry dash"] = "Geometry Dash",
    ["phonk/funk"] = "Phonk / Funk", ["creepy/weirdcore"] = "Creepy / Weirdcore",
    seasonal = TXT.seasonal, new = TXT.new, omori = "Omori", ddlc = "DDLC",
}
local ORDRE_CAT = {
    "best", "peak", "epic", "beautiful", "video games", "movies/tv", "memes", "classical", "pop/hiphop",
    "anime/jpop", "sad", "seasonal", "electronic", "phonk/funk", "rock", "creepy/weirdcore", "undertale",
    "deltarune", "minecraft", "nintendo", "geometry dash", "omori", "ddlc", "new",
}

local function chargerCatalogue()
    local ok, ancien = pcall(ANCIEN_SCRIPT)
    if ok and type(ancien) == "table" then
        return ancien.Katalog
    end
    return nil
end

local function preparer(brut)
    local liste, parId, compte = {}, {}, {}
    for _, r in ipairs(brut or {}) do
        if not EXCLUS[r.f] and not parId[r.f] then
            local s = { id = r.f, nom = r.n, tempo = r.b or 120, mots = MOTS_CLES_CORRIGES[r.f] or r.a or {}, cats = {}, estCat = {} }
            for _, cat in ipairs(r.c or {}) do
                if not s.estCat[cat] then
                    s.estCat[cat] = true
                    s.cats[#s.cats + 1] = cat
                    compte[cat] = (compte[cat] or 0) + 1
                end
            end
            s.recherche = string.lower(s.nom .. " " .. table.concat(s.mots, " ") .. " " .. table.concat(s.cats, " "))
            liste[#liste + 1] = s
            parId[s.id] = s
        end
    end
    table.sort(liste, function(a, b) return string.lower(a.nom) < string.lower(b.nom) end)
    local cats = {}
    for _, cle in ipairs(ORDRE_CAT) do
        if compte[cle] then
            cats[#cats + 1] = { cle = cle, nom = NOMS_CAT[cle], n = compte[cle] }
        end
    end
    return liste, parId, cats
end

---------------------------------------------------------------- Partitions
local function lirePartition(src)
    if type(src) ~= "string" then
        return nil
    end
    src = src:gsub("%-%-%[%[.-%]%]", "")
    local pas, temps, notes = {}, 0, 0
    for ligne in (src .. "\n"):gmatch("([^\n]*)\n") do
        local i = 1
        while true do
            local debut, ouvre, nom = ligne:find("([%a_][%w_]*)%s*%(", i)
            if not debut then
                break
            end
            if ligne:sub(i, debut - 1):find("%-%-") then
                break -- le reste de la ligne est un commentaire
            end
            -- chercher la parenthèse fermante, en ignorant les guillemets
            local profondeur, guillemet, j = 0, nil, ouvre
            while j <= #ligne do
                local ch = ligne:sub(j, j)
                if guillemet then
                    if ch == "\\" then
                        j = j + 1
                    elseif ch == guillemet then
                        guillemet = nil
                    end
                elseif ch == '"' or ch == "'" then
                    guillemet = ch
                elseif ch == "(" then
                    profondeur = profondeur + 1
                elseif ch == ")" then
                    profondeur = profondeur - 1
                    if profondeur == 0 then
                        break
                    end
                end
                j = j + 1
            end
            if j > #ligne then
                break
            end
            local args = ligne:sub(ouvre + 1, j - 1)
            if nom == "keypress" then
                local q = args:match("^%s*([\"'])")
                if q then
                    local touches, k = {}, args:find(q, 1, true) + 1
                    while k <= #args do
                        local ch = args:sub(k, k)
                        if ch == "\\" then
                            k = k + 1
                            ch = args:sub(k, k)
                        elseif ch == q then
                            break
                        end
                        touches[#touches + 1] = ch
                        k = k + 1
                    end
                    local duree = tonumber(args:sub(k + 1):match("^%s*,%s*([%d%.]+)") or "")
                    if #touches > 0 then
                        pas[#pas + 1] = { t = "k", touches = table.concat(touches), duree = duree, s = temps }
                        notes = notes + 1
                    end
                end
            elseif nom == "rest" then
                local n = tonumber(args:match("^%s*([%d%.]+)") or "")
                if n and n > 0 then
                    pas[#pas + 1] = { t = "r", duree = n, s = temps }
                    temps = temps + n
                end
            elseif nom == "pedalDown" then
                pas[#pas + 1] = { t = "pd", s = temps }
            elseif nom == "pedalUp" then
                pas[#pas + 1] = { t = "pu", s = temps }
            end
            i = j + 1
        end
    end
    if notes == 0 then
        return nil
    end
    return { pas = pas, total = temps }
end
ZNRXHB.PartiturLesen = lirePartition

---------------------------------------------------------------- Clavier virtuel
local BLANCHES = "1234567890qwertyuiopasdfghjklzxcvbnm"
local NOIRES = "!@$%^*(QWETYIOPSDGHJLZCVB"

local TOUCHES = {}
do
    local chiffres = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Zero" }
    local hauts = "!@#$%^&*()"
    for i = 1, 10 do
        local bas = tostring(i % 10)
        TOUCHES[bas] = { TK[chiffres[i]], false }
        TOUCHES[hauts:sub(i, i)] = { TK[chiffres[i]], true }
    end
    for i = 0, 25 do
        local maj = string.char(65 + i)
        TOUCHES[string.lower(maj)] = { TK[maj], false }
        TOUCHES[maj] = { TK[maj], true }
    end
    local autres = {
        { "-", "_", "Minus" }, { "=", "+", "Equals" }, { "`", "~", "Backquote" }, { "[", "{", "LeftBracket" },
        { "]", "}", "RightBracket" }, { "\\", "|", "BackSlash" }, { ";", ":", "Semicolon" }, { "'", '"', "Quote" },
        { ",", "<", "Comma" }, { ".", ">", "Period" }, { "/", "?", "Slash" },
    }
    for _, a in ipairs(autres) do
        TOUCHES[a[1]] = { TK[a[3]], false }
        TOUCHES[a[2]] = { TK[a[3]], true }
    end
end

local function envoyer(appui, code)
    pcall(function()
        VirtualInput:SendKeyEvent(appui, code, false, game)
    end)
end

local function separer(chaine)
    local t, i = {}, 1
    while i <= #chaine do
        local prefixe = string.lower(chaine:sub(i, i + 4))
        if prefixe == "ctrl+" or prefixe == "caps+" then
            local ch = chaine:sub(i + 5, i + 5)
            if ch ~= "" then
                t[#t + 1] = { c = ch, ctrl = prefixe == "ctrl+" }
            end
            i = i + 6
        else
            t[#t + 1] = { c = chaine:sub(i, i), ctrl = false }
            i = i + 1
        end
    end
    return t
end

function ZNRXHB:_allumer(car, actif)
    local t = self.piano and self.piano[car]
    if t then
        t.cadre.BackgroundColor3 = actif and C.laiton or t.couleur
    end
end

function ZNRXHB:_relacher(code)
    local e = self.enfoncees[code]
    if not e then
        return
    end
    self.enfoncees[code] = nil
    envoyer(false, code)
    if e.car then
        self:_allumer(e.car, false)
    end
end

function ZNRXHB:_toutRelacher()
    local codes = {}
    for code in pairs(self.enfoncees) do
        codes[#codes + 1] = code
    end
    for _, code in ipairs(codes) do
        self:_relacher(code)
    end
end

function ZNRXHB:_jouerNote(etape, essai)
    -- pas de touches envoyées pendant que le joueur écrit (recherche, chat)
    if UserInput:GetFocusedTextBox() then
        return
    end
    for _, n in ipairs(separer(etape.touches)) do
        local def = TOUCHES[n.c]
        if def then
            local code, maj = def[1], def[2]
            self:_relacher(code) -- permet de rejouer une note encore tenue
            if n.ctrl then envoyer(true, TK.LeftControl) end
            if maj then envoyer(true, TK.LeftShift) end
            envoyer(true, code)
            -- Maj et Ctrl relâchés tout de suite pour ne pas altérer les notes suivantes
            if maj then envoyer(false, TK.LeftShift) end
            if n.ctrl then envoyer(false, TK.LeftControl) end

            local jeton = {}
            self.enfoncees[code] = { jeton = jeton, car = n.c }
            self:_allumer(n.c, true)
            local duree = 0.03
            if etape.duree then
                duree = math.max(0.03, etape.duree * 60 / self.tempo * (0.55 + math.random() * 0.3))
            end
            task.delay(duree, function()
                local e = self.enfoncees[code]
                if e and e.jeton == jeton and self.essai == essai then
                    self:_relacher(code)
                end
            end)
        end
    end
end

---------------------------------------------------------------- Apprentissage
-- KeyCode = position physique de la touche : fonctionne aussi en AZERTY
local INVERSE = {}
for car, def in pairs(TOUCHES) do
    INVERSE[def[1]] = INVERSE[def[1]] or {}
    INVERSE[def[1]][def[2]] = car
end

local function nomTouche(car)
    local def = TOUCHES[car]
    local ok, nom = pcall(function() return UserInput:GetStringForKeyCode(def[1]) end)
    if not ok or type(nom) ~= "string" or nom == "" then
        nom = car
    end
    return (def[2] and "⇧ " or "") .. string.upper(nom)
end

local function regrouper(pas)
    local groupes, g, vus = {}, nil, {}
    for _, e in ipairs(pas) do
        if e.t == "k" then
            for _, n in ipairs(separer(e.touches)) do
                if TOUCHES[n.c] then
                    if not g or g.s ~= e.s then
                        g, vus = { s = e.s, notes = {} }, {}
                        groupes[#groupes + 1] = g
                    end
                    if not vus[n.c] then
                        vus[n.c] = true
                        g.notes[#g.notes + 1] = { c = n.c, ctrl = n.ctrl }
                    end
                end
            end
        end
    end
    return groupes
end

function ZNRXHB:_peindre(car, couleur)
    local t = self.piano[car]
    if t then
        t.cadre.BackgroundColor3 = couleur or t.couleur
        t.nom.Text = couleur and nomTouche(car) or ""
    end
end

function ZNRXHB:_nettoyerPiano()
    for car in pairs(self.piano) do
        self:_peindre(car, nil)
    end
end

-- couleur d'une touche selon l'exercice en cours
function ZNRXHB:_couleurExercice(car)
    local g = self.groupes and self.groupes[self.iGroupe]
    if g then
        for _, n in ipairs(g.notes) do
            if n.c == car then
                return n.quand and C.vert or C.laiton
            end
        end
        local apres = self.groupes[self.iGroupe + 1]
        if apres then
            for _, n in ipairs(apres.notes) do
                if n.c == car then
                    return C.suivant
                end
            end
        end
    end
    return nil
end

function ZNRXHB:_rafraichirExercice()
    for car in pairs(self.piano) do
        self:_peindre(car, self:_couleurExercice(car))
    end
    for _, enfant in ipairs(self.cases:GetChildren()) do
        enfant:Destroy()
    end
    self.scoreBien.Text = TXT.good .. "  " .. self.bien
    self.scoreErreur.Text = TXT.errors .. "  " .. self.erreurs

    local g = self.groupes[self.iGroupe]
    if not g then
        local total = self.bien + self.erreurs
        self.consigne.Text = TXT.done
        self.ensuite.Text = total > 0 and (math.floor(self.bien / total * 100 + 0.5) .. " %") or ""
        return
    end
    self.consigne.Text = TXT.press
    local nb = #g.notes
    local largeur = math.min(92, math.floor((470 - (nb - 1) * 8) / nb))
    local x = (470 - (nb * largeur + (nb - 1) * 8)) / 2
    for _, n in ipairs(g.notes) do
        local case = cadre(self.cases, x, 0, largeur, 74, n.quand and C.vert or C.survol)
        coin(case, 8)
        creer("UIStroke", case, { Color = n.quand and C.vert or C.laiton, Thickness = 2 })
        texte(case, 0, 0, largeur, 74, (n.ctrl and "Ctrl " or "") .. nomTouche(n.c), nb > 6 and 16 or 24,
            n.quand and C.ebene or C.ivoire, F_TITRE, { TextXAlignment = Enum.TextXAlignment.Center })
        x = x + largeur + 8
    end
    local morceaux = {}
    for i = self.iGroupe + 1, math.min(#self.groupes, self.iGroupe + 5) do
        local noms = {}
        for _, n in ipairs(self.groupes[i].notes) do
            noms[#noms + 1] = nomTouche(n.c)
        end
        morceaux[#morceaux + 1] = table.concat(noms, " + ")
    end
    self.ensuite.Text = #morceaux > 0 and (TXT.nextKeys .. " :  " .. table.concat(morceaux, "     ")) or ""
end

function ZNRXHB:_allerGroupe(i)
    for _, g in ipairs(self.groupes) do
        for _, n in ipairs(g.notes) do
            n.quand = nil
        end
    end
    self.iGroupe = i
    local g = self.groupes[i]
    self.position = g and g.s or self.data.total
    self:_progression()
    self:_rafraichirExercice()
end

function ZNRXHB:_apprendre()
    self.groupes = regrouper(self.data.pas)
    self.bien, self.erreurs = 0, 0
    self.panneau.Visible = true
    self.titreExercice.Text = self.courant.nom
    self.retour.Text = ""
    self:_allerGroupe(1)
end

function ZNRXHB:_appui(car)
    if self.mode ~= "learn" or not self.enLecture then
        return
    end
    local g = self.groupes and self.groupes[self.iGroupe]
    if not g then
        return
    end
    local trouve
    for _, n in ipairs(g.notes) do
        if n.c == car then
            trouve = n
        end
    end
    local essai = self.essai
    if not trouve then
        self.erreurs = self.erreurs + 1
        self.scoreErreur.Text = TXT.errors .. "  " .. self.erreurs
        self.retour.Text = ""
        self:_peindre(car, C.rouge)
        task.delay(0.25, function()
            if not self.mort and self.essai == essai then
                self:_peindre(car, self:_couleurExercice(car))
            end
        end)
        return
    end
    trouve.quand = os.clock()

    -- accord : les touches doivent être tenues ensemble ou enchaînées rapidement
    local complet = true
    for _, n in ipairs(g.notes) do
        if n.quand and os.clock() - n.quand > 0.8
            and not UserInput:IsKeyDown(TOUCHES[n.c][1]) then
            n.quand = nil
        end
        if not n.quand then
            complet = false
        end
    end
    if not complet then
        self:_rafraichirExercice()
        return
    end

    self.bien = self.bien + 1
    self.retour.Text = TXT.good
    local joues = g.notes
    self:_allerGroupe(self.iGroupe + 1)
    for _, n in ipairs(joues) do
        self:_peindre(n.c, C.vert)
    end
    task.delay(0.18, function()
        if not self.mort and self.essai == essai then
            for _, n in ipairs(joues) do
                self:_peindre(n.c, self:_couleurExercice(n.c))
            end
        end
    end)
end

function ZNRXHB:ModeSetzen(mode)
    if self.mode == mode or (mode == "learn" and not UserInput.KeyboardEnabled) then
        return
    end
    local relancer = (self.enLecture or self.charge) and self.courant
    local file, boucle = self.file, self.boucleAlea
    self:_interrompre()
    self.mode, self.position = mode, 0
    self:_modeAffiche()
    self:_etat()
    self:_progression()
    if relancer then
        self.file, self.boucleAlea = file, boucle
        self:Abspielen(relancer, true)
    end
end

function ZNRXHB:_modeAffiche()
    for mode, b in pairs(self.boutonsMode) do
        local actif = mode == self.mode
        b.BackgroundColor3 = actif and C.laiton or C.survol
        b.TextColor3 = actif and C.ebene or C.ivoire
    end
end

---------------------------------------------------------------- Lecture
function ZNRXHB:_tempoDe(s)
    return self.tempos[s.id] or s.tempo
end

function ZNRXHB:_interrompre()
    self.essai = self.essai + 1
    self.enLecture, self.enPause, self.charge = false, false, false
    self:_toutRelacher()
    if self.groupes then
        self.groupes = nil
        self.panneau.Visible = false
        self:_nettoyerPiano()
    end
end

function ZNRXHB:_boucle(depart)
    local essai, data = self.essai, self.data
    local temps = data.pas[depart] and data.pas[depart].s or 0
    local reserve, dernier = 0, os.clock()
    for i = depart, #data.pas do
        while self.enPause and self.essai == essai do
            RunService.Heartbeat:Wait()
            dernier = os.clock()
        end
        if self.essai ~= essai then
            return
        end
        local e = data.pas[i]
        if e.t == "k" then
            self:_jouerNote(e, essai)
        elseif e.t == "pd" then
            envoyer(true, TK.Space)
            self.enfoncees[TK.Space] = { jeton = {} }
        elseif e.t == "pu" then
            self:_relacher(TK.Space)
        else
            while reserve < e.duree do
                RunService.Heartbeat:Wait()
                if self.essai ~= essai then
                    return
                end
                local maintenant = os.clock()
                if not self.enPause then
                    reserve = reserve + (maintenant - dernier) * self.tempo / 60
                    self.position = temps + math.min(reserve, e.duree)
                    self:_progression()
                end
                dernier = maintenant
            end
            -- le surplus est conservé : le morceau ne ralentit plus
            reserve = math.min(reserve - e.duree, 0.25)
            temps = temps + e.duree
        end
    end
    if self.essai == essai then
        self:_fin(essai)
    end
end

function ZNRXHB:_fin(essai)
    self.enLecture, self.position = false, 0
    self:_toutRelacher()
    self:_etat()
    self:_progression()
    task.delay(0.65, function()
        if self.mort or self.essai ~= essai then
            return
        end
        if self.boucleAlea then
            self:ZufallAbspielen(true)
        elseif self.file then
            self.indexFile = self.indexFile % #self.file + 1
            self:Abspielen(self.file[self.indexFile], true)
        end
    end)
end

function ZNRXHB:Abspielen(s, automatique)
    if type(s) == "string" then
        s = self.parId[s]
    end
    if self.mort or not s then
        return
    end
    if not automatique then
        self.file = nil -- un choix manuel quitte la playlist en cours
    end
    self:_interrompre()
    local essai = self.essai
    self.courant, self.tempo, self.position = s, self:_tempoDe(s), 0
    self.data, self.erreur, self.charge = nil, false, true
    self:_etat()
    self:_progression()

    task.spawn(function()
        local data = self.cache[s.id]
        if not data and self.base ~= "" then
            data = lirePartition(telecharger(self.base .. s.id))
        end
        if self.essai ~= essai then
            return
        end
        self.charge = false
        if not data then
            self.erreur = true
            self:_etat()
            self:Hinweis(TXT.dlFail .. " : " .. s.nom, C.rouge)
            return
        end
        self.cache[s.id] = data
        self.data, self.enLecture = data, true
        self:_etat()
        self:_progression()
        if self.mode == "learn" then
            self:_apprendre()
        else
            self:_boucle(1)
        end
    end)
end

function ZNRXHB:Stopp()
    self:_interrompre()
    self.boucleAlea, self.file, self.position, self.erreur = false, nil, 0, false
    self:_etat()
    self:_progression()
    self:_navigation()
    self:Hinweis(TXT.stopped)
end

function ZNRXHB:PauseUmschalten()
    if self.enLecture and self.mode == "auto" then
        self.enPause = not self.enPause
        if self.enPause then
            self:_toutRelacher()
        end
        self:_etat()
    end
end

function ZNRXHB:ZufallAbspielen(automatique)
    local l = self:_selection()
    if #l == 0 then
        l = self.liste
    end
    if #l == 0 then
        return
    end
    local i = math.random(#l)
    if #l > 1 and l[i] == self.courant then
        i = i % #l + 1
    end
    self:Abspielen(l[i], automatique)
end

function ZNRXHB:ZufallSchleifeUmschalten()
    self.boucleAlea = not self.boucleAlea
    self.file = nil
    self:Hinweis(self.boucleAlea and TXT.loopOn or TXT.loopOff, C.laiton)
    self:_navigation()
    if self.boucleAlea and not self.enLecture and not self.charge then
        self:ZufallAbspielen(true)
    end
end

function ZNRXHB:_allerA(fraction)
    local d = self.data
    if not (self.enLecture and d and d.total > 0) then
        return
    end
    local cible = math.clamp(fraction, 0, 1) * d.total
    if self.mode == "learn" then
        for i, g in ipairs(self.groupes) do
            if g.s >= cible then
                self:_allerGroupe(i)
                break
            end
        end
        return
    end
    local index = #d.pas
    for i, e in ipairs(d.pas) do
        if e.s >= cible then
            index = i
            break
        end
    end
    local pause = self.enPause
    self:_interrompre()
    self.enLecture, self.enPause, self.position = true, pause, d.pas[index].s
    self:_etat()
    self:_progression()
    task.spawn(function()
        self:_boucle(index)
    end)
end

---------------------------------------------------------------- Favoris et playlist
function ZNRXHB:FavoritUmschalten(s)
    local ajout = not self.favoris[s.id]
    self.favoris[s.id] = ajout or nil
    if type(writefile) == "function" then
        local ids = {}
        for id in pairs(self.favoris) do
            ids[#ids + 1] = id
        end
        pcall(writefile, self.fichierFav, table.concat(ids, "\n"))
    end
    self:Hinweis(ajout and TXT.favAdd or TXT.favDel, C.laiton)
    self:ListeZeichnen(true)
    self:_navigation()
end

function ZNRXHB:ListeUmschalten(s)
    local i = table.find(self.playlist, s.id)
    if i then
        table.remove(self.playlist, i)
        local j = self.file and table.find(self.file, s)
        if j then
            table.remove(self.file, j)
            if j <= self.indexFile then self.indexFile = self.indexFile - 1 end
            if #self.file == 0 then self.file = nil end
        end
    else
        self.playlist[#self.playlist + 1] = s.id
    end
    self:Hinweis(i and TXT.listDel or TXT.listAdd, C.laiton)
    self:ListeZeichnen(true)
    self:_navigation()
end

function ZNRXHB:ListeAbspielen(melanger)
    local file = {}
    for _, id in ipairs(self.playlist) do
        file[#file + 1] = self.parId[id]
    end
    if #file == 0 then
        return
    end
    if melanger then
        for i = #file, 2, -1 do
            local j = math.random(i)
            file[i], file[j] = file[j], file[i]
        end
    end
    self.boucleAlea, self.file, self.indexFile = false, file, 1
    self:_navigation()
    self:Abspielen(file[1], true)
end

---------------------------------------------------------------- Liste affichée
function ZNRXHB:_selection()
    local q = string.lower(self.filtre)
    local source = self.liste
    if self.vue == "playlist" then
        source = {}
        for _, id in ipairs(self.playlist) do
            source[#source + 1] = self.parId[id]
        end
    end
    local res = {}
    for _, s in ipairs(source) do
        local garde = self.vue == "all" or self.vue == "playlist"
            or (self.vue == "fav" and self.favoris[s.id])
            or (self.vue == "cat" and s.estCat[self.cat])
        if garde and (q == "" or s.recherche:find(q, 1, true)) then
            res[#res + 1] = s
        end
    end
    return res
end

function ZNRXHB:_marquer(ligne)
    local actif = self.courant == ligne.son
    ligne.titre.TextColor3 = actif and C.laiton or C.ivoire
    ligne.repere.Visible = actif
end

function ZNRXHB:_ligne(s, i)
    local l = bouton(self.zone, 0, (i - 1) * H_LIGNE, 486, H_LIGNE - 2, "", 1, nil, function()
        self:Abspielen(s)
    end)
    local repere = cadre(l, 0, 10, 3, H_LIGNE - 22, C.laiton)
    local titre = texte(l, 14, 6, 310, 17, s.nom, 14, C.ivoire, F_FORT)
    local infos = {}
    for k = 1, math.min(2, #s.cats) do
        infos[k] = NOMS_CAT[s.cats[k]] or s.cats[k]
    end
    texte(l, 14, 24, 310, 14, table.concat(infos, ", "), 11, C.gris)
    texte(l, 330, 0, 70, H_LIGNE - 2, s.tempo .. " BPM", 11, C.gris, F_TEXTE, { TextXAlignment = Enum.TextXAlignment.Right })
    local fav = bouton(l, 412, 7, 30, 30, self.favoris[s.id] and "★" or "☆", 18, nil, function()
        self:FavoritUmschalten(s)
    end)
    fav.TextColor3 = self.favoris[s.id] and C.laiton or C.gris
    local dedans = table.find(self.playlist, s.id) ~= nil
    local plus = bouton(l, 448, 7, 30, 30, dedans and "✓" or "+", 18, nil, function()
        self:ListeUmschalten(s)
    end)
    plus.TextColor3 = dedans and C.laiton or C.gris
    local ligne = { son = s, titre = titre, repere = repere }
    self.lignes[#self.lignes + 1] = ligne
    self:_marquer(ligne)
end

function ZNRXHB:_charger()
    local debut = #self.lignes + 1
    for i = debut, math.min(#self.resultats, debut + LOT - 1) do
        self:_ligne(self.resultats[i], i)
    end
end

function ZNRXHB:ListeZeichnen(garderPosition)
    if self.mort then
        return
    end
    local position = self.zone.CanvasPosition
    local dejaChargees = #self.lignes
    for _, enfant in ipairs(self.zone:GetChildren()) do
        enfant:Destroy()
    end
    self.lignes = {}
    self.resultats = self:_selection()
    local n = #self.resultats

    local titre = TXT.all
    if self.vue == "fav" then
        titre = TXT.fav
    elseif self.vue == "playlist" then
        titre = TXT.playlist
    elseif self.vue == "cat" then
        titre = NOMS_CAT[self.cat]
    end
    self.titreVue.Text = titre
    self.compteur.Text = TXT.songs .. " : " .. n
    self.outils.Visible = self.vue == "playlist" and #self.playlist > 0
    self.compteur.Visible = not self.outils.Visible
    self.zone.CanvasSize = UDim2.new(0, 0, 0, n * H_LIGNE)

    if n == 0 then
        local msg = TXT.emptySearch
        if #self.liste == 0 then
            msg = TXT.noCatalog
        elseif self.vue == "fav" and self.filtre == "" then
            msg = TXT.emptyFav
        elseif self.vue == "playlist" and self.filtre == "" then
            msg = TXT.emptyList
        end
        texte(self.zone, 30, 40, 426, 60, msg, 13, C.gris, F_TEXTE,
            { TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true })
    end

    self:_charger()
    if garderPosition then
        while #self.lignes < math.min(n, dejaChargees) do
            self:_charger()
        end
        self.zone.CanvasPosition = position
    else
        self.zone.CanvasPosition = Vector2.new(0, 0)
    end
end

function ZNRXHB:AnsichtSetzen(vue, cat)
    self.vue, self.cat = vue, cat
    self:ListeZeichnen()
    self:_navigation()
end

---------------------------------------------------------------- Affichage
function ZNRXHB:_navigation()
    for cle, item in pairs(self.nav) do
        local actif = cle == self.vue or (self.vue == "cat" and cle == "cat:" .. self.cat)
            or (cle == "loop" and self.boucleAlea)
        item.fond.BackgroundTransparency = actif and 0 or 1
        item.nom.TextColor3 = actif and C.laiton or C.ivoire
    end
    self.nav.all.n.Text = tostring(#self.liste)
    local n = 0
    for _ in pairs(self.favoris) do
        n = n + 1
    end
    self.nav.fav.n.Text = tostring(n)
    self.nav.playlist.n.Text = tostring(#self.playlist)
end

function ZNRXHB:_etat()
    if self.mort then
        return
    end
    local etat, couleur = TXT.ready, C.gris
    if self.charge then
        etat = TXT.loading
    elseif self.enPause then
        etat = TXT.paused
    elseif self.enLecture then
        etat, couleur = self.mode == "learn" and TXT.learn or TXT.playing, C.laiton
    elseif self.erreur then
        etat, couleur = TXT.error, C.rouge
    end
    local s = self.courant
    if self.lettreDisque then
        local initiale = "♪"
        if s then
            initiale = string.upper(string.match(s.nom, "[%w]") or string.sub(s.nom, 1, 1))
        end
        if self.lettreDisque.Text ~= initiale then
            self.lettreDisque.Text = initiale
        end
    end
    self.nomLecture.Text = s and s.nom or TXT.nosong
    self.etatLecture.Text = s and etat or TXT.choose
    self.etatLecture.TextColor3 = couleur
    self.boutonJouer.Text = (self.enLecture or self.charge) and "■" or "▶"
    self.boutonPause.Text = self.enPause and "▶" or "II"
    self.boutonPause.TextColor3 = (self.enLecture and self.mode == "auto") and C.ivoire or C.gris
    self.champTempo.Text = s and tostring(self:_tempoDe(s)) or "-"
    for _, ligne in ipairs(self.lignes) do
        self:_marquer(ligne)
    end
end

function ZNRXHB:_progression()
    if self.mort then
        return
    end
    local total = self.data and self.data.total or 0
    local pos = self.position or 0
    local function format(temps)
        local sec = math.floor(temps * 60 / self.tempo)
        return string.format("%d:%02d", math.floor(sec / 60), sec % 60)
    end
    self.remplissage.Size = UDim2.new(total > 0 and math.clamp(pos / total, 0, 1) or 0, 0, 1, 0)
    local t1, t2 = format(pos), format(total)
    if self.tempsA.Text ~= t1 then self.tempsA.Text = t1 end
    if self.tempsB.Text ~= t2 then self.tempsB.Text = t2 end
end

function ZNRXHB:TempoSetzen(valeur)
    local s = self.courant
    valeur = tonumber(valeur)
    if s and valeur then
        valeur = math.clamp(math.floor(valeur + 0.5), 20, 400)
        self.tempos[s.id] = valeur
        self.tempo = valeur
    end
    self.champTempo.Text = s and tostring(self:_tempoDe(s)) or "-"
    self:_progression()
end

function ZNRXHB:Hinweis(message, couleur)
    if self.mort then
        return
    end
    self.numAvis = (self.numAvis or 0) + 1
    local num = self.numAvis
    self.avis.Visible = true
    self.avisTexte.Text = message
    self.avisTrait.BackgroundColor3 = couleur or C.gris
    task.delay(2.4, function()
        if not self.mort and self.numAvis == num then
            self.avis.Visible = false
        end
    end)
end

---------------------------------------------------------------- Sons (uniquement chez toi)
local DISTANCE_MON_PIANO = 14 -- en studs : au-delà, c'est le piano de quelqu'un d'autre

function ZNRXHB:_estUnAutre(son)
    local porteur = son.Parent
    if not porteur then
        return false
    end
    for _, joueur in ipairs(Players:GetPlayers()) do
        if joueur ~= Players.LocalPlayer and joueur.Character and son:IsDescendantOf(joueur.Character) then
            return true
        end
    end
    local position
    if porteur:IsA("BasePart") then
        position = porteur.Position
    elseif porteur:IsA("Attachment") then
        position = porteur.WorldPosition
    end
    local perso = Players.LocalPlayer.Character
    local racine = perso and perso:FindFirstChild("HumanoidRootPart")
    return position ~= nil and racine ~= nil and (position - racine.Position).Magnitude > DISTANCE_MON_PIANO
end

function ZNRXHB:_reglerSon(son)
    local couper = self.options.muteAll or (self.options.muteOthers and self:_estUnAutre(son))
    local ancien = self.groupesSon[son]
    if couper then
        if not ancien then
            self.groupesSon[son] = { groupe = son.SoundGroup }
        end
        son.SoundGroup = self.silence
    elseif ancien then
        son.SoundGroup = ancien.groupe
        self.groupesSon[son] = nil
    end
end

function ZNRXHB:_suivreSon(son)
    if not son:IsA("Sound") then
        return
    end
    if not self.sonsSuivis[son] then
        self.sonsSuivis[son] = son.Played:Connect(function()
            self:_reglerSon(son)
        end)
    end
    self:_reglerSon(son)
end

function ZNRXHB:_appliquerSons()
    local actif = self.options.muteAll or self.options.muteOthers
    if actif and not self.silence then
        self.silence = creer("SoundGroup", game:GetService("SoundService"), { Name = "ZNRXHB_Silence", Volume = 0 })
        for _, objet in ipairs(game:GetDescendants()) do
            pcall(self._suivreSon, self, objet)
        end
        self.ajoutSons = game.DescendantAdded:Connect(function(objet)
            pcall(self._suivreSon, self, objet)
        end)
    elseif actif then
        for son in pairs(self.sonsSuivis) do
            pcall(self._reglerSon, self, son)
        end
    elseif self.silence then
        self.ajoutSons:Disconnect()
        for son, connexion in pairs(self.sonsSuivis) do
            connexion:Disconnect()
            pcall(self._reglerSon, self, son)
        end
        self.sonsSuivis = {}
        self.silence:Destroy()
        self.silence = nil
    end
end

function ZNRXHB:_panneauParametres()
    local p = cadre(self.fenetre, 456, 52, 320, 132, C.panneau, { Visible = false, Active = true, ZIndex = 8 })
    coin(p, 8)
    creer("UIStroke", p, { Color = C.trait })
    self.parametres = p
    local function option(i, cle, nom)
        local y = 8 + (i - 1) * 40
        local b = bouton(p, 8, y, 304, 36, "", 1, nil, nil)
        texte(b, 8, 0, 240, 36, nom, 12, C.ivoire, F_FORT, { TextWrapped = true })
        local case = cadre(b, 268, 8, 20, 20, C.fond)
        coin(case, 4)
        creer("UIStroke", case, { Color = C.laiton })
        local marque = texte(case, 0, 0, 20, 20, "", 14, C.ebene, F_TITRE,
            { TextXAlignment = Enum.TextXAlignment.Center })
        local function peindre()
            case.BackgroundColor3 = self.options[cle] and C.laiton or C.fond
            marque.Text = self.options[cle] and "✓" or ""
        end
        peindre()
        self:_brancher(b.MouseButton1Click, function()
            self.options[cle] = not self.options[cle]
            peindre()
            if cle == "showStats" then
                self.fps.Visible, self.ping.Visible = self.options[cle], self.options[cle]
            else
                self:_appliquerSons()
            end
        end)
    end
    option(1, "muteAll", TXT.muteAll)
    option(2, "muteOthers", TXT.muteOthers)
    option(3, "showStats", TXT.showStats)
end

---------------------------------------------------------------- Interface
function ZNRXHB:_brancher(signal, fonction)
    self.connexions[#self.connexions + 1] = signal:Connect(fonction)
end

local function estPointeur(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function estMouvement(input)
    return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

function ZNRXHB:_deplacable(cible, poignee)
    local depart, origine
    self:_brancher(poignee.InputBegan, function(input)
        if estPointeur(input) then
            depart, origine = input.Position, cible.Position
        end
    end)
    self:_brancher(UserInput.InputChanged, function(input)
        if depart and estMouvement(input) then
            local d = input.Position - depart
            cible.Position = UDim2.new(origine.X.Scale, origine.X.Offset + d.X, origine.Y.Scale, origine.Y.Offset + d.Y)
        end
    end)
    self:_brancher(UserInput.InputEnded, function(input)
        if estPointeur(input) then
            depart = nil
        end
    end)
end

function ZNRXHB:_construire()
    local parent
    if type(gethui) == "function" then
        local ok, r = pcall(gethui)
        if ok then parent = r end
    end
    if not parent then
        local ok, r = pcall(function() return game:GetService("CoreGui") end)
        if ok then parent = r end
    end
    parent = parent or Players.LocalPlayer:WaitForChild("PlayerGui")

    self.ecran = creer("ScreenGui", parent, {
        Name = "ZNRXHB_UI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 9999,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    local fen = cadre(self.ecran, 0, 0, 960, 560, C.fond, {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ClipsDescendants = true,
    })
    coin(fen, 10)
    creer("UIStroke", fen, { Color = C.trait, Thickness = 1 })
    self.fenetre = fen

    local echelle = creer("UIScale", fen)
    local camera = workspace.CurrentCamera
    local function ajuster()
        local v = camera.ViewportSize
        echelle.Scale = math.clamp(math.min(v.X / 1000, v.Y / 600), 0.4, 1)
    end
    if camera then
        ajuster()
        self:_brancher(camera:GetPropertyChangedSignal("ViewportSize"), ajuster)
    end

    -- Barre du haut
    local haut = cadre(fen, 0, 0, 960, 48)
    haut.Active = true
    icone(haut, 14, 10, 28)
    texte(haut, 52, 0, 90, 48, "ZNRXHB", 16, C.ivoire, F_TITRE)
    texte(haut, 140, 1, 40, 48, ZNRXHB.Version, 11, C.gris)
    self.boutonsMode = {
        auto = bouton(haut, 196, 10, 124, 28, TXT.listen, 12, C.survol, function() self:ModeSetzen("auto") end),
        learn = bouton(haut, 324, 10, 124, 28, TXT.learn, 12, C.survol, function() self:ModeSetzen("learn") end),
    }
    self:_modeAffiche()
    -- apprentissage réservé aux appareils avec clavier ; sinon, lecture automatique seule
    local function verifierClavier()
        local clavierPresent = UserInput.KeyboardEnabled == true
        for _, b in pairs(self.boutonsMode) do
            b.Visible = clavierPresent
        end
        if not clavierPresent and self.mode == "learn" then
            self:ModeSetzen("auto")
        end
    end
    verifierClavier()
    self:_brancher(UserInput:GetPropertyChangedSignal("KeyboardEnabled"), verifierClavier)
    local droite = { TextXAlignment = Enum.TextXAlignment.Right }
    local fps = texte(haut, 650, 0, 90, 48, "- FPS", 12, C.gris, F_FORT, droite)
    local ping = texte(haut, 752, 0, 84, 48, "- ms", 12, C.gris, F_FORT, droite)
    bouton(haut, 870, 9, 30, 30, "−", 18, nil, function() self:Minimieren() end)
    bouton(haut, 912, 9, 30, 30, "×", 20, nil, function() self:Zerstoeren() end)
    self.fps, self.ping = fps, ping
    bouton(haut, 456, 10, 140, 28, TXT.settings, 12, C.survol, function()
        self.parametres.Visible = not self.parametres.Visible
    end)
    cadre(fen, 0, 48, 960, 1, C.trait)
    self:_deplacable(fen, haut)

    local images, depuis = 0, os.clock()
    self:_brancher(RunService.RenderStepped, function()
        images = images + 1
        local ecoule = os.clock() - depuis
        if ecoule < 0.5 then
            return
        end
        local i = math.floor(images / ecoule + 0.5)
        fps.Text = i .. " FPS"
        fps.TextColor3 = i < 30 and C.rouge or C.gris
        local ok, ms = pcall(function()
            return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if not ok then
            ok, ms = pcall(function() return Players.LocalPlayer:GetNetworkPing() * 1000 end)
        end
        if ok and ms then
            ping.Text = math.floor(ms + 0.5) .. " ms"
            ping.TextColor3 = ms > 180 and C.rouge or C.gris
        end
        images, depuis = 0, os.clock()
    end)

    -- Colonne de gauche
    local cote = cadre(fen, 0, 49, 180, 439, C.panneau)
    local menu = creer("ScrollingFrame", cote, {
        Position = UDim2.new(0, 8, 0, 8), Size = UDim2.new(1, -12, 1, -16), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = C.trait,
    })
    local y = 0
    local function entree(cle, nom, clic)
        local b = bouton(menu, 0, y, 162, 28, "", 1, C.survol, clic)
        b.BackgroundTransparency = 1
        self.nav[cle] = {
            fond = b,
            nom = texte(b, 9, 0, 112, 28, nom, 12, C.ivoire, F_FORT),
            n = texte(b, 118, 0, 36, 28, "", 11, C.gris, F_TEXTE, { TextXAlignment = Enum.TextXAlignment.Right }),
        }
        y = y + 30
    end
    entree("all", TXT.all, function() self:AnsichtSetzen("all") end)
    entree("fav", TXT.fav, function() self:AnsichtSetzen("fav") end)
    entree("playlist", TXT.playlist, function() self:AnsichtSetzen("playlist") end)
    entree("random", TXT.shuffle, function() self:ZufallAbspielen() end)
    entree("loop", TXT.loop, function() self:ZufallSchleifeUmschalten() end)
    y = y + 8
    texte(menu, 9, y, 150, 22, TXT.categories, 11, C.gris)
    y = y + 24
    for _, c in ipairs(self.categories) do
        entree("cat:" .. c.cle, c.nom, function() self:AnsichtSetzen("cat", c.cle) end)
        self.nav["cat:" .. c.cle].n.Text = tostring(c.n)
    end
    menu.CanvasSize = UDim2.new(0, 0, 0, y)

    -- Recherche et liste
    local champ = creer("TextBox", fen, {
        Position = UDim2.new(0, 192, 0, 58), Size = UDim2.new(0, 486, 0, 32), BackgroundColor3 = C.panneau,
        BorderSizePixel = 0, Text = "", PlaceholderText = TXT.search, PlaceholderColor3 = C.gris,
        TextColor3 = C.ivoire, TextSize = 13, Font = F_TEXTE, ClearTextOnFocus = false,
    })
    coin(champ)
    local numRecherche = 0
    self:_brancher(champ:GetPropertyChangedSignal("Text"), function()
        numRecherche = numRecherche + 1
        local num = numRecherche
        task.delay(0.15, function()
            if not self.mort and num == numRecherche then
                self.filtre = champ.Text
                self:ListeZeichnen()
            end
        end)
    end)
    self.titreVue = texte(fen, 206, 96, 200, 28, "", 15, C.ivoire, F_TITRE)
    self.compteur = texte(fen, 528, 96, 150, 28, "", 11, C.gris, F_TEXTE, droite)
    self.outils = cadre(fen, 422, 97, 256, 26)
    bouton(self.outils, 0, 0, 100, 26, TXT.playlistPlay, 11, C.survol, function() self:ListeAbspielen(false) end)
    bouton(self.outils, 106, 0, 80, 26, TXT.shuffle, 11, C.survol, function() self:ListeAbspielen(true) end)
    bouton(self.outils, 192, 0, 64, 26, TXT.clear, 11, C.survol, function()
        self.playlist, self.file = {}, nil
        self:Hinweis(TXT.listCleared)
        self:ListeZeichnen()
        self:_navigation()
    end)
    self.zone = creer("ScrollingFrame", fen, {
        Position = UDim2.new(0, 192, 0, 128), Size = UDim2.new(0, 494, 0, 356), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = C.trait,
    })
    self:_brancher(self.zone:GetPropertyChangedSignal("CanvasPosition"), function()
        if self.zone.CanvasPosition.Y + 356 >= #self.lignes * H_LIGNE - 150 then
            self:_charger()
        end
    end)

    -- Lecteur, sur le côté droit
    local lecteur = cadre(fen, 690, 49, 270, 439, C.panneau)
    local centre = { TextXAlignment = Enum.TextXAlignment.Center }
    local function rond(parent, x, y, d, couleur)
        local r = cadre(parent, x, y, d, d, couleur)
        coin(r, d)
        return r
    end
    local disque = rond(lecteur, 55, 16, 160, C.ebene)
    for _, d in ipairs({ 140, 118, 96 }) do
        local sillon = rond(disque, (160 - d) / 2, (160 - d) / 2, d, C.ebene)
        sillon.BackgroundTransparency = 1
        creer("UIStroke", sillon, { Color = C.trait, Transparency = 0.3 })
    end
    local etiquette = rond(disque, 48, 48, 64, C.laiton)
    self.lettreDisque = texte(etiquette, 0, 0, 64, 64, "♪", 28, C.ebene, F_TITRE,
        { TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center })
    cadre(disque, 79, 6, 2, 38, C.gris) -- reflet, pour voir le disque tourner
    self:_brancher(RunService.RenderStepped, function(dt)
        if self.enLecture and not self.enPause then
            disque.Rotation = (disque.Rotation + (dt or 0.016) * 90) % 360
        end
    end)

    self.nomLecture = texte(lecteur, 16, 188, 238, 40, "", 15, C.ivoire, F_TITRE,
        { TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true })
    self.etatLecture = texte(lecteur, 16, 230, 238, 18, "", 11, C.gris, F_TEXTE, centre)

    local prise = bouton(lecteur, 20, 256, 230, 24, "", 1, C.fond)
    prise.BackgroundTransparency = 1
    local rail = cadre(prise, 0, 10, 230, 4, C.trait)
    self.remplissage = cadre(rail, 0, 0, 0, 4, C.laiton)
    self.tempsA = texte(lecteur, 20, 280, 60, 16, "0:00", 11, C.gris)
    self.tempsB = texte(lecteur, 190, 280, 60, 16, "0:00", 11, C.gris, F_TEXTE,
        { TextXAlignment = Enum.TextXAlignment.Right })
    local glisse, fraction = false, 0
    local function viser(x)
        fraction = (x - prise.AbsolutePosition.X) / math.max(prise.AbsoluteSize.X, 1)
    end
    self:_brancher(prise.InputBegan, function(input)
        if estPointeur(input) then
            glisse = true
            viser(input.Position.X)
        end
    end)
    self:_brancher(UserInput.InputChanged, function(input)
        if glisse and estMouvement(input) then
            viser(input.Position.X)
        end
    end)
    self:_brancher(UserInput.InputEnded, function(input)
        if glisse and estPointeur(input) then
            glisse = false
            self:_allerA(fraction)
        end
    end)

    self.boutonPause = bouton(lecteur, 62, 318, 40, 40, "II", 13, C.survol, function() self:PauseUmschalten() end)
    self.boutonJouer = bouton(lecteur, 109, 312, 52, 52, "▶", 19, C.laiton, function()
        if self.enLecture or self.charge then
            self:Stopp()
        elseif self.courant then
            self:Abspielen(self.courant)
        else
            self:ZufallAbspielen()
        end
    end)
    self.boutonJouer.TextColor3 = C.ebene
    coin(self.boutonJouer, 26)
    bouton(lecteur, 168, 318, 40, 40, "»", 20, C.survol, function() self:ZufallAbspielen() end)

    bouton(lecteur, 70, 388, 30, 30, "−", 16, C.survol, function()
        self:TempoSetzen(self.courant and self:_tempoDe(self.courant) - 5)
    end)
    self.champTempo = creer("TextBox", lecteur, {
        Position = UDim2.new(0, 106, 0, 388), Size = UDim2.new(0, 56, 0, 30), BackgroundTransparency = 1,
        Text = "-", TextColor3 = C.ivoire, TextSize = 17, Font = F_TITRE, ClearTextOnFocus = false,
    })
    self:_brancher(self.champTempo.FocusLost, function()
        self:TempoSetzen(self.champTempo.Text)
    end)
    bouton(lecteur, 168, 388, 30, 30, "+", 16, C.survol, function()
        self:TempoSetzen(self.courant and self:_tempoDe(self.courant) + 5)
    end)
    texte(lecteur, 206, 388, 40, 30, "BPM", 10, C.gris)

    -- Clavier : les touches jouées s'allument
    local clavier = cadre(fen, 0, 488, 960, 72, C.ebene)
    local largeur = 928 / #BLANCHES
    self.piano = {}
    for i = 1, #BLANCHES do
        local t = cadre(clavier, 16 + (i - 1) * largeur, 6, largeur - 2, 60, C.ivoire)
        coin(t, 3)
        local car = BLANCHES:sub(i, i)
        self.piano[car] = { cadre = t, couleur = C.ivoire, nom = self:_nomSurTouche(t, 2, C.ebene) }
    end
    local rang, noire = 0, 1
    for i = 1, #BLANCHES - 1 do
        rang = (i - 1) % 7 + 1
        if rang ~= 3 and rang ~= 7 then
            local t = cadre(clavier, 16 + i * largeur - 8, 6, 14, 37, C.ebene, { ZIndex = 2 })
            coin(t, 3)
            local car = NOIRES:sub(noire, noire)
            self.piano[car] = { cadre = t, couleur = C.ebene, nom = self:_nomSurTouche(t, 3, C.ivoire) }
            noire = noire + 1
        end
    end

    self:_panneauExercice()
    self:_panneauParametres()

    -- Message temporaire
    self.avis = cadre(fen, 390, 444, 288, 34, C.survol, { Visible = false, ZIndex = 5 })
    coin(self.avis)
    self.avisTrait = cadre(self.avis, 8, 9, 3, 16, C.laiton)
    self.avisTexte = texte(self.avis, 20, 0, 260, 34, "", 12, C.ivoire, F_FORT)

    -- Bouton pour rouvrir
    self.mini = bouton(self.ecran, 12, 0, 56, 56, "", 1, C.panneau, function()
        if not self.miniDeplace then
            self:Anzeigen()
        end
    end)
    self.mini.Position = UDim2.new(0, 12, 0.5, -28)
    self.mini.Visible = false
    creer("UIStroke", self.mini, { Color = C.trait, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
    icone(self.mini, 0, 0, 56)
    local origine
    self:_brancher(self.mini.InputBegan, function(input)
        if estPointeur(input) then
            origine, self.miniDeplace = input.Position, false
        end
    end)
    self:_brancher(UserInput.InputChanged, function(input)
        if origine and estMouvement(input) and (input.Position - origine).Magnitude > 8 then
            self.miniDeplace = true
        end
    end)
    self:_brancher(UserInput.InputEnded, function(input)
        if estPointeur(input) then
            origine = nil
        end
    end)
    self:_deplacable(self.mini, self.mini)
end

function ZNRXHB:_nomSurTouche(t, z, couleurTexte)
    return texte(t, 0, 0, 1, 1, "", 9, couleurTexte, F_TITRE, {
        Size = UDim2.new(1, 0, 1, -3), TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Bottom, TextTruncate = Enum.TextTruncate.None, ZIndex = z,
    })
end

function ZNRXHB:_panneauExercice()
    local centre = { TextXAlignment = Enum.TextXAlignment.Center }
    local p = cadre(self.fenetre, 180, 49, 510, 439, C.fond, { Visible = false, Active = true, ZIndex = 4 })
    self.panneau = p
    self.titreExercice = texte(p, 20, 14, 250, 24, "", 16, C.ivoire, F_TITRE)
    self.scoreBien = texte(p, 270, 14, 100, 24, "", 13, C.vert, F_FORT, { TextXAlignment = Enum.TextXAlignment.Right })
    self.scoreErreur = texte(p, 380, 14, 110, 24, "", 13, C.rouge, F_FORT, { TextXAlignment = Enum.TextXAlignment.Right })
    self.consigne = texte(p, 20, 80, 470, 24, "", 15, C.gris, F_FORT, centre)
    self.cases = cadre(p, 20, 120, 470, 74)
    self.retour = texte(p, 20, 210, 470, 30, "", 20, C.vert, F_TITRE, centre)
    self.ensuite = texte(p, 20, 250, 470, 48, "", 13, C.gris, F_TEXTE, { TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true })
    bouton(p, 120, 320, 130, 32, TXT.skip, 12, C.survol, function()
        if self.groupes and self.groupes[self.iGroupe] then
            self:_allerGroupe(self.iGroupe + 1)
        end
    end)
    bouton(p, 260, 320, 130, 32, TXT.restart, 12, C.survol, function()
        if self.groupes then
            self.bien, self.erreurs, self.retour.Text = 0, 0, ""
            self:_allerGroupe(1)
        end
    end)

    self:_brancher(UserInput.InputBegan, function(input)
        if input.UserInputType ~= Enum.UserInputType.Keyboard or UserInput:GetFocusedTextBox() then
            return
        end
        local cars = INVERSE[input.KeyCode]
        if cars then
            local maj = UserInput:IsKeyDown(TK.LeftShift) or UserInput:IsKeyDown(TK.RightShift)
            self:_appui(cars[maj and true or false])
        end
    end)
end

---------------------------------------------------------------- API
function ZNRXHB:Neu(reglages)
    reglages = reglages or {}
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if env.ZNRXHB_App then
        pcall(function() env.ZNRXHB_App:Zerstoeren() end)
    end

    local app = setmetatable({
        base = tostring(reglages.BasisUrl or ""),
        fichierFav = reglages.FavoritenDatei or "ZNRXHB_fav.txt",
        favoris = {}, playlist = {}, tempos = {}, cache = {}, enfoncees = {}, connexions = {},
        nav = {}, lignes = {}, resultats = {}, sonsSuivis = {}, groupesSon = {},
        options = { muteAll = false, muteOthers = false, showStats = true },
        vue = "all", mode = "auto", filtre = "", essai = 0, tempo = 120, position = 0,
    }, ZNRXHB)
    if app.base ~= "" and app.base:sub(-1) ~= "/" then
        app.base = app.base .. "/"
    end

    ZNRXHB.Katalog = reglages.Katalog or ZNRXHB.Katalog or chargerCatalogue()
    app.liste, app.parId, app.categories = preparer(ZNRXHB.Katalog)

    for id in string.gmatch(lire(app.fichierFav) or "", "[^\r\n]+") do
        if app.parId[id] then
            app.favoris[id] = true
        end
    end

    app:_construire()
    app:ListeZeichnen()
    app:_navigation()
    app:_etat()
    app:_progression()
    env.ZNRXHB_App = app
    return app
end

function ZNRXHB:Minimieren()
    self.fenetre.Visible, self.mini.Visible = false, true
end

function ZNRXHB:Anzeigen()
    self.fenetre.Visible, self.mini.Visible = true, false
end

function ZNRXHB:Zerstoeren()
    if self.mort then
        return
    end
    self:_interrompre()
    self.options.muteAll, self.options.muteOthers = false, false
    self:_appliquerSons()
    self.mort = true
    for _, c in ipairs(self.connexions) do
        c:Disconnect()
    end
    self.connexions = {}
    self.ecran:Destroy()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if env.ZNRXHB_App == self then
        env.ZNRXHB_App = nil
    end
end

return ZNRXHB