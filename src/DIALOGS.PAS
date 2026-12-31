{ General services: file copy. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Dialogs;
interface
uses Imports;
function GetDialogs: TStr30;
procedure SetDialogsPassword(var Arg5);
function ReportDialogsEditor(Arg5: string): boolean;
function ReportDialogsList(Arg4: string; Arg5: byte): boolean;
procedure SetDialogs;
procedure DialogsUpdateDialogs17;
procedure DialogsCallDos;
procedure DialogsCallDos3;
procedure DialogsUpdateSetup(Arg5: byte);
procedure DialogsUpdateDialogs18;
procedure ReportDialogs;
procedure ReportDialogsCarrier(Arg5: pointer);
procedure ReportDialogsCarrier2(Arg5: byte);
function ConfirmChoice(Arg3: TStr80; Arg4: byte; Arg5: byte): boolean;
function ShowDialogs(Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
function ShowDialogs2(Arg11: TStr80; Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte): char;
function ShowDialogs5(Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte):
  char;
function DialogsGetDialogs24(Arg14: TStr80; Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4:
  byte; Arg5: byte): char;
function DialogsGetDialogs25(Arg15: TStr80; Arg14: TStr80; Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80;
  Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
function DialogsGetDialogs26(Arg16: TStr80; Arg15: TStr80; Arg14: TStr80; Arg9: TStr80; Arg11: TStr80; Arg13: TStr80;
  Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5:
    byte): byte;
function DialogsGetDialogs27(Arg17: TStr80; Arg18: TStr80; Arg19: TStr80; Arg16: TStr80; Arg15: TStr80; Arg14: TStr80;
  Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80;
    Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
procedure DialogsAssignFile(Arg4: string; Arg5: char);
procedure ReportDialogsCarrier3(Arg3: byte; Arg4: byte; Arg5: byte);
function DialogsAssignFile2(Arg5: byte): boolean;
procedure DialogsSetClose5;
function DialogsGetTerminal(Arg4: byte; Arg5: byte): TStr60;
function GetDialogsProtocol(Arg5: byte): string;
function ShowDialogsPassword(Arg5: TStr40): string;
procedure RunDialogs2;
function DialogsGetDialogs20(Arg5: char): char;
procedure ShowDialogsDevice(Arg3: byte; var Arg5);
function FormatDialogsError(Arg5: integer): TStr40;
procedure DialogsReadBlockFile;
function DialogsAllocBufferPassword(var Arg3; Arg4: word; Arg5: byte): boolean;
procedure ShowDialogs4;
procedure DialogsWriteBlock;
procedure DialogsReadBlock2;
procedure ShowDialogsConfiguration;
function DrawDialogsCall(Arg5: TStr40): boolean;
function ShowDialogsMenu: word;
function GetDialogs2(Arg5: byte): boolean;
function RunDialogs(Arg6: TStr79; Arg7: TStr79; Arg4: pointer; Arg5: byte): boolean;
function DialogsGetDialogs23(Arg5: word): TStr20;
procedure DialogsUpdateDigits(var Arg3; Arg5: TStr40);
procedure DialogsUpdateDialogs19;
procedure UpdateBuffer;
procedure DialogsUpdateDialogs20;
implementation

{ Update CallArea4, InfoArea4, Temp and call randomize. }
function GetDialogs: TStr30;
var
  Value: TByteArray1;
  Temp: TStr30;  { temp }
  Value2: byte absolute Temp;

begin
  randomize;
  Value2 := 0;
  for CallArea4 := 1 to DialArea37 do begin
    InfoArea4 := chr(0);
    while not (InfoArea4 in ['0'..'1', 'a'..'z']) do begin
      InfoArea4 := char(random(256));
    end;
    Temp := Temp+InfoArea4;
  end;
  GetDialogs := Temp;
end;


{ Call TermKeysUpdateTermKeys20 and TStr30. }
procedure SetDialogsPassword(var Arg5);

begin
  if (DialArea37<>0) and (byte(Arg5)=0) then begin
    TermKeysUpdateTermKeys20('Generating password', 10, 0);
    TStr30(Arg5) := GetDialogs;
  end;
end;


{ Call TermKeysUpdateTermKeys19 and compute the return value. }
function ReportDialogsEditor(Arg5: string): boolean;

begin
  ReportDialogsEditor := false;
  if SetuArea89=0 then begin
    TermKeysUpdateTermKeys19('No editor defined, (Alt-O,F)', 1);
  end else if RunExternalProgram('', SetuArea89View+' '+Arg5, 0, 0, 1) then begin
    ReportDialogsEditor := true;
  end;
end;


{ Call TermKeysUpdateTermKeys19 and compute the return value. }
function ReportDialogsList(Arg4: string; Arg5: byte): boolean;

begin
  ReportDialogsList := false;
  if PbSeArea131=0 then begin
    TermKeysUpdateTermKeys19('No viewer defined, (Alt-O,F)', 1);
  end else if pos('@LIST', UpdateApmiApmo4(PbSeArea131View))<>0 then begin
    ReportDialogsList := boolean(FileViewGetFileView3(ReplaceChars(Arg4, [1], 33), Arg5, false, 0));
  end else if RunExternalProgram('', PbSeArea131View+' '+Arg4, 0, 0, 1) then begin
    ReportDialogsList := true;
  end;
end;


{ Update PbSeArea409, DialArea47, DialArea48. }
procedure SetDialogs;

begin
  PbSeArea409 := '*';
  DialArea47 := '-';
  DialArea48 := '+';
  DialArea49 := '.';
  DialArea50 := '/';
  DialArea51 := #13;
  DialArea52 := #9;
  DialArea53 := #127;
  DialArea54 := #8;
  DialArea55 := '0';
  DialArea56 := '1';
  DialArea57 := '2';
  DialArea58 := '3';
  DialArea59 := '4';
  DialArea60 := '5';
  DialArea61 := '6';
  DialArea62 := '7';
  DialArea63 := '8';
  DialArea64 := '9';
  DialArea65 := #27'[A';
  DialArea66 := #27'[B';
  DialArea67 := #27'[D';
  DialArea68 := #27'[C';
  DialArea69 := #127;
  DialArea70 := #27'[A';
  DialArea71 := #27'[B';
  DialArea72 := #27'[D';
  DialArea73 := #27'[C';
  DialArea74 := #13;
end;


{ Update FileArea22. }
procedure DialogsUpdateDialogs17;

begin
  { Allow for the width of the current screen. }
  if (KeysArea27 in [10..11]) or (CnstArea28View[ord(StarArea30)].a=0) and (ScreenCols<='P') then begin
    FileArea22 := 0;
  end else begin
    FileArea22 := (ord(ScreenCols)-80) shr 1;
  end;
end;


{ Dispatch on UserArea39 and call MouseDrvUpdateMouseDrv17, SetMouseDrv2. }
procedure DialogsCallDos;

begin
  if MousArea6<>0 then begin
    MouseDrvUpdateMouseDrv17;
    SetMouseDrv2;
  end;
  if SessArea13 then begin
    EmulArea21 := char(ord(ScreenRows)-1);                            { Allow for the current screen height. }
  end else begin
    EmulArea21 := ScreenRows;
  end;
  EmulArea22 := ScreenCols;
  if WindArea>=2 then begin
    case UserArea39 of
      1: begin
        if ScreenRows<>#25 then begin
          WindowsUpdateWindows41;
        end;
      end;
      2: begin
        if ScreenRows<>#30 then begin                                 { Allow for the current screen height. }
          ProcessWindows4;
        end;
      end;
      3: begin
        if not (ScreenRows in ['+', '2']) then begin
          WindowsUpdateWindows42;
        end;
      end;
      4: begin
        FidoArea18 := false;
        for CallArea4 := 1 to 4 do begin
          if CnstArea29View[CallArea4]<>0 then begin
            FidoArea18 := true;
          end;
        end;
        if FidoArea18 then begin
          DialArea75 := DialArea25;
          DialArea76 := DialArea26;
          DialArea77 := DialArea27;
          DialArea78 := DialArea28;
          Intr(16, DialArea75);                                       { Call the Video BIOS. }
          WindowsCallDos;
        end;
      end;
    end;
  end;
  if StarArea26=0 then begin
    DialogsUpdateDialogs18;
    TermKeysUpdateTermKeys22;
    DialogsUpdateDialogs17;
  end;
  if MousArea6<>0 then begin
    MouseDrvUpdateMouseDrv17;
    ResetMouse;
    SetMouseDrv;
    SetMouseWindow(1, 1, ord(ScreenCols), ord(ScreenRows));
  end;
  if UserArea42<>0 then begin
    WindowsCallDos6(1);
  end;
end;


{ Dispatch on UserArea39 and call WindowsUpdateWindows41, ProcessWindows4. }
procedure DialogsCallDos3;

begin
  if WindArea>=2 then begin
    case UserArea39 of
      1: begin
        if ScreenRows<>#25 then begin                                 { Allow for the current screen height. }
          WindowsUpdateWindows41;
        end;
      end;
      2: begin
        if ScreenRows<>#30 then begin
          ProcessWindows4;
        end;
      end;
      3: begin
        if not (ScreenRows in ['+', '2']) then begin                  { Allow for the current screen height. }
          WindowsUpdateWindows42;
        end;
      end;
      4: begin
        FidoArea18 := false;
        for CallArea4 := 9 to 12 do begin
          if CnstArea29View[CallArea4]<>0 then begin
            FidoArea18 := true;
          end;
        end;
        if FidoArea18 then begin
          DialArea75 := DialArea29;
          DialArea76 := DialArea30;
          DialArea77 := DialArea31;
          DialArea78 := DialArea32;
          Intr(16, DialArea75);                                       { Call the Video BIOS. }
          WindowsCallDos;
        end;
      end;
    end;
  end;
  if UserArea42<>0 then begin
    WindowsCallDos6(0);
  end;
end;


{ Update EmulArea21, EmulArea22, FidoArea18 and call MouseDrvUpdateMouseDrv17. }
procedure DialogsUpdateSetup(Arg5: byte);

begin
  if (SetuArea78<>0) and (MousArea6<>0) then begin
    MouseDrvUpdateMouseDrv17;
    SetMouseDrv2;
  end;
  if SessArea13 then begin
    EmulArea21 := char(ord(ScreenRows)-1);                            { Allow for the current screen height. }
  end else begin
    EmulArea21 := ScreenRows;
  end;
  EmulArea22 := ScreenCols;
  if Arg5<>0 then begin
    FidoArea18 := false;
    for CallArea4 := 13 to 16 do begin
      if CnstArea29View[CallArea4]<>0 then begin
        FidoArea18 := true;
      end;
    end;
    if FidoArea18 then begin
      DialArea75 := DialArea33;
      DialArea76 := DialArea34;
      DialArea77 := DialArea35;
      DialArea78 := DialArea36;
      Intr(16, DialArea75);                                           { Call the Video BIOS. }
      WindowsCallDos;
    end else begin
      TermKeysUpdateTermKeys19('132 columns not defined in setup', 1);
    end;
  end else begin
    WindowsUpdateWindows41;
  end;
  DialogsUpdateDialogs18;
  DialogsUpdateDialogs17;
  if (SetuArea78<>0) and (MousArea6<>0) then begin
    MouseDrvUpdateMouseDrv17;
    ResetMouse;
    SetMouseDrv;
    WinPickUpdateWinPick19;
  end;
  TermKeysUpdateTermKeys22;
  if UserArea42<>0 then begin
    WindowsCallDos6(0);
  end;
end;


{ Update OpCrArea16, EngArea36 and call TermEmulUpdateTermEmul45. }
procedure DialogsUpdateDialogs18;

begin
  if SessArea13 then begin
    TermEmulUpdateTermEmul45(ord(ScreenCols), ord(ScreenRows)-1);
    OpCrArea16 := (ord(ScreenRows)-1-1)*256+ord(ScreenCols)-1;        { Allow for the width of the current screen. }
  end else begin
    TermEmulUpdateTermEmul45(ord(ScreenCols), ord(ScreenRows));
    OpCrArea16 := (ord(ScreenRows)-1)*256+ord(ScreenCols)-1;
    WindowsUpdateWindows43(char(1), ScreenRows, ScreenCols, ScreenRows, KeysArea9, 32);
  end;
  EngArea36 := 0;
  if SetuArea78<>0 then begin
    MouseDrvUpdateMouseDrv16;
  end;
  RunMouseDrv4;
end;


{ Update EngArea13, EmulArea4, DgroArea253 and call SetWinPick3. }
procedure ReportDialogs;

begin
  SetWinPick3(0);
  EngArea13 := 0;
  EmulArea4 := 0;
  DgroArea253 := 0;
  SessArea13 := DialArea18;
  if DialArea18 then begin
    DialogsUpdateDialogs18;
    TermEngGetTermEng11(FidoArea20, FidoArea21);
  end;
  SetTermEng(1);
  StarArea30 := DgroArea325;
  TermKeysUpdateTermKeys23(ord(StarArea30));
  TermKeysUpdateTermKeys22;
  if SetuArea78<>0 then begin
    MouseDrvUpdateMouseDrv16;
  end;
  TermKeysUpdateTermKeys20('Doorway mode is OFF', 7, 1);
end;


{ Update FidoArea23, ExtPArea31, ScrArea9 and call SetWinPick2. }
procedure ReportDialogsCarrier(Arg5: pointer);
var
  Num: longint;
  ArgView: longint absolute Arg5;

begin
  if SetuArea55<>0 then begin
    SetWinPick2(0);
  end;
  if EngArea13<>0 then begin
    ReportDialogs;
  end;
  if pointer(ArgView)=nil then begin
    Num := ElapsedSecs(1);
  end else begin
    Num := ArgView;
  end;
  if ExtPArea26<>0 then begin
    TermKeysUpdateTransfer(3);
  end;
  if (FileArea20<>(-1)) and (Num>30) then begin
    inc(PFields2(FidoArea32View[FileArea20])^.f);
  end;
  TermKeysUpdateTime(1, pointer(Num));
  FidoArea23 := SetuArea35;
  ExtPArea31 := SetuArea37;
  ScrArea9 := 0;
  EngArea12 := 0;
  EngArea16 := 0;
  EngArea17 := 0;
  DgroArea298 := 0;
  SessArea9 := 0;
  HostArea9 := 0;
  LogiArea := 0;
  SessArea12 := SessArea18;
  DialArea21 := ModeArea6;
  ExtPArea29 := SetuArea87;
  DialArea6 := 0;
  LogiArea2 := 0;
  LogiArea3 := 0;
  if SessArea7 then begin
    TermKeysUpdateTermKeys19('Carrier lost, chat session disabled', 1);
    TermScrUpdateAbort(0);
  end;
  if EngArea14<>0 then begin
    { Finish the output line. }
    writeln(EngArea55, #13#10+RepeatChar(ord(CallArea16), 79)+#13#10);
    NodeArea8 := ioresult;
    close(EngArea55);
    NodeArea8 := ioresult;
    EngArea14 := 0;
    TermKeysUpdateTermKeys19('Capture file closed', 1);
  end;
  StartClock(1);
  if SetuArea51<>0 then begin
    LastKey := 65264;
  end else begin
    LastKey := 0;                                                     { Check the keyboard input. }
  end;
end;


{ Call FlushInBuffer and ReportDialogs. }
procedure ReportDialogsCarrier2(Arg5: byte);
var
  Temp2: TByteArray8;  { argument to NewTimerSecs }
  Temp3: TByteArray8 absolute Temp2;

begin
  FlushInBuffer(longint(EngArea8));
  if EngArea13<>0 then begin
    ReportDialogs;
  end;
  if EngArea24=#5 then begin
    ApDigi14UpdateApDigi1443;
    NewTimerSecs(Temp2, 3);
    { Test for timeout. }
    while GetApCom3(longint(EngArea8)) and not TimerExpired(Temp3) do begin
      if CompArea5(EngArea8)<>0 then begin
      end;
    end;
    WaitTicks(50);
  end else if ModeArea42<>0 then begin
    SetDTR(EngArea8, 0);
    WaitTicks(word(ModeArea42));
    SetDTR(EngArea8, 1);
    SetRTS(EngArea8, true);
  end else begin
    TermEngWriteWrite10(ModeArea43, 0);
  end;
  DialArea22 := false;
  StartClock(6);                                                      { Mark the start of the interval. }
  while GetApCom3(longint(EngArea8)) and ((ElapsedSecs(6)<5) and not GetScreSave or (ElapsedSecs(6)<2)) do begin
    TaskEnvUpdateTaskEnv5;
  end;
  if GetApCom3(longint(EngArea8)) then begin
    TermKeysUpdateTermKeys19('Carrier still high, could not hangup', 1);
  end else begin
    StartClock(6);
    while TermEngGetTermEng9(HostArea12) and (ElapsedSecs(6)<5) do begin
      TaskEnvUpdateTaskEnv5;
    end;
    FlushInBuffer(longint(EngArea8));
  end;
  if Arg5=0 then begin
    ReportDialogsCarrier(nil);
  end;
end;


{ Update Arg3, UserArea76, HostArea27 and call WinPickUpdateWinPick17. }
function ConfirmChoice(Arg3: TStr80; Arg4: byte; Arg5: byte): boolean;
var
  Temp4: TByteArray1;  { temp4 }
  Temp5: TByteArray1;  { temp5 }
  Num2: word;
  Value3: byte;
  Value4: byte absolute Temp4;
  ArgView2: byte absolute Arg3;

begin
  Arg3 := ' '+Arg3+' ';
  if Arg5<>0 then begin
    Value4 := 1;
  end else begin
    Value4 := 2;
  end;
  WinPickUpdateWinPick17;
  if PbSeArea6=0 then begin
    Value3 := ord(ScreenRows) shr 1;                                  { Allow for the current screen height. }
  end else begin
    Value3 := PbSeArea6+1+1;
  end;
  OpenWindow(CentreCol-ArgView2 shr 1-3, Value3-1-1, char(CentreCol+ArgView2 shr 1+3), char(Value3+3), UserArea26,
  UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView2 shr 1-1-1, Value3-1, char(CentreCol+ArgView2 shr 1+1+1), char(Value3+1+1), UserArea26,
  UserArea28, 1, 0, UserArea27,
    Arg3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Yes');
  WriteAt(2, 2, 'No');
  HostArea27 := 89;
  ModeArea22 := 78;
  Num2 := PickItem(1, 2, Value4, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num2=27 then begin
    ConfirmChoice := boolean(Arg4);
  end else if Value4=1 then begin
    ConfirmChoice := true;
  end else begin
    ConfirmChoice := false;
  end;
end;


{ Update Arg13, UserArea76 and call WinPickUpdateWinPick17. }
function ShowDialogs(Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
var
  Temp6: TByteArray1;  { temp6 }
  Temp7: TByteArray1;  { temp7 }
  Num3: word;
  Value5: byte absolute Temp6;
  ArgView3: byte absolute Arg13;

begin
  Value5 := Arg5;
  Arg13 := ' '+Arg13+' ';
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-ArgView3 shr 1-3, ord(ScreenRows) shr 1-3, char(CentreCol+ArgView3 shr 1+3), char(ord(ScreenRows)
  shr 1+1+1),
    UserArea26, UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView3 shr 1-1-1, ord(ScreenRows) shr 1-1-1, char(CentreCol+ArgView3 shr 1+1+1), char(ord(
  ScreenRows) shr 1+1),
    UserArea26, UserArea28, 1, 0, UserArea27, Arg13);
  UserArea76 := UserArea28;
  WindowsCopyText(2, 1, Arg8);
  WindowsCopyText(2, 2, Arg3);
  Num3 := PickItem(1, 2, Value5, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num3=27 then begin
    ShowDialogs := Arg4;
  end else begin
    ShowDialogs := Value5;
  end;
end;


{ Update Arg11, UserArea76 and call WinPickUpdateWinPick17. }
function ShowDialogs2(Arg11: TStr80; Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte): char;
var
  Temp8: TByteArray1;  { temp8 }
  Temp9: TByteArray1;  { temp9 }
  Num4: word;
  Value6: byte absolute Temp8;
  ArgView4: byte absolute Arg11;

begin
  Value6 := Arg5;
  Arg11 := ' '+Arg11+' ';
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-ArgView4 shr 1-3, ord(ScreenRows) shr 1-3, char(CentreCol+ArgView4 shr 1+3), char(ord(ScreenRows)
  shr 1+3), UserArea26,
    UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView4 shr 1-1-1, ord(ScreenRows) shr 1-1-1, char(CentreCol+ArgView4 shr 1+1+1), char(ord(
  ScreenRows) shr 1+1+1),
    UserArea26, UserArea28, 1, 0, UserArea27, Arg11);
  UserArea76 := UserArea28;
  WindowsCopyText(2, 1, Arg13);
  WindowsCopyText(2, 2, Arg8);
  WindowsCopyText(2, 3, Arg3);
  Num4 := PickItem(1, 3, Value6, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num4=27 then begin
    ShowDialogs2 := char(Arg4);
  end else begin
    ShowDialogs2 := char(Value6);
  end;
end;


{ Update Arg9, UserArea76 and call WinPickUpdateWinPick17. }
function ShowDialogs5(Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5: byte):
  char;
var
  Temp10: TByteArray1;  { temp10 }
  Temp11: TByteArray1;  { temp11 }
  Num5: word;
  Value7: byte absolute Temp10;
  ArgView5: byte absolute Arg9;

begin
  Value7 := Arg5;
  Arg9 := ' '+Arg9+' ';
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-ArgView5 shr 1-3, ord(ScreenRows) shr 1-4, char(CentreCol+ArgView5 shr 1+3), char(ord(ScreenRows)
  shr 1+3), UserArea26,
    UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView5 shr 1-1-1, ord(ScreenRows) shr 1-3, char(CentreCol+ArgView5 shr 1+1+1), char(ord(
  ScreenRows) shr 1+1+1),
    UserArea26, UserArea28, 1, 0, UserArea27, Arg9);
  UserArea76 := UserArea28;
  WindowsCopyText(2, 1, Arg11);
  WindowsCopyText(2, 2, Arg13);
  WindowsCopyText(2, 3, Arg8);
  WindowsCopyText(2, 4, Arg3);
  Num5 := PickItem(1, 4, Value7, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num5=27 then begin
    ShowDialogs5 := char(Arg4);
  end else begin
    ShowDialogs5 := char(Value7);
  end;
end;


{ Update Arg14, UserArea76 and call WinPickUpdateWinPick17. }
function DialogsGetDialogs24(Arg14: TStr80; Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80; Arg3: TStr80; Arg4:
  byte; Arg5: byte): char;
var
  Temp12: TByteArray1;  { temp12 }
  Temp13: TByteArray1;  { temp13 }
  Num6: word;
  Value8: byte absolute Temp12;
  ArgView6: byte absolute Arg14;

begin
  Value8 := Arg5;
  Arg14 := ' '+Arg14+' ';
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-ArgView6 shr 1-3, ord(ScreenRows) shr 1-4, char(CentreCol+ArgView6 shr 1+3), char(ord(ScreenRows)
  shr 1+4), UserArea26,
    UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView6 shr 1-1-1, ord(ScreenRows) shr 1-3, char(CentreCol+ArgView6 shr 1+1+1), char(ord(
  ScreenRows) shr 1+3),
    UserArea26, UserArea28, 1, 0, UserArea27, Arg14);
  UserArea76 := UserArea28;
  WindowsCopyText(2, 1, Arg9);
  WindowsCopyText(2, 2, Arg11);
  WindowsCopyText(2, 3, Arg13);
  WindowsCopyText(2, 4, Arg8);
  WindowsCopyText(2, 5, Arg3);
  Num6 := PickItem(1, 5, Value8, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num6=27 then begin
    DialogsGetDialogs24 := char(Arg4);
  end else begin
    DialogsGetDialogs24 := char(Value8);
  end;
end;


{ Update Arg15, UserArea76 and call WinPickUpdateWinPick17. }
function DialogsGetDialogs25(Arg15: TStr80; Arg14: TStr80; Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80;
  Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
var
  Temp14: TByteArray1;  { temp14 }
  Temp15: TByteArray1;  { temp15 }
  Num7: word;
  Value9: byte absolute Temp14;
  ArgView7: byte absolute Arg15;

begin
  Value9 := Arg5;
  Arg15 := ' '+Arg15+' ';
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-ArgView7 shr 1-3, ord(ScreenRows) shr 1-5, char(CentreCol+ArgView7 shr 1+3), char(ord(ScreenRows)
  shr 1+4), UserArea26,
    UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView7 shr 1-1-1, ord(ScreenRows) shr 1-4, char(CentreCol+ArgView7 shr 1+1+1), char(ord(
  ScreenRows) shr 1+3),
    UserArea26, UserArea28, 1, 0, UserArea27, Arg15);
  UserArea76 := UserArea28;
  WindowsCopyText(2, 1, Arg14);
  WindowsCopyText(2, 2, Arg9);
  WindowsCopyText(2, 3, Arg11);
  WindowsCopyText(2, 4, Arg13);
  WindowsCopyText(2, 5, Arg8);
  WindowsCopyText(2, 6, Arg3);
  Num7 := PickItem(1, 6, Value9, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num7=27 then begin
    DialogsGetDialogs25 := Arg4;
  end else begin
    DialogsGetDialogs25 := Value9;
  end;
end;


{ Update Arg16, UserArea76 and call WinPickUpdateWinPick17. }
function DialogsGetDialogs26(Arg16: TStr80; Arg15: TStr80; Arg14: TStr80; Arg9: TStr80; Arg11: TStr80; Arg13: TStr80;
  Arg8: TStr80; Arg3: TStr80; Arg4: byte; Arg5:
    byte): byte;
var
  Temp16: TByteArray1;  { temp16 }
  Temp17: TByteArray1;  { temp17 }
  Num8: word;
  Value10: byte absolute Temp16;
  ArgView8: byte absolute Arg16;

begin
  Value10 := Arg5;
  Arg16 := ' '+Arg16+' ';
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-ArgView8 shr 1-3, ord(ScreenRows) shr 1-5, char(CentreCol+ArgView8 shr 1+3), char(ord(ScreenRows)
  shr 1+5), UserArea26,
    UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView8 shr 1-1-1, ord(ScreenRows) shr 1-4, char(CentreCol+ArgView8 shr 1+1+1), char(ord(
  ScreenRows) shr 1+4),
    UserArea26, UserArea28, 1, 0, UserArea27, Arg16);
  UserArea76 := UserArea28;
  WindowsCopyText(2, 1, Arg15);
  WindowsCopyText(2, 2, Arg14);
  WindowsCopyText(2, 3, Arg9);
  WindowsCopyText(2, 4, Arg11);
  WindowsCopyText(2, 5, Arg13);
  WindowsCopyText(2, 6, Arg8);
  WindowsCopyText(2, 7, Arg3);
  Num8 := PickItem(1, 7, Value10, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num8=27 then begin
    DialogsGetDialogs26 := Arg4;
  end else begin
    DialogsGetDialogs26 := Value10;
  end;
end;


{ Update Arg17, UserArea76 and call WinPickUpdateWinPick17. }
function DialogsGetDialogs27(Arg17: TStr80; Arg18: TStr80; Arg19: TStr80; Arg16: TStr80; Arg15: TStr80; Arg14: TStr80;
  Arg9: TStr80; Arg11: TStr80; Arg13: TStr80; Arg8: TStr80;
    Arg3: TStr80; Arg4: byte; Arg5: byte): byte;
var
  Temp18: TByteArray1;  { temp18 }
  Temp19: TByteArray1;  { temp19 }
  Num9: word;
  Value11: byte absolute Temp18;
  ArgView9: byte absolute Arg17;

begin
  Value11 := Arg5;
  Arg17 := ' '+Arg17+' ';
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-ArgView9 shr 1-3, ord(ScreenRows) shr 1-7, char(CentreCol+ArgView9 shr 1+3), char(ord(ScreenRows)
  shr 1+6), UserArea26,
    UserArea26, 0, 1, UserArea27, '');
  OpenWindow(CentreCol-ArgView9 shr 1-1-1, ord(ScreenRows) shr 1-6, char(CentreCol+ArgView9 shr 1+1+1), char(ord(
  ScreenRows) shr 1+5),
    UserArea26, UserArea28, 1, 0, UserArea27, Arg17);
  UserArea76 := UserArea28;
  WindowsCopyText(2, 1, Arg18);
  WindowsCopyText(2, 2, Arg19);
  WindowsCopyText(2, 3, Arg16);
  WindowsCopyText(2, 4, Arg15);
  WindowsCopyText(2, 5, Arg14);
  WindowsCopyText(2, 6, Arg9);
  WindowsCopyText(2, 7, Arg11);
  WindowsCopyText(2, 8, Arg13);
  WindowsCopyText(2, 9, Arg8);
  WindowsCopyText(2, 10, Arg3);
  Num9 := PickItem(1, 10, Value11, ord(ModeArea38), 1, 0, 0);
  CloseWindow;
  CloseWindow;
  WinPickUpdateWinPick18;
  if Num9=27 then begin
    DialogsGetDialogs27 := Arg4;
  end else begin
    DialogsGetDialogs27 := Value11;
  end;
end;


{ Associate a path with Temp23. }
procedure DialogsAssignFile(Arg4: string; Arg5: char);
var
  Temp20: TByteArray256;  { temp20 }
  Temp21: TByteArray256;  { temp21 }
  Temp22: string;  { argument to readln }
  Temp23: text absolute Temp20;  { file used by DialogsAssignFile }
  Temp24: text absolute Temp21;  { file used by DialogsAssignFile }
  ArgView10: byte absolute Arg4;
  Value12: byte absolute Temp22;
  Temp25: TFields3 absolute Temp22;
  Temp26: TFields4 absolute Temp20;
  Temp27: TFields4 absolute Temp21;

begin
  if length(Arg5)=0 then begin
    exit;
  end;
  assign(Temp23, Arg4);                                               { Associate the file with its DOS name. }
  assign(Temp24, copy(Arg4, 1, ArgView10-1)+'$');
  reset(Temp23);
  rewrite(Temp24);
  while not eof(Temp23) do begin
    readln(Temp23, Temp22);
    if (Value12<>0) and (Temp25.f<>Arg5) then begin
      writeln(Temp24, Temp22);
    end;
  end;
  close(Temp23);                                                      { Release the file handle. }
  close(Temp24);
  erase(Temp26);
  rename(Temp27, Arg4);
  NodeArea8 := ioresult;
end;


{ Call TermEngClearBuffer and TermKeysUpdateTermKeys19. }
procedure ReportDialogsCarrier3(Arg3: byte; Arg4: byte; Arg5: byte);
var
  Value: byte;

begin
  TermEngClearBuffer;
  Value := 0;
  if Arg4<>0 then begin
    Value := 1;
  end else if GetApCom3(longint(EngArea8)) then begin
    if Arg5<>0 then begin
      TermKeysUpdateTermKeys19('Carrier detected, Init string not sent', 1);
    end;
  end else begin
    Value := 1;
  end;
  if Arg3<>0 then begin
    for CallArea4 := 1 to 10 do begin
      if StarArea44View[CallArea4].a<>0 then begin
        TermEngWriteWrite10(StarArea44View3[CallArea4], 0);
        WaitTicks(50);
      end;
    end;
  end else if Value<>0 then begin
    TermEngWriteWrite10(StarArea44View3[CnstArea30View[ord(ExtPArea30)].a], 0);
  end;
end;


{ Associate a path with PbFiArea18. }
function DialogsAssignFile2(Arg5: byte): boolean;

begin
  DialogsAssignFile2 := false;
  if GetStrUtil8([58, 92], ScrArea22) then begin
    assign(PbFiArea18, ExpandEnv(ScrArea22));                         { Associate the file with its DOS name. }
  end else begin
    assign(PbFiArea18, StarArea19+ExpandEnv(ScrArea22));
  end;
  reset(PbFiArea18);
  NodeArea8 := ioresult;
  if NodeArea8=0 then begin
    for CallArea4 := 1 to 25 do begin
      CnstArea31View[CallArea4].a := 0;
    end;
    CallArea4 := 0;
    {$I+}while not eof(PbFiArea18) and (CallArea4<25) do begin{$I-}
      {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
      if PbFiArea2Ch<>#0 then begin
        inc(CallArea4);
        { Allow for the width of the current screen. }
        CnstArea31View2[CallArea4] := copy(PbFiArea2, 1, ord(ScreenCols));
      end;
    end;
    close(PbFiArea18);
    NodeArea8 := ioresult;
    DialogsAssignFile2 := NodeArea8=0;
  end else if Arg5<>0 then begin
    TermKeysUpdateTermKeys19('Could not load history file: '+FormatDialogsError(NodeArea8), 1);
  end;
end;


{ Associate a path with PbFiArea18. }
procedure DialogsSetClose5;

begin
  if pos(':', ScrArea22)<>0 then begin                                { Locate the text in the string. }
    assign(PbFiArea18, ExpandEnv(ScrArea22));
  end else begin
    assign(PbFiArea18, StarArea19+ExpandEnv(ScrArea22));
  end;
  rewrite(PbFiArea18);
  NodeArea8 := ioresult;
  if NodeArea8=0 then begin
    UserArea12 := 0;
    for CallArea4 := 1 to 25 do begin
      if CnstArea31View[CallArea4].a<>0 then begin
        {$I+}writeln(PbFiArea18, CnstArea31View2[CallArea4]); {$I-}
        inc(UserArea12);
      end;
    end;
    close(PbFiArea18);                                                { Release the file handle. }
    if UserArea12=0 then begin
      erase(PbFiArea18View);
    end;
    NodeArea8 := ioresult;
  end;
end;


{ Dispatch on Arg4. }
function DialogsGetTerminal(Arg4: byte; Arg5: byte): TStr60;

begin
  case Arg4 of
    1: begin
      DialogsGetTerminal := 'ANSI-BBS    '+DialArea4+' ANSI for Bulletin Boards';
    end;
    2: begin
      DialogsGetTerminal := 'ANSI        '+DialArea4+' Normal ANSI';
    end;
    3: begin
      DialogsGetTerminal := 'Avatar/ANSI '+DialArea4+' Avatar/0* with ANSI-BBS fallback';
    end;
    4: begin
      DialogsGetTerminal := 'Avatar/ANSI '+DialArea4+' Avatar/1 with ANSI-BBS fallback';
    end;
    5: begin
      DialogsGetTerminal := 'Avatar/ANSI '+DialArea4+' Avatar/1 with ANSI fallback';
    end;
    6: begin
      DialogsGetTerminal := 'Avatar/ANSI '+DialArea4+' Avatar/0* with ANSI fallback';
    end;
    7: begin
      DialogsGetTerminal := 'Avatar      '+DialArea4+' Avatar/0* without ANSI fallback';
    end;
    8: begin
      DialogsGetTerminal := 'Avatar      '+DialArea4+' Avatar/1 without ANSI fallback';
    end;
    9: begin
      DialogsGetTerminal := 'VT-52       '+DialArea4+' Emulate a DEC VT52 terminal';
    end;
    10: begin
      DialogsGetTerminal := 'VT-100      '+DialArea4+' Emulate a DEC VT100,VT102 terminal';
    end;
    11: begin
      DialogsGetTerminal := 'VT-220      '+DialArea4+' Emulate a DEC VT220 terminal';
    end;
    12: begin
      DialogsGetTerminal := 'TTY         '+DialArea4+' Simplest form of emulation';
    end;
    13: begin
      DialogsGetTerminal := 'Debug HEX   '+DialArea4+' Test emulation';
    end;
    14: begin
      DialogsGetTerminal := 'Debug ASCII '+DialArea4+' Test emulation';
    end;
  end;
  if (Arg5<>0) and (KeysArea27 in [10..11]) then begin
    case GetPortObj(PByte(KeysArea2)^) of
      0: begin
        DialogsGetTerminal := 'VT-100';
      end;
      1: begin
        DialogsGetTerminal := 'VT-220';
      end;
    end;
  end;
end;


{ Dispatch on Arg5. }
function GetDialogsProtocol(Arg5: byte): string;

begin
  case Arg5 of
    1: begin
      GetDialogsProtocol := 'Zmodem               The standard protocol today';
    end;
    2: begin
      GetDialogsProtocol := 'ZedZap               Zmodem 8k variant';
    end;
    3: begin
      GetDialogsProtocol := 'Ascii                Text files';
    end;
    4: begin
      GetDialogsProtocol := 'Xmodem               Outdated protocol';
    end;
    5: begin
      GetDialogsProtocol := 'Xmodem 1k            Rarely used anymore';
    end;
    6: begin
      GetDialogsProtocol := 'Xmodem 1k-G          Fast, but not good';
    end;
    7: begin
      GetDialogsProtocol := 'Ymodem Batch         Ok, but Zmodem is better';
    end;
    8: begin
      GetDialogsProtocol := 'Ymodem-G             Only with error correcting';
    end;
    9: begin
      GetDialogsProtocol := 'Kermit               Host/Server/Unix';
    end;
    10: begin
      GetDialogsProtocol := 'CIS Quick B+         CompuServe only';
    end;
  end;
end;


{ Update DialArea2, UserArea6, SetuArea8 and call OpenWindow. }
function ShowDialogsPassword(Arg5: TStr40): string;
var
  Temp28: TStr17;  { temp28 }
  Value13: byte absolute Temp28;
  Temp29: TStr16 absolute Temp28;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-16, 7, char(CentreCol+16), char(11), char(112), char(112), 3, 2, char(112), ' '+Arg5+' ');
  WriteAt(2, 2, 'Password:');
  Value13 := 0;
  DialArea2 := 254;
  UserArea6 := 0;
  SetuArea8 := 1;
  WinPArea17 := 30;
  LastKey := WinPickGetWinPick22(12, 2, char(7), char(112), 16, Temp29, SetuArea);
  UserArea6 := 1;
  DialArea2 := 0;
  SetuArea8 := 0;
  CloseWindow;
  ShowDialogsPassword := Temp28;
end;


{ Call OpenWindow and RunWindows4. }
procedure RunDialogs2;
var
  Num10: TByteArray2;

  { Call WriteColourAt and WriteAt and compute the return value. }
  function ShowDialogsPage(Arg20: byte): word;
  var
    Num11: word;
    Num12: word;
    Num13: word;

  begin
    for Num11 := 0 to 20 do begin
      if Arg20+Num11<=81 then begin
        { Display the text with its screen attribute. }
        WriteColourAt(3, Num11+3, SetuArea17, NumberField(GetCountry10(Arg20+Num11), 3));
        WriteAt(8, Num11+3, PadRight(GetCountry9(Arg20+Num11), 38));
        GetCountry11(Arg20+Num11, Num12, Num13);
        if Num13=0 then begin
          WriteAt(48, Num11+3, 'GMT');
        end else begin
          WriteAt(48, Num11+3, FormatZones(Num13));
        end;
        if Num12=0 then begin
          WriteAt(65, Num11+3, 'GMT');
        end else begin
          WriteAt(65, Num11+3, FormatZones(Num12));
        end;
      end else begin
        WriteColourAt(3, Num11+3, UserArea28, '   ');                 { Display the text with its screen attribute. }
        WriteAt(8, Num11+3, RepeatChar(32, 38));
        WriteAt(48, Num11+3, '     ');
        WriteAt(65, Num11+3, '     ');
        WriteAt(54, Num11+3, '        ');
        WriteAt(71, Num11+3, '        ');
      end;
    end;
    while not GetScreSave do begin
      WriteColourAt(71, 25, SetuArea17, ZonesReadTime(ZoneArea));
      for Num11 := 0 to 20 do begin
        if Arg20+Num11<=81 then begin
          GetCountry11(Arg20+Num11, Num12, Num13);
          WriteAt(54, Num11+3, ZonesReadTime(Num13+word(ZoneArea)));
          WriteAt(71, Num11+3, ZonesReadTime(Num12+word(ZoneArea)));
        end;
      end;
      TaskEnvUpdateTaskEnv5;
    end;
    ShowDialogsPage := ScreSaveGetScreSave;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(25), UserArea26, UserArea28, 0, 0, UserArea27, '');
  RunWindows4;
  WriteColourAt(2, 1, ModeArea37, 'Code  Country                                GMT-lowest       GMT-highest');
  WriteColourAt(1, 2, UserArea26, '⁄ƒƒƒƒ¬'+RepeatChar(ord(UserArea10), 39)+'¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø');
  ProcessWindows(1, 3, 1, 23, 179);
  ProcessWindows(6, 3, 6, 23, 179);
  ProcessWindows(46, 3, 46, 23, 179);
  ProcessWindows(63, 3, 63, 23, 179);
  ProcessWindows(80, 3, 80, 23, 179);
  WriteColourAt(1, 24, UserArea26, '¿ƒƒƒƒ¡'+RepeatChar(196, 39)+'¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ');
  WriteColourAt(1, 25, ModeArea37, 'RETURN=Next page  ESC=Exit');     { Display the text with its screen attribute. }
  WriteColourAt(48, 25, UserArea28, 'Greenwich Mean Time');
  LastKey := ShowDialogsPage(1);
  if LastKey<>27 then begin
    LastKey := ShowDialogsPage(22);
  end;
  if LastKey<>27 then begin
    LastKey := ShowDialogsPage(43);
  end;
  if LastKey<>27 then begin
    LastKey := ShowDialogsPage(64);                                   { Check the keyboard input. }
  end;
  CloseWindow;
  LastKey := 0;
end;


{ Dispatch on Arg5. }
function DialogsGetDialogs20(Arg5: char): char;

begin
  case Arg5 of
    #255: begin
      DialogsGetDialogs20 := ExtPArea30;
    end;
    #0: begin
      DialogsGetDialogs20 := ImpoArea4;
    end;
    #1..#10: begin
      DialogsGetDialogs20 := Arg5;
    end;
  end;
end;


{ Dispatch on FileArea19 and call OpenWindow, WriteAt. }
procedure ShowDialogsDevice(Arg3: byte; var Arg5);

begin
  if ExtPArea26<>0 then begin
    Arg3 := 2;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(Arg3, 6, char(Arg3+23), char(19), UserArea26, UserArea28, 3, 1, UserArea27, ' Device ');
  UserArea76 := UserArea28;
  WriteAt(2, 1, DeviDialGetError(0));
  WriteAt(2, 2, DeviDialGetError(255));
  for Arg3 := 1 to 10 do begin
    WriteAt(2, Arg3+1+1, CnstAreaView[Arg3].a);
  end;
  case byte(Arg5) of
    0: begin
      FileArea19 := chr(1);
    end;
    255: begin
      FileArea19 := chr(2);
    end;
    1..10: begin
      FileArea19 := char(byte(Arg5)+1+1);
    end;
  end;
  SetHelpTopic('COMMUNIC.HLP', '');                                   { Select help for this screen. }
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  if PickItem(1, 12, FileArea19, ord(ModeArea38), 1, 0, 0)=13 then begin
    case FileArea19 of
      #1: begin
        byte(Arg5) := 0;
      end;
      #2: begin
        byte(Arg5) := 255;
      end;
      #3..#12: begin
        byte(Arg5) := ord(FileArea19)-1-1;
      end;
    end;
  end else begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  CloseWindow;
end;


{ Dispatch on Arg5. }
function FormatDialogsError(Arg5: integer): TStr40;

begin
  case Arg5 of
    0: begin
      FormatDialogsError := 'Ok';
    end;
    1: begin
      FormatDialogsError := 'Invalid function number';
    end;
    2: begin
      FormatDialogsError := 'File not found';
    end;
    3: begin
      FormatDialogsError := 'Path not found';
    end;
    4: begin
      FormatDialogsError := 'Too many open files';
    end;
    5: begin
      FormatDialogsError := 'File access denied';
    end;
    6: begin
      FormatDialogsError := 'Invalid file handle';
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
      FormatDialogsError := 'Cannot rename across drives';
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
      FormatDialogsError := 'Floating point overflow';
    end;
    206: begin
      FormatDialogsError := 'Floating point underflow';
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
    210: begin
      FormatDialogsError := 'Object not initialized';
    end;
    211: begin
      FormatDialogsError := 'Call to abstract method';
    end;
    212: begin
      FormatDialogsError := 'Stream registration error';
    end;
    213: begin
      FormatDialogsError := 'Collection index out of range';
    end;
    214: begin
      FormatDialogsError := 'Collection overflow error';
    end;
    215: begin
      FormatDialogsError := 'Arithmetic overflow error';
    end;
    216: begin
      FormatDialogsError := 'General protection fault';
    end;
  else
    FormatDialogsError := 'Unknown error : '+LongStr(Arg5);
  end;
end;


{ Write "Terminate log file". }
procedure DialogsReadBlockFile;
var
  Temp30: TByteArray14;  { temp30 }
  Total: longint;  { argument to seek }
  Num14: TByteArray26;
  Temp31: TByteArray128;  { temp31 }
  Temp32: TByteArray128;  { temp32 }
  Addr: pointer;  { argument to getmem }
  Num15: word;
  Num16: word;
  Num17: word;
  Value14: byte;
  Temp33: TByteArray1;  { temp33 }
  Total2: longint;  { total2 }
  Temp34: TStr79;  { ExpandEnv result }
  Temp35: TFields4 absolute Temp31;  { file used by DialogsReadBlockFile }
  Temp36: TFields4 absolute Temp32;  { file used by DialogsReadBlockFile }

begin
  if maxavail<4096 then begin                                         { Check the largest free heap block. }
    exit;
  end;
  if GetStrUtil8([58, 92], DialArea45) then begin
    Temp34 := ExpandEnv(DialArea45);
  end else begin
    Temp34 := StarArea19+ExpandEnv(DialArea45);
  end;
  FindFirst(Temp34, 32, Num14);
  if (DosStatus=0) and (SetuArea27<Total div 1024) then begin
    getmem(Addr, 2048);                                               { Allocate the work area. }
    TermKeysUpdateTermKeys18('Adjusting size of logfile please wait');
    TermKeysUpdateTransfer(3);
    assign(Temp35, Temp34);
    reset(Temp35, 1);
    if ioresult=0 then begin
      seek(Temp35, Total div 2);
      Value14 := 0;
      Total2 := Total div 2;
      Num15 := 1;
      while (Value14<>10) and ((Total2<Total) and (Num15=1)) do begin
        blockread(Temp35, Value14, 1, Num15);                         { Read the next block. }
        inc(Total2, 1);
      end;
      assign(PbFiArea18, ApmiApmoGetApmiApmo9(FaxTablGetFaxTabl3(Temp34))+'ADJUST.LOG');
      rewrite(PbFiArea18);
      writeln(PbFiArea18, #13#10+CentreText('Terminate log file', 40));
      writeln(PbFiArea18, RepeatChar(ord(UserArea10), 80));
      close(PbFiArea18);
      assign(Temp36, ApmiApmoGetApmiApmo9(FaxTablGetFaxTabl3(Temp34))+'ADJUST.LOG');
      reset(Temp36, 1);
      seek(Temp36, filesize(Temp36));                                 { Position the file before the next transfer. }
      repeat
        blockread(Temp35, PByte(Addr)^, 2048, Num17);
        blockwrite(Temp36, PByte(Addr)^, Num17, Num16);
      until (Num17=0) or (Num17<>Num16);
      close(Temp35);
      close(Temp36);
      erase(Temp35);
      rename(Temp36, Temp34);
      if ioresult=0 then begin
      end;
    end;
    CloseWindow;
    freemem(Addr, 2048);                                              { Return the work area to the heap. }
  end;
end;


{ Associate a path with Temp41. }
function DialogsAllocBufferPassword(var Arg3; Arg4: word; Arg5: byte): boolean;
var
  Temp30: TStr12;  { argument to TermKeysFindTermKeys }
  Temp37: TByteArray256;  { temp37 }
  Addr2: pointer;  { argument to getmem }
  Value15: byte;
  Temp32: TStr24;  { argument to readln }
  Temp38: TByteArray1;  { temp38 }
  Temp39: TStr24;  { UpdateApmiApmo4 result }
  Value16: byte;
  Value17: byte absolute Temp39;
  Temp40: TFields11 absolute Temp39;
  Temp41: text absolute Temp37;  { file used by DialogsAllocBufferPassword }

begin
  Temp30 := 'PASSWORD.BAD';
  DialogsAllocBufferPassword := true;
  if SetuArea70<>0 then begin
    Temp39 := UpdateApmiApmo4(TrimRight(string(Arg3)));
    if Value17<>0 then begin
      Value15 := 0;
      for Value16 := 1 to 12 do begin
        { Locate the text in the string. }
        if (CnstArea32View[Value16].a<>0) and (pos(Temp39, UpdateApmiApmo4(CnstArea32View2[Value16].a))<>0) then begin
          Value15 := 1;
        end;
      end;
      if Value17<=3 then begin
        Value15 := 1;
      end else if length(TrimChars(Temp39, [Temp40.f]))=0 then begin
        Value15 := 1;
      end else if (length(TrimChars(Temp39, [48..57]))=0) and (Value17<6) then begin
        Value15 := 1;
      end;
      if Value15=0 then begin
        getmem(Addr2, 8192);                                          { Allocate the work area. }
        if TermKeysFindTermKeys(Temp30) then begin
          assign(Temp41, SetuArea94+Temp30);
        end else begin
          assign(Temp41, Temp30);
        end;
        {$I+}settextbuf(Temp41, PByte(Addr2)^, 8192); {$I-}
        reset(Temp41);
        if ioresult=0 then begin
          Value15 := 0;
          {$I+}while not eof(Temp41) and (Value15=0) do begin{$I-}
            {$I+}readln(Temp41, Temp32); {$I-}
            if UpdateApmiApmo4(Temp32)=Temp39 then begin
              Value15 := 1;
            end;
          end;
          close(Temp41);                                              { Release the file handle. }
          NodeArea8 := ioresult;
        end;
        freemem(Addr2, 8192);
      end;
      if Value15<>0 then begin
        if Arg5<>0 then begin
          SetHelpTopic('TOGGLESM.HLP', '^hPassword checking^n');
          ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
          if not ConfirmChoice('WARNING BAD PASSWORD ('+string(Arg3)+'), USE ANYWAY (F1 for help)', 0, 0) then begin
            DialogsAllocBufferPassword := false;
            byte(Arg3) := 0;
          end;
        end else begin
          DialogsAllocBufferPassword := false;
        end;
      end;
    end;
  end;
end;


{ Update UserArea76, LastKey and call OpenWindow. }
procedure ShowDialogs4;

begin
  if (SetuArea86<>0) and (DgroArea248<>0) then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-36, 4, char(CentreCol+36), char(15), UserArea26, UserArea28, 3, 2, UserArea27,
  ' String grabber ');
    RunWindows4;
    UserArea76 := UserArea28;
    WriteAt(2, 2, 'This function allows you to insert a string into the string buffer.');
    WriteAt(2, 3, 'You can recall the string in any input string function, by pressing');
    WriteAt(2, 4, 'Cursor up/down. Up to 16 strings can be saved with this function.');
    WriteAt(2, 5, 'Edit/view all historical/grabbed strings by pressing Alt-F9');
    WriteAt(2, 6, 'You can adjust the size of the grabber with Shift+Cursor left/right');
    WriteAt(2, 7, 'and grab several lines with Shift+Cursor up/down...');
    WriteAt(2, 8, 'Press Z for zooming grabber to minimum/maximum');
    WriteAt(2, 9, 'Also use mouse to move around. Buttons: Left = Grab, Right = Adjust');
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
    CloseWindow;
  end;
  RunWinPick3;
end;


{ Write a block to ImpoArea12. }
procedure DialogsWriteBlock;

begin
  assign(ImpoArea12, StarArea19+'TERMINAT.SBK');                      { Associate the file with its DOS name. }
  rewrite(ImpoArea12, 1);
  blockwrite(ImpoArea12, EngArea47, 4);
  CallArea5 := SetuArea20;
  blockwrite(ImpoArea12, CallArea5, 4);
  blockwrite(ImpoArea12, PByte(ScrArea11)^, SetuArea20);
  blockwrite(ImpoArea12, PByte(BaudRates)^, SetuArea20);
  close(ImpoArea12);
  NodeArea8 := ioresult;
end;


{ Read a block from ImpoArea12. }
procedure DialogsReadBlock2;
var
  Num: longint;
  Value18: word absolute Num;

begin
  assign(ImpoArea12, StarArea19+'TERMINAT.SBK');                      { Associate the file with its DOS name. }
  reset(ImpoArea12, 1);
  if ioresult=0 then begin
    blockread(ImpoArea12, EngArea47, 4);
    blockread(ImpoArea12, Num, 4);
    if SetuArea20>=Num then begin
      blockread(ImpoArea12, PByte(ScrArea11)^, Value18);
      blockread(ImpoArea12, PByte(BaudRates)^, Value18);
    end else begin
      blockread(ImpoArea12, PByte(ScrArea11)^, SetuArea20);
      seek(ImpoArea12, Num div 2+8);                                  { Position the file before the next transfer. }
      blockread(ImpoArea12, PByte(BaudRates)^, SetuArea20);
    end;
    close(ImpoArea12);
    NodeArea8 := ioresult;
  end;
end;


{ Dispatch on Num and call WinPickUpdateWinPick20, OpenWindow. }
procedure ShowDialogsConfiguration;
var
  Value: byte;
  Num10: byte;
  Flag: boolean;  { boolean for ShowDialogsConfiguration }
  Num: byte;
  Flag2: boolean;  { boolean for ShowDialogsConfiguration }
  Num18: boolean;

begin
  WinPickUpdateWinPick20;
  Flag2 := EngArea4;
  EngArea4 := true;
  Num18 := DialArea3;
  DialArea3 := true;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-37, 3, char(CentreCol+38), char(14), ProtArea10, ProtArea10, 3, 1, NodeArea11, GetStrUtil14(
    'ÈÅ#'#31'J'#11'ä'#19'„8'#1'Ig¿©ÿ', 11327, -1161946306));
  UserArea76 := NodeArea11;
  WriteAt(17, 2, GetStrUtil14('ÒÇ˝~|P¸§V9Ëg˙RæÔ&gÚa^¬MÏÍµ'#4'¸ÑÒâÕ⁄d%Ò©'#3'q…', 71961, -1161930384));
  WriteAt(3, 4, GetStrUtil14(
    'Çm•w'#1'2 ≥i∞ê¯]4'#18#6'É∫úôm'#25'îìñ'#0'ë'#14'%'#20'§Ë2âÆmNçh|\ —35Ÿ'#17'˚¢'#29'≥Ñí®òOïGú¬∞ﬁ'#127'1˚êì^'#12,
    55099, -1161895619));
  WriteAt(3, 5, GetStrUtil14(
    '“`ª±jeˆ'#27'Gˇ«á°À®'#4'4>√'#127'CMdx]ﬁ¡´<◊›-ÂSgP√ƒã@0_'#29'%≠≤+å,LRÛd–Áæã19'#19'Ô'#9'µÔ∏ü’ë', 52085, -1161889647));
  WriteAt(3, 6, GetStrUtil14(
    'Q'#1'ˆÕ>W3˘,d0œƒgÏ`µÜ‘öG&É§rß'#19':≤&±¢Ûáb'#2';Pi¸'#17'5H2}Dü''ã'#20#10'_ËæªW'#29#4#127'ó'#17' ª¢Ï', 89890,
    -1161913300));
  WriteAt(3, 7, HostArea4+' Change configuration '+HostArea3+'  menu (ALT-O)');
  WriteAt(6, 9, GetStrUtil14(
    #3'HSüÓ·'#23#17#21'3B8Ç+˚'#15'ˇ'#15'˘9¡¨√WjWpÄı„kòœÃY'#27'qàOY'#2'p®Â©jï§&}>;NŸœ8∂'#127'û”', 61697, -1161920165));
  ColourRect(40, 6, 58, 6, ord(UserArea28));
  PutCellAttr(41, 6, ModeArea37);
  PutCellAttr(3, 7, UserArea26);
  PutCellAttr(26, 7, UserArea26);
  if (ExtPArea26=0) and (TaskArea=0) then begin
    Value := byte(GetWinPick6);
    Num10 := byte(GetWinPick5);
    Flag := GetWinPick7;
    SetWinPick(0);
    SetWinPick2(0);
    SetWinPick3(0);
    Num := 0;
    UpdateOpCrt5(1, 2);
    CallArea4 := 100;
    while not GetScreSave and not GetMouseDrv do begin
      RunSoundQ3(CallArea4);
      if CallArea4>15 then begin
        dec(CallArea4);
      end;
      StartClock(6);                                                  { Mark the start of the interval. }
      while not GetScreSave and (ElapsedTicks(6)<15) do begin
        TaskEnvUpdateTaskEnv5;
      end;
      inc(Num);
      if Num>3 then begin
        Num := 1;
      end;
      case Num of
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
    SetWinPick(Num10);
    SetWinPick2(Value);
    SetWinPick3(ord(Flag));
    SoundQUpdateSoundQ20;
  end else begin
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
  end;
  EngArea4 := Flag2;
  DialArea3 := Num18;
  WinPickUpdateWinPick20;
  CloseWindow;
end;


{ Update PbFiArea2, LastKey and call TermKeysUpdateTransfer. }
function DrawDialogsCall(Arg5: TStr40): boolean;
var
  Num14: TByteArray1;
  ArgView: byte absolute Arg5;

begin
  DrawDialogsCall := false;
  TermKeysUpdateTransfer(4);
  RunTermEng3('Incoming call');
  if ArgView<>0 then begin
    RunTermEng3('CallerID: '+Arg5);
  end;
  TermEngClearBuffer;
  WaitTicks(50);
  PbFiArea2 := 'Answering call';
  if ScrArea21<>0 then begin
    TermEngWriteWrite10(ModeArea46, 0);
    if EngArea24=#5 then begin
      DrawDialogsCall := true;
    end;
    TermKeysUpdateTermKeys19(PbFiArea2, 1);
    RunTermEng3(PbFiArea2);
  end else begin
    TermKeysUpdateTermKeys18('Incoming call, press Y to pick up phone     ');
    if ArgView<>0 then begin
      WriteAt(3, 3, '(CallerID: '+copy(Arg5, 1, 30)+')');
    end;
    StartClock(6);                                                    { Mark the start of the interval. }
    while not GetScreSave and (ElapsedSecs(6)<10) do begin
      WriteAt(45, 2, NumberField(10-ElapsedSecs(6), 2));
    end;
    CloseWindow;
    if GetScreSave then begin
      LastKey := GetWinPick10(ScreSaveGetScreSave);
      if LastKey=89 then begin
        RunTermEng3(PbFiArea2);
        if EngArea24=#5 then begin
          DrawDialogsCall := true;
        end else begin
          TermEngWriteWrite10(ModeArea46, 0);
        end;
      end;
    end;
    TermEngClearBuffer;
  end;
end;


{ Update DialArea5, UserArea76, LastKey and call OpenWindow. }
function ShowDialogsMenu: word;
var
  Num: word;
  Num18: word;
  Value18: byte absolute Num;

begin
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, char(80), char(25), ProtArea17, ProtArea16, 0, 0, char(0), '');
  RunWindows4;
  if SetuArea78<>0 then begin
    MouseDrvUpdateMouseDrv16;
    DialArea5 := 1;
    if GetMouseDrv then begin
      while not GetMouseDrv4(1, PbFiArea, SessArea3, MouseKeys) and not GetMouseDrv4(2, PbFiArea, SessArea3, MouseKeys)
  do begin
        TaskEnvUpdateTaskEnv5;
      end;
    end;
  end;
  UserArea76 := ProtArea17;
  WriteAt(16, 1, DialArea4);
  WriteAt(80, 1, DialArea4);
  WriteAt(16, 2, DialArea4);
  WriteAt(80, 2, DialArea4);
  WriteAt(16, 3, '¿'+RepeatChar(ord(UserArea10), 63)+'Ÿ');
  UserArea76 := ProtArea16;
  WriteAt(18, 1, 'VISIBLE FAST (tm) access menu. Press key or left mouse button');
  WriteAt(21, 2, 'Press mouse button in lower right corner for this menu');
  UserArea76 := ProtArea17;
  for Num := 1 to 25 do begin
    WriteAt(2, Value18, 'Alt-'+chr(Num+64));
  end;
  UserArea76 := ProtArea16;
  WriteAt(8, 1, 'SmartNt');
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
  UserArea76 := ProtArea17;
  for Num := 1 to 9 do begin
    WriteAt(16, Num+4, 'Alt-F'+LongStr(Num));
  end;
  WriteAt(16, 14, 'AltF10');
  WriteAt(16, 15, 'AltF12');
  for Num := 1 to 9 do begin
    WriteAt(16, Num+15, 'Alt-'+LongStr(Num));
  end;
  WriteAt(16, 25, 'Alt-0');
  UserArea76 := ProtArea16;
  WriteAt(23, 5, 'Status<');
  WriteAt(23, 6, 'Status>');
  WriteAt(23, 7, 'Pause');
  WriteAt(23, 8, 'IEMSI');
  WriteAt(23, 9, 'Tagger');
  WriteAt(23, 10, 'TagMenu');
  WriteAt(23, 11, 'Point');
  WriteAt(23, 12, 'Host');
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
  UserArea76 := ProtArea17;
  for Num := 1 to 9 do begin
    WriteAt(31, Num+4, 'C-Sh-F'+LongStr(Num));
  end;
  WriteAt(31, 14, 'C-Sh-F0');
  UserArea76 := ProtArea16;
  for Num := 1 to 10 do begin
    WriteAt(39, Num+4, CnstArea33View[Num]);
  end;
  UserArea76 := ProtArea17;
  for Num := 1 to 9 do begin
    WriteAt(44, Num+4, 'C-F'+LongStr(Num));
  end;
  WriteAt(44, 14, 'C-F0');
  UserArea76 := ProtArea16;
  for Num := 1 to 10 do begin
    WriteAt(49, Num+4, copy(CnstArea34View[Num], 1, 31));
  end;
  UserArea76 := ProtArea17;
  for Num := 1 to 9 do begin
    WriteAt(31, Num+15, 'F'+LongStr(Num));
  end;
  WriteAt(31, 25, 'F0');
  for Num := 1 to 9 do begin
    WriteAt(55, Num+15, 'S-F'+LongStr(Num));
  end;
  WriteAt(55, 25, 'S-F0');
  UserArea76 := ProtArea16;
  for Num := 17 to 26 do begin
    WriteAt(34, Num-1, CnstArea35View[Num]);
  end;
  for Num := 39 to 48 do begin
    WriteAt(60, Num-23, CnstArea35View[Num]);
  end;
  if SetuArea10<>187 then begin
    ScanMenuFmt(500);
    WinPickUpdateWinPick20;
    ShowDialogsConfiguration;
  end else begin
    if GetMouseDrv then begin
      Num18 := GetMouseDrv2;
    end;
    Num18 := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    repeat
      while not GetScreSave and not GetMouseDrv do begin
        TaskEnvUpdateTaskEnv5;
      end;
      if GetMouseDrv then begin
        LastKey := GetMouseDrv2;
        if LastKey=60928 then begin
          LastKey := 27;
        end else begin
          Num := ord(GetMouseDrv5);
          UserArea12 := GetMouseDrv6;
          if (Num<>80) or (UserArea12<>25) then begin
            if (Num<=14) and (UserArea12<=25) then begin
              Num18 := LetterScansView[UserArea12]+256;
            end else if (Num>=15) and ((Num<=29) and ((UserArea12>=5) and (UserArea12<=14))) then begin
              Num18 := UserArea12+360-5;
            end else if (Num>=15) and ((Num<=29) and (UserArea12=15)) then begin
              Num18 := 396;
            end else if (Num>=15) and ((Num<=29) and ((UserArea12>=16) and (UserArea12<=25))) then begin
              Num18 := UserArea12+376-16;
            end else if (Num>=44) and ((Num<=80) and ((UserArea12>=5) and (UserArea12<=14))) then begin
              Num18 := UserArea12+350-5;
            end else if (Num>=31) and ((Num<=54) and ((UserArea12>=16) and (UserArea12<=25))) then begin
              Num18 := UserArea12+315-16;
            end else if (Num>=55) and ((Num<=80) and ((UserArea12>=16) and (UserArea12<=25))) then begin
              Num18 := UserArea12+340-16;
            end else if (Num>=31) and ((Num<=43) and ((UserArea12>=5) and (UserArea12<=14))) then begin
              SessArea2 := 1;
              Num18 := UserArea12+350-5;
            end;
          end;
        end;
      end;
    until (Num18<>0) or (GetScreSave or (LastKey=27));                { Check the keyboard input. }
  end;
  CloseWindow;
  DialArea5 := 1;
  ShowDialogsMenu := Num18;
end;


{ Set the result to true or false. }
function GetDialogs2(Arg5: byte): boolean;

begin
  if Arg5<=10 then begin
    GetDialogs2 := true;
    if Arg5 in [4..6] then begin
      GetDialogs2 := false;
    end;
  end else begin
    GetDialogs2 := false;
    if CnstArea36View[Arg5].a<>0 then begin
      GetDialogs2 := true;
    end;
  end;
end;


{ Write "exists". }
function RunDialogs(Arg6: TStr79; Arg7: TStr79; Arg4: pointer; Arg5: byte): boolean;
var
  Temp42: TByteArray128;  { temp42 }
  Temp43: TByteArray128;  { temp43 }
  Num19: word;
  Num20: word;
  Num21: word;
  Addr3: pointer;  { addr3 }
  Total3: longint;  { total3 }
  Total4: longint;  { total4 }
  Value19: byte;
  Temp44: TByteArray1;  { temp44 }
  Total5: longint;  { total5 }
  Temp45: TByteArray286;  { temp45 }
  Temp46: TFields4 absolute Temp42;
  Temp47: TFields4 absolute Temp43;
  ArgView11: TFields11 absolute Arg7;
  ArgView12: TFields13 absolute Arg7;
  ArgView13: longint absolute Arg4;
  Num22: word absolute Total3;

  { Write "exists". }
  procedure DialogsReadBlockFile2(Arg20: string);
  var
    ArgView14: byte absolute Arg20;

  begin
    close(Temp46);                                                    { Release the file handle. }
    reset(Temp47, 128);
    SetFTime(Temp43, Total5);
    close(Temp47);
    SetFAttr(Temp42, Num19);
    if LastKey=27 then begin
      erase(Temp47);
    end else begin
      SetFAttr(Temp43, Num19);
    end;
    NodeArea8 := ioresult;                                            { Check the file operation. }
    if ArgView14<>0 then begin
      TermKeysUpdateTermKeys19(Arg20, 1);
    end;
  end;


begin
  Value19 := 0;
  if (Arg7='PRN') or (copy(Arg7, 1, 3)='LPT') and (StrUtilGetStrUtil51(copy(Arg7, 4, 1)) in [49..51]) then begin
    Value19 := 1;
  end;
  RunDialogs := false;
  if (Value19=0) and ((ArgView11.f<>92) and (ArgView12.f<>58)) then begin
    Arg7 := ShellDirectory+Arg7;
  end;
  Arg6 := FExpand(Arg6);
  if Value19=0 then begin
    Arg7 := FExpand(Arg7);
  end;
  if Arg5<>0 then begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(12), ProtArea10, ProtArea10, 3, 0, NodeArea11, ' Copying ');
  end;
  Total3 := 0;
  if maxavail>57344 then begin
    Total3 := 57344;
  end else if maxavail>8192 then begin
    Total3 := maxavail div 16384*8192;
  end;
  if Total3<=0 then begin
    TermKeysUpdateTermKeys19('Not enough memory for copybuffer', 1);
    if Arg5<>0 then begin
      CloseWindow;
    end;
    LastKey := 27;                                                    { Check the keyboard input. }
  end else begin
    UserArea76 := ProtArea10;
    WriteAt(2, 2, 'From     '+PadRight(StrUtilGetStrUtil50(Arg6, 60), 60));
    WriteAt(2, 3, '¿ƒÕ'#16'     '+RepeatChar(32, 55));
    WriteAt(2, 4, 'To       '+PadRight(StrUtilGetStrUtil50(Arg7, 60), 60));
    WriteAt(2, 5, '¿ƒÕ'#16'     '+RepeatChar(32, 55));
    WriteAt(2, 7, 'Buffer   '+LongStr(Total3)+'   ');
    WriteAt(2, 8, 'Copy               ');
    WriteAt(25, 8, RepeatChar(176, 50));
    WriteAt(2, 9, 'Kb/Sec        ');
    WriteAt(17, 10, '(Press W to toggle wait after file on networks)');
    PutCellChar(9, 0, ModeArea2);
    ProcessWindows(9, 1, 9, 10, 179);
    PutCellChar(9, 11, ModeArea3);
    FindFirst(Arg6, 63, PbSeArea408);                                 { Start the directory search. }
    if DosStatus<>0 then begin
      TermKeysUpdateTermKeys19(FormatDialogsError(DosStatus), 1);
    end else begin
      Total5 := HostArea104;
      ArgView13 := NodeArea16;
      UnpackTime(HostArea104, EmsiArea4);
      WriteAt(11, 3, PadRight(LongStr(NodeArea16)+' bytes', 16)+'  '+ZeroPad(EmsiArea6, 2)+DialArea38+
  MonthAbbrevView[EmsiArea5]+
    DialArea38+LongStr(EmsiArea4)+'  '+GetMenuFmt2(EmsiArea7, EmsiArea8, EmsiArea9));
      ColourRect(11, 2, 75, 6, ord(NodeArea11));
      assign(Temp46, Arg6);                                           { Associate the file with its DOS name. }
      GetFAttr(Temp42, Num19);
      SetFAttr(Temp42, 32);
      reset(Temp46, 1);
      if ioresult<>0 then begin
        SetFAttr(Temp42, Num19);
        TermKeysUpdateTermKeys19('Could not open file', 1);
      end else begin
        if (FileArea18=0) and (Value19=0) then begin
          FindFirst(Arg7, 63, PbSeArea408);
          if DosStatus=0 then begin                                   { Check the DOS return code. }
            UnpackTime(HostArea104, EmsiArea4);
            WriteColourAt(11, 5, char(ord(NodeArea11) or 128), PadRight(LongStr(NodeArea16)+' bytes', 16)+'  '+ZeroPad(
  EmsiArea6,
    2)+DialArea38+MonthAbbrevView[EmsiArea5]+DialArea38+LongStr(EmsiArea4)+'  '+GetMenuFmt2(EmsiArea7, EmsiArea8,
  EmsiArea9));
            HostArea27 := 79;
            ModeArea22 := 65;
            ModeArea23 := 83;
            FileArea19 := ShowDialogs2(Arg7+' exists', 'Overwrite', 'Overwrite all', 'Skip', 0, 1);
            if FileArea19=#0 then begin
              close(Temp46);
              NodeArea8 := ioresult;                                  { Check the file operation. }
              LastKey := 27;
              exit;
            end else if FileArea19=#2 then begin
              FileArea18 := 1;
            end else if FileArea19=#3 then begin
              close(Temp46);
              NodeArea8 := ioresult;
              LastKey := 0;
              exit;
            end;
          end;
        end;
        assign(Temp47, Arg7);                                         { Associate the file with its DOS name. }
        if Value19=0 then begin
          erase(Temp47);
          if ioresult=0 then begin
          end;
        end;
        rewrite(Temp47, 1);
        if ioresult<>0 then begin
          SetFAttr(Temp42, Num19);
          TermKeysUpdateTermKeys19('Could not write to file', 1);
          close(Temp46);                                              { Release the file handle. }
          NodeArea8 := ioresult;
        end else begin
          getmem(Addr3, Num22);
          CallArea5 := 0;
          CallArea7 := 0;
          StartClock(8);
          LastKey := 0;
          if ArgView13>0 then begin
            repeat
              blockread(Temp46, PByte(Addr3)^, 57344, Num20);         { Read the next block. }
              if ioresult<>0 then begin
                DialogsReadBlockFile2('Error reading from file');
                freemem(Addr3, Num22);
                exit;
              end;
              blockwrite(Temp47, PByte(Addr3)^, Num20, Num21);
              if ioresult<>0 then begin
                DialogsReadBlockFile2('Error writing to file');
                freemem(Addr3, Num22);
                exit;
              end;
              inc(CallArea5, Num21);
              { Display the text with its screen attribute. }
              WriteColourAt(11, 8, NodeArea11, LongStr(CallArea5));
              if ElapsedSecs(8)>0 then begin
                WriteAt(11, 9, LongStr(CallArea5 div 1024 div ElapsedSecs(8))+'   ');
              end;
              if pointer(ArgView13)=nil then begin
                ArgView13 := 1;
              end;
              CallArea6 := CallArea5*100 div ArgView13*50 div 100;
              if CallArea6<0 then begin
                CallArea6 := 0;
              end;
              if CallArea6>50 then begin
                CallArea6 := 50;
              end;
              if CallArea7<>CallArea6 then begin
                { Display the text with its screen attribute. }
                WriteColourAt(25, 8, ProtArea10, RepeatChar(219, CallArea6Value));
              end;
              CallArea7 := CallArea6;
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
              end;
              if GetWinPick10(LastKey)=87 then begin
                DialArea7 := not DialArea7;
              end;
            until (Num20=0) or ((Num21<>Num20) or (LastKey=27));
            if Num21<>Num20 then begin
              TermKeysUpdateTermKeys19('Out of diskspace', 1);
              LastKey := 27;                                          { Check the keyboard input. }
            end;
          end;
          DialogsReadBlockFile2('');
          freemem(Addr3, Num22);
          if LastKey<>27 then begin
            RunDialogs := true;
            if DialArea7 then begin
              TermKeysUpdateTermKeys18('Relaxing   ');
              Total4 := ArgView13 div 100000;
              if Total4<1 then begin
                Total4 := 1;
              end else if Total4>12 then begin
                Total4 := 12;
              end;
              StartClock(8);                                          { Mark the start of the interval. }
              while (ElapsedSecs(8)<Total4) and not GetScreSave do begin
                WriteAt(12, 2, NumberField(Total4-ElapsedSecs(8), 2));
              end;
              if GetScreSave then begin
                LastKey := ScreSaveGetScreSave;
              end;
              CloseWindow;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Call DaysToDate and compute the return value. }
function DialogsGetDialogs23(Arg5: word): TStr20;
var
  Num10: word;
  Num: word;
  Num18: word;

begin
  DaysToDate(Arg5, Num18);
  if Num18<=10 then begin
    inc(Num18, 2000);
  end else begin
    inc(Num18, 1900);
  end;
  DialogsGetDialogs23 := ZeroPad(Num10, 2)+DialArea38+MonthAbbrevView[Num]+DialArea38+LongStr(Num18);
end;


{ Call DaysToDate and WinPickUpdateWinPick17. }
procedure DialogsUpdateDigits(var Arg3; Arg5: TStr40);
var
  Num14: word;
  Num23: word;
  Num24: word;
  Value20: byte;
  Temp48: TByteArray1;  { temp48 }
  Num25: word;
  Temp49: TByteArray2;  { temp49 }
  Value21: byte absolute Num25;
  Value22: byte absolute Num23;
  Temp50: TByteArray6 absolute Num24;

begin
  DaysToDate(word(Arg3), Num24);
  if Num24<1000 then begin
    inc(Num24, 1900);
  end;
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-26, 9, char(CentreCol+26), char(13), UserArea26, UserArea26, 3, 1, UserArea27, Arg5);
  UserArea76 := UserArea26;
  ProcessWindows(8, 1, 8, 3, 179);
  WriteAt(8, 0, ModeArea2);
  WriteAt(8, 4, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Year');
  WriteAt(17, 1, '1911...2010 (4 digits)');
  WriteAt(2, 2, 'Month');
  WriteAt(2, 3, 'Day');
  repeat
    repeat
      repeat
        DrawWinPick4(10, 1, ord(SetuArea17), SetuArea18, 4, 2099, Num24);
      until (Num24>=1911) and (Num24<=2010);
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-10, 2, char(CentreCol+10), char(15), UserArea26, UserArea26, 1, 1, UserArea27, ' Month ');
      for Num25 := 1 to 12 do begin
        WriteColourAt(2, Value21, UserArea28, MonthNamesView[Num25]);
      end;
      Value20 := Value22;
      Num25 := PickItem(1, 12, Value20, ord(ModeArea38), 1, 0, 0);
      Num23 := Value20;
      CloseWindow;
      WriteAt(10, 2, PadRight(MonthNamesView[Num23], 15));
      repeat
        DrawWinPick4(10, 3, ord(SetuArea17), SetuArea18, 2, 31, Num14);
      until (Num14>0) and (Num14<32);
      if not ValidDate(Temp50) then begin
        TermKeysUpdateTermKeys19('This is not a valid date', 1);
      end;
    until ValidDate(Temp50);
  until ConfirmChoice('Is this date correct '+ZeroPad(Num14, 2)+DialArea38+MonthAbbrevView[Num23]+DialArea38+NumberField(
  Num24, 4), 0, 1);
  CloseWindow;
  WinPickUpdateWinPick18;
  word(Arg3) := DateToDays(Temp50);
end;


{ Update UserArea76, PbFiArea2, CallArea4 and call OpenWindow. }
procedure DialogsUpdateDialogs19;

  { Call TermEngWriteWrite10 and RunTermEng4. }
  procedure DialogsWriteWrite3(Arg20: string);
  var
    Value23: byte;
    ArgView14: byte absolute Arg20;
    ArgView15: TCharArray256 absolute Arg20;

  begin
    for Value23 := 1 to ArgView14 do begin
      if DialArea23 then begin
        TermEngWriteWrite10(ArgView15[Value23], 0);
      end;
      {$I+}write(StdOutput, ArgView15[Value23]); {$I-}
      RunTermEng4;
    end;
  end;


  { Update InfoArea4, Arg21, UserArea76 and call TaskEnvUpdateTaskEnv5. }
  procedure DialogsWriteWrite2(var Arg21: openstring; Arg20: byte);

  begin
    byte(Arg21[0]) := 0;
    repeat
      InfoArea4 := chr(32);
      if DialArea23 then begin
        while not GetScreSave and (CompArea5(EngArea8)=0) do begin
          TaskEnvUpdateTaskEnv5;
        end;
        if CompArea5(EngArea8)<>0 then begin
          CompArea4(EngArea8, InfoArea4);
        end;
        if GetScreSave then begin
          InfoArea4 := char(lo(ScreSaveGetScreSave));
        end;
      end else begin
        InfoArea4 := char(lo(ScreSaveGetScreSave));
      end;
      RunTermEng4;
      if (byte(Arg21[0])>0) and (InfoArea4=#8) then begin
        delete(Arg21, byte(Arg21[0]), 1);                             { Remove characters from the string. }
        if DialArea23 then begin
          TermEngWriteWrite10(#8' '#8, 0);
        end;
        {$I+}write(StdOutput, #8' '#8); {$I-}
      end else if (byte(Arg21[0])<Arg20) and (InfoArea4>#31) then begin
        if DialArea23 then begin
          TermEngWriteWrite10(InfoArea4, 0);
        end;
        {$I+}write(StdOutput, InfoArea4); {$I-}
        Arg21 := Arg21+InfoArea4;
      end;
    until InfoArea4 in [#13, #27];
    if DialArea23 then begin
      TermEngWriteWrite10(#13#10, 0);
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, char(7), char(7), 0, 0, char(7), '');
  UserArea76 := chr(7);
  UpdateOpCrt10;
  RunWindows5;
  DialogsWriteWrite3('              '#13#10);
  DialogsWriteWrite3('              '#13#10);
  repeat
    DialogsWriteWrite3(GetStrUtil13(#28'q4B≥QZo∞W', pointer(43021)));
    DialogsWriteWrite2(PbFiArea2, 20);
    {$I+}writeln(StdOutput, chr(10)); {$I-}
    if InfoArea4=#27 then begin
      CloseWindow;
      exit;
    end;
    PbFiArea2 := UpdateApmiApmo4(PbFiArea2);
    { Locate the text in the string. }
    if (pos(GetStrUtil13('a'#3'™a§˘l5¨ó', ptr(0, 5386)), PbFiArea2)<>0) or (PbFiArea2=GetStrUtil13('j•'#5'<', pointer(
  49817))) then
    begin
      DialogsWriteWrite3(GetStrUtil14('”•˚Ωˇm<”lKÙ”î9'#18'Ü'#16'r', 39069, -1161952599));
    end else if pos(GetStrUtil13('XOﬂŸ‹WVâ'#18'W', pointer(50116)), PbFiArea2)<>0 then begin
      DialogsWriteWrite3(GetStrUtil13('BÁÈTÃ‹Ä≥åÑg'#24'äe¢', pointer(42328)));
      DialogsWriteWrite3(GetStrUtil13('›V´ç«—ºTòÆt'#24, ptr(0, 30622)));
      DialogsWriteWrite3(GetStrUtil13(',_Ø¸∫nØIw∑Œ', ptr(0, 8430)));
      DialogsWriteWrite3(GetStrUtil13('√Ë√ÜÏŸ|X', pointer(33716)));
      DialogsWriteWrite3(GetStrUtil13('¸$Ñ≤k‘ÿf', pointer(78274)));
      DialogsWriteWrite3(GetStrUtil13('Û'#3#17'å'#28'8˙P¸*', pointer(84856)));
      DialogsWriteWrite3(GetStrUtil14('B£ò’ì'#26'ë', 64303, -1161944627));
      DialogsWriteWrite3(GetStrUtil13('2ënkrqp', ptr(0, 10864)));
      DialogsWriteWrite3(GetStrUtil13('nêƒÊ∑∑ØÁﬁÿæOUq¶'#27, pointer(92566)));
      DialogsWriteWrite3(GetStrUtil13('îµ'#23#6#8'‚õÕñƒ“g&Í⁄ÍóSÑ‡TX', ptr(0, 32522)));
      DialogsWriteWrite3(GetStrUtil13('“¯wk…c'#30'Q~myF∑/r'#24, pointer(41774)));
      DialogsWriteWrite3(GetStrUtil13('Â*∞Æ≠˚™ùU7√]:pi'#16'‹weΩ'#6'W'#5, pointer(58400)));
      DialogsWriteWrite3(GetStrUtil13('Í'#3']6%1^¸/ÍV6¸ÿ #Ôç◊ÕÆgî≠'#9'{¶r¯', pointer(84527)));
      DialogsWriteWrite3(GetStrUtil13('´''ΩÔ@π'#19'ﬂ|˚&≠âπ..∞”T(Á–À˜'#19'=µøµBM◊w'#6#26'mÚvŒ⁄—zF∞', pointer(62920)));
      WaitTicks(200);
      DialogsWriteWrite3(GetStrUtil13('F'#8'¨ò:ﬁók›$Z∫’'#19'qp∏Är?T≤Á—Èﬁ', pointer(47348)));
    end else if pos(GetStrUtil13('„ø OÕ', pointer(95707)), PbFiArea2)<>0 then begin
      DialogsWriteWrite3(GetStrUtil13(
    '#GG9'#6'∏Í;XhÍ]¨˘£\^Úø{˜8ÓI'#20'(ÇTƒ˙Q…Db‹Ñç≠π†dz'#31#27'è¨ùÍ4≤⁄Œ1π'#2'æêw¨'#28'Ωµ‰'#29'Ó.ë'#30'}', pointer(
    64574)));
      DialogsWriteWrite3(GetStrUtil13('è£”$Ô⁄>'#26'Fmá'#24'{N¡Êecl^ôeM'#21'b'#2'ÿ=', ptr(0, 27982)));
    end else if (pos(GetStrUtil13(#14'/yæ', pointer(49611)), PbFiArea2)<>0) or ((pos(GetStrUtil13('.'#8'#', pointer(
  98226)),
    PbFiArea2)<>0) or ((pos(GetStrUtil13('U'#0'I', pointer(47138)), PbFiArea2)<>0) or (pos(GetStrUtil13('úÃ©Ã', ptr(0,
  806)),
    PbFiArea2)<>0))) then begin
      DialogsWriteWrite3(GetStrUtil13('“t∑ì2Œ˚µ√'#31'†€‰8¥IòX#›tÔ§M'#22'~x∞¿'#15'Ãz¢Q'#18'.@»)tjƒùÍf', pointer(39037)));
      for CallArea4 := 1 to 25 do begin
        DialogsWriteWrite3('.');
        WaitTicks(10);
      end;
      for UserArea12 := 1 to 3 do begin
        for CallArea4 := 800 to 1500 do begin
          RunSoundQ3(CallArea4);
          ApTimerUpdateApTimer2(2);
          RunSoundQ3(1500-CallArea4);
          ApTimerUpdateApTimer2(2);
        end;
      end;
      SoundQUpdateSoundQ20;
      WaitTicks(250);
      DialogsWriteWrite3(#13#10+GetStrUtil13('_≈ ﬂÓ0‘D'#18'W'#24'Ø'#29'`£[√jU9‘≈è#»', pointer(56440))+#13#10);
      UpdateOpCrt13;
      WaitTicks(100);
      CloseWindow;
      exit;
    end else if PbFiArea2<>GetStrUtil13('ÌÂ\1ú´', ptr(0, 15682)) then begin
      DialogsWriteWrite3('IDENTIFICATION NOT RECOGNIZED BY SYSTEM'#13#10);
      DialogsWriteWrite3(GetStrUtil13('_≈ ﬂÓ0‘D'#18'W'#24'Ø'#29'`£[√jU9‘≈è#»', pointer(56440))+#13#10);
      WaitTicks(100);
      CloseWindow;
      exit;
    end;
  until PbFiArea2=GetStrUtil13('ÌÂ\1ú´', ptr(0, 15682));
  DialogsWriteWrite3(GetStrUtil13('∂∏„ùë}o'#1'„…O^Ÿ¸Î+'#20'ä’è'#17'—“áñZä·Ûe•', ptr(0, 19382)));
  DialogsWriteWrite3(GetStrUtil13('˝∫…,u¬I÷'#3'Ω∑†ŸõdË«0Å'#28'wdá¥<]'#3'yOû', pointer(76319)));
  DialogsWriteWrite2(PbFiArea2, 79);
  {$I+}writeln(StdOutput, chr(10)); {$I-}
  if InfoArea4=#27 then begin
    CloseWindow;
  end else begin
    DialogsWriteWrite3(GetStrUtil13('ó@q>≥˛≈x’'#30'¶Ø÷˘†¬6'#26'dóF4.˚Ë^€ÛŒ“F'#30'˜§ˆC¿*P¶ZléìÈ‹ ''^Ú1'#15'PÆ™+•Ä¸ÉÏu'#17,
  pointer(
    58255)));
    DialogsWriteWrite3(GetStrUtil13('Ï…‘tm≥‰1Ç=hIz'#22'hU\õ¿Q†Ã‰'#31'ç'#9'∂â^JŒ.óYG`cã›úqb', pointer(82660)));
    DialogsWriteWrite2(PbFiArea2, 79);
    {$I+}writeln(StdOutput, chr(10)); {$I-}
    if InfoArea4=#27 then begin
      CloseWindow;
    end else begin
      DialogsWriteWrite3(GetStrUtil13('7∂'#20'Ö'#8'πÎ√πlËΩÊ', pointer(48443)));
      WaitTicks(100);
      DialogsWriteWrite3(GetStrUtil13('œj¡”2b'#10'Ø∂√M[uVªA/„≈3-Ûjx', pointer(40993)));
      DialogsWriteWrite2(PbFiArea2, 79);
      {$I+}writeln(StdOutput, chr(10)); {$I-}
      if InfoArea4=#27 then begin
        CloseWindow;
      end else begin
        DialogsWriteWrite3(GetStrUtil13('ÂëOPˆ¯Äµ¶õ˜‹,'#31'µ'#28#0'G™hˆ¯L§±'#30'$·†@/3'#28#9'‡3ﬂ–˛ı€Zy', pointer(
  36847)));
        DialogsWriteWrite2(PbFiArea2, 79);
        {$I+}writeln(StdOutput, chr(10)); {$I-}
        DialogsWriteWrite3(GetStrUtil13('À.‚©¿Å', ptr(0, 24878)));
        WaitTicks(100);
        CloseWindow;
      end;
    end;
  end;
end;


{ Update DialArea, StarArea2 and call SetSoundQ2. }
procedure UpdateBuffer;

begin
  if GetSoundQ<>0 then begin
    SetSoundQ2;
    TermKeysUpdateTermKeys19('Music buffer has been flushed', 1);
  end else begin
    DialArea := not DialArea;
    if DialArea then begin
      StarArea2 := StarArea2 or 2;
    end else begin
      StarArea2 := StarArea2 and 253;
    end;
    TermKeysUpdateTermKeys19('ANSI music '+UpdateApmiApmo4(OnOff(DialArea)), 1);
  end;
end;


{ Update LogiArea3, SessArea12 and call TermKeysUpdateTermKeys19. }
procedure DialogsUpdateDialogs20;

begin
  if LogiArea3=0 then begin
    TermKeysUpdateTermKeys19('Autologon is not in use right now', 1);
  end else begin
    LogiArea3 := 0;
    SessArea12 := false;
    TermKeysUpdateTermKeys19('Autologon has been disabled', 1);
  end;
end;

end.
