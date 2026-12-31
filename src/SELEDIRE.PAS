{ Directory selection. }
{$G+,A+}
unit SeleDire;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermKeys, ClosRes2, ObjeTyp3, ClosRes9, DosUti26,
  ColoSele, WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type
  TItem = record v: Byte; x: array[1..50] of Byte end;
  TItems = array[0..1273] of TItem;
  TItems2 = array[0..1273] of TStr50;
  TItems3 = array[0..64999] of Byte;
  TItem2 = record v: TStr8; x: array[1..42] of Byte end;
  TItems4 = array[0..1273] of TItem2;
  TItem3 = record v: TStr40; x: array[1..10] of Byte end;
  TItems5 = array[0..1273] of TItem3;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  SeleAreaValue: Byte absolute SeleArea;
  SetuArea14Value: Byte absolute SetuArea14;
  ModeArea40Count: Longint absolute ModeArea40;
  SeleArea5Value: Byte absolute SeleArea5;
  AllCharsView: TSet32 absolute AllChars;
  SetuArea8View: TStr20 absolute SetuArea8;
  LogCArea2Text: String absolute LogCArea2;
  ImpoArea16View2: TItems absolute ImpoArea16;
  SeleArea3View: TItems2 absolute SeleArea3;
  SeleArea4View: TItems2 absolute SeleArea4;
  ModeArea26View: TItems3 absolute ModeArea26;
  SeleArea3View2: TItems absolute SeleArea3;
  SeleArea3View3: TItems4 absolute SeleArea3;
  SeleArea4View2: TItems5 absolute SeleArea4;
procedure UpdateSeleDire(Arg: TStr79; Arg2: String);
procedure SeleDireUpdateSelect;
implementation

{$F+}
procedure UpdateSeleDire(Arg: TStr79; Arg2: String);
var
  Temp: TByteArray6;
  Temp2: TByteArray1;
  Total: Longint absolute Temp;
  Value: Byte absolute Arg;
begin
  if Value <> 0 then
  begin
    WriteMemory(CentreCol - 36, 2, CentreCol + 36, 15, InfoArea7, InfoArea8, 3, 0, ScrArea30, ' Compiling script ');
    SetWindow(CentreCol - 34, 3, CentreCol + 34, 11);
    Total := ClosRes2GetClosRes2(SeleArea2+Arg);
    if Total<>0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end;
    ColoSeleUpdateColoSele28;
    if Total=0 then
    begin
      ColoArea5 := ColoArea4;
      SeleArea := StriHelpGetStriHelp6(Arg);
      ObjeTyp3GetObjeTyp34(SeleArea2+Arg, Arg2);
      SeleAreaValue := 0;
      ColoSeleUpdateColoSele29;
      ColoArea5 := 0;
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else
    begin
      DownArea9 := 290;
    end;
  end;
end;

{$F+}
procedure SeleDireUpdateSelect;
var
  Value2: Byte;
  Temp3: TStr80;
  Value3: Byte absolute Temp3;
  Temp4: TStr79 absolute Temp3;
begin
  Value3 := 0;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Script Manager ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(4, 1, 4, 23, CostArea5);
  ColoSeleUpdateColoSele14(4, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(4, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele11(15, 1, 15, 23, CostArea5);
  ColoSeleUpdateColoSele14(15, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(15, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele14(0, 21, Chr(CostArea6)+ClearStriMess(InfoArea, 78)+Chr(CostArea7));
  ColoSeleUpdateColoSele14(4, 21, #197);
  ColoSeleUpdateColoSele14(15, 21, #197);
  CostArea99 := CostArea21;
  for Value2 := 1 to 20 do
  begin
    ColoSeleUpdateColoSele16(2, Value2, ModeArea44, Chr(ImpoArea16View2[Value2].v));
    ColoSeleUpdateColoSele16(6, Value2, CostArea22, SeleArea3View[Value2]);
    ColoSeleUpdateColoSele16(17, Value2, CostArea21, SeleArea4View[Value2]);
  end;
  ColoSeleUpdateColoSele16(2, 22, SetuArea17, 'R');
  ColoSeleUpdateColoSele14(2, 23, 'E');
  ColoSeleUpdateColoSele16(6, 22, CostArea22, 'Run');
  ColoSeleUpdateColoSele14(6, 23, 'Edit');
  ColoSeleUpdateColoSele16(17, 22, CostArea21, 'Select from directory and execute script');
  ColoSeleUpdateColoSele14(17, 23, 'Select from directory and edit script');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(17, 21, #180' E Edit '#195);
  ColoSeleUpdateColoSele10(18, 21, 25, 21, HostArea15);
  ColoSeleUpdateColoSele16(17, 24, CostArea20, Chr(ModeArea6)+' Alt: E=Edit R=Run J=DOS F=Filemanager '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(18, 24, 56, 24, HostArea15);
  repeat
    for Value2 := 1 to 20 do
    begin
      ModeArea26View[Value2] := ImpoArea16View2[Value2].v;
    end;
    ModeArea3 := 0;
    SetuArea14Value := 0;
    ModeArea4 := 1;
    ModeArea40Count := 20643909;
    SetuArea15 := 18940196;
    ModeArea42 := 18022674;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 23, SeleArea6, CostArea23, 5, 14, 0);
    if LastKey = 275 then
    begin
      if (SeleArea6 <= 20) and (SeleArea3View2[SeleArea6].v <> 0) then
      begin
        Temp4 := SeleArea3View[SeleArea6];
        LastKey := 27;
      end
      else
      begin
        SeleArea6 := 22;
        LastKey := 13;                                                { Check the keyboard input. }
      end;
    end
    else if LastKey = 274 then
    begin
      if (SeleArea6 <= 20) and (SeleArea3View2[SeleArea6].v <> 0) then
      begin
        ReportDialogsEditor(SeleArea2+StriHelpGetStriHelp3(SeleArea3View[SeleArea6], 'TSL'));
        LastKey := 0;
      end
      else
      begin
        LastKey := 69;                                                { Check the keyboard input. }
      end;
    end
    else if LastKey = 289 then
    begin
      ChangeClosRes9(1);
      LastKey := 0;
    end
    else if LastKey = 292 then
    begin
      TermKeysUpdateDirectory(SeleArea2, SwapMode);
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else if LastKey = 315 then
    begin
      LastKey := TermKeysGetTermKeys17(SeleArea5Value, 'Search string', 20, AllCharsView);
      if LastKey = 13 then
      begin
        DosUti26UpdateDosUti2611('PRSCRIPT.HLP', SeleArea5);
        SetuArea8View := SeleArea5;
        SetupIntlUpdateSetupIntl9;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
    if (LastKey = 13) or (LastKey = 69) then
    begin
      case SeleArea6 of
        1..20:
          begin
            if LastKey = 13 then
            begin
              Temp4 := SeleArea3View[SeleArea6];
              if Value3 <> 0 then
              begin
                LastKey := 27;                                        { Check the keyboard input. }
              end;
            end
            else if LastKey = 69 then
            begin
              LogCArea2Text := Chr(ImpoArea16View2[SeleArea6].v);
              CostArea := 1;
              LastKey := DosUti26GetDosUti2611(2, SeleArea6, ModeArea44, SetuArea17, 1, LogCArea2Text,
  AllCharsView-[69]);
              if LastKey = 13 then
              begin
                ImpoArea16View2[SeleArea6].v := CostArea8;
                LogCArea2 := 0;
                ModemEdUpdateModemEd3('Scripts', SeleArea2, 'TSL', 1, LogCArea2);
                if LogCArea2 <> 0 then
                begin
                  { Locate the text in the string. }
                  SeleArea3View3[SeleArea6].v := Copy(LogCArea2Text, 1, Pos('.', LogCArea2Text) - 1);
                  LastKey := WritReseGetWritRese2(6, SeleArea6, 8, SeleArea3View3[SeleArea6].v);
                  CostArea := 0;
                  if LastKey = 13 then
                  begin
                    LastKey := DosUti26GetDosUti2611(17, SeleArea6, CostArea21, SetuArea17, 40,
  SeleArea4View2[SeleArea6].v, AllCharsView);
                  end;
                end;
              end;
              CostArea := 0;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          end;
        22:
          begin
            if LastKey <> 69 then
            begin
              LogCArea2 := 0;
              ModemEdUpdateModemEd3('Scripts', SeleArea2, 'TS?', 1, LogCArea2);
              if LogCArea2 <> 0 then
              begin
                Temp4 := LogCArea2Text;
                LastKey := 27;                                        { Check the keyboard input. }
              end;
            end;
          end;
        23:
          begin
            if LastKey <> 69 then
            begin
              LogCArea2 := 0;
              ModemEdUpdateModemEd3('Scripts', SeleArea2, 'TSL', 1, LogCArea2);
              if LogCArea2 <> 0 then
              begin
                ReportDialogsEditor(SeleArea2+StriHelpGetStriHelp3(LogCArea2Text, 'TSL'));
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          end;
      end;
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
  if Value3 <> 0 then
  begin
    UpdateSeleDire(Temp3, '');
  end;
end;

end.
