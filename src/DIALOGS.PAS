{ General services: file copy, emulation tables, password generator, messages. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Dialogs;
interface
uses TTypes;
function GetDialogs: TStr30;
procedure SetDialogsPassword(var Arg);
function ReportDialogsEditor(Arg: string): byte;
function ReportDialogsList(Arg: string): byte;
procedure SetDialogs;
procedure SetDialogs2;
procedure DialogsCallDos;
procedure DialogsCallDos3;
procedure SetDialogs4;
procedure ReportDialogs;
procedure ReportDialogsCarrier(Arg: longint);
procedure ReportDialogsCarrier2(Arg: byte);
function ConfirmChoice(Arg: TStr80; Arg2: byte; Arg3: byte): byte;
function ShowDialogs(Arg: TStr80; Arg2: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
function ShowDialogs2(Arg: TStr80; Arg2: TStr80; Arg3: TStr80; Arg4: TStr80; Arg5: byte; Arg6: byte): byte;
function ShowDialogs5(Arg: TStr80; Arg2: TStr80; Arg3: TStr80; Arg4: TStr80; Arg5: TStr80; Arg6: byte; Arg7: byte): byte;
procedure DialogsAssignFile(Arg: string; Arg2: byte);
procedure ReportDialogsCarrier3(Arg: byte; Arg2: byte);
function DialogsAssignFile2(Arg: byte): byte;
procedure DialogsAssignFile4;
function GetDialogsTerminal(Arg: byte): string;
function GetDialogsProtocol(Arg: byte): string;
function ShowDialogsPassword(Arg: TStr40): string;
procedure RunDialogs2;
function GetDialogs3(Arg: byte): byte;
function PadDialogsDevice(Arg: byte): string;
procedure ShowDialogsDevice(Arg: byte; var Arg2);
function FormatDialogsError(Arg: integer): TStr40;
procedure DialogsReadBlockFile;
function DialogsAllocBufferPassword(var Arg; Arg2: word): byte;
procedure ShowDialogs4;
procedure DialogsWriteBlock;
procedure DialogsReadBlock2;
procedure ShowDialogsConfiguration;
procedure DrawDialogsCall(Arg: TStr40);
function ShowDialogsMenu: word;
function GetDialogs2(Arg: byte): byte;
function RunDialogs(Arg: TStr79; Arg2: TStr79; Arg3: longint; Arg4: byte): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, TermUI, Zones, TermUtil, TermEng, FileView, FileUtil, ApCom,
  WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, Country, StrCase, OpCrt;
type
  TDataFields=record case byte of 0: (z: array[1..80] of byte); 1: (p: array[1..2] of byte; v: byte) end;
var
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  HostFlag2Buffer: array[0..1] of byte absolute HostFlag2;
  HelpBufPtr: pointer absolute HelpBuf;
  Slot22: array[0..1] of record v: byte; f: array[1..132] of byte end absolute DialBuf2;
  DialBuf2Buffer: array[0..1] of TStr132 absolute DialBuf2;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  UITotalPtr: pointer absolute UITotal;
  EngNum4Value: byte absolute EngNum4;
  EntrBufBuffer: array[0..1] of TStr20 absolute EntrBuf;
  InfoFlag13View: TStr20 absolute InfoFlag13;
  EntrBuf3Buffer: array[0..1] of TStr40 absolute EntrBuf3;
  SetuFlag26Buffer: array[0..1] of word absolute SetuFlag26;
  DialFlag8Word: word absolute DialFlag8;
  SetuFlag29Buffer: array[0..1] of TStr55 absolute SetuFlag29;
  Slot23: array[0..1] of record v: byte; f: array[1..55] of byte end absolute DialFlag9;
  MainFlag7Word: word absolute MainFlag7;
  SetuFlag38Buffer: array[0..1] of TStr65 absolute SetuFlag38;
  DialFlag11View: TStr1 absolute DialFlag11;
  Slot24: array[0..1] of record v: byte; f: array[1..50] of byte end absolute DialFlag12;
  DialFlag12Buffer: array[0..1] of TStr50 absolute DialFlag12;
  Slot25: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag9;
  DialBuf3View: TStr20 absolute DialBuf3;
  InfoArea54Value: byte absolute InfoArea54;
  InfoArea55Value: byte absolute InfoArea55;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  Slot26: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  DialBuf4View: TStr60 absolute DialBuf4;
  FileFlag26View: TStr60 absolute FileFlag26;
  FidoStreamView: file absolute FidoStream;
  PhonNum3Value: byte absolute PhonNum3;
  CallTotal3Value: byte absolute CallTotal3;
  CallTotal4Value: byte absolute CallTotal4;
  UIFlag43Word: word absolute UIFlag43;
  UIFlag43View: TByteArray20 absolute UIFlag43;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag7Text: string absolute ImpoFlag7;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  WindFlag34Word: word absolute WindFlag34;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Get dialogs. }
function GetDialogs: TStr30;
var
  Buf190: array[1..32] of byte;
  Val: byte absolute Buf190;
  Temp: TStr30 absolute Buf190;
begin
  randomize;
  Val := 0;
  for FileNum19 := 1 to DialFlag10 do begin
    ImpoFlag6 := 0;
    while not (ImpoFlag6 in [48..49, 97..122]) do begin
      ImpoFlag6 := random(256);
    end;
    Temp := Temp+chr(ImpoFlag6);
  end;
  GetDialogs := Temp;
end;
{ Set dialogs password. }
procedure SetDialogsPassword(var Arg);
begin
  if (DialFlag10<>0) and (byte(Arg)=0) then begin
    TimeTermUtil4('Generating password', 10, 0);
    TStr30(Arg) := GetDialogs;
  end;
end;
{ Report dialogs editor. }
function ReportDialogsEditor(Arg: string): byte;
begin
  ReportDialogsEditor := 0;
  if InfoArea54Value=0 then begin
    ShowErrorMessage('No editor defined, (Alt-O,F)', 1);
  end else begin
    if RunExternalProgram('', InfoArea54+' '+Arg, 0, 0, 1)<>0 then begin
      ReportDialogsEditor := 1;
    end;
  end;
end;
{ Locate the text in the string. }
function ReportDialogsList(Arg: string): byte;
begin
  ReportDialogsList := 0;
  if InfoArea55Value=0 then begin
    ShowErrorMessage('No viewer defined, (Alt-O,F)', 1);
  end else begin
    if (pos('@LIST', UpperText(InfoArea55)))<>0 then begin
      ReportDialogsList := RunFileView(ReplaceChars(Arg, [1], 33), 0, 0);
    end else begin
      if RunExternalProgram('', InfoArea55+' '+Arg, 0, 0, 1)<>0 then begin
        ReportDialogsList := 1;
      end;
    end;
  end;
end;
{ Set dialogs. }
procedure SetDialogs;
begin
  InfoFlag13View := '*';
  DialArea := '-';
  DialArea2 := '+';
  DialArea3 := '.';
  DialArea4 := '/';
  DialArea5 := #13;
  DialArea6 := #9;
  DialArea7 := #127;
  DialArea8 := #8;
  DialArea9 := '0';
  DialArea10 := '1';
  DialArea11 := '2';
  DialArea12 := '3';
  DialArea13 := '4';
  DialArea14 := '5';
  DialArea15 := '6';
  DialArea16 := '7';
  DialArea17 := '8';
  DialArea18 := '9';
  DialArea19 := #27'[A';
  DialArea20 := #27'[B';
  DialArea21 := #27'[D';
  DialArea22 := #27'[C';
  DialArea23 := #127;
  DialArea24 := #27'[A';
  DialArea25 := #27'[B';
  DialArea26 := #27'[D';
  DialArea27 := #27'[C';
  DialArea28 := #13;
end;
{ Allow for the width of the current screen. }
procedure SetDialogs2;
begin
  if (SetuFlag26<>0) and (ScreenCols>80) then begin
    FileFlag39 := (ScreenCols - 80) shr 1;
  end else begin
    FileFlag39 := 0;
  end;
end;
{ Allow for the width of the current screen. }
procedure DialogsCallDos;
begin
  if MousFlag4<>0 then begin
    RunMouseDrv16;
    SetMouseDrv2;
  end;
  if KeysFlag25<>0 then begin
    EmulFlag15 := ScreenRows - 1;
  end else begin
    EmulFlag15 := ScreenRows;
  end;
  EmulFlag16 := ScreenCols;
  if WindFlag13>=2 then begin
    case SetuFlag27 of
      1: begin
        if ScreenRows<>25 then begin
          RunWindows8;
        end;
      end;
      2: begin
        if ScreenRows<>30 then begin
          ProcessWindows4;
        end;
      end;
      3: begin
        if not (ScreenRows in [43, 50]) then begin
          RunWindows9;
        end;
      end;
      4: begin
        FidoFlag23 := 0;
        for FileNum19 := 1 to 4 do begin
          if SetuFlag26Buffer[FileNum19]<>0 then begin
            FidoFlag23 := 1;
          end;
        end;
        if FidoFlag23<>0 then begin
          UIFlag43Word := DialNum2;
          DialNum12 := DialFlag8Word;
          DialNum13 := DialNum3;
          DialNum14 := DialNum4;
          intr(16, Registers(UIFlag43View));
          WindowsCallDos;
        end;
      end;
    end;
  end;
  if StarFlag23=0 then begin
    SetDialogs4;
    SetDialogs2;
    if MousFlag4<>0 then begin
      RunMouseDrv16;
      ResetMouse;
      SetMouseDrv;
      SetMouseWindow(1, 1, ScreenCols, ScreenRows);
    end;
  end;
  if SetuFlag29<>0 then begin
    WindowsCallDos6(1);
  end;
end;
{ Allow for the current screen height. }
procedure DialogsCallDos3;
begin
  if WindFlag13>=2 then begin
    case SetuFlag27 of
      1: begin
        if ScreenRows<>25 then begin
          RunWindows8;
        end;
      end;
      2: begin
        if ScreenRows<>30 then begin
          ProcessWindows4;
        end;
      end;
      3: begin
        if not (ScreenRows in [43, 50]) then begin
          RunWindows9;
        end;
      end;
      4: begin
        FidoFlag23 := 0;
        for FileNum19 := 9 to 12 do begin
          if SetuFlag26Buffer[FileNum19]<>0 then begin
            FidoFlag23 := 1;
          end;
        end;
        if FidoFlag23<>0 then begin
          UIFlag43Word := DialNum5;
          DialNum12 := DialNum6;
          DialNum13 := DialNum7;
          DialNum14 := DialNum8;
          intr(16, Registers(UIFlag43View));
          WindowsCallDos;
        end;
      end;
    end;
  end;
  if SetuFlag29<>0 then begin
    WindowsCallDos6(0);
  end;
end;
{ Allow for the width of the current screen. }
procedure SetDialogs4;
begin
  if KeysFlag25<>0 then begin
    EmulFlag15 := ScreenRows - 1;
    WindFlag34Word := (((ScreenRows - 2) * 256) + ScreenCols) - 1;
  end else begin
    EmulFlag15 := ScreenRows;
    WindFlag34Word := (((ScreenRows - 1) * 256) + ScreenCols) - 1;
    ProcessWindows2(1, ScreenRows, ScreenCols, ScreenRows, SetuFlag30, 32);
  end;
  EngFlag11 := 0;
  EmulFlag16 := ScreenCols;
  ReportTermUtil(StarFlag22);
  if SetuFlag53<>0 then begin
    RunMouseDrv15;
  end;
  RunMouseDrv4;
end;
{ Report dialogs. }
procedure ReportDialogs;
begin
  SetWinPick3(0);
  KeysFlag21 := 0;
  DialFlag3 := 0;
  ShowErrorMessage('Doorway mode is OFF', 1);
  KeysFlag25 := DialFlag19;
  if DialFlag19<>0 then begin
    SetDialogs4;
    RunTermEng6(DialFlag17, DialFlag18);
  end;
  SetTermEng(1);
end;
{ Mark the start of the interval. }
procedure ReportDialogsCarrier(Arg: longint);
var
  Buf191: array[1..4] of byte;
  Total8: longint absolute Buf191;
begin
  if KeysFlag21<>0 then begin
    ReportDialogs;
  end;
  if Arg=0 then begin
    Total8 := ElapsedSecs(1);
  end else begin
    Total8 := Arg;
  end;
  if XferFlag8<>0 then begin
    ShowTermUtilTransfer(3);
  end;
  if (KeysPosn<>(-1)) and (Total8>60) then begin
    inc(PWordAt227(DialTotalBuffer[KeysPosn])^.v);
  end;
  PadTermUtilTime(1, Total8);
  KeysFlag12 := SetuFlag47;
  KeysFlag13 := SetuFlag49;
  DialNum := 0;
  KeysFlag19 := 0;
  EngFlag10 := 0;
  EngFlag37 := 0;
  EngFlag38 := 0;
  DialFlag21 := 0;
  KeysFlag27 := 0;
  KeysFlag28 := 0;
  EmsiFlag := 0;
  KeysFlag24 := KeysFlag18;
  DialTotal5 := ConfTotal5;
  StarFlag20 := 0;
  EmsiFlag6 := 0;
  EmsiFlag7 := 0;
  if KeysFlag22<>0 then begin
    ShowErrorMessage('Carrier lost, chat session disabled', 1);
    ShowTermUIScreen(0);
  end;
  if EngFlag24<>0 then begin
    writeln(UIStream, #13#10+RepeatChar(CallFlag2, 79)+#13#10);
    close(UIStream);
    FidoNum3 := ioresult;
    EngFlag24 := 0;
    ShowErrorMessage('Capture file closed', 1);
  end;
  StartClock(1);                                                        { Mark the start of the interval. }
  if SetuFlag67<>0 then begin
    LastKey := 65264;
  end else begin
    LastKey := 0;
  end;
end;
{ Mark the start of the interval. }
procedure ReportDialogsCarrier2(Arg: byte);
begin
  if KeysFlag21<>0 then begin
    ReportDialogs;
  end;
  if ModeFlag6<>0 then begin
    SetDTR(EngTotalPtr, 0);
    WaitTicks(ModeFlag6);
    SetDTR(EngTotalPtr, 1);
    SetRTS(EngTotalPtr, 1);
  end else begin
    UpperTermEngDial(ModeArea8, 0);
  end;
  DialFlag6 := 0;
  StartClock(6);
  while (GetApCom3(EngTotal)<>0) and (((ElapsedSecs(6)<5) and (KeyReady=0)) or (ElapsedSecs(6)<2)) do begin
    RunTaskEnv2;
  end;
  if GetApCom3(EngTotal)<>0 then begin
    ShowErrorMessage('Carrier still high, could not hangup', 1);
  end else begin
    StartClock(6);
    while (TermEngCopyData(HostFlag6)<>0) and (ElapsedSecs(6)<5) do begin
      RunTaskEnv2;
    end;
    FlushInBuffer(EngTotal);
  end;
  if Arg=0 then begin
    ReportDialogsCarrier(0);
  end;
end;
{ Save the screen for the dialogue. }
function ConfirmChoice(Arg: TStr80; Arg2: byte; Arg3: byte): byte;
var
  Val2: byte;
  Val3: byte absolute Val2;
  Buf192: array[1..3] of byte;
  Num6: word absolute Buf192;
  Val4: byte;
  Val5: byte absolute Val4;
begin
  Arg := ' '+Arg+' ';
  if Arg3<>0 then begin
    Val3 := 1;
  end else begin
    Val3 := 2;
  end;
  ShowTermUtil4;
  if InfoFlag=0 then begin
    Val5 := ScreenRows shr 1;
  end else begin
    Val5 := InfoFlag + 2;
  end;
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 3, Val5 - 2, (CentreCol + ((TOctetView17(Arg).v) shr 1)) + 3,
  Val5 + 3,
SetuFlag31, SetuFlag31, 0, 1, SetuFlag32, '');
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 2, Val5 - 1, (CentreCol + ((TOctetView17(Arg).v) shr 1)) + 2,
  Val5 + 2,
SetuFlag31, SetuFlag33, 1, 0, SetuFlag32, Arg);
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Yes');
  WriteAt(2, 2, 'No');
  ConfFlag15 := 89;
  ConfFlag16 := 78;
  Num6 := PickItem(1, 2, Val3, SetuFlag36, 1, 0, 0);
  CloseWindow;
  CloseWindow;
  CloseTermUtil;
  if Num6=27 then begin
    ConfirmChoice := Arg2;
  end else begin
    if Val3=1 then begin
      ConfirmChoice := 1;
    end else begin
      ConfirmChoice := 0;
    end;
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogs(Arg: TStr80; Arg2: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
var
  Val6: byte;
  Val7: byte absolute Val6;
  Buf193: array[1..3] of byte;
  Num7: word absolute Buf193;
begin
  Val7 := Arg5;
  Arg := ' '+Arg+' ';
  ShowTermUtil4;
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 3, (ScreenRows shr 1) - 3, (CentreCol + ((TOctetView17(Arg).v)
  shr 1)) + 3, (
ScreenRows shr 1) + 2, SetuFlag31, SetuFlag31, 0, 1, SetuFlag32, '');
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 2, (ScreenRows shr 1) - 2, (CentreCol + ((TOctetView17(Arg).v)
  shr 1)) + 2, (
ScreenRows shr 1) + 1, SetuFlag31, SetuFlag33, 1, 0, SetuFlag32, Arg);
  UserFlag51 := SetuFlag33;
  WindowsCopyText(2, 1, Arg2);
  WindowsCopyText(2, 2, Arg3);
  Num7 := PickItem(1, 2, Val7, SetuFlag36, 1, 0, 0);
  CloseWindow;
  CloseWindow;
  CloseTermUtil;
  if Num7=27 then begin
    ShowDialogs := Arg4;
  end else begin
    ShowDialogs := Val7;
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogs2(Arg: TStr80; Arg2: TStr80; Arg3: TStr80; Arg4: TStr80; Arg5: byte; Arg6: byte): byte;
var
  Val8: byte;
  Val9: byte absolute Val8;
  Buf194: array[1..3] of byte;
  Num8: word absolute Buf194;
begin
  Val9 := Arg6;
  Arg := ' '+Arg+' ';
  ShowTermUtil4;
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 3, (ScreenRows shr 1) - 3, (CentreCol + ((TOctetView17(Arg).v)
  shr 1)) + 3, (
ScreenRows shr 1) + 3, SetuFlag31, SetuFlag31, 0, 1, SetuFlag32, '');
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 2, (ScreenRows shr 1) - 2, (CentreCol + ((TOctetView17(Arg).v)
  shr 1)) + 2, (
ScreenRows shr 1) + 2, SetuFlag31, SetuFlag33, 1, 0, SetuFlag32, Arg);
  UserFlag51 := SetuFlag33;
  WindowsCopyText(2, 1, Arg2);
  WindowsCopyText(2, 2, Arg3);
  WindowsCopyText(2, 3, Arg4);
  Num8 := PickItem(1, 3, Val9, SetuFlag36, 1, 0, 0);
  CloseWindow;
  CloseWindow;
  CloseTermUtil;
  if Num8=27 then begin
    ShowDialogs2 := Arg5;
  end else begin
    ShowDialogs2 := Val9;
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogs5(Arg: TStr80; Arg2: TStr80; Arg3: TStr80; Arg4: TStr80; Arg5: TStr80; Arg6: byte; Arg7: byte): byte;
var
  Val10: byte;
  Val11: byte absolute Val10;
  Buf195: array[1..3] of byte;
  Num9: word absolute Buf195;
begin
  Val11 := Arg7;
  Arg := ' '+Arg+' ';
  ShowTermUtil4;
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 3, (ScreenRows shr 1) - 4, (CentreCol + ((TOctetView17(Arg).v)
  shr 1)) + 3, (
ScreenRows shr 1) + 3, SetuFlag31, SetuFlag31, 0, 1, SetuFlag32, '');
  OpenWindow((CentreCol - ((TOctetView17(Arg).v) shr 1)) - 2, (ScreenRows shr 1) - 3, (CentreCol + ((TOctetView17(Arg).v)
  shr 1)) + 2, (
ScreenRows shr 1) + 2, SetuFlag31, SetuFlag33, 1, 0, SetuFlag32, Arg);
  UserFlag51 := SetuFlag33;
  WindowsCopyText(2, 1, Arg2);
  WindowsCopyText(2, 2, Arg3);
  WindowsCopyText(2, 3, Arg4);
  WindowsCopyText(2, 4, Arg5);
  Num9 := PickItem(1, 4, Val11, SetuFlag36, 1, 0, 0);
  CloseWindow;
  CloseWindow;
  CloseTermUtil;
  if Num9=27 then begin
    ShowDialogs5 := Arg6;
  end else begin
    ShowDialogs5 := Val11;
  end;
end;
{ Check the file operation. }
procedure DialogsAssignFile(Arg: string; Arg2: byte);
var
  Buf196: array[1..256] of byte;
  Temp2: file absolute Buf196;
  Temp3: text absolute Buf196;
  Buf197: array[1..256] of byte;
  Temp4: file absolute Buf197;
  Temp5: text absolute Buf197;
  Buf198: array[1..254] of byte;
  Val12: byte;
  Val13: byte absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
  Temp6: string absolute Val14;
begin
  if chr(Arg2)='' then begin
    exit;
  end;
  assign(Temp3, Arg);
  assign(Temp5, copy(Arg, 1, (TOctetView5(Arg).v) - 1)+'$');
  reset(Temp3);
  rewrite(Temp5);
  while (byte(eof(Temp3)))=0 do begin
    readln(Temp3, Temp6);
    if (Val15<>0) and (Val13<>Arg2) then begin
      writeln(Temp5, Temp6);
    end;
  end;
  close(Temp3);
  close(Temp5);
  erase(Temp2);
  rename(Temp4, Arg);
  FidoNum3 := ioresult;
end;
{ Report dialogs carrier. }
procedure ReportDialogsCarrier3(Arg: byte; Arg2: byte);
var
  Val16: byte;
  Val17: byte absolute Val16;
begin
  TermEngClearBuffer;
  Val17 := 0;
  if Arg2<>0 then begin
    Val17 := 1;
  end else begin
    if GetApCom3(EngTotal)<>0 then begin
      ShowErrorMessage('Carrier detected, Init string not sent', 1);
    end else begin
      Val17 := 1;
    end;
  end;
  if Arg<>0 then begin
    for FileNum19 := 1 to 10 do begin
      if Slot24[FileNum19].v<>0 then begin
        UpperTermEngDial(DialFlag12Buffer[FileNum19], 0);
        WaitTicks(50);
      end;
    end;
  end else begin
    if Val17<>0 then begin
      UpperTermEngDial(DialFlag12Buffer[Slot23[XferFlag22].v], 0);
    end;
  end;
end;
{ Allow for the width of the current screen. }
function DialogsAssignFile2(Arg: byte): byte;
begin
  DialogsAssignFile2 := 0;
  if GetStrUtil8([58, 92], DialBuf4View)<>0 then begin
    assign(FidoStream, ExpandEnv(DialBuf4View));
  end else begin
    assign(FidoStream, ProgFlagView+ExpandEnv(DialBuf4View));
  end;
  reset(FidoStream);
  FidoNum3 := ioresult;
  if FidoNum3=0 then begin
    for FileNum19 := 1 to 16 do begin
      Slot22[FileNum19].v := 0;
    end;
    FileNum19 := 0;
    {$I+}while ((byte(eof(FidoStream)))=0) and (FileNum19<16) do begin{$I-}
      {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
      if ImpoFlag7<>0 then begin
        inc(FileNum19);
        DialBuf2Buffer[FileNum19] := copy(ImpoFlag7Text, 1, ScreenCols);
      end;
    end;
    close(FidoStream);
    FidoNum3 := ioresult;
    DialogsAssignFile2 := byte(FidoNum3=0);
  end else begin
    if Arg<>0 then begin
      ShowErrorMessage('Could not load history file: '+FormatDialogsError(FidoNum3), 1);
    end;
  end;
end;
{ Check the file operation. }
procedure DialogsAssignFile4;
begin
  if pos(':', DialBuf4View)<>0 then begin
    assign(FidoStream, ExpandEnv(DialBuf4View));
  end else begin
    assign(FidoStream, ProgFlagView+ExpandEnv(DialBuf4View));
  end;
  rewrite(FidoStream);
  FidoNum3 := ioresult;
  if FidoNum3=0 then begin
    SetuNum5 := 0;
    for FileNum19 := 1 to 16 do begin
      if Slot22[FileNum19].v<>0 then begin
        {$I+}writeln(FidoStream, DialBuf2Buffer[FileNum19]); {$I-}
        inc(SetuNum5);
      end;
    end;
    close(FidoStream);
    if SetuNum5=0 then begin
      erase(FidoStreamView);
    end;
    FidoNum3 := ioresult;
  end else begin
    ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
  end;
end;
{ Get dialogs terminal. }
function GetDialogsTerminal(Arg: byte): string;
begin
  case Arg of
    1: begin
      GetDialogsTerminal := 'Avatar/ANSI ³ Avatar/0* with ANSI-BBS fallback';
    end;
    2: begin
      GetDialogsTerminal := 'Avatar/ANSI ³ Avatar/0* with ANSI fallback';
    end;
    3: begin
      GetDialogsTerminal := 'Avatar      ³ Avatar/0* without ANSI fallback';
    end;
    4: begin
      GetDialogsTerminal := 'Avatar/ANSI ³ Avatar/1 with ANSI-BBS fallback';
    end;
    5: begin
      GetDialogsTerminal := 'Avatar/ANSI ³ Avatar/1 with ANSI fallback';
    end;
    6: begin
      GetDialogsTerminal := 'Avatar      ³ Avatar/1 without ANSI fallback';
    end;
    7: begin
      GetDialogsTerminal := 'ANSI-BBS    ³ Only use ANSI for Bulletin Boards';
    end;
    8: begin
      GetDialogsTerminal := 'ANSI/VT-100 ³ Normal ANSI / VT-100 terminal';
    end;
    9: begin
      GetDialogsTerminal := 'VT-52       ³ Digital Equipment Corp.';
    end;
    10: begin
      GetDialogsTerminal := 'VT-102      ³ Enh. VT-100 (Internet, CompuServe)';
    end;
    11: begin
      GetDialogsTerminal := 'VT-220      ³ Not available yet';
    end;
    12: begin
      GetDialogsTerminal := 'TTY         ³ Disable all emulations';
    end;
  end;
end;
{ Get dialogs protocol. }
function GetDialogsProtocol(Arg: byte): string;
begin
  case Arg of
    1: begin
      GetDialogsProtocol := 'Zmodem               The most used protocol';
    end;
    2: begin
      GetDialogsProtocol := 'ZedZap               Zmodem 8k';
    end;
    3: begin
      GetDialogsProtocol := 'Ascii                Text files';
    end;
    4: begin
      GetDialogsProtocol := 'Xmodem               Not good, last choice';
    end;
    5: begin
      GetDialogsProtocol := 'Xmodem 1k            Not good, last choice';
    end;
    6: begin
      GetDialogsProtocol := 'Xmodem 1k-G          Fast, but not good';
    end;
    7: begin
      GetDialogsProtocol := 'Ymodem Batch         Ok, but Zmodem is better';
    end;
    8: begin
      GetDialogsProtocol := 'Ymodem-G             No correction, only with MNP';
    end;
    9: begin
      GetDialogsProtocol := 'Kermit               Host/Server/Unix';
    end;
    10: begin
      GetDialogsProtocol := 'CIS Quick B+         CompuServe';
    end;
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogsPassword(Arg: TStr40): string;
var
  Buf199: array[1..18] of byte;
  Val18: byte absolute Buf199;
  Temp7: TStr16 absolute Buf199;
  Temp8: string absolute Buf199;
begin
  OpenWindow(CentreCol - 16, 7, CentreCol + 16, 11, 112, 112, 3, 2, 112, ' '+Arg+' ');
  WriteAt(2, 2, 'Password:');
  Val18 := 0;
  DialFlag2 := 254;
  UserFlag2 := 0;
  UserFlag := 1;
  LastKey := RunWinPick4(12, 2, 7, 112, 16, Temp7, AllCharsView);
  UserFlag2 := 1;
  DialFlag2 := 0;
  UserFlag := 0;
  CloseWindow;
  ShowDialogsPassword := Temp8;
end;
{ Run dialogs. }
procedure RunDialogs2;
var
  Val19: array[1..2] of byte;
  Num10: word absolute Val19;
  { Save the screen for the dialogue. }
  function ShowDialogsPage(Temp9: byte): word;
  var
    Buf200: array[1..2] of byte;
    Num11: word absolute Buf200;
    Buf201: array[1..2] of byte;
    Val20: byte absolute Buf201;
    Num12: word absolute Buf201;
    Buf202: array[1..2] of byte;
    Val21: byte absolute Buf202;
    Num13: word absolute Buf202;
  begin
    for Num11 := 0 to 20 do begin
      if (Temp9 + Num11)<=81 then begin
        WriteColourAt(3, Num11 + 3, SetuFlag34, NumberField(GetCountry10(Temp9 + Num11), 3));
        WriteAt(8, Num11 + 3, PadRight(GetCountry9(Temp9 + Num11), 38));
        GetCountry11(Temp9 + Num11, Val20, Val21);
        if Num13=0 then begin
          WriteAt(48, Num11 + 3, 'GMT');
        end else begin
          WriteAt(48, Num11 + 3, FormatZones(Num13));
        end;
        if Num12=0 then begin
          WriteAt(65, Num11 + 3, 'GMT');
        end else begin
          WriteAt(65, Num11 + 3, FormatZones(Num12));
        end;
      end else begin
        WriteColourAt(3, Num11 + 3, SetuFlag33, '   ');
        WriteAt(8, Num11 + 3, RepeatChar(32, 38));
        WriteAt(48, Num11 + 3, '     ');
        WriteAt(65, Num11 + 3, '     ');
        WriteAt(54, Num11 + 3, '        ');
        WriteAt(71, Num11 + 3, '        ');
      end;
    end;
    while KeyReady=0 do begin
      WriteColourAt(71, 25, SetuFlag34, ZonesReadTime(ZonePosn));
      for Num11 := 0 to 20 do begin
        if (Temp9 + Num11)<=81 then begin
          GetCountry11(Temp9 + Num11, Val20, Val21);
          WriteAt(54, Num11 + 3, ZonesReadTime(integer(Num13) + ZonePosn));
          WriteAt(71, Num11 + 3, ZonesReadTime(integer(Num12) + ZonePosn));
        end;
      end;
      RunTaskEnv2;
    end;
    ShowDialogsPage := ReadKeyCode;
  end;
begin
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  RunWindows4;
  WriteColourAt(2, 1, FileFlag16, 'Code  Country                                GMT-lowest       GMT-highest');
  WriteColourAt(1, 2, SetuFlag31, 'ÚÄÄÄÄÂ'+RepeatChar(196, 39)+'ÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿');
  ProcessWindows(1, 3, 1, 23, 179);
  ProcessWindows(6, 3, 6, 23, 179);
  ProcessWindows(46, 3, 46, 23, 179);
  ProcessWindows(63, 3, 63, 23, 179);
  ProcessWindows(80, 3, 80, 23, 179);
  WriteColourAt(1, 24, SetuFlag31, 'ÀÄÄÄÄÁ'+RepeatChar(196, 39)+'ÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ');
  WriteColourAt(1, 25, FileFlag16, 'RETURN=Next page  ESC=Exit');
  WriteColourAt(48, 25, SetuFlag33, 'Greenwich Mean Time');
  Num10 := ShowDialogsPage(1);
  if Num10<>27 then begin
    ShowDialogsPage(22);
  end;
  if Num10<>27 then begin
    ShowDialogsPage(43);
  end;
  if Num10<>27 then begin
    ShowDialogsPage(64);
  end;
  CloseWindow;
end;
{ Get dialogs. }
function GetDialogs3(Arg: byte): byte;
begin
  case Arg of
    255: begin
      GetDialogs3 := XferFlag22;
    end;
    0: begin
      GetDialogs3 := ImpoFlag;
    end;
    1..10: begin
      GetDialogs3 := Arg;
    end;
  end;
end;
{ Pad dialogs device. }
function PadDialogsDevice(Arg: byte): string;
var
  Buf203: array[1..22] of byte;
  Temp10: TStr20 absolute Buf203;
begin
  case Arg of
    255: begin
      Temp10 := 'Current device';
    end;
    0: begin
      Temp10 := 'Default device';
    end;
    1..10: begin
      Temp10 := SetuFlag29Buffer[Arg];
    end;
    else begin
      Temp10 := 'Device error';
    end;
  end;
  PadDialogsDevice := PadRight(Temp10, 20);
end;
{ Window for Device. }
procedure ShowDialogsDevice(Arg: byte; var Arg2);
begin
  if XferFlag8<>0 then begin
    Arg := 2;
  end;
  OpenWindow(Arg, 6, Arg + 23, 19, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Device ');
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, PadDialogsDevice(0));
  WriteAt(2, 2, PadDialogsDevice(255));
  for Arg := 1 to 10 do begin
    WriteAt(2, Arg + 2, SetuFlag29Buffer[Arg]);
  end;
  case byte(Arg2) of
    0: begin
      PhonFlag40 := 1;
    end;
    255: begin
      PhonFlag40 := 2;
    end;
    1..10: begin
      PhonFlag40 := byte(Arg2) + 2;
    end;
  end;
  SetHelpTopic('COMMUNIC.HLP', '');
  HelpBufPtr := @ShowContextHelp;
  if PickItem(1, 12, PhonFlag40, SetuFlag36, 1, 0, 0)=13 then begin
    case PhonFlag40 of
      1: begin
        byte(Arg2) := 0;
      end;
      2: begin
        byte(Arg2) := 255;
      end;
      3..12: begin
        byte(Arg2) := PhonFlag40 - 2;
      end;
    end;
  end else begin
    LastKey := 65535;
  end;
  CloseWindow;
end;
{ Format dialogs error. }
function FormatDialogsError(Arg: integer): TStr40;
begin
  case Arg of
    0: begin
      FormatDialogsError := 'Ok';
    end;
    2: begin
      FormatDialogsError := 'File not found';
    end;
    3: begin
      FormatDialogsError := 'Path not found';
    end;
    4: begin
      FormatDialogsError := 'Too many files open';
    end;
    5: begin
      FormatDialogsError := 'Access denied';
    end;
    6: begin
      FormatDialogsError := 'Wrong handle';
    end;
    8: begin
      FormatDialogsError := 'Not enough memory';
    end;
    10: begin
      FormatDialogsError := 'Wrong environment';
    end;
    11: begin
      FormatDialogsError := 'Wrong format';
    end;
    12: begin
      FormatDialogsError := 'Invalid file access code';
    end;
    15: begin
      FormatDialogsError := 'Invalid drive number';
    end;
    16: begin
      FormatDialogsError := 'Cannot remove current dir';
    end;
    17: begin
      FormatDialogsError := 'Cannot remane across drives';
    end;
    18: begin
      FormatDialogsError := 'No more files found';
    end;
    100: begin
      FormatDialogsError := 'Disk read error';
    end;
    101: begin
      FormatDialogsError := 'Disk write error';
    end;
    102: begin
      FormatDialogsError := 'File not assigned';
    end;
    103: begin
      FormatDialogsError := 'File not open';
    end;
    104: begin
      FormatDialogsError := 'File not open for input';
    end;
    105: begin
      FormatDialogsError := 'File not open for output';
    end;
    106: begin
      FormatDialogsError := 'Invalid numeric format';
    end;
    150: begin
      FormatDialogsError := 'Disk is write-protected';
    end;
    151: begin
      FormatDialogsError := 'Unknown unit';
    end;
    152: begin
      FormatDialogsError := 'Drive not ready';
    end;
    153: begin
      FormatDialogsError := 'Unknown command';
    end;
    154: begin
      FormatDialogsError := 'CRC error in data';
    end;
    155: begin
      FormatDialogsError := 'Bad drive request structure length';
    end;
    156: begin
      FormatDialogsError := 'Disk seek error';
    end;
    157: begin
      FormatDialogsError := 'Unknown media type';
    end;
    158: begin
      FormatDialogsError := 'Sector not found';
    end;
    159: begin
      FormatDialogsError := 'Printer out of paper';
    end;
    160: begin
      FormatDialogsError := 'Device write fault';
    end;
    161: begin
      FormatDialogsError := 'Device read fault';
    end;
    162: begin
      FormatDialogsError := 'Hardware failure';
    end;
    200: begin
      FormatDialogsError := 'Division by zero';
    end;
    201: begin
      FormatDialogsError := 'Range check error';
    end;
    202: begin
      FormatDialogsError := 'Stack overflow error';
    end;
    203: begin
      FormatDialogsError := 'Heap overflow error';
    end;
    204: begin
      FormatDialogsError := 'Invalid pointer operation';
    end;
    205: begin
      FormatDialogsError := 'Floating-point overflow';
    end;
    206: begin
      FormatDialogsError := 'Floating-point underflow';
    end;
    207: begin
      FormatDialogsError := 'Invalid floating point operation';
    end;
    208: begin
      FormatDialogsError := 'Overlay manager not installed';
    end;
    209: begin
      FormatDialogsError := 'Overlay file read error';
    end;
    215: begin
      FormatDialogsError := 'Overflow error';
    end;
    else begin
      FormatDialogsError := 'Unknown error : '+LongStr(Arg);
    end;
  end;
end;
{ Start the directory search. }
procedure DialogsReadBlockFile;
var
  Buf204: array[1..18] of byte;
  Total9: longint absolute Buf204;
  Buf205: array[1..26] of byte;
  Temp11: TByteArray43 absolute Buf205;
  Buf206: array[1..128] of byte;
  Temp12: file absolute Buf206;
  Buf207: array[1..128] of byte;
  Temp13: file absolute Buf207;
  Buf208: array[1..4] of byte;
  Addr: pointer absolute Buf208;
  Buf209: array[1..2] of byte;
  Num14: word absolute Buf209;
  Buf210: array[1..2] of byte;
  Num15: word absolute Buf210;
  Buf211: array[1..2] of byte;
  Num16: word absolute Buf211;
  Val22: byte;
  Val23: byte absolute Val22;
  Buf212: array[1..5] of byte;
  Total10: longint absolute Buf212;
  Buf213: array[1..80] of byte;
  Temp14: TStr79 absolute Buf213;
begin
  if maxavail<4096 then begin
  end else begin
    if GetStrUtil8([58, 92], DialArea31)<>0 then begin
      Temp14 := ExpandEnv(DialArea31);
    end else begin
      Temp14 := ProgFlagView+ExpandEnv(DialArea31);
    end;
    findfirst(Temp14, 32, SearchRec(Temp11));                           { Start the directory search. }
    if (DosStatus=0) and (SetuNum2<(Total9 div 1024)) then begin
      getmem(Addr, 2048);
      ShowTermUtil('Adjusting size of logfile please wait');
      ShowTermUtilTransfer(3);
      assign(Temp12, Temp14);
      reset(Temp12, 1);
      if ioresult=0 then begin
        seek(Temp12, Total9 div 2);
        Val23 := 0;
        Total10 := Total9 div 2;
        Num14 := 1;
        while (Val23<>10) and (Total10<Total9) and (Num14=1) do begin
          blockread(Temp12, Val23, 1, Num14);
          inc(Total10, 1);
        end;
        assign(FidoStream, GetStrCase(DirectoryPart(Temp14))+'ADJUST.LOG');
        rewrite(FidoStream);
        writeln(FidoStream, #13#10+CentreText('Terminate log file', 40));
        writeln(FidoStream, RepeatChar(196, 80));
        close(FidoStream);
        assign(Temp13, GetStrCase(DirectoryPart(Temp14))+'ADJUST.LOG');
        reset(Temp13, 1);
        seek(Temp13, filesize(Temp13));
        repeat
          blockread(Temp12, Addr^, 2048, Num16);
          blockwrite(Temp13, Addr^, Num16, Num15);                      { Write the buffered data. }
        until (Num16=0) or (Num16<>Num15);
        close(Temp12);
        close(Temp13);
        erase(Temp12);
        rename(Temp13, Temp14);
        if ioresult=0 then begin
        end;
      end;
      CloseWindow;
      freemem(Addr, 2048);
    end;
  end;
end;
{ Password checking settings and help. }
function DialogsAllocBufferPassword(var Arg; Arg2: word): byte;
var
  Buf214: array[1..13] of byte;
  Temp15: TStr12 absolute Buf214;
  Buf215: array[1..256] of byte;
  Temp16: text absolute Buf215;
  Buf216: array[1..4] of byte;
  Addr2: pointer absolute Buf216;
  Val24: byte;
  Val25: byte absolute Val24;
  Buf207: array[1..25] of byte;
  Temp17: TStr24 absolute Buf207;
  Buf198: array[1..24] of byte;
  Val26: byte;
  Val27: byte absolute Val26;
  Val28: byte;
  Val29: byte absolute Val28;
  Temp18: TStr24 absolute Val28;
  Val30: byte;
  Val31: byte absolute Val30;
begin
  Temp15 := 'PASSWORD.BAD';
  DialogsAllocBufferPassword := 1;
  if DialFlag14<>0 then begin
    Temp18 := UpperText(TrimRight(string(Arg)));
    if Val29<>0 then begin
      Val25 := 0;
      for Val31 := 1 to 10 do begin
        if (Slot26[Val31].v<>0) and ((pos(Temp18, UpperText(UserBuf5Buffer[Val31])))<>0) then begin
          Val25 := 1;
        end;
      end;
      if Val29<=3 then begin
        Val25 := 1;
      end else begin
        if TrimChars(Temp18, [Val27])='' then begin
          Val25 := 1;
        end else begin
          if (TrimChars(Temp18, [48..57])='') and (Val29<6) then begin
            Val25 := 1;
          end;
        end;
      end;
      if Val25=0 then begin
        getmem(Addr2, 8192);                                            { Allocate the work area. }
        if TermUtilFindFile(Temp15)<>0 then begin
          assign(Temp16, UtilFlag6View+Temp15);
        end else begin
          assign(Temp16, Temp15);
        end;
        {$I+}settextbuf(Temp16, Addr2^, 8192); {$I-}
        reset(Temp16);
        if ioresult=0 then begin
          Val25 := 0;
          {$I+}while ((byte(eof(Temp16)))=0) and (Val25=0) do begin{$I-}
            {$I+}readln(Temp16, Temp17); {$I-}
            if UpperText(Temp17)=Temp18 then begin
              Val25 := 1;
            end;
          end;
          close(Temp16);
          FidoNum3 := ioresult;
        end else begin
          if ConfirmChoice('PASSWORD.BAD not found, turn this option off ?', 0, 0)<>0 then begin
            DialFlag14 := 0;
          end;
        end;
        freemem(Addr2, 8192);
      end;
      if Val25<>0 then begin
        SetHelpTopic('TOGGLESM.HLP', '^hPassword checking^n');          { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        if (ConfirmChoice('WARNING BAD PASSWORD ('+string(Arg)+'), USE ANYWAY (F1 for help)', 0, 0))=0 then begin
          DialogsAllocBufferPassword := 0;
          byte(Arg) := 0;
        end;
      end;
    end;
  end;
end;
{ Window for String grabber. }
procedure ShowDialogs4;
begin
  if DialFlag<>0 then begin
    OpenWindow(CentreCol - 36, 4, CentreCol + 36, 15, SetuFlag31, SetuFlag33, 3, 2, SetuFlag32, ' String grabber ');
    RunWindows4;
    UserFlag51 := SetuFlag33;
    WriteAt(2, 2, 'This function allows you to insert a string into the string buffer.');
    WriteAt(2, 3, 'You can recall the string in any input string function, by pressing');
    WriteAt(2, 4, 'Cursor up/down. Up to 16 strings can be saved with this function.');
    WriteAt(2, 5, 'Edit/view all historical/grabbed strings by pressing Alt-F9');
    WriteAt(2, 6, 'You can adjust the size of the grabber with Shift+Cursor left/right');
    WriteAt(2, 7, 'and grab several lines with Shift+Cursor up/down...');
    WriteAt(2, 8, 'Press Z for zooming grabber to minimum/maximum');
    WriteAt(2, 9, 'Also use mouse to move around. Buttons: Left = Grab, Right = Adjust');
    LastKey := ReadKeyCode;
    CloseWindow;
  end;
  RunWinPick3;
end;
{ Write the buffered data. }
procedure DialogsWriteBlock;
begin
  assign(ImpoArea5, ProgFlagView+'TERMINAT.SBK');
  rewrite(ImpoArea5, 1);
  blockwrite(ImpoArea5, EngNum4Value, 4);
  CallTotal3 := MainFlag7Word;
  blockwrite(ImpoArea5, CallTotal3Value, 4);
  blockwrite(ImpoArea5, UITotalPtr^, MainFlag7Word);
  blockwrite(ImpoArea5, DialAddr^, MainFlag7Word);
  close(ImpoArea5);
  FidoNum3 := ioresult;
end;
{ Read the next block. }
procedure DialogsReadBlock2;
var
  Buf191: array[1..4] of byte;
  Val32: byte absolute Buf191;
  Total8: longint absolute Buf191;
  Num17: word absolute Buf191;
begin
  assign(ImpoArea5, ProgFlagView+'TERMINAT.SBK');
  reset(ImpoArea5, 1);
  if ioresult=0 then begin
    blockread(ImpoArea5, EngNum4Value, 4);
    blockread(ImpoArea5, Val32, 4);
    if MainFlag7Word>=Total8 then begin
      blockread(ImpoArea5, UITotalPtr^, Num17);
      blockread(ImpoArea5, DialAddr^, Num17);
    end else begin
      blockread(ImpoArea5, UITotalPtr^, MainFlag7Word);
      seek(ImpoArea5, (Total8 div 2) + 8);
      blockread(ImpoArea5, DialAddr^, MainFlag7Word);
    end;
    close(ImpoArea5);
    FidoNum3 := ioresult;
  end;
end;
{ Save the screen for the dialogue. }
procedure ShowDialogsConfiguration;
var
  Val16: byte;
  Val17: byte absolute Val16;
  Val19: byte;
  Val33: byte absolute Val19;
  Val34: byte;
  Val35: byte absolute Val34;
  Buf191: byte;
  Val32: byte absolute Buf191;
  Val36: byte;
  Val37: byte absolute Val36;
  Buf217: byte;
  Val38: byte absolute Buf217;
begin
  ScanWinPick2;
  Val37 := EngFlag6;
  EngFlag6 := 1;
  Val38 := DialFlag5;
  DialFlag5 := 1;
  OpenWindow(CentreCol - 37, 3, CentreCol + 38, 14, InfoFlag14, InfoFlag14, 3, 1, InfoFlag15, GetStrUtil14(
  'é#'#31'J'#11'Š'#19'ã8'#1'IgÀ©Ø',
11327, -1161946306));
  UserFlag51 := InfoFlag15;
  WriteAt(17, 2, GetStrUtil14('ñ‚ý~|Pü¤V9ègúR¾ï&gòa^ÂMìêµ'#4'ü„ñ‰ÍÚd%ñ©'#3'qÉ', 71961, -1161930384));
  WriteAt(3, 4, GetStrUtil14(
'‚m¥w'#1'2 ³i°ø]4'#18#6'ƒºœ™m'#25'”“–'#0'‘'#14'%'#20'¤è2‰®mNh|\ÊÑ35Ù'#17'û¢'#29'³„’¨˜O•GœÂ°Þ'#127'1û“^'#12, 55099,
-1161895619));
  WriteAt(3, 5, GetStrUtil14(
'Ò`»±jeö'#27'G'#255'Ç‡¡Ë¨'#4'4>Ã'#127'CMdx]ÞÁ«<×Ý-åSgPÃÄ‹@0_'#29'%­²+Œ,LRódÐç¾‹19'#19'ï'#9'µï¸ŸÕ‘', 52085,
-1161889647));
  WriteAt(3, 6, GetStrUtil14(
'Q'#1'öÍ>W3ù,d0ÏÄgì`µ†ÔšG&ƒ¤r§'#19':²&±¢ó‡b'#2';Piü'#17'5H2}DŸ''‹'#20#10'_è¾»W'#29#4#127'—'#17' »¢ì', 89890,
-1161913300));
  WriteAt(3, 7, chr(HelpFlag3)+' Change configuration '+chr(HelpFlag2)+'  menu (ALT-O)');
  WriteAt(6, 9, GetStrUtil14(
#3'HSŸîá'#23#17#21'3B8‚+û'#15#255#15'ù9Á¬ÃWjWp€õãk˜ÏÌY'#27'qˆOY'#2'p¨å©j•¤&}>;NÙÏ8¶'#127'žÓ', 61697, -1161920165));
  ColourRect(40, 6, 58, 6, SetuFlag33);
  PutCellAttr(41, 6, FileFlag16);
  PutCellAttr(3, 7, SetuFlag31);
  PutCellAttr(26, 7, SetuFlag31);
  if XferFlag8=0 then begin
    Val17 := GetWinPick6;
    Val33 := GetWinPick5;
    Val35 := GetWinPick7;
    SetWinPick(0);
    SetWinPick2(0);
    SetWinPick3(0);
    Val32 := 0;
    MoveCursor(1, 2);
    while (KeyReady=0) and (GetMouseDrv=0) do begin
      StartClock(6);                                                    { Mark the start of the interval. }
      while (KeyReady=0) and (ElapsedTicks(6)<15) do begin
        RunTaskEnv2;
      end;
      inc(Val32);
      if Val32>3 then begin
        Val32 := 1;
      end;
      case Val32 of
        1: begin
          SetWinPick2(0);
          SetWinPick(0);
          SetWinPick3(1);
        end;
        2: begin
          SetWinPick2(0);
          SetWinPick(1);
          SetWinPick3(0);
        end;
        3: begin
          SetWinPick2(1);
          SetWinPick(0);
          SetWinPick3(0);
        end;
      end;
    end;
    SetWinPick(Val33);
    SetWinPick2(Val17);
    SetWinPick3(Val35);
  end;
  EngFlag6 := Val37;
  DialFlag5 := Val38;
  if GetMouseDrv<>0 then begin
    LastKey := GetMouseDrv2;
  end;
  ScanWinPick2;
  CloseWindow;
end;
{ Mark the start of the interval. }
procedure DrawDialogsCall(Arg: TStr40);
begin
  RunTermEng3('Incoming call');
  if (TOctetView10(Arg).v)<>0 then begin
    RunTermEng3('CallerID: '+Arg);
  end;
  TermEngClearBuffer;
  WaitTicks(50);
  ImpoFlag7Text := 'Answering call';
  if ModeFlag7<>0 then begin
    UpperTermEngDial(DialBuf3View, 0);
    ShowErrorMessage(ImpoFlag7Text, 1);
    RunTermEng3(ImpoFlag7Text);
  end else begin
    ShowTermUtil('Incoming call, press Y to pick up phone     ');
    if (TOctetView10(Arg).v)<>0 then begin
      WriteAt(3, 3, '(CallerID: '+copy(Arg, 1, 30)+')');
    end;
    StartClock(6);
    while (KeyReady=0) and (ElapsedSecs(6)<10) do begin
      WriteAt(45, 2, NumberField(10 - ElapsedSecs(6), 2));
    end;
    CloseWindow;
    if KeyReady<>0 then begin
      LastKey := GetWinPick10(ReadKeyCode);
      if LastKey=89 then begin
        RunTermEng3(ImpoFlag7Text);
        UpperTermEngDial(DialBuf3View, 0);
      end;
    end;
    TermEngClearBuffer;
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogsMenu: word;
var
  Buf191: array[1..2] of byte;
  Val32: byte absolute Buf191;
  Num17: word absolute Buf191;
  Buf217: array[1..2] of byte;
  Num18: word absolute Buf217;
begin
  OpenWindow(1, 1, 80, 25, UIFlag33, InfoFlag22, 0, 0, 0, '');
  RunWindows4;
  if SetuFlag53<>0 then begin
    RunMouseDrv15;
    DialFlag4 := 1;
    if GetMouseDrv<>0 then begin
      while (MouseRelease(1, PhonNum3Value, SetuFlag2, MouseKeys)=0) and (MouseRelease(2, PhonNum3Value, SetuFlag2,
  MouseKeys)=0) do begin
        RunTaskEnv2;
      end;
    end;
  end;
  UserFlag51 := UIFlag33;
  WriteAt(16, 1, '³');
  WriteAt(80, 1, '³');
  WriteAt(16, 2, '³');
  WriteAt(80, 2, '³');
  WriteAt(16, 3, 'À'+RepeatChar(196, 63)+'Ù');
  UserFlag51 := InfoFlag22;
  WriteAt(18, 1, 'VISIBLE FAST (tm) access menu. Press key or left mouse button');
  WriteAt(21, 2, 'Press mouse button in lower right corner for this menu');
  UserFlag51 := UIFlag33;
  for Num17 := 1 to 25 do begin
    WriteAt(2, Val32, 'Alt-'+chr(Num17 + 64));
  end;
  UserFlag51 := InfoFlag22;
  WriteAt(8, 1, 'Editor');
  WriteAt(8, 2, 'ScrBack');
  WriteAt(8, 3, 'ClrScr');
  WriteAt(8, 4, 'PhoneBk');
  WriteAt(8, 5, 'Echo');
  WriteAt(8, 6, 'FileMan');
  WriteAt(8, 7, 'Script');
  WriteAt(8, 8, 'Hangup');
  WriteAt(8, 9, 'Image');
  WriteAt(8, 10, 'DOS');
  WriteAt(8, 11, 'Grab');
  WriteAt(8, 12, 'Capture');
  WriteAt(8, 13, 'Misc');
  WriteAt(8, 14, 'UseName');
  WriteAt(8, 15, 'Config');
  WriteAt(8, 16, 'Comm');
  WriteAt(8, 17, 'Quit');
  WriteAt(8, 18, 'Downpth');
  WriteAt(8, 19, 'Pssword');
  WriteAt(8, 20, 'Emulate');
  WriteAt(8, 21, 'SysInfo');
  WriteAt(8, 22, 'VFAST');
  WriteAt(8, 23, 'Xlate');
  WriteAt(8, 24, 'Exit');
  WriteAt(8, 25, 'Chat');
  UserFlag51 := UIFlag33;
  for Num17 := 1 to 9 do begin
    WriteAt(16, Num17 + 4, 'Alt-F'+LongStr(Num17));
  end;
  WriteAt(16, 14, 'AltF10');
  WriteAt(16, 15, 'AltF12');
  for Num17 := 1 to 9 do begin
    WriteAt(16, Num17 + 15, 'Alt-'+LongStr(Num17));
  end;
  WriteAt(16, 25, 'Alt-0');
  UserFlag51 := InfoFlag22;
  WriteAt(23, 5, 'Status<');
  WriteAt(23, 6, 'Status>');
  WriteAt(23, 7, 'Pause');
  WriteAt(23, 8, 'IEMSI');
  WriteAt(23, 9, 'Tagger');
  WriteAt(23, 10, 'TagMenu');
  WriteAt(23, 11, 'Point');
  WriteAt(23, 12, 'Search');
  WriteAt(23, 13, 'Strings');
  WriteAt(23, 14, 'CDplay');
  WriteAt(23, 15, 'Fax');
  WriteAt(23, 16, 'Sound');
  WriteAt(23, 17, 'ANSImus');
  WriteAt(23, 18, 'Statlin');
  WriteAt(23, 19, 'Logfile');
  WriteAt(23, 20, 'AddLF');
  WriteAt(23, 21, 'IEMSI');
  WriteAt(23, 22, 'Ctrl');
  WriteAt(23, 23, 'Alt');
  WriteAt(23, 24, 'Sh+Ctrl');
  WriteAt(23, 25, 'AutoCap');
  UserFlag51 := UIFlag33;
  for Num17 := 1 to 9 do begin
    WriteAt(31, Num17 + 4, 'C-Sh-F'+LongStr(Num17));
  end;
  WriteAt(31, 14, 'C-Sh-F0');
  UserFlag51 := InfoFlag22;
  for Num17 := 1 to 10 do begin
    WriteAt(39, Num17 + 4, SetuFlag38Buffer[Num17]);
  end;
  UserFlag51 := UIFlag33;
  for Num17 := 1 to 9 do begin
    WriteAt(44, Num17 + 4, 'C-F'+LongStr(Num17));
  end;
  WriteAt(44, 14, 'C-F0');
  UserFlag51 := InfoFlag22;
  for Num17 := 1 to 10 do begin
    WriteAt(49, Num17 + 4, copy(EntrBuf3Buffer[Num17], 1, 31));
  end;
  UserFlag51 := UIFlag33;
  for Num17 := 1 to 9 do begin
    WriteAt(31, Num17 + 15, 'F'+LongStr(Num17));
  end;
  WriteAt(31, 25, 'F0');
  for Num17 := 1 to 9 do begin
    WriteAt(55, Num17 + 15, 'S-F'+LongStr(Num17));
  end;
  WriteAt(55, 25, 'S-F0');
  UserFlag51 := InfoFlag22;
  for Num17 := 17 to 26 do begin
    WriteAt(34, Num17 - 1, EntrBufBuffer[Num17]);
  end;
  for Num17 := 39 to 48 do begin
    WriteAt(60, Num17 - 23, EntrBufBuffer[Num17]);
  end;
  if StarFlag16<>7 then begin
    ScanMenuFmt(500);
    ScanWinPick2;
    ShowDialogsConfiguration;
  end else begin
    if GetMouseDrv<>0 then begin
      Num18 := GetMouseDrv2;
    end;
    Num18 := 0;
    LastKey := 0;
    repeat
      while (KeyReady=0) and (GetMouseDrv=0) do begin
        RunTaskEnv2;
      end;
      if GetMouseDrv<>0 then begin
        LastKey := GetMouseDrv2;
        if LastKey=60928 then begin
          LastKey := 27;
        end else begin
          Num17 := MouseCol;
          SetuNum5 := MouseRow;
          if (Num17<>80) or (SetuNum5<>25) then begin
            if (Num17<=14) and (SetuNum5<=25) then begin
              Num18 := HostFlag2Buffer[SetuNum5] + 256;
            end else begin
              if (Num17>=15) and (Num17<=29) and (SetuNum5>=5) and (SetuNum5<=14) then begin
                Num18 := (SetuNum5 + 360) - 5;
              end else begin
                if (Num17>=15) and (Num17<=29) and (SetuNum5=15) then begin
                  Num18 := 396;
                end else begin
                  if (Num17>=15) and (Num17<=29) and (SetuNum5>=16) and (SetuNum5<=25) then begin
                    Num18 := (SetuNum5 + 376) - 16;
                  end else begin
                    if (Num17>=44) and (Num17<=80) and (SetuNum5>=5) and (SetuNum5<=14) then begin
                      Num18 := (SetuNum5 + 350) - 5;
                    end else begin
                      if (Num17>=31) and (Num17<=54) and (SetuNum5>=16) and (SetuNum5<=25) then begin
                        Num18 := (SetuNum5 + 315) - 16;
                      end else begin
                        if (Num17>=55) and (Num17<=80) and (SetuNum5>=16) and (SetuNum5<=25) then begin
                          Num18 := (SetuNum5 + 340) - 16;
                        end else begin
                          if (Num17>=31) and (Num17<=43) and (SetuNum5>=5) and (SetuNum5<=14) then begin
                            KeysFlag4 := 1;
                            Num18 := (SetuNum5 + 350) - 5;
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
    until (Num18<>0) or (KeyReady<>0) or (LastKey=27);
  end;
  CloseWindow;
  DialFlag4 := 1;
  ShowDialogsMenu := Num18;
end;
{ Get dialogs. }
function GetDialogs2(Arg: byte): byte;
begin
  if Arg<=9 then begin
    GetDialogs2 := 1;
    if Arg in [4..6] then begin
      GetDialogs2 := 0;
    end;
  end else begin
    GetDialogs2 := 0;
    if Slot25[Arg].v<>0 then begin
      GetDialogs2 := 1;
    end;
  end;
end;
{ Run dialogs. }
function RunDialogs(Arg: TStr79; Arg2: TStr79; Arg3: longint; Arg4: byte): byte;
var
  Buf218: array[1..128] of byte;
  Val39: byte absolute Buf218;
  Temp19: file absolute Buf218;
  Buf219: array[1..128] of byte;
  Val40: byte absolute Buf219;
  Temp20: file absolute Buf219;
  Buf220: array[1..2] of byte;
  Num19: word absolute Buf220;
  Buf221: array[1..2] of byte;
  Num20: word absolute Buf221;
  Buf222: array[1..2] of byte;
  Num21: word absolute Buf222;
  Buf223: array[1..4] of byte;
  Addr3: pointer absolute Buf223;
  Buf224: array[1..2] of byte;
  Num22: word absolute Buf224;
  Buf225: array[1..4] of byte;
  Total11: longint absolute Buf225;
  { Window for Copying. }
  procedure DialogsReadBlockFile2(Temp9: string);
  begin
    close(Temp19);
    reset(Temp20, 128);
    setftime(Val40, DialTotal4);
    close(Temp20);
    setfattr(Val39, Num19);
    if LastKey=27 then begin
      erase(Temp20);
    end else begin
      setfattr(Val40, Num19);
    end;
    FidoNum3 := ioresult;
    if (TOctetView5(Temp9).v)<>0 then begin
      ShowErrorMessage(Temp9, 1);
    end;
  end;
begin
  RunDialogs := 0;
  if ((TOctetView16(Arg2).v)<>92) and ((TDataFields(Arg2).v)<>58) then begin
    Arg2 := FileFlag26View+Arg2;
  end;
  if Arg4<>0 then begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 12, InfoFlag14, InfoFlag14, 3, 0, InfoFlag15, ' Copying ');
  end;
  if maxavail>57344 then begin
    Num22 := 57344;
  end else begin
    if maxavail>=8192 then begin
      Num22 := (maxavail div 8192) * 8192;
    end else begin
      ShowErrorMessage('Not enough memory for copybuffer', 1);
      LastKey := 27;
      exit;
    end;
  end;
  Arg := fexpand(Arg);
  Arg2 := fexpand(Arg2);
  UserFlag51 := InfoFlag14;
  WriteAt(2, 2, 'From   : '+PadRight(copy(Arg, 1, 60), 60));
  WriteAt(2, 3, 'Info   : '+RepeatChar(32, 55));
  WriteAt(2, 4, 'To     : '+PadRight(copy(Arg2, 1, 60), 60));
  WriteAt(2, 5, 'Info   : '+RepeatChar(32, 55));
  WriteAt(2, 7, 'Buffer : '+LongStr(Num22)+'   ');
  WriteAt(2, 8, 'Copy   :           ');
  WriteAt(25, 8, RepeatChar(176, 50));
  WriteAt(2, 9, 'Kb/Sec :      ');
  WriteAt(17, 10, '(Press W to toggle wait after file on networks)');
  findfirst(Arg, 63, SearchRec(ConfBuf9View));                          { Start the directory search. }
  if DosStatus<>0 then begin
    ShowErrorMessage(FormatDialogsError(DosStatus), 1);
  end else begin
    Arg3 := HostTotal;
    unpacktime(DialTotal4, DateTime(EmsiNum2View));
    WriteAt(11, 3, PadRight(LongStr(HostTotal)+' bytes', 16)+'  '+ZeroPad(EmsiNum3, 2)+DialFlag11View+
MonthAbbrevBuffer[HostNum]+DialFlag11View+LongStr(EmsiNum2)+'  '+GetMenuFmt2(EmsiNum4, EmsiNum5, EmsiNum6));
    ColourRect(11, 2, 75, 6, InfoFlag15);
    assign(Temp19, Arg);
    getfattr(Val39, Num19);
    setfattr(Val39, 32);
    reset(Temp19, 1);
    if ioresult<>0 then begin
      setfattr(Val39, Num19);
      ShowErrorMessage('Could not open file', 1);
    end else begin
      if FileFlag37=0 then begin
        findfirst(Arg2, 63, SearchRec(ConfBuf9View));
        if DosStatus=0 then begin
          unpacktime(DialTotal4, DateTime(EmsiNum2View));
          WriteColourAt(11, 5, InfoFlag15 or 128, PadRight(LongStr(HostTotal)+' bytes', 16)+'  '+ZeroPad(EmsiNum3, 2)+
DialFlag11View+MonthAbbrevBuffer[HostNum]+DialFlag11View+LongStr(EmsiNum2)+'  '+GetMenuFmt2(EmsiNum4, EmsiNum5, EmsiNum6));
          PhonFlag40 := ShowDialogs2(Arg2+' exists', 'Overwrite', 'Overwrite all', 'Skip', 0, 1);
          if PhonFlag40=0 then begin
            close(Temp19);
            FidoNum3 := ioresult;
            LastKey := 27;
            exit;
          end else begin
            if PhonFlag40=2 then begin
              FileFlag37 := 1;
            end else begin
              if PhonFlag40=3 then begin
                close(Temp19);
                FidoNum3 := ioresult;
                LastKey := 0;
                exit;
              end;
            end;
          end;
        end;
      end;
      assign(Temp20, Arg2);
      rewrite(Temp20, 1);
      if ioresult<>0 then begin
        setfattr(Val39, Num19);
        ShowErrorMessage('Could not write to file', 1);
      end else begin
        getmem(Addr3, Num22);                                           { Allocate the work area. }
        CallTotal3 := 0;
        CallTotal5 := 0;
        StartClock(8);
        LastKey := 0;
        if Arg3>0 then begin
          repeat
            blockread(Temp19, Addr3^, 57344, Num20);
            if ioresult<>0 then begin
              DialogsReadBlockFile2('Error reading from file');
              freemem(Addr3, Num22);
              exit;
            end;
            blockwrite(Temp20, Addr3^, Num20, Num21);
            if ioresult<>0 then begin
              DialogsReadBlockFile2('Error writing to file');
              freemem(Addr3, Num22);
              exit;
            end;
            inc(CallTotal3, Num21);
            WriteColourAt(11, 8, InfoFlag15, LongStr(CallTotal3));
            if ElapsedSecs(8)>0 then begin
              WriteAt(11, 9, LongStr((CallTotal3 div 1024) div ElapsedSecs(8))+'   ');
            end;
            if Arg3=0 then begin
              Arg3 := 1;
            end;
            CallTotal4 := (((CallTotal3 * 100) div Arg3) * 50) div 100;
            if CallTotal4<0 then begin
              CallTotal4 := 0;
            end;
            if CallTotal4>50 then begin
              CallTotal4 := 50;
            end;
            if CallTotal5<>CallTotal4 then begin
              WriteColourAt(25, 8, InfoFlag14, RepeatChar(219, CallTotal4Value));
            end;
            CallTotal5 := CallTotal4;
            if KeyReady<>0 then begin
              LastKey := ReadKeyCode;
            end;
            if GetWinPick10(LastKey)=87 then begin
              DialFlag20 := byte(DialFlag20=0);
            end;
          until (Num20=0) or (Num21<>Num20) or (LastKey=27);
          if Num21<>Num20 then begin
            ShowErrorMessage('Out of diskspace', 1);
            LastKey := 27;
          end;
        end;
        DialogsReadBlockFile2('');
        freemem(Addr3, Num22);                                          { Return the work area to the heap. }
        if LastKey<>27 then begin
          RunDialogs := 1;
          if DialFlag20<>0 then begin
            ShowTermUtil('Relaxing   ');
            Total11 := Arg3 div 100000;
            if Total11<1 then begin
              Total11 := 1;
            end else begin
              if Total11>12 then begin
                Total11 := 12;
              end;
            end;
            StartClock(8);
            while (ElapsedSecs(8)<Total11) and (KeyReady=0) do begin
              WriteAt(12, 2, NumberField(Total11 - ElapsedSecs(8), 2));
            end;
            if KeyReady<>0 then begin
              LastKey := ReadKeyCode;
            end;
            CloseWindow;
          end;
        end;
      end;
    end;
  end;
end;
end.
