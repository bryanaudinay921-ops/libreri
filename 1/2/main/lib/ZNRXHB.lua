--[[ ZNRXHB A1 ]]

local ZNRXHB = {}
ZNRXHB.Name = "ZNRXHB"
ZNRXHB.Version = "A1"

local Laufdienst = game:GetService("RunService")
local Eingabedienst = game:GetService("UserInputService")
local Tastendienst = game:GetService("VirtualInputManager")
local Tweendienst = game:GetService("TweenService")
local TK = Enum.KeyCode

local SCHRIFT_DICK = Enum.Font.GothamBlack
local SCHRIFT_FETT = Enum.Font.GothamBold
local SCHRIFT_MITTEL = Enum.Font.GothamMedium

local FARBEN = {
    hintergrund = Color3.fromRGB(11, 11, 22),
    flaeche = Color3.fromRGB(16, 16, 32),
    flaeche2 = Color3.fromRGB(23, 23, 44),
    karte = Color3.fromRGB(25, 25, 46),
    karteHell = Color3.fromRGB(34, 34, 64),
    karteWahl = Color3.fromRGB(46, 38, 92),
    schrift = Color3.fromRGB(244, 244, 255),
    gedaempft = Color3.fromRGB(152, 152, 188),
    blass = Color3.fromRGB(98, 98, 132),
    akzent = Color3.fromRGB(124, 92, 255),
    akzent2 = Color3.fromRGB(255, 77, 141),
    tuerkis = Color3.fromRGB(84, 220, 255),
    gold = Color3.fromRGB(255, 204, 102),
    gruen = Color3.fromRGB(84, 224, 156),
    rot = Color3.fromRGB(255, 92, 112),
}

local BILD_FARBEN = {
    { Color3.fromRGB(124, 92, 255), Color3.fromRGB(255, 77, 141) },
    { Color3.fromRGB(84, 220, 255), Color3.fromRGB(124, 92, 255) },
    { Color3.fromRGB(255, 170, 92), Color3.fromRGB(255, 77, 110) },
    { Color3.fromRGB(84, 224, 156), Color3.fromRGB(84, 190, 255) },
    { Color3.fromRGB(255, 204, 102), Color3.fromRGB(255, 120, 90) },
    { Color3.fromRGB(236, 100, 255), Color3.fromRGB(92, 120, 255) },
    { Color3.fromRGB(255, 110, 160), Color3.fromRGB(255, 190, 110) },
    { Color3.fromRGB(96, 160, 255), Color3.fromRGB(70, 230, 200) },
}

local KAT_NAMEN = {
    ["best"] = "Best",
    ["peak"] = "Peak",
    ["epic"] = "Épique",
    ["beautiful"] = "Beau",
    ["video games"] = "Jeux vidéo",
    ["movies/tv"] = "Films / Séries",
    ["anime/jpop"] = "Anime / J-pop",
    ["pop/hiphop"] = "Pop / Hip-hop",
    ["classical"] = "Classique",
    ["electronic"] = "Électro",
    ["sad"] = "Triste",
    ["memes"] = "Mèmes",
    ["rock"] = "Rock",
    ["undertale"] = "Undertale",
    ["deltarune"] = "Deltarune",
    ["minecraft"] = "Minecraft",
    ["nintendo"] = "Nintendo",
    ["geometry dash"] = "Geometry Dash",
    ["phonk/funk"] = "Phonk / Funk",
    ["creepy/weirdcore"] = "Creepy / Weirdcore",
    ["seasonal"] = "Saisonnier",
    ["new"] = "Nouveautés",
    ["omori"] = "Omori",
    ["ddlc"] = "DDLC",
}

local KAT_ORDNUNG = {
    "best", "peak", "epic", "beautiful", "video games", "movies/tv", "memes",
    "classical", "pop/hiphop", "anime/jpop", "sad", "seasonal", "electronic",
    "phonk/funk", "rock", "creepy/weirdcore", "undertale", "deltarune",
    "minecraft", "nintendo", "geometry dash", "omori", "ddlc", "new",
}

local ZUSTAENDE = {
    idle = { textFeld = "PRÊT", farbe = FARBEN.gedaempft },
    laeuft = { textFeld = "EN LECTURE", farbe = FARBEN.gruen },
    pausiert = { textFeld = "EN PAUSE", farbe = FARBEN.gold },
    laedt = { textFeld = "CHARGEMENT…", farbe = FARBEN.tuerkis },
    fehler = { textFeld = "ERREUR", farbe = FARBEN.rot },
}

local LISTE_MENGE = 40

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

local function neu(className, eltern, props)
    local inst = Instance.new(className)
    if props then
        for k, v in pairs(props) do
            inst[k] = v
        end
    end
    if eltern then
        inst.Parent = eltern
    end
    return inst
end

local function eckeHinzu(eltern, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = eltern
    return c
end

local function randHinzu(eltern, farbe, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = farbe or Color3.new(1, 1, 1)
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = eltern
    return s
end

local function verlaufHinzu(eltern, c1, c2, rotation)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, c1),
        ColorSequenceKeypoint.new(1, c2),
    })
    g.Rotation = rotation or 0
    g.Parent = eltern
    return g
end

local function textFeld(eltern, props)
    local base = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = SCHRIFT_MITTEL,
        TextColor3 = FARBEN.schrift,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        RichText = false,
        Text = "",
    }
    if props then
        for k, v in pairs(props) do
            base[k] = v
        end
    end
    return neu("TextLabel", eltern, base)
end

local function holen(url)
    local ok, res = pcall(function()
        return game:HttpGet(url, true)
    end)
    if ok and type(res) == "string" then
        return res
    end
    ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and type(res) == "string" then
        return res
    end
    return nil
end

local function dateiLesen(path)
    if type(readfile) ~= "function" then
        return nil
    end
    local ok, daten = pcall(readfile, path)
    if ok and type(daten) == "string" then
        return daten
    end
    return nil
end

local function dateiSchreiben(path, content)
    if type(writefile) ~= "function" then
        return false
    end
    local ok = pcall(writefile, path, content)
    return ok and true or false
end

local function zeitFormat(sekunden)
    if type(sekunden) ~= "number" or sekunden < 0 then
        sekunden = 0
    end
    local total = math.floor(sekunden + 0.5)
    return string.format("%d:%02d", math.floor(total / 60), total % 60)
end

local function anfangsZeichen(name)
    local ch = string.match(name, "[%w]") or string.sub(name, 1, 1)
    return string.upper(ch)
end

local function bildFarben(name)
    local h = 7
    for i = 1, #name do
        h = (h * 31 + string.byte(name, i)) % 1000003
    end
    return BILD_FARBEN[(h % #BILD_FARBEN) + 1]
end

local function kartenUnter(lied)
    local teile = {}
    for i = 1, math.min(2, #lied.kategorien) do
        local key = lied.kategorien[i]
        teile[#teile + 1] = KAT_NAMEN[key] or key
    end
    teile[#teile + 1] = "BPM " .. tostring(lied.tempo)
    return table.concat(teile, "  ·  ")
end

local katalogCache = nil

local function katalogHolen()
    if katalogCache then
        return katalogCache
    end
    local liste, nachId = {}, {}
    local zaehler = {}
    for _, roh in ipairs(KATALOG) do
        local lied = {
            id = roh.f,
            name = roh.n,
            tempo = roh.b or 120,
            datei = roh.f,
            aliases = roh.a or {},
            kategorien = roh.c or {},
        }
        local katSatz = {}
        local heu = { lied.name }
        for _, a in ipairs(lied.aliases) do
            heu[#heu + 1] = a
        end
        for _, c in ipairs(lied.kategorien) do
            katSatz[c] = true
            heu[#heu + 1] = c
            zaehler[c] = (zaehler[c] or 0) + 1
        end
        lied.katSatz = katSatz
        lied.suche = table.concat(heu, " "):lower()
        liste[#liste + 1] = lied
        nachId[lied.id] = lied
    end
    table.sort(liste, function(a, b)
        return a.name:lower() < b.name:lower()
    end)
    local kategorien = {}
    for key, anzahl in pairs(zaehler) do
        kategorien[#kategorien + 1] = {
            key = key,
            name = KAT_NAMEN[key] or key,
            anzahl = anzahl,
        }
    end
    table.sort(kategorien, function(a, b)
        local oa = table.find(KAT_ORDNUNG, a.key) or 999
        local ob = table.find(KAT_ORDNUNG, b.key) or 999
        if oa ~= ob then
            return oa < ob
        end
        if a.anzahl ~= b.anzahl then
            return a.anzahl > b.anzahl
        end
        return a.key < b.key
    end)
    katalogCache = { lieder = liste, nachId = nachId, kategorien = kategorien }
    return katalogCache
end

ZNRXHB.Katalog = KATALOG

local TASTEN = {
    ["1"] = { TK.One, false }, ["!"] = { TK.One, true },
    ["2"] = { TK.Two, false }, ["@"] = { TK.Two, true },
    ["3"] = { TK.Three, false }, ["#"] = { TK.Three, true },
    ["4"] = { TK.Four, false }, ["$"] = { TK.Four, true },
    ["5"] = { TK.Five, false }, ["%"] = { TK.Five, true },
    ["6"] = { TK.Six, false }, ["^"] = { TK.Six, true },
    ["7"] = { TK.Seven, false }, ["&"] = { TK.Seven, true },
    ["8"] = { TK.Eight, false }, ["*"] = { TK.Eight, true },
    ["9"] = { TK.Nine, false }, ["("] = { TK.Nine, true },
    ["0"] = { TK.Zero, false }, [")"] = { TK.Zero, true },
    ["-"] = { TK.Minus, false }, ["_"] = { TK.Minus, true },
    ["="] = { TK.Equals, false }, ["+"] = { TK.Equals, true },
    ["`"] = { TK.Backquote, false }, ["~"] = { TK.Backquote, true },
    ["["] = { TK.LeftBracket, false }, ["{"] = { TK.LeftBracket, true },
    ["]"] = { TK.RightBracket, false }, ["}"] = { TK.RightBracket, true },
    ["\\"] = { TK.BackSlash, false }, ["|"] = { TK.BackSlash, true },
    [";"] = { TK.Semicolon, false }, [":"] = { TK.Semicolon, true },
    ["'"] = { TK.Quote, false }, ['"'] = { TK.Quote, true },
    [","] = { TK.Comma, false }, ["<"] = { TK.Comma, true },
    ["."] = { TK.Period, false }, [">"] = { TK.Period, true },
    ["/"] = { TK.Slash, false }, ["?"] = { TK.Slash, true },
}

local BUCHSTABEN = {
    q = TK.Q, w = TK.W, e = TK.E, r = TK.R, t = TK.T, y = TK.Y, u = TK.U, i = TK.I, o = TK.O, p = TK.P,
    a = TK.A, s = TK.S, d = TK.D, f = TK.F, g = TK.G, h = TK.H, j = TK.J, k = TK.K, l = TK.L,
    z = TK.Z, x = TK.X, c = TK.C, v = TK.V, b = TK.B, n = TK.N, m = TK.M,
}
for lower, code in pairs(BUCHSTABEN) do
    TASTEN[lower] = { code, false }
    TASTEN[string.upper(lower)] = { code, true }
end

local function tastenZerlegen(tasten)
    local zeichenListe = {}
    local i = 1
    local n = #tasten
    while i <= n do
        local five = string.sub(tasten, i, i + 4)
        local klein = five:lower()
        if klein == "ctrl+" then
            local ch = string.sub(tasten, i + 5, i + 5)
            if ch ~= "" then
                zeichenListe[#zeichenListe + 1] = { key = ch, ctrl = true }
                i = i + 6
            else
                i = i + 5
            end
        elseif klein == "caps+" then
            local ch = string.sub(tasten, i + 5, i + 5)
            if ch ~= "" then
                zeichenListe[#zeichenListe + 1] = { key = ch, ctrl = false }
                i = i + 6
            else
                i = i + 5
            end
        else
            zeichenListe[#zeichenListe + 1] = { key = string.sub(tasten, i, i), ctrl = false }
            i = i + 1
        end
    end
    return zeichenListe
end

local function tasteSenden(gedrueckte, keyCode)
    Tastendienst:SendKeyEvent(gedrueckte, keyCode, false, game)
end

local function tasteHalten(app, keyCode)
    local anzahl = app.gedrueckt[keyCode] or 0
    if anzahl == 0 then
        pcall(tasteSenden, true, keyCode)
    end
    app.gedrueckt[keyCode] = anzahl + 1
end

local function tasteFrei(app, keyCode)
    local anzahl = app.gedrueckt[keyCode] or 0
    if anzahl <= 1 then
        if anzahl == 1 then
            pcall(tasteSenden, false, keyCode)
        end
        app.gedrueckt[keyCode] = nil
    else
        app.gedrueckt[keyCode] = anzahl - 1
    end
end

local function zeichenDruck(app, zeichen)
    local def = TASTEN[zeichen.key]
    if not def then
        return false
    end
    if zeichen.ctrl then
        tasteHalten(app, TK.LeftControl)
    end
    if def[2] then
        tasteHalten(app, TK.LeftShift)
    end
    tasteHalten(app, def[1])
    return true
end

local function zeichenFrei(app, zeichen)
    local def = TASTEN[zeichen.key]
    if not def then
        return
    end
    tasteFrei(app, def[1])
    if def[2] then
        tasteFrei(app, TK.LeftShift)
    end
    if zeichen.ctrl then
        tasteFrei(app, TK.LeftControl)
    end
end

local function argumenteTeilen(innen)
    local argumente = {}
    local i = 1
    local n = #innen
    while i <= n do
        local c = string.sub(innen, i, i)
        if c == "," or c:match("%s") then
            i = i + 1
        elseif c == '"' or c == "'" then
            local j = i + 1
            local puffer = {}
            while j <= n do
                local ch = string.sub(innen, j, j)
                if ch == "\\" and j < n then
                    puffer[#puffer + 1] = string.sub(innen, j + 1, j + 1)
                    j = j + 2
                elseif ch == c then
                    break
                else
                    puffer[#puffer + 1] = ch
                    j = j + 1
                end
            end
            argumente[#argumente + 1] = { str = table.concat(puffer), isStr = true }
            i = j + 1
        else
            local j = i
            while j <= n and string.sub(innen, j, j) ~= "," do
                j = j + 1
            end
            local roh = string.sub(innen, i, j - 1)
            argumente[#argumente + 1] = { str = (roh:match("^%s*(.-)%s*$") or roh), isStr = false }
            i = j
        end
    end
    return argumente
end

local function aufrufeHolen(zeile)
    local aufrufe = {}
    local position = 1
    local n = #zeile
    while position <= n do
        local s, offenPos, name = zeile:find("([%a_][%w_]*)%s*%(", position)
        if not s then
            break
        end
        local tiefe = 0
        local i = offenPos
        local zitat = nil
        local schlussPos = nil
        while i <= n do
            local ch = string.sub(zeile, i, i)
            if zitat then
                if ch == "\\" then
                    i = i + 1
                elseif ch == zitat then
                    zitat = nil
                end
            else
                if ch == '"' or ch == "'" then
                    zitat = ch
                elseif ch == "(" then
                    tiefe = tiefe + 1
                elseif ch == ")" then
                    tiefe = tiefe - 1
                    if tiefe == 0 then
                        schlussPos = i
                        break
                    end
                end
            end
            i = i + 1
        end
        if not schlussPos then
            break
        end
        aufrufe[#aufrufe + 1] = { name = name, innen = string.sub(zeile, offenPos + 1, schlussPos - 1) }
        position = schlussPos + 1
    end
    return aufrufe
end

local function partiturLesen(schrift)
    if type(schrift) ~= "string" then
        return nil
    end
    schrift = schrift:gsub("%-%-%[%[.-%]%]", "")
    local schritte = {}
    local schlaege = 0
    local tastenAnzahl = 0
    local dateiTempo = nil
    for zeile in (schrift .. "\n"):gmatch("([^\n]*)\n") do
        zeile = zeile:gsub("\r$", "")
        local sauber = zeile:gsub("%-%-.*$", "")
        local tempoZuweisung = sauber:match("^%s*local%s+bpm%s*=%s*([%d%.]+)") or sauber:match("^%s*bpm%s*=%s*([%d%.]+)")
        if tempoZuweisung and not dateiTempo then
            dateiTempo = tonumber(tempoZuweisung)
        end
        for _, aufruf in ipairs(aufrufeHolen(sauber)) do
            local fname = aufruf.name
            if fname == "keypress" then
                local argumente = argumenteTeilen(aufruf.innen)
                local tasten = argumente[1] and argumente[1].str or ""
                if tasten ~= "" then
                    local b = nil
                    if argumente[2] and not argumente[2].isStr then
                        local zahl = tonumber(argumente[2].str)
                        if zahl and zahl > 0 then
                            b = zahl
                        end
                    end
                    schritte[#schritte + 1] = { t = "k", tasten = tasten, schlaege = b, s = schlaege }
                    tastenAnzahl = tastenAnzahl + 1
                end
            elseif fname == "rest" then
                local argumente = argumenteTeilen(aufruf.innen)
                local zahl = argumente[1] and tonumber(argumente[1].str) or nil
                if zahl and zahl > 0 then
                    schritte[#schritte + 1] = { t = "r", schlaege = zahl, s = schlaege }
                    schlaege = schlaege + zahl
                end
            elseif fname == "pedalDown" then
                schritte[#schritte + 1] = { t = "pd", s = schlaege }
            elseif fname == "pedalUp" then
                schritte[#schritte + 1] = { t = "pu", s = schlaege }
            elseif fname == "finishedSong" then
                schritte[#schritte + 1] = { t = "end", s = schlaege }
            end
        end
    end
    if tastenAnzahl == 0 then
        return nil
    end
    return { schritte = schritte, gesamtSchlaege = schlaege, tempo = dateiTempo, tastenAnzahl = tastenAnzahl }
end

ZNRXHB.PartiturLesen = partiturLesen

local function ziehBarMachen(app, gui, handle)
    local dragging = false
    local dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = gui.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    local verbindung = Eingabedienst.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local versatz = input.Position - dragStart
            gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + versatz.X, startPos.Y.Scale, startPos.Y.Offset + versatz.Y)
        end
    end)
    app.verbindungen[#app.verbindungen + 1] = verbindung
end

local function kopfBauen(app)
    local ui = app.ui
    local kopf = neu("Frame", ui.fenster, {
        Name = "Header",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, 60),
        ZIndex = 2,
    })
    ui.kopf = kopf

    local zeichen = neu("Frame", kopf, {
        Position = UDim2.new(0, 16, 0, 13),
        Size = UDim2.new(0, 34, 0, 34),
        BackgroundColor3 = FARBEN.akzent,
        BorderSizePixel = 0,
        ZIndex = 3,
    })
    eckeHinzu(zeichen, 10)
    verlaufHinzu(zeichen, FARBEN.akzent, FARBEN.akzent2, 45)
    textFeld(zeichen, {
        Text = "Z",
        Font = SCHRIFT_DICK,
        TextSize = 20,
        TextColor3 = Color3.new(1, 1, 1),
        Size = UDim2.new(1, 0, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 4,
    })

    textFeld(kopf, {
        Text = "ZNRXHB",
        Font = SCHRIFT_DICK,
        TextSize = 19,
        Position = UDim2.new(0, 58, 0, 18),
        Size = UDim2.new(0, 120, 0, 24),
        ZIndex = 3,
    })

    local plakette = neu("Frame", kopf, {
        Position = UDim2.new(0, 150, 0, 19),
        Size = UDim2.new(0, 40, 0, 22),
        BackgroundColor3 = FARBEN.gold,
        BackgroundTransparency = 0.86,
        BorderSizePixel = 0,
        ZIndex = 3,
    })
    eckeHinzu(plakette, 11)
    randHinzu(plakette, FARBEN.gold, 1, 0.35)
    textFeld(plakette, {
        Text = ZNRXHB.Version,
        Font = SCHRIFT_DICK,
        TextSize = 11,
        TextColor3 = FARBEN.gold,
        Size = UDim2.new(1, 0, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 4,
    })

    local function fensterKnopf(xOffset, glyph, hoverColor, onClick)
        local b = neu("TextButton", kopf, {
            Position = UDim2.new(1, xOffset, 0, 15),
            Size = UDim2.new(0, 30, 0, 30),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = glyph,
            Font = SCHRIFT_DICK,
            TextSize = 17,
            TextColor3 = FARBEN.gedaempft,
            AutoButtonColor = false,
            ZIndex = 3,
        })
        eckeHinzu(b, 9)
        b.MouseEnter:Connect(function()
            b.BackgroundTransparency = 0.92
            b.TextColor3 = hoverColor
        end)
        b.MouseLeave:Connect(function()
            b.BackgroundTransparency = 1
            b.TextColor3 = FARBEN.gedaempft
        end)
        b.MouseButton1Click:Connect(onClick)
        return b
    end
    fensterKnopf(-82, "−", FARBEN.schrift, function()
        app:Minimieren()
    end)
    fensterKnopf(-46, "×", FARBEN.rot, function()
        app:Zerstoeren()
    end)

    neu("Frame", kopf, {
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 1, -1),
        Size = UDim2.new(1, 0, 0, 1),
        ZIndex = 3,
    })

    ziehBarMachen(app, ui.fenster, kopf)
end

local function seiteBauen(app)
    local ui = app.ui
    local seite = neu("Frame", ui.fenster, {
        Name = "Sidebar",
        BackgroundColor3 = FARBEN.flaeche,
        BackgroundTransparency = 0.12,
        Position = UDim2.new(0, 0, 0, 60),
        Size = UDim2.new(0, 190, 0, 500),
        BorderSizePixel = 0,
        ZIndex = 2,
    })
    neu("Frame", seite, {
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.93,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -1, 0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        ZIndex = 2,
    })
    textFeld(seite, {
        Text = "BIBLIOTHÈQUE",
        Font = SCHRIFT_DICK,
        TextSize = 10,
        TextColor3 = FARBEN.blass,
        Position = UDim2.new(0, 18, 0, 14),
        Size = UDim2.new(0, 150, 0, 14),
        ZIndex = 3,
    })

    local navListe = {
        { key = "alle", symbol = "♪", textFeld = "Toutes" },
        { key = "favoriten", symbol = "♥", textFeld = "Favoris" },
        { key = "liste", symbol = "≡", textFeld = "Playlist" },
        { key = "zufall", symbol = "▶", textFeld = "Aléatoire" },
        { key = "schleife", symbol = "∞", textFeld = "Boucle aléatoire" },
    }
    for i, def in ipairs(navListe) do
        local item = neu("TextButton", seite, {
            Name = "Nav_" .. def.key,
            Position = UDim2.new(0, 10, 0, 34 + (i - 1) * 38),
            Size = UDim2.new(0, 170, 0, 34),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 3,
        })
        eckeHinzu(item, 10)
        local verlauf = verlaufHinzu(item, FARBEN.akzent, FARBEN.akzent2, 0)
        verlauf.Enabled = false
        local symbol = textFeld(item, {
            Text = def.symbol,
            Font = SCHRIFT_DICK,
            TextSize = 14,
            TextColor3 = FARBEN.akzent,
            Position = UDim2.new(0, 10, 0, 0),
            Size = UDim2.new(0, 20, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 4,
        })
        local schrift = textFeld(item, {
            Text = def.textFeld,
            Font = SCHRIFT_FETT,
            TextSize = 11.5,
            TextColor3 = FARBEN.gedaempft,
            Position = UDim2.new(0, 34, 0, 0),
            Size = UDim2.new(0, 98, 1, 0),
            ZIndex = 4,
        })
        local anzahl = textFeld(item, {
            Text = "",
            Font = SCHRIFT_FETT,
            TextSize = 10.5,
            TextColor3 = FARBEN.blass,
            Position = UDim2.new(1, -38, 0, 0),
            Size = UDim2.new(0, 32, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Right,
            ZIndex = 4,
        })
        local ref = { rahmen = item, verlauf = verlauf, symbol = symbol, textFeld = schrift, anzahl = anzahl }
        ui.navigation[def.key] = ref

        item.MouseEnter:Connect(function()
            if not ref.gewaehlt and not ref.on then
                item.BackgroundTransparency = 0.94
            end
        end)
        item.MouseLeave:Connect(function()
            if not ref.gewaehlt and not ref.on then
                item.BackgroundTransparency = 1
            end
        end)
        item.MouseButton1Click:Connect(function()
            if def.key == "zufall" then
                app:ZufallAbspielen()
            elseif def.key == "schleife" then
                app:ZufallSchleifeUmschalten()
            else
                app:AnsichtSetzen(def.key)
            end
        end)
    end

    textFeld(seite, {
        Text = "CATÉGORIES",
        Font = SCHRIFT_DICK,
        TextSize = 10,
        TextColor3 = FARBEN.blass,
        Position = UDim2.new(0, 18, 0, 234),
        Size = UDim2.new(0, 150, 0, 14),
        ZIndex = 3,
    })

    local katRahmen = neu("ScrollingFrame", seite, {
        Name = "Categories",
        Position = UDim2.new(0, 10, 0, 254),
        Size = UDim2.new(0, 170, 0, 232),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = FARBEN.akzent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ZIndex = 3,
    })
    neu("UIListLayout", katRahmen, {
        Padding = UDim.new(0, 3),
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical,
    })

    for i, kat in ipairs(app.kategorien) do
        local item = neu("TextButton", katRahmen, {
            Name = "Cat_" .. kat.key,
            Size = UDim2.new(1, 0, 0, 27),
            BackgroundColor3 = FARBEN.akzent,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = i,
            ZIndex = 4,
        })
        eckeHinzu(item, 8)
        local punkt = neu("Frame", item, {
            Position = UDim2.new(0, 10, 0, 11),
            Size = UDim2.new(0, 5, 0, 5),
            BackgroundColor3 = FARBEN.akzent,
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            ZIndex = 5,
        })
        eckeHinzu(punkt, 3)
        local schrift = textFeld(item, {
            Text = kat.name,
            Font = SCHRIFT_MITTEL,
            TextSize = 11.5,
            TextColor3 = FARBEN.gedaempft,
            Position = UDim2.new(0, 23, 0, 0),
            Size = UDim2.new(1, -60, 1, 0),
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        })
        local anzahl = textFeld(item, {
            Text = tostring(kat.anzahl),
            Font = SCHRIFT_FETT,
            TextSize = 10,
            TextColor3 = FARBEN.blass,
            Position = UDim2.new(1, -36, 0, 0),
            Size = UDim2.new(0, 30, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Right,
            ZIndex = 5,
        })
        local ref = { rahmen = item, punkt = punkt, textFeld = schrift, anzahl = anzahl, key = kat.key }
        ui.kategorien[kat.key] = ref

        item.MouseEnter:Connect(function()
            if not ref.gewaehlt then
                item.BackgroundTransparency = 0.94
            end
        end)
        item.MouseLeave:Connect(function()
            if not ref.gewaehlt then
                item.BackgroundTransparency = 1
            end
        end)
        item.MouseButton1Click:Connect(function()
            app:AnsichtSetzen("kategorie", kat.key)
        end)
    end
end

local function listeBauen(app)
    local ui = app.ui
    local bereich = neu("Frame", ui.fenster, {
        Name = "ListArea",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 190, 0, 60),
        Size = UDim2.new(0, 510, 0, 500),
        ZIndex = 2,
    })

    local suchRahmen = neu("Frame", bereich, {
        Name = "Search",
        Position = UDim2.new(0, 18, 0, 14),
        Size = UDim2.new(0, 478, 0, 36),
        BackgroundColor3 = FARBEN.flaeche2,
        BorderSizePixel = 0,
        ZIndex = 3,
    })
    eckeHinzu(suchRahmen, 12)
    local suchRand = randHinzu(suchRahmen, Color3.new(1, 1, 1), 1, 0.9)
    textFeld(suchRahmen, {
        Text = "♪",
        Font = SCHRIFT_FETT,
        TextSize = 14,
        TextColor3 = FARBEN.akzent,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(0, 20, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 4,
    })
    local suchFeld = neu("TextBox", suchRahmen, {
        Name = "SearchBox",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 38, 0, 0),
        Size = UDim2.new(1, -76, 1, 0),
        Font = SCHRIFT_MITTEL,
        TextSize = 12.5,
        TextColor3 = FARBEN.schrift,
        PlaceholderText = "Rechercher une musique, un artiste, une katégorie…",
        PlaceholderColor3 = FARBEN.blass,
        Text = "",
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = 4,
    })
    local loeschKnopf = neu("TextButton", suchRahmen, {
        Position = UDim2.new(1, -32, 0, 6),
        Size = UDim2.new(0, 24, 0, 24),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
        BorderSizePixel = 0,
        Text = "×",
        Font = SCHRIFT_DICK,
        TextSize = 14,
        TextColor3 = FARBEN.gedaempft,
        AutoButtonColor = false,
        Visible = false,
        ZIndex = 5,
    })
    eckeHinzu(loeschKnopf, 8)
    ui.suchFeld = suchFeld
    ui.suchLoeschen = loeschKnopf

    suchFeld.Focused:Connect(function()
        suchRand.Color = FARBEN.akzent
        suchRand.Transparency = 0.2
    end)
    suchFeld.FocusLost:Connect(function()
        suchRand.Color = Color3.new(1, 1, 1)
        suchRand.Transparency = 0.9
    end)
    suchFeld:GetPropertyChangedSignal("Text"):Connect(function()
        loeschKnopf.Visible = suchFeld.Text ~= ""
        app.suchText = suchFeld.Text
        app.suchZaehler = (app.suchZaehler or 0) + 1
        local zeichen = app.suchZaehler
        task.delay(0.12, function()
            if app.beendet or zeichen ~= app.suchZaehler then
                return
            end
            app:ListeZeichnen()
        end)
    end)
    loeschKnopf.MouseButton1Click:Connect(function()
        suchFeld.Text = ""
    end)

    ui.listeTitel = textFeld(bereich, {
        Text = "Toutes les musiques",
        Font = SCHRIFT_DICK,
        TextSize = 15,
        Position = UDim2.new(0, 18, 0, 60),
        Size = UDim2.new(0, 300, 0, 22),
        ZIndex = 3,
    })
    ui.listeAnzahl = textFeld(bereich, {
        Text = "",
        Font = SCHRIFT_FETT,
        TextSize = 11,
        TextColor3 = FARBEN.gedaempft,
        Position = UDim2.new(1, -214, 0, 61),
        Size = UDim2.new(0, 196, 0, 20),
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 3,
    })

    local listeRahmen = neu("ScrollingFrame", bereich, {
        Name = "List",
        Position = UDim2.new(0, 0, 0, 90),
        Size = UDim2.new(1, 0, 0, 410),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = FARBEN.blass,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ZIndex = 3,
    })
    neu("UIPadding", listeRahmen, {
        PaddingLeft = UDim.new(0, 18),
        PaddingRight = UDim.new(0, 14),
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 16),
    })
    neu("UIListLayout", listeRahmen, {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
    })
    ui.listeRahmen = listeRahmen
end

local function spielerBauen(app)
    local ui = app.ui
    local flaeche = neu("Frame", ui.fenster, {
        Name = "Player",
        BackgroundColor3 = FARBEN.flaeche,
        BackgroundTransparency = 0.12,
        Position = UDim2.new(0, 700, 0, 60),
        Size = UDim2.new(0, 260, 0, 500),
        BorderSizePixel = 0,
        ZIndex = 2,
    })
    neu("Frame", flaeche, {
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.93,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        ZIndex = 2,
    })

    local bild = neu("Frame", flaeche, {
        Position = UDim2.new(0, 60, 0, 18),
        Size = UDim2.new(0, 140, 0, 140),
        BackgroundColor3 = FARBEN.akzent,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 3,
    })
    eckeHinzu(bild, 26)
    randHinzu(bild, Color3.new(1, 1, 1), 1, 0.86)
    local bildVerlauf = verlaufHinzu(bild, FARBEN.akzent, FARBEN.akzent2, 45)
    local bildZeichen = textFeld(bild, {
        Text = "♪",
        Font = SCHRIFT_DICK,
        TextSize = 54,
        TextColor3 = Color3.new(1, 1, 1),
        Size = UDim2.new(1, 0, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 5,
    })
    local balkenBox = neu("Frame", bild, {
        Position = UDim2.new(0.5, -30, 1, -28),
        Size = UDim2.new(0, 60, 0, 20),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        ZIndex = 6,
    })
    eckeHinzu(balkenBox, 10)
    ui.balken = {}
    for i = 1, 5 do
        local balken = neu("Frame", balkenBox, {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 8 + (i - 1) * 9, 1, -3),
            Size = UDim2.new(0, 4, 0, 4),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            ZIndex = 7,
        })
        eckeHinzu(balken, 2)
        ui.balken[i] = balken
    end
    ui.bild = bild
    ui.bildVerlauf = bildVerlauf
    ui.bildZeichen = bildZeichen

    local zustandBox = neu("Frame", flaeche, {
        Position = UDim2.new(0, 61, 0, 168),
        Size = UDim2.new(0, 138, 0, 22),
        BackgroundColor3 = FARBEN.flaeche2,
        BorderSizePixel = 0,
        ZIndex = 3,
    })
    eckeHinzu(zustandBox, 11)
    local zustandPunkt = neu("Frame", zustandBox, {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 11, 0.5, 0),
        Size = UDim2.new(0, 6, 0, 6),
        BackgroundColor3 = FARBEN.gedaempft,
        BorderSizePixel = 0,
        ZIndex = 4,
    })
    eckeHinzu(zustandPunkt, 3)
    local zustandText = textFeld(zustandBox, {
        Text = "PRÊT",
        Font = SCHRIFT_DICK,
        TextSize = 9.5,
        TextColor3 = FARBEN.gedaempft,
        Position = UDim2.new(0, 23, 0, 0),
        Size = UDim2.new(1, -30, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4,
    })
    ui.zustandPunkt = zustandPunkt
    ui.zustandText = zustandText

    ui.titel = textFeld(flaeche, {
        Text = "Aucune musique sélectionnée",
        Font = SCHRIFT_FETT,
        TextSize = 15,
        Position = UDim2.new(0, 16, 0, 196),
        Size = UDim2.new(0, 228, 0, 42),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextWrapped = true,
        ZIndex = 3,
    })
    ui.untertitel = textFeld(flaeche, {
        Text = "Choisis une partition dans la liste",
        Font = SCHRIFT_MITTEL,
        TextSize = 10.5,
        TextColor3 = FARBEN.gedaempft,
        Position = UDim2.new(0, 16, 0, 240),
        Size = UDim2.new(0, 228, 0, 18),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 3,
    })

    local etiketten = neu("Frame", flaeche, {
        Position = UDim2.new(0, 16, 0, 262),
        Size = UDim2.new(0, 228, 0, 20),
        BackgroundTransparency = 1,
        ZIndex = 3,
    })
    ui.etiketten = etiketten

    local tempoModul = neu("Frame", flaeche, {
        Position = UDim2.new(0, 16, 0, 290),
        Size = UDim2.new(0, 228, 0, 50),
        BackgroundColor3 = FARBEN.flaeche2,
        BorderSizePixel = 0,
        ZIndex = 3,
    })
    eckeHinzu(tempoModul, 12)
    randHinzu(tempoModul, Color3.new(1, 1, 1), 1, 0.93)
    textFeld(tempoModul, {
        Text = "VITESSE  ·  BPM",
        Font = SCHRIFT_DICK,
        TextSize = 9,
        TextColor3 = FARBEN.blass,
        Position = UDim2.new(0, 11, 0, 5),
        Size = UDim2.new(0, 120, 0, 12),
        ZIndex = 4,
    })
    local function rundKnopf(eltern, x, glyph, groesse, fontSize, onClick)
        local b = neu("TextButton", eltern, {
            Position = UDim2.new(0, x, 0, 22),
            Size = UDim2.new(0, groesse, 0, groesse),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.93,
            BorderSizePixel = 0,
            Text = glyph,
            Font = SCHRIFT_DICK,
            TextSize = fontSize,
            TextColor3 = FARBEN.schrift,
            AutoButtonColor = false,
            ZIndex = 5,
        })
        eckeHinzu(b, groesse / 2)
        b.MouseEnter:Connect(function()
            b.BackgroundTransparency = 0.84
        end)
        b.MouseLeave:Connect(function()
            b.BackgroundTransparency = 0.93
        end)
        b.MouseButton1Click:Connect(onClick)
        return b
    end
    local tempoMinus = rundKnopf(tempoModul, 9, "-", 26, 18, function()
        local lied = app:GewaehltHolen()
        if lied then
            app:TempoSetzen(app:TempoHolen(lied) - 5, lied)
        end
    end)
    local tempoPlus = rundKnopf(tempoModul, 193, "+", 26, 18, function()
        local lied = app:GewaehltHolen()
        if lied then
            app:TempoSetzen(app:TempoHolen(lied) + 5, lied)
        end
    end)
    local tempoFeld = neu("TextBox", tempoModul, {
        BackgroundColor3 = Color3.fromRGB(34, 34, 64),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 43, 0, 22),
        Size = UDim2.new(0, 142, 0, 26),
        Font = SCHRIFT_DICK,
        TextSize = 13,
        TextColor3 = FARBEN.schrift,
        Text = "—",
        PlaceholderText = "BPM",
        PlaceholderColor3 = FARBEN.blass,
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 5,
    })
    eckeHinzu(tempoFeld, 8)
    tempoFeld.FocusLost:Connect(function()
        local lied = app:GewaehltHolen()
        if not lied then
            tempoFeld.Text = "—"
            return
        end
        local n = tonumber(tempoFeld.Text)
        if n then
            app:TempoSetzen(n, lied)
        end
        tempoFeld.Text = tostring(app:TempoHolen(lied))
    end)
    ui.tempoMinus = tempoMinus
    ui.tempoPlus = tempoPlus
    ui.tempoFeld = tempoFeld

    local leiste = neu("TextButton", flaeche, {
        Position = UDim2.new(0, 16, 0, 350),
        Size = UDim2.new(0, 228, 0, 34),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 4,
    })
    local balken = neu("Frame", leiste, {
        Position = UDim2.new(0, 0, 0, 8),
        Size = UDim2.new(1, 0, 0, 5),
        BackgroundColor3 = Color3.fromRGB(42, 42, 78),
        BorderSizePixel = 0,
        ZIndex = 4,
    })
    eckeHinzu(balken, 3)
    local fill = neu("Frame", balken, {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = FARBEN.akzent,
        BorderSizePixel = 0,
        ZIndex = 5,
    })
    eckeHinzu(fill, 3)
    verlaufHinzu(fill, FARBEN.akzent, FARBEN.akzent2, 0)
    local regler = neu("Frame", balken, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, 10, 0, 10),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ZIndex = 6,
    })
    eckeHinzu(regler, 5)
    local zeitAktuell = textFeld(leiste, {
        Text = "0:00",
        Font = SCHRIFT_FETT,
        TextSize = 10,
        TextColor3 = FARBEN.gedaempft,
        Position = UDim2.new(0, 0, 0, 18),
        Size = UDim2.new(0, 70, 0, 14),
        ZIndex = 5,
    })
    local zeitGesamt = textFeld(leiste, {
        Text = "--:--",
        Font = SCHRIFT_FETT,
        TextSize = 10,
        TextColor3 = FARBEN.gedaempft,
        Position = UDim2.new(1, -70, 0, 18),
        Size = UDim2.new(0, 70, 0, 14),
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 5,
    })
    ui.leiste = leiste
    ui.leisteFuellung = fill
    ui.leistePunkt = regler
    ui.zeitAktuell = zeitAktuell
    ui.zeitGesamt = zeitGesamt

    local seeking = false
    local function seekAt(x)
        if not ui.leiste then
            return
        end
        local left = ui.leiste.AbsolutePosition.X
        local width = ui.leiste.AbsoluteSize.X
        if width <= 0 then
            return
        end
        app:_springenZu((x - left) / width)
    end
    leiste.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            seeking = true
            seekAt(input.Position.X)
        end
    end)
    app.verbindungen[#app.verbindungen + 1] = Eingabedienst.InputChanged:Connect(function(input)
        if seeking and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            seekAt(input.Position.X)
        end
    end)
    app.verbindungen[#app.verbindungen + 1] = Eingabedienst.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            seeking = false
        end
    end)

    ui.tastenText = textFeld(flaeche, {
        Text = "Touches  ·  —",
        Font = SCHRIFT_FETT,
        TextSize = 10.5,
        TextColor3 = FARBEN.blass,
        Position = UDim2.new(0, 16, 0, 386),
        Size = UDim2.new(0, 228, 0, 16),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 3,
    })

    local function steuerKnopf(glyph, groesse, fontSize, hintergrund, onClick)
        local b = neu("TextButton", flaeche, {
            Size = UDim2.new(0, groesse, 0, groesse),
            BackgroundColor3 = hintergrund,
            BorderSizePixel = 0,
            Text = glyph,
            Font = SCHRIFT_DICK,
            TextSize = fontSize,
            TextColor3 = FARBEN.gedaempft,
            AutoButtonColor = false,
            ZIndex = 5,
        })
        eckeHinzu(b, groesse / 2)
        b.MouseEnter:Connect(function()
            b.BackgroundColor3 = FARBEN.karteHell
        end)
        b.MouseLeave:Connect(function()
            if b == ui.favoritKnopf then
                local s = app:GewaehltHolen()
                if s and app.favoriten[s.id] then
                    b.BackgroundColor3 = Color3.fromRGB(70, 34, 62)
                else
                    b.BackgroundColor3 = FARBEN.flaeche2
                end
            elseif b == ui.listeKnopf then
                local s = app:GewaehltHolen()
                if s and app.listeSatz[s.id] then
                    b.BackgroundColor3 = Color3.fromRGB(28, 62, 54)
                else
                    b.BackgroundColor3 = FARBEN.flaeche2
                end
            else
                b.BackgroundColor3 = FARBEN.flaeche2
            end
        end)
        b.MouseButton1Click:Connect(onClick)
        return b
    end

    local favoritKnopf = steuerKnopf("♥", 36, 16, FARBEN.flaeche2, function()
        local lied = app:GewaehltHolen()
        if lied then
            app:FavoritUmschalten(lied)
        end
    end)
    favoritKnopf.Position = UDim2.new(0, 26, 0, 413)
    ui.favoritKnopf = favoritKnopf

    local pauseKnopf = steuerKnopf("II", 36, 12, FARBEN.flaeche2, function()
        app:PauseUmschalten()
    end)
    pauseKnopf.Position = UDim2.new(0, 76, 0, 413)
    ui.pauseKnopf = pauseKnopf

    local listeKnopf = steuerKnopf("+", 36, 20, FARBEN.flaeche2, function()
        local lied = app:GewaehltHolen()
        if lied then
            app:ListeUmschalten(lied)
        end
    end)
    listeKnopf.Position = UDim2.new(0, 198, 0, 413)
    ui.listeKnopf = listeKnopf

    local hauptKnopf = neu("TextButton", flaeche, {
        Position = UDim2.new(0, 126, 0, 407),
        Size = UDim2.new(0, 58, 0, 58),
        BackgroundColor3 = FARBEN.akzent,
        BorderSizePixel = 0,
        Text = "▶",
        Font = SCHRIFT_DICK,
        TextSize = 20,
        TextColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        ZIndex = 6,
    })
    eckeHinzu(hauptKnopf, 29)
    local hauptVerlauf = verlaufHinzu(hauptKnopf, FARBEN.akzent, FARBEN.akzent2, 45)
    randHinzu(hauptKnopf, Color3.new(1, 1, 1), 1, 0.8)
    hauptKnopf.MouseEnter:Connect(function()
        hauptKnopf.Size = UDim2.new(0, 62, 0, 62)
        hauptKnopf.Position = UDim2.new(0, 124, 0, 405)
    end)
    hauptKnopf.MouseLeave:Connect(function()
        hauptKnopf.Size = UDim2.new(0, 58, 0, 58)
        hauptKnopf.Position = UDim2.new(0, 126, 0, 407)
    end)
    hauptKnopf.MouseButton1Click:Connect(function()
        if app.laeuft or app.laedt then
            app:Stopp()
        else
            app:AuswahlAbspielen()
        end
    end)
    ui.hauptKnopf = hauptKnopf
    ui.hauptVerlauf = hauptVerlauf

    textFeld(flaeche, {
        Text = "ZNRXHB  ·  A1",
        Font = SCHRIFT_FETT,
        TextSize = 9,
        TextColor3 = FARBEN.blass,
        Position = UDim2.new(0, 16, 0, 478),
        Size = UDim2.new(0, 228, 0, 14),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 3,
    })
end

local function hinweisBauen(app)
    local ui = app.ui
    local hinweisRahmen = neu("Frame", ui.fenster, {
        Name = "Hinweis",
        Position = UDim2.new(0, 265, 1, -46),
        Size = UDim2.new(0, 360, 0, 36),
        BackgroundColor3 = Color3.fromRGB(26, 26, 50),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 60,
    })
    eckeHinzu(hinweisRahmen, 12)
    local hinweisRand = randHinzu(hinweisRahmen, FARBEN.tuerkis, 1, 1)
    local hinweisPunkt = neu("Frame", hinweisRahmen, {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 14, 0.5, 0),
        Size = UDim2.new(0, 7, 0, 7),
        BackgroundColor3 = FARBEN.tuerkis,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 61,
    })
    eckeHinzu(hinweisPunkt, 4)
    local hinweisText = textFeld(hinweisRahmen, {
        Text = "",
        Font = SCHRIFT_FETT,
        TextSize = 12,
        TextColor3 = FARBEN.schrift,
        Position = UDim2.new(0, 30, 0, 0),
        Size = UDim2.new(1, -42, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextTransparency = 1,
        ZIndex = 61,
    })
    ui.hinweisRahmen = hinweisRahmen
    ui.hinweisRand = hinweisRand
    ui.hinweisPunkt = hinweisPunkt
    ui.hinweisText = hinweisText
end

local function knopfBauen(app)
    local ui = app.ui
    local knopf = neu("TextButton", ui.leinwand, {
        Name = "ZNRXHB_Toggle",
        Position = UDim2.new(0, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 168, 0, 38),
        BackgroundColor3 = FARBEN.akzent,
        BorderSizePixel = 0,
        Text = "ZNRXHB  ·  A1",
        Font = SCHRIFT_DICK,
        TextSize = 11,
        TextColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        Visible = false,
        ZIndex = 10,
    })
    eckeHinzu(knopf, 12)
    verlaufHinzu(knopf, FARBEN.akzent, FARBEN.akzent2, 0)
    randHinzu(knopf, Color3.new(1, 1, 1), 1, 0.6)
    knopf.MouseButton1Click:Connect(function()
        app:Anzeigen()
    end)
    ui.knopf = knopf
end

function ZNRXHB:Neu(einstellung)
    einstellung = einstellung or {}
    local umgebung = (type(getgenv) == "function" and getgenv()) or _G
    if type(umgebung.ZNRXHB_App) == "table" and type(umgebung.ZNRXHB_App.Zerstoeren) == "function" then
        pcall(function()
            umgebung.ZNRXHB_App:Zerstoeren()
        end)
    end

    local self = setmetatable({}, { __index = ZNRXHB })
    self.einstellung = einstellung
    self.basisUrl = tostring(einstellung.BasisUrl or "")
    if self.basisUrl ~= "" and string.sub(self.basisUrl, -1) ~= "/" then
        self.basisUrl = self.basisUrl .. "/"
    end

    local kat = katalogHolen()
    self.lieder = kat.lieder
    self.liedNachId = kat.nachId
    self.kategorien = kat.kategorien

    self.liedCache = {}
    self.tempoWerte = {}
    self.favoriten = {}
    self.favoritenAnzahl = 0
    self.liste = {}
    self.listeSatz = {}
    self.ansicht = "alle"
    self.kategorie = nil
    self.suchText = ""
    self.suchZaehler = 0
    self.gewaehlteId = nil
    self.laufNummer = 0
    self.laeuft = false
    self.pausiert = false
    self.laedt = false
    self.zufallSchleife = false
    self.listeSchleife = false
    self.listeWarteschlange = {}
    self.listeIndex = 0
    self.tempo = 120
    self.schritte = nil
    self.gesamtSchlaege = 0
    self.fortschritt = 0
    self.aktuell = nil
    self.fehlerZustand = false
    self.gedrueckt = {}
    self.aktiveTasten = {}
    self.tastenFolge = {}
    self.karten = {}
    self.angezeigt = 0
    self.auswahlCache = nil
    self.verbindungen = {}
    self.beendet = false
    self.favoritenDatei = einstellung.FavoritenDatei or "ZNRXHB_fav.txt"

    self:_favoritenLaden()
    self:_oberflaecheBauen()

    umgebung.ZNRXHB_App = self
    return self
end

function ZNRXHB:_oberflaecheBauen()
    local ui = {}
    self.ui = ui
    ui.navigation = {}
    ui.kategorien = {}
    self.verbindungen = {}

    local eltern = nil
    if type(gethui) == "function" then
        local ok, versteckt = pcall(gethui)
        if ok and versteckt then
            eltern = versteckt
        end
    end
    if not eltern then
        local ok, kern = pcall(function()
            return game:GetService("CoreGui")
        end)
        if ok and kern then
            eltern = kern
        end
    end
    if not eltern then
        eltern = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    end

    local leinwand = neu("ScreenGui", eltern, {
        Name = "ZNRXHB_UI",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 9999,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    ui.leinwand = leinwand

    local fenster = neu("Frame", leinwand, {
        Name = "Window",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 960, 0, 560),
        BackgroundColor3 = FARBEN.hintergrund,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    })
    eckeHinzu(fenster, 18)
    randHinzu(fenster, Color3.new(1, 1, 1), 1, 0.88)
    verlaufHinzu(fenster, Color3.fromRGB(18, 17, 36), Color3.fromRGB(8, 8, 17), 40)
    ui.fenster = fenster

    local skala = neu("UIScale", fenster, { Scale = 1 })
    ui.skala = skala
    self:_skalieren()
    local kamera = workspace and workspace.CurrentCamera
    if kamera then
        self.verbindungen[#self.verbindungen + 1] = kamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            self:_skalieren()
        end)
    end

    kopfBauen(self)
    seiteBauen(self)
    listeBauen(self)
    spielerBauen(self)
    hinweisBauen(self)
    knopfBauen(self)

    local balkenPhase = 0
    self.verbindungen[#self.verbindungen + 1] = Laufdienst.Heartbeat:Connect(function(dt)
        if self.beendet or not self.ui then
            return
        end
        local u = self.ui
        local aktiv = self.laeuft and not self.pausiert
        if aktiv then
            balkenPhase = balkenPhase + (dt or 0.016)
            if u.bildVerlauf then
                u.bildVerlauf.Rotation = 45 + math.sin(balkenPhase * 0.7) * 28
            end
            for i, balken in ipairs(u.balken) do
                local h = 5 + math.abs(math.sin(balkenPhase * (5.2 + i * 0.9) + i * 1.3)) * 10
                balken.Size = UDim2.new(0, 4, 0, h)
            end
        elseif self._eqWarAktiv then
            if u.bildVerlauf then
                u.bildVerlauf.Rotation = 45
            end
            for _, balken in ipairs(u.balken) do
                balken.Size = UDim2.new(0, 4, 0, 4)
            end
        end
        self._eqWarAktiv = aktiv
    end)

    self:ListeZeichnen()
    self:SeiteAktualisieren()
    self:_auswahlAnzeigen()
end

function ZNRXHB:_skalieren()
    local ui = self.ui
    if not ui or not ui.skala then
        return
    end
    local kamera = workspace and workspace.CurrentCamera
    local bildschirm = (kamera and kamera.ViewportSize) or Vector2.new(1280, 720)
    local s = math.min(bildschirm.X / 1000, bildschirm.Y / 600)
    s = math.clamp(s, 0.45, 1)
    ui.skala.Scale = s
end

function ZNRXHB:Hinweis(meldung, art)
    local ui = self.ui
    if not ui or not ui.hinweisRahmen or self.beendet then
        return
    end
    self.hinweisZaehler = (self.hinweisZaehler or 0) + 1
    local zeichen = self.hinweisZaehler
    local farbe = FARBEN.tuerkis
    if art == "fehler" then
        farbe = FARBEN.rot
    elseif art == "erfolg" then
        farbe = FARBEN.gruen
    elseif art == "start" then
        farbe = FARBEN.akzent2
    end
    ui.hinweisRahmen.Visible = true
    ui.hinweisPunkt.BackgroundColor3 = farbe
    ui.hinweisRand.Color = farbe
    ui.hinweisText.Text = tostring(meldung)
    ui.hinweisRahmen.BackgroundTransparency = 1
    ui.hinweisPunkt.BackgroundTransparency = 1
    ui.hinweisRand.Transparency = 1
    ui.hinweisText.TextTransparency = 1
    Tweendienst:Create(ui.hinweisRahmen, TweenInfo.new(0.18), { BackgroundTransparency = 0.04 }):Play()
    Tweendienst:Create(ui.hinweisPunkt, TweenInfo.new(0.18), { BackgroundTransparency = 0 }):Play()
    Tweendienst:Create(ui.hinweisRand, TweenInfo.new(0.18), { Transparency = 0.45 }):Play()
    Tweendienst:Create(ui.hinweisText, TweenInfo.new(0.18), { TextTransparency = 0 }):Play()
    task.delay(2.4, function()
        if self.beendet or self.hinweisZaehler ~= zeichen or not self.ui then
            return
        end
        local u = self.ui
        Tweendienst:Create(u.hinweisRahmen, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
        Tweendienst:Create(u.hinweisPunkt, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
        Tweendienst:Create(u.hinweisRand, TweenInfo.new(0.25), { Transparency = 1 }):Play()
        Tweendienst:Create(u.hinweisText, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
        task.delay(0.3, function()
            if self.beendet or self.hinweisZaehler ~= zeichen or not self.ui then
                return
            end
            self.ui.hinweisRahmen.Visible = false
        end)
    end)
end

function ZNRXHB:_zaehlen()
    local n = 0
    for _ in pairs(self.favoriten) do
        n = n + 1
    end
    self.favoritenAnzahl = n
end

function ZNRXHB:_favoritenLaden()
    self.favoriten = {}
    local daten = dateiLesen(self.favoritenDatei)
    if daten then
        for zeile in daten:gmatch("[^\r\n]+") do
            local id = zeile:match("^%s*(.-)%s*$")
            if id ~= "" and self.liedNachId[id] then
                self.favoriten[id] = true
            end
        end
    end
    self:_zaehlen()
end

function ZNRXHB:_favoritenSpeichern()
    local liste = {}
    for id in pairs(self.favoriten) do
        liste[#liste + 1] = id
    end
    table.sort(liste)
    dateiSchreiben(self.favoritenDatei, table.concat(liste, "\n"))
end

function ZNRXHB:FavoritUmschalten(lied)
    if not lied then
        return
    end
    if self.favoriten[lied.id] then
        self.favoriten[lied.id] = nil
        self:Hinweis("Retirée des favoris", "info")
    else
        self.favoriten[lied.id] = true
        self:Hinweis("Ajoutée aux favoris  ♥", "erfolg")
    end
    self:_zaehlen()
    self:_favoritenSpeichern()
    if self.ansicht == "favoriten" then
        self:ListeZeichnen(true)
    else
        self:_kartenAktualisieren()
    end
    self:SeiteAktualisieren()
    self:_auswahlAnzeigen()
end

function ZNRXHB:ListeUmschalten(lied)
    if not lied then
        return
    end
    if self.listeSatz[lied.id] then
        self.listeSatz[lied.id] = nil
        local idx = table.find(self.liste, lied.id)
        if idx then
            table.remove(self.liste, idx)
        end
        self:Hinweis("Retirée de la liste", "info")
        if self.listeSchleife then
            local q = {}
            for _, id in ipairs(self.liste) do
                local s = self.liedNachId[id]
                if s then
                    q[#q + 1] = s
                end
            end
            self.listeWarteschlange = q
            if #q == 0 then
                self.listeSchleife = false
            end
        end
    else
        self.listeSatz[lied.id] = true
        self.liste[#self.liste + 1] = lied.id
        self:Hinweis("Ajoutée à la liste  (" .. #self.liste .. ")", "erfolg")
    end
    if self.ansicht == "liste" then
        self:ListeZeichnen(true)
    else
        self:_karteAktualisieren(lied.id)
    end
    self:SeiteAktualisieren()
    self:_auswahlAnzeigen()
end

function ZNRXHB:ListeLeeren()
    self.liste = {}
    self.listeSatz = {}
    self.listeSchleife = false
    self.listeWarteschlange = {}
    self.listeIndex = 0
    if self.ansicht == "liste" then
        self:ListeZeichnen()
    else
        self:_kartenAktualisieren()
    end
    self:SeiteAktualisieren()
    self:Hinweis("Playlist vidée", "info")
end

function ZNRXHB:ListeAbspielen(shuffle)
    local warteschlange = {}
    for _, lied in ipairs(self:AuswahlHolen()) do
        warteschlange[#warteschlange + 1] = lied
    end
    if #warteschlange == 0 then
        self:Hinweis("Playlist vide.", "info")
        return
    end
    if shuffle then
        for i = #warteschlange, 2, -1 do
            local j = math.random(1, i)
            warteschlange[i], warteschlange[j] = warteschlange[j], warteschlange[i]
        end
    end
    self.zufallSchleife = false
    self.listeSchleife = true
    self.listeWarteschlange = warteschlange
    self.listeIndex = 1
    self:SeiteAktualisieren()
    self:Hinweis((shuffle and "Playlist aléatoire" or "Playlist") .. "  ·  " .. #warteschlange .. " morceaux", "start")
    self:Abspielen(warteschlange[1])
end

function ZNRXHB:AnsichtSetzen(ansicht, kategorie)
    self.ansicht = ansicht
    self.kategorie = kategorie
    if self.ui and self.ui.listeRahmen then
        self.ui.listeRahmen.CanvasPosition = Vector2.new(0, 0)
    end
    self:ListeZeichnen()
    self:SeiteAktualisieren()
end

function ZNRXHB:AuswahlHolen()
    local auswahl = {}
    local q = string.lower(self.suchText or "")
    local ansicht = self.ansicht
    local kat = self.kategorie
    if ansicht == "liste" then
        for _, id in ipairs(self.liste) do
            local lied = self.liedNachId[id]
            if lied and (q == "" or lied.suche:find(q, 1, true)) then
                auswahl[#auswahl + 1] = lied
            end
        end
        return auswahl
    end
    for _, lied in ipairs(self.lieder) do
        local include = false
        if ansicht == "alle" then
            include = true
        elseif ansicht == "favoriten" then
            include = self.favoriten[lied.id] == true
        elseif ansicht == "kategorie" then
            include = lied.katSatz[kat] == true
        else
            include = true
        end
        if include and (q == "" or lied.suche:find(q, 1, true)) then
            auswahl[#auswahl + 1] = lied
        end
    end
    return auswahl
end

function ZNRXHB:ListeZeichnen(keepScroll)
    local ui = self.ui
    if not ui or not ui.listeRahmen or self.beendet then
        return
    end
    local scroll = ui.listeRahmen
    for _, child in ipairs(scroll:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy()
        end
    end
    self.karten = {}
    self.angezeigt = 0
    if ui.mehrKnopf then
        ui.mehrKnopf = nil
    end

    local auswahl = self:AuswahlHolen()
    self.auswahlCache = auswahl
    local n = #auswahl

    local titel = "Toutes les musiques"
    if self.ansicht == "favoriten" then
        titel = "Favoris"
    elseif self.ansicht == "liste" then
        titel = "Playlist"
    elseif self.ansicht == "kategorie" then
        titel = "Catégorie  ·  " .. (KAT_NAMEN[self.kategorie] or self.kategorie or "")
    end
    local anzahlText = n .. (n > 1 and " partitions" or " partition")
    if (self.suchText or "") ~= "" then
        anzahlText = "Résultat  ·  " .. anzahlText
    end
    ui.listeTitel.Text = titel
    ui.listeAnzahl.Text = anzahlText
    if not keepScroll then
        scroll.CanvasPosition = Vector2.new(0, 0)
    end

    if self.ansicht == "liste" and n >= 1 then
        local balken = neu("Frame", scroll, {
            Size = UDim2.new(1, 0, 0, 38),
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            ZIndex = 3,
        })
        local alleStart = neu("TextButton", balken, {
            Position = UDim2.new(0, 0, 0, 2),
            Size = UDim2.new(0, 150, 0, 34),
            BackgroundColor3 = FARBEN.akzent,
            BorderSizePixel = 0,
            Text = "▶  Lire la liste",
            Font = SCHRIFT_FETT,
            TextSize = 12,
            TextColor3 = Color3.new(1, 1, 1),
            AutoButtonColor = false,
            ZIndex = 4,
        })
        eckeHinzu(alleStart, 10)
        verlaufHinzu(alleStart, FARBEN.akzent, FARBEN.akzent2, 0)
        local alleMix = neu("TextButton", balken, {
            Position = UDim2.new(0, 158, 0, 2),
            Size = UDim2.new(0, 138, 0, 34),
            BackgroundColor3 = FARBEN.flaeche2,
            BorderSizePixel = 0,
            Text = "∞  Aléatoire",
            Font = SCHRIFT_FETT,
            TextSize = 12,
            TextColor3 = FARBEN.schrift,
            AutoButtonColor = false,
            ZIndex = 4,
        })
        eckeHinzu(alleMix, 10)
        randHinzu(alleMix, Color3.new(1, 1, 1), 1, 0.88)
        local alleLeer = neu("TextButton", balken, {
            Position = UDim2.new(1, -76, 0, 2),
            Size = UDim2.new(0, 76, 0, 34),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.94,
            BorderSizePixel = 0,
            Text = "Vider",
            Font = SCHRIFT_FETT,
            TextSize = 11.5,
            TextColor3 = FARBEN.gedaempft,
            AutoButtonColor = false,
            ZIndex = 4,
        })
        eckeHinzu(alleLeer, 10)
        alleStart.MouseButton1Click:Connect(function()
            self:ListeAbspielen(false)
        end)
        alleMix.MouseButton1Click:Connect(function()
            self:ListeAbspielen(true)
        end)
        alleLeer.MouseButton1Click:Connect(function()
            self:ListeLeeren()
        end)
    end

    if n == 0 then
        local leer = neu("Frame", scroll, {
            Size = UDim2.new(1, 0, 0, 200),
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            ZIndex = 3,
        })
        textFeld(leer, {
            Text = "♪",
            Font = SCHRIFT_DICK,
            TextSize = 40,
            TextColor3 = FARBEN.blass,
            Position = UDim2.new(0, 0, 0, 28),
            Size = UDim2.new(1, 0, 0, 56),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextTransparency = 0.25,
            ZIndex = 4,
        })
        local msg
        if self.ansicht == "favoriten" then
            msg = "Aucun favori pour le moment.\nClique sur ★ sur une musique pour la retrouver ici."
        elseif self.ansicht == "liste" then
            msg = "Ta liste est vide.\nClique sur + sur une musique pour l'ajouter ici."
        else
            msg = "Aucune musique trouvée.\nEssaie un autre mot-clé ou une autre katégorie."
        end
        textFeld(leer, {
            Text = msg,
            Font = SCHRIFT_MITTEL,
            TextSize = 12.5,
            TextColor3 = FARBEN.gedaempft,
            Position = UDim2.new(0, 20, 0, 92),
            Size = UDim2.new(1, -40, 0, 64),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextWrapped = true,
            ZIndex = 4,
        })
        return
    end

    self:_nachladen(auswahl, LISTE_MENGE)
    self:_kartenAktualisieren()
end

function ZNRXHB:_nachladen(auswahl, menge)
    local scroll = self.ui.listeRahmen
    local erste = self.angezeigt + 1
    local letzte = math.min(#auswahl, self.angezeigt + menge)
    for idx = erste, letzte do
        local lied = auswahl[idx]
        self:_karteBauen(lied, idx)
    end
    self.angezeigt = letzte

    if self.ui.mehrKnopf then
        pcall(function()
            self.ui.mehrKnopf:Destroy()
        end)
        self.ui.mehrKnopf = nil
    end
    if letzte < #auswahl then
        local knopf = neu("TextButton", scroll, {
            Name = "LoadMore",
            Size = UDim2.new(1, 0, 0, 36),
            BackgroundColor3 = FARBEN.flaeche2,
            BorderSizePixel = 0,
            Text = "Charger plus  (" .. letzte .. " / " .. #auswahl .. ")",
            Font = SCHRIFT_FETT,
            TextSize = 12,
            TextColor3 = FARBEN.gedaempft,
            AutoButtonColor = false,
            LayoutOrder = 99999,
            ZIndex = 3,
        })
        eckeHinzu(knopf, 10)
        knopf.MouseEnter:Connect(function()
            knopf.TextColor3 = FARBEN.schrift
            knopf.BackgroundColor3 = FARBEN.karteHell
        end)
        knopf.MouseLeave:Connect(function()
            knopf.TextColor3 = FARBEN.gedaempft
            knopf.BackgroundColor3 = FARBEN.flaeche2
        end)
        knopf.MouseButton1Click:Connect(function()
            self:_nachladen(auswahl, LISTE_MENGE)
            self:_kartenAktualisieren()
        end)
        self.ui.mehrKnopf = knopf
    end
end

function ZNRXHB:_karteBauen(lied, reihenfolge)
    local ui = self.ui
    local karte = neu("TextButton", ui.listeRahmen, {
        Name = "Song_" .. lied.id,
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = FARBEN.karte,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = reihenfolge,
        ZIndex = 3,
    })
    eckeHinzu(karte, 12)
    local rand = randHinzu(karte, Color3.new(1, 1, 1), 1, 0.93)
    local akzentBalken = neu("Frame", karte, {
        Position = UDim2.new(0, 0, 0, 12),
        Size = UDim2.new(0, 3, 0, 34),
        BackgroundColor3 = FARBEN.akzent,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 5,
    })
    eckeHinzu(akzentBalken, 2)

    local farben = bildFarben(lied.name)
    local bild = neu("Frame", karte, {
        Position = UDim2.new(0, 12, 0, 9),
        Size = UDim2.new(0, 40, 0, 40),
        BackgroundColor3 = farben[1],
        BorderSizePixel = 0,
        ZIndex = 4,
    })
    eckeHinzu(bild, 10)
    verlaufHinzu(bild, farben[1], farben[2], 45)
    textFeld(bild, {
        Text = anfangsZeichen(lied.name),
        Font = SCHRIFT_DICK,
        TextSize = 17,
        TextColor3 = Color3.new(1, 1, 1),
        Size = UDim2.new(1, 0, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 5,
    })

    local titel = textFeld(karte, {
        Text = lied.name,
        Font = SCHRIFT_FETT,
        TextSize = 13,
        TextColor3 = FARBEN.schrift,
        Position = UDim2.new(0, 62, 0, 9),
        Size = UDim2.new(1, -166, 0, 20),
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 4,
    })
    local sub = textFeld(karte, {
        Text = kartenUnter(lied),
        Font = SCHRIFT_MITTEL,
        TextSize = 10.5,
        TextColor3 = FARBEN.gedaempft,
        Position = UDim2.new(0, 62, 0, 30),
        Size = UDim2.new(1, -166, 0, 16),
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 4,
    })

    local function miniKnopf(xOffset, glyph, groesse, fontSize)
        local b = neu("TextButton", karte, {
            Position = UDim2.new(1, xOffset, 0, (58 - groesse) / 2),
            Size = UDim2.new(0, groesse, 0, groesse),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.94,
            BorderSizePixel = 0,
            Text = glyph,
            Font = SCHRIFT_DICK,
            TextSize = fontSize,
            TextColor3 = FARBEN.blass,
            AutoButtonColor = false,
            ZIndex = 6,
        })
        eckeHinzu(b, groesse / 2)
        b.MouseEnter:Connect(function()
            b.BackgroundTransparency = 0.85
        end)
        b.MouseLeave:Connect(function()
            b.BackgroundTransparency = 0.94
        end)
        return b
    end
    local sternKnopf = miniKnopf(-60, "★", 26, 13)
    local plusKnopf = miniKnopf(-32, "+", 26, 16)
    local startKnopf = neu("TextButton", karte, {
        Position = UDim2.new(1, -96, 0, 14),
        Size = UDim2.new(0, 30, 0, 30),
        BackgroundColor3 = FARBEN.akzent,
        BorderSizePixel = 0,
        Text = "▶",
        Font = SCHRIFT_DICK,
        TextSize = 11,
        TextColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        ZIndex = 6,
    })
    eckeHinzu(startKnopf, 15)
    local startVerlauf = verlaufHinzu(startKnopf, FARBEN.akzent, FARBEN.akzent2, 45)

    local ref = {
        rahmen = karte,
        rand = rand,
        akzentBalken = akzentBalken,
        titel = titel,
        sub = sub,
        stern = sternKnopf,
        plus = plusKnopf,
        play = startKnopf,
        startVerlauf = startVerlauf,
        lied = lied,
    }
    self.karten[lied.id] = ref

    karte.MouseEnter:Connect(function()
        ref.unterMaus = true
        self:_karteAktualisieren(lied.id)
    end)
    karte.MouseLeave:Connect(function()
        ref.unterMaus = false
        self:_karteAktualisieren(lied.id)
    end)
    karte.MouseButton1Click:Connect(function()
        self:Auswaehlen(lied)
        local jetzt = os.clock()
        if self._letzterKlickId == lied.id and (jetzt - (self._letzteKlickZeit or 0)) <= 0.35 then
            self._letzterKlickId = nil
            self:Abspielen(lied)
        else
            self._letzterKlickId = lied.id
            self._letzteKlickZeit = jetzt
        end
    end)
    startKnopf.MouseButton1Click:Connect(function()
        self:Abspielen(lied)
    end)
    sternKnopf.MouseButton1Click:Connect(function()
        self:FavoritUmschalten(lied)
    end)
    plusKnopf.MouseButton1Click:Connect(function()
        self:ListeUmschalten(lied)
    end)
    return ref
end

function ZNRXHB:_karteAktualisieren(id)
    local ref = self.karten[id]
    if not ref then
        return
    end
    local gewaehlt = self.gewaehlteId == id
    local laeuftDies = (self.laeuft or self.laedt) and self.aktuell ~= nil and self.aktuell.id == id
    local fav = self.favoriten[id] == true
    local inListe = self.listeSatz[id] == true
    local karte = ref.rahmen

    if gewaehlt then
        karte.BackgroundColor3 = FARBEN.karteWahl
        ref.rand.Color = laeuftDies and FARBEN.gruen or FARBEN.akzent
        ref.rand.Transparency = 0.2
        ref.akzentBalken.Visible = true
        ref.akzentBalken.BackgroundColor3 = laeuftDies and FARBEN.gruen or FARBEN.akzent
        ref.titel.TextColor3 = Color3.new(1, 1, 1)
        ref.startVerlauf.Enabled = true
        ref.play.Text = laeuftDies and "■" or "▶"
        ref.play.BackgroundColor3 = FARBEN.akzent
    else
        karte.BackgroundColor3 = ref.unterMaus and FARBEN.karteHell or FARBEN.karte
        ref.rand.Color = Color3.new(1, 1, 1)
        ref.rand.Transparency = ref.unterMaus and 0.86 or 0.93
        ref.akzentBalken.Visible = false
        ref.titel.TextColor3 = FARBEN.schrift
        ref.startVerlauf.Enabled = false
        ref.play.BackgroundColor3 = ref.unterMaus and Color3.fromRGB(84, 70, 160) or Color3.fromRGB(58, 50, 112)
        ref.play.Text = "▶"
    end
    ref.stern.TextColor3 = fav and FARBEN.gold or FARBEN.blass
    ref.plus.TextColor3 = inListe and FARBEN.gruen or FARBEN.blass
    if inListe then
        ref.plus.Text = "✓"
    else
        ref.plus.Text = "+"
    end
end

function ZNRXHB:_kartenAktualisieren()
    if not self.karten then
        return
    end
    for id in pairs(self.karten) do
        self:_karteAktualisieren(id)
    end
end

function ZNRXHB:SeiteAktualisieren()
    local ui = self.ui
    if not ui or not ui.navigation then
        return
    end
    for key, item in pairs(ui.navigation) do
        local gewaehlt = false
        if key == "alle" or key == "favoriten" or key == "liste" then
            gewaehlt = self.ansicht == key
            if key == "alle" then
                item.anzahl.Text = tostring(#self.lieder)
            elseif key == "favoriten" then
                item.anzahl.Text = tostring(self.favoritenAnzahl or 0)
            else
                item.anzahl.Text = tostring(#self.liste)
            end
        elseif key == "schleife" then
            item.on = self.zufallSchleife
            item.anzahl.Text = self.zufallSchleife and "ON" or "OFF"
        end
        item.gewaehlt = gewaehlt

        if gewaehlt then
            item.verlauf.Enabled = true
            item.rahmen.BackgroundColor3 = FARBEN.akzent
            item.rahmen.BackgroundTransparency = 0
            item.symbol.TextColor3 = Color3.new(1, 1, 1)
            item.textFeld.TextColor3 = Color3.new(1, 1, 1)
            item.anzahl.TextColor3 = Color3.new(1, 1, 1)
            item.anzahl.TextTransparency = 0.25
        elseif item.on then
            item.verlauf.Enabled = false
            item.rahmen.BackgroundColor3 = FARBEN.gruen
            item.rahmen.BackgroundTransparency = 0.86
            item.symbol.TextColor3 = FARBEN.gruen
            item.textFeld.TextColor3 = Color3.fromRGB(196, 255, 228)
            item.anzahl.TextColor3 = FARBEN.gruen
            item.anzahl.TextTransparency = 0
        else
            item.verlauf.Enabled = false
            item.rahmen.BackgroundColor3 = Color3.new(1, 1, 1)
            item.rahmen.BackgroundTransparency = 1
            item.symbol.TextColor3 = FARBEN.akzent
            item.textFeld.TextColor3 = FARBEN.gedaempft
            item.anzahl.TextColor3 = FARBEN.blass
            item.anzahl.TextTransparency = 0
        end
    end

    for key, item in pairs(ui.kategorien) do
        local gewaehlt = self.ansicht == "kategorie" and self.kategorie == key
        item.gewaehlt = gewaehlt
        item.rahmen.BackgroundColor3 = FARBEN.akzent
        item.rahmen.BackgroundTransparency = gewaehlt and 0.82 or 1
        item.textFeld.TextColor3 = gewaehlt and Color3.new(1, 1, 1) or FARBEN.gedaempft
        item.anzahl.TextColor3 = gewaehlt and Color3.fromRGB(214, 204, 255) or FARBEN.blass
        item.punkt.BackgroundColor3 = gewaehlt and FARBEN.akzent2 or FARBEN.akzent
        item.punkt.BackgroundTransparency = gewaehlt and 0 or 0.35
    end
end

function ZNRXHB:GewaehltHolen()
    if self.gewaehlteId then
        return self.liedNachId[self.gewaehlteId]
    end
    return nil
end

function ZNRXHB:TempoHolen(lied)
    if not lied then
        return 120
    end
    local override = self.tempoWerte[lied.id]
    if override then
        return override
    end
    return lied.tempo or 120
end

function ZNRXHB:TempoSetzen(wert, lied)
    lied = lied or self:GewaehltHolen()
    if not lied then
        return
    end
    local n = tonumber(wert)
    if not n then
        return
    end
    n = math.clamp(math.floor(n + 0.5), 20, 400)
    if n == lied.tempo then
        self.tempoWerte[lied.id] = nil
    else
        self.tempoWerte[lied.id] = n
    end
    if self.aktuell and self.aktuell.id == lied.id then
        self.tempo = n
    end
    if self.ui and self.ui.tempoFeld then
        self.ui.tempoFeld.Text = tostring(n)
    end
    self:_fortschrittAnzeigen()
end

function ZNRXHB:Auswaehlen(lied)
    if not lied or self.beendet then
        return
    end
    if self.gewaehlteId == lied.id then
        self:_auswahlAnzeigen()
        return
    end

    if self.laeuft or self.laedt then
        self:_wiedergabeStopp()
        self.fortschritt = 0
        self.gesamtSchlaege = 0
        self.schritte = nil
    end
    self.gewaehlteId = lied.id
    local daten = self.liedCache[lied.id]
    self.gesamtSchlaege = daten and daten.gesamtSchlaege or 0
    self.fortschritt = 0
    self.fehlerZustand = false
    self:_auswahlAnzeigen()
end

function ZNRXHB:_etikettenSetzen(lied)
    local ui = self.ui
    local wrap = ui.etiketten
    for _, child in ipairs(wrap:GetChildren()) do
        child:Destroy()
    end
    if not lied then
        return
    end
    local x = 0
    for i = 1, math.min(3, #lied.kategorien) do
        local key = lied.kategorien[i]
        local schrift = KAT_NAMEN[key] or key
        local w = math.floor(#schrift * 5.9 + 16)
        if x + w <= 228 then
            local chip = neu("Frame", wrap, {
                Position = UDim2.new(0, x, 0, 1),
                Size = UDim2.new(0, w, 0, 18),
                BackgroundColor3 = FARBEN.akzent,
                BackgroundTransparency = 0.84,
                BorderSizePixel = 0,
                ZIndex = 4,
            })
            eckeHinzu(chip, 9)
            textFeld(chip, {
                Text = schrift,
                Font = SCHRIFT_FETT,
                TextSize = 9.5,
                TextColor3 = Color3.fromRGB(208, 198, 255),
                Size = UDim2.new(1, 0, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Center,
                ZIndex = 5,
            })
            x = x + w + 6
        end
    end
end

function ZNRXHB:_auswahlAnzeigen()
    local ui = self.ui
    if not ui or not ui.bild or self.beendet then
        return
    end
    local lied = self:GewaehltHolen()
    if lied then
        local farben = bildFarben(lied.name)
        ui.bildZeichen.Text = anfangsZeichen(lied.name)
        ui.bildVerlauf.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, farben[1]),
            ColorSequenceKeypoint.new(1, farben[2]),
        })
        ui.bildVerlauf.Rotation = 45
        ui.titel.Text = lied.name
        if #lied.aliases > 0 then
            local sub = {}
            for i = 1, math.min(2, #lied.aliases) do
                sub[#sub + 1] = lied.aliases[i]
            end
            ui.untertitel.Text = table.concat(sub, "  ·  ")
        else
            ui.untertitel.Text = "ZNRXHB  ·  Piano"
        end
        self:_etikettenSetzen(lied)
        ui.tempoFeld.Text = tostring(self:TempoHolen(lied))
        ui.tempoFeld.TextColor3 = FARBEN.schrift
    else
        ui.bildZeichen.Text = "♪"
        ui.bildVerlauf.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, FARBEN.akzent),
            ColorSequenceKeypoint.new(1, FARBEN.akzent2),
        })
        ui.bildVerlauf.Rotation = 45
        ui.titel.Text = "Aucune musique sélectionnée"
        ui.untertitel.Text = "Choisis une partition dans la liste"
        self:_etikettenSetzen(nil)
        ui.tempoFeld.Text = "—"
        ui.tempoFeld.TextColor3 = FARBEN.blass
    end
    self:_fortschrittAnzeigen()
    self:_steuerungAnzeigen()
end

function ZNRXHB:_fortschrittAnzeigen()
    local ui = self.ui
    if not ui or not ui.leisteFuellung then
        return
    end
    local tempo = self.tempo > 0 and self.tempo or 120
    local total = self.gesamtSchlaege or 0
    local prog = self.fortschritt or 0
    if prog > total then
        prog = total
    end
    local pct = 0
    if total > 0 then
        pct = math.clamp(prog / total, 0, 1)
    end
    ui.leisteFuellung.Size = UDim2.new(pct, 0, 1, 0)
    ui.leistePunkt.Position = UDim2.new(pct, 0, 0.5, 0)
    ui.zeitAktuell.Text = zeitFormat(prog / tempo * 60)
    if total > 0 then
        ui.zeitGesamt.Text = zeitFormat(total / tempo * 60)
    else
        ui.zeitGesamt.Text = "--:--"
    end
end

function ZNRXHB:_steuerungAnzeigen()
    local ui = self.ui
    if not ui or not ui.hauptKnopf or self.beendet then
        return
    end
    local key = "idle"
    if self.laedt then
        key = "laedt"
    elseif self.laeuft then
        key = self.pausiert and "pausiert" or "laeuft"
    elseif self.fehlerZustand then
        key = "fehler"
    end
    local st = ZUSTAENDE[key]
    ui.zustandText.Text = st.textFeld
    ui.zustandText.TextColor3 = st.farbe
    ui.zustandPunkt.BackgroundColor3 = st.farbe

    if self.laeuft or self.laedt then
        ui.hauptKnopf.Text = "■"
        ui.hauptKnopf.TextSize = 17
        ui.hauptVerlauf.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 86, 120)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 96)),
        })
    else
        ui.hauptKnopf.Text = "▶"
        ui.hauptKnopf.TextSize = 20
        ui.hauptVerlauf.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, FARBEN.akzent),
            ColorSequenceKeypoint.new(1, FARBEN.akzent2),
        })
    end

    ui.pauseKnopf.Text = self.pausiert and "▶" or "II"
    ui.pauseKnopf.TextSize = self.pausiert and 13 or 12
    ui.pauseKnopf.TextColor3 = self.laeuft and FARBEN.schrift or FARBEN.blass

    local lied = self:GewaehltHolen()
    if lied then
        local fav = self.favoriten[lied.id] == true
        ui.favoritKnopf.TextColor3 = fav and FARBEN.akzent2 or FARBEN.blass
        ui.favoritKnopf.BackgroundColor3 = fav and Color3.fromRGB(70, 34, 62) or FARBEN.flaeche2
        local inListeKurz = self.listeSatz[lied.id] == true
        ui.listeKnopf.TextColor3 = inListeKurz and FARBEN.gruen or FARBEN.blass
        ui.listeKnopf.BackgroundColor3 = inListeKurz and Color3.fromRGB(28, 62, 54) or FARBEN.flaeche2
    else
        ui.favoritKnopf.TextColor3 = FARBEN.blass
        ui.favoritKnopf.BackgroundColor3 = FARBEN.flaeche2
        ui.listeKnopf.TextColor3 = FARBEN.blass
        ui.listeKnopf.BackgroundColor3 = FARBEN.flaeche2
    end

    self:_kartenAktualisieren()
end

function ZNRXHB:_tastenGeaendert(zeichenListe, hinzu)
    for _, zeichenTeil in ipairs(zeichenListe) do
        local name = (zeichenTeil.ctrl and "Ctrl+" or "") .. zeichenTeil.key
        local c = self.aktiveTasten[name] or 0
        if hinzu then
            if c == 0 then
                self.tastenFolge[#self.tastenFolge + 1] = name
            end
            self.aktiveTasten[name] = c + 1
        else
            if c <= 1 then
                self.aktiveTasten[name] = nil
                local idx = table.find(self.tastenFolge, name)
                if idx then
                    table.remove(self.tastenFolge, idx)
                end
            else
                self.aktiveTasten[name] = c - 1
            end
        end
    end
    self:_tastenAnzeige()
end

function ZNRXHB:_tastenAnzeige()
    local ui = self.ui
    if not ui or not ui.tastenText then
        return
    end
    if self.tastenFolge and #self.tastenFolge > 0 then
        local txt = table.concat(self.tastenFolge, " ")
        if #txt > 16 then
            txt = string.sub(txt, 1, 16) .. "…"
        end
        ui.tastenText.Text = "Touches  ·  " .. txt
        ui.tastenText.TextColor3 = FARBEN.tuerkis
    else
        ui.tastenText.Text = "Touches  ·  —"
        ui.tastenText.TextColor3 = FARBEN.blass
    end
end

function ZNRXHB:_allesFrei()
    if self.gedrueckt then
        for keyCode, anzahl in pairs(self.gedrueckt) do
            if anzahl and anzahl > 0 then
                pcall(tasteSenden, false, keyCode)
            end
        end
    end
    self.gedrueckt = {}
    self.aktiveTasten = {}
    self.tastenFolge = {}
    self:_tastenAnzeige()
end

function ZNRXHB:_wartenAktiv(sekunden, lauf)
    local uebrig = sekunden
    local letzte = os.clock()
    while uebrig > 0 do
        Laufdienst.Heartbeat:Wait()
        if self.beendet or self.laufNummer ~= lauf then
            return false
        end
        local jetzt = os.clock()
        local dt = jetzt - letzte
        letzte = jetzt
        if not self.pausiert then
            uebrig = uebrig - dt
        end
    end
    return not self.beendet and self.laufNummer == lauf
end

function ZNRXHB:_tastendruckStarten(schritt, lauf)
    task.spawn(function()
        local zeichenListe = tastenZerlegen(schritt.tasten)
        if #zeichenListe == 0 then
            return
        end
        local bpmAtPress = self.tempo
        local gedrueckte = {}
        for _, zeichenTeil in ipairs(zeichenListe) do
            if zeichenDruck(self, zeichenTeil) then
                gedrueckte[#gedrueckte + 1] = zeichenTeil
            end
        end
        if #gedrueckte == 0 then
            return
        end
        self:_tastenGeaendert(gedrueckte, true)

        local schlagDauer = 60 / math.max(bpmAtPress, 1)
        local halteZeit
        if type(schritt.schlaege) == "number" and schritt.schlaege > 0 then
            halteZeit = schritt.schlaege * schlagDauer * (0.55 + math.random() * 0.30)
            if halteZeit < 0.025 then
                halteZeit = 0.025
            end
        else

            halteZeit = 0.001
        end
        self:_wartenAktiv(halteZeit, lauf)

        for _, zeichenTeil in ipairs(gedrueckte) do
            zeichenFrei(self, zeichenTeil)
        end
        self:_tastenGeaendert(gedrueckte, false)
    end)
end

function ZNRXHB:_wiedergabeStopp()
    self.laufNummer = self.laufNummer + 1
    self.laeuft = false
    self.laedt = false
    self.pausiert = false
    self:_allesFrei()
end

function ZNRXHB:_liedHolen(lied)
    if self.liedCache[lied.id] then
        return self.liedCache[lied.id]
    end
    if self.basisUrl == "" then
        return nil
    end
    local schrift = holen(self.basisUrl .. lied.datei)
    if type(schrift) ~= "string" or #schrift < 10 then
        return nil
    end
    local daten = partiturLesen(schrift)
    if not daten then
        return nil
    end
    self.liedCache[lied.id] = daten
    return daten
end

function ZNRXHB:Abspielen(lied)
    if self.beendet then
        return
    end
    if type(lied) == "string" then
        lied = self.liedNachId[lied]
    end
    if not lied then
        return
    end

    if self.laeuft or self.laedt then
        self:_wiedergabeStopp()
    end

    self.laufNummer = self.laufNummer + 1
    local lauf = self.laufNummer
    self.gewaehlteId = lied.id
    self.aktuell = lied
    self.tempo = self:TempoHolen(lied)
    self.laeuft = true
    self.pausiert = false
    self.laedt = false
    self.fehlerZustand = false
    self.fortschritt = 0
    self.gesamtSchlaege = 0
    self.schritte = nil
    self:_auswahlAnzeigen()

    local daten = self.liedCache[lied.id]
    if not daten then
        self.laedt = true
        self:_steuerungAnzeigen()
        daten = self:_liedHolen(lied)
        if self.laufNummer ~= lauf then
            return
        end
        self.laedt = false
        if not daten then
            self.laeuft = false
            self.fehlerZustand = true
            self.aktuell = nil
            self:_auswahlAnzeigen()
            self:Hinweis("Téléchargement impossible : " .. lied.name, "fehler")
            return
        end
    end

    self.schritte = daten.schritte
    self.gesamtSchlaege = daten.gesamtSchlaege
    self.fortschritt = 0
    self:_auswahlAnzeigen()
    self:Hinweis("▶  " .. lied.name, "start")

    task.spawn(function()
        self:_spielenAb(lauf, 1, 0)
    end)
end

function ZNRXHB:AuswahlAbspielen()
    local lied = self:GewaehltHolen()
    if not lied then
        self:Hinweis("Choisis d'abord une musique dans la liste.", "info")
        return
    end
    self:Abspielen(lied)
end

function ZNRXHB:ZufallAbspielen(silent)
    if self.beendet then
        return
    end
    local auswahl = self:AuswahlHolen()
    if #auswahl == 0 then
        auswahl = self.lieder
    end
    if #auswahl == 0 then
        return
    end
    local wahl = auswahl[math.random(1, #auswahl)]
    if #auswahl > 1 and self.aktuell then
        local schutz = 0
        while wahl.id == self.aktuell.id and schutz < 12 do
            wahl = auswahl[math.random(1, #auswahl)]
            schutz = schutz + 1
        end
    end
    self:Abspielen(wahl)
end

function ZNRXHB:_spielenAb(lauf, startIndex, startSchlag)
    local schritte = self.schritte
    if not schritte then
        return
    end
    local schlaege = startSchlag or 0
    self.fortschritt = schlaege
    self:_fortschrittAnzeigen()
    local i = startIndex or 1
    local heartbeat = Laufdienst.Heartbeat
    while i <= #schritte do
        if self.laufNummer ~= lauf then
            return
        end
        local schritt = schritte[i]
        if schritt.t == "r" then
            local uebrig = schritt.schlaege
            local letzte = os.clock()
            while uebrig > 0 do
                heartbeat:Wait()
                if self.laufNummer ~= lauf then
                    return
                end
                local jetzt = os.clock()
                local dt = jetzt - letzte
                letzte = jetzt
                if not self.pausiert then
                    local vorschub = dt * (self.tempo / 60)
                    if vorschub >= uebrig then
                        vorschub = uebrig
                    end
                    uebrig = uebrig - vorschub
                    schlaege = schlaege + vorschub
                    self.fortschritt = schlaege
                    self:_fortschrittAnzeigen()
                end
            end
        elseif schritt.t == "k" then
            self:_tastendruckStarten(schritt, lauf)
        elseif schritt.t == "pd" then
            tasteHalten(self, TK.Space)
        elseif schritt.t == "pu" then
            tasteFrei(self, TK.Space)
        end
        i = i + 1
    end
    if self.laufNummer == lauf then
        self:_liedFertig(lauf)
    end
end

function ZNRXHB:_liedFertig(lauf)
    if self.laufNummer ~= lauf or self.beendet then
        return
    end
    self.laeuft = false
    self.pausiert = false
    self.laedt = false
    self:_allesFrei()
    self:_steuerungAnzeigen()

    if self.zufallSchleife then
        task.delay(0.65, function()
            if self.beendet or self.laufNummer ~= lauf or self.laeuft or self.laedt then
                return
            end
            self:ZufallAbspielen(true)
        end)
        return
    end
    if self.listeSchleife and #self.listeWarteschlange > 0 then
        task.delay(0.65, function()
            if self.beendet or self.laufNummer ~= lauf or self.laeuft or self.laedt then
                return
            end
            self.listeIndex = (self.listeIndex % #self.listeWarteschlange) + 1
            local naechstes = self.listeWarteschlange[self.listeIndex]
            if naechstes then
                self:Abspielen(naechstes)
            end
        end)
        return
    end

    self.fortschritt = 0
    self:_auswahlAnzeigen()
end

function ZNRXHB:Stopp()
    local warAktiv = self.laeuft or self.laedt or self.pausiert
    self:_wiedergabeStopp()
    self.zufallSchleife = false
    self.listeSchleife = false
    self.listeWarteschlange = {}
    self.listeIndex = 0
    self.fortschritt = 0
    self.fehlerZustand = false
    if warAktiv then
        self:Hinweis("Lecture arrêtée", "info")
    end
    self:SeiteAktualisieren()
    self:_auswahlAnzeigen()
end

function ZNRXHB:PauseUmschalten()
    if not self.laeuft or self.laedt then
        return
    end
    self.pausiert = not self.pausiert
    self:_steuerungAnzeigen()
end

function ZNRXHB:ZufallSchleifeUmschalten()
    if self.beendet then
        return
    end
    self.zufallSchleife = not self.zufallSchleife
    if self.zufallSchleife then
        self.listeSchleife = false
        self.listeIndex = 0
        self:Hinweis("Boucle aléatoire activée", "erfolg")
        if not self.laeuft and not self.laedt then
            self:ZufallAbspielen(true)
        end
    else
        self:Hinweis("Boucle aléatoire désactivée", "info")
    end
    self:SeiteAktualisieren()
    self:_steuerungAnzeigen()
end

function ZNRXHB:_springenZu(prozent)
    if self.beendet or not self.laeuft or not self.schritte or self.laedt then
        return
    end
    local total = self.gesamtSchlaege or 0
    if total <= 0 then
        return
    end
    prozent = math.clamp(prozent, 0, 1)
    local ziel = prozent * total
    local schritte = self.schritte
    local idx = #schritte
    for j, schritt in ipairs(schritte) do
        if (schritt.s or 0) >= ziel then
            idx = j
            break
        end
    end
    self:_allesFrei()
    self.laufNummer = self.laufNummer + 1
    local lauf = self.laufNummer
    self.pausiert = false
    self.laeuft = true
    self.fortschritt = (schritte[idx] and schritte[idx].s) or ziel
    self:_steuerungAnzeigen()
    task.spawn(function()
        self:_spielenAb(lauf, idx, self.fortschritt)
    end)
end

function ZNRXHB:Minimieren()
    if not self.ui then
        return
    end
    self.ui.fenster.Visible = false
    self.ui.knopf.Visible = true
end

function ZNRXHB:Anzeigen()
    if not self.ui then
        return
    end
    self.ui.fenster.Visible = true
    self.ui.knopf.Visible = false
end

function ZNRXHB:Zerstoeren()
    if self.beendet then
        return
    end
    self.beendet = true
    self.laufNummer = self.laufNummer + 1
    self.laeuft = false
    self.pausiert = false
    self.laedt = false
    self.zufallSchleife = false
    self.listeSchleife = false
    self:_allesFrei()
    if self.verbindungen then
        for _, verbindung in ipairs(self.verbindungen) do
            pcall(function()
                verbindung:Disconnect()
            end)
        end
        self.verbindungen = {}
    end
    self.suchZaehler = (self.suchZaehler or 0) + 1
    self.hinweisZaehler = (self.hinweisZaehler or 0) + 1
    if self.ui and self.ui.leinwand then
        pcall(function()
            self.ui.leinwand:Destroy()
        end)
    end
    self.ui = nil
    local umgebung = (type(getgenv) == "function" and getgenv()) or _G
    if umgebung.ZNRXHB_App == self then
        umgebung.ZNRXHB_App = nil
    end
end

return ZNRXHB
