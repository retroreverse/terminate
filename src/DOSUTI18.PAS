{ DOS utilities. }
{$G+,A+}
unit DosUti18;
interface
uses TTypes, TermVars, Dos, TermCnst, TermKeys, ColoSele, DosUti28, WritRese, StriMess, StriHelp, OpCrt;
type
  TItem = record v: Byte; x: array[1..40] of Byte end;
  TItems = array[0..1584] of TItem;
  TItems2 = array[0..1584] of TStr40;
  TItems3 = array[0..40] of Byte;
  TItems4 = array[0..1584] of TItems3;
  TItems5 = array[0..293] of TStr220;
  TFields = record x: array[1..78] of Byte; v: Byte end;
  TItems6 = array[0..16249] of Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..78] of Byte; v: String end;
  PFields2 = ^TFields2;
  TItem2 = record v: Byte; x: array[1..220] of Byte end;
  TItems7 = array[0..293] of TItem2;
var
  DownArea18Value: Byte absolute DownArea18;
  DownArea7Text: String absolute DownArea7;
  WritArea39Word: Word absolute WritArea39;
  LogCArea2Text: String absolute LogCArea2;
  WritArea38Index: Integer absolute WritArea38;
  DosUArea44View2: TItems absolute DosUArea44;
  DosUArea44View: TItems2 absolute DosUArea44;
  DosUArea44View3: TItems4 absolute DosUArea44;
  DosUArea42View2: TItems absolute DosUArea42;
  DosUArea42View: TItems2 absolute DosUArea42;
  CostArea46View: TItems5 absolute CostArea46;
  DosUArea43View2: TItems absolute DosUArea43;
  DosUArea43View: TItems2 absolute DosUArea43;
  PbFiArea8View: TItems6 absolute PbFiArea8;
  CostArea48View2: TItems7 absolute CostArea48;
  CostArea48View: TItems5 absolute CostArea48;
procedure UpdateDosUti18;
implementation

{$F+}
procedure UpdateDosUti18;
var
  Value: Byte;
  Temp: TStr2;
  Temp2: TStr1 absolute Temp;
begin
  if DosUti28GetDosUti28(6)<1 then
  begin
    Exit;
  end;
  DosUti28ReadTimeDosUti28(6);
  Value := DosUArea44View2[DownArea18Value].v;
  if (CostArea45<DosUti28GetDosUti28(1)) or (Value = 0) or (SendArea = 65535) then
  begin
    DownArea18Value := 0;
  end
  else
  begin
    { Locate the text in the string. }
    if (DosUArea29 = 0) and (Pos('**EMSI_REQA77E'#13, StriHelpGetStriHelp12(DownArea7Text)) <> 0) then
    begin
      WritReseUpdateDial(#27#27, 0);
      WritReseClearWritRese;
      DosUArea29 := 1;
      TermKeysUpdateTermKeys7('EMSI request sending 2 escapes');
      UpdateDosUti28(75);
      ColoSeleUpdateColoSele28;
    end;
    if CostArea44 * 10>DosUti28GetDosUti282(1) then
    begin
      Exit;
    end;
    { Locate the text in the string. }
    if Pos('!I', StriHelpGetStriHelp12(DosUArea44View[DownArea18Value])) <> 0 then
    begin
      DownArea25 := 0;
    end;
    while DosUArea28 <= Value - 1 do
    begin
      UpdateDosUti28(2);
      if (ClosArea157(WritArea15) <> 0) or (KeyReady <> 0) then
      begin
        Exit;
      end;
      if (DosUArea44View3[DownArea18Value][DosUArea28 + 1] = 33) and (DosUArea28 < Value - 1) then
      begin
        case StriHelpGetStriHelp10(DosUArea44View3[DownArea18Value][DosUArea28 + 2]) of
          33:
            begin
              WritReseUpdateDial('!', 0);
              Inc(DosUArea28, 2);
            end;
          69:
            begin
              if DosUArea29 = 0 then
              begin
                DosUArea29 := 1;
                TermKeysUpdateTermKeys7('Escaping');
                WritReseUpdateDial(#13#13#27'~'#27'~'#27'~', 0);
                WritReseClearWritRese;
                ColoSeleUpdateColoSele28;
                repeat
                  WritReseUpdateDial(#27'~'#27'~', 0);
                until (ClosArea157(WritArea15) <> 0) or (KeyReady <> 0) or (CostArea44 * 10 + 50<DosUti28GetDosUti282(1));
                Inc(DosUArea28, 2);
              end
              else
              begin
                Inc(DosUArea28, 2);
              end;
            end;
          68:
            begin
              SetuArea9 := DosUArea28 + 3;
              WritArea38 := 0;
              while (DosUArea44View3[DownArea18Value][SetuArea9] in [48..57]) and (Value > SetuArea9) and (WritArea38 <
  2) do
              begin
                Inc(SetuArea9);
                Inc(WritArea38);
              end;
              if WritArea38 = 0 then
              begin
                WritArea39Word := 1;
              end
              else
              begin
                { Extract the required part of the string. }
                WritArea39Word := Word(StriMessGetStriMess5(Copy(DosUArea44View[DownArea18Value], DosUArea28 + 3,
  WritArea38)));
              end;
              Inc(DosUArea28, Lo(WritArea38 + 2));
              DosUti28UpdateDosUti28(WritArea39Word * 100);
            end;
          87:
            begin
              LogCArea2Text := StriHelpGetStriHelp12(DownArea7Text);
              ClosArea72 := 0;
              for WritArea38Index := 1 to 20 do
              begin
                { Locate the text in the string. }
                if (DosUArea42View2[WritArea38].v <> 0) and (Pos(DosUArea42View[WritArea38], LogCArea2Text) <>
0) then
                begin
                  ClosArea72 := 1;
                end;
              end;
              if ClosArea72 <> 0 then
              begin
                Inc(DosUArea28, 2);
                WritReseClearWritRese;
              end
              else
              begin
                Exit;
              end;
            end;
          78:
            begin
              Temp2 := TermKeysGetTermKeys3;
              UpdateDosUti28(10);
              WritReseUpdateDial(CostArea46View[DosUArea45]+Temp+#13, 1);
              Inc(DosUArea28, 2);
            end;
          70:
            begin
              WritArea38 := Pos(' ', CostArea46View[DosUArea45]);     { Locate the text in the string. }
              UpdateDosUti28(10);
              WritReseUpdateDial(Copy(CostArea46View[DosUArea45], 1, WritArea38 - 1)+#13, 1);
              Inc(DosUArea28, 2);
            end;
          76:
            begin
              WritArea38 := Pos(' ', CostArea46View[DosUArea45]);
              UpdateDosUti28(10);
              WritReseUpdateDial(Copy(CostArea46View[DosUArea45], WritArea38 + 1, 255)+#13, 1);
              Inc(DosUArea28, 2);
            end;
          80:
            begin
              ClosArea72 := 0;
              LogCArea2Text := StriHelpGetStriHelp12(DownArea7Text);
              for WritArea38Index := 1 to 20 do
              begin
                { Locate the text in the string. }
                if (DosUArea43View2[WritArea38].v <> 0) and (Pos(DosUArea43View[WritArea38], LogCArea2Text) <>
0) then
                begin
                  ClosArea72 := 1;
                end;
              end;
              if ClosArea72 <> 0 then
              begin
                WritReseClearWritRese;
                UpdateDosUti28(10);
                if PFields(PbFiArea8View[SendArea])^.v <> 0 then
                begin
                  WritReseUpdateDial(PFields2(PbFiArea8View[SendArea])^.v+#13, 1);
                end
                else if CostArea48View2[DosUArea45].v <> 0 then
                begin
                  WritReseUpdateDial(CostArea48View[DosUArea45]+#13, 1);
                end
                else
                begin
                  TermKeysUpdateTermKeys8('No default password defined', 1);
                end;
                Inc(DosUArea28, 2);
              end
              else
              begin
                Exit;
              end;
            end;
          73:
            begin
              Inc(DosUArea28, 2);
            end;
          48..57:
            begin
              SetuArea9 := DosUArea28 + 2;
              WritArea38 := 1;
              while (DosUArea44View3[DownArea18Value][SetuArea9 + 1] in [48..57]) and (Value > SetuArea9) and (WritArea38
  < 3)
do
              begin
                Inc(SetuArea9);
                Inc(WritArea38);
              end;
              { Extract the required part of the string. }
              WritArea39Word := Word(StriMessGetStriMess5(Copy(DosUArea44View[DownArea18Value], DosUArea28 + 2,
  WritArea38)));
              Inc(DosUArea28, Lo(WritArea38 + 1));
              if WritArea39Word < 256 then
              begin
                WritReseUpdateDial(Chr(WritArea39), 1);
              end;
            end;
        end;
      end
      else
      begin
        WritReseUpdateDial(Chr(DosUArea44View3[DownArea18Value][DosUArea28 + 1]), 1);
        Inc(DosUArea28);
      end;
    end;
    if DosUArea28 >= Value then
    begin
      DownArea18Value := 0;
    end;
  end;
end;

end.
