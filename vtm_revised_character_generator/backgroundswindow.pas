unit BackgroundsWindow;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Dialogs, StdCtrls, ExtCtrls,
  ComCtrls, Descriptions, CharacterData, DefaultTranslator, LCLTranslator;

type

  { TBackground }

  TBackground = class(TForm)
    Button1: TButton;
    CheckGroup1: TCheckGroup;
    Label1: TLabel;
    Memo1: TMemo;
    TreeView1: TTreeView;
    procedure Button1Click(Sender: TObject);
    procedure CheckGroup1ItemClick(Sender: TObject; Index: integer);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
  private
    power: integer;
    function Background: BackGrAndDisc;
  public
    property PlayerBackground: BackGrAndDisc read Background;
  end;

function GetBackground(More: boolean = False): BackGrAndDisc;

var
  VTMBiography: TBackground;
  i, j: integer;

implementation

function GetBackground(More: boolean = False): BackGrAndDisc;
const
  BackgroundsList: array of TTreeList =
    ((Name: @BackgroundType_Common;
    List: (@Background_Allies, @Background_Contacts, @Background_Fame,
    @Background_Influence, @Background_Mentor, @Background_Resources,
    @Background_Status, @Background_Generation, @Background_Herd,
    @Background_Retainers)),
    (Name: @BackgroundType_Elder; List: (@Background_ElderGeneration,
    @Background_ElderStatus, @Background_Age, @Background_MilitaryForce)),
    (Name: @BackgroundType_Thinblooded;List:(@Background_Insight)),
    (Name: @BackgroundType_Ghouls; List:(@Background_Domitor)),
    (Name: @BackgroundType_Sabbat; List:(@Background_BlackHandMembership,
    @Background_Rituals, @Background_AlternateIdentity, @Background_SabbatStatus)),
    (Name: @Clan_Nosferatu; List:(@Background_InformationNetwork)));
  var treepointer:TTreeNode;
begin
  with TBackground.Create(Application) do
    // Создание экземпляра формы.
  try    // Установка начального значения.
    power := 1;
    for i := 0 to High(BackgroundsList) do
    begin
      TreeView1.Items.Add(nil, string(BackgroundsList[i].Name^));
      treepointer:=TreeView1.Items.GetLastNode;
      for j := 0 to High(BackgroundsList[i].List) do
        TreeView1.Items.AddChild(treepointer, string(BackgroundsList[i].List[j]^));
    end;
    TreeView1.FullCollapse;
    TreeView1.AlphaSort;
    if More = True then for i := 0 to CheckGroup1.Items.Count - 1 do
        CheckGroup1.Items.Add('');
    ShowModal;
    // Вывод формы на экран в модальном режиме.
    if ModalResult = mrOk then
      // Если форма закрыта нажатием кнопки, подтверждающей изменения,
      Result := PlayerBackground
    // возвращаем изменённое значение.
  finally
    Free;
    // Уничтожение экземпляра формы и высвобождение ресурсов.
  end;
end;
{$R *.lfm}

{ TVTMBiography }

function TBackground.Background: BackGrAndDisc;
begin
  with Result do
  begin
    Name := Label1.Caption;
    Rating := power;
  end;
end;

procedure TBackground.CheckGroup1ItemClick(Sender: TObject; Index: integer);
begin
  for i := 0 to (Sender as TCheckGroup).Items.Count - 1 do
    if i > Index then (Sender as TCheckGroup).Checked[i] := False
    else
      (Sender as TCheckGroup).Checked[i] := True;
  power := Index + 1;
end;

procedure TBackground.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
  if Node.Parent = nil then
    Label1.Caption := ''
  else
    Label1.Caption := Node.Text;
  GetMemoText(Memo1, Label1.Caption, 2);
end;

procedure TBackground.Button1Click(Sender: TObject);
begin
  if Label1.Caption <> '' then ModalResult := mrOk
  else
    ShowMessage(SelectItem);
end;

end.
