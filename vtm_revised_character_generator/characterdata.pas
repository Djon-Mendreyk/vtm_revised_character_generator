unit CharacterData;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Dialogs;

type

  BackGrAndDisc = record
    Name: String;
    Rating: Byte;
  end;

  Merit = record
    Name, MeritType: String;
    Rating: Byte;
    CanBeActivated: Boolean;
    Effect: record
      MeritDifficultyEffect, MeritDicepoolEffect: SmallInt;
      ExtraHealth, DaredevilRemoveOne: Boolean;
      end;
  end;

  ExtraAbility = record
    Name, AbilityType: String;
    Rating: Byte;
  end;

  TCharacterData = record
    CharacterName, PlayerName, ChronicleName, Clan, Concept, Nature, Demeanor: String;
    Experience, Strenght, Dexterity, Stamina, Charisma, Manipulation,
    Appearance, Perception, Intellegence, Wits, Alertness, Athletics,
    Brawl, Dodge, Empathy, Expression, Intimidation, Leadership, Streetwise,
    Subterfuge, AnimalKen, Crafts, Drive, Etiquette, Firearms, Melee,
    Perfomance, Security, Stealth, Survival, Academics, Computer, Finance,
    Investigation, Law, Linguistics, Medicine, Occult, Politics, Science,
    ConscienceConviction, SelfControlInstincts, Courage, HumanityPath,
    WillpowerMax, Willpower, Bloodpool, Damage,
    AggravatedDamage: Byte;
    ExtraAbilitys: array of ExtraAbility;
    Merits: array of Merit;
    Disciplines, Backgrounds: array of BackGrAndDisc;
  end;

implementation

end.
