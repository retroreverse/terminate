{ Main configuration menu, upload/batch menus. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Config;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunConfig(Arg: TStr12; Arg2: TStr128; Arg3: TStr8; var Arg4);
procedure RunConfig2(var Arg4);
procedure DispatchConfig(Arg3: byte; var Arg4);
procedure ShowConfigDevice(Arg3: integer; var Arg4);
procedure ShowConfig(Arg3: integer; var Arg4);
procedure ShowConfigBaud(Arg5: byte; var Arg6; Arg4: byte);
procedure ShowConfig2(Arg3: byte; var Arg4);
procedure ShowConfig3(Arg3: byte; var Arg4);
procedure ShowConfig4(Arg5: byte; var Arg6; Arg4: byte);
procedure ShowConfigDevice2;
procedure ShowConfigTerminal(var Arg3; Arg6: byte; Arg4: byte);
procedure ShowConfig5(var Arg4);
procedure ShowConfigDial(var Arg4);
procedure ShowConfigDial2(var Arg4);
function ShowConfigProtocol(var Arg3; Arg4: TStr40): integer;
procedure ConfigAllocBufferMemory;
procedure ShowConfigUser(var Arg4);
procedure ShowConfigDownload(var Arg4);
function ShowConfigSend(var Arg6; Arg4: byte): integer;
implementation
uses TermHelp, Dialogs, TermUI, TermUtil, WinPick, KeyInput, Windows, StrUtil, OpCrt;
type
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock1902=record case byte of 0: (f: TByteArray8); 1: (x: array[1..190] of byte) end;
  TBlock263=record case byte of 0: (f: byte); 1: (x: array[1..263] of byte) end;
  TBlock2632=record case byte of 0: (f: char); 1: (x: array[1..263] of byte) end;
  TBlock2633=record case byte of 0: (f: string); 1: (x: array[1..263] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock29=record case byte of 0: (f: byte); 1: (x: array[1..29] of byte) end;
  TBlock2=record case byte of 0: (f: byte); 1: (x: array[1..2] of byte) end;
  TBlock22=record case byte of 0: (f: char); 1: (x: array[1..2] of byte) end;
  TBlock31=record case byte of 0: (f: byte); 1: (x: array[1..31] of byte) end;
  TBlock47=record case byte of 0: (f: byte); 1: (x: array[1..47] of byte) end;
  TBlock51=record case byte of 0: (f: byte); 1: (x: array[1..51] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock562=record case byte of 0: (f: longint); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[0..64999] of byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  ImpoNumBuffer: array[0..343] of TBlock1902 absolute ImpoNum;
  ConfFlag8Buffer: array[0..65519] of byte absolute ConfFlag8;
  ConfFlag19Buffer: array[0..65519] of byte absolute ConfFlag19;
  ProtFlag6Buffer: array[0..248] of TBlock263 absolute ProtFlag6;
  ConfFlag42Buffer: array[0..248] of TBlock263 absolute ConfFlag42;
  ConfFlag42Buffer2: array[0..248] of TBlock2632 absolute ConfFlag42;
  ProtBuf2Buffer: array[0..248] of TBlock2633 absolute ProtBuf2;
  ProtBuf3Buffer: array[0..248] of TBlock2633 absolute ProtBuf3;
  ConfBuf7Buffer: array[0..2519] of TBlock26 absolute ConfBuf7;
  ConfBuf7Buffer2: array[0..2519] of TStr25 absolute ConfBuf7;
  ConfFlag44Buffer: array[0..2258] of TBlock29 absolute ConfFlag44;
  ConfBuf9Buffer: array[0..2258] of TBlock29 absolute ConfBuf9;
  ConfFlag45Buffer: array[0..2258] of TBlock29 absolute ConfFlag45;
  ProtFlag20Buffer: array[0..32759] of TBlock2 absolute ProtFlag20;
  ProtFlag21Buffer: array[0..32759] of TBlock2 absolute ProtFlag21;
  ProtFlag21Buffer2: array[0..32759] of TBlock22 absolute ProtFlag21;
  ConfNumBuffer: array[0..32759] of integer absolute ConfNum;
  ModeBuf15Buffer: array[0..2112] of TBlock31 absolute ModeBuf15;
  ModeBuf15Buffer2: array[0..2112] of TStr30 absolute ModeBuf15;
  ConfBuf8Buffer: array[0..1393] of TBlock47 absolute ConfBuf8;
  ConfBuf8Buffer2: array[0..1393] of TStr46 absolute ConfBuf8;
  BaudRatesBuffer: array[0..16379] of longint absolute BaudRates;
  ConfNum6Buffer: array[0..1283] of TBlock51 absolute ConfNum6;
  ConfNum6Buffer2: array[0..1283] of TStr50 absolute ConfNum6;
  ConfFlag32Buffer: array[0..1169] of TBlock56 absolute ConfFlag32;
  StarFlag15Buffer: array[0..1169] of TBlock56 absolute StarFlag15;
  ConfFlag40Buffer: array[0..1169] of TBlock56 absolute ConfFlag40;
  ConfFlag41Buffer: array[0..1169] of TBlock56 absolute ConfFlag41;
  ConfNum4Buffer: array[0..1169] of TBlock56 absolute ConfNum4;
  InfoBuf13Buffer: array[0..1169] of TBlock562 absolute InfoBuf13;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  ConfFlag3Value: byte absolute ConfFlag3;
  ConfFlag4Value: byte absolute ConfFlag4;
  ConfFlag9Value: byte absolute ConfFlag9;
  ConfFlag10Value: byte absolute ConfFlag10;
  ConfFlag11Value: byte absolute ConfFlag11;
  ConfFlag12Value: byte absolute ConfFlag12;
  ConfFlag13Value: byte absolute ConfFlag13;
  ConfFlag14Value: byte absolute ConfFlag14;
  ConfFlag15Value: byte absolute ConfFlag15;
  ConfFlag16Value: byte absolute ConfFlag16;
  ConfFlag17Value: byte absolute ConfFlag17;
  ConfFlag18Value: byte absolute ConfFlag18;
  ConfFlag20Value: byte absolute ConfFlag20;
  ConfFlag21Value: byte absolute ConfFlag21;
  ConfFlag22Value: byte absolute ConfFlag22;
  ConfFlag23Value: byte absolute ConfFlag23;
  ConfFlag24Value: byte absolute ConfFlag24;
  ConfFlag25Value: byte absolute ConfFlag25;
  ConfFlag26Value: byte absolute ConfFlag26;
  ConfFlag27Value: byte absolute ConfFlag27;
  ConfFlag28Value: byte absolute ConfFlag28;
  ConfFlag29Value: byte absolute ConfFlag29;
  ConfFlag30Value: byte absolute ConfFlag30;
  ConfFlag31Value: byte absolute ConfFlag31;
  ConfBuf6Value: byte absolute ConfBuf6;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  MainFlag8Value: byte absolute MainFlag8;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoBuf13Value: byte absolute InfoBuf13;
  ConfFlag43Value: byte absolute ConfFlag43;
  ConfFlag46Value: byte absolute ConfFlag46;
  ConfFlag47Value: byte absolute ConfFlag47;
  ConfNum7Value: byte absolute ConfNum7;
  ConfNum8Value: byte absolute ConfNum8;
  UILong4Value: byte absolute UILong4;
  ConfFlag48Value: byte absolute ConfFlag48;
  ConfFlag49Value: byte absolute ConfFlag49;
  InfoFlag169Value: byte absolute InfoFlag169;
  ConfFlag50Value: byte absolute ConfFlag50;
  KeysFlag20Value: byte absolute KeysFlag20;
  ConfFlag51Value: byte absolute ConfFlag51;
  ConfFlag52Value: byte absolute ConfFlag52;
  MainFlag16Value: byte absolute MainFlag16;
  ConfFlag53Value: byte absolute ConfFlag53;
  ConfFlag54Value: byte absolute ConfFlag54;
  ConfLong2Value: byte absolute ConfLong2;
  ConfFlag55Value: byte absolute ConfFlag55;
  ConfFlag56Value: byte absolute ConfFlag56;
  ConfFlag57Value: byte absolute ConfFlag57;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  SetuFlag17Ch: char absolute SetuFlag17;
  ConfFlag57Ch: char absolute ConfFlag57;
  ConfigCharsView: TSB absolute ConfigChars;
  AllCharsView: TSB absolute AllChars;
  ModemCharsView: TSB absolute ModemChars;
  ConfBuf10View: file absolute ConfBuf10;
  LastKeyIndex: integer absolute LastKey;
  ConnectRatesIndex: integer absolute ConnectRates;
  UINum9Index: integer absolute UINum9;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum3Index: integer absolute ConfNum3;
  ConfNum5Index: integer absolute ConfNum5;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HighSpeedCount: longint absolute HighSpeed;
  ConfLong2Count: longint absolute ConfLong2;
  ConfLong3Count: longint absolute ConfLong3;
  ShellEntryPtr: pointer absolute ShellEntry;
  ShellExitPtr: pointer absolute ShellExit;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  InfoBuf64Text: string absolute InfoBuf64;
  FidoFlag14Text: string absolute FidoFlag14;
  LastKeyWord: word absolute LastKey;
  ConfFlag7Word: word absolute ConfFlag7;
  ConfNum5Word: word absolute ConfNum5;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
{ Run config. }
procedure RunConfig(Arg: TStr12; Arg2: TStr128; Arg3: TStr8; var Arg4);
var Buf3: array[1..650] of byte;
  Temp: TStr12 absolute Buf3;
  Val: byte absolute Buf3;
  Temp2: string absolute Buf3;
  Temp3: TStr8;
  Temp4: string absolute Temp3;
  Val2: byte;
  Val3: byte;
  Idx: integer;
  Idx2: integer;
  Val4: byte absolute Idx2;
  Buf4: array[1..2519] of TBlock13 absolute Buf3;
  Buf5: array[1..2519] of TStr12 absolute Buf3;
  { Paint config. }
  procedure PaintConfig;
  begin
    ColourRect(1, Val4, 14, Val4, ConfFlag39Value);
  end;
  { Write the text in the active window. }
  procedure DrawConfig;
  begin
    if (Val3<=Val2) then
    begin
      for ConfNum7Word := 1 to Val3 do
        WriteAt(1, ConfNum7Value, ' '+PadRight(PString(@Buf4[ConfNum7Index].f)^, 13));
    end
    else
    begin
      for ConfNum7Word := 1 to Val2 do
      begin
        if (Val3>=(longint((Idx - Idx2)) + ConfNum7Word)) then
          WriteAt(1, ConfNum7Value, ' '+PadRight(PString(@Buf4[word((longint((Idx - Idx2)) + ConfNum7Word))].f)^, 13))
        else
          ProcessWindows2(1, ConfNum7Value, 14, ConfNum7Value, ConfFlag36Value, 32);
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure DrawConfig2;
  begin
    if (Idx2>1) then
    begin
      dec(Idx2);
      dec(Idx);
      PaintConfig;
    end
    else
    begin
      if (Idx>1) then
      begin
        DispatchWindows(2, 1, 1, 14, (ScreenRowsValue - 5), 1, ConfFlag35Value);
        dec(Idx);
        WriteAt(1, Val4, ' '+PadRight(PString(@Buf4[Idx].f)^, 13));
        PaintConfig;
      end
      else
      begin
        Idx2 := Val2;
        Idx := Val3;
        DrawConfig;
      end;
    end;
  end;
  { Confirm Delete. }
  procedure ConfigFindFileName;
  begin
    if (Val3>Idx) then
    begin
      if (Val2>Idx2) then
      begin
        inc(Idx2);
        inc(Idx);
        PaintConfig;
      end
      else
      begin
        DispatchWindows(1, 1, 1, 14, (ScreenRowsValue - 5), 1, ConfFlag35Value);
        inc(Idx);
        WriteAt(1, Val4, ' '+PadRight(PString(@Buf4[Idx].f)^, 13));
        PaintConfig;
      end;
    end
    else
    begin
      Idx2 := 1;
      Idx := 1;
      DrawConfig;
    end;
  end;
begin
  Temp3 := string(Arg4);
  Temp := '<-New-name->';
  Val3 := 1;
  findfirst(ExpandEnv(Arg2)+'*.'+Arg3, 32, SearchRec(ConfBuf11View));   { Start the directory search. }
  while ((DosStatus=0) and (Val3<50)) do
  begin
    inc(Val3);
    Buf5[Val3] := FidoFlag14Text;
    findnext(SearchRec(ConfBuf11View));
  end;
  Val2 := (ScreenRowsValue - 5);
  if (Val3<Val2) then
    Val2 := Val3;
  if (Arg3='KDB') then
    ConfNum7Index := 2
  else
    ConfNum7Index := 1;
  OpenWindow((ScreenColsValue - 17), 2, (ScreenColsValue - 2), (Val2 + 3), ConfFlag33Value, ConfFlag35Value, 1,
  ConfNum7Value, ConfFlag34Value, ' '+Arg+' ');
  RunWindows4;
  WriteColourAt(10, (Val2 + 1), ConfFlag33Value, '´DELÃ');
  ColourRect(11, (Val2 + 1), 13, (Val2 + 1), ConfFlag34Value);
  MainFlag18Value := ConfFlag35Value;
  if (Val3>1) then
    Idx := 2
  else
    Idx := 1;
  Idx2 := Idx;
  DrawConfig;
  repeat
    PaintConfig;
    MoveCursor(2, Val4);
    LastKeyIndex := ReadKeyCode;
    WriteAt(1, Val4, ' '+PadRight(PString(@Buf4[Idx].f)^, 13));
    if (LastKeyIndex<>27) then
    begin
      case LastKeyIndex of
        328:
          DrawConfig2;
        336:
          ConfigFindFileName;
        329:
        begin
          if (Idx>1) then
          begin
            dec(Idx, Val2);
            if (Idx<1) then
              Idx := 1;
            Idx2 := 1;
            DrawConfig;
          end;
        end;
        337:
        begin
          if (Val3>Idx) then
          begin
            inc(Idx, Val2);
            if (Val3<Idx) then
              Idx := Val3;
            if (Val2<Val3) then
              Idx2 := Val2
            else
              Idx2 := Val3;
            DrawConfig;
          end;
        end;
        327:
        begin
          if (Idx>1) then
          begin
            Idx := 1;
            Idx2 := 1;
            DrawConfig;
          end;
        end;
        335:
        begin
          if (Val3>Idx) then
          begin
            if (Val2<Val3) then
              Idx2 := Val2
            else
              Idx2 := Val3;
            Idx := Val3;
            DrawConfig;
          end;
        end;
        339:
        begin
          if ((Val3>1) and ((Idx>1) and (pos('-deleted', PString(@Buf4[Idx].f)^)=0))) then
          begin
            if (ConfirmChoice('Delete '+ExpandEnv(Arg2)+PString(@Buf4[Idx].f)^, 0, 0)<>0) then
            begin
              assign(ConfBuf10View, ExpandEnv(Arg2)+PString(@Buf4[Idx].f)^);
              erase(ConfBuf10View);
              if (ioresult=0) then
                Buf5[Idx] := '-deleted-'
              else
                ShowErrorMessage('Could not delete file', 1);
            end;
            DrawConfig;
          end;
        end;
      end;
    end;
  until ((LastKeyIndex=27) or (LastKeyIndex=13));
  if ((LastKeyIndex<>27) and (PString(@Buf4[Idx].f)^<>'-deleted-')) then
  begin
    TStr12(Arg4) := copy(PString(@Buf4[Idx].f)^, 1, 8);
    if (Idx=1) then
    begin
      Val := 0;
      if ShowTermUtil3(Val, 'Filename', 2) then
        TStr12(Arg4) := Temp2
      else
        TStr12(Arg4) := Temp4;
      if (string(Arg4)='.'+Arg3) then
        TStr12(Arg4) := Temp4;
    end;
    ConfNum7Index := pos('.', string(Arg4));
    if (ConfNum7Index<>0) then
      delete(string(Arg4), ConfNum7Index, 255);
  end;
  CloseWindow;
  LastKeyIndex := 0;
end;
{ Run config. }
procedure RunConfig2(var Arg4);
begin
  RunConfig('Phonebooks', InfoBuf64Text, 'FON', Arg4);
end;
{ Dispatch config. }
procedure DispatchConfig(Arg3: byte; var Arg4);
var Val5: byte;
  Val6: byte;
begin
  Val6 := 0;
  for Val5 := 1 to 17 do
  begin
    if (BaudRatesBuffer[Val5]=longint(Arg4)) then
      Val6 := 1;
  end;
  if ((Val6=0) and (Arg3<>1)) then
    longint(Arg4) := 2400
  else
  begin
    case Arg3 of
      1:
      begin
        if (longint(Arg4)<1) then
          longint(Arg4) := 1
        else
        begin
          if (longint(Arg4)>115200) then
            longint(Arg4) := 115200;
        end;
      end;
      2:
      begin
        if (longint(Arg4)<110) then
          longint(Arg4) := 110
        else
        begin
          if (longint(Arg4)>9600) then
            longint(Arg4) := 9600;
        end;
      end;
      3:
      begin
        if ((longint(Arg4)<>300) and ((longint(Arg4)<>1200) and ((longint(Arg4)<>2400) and ((longint(Arg4)<>4800) and ((
  longint(
  Arg4)<>9600) and ((longint(Arg4)<>19200) and ((longint(Arg4)<>38400) and ((longint(Arg4)<>64000) and (longint(
  Arg4)<>128000))))))))) then
          longint(Arg4) := 2400;
      end;
      4:
      begin
        if (longint(Arg4)<300) then
          longint(Arg4) := 300;
      end;
    end;
  end;
end;
{ Device setup settings and help. }
procedure ShowConfigDevice(Arg3: integer; var Arg4);
var Val5: byte;
  Val6: byte;
  ParamView: byte absolute Arg3;
begin
  ConfFlagValue := 0;
  for Val5 := 1 to 10 do
  begin
    if (StarFlag15Buffer[Val5].f=0) then
      ConfFlag8Buffer[Val5] := 0;
  end;
  Val5 := 10;
  while (StarFlag15Buffer[Val5].f=0) do
    dec(Val5);
  if (Val5=0) then
    Val5 := 1;
  OpenWindow(ParamView, 7, (ParamView + 23), (Val5 + 8), ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Device ');
  MainFlag18Value := ConfFlag35Value;
  for ParamView := 1 to 10 do
    WriteAt(2, ParamView, PString(@StarFlag15Buffer[ParamView].f)^);
  Val6 := byte(Arg4);
  SetHelpTopic('COMMUNIC.HLP', '^hDevice setup^n');
  HelpBuf4Ptr := @ShowContextHelp;
  if (PickItem(1, Val5, Val6, ConfFlag39Value, 1, 0, 0)=13) then
    byte(Arg4) := Val6
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Window for COMport. }
procedure ShowConfig(Arg3: integer; var Arg4);
var ParamView: byte absolute Arg3;
begin
  OpenWindow(ParamView, 8, (ParamView + 12), 17, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' COMport ');
  MainFlag18Value := ConfFlag35Value;
  for ParamView := 1 to 8 do
    WriteAt(4, ParamView, 'COM '+LongStr(ParamView));
  ColourRect(8, 1, 8, 8, ConfFlag37Value);
  ConfFlag48Value := byte(Arg4);
  for ParamView := 1 to 8 do
    ConfFlag19Buffer[ParamView] := (ParamView + 48);
  SetHelpTopic('COMMUNIC.HLP', '');
  HelpBuf4Ptr := @ShowContextHelp;
  if (PickItem(1, 8, ConfFlag48Value, ConfFlag39Value, 1, 0, 0)=13) then
    byte(Arg4) := ConfFlag48Value
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Baudrate settings and help. }
procedure ShowConfigBaud(Arg5: byte; var Arg6; Arg4: byte);
var Val5: byte;
  Temp5: TStr10;
  Val7: byte absolute Temp5;
  Temp6: string absolute Temp5;
begin
  OpenWindow(Arg5, 2, (Arg5 + 13), 20, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' BaudRate ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(4, 1, 'Define');
  if (Arg4=3) then
  begin
    HighSpeedCount := 64000;
    ConfFlag7Word := 62464;
    ConnectRatesIndex := 1;
  end
  else
  begin
    HighSpeedCount := 57600;
    ConfFlag7Word := 49664;
    ConnectRatesIndex := 1;
  end;
  for Arg5 := 2 to 17 do
    WriteAt(4, Arg5, NumberField(BaudRatesBuffer[Arg5], 6));
  DispatchConfig(Arg4, Arg6);
  Val5 := 1;
  for Arg5 := 1 to 17 do
  begin
    if (BaudRatesBuffer[Arg5]=longint(Arg6)) then
      Val5 := Arg5;
  end;
  ConfFlagValue := 0;
  if (Arg4<>1) then
  begin
    ConfFlag9Value := 0;
    ConfFlag10Value := 0;
    ConfFlag14Value := 0;
    ConfFlag15Value := 0;
    ConfFlag16Value := 0;
    ConfFlag18Value := 0;
  end;
  case Arg4 of
    2:
    begin
      for Arg5 := 14 to 17 do
        ConfFlag8Buffer[Arg5] := 0;
    end;
    3:
    begin
      ConfFlag9Value := 0;
      ConfFlag11Value := 0;
    end;
    4:
    begin
      ConfFlag9Value := 0;
      ConfFlag11Value := 0;
    end;
  end;
  ConfFlag20Value := 68;
  ConfFlag23Value := 51;
  ConfFlag25Value := 50;
  ConfFlag27Value := 52;
  ConfFlag28Value := 54;
  ConfFlag29Value := 57;
  ConfFlag30Value := 56;
  ConfFlag31Value := 55;
  ConfBuf6Value := 53;
  PutCellAttr(4, 1, ConfFlag37Value);
  PutCellAttr(7, 4, ConfFlag37Value);
  PutCellAttr(7, 6, ConfFlag37Value);
  PutCellAttr(7, 9, ConfFlag37Value);
  PutCellAttr(7, 13, ConfFlag37Value);
  PutCellAttr(6, 14, ConfFlag37Value);
  PutCellAttr(6, 15, ConfFlag37Value);
  PutCellAttr(6, 16, ConfFlag37Value);
  PutCellAttr(6, 17, ConfFlag37Value);
  SetHelpTopic('COMMUNIC.HLP', '^hBaudrate^n');                         { Select help for this screen. }
  HelpBuf4Ptr := @ShowContextHelp;
  if (PickItem(1, 17, Val5, ConfFlag39Value, 1, 0, 0)=13) then
  begin
    if (Val5<>1) then
      longint(Arg6) := BaudRatesBuffer[Val5]
    else
    begin
      Temp5 := LongStr(longint(Arg6));
      LastKeyIndex := ShowTermUtil2(Val7, 'New Baud', 10, ConfigCharsView);
      if (word(LastKeyIndex)<>65535) then
      begin
        longint(Arg6) := StrUtilParseNumber(Temp6);
        DispatchConfig(Arg4, Arg6);
      end;
    end;
  end
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Databits settings and help. }
procedure ShowConfig2(Arg3: byte; var Arg4);
begin
  OpenWindow(Arg3, 5, (Arg3 + 13), 10, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' DataBits ');
  MainFlag18Value := ConfFlag35Value;
  for Arg3 := 1 to 4 do
    WriteAt(7, Arg3, LongStr((Arg3 + 4)));
  ConfFlag48Value := (byte(Arg4) - 4);
  for Arg3 := 1 to 4 do
    PutCellAttr(7, Arg3, ConfFlag37Value);
  ConfFlag20Value := 53;
  ConfFlag21Value := 54;
  ConfFlag22Value := 55;
  ConfFlag23Value := 56;
  SetHelpTopic('COMMUNIC.HLP', '^hDatabits^n');
  HelpBuf4Ptr := @ShowContextHelp;
  if (PickItem(1, 4, ConfFlag48Value, ConfFlag39Value, 1, 0, 0)=13) then
    byte(Arg4) := (ConfFlag48Value + 4)
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Stopbits settings and help. }
procedure ShowConfig3(Arg3: byte; var Arg4);
begin
  OpenWindow(Arg3, 7, (Arg3 + 13), 10, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' StopBits ');
  MainFlag18Value := ConfFlag35Value;
  for Arg3 := 1 to 2 do
    WriteAt(7, Arg3, LongStr(Arg3));
  for Arg3 := 1 to 2 do
    PutCellAttr(7, Arg3, ConfFlag37Value);
  ConfFlag48Value := byte(Arg4);
  ConfFlag20Value := 49;
  ConfFlag21Value := 50;
  SetHelpTopic('COMMUNIC.HLP', '^hStopbits^n');
  HelpBuf4Ptr := @ShowContextHelp;
  if (PickItem(1, 2, ConfFlag48Value, ConfFlag39Value, 1, 0, 0)=13) then
    byte(Arg4) := ConfFlag48Value
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Parity settings and help. }
procedure ShowConfig4(Arg5: byte; var Arg6; Arg4: byte);
begin
  case byte(Arg6) of
    78:
      ConfFlag48Value := 1;
    69:
      ConfFlag48Value := 2;
    79:
      ConfFlag48Value := 3;
    77:
      ConfFlag48Value := 4;
    83:
      ConfFlag48Value := 5;
  end;
  OpenWindow(Arg5, 6, (Arg5 + 11), 12, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Parity ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(4, 1, 'None');
  WriteAt(4, 2, 'Even');
  WriteAt(4, 3, 'Odd');
  WriteAt(4, 4, 'Mark');
  WriteAt(4, 5, 'Space');
  ColourRect(4, 1, 4, 5, ConfFlag37Value);
  if (Arg4<>1) then
  begin
    if (ConfFlag48Value>3) then
    begin
      ConfFlag48Value := 1;
      byte(Arg6) := 78;
    end;
    ConfFlagValue := 0;
    ConfFlag12Value := 0;
    ConfFlag13Value := 0;
  end;
  ConfFlag20Value := 78;
  ConfFlag21Value := 69;
  ConfFlag22Value := 79;
  ConfFlag23Value := 77;
  ConfFlag24Value := 83;
  SetHelpTopic('COMMUNIC.HLP', '^hParity^n');                           { Select help for this screen. }
  HelpBuf4Ptr := @ShowContextHelp;
  if (PickItem(1, 5, ConfFlag48Value, ConfFlag39Value, 1, 0, 0)=13) then
  begin
    case ConfFlag48Value of
      1:
        byte(Arg6) := 78;
      2:
        byte(Arg6) := 69;
      3:
        byte(Arg6) := 79;
      4:
        byte(Arg6) := 77;
      5:
        byte(Arg6) := 83;
    end;
  end
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Window for Communication. }
procedure ShowConfigDevice2;
var Val5: byte;
  Val6: byte;
begin
  OpenWindow((ScreenColsValue - 35), 2, (ScreenColsValue - 2), 22, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Communication ');
  RunWindows4;
  WriteColourAt(0, 3, ConfFlag33Value, 'Ã'+RepeatChar(196, 32)+'´');
  ProcessWindows(10, 1, 10, 2, 179);
  WriteAt(10, 0, ConfFlag3Ch);
  WriteAt(10, 3, 'Á');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Current');
  WriteAt(2, 2, 'Device');
  WriteAt(2, 4, 'Device');
  WriteAt(2, 5, 'Port             A  57600,8N1');
  WriteAt(2, 6, 'Baud             B  38400,8N1');
  WriteAt(2, 7, 'Databit          C  19200,8N1');
  WriteAt(2, 8, 'Parity           D   9600,8N1');
  WriteAt(2, 9, 'Stopbit          E   2400,8N1');
  WriteAt(2, 10, 'Save             F   1200,8N1');
  WriteAt(2, 12, 'COM1             G  57600,7E1');
  WriteAt(2, 13, 'COM2             H  38400,7E1');
  WriteAt(2, 14, 'COM3             I  19200,7E1');
  WriteAt(2, 15, 'COM4             J   9600,7E1');
  WriteAt(2, 16, 'COM5             K   2400,7E1');
  WriteAt(2, 17, 'COM6             L   1200,7E1');
  WriteAt(2, 18, 'COM7');
  WriteAt(2, 19, 'COM8');
  ColourRect(5, 12, 5, 19, ConfFlag37Value);
  ColourRect(19, 5, 19, 10, ConfFlag37Value);
  ColourRect(19, 12, 19, 17, ConfFlag37Value);
  PutCellAttr(4, 10, ConfFlag37Value);
  WriteColourAt(16, 3, ConfFlag33Value, 'Â');
  ProcessWindows(16, 4, 16, 19, 179);
  WriteAt(16, 20, ConfFlag4Ch);
  WriteAt(0, 11, 'Ã'+RepeatChar(196, 15)+'´');
  Val6 := ConfFlag54Value;
  ConfFlag52Value := 3;
  repeat
    WriteColourAt(12, 1, ConfFlag36Value, 'COM'+LongStr(ConfFlag54Value)+','+NumberField(ConfLong2Count, 6)+','+LongStr(
  ConfFlag55Value)+ConfFlag57Ch+LongStr(
  ConfFlag56Value));
    WriteAt(12, 2, PadRight(PString(@StarFlag15Buffer[MainFlag16Value].f)^, 20));
    MoveCursor(12, 1);
    ConfFlag2Value := 1;
    for ConfNum7Index := 1 to 8 do
      ConfNumBuffer[ConfNum7Index] := (ConfNum7Index + 48);
    for ConfNum7Index := 9 to 20 do
      ConfNumBuffer[ConfNum7Index] := ((ConfNum7Index + 65) - 9);
    ConfFlag26Value := 86;
    SetHelpTopic('COMMUNIC.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(4, 7, ConfFlag52Value, ConfFlag39Value, 1, 15, 0);
    if (LastKeyIndex<>27) then
    begin
      if (LastKeyIndex=13) then
      begin
        case ConfFlag52Value of
          1:
          begin
            Val5 := MainFlag16Value;
            ShowConfigDevice((ScreenColsValue - 31), MainFlag16Value);
            if ((word(LastKeyIndex)<>65535) and (Val5<>MainFlag16Value)) then
            begin
              RunTermUtil6;
              SetTermUtil9(MainFlag16Value);
            end;
            ConfLong3Count := ConfLong2Count;
          end;
          2:
            ShowConfig((ScreenColsValue - 20), ConfFlag54Value);
          3:
          begin
            ShowConfigBaud((ScreenColsValue - 20), ConfLong2Value, ConfFlag53Value);
            ConfLong3Count := ConfLong2Count;
          end;
          4:
            ShowConfig2((ScreenColsValue - 20), ConfFlag55Value);
          5:
            ShowConfig4((ScreenColsValue - 20), ConfFlag57Value, ConfFlag53Value);
          6:
            ShowConfig3((ScreenColsValue - 20), ConfFlag56Value);
          7:
          begin
            InfoBuf13Value := MainFlag16Value;
            ConfFlag32Buffer[InfoBuf13Value].f := ConfFlag54Value;
            InfoBuf13Buffer[InfoBuf13Value].f := ConfLong2Count;
            ConfFlag40Buffer[InfoBuf13Value].f := ConfFlag55Value;
            ConfFlag41Buffer[InfoBuf13Value].f := ConfFlag57Value;
            ConfNum4Buffer[InfoBuf13Value].f := ConfFlag56Value;
            TermUtilAssignFile3(0);
            ShowErrorMessage('Parameters saved in startup configuration', 1);
          end;
        end;
      end
      else
      begin
        case LastKeyWord of
          49..57:
            ConfFlag54Value := (LastKeyIndex - 48);
          65..76:
          begin
            if (LastKeyWord<71) then
            begin
              ConfFlag55Value := 8;
              ConfFlag56Value := 1;
              ConfFlag57Value := 78;
            end
            else
            begin
              ConfFlag55Value := 7;
              ConfFlag56Value := 1;
              ConfFlag57Value := 69;
              dec(LastKeyIndex, 6);
            end;
            case LastKeyIndex of
              65:
                ConfLong2Count := 57600;
              66:
                ConfLong2Count := 38400;
              67:
                ConfLong2Count := 19200;
              68:
                ConfLong2Count := 9600;
              69:
                ConfLong2Count := 2400;
              70:
                ConfLong2Count := 1200;
            end;
            DispatchConfig(ConfFlag53Value, ConfLong2Value);
            ConfLong3Count := ConfLong2Count;
          end;
        end;
      end;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
  if (Val6<>ConfFlag54Value) then
    RunTermUtil6;
  ReportTermUtilAddress;
  LastKeyIndex := 0;
end;
{ Default terminal settings and help. }
procedure ShowConfigTerminal(var Arg3; Arg6: byte; Arg4: byte);
begin
  OpenWindow((ScreenColsValue - 66), 2, (ScreenColsValue - 2), 19, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Change Terminal ');
  MainFlag18Value := ConfFlag35Value;
  for ConfNum7Index := 1 to 16 do
    WriteAt(2, ConfNum7Value, PadRight(GetDialogsTerminal(ConfFlag44Buffer[ConfNum7Index].f), 51)+PString(
  @ConfBuf9Buffer[ConfNum7Index].f)^);
  MainFlag18Value := ConfFlag33Value;
  WriteAt(14, 0, ConfFlag3Ch);
  WriteAt(14, 17, ConfFlag4Ch);
  ColourRect(14, 1, 14, 16, ConfFlag33Value);
  if (Arg4=0) then
    WriteColourAt(1, byte(Arg3), ConfFlag37Value, SetuFlag17Ch);
  ConfFlag48Value := byte(Arg3);
  SetHelpTopic('EMULATIO.HLP', '^hDefault terminal^n');
  HelpBuf4Ptr := @ShowContextHelp;
  ConfFlag2Value := 1;
  ConfNum2Index := 32;
  LastKeyIndex := PickItem(1, 16, ConfFlag48Value, ConfFlag39Value, 1, 13, 0);
  CloseWindow;
  if (LastKeyIndex<>27) then
  begin
    byte(Arg3) := ConfFlag48Value;
    if (Arg4=0) then
    begin
      ReportTermUtil(byte(Arg3));
      if (Arg6<>0) then
        PositionTermUtil5;
      KeysFlag20Value := ConfFlag45Buffer[byte(Arg3)].f;
      ConfFlag50Value := 1;
    end;
  end
  else
    LastKeyWord := 65535;
end;
{ Window for Change Emulation. }
procedure ShowConfig5(var Arg4);
begin
  OpenWindow((ScreenColsValue - 66), 2, (ScreenColsValue - 2), 15, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Change Emulation ');
  MainFlag18Value := ConfFlag35Value;
  for ConfNum7Index := 1 to 12 do
    WriteAt(2, ConfNum7Value, GetDialogsTerminal(ConfNum7Value));
  MainFlag18Value := ConfFlag33Value;
  WriteAt(14, 0, ConfFlag3Ch);
  WriteAt(14, 13, ConfFlag4Ch);
  ColourRect(14, 1, 14, 12, ConfFlag33Value);
  ConfFlag48Value := byte(Arg4);
  ConfFlagValue := 0;
  ConfFlag17Value := 0;
  SetHelpTopic('EMULATIO.HLP', '');
  HelpBuf4Ptr := @ShowContextHelp;
  LastKeyIndex := PickItem(1, 12, ConfFlag48Value, ConfFlag39Value, 1, 13, 0);
  CloseWindow;
  if (LastKeyIndex=13) then
    byte(Arg4) := ConfFlag48Value;
end;
{ Dial prefix/suffix settings and help. }
procedure ShowConfigDial(var Arg4);
var Val5: byte;
begin
  Val5 := byte(Arg4);
  OpenWindow(24, 10, 61, 17, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Dial prefix ');
  MainFlag18Value := ConfFlag36Value;
  for ConfNum7Index := 1 to 6 do
    WriteAt(2, ConfNum7Value, LongStr(ConfNum7Word)+' ³ '+PString(@ModeBuf15Buffer[ConfNum7Index].f)^);
  WriteAt(4, 0, ConfFlag3Ch);
  WriteAt(4, 7, ConfFlag4Ch);
  ColourRect(4, 0, 4, 7, ConfFlag33Value);
  ColourRect(2, 1, 2, 6, ConfFlag37Value);
  WriteColourAt(28, 7, ConfFlag34Value, ' E Edit ');
  repeat
    for ConfNum7Index := 1 to 6 do
      ConfFlag19Buffer[ConfNum7Index] := (ConfNum7Index + 48);
    SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    HelpBuf4Ptr := @ShowContextHelp;
    ConfFlag2Value := 1;
    ConfNum2Index := 69;
    ConfNum3Index := 32;
    LastKeyIndex := PickItem(1, 6, Val5, ConfFlag39Value, 1, 3, 0);
    if (LastKeyIndex=27) then
      LastKeyWord := 65535
    else
    begin
      if ((LastKeyIndex=69) or (LastKeyIndex=32)) then
      begin
        GetTermUtil(6, Val5, 30, ModeBuf15Buffer2[Val5]);
        LastKeyIndex := 0;
      end
      else
        byte(Arg4) := Val5;
    end;
  until ((LastKeyIndex=13) or (word(LastKeyIndex)=65535));
  CloseWindow;
end;
{ Dial prefix/suffix settings and help. }
procedure ShowConfigDial2(var Arg4);
begin
  ConfFlag49Value := byte(Arg4);
  OpenWindow(24, 11, 56, 15, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Dial suffix ');
  MainFlag18Value := ConfFlag36Value;
  for ConfNum7Index := 1 to 3 do
    WriteAt(2, ConfNum7Value, LongStr(ConfNum7Word)+' ³ '+PString(@ConfBuf7Buffer[ConfNum7Index].f)^);
  WriteAt(4, 0, ConfFlag3Ch);
  WriteAt(4, 4, ConfFlag4Ch);
  ColourRect(4, 0, 4, 4, ConfFlag33Value);
  ColourRect(2, 1, 2, 3, ConfFlag37Value);
  WriteColourAt(23, 4, ConfFlag34Value, ' E Edit ');
  repeat
    for ConfNum7Index := 1 to 3 do
      ConfFlag19Buffer[ConfNum7Index] := (ConfNum7Index + 48);
    SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    HelpBuf4Ptr := @ShowContextHelp;
    ConfFlag2Value := 1;
    ConfNum2Index := 69;
    ConfNum3Index := 32;
    LastKeyIndex := PickItem(1, 3, ConfFlag49Value, ConfFlag39Value, 1, 3, 0);
    if (LastKeyIndex=27) then
      LastKeyWord := 65535
    else
    begin
      if ((LastKeyIndex=69) or (LastKeyIndex=32)) then
      begin
        GetTermUtil(6, ConfFlag49Value, 25, ConfBuf7Buffer2[ConfFlag49Value]);
        LastKeyIndex := 0;
      end
      else
        byte(Arg4) := ConfFlag49Value;
    end;
  until ((LastKeyIndex=13) or (word(LastKeyIndex)=65535));
  CloseWindow;
end;
{ Save the screen for the dialogue. }
function ShowConfigProtocol(var Arg3; Arg4: TStr40): integer;
begin
  if (ConfFlag51Value<>0) then
    byte(Arg3) := 2;
  ConfNum8Index := 0;
  for ConfNum7Index := 1 to 9 do
  begin
    if (ProtFlag20Buffer[ConfNum7Index].f<>0) then
      inc(ConfNum8Index);
  end;
  for ConfNum7Index := 10 to 21 do
  begin
    if (ProtFlag6Buffer[ConfNum7Index].f<>0) then
      inc(ConfNum8Index);
  end;
  if (ConfNum8Index=0) then
  begin
    ShowErrorMessage('You must enable at least one protocol', 1);
    ShowConfigProtocol := 27;
  end
  else
  begin
    OpenWindow((ScreenColsValue - 65), 1, (ScreenColsValue - 1), (ConfNum8Index + 2), ConfFlag33Value, ConfFlag35Value, 3,
  1, ConfFlag34Value, Arg4);
    UILong4Index := 0;
    for ConfNum7Index := 1 to 9 do
    begin
      if (ProtFlag20Buffer[ConfNum7Index].f<>0) then
      begin
        inc(UILong4Index);
        WriteColourAt(2, UILong4Value, ConfFlag36Value, ProtFlag21Buffer2[ConfNum7Index].f);
        WriteColourAt(4, UILong4Value, ConfFlag35Value, GetDialogsProtocol(ConfNum7Value));
        ConfFlag19Buffer[UILong4Index] := ProtFlag21Buffer[ConfNum7Index].f;
      end;
    end;
    for ConfNum7Index := 10 to 21 do
    begin
      if (ProtFlag6Buffer[ConfNum7Index].f<>0) then
      begin
        inc(UILong4Index);
        WriteColourAt(2, UILong4Value, ConfFlag36Value, ConfFlag42Buffer2[ConfNum7Index].f);
        WriteColourAt(4, UILong4Value, ConfFlag35Value, ProtBuf2Buffer[ConfNum7Index].f);
        WriteAt(25, UILong4Value, ProtBuf3Buffer[ConfNum7Index].f);
        ConfFlag19Buffer[UILong4Index] := ConfFlag42Buffer[ConfNum7Index].f;
      end;
    end;
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(23, 1, 23, ConfNum8Value, 179);
    PutCellChar(23, 0, ConfFlag3Value);
    PutCellChar(23, (ConfNum8Index + 1), ConfFlag4Value);
    UILong4Index := 0;
    ConfFlag49Value := byte(Arg3);
    for ConfNum7Index := 1 to 21 do
    begin
      dec(ConfFlag49Value);
      if (ConfNum7Word<=9) then
        InfoFlag169Value := ProtFlag20Buffer[ConfNum7Index].f
      else
        InfoFlag169Value := ProtFlag6Buffer[ConfNum7Index].f;
      if (InfoFlag169Value<>0) then
        inc(UILong4Index);
      if (ConfFlag49Value=0) then
        ConfNum7Index := 21;
    end;
    ConfFlag49Value := UILong4Value;
    if (ConfFlag49Value>ConfNum8Word) then
      ConfFlag49Value := ConfNum8Value;
    SetHelpTopic('PROTOCOL.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    ConfNum8Index := PickItem(1, ConfNum8Value, ConfFlag49Value, ConfFlag39Value, 1, 22, 0);
    UILong4Index := 0;
    for ConfNum7Index := 1 to 21 do
    begin
      inc(UILong4Index);
      if (ConfNum7Word<=9) then
        InfoFlag169Value := ProtFlag20Buffer[ConfNum7Index].f
      else
        InfoFlag169Value := ProtFlag6Buffer[ConfNum7Index].f;
      if (InfoFlag169Value<>0) then
      begin
        dec(ConfFlag49Value);
        if (ConfFlag49Value=0) then
          ConfNum7Index := 21;
      end;
    end;
    if (ConfNum8Index<>27) then
      byte(Arg3) := UILong4Value;
    ShowConfigProtocol := ConfNum8Index;
    CloseWindow;
  end;
end;
{ Allocate the work area. }
procedure ConfigAllocBufferMemory;
begin
  if (maxavail<24000) then
    TermUIWriteLine('Not enough memory for scrollback buffer', 1);
  if (maxavail<((longint(ConfNum5Word) * 2) + 50000)) then
    ConfNum5Index := 10000;
  getmem(ShellEntryPtr, ConfNum5Index);
  getmem(ShellExitPtr, ConfNum5Index);
  UINum9Index := 0;
  for ConfNum8Word := 0 to (ConfNum5Word - 1) do
  begin
    PDataView(ShellEntryPtr)^.Buf2[ConfNum8Index] := 32;
    PDataView(ShellExitPtr)^.Buf2[ConfNum8Index] := MainFlag8Value;
  end;
end;
{ Main address settings and help. }
procedure ShowConfigUser(var Arg4);
begin
  OpenWindow((CentreColValue - 32), 3, (CentreColValue + 33), 14, ConfFlag33Value, ConfFlag35Value, 1, 2, ConfFlag34Value,
  ' Select user profile ');
  MainFlag18Value := ConfFlag33Value;
  WriteAt(10, 0, 'Â');
  WriteAt(10, 11, 'Á');
  ProcessWindows(10, 1, 10, 10, 179);
  ConfNum8Index := 0;
  for ConfNum7Index := 1 to 10 do
  begin
    WriteColourAt(2, ConfNum7Value, ConfFlag35Value, 'User '+NumberField(ConfNum7Word, 2));
    WriteColourAt(13, ConfNum7Value, ConfFlag36Value, PadRight(FormatTermUtil3(ImpoNumBuffer[ConfNum7Index].f), 21)+
  PString(@UserBuf24Buffer[ConfNum7Index].f)^);
    if GetTermUtil6(ImpoNumBuffer[ConfNum7Index].f) then
    begin
      ConfFlagValue := 0;
      ConfFlag8Buffer[ConfNum7Index] := 0;
      inc(ConfNum8Index);
    end;
  end;
  if (ConfNum8Word>9) then
    LastKeyIndex := ReadKeyCode
  else
  begin
    SetHelpTopic('POINTSYS.HLP', '^hMain address^n');
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 10, Arg4, ConfFlag39Value, 1, 9, 0);
  end;
  ConfFlag47Value := ConfFlag46Value;
  ConfFlagValue := 1;
  CloseWindow;
  LastKeyIndex := 0;
end;
{ Download manager settings and help. }
procedure ShowConfigDownload(var Arg4);
begin
  OpenWindow((ScreenColsValue - 58), 8, (ScreenColsValue - 2), 13, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Download path ');
  MainFlag18Value := ConfFlag33Value;
  WriteAt(4, 0, ConfFlag3Ch);
  WriteAt(4, 5, ConfFlag4Ch);
  ProcessWindows(4, 1, 4, 4, 179);
  WriteColourAt(47, 5, ConfFlag34Value, ' E Edit ');
  MainFlag18Value := ConfFlag35Value;
  for ConfNum7Index := 1 to 3 do
  begin
    WriteColourAt(2, ConfNum7Value, ConfFlag37Value, LongStr(ConfNum7Word));
    WriteColourAt(6, ConfNum7Value, ConfFlag36Value, PString(@ConfBuf8Buffer[ConfNum7Index].f)^);
  end;
  WriteColourAt(2, 4, ConfFlag37Value, '4');
  WriteColourAt(6, 4, ConfFlag35Value, 'Use wildcards');
  WriteColourAt(22, 4, ConfFlag36Value, YesNo(ConfFlag43Value));
  ConfFlag48Value := byte(Arg4);
  repeat
    for ConfNum7Index := 1 to 4 do
      ConfFlag19Buffer[ConfNum7Index] := (ConfNum7Index + 48);
    SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
    HelpBuf4Ptr := @ShowContextHelp;
    ConfFlag2Value := 1;
    ConfNum2Index := 69;
    LastKeyIndex := PickItem(1, 4, ConfFlag48Value, ConfFlag39Value, 1, 3, 0);
    if (LastKeyIndex<>27) then
    begin
      if (LastKeyIndex=69) then
      begin
        if (ConfFlag48Value<4) then
        begin
          repeat
            ConfNum8Index := RunWinPick4(6, ConfFlag48Value, ConfFlag36Value, ConfFlag38Value, 45,
  ConfBuf8Buffer2[ConfFlag48Value], (AllCharsView-ModemCharsView));
            ConfBuf8Buffer2[ConfFlag48Value] := AddBackslash(TrimChars(PString(@ConfBuf8Buffer[ConfFlag48Value].f)^,
  [32]));
          until TermUIFindFileDirectory(PString(@ConfBuf8Buffer[ConfFlag48Value].f)^);
        end;
        LastKeyIndex := 0;
      end
      else
      begin
        if (ConfFlag48Value=4) then
        begin
          ToggleYesNo(22, 4, ConfFlag43Value);
          LastKeyIndex := 0;
        end
        else
        begin
          if (LastKeyIndex=13) then
            byte(Arg4) := ConfFlag48Value;
        end;
      end;
    end;
  until ((LastKeyIndex=13) or (LastKeyIndex=27));
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Init strings settings and help. }
function ShowConfigSend(var Arg6; Arg4: byte): integer;
var Val8: byte;
begin
  OpenWindow((CentreColValue - 27), 3, (CentreColValue + 27), 9, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Select init string ');
  if (Arg4<>0) then
  begin
    WriteColourAt(6, 6, ConfFlag33Value, ConfFlag6Ch+' S Send all strings   Press Space to edit '+ConfFlag5Ch);
    ColourRect(7, 6, 48, 6, ConfFlag34Value);
  end
  else
  begin
    WriteColourAt(16, 6, ConfFlag33Value, ConfFlag6Ch+' Press Space to edit '+ConfFlag5Ch);
    ColourRect(17, 6, 37, 6, ConfFlag34Value);
  end;
  MainFlag18Value := ConfFlag36Value;
  for ConfNum7Index := 1 to 5 do
    WriteAt(2, ConfNum7Value, PString(@ConfNum6Buffer[ConfNum7Index].f)^);
  Val8 := byte(Arg6);
  repeat
    ConfFlag2Value := 1;
    ConfNum2Index := 32;
    if (Arg4<>0) then
      ConfNum3Index := 83;
    SetHelpTopic('MODEMDIA.HLP', '^hInit strings^n');
    HelpBuf4Ptr := @ShowContextHelp;
    LastKeyIndex := PickItem(1, 5, Val8, ConfFlag39Value, 1, 53, 0);
    if (LastKeyIndex=13) then
      byte(Arg6) := Val8
    else
    begin
      if (LastKeyIndex=32) then
      begin
        LastKeyIndex := RunWinPick4(2, Val8, ConfFlag36Value, ConfFlag38Value, 50, ConfNum6Buffer2[Val8], AllCharsView);
        LastKeyIndex := 0;
      end;
    end;
  until ((LastKeyIndex=27) or ((LastKeyIndex=13) or (GetWinPick10(LastKeyIndex)=83)));
  CloseWindow;
  ShowConfigSend := LastKeyIndex;
  LastKeyIndex := 0;
end;
end.
