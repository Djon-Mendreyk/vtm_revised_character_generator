unit PsyhosesWindow;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Dialogs, StdCtrls, ComCtrls,
  Descriptions, CharacterData, DefaultTranslator, LCLTranslator, Generics.Collections;

type
  TDerangementBlock = record
    DifficultyEffect, DicepoolEffect: integer;
  end;

type
  TDerangementsData = specialize TDictionary<string, TDerangementBlock>;

type
  { TDerangements }

  TDerangements = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    Memo1: TMemo;
    TreeView1: TTreeView;
    procedure Button1Click(Sender: TObject);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
  private
    function Derangement: Merit;
  public
    property DerangementPlayer: Merit read Derangement;
  end;

function GetDerangement: Merit;
procedure MerBlock(Name: string; InpDifficulty: integer = 0; InpDicepool: integer = 0);
procedure DerangementsDictionaryFill;
procedure DerangementsDictionaryFree;

const
  DerangementsList: array of TTreeList = ((Name: @BackgroundType_Common;
    List: (@Derangement_ObsessiveCompulsive, @Derangement_MultiplePersonalities,
    @Derangement_Schizophrenia, @Derangement_Paranoia, @Derangement_Megalomania,
    @Derangement_Bulimia, @Derangement_Hysteria, @Derangement_ManicDepression,
    @Derangement_Fugue, @Derangement_SanguinaryAnimism)), (Name: @BackgroundType_Sabbat;
    List: (@Derangement_Berserk, @Derangement_Bloodweats, @Derangement_Gluttony,
    @Derangement_Overcompensation, @Derangement_Phobia)), (Name: @Clan_Malkavian;
    List: (@Derangement_Desensitization, @Derangement_DisassociativeBloodSpending,
    @Derangement_Masochism, @Derangement_MemoryLapses,
    @Derangement_PowerObjectFixation, @Derangement_Regression,
    @Derangement_SelfAnnihilationImpulse, @Derangement_Synesthesia)),
    (Name: @Clan_Tremere;
    List: (@Derangement_HierarchicalSociologyDisorder,
    @Derangement_SanguinaryCryptophagy, @Derangement_ThaumaturgicalGlossolalia)), (
    Name: @Clan_Tzimisce; List: (@Derangement_Agoraphobia,
    @Derangement_AcuteSanguinaryAversion)), (Name: @BackgroundType_Ghouls;
    List: (@Derangement_Histrionics, @Derangement_PostTraumaticStressDisorder,
    @Derangement_AnimalisticHysteria, @Derangement_SelfdefeatingPersonalityDisorder,
    @Derangement_DependentPersonalityDisorder)), (Name: @Clan_Ravnos;
    List: (@Derangement_DissociativePerceptionsSyndrome)), (Name: @Disciplines;
    List: (@Derangement_Animalism, @Derangement_Auspex, @Derangement_Celerity,
    @Derangement_Dominate, @Derangement_Fortitude, @Derangement_Obfuscate,
    @Derangement_Obtenebration, @Derangement_Potence, @Derangement_Presence,
    @Derangement_Protean, @Derangement_Chimerstry, @Derangement_Vicissitude,
    @Derangement_Quietus, @Derangement_Serpentis)));

var
  Derangements: TDerangements;
  i, j: integer;
  DerangementsData: TDerangementsData;
  SelectedDerangement: TDerangementBlock;

implementation

function GetDerangement: Merit;
begin
  with TDerangements.Create(Application) do
    // Создание экземпляра формы.
  try    // Установка начального значения.
    for i := 0 to High(DerangementsList) do
    begin
      TreeView1.Items.Add(nil, string(DerangementsList[i].Name^));
      for j := 0 to High(DerangementsList[i].List) do
        TreeView1.Items.AddChild(TreeView1.Items.FindNodeWithText(
          string(DerangementsList[i].Name^)), string(DerangementsList[i].List[j]^));
    end;
    TreeView1.FullCollapse;
    TreeView1.AlphaSort;
    ShowModal;
    // Вывод формы на экран в модальном режиме.
    if ModalResult = mrOk then
      // Если форма закрыта нажатием кнопки, подтверждающей изменения,
      Result := DerangementPlayer;
    // возвращаем изменённое значение.
  finally
    Free;
    // Уничтожение экземпляра формы и высвобождение ресурсов.
  end;
end;
{$R *.lfm}

{ TDerangements }

procedure TDerangements.Button1Click(Sender: TObject);
begin
  if Label1.Caption <> '' then ModalResult := mrOk
  else
    ShowMessage(SelectItem);
end;

procedure TDerangements.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
  if Node.Parent = nil then
    Label1.Caption := ''
  else
    Label1.Caption := Node.Text;
  if DerangementsData.ContainsKey(Label1.Caption) = True then
    SelectedDerangement := DerangementsData[Label1.Caption];
  GetMemoText(Memo1, Label1.Caption, 1);
end;

function TDerangements.Derangement: Merit;
begin
  with Result do
  begin
    Effect.MeritDicepoolEffect := SelectedDerangement.DicepoolEffect;
    Effect.MeritDifficultyEffect := SelectedDerangement.DifficultyEffect;
    Effect.DaredevilRemoveOne := False;
    Effect.ExtraHealth := False;
    Rating := 0;
    MeritType := MeritType_Derangement;
    CanBeActivated := boolean(Effect.MeritDifficultyEffect) or
      boolean(Effect.MeritDicepoolEffect);
    Name := Label1.Caption;
  end;
end;

procedure MerBlock(Name: string; InpDifficulty: integer = 0; InpDicepool: integer = 0);
var
  temp: TDerangementBlock;
begin
  with temp do
  begin
    DifficultyEffect := InpDifficulty;
    DicepoolEffect := InpDicepool;
  end;
  DerangementsData.Add(Name, temp);
end;

procedure DerangementsDictionaryFill;
begin
  DerangementsData := TDerangementsData.Create;
  MerBlock(Derangement_ObsessiveCompulsive);
  MerBlock(Derangement_MultiplePersonalities);
  MerBlock(Derangement_Schizophrenia, 0, -3);
  MerBlock(Derangement_Paranoia, 1);
  MerBlock(Derangement_Megalomania, 0, 1);
  MerBlock(Derangement_Bulimia);
  MerBlock(Derangement_Hysteria);
  MerBlock(Derangement_ManicDepression, 1);
  MerBlock(Derangement_Fugue);
  MerBlock(Derangement_SanguinaryAnimism);
  MerBlock(Derangement_Berserk, 2);
  MerBlock(Derangement_Bloodweats);
  MerBlock(Derangement_Gluttony);
  MerBlock(Derangement_Overcompensation);
  MerBlock(Derangement_Phobia);
  MerBlock(Derangement_Desensitization, 2, 1);
  MerBlock(Derangement_DisassociativeBloodSpending);
  MerBlock(Derangement_Masochism);
  MerBlock(Derangement_MemoryLapses);
  MerBlock(Derangement_PowerObjectFixation);
  MerBlock(Derangement_Regression, 2);
  MerBlock(Derangement_SelfAnnihilationImpulse);
  MerBlock(Derangement_Synesthesia, 2);
  MerBlock(Derangement_HierarchicalSociologyDisorder);
  MerBlock(Derangement_SanguinaryCryptophagy);
  MerBlock(Derangement_ThaumaturgicalGlossolalia);
  MerBlock(Derangement_Histrionics, 3);
  MerBlock(Derangement_PostTraumaticStressDisorder);
  MerBlock(Derangement_Agoraphobia);
  MerBlock(Derangement_AcuteSanguinaryAversion, 1);
  MerBlock(Derangement_AnimalisticHysteria, 3);
  MerBlock(Derangement_SelfdefeatingPersonalityDisorder);
  MerBlock(Derangement_DependentPersonalityDisorder);
  MerBlock(Derangement_DissociativePerceptionsSyndrome); 
  MerBlock(Derangement_Animalism);
  MerBlock(Derangement_Auspex,1);
  MerBlock(Derangement_Celerity,1);
  MerBlock(Derangement_Dominate);
  MerBlock(Derangement_Fortitude);
  MerBlock(Derangement_Obfuscate);
  MerBlock(Derangement_Obtenebration);
  MerBlock(Derangement_Potence);
  MerBlock(Derangement_Presence);
  MerBlock(Derangement_Protean);
  MerBlock(Derangement_Chimerstry);
  MerBlock(Derangement_Vicissitude);
  MerBlock(Derangement_Quietus);
  MerBlock(Derangement_Serpentis);
  {
  MerBlock(Derangement_);
  }
end;

procedure DerangementsDictionaryFree;
begin
  DerangementsData.Free;
end;

end.
