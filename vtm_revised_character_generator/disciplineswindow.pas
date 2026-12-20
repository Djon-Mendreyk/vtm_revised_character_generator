unit DisciplinesWindow;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, ExtCtrls, StdCtrls,
  ComCtrls, Descriptions, CharacterData, DefaultTranslator, LCLTranslator;

type

  { TVTMDisciplines }

  TVTMDisciplines = class(TForm)
    Button1: TButton;
    CheckGroup1: TCheckGroup;
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Memo1: TMemo;
    TreeView1: TTreeView;
    procedure Button1Click(Sender: TObject);
    procedure CheckGroup1ItemClick(Sender: TObject; Index: integer);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
  private
    power: integer;
    function Dist: BackGrAndDisc;
  public
    property PlayerDist: BackGrAndDisc read Dist;
  end;

function GetDist(More: boolean = False): BackGrAndDisc;

var
  VTMDisciplines: TVTMDisciplines;
  i, j: integer;

implementation

function GetDist(More: boolean = False): BackGrAndDisc;
const
  DisciplinesList: array of TTreeList = ((Name: @Discipline_Animalism;
    List: (@Animalism_FeralWhispers, @Animalism_Beckoning,
    @Animalism_QuelltheBeast, @Animalism_SubsumetheSpirit,
    @Animalism_DrawingOuttheBeast)),
    (Name: @Discipline_Auspex;
    List: (@Auspex_HeightenedSenses, @Auspex_AuraPerception,
    @Auspex_TheSpiritsTouch, @Auspex_Telepathy, @Auspex_PsychicProjection)),
    (Name: @Discipline_Celerity; List: ()),
    (Name: @Discipline_Dominate;
    List: (@Dominate_Command, @Dominate_Mesmerize, @Dominate_TheForgetfulMind,
    @Dominate_Conditioning, @Dominate_Possession)),
    (Name: @Discipline_Fortitude;
    List: ()), (Name: @Discipline_Obfuscate;
    List: (@Obfuscate_CloakofShadows, @Obfuscate_UnseenPresence,
    @Obfuscate_MaskofaThousandFaces, @Obfuscate_FadefromtheMindsEye,
    @Obfuscate_CloaktheGathering)), (Name: @Discipline_Obtenebration;
    List: (@Obtenebration_ShadowPlay, @Obtenebration_ShroudofNight,
    @Obtenebration_ArmsoftheAbyss, @Obtenebration_BlackMetamorphosis,
    @Obtenebration_TenebrousForm)), (Name: @Discipline_Potence;
    List: ()), (Name: @Discipline_Presence;
    List: (@Presence_Awe, @Presence_DreadGaze, @Presence_Entrancement,
    @Presence_Summon, @Presence_Majesty)), (Name: @Discipline_Protean;
    List: (@Protean_EyesoftheBeast, @Protean_FeralClaws, @Protean_EarthMeld,
    @Protean_ShapeoftheBeast, @Protean_MistForm)), (Name: @Discipline_Chimerstry;
    List: (@Chimerstry_IgnisFatuus, @Chimerstry_FataMorgana,
    @Chimerstry_Apparition, @Chimerstry_Permanency, @Chimerstry_HorridReality)),
    (Name: @Discipline_Dementation;
    List: (@Dementation_Passion, @Dementation_TheHaunting,
    @Dementation_EyesofChaos, @Dementation_VoiceofMadness, @Dementation_TotalInsanity)),
    (Name: @Discipline_Vicissitude;
    List: (@Vicissitude_MalleableVisage, @Vicissitude_Fleshcraft,
    @Vicissitude_BoneCraft, @Vicissitude_HorridForm, @Vicissitude_Bloodform)),
    (Name: @Discipline_Quietus;
    List: (@Quietus_SilenceofDeath, @Quietus_ScorpionsTouch,
    @Quietus_DagonsCall, @Quietus_BaalsCaress, @Quietus_TasteofDeath)),
    (Name: @Discipline_Thaumaturgy;
    List: (@Thaumaturgy_ElementalMastery, @Thaumaturgy_TheMovementoftheMind,
    @Thaumaturgy_TheGreenPath, @Thaumaturgy_TheLureofFlames,
    @Thaumaturgy_ThePathofBlood, @Thaumaturgy_PathofWeatherControl,
    @Thaumaturgy_ThePathofTechnomancy, @Thaumaturgy_ThePathofConjuring,
    @Thaumaturgy_HandsofDestruction, @Thaumaturgy_ThePathofCorruption,
    @Thaumaturgy_PathofNeptunesMight, @Thaumaturgy_PathoftheLevinbolt,
    @Thaumaturgy_SpiritManipulation, @Thaumaturgy_PathofShadowcrafting,
    @Thaumaturgy_PathofTransformation, @Thaumaturgy_PathoftheTraveller,
    @Thaumaturgy_PathoftheInnerSilence, @Thaumaturgy_PathoftheAeolus,
    @Thaumaturgy_PathoftheQuickeningMind, @Thaumaturgy_PathofLuminescence,
    @Thaumaturgy_PathoftheBloodRose, @Thaumaturgy_PathofNaturesTouch,
    @Thaumaturgy_PathofDreams, @Thaumaturgy_PathofVoodoo)),
    (Name: @Discipline_Necromancy;
    List: (@Necromancy_SepulchrePath, @Necromancy_AshPath,
    @Necromancy_VitreousPath, @Necromancy_CenotaphPath, @Necromancy_MortuusPath,
    @Necromancy_BonePath)), (Name: @Discipline_Serpentis;
    List: (@Serpentis_TheEyesoftheSerpent, @Serpentis_TheTongueoftheAsp,
    @Serpentis_SkinoftheAdder, @Serpentis_TheFormoftheCobra,
    @Serpentis_TheHeartofDarkness)),
    (Name: @Discipline_Countermagic; List: ()));
var
  treepointer: TTreeNode;
begin
  with TVTMDisciplines.Create(Application) do
  try
    power := 1;
    for i := 0 to High(DisciplinesList) do
    begin
      TreeView1.Items.Add(nil, string(DisciplinesList[i].Name^));
      treepointer := TreeView1.Items.GetLastNode;
      for j := 0 to High(DisciplinesList[i].List) do
        TreeView1.Items.AddChild(treepointer, string(DisciplinesList[i].List[j]^));
    end;
    TreeView1.FullCollapse;
    TreeView1.AlphaSort;
    if More = True then for i := 0 to 4 do CheckGroup1.Items.Add('');
    ShowModal;
    if ModalResult = mrOk then
      Result := PlayerDist;
  finally
    Free;
  end;
end;
{$R *.lfm}

{ TVTMDisciplines }

function TVTMDisciplines.Dist: BackGrAndDisc;
begin
  with Result do
  begin
    if (TreeView1.Selected.Parent <> nil) and
      ((TreeView1.Selected.Parent.Text = Discipline_Thaumaturgy) or
      (TreeView1.Selected.Parent.Text = Discipline_Necromancy)) then
      Name := Format('%s(%s)', [TreeView1.Selected.Text,
        TreeView1.Selected.Parent.Text])
    else
    if (TreeView1.Selected.Parent = nil) then Name := TreeView1.Selected.Text
    else
      Name := TreeView1.Selected.Parent.Text;
    Rating := power;
  end;
end;

procedure TVTMDisciplines.CheckGroup1ItemClick(Sender: TObject; Index: integer);
begin
  for i := 0 to CheckGroup1.Items.Count - 1 do
    if i > Index then (Sender as TCheckGroup).Checked[i] := False
    else
      (Sender as TCheckGroup).Checked[i] := True;
  power := Index + 1;
end;

procedure TVTMDisciplines.Button1Click(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TVTMDisciplines.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
  Edit1.Text := Node.Text;
  GetMemoText(Memo1, Edit1.Text, 3);
end;

end.
