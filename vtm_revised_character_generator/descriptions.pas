unit Descriptions;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, StdCtrls, Generics.Collections, DefaultTranslator, LCLTranslator;

procedure GetMemoText(Memo: TMemo; line: string; DictionaryType: byte);
procedure DictionaryFill;
procedure DictionaryFree;

type
  TData = specialize TDictionary<string, TStringArray>;

  TTreeList = record
    Name: Pointer;
    List: array of Pointer;
  end;

const
  NoLOC = 'Load MO or PO file.';

resourcestring
  SelectItem = 'Select Item.';
  HP_ExtraHP = 'Bruised (2)';
  HP_Bruised='Bruised';
  HP_Hurt='Hurt';
  HP_Injured='Injured';
  HP_Wounded='Wounded';               
  HP_Mauled='Mauled';
  HP_Crippled='Crippled';
  HP_Incapacitated='Incapacitated';

  Attribute_Strenght = 'Strenght';
  Attribute_Strenght_Desc = NoLOC;
  Attribute_Dexterity = 'Dexterity';
  Attribute_Dexterity_Desc = NoLOC;
  Attribute_Stamina = 'Stamina';
  Attribute_Stamina_Desc = NoLOC;
  Attribute_Charisma = 'Charisma';
  Attribute_Charisma_Desc = NoLOC;
  Attribute_Manipulation = 'Manipulation';
  Attribute_Manipulation_Desc = NoLOC;
  Attribute_Appearance = 'Appearance';
  Attribute_Appearance_Desc = NoLOC;
  Attribute_Perception = 'Perception';
  Attribute_Perception_Desc = NoLOC;
  Attribute_Intellegence = 'Intellegence';
  Attribute_Intellegence_Desc = NoLOC;
  Attribute_Wits = 'Wits';
  Attribute_Wits_Desc = NoLOC;

  AbilityType_Talents = 'Talents';
  AbilityType_Talents_Desc = NoLOC;
  AbilityType_Skills = 'Skills';
  AbilityType_Skills_Desc = NoLOC;
  AbilityType_Knowledge = 'Knowledge';
  AbilityType_Knowledge_Desc = NoLOC;

  Ability_Alertness = 'Alertness';
  Ability_Alertness_Desc = NoLOC;
  Ability_Athletics = 'Athletics';
  Ability_Athletics_Desc = NoLOC;
  Ability_Brawl = 'Brawl';
  Ability_Brawl_Desc = NoLOC;
  Ability_Dodge = 'Dodge';
  Ability_Dodge_Desc = NoLOC;
  Ability_Empathy = 'Empathy';
  Ability_Empathy_Desc = NoLOC;
  Ability_Expression = 'Expression';
  Ability_Expression_Desc = NoLOC;
  Ability_Intimidation = 'Intimidation';
  Ability_Intimidation_Desc = NoLOC;
  Ability_Leadership = 'Leadership';
  Ability_Leadership_Desc = NoLOC;
  Ability_Streetwise = 'Streetwise';
  Ability_Streetwise_Desc = NoLOC;
  Ability_Subterfuge = 'Subterfuge';
  Ability_Subterfuge_Desc = NoLOC;
  Ability_AnimalKen = 'Animal Ken';
  Ability_AnimalKen_Desc = NoLOC;
  Ability_Crafts = 'Crafts';
  Ability_Crafts_Desc = NoLOC;
  Ability_Drive = 'Drive';
  Ability_Drive_Desc = NoLOC;
  Ability_Etiquette = 'Etiquette';
  Ability_Etiquette_Desc = NoLOC;
  Ability_Firearms = 'Firearms';
  Ability_Firearms_Desc = NoLOC;
  Ability_Melee = 'Melee';
  Ability_Melee_Desc = NoLOC;
  Ability_Perfomance = 'Perfomance';
  Ability_Perfomance_Desc = NoLOC;
  Ability_Security = 'Security';
  Ability_Security_Desc = NoLOC;
  Ability_Stealth = 'Stealth';
  Ability_Stealth_Desc = NoLOC;
  Ability_Survival = 'Survival';
  Ability_Survival_Desc = NoLOC;
  Ability_Academics = 'Academics';
  Ability_Academics_Desc = NoLOC;
  Ability_Computer = 'Computer';
  Ability_Computer_Desc = NoLOC;
  Ability_Finance = 'Finance';
  Ability_Finance_Desc = NoLOC;
  Ability_Investigation = 'Investigation';
  Ability_Investigation_Desc = NoLOC;
  Ability_Law = 'Law';
  Ability_Law_Desc = NoLOC;
  Ability_Linguistics = 'Linguistics';
  Ability_Linguistics_Desc = NoLOC;
  Ability_Medicine = 'Medicine';
  Ability_Medicine_Desc = NoLOC;
  Ability_Occult = 'Occult';
  Ability_Occult_Desc = NoLOC;
  Ability_Politics = 'Politics';
  Ability_Politics_Desc = NoLOC;
  Ability_Science = 'Science';
  Ability_Science_Desc = NoLOC;
  Ability_FortuneTelling = 'Fortune Telling';
  Ability_FortuneTelling_Desc = NoLOC;
  Ability_MalkavianTime = 'Malkavian Time';
  Ability_MalkavianTime_Desc = NoLOC;
  Ability_Style = 'Style';
  Ability_Style_Desc = NoLOC;
  Ability_Instruction = 'Instruction';
  Ability_Instruction_Desc = NoLOC;
  Ability_Masquerade = 'Masquerade';
  Ability_Masquerade_Desc = NoLOC;
  Ability_Mimicry = 'Mimicry';
  Ability_Mimicry_Desc = NoLOC;
  Ability_Throwing = 'Throwing';
  Ability_Throwing_Desc = NoLOC;
  Ability_Ventriloquism = 'Ventriloquism';
  Ability_Ventriloquism_Desc = NoLOC;
  Ability_Intrigue = 'Intrigue';
  Ability_Intrigue_Desc = NoLOC;
  Ability_Diplomacy = 'Diplomacy';
  Ability_Diplomacy_Desc = NoLOC;
  Ability_Hobby_Talent = 'Hobby Talent';
  Ability_Hobby_Talent_Desc = NoLOC;
  Ability_Panhandling = 'Panhandling';
  Ability_Panhandling_Desc = NoLOC;
  Ability_Search = 'Search';
  Ability_Search_Desc = NoLOC;
  Ability_Haggling = 'Haggling';
  Ability_Haggling_Desc = NoLOC;
  Ability_Intuition = 'Intuition';
  Ability_Intuition_Desc = NoLOC;
  Ability_Grace = 'Grace';
  Ability_Grace_Desc = NoLOC;
  Ability_Interrogation = 'Interrogation';
  Ability_Interrogation_Desc = NoLOC;
  Ability_Scrounging = 'Scrounging';
  Ability_Scrounging_Desc = NoLOC;
  Ability_Camouflage = 'Camouflage';
  Ability_Camouflage_Desc = NoLOC;
  Ability_BodyAlteration = 'Body Alteration';
  Ability_BodyAlteration_Desc = NoLOC;
  Ability_Archery = 'Archery';
  Ability_Archery_Desc = NoLOC;
  Ability_Disguise = 'Disguise';
  Ability_Disguise_Desc = NoLOC;
  Ability_FireDancing = 'Fire Dancing';
  Ability_FireDancing_Desc = NoLOC;
  Ability_Herbalism = 'Herbalism';
  Ability_Herbalism_Desc = NoLOC;
  Ability_LipReading = 'Lip Reading';
  Ability_LipReading_Desc = NoLOC;
  Ability_Meditation = 'Meditation';
  Ability_Meditation_Desc = NoLOC;
  Ability_Piloting = 'Piloting';
  Ability_Piloting_Desc = NoLOC;
  Ability_ProfessionalSkill = 'Professional Skill';
  Ability_ProfessionalSkill_Desc = NoLOC;
  Ability_Ride = 'Ride';
  Ability_Ride_Desc = NoLOC;
  Ability_SleightofHand = 'Sleight of Hand';
  Ability_SleightofHand_Desc = NoLOC;
  Ability_Acrobatics = 'Acrobatics';
  Ability_Acrobatics_Desc = NoLOC;
  Ability_Hunting = 'Hunting';
  Ability_Hunting_Desc = NoLOC;
  Ability_Demolitions = 'Demolitions';
  Ability_Demolitions_Desc = NoLOC;
  Ability_Knowledge = 'Knowledge of';
  Ability_Knowledge_Desc = NoLOC;
  Ability_Bureaucracy = 'Bureaucracy';
  Ability_Bureaucracy_Desc = NoLOC;
  Ability_AreaKnowledge = 'Area Knowledge';
  Ability_AreaKnowledge_Desc = NoLOC;
  Ability_ClanKnowledge = 'Clan Knowledge';
  Ability_ClanKnowledge_Desc = NoLOC;
  Ability_CitySecrets = 'City Secrets';
  Ability_CitySecrets_Desc = NoLOC;
  Ability_Cryptography = 'Cryptography';
  Ability_Cryptography_Desc = NoLOC;
  Ability_Economics = 'Economics';
  Ability_Economics_Desc = NoLOC;
  Ability_Enigmas = 'Enigmas';
  Ability_Enigmas_Desc = NoLOC;
  Ability_ExpertKnowledge = 'Expert Knowledge';
  Ability_ExpertKnowledge_Desc = NoLOC;
  Ability_History = 'History';
  Ability_History_Desc = NoLOC;
  Ability_Psychology = 'Psychology';
  Ability_Psychology_Desc = NoLOC;
  Ability_ComputerHacking = 'Computer Hacking';
  Ability_ComputerHacking_Desc = NoLOC;
  Ability_LoreCamarilla = 'Camarilla Lore';
  Ability_LoreCamarilla_Desc = NoLOC;
  Ability_LoreSabbat = 'Sabbat Lore';
  Ability_LoreSabbat_Desc = NoLOC;
  Ability_LoreBlackHand = 'Black Hand Lore';
  Ability_LoreBlackHand_Desc = NoLOC;
  Ability_LoreSewer = 'Sewer Lore';
  Ability_LoreSewer_Desc = NoLOC;
  Ability_Research = 'Research';
  Ability_Research_Desc = NoLOC;
  Ability_LoreUnderworld = 'Underworld Lore';
  Ability_LoreUnderworld_Desc = NoLOC;
  //Знания Сеттитов
  Virtue_ConscienceConviction = 'Conscience / Conviction';
  Virtue_ConscienceConviction_Desc = NoLOC;
  Virtue_SelfControlInstincts = 'SelfControl / Instincts';
  Virtue_SelfControlInstincts_Desc = NoLOC;
  Virtue_Courage = 'Courage';
  Virtue_Courage_Desc = NoLOC;
  HumanityPath = 'Humanity / Path';
  HumanityPath_Desc = NoLOC;
  PermanentWillpower = 'Willpower (Permanent)';
  PermanentWillpower_Desc = NoLOC;
  TemporaryWillpower = 'Willpower (Temporary)';
  TemporaryWillpower_Desc = NoLOC;
  BloodPool = 'Blood Pool';
  BloodPool_Desc = NoLOC;
  MeritType_Merit = 'Merit';
  MeritType_Flaw = 'Flaw';
  MeritType_Derangement = 'Derangement';
  MeritOption_ExtraHP = 'Extra HP';
  MeritOption_Remove1 = 'Remove 1 from result';

  BackgroundType_Common = 'Common';
  BackgroundType_Elder = 'Elder';
  BackgroundType_Thinblooded = 'Thin-blooded';
  BackgroundType_Ghouls = 'Ghouls';
  BackgroundType_Sabbat = 'Sabbat';
  BackgroundType_Camarilla = 'Camarilla';
  Clan_Assamites = 'Assamites';
  Clan_Brujah = 'Brujah';
  Clan_Gangrel = 'Gangrel';
  Clan_Giovanni = 'Giovanni';
  Clan_Lasombra = 'Lasombra';
  Clan_Malkavian = 'Malkavian';
  Clan_Nosferatu = 'Nosferatu';
  Clan_FollowersofSet = 'Followers of Set';
  Clan_Ravnos = 'Ravnos';
  Clan_Toreador = 'Toreador';
  Clan_Tremere = 'Tremere';
  Clan_Tzimisce = 'Tzimisce';
  Clan_Ventrue = 'Ventrue';
  Clan_Caitiff = 'Caitiff';
  BackgroundType_Dhampir = 'Dhampir';

  Background_Allies = 'Allies';
  Background_Contacts = 'Contacts';
  Background_Fame = 'Fame';
  Background_Influence = 'Influence';
  Background_Mentor = 'Mentor';
  Background_Resources = 'Resources';
  Background_Status = 'Status';
  Background_Age = 'Age';
  Background_Generation = 'Generation';
  Background_ElderGeneration = 'Elder Generation';
  Background_ElderStatus = 'Elder Status';
  Background_Herd = 'Herd';
  Background_Retainers = 'Retainers';
  Background_Domitor = 'Domitor';
  Background_BlackHandMembership = 'Black Hand Membership';
  Background_Insight = 'Insight';
  Background_Rituals = 'Rituals';
  Background_Armory = 'Armory';
  Background_InformationNetwork = 'Information Network';
  Background_AlternateIdentity = 'Alternate Identity';
  Background_SabbatStatus = 'Sabbat Status';

  Background_Allies_Desc = NoLOC;
  Background_Contacts_Desc = NoLOC;
  Background_Fame_Desc = NoLOC;
  Background_Influence_Desc = NoLOC;
  Background_Mentor_Desc = NoLOC;
  Background_Resources_Desc = NoLOC;
  Background_Status_Desc = NoLOC;
  Background_Generation_Desc = NoLOC;
  Background_Herd_Desc = NoLOC;
  Background_ElderGeneration_Desc = NoLOC;
  Background_ElderStatus_Desc = NoLOC;
  Background_Retainers_Desc = NoLOC;
  Background_Age_Desc = NoLOC;
  Background_Armory_Desc = NoLOC;
  Background_Insight_Desc = NoLOC;
  Background_Domitor_Desc = NoLOC;
  Background_BlackHandMembership_Desc = NoLOC;
  Background_Rituals_Desc = NoLOC;
  Background_AlternateIdentity_Desc = NoLOC;
  Background_SabbatStatus_Desc = NoLOC;
  Background_InformationNetwork_Desc = NoLOC;

  Archetype_Architect = 'Architect';
  Archetype_Architect_Desc = NoLOC;
  Archetype_Autocrat = 'Autocrat';
  Archetype_Autocrat_Desc = NoLOC;
  Archetype_Capitalist = 'Capitalist';
  Archetype_Capitalist_Desc = NoLOC;
  Archetype_Conformist = 'Conformist';
  Archetype_Conformist_Desc = NoLOC;
  Archetype_Curmudgeon = 'Curmudgeon';
  Archetype_Curmudgeon_Desc = NoLOC;
  Archetype_Dabbler = 'Dabbler';
  Archetype_Dabbler_Desc = NoLOC;
  Archetype_Director = 'Director';
  Archetype_Director_Desc = NoLOC;
  Archetype_Judge = 'Judge';
  Archetype_Judge_Desc = NoLOC;
  Archetype_Masochist = 'Masochist';
  Archetype_Masochist_Desc = NoLOC;
  Archetype_Monster = 'Monster';
  Archetype_Monster_Desc = NoLOC;
  Archetype_Pedagogue = 'Pedagogue';
  Archetype_Pedagogue_Desc = NoLOC;
  Archetype_Soldier = 'Soldier';
  Archetype_Soldier_Desc = NoLOC;
  Archetype_Traditionalist = 'Traditionalist';
  Archetype_Traditionalist_Desc = NoLOC;
  Archetype_Trickster = 'Trickster';
  Archetype_Trickster_Desc = NoLOC;
  Archetype_Child = 'Child';
  Archetype_Child_Desc = NoLOC;
  Archetype_Fanatic = 'Fanatic';
  Archetype_Fanatic_Desc = NoLOC;
  Archetype_Idealist = 'Idealist';
  Archetype_Idealist_Desc = NoLOC;
  Archetype_Scientist = 'Scientist';
  Archetype_Scientist_Desc = NoLOC;
  Archetype_Chameleon = 'Chameleon';
  Archetype_Chameleon_Desc = NoLOC;
  Archetype_CreepShow = 'Creep Show';
  Archetype_CreepShow_Desc = NoLOC;
  Archetype_Enigma = 'Enigma';
  Archetype_Enigma_Desc = NoLOC;
  Archetype_EyeoftheStorm = 'Eye of the Storm';
  Archetype_EyeoftheStorm_Desc = NoLOC;
  Archetype_Guru = 'Guru';
  Archetype_Guru_Desc = NoLOC;
  Archetype_Sadist = 'Sadist';
  Archetype_Sadist_Desc = NoLOC;
  Archetype_Sociopath = 'Sociopath';
  Archetype_Sociopath_Desc = NoLOC;
  Archetype_Perfectionist = 'Perfectionist';
  Archetype_Perfectionist_Desc = NoLOC;
  Archetype_Survivor = 'Survivor';
  Archetype_Survivor_Desc = NoLOC;
  Archetype_BonVivant = 'Bon Vivant';
  Archetype_BonVivant_Desc = NoLOC;
  Archetype_Bravo = 'Bravo';
  Archetype_Bravo_Desc = NoLOC;
  Archetype_Caregiver = 'Caregiver';
  Archetype_Caregiver_Desc = NoLOC;
  Archetype_Celebrant = 'Celebrant';
  Archetype_Celebrant_Desc = NoLOC;
  Archetype_Competitor = 'Competitor';
  Archetype_Competitor_Desc = NoLOC;
  Archetype_Conniver = 'Conniver';
  Archetype_Conniver_Desc = NoLOC;
  Archetype_Deviant = 'Deviant';
  Archetype_Deviant_Desc = NoLOC;
  Archetype_Gallant = 'Gallant';
  Archetype_Gallant_Desc = NoLOC;
  Archetype_Loner = 'Loner';
  Archetype_Loner_Desc = NoLOC;
  Archetype_Martyr = 'Martyr';
  Archetype_Martyr_Desc = NoLOC;
  Archetype_Penitent = 'Penitent';
  Archetype_Penitent_Desc = NoLOC;
  Archetype_Rebel = 'Rebel';
  Archetype_Rebel_Desc = NoLOC;
  Archetype_Rogue = 'Rogue';
  Archetype_Rogue_Desc = NoLOC;
  Archetype_ThrillSeeker = 'Thrill-Seeker';
  Archetype_ThrillSeeker_Desc = NoLOC;
  Archetype_Visionary = 'Visionary';
  Archetype_Visionary_Desc = NoLOC;

  Discipline_Animalism = 'Animalism';
  Discipline_Animalism_Desc = NoLOC;
  Discipline_Auspex = 'Auspex';
  Discipline_Auspex_Desc = NoLOC;
  Discipline_Celerity = 'Celerity';
  Discipline_Celerity_Desc = NoLOC;
  Discipline_Dominate = 'Dominate';
  Discipline_Dominate_Desc = NoLOC;
  Discipline_Fortitude = 'Fortitude';
  Discipline_Fortitude_Desc = NoLOC;
  Discipline_Obfuscate = 'Obfuscate';
  Discipline_Obfuscate_Desc = NoLOC;
  Discipline_Obtenebration = 'Obtenebration';
  Discipline_Obtenebration_Desc = NoLOC;
  Discipline_Potence = 'Potence';
  Discipline_Potence_Desc = NoLOC;
  Discipline_Presence = 'Presence';
  Discipline_Presence_Desc = NoLOC;
  Discipline_Protean = 'Protean';
  Discipline_Protean_Desc = NoLOC;
  Discipline_Chimerstry = 'Chimerstry';
  Discipline_Chimerstry_Desc = NoLOC;
  Discipline_Dementation = 'Dementation';
  Discipline_Dementation_Desc = NoLOC;
  Discipline_Vicissitude = 'Vicissitude';
  Discipline_Vicissitude_Desc = NoLOC;
  Discipline_Quietus = 'Quietus';
  Discipline_Quietus_Desc = NoLOC;
  Discipline_Thaumaturgy = 'Thaumaturgy';
  Discipline_Thaumaturgy_Desc = NoLOC;
  Discipline_Necromancy = 'Necromancy';
  Discipline_Necromancy_Desc = NoLOC;
  Discipline_Serpentis = 'Serpentis';
  Discipline_Serpentis_Desc = NoLOC;
  Discipline_Countermagic = 'Thaumaturgical Countermagic';
  Discipline_Countermagic_Desc = NoLOC;

  Animalism_FeralWhispers = '1. Feral Whispers';
  Animalism_FeralWhispers_Desc = NoLOC;
  Animalism_Beckoning = '2. Beckoning';
  Animalism_Beckoning_Desc = NoLOC;
  Animalism_QuelltheBeast = '3. Quell the Beast';
  Animalism_QuelltheBeast_Desc = NoLOC;
  Animalism_SubsumetheSpirit = '4. Subsume the Spirit';
  Animalism_SubsumetheSpirit_Desc = NoLOC;
  Animalism_DrawingOuttheBeast = '5. Drawing Out the Beast';
  Animalism_DrawingOuttheBeast_Desc = NoLOC;
  Auspex_HeightenedSenses = '1. Heightened Senses';
  Auspex_HeightenedSenses_Desc = NoLOC;
  Auspex_AuraPerception = '2. Aura Perception';
  Auspex_AuraPerception_Desc = NoLOC;
  Auspex_TheSpiritsTouch = '3. The Spirit`s Touch';
  Auspex_TheSpiritsTouch_Desc = NoLOC;
  Auspex_Telepathy = '4. Telepathy';
  Auspex_Telepathy_Desc = NoLOC;
  Auspex_PsychicProjection = '5. Psychic Projection';
  Auspex_PsychicProjection_Desc = NoLOC;
  Dominate_Command = '1. Command';
  Dominate_Command_Desc = NoLOC;
  Dominate_Mesmerize = '2. Mesmerize';
  Dominate_Mesmerize_Desc = NoLOC;
  Dominate_TheForgetfulMind = '3. The Forgetful Mind';
  Dominate_TheForgetfulMind_Desc = NoLOC;
  Dominate_Conditioning = '4. Conditioning';
  Dominate_Conditioning_Desc = NoLOC;
  Dominate_Possession = '5. Possession';
  Dominate_Possession_Desc = NoLOC;
  Obfuscate_CloakofShadows = '1. Cloak of Shadows';
  Obfuscate_CloakofShadows_Desc = NoLOC;
  Obfuscate_UnseenPresence = '2. Unseen Presence';
  Obfuscate_UnseenPresence_Desc = NoLOC;
  Obfuscate_MaskofaThousandFaces = '3. Mask of a Thousand Faces';
  Obfuscate_MaskofaThousandFaces_Desc = NoLOC;
  Obfuscate_FadefromtheMindsEye = '4. Fade from the Mind`s Eye';
  Obfuscate_FadefromtheMindsEye_Desc = NoLOC;
  Obfuscate_CloaktheGathering = '5. Cloak the Gathering';
  Obfuscate_CloaktheGathering_Desc = NoLOC;
  Obtenebration_ShadowPlay = '1. Shadow Play';
  Obtenebration_ShadowPlay_Desc = NoLOC;
  Obtenebration_ShroudofNight = '2. Shroud of Night';
  Obtenebration_ShroudofNight_Desc = NoLOC;
  Obtenebration_ArmsoftheAbyss = '3. Arms of the Abyss';
  Obtenebration_ArmsoftheAbyss_Desc = NoLOC;
  Obtenebration_BlackMetamorphosis = '4. Black Metamorphosis';
  Obtenebration_BlackMetamorphosis_Desc = NoLOC;
  Obtenebration_TenebrousForm = '5. Tenebrous Form';
  Obtenebration_TenebrousForm_Desc = NoLOC;
  Presence_Awe = '1. Awe';
  Presence_Awe_Desc = NoLOC;
  Presence_DreadGaze = '2. Dread Gaze';
  Presence_DreadGaze_Desc = NoLOC;
  Presence_Entrancement = '3. Entrancement';
  Presence_Entrancement_Desc = NoLOC;
  Presence_Summon = '4. Summon';
  Presence_Summon_Desc = NoLOC;
  Presence_Majesty = '5. Majesty';
  Presence_Majesty_Desc = NoLOC;
  Protean_EyesoftheBeast = '1. Eyes of the Beast';
  Protean_EyesoftheBeast_Desc = NoLOC;
  Protean_FeralClaws = '2. Feral Claws';
  Protean_FeralClaws_Desc = NoLOC;
  Protean_EarthMeld = '3. Earth Meld';
  Protean_EarthMeld_Desc = NoLOC;
  Protean_ShapeoftheBeast = '4. Shape of the Beast';
  Protean_ShapeoftheBeast_Desc = NoLOC;
  Protean_MistForm = '5. Mist Form';
  Protean_MistForm_Desc = NoLOC;
  Chimerstry_IgnisFatuus = '1. Ignis Fatuus';
  Chimerstry_IgnisFatuus_Desc = NoLOC;
  Chimerstry_FataMorgana = '2. Fata Morgana';
  Chimerstry_FataMorgana_Desc = NoLOC;
  Chimerstry_Apparition = '3. Apparition';
  Chimerstry_Apparition_Desc = NoLOC;
  Chimerstry_Permanency = '4. Permanency';
  Chimerstry_Permanency_Desc = NoLOC;
  Chimerstry_HorridReality = '5. Horrid Reality';
  Chimerstry_HorridReality_Desc = NoLOC;
  Dementation_Passion = '1. Passion';
  Dementation_Passion_Desc = NoLOC;
  Dementation_TheHaunting = '2. The Haunting';
  Dementation_TheHaunting_Desc = NoLOC;
  Dementation_EyesofChaos = '3. Eyes of Chaos';
  Dementation_EyesofChaos_Desc = NoLOC;
  Dementation_VoiceofMadness = '4. Voice of Madness';
  Dementation_VoiceofMadness_Desc = NoLOC;
  Dementation_TotalInsanity = '5. Total Insanity';
  Dementation_TotalInsanity_Desc = NoLOC;
  Vicissitude_MalleableVisage = '1. Malleable Visage';
  Vicissitude_MalleableVisage_Desc = NoLOC;
  Vicissitude_Fleshcraft = '2. Fleshcraft';
  Vicissitude_Fleshcraft_Desc = NoLOC;
  Vicissitude_BoneCraft = '3. Bone Craft';
  Vicissitude_BoneCraft_Desc = NoLOC;
  Vicissitude_HorridForm = '4. Horrid Form';
  Vicissitude_HorridForm_Desc = NoLOC;
  Vicissitude_Bloodform = '5. Bloodform';
  Vicissitude_Bloodform_Desc = NoLOC;
  Quietus_SilenceofDeath = '1. Silence of Death';
  Quietus_SilenceofDeath_Desc = NoLOC;
  Quietus_ScorpionsTouch = '2. Scorpion`s Touch';
  Quietus_ScorpionsTouch_Desc = NoLOC;
  Quietus_DagonsCall = '3. Dagon`s Call';
  Quietus_DagonsCall_Desc = NoLOC;
  Quietus_BaalsCaress = '4. Baal`s Caress';
  Quietus_BaalsCaress_Desc = NoLOC;
  Quietus_TasteofDeath = '5. Taste of Death';
  Quietus_TasteofDeath_Desc = NoLOC;
  Serpentis_TheEyesoftheSerpent = '1. The Eyes of the Serpent';
  Serpentis_TheEyesoftheSerpent_Desc = NoLOC;
  Serpentis_TheTongueoftheAsp = '2. The Tongue of the Asp';
  Serpentis_TheTongueoftheAsp_Desc = NoLOC;
  Serpentis_SkinoftheAdder = '3. Skin of the Adder';
  Serpentis_SkinoftheAdder_Desc = NoLOC;
  Serpentis_TheFormoftheCobra = '4. The Form of the Cobra';
  Serpentis_TheFormoftheCobra_Desc = NoLOC;
  Serpentis_TheHeartofDarkness = '5. The Heart of Darkness';
  Serpentis_TheHeartofDarkness_Desc = NoLOC;
  Necromancy_SepulchrePath = 'Sepulchre Path';
  Necromancy_SepulchrePath_Desc = NoLOC;
  Necromancy_BonePath = 'Bone Path';
  Necromancy_BonePath_Desc = NoLOC;
  Necromancy_AshPath = 'Ash Path';
  Necromancy_AshPath_Desc = NoLOC;
  Necromancy_VitreousPath = 'Vitreous Path';
  Necromancy_VitreousPath_Desc = NoLOC;
  Necromancy_CenotaphPath = 'Cenotaph Path';
  Necromancy_CenotaphPath_Desc = NoLOC;
  Necromancy_MortuusPath = 'Mortuus Path';
  Necromancy_MortuusPath_Desc = NoLOC;
  Thaumaturgy_ElementalMastery = 'Elemental Mastery';
  Thaumaturgy_ElementalMastery_Desc = NoLOC;
  Thaumaturgy_TheMovementoftheMind = 'The Movement of the Mind';
  Thaumaturgy_TheMovementoftheMind_Desc = NoLOC;
  Thaumaturgy_TheGreenPath = 'The Green Path';
  Thaumaturgy_TheGreenPath_Desc = NoLOC;
  Thaumaturgy_TheLureofFlames = 'The Lure of Flames';
  Thaumaturgy_TheLureofFlames_Desc = NoLOC;
  Thaumaturgy_ThePathofBlood = 'The Path of Blood';
  Thaumaturgy_ThePathofBlood_Desc = NoLOC;
  Thaumaturgy_PathofWeatherControl = 'Path of Weather Control';
  Thaumaturgy_PathofWeatherControl_Desc = NoLOC;
  Thaumaturgy_ThePathofTechnomancy = 'The Path of Technomancy';
  Thaumaturgy_ThePathofTechnomancy_Desc = NoLOC;
  Thaumaturgy_ThePathofConjuring = 'The Path of Conjuring';
  Thaumaturgy_ThePathofConjuring_Desc = NoLOC;
  Thaumaturgy_HandsofDestruction = 'Hands of Destruction';
  Thaumaturgy_HandsofDestruction_Desc = NoLOC;
  Thaumaturgy_ThePathofCorruption = 'The Path of Corruption';
  Thaumaturgy_ThePathofCorruption_Desc = NoLOC;
  Thaumaturgy_PathofNeptunesMight = 'Path of Neptune`s Might';
  Thaumaturgy_PathofNeptunesMight_Desc = NoLOC;
  Thaumaturgy_PathoftheLevinbolt = 'Path of the Levinbolt';
  Thaumaturgy_PathoftheLevinbolt_Desc = NoLOC;
  Thaumaturgy_SpiritManipulation = 'Spirit Manipulation';
  Thaumaturgy_SpiritManipulation_Desc = NoLOC;
  Thaumaturgy_PathofShadowcrafting = 'Path of Shadowcrafting';
  Thaumaturgy_PathofShadowcrafting_Desc = NoLOC;
  Thaumaturgy_PathofTransformation = 'Path of Transformation';
  Thaumaturgy_PathofTransformation_Desc = NoLOC;
  Thaumaturgy_PathoftheTraveller = 'Path of the Traveller';
  Thaumaturgy_PathoftheTraveller_Desc = NoLOC;
  Thaumaturgy_PathoftheInnerSilence = 'Path of the Inner Silence';
  Thaumaturgy_PathoftheInnerSilence_Desc = NoLOC;
  Thaumaturgy_PathoftheAeolus = 'Path of the Aeolus';
  Thaumaturgy_PathoftheAeolus_Desc = NoLOC;
  Thaumaturgy_PathoftheQuickeningMind = 'Path of the Quickening Mind';
  Thaumaturgy_PathoftheQuickeningMind_Desc = NoLOC;
  Thaumaturgy_PathofLuminescence = 'Path of Luminescence';
  Thaumaturgy_PathofLuminescence_Desc = NoLOC;
  Thaumaturgy_PathoftheBloodRose = 'Path of the Blood Rose';
  Thaumaturgy_PathoftheBloodRose_Desc = NoLOC;
  Thaumaturgy_PathofNaturesTouch = 'Path of Nature`s Touch';
  Thaumaturgy_PathofNaturesTouch_Desc = NoLOC;
  Thaumaturgy_PathofDreams = 'Path of Dreams';
  Thaumaturgy_PathofDreams_Desc = NoLOC;
  Thaumaturgy_PathofVoodoo = 'Path of Voodoo';
  Thaumaturgy_PathofVoodoo_Desc = NoLOC;

  MeritType_Physical = 'Common (Physical)';
  MeritType_Mental = 'Common (Mental)';
  MeritType_Social = 'Common (Social)';
  MeritType_Supernatural = 'Common (Supernatural)';

  Merit_AcuteSense = 'Acute Sense';
  Merit_AcuteSense_Desc = NoLOC;
  Merit_Ambidextrous = 'Ambidextrous';
  Merit_Ambidextrous_Desc = NoLOC;
  Merit_EatFood = 'Eat Food';
  Merit_EatFood_Desc = NoLOC;
  Merit_CatlikeBalance = 'Catlike Balance';
  Merit_CatlikeBalance_Desc = NoLOC;
  Merit_BlushofHealth = 'Blush of Health';
  Merit_BlushofHealth_Desc = NoLOC;
  Merit_EnchantingVoice = 'Enchanting Voice';
  Merit_EnchantingVoice_Desc = NoLOC;
  Merit_Daredevil = 'Daredevil';
  Merit_Daredevil_Desc = NoLOC;
  Merit_EfficientDigestion = 'Efficient Digestion';
  Merit_EfficientDigestion_Desc = NoLOC;
  Merit_HugeSize = 'Huge Size';
  Merit_HugeSize_Desc = NoLOC;
  Merit_SmelloftheGrave = 'Smell of the Grave';
  Merit_SmelloftheGrave_Desc = NoLOC;
  Merit_Short = 'Short';
  Merit_Short_Desc = NoLOC;
  Merit_HardofHearing = 'Hard of Hearing';
  Merit_HardofHearing_Desc = NoLOC;
  Merit_14thGeneration = '14th Generation';
  Merit_14thGeneration_Desc = NoLOC;
  Merit_InfectiousBite = 'Infectious Bite';
  Merit_InfectiousBite_Desc = NoLOC;
  Merit_BadSight = 'Bad Sight';
  Merit_BadSight_Desc = NoLOC;
  Merit_OneEye = 'One Eye';
  Merit_OneEye_Desc = NoLOC;
  Merit_Disfigured = 'Disfigured';
  Merit_Disfigured_Desc = NoLOC;
  Merit_Child = 'Child';
  Merit_Child_Desc = NoLOC;
  Merit_Deformity = 'Deformity';
  Merit_Deformity_Desc = NoLOC;
  Merit_Lame = 'Lame';
  Merit_Lame_Desc = NoLOC;
  Merit_Monstrous = 'Monstrous';
  Merit_Monstrous_Desc = NoLOC;
  Merit_PermanentWound = 'Permanent Wound';
  Merit_PermanentWound_Desc = NoLOC;
  Merit_SlowHealing = 'Slow Healing';
  Merit_SlowHealing_Desc = NoLOC;
  Merit_Addiction = 'Addiction';
  Merit_Addiction_Desc = NoLOC;
  Merit_Mute = 'Mute';
  Merit_Mute_Desc = NoLOC;
  Merit_ThinBlood = 'Thin Blood';
  Merit_ThinBlood_Desc = NoLOC;
  Merit_DiseaseCarrier = 'Disease Carrier';
  Merit_DiseaseCarrier_Desc = NoLOC;
  Merit_Deaf = 'Deaf';
  Merit_Deaf_Desc = NoLOC;
  Merit_FleshoftheCorpse = 'Flesh of the Corpse';
  Merit_FleshoftheCorpse_Desc = NoLOC;
  Merit_Blind = 'Blind';
  Merit_Blind_Desc = NoLOC;
  Merit_CommonSense = 'Common Sense';
  Merit_CommonSense_Desc = NoLOC;
  Merit_Concentration = 'Concentration';
  Merit_Concentration_Desc = NoLOC;
  Merit_TimeSense = 'Time Sense';
  Merit_TimeSense_Desc = NoLOC;
  Merit_CodeofHonor = 'Code of Honor';
  Merit_CodeofHonor_Desc = NoLOC;
  Merit_EideticMemory = 'Eidetic Memory';
  Merit_EideticMemory_Desc = NoLOC;
  Merit_LightSleeper = 'Light Sleeper';
  Merit_LightSleeper_Desc = NoLOC;
  Merit_NaturalLinguist = 'Natural Linguist';
  Merit_NaturalLinguist_Desc = NoLOC;
  Merit_CalmHeart = 'Calm Heart';
  Merit_CalmHeart_Desc = NoLOC;
  Merit_IronWill = 'Iron Will';
  Merit_IronWill_Desc = NoLOC;
  Merit_DeepSleeper = 'Deep Sleeper';
  Merit_DeepSleeper_Desc = NoLOC;
  Merit_Nightmares = 'Nightmares';
  Merit_Nightmares_Desc = NoLOC;
  Merit_Phobia = 'Phobia';
  Merit_Phobia_Desc = NoLOC;
  Merit_PreyExclusion = 'Prey Exclusion';
  Merit_PreyExclusion_Desc = NoLOC;
  Merit_Shy = 'Shy';
  Merit_Shy_Desc = NoLOC;
  Merit_SoftHearted = 'Soft-Hearted';
  Merit_SoftHearted_Desc = NoLOC;
  Merit_SpeechImpediment = 'Speech Impediment';
  Merit_SpeechImpediment_Desc = NoLOC;
  Merit_ShortFuse = 'Short Fuse';
  Merit_ShortFuse_Desc = NoLOC;
  Merit_Territorial = 'Territorial';
  Merit_Territorial_Desc = NoLOC;
  Merit_Vengeful = 'Vengeful';
  Merit_Vengeful_Desc = NoLOC;
  Merit_Amnesia = 'Amnesia';
  Merit_Amnesia_Desc = NoLOC;
  Merit_Lunacy = 'Lunacy';
  Merit_Lunacy_Desc = NoLOC;
  Merit_WeakWilled = 'Weak-Willed';
  Merit_WeakWilled_Desc = NoLOC;
  Merit_ConspicuousConsumption = 'Conspicuous Consumption';
  Merit_ConspicuousConsumption_Desc = NoLOC;
  Merit_PrestigiousSire = 'Prestigious Sire';
  Merit_PrestigiousSire_Desc = NoLOC;
  Merit_NaturalLeader = 'Natural Leader';
  Merit_NaturalLeader_Desc = NoLOC;
  Merit_DebtofGratitude = 'Debt of Gratitude';
  Merit_DebtofGratitude_Desc = NoLOC;
  Merit_DarkSecret = 'Dark Secret';
  Merit_DarkSecret_Desc = NoLOC;
  Merit_InfamousSire = 'Infamous Sire';
  Merit_InfamousSire_Desc = NoLOC;
  Merit_MistakenIdentity = 'Mistaken Identity';
  Merit_MistakenIdentity_Desc = NoLOC;
  Merit_SiresResentment = 'Sire`s Resentment';
  Merit_SiresResentment_Desc = NoLOC;
  Merit_Enemy = 'Enemy';
  Merit_Enemy_Desc = NoLOC;
  Merit_Hunted = 'Hunted';
  Merit_Hunted_Desc = NoLOC;
  Merit_ProbationarySectMember = 'Probationary Sect Member';
  Merit_ProbationarySectMember_Desc = NoLOC;
  Merit_Medium = 'Medium';
  Merit_Medium_Desc = NoLOC;
  Merit_MagicResistance = 'Magic Resistance';
  Merit_MagicResistance_Desc = NoLOC;
  Merit_OracularAbility = 'Oracular Ability';
  Merit_OracularAbility_Desc = NoLOC;
  Merit_SpiritMentor = 'Spirit Mentor';
  Merit_SpiritMentor_Desc = NoLOC;
  Merit_Unbondable = 'Unbondable';
  Merit_Unbondable_Desc = NoLOC;
  Merit_Lucky = 'Lucky';
  Merit_Lucky_Desc = NoLOC;
  Merit_TrueLove = 'True Love';
  Merit_TrueLove_Desc = NoLOC;
  Merit_NineLives = 'Nine Lives';
  Merit_NineLives_Desc = NoLOC;
  Merit_TrueFaith = 'True Faith';
  Merit_TrueFaith_Desc = NoLOC;
  Merit_TouchofFrost = 'Touch of Frost';
  Merit_TouchofFrost_Desc = NoLOC;
  Merit_RepulsedbyGarlic = 'Repulsed by Garlic';
  Merit_RepulsedbyGarlic_Desc = NoLOC;
  Merit_Cursed = 'Cursed';
  Merit_Cursed_Desc = NoLOC;
  Merit_CastNoReflection = 'Cast No Reflection';
  Merit_CastNoReflection_Desc = NoLOC;
  Merit_EeriePresence = 'Eerie Presence';
  Merit_EeriePresence_Desc = NoLOC;
  Merit_RepelledbyCrosses = 'Repelled by Crosses';
  Merit_RepelledbyCrosses_Desc = NoLOC;
  Merit_CantCrossRunningWater = 'Can`t Cross Running Water';
  Merit_CantCrossRunningWater_Desc = NoLOC;
  Merit_Haunted = 'Haunted';
  Merit_Haunted_Desc = NoLOC;
  Merit_GridoftheDamned = 'Grid of the Damned';
  Merit_GridoftheDamned_Desc = NoLOC;
  Merit_DarkFate = 'Dark Fate';
  Merit_DarkFate_Desc = NoLOC;
  Merit_LightSensitive = 'Light-Sensitive';
  Merit_LightSensitive_Desc = NoLOC;
  Merit_ImmaculateAura = 'Immaculate Aura';
  Merit_ImmaculateAura_Desc = NoLOC;
  Merit_BenevolentBlood = 'Benevolent Blood';
  Merit_BenevolentBlood_Desc = NoLOC;
  Merit_DeadenedNerves = 'Deadened Nerves';
  Merit_DeadenedNerves_Desc = NoLOC;
  Merit_DisembodiedMentor = 'Disembodied Mentor';
  Merit_DisembodiedMentor_Desc = NoLOC;
  Merit_SympatheticBond = 'Sympathetic Bond';
  Merit_SympatheticBond_Desc = NoLOC;
  Merit_Stigmata = 'Stigmata';
  Merit_Stigmata_Desc = NoLOC;
  Merit_Infectious = 'Infectious';
  Merit_Infectious_Desc = NoLOC;
  Merit_PaleAura = 'Pale Aura';
  Merit_PaleAura_Desc = NoLOC;
  Merit_BloodFlawImmunity = 'Blood Flaw Immunity';
  Merit_BloodFlawImmunity_Desc = NoLOC;
  Merit_BenevolentDomitor = 'Benevolent Domitor';
  Merit_BenevolentDomitor_Desc = NoLOC;
  Merit_Kinfolk = 'Kinfolk';
  Merit_Kinfolk_Desc = NoLOC;
  Merit_SupernaturalCompanion = 'Supernatural Companion';
  Merit_SupernaturalCompanion_Desc = NoLOC;
  Merit_TrueGypsy = 'True Gypsy';
  Merit_TrueGypsy_Desc = NoLOC;
  Merit_GhoulUnbondable = 'Unbondable (Ghoul)';
  Merit_GhoulUnbondable_Desc = NoLOC;
  Merit_VicissitudeVision = 'Vicissitude Modifications (Vision)';
  Merit_VicissitudeVision_Desc = NoLOC;
  Merit_VicissitudeFangs = 'Vicissitude Modifications (Fangs)';
  Merit_VicissitudeFangs_Desc = NoLOC;
  Merit_VicissitudeDigestive = 'Vicissitude Modifications (Digestive)';
  Merit_VicissitudeDigestive_Desc = NoLOC;
  Merit_VicissitudeSpurs = 'Vicissitude Modifications (Spurs)';
  Merit_VicissitudeSpurs_Desc = NoLOC;
  Merit_VicissitudeCarapace = 'Vicissitude Modifications (Carapace)';
  Merit_VicissitudeCarapace_Desc = NoLOC;
  Merit_VicissitudePatagia = 'Vicissitude Modifications (Patagia)';
  Merit_VicissitudePatagia_Desc = NoLOC;
  Merit_VirulentStrike = 'Virulent Strike';
  Merit_VirulentStrike_Desc = NoLOC;
  Merit_ArtificiallyAged = 'Artificially Aged';
  Merit_ArtificiallyAged_Desc = NoLOC;
  Merit_DomitorPariah = 'Domitor Pariah';
  Merit_DomitorPariah_Desc = NoLOC;
  Merit_RomanticNotions = 'Romantic Notions';
  Merit_RomanticNotions_Desc = NoLOC;
  Merit_VitaeSink = 'Vitae Sink';
  Merit_VitaeSink_Desc = NoLOC;
  Merit_MagicalAddict = 'Magical Addict';
  Merit_MagicalAddict_Desc = NoLOC;
  Merit_Unbroken = 'Unbroken';
  Merit_Unbroken_Desc = NoLOC;
  Merit_Paragon = 'Paragon';
  Merit_Paragon_Desc = NoLOC;
  Merit_LizardLimbs = 'Lizard Limbs';
  Merit_LizardLimbs_Desc = NoLOC;
  Merit_LongFingers = 'Long Fingers';
  Merit_LongFingers_Desc = NoLOC;
  Merit_OversizedFangs = 'Oversized Fangs';
  Merit_OversizedFangs_Desc = NoLOC;
  Merit_Piscine = 'Piscine';
  Merit_Piscine_Desc = NoLOC;
  Merit_Slimy = 'Slimy';
  Merit_Slimy_Desc = NoLOC;
  Merit_GapingMaw = 'Gaping Maw';
  Merit_GapingMaw_Desc = NoLOC;
  Merit_ProjectiveVomiting = 'Projective Vomiting';
  Merit_ProjectiveVomiting_Desc = NoLOC;
  Merit_SleepUnseen = 'Sleep Unseen';
  Merit_SleepUnseen_Desc = NoLOC;
  Merit_ToughHide = 'Tough Hide';
  Merit_ToughHide_Desc = NoLOC;
  Merit_FalseReflection = 'False Reflection';
  Merit_FalseReflection_Desc = NoLOC;
  Merit_FoulBlood = 'Foul Blood';
  Merit_FoulBlood_Desc = NoLOC;
  Merit_ReptileBuddy = 'Reptile Buddy';
  Merit_ReptileBuddy_Desc = NoLOC;
  Merit_Patagia = 'Patagia';
  Merit_Patagia_Desc = NoLOC;
  Merit_RuggedBadLooks = 'Rugged Bad Looks';
  Merit_RuggedBadLooks_Desc = NoLOC;
  Merit_BluntFangs = 'Blunt Fangs';
  Merit_BluntFangs_Desc = NoLOC;
  Merit_InfamousAutarkis = 'Infamous Autarkis';
  Merit_InfamousAutarkis_Desc = NoLOC;
  Merit_Stench = 'Stench';
  Merit_Stench_Desc = NoLOC;
  Merit_Anosmia = 'Anosmia';
  Merit_Anosmia_Desc = NoLOC;
  Merit_ParasiticInfestation = 'Parasitic Infestation';
  Merit_ParasiticInfestation_Desc = NoLOC;
  Merit_EnemyBlood = 'Enemy Blood';
  Merit_EnemyBlood_Desc = NoLOC;
  Merit_Necrophile = 'Necrophile';
  Merit_Necrophile_Desc = NoLOC;
  Merit_WitheredLeg = 'Withered Leg';
  Merit_WitheredLeg_Desc = NoLOC;
  Merit_Putrescent = 'Putrescent';
  Merit_Putrescent_Desc = NoLOC;
  Merit_Traitor = 'Traitor';
  Merit_Traitor_Desc = NoLOC;
  Merit_Contagious = 'Contagious';
  Merit_Contagious_Desc = NoLOC;
  Merit_Incoherent = 'Incoherent';
  Merit_Incoherent_Desc = NoLOC;
  Merit_AttunedTaste = 'Attuned Taste';
  Merit_AttunedTaste_Desc = NoLOC;
  Merit_EmbracedWithouttheCup = 'Embraced Without the Cup';
  Merit_EmbracedWithouttheCup_Desc = NoLOC;
  Merit_BoundtotheCouncil = 'Bound to the Council';
  Merit_BoundtotheCouncil_Desc = NoLOC;
  Merit_DoubleBetrayer = 'Double Betrayer';
  Merit_DoubleBetrayer_Desc = NoLOC;
  Merit_ThaumaturgicallyInept = 'Thaumaturgically Inept';
  Merit_ThaumaturgicallyInept_Desc = NoLOC;
  Merit_PainTolerance = 'Pain Tolerance';
  Merit_PainTolerance_Desc = NoLOC;
  Merit_DraconsTemperament = 'Dracon`s Temperament';
  Merit_DraconsTemperament_Desc = NoLOC;
  Merit_HavenAffinity = 'Haven Affinity';
  Merit_HavenAffinity_Desc = NoLOC;
  Merit_RevenantDisciplines = 'Revenant Disciplines';
  Merit_RevenantDisciplines_Desc = NoLOC;
  Merit_AncestralSoilDependence = 'Ancestral Soil Dependence';
  Merit_AncestralSoilDependence_Desc = NoLOC;
  Merit_Scarface = 'Scarface';
  Merit_Scarface_Desc = NoLOC;
  Merit_RevenantWeakness = 'Revenant Weakness';
  Merit_RevenantWeakness_Desc = NoLOC;
  Merit_Consumption = 'Consumption';
  Merit_Consumption_Desc = NoLOC;
  Merit_WeatherSense = 'Weather Sense';
  Merit_WeatherSense_Desc = NoLOC;
  Merit_ControllableNightSight = 'Controllable Night Sight';
  Merit_ControllableNightSight_Desc = NoLOC;
  Merit_PelagicHarmony = 'Pelagic Harmony';
  Merit_PelagicHarmony_Desc = NoLOC;
  Merit_PoseidonsCall = 'Poseidon`s Call';
  Merit_PoseidonsCall_Desc = NoLOC;
  Merit_UncontrollableNightSight = 'Uncontrollable Night Sight';
  Merit_UncontrollableNightSight_Desc = NoLOC;
  Merit_PelagicCompulsion = 'Pelagic Compulsion';
  Merit_PelagicCompulsion_Desc = NoLOC;
  Merit_DeathsReflection = 'Death`s Reflection';
  Merit_DeathsReflection_Desc = NoLOC;
  Merit_ConsanguineousResistance = 'Consanguineous Resistance';
  Merit_ConsanguineousResistance_Desc = NoLOC;
  Merit_ProxyKissed = 'Proxy Kissed';
  Merit_ProxyKissed_Desc = NoLOC;
  Merit_SanguineIncongruity = 'Sanguine Incongruity';
  Merit_SanguineIncongruity_Desc = NoLOC;
  Merit_Inbred = 'Inbred';
  Merit_Inbred_Desc = NoLOC;
  Merit_ShadowWalker = 'Shadow Walker';
  Merit_ShadowWalker_Desc = NoLOC;
  Merit_15thGeneration = '15th Generation';
  Merit_15thGeneration_Desc = NoLOC;
  Merit_RavagingYears = 'Ravaging Years';
  Merit_RavagingYears_Desc = NoLOC;
  Merit_Hemetic = 'Hemetic';
  Merit_Hemetic_Desc = NoLOC;
  Merit_ClanWeakness = 'Clan Weakness';
  Merit_ClanWeakness_Desc = NoLOC;
  Merit_Decrepitude = 'Decrepitude';
  Merit_Decrepitude_Desc = NoLOC;
  Merit_Fangless = 'Fangless';
  Merit_Fangless_Desc = NoLOC;
  Merit_FlawsofSuperstition = 'Flaws of Superstition';
  Merit_FlawsofSuperstition_Desc = NoLOC;
  Merit_Ward = 'Ward';
  Merit_Ward_Desc = NoLOC;
  Merit_PerceiveVampires = 'Perceive Vampires';
  Merit_PerceiveVampires_Desc = NoLOC;
  Merit_FragileBones = 'Fragile Bones';
  Merit_FragileBones_Desc = NoLOC;

  Merit_Bruiser = 'Bruiser';
  Merit_Bruiser_Desc = NoLOC;
  Merit_FriendlyFace = 'Friendly Face';
  Merit_FriendlyFace_Desc = NoLOC;
  Merit_Twitch = 'Twitch';
  Merit_Twitch_Desc = NoLOC;
  Merit_DulledBite = 'Dulled Bite';
  Merit_DulledBite_Desc = NoLOC;
  Merit_OpenWound = 'Open Wound';
  Merit_OpenWound_Desc = NoLOC;
  Merit_PermanentFangs = 'Permanent Fangs';
  Merit_PermanentFangs_Desc = NoLOC;
  Merit_GlowingEyes = 'Glowing Eyes';
  Merit_GlowingEyes_Desc = NoLOC;
  Merit_ColdlyLogical = 'Coldly Logical';
  Merit_ColdlyLogical_Desc = NoLOC;
  Merit_UsefulKnowledge = 'Useful Knowledge';
  Merit_UsefulKnowledge_Desc = NoLOC;
  Merit_ComputerAptitude = 'Computer Aptitude';
  Merit_ComputerAptitude_Desc = NoLOC;
  Merit_Precocious = 'Precocious';
  Merit_Precocious_Desc = NoLOC;
  Merit_Impatient = 'Impatient';
  Merit_Impatient_Desc = NoLOC;
  Merit_Unconvinced = 'Unconvinced';
  Merit_Unconvinced_Desc = NoLOC;
  Merit_Stereotype = 'Stereotype';
  Merit_Stereotype_Desc = NoLOC;
  Merit_ThirstForInnocence = 'ThirstForInnocence';
  Merit_ThirstForInnocence_Desc = NoLOC;
  Merit_VictimoftheMasquerade = 'VictimoftheMasquerade';
  Merit_VictimoftheMasquerade_Desc = NoLOC;
  Merit_GuiltWracked = 'Guilt-Wracked';
  Merit_GuiltWracked_Desc = NoLOC;
  Merit_ElysiumRegular = 'Elysium Regular';
  Merit_ElysiumRegular_Desc = NoLOC;
  Merit_FormerGhoul = 'Former Ghoul';
  Merit_FormerGhoul_Desc = NoLOC;
  Merit_Harmless = 'Harmless';
  Merit_Harmless_Desc = NoLOC;
  Merit_Protege = 'Protégé';
  Merit_Protege_Desc = NoLOC;
  Merit_Rep = 'Rep';
  Merit_Rep_Desc = NoLOC;
  Merit_SabbatSurvivor = 'Sabbat Survivor';
  Merit_SabbatSurvivor_Desc = NoLOC;
  Merit_Boon = 'Boon';
  Merit_Boon_Desc = NoLOC;
  Merit_Bullyboy = 'Bullyboy';
  Merit_Bullyboy_Desc = NoLOC;
  Merit_OldPal = 'Old Pal';
  Merit_OldPal_Desc = NoLOC;
  Merit_OpenRoad = 'Open Road';
  Merit_OpenRoad_Desc = NoLOC;
  Merit_ScholarofEnemies = 'Scholar of Enemies';
  Merit_ScholarofEnemies_Desc = NoLOC;
  Merit_SheriffsFriend = 'Sheriff’s Friend';
  Merit_SheriffsFriend_Desc = NoLOC;
  Merit_Domain = 'Domain';
  Merit_Domain_Desc = NoLOC;
  Merit_AlternateIndentify = 'Alternate Indentify';
  Merit_AlternateIndentify_Desc = NoLOC;
  Merit_FriendoftheUnderground = 'FriendoftheUnderground';
  Merit_FriendoftheUnderground_Desc = NoLOC;
  Merit_Mole = 'Mole';
  Merit_Mole_Desc = NoLOC;
  Merit_RisingStar = 'Rising Star';
  Merit_RisingStar_Desc = NoLOC;
  Merit_HolderofOffice = 'Holder of Office';
  Merit_HolderofOffice_Desc = NoLOC;
  Merit_ClanFriendship = 'Clan Friendship';
  Merit_ClanFriendship_Desc = NoLOC;
  Merit_BrokenBond = 'Broken Bond';
  Merit_BrokenBond_Desc = NoLOC;
  Merit_PrimogenFriendship = 'Primogen Friendship';
  Merit_PrimogenFriendship_Desc = NoLOC;
  Merit_Harpy = 'Harpy';
  Merit_Harpy_Desc = NoLOC;
  Merit_Primogen = 'Primogen';
  Merit_Primogen_Desc = NoLOC;
  Merit_BotchedPresentation = 'Botched Presentation';
  Merit_BotchedPresentation_Desc = NoLOC;
  Merit_Expendable = 'Expendable';
  Merit_Expendable_Desc = NoLOC;
  Merit_InCompleteUnderstanding = 'In Complete Understanding';
  Merit_InCompleteUnderstanding_Desc = NoLOC;
  Merit_NewArrival = 'New Arrival';
  Merit_NewArrival_Desc = NoLOC;
  Merit_NewKid = 'New Kid';
  Merit_NewKid_Desc = NoLOC;
  Merit_RecruitmentTraget = 'Recruitment Traget';
  Merit_RecruitmentTraget_Desc = NoLOC;
  Merit_Sympathizer = 'Sympathizer';
  Merit_Sympathizer_Desc = NoLOC;
  Merit_Bound = 'Bound';
  Merit_Bound_Desc = NoLOC;
  Merit_Catspaw = 'Catspaw';
  Merit_Catspaw_Desc = NoLOC;
  Merit_EscapeTarget = 'Escape Target';
  Merit_EscapeTarget_Desc = NoLOC;
  Merit_Failure = 'Failure';
  Merit_Failure_Desc = NoLOC;
  Merit_MasqueradeBreaker = 'Masquerade Breaker';
  Merit_MasqueradeBreaker_Desc = NoLOC;
  Merit_OldFlame = 'Old Flame';
  Merit_OldFlame_Desc = NoLOC;
  Merit_RivalSires = 'Rival Sires';
  Merit_RivalSires_Desc = NoLOC;
  Merit_Uppity = 'Uppity';
  Merit_Uppity_Desc = NoLOC;
  Merit_DisgraceTotheBlood = 'Disgrace To the Blood';
  Merit_DisgraceTotheBlood_Desc = NoLOC;
  Merit_FormerPrince = 'Former Prince';
  Merit_FormerPrince_Desc = NoLOC;
  Merit_HuntedLikeADog = 'Hunted Like A Dog';
  Merit_HuntedLikeADog_Desc = NoLOC;
  Merit_Narc = 'Narc';
  Merit_Narc_Desc = NoLOC;
  Merit_SleepingWiththeEnemy = 'Sleeping With the Enemy';
  Merit_SleepingWiththeEnemy_Desc = NoLOC;
  Merit_ClanEnmity = 'Clan Enmity';
  Merit_ClanEnmity_Desc = NoLOC;
  Merit_LoathsomeRegnat = 'Loathsome Regnat';
  Merit_LoathsomeRegnat_Desc = NoLOC;
  Merit_Overextended = 'Overextended';
  Merit_Overextended_Desc = NoLOC;
  Merit_BloodHunted = 'Blood Hunted';
  Merit_BloodHunted_Desc = NoLOC;
  Merit_Laughingstock = 'Laughingstock';
  Merit_Laughingstock_Desc = NoLOC;
  Merit_RedList = 'Red List';
  Merit_RedList_Desc = NoLOC;
  Merit_DeceptiveAura = 'Deceptive Aura';
  Merit_DeceptiveAura_Desc = NoLOC;
  Merit_HealingTouch = 'Healing Touch';
  Merit_HealingTouch_Desc = NoLOC;
  Merit_InoffensiveToAnimals = 'Inoffensive To Animals';
  Merit_InoffensiveToAnimals_Desc = NoLOC;
  Merit_HiddenDiablerie = 'Hidden Diablerie';
  Merit_HiddenDiablerie_Desc = NoLOC;
  Merit_AdditionalDiscipline = 'Additional Discipline';
  Merit_AdditionalDiscipline_Desc = NoLOC;
  Merit_ColdBreeze = 'Cold Breeze';
  Merit_ColdBreeze_Desc = NoLOC;
  Merit_BeaconoftheUnholy = 'Beacon of the Unholy';
  Merit_BeaconoftheUnholy_Desc = NoLOC;
  Merit_Deathsight = 'Deathsight';
  Merit_Deathsight_Desc = NoLOC;
  Merit_LordoftheFlies = 'Lord of the Flies';
  Merit_LordoftheFlies_Desc = NoLOC;
  Merit_EarlyRiser = 'Early Riser';
  Merit_EarlyRiser_Desc = NoLOC;
  Merit_VulnerabilitytoSilver = 'Vulnerability to Silver';
  Merit_VulnerabilitytoSilver_Desc = NoLOC;
  Merit_Lazy = 'Lazy';
  Merit_Lazy_Desc = NoLOC;
  Merit_InfertileVitae = 'Infertile Vitae';
  Merit_InfertileVitae_Desc = NoLOC;
  Merit_Sanctity = 'Sanctity';
  Merit_Sanctity_Desc = NoLOC;
  Merit_SpecialResponsibility = 'Special Responsibility';
  Merit_SpecialResponsibility_Desc = NoLOC;
  Merit_Introspection = 'Introspection';
  Merit_Introspection_Desc = NoLOC;
  Merit_Flashbacks = 'Flashbacks';
  Merit_Flashbacks_Desc = NoLOC;
  Merit_Holdings = 'Holdings';
  Merit_Holdings_Desc = NoLOC;
  Merit_MummyCompanion = 'Mummy Companion';
  Merit_MummyCompanion_Desc = NoLOC;
  Merit_Paramour = 'Paramour';
  Merit_Paramour_Desc = NoLOC;
  Merit_LimitedParanoia = 'Paranoia, Limited';
  Merit_LimitedParanoia_Desc = NoLOC;
  Merit_Patience = 'Patience';
  Merit_Patience_Desc = NoLOC;
  Merit_PowerfulChilde = 'Powerful Childe';
  Merit_PowerfulChilde_Desc = NoLOC;
  Merit_PrestationGifts = 'Prestation Gifts';
  Merit_PrestationGifts_Desc = NoLOC;
  Merit_BastardChilder = 'Bastard Childer';
  Merit_BastardChilder_Desc = NoLOC;
  Merit_VengefulChilde = 'Childe, Vengeful';
  Merit_VengefulChilde_Desc = NoLOC;
  Merit_DeathWish = 'Death Wish';
  Merit_DeathWish_Desc = NoLOC;
  Merit_KnownDiabolist = 'Diabolist, Known';
  Merit_KnownDiabolist_Desc = NoLOC;
  Merit_SecretDiabolist = 'Diabolist, Secret';
  Merit_SecretDiabolist_Desc = NoLOC;
  Merit_EmotionalIsolation = 'Emotional Isolation';
  Merit_EmotionalIsolation_Desc = NoLOC;
  Merit_Ennui = 'Ennui';
  Merit_Ennui_Desc = NoLOC;
  Merit_MatricidePatricide = 'Matricide / Patricide';
  Merit_MatricidePatricide_Desc = NoLOC;
  Merit_JiltedParamour = 'Paramour, Jilted';
  Merit_JiltedParamour_Desc = NoLOC;
  Merit_ExtremeParanoia = 'Paranoia, Extreme';
  Merit_ExtremeParanoia_Desc = NoLOC;
  Merit_Poverty = 'Poverty';
  Merit_Poverty_Desc = NoLOC;
  Merit_PrestationDebt = 'Prestation Debt';
  Merit_PrestationDebt_Desc = NoLOC;
  Merit_RecentlyArisen = 'Recently Arisen';
  Merit_RecentlyArisen_Desc = NoLOC;
  Merit_Routine = 'Routine';
  Merit_Routine_Desc = NoLOC;
  Merit_Vainglorious = 'Vainglorious';
  Merit_Vainglorious_Desc = NoLOC;
  Merit_LoyalChilde = 'Childe, Loyal';
  Merit_LoyalChilde_Desc = NoLOC;
  Merit_Enlightened = 'Enlightened';
  Merit_Enlightened_Desc = NoLOC;

  Derangement_ObsessiveCompulsive = 'Obsessive/Compulsive';
  Derangement_ObsessiveCompulsive_Desc = NoLOC;
  Derangement_MultiplePersonalities = 'Multiple Personalities';
  Derangement_MultiplePersonalities_Desc = NoLOC;
  Derangement_Schizophrenia = 'Schizophrenia';
  Derangement_Schizophrenia_Desc = NoLOC;
  Derangement_Paranoia = 'Paranoia';
  Derangement_Paranoia_Desc = NoLOC;
  Derangement_Megalomania = 'Megalomania';
  Derangement_Megalomania_Desc = NoLOC;
  Derangement_Bulimia = 'Bulimia';
  Derangement_Bulimia_Desc = NoLOC;
  Derangement_Hysteria = 'Hysteria';
  Derangement_Hysteria_Desc = NoLOC;
  Derangement_ManicDepression = 'Manic-Depression';
  Derangement_ManicDepression_Desc = NoLOC;
  Derangement_Fugue = 'Fugue';
  Derangement_Fugue_Desc = NoLOC;
  Derangement_SanguinaryAnimism = 'Sanguinary Animism';
  Derangement_SanguinaryAnimism_Desc = NoLOC;
  Derangement_Berserk = 'Berserk';
  Derangement_Berserk_Desc = NoLOC;
  Derangement_Bloodweats = 'Blood Sweats';
  Derangement_Bloodweats_Desc = NoLOC;
  Derangement_Gluttony = 'Gluttony';
  Derangement_Gluttony_Desc = NoLOC;
  Derangement_Overcompensation = 'Overcompensation';
  Derangement_Overcompensation_Desc = NoLOC;
  Derangement_Phobia = 'Phobia (Derangement)';
  Derangement_Phobia_Desc = NoLOC;
  Derangement_Desensitization = 'Desensitization';
  Derangement_Desensitization_Desc = NoLOC;
  Derangement_DisassociativeBloodSpending = 'Disassociative Blood-Spending';
  Derangement_DisassociativeBloodSpending_Desc = NoLOC;
  Derangement_Masochism = 'Masochism';
  Derangement_Masochism_Desc = NoLOC;
  Derangement_MemoryLapses = 'Memory Lapses';
  Derangement_MemoryLapses_Desc = NoLOC;
  Derangement_PowerObjectFixation = 'Power-Object Fixation';
  Derangement_PowerObjectFixation_Desc = NoLOC;
  Derangement_Regression = 'Regression';
  Derangement_Regression_Desc = NoLOC;
  Derangement_SelfAnnihilationImpulse = 'Self-Annihilation Impulse';
  Derangement_SelfAnnihilationImpulse_Desc = NoLOC;
  Derangement_Synesthesia = 'Synesthesia';
  Derangement_Synesthesia_Desc = NoLOC;
  Derangement_HierarchicalSociologyDisorder = 'Hierarchical Sociology Disorder';
  Derangement_HierarchicalSociologyDisorder_Desc = NoLOC;
  Derangement_SanguinaryCryptophagy = 'Sanguinary Cryptophagy';
  Derangement_SanguinaryCryptophagy_Desc = NoLOC;
  Derangement_ThaumaturgicalGlossolalia = 'Thaumaturgical Glossolalia';
  Derangement_ThaumaturgicalGlossolalia_Desc = NoLOC;
  Derangement_Histrionics = 'Histrionics';
  Derangement_Histrionics_Desc = NoLOC;
  Derangement_PostTraumaticStressDisorder = 'Post-Traumatic Stress Disorder';
  Derangement_PostTraumaticStressDisorder_Desc = NoLOC;
  Derangement_Agoraphobia = 'Agoraphobia';
  Derangement_Agoraphobia_Desc = NoLOC;
  Derangement_AcuteSanguinaryAversion = 'Acute Sanguinary Aversion';
  Derangement_AcuteSanguinaryAversion_Desc = NoLOC;
  Derangement_AnimalisticHysteria = 'Animalistic Hysteria';
  Derangement_AnimalisticHysteria_Desc = NoLOC;
  Derangement_SelfdefeatingPersonalityDisorder = 'Self-defeating Personality Disorder';
  Derangement_SelfdefeatingPersonalityDisorder_Desc = NoLOC;
  Derangement_DependentPersonalityDisorder = 'Dependent Personality Disorder';
  Derangement_DependentPersonalityDisorder_Desc = NoLOC;
  Derangement_DissociativePerceptionsSyndrome = 'Dissociative Perceptions Syndrome';
  Derangement_DissociativePerceptionsSyndrome_Desc = NoLOC;
  {
  Merit_='';
  Merit__Desc= NoLOC;
  Derangement_='';
  Derangement__Desc= NoLOC;
  }
const
  DataArray: array of array [0..1] of pointer =
    ((@Attribute_Strenght, @Attribute_Strenght_Desc),
    (@Attribute_Dexterity, @Attribute_Dexterity_Desc),
    (@Attribute_Stamina, @Attribute_Stamina_Desc),
    (@Attribute_Charisma, @Attribute_Charisma_Desc),
    (@Attribute_Manipulation, @Attribute_Manipulation_Desc),
    (@Attribute_Appearance, @Attribute_Appearance_Desc),
    (@Attribute_Perception, @Attribute_Perception_Desc),
    (@Attribute_Intellegence, @Attribute_Intellegence_Desc),
    (@Attribute_Wits, @Attribute_Wits_Desc), (@AbilityType_Talents,
    @AbilityType_Talents_Desc), (@AbilityType_Skills, @AbilityType_Skills_Desc),
    (@AbilityType_Knowledge, @AbilityType_Knowledge_Desc),
    (@Ability_Alertness, @Ability_Alertness_Desc),
    (@Ability_Athletics, @Ability_Athletics_Desc), (@Ability_Brawl, @Ability_Brawl_Desc),
    (@Ability_Dodge, @Ability_Dodge_Desc), (@Ability_Empathy, @Ability_Empathy_Desc),
    (@Ability_Expression, @Ability_Expression_Desc),
    (@Ability_Intimidation, @Ability_Intimidation_Desc),
    (@Ability_Leadership, @Ability_Leadership_Desc),
    (@Ability_Streetwise, @Ability_Streetwise_Desc),
    (@Ability_Subterfuge, @Ability_Subterfuge_Desc),
    (@Ability_AnimalKen, @Ability_AnimalKen_Desc), (@Ability_Crafts,
    @Ability_Crafts_Desc), (@Ability_Drive, @Ability_Drive_Desc),
    (@Ability_Etiquette, @Ability_Etiquette_Desc),
    (@Ability_Firearms, @Ability_Firearms_Desc), (@Ability_Melee, @Ability_Melee_Desc),
    (@Ability_Perfomance, @Ability_Perfomance_Desc),
    (@Ability_Security, @Ability_Security_Desc), (@Ability_Stealth,
    @Ability_Stealth_Desc), (@Ability_Survival, @Ability_Survival_Desc),
    (@Ability_Academics, @Ability_Academics_Desc),
    (@Ability_Computer, @Ability_Computer_Desc), (@Ability_Finance,
    @Ability_Finance_Desc), (@Ability_Investigation, @Ability_Investigation_Desc),
    (@Ability_Law, @Ability_Law_Desc), (@Ability_Linguistics, @Ability_Linguistics_Desc),
    (@Ability_Medicine, @Ability_Medicine_Desc), (@Ability_Occult, @Ability_Occult_Desc),
    (@Ability_Politics, @Ability_Politics_Desc), (@Ability_Science,
    @Ability_Science_Desc), (@Ability_MalkavianTime, @Ability_MalkavianTime_Desc),
    (@Ability_Acrobatics, @Ability_Acrobatics_Desc),
    (@Ability_archery, @Ability_archery_Desc),
    (@Ability_areaknowledge, @Ability_areaknowledge_Desc),
    (@Ability_bodyalteration, @Ability_bodyalteration_Desc),
    (@Ability_bureaucracy, @Ability_bureaucracy_Desc),
    (@Ability_camouflage, @Ability_camouflage_Desc),
    (@Ability_citysecrets, @Ability_citysecrets_Desc),
    (@Ability_clanknowledge, @Ability_clanknowledge_Desc),
    (@Ability_computerhacking, @Ability_computerhacking_Desc),
    (@Ability_cryptography, @Ability_cryptography_Desc),
    (@Ability_demolitions, @Ability_demolitions_Desc),
    (@Ability_diplomacy, @Ability_diplomacy_Desc),
    (@Ability_disguise, @Ability_disguise_Desc), (@Ability_economics,
    @Ability_economics_Desc), (@Ability_enigmas, @Ability_enigmas_Desc),
    (@Ability_expertknowledge, @Ability_expertknowledge_Desc),
    (@Ability_firedancing, @Ability_firedancing_Desc),
    (@Ability_fortunetelling, @Ability_fortunetelling_Desc),
    (@Ability_grace, @Ability_grace_Desc), (@Ability_haggling, @Ability_haggling_Desc),
    (@Ability_herbalism, @Ability_herbalism_Desc),
    (@Ability_history, @Ability_history_Desc), (@Ability_hobby_talent,
    @Ability_hobby_talent_Desc), (@Ability_hunting, @Ability_hunting_Desc),
    (@Ability_instruction, @Ability_instruction_Desc),
    (@Ability_interrogation, @Ability_interrogation_Desc),
    (@Ability_intrigue, @Ability_intrigue_Desc), (@Ability_intuition,
    @Ability_intuition_Desc), (@Ability_knowledge, @Ability_knowledge_Desc),
    (@Ability_lipreading, @Ability_lipreading_Desc),
    (@Ability_loreblackhand, @Ability_loreblackhand_Desc),
    (@Ability_lorecamarilla, @Ability_lorecamarilla_Desc),
    (@Ability_loresabbat, @Ability_loresabbat_Desc),
    (@Ability_loresewer, @Ability_loresewer_Desc),
    (@Ability_masquerade, @Ability_masquerade_Desc),
    (@Ability_meditation, @Ability_meditation_Desc),
    (@Ability_mimicry, @Ability_mimicry_Desc), (@Ability_panhandling,
    @Ability_panhandling_Desc), (@Ability_piloting, @Ability_piloting_Desc),
    (@Ability_professionalskill, @Ability_professionalskill_Desc),
    (@Ability_psychology, @Ability_psychology_Desc),
    (@Ability_research, @Ability_research_Desc), (@Ability_ride, @Ability_ride_Desc),
    (@Ability_search, @Ability_search_Desc), (@Ability_sleightofhand,
    @Ability_sleightofhand_Desc), (@Ability_style, @Ability_style_Desc),
    (@Ability_throwing, @Ability_throwing_Desc),
    (@Ability_ventriloquism, @Ability_ventriloquism_Desc),
    (@Ability_LoreUnderworld, @Ability_LoreUnderworld_Desc),
    (@PermanentWillpower, @PermanentWillpower_Desc),
    (@TemporaryWillpower, @TemporaryWillpower_Desc), (@BloodPool, @BloodPool_Desc),
    (@HumanityPath, @HumanityPath_Desc), (@Virtue_ConscienceConviction,
    @Virtue_ConscienceConviction_Desc), (@Virtue_SelfControlInstincts,
    @Virtue_SelfControlInstincts_Desc), (@Virtue_Courage, @Virtue_Courage_Desc));
  {,(@Ability_, @Ability__Desc)}
  DataArrayBackgrounds: array of array [0..1] of
    pointer = ((@Background_Allies, @Background_Allies_Desc),
    (@Background_Contacts, @Background_Contacts_Desc),
    (@Background_Fame, @Background_Fame_Desc),
    (@Background_Influence, @Background_Influence_Desc),
    (@Background_Mentor, @Background_Mentor_Desc),
    (@Background_Resources, @Background_Resources_Desc),
    (@Background_Status, @Background_Status_Desc),
    (@Background_Generation, @Background_Generation_Desc),
    (@Background_Herd, @Background_Herd_Desc),
    (@Background_ElderGeneration, @Background_ElderGeneration_Desc),
    (@Background_ElderStatus, @Background_ElderStatus_Desc),
    (@Background_Retainers, @Background_Retainers_Desc),
    (@Background_Age, @Background_Age_Desc),
    (@Background_Armory, @Background_Armory_Desc),
    (@Background_Insight, @Background_Insight_Desc),
    (@Background_Domitor, @Background_Domitor_Desc),
    (@Background_BlackHandMembership, @Background_BlackHandMembership_Desc),
    (@Background_Rituals, @Background_Rituals_Desc),
    (@Background_AlternateIdentity, @Background_AlternateIdentity_Desc),
    (@Background_SabbatStatus, @Background_SabbatStatus_Desc),
    (@Background_InformationNetwork, @Background_InformationNetwork_Desc));
  DataArrayNature: array of array [0..1] of
    pointer = ((@Archetype_Architect, @Archetype_Architect_Desc),
    (@Archetype_Autocrat, @Archetype_Autocrat_Desc),
    (@Archetype_Dabbler, @Archetype_Dabbler_Desc),
    (@Archetype_Capitalist, @Archetype_Capitalist_Desc),
    (@Archetype_Conformist, @Archetype_Conformist_Desc),
    (@Archetype_Director, @Archetype_Director_Desc),
    (@Archetype_Judge, @Archetype_Judge_Desc),
    (@Archetype_Masochist, @Archetype_Masochist_Desc),
    (@Archetype_Pedagogue, @Archetype_Pedagogue_Desc),
    (@Archetype_Soldier, @Archetype_Soldier_Desc),
    (@Archetype_Traditionalist, @Archetype_Traditionalist_Desc),
    (@Archetype_Trickster, @Archetype_Trickster_Desc),
    (@Archetype_Monster, @Archetype_Monster_Desc),
    (@Archetype_Child, @Archetype_Child_Desc),
    (@Archetype_Fanatic, @Archetype_Fanatic_Desc),
    (@Archetype_Idealist, @Archetype_Idealist_Desc),
    (@Archetype_Scientist, @Archetype_Scientist_Desc),
    (@Archetype_Chameleon, @Archetype_Chameleon_Desc),
    (@Archetype_CreepShow, @Archetype_CreepShow_Desc),
    (@Archetype_Enigma, @Archetype_Enigma_Desc),
    (@Archetype_EyeoftheStorm, @Archetype_EyeoftheStorm_Desc),
    (@Archetype_Guru, @Archetype_Guru_Desc),
    (@Archetype_Sadist, @Archetype_Sadist_Desc),
    (@Archetype_Sociopath, @Archetype_Sociopath_Desc),
    (@Archetype_Perfectionist, @Archetype_Perfectionist_Desc),
    (@Archetype_Survivor, @Archetype_Survivor_Desc),
    (@Archetype_BonVivant, @Archetype_BonVivant_Desc),
    (@Archetype_Bravo, @Archetype_Bravo_Desc),
    (@Archetype_Caregiver, @Archetype_Caregiver_Desc),
    (@Archetype_Celebrant, @Archetype_Celebrant_Desc),
    (@Archetype_Competitor, @Archetype_Competitor_Desc),
    (@Archetype_Conniver, @Archetype_Conniver_Desc),
    (@Archetype_Curmudgeon, @Archetype_Curmudgeon_Desc),
    (@Archetype_Deviant, @Archetype_Deviant_Desc),
    (@Archetype_Gallant, @Archetype_Gallant_Desc),
    (@Archetype_Loner, @Archetype_Loner_Desc),
    (@Archetype_Martyr, @Archetype_Martyr_Desc),
    (@Archetype_Penitent, @Archetype_Penitent_Desc),
    (@Archetype_Rebel, @Archetype_Rebel_Desc),
    (@Archetype_Rogue, @Archetype_Rogue_Desc),
    (@Archetype_ThrillSeeker, @Archetype_ThrillSeeker_Desc),
    (@Archetype_Visionary, @Archetype_Visionary_Desc));
  DataArrayDisciplines: array of array [0..1] of
    pointer = ((@Discipline_Animalism, @Discipline_Animalism_Desc),
    (@Discipline_Auspex, @Discipline_Auspex_Desc),
    (@Discipline_Celerity, @Discipline_Celerity_Desc),
    (@Discipline_Dominate, @Discipline_Dominate_Desc),
    (@Discipline_Fortitude, @Discipline_Fortitude_Desc),
    (@Discipline_Obfuscate, @Discipline_Obfuscate_Desc),
    (@Discipline_Obtenebration, @Discipline_Obtenebration_Desc),
    (@Discipline_Potence, @Discipline_Potence_Desc),
    (@Discipline_Presence, @Discipline_Presence_Desc),
    (@Discipline_Protean, @Discipline_Protean_Desc),
    (@Discipline_Chimerstry, @Discipline_Chimerstry_Desc),
    (@Discipline_Dementation, @Discipline_Dementation_Desc),
    (@Discipline_Vicissitude, @Discipline_Vicissitude_Desc),
    (@Discipline_Quietus, @Discipline_Quietus_Desc),
    (@Discipline_Thaumaturgy, @Discipline_Thaumaturgy_Desc),
    (@Discipline_Necromancy, @Discipline_Necromancy_Desc),
    (@Discipline_Serpentis, @Discipline_Serpentis_Desc),
    (@Discipline_Countermagic, @Discipline_Countermagic_Desc),
    (@Animalism_FeralWhispers, @Animalism_FeralWhispers_Desc),
    (@Animalism_Beckoning, @Animalism_Beckoning_Desc),
    (@Animalism_QuelltheBeast, @Animalism_QuelltheBeast_Desc),
    (@Animalism_SubsumetheSpirit, @Animalism_SubsumetheSpirit_Desc),
    (@Animalism_DrawingOuttheBeast, @Animalism_DrawingOuttheBeast_Desc),
    (@Auspex_HeightenedSenses, @Auspex_HeightenedSenses_Desc),
    (@Auspex_AuraPerception, @Auspex_AuraPerception_Desc),
    (@Auspex_TheSpiritsTouch, @Auspex_TheSpiritsTouch_Desc),
    (@Auspex_Telepathy, @Auspex_Telepathy_Desc),
    (@Auspex_PsychicProjection, @Auspex_PsychicProjection_Desc),
    (@Obfuscate_CloakofShadows, @Obfuscate_CloakofShadows_Desc),
    (@Obfuscate_UnseenPresence, @Obfuscate_UnseenPresence_Desc),
    (@Obfuscate_MaskofaThousandFaces, @Obfuscate_MaskofaThousandFaces_Desc),
    (@Obfuscate_FadefromtheMindsEye, @Obfuscate_FadefromtheMindsEye_Desc),
    (@Obfuscate_CloaktheGathering, @Obfuscate_CloaktheGathering_Desc),
    (@Obtenebration_ShadowPlay, @Obtenebration_ShadowPlay_Desc),
    (@Obtenebration_ShroudofNight, @Obtenebration_ShroudofNight_Desc),
    (@Obtenebration_ArmsoftheAbyss, @Obtenebration_ArmsoftheAbyss_Desc),
    (@Obtenebration_BlackMetamorphosis, @Obtenebration_BlackMetamorphosis_Desc),
    (@Obtenebration_TenebrousForm, @Obtenebration_TenebrousForm_Desc),
    (@Presence_Awe, @Presence_Awe_Desc),
    (@Presence_DreadGaze, @Presence_DreadGaze_Desc),
    (@Presence_Entrancement, @Presence_Entrancement_Desc),
    (@Presence_Summon, @Presence_Summon_Desc),
    (@Presence_Majesty, @Presence_Majesty_Desc),
    (@Dominate_Command, @Dominate_Command_Desc),
    (@Dominate_Mesmerize, @Dominate_Mesmerize_Desc),
    (@Dominate_TheForgetfulMind, @Dominate_TheForgetfulMind_Desc),
    (@Dominate_Conditioning, @Dominate_Conditioning_Desc),
    (@Dominate_Possession, @Dominate_Possession_Desc),
    (@Protean_EyesoftheBeast, @Protean_EyesoftheBeast_Desc),
    (@Protean_FeralClaws, @Protean_FeralClaws_Desc),
    (@Protean_EarthMeld, @Protean_EarthMeld_Desc),
    (@Protean_ShapeoftheBeast, @Protean_ShapeoftheBeast_Desc),
    (@Protean_MistForm, @Protean_MistForm_Desc),
    (@Chimerstry_IgnisFatuus, @Chimerstry_IgnisFatuus_Desc),
    (@Chimerstry_FataMorgana, @Chimerstry_FataMorgana_Desc),
    (@Chimerstry_Apparition, @Chimerstry_Apparition_Desc),
    (@Chimerstry_Permanency, @Chimerstry_Permanency_Desc),
    (@Chimerstry_HorridReality, @Chimerstry_HorridReality_Desc),
    (@Dementation_Passion, @Dementation_Passion_Desc),
    (@Dementation_TheHaunting, @Dementation_TheHaunting_Desc),
    (@Dementation_EyesofChaos, @Dementation_EyesofChaos_Desc),
    (@Dementation_VoiceofMadness, @Dementation_VoiceofMadness_Desc),
    (@Dementation_TotalInsanity, @Dementation_TotalInsanity_Desc),
    (@Vicissitude_MalleableVisage, @Vicissitude_MalleableVisage_Desc),
    (@Vicissitude_Fleshcraft, @Vicissitude_Fleshcraft_Desc),
    (@Vicissitude_BoneCraft, @Vicissitude_BoneCraft_Desc),
    (@Vicissitude_HorridForm, @Vicissitude_HorridForm_Desc),
    (@Vicissitude_Bloodform, @Vicissitude_Bloodform_Desc),
    (@Quietus_SilenceofDeath, @Quietus_SilenceofDeath_Desc),
    (@Quietus_ScorpionsTouch, @Quietus_ScorpionsTouch_Desc),
    (@Quietus_DagonsCall, @Quietus_DagonsCall_Desc),
    (@Quietus_BaalsCaress, @Quietus_BaalsCaress_Desc),
    (@Quietus_TasteofDeath, @Quietus_TasteofDeath_Desc),
    (@Serpentis_TheEyesoftheSerpent, @Serpentis_TheEyesoftheSerpent_Desc),
    (@Serpentis_TheTongueoftheAsp, @Serpentis_TheTongueoftheAsp_Desc),
    (@Serpentis_SkinoftheAdder, @Serpentis_SkinoftheAdder_Desc),
    (@Serpentis_TheFormoftheCobra, @Serpentis_TheFormoftheCobra_Desc),
    (@Serpentis_TheHeartofDarkness, @Serpentis_TheHeartofDarkness_Desc),
    (@Thaumaturgy_ThePathofBlood, @Thaumaturgy_ThePathofBlood_Desc),
    (@Thaumaturgy_ThePathofTechnomancy, @Thaumaturgy_ThePathofTechnomancy_Desc),
    (@Thaumaturgy_PathofNeptunesMight, @Thaumaturgy_PathofNeptunesMight_Desc),
    (@Thaumaturgy_HandsofDestruction, @Thaumaturgy_HandsofDestruction_Desc),
    (@Thaumaturgy_TheGreenPath, @Thaumaturgy_TheGreenPath_Desc),
    (@Thaumaturgy_PathofWeatherControl, @Thaumaturgy_PathofWeatherControl_Desc),
    (@Thaumaturgy_TheMovementoftheMind, @Thaumaturgy_TheMovementoftheMind_Desc),
    (@Thaumaturgy_TheLureofFlames, @Thaumaturgy_TheLureofFlames_Desc),
    (@Thaumaturgy_ThePathofConjuring, @Thaumaturgy_ThePathofConjuring_Desc),
    (@Thaumaturgy_PathoftheLevinbolt, @Thaumaturgy_PathoftheLevinbolt_Desc),
    (@Thaumaturgy_ThePathofCorruption, @Thaumaturgy_ThePathofCorruption_Desc),
    (@Thaumaturgy_ElementalMastery, @Thaumaturgy_ElementalMastery_Desc),
    (@Thaumaturgy_SpiritManipulation, @Thaumaturgy_SpiritManipulation_Desc),
    (@Thaumaturgy_PathofShadowcrafting, @Thaumaturgy_PathofShadowcrafting_Desc),
    (@Thaumaturgy_PathofTransformation, @Thaumaturgy_PathofTransformation_Desc),
    (@Thaumaturgy_PathoftheTraveller, @Thaumaturgy_PathoftheTraveller_Desc),
    (@Thaumaturgy_PathoftheInnerSilence, @Thaumaturgy_PathoftheInnerSilence_Desc),
    (@Thaumaturgy_PathoftheAeolus, @Thaumaturgy_PathoftheAeolus_Desc),
    (@Thaumaturgy_PathoftheQuickeningMind, @Thaumaturgy_PathoftheQuickeningMind_Desc),
    (@Thaumaturgy_PathofLuminescence, @Thaumaturgy_PathofLuminescence_Desc),
    (@Thaumaturgy_PathoftheBloodRose, @Thaumaturgy_PathoftheBloodRose_Desc),
    (@Thaumaturgy_PathofNaturesTouch, @Thaumaturgy_PathofNaturesTouch_Desc),
    (@Thaumaturgy_PathofDreams, @Thaumaturgy_PathofDreams_Desc),
    (@Thaumaturgy_PathofVoodoo, @Thaumaturgy_PathofVoodoo_Desc),
    (@Necromancy_BonePath, @Necromancy_BonePath_Desc),
    (@Necromancy_SepulchrePath, @Necromancy_SepulchrePath_Desc),
    (@Necromancy_AshPath, @Necromancy_AshPath_Desc),
    (@Necromancy_VitreousPath, @Necromancy_VitreousPath_Desc),
    (@Necromancy_CenotaphPath, @Necromancy_CenotaphPath_Desc),
    (@Necromancy_MortuusPath, @Necromancy_MortuusPath_Desc));
  {,(Thaumaturgy_, @Thaumaturgy__Desc)}
  DataArrayMerits: array of array [0..1] of
    pointer = ((@Merit_AcuteSense, @Merit_AcuteSense_Desc),
    (@Merit_Ambidextrous, @Merit_Ambidextrous_Desc),
    (@Merit_EatFood, @Merit_EatFood_Desc), (@Merit_CatlikeBalance,
    @Merit_CatlikeBalance_Desc), (@Merit_BlushofHealth, @Merit_BlushofHealth_Desc),
    (@Merit_EnchantingVoice, @Merit_EnchantingVoice_Desc),
    (@Merit_Daredevil, @Merit_Daredevil_Desc),
    (@Merit_EfficientDigestion, @Merit_EfficientDigestion_Desc),
    (@Merit_HugeSize, @Merit_HugeSize_Desc), (@Merit_SmelloftheGrave,
    @Merit_SmelloftheGrave_Desc), (@Merit_Short, @Merit_Short_Desc),
    (@Merit_HardofHearing, @Merit_HardofHearing_Desc),
    (@Merit_14thGeneration, @Merit_14thGeneration_Desc),
    (@Merit_InfectiousBite, @Merit_InfectiousBite_Desc),
    (@Merit_BadSight, @Merit_BadSight_Desc), (@Merit_OneEye, @Merit_OneEye_Desc),
    (@Merit_Disfigured, @Merit_Disfigured_Desc), (@Merit_Child, @Merit_Child_Desc),
    (@Merit_Deformity, @Merit_Deformity_Desc), (@Merit_Lame, @Merit_Lame_Desc),
    (@Merit_Monstrous, @Merit_Monstrous_Desc), (@Merit_PermanentWound,
    @Merit_PermanentWound_Desc), (@Merit_SlowHealing, @Merit_SlowHealing_Desc),
    (@Merit_Addiction, @Merit_Addiction_Desc), (@Merit_Mute, @Merit_Mute_Desc),
    (@Merit_ThinBlood, @Merit_ThinBlood_Desc), (@Merit_DiseaseCarrier,
    @Merit_DiseaseCarrier_Desc), (@Merit_Deaf, @Merit_Deaf_Desc),
    (@Merit_FleshoftheCorpse, @Merit_FleshoftheCorpse_Desc),
    (@Merit_Blind, @Merit_Blind_Desc), (@Merit_CommonSense, @Merit_CommonSense_Desc),
    (@Merit_Concentration, @Merit_Concentration_Desc),
    (@Merit_TimeSense, @Merit_TimeSense_Desc), (@Merit_CodeofHonor,
    @Merit_CodeofHonor_Desc), (@Merit_EideticMemory, @Merit_EideticMemory_Desc),
    (@Merit_LightSleeper, @Merit_LightSleeper_Desc),
    (@Merit_NaturalLinguist, @Merit_NaturalLinguist_Desc),
    (@Merit_CalmHeart, @Merit_CalmHeart_Desc),
    (@Merit_IronWill, @Merit_IronWill_Desc), (@Merit_DeepSleeper,
    @Merit_DeepSleeper_Desc), (@Merit_Nightmares, @Merit_Nightmares_Desc),
    (@Merit_Phobia, @Merit_Phobia_Desc), (@Merit_PreyExclusion,
    @Merit_PreyExclusion_Desc), (@Merit_Shy, @Merit_Shy_Desc),
    (@Merit_SoftHearted, @Merit_SoftHearted_Desc),
    (@Merit_SpeechImpediment, @Merit_SpeechImpediment_Desc),
    (@Merit_ShortFuse, @Merit_ShortFuse_Desc), (@Merit_Territorial,
    @Merit_Territorial_Desc),
    (@Merit_Vengeful, @Merit_Vengeful_Desc), (@Merit_Amnesia, @Merit_Amnesia_Desc),
    (@Merit_Lunacy, @Merit_Lunacy_Desc),
    (@Merit_WeakWilled, @Merit_WeakWilled_Desc),
    (@Merit_ConspicuousConsumption, @Merit_ConspicuousConsumption_Desc),
    (@Merit_PrestigiousSire, @Merit_PrestigiousSire_Desc),
    (@Merit_NaturalLeader, @Merit_NaturalLeader_Desc),
    (@Merit_DebtofGratitude, @Merit_DebtofGratitude_Desc),
    (@Merit_DarkSecret, @Merit_DarkSecret_Desc),
    (@Merit_InfamousSire, @Merit_InfamousSire_Desc),
    (@Merit_MistakenIdentity, @Merit_MistakenIdentity_Desc),
    (@Merit_SiresResentment, @Merit_SiresResentment_Desc),
    (@Merit_Enemy, @Merit_Enemy_Desc), (@Merit_Hunted, @Merit_Hunted_Desc),
    (@Merit_ProbationarySectMember, @Merit_ProbationarySectMember_Desc),
    (@Merit_Medium, @Merit_Medium_Desc), (@Merit_MagicResistance,
    @Merit_MagicResistance_Desc), (@Merit_OracularAbility, @Merit_OracularAbility_Desc),
    (@Merit_SpiritMentor, @Merit_SpiritMentor_Desc),
    (@Merit_Unbondable, @Merit_Unbondable_Desc),
    (@Merit_Lucky, @Merit_Lucky_Desc), (@Merit_TrueLove, @Merit_TrueLove_Desc),
    (@Merit_NineLives, @Merit_NineLives_Desc),
    (@Merit_TrueFaith, @Merit_TrueFaith_Desc), (@Merit_TouchofFrost,
    @Merit_TouchofFrost_Desc),
    (@Merit_RepulsedbyGarlic, @Merit_RepulsedbyGarlic_Desc),
    (@Merit_Cursed, @Merit_Cursed_Desc),
    (@Merit_CastNoReflection, @Merit_CastNoReflection_Desc),
    (@Merit_EeriePresence, @Merit_EeriePresence_Desc),
    (@Merit_RepelledbyCrosses, @Merit_RepelledbyCrosses_Desc),
    (@Merit_CantCrossRunningWater, @Merit_CantCrossRunningWater_Desc),
    (@Merit_Haunted, @Merit_Haunted_Desc), (@Merit_GridoftheDamned,
    @Merit_GridoftheDamned_Desc),
    (@Merit_DarkFate, @Merit_DarkFate_Desc), (@Merit_LightSensitive,
    @Merit_LightSensitive_Desc), (@Merit_ImmaculateAura, @Merit_ImmaculateAura_Desc),
    (@Merit_DeadenedNerves, @Merit_DeadenedNerves_Desc),
    (@Merit_BenevolentBlood, @Merit_BenevolentBlood_Desc),
    (@Merit_SympatheticBond, @Merit_SympatheticBond_Desc),
    (@Merit_DisembodiedMentor, @Merit_DisembodiedMentor_Desc),
    (@Merit_Stigmata, @Merit_Stigmata_Desc), (@Merit_Infectious,
    @Merit_Infectious_Desc), (@Merit_PaleAura, @Merit_PaleAura_Desc),
    (@Merit_BloodFlawImmunity, @Merit_BloodFlawImmunity_Desc),
    (@Merit_BenevolentDomitor, @Merit_BenevolentDomitor_Desc),
    (@Merit_Kinfolk, @Merit_Kinfolk_Desc), (@Merit_SupernaturalCompanion,
    @Merit_SupernaturalCompanion_Desc),
    (@Merit_TrueGypsy, @Merit_TrueGypsy_Desc),
    (@Merit_GhoulUnbondable, @Merit_GhoulUnbondable_Desc),
    (@Merit_VicissitudeVision, @Merit_VicissitudeVision_Desc),
    (@Merit_VicissitudeFangs, @Merit_VicissitudeFangs_Desc),
    (@Merit_VicissitudeDigestive, @Merit_VicissitudeDigestive_Desc),
    (@Merit_VicissitudeSpurs, @Merit_VicissitudeSpurs_Desc),
    (@Merit_VicissitudeCarapace, @Merit_VicissitudeCarapace_Desc),
    (@Merit_VicissitudePatagia, @Merit_VicissitudePatagia_Desc),
    (@Merit_VirulentStrike, @Merit_VirulentStrike_Desc),
    (@Merit_ArtificiallyAged, @Merit_ArtificiallyAged_Desc),
    (@Merit_DomitorPariah, @Merit_DomitorPariah_Desc),
    (@Merit_RomanticNotions, @Merit_RomanticNotions_Desc),
    (@Merit_VitaeSink, @Merit_VitaeSink_Desc), (@Merit_MagicalAddict,
    @Merit_MagicalAddict_Desc), (@Merit_Unbroken, @Merit_Unbroken_Desc),
    (@Merit_Paragon, @Merit_Paragon_Desc), (@Merit_LizardLimbs, @Merit_LizardLimbs_Desc),
    (@Merit_LongFingers, @Merit_LongFingers_Desc), (
    @Merit_OversizedFangs, @Merit_OversizedFangs_Desc),
    (@Merit_Piscine, @Merit_Piscine_Desc), (@Merit_Slimy, @Merit_Slimy_Desc),
    (@Merit_GapingMaw, @Merit_GapingMaw_Desc),
    (@Merit_ProjectiveVomiting, @Merit_ProjectiveVomiting_Desc),
    (@Merit_SleepUnseen, @Merit_SleepUnseen_Desc),
    (@Merit_ToughHide, @Merit_ToughHide_Desc),
    (@Merit_FalseReflection, @Merit_FalseReflection_Desc),
    (@Merit_FoulBlood, @Merit_FoulBlood_Desc), (@Merit_ReptileBuddy,
    @Merit_ReptileBuddy_Desc),
    (@Merit_Patagia, @Merit_Patagia_Desc),
    (@Merit_RuggedBadLooks, @Merit_RuggedBadLooks_Desc),
    (@Merit_BluntFangs, @Merit_BluntFangs_Desc),
    (@Merit_InfamousAutarkis, @Merit_InfamousAutarkis_Desc),
    (@Merit_Stench, @Merit_Stench_Desc),
    (@Merit_Anosmia, @Merit_Anosmia_Desc),
    (@Merit_ParasiticInfestation, @Merit_ParasiticInfestation_Desc),
    (@Merit_EnemyBlood, @Merit_EnemyBlood_Desc),
    (@Merit_Necrophile, @Merit_Necrophile_Desc), (@Merit_WitheredLeg,
    @Merit_WitheredLeg_Desc), (@Merit_Putrescent, @Merit_Putrescent_Desc),
    (@Merit_Traitor, @Merit_Traitor_Desc), (@Merit_Contagious, @Merit_Contagious_Desc),
    (@Merit_Incoherent, @Merit_Incoherent_Desc), (@Merit_AttunedTaste,
    @Merit_AttunedTaste_Desc),
    (@Merit_EmbracedWithouttheCup, @Merit_EmbracedWithouttheCup_Desc),
    (@Merit_BoundtotheCouncil, @Merit_BoundtotheCouncil_Desc),
    (@Merit_DoubleBetrayer, @Merit_DoubleBetrayer_Desc),
    (@Merit_ThaumaturgicallyInept, @Merit_ThaumaturgicallyInept_Desc),
    (@Merit_PainTolerance, @Merit_PainTolerance_Desc),
    (@Merit_DraconsTemperament, @Merit_DraconsTemperament_Desc),
    (@Merit_HavenAffinity, @Merit_HavenAffinity_Desc),
    (@Merit_RevenantDisciplines, @Merit_RevenantDisciplines_Desc),
    (@Merit_AncestralSoilDependence, @Merit_AncestralSoilDependence_Desc),
    (@Merit_Scarface, @Merit_Scarface_Desc),
    (@Merit_RevenantWeakness, @Merit_RevenantWeakness_Desc),
    (@Merit_Consumption, @Merit_Consumption_Desc),
    (@Merit_WeatherSense, @Merit_WeatherSense_Desc),
    (@Merit_PelagicHarmony, @Merit_PelagicHarmony_Desc),
    (@Merit_PelagicCompulsion, @Merit_PelagicCompulsion_Desc),
    (@Merit_ControllableNightSight, @Merit_ControllableNightSight_Desc),
    (@Merit_UncontrollableNightSight, @Merit_UncontrollableNightSight_Desc),
    (@Merit_PoseidonsCall, @Merit_PoseidonsCall_Desc),
    (@Merit_DeathsReflection, @Merit_DeathsReflection_Desc),
    (@Merit_Inbred, @Merit_Inbred_Desc),
    (@Merit_ConsanguineousResistance, @Merit_ConsanguineousResistance_Desc),
    (@Merit_ProxyKissed, @Merit_ProxyKissed_Desc),
    (@Merit_SanguineIncongruity, @Merit_SanguineIncongruity_Desc),
    (@Merit_ShadowWalker, @Merit_ShadowWalker_Desc),
    (@Merit_Hemetic, @Merit_Hemetic_Desc),
    (@Merit_Fangless, @Merit_Fangless_Desc), (@Merit_15thGeneration,
    @Merit_15thGeneration_Desc),
    (@Merit_RavagingYears, @Merit_RavagingYears_Desc),
    (@Merit_FlawsofSuperstition, @Merit_FlawsofSuperstition_Desc),
    (@Merit_Ward, @Merit_Ward_Desc), (@Merit_Decrepitude, @Merit_Decrepitude_Desc),
    (@Merit_ClanWeakness, @Merit_ClanWeakness_Desc),
    (@Merit_PerceiveVampires, @Merit_PerceiveVampires_Desc),
    (@Merit_FragileBones, @Merit_FragileBones_Desc),
    (@Merit_Bruiser, @Merit_Bruiser_Desc), (@Merit_FriendlyFace,
    @Merit_FriendlyFace_Desc),
    (@Merit_Twitch, @Merit_Twitch_Desc), (@Merit_DulledBite, @Merit_DulledBite_Desc),
    (@Merit_OpenWound, @Merit_OpenWound_Desc), (@Merit_PermanentFangs,
    @Merit_PermanentFangs_Desc), (@Merit_GlowingEyes, @Merit_GlowingEyes_Desc),
    (@Merit_ColdlyLogical, @Merit_ColdlyLogical_Desc),
    (@Merit_UsefulKnowledge, @Merit_UsefulKnowledge_Desc),
    (@Merit_ComputerAptitude, @Merit_ComputerAptitude_Desc),
    (@Merit_Precocious, @Merit_Precocious_Desc), (@Merit_Impatient,
    @Merit_Impatient_Desc),
    (@Merit_Unconvinced, @Merit_Unconvinced_Desc),
    (@Merit_Stereotype, @Merit_Stereotype_Desc),
    (@Merit_ThirstForInnocence, @Merit_ThirstForInnocence_Desc),
    (@Merit_VictimoftheMasquerade, @Merit_VictimoftheMasquerade_Desc),
    (@Merit_GuiltWracked, @Merit_GuiltWracked_Desc),
    (@Merit_ElysiumRegular, @Merit_ElysiumRegular_Desc),
    (@Merit_FormerGhoul, @Merit_FormerGhoul_Desc), (@Merit_Harmless,
    @Merit_Harmless_Desc),
    (@Merit_Protege, @Merit_Protege_Desc), (@Merit_Rep, @Merit_Rep_Desc),
    (@Merit_SabbatSurvivor, @Merit_SabbatSurvivor_Desc), (@Merit_Boon, @Merit_Boon_Desc),
    (@Merit_Bullyboy, @Merit_Bullyboy_Desc), (@Merit_OldPal, @Merit_OldPal_Desc),
    (@Merit_OpenRoad, @Merit_OpenRoad_Desc), (@Merit_ScholarofEnemies,
    @Merit_ScholarofEnemies_Desc), (@Merit_SheriffsFriend, @Merit_SheriffsFriend_Desc),
    (@Merit_Domain, @Merit_Domain_Desc), (@Merit_AlternateIndentify,
    @Merit_AlternateIndentify_Desc), (@Merit_FriendoftheUnderground,
    @Merit_FriendoftheUnderground_Desc), (@Merit_Mole, @Merit_Mole_Desc),
    (@Merit_RisingStar, @Merit_RisingStar_Desc),
    (@Merit_HolderofOffice, @Merit_HolderofOffice_Desc),
    (@Merit_ClanFriendship, @Merit_ClanFriendship_Desc),
    (@Merit_BrokenBond, @Merit_BrokenBond_Desc),
    (@Merit_PrimogenFriendship, @Merit_PrimogenFriendship_Desc),
    (@Merit_Harpy, @Merit_Harpy_Desc),
    (@Merit_Primogen, @Merit_Primogen_Desc), (@Merit_BotchedPresentation,
    @Merit_BotchedPresentation_Desc), (@Merit_Expendable, @Merit_Expendable_Desc),
    (@Merit_InCompleteUnderstanding, @Merit_InCompleteUnderstanding_Desc),
    (@Merit_NewArrival, @Merit_NewArrival_Desc), (@Merit_NewKid, @Merit_NewKid_Desc),
    (@Merit_RecruitmentTraget, @Merit_RecruitmentTraget_Desc),
    (@Merit_Sympathizer, @Merit_Sympathizer_Desc), (@Merit_Bound, @Merit_Bound_Desc),
    (@Merit_Catspaw, @Merit_Catspaw_Desc), (@Merit_EscapeTarget,
    @Merit_EscapeTarget_Desc),
    (@Merit_Failure, @Merit_Failure_Desc), (@Merit_MasqueradeBreaker,
    @Merit_MasqueradeBreaker_Desc), (@Merit_OldFlame, @Merit_OldFlame_Desc),
    (@Merit_RivalSires, @Merit_RivalSires_Desc), (@Merit_Uppity, @Merit_Uppity_Desc),
    (@Merit_DisgraceTotheBlood, @Merit_DisgraceTotheBlood_Desc),
    (@Merit_FormerPrince, @Merit_FormerPrince_Desc),
    (@Merit_HuntedLikeADog, @Merit_HuntedLikeADog_Desc), (@Merit_Narc, @Merit_Narc_Desc),
    (@Merit_SleepingWiththeEnemy, @Merit_SleepingWiththeEnemy_Desc),
    (@Merit_ClanEnmity, @Merit_ClanEnmity_Desc),
    (@Merit_LoathsomeRegnat, @Merit_LoathsomeRegnat_Desc),
    (@Merit_Overextended, @Merit_Overextended_Desc),
    (@Merit_BloodHunted, @Merit_BloodHunted_Desc),
    (@Merit_Laughingstock, @Merit_Laughingstock_Desc),
    (@Merit_RedList, @Merit_RedList_Desc),
    (@Merit_DeceptiveAura, @Merit_DeceptiveAura_Desc),
    (@Merit_HealingTouch, @Merit_HealingTouch_Desc),
    (@Merit_InoffensiveToAnimals, @Merit_InoffensiveToAnimals_Desc),
    (@Merit_HiddenDiablerie, @Merit_HiddenDiablerie_Desc),
    (@Merit_AdditionalDiscipline, @Merit_AdditionalDiscipline_Desc),
    (@Merit_ColdBreeze, @Merit_ColdBreeze_Desc),
    (@Merit_BeaconoftheUnholy, @Merit_BeaconoftheUnholy_Desc),
    (@Merit_Deathsight, @Merit_Deathsight_Desc),
    (@Merit_LordoftheFlies, @Merit_LordoftheFlies_Desc),
    (@Merit_EarlyRiser, @Merit_EarlyRiser_Desc),
    (@Merit_VulnerabilitytoSilver, @Merit_VulnerabilitytoSilver_Desc),
    (@Merit_Lazy, @Merit_Lazy_Desc),
    (@Merit_InfertileVitae, @Merit_InfertileVitae_Desc),
    (@Merit_Sanctity, @Merit_Sanctity_Desc), (@Merit_SpecialResponsibility,
    @Merit_SpecialResponsibility_Desc), (@Merit_Introspection,
    @Merit_Introspection_Desc),
    (@Merit_Flashbacks, @Merit_Flashbacks_Desc), (@Merit_Holdings, @Merit_Holdings_Desc),
    (@Merit_MummyCompanion, @Merit_MummyCompanion_Desc),
    (@Merit_Paramour, @Merit_Paramour_Desc), (@Merit_LimitedParanoia,
    @Merit_LimitedParanoia_Desc), (@Merit_Patience, @Merit_Patience_Desc),
    (@Merit_PowerfulChilde, @Merit_PowerfulChilde_Desc),
    (@Merit_PrestationGifts, @Merit_PrestationGifts_Desc),
    (@Merit_BastardChilder, @Merit_BastardChilder_Desc),
    (@Merit_VengefulChilde, @Merit_VengefulChilde_Desc),
    (@Merit_DeathWish, @Merit_DeathWish_Desc), (@Merit_KnownDiabolist,
    @Merit_KnownDiabolist_Desc), (@Merit_SecretDiabolist, @Merit_SecretDiabolist_Desc),
    (@Merit_EmotionalIsolation, @Merit_EmotionalIsolation_Desc),
    (@Merit_Ennui, @Merit_Ennui_Desc), (@Merit_MatricidePatricide,
    @Merit_MatricidePatricide_Desc), (@Merit_JiltedParamour, @Merit_JiltedParamour_Desc),
    (@Merit_ExtremeParanoia, @Merit_ExtremeParanoia_Desc),
    (@Merit_Poverty, @Merit_Poverty_Desc), (@Merit_PrestationDebt,
    @Merit_PrestationDebt_Desc), (@Merit_RecentlyArisen, @Merit_RecentlyArisen_Desc),
    (@Merit_Routine, @Merit_Routine_Desc), (@Merit_Vainglorious,
    @Merit_Vainglorious_Desc), (@Merit_LoyalChilde, @Merit_LoyalChilde_Desc),
    (@Merit_Enlightened, @Merit_Enlightened_Desc),
    (@Derangement_ObsessiveCompulsive, @Derangement_ObsessiveCompulsive_Desc),
    (@Derangement_MultiplePersonalities, @Derangement_MultiplePersonalities_Desc),
    (@Derangement_Schizophrenia, @Derangement_Schizophrenia_Desc),
    (@Derangement_Paranoia, @Derangement_Paranoia_Desc),
    (@Derangement_Megalomania, @Derangement_Megalomania_Desc),
    (@Derangement_Bulimia, @Derangement_Bulimia_Desc),
    (@Derangement_Hysteria, @Derangement_Hysteria_Desc),
    (@Derangement_ManicDepression, @Derangement_ManicDepression_Desc),
    (@Derangement_Fugue, @Derangement_Fugue_Desc),
    (@Derangement_SanguinaryAnimism, @Derangement_SanguinaryAnimism_Desc), (
    @Derangement_Berserk, @Derangement_Berserk_Desc),
    (@Derangement_Bloodweats, @Derangement_Bloodweats_Desc),
    (@Derangement_Gluttony, @Derangement_Gluttony_Desc),
    (@Derangement_Overcompensation, @Derangement_Overcompensation_Desc),
    (@Derangement_Phobia, @Derangement_Phobia_Desc),
    (@Derangement_Desensitization, @Derangement_Desensitization_Desc),
    (@Derangement_DisassociativeBloodSpending,
    @Derangement_DisassociativeBloodSpending_Desc),
    (@Derangement_Masochism, @Derangement_Masochism_Desc),
    (@Derangement_MemoryLapses, @Derangement_MemoryLapses_Desc),
    (@Derangement_PowerObjectFixation, @Derangement_PowerObjectFixation_Desc),
    (@Derangement_Regression, @Derangement_Regression_Desc),
    (@Derangement_SelfAnnihilationImpulse, @Derangement_SelfAnnihilationImpulse_Desc),
    (@Derangement_Synesthesia, @Derangement_Synesthesia_Desc), (
    @Derangement_HierarchicalSociologyDisorder,
    @Derangement_HierarchicalSociologyDisorder_Desc),
    (@Derangement_SanguinaryCryptophagy, @Derangement_SanguinaryCryptophagy_Desc),
    (@Derangement_ThaumaturgicalGlossolalia,
    @Derangement_ThaumaturgicalGlossolalia_Desc), (
    @Derangement_Agoraphobia, @Derangement_Agoraphobia_Desc),
    (@Derangement_AcuteSanguinaryAversion, @Derangement_AcuteSanguinaryAversion_Desc), (
    @Derangement_Histrionics, @Derangement_Histrionics_Desc),
    (@Derangement_PostTraumaticStressDisorder,
    @Derangement_PostTraumaticStressDisorder_Desc), (
    @Derangement_AnimalisticHysteria, @Derangement_AnimalisticHysteria_Desc),
    (@Derangement_SelfdefeatingPersonalityDisorder,
    @Derangement_SelfdefeatingPersonalityDisorder_Desc),
    (@Derangement_DependentPersonalityDisorder,
    @Derangement_DependentPersonalityDisorder_Desc), (
    @Derangement_DissociativePerceptionsSyndrome,
    @Derangement_DissociativePerceptionsSyndrome_Desc));
  {,(@Merit_, @Merit__Desc),(@Derangement_,@Derangement__Desc)}
var
  DataBlock, DataBackgrounds, DataNature, DataDisciplines, DataMerits: TData;
  i: integer;

implementation

procedure DictionaryFill;
var
  line: string;
begin
  DataBlock := TData.Create;
  DataBackgrounds := TData.Create;
  DataNature := TData.Create;
  DataDisciplines := TData.Create;
  DataMerits := TData.Create;
  for i := 0 to High(DataArray) do
  begin
    line := string(DataArray[i][1]^);
    DataBlock.Add(string(DataArray[i][0]^), line.Split('|'));
  end;
  for i := 0 to High(DataArrayBackgrounds) do
  begin
    line := string(DataArrayBackgrounds[i][1]^);
    DataBackgrounds.Add(string(DataArrayBackgrounds[i][0]^), line.Split('|'));
  end;
  for i := 0 to High(DataArrayNature) do
  begin
    line := string(DataArrayNature[i][1]^);
    DataNature.Add(string(DataArrayNature[i][0]^), line.Split('|'));
  end;
  for i := 0 to High(DataArrayDisciplines) do
  begin
    line := string(DataArrayDisciplines[i][1]^);
    DataDisciplines.Add(string(DataArrayDisciplines[i][0]^), line.Split('|'));
  end;
  for i := 0 to High(DataArrayMerits) do
  begin
    line := string(DataArrayMerits[i][1]^);
    DataMerits.Add(string(DataArrayMerits[i][0]^), line.Split('|'));
  end;
  {
  //Extra Abilitys
  DataBlock.Add('Знания Сеттитов', @Desc_
     'Эта способность оценивает знания персонажа в обширном своде истории, мифологии, теологии, под-культов и ритуалов Змей. Даже когда информация не является тайной , её всё равно бывает нелегко узнать. Обычному Сеттиту придётся десятилетиями путешествовать, учиться и общаться с другими членами клана, прежде чем он узнает разницу между Домом Затмения и Красным Храмом – не говоря уже о настоящих секретах. Многие тексты Сеттитов прибегают к сложным аллюзиям на мифологию и философию. Для их толкования может потребоваться удачный бросок на Интеллект + Знания Сеттитов.|Мало кто из представителей других кланов вообще когда-либо приобретал Знания Сеттитов. Змеи хорошо сторожат свои секреты. Любому персонажу не-Сеттиту, получившему больше одной точки в Знаниях Сеттитов (одному лишь Тёмному богу известно как), стоит хорошенько спрятать свои знания, иначе Сеттиты наверняка выберут его целью для убийства или обращения в свою веру.');

     //OLD
  DataBlock.Add('Внушающий отвращение',
     'Вы можете искривлять свое тело и лицо шокирующим и гротескным образом. Вы можете истекать кровью, увеличивать свои глаза вдвое, выращивать и взрывать волдыри на своей коже, высовывать язык на три фута и т. д. Так же вы мастерски можете вызывать у других отвращение и гордитесь тем, что можете вывести из себя кого угодно.|Сконцентрировавшись на ход и истратив пункт крови, вы можете превратить свое тело во что-то отвратительное, сделав бросок Сообразительность+Запугивание (сложность - Сообразительность+Самоконтроль оппонента). Каждый успех отнимает один кубик от любого действия, которое оппонент собирается предпринять в следующий ход (он выведен из себя или напуган вашими ужимками, и его концентрация нарушена).');
  DataBlock.Add('Привлекающий насекомых',
     'У вас должна быть хотя бы одна точка в Анимализме, чтобы взять это Достоинство. Ваша кожа выделяет особую жидкость, которая привлекает мух, комаров, пчел и других летающих насекомых. Насекомые обычно просто пассивно кружатся вокруг вас, образуя облако, но вы можете ограниченно командовать ими. Насекомые могут жалить и отвлекать ваших врагов в 20 футах от вас. Насекомые не наносят урона, но каждый, кто попадет в их облако должен сделать бросок на Силу Воли со сложностью 7. Если бросок неудачен, то жертва теряет два кубика от своего запаса кубиков, если бросок провален, то она вообще не может совершить действие.');
  DataBlock.Add('Каитифф Носферату',
     'Вы получили Становление от Носферату, но не подошли под стандарты даже этого клана, и поэтому были отвергнуты своим сиром. Вы не закончили свое Восхождение, и поэтому трансформировались не полностью, однако выглядите уродливо. Вы начинаете игру с внешностью 1, и ее увеличение стоит для вас вдвое дороже. Так же вы становитесь целью для любого хулигана – Каитиффа и так может пнуть кто угодно, но «отверженный Носферату» просто напрашивается на это.|Не у всех Каитиффов Носферату есть этот недостаток, и никто не знает, почему.');
  DataBlock.Add('Одержимость внешним видом',
     'Поскольку мы сами не можем увидеть наш облик, многие из нашего рода становятся завороженными различными чертами в собственном облике. Эта навязчивая идея может быть незначительной на первых этапах (1 точка), проявляя себя в многочисленных повторяющихся вопросах к окружающим о собственной внешности («С моей прической все в порядке? Точно?») до маниакальной модели поведения, при котором субъект постоянно расчесывает волосы, поправляет одежду, и прочее подобное. Порой из первичных симптомов одержимость может развиться в глубокую манию (5 точек), при которой субъект посвящает большинство своего времени и времени своих слуг уходу за своим внешним обликом и способен поддержать разговор лишь о своей внешности. К счастью, подобные случаи редки, и в большинстве своем завершаются летальным исходом в течение нескольких недель.|Значительное количество Ласомбра так или иначе узнают, что эту зависимость можно обуздать при помощи ношения маски. Такой подход позволяет получить своеобразный рычаг воздействия – контроль над маской, которую носит и представляет миру субъект, что позволяет каждому Ласомбра создать любой желаемый образ. И впрямь, среди молодых членов клана возникло и развивается соперничество, граничащее с фетишизмом, в отношении украшения масок – кто подберет узор сложнее, вычурнее, агрессивнее. С другой стороны, более старые Ласомбра, склонные к подобному подходу, предпочитают более простые или даже безличные маски.');
  DataBlock.Add('Слабое отражение',
     'Те немногие владеющие данным талантом, который, по моему мнению, действительно достоин дальнейшего развития, могут на самом деле создавать отражения в зеркалах, пусть и невероятно бледного, призрачного вида. Объекты, находящиеся за Ласомбра, применяющим данный талант, будут отчетливо видны сквозь созданный образ. Однако, зачастую даже такого слабого отражения достаточно, чтобы отвести подозрения смертных или Камарильи.');
  DataBlock.Add('Сила Теней',
     'Силой Теней позволяет укреплять призываемые тени так, что даже солнечный свет не сразу развеивает их. Даже усиленные тени рассеиваются после 4 часов под солнцем, и это и впрямь не самый приятный сюрприз для врагов, когда даже после восхода солнца тени преследуют их.');
  DataBlock.Add('Неприязнь Теней',
     'Некоторые неудачливые Ласомбра подвержены Неприязни Теней, вследствие чего тени, призываемые этим Ласомбра, могут обратиться против него самого без какой-либо провокации. Ласомбра с данным недостатком должен проходить проверку на Силу воли [Сложность 6] каждый раз, когда он использует Власть над тенью от третьей точки и выше. Успех определяет, что дисциплина прошла успешно; неудача же означает, что тени атакуют призвавшего их');
  DataBlock.Add('Изучающий других',
     'Это Достоинство действует так же, как и Изучающий врагов, за исключением того, что оно касается группы, которая не обязательно враждебна Камарильи.');
  DataBlock.Add('Реки крови',
     'Смерть и насилие повсюду следуют за вами, куда бы ни пошли. Вне зависимости от ваших намерений за вами повсюду следует кровавая резня. Ваши возлюбленные, друзья и знакомые так же могут оказаться на линии огня, и постоянная угроза могут отдалить их от вас, если они вообще выживут. Для вас нет передышки – что бы вы ни делали, куда бы ни пошли, там начинается сущий ад.');

     //Derangement from the Dark Ages
  DataBlock.Add('Персонификация животных (Анимализм)',
     'Некоторые мастера Анимализма настолько привыкают к общению с животными и оказыванию влияния на них, что забывают о том, что обычно животные не настолько развиты, как люди. Каинит, страдающий эт этого расстройства, ведет себя с животными, словно с людьми, говоря с ними как с обычными людьми и ожидая, что они будут отвечать как разумные существа.');
  DataBlock.Add('Бессознательное чтение мыслей (Прорицание)',
     'Каинит, привыкший к использованию «Прорицания» для проникновения в чужой разум при всяком удобном случае, может неожиданно обнаружить, что больше не способен отключать чтение мыслей. На него обрушивается «фоновой шум», или, если находится в компании всего одного или двух человек, он начинает отвечать на незаданные вопросы. Когда это психическое расстройство активно, персонаж получает штраф в +3 к сложности всх Ментальных и Социальных броков, а также штраф в +1 на сопротивление Безумию, если только не находится в компании всего 1–2 человек.');
  DataBlock.Add('Привыкание к иллюзиям (Химерия)',
     'Власть Химерии такова, что она способна создать все, что владелец способен вообразить… или пожелать. Иногда мастера этой Дисциплины впадают в зависимость от фантазий, которые способна создавать Химерия, и пропадают в собственных вымышленных мирах. Когда это расстройство активно, персонаж часами сидит, создавая доставляющие удовольствие иллюзии; чтобы предпринять что-либо иное, игрок должен сделать успешный бросок Силы Воли (сложность 7).');
  DataBlock.Add('Дезориентация (Стремительность)',
     'Это расстройство проявляется у тех, кто слишком настойчиво полагается на высокие уровни «Стремительности». Разум привыкает к медленному миру, который виден при активированной «Стремительности», и оказывается дезориентирован, когда мир «ускоряется» после прекращения действия Дисциплины. Персонаж оказывается сбит с толку темпом мира и получает +1 к сложности всех бросков, когда «Стремительность» не активна. Он может утверждать, что мир движется слишком быстро и что окружающие должны говорить медленно и не бегать.');
  DataBlock.Add('Эмпатическая слепота (Доминирование)',
     'Это расстройство, во многом похожее на то, что в наше время называют социопатией, встречается у часто пользующихся Доминированием. Персонаж становится слеп к нуждам, желаниям и намерениям других. Он не способен понять, почему другие вдруг могут быть несогласны с ним, не выполнять его приказы и вообще не делать чего-либо, чтобы ему служить. Он получает штраф в +3 к сложности всех Социальных бросков при общении с теми, кто не выполняет каждый его приказ, и должен проводить проверку на Безумие (сложность 4), если ему открыто неподчиняются.');
  DataBlock.Add('Недостаточный инстинкт самосохранения (Стойкость)',
     'Иногда каиниты, владеющие высокими урвнями Стойкости, уверяются в собственной неуязвимости — до такой степени, что пренебрегают даже смертельной опасностью. Персонаж уверен, что он несокрушим в бою. Он получает -2 к сложности всех бросков Смелости, но не будет уклоняться, парировать или блокировать наносимый удар, и крайне неохотно покидает поле боя. Если его все же ранили, или если друзья и соратники покинули поле боя, он может принять решение отступить. Чтобы осуществить это, игрок должен сделать бросок Силы Воли. Сложность будет 9, если соратники покинули поле боя, 8 — если он получил ударных\bashing повреждений до уровня «Ранение\Wounded» (-4 уровня здоровья) или больше, 7 — если повреждения летальные, и 6 — если урон аггравированный. В случае смешанного урона используйте наиболее низкую сложность.');
  DataBlock.Add('Навязчивая невидимость (Затемнение)',
     'Это расстройство проявляется у тех пользователей Затемнения, кто или страдает от паранойи, или стремится передвигаться под Затемнением при каждой доступной возможности. В конце концов, страдающий от этого расстройства не может отключить собственное Затемнение. Игрок может сделать бросок Силы Воли (сложность 6), чтобы его персонаж сбросил Затемнение в важной ситуации, но он вновь вернется к невидимости при ближайшей же возможности.');
  DataBlock.Add('Одержимость Тенями (Власть над тенью)',
     'Это не психоз, а скорее физическое состояние, иногда проявляющееся у применяющих «Власть над Тенью». Глаза персонажа превращаются в озера непроницаемой тьмы, в его присутствии тени движутся по собственной воле, и время от времени могут проявлятся спонтанные эффекты «Власти над Тенью». Игрок может подавить этот эффект, потратив пункт Силы Воли.');
  DataBlock.Add('Пренебрежение слабостью (Могущество)',
     'Владеющие «Могуществом» могут ломать бревна и с легкостью сокрушать камень, плоть и кость, и должны быть осторожны, чтобы не повердить окружающих людей и предметы. Страдающие от этого расстройства начинают выказывать полное пренебрежение к тому, что считают слабостью других. Персонаж постоянно отмечает хрупкость предметов и людей, и всегда вкладывает в физическое действие всю свою силу. Рукопожатие ломает руку собеседника, похлопывание по плечу превращается в сокрушительный удар, а, открывая дверь, персонаж вполне способен сорвать ее с петель.');
  DataBlock.Add('Бессознательное влияние (Присутствие)',
     'Как уже разъяснялось в описании дисциплины, каиниты, владеющие «Присутствием», иногда бессознательно активируют силу своей харизмы. Страдающий от «Бессознательного Влияния» делает это постоянно, и что еще больше усугубляет положение, отказывается это осознавать. Беседуя с кем-нибудь, на кого он хотел бы повлиять, он автоматически применяет «Восторг», и даже если его обвиняют в применении Дисциплин, он будет отрицать это, поскольку верит, что жертва считает его невероятно обаятельным без какого-либо использования сверхъестественных способностей.');
  DataBlock.Add('Неконтролируемое Превращение (Превращение)',
     'Обычно для применения «Превращения» требуется сознательное усилие. Однако персонаж, страдающий от «Неконтролируемого Превращения» обнаруживает, что его тело отзывается на подсознательные импульсы и его форма меняется без его сознательного желания. Если Гангрел испытывает гнев, он отращивает «Когти Зверя»; если он боится за свою не-жизнь, он принимает форму тумана. Это не только тратит кровь, но может поставить в неудобное, а то и явно опасное положение (активация «Когтей Зверя» для каинитов является аналогом выхватывания меча). Потратив пункт Силы Воли можно подавить этот эффект на одну сцену, хотя особенно сильные стимулы могут по-прежнему вызывать изменения (по усмотрению Рассказчика).');
  DataBlock.Add('Кровавый Фетишизм (Смертоносность)',
     'Чаще всего встречающееся среди Ассамитов из касты воинов, это расстройство проявляется как нездоровая одержимость кровью. Страдающие от этого расстройства часто наносят порезы себе и другим, чтобы наблюдать за потоком крови, питаются часто и медленно, чтобы насладиться вкусом крови, мажут свое тело кровью и предпринимают другие малопривлекательные действия, благодаря которым они испытывают глубокое психологическое удовлетворение.');
  DataBlock.Add('Пренебрежение к человеческому облику (Серпенсис)',
     'Благодаря Серпентису Последователь Сета может приблизится к совершенству Сета. Поэтому некоторые Сетиты демонстрируют пренебрежение к собственной человеческой форме, вместо этого предпочитая принимать одну из форм, которую дарует Серпентис. Если кто-нибудь пытается убедить персонажа не принимать подобную форму или выйти из нее, персонаж должен сделать проверку на Безумие\Frenzy (сложность 4), поскольку предложение оставить состояние близости с богом является оскорбительным.');
  DataBlock.Add('Бесконтрольное перетекание (Изменчивость)',
     'Полагаемое некоторыми Цимисхи не психозом, а возвышенным состоянием разума, это расстройство влияет на способность персонажа контролировать эффекты управления плотью. Время от времени проявляются спотнанные эффекты управления плотью и костью, обычно в качестве отзыва на внешние стимулы. Разгневанный Цимисхи может начать отращивать когти, а ласкающий любимого слугу может начать изменять этого слугу, делая того более красивым.');
}
end;

procedure DictionaryFree;
begin
  DataBlock.Free;
  DataBackgrounds.Free;
  DataNature.Free;
  DataDisciplines.Free;
  DataMerits.Free;
end;

procedure GetMemoText(Memo: TMemo; line: string; DictionaryType: byte);
var
  i: integer;
  parts: TStringArray;
begin
  Memo.Clear;
  case DictionaryType of
    0: if DataBlock.ContainsKey(line) = True then
        parts := DataBlock[line];
    1: if DataMerits.ContainsKey(line) = True then
        parts := DataMerits[line];
    2: if DataBackgrounds.ContainsKey(line) = True then
        parts := DataBackgrounds[line];
    3: if DataDisciplines.ContainsKey(line) = True then
        parts := DataDisciplines[line];
    4: if DataNature.ContainsKey(line) = True then
        parts := DataNature[line];
  end;
  if Length(parts) <> 0 then
    for i := Low(parts) to High(parts) do
      Memo.Lines.Add(parts[i]);
end;

end.
