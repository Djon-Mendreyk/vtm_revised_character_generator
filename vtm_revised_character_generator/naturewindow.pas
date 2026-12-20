unit NatureWindow;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, ExtCtrls, Dialogs, Buttons,
  StdCtrls, ComCtrls, Descriptions, DefaultTranslator, LCLTranslator;

type

  { TVTMNature }

  TVTMNature = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    Memo1: TMemo;
    TreeView1: TTreeView;
    procedure Button1Click(Sender: TObject);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);

  private
    function Nature: string;
  public
    property GetNat: string read Nature;
  end;

function Nat: string;

var
  VTMNature: TVTMNature;
  i, j: integer;

implementation

function Nat: string;
const
  NatureList: array of TTreeList = ((Name: @BackgroundType_Common;
    List: (@Archetype_Architect, @Archetype_Autocrat, @Archetype_Conformist,
    @Archetype_Director, @Archetype_Judge, @Archetype_Masochist,
    @Archetype_Pedagogue, @Archetype_Traditionalist, @Archetype_Trickster,
    @Archetype_Monster, @Archetype_Child, @Archetype_Fanatic,
    @Archetype_Perfectionist, @Archetype_Survivor, @Archetype_BonVivant,
    @Archetype_Bravo, @Archetype_Caregiver, @Archetype_Celebrant,
    @Archetype_Competitor, @Archetype_Conniver, @Archetype_Curmudgeon,
    @Archetype_Deviant, @Archetype_Gallant, @Archetype_Loner,
    @Archetype_Martyr, @Archetype_Penitent, @Archetype_Rebel,
    @Archetype_Rogue, @Archetype_ThrillSeeker, @Archetype_Visionary)),
    (Name: @BackgroundType_Camarilla;
    List: (@Archetype_Dabbler, @Archetype_Soldier, @Archetype_Idealist,
    @Archetype_Scientist)),
    (Name: @BackgroundType_Sabbat;
    List: (@Archetype_Capitalist, @Archetype_Chameleon, @Archetype_CreepShow,
    @Archetype_Enigma, @Archetype_EyeoftheStorm, @Archetype_Guru,
    @Archetype_Sadist, @Archetype_Sociopath)));
var
  treepointer: TTreeNode;
begin
  with TVTMNature.Create(Application) do
    // Создание экземпляра формы.
  try    // Установка начального значения.
    for i := 0 to High(NatureList) do
    begin
      TreeView1.Items.Add(nil, string(NatureList[i].Name^));
      treepointer := TreeView1.Items.GetLastNode;
      for j := 0 to High(NatureList[i].List) do
        TreeView1.Items.AddChild(treepointer, string(NatureList[i].List[j]^));
    end;
    TreeView1.FullCollapse;
    TreeView1.AlphaSort;
    ShowModal;
    // Вывод формы на экран в модальном режиме.
    if ModalResult = mrOk then
      // Если форма закрыта нажатием кнопки, подтверждающей изменения,
      Result := GetNat;
    // возвращаем изменённое значение.
  finally
    Free;
    // Уничтожение экземпляра формы и высвобождение ресурсов.
  end;
end;

{$R *.lfm}

{ TVTMNature }

function TVTMNature.Nature: string;
begin
  Result := label1.Caption;
end;

procedure TVTMNature.Button1Click(Sender: TObject);
begin
  if label1.Caption <> '' then ModalResult := mrOk
  else
    ShowMessage(SelectItem);
end;

procedure TVTMNature.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
  if Node.Parent = nil then
    Label1.Caption := ''
  else
    Label1.Caption := Node.Text;
  GetMemoText(Memo1, Label1.Caption, 4);
end;

end.
