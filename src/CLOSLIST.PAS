{ File and resource handling. }
{$G+,A+}
unit ClosList;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermKeys, ReadRese, ClosRes9, ClosRe10, DosUti26,
  ColoSele, DosUti28, TermMain, WritRese, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..4061] of TStr15;
  TItem = record v: Byte; x: array[1..15] of Byte end;
  TItems2 = array[0..4061] of TItem;
  TItem2 = record v: Byte; x: array[1..81] of Byte end;
  TItems3 = array[1..792] of TItem2;
  PFields = ^TItems3;
  TItems4 = array[1..792] of TStr81;
  TFields = record x: array[1..1] of Byte; v: TItems4 end;
  PFields2 = ^TFields;
  TItem3 = record v: TStr80; x: array[1..1] of Byte end;
  TItems5 = array[1..792] of TItem3;
  TFields2 = record x: array[1..1] of Byte; v: TItems5 end;
  PFields3 = ^TFields2;
  TItem4 = record v: Boolean; x: array[1..81] of Byte end;
  TItems6 = array[1..792] of TItem4;
  PFields4 = ^TItems6;
  TItems7 = array[0..1381] of TStr46;
  TItem5 = record v: TStr12; x: array[1..3] of Byte end;
  TItems8 = array[0..4061] of TItem5;
  PByte = ^Byte;
  TFields3 = record x: array[1..1] of Byte; v: String end;
  PFields5 = ^TFields3;
  TItems9 = array[0..64999] of Byte;
  TItem6 = record v: Word; x: array[1..14] of Byte end;
  TItems10 = array[0..4061] of TItem6;
  TItem7 = record v: TStr12; x: array[1..4] of Byte end;
  TItems11 = array[0..3822] of TItem7;
  TItem8 = record v: Byte; x: array[1..16] of Byte end;
  TItems12 = array[0..3822] of TItem8;
  TItems13 = array[0..3822] of TStr16;
  TItem9 = record v: Boolean; x: array[1..16] of Byte end;
  TItems14 = array[0..3822] of TItem9;
  TItems15 = array[1..3823] of TItem7;
  PFields6 = ^TItems15;
  TItem10 = record v: Longint; x: array[1..13] of Byte end;
  TItems16 = array[1..3822] of TItem10;
  TFields4 = record x: array[1..13] of Byte; v: TItems16 end;
  PFields7 = ^TFields4;
  PString = ^String;
  TFields5 = record x: array[1..13] of Byte; v: Longint end;
  PFields8 = ^TFields5;
  TItems17 = array[1..3823] of TStr16;
  PFields9 = ^TItems17;
  TFields6 = record x: array[1..30] of Byte; v: String end;
  TItems18 = array[1..5000] of TStr12;
  TFields7 = record x: array[1..2] of Byte; v: String end;
  TItems19 = array[0..16249] of Pointer;
  PFields10 = ^TFields7;
  TItem11 = record v: Boolean; x: array[1..15] of Byte end;
  TItems20 = array[0..4061] of TItem11;
  TItems21 = array[0..4061] of TByteArray16;
  TFields8 = record x: array[1..210] of Byte; v: Byte end;
  PFields11 = ^TFields8;
  TFields9 = record x: array[1..210] of Byte; v: String end;
  PFields12 = ^TFields9;
  TFields10 = record x: array[1..1] of Byte; v: Byte end;
  TFields11 = record x: array[1..1] of Byte; v: TItems11 end;
  TFields12 = record x: array[1..1] of Byte; v: TItems12 end;
  TFields13 = record x: array[1..1] of Byte; v: TItems13 end;
  TFields14 = record x: array[1..1] of Byte; v: TItems14 end;
var
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  ClosArea90Word: Word absolute ClosArea90;
  ClosArea92Word: Word absolute ClosArea92;
  ClosArea90Count: Longint absolute ClosArea90;
  LogCArea2Text: String absolute LogCArea2;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  KeysArea40Value: Byte absolute KeysArea40;
  AllCharsView: TSet32 absolute AllChars;
  WritArea41Ptr: Pointer absolute WritArea41;
  SetuArea110Value: Byte absolute SetuArea110;
  SetuArea9Value: Byte absolute SetuArea9;
  DownArea23Text: String absolute DownArea23;
  ClosArea75Value: Byte absolute ClosArea75;
  WritArea64Value: Byte absolute WritArea64;
  ClosArea106Value: Byte absolute ClosArea106;
  DosStatus: Word absolute DosError;                              { DOS result code }
  SetuArea13Ptr: Pointer absolute SetuArea13;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  ClosArea143Text: String absolute ClosArea143;
  ClosArea127Text: String absolute ClosArea127;
  ShellDirectory: TStr60 absolute ClosArea127;                    { Working directory for DOS }
  ModeArea40Count: Longint absolute ModeArea40;
  KeysArea30Text: String absolute KeysArea30;
  ClosArea90Index: Integer absolute ClosArea90;
  LogCArea3Index: Integer absolute LogCArea3;
  ClosArea92Value: Byte absolute ClosArea92;
  ClosArea92Index: Integer absolute ClosArea92;
  ClosArea93Value: Byte absolute ClosArea93;
  SendAreaIndex: Integer absolute SendArea;
  SetuArea83Text: String absolute SetuArea83;
  ClosArea121Value: Byte absolute ClosArea121;
  ModemCharsView: TSet32 absolute ModemChars;
  ClosArea88View: TItems absolute ClosArea88;
  ClosArea91View: TItems2 absolute ClosArea91;
  DownArea40View: TItems7 absolute DownArea40;
  ClosArea88View2: TItems8 absolute ClosArea88;
  LogCArea2View: TItems9 absolute LogCArea2;
  DownArea23View: TItems9 absolute DownArea23;
  ClosArea92View: TItems10 absolute ClosArea92;
  ClosArea88View3: TItems2 absolute ClosArea88;
  PbFiArea8View: TItems19 absolute PbFiArea8;
  ClosArea91View2: TItems20 absolute ClosArea91;
  ClosArea88View4: TItems21 absolute ClosArea88;
procedure UpdateClosList;
procedure ClosListUpdateClosList6(Arg: Byte);
procedure ClearSize;
procedure ClosListUpdateClosList7(Arg: Byte);
procedure ClosListUpdateClosList9(Arg: Byte);
implementation

{$F+}
procedure UpdateClosList;
begin
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(15, 21, StriMessGetStriMess(ClosArea89, 3));
  for WritArea38Index := 1 to 23 do
  begin
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(21, WritArea38Value, StriMessClearStriMess(ClosArea88View[WritArea38 + 0], 12));
    ColoSeleUpdateColoSele14(36, WritArea38Value, StriMessClearStriMess(ClosArea88View[WritArea38 + 23], 12));
    ColoSeleUpdateColoSele14(51, WritArea38Value, StriMessClearStriMess(ClosArea88View[WritArea38 + 46], 12));
    ColoSeleUpdateColoSele14(66, WritArea38Value, StriMessClearStriMess(ClosArea88View[WritArea38 + 69], 12));
    if ClosArea91View[WritArea38 + 0].v <> 0 then
    begin
      ColoSeleUpdateColoSele16(20, WritArea38Value, ModeArea44, Chr(ClosArea99));
    end
    else
    begin
      ColoSeleUpdateColoSele16(20, WritArea38Value, CostArea21, ' ');
    end;
    if ClosArea91View[WritArea38 + 23].v <> 0 then
    begin
      ColoSeleUpdateColoSele16(35, WritArea38Value, ModeArea44, Chr(ClosArea99));
    end
    else
    begin
      ColoSeleUpdateColoSele16(35, WritArea38Value, CostArea21, ' ');
    end;
    if ClosArea91View[WritArea38 + 46].v <> 0 then
    begin
      ColoSeleUpdateColoSele16(50, WritArea38Value, ModeArea44, Chr(ClosArea99));
    end
    else
    begin
      ColoSeleUpdateColoSele16(50, WritArea38Value, CostArea21, ' ');
    end;
    if ClosArea91View[WritArea38 + 69].v <> 0 then
    begin
      ColoSeleUpdateColoSele16(65, WritArea38Value, ModeArea44, Chr(ClosArea99));
    end
    else
    begin
      ColoSeleUpdateColoSele16(65, WritArea38Value, CostArea21, ' ');
    end;
  end;
  if (ClosArea90Word = 0) or (ClosArea92Word = 0) then
  begin
    ClosArea90Count := 65557;
  end;
end;

{$F+}
procedure ClosListUpdateClosList6(Arg: Byte);
var
  Temp: TStr21;
  Value: Byte;
  Temp2: TByteArray3;
  Addr: Pointer;
  Value2: Byte absolute Temp;
  Num: Word absolute Temp2;
  {$F+}
  procedure ClosListUpdateClosList5(InnerArg: Byte);
  var
    Value3: Byte;
    Num2: TByteArray3;
    Num3: Word;
    Value4: Byte;
    Num4: Word absolute Num2;
    Value5: Byte absolute Num2;
    Idx: Integer absolute Num2;
    Idx2: Integer absolute Num3;
    {$F+}
    procedure ClosListUpdateClosList(cA: Word; Num5: Word);
    var
      Value6: Byte absolute cA;
    begin
      if PFields(Addr)^[Num5].v <> 0 then
      begin
        CostArea99 := CostArea22;
      end
      else
      begin
        CostArea99 := CostArea21;
      end;
      ColoSeleUpdateColoSele14(1, Value6, StriMessClearStriMess(PFields2(Addr)^.v[Num5], 80));
    end;

    {$F+}
    procedure ClosListUpdateClosList2;
    begin
      CostArea99 := CostArea21;
      if Idx2 < 1 then
      begin
        Num3 := 1;
      end
      else if Longint(Idx2)>Num then
      begin
        Num3 := Num;
      end;
      if Idx > Idx2 then
      begin
        Num4 := Num3;
      end
      else if Value3 < Idx then
      begin
        Num4 := Value3;
      end;
      if Idx < 1 then
      begin
        Num4 := 1;
      end;
      for WritArea38 := 1 to Value3 do
      begin
        if Num>=Longint(Idx2 - Idx) + WritArea38 then
        begin
          ClosListUpdateClosList(WritArea38, Word(Longint(Idx2 - Idx) + WritArea38));
        end
        else
        begin
          ColoSeleUpdateColoSele12(1, WritArea38 + 1, 80, WritArea38Value, CostArea21, 32);
        end;
      end;
    end;

    {$F+}
    procedure ClosListUpdateClosList4(cA: Word; Num5: Word);
    var
      Num6: Word;
      Idx3: Integer;
      Num7: Word;
      Num8: Word;
      Idx4: Integer absolute Num6;
      Num9: Word absolute Idx3;
      Idx5: Integer absolute Num7;
      Idx6: Integer absolute Num5;
      Idx7: Integer absolute cA;
      {$F+}
      procedure ClosListUpdateClosList3(dA: Word; Num10: Word);
      begin
        LogCArea2Text := PFields2(Addr)^.v[dA];
        PFields3(Addr)^.v[dA].v := PFields2(Addr)^.v[Num10];
        PFields3(Addr)^.v[Num10].v := LogCArea2Text;
      end;

    begin
      Num6 := (Idx6 - Idx7) div 2;
      Num5 := Num5 - cA + 1;
      while Idx4 > 0 do
      begin
        for Idx3 := Idx4 + 1 to Idx6 do
        begin
          Num7 := Num9 - Num6;
          while Idx5 > 0 do
          begin
            Num8 := Num7 + Num6;
            if StriHelpGetStriHelp12(StriMessGetStriMess29(PFields2(Addr)^.v[Num7 + cA - 1], 1))<=StriHelpGetStriHelp12(
  StriMessGetStriMess29(
PFields2(Addr)^.v[Num8 + cA - 1], 1)) then
            begin
              Num7 := 0;
            end
            else
            begin
              ClosListUpdateClosList3(Num7 + cA - 1, Num8 + cA - 1);
              Num7 := Num7 - Num6;
            end;
          end;
        end;
        Num6 := Idx4 div 2;
      end;
    end;

    {$F+}
    procedure CloseList;
    begin
      if Longint(Idx2)<Num then
      begin
        if Value3 > Idx then
        begin
          Inc(Num4);
          Inc(Num3);
        end
        else
        begin
          ColoSeleUpdateColoSele33(1, 1, 1, 80, Value3, 1, CostArea21);
          Inc(Num3);
          ClosListUpdateClosList(Num4, Num3);
        end;
      end;
    end;

  begin
    if (Num > 1) and (DialogsGetDialogs11('Sort list', 0, 1) <> 0) then
    begin
      TermKeysUpdateTermKeys7('Sorting');
      DosUti28ReadTimeDosUti28(6);
      ClosListUpdateClosList4(1, Num);
      ColoSeleUpdateColoSele28;
    end;
    Value3 := ScreenRows - 1;                                         { Allow for the current screen height. }
    Num4 := 1;
    Num3 := 1;
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
    ColoSeleUpdateColoSele16(1, ScreenRows, InfoArea8, StriMessClearStriMess(
  ' Space to choose,  Esc to Exit, +-* Tag.All, Total found: '+StriMessGetStriMess2(Num),
80));
    ClosListUpdateClosList2;
    repeat
      CostArea99 := CostArea21;
      ColoSeleUpdateColoSele10(1, Value5, Length(StriMessGetStriMess29(PFields2(Addr)^.v[Num3], 1)), Value5, CostArea23);
      MoveCursor(1, Value5);                                          { Position the cursor in the window. }
      LastKey := GetDosUti27;
      DosUti26UpdateDosUti2611('FILETAGG.HLP', '^hTag from list^n');
      ClosListUpdateClosList(Num4, Num3);
      if LastKey <> 27 then
      begin
        case LastKey of
          315:
            begin
              SetupIntlUpdateSetupIntl9;
            end;
          328:
            begin
              if Idx > 1 then
              begin
                Dec(Num4);
                Dec(Num3);
              end
              else if Idx2 > 1 then
              begin
                ColoSeleUpdateColoSele33(2, 1, 1, 80, Value3, 1, CostArea21);
                Dec(Num3);
                ClosListUpdateClosList(Num4, Num3);
              end;
            end;
          336:
            begin
              CloseList;
            end;
          327:
            begin
              if Idx2 > 1 then
              begin
                Num4 := 1;
                Num3 := 1;
                ClosListUpdateClosList2;
              end;
            end;
          335:
            begin
              if Longint(Idx2)<Num then
              begin
                if Value3 < Num then
                begin
                  Num4 := Value3;
                end
                else
                begin
                  Num4 := Num;
                end;
                Num3 := Num;
                ClosListUpdateClosList2;
              end;
            end;
          329:
            begin
              if Idx2 > 1 then
              begin
                Dec(Num3, Value3);
                Num4 := 1;
                ClosListUpdateClosList2;
              end;
            end;
          337:
            begin
              if Longint(Idx2)<Num then
              begin
                Num4 := Value3;
                Inc(Num3, Value3);
                ClosListUpdateClosList2;
              end;
            end;
          43:
            begin
              if Num > 0 then
              begin
                for WritArea38 := 1 to Num do
                begin
                  PFields(Addr)^[WritArea38].v := 1;
                end;
                ClosListUpdateClosList2;
              end;
            end;
          45:
            begin
              if Num > 0 then
              begin
                for WritArea38 := 1 to Num do
                begin
                  PFields(Addr)^[WritArea38].v := 0;
                end;
                ClosListUpdateClosList2;
              end;
            end;
          42:
            begin
              if Num > 0 then
              begin
                for WritArea38 := 1 to Num do
                begin
                  PFields4(Addr)^[WritArea38].v := PFields(Addr)^[WritArea38].v = 0;
                end;
                ClosListUpdateClosList2;
              end;
            end;
          13, 32:
            begin
              if SetuArea7 = 139 then
              begin
                DialogsUpdateMenu;
              end
              else
              begin
                PFields4(Addr)^[Num3].v := PFields(Addr)^[Num3].v = 0;
                ClosListUpdateClosList(Num4, Num3);
                if ClosArea101 <> 0 then
                begin
                  CloseList;
                end;
              end;
            end;
        end;
      end;
    until (LastKey = 27) or (LastKey = 301);                          { Check the keyboard input. }
    Value4 := FileArea51;
    if Value4 = 0 then
    begin
      Value4 := 1;
    end;
    if InnerArg <> 0 then
    begin
      LogCArea2Text := CostArea68;
    end
    else
    begin
      LogCArea2Text := DownArea40View[Value4];
    end;
    ClosArea72 := SetTermKeys(LogCArea2Text+'FILES.BBS', 1);
    for WritArea38 := 1 to Num do
    begin
      if PFields(Addr)^[WritArea38].v <> 0 then
      begin
        Inc(ClosArea89);
        if ClosArea72 <> 0 then
        begin
          WriteLn(LogCArea20, PFields2(Addr)^.v[WritArea38]);         { Finish the output line. }
        end;
        UpdateStriMess(ClosArea88View2[ClosArea89].v, StriMessGetStriMess29(PFields2(Addr)^.v[WritArea38], 1), 12);
        if InnerArg <> 0 then
        begin
          ClosArea91View[ClosArea89].v := 1;
        end
        else
        begin
          ClosArea91View[ClosArea89].v := 0;
        end;
      end;
      if ClosArea89 = 92 then
      begin
        WritArea38 := Num;
      end;
    end;
    if ClosArea72 <> 0 then
    begin
      Close(LogCArea20);                                              { Release the file handle. }
    end;
    if ClosArea89 = 92 then
    begin
      TermKeysUpdateTermKeys8('Not room for all tagged files', 1);
    end;
    ColoSeleUpdateColoSele28;
  end;

begin
  if MaxAvail<50000 then                                              { Check the largest free heap block. }
  begin
    TermKeysUpdateTermKeys8('Need more memory', 1);
  end
  else
  begin
    ModemEdUpdateModemEd3('Filelists', ClosArea105, '*', 1, KeysArea40Value);
    if KeysArea40Value <> 0 then
    begin
      Value2 := 0;
      CostArea := 1;
      SetuArea9 := TermKeysGetTermKeys17(Value2, 'Keyword or wildcard', 21, AllCharsView);
      CostArea := 0;
      if (SetuArea9 <> 27) and (SetuArea9 <> 65535) then
      begin
        GetMem(Addr, 41000);                                          { Allocate the work area. }
        FillChar(PByte(Addr)^, 41000, 0);
        if (Pos('*', Temp) = 0) and (Pos('?', Temp) = 0) then
        begin
          Value := 0;
        end
        else
        begin
          Value := 1;
        end;
        WritArea41Ptr := nil;
        Num := 0;
        Assign(LogCArea20, ClosArea105+KeysArea40);                   { Associate the file with its DOS name. }
        {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
        {$I-}Reset(LogCArea20);
        if IOResult = 0 then
        begin
          WriteMemory(CentreCol - 39, 4, CentreCol + 40, 10, InfoArea7, InfoArea7, 3, 0, ScrArea30,
  ' Searching list, any key to stop ');
          CostArea99 := InfoArea7;
          for WritArea38Index := 1 to 5 do
          begin
            ColoSeleUpdateColoSele14(11, WritArea38Value, Chr(CostArea5));
          end;
          ColoSeleUpdateColoSele14(11, 0, Chr(CostArea3));
          ColoSeleUpdateColoSele14(11, 6, Chr(CostArea4));
          ColoSeleUpdateColoSele14(2, 1, 'Filelist');
          if Value <> 0 then
          begin
            ColoSeleUpdateColoSele14(2, 2, 'Wildcard');
          end
          else
          begin
            ColoSeleUpdateColoSele14(2, 2, 'Keyword');
          end;
          ColoSeleUpdateColoSele14(2, 3, 'Lines');
          ColoSeleUpdateColoSele14(2, 4, 'Found');
          ColoSeleUpdateColoSele14(2, 5, 'Last');
          CostArea99 := InfoArea8;
          ColoSeleUpdateColoSele14(13, 1, KeysArea40);
          ColoSeleUpdateColoSele14(13, 2, Temp);
          ClosArea72 := 0;
          {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea72 = 0) and (Num < 500) do
          begin
            Inc(WritArea41);
            if WritArea41 mod 500=0 then
            begin
              ColoSeleUpdateColoSele14(13, 3, StriMessGetStriMess2(WritArea41));
              ColoSeleUpdateColoSele14(13, 4, StriMessGetStriMess2(Num));
              ClosArea72 := KeyReady;
            end;
            ReadLn(LogCArea20, LogCArea2Text);                        { Read through the end of the line. }
            if (Length(StriMessGetStriMess29(LogCArea2Text, 1)) <> 0) and (Value <> 0) and (StriMessGetStriMess42(Copy(
  StriMessGetStriMess29(LogCArea2Text, 1), 1, 12),
Temp) <> 0) or (Value = 0) and (Pos(Temp, StriHelpGetStriHelp12(LogCArea2Text)) <> 0) then
            begin
              Inc(Num);
              UpdateStriMess(PFields3(Addr)^.v[Num].v, StriMessGetStriMess16(LogCArea2Text), 80);
              ColoSeleUpdateColoSele14(13, 5, StriMessClearStriMess(Copy(LogCArea2Text, 1, 64), 64));
            end;
          end;
          Close(LogCArea20);
          if Num = 500 then
          begin
            TermKeysUpdateTermKeys8('Maximum was reached ('+StriMessGetStriMess2(500)+')', 1);
          end;
          ColoSeleUpdateColoSele28;
          if Num = 1 then
          begin
            Inc(ClosArea89);
            UpdateStriMess(ClosArea88View2[ClosArea89].v, StriMessGetStriMess29(PFields5(Addr)^.v, 1), 13);
            ClosArea91View[ClosArea89].v := 0;
          end
          else if Num <> 0 then
          begin
            ClosListUpdateClosList5(Arg);
          end
          else
          begin
            TermKeysUpdateTermKeys8('No files was found', 1);
          end;
        end;
        FreeMem(Addr, 41000);                                         { Return the work area to the heap. }
      end;
    end;
    UpdateClosList;
    LastKey := 0;
  end;
end;

{$F+}
procedure ClearSize;
var
  Temp3: TByteArray1004;
  Value7: Byte;
  Value8: Byte;
  Value9: Byte;
  Temp4: TStr12;
  Temp5: TByteArray2;
  Num11: Word;
  Temp6: TByteArray14;
  Value10: Byte;
  Value11: Byte;
  Temp7: TFields10 absolute Temp5;
  Value12: Byte absolute Temp4;
  Temp8: TFields11 absolute Temp6;
  Temp9: TItems12 absolute Num11;
  Temp10: TFields12 absolute Num11;
  Temp11: TItems12 absolute Temp5;
  Temp12: TFields13 absolute Temp6;
  Temp13: TFields12 absolute Temp5;
  Temp14: TItems9 absolute Value10;
  Temp15: TFields12 absolute Temp6;
  Idx8: Integer absolute Num11;
  Temp16: TFields14 absolute Temp5;
begin
  Value11 := ColoArea12;
  Num11 := 1;
  Temp7.v := 0;
  FillChar(Value12, 1020, 0);                                         { Initialise the work area. }
  Value10 := ScreenRows - 1;
  if Value10 > 60 then
  begin
    Value10 := 60;
  end;
  for SetuArea9 := 1 to Value10 do
  begin
    LogCArea2 := 0;
    for WritArea38 := WritArea61 + 1 to ScreenCols - WritArea61 - 15 do
    begin
      LogCArea2Text := LogCArea2Text+Chr(ColoSeleGetColoSele(WritArea38Value, SetuArea9Value));
    end;
    for WritArea38 := 1 to LogCArea2 do
    begin
      if LogCArea2View[WritArea38] < 32 then
      begin
        LogCArea2View[WritArea38] := 0;
      end;
    end;
    ClosArea71 := Pos('.', LogCArea2Text);                            { Locate the text in the string. }
    if ClosArea71 <> 0 then
    begin
      DownArea22 := ClosArea71;
      while not (LogCArea2View[ClosArea71] in [32, 42]) and (ClosArea71 > 0) do
      begin
        Dec(ClosArea71);
      end;
      while not (LogCArea2View[DownArea22] in [32, 42]) and (DownArea22 < LogCArea2) do
      begin
        Inc(DownArea22);
      end;
      { Extract the required part of the string. }
      DownArea23Text := Copy(LogCArea2Text, ClosArea71 + 1, DownArea22 - ClosArea71 - 1);
      if (Integer(Pos('.', DownArea23Text)) < 10) and (Integer(Pos('.', DownArea23Text)) > 1) and (DownArea23 <= 13) and (
  Pos(#0,
DownArea23Text) = 0) and (DownArea23 - Integer(Pos('.', DownArea23Text)) <= 4) and (Pos('..', DownArea23Text) = 0) then
      begin
        Inc(Temp7.v);
        Temp8.v[Temp7.v].v := Copy(StriMessGetStriMess12(DownArea23Text, [32, 42, 43, 63]), 1, 12);
        Temp9[Temp7.v].v := SetuArea9Value;
        Temp10.v[Temp7.v].v := ClosArea71 + 1 + WritArea61;
        Temp11[Temp7.v].v := DownArea22 - 1 + WritArea61;
      end
      else
      begin
        ClosArea71 := Pos('.', LogCArea2Text);                        { Locate the text in the string. }
        DownArea22 := 1;
        while (DownArea22 < 4) and (LogCArea2View[ClosArea71 + DownArea22] <> 32) do
        begin
          Inc(DownArea22);
        end;
        if DownArea22 <= 4 then
        begin
          DownArea22 := ClosArea71 + DownArea22 - 1;
          while (ClosArea71 > 0) and (LogCArea2View[ClosArea71 - 1] = 32) do
          begin
            Dec(ClosArea71);
          end;
          while (ClosArea71 > 0) and (LogCArea2View[ClosArea71 - 1] <> 32) do
          begin
            Dec(ClosArea71);
          end;
          if ClosArea71 = 0 then
          begin
            ClosArea71 := 1;
          end;
          { Extract the required part of the string. }
          DownArea23Text := Copy(LogCArea2Text, ClosArea71, DownArea22 - ClosArea71 + 1);
          if DownArea23 <= 13 then
          begin
            Inc(Temp7.v);
            Temp8.v[Temp7.v].v := StriMessGetStriMess12(DownArea23Text, [32, 42, 43, 63]);
            Temp9[Temp7.v].v := SetuArea9Value;
            Temp10.v[Temp7.v].v := ClosArea71 + WritArea61;
            Temp11[Temp7.v].v := DownArea22 + WritArea61;
          end;
        end;
      end;
    end
    else if (CostArea8 <> 32) and (LogCArea2 <> 0) then
    begin
      { Extract the required part of the string. }
      DownArea23Text := StriMessClearStriMess(Copy(LogCArea2Text, 1, 9), 9);
      if ClosArea75Value = 32 then
      begin
        ClosArea71 := 1;
        while (ClosArea71 < 9) and (DownArea23View[ClosArea71] <> 32) do
        begin
          Inc(ClosArea71);
        end;
        if Pos(#0, DownArea23Text) = 0 then
        begin
          Inc(Temp7.v);
          { Extract the required part of the string. }
          Temp8.v[Temp7.v].v := Copy(DownArea23Text, 1, ClosArea71 - 1);
          Temp9[Temp7.v].v := SetuArea9Value;
          Temp10.v[Temp7.v].v := WritArea61 + 1;
          Temp11[Temp7.v].v := ClosArea71 - 1 + WritArea61;
        end;
      end;
    end;
  end;
  if Temp7.v = 0 then
  begin
    TermKeysUpdateTermKeys8('No filenames identified on screen', 1);
    Temp7.v := 1;
    Temp4 := '            ';
    Value9 := 1;
    Value8 := WritArea61 + 1;
    Value7 := WritArea61 + 12;
  end;
  WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
  ColoSeleUpdateColoSele16(1, 1, WritArea97, StriMessClearStriMess(('Tagger: Space Tag  +-* Tag all  E Edit'+
  '  left/right+Shift to adjust size/line'),
ScreenCols));
  WriteMemory(ScreenCols - 14, 1, ScreenCols, ScreenRows - 1, CostArea20, CostArea21, 0, 0, HostArea15, '');
  CostArea99 := CostArea20;
  for WritArea38 := 1 to ScreenRows - 1 do                            { Allow for the current screen height. }
  begin
    ColoSeleUpdateColoSele14(1, WritArea38Value, Chr(CostArea5)+'             '+Chr(CostArea5));
  end;
  ColoArea12 := 0;
  ColoSeleUpdateColoSele22;
  for WritArea38 := 1 to Temp7.v do
  begin
    for SetuArea9 := 1 to ClosArea89 do
    begin
      if StriHelpGetStriHelp12(Temp12.v[WritArea38])=ClosArea88View[SetuArea9] then
      begin
        Temp13.v[WritArea38].v := 1;
      end;
    end;
  end;
  CostArea99 := CostArea21;
  for WritArea38 := 1 to Temp7.v do
  begin
    if Temp13.v[WritArea38].v <> 0 then
    begin
      ColoSeleUpdateColoSele14(ScreenCols - 12, Temp9[WritArea38].v, Temp12.v[WritArea38]);
    end;
  end;
  repeat
    DosUti26UpdateDosUti2611('FILETAGG.HLP', '');
    for WritArea38 := 1 to Temp11[Num11].v - Temp10.v[Num11].v + 1 do
    begin
      Temp14[WritArea38] := ColoSeleGetColoSele2(Temp10.v[Num11].v + WritArea38 - 1,
Temp9[Num11].v);
      ColoSeleUpdateColoSele9(Temp10.v[Num11].v + WritArea38 - 1, Temp9[Num11].v, CostArea23);
    end;
    MoveCursor(Temp10.v[Num11].v + 2, Temp9[Num11].v);                { Position the cursor in the window. }
    CostArea99 := ModeArea44;
    ColoSeleUpdateColoSele14(ScreenCols - 13, Temp9[Num11].v, #26);
    if ConnArea <> 0 then
    begin
      UpdateMousAsse;
    end;
    while MousAsseGetMousAsse2 = 0 do
    begin
      TimeSlicUpdateTimeSlic;
    end;
    if KeyReady <> 0 then
    begin
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
    end
    else
    begin
      LastKey := MousAsseGetMousAsse;
    end;
    if LastKey = 60928 then
    begin
      LastKey := 27;
    end;
    MousAsseUpdateMousAsse;
    for WritArea38 := 1 to Temp11[Num11].v - Temp10.v[Num11].v + 1 do
    begin
      ColoSeleUpdateColoSele9(Temp10.v[Num11].v + WritArea38 - 1, Temp9[Num11].v,
Temp14[WritArea38]);
    end;
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(ScreenCols - 13, Temp9[Num11].v, ' ');
    case LastKey of                                                   { Check the keyboard input. }
      315:
        begin
          SetupIntlUpdateSetupIntl9;
        end;
      328:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            if Temp9[Num11].v > 1 then
            begin
              Dec(Temp9[Num11].v);
              Temp15.v[Num11].v := 0;
              for WritArea38 := Temp10.v[Num11].v to Temp11[Num11].v do
              begin
                Temp8.v[Num11].v := Temp12.v[Num11]+Chr(ColoSeleGetColoSele(WritArea38Value,
Temp9[Num11].v));
              end;
            end;
          end
          else
          begin
            Dec(Num11);
            if Idx8 < 1 then
            begin
              Num11 := Temp7.v;
            end;
          end;
        end;
      336:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            if Temp9[Num11].v < ScreenRows - 1 then                   { Allow for the current screen height. }
            begin
              Inc(Temp9[Num11].v);
              Temp15.v[Num11].v := 0;
              for WritArea38 := Temp10.v[Num11].v to Temp11[Num11].v do
              begin
                Temp8.v[Num11].v := Temp12.v[Num11]+Chr(ColoSeleGetColoSele(WritArea38Value,
Temp9[Num11].v));
              end;
            end;
          end
          else
          begin
            Inc(Num11);
            if Temp7.v < Idx8 then
            begin
              Num11 := 1;
            end;
          end;
        end;
      333:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            if Temp11[Num11].v - Temp10.v[Num11].v + 1 < 12 then
            begin
              Inc(Temp11[Num11].v);
              Temp15.v[Num11].v := 0;
              for WritArea38 := Temp10.v[Num11].v to Temp11[Num11].v do
              begin
                Temp8.v[Num11].v := Temp12.v[Num11]+Chr(ColoSeleGetColoSele(WritArea38Value,
Temp9[Num11].v));
              end;
            end;
          end
          else if Temp10.v[Num11].v < ScreenCols - 14 - (Temp11[Num11].v -
Temp10.v[Num11].v) - 1 then
          begin
            Inc(Temp10.v[Num11].v);
            Inc(Temp11[Num11].v);
            Temp15.v[Num11].v := 0;
            for WritArea38 := Temp10.v[Num11].v to Temp11[Num11].v do
            begin
              Temp8.v[Num11].v := Temp12.v[Num11]+Chr(ColoSeleGetColoSele(WritArea38Value,
Temp9[Num11].v));
            end;
          end;
        end;
      331:
        begin
          if DosUti26GetDosUti266 <> 0 then
          begin
            if Temp11[Num11].v - Temp10.v[Num11].v + 1 > 1 then
            begin
              Dec(Temp11[Num11].v);
              Temp15.v[Num11].v := 0;
              for WritArea38 := Temp10.v[Num11].v to Temp11[Num11].v do
              begin
                Temp8.v[Num11].v := Temp12.v[Num11]+Chr(ColoSeleGetColoSele(WritArea38Value,
Temp9[Num11].v));
              end;
            end;
          end
          else if Temp10.v[Num11].v > 1 then
          begin
            Dec(Temp10.v[Num11].v);
            Dec(Temp11[Num11].v);
            Temp15.v[Num11].v := 0;
            for WritArea38 := Temp10.v[Num11].v to Temp11[Num11].v do
            begin
              Temp8.v[Num11].v := Temp12.v[Num11]+Chr(ColoSeleGetColoSele(WritArea38Value,
Temp9[Num11].v));
            end;
          end;
        end;
      327:
        begin
          Num11 := 1;
        end;
      335:
        begin
          Num11 := Temp7.v;
        end;
      329:
        begin
          Dec(Num11, ScreenRows shr 1);
          if Idx8 < 1 then
          begin
            Num11 := 1;
          end;
        end;
      337:
        begin
          Inc(Num11, ScreenRows shr 1);
          if Temp7.v < Idx8 then
          begin
            Num11 := Temp7.v;
          end;
        end;
      69, 101:
        begin
          ColoArea12 := 1;
          SetuArea9 := DosUti26GetDosUti2611(3, Temp9[Num11].v, CostArea21, CostArea22, 12,
Temp8.v[Num11].v, AllCharsView);
          LastKey := 0;                                               { Check the keyboard input. }
          Temp16.v[Num11].v := Temp15.v[Num11].v <> 0;
          ColoArea12 := 0;
        end;
      61184, 13, 32:
        begin
          ClosArea72 := 0;
          if LastKey = 61184 then
          begin
            for WritArea38 := 1 to Temp7.v do
            begin
              if Temp9[WritArea38].v = EntrArea10 then
              begin
                Num11 := WritArea38;
                ClosArea72 := 1;
              end;
            end;
          end
          else
          begin
            ClosArea72 := 1;
          end;
          if ClosArea72 <> 0 then
          begin
            Temp16.v[Num11].v := Temp13.v[Num11].v = 0;
            CostArea99 := CostArea21;
            if Temp13.v[Num11].v <> 0 then
            begin
              ColoSeleUpdateColoSele14(ScreenCols - 12, Temp9[Num11].v, Temp12.v[Num11]);
            end
            else
            begin
              ColoSeleUpdateColoSele14(ScreenCols - 12, Temp9[Num11].v, '            ');
            end;
            if (ClosArea101 <> 0) and (LastKey <> 61184) then         { Check the keyboard input. }
            begin
              Inc(Num11);
              if Temp7.v < Idx8 then
              begin
                Num11 := 1;
              end;
            end;
          end;
        end;
      43:
        begin
          for WritArea38 := 1 to Temp7.v do
          begin
            Temp13.v[WritArea38].v := 1;
            ColoSeleUpdateColoSele14(ScreenCols - 12, Temp9[WritArea38].v, Temp12.v[WritArea38]);
          end;
        end;
      45:
        begin
          for WritArea38 := 1 to Temp7.v do
          begin
            Temp13.v[WritArea38].v := 0;
            ColoSeleUpdateColoSele14(ScreenCols - 12, Temp9[WritArea38].v, '            ');
          end;
        end;
      42:
        begin
          for WritArea38 := 1 to Temp7.v do
          begin
            Temp16.v[WritArea38].v := Temp13.v[WritArea38].v = 0;
            if Temp13.v[WritArea38].v <> 0 then
            begin
              ColoSeleUpdateColoSele14(ScreenCols - 12, Temp9[WritArea38].v, Temp12.v[WritArea38]);
            end
            else
            begin
              ColoSeleUpdateColoSele14(ScreenCols - 12, Temp9[WritArea38].v, '            ');
            end;
          end;
        end;
    end;
  until (LastKey = 27) or (LastKey = 301);                            { Check the keyboard input. }
  for WritArea38 := 1 to Temp7.v do
  begin
    if (Temp13.v[WritArea38].v <> 0) and (ClosArea89 < 92) then
    begin
      Temp8.v[WritArea38].v := StriHelpGetStriHelp12(StriMessGetStriMess12(Temp12.v[WritArea38], [32]));
      ClosArea72 := 1;
      for SetuArea9 := 1 to ClosArea89 do
      begin
        if StriHelpGetStriHelp12(Temp12.v[WritArea38])=StriHelpGetStriHelp12(ClosArea88View[SetuArea9]) then
        begin
          ClosArea72 := 0;
        end;
      end;
      if ClosArea72 <> 0 then
      begin
        Inc(ClosArea89);
        ClosArea88View2[ClosArea89].v := Temp12.v[WritArea38];
        if SendArea <> 65535 then
        begin
          ClosArea92View[ClosArea89].v := SendArea;
        end;
      end;
    end
    else if (Temp13.v[WritArea38].v <> 0) and (ClosArea89 >= 92) then
    begin
      TermKeysUpdateTermKeys8('Not room for all tagged files', 1);
      WritArea38 := Temp7.v;
    end;
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  WritArea64Value := 0;
  ColoArea12 := Value11;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

{$F+}
procedure ClosListUpdateClosList7(Arg: Byte);
var
  Dispatch10: TByteArray44;
  Value13: Byte;
  Value14: Byte;
  Addr2: Pointer;
  Dispatch15: TStr13;
  Value15: Byte;
  Value16: Byte;
  Total: Longint;
  Dispatch18: TStr5;
  Temp17: TStr5;
  Temp18: TStr4 absolute Dispatch18;
  Temp19: TStr4 absolute Temp17;
  Addr3: Pointer absolute Total;
  Temp20: TByteArray43 absolute Dispatch10;
  Temp21: TFields6 absolute Dispatch10;
  Temp22: TStr12 absolute Dispatch15;
  {$F+}
  procedure ClearSearch;
  begin
    CostArea := 1;
    { Check the keyboard input. }
    LastKey := TermKeysGetTermKeys17(ClosArea106Value, 'Wildcard/Keyword', 20, AllCharsView);
    CostArea := 0;
    if (Length(StriMessGetStriMess17(ClosArea106)) = 0) or (LastKey = 27) then
    begin
      LastKey := 0;
      Exit;
    end;
    Value15 := StriMessGetStriMess15([42, 63], ClosArea106);
    GetMem(Addr2, 391);
    FillChar(PByte(Addr2)^, 391, 0);
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 1, 0, HostArea15, ' Searching for '''+
  ClosArea106+''' ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(15, 1, 15, 23, CostArea5);
    ColoSeleUpdateColoSele14(15, 0, #194);
    ColoSeleUpdateColoSele14(15, 24, #193);
    ColoSeleUpdateColoSele14(19, 24, Chr(CostArea7)+ClearStriMess(32, 55)+Chr(CostArea6));
    ColoSeleUpdateColoSele10(20, 24, 74, 24, HostArea15);
    ColoSeleUpdateColoSele16(39, 24, HostArea15, 'Space=Next   Lines');
    Value13 := 0;
    Value14 := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    Value16 := 0;
    Addr3 := nil;
    FindFirst(StriMessGetStriMess38(ClosArea105)+'*.*', 32, SearchRec(Temp20));
    while (DosStatus = 0) and (LastKey = 0) and (Value14 = 0) do
    begin
      if Pos('LISTPACK', Temp21.v) = 0 then
      begin
        Temp22 := Temp21.v;
        Assign(LogCArea20, ClosArea105+Temp21.v);
        SetTextBuf(LogCArea20, SetuArea110Value, 4096);
        {$I-}Reset(LogCArea20);
        if IOResult = 0 then                                          { Check the file operation. }
        begin
          Inc(Value16);
          ColoSeleUpdateColoSele16(21, 24, HostArea15, StriMessGetStriMess(Value16, 2));
          ColoSeleUpdateColoSele14(24, 24, StriMessClearStriMess(Dispatch15, 12));
          WritArea41Ptr := nil;
          LastKey := 0;
          {$I+}while (Byte(Eof(LogCArea20)) = 0) and (KeyReady = 0) and (Value14 = 0) do
          begin
            Inc(WritArea41);
            Inc(Total);
            if Total mod 1000=0 then
            begin
              ColoSeleUpdateColoSele16(58, 24, HostArea15, StriMessGetStriMess(Total, 7));
              ColoSeleUpdateColoSele16(66, 24, HostArea15, StriMessGetStriMess(WritArea41, 7));
            end;
            ReadLn(LogCArea20, LogCArea2Text);                        { Read through the end of the line. }
            SetuArea9 := 0;
            if Length(StriMessGetStriMess29(LogCArea2Text, 1)) <> 0 then
            begin
              if (Value15 <> 0) and (StriMessGetStriMess42(Copy(StriMessGetStriMess29(LogCArea2Text, 1), 1, 12),
  ClosArea106) <> 0) then
              begin
                SetuArea9 := 1;
                while (LogCArea2View[SetuArea9] = 32) and (SetuArea9 < 60) do
                begin
                  Inc(SetuArea9);
                end;
              end
              else if (Value15 = 0) and (Pos(ClosArea106, StriHelpGetStriHelp12(LogCArea2Text)) <> 0) then
              begin
                { Locate the text in the string. }
                SetuArea9 := Pos(ClosArea106, StriHelpGetStriHelp12(LogCArea2Text));
              end;
            end;
            if SetuArea9 <> 0 then
            begin
              Inc(Value13);
              PFields6(Addr2)^[Value13].v := Dispatch15;
              PFields7(Addr2)^.v[Value13].v := WritArea41;
              ColoSeleUpdateColoSele16(2, Value13, CostArea21, StriMessClearStriMess(Dispatch15, 12));
              if SetuArea9 > 61 then
              begin
                LogCArea2Text := Copy(LogCArea2Text, 19, 61);         { Extract the required part of the string. }
                Dec(SetuArea9, 18);
              end
              else
              begin
                LogCArea2Text := Copy(LogCArea2Text, 1, 61);
              end;
              ColoSeleUpdateColoSele16(17, Value13, CostArea22, LogCArea2Text);
              if Value15 <> 0 then
              begin
                WritArea38 := 1;
                while (LogCArea2View[WritArea38] <> 32) and (WritArea38 < 60) do
                begin
                  Inc(WritArea38);
                end;
                ColoSeleUpdateColoSele10(SetuArea9 + 16, Value13, SetuArea9 + 14 + WritArea38, Value13, ModeArea44);
              end
              else
              begin
                ColoSeleUpdateColoSele10(SetuArea9 + 16, Value13, SetuArea9 + 15 + ClosArea106Value, Value13, ModeArea44);
              end;
              if Value13 = 23 then
              begin
                Value14 := 1;
              end;
            end;
          end;
          if KeyReady <> 0 then
          begin
            LastKey := GetDosUti27;                                   { Check the keyboard input. }
            if LastKey = 32 then
            begin
              LastKey := 0;
            end;
          end;
          {$I-}Close(LogCArea20);
          KeysArea22 := IOResult;
        end;
      end;
      FindNext(SearchRec(Temp20));                                    { Continue the directory search. }
    end;
    ColoSeleUpdateColoSele16(39, 24, HostArea15, '          ');
    ColoSeleUpdateColoSele14(58, 24, StriMessGetStriMess(Total, 7));
    ColoSeleUpdateColoSele14(66, 24, '       ');
    ClosArea71 := 1;
    if Value13 = 0 then
    begin
      TermKeysUpdateTermKeys8('No matches', 1);
    end
    else if Value13 = 1 then
    begin
      ReadReseGetReadRese2(ClosArea105+PString(Addr2)^, 0, 0, PFields8(Addr2)^.v);
    end
    else
    begin
      repeat
        DosUti26UpdateDosUti2611('FILETAGG.HLP', '^hTurbo Search^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        { Check the keyboard input. }
        LastKey := DosUti26ClearDosUti26(1, Value13, ClosArea71, CostArea23, 1, 14, 2);
        if LastKey = 13 then
        begin
          if SetuArea7 = 139 then
          begin
            DialogsUpdateMenu;
          end
          else
          begin
            ReadReseGetReadRese2(ClosArea105+PFields9(Addr2)^[ClosArea71], 0, 0, PFields7(Addr2)^.v[ClosArea71].v);
          end;
        end;
      until LastKey = 27;                                             { Check the keyboard input. }
    end;
    ColoSeleUpdateColoSele28;
    FreeMem(Addr2, 391);
    UpdateClosList;
  end;

  {$F+}
  procedure FindFile(InnerArg: Byte);
  begin
    WritArea38 := 0;
    { Start the directory search. }
    FindFirst(ClosArea105+'LISTPACK.*', 32, SearchRec(ModeArea76View));
    if (DosStatus <> 0) and (InnerArg = 0) then
    begin
      Exit;
    end
    else if (DosStatus <> 0) and (InnerArg <> 0) then
    begin
      TermKeysUpdateTermKeys8('Filelists were not packed', 1);
    end
    else
    begin
      ClosArea72 := 1;
      if InnerArg = 0 then
      begin
        ClosArea72 := DialogsGetDialogs11('Unpack filelists ?', 0, 1);
      end;
      if ClosArea72 <> 0 then
      begin
        ChangeClosRe10(ClosArea105);
        if (RunExternalProgram('', SetuArea101+' LISTPACK', 0, 1, 1) <> 0) and (DialogsGetDialogs11('Erase packed file',
  0, 1) <> 0) then
        begin
          SetClosRe10(ClosArea105+ClosArea143Text);
        end;
      end;
    end;
  end;

begin
  if MemAvail<4487 then                                               { Check available heap space. }
  begin
    Exit;
  end;
  repeat
    DosUti26UpdateDosUti2611('FILETAGG.HLP', '^hF Filelist^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    CostArea9 := 84;
    ModeArea27 := 86;
    CostArea10 := 65;
    ModeArea28 := 80;
    ModeArea29 := 85;
    ModeArea30 := 70;
    Temp18 := '^'+StriMessGetStriMess2(ModeArea44);
    Temp19 := '^'+StriMessGetStriMess2(CostArea21);
    WritArea38 := DialogsGetDialogs16('Select filelist action', Dispatch18+'T'+Temp17+'urbo Search', Dispatch18+'V'+
  Temp17+'iew filelist', 'T'+Dispatch18+'a'+Temp17+
'g from list', Dispatch18+'P'+Temp17+'ack filelists', Dispatch18+'U'+Temp17+'npack filelists', Dispatch18+'F'+Temp17+
  'ilemanager', 0, 1);
    case WritArea38 of
      0:
        begin
          Exit;
        end;
      1:
        begin
          FindFile(0);
          ClearSearch;
        end;
      2:
        begin
          FindFile(0);
          ModemEdUpdateModemEd3('Filelists', ClosArea105, '*', 1, LogCArea2);
          if LogCArea2 <> 0 then
          begin
            if SetuArea7 = 139 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              ReadReseGetReadRese2(ClosArea105+LogCArea2Text, 0, 0, 0);
              UpdateClosList;
            end;
          end;
        end;
      3:
        begin
          ClosListUpdateClosList6(Arg);
        end;
      4:
        begin
          WritArea38 := 0;
          { Start the directory search. }
          FindFirst(ClosArea105+'*.*', 32, SearchRec(ModeArea76View));
          while DosStatus = 0 do
          begin
            if Copy(ClosArea143Text, 1, 8)<>'LISTPACK' then
            begin
              Inc(WritArea38);
            end;
            FindNext(SearchRec(ModeArea76View));
          end;
          if WritArea38 = 0 then
          begin
            TermKeysUpdateTermKeys8('No more files to pack', 1);
          end
          else
          begin
            ChangeClosRe10(ClosArea105);
            if RunExternalProgram('', SetuArea100+' LISTPACK', 0, 1, 1) <> 0 then
            begin
            end;
          end;
        end;
      5:
        begin
          FindFile(1);
        end;
      6:
        begin
          KeysArea40 := ClosArea127Text;
          ShellDirectory := FExpand(ClosArea105);
          ChangeClosRes9(1);
          ShellDirectory := KeysArea40;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
    end;
  until LastKey = 27;
  LastKey := 0;
end;

{$F+}
procedure ClosListUpdateClosList9(Arg: Byte);
var
  Value17: Byte;
  Temp23: TByteArray3;
  Num12: Word;
  Idx9: Integer absolute Temp23;
  Value18: Byte absolute Temp23;
  Num13: Word absolute Temp23;
  Idx10: Integer absolute Num12;
  {$F+}
  function ClearList(var InnerArg: OpenString): Byte;
  var
    Temp24: TByteArray261;
    Value19: Byte;
    Temp25: TByteArray1;
    Value20: Byte absolute Temp24;
    Temp26: TItems18 absolute Temp24;
  begin
    ClearList := 0;
    FillChar(Value20, 260, 0);                                        { Initialise the work area. }
    Value19 := 0;
    if TermKeysSetReset3('MAGIC.TXT') <> 0 then
    begin
      {$I+}while (Value19 < 20) and (Byte(Eof(LogCArea20)) = 0) do
      begin
        ReadLn(LogCArea20, LogCArea2Text);
        if (LogCArea2 <> 0) and (CostArea8 <> 37) then
        begin
          Inc(Value19);
          { Extract the required part of the string. }
          Temp26[Value19] := Copy(StriMessGetStriMess29(LogCArea2Text, 1), 1, 12);
        end;
      end;
      Close(LogCArea20);
      WriteMemory(CentreCol + 20, 3, CentreCol + 35, Value19 + 4, CostArea20, CostArea21, 1, 0, HostArea15,
  ' Magic list ');
      ColoSeleUpdateColoSele16(3, Value19 + 1, CostArea20, #180' E Edit '#195);
      ColoSeleUpdateColoSele10(4, Value19 + 1, 11, Value19 + 1, HostArea15);
      CostArea99 := CostArea21;
      for WritArea38 := 1 to Value19 do
      begin
        ColoSeleUpdateColoSele14(2, WritArea38Value, Temp26[WritArea38]);
      end;
      ProtArea3 := 1;
      ModeArea4 := 1;
      ModeArea40Count := 6619205;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, Value19, ProtArea3, CostArea23, 1, 14, 0);
      if LastKey = 13 then
      begin
        ClearList := 1;
        InnerArg := Temp26[ProtArea3];
      end
      else if (LastKey = 69) or (LastKey = 101) then
      begin
        ReportDialogsEditor(KeysArea30Text+'MAGIC.TXT');
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
      ColoSeleUpdateColoSele28;
    end
    else if DialogsGetDialogs11('Create MAGIC.TXT in utility path', 0, 1) <> 0 then
    begin
      ReportDialogsEditor(KeysArea30Text+'MAGIC.TXT');
    end;
  end;

  {$F+}
  procedure ClosListUpdateClosList8;
  var
    Idx11: Integer;
    Num2: Word;
    Idx: Integer absolute Num2;
    {$F+}
    procedure ClearMenu(var cC; var Num5);
    var
      Temp27: TByteArray16;
    begin
      Temp27 := TByteArray16(cC);
      TByteArray16(cC) := TByteArray16(Num5);
      TByteArray16(Num5) := Temp27;
    end;

  begin
    for Idx11 := 2 to ClosArea89 do
    begin
      for Idx := ClosArea89 downto Idx11 do
      begin
        if ClosArea88View[Num2 - 1]>ClosArea88View[Num2] then
        begin
          ClearMenu(ClosArea88View3[Num2].v, ClosArea88View3[Num2 - 1].v);
        end;
      end;
    end;
  end;

begin
  Value17 := WritArea59;
  WritArea59 := 0;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Tag menu ');
  ColoSeleUpdateColoSele22;
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(19, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(34, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(49, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(64, 0, Chr(CostArea3));
  for Idx9 := 1 to 23 do
  begin
    ColoSeleUpdateColoSele14(19, Value18, Chr(CostArea5)+'              '+Chr(CostArea5)+'              '+Chr(CostArea5)+
  '              '+Chr(CostArea5));
  end;
  ColoSeleUpdateColoSele14(19, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele14(34, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele14(49, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele14(64, 24, Chr(CostArea4));
  ColoSeleUpdateColoSele16(2, 0, HostArea15, Chr(ModeArea6)+' Tag options '+Chr(ModeArea5));
  ColoSeleUpdateColoSele9(2, 0, CostArea20);
  ColoSeleUpdateColoSele9(16, 0, CostArea20);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'A Edit tagfile');
  ColoSeleUpdateColoSele14(2, 2, 'C Clear All');
  ColoSeleUpdateColoSele14(2, 3, 'D Delete ('+Chr(ClosArea99)+')');
  ColoSeleUpdateColoSele14(2, 4, 'L Load tagfile');
  ColoSeleUpdateColoSele14(2, 5, 'S Save tagfile');
  ColoSeleUpdateColoSele14(2, 6, 'E Edit entry');
  ColoSeleUpdateColoSele14(2, 7, 'I Import dir');
  ColoSeleUpdateColoSele14(2, 8, 'F Filelists');
  ColoSeleUpdateColoSele14(2, 10, 'M Magic G GenTag');
  ColoSeleUpdateColoSele14(2, 11, 'B Sort  U Untag');
  ColoSeleUpdateColoSele10(2, 1, 2, 11, ModeArea44);
  ColoSeleUpdateColoSele10(10, 10, 10, 11, ModeArea44);
  ColoSeleUpdateColoSele14(2, 12, 'Del Remove entry');
  ColoSeleUpdateColoSele10(2, 12, 4, 12, ModeArea44);
  ColoSeleUpdateColoSele14(2, 15, 'Space');
  ColoSeleUpdateColoSele10(2, 15, 6, 15, ModeArea44);
  ColoSeleUpdateColoSele14(2, 17, 'Return');
  ColoSeleUpdateColoSele10(2, 17, 7, 17, ModeArea44);
  if Arg <> 0 then
  begin
    ColoSeleUpdateColoSele14(2, 14, Chr(ClosArea99)+'=Request');
    ColoSeleUpdateColoSele9(2, 14, ModeArea44);
    ColoSeleUpdateColoSele14(2, 16, 'Toggle request');
    ColoSeleUpdateColoSele14(2, 18, 'Accept request');
    ColoSeleUpdateColoSele14(2, 19, '+-* Toggle All');
    ColoSeleUpdateColoSele10(2, 19, 4, 19, ModeArea44);
    ColoSeleUpdateColoSele14(2, 20, 'Esc to abort');
  end
  else
  begin
    ColoSeleUpdateColoSele14(2, 14, Chr(ClosArea99)+'=Sent');
    ColoSeleUpdateColoSele10(2, 14, 2, 14, ModeArea44);
    ColoSeleUpdateColoSele14(2, 16, 'Send name+Space');
    ColoSeleUpdateColoSele14(2, 18, 'Send name+Return');
    ColoSeleUpdateColoSele14(2, 19, '+ Tag+13 - Tag+32');
    ColoSeleUpdateColoSele9(2, 19, ModeArea44);
    ColoSeleUpdateColoSele9(11, 19, ModeArea44);
    ColoSeleUpdateColoSele14(2, 20, 'Esc to exit');
  end;
  ColoSeleUpdateColoSele10(2, 20, 4, 20, ModeArea44);
  ColoSeleUpdateColoSele14(2, 21, 'Tagged files');
  ColoSeleUpdateColoSele14(2, 22, 'Tagged from:');
  UpdateClosList;
  DosUti26UpdateDosUti2610;
  repeat
    if ClosArea65 <> 0 then
    begin
      Num13 := (ClosArea90Index - 21) div 15 * 23;
      Num13 := ClosArea92View[Num13 + ClosArea92Word].v;
      if (Num13 = 0) or (Idx9 > LogCArea3Index) then
      begin
        LogCArea2 := 0;
      end
      else
      begin
        { Extract the required part of the string. }
        LogCArea2Text := Copy(PFields10(PbFiArea8View[Num13])^.v, 1, 16);
      end;
      ColoSeleUpdateColoSele16(2, 23, CostArea22, StriMessClearStriMess(LogCArea2Text, 16));
    end;
    for Idx9 := 0 to 11 do
    begin
      ColoSeleUpdateColoSele9(ClosArea90Word + Num13, ClosArea92Value, CostArea23);
    end;
    MoveCursor(ClosArea90, ClosArea92Value);
    LastKey := DosUti26GetDosUti2619(GetDosUti27);
    DosUti26UpdateDosUti2611('FILETAGG.HLP', '^hTag menu^n');
    for Idx9 := 0 to 11 do
    begin
      ColoSeleUpdateColoSele9(ClosArea90Word + Num13, ClosArea92Value, CostArea22);
    end;
    case LastKey of                                                   { Check the keyboard input. }
      315:
        begin
          SetupIntlUpdateSetupIntl9;
        end;
      328:
        begin
          Dec(ClosArea92Word);
          if ClosArea92Index < 1 then
          begin
            ClosArea92Word := 23;
          end;
        end;
      336:
        begin
          Inc(ClosArea92Word);
          if ClosArea92Index > 23 then
          begin
            ClosArea92Word := 1;
          end;
        end;
      327:
        begin
          if ClosArea92Word = 1 then
          begin
            ClosArea90Word := 21;
          end
          else
          begin
            ClosArea92Word := 1;
          end;
        end;
      335:
        begin
          if ClosArea92Word = 23 then
          begin
            ClosArea90Word := 66;
          end
          else
          begin
            ClosArea92Word := 23;
          end;
        end;
      329:
        begin
          Dec(ClosArea92Word, 5);
          if ClosArea92Index < 1 then
          begin
            ClosArea92Word := 1;
          end;
        end;
      337:
        begin
          Inc(ClosArea92Word, 5);
          if ClosArea92Index > 23 then
          begin
            ClosArea92Word := 23;
          end;
        end;
      331:
        begin
          Dec(ClosArea90Word, 15);
          if ClosArea90Index < 21 then
          begin
            ClosArea90Word := 66;
          end;
        end;
      333:
        begin
          Inc(ClosArea90Word, 15);
          if ClosArea90Index > 66 then
          begin
            ClosArea90Word := 21;
          end;
        end;
      13, 32:
        begin
          if (Arg = 0) or (LastKey = 32) then                         { Check the keyboard input. }
          begin
            Num13 := (ClosArea90Index - 21) div 15 * 23;
            if ClosArea88View3[Num13 + ClosArea92Word].v <> 0 then
            begin
              if Arg = 0 then
              begin
                if LastKey = 13 then
                begin
                  WritReseUpdateDial(ClosArea88View[Num13 + ClosArea92Word]+#13, 0);
                end
                else
                begin
                  WritReseUpdateDial(ClosArea88View[Num13 + ClosArea92Word]+' ', 0);
                end;
                ClosArea91View[Num13 + ClosArea92Word].v := 1;
              end
              else
              begin
                ClosArea91View2[Num13 + ClosArea92Word].v := ClosArea91View[Num13 + ClosArea92Word].v = 0;
              end;
              CostArea99 := ModeArea44;
              if ClosArea91View[Num13 + ClosArea92Word].v <> 0 then
              begin
                ColoSeleUpdateColoSele14(ClosArea90Word - 1, ClosArea92Value, Chr(ClosArea99));
              end
              else
              begin
                ColoSeleUpdateColoSele14(ClosArea90Word - 1, ClosArea92Value, ' ');
              end;
            end;
            if ClosArea101 <> 0 then
            begin
              Inc(ClosArea92Word);
              if ClosArea92Index > 23 then
              begin
                ClosArea92Word := 1;
                Inc(ClosArea90Word, 15);
                if ClosArea90Index > 66 then
                begin
                  ClosArea90Word := 21;
                end;
              end;
            end;
          end;
        end;
      85:
        begin
          Num13 := (ClosArea90Index - 21) div 15 * 23;
          ClosArea91View[Num13 + ClosArea92Word].v := 0;
          CostArea99 := ModeArea44;
          ColoSeleUpdateColoSele14(ClosArea90Word - 1, ClosArea92Value, ' ');
        end;
      67:
        begin
          ClosArea89 := 0;
          FillChar(ClosArea89, 1477, 0);                              { Initialise the work area. }
          UpdateClosList;
        end;
      42, 43, 45:
        begin
          if Arg <> 0 then
          begin
            case LastKey of
              42:
                begin
                  for Idx9 := 1 to ClosArea89 do
                  begin
                    ClosArea91View2[Num13].v := ClosArea91View[Num13].v = 0;
                  end;
                end;
              43:
                begin
                  for Idx9 := 1 to ClosArea89 do
                  begin
                    ClosArea91View[Num13].v := 1;
                  end;
                end;
              45:
                begin
                  for Idx9 := 1 to ClosArea89 do
                  begin
                    ClosArea91View[Num13].v := 0;
                  end;
                end;
            end;
            UpdateClosList;
          end
          else if LastKey <> 42 then
          begin
            TermKeysUpdateTermKeys7('  ');
            for Idx9 := 1 to ClosArea89 do
            begin
              ColoSeleUpdateColoSele14(3, 2, StriMessGetStriMess(Idx9, 2));
              if LastKey = 43 then                                    { Check the keyboard input. }
              begin
                WritReseUpdateDial(ClosArea88View[Num13]+#13, 0);
              end
              else
              begin
                WritReseUpdateDial(ClosArea88View[Num13]+' ', 0);
              end;
              ClosArea91View[Num13].v := 1;
              UpdateDosUti28(10);
              if KeyReady <> 0 then
              begin
                Num13 := ClosArea89;
              end;
            end;
            ColoSeleUpdateColoSele28;
            UpdateClosList;
            DosUti26UpdateDosUti2610;
          end;
        end;
      66:
        begin
          ClosListUpdateClosList8;
          UpdateClosList;
        end;
      68:
        begin
          for Idx9 := 92 downto 1 do
          begin
            if ClosArea91View[Num13].v <> 0 then
            begin
              for Idx10 := Idx9 to 91 do
              begin
                ClosArea88View4[Num12] := ClosArea88View4[Num12 + 1];
              end;
              FillChar(ClosArea93Value, 16, 0);                       { Initialise the work area. }
              Dec(ClosArea89);
            end;
          end;
          if ClosArea92Word = 1 then
          begin
            ClosArea90Word := 21;
          end
          else
          begin
            ClosArea92Word := 1;
          end;
          UpdateClosList;
        end;
      69:
        begin
          Num13 := (ClosArea90Index - 21) div 15 * 23;
          if Idx9 + ClosArea92Index > ClosArea89 then
          begin
            if TermKeysGetTermKeys18(ClosArea88View3[ClosArea89 + 1].v, 'Edit entry', 1) <> 0 then
            begin
              Inc(ClosArea89);
              ClosArea91View[ClosArea89].v := Arg;
            end;
          end
          else
          begin
            if TermKeysGetTermKeys18(ClosArea88View3[Num13 + ClosArea92Word].v, 'Edit entry', 1) <> 0 then
            begin
            end;
            ClosArea91View[Num13 + ClosArea92Word].v := Arg;
          end;
          UpdateClosList;
        end;
      77:
        begin
          if ClosArea89 >= 92 then
          begin
            TermKeysUpdateTermKeys8('Menu is full', 1);
          end
          else
          begin
            if ClearList(ClosArea88View2[ClosArea89 + 1].v) <> 0 then
            begin
              Inc(ClosArea89);
              ClosArea91View[ClosArea89].v := Arg;
            end;
            UpdateClosList;
          end;
        end;
      83:
        begin
          if (SendAreaIndex > 0) and (PFields11(PbFiArea8View[SendArea])^.v <> 0) then
          begin
            LogCArea2Text := PbFiArea19+PFields12(PbFiArea8View[SendArea])^.v+'.NOT';
          end
          else
          begin
            LogCArea2Text := KeysArea30Text+'TERMINAT.TAG';
          end;
          if TermKeysGetTermKeys18(LogCArea2, ' Tag filename ', 0) <> 0 then
          begin
            Assign(LogCArea20, LogCArea2Text);                        { Associate the file with its DOS name. }
            {$I-}Reset(LogCArea20);
            KeysArea22 := IOResult;
            ClosArea71 := 0;
            if KeysArea22 <> 0 then
            begin
              Rewrite(LogCArea20);
              KeysArea22 := IOResult;
            end
            else
            begin
              KeysArea22 := 99;
              ClosArea71 := DialogsGetDialogs13('File exists, select action', 'Append', 'Overwrite', 'Cancel', 3, 1);
              if ClosArea71 < 3 then
              begin
                if ClosArea71 = 1 then
                begin
                  Append(LogCArea20);                                 { Position at the end of the text file. }
                end
                else
                begin
                  Rewrite(LogCArea20);
                end;
                KeysArea22 := IOResult;
              end;
            end;
            if KeysArea22 = 0 then
            begin
              for Idx9 := 1 to ClosArea89 do
              begin
                {$I+}WriteLn(LogCArea20, ClosArea88View[Num13]);
              end;
              Close(LogCArea20);                                      { Release the file handle. }
            end
            else if KeysArea22 <> 99 then
            begin
              TermKeysUpdateTermKeys8('Could not write tagfile', 1);
            end;
          end;
        end;
      286, 65:
        begin
          if (SendAreaIndex > 0) and (PFields11(PbFiArea8View[SendArea])^.v <> 0) then
          begin
            LogCArea2Text := PbFiArea19+PFields12(PbFiArea8View[SendArea])^.v+'.NOT';
          end
          else
          begin
            LogCArea2Text := KeysArea30Text+'TERMINAT.TAG';
          end;
          if (TermKeysGetTermKeys18(LogCArea2, ' Tag filename ', 0) <> 0) and (ReportDialogsEditor(LogCArea2Text) <> 0)
  then
          begin
            UpdateClosList;
          end;
        end;
      76:
        begin
          if (SendAreaIndex > 0) and (PFields11(PbFiArea8View[SendArea])^.v <> 0) then
          begin
            LogCArea2Text := PbFiArea19+PFields12(PbFiArea8View[SendArea])^.v+'.NOT';
          end
          else
          begin
            LogCArea2Text := KeysArea30Text+'TERMINAT.TAG';
          end;
          if TermKeysGetTermKeys18(LogCArea2, ' Tag filename ', 0) <> 0 then
          begin
            Assign(LogCArea20, LogCArea2Text);                        { Associate the file with its DOS name. }
            {$I-}Reset(LogCArea20);
            if IOResult = 0 then
            begin
              {$I+}while (Byte(Eof(LogCArea20)) = 0) and (ClosArea89 < 92) do
              begin
                ReadLn(LogCArea20, LogCArea2Text);
                if (LogCArea2 <> 0) and (CostArea8 > 32) and not (CostArea8 in [37, 59]) then
                begin
                  Inc(ClosArea89);
                  Num13 := 1;
                  while (LogCArea2View[Num13] <> 32) and (ClosArea88View3[ClosArea89].v < 12) and (
LogCArea2 >= Idx9) do
                  begin
                    ClosArea88View2[ClosArea89].v := ClosArea88View[ClosArea89]+Chr(
LogCArea2View[Num13]);
                    Inc(Num13);
                  end;
                end;
              end;
              Close(LogCArea20);                                      { Release the file handle. }
              UpdateClosList;
            end
            else
            begin
              TermKeysUpdateTermKeys8('Could not read tagfile', 1);
            end;
          end;
        end;
      339:
        begin
          if ClosArea89 > 0 then
          begin
            Num13 := (ClosArea90Index - 21) div 15 * 23 + ClosArea92Index;
            if ClosArea88View3[Num13].v <> 0 then
            begin
              for Idx10 := Idx9 to ClosArea89 - 1 do
              begin
                ClosArea88View4[Num12] := ClosArea88View4[Num12 + 1];
              end;
              ClosArea88View3[ClosArea89].v := 0;
              ClosArea91View[ClosArea89].v := 0;
              ClosArea92View[ClosArea89].v := 0;
              Dec(ClosArea89);
              UpdateClosList;
            end;
          end;
        end;
      73:
        begin
          LogCArea2Text := SetuArea83Text+'*.*';
          CostArea := 1;
          Num12 := TermKeysGetTermKeys17(LogCArea2, 'Enter path+filename, wildcards allowed (*,?)', 70, AllCharsView);
          CostArea := 0;
          if Num12 <> 27 then
          begin
            if (LogCArea2 = 0) or (LogCArea2View[LogCArea2] in [58, 92]) then
            begin
              LogCArea2Text := LogCArea2Text+'*.*';
            end;
            { Start the directory search. }
            FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
            if DosStatus = 0 then
            begin
              while (DosStatus = 0) and (ClosArea89 < 92) do
              begin
                Inc(ClosArea89);
                ClosArea88View2[ClosArea89].v := ClosArea143Text;
                ClosArea91View[ClosArea89].v := 0;
                FindNext(SearchRec(ModeArea76View));
              end;
            end
            else
            begin
              TermKeysUpdateTermKeys8(FormatDialogsError(DosStatus), 1);
            end;
            UpdateClosList;
          end;
        end;
      71:
        begin
          CostArea := 1;
          Num12 := TermKeysGetTermKeys17(ClosArea121Value, 'Tagfile generator', 40, AllCharsView-ModemCharsView);
          CostArea := 0;
          if Num12 = 13 then
          begin
            RunExternalProgram(ClosArea121, '', 1, 0, 1);
          end;
        end;
      70:
        begin
          ClosListUpdateClosList7(Arg);
          UpdateClosList;
        end;
    end;
  { Check the keyboard input. }
  until (LastKey = 27) or (LastKey = 301) or (Arg <> 0) and (LastKey = 13);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele21;
  WritArea59 := Value17;
end;

end.
