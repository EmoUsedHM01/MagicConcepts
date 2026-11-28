::Nggh_MagicConcept.Strings <- {};

// fills {1}, {2}, ... with the arguments, in order
::Nggh_MagicConcept.text <- function ( _text, ... )
{
	foreach (i, value in vargv)
	{
		local key = "{" + (i + 1) + "}";
		local filler = "" + value;
		local at = _text.find(key);

		while (at != null)
		{
			_text = _text.slice(0, at) + filler + _text.slice(at + key.len());
			at = _text.find(key, at + filler.len());
		}
	}

	return _text;
}

// ---------------------------------------------------------------------------
// Names
// ---------------------------------------------------------------------------
::Const.Strings.HexePlayerNames <- [
	"Vest",
	"Arwen",
	"Ingrid",
	"Azula",
	"Adaire",
	"Sophie",
	"Artemis",
	"Minerva",
	"Annette",
	"Norae",
	"Agnes",
	"Armina",
	"Indigo",
	"Tiara",
	"Silvaria",
	"Indigo",
	"Cornelia",
	"Rowena",
	"Jinx",
	"Lydia",
	"Delia",
	"River",
	"Wendy",
	"Saffron",
	"Shearah",
	"Winter",
	"Cyrena",
	"Beth",
	"Peony",
	"Theodora",
	"Azalea",
	"Sapphire",
	"Tatiana",
	"Euphenia",
	"Fiona",
	"Edna",
	"Rue",
	"Opal",
	"Fawn",
	"Jasmine"
]

::Const.Strings.DemonHoundNames <- [
	"Mutetail",
	"Breathsable",
	"Dragonmongrel",
	"Crookedclaw",
	"Dil\'grorg",
	"Krach",
	"Kongrigg",
	"Zroz\'gag",
	"Molzek",
	"Drarnard",
	"Numbpup",
	"Madcollar",
	"Deathpooch",
	"Onyxjaw",
	"Khum",
	"Ghan",
	"Grach",
	"Loldroun",
	"Ziac",
	"Brolvukk",
	"Lonemaw",
	"Starkclaw",
	"Somberband",
	"Ghostpaws",
	"Ragtarg",
	"Nogous",
	"Rharboc",
	"Brerg",
	"Zurg",
	"Grok",
	"Quilljaws",
	"Parchedtail",
	"Blackteeth",
	"Fluffpooch",
	"Har",
	"Mog",
	"Jal",
	"Khaz",
	"Miz",
	"Kiz",
	"Lighttooth",
	"Hexcub",
	"Ancientpelt",
	"Angerjaw",
	"Nurk\'laz",
	"Rhok\'dec",
	"Olzuc",
	"Bregg",
	"Rhegtoz",
	"Gugg",
	"Brashpelt",
	"Bigclaws",
	"Stormpaws",
	"Wildtooth",
	"Holnuz",
	"Ral",
	"Vrar",
	"Grac",
	"Nur",
	"Druag",
	"Huntmutt",
	"Primebite",
	"Radiantteeth",
	"Primepaw",
	"Ga\'rar",
	"Kard",
	"Lun",
	"Zrus",
	"Rurg",
	"Rhukrun",
	"Ruinteeth",
	"Onyxmaw",
	"Sharpcub",
	"Coaljaw",
	"Ghuch",
	"Hir",
	"Azrurg",
	"Gian",
	"Zullmug",
	"Krekk",
];

::Const.Strings.GhostNames <- [
	"Deth"
	"Aeren"
	"Blythe"
	"Phan"
	"Aberra"
	"Undine"
	"Auris"
	"Devo"
	"Angel"
	"Ethae"
	"Kindel"
	"Shayde"
	"Myst"
	"Ethe"
	"Charis"
	"Stray"
	"Eaven"
	"Spec"
	"Flo"
	"Devi"
	"Lloial"
	"Lite"
	"Gallo"
	"Aide"
	"Remane"
	"Aener"
	"Perris"
	"Guya"
	"Spryte"
	"Celeste"
	"Ellis"
	"Ora"
	"Faith"
	"Elyse"
];

::Const.Strings.GhostTitles <- [
	"the Welcome Eyes",
	"the Grim Templar",
	"the Sobbing Kid",
	"the Forest Sentinel",
	"the Invited Necromancer",
	"the Wandering Wraith",
	"the Malevolent Squire",
	"the Laughing Wraith",
	"the Roaming Kid",
	"the Bloody Appearance",
	"the White Phantom",
	"the Marching Templar",
	"the Hostile Spirit",
	"the Sleeping Reaper",
	"the Midnight Soul",
	//"the Violent Doctor",
	//"the Thin Cook",
	"the Wild Protector",
	"the Stalking Soul",
	//"the Grim Force",
	"the Jolly Wraith",
	"the Shy Ghost",
	"the Shapeless Phantom",
	"the Forest Man",
	"the Bloody Prisoner",
	"the Forest Shade",
	"the Howling Shade",
	"the Wicked Phantom",
	"the Running Nightwatch",
	"the Abandoned Soul",
	"the Sleeping Knight",
	"the Wicked Servant",
	"the Weeping Necromancer",
	"the Shrieking Witch",
];

::Const.Strings.BansheeNames <- [
	"Angy",
	"Damia",
	"Mindy",
	"Temprence",
	"Azure",
	"Misty",
	"Guardia",
	"Natura",
	"Kendel",
	"Damya",
	"Essence",
	"Celeste",
	"Carisma",
	"Mortia",
	"Vissi",
	"Mallory",
	"Aurabelle",
	"Karmay",
	"Vexa",
	"Dove",
	"Blesse",
	"Dwelle",
	"Exme",
	"Auriel",
	"Zoe",
	"Chasity",
	"Eterna",
	"Aure",
	"Angelica",
	"Via",
	"Erie",
	"Mortitia",
	"Shay",
	"Ondine",
	"Lucy",
	"Auralee",
	"Topia",
];

::Const.Strings.BansheeTitles <- [
	"the Ignored Widow",
	"the Whining Maid",
	"the Dark Apparition",
	"the Sniveling Priestess",
	"the Humming Banshee",
	"the Wandering Matron",
	"the Grim Daughter",
	"the Waving Lover",
	"the Whimpering Bridesmaid",
	"the Sorrowing Angel",
	"the Torment Soul",
	"the Agony Dame",
	"the Sinister Specter",
	"the Yelling Spirit",
	"the Blaring Girl",
	"the Vexed Damsel",
	"the Warped Priestess",
	"the Lamenting Lover",
	"the Ivory Angel",
	"the Tortured Aunt",
	"the Abandoned Banshee",
	"the Roaming Dame",
	"the Enraged Woman",
	"the Grievous Mother",
	"the Heartrending Matriarch",
	"the Lone Fiancee",
	"the Frail Bride",
	"the Lamenting Matron",
	"the Broken Aunt",
	"the Humming Spirit",
	"the Bawling Lover",
	"the Vexed Woman",
	"the Wicked Mother",
	"the Dire Spirit",
	"the Mewling Child",
	"the Haunted Maid",
	"the Tormented Bride",
	"the Faded Matriarch",
	"the Fading Apparition",
	"the Grievous Maiden",
	"the Screeching Youth",
	"the Mournful Apparition",
	"the Slivery Maiden",
	"the Mourning Gal",
	"the Tortured Aunt",
	"the Seeking Youth",
	"the Waving Lady",
	"the Mad Bride",
	"the Yelping Maiden",
	"the Skeletal Angel",
	"the Wandering Dame",
];

::Const.Strings.HexeNames <- [
	"Marie Shadowwalker",
	"Regina Vexx",
	"Isis Cloven",
	"Carlyn Wolf",
	"Valkyrie Tenebris",
	"Estrella Caligari",
	"Maria Quinn",
	"Helen Le Torneau",
	"Evanore Rathmore",
	"Dorothy Panther",
	"Sally Drabek",
	"Lilac Blankley",
	"Opal Shade",
	"Minerva Tombend",
	"Fern Shadowend",
	"Leona Grimsbane",
	"Christine Hart",
	"Dahlia Black",
	"Agate Magnus",
	"Destiny Duke",
	"Rosita Skinner",
	"Jemma Caligari",
	"Anastasia Hallewell",
	"Devi Riddle",
	"Ailey Crimson",
	"Glenda Lobo",
	"Wihnhilda Murik",
	"Agate Tombend",
	"Angelica Blankley",
	"Nissa Dukes",
	"Azura Scarletwound",
	"Odessa Stocker",
	"Edna Latimer",
	"Fay Void",
	"Athena Dukes",
	"Alecto Wood",
	"Marilla Delarosa",
	"Albertine Graves",
	"Hyacinth De Vil",
	"Kerrigan Malum",
	"Bernadette Raven",
	"Piper Woods",
	"Deville Blankley",
	"Farina Autumn",
	"Paige Crowe",
	"Bethy Rathmore",
	"Opalina Dread",
	"Starla Moriarty",
	"Meadow Cloven",
];

::Const.Strings.GoblinNames.extend([
	"Nagat"
	"Gob"
	"Idrut"
	"Vos"
	"Dachus"
	"Moldear"
	"Bearbite"
	"Leechhead"
	"Toadwart"
	"Mite"
	"Stegg"
	"Rab"
	"Hagerk"
	"Allu"
	"Magg"
	"Mule"
	"Murkteeth"
	"Strangegut"
	"Stinkknuckles"
	"Stublegs"
	"Kradgis"
	"Creg"
	"Crab"
	"Tot"
	"Krelluk"
	"Snoteye"
	"Sickcheek"
	"Gnat"
	"Grubeyes"
	"Deviant"
	"Vrograb"
	"Stib"
	"Cedgit"
	"Puggog"
	"Cigdegg"
	"Shrillchin"
	"Moldbrain"
	"Peon"
	"Grimchin"
	"Chickenbrain"
]);

::Const.Strings.OrcNames <- [
	"Ragzog",
	"Krauzzur",
	"Kruzzerg",
	"Shogzo",
	"Begraug",
	"Olcmeth",
	"Azgig",
	"Aurzadh",
	"Uzad",
	"Ordodh",
	"Sushni",
	"Bigzugh",
	"Crethrodh",
	"Belgag",
	"Kulcmir",
	"Ahad",
	"Addakh",
	"Auzagh",
	"Ogit",
	"Authra",
	"Girduc",
	"Draddath",
	"Bifdif",
	"Srozrirg",
	"Baucrat",
	"Uzboc",
	"Ogli",
	"Ugzorg",
	"Aurdet",
	"Auddugh",
	"Crozugh",
	"Cezbau",
	"Ghagze",
	"Ghulgi",
	"Dulgef",
	"Urcir",
	"Ufthagh",
	"Aglal",
	"Orcag",
	"Ugbokh",
	"Cocdaud",
	"Graulcmakh",
	"Laddish",
	"Kredbac",
	"Drurgir",
	"Ogbid",
	"Ashnaugh",
	"Ogderg",
	"Aggauc",
	"Urgaut",
	"Ghozzut",
	"Ghelcmo",
	"Shilgal",
	"Shoddish",
	"Locbakh",
	"Ofdo",
	"Odbid",
	"Acdekh",
	"Aldedh",
	"Audbu",
];

::Const.Strings.UnholdNames <- [
	"Graarorn",
	"Erkun",
	"Emnorn",
	"Rhunzern",
	"Trunmart",
	"Threnmur",
	"Valkar",
	"Struztort",
	"Uzron",
	"Vokteror",
	"Velzurt",
	"Galzarn",
	"Stragrundurn",
	"Rezrarn",
	"Strazdas",
	"Zoktos",
	"Zaaltur",
	"Momnur",
	"Vurdas",
	"Makssur",
	"Sulles",
	"Zrostem",
	"Veksum",
	"Trozuthart",
	"Voktes",
	"Ozdaun",
	"Hennern",
	"Emnert",
	"Zordurt",
	"Olar",
	"Soztauj",
	"Vuzdem",
	"Skolus",
	"Skortert",
	"Egnum",
	"Ontam",
	"Omner",
	"Thamnort",
	"Gurton",
	"Velmarn",
	"Zagron",
	"Rhelzen",
	"Karom",
	"Strenzunturn",
	"Kanzort",
	"Monnum",
	"Gagnorn",
	"Truzun",
	"Ugrarn",
	"Traltar",
	"Hulkaeuj",
	"Vemnortun",
	"Ertort",
	"Skoluj",
	"Stralkes",
	"Keles",
	"Astern",
	"Trolzam",
	"Thauzdoj",
	"Raullus",
];

::Const.Strings.WolfNames <- [
	"Asbas",
	"Ilduk",
	"Nourzim",
	"Daoldrim",
	"Toldil",
	"Adram",
	"Lendim",
	"Dinzek",
	"Umkil",
	"Tounzox",
	"Aoznik",
	"Zuzli",
	"Ukris",
	"Guznus",
	"Ognan",
	"Ualdim",
	"Malguk",
	"Huarbol",
	"Lebrul",
	"Laugrik",
	"Lunzak",
	"Uknim",
	"Delkok",
	"Luarbak",
	"Erdak",
	"Vaundil",
	"Tervux",
	"Agnik",
	"Dimdrox",
	"Haulgra",
	"Lorzul",
	"Negrek",
	"Galdex",
	"Aogran",
	"Zalka",
	"Nuamkim",
	"Zomkan",
	"Lalgre",
	"Migdik",
	"Zuaklin",
	"Liskal",
	"Zuznum",
	"Nouslas",
	"Zignok",
	"Tikra",
	"Lervux",
	"Zuaklum",
	"Gumkas",
	"Laorzas",
	"Duslim",
	"Norda",
	"Mazli",
	"Laograx",
	"Zigrak",
	"Voumri",
	"Umkax",
	"Zoclo",
	"Arvin",
	"Luagra",
	"Oumrul",
	"Diklol",
	"Turdak",
	"Tenzis",
	"Arzel",
	"Takdok",
	"Eldil",
	"Dalgul",
	"Vulgrol",
	"Omkek",
	"Anguk",
	"Ekdux",
	"Naugduk",
	"Labrak",
	"Abram",
	"Maczu",
	"Vaolgrix",
	"Tesbum",
	"Maskox",
	"Oudres",
	"Tekrun",
];

::Const.Strings.NachoNames <- [
	"Bic",
	"Khad",
	"Rog",
	"Khotzoz",
	"Amgac",
	"Khozlaug",
	"Cliffdribbler",
	"Banemark",
	"Bonemuncher",
	"Slimebrow",
	"Khauc",
	"Rok",
	"Ruc",
	"Baldog",
	"Gikiz",
	"Vaskrot",
	"Cursebane",
	"Iceguzzler",
	"Grimlimb",
	"Goomaw",
	"Vog",
	"Zod",
	"Kox",
	"Oknug",
	"Untit",
	"Ummag",
	"Snowclaw",
	"Emberrunner",
	"Earthrunner",
	"Ironchewer",
	"Khag",
	"Khox",
	"Chot",
	"Vaqux",
	"Rablod",
	"Bikvag",
	"Darkwatcher",
	"Puscrown",
	"Stormchewer",
	"Chainbrewer",
	"Roq",
	"Zog",
	"Gat",
	"Chikvac",
	"Oskrux",
	"Osgout",
	"Filthbasher",
	"Dirtsnarl",
	"Gorestuffer",
	"Gooface",
	"Bux",
	"Rig",
	"Chok",
	"Kholgrot",
	"Vanok",
	"Uktrat",
	"Forgesorrow",
	"Darksworn",
	"Flameslobber",
	"Sludgeripper",
];

::Const.Strings.SpiderNames <- [
	"Kreciq",
	"Qix\'ab",
	"Rouqzis",
	"Kriqed",
	"Assirriq",
	"Rartaq",
	"Qaviqo",
	"Kraqad",
	"Keqrit",
	"Qhalra",
	"Sriazikib",
	"Qartus",
	"Zhaqak\'ror",
	"Qhiantu",
	"Yirrad",
	"Rocur",
	"Srark\'as",
	"Zhek\'sid",
	"Qraarricheeb",
	"Khaquntai",
	"Irernaib",
	"Sriq\'teke",
	"Sassox",
	"Szisiq",
	"Zhosniq",
	"Qrok\'zud",
	"Choqtu",
	"Rocos",
	"Zhaakuced",
	"Civus",
	"Xousri",
	"Qen\'qus",
	"Szakzor",
	"Cek\'ra",
	"Lerox",
	"Krakzoq",
	"Qantet",
	"Szoq\'zivoq",
	"Zhek\'zax",
	"Aqizra",
	"Caiva",
	"Charilli",
	"Khavur",
	"Renteseh",
	"Rer\'oh",
	"Qhevah",
	"Szeecur",
	"Sikuh",
	"Qher\'aq",
	"Lat\'o",
	"Loroqaid",
	"Qir\'eq",
	"Qhasniq",
	"Khirti",
	"Qisod",
	"Yallur",
	"Qhaizes",
	"Yezsa",
	"Chiriq",
	"Zhivi",
	"Zasur",
	"At\'i",
	"Zhirzasa",
	"Zhisorzal",
	"Chen\'qis",
	"Lan\'qiel",
	"Sezier",
	"Zivoh",
	"Relli",
	"Qhereezed",
];

::Const.Strings.SchratNames <- [
	"Cypresstrunk",
	"Poplarblossom",
	"Sprucebark",
	"Locustherb",
	"Wiselarch",
	"Larchcovert",
	"Pineshadow",
	"Yewbrow",
	"Oakfury",
	"Treeburn",
	"Pygmyash",
	"Silentbeard",
	"Weepingoak",
	"Mildfir",
	"Weepinglocust",
	"Ashgrowl",
	"Acorneye",
	"Alderpaw",
	"Barecherry",
	"Elmroar",
	"Mellowleg",
	"Spruceburn",
	"Willowwood",
	"Algalwillow",
	"Denseelm",
	"Aldertrunk",
	"Tainttrunk",
	"Burnedspruce",
	"Willowgrowl",
	"Pinetooth",
	"Elmburn",
	"Cunningtendril",
	"Treebrow",
	"Pineshade",
	"Thistlehowl",
	"Beechburn",
	"Sprucetwig",
	"Summerelm",
	"Poplarscar",
	"Tenderlocust",
	"Mildyew",
	"Walnutlimb",
	"Beechhusk",
	"Poplarleaf",
	"Scrubash",
];

::Const.Strings.LindwurmNames <- [
	"Gaho",
	"Ghekhun",
	"Verga",
	"Messo",
	"Ergaris",
	"Koveka",
	"Geriammoj",
	"Memmona",
	"Jhauguhshouz",
	"Eruszin",
	"Zozzu",
	"Zrezi",
	"Zrihshu",
	"Zhukash",
	"Jorineh",
	"Nremzaves",
	"Zugussi",
	"Zhikachu",
	"Iamuhjoush",
	"Ngunara",
	"Akhush",
	"Chuve",
	"Jhardih",
	"Mraissuh",
	"Ennizi",
	"Khasshekai",
	"Uravi",
	"Zrezzouron",
	"Mranengua",
	"Viraiga",
	"Jhuvou",
	"Mgukkeh",
	"Zekas",
	"Nraeka",
	"Mozukkaij",
	"Ugzozou",
	"Zuagunan",
	"Zhiaziveh",
	"Maergumehs",
	"Nirounkan",
	"Zimo",
	"Ghainnaz",
	"Khizaz",
	"Chozzihs",
	"Aurgino",
	"Kuzkenu",
	"Jhogini",
	"Kaennumzij",
	"Mikenohz",
	"Nrezorosh",
	"Ngunua",
	"Mrisshis",
	"Ogehs",
	"Ikhohs",
	"Jhauzogo",
	"Zaishgouri",
	"Chonuachohz",
	"Ghemmuzshai",
	"Mrehazshai",
	"Zhogiki",
];

::Const.Strings.SerpentNames <- [
	"Thyxishae",
	"Castiphelia",
	"Chalithea",
	"Isesis",
	"Thronea",
	"Thosolphi",
	"Sylphiphaeia",
	"Messethis",
	"Pixishia",
	"Thespophai",
	"Phalaemios",
	"Xenosyne",
	"Parthobus",
	"Typhothius",
	"Kosalus",
	"Anchastos",
	"Alcelaus",
	"Agathoneus",
	"Dionysaestus",
	"Casoneus",
	"Eusix",
	"Xenas",
	"Heristhus",
	"Iphicrastus",
	"Caesixus",
	"Sotus",
	"Isocritus",
	"Phrixous",
	"Demophyx",
	"Achererus",
	"Meniphymes",
	"Galixiche",
	"Theleleia",
	"Acoseila",
	"Amathissis",
	"Sagaxise",
	"Olithanthe",
	"Olitheshi",
	"Aphisia",
	"Saphiphoia",
	"Savareris",
	"Mathessei",
	"Hyseithe",
	"Galixeasi",
	"Amathiphise",
	"Bathithea",
	"Prosenis",
	"Mystice",
	"Pasose",
	"Lithusi",
	"Sinesi",
	"Lephaxise",
	"Selanise",
	"Axiphisei",
	"Thalalise",
	"Sagethia",
	"Phalalphia",
	"Thanohsa",
	"Chalertes",
	"Nethithea",
];

::Const.Strings.BearNames <- [
	"Marley",
	"Osborn",
	"Uther",
	"Ursinus",
	"Scoot",
	"Bern",
	"Frankie",
	"Tatty",
	"Uther",
	"Doris",
	"Bernadette",
	"Bubbles",
	"Banjo",
	"Averi",
	"Hagar",
	"Twinky",
	"Jane",
	"Grumpy",
	"Myr",
	"Osborne",
	"Basil",
	"Beirne",
	"Mahon",
	"Sugar",
	"Uzumati",
	"Billie",
	"Orsino",
	"Torben",
	"Vemados",
	"Teddy",
];

::Const.Strings.KrakenNamesOnly <- [
	"Ogg-Sattoth",
	"Kha-Athlu",
	"Shaggaruth",
	"Gla-Oth",
	"Gu-Shogg",
	"Chtan-Nahitil",
	"Xa-Shutar",
	"Thohochoth",
	"Naccorath",
	"Xapocathlu"
];

::Const.Strings.KrakenTitlesOnly <- [
	"the Grand Devourer",
	"the All-Ender",
	"the Unending",
	"the Endless Maw",
	"the Thousand-Armed Thresher",
	"the Gorger of All",
	"the Eater of Worlds",
	"the All-Ender",
	"the Eternal",
	"the All-Reaching"
];

// ---------------------------------------------------------------------------
// Perk names and descriptions
// ---------------------------------------------------------------------------
// name
// hexe charm specialized
::Const.Strings.PerkName.NggHCharmEnemySpider <- "Enthralled Beast - Arachnids";
::Const.Strings.PerkName.NggHCharmEnemyDirewolf <- "Enthralled Beast - Carnivorans";
::Const.Strings.PerkName.NggHCharmEnemyAlp <- "Enthralled Beast - Alps";
::Const.Strings.PerkName.NggHCharmEnemyGhoul <- "Enthralled Beast - Nachzehrers";
::Const.Strings.PerkName.NggHCharmEnemyUnhold <- "Enthralled Beast - Unholds";
::Const.Strings.PerkName.NggHCharmEnemySchrat <- "Enthralled Beast - Schrats";
::Const.Strings.PerkName.NggHCharmEnemyLindwurm <- "Enthralled Beast - Lindwurms";
::Const.Strings.PerkName.NggHCharmEnemyBasilisk <- "Enthralled Beast - Basilisks";
::Const.Strings.PerkName.NggHCharmEnemyOrk <- "Captive Brute - Orks";
::Const.Strings.PerkName.NggHCharmEnemyGoblin <- "Captive Trickter - Goblins";
// hexe charm basic
::Const.Strings.PerkName.NggHCharmBasic <- "Charm 101";
::Const.Strings.PerkName.NggHCharmWords <- "Lustful Words";
::Const.Strings.PerkName.NggHCharmAppearance <- "Seductive Appearance";
::Const.Strings.PerkName.NggHCharmSpec <- "Charm Mastery";
::Const.Strings.PerkName.NggHCharmNudist <- "Nudist";
// hexe hex
::Const.Strings.PerkName.NggHHexHexer <- "Hexer";
::Const.Strings.PerkName.NggHHexMastery <- "Hex Mastery";
::Const.Strings.PerkName.NggHHexSharePain <- "Share The Pain";
::Const.Strings.PerkName.NggHHexSuffering <- "Hex of Suffering";
::Const.Strings.PerkName.NggHHexWeakening <- "Hex of Weakening";
::Const.Strings.PerkName.NggHHexVulnerability <- "Hex of Vulnerability";
::Const.Strings.PerkName.NggHHexMisfortune <- "Hex of Misfortune";
// hexe bdsm
::Const.Strings.PerkName.NggH_BDSM_WhipLash <- "Whip Lash";
::Const.Strings.PerkName.NggH_BDSM_WhipMastery <- "Whip Mastery";
::Const.Strings.PerkName.NggH_BDSM_MaskOn <- "Mask On";
::Const.Strings.PerkName.NggH_BDSM_Bondage <- "Let\'s Play Bondage";
::Const.Strings.PerkName.NggH_BDSM_WhipPunish <- "Bad Boys Must Be Punished";
::Const.Strings.PerkName.NggH_BDSM_WhipLove <- "Love Is Pain";
::Const.Strings.PerkName.NggH_BDSM_DommyMommy <- "Dominant Demeanor";
// luft
::Const.Strings.PerkName.NggHLuftPattingSpec <- "Petting Mastery";
::Const.Strings.PerkName.NggHLuftUnholyFruits <- "Naughty Luft";
::Const.Strings.PerkName.NggHLuftInnocentLook <- "Innocent Face";
::Const.Strings.PerkName.NggHLuftGhoulBeauty <- "Ghoulish Beauty";
//For unique beast perks
// spider eggs
::Const.Strings.PerkName.NggHEggBreedingMachine <- "Breeding Machine";
::Const.Strings.PerkName.NggHEggInherit <- "Inheritance";
::Const.Strings.PerkName.NggHEggNaturalSelection <- "Natural Selection";
::Const.Strings.PerkName.NggHEggAttachSpider <- "I Need a Lift";
// spider
::Const.Strings.PerkName.NggH_Spider_Bite <- "Puncturing Bite";
::Const.Strings.PerkName.NggH_Spider_Venom <- "Poison Mastery";
::Const.Strings.PerkName.NggH_Spider_Web <- "Weave Web Mastery";
::Const.Strings.PerkName.NggH_Spider_ToughCarapace <- "Harden Carapace";
// basilisk
::Const.Strings.PerkName.NggH_Basilisk_AimTheHead <- "Aim For The Head";
::Const.Strings.PerkName.NggH_Basilisk_ParalysingPoison <- "Paralysing Poison";
::Const.Strings.PerkName.NggH_Basilisk_Preening <- "Preening";
::Const.Strings.PerkName.NggH_Basilisk_Stomp <- "Stomp";
// serpent
::Const.Strings.PerkName.NggHSerpentBite <- "Gorge";
::Const.Strings.PerkName.NggHSerpentDrag <- "Constricting Grip";
::Const.Strings.PerkName.NggHSerpentVenom <- "Venom Gland";
::Const.Strings.PerkName.NggHSerpentGiant <- "Oversized Snake";
// hyena
::Const.Strings.PerkName.NggHHyenaBite <- "Meat-Tearing Bite";
// wolf
::Const.Strings.PerkName.NggHWolfBite <- "Strong Canine Jaw";
::Const.Strings.PerkName.NggHWolfThickHide <- "Thick Fur";
::Const.Strings.PerkName.NggHWolfEnrage <- "Overwhelm Your Prey";
::Const.Strings.PerkName.NggHWolfRabies <- "Rabies";
// alp
::Const.Strings.PerkName.NggHAlpNightmareSpec <- "Dream Eater";
::Const.Strings.PerkName.NggHAlpSleepSpec <- "Overslept";
::Const.Strings.PerkName.NggHAlpAfterWake <- "Horrified Wake Up";
::Const.Strings.PerkName.NggHAlpAfterimage <- "Afterimage";
::Const.Strings.PerkName.NggHAlpLivingNightmare <- "Living Nightmare";
::Const.Strings.PerkName.NggHAlpMindBreak <- "Mind Break";
// demon alp
::Const.Strings.PerkName.NggHAlpControlFlame <- "Fire Bender";
::Const.Strings.PerkName.NggHAlpFieceFlame <- "Scorch";
::Const.Strings.PerkName.NggHAlpHellishFlame <- "Inferno";
::Const.Strings.PerkName.NggHAlpShadowCopy <- "Shadow Copy";
// nacho
::Const.Strings.PerkName.NggHNacho <- "Ghoul";
::Const.Strings.PerkName.NggHNachoEat <- "Strengthening Meal";
::Const.Strings.PerkName.NggHNachoFrenzy <- "Frenzy";
::Const.Strings.PerkName.NggHNachoVomit <- "Throw Up";
::Const.Strings.PerkName.NggHNachoBigTummy <- "Big Tummy";
::Const.Strings.PerkName.NggHNachoScavenger <- "Scavenger";
// unhold
::Const.Strings.PerkName.NggH_Unhold_Grapple <- "Grappling";
::Const.Strings.PerkName.NggH_Unhold_UnarmedAttack <- "Hand-to-Hand Attack";
::Const.Strings.PerkName.NggH_Unhold_UnarmedTraining <- "Unarmed Training";
::Const.Strings.PerkName.NggH_Unhold_SpecFists <- "Unarmed Mastery";
::Const.Strings.PerkName.NggH_Unhold_Fling <- "Forceful Throw";
// schrat
::Const.Strings.PerkName.NggHSchratShield <- "Grow Shield Mastery";
::Const.Strings.PerkName.NggHSchratSapling <- "Obedient Sapling";
::Const.Strings.PerkName.NggHSchratUproot <- "Strong Root";
::Const.Strings.PerkName.NggHSchratUprootAoE <- "Shatter The Earth";
// lindwurm
::Const.Strings.PerkName.NggHLindwurmAcid <- "Spit Acidic Blood";
::Const.Strings.PerkName.NggHLindwurmIntimidate <- "Intimidate";
::Const.Strings.PerkName.NggHLindwurmBody <- "Powerful Constitution";
// kraken
::Const.Strings.PerkName.NggHKrakenBite <- "Rupturing Bite";
::Const.Strings.PerkName.NggHKrakenDevour <- "Insatiable Hunger";
::Const.Strings.PerkName.NggHKrakenEnsnare <- "Bone Shattering Grip";
::Const.Strings.PerkName.NggHKrakenMove <- "Slippery Tentacle";
::Const.Strings.PerkName.NggHKrakenSwing <- "Sweep";
::Const.Strings.PerkName.NggHKrakenTentacle <- "Rubbering Skin";
// mounting
::Const.Strings.PerkName.NggHGoblinMountTraining <- "Mount Training";
::Const.Strings.PerkName.NggHGoblinMountedArchery <- "Mounted Archery";
::Const.Strings.PerkName.NggHGoblinMountedCharge <- ::Const.Strings.PerkName.LegendHorseCharge;
// ghost
::Const.Strings.PerkName.NggHGhostGhastlyTouch <- "Death Touch";
::Const.Strings.PerkName.NggHGhostSpectralBody <- "Shapeless Phantom";
::Const.Strings.PerkName.NggHGhostVanish <- "Vanish";
::Const.Strings.PerkName.NggHGhostPhase <- "Phase Through";
::Const.Strings.PerkName.NggHGhostSoulEater <- "Soul Eater";
// misc
::Const.Strings.PerkName.NggHMiscLineBreaker <- "Line Breaker";
::Const.Strings.PerkName.NggHMiscChampion <- "The Champion";
::Const.Strings.PerkName.NggHMiscDaytime <- "Endure The Light";
::Const.Strings.PerkName.NggHMiscNighttime <- "Nocturnal";
::Const.Strings.PerkName.NggHMiscFairGame <- "Fair Game";
// simp
::Const.Strings.PerkName.NggH_Simp_NoFoodOnlyLove <- "Love Is All I Need";
::Const.Strings.PerkName.NggH_Simp_Bodyguard <- "Protect My Queen";
::Const.Strings.PerkName.NggH_Simp_UndyingLove <- "Undying Love";
::Const.Strings.PerkName.NggH_Simp_LevelUp <- "Forever A Simp";

//-------------
// description
// hexe charm specialized
::Const.Strings.PerkDescription.NggHCharmEnemySpider <- @"
The creepy crawlies in the depths of the forest would make fine servants and soldiers.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Webknecht and Webknecht Cluster.

• Satisfies one of the two conditions to permanently charm a Redback Webknecht.

• Grants immunity to being [color=%status%]Rooted[/color] by nets, webs or grasping vines.
";

::Const.Strings.PerkDescription.NggHCharmEnemyDirewolf <- @"
Who wouldn't want a five foot tall pet dog? Nothing beats watching it maul the fools who dare to make an enemy of you.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Direwolf, Hyena and Bear.

• Satisfies one of the two conditions to permanently charm a White Direwolf.

• Gain [color=%positive%]+8%[/color] Initiative and build up [color=%negative%]2[/color] less Fatigue for each tile travelled.
";

::Const.Strings.PerkDescription.NggHCharmEnemyAlp <- @"
Dream eaters or nightmare callers, such creatures should serve a beauty like you.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Alp.

• Satisfies one of the two conditions to permanently charm a Demon Alp.

• Gain [color=%positive%]+15[/color] Resolve at morale checks against fear, panic or mind control effects.

• [color=%skill%]Sleep[/color] gains [color=%positive%]+10%[/color] chance to put a target to sleep.
";

::Const.Strings.PerkDescription.NggHCharmEnemyGhoul <- @"
Hungry monkeys, or big starving gorillas, probably make nice exotic pets.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Nachzehrer.

• Satisfies one of the two conditions to permanently charm a Skin Ghoul.

• Gain [color=%positive%]+10%[/color] Hitpoints.

• Gain [color=%positive%]+5%[/color] Initiative.
";

::Const.Strings.PerkDescription.NggHCharmEnemyUnhold <- @"
Giants that dwarf even the tallest orc. Mighty creatures like these belong at your side as bodyguards.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Unhold, Frost Unhold, Swamp Unhold and Armored Unhold.

• Satisfies one of the two conditions to permanently charm a Rock Unhold.

• Gain [color=%positive%]+10%[/color] Maximum Fatigue.

• Gain [color=%positive%]+15%[/color] Hitpoints.
";

::Const.Strings.PerkDescription.NggHCharmEnemySchrat <- @"
Sentient ancient trees seen as guardians of the forest. Having them guard you instead seems more appropriate!

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Schrat.

• Satisfies one of the two conditions to permanently charm a Heartwood Schrat.

• Gain [color=%positive%]+5[/color] Melee Defense and Ranged Defense.

• Damage taken is reduced by [color=%positive%]10%[/color]. Does not affect damage from mental attacks or status effects.
";

::Const.Strings.PerkDescription.NggHCharmEnemyLindwurm <- @"
Some say they are giant serpents, others call them dragons. Either way they are fearsome beasts with acidic blood and towering bodies. Imagine having one under your command.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Lindwurm and Serpent.

• Satisfies one of the two conditions to permanently charm a Stollwurm.

• Reduces the Resolve of any opponent engaged in melee by an amount equal to [color=%positive%]10%[/color] of your current Resolve.
";

::Const.Strings.PerkDescription.NggHCharmEnemyBasilisk <- @"
Feathered, scaled and ill-tempered, basilisks strike at the head with a beak that cracks helmets. A flock that heeds your call is a fearsome thing.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Basilisk Drone.

• Satisfies one of the two conditions to permanently charm a Basilisk Sentry.

• Gain [color=%positive%]+5%[/color] chance to hit the head.
";

::Const.Strings.PerkDescription.NggHCharmEnemyOrk <- @"
Warriors with a physical strength no human can match. Such brute strength should fight for your cause.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Orc Berserker, Orc Warrior and Orc Elite.

• Satisfies one of the two conditions to permanently charm an Orc Warlord or Orc Behemoth.

• Your Initiative is only reduced by [color=%positive%]50%[/color] of your accumulated Fatigue, instead of all of it.
";

::Const.Strings.PerkDescription.NggHCharmEnemyGoblin <- @"
Goblins might be small and weak, but they have plenty of tricks up their sleeves. Such cunning creatures are good for certain jobs.

[color=%passive%][u]Passive:[/u][/color]
• Allows you to permanently charm Goblin Overseer and Goblin Shaman.

• Grants immunity to being [color=%status%]Overwhelmed[/color].

• Gain [color=%positive%]+10[/color] Ranged Defense.
";
// hexe charm base
::Const.Strings.PerkDescription.NggHCharmBasic <- @"
Learn the basics of stealing hearts. Lesson one: with a good pair of ripe, juicy pears, men will fall for your charm.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Charm[/color] and [color=%skill%]Captive Charm[/color] gain an additional [color=%positive%]5%[/color] chance to charm.

• Grants [color=%positive%]+10%[/color] barter skill, increasing sell prices, reducing buy prices and increasing pay for delivery contracts.
";

::Const.Strings.PerkDescription.NggHCharmWords <- @"
Enchanted words that can wake up any sleeping snake down below.

[color=%passive%][u]Passive:[/u][/color]
• Expands your charm capability to affect stronger humans, such as Knights, Sergeants, Officers, Nomad Leaders, Bandit Leaders, Barbarian Chosen and more.

• Gain [color=%positive%]+5%[/color] Resolve.

• Gain [color=%positive%]+5%[/color] Maximum Fatigue.
";

::Const.Strings.PerkDescription.NggHCharmAppearance <- @"
A gorgeous appearance that no man can resist. How can such beauty exist?

[color=%passive%][u]Passive:[/u][/color]
• Allows you to charm Swordmaster, Blade Dancer, Master Archer, Desert Stalker, Hedge Knight, Nomad Executioner, Barbarian King and Bandit Warlord.

• Increases the duration of [color=%status%]Charmed[/color] by [color=%positive%]1[/color] turn. This bonus duration cannot be reduced by the [color=%perk%]Resilient[/color] perk.
";

::Const.Strings.PerkDescription.NggHCharmSpec <- @"
Master the art of capturing hearts. Don't you want a dommy mommy? C'mere! Let mommy comfort you!

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Charm[/color] and [color=%skill%]Captive Charm[/color] gain an additional [color=%positive%]10%[/color] chance to charm.

• Allows you to permanently charm Champion enemies.

• Satisfies the last condition to permanently charm Orc Warlords, Orc Behemoths and Legendary beasts.
";

::Const.Strings.PerkDescription.NggHCharmNudist <- @"
A real slut doesn't need clothes.

[color=%passive%][u]Passive:[/u][/color]
• While wearing neither body armor nor a helmet, gain another stack of [color=%perk%]Nimble[/color].

• While wearing neither body armor nor a helmet, [color=%skill%]Charm[/color] and [color=%skill%]Captive Charm[/color] gain an additional [color=%positive%]5%[/color] chance to charm.
";
// hexe hex
::Const.Strings.PerkDescription.NggHHexHexer <- @"
You have no idea how much power a hexer holds over their curses.

[color=%passive%][u]Passive:[/u][/color]
• When attacking a target affected by [color=%status%]Hex[/color], deal [color=%positive%]+33%[/color] damage.

• When attacking a target affected by [color=%status%]Hex[/color], gain [color=%positive%]+5%[/color] chance to hit.
";

::Const.Strings.PerkDescription.NggHHexMastery <- @"
Master the art of hexing. Your ability to curse someone has never been this good.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Hex[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Hex[/color] costs [color=%negative%]1[/color] less AP while you are [color=%status%]Protected by a Hex[/color].

• Gain [color=%positive%]+5%[/color] Experience.
";

::Const.Strings.PerkDescription.NggHHexSharePain <- @"
No one should be in pain alone!

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Hex[/color] inflicts an additional [color=%status%]Hex[/color] on another random enemy within your vision.

• Once per round, damage from any source other than [color=%status%]Hex[/color] inflicted on one of your hexed targets is also inflicted on your other hexed targets. You are excluded.
";

::Const.Strings.PerkDescription.NggHHexSuffering <- @"
A curse that brings even greater suffering! Let them take on your burden.

[color=%passive%][u]Passive:[/u][/color]
• Upgrades [color=%skill%]Hex[/color] into [color=%skill%]Hex of Suffering[/color], which transfers certain negative status effects, such as [color=%status%]Bleeding[/color], [color=%status%]Poisoned[/color] and [color=%status%]Dazed[/color], to the hexed victim.

• Gain [color=%positive%]+18%[/color] Hitpoints.

[color=%negative%]You can only learn one perk from this perk group.[/color]
";

::Const.Strings.PerkDescription.NggHHexWeakening <- @"
A curse that leaves one weak and old.

[color=%passive%][u]Passive:[/u][/color]
• Upgrades [color=%skill%]Hex[/color] into [color=%skill%]Hex of Weakening[/color], which inflicts [color=%negative%]-40%[/color] damage, [color=%negative%]-33%[/color] Maximum Fatigue and [color=%negative%]-5[/color] Fatigue Recovery per turn on the hexed victim.

• Gain [color=%positive%]+14%[/color] Fatigue Recovery per turn.

[color=%negative%]You can only learn one perk from this perk group.[/color]
";

::Const.Strings.PerkDescription.NggHHexVulnerability <- @"
A curse that makes new wounds more severe than usual.

[color=%passive%][u]Passive:[/u][/color]
• Upgrades [color=%skill%]Hex[/color] into [color=%skill%]Hex of Vulnerability[/color], which inflicts [color=%negative%]+15%[/color] damage taken and [color=%negative%]-25%[/color] Initiative on the hexed victim.

• Hitpoint damage taken is reduced by [color=%positive%]5[/color].

• Armor damage taken is reduced by [color=%positive%]15[/color].

[color=%negative%]You can only learn one perk from this perk group.[/color]
";

::Const.Strings.PerkDescription.NggHHexMisfortune <- @"
A curse that brings bad luck.

[color=%passive%][u]Passive:[/u][/color]
• Upgrades [color=%skill%]Hex[/color] into [color=%skill%]Hex of Misfortune[/color], which inflicts [color=%negative%]-12%[/color] of total hit chance and [color=%negative%]-10%[/color] of total dodge chance on the hexed victim.

• Gain [color=%positive%]+10%[/color] chance for any attacker to need two successful attack rolls to hit you.

• Gain [color=%positive%]+10%[/color] chance for any negative morale check to need two successful rolls to affect you.

[color=%negative%]You can only learn one perk from this perk group.[/color]
";
// hexe bdsm
::Const.Strings.PerkDescription.NggH_BDSM_WhipLash <- @"
It's so fast you can hear the crack from afar. How can anyone dodge this?

[color=%passive%][u]Passive:[/u][/color]
• While wielding a whip, gain Melee Skill equal to [color=%positive%]20%[/color] of your current Initiative.

• While wielding a whip, [color=%skill%]Whip[/color] gains [color=%positive%]+15%[/color] damage and [color=%positive%]+6%[/color] armor penetration for each tile between you and the target.
";

::Const.Strings.PerkDescription.NggH_BDSM_WhipMastery <- @"
Master the whip to hit where it hurts the most.

[color=%passive%][u]Passive:[/u][/color]
• This perk also counts as [color=%perk%]Cleaver Mastery[/color].

• [color=%skill%]Whip[/color] and [color=%skill%]Flagellate[/color] gain [color=%positive%]+5%[/color] damage for each stack of [color=%status%]Bleeding[/color] on the target.

• Whip skills cost [color=%negative%]1[/color] less AP.
";

::Const.Strings.PerkDescription.NggH_BDSM_MaskOn <- @"
Dear! Is it kinky to put on a mask?

[color=%passive%][u]Passive:[/u][/color]
• While wearing headgear with at least [color=%negative%]-1[/color] Vision, gain [color=%positive%]+3%[/color] Resolve for each perk you have learned from this perk group, including this one.

• While wearing headgear with at least [color=%negative%]-1[/color] Vision, whip skills build up less Fatigue equal to the number of perks you have learned from this perk group, including this one.
";

::Const.Strings.PerkDescription.NggH_BDSM_Bondage <- @"
Trust me, dear! We'll have a fun time.

[color=%passive%][u]Passive:[/u][/color]
• Against an enemy trapped in a net, vines or web, [color=%skill%]Charm[/color] and [color=%skill%]Captive Charm[/color] gain [color=%positive%]+7%[/color] chance to charm.

• Against an enemy trapped in a net, vines or web, [color=%skill%]Whip[/color] and [color=%skill%]Flagellate[/color] gain [color=%positive%]+25%[/color] damage and [color=%positive%]+33%[/color] armor penetration.

• Against an enemy trapped in a net, vines or web, [color=%skill%]Disarm[/color] gains [color=%positive%]+12%[/color] chance to hit.
";

::Const.Strings.PerkDescription.NggH_BDSM_WhipPunish <- @"
Do as mommy says or you will be whipped.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Crack the Whip[/color] skill while wielding a whip. It has a range of [color=%positive%]3[/color] tiles and inflicts [color=%damage%]2[/color]-[color=%damage%]5[/color] damage that ignores armor.

• The targeted simp gains [color=%status%]Whipped[/color], increasing many of their stats for 2 rounds.

• Resets the targeted simp's morale to [color=%status%]Steady[/color] if it is currently lower.

• Costs [color=%negative%]4[/color] AP and [color=%negative%]15[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggH_BDSM_WhipLove <- @"
It's not abuse if they love it.

[color=%passive%][u]Passive:[/u][/color]
• Every hit with [color=%skill%]Whip[/color] and [color=%skill%]Flagellate[/color] puts a ""whipped"" counter on the target.

• [color=%skill%]Charm[/color] and [color=%skill%]Captive Charm[/color] gain [color=%positive%]+4%[/color] chance to charm for each ""whipped"" counter on the target, up to a maximum of [color=%positive%]20%[/color].

• [color=%skill%]Whip[/color] and [color=%skill%]Flagellate[/color] gain additional damage equal to [color=%positive%]12%[/color] of your current Resolve, up to a maximum of [color=%positive%]30[/color].
";

::Const.Strings.PerkDescription.NggH_BDSM_DommyMommy <- @"
Have I told you to stop? Don't stop until I say so. Now clean my feet properly with your mouth.

[color=%passive%][u]Passive:[/u][/color]
• Grants the [color=%perk%]Fearsome[/color] perk for free.

• [color=%skill%]Crack the Whip[/color] also improves your own morale.

• The bonuses of [color=%status%]Whipped[/color] from [color=%skill%]Crack the Whip[/color] are increased by [color=%positive%]3[/color].
";
// luft
::Const.Strings.PerkDescription.NggHLuftPattingSpec <- @"
Master the art of head pats. No head shall go unpatted.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Petting[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Petting[/color] deals [color=%positive%]50%[/color] more damage.

• [color=%skill%]Petting[/color] has a [color=%positive%]50%[/color] chance to [color=%status%]Distract[/color] the target.
";

::Const.Strings.PerkDescription.NggHLuftUnholyFruits <- @"
Luft has learned how to use his two unholy fruits for certain purposes.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Charm[/color] and [color=%skill%]Captive Charm[/color] gain an additional [color=%positive%]5%[/color] chance to charm.

• Grants [color=%positive%]+10%[/color] barter skill, increasing sell prices, reducing buy prices and increasing pay for delivery contracts.
";

::Const.Strings.PerkDescription.NggHLuftInnocentLook <- @"
Using his innocent, smol nacho looks to make humans think he's cute, so he can pet them once they lower their guard.

[color=%passive%][u]Passive:[/u][/color]
• Expands your charm capability to affect stronger humans, such as Knights, Sergeants, Officers, Nomad Leaders, Bandit Leaders, Barbarian Chosen and more.

• Gain [color=%positive%]+5%[/color] Resolve.

• Gain [color=%positive%]+5%[/color] Maximum Fatigue.
";

::Const.Strings.PerkDescription.NggHLuftGhoulBeauty <- @"
A charming ghoulish body that makes any perverted human fall in love with Luft. They like me! They love me! They let me pet them!

[color=%passive%][u]Passive:[/u][/color]
• Allows you to charm Swordmaster, Blade Dancer, Master Archer, Desert Stalker, Hedge Knight, Nomad Executioner, Barbarian King and Bandit Warlord.

• Increases the duration of [color=%status%]Charmed[/color] by [color=%positive%]1[/color] turn. This bonus duration cannot be reduced by the [color=%perk%]Resilient[/color] perk.
";
// egg
::Const.Strings.PerkDescription.NggHEggBreedingMachine <- @"
Master what you are good at: producing eggs. Not for eating, though!

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Hatch Egg[/color] and [color=%skill%]Hatch All Eggs[/color] build up [color=%negative%]25%[/color] less Fatigue.

• At the start of each turn, gain a [color=%positive%]10%[/color] chance to produce a free egg.
";

::Const.Strings.PerkDescription.NggHEggInherit <- @"
Like father, like son.

[color=%passive%][u]Passive:[/u][/color]
• Hatched spiderlings inherit most of your perks.
";

::Const.Strings.PerkDescription.NggHEggNaturalSelection <- @"
Let nature do its work.

[color=%passive%][u]Passive:[/u][/color]
• Hatched spiderlings have higher base stats than those hatched before them.
";

::Const.Strings.PerkDescription.NggHEggAttachSpider <- @"
It is sad not having legs, and wishing for a pair would be asking too much. At least you can ask your spider friends for a ride!

[color=%passive%][u]Passive:[/u][/color]
• Grants the ability to mount Webknechts and certain other creatures, such as Wardogs, Warhounds and Wolves.
";
// spider
::Const.Strings.PerkDescription.NggH_Spider_Bite <- @"
A powerful bite capable of puncturing the toughest and sturdiest armor.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Webknecht Bite[/color] and [color=%skill%]Redback Webknecht Bite[/color] build up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Webknecht Bite[/color] and [color=%skill%]Redback Webknecht Bite[/color] gain [color=%damage%]1[/color]-[color=%damage%]5[/color] damage.

• [color=%skill%]Webknecht Bite[/color] and [color=%skill%]Redback Webknecht Bite[/color] have an additional [color=%positive%]+15%[/color] of their damage ignore armor.

• [color=%skill%]Webknecht Bite[/color] and [color=%skill%]Redback Webknecht Bite[/color] have a [color=%positive%]25%[/color] chance to become a puncturing attack that completely ignores armor.
";

::Const.Strings.PerkDescription.NggH_Spider_Venom <- @"
An even deadlier venom. Your poor victims will surely die faster.

[color=%passive%][u]Passive:[/u][/color]
• [color=%status%]Poisoned[/color] inflicted by your bite lasts [color=%positive%]1[/color] more turn.

• [color=%status%]Redback Poisoned[/color] inflicted by your bite deals [color=%positive%]double[/color] damage per turn.

• Each stack of [color=%status%]Poisoned[/color] and [color=%status%]Redback Poisoned[/color] increases the target's Fatigue usage by [color=%positive%]5%[/color].

• [color=%skill%]Webknecht Bite[/color] and [color=%skill%]Redback Webknecht Bite[/color] gain [color=%positive%]2%[/color] damage for each stack of [color=%status%]Poisoned[/color] and [color=%status%]Redback Poisoned[/color] on the target.

• Deal [color=%positive%]10%[/color] more damage against undead.
";

::Const.Strings.PerkDescription.NggH_Spider_Web <- @"
Master the weaving of webs to make the strongest web with little effort.

[color=%passive%][u]Passive:[/u][/color]
• The less Fatigue you have accumulated, the harder it is for enemies to break free from your [color=%skill%]Weave Web[/color].

• [color=%skill%]Weave Web[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Weave Web[/color] has its cooldown reduced to [color=%positive%]1[/color] turn.
";

::Const.Strings.PerkDescription.NggH_Spider_ToughCarapace <- @"
Better than any plate armor.

[color=%passive%][u]Passive:[/u][/color]
• Take [color=%positive%]50%[/color] less damage to armor.

• Damage that ignores armor is reduced by [color=%positive%]33%[/color].
";
// serpent
::Const.Strings.PerkDescription.NggHSerpentBite <- @"
A lightning-fast strike that delivers a more powerful bite.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Serpent Bite[/color] costs only [color=%negative%]4[/color] AP.

• [color=%skill%]Serpent Bite[/color] gains [color=%damage%]8[/color]-[color=%damage%]15[/color] damage.

• [color=%skill%]Serpent Bite[/color] gains [color=%positive%]+15%[/color] effectiveness against armor.
";

::Const.Strings.PerkDescription.NggHSerpentDrag <- @"
With such strong muscles, any prey can easily be disabled in this unbreakable constriction.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Serpent Drag[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Serpent Drag[/color] gains [color=%positive%]+1[/color] range.

• [color=%skill%]Serpent Drag[/color] also deals [color=%damage%]5[/color]-[color=%damage%]15[/color] damage to the dragged target.
";

::Const.Strings.PerkDescription.NggHSerpentVenom <- @"
Evolve a venom gland to poison your prey. Deadly, but it doesn't last long.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Serpent Bite[/color] inflicts an additional [color=%damage%]20[/color] poison damage per turn.

• The [color=%status%]Poisoned[/color] effect inflicted by this perk only lasts for [color=%negative%]1[/color] turn.
";

::Const.Strings.PerkDescription.NggHSerpentGiant <- @"
What could be more terrifying than a big snake? A gigantic snake!

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Serpent Drag[/color] has a chance to [color=%status%]Disarm[/color] the dragged target based on your current Melee Skill.

• [color=%skill%]Serpent Drag[/color] can drag allies that are immune to knockback and grab.

• [color=%skill%]Serpent Drag[/color] deals [color=%damage%]+5[/color] damage to the dragged target.

• [color=%skill%]Serpent Bite[/color] gains [color=%positive%]+1[/color] range.
";
// hyena
::Const.Strings.PerkDescription.NggHHyenaBite <- @"
Razor-sharp fangs capable of leaving gruesome, bleeding wounds.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Hyena Bite[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Hyena Bite[/color] gains [color=%damage%]10[/color]-[color=%damage%]30[/color] damage.

• [color=%skill%]Hyena Bite[/color] gains [color=%positive%]+10%[/color] effectiveness against armor.

• [color=%status%]Bleeding[/color] inflicted by your bites deals [color=%positive%]5[/color] more damage.
";
// wolf
::Const.Strings.PerkDescription.NggHWolfBite <- @"
Powerful jaw muscles and tough fangs that crush armor and tear flesh apart.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Direwolf Bite[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Direwolf Bite[/color] gains [color=%damage%]10[/color] damage.

• [color=%skill%]Direwolf Bite[/color] gains [color=%positive%]+35%[/color] effectiveness against armor.
";

::Const.Strings.PerkDescription.NggHWolfThickHide <- @"
Thick, tough fur that stops attacks from causing severe injuries.

[color=%passive%][u]Passive:[/u][/color]
• Take [color=%positive%]15%[/color] less damage to armor.

• Gain [color=%positive%]75[/color] natural armor on both the head and the body.
";

::Const.Strings.PerkDescription.NggHWolfEnrage <- @"
Fast and furious attacks that leave your overwhelmed victim no way to escape or fight back.

[color=%passive%][u]Passive:[/u][/color]
• For each stack of [color=%status%]Overwhelmed[/color] on your target, gain [color=%positive%]+5%[/color] chance to hit.

• For each stack of [color=%status%]Overwhelmed[/color] on your target, deal [color=%positive%]+5%[/color] damage.

• For each stack of [color=%status%]Overwhelmed[/color] on your target, an additional [color=%positive%]+2%[/color] of your damage ignores armor.
";

::Const.Strings.PerkDescription.NggHWolfRabies <- @"
Your puppy has rabies. That is not good, right? Do not pet it!

[color=%passive%][u]Passive:[/u][/color]
• Deal [color=%positive%]+25%[/color] damage.

• Gain [color=%positive%]+5[/color] Melee Skill.

• Gain [color=%positive%]+20[/color] Hitpoints.

• Gain [color=%positive%]+20[/color] Resolve.
";
// alp
::Const.Strings.PerkDescription.NggHAlpNightmareSpec <- @"
Feed on the nightmares and terror of your victims to restore your own vitality.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Nightmare[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Nightmare[/color] gains additional damage equal to [color=%positive%]10%[/color] of your current Resolve.

• [color=%skill%]Nightmare[/color] restores your Hitpoints by [color=%positive%]15%[/color]-[color=%positive%]25%[/color] of the damage dealt.
";

::Const.Strings.PerkDescription.NggHAlpSleepSpec <- @"
Master the art of putting your prey to sleep.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Sleep[/color] gains a chance to put the target to sleep equal to [color=%positive%]10%[/color] of your current Resolve.

• [color=%skill%]Sleep[/color] costs [color=%negative%]1[/color] less AP.
";

::Const.Strings.PerkDescription.NggHAlpAfterWake <- @"
Prey woken by a nightmare is easy to break.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Nightmare[/color] ignores up to [color=%positive%]10%[/color] of the target's Resolve.

• [color=%skill%]Nightmare[/color] has a [color=%positive%]33%[/color] chance not to wake the target.

• When your attacks end a target's [color=%status%]Sleeping[/color] effect, that target must make a negative morale check.
";

::Const.Strings.PerkDescription.NggHAlpAfterimage <- @"
Become more annoying than ever.

[color=%passive%][u]Passive:[/u][/color]
• After teleporting by any means, gain [color=%status%]Afterimage[/color], granting [color=%positive%]+20[/color] Melee Defense and Ranged Defense until the start of your next turn.

• Each additional stack of [color=%status%]Afterimage[/color] only grants [color=%positive%]+5[/color] Melee Defense and Ranged Defense.
";

::Const.Strings.PerkDescription.NggHAlpLivingNightmare <- @"
What could be more terrifying than a nightmare? A nightmare outside of a dream.

[color=%passive%][u]Passive:[/u][/color]
• Landing a killing blow with [color=%skill%]Nightmare[/color] has a chance to spawn a living Nightmare.

• The chance is based on how many times you have used [color=%skill%]Nightmare[/color] on that target.
";

::Const.Strings.PerkDescription.NggHAlpMindBreak <- @"
Definitely not some dirty stuff from hentai.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Mind Break[/color] skill which deals [color=%damage%]5[/color]-[color=%damage%]10[/color] damage that ignores armor.

• Inflicts [color=%status%]Mind Broken[/color], lowering the target's Resolve by [color=%negative%]5[/color]. It lasts up to 3 turns and can stack.

• Costs [color=%negative%]4[/color] AP and [color=%negative%]8[/color] Fatigue.
";
// demon alp
::Const.Strings.PerkDescription.NggHAlpControlFlame <- @"
Better control over your fire means better safety for you. Be careful with more than 2 Demon Alps, as their fire can override each other.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Realm of Burning Nightmares[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• The flames of [color=%skill%]Realm of Burning Nightmares[/color] no longer hurt you.
";

::Const.Strings.PerkDescription.NggHAlpFieceFlame <- @"
Raging flames that can burn down anything. Hell is here!

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Realm of Burning Nightmares[/color] deals [color=%damage%]5[/color]-[color=%damage%]20[/color] more fire damage.

• Fire damage from [color=%skill%]Realm of Burning Nightmares[/color] can cause horrible burn injuries.

• The duration of the flames is [color=%negative%]halved[/color].
";

::Const.Strings.PerkDescription.NggHAlpHellishFlame <- @"
You might like Hell's Kitchen, but I doubt you would like hellfire.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Realm of Burning Nightmares[/color] deals fire damage as soon as it is used.

• [color=%skill%]Realm of Burning Nightmares[/color] deals [color=%damage%]5[/color]-[color=%damage%]12[/color] more fire damage.
";

::Const.Strings.PerkDescription.NggHAlpShadowCopy <- @"
Two is better than one.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Shadow Copy[/color] skill which engulfs a huge area of [color=%positive%]7[/color] tiles in darkness for [color=%positive%]3[/color] rounds.

• Spawns a Nightmare monster within the darkness if you do not already control one.

• The darkness respawns your Nightmare monster at the start of your turn after it has been killed.

• Costs [color=%negative%]7[/color] AP and [color=%negative%]45[/color] Fatigue.
";
// nacho
::Const.Strings.PerkDescription.NggHNacho <- @"
Master your ghoulish abilities.

[color=%passive%][u]Passive:[/u][/color]
• Gain [color=%positive%]+10%[/color] Maximum Fatigue.

• [color=%skill%]Frenzy[/color], [color=%skill%]Ghoul Claws[/color], [color=%skill%]Skin Ghoul Claws[/color], [color=%skill%]Gruesome Feast[/color], [color=%skill%]Swallow Whole[/color] and [color=%skill%]Throw Up[/color] build up [color=%negative%]25%[/color] less Fatigue.
";

::Const.Strings.PerkDescription.NggHNachoEat <- @"
Eat and be strong! Ooga booga!

[color=%passive%][u]Passive:[/u][/color]
• Each use of [color=%skill%]Gruesome Feast[/color] grants [color=%positive%]+25%[/color] damage, [color=%positive%]+5[/color] Fatigue Recovery per turn and [color=%positive%]+10[/color] Resolve.

• The effect lasts for [color=%positive%]2[/color] turns.
";

::Const.Strings.PerkDescription.NggHNachoFrenzy <- @"
Thirst for blood.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Frenzy[/color] skill which grants [color=%positive%]+15%[/color] damage, [color=%positive%]+15%[/color] Melee Skill and [color=%positive%]+50%[/color] Initiative, but [color=%negative%]-50%[/color] Melee Defense.

• While in [color=%status%]Frenzy[/color], gain immunity to [color=%status%]Stun[/color], knockback and grab, and all skills cost [color=%positive%]1[/color] less AP.

• While in [color=%status%]Frenzy[/color], your attacks apply an additional [color=%status%]Overwhelmed[/color], even without the [color=%perk%]Overwhelm[/color] perk.

• The effect lasts for [color=%positive%]2[/color] turns.

• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggHNachoVomit <- @"
Uwwwww owhwhwhwh!

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Throw Up[/color] skill which lets your last meal make its way back out of your stomach.

• You cannot use [color=%skill%]Swallow Whole[/color] until your next turn after using this skill.

• Costs [color=%negative%]6[/color] AP and [color=%negative%]15[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggHNachoBigTummy <- @"
A bigger belly means a bigger defensive bonus.

[color=%passive%][u]Passive:[/u][/color]
• While under the [color=%status%]Devour[/color] effect, gain [color=%positive%]+25%[/color] Resolve.

• While under the [color=%status%]Devour[/color] effect, damage taken is reduced by [color=%positive%]15%[/color]. Does not affect damage from mental attacks or status effects.
";

::Const.Strings.PerkDescription.NggHNachoScavenger <- @"
A feast after work! Don't mind if I do.

[color=%passive%][u]Passive:[/u][/color]
• After participating in a battle, feast on the leftover corpses and gain [color=%status%]Well Fed[/color] for the next battle.

• [color=%status%]Well Fed[/color] grants [color=%positive%]+25%[/color] to one of Maximum Action Points, Maximum Fatigue, Resolve, Initiative, Melee Skill, Melee Defense, Melee Damage or Experience Gain.

• [color=%status%]Well Fed[/color] also reduces daily food consumption by [color=%positive%]25%[/color].
";
// unhold
::Const.Strings.PerkDescription.NggH_Unhold_Grapple <- @"
Grab your opponent and manhandle them to the ground.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Grapple[/color] skill. Against a target immune to knockback and grab, it inflicts Fatigue and grapples them for 2 turns with a chance to disarm them.

• Against a target that is not immune to knockback and grab, it flails them around 3 times, dealing damage based on their armor.

• Can also be used to uproot trees or lift boulders.

• Costs [color=%negative%]5[/color] AP and [color=%negative%]35[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggH_Unhold_UnarmedAttack <- @"
Learn the basics of hand-to-hand combat.

[color=%active%][u]Active:[/u][/color]
• Unlocks a simple single-target unarmed attack.

• Has a [color=%positive%]100%[/color] chance to [color=%status%]Stagger[/color] on hit.

• Costs [color=%negative%]5[/color] AP and [color=%negative%]20[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggH_Unhold_UnarmedTraining <- @"
Focusing on technique, form and stance has given you greater control over your unarmed strikes.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Hand to Hand[/color] and [color=%skill%]Sweeping Strike[/color] gain damage equal to [color=%positive%]3%[/color] of your current Hitpoints, with a minimum of [color=%positive%]5[/color] and a maximum of [color=%positive%]75[/color].

• [color=%skill%]Hand to Hand[/color] gains [color=%positive%]+10%[/color] effectiveness against armor.

• [color=%skill%]Grapple[/color] has a [color=%positive%]25%[/color] chance to [color=%status%]Distract[/color] on hit.
";

::Const.Strings.PerkDescription.NggH_Unhold_SpecFists <- @"
Master the martial arts of unarmed combat.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Hand to Hand[/color], [color=%skill%]Grapple[/color] and [color=%skill%]Sweeping Strike[/color] build up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Hand to Hand[/color] gains [color=%positive%]+5%[/color] chance to hit and deals more Fatigue damage.

• [color=%skill%]Grapple[/color] gains [color=%positive%]+10%[/color] chance to hit and [color=%damage%]+10[/color] damage.

• [color=%skill%]Grapple[/color] gains increased chance to hit and chance to disarm.
";

::Const.Strings.PerkDescription.NggH_Unhold_Fling <- @"
A throw that could reach the moon.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Fling Back[/color] builds up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Fling Back[/color] costs only [color=%negative%]3[/color] AP.

• [color=%skill%]Fling Back[/color] applies [color=%status%]Dazed[/color] on hit.
";
// schrat
::Const.Strings.PerkDescription.NggHSchratShield <- @"
Experience and instinct have taught you how to grow and use your shield more efficiently.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Grow Shield[/color] and [color=%skill%]Grow Greenwood Shield[/color] build up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Grow Shield[/color] and [color=%skill%]Grow Greenwood Shield[/color] grant [color=%status%]Shieldwall[/color] when used.
";

::Const.Strings.PerkDescription.NggHSchratSapling <- @"
A life-filled broken body part can easily be reborn as an intelligent Sapling.

[color=%passive%][u]Passive:[/u][/color]
• Increases the chance to spawn a Sapling after taking a hit by [color=%positive%]+10%[/color].

• Saplings can be controlled directly by the player.
";

::Const.Strings.PerkDescription.NggHSchratUproot <- @"
Stronger roots make for more severe wounds.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Uproot[/color] and [color=%skill%]Shatter The Earth[/color] build up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Uproot[/color] and [color=%skill%]Shatter The Earth[/color] gain [color=%damage%]5[/color]-[color=%damage%]15[/color] damage.

• [color=%skill%]Uproot[/color] and [color=%skill%]Shatter The Earth[/color] gain [color=%positive%]+10%[/color] effectiveness against armor.
";

::Const.Strings.PerkDescription.NggHSchratUprootAoE <- @"
An earth-shattering attack that sends rock shrapnel everywhere.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Shatter The Earth[/color] skill which can hit up to 6 targets with [color=%positive%]+10%[/color] chance to hit.

• Removes [color=%status%]Spearwall[/color], [color=%status%]Shieldwall[/color] and [color=%status%]Riposte[/color] from all adjacent characters.

• Costs [color=%negative%]6[/color] AP and [color=%negative%]25[/color] Fatigue.
";
// lindwurm
::Const.Strings.PerkDescription.NggHLindwurmAcid <- @"
Hmm yes! An acid-spitting dragon.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Spit Acidic Blood[/color] skill which has a range of [color=%positive%]3[/color] tiles.

• Covers the target, and possibly anyone nearby, in acidic blood that causes grievous burn injuries and melts away any kind of armor.

• Can inflict [color=%status%]Blinded[/color] if the attack hits the head.

• Costs [color=%negative%]5[/color] AP, [color=%negative%]60[/color] Hitpoints and [color=%negative%]30[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggHLindwurmIntimidate <- @"
Scare them with your huge c... I meant snake.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Intimidate[/color] skill which triggers a morale check on every enemy within 3 tiles.

• Reduces the Melee Skill, Ranged Skill, Melee Defense, Ranged Defense and Resolve of every enemy within 3 tiles by up to [color=%negative%]20%[/color] for [color=%positive%]1[/color] turn.

• Costs [color=%negative%]7[/color] AP and [color=%negative%]36[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggHLindwurmBody <- @"
Stronger is better.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Gorge[/color], [color=%skill%]Tail Thresh[/color], [color=%skill%]Tail Sweep[/color] and [color=%skill%]Tail Split[/color] build up [color=%negative%]25%[/color] less Fatigue.

• [color=%skill%]Gorge[/color], [color=%skill%]Tail Thresh[/color], [color=%skill%]Tail Sweep[/color] and [color=%skill%]Tail Split[/color] deal [color=%positive%]+10%[/color] damage.
";
// kraken
::Const.Strings.PerkDescription.NggHKrakenBite <- @"
Sharpened teeth make your bite far more dangerous, easily causing grievous bleeding.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Bite[/color] gains [color=%damage%]8[/color]-[color=%damage%]18[/color] damage.

• [color=%skill%]Bite[/color] inflicts an additional [color=%damage%]5[/color] [color=%status%]Bleeding[/color] damage.
";

::Const.Strings.PerkDescription.NggHKrakenDevour <- @"
Hungrier than ever.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Devour[/color] no longer has a cooldown.

• [color=%skill%]Devour[/color] restores [color=%positive%]25[/color]-[color=%positive%]40[/color] Hitpoints to all your tentacles.
";

::Const.Strings.PerkDescription.NggHKrakenEnsnare <- @"
Being dragged towards a giant mouth is bad enough. Now imagine being squeezed to a pulp before you are eaten.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Squeeze Prey[/color] deals [color=%positive%]35%[/color] more damage. This also applies to the damage over time while ensnared by a tentacle.
";

::Const.Strings.PerkDescription.NggHKrakenMove <- @"
Thanks to natural slime, your tentacles move better than ever. Definitely not inspired by anything weird.

[color=%passive%][u]Passive:[/u][/color]
• Your tentacles build up [color=%negative%]2[/color] less Fatigue for each tile travelled.

• [color=%skill%]Move Tentacle[/color] gains [color=%positive%]+1[/color] range.
";

::Const.Strings.PerkDescription.NggHKrakenSwing <- @"
What better use for your tentacles than swinging them around? ...! Stop! We do not talk about that.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Sweep[/color] skill for your tentacles, which can hit up to 3 targets at once.

• Costs [color=%negative%]5[/color] AP and [color=%negative%]36[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggHKrakenTentacle <- @"
Your skin is like rubber, or perhaps latex?! It deflects attacks and is harder to cut.

[color=%passive%][u]Passive:[/u][/color]
• All damage taken is reduced by [color=%positive%]15[/color].

• Grants immunity to [color=%status%]Bleeding[/color].
";
// mounting
::Const.Strings.PerkDescription.NggHGoblinMountTraining <- @"
Learn how to ride a mount.

[color=%passive%][u]Passive:[/u][/color]
• Grants the ability to mount Wardogs, Warhounds and Wolves.
";

::Const.Strings.PerkDescription.NggHGoblinMountedArchery <- @"
Learn the proper way to use a ranged weapon while riding a mount.

[color=%passive%][u]Passive:[/u][/color]
• While riding a mount, the ranged damage penalty is removed.

• While riding a mount, the Ranged Skill penalty is reduced from [color=%negative%]-35%[/color] to [color=%negative%]-10%[/color].

• Throwing weapons gain additional damage while you have [color=%status%]Mounted Charge[/color].
";

::Const.Strings.PerkDescription.LegendHorseLiberty = @"
Through extensive roundpenning training, the mount gains trust in the movements of the rider.

[color=%passive%][u]Passive:[/u][/color]
• While riding a mount, gain [color=%positive%]+25%[/color] Resolve.

• While riding a mount, build up [color=%negative%]25%[/color] less Fatigue for each tile travelled.
";

::Const.Strings.PerkDescription.NggHGoblinMountedCharge <- @"
Use the great weight and speed of your mount to charge forward.

[color=%passive%][u]Passive:[/u][/color]
• Reduces the number of tiles you need to move to build up a full-power [color=%status%]Mounted Charge[/color].

• The bonuses from [color=%status%]Mounted Charge[/color] are increased by [color=%positive%]+25%[/color] of their original values.
";
// ghost
::Const.Strings.PerkDescription.NggHGhostGhastlyTouch <- @"
My touch is both fast and deadly!

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Ghastly Touch[/color] costs [color=%negative%]1[/color] less AP.

• [color=%skill%]Ghastly Touch[/color] gains [color=%damage%]0[/color]-[color=%damage%]5[/color] damage.

• [color=%skill%]Ghastly Touch[/color] gains [color=%positive%]+5%[/color] chance to hit.
";

::Const.Strings.PerkDescription.NggHGhostSpectralBody <- @"
Like a shapeless moving shadow, you can hardly be hit.

[color=%passive%][u]Passive:[/u][/color]
• Gain [color=%positive%]+10[/color] Melee Defense against adjacent attackers.

• Grants complete immunity to all ranged attacks.
";

::Const.Strings.PerkDescription.NggHGhostVanish <- @"
I was there seconds ago, now I am here.

[color=%passive%][u]Passive:[/u][/color]
• Upon taking damage, you are automatically teleported to another tile, in most cases at least 2-3 tiles away from enemies.
";

::Const.Strings.PerkDescription.NggHGhostPhase <- @"
What would you think if you met a ghost and it passed right through your body?

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Phase Through[/color] skill which lets you attack up to 2 targets while moving through them.

• Deals damage that ignores armor.

• Costs [color=%negative%]6[/color] AP and [color=%negative%]0[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggHGhostSoulEater <- @"
A ghost that feasts on the souls of the living? Now that sounds scary.

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Ghastly Touch[/color], [color=%skill%]Phase Through[/color] and [color=%skill%]Banshee Scream[/color] have a [color=%positive%]33%[/color] chance to recover a life for the [color=%perk%]Nine Lives[/color] perk after killing an enemy.
";
// misc
::Const.Strings.PerkDescription.NggHMiscLineBreaker <- @"
A wall of meat cannot stop you. Just break through it with brute force.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Line Breaker[/color] skill which lets you push through an enemy's defensive line to reach those in the back.

• Costs [color=%negative%]4[/color] AP and [color=%negative%]30[/color] Fatigue.
";

::Const.Strings.PerkDescription.NggHMiscChampion <- @"
The toughest of the strongest of their kind.

[color=%passive%][u]Passive:[/u][/color]
• Grants the [color=%status%]Champion[/color] racial effect.
";

::Const.Strings.PerkDescription.NggHMiscDaytime <- @"
There is nothing to fear in the light. Embrace it!

[color=%passive%][u]Passive:[/u][/color]
• Greatly reduces the penalties of [color=%status%]Daytime[/color].

• Gain [color=%positive%]+10[/color] Resolve.
";

::Const.Strings.PerkDescription.NggHMiscNighttime <- @"
Nighttime is your time.

[color=%passive%][u]Passive:[/u][/color]
• Grants [color=%status%]Nocturnal[/color], which gives [color=%positive%]+5%[/color] damage, [color=%positive%]+10%[/color] Melee Defense and [color=%positive%]+10%[/color] Ranged Defense.

• You are unaffected by [color=%status%]Nighttime[/color].
";

::Const.Strings.PerkDescription.NggHMiscFairGame <- @"
A fair trade-off.

[color=%passive%][u]Passive:[/u][/color]
• Gain [color=%positive%]+25[/color] Melee Skill.

• Gain [color=%positive%]+25[/color] Ranged Skill.

• Your attacks deal either [color=%positive%]50%[/color] more damage or [color=%negative%]50%[/color] less damage.
";
// simp
::Const.Strings.PerkDescription.NggH_Simp_NoFoodOnlyLove <- @"
I can never have enough of it.

[color=%passive%][u]Passive:[/u][/color]
• While at [color=%status%]Simp (lv. 1)[/color] or higher, experience gained from battle is reduced by [color=%negative%]50%[/color].

• While at [color=%status%]Simp (lv. 1)[/color] or higher, food consumption is reduced to [color=%positive%]0[/color].

• Refunds the spent perk point when this character reaches [color=%status%]Simp (lv. 10)[/color].
";

::Const.Strings.PerkDescription.NggH_Simp_Bodyguard <- @"
Proud to be the shield of my one true love.

[color=%passive%][u]Passive:[/u][/color]
• While within 3 tiles of any character with the Elder Hexe or Hexe background, gain a bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense and Resolve equal to [color=%positive%](3 + Simp Level)%[/color].
";

::Const.Strings.PerkDescription.NggH_Simp_UndyingLove <- @"
Love is blind, and that is not a good thing here.

[color=%passive%][u]Passive:[/u][/color]
• Immediately gain [color=%positive%]1[/color] Simp Level upon learning this perk.

• Your Simp Level can never drop below [color=%negative%]1[/color].

• Always start combat at [color=%status%]Confident[/color] morale if placed near any character with the Elder Hexe or Hexe background.
";

::Const.Strings.PerkDescription.NggH_Simp_LevelUp <- @"
The vicious cycle of a simp continues. Only the most foolish... I mean the strongest simps can stay.

[color=%passive%][u]Passive:[/u][/color]
• Immediately gain [color=%positive%]1[/color] Simp Level upon learning this perk.

• Gain [color=%positive%]1[/color] Simp Level for every [color=%negative%]2[/color] levels you gain after learning this perk.
";

// basilisk
::Const.Strings.PerkDescription.NggH_Basilisk_AimTheHead <- @"
Go for the head, go for the kill.

[color=%passive%][u]Passive:[/u][/color]
• Each successful hit to the head grants a stack of [color=%status%]Aim For The Head[/color].

• Each stack grants [color=%positive%]+12.5%[/color] damage on hits to the head. The bonus is doubled if you also have the [color=%perk%]Head Hunter[/color] perk.

• Upon reaching the sixth stack or more, the stack count resets to [color=%negative%]1[/color]. Landing a hit to the body resets it to [color=%negative%]0[/color].
";

::Const.Strings.PerkDescription.NggH_Basilisk_ParalysingPoison <- @"
A sting that starts as an itch and ends as a statue.

[color=%passive%][u]Passive:[/u][/color]
• Attacks that deal at least [color=%negative%]" + ::Const.Combat.PoisonEffectMinDamage + @"[/color] Hitpoint damage inflict [color=%status%]Paralysing Poison[/color], dealing [color=%damage%]10[/color] damage every turn.

• The poison takes hold a little more every turn: first the target is [color=%status%]Baffled[/color], then [color=%status%]Dazed[/color], and finally [color=%status%]Stunned[/color].

• Hitting a poisoned target again resets the duration.
";

::Const.Strings.PerkDescription.NggH_Basilisk_Preening <- @"
A moment spent fussing over feathers is a moment spent mending scales.

[color=%passive%][u]Passive:[/u][/color]
• At the end of each turn, recover [color=%positive%]5[/color] Hitpoints and [color=%positive%]10[/color] Armor for every Action Point left unspent.

• Body armor is repaired first, then head armor.
";

::Const.Strings.PerkDescription.NggH_Basilisk_Stomp <- @"
Clawed feet, heavy body, bad mood.

[color=%active%][u]Active:[/u][/color]
• Unlocks the [color=%skill%]Stomp[/color] skill, a blunt attack that knocks the target back one tile and moves you into the tile they left.

• [color=%skill%]Stomp[/color] can never hit the head.

• Costs [color=%negative%]6[/color] AP and [color=%negative%]25[/color] Fatigue.
";

// add more 
::Const.Strings.PerkDescription.LegendLithe = @"
Medium armor provides a sweet spot between movement and protection.

[color=%passive%][u]Humans and Humanoids:[/u][/color]
• All incoming damage to your Armor and Hitpoints is reduced by [color=%positive%]30%[/color] when the combined weight of head and body armor is between [color=%negative%]25[/color] and [color=%negative%]35[/color].

• Outside this weight range, the bonus drops exponentially. As your armor takes damage, the bonus slowly drops to half its maximum value.

[color=%passive%][u]Other characters:[/u][/color]
• Take [color=%positive%]25%[/color] less damage from most sources.
";

// ---------------------------------------------------------------------------
// Text used by each script
// ---------------------------------------------------------------------------
// mod_nggh\config\champions.nut
::Nggh_MagicConcept.Strings.champions <- {
	Text1 = "the Mountain",
	Text2 = "the Trickster",
};

// mod_nggh\config\charmed_units.nut
::Nggh_MagicConcept.Strings.charmed_units <- {
	Text1 = "Identifying charmed target: %s - %s - %s",
	Tooltip1 = "Needs to eat a [color=%negative%]corpse[/color] every battle or will shrink in size",
	Text2 = "the Young",
	Text3 = "the Sergeant",
	Text4 = "the Shaman",
	Text5 = "the Elder",
	Tooltip2 = "Builds up [color=%negative%]33%[/color] less Fatigue for each tile travelled",
	Text6 = "The Executioner",
	Text7 = "the Silver Mace",
	Text8 = "the Plunderer",
	Text9 = "the Traders\' Bane",
	Text10 = "the Scourge",
	Text11 = "the Cursed",
	Text12 = "the Sand Giant",
	Text13 = "the Gilder\'s Chosen",
	Text14 = "the Mountain",
	Text15 = "the Scimitar",
	Text16 = "the Gilded",
	Text17 = "the Raging Nomad",
	Text18 = "the Immortal",
	Text19 = "the Headcollector",
	Text20 = "the Giant",
	Text21 = "the Rock",
	Text22 = "the Sandstorm",
	Text23 = "the Headcrusher",
	Text24 = "the Ifrit",
	Text25 = "the Lion",
	Text26 = "the Scorpion",
	Text27 = "the Ghost of the Sands",
	Text28 = "the Viper",
	Text29 = "the Blademaster",
	Text30 = "the Desert Devil",
	Text31 = "the Elusive",
	Text32 = "the Shadow",
	Text33 = "the Snake",
	Text34 = "the Whirlwind",
	Text35 = "the Sand Devil",
	Text36 = "the Sandviper",
	Text37 = "the Exiled",
	Text38 = "the Blade Dancer",
	Text39 = "the Swift",
	Text40 = "the Undefeated",
	Text41 = "the Dust Dancer",
	Text42 = "the Glistening Edge",
	Text43 = "the Crimson Edge",
	Text44 = "the Flying Blade",
	Text45 = "the Dust Devil",
	Text46 = "the Striking Wind",
	Text47 = "the Black Hawk",
	Tooltip3 = "Builds up [color=%negative%]40%[/color] less Fatigue for each tile travelled",
	Tooltip4 = "Builds up [color=%negative%]25%[/color] less Fatigue for each tile travelled",
	Tooltip5 = "[color=%positive%]+20[/color] Resolve at morale checks against fear, panic or mind control effects",
};

// mod_nggh\config\charmed_utilities.nut
::Nggh_MagicConcept.Strings.charmed_utilities <- {
	Name = "Charmed {1}",
	Tooltip1 = "[color=%positive%]+{1}[/color] Fatigue Recovery per turn",
	Tooltip2 = "[color=%negative%]-{1}[/color] Fatigue Recovery per turn",
	Tooltip3 = "[color=%positive%]+{1}%[/color] Attack damage",
	Tooltip4 = "[color=%negative%]-{1}%[/color] Attack damage",
	Tooltip5 = "[color=%positive%]+{1}%[/color]  Damage that ignores armor",
	Tooltip6 = "[color=%negative%]-{1}%[/color]  Damage that ignores armor",
	Tooltip7 = "Immune to [color=%status%]Overwhelm[/color]",
	Tooltip8 = "Immune to [color=%status%]Zone of Control[/color]",
	Tooltip9 = "Immune to [color=%status%]Stun[/color]",
	Tooltip10 = "Immune to [color=%status%]Root[/color], [color=%status%]Net[/color], [color=%status%]Web[/color], [color=%status%]Ensnare[/color]",
	Tooltip11 = "Immune to [color=%status%]Knock Back[/color] and [color=%status%]Grab[/color]",
	Tooltip12 = "Immune to [color=%status%]Disarm[/color]",
	Tooltip13 = "Immune to being [color=%status%]Surrounded[/color]",
	Tooltip14 = "Immune to [color=%status%]Bleeding[/color]",
	Tooltip15 = "Immune to [color=%status%]Poison[/color]",
	Tooltip16 = "Immune to [color=%negative%]Damage Reflection[/color]",
	Tooltip17 = "Immune to [color=%status%]Fire[/color]",
	Tooltip18 = "Not affected by [color=%status%]Nighttime[/color] penalties",
	Tooltip19 = "Not affected by [color=%status%]Injuries[/color]",
	Tooltip20 = "Not affected by [color=%status%]Fresh Injuries[/color]",
};

// mod_nggh\config\config.nut
::Nggh_MagicConcept.Strings.config <- {
	Name1 = "Chain Lightning",
	Name2 = "Call Lightning",
	Name3 = "Summon Wolf",
	Name4 = "Magic Missile",
	Name5 = "Holy Flame",
	Name6 = "Paralyze",
	Name7 = "Darkflight",
	Name8 = "Miasma",
	Name9 = "Conduct Seance",
	Name10 = "Levitate Person",
	Name11 = "Night Vision",
	Name12 = "Life Siphon",
	Name13 = "Resistant to Ranged Attacks",
	Text1 = "They say [color=#bcad8c]Ijirok[/color] can be charmed or just put IJIROK to the seed.",
	Text2 = "I heard there is an ultimate [color=#bcad8c]Simp[/color] level earned by love and rejection.",
	Text3 = "Necro told me, Spiders may guide you to their [color=#bcad8c]Nest[/color] while traveling through forest.",
	Text4 = "Gosh! I wish i would be jumped scared by a burrowed Stollwurm in a middle of combat. It would be fun to see, I\'m telling you.",
	Text5 = "I had a dream about a necromancer origin where you can collect body parts to make your own undead. It likes something coming out of frankenstein movie. I\'m not hating it, switching body parts seems fun to me.",
	Text6 = "It\' best to keep a spare named item in your stash. You never know you will meet someone willing to make a deal for it.",
};

// mod_nggh\config\hexe_origin.nut
::Nggh_MagicConcept.Strings.hexe_origin <- {
	Text1 = "EGGS EGGS EGGS",
	Text2 = "SCRAMBLED EGG",
	Text3 = "EGG EDGE ECT",
	Text4 = "TRICKTER GOD",
	Text5 = "EARTHEN DRAGON",
	Text6 = "WITCH COVEN",
	Text7 = "HEXEN COVEN",
	Text8 = "REDBACK SPIDER",
	Text9 = "WHITE DIREWOLF",
	Text10 = "AMOURANTH TWITCH",
	Text11 = "DEMON ALP",
	Text12 = "HEDGE KNIGHT",
};

// mod_nggh\config\perk_trees.nut
::Nggh_MagicConcept.Strings.perk_trees <- {
	Name1 = "Dommy Mommy",
	Text1 = "kinky stuffs",
	Name2 = "Advanced Charm Beast",
	Text2 = "charm beast advance",
	Name3 = "Basic Charm Beast",
	Text3 = "charm beast basic",
	Name4 = "Basic Charm",
	Text4 = "hexe basic",
	Name5 = "Hex",
	Name6 = "Specialized Hex",
	Text5 = "specialized hex",
	Name7 = "Luft\'s Tricks",
	Name8 = "Simp",
	Text6 = "Nuh uh! You\'re a simp.",
	Name9 = "Misc",
	Name10 = "Mounting",
	Text7 = "goblin mount",
	Name11 = "Alp",
	Name12 = "Demonology",
	Text8 = "demon alp",
	Name13 = "Canine",
	Name14 = "Ghoul",
	Name15 = "Lindwurm",
	Name16 = "Schrat",
	Name17 = "Sapling",
	Text9 = "small schrat",
	Name18 = "Serpent",
	Name19 = "Arachnid",
	Name20 = "Unhold",
	Text10 = "spider hive",
	Name21 = "Beast of Beasts",
	Text11 = "beast of beasts",
	Name22 = "Vengeful Spirit",
	Text12 = "ghastly abilities",
};

// mod_nggh\config\runes.nut
::Nggh_MagicConcept.Strings.runes <- {
	Name1 = "Rune Sigil: Corrosion",
	Name2 = "Rune Sigil: Lucky",
	Name3 = "Rune Sigil: Unstable",
	Name4 = "Rune Sigil: Night Vision",
	Name5 = "Rune Sigil: Repulsion",
	Name6 = "Rune Sigil: Shielding",
	Name7 = "Rune Sigil: Thorns",
	Name8 = "Rune Sigil: Brimstone",
	Name9 = "Weapon Rune Sigil: Corrosion",
	Description1 = "An inscribed rock that can be attached to a character\'s weapon.",
	Tooltip1 = "This item has the power of the rune sigil of Corrosion:\nAttacks cover the target in acid for [color=%negative%]1[/color]-[color=%negative%]2[/color] turns, destroying [color=%negative%]10%[/color] of their armor each turn.",
	ShortTooltip1 = "This item has the power of the rune sigil of Corrosion:\nAttacks cover the target in acid for [color=%negative%]1[/color]-[color=%negative%]2[/color] turns, destroying [color=%negative%]10%[/color] of their armor each turn.",
	RuneTooltip1 = "This item has the power of the rune sigil of Corrosion:\nAttacks cover the target in acid for [color=%negative%]1[/color]-[color=%negative%]2[/color] turns, destroying [color=%negative%]10%[/color] of their armor each turn.",
	Name10 = "Weapon Rune Sigil: Fortune",
	Tooltip2 = "This item has the power of the rune sigil of Fortune:\nKilled enemy has [color=%positive%](XP / {1})%[/color] to drop a random item, you may get a free named item if you are super lucky!",
	ShortTooltip2 = "This item has the power of the rune sigil of Fortune:\nKilled enemy has [color=%positive%](XP / {1})%[/color] to drop a random item, you may get a free named item if you are super lucky!",
	RuneTooltip2 = "This item has the power of the rune sigil of Fortune:\nKilled enemy has [color=%positive%](XP / {1})%[/color] to drop a random item, you may get a free named item if you are super lucky!",
	Name11 = "Weapon Rune Sigil: Unstable",
	Tooltip3 = "This item has the power of the rune sigil of Unstable:\nAttacks have a [color=%positive%]10%[/color] chance to deal triple damage, and a [color=%negative%]10%[/color] chance to deal only a third of their damage.",
	ShortTooltip3 = "This item has the power of the rune sigil of Unstable:\nAttacks have a [color=%positive%]10%[/color] chance to deal triple damage, and a [color=%negative%]10%[/color] chance to deal only a third of their damage.",
	RuneTooltip3 = "This item has the power of the rune sigil of Unstable:\nAttacks have a [color=%positive%]10%[/color] chance to deal triple damage, and a [color=%negative%]10%[/color] chance to deal only a third of their damage.",
	Name12 = "Helmet Rune Sigil: Night Vision",
	Description2 = "An inscribed rock that can be attached to a character\'s helmet.",
	Tooltip4 = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color=%status%]Nighttime[/color] effect.",
	ShortTooltip4 = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color=%status%]Nighttime[/color] effect.",
	RuneTooltip4 = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color=%status%]Nighttime[/color] effect",
	Name13 = "Helmet Rune Sigil: Shielding",
	Tooltip5 = "This item has the power of the rune sigil of Shielding:\nGrant a [color=%status%]Protective Barrier[/color] that can repel physical attacks.",
	ShortTooltip5 = "This item has the power of the rune sigil of Shielding:\nGrant a [color=%status%]Protective Barrier[/color] that can repel physical attacks.",
	RuneTooltip5 = "This item has the power of the rune sigil of Shielding:\nGrant a [color=%status%]Protective Barrier[/color] that can repel physical attacks.",
	Name14 = "Armor Rune Sigil: Repulsion",
	Description3 = "An inscribed rock that can be attached to a character\'s armor.",
	Tooltip6 = "This item has the power of the rune sigil of Repulsion:\nAttackers that damage your armor have a [color=%positive%]50%[/color] chance to be knocked back.\nImmune to knockback and grab.",
	ShortTooltip6 = "This item has the power of the rune sigil of Repulsion:\nAttackers that damage your armor have a [color=%positive%]50%[/color] chance to be knocked back.\nImmune to knockback and grab.",
	RuneTooltip6 = "This item has the power of the rune sigil of Repulsion:\nAttackers that damage your armor have a [color=%positive%]50%[/color] chance to be knocked back.\nImmune to knockback and grab.",
	Name15 = "Armor Rune Sigil: Thorns",
	Tooltip7 = "This item has the power of the rune sigil of Thorns:\n[color=%negative%]+25%[/color] armor damage taken.\nReflects [color=%positive%]35%[/color]-[color=%positive%]65%[/color] of the armor damage taken back to attackers within 2 tiles.",
	ShortTooltip7 = "This item has the power of the rune sigil of Thorns:\n[color=%negative%]+25%[/color] armor damage taken.\nReflects [color=%positive%]35%[/color]-[color=%positive%]65%[/color] of the armor damage taken back to attackers within 2 tiles.",
	RuneTooltip7 = "This item has the power of the rune sigil of Thorns:\n[color=%negative%]+25%[/color] armor damage taken.\nReflects [color=%positive%]35%[/color]-[color=%positive%]65%[/color] of the armor damage taken back to attackers within 2 tiles.",
	Name16 = "Shield Rune Sigil: Brimstone",
	Description4 = "An inscribed rock that can be attached to a character\'s shield.",
	Tooltip8 = "This item has the power of the rune sigil of Brimstone:\nImmune to fire. While standing in fire, gain [color=%positive%]+10[/color] Fatigue Recovery per turn and take [color=%positive%]15%[/color] less damage.",
	ShortTooltip8 = "This item has the power of the rune sigil of Brimstone:\nImmune to fire. While standing in fire, gain [color=%positive%]+10[/color] Fatigue Recovery per turn and take [color=%positive%]15%[/color] less damage.",
	RuneTooltip8 = "This item has the power of the rune sigil of Brimstone:\nImmune to fire. While standing in fire, gain [color=%positive%]+10[/color] Fatigue Recovery per turn and take [color=%positive%]15%[/color] less damage.",
};

// mod_nggh\config\simp_levels.nut
::Nggh_MagicConcept.Strings.simp_levels <- {
	Text1 = "Experience Gain",
	Text2 = "Max Fatigue",
	Text3 = "Hit Chance",
	Text4 = "Attack Damage",
};

// mod_nggh\hooks\contracts\contracts\hunting_hexen_contract.nut
::Nggh_MagicConcept.Strings.hunting_hexen_contract <- {
	Text1 = "I desire a loyal slave to do my bidding.",
	Title = "Near %townname%",
	Text2 = "Too good a trade to refuse.",
	Text3 = "Betrayed {1} and struck a deal with witches",
	Text4 = "Being sold out by mistress",
	Tooltip = "{1} has joined your company",
	Text5 = "I will never yield that boy to you hags. To arms!",
	Text6 = "Welcome to the company, sister!",
	Text7 = "Be quick! We don\'t have time to play around",
	Text8 = "A witch has joined {1}",
	Text9 = "Suspect you to be a heretic",
	Text10 = "[img]gfx/ui/events/event_106.png[/img]{%randombrother% whistles and tips his cap at the beautiful ladies which have arrived seemingly out of nowhere to swoon before the company. You hold the sellsword back and step forward, but before you can speak one of the women holds her hands up and strides to meet you.%SPEECH_ON%Let me show you my true self, sellsword.%SPEECH_OFF%Her arms go to her sides and there turn grey and shrivel like wet almond skin. Once bright and silken hair falls out in long wispy strands until her grotesque skull is bared, the last roots there holding clumped assemblage of gnats and lice like final congregates upon a dying world. She bows, her face up toward you with a yellow grin shorn across it.%SPEECH_ON%We\'ve great power, sellsword, of this you surely see. I offer you a deal.%SPEECH_OFF%She produces a tiny vial in each hand, one carrying a drop of green liquid, the other blue. She smiles and spins them in her fingers as she talks.%SPEECH_ON%A drink for the body, or for the spirit. Men would kill for either. I offer you one in exchange for the firstborn\'s life. Or you want to keep one of my slave as a pet. What worth is the offspring of a stranger? You\'ve slaughtered your fair share, have you not? Stand aside, sellsword, and let us have this one. Or confront us, risk your men\'s lives, and your own, all for some runt who won\'t remember your face in due time. It\'s your choice.%SPEECH_OFF%}",
	Text11 = "[img]gfx/ui/events/event_106.png[/img]{With a flip of her hand and a bump of her wrist the witch shunts the green and blue vial down her sleeve.%SPEECH_ON%A smart man you are, sellsword.%SPEECH_OFF%She snorts harshly, her fat nose shriveling into a maggot\'s girth before flopping back down.%SPEECH_ON%I do sense sharp minded men in your blood, sellsword. I\'d almost want to have the blood for myself.%SPEECH_OFF%Her eyes stare at you like a cat upon a delimbed cricket, a cricket which still dares to move. But then her smile returns, more gum than teeth, more black than pink.%SPEECH_ON%Ah, well, a deal is a deal. Here you are.%SPEECH_OFF% As she speaks a creature comes out of the shadow behind her, it lowers its head at you. Distracted by it when you look back the witches are gone. You hear the faint cry of horrific torture, its distance seemingly both near and far, and you\'ve little doubt that it is the demise of %employer%\'s firstborn.}",
	Text12 = "[img]gfx/ui/events/event_106.png[/img]{A lone woman crosses your path and approaches between a gap of trees.%SPEECH_ON% Let us not fight immediately, I have an offer to tell you. You surely know who am i, don\'t you?%SPEECH_OFF%You gesture  her to continue.%SPEECH_ON%You see, I\'ve great power, don\'t you think power like this would be needed at some time. Let me have the firstborn\'s life in exchange of my service. You won\'t regret for allowing me joining your company, i can guarantee that. Think about.%SPEECH_OFF%}",
	Text13 = "[img]gfx/ui/events/event_106.png[/img]{The witch smiles.%SPEECH_ON%A man is nothing without an able body to maneuver him through the world. Thanks for letting me be a part of your company. Well then please allow me to fetch my pay.%SPEECH_OFF%. The witch walks quickly through you then puts on a sprint likes a cat pounds at its prey. A lone cry is all that\'s left, piping up in else where near here. No doubt it is the demise of %employer%\'s firstborn.}",
};

// mod_nggh\hooks\contracts\contracts\legend_hunting_coven_leader_contract.nut
::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract <- {
	Text1 = "I desire a loyal slave to do my bidding.",
	Title = "Near %townname%",
	Text2 = "Too good a trade to refuse.",
	Text3 = "Betrayed {1} and struck a deal with witches",
	Text4 = "Being sold out by master",
	Tooltip = "{1} has joined your company",
	Text5 = "I will never yield that boy to you hags. To arms!",
	Text6 = "Welcome to the company, sister!",
	Text7 = "Be quick! We don\'t have time to play around",
	Text8 = "A witch has joined {1}",
	Text9 = "Suspect you to be a heretic",
	Text10 = "[img]gfx/ui/events/event_106.png[/img]{%randombrother% whistles and tips his cap at the beautiful ladies which have arrived seemingly out of nowhere to swoon before the company. You hold the sellsword back and step forward, but before you can speak one of the women holds her hands up and strides to meet you.%SPEECH_ON%Let me show you my true self, sellsword.%SPEECH_OFF%Her arms go to her sides and there turn grey and shrivel like wet almond skin. Once bright and silken hair falls out in long wispy strands until her grotesque skull is bared, the last roots there holding clumped assemblage of gnats and lice like final congregates upon a dying world. She bows, her face up toward you with a yellow grin shorn across it.%SPEECH_ON%We\'ve great power, sellsword, of this you surely see. I offer you a deal.%SPEECH_OFF%She produces a tiny vial in each hand, one carrying a drop of green liquid, the other blue. She smiles and spins them in her fingers as she talks.%SPEECH_ON%A drink for the body, or for the spirit. Men would kill for either. I offer you one in exchange for the firstborn\'s life. Or you want to keep one of my slave as a pet. What worth is the offspring of a stranger? You\'ve slaughtered your fair share, have you not? Stand aside, sellsword, and let us have this one. Or confront us, risk your men\'s lives, and your own, all for some runt who won\'t remember your face in due time. It\'s your choice.%SPEECH_OFF%}",
	Text11 = "[img]gfx/ui/events/event_106.png[/img]{With a flip of her hand and a bump of her wrist the witch shunts the green and blue vial down her sleeve.%SPEECH_ON%A smart man you are, sellsword.%SPEECH_OFF%She snorts harshly, her fat nose shriveling into a maggot\'s girth before flopping back down.%SPEECH_ON%I do sense sharp minded men in your blood, sellsword. I\'d almost want to have the blood for myself.%SPEECH_OFF%Her eyes stare at you like a cat upon a delimbed cricket, a cricket which still dares to move. But then her smile returns, more gum than teeth, more black than pink.%SPEECH_ON%Ah, well, a deal is a deal. Here you are.%SPEECH_OFF% As she speaks a creature comes out of the shadow behind her, it lowers its head at you. Distracted by it when you look back the witches are gone. You hear the faint cry of horrific torture, its distance seemingly both near and far, and you\'ve little doubt that it is the demise of %employer%\'s firstborn.}",
	Text12 = "[img]gfx/ui/events/event_106.png[/img]{A lone woman crosses your path and approaches between a gap of trees.%SPEECH_ON% Let us not fight immediately, I have an offer to tell you. You surely know who am i, don\'t you?%SPEECH_OFF%You gesture  her to continue.%SPEECH_ON%You see, I\'ve great power, don\'t you think power like this would be needed at some time. Let me have the firstborn\'s life in exchange of my service. You won\'t regret for allowing me joining your company, i can guarantee that. Think about.%SPEECH_OFF%}",
	Text13 = "[img]gfx/ui/events/event_106.png[/img]{The witch smiles.%SPEECH_ON%A man is nothing without an able body to maneuver him through the world. Thanks for letting me be a part of your company. Well then please allow me to fetch my pay.%SPEECH_OFF%. The witch walks quickly through you then puts on a sprint likes a cat pounds at its prey. A lone cry is all that\'s left, piping up in else where near here. No doubt it is the demise of %employer%\'s firstborn.}",
};

// mod_nggh\hooks\events\events\dlc2\location\kraken_cult_enter_event.nut
::Nggh_MagicConcept.Strings.kraken_cult_enter_event <- {
	Text = "Let\'s Duel!",
	Text2 = "[img]gfx/ui/events/event_103.png[/img]{You watch as one of the helpers suddenly lifts into the air, and in the green light you see the slick tentacle drag him backward and it seems as though the earth itself opens up, and a thousand wet boughs and branches crinkle and drip, and rows upon rows of fangs bristle, clattering against one another as though shouldering for a slice, and the helper is thrown into it the maw and the gums twist and he is disrobed and defleshed and delimbed and destroyed. The woman chomps on another mushroom and then her hands caress bulbs of green, and you can see the tentacles slithering beneath each.%SPEECH_ON%Join us, sellsword! Let the Beast of Beasts have its feast!%SPEECH_OFF%}",
};

// mod_nggh\hooks\factions\actions\patrol_roads_action.nut
::Nggh_MagicConcept.Strings.patrol_roads_action <- {
	Text1 = "Inquisition Company",
	Text2 = "Witch Hunting Party",
	Text3 = "Professional soldiers in service to local lords.",
	Text4 = "Professional witch hunters hired by local lords to deal with problematic cults and witch covens.",
};

// mod_nggh\hooks\items\shields\beasts\legend_greenwood_schrat_shield.nut
::Nggh_MagicConcept.Strings.legend_greenwood_schrat_shield <- {
	Description = "A wooden shield made out of living heartwood.",
	Tooltip1 = "Regenerates [color=%positive%]4[/color] durability each turn",
	Tooltip2 = "[color=%negative%]Will be removed after battle[/color]",
};

// mod_nggh\hooks\items\shields\beasts\schrat_shield.nut
::Nggh_MagicConcept.Strings.schrat_shield <- {
	Description = "A wooden shield made out of living wood.",
	Tooltip1 = "Regenerates [color=%positive%]4[/color] durability each turn",
	Tooltip2 = "[color=%negative%]Will be removed after battle[/color]",
};

// mod_nggh\hooks\items\tools\faction_banner.nut
::Nggh_MagicConcept.Strings.faction_banner <- {
	Description = "A noble house standard to take into battle. Held high, allies will rally around it with renewed resolve, and enemies will know well who is about to crush them.",
	HouseName = "House Whatever",
	Text = "Battle Standard of %s",
	Tooltip = "Allies at a range of 4 tiles or less receive [color=%positive%]10%[/color] of the Resolve of the character holding this standard as a bonus, up to a maximum of the standard bearer\'s Resolve.",
};

// mod_nggh\hooks\items\weapons\greenskins\goblin_spiked_balls.nut
::Nggh_MagicConcept.Strings.goblin_spiked_balls <- {
	Tooltip = "[color=%positive%]Ignores[/color] the ranged penalties of mounting",
};

// mod_nggh\hooks\skills\actives\alp_teleport_skill.nut
::Nggh_MagicConcept.Strings.alp_teleport_skill <- {
	Description = "Fade out your physical body and reappear somewhere else.",
};

// mod_nggh\hooks\skills\actives\barbarian_fury_skill.nut
::Nggh_MagicConcept.Strings.barbarian_fury_skill <- {
	Description = "Switch places with an adjacent character, as long as neither of you is stunned or rooted. Rotate the battle line to keep fresh troops in front!",
	Tooltip1 = "[color=%negative%]Cannot be used while rooted[/color]",
	Tooltip2 = "[color=%negative%]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\charge.nut
::Nggh_MagicConcept.Strings.charge <- {
	Description = "Throw yourself at the enemy and slam into them with your humongous body.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Has a [color=%positive%]100%[/color] chance to [color=%status%]Stun[/color] the target, reduced by the Melee Defense of their shield (doubled if they are using [color=%status%]Shieldwall[/color])",
	Tooltip3 = "[color=%negative%]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\charm_skill.nut
::Nggh_MagicConcept.Strings.charm_skill <- {
	Text = "%s seems to be unaffected by the charm",
};

// mod_nggh\hooks\skills\actives\crack_the_whip_skill.nut
::Nggh_MagicConcept.Strings.crack_the_whip_skill <- {
	Description = "Crack the whip in the air with an astonishing sound that reminds your beasts who the boss is.",
	Tooltip1 = "Resets the morale of all beasts to Steady if it is currently lower",
	Tooltip2 = "Wakes up all sleeping allies",
	Tooltip3 = "[color=%negative%]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\drums_of_war_skill.nut
::Nggh_MagicConcept.Strings.drums_of_war_skill <- {
	Description = "Inspire your men with the rhythm of war.",
	Tooltip = "Instantly reduces the Fatigue of every ally by [color=%positive%]15[/color]",
};

// mod_nggh\hooks\skills\actives\fling_back_skill.nut
::Nggh_MagicConcept.Strings.fling_back_skill <- {
	Description = "Grab a target and throw them behind you in order to advance forward. Can be used on allies.",
	Tooltip1 = "Throws a target behind you and steps forward into their tile",
	Tooltip2 = "Deals [color=%damage%]fall damage[/color] depending on the height difference",
	Tooltip3 = "Has a [color=%positive%]100%[/color] chance to [color=%status%]Daze[/color] on a hit",
	Log = "{1} has dazed {2} for one turn",
};

// mod_nggh\hooks\skills\actives\goblin_whip.nut
::Nggh_MagicConcept.Strings.goblin_whip <- {
	Name = "Whip!",
	Description = "Whip your goblin troops to remind them who the boss is. Stand your ground!",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Resets the morale of the targeted goblin to Confident if it is currently lower",
	Tooltip3 = "Wakes up the targeted goblin",
};

// mod_nggh\hooks\skills\actives\gore_skill.nut
::Nggh_MagicConcept.Strings.gore_skill <- {
	Description = "Ram into the enemy at incredible speed for devastating damage, easily punching through their formation.",
	KilledString = "Crushed",
	Tooltip1 = "Always inflicts at least [color=%damage%]{1}[/color] Hitpoint damage, regardless of armor",
	Tooltip2 = "Has a range of [color=%positive%]{1}[/color] - [color=%positive%]{2}[/color] tiles",
	Tooltip3 = "Can [color=%status%]Stagger[/color] and knock back on a hit",
	Tooltip4 = "Can hit up to 5 targets",
};

// mod_nggh\hooks\skills\actives\gorge_skill.nut
::Nggh_MagicConcept.Strings.gorge_skill <- {
	Description = "A powerful attack that can be used at a distance.",
	Tooltip = "Has a range of [color=%positive%]{1}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\grant_night_vision_skill.nut
::Nggh_MagicConcept.Strings.grant_night_vision_skill <- {
	Description = "A simple chant that lets a group of your men see through the darkness of the night.",
	Tooltip1 = "Removes [color=%status%]Nighttime[/color] penalties from a group of allies",
	Tooltip2 = "[color=%negative%]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\grow_shield_skill.nut
::Nggh_MagicConcept.Strings.grow_shield_skill <- {
	Name = "Grow Shield",
	Description = "Regrow your bark into a protective shield.",
	Tooltip1 = "Grows a shield with [color=%positive%]+20[/color] Melee Defense, [color=%positive%]+20[/color] Ranged Defense and [color=%positive%]32[/color] durability",
	Tooltip2 = "Gain [color=%status%]Shieldwall[/color] for free when growing a new shield",
};

// mod_nggh\hooks\skills\actives\gruesome_feast.nut
::Nggh_MagicConcept.Strings.gruesome_feast <- {
	Description = "Time to eat! You can't grow up if you don't get enough nutrition from corpses.",
	Tooltip1 = "Restores [color=%positive%]{1}[/color] Hitpoints",
	Text = "a random",
	Tooltip2 = "Instantly heals {1} [color=%positive%]injury[/color]",
	Tooltip3 = "You have [color=%positive%]{1}[/color] corpse(s) in your bag",
	Tooltip4 = "[color=%negative%]Too full right now, cannot eat any more corpses[/color]",
};

// mod_nggh\hooks\skills\actives\horrific_scream.nut
::Nggh_MagicConcept.Strings.horrific_scream <- {
	Description = "Blare out a piercing, unworldly sound that is more than likely to distress anyone unfortunate enough to hear it.",
	Tooltip = "Has a range of [color=%positive%]{1}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\horror_skill.nut
::Nggh_MagicConcept.Strings.horror_skill <- {
	Description = "Fill the target's mind with horrific images, weakening their will to fight and even freezing them in place with fear.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Scares the target senseless",
	Tooltip3 = "Can affect up to 7 targets",
};

// mod_nggh\hooks\skills\actives\hyena_bite_skill.nut
::Nggh_MagicConcept.Strings.hyena_bite_skill <- {
	Description = "Rip into your enemy's face with your powerful hyena jaws. Easily causes bleeding.",
	Tooltip = "Inflicts an additional stacking [color=%damage%]{1}[/color] [color=%status%]Bleeding[/color] damage per turn for 2 turns",
};

// mod_nggh\hooks\skills\actives\insects_skill.nut
::Nggh_MagicConcept.Strings.insects_skill <- {
	Description = "Call a swarm of insects to surround a target. I hope it's a cockroach swarm. Cannot be used while engaged in melee.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "[color=%negative%]Cannot be used while engaged in melee[/color]",
};

// mod_nggh\hooks\skills\actives\legend_banshee_scream_skill.nut
::Nggh_MagicConcept.Strings.legend_banshee_scream_skill <- {
	Tooltip = "Has a range of [color=%positive%]{1}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\legend_demon_hound_bite_skill.nut
::Nggh_MagicConcept.Strings.legend_demon_hound_bite_skill <- {
	Description = "Tear an enemy asunder with your cursed teeth. A bite drains the victim's stamina for 3 turns.",
};

// mod_nggh\hooks\skills\actives\legend_grow_greenwood_shield_skill.nut
::Nggh_MagicConcept.Strings.legend_grow_greenwood_shield_skill <- {
	Name = "Grow Greenwood Shield",
	Description = "Regrow your bark into a protective shield.",
	Tooltip1 = "Grows a shield with [color=%positive%]+30[/color] Melee Defense, [color=%positive%]+30[/color] Ranged Defense and [color=%positive%]64[/color] durability",
	Tooltip2 = "Gain [color=%status%]Shieldwall[/color] for free when growing a new shield",
};

// mod_nggh\hooks\skills\actives\legend_infatuate_skill.nut
::Nggh_MagicConcept.Strings.legend_infatuate_skill <- {
	Text = "%s seems to be unaffected by the charm",
};

// mod_nggh\hooks\skills\actives\legend_redback_spider_bite_skill.nut
::Nggh_MagicConcept.Strings.legend_redback_spider_bite_skill <- {
	Description = "A spider bite that can leave nasty wounds. Deals more damage to targets trapped in a web or any other kind of snare.",
};

// mod_nggh\hooks\skills\actives\legend_skin_ghoul_claws_skill.nut
::Nggh_MagicConcept.Strings.legend_skin_ghoul_claws_skill <- {
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Can hit up to 3 targets",
};

// mod_nggh\hooks\skills\actives\legend_skin_ghoul_swallow_whole_skill.nut
::Nggh_MagicConcept.Strings.legend_skin_ghoul_swallow_whole_skill <- {
	Description = "\"Deepthroat\" your foe into your belly. Yum! Tasty, right?",
	Tooltip1 = "Can be used to [color=%status%]Swallow[/color] a target",
	Tooltip2 = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
};

// mod_nggh\hooks\skills\actives\legend_stollwurm_move_skill.nut
::Nggh_MagicConcept.Strings.legend_stollwurm_move_skill <- {
	Description = "Dig your way underground to reach your destination.",
};

// mod_nggh\hooks\skills\actives\legend_stollwurm_move_tail_skill.nut
::Nggh_MagicConcept.Strings.legend_stollwurm_move_tail_skill <- {
	Name = "Burrow Tail",
	Description = "Dig your way underground to reach your destination.",
};

// mod_nggh\hooks\skills\actives\legend_white_wolf_bite_skill.nut
::Nggh_MagicConcept.Strings.legend_white_wolf_bite_skill <- {
	Description = "Rip into your enemy's face with your powerful white wolf jaws.",
};

// mod_nggh\hooks\skills\actives\legend_white_wolf_howl_skill.nut
::Nggh_MagicConcept.Strings.legend_white_wolf_howl_skill <- {
	Description = "A fearsome howl that boosts the fighting spirit of its pack members.",
	Tooltip1 = "Affects allies within [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "[color=%negative%]Can only be used once per battle[/color]",
};

// mod_nggh\hooks\skills\actives\lightning_storm_skill.nut
::Nggh_MagicConcept.Strings.lightning_storm_skill <- {
	Log = "Lightning strikes the battlefield",
};

// mod_nggh\hooks\skills\actives\line_breaker.nut
::Nggh_MagicConcept.Strings.line_breaker <- {
	Description = "Use brute force to knock a target aside so you can advance. Can be used on allies.",
	Tooltip = "Knocks a target aside and moves forward",
};

// mod_nggh\hooks\skills\actives\miasma_skill.nut
::Nggh_MagicConcept.Strings.miasma_skill <- {
	Description = "Release a cloud of noxious gasses that suffocates living beings. The cloud lasts for at least 3 rounds.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Deals [color=%damage%]5[/color]-[color=%damage%]10[/color] poison damage per turn to living targets inside the cloud",
};

// mod_nggh\hooks\skills\actives\move_tail_skill.nut
::Nggh_MagicConcept.Strings.move_tail_skill <- {
	Description = "Move the tail closer to the body.",
};

// mod_nggh\hooks\skills\actives\nightmare_skill.nut
::Nggh_MagicConcept.Strings.nightmare_skill <- {
	Description = "Infuse a terrible nightmare that damages the mind of your target.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Damage is increased by [color=%positive%]{1}%[/color] of your current Resolve",
	Tooltip3 = "Damage is reduced by the target's Resolve",
	Tooltip4 = "Target's Resolve: [color=#0b0084]{1}[/color]",
	Tooltip5 = "Estimated damage: [color=%damage%]{1}[/color] - [color=%damage%]{2}[/color]",
	Tooltip6 = "Your Resolve: [color=#0b0084]{1}[/color]",
	Tooltip7 = "Hitpoints healed: [color=%positive%]{1}[/color] - [color=%positive%]{2}[/color]",
	Tooltip8 = "[color=#0b0084]Damage modifiers[/color]:",
	Tooltip9 = "From yourself: [color=%positive%]{1}%[/color]",
	Tooltip10 = "From target: [color={1}]{2}%[/color]",
	Tooltip11 = "Total: [color=%positive%]{1}%[/color] more damage",
	Tooltip12 = "Total: Unchanged",
	Tooltip13 = "Total: [color=%negative%]{1}%[/color] less damage",
};

// mod_nggh\hooks\skills\actives\raise_undead.nut
::Nggh_MagicConcept.Strings.raise_undead <- {
	Description = "Raise a corpse back to life as an undead that faithfully follows your bidding.",
};

// mod_nggh\hooks\skills\actives\root_skill.nut
::Nggh_MagicConcept.Strings.root_skill <- {
	Description = "Unleash roots from the ground to ensnare your foes. Fatigue and AP costs are reduced while it is raining and with staff mastery.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Can hit up to 7 targets",
	Tooltip3 = "Traps targets in vines",
};

// mod_nggh\hooks\skills\actives\serpent_bite_skill.nut
::Nggh_MagicConcept.Strings.serpent_bite_skill <- {
	Description = "A bite from a giant snake can hurt a \"little\" bit.",
	KilledString = "Bitten to bits",
	Tooltip = "Has a range of [color=%positive%]{1}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\serpent_hook_skill.nut
::Nggh_MagicConcept.Strings.serpent_hook_skill <- {
	Name = "Serpent Drag",
	Description = "Constrict a target and drag them closer to you, breaking any defensive stance they had. Can be used on allies.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "[color=%status%]Staggers[/color] the target, or allies with a [color=%positive%]50%[/color] chance",
	Tooltip3 = "Has a [color=%positive%]{1}%[/color] chance to [color=%status%]Disarm[/color] on a hit",
	Log1 = "{1} fails to drag in {2}",
	Log2 = "{1} drags in {2}",
	Log3 = "{1} has staggered {2} for one turn",
	Log4 = "{1} has disarmed {2} for one turn",
};

// mod_nggh\hooks\skills\actives\sleep_skill.nut
::Nggh_MagicConcept.Strings.sleep_skill <- {
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Puts the target to [color=%status%]Sleep[/color]",
	Log1 = "{1} can not be put to sleep.",
	Log2 = "{1} resists the urge to sleep thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log3 = "{1} falls to sleep (Chance: {2}, Rolled: {3})",
	Tooltip3 = "Extremely high magic resistance",
	Tooltip4 = "Why?",
	Tooltip5 = "Immune to Sleep",
	Tooltip6 = "Stunned",
	Tooltip7 = "Allied",
	Tooltip8 = "Mindless",
	Tooltip9 = "Target's Resolve: [color=#0b0084]{1}[/color]",
	Tooltip10 = "{1} Default bonus",
	Tooltip11 = "{1} Too close",
	Tooltip12 = "{1} Failed attempt(s)",
	Tooltip13 = "Your Resolve: [color=#0b0084]{1}[/color]",
	Tooltip14 = "{1} Overslept perk",
	Tooltip15 = "{1} Sensitive",
	Tooltip16 = "{1} Insensitive",
	Tooltip17 = "{1} Intimidated",
	Tooltip18 = "{1} Surrounded",
	Tooltip19 = "{1} Allies nearby",
};

// mod_nggh\hooks\skills\actives\spider_bite_skill.nut
::Nggh_MagicConcept.Strings.spider_bite_skill <- {
	Description = "A spider bite that can leave nasty wounds. Deals more damage to targets trapped in a web or any other kind of snare.",
	KilledString = "Ripped to shreds",
};

// mod_nggh\hooks\skills\actives\swallow_whole_skill.nut
::Nggh_MagicConcept.Strings.swallow_whole_skill <- {
	Description = "\"Deepthroat\" your foe into your belly. Yum! Tasty, right?",
	Tooltip1 = "Can be used to [color=%status%]Swallow[/color] a target",
	Tooltip2 = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
};

// mod_nggh\hooks\skills\actives\sweep_skill.nut
::Nggh_MagicConcept.Strings.sweep_skill <- {
	Description = "Swing your mighty hand to the side, damaging multiple targets unlucky enough to get hit. May knock them back.",
	Tooltip1 = "Can hit up to 3 targets and never hits allies",
	Tooltip2 = "May knock back on a hit",
};

// mod_nggh\hooks\skills\actives\tail_slam_big_skill.nut
::Nggh_MagicConcept.Strings.tail_slam_big_skill <- {
	Name = "Tail Thresh",
	Description = "Thresh your tail recklessly to hit every target around you, friend and foe alike. Has a chance to stun targets for one turn.",
	KilledString = "Crushed",
	Tooltip1 = "Has [color=%negative%]{1}%[/color] chance to hit",
	Tooltip2 = "Has a chance to [color=%status%]Daze[/color], [color=%status%]Stun[/color] or [color=%status%]Knock Back[/color] on a hit",
	Tooltip3 = "Never hits yourself or your own kind",
	Tooltip4 = "Can hit up to 6 targets",
};

// mod_nggh\hooks\skills\actives\tail_slam_skill.nut
::Nggh_MagicConcept.Strings.tail_slam_skill <- {
	Name = "Tail Sweep",
	Description = "Swing your tail in a wide arc that hits three adjacent tiles in counter-clockwise order. Never hits yourself.",
	KilledString = "Crushed",
	Tooltip1 = "Has [color=%negative%]{1}%[/color] chance to hit",
	Tooltip2 = "Has a chance to [color=%status%]Daze[/color], [color=%status%]Stun[/color] or [color=%status%]Knock Back[/color] on a hit",
	Tooltip3 = "Never hits yourself or your own kind",
	Tooltip4 = "Can hit up to 3 targets",
};

// mod_nggh\hooks\skills\actives\tail_slam_split_skill.nut
::Nggh_MagicConcept.Strings.tail_slam_split_skill <- {
	Name = "Tail Split",
	Description = "A wide overhead swing of your tail, made for reach rather than force, that hits two tiles in a straight line.",
	KilledString = "Crushed",
	Tooltip1 = "Has a chance to [color=%status%]Daze[/color], [color=%status%]Stun[/color] or [color=%status%]Knock Back[/color] on a hit",
	Tooltip2 = "Never hits yourself or your own kind",
	Tooltip3 = "Can hit up to 2 targets",
};

// mod_nggh\hooks\skills\actives\teleport_skill.nut
::Nggh_MagicConcept.Strings.teleport_skill <- {
	Description = "Teleport away using an unknown power that drops the surrounding temperature towards absolute zero.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Creates snow tiles and inflicts [color=%status%]Chilled[/color] on anyone nearby",
	Tooltip3 = "Teleports instantly",
};

// mod_nggh\hooks\skills\actives\throw_balls.nut
::Nggh_MagicConcept.Strings.throw_balls <- {
	Tooltip = "Has a [color=%positive%]{1}%[/color] chance to [color=%status%]Stagger[/color] on a hit",
	Log = "{1} has staggered {2} for 2 turns",
};

// mod_nggh\hooks\skills\actives\throw_dirt_skill.nut
::Nggh_MagicConcept.Strings.throw_dirt_skill <- {
	Description = "Playing nice won't win you every fight; a dirty trick can easily boost your odds. Wild Nomad used Sand-Attack!",
	Tooltip = "Throws dirt or sand in the enemy's face",
};

// mod_nggh\hooks\skills\actives\unstoppable_charge_skill.nut
::Nggh_MagicConcept.Strings.unstoppable_charge_skill <- {
	Description = "Charge forward with unbelievable speed and ram into the enemy formation. Can knock back or stun. Cannot be used in melee.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "May [color=%status%]Stun[/color] or knock back nearby foes",
	Tooltip3 = "[color=%negative%]Cannot be used while engaged in melee[/color]",
	Tooltip4 = "[color=%negative%]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\uproot_skill.nut
::Nggh_MagicConcept.Strings.uproot_skill <- {
	Description = "Send out roots to hold and damage enemies in a straight line.",
	KilledString = "Crushed",
	Tooltip = "Can target an empty tile and hits up to 3 tiles in a line",
};

// mod_nggh\hooks\skills\actives\uproot_small_skill.nut
::Nggh_MagicConcept.Strings.uproot_small_skill <- {
	Description = "Send out roots to hold and damage an enemy.",
	KilledString = "Crushed",
};

// mod_nggh\hooks\skills\actives\warcry.nut
::Nggh_MagicConcept.Strings.warcry <- {
	Description = "A deafening roar that can easily scare the wits out of your foes and raise the morale of your warriors.",
	Tooltip1 = "Affects everyone within [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Triggers a positive morale check on allies or rallies them",
	Tooltip3 = "Triggers a negative morale check on enemies",
	Tooltip4 = "Wakes up anyone within range",
	Tooltip5 = "[color=%negative%]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\wardog_bite.nut
::Nggh_MagicConcept.Strings.wardog_bite <- {
	Name = "Wardog Bite",
	Description = "Rip into your enemy's face with your powerful dog jaws. Does poorly against armor.",
};

// mod_nggh\hooks\skills\actives\warhound_bite.nut
::Nggh_MagicConcept.Strings.warhound_bite <- {
	Name = "Warhound Bite",
	Description = "Rip into your enemy's face with your powerful hound jaws. Does poorly against armor.",
};

// mod_nggh\hooks\skills\actives\web_skill.nut
::Nggh_MagicConcept.Strings.web_skill <- {
	Description = "Shoot a web of silk to ensnare an opponent, rooting them in place and halving their damage, defenses and Initiative. Deals no damage.",
	Tooltip = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
};

// mod_nggh\hooks\skills\actives\werewolf_bite.nut
::Nggh_MagicConcept.Strings.werewolf_bite <- {
	Description = "Tear an enemy asunder with your teeth.",
};

// mod_nggh\hooks\skills\actives\wither_skill.nut
::Nggh_MagicConcept.Strings.wither_skill <- {
	Description = "Wither a target for 3 turns, reducing their damage, Initiative, Maximum Fatigue and Block by [color=%negative%]30%[/color] and their Fatigue Recovery by [color=%negative%]15[/color]. The effect weakens by a third each turn.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Only affects living beings",
};

// mod_nggh\hooks\skills\actives\wolf_bite.nut
::Nggh_MagicConcept.Strings.wolf_bite <- {
	Name = "Wolf Bite",
	Description = "Rip into your enemy's face with your powerful wolf jaws. Does poorly against armor.",
	KilledString = "Mangled",
};

// mod_nggh\hooks\skills\effects\berserker_rage_effect.nut
::Nggh_MagicConcept.Strings.berserker_rage_effect <- {
	Tooltip1 = "Has [color=%negative%]{1}[/color] stack(s) of rage",
	Tooltip2 = "[color=%positive%]+{1}[/color] Attack Damage",
	Tooltip3 = "[color=%positive%]+{1}[/color] Resolve",
	Tooltip4 = "[color=%positive%]+{1}[/color] Initiative",
	Tooltip5 = "Takes [color=%positive%]{1}%[/color] less Hitpoint damage",
};

// mod_nggh\hooks\skills\effects\charmed_effect.nut
::Nggh_MagicConcept.Strings.charmed_effect <- {
	Text = "%s (%i %s left)",
};

// mod_nggh\hooks\skills\effects\fake_charmed_effect.nut
::Nggh_MagicConcept.Strings.fake_charmed_effect <- {
	Text = "This character has been charmed by you. He no longer has any control over his actions and is a puppet that has no choice but to obey his e-girl overlord, your everyday simp no more no less.",
	Tooltip = "[color=%positive%]+20[/color] Resolve",
};

// mod_nggh\hooks\skills\effects\gruesome_feast_effect.nut
::Nggh_MagicConcept.Strings.gruesome_feast_effect <- {
	Text = "This character has eaten a fine meal of live prey.",
	Tooltip1 = "[color=%positive%]+120[/color] Hitpoints",
	Tooltip2 = "[color=%positive%]+30[/color] Resolve",
	Tooltip3 = "[color=%positive%]+20[/color]-[color=%positive%]25[/color] damage with no weapon or a two-handed melee weapon, otherwise [color=%positive%]+10[/color]-[color=%positive%]12[/color]",
	Tooltip4 = "[color=%positive%]+10[/color] Melee Skill",
	Tooltip5 = "[color=%positive%]+6[/color] Melee Defense",
	Tooltip6 = "[color=%negative%]-6[/color] Ranged Defense",
	Tooltip7 = "[color=%negative%]-10[/color] Initiative",
	Tooltip8 = "[color=%positive%]+300[/color] Hitpoints",
	Tooltip9 = "[color=%positive%]+60[/color] Resolve",
	Tooltip10 = "[color=%positive%]+40[/color]-[color=%positive%]60[/color] damage with no weapon or a two-handed melee weapon, otherwise [color=%positive%]+20[/color]-[color=%positive%]30[/color]",
	Tooltip11 = "[color=%positive%]+20[/color] Melee Skill",
	Tooltip12 = "[color=%positive%]+12[/color] Melee Defense",
	Tooltip13 = "[color=%negative%]-12[/color] Ranged Defense",
	Tooltip14 = "[color=%negative%]-25[/color] Initiative",
};

// mod_nggh\hooks\skills\effects\swallowed_whole_effect.nut
::Nggh_MagicConcept.Strings.swallowed_whole_effect <- {
	Text = "This character has devoured [color={1}]{2}[/color] and is holding them hostage in their belly.",
	Tooltip1 = "[color=%positive%]+25%[/color] Resolve",
	Tooltip2 = "[color=%positive%]15%[/color] less damage taken",
	Tooltip3 = "Saps Hitpoints and armor from the devoured victim every round",
};

// mod_nggh\hooks\skills\perks\perk_legend_unburdened.nut
::Nggh_MagicConcept.Strings.perk_legend_unburdened <- {
	Tooltip = "Only receives [color=%positive%]{1}%[/color] of any Hitpoint damage from attacks",
};

// mod_nggh\hooks\skills\perks\perk_nine_lives.nut
::Nggh_MagicConcept.Strings.perk_nine_lives <- {
	Text1 = "%s (%i life left)",
	Text2 = "%s (%i lives left)",
	Tooltip = "Extra lives left: [color=%positive%]{1}[/color]",
};

// mod_nggh\hooks\skills\racial\alp_racial.nut
::Nggh_MagicConcept.Strings.alp_racial <- {
	Name = "Partly Exist In Dreams",
	Description = "Highly resistant to ranged and piercing attacks, as part of its real body only exists in a dream. It has a habit of haunting and stalking its prey.",
	Tooltip1 = "[color=%negative%]-15%[/color] melee damage",
	Tooltip2 = "[color=%negative%]-15%[/color] ranged damage",
	Tooltip3 = "[color=%positive%]Resistant[/color] to piercing and ranged damage",
	Tooltip4 = "[color=%negative%]Vulnerable[/color] to fire damage",
	Tooltip5 = "Causes allied Alps to teleport after taking damage",
};

// mod_nggh\hooks\skills\racial\champion_racial.nut
::Nggh_MagicConcept.Strings.champion_racial <- {
	Description = "The toughest among the strong. Who dares to challenge them?",
	Tooltip1 = "[color=%positive%]+{1}%[/color] Hitpoints",
	Tooltip2 = "[color=%positive%]+{1}%[/color] Attack Damage",
	Tooltip3 = "[color=%positive%]+{1}%[/color] Initiative",
	Tooltip4 = "[color=%positive%]+{1}%[/color] Melee Skill",
	Tooltip5 = "[color=%positive%]+{1}%[/color] Ranged Skill",
	Tooltip6 = "[color=%positive%]+{1}%[/color] Melee Defense",
	Tooltip7 = "[color=%positive%]+{1}%[/color] Ranged Defense",
	Tooltip8 = "[color=%positive%]+{1}%[/color] Resolve",
	Tooltip9 = "[color=%positive%]+{1}%[/color] Max Fatigue",
};

// mod_nggh\hooks\skills\racial\ghost_racial.nut
::Nggh_MagicConcept.Strings.ghost_racial <- {
	Description = "This character doesn't have an actual body or a definite form, making it extremely hard to hit.",
};

// mod_nggh\hooks\skills\racial\goblin_ambusher_racial.nut
::Nggh_MagicConcept.Strings.goblin_ambusher_racial <- {
	Name = "Poisonous Weapon",
	Description = "Goblins love using poison to weaken their prey. Rather than killing the victim, this poison slows them down and keeps them from getting away.",
	Tooltip = "Has a [color=%positive%]{1}%[/color] chance to inflict [color=%status%]Goblin Poisoned[/color] with each weapon attack",
};

// mod_nggh\hooks\skills\racial\goblin_shaman_racial.nut
::Nggh_MagicConcept.Strings.goblin_shaman_racial <- {
	Name = "Take the Initiative",
	Description = "Has a higher chance to act first at the start of each battle.",
	Tooltip = "[color=%positive%]+100[/color] Initiative for turn order during the first round",
};

// mod_nggh\hooks\skills\racial\legend_bog_unhold_racial.nut
::Nggh_MagicConcept.Strings.legend_bog_unhold_racial <- {
	Name = "Bog Unhold Regeneration",
	Description = "Unholds have unbelievable regeneration that no other creature can match, easily regrowing a missing limb within hours. This one carries the stink of the swamp.",
	Tooltip1 = "Regenerates [color=%positive%]{1}%[/color] of maximum Hitpoints each turn",
	Tooltip2 = "[color=%status%]Poisoned[/color] no longer stops Hitpoint regeneration",
	Log = "{1} heals for {2} points",
};

// mod_nggh\hooks\skills\racial\legend_greenwood_schrat_racial.nut
::Nggh_MagicConcept.Strings.legend_greenwood_schrat_racial <- {
	Name = "Living Heartwood",
	Description = "As guardians of the forest, Heartwood Schrats have an incredibly resilient body that no other wood can match. Any broken part of its body can grow into a living schrat.",
	Tooltip1 = "Takes [color=%positive%]{1}%[/color] less damage while a shield is equipped",
	Tooltip2 = "Has a [color=%positive%]{1}%[/color] chance to spawn a Greenwood Sapling after taking at least [color=%positive%]{2}[/color] Hitpoint damage",
	Tooltip3 = "[color=%positive%]Resistant[/color] to ranged and piercing damage",
};

// mod_nggh\hooks\skills\racial\legend_redback_spider_racial.nut
::Nggh_MagicConcept.Strings.legend_redback_spider_racial <- {
	Name = "Redback Venom",
	Description = "An even more dangerous giant spider. Its venom is the deadliest of all and can cause paralysis.",
	Tooltip1 = "Has an extremely potent venom",
	Tooltip2 = "Has a [color=%positive%]{1}%[/color] chance to [color=%status%]Stun[/color] on a hit",
	Tooltip3 = "Deals [color=%positive%]100%[/color] more armor-ignoring damage against [color=%status%]Rooted[/color] targets, or [color=%positive%]50%[/color] more against [color=%status%]Stunned[/color] targets",
	Log1 = "{1} is poisoned",
	Log2 = "{1} is stunned",
};

// mod_nggh\hooks\skills\racial\legend_rock_unhold_racial.nut
::Nggh_MagicConcept.Strings.legend_rock_unhold_racial <- {
	Name = "Rock Unhold Regeneration",
	Description = "Unholds have unbelievable regeneration that no other creature can match, easily regrowing a missing limb within hours. This one has especially resilient skin, like a suit of armor.",
	Tooltip1 = "Regenerates [color=%positive%]{1}%[/color] of maximum armor each turn",
	Tooltip2 = "Regenerates [color=%positive%]{1}%[/color] of maximum Hitpoints each turn",
	Tooltip3 = "Hitpoint regeneration stops while [color=%status%]Poisoned[/color]",
	Tooltip4 = "[color=%positive%]Resistant[/color] to piercing, cutting and burning damage",
	Tooltip5 = "[color=%negative%]Vulnerable[/color] to blunt damage",
	Log1 = "{1} regenerated {2} points of body armor",
	Log2 = "{1} regenerated {2} points of head armor",
};

// mod_nggh\hooks\skills\racial\legend_werewolf_racial.nut
::Nggh_MagicConcept.Strings.legend_werewolf_racial <- {
	Description = "Gains additional damage based on missing Hitpoints.",
	Tooltip = "[color=%positive%]+{1}[/color] Attack Damage",
};

// mod_nggh\hooks\skills\racial\lindwurm_racial.nut
::Nggh_MagicConcept.Strings.lindwurm_racial <- {
	Name = "Acidic Blood",
	Description = "This beast has some of the most dangerous blood there is, able to dissolve most kinds of armor.",
	Tooltip = "Splashes acidic blood on melee attackers",
};

// mod_nggh\hooks\skills\racial\schrat_racial.nut
::Nggh_MagicConcept.Strings.schrat_racial <- {
	Name = "Living Wood",
	Description = "As guardians of the forest, Schrats have an incredibly resilient wooden body. Any broken part of its body can grow into a living schrat.",
	Tooltip1 = "Takes [color=%positive%]{1}%[/color] less damage while a shield is equipped",
	Tooltip2 = "Has a [color=%positive%]{1}%[/color] chance to spawn a Sapling after taking at least [color=%positive%]{2}[/color] Hitpoint damage",
	Tooltip3 = "[color=%positive%]Resistant[/color] to ranged and piercing damage",
	Tooltip4 = "[color=%negative%]Vulnerable[/color] to fire damage",
};

// mod_nggh\hooks\skills\racial\serpent_racial.nut
::Nggh_MagicConcept.Strings.serpent_racial <- {
	Name = "Tough Scales",
	Description = "Serpents have tough scales that protect them from high heat and can deflect firearm shots, making them quite resistant to those kinds of attacks.",
	Tooltip1 = "[color=%positive%]+15[/color] Initiative for turn order while engaged in melee",
	Tooltip2 = "Takes [color=%positive%]33%[/color] less fire damage",
};

// mod_nggh\hooks\skills\racial\skeleton_racial.nut
::Nggh_MagicConcept.Strings.skeleton_racial <- {
	Name = "Resistant against Ranged Attacks",
	Description = "Piercing and ranged attacks are not very effective against this character.",
	Tooltip1 = "Is [color=%positive%]resistant[/color] against piercing, burning or ranged Damage",
	Tooltip2 = "Takes [color=%positive%]25%[/color] less damage to Hitpoints",
};

// mod_nggh\hooks\skills\racial\spider_racial.nut
::Nggh_MagicConcept.Strings.spider_racial <- {
	Name = "Webknecht Venom",
	Description = "Giant spiders are dangerous to play with, especially with their deadly venom.",
	Tooltip1 = "Inflicts [color=%damage%]{1}[/color] poison damage per turn, for {2} turns",
	Tooltip2 = "Deals [color=%positive%]100%[/color] more armor-ignoring damage against [color=%status%]Rooted[/color] targets, or [color=%positive%]50%[/color] more against [color=%status%]Stunned[/color] targets",
	Log = "{1} is poisoned",
};

// mod_nggh\hooks\skills\racial\trickster_god_racial.nut
::Nggh_MagicConcept.Strings.trickster_god_racial <- {
	Name = "Godly Regeneration",
	Description = "An unimaginable scene unfolds before your eyes. Is this regeneration?",
	Tooltip = "Regenerates [color=%positive%]6%[/color] of maximum Hitpoints per turn",
};

// mod_nggh\hooks\skills\racial\unhold_racial.nut
::Nggh_MagicConcept.Strings.unhold_racial <- {
	Name = "Unhold Regeneration",
	Description = "Unholds have unbelievable regeneration that no other creature can match, easily regrowing a missing limb within hours.",
	Tooltip1 = "Regenerates [color=%positive%]{1}%[/color] of maximum Hitpoints each turn",
	Tooltip2 = "Hitpoint regeneration stops while [color=%status%]Poisoned[/color]",
	Log = "{1} heals for {2} points",
};

// mod_nggh\hooks\skills\traits\legend_charming_trait.nut
::Nggh_MagicConcept.Strings.legend_charming_trait <- {
	Tooltip = "[color=%positive%]+{1}%[/color] chance to successfully charm a target",
};

// mod_nggh\hooks\skills\traits\legend_seductive_trait.nut
::Nggh_MagicConcept.Strings.legend_seductive_trait <- {
	Tooltip = "[color=%positive%]+{1}%[/color] chance to successfully charm a target",
};

// mod_nggh\hooks\ui\screens\world\modules\camp_screen\camp_barber_dialog_module.nut
::Nggh_MagicConcept.Strings.camp_barber_dialog_module <- {
	Title = "Barber",
	SubTitle = "Customize the appearance of your mercenaries at the barber",
};

// mod_nggh\hooks\ui\screens\world\modules\world_town_screen\town_barber_dialog_module.nut
::Nggh_MagicConcept.Strings.town_barber_dialog_module <- {
	Title = "Barber",
	SubTitle = "Customize the appearance of your mercenaries at the barber",
};

// scripts\!mods_preload\nggh_mod_modsettings.nut
::Nggh_MagicConcept.Strings.nggh_mod_modsettings <- {
	Text1 = "Important",
	Text2 = "This section contains settings for some of the most important mechanisms in this mod.",
	Text3 = "Nerfed Inhuman Players",
	Text4 = "Determines whether the charmed units you get have original or nerfed stats, it also affects the effect and efficiency of certain skills when those skills are used by player.",
	Text5 = "Cosmetic Helmet",
	Text6 = "Determines whether a beast-type player can make use of helmets or not. If enable, helmets only have decorative purpose for beast-type players.",
	Text7 = "Charm In Arena",
	Text8 = "Determines whether you can use [color={1}]Captive Charm[/color] in the arena.",
	Text9 = "Simp No More",
	Text10 = "Determines whether simps will betray you if the right conditions are met.",
	Text11 = "Skip Kraken vs Kraken",
	Text12 = "If checked, allows you to skip the kraken vs kraken fight at the start of [color={1}]Beast of Beasts[/color] origin.",
	Text13 = "Recruit Hexe Event Chance (%)",
	Text14 = "The chance to meet an event where you have the option to recruit the hexe to your party while doing the \'Protect Firstborn From Witches\' Contract. The chance is double for legendary contract, playing \'Hexe\' origin can triple the chance. [color={1}]Only inputs an integer number. Words or symbols are not allowed.[/color]",
	Text15 = "Max Number of Recruited Hexen per Campaign",
	Text16 = "The maximum number of recruited hexen in your current roster (excluding the \'Elder Hexe\' backgound). As long as you haven't reach the maximun number, you can meet the recruitment event. Playing \'Hexe\' origin allows you to have 3 times more than usual.",
	Text17 = "Hexe Origin Ritual",
	Text18 = "This section contains settings for the Ritual event that is tied with the [color={1}]Elder Hexe[/color] background from Hexe origin.",
	Text19 = "Is Lose Simp Level When Failing",
	Text20 = "If checked, when you fail this ritual event, all your charmed characters also lose [color={1}]1[/color] simp level. This level loss has [color={2}]60%[/color] to be reversed if you successfully perform the next ritual.",
	Text21 = "Cooldown",
	Text22 = "Determines how many days till the next mandatory Hexe Origin Ritual comes up again.",
	Text23 = "Standard Modifier",
	Text24 = "An important factor to determine the offerings value. The higher it is, the more you have to sacrifice for the event. [color={1}]Only inputs a postive float or integer number. Words or symbols are not allowed.[/color].\n\nExamples: \n• \'1.1\' is valid.\n• \'-1.1\' is invalid.\n• \'1\' is valid",
	Text25 = "Randomized Factor Min (%)",
	Text26 = "The minimum range of the randomized factor. [color={1}]Only inputs an integer number. Words or symbols are not allowed.[/color]",
	Text27 = "Randomized Factor Max (%)",
	Text28 = "The maximum range of the randomized factor. [color={1}]Only inputs an integer number and please do not exceed 500. Words or symbols are not allowed.[/color]",
	Text29 = "Unlucky Chance (%)",
	Text30 = "The chance for the Ritual event to ask for more sacrifice than usual. [color={1}]Only inputs an integer number. Words or symbols are not allowed.[/color]",
	Text31 = "Unlucky Sacrifice Multiplier",
	Text32 = "A multiplier factor for how much sacrifice are needed when you get the unlucky roll. [color={1}]Only inputs a postive float or integer number. Words or symbols are not allowed.[/color].\n\nExamples: \n• \'1.1\' is valid.\n• \'-1.1\' is invalid.\n• \'1\' is valid",
	Text33 = "Randomized Stats",
	Text34 = "This section contains settings for the randomized enemy stats system which will make any enemy to have chance to reroll its stats within a lower/upper (min/max) limit.\n\n[color=#4f1800][u]Affected Stats:[/u][/color]\n• [color={1}]Hitpoints[/color]\n• [color={2}]Resolve[/color]\n• [color={3}]Fatigue[/color]\n• [color={4}]Initiative[/color]\n• [color={5}]Melee Skill[/color]\n• [color={6}]Melee Defense[/color]\n• [color={7}]Ranged Skill[/color]\n• [color={8}]Ranged Defense[/color]",
	Text35 = "Is Enabled",
	Text36 = "Turns [color={1}]ON[/color]/[color={2}]OFF[/color] this Randomized Stats system.",
	Text37 = "Chance (%)",
	Text38 = "The chance for an enemy to get its stats randomized. [color={1}]Only inputs an integer number. Words or symbols are not allowed.[/color]",
	Text39 = "Default Lower Limit (%)",
	Text40 = "The percentage of the original stats to be used as the lower limit when randomizing stats. [color={1}]Only inputs an integer number. Words or symbols are not allowed.[/color]",
	Text41 = "Default Upper Limit (%)",
	Text42 = "The percentage of the original stats to be used as the upper limit when randomizing stats. [color={1}]Only inputs an integer number. Words or symbols are not allowed.[/color]",
};

// scripts\entity\tactical\enemies\nggh_mod_true_necromancer.nut
::Nggh_MagicConcept.Strings.nggh_mod_true_necromancer <- {
	Name = "NgGH the True Necromancer",
	Log1 = "[color={1}]Cheater!!! DIE.....[/color]",
	Log2 = "Such pitiful lucky hits can\'t kill {1}",
};

// scripts\entity\tactical\minions\nggh_mod_alp_shadow_demon.nut
::Nggh_MagicConcept.Strings.nggh_mod_alp_shadow_demon <- {
	Text = "Shadow Demon",
	Tooltip = "Darkness reigns this place, be fear and be cautious.",
};

// scripts\entity\tactical\minions\nggh_mod_legend_greenwood_schrat_small_minion.nut
::Nggh_MagicConcept.Strings.nggh_mod_legend_greenwood_schrat_small_minion <- {
	CorpseName = "A {1}",
};

// scripts\entity\tactical\minions\nggh_mod_schrat_small_minion.nut
::Nggh_MagicConcept.Strings.nggh_mod_schrat_small_minion <- {
	CorpseName = "A {1}",
};

// scripts\entity\tactical\minions\nggh_mod_spider_minion.nut
::Nggh_MagicConcept.Strings.nggh_mod_spider_minion <- {
	Name = "Webknecht Spiderling",
	CorpseName = "A Small Webknecht",
};

// scripts\entity\tactical\nggh_mod_inhuman_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_inhuman_player <- {
	Tooltip = "Light Wounds ({1} day{2})",
	KilledBy1 = "Devoured by a Nachzehrer",
	KilledBy2 = "Committed Suicide",
	KilledBy3 = "Killed in battle",
	Text = " by {1}",
};

// scripts\entity\tactical\player_beast\nggh_mod_ghoul_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghoul_player <- {
	Text1 = "Had a great meal",
	Text2 = "Starved",
};

// scripts\entity\tactical\player_beast\nggh_mod_kraken_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_player <- {
	Text = "{1}\'s Irrlicht",
};

// scripts\entity\tactical\player_beast\nggh_mod_lindwurm_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_lindwurm_player <- {
	Text = "{1}\'s Tail",
};

// scripts\entity\tactical\player_beast\nggh_mod_lindwurm_tail_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_lindwurm_tail_player <- {
	Name = "Lindwurm Tail",
	Log1 = "{1} is reborn by the power of the Lorekeeper!",
	Log2 = "{1} has nine lives!",
	Log3 = "{1}\'s armor is hit for [b]{2}[/b] damage",
	Text = "Suffered an injury",
	Log4 = "{1}\'s {2} is hit for [b]{3}[/b] damage and suffers {4}!",
	Log5 = "{1}\'s {2} is hit for [b]{3}[/b] damage",
};

// scripts\entity\tactical\player_beast\nggh_mod_luft_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_luft_player <- {
	Text1 = "The Rat Enjoyer",
	Text2 = "Luft",
};

// scripts\entity\tactical\player_beast\nggh_mod_spider_eggs_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_spider_eggs_player <- {
	Log1 = "Fails to spawn Webknecht due to insufficient space",
	Log2 = "A Webknecht hatches from an egg",
};

// scripts\entity\tactical\siege_weapons\nggh_mod_mortar_entity.nut
::Nggh_MagicConcept.Strings.nggh_mod_mortar_entity <- {
	Name = "Mortar",
};

// scripts\events\events\nggh_mod_found_spider_eggs_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_found_spider_eggs_event <- {
	Title = "Deep in the forest...",
	Text1 = "Time to go back",
	Text2 = "Found a new queen",
	Text3 = "We always need one more Webknecht",
	Text4 = "Webknecht Eggs are certainly useful",
	Tooltip1 = "Your roster: [color=%positive%]{1}[/color]/[color=%negative%]{2}[/color]",
	Tooltip2 = "Webknecht Eggs have joined the {1}",
	Tooltip3 = "A Webknecht has joined the {1} ({2})",
	Text5 = "[img]gfx/ui/events/event_110.png[/img]%guide% seems to know this forest, it's behavior suggesting you follow it. As %guide% stops, you can tell this place must be one of the darkest places in the forest. You can see in the dark distance giant spiders the same as %guide% scuttling all over the place. They don't come at you as if somehow recognizing you as one of their own. While most of them act like you don't even exist a few would seem to follow %guide%. They seem willing to join your company.",
};

// scripts\events\events\nggh_mod_hexe_origin_ritual_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_ritual_event <- {
	Title = "At some place...",
	Text1 = "A price i have to pay.",
	Tooltip1 = "You sacrifice [color=%negativeEvent%]{1}[/color] Crowns",
	Tooltip2 = "You sacrifice {1}",
	Tooltip3 = "{1} is lifted from the curse",
	Text2 = "The curse is lifted. I have regained my beauty",
	Tooltip4 = "{1} regains the lost simp level",
	Text3 = "Blessed",
	Tooltip5 = "{1} is blessed with power",
	Text4 = "No! This can\'t be.",
	Text5 = "Cursed for not collecting enough offerings",
	Tooltip6 = "{1} is cursed",
	Text6 = "Maybe at a later time.",
	Tooltip7 = "[color=%damage%]--- Demanded Offerings ---[/color]",
	Text7 = "To arms!",
	Text8 = "{1} loves me",
	Text9 = "{1} scares me",
	Text10 = "Witch Hunters",
	Text11 = "Brave men sent from [color={1}]{2}[/color] to vanquish heretics.",
	Text12 = "[img]gfx/ui/events/event_36.png[/img]%hexe% finishes her preparation for the offerings. Her servants also stand in line, all that is left is a chant to start off the ritual.\n\nWhile speaking the unholy lines, a gust of pure blackness would engulf you and your thralls. It happens so quick, the offerings have already disappeared into the black void. And then a whisper could be heard from behind you %SPEECH_ON%Your offerings please me...%SPEECH_OFF%%hexe% let out a sigh of relief. So this is what must be done every week... Is such a price worth eternal beauty and power?",
	Text13 = "[img]gfx/ui/events/event_12.png[/img]%hexe% hurriedly finishes her preparation for the offerings but things aren't right. %hexe% has the feeling she hasn't gathered enough offerings for the ritual. Her mind racing, she wonders what could happen if she arose the ire of her master.\n\nSuddenly, a black wind would come forth. A chill running through her spine as she can at first hear whisperings in her mind but without a moments notice the whispers would become screams of rage. %SPEECH_ON%Such a pitiful offering, you dare think this is worthy of my attention!%SPEECH_OFF%Pain can be felt all over %hexe%'s body, she screams out a cry of agony. %hexe% can feel her false youth being torn from her as she watches her hands wrinkle and age rapidly. Even her own power feels weaker and weaker. %hexe% breaks down and begs for forgiveness, she wishes her god to pity her and give her another chance.%SPEECH_ON%There won't be next time. I expect a worthy offering next time. If you fail me, death will be a blessing once I'm done with you. %SPEECH_OFF%Still shivering, %hexe% forces herself to stand up. Her true form has been revealed and her power has been sapped so gathering the offerings will be a little harder but she has no other choice. She must gather more offerings or eternal torment awaits her.",
	Text14 = "[img]gfx/ui/events/event_140.png[/img] In addition to the blessing, you may offer some more to allow one of your chosen followers grants a gift of power. What is your answer? And who will you choose?",
	Text15 = "[img]gfx/ui/events/event_43.png[/img]%SPEECH_START%That\'s it! We catch you red handed, witch. Burn her! Hang her! Don\'t let her bring her malice curse to our town.%SPEECH_OFF% A man shouts.\n\nWell-armed men starts to pour out from all side, they must be witch hunters hired by %town%. %hexe% silently thinks.%SPEECH_ON%Those bastards surely want me dead and at a time likes this.%SPEECH_OFF%",
};

// scripts\events\events\nggh_mod_hexe_origin_witch_hunter_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event <- {
	Title = "Along the way...",
	Text1 = "You will regret for crossing my path.",
	Text2 = "To arms!",
	Tooltip = "{1} is hit by arrow, suffers {2}",
	Text3 = "Injured by an ambush",
	Text4 = "Witch Hunters",
	Text5 = "Brave men sent from [color={1}]{2}[/color] to vanquish heretics.",
	Text6 = "[img]gfx/ui/events/event_07.png[/img]A man steps out onto the road. More start to materialize behind him. Well-armed with eyes focus on you. %SPEECH_ON%Foul witch! Your tricks can\'t fool us who serve as the Lord Hammer. Good men from %townname% have spoken about your devious deeds. Gossip or truth, everything is cleared now.%SPEECH_OFF%Dogs of the Church, such flith are corrupted no differ than myself dare to challenge me. The man speaks more.%SPEECH_ON%In the name of the Lord, we shall smite you heretics. Prepare to receive your divine jugdment.%SPEECH_OFF%",
	Text7 = "[img]gfx/ui/events/event_12.png[/img]Arrows suddenly rain from nowhere. A band of men surround you from all side. They are screaming out.%SPEECH_ON%Kill the witch! Burn that heretic!%SPEECH_OFF%%SPEECH_START%For the safety of %townname%, let that witch be purged.%SPEECH_OFF%This is no doubt an ambush from witch hunters.",
};

// scripts\events\events\nggh_mod_simps_fight_each_other_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event <- {
	Title = "During camp...",
	Text1 = "You\'re both wrong, i dislike both of you.",
	Text2 = "%randomsimp1% is my favourite, everyone know that.",
	Text3 = "Come here %randomsimp2%, my love!",
	Tooltip1 = "{1} suffers {2}",
	Text4 = "This\'s fun",
	Tooltip2 = "{1}\'s simp level has increased",
	Text5 = "{1} loves me",
	Tooltip3 = "{1} is heart broken",
	Text6 = "Heart broken by {1} words",
	Text7 = "Have fun with the feelings of some fools",
	Text8 = "Will they fight again?",
	Text9 = "{1} dislikes me",
	Text10 = "[img]gfx/ui/events/event_06.png[/img]A series of shouting followed by a loud noise likes some drunkard fighting in a tarven. At first you , %hexe%, pay no heed for such thing but as a few minutes past, you doubt this ruckus will end anytime soon or atleast there will be no death. You leave your tent to see that what is going on. %randomsimp1% and %randomsimp2% are fighting. A scene looks nothing but ferocious animals figthing for domination or so as you think. Some people try to intervene and fail, some are watching with great interest.%SPEECH_ON%What is the meaning of this? Stop this maddness right away, you morons!%SPEECH_OFF%Everyone quitely look at your direction, %randomsimp1% and %randomsimp2% stop fighting then stare at you with a look of children going to be scolded. The two start to explain the reason the fight, you keep on a stern look while listening to what they have to say. You silent think:%SPEECH_ON%These fools fight just because of that. Who is more adored by me? Such simple mind, no wonder why they fall for my charm so easily. What should i do now? Name one of them to end this?%SPEECH_OFF%%hexe% smiles.",
	Text11 = "[img]gfx/ui/events/event_85.png[/img]%randomsimp1% has a smirk on his face, then goes as hard as he can to make fun of %randomsimp2%. Everyone quickly follow suit to have a part of this new game. Satisfied with the scene upon your eyes, you return to your tent with %randomsimp1% follow close by.",
	Text12 = "[img]gfx/ui/events/event_85.png[/img]%randomsimp2% has a smirk on his face, then goes as hard as he can to make fun of %randomsimp1%. Everyone quickly follow suit to have a part of this new game. Satisfied with the scene upon your eyes, you return to your tent with %randomsimp2% follow close by.",
	Text13 = "[img]gfx/ui/events/event_120.png[/img]%hexe% words like cold water splash at both %randomsimp1% and %randomsimp2% face. They look around and see only pity glares, humiliating themselves with such a fight.",
};

// scripts\events\events\nggh_mod_witness_true_necromancer_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event <- {
	Title = "At some place...",
	Text1 = "Of course! Let\'s me see what you can offer.",
	Text2 = "It is a lovely offer. But i have to decline it.",
	Text3 = "With a bright smile on his face, the old man speaks.%SPEECH_ON%Very well! Here have a look and make up your mind. You can pick one of these, and I shall take your %item% in return. A fair trade, right?%SPEECH_OFF%All of them are amazing items but so is your %item%, you wonder if it's truly worth this deal. Nevermind the fact that you still doubt if you could trust the man who reeked of death, but by the way his eyes lingered at your %item% you sensed he truly desired it.",
	Tooltip1 = "[color={1}]--- Trade your ---[/color]",
	Tooltip2 = "[color={1}]--- For one of these ---[/color]",
	Text4 = "Let\' s trade for the ",
	Text5 = "I shall take the ",
	Text6 = "Certainly, the ",
	Text7 = "I change my mind.",
	Text8 = "Farewell!",
	Tooltip3 = "You [color={1}]gain[/color] {2}",
	Tooltip4 = "You [color={1}]lose[/color] {2}",
	Text9 = "What has we gotten into!",
	Text10 = "Pardon me! It was a tasteless joke.",
	Text11 = "[img]gfx/ui/events/event_76.png[/img]As you're traveling a cloaked man would seem to appear from out of nowhere, greeting you with a crooked grin.%SPEECH_ON%Greeting sellswords, may I have but a moment of your time. I promise it's well worth it.%SPEECH_OFF%Silence follows for what seemed like an eternity as you and your brothers stared at the stranger in apprehension and fear. His apperance was in every sense of normal for that of a noble highborn, yet for some unknown reason everyone felt an undescribable dread. Your eyes constantly drifting towards the man's hand with a skull ring, its ruby eyes glistening like fire. Finally you'd break free from the silence inducing fear before speaking freely.%SPEECH_ON%What business do you have old man? %SPEECH_OFF%The decrept noble's grin would stretch further as he spoke.%SPEECH_ON%I'm a simple relic seeker, and you good sirs have something that I'm quite interested in. %SPEECH_OFF% Confused you would stare the man down. Normally you would be excited for a bargain but this man reaked of death. His words may of been sweet but his very being smelled of rot. Your eyes would shift around scanning for threats unsure if this was a trap or simply a misunderstanding. The old man would give a playful grin before speaking again.%SPEECH_ON%No need to be on guard good sirs, I do not seek conflict merely trade%SPEECH_OFF%You and your men would watch as the noble pulled several large items out of a small sack tied at his hip that physically had no possible way to dwell within.%SPEECH_ON%What trickery is this!%SPEECH_OFF%The old man wouldn't say a word but the smug grin on his face spoke a thousand. The items produced were nothing but masterpieces whose craftsmenship seemed unrivaled. As you and your men would stare in envy one of your own would whisper in your ear. %SPEECH_ON%Those look mighty expensive sir, should be butcher the noble and take it for ourselves? %SPEECH_OFF%The thought is appealing but still, the smell of death eminating from the supposed noble would suggestion perhaps caution is the best route.",
	Text12 = "[img]gfx/ui/events/event_76.png[/img]You get what you chose and in return the old man takes your %item%. You would wait for a moment and look around as expecting a trap or some sort of curse to be cast upon you but in a sort of disappointing way it all went smoothly Maybe you were too cautious, he does seem like a friendly old man. With joyful tone the old man would speak.%SPEECH_ON%It's truly a pleasure to do business with you, sellswords! May some day we meet again.%SPEECH_OFF%Suddenly a gust of wind would blind you and your troop and as your vision cleared you'd find yourself standing alone with no trace of the interaction except the new item held in your hands.",
	Text13 = "[img]gfx/ui/events/event_29.png[/img]The old man laughs as though he heard a joke.%SPEECH_ON%Perhaps your true calling in life sellswords is comedy. You truly are the greatest jester I've ever seen, suggesting something as ridiculous as that. Anyway, shall we continue this comedy act? If it makes you more comfortable, you's can all attack at once. I wouldn't want this to be unfair. %SPEECH_OFF%Your eyes widen as you didn't expect to see this kind of reaction from an old man. You've seen good bluffs before but this felt different, it felt like a sincere expression of power despite it coming from a mere old man. As if to confirm your fears one of your men would point out four shadows from afar. A chill runs through your spine as though a freezing wind blew by. You begin to regret this decision.",
};

// scripts\events\events\scenario\nggh_mod_hexe_intro_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_intro_event <- {
	Text1 = "Those fools! How dare you underestimate my power!",
	Text2 = "The clock is ticking.",
	Title = "The Hexe",
	Text3 = "[img]gfx/ui/events/event_33.png[/img]Human greed is such the foulest thing. You can\'t never satisfy it, the more you obtain the more you want. Money, lust, authority is what a common human wants, but what if you want something else, Power. %witch% is an example of that greed, she want beauty, she want power. So she has learned about witchcraft and abandoned her own humanity to obtain this power. She is powerful, she knows no other hexe could have power as she is. But her last wish has never been fulfilled and so this grand ritual was prepared to grant her that wish. A beauty that can enthrall any women or men is what she would get once this ritual succeeds.\n\nEverything is going as she planned, or it should have been liked that. As %witch% looks to the right side, a rain of arrows fly through the night sky. %witch% blocks the arrows with her magic, she can no longer keep her calm, she is under attacked. Who are they? Mercenaries? Those lots from that noble house? The ritual mustn\'t be interrupted. But the reality is far from what she wanted, she starts wailing for all her plan has gone smoke or is it? %SPEECH_ON%No mercy! Let\'s their blood pay for their foolish actions. Kill every last one of them, my slaves!%SPEECH_OFF%Hearing their master order, countless beasts and human charge straight at enemy formation. A bloody battle starts now.",
	Text4 = "[img]gfx/ui/events/event_132.png[/img]The battle was soon ended in the most bloodiest way and because of it, the ritual was incomplete. Though %witch% is still granted a charming beauty but she also be punished for failing the ritual. She has been cursed, her beauty isn\'t perfect and now a voice keeps whispering in her ear. %SPEECH_ON%Seven days, prepare the offerings or your life shall be damned!%SPEECH_OFF%Within %witch%\'s sight, there are nothing but a bloody battlefield. This is a curse, this is not what she want. After that battle, most of her slaves have fallen and with this curse her power is also weaken. %SPEECH_ON%No! No! No! How can this be? I have lost everything. How on earth I can  prepare another ritual?%SPEECH_OFF%She knew it is impossible to prepare the offerings without making a big fuss in some village. This isn\'t good, they will send troops if she makes a rash move. But with a fews hours past, %witch% finds a solution. Founding a mercenary company as a disguise, it will surely lessen the suspicious from outsider and with carefully planned move she can collect the offerings.",
};

// scripts\events\events\scenario\nggh_mod_luft_intro_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event <- {
	Text1 = "No! I will pet you instead",
	Text2 = "Ok! But just one",
	Text3 = "Yes and bless me with your wisdom",
	Text4 = "I heard you like to eat discord member for snack, is that true?",
	Text5 = "Are you hungry, Luft?",
	Text6 = "I\'ll set you free, Luft!",
	Text7 = "How to use melee weapons",
	Text8 = "How to use bow and arrow",
	Text9 = "How to throw and sling stone",
	Text10 = "How to do nothing",
	Text11 = "Yay!!! Become useless",
	Text12 = "I have",
	Text13 = "Hope you like",
	Text14 = "Just some",
	Text15 = "Hmm yes!!!",
	Text16 = "How about some",
	Text17 = "Surprise! It\'s",
	Text18 = "Let\'s try with",
	Text19 = "I know just the person for you,",
	Text20 = "You can have",
	Text21 = "No hard feelings, ",
	Text22 = "To see to believe",
	Tooltip1 = "{1} gains '{2}' trait",
	Tooltip2 = "{1} gains '{2}' perk",
	Tooltip3 = "{1} is fulled",
	Tooltip4 = "{1} gets a {2}",
	Text23 = "Surprise!!!",
	Text24 = "I got trolled",
	Text25 = "A Stick",
	Text26 = "A Long Stick",
	Text27 = "A Pointy Stick",
	Text28 = "A Stick With A String",
	Text29 = "A Hard To Use Stick",
	Text30 = "Nothing",
	Text31 = "That\'s right! Who\'s the good Luft?",
	Text32 = "Got a head pat",
	Tooltip5 = "{1} gains [color=%positiveEvent%]{2}[/color] experience",
	Text33 = "Love it",
	Text34 = "I just pat someone",
	Text35 = "Please tell me more!",
	Text36 = "How wise you\'re!",
	Text37 = "%SPEECH_START%{1}%SPEECH_OFF% | ",
	Text38 = "Someone asked for my wisdom",
	Tooltip6 = "{1} gains [color=%positiveEvent%]+5[/color] Resolve",
	Option_text1 = "You\'re welcome Luft",
	Text39 = "Have a good meal",
	Tooltip7 = "{1} gains [color=%positiveEvent%]+5[/color] Fatigue",
	Tooltip8 = "{1} gains [color=%positiveEvent%]+3[/color] Melee Skill",
	Tooltip9 = "{1} gains [color=%positiveEvent%]+5[/color] Ranged Skill",
	Tooltip10 = "{1} gains [color=%positiveEvent%]+5[/color] Ranged Defense",
	Tooltip11 = "{1} gains [color=%positiveEvent%]+5[/color] Initiative",
	Tooltip12 = "{1} gains [color=%positiveEvent%]+3[/color] Resolve",
	Tooltip13 = "{1} gains [color=%positiveEvent%]+5[/color] Hitpoints",
	Tooltip14 = "{1} gains [color=%positiveEvent%]+2[/color] Resolve",
	Tooltip15 = "{1} gains [color=%positiveEvent%]+5[/color] Fatigue",
	Option_text2 = "It\'s rat meat",
	Tooltip16 = "{1} gains [color=%positiveEvent%]+2[/color] Hitpoints",
	Tooltip17 = "{1} gains [color=%positiveEvent%]+2[/color] Fatigue",
	Tooltip18 = "{1} gains [color=%positiveEvent%]+2[/color] Initiative",
	Tooltip19 = "{1} gains [color=%positiveEvent%]+2[/color] Melee Skill",
	Tooltip20 = "{1} gains [color=%positiveEvent%]+2[/color] Ranged Skill",
	Tooltip21 = "{1} gains [color=%positiveEvent%]+2[/color] Melee Defense",
	Tooltip22 = "{1} gains [color=%positiveEvent%]+2[/color] Ranged Defense",
	Text40 = "Someone fed me with rat meat",
	Title = "The Skin Ghoul Mascot",
	Text41 = "Warrior Alpha Male (Luke)",
	Text42 = "[img]gfx/ui/events/event_12.png[/img]%SPEECH_START%Where am i? This is not my basement!%SPEECH_OFF%%SPEECH_START%Who are you? What do you mean i\'m in a game?%SPEECH_OFF%%SPEECH_START%My Gosh! Please don\'t hurt me, i\'m just a cute nacho with a rat fetish. Please don\'t force me to do weird stuffs%SPEECH_OFF%%SPEECH_START%By the way, can i pet you?%SPEECH_OFF%",
	Text43 = "[img]gfx/ui/events/event_15.png[/img]%SPEECH_START%What??? Please don't hold high hope on me!%SPEECH_OFF%",
	Text44 = "[img]gfx/ui/events/event_61.png[/img]%SPEECH_START%O' boy! Just in time for breakfast. What will you give me? Such a good boy you are!%SPEECH_OFF%%SPEECH_START%I\'ll give you a pet for that.%SPEECH_OFF%",
	Text45 = "[img]gfx/ui/events/event_69.png[/img]%SPEECH_START%Of course! Magda often bans people without knowing they will be sent to my tummy by doing that. Don\'t tell Magda about that or you too will be my lunch.%SPEECH_OFF%%SPEECH_START%Do you want me to show you how i do it?%SPEECH_OFF%",
	Text46 = "[img]gfx/ui/events/event_12.png[/img]%SPEECH_START%Delicious! No you know why i like vore so much. You see, this is a delicacy of Discord. The finest fast food restaurant i have ever known.%SPEECH_OFF%",
	Text47 = "[img]gfx/ui/events/event_62.png[/img]%SPEECH_START%Today isn\'t my birthday, but i have a gift out of nowhere from a mysterious person on the other side of the monitor screen. Thanks! I want to pet you more.%SPEECH_OFF%",
	Text48 = "[img]gfx/ui/events/event_61.png[/img]%SPEECH_START%Thanks, man! It\'s delicious%SPEECH_OFF%",
	Text49 = "[img]gfx/ui/events/event_14.png[/img]%SPEECH_START%Hmm yes! I hope this is not rat meat%SPEECH_OFF%",
	Tooltip23 = "{1} gains [color=%positiveEvent%]+3[/color] Melee Defense",
};

// scripts\items\accessory\named\nggh_mod_named_accessory.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_accessory <- {
	Tooltip1 = "[color=%positive%]+{1}%[/color] Damage to Hitpoints",
	Tooltip2 = "[color=%positive%]+{1}%[/color] Damage to Armor",
	Tooltip3 = "[color=%positive%]+{1}[/color] Initiative",
	Tooltip4 = "[color=%positive%]+{1}[/color] Resolve",
	Text = "{1}\'s {2}",
	Name = "{1}\'s {2}",
};

// scripts\items\accessory\named\nggh_mod_named_alp_trophy_item.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_alp_trophy_item <- {
	Name = "Alp Trophy Necklace",
	DefaultName = "Trophy Necklace",
	Description = "This necklace fashioned from trophies taken of the most powerful Alp declares the one wearing it a veteran of battle against supernatural nocturnal predators, and not easily daunted.",
	Tooltip = "[color=%positive%]+{1}[/color] Resolve at morale checks against fear, panic or mind control effects.",
};

// scripts\items\accessory\named\nggh_mod_named_basilisk_trophy_item.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_basilisk_trophy_item <- {
	Name = "Basilisk Trophy Necklace",
	DefaultName = "Trophy Necklace",
	Description = "Fashioned from the eye and finest feathers of a fearsome basilisk, this necklace stares unblinking at whoever is next to fall. Its wearer has a knack for finding the weak spot under a helmet.",
	Tooltip1 = "[color=%positive%]+{1}%[/color] chance to hit the head",
	Tooltip2 = "Deal [color=%positive%]+{1}%[/color] more damage when hitting the head",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_basilisk_cloak_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_basilisk_cloak_legend_upgrade <- {
	DefaultName = "Feathered Cloak",
	Name1 = "Basilisk Cloak",
	Description = "A heavy cloak of glossy basilisk feathers taken from a truly monstrous specimen. The weave offers additional padding, protects the wearer from poison, and lends them some of the beast\'s uncanny eye for a weak spot.",
	ArmorDescription = "A cloak of basilisk feathers protects the wearer from poison and sharpens their aim.",
	Name2 = "{1}\'s {2}",
	Tooltip1 = "[color=%positive%]+{1}%[/color] chance to hit the head",
	Tooltip2 = "Unaffected by poison",
};

// scripts\items\weapons\named\nggh_mod_named_redback_dagger.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_redback_dagger <- {
	Name = "{1}\'s {2}",
	Description = "A wicked dagger fashioned from the fang and poison gland of an enormous redback spider. Its venom still drips from the tip, ready to be pushed into anyone unlucky enough to be pricked.",
	Tooltip1 = "Applies redback poison on any hit, dealing [color=%damage%]10[/color] damage a turn for [color=%damage%]3[/color] turns. The poison leaves the target [color=%status%]Baffled[/color] on the first turn, [color=%status%]Dazed[/color] on the second and [color=%status%]Stunned[/color] on the third.",
	Tooltip2 = "[color=%skill%]Puncture[/color] deals [color=%positive%]33%[/color] more damage against [color=%status%]Rooted[/color] targets",
	Log = "{1} is poisoned",
};

// scripts\items\accessory\named\nggh_mod_named_ghoul_trophy_item.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_ghoul_trophy_item <- {
	Name = "Nachzehrer Trophy Necklace",
	DefaultName = "Trophy Necklace",
	Description = "This necklace fashioned from trophies taken of the strongest Nachzehrer declares the one wearing it a veteran of battle against feral beasts, and not easily daunted.",
	Tooltip = "Reduces the Resolve of any opponent engaged in melee by [color=%negative%]3[/color]",
};

// scripts\items\accessory\nggh_mod_accessory_spider.nut
::Nggh_MagicConcept.Strings.nggh_mod_accessory_spider <- {
	Name = "Webknecht",
	Description = "A Spider, that\'s all.",
	Tooltip = "Priceless",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_bone_platings_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_bone_platings_legend_upgrade <- {
	DefaultName = "Bone Plating",
	Name1 = "Bone Plating",
	Description = "Crafted from strong but surprisingly light bones, these ornate platings make for an ablative armor to be worn ontop of regular armor.",
	ArmorDescription = "A layer of ornate bone plates is attached to this armor.",
	Name2 = "{1}\'s {2}",
	Text1 = "up to [color={1}]{2}[/color] hits",
	Text2 = "[color={1}]1[/color] hit",
	Tooltip = "Can Completely absorbs {1} of every combat encounter which doesn\'t ignore armor",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_direwolf_pelt_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_direwolf_pelt_legend_upgrade <- {
	DefaultName = "Pelt Mantle",
	Name1 = "Direwolf Pelt Mantle",
	Description = "Pelts taken from ferocious direwolves, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this can turn one into an imposing figure.",
	ArmorDescription = "A mantle of direwolf pelts has been attached to this armor, which transforms the wearer into an imposing figure.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces the Resolve of any opponent engaged in melee by [color=%negative%]-{1}[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_horn_plate_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_horn_plate_legend_upgrade <- {
	DefaultName = "Horn Plate",
	Name1 = "Horn Plate",
	Description = "These segments of horn plate are made from one of the hardest yet flexible materials nature has to offer. Worn over common armor, they can help to deflect incoming blows.",
	ArmorDescription = "Segments of horn plate provide additional protection.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces any melee damage to the body by [color=%negative%]-{1}%[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_hyena_fur_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_legend_upgrade <- {
	DefaultName = "Fur Mantle",
	Name1 = "Hyena Fur Mantle",
	Description = "Furs taken from ferocious hyenas, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this bolsters one\'s drive to action.",
	ArmorDescription = "A mantle of hyena furs has been attached to this armor, which bolsters the wearer\'s drive to action.",
	Name2 = "{1}\'s {2}",
	Tooltip = "[color=%positive%]+{1}[/color] Initiative",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_light_padding_replacement_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_light_padding_replacement_legend_upgrade <- {
	DefaultName = "Silk Padding",
	Name1 = "Light Padding Replacement",
	Description = "Crafted from exotic materials, this replacement padding can provide the same amount of protection as regular padding at less weight.",
	ArmorDescription = "This armor has its padding replaced by a lighter but no less durable one.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces an armor\'s penalty to Maximum Fatigue by [color=%negative%]{1}%[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_lindwurm_scales_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_lindwurm_scales_legend_upgrade <- {
	DefaultName = "Scale Cloak",
	Name1 = "Lindwurm Scale Cloak",
	Description = "A cloak made out of the scales of a Lindwurm. Not only is it a rare and impressive trophy, it also offers additional protection and is untouchable by corroding Lindwurm blood.",
	ArmorDescription = "A cloak made out of Lindwurm scales is worn over this armor for additional protection, including from the corrosive effects of Lindwurm blood.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Unaffected by acidic Lindwurm blood",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_serpent_skin_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade <- {
	DefaultName = "Skin Mantle",
	Name1 = "Serpent Skin Mantle",
	Description = "A mantle crafted from the thin and shimmering scales of desert serpents, especially resistant to heat and flames.",
	ArmorDescription = "A mantle of serpent skin has been attached to this armor, which makes it more resistant to heat and flames.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces damage from fire and firearms by [color=%positive%]33%[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_stollwurm_scales_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade <- {
	DefaultName = "Scale Cloak",
	Name1 = "Stollwurm Scale Cloak",
	Description = "A cloak made out of the scales of a Stollwurm. Not only is it a rare and impressive trophy, it also offers additional protection",
	ArmorDescription = "A cloak made out of Stollwurm scales is worn over this armor for additional protection.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Immune to stun, knockback and grab, and acid",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_unhold_fur_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_unhold_fur_legend_upgrade <- {
	DefaultName = "Fur Cloak",
	Name1 = "Unhold Fur Cloak",
	Description = "A thick cloak made out of a Frost Unhold\'s majestic white fur. Can be worn atop any armor to make the wearer more resilient against ranged weapons.",
	ArmorDescription = "A cloak of thick white fur has been attached to this armor to make it more resilient against ranged weapons.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces any ranged damage to the body by [color=%negative%]-{1}%[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_white_wolf_pelt_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade <- {
	DefaultName = "Pelt Mantle",
	Name1 = "White Wolf Pelt Mantle",
	Description = "A pelt taken from a white wolf, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this can turn one into an imposing figure.",
	ArmorDescription = "A mantle of the white wolf has been attached to this armor, which transforms the wearer into an imposing figure.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces the Resolve of any opponent engaged in melee by [color=%negative%]-{1}[/color]",
};

// scripts\items\legend_armor\barbarians\nggh_mod_unhold_armor_heavy.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_armor_heavy <- {
	Name = "Unhold Plated Battle Gear",
	Description = "Crude armor made from metal plate for a giant creature, very durable.",
};

// scripts\items\legend_armor\barbarians\nggh_mod_unhold_armor_light.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_armor_light <- {
	Name = "Unhold Restrainting Chain",
	Description = "Barbarians of the north often use this to restraint their unholds like hounds.",
};

// scripts\items\legend_armor\cloak\nggh_mod_ancient_lich_attire.nut
::Nggh_MagicConcept.Strings.nggh_mod_ancient_lich_attire <- {
	Name = "Ancient High Priest Cloak",
	Description = "A well-crafted cloak with intricate decoration though time has brought a toll on it. Part of the high priest ceremonial attire in ancient time.",
	ArmorDescription = "A ancient cloak offers extra protection",
	Tooltip1 = "Makes enemies more likely to attack you",
	Tooltip2 = "Grants immunity to being stunned",
	Tooltip3 = "Doubles your Resolve if defending against fear and mind control abilities",
};

// scripts\items\legend_armor\greenskins\nggh_mod_goblin_heavy_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_heavy_armor <- {
	Name = "Goblin Reinforced Leather Armor",
	Description = "An armor made for the elite troops",
};

// scripts\items\legend_armor\greenskins\nggh_mod_goblin_leader_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_leader_armor <- {
	Name = "Overseer Battle Armor",
	Description = "A sturdy metal armor with added padding, decorated to show off the authority of its owner.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_goblin_light_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_light_armor <- {
	Name = "Goblin Light Scales Armor",
	Description = "A simple leather scale armor, quite sturdy and light.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_goblin_medium_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_medium_armor <- {
	Name = "Goblin Leather Armor",
	Description = "A thick small leather armor covered with additional leather patches.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_goblin_shaman_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_shaman_armor <- {
	Name = "Ritual Armor",
	Description = "A ceremonial piece for shaman",
	Tooltip1 = "[color=%positive%]+25[/color] Resolve at morale checks against fear, panic or mind control effects",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Grants [color=%positive%]{1}[/color] perk",
};

// scripts\items\legend_armor\greenskins\nggh_mod_goblin_skirmisher_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_skirmisher_armor <- {
	Name = "Goblin Camouflage Outfit",
	Description = "A simple leather cloth that was fashioned to look like bushes.",
	Tooltip1 = "[color=%positive%]+5[/color] Ranged Defense",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "[color=%positive%]+5[/color] Ranged Skill",
	Tooltip4 = "Will always start combat inside a bush",
};

// scripts\items\legend_armor\greenskins\nggh_mod_legend_orc_behemoth_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_legend_orc_behemoth_armor <- {
	Name = "Looted Reinforced Mail",
	Description = "A huge armor made for the champion of all orcs.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_berserker_light_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_light_armor <- {
	Name = "Trophy Bones",
	Description = "A harness made out of the bone of what is seemed as battle trophy. A token to honor its owner warrior skill.",
	Tooltip1 = "No morale check triggered upon allies dying or fleeing",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Cannot be reduced to [color=%negative%]{1}[/color] morale, only [color=%positive%]{2}[/color]",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_berserker_medium_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_medium_armor <- {
	Name = "Bone Armor",
	Description = "An armor made out of the bone of whatever thing it is. A valuable item to show its owner standing in the horde.",
	Tooltip1 = "[color=%positive%]+50[/color] Resolve",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Cannot be reduced to [color=%negative%]{1}[/color] morale, only [color=%positive%]{2}[/color]",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_elite_heavy_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_elite_heavy_armor <- {
	Name = "Bloody Looted Plate Armor",
	Description = "A makeshift armor made from various armor remains many battles. It has been dyed red by blood.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_warlord_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warlord_armor <- {
	Name = "Warlord Battle Gear",
	Description = "A makeshift armor made from the armors of his greatest trophy.",
	Tooltip = "[color=%positive%]+10%[/color] Resolve",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_warrior_heavy_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warrior_heavy_armor <- {
	Name = "Looted Plate Armor",
	Description = "A makeshift armor made from various armor remains from many battles.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_warrior_light_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warrior_light_armor <- {
	Name = "Looted Scale Armor",
	Description = "A makeshift armor made from various armor remains from many battles. This armor is considered to be a light armor for orc.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_warrior_medium_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warrior_medium_armor <- {
	Name = "Looted Reinforced Mail",
	Description = "A makeshift armor made from various armor remains from many battles, offers decent protection.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_young_heavy_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_young_heavy_armor <- {
	Name = "Metal Plated Hide Armor",
	Description = "A makeshift hide armor with metal plate to offer better protection.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_young_light_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_young_light_armor <- {
	Name = "Hide Armor",
	Description = "A makeshift hide armor. Crudely made but still pretty tough.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_young_medium_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_young_medium_armor <- {
	Name = "Tough Hide Armor",
	Description = "A makeshift hide armor. But with hide at better quality.",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_young_very_light_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_young_very_light_armor <- {
	Name = "Tattered Hide Armor",
	Description = "A makeshift hide armor. It looks like garbage.",
};

// scripts\items\legend_armor\runes\nggh_mod_rune_repulsion.nut
::Nggh_MagicConcept.Strings.nggh_mod_rune_repulsion <- {
	Name = "Armor Rune Sigil: Repulsion",
	Description = "An inscribed rock that can be attached to a character\'s armor.",
	ArmorDescription = "Includes An inscribed rock that can see people flying for hitting you.",
	Tooltip = "This item has the power of the rune sigil of Repulsion:\nAttackers that damage your armor have a [color=%positive%]50%[/color] chance to be knocked back.\nImmune to knockback and grab.",
};

// scripts\items\legend_armor\runes\nggh_mod_rune_thorns.nut
::Nggh_MagicConcept.Strings.nggh_mod_rune_thorns <- {
	Name = "Armor Rune Sigil: Thorns",
	Description = "An inscribed rock that can be attached to a character\'s armor.",
	ArmorDescription = "Includes An inscribed rock that can punish those put a dent to your armor.",
	Tooltip = "This item has the power of the rune sigil of Thorns:\n[color=%negative%]+25%[/color] armor damage taken.\nReflects [color=%positive%]35%[/color]-[color=%positive%]65%[/color] of the armor damage taken back to attackers within 2 tiles.",
};

// scripts\items\legend_helmets\barbarians\nggh_mod_unhold_helmet_heavy.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_helmet_heavy <- {
	Name = "Unhold Metal Helmet",
	Description = "Heavy metal helmet for a giant, offers great protection.",
};

// scripts\items\legend_helmets\barbarians\nggh_mod_unhold_helmet_light.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_helmet_light <- {
	Name = "Unhold Restrainting Headgear",
	Description = "Barbarians of the north often use this to restraint captured unhold.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_goblin_heavy_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_heavy_helmet <- {
	Name = "Goblin Helm",
	Description = "A helmet made for the elite troops",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_goblin_leader_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_leader_helmet <- {
	Name = "Overseer Helm",
	Description = "A helmet befits for an overseer",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_goblin_light_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_light_helmet <- {
	Name = "Goblin Leather Cap",
	Description = "A sturdy leather cap that is only fitted for a child.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_goblin_shaman_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_shaman_helmet <- {
	Name = "Ritual Headpiece",
	Description = "A ceremonial piece for the shaman",
	Tooltip1 = "[color=%positive%]+25[/color] Resolve at morale checks against fear, panic or mind control effects",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Grants [color=%positive%]{1}[/color] perk",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_goblin_skirmisher_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_skirmisher_helmet <- {
	Name = "Camouflage Hood",
	Description = "A hood that was made to help the wearer disguise as a bush.",
	Tooltip1 = "[color=%positive%]+5[/color] Ranged Defense",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "[color=%positive%]+5[/color] Ranged Skill",
	Tooltip4 = "Will always start combat inside a bush",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_legend_orc_behemoth_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_legend_orc_behemoth_helmet <- {
	Name = "Behemoth Helmet",
	Description = "A giant helmet make for the toughest, the most badass champion.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_berserker_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_helmet <- {
	Name = "Bone Head Gear",
	Description = "A helmet made out of bones. A precious trophy of a brave warrior.",
	Tooltip1 = "Will always start combat at confident morale",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Cannot be reduced to [color=%negative%]{1}[/color] morale, only [color=%positive%]{2}[/color]",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_elite_heavy_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_elite_heavy_helmet <- {
	Name = "Bloody Metal Plate Helmet",
	Description = "A makeshift helmet which is dyed in blood. It is stink but has exceptional durability.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_warlord_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warlord_helmet <- {
	Name = "Warlord Battle Helm",
	Description = "A makeshift helmet made out of looted armors from the toughest opponents that the owner of this helmet has fought.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_warrior_heavy_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warrior_heavy_helmet <- {
	Name = "Metal Plate Helmet",
	Description = "A makeshift helmet made entirely from metal plates, offers great protection.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_warrior_light_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warrior_light_helmet <- {
	Name = "Looted Nasal Helmet",
	Description = "A makeshift helmet crafted from looted nasal helmet of his opponents, quite light.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_warrior_medium_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_warrior_medium_helmet <- {
	Name = "Looted Kettle Hat",
	Description = "A makeshift helmet crafted from looted kettle hat of fallen foes in the past, quite durable.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_young_heavy_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_young_heavy_helmet <- {
	Name = "Metal Plated Helmet",
	Description = "A makeshift helmet made entirely from metal plates, offers decent protection.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_young_light_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_young_light_helmet <- {
	Name = "Hide Helmet",
	Description = "A hide helmet that offers minimum protection.",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_orc_young_medium_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_young_medium_helmet <- {
	Name = "Hide Head Gear",
	Description = "A hide helmet that offers some protection.",
};

// scripts\items\legend_helmets\runes\nggh_mod_rune_night_vision.nut
::Nggh_MagicConcept.Strings.nggh_mod_rune_night_vision <- {
	Name = "Helmet Rune Sigil: Night Vision",
	Description = "An inscribed rock that can be attached to a character\'s helmet.",
	ArmorDescription = "You character is no longer affected by nighttime effect.",
	Tooltip = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color=%status%]Nighttime[/color] effect.",
};

// scripts\items\legend_helmets\runes\nggh_mod_rune_shielding.nut
::Nggh_MagicConcept.Strings.nggh_mod_rune_shielding <- {
	Name = "Helmet Rune Sigil: Shielding",
	Description = "An inscribed rock that can be attached to a character\'s helmet.",
	ArmorDescription = "Includes An inscribed rock that grants an invisible protective barrier around you.",
	Tooltip = "This item has the power of the rune sigil of Shielding:\nGrant a [color=%status%]Protective Barrier[/color].",
};

// scripts\items\legend_helmets\vanity\nggh_mod_ancient_lich_headpiece.nut
::Nggh_MagicConcept.Strings.nggh_mod_ancient_lich_headpiece <- {
	Name = "Ancient High Priest Headpiece",
	Description = "A well-crafted headpiece with intricate decoration. Part of the high priest ceremonial headdress in ancient time.",
	ArmorDescription = "A Headpiece from ancient time offers both physical and mental protection.",
	Tooltip1 = "Allows the wearer to see at night and negates any penalties due to nighttime.",
	Tooltip2 = "Makes enemies more likely to attack you",
	Tooltip3 = "Doubles your Resolve if defending against fear and mind control abilities",
};

// scripts\items\shields\named\mod_nggh_named_schrat_shield.nut
::Nggh_MagicConcept.Strings.mod_nggh_named_schrat_shield <- {
	Description = "This shield was used by a living tree to defend against your attacks. A great trophy from a great battle, and is also a bit lighter for its size. By holding it on your hand, you somehow feel safe and calm.",
	Name = "{1}\'s {2}",
	Tooltip = "Takes [color=%positive%]33%[/color] less damage from piercing attacks",
};

// scripts\items\weapons\barbarians\drum_item.nut
::Nggh_MagicConcept.Strings.drum_item <- {
	Name = "War Drum",
	Description = "Instrument in battle of those from the north, only those who has honor can use this.",
};

// scripts\items\weapons\legendary\nggh_mod_ancient_lich_book.nut
::Nggh_MagicConcept.Strings.nggh_mod_ancient_lich_book <- {
	Name = "The Black Book",
	Description = "An old and eerie looking tome with a fleshen cover. Its pages are filled with inscrutable writing and mysterious drawings that you can\'t begin to understand. The longer you look at the book, the more uneasy it makes you feel. Perhaps someone with more knowledge in ancient languages could make some sense of it.",
	Tooltip = "Contains forbidden knowledge of the ancient",
};

// scripts\items\weapons\named\nggh_mod_named_staff.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_staff <- {
	Description = "This Staff is especially well-crafted. You can feel a mythical aura around it, an unnatural power is within it.",
	Tooltip = "Grants [color=#0b0084]{1}[/color] skill",
};

// scripts\items\weapons\nggh707_skull_of_the_dead.nut
::Nggh_MagicConcept.Strings.nggh707_skull_of_the_dead <- {
	Name = "Skull of The Dead",
	Description = "An eerie skull carved from a single large crystal. No scratch or other mark can be seen on its surface. Just being near it kills the fire of determination in almost any man, breaks hope and lets sprout doubts.",
	Tooltip1 = "Worn in Offhand",
	Tooltip2 = "Maximum Fatigue [color={1}]{2}[/color]",
};

// scripts\items\weapons\nggh_mod_picked_up_rock.nut
::Nggh_MagicConcept.Strings.nggh_mod_picked_up_rock <- {
	Name = "A Huge Ass Rock",
	Description = "A rock you just picked up moment ago. It\'s quite heavy too.",
	Tooltip = "Disappears after being used",
};

// scripts\mods\nggh_mod_mount_manager.nut
::Nggh_MagicConcept.Strings.nggh_mod_mount_manager <- {
	Log1 = "[color=#1e468f]{1}[/color]\'s armor is hit for [b]{2}[/b] damage",
	Log2 = "[color=#1e468f]{1}[/color]\'s {2} is hit for [b]{3}[/b] damage",
	Log3 = "[color=#1e468f]{1}[/color] is killed",
	Log4 = "{1} is dazed for one turn due to falling from your mount",
	Log5 = "{1} is staggered for one turn due to falling from your mount",
	Text = "My mount, [color=#1e468f]{1}[/color] died in battle",
	Log6 = "[color=#1e468f]{1}[/color] heals for {2} points",
};

// scripts\scenarios\world\nggh_mod_hexe_scenario.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_scenario <- {
	Name = "Hexe",
	Description = "[p=c][img]gfx/ui/events/event_106.png[/img][/p][p]A Hexe founds a mercenary company to secretly collect offerings for a ritual.\n\n[color=#bcad8c]Witch:[/color] Start with a hexe and some simps.\n[color=#bcad8c]Gotta catch 'em all:[/color] Charm the enemy and add them to your roster.\n[color=#bcad8c]Simps:[/color] Those fell for your charm don\'t need money, they only need love.",
	Text1 = "{1}\n[color=#bcad8c]The Price For Beauty:[/color] Have to perform a ritual every 7 days or face the consequences.\n[color=#bcad8c]Avatar:[/color] If your Hexe dies, the campaign ends.[/p]",
	Text2 = "Horrified by knowing the true nature of this company",
	Text3 = "I\'m hungry",
	Text4 = "Eggs! Eggs! Eggs!",
	Text5 = "the Eggscellent",
	Text6 = "the Eggmaniac",
	Text7 = "Still alive to serve the queen",
	Text8 = "the Spider Queen",
	Text9 = "the Black Widow",
	Text10 = "Loyal doggie",
	Text11 = "the Mother Wolf",
	Text12 = "Yama-inu",
	Text13 = "Mononoke Hime",
	Text14 = "the Desert Lily",
	Text15 = "Loyal snake pet",
	Text16 = "the Gorgeous Viper",
	Text17 = "the Little Mistress",
	Text18 = "Loyal pet monkey",
	Text19 = "the Empress",
	Text20 = "Enthralled",
	Text21 = "the Dreamy Goddess",
	Text22 = "the Thorny Rose",
	Text23 = "We are warriors of the mistress",
	Text24 = "the Mighty Maiden",
	Text25 = "Still alive to serve the mistress",
	Text26 = "the Beauty",
	Text27 = "Bodyguarding for my fairy godmother",
	Text28 = "the Fairy",
	Text29 = "Pet lindwurm",
	Text30 = "the Dragon Queen",
	Text31 = "the Wicked",
	Text32 = "I\'m a bear",
	Text33 = "Mor'du",
	Text34 = "the Enchantress",
	Text35 = "the Ringmistress",
	Text36 = "I\'m Mor'du",
	Text37 = "Talented snake",
	Text38 = "Simping to the ringmistress",
	Text39 = "the Dominator",
	Text40 = "Amouranth\'s loyal simp",
	Text41 = "Donated {1} crowns to Amouranth",
	Text42 = "I'm broke, but feel good for supporting Amouranth",
	Text43 = "Feel good for supporting Amouranth",
	Text44 = "Finished a stream",
	Text45 = "Received {1} crowns of donation from gullible simps",
	Text46 = "@Amouranth",
	Text47 = "ASMR streamer",
	Text48 = "The ",
	Text49 = "the ",
	Text50 = "@Amouranth Simps Corp",
	Text51 = "Schierke",
	Text52 = "the Black Swordsman",
	Text53 = "Guts",
	Text54 = "the Branded Girl",
	Text55 = "Casca",
	Text56 = "Isidro",
	Text57 = "de Vandimion",
	Text58 = "Farnese",
	Text59 = "Serpico",
	Text60 = "the Coven Leader",
	Text61 = "Still alive to serve my princess",
	Text62 = "the Runaway Princess",
	Text63 = "Loyal servant",
};

// scripts\scenarios\world\nggh_mod_kraken_scenario.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_scenario <- {
	Name = "Beast of Beasts",
	Description = "[p=c][img]gfx/ui/events/event_103.png[/img][/p][p]What if you can play as a kraken?.\n\n[color=#bcad8c]Only You:[/color] Start with only one starter and the campaign will end if said starter dies.\n[color=#bcad8c]Beast of Beasts:[/color] As you can see you are a fearsome Kraken.\n[color=#bcad8c]Stranger Thing:[/color] Your food spoils at much slower rate, also gains strange meat whenever you kill an enemy, don\'t ask why.\n[color=#c90000]Kaiju Fight:[/color] Have an epic battle with another Kraken at start, it\'s not optional thou.[/p]",
	RawDescription = "A true terror of the depth has decided to start its hunt on the land of human. Time to hunt and kill, let your hunger be satiated with fresh prey.",
};

// scripts\skills\actives\nggh_mod_alp_hellfire_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_alp_hellfire_skill <- {
	Name = "Realm of Burning Nightmares",
	Description = "Summon hellfire to draw agony from your foes, using their nightmarish cries to fuel the inferno.",
	Tooltip1 = "Brings hellfire to the earth",
	Tooltip2 = "An inferno born of nightmares that burns everything that dares to come near. Created by {1}",
};

// scripts\skills\actives\nggh_mod_alp_shadow_teleport_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_alp_shadow_teleport_skill <- {
	Name = "Shadow Blink",
	Description = "Moves between shadows.",
	Tooltip = "Can only be used while your Action Points are full",
};

// scripts\skills\actives\nggh_mod_alp_teleport_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_alp_teleport_skill <- {
	Name = "Fade",
	Description = "Fade out your physical body and reappear somewhere else.",
	Tooltip = "Builds up [color=%negative%]33%[/color] more Fatigue during the day",
};

// scripts\skills\actives\nggh_mod_auto_mode_alp_teleport.nut
::Nggh_MagicConcept.Strings.nggh_mod_auto_mode_alp_teleport <- {
	Name = "Auto-Teleportation",
	Description = "Teleport automatically when you or an allied Alp gets hit.",
};

// scripts\skills\actives\nggh_mod_banshee_scream.nut
::Nggh_MagicConcept.Strings.nggh_mod_banshee_scream <- {
	Name = "Banshee Scream",
	Description = "Blare out a piercing, unworldly sound that is more than likely to distress or even damage the mind of anyone unfortunate enough to hear it.",
	KilledString = "Frightened to death",
	Tooltip1 = "Inflicts [color=%damage%]{1}[/color] - [color=%damage%]{2}[/color] damage that ignores armor",
	Tooltip2 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip3 = "Damage is reduced by the target's Resolve",
	Tooltip4 = "Has a chance to inflict [color=%status%]Horrified[/color]",
	Log1 = "{1} uses Banshee Scream",
	Log2 = "{1} is horrified",
};

// scripts\skills\actives\nggh_mod_call_lightning_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_call_lightning_skill <- {
	Name = "Call Lightning",
	Description = "Call down bolts of lightning at random within four tiles.",
	Tooltip1 = "Inflicts [color=%damage%]25[/color]-[color=%damage%]50[/color] damage that ignores armor",
	Tooltip2 = "Each enemy within [color=%positive%]{1}[/color] tiles has a [color=%positive%]15%[/color]-[color=%positive%]20%[/color] chance to be struck by lightning",
};

// scripts\skills\actives\nggh_mod_command_explode_skull_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_command_explode_skull_skill <- {
	Name = "Explode",
	Description = "Force a selected \'Screaming Skull\' to explode immediately.",
	Log = "{1} explodes into shrapnel of bone!",
};

// scripts\skills\actives\nggh_mod_fire_mortar.nut
::Nggh_MagicConcept.Strings.nggh_mod_fire_mortar <- {
	Name = "Fire Mortar",
	Description = "Fire! Let your enemies have a taste of your little toy. Cannot be used while engaged in melee.",
	KilledString = "Blown to bits",
	Tooltip1 = "Has a range from [color={1}]{2}[/color] to [color={3}]{4}[/color] tiles on even ground",
	Tooltip2 = "Shots can easily go astray and hit other tiles",
	Tooltip3 = "A [color={1}]loaded Mortar[/color] is nearby",
	Tooltip4 = "[color={1}]Your mortar needs to be reloaded[/color]",
	Tooltip5 = "[color={1}]Cannot be used while engaged in melee[/color]",
	Log1 = "{1} fires a shell high in the air",
	Log2 = "A mortar shell impacts on the battlefield",
};

// scripts\skills\actives\nggh_mod_fling_back.nut
::Nggh_MagicConcept.Strings.nggh_mod_fling_back <- {
	Name = "Fling Back",
	Description = "Grab a target and throw them to the side to move forward, dealing fall damage to them.",
	Tooltip1 = "Throws an enemy aside and steps forward into their tile",
	Tooltip2 = "Deals [color=%damage%]fall damage[/color] depending on the height difference",
	Log = "{1} flings back {2}",
};

// scripts\skills\actives\nggh_mod_frenzy_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill <- {
	Name = "Frenzy",
	Description = "Enter a state of frenzy. Become reckless but gain fearsome physical strength, enough to rip a human in half. Suffer an aftermath effect when the frenzy wears off.",
	Tooltip1 = "[color=%positive%]+15%[/color] Melee Damage",
	Tooltip2 = "[color=%positive%]+15%[/color] Melee Skill",
	Tooltip3 = "[color=%positive%]+50%[/color] Initiative",
	Tooltip4 = "[color=%negative%]-50%[/color] Melee Defense",
	Tooltip5 = "All skills cost [color=%positive%]1[/color] less AP",
	Tooltip6 = "Can inflict an additional stack of [color=%status%]Overwhelmed[/color] on the target",
	Tooltip7 = "Immune to knockback and grab",
	Tooltip8 = "Immune to [color=%status%]Stun[/color]",
};

// scripts\skills\actives\nggh_mod_geomancy_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_geomancy_skill <- {
	Name = "Geomancy",
	Description = "Change the terrain height of a tile of your choice for 2 turns, all thanks to the power of \'The Black Book\'.",
	Tooltip1 = "Raises a low tile to the highest level, or lowers a high tile to the lowest level",
	Tooltip2 = "[color=%negative%]Can only be used after {1} turn(s)[/color]",
	Log1 = "{1} commands the earth!",
	Log2 = "The earth moves again",
};

// scripts\skills\actives\nggh_mod_ghost_depossess.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_depossess <- {
	Name = "Depossess",
	Description = "Leave the body of your victim.",
};

// scripts\skills\actives\nggh_mod_ghost_phase_through.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_phase_through <- {
	Name = "Phase Through",
	Description = "Fly in a straight line, passing through any living being in your way and dealing light damage to them. May cause distraction.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Damages every character you pass through",
	Tooltip3 = "Completely ignores armor",
};

// scripts\skills\actives\nggh_mod_ghost_possess.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_possess <- {
	Name = "Possess",
	Description = "Take control of a living creature.",
	Log1 = "{1} vanishes",
	Log2 = "{1} has rallied",
};

// scripts\skills\actives\nggh_mod_ghost_possess_player.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_possess_player <- {
	Name = "Possess",
	Description = "Take control of a living creature by possessing its body. A stunning attack or a lucky strike might banish you from your victim. Also beware of holy flame and blessed water.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "The target must be fleeing",
	Log = "{1} vanishes",
};

// scripts\skills\actives\nggh_mod_ghoul_claws_zoc.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghoul_claws_zoc <- {
	Name = "Ghoul Claws",
	Description = "Long and sharp claws that can tear flesh with ease.",
	KilledString = "Ripped to shreds",
};

// scripts\skills\actives\nggh_mod_gore_skill_zoc.nut
::Nggh_MagicConcept.Strings.nggh_mod_gore_skill_zoc <- {
	Name = "Gore",
	Log1 = "{1} has staggered {2} for one turn",
	Log2 = "{1} has knocked back {2}",
};

// scripts\skills\actives\nggh_mod_grab_and_smack.nut
::Nggh_MagicConcept.Strings.nggh_mod_grab_and_smack <- {
	Name = "Grab \'n\' Smack",
	Description = "Grab a target and smack them to the side 3 times, dealing consistent damage with a chance to stun.",
	Tooltip1 = "Has [color=%positive%]+15%[/color] chance to hit",
	Tooltip2 = "A [color=%status%]Stunned[/color] target can never escape your grab",
	Tooltip3 = "Smacks the target [color=%positive%]3[/color] times",
	Tooltip4 = "Deals [color=%damage%]fall damage[/color] depending on the height difference",
	Log1 = "{1} can\'t grab {2}",
	Log2 = "{1} fails to grab {2} (Chance: {3}, Rolled: {4})",
	Log3 = "{1} grabs {2} and starts to smacking around (Chance: {3}, Rolled: {4})",
	Log4 = "{1} has stunned {2} for one turn",
	Log5 = "{1} has staggered {2} for one turn",
	Log6 = "{1} has debilitated {2} for one turn",
	Log7 = "{1} flings back {2}",
};

// scripts\skills\actives\nggh_mod_horrific_scream.nut
::Nggh_MagicConcept.Strings.nggh_mod_horrific_scream <- {
	Name = "Horrific Scream",
	Description = "Blare out a piercing, unworldly sound that is more than likely to distress anyone unfortunate enough to hear it.",
	KilledString = "Frightened to death",
	Tooltip = "Has a range of [color=%positive%]{1}[/color] tiles",
	Log = "{1} uses Horrific Scream",
};

// scripts\skills\actives\nggh_mod_intimidate_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_intimidate_skill <- {
	Name = "Intimidate",
	Description = "Frighten foes with your fierce appearance, making them hesitate, miss their attacks or lose their nerve.",
	Tooltip1 = "Inflicts [color=%status%]Intimidated[/color] on every enemy within [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Triggers a morale check on every enemy within [color=%positive%]{1}[/color] tiles",
	Log = "{1} uses {2}",
};

// scripts\skills\actives\nggh_mod_kraken_autopilot_mode.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_autopilot_mode <- {
	Name = "Autopilot",
	Description = "Toggle the autopilot mode of your tentacles.",
};

// scripts\skills\actives\nggh_mod_kraken_bite_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_bite_skill <- {
	Name = "Bite",
	Description = "A bite that reaches 2 tiles and can be used from behind the frontline, outside the range of most melee weapons. Causes bleeding wounds if not stopped by armor.",
	KilledString = "Mangled",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Inflicts an additional [color=%damage%]{1}[/color] [color=%status%]Bleeding[/color] damage over time if not stopped by armor",
};

// scripts\skills\actives\nggh_mod_kraken_change_tentacle_mode_all.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_change_tentacle_mode_all <- {
	Name = "Change Tentacle Mode (All)",
	Description = "Switch all tentacles on the map between Ensnaring and Attacking mode.",
};

// scripts\skills\actives\nggh_mod_kraken_change_tentacle_mode_single.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_change_tentacle_mode_single <- {
	Name = "Change Tentacle Mode",
	Description = "Switch the targeted tentacle between Ensnaring and Attacking mode.",
};

// scripts\skills\actives\nggh_mod_kraken_command_release_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_release_skill <- {
	Name = "Release Prey",
	Description = "Release an ensnared prey.",
};

// scripts\skills\actives\nggh_mod_kraken_command_squeeze_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_squeeze_skill <- {
	Name = "Squeeze Prey",
	Description = "Tighten your grip and squeeze the life out of your poor prey.",
	Tooltip1 = "Inflicts [color=%damage%]{1}[/color] - [color=%damage%]{2}[/color] damage to hitpoints, of which [color=%damage%]0[/color] - [color=%damage%]{3}[/color] can ignore armor",
	Tooltip2 = "Inflicts [color=%damage%]{1}[/color] - [color=%damage%]{2}[/color] damage to armor",
	Tooltip3 = "Affects all ensnared targets",
};

// scripts\skills\actives\nggh_mod_kraken_devour_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_devour_skill <- {
	Name = "Devour",
	Description = "Mmm, a fresh meal right to my mouth.",
	KilledString = "Devoured",
	Tooltip1 = "[color=%status%]Instantly Kills[/color] any non-boss target",
	Tooltip2 = "Needs [color=%negative%]{1}[/color] turn(s) to fully digest this meal",
	Log1 = "{1} can\'t be devoured",
	Log2 = "{1} devours {2}",
};

// scripts\skills\actives\nggh_mod_kraken_enrage_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_enrage_skill <- {
	Name = "Enrage",
	Description = "Enter a state of aggression, becoming more and more ferocious.",
	Tooltip = "Become [color=%status%]Enraged[/color]",
	Log = "{1} becomes enraged",
};

// scripts\skills\actives\nggh_mod_kraken_ensnare_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_ensnare_skill <- {
	Name = "Ensnare",
	Description = "Bind your prey with an unbearable grip and slowly drag it towards your mouth.",
	Tooltip1 = "Inflicts [color=%damage%]{1}[/color] - [color=%damage%]{2}[/color] damage to hitpoints, of which [color=%damage%]0[/color] - [color=%damage%]{3}[/color] can ignore armor",
	Tooltip2 = "Inflicts [color=%damage%]{1}[/color] - [color=%damage%]{2}[/color] damage to armor",
	Tooltip3 = "Has a range of [color=%positive%]{1}[/color] tiles",
};

// scripts\skills\actives\nggh_mod_kraken_move_ensnared_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_move_ensnared_skill <- {
	Name = "Drag",
	Log = "{1} is dragged towards certain death",
};

// scripts\skills\actives\nggh_mod_kraken_move_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_move_skill <- {
	Name = "Move Tentacle",
	Description = "Move your tentacle to the tile of your choice.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Instant movement",
	Log = "{1} moves",
};

// scripts\skills\actives\nggh_mod_kraken_preferred_tentacle_mode.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_preferred_tentacle_mode <- {
	Name = "Preferred Mode",
	Text = "Allows you to determine what behaviour your newly spawned tentacles should prioritize while autopilot is enabled. [color=%negative%]Does not affect already existing tentacles[/color]",
	Tooltip1 = "Newly spawned tentacles start in [color=%status%]Ensnaring[/color] mode",
	Tooltip2 = "Newly spawned tentacles start in [color=%status%]Attacking[/color] mode",
};

// scripts\skills\actives\nggh_mod_kraken_spawn_tentacle_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_spawn_tentacle_skill <- {
	Name = "Regrow Tentacle",
	Description = "Instantly regrow a tentacle to hunt for prey.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Current tentacle(s): [color=%positive%]{1}[/color]",
};

// scripts\skills\actives\nggh_mod_kraken_swing_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_swing_skill <- {
	Name = "Sweep",
	Description = "Swing your tentacle in a wide arc that hits three adjacent tiles in counter-clockwise order. Be careful around your own allies unless you want to cut down your payroll!",
	Tooltip1 = "Can hit up to 3 targets",
	Tooltip2 = "Has [color=%negative%]-10%[/color] chance to hit",
};

// scripts\skills\actives\nggh_mod_lightning_storm_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_lightning_storm_skill <- {
	Name = "Lightning Strike",
	Description = "Call down the wrath of 'The Black Book', turning your enemies into burnt meat while leaving your allies unharmed.",
	KilledString = "Electrocuted",
	Tooltip1 = "Call down lightning strikes in a straight line across the map",
	Tooltip2 = "The direction of the line changes with each use",
	Tooltip3 = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
	Log1 = "{1} summons lightning",
	Log2 = "Lightning strikes the battlefield",
};

// scripts\skills\actives\nggh_mod_load_mortar.nut
::Nggh_MagicConcept.Strings.nggh_mod_load_mortar <- {
	Name = "Load Mortar",
	Description = "Ready another shot to be fired. Cannot be used while engaged in melee.",
	Tooltip1 = "Has enough supplies for [color={1}]{2}[/color] shots",
	Tooltip2 = "[color={1}]Out of ammo supplies[/color]",
	Tooltip3 = "[color={1}]Cannot be used while engaged in melee[/color]",
};

// scripts\skills\actives\nggh_mod_manning_siege_weapon_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_manning_siege_weapon_skill <- {
	Name = "Manning Siege Weapon",
	Description = "Operate a nearby siege weapon.",
	Tooltip = "Manning a [color={1}]Siege weapon[/color]",
	Log = "{1} is manning {2}",
};

// scripts\skills\actives\nggh_mod_mind_break_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_mind_break_skill <- {
	Name = "Mind Break",
	Description = "Slowly break the mind of your prey with an unseen, sinister force.",
	KilledString = "Mind Broken",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Inflicts [color=%status%]Mind Broken[/color], which lowers the target's Resolve",
	Log = "{1} doesn\'t feel anything",
};

// scripts\skills\actives\nggh_mod_mounted_charge.nut
::Nggh_MagicConcept.Strings.nggh_mod_mounted_charge <- {
	Name = "Mounted Charge",
	Description = "Push your mount forward with speed, ending in an impact that staggers an enemy.",
	Tooltip1 = "Improves your next mounted charge attack within this round",
	Tooltip2 = "The charge may knock back, stagger or daze on a hit",
	Tooltip3 = "[color=%negative%]Cannot be used while rooted[/color]",
	Tooltip4 = "[color=%negative%]Cannot be used with a ranged weapon[/color]",
	Tooltip5 = "[color=%negative%]Cannot be used while engaged in melee[/color]",
};

// scripts\skills\actives\nggh_mod_nacho_vomit_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_nacho_vomit_skill <- {
	Name = "Throw Up",
	Description = "Time to look back at what I ate this morning. Uwwwww Owhwhwhwh! Looks better than I thought.",
	Tooltip1 = "[color=%negative%]Your belly is empty[/color]",
	Tooltip2 = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
	Log = "{1} throws up {2} out.",
};

// scripts\skills\actives\nggh_mod_patting_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_patting_skill <- {
	Name = "Petting",
	Description = "An indescribably nice pat. You can feel the love deep inside and want to be petted more and more. Just kidding! This is a dangerous mental attack that can distract or incapacitate anyone unlucky enough to fall for its trick, unless their head is crushed by its memetic power first.",
	Tooltip1 = "Has a [color=%positive%]100%[/color] chance to hit the head",
	Tooltip2 = "Has a [color=%positive%]50%[/color] chance to [color=%status%]Distract[/color] on a hit",
	Tooltip3 = "Has a [color=%positive%]{1}%[/color] chance to [color=%status%]Distract[/color] on a hit",
	Log = "{1} is distracted due to the pet",
	Text1 = "They dodged all my head pats",
	Text2 = "Can\'t give any head pat in this battle",
	Text3 = "Just petted someone in the last battle",
	Text4 = "I just killed someone with my head pat",
};

// scripts\skills\actives\nggh_mod_possess_all_undead.nut
::Nggh_MagicConcept.Strings.nggh_mod_possess_all_undead <- {
	Name = "Possess Undead",
	Log = "{1} possesses his creations",
};

// scripts\skills\actives\nggh_mod_raise_all_undead.nut
::Nggh_MagicConcept.Strings.nggh_mod_raise_all_undead <- {
	Name = "Raise Undead",
	Log = "{1} uses Raise Undead",
};

// scripts\skills\actives\nggh_mod_raise_all_undead_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_raise_all_undead_skill <- {
	Name = "The Black Book",
	Description = "Witness the true power that can overcome death. The Book allows you to raise all the dead on the map to fight for you.",
	Tooltip1 = "[color=%negative%]Can only be used once per battle[/color]",
	Tooltip2 = "[color=%positive%]{1}[/color] corpse(s) can be raised",
	Tooltip3 = "[color=%negative%]There are no suitable corpses on the map[/color]",
	Log = "{1} has mastered death!",
};

// scripts\skills\actives\nggh_mod_shadow_copy_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_shadow_copy_skill <- {
	Name = "Shadow Copy",
	Description = "Invoke a copy of yourself made of shadow to aid you in battle while also expanding your realm of darkness. Your shadow copy can only exist within the realm of darkness and will respawn as long as the darkness persists. Only one shadow copy can exist at a time.",
	Tooltip1 = "[color=%negative%]You haven't created your realm of darkness yet[/color]",
	Tooltip2 = "A shadow copy is under your control",
	Tooltip3 = "Instantly respawns your shadow copy at the targeted area",
	Tooltip4 = "Darkness reigns over this place. Be afraid and be cautious. Created by {1}",
	Log = "A nightmarish entity emerges from the darkness",
};

// scripts\skills\actives\nggh_mod_spit_acid_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_spit_acid_skill <- {
	Name = "Spit Acidic Blood",
	Description = "Spit your own acidic blood at a target as a ranged attack. Be careful, it can easily splash onto others nearby.",
	Tooltip1 = "Costs [color=%negative%]{1}[/color] Hitpoints to use",
	Tooltip2 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip3 = "Destroys [color=%damage%]20%[/color] of the target's armor each turn for 3 turns",
	Tooltip4 = "Has a [color=%damage%]45%[/color] chance to also hit bystanders at the same or a lower height level",
	Tooltip5 = "[color=%negative%]Your health is too low[/color]",
	Log = "The acidic blood splashes to {1}\'s face",
};

// scripts\skills\actives\nggh_mod_stomp.nut
::Nggh_MagicConcept.Strings.nggh_mod_stomp <- {
	Name = "Stomp",
	Description = "Use your immense weight to stomp the ground, causing a shockwave that damages nearby enemies and may stagger or even daze them. Impossible to dodge.",
	Tooltip1 = "Deals damage to everyone adjacent to the user",
	Tooltip2 = "May inflict [color=%status%]Staggered[/color], [color=%status%]Dazed[/color] or [color=%status%]Distracted[/color] on a hit",
	Log1 = "{1} has distracted {2} for one turn",
	Log2 = "{1} has dazed {2} for 2 turns",
	Log3 = "{1} has staggered {2} for 2 turns",
};

// scripts\skills\actives\nggh_mod_summon_flying_skulls_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_summon_flying_skulls_skill <- {
	Name = "Raise Screaming Skulls",
	Description = "Summon a group of flying skulls on a kamikaze mission. Up to 12 skulls can be spawned per use.",
	Tooltip1 = "[color=%positive%]{1}[/color] 'Screaming Skull(s)' on the map",
	Tooltip2 = "There are no 'Screaming Skulls' on the map",
	Tooltip3 = "[color=%negative%]Can only spawn more while there are fewer than 7 'Screaming Skulls'[/color]",
	Tooltip4 = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
	Log = "{1} has mastered death!",
};

// scripts\skills\actives\nggh_mod_summon_mirror_image_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_summon_mirror_image_skill <- {
	Name = "Mirror Image",
	Description = "Create mirror copies of yourself all over the map to aid your cause.",
	Tooltip = "[color=%negative%]Can only be used once per battle[/color]",
	Log = "{1} transcends time and place!",
};

// scripts\skills\actives\nggh_mod_sweep.nut
::Nggh_MagicConcept.Strings.nggh_mod_sweep <- {
	Name = "Sweeping Strike",
	Description = "Swing your mighty hand to the side, damaging multiple targets unlucky enough to get hit. May knock them back.",
	KilledString = "Smashed",
	Tooltip1 = "Has [color=%negative%]-15%[/color] chance to hit",
	Tooltip2 = "Can hit up to 3 targets",
	Log1 = "{1} has lost balance and stumble",
	Log2 = "{1} has staggered {2} for one turn",
};

// scripts\skills\actives\nggh_mod_throw_rock.nut
::Nggh_MagicConcept.Strings.nggh_mod_throw_rock <- {
	Name = "Boulder Toss",
	Description = "Who needs a catapult when you have a giant golem as a siege weapon? Good luck trying to block this 'little' rock with a shield. Cannot be used in melee.",
	Tooltip1 = "Has a [color=%positive%]100%[/color] chance to [color=%status%]Daze[/color] the target on a hit",
	Tooltip2 = "Throws a huge [color=%status%]Boulder[/color] at the enemy",
	Tooltip3 = "[color=%negative%]Cannot be used while engaged in melee[/color]",
	Log = "{1} struck a hit that leaves {2} dazed",
};

// scripts\skills\actives\nggh_mod_unhold_grapple.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_grapple <- {
	Name = "Grapple",
	Description = "Grab hold of a target and restrain them, or fling them around like a toy for a 3-hit attack. Requires a free main hand.",
	Tooltip1 = "Has [color=%positive%]+10%[/color] chance to hit and deals [color=%damage%]+10[/color] damage due to unarmed mastery",
	Tooltip2 = "Has a [color=%positive%]100%[/color] chance to [color=%status%]Disarm[/color] on a hit due to unarmed mastery",
	Tooltip3 = "Has a [color=%positive%]50%[/color] chance to [color=%status%]Disarm[/color]",
	Tooltip4 = "Deals damage instead of grappling if the target is not immune to knockback and grab",
	Tooltip5 = "Can uproot trees or lift rocks",
	Log1 = "{1} tears down a tree and uses it as a makeshift weapon",
	Log2 = "{1} lift a rock up",
	Log3 = "{1} uses {2} and misses {3} (Chance: {4}, Rolled: {5})",
	Log4 = "{1} has grappled {2} for two turns (Chance: {3}, Rolled: {4})",
	Log5 = "{1} grabs {2} and starts thrashing wildly around (Chance: {3}, Rolled: {4})",
	Tooltip6 = "Immune to knockback and grab",
	Tooltip7 = "Target is rooted",
	Tooltip8 = "Insufficient space",
	Tooltip9 = "Inflicts [color=%damage%]{1}[/color] damage to hitpoints",
	Tooltip10 = "Of which [color=%damage%]{1}[/color] damage ignores armor",
	Tooltip11 = "Inflicts [color=%damage%]{1}[/color] damage to armor",
};

// scripts\skills\actives\nggh_mod_unhold_hand_to_hand.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_hand_to_hand <- {
	Name = "Hand-to-Hand Attack",
	Description = "Use your limbs to inflict damage on your enemy. Damage depends on your training.",
	KilledString = "Smashed",
	Tooltip1 = "Has [color=%positive%]+5%[/color] chance to hit",
	Tooltip2 = "Has a [color=%positive%]100%[/color] chance to [color=%status%]Stagger[/color] the target",
	Log = "{1} has staggered {2} for one turn",
};

// scripts\skills\actives\nggh_mod_unhold_throw_rock.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_throw_rock <- {
	Name = "Throw Rock",
	Description = "Hurl a huge rock at a target. Good luck blocking it with a shield! Cannot be used while engaged in melee.",
	KilledString = "Smashed",
	Tooltip1 = "Ignores the bonus to Melee Defense granted by shields",
	Tooltip2 = "[color=%negative%]Prevents the user from using any other weapon skill[/color]",
	Tooltip3 = "[color=%negative%]Cannot be used while engaged in melee[/color]",
};

// scripts\skills\actives\nggh_mod_unstoppable_charge.nut
::Nggh_MagicConcept.Strings.nggh_mod_unstoppable_charge <- {
	Name = "Ram",
	Description = "Charge forward with unbelievable speed and ram into the enemy formation, knocking back, stunning and damaging them in the process. Cannot be used in melee.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Can inflict [color=%status%]Stunned[/color] and knock back targets",
	Tooltip3 = "[color=%negative%]Cannot be used while engaged in melee[/color]",
	Log1 = "{1} has stunned {2} for one turn",
	Log2 = "{1} has staggered {2} for one turn",
	Log3 = "{1} has knocked back {2}",
	Log4 = "{1} charges",
};

// scripts\skills\actives\nggh_mod_uproot_aoe_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_uproot_aoe_skill <- {
	Name = "Shatter The Earth",
	Description = "Use hidden roots to make the ground erupt, sending rock shrapnel everywhere.",
	Tooltip1 = "Has [color=%positive%]+10%[/color] chance to hit",
	Tooltip2 = "Can hit up to 6 targets",
	Tooltip3 = "Breaks [color=%status%]Defensive Stance[/color]",
	Log = "{1} has staggered {2} for one turn",
};

// scripts\skills\backgrounds\nggh_mod_charmed_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_charmed_background <- {
	BackgroundDescription = "A victim who has fallen for your wicked charm, now is no less than a slave for the mistress's desire.",
	Tooltip1 = "All melee attack skills cost [color=%positive%]1[/color] less AP",
	Tooltip2 = "Receives [color=%negative%]penalties[/color] if the combined Maximum Fatigue penalty of body and head armor is above {1}",
};

// scripts\skills\backgrounds\nggh_mod_hexe_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_background <- {
	Tooltip = "Immune to [color=%status%]Charm[/color] and [color=%status%]Hex[/color]",
};

// scripts\skills\backgrounds\nggh_mod_hexe_commander_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_commander_background <- {
	Name = "Elder Hexe",
	Text = "Every since %name% was a child, she wanted everything, a greedy girl she was. Her plate was always fill with wonderous goodness, dressed in the finest outfit. But she can't have a charming looks or a true authority above others, that is why she stepped in the realm of dark art. \nShe was banished out of her home town for her dreadful deeds but at least she still kept her life, hiding herself in deep forest. With vengeance and greed powered her to seek more power, %name% has become a fearsome crone after years and years worth of practicing black magic and brewing strange potions. She brought waste to the town had banished her, not a single soul was spared, children was brewed into potions to return her youth, the adult were left to feed crows. \nBut soon something expectingly happened, %name% met a fools came to ruin her grand ritual. She was cursed in the end! Beautiful as goddess but powerless to the contract she has been eternally bounded.",
};

// scripts\skills\backgrounds\nggh_mod_hexe_regular_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_regular_background <- {
	Name = "Hexe",
	Tooltip = "[color=%positive%]Member of Nacho fanclub[/color]",
	Text = "The Hexe is a malevolent old crone living in swamps and forests outside of villages alone or in a coven with other Hexen. They’re human, but have long sacrificed their humanity for otherworldly powers. They’re feared, but also worshiped by some. They’re burned at the stake, and yet people seek them out to plead for miracles. They lure and abduct little children to make broth and concoctions out of, they strike terrible pacts with villagers to receive their firstborn, they weave curses and cast hexes. Their huts may or may not be made of candy. With her sorcery, a Hexe can enthrall wild beasts, and even warp the mind of humans, and so will often be found in the company of creatures that serve her",
};

// scripts\skills\backgrounds\nggh_mod_luft_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_luft_background <- {
	Name = "Skin Ghoul Mascot",
	Text1 = "You know him when you join BB Legends Mod discord. The one and only lovable nacho who knows more than scratching and eating, he can pet you and charm you. With his sassy ghoulish body and cute jester hat, no nacho can resist his call. \n\nHe likes to pet everything from Unholds, Direwolves to his own nacho buddies, Poss, discord members. His pat meets no bounds, if he saw you, he will pet you. \n\nPssss! Some said he likes to eat discord member for dinner.",
	Tooltip1 = "Discord Mod",
	Tooltip2 = "Likes to pet everything",
	Tooltip3 = "Magically turns any hat put on his head into a jester hat",
	Tooltip4 = "Needs to eat a [color=%negative%]corpse[/color] every battle or will shrink in size",
	Tooltip5 = "Immune to [color=%status%]Charm[/color] and [color=%status%]Hex[/color]",
	Text2 = "Rat Enjoyer",
	Text3 = "Luft",
	Text4 = "My name is Luft. Quit changing it",
	Text5 = "The Rat Enjoyer",
	Text6 = "I like rats. Please don't change it",
};

// scripts\skills\backgrounds\nggh_mod_spider_eggs_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_spider_eggs_background <- {
	Name = "Webknecht Eggs",
	BackgroundDescription = "Please don\'t turn me into scrambled eggs.",
	Tooltip = "Spawns a [color=%status%]Webknecht[/color] every week and adds it to your roster",
	Text1 = "Want an egg?",
	Text2 = "Hatched a few minutes ago",
};

// scripts\skills\effects\nggh_mod_afterimage_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_afterimage_effect <- {
	Name = "Afterimage",
	Text1 = "{1} (x{2})",
	Text2 = "This character leaves an afterimage when teleporting, making them harder to hit. This effect wears off at the start of their next turn.",
	Tooltip1 = "[color=%positive%]+{1}[/color] Melee Defense",
	Tooltip2 = "[color=%positive%]+{1}[/color] Ranged Defense",
};

// scripts\skills\effects\nggh_mod_blind_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_blind_effect <- {
	Name = "Blinded by Acid",
	Text = "This character's face has been splashed with the acidic blood of a Lindwurm, leaving them temporarily blinded and in complete panic. Pain and darkness, the perfect recipe for disaster. Wears off in [color=%negative%]{1}[/color] turn(s).",
	Tooltip1 = "[color=%negative%]-{1}%[/color] Melee Skill",
	Tooltip2 = "[color=%negative%]-{1}%[/color] Ranged Skill",
	Tooltip3 = "[color=%negative%]-{1}%[/color] Melee Defense",
	Tooltip4 = "[color=%negative%]-{1}%[/color] Ranged Defense",
	Tooltip5 = "[color=%negative%]-{1}%[/color] Initiative",
	Tooltip6 = "[color=%negative%]-{1}%[/color] Resolve",
	Tooltip7 = "[color=%negative%]-{1}%[/color] Vision",
};

// scripts\skills\effects\nggh_mod_bone_plating_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_bone_plating_effect <- {
	Name = "Bone Plating",
	Text1 = "1 hit",
	Text2 = "up to {1} hits",
	Text3 = "Completely absorbs {1} that does not ignore armor",
	Log = "Damage absorbed by Bone Plating",
};

// scripts\skills\effects\nggh_mod_favoured_night_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_favoured_night_effect <- {
	Name = "Nocturnal",
	Description = "This character is comfortable in the dark and fights better at night.",
	Tooltip1 = "[color=%positive%]+5%[/color] Attack Damage",
	Tooltip2 = "[color=%positive%]+10%[/color] Melee Defense",
	Tooltip3 = "[color=%positive%]+10%[/color] Ranged Defense",
};

// scripts\skills\effects\nggh_mod_frenzy_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect <- {
	Name = "Frenzy",
	Text = "RAAAARGH! This character is in a frenzy for [color=%positive%]{1}[/color] more turn(s), becoming reckless but showing unimaginable strength.",
	Tooltip1 = "[color=%positive%]+15%[/color] Melee Damage",
	Tooltip2 = "[color=%positive%]+15%[/color] Melee Skill",
	Tooltip3 = "[color=%positive%]+50%[/color] Initiative",
	Tooltip4 = "[color=%negative%]-50%[/color] Melee Defense",
	Tooltip5 = "All skills cost [color=%positive%]1[/color] less AP",
	Tooltip6 = "Can inflict an additional stack of [color=%status%]Overwhelmed[/color] on the target",
	Tooltip7 = "Immune to knockback and grab",
	Tooltip8 = "Immune to [color=%status%]Stun[/color]",
	Log = "{1} is dazed for 2 turns",
};

// scripts\skills\effects\nggh_mod_ghost_debuff_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_debuff_effect <- {
	Name = "Ooooh! You Have Been Spooked",
};

// scripts\skills\effects\nggh_mod_ghost_possessed_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_possessed_effect <- {
	Text1 = "{1} by {2}",
	Name = "Possessed",
	Text2 = "This character has been possessed and no longer has any control over their actions. They are a puppet with no choice but to obey their master. Wears off in [color={1}]{2}[/color] turn(s).",
	Log = "{1} has been banished out of {2}\'s body",
};

// scripts\skills\effects\nggh_mod_ghost_possessed_player_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_possessed_player_effect <- {
	Text1 = "{1} by {2}",
	Name = "Possessed",
	Text2 = "This character has been possessed and no longer has any control over their actions. They are a puppet with no choice but to follow your will.",
	Log = "{1} has been expelled out of {2}\'s body",
};

// scripts\skills\effects\nggh_mod_intimidated_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_intimidated_effect <- {
	Name1 = "Intimidated",
	Name2 = "Intimidated (Extreme)",
};

// scripts\skills\effects\nggh_mod_kraken_ensnare_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_ensnare_effect <- {
	Name = "Entangled",
	Description = "This character is entangled in a giant tentacle, drawing them ever closer to a gaping maw that threatens to devour them whole.",
	Text = "This character is entangled in a giant tentacle, drawing them ever closer to a gaping maw that threatens to devour them whole. Each turn, the tentacle grips ever tighter, crushing them for [color={1}]{2}[/color] - [color={3}]{4}[/color] Hitpoints.",
	Tooltip1 = "[color=%negative%]Unable to move[/color]",
	Tooltip2 = "[color=%negative%]Unable to use skills[/color]",
	Tooltip3 = "[color=%negative%]-50%[/color] Initiative",
};

// scripts\skills\effects\nggh_mod_manning_siege_weapon_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_manning_siege_weapon_effect <- {
	Name = "Manning a ",
	Text = "This character is manning a {1}. Each time they end their turn with 4 or more AP, their vision increases by 1 from the extra time spent on lookout. The Lookout perk or a released falcon improves vision further.",
	Tooltip1 = "[color={1}]+{2}[/color] Vision",
	Tooltip2 = "[color={1}]+3[/color] Vision thanks to your falcon",
};

// scripts\skills\effects\nggh_mod_mind_break_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_mind_break_effect <- {
	Name = "Mind Broken",
	Text1 = "{1} (x{2})",
	Text2 = "This character's mind is at its breaking point, worn down by horrifying images flashing through their head non-stop, leaving them extremely vulnerable to other mental attacks. Wears off after [color={1}]{2}[/color] turn(s).",
	Tooltip = "[color=%negative%]-{1}[/color] Resolve",
};

// scripts\skills\effects\nggh_mod_nacho_eat_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_nacho_eat_effect <- {
	Name = "Strengthen",
	Text = "Delicious! This meal has made this character healthier for [color=%positive%]{1}[/color] more turn(s). This effect can stack.",
	Tooltip1 = "[color=%positive%]+25%[/color] Attack Damage",
	Tooltip2 = "[color=%positive%]+5[/color] Fatigue Recovery per turn",
	Tooltip3 = "[color=%positive%]+10[/color] Resolve",
};

// scripts\skills\effects\nggh_mod_reign_of_darkness_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_reign_of_darkness_effect <- {
	Name = "Engulfed By Darkness",
	Text = "This character is consumed by unnatural darkness and is showing signs of fear. As the horrors eat away at their sanity, they will soon break.",
	Tooltip1 = "[color=%negative%]-5%[/color] Resolve",
	Tooltip2 = "[color=%negative%]-10%[/color] Initiative",
	Tooltip3 = "More vulnerable to [color=%status%]Nightmare[/color]",
};

// scripts\skills\effects\nggh_mod_true_possessed_undead_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_true_possessed_undead_effect <- {
	Name = "Masterfully Possessed",
};

// scripts\skills\effects\nggh_mod_true_possessing_undead_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_true_possessing_undead_effect <- {
	Name = "Possessing Undead",
	Log = "{1} lost concentration",
};

// scripts\skills\effects\nggh_mod_well_fed_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect <- {
	Name = "Well Fed",
	Text1 = "Having eaten so many corpses, this character is content with life but still ready for battle, and eats less \"regular food\". Lasts for one battle.",
	Tooltip = "[color=%positive%]-25%[/color] Daily Food Consumption",
	Text2 = "Max Action Points",
	Text3 = "Max Fatigue",
	Text4 = "Melee Skill",
	Text5 = "Melee Defense",
	Text6 = "Melee Damage",
	Text7 = "Damage Taken",
	Text8 = "Experience Gain",
};

// scripts\skills\effects_world\nggh_mod_blessed_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_blessed_effect <- {
	Name = "Blessed",
	Description = "A reward for your success. You feel better than ever.",
	Text = "{1}The effect wears off in {2} days.",
	Tooltip1 = "[color=%positive%]+5%[/color] Resolve",
	Tooltip2 = "[color=%positive%]+5%[/color] Initiative",
};

// scripts\skills\effects_world\nggh_mod_world_cursed_badly_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_world_cursed_badly_effect <- {
	Text = "{1}The effect will weaken as time passes, but you must make sure the next ritual succeeds or an even worse fate awaits you.",
	Tooltip1 = "[color=%negative%]-{1}%[/color] Resolve",
	Tooltip2 = "[color=%negative%]Can\'t use Captive Charm[/color]",
	Tooltip3 = "Starts combat at Wavering morale",
};

// scripts\skills\effects_world\nggh_mod_world_cursed_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_world_cursed_effect <- {
	Name = "Cursed",
	Description = "You have failed to do what you must do. This is the punishment for your failure.",
	Text = "{1}You must not fail again, or a dire fate awaits you.",
	Tooltip = "[color=%negative%]-25%[/color] Resolve",
};

// scripts\skills\eggs\nggh_mod_add_egg.nut
::Nggh_MagicConcept.Strings.nggh_mod_add_egg <- {
	Name = "More Egg",
	Description = "Spawns more eggs.",
	Tooltip = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
};

// scripts\skills\eggs\nggh_mod_attach_egg.nut
::Nggh_MagicConcept.Strings.nggh_mod_attach_egg <- {
	Name = "Stick on Spider",
	Description = "Get carried by a friendly spider. Ohh! My eight-legged Uber is here.",
	Log = "{1} takes a ride on {2}",
};

// scripts\skills\eggs\nggh_mod_auto_mode_spawned_spider.nut
::Nggh_MagicConcept.Strings.nggh_mod_auto_mode_spawned_spider <- {
	Name = "Autopilot",
	Description = "Toggle the autopilot mode of your spawned spiders.",
};

// scripts\skills\eggs\nggh_mod_egg_rider.nut
::Nggh_MagicConcept.Strings.nggh_mod_egg_rider <- {
	Name = "On A Ride",
	Description = "What are you looking at? Never seen someone take an Uber?",
	Text = "You're riding on [color=#1e468f]{1}[/color]! There are advantages to it, mobility for example. But in the end, there is another life for you to worry about.",
};

// scripts\skills\eggs\nggh_mod_eggs_special.nut
::Nggh_MagicConcept.Strings.nggh_mod_eggs_special <- {
	Name = "Webknecht Eggs",
	Description = "Shows how many eggs are ready to hatch.",
	Tooltip = "Currently has [color=%positive%]{1}[/color] spiderling(s)",
};

// scripts\skills\eggs\nggh_mod_spawn_more_spiders.nut
::Nggh_MagicConcept.Strings.nggh_mod_spawn_more_spiders <- {
	Name = "Hatch All Eggs",
	Description = "Forces all Webknecht eggs in the hive to hatch at once.",
	Tooltip1 = "Uses all available eggs to spawn spiderlings around you",
	Tooltip2 = "[color=%negative%]You can\'t have more than {1} spiders at the same time[/color]",
};

// scripts\skills\eggs\nggh_mod_spawn_spider.nut
::Nggh_MagicConcept.Strings.nggh_mod_spawn_spider <- {
	Name = "Hatch Egg",
	Description = "Force a Webknecht to hatch from an egg.",
	Tooltip1 = "The spiderling can act immediately",
	Tooltip2 = "The spiderling inherits most of the Hive's perks",
	Tooltip3 = "The spiderling has [color=%positive%]{1}%[/color] better stats than normal",
	Tooltip4 = "[color=%negative%]You can't have more than 5 spiders at the same time[/color]",
};

// scripts\skills\eggs\nggh_mod_unleash_temp_spider.nut
::Nggh_MagicConcept.Strings.nggh_mod_unleash_temp_spider <- {
	Name = "Dismount",
	Description = "Get down from your mount.",
	Log = "{1} dismounts from {2}",
};

// scripts\skills\hexe\nggh_mod_charm_captive_spell.nut
::Nggh_MagicConcept.Strings.nggh_mod_charm_captive_spell <- {
	Name = "Captive Charm",
	Description = "A powerful charm that can permanently turn an enemy into a faithful slave. Affected target will be mesmerized by your charm and unable to do anything for the rest of the battle.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Has [color=%positive%]+10%[/color] chance to charm an adjacent target",
	Tooltip3 = "Permanently [color=%status%]Charms[/color] the target",
	Tooltip4 = "[color=%negative%]You are not allowed to use this in the arena[/color]",
	Tooltip5 = "[color=%negative%]You cannot charm any more foes[/color]",
	Tooltip6 = "Can charm [color=%negative%]{1}[/color] foe(s) in this battle",
	Log1 = "{1} resists being charmed thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log2 = "{1} has been captive by your charm (Chance: {2}, Rolled: {3})",
	Text1 = "Found a new purpose in life. To serve {1}! Of course!",
	Tooltip7 = "Limit reached",
	Tooltip8 = "Extremely high resistance",
	Tooltip9 = "Immune to Charm",
	Tooltip10 = "Mindless",
	Tooltip11 = "Possessed",
	Tooltip12 = "Already charmed",
	Tooltip13 = "Why?",
	Text2 = "Can\'t be charmed",
	Tooltip14 = "Requires the {1} perk",
	Tooltip15 = "Failed attempt(s): {1}/{2}",
	Tooltip16 = "Your charm strength: [color=#0b0084]{1}[/color]",
	Tooltip17 = "Target\'s resistance: [color=#0b0084]{1}[/color]",
	Text3 = "Fearsome Monster",
	Tooltip18 = "A {1}",
	Text4 = "God",
	Text5 = "Eldritch Horror",
	Tooltip19 = "{1} Difficulty",
	Tooltip20 = "{1} Failed attempt(s)",
	Tooltip21 = "{1} Whipped (x{2})",
	Tooltip22 = "{1} Temporarily charmed",
	Tooltip23 = "{1} Debuff",
	Tooltip24 = "{1} Unharmed",
	Text6 = "Severe injury",
	Text7 = "Light injury",
	Tooltip25 = "{1} Intimidated",
	Tooltip26 = "{1} Surrounded",
	Tooltip27 = "{1} Allies nearby",
	Tooltip28 = "{1} Too close",
};

// scripts\skills\hexe\nggh_mod_charm_resistance_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_charm_resistance_effect <- {
	Name = "Charm Resistance",
};

// scripts\skills\hexe\nggh_mod_charm_spell.nut
::Nggh_MagicConcept.Strings.nggh_mod_charm_spell <- {
	Name = "Charm",
	Description = "A simple charm that makes affected foes fight for you. Can also be used to capture a small pet dog. The chance of success is based on the Resolve of both the caster and the target.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Has [color=%positive%]+10%[/color] chance to charm an adjacent target",
	Tooltip3 = "Temporarily [color=%status%]Charms[/color] the target",
	Tooltip4 = "Can also remove [color=%status%]Charmed[/color] from a target",
	Tooltip5 = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
	Tooltip6 = "[color=%negative%]You can only temporarily charm one target at a time[/color]",
	Log1 = "{1} dispels charmed effect from {2}",
	Log2 = "{1} resists being charmed thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log3 = "{1} is charmed (Chance: {2}, Rolled: {3})",
	Tooltip7 = "Extremely high magic resistance",
	Tooltip8 = "Immune to Charm",
	Tooltip9 = "Mindless",
	Tooltip10 = "Possessed",
	Tooltip11 = "Charmed",
	Tooltip12 = "Why?",
	Tooltip13 = "Too weak to simp",
	Tooltip14 = "Your Resolve: [color=#0b0084]{1}[/color]",
	Tooltip15 = "Target's Resolve: [color=#0b0084]{1}[/color]",
	Tooltip16 = "Can be charmed as a pet",
	Tooltip17 = "{1} Failed attempt(s)",
	Tooltip18 = "{1} Whipped (x{2})",
	Tooltip19 = "{1} Default Bonus",
	Text = "Light injury",
	Tooltip20 = "{1} Severe injury",
	Tooltip21 = "{1} Intimidated",
	Tooltip22 = "{1} Surrounded",
	Tooltip23 = "{1} Allies nearby",
	Tooltip24 = "{1} Too close",
};

// scripts\skills\hexe\nggh_mod_charmed_captive_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_charmed_captive_effect <- {
	Name = "Bewitched",
	Text = "This character has been charmed. They no longer have any control over their actions and are a puppet with no choice but to obey their master. Wears off in [color={1}]{2}[/color] turn(s).\n\nThe higher a character's Resolve, the higher the chance to resist being charmed.",
};

// scripts\skills\hexe\nggh_mod_charmed_pet_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_charmed_pet_effect <- {
	Name = "Charmed",
	Text = "This character has been charmed by you. They no longer have any control over their actions and are a puppet with no choice but to obey their master.",
};

// scripts\skills\hexe\nggh_mod_fake_charmed_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_fake_charmed_effect <- {
	Name = "Simp",
	Text1 = "Simp No More",
	Text2 = "{1} (lv. {2})",
	Text3 = "This character has been charmed by you. They no longer have any control over their actions and are a puppet with no choice but to obey their e-girl overlord. Your everyday simp, no more, no less.",
	Tooltip = "[color=%positive%]+20[/color] Resolve",
};

// scripts\skills\hexe\nggh_mod_hex_master_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_hex_master_effect <- {
	Name = "Protected by a Hex",
	Text = "This character is under the protection of a hex. All attacks against them are redirected to the cursed victim, regardless of distance. The hex wears off next turn.",
	Tooltip = "Can redirect [color=%positive%]{1}[/color] attack(s)",
};

// scripts\skills\hexe\nggh_mod_hex_slave_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_hex_slave_effect <- {
	Name = "Hex",
	KilledString = "Died from a hex",
	Text = "This character has been cursed to feel the pain and receive all the wounds meant for someone else. Be careful, as it could kill them. The effect lasts for another [color=%negative%]1[/color] turn.",
};

// scripts\skills\hexe\nggh_mod_hex_spell.nut
::Nggh_MagicConcept.Strings.nggh_mod_hex_spell <- {
	Name = "Hex",
	Description = "Curse a target with a hex that redirects any bodily harm dealt to the caster onto that target.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Redirects attacks to the [color=%status%]Hexed[/color] target",
	Tooltip3 = "Can be used to remove [color=%status%]Hex[/color] from an ally",
	Tooltip4 = "[color=%negative%]Can be used again after {1} turn(s)[/color]",
	Log1 = "{1} fails to hex {2}",
	Log2 = "{1} hex {2}",
};

// scripts\skills\hexe\nggh_mod_hexe_whip.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_whip <- {
	Name = "Crack the Whip",
	Description = "Remind your simp who their mommy is with a good whipping, so that they give their all to you. 'Always listen to your mommy.'",
	KilledString = "Whipped to death",
	Tooltip1 = "Inflicts [color=%damage%]2[/color] - [color=%damage%]5[/color] damage that ignores armor",
	Tooltip2 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip3 = "Gives the targeted simp [color=%status%]Whipped[/color], increasing many of their stats for 2 rounds. The higher their Simp Level, the bigger the increase.",
	Tooltip4 = "Removes [color=%status%]Charmed[/color] from the targeted simp",
	Tooltip5 = "Resets the morale of the targeted simp to Steady if it is currently lower",
	Tooltip6 = "Upgraded by the [color=%positive%]{1}[/color] perk",
	Text = "This character just received a warm reminder of what they need to do for their mommy. Lasts for another {1} round(s).",
};

// scripts\skills\hexe\nggh_mod_sleep_spell.nut
::Nggh_MagicConcept.Strings.nggh_mod_sleep_spell <- {
	Name = "Sleep",
	Description = "Uses magic to put a target into a deep sleep for 3 turns. The chance of success is based on the Resolve of both the caster and the target.",
	Tooltip1 = "Has a range of [color=%positive%]{1}[/color] tiles",
	Tooltip2 = "Has [color=%positive%]+{1}%[/color] chance to succeed",
	Tooltip3 = "Puts the target to [color=%status%]Sleep[/color]",
	Log1 = "{1} resists the urge to sleep thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log2 = "{1} falls to sleep (Chance: {2}, Rolled: {3})",
	Tooltip4 = "Extremely high magic resistance",
	Tooltip5 = "Immune to Sleep",
	Tooltip6 = "Stunned",
	Tooltip7 = "Allied",
	Tooltip8 = "Mindless",
	Tooltip9 = "Why?",
	Tooltip10 = "Your Resolve: [color=#0b0084]{1}[/color]",
	Tooltip11 = "Target's Resolve: [color=#0b0084]{1}[/color]",
	Tooltip12 = "{1} Default bonus",
	Tooltip13 = "{1} Distance of {2}",
	Tooltip14 = "{1} Too close",
	Tooltip15 = "{1} Debuff",
	Tooltip16 = "{1} Intimidated",
	Tooltip17 = "{1} Surrounded",
	Tooltip18 = "{1} Allies nearby",
};

// scripts\skills\nggh_mod_rider_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_rider_skill <- {
	Tooltip1 = "[u][size=14]Health State[/size][/u]",
	Tooltip2 = "[u][size=14]Quirks Gained[/size][/u]",
	Tooltip3 = "[u][size=14]Stat Modifiers[/size][/u]",
	Tooltip4 = "[color=%positive%]+{1}[/color] Action Points",
	Tooltip5 = "[color=%positive%]+{1}[/color] Max Fatigue",
	Tooltip6 = "[color=%negative%]{1}[/color] Max Fatigue",
	Tooltip7 = "[color=%positive%]+{1}[/color] Initiative",
	Tooltip8 = "[color=%negative%]{1}[/color] Initiative",
	Tooltip9 = "[color=%negative%]-10%[/color] Ranged Skill",
	Tooltip10 = "[color=%negative%]-35%[/color] Ranged Skill",
	Tooltip11 = "[color=%negative%]-10%[/color] Ranged Damage",
	Tooltip12 = "[color=%positive%]+{1}[/color] Melee Defense",
	Tooltip13 = "[color=%negative%]{1}[/color] Melee Defense",
	Tooltip14 = "[color=%positive%]+{1}[/color] Ranged Defense",
	Tooltip15 = "[color=%negative%]{1}[/color] Ranged Defense",
	Tooltip16 = "Reduces the Resolve of any opponent engaged in melee by [color=%negative%]{1}[/color]",
	Tooltip17 = "All active skills cost [color=%negative%]1[/color] more AP",
};

// scripts\skills\nggh_mod_toggle_mode_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_toggle_mode_skill <- {
	Text1 = "Toggle {1}",
	Text2 = "Allows you to turn [color=%status%]ON[/color]/[color=%status%]OFF[/color] ",
	Tooltip1 = "{1} mode is [color=%status%]ON[/color]",
	Tooltip2 = "{1} mode is [color=%status%]OFF[/color]",
};

// scripts\skills\perk_nggh_locked.nut
::Nggh_MagicConcept.Strings.perk_nggh_locked <- {
	Tooltip = "[color=%negative%][b](This perk is locked)[/b][/color]\n\n{1}",
};

// scripts\skills\perks\perk_nggh_alp_living_nightmare.nut
::Nggh_MagicConcept.Strings.perk_nggh_alp_living_nightmare <- {
	Log = "The nightmare manifests itself from {1}\'s dream",
	Tooltip = "Darkness reigns over this place. Be afraid and be cautious. Created by {1}",
};

// scripts\skills\perks\perk_nggh_alp_nightmare_mastery.nut
::Nggh_MagicConcept.Strings.perk_nggh_alp_nightmare_mastery <- {
	Log = "{1} heals for {2} points",
};

// scripts\skills\perks\perk_nggh_basilisk_aim_head.nut
::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect <- {
	Name = "Poisoned (basilisk)",
	Description = "A paralysing poison is running through %their% veins. It takes hold a little more every turn: first it leaves %them% Baffled, then Dazed, and finally Stunned.",
	KilledString = "Died from basilisk poison",
	Tooltip1 = "[color=%negative%]%_damage%[/color] Hitpoint damage received every turn",
	Tooltip2 = "Will leave this character [color=%status%]%_stage%[/color] at the start of their next turn",
	Tooltip3 = "Wears off in [color=%negative%]%_turnsLeft%[/color] turn(s)",
	Stage1 = "Baffled",
	Stage2 = "Dazed",
	Stage3 = "Stunned",
	Log = "{1} is {2} by paralysing poison",
	Hover = " every turn",
};

::Nggh_MagicConcept.Strings.perk_nggh_basilisk_paralysing_poison <- {
	Log = "{1} is poisoned",
};

::Nggh_MagicConcept.Strings.perk_nggh_basilisk_preening <- {
	Log = "{1} preens, recovering {2} Hitpoints and {3} Armor",
};

::Nggh_MagicConcept.Strings.nggh_mod_basilisk_stomp_skill <- {
	Name = "Stomp",
	Description = "Bring a heavy clawed foot down on the target, knocking them back and stepping into the space they leave behind.",
	KilledString = "Stomped to death",
	Tooltip1 = "Knocks the target back by one tile on a hit during your own turn and moves you into the emptied tile",
	Tooltip2 = "Can [color={1}]not[/color] hit the head",
	Log = "{1} stomps {2} back",
};

::Nggh_MagicConcept.Strings.perk_nggh_basilisk_aim_head <- {
	Text1 = "%s (x%i)",
	Text2 = "This character is aiming at the weakest spot of their opponent and gains an additional [color=%positive%]+{1}%[/color] damage on hit to head.",
};

// scripts\skills\perks\perk_nggh_bdsm_mask_on.nut
::Nggh_MagicConcept.Strings.perk_nggh_bdsm_mask_on <- {
	Text = "Mask on! Whip ready! Honey, we're going to have some fun soon.",
	Tooltip1 = "[color=%positive%]+{1}%[/color] Resolve",
	Tooltip2 = "[color=%skill%]Whip[/color] and [color=%skill%]Disarm[/color] skills build up [color=%positive%]{1}[/color] less Fatigue",
	Tooltip3 = "[color=%negative%]-{1}%[/color] Resolve",
	Tooltip4 = "[color=%skill%]Whip[/color] and [color=%skill%]Disarm[/color] skills build up [color=%negative%]{1}[/color] more Fatigue",
};

// scripts\skills\perks\perk_nggh_charm_nudist.nut
::Nggh_MagicConcept.Strings.perk_nggh_charm_nudist <- {
	Text = "True slut!!! I mean a true beauty can easily catch other\'s heart with her sexy body. Gain nimble if you have no clothes or helm. Stacks with nimble.",
	Tooltip1 = "Only receives [color=%positive%]{1}%[/color] of any Hitpoint damage from attacks",
	Tooltip2 = "[color=%positive%]+5%[/color] chance to charm a target",
	Tooltip3 = "[color=%negative%]This character isn\'t nude[/color]",
};

// scripts\skills\perks\perk_nggh_ghost_soul_eater.nut
::Nggh_MagicConcept.Strings.perk_nggh_ghost_soul_eater <- {
	Log = "{1} feasts on the soul of {2}",
};

// scripts\skills\perks\perk_nggh_hex_misfortune.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_misfortune <- {
	Tooltip1 = "[color=%negative%]-12%[/color] of total Hit Chance",
	Tooltip2 = "[color=%negative%]-10%[/color] of total Dodge Chance",
};

// scripts\skills\perks\perk_nggh_hex_suffering.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_suffering <- {
	Tooltip1 = "Your hexed victims suffer certain negative status effects in your place",
	Tooltip2 = "Suffers certain negative status effects in place of the hexer",
};

// scripts\skills\perks\perk_nggh_hex_vulnerability.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_vulnerability <- {
	Tooltip1 = "[color=%negative%]+15%[/color] Damage Taken",
	Tooltip2 = "[color=%negative%]-25%[/color] Initiative",
};

// scripts\skills\perks\perk_nggh_hex_weakening.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_weakening <- {
	Tooltip1 = "[color=%negative%]-40%[/color] Damage Dealt",
	Tooltip2 = "[color=%negative%]-33%[/color] Max Fatigue",
	Tooltip3 = "[color=%negative%]-5[/color] Fatigue Recovery per turn",
};

// scripts\skills\perks\perk_nggh_misc_fair_game.nut
::Nggh_MagicConcept.Strings.perk_nggh_misc_fair_game <- {
	Log1 = "It\'s a devastating hit (Chance: {1}, Rolled: {2})",
	Log2 = "It\'s a pathetic hit (Chance: {1}, Rolled: {2})",
};

// scripts\skills\perks\perk_nggh_serpent_venom.nut
::Nggh_MagicConcept.Strings.perk_nggh_serpent_venom <- {
	Log = "{1} is poisoned",
};

// scripts\skills\perks\perk_nggh_simp_bodyguard.nut
::Nggh_MagicConcept.Strings.perk_nggh_simp_bodyguard <- {
	Text = "At your service, My Queen!",
	Tooltip1 = "[color={1}]+{2}%[/color] Melee Skill",
	Tooltip2 = "[color={1}]+{2}%[/color] Ranged Skill",
	Tooltip3 = "[color={1}]+{2}%[/color] Melee Defense",
	Tooltip4 = "[color={1}]+{2}%[/color] Ranged Defense",
	Tooltip5 = "[color={1}]+{2}%[/color] Resolve",
};

// scripts\skills\perks\perk_nggh_wolf_rabies.nut
::Nggh_MagicConcept.Strings.perk_nggh_wolf_rabies <- {
	Text = "Frenzied {1}",
};

// scripts\skills\racial\nggh_mod_fake_champion_racial.nut
::Nggh_MagicConcept.Strings.nggh_mod_fake_champion_racial <- {
	Name = "Champion",
};

// scripts\skills\rune_sigils\nggh_mod_RSA_repulsion.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSA_repulsion <- {
	Description = "Rune Sigil: Repulsion",
	Log1 = "{1} resists being knocked back",
	Log2 = "{1} has been knocked back",
};

// scripts\skills\rune_sigils\nggh_mod_RSA_thorns.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSA_thorns <- {
	Description = "Rune Sigil: Thorns",
	Log = "{1}\'s [b]rune sigil of Thorns[/b] returns its favor back to {2}",
};

// scripts\skills\rune_sigils\nggh_mod_RSH_night_vision.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSH_night_vision <- {
	Description = "Rune Sigil: Night Vision",
};

// scripts\skills\rune_sigils\nggh_mod_RSH_shielding.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSH_shielding <- {
	Description = "An invisible magical barrier that can protect you from most physical attacks.",
	Tooltip = "The barrier needs [color=%positive%]{1}[/color] turn(s) to start repairing itself",
	Log1 = "{1} absorbs [b]{2}[/b] damage",
	Log2 = "{1} is broken",
	Log3 = "{1} restores {2} hitpoints",
};

// scripts\skills\rune_sigils\nggh_mod_RSS_brimstone.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSS_brimstone <- {
	Description = "Rune Sigil: Brimstone",
};

// scripts\skills\rune_sigils\nggh_mod_RSW_corrosion.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSW_corrosion <- {
	Description = "Rune Sigil: Corrosion",
};

// scripts\skills\rune_sigils\nggh_mod_RSW_lucky.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSW_lucky <- {
	Description = "Rune Sigil: Fortune",
	Log1 = "Hope you get lucky next time  (Chance: {1}, Rolled: {2})",
	Log2 = "[color={1}]Wow!!![/color] you get [color=#0b0084]{2}[/color] as a drop from {3}\'s Fortune rune",
};

// scripts\skills\rune_sigils\nggh_mod_RSW_unstable.nut
::Nggh_MagicConcept.Strings.nggh_mod_RSW_unstable <- {
	Description = "Rune Sigil: Unstable",
	Log1 = "It\'s a devastating strike thanks to the rune on your weapon",
	Log2 = "It\'s a pathetic strike all due to the rune on your weapon",
};

// scripts\skills\special\nggh_mod_champion_loot.nut
::Nggh_MagicConcept.Strings.nggh_mod_champion_loot <- {
	Name = "{1}\'s Scale",
};

// scripts\skills\special\nggh_mod_cosmetic.nut
::Nggh_MagicConcept.Strings.nggh_mod_cosmetic <- {
	Name = "Cosmetic",
	Description = "This hat is gonna look good on my head. Look! How pretty I am!",
	Tooltip1 = "[color=%negative%]Does not gain any armor from helmets or armor pieces[/color]",
	Tooltip2 = "[color=%positive%]Does not suffer any Fatigue or Vision penalty from helmets or armor pieces[/color]",
	Tooltip3 = "[color=%positive%]Still gains any special or rune effects from helmets and armor pieces[/color]",
};

// scripts\skills\special\nggh_mod_day_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_day_effect <- {
	Name = "Daytime",
	Description = "You are a creature of the dark. Bathing in sunlight won't do you any good.",
	Tooltip1 = "[color=%negative%]-{1}%[/color] Resolve",
	Tooltip2 = "[color=%negative%]-{1}%[/color] Melee Skill",
	Tooltip3 = "[color=%negative%]-{1}%[/color] Melee Defense",
	Tooltip4 = "[color=%negative%]-{1}%[/color] Ranged Skill",
	Tooltip5 = "[color=%negative%]-{1}%[/color] Ranged Defense",
};

// scripts\skills\special\nggh_mod_goblin_armor_penalty.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_armor_penalty <- {
	Name = "Weighed Down",
	Text = "Ahhh! This is too heavy! This character has a hard time moving in such a heavy set of armor.",
	Tooltip1 = "Fatigue reduces Initiative [color=%negative%]{1}%[/color] more",
	Tooltip2 = "Builds up [color=%negative%]{1}%[/color] more Fatigue for each tile travelled",
	Tooltip3 = "Costs [color=%negative%]{1}[/color] more AP for each tile travelled",
	Tooltip4 = "Cannot be targeted by [color=%skill%]Rotation[/color]",
	Tooltip5 = "All skills cost [color=%negative%]1[/color] more AP",
};

// scripts\skills\special\nggh_mod_goblin_rider.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_rider <- {
	Name = "Mounting",
	Description = "Grants great mobility and tactical advantages, but makes most ranged weapons harder to use while mounted. Gain a bite attack that can be used for free once per turn.",
	Text = "You're riding on [color=#1e468f]{1}[/color]! There are advantages to it, mobility for example. But in the end, there is another life for you to worry about.",
};

// scripts\skills\special\nggh_mod_magic_shield.nut
::Nggh_MagicConcept.Strings.nggh_mod_magic_shield <- {
	Name = "Magic Barrier",
	Description = "An invisible magical barrier that can protect you from most physical attacks.",
	Tooltip = "The barrier needs [color=%positive%]{1}[/color] turn(s) to start repairing itself",
	Log1 = "{1} absorbs {2} damage",
	Log2 = "{1} is broken",
	Log3 = "{1} restores {2} hitpoints",
};

// scripts\skills\special\nggh_mod_mounted_charge_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_mounted_charge_effect <- {
	Name = "Mounted Charge",
	Text = "This character is building up speed for a devastating mounted charge. Bad or uneven terrain, waiting or ending the turn resets this effect.",
	Tooltip1 = "[color=%positive%]+{1}[/color] Melee Skill",
	Tooltip2 = "[color=%positive%]+{1}%[/color] Melee Damage",
	Tooltip3 = "[color=%positive%]+{1}%[/color] melee damage that ignores armor",
	Tooltip4 = "All active skills cost [color=%positive%]1[/color] less AP",
	Tooltip5 = "All active skills build up [color=%positive%]25%[/color] less Fatigue",
	Log1 = "{1} is staggered for one turn",
	Log2 = "{1} is dazed for one turn",
};
