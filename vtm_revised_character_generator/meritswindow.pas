unit MeritsWindow;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Dialogs, StdCtrls,
  ComCtrls, Descriptions, CharacterData, Generics.Collections,
  DefaultTranslator, LCLTranslator;

type
  TMeritData = specialize TDictionary<string, TMeritBlock>;

  { TVTMDosNed }

  TVTMDosNed = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Memo1: TMemo;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    RadioButton5: TRadioButton;
    RadioButton6: TRadioButton;
    RadioButton7: TRadioButton;
    TreeView1: TTreeView;
    procedure Button1Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
  private
    function State: Merit;
  public
    property PlayerState: Merit read State;
  end;

function GetMerFlaw: Merit;
procedure MerBlock(Name: string; InpRating: array of byte; InpMeritType: string;
  InpDicepool: smallint = 0; InpDifficulty: smallint = 0);
procedure DisDictionaryFill;

var
  VTMDosNed: TVTMDosNed;
  i: byte;
  Checked, j: integer;
  RadioPoints: array[1..7] of TRadioButton;
  MeritData: TMeritData;
  SelectedMerit: TMeritBlock;

implementation

function GetMerFlaw: Merit;
const
  MeritsList: array of TTreeList = ((Name: @MeritType_Physical;
    List: (@Merit_AcuteSense, @Merit_Ambidextrous, @Merit_EatFood,
    @Merit_CatlikeBalance, @Merit_BlushofHealth, @Merit_EnchantingVoice,
    @Merit_Daredevil, @Merit_EfficientDigestion, @Merit_HugeSize,
    @Merit_SmelloftheGrave, @Merit_Short, @Merit_HardofHearing,
    @Merit_14thGeneration, @Merit_InfectiousBite, @Merit_BadSight,
    @Merit_OneEye, @Merit_Disfigured, @Merit_Child, @Merit_Deformity,
    @Merit_Lame, @Merit_Monstrous, @Merit_PermanentWound, @Merit_SlowHealing,
    @Merit_Addiction, @Merit_Mute, @Merit_ThinBlood, @Merit_DiseaseCarrier,
    @Merit_Deaf, @Merit_FleshoftheCorpse, @Merit_Blind)),
    (Name: @MeritType_Mental;
    List: (@Merit_CommonSense, @Merit_Concentration, @Merit_TimeSense,
    @Merit_CodeofHonor, @Merit_EideticMemory, @Merit_LightSleeper,
    @Merit_NaturalLinguist, @Merit_CalmHeart, @Merit_IronWill,
    @Merit_DeepSleeper, @Merit_Nightmares, @Merit_Phobia, @Merit_PreyExclusion,
    @Merit_Shy, @Merit_SoftHearted, @Merit_SpeechImpediment, @Merit_ShortFuse,
    @Merit_Territorial, @Merit_Vengeful, @Merit_Amnesia, @Merit_Lunacy,
    @Merit_WeakWilled, @Merit_ConspicuousConsumption)), (Name: @MeritType_Social;
    List: (@Merit_PrestigiousSire, @Merit_NaturalLeader, @Merit_DebtofGratitude,
    @Merit_DarkSecret, @Merit_InfamousSire, @Merit_MistakenIdentity,
    @Merit_SiresResentment, @Merit_Enemy, @Merit_Hunted,
    @Merit_ProbationarySectMember)), (Name: @MeritType_Supernatural;
    List: (@Merit_Medium, @Merit_MagicResistance, @Merit_OracularAbility,
    @Merit_SpiritMentor, @Merit_Unbondable, @Merit_Lucky, @Merit_TrueLove,
    @Merit_NineLives, @Merit_TrueFaith, @Merit_TouchofFrost,
    @Merit_RepulsedbyGarlic, @Merit_Cursed, @Merit_CastNoReflection,
    @Merit_EeriePresence, @Merit_RepelledbyCrosses, @Merit_CantCrossRunningWater,
    @Merit_Haunted, @Merit_GripoftheDamned, @Merit_DarkFate, @Merit_LightSensitive)),
    (Name: @Clan_Malkavian; List: (@Merit_ImmaculateAura, @Merit_DeadenedNerves,
    @Merit_BenevolentBlood, @Merit_SympatheticBond, @Merit_DisembodiedMentor,
    @Merit_Stigmata, @Merit_Infectious)), (Name: @BackgroundType_Ghouls;
    List: (@Merit_PaleAura, @Merit_BloodFlawImmunity, @Merit_BenevolentDomitor,
    @Merit_Kinfolk, @Merit_SupernaturalCompanion, @Merit_TrueGypsy,
    @Merit_GhoulUnbondable, @Merit_VicissitudeVision, @Merit_VicissitudeFangs,
    @Merit_VicissitudeDigestive, @Merit_VicissitudeSpurs,
    @Merit_VicissitudeCarapace, @Merit_VicissitudePatagia, @Merit_VirulentStrike,
    @Merit_ArtificiallyAged, @Merit_DomitorPariah, @Merit_RomanticNotions,
    @Merit_VitaeSink)), (Name: @Clan_Assamites;
    List: (@Merit_MagicalAddict, @Merit_Unbroken, @Merit_MarijavaContact,
    @Merit_UnconqueredAlly, @Merit_UnconqueredEnemy, @Merit_Disgraced,
    @Merit_SilsilaEnemy, @Merit_DuatEnemy)), (Name: @Clan_Ventrue;
    List: (@Merit_Paragon)), (Name: @Clan_Nosferatu;
    List: (@Merit_LizardLimbs, @Merit_LongFingers, @Merit_OversizedFangs,
    @Merit_Piscine, @Merit_Slimy, @Merit_GapingMaw, @Merit_ProjectiveVomiting,
    @Merit_SleepUnseen, @Merit_ToughHide, @Merit_FalseReflection,
    @Merit_FoulBlood, @Merit_ReptileBuddy, @Merit_Patagia, @Merit_RuggedBadLooks,
    @Merit_BluntFangs, @Merit_InfamousAutarkis, @Merit_Stench,
    @Merit_Anosmia, @Merit_ParasiticInfestation, @Merit_EnemyBlood,
    @Merit_Necrophile, @Merit_WitheredLeg, @Merit_Putrescent,
    @Merit_Traitor, @Merit_Contagious, @Merit_Incoherent, @Merit_Disgusting,
    @Merit_NosferatuCaitiff, @Merit_SwarmAttractor)), (Name: @Clan_Tremere;
    List: (@Merit_AttunedTaste, @Merit_EmbracedWithouttheCup,
    @Merit_BoundtotheCouncil, @Merit_DoubleBetrayer, @Merit_ThaumaturgicallyInept)),
    (Name: @Clan_Tzimisce; List: (@Merit_PainTolerance, @Merit_DraconsTemperament,
    @Merit_HavenAffinity, @Merit_RevenantDisciplines, @Merit_AncestralSoilDependence,
    @Merit_Scarface, @Merit_RevenantWeakness, @Merit_Consumption,
    @Merit_PrivacyObsession)),
    (Name: @Clan_Lasombra;
    List: (@Merit_WeatherSense, @Merit_ControllableNightSight,
    @Merit_PelagicHarmony, @Merit_PoseidonsCall, @Merit_UncontrollableNightSight,
    @Merit_PelagicCompulsion, @Merit_DeathsReflection, @Merit_FaintReflection,
    @Merit_ImageObsession, @Merit_EnmityofShadows, @Merit_StrenghtofShadows)),
    (Name: @Clan_Giovanni;
    List: (@Merit_Inbred, @Merit_ConsanguineousResistance, @Merit_ProxyKissed,
    @Merit_SanguineIncongruity, @Merit_ShadowWalker)),
    (Name: @BackgroundType_Thinblooded;
    List: (@Merit_14thGeneration, @Merit_15thGeneration, @Merit_ThinBlood,
    @Merit_RavagingYears, @Merit_Hemetic, @Merit_ClanWeakness,
    @Merit_Decrepitude, @Merit_Fangless, @Merit_FlawsofSuperstition, @Merit_Ward)), (
    Name: @BackgroundType_Dhampir;
    List: (@Merit_PerceiveVampires, @Merit_FragileBones)), (
    Name: @BackgroundType_Camarilla;
    List: (@Merit_Bruiser, @Merit_FriendlyFace, @Merit_Twitch,
    @Merit_DulledBite, @Merit_OpenWound, @Merit_PermanentFangs,
    @Merit_GlowingEyes, @Merit_ColdlyLogical, @Merit_UsefulKnowledge,
    @Merit_ComputerAptitude, @Merit_Precocious, @Merit_Impatient,
    @Merit_Unconvinced, @Merit_Stereotype, @Merit_ThirstForInnocence,
    @Merit_VictimoftheMasquerade, @Merit_GuiltWracked, @Merit_ElysiumRegular,
    @Merit_FormerGhoul, @Merit_Harmless, @Merit_Protege, @Merit_Rep,
    @Merit_SabbatSurvivor, @Merit_Boon, @Merit_Bullyboy, @Merit_OldPal,
    @Merit_OpenRoad, @Merit_ScholarofEnemies, @Merit_ScholarofOthers,
    @Merit_SheriffsFriend, @Merit_Domain, @Merit_AlternateIndentify,
    @Merit_FriendoftheUnderground, @Merit_Mole, @Merit_RisingStar,
    @Merit_HolderofOffice, @Merit_ClanFriendship, @Merit_BrokenBond,
    @Merit_PrimogenFriendship, @Merit_Harpy, @Merit_Primogen,
    @Merit_BotchedPresentation, @Merit_Expendable, @Merit_InCompleteUnderstanding,
    @Merit_NewArrival, @Merit_NewKid, @Merit_RecruitmentTraget,
    @Merit_Sympathizer, @Merit_Bound, @Merit_Catspaw, @Merit_EscapeTarget,
    @Merit_Failure, @Merit_MasqueradeBreaker, @Merit_OldFlame,
    @Merit_RivalSires, @Merit_Uppity, @Merit_DisgraceTotheBlood,
    @Merit_FormerPrince, @Merit_HuntedLikeADog, @Merit_Narc,
    @Merit_SleepingWiththeEnemy, @Merit_ClanEnmity, @Merit_LoathsomeRegnat,
    @Merit_Overextended, @Merit_BloodHunted, @Merit_Laughingstock,
    @Merit_RedList, @Merit_DeceptiveAura, @Merit_HealingTouch,
    @Merit_InoffensiveToAnimals, @Merit_HiddenDiablerie,
    @Merit_AdditionalDiscipline, @Merit_ColdBreeze, @Merit_BeaconoftheUnholy,
    @Merit_Deathsight, @Merit_LordoftheFlies)), (Name: @BackgroundType_Sabbat;
    List: (@Merit_EarlyRiser, @Merit_VulnerabilitytoSilver, @Merit_Lazy,
    @Merit_InfertileVitae, @Merit_Sanctity, @Merit_SpecialResponsibility,
    @Merit_Introspection, @Merit_Flashbacks)), (Name: @BackgroundType_Elder;
    List: (@Merit_Holdings, @Merit_MummyCompanion, @Merit_Paramour,
    @Merit_LimitedParanoia, @Merit_Patience, @Merit_PowerfulChilde,
    @Merit_PrestationGifts, @Merit_BastardChilder, @Merit_VengefulChilde,
    @Merit_DeathWish, @Merit_KnownDiabolist, @Merit_SecretDiabolist,
    @Merit_EmotionalIsolation, @Merit_Ennui, @Merit_MatricidePatricide,
    @Merit_JiltedParamour, @Merit_ExtremeParanoia, @Merit_Poverty,
    @Merit_PrestationDebt, @Merit_RecentlyArisen, @Merit_Routine,
    @Merit_Vainglorious, @Merit_LoyalChilde, @Merit_Enlightened)), (Name: @Clan_Brujah;
    List: (@Merit_Compassionate, @Merit_DynamicPersonality,
    @Merit_ObviousPredator, @Merit_Uncontrollable)), (Name: @Clan_Toreador;
    List: (@Merit_EyeforBeauty, @Merit_MortalDouble, @Merit_Refined,
    @Merit_Blase, @Merit_Gifted, @Merit_GreaterColors, @Merit_SupernaturalSpouse,
    @Merit_PowerfulGhoul, @Merit_VampireSpouse, @Merit_PoorTaste,
    @Merit_Rival, @Merit_TorturedArtist, @Merit_Vulgar, @Merit_ArtisticallyInept,
    @Merit_SocialOutcast)), (Name: @Clan_FollowersofSet;
    List: (@Merit_DrugResistance, @Merit_PoisonousBite, @Merit_AddictiveBlood,
    @Merit_Scales, @Merit_ForkedTongue, @Merit_Heartless, @Merit_AuraoftheWyrm)),
    (Name: @Clan_Ravnos; List: (@Merit_CharmedSamadji, @Merit_FamilyAllegiance,
    @Merit_Phralmulo, @Merit_FamilyEnmity, @Merit_Marhime, @Merit_WuzhoEnemy)),
    (Name: @Clan_Gangrel; List: (@Merit_Superstitious, @Merit_RuseoftheWolfsClothing,
    @Merit_GiftofProteus)));
var
  treepointer: TTreeNode;
begin
  with TVTMDosNed.Create(Application) do
  try
    for i := 1 to 7 do RadioPoints[i] :=
        (FindComponent('RadioButton' + IntToStr(i)) as TRadioButton);
    for i := 0 to High(MeritsList) do
    begin
      TreeView1.Items.Add(nil, string(MeritsList[i].Name^));
      treepointer := TreeView1.Items.GetLastNode;
      TreeView1.Items.AddChild(treepointer, string(MeritType_Merit));
      TreeView1.Items.AddChild(treepointer, string(MeritType_Flaw));
      for j := 0 to High(MeritsList[i].List) do
        if MeritData[string(MeritsList[i].List[j]^)].MeritType = MeritType_Merit then
          TreeView1.Items.AddChild(TreeView1.Items.FindNodeWithTextPath(
            Format('%s/%s', [string(MeritsList[i].Name^), MeritType_Merit])),
            string(MeritsList[i].List[j]^))
        else
          TreeView1.Items.AddChild(TreeView1.Items.FindNodeWithTextPath(
            Format('%s/%s', [string(MeritsList[i].Name^), MeritType_Flaw])),
            string(MeritsList[i].List[j]^));
      if TreeView1.Items.FindNodeWithTextPath(Format('%s/%s',
        [string(MeritsList[i].Name^), MeritType_Merit])).HasChildren = False then
        TreeView1.Items.Delete(TreeView1.Items.FindNodeWithTextPath(
          Format('%s/%s', [string(MeritsList[i].Name^), MeritType_Merit])));
      if TreeView1.Items.FindNodeWithTextPath(Format('%s/%s',
        [string(MeritsList[i].Name^), MeritType_Flaw])).HasChildren = False then
        TreeView1.Items.Delete(TreeView1.Items.FindNodeWithTextPath(
          Format('%s/%s', [string(MeritsList[i].Name^), MeritType_Flaw])));
    end;
    TreeView1.FullCollapse;
    TreeView1.AlphaSort;
    ShowModal;
    if ModalResult = mrOk then
      Result := PlayerState;
  finally
    Free;
  end;
end;

procedure MerBlock(Name: string; InpRating: array of byte; InpMeritType: string;
  InpDicepool: smallint = 0; InpDifficulty: smallint = 0);
var
  temp: TMeritBlock;
begin
  with temp do
  begin
    SetLength(Rating, Length(InpRating));
    for i := Low(InpRating) to High(InpRating) do
      Rating[i] := InpRating[i];
    MeritType := InpMeritType;
    CanBeActivated := boolean(InpDifficulty) or boolean(InpDicepool);
    Effect.MeritDifficultyEffect := InpDifficulty;
    Effect.MeritDicepoolEffect := InpDicepool;
  end;
  MeritData.Add(Name, temp);
end;

{$R *.lfm}

{ TVTMDosNed }

procedure DisDictionaryFill;
begin
  MeritData := TMeritData.Create;
  MerBlock(Merit_AcuteSense, [1], MeritType_Merit, 0, -2);
  MerBlock(Merit_Ambidextrous, [1], MeritType_Merit);
  MerBlock(Merit_EatFood, [1], MeritType_Merit);
  MerBlock(Merit_CatlikeBalance, [1], MeritType_Merit, 0, -2);
  MerBlock(Merit_BlushofHealth, [2], MeritType_Merit);
  MerBlock(Merit_EnchantingVoice, [2], MeritType_Merit, 0, -2);
  MerBlock(Merit_Daredevil, [3], MeritType_Merit, 3, 0);
  MerBlock(Merit_EfficientDigestion, [3], MeritType_Merit);
  MerBlock(Merit_HugeSize, [4], MeritType_Merit);
  MerBlock(Merit_SmelloftheGrave, [1], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Short, [1], MeritType_Flaw);
  MerBlock(Merit_HardofHearing, [1], MeritType_Flaw, 0, 2);
  MerBlock(Merit_14thGeneration, [2], MeritType_Flaw);
  MerBlock(Merit_InfectiousBite, [2], MeritType_Flaw);
  MerBlock(Merit_BadSight, [1, 3], MeritType_Flaw, 0, 2);
  MerBlock(Merit_OneEye, [2], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Disfigured, [2], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Child, [3], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Deformity, [3], MeritType_Flaw);
  MerBlock(Merit_Lame, [3], MeritType_Flaw);
  MerBlock(Merit_Monstrous, [3], MeritType_Flaw);
  MerBlock(Merit_PermanentWound, [3], MeritType_Flaw);
  MerBlock(Merit_SlowHealing, [3], MeritType_Flaw);
  MerBlock(Merit_Addiction, [3], MeritType_Flaw);
  MerBlock(Merit_Mute, [4], MeritType_Flaw);
  MerBlock(Merit_ThinBlood, [4], MeritType_Flaw);
  MerBlock(Merit_DiseaseCarrier, [4], MeritType_Flaw);
  MerBlock(Merit_Deaf, [4], MeritType_Flaw, 0, 3);
  MerBlock(Merit_FleshoftheCorpse, [5], MeritType_Flaw);
  MerBlock(Merit_Blind, [6], MeritType_Flaw, 0, 2);
  MerBlock(Merit_CommonSense, [1], MeritType_Merit);
  MerBlock(Merit_Concentration, [1], MeritType_Merit);
  MerBlock(Merit_TimeSense, [1], MeritType_Merit);
  MerBlock(Merit_CodeofHonor, [2], MeritType_Merit, 2);
  MerBlock(Merit_EideticMemory, [2], MeritType_Merit);
  MerBlock(Merit_LightSleeper, [2], MeritType_Merit);
  MerBlock(Merit_NaturalLinguist, [2], MeritType_Merit, 3);
  MerBlock(Merit_CalmHeart, [3], MeritType_Merit, 2);
  MerBlock(Merit_IronWill, [3], MeritType_Merit, 3);
  MerBlock(Merit_DeepSleeper, [1], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Nightmares, [1], MeritType_Flaw, -1);
  MerBlock(Merit_Phobia, [2], MeritType_Flaw);
  MerBlock(Merit_PreyExclusion, [1], MeritType_Flaw);
  MerBlock(Merit_Shy, [1], MeritType_Flaw, 0, 2);
  MerBlock(Merit_SoftHearted, [1], MeritType_Flaw);
  MerBlock(Merit_SpeechImpediment, [1], MeritType_Flaw, 0, 2);
  MerBlock(Merit_ShortFuse, [2], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Territorial, [2], MeritType_Flaw);
  MerBlock(Merit_Vengeful, [2], MeritType_Flaw);
  MerBlock(Merit_Amnesia, [2], MeritType_Flaw);
  MerBlock(Merit_Lunacy, [2], MeritType_Flaw);
  MerBlock(Merit_WeakWilled, [3], MeritType_Flaw);
  MerBlock(Merit_ConspicuousConsumption, [4], MeritType_Flaw);
  MerBlock(Merit_PrestigiousSire, [1], MeritType_Merit);
  MerBlock(Merit_NaturalLeader, [1], MeritType_Merit, 2);
  MerBlock(Merit_DebtofGratitude, [1, 2, 3], MeritType_Merit);
  MerBlock(Merit_DarkSecret, [1], MeritType_Flaw);
  MerBlock(Merit_InfamousSire, [1], MeritType_Flaw);
  MerBlock(Merit_MistakenIdentity, [1], MeritType_Flaw);
  MerBlock(Merit_SiresResentment, [1], MeritType_Flaw);
  MerBlock(Merit_Enemy, [1, 2, 3, 4, 5], MeritType_Flaw);
  MerBlock(Merit_Hunted, [4], MeritType_Flaw);
  MerBlock(Merit_ProbationarySectMember, [4], MeritType_Flaw);
  MerBlock(Merit_Medium, [2], MeritType_Merit);
  MerBlock(Merit_MagicResistance, [2], MeritType_Merit);
  MerBlock(Merit_OracularAbility, [3], MeritType_Merit);
  MerBlock(Merit_SpiritMentor, [3], MeritType_Merit);
  MerBlock(Merit_Unbondable, [3], MeritType_Merit);
  MerBlock(Merit_Lucky, [3], MeritType_Merit);
  MerBlock(Merit_TrueLove, [4], MeritType_Merit);
  MerBlock(Merit_NineLives, [6], MeritType_Merit);
  MerBlock(Merit_TrueFaith, [7], MeritType_Merit);
  MerBlock(Merit_TouchofFrost, [1], MeritType_Flaw);
  MerBlock(Merit_RepulsedbyGarlic, [1], MeritType_Flaw);
  MerBlock(Merit_Cursed, [1, 2, 3, 4, 5], MeritType_Flaw);
  MerBlock(Merit_CastNoReflection, [1], MeritType_Flaw);
  MerBlock(Merit_EeriePresence, [2], MeritType_Flaw, 0, 2);
  MerBlock(Merit_RepelledbyCrosses, [3], MeritType_Flaw);
  MerBlock(Merit_CantCrossRunningWater, [3], MeritType_Flaw);
  MerBlock(Merit_Haunted, [3], MeritType_Flaw);
  MerBlock(Merit_GripoftheDamned, [4], MeritType_Flaw);
  MerBlock(Merit_DarkFate, [5], MeritType_Flaw, -1, 0);
  MerBlock(Merit_LightSensitive, [5], MeritType_Flaw);
  MerBlock(Merit_PaleAura, [1], MeritType_Merit);
  MerBlock(Merit_BloodFlawImmunity, [2], MeritType_Merit);
  MerBlock(Merit_VirulentStrike, [7], MeritType_Merit);
  MerBlock(Merit_Kinfolk, [4, 4], MeritType_Merit);
  MerBlock(Merit_DomitorPariah, [2], MeritType_Flaw);
  MerBlock(Merit_SupernaturalCompanion, [5], MeritType_Merit);
  MerBlock(Merit_GhoulUnbondable, [6], MeritType_Merit);
  MerBlock(Merit_VicissitudeVision, [1], MeritType_Merit, 0, -2);
  MerBlock(Merit_VicissitudeFangs, [1], MeritType_Merit, 0, -2);
  MerBlock(Merit_VicissitudeDigestive, [2], MeritType_Merit, 0, 2);
  MerBlock(Merit_VicissitudeSpurs, [2], MeritType_Merit, 0, 2);
  MerBlock(Merit_VicissitudeCarapace, [3], MeritType_Merit, 0, 2);
  MerBlock(Merit_VicissitudePatagia, [4], MeritType_Merit, 0, -1);
  MerBlock(Merit_TrueGypsy, [5], MeritType_Merit);
  MerBlock(Merit_BenevolentDomitor, [3], MeritType_Merit);
  MerBlock(Merit_ArtificiallyAged, [2], MeritType_Flaw, -1);
  MerBlock(Merit_RomanticNotions, [2], MeritType_Flaw);
  MerBlock(Merit_VitaeSink, [3], MeritType_Flaw);
  MerBlock(Merit_ImmaculateAura, [1], MeritType_Merit);
  MerBlock(Merit_DeadenedNerves, [4], MeritType_Merit, 0, 3);
  MerBlock(Merit_BenevolentBlood, [1], MeritType_Merit);
  MerBlock(Merit_SympatheticBond, [5], MeritType_Merit);
  MerBlock(Merit_DisembodiedMentor, [5], MeritType_Merit);
  MerBlock(Merit_Stigmata, [2, 4], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Infectious, [3], MeritType_Flaw);
  MerBlock(Merit_LizardLimbs, [1], MeritType_Merit, -3);
  MerBlock(Merit_LongFingers, [1], MeritType_Merit, 1);
  MerBlock(Merit_OversizedFangs, [1], MeritType_Merit, 1);
  MerBlock(merit_GapingMaw, [2], MeritType_Merit);
  MerBlock(Merit_Patagia, [4], MeritType_Merit);
  MerBlock(Merit_Piscine, [1], MeritType_Merit, 0, -1);
  MerBlock(Merit_Slimy, [2], MeritType_Merit, 0, -1);
  MerBlock(Merit_ProjectiveVomiting, [2], MeritType_Merit);
  MerBlock(Merit_SleepUnseen, [2], MeritType_Merit);
  MerBlock(Merit_ToughHide, [2], MeritType_Merit, 1);
  MerBlock(Merit_FalseReflection, [3], MeritType_Merit);
  MerBlock(Merit_FoulBlood, [3], MeritType_Merit);
  MerBlock(Merit_ReptileBuddy, [3], MeritType_Merit);
  MerBlock(Merit_RuggedBadLooks, [5], MeritType_Merit);
  MerBlock(Merit_BluntFangs, [1], MeritType_Flaw);
  MerBlock(Merit_WitheredLeg, [1], MeritType_Flaw);
  MerBlock(Merit_Incoherent, [5], MeritType_Flaw);
  MerBlock(Merit_Necrophile, [3], MeritType_Flaw);
  MerBlock(Merit_Traitor, [4], MeritType_Flaw);
  MerBlock(Merit_Anosmia, [2], MeritType_Flaw);
  MerBlock(Merit_Contagious, [5], MeritType_Flaw);
  MerBlock(Merit_EnemyBlood, [3], MeritType_Flaw);
  MerBlock(Merit_Stench, [1], MeritType_Flaw, -2);
  MerBlock(Merit_ParasiticInfestation, [1], MeritType_Flaw);
  MerBlock(Merit_InfamousAutarkis, [1], MeritType_Flaw);
  MerBlock(Merit_Putrescent, [3], MeritType_Flaw, -1);
  MerBlock(Merit_AttunedTaste, [2], MeritType_Merit);
  MerBlock(Merit_EmbracedWithouttheCup, [3], MeritType_Merit);
  MerBlock(Merit_BoundtotheCouncil, [3], MeritType_Flaw);
  MerBlock(Merit_DoubleBetrayer, [4], MeritType_Flaw, 0, 2);
  MerBlock(Merit_ThaumaturgicallyInept, [5],
    MeritType_Flaw, 0, 4);
  MerBlock(Merit_Paragon, [6], MeritType_Merit);
  MerBlock(Merit_PainTolerance, [2], MeritType_Merit);
  MerBlock(Merit_DraconsTemperament, [3], MeritType_Merit);
  MerBlock(Merit_HavenAffinity, [3], MeritType_Merit, 1, 0);
  MerBlock(Merit_RevenantDisciplines, [3], MeritType_Merit);
  MerBlock(Merit_RevenantWeakness, [3], MeritType_Flaw);
  MerBlock(Merit_Consumption, [5], MeritType_Flaw);
  MerBlock(Merit_Scarface, [2, 3, 4], MeritType_Flaw, 0, 1);
  MerBlock(Merit_PrivacyObsession, [3], MeritType_Flaw);
  MerBlock(Merit_AncestralSoilDependence, [2], MeritType_Flaw);
  MerBlock(Merit_PelagicCompulsion, [2], MeritType_Flaw, -1);
  MerBlock(Merit_ControllableNightSight, [2], MeritType_Merit);
  MerBlock(Merit_PelagicHarmony, [3], MeritType_Merit, 0, -1);
  MerBlock(Merit_WeatherSense, [1], MeritType_Merit);
  MerBlock(Merit_PoseidonsCall, [1], MeritType_Flaw);
  MerBlock(Merit_DeathsReflection, [3], MeritType_Flaw);
  MerBlock(Merit_UncontrollableNightSight, [2], MeritType_Flaw);
  MerBlock(Merit_ConsanguineousResistance, [1], MeritType_Merit);
  MerBlock(Merit_ProxyKissed, [4], MeritType_Merit);
  MerBlock(Merit_SanguineIncongruity, [5], MeritType_Merit);
  MerBlock(Merit_Inbred, [1, 2, 3, 4, 5], MeritType_Flaw);
  MerBlock(Merit_ShadowWalker, [6], MeritType_Flaw);
  MerBlock(Merit_MagicalAddict, [3, 5], MeritType_Flaw);
  MerBlock(Merit_Unbroken, [3], MeritType_Flaw, 0, -1);
  MerBlock(Merit_Hemetic, [4], MeritType_Flaw);
  MerBlock(Merit_Fangless, [2], MeritType_Flaw);
  MerBlock(Merit_15thGeneration, [4], MeritType_Flaw);
  MerBlock(Merit_RavagingYears, [2], MeritType_Flaw);
  MerBlock(Merit_FlawsofSuperstition, [1, 2, 3, 4, 5, 6, 7], MeritType_Flaw);
  MerBlock(Merit_Ward, [3], MeritType_Flaw);
  MerBlock(Merit_Decrepitude, [3], MeritType_Flaw);
  MerBlock(Merit_ClanWeakness, [2], MeritType_Flaw);
  MerBlock(Merit_PerceiveVampires, [2, 5], MeritType_Merit);
  MerBlock(Merit_FragileBones, [5], MeritType_Flaw);
  MerBlock(Merit_Bruiser, [1], MeritType_Merit, 0, -1);
  MerBlock(Merit_FriendlyFace, [1], MeritType_Merit, 0, -1);
  MerBlock(Merit_Twitch, [1], MeritType_Flaw);
  MerBlock(Merit_PermanentFangs, [3], MeritType_Flaw);
  MerBlock(Merit_GlowingEyes, [3], MeritType_Flaw);
  MerBlock(Merit_OpenWound, [2, 4], MeritType_Flaw, 0, 1);
  MerBlock(Merit_ComputerAptitude, [2], MeritType_Merit, 0, -2);
  MerBlock(Merit_Precocious, [3], MeritType_Merit);
  MerBlock(Merit_DulledBite, [2], MeritType_Flaw);
  MerBlock(Merit_GuiltWracked, [4], MeritType_Flaw);
  MerBlock(Merit_Impatient, [1], MeritType_Flaw);
  MerBlock(Merit_UsefulKnowledge, [1], MeritType_Merit);
  MerBlock(Merit_VictimoftheMasquerade, [2], MeritType_Flaw);
  MerBlock(Merit_ColdlyLogical, [1], MeritType_Merit, 0, -1);
  MerBlock(Merit_SabbatSurvivor, [1], MeritType_Merit, 0, -1);
  MerBlock(Merit_ElysiumRegular, [1], MeritType_Merit);
  MerBlock(Merit_Stereotype, [2], MeritType_Flaw, 0, 2);
  MerBlock(Merit_OldPal, [2], MeritType_Merit);
  MerBlock(Merit_Unconvinced, [1], MeritType_Flaw);
  MerBlock(Merit_ThirstForInnocence, [2], MeritType_Flaw);
  MerBlock(Merit_FriendoftheUnderground, [3], MeritType_Merit, 0, -1);
  MerBlock(Merit_Rep, [1], MeritType_Merit);
  MerBlock(Merit_AlternateIndentify, [3], MeritType_Merit);
  MerBlock(Merit_PrimogenFriendship, [4], MeritType_Merit);
  MerBlock(Merit_Harmless, [1], MeritType_Merit);
  MerBlock(Merit_OpenRoad, [2], MeritType_Merit);
  MerBlock(Merit_FormerGhoul, [1], MeritType_Merit, 0, -1);
  MerBlock(Merit_ScholarofEnemies, [2], MeritType_Merit);
  MerBlock(Merit_ScholarofOthers, [2], MeritType_Merit);
  MerBlock(Merit_RecruitmentTraget, [1], MeritType_Flaw);
  MerBlock(Merit_NewKid, [1], MeritType_Flaw, 0, 1);
  MerBlock(Merit_BotchedPresentation, [1], MeritType_Flaw);
  MerBlock(Merit_Expendable, [1], MeritType_Flaw);
  MerBlock(Merit_Protege, [1], MeritType_Merit, 0, -1);
  MerBlock(Merit_RisingStar, [3], MeritType_Merit, 0, -1);
  MerBlock(Merit_SheriffsFriend, [2], MeritType_Merit);
  MerBlock(Merit_RivalSires, [2], MeritType_Flaw);
  MerBlock(Merit_EscapeTarget, [2], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Catspaw, [2], MeritType_Flaw);
  MerBlock(Merit_InCompleteUnderstanding, [1], MeritType_Flaw);
  MerBlock(Merit_Boon, [1, 2, 3, 4, 5, 6], MeritType_Merit);
  MerBlock(Merit_Primogen, [7], MeritType_Merit);
  MerBlock(Merit_HolderofOffice, [3, 4, 5], MeritType_Merit);
  MerBlock(Merit_BrokenBond, [4], MeritType_Merit);
  MerBlock(Merit_DeceptiveAura, [1], MeritType_Merit);
  MerBlock(Merit_OldFlame, [2], MeritType_Flaw);
  MerBlock(Merit_HuntedLikeADog, [3], MeritType_Flaw);
  MerBlock(Merit_NewArrival, [1], MeritType_Flaw);
  MerBlock(Merit_Bullyboy, [2], MeritType_Merit);
  MerBlock(Merit_Harpy, [5], MeritType_Merit, 0, -1);
  MerBlock(Merit_ClanFriendship, [4], MeritType_Merit, 0, -2);
  MerBlock(Merit_RedList, [7], MeritType_Flaw);
  MerBlock(Merit_BeaconoftheUnholy, [2], MeritType_Flaw);
  MerBlock(Merit_DisgraceTotheBlood, [3], MeritType_Flaw);
  MerBlock(Merit_LoathsomeRegnat, [4], MeritType_Flaw);
  MerBlock(Merit_MasqueradeBreaker, [2], MeritType_Flaw);
  MerBlock(Merit_Domain, [2, 3, 4], MeritType_Merit);
  MerBlock(Merit_Sympathizer, [1], MeritType_Flaw);
  MerBlock(Merit_Failure, [2], MeritType_Flaw);
  MerBlock(Merit_ColdBreeze, [1], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Deathsight, [2], MeritType_Flaw);
  MerBlock(Merit_FormerPrince, [3], MeritType_Flaw);
  MerBlock(Merit_HealingTouch, [1], MeritType_Merit);
  MerBlock(Merit_SleepingWiththeEnemy, [3], MeritType_Flaw);
  MerBlock(Merit_Mole, [3], MeritType_Merit);
  MerBlock(Merit_BloodHunted, [4, 6], MeritType_Flaw);
  MerBlock(Merit_Uppity, [2], MeritType_Flaw, 0, 2);
  MerBlock(Merit_LordoftheFlies, [2], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Narc, [3], MeritType_Flaw, 0, 1);
  MerBlock(Merit_InoffensiveToAnimals, [1], MeritType_Merit);
  MerBlock(Merit_ClanEnmity, [4], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Bound, [2], MeritType_Flaw);
  MerBlock(Merit_Laughingstock, [5], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Overextended, [4], MeritType_Flaw);
  MerBlock(Merit_AdditionalDiscipline, [5], MeritType_Merit);
  MerBlock(Merit_HiddenDiablerie, [3], MeritType_Merit);
  MerBlock(Merit_EarlyRiser, [1], MeritType_Merit);
  MerBlock(Merit_VulnerabilitytoSilver, [2], MeritType_Flaw);
  MerBlock(Merit_Lazy, [3], MeritType_Flaw, 0, 1);
  MerBlock(Merit_SpecialResponsibility, [1], MeritType_Flaw);
  MerBlock(Merit_Sanctity, [2], MeritType_Merit);
  MerBlock(Merit_InfertileVitae, [5], MeritType_Flaw);
  MerBlock(Merit_Introspection, [1], MeritType_Merit, 2);
  MerBlock(Merit_Flashbacks, [6], MeritType_Flaw);
  MerBlock(Merit_Holdings, [1, 2, 3, 4, 5], MeritType_Merit);
  MerBlock(Merit_Patience, [3], MeritType_Merit, 0, -1);
  MerBlock(Merit_MummyCompanion, [5], MeritType_Merit);
  MerBlock(Merit_Paramour, [3, 4, 5], MeritType_Merit);
  MerBlock(Merit_LimitedParanoia, [2], MeritType_Merit, 0, -1);
  MerBlock(Merit_PowerfulChilde, [1, 2, 3, 4, 5], MeritType_Merit);
  MerBlock(Merit_PrestationGifts, [2, 3, 4, 5, 6], MeritType_Merit, 0, -1);
  MerBlock(Merit_BastardChilder, [2], MeritType_Flaw);
  MerBlock(Merit_VengefulChilde, [2], MeritType_Flaw);
  MerBlock(Merit_DeathWish, [1, 2, 3, 4, 5], MeritType_Flaw);
  MerBlock(Merit_KnownDiabolist, [5], MeritType_Flaw, 0, 3);
  MerBlock(Merit_SecretDiabolist, [2], MeritType_Flaw, 0, 3);
  MerBlock(Merit_EmotionalIsolation, [1], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Ennui, [2], MeritType_Flaw, 0, 1);
  MerBlock(Merit_MatricidePatricide, [4], MeritType_Flaw);
  MerBlock(Merit_JiltedParamour, [1, 2, 3], MeritType_Flaw);
  MerBlock(Merit_ExtremeParanoia, [3], MeritType_Flaw);
  MerBlock(Merit_Poverty, [1], MeritType_Flaw);
  MerBlock(Merit_PrestationDebt, [1, 2, 3, 4, 5], MeritType_Flaw);
  MerBlock(Merit_RecentlyArisen, [3], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Routine, [2], MeritType_Flaw);
  MerBlock(Merit_Vainglorious, [1, 2, 3], MeritType_Flaw, 0, 1);
  MerBlock(Merit_LoyalChilde, [3], MeritType_Merit);
  MerBlock(Merit_Enlightened, [1, 2, 3, 4, 5, 6, 7], MeritType_Merit, 0, 1);
  MerBlock(Merit_Compassionate, [4], MeritType_Merit);
  MerBlock(Merit_DynamicPersonality, [5], MeritType_Merit);
  MerBlock(Merit_ObviousPredator, [2], MeritType_Flaw, 0, 2);
  MerBlock(Merit_Uncontrollable, [5], MeritType_Flaw);
  MerBlock(Merit_EyeforBeauty, [1], MeritType_Merit, 0, -3);
  MerBlock(Merit_MortalDouble, [2], MeritType_Merit);
  MerBlock(Merit_Refined, [2], MeritType_Merit, 0, -3);
  MerBlock(Merit_Blase, [3], MeritType_Merit);
  MerBlock(Merit_Gifted, [3], MeritType_Merit, 0, -3);
  MerBlock(Merit_GreaterColors, [3], MeritType_Merit, 0, -1);
  MerBlock(Merit_SupernaturalSpouse, [4], MeritType_Merit);
  MerBlock(Merit_PowerfulGhoul, [5], MeritType_Merit);
  MerBlock(Merit_VampireSpouse, [5], MeritType_Merit);
  MerBlock(Merit_PoorTaste, [1], MeritType_Flaw);
  MerBlock(Merit_Rival, [1], MeritType_Flaw);
  MerBlock(Merit_TorturedArtist, [1], MeritType_Flaw);
  MerBlock(Merit_Vulgar, [1], MeritType_Flaw);
  MerBlock(Merit_ArtisticallyInept, [2], MeritType_Flaw, 0, 2);
  MerBlock(Merit_SocialOutcast, [3], MeritType_Flaw);
  MerBlock(Merit_DrugResistance, [2], MeritType_Merit);
  MerBlock(Merit_PoisonousBite, [2], MeritType_Merit);
  MerBlock(Merit_AddictiveBlood, [3], MeritType_Merit);
  MerBlock(Merit_Scales, [1, 2, 3], MeritType_Flaw);
  MerBlock(Merit_ForkedTongue, [2], MeritType_Flaw);
  MerBlock(Merit_Heartless, [4], MeritType_Flaw);
  MerBlock(Merit_AuraoftheWyrm, [5], MeritType_Flaw);
  MerBlock(Merit_CharmedSamadji, [1, 2, 3, 4], MeritType_Merit);
  MerBlock(Merit_FamilyAllegiance, [2], MeritType_Merit);
  MerBlock(Merit_Phralmulo, [3], MeritType_Merit);
  MerBlock(Merit_FamilyEnmity, [2], MeritType_Flaw);
  MerBlock(Merit_Marhime, [3], MeritType_Flaw);
  MerBlock(Merit_WuzhoEnemy, [2], MeritType_Flaw);
  MerBlock(Merit_Disgusting, [2], MeritType_Merit);
  MerBlock(Merit_SwarmAttractor, [2], MeritType_Merit);
  MerBlock(Merit_NosferatuCaitiff, [1], MeritType_Flaw);
  MerBlock(Merit_FaintReflection, [2], MeritType_Merit);
  MerBlock(Merit_ImageObsession, [1, 2, 3, 4, 5], MeritType_Flaw);
  MerBlock(Merit_EnmityofShadows, [4], MeritType_Flaw);
  MerBlock(Merit_StrenghtofShadows, [4], MeritType_Merit);
  MerBlock(Merit_Superstitious, [2], MeritType_Flaw);
  MerBlock(Merit_RuseoftheWolfsClothing, [2], MeritType_Merit);
  MerBlock(Merit_GiftofProteus, [1, 2, 4], MeritType_Merit);
  MerBlock(Merit_MarijavaContact, [1], MeritType_Merit);
  MerBlock(Merit_UnconqueredAlly, [2], MeritType_Merit);
  MerBlock(Merit_UnconqueredEnemy, [1], MeritType_Flaw, 0, 1);
  MerBlock(Merit_Disgraced, [2], MeritType_Flaw, 0, 1);
  MerBlock(Merit_SilsilaEnemy, [2], MeritType_Flaw);
  MerBlock(Merit_DuatEnemy, [4], MeritType_Flaw);
end;

function TVTMDosNed.State: Merit;//Form Output
begin
  with Result do
  begin
    Name := Label2.Caption;
    Effect.MeritDifficultyEffect := SelectedMerit.Effect.MeritDifficultyEffect;
    Effect.MeritDicepoolEffect := SelectedMerit.Effect.MeritDicepoolEffect;
    if Name = Merit_HugeSize then Effect.ExtraHealth := True
    else
      Effect.ExtraHealth := False;
    if Name = Merit_Daredevil then Effect.DaredevilRemoveOne := True
    else
      Effect.DaredevilRemoveOne := False;
    Rating := abs(StrToInt(RadioPoints[Checked].Caption));
    if Name <> Merit_Kinfolk then MeritType := SelectedMerit.MeritType
    else
      MeritType := Label1.Caption;
    CanBeActivated := SelectedMerit.CanBeActivated;
  end;
end;

procedure TVTMDosNed.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
  RadioButton1.Checked := True;
  for i := 2 to 7 do RadioPoints[i].Visible := False;
  if (Node.Parent = nil) or (Node.Parent.Parent = nil) then
    Label2.Caption := ''
  else
  begin
    Label2.Caption := Node.Text;
    if MeritData.ContainsKey(Label2.Caption) = True then
      SelectedMerit := MeritData[Label2.Caption];
    GetMemoText(Memo1, Label2.Caption, 1);
    if Length(SelectedMerit.Rating) > 1 then
      for i := Low(SelectedMerit.Rating) to High(SelectedMerit.Rating) do
      begin
        RadioPoints[i + 1].Caption := IntToStr(SelectedMerit.Rating[i]);
        RadioPoints[i + 1].Visible := True;
      end
    else
      RadioButton1.Caption := IntToStr(SelectedMerit.Rating[0]);
    label1.Caption := SelectedMerit.MeritType;
  end;
end;

procedure TVTMDosNed.Button1Click(Sender: TObject);
begin
  if (Label2.Caption = '') then
    ShowMessage(SelectItem)
  else
    ModalResult := mrOk;
end;

procedure TVTMDosNed.RadioButton1Click(Sender: TObject);//Kinfolk Check
begin
  if Label2.Caption = Merit_Kinfolk then if RadioButton1.Checked = True then
      Label1.Caption := MeritType_Merit
    else
      Label1.Caption := MeritType_Flaw;
  Checked := (Sender as TRadioButton).tag;
end;

end.
