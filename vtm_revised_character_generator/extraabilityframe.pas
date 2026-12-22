unit ExtraAbilityFrame;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, StdCtrls, PointValue, ExtCtrls;

type

  { TFrame0 }

  TFrame0 = class(TFrame)
    Button1: TButton;
    CheckGroup1: TPointValue;
    ComboBox1: TComboBox;
  private
    FSkillType: String;
    function GetSkillType: String;
    function GetText: String;
    function GetValue: integer;
    procedure SetSkillType(newSkillType: String);
    procedure SetText(newText: String);
    procedure SetValue(Index: Integer);
  public
    property Skillname: string read GetText write SetText;
    property Value: integer read GetValue write SetValue;
    property SkillType: string read GetSkillType write SetSkillType;
    procedure AddHint(newHint: string);
  end;

implementation

{$R *.lfm}

function TFrame0.GetValue: integer;
begin
  Result := CheckGroup1.Value;
end;

function TFrame0.GetText: String;
begin
  Result := ComboBox1.Text;
end;

function TFrame0.GetSkillType: String;
begin
  Result := FSkillType;
end;

procedure TFrame0.SetSkillType(newSkillType: String);
begin
  if FSkillType = newSkillType then Exit;
  FSkillType := newSkillType;
end;

procedure TFrame0.SetText(newText: String);
begin
  if ComboBox1.Text = newText then Exit;
  ComboBox1.Text := newText;
end;

procedure TFrame0.SetValue(Index: Integer);
begin
  CheckGroup1.Value := Index;
end;

procedure TFrame0.AddHint(newHint: String);
begin
  ComboBox1.AddItem(newHint, ComboBox1);
end;

end.
