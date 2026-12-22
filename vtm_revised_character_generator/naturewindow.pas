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
    function Nature: String;
  public
    property GetNat: String read Nature;
  end;

function Nat: string;

var
  VTMNature: TVTMNature;

implementation

function Nat: String;
const
  NatureList: Array of TTreeList = ((Name: @BackgroundType_Common;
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
begin
  with TVTMNature.Create(Application) do
    // Создание экземпляра формы.
  try    // Установка начального значения.
    TreeFill(TreeView1, NatureList);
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

function TVTMNature.Nature: String;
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
