{ Modem setup / modem data editor. }
{$G+,A+}
unit ModemEd;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermScr, CounCode, TermKeys, ClosRes9, ClosRe10, AsynPro6,
  DosUti26, ColoSele, DosUti28, WritRese, AsynProf, DosUti27, TimeSlic, MousAsse, StriMess, OpCrt;
type
  TItem = record v: TStr12; x: array[1..4] of Byte end;
  TItems = array[0..3822] of TItem;
  TFields = record x: array[1..1] of Byte; v: TItems end;
  TItem2 = record v: Longint; x: array[1..13] of Byte end;
  TItems2 = array[0..3821] of TItem2;
  TFields2 = record x: array[1..14] of Byte; v: TItems2 end;
  TItems3 = array[0..3822] of TStr16;
  TFields3 = record x: array[1..1] of Byte; v: TItems3 end;
  TItems4 = array[0..3822] of TByteArray17;
  TFields4 = record x: array[1..1] of Byte; v: TItems4 end;
  TItems5 = array[0..16249] of Longint;
  TItem3 = record v: Byte; x: array[1..55] of Byte end;
  TItems6 = array[0..1159] of TItem3;
  TItems7 = array[0..64999] of Byte;
  TItems8 = array[0..1159] of TStr55;
  TItem4 = record v: Word; x: array[1..2] of Byte end;
  TItems9 = array[0..16249] of TItem4;
  TItems10 = array[0..32499] of Word;
  TItem5 = record v: Longint; x: array[1..52] of Byte end;
  TItems11 = array[0..1159] of TItem5;
  TItem6 = record v: Byte; x: array[1..38] of Byte end;
  TItems12 = array[0..1665] of TItem6;
  TItems13 = array[0..1665] of TStr38;
  TItems14 = array[0..1249] of TStr51;
  TItem7 = record v: TStr15; x: array[1..36] of Byte end;
  TItems15 = array[0..1249] of TItem7;
  TItem8 = record v: TStr35; x: array[1..16] of Byte end;
  TItems16 = array[0..1249] of TItem8;
  TItem9 = record v: Byte; x: array[1..70] of Byte end;
  TItems17 = array[1..915] of TItem9;
  TFields5 = record x: array[1..1] of Byte; v: TItems17 end;
  PFields = ^TFields5;
  TItem10 = record v: Longint; x: array[1..67] of Byte end;
  TItems18 = array[1..914] of TItem10;
  TFields6 = record x: array[1..67] of Byte; v: TItems18 end;
  PFields2 = ^TFields6;
  PFields3 = ^TItems17;
  TItems19 = array[1..915] of TStr70;
  TFields7 = record x: array[1..1] of Byte; v: TItems19 end;
  PFields4 = ^TFields7;
  TItem11 = record v: TStr65; x: array[1..5] of Byte end;
  TItems20 = array[1..915] of TItem11;
  TFields8 = record x: array[1..1] of Byte; v: TItems20 end;
  PFields5 = ^TFields8;
  PByte = ^Byte;
  TFields9 = record x: array[1..2] of Byte; v: TItems17 end;
  PFields6 = ^TFields9;
  TItem12 = record v: Pointer; x: array[1..67] of Byte end;
  TItems21 = array[1..914] of TItem12;
  TFields10 = record x: array[1..67] of Byte; v: TItems21 end;
  PFields7 = ^TFields10;
  TItems22 = array[1..915] of TByteArray71;
  PFields8 = ^TItems22;
  TFields11 = record x: array[1..1349] of Byte; v: Byte end;
  PFields9 = ^TFields11;
  TItem13 = record v: Boolean; x: array[1..70] of Byte end;
  TItems23 = array[1..915] of TItem13;
  PFields10 = ^TItems23;
  TItem14 = record v: Byte; x: array[1..1] of Byte end;
  TItems24 = array[0..32499] of TItem14;
  TItem15 = record v: Byte; x: array[1..262] of Byte end;
  TItems25 = array[0..246] of TItem15;
  TItem16 = record v: String; x: array[1..7] of Byte end;
  TItems26 = array[0..246] of TItem16;
  PFields11 = ^TItems7;
  TItem17 = record v: TByteArray8; x: array[1..213] of Byte end;
  TItems27 = array[0..293] of TItem17;
  TItems28 = array[0..293] of TStr220;
  TItem18 = record v: Byte; x: array[1..220] of Byte end;
  TItems29 = array[0..293] of TItem18;
  TItems30 = array[0..1381] of TStr46;
  TItems31 = array[0..1014] of TStr63;
  TItem19 = record v: TStr50; x: array[1..13] of Byte end;
  TItems32 = array[0..1014] of TItem19;
  TItem20 = record v: Byte; x: array[1..46] of Byte end;
  TItems33 = array[0..1381] of TItem20;
  TItems34 = array[0..801] of TStr80;
  TItem21 = record v: Boolean; x: array[1..46] of Byte end;
  TItems35 = array[0..1381] of TItem21;
  TItem22 = record v: TStr45; x: array[1..1] of Byte end;
  TItems36 = array[0..1381] of TItem22;
var
  WritArea38Value: Byte absolute WritArea38;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea143Text: String absolute ClosArea143;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  SetuArea13Ptr: Pointer absolute SetuArea13;
  HighBaudRatesCount: Longint absolute HighBaudRates;
  ConnectRatesCount: Longint absolute ConnectRates;
  ModeArea37Value: Byte absolute ModeArea37;
  ModeArea38Value: Byte absolute ModeArea38;
  WritArea47Value: Byte absolute WritArea47;
  ConfigCharsView: TSet32 absolute ConfigChars;
  WritArea38Index: Integer absolute WritArea38;
  ModeArea8Value: Byte absolute ModeArea8;
  PbSeArea21Value: Byte absolute PbSeArea21;
  ModeArea40Count: Longint absolute ModeArea40;
  AllCharsView: TSet32 absolute AllChars;
  LogCArea2Text: String absolute LogCArea2;
  ClosArea51Ptr: Pointer absolute ClosArea51;
  DownAreaValue: Byte absolute DownArea;
  DownAreaPtr: Pointer absolute DownArea;
  ModemCharsView: TSet32 absolute ModemChars;
  KeysArea30Text: String absolute KeysArea30;
  DownArea21Word: Word absolute DownArea21;
  DownArea21Value: Byte absolute DownArea21;
  SetuArea9Value: Byte absolute SetuArea9;
  MainArea8Word: Word absolute MainArea8;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  BaudRatesPtr: Pointer absolute BaudRates;
  WritArea75Ptr: Pointer absolute WritArea75;
  SetuArea15Word: Word absolute SetuArea15;
  BaudRatesView: TItems5 absolute BaudRates;
  ModeArea46View2: TItems6 absolute ModeArea46;
  ModeArea16View: TItems7 absolute ModeArea16;
  ModeArea46View: TItems8 absolute ModeArea46;
  ModeArea26View: TItems7 absolute ModeArea26;
  HostArea26View: TItems9 absolute HostArea26;
  ModeArea39View: TItems10 absolute ModeArea39;
  ModeArea45View: TItems6 absolute ModeArea45;
  PbSeArea21View: TItems11 absolute PbSeArea21;
  ModeArea47View: TItems6 absolute ModeArea47;
  ModeArea48View: TItems6 absolute ModeArea48;
  ModeArea49View: TItems6 absolute ModeArea49;
  CostArea24View: TItems12 absolute CostArea24;
  ModeArea68View: TItems12 absolute ModeArea68;
  ModeArea69View: TItems13 absolute ModeArea69;
  ModeArea52View: TItems14 absolute ModeArea52;
  ModeArea51View: TItems14 absolute ModeArea51;
  ModeArea51View2: TItems15 absolute ModeArea51;
  ModeArea52View2: TItems16 absolute ModeArea52;
  ModeArea55View: TItems14 absolute ModeArea55;
  ModeArea54View: TItems14 absolute ModeArea54;
  ModeArea54View2: TItems15 absolute ModeArea54;
  ModeArea55View2: TItems16 absolute ModeArea55;
  ProtArea34View: TItems24 absolute ProtArea34;
  ProtArea11View: TItems25 absolute ProtArea11;
  ProtArea35View: TItems24 absolute ProtArea35;
  ModeArea60View: TItems25 absolute ModeArea60;
  ProtArea8View: TItems26 absolute ProtArea8;
  ProtArea9View: TItems26 absolute ProtArea9;
  ModeArea71View: TItems27 absolute ModeArea71;
  CostArea46View: TItems28 absolute CostArea46;
  CostArea51View: TItems28 absolute CostArea51;
  ModeArea71View2: TItems29 absolute ModeArea71;
  DownArea40View: TItems30 absolute DownArea40;
  ModeArea50View: TItems31 absolute ModeArea50;
  PhonArea36View: TItems31 absolute PhonArea36;
  PhonArea36View2: TItems32 absolute PhonArea36;
  ModeArea72View: TItems33 absolute ModeArea72;
  ModeArea73View: TItems30 absolute ModeArea73;
  ModeArea15View: TItems34 absolute ModeArea15;
  ModeArea72View2: TItems35 absolute ModeArea72;
  ModeArea73View2: TItems36 absolute ModeArea73;
  ModeArea73View3: TItems33 absolute ModeArea73;
procedure ModemEdUpdateModemEd3(Arg: TStr12; Arg2: TStr128; Arg3: TStr8; Arg4: Byte; var Arg5);
procedure ModemEdUpdateModemEd8(var Arg5);
procedure ModemEdUpdateModemEd9(var Arg5);
procedure ModemEdUpdateModemEd10(Arg4: Byte; var Arg5);
procedure ModemEdUpdateSetup(Arg4: Word; var Arg5);
procedure ModemEdUpdateModemEd11(Arg4: Word; var Arg5);
procedure ModemEdUpdateSelect2(Arg3: Word; var Arg6; Arg5: Byte);
procedure ModemEdUpdateModemEd12(Arg4: Word; var Arg5);
procedure ModemEdUpdateModemEd13(Arg4: Word; var Arg5);
procedure ModemEdUpdateModemEd14(Arg3: Word; var Arg6; Arg5: Byte);
procedure ModemEdUpdateBaud;
procedure ModemEdUpdateTerminal(var Arg5);
procedure ModemEdUpdateModemEd15(var Arg5);
procedure ModemEdUpdateDial(var Arg5);
procedure ModemEdUpdateDial2(var Arg5);
function GetModemEd: Word;
function ModemEdGetModemEd(var Arg3; Arg6: TStr40; Arg5: Byte): Word;
procedure ModemEdUpdateMemory;
procedure ModemEdUpdateSelect3(var Arg5);
function ModemEdGetModemEd2(Arg5: Byte): String;
procedure ModemEdUpdateDownload(var Arg5);
function ModemEdGetSend(var Arg6; Arg5: Byte): Word;
procedure FindSetup;
implementation

{$F+}
procedure ModemEdUpdateModemEd3(Arg: TStr12; Arg2: TStr128; Arg3: TStr8; Arg4: Byte; var Arg5);
var
  Temp: TByteArray850;
  Temp2: TByteArray18;
  Temp3: TStr9;
  Value: Byte;
  Value2: Byte;
  Num: Word;
  Num2: Word;
  Value3: Byte;
  Temp4: TByteArray3;
  Num3: Word;
  Temp5: TStr8 absolute Temp3;
  Value4: Byte absolute Temp;
  Temp6: TStr12 absolute Temp;
  Temp7: TFields absolute Temp2;
  Temp8: TFields2 absolute Temp2;
  Idx: Integer absolute Temp4;
  Idx2: Integer absolute Num3;
  Temp9: TFields3 absolute Temp2;
  Temp10: TByteArray17 absolute Temp2;
  Temp11: TFields4 absolute Temp2;
  Value5: Byte absolute Num2;
  Idx3: Integer absolute Num;
  TextBuf: String absolute Temp;
  Idx4: Integer absolute Num2;
  Total: Longint absolute Num2;
  {$F+}
  procedure UpdateModemEd;
  begin
    ColoSeleUpdateColoSele10(1, Value5, 14, Value5, CostArea23);
  end;

  {$F+}
  procedure ModemEdUpdateModemEd;
  begin
    if Value2 <= Value then
    begin
      for WritArea38 := 1 to Value2 do
      begin
        ColoSeleUpdateColoSele14(1, WritArea38Value, ' '+StriMessClearStriMess(Temp9.v[WritArea38], 13));
      end;
    end
    else
    begin
      for WritArea38 := 1 to Value do
      begin
        if Value2>=Longint(Idx3 - Idx4) + WritArea38 then
        begin
          ColoSeleUpdateColoSele14(1, WritArea38Value, ' '+StriMessClearStriMess(Temp9.v[Word(Longint(Idx3 - Idx4) +
  WritArea38)], 13));
        end
        else
        begin
          ColoSeleUpdateColoSele12(1, WritArea38Value, 14, WritArea38Value, CostArea22, 32);
        end;
      end;
    end;
  end;

  {$F+}
  procedure ModemEdUpdateModemEd2;
  begin
    if Idx4 > 1 then
    begin
      Dec(Num2);
      Dec(Num);
      UpdateModemEd;
    end
    else if Idx3 > 1 then
    begin
      ColoSeleUpdateColoSele33(2, 1, 1, 14, ScreenRows - 5, 1, CostArea21);
      Dec(Num);
      ColoSeleUpdateColoSele14(1, Value5, ' '+StriMessClearStriMess(Temp9.v[Num], 13));
      UpdateModemEd;
    end
    else
    begin
      Num2 := Value;
      Num := Value2;
      ModemEdUpdateModemEd;
    end;
  end;

  {$F+}
  procedure ClearName;
  begin
    if Value2 > Idx3 then
    begin
      if Value > Idx4 then
      begin
        Inc(Num2);
        Inc(Num);
        UpdateModemEd;
      end
      else
      begin
        ColoSeleUpdateColoSele33(1, 1, 1, 14, ScreenRows - 5, 1, CostArea21);
        Inc(Num);
        ColoSeleUpdateColoSele14(1, Value5, ' '+StriMessClearStriMess(Temp9.v[Num], 13));
        UpdateModemEd;
      end;
    end
    else
    begin
      Total := 65537;
      ModemEdUpdateModemEd;
    end;
  end;

begin
  Temp5 := String(Arg5);
  FillChar(Value4, 850, 0);                                           { Initialise the work area. }
  Temp6 := '<-New-name->';
  Value2 := 1;
  FindFirst(StriMessGetStriMess38(Arg2)+'*.'+Arg3, 32, SearchRec(ModeArea76View));
  while (DosStatus = 0) and (Value2 < 50) do
  begin
    Inc(Value2);
    Temp7.v[Value2].v := ClosArea143Text;
    Temp8.v[Value2].v := ClosArea142;
    FindNext(SearchRec(ModeArea76View));
  end;
  if SetuArea76 <> 0 then
  begin
    for Idx := 3 to Value2 do
    begin
      for Idx2 := Value2 downto Idx do
      begin
        if Temp9.v[Num3 - 1]>Temp9.v[Num3] then
        begin
          Temp10 := Temp11.v[Num3];
          Temp11.v[Num3] := Temp11.v[Num3 - 1];
          Temp11.v[Num3 - 1] := Temp10;
        end;
      end;
    end;
  end
  else
  begin
    for Idx := 3 to Value2 do
    begin
      for Idx2 := Value2 downto Idx do
      begin
        if Temp8.v[Num3 - 1].v<Temp8.v[Num3].v then
        begin
          Temp10 := Temp11.v[Num3];
          Temp11.v[Num3] := Temp11.v[Num3 - 1];
          Temp11.v[Num3 - 1] := Temp10;
        end;
      end;
    end;
  end;
  Value := ScreenRows - 5;                                            { Allow for the current screen height. }
  if Value2 < Value then
  begin
    Value := Value2;
  end;
  if Arg3='KDB' then
  begin
    WritArea38 := 2;
  end
  else
  begin
    WritArea38 := 1;
  end;
  if FileArea45 <> 0 then
  begin
    Value3 := 2;
  end
  else
  begin
    Value3 := ScreenCols - 17;                                        { Allow for the width of the current screen. }
  end;
  ColoSeleUpdateColoSele30;
  WriteMemory(Value3, 2, Value3 + 15, Value + 3, CostArea20, CostArea21, 1, WritArea38Value, HostArea15, ' '+Arg+' ');
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele16(10, Value + 1, CostArea20, #180'DEL'#195);
  ColoSeleUpdateColoSele10(11, Value + 1, 13, Value + 1, HostArea15);
  CostArea99 := CostArea21;
  if Value2 > 1 then
  begin
    Num := 2;
  end
  else
  begin
    Num := 1;
  end;
  Num2 := Num;
  ModemEdUpdateModemEd;
  repeat
    UpdateModemEd;
    MoveCursor(2, Value5);                                            { Position the cursor in the window. }
    if ConnArea <> 0 then
    begin
      UpdateMousAsse;
    end;
    while MousAsseGetMousAsse2 = 0 do
    begin
      if (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
      begin
        TermScrUpdateTermScr7(1, 1);
      end;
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
    ColoSeleUpdateColoSele14(1, Value5, ' '+StriMessClearStriMess(Temp9.v[Num], 13));
    if LastKey <> 27 then                                             { Check the keyboard input. }
    begin
      case LastKey of
        61184:
          begin
            WritArea38 := EntrArea10 - 2;
            if Value2 >= WritArea38 then
            begin
              LastKey := 13;
              Num := WritArea38;
            end;
          end;
        328:
          begin
            ModemEdUpdateModemEd2;
          end;
        336:
          begin
            ClearName;
          end;
        329:
          begin
            if Idx3 > 1 then
            begin
              Dec(Num, Value);
              if Idx3 < 1 then
              begin
                Num := 1;
              end;
              Num2 := 1;
              ModemEdUpdateModemEd;
            end;
          end;
        337:
          begin
            if Value2 > Idx3 then
            begin
              Inc(Num, Value);
              if Value2 < Idx3 then
              begin
                Num := Value2;
              end;
              if Value < Value2 then
              begin
                Num2 := Value;
              end
              else
              begin
                Num2 := Value2;
              end;
              ModemEdUpdateModemEd;
            end;
          end;
        327:
          begin
            if Idx3 > 1 then
            begin
              Num := 1;
              Num2 := 1;
              ModemEdUpdateModemEd;
            end;
          end;
        335:
          begin
            if Value2 > Idx3 then
            begin
              if Value < Value2 then
              begin
                Num2 := Value;
              end
              else
              begin
                Num2 := Value2;
              end;
              Num := Value2;
              ModemEdUpdateModemEd;
            end;
          end;
        339:
          begin
            { Locate the text in the string. }
            if (Value2 > 1) and (Idx3 > 1) and (Pos('-deleted', Temp9.v[Num]) = 0) then
            begin
              if DialogsGetDialogs11('Delete '+StriMessGetStriMess38(Arg2)+Temp9.v[Num], 0, 0) <> 0 then
              begin
                Assign(ImpoArea17, StriMessGetStriMess38(Arg2)+Temp9.v[Num]);
                Erase(ImpoArea17);
                if IOResult = 0 then
                begin
                  Temp7.v[Num].v := '-deleted-';
                end
                else
                begin
                  TermKeysUpdateTermKeys8('Could not delete file', 1);
                end;
              end;
              ModemEdUpdateModemEd;
            end;
          end;
      end;
    end;
  until (LastKey = 27) or (LastKey = 13);                             { Check the keyboard input. }
  if (LastKey <> 27) and (Temp9.v[Num]<>'-deleted-') then
  begin
    if Arg4 = 0 then
    begin
      TStr12(Arg5) := Copy(Temp9.v[Num], 1, 8);
    end
    else
    begin
      TStr12(Arg5) := Copy(Temp9.v[Num], 1, 12);
    end;
    if Num = 1 then
    begin
      Value4 := 0;
      if TermKeysGetTermKeys18(Value4, 'Filename', 2) <> 0 then
      begin
        TStr12(Arg5) := TextBuf;
      end
      else
      begin
        TStr12(Arg5) := Temp3;
      end;
      if String(Arg5)='.'+Arg3 then
      begin
        TStr12(Arg5) := Temp3;
      end;
    end;
    if Arg4 = 0 then
    begin
      WritArea38 := Pos('.', String(Arg5));                           { Locate the text in the string. }
      if WritArea38 <> 0 then
      begin
        Delete(String(Arg5), WritArea38, 255);
      end;
    end;
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  LastKey := 0;
end;

{$F+}
procedure ModemEdUpdateModemEd8(var Arg5);
var
  Value6: Word;
  Value7: Word;
  Num4: Word;
  Temp12: TByteArray1;
  Idx5: Integer absolute Value7;
  Value8: Byte absolute Num4;
  Idx6: Integer absolute Num4;
  Value9: Byte absolute Value6;
  {$F+}
  procedure ModemEdUpdateModemEd4;
  begin
    ColoSeleUpdateColoSele10(1, Value8, 48, Value8, CostArea23);
  end;

  {$F+}
  procedure ModemEdUpdateModemEd5(InnerArg: Word; InnerArg2: Word);
  var
    Value10: Byte absolute InnerArg;
  begin
    ColoSeleUpdateColoSele16(1, Value10, CostArea21, ' '+StriMessClearStriMess(StriMessGetStriMess(CounCodeGetCounCode2(
  InnerArg2), 3)+'  '+GetCountry(InnerArg2), 48));
  end;

  {$F+}
  procedure ModemEdUpdateModemEd6;
  begin
    if Idx5 > 80 then
    begin
      Value7 := 80;
    end;
    if Idx5 < 1 then
    begin
      Value7 := 1;
    end;
    if Idx6 > Idx5 then
    begin
      Num4 := Value7;
    end
    else if Longint(Idx6)>Value6 then
    begin
      Num4 := Value6;
    end;
    if Idx6 < 1 then
    begin
      Num4 := 1;
    end;
    for WritArea38 := 1 to Value6 do
    begin
      if Longint(Idx5 - Idx6) + WritArea38<=80 then
      begin
        ModemEdUpdateModemEd5(WritArea38, Word(Longint(Idx5 - Idx6) + WritArea38));
      end
      else
      begin
        ColoSeleUpdateColoSele12(1, WritArea38Value, 48, WritArea38Value, CostArea21, 32);
      end;
    end;
  end;

  {$F+}
  procedure ModemEdUpdateModemEd7;
  begin
    if Idx6 > 1 then
    begin
      Dec(Num4);
      Dec(Value7);
      ModemEdUpdateModemEd4;
    end
    else if Idx5 > 1 then
    begin
      ColoSeleUpdateColoSele33(2, 1, 1, 48, Value9, 1, CostArea21);
      Dec(Value7);
      ModemEdUpdateModemEd5(Num4, Value7);
      ModemEdUpdateModemEd4;
    end;
  end;

  {$F+}
  procedure ModemEdUpdateSelect;
  begin
    if Idx5 < 80 then
    begin
      if Longint(Idx6)<Value6 then
      begin
        Inc(Num4);
        Inc(Value7);
        ModemEdUpdateModemEd4;
      end
      else
      begin
        ColoSeleUpdateColoSele33(1, 1, 1, 48, Value9, 1, CostArea21);
        Inc(Value7);
        ModemEdUpdateModemEd5(Num4, Value7);
        ModemEdUpdateModemEd4;
      end;
    end;
  end;

begin
  Value6 := ScreenRows - 2;                                           { Allow for the current screen height. }
  Value7 := CounCodeGetCounCode3(Word(Arg5));
  if Idx5 < 1 then
  begin
    Value7 := 1;
  end;
  ColoSeleUpdateColoSele30;
  WriteMemory(ScreenCols - 50, 1, ScreenCols, Value6 + 2, CostArea20, CostArea21, 1, 0, HostArea15, ' Select Country ');
  ColoSeleUpdateColoSele22;
  Num4 := Value7;
  ModemEdUpdateModemEd6;
  repeat
    ModemEdUpdateModemEd4;
    MoveCursor(2, Value8);                                            { Position the cursor in the window. }
    LastKey := GetDosUti27;
    ModemEdUpdateModemEd5(Num4, Value7);
    if LastKey <> 27 then
    begin
      case LastKey of
        328:
          begin
            ModemEdUpdateModemEd7;
          end;
        336:
          begin
            ModemEdUpdateSelect;
          end;
        329:
          begin
            if Idx5 > 1 then
            begin
              Dec(Value7, Value6);
              if Idx5 < 1 then
              begin
                Value7 := 1;
              end;
              Num4 := 1;
              ModemEdUpdateModemEd6;
            end;
          end;
        337:
          begin
            if Idx5 < 80 then
            begin
              Inc(Value7, Value6);
              if Idx5 > 80 then
              begin
                Value7 := 80;
              end;
              if Value6 < 80 then
              begin
                Num4 := Value6;
              end
              else
              begin
                Num4 := 80;
              end;
              ModemEdUpdateModemEd6;
            end;
          end;
        327:
          begin
            if Idx5 > 1 then
            begin
              Value7 := 1;
              Num4 := 1;
              ModemEdUpdateModemEd6;
            end;
          end;
        335:
          begin
            if Idx5 < 80 then
            begin
              if Value6 < 80 then
              begin
                Num4 := Value6;
              end
              else
              begin
                Num4 := 80;
              end;
              Value7 := 80;
              ModemEdUpdateModemEd6;
            end;
          end;
      end;
    end;
  until (LastKey = 27) or (LastKey = 13);                             { Check the keyboard input. }
  if LastKey = 13 then
  begin
    Word(Arg5) := CounCodeGetCounCode2(Value7);
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateModemEd9(var Arg5);
var
  Value11: TByteArray1;
begin
  ModemEdUpdateModemEd3('Phonebooks', PbFiArea19, 'FON', 0, Byte(Arg5));
end;

{$F+}
procedure ModemEdUpdateModemEd10(Arg4: Byte; var Arg5);
var
  Value11: Byte;
  Value6: Byte;
begin
  Value6 := 0;
  for Value11 := 1 to 18 do
  begin
    if BaudRatesView[Value11]=Longint(Arg5) then
    begin
      Value6 := 1;
    end;
  end;
  if (Value6 = 0) and (Arg4 <> 1) then
  begin
    Longint(Arg5) := 2400;
  end
  else
  begin
    case Arg4 of
      1:
        begin
          if Longint(Arg5)<1 then
          begin
            Longint(Arg5) := 1;
          end
          else if Longint(Arg5)>115200 then
          begin
            Longint(Arg5) := 115200;
          end;
        end;
      2:
        begin
          if Longint(Arg5)<110 then
          begin
            Longint(Arg5) := 110;
          end
          else if Longint(Arg5)>9600 then
          begin
            Longint(Arg5) := 9600;
          end;
        end;
      3:
        begin
          if (Longint(Arg5)<>300) and (Longint(Arg5)<>1200) and (Longint(Arg5)<>2400) and (Longint(Arg5)<>4800) and (
  Longint(
Arg5)<>9600) and (Longint(Arg5)<>19200) and (Longint(Arg5)<>38400) and (Longint(Arg5)<>64000) and (Longint(Arg5)<>128000)
  then
          begin
            Longint(Arg5) := 2400;
          end;
        end;
      4:
        begin
          if Longint(Arg5)<300 then
          begin
            Longint(Arg5) := 300;
          end;
        end;
    end;
  end;
end;

{$F+}
procedure ModemEdUpdateSetup(Arg4: Word; var Arg5);
var
  Value11: Byte;
  Value6: Byte;
  Value12: TByteArray1;
  Value13: Byte absolute Arg4;
begin
  ModeArea3 := 0;
  for Value11 := 1 to 10 do
  begin
    if ModeArea46View2[Value11].v = 0 then
    begin
      ModeArea16View[Value11] := 0;
    end;
  end;
  Value11 := 10;
  while ModeArea46View2[Value11].v = 0 do
  begin
    Dec(Value11);
  end;
  if Value11 = 0 then
  begin
    Value11 := 1;
  end;
  ColoSeleUpdateColoSele30;
  WriteMemory(Value13, 7, Value13 + 23, Value11 + 8, CostArea20, CostArea21, 3, 1, HostArea15, ' Device ');
  CostArea99 := CostArea21;
  for Value13 := 1 to 10 do
  begin
    ColoSeleUpdateColoSele14(2, Value13, ModeArea46View[Value13]);
  end;
  Value6 := Byte(Arg5);
  DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hDevice setup^n');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  if DosUti26ClearDosUti26(1, Value11, Value6, CostArea23, 1, 0, 0) = 13 then
  begin
    Byte(Arg5) := Value6;
  end
  else
  begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateModemEd11(Arg4: Word; var Arg5);
var
  Value13: Byte absolute Arg4;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(Value13, 8, Value13 + 12, 17, CostArea20, CostArea21, 3, 1, HostArea15, ' COMport ');
  CostArea99 := CostArea21;
  for Value13 := 1 to 8 do
  begin
    ColoSeleUpdateColoSele14(4, Value13, 'COM '+StriMessGetStriMess2(Value13));
  end;
  ColoSeleUpdateColoSele10(8, 1, 8, 8, ModeArea44);
  ClosArea71 := Byte(Arg5);
  for Value13 := 1 to 8 do
  begin
    ModeArea26View[Value13] := Value13 + 48;
  end;
  DosUti26UpdateDosUti2611('COMMUNIC.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  if DosUti26ClearDosUti26(1, 8, ClosArea71, CostArea23, 1, 0, 0) = 13 then
  begin
    Byte(Arg5) := ClosArea71;
  end
  else
  begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateSelect2(Arg3: Word; var Arg6; Arg5: Byte);
var
  Value11: Byte;
  Temp13: TStr10;
  vCb: Byte absolute Temp13;
  Value14: Byte absolute Arg3;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(Value14, 2, Value14 + 13, 21, CostArea20, CostArea21, 3, 1, HostArea15, ' BaudRate ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(4, 1, 'Define');
  if Arg5 = 3 then
  begin
    HighBaudRatesCount := 64000;
    ConnectRatesCount := 128000;
  end
  else
  begin
    HighBaudRatesCount := 57600;
    ConnectRatesCount := 115200;
  end;
  for Value14 := 2 to 18 do
  begin
    ColoSeleUpdateColoSele14(4, Value14, StriMessGetStriMess(BaudRatesView[Value14], 6));
  end;
  ModemEdUpdateModemEd10(Arg5, Byte(Arg6));
  Value11 := 1;
  for Value14 := 1 to 18 do
  begin
    if BaudRatesView[Value14]=Longint(Arg6) then
    begin
      Value11 := Value14;
    end;
  end;
  ModeArea3 := 0;
  if Arg5 <> 1 then
  begin
    ModeArea17 := 0;
    ModeArea18 := 0;
    ModeArea21 := 0;
    ModeArea22 := 0;
    ModeArea23 := 0;
    ModeArea24 := 0;
    ModeArea25 := 0;
  end;
  case Arg5 of
    2:
      begin
        for Value14 := 14 to 18 do
        begin
          ModeArea16View[Value14] := 0;
        end;
      end;
    3:
      begin
        ModeArea17 := 0;
        ModeArea19 := 0;
      end;
    4:
      begin
        ModeArea17 := 0;
        ModeArea19 := 0;
      end;
  end;
  CostArea9 := 68;
  ModeArea28 := 51;
  ModeArea30 := 50;
  ModeArea32 := 52;
  ModeArea34 := 54;
  ModeArea35 := 57;
  ModeArea36 := 56;
  ModeArea37Value := 48;
  ModeArea37Value := 55;
  ModeArea38Value := 53;
  ColoSeleUpdateColoSele9(4, 1, ModeArea44);
  ColoSeleUpdateColoSele9(7, 4, ModeArea44);
  ColoSeleUpdateColoSele9(7, 6, ModeArea44);
  ColoSeleUpdateColoSele9(7, 9, ModeArea44);
  ColoSeleUpdateColoSele9(7, 13, ModeArea44);
  ColoSeleUpdateColoSele9(6, 14, ModeArea44);
  ColoSeleUpdateColoSele9(6, 15, ModeArea44);
  ColoSeleUpdateColoSele9(6, 16, ModeArea44);
  ColoSeleUpdateColoSele9(6, 18, ModeArea44);
  repeat
    DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hBaudrate^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 18, Value11, CostArea23, 1, 0, 0);
    if LastKey = 13 then
    begin
      if Value11 <> 1 then
      begin
        Longint(Arg6) := BaudRatesView[Value11];
        if (Arg5 = 1) and (Longint(Arg6)>=57600) and (ModeArea7 = 0) and (AsynProfGetAsynProf8(
  HostArea26View[WritArea47Value].v, 1)
<> 4) then
        begin
          TermKeysUpdateTermKeys9('WARNING! No FIFO buffer (16550A) detected and baudrate above 38400', 50, 1);
          DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hWhen to use');
          SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
          if DialogsGetDialogs11('F1 for information. Select a lower baudrate ?', 1, 1) <> 0 then
          begin
            LastKey := 0;                                             { Check the keyboard input. }
          end
          else
          begin
            LastKey := 13;
          end;
        end;
      end
      else
      begin
        Temp13 := StriMessGetStriMess2(Longint(Arg6));
        { Check the keyboard input. }
        LastKey := TermKeysGetTermKeys17(vCb, 'New Baud', 10, ConfigCharsView);
        if LastKey <> 65535 then
        begin
          Longint(Arg6) := StriMessGetStriMess5(Temp13);
          ModemEdUpdateModemEd10(Arg5, Byte(Arg6));
        end;
      end;
    end
    else
    begin
      LastKey := 65535;                                               { Check the keyboard input. }
    end;
  until (LastKey = 13) or (LastKey = 65535) or (LastKey = 27);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateModemEd12(Arg4: Word; var Arg5);
var
  Value13: Byte absolute Arg4;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(Value13, 5, Value13 + 13, 10, CostArea20, CostArea21, 3, 1, HostArea15, ' DataBits ');
  CostArea99 := CostArea21;
  for Value13 := 1 to 4 do
  begin
    ColoSeleUpdateColoSele14(7, Value13, StriMessGetStriMess2(Value13 + 4));
  end;
  ClosArea71 := Byte(Arg5) - 4;
  for Value13 := 1 to 4 do
  begin
    ColoSeleUpdateColoSele9(7, Value13, ModeArea44);
  end;
  CostArea9 := 53;
  ModeArea27 := 54;
  CostArea10 := 55;
  ModeArea28 := 56;
  DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hDatabits^n');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  if DosUti26ClearDosUti26(1, 4, ClosArea71, CostArea23, 1, 0, 0) = 13 then
  begin
    Byte(Arg5) := ClosArea71 + 4;
  end
  else
  begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateModemEd13(Arg4: Word; var Arg5);
var
  Value13: Byte absolute Arg4;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(Value13, 7, Value13 + 13, 10, CostArea20, CostArea21, 3, 1, HostArea15, ' StopBits ');
  CostArea99 := CostArea21;
  for Value13 := 1 to 2 do
  begin
    ColoSeleUpdateColoSele14(7, Value13, StriMessGetStriMess2(Value13));
  end;
  for Value13 := 1 to 2 do
  begin
    ColoSeleUpdateColoSele9(7, Value13, ModeArea44);
  end;
  ClosArea71 := Byte(Arg5);
  CostArea9 := 49;
  ModeArea27 := 50;
  DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hStopbits^n');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  if DosUti26ClearDosUti26(1, 2, ClosArea71, CostArea23, 1, 0, 0) = 13 then
  begin
    Byte(Arg5) := ClosArea71;
  end
  else
  begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateModemEd14(Arg3: Word; var Arg6; Arg5: Byte);
var
  Value14: Byte absolute Arg3;
begin
  case Byte(Arg6) of
    78:
      begin
        ClosArea71 := 1;
      end;
    69:
      begin
        ClosArea71 := 2;
      end;
    79:
      begin
        ClosArea71 := 3;
      end;
    77:
      begin
        ClosArea71 := 4;
      end;
    83:
      begin
        ClosArea71 := 5;
      end;
  end;
  ColoSeleUpdateColoSele30;
  WriteMemory(Value14, 6, Value14 + 11, 12, CostArea20, CostArea21, 3, 1, HostArea15, ' Parity ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(4, 1, 'None');
  ColoSeleUpdateColoSele14(4, 2, 'Even');
  ColoSeleUpdateColoSele14(4, 3, 'Odd');
  ColoSeleUpdateColoSele14(4, 4, 'Mark');
  ColoSeleUpdateColoSele14(4, 5, 'Space');
  ColoSeleUpdateColoSele10(4, 1, 4, 5, ModeArea44);
  if Arg5 <> 1 then
  begin
    if ClosArea71 > 3 then
    begin
      ClosArea71 := 1;
      Byte(Arg6) := 78;
    end;
    ModeArea3 := 0;
    ModeArea20 := 0;
    ProtArea4 := 0;
  end;
  CostArea9 := 78;
  ModeArea27 := 69;
  CostArea10 := 79;
  ModeArea28 := 77;
  ModeArea29 := 83;
  DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hParity^n');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  if DosUti26ClearDosUti26(1, 5, ClosArea71, CostArea23, 1, 0, 0) = 13 then
  begin
    case ClosArea71 of
      1:
        begin
          Byte(Arg6) := 78;
        end;
      2:
        begin
          Byte(Arg6) := 69;
        end;
      3:
        begin
          Byte(Arg6) := 79;
        end;
      4:
        begin
          Byte(Arg6) := 77;
        end;
      5:
        begin
          Byte(Arg6) := 83;
        end;
    end;
  end
  else
  begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateBaud;
var
  Value11: Byte;
  Value6: Byte;
begin
  if TermKeysGetTermKeys2(6) <> 0 then
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(ScreenCols - 35, 2, ScreenCols - 2, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Communication ');
    ColoSeleUpdateColoSele22;
    ColoSeleUpdateColoSele16(0, 3, CostArea20, Chr(CostArea6)+ClearStriMess(InfoArea, 32)+Chr(CostArea7));
    ColoSeleUpdateColoSele11(10, 1, 10, 2, CostArea5);
    ColoSeleUpdateColoSele14(10, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(10, 3, #193);
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 1, 'Current');
    ColoSeleUpdateColoSele14(2, 2, 'Device');
    ColoSeleUpdateColoSele14(2, 4, 'Device');
    ColoSeleUpdateColoSele14(2, 5, 'Port             A  57600,8N1');
    ColoSeleUpdateColoSele14(2, 6, 'Baud             B  38400,8N1');
    ColoSeleUpdateColoSele14(2, 7, 'Databit          C  19200,8N1');
    ColoSeleUpdateColoSele14(2, 8, 'Parity           D   9600,8N1');
    ColoSeleUpdateColoSele14(2, 9, 'Stopbit          E   2400,8N1');
    ColoSeleUpdateColoSele14(2, 10, 'Save             F   1200,8N1');
    ColoSeleUpdateColoSele14(2, 12, 'COM1             G  57600,7E1');
    ColoSeleUpdateColoSele14(2, 13, 'COM2             H  38400,7E1');
    ColoSeleUpdateColoSele14(2, 14, 'COM3             I  19200,7E1');
    ColoSeleUpdateColoSele14(2, 15, 'COM4             J   9600,7E1');
    ColoSeleUpdateColoSele14(2, 16, 'COM5             K   2400,7E1');
    ColoSeleUpdateColoSele14(2, 17, 'COM6             L   1200,7E1');
    ColoSeleUpdateColoSele14(2, 18, 'COM7');
    ColoSeleUpdateColoSele14(2, 19, 'COM8');
    ColoSeleUpdateColoSele10(5, 12, 5, 19, ModeArea44);
    ColoSeleUpdateColoSele10(19, 5, 19, 10, ModeArea44);
    ColoSeleUpdateColoSele10(19, 12, 19, 17, ModeArea44);
    ColoSeleUpdateColoSele9(4, 10, ModeArea44);
    ColoSeleUpdateColoSele16(16, 3, CostArea20, #194);
    ColoSeleUpdateColoSele11(16, 4, 16, 19, CostArea5);
    ColoSeleUpdateColoSele14(16, 20, Chr(CostArea4));
    ColoSeleUpdateColoSele14(0, 11, Chr(CostArea6)+ClearStriMess(InfoArea, 15)+Chr(CostArea7));
    Value6 := WritArea47Value;
    ProtArea3 := 3;
    repeat
      ColoSeleUpdateColoSele16(12, 1, CostArea22, 'COM'+StriMessGetStriMess2(WritArea47Value)+','+StriMessGetStriMess(
  ModeArea8, 6)+','+StriMessGetStriMess2(ModeArea9)+Chr(ModeArea11)+
StriMessGetStriMess2(ModeArea10));
      ColoSeleUpdateColoSele14(12, 2, StriMessClearStriMess(ModeArea46View[FileArea52], 20));
      MoveCursor(12, 1);                                              { Position the cursor in the window. }
      ModeArea4 := 1;
      for WritArea38Index := 1 to 8 do
      begin
        ModeArea39View[WritArea38] := WritArea38 + 48;
      end;
      for WritArea38Index := 9 to 20 do
      begin
        ModeArea39View[WritArea38] := WritArea38 + 65 - 9;
      end;
      ModeArea31 := 86;
      DosUti26UpdateDosUti2611('COMMUNIC.HLP', '');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(4, 7, ProtArea3, CostArea23, 1, 15, 0);
      if LastKey <> 27 then
      begin
        if LastKey = 13 then
        begin
          case ProtArea3 of
            1:
              begin
                Value11 := FileArea52;
                ModemEdUpdateSetup(ScreenCols - 31, FileArea52);
                { Check the keyboard input. }
                if (LastKey <> 65535) and (Value11 <> FileArea52) then
                begin
                  WritReseUpdateWritRese21;
                  WritReseUpdateWritRese20(FileArea52);
                end;
                ConnArea17 := ModeArea8;
              end;
            2:
              begin
                ModemEdUpdateModemEd11(ScreenCols - 20, WritArea47Value);
              end;
            3:
              begin
                ModemEdUpdateSelect2(ScreenCols - 20, ModeArea8Value, WritArea46);
                ConnArea17 := ModeArea8;
              end;
            4:
              begin
                ModemEdUpdateModemEd12(ScreenCols - 20, ModeArea9);
              end;
            5:
              begin
                ModemEdUpdateModemEd14(ScreenCols - 20, ModeArea11, WritArea46);
              end;
            6:
              begin
                ModemEdUpdateModemEd13(ScreenCols - 20, ModeArea10);
              end;
            7:
              begin
                PbSeArea21Value := FileArea52;
                ModeArea45View[PbSeArea21Value].v := WritArea47Value;
                PbSeArea21View[PbSeArea21Value].v := ModeArea8;
                ModeArea47View[PbSeArea21Value].v := ModeArea9;
                ModeArea48View[PbSeArea21Value].v := ModeArea11;
                ModeArea49View[PbSeArea21Value].v := ModeArea10;
                TermKeysSetWrite(0);
                TermKeysUpdateTermKeys8('Parameters saved in startup configuration', 1);
              end;
          end;
        end
        else
        begin
          case LastKey of                                             { Check the keyboard input. }
            49..57:
              begin
                WritArea47Value := LastKey - 48;
              end;
            65..76:
              begin
                if LastKey < 71 then
                begin
                  ModeArea9 := 8;
                  ModeArea10 := 1;
                  ModeArea11 := 78;
                end
                else
                begin
                  ModeArea9 := 7;
                  ModeArea10 := 1;
                  ModeArea11 := 69;
                  Dec(LastKey, 6);
                end;
                case LastKey of                                       { Check the keyboard input. }
                  65:
                    begin
                      ModeArea8 := 57600;
                    end;
                  66:
                    begin
                      ModeArea8 := 38400;
                    end;
                  67:
                    begin
                      ModeArea8 := 19200;
                    end;
                  68:
                    begin
                      ModeArea8 := 9600;
                    end;
                  69:
                    begin
                      ModeArea8 := 2400;
                    end;
                  70:
                    begin
                      ModeArea8 := 1200;
                    end;
                end;
                ModemEdUpdateModemEd10(WritArea46, ModeArea8Value);
                ConnArea17 := ModeArea8;
              end;
          end;
        end;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    if Value6 <> WritArea47Value then
    begin
      WritReseUpdateWritRese21;
    end;
    WritReseUpdateOpen(1);
    LastKey := 0;
  end;
end;

{$F+}
procedure ModemEdUpdateTerminal(var Arg5);
var
  Value11: Byte;
  Value6: Byte;
  Value12: Byte;
  Value7: Byte;
  Value15: Byte;
begin
  Value6 := 0;
  for Value11 := 1 to 16 do
  begin
    if CostArea24View[Value11].v <> 0 then
    begin
      Inc(Value6);
    end;
  end;
  if Value6 = 0 then
  begin
    TermKeysUpdateTermKeys8('You must enable at least one terminal', 1);
    Byte(Arg5) := 1;
  end
  else
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(ScreenCols - 66, 2, ScreenCols - 2, Value6 + 3, CostArea20, CostArea21, 3, 1, HostArea15, '');
    ColoSeleUpdateColoSele16(24, 0, CostArea20, Chr(ModeArea6)+' Select Terminal '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(25, 0, 41, 0, HostArea15);
    Value12 := 0;
    for Value11 := 1 to 16 do
    begin
      if CostArea24View[Value11].v <> 0 then
      begin
        Inc(Value12);
        ColoSeleUpdateColoSele16(2, Value12, CostArea21, StriMessClearStriMess(DialogsGetTerminal(
  ModeArea68View[Value11].v, 0), 51)+
ModeArea69View[Value11]);
        if Value11 = ModeArea70 then
        begin
          ColoSeleUpdateColoSele16(1, Value12, ModeArea44, Chr(ClosArea99));
        end;
      end;
    end;
    ColoSeleUpdateColoSele12(51, 1, 51, Value6, CostArea20, CostArea5);
    ColoSeleUpdateColoSele14(51, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(51, Value6 + 1, Chr(CostArea4));
    Value12 := 0;
    Value15 := Byte(Arg5);
    for Value11 := 1 to 16 do
    begin
      Dec(Value15);
      if CostArea24View[Value11].v <> 0 then
      begin
        Inc(Value12);
      end;
      if Value15 = 0 then
      begin
        Value11 := 16;
      end;
    end;
    Value15 := Value12;
    if Value15 > Value6 then
    begin
      Value15 := Value6;
    end;
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(14, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(14, Value6 + 1, Chr(CostArea4));
    ColoSeleUpdateColoSele10(14, 1, 14, Value6, CostArea20);
    Value7 := Byte(Arg5);
    DosUti26UpdateDosUti2611('EMULATIO.HLP', '^hDefault terminal^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea4 := 1;
    ModeArea40 := 32;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, Value6, Value15, CostArea23, 1, 13, 0);
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    Value12 := 0;
    for Value11 := 1 to 16 do
    begin
      Inc(Value12);
      if CostArea24View[Value11].v <> 0 then
      begin
        Dec(Value15);
        if Value15 = 0 then
        begin
          Value11 := 16;
        end;
      end;
    end;
    if LastKey <> 27 then                                             { Check the keyboard input. }
    begin
      Byte(Arg5) := Value12;
    end
    else
    begin
      LastKey := 65535;
    end;
  end;
end;

{$F+}
procedure ModemEdUpdateModemEd15(var Arg5);
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(ScreenCols - 66, 2, ScreenCols - 2, 17, CostArea20, CostArea21, 3, 1, HostArea15, ' Change Emulation ');
  CostArea99 := CostArea21;
  for WritArea38Index := 1 to 14 do
  begin
    ColoSeleUpdateColoSele14(2, WritArea38Value, DialogsGetTerminal(WritArea38Value, 0));
  end;
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(14, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(14, 15, Chr(CostArea4));
  ColoSeleUpdateColoSele10(14, 1, 14, 14, CostArea20);
  ClosArea71 := Byte(Arg5);
  DosUti26UpdateDosUti2611('EMULATIO.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  { Check the keyboard input. }
  LastKey := DosUti26ClearDosUti26(1, 14, ClosArea71, CostArea23, 1, 13, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if LastKey = 13 then
  begin
    Byte(Arg5) := ClosArea71;
  end;
end;

{$F+}
procedure ModemEdUpdateDial(var Arg5);
var
  Value11: Byte;
begin
  Value11 := Byte(Arg5);
  ColoSeleUpdateColoSele30;
  WriteMemory(17, 10, 78, 21, CostArea20, CostArea21, 3, 1, HostArea15, ' Dial prefix ');
  for WritArea38Index := 1 to 10 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea22, Copy(StriMessGetStriMess(WritArea38, 2), 2, 1)+' '+Chr(
  CostArea5)+' '+ClearStriMess(32, 17)+Chr(CostArea5)+' '+
TermKeysGetTermKeys15(ModeArea52View[WritArea38]));
    ColoSeleUpdateColoSele16(6, WritArea38Value, CostArea21, ModeArea51View[WritArea38]);
  end;
  ColoSeleUpdateColoSele14(4, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(4, 11, Chr(CostArea4));
  ColoSeleUpdateColoSele10(4, 0, 4, 11, CostArea20);
  ColoSeleUpdateColoSele14(23, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(23, 11, Chr(CostArea4));
  ColoSeleUpdateColoSele10(23, 0, 23, 11, CostArea20);
  ColoSeleUpdateColoSele10(2, 1, 2, 10, ModeArea44);
  ColoSeleUpdateColoSele16(51, 11, CostArea20, Chr(ModeArea6)+' E Edit '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(52, 11, 59, 11, HostArea15);
  repeat
    for WritArea38Index := 1 to 9 do
    begin
      ModeArea26View[WritArea38] := WritArea38 + 48;
    end;
    ModeArea33 := 48;
    DosUti26UpdateDosUti2611('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea4 := 1;
    ModeArea40Count := 2097221;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 10, Value11, CostArea23, 1, 3, 0);
    if LastKey = 27 then
    begin
      LastKey := 65535;
    end
    else if (LastKey = 69) or (LastKey = 32) then
    begin
      SetuArea9 := DosUti26GetDosUti2611(6, Value11, CostArea21, SetuArea17, 15, ModeArea51View2[Value11].v,
  AllCharsView);
      if SetuArea9 <> 27 then
      begin
        WritReseGetWritRese2(25, Value11, 35, ModeArea52View2[Value11].v);
        ColoSeleUpdateColoSele14(25, Value11, TermKeysGetTermKeys15(ModeArea52View[Value11]));
      end;
      ModeArea52View2[Value11].v := StriMessGetStriMess17(ModeArea52View[Value11]);
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else
    begin
      Byte(Arg5) := Value11;
    end;
  until (LastKey = 13) or (LastKey = 65535);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
procedure ModemEdUpdateDial2(var Arg5);
begin
  DownArea22 := Byte(Arg5);
  ColoSeleUpdateColoSele30;
  WriteMemory(17, 11, 78, 15, CostArea20, CostArea21, 3, 1, HostArea15, ' Dial suffix ');
  CostArea99 := CostArea22;
  for WritArea38Index := 1 to 3 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea22, StriMessGetStriMess2(WritArea38)+' '+Chr(CostArea5)+' '+
  ClearStriMess(32, 17)+Chr(CostArea5)+' '+TermKeysGetTermKeys15(
ModeArea55View[WritArea38]));
    ColoSeleUpdateColoSele16(6, WritArea38Value, CostArea21, ModeArea54View[WritArea38]);
  end;
  ColoSeleUpdateColoSele14(4, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(4, 4, Chr(CostArea4));
  ColoSeleUpdateColoSele10(4, 0, 4, 4, CostArea20);
  ColoSeleUpdateColoSele14(23, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(23, 4, Chr(CostArea4));
  ColoSeleUpdateColoSele10(23, 0, 23, 4, CostArea20);
  ColoSeleUpdateColoSele10(2, 1, 2, 3, ModeArea44);
  ColoSeleUpdateColoSele16(51, 4, CostArea20, Chr(ModeArea6)+' E Edit '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(52, 4, 59, 4, HostArea15);
  repeat
    for WritArea38Index := 1 to 3 do
    begin
      ModeArea26View[WritArea38] := WritArea38 + 48;
    end;
    DosUti26UpdateDosUti2611('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea4 := 1;
    ModeArea40Count := 2097221;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 3, DownArea22, CostArea23, 1, 3, 0);
    if LastKey = 27 then
    begin
      LastKey := 65535;
    end
    else if (LastKey = 69) or (LastKey = 32) then
    begin
      SetuArea9 := DosUti26GetDosUti2611(6, DownArea22, CostArea21, SetuArea17, 15, ModeArea54View2[DownArea22].v,
  AllCharsView);
      if SetuArea9 <> 27 then
      begin
        WritReseGetWritRese2(25, DownArea22, 35, ModeArea55View2[DownArea22].v);
        ColoSeleUpdateColoSele14(25, DownArea22, TermKeysGetTermKeys15(ModeArea55View[DownArea22]));
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end
    else
    begin
      Byte(Arg5) := DownArea22;
    end;
  until (LastKey = 13) or (LastKey = 65535);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
function GetModemEd: Word;
var
  Value12: Byte;
  Temp14: TByteArray5;
  Value16: Byte;
  Addr: Pointer absolute Temp14;
  {$F+}
  procedure ModemEdUpdateModemEd16(InnerArg2: Byte);
  var
    Temp15: TStr13;
    Temp16: TStr12 absolute Temp15;
  begin
    if PFields(Addr)^.v[InnerArg2].v = 0 then
    begin
      Temp16 := '           ';
    end
    else
    begin
      Temp16 := StriMessGetStriMess11(PFields2(Addr)^.v[InnerArg2].v, 11);
    end;
    if PFields3(Addr)^[InnerArg2].v <> 0 then
    begin
      Value16 := ClosArea99;
    end
    else
    begin
      Value16 := 32;
    end;
    ColoSeleUpdateColoSele16(1, InnerArg2, CostArea21, Chr(Value16)+StriMessClearStriMess(PFields4(Addr)^.v[InnerArg2],
  65)+Temp15+' ');
  end;

  {$F+}
  procedure ModemEdUpdateModemEd17;
  var
    Total2: Longint;
    Addr2: Pointer absolute Total2;
  begin
    Addr2 := nil;
    for WritArea38Index := 1 to 20 do
    begin
      Inc(Total2, PFields2(Addr)^.v[WritArea38].v);
    end;
    ColoSeleUpdateColoSele16(65, 22, ModeArea44, StriMessGetStriMess11(Total2, 13));
    Addr2 := nil;
    for WritArea38Index := 1 to 20 do
    begin
      if PFields3(Addr)^[WritArea38].v <> 0 then
      begin
        Inc(Total2, PFields2(Addr)^.v[WritArea38].v);
      end;
    end;
    ColoSeleUpdateColoSele16(65, 23, ModeArea44, StriMessGetStriMess11(Total2, 13));
  end;

  {$F+}
  procedure ModemEdClearUpload;
  begin
    for WritArea38Index := 1 to 20 do
    begin
      { Extract the required part of the string. }
      PFields5(Addr)^.v[WritArea38].v := Copy(PFields4(Addr)^.v[WritArea38], 1, 65);
      ModemEdUpdateModemEd16(WritArea38Value);
    end;
    ModemEdUpdateModemEd17;
  end;

begin
  GetModemEd := 27;
  if MaxAvail<8192 then
  begin
    TermKeysUpdateTermKeys8('Not enough memory', 1);
  end
  else
  begin
    FileArea11 := 1600;
    GetMem(Addr, 1420);                                               { Allocate the work area. }
    FillChar(PByte(Addr)^, 1420, 0);
    if TermKeysSetReset3('UPLOAD.TXT') <> 0 then
    begin
      WritArea38 := 0;
      {$I+}while (Byte(Eof(LogCArea20)) = 0) and (WritArea38 < 20) do
      begin
        Inc(WritArea38);
        ReadLn(LogCArea20, LogCArea2Text);
        PFields5(Addr)^.v[WritArea38].v := StriMessGetStriMess16(Copy(LogCArea2Text, 1, 65));
        if (PFields(Addr)^.v[WritArea38].v <> 0) and (PFields6(Addr)^.v[WritArea38].v = 35)
then
        begin
          Delete(PFields4(Addr)^.v[WritArea38], 1, 1);                { Remove characters from the string. }
          PFields3(Addr)^[WritArea38].v := 1;
        end;
        PFields2(Addr)^.v[WritArea38].v := ClosRe10SetReset(PFields4(Addr)^.v[WritArea38]);
        if PFields2(Addr)^.v[WritArea38].v<0 then
        begin
          PFields7(Addr)^.v[WritArea38].v := nil;
        end;
      end;
      Close(LogCArea20);
    end;
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 3, 0, HostArea15, ' Batch upload ');
    ColoSeleUpdateColoSele16(0, 21, CostArea20, Chr(CostArea6)+ClearStriMess(InfoArea, 78)+Chr(CostArea7));
    ColoSeleUpdateColoSele14(57, 21, #194);
    ColoSeleUpdateColoSele14(57, 24, Chr(CostArea4));
    ColoSeleUpdateColoSele16(2, 22, CostArea21, 'Space=Tag/untag      E=Edit  Del/Ins   F=Filemanager   '+Chr(CostArea5)+
  ' Total');
    ColoSeleUpdateColoSele14(2, 23, 'Return=Upload file   U=Upload tagged   A=Upload all    '+Chr(CostArea5)+' Tagged');
    ColoSeleUpdateColoSele10(2, 22, 6, 22, CostArea22);
    ColoSeleUpdateColoSele9(23, 22, CostArea22);
    ColoSeleUpdateColoSele10(31, 22, 33, 22, CostArea22);
    ColoSeleUpdateColoSele10(35, 22, 37, 22, CostArea22);
    ColoSeleUpdateColoSele10(41, 22, 41, 23, CostArea22);
    ColoSeleUpdateColoSele10(57, 22, 57, 23, CostArea20);
    ColoSeleUpdateColoSele10(2, 23, 7, 23, CostArea22);
    ColoSeleUpdateColoSele9(23, 23, CostArea22);
    ModemEdClearUpload;
    Value12 := 1;
    repeat
      DosUti26UpdateDosUti2611('PROTOCOL.HLP', '^hBatch upload^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      ModeArea4 := 1;
      ModeArea40Count := 22216774;
      SetuArea15 := 2097490;
      ModeArea42 := 5570629;
      ModeArea43 := 2752577;
      EntrArea8 := 2949163;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 20, Value12, CostArea23, 1, 0, 0);
      if LastKey = 13 then
      begin
        if PFields(Addr)^.v[Value12].v <> 0 then
        begin
          ClearAsynPro6(ClosArea51Ptr, DownAreaValue, FileArea11);
          AsynPro6UpdateAsynPro67(ClosArea51Ptr, DownAreaPtr, PFields4(Addr)^.v[Value12]);
          LastKey := 13;
        end
        else
        begin
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      end
      else if LastKey = 42 then
      begin
        for WritArea38Index := 1 to 20 do
        begin
          if PFields3(Addr)^[WritArea38].v <> 0 then
          begin
            PFields3(Addr)^[WritArea38].v := 0;
          end
          else if PFields(Addr)^.v[WritArea38].v <> 0 then
          begin
            PFields3(Addr)^[WritArea38].v := 1;
          end;
        end;
        ModemEdClearUpload;
      end
      else if LastKey = 43 then
      begin
        for WritArea38Index := 1 to 20 do
        begin
          if PFields(Addr)^.v[WritArea38].v <> 0 then
          begin
            PFields3(Addr)^[WritArea38].v := 1;
          end;
        end;
        ModemEdClearUpload;
      end
      else if LastKey = 45 then
      begin
        for WritArea38Index := 1 to 20 do
        begin
          PFields3(Addr)^[WritArea38].v := 0;
        end;
        ModemEdClearUpload;
      end
      else if LastKey = 85 then
      begin
        ClosArea72 := 0;
        for WritArea38Index := 1 to 20 do
        begin
          if (PFields3(Addr)^[WritArea38].v <> 0) and (PFields(Addr)^.v[WritArea38].v <> 0) then
          begin
            if ClosArea72 = 0 then
            begin
              ClearAsynPro6(ClosArea51Ptr, DownAreaValue, FileArea11);
              ClosArea72 := 1;
            end;
            AsynPro6UpdateAsynPro67(ClosArea51Ptr, DownAreaPtr, PFields4(Addr)^.v[WritArea38]);
          end;
        end;
        if ClosArea72 = 0 then
        begin
          TermKeysUpdateTermKeys8('No tagged files', 1);
        end
        else
        begin
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end
      else if LastKey = 65 then
      begin
        ClosArea72 := 0;
        for WritArea38Index := 1 to 20 do
        begin
          if PFields(Addr)^.v[WritArea38].v <> 0 then
          begin
            if ClosArea72 = 0 then
            begin
              ClearAsynPro6(ClosArea51Ptr, DownAreaValue, FileArea11);
              ClosArea72 := 1;
            end;
            AsynPro6UpdateAsynPro67(ClosArea51Ptr, DownAreaPtr, PFields4(Addr)^.v[WritArea38]);
          end;
        end;
        if ClosArea72 = 0 then
        begin
          TermKeysUpdateTermKeys8('No files', 1);
        end
        else
        begin
          LastKey := 13;                                              { Check the keyboard input. }
        end;
      end
      else if LastKey = 69 then
      begin
        CostArea := 1;
        DosUti26GetDosUti2611(2, Value12, CostArea22, SetuArea17, 65, PFields5(Addr)^.v[Value12].v,
  AllCharsView-ModemCharsView);
        CostArea := 0;
        PFields2(Addr)^.v[Value12].v := ClosRe10SetReset(PFields4(Addr)^.v[Value12]);
        if PFields2(Addr)^.v[Value12].v<0 then
        begin
          PFields7(Addr)^.v[Value12].v := nil;
        end;
        ModemEdUpdateModemEd16(Value12);
        ModemEdUpdateModemEd17;
        LastKey := 0;                                                 { Check the keyboard input. }
      end
      else if LastKey = 70 then
      begin
        ChangeClosRes9(2);
        if LogCArea2 <> 0 then
        begin
          PFields5(Addr)^.v[Value12].v := Copy(LogCArea2Text, 1, 65);
          PFields2(Addr)^.v[Value12].v := ClosRe10SetReset(PFields4(Addr)^.v[Value12]);
          if PFields2(Addr)^.v[Value12].v<0 then
          begin
            PFields7(Addr)^.v[Value12].v := nil;
          end;
          ModemEdUpdateModemEd16(Value12);
          ModemEdUpdateModemEd17;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
        if Value12 < 20 then
        begin
          Inc(Value12);
        end;
      end
      else if LastKey = 339 then
      begin
        for WritArea38 := Value12 to 19 do
        begin
          PFields8(Addr)^[WritArea38] := PFields8(Addr)^[WritArea38 + 1];
        end;
        FillChar(PFields9(Addr)^.v, 71, 0);                           { Initialise the work area. }
        ModemEdClearUpload;
      end
      else if LastKey = 338 then
      begin
        for WritArea38 := 20 downto Value12 + 1 do
        begin
          PFields8(Addr)^[WritArea38] := PFields8(Addr)^[WritArea38 - 1];
        end;
        FillChar(PFields3(Addr)^[Value12].v, 71, 0);
        ModemEdClearUpload;
      end
      else if LastKey = 32 then
      begin
        if PFields(Addr)^.v[Value12].v <> 0 then
        begin
          PFields10(Addr)^[Value12].v := PFields3(Addr)^[Value12].v = 0;
          ModemEdUpdateModemEd16(Value12);
          ModemEdUpdateModemEd17;
        end;
        if ClosArea101 <> 0 then
        begin
          Inc(Value12);
        end;
        if Value12 > 20 then
        begin
          Value12 := 1;
        end;
      end;
    until (LastKey = 27) or (LastKey = 13);                           { Check the keyboard input. }
    GetModemEd := LastKey;
    Assign(LogCArea20, KeysArea30Text+'UPLOAD.TXT');
    {$I-}Rewrite(LogCArea20);
    if IOResult = 0 then
    begin
      for WritArea38Index := 1 to 20 do
      begin
        if PFields(Addr)^.v[WritArea38].v <> 0 then
        begin
          if PFields3(Addr)^[WritArea38].v <> 0 then
          begin
            LogCArea2Text := '#';
          end
          else
          begin
            LogCArea2 := 0;
          end;
          {$I+}WriteLn(LogCArea20, LogCArea2Text+PFields4(Addr)^.v[WritArea38]);
        end;
      end;
      Close(LogCArea20);                                              { Release the file handle. }
    end;
    FreeMem(Addr, 1420);
    ColoSeleUpdateColoSele28;
  end;
end;

{$F+}
function ModemEdGetModemEd(var Arg3; Arg6: TStr40; Arg5: Byte): Word;
var
  Value17: Byte;
  Value18: Byte;
  {$F+}
  procedure ModemEdUpdateProtocol;
  begin
    DownArea21Word := 0;
    for WritArea38Index := 1 to 22 do
    begin
      Inc(DownArea21Word);
      if WritArea38 <= 10 then
      begin
        ClosArea72 := ProtArea34View[WritArea38].v;
      end
      else
      begin
        ClosArea72 := ProtArea11View[WritArea38].v;
      end;
      if ClosArea72 <> 0 then
      begin
        Dec(Value18);
        if Value18 = 0 then
        begin
          WritArea38 := 22;
        end;
      end;
    end;
  end;

begin
  if DownArea14 <> 0 then
  begin
    Byte(Arg3) := 2;
  end;
  SetuArea9 := 0;
  for WritArea38Index := 1 to 10 do
  begin
    if ProtArea34View[WritArea38].v <> 0 then
    begin
      Inc(SetuArea9);
    end;
  end;
  for WritArea38Index := 11 to 22 do
  begin
    if ProtArea11View[WritArea38].v <> 0 then
    begin
      Inc(SetuArea9);
    end;
  end;
  if SetuArea9 = 0 then
  begin
    TermKeysUpdateTermKeys8('You must enable at least one protocol', 1);
    ModemEdGetModemEd := 27;
  end
  else
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(ScreenCols - 65, 1, ScreenCols - 1, SetuArea9 + 2, CostArea20, CostArea21, 3, 1, HostArea15, Arg6);
    if Arg5 <> 0 then
    begin
      ColoSeleUpdateColoSele16(1, 0, CostArea20, Chr(ModeArea6)+' Alt-B Batch upload '+Chr(ModeArea5));
      ColoSeleUpdateColoSele10(2, 0, 21, 0, HostArea15);
    end;
    DownArea21Word := 0;
    for WritArea38Index := 1 to 10 do
    begin
      if ProtArea34View[WritArea38].v <> 0 then
      begin
        Inc(DownArea21Word);
        ColoSeleUpdateColoSele16(2, DownArea21Value, CostArea22, Chr(ProtArea35View[WritArea38].v));
        ColoSeleUpdateColoSele16(4, DownArea21Value, CostArea21, GetDialogsProtocol(WritArea38Value));
        ModeArea26View[DownArea21Word] := ProtArea35View[WritArea38].v;
      end;
    end;
    for WritArea38Index := 11 to 22 do
    begin
      if ProtArea11View[WritArea38].v <> 0 then
      begin
        Inc(DownArea21Word);
        ColoSeleUpdateColoSele16(2, DownArea21Value, CostArea22, Chr(ModeArea60View[WritArea38].v));
        ColoSeleUpdateColoSele16(4, DownArea21Value, CostArea21, ProtArea8View[WritArea38].v);
        ColoSeleUpdateColoSele14(25, DownArea21Value, ProtArea9View[WritArea38].v);
        ModeArea26View[DownArea21Word] := ModeArea60View[WritArea38].v;
      end;
    end;
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(23, 1, 23, SetuArea9Value, CostArea5);
    ColoSeleUpdateColoSele8(23, 0, CostArea3);
    ColoSeleUpdateColoSele8(23, SetuArea9 + 1, CostArea4);
    DownArea21Word := 0;
    Value18 := Byte(Arg3);
    for WritArea38Index := 1 to 22 do
    begin
      Dec(Value18);
      if WritArea38 <= 10 then
      begin
        ClosArea72 := ProtArea34View[WritArea38].v;
      end
      else
      begin
        ClosArea72 := ProtArea11View[WritArea38].v;
      end;
      if ClosArea72 <> 0 then
      begin
        Inc(DownArea21Word);
      end;
      if Value18 = 0 then
      begin
        WritArea38 := 22;
      end;
    end;
    Value18 := DownArea21Value;
    if Value18 > SetuArea9 then
    begin
      Value18 := SetuArea9Value;
    end;
    repeat
      DosUti26UpdateDosUti2611('PROTOCOL.HLP', '');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      ModeArea4 := 1;
      ModeArea40 := 304;
      SetuArea9 := DosUti26ClearDosUti26(1, SetuArea9Value, Value18, CostArea23, 1, 22, 0);
      if SetuArea9 = 304 then
      begin
        Value17 := Value18;
        ModemEdUpdateProtocol;
        Value18 := Value17;
        if DialogsGetDialogs21(DownArea21Value) <> 0 then
        begin
          SetuArea9 := GetModemEd;
        end
        else
        begin
          TermKeysUpdateTermKeys8('Not a batch protocol', 1);
        end;
      end;
    until (SetuArea9 = 27) or (SetuArea9 = 13);
    ModemEdUpdateProtocol;
    if SetuArea9 <> 27 then
    begin
      Byte(Arg3) := DownArea21Value;
    end;
    ModemEdGetModemEd := SetuArea9;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;
end;

{$F+}
procedure ModemEdUpdateMemory;
begin
  if MaxAvail<24000 then                                              { Check the largest free heap block. }
  begin
    WriteTermScr('Not enough memory for scrollback buffer', 1);
  end;
  if MaxAvail<Longint(MainArea8Word) * 2 + 50000 then
  begin
    MainArea8Word := 10000;
  end;
  GetMem(SetuArea10Ptr, MainArea8Word);
  GetMem(BaudRatesPtr, MainArea8Word);
  WritArea75Ptr := nil;
  for SetuArea9 := 0 to MainArea8Word - 1 do
  begin
    PFields11(SetuArea10Ptr)^[SetuArea9] := 32;
    PFields11(BaudRatesPtr)^[SetuArea9] := KeysArea10;
  end;
end;

{$F+}
procedure ModemEdUpdateSelect3(var Arg5);
var
  Temp17: TStr41;
  Temp18: TStr40 absolute Temp17;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 39, 4, CentreCol + 40, 17, CostArea20, CostArea21, 3, 0, HostArea15, ' Select user profile ');
  SetuArea9 := 0;
  for WritArea38Index := 1 to 12 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea22, StriMessClearStriMess(TermKeysGetTermKeys9(
  ModeArea71View[WritArea38].v), 21)+StriMessClearStriMess(StriMessGetStriMess22(
CostArea46View[WritArea38], 30), 31)+StriMessGetStriMess22(CostArea51View[WritArea38], 25));
    if TermKeysGetTermKeys11(ModeArea71View[WritArea38].v) <> 0 then
    begin
      ModeArea3 := 0;
      ModeArea16View[WritArea38] := 0;
      Inc(SetuArea9);
    end;
  end;
  if SetuArea9 >= 12 then
  begin
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
  end
  else
  begin
    ColoSeleUpdateColoSele16(69, 13, CostArea20, Chr(ModeArea6)+' E Edit '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(70, 13, 77, 13, HostArea15);
    repeat
      DosUti26UpdateDosUti2611('POINTSYS.HLP', '^hMain address^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      ModeArea4 := 1;
      ModeArea40 := 69;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 12, Byte(Arg5), CostArea23, 1, 20, 0);
      if LastKey = 69 then
      begin
        Temp18 := TermKeysGetTermKeys9(ModeArea71View[CostArea93].v);
        LastKey := DosUti26GetDosUti2611(2, Byte(Arg5), CostArea22, SetuArea17, 20, Temp18, ConfigCharsView+[46, 47, 58]);
        if LastKey = 13 then
        begin
          ClearTermKeys(Temp17, ModeArea71View2[CostArea93].v);
          ColoSeleUpdateColoSele16(2, Byte(Arg5), CostArea22, StriMessClearStriMess(TermKeysGetTermKeys9(
  ModeArea71View[CostArea93].v), 20));
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until (LastKey = 27) or (LastKey = 13);
  end;
  CostArea93 := ClosArea113;
  ModeArea3 := 1;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  LastKey := 0;
end;

{$F+}
function ModemEdGetModemEd2(Arg5: Byte): String;
begin
  if Arg5 = 0 then
  begin
    ModemEdGetModemEd2 := 'Use wildcards';
  end
  else
  begin
    ModemEdGetModemEd2 := DownArea40View[Arg5];
  end;
end;

{$F+}
procedure ModemEdUpdateDownload(var Arg5);
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(ScreenCols - 58, 8, ScreenCols - 2, 18, CostArea20, CostArea21, 3, 1, HostArea15, ' Download paths ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(4, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(4, 10, Chr(CostArea4));
  ColoSeleUpdateColoSele11(4, 1, 4, 9, CostArea5);
  ColoSeleUpdateColoSele16(46, 10, CostArea20, Chr(ModeArea6)+' E Edit '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(47, 10, 54, 10, HostArea15);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele16(2, 1, ModeArea44, 'W');
  ColoSeleUpdateColoSele16(6, 1, CostArea22, 'Use wildcards');
  for WritArea38Index := 1 to 8 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38 + 1, ModeArea44, StriMessGetStriMess2(WritArea38));
    ColoSeleUpdateColoSele16(6, WritArea38 + 1, CostArea22, DownArea40View[WritArea38]);
  end;
  ClosArea71 := Byte(Arg5) + 1;
  repeat
    CostArea9 := 87;
    for WritArea38Index := 1 to 8 do
    begin
      ModeArea26View[WritArea38 + 1] := WritArea38 + 48;
    end;
    DosUti26UpdateDosUti2611('FILEPATH.HLP', '^hDownload manager^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea4 := 1;
    ModeArea40 := 69;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 9, ClosArea71, CostArea23, 1, 3, 0);
    if LastKey <> 27 then
    begin
      if LastKey = 69 then
      begin
        if ClosArea71 > 1 then
        begin
          repeat
            CostArea := 1;
            SetuArea9 := DosUti26GetDosUti2611(6, ClosArea71, CostArea22, SetuArea17, 45, DownArea40View[ClosArea71 - 1],
  AllCharsView-ModemCharsView);
            CostArea := 0;
            DownArea40View[ClosArea71 - 1] := StriMessGetStriMess23(StriMessGetStriMess12(DownArea40View[ClosArea71 - 1],
  [32]));
            ColoSeleUpdateColoSele16(6, ClosArea71, CostArea22, StriMessClearStriMess(DownArea40View[ClosArea71 - 1],
  46));
          until TermScrFindDirectory(DownArea40View[ClosArea71 - 1]) <> 0;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end
      else if LastKey = 13 then
      begin
        Byte(Arg5) := ClosArea71 - 1;
      end;
    end;
  until (LastKey = 13) or (LastKey = 27);
  LastKey := 0;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
function ModemEdGetSend(var Arg6; Arg5: Byte): Word;
var
  Value12: Byte;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(6, 3, 75, 14, CostArea20, CostArea21, 3, 1, HostArea15, ' Select init string ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(15, 1, 15, 10, CostArea5);
  ColoSeleUpdateColoSele14(15, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(15, 11, Chr(CostArea4));
  if Arg5 <> 0 then
  begin
    ColoSeleUpdateColoSele16(20, 11, CostArea20, Chr(ModeArea6)+' S Send all strings   Press Space to edit '+Chr(
  ModeArea5));
    ColoSeleUpdateColoSele10(21, 11, 62, 11, HostArea15);
  end
  else
  begin
    ColoSeleUpdateColoSele16(46, 11, CostArea20, Chr(ModeArea6)+' Press Space to edit '+Chr(ModeArea5));
    ColoSeleUpdateColoSele10(47, 11, 67, 11, HostArea15);
  end;
  for WritArea38Index := 1 to 10 do
  begin
    ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, ModeArea50View[WritArea38]);
    ColoSeleUpdateColoSele16(17, WritArea38Value, CostArea22, PhonArea36View[WritArea38]);
  end;
  Value12 := Byte(Arg6);
  repeat
    ModeArea4 := 1;
    ModeArea40 := 32;
    SetuArea15Word := 69;
    if Arg5 <> 0 then
    begin
      ModeArea41 := 83;
    end;
    DosUti26UpdateDosUti2611('MODEMDIA.HLP', '^hInit strings^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 10, Value12, CostArea23, 1, 14, 0);
    if LastKey = 13 then
    begin
      Byte(Arg6) := Value12;
    end
    else if (LastKey = 32) or (LastKey = 69) then
    begin
      LastKey := DosUti26GetDosUti2611(17, Value12, CostArea22, SetuArea17, 50, PhonArea36View2[Value12].v,
  AllCharsView);
      LastKey := 0;
    end;
  { Check the keyboard input. }
  until (LastKey = 27) or (LastKey = 13) or (DosUti26GetDosUti2619(LastKey) = 83);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  ModemEdGetSend := LastKey;
  LastKey := 0;
end;

{$F+}
procedure FindSetup;
var
  Value11: Byte;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(3, 3, 76, 14, CostArea20, CostArea21, 3, 1, HostArea15, ' Nodelist setup ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(18, 1, 18, 10, CostArea5);
  ColoSeleUpdateColoSele14(18, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(18, 11, Chr(CostArea4));
  ColoSeleUpdateColoSele16(20, 10, CostArea21, Chr(ClosArea99)+' Nodelist in use, SPACE to enable/disable');
  for WritArea38Index := 1 to 8 do
  begin
    if ModeArea72View[WritArea38].v <> 0 then
    begin
      Value11 := ClosArea99;
    end
    else
    begin
      Value11 := 32;
    end;
    ColoSeleUpdateColoSele16(2, WritArea38Value, ModeArea44, Chr(Value11));
    ColoSeleUpdateColoSele16(4, WritArea38Value, CostArea21, 'Nodelist '+StriMessGetStriMess2(WritArea38));
    ColoSeleUpdateColoSele16(20, WritArea38Value, CostArea22, ModeArea73View[WritArea38]);
  end;
  ColoSeleUpdateColoSele10(13, 1, 13, 8, ModeArea44);
  repeat
    LineArea := ('Raw nodelist/pointlist. If wildcards used, th'+'en latest (date) will be used. (*=nnn,eg:123)');
    LineArea2 := ('Alternate nodelist - use this if you h'+'ave a secondary nodelist, wildcards ok');
    for WritArea38Index := 3 to 8 do
    begin
      ModeArea15View[WritArea38] := 'Alternate nodelist';
    end;
    DosUti26UpdateDosUti2611('POINTSYS.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    ModeArea4 := 1;
    ModeArea40 := 32;
    LogCArea2Text := '12345678';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    LastKey := DosUti26ClearDosUti26(1, 8, ModeArea75, CostArea23, 1, 17, 0);
    if LastKey = 32 then
    begin
      ModeArea72View2[ModeArea75].v := ModeArea72View[ModeArea75].v = 0;
      if ModeArea72View[ModeArea75].v <> 0 then
      begin
        Value11 := ClosArea99;
      end
      else
      begin
        Value11 := 32;
      end;
      ColoSeleUpdateColoSele16(2, ModeArea75, ModeArea44, Chr(Value11));
    end
    else if LastKey = 13 then
    begin
      CostArea := 1;
      SetuArea9 := WritReseGetWritRese2(20, ModeArea75, 45, ModeArea73View2[ModeArea75].v);
      CostArea := 0;
      LastKey := 0;                                                   { Check the keyboard input. }
      if ModeArea73View3[ModeArea75].v <> 0 then
      begin
        FindFirst(ModeArea73View[ModeArea75], 32, SearchRec(ModeArea76View));
        if DosStatus <> 0 then
        begin
          TermKeysUpdateTermKeys8('Nodelist not found', 1);
        end;
      end;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  LastKey := 0;
end;

end.
