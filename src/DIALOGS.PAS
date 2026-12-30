{ General services: file copy, emulation tables, password generator, messages. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Dialogs;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function GetDialogs: TStr30;
procedure SetDialogsPassword(var Arg);
function ReportDialogsEditor(Arg: string): boolean;
function ReportDialogsList(Arg: string): boolean;
procedure SetDialogs;
procedure SetDialogs2;
procedure DialogsCallDos;
procedure DialogsCallDos2;
procedure SetDialogs3;
procedure ReportDialogsCarrier;
procedure ReportDialogsCarrier2(Arg: byte);
function ConfirmChoice(Arg2: TStr80; Arg3: byte; Arg: byte): byte;
function ShowDialogs(Arg4: TStr80; Arg5: TStr80; Arg2: TStr80; Arg3: byte; Arg: byte): byte;
function ShowDialogs2(Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg2: TStr80; Arg3: byte; Arg: byte): byte;
procedure DialogsAssignFile(Arg3: string; Arg: byte);
procedure ReportDialogsCarrier3(Arg3: byte; Arg: byte);
function DialogsAssignFile2(Arg: byte): boolean;
procedure DialogsAssignFile3;
function GetDialogsTerminal(Arg: byte): string;
function GetDialogsProtocol(Arg: byte): string;
function ShowDialogsPassword(Arg: TStr40): string;
procedure ShowDialogs3(Arg: byte);
function PadDialogsDevice(Arg: byte): string;
procedure ShowDialogsDevice(Arg2: byte; var Arg);
function FormatDialogsError(Arg: integer): TStr40;
procedure DialogsReadBlockFile;
function DialogsAllocBufferPassword(var Arg3; Arg: integer): boolean;
procedure ShowDialogs4;
procedure DialogsWriteBlock;
procedure DialogsReadBlock;
procedure ShowDialogsConfiguration;
procedure DrawDialogsCall(Arg: TStr40);
function ShowDialogsMenu: integer;
function GetDialogs2(Arg: byte): boolean;
function RunDialogs(Arg7: TStr79; Arg8: TStr79; Arg3: longint; Arg: byte): boolean;
implementation
uses TermUI, TermMain, TermHelp, TermUtil, ApCom, FileUtil, StrCase, WinPick, KeyInput, TaskEnv, Windows, MouseDrv,
  MenuFmt, StrUtil, Country, OpCrt;
type
  TBlock133=record case byte of 0: (f: byte); 1: (x: array[1..133] of byte) end;
  TBlock190=record case byte of 0: (f: byte); 1: (x: array[1..190] of byte) end;
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock263=record case byte of 0: (f: byte); 1: (x: array[1..263] of byte) end;
  TBlock41=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock51=record case byte of 0: (f: byte); 1: (x: array[1..51] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock66=record case byte of 0: (f: byte); 1: (x: array[1..66] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Temp: TStr80);
    1: (Val: byte);
    2: (Temp2: TStr79);
    3: (Filler: array[1..1] of byte; Val2: byte);
    4: (Filler2: array[1..2] of byte; Val3: byte);
    5: (Filler3: array[1..227] of byte; Idx: integer) end;
  TVariantFieldRec=record case word of 0: (Temp3: string);
    1: (Val4: byte);
    2: (Buf2: array[1..256] of byte);
    3: (Filler4: array[1..1] of byte; Val5: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp4: TByteArray43);
    1: (Buf3: array[1..44] of byte);
    2: (Filler5: array[1..26] of byte; Total: longint) end;
  TVariantFieldRec3=record case word of 0: (Temp5: TStr24);
    1: (Temp6: TStr25);
    2: (Val6: byte);
    3: (Buf4: array[1..26] of byte);
    4: (Filler6: array[1..1] of byte; Val7: byte) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  DialBuf3Buffer: array[0..491] of TBlock133 absolute DialBuf3;
  DialBuf3Buffer2: array[0..491] of TStr132 absolute DialBuf3;
  UserBuf24Buffer: array[0..343] of TBlock190 absolute UserBuf24;
  LetterScansBuffer: array[0..65519] of byte absolute LetterScans;
  DialBuf4Buffer: array[0..3119] of TBlock21 absolute DialBuf4;
  DialFlag29Buffer: array[0..248] of TBlock263 absolute DialFlag29;
  DialFlag16Buffer: array[0..32759] of integer absolute DialFlag16;
  InfoBuf4Buffer: array[0..1597] of TBlock41 absolute InfoBuf4;
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  ConfNum6Buffer: array[0..1283] of TBlock51 absolute ConfNum6;
  StarFlag15Buffer: array[0..1169] of TBlock56 absolute StarFlag15;
  DialFlag20Buffer: array[0..1169] of TBlock56 absolute DialFlag20;
  SetuBuf12Buffer: array[0..991] of TBlock66 absolute SetuBuf12;
  DialFlagValue: byte absolute DialFlag;
  DialFlag2Value: byte absolute DialFlag2;
  DialFlag3Value: byte absolute DialFlag3;
  DialFlag4Value: byte absolute DialFlag4;
  DialFlag5Value: byte absolute DialFlag5;
  HelpFlagValue: byte absolute HelpFlag;
  DialFlag6Value: byte absolute DialFlag6;
  DialNumValue: byte absolute DialNum;
  DialNum2Value: byte absolute DialNum2;
  DialFlag7Value: byte absolute DialFlag7;
  MouseKeysValue: byte absolute MouseKeys;
  UINum9Value: byte absolute UINum9;
  DialFlag8Value: byte absolute DialFlag8;
  DialFlag9Value: byte absolute DialFlag9;
  DialFlag10Value: byte absolute DialFlag10;
  UtilBuf6Value: byte absolute UtilBuf6;
  DialFlag11Value: byte absolute DialFlag11;
  ConfFlag20Value: byte absolute ConfFlag20;
  ConfFlag21Value: byte absolute ConfFlag21;
  DialFlag12Value: byte absolute DialFlag12;
  DialFlag13Value: byte absolute DialFlag13;
  DialFlag14Value: byte absolute DialFlag14;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  MainFlag7Value: byte absolute MainFlag7;
  DialFlag15Value: byte absolute DialFlag15;
  DialFlag16Value: byte absolute DialFlag16;
  DialFlag17Value: byte absolute DialFlag17;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  MainFlag8Value: byte absolute MainFlag8;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag39Value: byte absolute ConfFlag39;
  DialFlag19Value: byte absolute DialFlag19;
  InfoFlag14Value: byte absolute InfoFlag14;
  DialFlag21Value: byte absolute DialFlag21;
  SetuFlag23Value: byte absolute SetuFlag23;
  DialFlag23Value: byte absolute DialFlag23;
  DialFlag24Value: byte absolute DialFlag24;
  DialFlag25Value: byte absolute DialFlag25;
  DialFlag26Value: byte absolute DialFlag26;
  DialFlag27Value: byte absolute DialFlag27;
  DialFlag28Value: byte absolute DialFlag28;
  DialFlag30Value: byte absolute DialFlag30;
  DialFlag31Value: byte absolute DialFlag31;
  DialBuf34Value: byte absolute DialBuf34;
  DialBuf35Value: byte absolute DialBuf35;
  KeysFlag12Value: byte absolute KeysFlag12;
  DialFlag33Value: byte absolute DialFlag33;
  MainNum2Value: byte absolute MainNum2;
  UILong4Value: byte absolute UILong4;
  StarBuf6Value: byte absolute StarBuf6;
  ConfFlag48Value: byte absolute ConfFlag48;
  HostNum2Value: byte absolute HostNum2;
  PhonLong17Value: byte absolute PhonLong17;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag45Value: byte absolute UIFlag45;
  DialFlag35Value: byte absolute DialFlag35;
  DialFlag36Value: byte absolute DialFlag36;
  DialFlag37Value: byte absolute DialFlag37;
  KeysFlag20Value: byte absolute KeysFlag20;
  DialFlag38Value: byte absolute DialFlag38;
  DialFlag39Value: byte absolute DialFlag39;
  DialFlag40Value: byte absolute DialFlag40;
  DialFlag41Value: byte absolute DialFlag41;
  DialFlag42Value: byte absolute DialFlag42;
  ConfFlag51Value: byte absolute ConfFlag51;
  DialFlag43Value: byte absolute DialFlag43;
  DialFlag44Value: byte absolute DialFlag44;
  MainNum3Value: byte absolute MainNum3;
  DialFlag45Value: byte absolute DialFlag45;
  DialNum15Value: byte absolute DialNum15;
  MainFlag16Value: byte absolute MainFlag16;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  DialFlag34Ch: char absolute DialFlag34;
  AllCharsView: TSB absolute AllChars;
  DialBuf39View: file absolute DialBuf39;
  ConfBuf10View: file absolute ConfBuf10;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  DialNum4Index: integer absolute DialNum4;
  DialNum6Index: integer absolute DialNum6;
  DialFlag18Index: integer absolute DialFlag18;
  DialNum7Index: integer absolute DialNum7;
  DialNum8Index: integer absolute DialNum8;
  DialNum9Index: integer absolute DialNum9;
  DialNum10Index: integer absolute DialNum10;
  DialNum11Index: integer absolute DialNum11;
  DialNum12Index: integer absolute DialNum12;
  ConfNum5Index: integer absolute ConfNum5;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  UIFlag41Index: integer absolute UIFlag41;
  DialNum13Index: integer absolute DialNum13;
  DialNum14Index: integer absolute DialNum14;
  DialBuf40Index: integer absolute DialBuf40;
  HostNum3Index: integer absolute HostNum3;
  EmsiNum5Index: integer absolute EmsiNum5;
  EmsiNum6Index: integer absolute EmsiNum6;
  EmsiNum7Index: integer absolute EmsiNum7;
  FidoNum7Index: integer absolute FidoNum7;
  WindFlag21Index: integer absolute WindFlag21;
  DosStatus: integer absolute DosError;                           { DOS result code }
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  DialLongCount: longint absolute DialLong;
  DialLong2Count: longint absolute DialLong2;
  HelpLong2Count: longint absolute HelpLong2;
  ConfLong2Count: longint absolute ConfLong2;
  ConfLong3Count: longint absolute ConfLong3;
  DialFlag36Flag: boolean absolute DialFlag36;
  SwapBytesPtr: pointer absolute SwapBytes;
  ShellEntryPtr: pointer absolute ShellEntry;
  ShellExitPtr: pointer absolute ShellExit;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  DialBuf5View: TStr20 absolute DialBuf5;
  DialBuf6View: TStr20 absolute DialBuf6;
  DialBuf7View: TStr20 absolute DialBuf7;
  DialBuf8View: TStr20 absolute DialBuf8;
  DialBuf9View: TStr20 absolute DialBuf9;
  DialBuf10View: TStr20 absolute DialBuf10;
  DialBuf11View: TStr20 absolute DialBuf11;
  DialBuf12View: TStr20 absolute DialBuf12;
  DialBuf13View: TStr20 absolute DialBuf13;
  DialBuf14View: TStr20 absolute DialBuf14;
  DialBuf15View: TStr20 absolute DialBuf15;
  DialBuf16View: TStr20 absolute DialBuf16;
  DialBuf17View: TStr20 absolute DialBuf17;
  DialBuf18View: TStr20 absolute DialBuf18;
  DialBuf19View: TStr20 absolute DialBuf19;
  DialBuf20View: TStr20 absolute DialBuf20;
  DialBuf21View: TStr20 absolute DialBuf21;
  DialBuf22View: TStr20 absolute DialBuf22;
  DialBuf23View: TStr20 absolute DialBuf23;
  DialBuf24View: TStr20 absolute DialBuf24;
  DialBuf25View: TStr20 absolute DialBuf25;
  DialBuf26View: TStr20 absolute DialBuf26;
  DialBuf27View: TStr20 absolute DialBuf27;
  DialBuf28View: TStr20 absolute DialBuf28;
  DialBuf29View: TStr20 absolute DialBuf29;
  DialBuf30View: TStr20 absolute DialBuf30;
  DialBuf31View: TStr20 absolute DialBuf31;
  DialBuf32View: TStr20 absolute DialBuf32;
  DialBuf33View: TStr20 absolute DialBuf33;
  DialFlag22Text: string absolute DialFlag22;
  ModeBuf22Text: string absolute ModeBuf22;
  ModeBuf26Text: string absolute ModeBuf26;
  DialBuf34Text: string absolute DialBuf34;
  DialBuf35Text: string absolute DialBuf35;
  InfoFlag71Text: string absolute InfoFlag71;
  SetuBuf22Text: string absolute SetuBuf22;
  UIBuf9Text: string absolute UIBuf9;
  FileFlag12Text: string absolute FileFlag12;
  FileFlag15Text: string absolute FileFlag15;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  MainBuf2File: text absolute MainBuf2;
  LastKeyWord: word absolute LastKey;
  ConfNum5Word: word absolute ConfNum5;
  SetuNum6Word: word absolute SetuNum6;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  EmsiNum3Word: word absolute EmsiNum3;
  EmsiNum4Word: word absolute EmsiNum4;
  EmsiNum3View: TByteArray12 absolute EmsiNum3;
  UIFlag41View: TByteArray20 absolute UIFlag41;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
{ Get dialogs. }
function GetDialogs: TStr30;
var Temp7: TStr30;
  Val8: byte absolute Temp7;
  Temp8: string absolute Temp7;
begin
  randomize;
  Val8 := 0;
  for ConfNum7Word := 1 to DialFlag21Value do
  begin
    DialFlag34Value := 0;
    while (not (DialFlag34Value in [48..49, 97..122])) do
      DialFlag34Value := random(256);
    Temp7 := Temp8+DialFlag34Ch;
  end;
  GetDialogs := Temp8;
end;
{ Set dialogs password. }
procedure SetDialogsPassword(var Arg);
begin
  if ((DialFlag21Value<>0) and (byte(Arg)=0)) then
  begin
    TimeTermUtil('Generating password', 10, 0);
    TStr30(Arg) := GetDialogs;
  end;
end;
{ Report dialogs editor. }
function ReportDialogsEditor(Arg: string): boolean;
begin
  ReportDialogsEditor := false;
  if (DialBuf34Value=0) then
    ShowErrorMessage('No editor defined, (Alt-O,F)', 1)
  else
  begin
    if RunExternalProgram('', DialBuf34Text+' '+Arg, 0, 0, 1) then
      ReportDialogsEditor := true;
  end;
end;
{ Report dialogs list. }
function ReportDialogsList(Arg: string): boolean;
begin
  ReportDialogsList := false;
  if (DialBuf35Value=0) then
    ShowErrorMessage('No viewer defined, (Alt-O,F)', 1)
  else
  begin
    if RunExternalProgram('', DialBuf35Text+' '+Arg, 0, 0, 1) then
      ReportDialogsList := true;
  end;
end;
{ Set dialogs. }
procedure SetDialogs;
begin
  DialBuf5View := '*';
  DialBuf6View := '-';
  DialBuf7View := '+';
  DialBuf8View := '.';
  DialBuf9View := '/';
  DialBuf10View := #13;
  DialBuf11View := #9;
  DialBuf12View := #127;
  DialBuf13View := #8;
  DialBuf14View := '0';
  DialBuf15View := '1';
  DialBuf16View := '2';
  DialBuf17View := '3';
  DialBuf18View := '4';
  DialBuf19View := '5';
  DialBuf20View := '6';
  DialBuf21View := '7';
  DialBuf22View := '8';
  DialBuf23View := '9';
  DialBuf24View := #27'[A';
  DialBuf25View := #27'[B';
  DialBuf26View := #27'[D';
  DialBuf27View := #27'[C';
  DialBuf28View := #127;
  DialBuf29View := #27'[A';
  DialBuf30View := #27'[B';
  DialBuf31View := #27'[D';
  DialBuf32View := #27'[C';
  DialBuf33View := #13;
end;
{ Allow for the width of the current screen. }
procedure SetDialogs2;
begin
  if ((DialFlag16Value<>0) and (ScreenColsValue>80)) then
    DialFlag38Value := (word((ScreenColsValue - 80)) div 2)
  else
    DialFlag38Value := 0;
end;
{ Allow for the width of the current screen. }
procedure DialogsCallDos;
begin
  if (MainFlag7Value<>0) then
  begin
    RunMouseDrv2;
    SetMouseDrv2;
  end;
  if (KeysFlag20Value<>0) then
    DialFlag2Value := (ScreenRowsValue - 1)
  else
    DialFlag2Value := ScreenRowsValue;
  DialFlag3Value := ScreenColsValue;
  if (DialFlag12Value>=2) then
  begin
    case DialFlag17Value of
      1:
      begin
        if (ScreenRowsValue<>25) then
          RunWindows;
      end;
      2:
      begin
        if (not (ScreenRowsValue in [43, 50])) then
          RunWindows2;
      end;
      3:
      begin
        InfoFlag169Value := 0;
        for ConfNum7Index := 1 to 4 do
        begin
          if (DialFlag16Buffer[ConfNum7Index]<>0) then
            InfoFlag169Value := 1;
        end;
        if (InfoFlag169Value<>0) then
        begin
          UIFlag41Index := DialNum6Index;
          DialNum13Index := DialFlag18Index;
          DialNum14Index := DialNum7Index;
          DialBuf40Index := DialNum8Index;
          intr(16, Registers(UIFlag41View));
          WindowsCallDos;
        end;
      end;
    end;
  end;
  if (MainNum3Value=0) then
  begin
    SetDialogs3;
    SetDialogs2;
    if (MainFlag7Value<>0) then
    begin
      RunMouseDrv2;
      ResetMouse;
      SetMouseDrv;
      SetMouseWindow(1, 1, ScreenColsValue, ScreenRowsValue);
    end;
  end;
end;
{ Allow for the current screen height. }
procedure DialogsCallDos2;
begin
  if (DialFlag12Value>=2) then
  begin
    case DialFlag17Value of
      1:
      begin
        if (ScreenRowsValue<>25) then
          RunWindows;
      end;
      2:
      begin
        if (ScreenRowsValue=25) then
          RunWindows2;
      end;
      3:
      begin
        InfoFlag169Value := 0;
        for ConfNum7Index := 9 to 12 do
        begin
          if (DialFlag16Buffer[ConfNum7Index]<>0) then
            InfoFlag169Value := 1;
        end;
        if (InfoFlag169Value<>0) then
        begin
          UIFlag41Index := DialNum9Index;
          DialNum13Index := DialNum10Index;
          DialNum14Index := DialNum11Index;
          DialBuf40Index := DialNum12Index;
          intr(16, Registers(UIFlag41View));
          WindowsCallDos;
        end;
      end;
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure SetDialogs3;
begin
  if (KeysFlag20Value<>0) then
  begin
    DialFlag2Value := (ScreenRowsValue - 1);
    WindFlag21Index := ((((ScreenRowsValue - 2) * 256) + ScreenColsValue) - 1);
  end
  else
  begin
    DialFlag2Value := ScreenRowsValue;
    WindFlag21Index := ((((ScreenRowsValue - 1) * 256) + ScreenColsValue) - 1);
    ProcessWindows2(1, ScreenRowsValue, ScreenColsValue, ScreenRowsValue, MainFlag8Value, 32);
  end;
  UtilBuf6Value := 0;
  DialFlag3Value := ScreenColsValue;
  ReportTermUtil(DialFlag40Value);
  if (DialFlag25Value<>0) then
    RunMouseDrv;
  RunMouseDrv4;
end;
{ Mark the start of the interval. }
procedure ReportDialogsCarrier;
begin
  if (DialFlag27Value<>0) then
    ShowTermUtilTransfer(3);
  if ((word(FidoNum7Index)<>65535) and (ElapsedSecs(1)>60)) then
    inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Idx);
  SetTermUtilTime(1);
  DialFlag9Value := DialFlag23Value;
  DialFlag10Value := DialFlag24Value;
  DialNum4Index := 0;
  DialFlag33Value := 0;
  DialFlag8Value := 0;
  DialFlag41Value := 0;
  DialFlag42Value := 0;
  DialFlag43Value := 0;
  ConfFlag51Value := 0;
  DialFlag44Value := 0;
  DialFlagValue := 0;
  DialFlag37Value := KeysFlag12Value;
  ConfLong3Count := ConfLong2Count;
  StarBuf6Value := 0;
  DialFlag45Value := 0;
  DialNum15Value := 0;
  DialFlag39Value := 1;
  if (UIFlag45Value<>0) then
  begin
    ShowErrorMessage('Carrier lost, chat session disabled', 1);
    ShowTermUIScreen(0);
  end;
  if (MainNum2Value<>0) then
  begin
    writeln(MainBuf2File, #13#10+RepeatChar(SetuFlag23Value, 79)+#13#10);
    close(MainBuf2File);
    UINum17Index := ioresult;
    MainNum2Value := 0;
    ShowErrorMessage('Capture file closed', 1);
  end;
  StartClock(1);                                                        { Mark the start of the interval. }
  if (DialFlag26Value<>0) then
    LastKeyWord := 65264
  else
    LastKeyIndex := 0;
end;
{ Mark the start of the interval. }
procedure ReportDialogsCarrier2(Arg: byte);
begin
  if (DialFlag30Value<>0) then
  begin
    SetDTR(SwapBytesPtr, 0);
    WaitTicks(DialFlag30Value);
    SetDTR(SwapBytesPtr, 1);
    SetRTS(SwapBytesPtr, 1);
  end
  else
    UpperTermUtilDial(ModeBuf22Text, 0);
  DialFlag11Value := 0;
  StartClock(6);
  while (GetApCom3(DialNum3Index, SwapBytesIndex) and (((ElapsedSecs(6)<5) and (KeyReady=0)) or (ElapsedSecs(6)<2))) do
    RunTaskEnv2;
  if GetApCom3(DialNum3Index, SwapBytesIndex) then
    ShowErrorMessage('Carrier still high, could not hangup', 1)
  else
  begin
    StartClock(6);
    while (TermUtilCopyData(RegFFlag2Value) and (ElapsedSecs(6)<5)) do
      RunTaskEnv2;
    FlushInBuffer(DialNum3Index, SwapBytesIndex);
  end;
  if (Arg=0) then
    ReportDialogsCarrier;
end;
{ Save the screen for the dialogue. }
function ConfirmChoice(Arg2: TStr80; Arg3: byte; Arg: byte): byte;
var Val9: byte;
  Idx2: integer;
  ParamView: TDataView absolute Arg2;
begin
  ParamView.Temp := ' '+Arg2+' ';
  if (Arg<>0) then
    Val9 := 1
  else
    Val9 := 2;
  OpenWindow(((CentreColValue - (word(ParamView.Val) div 2)) - 3), ((word(ScreenRowsValue) div 2) - 2), ((CentreColValue +
  (word(ParamView.Val) div 2)) + 3), ((
  word(ScreenRowsValue) div 2) + 3), ConfFlag33Value, ConfFlag33Value, 0, 1, ConfFlag34Value, '');
  OpenWindow(((CentreColValue - (word(ParamView.Val) div 2)) - 2), ((word(ScreenRowsValue) div 2) - 1), ((CentreColValue +
  (word(ParamView.Val) div 2)) + 2), ((
  word(ScreenRowsValue) div 2) + 2), ConfFlag33Value, ConfFlag35Value, 1, 0, ConfFlag34Value, Arg2);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Yes');
  WriteAt(2, 2, 'No');
  ConfFlag20Value := 89;
  ConfFlag21Value := 78;
  Idx2 := PickItem(1, 2, Val9, ConfFlag39Value, 1, 0, 0);
  CloseWindow;
  CloseWindow;
  if (Idx2=27) then
    ConfirmChoice := Arg3
  else
  begin
    if (Val9=1) then
      ConfirmChoice := 1
    else
      ConfirmChoice := 0;
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogs(Arg4: TStr80; Arg5: TStr80; Arg2: TStr80; Arg3: byte; Arg: byte): byte;
var Val10: byte;
  Idx3: integer;
  Temp9: TDataView absolute Arg4;
begin
  Val10 := Arg;
  Temp9.Temp := ' '+Arg4+' ';
  OpenWindow(((CentreColValue - (word(Temp9.Val) div 2)) - 3), ((word(ScreenRowsValue) div 2) - 3), ((CentreColValue + (
  word(Temp9.Val) div 2)) + 3), ((
  word(ScreenRowsValue) div 2) + 2), ConfFlag33Value, ConfFlag33Value, 0, 1, ConfFlag34Value, '');
  OpenWindow(((CentreColValue - (word(Temp9.Val) div 2)) - 2), ((word(ScreenRowsValue) div 2) - 2), ((CentreColValue + (
  word(Temp9.Val) div 2)) + 2), ((
  word(ScreenRowsValue) div 2) + 1), ConfFlag33Value, ConfFlag35Value, 1, 0, ConfFlag34Value, Arg4);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, Arg5);
  WriteAt(2, 2, Arg2);
  Idx3 := PickItem(1, 2, Val10, ConfFlag39Value, 1, 0, 0);
  CloseWindow;
  CloseWindow;
  if (Idx3=27) then
    ShowDialogs := Arg3
  else
    ShowDialogs := Val10;
end;
{ Save the screen for the dialogue. }
function ShowDialogs2(Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg2: TStr80; Arg3: byte; Arg: byte): byte;
var Val11: byte;
  Idx4: integer;
  Temp10: TDataView absolute Arg6;
begin
  Val11 := Arg;
  Temp10.Temp := ' '+Arg6+' ';
  OpenWindow(((CentreColValue - (word(Temp10.Val) div 2)) - 3), ((word(ScreenRowsValue) div 2) - 3), ((CentreColValue + (
  word(Temp10.Val) div 2)) + 3), ((
  word(ScreenRowsValue) div 2) + 3), ConfFlag33Value, ConfFlag33Value, 0, 1, ConfFlag34Value, '');
  OpenWindow(((CentreColValue - (word(Temp10.Val) div 2)) - 2), ((word(ScreenRowsValue) div 2) - 2), ((CentreColValue + (
  word(Temp10.Val) div 2)) + 2), ((
  word(ScreenRowsValue) div 2) + 2), ConfFlag33Value, ConfFlag35Value, 1, 0, ConfFlag34Value, Arg6);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, Arg4);
  WriteAt(2, 2, Arg5);
  WriteAt(2, 3, Arg2);
  Idx4 := PickItem(1, 3, Val11, ConfFlag39Value, 1, 0, 0);
  CloseWindow;
  CloseWindow;
  if (Idx4=27) then
    ShowDialogs2 := Arg3
  else
    ShowDialogs2 := Val11;
end;
{ Check the file operation. }
procedure DialogsAssignFile(Arg3: string; Arg: byte);
var Temp11: text;
  Temp12: file absolute Temp11;
  Temp13: text;
  Temp14: file absolute Temp13;
  Temp15: TVariantFieldRec;
  Temp16: char absolute Arg;
  Temp17: TDataView absolute Arg3;
begin
  if (Temp16='') then exit;
  assign(Temp11, Arg3);
  assign(Temp13, copy(Arg3, 1, (Temp17.Val - 1))+'$');
  reset(Temp11);
  rewrite(Temp13);
  while (not eof(Temp11)) do
  begin
    readln(Temp11, Temp15.Temp3);
    if ((Temp15.Val4<>0) and (Temp15.Val5<>Arg)) then
      writeln(Temp13, Temp15.Temp3);
  end;
  close(Temp11);
  close(Temp13);
  erase(Temp12);
  rename(Temp14, Arg3);
  UINum17Index := ioresult;
end;
{ Report dialogs carrier. }
procedure ReportDialogsCarrier3(Arg3: byte; Arg: byte);
var Val12: byte;
begin
  TermUtilClearBuffer;
  Val12 := 0;
  if (Arg<>0) then
    Val12 := 1
  else
  begin
    if GetApCom3(DialNum3Index, SwapBytesIndex) then
      ShowErrorMessage('Carrier detected, Init string not sent', 1)
    else
      Val12 := 1;
  end;
  if (Arg3<>0) then
  begin
    for ConfNum7Index := 1 to 5 do
    begin
      if (ConfNum6Buffer[ConfNum7Index].f<>0) then
      begin
        UpperTermUtilDial(PString(@ConfNum6Buffer[ConfNum7Index].f)^, 0);
        WaitTicks(50);
      end;
    end;
  end
  else
  begin
    if (Val12<>0) then
      UpperTermUtilDial(PString(@ConfNum6Buffer[DialFlag20Buffer[MainFlag16Value].f].f)^, 0);
  end;
end;
{ Allow for the width of the current screen. }
function DialogsAssignFile2(Arg: byte): boolean;
begin
  DialogsAssignFile2 := false;
  if GetStrUtil8([58, 92], UIBuf9Text) then
    assign(DialBuf39File, ExpandEnv(UIBuf9Text))
  else
    assign(DialBuf39File, ProgBuf2Text+ExpandEnv(UIBuf9Text));
  reset(DialBuf39File);
  UINum17Index := ioresult;
  if (UINum17Index=0) then
  begin
    for ConfNum7Index := 1 to 16 do
      DialBuf3Buffer[ConfNum7Index].f := 0;
    ConfNum7Index := 0;
{$I+}    while ((not eof(DialBuf39File)) and (ConfNum7Word<16)) do{$I-}
    begin
      {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
      if (FileFlag15Value<>0) then
      begin
        inc(ConfNum7Index);
        DialBuf3Buffer2[ConfNum7Index] := copy(FileFlag15Text, 1, ScreenColsValue);
      end;
    end;
    close(DialBuf39File);
    UINum17Index := ioresult;
    DialogsAssignFile2 := (UINum17Index=0);
  end
  else
  begin
    if (Arg<>0) then
      ShowErrorMessage('Could not load history file: '+FormatDialogsError(UINum17Index), 1);
  end;
end;
{ Check the file operation. }
procedure DialogsAssignFile3;
begin
  if (pos(':', UIBuf9Text)<>0) then
    assign(DialBuf39File, ExpandEnv(UIBuf9Text))
  else
    assign(DialBuf39File, ProgBuf2Text+ExpandEnv(UIBuf9Text));
  rewrite(DialBuf39File);
  UINum17Index := ioresult;
  if (UINum17Index=0) then
  begin
    ConfNum8Index := 0;
    for ConfNum7Index := 1 to 16 do
    begin
      if (DialBuf3Buffer[ConfNum7Index].f<>0) then
      begin
        {$I+}writeln(DialBuf39File, PString(@DialBuf3Buffer[ConfNum7Index].f)^); {$I-}
        inc(ConfNum8Index);
      end;
    end;
    close(DialBuf39File);
    if (ConfNum8Index=0) then
      erase(DialBuf39View);
    UINum17Index := ioresult;
  end
  else
    ShowErrorMessage(FormatDialogsError(UINum17Index), 1);
end;
{ Get dialogs terminal. }
function GetDialogsTerminal(Arg: byte): string;
begin
  case Arg of
    1:
      GetDialogsTerminal := 'Avatar/Ansi ³ Avatar/0* with Ansi-BBS fallback';
    2:
      GetDialogsTerminal := 'Avatar/Ansi ³ Avatar/0* with Ansi fallback';
    3:
      GetDialogsTerminal := 'Avatar      ³ Avatar/0* without Ansi fallback';
    4:
      GetDialogsTerminal := 'Avatar/Ansi ³ Avatar/1 with Ansi-BBS fallback';
    5:
      GetDialogsTerminal := 'Avatar/Ansi ³ Avatar/1 with Ansi fallback';
    6:
      GetDialogsTerminal := 'Avatar      ³ Avatar/1 without Ansi fallback';
    7:
      GetDialogsTerminal := 'Ansi-BBS    ³ Only use Ansi for Bulletin Boards';
    8:
      GetDialogsTerminal := 'Ansi/VT-100 ³ Normal Ansi / VT-100 terminal';
    9:
      GetDialogsTerminal := 'VT-52       ³ Digital Equipment Corp.';
    10:
      GetDialogsTerminal := 'VT-102      ³ Enhanced VT-100';
    11:
      GetDialogsTerminal := 'VT-220      ³ Not available yet';
    12:
      GetDialogsTerminal := 'TTY         ³ Disable all emulations';
  end;
end;
{ Get dialogs protocol. }
function GetDialogsProtocol(Arg: byte): string;
begin
  case Arg of
    1:
      GetDialogsProtocol := 'Zmodem               The most used protocol';
    2:
      GetDialogsProtocol := 'ZedZap               Zmodem 8k';
    3:
      GetDialogsProtocol := 'Ascii                Text files';
    4:
      GetDialogsProtocol := 'Xmodem               Not good, last choice';
    5:
      GetDialogsProtocol := 'Xmodem 1k            Not good, last choice';
    6:
      GetDialogsProtocol := 'Xmodem 1k-G          Fast, but not good';
    7:
      GetDialogsProtocol := 'Ymodem Batch         Ok, but Zmodem is better';
    8:
      GetDialogsProtocol := 'Ymodem-G             No correction, only with MNP';
    9:
      GetDialogsProtocol := 'Kermit               Host/Server/Unix';
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogsPassword(Arg: TStr40): string;
var Temp18: TStr16;
  Val13: byte absolute Temp18;
  Temp19: string absolute Temp18;
begin
  OpenWindow((CentreColValue - 16), 7, (CentreColValue + 16), 11, 112, 112, 3, 2, 112, ' '+Arg+' ');
  WriteAt(2, 2, 'Password:');
  Val13 := 0;
  DialNumValue := 254;
  DialFlag6Value := 0;
  HelpFlagValue := 1;
  LastKeyIndex := RunWinPick4(12, 2, 7, 112, 16, Temp18, AllCharsView);
  DialFlag6Value := 1;
  DialNumValue := 0;
  HelpFlagValue := 0;
  CloseWindow;
  ShowDialogsPassword := Temp19;
end;
{ Save the screen for the dialogue. }
procedure ShowDialogs3(Arg: byte);
var Idx5: integer;
begin
  OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 25, ConfFlag33Value, ConfFlag35Value, 0, 0, ConfFlag34Value,
  '');
  MainFlag18Value := ConfFlag33Value;
  ProcessWindows(1, 1, 1, 25, 179);
  ProcessWindows(45, 1, 45, 25, 179);
  ProcessWindows(80, 1, 80, 25, 179);
  WriteColourAt(2, 1, ConfFlag37Value, 'Code Country');
  WriteColourAt(47, 1, ConfFlag37Value, 'Code Country');
  MainFlag18Value := ConfFlag36Value;
  for Idx5 := 1 to 24 do
    WriteAt(3, (Idx5 + 1), NumberField(word(GetCountry3(Idx5)), 3)+' '+GetCountry2(Idx5));
  for Idx5 := 25 to 48 do
    WriteAt(48, (Idx5 - 23), NumberField(word(GetCountry3(Idx5)), 3)+' '+GetCountry2(Idx5));
  if (Arg<>0) then
  begin
    LastKeyIndex := ReadKeyCode;
    CloseWindow;
  end;
end;
{ Pad dialogs device. }
function PadDialogsDevice(Arg: byte): string;
var Temp20: TStr20;
  Temp21: string absolute Temp20;
begin
  case Arg of
    255:
      Temp20 := 'Current device';
    0:
      Temp20 := 'Default device';
    1..10:
      Temp20 := PString(@StarFlag15Buffer[Arg].f)^;
  else
    Temp20 := 'Device error';
  end;
  PadDialogsDevice := PadRight(Temp21, 20);
end;
{ Window for Device. }
procedure ShowDialogsDevice(Arg2: byte; var Arg);
begin
  OpenWindow(Arg2, 6, (Arg2 + 23), 19, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' Device ');
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, PadDialogsDevice(0));
  WriteAt(2, 2, PadDialogsDevice(255));
  for Arg2 := 1 to 10 do
    WriteAt(2, (Arg2 + 2), PString(@StarFlag15Buffer[Arg2].f)^);
  case byte(Arg) of
    0:
      ConfFlag48Value := 1;
    255:
      ConfFlag48Value := 2;
    1..10:
      ConfFlag48Value := (byte(Arg) + 2);
  end;
  SetHelpTopic('COMMUNIC.HLP', '');
  HelpBuf4Ptr := @ShowContextHelp;
  if (PickItem(1, 12, ConfFlag48Value, ConfFlag39Value, 1, 0, 0)=13) then
  begin
    case ConfFlag48Value of
      1:
        byte(Arg) := 0;
      2:
        byte(Arg) := 255;
      3..12:
        byte(Arg) := (ConfFlag48Value - 2);
    end;
  end
  else
    LastKeyWord := 65535;
  CloseWindow;
end;
{ Format dialogs error. }
function FormatDialogsError(Arg: integer): TStr40;
begin
  case Arg of
    0:
      FormatDialogsError := 'Ok';
    2:
      FormatDialogsError := 'File not found';
    3:
      FormatDialogsError := 'Path not found';
    4:
      FormatDialogsError := 'Too many files open';
    5:
      FormatDialogsError := 'Access denied';
    6:
      FormatDialogsError := 'Wrong handle';
    8:
      FormatDialogsError := 'Not enough memory';
    10:
      FormatDialogsError := 'Wrong environment';
    11:
      FormatDialogsError := 'Wrong format';
    12:
      FormatDialogsError := 'Invalid file access code';
    15:
      FormatDialogsError := 'Invalid drive number';
    16:
      FormatDialogsError := 'Cannot remove current dir';
    17:
      FormatDialogsError := 'Cannot remane across drives';
    18:
      FormatDialogsError := 'No more files found';
    100:
      FormatDialogsError := 'Disk read error';
    101:
      FormatDialogsError := 'Disk write error';
    102:
      FormatDialogsError := 'File not assigned';
    103:
      FormatDialogsError := 'File not open';
    104:
      FormatDialogsError := 'File not open for input';
    105:
      FormatDialogsError := 'File not open for output';
    106:
      FormatDialogsError := 'Invalid numeric format';
    150:
      FormatDialogsError := 'Disk is write-protected';
    151:
      FormatDialogsError := 'Unknown unit';
    152:
      FormatDialogsError := 'Drive not ready';
    153:
      FormatDialogsError := 'Unknown command';
    154:
      FormatDialogsError := 'CRC error in data';
    155:
      FormatDialogsError := 'Bad drive request structure length';
    156:
      FormatDialogsError := 'Disk seek error';
    157:
      FormatDialogsError := 'Unknown media type';
    158:
      FormatDialogsError := 'Sector not found';
    159:
      FormatDialogsError := 'Printer out of paper';
    160:
      FormatDialogsError := 'Device write fault';
    161:
      FormatDialogsError := 'Device read fault';
    162:
      FormatDialogsError := 'Hardware failure';
    200:
      FormatDialogsError := 'Division by zero';
    201:
      FormatDialogsError := 'Range check error';
    202:
      FormatDialogsError := 'Stack overflow error';
    203:
      FormatDialogsError := 'Heap overflow error';
    204:
      FormatDialogsError := 'Invalid pointer operation';
    205:
      FormatDialogsError := 'Floating-point overflow';
    206:
      FormatDialogsError := 'Floating-point underflow';
    207:
      FormatDialogsError := 'Invalid floating point operation';
    208:
      FormatDialogsError := 'Overlay manager not installed';
    209:
      FormatDialogsError := 'Overlay file read error';
    215:
      FormatDialogsError := 'Overflow error';
  else
    FormatDialogsError := 'Unknown error : '+LongStr(Arg);
  end;
end;
{ Start the directory search. }
procedure DialogsReadBlockFile;
var Temp22: TVariantFieldRec2;
  Temp23: file;
  Temp24: file;
  Addr: pointer;
  Idx6: integer;
  Num7: word absolute Idx6;
  Num8: word;
  Idx7: integer absolute Num8;
  Num9: word;
  Idx8: integer absolute Num9;
  Val14: byte;
  Total2: longint;
  Temp25: TStr79;
  Temp26: string absolute Temp25;
begin
  if (maxavail<4096) then exit;
  if GetStrUtil8([58, 92], SetuBuf22Text) then
    Temp25 := ExpandEnv(SetuBuf22Text)
  else
    Temp25 := ProgBuf2Text+ExpandEnv(SetuBuf22Text);
  findfirst(Temp26, 32, SearchRec(Temp22.Temp4));
  if ((DosStatus=0) and (SetuNum6Word<(Temp22.Total div 1024))) then
  begin
    getmem(Addr, 2048);
    ShowTermUtil('Adjusting size of logfile please wait');
    ShowTermUtilTransfer(3);
    assign(Temp23, Temp26);
    reset(Temp23, 1);
    if (ioresult=0) then
    begin
      seek(Temp23, (Temp22.Total div 2));
      Val14 := 0;
      Total2 := (Temp22.Total div 2);
      Idx6 := 1;
      while ((Val14<>10) and ((Total2<Temp22.Total) and (Idx6=1))) do
      begin
        blockread(Temp23, Val14, 1, Num7);                              { Read the next block. }
        inc(Total2, 1);
      end;
      assign(DialBuf39File, GetStrCase(DirectoryPart(Temp26))+'ADJUST.LOG');
      rewrite(DialBuf39File);
      writeln(DialBuf39File, #13#10+CentreText('Terminate log file', 40));
      writeln(DialBuf39File, RepeatChar(196, 80));
      close(DialBuf39File);
      assign(Temp24, GetStrCase(DirectoryPart(Temp26))+'ADJUST.LOG');
      reset(Temp24, 1);
      seek(Temp24, filesize(Temp24));
      repeat
        blockread(Temp23, POctet(Addr)^, 2048, Num9);
        blockwrite(Temp24, POctet(Addr)^, Idx8, Num8);
      until ((Idx8=0) or (Idx8<>Idx7));
      close(Temp23);
      close(Temp24);
      erase(Temp23);
      rename(Temp24, Temp26);
      if (ioresult=0) then;
    end;
    CloseWindow;
    freemem(Addr, 2048);
  end;
end;
{ Password checking settings and help. }
function DialogsAllocBufferPassword(var Arg3; Arg: integer): boolean;
var Temp27: TStr12;
  Temp28: string absolute Temp27;
  Temp29: text;
  Addr2: pointer;
  Val15: byte;
  Temp30: TStr24;
  Temp31: string absolute Temp30;
  Temp32: TVariantFieldRec3;
  Val16: byte;
begin
  Temp27 := 'PASSWORD.BAD';
  DialogsAllocBufferPassword := true;
  if (DialFlag28Value<>0) then
  begin
    Temp32.Temp5 := UpperText(TrimRight(string(Arg3)));
    if (Temp32.Val6<>0) then
    begin
      Val15 := 0;
      for Val16 := 1 to 10 do
      begin
        if ((UserBuf24Buffer[Val16].f<>0) and (pos(Temp32.Temp6, UpperText(PString(@UserBuf24Buffer[Val16].f)^))<>0)) then
          Val15 := 1;
      end;
      if (Temp32.Val6<=3) then
        Val15 := 1
      else
      begin
        if (TrimChars(Temp32.Temp6, [Temp32.Val7])='') then
          Val15 := 1
        else
        begin
          if ((TrimChars(Temp32.Temp6, [48..57])='') and (Temp32.Val6<6)) then
            Val15 := 1;
        end;
      end;
      if (Val15=0) then
      begin
        getmem(Addr2, 8192);                                            { Allocate the work area. }
        if TermUtilFindFile(Temp28) then
          assign(Temp29, InfoFlag71Text+Temp28)
        else
          assign(Temp29, Temp28);
        {$I+}settextbuf(Temp29, POctet(Addr2)^, 8192); {$I-}
        reset(Temp29);
        if (ioresult=0) then
        begin
          Val15 := 0;
{$I+}          while ((not eof(Temp29)) and (Val15=0)) do{$I-}
          begin
            {$I+}readln(Temp29, Temp30); {$I-}
            if (UpperText(Temp31)=Temp32.Temp6) then
              Val15 := 1;
          end;
          close(Temp29);
          UINum17Index := ioresult;
        end
        else
        begin
          if (ConfirmChoice('PASSWORD.BAD not found, turn this option off ?', 0, 0)<>0) then
            DialFlag28Value := 0;
        end;
        freemem(Addr2, 8192);
      end;
      if (Val15<>0) then
      begin
        SetHelpTopic('TOGGLESM.HLP', '^hPassword checking^n');          { Select help for this screen. }
        HelpBuf4Ptr := @ShowContextHelp;
        if (ConfirmChoice('WARNING BAD PASSWORD ('+string(Arg3)+'), USE ANYWAY (F1 for help)', 0, 0)=0) then
        begin
          DialogsAllocBufferPassword := false;
          byte(Arg3) := 0;
        end;
      end;
    end;
  end;
end;
{ Window for String grabber. }
procedure ShowDialogs4;
begin
  if (DialFlag5Value<>0) then
  begin
    OpenWindow((CentreColValue - 36), 4, (CentreColValue + 36), 15, ConfFlag33Value, ConfFlag35Value, 3, 2,
  ConfFlag34Value, ' String grabber ');
    RunWindows4;
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 2, 'This function allows you to insert a string into the string buffer.');
    WriteAt(2, 3, 'You can recall the string in any input string function, by pressing');
    WriteAt(2, 4, 'Cursor up/down. Up to 16 strings can be saved with this function.');
    WriteAt(2, 5, 'Edit/view all historical/grabbed strings by pressing Alt-F9');
    WriteAt(2, 6, 'You can adjust the size of the grabber with Shift+Cursor left/right');
    WriteAt(2, 7, 'and grab several lines with Shift+Cursor up/down...');
    WriteAt(2, 8, 'Press Z for zooming grabber to minimum/maximum');
    WriteAt(2, 9, 'Also use mouse to move around. Buttons: Left = Grab, Right = Adjust');
    LastKeyIndex := ReadKeyCode;
    CloseWindow;
  end;
  RunWinPick3;
end;
{ Write the buffered data. }
procedure DialogsWriteBlock;
begin
  assign(ConfBuf10View, ProgBuf2Text+'TERMINAT.SBK');
  rewrite(ConfBuf10View, 1);
  blockwrite(ConfBuf10View, UINum9Value, 4);
  HostNum2Count := ConfNum5Word;
  blockwrite(ConfBuf10View, HostNum2Value, 4);
  blockwrite(ConfBuf10View, POctet(ShellEntryPtr)^, ConfNum5Index);
  blockwrite(ConfBuf10View, POctet(ShellExitPtr)^, ConfNum5Index);
  close(ConfBuf10View);
  UINum17Index := ioresult;
end;
{ Read the next block. }
procedure DialogsReadBlock;
var Temp33: TByteArray4;
  Idx9: integer absolute Temp33;
  Total3: longint absolute Temp33;
begin
  assign(ConfBuf10View, ProgBuf2Text+'TERMINAT.SBK');
  reset(ConfBuf10View, 1);
  if (ioresult=0) then
  begin
    blockread(ConfBuf10View, UINum9Value, 4);
    blockread(ConfBuf10View, Temp33, 4);
    if (ConfNum5Word>=Total3) then
    begin
      blockread(ConfBuf10View, POctet(ShellEntryPtr)^, Idx9);
      blockread(ConfBuf10View, POctet(ShellExitPtr)^, Idx9);
    end
    else
    begin
      blockread(ConfBuf10View, POctet(ShellEntryPtr)^, ConfNum5Index);
      seek(ConfBuf10View, ((Total3 div 2) + 8));
      blockread(ConfBuf10View, POctet(ShellExitPtr)^, ConfNum5Index);
    end;
    close(ConfBuf10View);
    UINum17Index := ioresult;
  end;
end;
{ Window for Please register. }
procedure ShowDialogsConfiguration;
var Temp34: boolean;
  Val12: byte absolute Temp34;
  Temp35: boolean;
  Val17: byte absolute Temp35;
  Temp36: boolean;
  Val18: byte absolute Temp36;
  Val19: byte;
  Val20: byte;
  Val21: byte;
begin
  Val20 := DialFlag13Value;
  DialFlag13Value := 1;
  Val21 := DialFlag14Value;
  DialFlag14Value := 1;
  OpenWindow((CentreColValue - 37), 3, (CentreColValue + 38), 14, HelpFlag2Value, HelpFlag2Value, 3, 1, (HelpFlag2Value
  or 128), ' Please register ');
  MainFlag18Value := HelpFlag3Value;
  WriteAt(17, 2, 'Only available in Terminate PROFESSIONAL');
  WriteAt(3, 4, 'This feature, and many others, is enabled in the PROFESSIONAL version');
  WriteAt(3, 5, 'For information on HOW you can cheaply and quickly register and start');
  WriteAt(3, 6, 'using Terminate PROFESSIONAL, select  Registration info  from the');
  WriteAt(3, 7, ConfFlag6Ch+' Change configuration '+ConfFlag5Ch+'  menu (ALT-O)');
  WriteAt(6, 9, 'Remember, TOGETHER we can keep Terminate the final terminal!');
  ColourRect(40, 6, 58, 6, ConfFlag35Value);
  PutCellAttr(41, 6, ConfFlag37Value);
  PutCellAttr(3, 7, ConfFlag33Value);
  PutCellAttr(26, 7, ConfFlag33Value);
  Temp34 := GetWinPick6;
  Temp35 := GetWinPick5;
  Temp36 := GetWinPick7;
  SetWinPick(0);
  SetWinPick2(0);
  SetWinPick3(0);
  Val19 := 0;
  while (KeyReady=0) do
  begin
    StartClock(6);                                                      { Mark the start of the interval. }
    while ((KeyReady=0) and (ElapsedTicks(6)<15)) do
      RunTaskEnv2;
    inc(Val19);
    if (Val19>3) then
      Val19 := 1;
    case Val19 of
      1:
      begin
        SetWinPick2(0);
        SetWinPick(0);
        SetWinPick3(1);
      end;
      2:
      begin
        SetWinPick2(0);
        SetWinPick(1);
        SetWinPick3(0);
      end;
      3:
      begin
        SetWinPick2(1);
        SetWinPick(0);
        SetWinPick3(0);
      end;
    end;
  end;
  SetWinPick(Val17);
  SetWinPick2(Val12);
  SetWinPick3(Val18);
  DialFlag13Value := Val20;
  DialFlag14Value := Val21;
  ReadKeyCode;
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Mark the start of the interval. }
procedure DrawDialogsCall(Arg: TStr40);
var Temp37: TDataView absolute Arg;
begin
  RunTermUtil2('Incoming call');
  if (Temp37.Val<>0) then
    RunTermUtil2('CallerID: '+Arg);
  TermUtilClearBuffer;
  WaitTicks(50);
  FileFlag15Text := 'Answering call';
  if (DialFlag31Value<>0) then
  begin
    UpperTermUtilDial(ModeBuf26Text, 0);
    ShowErrorMessage(FileFlag15Text, 1);
    RunTermUtil2(FileFlag15Text);
  end
  else
  begin
    ShowTermUtil('Incoming call, press Y to pick up phone     ');
    if (Temp37.Val<>0) then
      WriteAt(3, 3, '(CallerID: '+copy(Arg, 1, 30)+')');
    StartClock(6);
    while ((KeyReady=0) and (ElapsedSecs(6)<10)) do
      WriteAt(45, 2, NumberField((10 - ElapsedSecs(6)), 2));
    CloseWindow;
    if (KeyReady<>0) then
    begin
      LastKeyWord := GetWinPick10(ReadKeyCode);
      if (LastKeyIndex=89) then
      begin
        RunTermUtil2(FileFlag15Text);
        UpperTermUtilDial(ModeBuf26Text, 0);
      end;
    end;
    TermUtilClearBuffer;
  end;
end;
{ Save the screen for the dialogue. }
function ShowDialogsMenu: integer;
label Branch;
var Idx9: integer;
  Val19: byte absolute Idx9;
  Num10: word absolute Idx9;
  Idx10: integer;
begin
  OpenWindow(1, 1, 80, 25, InfoFlag14Value, DialFlag19Value, 0, 0, 0, '');
  RunWindows4;
  if (DialFlag25Value<>0) then
  begin
    RunMouseDrv;
    DialNum2Value := 1;
    if GetMouseDrv then
    begin
      while ((MouseRelease(1, UILong4Value, DialFlag7Value, MouseKeysValue)=0) and (MouseRelease(2, UILong4Value,
  DialFlag7Value, MouseKeysValue)=0)) do
        RunTaskEnv2;
    end;
  end;
  MainFlag18Value := InfoFlag14Value;
  WriteAt(16, 1, '³');
  WriteAt(80, 1, '³');
  WriteAt(16, 2, '³');
  WriteAt(80, 2, '³');
  WriteAt(16, 3, 'À'+RepeatChar(196, 63)+'Ù');
  MainFlag18Value := DialFlag19Value;
  WriteAt(18, 1, 'VISIBLE FAST (tm) access menu. Press key or left mouse button');
  WriteAt(21, 2, 'Press mouse button in lower right corner for this menu');
  MainFlag18Value := InfoFlag14Value;
  for Idx9 := 1 to 25 do
    WriteAt(2, Val19, 'Alt-'+chr((Idx9 + 64)));
  MainFlag18Value := DialFlag19Value;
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
  MainFlag18Value := InfoFlag14Value;
  for Idx9 := 1 to 9 do
    WriteAt(16, (Idx9 + 4), 'Alt-F'+LongStr(Num10));
  WriteAt(16, 14, 'Alt-F0');
  for Idx9 := 1 to 9 do
    WriteAt(16, (Idx9 + 15), 'Alt-'+LongStr(Num10));
  WriteAt(16, 25, 'Alt-0');
  MainFlag18Value := DialFlag19Value;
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
  MainFlag18Value := InfoFlag14Value;
  for Idx9 := 1 to 9 do
    WriteAt(31, (Idx9 + 4), 'C-Sh-F'+LongStr(Num10));
  WriteAt(31, 14, 'C-Sh-F0');
  MainFlag18Value := DialFlag19Value;
  for Idx9 := 1 to 10 do
    WriteAt(39, (Idx9 + 4), PString(@SetuBuf12Buffer[Idx9].f)^);
  MainFlag18Value := InfoFlag14Value;
  for Idx9 := 1 to 9 do
    WriteAt(44, (Idx9 + 4), 'C-F'+LongStr(Num10));
  WriteAt(44, 14, 'C-F0');
  MainFlag18Value := DialFlag19Value;
  for Idx9 := 1 to 10 do
    WriteAt(49, (Idx9 + 4), copy(PString(@InfoBuf4Buffer[Idx9].f)^, 1, 31));
  MainFlag18Value := InfoFlag14Value;
  for Idx9 := 1 to 9 do
    WriteAt(31, (Idx9 + 15), 'F'+LongStr(Num10));
  WriteAt(31, 25, 'F0');
  for Idx9 := 1 to 9 do
    WriteAt(55, (Idx9 + 15), 'S-F'+LongStr(Num10));
  WriteAt(55, 25, 'S-F0');
  MainFlag18Value := DialFlag19Value;
  for Idx9 := 17 to 26 do
    WriteAt(34, (Idx9 - 1), PString(@DialBuf4Buffer[Idx9].f)^);
  for Idx9 := 39 to 48 do
    WriteAt(60, (Idx9 - 23), PString(@DialBuf4Buffer[Idx9].f)^);
  if (DialFlag15Value<>7) then
  begin
    ScanMenuFmt(500);
    ScanWinPick;
    ShowDialogsConfiguration;
  end
  else
  begin
    if GetMouseDrv then
      Idx10 := GetMouseDrv2;
    Idx10 := 0;
    LastKeyIndex := 0;
Branch:
    repeat
      if ((KeyReady=0) and (not GetMouseDrv)) then
      begin
        RunTaskEnv2;
        goto Branch;
      end;
      if GetMouseDrv then
      begin
        LastKeyIndex := GetMouseDrv2;
        if (word(LastKeyIndex)=60928) then
          LastKeyIndex := 27
        else
        begin
          Idx9 := MouseCol;
          ConfNum8Index := MouseRow;
          if ((Idx9<>80) or (ConfNum8Index<>25)) then
          begin
            if ((Num10<=14) and (ConfNum8Word<=25)) then
              Idx10 := (LetterScansBuffer[ConfNum8Index] + 256)
            else
            begin
              if ((Num10>=15) and ((Num10<=29) and ((ConfNum8Word>=5) and (ConfNum8Word<=14)))) then
                Idx10 := ((ConfNum8Index + 360) - 5)
              else
              begin
                if ((Num10>=15) and ((Num10<=29) and ((ConfNum8Word>=16) and (ConfNum8Word<=25)))) then
                  Idx10 := ((ConfNum8Index + 376) - 16)
                else
                begin
                  if ((Num10>=44) and ((Num10<=80) and ((ConfNum8Word>=5) and (ConfNum8Word<=14)))) then
                    Idx10 := ((ConfNum8Index + 350) - 5)
                  else
                  begin
                    if ((Num10>=31) and ((Num10<=54) and ((ConfNum8Word>=16) and (ConfNum8Word<=25)))) then
                      Idx10 := ((ConfNum8Index + 315) - 16)
                    else
                    begin
                      if ((Num10>=55) and ((Num10<=80) and ((ConfNum8Word>=16) and (ConfNum8Word<=25)))) then
                        Idx10 := ((ConfNum8Index + 340) - 16)
                      else
                      begin
                        if ((Num10>=31) and ((Num10<=43) and ((ConfNum8Word>=5) and (ConfNum8Word<=14)))) then
                        begin
                          DialFlag4Value := 1;
                          Idx10 := ((ConfNum8Index + 350) - 5);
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
    until ((Idx10<>0) or ((KeyReady<>0) or (LastKeyIndex=27)));
  end;
  CloseWindow;
  DialNum2Value := 1;
  ShowDialogsMenu := Idx10;
end;
{ Get dialogs. }
function GetDialogs2(Arg: byte): boolean;
begin
  if (Arg<=9) then
  begin
    GetDialogs2 := true;
    case Arg of
      4..6:
        GetDialogs2 := false;
    end;
  end
  else
  begin
    GetDialogs2 := false;
    if (DialFlag29Buffer[Arg].f<>0) then
      GetDialogs2 := true;
  end;
end;
{ Run dialogs. }
function RunDialogs(Arg7: TStr79; Arg8: TStr79; Arg3: longint; Arg: byte): boolean;
var Temp38: file;
  Temp39: file;
  Idx11: integer;
  Num11: word absolute Idx11;
  Num12: word;
  Idx12: integer absolute Num12;
  Num13: word;
  Idx13: integer absolute Num13;
  Addr3: pointer;
  Num14: word;
  Idx14: integer absolute Num14;
  Total4: longint;
  ParamView2: TDataView absolute Arg8;
  Temp40: TDataView absolute Arg7;
  { Window for Copying. }
  procedure DialogsReadBlockFile2(Temp41: string);
  var Temp42: TDataView absolute Temp41;
  begin
    close(Temp38);
    reset(Temp39, 128);
    setftime(Temp39, DialLong2Count);
    close(Temp39);
    setfattr(Temp38, Idx11);
    if (LastKeyIndex=27) then
      erase(Temp39)
    else
      setfattr(Temp39, Idx11);
    UINum17Index := ioresult;
    if (Temp42.Val<>0) then
      ShowErrorMessage(Temp41, 1);
  end;
begin
  RunDialogs := false;
  if ((ParamView2.Val2<>92) and (ParamView2.Val3<>58)) then
    ParamView2.Temp2 := FileFlag12Text+Arg8;
  if (Arg<>0) then
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 12, HelpFlag2Value, HelpFlag2Value, 3, 0, HelpFlag3Value,
  ' Copying ');
  if (maxavail>57344) then
    Num14 := 57344
  else
  begin
    if (maxavail>=8192) then
      Idx14 := ((maxavail div 8192) * 8192)
    else
    begin
      ShowErrorMessage('Not enough memory for copybuffer', 1);
      LastKeyIndex := 27;
      exit;
    end;
  end;
  Temp40.Temp2 := fexpand(Arg7);
  ParamView2.Temp2 := fexpand(Arg8);
  MainFlag18Value := HelpFlag2Value;
  WriteAt(2, 2, 'From   : '+PadRight(copy(Arg7, 1, 60), 60));
  WriteAt(2, 3, 'Info   : '+RepeatChar(32, 55));
  WriteAt(2, 4, 'To     : '+PadRight(copy(Arg8, 1, 60), 60));
  WriteAt(2, 5, 'Info   : '+RepeatChar(32, 55));
  WriteAt(2, 7, 'Buffer : '+LongStr(Num14)+'   ');
  WriteAt(2, 8, 'Copy   :           ');
  WriteAt(25, 8, RepeatChar(176, 50));
  WriteAt(2, 9, 'Kb/Sec :      ');
  WriteAt(17, 10, '(Press W to toggle wait after file on networks)');
  findfirst(Arg7, 63, SearchRec(ConfBuf11View));                        { Start the directory search. }
  if (DosStatus<>0) then
    ShowErrorMessage(FormatDialogsError(DosStatus), 1)
  else
  begin
    Arg3 := HelpLong2Count;
    unpacktime(DialLong2Count, DateTime(EmsiNum3View));
    WriteAt(11, 3, PadRight(LongStr(HelpLong2Count)+' bytes', 16)+'  '+ZeroPad(EmsiNum4Word, 2)+DialFlag22Text+PString(
  @MonthAbbrevBuffer[HostNum3Index].f)^+
  DialFlag22Text+LongStr(EmsiNum3Word)+'  '+GetMenuFmt2(EmsiNum5Index, EmsiNum6Index, EmsiNum7Index));
    ColourRect(11, 2, 75, 6, HelpFlag3Value);
    assign(Temp38, Arg7);
    getfattr(Temp38, Num11);
    setfattr(Temp38, 32);
    reset(Temp38, 1);
    if (ioresult<>0) then
    begin
      setfattr(Temp38, Idx11);
      ShowErrorMessage('Could not open file', 1);
    end
    else
    begin
      if (DialFlag35Value=0) then
      begin
        findfirst(Arg8, 63, SearchRec(ConfBuf11View));
        if (DosStatus=0) then
        begin
          unpacktime(DialLong2Count, DateTime(EmsiNum3View));
          WriteColourAt(11, 5, (HelpFlag3Value or 128), PadRight(LongStr(HelpLong2Count)+' bytes', 16)+'  '+ZeroPad(
  EmsiNum4Word, 2)+DialFlag22Text+PString(
  @MonthAbbrevBuffer[HostNum3Index].f)^+DialFlag22Text+LongStr(EmsiNum3Word)+'  '+GetMenuFmt2(EmsiNum5Index, EmsiNum6Index,
  EmsiNum7Index));
          ConfFlag48Value := ShowDialogs2(Arg8+' exists', 'Overwrite', 'Overwrite all', 'Skip', 0, 1);
          if (ConfFlag48Value=0) then
          begin
            LastKeyIndex := 27;
            exit;
          end
          else
          begin
            if (ConfFlag48Value=2) then
              DialFlag35Value := 1
            else
            begin
              if (ConfFlag48Value=3) then
              begin
                LastKeyIndex := 0;
                exit;
              end;
            end;
          end;
        end;
      end;
      assign(Temp39, Arg8);
      rewrite(Temp39, 1);
      if (ioresult<>0) then
      begin
        setfattr(Temp38, Idx11);
        ShowErrorMessage('Could not write to file', 1);
      end
      else
      begin
        getmem(Addr3, Idx14);                                           { Allocate the work area. }
        HostNum2Count := 0;
        DialLongCount := 0;
        StartClock(8);
        LastKeyIndex := 0;
        if (Arg3>0) then
        begin
          repeat
            blockread(Temp38, POctet(Addr3)^, 57344, Num12);
            if (ioresult<>0) then
            begin
              DialogsReadBlockFile2('Error reading from file');
              freemem(Addr3, Idx14);
              exit;
            end;
            blockwrite(Temp39, POctet(Addr3)^, Idx12, Num13);
            if (ioresult<>0) then
            begin
              DialogsReadBlockFile2('Error writing to file');
              freemem(Addr3, Idx14);
              exit;
            end;
            inc(HostNum2Count, Num13);
            WriteColourAt(11, 8, HelpFlag3Value, LongStr(HostNum2Count));
            if (ElapsedSecs(8)>0) then
              WriteAt(11, 9, LongStr(((HostNum2Count div 1024) div ElapsedSecs(8)))+'   ');
            if (Arg3=0) then
              Arg3 := 1;
            PhonLong17Count := ((((HostNum2Count * 100) div Arg3) * 50) div 100);
            if (PhonLong17Count<0) then
              PhonLong17Count := 0;
            if (PhonLong17Count>50) then
              PhonLong17Count := 50;
            if (DialLongCount<>PhonLong17Count) then
              WriteColourAt(25, 8, HelpFlag2Value, RepeatChar(219, PhonLong17Value));
            DialLongCount := PhonLong17Count;
            if (KeyReady<>0) then
              LastKeyIndex := ReadKeyCode;
            if (GetWinPick10(LastKeyIndex)=87) then
              DialFlag36Flag := (DialFlag36Value=0);
          until ((Idx12=0) or ((Idx13<>Idx12) or (LastKeyIndex=27)));
          if (Idx13<>Idx12) then
          begin
            ShowErrorMessage('Out of diskspace', 1);
            LastKeyIndex := 27;
          end;
        end;
        DialogsReadBlockFile2('');
        freemem(Addr3, Idx14);                                          { Return the work area to the heap. }
        if (LastKeyIndex<>27) then
        begin
          RunDialogs := true;
          if (DialFlag36Value<>0) then
          begin
            ShowTermUtil('Relaxing   ');
            Total4 := (Arg3 div 100000);
            if (Total4<1) then
              Total4 := 1
            else
            begin
              if (Total4>12) then
                Total4 := 12;
            end;
            StartClock(8);
            while ((ElapsedSecs(8)<Total4) and (KeyReady=0)) do
              WriteAt(12, 2, NumberField((Total4 - ElapsedSecs(8)), 2));
            if (KeyReady<>0) then
              LastKeyIndex := ReadKeyCode;
            CloseWindow;
          end;
        end;
      end;
    end;
  end;
end;
end.
