{ File and resource handling. }
{$G+,A+}
unit ClosRes8;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, TermKeys, ReadRese, ClosRes9, DosUti26,
  ColoSele, DosUti28, WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type
  PByte = ^Byte;
  TItem = record v: TStr80; x: array[1..1] of Byte end;
  TItems = array[1..792] of TItem;
  TFields = record x: array[1..1] of Byte; v: TItems end;
  PFields = ^TFields;
  TItems2 = array[1..792] of TStr81;
  TFields2 = record x: array[1..1] of Byte; v: TItems2 end;
  PFields2 = ^TFields2;
  TItems3 = array[1..792] of TByteArray82;
  PFields3 = ^TItems3;
  TItem2 = record v: Byte; x: array[1..81] of Byte end;
  TItems4 = array[1..792] of TItem2;
  TFields3 = record x: array[1..1] of Byte; v: TItems4 end;
  PFields4 = ^TFields3;
  TItems5 = array[0..81] of Byte;
  TItems6 = array[1..792] of TItems5;
  TFields4 = record x: array[1..1] of Byte; v: TItems6 end;
  PFields5 = ^TFields4;
  TItem3 = record v: TStr8; x: array[1..2] of Byte end;
  TItems7 = array[1..5909] of TItem3;
  PFields6 = ^TItems7;
  TItem4 = record v: Word; x: array[1..9] of Byte end;
  TItems8 = array[1..5908] of TItem4;
  TFields5 = record x: array[1..9] of Byte; v: TItems8 end;
  PFields7 = ^TFields5;
  TItems9 = array[1..5909] of TStr10;
  PFields8 = ^TItems9;
  TFields6 = record x: array[1..30] of Byte; v: String end;
  TItems10 = array[0..487] of TStr132;
var
  ClosArea40Value: Byte absolute ClosArea40;
  SetuArea110Value: Byte absolute SetuArea110;
  ClosArea42Flag: Boolean absolute ClosArea42;
  LogCArea20View: TFile absolute LogCArea20;
  ClosArea42Value: Byte absolute ClosArea42;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ClosArea122Value: Byte absolute ClosArea122;
  AllCharsView: TSet32 absolute AllChars;
  DosStatus: Word absolute DosError;                              { DOS result code }
  LogCArea2Text: String absolute LogCArea2;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  WritArea38Value: Byte absolute WritArea38;
  DownArea21Word: Word absolute DownArea21;
  SetuArea9Index: Integer absolute SetuArea9;
  DialArea9View2: TItems10 absolute DialArea9;
procedure ClosRes8UpdateClosRes810;
implementation

{$F+}
procedure ClosRes8UpdateClosRes810;
var
  Num: Word;
  Addr: Pointer;
  Temp: Shortint;
  Temp2: TByteArray3;
  Num2: Word;
  Num3: Word;
  Value: Byte;
  Dispatch8: TStr20;
  Value2: Byte;
  Value3: Byte absolute Temp;
  vEb: Byte absolute Num3;
  vAb: Byte absolute Temp2;
  vAw: Word absolute Temp2;
  Value4: Byte absolute Dispatch8;
  vCi: Integer absolute Num2;
  vEi: Integer absolute Num3;
  vCl: Longint absolute Num2;
  vEl: Longint absolute Num3;
  vAi: Integer absolute Temp2;
  {$F+}
  procedure ClosRes8ReadReset(InnerArg: Byte);
  var
    TextBuf: String;
  begin
    Num := 0;
    FillChar(PByte(Addr)^, 41000, 0);                                 { Initialise the work area. }
    vAw := 1;
    Num2 := 1;
    Num3 := 1;
    if ClosArea40Value = 0 then
    begin
      ClosArea40 := 'SMART';
    end;
    Assign(LogCArea20, StriMessGetStriMess38(PbFiArea19)+ClosArea40+'.NOT');
    SetTextBuf(LogCArea20, SetuArea110Value, 4096);
    Reset(LogCArea20);                                                { Open an existing file. }
    if IOResult = 0 then
    begin
      while (Byte(Eof(LogCArea20)) = 0) and (Num < 500) do
      begin
        if Num = 0 then
        begin
          ReadLn(LogCArea20, TextBuf);
          if (StriMessGetStriMess29(TextBuf, 1)='SMARTPAD:') or (StriMessGetStriMess29(TextBuf, 1)='SMARTNOTE:') then
          begin
            vAw := Word(StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 2)));
            Num2 := Word(StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 3)));
            Num3 := Word(StriMessGetStriMess5(StriMessGetStriMess29(TextBuf, 4)));
            ClosArea42Flag := StriMessGetStriMess29(TextBuf, 5)='I';
            ReadLn(LogCArea20, TextBuf);                              { Read through the end of the line. }
          end;
        end
        else
        begin
          ReadLn(LogCArea20, TextBuf);
        end;
        Inc(Num);
        PFields(Addr)^.v[Num].v := StriMessClearStriMess(Copy(TextBuf, 1, 80), 80);
      end;
      Close(LogCArea20);                                              { Release the file handle. }
      KeysArea22 := IOResult;
    end;
    if InnerArg <> 0 then
    begin
      ColoSeleUpdateColoSele16(3, 0, HostArea15, StriMessClearStriMess(ClosArea40+'.NOT', 12));
    end;
    Num := 500;
  end;

  {$F+}
  procedure SetLine;
  var
    Temp3: TStr79;
  begin
    Temp3 := StriMessGetStriMess38(PbFiArea19+ClosArea40);
    if SetuArea53 <> 0 then
    begin
      if SetuArea54 <> 0 then
      begin
        Assign(LogCArea20, Temp3+'.2NT');                             { Associate the file with its DOS name. }
        Erase(LogCArea20View);
        KeysArea22 := IOResult;
        Assign(LogCArea20, Temp3+'.NBK');
        Rename(LogCArea20View, Temp3+'.2NT');
      end;
      Assign(LogCArea20, Temp3+'.NBK');
      Erase(LogCArea20View);
      KeysArea22 := IOResult;
      Assign(LogCArea20, Temp3+'.NOT');
      { Change the DOS filename. }
      Rename(LogCArea20View, StriMessGetStriMess38(PbFiArea19+ClosArea40)+'.NBK');
      KeysArea22 := IOResult;
    end;
    Assign(LogCArea20, Temp3+'.NOT');
    {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
    {$I-}Rewrite(LogCArea20);
    if IOResult = 0 then
    begin
      SetuArea9 := Num;
      while (SetuArea9 > 1) and (Length(StriMessGetStriMess17(PFields2(Addr)^.v[SetuArea9])) = 0) do
      begin
        Dec(SetuArea9);
      end;
      if ClosArea42Value <> 0 then
      begin
        Value := 73;
      end
      else
      begin
        Value := 79;
      end;
      {$I+}WriteLn(LogCArea20, 'SMARTNOTE: '+StriMessGetStriMess2(vAi)+' '+StriMessGetStriMess2(vCi)+' '+
  StriMessGetStriMess2(vEi)+' '+Chr(Value)+
'       <'#205#196#196' Do not change this line');
      for WritArea38 := 1 to SetuArea9 do
      begin
        { Finish the output line. }
        WriteLn(LogCArea20, StriMessGetStriMess17(PFields2(Addr)^.v[WritArea38]));
      end;
      Close(LogCArea20);
    end;
  end;

  {$F+}
  procedure UpdateClosRes8(InnerArg2: Word; InnerArg: Word);
  var
    Value5: Byte absolute InnerArg2;
  begin
    ColoSeleUpdateColoSele16(1, Value5, CostArea21, StriMessClearStriMess(PFields2(Addr)^.v[InnerArg], 80));
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes8;
  begin
    ColoSeleUpdateColoSele10(1, vAb, 80, vAb, CostArea22);
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes82;
  begin
    UpdateClosRes8(vAw, Num2);
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes83;
  begin
    if vAi > 1 then
    begin
      ClosRes8UpdateClosRes82;
      Dec(vAw);
      Dec(Num2);
      ClosRes8UpdateClosRes8;
    end
    else if vCi > 1 then
    begin
      ClosRes8UpdateClosRes82;
      ColoSeleUpdateColoSele33(2, 1, 1, 80, Value3, 1, CostArea21);
      Dec(Num2);
      UpdateClosRes8(vAw, Num2);
      ClosRes8UpdateClosRes8;
    end;
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes84(InnerArg: Byte);
  begin
    if Longint(vCi)<Num then
    begin
      if Temp > vAi then
      begin
        if InnerArg <> 0 then
        begin
          ClosRes8UpdateClosRes82;
        end;
        Inc(vAw);
        Inc(Num2);
        ClosRes8UpdateClosRes8;
      end
      else
      begin
        if InnerArg <> 0 then
        begin
          ClosRes8UpdateClosRes82;
        end;
        ColoSeleUpdateColoSele33(1, 1, 1, 80, Value3, 1, CostArea21);
        Inc(Num2);
        UpdateClosRes8(vAw, Num2);
        ClosRes8UpdateClosRes8;
      end;
    end;
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes85;
  var
    Num4: Integer;
    Num5: Word absolute Num4;
    Value6: Byte absolute Num4;
  begin
    if Longint(vCi)>Num then
    begin
      Num2 := Num;
    end;
    if vCi < 1 then
    begin
      Num2 := 1;
    end;
    if vAi > vCi then
    begin
      vAw := Num2;
    end
    else if Temp < vAi then
    begin
      vAw := Temp;
    end;
    if vAi < 1 then
    begin
      vAw := 1;
    end;
    if Num = 0 then
    begin
      ColoSeleUpdateColoSele12(1, 1, 80, Value3, CostArea21, 32);
    end
    else
    begin
      for Num4 := 1 to Temp do
      begin
        if Longint(vCi - vAi + Num4)<=Num then
        begin
          UpdateClosRes8(Num5, Num2 - vAw + Num5);
        end
        else
        begin
          ColoSeleUpdateColoSele12(1, Value6, 80, Value6, CostArea21, 32);
        end;
      end;
    end;
    ClosRes8UpdateClosRes8;
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes86;
  var
    Num4: Word;
    Idx: Integer absolute Num4;
  begin
    Num4 := Num;
    while (Idx > 1) and (Length(StriMessGetStriMess17(PFields2(Addr)^.v[Num4])) = 0) do
    begin
      Dec(Num4);
    end;
    if vCi < Idx then
    begin
      if Temp < Idx then
      begin
        vAw := Temp;
      end
      else
      begin
        vAw := Num4;
      end;
      Num2 := Num4;
      ClosRes8UpdateClosRes85;
    end;
  end;

  {$F+}
  procedure UpdateInsert;
  var
    Temp4: TByteArray1;
  begin
    CostArea99 := HostArea15;
    if ClosArea42Value <> 0 then
    begin
      ColoSeleUpdateColoSele14(34, 0, 'INSERT');
    end
    else
    begin
      ColoSeleUpdateColoSele14(34, 0, '      ');
    end;
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes87;
  begin
    for WritArea38 := Num2 to Num - 1 do
    begin
      PFields3(Addr)^[WritArea38] := PFields3(Addr)^[WritArea38 + 1];
    end;
    PFields(Addr)^.v[Num].v := ClearStriMess(32, 80);
    ClosRes8UpdateClosRes85;
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes88;
  begin
    WritArea38 := PFields4(Addr)^.v[Num2].v;
    while (WritArea38 > 1) and (PFields5(Addr)^.v[Num2][WritArea38] = 32) do
    begin
      Dec(WritArea38);
    end;
    if WritArea38 = 1 then
    begin
      Num3 := 1;
    end
    else
    begin
      Num3 := WritArea38 + 1;
    end;
    if vEi > 80 then
    begin
      Num3 := 80;
    end;
  end;

  {$F+}
  procedure ClosRes8UpdateClosRes89;
  var
    Num4: Word;
    Idx: Integer absolute Num4;
  begin
    Num4 := Num;
    while (Idx > 1) and (Length(StriMessGetStriMess17(PFields2(Addr)^.v[Num4])) = 0) do
    begin
      Dec(Num4);
    end;
    if Idx < vCi then
    begin
      Num4 := Num2;
    end;
    ColoSeleUpdateColoSele16(25, 0, HostArea15, StriMessClearStriMess(StriMessGetStriMess2(Idx), 3));
    ColoSeleUpdateColoSele16(21, 0, HostArea15, StriMessGetStriMess(vCi, 3));
  end;

  {$F+}
  procedure ClosRes8ClearSearch;
  var
    Temp5: TByteArray44;
    Value7: Byte;
    Value8: Byte;
    Addr2: Pointer;
    Temp6: TByteArray43 absolute Temp5;
    Temp7: TFields6 absolute Temp5;
  begin
    if MemAvail<4349 then                                             { Check available heap space. }
    begin
      Exit;
    end;
    CostArea := 1;
    LastKey := TermKeysGetTermKeys17(ClosArea122Value, 'Turbo Search', 30, AllCharsView);
    CostArea := 0;
    if (ClosArea122Value = 0) or (LastKey = 27) then
    begin
      LastKey := 0;
    end
    else
    begin
      SetLine;
      GetMem(Addr2, 253);                                             { Allocate the work area. }
      FillChar(PByte(Addr2)^, 253, 0);
      WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 1, 0, HostArea15, ' Searching for '''+
  ClosArea122+''' ');
      CostArea99 := CostArea20;
      ColoSeleUpdateColoSele11(11, 1, 11, 23, CostArea5);
      ColoSeleUpdateColoSele14(11, 0, #194);
      ColoSeleUpdateColoSele14(11, 24, #193);
      Value7 := 0;
      Value8 := 0;
      LastKey := 0;
      { Start the directory search. }
      FindFirst(StriMessGetStriMess38(PbFiArea19)+'*.NOT', 32, SearchRec(Temp6));
      while (DosStatus = 0) and (KeyReady = 0) and (Value8 = 0) do
      begin
        ClosArea40 := StriHelpGetStriHelp6(Temp7.v);
        ClosRes8ReadReset(0);
        for WritArea38 := 1 to Num do
        begin
          SetuArea9 := Pos(ClosArea122, StriHelpGetStriHelp12(PFields2(Addr)^.v[WritArea38]));
          if SetuArea9 <> 0 then
          begin
            Inc(Value7);
            PFields6(Addr2)^[Value7].v := ClosArea40;
            PFields7(Addr2)^.v[Value7].v := WritArea38;
            ColoSeleUpdateColoSele16(2, Value7, CostArea21, StriMessClearStriMess(ClosArea40, 8));
            LogCArea2Text := PFields2(Addr)^.v[WritArea38];
            if SetuArea9 > 65 then
            begin
              { Extract the required part of the string. }
              LogCArea2Text := Copy(PFields2(Addr)^.v[WritArea38], 14, 65);
              Dec(SetuArea9, 13);
            end
            else
            begin
              LogCArea2Text := Copy(PFields2(Addr)^.v[WritArea38], 1, 65);
            end;
            ColoSeleUpdateColoSele16(13, Value7, CostArea22, LogCArea2Text);
            ColoSeleUpdateColoSele10(SetuArea9 + 12, Value7, SetuArea9 + 11 + ClosArea122Value, Value7, ModeArea44);
            if Value7 = 23 then
            begin
              Value8 := 1;
              WritArea38 := Num;
            end;
          end;
        end;
        FindNext(SearchRec(Temp6));                                   { Continue the directory search. }
      end;
      ClosArea71 := 1;
      if Value7 = 0 then
      begin
        TermKeysUpdateTermKeys8('No matches', 1);
      end
      else if Value7 = 1 then
      begin
        LastKey := 13;
      end
      else
      begin
        DosUti26UpdateDosUti2611('TERMINAT.HLP', '^bAlt-Z^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, Value7, ClosArea71, CostArea23, 2, 9, 2);
        if SetuArea7 = 139 then
        begin
          DialogsUpdateMenu;
          LastKey := 27;
        end;
      end;
      ColoSeleUpdateColoSele28;
      if LastKey = 13 then
      begin
        ClosArea40 := PFields8(Addr2)^[ClosArea71];
        ClosRes8ReadReset(1);
        Num2 := PFields7(Addr2)^.v[ClosArea71].v;
        vAw := 10;
      end;
      FreeMem(Addr2, 253);                                            { Return the work area to the heap. }
      ClosRes8UpdateClosRes85;
      LastKey := 0;
    end;
  end;

  {$F+}
  procedure WriteCursor(InnerArg: String);
  begin
    WritReseUpdateDial(StriMessGetStriMess14(InnerArg, [126], '~~'), 0);
  end;

begin
  if MaxAvail<49192 then                                              { Check the largest free heap block. }
  begin
    TermKeysUpdateTermKeys8('Need more memory for SmartNote', 1);
  end
  else
  begin
    Value2 := WritArea59;
    WritArea59 := 0;
    ClosArea41 := 1;
    WriteMemory(ScreenCols - 79, 1, ScreenCols, 25, CostArea20, CostArea21, 6, 0, HostArea15, ' SmartNote ');
    Value3 := 23;
    ColoSeleUpdateColoSele16(1, 0, CostArea20, Chr(CostArea7)+ClearStriMess(32, 14)+Chr(CostArea6));
    ColoSeleUpdateColoSele10(2, 0, 15, 0, HostArea15);
    ColoSeleUpdateColoSele16(19, 0, CostArea20, Chr(CostArea7)+'    /    '+Chr(CostArea6));
    ColoSeleUpdateColoSele10(20, 0, 28, 0, HostArea15);
    ColoSeleUpdateColoSele16(32, 0, CostArea20, Chr(CostArea7)+'        '+Chr(CostArea6));
    ColoSeleUpdateColoSele10(33, 0, 40, 0, HostArea15);
    ColoSeleUpdateColoSele16(1, 24, CostArea20, Chr(CostArea7)+StriMessClearStriMess((
  ' F1'#250'Help  Alt- S'#250'Send  G'#250'Grabbed  I'#250'I'+
'mport  L'#250'Load  E'#250'Edit  C'#250'Clear  F'#250'Find'), 76)+Chr(CostArea6));
    ColoSeleUpdateColoSele10(2, 24, 77, 24, HostArea15);
    ColoSeleUpdateColoSele23;
    GetMem(Addr, 41000);                                              { Allocate the work area. }
    ClosRes8ReadReset(1);
    UpdateInsert;
    ClosRes8UpdateClosRes85;
    repeat
      DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hAlt-A^n');
      ClosRes8UpdateClosRes89;
      MoveCursor(vEb, vAb);
      ClosArea62 := 0;
      LastKey := GetDosUti27;
      ClosArea62 := 1;
      if LastKey <> 27 then                                           { Check the keyboard input. }
      begin
        case LastKey of
          315:
            begin
              SetupIntlUpdateSetupIntl9;
            end;
          293:
            begin
              DosUArea11 := Num3 + 1;
              DosUArea12 := vAw + 1;
              DosUti26UpdateDosUti268;
            end;
          289:
            begin
              if SetuArea7 = 139 then
              begin
                DialogsUpdateMenu;
              end
              else
              begin
                WritArea38 := 1;
                ImpoArea := WritArea11;
                WritArea11 := 0;
                Value4 := 0;
                LastKey := 0;                                         { Check the keyboard input. }
                repeat
                  WriteMemory(CentreCol - 12, 10, CentreCol + 12, 12, InfoArea7, InfoArea7, 3, 1, ScrArea30,
  ' Speed search ');
                  ColoSeleUpdateColoSele16(3, 2, InfoArea7, ' Ctrl-Enter = Next ');
                  ColoSeleUpdateColoSele21;
                  CostArea99 := InfoArea8;
                  ColoSeleUpdateColoSele13(2, 1, 32, 20);
                  MoveCursor(2, 1);
                  Write(Dispatch8);
                  LastKey := GetDosUti27;
                  if LastKey = 10 then                                { Check the keyboard input. }
                  begin
                    Inc(WritArea38);
                  end
                  else if LastKey > 255 then
                  begin
                  end
                  else if (LastKey = 8) and (Value4 <> 0) then
                  begin
                    Delete(Dispatch8, Value4, 1);
                    WritArea38 := 1;
                  end
                  else if (Value4 < 21) and (LastKey > 31) then
                  begin
                    Dispatch8 := Dispatch8+Chr(DosUArea15);
                    WritArea38 := 1;
                  end;
                  Dispatch8 := StriHelpGetStriHelp12(Dispatch8);
                  ColoSeleUpdateColoSele28;
                  ColoSeleUpdateColoSele22;
                  if Value4 <> 0 then
                  begin
                    ClosArea72 := 0;
                    while (WritArea38 <= Num) and (ClosArea72 = 0) do
                    begin
                      { Locate the text in the string. }
                      if Pos(Dispatch8, StriHelpGetStriHelp12(PFields2(Addr)^.v[WritArea38])) <> 0 then
                      begin
                        ClosArea72 := 1;
                      end
                      else
                      begin
                        Inc(WritArea38);
                      end;
                    end;
                    if ClosArea72 <> 0 then
                    begin
                      Num2 := WritArea38;
                      if Longint(Num)<=Temp then
                      begin
                        vAw := Num2;
                      end
                      else if Temp<=Longint(Num) - vCi then
                      begin
                        vAw := 1;
                      end
                      else
                      begin
                        vAw := Word(Temp - (Longint(Num) - vCi));
                      end;
                      ClosRes8UpdateClosRes85;
                    end;
                  end;
                { Check the keyboard input. }
                until (LastKey = 13) or (LastKey = 27) or (LastKey = 328) or (LastKey = 336) or (Value4 = 0);
                if LastKey <> 13 then
                begin
                  LastKey := 0;
                end;
                WritArea11 := ImpoArea;
                ColoSeleUpdateColoSele23;
              end;
            end;
          287:
            begin
              WriteCursor(StriMessGetStriMess17(PFields2(Addr)^.v[Num2]));
              ColoSeleUpdateColoSele10(1, vAb, 80, vAb, ModeArea44);
              ClosRes8UpdateClosRes84(0);
            end;
          288:
            begin
              Randomize;
              SetuArea9 := Length(StriMessGetStriMess17(PFields2(Addr)^.v[Num2]));
              for WritArea38 := 1 to SetuArea9 do
              begin
                WriteCursor(Chr(PFields5(Addr)^.v[Num2][WritArea38]));
                UpdateDosUti28(Random(10) + 2);
                ColoSeleUpdateColoSele9(WritArea38Value, vAb, ModeArea44);
              end;
              ColoSeleUpdateColoSele10(1, vAb, 80, vAb, ModeArea44);
              ClosRes8UpdateClosRes84(0);
            end;
          275:
            begin
              WriteCursor(StriMessGetStriMess17(Copy(PFields2(Addr)^.v[Num2], Num3, 80)));
              ColoSeleUpdateColoSele10(vEb, vAb, 80, vAb, ModeArea44);
            end;
          276:
            begin
              WriteCursor(StriMessGetStriMess17(Copy(PFields2(Addr)^.v[Num2], 1, Num3)));
              ColoSeleUpdateColoSele10(1, vAb, vEb, vAb, ModeArea44);
            end;
          273:
            begin
              if PFields5(Addr)^.v[Num2][Num3] <> 32 then
              begin
                WritArea38 := Num3;
                while (WritArea38 >= 1) and (PFields5(Addr)^.v[Num2][WritArea38] <> 32) do
                begin
                  Dec(WritArea38);
                end;
                Inc(WritArea38);
                DownArea21Word := WritArea38;
                SetuArea9 := 1;
                while (DownArea21Word <= 80) and (PFields5(Addr)^.v[Num2][DownArea21Word] <> 32) do
                begin
                  Inc(DownArea21Word);
                  Inc(SetuArea9);
                end;
                Dec(SetuArea9);
                WriteCursor(Copy(PFields2(Addr)^.v[Num2], WritArea38, SetuArea9));
                ColoSeleUpdateColoSele10(WritArea38Value, vAb, WritArea38 + SetuArea9 - 1, vAb, ModeArea44);
              end;
            end;
          368:
            begin
              SetHistory;
            end;
          10:
            begin
              if DosUti26GetDosUti263 <> 0 then
              begin
                WriteCursor(StriMessGetStriMess17(PFields2(Addr)^.v[Num2])+#13);
                ColoSeleUpdateColoSele10(1, vAb, 80, vAb, ModeArea44);
                ClosRes8UpdateClosRes84(0);
              end;
            end;
          376:
            begin
              PFields(Addr)^.v[Num2].v := StriHelpGetStriHelp12(PFields2(Addr)^.v[Num2]);
              UpdateClosRes8(vAw, Num2);
              ClosRes8UpdateClosRes8;
            end;
          377:
            begin
              PFields(Addr)^.v[Num2].v := StriHelpGetStriHelp11(PFields2(Addr)^.v[Num2]);
              UpdateClosRes8(vAw, Num2);
              ClosRes8UpdateClosRes8;
            end;
          294:
            begin
              LogCArea2 := 0;
              CostArea2 := 0;
              ModemEdUpdateModemEd3('Note Files', PbFiArea19, 'NOT', 0, LogCArea2);
              CostArea2 := 1;
              if (LogCArea2 <> 0) and (LogCArea2Text<>ClosArea40) then
              begin
                SetLine;
                ClosArea40 := LogCArea2Text;
                ClosRes8ReadReset(1);
                ClosRes8UpdateClosRes85;
              end;
            end;
          274:
            begin
              SetLine;
              ReportDialogsEditor(PbFiArea19+ClosArea40+'.NOT'+GetLine(Num2 + 1));
              ClosRes8ReadReset(1);
              ClosRes8UpdateClosRes85;
            end;
          13:
            begin
              if ClosArea42Value <> 0 then
              begin
                for WritArea38 := Num downto Num2 + 1 do
                begin
                  PFields3(Addr)^[WritArea38] := PFields3(Addr)^[WritArea38 - 1];
                end;
                { Extract the required part of the string. }
                PFields(Addr)^.v[Num2 + 1].v := StriMessClearStriMess(Copy(PFields2(Addr)^.v[WritArea38], Num3,
80), 80);
                Delete(PFields2(Addr)^.v[Num2], Num3, 80);
                PFields(Addr)^.v[Num2].v := StriMessClearStriMess(PFields2(Addr)^.v[Num2], 80);
                Num3 := 1;
                ClosRes8UpdateClosRes85;
                ClosRes8UpdateClosRes84(1);
              end
              else
              begin
                Num3 := 1;
                ClosRes8UpdateClosRes84(1);
              end;
            end;
          8:
            begin
              if (Num3 <> 1) or (Num2 <> 1) then
              begin
                if Num3 = 1 then
                begin
                  if Length(StriMessGetStriMess17(PFields2(Addr)^.v[Num2])) = 0 then
                  begin
                    ClosRes8UpdateClosRes87;
                  end;
                  ClosRes8UpdateClosRes83;
                  ClosRes8UpdateClosRes88;
                end
                else
                begin
                  ColoSeleUpdateColoSele33(3, Num3 - 1, vAb, 80, vAb, 1, CostArea22);
                  Delete(PFields2(Addr)^.v[Num2], Num3 - 1, 1);       { Remove characters from the string. }
                  PFields(Addr)^.v[Num2].v := StriMessClearStriMess(PFields2(Addr)^.v[Num2], 80);
                  Dec(Num3);
                end;
              end;
            end;
          286, 16..255:
            begin
              if (DosUti26GetDosUti263 <> 0) and (LastKey = 25) then
              begin
                ClosRes8UpdateClosRes87;
              end
              else if (DosUti26GetDosUti263 <> 0) and (LastKey = 20) then
              begin
                WritArea38 := Num3;
                { Extract the required part of the string. }
                if Length(StriMessGetStriMess17(Copy(PFields2(Addr)^.v[Num2], Num3, 80))) <> 0 then
                begin
                  if PFields5(Addr)^.v[Num2][WritArea38] = 32 then
                  begin
                    while PFields5(Addr)^.v[Num2][WritArea38] = 32 do
                    begin
                      Delete(PFields2(Addr)^.v[Num2], WritArea38, 1);
                    end;
                  end
                  else
                  begin
                    while PFields5(Addr)^.v[Num2][WritArea38] <> 32 do
                    begin
                      { Remove characters from the string. }
                      Delete(PFields2(Addr)^.v[Num2], WritArea38, 1);
                    end;
                  end;
                  PFields(Addr)^.v[Num2].v := StriMessClearStriMess(PFields2(Addr)^.v[Num2], 80);
                  UpdateClosRes8(vAw, Num2);
                  ClosRes8UpdateClosRes8;
                end;
              end
              else
              begin
                if LastKey = 286 then                                 { Check the keyboard input. }
                begin
                  Value := PFields5(Addr)^.v[Num2][Num3];
                  if GetAscii(CentreCol - 20, 2, CostArea23, CostArea20, CostArea22, HostArea15, Value, 0) = 27 then
                  begin
                    LastKey := 4095;
                  end
                  else
                  begin
                    LastKey := Value;
                  end;
                end;
                if LastKey <> 4095 then                               { Check the keyboard input. }
                begin
                  if ClosArea42Value <> 0 then
                  begin
                    Delete(PFields2(Addr)^.v[Num2], 80, 1);
                    Insert(Chr(DosUArea15), PFields(Addr)^.v[Num2].v, Num3);
                    ColoSeleUpdateColoSele33(4, vEb, vAb, 80, vAb, 1, CostArea22);
                    ColoSeleUpdateColoSele16(vEb, vAb, CostArea22, Chr(DosUArea15));
                    Inc(Num3);
                    if vEi > 80 then
                    begin
                      ClosRes8UpdateClosRes84(1);
                      Num3 := 1;
                    end;
                  end
                  else
                  begin
                    PFields5(Addr)^.v[Num2][Num3] := DosUArea15;
                    ColoSeleUpdateColoSele16(vEb, vAb, CostArea22, Chr(DosUArea15));
                    Inc(Num3);
                    if vEi > 80 then
                    begin
                      ClosRes8UpdateClosRes84(1);
                      Num3 := 1;
                    end;
                  end;
                end;
              end;
            end;
          339:
            begin
              if Length(StriMessGetStriMess17(PFields2(Addr)^.v[Num2])) = 0 then
              begin
                ClosRes8UpdateClosRes87;
              end
              else if Length(StriMessGetStriMess17(Copy(PFields2(Addr)^.v[Num2], Num3, 80))) = 0 then
              begin
                Num3 := 1;
              end
              else
              begin
                Delete(PFields2(Addr)^.v[Num2], Num3, 1);             { Remove characters from the string. }
                PFields(Addr)^.v[Num2].v := PFields2(Addr)^.v[Num2]+' ';
                ColoSeleUpdateColoSele33(3, vEb, vAb, 80, vAb, 1, CostArea22);
              end;
            end;
          338:
            begin
              ClosArea42Flag := ClosArea42Value = 0;
              UpdateInsert;
            end;
          328:
            begin
              ClosRes8UpdateClosRes83;
            end;
          336:
            begin
              ClosRes8UpdateClosRes84(1);
            end;
          388:
            begin
              if vCi > 1 then
              begin
                vCl := 65537;
                ClosRes8UpdateClosRes85;
              end;
            end;
          374:
            begin
              ClosRes8UpdateClosRes86;
            end;
          329:
            begin
              if vCi > 1 then
              begin
                if Temp < vCi then
                begin
                  Dec(Num2, Temp);
                end
                else
                begin
                  Num2 := 1;
                end;
                vAw := 1;
                ClosRes8UpdateClosRes85;
              end;
            end;
          337:
            begin
              if Longint(vCi)<Num then
              begin
                Inc(Num2, Temp);
                if Longint(vCi)>Num then
                begin
                  Num2 := Num;
                end;
                if Longint(Temp)<Num then
                begin
                  vAw := Temp;
                end
                else
                begin
                  vAw := Num;
                end;
                ClosRes8UpdateClosRes85;
              end;
            end;
          327:
            begin
              Num3 := 1;
            end;
          335:
            begin
              ClosRes8UpdateClosRes88;
            end;
          331:
            begin
              Dec(Num3);
              if vEi < 1 then
              begin
                Num3 := 80;
              end;
            end;
          333:
            begin
              Inc(Num3);
              if vEi > 80 then
              begin
                Num3 := 1;
              end;
            end;
          372:
            begin
              Inc(Num3);
              while (PFields5(Addr)^.v[Num2][Num3] <> 32) and (vEi < 79) do
              begin
                Inc(Num3);
              end;
              while (PFields5(Addr)^.v[Num2][Num3] = 32) and (vEi < 79) do
              begin
                Inc(Num3);
              end;
              if vEi < 1 then
              begin
                Num3 := 1;
              end
              else if vEi > 80 then
              begin
                ClosRes8UpdateClosRes84(1);
                Num3 := 1;
              end;
            end;
          371:
            begin
              if vEl<>65537 then
              begin
                Dec(Num3);
                if PFields5(Addr)^.v[Num2][Num3] = 32 then
                begin
                  while (PFields5(Addr)^.v[Num2][Num3] = 32) and (vEi > 1) do
                  begin
                    Dec(Num3);
                  end;
                end;
                while (PFields5(Addr)^.v[Num2][Num3] <> 32) and (vEi > 1) do
                begin
                  Dec(Num3);
                end;
                if vEi < 1 then
                begin
                  ClosRes8UpdateClosRes83;
                  ClosRes8UpdateClosRes88;
                end
                else if vEi > 1 then
                begin
                  Inc(Num3);
                end;
              end;
            end;
          375:
            begin
              ClosRes8UpdateClosRes82;
              WritArea38 := vAw - 1;
              Dec(vAw, WritArea38);
              Dec(Num2, WritArea38);
              ClosRes8UpdateClosRes8;
            end;
          373:
            begin
              ClosRes8UpdateClosRes82;
              WritArea38 := Temp - vAi;
              Inc(vAw, WritArea38);
              Inc(Num2, WritArea38);
              if Longint(vCi)>Num then
              begin
                ClosRes8UpdateClosRes85;
              end
              else
              begin
                ClosRes8UpdateClosRes8;
              end;
            end;
          316:
            begin
              for WritArea38 := Num downto Num2 + 1 do
              begin
                PFields3(Addr)^[WritArea38] := PFields3(Addr)^[WritArea38 - 1];
              end;
              PFields(Addr)^.v[Num2].v := ClearStriMess(32, 80);
              ClosRes8UpdateClosRes85;
            end;
          318:
            begin
              for WritArea38 := Num downto Num2 + 1 do
              begin
                PFields3(Addr)^[WritArea38] := PFields3(Addr)^[WritArea38 - 1];
              end;
              PFields(Addr)^.v[Num2].v := PFields2(Addr)^.v[Num2 + 1];
              ClosRes8UpdateClosRes85;
            end;
          320:
            begin
              Delete(PFields2(Addr)^.v[Num2], Num3, 80);              { Remove characters from the string. }
              PFields(Addr)^.v[Num2].v := StriMessClearStriMess(PFields2(Addr)^.v[Num2], 80);
              UpdateClosRes8(vAw, Num2);
              ClosRes8UpdateClosRes8;
            end;
          279:
            begin
              for SetuArea9Index := 16 downto 1 do
              begin
                if Length(StriMessGetStriMess17(DialArea9View2[SetuArea9])) <> 0 then
                begin
                  for WritArea38 := Num downto Num2 + 1 do
                  begin
                    PFields3(Addr)^[WritArea38] := PFields3(Addr)^[WritArea38 - 1];
                  end;
                  PFields(Addr)^.v[Num2].v := DialArea9View2[SetuArea9];
                end;
              end;
              ClosRes8UpdateClosRes85;
            end;
          290:
            begin
              for SetuArea9 := DosUArea10 downto 1 do
              begin
                for WritArea38 := Num downto Num2 + 1 do
                begin
                  PFields3(Addr)^[WritArea38] := PFields3(Addr)^[WritArea38 - 1];
                end;
                PFields(Addr)^.v[Num2].v := DialArea9View2[SetuArea9];
              end;
              ClosRes8UpdateClosRes85;
            end;
          302:
            begin
              if (DialogsGetDialogs11('Delete the entire buffer ?', 0, 1) <> 0) and (DialogsGetDialogs11('Are you sure ?',
  0, 0) <> 0) then
              begin
                for WritArea38 := 1 to Num do
                begin
                  PFields(Addr)^.v[WritArea38].v := ClearStriMess(32, 80);
                end;
                ClosRes8UpdateClosRes85;
              end;
            end;
          278:
            begin
              ChangeClosRes9(2);
              ClosRes8UpdateClosRes8;
              if (LogCArea2 <> 0) and (DialogsGetDialogs11('Insert '+StriHelpGetStriHelp5(LogCArea2Text)+
  ' at cursor position', 0, 1) <> 0) then
              begin
                Assign(LogCArea20, LogCArea2Text);                    { Associate the file with its DOS name. }
                SetTextBuf(LogCArea20, SetuArea110Value, 4096);
                {$I-}Reset(LogCArea20);
                if IOResult = 0 then
                begin
                  {$I+}while (Byte(Eof(LogCArea20)) = 0) and (Longint(vCi)<=Num) do
                  begin
                    ReadLn(LogCArea20, LogCArea2Text);
                    for WritArea38 := Num downto Num2 + 1 do
                    begin
                      PFields3(Addr)^[WritArea38] := PFields3(Addr)^[WritArea38 - 1];
                    end;
                    PFields(Addr)^.v[Num2].v := StriMessClearStriMess(LogCArea2Text, 80);
                    Inc(Num2);
                  end;
                  Close(LogCArea20);                                  { Release the file handle. }
                end;
              end;
              ClosRes8UpdateClosRes85;
            end;
          300:
            begin
              ClosRes8ClearSearch;
            end;
          292:
            begin
              TermKeysUpdateDirectory(PbFiArea19, SwapMode);
            end;
          303:
            begin
              ChangeClosRes9(2);
              if LogCArea2 <> 0 then
              begin
                ReadReseGetReadRese2(LogCArea2Text, 0, 0, 0);
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
        end;
      end;
    until (LastKey = 27) or (LastKey = 301);
    LastKey := 0;
    SetLine;
    FreeMem(Addr, 41000);
    ColoSeleUpdateColoSele28;
    ClosArea41 := 0;
    WritArea59 := Value2;
  end;
end;

end.
