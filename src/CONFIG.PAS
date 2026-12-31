{ Main configuration menu, upload/batch menus. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Config;
interface
uses TTypes;
procedure RunConfig3(Arg: TStr12; Arg2: TStr128; Arg3: TStr8; Arg4: byte; var Arg5);
procedure RunConfig2(var Arg);
procedure DispatchConfig(Arg: byte; var Arg2);
procedure ShowConfigDevice(Arg: word; var Arg2);
procedure ShowConfig(Arg: word; var Arg2);
procedure ShowConfigBaud(Arg: byte; var Arg2; Arg3: byte);
procedure ShowConfig2(Arg: word; var Arg2);
procedure ShowConfig3(Arg: word; var Arg2);
procedure ShowConfig4(Arg: word; var Arg2; Arg3: byte);
procedure ShowConfigDevice2;
procedure ShowConfigTerminal(var Arg; Arg2: byte; Arg3: byte);
procedure ShowConfig5(var Arg);
procedure ShowConfigDial(var Arg);
procedure ShowConfigDial2(var Arg);
function RunConfig5(var Arg; Arg2: TStr40; Arg3: byte): word;
procedure ConfigAllocBufferMemory;
procedure ShowConfigUser(var Arg);
function GetConfig(Arg: byte): string;
procedure ShowConfigDownload(var Arg);
function ShowConfigSend(var Arg; Arg2: byte): word;
function RunConfig4: word;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUI, TermUtil, TermEng, FileMgr, FileUtil, ApUart, ApAbsPcl,
  WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..70] of byte end; PField=^TBlock0;
  TBlock02=array[1..2] of TByteArray71; PField2=^TBlock02;
TBlock03=TStr12; PField3=^TBlock03;
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: byte; f: array[1..70] of byte end)
end; PField4=^TBlock1;
  TBlock12=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: TStr65; f: array[1..5] of byte end)
end; PField5=^TBlock12;
  TBlock13=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of TStr70) end; PField6=^TBlock13;
  TBlock2=record case byte of 0: (p: array[0..1] of byte; v: array[1..2] of record v: byte; f: array[1..70] of byte end)
end; PField7=^TBlock2;
  TBlock43=record case byte of 0: (p: array[0..66] of byte; v: array[1..2] of record v: longint; f: array[1..67] of byte
end) end; PField8=^TBlock43;
  TBlock545=record case byte of 0: (p: array[0..1348] of byte; v: byte) end; PField9=^TBlock545;
var
  ConfFlagPtr: pointer absolute ConfFlag;
  ConfBufView: ZSet absolute ConfBuf;
  ConfBuf2View: ZSet absolute ConfBuf2;
  ConfBuf3View: ZSet absolute ConfBuf3;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  ConfBuf4Buffer: array[0..1] of longint absolute ConfBuf4;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag5Buffer: array[0..1] of byte absolute ConfFlag5;
  ConfFlag15Buffer: array[0..1] of byte absolute ConfFlag15;
  ConfBuf5Buffer: array[0..1] of word absolute ConfBuf5;
  ConfNumCount: longint absolute ConfNum;
  UITotalPtr: pointer absolute UITotal;
  DialAddrCount: longint absolute DialAddr;
  Slot7: array[0..1] of record v: byte; f: array[1..55] of byte end absolute HostFlag25;
  Slot8: array[0..1] of record v: byte; f: array[1..55] of byte end absolute HostFlag26;
  HostFlag26Buffer: array[0..1] of TStr55 absolute HostFlag26;
  Slot9: array[0..1] of record v: word; f: array[1..2] of byte end absolute TranFlag13;
  Slot10: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  Slot11: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag32;
  Slot12: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag33;
  Slot13: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfBuf6;
  MainFlag6Word: word absolute MainFlag6;
  DialFlag13Buffer: array[0..1] of TStr50 absolute DialFlag13;
  Slot14: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf4;
  Slot15: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf5;
  Slot16: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ConfFlag34;
  Slot17: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag10;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  Slot18: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag30;
  Slot19: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag31;
  Slot20: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ConfFlag35;
  ConfBuf8Buffer: array[0..1] of TStr28 absolute ConfBuf8;
  Slot21: array[0..1] of record v: byte; f: array[1..28] of byte end absolute ProtFlag33;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  UserBuf9Buffer: array[0..1] of TStr189 absolute UserBuf9;
  Slot22: array[0..1] of record v: TByteArray8; f: array[1..182] of byte end absolute ImpoBuf;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag8Text: string absolute ImpoFlag8;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  ConfTotal5Value: byte absolute ConfTotal5;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run config. }
procedure RunConfig3(Arg: TStr12; Arg2: TStr128; Arg3: TStr8; Arg4: byte; var Arg5);
var
  Buf194: array[1..836] of byte; Val: byte; Buf195: array[1..2] of record v: longint; f: array[1..13] of byte end
  absolute Val; Buf196: array[1..13] of byte; Buf197: array[1..2] of record v: TStr12; f: array[1..4] of byte end
  absolute Buf196; Buf198: array[1..2] of TStr16 absolute Buf196; Buf199: array[1..2] of TByteArray17 absolute Buf196;
  Val2: byte absolute Buf196; Temp: TStr12 absolute Buf196; Buf200: array[1..18] of byte; Temp2: TByteArray17 absolute
  Buf200; Buf201: array[1..10] of byte; Temp3: TStr8 absolute Buf201; Val3: byte; Val4: byte absolute Val3; Val5: byte;
  Val6: byte absolute Val5; Buf202: array[1..2] of byte; Idx: integer absolute Buf202; Buf203: array[1..2] of byte; Val7:
  byte absolute Buf203; Idx2: integer absolute Buf203; Total8: longint absolute Buf203; Val8: byte; Val9: byte absolute
  Val8; Buf204: array[1..3] of byte; Idx3: integer absolute Buf204; Buf205: array[1..2] of byte; Idx4: integer absolute
  Buf205;
  { Paint config. }
  procedure PaintConfig;
  begin
    ColourRect(1, Val7, 14, Val7, ConfFlag31);
  end;
  { Write the text in the active window. }
  procedure DrawConfig;
  begin
    if Val6<=Val4 then begin
      for CallNum := 1 to Val6 do begin
        WriteAt(1, CallNumValue, ' '+PadRight(Buf198[CallNum], 13));
      end;
    end else begin
      for CallNum := 1 to Val4 do begin
        if Val6>=((Idx - Idx2) + CallNum) then begin
          WriteAt(1, CallNumValue, ' '+PadRight(Buf198[word((Idx - Idx2) + CallNum)], 13));
        end else begin
          ProcessWindows2(1, CallNumValue, 14, CallNumValue, SetuFlag10, 32);
        end;
      end;
    end;
  end;
  { Allow for the current screen height. }
  procedure DrawConfig2;
  begin
    if Idx2>1 then begin
      dec(Idx2);
      dec(Idx);
      PaintConfig;
    end else begin
      if Idx>1 then begin
        DispatchWindows(2, 1, 1, 14, ScreenRows - 5, 1, UserFlag9);
        dec(Idx);
        WriteAt(1, Val7, ' '+PadRight(Buf198[Idx], 13));
        PaintConfig;
      end else begin
        Idx2 := Val4;
        Idx := Val6;
        DrawConfig;
      end;
    end;
  end;
  { Confirm Delete. }
  procedure ConfigFindFileName;
  begin
    if Val6>Idx then begin
      if Val4>Idx2 then begin
        inc(Idx2);
        inc(Idx);
        PaintConfig;
      end else begin
        DispatchWindows(1, 1, 1, 14, ScreenRows - 5, 1, UserFlag9);
        inc(Idx);
        WriteAt(1, Val7, ' '+PadRight(Buf198[Idx], 13));
        PaintConfig;
      end;
    end else begin
      Total8 := 65537;
      DrawConfig;
    end;
  end;
begin
  Temp3 := string(Arg5);
  fillchar(Temp, 850, 0);
  Temp := '<-New-name->';
  Val6 := 1;
  findfirst(ExpandEnv(Arg2)+'*.'+Arg3, 32, SearchRec(ConfBuf9View));
  while (DosStatus=0) and (Val6<50) do begin
    inc(Val6);
    Buf197[Val6].v := FidoFlag28Text;
    Buf195[Val6].v := DialTotal5;
    findnext(SearchRec(ConfBuf9View));
  end;
  if SetuFlag67<>0 then begin
    for Idx3 := 3 to Val6 do begin
      for Idx4 := Val6 downto Idx3 do begin
        if Buf198[Idx4 - 1]>Buf198[Idx4] then begin
          Temp2 := Buf199[Idx4];
          Buf199[Idx4] := Buf199[Idx4 - 1];
          Buf199[Idx4 - 1] := Temp2;
        end;
      end;
    end;
  end else begin
    for Idx3 := 3 to Val6 do begin
      for Idx4 := Val6 downto Idx3 do begin
        if (Buf195[Idx4 - 1].v)<Buf195[Idx4].v then begin
          Temp2 := Buf199[Idx4];
          Buf199[Idx4] := Buf199[Idx4 - 1];
          Buf199[Idx4 - 1] := Temp2;
        end;
      end;
    end;
  end;
  Val4 := ScreenRows - 5;
  if Val6<Val4 then begin
    Val4 := Val6;
  end;
  if Arg3='KDB' then begin
    CallNum := 2;
  end else begin
    CallNum := 1;
  end;
  if XferFlag8<>0 then begin
    Val9 := 2;
  end else begin
    Val9 := ScreenCols - 17;
  end;
  ShowTermUtil4;
  OpenWindow(Val9, 2, Val9 + 15, Val4 + 3, ConfFlag30, UserFlag9, 1, CallNumValue, HostFlag27, ' '+Arg+' ');
  RunWindows4;
  WriteColourAt(10, Val4 + 1, ConfFlag30, '´DELÃ');
  ColourRect(11, Val4 + 1, 13, Val4 + 1, HostFlag27);
  UserFlag50 := UserFlag9;
  if Val6>1 then begin
    Idx := 2;
  end else begin
    Idx := 1;
  end;
  Idx2 := Idx;
  DrawConfig;
  repeat
    PaintConfig;
    MoveCursor(2, Val7);
    if WinPFlag7<>0 then begin
      RunMouseDrv15;
    end;
    while GetMouseDrv3=0 do begin
      if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
        RunTermUI7(1);
      end;
      RunTaskEnv2;
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end else begin
      LastKey := GetMouseDrv2;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    RunMouseDrv16;
    WriteAt(1, Val7, ' '+PadRight(Buf198[Idx], 13));
    if LastKey<>27 then begin
      case LastKey of
        61184: begin
          CallNum := PhonFlag10 - 2;
          if Val6>=CallNum then begin
            LastKey := 13;
            Idx := CallNum;
          end;
        end;
        328: begin
          DrawConfig2;
        end;
        336: begin
          ConfigFindFileName;
        end;
        329: begin
          if Idx>1 then begin
            dec(Idx, Val4);
            if Idx<1 then begin
              Idx := 1;
            end;
            Idx2 := 1;
            DrawConfig;
          end;
        end;
        337: begin
          if Val6>Idx then begin
            inc(Idx, Val4);
            if Val6<Idx then begin
              Idx := Val6;
            end;
            if Val4<Val6 then begin
              Idx2 := Val4;
            end else begin
              Idx2 := Val6;
            end;
            DrawConfig;
          end;
        end;
        327: begin
          if Idx>1 then begin
            Idx := 1;
            Idx2 := 1;
            DrawConfig;
          end;
        end;
        335: begin
          if Val6>Idx then begin
            if Val4<Val6 then begin
              Idx2 := Val4;
            end else begin
              Idx2 := Val6;
            end;
            Idx := Val6;
            DrawConfig;
          end;
        end;
        339: begin
          if (Val6>1) and (Idx>1) and (pos('-deleted', Buf198[Idx])=0) then begin
            if (ConfirmChoice('Delete '+ExpandEnv(Arg2)+Buf198[Idx], 0, 0))<>0 then begin
              assign(ImpoArea5, ExpandEnv(Arg2)+Buf198[Idx]);
              erase(ImpoArea5);
              if ioresult=0 then begin
                Buf197[Idx].v := '-deleted-';
              end else begin
                ShowErrorMessage('Could not delete file', 1);
              end;
            end;
            DrawConfig;
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=13);
  if (LastKey<>27) and (Buf198[Idx]<>'-deleted-') then begin
    if Arg4=0 then begin
      TStr12(Arg5) := copy(Buf198[Idx], 1, 8);
    end else begin
      TStr12(Arg5) := copy(Buf198[Idx], 1, 12);
    end;
    if Idx=1 then begin
      Val2 := 0;
      if ShowTermUtil3(Temp, 'Filename', 2)<>0 then begin
        TStr12(Arg5) := Temp;
      end else begin
        TStr12(Arg5) := Temp3;
      end;
      if string(Arg5)='.'+Arg3 then begin
        TStr12(Arg5) := Temp3;
      end;
    end;
    if Arg4=0 then begin
      CallNum := pos('.', string(Arg5));
      if CallNum<>0 then begin
        delete(string(Arg5), CallNum, 255);
      end;
    end;
  end;
  CloseWindow;
  CloseTermUtil;
  LastKey := 0;
end;
{ Run config. }
procedure RunConfig2(var Arg);
begin
  RunConfig3('Phonebooks', PhonArea2, 'FON', 0, Arg);
end;
{ Dispatch config. }
procedure DispatchConfig(Arg: byte; var Arg2);
var
  Val10: byte;
  Val11: byte absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
begin
  Val13 := 0;
  for Val11 := 1 to 18 do begin
    if ConfBuf4Buffer[Val11]=longint(Arg2) then begin
      Val13 := 1;
    end;
  end;
  if (Val13=0) and (Arg<>1) then begin
    longint(Arg2) := 2400;
  end else begin
    case Arg of
      1: begin
        if longint(Arg2)<1 then begin
          longint(Arg2) := 1;
        end else begin
          if longint(Arg2)>115200 then begin
            longint(Arg2) := 115200;
          end;
        end;
      end;
      2: begin
        if longint(Arg2)<110 then begin
          longint(Arg2) := 110;
        end else begin
          if longint(Arg2)>9600 then begin
            longint(Arg2) := 9600;
          end;
        end;
      end;
      3: begin
        if (longint(Arg2)<>300) and (longint(Arg2)<>1200) and (longint(Arg2)<>2400) and (longint(Arg2)<>4800) and (
  longint(
Arg2)<>9600) and (longint(Arg2)<>19200) and (longint(Arg2)<>38400) and (longint(Arg2)<>64000) and (longint(Arg2)<>128000)
  then
begin
          longint(Arg2) := 2400;
        end;
      end;
      4: begin
        if longint(Arg2)<300 then begin
          longint(Arg2) := 300;
        end;
      end;
    end;
  end;
end;
{ Device setup settings and help. }
procedure ShowConfigDevice(Arg: word; var Arg2);
var
  Val10: byte;
  Val11: byte absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
begin
  ConfFlag2 := 0;
  for Val11 := 1 to 10 do begin
    if Slot8[Val11].v=0 then begin
      ConfFlag5Buffer[Val11] := 0;
    end;
  end;
  Val11 := 10;
  while Slot8[Val11].v=0 do begin
    dec(Val11);
  end;
  if Val11=0 then begin
    Val11 := 1;
  end;
  ShowTermUtil4;
  OpenWindow(TFieldRec(Arg).v, 7, (TFieldRec(Arg).v) + 23, Val11 + 8, ConfFlag30, UserFlag9, 3, 1, HostFlag27,
  ' Device ');
  UserFlag50 := UserFlag9;
  for TFieldRec(Arg).v := 1 to 10 do begin
    WriteAt(2, TFieldRec(Arg).v, HostFlag26Buffer[TFieldRec(Arg).v]);
  end;
  Val13 := byte(Arg2);
  SetHelpTopic('COMMUNIC.HLP', '^hDevice setup^n');                     { Select help for this screen. }
  HelpBufPtr := @ShowContextHelp;
  if PickItem(1, Val11, Val13, ConfFlag31, 1, 0, 0)=13 then begin
    byte(Arg2) := Val13;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  CloseTermUtil;
end;
{ Window for COMport. }
procedure ShowConfig(Arg: word; var Arg2);
begin
  ShowTermUtil4;
  OpenWindow(TFieldRec(Arg).v, 8, (TFieldRec(Arg).v) + 12, 17, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' COMport ');
  UserFlag50 := UserFlag9;
  for TFieldRec(Arg).v := 1 to 8 do begin
    WriteAt(4, TFieldRec(Arg).v, 'COM '+LongStr(TFieldRec(Arg).v));
  end;
  ColourRect(8, 1, 8, 8, FileFlag14);
  FileFlag32 := byte(Arg2);
  for TFieldRec(Arg).v := 1 to 8 do begin
    ConfFlag15Buffer[TFieldRec(Arg).v] := (TFieldRec(Arg).v) + 48;
  end;
  SetHelpTopic('COMMUNIC.HLP', '');
  HelpBufPtr := @ShowContextHelp;
  if PickItem(1, 8, FileFlag32, ConfFlag31, 1, 0, 0)=13 then begin
    byte(Arg2) := FileFlag32;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  CloseTermUtil;
end;
{ Baudrate settings and help. }
procedure ShowConfigBaud(Arg: byte; var Arg2; Arg3: byte);
var
  Val10: byte;
  Val11: byte absolute Val10;
  Buf206: array[1..11] of byte;
  Temp4: TStr10 absolute Buf206;
begin
  ShowTermUtil4;
  OpenWindow(Arg, 2, Arg + 13, 21, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' BaudRate ');
  UserFlag50 := UserFlag9;
  WriteAt(4, 1, 'Define');
  if Arg3=3 then begin
    ConfTotal := 64000;
    ConfTotal2 := 128000;
  end else begin
    ConfTotal := 57600;
    ConfTotal2 := 115200;
  end;
  for Arg := 2 to 18 do begin
    WriteAt(4, Arg, NumberField(ConfBuf4Buffer[Arg], 6));
  end;
  DispatchConfig(Arg3, Arg2);
  Val11 := 1;
  for Arg := 1 to 18 do begin
    if ConfBuf4Buffer[Arg]=longint(Arg2) then begin
      Val11 := Arg;
    end;
  end;
  ConfFlag2 := 0;
  if Arg3<>1 then begin
    ConfFlag6 := 0;
    ConfFlag7 := 0;
    ConfFlag10 := 0;
    SetuFlag5 := 0;
    ConfFlag11 := 0;
    ConfFlag13 := 0;
    ConfFlag14 := 0;
  end;
  case Arg3 of
    2: begin
      for Arg := 14 to 18 do begin
        ConfFlag5Buffer[Arg] := 0;
      end;
    end;
    3: begin
      ConfFlag6 := 0;
      ConfFlag8 := 0;
    end;
    4: begin
      ConfFlag6 := 0;
      ConfFlag8 := 0;
    end;
  end;
  ConfFlag16 := 68;
  ConfFlag19 := 51;
  ConfFlag21 := 50;
  ConfFlag23 := 52;
  ConfFlag24 := 54;
  ConfFlag25 := 57;
  ConfFlag26 := 56;
  ConfFlag27 := 48;
  ConfFlag28 := 55;
  ConfFlag29 := 53;
  PutCellAttr(4, 1, FileFlag14);
  PutCellAttr(7, 4, FileFlag14);
  PutCellAttr(7, 6, FileFlag14);
  PutCellAttr(7, 9, FileFlag14);
  PutCellAttr(7, 13, FileFlag14);
  PutCellAttr(6, 14, FileFlag14);
  PutCellAttr(6, 15, FileFlag14);
  PutCellAttr(6, 16, FileFlag14);
  PutCellAttr(6, 17, FileFlag14);
  PutCellAttr(6, 18, FileFlag14);
  repeat
    SetHelpTopic('COMMUNIC.HLP', '^hBaudrate^n');                       { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 18, Val11, ConfFlag31, 1, 0, 0);
    if LastKey=13 then begin
      if Val11<>1 then begin
        longint(Arg2) := ConfBuf4Buffer[Val11];
        if (Arg3=1) and (longint(Arg2)>=57600) and (ConfFlag4=0) and (ClassifyUart(Slot9[ConfFlag36].v, 1)<>4) then begin
          TimeTermUtil4('WARNING! No FIFO buffer (16550A) detected and baudrate above 38400', 50, 1);
          SetHelpTopic('COMMUNIC.HLP', '^hWhen to use');
          HelpBufPtr := @ShowContextHelp;
          if ConfirmChoice('F1 for information. Select a lower baudrate ?', 1, 1)<>0 then begin
            LastKey := 0;
          end else begin
            LastKey := 13;
          end;
        end;
      end else begin
        Temp4 := LongStr(longint(Arg2));
        LastKey := ShowTermUtil2(Temp4, 'New Baud', 10, ConfBufView);
        if LastKey<>65535 then begin
          longint(Arg2) := LeadingNumber(Temp4);
          DispatchConfig(Arg3, Arg2);
        end;
      end;
    end else begin
      LastKey := 65535;
    end;
  until (LastKey=13) or (LastKey=65535) or (LastKey=27);
  CloseWindow;
  CloseTermUtil;
end;
{ Databits settings and help. }
procedure ShowConfig2(Arg: word; var Arg2);
begin
  ShowTermUtil4;
  OpenWindow(TFieldRec(Arg).v, 5, (TFieldRec(Arg).v) + 13, 10, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' DataBits ');
  UserFlag50 := UserFlag9;
  for TFieldRec(Arg).v := 1 to 4 do begin
    WriteAt(7, TFieldRec(Arg).v, LongStr((TFieldRec(Arg).v) + 4));
  end;
  FileFlag32 := byte(Arg2) - 4;
  for TFieldRec(Arg).v := 1 to 4 do begin
    PutCellAttr(7, TFieldRec(Arg).v, FileFlag14);
  end;
  ConfFlag16 := 53;
  ConfFlag17 := 54;
  ConfFlag18 := 55;
  ConfFlag19 := 56;
  SetHelpTopic('COMMUNIC.HLP', '^hDatabits^n');
  HelpBufPtr := @ShowContextHelp;
  if PickItem(1, 4, FileFlag32, ConfFlag31, 1, 0, 0)=13 then begin
    byte(Arg2) := FileFlag32 + 4;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  CloseTermUtil;
end;
{ Stopbits settings and help. }
procedure ShowConfig3(Arg: word; var Arg2);
begin
  ShowTermUtil4;
  OpenWindow(TFieldRec(Arg).v, 7, (TFieldRec(Arg).v) + 13, 10, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' StopBits ');
  UserFlag50 := UserFlag9;
  for TFieldRec(Arg).v := 1 to 2 do begin
    WriteAt(7, TFieldRec(Arg).v, LongStr(TFieldRec(Arg).v));
  end;
  for TFieldRec(Arg).v := 1 to 2 do begin
    PutCellAttr(7, TFieldRec(Arg).v, FileFlag14);
  end;
  FileFlag32 := byte(Arg2);
  ConfFlag16 := 49;
  ConfFlag17 := 50;
  SetHelpTopic('COMMUNIC.HLP', '^hStopbits^n');
  HelpBufPtr := @ShowContextHelp;
  if PickItem(1, 2, FileFlag32, ConfFlag31, 1, 0, 0)=13 then begin
    byte(Arg2) := FileFlag32;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  CloseTermUtil;
end;
{ Parity settings and help. }
procedure ShowConfig4(Arg: word; var Arg2; Arg3: byte);
begin
  case byte(Arg2) of
    78: begin
      FileFlag32 := 1;
    end;
    69: begin
      FileFlag32 := 2;
    end;
    79: begin
      FileFlag32 := 3;
    end;
    77: begin
      FileFlag32 := 4;
    end;
    83: begin
      FileFlag32 := 5;
    end;
  end;
  ShowTermUtil4;
  OpenWindow(TFieldRec(Arg).v, 6, (TFieldRec(Arg).v) + 11, 12, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Parity ');
  UserFlag50 := UserFlag9;
  WriteAt(4, 1, 'None');
  WriteAt(4, 2, 'Even');
  WriteAt(4, 3, 'Odd');
  WriteAt(4, 4, 'Mark');
  WriteAt(4, 5, 'Space');
  ColourRect(4, 1, 4, 5, FileFlag14);
  if Arg3<>1 then begin
    if FileFlag32>3 then begin
      FileFlag32 := 1;
      byte(Arg2) := 78;
    end;
    ConfFlag2 := 0;
    ConfFlag9 := 0;
    SetuFlag4 := 0;
  end;
  ConfFlag16 := 78;
  ConfFlag17 := 69;
  ConfFlag18 := 79;
  ConfFlag19 := 77;
  ConfFlag20 := 83;
  SetHelpTopic('COMMUNIC.HLP', '^hParity^n');                           { Select help for this screen. }
  HelpBufPtr := @ShowContextHelp;
  if PickItem(1, 5, FileFlag32, ConfFlag31, 1, 0, 0)=13 then begin
    case FileFlag32 of
      1: begin
        byte(Arg2) := 78;
      end;
      2: begin
        byte(Arg2) := 69;
      end;
      3: begin
        byte(Arg2) := 79;
      end;
      4: begin
        byte(Arg2) := 77;
      end;
      5: begin
        byte(Arg2) := 83;
      end;
    end;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
  CloseTermUtil;
end;
{ Window for Communication. }
procedure ShowConfigDevice2;
var
  Val10: byte;
  Val11: byte absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
begin
  ShowTermUtil4;
  OpenWindow(ScreenCols - 35, 2, ScreenCols - 2, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Communication ');
  RunWindows4;
  WriteColourAt(0, 3, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 32)+chr(SmarFlag4));
  ProcessWindows(10, 1, 10, 2, DialFlag4);
  WriteAt(10, 0, chr(UserFlag3));
  WriteAt(10, 3, 'Á');
  UserFlag50 := UserFlag9;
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
  ColourRect(5, 12, 5, 19, FileFlag14);
  ColourRect(19, 5, 19, 10, FileFlag14);
  ColourRect(19, 12, 19, 17, FileFlag14);
  PutCellAttr(4, 10, FileFlag14);
  WriteColourAt(16, 3, ConfFlag30, 'Â');
  ProcessWindows(16, 4, 16, 19, DialFlag4);
  WriteAt(16, 20, chr(UserFlag4));
  WriteAt(0, 11, chr(SmarFlag3)+RepeatChar(TranFlag, 15)+chr(SmarFlag4));
  Val13 := ConfFlag36;
  ProtFlag40 := 3;
  repeat
    WriteColourAt(12, 1, SetuFlag10, 'COM'+LongStr(ConfFlag36)+','+NumberField(ConfTotal5, 6)+','+LongStr(ConfFlag37)+chr(
  ConfFlag39)+
LongStr(ConfFlag38));
    WriteAt(12, 2, PadRight(HostFlag26Buffer[XferFlag22], 20));
    MoveCursor(12, 1);
    ConfFlag3 := 1;
    for CallNum := 1 to 8 do begin
      ConfBuf5Buffer[CallNum] := CallNum + 48;
    end;
    for CallNum := 9 to 20 do begin
      ConfBuf5Buffer[CallNum] := (CallNum + 65) - 9;
    end;
    ConfFlag22 := 86;
    SetHelpTopic('COMMUNIC.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(4, 7, ProtFlag40, ConfFlag31, 1, 15, 0);
    if LastKey<>27 then begin
      if LastKey=13 then begin
        case ProtFlag40 of
          1: begin
            Val11 := XferFlag22;
            ShowConfigDevice(ScreenCols - 31, XferFlag22);
            if (LastKey<>65535) and (Val11<>XferFlag22) then begin
              RunTermEng7;
              SetTermEng9(XferFlag22);
            end;
            DialTotal6 := ConfTotal5;
          end;
          2: begin
            ShowConfig(ScreenCols - 20, ConfFlag36);
          end;
          3: begin
            ShowConfigBaud(ScreenCols - 20, ConfTotal5Value, EngFlag40);
            DialTotal6 := ConfTotal5;
          end;
          4: begin
            ShowConfig2(ScreenCols - 20, ConfFlag37);
          end;
          5: begin
            ShowConfig4(ScreenCols - 20, ConfFlag39, EngFlag40);
          end;
          6: begin
            ShowConfig3(ScreenCols - 20, ConfFlag38);
          end;
          7: begin
            ImpoFlag := XferFlag22;
            Slot7[ImpoFlag].v := ConfFlag36;
            Slot10[ImpoFlag].v := ConfTotal5;
            Slot11[ImpoFlag].v := ConfFlag37;
            Slot12[ImpoFlag].v := ConfFlag39;
            Slot13[ImpoFlag].v := ConfFlag38;
            TermUtilAssignFile3(0);
            ShowErrorMessage('Parameters saved in startup configuration', 1);
          end;
        end;
      end else begin
        case LastKey of
          49..57: begin
            ConfFlag36 := LastKey - 48;
          end;
          65..76: begin
            if LastKey<71 then begin
              ConfFlag37 := 8;
              ConfFlag38 := 1;
              ConfFlag39 := 78;
            end else begin
              ConfFlag37 := 7;
              ConfFlag38 := 1;
              ConfFlag39 := 69;
              dec(LastKey, 6);
            end;
            case LastKey of
              65: begin
                ConfTotal5 := 57600;
              end;
              66: begin
                ConfTotal5 := 38400;
              end;
              67: begin
                ConfTotal5 := 19200;
              end;
              68: begin
                ConfTotal5 := 9600;
              end;
              69: begin
                ConfTotal5 := 2400;
              end;
              70: begin
                ConfTotal5 := 1200;
              end;
            end;
            DispatchConfig(EngFlag40, ConfTotal5Value);
            DialTotal6 := ConfTotal5;
          end;
        end;
      end;
    end;
  until LastKey=27;
  CloseWindow;
  CloseTermUtil;
  if Val13<>ConfFlag36 then begin
    RunTermEng7;
  end;
  ReportTermEngAddress(1);
  LastKey := 0;
end;
{ Default terminal settings and help. }
procedure ShowConfigTerminal(var Arg; Arg2: byte; Arg3: byte);
begin
  ShowTermUtil4;
  OpenWindow(ScreenCols - 66, 2, ScreenCols - 2, 19, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Change Terminal ');
  UserFlag50 := UserFlag9;
  for CallNum := 1 to 16 do begin
    WriteAt(2, CallNumValue, PadRight(DialogsGet2(Slot20[CallNum].v), 51)+ConfBuf8Buffer[CallNum]);
  end;
  UserFlag50 := ConfFlag30;
  WriteAt(14, 0, chr(UserFlag3));
  WriteAt(14, 17, chr(UserFlag4));
  ColourRect(14, 1, 14, 16, ConfFlag30);
  if Arg3=0 then begin
    WriteColourAt(1, byte(Arg), FileFlag14, chr(FileFlag15));
  end;
  FileFlag32 := byte(Arg);
  SetHelpTopic('EMULATIO.HLP', '^hDefault terminal^n');
  HelpBufPtr := @ShowContextHelp;
  ConfFlag3 := 1;
  ConfNum := 32;
  LastKey := PickItem(1, 16, FileFlag32, ConfFlag31, 1, 13, 0);
  CloseWindow;
  CloseTermUtil;
  if LastKey<>27 then begin
    byte(Arg) := FileFlag32;
    if Arg3=0 then begin
      ReportTermUtil(byte(Arg));
      if Arg2<>0 then begin
        PositionTermUtil5;
      end;
      KeysFlag24 := Slot21[byte(Arg)].v;
      SetuFlag87 := 1;
    end;
  end else begin
    LastKey := 65535;
  end;
end;
{ Window for Change Emulation. }
procedure ShowConfig5(var Arg);
begin
  ShowTermUtil4;
  OpenWindow(ScreenCols - 66, 2, ScreenCols - 2, 15, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Change Emulation ');
  UserFlag50 := UserFlag9;
  for CallNum := 1 to 12 do begin
    WriteAt(2, CallNumValue, DialogsGet2(CallNumValue));
  end;
  UserFlag50 := ConfFlag30;
  WriteAt(14, 0, chr(UserFlag3));
  WriteAt(14, 13, chr(UserFlag4));
  ColourRect(14, 1, 14, 12, ConfFlag30);
  FileFlag32 := byte(Arg);
  ConfFlag2 := 0;
  ConfFlag12 := 0;
  SetHelpTopic('EMULATIO.HLP', '');
  HelpBufPtr := @ShowContextHelp;
  LastKey := PickItem(1, 12, FileFlag32, ConfFlag31, 1, 13, 0);
  CloseWindow;
  CloseTermUtil;
  if LastKey=13 then begin
    byte(Arg) := FileFlag32;
  end;
end;
{ Dial prefix/suffix settings and help. }
procedure ShowConfigDial(var Arg);
var
  Val10: byte;
  Val11: byte absolute Val10;
begin
  Val11 := byte(Arg);
  ShowTermUtil4;
  OpenWindow(24, 10, 61, 17, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Dial prefix ');
  UserFlag50 := SetuFlag10;
  for CallNum := 1 to 6 do begin
    WriteAt(2, CallNumValue, LongStr(CallNum)+' '+chr(DialFlag4)+' '+DialArea29Buffer[CallNum]);
  end;
  WriteAt(4, 0, chr(UserFlag3));
  WriteAt(4, 7, chr(UserFlag4));
  ColourRect(4, 0, 4, 7, ConfFlag30);
  ColourRect(2, 1, 2, 6, FileFlag14);
  WriteColourAt(28, 7, HostFlag27, ' E Edit ');
  repeat
    for CallNum := 1 to 6 do begin
      ConfFlag15Buffer[CallNum] := CallNum + 48;
    end;
    SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    HelpBufPtr := @ShowContextHelp;
    ConfFlag3 := 1;
    ConfNumCount := 2097221;
    LastKey := PickItem(1, 6, Val11, ConfFlag31, 1, 3, 0);
    if LastKey=27 then begin
      LastKey := 65535;
    end else begin
      if (LastKey=69) or (LastKey=32) then begin
        GetTermEng3(6, Val11, 30, DialArea29Buffer[Val11]);
        DialArea29Buffer[Val11] := TrimRight(DialArea29Buffer[Val11]);
        LastKey := 0;
      end else begin
        byte(Arg) := Val11;
      end;
    end;
  until (LastKey=13) or (LastKey=65535);
  CloseWindow;
  CloseTermUtil;
end;
{ Dial prefix/suffix settings and help. }
procedure ShowConfigDial2(var Arg);
begin
  KeysFlag19 := byte(Arg);
  ShowTermUtil4;
  OpenWindow(24, 11, 56, 15, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Dial suffix ');
  UserFlag50 := SetuFlag10;
  for CallNum := 1 to 3 do begin
    WriteAt(2, CallNumValue, LongStr(CallNum)+' '+chr(DialFlag4)+' '+ConfBuf7Buffer[CallNum]);
  end;
  WriteAt(4, 0, chr(UserFlag3));
  WriteAt(4, 4, chr(UserFlag4));
  ColourRect(4, 0, 4, 4, ConfFlag30);
  ColourRect(2, 1, 2, 3, FileFlag14);
  WriteColourAt(23, 4, HostFlag27, ' E Edit ');
  repeat
    for CallNum := 1 to 3 do begin
      ConfFlag15Buffer[CallNum] := CallNum + 48;
    end;
    SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');
    HelpBufPtr := @ShowContextHelp;
    ConfFlag3 := 1;
    ConfNumCount := 2097221;
    LastKey := PickItem(1, 3, KeysFlag19, ConfFlag31, 1, 3, 0);
    if LastKey=27 then begin
      LastKey := 65535;
    end else begin
      if (LastKey=69) or (LastKey=32) then begin
        GetTermEng3(6, KeysFlag19, 25, ConfBuf7Buffer[KeysFlag19]);
        LastKey := 0;
      end else begin
        byte(Arg) := KeysFlag19;
      end;
    end;
  until (LastKey=13) or (LastKey=65535);
  CloseWindow;
  CloseTermUtil;
end;
{ Run config. }
function RunConfig4: word;
var
  Val14: byte;
  Val15: byte absolute Val14;
  Buf207: array[1..5] of byte;
  Total9: longint absolute Buf207;
  Addr: pointer absolute Buf207;
  Val16: byte;
  Val17: byte absolute Val16;
  { Display the text with its screen attribute. }
  procedure DrawConfig3(Val18: byte);
  var
    Buf208: array[1..14] of byte;
    Temp5: TStr12 absolute Buf208;
  begin
    if (PField4(Total9)^.v[Val18].v)=0 then begin
      Temp5 := '           ';
    end else begin
      Temp5 := StrUtilCopyText3(PField8(Total9)^.v[Val18].v, 11);
    end;
    if (PField(Total9)^[Val18].v)<>0 then begin
      Val17 := FileFlag15;
    end else begin
      Val17 := 32;
    end;
    WriteColourAt(1, Val18, UserFlag9, chr(Val17)+PadRight(PField6(Total9)^.v[Val18], 65)+Temp5+' ');
  end;
  { Display the text with its screen attribute. }
  procedure DrawConfig4;
  var
    Buf209: array[1..4] of byte;
    Total10: longint absolute Buf209;
  begin
    Total10 := 0;
    for CallNum := 1 to 20 do begin
      inc(Total10, PField8(Total9)^.v[CallNum].v);
    end;
    WriteColourAt(65, 22, FileFlag14, StrUtilCopyText3(Total10, 13));
    Total10 := 0;
    for CallNum := 1 to 20 do begin
      if (PField(Total9)^[CallNum].v)<>0 then begin
        inc(Total10, PField8(Total9)^.v[CallNum].v);
      end;
    end;
    WriteColourAt(65, 23, FileFlag14, StrUtilCopyText3(Total10, 13));
  end;
  { Batch upload settings and help. }
  procedure ConfigAllocBufferUpload;
  begin
    for CallNum := 1 to 20 do begin
      PField5(Total9)^.v[CallNum].v := copy(PField6(Total9)^.v[CallNum], 1, 65);
      DrawConfig3(CallNumValue);
    end;
    DrawConfig4;
  end;
begin
  RunConfig4 := 27;
  if maxavail<8192 then begin
    ShowErrorMessage('Not enough memory', 1);
  end else begin
    FileNum2 := 1600;
    getmem(Addr, 1420);
    fillchar(Addr^, 1420, 0);
    if TermUtilAssignFile('UPLOAD.TXT')<>0 then begin
      CallNum := 0;
      {$I+}while ((byte(eof(PhonStream)))=0) and (CallNum<20) do begin{$I-}
        {$I+}inc(CallNum); {$I-}
        {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
        PField5(Total9)^.v[CallNum].v := TrimLeft(copy(ImpoFlag8Text, 1, 65));
        if ((PField4(Total9)^.v[CallNum].v)<>0) and ((PField7(Total9)^.v[CallNum].v)=35) then begin
          delete(PField6(Total9)^.v[CallNum], 1, 1);
          PField(Total9)^[CallNum].v := 1;
        end;
        PField8(Total9)^.v[CallNum].v := FileLength(PField6(Total9)^.v[CallNum]);
        if (PField8(Total9)^.v[CallNum].v)<0 then begin
          PField8(Total9)^.v[CallNum].v := 0;
        end;
      end;
      {$I+}close(PhonStream); {$I-}
    end;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Batch upload ');
    WriteColourAt(0, 21, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 78)+chr(SmarFlag4));
    WriteAt(57, 21, 'Â');
    WriteAt(57, 24, chr(UserFlag4));
    WriteColourAt(2, 22, UserFlag9, 'Space=Tag/untag      E=Edit  Del/Ins   F=Filemanager   '+chr(DialFlag4)+' Total');
    WriteAt(2, 23, 'Return=Upload file   U=Upload tagged   A=Upload all    '+chr(DialFlag4)+' Tagged');
    ColourRect(2, 22, 6, 22, SetuFlag10);
    PutCellAttr(23, 22, SetuFlag10);
    ColourRect(31, 22, 33, 22, SetuFlag10);
    ColourRect(35, 22, 37, 22, SetuFlag10);
    ColourRect(41, 22, 41, 23, SetuFlag10);
    ColourRect(57, 22, 57, 23, ConfFlag30);
    ColourRect(2, 23, 7, 23, SetuFlag10);
    PutCellAttr(23, 23, SetuFlag10);
    ConfigAllocBufferUpload;
    Val15 := 1;
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hBatch upload^n');                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      ConfFlag3 := 1;
      ConfNumCount := 22216774;
      SetuTotal := 2097490;
      ConfTotal3 := 5570629;
      ConfTotal4 := 2752577;
      PhonTotal := 2949163;
      LastKey := PickItem(1, 20, Val15, ConfFlag31, 1, 0, 0);
      if LastKey=13 then begin
        if (PField4(Total9)^.v[Val15].v)<>0 then begin
          ApAbsPclSetStatus2(XferAddr, ConfFlag, FileNum2);
          ApAbsPclSetStatus3(XferAddr, ConfFlagPtr, PField6(Total9)^.v[Val15]);
          LastKey := 13;
        end else begin
          LastKey := 0;
        end;
      end else begin
        if LastKey=42 then begin
          for CallNum := 1 to 20 do begin
            if (PField(Total9)^[CallNum].v)<>0 then begin
              PField(Total9)^[CallNum].v := 0;
            end else begin
              if (PField4(Total9)^.v[CallNum].v)<>0 then begin
                PField(Total9)^[CallNum].v := 1;
              end;
            end;
          end;
          ConfigAllocBufferUpload;
        end else begin
          if LastKey=43 then begin
            for CallNum := 1 to 20 do begin
              if (PField4(Total9)^.v[CallNum].v)<>0 then begin
                PField(Total9)^[CallNum].v := 1;
              end;
            end;
            ConfigAllocBufferUpload;
          end else begin
            if LastKey=45 then begin
              for CallNum := 1 to 20 do begin
                PField(Total9)^[CallNum].v := 0;
              end;
              ConfigAllocBufferUpload;
            end else begin
              if LastKey=85 then begin
                FidoFlag25 := 0;
                for CallNum := 1 to 20 do begin
                  if ((PField(Total9)^[CallNum].v)<>0) and ((PField4(Total9)^.v[CallNum].v)<>0) then begin
                    if FidoFlag25=0 then begin
                      ApAbsPclSetStatus2(XferAddr, ConfFlag, FileNum2);
                      FidoFlag25 := 1;
                    end;
                    ApAbsPclSetStatus3(XferAddr, ConfFlagPtr, PField6(Total9)^.v[CallNum]);
                  end;
                end;
                if FidoFlag25=0 then begin
                  ShowErrorMessage('No tagged files', 1);
                end else begin
                  LastKey := 13;
                end;
              end else begin
                if LastKey=65 then begin
                  FidoFlag25 := 0;
                  for CallNum := 1 to 20 do begin
                    if (PField4(Total9)^.v[CallNum].v)<>0 then begin
                      if FidoFlag25=0 then begin
                        ApAbsPclSetStatus2(XferAddr, ConfFlag, FileNum2);
                        FidoFlag25 := 1;
                      end;
                      ApAbsPclSetStatus3(XferAddr, ConfFlagPtr, PField6(Total9)^.v[CallNum]);
                    end;
                  end;
                  if FidoFlag25=0 then begin
                    ShowErrorMessage('No files', 1);
                  end else begin
                    LastKey := 13;
                  end;
                end else begin
                  if LastKey=69 then begin
                    UserFlag := 1;
                    RunWinPick4(2, Val15, SetuFlag10, SetuFlag11, 65, PField5(Total9)^.v[Val15].v,
  ConfBuf2View-ConfBuf3View);
                    UserFlag := 0;
                    PField8(Total9)^.v[Val15].v := FileLength(PField6(Total9)^.v[Val15]);
                    if (PField8(Total9)^.v[Val15].v)<0 then begin
                      PField8(Total9)^.v[Val15].v := 0;
                    end;
                    DrawConfig3(Val15);
                    DrawConfig4;
                    LastKey := 0;
                  end else begin
                    if LastKey=70 then begin
                      FileMgrClearBuffer(2);
                      if ImpoFlag8<>0 then begin
                        PField5(Total9)^.v[Val15].v := copy(ImpoFlag8Text, 1, 65);
                        PField8(Total9)^.v[Val15].v := FileLength(PField6(Total9)^.v[Val15]);
                        if (PField8(Total9)^.v[Val15].v)<0 then begin
                          PField8(Total9)^.v[Val15].v := 0;
                        end;
                        DrawConfig3(Val15);
                        DrawConfig4;
                      end;
                      LastKey := 0;
                      if Val15<20 then begin
                        inc(Val15);
                      end;
                    end else begin
                      if LastKey=339 then begin
                        for CallNum := Val15 to 19 do begin
                          PField2(Total9)^[CallNum] := PField2(Total9)^[CallNum + 1];
                        end;
                        fillchar(PField9(Total9)^.v, 71, 0);
                        ConfigAllocBufferUpload;
                      end else begin
                        if LastKey=338 then begin
                          for CallNum := 20 downto word(Val15) + 1 do begin
                            PField2(Total9)^[CallNum] := PField2(Total9)^[CallNum - 1];
                          end;
                          fillchar(PField2(Total9)^[Val15], 71, 0);
                          ConfigAllocBufferUpload;
                        end else begin
                          if LastKey=32 then begin
                            if (PField4(Total9)^.v[Val15].v)<>0 then begin
                              PField(Total9)^[Val15].v := byte((PField(Total9)^[Val15].v)=0);
                              DrawConfig3(Val15);
                              DrawConfig4;
                            end;
                            if FileFlag16<>0 then begin
                              inc(Val15);
                            end;
                            if Val15>20 then begin
                              Val15 := 1;
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=13);
    RunConfig4 := LastKey;
    assign(PhonStream, UtilFlag13View+'UPLOAD.TXT');
    rewrite(PhonStream);
    if ioresult=0 then begin
      for CallNum := 1 to 20 do begin
        if (PField4(Total9)^.v[CallNum].v)<>0 then begin
          if (PField(Total9)^[CallNum].v)<>0 then begin
            ImpoFlag8Text := '#';
          end else begin
            ImpoFlag8 := 0;
          end;
          {$I+}writeln(PhonStream, ImpoFlag8Text+PField6(Total9)^.v[CallNum]); {$I-}
        end;
      end;
      {$I+}close(PhonStream); {$I-}
    end;
    freemem(Addr, 1420);                                                { Return the work area to the heap. }
    CloseWindow;
  end;
end;
{ Run config. }
function RunConfig5(var Arg; Arg2: TStr40; Arg3: byte): word;
var
  Val19: byte;
  Val20: byte absolute Val19;
  Val21: byte;
  Val22: byte absolute Val21;
  { Save the screen for the dialogue. }
  procedure ShowConfigProtocol2;
  begin
    PhonNum3 := 0;
    for CallNum := 1 to 22 do begin
      inc(PhonNum3);
      if CallNum<=10 then begin
        FidoFlag25 := Slot18[CallNum].v;
      end else begin
        FidoFlag25 := Slot16[CallNum].v;
      end;
      if FidoFlag25<>0 then begin
        dec(Val22);
        if Val22=0 then begin
          CallNum := 22;
        end;
      end;
    end;
  end;
begin
  if KeysFlag26<>0 then begin
    byte(Arg) := 2;
  end;
  SetuNum4 := 0;
  for CallNum := 1 to 10 do begin
    if Slot18[CallNum].v<>0 then begin
      inc(SetuNum4);
    end;
  end;
  for CallNum := 11 to 22 do begin
    if Slot16[CallNum].v<>0 then begin
      inc(SetuNum4);
    end;
  end;
  if SetuNum4=0 then begin
    ShowErrorMessage('You must enable at least one protocol', 1);
    RunConfig5 := 27;
  end else begin
    ShowTermUtil4;
    OpenWindow(ScreenCols - 65, 1, ScreenCols - 1, SetuNum4 + 2, ConfFlag30, UserFlag9, 3, 1, HostFlag27, Arg2);
    if Arg3<>0 then begin
      WriteColourAt(1, 0, ConfFlag30, chr(HelpFlag3)+' Alt-B Batch upload '+chr(HelpFlag2));
      ColourRect(2, 0, 21, 0, HostFlag27);
    end;
    PhonNum3 := 0;
    for CallNum := 1 to 10 do begin
      if Slot18[CallNum].v<>0 then begin
        inc(PhonNum3);
        WriteColourAt(2, PhonNum3Value, SetuFlag10, chr(Slot19[CallNum].v));
        WriteColourAt(4, PhonNum3Value, UserFlag9, GetDialogsProtocol(CallNumValue));
        ConfFlag15Buffer[PhonNum3] := Slot19[CallNum].v;
      end;
    end;
    for CallNum := 11 to 22 do begin
      if Slot16[CallNum].v<>0 then begin
        inc(PhonNum3);
        WriteColourAt(2, PhonNum3Value, SetuFlag10, chr(Slot17[CallNum].v));
        WriteColourAt(4, PhonNum3Value, UserFlag9, Slot14[CallNum].v);
        WriteAt(25, PhonNum3Value, Slot15[CallNum].v);
        ConfFlag15Buffer[PhonNum3] := Slot17[CallNum].v;
      end;
    end;
    UserFlag50 := ConfFlag30;
    ProcessWindows(23, 1, 23, SetuNum4Value, DialFlag4);
    PutCellChar(23, 0, UserFlag3);
    PutCellChar(23, SetuNum4 + 1, UserFlag4);
    PhonNum3 := 0;
    Val22 := byte(Arg);
    for CallNum := 1 to 22 do begin
      dec(Val22);
      if CallNum<=10 then begin
        FidoFlag25 := Slot18[CallNum].v;
      end else begin
        FidoFlag25 := Slot16[CallNum].v;
      end;
      if FidoFlag25<>0 then begin
        inc(PhonNum3);
      end;
      if Val22=0 then begin
        CallNum := 22;
      end;
    end;
    Val22 := PhonNum3Value;
    if Val22>SetuNum4 then begin
      Val22 := SetuNum4Value;
    end;
    repeat
      SetHelpTopic('PROTOCOL.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      ConfFlag3 := 1;
      ConfNum := 304;
      SetuNum4 := PickItem(1, SetuNum4Value, Val22, ConfFlag31, 1, 22, 0);
      if SetuNum4=304 then begin
        Val20 := Val22;
        ShowConfigProtocol2;
        Val22 := Val20;
        if GetDialogs2(PhonNum3Value)<>0 then begin
          SetuNum4 := RunConfig4;
        end else begin
          ShowErrorMessage('Not a batch protocol', 1);
        end;
      end;
    until (SetuNum4=27) or (SetuNum4=13);
    ShowConfigProtocol2;
    if SetuNum4<>27 then begin
      byte(Arg) := PhonNum3Value;
    end;
    RunConfig5 := SetuNum4;
    CloseWindow;
    CloseTermUtil;
  end;
end;
{ Allocate the work area. }
procedure ConfigAllocBufferMemory;
begin
  if maxavail<24000 then begin
    TermUIWriteLine('Not enough memory for scrollback buffer', 1);
  end;
  if maxavail<((longint(MainFlag6Word) * 2) + 50000) then begin
    MainFlag6Word := 10000;
  end;
  getmem(UITotalPtr, MainFlag6Word);
  getmem(DialAddr, MainFlag6Word);
  EngNum4 := 0;
  for SetuNum4 := 0 to MainFlag6Word - 1 do begin
    POctetAt02(UITotal)^[SetuNum4] := 32;
    POctetAt02(DialAddrCount)^[SetuNum4] := SetuFlag9;
  end;
end;
{ Main address settings and help. }
procedure ShowConfigUser(var Arg);
begin
  ShowTermUtil4;
  OpenWindow(CentreCol - 39, 3, CentreCol + 40, 14, ConfFlag30, UserFlag9, 1, 0, HostFlag27, ' Select user profile ');
  SetuNum4 := 0;
  for CallNum := 1 to 10 do begin
    WriteColourAt(2, CallNumValue, SetuFlag10, PadRight(FormatTermUtil3(Slot22[CallNum].v), 20)+PadRight(
UserBuf5Buffer[CallNum], 31)+StrUtilGet2(UserBuf9Buffer[CallNum], 26));
    if GetTermUtil6(Slot22[CallNum].v)<>0 then begin
      ConfFlag2 := 0;
      ConfFlag5Buffer[CallNum] := 0;
      inc(SetuNum4);
    end;
  end;
  if SetuNum4>9 then begin
    LastKey := ReadKeyCode;
  end else begin
    SetHelpTopic('POINTSYS.HLP', '^hMain address^n');
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 10, Arg, ConfFlag31, 1, 20, 0);
  end;
  UserFlag46 := FidoFlag15;
  ConfFlag2 := 1;
  CloseWindow;
  CloseTermUtil;
  LastKey := 0;
end;
{ Get config. }
function GetConfig(Arg: byte): string;
begin
  if Arg=0 then begin
    GetConfig := 'Use wildcards';
  end else begin
    GetConfig := ExtPBufBuffer[Arg];
  end;
end;
{ Download manager settings and help. }
procedure ShowConfigDownload(var Arg);
begin
  ShowTermUtil4;
  OpenWindow(ScreenCols - 58, 8, ScreenCols - 2, 13, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Download path ');
  UserFlag50 := ConfFlag30;
  WriteAt(4, 0, chr(UserFlag3));
  WriteAt(4, 5, chr(UserFlag4));
  ProcessWindows(4, 1, 4, 4, DialFlag4);
  WriteColourAt(47, 5, HostFlag27, ' E Edit ');
  UserFlag50 := UserFlag9;
  WriteColourAt(2, 1, FileFlag14, 'W');
  WriteColourAt(6, 1, SetuFlag10, 'Use wildcards');
  for CallNum := 1 to 3 do begin
    WriteColourAt(2, CallNum + 1, FileFlag14, LongStr(CallNum));
    WriteColourAt(6, CallNum + 1, SetuFlag10, ExtPBufBuffer[CallNum]);
  end;
  FileFlag32 := byte(Arg) + 1;
  repeat
    ConfFlag16 := 87;
    for CallNum := 1 to 3 do begin
      ConfFlag15Buffer[CallNum + 1] := CallNum + 48;
    end;
    SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
    HelpBufPtr := @ShowContextHelp;
    ConfFlag3 := 1;
    ConfNum := 69;
    LastKey := PickItem(1, 4, FileFlag32, ConfFlag31, 1, 3, 0);
    if LastKey<>27 then begin
      if LastKey=69 then begin
        if FileFlag32>1 then begin
          repeat
            UserFlag := 1;
            SetuNum4 := RunWinPick4(6, FileFlag32, SetuFlag10, SetuFlag11, 45, ExtPBufBuffer[FileFlag32 - 1],
  ConfBuf2View-ConfBuf3View);
            UserFlag := 0;
            ExtPBufBuffer[FileFlag32 - 1] := AddBackslash(TrimChars(ExtPBufBuffer[FileFlag32 - 1], [32]));
          until TermUIFindFileDirectory(ExtPBufBuffer[FileFlag32 - 1])<>0;
        end;
        LastKey := 0;
      end else begin
        if LastKey=13 then begin
          byte(Arg) := FileFlag32 - 1;
        end;
      end;
    end;
  until (LastKey=13) or (LastKey=27);
  LastKey := 0;
  CloseWindow;
  CloseTermUtil;
end;
{ Init strings settings and help. }
function ShowConfigSend(var Arg; Arg2: byte): word;
var
  Val14: byte;
  Val15: byte absolute Val14;
begin
  ShowTermUtil4;
  OpenWindow(2, 3, 56, 14, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Select init string ');
  if Arg2<>0 then begin
    WriteColourAt(6, 11, ConfFlag30, chr(HelpFlag3)+' S Send all strings   Press Space to edit '+chr(HelpFlag2));
    ColourRect(7, 11, 48, 11, HostFlag27);
  end else begin
    WriteColourAt(16, 11, ConfFlag30, chr(HelpFlag3)+' Press Space to edit '+chr(HelpFlag2));
    ColourRect(17, 11, 37, 11, HostFlag27);
  end;
  UserFlag50 := SetuFlag10;
  for CallNum := 1 to 10 do begin
    WriteAt(2, CallNumValue, DialFlag13Buffer[CallNum]);
  end;
  Val15 := byte(Arg);
  repeat
    ConfFlag3 := 1;
    ConfNum := 32;
    if Arg2<>0 then begin
      ConfNum2 := 83;
    end;
    SetHelpTopic('MODEMDIA.HLP', '^hInit strings^n');                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 10, Val15, ConfFlag31, 1, 53, 0);
    if LastKey=13 then begin
      byte(Arg) := Val15;
    end else begin
      if LastKey=32 then begin
        LastKey := RunWinPick4(2, Val15, SetuFlag10, SetuFlag11, 50, DialFlag13Buffer[Val15], ConfBuf2View);
        LastKey := 0;
      end;
    end;
  until (LastKey=27) or (LastKey=13) or (GetWinPick10(LastKey)=83);
  CloseWindow;
  CloseTermUtil;
  ShowConfigSend := LastKey;
  LastKey := 0;
end;
end.
