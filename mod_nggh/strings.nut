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
::Const.Strings.PerkDescription.NggHCharmEnemySpider <- "\'The creepy crawlies in the depth of the forest, they would be suited to be your servants and soldiers.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Webknecht and Webknecht Cluster."
		+ "\n• Satisfies one of two conditions to permanently charm Redback Spider."
		+ "\n• Grants [color=" + ::Const.UI.Color.PositiveValue + "]Immunity[/color] to be rooted by nets, webs or grasping vines.";

::Const.Strings.PerkDescription.NggHCharmEnemyDirewolf <- "\'Who wouldn\'t want to own a 5 feet tall pet dog. Nothing could be better than seeing them mauling fools who dare to make an enemy of you.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]\n• Allows you to permanently charm Direwolf, Hyena, Bear."
		+ "\n• Satisfies one of two conditions to permanently charm White Direwolf."
		+ "\n• Initiative is increased by [color=" + ::Const.UI.Color.PositiveValue + "]8%[/color] and builds up [color=" + ::Const.UI.Color.PositiveValue + "]2[/color] less Fatigue for each tile travelled.";

::Const.Strings.PerkDescription.NggHCharmEnemyAlp <- "\'Dream eater or nightmare caller, such creatures should be servants for a beauty likes you.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Alp."
		+ "\n• Satisfies one of two conditions to permanently charm Demon Alp."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+15[/color] Resolve at morale checks against fear, panic or mind control effects."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Sleep[/color] skill gains [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] chance to put a target to sleep.";

::Const.Strings.PerkDescription.NggHCharmEnemyGhoul <- "\'Hungry monkeys or big fricking starving gorillas are probably nice exotic pets.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Nachzehrer."
		+ "\n• Satisfies one of two conditions to permanently charm Skin Ghoul."
		+ "\n• Hitpoints are increased by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color]."
		+ "\n• Initiative is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color].";

::Const.Strings.PerkDescription.NggHCharmEnemyUnhold <- "\'Giants that can even dwarf the tallest orc. You would want mighty creatures as them to be your bodyguards.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Unhold, Frost Unhold, Swamp Unhold, Armored Unhold."
		+ "\n• Satisfies one of two conditions to permanently charm Rock Unhold."
		+ "\n• Max Fatigue is increased by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color]."
		+ "\n• Hitpoints are increased by [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color].";

::Const.Strings.PerkDescription.NggHCharmEnemySchrat <- "\'Sentient ancient trees that are seen as guardian of the forest. Having them as your guardians should be more appropriate!\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Schrat."
		+ "\n• Satisfies one of two conditions to permanently charm Heartwood Schrat."
		+ "\n• Melee Defense and Ranged Defense are increased by [color=" + ::Const.UI.Color.PositiveValue + "]5[/color] points."
		+ "\n• Damage taken is reduced by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color]. Does not affect damage from mental attacks or status effects.";

::Const.Strings.PerkDescription.NggHCharmEnemyLindwurm <- "\'Some say they are giant serpents, some call them as dragons. All to describe certain fearsome beasts that have acidic blood and a towering body. Imagine of having one under your command.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Lindwurm."
		+ "\n• Satisfies one of two conditions to permanently charm Stollwurm."
		+ "\n• Reduces the Resolve of any opponent engaged in melee by the amount equals to [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color] of your current Resolve.";

::Const.Strings.PerkDescription.NggHCharmEnemyBasilisk <- "\'Feathered, scaled and ill-tempered, basilisks strike at the head with a beak that cracks helmets. A flock that heeds your call is a fearsome thing.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Basilisk Drone."
		+ "\n• Satisfies one of two conditions to permanently charm Basilisk Sentry."
		+ "\n• Increases the chance to hit the head by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color].";

::Const.Strings.PerkDescription.NggHCharmEnemyOrk <- "\'Warriors with physical strength that no human can match. Such brute strength should be used to fight for your causes.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]" 
		+ "\n• Allows you to permanently charm Orc Berserker, Orc Warrior, Orc Elite." 
		+ "\n• Satisfies one of two conditions to permanently charm Orc Warlord and Orc Behemoth." 
		+ "\n• Your Initiative is reduced only by [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] of your accumulated Fatigue, instead of all of it.";

::Const.Strings.PerkDescription.NggHCharmEnemyGoblin <- "\'Goblins might be small and weak but they have tons of trick up their sleeves. Such cunning creatures are good for certain jobs.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to permanently charm Goblin Overseer and Goblin Shaman."
		+ "\n• Grants [color=" + ::Const.UI.Color.PositiveValue + "]Immunity[/color] to being overwhelmed."
		+ "\n• Ranged Defense is increased by [color=" + ::Const.UI.Color.PositiveValue + "]10[/color] points.";
// hexe charm base
::Const.Strings.PerkDescription.NggHCharmBasic <- "\'Learn the basic of how to steal other\'s heart. First lesson, with a good pair of ripe and juicy pears, men will fall for your charm.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Charm[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Captive Charm[/color] skills gain an additional [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color] chance to charm."
		+ "\n• Grants [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] barter skill, increasing sell prices, reducing buy prices and increasing pay for delivery contracts.";

::Const.Strings.PerkDescription.NggHCharmWords <- "\'Enchanted words that can wake up any sleeping snake down below.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.PositiveValue + "]Expands[/color] your charm capability to affect stronger humans, such as Knight, Sergent, Officer, Nomad Leader, Bandit Leader, Barbarian Chosen, etc."
		+ "\n• Resolve is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color]."
		+ "\n• Max Fatigue is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color].";

::Const.Strings.PerkDescription.NggHCharmAppearance <- "\'A gorgeous appearance that no men can resist. How can such beauty exist?\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to charm Swordmaster, Blade Dancer, Master Archer, Desert Stalker, Hedge Knight, Nomad Executioner, Barbarian King and Bandit Warlord."
		+ "\n• Increases the duration of [color=" + ::Const.UI.Color.NegativeValue + "]Charmed[/color] effect by [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] turn. The bonus duration can not be reduced by [color=" + ::Const.UI.Color.NegativeValue + "]Resilient[/color] perk.";

::Const.Strings.PerkDescription.NggHCharmSpec <- "\'Master the art of capturing other\'s heart. Don\'t you want a dommy mommy? C\'mere! Let mommy comfort you!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Charm[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Captive Charm[/color] skills gain an additional [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color] to charm."
		+ "\n• Allows you to permanently charm Champion enemies.\n• Satisfies the last condition to permanently charm Orc Warlord, Orc Behemoth and Legendary beasts.";

::Const.Strings.PerkDescription.NggHCharmNudist <- "\'Real slut doesn\'t need cloth.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nGains the below effects while not wearing both armour and a helmet:\n"
		+ "\n• Gains another stack of nimble."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Charm[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Captive Charm[/color] skills gain an additional [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color] to charm.";
// hexe hex
::Const.Strings.PerkDescription.NggHHexHexer <- "\'You have no idea how much power a hexer has over their curses.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nWhen attacking a target affected by [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color] effect, apply the effects below:\n"
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]33%[/color]."
		+ "\n• Hit chance is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color].";

::Const.Strings.PerkDescription.NggHHexMastery <- "\'Master the art of hexing, your ability to curse someone has never been this good before.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Reduces the AP cost by [color=" + ::Const.UI.Color.PositiveValue + "]1[/color], if you have [color=" + ::Const.UI.Color.NegativeValue + "]Protected by a Hex[/color] effect."
		+ "\n• Experience Gain is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color].";

::Const.Strings.PerkDescription.NggHHexSharePain <- "\'No one should be in pain alone!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Inflicts an additional [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color] effect to another random enemy within your vision."
		+ "\n• Once per round, damage from all sources (except from [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color] effect) inflicted on one of your hexed target will also be inflicted on the other hexed targets, yourself is excluded.";

::Const.Strings.PerkDescription.NggHHexSuffering <- "\'A curse that brings a greater suffer! Let them take on your burden.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color] active skill is upgraded into [color=" + ::Const.UI.Color.NegativeValue + "]Hex of Suffering[/color]."
		+ "\n• Hitpoints are increased by [color=" + ::Const.UI.Color.PositiveValue + "]18%[/color]."
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Hex of Suffering effects:[/u][/color]"
		+ "\n• Transfers certain types of negative status effect ([color=" + ::Const.UI.Color.NegativeValue + "]Bleeding[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Poisoned[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Dazed[/color], etc) to a hexed victim"
	+ "\n\n[color=" + ::Const.UI.Color.NegativeValue + "]You can learn one perk in this perk group and only one, no more[/color]";

::Const.Strings.PerkDescription.NggHHexWeakening <- "\'A curse that can cause one to be weak and old.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color] active skill is upgraded into [color=" + ::Const.UI.Color.NegativeValue + "]Hex of Weakening[/color]."
		+ "\n• Fatigue Recovery per turn is increased by [color=" + ::Const.UI.Color.PositiveValue + "]14%[/color]."
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Hex of Weakening effects:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]-40%[/color] Attack Damage"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]-33%[/color] Max Fatigue"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]-5[/color] Fatigue Recovery per turn"
	+ "\n\n[color=" + ::Const.UI.Color.NegativeValue + "]You can learn one perk in this perk group and only one, no more[/color]";

::Const.Strings.PerkDescription.NggHHexVulnerability <- "\'A curse that causes new wounds to become more severe than usual.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color] active skill is upgraded into [color=" + ::Const.UI.Color.NegativeValue + "]Hex of Vulnerability[/color]."
		+ "\n• Damage Taken to Hitpoints is reduced by [color=" + ::Const.UI.Color.PositiveValue + "]5[/color] points."
		+ "\n• Damage Taken to Armor is reduced by [color=" + ::Const.UI.Color.PositiveValue + "]15[/color] points."
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Hex of Vulnerability effects:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]+15%[/color] Damage Taken"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]-25%[/color] Initiative"
	+ "\n\n[color=" + ::Const.UI.Color.NegativeValue + "]You can learn one perk in this perk group and only one, no more[/color]";

::Const.Strings.PerkDescription.NggHHexMisfortune <- "\'A curse that brings bad luck.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Hex[/color] active skill is upgraded into [color=" + ::Const.UI.Color.NegativeValue + "]Hex of Misfortune[/color]."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] chance to have any attacker require two successful attack rolls in order to hit."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] chance to have any negative morale check require two successful rolls in order to affect you."
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Hex of Misfortune effects:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]-12%[/color] of total Hit Chance"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]-10%[/color] of total Dodge Chance"
	+ "\n\n[color=" + ::Const.UI.Color.NegativeValue + "]You can learn one perk in this perk group and only one, no more[/color]";
// hexe bdsm
::Const.Strings.PerkDescription.NggH_BDSM_WhipLash <- "\'It\'s so fast, you can hear the cracking sound from a far. How can anyone dodge this?\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]" 
	+ "\nGains the below effects while equipped with a whip:\n" 
		+ "\n• Gains Melee Skill equal to [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] of your current Initiative."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Whip[/color] active skill gains [color=" + ::Const.UI.Color.PositiveValue + "]+15%[/color] Attack Damage and [color=" + ::Const.UI.Color.PositiveValue + "]+6%[/color] Armor Penetration for each tile between you and the target.";

::Const.Strings.PerkDescription.NggH_BDSM_WhipMastery <- "\'Master whips to hit where it hurts the most.\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]" 
		+ "\n• This perk is also treated as [color=" + ::Const.UI.Color.NegativeValue + "]Cleaver Mastery[/color]." 
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Whip[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Flaggelate[/color] active skills gain [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] Attack Damage for each stack of [color=" + ::Const.UI.Color.NegativeValue + "]Bleeding[/color] effect on the target." 
		+ "\n• Whip weapon skills have their AP cost reduced by [color=" + ::Const.UI.Color.NegativeValue + "]1[/color].";

::Const.Strings.PerkDescription.NggH_BDSM_MaskOn <- "\'Dear! Is it kinky to put on a mask?\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nGains the below effects while equipped with a headgear that gives atleast [color=" + ::Const.UI.Color.NegativeValue + "]-1[/color] to Vision:\n" 
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+3%[/color] Resolve for each perk in this perk group that you have learnt (this perk is included)." 
		+ "\n• Reduces the fatigue cost of your whip weapon skills equal to number of perks in this perk group that you have learnt (this perk is included).";

::Const.Strings.PerkDescription.NggH_BDSM_Bondage <- "\'Trust me, dear! We\'ll have a fun time.\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nApplies the below effects when using a valid skill to target an enemy trapped in net, vines or web:\n" 
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Charm[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Captive Charm[/color] skills gain [color=" + ::Const.UI.Color.PositiveValue + "]+7%[/color] chance to charm." 
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Whip[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Flaggelate[/color] active skills gain [color=" + ::Const.UI.Color.PositiveValue + "]+25%[/color] Attack Damage and [color=" + ::Const.UI.Color.PositiveValue + "]+25%[/color] Armor Penetration." 
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Disarm[/color] active skill gains [color=" + ::Const.UI.Color.PositiveValue + "]+12%[/color] chance to hit.";

::Const.Strings.PerkDescription.NggH_BDSM_WhipPunish <- "\'Do as mommy said or you will be whipped.\'" 
	+"\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]" 
		+ "\n• Gains [color=" + ::Const.UI.Color.NegativeValue + "]Crack the Whip[/color] active skill while equipped with a whip." 
		+ "\n• Costs 4 AP and builds 15 Fatigue.\n• Has a range of [color=" + ::Const.UI.Color.PositiveValue + "]3[/color] tiles." 
		+ "\n• Inflicts [color=" + ::Const.UI.Color.DamageValue + "]2[/color] - [color=" + ::Const.UI.Color.DamageValue + "]5[/color] damage that ignores armor to the target." 
		+ "\n• Gives the targeted simp the [color=" + ::Const.UI.Color.NegativeValue + "]Whipped[/color] status effect, increasing many of their stats for 2 rounds." 
		+ "\n• Resets the morale of the targeted simp to \'Steady\' if currently below.";

::Const.Strings.PerkDescription.NggH_BDSM_WhipLove <- "\'It\'s not abuse if they love it.\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color] " 
		+ "\n• Every time your [color=" + ::Const.UI.Color.NegativeValue + "]Whip[/color] or [color=" + ::Const.UI.Color.NegativeValue + "]Flaggelate[/color] active skills successfully land a hit, put a \"whipped\" counter on that target." 
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Charm[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Captive Charm[/color] skills gain [color=" + ::Const.UI.Color.PositiveValue + "]+4%[/color] chance to charm for each \"whipped\" counter on that target [b](max: 20%)[/b]."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Whip[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Flaggelate[/color] active skills gain additional Attack Damage equal to [color=" + ::Const.UI.Color.PositiveValue + "]12%[/color] of current Resolve [b](max: 30)[/b].";

::Const.Strings.PerkDescription.NggH_BDSM_DommyMommy <- "\'Have I told you to stop? Don\'t stop till i say so. Now clean my feet properly with your mouth.\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color] " 
		+ "\n• Gains [color=" + ::Const.UI.Color.NegativeValue + "]Fearsome[/color] perk for free." 
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Crack the Whip[/color] skill also improves your morale." 
		+ "\n• The bonuses of [color=" + ::Const.UI.Color.NegativeValue + "]Whipped[/color] effect from [color=" + ::Const.UI.Color.NegativeValue + "]Crack A Whip[/color] skill are increased by [color=" + ::Const.UI.Color.PositiveValue + "]3[/color] points.";
// luft
::Const.Strings.PerkDescription.NggHLuftPattingSpec <- "\'Master the art of petting head. No head can be left without being petted.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Petting[/color] skill builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Petting[/color] skill deals [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] more damage."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Petting[/color] skill has a [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] chance to distract the target.";

::Const.Strings.PerkDescription.NggHLuftUnholyFruits <- "\'Luft has learnt how to use his two unholy fruits for certain purposes.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Charm[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Captive Charm[/color] skills gain an additional [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color] to charm."
		+ "\n• Grants [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] barter skill, increasing sell prices, reducing buy prices and increasing pay for delivery contracts.";

::Const.Strings.PerkDescription.NggHLuftInnocentLook <- "\'Using his innocent and smol nacho appearance to make more humans think he\'s cute so he can pet them when they have lower their guard.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n•[color=" + ::Const.UI.Color.PositiveValue + "]Expands[/color] your charm capability to affect stronger humans, such as Knight, Sergent, Officer, Nomad Leader, Bandit Leader, Barbarian Chosen, etc."
		+ "\n• Resolve is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color]."
		+ "\n• Max Fatigue is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color].";

::Const.Strings.PerkDescription.NggHLuftGhoulBeauty <- "\'A Charming ghoulish body that can make any perverted human falls in love with Luft. They like me! They love me! They let me pet them!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Allows you to charm Swordmaster, Blade Dancer, Master Archer, Desert Stalker, Hedge Knight, Nomad Executioner, Barbarian King and Bandit Warlord."
		+ "\n• Increases the duration of [color=" + ::Const.UI.Color.NegativeValue + "]Charmed[/color] effect by [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] turn. The bonus duration can not be reduced by [color=" + ::Const.UI.Color.NegativeValue + "]Resilient[/color] perk.";
// egg
::Const.Strings.PerkDescription.NggHEggBreedingMachine <- "\'Master what you are good at. Producing eggs, not to eat thou!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Hatch Egg[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Hatch All Eggs[/color] skills build up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• At the start of each turn, Has a [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color] chabce to gain a free egg.";

::Const.Strings.PerkDescription.NggHEggInherit <- "\'Like father like son.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Hatched spiderlings inherits most of your perks.";

::Const.Strings.PerkDescription.NggHEggNaturalSelection <- "\'Let nature do their work.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Hatched spiderlings have higher raw stats than those hatched before them.";

::Const.Strings.PerkDescription.NggHEggAttachSpider <- "\'It is sad when you do not have legs. Wishing for a pairs of leg would be asking too much. Well!!! At least you can ask your spider friends for a ride.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Gains the ability to mount on Spiders or certain creatures such as Wardogs, Warhounds, Wolves.";
// spider
::Const.Strings.PerkDescription.NggH_Spider_Bite <- "\'Strong spider bite that is capable of puncturing the toughest and sturdiest armor.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Webknecht Bite[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Redback Webknecht Bite[/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Gains [color=" + ::Const.UI.Color.DamageValue + "]1[/color]-[color=" + ::Const.UI.Color.DamageValue + "]5[/color] Attack Damage."
		+ "\n• Gains an additional [color=" + ::Const.UI.Color.PositiveValue + "]+15%[/color] of any damage ignores armor."
		+ "\n• Has [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] chance to become a puncturing attack that completely ignores armor.";

::Const.Strings.PerkDescription.NggH_Spider_Venom <- "\'An even more deadly venom, your poor victim would surely die faster.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Poisoned[/color] effect inflicted by your bite lasts for 1 more turn."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Redback Poisoned[/color] effect inflicted by your bite has its damage over time per turn increased by [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] [b](min: 1)[/b]."
		+ "\n• Each stack of [color=" + ::Const.UI.Color.NegativeValue + "]Poisoned[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Redback Poisoned[/color] effects increases the affected target\'s fatigue usage by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color]."
		+ "\n• Increases the Attack Damage of [color=" + ::Const.UI.Color.NegativeValue + "]Webknecht Bite[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Redback Webknecht Bite[/color] skills by [color=" + ::Const.UI.Color.PositiveValue + "]2%[/color] for each stack of [color=" + ::Const.UI.Color.NegativeValue + "]Poisoned[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Redback Poisoned[/color] effects on affected target."
		+ "\n• Against the undead, deals [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color] more damage."; //, but if they are trapped in net, vines or web then the bonus is increased to [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] instead.";

::Const.Strings.PerkDescription.NggH_Spider_Web <- "\'Master the ability to weave and create web so you can make the strongest web with little effort.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Weave Web[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• The less accumulated Fatigue you have the harder for the enemy to break free from your web."
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Reduces the cooldown to [color=" + ::Const.UI.Color.NegativeValue + "]1[/color] turn.";

::Const.Strings.PerkDescription.NggH_Spider_ToughCarapace <- "\'Better than any plate armor.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Takes [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] less damage to armor."
		+ "\n• Reduces damage ignoring armor by [color=" + ::Const.UI.Color.PositiveValue + "]33%[/color]";
// serpent
::Const.Strings.PerkDescription.NggHSerpentBite <- "\'Lightning-fast attack that can deliver more powerful bite.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Serpent Bite[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Only costs [color=" + ::Const.UI.Color.PositiveValue + "]4[/color] AP."
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.DamageValue + "]8[/color]-[color=" + ::Const.UI.Color.DamageValue + "]15[/color] points."
		+ "\n• Effectiveness vs. Armor is increased by [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color].";

::Const.Strings.PerkDescription.NggHSerpentDrag <- "\'With strong muscles, any prey can easily be disable in this unbreakable constriction.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Serpent Drag[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Increases maximum range by [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] tile."
		+ "\n• Now also deals up to [color=" + ::Const.UI.Color.DamageValue + "]15[/color] armor piercing damage.";

::Const.Strings.PerkDescription.NggHSerpentVenom <- "\'Evolve to gain a venom gland to poison your prey. Deadly but doesn\'t persist long.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Serpent Bite[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Inflicts an additional [color=" + ::Const.UI.Color.DamageValue + "]20[/color] poison damage per turn."
		+ "\n• The [color=" + ::Const.UI.Color.NegativeValue + "]Poisoned[/color] effect inflicted by this perk only lasts for 1 turn.";

::Const.Strings.PerkDescription.NggHSerpentGiant <- "\'What could be more terrifying than a big snake? A gigantic snake!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Serpent Drag[/color] skill has a chance to [color=" + ::Const.UI.Color.PositiveValue + "]Disarm[/color] its dragged target based on current Melee skill."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Serpent Drag[/color] skill allows you to drag allies with immunity to Knock back and Grab."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Serpent Bite[/color] skill has its attack range increased by [color=" + ::Const.UI.Color.PositiveValue + "]1[/color].";
// hyena
::Const.Strings.PerkDescription.NggHHyenaBite <- "\'Razor sharp fangs that are capable of creating gruesome bleeding wounds.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Hyena Bite[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.DamageValue + "]30[/color] points."
		+ "\n• Effectiveness vs. Armor is increased by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color]."
		+ "\n• Bleeding damage inflicted by bites is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5[/color] points.";
// wolf
::Const.Strings.PerkDescription.NggHWolfBite <- "\'Powerful jaw muscles and tough fangs to crush armor and tear flesh apart.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Direwolf Bite[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.DamageValue + "]10[/color] points."
		+ "\n• Effectiveness vs. Armor is increased by [color=" + ::Const.UI.Color.PositiveValue + "]35%[/color].";

::Const.Strings.PerkDescription.NggHWolfThickHide <- "\'Thick and tough fur that can stop attacks from causing severe injury.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Takes [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color] less damage to armor."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]75[/color] points of natural armor to both head and body armor rating.";

::Const.Strings.PerkDescription.NggHWolfEnrage <- "\'Fast and furious attacks that leave your overwhelmed victim no way to escape or fight back.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nGains effect below for each stack of [color=" + ::Const.UI.Color.NegativeValue + "]Overwhelmed[/color] effect on your target:\n"
		+ "\n• Hit chance is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color]."
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color]."
		+ "\n• Gains an additional [color=" + ::Const.UI.Color.PositiveValue + "]+2%[/color] of any damage ignores armor.";

::Const.Strings.PerkDescription.NggHWolfRabies <- "\'Your puppy has rabies. That is not good, right? Do not pet it!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color]."
		+ "\n• Melee Skill is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5[/color] points."
		+ "\n• Hitpoints are increased by [color=" + ::Const.UI.Color.PositiveValue + "]20[/color] points."
		+ "\n• Resolve is increased by [color=" + ::Const.UI.Color.PositiveValue + "]20[/color] points.";
// alp
::Const.Strings.PerkDescription.NggHAlpNightmareSpec <- "\'Feed on the nightmare and terror of your victim to restore your own vitality.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Nightmare[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Gains additional damage equal to [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color] of current Resolve."
		+ "\n• Restores your Hitpoints up to [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] of the damage dealt.";

::Const.Strings.PerkDescription.NggHAlpSleepSpec <- "\'Master your ability to put your prey in to sleep easier.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Sleep[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Increases the chance to put a target to sleep by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color] of current Resolve."
		+ "\n• Reduces the AP cost by [color=" + ::Const.UI.Color.PositiveValue + "]1[/color].";

::Const.Strings.PerkDescription.NggHAlpAfterWake <- "\'Preys waken up by nightmare are easy to break.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Nightmare[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Ignores up to [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color] of target Resolve."
		+ "\n• Has a [color=" + ::Const.UI.Color.PositiveValue + "]33%[/color] chance to not wake up the target."
		+ "\n• When [color=" + ::Const.UI.Color.NegativeValue + "]Sleeping[/color] effect wears off by your attacks, roll a negative morale check on that sleeping target.";

::Const.Strings.PerkDescription.NggHAlpAfterimage <- "\'Become more annoying than ever.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nAfter teleporting by any mean, applies the below effect:\n"
		+ "\n• Grants [color=" + ::Const.UI.Color.NegativeValue + "]Afterimage[/color] effect that gives [color=" + ::Const.UI.Color.PositiveValue + "]+15[/color] Melee Defense and Ranged Defense and lasts till the start of your next turn."
		+ "\n• Additional stacks of [color=" + ::Const.UI.Color.NegativeValue + "]Afterimage[/color] effect, each only gives [color=" + ::Const.UI.Color.PositiveValue + "]+5[/color] Melee Defense and Ranged Defense."; 

::Const.Strings.PerkDescription.NggHAlpLivingNightmare <- "\'What would be more terrifying than a nightmare? A nightmare outside of a dream.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Nightmare[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Has a chance to spawn a living Nightmare upon landing a killing blow to an enemy."
		+ "\n• The chance is based on how many times you used [color=" + ::Const.UI.Color.NegativeValue + "]Nightmare[/color] skill on that same target.";

::Const.Strings.PerkDescription.NggHAlpMindBreak <- "\'Definitely not some dirty shit from hentai.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 4 AP and builds up 8 Fatigue."
		+ "\n• Deals [color=" + ::Const.UI.Color.DamageValue + "]5[/color] - [color=" + ::Const.UI.Color.DamageValue + "]10[/color] armor ignoring damage."
		+ "\n• Inflicts [color=" + ::Const.UI.Color.NegativeValue + "]Mind Broken[/color] effect which lowers affected target\'s Resolve by [color=" + ::Const.UI.Color.PositiveValue + "]5[/color] points."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Mind Broken[/color] effect lasts up to 3 turns and can also be stacked.";
// demon alp
::Const.Strings.PerkDescription.NggHAlpControlFlame <- "\'Better control over your fire, better safety for you. Be careful when having more than 2 demon alps, their fire can override each other.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Realm of Burning Nightmares[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• The flame will not hurt the caster.";

::Const.Strings.PerkDescription.NggHAlpFieceFlame <- "\'Raging flames that can burn down anything. Hell is here!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Realm of Burning Nightmares[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Increases the fire damage by [color=" + ::Const.UI.Color.DamageValue + "]5[/color]-[color=" + ::Const.UI.Color.DamageValue + "]20[/color] points."
		+ "\n• Fire damage may cause horrible burned wounds."
		+ "\n• Duration of flame is [color=" + ::Const.UI.Color.NegativeValue + "]halved[/color].";

::Const.Strings.PerkDescription.NggHAlpHellishFlame <- "\'You might like Hell\'s Kitchen but i doubt you would like Hell Fire.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Realm of Burning Nightmares[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Applies fire damage as soon as the skill is used."
		+ "\n• Increases the fire damage by [color=" + ::Const.UI.Color.DamageValue + "]5[/color]-[color=" + ::Const.UI.Color.DamageValue + "]12[/color] points.";

::Const.Strings.PerkDescription.NggHAlpShadowCopy <- "\'Two is better than one.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 7 AP and builds up 45 Fatigue."
		+ "\n• Allows you to engulf a huge area ([color=" + ::Const.UI.Color.PositiveValue + "]7[/color] tiles) with darkness that lasts for [color=" + ::Const.UI.Color.PositiveValue + "]3[/color] rounds."
		+ "\n• Spawns a Nightmare monster within darkness tiles if you do not control one already."
		+ "\n• Darkness tiles will keep respawning your Nightmare monster at the start of your turn after it was killed.";
// nacho
::Const.Strings.PerkDescription.NggHNacho <- "Master your ghoulish abilities.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Max Fatigue is increased by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color]."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Frenzy[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Ghoul Claws[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Skin Ghoul Claws[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Gruesome Feast[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Swallow Whole[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Throw Up[/color] skills build up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue.";

::Const.Strings.PerkDescription.NggHNachoEat <- "\'Eat and be strong! Ooga booga!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nApplies the effects below for each time [color=" + ::Const.UI.Color.NegativeValue + "]Gruesome Feast[/color] skill is used:\n"
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color]."
		+ "\n• Fatigue Recovery per turn is increased by [color=" + ::Const.UI.Color.PositiveValue + "]5[/color] points."
		+ "\n• Resolve is increased by [color=" + ::Const.UI.Color.PositiveValue + "]10[/color] points."
		+ "\n• The effect lasts for [color=" + ::Const.UI.Color.PositiveValue + "]2[/color] turns.";

::Const.Strings.PerkDescription.NggHNachoFrenzy <- "\'Thrist for blood.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 3 AP and builds up 25 Fatigue."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+15%[/color] Attack Damage."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+15%[/color] Melee Skill."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+50%[/color] Initiative."
		+ "\n• Reduces [color=" + ::Const.UI.Color.NegativeValue + "]-50%[/color] Melee Defense."
		+ "\n• Gains immunity to [color=" + ::Const.UI.Color.PositiveValue + "]Stun[/color]."
		+ "\n• Gains immunity to [color=" + ::Const.UI.Color.PositiveValue + "]Knock Back[/color] or [color=" + ::Const.UI.Color.PositiveValue + "]Grab[/color]."
		+ "\n• All active skills cost [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] less AP."
		+ "\n• Applies additional [color=" + ::Const.UI.Color.NegativeValue + "]Overwhelmed[/color] effect (even if you have not learnt [color=" + ::Const.UI.Color.NegativeValue + "]Overwhelm[/color] perk)."
		+ "\n• The effect lasts for [color=" + ::Const.UI.Color.PositiveValue + "]2[/color] turns.";

::Const.Strings.PerkDescription.NggHNachoVomit <- "\'Uwwwww owhwhwhwh!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 6 AP and builds up 15 Fatigue."
		+ "\n• Allows your 'last meal' to make its way out of your stomache."
		+ "\n• Can not use [color=" + ::Const.UI.Color.NegativeValue + "]Swallow Whole[/color] skill until your next turn after you have used this skill.";

::Const.Strings.PerkDescription.NggHNachoBigTummy <- "\'A bigger belly means a bigger defensive bonus.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nGains the effects below as long as you have [color=" + ::Const.UI.Color.NegativeValue + "]Devour[/color] effect:\n"
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+25%[/color] Resolve."
		+ "\n• Reduces damage taken by [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color]. Does not affect damage from mental attacks or status effects.";

::Const.Strings.PerkDescription.NggHNachoScavenger <- "\'A feast after work! Don\'t mind if i do.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Feasts on leftovers corpses after participating in a battle, and if you do, gains [color=" + ::Const.UI.Color.NegativeValue + "]Well Fed[/color] effect."
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Well Fed effect:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]+25%[/color] to one of these attribute (Max Action Point, Max Fatigue, Resolve, Initiative, Melee Skill, Melee Defense, Melee Damage, Experience Gain)"
		+ "\n• [color=" + ::Const.UI.Color.PositiveValue + "]-25%[/color] Daily Food Consumption"
		+ "\n• Lasts for a battle";
// unhold
::Const.Strings.PerkDescription.NggH_Unhold_Grapple <- "\'Grab your opponent and manhandle them to the ground.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 5 AP and builds up 35 Fatigue."
		+ "\n• To target has [color=" + ::Const.UI.Color.NegativeValue + "]Immunity to Grab and Knockback[/color], inflicting fatigue and grappling that target for 2 turns with a chance of disarming them"
		+ "\n• To target does not have [color=" + ::Const.UI.Color.NegativeValue + "]Immunity to Grab and Knockback[/color], flailing that target around 3 times and dealing damage based on their armor rating"
		+ "\n• Can also be used to uproot trees or lift boulder.";

::Const.Strings.PerkDescription.NggH_Unhold_UnarmedAttack <- "\'Learn the basic of Hand-to-Hand combat.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 5 AP and builds up 20 Fatigue."
		+ "\n• A simple single target attack skill."
		+ "\n• Has a [color=" + ::Const.UI.Color.NegativeValue + "]100%[/color] chance to stagger on hit.";

::Const.Strings.PerkDescription.NggH_Unhold_UnarmedTraining <- "\'Focusing on technique, form and stances has given you greater control over your unarmed strikes.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Increases the damage [b](max: 75)[/b] of your [color=" + ::Const.UI.Color.NegativeValue + "]Hand to Hand[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Sweeping Strike[/color] skills equal to [color=" + ::Const.UI.Color.PositiveValue + "]3%[/color] of your current Hitpoints."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Grapple[/color] skill has a [color=" + ::Const.UI.Color.NegativeValue + "]25%[/color] chance to distract on hit."

::Const.Strings.PerkDescription.NggH_Unhold_SpecFists <- "\'Master the martial arts of unarmed combat.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Hand to Hand[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Grapple[/color], and [color=" + ::Const.UI.Color.NegativeValue + "]Sweeping Strike[/color] skills build up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Increases chance to hit for [color=" + ::Const.UI.Color.NegativeValue + "]Hand to Hand[/color] skill by [color=" + ::Const.UI.Color.PositiveValue + "]5%[/color]."
		+ "\n• Increases fatigue damage for [color=" + ::Const.UI.Color.NegativeValue + "]Hand to Hand[/color] skill."
		+ "\n• Increases chance to hit and chance to disarm for [color=" + ::Const.UI.Color.NegativeValue + "]Grapple[/color] skill."

::Const.Strings.PerkDescription.NggH_Unhold_Fling <- "\'When the throw can go to the moon.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Fling Back[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Costs only [color=" + ::Const.UI.Color.PositiveValue + "]3[/color] AP to use."
		+ "\n• Applies [color=" + ::Const.UI.Color.NegativeValue + "]Dazed[/color] effect on hit.";
// schrat
::Const.Strings.PerkDescription.NggHSchratShield <- "\'Experience and instinct have given you a better understanding on how to grow and use shield more efficient.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Grow Shield[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Grow Greenwood Shield[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Grants [color=" + ::Const.UI.Color.NegativeValue + "]Shieldwall[/color] effect on use.";

::Const.Strings.PerkDescription.NggHSchratSapling <- "\'Life-filled broken body part can easily be reborned into an intelligent Sapling.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Increases the chance to spawn Sapling after taking a hit by [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color]."
		+ "\n• Saplings can be controlled directly by player.";

::Const.Strings.PerkDescription.NggHSchratUproot <- "\'Stronger root to make more servere wound.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Uproot[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Shatter The Earth[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.DamageValue + "]5[/color]-[color=" + ::Const.UI.Color.DamageValue + "]15[/color] points."
		+ "\n• Effectiveness vs. Armor is increased by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color].";

::Const.Strings.PerkDescription.NggHSchratUprootAoE <- "\'A ground erupting attack, sending rock shrapnels everywhere.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 6 AP and builds up 25 Fatigue."
		+ "\n• Can hit up to 6 targets."
		+ "\n• Has a [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] chance to hit."
		+ "\n• Removes all [color=" + ::Const.UI.Color.NegativeValue + "]Spearwall[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Shieldwall[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Riposte[/color] effects of all adjacent entities.";
// lindwurm
::Const.Strings.PerkDescription.NggHLindwurmAcid <- "\'Hmm yes! An acid spitting dragon.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 5 AP, 60 HP and builds up 30 Fatigue."
		+ "\n• Has a range of [color=" + ::Const.UI.Color.PositiveValue + "]3[/color] tiles."
		+ "\n• Covers the target and may be anyone nearby in acidic blood, creating grievous burnt wounds, melting away any kind of armor."
		+ "\n• May inflict [color=" + ::Const.UI.Color.NegativeValue + "]Blinded[/color] effect if the attack lands on the head.";

::Const.Strings.PerkDescription.NggHLindwurmIntimidate <- "\'Scare them with your huge c... I meant snake.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 7 AP and builds up 36 Fatigue."
		+ "\n• On use, causes a morale check on any enemy within 3 tiles radius."
		+ "\n• Reduces up to [color=" + ::Const.UI.Color.PositiveValue + "]20%[/color] of Melee Skill, Ranged Skill, Melee Defense, Ranged Defense and Resolve of any enemy within 3 tiles radius."
		+ "\n• This effect only lasts for [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] turn.";

::Const.Strings.PerkDescription.NggHLindwurmBody <- "\'Stronger is better.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Gorge[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Tail Thresh[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Tail Sweep[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Tail Split[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue."
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]10%[/color].";
// kraken
::Const.Strings.PerkDescription.NggHKrakenBite <- "\'Your bite becomes more dangerous with sharpen teeth that can easily cause grievous bleelding.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Bite[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Attack Damage is increased by [color=" + ::Const.UI.Color.PositiveValue + "]8[/color]-[color=" + ::Const.UI.Color.PositiveValue + "]18[/color] points."
		+ "\n• Inflicts an additional [color=" + ::Const.UI.Color.PositiveValue + "]5[/color] bleeding damage.";

::Const.Strings.PerkDescription.NggHKrakenDevour <- "\'Hungrier than ever.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Devour[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Removes the cooldown completely."
		+ "\n• On use, restores [color=" + ::Const.UI.Color.PositiveValue + "]25[/color]-[color=" + ::Const.UI.Color.PositiveValue + "]40[/color] of Hitpoints to all tentacles.";

::Const.Strings.PerkDescription.NggHKrakenEnsnare <- "\'When you think about being dragged to a big flicking mouth is bad enough, now imagine being squeezed to pulp before getting eaten.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Squeeze Prey[/color] deals [color=" + ::Const.UI.Color.PositiveValue + "]35%[/color] more damage, this is also applied to the damage over time while being ensnared by tentacle.";

::Const.Strings.PerkDescription.NggHKrakenMove <- "With the help of natural slime, your tenticles can move better than ever. Definitely not inspired by anything weird.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Tentacles build up [color=" + ::Const.UI.Color.PositiveValue + "]2[/color] less Fatigue for each tile travelled."
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Move Tentacle[/color] skill has its maximum range increased by [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] tile.";

::Const.Strings.PerkDescription.NggHKrakenSwing <- "\'What better use of your tentacles than swinging it around? ...! Stop! we do not talk about that.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 5 AP and builds up 36 Fatigue."
		+ "\n• Can hit up to 3 targets at once."
		+ "\n• Only for your tentacles.";

::Const.Strings.PerkDescription.NggHKrakenTentacle <- "\'Your skin is like rubber or perhaps latex too?! Capable of deflecting attacks and harder to be cut.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Reduces all damage taken by [color=" + ::Const.UI.Color.PositiveValue + "]15[/color] points."
		+ "\n• Gains immunity to bleeding.";
// mounting
::Const.Strings.PerkDescription.NggHGoblinMountTraining <- "\'Learn how to ride a mount.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Gains the ability to mount on Wardogs, Warhounds and Wolves.";

::Const.Strings.PerkDescription.NggHGoblinMountedArchery <- "\'Learn the proper ways to use ranged weapon while riding mount.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nGains the effects below while you are riding a mount:\n"
		+ "\n• Removes the Ranged Damage penalty."
		+ "\n• Reduces the Ranged Skill penalty from [color=" + ::Const.UI.Color.NegativeValue + "]-35%[/color] down to [color=" + ::Const.UI.Color.PositiveValue + "]-15%[/color]."
		+ "\n• Throwing weapons gains additional damage if you have [color=" + ::Const.UI.Color.NegativeValue + "]Mounted Charge[/color] effect.";

::Const.Strings.PerkDescription.LegendHorseLiberty = "\'Through extensive roundpenning training, the mount gains trust in the movements of the rider.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nGains the effects below while you are riding a mount:\n"
		+ "\n• Increases Resolve by [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color]."
		+ "\n• Builds up [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less Fatigue for each tile travelled"; 

::Const.Strings.PerkDescription.NggHGoblinMountedCharge <- "\'Use the great weight and speed of the mount to charge forward.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Reduces the amount of tile you need to move to build up a full power mounted charge."
		+ "\n• Increases the bonuses from [color=" + ::Const.UI.Color.NegativeValue + "]Mounted Charge[/color] effect by [color=" + ::Const.UI.Color.PositiveValue + "]+25%[/color] of the original bonuses.";
// ghost
::Const.Strings.PerkDescription.NggHGhostGhastlyTouch <- "\'My touch is both fast and deadly!!!\'" 
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Affected Skills:[/u][/color] [color=" + ::Const.UI.Color.NegativeValue + "]Ghastly Touch[/color]"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Costs [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] less AP."
		+ "\n• Gains an additional [color=" + ::Const.UI.Color.DamageValue + "]0[/color] - [color=" + ::Const.UI.Color.DamageValue + "]5[/color] Attack Damage."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] hit chance.";

::Const.Strings.PerkDescription.NggHGhostSpectralBody <- "\'Like a shapeless moving shadow, You can hardly hit it.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Makes any incoming melee attacks has [color=" + ::Const.UI.Color.PositiveValue + "]-10%[/color] chance to hit you."
		+ "\n• Grants a complete immunity to all ranged attacks.";

::Const.Strings.PerkDescription.NggHGhostVanish <- "\'I was there seconds ago, now i am here.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Upon taking damage, you will be automatically teleported to another place that is in most cases be at least 2-3 tiles away from enemies.";

::Const.Strings.PerkDescription.NggHGhostPhase <- "\'What do you think when you meet a ghost then seeing it passes through your body?\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 6 AP and builds up 0 Fatigue."
		+ "\n• Allows you to attack to up to 2 targets while also moving through those targets."
		+ "\n• Deals armor ignoring damage.";

::Const.Strings.PerkDescription.NggHGhostSoulEater <- "\'A ghost feasts on the soul of living being? Now that sounds scary.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• [color=" + ::Const.UI.Color.NegativeValue + "]Ghastly Touch[/color], [color=" + ::Const.UI.Color.NegativeValue + "]Phase Through[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]Banshee Scream[/color] skills have [color=" + ::Const.UI.Color.PositiveValue + "]33%[/color] chance to recover a life for [color=" + ::Const.UI.Color.NegativeValue + "]Nine Lives[/color] perks after killing an enemy.";
// misc
::Const.Strings.PerkDescription.NggHMiscLineBreaker <- "\'Meat wall can not stop you, just break through it with brute force.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Active + "][u]Active:[/u][/color]"
		+ "\n• Costs 4 AP and builds up 30 Fatigue."
		+ "\n• Allows you to break through enemy defensive line to reach those at the backline.";

::Const.Strings.PerkDescription.NggHMiscChampion <- "\'The toughest of the strongest of their kind.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Grants [color=" + ::Const.UI.Color.NegativeValue + "]Champion[/color] racial skill.";

::Const.Strings.PerkDescription.NggHMiscDaytime <- "\'There is nothing to be scared of the light. Embrace it!\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Greatly Reduces the penalty from [color=" + ::Const.UI.Color.NegativeValue + "]Daytime[/color] effect."
		+ "\n• Increases the Resolve by [color=" + ::Const.UI.Color.PositiveValue + "]10[/color].";

::Const.Strings.PerkDescription.NggHMiscNighttime <- "Nighttime is your time.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nGains [color=" + ::Const.UI.Color.NegativeValue + "]Nocturnal[/color] effect which has these effects:\n"
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+5%[/color] Attack Damage."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] Melee Defense."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] Ranged Defense."
		+ "\n• Unaffects by [color=" + ::Const.UI.Color.NegativeValue + "]Nighttime[/color] effect.";

::Const.Strings.PerkDescription.NggHMiscFairGame <- "\'A fair trade off.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+25[/color] Melee Skill."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]+25[/color] Ranged Skill."
		+ "\n• Your attacks either deal [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] more damage or [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color] less damage.";
// simp
::Const.Strings.PerkDescription.NggH_Simp_NoFoodOnlyLove <- "\'I can never have enough of it.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nApplies the below effects while having at least [color=" + ::Const.UI.Color.NegativeValue + "]Simp (lv. 1)[/color]:\n"
		+ "\n• Reduces the experience gained from battle by [color=" + ::Const.UI.Color.NegativeValue + "]50%[/color]."
		+ "\n• Reduces the food consumption down to [color=" + ::Const.UI.Color.PositiveValue + "]0[/color]."
		+ "\n• Refunds the spent perk point when this character reaches [color=" + ::Const.UI.Color.NegativeValue + "]Simp (lv. 10)[/color].";

::Const.Strings.PerkDescription.NggH_Simp_Bodyguard <- "\'Proud to be the shield of my one true love.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\nApplies the below effects while being within 3 tiles of distance of any [color=" + ::Const.UI.Color.NegativeValue + "]Elder Hexe[/color] or [color=" + ::Const.UI.Color.NegativeValue + "]Hexe[/color] background:\n"
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]x%[/color] bonus to Melee Skill, Ranged Skill, Melee Defense, Ranged Defense, Resolve."
		+ "\n• The [color=" + ::Const.UI.Color.PositiveValue + "]x[/color] is equal to [color=" + ::Const.UI.Color.NegativeValue + "](3 + Simp Level)[/color]"

::Const.Strings.PerkDescription.NggH_Simp_UndyingLove <- "\'Love is blind, and it is not a good thing in this case.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Upon learning this perk, immediately gains [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] Simp Level."
		+ "\n• Simp level can never be reduced lower than [color=" + ::Const.UI.Color.NegativeValue + "]1[/color]."
		+ "\n• Always start combat at [color=" + ::Const.UI.Color.PositiveValue + "]Confident[/color] morale if placed near any [color=" + ::Const.UI.Color.NegativeValue + "]Elder Hexe[/color] or [color=" + ::Const.UI.Color.NegativeValue + "]Hexe[/color] backgrounds.";

::Const.Strings.PerkDescription.NggH_Simp_LevelUp <- "\'The vicious cycle of a simp continues. Only the most foolish... i meant the strongest simp can stay.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• Upon learning this perk, immediately gains [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] Simp Level."
		+ "\n• Gains [color=" + ::Const.UI.Color.PositiveValue + "]1[/color] Simp Level for every [color=" + ::Const.UI.Color.NegativeValue + "]2[/color] levels you gain in the future after learning this perk.";

// basilisk
::Const.Strings.PerkDescription.NggH_Basilisk_AimTheHead <- "\'Go for the head, go for the kill.\'"
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
		+ "\n• For each successful hit to head, gains a stack of \"Aim For The Head\"."
		+ "\n• For each stack of \"Aim For The Head\", gains [color=" + ::Const.UI.Color.PositiveValue + "]+12.5%[/color] damage on hit to head. Double the bonus if you have [color=" + ::Const.UI.Color.NegativeValue + "]Head Hunter[/color] perk too."
		+ "\n• Upon reaching the sixth stacks or more, stack count will be reset down to [color=" + ::Const.UI.Color.NegativeValue + "]1[/color]. [color=" + ::Const.UI.Color.NegativeValue + "]Landing a hit to body[/color] will reset the stack count down to [color=" + ::Const.UI.Color.NegativeValue + "]0[/color]";

// add more 
::Const.Strings.PerkDescription.LegendLithe = "Medium armor provides a sweet spot between movement and protection."
	+ "\n\n[color=" + ::Const.UI.Color.Passive + "][u]Passive:[/u][/color]"
	+ "\n\n[color=" + ::Const.UI.Color.NegativeValue + "][u]Humans and Humanoids:[/u][/color]"
		+ "\n• Requiring this character to have equipment with the combined weight of head and body armor is between [color=" + ::Const.UI.Color.NegativeValue + "]25[/color] and [color=" + ::Const.UI.Color.NegativeValue + "]35[/color]"
		+ "\n• All incoming damage to your Armor and Hitpoints is reduced by [color=" + ::Const.UI.Color.PositiveValue + "]30%[/color]."
		+ "\n• Outside the weight range above, the bonus drops exponentially. As your armor takes damage, the bonus drops slowly to half its maximum value."
	+ "\n\n[color=" + ::Const.UI.Color.NegativeValue + "][u]Other characters:[/u][/color]"
		+ "\n• Takes [color=" + ::Const.UI.Color.PositiveValue + "]25%[/color] less damage from most sources.";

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
	Tooltip1 = "Needs to eat a [color={1}]corpse[/color] every battle or will shrink in size",
	Text2 = "the Young",
	Text3 = "the Sergeant",
	Text4 = "the Shaman",
	Text5 = "the Elder",
	Tooltip2 = "Builds up [color={1}]33%[/color] less fatigue for each tile travelled",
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
	Tooltip3 = "Builds up [color={1}]40%[/color] less fatigue for each tile travelled",
	Tooltip4 = "Builds up [color={1}]25%[/color] less fatigue for each tile travelled",
	Tooltip5 = "[color={1}]+20[/color] Resolve at morale checks against fear, panic or mind control effects",
};

// mod_nggh\config\charmed_utilities.nut
::Nggh_MagicConcept.Strings.charmed_utilities <- {
	Name = "Charmed {1}",
	Tooltip1 = "[color={1}]+{2}[/color] Fatigue Recovery per turn",
	Tooltip2 = "[color={1}]-{2}[/color] Fatigue Recovery per turn",
	Tooltip3 = "[color={1}]+{2}%[/color] Attack damage",
	Tooltip4 = "[color={1}]-{2}%[/color] Attack damage",
	Tooltip5 = "[color={1}]+{2}%[/color]  Damage that ignores armor",
	Tooltip6 = "[color={1}]-{2}%[/color]  Damage that ignores armor",
	Tooltip7 = "Immune to [color={1}]Overwhelm[/color]",
	Tooltip8 = "Immune to [color={1}]Zone of Control[/color]",
	Tooltip9 = "Immune to [color={1}]Stun[/color]",
	Tooltip10 = "Immune to [color={1}]Root[/color], [color={2}]Net[/color], [color={3}]Web[/color], [color={4}]Ensnare[/color]",
	Tooltip11 = "Immune to [color={1}]Knock Back[/color] and [color={2}]Grab[/color]",
	Tooltip12 = "Immune to [color={1}]Disarm[/color]",
	Tooltip13 = "Immune to being [color={1}]Surrounded[/color]",
	Tooltip14 = "Immune to [color={1}]Bleeding[/color]",
	Tooltip15 = "Immune to [color={1}]Poison[/color]",
	Tooltip16 = "Immune to [color={1}]Damage Reflection[/color]",
	Tooltip17 = "Immune to [color={1}]Fire[/color]",
	Tooltip18 = "Not being affected by [color={1}]Nighttime[/color] penalties",
	Tooltip19 = "Not being affected by [color={1}]Injuries[/color]",
	Tooltip20 = "Not being affected by [color={1}]Fresh Injuries[/color]",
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
	Tooltip1 = "This item has the power of the rune sigil of Corrosion:\n[color={1}]1 to 2[/color] turn(s) of acid applied, which capable of destroying [color={2}]10%[/color] of affected target\'s armor per turn.",
	ShortTooltip1 = "This item has the power of the rune sigil of Corrosion:\n[color={1}]1 to 2[/color] turn(s) of acid applied, which capable of destroying [color={2}]10%[/color] of affected target\'s armor per turn.",
	RuneTooltip1 = "This item has the power of the rune sigil of Corrosion:\n[color={1}]1 to 2[/color] turn(s) of acid applied, which capable of destroying [color={2}]10%[/color] of affected target\'s armor per turn.",
	Name10 = "Weapon Rune Sigil: Fortune",
	Tooltip2 = "This item has the power of the rune sigil of Fortune:\nKilled enemy has [color={1}](XP / {2})%[/color] to drop a random item, you may get a free named item if you are super lucky!",
	ShortTooltip2 = "This item has the power of the rune sigil of Fortune:\nKilled enemy has [color={1}](XP / {2})%[/color] to drop a random item, you may get a free named item if you are super lucky!",
	RuneTooltip2 = "This item has the power of the rune sigil of Fortune:\nKilled enemy has [color={1}](XP / {2})%[/color] to drop a random item, you may get a free named item if you are super lucky!",
	Name11 = "Weapon Rune Sigil: Unstable",
	Tooltip3 = "This item has the power of the rune sigil of Unstable:\nAttacks have [color={1}]10%[/color] to either deal triple or a third of the original damage.",
	ShortTooltip3 = "This item has the power of the rune sigil of Unstable:\nAttacks have [color={1}]10%[/color] to either deal triple or a third of the original damage.",
	RuneTooltip3 = "This item has the power of the rune sigil of Unstable:\nAttacks have [color={1}]10%[/color] to either deal triple or a third of the original damage.",
	Name12 = "Helmet Rune Sigil: Night Vision",
	Description2 = "An inscribed rock that can be attached to a character\'s helmet.",
	Tooltip4 = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color={1}]Nighttime[/color] effect.",
	ShortTooltip4 = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color={1}]Nighttime[/color] effect.",
	RuneTooltip4 = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color={1}]Nighttime[/color] effect",
	Name13 = "Helmet Rune Sigil: Shielding",
	Tooltip5 = "This item has the power of the rune sigil of Shielding:\nGrant a [color={1}]Protective Barrier[/color] that can repel physical attacks.",
	ShortTooltip5 = "This item has the power of the rune sigil of Shielding:\nGrant a [color={1}]Protective Barrier[/color] that can repel physical attacks.",
	RuneTooltip5 = "This item has the power of the rune sigil of Shielding:\nGrant a [color={1}]Protective Barrier[/color] that can repel physical attacks.",
	Name14 = "Armor Rune Sigil: Repulsion",
	Description3 = "An inscribed rock that can be attached to a character\'s armor.",
	Tooltip6 = "This item has the power of the rune sigil of Repulsion:\n[color={1}]50%[/color] to knock back your attacker. [color={2}]Immune[/color] to knockbacks and grabs.",
	ShortTooltip6 = "This item has the power of the rune sigil of Repulsion:\n[color={1}]50%[/color] to knock back your attacker. [color={2}]Immune[/color] to knockbacks and grabs.",
	RuneTooltip6 = "This item has the power of the rune sigil of Repulsion:\n[color={1}]50%[/color] to knock back your attacker. [color={2}]Immune[/color] to knockbacks and grabs.",
	Name15 = "Armor Rune Sigil: Thorns",
	Tooltip7 = "This item has the power of the rune sigil of Thorns:\n[color={1}]+25%[/color] Damage taken to armor.\nReflect [color={2}]35[/color]-[color={3}]65%[/color] Damage taken to armor back to the attacker.",
	ShortTooltip7 = "This item has the power of the rune sigil of Thorns:\n[color={1}]+25%[/color] Damage taken to armor.\nReflect [color={2}]35[/color]-[color={3}]65%[/color] Damage taken to armor back to the attacker.",
	RuneTooltip7 = "This item has the power of the rune sigil of Thorns:\n[color={1}]+25%[/color] Damage taken to your armor.\nReflect [color={2}]35[/color]-[color={3}]65%[/color] Damage taken to armor back to the attacker.",
	Name16 = "Shield Rune Sigil: Brimstone",
	Description4 = "An inscribed rock that can be attached to a character\'s shield.",
	Tooltip8 = "This item has the power of the rune sigil of Brimstone:\n[color={1}]Immune[/color] to fire, gain [color={2}]+10[/color] Fatigue recovery per turn and a slight damage reduction while standing on fire.",
	ShortTooltip8 = "This item has the power of the rune sigil of Brimstone:\n[color={1}]Immune[/color] to fire, gain [color={2}]+10[/color] Fatigue recovery per turn and a slight damage reduction while standing on fire.",
	RuneTooltip8 = "This item has the power of the rune sigil of Brimstone:\n[color={1}]Immune[/color] to fire, gain [color={2}]+10[/color] Fatigue recovery per turn and a slight damage reduction while standing on fire.",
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
	Tooltip1 = "Regenerates [color={1}]4[/color] points of durability each turn.",
	Tooltip2 = "[color={1}]Will be removed after battle[/color]",
};

// mod_nggh\hooks\items\shields\beasts\schrat_shield.nut
::Nggh_MagicConcept.Strings.schrat_shield <- {
	Description = "A wooden shield made out of living wood.",
	Tooltip1 = "Regenerates [color={1}]4[/color] points of durability each turn.",
	Tooltip2 = "[color={1}]Will be removed after battle[/color]",
};

// mod_nggh\hooks\items\tools\faction_banner.nut
::Nggh_MagicConcept.Strings.faction_banner <- {
	Description = "A noble house standard to take into battle. Held high, allies will rally around it with renewed resolve, and enemies will know well who is about to crush them.",
	HouseName = "House Whatever",
	Text = "Battle Standard of %s",
	Tooltip = "Allies at a range of 4 tiles or less receive [color={1}]10%[/color] of the Resolve of the character holding this standard as a bonus, up to a maximum of the standard bearer\'s Resolve.",
};

// mod_nggh\hooks\items\weapons\greenskins\goblin_spiked_balls.nut
::Nggh_MagicConcept.Strings.goblin_spiked_balls <- {
	Tooltip = "[color={1}]Ignores[/color] the ranged penalties of mounting",
};

// mod_nggh\hooks\skills\actives\alp_teleport_skill.nut
::Nggh_MagicConcept.Strings.alp_teleport_skill <- {
	Description = "Fading out your physical body then reappearing at another place.",
};

// mod_nggh\hooks\skills\actives\barbarian_fury_skill.nut
::Nggh_MagicConcept.Strings.barbarian_fury_skill <- {
	Description = "Switch places with another character directly adjacent, provided neither the target is stunned or rooted, nor the character using the skill is. Rotate the battle line to keep fresh troops in front!",
	Tooltip1 = "[color={1}]Can not be used while rooted[/color]",
	Tooltip2 = "[color={1}]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\charge.nut
::Nggh_MagicConcept.Strings.charge <- {
	Description = "Throw yourself at the enemies and slam at them with your hugemungus body.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Has a [color={1}]100%[/color] chance to stun",
	Tooltip3 = "[color={1}]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\charm_skill.nut
::Nggh_MagicConcept.Strings.charm_skill <- {
	Text = "%s doesn\'t seem to be unaffected by the charm",
};

// mod_nggh\hooks\skills\actives\crack_the_whip_skill.nut
::Nggh_MagicConcept.Strings.crack_the_whip_skill <- {
	Description = "Whip the air, making an astonishing sound that reminding your beasts who is the boss here.",
	Tooltip1 = "Resets the morale of the all beasts to \'Steady\' if currently below",
	Tooltip2 = "Removes the Sleeping status effect of all allies",
	Tooltip3 = "[color={1}]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\drums_of_war_skill.nut
::Nggh_MagicConcept.Strings.drums_of_war_skill <- {
	Description = "Inspire your men with rhythm of war.",
	Tooltip = "Lowers the fatigue of every brother by [color={1}]-10[/color] instantly.",
};

// mod_nggh\hooks\skills\actives\fling_back_skill.nut
::Nggh_MagicConcept.Strings.fling_back_skill <- {
	Description = "Grab a target and throw them behind you in order to advance forward. Can be used on allies.",
	Tooltip1 = "[color={1}]Throws[/color] an target away and [color={2}]Steps Forward[/color]",
	Tooltip2 = "Deals [color={1}]Fall Damage[/color] depending on the [color={2}]Height[/color]",
	Tooltip3 = "Has a [color={1}]100%[/color] chance to daze",
	Log = "{1} has dazed {2} for one turn",
};

// mod_nggh\hooks\skills\actives\goblin_whip.nut
::Nggh_MagicConcept.Strings.goblin_whip <- {
	Name = "Whip!",
	Description = "Whip your goblin troops to remind them know who is the boss here. Stand your ground!",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Resets the morale of the targeted [color={1}]goblin[/color] up to \'Confident\' if currently below",
	Tooltip3 = "Removes \'Sleeping\' status effect on targeted goblin",
};

// mod_nggh\hooks\skills\actives\gore_skill.nut
::Nggh_MagicConcept.Strings.gore_skill <- {
	Description = "Dealing devastating damage by ramming with an incredible speed, easily punch through enemy formation.",
	KilledString = "Crushed",
	Tooltip1 = "Always inflicts at least [color={1}]{2}[/color] damage to hitpoints, regardless of armor",
	Tooltip2 = "Has a range within [color={1}]{2}[/color] - [color={3}]{4}[/color] tiles",
	Tooltip3 = "Can [color={1}]Stagger[/color] and [color={2}]Knock Back[/color] on a hit",
	Tooltip4 = "Can hit up to 5 targets",
};

// mod_nggh\hooks\skills\actives\gorge_skill.nut
::Nggh_MagicConcept.Strings.gorge_skill <- {
	Description = "A powerful attack that can be used at a distance.",
	Tooltip = "Has a range of [color={1}]{2}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\grant_night_vision_skill.nut
::Nggh_MagicConcept.Strings.grant_night_vision_skill <- {
	Description = "A simple chant to give a group of your men the ability to see through the darkness of the night.",
	Tooltip1 = "Removes [color={1}]Nighttime[/color] penalties to a group of allies",
	Tooltip2 = "[color={1}]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\grow_shield_skill.nut
::Nggh_MagicConcept.Strings.grow_shield_skill <- {
	Name = "Grow Shield",
	Description = "Regrow your bark, producing a protective shield",
	Tooltip1 = "Creates a [color={1}]+20[/color] Melee and Ranged Defense shield, with [color={2}]32[/color] durability",
	Tooltip2 = "Gains [color={1}]Shieldwall[/color] effect for free when growing a new shield",
};

// mod_nggh\hooks\skills\actives\gruesome_feast.nut
::Nggh_MagicConcept.Strings.gruesome_feast <- {
	Description = "Time to eat, you can\'t grow up if you can\'t get enough nutrition from corpses.",
	Tooltip1 = "Restores [color={1}]{2}[/color] health points",
	Text = "a random",
	Tooltip2 = "Instantly heals {1} [color={2}]Injury[/color]",
	Tooltip3 = "You have [color={1}]{2}[/color] corpse(s) in your bag",
	Tooltip4 = "[color={1}]So full right now, can not eat any more corpse[/color]",
};

// mod_nggh\hooks\skills\actives\horrific_scream.nut
::Nggh_MagicConcept.Strings.horrific_scream <- {
	Description = "Blare out a piercing, unworldly sound that is more than likely to distress anyone unfortunate enough to hear it.",
	Tooltip = "Has a range of [color={1}]{2}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\horror_skill.nut
::Nggh_MagicConcept.Strings.horror_skill <- {
	Description = "Fill selected target\'s mind with horrific images, weakening their will to fight and even making them freeze in place because of fear.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Scare the shit out of your target",
	Tooltip3 = "Can affect up to 7 targets",
};

// mod_nggh\hooks\skills\actives\hyena_bite_skill.nut
::Nggh_MagicConcept.Strings.hyena_bite_skill <- {
	Description = "Ripping off your enemy face with your powerful hyena jaw. Can easily cause bleeding.",
	Tooltip = "Inflicts additional stacking [color={1}]{2}[/color] bleeding damage per turn, for 2 turns",
};

// mod_nggh\hooks\skills\actives\insects_skill.nut
::Nggh_MagicConcept.Strings.insects_skill <- {
	Description = "Call a swarm of insects to swarm around a target. I hopp it\'s a cockroach swarm. Can\'t be used while engaging in melee.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "[color={1}]Can not be used because this character is engaged in melee[/color]",
};

// mod_nggh\hooks\skills\actives\legend_banshee_scream_skill.nut
::Nggh_MagicConcept.Strings.legend_banshee_scream_skill <- {
	Tooltip = "Has a range of [color={1}]{2}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\legend_demon_hound_bite_skill.nut
::Nggh_MagicConcept.Strings.legend_demon_hound_bite_skill <- {
	Description = "Tear an enemy assunder with your cursed teeth. A bite can drain the stamina of your victim for 3 turns.",
};

// mod_nggh\hooks\skills\actives\legend_grow_greenwood_shield_skill.nut
::Nggh_MagicConcept.Strings.legend_grow_greenwood_shield_skill <- {
	Name = "Grow Greenwood Shield",
	Description = "Regrow your bark, producing a protective shield",
	Tooltip1 = "Grants a [color={1}]+40[/color] Melee and Ranged Defense shield, with [color={2}]64[/color] durability",
	Tooltip2 = "Gains [color={1}]Shieldwall[/color] effect for free when growing a new shield",
};

// mod_nggh\hooks\skills\actives\legend_infatuate_skill.nut
::Nggh_MagicConcept.Strings.legend_infatuate_skill <- {
	Text = "%s doesn\'t seem to be unaffected by the charm",
};

// mod_nggh\hooks\skills\actives\legend_redback_spider_bite_skill.nut
::Nggh_MagicConcept.Strings.legend_redback_spider_bite_skill <- {
	Description = "A spider bite that can leave nasty wounds. Deal more damage to target get entangled in web or any kind of ensnare.",
};

// mod_nggh\hooks\skills\actives\legend_skin_ghoul_claws_skill.nut
::Nggh_MagicConcept.Strings.legend_skin_ghoul_claws_skill <- {
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Can hit up to 3 targets",
};

// mod_nggh\hooks\skills\actives\legend_skin_ghoul_swallow_whole_skill.nut
::Nggh_MagicConcept.Strings.legend_skin_ghoul_swallow_whole_skill <- {
	Description = "\"Deepthroat\" your foe into your belly. Yum! tasty right?",
	Tooltip1 = "Can be used to [color={1}]Swallow[/color] a target",
	Tooltip2 = "[color={1}]Can not be used in {2} turn(s)[/color]",
};

// mod_nggh\hooks\skills\actives\legend_stollwurm_move_skill.nut
::Nggh_MagicConcept.Strings.legend_stollwurm_move_skill <- {
	Description = "Digging your way through the underground to reach you destination.",
};

// mod_nggh\hooks\skills\actives\legend_stollwurm_move_tail_skill.nut
::Nggh_MagicConcept.Strings.legend_stollwurm_move_tail_skill <- {
	Name = "Burrow Tail",
	Description = "Digging your way through the underground to reach you destination.",
};

// mod_nggh\hooks\skills\actives\legend_white_wolf_bite_skill.nut
::Nggh_MagicConcept.Strings.legend_white_wolf_bite_skill <- {
	Description = "Ripping off your enemy face with your powerful white wolf jaw.",
};

// mod_nggh\hooks\skills\actives\legend_white_wolf_howl_skill.nut
::Nggh_MagicConcept.Strings.legend_white_wolf_howl_skill <- {
	Description = "A fearsome howl that boosts the fighting spirit of its pack members.",
	Tooltip1 = "Has an effective range of [color={1}]{2}[/color] tiles radius",
	Tooltip2 = "[color={1}]Can only be used once per battle[/color]",
};

// mod_nggh\hooks\skills\actives\lightning_storm_skill.nut
::Nggh_MagicConcept.Strings.lightning_storm_skill <- {
	Log = "Lightning strikes the battlefield",
};

// mod_nggh\hooks\skills\actives\line_breaker.nut
::Nggh_MagicConcept.Strings.line_breaker <- {
	Description = "Using brute force to knock a target to the side so you can advance forward. Can be used on allies.",
	Tooltip = "Knock a target to the side then move forward",
};

// mod_nggh\hooks\skills\actives\miasma_skill.nut
::Nggh_MagicConcept.Strings.miasma_skill <- {
	Description = "Release a cloud of noxious gasses that suffocates living beings. The cloud lasts for at least 3 rounds.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Deals [color={1}]5[/color] - [color={2}]10[/color] poison damage per turn",
};

// mod_nggh\hooks\skills\actives\move_tail_skill.nut
::Nggh_MagicConcept.Strings.move_tail_skill <- {
	Description = "Move the tail closer to the body",
};

// mod_nggh\hooks\skills\actives\nightmare_skill.nut
::Nggh_MagicConcept.Strings.nightmare_skill <- {
	Description = "Infuses a terrible nightmare that can damage the mind of your target.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Damage is increased equal to [color={1}]{2}%[/color] of current Resolve",
	Tooltip3 = "Damage is reduced by target\'s [color={1}]Resolve[/color]",
	Tooltip4 = "Target\'s resolve: [color=#0b0084]{1}[/color]",
	Tooltip5 = "Estimated damage: [color={1}]{2}[/color] - [color={3}]{4}[/color]",
	Tooltip6 = "Your resolve: [color=#0b0084]{1}[/color]",
	Tooltip7 = "HP heals: [color={1}]{2}[/color] - [color={3}]{4}[/color]",
	Tooltip8 = "[color=#0b0084]Damage modidiers[/color]:",
	Tooltip9 = "From yourself: [color={1}]{2}%[/color]",
	Tooltip10 = "From target: [color={1}]{2}%[/color]",
	Tooltip11 = "Sum up: [color={1}]{2}%[/color] more damage",
	Tooltip12 = "Sum up: Unchanged",
	Tooltip13 = "Sum up: [color={1}]{2}%[/color] less damage",
};

// mod_nggh\hooks\skills\actives\raise_undead.nut
::Nggh_MagicConcept.Strings.raise_undead <- {
	Description = "Raise a corpse back to life as an undead, faithfully follows your bidding.",
};

// mod_nggh\hooks\skills\actives\root_skill.nut
::Nggh_MagicConcept.Strings.root_skill <- {
	Description = "Unleash roots from the ground to ensnare your foes. Fatigue and AP costs reduced while raining and with staff mastery. ",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Can hit up to 7 targets",
	Tooltip3 = "Trapped targets in Vines",
};

// mod_nggh\hooks\skills\actives\serpent_bite_skill.nut
::Nggh_MagicConcept.Strings.serpent_bite_skill <- {
	Description = "A bite from a giant snake can be painful for a \"little\" bit.",
	KilledString = "Bitten to bits",
	Tooltip = "Has a range of [color={1}]{2}[/color] tiles",
};

// mod_nggh\hooks\skills\actives\serpent_hook_skill.nut
::Nggh_MagicConcept.Strings.serpent_hook_skill <- {
	Name = "Serpent Drag",
	Description = "Constrict a target and drag them closer to you. Will break any defensive stance that target had before being dragged. Can be used on allies.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Has a [color={1}]100%[/color] chance to stagger on a hit",
	Tooltip3 = "Has a [color={1}]{2}%[/color] chance to disarm on a hit",
	Log1 = "{1} fails to drag in {2}",
	Log2 = "{1} drags in {2}",
	Log3 = "{1} has staggered {2} for one turn",
	Log4 = "{1} has disarmed {2} for one turn",
};

// mod_nggh\hooks\skills\actives\sleep_skill.nut
::Nggh_MagicConcept.Strings.sleep_skill <- {
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Puts target to [color={1}]Sleep[/color]",
	Log1 = "{1} can not be put to sleep.",
	Log2 = "{1} resists the urge to sleep thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log3 = "{1} falls to sleep (Chance: {2}, Rolled: {3})",
	Tooltip3 = "Extremely high magic resistance",
	Tooltip4 = "Why?",
	Tooltip5 = "Immune to sleep",
	Tooltip6 = "Stunned",
	Tooltip7 = "Allied",
	Tooltip8 = "Mindless",
	Tooltip9 = "Target\'s resolve: [color=#0b0084]{1}[/color]",
	Tooltip10 = "{1} Default bonus",
	Tooltip11 = "{1} Too close",
	Tooltip12 = "{1} Failed attempt(s)",
	Tooltip13 = "Your resolve: [color=#0b0084]{1}[/color]",
	Tooltip14 = "{1} Overslept perk",
	Tooltip15 = "{1} Sensitive",
	Tooltip16 = "{1} Insensitive",
	Tooltip17 = "{1} Intimidated",
	Tooltip18 = "{1} Surrounded",
	Tooltip19 = "{1} Allies nearby",
};

// mod_nggh\hooks\skills\actives\spider_bite_skill.nut
::Nggh_MagicConcept.Strings.spider_bite_skill <- {
	Description = "A spider bite that can leave nasty wounds. Deal more damage to target get entangled in web or any kind of ensnare.",
	KilledString = "Ripped to shreds",
};

// mod_nggh\hooks\skills\actives\swallow_whole_skill.nut
::Nggh_MagicConcept.Strings.swallow_whole_skill <- {
	Description = "\"Deepthroat\" your foe into your belly. Yum! tasty right?",
	Tooltip1 = "Can be used to [color={1}]Swallow[/color] a target",
	Tooltip2 = "[color={1}]Can not be used in {2} turn(s)[/color]",
};

// mod_nggh\hooks\skills\actives\sweep_skill.nut
::Nggh_MagicConcept.Strings.sweep_skill <- {
	Description = "Swing your mighty hand to the side, dealing damage to mutiple targets who are unlucky enough to get hit. May cause knock back.",
	Tooltip1 = "Can hit up to 3 targets and never hit allies",
	Tooltip2 = "May cause [color={1}]Knock Back[/color] on hit",
};

// mod_nggh\hooks\skills\actives\tail_slam_big_skill.nut
::Nggh_MagicConcept.Strings.tail_slam_big_skill <- {
	Name = "Tail Thresh",
	Description = "Use your tail to hit all the targets around you, foe and friend alike, with a reckless threshing around. Has a chance to stun targets hit for one turn.",
	KilledString = "Crushed",
	Tooltip1 = "Has [color={1}]{2}%[/color] chance to hit",
	Tooltip2 = "Has a chance to [color={1}]Daze[/color], [color={2}]Stun[/color] or [color={3}]Knock Back[/color] on a hit",
	Tooltip3 = "Never hit [color={1}]yourself[/color] or [color={2}]your kind[/color]",
	Tooltip4 = "Can hit up to 6 targets",
};

// mod_nggh\hooks\skills\actives\tail_slam_skill.nut
::Nggh_MagicConcept.Strings.tail_slam_skill <- {
	Name = "Tail Sweep",
	Description = "Swing your tail in a wide arc that hits three adjacent tiles in counter-clockwise order. Never hit yourself.",
	KilledString = "Crushed",
	Tooltip1 = "Has [color={1}]{2}%[/color] chance to hit",
	Tooltip2 = "Has a chance to [color={1}]Daze[/color], [color={2}]Stun[/color] or [color={3}]Knock Back[/color] on a hit",
	Tooltip3 = "Never hit [color={1}]yourself[/color] or [color={2}]your kind[/color]",
	Tooltip4 = "Can hit up to 3 targets",
};

// mod_nggh\hooks\skills\actives\tail_slam_split_skill.nut
::Nggh_MagicConcept.Strings.tail_slam_split_skill <- {
	Name = "Tail Split",
	Description = "A wide-swinging overhead attack with your tail performed for maximum reach rather than force that can hit two tiles in a straight line.",
	KilledString = "Crushed",
	Tooltip1 = "Has a chance to [color={1}]Daze[/color], [color={2}]Stun[/color] or [color={3}]Knock Back[/color] on a hit",
	Tooltip2 = "Never hit [color={1}]yourself[/color] or [color={2}]your kind[/color]",
	Tooltip3 = "Can hit up to 2 targets",
};

// mod_nggh\hooks\skills\actives\teleport_skill.nut
::Nggh_MagicConcept.Strings.teleport_skill <- {
	Description = "Teleport away by using unknown power at the same time causes the surrounding temperature to drop down absolute zero. ",
	Tooltip1 = "Has a range of  [color={1}]{2}[/color] tiles",
	Tooltip2 = "Creates snow tiles and inflicts \'Chilled\' status effect to anyone nearby",
	Tooltip3 = "Teleport instantly",
};

// mod_nggh\hooks\skills\actives\throw_balls.nut
::Nggh_MagicConcept.Strings.throw_balls <- {
	Tooltip = "Has a [color={1}]{2}%[/color] chance to stagger on a hit",
	Log = "{1} has staggered {2} for 2 turns",
};

// mod_nggh\hooks\skills\actives\throw_dirt_skill.nut
::Nggh_MagicConcept.Strings.throw_dirt_skill <- {
	Description = "Play nice would not grant you victory everytime, a little dirty trick can easily boost your win chance. Wild Nomad uses sand-attack!!!",
	Tooltip = "Throws dirt or sand at the enemy face",
};

// mod_nggh\hooks\skills\actives\unstoppable_charge_skill.nut
::Nggh_MagicConcept.Strings.unstoppable_charge_skill <- {
	Description = "Charge forward with unbeleivable speed and ram at enemy formation. Can cause knock back or stun. Can not be used in melee.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "May inflict [color={1}]Stun[/color] or cause [color={2}]Knock Back[/color] to nearby foes",
	Tooltip3 = "[color={1}]Can not be used because this character is engaged in melee[/color]",
	Tooltip4 = "[color={1}]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\uproot_skill.nut
::Nggh_MagicConcept.Strings.uproot_skill <- {
	Description = "Send out roots to hold and damage enemies in a straight line.",
	KilledString = "Crushed",
	Tooltip = "Can target the ground and hits up to 3 tiles in a line",
};

// mod_nggh\hooks\skills\actives\uproot_small_skill.nut
::Nggh_MagicConcept.Strings.uproot_small_skill <- {
	Description = "Send out roots to hold and damage an enemy.",
	KilledString = "Crushed",
};

// mod_nggh\hooks\skills\actives\warcry.nut
::Nggh_MagicConcept.Strings.warcry <- {
	Description = "A deafening roar to that can easily scare the shit out of you and raise morale for your warriors.",
	Tooltip1 = "Affects every entity within [color={1}]{2}[/color] tiles distance",
	Tooltip2 = "Triggers a positive morale check or rally allies",
	Tooltip3 = "Triggers a negative morale check to enemies",
	Tooltip4 = "Removes \'Sleeping\' status effect of anyone within range",
	Tooltip5 = "[color={1}]Can only be used once per turn[/color]",
};

// mod_nggh\hooks\skills\actives\wardog_bite.nut
::Nggh_MagicConcept.Strings.wardog_bite <- {
	Name = "Wardog Bite",
	Description = "Ripping off your enemy face with your powerful dog jaw. Do poorly against armor.",
};

// mod_nggh\hooks\skills\actives\warhound_bite.nut
::Nggh_MagicConcept.Strings.warhound_bite <- {
	Name = "Warhound Bite",
	Description = "Ripping off your enemy face with your powerful hound jaw. Do poorly against armor.",
};

// mod_nggh\hooks\skills\actives\web_skill.nut
::Nggh_MagicConcept.Strings.web_skill <- {
	Description = "Send a web of silk out to ensnare an opponent, rooting them in place halving their damage, defenses and initiative. Does no damage.",
	Tooltip = "[color={1}]Can not be used in {2} turn(s)[/color]",
};

// mod_nggh\hooks\skills\actives\werewolf_bite.nut
::Nggh_MagicConcept.Strings.werewolf_bite <- {
	Description = "Tear an enemy assunder with your teeth",
};

// mod_nggh\hooks\skills\actives\wither_skill.nut
::Nggh_MagicConcept.Strings.wither_skill <- {
	Description = "Wither a target for three turns, reducing their damage, fatigue and initiative by [color={1}]-30%[/color]. The effect is weaken by 10% each turn",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Only affects living beings",
};

// mod_nggh\hooks\skills\actives\wolf_bite.nut
::Nggh_MagicConcept.Strings.wolf_bite <- {
	Name = "Wolf Bite",
	Description = "Ripping off your enemy face with your powerful wolf jaw. Do poorly against armor.",
	KilledString = "Mangled",
};

// mod_nggh\hooks\skills\effects\berserker_rage_effect.nut
::Nggh_MagicConcept.Strings.berserker_rage_effect <- {
	Tooltip1 = "Has [color={1}]{2}[/color] stack(s) of rage",
	Tooltip2 = "[color={1}]+{2}[/color] Attack Damage",
	Tooltip3 = "[color={1}]+{2}[/color] Resolve",
	Tooltip4 = "[color={1}]+{2}[/color] Initiative",
	Tooltip5 = "Takes [color={1}]{2}%[/color] less damage to Hitpoints",
};

// mod_nggh\hooks\skills\effects\charmed_effect.nut
::Nggh_MagicConcept.Strings.charmed_effect <- {
	Text = "%s (%i %s left)",
};

// mod_nggh\hooks\skills\effects\fake_charmed_effect.nut
::Nggh_MagicConcept.Strings.fake_charmed_effect <- {
	Text = "This character has been charmed by you. He no longer has any control over his actions and is a puppet that has no choice but to obey his e-girl overlord, your everyday simp no more no less.",
	Tooltip = "[color={1}]+20[/color] Resolve",
};

// mod_nggh\hooks\skills\effects\gruesome_feast_effect.nut
::Nggh_MagicConcept.Strings.gruesome_feast_effect <- {
	Text = "This character ate a fine meal of a live prey.",
	Tooltip1 = "[color={1}]+120[/color] Hitpoints",
	Tooltip2 = "[color={1}]+30[/color] Resolve",
	Tooltip3 = "[color={1}]+25[/color] Attack Damage",
	Tooltip4 = "[color={1}]+10[/color] Melee Skill",
	Tooltip5 = "[color={1}]+6[/color] Melee Defense",
	Tooltip6 = "[color={1}]-6[/color] Ranged Defense",
	Tooltip7 = "[color={1}]-15[/color] Initiative",
	Tooltip8 = "[color={1}]+300[/color] Hitpoints",
	Tooltip9 = "[color={1}]+60[/color] Resolve",
	Tooltip10 = "[color={1}]+50[/color] Attack Damage",
	Tooltip11 = "[color={1}]+20[/color] Melee Skill",
	Tooltip12 = "[color={1}]+12[/color] Melee Defense",
	Tooltip13 = "[color={1}]-12[/color] Ranged Defense",
	Tooltip14 = "[color={1}]-25[/color] Initiative",
};

// mod_nggh\hooks\skills\effects\swallowed_whole_effect.nut
::Nggh_MagicConcept.Strings.swallowed_whole_effect <- {
	Text = "This character has devoured [color={1}]{2}[/color], holding said victim like a hostage in their belly.",
	Tooltip1 = "[color={1}]+25%[/color] Resolve",
	Tooltip2 = "[color={1}]-15%[/color] Damage Taken",
	Tooltip3 = "Sapping hitpoints and armor from devoured victim every round",
};

// mod_nggh\hooks\skills\perks\perk_legend_unburdened.nut
::Nggh_MagicConcept.Strings.perk_legend_unburdened <- {
	Tooltip = "Only receive [color={1}]{2}%[/color] of any damage to hitpoints from attacks",
};

// mod_nggh\hooks\skills\perks\perk_nine_lives.nut
::Nggh_MagicConcept.Strings.perk_nine_lives <- {
	Text1 = "%s (%i life left)",
	Text2 = "%s (%i lives left)",
	Tooltip = "Extra life left: [color={1}]{2}[/color]",
};

// mod_nggh\hooks\skills\racial\alp_racial.nut
::Nggh_MagicConcept.Strings.alp_racial <- {
	Name = "Partly Exist In Dreams",
	Description = "Has strong resistance against ranged or piercing attacks due to part of its real body only existing in a dream. It has the habbit to haunt and stalk its prey.",
	Tooltip1 = "[color={1}]-15%[/color] Melee Damage",
	Tooltip2 = "[color={1}]-15%[/color] Ranged Damage",
	Tooltip3 = "Is [color={1}]resistant[/color] against piercing or ranged damage",
	Tooltip4 = "Is [color={1}]vulnerable[/color] against fire damage",
	Tooltip5 = "Causes allied \'Alps\' to teleport after taking damage",
};

// mod_nggh\hooks\skills\racial\champion_racial.nut
::Nggh_MagicConcept.Strings.champion_racial <- {
	Description = "The toughest among the strongest. Who dares to challenge those like them?",
	Tooltip1 = "[color={1}]+{2}%[/color] Hitpoints",
	Tooltip2 = "[color={1}]+{2}%[/color] Attack Damage",
	Tooltip3 = "[color={1}]+{2}%[/color] Initiative",
	Tooltip4 = "[color={1}]+{2}%[/color] Melee Skill",
	Tooltip5 = "[color={1}]+{2}%[/color] Ranged Skill",
	Tooltip6 = "[color={1}]+{2}%[/color] Melee Defense",
	Tooltip7 = "[color={1}]+{2}%[/color] Ranged Defense",
	Tooltip8 = "[color={1}]+{2}%[/color] Resolve",
	Tooltip9 = "[color={1}]+{2}%[/color] Max Fatigue",
};

// mod_nggh\hooks\skills\racial\ghost_racial.nut
::Nggh_MagicConcept.Strings.ghost_racial <- {
	Description = "This character doesn\'t have an actual body or a definite form. Making it extremely hard to land on a hit.",
};

// mod_nggh\hooks\skills\racial\goblin_ambusher_racial.nut
::Nggh_MagicConcept.Strings.goblin_ambusher_racial <- {
	Name = "Poisonous Weapon",
	Description = "Goblins love using poison to weaken their prey and enemy. Instead of killing its victim, this poison will instead slow them down, prevent them from getting away.",
	Tooltip = "Has a [color={1}]{2}%[/color] to inflicts [color={3}]Goblin Poisoned[/color] effect on each weapon attack",
};

// mod_nggh\hooks\skills\racial\goblin_shaman_racial.nut
::Nggh_MagicConcept.Strings.goblin_shaman_racial <- {
	Name = "Take the Initiative",
	Description = "Has a higher chance to act first at the start of each battle.",
	Tooltip = "During the first round, [color={1}]+100[/color] Initiative to Turn Order",
};

// mod_nggh\hooks\skills\racial\legend_bog_unhold_racial.nut
::Nggh_MagicConcept.Strings.legend_bog_unhold_racial <- {
	Name = "Bog Unhold Regeneration",
	Description = "Unholds have unbelievable regeneration that no other creature can match. It can easily regrow a missing limb within hours. This unhold has the stink of the swamp.",
	Tooltip1 = "Regenerates [color={1}]{2}%[/color] of max health each turn",
	Tooltip2 = "Being inflicted by [color={1}]Poisoned[/color] effect can no longer stop health regeneration",
	Log = "{1} heals for {2} points",
};

// mod_nggh\hooks\skills\racial\legend_greenwood_schrat_racial.nut
::Nggh_MagicConcept.Strings.legend_greenwood_schrat_racial <- {
	Name = "Living Heartwood",
	Description = "As guardians of the forest, a Heartwood Schrat has an incredibly resilient body that no other wood can match. Any part of its broken body part could grow into a living schrat too.",
	Tooltip1 = "Takes [color={1}]{2}%[/color] less damage if is equipped with a shield",
	Tooltip2 = "Has a [color={1}]{2}%[/color] to spawn a \'Greenwood Sapling\' after taking at least [color={3}]{4}[/color] hitpoint damage",
	Tooltip3 = "Is [color={1}]resistant[/color] against ranged or piercing Damage",
};

// mod_nggh\hooks\skills\racial\legend_redback_spider_racial.nut
::Nggh_MagicConcept.Strings.legend_redback_spider_racial <- {
	Name = "Redback Venom",
	Description = "An even more dangerous giant spider to play with. Its venom is the deadliest and capable of causing paralysis.",
	Tooltip1 = "Has an extremely potent venom",
	Tooltip2 = "Has a [color={1}]{2}%[/color] chance to stun on hit",
	Tooltip3 = "Inflicts [color={1}]100%[/color] more direct damage against targets that are [color={2}]Trapped[/color] in Web, Net, Vines",
	Log1 = "{1} is poisoned",
	Log2 = "{1} is stunned",
};

// mod_nggh\hooks\skills\racial\legend_rock_unhold_racial.nut
::Nggh_MagicConcept.Strings.legend_rock_unhold_racial <- {
	Name = "Rock Unhold Regeneration",
	Description = "Unholds have unbelievable regeneration that no other creature can match. It can easily regrow a missing limb within hours. This one has an especially resilient skin like a set of armor.",
	Tooltip1 = "Regenerates [color={1}]{2}%[/color] of max armor per turn",
	Tooltip2 = "Regenerates [color={1}]{2}%[/color] of max health per turn",
	Tooltip3 = "Health regeneration is stopped while being under the effect of [color={1}]Poisoned[/color]",
	Tooltip4 = "Is [color={1}]resistant[/color] against piercing, cutting or burning damage",
	Tooltip5 = "Is [color={1}]vulnerable[/color] against blunt damage",
	Log1 = "{1} regenerated {2} points of body armor",
	Log2 = "{1} regenerated {2} points of head armor",
};

// mod_nggh\hooks\skills\racial\legend_werewolf_racial.nut
::Nggh_MagicConcept.Strings.legend_werewolf_racial <- {
	Description = "Gain additional damage based on your loss health.",
	Tooltip = "[color={1}]+{2}[/color] Attack Damage",
};

// mod_nggh\hooks\skills\racial\lindwurm_racial.nut
::Nggh_MagicConcept.Strings.lindwurm_racial <- {
	Name = "Acidic Blood",
	Description = "This beast has one of the most dangerous blood, it can easily dissolve most kinds of armor.",
	Tooltip = "Splashes acidic blood on melee attacker",
};

// mod_nggh\hooks\skills\racial\schrat_racial.nut
::Nggh_MagicConcept.Strings.schrat_racial <- {
	Name = "Living Wood",
	Description = "As guardians of the forest, a Schrat has an incredibly resilient wooden body. Any part of its broken body part could grow into a living schrat too.",
	Tooltip1 = "Takes [color={1}]{2}%[/color] less damage if has a shield equipped",
	Tooltip2 = "Has a [color={1}]{2}%[/color] to spawn a Sapling after taking at least [color={3}]{4}[/color] hitpoint damage",
	Tooltip3 = "Is [color={1}]resistant[/color] against ranged or piercing Damage",
	Tooltip4 = "[color={1}]Vulnerable[/color] against Fire Damage",
};

// mod_nggh\hooks\skills\racial\serpent_racial.nut
::Nggh_MagicConcept.Strings.serpent_racial <- {
	Name = "Tough Scales",
	Description = "Serpents have tough scales that protect them from high heat and can also deflect firearm shots, making them quite resistant to those kinds of attack.",
	Tooltip1 = "While engaging in melee, [color={1}]+15[/color] Initiative to Turn Order",
	Tooltip2 = "Takes [color={1}]33%[/color] less burning damage",
};

// mod_nggh\hooks\skills\racial\skeleton_racial.nut
::Nggh_MagicConcept.Strings.skeleton_racial <- {
	Name = "Resistant against Ranged Attacks",
	Description = "Piercing or Ranged attacks are not very effective against this character.",
	Tooltip1 = "Is [color={1}]resistant[/color] against piercing, burning or ranged Damage",
	Tooltip2 = "Takes [color={1}]25%[/color] less damage to Hitpoints",
};

// mod_nggh\hooks\skills\racial\spider_racial.nut
::Nggh_MagicConcept.Strings.spider_racial <- {
	Name = "Webknecht Venom",
	Description = "A giant spider is dangerous to play with, especially when it has deadly venom.",
	Tooltip1 = "Inflicts [color={1}]{2}[/color] poison damage per turn, for {3} turns",
	Tooltip2 = "Inflicts [color={1}]100%[/color] more direct damage against targets that are [color={2}]Trapped[/color] in Web, Net, Vines",
	Log = "{1} is poisoned",
};

// mod_nggh\hooks\skills\racial\trickster_god_racial.nut
::Nggh_MagicConcept.Strings.trickster_god_racial <- {
	Name = "Godly Regeneration",
	Description = "Such unimaginable scene unfolds before your eyes. Is this regeneration?",
	Tooltip = "Regenerates [color={1}]6%[/color] of max health per turn",
};

// mod_nggh\hooks\skills\racial\unhold_racial.nut
::Nggh_MagicConcept.Strings.unhold_racial <- {
	Name = "Unhold Regeneration",
	Description = "Unholds have unbelievable regeneration that no other creature can match. It can easily regrow a missing limb within hours.",
	Tooltip1 = "Regenerates [color={1}]{2}%[/color] of max health per turn",
	Tooltip2 = "Health regeneration is stopped while being under the effect of [color={1}]Poisoned[/color]",
	Log = "{1} heals for {2} points",
};

// mod_nggh\hooks\skills\traits\legend_charming_trait.nut
::Nggh_MagicConcept.Strings.legend_charming_trait <- {
	Tooltip = "Has a [color={1}]+{2}%[/color] chance to successfully charm a target",
};

// mod_nggh\hooks\skills\traits\legend_seductive_trait.nut
::Nggh_MagicConcept.Strings.legend_seductive_trait <- {
	Tooltip = "Has a [color={1}]+{2}%[/color] chance to successfully charm a target",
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
	Tooltip1 = "Your roster: [color={1}]{2}[/color]/[color={3}]{4}[/color]",
	Tooltip2 = "Webknecht Eggs have joined the {1}",
	Tooltip3 = "A Webknecht has joined the {1} ({2})",
	Text5 = "[img]gfx/ui/events/event_110.png[/img]%guide% seems to know this forest, it's behavior suggesting you follow it. As %guide% stops, you can tell this place must be one of the darkest places in the forest. You can see in the dark distance giant spiders the same as %guide% scuttling all over the place. They don't come at you as if somehow recognizing you as one of their own. While most of them act like you don't even exist a few would seem to follow %guide%. They seem willing to join your company.",
};

// scripts\events\events\nggh_mod_hexe_origin_ritual_event.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_ritual_event <- {
	Title = "At some place...",
	Text1 = "A price i have to pay.",
	Tooltip1 = "You sacrifice [color={1}]{2}[/color] Crowns",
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
	Tooltip7 = "[color={1}]--- Demanded Offerings ---[/color]",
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
	Tooltip5 = "{1} gains [color={2}]250[/color] XP",
	Text33 = "Love it",
	Text34 = "I just pat someone",
	Text35 = "Please tell me more!",
	Text36 = "How wise you\'re!",
	Text37 = "%SPEECH_START%{1}%SPEECH_OFF% | ",
	Text38 = "Someone asked for my wisdom",
	Tooltip6 = "{1} gains [color={2}]+5[/color] Resolve",
	Option_text1 = "You\'re welcome Luft",
	Text39 = "Have a good meal",
	Tooltip7 = "{1} gains [color={2}]+5[/color] Fatigue",
	Tooltip8 = "{1} gains [color={2}]+3[/color] Melee Skill",
	Tooltip9 = "{1} gains [color={2}]+5[/color] Ranged Skill",
	Tooltip10 = "{1} gains [color={2}]+3[/color] Ranged Defense",
	Tooltip11 = "{1} gains [color={2}]+5[/color] Initiative",
	Tooltip12 = "{1} gains [color={2}]+3[/color] Resolve",
	Tooltip13 = "{1} gains [color={2}]+5[/color] Hitpoints",
	Tooltip14 = "{1} gains [color={2}]+2[/color] Resolve",
	Tooltip15 = "{1} gains [color={2}]+7[/color] Fatigue",
	Option_text2 = "It\'s rat meat",
	Tooltip16 = "{1} gains [color={2}]+2[/color] Hitpoints",
	Tooltip17 = "{1} gains [color={2}]+2[/color] Fatigue",
	Tooltip18 = "{1} gains [color={2}]+2[/color] Initiative",
	Tooltip19 = "{1} gains [color={2}]+2[/color] Melee Skill",
	Tooltip20 = "{1} gains [color={2}]+2[/color] Ranged Skill",
	Tooltip21 = "{1} gains [color={2}]+2[/color] Melee Defense",
	Tooltip22 = "{1} gains [color={2}]+2[/color] Ranged Defense",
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
};

// scripts\items\accessory\named\nggh_mod_named_accessory.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_accessory <- {
	Tooltip1 = "[color={1}]+{2}%[/color] Damage to Hitpoints",
	Tooltip2 = "[color={1}]+{2}%[/color] Damage to Armor",
	Tooltip3 = "[color={1}]+{2}[/color] Initiative",
	Tooltip4 = "[color={1}]+{2}[/color] Resolve",
	Text = "{1}\'s {2}",
	Name = "{1}\'s {2}",
};

// scripts\items\accessory\named\nggh_mod_named_alp_trophy_item.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_alp_trophy_item <- {
	Name = "Alp Trophy Necklace",
	DefaultName = "Trophy Necklace",
	Description = "This necklace fashioned from trophies taken of the most powerful Alp declares the one wearing it a veteran of battle against supernatural nocturnal predators, and not easily daunted.",
	Tooltip = "[color={1}]+{2}[/color] Resolve at morale checks against fear, panic or mind control effects.",
};

// scripts\items\accessory\named\nggh_mod_named_ghoul_trophy_item.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_ghoul_trophy_item <- {
	Name = "Nachzehrer Trophy Necklace",
	DefaultName = "Trophy Necklace",
	Description = "This necklace fashioned from trophies taken of the strongest Nachzehrer declares the one wearing it a veteran of battle against feral beasts, and not easily daunted.",
	Tooltip = "Reduces the Resolve of any opponent engaged in melee by [color={1}]-3[/color]",
};

// scripts\items\accessory\nggh_mod_accessory_spider.nut
::Nggh_MagicConcept.Strings.nggh_mod_accessory_spider <- {
	Name = "Webknecht",
	Description = "A Spider, that\'s all.",
	Tooltip = "Priceless",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_armor_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_armor_upgrade <- {
	Text = "{1}\'s {2}",
	Name = "{1}\'s {2}",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_bone_platings_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_bone_platings_upgrade <- {
	DefaultName = "Bone Plating",
	Description = "Crafted from strong but surprisingly light bones, these ornate platings make for an ablative armor to be worn ontop of regular armor.",
	ArmorDescription = "A layer of ornate bone plates is attached to this armor.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "[color={1}]{2}[/color] Maximum Fatigue",
	Text1 = "up to [color={1}]{2}[/color] hits",
	Text2 = "[color={1}]1[/color] hit",
	Tooltip3 = "Can Completely absorbs {1} of every combat encounter which doesn\'t ignore armor",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_direwolf_pelt_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_direwolf_pelt_upgrade <- {
	DefaultName = "Pelt Mantle",
	Description = "Pelts taken from ferocious direwolves, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this can turn one into an imposing figure.",
	ArmorDescription = "A mantle of direwolf pelts has been attached to this armor, which transforms the wearer into an imposing figure.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "Reduces the Resolve of any opponent engaged in melee by [color={1}]-{2}[/color]",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_horn_plate_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_horn_plate_upgrade <- {
	DefaultName = "Horn Plate",
	Description = "These segments of horn plate are made from one of the hardest yet flexible materials nature has to offer. Worn over common armor, they can help to deflect incoming blows.",
	ArmorDescription = "Segments of horn plate provide additional protection.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "Reduces any melee damage to the body by [color={1}]-{2}%[/color]",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_hyena_fur_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_upgrade <- {
	DefaultName = "Fur Mantle",
	Description = "Furs taken from ferocious hyenas, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this bolsters one\'s drive to action.",
	ArmorDescription = "A mantle of hyena furs has been attached to this armor, which bolsters the wearer\'s drive to action.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "[color={1}]+{2}[/color] Initiative",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_light_padding_replacement_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_light_padding_replacement_upgrade <- {
	DefaultName = "Silk Padding",
	Description = "Crafted from exotic materials, this replacement padding can provide the same amount of protection as regular padding at less weight.",
	ArmorDescription = "This armor has its padding replaced by a lighter but no less durable one.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "Reduces an armor\'s penalty to Maximum Fatigue by [color={1}]{2}%[/color]",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_lindwurm_scales_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_lindwurm_scales_upgrade <- {
	DefaultName = "Scale Cloak",
	Description = "A cloak made out of the scales of a Lindwurm. Not only is it a rare and impressive trophy, it also offers additional protection and is untouchable by corroding Lindwurm blood.",
	ArmorDescription = "A cloak made out of Lindwurm scales is worn over this armor for additional protection, including from the corrosive effects of Lindwurm blood.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "[color={1}]{2}[/color] Maximum Fatigue",
	Tooltip3 = "Unaffected by acidic Lindwurm blood",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_redback_cloak_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_redback_cloak_upgrade <- {
	DefaultName = "Silk Cloak",
	Description = "This flowing cloak is made from spider web, and offers excellent protection against ranged attacks.",
	ArmorDescription = "A cloak of spider silk offers extra protection",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "Reduces any ranged damage to the body by [color={1}]-{2}%[/color]",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_serpent_skin_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_upgrade <- {
	DefaultName = "Skin Mantle",
	Description = "A mantle crafted from the thin and shimmering scales of desert serpents, especially resistant to heat and flames.",
	ArmorDescription = "A mantle of serpent skin has been attached to this armor, which makes it more resistant to heat and flames.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "[color={1}]{2}[/color] Maximum Fatigue",
	Tooltip3 = "Reduces damage from fire and firearms by [color={1}]33%[/color]",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_stollwurm_scales_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_upgrade <- {
	DefaultName = "Scale Cloak",
	Description = "A cloak made out of the scales of a Stollwurm. Not only is it a rare and impressive trophy, it also offers additional protection",
	ArmorDescription = "A cloak made out of Stollwurm scales is worn over this armor for additional protection.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "[color={1}]{2}[/color] Maximum Fatigue",
	Tooltip3 = "Immune to stun, knockback and grab, and acid",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_unhold_fur_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_unhold_fur_upgrade <- {
	Name = "Unhold Fur Cloak",
	Description = "A thick cloak made out of a Frost Unhold\'s majestic white fur. Can be worn atop any armor to make the wearer more resilient against ranged weapons.",
	ArmorDescription = "A cloak of thick white fur has been attached to this armor to make it more resilient against ranged weapons.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "Reduces any ranged damage to the body by [color={1}]-{2}%[/color]",
};

// scripts\items\armor_upgrades\named\nggh_mod_named_white_wolf_pelt_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_upgrade <- {
	DefaultName = "Pelt Mantle",
	Description = "A pelt taken from a white wolf, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this can turn one into an imposing figure.",
	ArmorDescription = "A mantle of the white wolf has been attached to this armor, which transforms the wearer into an imposing figure.",
	Tooltip1 = "[color={1}]+{2}[/color] Durability",
	Tooltip2 = "Reduces the Resolve of any opponent engaged in melee by [color={1}]-{2}[/color]",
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
	Tooltip = "Reduces the Resolve of any opponent engaged in melee by [color={1}]-{2}[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_horn_plate_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_horn_plate_legend_upgrade <- {
	DefaultName = "Horn Plate",
	Name1 = "Horn Plate",
	Description = "These segments of horn plate are made from one of the hardest yet flexible materials nature has to offer. Worn over common armor, they can help to deflect incoming blows.",
	ArmorDescription = "Segments of horn plate provide additional protection.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces any melee damage to the body by [color={1}]-{2}%[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_hyena_fur_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_legend_upgrade <- {
	DefaultName = "Fur Mantle",
	Name1 = "Hyena Fur Mantle",
	Description = "Furs taken from ferocious hyenas, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this bolsters one\'s drive to action.",
	ArmorDescription = "A mantle of hyena furs has been attached to this armor, which bolsters the wearer\'s drive to action.",
	Name2 = "{1}\'s {2}",
	Tooltip = "[color={1}]+{2}[/color] Initiative",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_light_padding_replacement_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_light_padding_replacement_legend_upgrade <- {
	DefaultName = "Silk Padding",
	Name1 = "Light Padding Replacement",
	Description = "Crafted from exotic materials, this replacement padding can provide the same amount of protection as regular padding at less weight.",
	ArmorDescription = "This armor has its padding replaced by a lighter but no less durable one.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces an armor\'s penalty to Maximum Fatigue by [color={1}]{2}%[/color]",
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
	Tooltip = "Reduces damage from fire and firearms by [color={1}]33%[/color]",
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
	Tooltip = "Reduces any ranged damage to the body by [color={1}]-{2}%[/color]",
};

// scripts\items\legend_armor\armor_upgrades\nggh_mod_named_white_wolf_pelt_legend_upgrade.nut
::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade <- {
	DefaultName = "Pelt Mantle",
	Name1 = "White Wolf Pelt Mantle",
	Description = "A pelt taken from a white wolf, cured and sewn together to be worn as a beast hunter\'s trophy around the neck. Donning the skin of a beast like this can turn one into an imposing figure.",
	ArmorDescription = "A mantle of the white wolf has been attached to this armor, which transforms the wearer into an imposing figure.",
	Name2 = "{1}\'s {2}",
	Tooltip = "Reduces the Resolve of any opponent engaged in melee by [color={1}]-{2}[/color]",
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
	Tooltip1 = "[color={1}]+25[/color] Resolve at morale checks against fear, panic or mind control effects.",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Grants [color={1}]{2}[/color] perk",
};

// scripts\items\legend_armor\greenskins\nggh_mod_goblin_skirmisher_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_skirmisher_armor <- {
	Name = "Goblin Camouflage Outfit",
	Description = "A simple leather cloth that was fashioned to look like bushes.",
	Tooltip1 = "[color={1}]+5[/color] Ranged Defense",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "[color={1}]+5[/color] Ranged Skill",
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
	Tooltip3 = "Cannot be reduced to [color={1}]{2}[/color] morale, only [color={3}]{4}[/color]",
};

// scripts\items\legend_armor\greenskins\nggh_mod_orc_berserker_medium_armor.nut
::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_medium_armor <- {
	Name = "Bone Armor",
	Description = "An armor made out of the bone of whatever thing it is. A valuable item to show its owner standing in the horde.",
	Tooltip1 = "[color={1}]+50[/color] Resolve",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Cannot be reduced to [color={1}]{2}[/color] morale, only [color={3}]{4}[/color]",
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
	Tooltip = "[color={1}]+10%[/color] Resolve",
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
	Tooltip = "This item has the power of the rune sigil of Repulsion:\n[color={1}]50%[/color] to knock back your attacker. [color={2}]Immune[/color] to knockbacks and grabs.",
};

// scripts\items\legend_armor\runes\nggh_mod_rune_thorns.nut
::Nggh_MagicConcept.Strings.nggh_mod_rune_thorns <- {
	Name = "Armor Rune Sigil: Thorns",
	Description = "An inscribed rock that can be attached to a character\'s armor.",
	ArmorDescription = "Includes An inscribed rock that can punish those put a dent to your armor.",
	Tooltip = "This item has the power of the rune sigil of Thorns:\n[color={1}]+25%[/color] Damage taken to armor.\nReflect [color={2}]35[/color]-[color={3}]65%[/color] Damage taken to armor back to the attacker.",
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
	Tooltip1 = "[color={1}]+25[/color] Resolve at morale checks against fear, panic or mind control effects.",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "Grants [color={1}]{2}[/color] perk",
};

// scripts\items\legend_helmets\greenskins\nggh_mod_goblin_skirmisher_helmet.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_skirmisher_helmet <- {
	Name = "Camouflage Hood",
	Description = "A hood that was made to help the wearer disguise as a bush.",
	Tooltip1 = "[color={1}]+5[/color] Ranged Defense",
	Tooltip2 = "[u][size=14]Set effect[/size][/u]",
	Tooltip3 = "[color={1}]+5[/color] Ranged Skill",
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
	Tooltip3 = "Cannot be reduced to [color={1}]{2}[/color] morale, only [color={3}]{4}[/color]",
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
	Tooltip = "This item has the power of the rune sigil of Night Vision:\nNot affected by [color={1}]Nighttime[/color] effect.",
};

// scripts\items\legend_helmets\runes\nggh_mod_rune_shielding.nut
::Nggh_MagicConcept.Strings.nggh_mod_rune_shielding <- {
	Name = "Helmet Rune Sigil: Shielding",
	Description = "An inscribed rock that can be attached to a character\'s helmet.",
	ArmorDescription = "Includes An inscribed rock that grants an invisible protective barrier around you.",
	Tooltip = "This item has the power of the rune sigil of Shielding:\nGrant a [color={1}]Protective Barrier[/color].",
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
	Tooltip = "Takes [color={1}]33%[/color] less damage from piercing attacks.",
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
	Description = "Summon hellfire to bring out the agony from your foe, using the juicy nightmarish cry to fuel the inferno.",
	Tooltip1 = "Brings hellfire to the earth",
	Tooltip2 = "The inferno of nightmare, burns everything dare to go near it. Created by {1}",
};

// scripts\skills\actives\nggh_mod_alp_shadow_teleport_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_alp_shadow_teleport_skill <- {
	Name = "Shadow Blink",
	Description = "Moves between shadows.",
	Tooltip = "Can only be used when your AP bar is full",
};

// scripts\skills\actives\nggh_mod_alp_teleport_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_alp_teleport_skill <- {
	Name = "Fade",
	Description = "Fading out your physical body and reappear at some other place.",
	Tooltip = "Builds up [color={1}]33%[/color] more fatigue due to daytime",
};

// scripts\skills\actives\nggh_mod_auto_mode_alp_teleport.nut
::Nggh_MagicConcept.Strings.nggh_mod_auto_mode_alp_teleport <- {
	Name = "Auto-Teleportation",
	Description = "the ability to teleport when you or an allied alp gets hit.",
};

// scripts\skills\actives\nggh_mod_banshee_scream.nut
::Nggh_MagicConcept.Strings.nggh_mod_banshee_scream <- {
	Name = "Banshee Scream",
	Description = "Blare out a piercing, unworldly sound that is more than likely to distress or even damage the mind of anyone unfortunate enough to hear it.",
	KilledString = "Frightened to death",
	Tooltip1 = "Inflicts [color={1}]{2}[/color] - [color={3}]{4}[/color] damage that ignores armor",
	Tooltip2 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip3 = "Damage is reduced by target\'s [color={1}]Resolve[/color]",
	Tooltip4 = "Has a chance to inflict [color={1}]Horrified[/color] effect",
	Log1 = "{1} uses Banshee Scream",
	Log2 = "{1} is horrified",
};

// scripts\skills\actives\nggh_mod_call_lightning_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_call_lightning_skill <- {
	Name = "Call Lightning",
	Description = "Call down bolts of lightning randomly within four tiles.",
	Tooltip1 = "Inflicts [color={1}]25[/color] - [color={2}]50[/color] damage that ignores armor",
	Tooltip2 = "Each enemy within [color={1}]{2}[/color] tiles radius has a [color={3}]15%[/color] chance to be struck by lightning",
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
	Description = "Fire! Let your enemies have a taste of you little toy. Can not be used while engaged in melee.",
	KilledString = "Blown to bits",
	Tooltip1 = "Has a range from [color={1}]{2}[/color] to [color={3}]{4}[/color] tiles on even ground",
	Tooltip2 = "Shots can easily go astray and hit other tiles",
	Tooltip3 = "A [color={1}]loaded Mortar[/color] is nearby",
	Tooltip4 = "[color={1}]Needs to reload your mortar[/color]",
	Tooltip5 = "[color={1}]Can not be used because this character is engaged in melee[/color]",
	Log1 = "{1} fires a shell high in the air",
	Log2 = "A mortar shell impacts on the battlefield",
};

// scripts\skills\actives\nggh_mod_fling_back.nut
::Nggh_MagicConcept.Strings.nggh_mod_fling_back <- {
	Name = "Fling Back",
	Description = "Grab a target and throw to a side in order to move forward, deal fall damage to said target.",
	Tooltip1 = "[color={1}]Throws[/color] away an enemy and [color={2}]Steps Forward[/color]",
	Tooltip2 = "Deal [color={1}]Fall Damage[/color] depending on the [color={2}]Height[/color]",
	Log = "{1} flings back {2}",
};

// scripts\skills\actives\nggh_mod_frenzy_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill <- {
	Name = "Frenzy",
	Description = "Enters a state of frenzines. Becomes reckless but gains fearsome physical strength, enough to rip a human in half. Suffers an aftermath effect when the frenziness wears off.",
	Tooltip1 = "[color={1}]+15%[/color] Attack Damage",
	Tooltip2 = "[color={1}]+15%[/color] Melee Skill",
	Tooltip3 = "[color={1}]+50%[/color] Initiative",
	Tooltip4 = "[color={1}]-50%[/color] Melee Defense",
	Tooltip5 = "All skills cost [color={1}]1[/color] less AP",
	Tooltip6 = "Can applied additional [color={1}]Overwhelmed[/color] effect on target",
	Tooltip7 = "Becomes immune to knocked back or grab",
	Tooltip8 = "Becomes immune to stun",
};

// scripts\skills\actives\nggh_mod_geomancy_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_geomancy_skill <- {
	Name = "Geomancy",
	Description = "Change the terrain height of a tile of your choice for 2 turns, all thanks to the power of \'The Black Book\'.",
	Tooltip1 = "Raise a low level tile to the highest level and vice versa",
	Tooltip2 = "[color={1}]Can only be used after {2} turn(s)[/color]",
	Log1 = "{1} commands the earth!",
	Log2 = "The earth moves again",
};

// scripts\skills\actives\nggh_mod_ghost_depossess.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_depossess <- {
	Name = "Depossess",
	Description = "Get out of your victim body.",
};

// scripts\skills\actives\nggh_mod_ghost_phase_through.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_phase_through <- {
	Name = "Phase Through",
	Description = "Flying in a straight line, passing through any living being in your way while dealing small damage to said victim. May cause distraction.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Deal damage to any entity you have passed through",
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
	Description = "Take control of a living creature by possessing its body. Stunning attack or lucky strike might banish you out of possessed victim. Also beware of holy flame and blessed water.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Your target must have fleeing morale",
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
	Description = "Grabs a target and smacks that target to the side 3 times, dealing consistent damage and may stun said target.",
	Tooltip1 = "Has [color={1}]+15%[/color] chance to hit. ",
	Tooltip2 = "[color={1}]Stunned[/color] target can never escape your grab",
	Tooltip3 = "A [color={1}]3[/color] hits smacking combo",
	Tooltip4 = "Deals [color={1}]Fall Damage[/color] depending on the [color={2}]Height[/color]",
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
	Tooltip = "Has a range of [color={1}]{2}[/color] tiles",
	Log = "{1} uses Horrific Scream",
};

// scripts\skills\actives\nggh_mod_intimidate_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_intimidate_skill <- {
	Name = "Intimidate",
	Description = "Frighten foes with your fierce appearance, make they hesitate to act and more likely to miss their attacks or being scared. ",
	Tooltip1 = "Applies [color={1}]Intimidated[/color] effect to any enemy within [color={2}]{3}[/color] tiles radius",
	Tooltip2 = "Causes a [color={1}]Morale Check[/color] to any enemy within [color={2}]{3}[/color] tiles radius",
	Log = "{1} uses {2}",
};

// scripts\skills\actives\nggh_mod_kraken_autopilot_mode.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_autopilot_mode <- {
	Name = "Autopilot",
	Description = "the autopilot mode of your tentacles.",
};

// scripts\skills\actives\nggh_mod_kraken_bite_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_bite_skill <- {
	Name = "Bite",
	Description = "A bite that can cover the distance of 2 tiles and can be used from behind the frontline, outside the range of most melee weapons, and can tear bleeding wounds if not stopped by armor.",
	KilledString = "Mangled",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Inflicts additional [color={1}]{2}[/color] bleeding damage over time if not stopped by armor",
};

// scripts\skills\actives\nggh_mod_kraken_change_tentacle_mode_all.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_change_tentacle_mode_all <- {
	Name = "Change Tentacle Mode (All)",
	Description = "Switching between the Ensnaring and Attacking modes of all tentacles on the map.",
};

// scripts\skills\actives\nggh_mod_kraken_change_tentacle_mode_single.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_change_tentacle_mode_single <- {
	Name = "Change Tentacle Mode",
	Description = "Switching between the Ensnaring and Attacking modes of a targeted tentacle on the map.",
};

// scripts\skills\actives\nggh_mod_kraken_command_release_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_release_skill <- {
	Name = "Release Prey",
	Description = "Release an ensnared prey.",
};

// scripts\skills\actives\nggh_mod_kraken_command_squeeze_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_squeeze_skill <- {
	Name = "Squeeze Prey",
	Description = "Tighten your grip, squeeze out the life of your poor prey.",
	Tooltip1 = "Inflicts [color={1}]{2}[/color] - [color={3}]{4}[/color] damage to hitpoints, of which [color={5}]0[/color] - [color={6}]{7}[/color] can ignore armor",
	Tooltip2 = "Inflicts [color={1}]{2}[/color] - [color={3}]{4}[/color] damage to armor",
	Tooltip3 = "Affects all ensnared targets",
};

// scripts\skills\actives\nggh_mod_kraken_devour_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_devour_skill <- {
	Name = "Devour",
	Description = "Hmm fresh meal to my mouth",
	KilledString = "Devoured",
	Tooltip1 = "[color={1}]Instantly Kills[/color] any non-boss target",
	Tooltip2 = "Need [color={1}]{2}[/color] turn(s) to fully digest this meal",
	Log1 = "{1} can\'t be devoured",
	Log2 = "{1} devours {2}",
};

// scripts\skills\actives\nggh_mod_kraken_enrage_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_enrage_skill <- {
	Name = "Enrage",
	Description = "Enters a state of aggression, become more and more ferocious.",
	Tooltip = "Become [color={1}]Enraged[/color]",
	Log = "{1} becomes enraged",
};

// scripts\skills\actives\nggh_mod_kraken_ensnare_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_ensnare_skill <- {
	Name = "Ensnare",
	Description = "Binding your frey with an unbearable grip and then slowy drag it to your mouth.",
	Tooltip1 = "Inflicts [color={1}]{2}[/color] - [color={3}]{4}[/color] damage to hitpoints, of which [color={5}]0[/color] - [color={6}]{7}[/color] can ignore armor",
	Tooltip2 = "Inflicts [color={1}]{2}[/color] - [color={3}]{4}[/color] damage to armor",
	Tooltip3 = "Has a range of [color={1}]{2}[/color] tiles",
};

// scripts\skills\actives\nggh_mod_kraken_move_ensnared_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_move_ensnared_skill <- {
	Name = "Drag",
	Log = "{1} is dragged towards certain death",
};

// scripts\skills\actives\nggh_mod_kraken_move_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_move_skill <- {
	Name = "Move Tentacle",
	Description = "Move your tentacle to your desire tile.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Instant movement",
	Log = "{1} moves",
};

// scripts\skills\actives\nggh_mod_kraken_preferred_tentacle_mode.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_preferred_tentacle_mode <- {
	Name = "Preferred Mode",
	Text = "Allows you to determine what behaviour your newly spawned tentacles should prioritize while autopilot is enabled. [color={1}]Does not affect already existing tentacles[/color]",
	Tooltip1 = "Spawned tentacle will be in [color={1}]Ensnaring[/color] mode",
	Tooltip2 = "Spawned tentacle will be in [color={1}]Attacking[/color] mode",
};

// scripts\skills\actives\nggh_mod_kraken_spawn_tentacle_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_spawn_tentacle_skill <- {
	Name = "Regrow Tentacle",
	Description = "Instantly regrow your tentacle to hunt for prey.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Current tentacle(s): [color={1}]{2}[/color]",
};

// scripts\skills\actives\nggh_mod_kraken_swing_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_kraken_swing_skill <- {
	Name = "Sweep",
	Description = "Swinging your tentacle in a wide arc that hits three adjacent tiles in counter-clockwise order. Be careful around your own allies unless you want to relieve your payroll!",
	Tooltip1 = "Can hit up to 3 targets",
	Tooltip2 = "Has [color={1}]-10%[/color] chance to hit",
};

// scripts\skills\actives\nggh_mod_lightning_storm_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_lightning_storm_skill <- {
	Name = "Lightning Strike",
	Description = "Call down the wrath of \'The Black Book\', turning your enemy into burnt meat while leaving your allies unharmed.",
	KilledString = "Electrocuted",
	Tooltip1 = "Call down lightning strikes in a straight line across the map",
	Tooltip2 = "The line general direction is changed each time",
	Tooltip3 = "[color={1}]Can be used again after {2} turn(s)[/color]",
	Log1 = "{1} summons lightning",
	Log2 = "Lightning strikes the battlefield",
};

// scripts\skills\actives\nggh_mod_load_mortar.nut
::Nggh_MagicConcept.Strings.nggh_mod_load_mortar <- {
	Name = "Load Mortar",
	Description = "Ready another shot to be fired. Can not be used while engaged in melee.",
	Tooltip1 = "Has enough supples for [color={1}]{2}[/color] shots",
	Tooltip2 = "[color={1}]Out of ammo supplies[/color]",
	Tooltip3 = "[color={1}]Can not be used because this character is engaged in melee[/color]",
};

// scripts\skills\actives\nggh_mod_manning_siege_weapon_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_manning_siege_weapon_skill <- {
	Name = "Manning Siege Weapon",
	Description = "Operating a siege weapon near you.",
	Tooltip = "Manning a [color={1}]Siege weapon[/color]",
	Log = "{1} is manning {2}",
};

// scripts\skills\actives\nggh_mod_mind_break_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_mind_break_skill <- {
	Name = "Mind Break",
	Description = "Slowly breaking the mental health of your prey with an unseen sinister force. No perverted stuffs here!",
	KilledString = "Mind Broken",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Inflicts [color={1}]Mind Broken[/color] effect which lowers the target Resolve",
	Log = "{1} doesn\'t feel anything",
};

// scripts\skills\actives\nggh_mod_mounted_charge.nut
::Nggh_MagicConcept.Strings.nggh_mod_mounted_charge <- {
	Name = "Mounted Charge",
	Description = "Push your mount forward with speed, ending in an impact that staggers an enemy.",
	Tooltip1 = "Improves your next mounted charge attack within this round",
	Tooltip2 = "Mounted charge attack may knock back, stagger or daze on hit",
	Tooltip3 = "[color={1}]Can not be used while rooted[/color]",
	Tooltip4 = "[color={1}]You are using a ranged weapon[/color]",
	Tooltip5 = "[color={1}]Can not be used while engaging in melee[/color]",
};

// scripts\skills\actives\nggh_mod_nacho_vomit_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_nacho_vomit_skill <- {
	Name = "Throw Up",
	Description = "Time to look back what i ate this morning. Uwwwww Owhwhwhwh! Looks better than i thought.",
	Tooltip1 = "[color={1}]Don\'t have anything inside your belly[/color]",
	Tooltip2 = "[color={1}]Can not be used in {2} turn(s)[/color]",
	Log = "{1} throws up {2} out.",
};

// scripts\skills\actives\nggh_mod_patting_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_patting_skill <- {
	Name = "Petting",
	Description = "An indescribable nice pat, you can feel the love deep inside and want to be petted more and more. Just kidding!!! This is a dangerous mental attack that can distract or incapacitate anyone unlucky enough to fall for its trick unless your head is crushed by its memetic power first.",
	Tooltip1 = "Has a [color={1}]100%[/color] chance to hit the head",
	Tooltip2 = "Has a [color={1}]50%[/color] chance to distract on a hit",
	Tooltip3 = "Has a [color={1}]{2}%[/color] chance to distract on a hit",
	Log = "{1} is distracted due to the pet",
	Text1 = "They dodged all my head pats",
	Text2 = "Can\'t give any head pat in this battle",
	Text3 = "Just pet someone in last ballte",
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
	Description = "Witness the true power that can overcome death. The Book allows you to raise all the dead on the map back to life and fight for you.",
	Tooltip1 = "[color={1}]Can only be used once per battle[/color] ",
	Tooltip2 = "There is [color={1}]{2}[/color] corpse(s) can be resurrected",
	Tooltip3 = "[color={1}]There is no suitable corpse on the map[/color] ",
	Log = "{1} has mastered death!",
};

// scripts\skills\actives\nggh_mod_shadow_copy_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_shadow_copy_skill <- {
	Name = "Shadow Copy",
	Description = "Invoke a replicate copy makes out of shadow to aid you in battle while also expanding your realm of darkness. Your shadow copy can only exist within the reign of darkness and will respawned as long as darkness persists. Can\'t create more than one shadow copy.",
	Tooltip1 = "[color={1}]You haven\'t created your realm of darkness[/color]",
	Tooltip2 = "A shadow copy is under your control",
	Tooltip3 = "Instantly respawned your shadow copy at targeted area",
	Tooltip4 = "Darkness reigns this place, be fear and be cautious. Created by {1}",
	Log = "A nightmarish entity emerges from the darkness",
};

// scripts\skills\actives\nggh_mod_spit_acid_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_spit_acid_skill <- {
	Name = "Spit Acidic Blood",
	Description = "Use your own acidic blood as a ranged attack by spitting it at your target. Be careful it can easily splash to others nearby.",
	Tooltip1 = "Costs [color={1}]{2}[/color] hitpoints to use",
	Tooltip2 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip3 = "Reduces the target\'s armor by [color={1}]20%[/color] each turn for 3 turns.",
	Tooltip4 = "Has a [color={1}]45%[/color] chance to hit bystanders at the same or lower height level as well.",
	Tooltip5 = "[color={1}]Your health is low[/color].",
	Log = "The acidic blood splashes to {1}\'s face",
};

// scripts\skills\actives\nggh_mod_stomp.nut
::Nggh_MagicConcept.Strings.nggh_mod_stomp <- {
	Name = "Stomp",
	Description = "Using your immense weight to stomp the ground causing a shockwave blast that deals damage and staggers or even dazes nearby enemies. Impossible to dodge.",
	Tooltip1 = "[color={1}]Deals damage[/color] to anyone near the user",
	Tooltip2 = "May cause [color={1}]Staggered[/color], [color={2}]Dazed[/color] or [color={3}]Distracted[/color] on hit",
	Log1 = "{1} has distracted {2} for one turn",
	Log2 = "{1} has dazed {2} for 2 turns",
	Log3 = "{1} has staggered {2} for 2 turns",
};

// scripts\skills\actives\nggh_mod_summon_flying_skulls_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_summon_flying_skulls_skill <- {
	Name = "Raise Screaming Skulls",
	Description = "Summon a group of fying skulls on a kamikaze mission. Up to 10 skulls can be spawned per attempt.",
	Tooltip1 = "There is [color={1}]{2}[/color] 'Screaming Skull(s)' on the map",
	Tooltip2 = "There is no 'Screaming Skull' on the map",
	Tooltip3 = "[color={1}]Can only spawn more when there is less than 7 'Screaming Skulls'[/color]",
	Tooltip4 = "[color={1}]Can be used again after {2} turn(s)[/color]",
	Log = "{1} has mastered death!",
};

// scripts\skills\actives\nggh_mod_summon_mirror_image_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_summon_mirror_image_skill <- {
	Name = "Mirror Image",
	Description = "Create mirror copies of yourself from all over the map to aid for your cause.",
	Tooltip = "[color={1}]Can only be used once per battle[/color] ",
	Log = "{1} transcends time and place!",
};

// scripts\skills\actives\nggh_mod_sweep.nut
::Nggh_MagicConcept.Strings.nggh_mod_sweep <- {
	Name = "Sweeping Strike",
	Description = "Swing your mighty hand to the side, dealing damage to mutiple targets who unlucky enough to get hit. May cause knock back.",
	KilledString = "Smashed",
	Tooltip1 = "Has [color={1}]-15%[/color] chance to hit",
	Tooltip2 = "Can hit up to 3 targets",
	Log1 = "{1} has lost balance and stumble",
	Log2 = "{1} has staggered {2} for one turn",
};

// scripts\skills\actives\nggh_mod_throw_rock.nut
::Nggh_MagicConcept.Strings.nggh_mod_throw_rock <- {
	Name = "Boulder Toss",
	Description = "Who needs a catapult when you have a giant golem as siege weapon? Good luck on trying to block this \'little\' rock with a shield. Can not be used in melee.",
	Tooltip1 = "Has a [color={1}]100%[/color] chance to daze a target on hit",
	Tooltip2 = "Throws a freaking huge [color={1}]Boulder[/color] at the enemy",
	Tooltip3 = "[color={1}]Can not be used because this character is engaged in melee[/color]",
	Log = "{1} struck a hit that leaves {2} dazed",
};

// scripts\skills\actives\nggh_mod_unhold_grapple.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_grapple <- {
	Name = "Grapple",
	Description = "Grab hold and restrain a target or perform a 3-hit flailing attack to said target around like a toy. main hand must be free to use.",
	Tooltip1 = "Has [color={1}]+10%[/color] chance to hit due to unarmed mastery",
	Tooltip2 = "Has a [color={1}]100%[/color] chance to disarm on a hit due to unarmed mastery",
	Tooltip3 = "Has a [color={1}]50%[/color] chance to disarm",
	Tooltip4 = "Deals damage to target doesn\'t have [color={1}]Immunity To Knock Back and Grab[/color] instead of Grapple",
	Tooltip5 = "Can uproot trees or lift rocks",
	Log1 = "{1} tears down a tree and uses it as a makeshift weapon",
	Log2 = "{1} lift a rock up",
	Log3 = "{1} uses {2} and misses {3} (Chance: {4}, Rolled: {5})",
	Log4 = "{1} has grappled {2} for two turns (Chance: {3}, Rolled: {4})",
	Log5 = "{1} grabs {2} and starts thrashing wildly around (Chance: {3}, Rolled: {4})",
	Tooltip6 = "Immune to being knocked back or grab",
	Tooltip7 = "Is rooted",
	Tooltip8 = "Insufficient space",
	Tooltip9 = "[color={1}]10[/color] - [color={2}]{3}[/color] damage",
	Tooltip10 = "[color={1}]0[/color] - [color={2}]{3}[/color] damage that ignores armor",
	Tooltip11 = "[color={1}]10[/color] - [color={2}]{3}[/color] damage to armor",
};

// scripts\skills\actives\nggh_mod_unhold_hand_to_hand.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_hand_to_hand <- {
	Name = "Hand-to-Hand Attack",
	Description = "Use your limbs to inflict damage on your enemy. Damage depends on training.",
	KilledString = "Smashed",
	Tooltip1 = "Has [color={1}]+5%[/color] chance to hit",
	Tooltip2 = "Has [color={1}]100%[/color] to stagger target",
	Log = "{1} has staggered {2} for one turn",
};

// scripts\skills\actives\nggh_mod_unhold_throw_rock.nut
::Nggh_MagicConcept.Strings.nggh_mod_unhold_throw_rock <- {
	Name = "Throw Rock",
	Description = "Hurl a huge rock at a target. Goodluck blocking it with a shield! Can not be used while engaged in melee.",
	KilledString = "Smashed",
	Tooltip1 = "Ignores the bonus to Melee Defense granted by shields",
	Tooltip2 = "[color={1}]Stop user from using any other weapon skill[/color]",
	Tooltip3 = "[color={1}]Can not be used because this character is engaged in melee[/color]",
};

// scripts\skills\actives\nggh_mod_unstoppable_charge.nut
::Nggh_MagicConcept.Strings.nggh_mod_unstoppable_charge <- {
	Name = "Ram",
	Description = "Charge forward with unbeleivable speed and ram at enemy formation. Can knock back, stun and damage them in the process. Can not be used in melee.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Can cause [color={1}]Stun[/color] and [color={2}]Knock Back[/color]",
	Tooltip3 = "[color={1}]Can not be used because this character is engaged in melee[/color]",
	Log1 = "{1} has stunned {2} for one turn",
	Log2 = "{1} has staggered {2} for one turn",
	Log3 = "{1} has knocked back {2}",
	Log4 = "{1} charges",
};

// scripts\skills\actives\nggh_mod_uproot_aoe_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_uproot_aoe_skill <- {
	Name = "Shatter The Earth",
	Description = "Using hidden roots to create a ground eruption, sending rock shrapnels everywhere.",
	Tooltip1 = "Has [color={1}]+10%[/color] chance to hit",
	Tooltip2 = "Can hit up to 6 targets",
	Tooltip3 = "Breaks [color={1}]Defensive Stance[/color]",
	Log = "{1} has staggered {2} for one turn",
};

// scripts\skills\backgrounds\nggh_mod_charmed_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_charmed_background <- {
	BackgroundDescription = "A victim who has fallen for your wicked charm, now is no less than a slave for the mistress's desire.",
	Tooltip1 = "Reduce AP cost of all melee attack skills by [color={1}]1[/color] ",
	Tooltip2 = "Receive [color={1}]penalties[/color] if the total penalty to Maximum Fatigue from body and head armor above {2}",
};

// scripts\skills\backgrounds\nggh_mod_hexe_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_background <- {
	Tooltip = "Immune to [color={1}]Charm[/color] and [color={2}]Hex[/color]",
};

// scripts\skills\backgrounds\nggh_mod_hexe_commander_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_commander_background <- {
	Name = "Elder Hexe",
	Text = "Every since %name% was a child, she wanted everything, a greedy girl she was. Her plate was always fill with wonderous goodness, dressed in the finest outfit. But she can't have a charming looks or a true authority above others, that is why she stepped in the realm of dark art. \nShe was banished out of her home town for her dreadful deeds but at least she still kept her life, hiding herself in deep forest. With vengeance and greed powered her to seek more power, %name% has become a fearsome crone after years and years worth of practicing black magic and brewing strange potions. She brought waste to the town had banished her, not a single soul was spared, children was brewed into potions to return her youth, the adult were left to feed crows. \nBut soon something expectingly happened, %name% met a fools came to ruin her grand ritual. She was cursed in the end! Beautiful as goddess but powerless to the contract she has been eternally bounded.",
};

// scripts\skills\backgrounds\nggh_mod_hexe_regular_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_regular_background <- {
	Name = "Hexe",
	Tooltip = "[color={1}]Member of Nacho fanclub[/color]",
	Text = "The Hexe is a malevolent old crone living in swamps and forests outside of villages alone or in a coven with other Hexen. They’re human, but have long sacrificed their humanity for otherworldly powers. They’re feared, but also worshiped by some. They’re burned at the stake, and yet people seek them out to plead for miracles. They lure and abduct little children to make broth and concoctions out of, they strike terrible pacts with villagers to receive their firstborn, they weave curses and cast hexes. Their huts may or may not be made of candy. With her sorcery, a Hexe can enthrall wild beasts, and even warp the mind of humans, and so will often be found in the company of creatures that serve her",
};

// scripts\skills\backgrounds\nggh_mod_luft_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_luft_background <- {
	Name = "Skin Ghoul Mascot",
	Text1 = "You know him when you join BB Legends Mod discord. The one and only lovable nacho who knows more than scratching and eating, he can pet you and charm you. With his sassy ghoulish body and cute jester hat, no nacho can resist his call. \n\nHe likes to pet everything from Unholds, Direwolves to his own nacho buddies, Poss, discord members. His pat meets no bounds, if he saw you, he will pet you. \n\nPssss! Some said he likes to eat discord member for dinner.",
	Tooltip1 = "Discord Mod",
	Tooltip2 = "Likes to pet everything",
	Tooltip3 = "Magically turns any hat put on his head into a jester hat",
	Tooltip4 = "Needs to eat a [color={1}]corpse[/color] every battle or will shrink in size",
	Tooltip5 = "Immune to [color={1}]Charm[/color] and [color={2}]Hex[/color]",
	Text2 = "Rat Enjoyer",
	Text3 = "Luft",
	Text4 = "My name is Luft. Quit changing it",
	Text5 = "The Rat Enjoyer",
	Text6 = "I like rat. Please don\'t changing it",
};

// scripts\skills\backgrounds\nggh_mod_spider_eggs_background.nut
::Nggh_MagicConcept.Strings.nggh_mod_spider_eggs_background <- {
	Name = "Webknecht Eggs",
	BackgroundDescription = "Please don\'t turn me into scrambled eggs.",
	Tooltip = "Spawns a [color={1}]Webknecht[/color] every week, and add it to your roster",
	Text1 = "Want an egg?",
	Text2 = "Hatched a few minutes ago",
};

// scripts\skills\effects\nggh_mod_afterimage_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_afterimage_effect <- {
	Name = "Afterimage",
	Text1 = "{1} (x{2})",
	Text2 = "This character creates afterimage when teleporting, making it harder for the enemy to hit you. This effect will wear off at the start of your next turn.",
	Tooltip1 = "[color={1}]+{2}[/color] Melee Defense",
	Tooltip2 = "[color={1}]+{2}[/color] Ranged Defense",
};

// scripts\skills\effects\nggh_mod_blind_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_blind_effect <- {
	Name = "Blinded by Acid",
	Text = "This character face has been splashed by the acidic blood of Lindwurm, thus, become temporarily blinded and fall into a complete panic mode. Pain and darkness, the perfect recipe for a disaster. Will wear off in [color={1}]{2}[/color] turn(s).",
	Tooltip1 = "[color={1}]-{2}%[/color] Melee Skill",
	Tooltip2 = "[color={1}]-{2}%[/color] Ranged Skill",
	Tooltip3 = "[color={1}]-{2}%[/color] Melee Defense",
	Tooltip4 = "[color={1}]-{2}%[/color] Ranged Defense",
	Tooltip5 = "[color={1}]-{2}%[/color] Initiative",
	Tooltip6 = "[color={1}]-{2}%[/color] Resolve",
	Tooltip7 = "[color={1}]-{2}%[/color] Vision",
};

// scripts\skills\effects\nggh_mod_bone_plating_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_bone_plating_effect <- {
	Name = "Bone Plating",
	Text1 = "1 hit",
	Text2 = "up to {1} hits",
	Text3 = "Can Completely absorbs {1} which doesn\'t ignore armor",
	Log = "Damage absorbed by Bone Plating",
};

// scripts\skills\effects\nggh_mod_favoured_night_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_favoured_night_effect <- {
	Name = "Nocturnal",
	Description = "This character is comfortable in the dark. Has better combat capability in the night.",
	Tooltip1 = "[color={1}]+5%[/color] Attack Damage",
	Tooltip2 = "[color={1}]+10%[/color] Melee Defense",
	Tooltip3 = "[color={1}]+10%[/color] Ranged Defense",
};

// scripts\skills\effects\nggh_mod_frenzy_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect <- {
	Name = "Frenzy",
	Text = "RAAAARGH! This character is in a frenzy state for [color={1}]{2}[/color] more turn(s). Becomes too reckless but at the same time shows unimaginable strength.",
	Tooltip1 = "[color={1}]+15%[/color] Attack Damage",
	Tooltip2 = "[color={1}]+15%[/color] Melee Skill",
	Tooltip3 = "[color={1}]+50%[/color] Initiative",
	Tooltip4 = "[color={1}]-50%[/color] Melee Defense",
	Tooltip5 = "All skills cost [color={1}]1[/color] less AP",
	Tooltip6 = "Can applied additional [color={1}]Overwhelmed[/color] effect on target",
	Tooltip7 = "Become immune to knocked back or grab",
	Tooltip8 = "Becomes immune to stun",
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
	Text2 = "This character has been possessed, and no longer has any control over their actions and is a puppet that has no choice but to obey a master. Wears off in [color={1}]{2}[/color] turn(s).",
	Log = "{1} has been banished out of {2}\'s body",
};

// scripts\skills\effects\nggh_mod_ghost_possessed_player_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_ghost_possessed_player_effect <- {
	Text1 = "{1} by {2}",
	Name = "Possessed",
	Text2 = "This character has been possessed, and no longer has any control over their actions and is a puppet that has no choice but to follow your will.",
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
	Text = "This character is entangled in a giant tentacle, drawing them ever closer to a gaping maw that threatens to devour them whole. Each turn, the tentacle threatens to crush them by gripping ever tighter, resulting in the loss of [color={1}]{2}[/color] - [color={3}]{4}[/color] hitpoints.",
	Tooltip1 = "[color={1}]Unable to move[/color]",
	Tooltip2 = "[color={1}]Unable to use skills[/color]",
	Tooltip3 = "[color={1}]-50%[/color] Initiative",
};

// scripts\skills\effects\nggh_mod_manning_siege_weapon_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_manning_siege_weapon_effect <- {
	Name = "Manning a ",
	Text = "This character is manning a {1}. For every time this character ends turn while having 4 or more AP, his vision range will increase by 1 due to having extra time to lookout. Having \'Lookout\' perk or released falcon will further improve your vision.",
	Tooltip1 = "[color={1}]+{2}[/color] Vision",
	Tooltip2 = "[color={1}]+3[/color] Vision thanks to your falcon",
};

// scripts\skills\effects\nggh_mod_mind_break_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_mind_break_effect <- {
	Name = "Mind Broken",
	Text1 = "{1} (x{2})",
	Text2 = "This character\'s mental health is at its worst, being deteriorated by horrified image flashing non-stop in his head. Becoming extremely vulnerable to other mental attacks. Will wear off after [color={1}]{2}[/color] turn(s).",
	Tooltip = "[color={1}]-{2}[/color] Resolve",
};

// scripts\skills\effects\nggh_mod_nacho_eat_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_nacho_eat_effect <- {
	Name = "Strengthen",
	Text = "Delicious! This meal has given this character a healthier body for [color={1}]{2}[/color] more turn(s). This effect can be stacked.",
	Tooltip1 = "[color={1}]+25%[/color] Attack Damage",
	Tooltip2 = "[color={1}]+5[/color] Fatigue Recovery per turn",
	Tooltip3 = "[color={1}]+10[/color] Resolve",
};

// scripts\skills\effects\nggh_mod_reign_of_darkness_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_reign_of_darkness_effect <- {
	Name = "Engulfed By Darkness",
	Text = "This character is consumed by unnatural darkness and is showing signs of fear. As the horrors eat away at his sanity, he would soon be broken.",
	Tooltip1 = "[color={1}]-5%[/color] Resolve",
	Tooltip2 = "[color={1}]-10%[/color] Initiative",
	Tooltip3 = "More vulnerable against [color={1}]Nightmare[/color]",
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
	Text1 = "Having eaten so many flesh corpses, this character is content with his life but still ready for any battle and also eat less of those \"regular food\". Last for a battle.",
	Tooltip = "[color={1}]-25%[/color] Daily Food Consumption",
	Text2 = "Max Action Point",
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
	Description = "A reward for your completion, you feel better than ever.",
	Text = "{1}The effect wears off within {2} days.",
	Tooltip1 = "[color={1}]+5%[/color] Resolve",
	Tooltip2 = "[color={1}]+5%[/color] Initiative",
};

// scripts\skills\effects_world\nggh_mod_world_cursed_badly_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_world_cursed_badly_effect <- {
	Text = "{1}The effect will be weakened as time passes but you need to make sure the next ritual is succeeded or there will be an even worse fate awaits you.",
	Tooltip1 = "[color={1}]-{2}%[/color] Resolve",
	Tooltip2 = "[color={1}]Can\'t use Captive Charm[/color]",
	Tooltip3 = "Will start combat at wavering morale",
};

// scripts\skills\effects_world\nggh_mod_world_cursed_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_world_cursed_effect <- {
	Name = "Cursed",
	Description = "You have failed to do what you must do. This is the punishment for your failure.",
	Text = "{1}You need to stop making the same failure next time or there will be a dire fate awaits you.",
	Tooltip = "[color={1}]-25%[/color] Resolve",
};

// scripts\skills\eggs\nggh_mod_add_egg.nut
::Nggh_MagicConcept.Strings.nggh_mod_add_egg <- {
	Name = "More Egg",
	Description = "Spawns more eggs.",
	Tooltip = "[color={1}]Can be used again after {2} turn(s)[/color]",
};

// scripts\skills\eggs\nggh_mod_attach_egg.nut
::Nggh_MagicConcept.Strings.nggh_mod_attach_egg <- {
	Name = "Stick on Spider",
	Description = "Get carried by a friendly spider. Ohh! my eight-leg Uber is here.",
	Log = "{1} takes a ride on {2}",
};

// scripts\skills\eggs\nggh_mod_auto_mode_spawned_spider.nut
::Nggh_MagicConcept.Strings.nggh_mod_auto_mode_spawned_spider <- {
	Name = "Autopilot",
	Description = "the autopilot mode of your spawned spiders.",
};

// scripts\skills\eggs\nggh_mod_egg_rider.nut
::Nggh_MagicConcept.Strings.nggh_mod_egg_rider <- {
	Name = "On A Ride",
	Description = "What are you looking at? Never seen people taking an Uber?",
	Text = "You\'re riding on [color=#1e468f]{1}[/color]! There are advantages for doing it, mobility for example. But in the end, there is another life for you to worry for.",
};

// scripts\skills\eggs\nggh_mod_eggs_special.nut
::Nggh_MagicConcept.Strings.nggh_mod_eggs_special <- {
	Name = "Webknecht Eggs",
	Description = "Show you how many ready-to-hatch eggs are available.",
	Tooltip = "Currently has [color={1}]{2}[/color] spiderling(s)",
};

// scripts\skills\eggs\nggh_mod_spawn_more_spiders.nut
::Nggh_MagicConcept.Strings.nggh_mod_spawn_more_spiders <- {
	Name = "Hatch All Eggs",
	Description = "Forces all Webknecht eggs in the hive to hatch at once.",
	Tooltip1 = "Uses all available eggs to spawn spiderlings around you",
	Tooltip2 = "[color={1}]You can\'t have more than {2} spiders at the same time[/color]",
};

// scripts\skills\eggs\nggh_mod_spawn_spider.nut
::Nggh_MagicConcept.Strings.nggh_mod_spawn_spider <- {
	Name = "Hatch Egg",
	Description = "Force a Webknecht hatch out of an egg.",
	Tooltip1 = "Spiderling can act immediately",
	Tooltip2 = "Spiderling will inherit most of Hive\'s perks",
	Tooltip3 = "Spiderling will have [color={1}]{2}%[/color] better stats that what it should normally be",
	Tooltip4 = "[color={1}]You can\'t have more than 6 spiders at the same time[/color]",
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
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Has [color={1}]+10%[/color] chance to charm any target that is next to you",
	Tooltip3 = "Inflicts a permanent [color={1}]Charmed[/color] effect on a target",
	Tooltip4 = "[color={1}]You are not allowed to use this in the arena[/color]",
	Tooltip5 = "[color={1}]You can not charm any more foe[/color]",
	Tooltip6 = "Can charm [color={1}]{2}[/color] foe(s) in this battle",
	Log1 = "{1} resists being charmed thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log2 = "{1} has been captive by your charm (Chance: {2}, Rolled: {3})",
	Text1 = "Found a new purpose of life. To serve {1}! Of course!",
	Tooltip7 = "Reach limit",
	Tooltip8 = "Extremely high resistance",
	Tooltip9 = "Immune to charm",
	Tooltip10 = "Mindless",
	Tooltip11 = "Possessed",
	Tooltip12 = "Already charmed",
	Tooltip13 = "Why?",
	Text2 = "Can\'t be charmed",
	Tooltip14 = "Require {1} perk",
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
	Description = "Simple charm that can make affected foes fight for you. Can also be used to capture small pet dog. Success chance is based on [color={1}]Resolve[/color] points from both the caster and the target",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Has [color={1}]+10%[/color] chance to charm targets that are next to you",
	Tooltip3 = "Inflicts a temporary [color={1}]Charmed[/color] effect on a target",
	Tooltip4 = "Can also dispel [color={1}]Charmed[/color] effect on a target",
	Tooltip5 = "[color={1}]Can be used again after {2} turn(s)[/color]",
	Tooltip6 = "[color={1}]You can only temporarily charm one target at the same time[/color]",
	Log1 = "{1} dispels charmed effect from {2}",
	Log2 = "{1} resists being charmed thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log3 = "{1} is charmed (Chance: {2}, Rolled: {3})",
	Tooltip7 = "Extremely high magic resistance",
	Tooltip8 = "Immune to charm",
	Tooltip9 = "Mindless",
	Tooltip10 = "Possessed",
	Tooltip11 = "Charmed",
	Tooltip12 = "Why?",
	Tooltip13 = "Too weak to simp",
	Tooltip14 = "Your resolve: [color=#0b0084]{1}[/color]",
	Tooltip15 = "Target\'s resolve: [color=#0b0084]{1}[/color]",
	Tooltip16 = "Can be charmed as pet",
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
	Text = "This character has been charmed. He no longer has any control over his actions and is a puppet that has no choice but to obey his master. Wears off in [color={1}]{2}[/color] turn(s).\n\nThe higher a character\'s resolve, the higher the chance to resist being charmed.",
};

// scripts\skills\hexe\nggh_mod_charmed_pet_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_charmed_pet_effect <- {
	Name = "Charmed",
	Text = "This character has been charmed by you. He no longer has any control over his actions and is a puppet that has no choice but to obey his master.",
};

// scripts\skills\hexe\nggh_mod_fake_charmed_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_fake_charmed_effect <- {
	Name = "Simp",
	Text1 = "Simp No More",
	Text2 = "{1} (lv. {2})",
	Text3 = "This character has been charmed by you. He no longer has any control over his actions and is a puppet that has no choice but to obey his e-girl overlord, your everyday simp no more no less.",
	Tooltip = "[color={1}]+20[/color] Resolve",
};

// scripts\skills\hexe\nggh_mod_hex_master_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_hex_master_effect <- {
	Name = "Protected by a Hex",
	Text = "This character is under the protection of a hex. All attacks will be redirected to the cursed victim, regardless of distance. This hex will wear off next turn.",
	Tooltip = "Can redirect [color={1}]{2}[/color] attack(s)",
};

// scripts\skills\hexe\nggh_mod_hex_slave_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_hex_slave_effect <- {
	Name = "Hex",
	KilledString = "Died from a hex",
	Text = "This character has been cursed to feel the pain and receive all the wounds on behalf of someone. Be careful, as it could kill him. The effect will persist for another [color={1}]1[/color] turn(s).",
};

// scripts\skills\hexe\nggh_mod_hex_spell.nut
::Nggh_MagicConcept.Strings.nggh_mod_hex_spell <- {
	Name = "Hex",
	Description = "Curse a target with a hex that can redirect any bodily harm to the caster to that target.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "[color={1}]Redirects attacks[/color] to [color={2}]Hexed Target[/color]",
	Tooltip3 = "Can be used to remove [color={1}]Hex[/color] effect from an ally",
	Tooltip4 = "[color={1}]Can be used again after {2} turn(s)[/color]",
	Log1 = "{1} fails to hex {2}",
	Log2 = "{1} hex {2}",
};

// scripts\skills\hexe\nggh_mod_hexe_whip.nut
::Nggh_MagicConcept.Strings.nggh_mod_hexe_whip <- {
	Name = "Crack the Whip",
	Description = "Remind your simp of who their mommy is by giving them a good whipping, so that they give their all to you. \'Always listen to your mommy.\'",
	KilledString = "Whipped to death",
	Tooltip1 = "Inflicts [color={1}]2[/color] - [color={2}]5[/color] damage that ignores armor to the target",
	Tooltip2 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip3 = "Gives the targeted simp the \'Whipped\' status effect, increasing many of their stats for 2 rounds. The higher the simp level of the targeted simp, the higher the increase.",
	Tooltip4 = "Removes [color={1}]Charmed[/color] effect from the targeted simp",
	Tooltip5 = "Resets the morale of the targeted simp to \'Steady\' if currently below",
	Tooltip6 = "Has been upgraded by [color={1}]{2}[/color] perk",
	Text = "This character just received a warming reminder of what they need to do for their mommy. It will last for another {1} round(s).",
};

// scripts\skills\hexe\nggh_mod_sleep_spell.nut
::Nggh_MagicConcept.Strings.nggh_mod_sleep_spell <- {
	Name = "Sleep",
	Description = "Using magic to put a target into a deep sleep and lasts for 3 turns. Success chance is based on [color={1}]Resolve[/color] points from both the caster and the target.",
	Tooltip1 = "Has a range of [color={1}]{2}[/color] tiles",
	Tooltip2 = "Has [color={1}]+{2}%[/color] chance to succeed",
	Tooltip3 = "Puts a target to [color={1}]Sleep[/color]",
	Log1 = "{1} resists the urge to sleep thanks to his resolve (Chance: {2}, Rolled: {3})",
	Log2 = "{1} falls to sleep (Chance: {2}, Rolled: {3})",
	Tooltip4 = "Extremely high magic resistance",
	Tooltip5 = "Immune to sleep",
	Tooltip6 = "Stunned",
	Tooltip7 = "Allied",
	Tooltip8 = "Mindless",
	Tooltip9 = "Why?",
	Tooltip10 = "Your resolve: [color=#0b0084]{1}[/color]",
	Tooltip11 = "Target\'s resolve: [color=#0b0084]{1}[/color]",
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
	Tooltip3 = "[u][size=14]Stats Modifiers[/size][/u]",
	Tooltip4 = "[color={1}]+{2}[/color] Action Points",
	Tooltip5 = "[color={1}]+{2}[/color] Max Fatigue",
	Tooltip6 = "[color={1}]-{2}[/color] Max Fatigue",
	Tooltip7 = "[color={1}]+{2}[/color] Initiative",
	Tooltip8 = "[color={1}]-{2}[/color] Initiative",
	Tooltip9 = "[color={1}]-15%[/color] Ranged Skill",
	Tooltip10 = "[color={1}]-35%[/color] Ranged Skill",
	Tooltip11 = "[color={1}]-10%[/color] Ranged Damage",
	Tooltip12 = "[color={1}]+{2}[/color] Melee Defense",
	Tooltip13 = "[color={1}]-{2}[/color] Melee Defense",
	Tooltip14 = "[color={1}]+{2}[/color] Ranged Defense",
	Tooltip15 = "[color={1}]-{2}[/color] Ranged Defense",
	Tooltip16 = "Reduces the Resolve of any opponent engaged in melee by [color={1}]-{2}[/color]",
	Tooltip17 = "All active skills cost [color={1}]1[/color] more AP",
};

// scripts\skills\nggh_mod_toggle_mode_skill.nut
::Nggh_MagicConcept.Strings.nggh_mod_toggle_mode_skill <- {
	Text1 = "Toggle {1}",
	Text2 = "Allows you to turn [color={1}]ON[/color]/[color={2}]OFF[/color] ",
	Tooltip1 = "{1} mode is [color={2}]ON[/color]",
	Tooltip2 = "{1} mode is [color={2}]OFF[/color]",
};

// scripts\skills\perk_nggh_locked.nut
::Nggh_MagicConcept.Strings.perk_nggh_locked <- {
	Tooltip = "[color={1}][b](This perk is locked)[/b][/color]\n\n{2}",
};

// scripts\skills\perks\perk_nggh_alp_living_nightmare.nut
::Nggh_MagicConcept.Strings.perk_nggh_alp_living_nightmare <- {
	Log = "The nightmare manifests itself from {1}\'s dream",
	Tooltip = "Darkness reigns this place, be fear and be cautious. Created by {1}",
};

// scripts\skills\perks\perk_nggh_alp_nightmare_mastery.nut
::Nggh_MagicConcept.Strings.perk_nggh_alp_nightmare_mastery <- {
	Log = "{1} heals for {2} points",
};

// scripts\skills\perks\perk_nggh_basilisk_aim_head.nut
::Nggh_MagicConcept.Strings.perk_nggh_basilisk_aim_head <- {
	Text1 = "%s (x%i)",
	Text2 = "This character is aiming at the weakest spot of their opponent and gains an additional [color={1}]+{2}%[/color] damage on hit to head.",
};

// scripts\skills\perks\perk_nggh_bdsm_mask_on.nut
::Nggh_MagicConcept.Strings.perk_nggh_bdsm_mask_on <- {
	Text = "Mask on! whip ready! Honey, we will have some fun time soon.",
	Tooltip1 = "[color={1}]+{2}%[/color] Resolve",
	Tooltip2 = "[color={1}]Whip[/color] and [color={2}]Disarm[/color] active skills build up [color={3}]{4}[/color] less Fatigue",
	Tooltip3 = "[color={1}]-{2}%[/color] Resolve",
	Tooltip4 = "[color={1}]Whip[/color] and [color={2}]Disarm[/color] active skills build up [color={3}]{4}[/color] more Fatigue",
};

// scripts\skills\perks\perk_nggh_charm_nudist.nut
::Nggh_MagicConcept.Strings.perk_nggh_charm_nudist <- {
	Text = "True slut!!! I mean a true beauty can easily catch other\'s heart with her sexy body. Gain nimble if you have no clothes or helm. Stacks with nimble.",
	Tooltip1 = "Only receive [color={1}]{2}%[/color] of any damage to hitpoints from attacks",
	Tooltip2 = "Increases chance to charm a target by [color={1}]+5%[/color]",
	Tooltip3 = "[color={1}]This character isn\'t nude[/color]",
};

// scripts\skills\perks\perk_nggh_ghost_soul_eater.nut
::Nggh_MagicConcept.Strings.perk_nggh_ghost_soul_eater <- {
	Log = "{1} feasts on the soul of {2}",
};

// scripts\skills\perks\perk_nggh_hex_misfortune.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_misfortune <- {
	Tooltip1 = "[color={1}]-15%[/color] of total Hit Chance",
	Tooltip2 = "[color={1}]-10%[/color] of total Dodge Chance",
};

// scripts\skills\perks\perk_nggh_hex_suffering.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_suffering <- {
	Tooltip1 = "Forces your hexed victim(s) to suffer certain types of [color={1}]Negative[/color] status effect in place of you",
	Tooltip2 = "Has to suffer certain types of [color={1}]Negative[/color] status effect in place of the hexer",
};

// scripts\skills\perks\perk_nggh_hex_vulnerability.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_vulnerability <- {
	Tooltip1 = "[color={1}]+15%[/color] Damage Taken",
	Tooltip2 = "[color={1}]-25%[/color] Initiative",
};

// scripts\skills\perks\perk_nggh_hex_weakening.nut
::Nggh_MagicConcept.Strings.perk_nggh_hex_weakening <- {
	Tooltip1 = "[color={1}]-33%[/color] Attack Damage",
	Tooltip2 = "[color={1}]-33%[/color] Max Fatigue",
	Tooltip3 = "[color={1}]-5[/color] Fatigue Recovery per turn",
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
	Tooltip = "The Barrier needs [color={1}]{2}[/color] turn(s) to start repairing itself.",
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
	Description = "This hat gonna look good on my head. Looks! How pretty i am!",
	Tooltip1 = "[color={1}]Doesn\'t gain any armor from helmet or armor pieces[/color]",
	Tooltip2 = "[color={1}]Doesn\'t suffer any fatigue or vision penalty from helmet or armor pieces[/color]",
	Tooltip3 = "[color={1}]Can still gain any special effect or rune effect from helmet and armor pieces[/color]",
};

// scripts\skills\special\nggh_mod_day_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_day_effect <- {
	Name = "Daytime",
	Description = "You are a creature of the dark, bathing in sunlight won\'t be any good for you.",
	Tooltip1 = "[color={1}]-{2}%[/color] Resolve",
	Tooltip2 = "[color={1}]-{2}%[/color] Melee Skill",
	Tooltip3 = "[color={1}]-{2}%[/color] Melee Defense",
	Tooltip4 = "[color={1}]-{2}%[/color] Ranged Skill",
	Tooltip5 = "[color={1}]-{2}%[/color] Ranged Defense",
};

// scripts\skills\special\nggh_mod_goblin_armor_penalty.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_armor_penalty <- {
	Name = "Weighed Down",
	Text = "Ahhh! This is too heavy, this character has a hard time with their heavy set of armor.",
	Tooltip1 = "Has [color={1}]+{2}%[/color] effect of Fatigue To Initiative",
	Tooltip2 = "Builds up [color={1}]{2}%[/color] more fatigue for each tile travelled",
	Tooltip3 = "Costs [color={1}]{2}[/color] more Action Point for each tile travelled",
	Tooltip4 = "Can not be targeted by [color={1}]Rotation[/color] skill",
	Tooltip5 = "Costs [color={1}]1[/color] more Action Point when using skill",
};

// scripts\skills\special\nggh_mod_goblin_rider.nut
::Nggh_MagicConcept.Strings.nggh_mod_goblin_rider <- {
	Name = "Mounting",
	Description = "Have great mobility and tactical advantages but harder to using most ranged weapon while mounted. Gain a biting attack than can be used for free once per turn.",
	Text = "You\'re riding on [color=#1e468f]{1}[/color]! There are advantages for doing it, mobility for example. But in the end, there is another life for you to worry for.",
};

// scripts\skills\special\nggh_mod_magic_shield.nut
::Nggh_MagicConcept.Strings.nggh_mod_magic_shield <- {
	Name = "Magic Barrier",
	Description = "An invisible magical barrier that can protect you from most physical attacks.",
	Tooltip = "The Barrier needs [color={1}]{2}[/color] turn(s) to start repairing itself.",
	Log1 = "{1} absorbs {2} damage",
	Log2 = "{1} is broken",
	Log3 = "{1} restores {2} hitpoints",
};

// scripts\skills\special\nggh_mod_mounted_charge_effect.nut
::Nggh_MagicConcept.Strings.nggh_mod_mounted_charge_effect <- {
	Name = "Mounted Charge",
	Text = "This character is gaining great speed to prepare for a desvastating mounting charge. Bad terrain, uneven terrain, wait or end turn will reset this effect.",
	Tooltip1 = "[color={1}]+{2}[/color] Melee Skill",
	Tooltip2 = "[color={1}]+{2}%[/color] Melee Damage",
	Tooltip3 = "[color={1}]+{2}%[/color] Melee Direct Damage",
	Tooltip4 = "All active skills cost [color={1}]1[/color] less AP",
	Tooltip5 = "All active skills build up [color={1}]25%[/color] less fatigue",
	Log1 = "{1} is staggered for one turn",
	Log2 = "{1} is dazed for one turn",
};
