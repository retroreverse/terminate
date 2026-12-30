{ General services: file copy. }
{$G+,A+}
unit Dialogs;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, TermScr, Zones, CounCode, DosUti31, TermKeys, TermEmul, ReadRese,
  ClosRe10, ConnStri, DosUti24, AnceOf, DosUti26, ColoSele, DosUti28, TermMain, WritRese, SoundQ, DosUti27, TimeSlic,
  MousAsse, StriMess, StriHelp, OpCrt;
type
  TItem = record v: Byte; x: array[1..38] of Byte end;
  TItems = array[0..1665] of TItem;
  TItems2 = array[0..32499] of Word;
  TFields = record x: array[1..227] of Byte; v: Word end;
  TItems3 = array[0..16249] of Pointer;
  PFields = ^TFields;
  TFields2 = record x: array[1..1] of Byte; v: Byte end;
  TItem2 = record v: Byte; x: array[1..63] of Byte end;
  TItems4 = array[0..1014] of TItem2;
  TItems5 = array[0..1014] of TStr63;
  TItem3 = record v: Byte; x: array[1..55] of Byte end;
  TItems6 = array[0..1159] of TItem3;
  TItem4 = record v: Byte; x: array[1..132] of Byte end;
  TItems7 = array[0..487] of TItem4;
  TItems8 = array[0..487] of TStr132;
  PByte = ^Byte;
  TItems9 = array[0..1159] of TStr55;
  TFields3 = record x: array[1..26] of Byte; v: Longint end;
  TItem5 = record v: Byte; x: array[1..220] of Byte end;
  TItems10 = array[0..293] of TItem5;
  TItems11 = array[0..293] of TStr220;
  TItems12 = array[0..983] of TStr65;
  TItems13 = array[0..1584] of TStr40;
  TItems14 = array[0..3094] of TStr20;
  TItems15 = array[0..64999] of Byte;
  TItem6 = record v: Byte; x: array[1..262] of Byte end;
  TItems16 = array[0..246] of TItem6;
  TFields4 = record x: array[1..2] of Byte; v: Byte end;
  TItems17 = array[0..16249] of TStr3;
  TItems18 = array[0..6499] of TStr9;
  TFields5 = record x: array[1..2] of Byte; v: Word end;
  TFields6 = record x: array[1..4] of Byte; v: Byte end;
  TFields7 = record x: array[1..4] of Byte; v: Word end;
var
  PbSeArea127Value: Byte absolute PbSeArea127;
  DialArea27Value: Byte absolute DialArea27;
  DialArea35View: TStr20 absolute DialArea35;
  DialArea37View: TStr20 absolute DialArea37;
  DialArea47View: TStr20 absolute DialArea47;
  DialArea51View: TStr20 absolute DialArea51;
  DialArea52View: TStr20 absolute DialArea52;
  WritArea38Index: Integer absolute WritArea38;
  ScrArea44Word: Word absolute ScrArea44;
  WritArea127Word: Word absolute WritArea127;
  ScrArea44View: TByteArray20 absolute ScrArea44;
  MainArea6Value: Byte absolute MainArea6;
  OpCrArea16Word: Word absolute OpCrArea16;
  WritArea64Value: Byte absolute WritArea64;
  ConnArea2Value: Byte absolute ConnArea2;
  DownArea18Value: Byte absolute DownArea18;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea15Ptr: Pointer absolute WritArea15;
  PhonArea18Text: String absolute PhonArea18;
  LogCArea2Text: String absolute LogCArea2;
  LogCArea20View: TFile absolute LogCArea20;
  PhonArea3Ptr: Pointer absolute PhonArea3;
  DialArea2Value: Byte absolute DialArea2;
  AllCharsView: TSet32 absolute AllChars;
  PbSeArea21Value: Byte absolute PbSeArea21;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  DosStatus: Word absolute DosError;                              { DOS result code }
  KeysArea30Text: String absolute KeysArea30;
  WritArea75Value: Byte absolute WritArea75;
  MainArea8Word: Word absolute MainArea8;
  WritArea41Value: Byte absolute WritArea41;
  SetuArea10Ptr: Pointer absolute SetuArea10;
  BaudRatesPtr: Pointer absolute BaudRates;
  ScrArea18Value: Byte absolute ScrArea18;
  DownArea4Value: Byte absolute DownArea4;
  DownArea21Value: Byte absolute DownArea21;
  MouseKeysValue: Byte absolute MouseKeys;
  ClosArea127Text: String absolute ClosArea127;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  TimeArea14View: TByteArray12 absolute TimeArea14;
  DialArea25Text: String absolute DialArea25;
  WritArea41Ptr: Pointer absolute WritArea41;
  WritArea43Ptr: Pointer absolute WritArea43;
  WritArea42Ptr: Pointer absolute WritArea42;
  WritArea42Value: Byte absolute WritArea42;
  DialArea6Flag: Boolean absolute DialArea6;
  SetuArea9Index: Integer absolute SetuArea9;
  WritArea8Flag: Boolean absolute WritArea8;
  DialArea28View: TItems absolute DialArea28;
  DialArea10View: TItems2 absolute DialArea10;
  PbFiArea8View: TItems3 absolute PbFiArea8;
  PhonArea36View3: TItems4 absolute PhonArea36;
  PhonArea36View: TItems5 absolute PhonArea36;
  DialArea23View: TItems6 absolute DialArea23;
  DialArea9View: TItems7 absolute DialArea9;
  DialArea9View2: TItems8 absolute DialArea9;
  ModeArea46View: TItems9 absolute ModeArea46;
  CostArea46View2: TItems10 absolute CostArea46;
  CostArea46View: TItems11 absolute CostArea46;
  WritArea99View2: TItems12 absolute WritArea99;
  WritArea126View: TItems13 absolute WritArea126;
  WritArea123View: TItems14 absolute WritArea123;
  LetterScansView: TItems15 absolute LetterScans;
  DialArea26View: TItems16 absolute DialArea26;
  MonthAbbrevView: TItems17 absolute MonthAbbrev;
  MonthNamesView: TItems18 absolute MonthNames;
function DialogsGetDialogs10: TStr30;
procedure SetDialogsPassword(var Arg);
function ReportDialogsEditor(Arg: String): Byte;
function ReportDialogsList(Arg2: String; Arg: Byte): Byte;
procedure DialogsUpdateDialogs11;
procedure DialogsUpdateDialogs12;
procedure DialogsCallDos;
procedure DialogsCallDos3;
procedure DialogsUpdateSetup(Arg: Byte);
procedure DialogsUpdateDialogs13;
procedure ReportDialogs;
procedure ReportDialogsCarrier(Arg: Longint);
procedure DialogsUpdateCarrier2(Arg: Byte);
function DialogsGetDialogs11(Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
function DialogsGetDialogs12(Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
function DialogsGetDialogs13(Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
function DialogsGetDialogs14(Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg:
  Byte): Byte;
function DialogsGetDialogs15(Arg8: TStr80; Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2:
  Byte; Arg: Byte): Byte;
function DialogsGetDialogs16(Arg9: TStr80; Arg8: TStr80; Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3:
  TStr80; Arg2: Byte; Arg: Byte): Byte;
function DialogsGetDialogs17(Arg10: TStr80; Arg9: TStr80; Arg8: TStr80; Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5:
  TStr80; Arg3: TStr80; Arg2: Byte; Arg:
Byte): Byte;
function DialogsGetDialogs18(Arg11: TStr80; Arg12: TStr80; Arg13: TStr80; Arg10: TStr80; Arg9: TStr80; Arg8: TStr80;
  Arg7: TStr80; Arg6: TStr80; Arg4:
TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
procedure DialogsAssignFile(Arg2: String; Arg: Byte);
procedure DialogsUpdateCarrier3(Arg3: Byte; Arg2: Byte; Arg: Byte);
function DialogsAssignFile2(Arg: Byte): Byte;
procedure DialogsSetClose5;
function DialogsGetTerminal(Arg2: Byte; Arg: Byte): TStr60;
function GetDialogsProtocol(Arg: Byte): String;
function DialogsGetDialogs19(Arg: TStr40): String;
procedure DialogsUpdateDialogs14;
function DialogsGetDialogs20(Arg: Byte): Byte;
procedure ShowDialogsDevice(Arg3: Byte; var Arg);
function FormatDialogsError(Arg: Word): TStr40;
procedure DialogsReadBlockFile;
function DialogsAllocBufferPassword(var Arg3; Arg2: Word; Arg: Byte): Byte;
procedure DialogsUpdateString;
procedure DialogsWriteBlock;
procedure DialogsReadBlock2;
procedure DialogsUpdateMenu;
procedure DrawDialogsCall(Arg: TStr40);
function DialogsGetMouse: Word;
function DialogsGetDialogs21(Arg: Byte): Byte;
function DialogsGetDialogs22(Arg14: TStr79; Arg15: TStr79; Arg2: Longint; Arg: Byte): Byte;
function DialogsGetDialogs23(Arg: Word): TStr20;
procedure UpdateDigits(var Arg3; Arg: TStr40);
procedure DialogsUpdateDialogs15;
procedure UpdateBuffer;
procedure DialogsUpdateDialogs16;
implementation

{$F+}
function DialogsGetDialogs10: TStr30;
var
  Dispatch7: TStr31;
  Value: Byte absolute Dispatch7;
  Temp: TStr30 absolute Dispatch7;
begin
  Randomize;
  Value := 0;
  for WritArea38 := 1 to DialArea24 do
  begin
    FidoArea4 := 0;
    while not (FidoArea4 in [48, 49, 97..122]) do
    begin
      FidoArea4 := Random(256);
    end;
    Temp := Dispatch7+Chr(FidoArea4);
  end;
  DialogsGetDialogs10 := Dispatch7;
end;

{$F+}
procedure SetDialogsPassword(var Arg);
begin
  if (DialArea24 <> 0) and (Byte(Arg) = 0) then
  begin
    TermKeysUpdateTermKeys9('Generating password', 10, 0);
    TStr30(Arg) := DialogsGetDialogs10;
  end;
end;

{$F+}
function ReportDialogsEditor(Arg: String): Byte;
begin
  ReportDialogsEditor := 0;
  if PbSeArea127Value = 0 then
  begin
    TermKeysUpdateTermKeys8('No editor defined, (Alt-O,F)', 1);
  end
  else if RunExternalProgram('', PbSeArea127+' '+Arg, 0, 0, 1) <> 0 then
  begin
    ReportDialogsEditor := 1;
  end;
end;

{$F+}
function ReportDialogsList(Arg2: String; Arg: Byte): Byte;
begin
  ReportDialogsList := 0;
  if DialArea27Value = 0 then
  begin
    TermKeysUpdateTermKeys8('No viewer defined, (Alt-O,F)', 1);
  end
  else if Pos('@LIST', StriHelpGetStriHelp12(DialArea27)) <> 0 then
  begin
    ReportDialogsList := ReadReseGetReadRese2(StriMessGetStriMess13(Arg2, [1], 33), Arg, 0, 0);
  end
  else if RunExternalProgram('', DialArea27+' '+Arg2, 0, 0, 1) <> 0 then
  begin
    ReportDialogsList := 1;
  end;
end;

{$F+}
procedure DialogsUpdateDialogs11;
begin
  DialArea29 := '*';
  DialArea30 := '-';
  DialArea31 := '+';
  DialArea32 := '.';
  DialArea33 := '/';
  DialArea34 := #13;
  DialArea35View := #9;
  DialArea36 := #127;
  DialArea37View := #8;
  DialArea38 := '0';
  DialArea39 := '1';
  DialArea40 := '2';
  DialArea41 := '3';
  DialArea42 := '4';
  DialArea43 := '5';
  DialArea44 := '6';
  DialArea45 := '7';
  DialArea46 := '8';
  DialArea47View := '9';
  DialArea48 := #27'[A';
  DialArea49 := #27'[B';
  DialArea50 := #27'[D';
  DialArea51View := #27'[C';
  DialArea52View := #127;
  DialArea53 := #27'[A';
  DialArea54 := #27'[B';
  DialArea55 := #27'[D';
  DialArea56 := #27'[C';
  DialArea57 := #13;
end;

{$F+}
procedure DialogsUpdateDialogs12;
begin
  { Allow for the width of the current screen. }
  if (KeysArea24 in [10, 11]) or (DialArea28View[DownArea29].v = 0) and (ScreenCols <= 80) then
  begin
    WritArea61 := 0;
  end
  else
  begin
    WritArea61 := (ScreenCols - 80) shr 1;
  end;
end;

{$F+}
procedure DialogsCallDos;
begin
  if MousArea8 <> 0 then
  begin
    MousAsseUpdateMousAsse;
    MousAsseUpdateMousAsse5;
  end;
  if DownArea26 <> 0 then
  begin
    EmulArea21 := ScreenRows - 1;                                     { Allow for the current screen height. }
  end
  else
  begin
    EmulArea21 := ScreenRows;
  end;
  EmulArea22 := ScreenCols;
  if ColoArea >= 2 then
  begin
    case HostArea25 of
      1:
        begin
          if ScreenRows <> 25 then                                    { Allow for the current screen height. }
          begin
            ColoSeleUpdateColoSele4;
          end;
        end;
      2:
        begin
          if ScreenRows <> 30 then
          begin
            ColoSeleUpdateColoSele5;
          end;
        end;
      3:
        begin
          if not (ScreenRows in [43, 50]) then                        { Allow for the current screen height. }
          begin
            ColoSeleUpdateColoSele6;
          end;
        end;
      4:
        begin
          ClosArea72 := 0;
          for WritArea38Index := 1 to 4 do
          begin
            if DialArea10View[WritArea38] <> 0 then
            begin
              ClosArea72 := 1;
            end;
          end;
          if ClosArea72 <> 0 then
          begin
            ScrArea44Word := DialArea11;
            DialArea58 := DialArea12;
            DialArea59 := DialArea13;
            WritArea127Word := DialArea14;
            Intr(16, Registers(ScrArea44View));                       { Call the Video BIOS. }
            ColoSeleUpdateColoSele3;
          end;
        end;
    end;
  end;
  if MainArea6Value = 0 then
  begin
    DialogsUpdateDialogs13;
    TermKeysUpdateTermKeys12;
    DialogsUpdateDialogs12;
    if MousArea8 <> 0 then
    begin
      MousAsseUpdateMousAsse;
      MousAsseUpdateMousAsse8;
      MousAsseUpdateMousAsse4;
      MousAsseUpdateMousAsse15(1, 1, ScreenCols, ScreenRows);
    end;
  end;
  if HostArea27 <> 0 then
  begin
    ColoSeleUpdateColoSele39(1);
  end;
end;

{$F+}
procedure DialogsCallDos3;
begin
  if ColoArea >= 2 then
  begin
    case HostArea25 of
      1:
        begin
          if ScreenRows <> 25 then                                    { Allow for the current screen height. }
          begin
            ColoSeleUpdateColoSele4;
          end;
        end;
      2:
        begin
          if ScreenRows <> 30 then
          begin
            ColoSeleUpdateColoSele5;
          end;
        end;
      3:
        begin
          if not (ScreenRows in [43, 50]) then                        { Allow for the current screen height. }
          begin
            ColoSeleUpdateColoSele6;
          end;
        end;
      4:
        begin
          ClosArea72 := 0;
          for WritArea38Index := 9 to 12 do
          begin
            if DialArea10View[WritArea38] <> 0 then
            begin
              ClosArea72 := 1;
            end;
          end;
          if ClosArea72 <> 0 then
          begin
            ScrArea44Word := DialArea15;
            DialArea58 := DialArea16;
            DialArea59 := DialArea17;
            WritArea127Word := DialArea18;
            Intr(16, Registers(ScrArea44View));                       { Call the Video BIOS. }
            ColoSeleUpdateColoSele3;
          end;
        end;
    end;
  end;
  if HostArea27 <> 0 then
  begin
    ColoSeleUpdateColoSele39(0);
  end;
end;

{$F+}
procedure DialogsUpdateSetup(Arg: Byte);
var
  Value2: TByteArray1;
begin
  if (SetuArea71 <> 0) and (MousArea8 <> 0) then
  begin
    MousAsseUpdateMousAsse;
    MousAsseUpdateMousAsse5;
  end;
  if DownArea26 <> 0 then
  begin
    EmulArea21 := ScreenRows - 1;                                     { Allow for the current screen height. }
  end
  else
  begin
    EmulArea21 := ScreenRows;
  end;
  EmulArea22 := ScreenCols;
  if Arg <> 0 then
  begin
    ClosArea72 := 0;
    for WritArea38Index := 13 to 16 do
    begin
      if DialArea10View[WritArea38] <> 0 then
      begin
        ClosArea72 := 1;
      end;
    end;
    if ClosArea72 <> 0 then
    begin
      ScrArea44Word := DialArea19;
      DialArea58 := DialArea20;
      DialArea59 := DialArea21;
      WritArea127Word := DialArea22;
      Intr(16, Registers(ScrArea44View));                             { Call the Video BIOS. }
      ColoSeleUpdateColoSele3;
    end
    else
    begin
      TermKeysUpdateTermKeys8('132 columns not defined in setup', 1);
    end;
  end
  else
  begin
    ColoSeleUpdateColoSele4;
  end;
  DialogsUpdateDialogs13;
  DialogsUpdateDialogs12;
  if (SetuArea71 <> 0) and (MousArea8 <> 0) then
  begin
    MousAsseUpdateMousAsse;
    MousAsseUpdateMousAsse8;
    MousAsseUpdateMousAsse4;
    MousAsseUpdateMousAsse15(1, 1, ScreenCols, ScreenRows);
  end;
  TermKeysUpdateTermKeys12;
  if HostArea27 <> 0 then
  begin
    ColoSeleUpdateColoSele39(0);
  end;
end;

{$F+}
procedure DialogsUpdateDialogs13;
begin
  if DownArea26 <> 0 then
  begin
    TermEmulUpdateTermEmul45(ScreenCols, ScreenRows - 1);
    OpCrArea16Word := (ScreenRows - 2) shl 8 + ScreenCols - 1;        { Allow for the width of the current screen. }
  end
  else
  begin
    TermEmulUpdateTermEmul45(ScreenCols, ScreenRows);
    OpCrArea16Word := (ScreenRows - 1) shl 8 + ScreenCols - 1;
    ColoSeleUpdateColoSele12(1, ScreenRows, ScreenCols, ScreenRows, KeysArea10, 32);
  end;
  WritArea64Value := 0;
  if SetuArea71 <> 0 then
  begin
    UpdateMousAsse;
  end;
  MousAsseUpdateMousAsse3;
end;

{$F+}
procedure ReportDialogs;
begin
  DosUti26UpdateDosUti264(0);
  WritArea25 := 0;
  EmulArea5 := 0;
  WritArea9 := 0;
  DownArea26 := DialArea7;
  if DialArea7 <> 0 then
  begin
    DialogsUpdateDialogs13;
    WritReseGetWritRese4(ConnArea14, ConnArea15);
  end;
  WritReseUpdateWritRese2(1);
  DownArea29 := WritArea62;
  TermKeysUpdateTermKeys15(DownArea29);
  TermKeysUpdateTermKeys12;
  if SetuArea71 <> 0 then
  begin
    UpdateMousAsse;
  end;
  TermKeysUpdateTermKeys9('Doorway mode is OFF', 7, 1);
end;

{$F+}
procedure ReportDialogsCarrier(Arg: Longint);
var
  Num: Longint;
begin
  if WritArea25 <> 0 then
  begin
    ReportDialogs;
  end;
  if Arg=0 then
  begin
    Num := DosUti28GetDosUti28(1);
  end
  else
  begin
    Num := Arg;
  end;
  if FileArea45 <> 0 then
  begin
    UpdateTransfer(3);
  end;
  if (SendArea <> 65535) and (Num>60) then
  begin
    Inc(PFields(PbFiArea8View[SendArea])^.v);
  end;
  TermKeysUpdateTime(1, Num);
  DownArea30 := SetuArea30;
  DownArea31 := SetuArea32;
  DownArea16 := 0;
  WritArea24 := 0;
  WritArea28 := 0;
  WritArea29 := 0;
  DownArea17 := 0;
  DownArea14 := 0;
  SessArea := 0;
  DosUArea29 := 0;
  DownArea25 := DownArea49;
  ConnArea17 := ModeArea8;
  FileArea51 := SetuArea82;
  ConnArea2Value := 0;
  DosUArea28 := 0;
  DownArea18Value := 0;
  if DownArea11 <> 0 then
  begin
    TermKeysUpdateTermKeys8('Carrier lost, chat session disabled', 1);
    TermScrUpdateAbort(0);
  end;
  if WritArea26 <> 0 then
  begin
    { Finish the output line. }
    WriteLn(KeysArea39, #13#10+ClearStriMess(WritArea104, 79)+#13#10);
    KeysArea22 := IOResult;
    Close(KeysArea39);
    KeysArea22 := IOResult;
    WritArea26 := 0;
    TermKeysUpdateTermKeys8('Capture file closed', 1);
  end;
  DosUti28ReadTimeDosUti28(1);
  if SetuArea46 <> 0 then
  begin
    LastKey := 65264;                                                 { Check the keyboard input. }
  end
  else
  begin
    LastKey := 0;
  end;
end;

{$F+}
procedure DialogsUpdateCarrier2(Arg: Byte);
var
  Value2: TByteArray1;
begin
  if WritArea25 <> 0 then
  begin
    ReportDialogs;
  end;
  if ModeArea58 <> 0 then
  begin
    DosUti24UpdateDosUti2420(WritArea15Ptr, 0);
    UpdateDosUti28(ModeArea58);
    DosUti24UpdateDosUti2420(WritArea15Ptr, 1);
    DosUti24UpdateDosUti2421(WritArea15Ptr, 1);
  end
  else
  begin
    WritReseUpdateDial(ModeArea59, 0);
  end;
  ConnArea18 := 0;
  DosUti28ReadTimeDosUti28(6);
  while (DosUti24GetDosUti249(WritArea15) <> 0) and ((DosUti28GetDosUti28(6)<5) and (KeyReady = 0) or (
  DosUti28GetDosUti28(6)<2)) do
  begin
    TimeSlicUpdateTimeSlic;
  end;
  if DosUti24GetDosUti249(WritArea15) <> 0 then
  begin
    TermKeysUpdateTermKeys8('Carrier still high, could not hangup', 1);
  end
  else
  begin
    DosUti28ReadTimeDosUti28(6);
    while (GetWritRese(FileArea50) <> 0) and (DosUti28GetDosUti28(6)<5) do
    begin
      TimeSlicUpdateTimeSlic;
    end;
    DosUti24UpdateDosUti2412(WritArea15);
  end;
  if Arg = 0 then
  begin
    ReportDialogsCarrier(0);
  end;
end;

{$F+}
function DialogsGetDialogs11(Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
var
  Value3: Byte;
  Temp2: TByteArray3;
  Value4: Byte;
  Num2: Word absolute Temp2;
  Value5: Byte absolute Arg3;
begin
  Arg3 := ' '+Arg3+' ';
  if Arg <> 0 then
  begin
    Value3 := 1;
  end
  else
  begin
    Value3 := 2;
  end;
  ColoSeleUpdateColoSele30;
  if PbSeArea6 = 0 then
  begin
    Value4 := ScreenRows shr 1;                                       { Allow for the current screen height. }
  end
  else
  begin
    Value4 := PbSeArea6 + 2;
  end;
  WriteMemory(CentreCol - Value5 shr 1 - 3, Value4 - 2, CentreCol + Value5 shr 1 + 3, Value4 + 3, CostArea20, CostArea20,
  0, 1, HostArea15, '');
  WriteMemory(CentreCol - Value5 shr 1 - 2, Value4 - 1, CentreCol + Value5 shr 1 + 2, Value4 + 2, CostArea20, CostArea21,
  1, 0, HostArea15, Arg3);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Yes');
  ColoSeleUpdateColoSele14(2, 2, 'No');
  CostArea9 := 89;
  ModeArea27 := 78;
  Num2 := DosUti26ClearDosUti26(1, 2, Value3, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num2 = 27 then
  begin
    DialogsGetDialogs11 := Arg2;
  end
  else if Value3 = 1 then
  begin
    DialogsGetDialogs11 := 1;
  end
  else
  begin
    DialogsGetDialogs11 := 0;
  end;
end;

{$F+}
function DialogsGetDialogs12(Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
var
  Value6: Byte;
  Temp3: TByteArray3;
  vFAw: Word absolute Temp3;
  Value7: Byte absolute Arg4;
begin
  Value6 := Arg;
  Arg4 := ' '+Arg4+' ';
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - Value7 shr 1 - 3, ScreenRows shr 1 - 3, CentreCol + Value7 shr 1 + 3, ScreenRows shr 1 + 2,
  CostArea20, CostArea20, 0,
1, HostArea15, '');
  WriteMemory(CentreCol - Value7 shr 1 - 2, ScreenRows shr 1 - 2, CentreCol + Value7 shr 1 + 2, ScreenRows shr 1 + 1,
  CostArea20, CostArea21, 1,
0, HostArea15, Arg4);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele17(2, 1, Arg5);
  ColoSeleUpdateColoSele17(2, 2, Arg3);
  vFAw := DosUti26ClearDosUti26(1, 2, Value6, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if vFAw = 27 then
  begin
    DialogsGetDialogs12 := Arg2;
  end
  else
  begin
    DialogsGetDialogs12 := Value6;
  end;
end;

{$F+}
function DialogsGetDialogs13(Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
var
  Value8: Byte;
  Temp4: TByteArray3;
  Num3: Word absolute Temp4;
  Value9: Byte absolute Arg6;
begin
  Value8 := Arg;
  Arg6 := ' '+Arg6+' ';
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - Value9 shr 1 - 3, ScreenRows shr 1 - 3, CentreCol + Value9 shr 1 + 3, ScreenRows shr 1 + 3,
  CostArea20, CostArea20, 0,
1, HostArea15, '');
  WriteMemory(CentreCol - Value9 shr 1 - 2, ScreenRows shr 1 - 2, CentreCol + Value9 shr 1 + 2, ScreenRows shr 1 + 2,
  CostArea20, CostArea21, 1,
0, HostArea15, Arg6);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele17(2, 1, Arg4);
  ColoSeleUpdateColoSele17(2, 2, Arg5);
  ColoSeleUpdateColoSele17(2, 3, Arg3);
  Num3 := DosUti26ClearDosUti26(1, 3, Value8, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num3 = 27 then
  begin
    DialogsGetDialogs13 := Arg2;
  end
  else
  begin
    DialogsGetDialogs13 := Value8;
  end;
end;

{$F+}
function DialogsGetDialogs14(Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg:
  Byte): Byte;
var
  Value10: Byte;
  Temp5: TByteArray3;
  Num4: Word absolute Temp5;
  Value11: Byte absolute Arg7;
begin
  Value10 := Arg;
  Arg7 := ' '+Arg7+' ';
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - Value11 shr 1 - 3, ScreenRows shr 1 - 4, CentreCol + Value11 shr 1 + 3, ScreenRows shr 1 + 3,
  CostArea20, CostArea20, 0,
1, HostArea15, '');
  WriteMemory(CentreCol - Value11 shr 1 - 2, ScreenRows shr 1 - 3, CentreCol + Value11 shr 1 + 2, ScreenRows shr 1 + 2,
  CostArea20, CostArea21, 1,
0, HostArea15, Arg7);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele17(2, 1, Arg6);
  ColoSeleUpdateColoSele17(2, 2, Arg4);
  ColoSeleUpdateColoSele17(2, 3, Arg5);
  ColoSeleUpdateColoSele17(2, 4, Arg3);
  Num4 := DosUti26ClearDosUti26(1, 4, Value10, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num4 = 27 then
  begin
    DialogsGetDialogs14 := Arg2;
  end
  else
  begin
    DialogsGetDialogs14 := Value10;
  end;
end;

{$F+}
function DialogsGetDialogs15(Arg8: TStr80; Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3: TStr80; Arg2:
  Byte; Arg: Byte): Byte;
var
  Value12: Byte;
  Temp6: TByteArray3;
  Num5: Word absolute Temp6;
  Value13: Byte absolute Arg8;
begin
  Value12 := Arg;
  Arg8 := ' '+Arg8+' ';
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - Value13 shr 1 - 3, ScreenRows shr 1 - 4, CentreCol + Value13 shr 1 + 3, ScreenRows shr 1 + 4,
  CostArea20, CostArea20, 0,
1, HostArea15, '');
  WriteMemory(CentreCol - Value13 shr 1 - 2, ScreenRows shr 1 - 3, CentreCol + Value13 shr 1 + 2, ScreenRows shr 1 + 3,
  CostArea20, CostArea21, 1,
0, HostArea15, Arg8);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele17(2, 1, Arg7);
  ColoSeleUpdateColoSele17(2, 2, Arg6);
  ColoSeleUpdateColoSele17(2, 3, Arg4);
  ColoSeleUpdateColoSele17(2, 4, Arg5);
  ColoSeleUpdateColoSele17(2, 5, Arg3);
  Num5 := DosUti26ClearDosUti26(1, 5, Value12, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num5 = 27 then
  begin
    DialogsGetDialogs15 := Arg2;
  end
  else
  begin
    DialogsGetDialogs15 := Value12;
  end;
end;

{$F+}
function DialogsGetDialogs16(Arg9: TStr80; Arg8: TStr80; Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5: TStr80; Arg3:
  TStr80; Arg2: Byte; Arg: Byte): Byte;
var
  Value14: Byte;
  Temp7: TByteArray3;
  Num6: Word absolute Temp7;
  Value15: Byte absolute Arg9;
begin
  Value14 := Arg;
  Arg9 := ' '+Arg9+' ';
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - Value15 shr 1 - 3, ScreenRows shr 1 - 5, CentreCol + Value15 shr 1 + 3, ScreenRows shr 1 + 4,
  CostArea20, CostArea20, 0,
1, HostArea15, '');
  WriteMemory(CentreCol - Value15 shr 1 - 2, ScreenRows shr 1 - 4, CentreCol + Value15 shr 1 + 2, ScreenRows shr 1 + 3,
  CostArea20, CostArea21, 1,
0, HostArea15, Arg9);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele17(2, 1, Arg8);
  ColoSeleUpdateColoSele17(2, 2, Arg7);
  ColoSeleUpdateColoSele17(2, 3, Arg6);
  ColoSeleUpdateColoSele17(2, 4, Arg4);
  ColoSeleUpdateColoSele17(2, 5, Arg5);
  ColoSeleUpdateColoSele17(2, 6, Arg3);
  Num6 := DosUti26ClearDosUti26(1, 6, Value14, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num6 = 27 then
  begin
    DialogsGetDialogs16 := Arg2;
  end
  else
  begin
    DialogsGetDialogs16 := Value14;
  end;
end;

{$F+}
function DialogsGetDialogs17(Arg10: TStr80; Arg9: TStr80; Arg8: TStr80; Arg7: TStr80; Arg6: TStr80; Arg4: TStr80; Arg5:
  TStr80; Arg3: TStr80; Arg2: Byte; Arg:
Byte): Byte;
var
  Value16: Byte;
  Temp8: TByteArray3;
  Num7: Word absolute Temp8;
  Value17: Byte absolute Arg10;
begin
  Value16 := Arg;
  Arg10 := ' '+Arg10+' ';
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - Value17 shr 1 - 3, ScreenRows shr 1 - 5, CentreCol + Value17 shr 1 + 3, ScreenRows shr 1 + 5,
  CostArea20, CostArea20, 0,
1, HostArea15, '');
  WriteMemory(CentreCol - Value17 shr 1 - 2, ScreenRows shr 1 - 4, CentreCol + Value17 shr 1 + 2, ScreenRows shr 1 + 4,
  CostArea20, CostArea21, 1,
0, HostArea15, Arg10);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele17(2, 1, Arg9);
  ColoSeleUpdateColoSele17(2, 2, Arg8);
  ColoSeleUpdateColoSele17(2, 3, Arg7);
  ColoSeleUpdateColoSele17(2, 4, Arg6);
  ColoSeleUpdateColoSele17(2, 5, Arg4);
  ColoSeleUpdateColoSele17(2, 6, Arg5);
  ColoSeleUpdateColoSele17(2, 7, Arg3);
  Num7 := DosUti26ClearDosUti26(1, 7, Value16, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num7 = 27 then
  begin
    DialogsGetDialogs17 := Arg2;
  end
  else
  begin
    DialogsGetDialogs17 := Value16;
  end;
end;

{$F+}
function DialogsGetDialogs18(Arg11: TStr80; Arg12: TStr80; Arg13: TStr80; Arg10: TStr80; Arg9: TStr80; Arg8: TStr80;
  Arg7: TStr80; Arg6: TStr80; Arg4:
TStr80; Arg5: TStr80; Arg3: TStr80; Arg2: Byte; Arg: Byte): Byte;
var
  Value18: Byte;
  Temp9: TByteArray3;
  Num8: Word absolute Temp9;
  Value19: Byte absolute Arg11;
begin
  Value18 := Arg;
  Arg11 := ' '+Arg11+' ';
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - Value19 shr 1 - 3, ScreenRows shr 1 - 7, CentreCol + Value19 shr 1 + 3, ScreenRows shr 1 + 6,
  CostArea20, CostArea20, 0,
1, HostArea15, '');
  WriteMemory(CentreCol - Value19 shr 1 - 2, ScreenRows shr 1 - 6, CentreCol + Value19 shr 1 + 2, ScreenRows shr 1 + 5,
  CostArea20, CostArea21, 1,
0, HostArea15, Arg11);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele17(2, 1, Arg12);
  ColoSeleUpdateColoSele17(2, 2, Arg13);
  ColoSeleUpdateColoSele17(2, 3, Arg10);
  ColoSeleUpdateColoSele17(2, 4, Arg9);
  ColoSeleUpdateColoSele17(2, 5, Arg8);
  ColoSeleUpdateColoSele17(2, 6, Arg7);
  ColoSeleUpdateColoSele17(2, 7, Arg6);
  ColoSeleUpdateColoSele17(2, 8, Arg4);
  ColoSeleUpdateColoSele17(2, 9, Arg5);
  ColoSeleUpdateColoSele17(2, 10, Arg3);
  Num8 := DosUti26ClearDosUti26(1, 10, Value18, CostArea23, 1, 0, 0);
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Num8 = 27 then
  begin
    DialogsGetDialogs18 := Arg2;
  end
  else
  begin
    DialogsGetDialogs18 := Value18;
  end;
end;

{$F+}
procedure DialogsAssignFile(Arg2: String; Arg: Byte);
var
  Temp10: Text;
  Temp11: Text;
  TextBuf: String;
  Value20: Byte absolute TextBuf;
  Temp12: TFields2 absolute TextBuf;
  Temp13: TFile absolute Temp10;
  Temp14: TFile absolute Temp11;
  Value21: Byte absolute Arg2;
begin
  if Length(Chr(Arg)) = 0 then
  begin
    Exit;
  end;
  Assign(Temp10, Arg2);                                               { Associate the file with its DOS name. }
  Assign(Temp11, Copy(Arg2, 1, Value21 - 1)+'$');
  Reset(Temp10);
  Rewrite(Temp11);
  while Byte(Eof(Temp10)) = 0 do
  begin
    ReadLn(Temp10, TextBuf);
    if (Value20 <> 0) and (Temp12.v <> Arg) then
    begin
      WriteLn(Temp11, TextBuf);
    end;
  end;
  Close(Temp10);                                                      { Release the file handle. }
  Close(Temp11);
  Erase(Temp13);
  Rename(Temp14, Arg2);
  KeysArea22 := IOResult;
end;

{$F+}
procedure DialogsUpdateCarrier3(Arg3: Byte; Arg2: Byte; Arg: Byte);
var
  Value2: Byte;
begin
  WritReseClearWritRese;
  Value2 := 0;
  if Arg2 <> 0 then
  begin
    Value2 := 1;
  end
  else if DosUti24GetDosUti249(WritArea15) <> 0 then
  begin
    if Arg <> 0 then
    begin
      TermKeysUpdateTermKeys8('Carrier detected, Init string not sent', 1);
    end;
  end
  else
  begin
    Value2 := 1;
  end;
  if Arg3 <> 0 then
  begin
    for WritArea38Index := 1 to 10 do
    begin
      if PhonArea36View3[WritArea38].v <> 0 then
      begin
        WritReseUpdateDial(PhonArea36View[WritArea38], 0);
        UpdateDosUti28(50);
      end;
    end;
  end
  else if Value2 <> 0 then
  begin
    WritReseUpdateDial(PhonArea36View[DialArea23View[FileArea52].v], 0);
  end;
end;

{$F+}
function DialogsAssignFile2(Arg: Byte): Byte;
var
  Num9: TByteArray1;
begin
  DialogsAssignFile2 := 0;
  if StriMessGetStriMess15([58, 92], ScrArea36) <> 0 then
  begin
    Assign(LogCArea20, StriMessGetStriMess38(ScrArea36));             { Associate the file with its DOS name. }
  end
  else
  begin
    Assign(LogCArea20, PhonArea18Text+StriMessGetStriMess38(ScrArea36));
  end;
  Reset(LogCArea20);
  KeysArea22 := IOResult;
  if KeysArea22 = 0 then
  begin
    for WritArea38Index := 1 to 25 do
    begin
      DialArea9View[WritArea38].v := 0;
    end;
    WritArea38 := 0;
    {$I+}while (Byte(Eof(LogCArea20)) = 0) and (WritArea38 < 25) do
    begin
      ReadLn(LogCArea20, LogCArea2Text);                              { Read through the end of the line. }
      if LogCArea2 <> 0 then
      begin
        Inc(WritArea38);
        DialArea9View2[WritArea38] := Copy(LogCArea2Text, 1, ScreenCols);
      end;
    end;
    {$I-}Close(LogCArea20);
    KeysArea22 := IOResult;
    DialogsAssignFile2 := Ord(KeysArea22 = 0);
  end
  else if Arg <> 0 then
  begin
    TermKeysUpdateTermKeys8('Could not load history file: '+FormatDialogsError(KeysArea22), 1);
  end;
end;

{$F+}
procedure DialogsSetClose5;
begin
  if Pos(':', ScrArea36) <> 0 then                                    { Locate the text in the string. }
  begin
    Assign(LogCArea20, StriMessGetStriMess38(ScrArea36));
  end
  else
  begin
    Assign(LogCArea20, PhonArea18Text+StriMessGetStriMess38(ScrArea36));
  end;
  Rewrite(LogCArea20);
  KeysArea22 := IOResult;
  if KeysArea22 = 0 then
  begin
    SetuArea9 := 0;
    for WritArea38Index := 1 to 25 do
    begin
      if DialArea9View[WritArea38].v <> 0 then
      begin
        {$I+}WriteLn(LogCArea20, DialArea9View2[WritArea38]);
        Inc(SetuArea9);
      end;
    end;
    {$I-}Close(LogCArea20);
    if SetuArea9 = 0 then
    begin
      Erase(LogCArea20View);                                          { Remove the file from disk. }
    end;
    KeysArea22 := IOResult;
  end;
end;

{$F+}
function DialogsGetTerminal(Arg2: Byte; Arg: Byte): TStr60;
begin
  case Arg2 of
    1:
      begin
        DialogsGetTerminal := 'ANSI-BBS    '+Chr(CostArea5)+' ANSI for Bulletin Boards';
      end;
    2:
      begin
        DialogsGetTerminal := 'ANSI        '+Chr(CostArea5)+' Normal ANSI';
      end;
    3:
      begin
        DialogsGetTerminal := 'Avatar/ANSI '+Chr(CostArea5)+' Avatar/0* with ANSI-BBS fallback';
      end;
    4:
      begin
        DialogsGetTerminal := 'Avatar/ANSI '+Chr(CostArea5)+' Avatar/1 with ANSI-BBS fallback';
      end;
    5:
      begin
        DialogsGetTerminal := 'Avatar/ANSI '+Chr(CostArea5)+' Avatar/1 with ANSI fallback';
      end;
    6:
      begin
        DialogsGetTerminal := 'Avatar/ANSI '+Chr(CostArea5)+' Avatar/0* with ANSI fallback';
      end;
    7:
      begin
        DialogsGetTerminal := 'Avatar      '+Chr(CostArea5)+' Avatar/0* without ANSI fallback';
      end;
    8:
      begin
        DialogsGetTerminal := 'Avatar      '+Chr(CostArea5)+' Avatar/1 without ANSI fallback';
      end;
    9:
      begin
        DialogsGetTerminal := 'VT-52       '+Chr(CostArea5)+' Emulate a DEC VT52 terminal';
      end;
    10:
      begin
        DialogsGetTerminal := 'VT-100      '+Chr(CostArea5)+' Emulate a DEC VT100,VT102 terminal';
      end;
    11:
      begin
        DialogsGetTerminal := 'VT-220      '+Chr(CostArea5)+' Emulate a DEC VT220 terminal';
      end;
    12:
      begin
        DialogsGetTerminal := 'TTY         '+Chr(CostArea5)+' Simplest form of emulation';
      end;
    13:
      begin
        DialogsGetTerminal := 'Debug HEX   '+Chr(CostArea5)+' Test emulation';
      end;
    14:
      begin
        DialogsGetTerminal := 'Debug ASCII '+Chr(CostArea5)+' Test emulation';
      end;
  end;
  if (Arg <> 0) and (KeysArea24 in [10, 11]) then
  begin
    case GetAnceOf(PByte(PhonArea3Ptr)^) of
      0:
        begin
          DialogsGetTerminal := 'VT-100';
        end;
      1:
        begin
          DialogsGetTerminal := 'VT-220';
        end;
    end;
  end;
end;

{$F+}
function GetDialogsProtocol(Arg: Byte): String;
begin
  case Arg of
    1:
      begin
        GetDialogsProtocol := 'Zmodem               The standard protocol today';
      end;
    2:
      begin
        GetDialogsProtocol := 'ZedZap               Zmodem 8k variant';
      end;
    3:
      begin
        GetDialogsProtocol := 'Ascii                Text files';
      end;
    4:
      begin
        GetDialogsProtocol := 'Xmodem               Outdated protocol';
      end;
    5:
      begin
        GetDialogsProtocol := 'Xmodem 1k            Rarely used anymore';
      end;
    6:
      begin
        GetDialogsProtocol := 'Xmodem 1k-G          Fast, but not good';
      end;
    7:
      begin
        GetDialogsProtocol := 'Ymodem Batch         Ok, but Zmodem is better';
      end;
    8:
      begin
        GetDialogsProtocol := 'Ymodem-G             Only with error correcting';
      end;
    9:
      begin
        GetDialogsProtocol := 'Kermit               Host/Server/Unix';
      end;
    10:
      begin
        GetDialogsProtocol := 'CIS Quick B+         CompuServe only';
      end;
  end;
end;

{$F+}
function DialogsGetDialogs19(Arg: TStr40): String;
var
  Dispatch14: TStr17;
  Value22: Byte absolute Dispatch14;
  Temp15: TStr16 absolute Dispatch14;
begin
  WriteMemory(CentreCol - 16, 7, CentreCol + 16, 11, 112, 112, 3, 2, 112, ' '+Arg+' ');
  ColoSeleUpdateColoSele14(2, 2, 'Password:');
  Value22 := 0;
  DialArea2Value := 254;
  CostArea2 := 0;
  CostArea := 1;
  { Check the keyboard input. }
  LastKey := DosUti26GetDosUti2611(12, 2, 7, 112, 16, Temp15, AllCharsView);
  CostArea2 := 1;
  DialArea2Value := 0;
  CostArea := 0;
  ColoSeleUpdateColoSele28;
  DialogsGetDialogs19 := Dispatch14;
end;

{$F+}
procedure DialogsUpdateDialogs14;
var
  Num9: TByteArray2;
  {$F+}
  function ShowDialogsPage(InnerArg: Byte): Word;
  var
    Num10: Word;
    Num11: Word;
    Num12: Word;
    Idx: Integer absolute Num10;
    Value23: Byte absolute Num11;
    Value24: Byte absolute Num12;
  begin
    for Idx := 0 to 20 do
    begin
      if InnerArg + Num10 <= 80 then
      begin
        ColoSeleUpdateColoSele16(3, Num10 + 3, CostArea22, StriMessGetStriMess(CounCodeGetCounCode2(InnerArg + Num10),
  3));
        ColoSeleUpdateColoSele14(8, Num10 + 3, StriMessClearStriMess(GetCountry(InnerArg + Num10), 38));
        CounCodeGetCounCode6(InnerArg + Num10, Value23, Value24);
        if Num12 = 0 then
        begin
          ColoSeleUpdateColoSele14(48, Num10 + 3, 'GMT');
        end
        else
        begin
          ColoSeleUpdateColoSele14(48, Num10 + 3, FormatZones(Num12));
        end;
        if Num11 = 0 then
        begin
          ColoSeleUpdateColoSele14(65, Num10 + 3, 'GMT');
        end
        else
        begin
          ColoSeleUpdateColoSele14(65, Num10 + 3, FormatZones(Num11));
        end;
      end
      else
      begin
        ColoSeleUpdateColoSele16(3, Num10 + 3, CostArea21, '   ');
        ColoSeleUpdateColoSele14(8, Num10 + 3, ClearStriMess(32, 38));
        ColoSeleUpdateColoSele14(48, Num10 + 3, '     ');
        ColoSeleUpdateColoSele14(65, Num10 + 3, '     ');
        ColoSeleUpdateColoSele14(54, Num10 + 3, '        ');
        ColoSeleUpdateColoSele14(71, Num10 + 3, '        ');
      end;
    end;
    while KeyReady = 0 do
    begin
      ColoSeleUpdateColoSele16(71, 25, CostArea22, ZonesReadTime(ZoneArea));
      for Idx := 0 to 20 do
      begin
        if InnerArg + Num10 <= 80 then
        begin
          CounCodeGetCounCode6(InnerArg + Num10, Value23, Value24);
          ColoSeleUpdateColoSele14(54, Num10 + 3, ZonesReadTime(Num12 + ZoneArea));
          ColoSeleUpdateColoSele14(71, Num10 + 3, ZonesReadTime(Num11 + ZoneArea));
        end;
      end;
      TimeSlicUpdateTimeSlic;
    end;
    ShowDialogsPage := GetDosUti27;
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 25, CostArea20, CostArea21, 0, 0, HostArea15, '');
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele16(2, 1, ModeArea44, ('Code  Country                       '+
  '         GMT-lowest       GMT-highest'));
  ColoSeleUpdateColoSele16(1, 2, CostArea20, #218#196#196#196#196#194+ClearStriMess(InfoArea, 39)+(
#194#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196+#194#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#191));
  ColoSeleUpdateColoSele11(1, 3, 1, 23, 179);
  ColoSeleUpdateColoSele11(6, 3, 6, 23, 179);
  ColoSeleUpdateColoSele11(46, 3, 46, 23, 179);
  ColoSeleUpdateColoSele11(63, 3, 63, 23, 179);
  ColoSeleUpdateColoSele11(80, 3, 80, 23, 179);
  ColoSeleUpdateColoSele16(1, 24, CostArea20, #192#196#196#196#196#193+ClearStriMess(196, 39)+(
#193#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196#196+#193#196#196#196#196#196#196#196#196+
#196#196#196#196#196#196#196#196#217));
  ColoSeleUpdateColoSele16(1, 25, ModeArea44, 'RETURN=Next page  ESC=Exit');
  ColoSeleUpdateColoSele16(48, 25, CostArea21, 'Greenwich Mean Time');
  LastKey := ShowDialogsPage(1);                                      { Check the keyboard input. }
  if LastKey <> 27 then
  begin
    LastKey := ShowDialogsPage(22);
  end;
  if LastKey <> 27 then
  begin
    LastKey := ShowDialogsPage(43);
  end;
  if LastKey <> 27 then
  begin
    LastKey := ShowDialogsPage(64);                                   { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  LastKey := 0;
end;

{$F+}
function DialogsGetDialogs20(Arg: Byte): Byte;
var
  Num9: TByteArray1;
begin
  case Arg of
    255:
      begin
        DialogsGetDialogs20 := FileArea52;
      end;
    0:
      begin
        DialogsGetDialogs20 := PbSeArea21Value;
      end;
    1..10:
      begin
        DialogsGetDialogs20 := Arg;
      end;
  end;
end;

{$F+}
procedure ShowDialogsDevice(Arg3: Byte; var Arg);
begin
  if FileArea45 <> 0 then
  begin
    Arg3 := 2;
  end;
  WriteMemory(Arg3, 6, Arg3 + 23, 19, CostArea20, CostArea21, 3, 1, HostArea15, ' Device ');
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, GetError(0));
  ColoSeleUpdateColoSele14(2, 2, GetError(255));
  for Arg3 := 1 to 10 do
  begin
    ColoSeleUpdateColoSele14(2, Arg3 + 2, ModeArea46View[Arg3]);
  end;
  case Byte(Arg) of
    0:
      begin
        ClosArea71 := 1;
      end;
    255:
      begin
        ClosArea71 := 2;
      end;
    1..10:
      begin
        ClosArea71 := Byte(Arg) + 2;
      end;
  end;
  DosUti26UpdateDosUti2611('COMMUNIC.HLP', '');
  SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
  if DosUti26ClearDosUti26(1, 12, ClosArea71, CostArea23, 1, 0, 0) = 13 then
  begin
    case ClosArea71 of
      1:
        begin
          Byte(Arg) := 0;
        end;
      2:
        begin
          Byte(Arg) := 255;
        end;
      3..12:
        begin
          Byte(Arg) := ClosArea71 - 2;
        end;
    end;
  end
  else
  begin
    LastKey := 65535;                                                 { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
end;

{$F+}
function FormatDialogsError(Arg: Word): TStr40;
var
  Idx2: Integer absolute Arg;
begin
  case Arg of
    0:
      begin
        FormatDialogsError := 'Ok';
      end;
    1:
      begin
        FormatDialogsError := 'Invalid function number';
      end;
    2:
      begin
        FormatDialogsError := 'File not found';
      end;
    3:
      begin
        FormatDialogsError := 'Path not found';
      end;
    4:
      begin
        FormatDialogsError := 'Too many open files';
      end;
    5:
      begin
        FormatDialogsError := 'File access denied';
      end;
    6:
      begin
        FormatDialogsError := 'Invalid file handle';
      end;
    8:
      begin
        FormatDialogsError := 'Not enough memory';
      end;
    10:
      begin
        FormatDialogsError := 'Wrong environment';
      end;
    11:
      begin
        FormatDialogsError := 'Wrong format';
      end;
    12:
      begin
        FormatDialogsError := 'Invalid file access code';
      end;
    15:
      begin
        FormatDialogsError := 'Invalid drive number';
      end;
    16:
      begin
        FormatDialogsError := 'Cannot remove current dir';
      end;
    17:
      begin
        FormatDialogsError := 'Cannot rename across drives';
      end;
    18:
      begin
        FormatDialogsError := 'No more files found';
      end;
    100:
      begin
        FormatDialogsError := 'Disk read error';
      end;
    101:
      begin
        FormatDialogsError := 'Disk write error';
      end;
    102:
      begin
        FormatDialogsError := 'File not assigned';
      end;
    103:
      begin
        FormatDialogsError := 'File not open';
      end;
    104:
      begin
        FormatDialogsError := 'File not open for input';
      end;
    105:
      begin
        FormatDialogsError := 'File not open for output';
      end;
    106:
      begin
        FormatDialogsError := 'Invalid numeric format';
      end;
    150:
      begin
        FormatDialogsError := 'Disk is write-protected';
      end;
    151:
      begin
        FormatDialogsError := 'Unknown unit';
      end;
    152:
      begin
        FormatDialogsError := 'Drive not ready';
      end;
    153:
      begin
        FormatDialogsError := 'Unknown command';
      end;
    154:
      begin
        FormatDialogsError := 'CRC error in data';
      end;
    155:
      begin
        FormatDialogsError := 'Bad drive request structure length';
      end;
    156:
      begin
        FormatDialogsError := 'Disk seek error';
      end;
    157:
      begin
        FormatDialogsError := 'Unknown media type';
      end;
    158:
      begin
        FormatDialogsError := 'Sector not found';
      end;
    159:
      begin
        FormatDialogsError := 'Printer out of paper';
      end;
    160:
      begin
        FormatDialogsError := 'Device write fault';
      end;
    161:
      begin
        FormatDialogsError := 'Device read fault';
      end;
    162:
      begin
        FormatDialogsError := 'Hardware failure';
      end;
    200:
      begin
        FormatDialogsError := 'Division by zero';
      end;
    201:
      begin
        FormatDialogsError := 'Range check error';
      end;
    202:
      begin
        FormatDialogsError := 'Stack overflow error';
      end;
    203:
      begin
        FormatDialogsError := 'Heap overflow error';
      end;
    204:
      begin
        FormatDialogsError := 'Invalid pointer operation';
      end;
    205:
      begin
        FormatDialogsError := 'Floating point overflow';
      end;
    206:
      begin
        FormatDialogsError := 'Floating point underflow';
      end;
    207:
      begin
        FormatDialogsError := 'Invalid floating point operation';
      end;
    208:
      begin
        FormatDialogsError := 'Overlay manager not installed';
      end;
    209:
      begin
        FormatDialogsError := 'Overlay file read error';
      end;
    210:
      begin
        FormatDialogsError := 'Object not initialized';
      end;
    211:
      begin
        FormatDialogsError := 'Call to abstract method';
      end;
    212:
      begin
        FormatDialogsError := 'Stream registration error';
      end;
    213:
      begin
        FormatDialogsError := 'Collection index out of range';
      end;
    214:
      begin
        FormatDialogsError := 'Collection overflow error';
      end;
    215:
      begin
        FormatDialogsError := 'Arithmetic overflow error';
      end;
    216:
      begin
        FormatDialogsError := 'General protection fault';
      end;
  else
    FormatDialogsError := 'Unknown error : '+StriMessGetStriMess2(Idx2);
  end;
end;

{$F+}
procedure DialogsReadBlockFile;
var
  Dispatch10: TByteArray44;
  Temp16: TFile;
  Temp17: TFile;
  Addr: Pointer;
  Num13: Word;
  Num14: Word;
  Num15: Word;
  Value25: Byte;
  Temp18: TByteArray5;
  Temp19: TStr79;
  Temp20: TByteArray43 absolute Dispatch10;
  Temp21: TFields3 absolute Dispatch10;
  Total: Longint absolute Temp18;
begin
  if MaxAvail<4096 then                                               { Check the largest free heap block. }
  begin
    Exit;
  end;
  if StriMessGetStriMess15([58, 92], WritArea108) <> 0 then
  begin
    Temp19 := StriMessGetStriMess38(WritArea108);
  end
  else
  begin
    Temp19 := PhonArea18Text+StriMessGetStriMess38(WritArea108);
  end;
  FindFirst(Temp19, 32, SearchRec(Temp20));                           { Start the directory search. }
  if (DosStatus = 0) and (SetuArea23<Temp21.v div 1024) then
  begin
    GetMem(Addr, 2048);
    TermKeysUpdateTermKeys7('Adjusting size of logfile please wait');
    UpdateTransfer(3);
    Assign(Temp16, Temp19);
    Reset(Temp16, 1);
    if IOResult = 0 then
    begin
      Seek(Temp16, Temp21.v div 2);                                   { Position the file before the next transfer. }
      Value25 := 0;
      Total := Temp21.v div 2;
      Num13 := 1;
      while (Value25 <> 10) and (Total<Temp21.v) and (Num13 = 1) do
      begin
        BlockRead(Temp16, Value25, 1, Num13);
        Inc(Total);
      end;
      Assign(LogCArea20, StriHelpGetStriHelp8(ClosRe10GetClosRe102(Temp19))+'ADJUST.LOG');
      Rewrite(LogCArea20);                                            { Start a new file. }
      WriteLn(LogCArea20, #13#10+StriMessGetStriMess9('Terminate log file', 40));
      WriteLn(LogCArea20, ClearStriMess(InfoArea, 80));
      Close(LogCArea20);
      Assign(Temp17, StriHelpGetStriHelp8(ClosRe10GetClosRe102(Temp19))+'ADJUST.LOG');
      Reset(Temp17, 1);
      Seek(Temp17, FileSize(Temp17));
      repeat
        BlockRead(Temp16, PByte(Addr)^, 2048, Num15);
        BlockWrite(Temp17, PByte(Addr)^, Num15, Num14);
      until (Num15 = 0) or (Num15 <> Num14);
      Close(Temp16);                                                  { Release the file handle. }
      Close(Temp17);
      Erase(Temp16);
      Rename(Temp17, Temp19);
      if IOResult = 0 then
      begin
      end;
    end;
    ColoSeleUpdateColoSele28;
    FreeMem(Addr, 2048);
  end;
end;

{$F+}
function DialogsAllocBufferPassword(var Arg3; Arg2: Word; Arg: Byte): Byte;
var
  Temp22: TStr12;
  Temp23: Text;
  Addr2: Pointer;
  Value26: Byte;
  Temp17: TStr24;
  Temp24: TStr25;
  Value27: Byte;
  Temp25: TStr24 absolute Temp24;
  Value28: Byte absolute Temp24;
  Temp26: TFields2 absolute Temp24;
begin
  Temp22 := 'PASSWORD.BAD';
  DialogsAllocBufferPassword := 1;
  if SetuArea63 <> 0 then
  begin
    Temp25 := StriHelpGetStriHelp12(StriMessGetStriMess17(String(Arg3)));
    if Value28 <> 0 then
    begin
      Value26 := 0;
      for Value27 := 1 to 12 do
      begin
        { Locate the text in the string. }
        if (CostArea46View2[Value27].v <> 0) and (Pos(Temp24, StriHelpGetStriHelp12(CostArea46View[Value27])) <>
0) then
        begin
          Value26 := 1;
        end;
      end;
      if Value28 <= 3 then
      begin
        Value26 := 1;
      end
      else if Length(StriMessGetStriMess12(Temp24, [Temp26.v])) = 0 then
      begin
        Value26 := 1;
      end
      else if (Length(StriMessGetStriMess12(Temp24, [48..57])) = 0) and (Value28 < 6) then
      begin
        Value26 := 1;
      end;
      if Value26 = 0 then
      begin
        GetMem(Addr2, 8192);                                          { Allocate the work area. }
        if TermKeysFindTermKeys(Temp22) <> 0 then
        begin
          Assign(Temp23, KeysArea30Text+Temp22);
        end
        else
        begin
          Assign(Temp23, Temp22);
        end;
        {$I+}SetTextBuf(Temp23, PByte(Addr2)^, 8192);
        {$I-}Reset(Temp23);
        if IOResult = 0 then                                          { Check the file operation. }
        begin
          Value26 := 0;
          {$I+}while (Byte(Eof(Temp23)) = 0) and (Value26 = 0) do
          begin
            ReadLn(Temp23, Temp17);
            if StriHelpGetStriHelp12(Temp17)=Temp24 then
            begin
              Value26 := 1;
            end;
          end;
          {$I-}Close(Temp23);
          KeysArea22 := IOResult;                                     { Check the file operation. }
        end;
        FreeMem(Addr2, 8192);
      end;
      if Value26 <> 0 then
      begin
        if Arg <> 0 then
        begin
          DosUti26UpdateDosUti2611('TOGGLESM.HLP', '^hPassword checking^n');
          SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
          if DialogsGetDialogs11('WARNING BAD PASSWORD ('+String(Arg3)+'), USE ANYWAY (F1 for help)', 0, 0) = 0 then
          begin
            DialogsAllocBufferPassword := 0;
            Byte(Arg3) := 0;
          end;
        end
        else
        begin
          DialogsAllocBufferPassword := 0;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure DialogsUpdateString;
begin
  if (SetuArea79 <> 0) and (DialArea <> 0) then
  begin
    WriteMemory(CentreCol - 36, 4, CentreCol + 36, 15, CostArea20, CostArea21, 3, 2, HostArea15, ' String grabber ');
    ColoSeleUpdateColoSele22;
    CostArea99 := CostArea21;
    ColoSeleUpdateColoSele14(2, 2, 'This function allows you to insert a string into the string buffer.');
    ColoSeleUpdateColoSele14(2, 3, 'You can recall the string in any input string function, by pressing');
    ColoSeleUpdateColoSele14(2, 4, 'Cursor up/down. Up to 16 strings can be saved with this function.');
    ColoSeleUpdateColoSele14(2, 5, 'Edit/view all historical/grabbed strings by pressing Alt-F9');
    ColoSeleUpdateColoSele14(2, 6, 'You can adjust the size of the grabber with Shift+Cursor left/right');
    ColoSeleUpdateColoSele14(2, 7, 'and grab several lines with Shift+Cursor up/down...');
    ColoSeleUpdateColoSele14(2, 8, 'Press Z for zooming grabber to minimum/maximum');
    ColoSeleUpdateColoSele14(2, 9, 'Also use mouse to move around. Buttons: Left = Grab, Right = Adjust');
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
    ColoSeleUpdateColoSele28;
  end;
  DosUti26UpdateDosUti268;
end;

{$F+}
procedure DialogsWriteBlock;
begin
  Assign(ImpoArea17, PhonArea18Text+'TERMINAT.SBK');
  Rewrite(ImpoArea17, 1);                                             { Start a new file. }
  BlockWrite(ImpoArea17, WritArea75Value, 4);
  WritArea41 := MainArea8Word;
  BlockWrite(ImpoArea17, WritArea41Value, 4);
  BlockWrite(ImpoArea17, PByte(SetuArea10Ptr)^, MainArea8Word);
  BlockWrite(ImpoArea17, PByte(BaudRatesPtr)^, MainArea8Word);
  Close(ImpoArea17);
  KeysArea22 := IOResult;
end;

{$F+}
procedure DialogsReadBlock2;
var
  Num: Longint;
  Value29: Byte absolute Num;
  Num16: Word absolute Num;
begin
  Assign(ImpoArea17, PhonArea18Text+'TERMINAT.SBK');                  { Associate the file with its DOS name. }
  Reset(ImpoArea17, 1);
  if IOResult = 0 then
  begin
    BlockRead(ImpoArea17, WritArea75Value, 4);
    BlockRead(ImpoArea17, Value29, 4);
    if MainArea8Word>=Num then
    begin
      BlockRead(ImpoArea17, PByte(SetuArea10Ptr)^, Num16);
      BlockRead(ImpoArea17, PByte(BaudRatesPtr)^, Num16);
    end
    else
    begin
      { Read the next block. }
      BlockRead(ImpoArea17, PByte(SetuArea10Ptr)^, MainArea8Word);
      Seek(ImpoArea17, Num div 2 + 8);
      BlockRead(ImpoArea17, PByte(BaudRatesPtr)^, MainArea8Word);
    end;
    Close(ImpoArea17);
    KeysArea22 := IOResult;
  end;
end;

{$F+}
procedure DialogsUpdateMenu;
var
  Value2: Byte;
  Num9: Byte;
  Value30: Byte;
  Num: Byte;
  Value31: Byte;
  Num17: Byte;
begin
  DosUti26UpdateDosUti2610;
  Value31 := WritArea11;
  WritArea11 := 1;
  Num17 := DialArea3;
  DialArea3 := 1;
  WriteMemory(CentreCol - 37, 3, CentreCol + 38, 14, InfoArea7, InfoArea7, 3, 1, InfoArea8, StriMessGetStriMess37(
#233#129'#'#31'J'#11#138#19#227'8'#1'Ig'#192#169#216, 11327, -1161946306));
  CostArea99 := InfoArea8;
  ColoSeleUpdateColoSele14(17, 2, StriMessGetStriMess37((#241#130#253'~|P'#252#164'V9'#232'g'#250'R'#190#239'&g'#242'a'+
'^'#194'M'#236#234#181#4#252#132#241#137#205#218'd%'#241#169#3'q'#201), 71961, -1161930384));
  ColoSeleUpdateColoSele14(3, 4, StriMessGetStriMess37((#130'm'#165'w'#1'2 '#179'i'#176#144#248']4'#18#6#131+
#186#156#153'm'#25#148#147#150#0#145#14'%'#20#164#232'2'#137+#174'mN'#141'h|\'#202#209'35'#217#17#251#162#29#179+
#132#146#168#152'O'#149'G'#156#194#176#222#127'1'#251#144#147'^'#12), 55099, -1161895619));
  ColoSeleUpdateColoSele14(3, 5, StriMessGetStriMess37((#210'`'#187#177'je'#246#27'G'#255#199#135#161#203#168#4'4'+
'>'#195#127'CMdx]'#222#193#171'<'#215#221'-'#229'S'+'gP'#195#196#139'@0_'#29'%'#173#178'+'#140',LR'+
#243'd'#208#231#190#139'19'#19#239#9#181#239#184#159#213#145), 52085, -1161889647));
  ColoSeleUpdateColoSele14(3, 6, StriMessGetStriMess37(('Q'#1#246#205'>W3'#249',d0'#207#196'g'#236'`'+
#181#134#212#154'G&'#131#164'r'#167#19':'#178'&'#177#162+#243#135'b'#2';Pi'#252#17'5H2}D'#159''''+
#139#20#10'_'#232#190#187'W'#29#4#127#151#17' '#187#162#236), 89890, -1161913300));
  ColoSeleUpdateColoSele14(3, 7, Chr(ModeArea6)+' Change configuration '+Chr(ModeArea5)+'  menu (ALT-O)');
  ColoSeleUpdateColoSele14(6, 9, StriMessGetStriMess37((#3'HS'#159#238#225#23#17#21'3B8'#130'+'#251+
#15#255#15#249'9'#193#172#195'WjWp'#128#245#227+'k'#152#207#204'Y'#27'q'#136'OY'#2'p'#168#229#169+
'j'#149#164'&}>;N'#217#207'8'#182#127#158#211), 61697, -1161920165));
  ColoSeleUpdateColoSele10(40, 6, 58, 6, CostArea21);
  ColoSeleUpdateColoSele9(41, 6, ModeArea44);
  ColoSeleUpdateColoSele9(3, 7, CostArea20);
  ColoSeleUpdateColoSele9(26, 7, CostArea20);
  if (FileArea45 = 0) and (ScrArea18Value = 0) then
  begin
    Value2 := DosUti26GetDosUti268;
    Num9 := DosUti26GetDosUti267;
    Value30 := DosUti26GetDosUti269;
    DosUti26UpdateDosUti262(0);
    DosUti26UpdateDosUti263(0);
    DosUti26UpdateDosUti264(0);
    Num := 0;
    MoveCursor(1, 2);                                                 { Position the cursor in the window. }
    WritArea38 := 100;
    while (KeyReady = 0) and (GetMousAsse = 0) do
    begin
      RunSoundQ3(WritArea38);
      if WritArea38 > 15 then
      begin
        Dec(WritArea38);
      end;
      DosUti28ReadTimeDosUti28(6);
      while (KeyReady = 0) and (DosUti28GetDosUti282(6)<15) do
      begin
        TimeSlicUpdateTimeSlic;
      end;
      Inc(Num);
      if Num > 3 then
      begin
        Num := 1;
      end;
      case Num of
        1:
          begin
            DosUti26UpdateDosUti263(0);
            DosUti26UpdateDosUti262(0);
            DosUti26UpdateDosUti264(1);
          end;
        2:
          begin
            DosUti26UpdateDosUti263(0);
            DosUti26UpdateDosUti262(1);
            DosUti26UpdateDosUti264(0);
          end;
        3:
          begin
            DosUti26UpdateDosUti263(1);
            DosUti26UpdateDosUti262(0);
            DosUti26UpdateDosUti264(0);
          end;
      end;
    end;
    DosUti26UpdateDosUti262(Num9);
    DosUti26UpdateDosUti263(Value2);
    DosUti26UpdateDosUti264(Value30);
    SoundQUpdateSoundQ18;
  end
  else
  begin
    LastKey := GetDosUti27;                                           { Check the keyboard input. }
  end;
  WritArea11 := Value31;
  DialArea3 := Num17;
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure DrawDialogsCall(Arg: TStr40);
var
  Temp27: TByteArray1;
  Value32: Byte absolute Arg;
begin
  UpdateTransfer(4);
  WritReseUpdateWritRese('Incoming call');
  if Value32 <> 0 then
  begin
    WritReseUpdateWritRese('CallerID: '+Arg);
  end;
  WritReseClearWritRese;
  UpdateDosUti28(50);
  LogCArea2Text := 'Answering call';
  if ScrArea35 <> 0 then
  begin
    WritReseUpdateDial(ModeArea63, 0);
    TermKeysUpdateTermKeys8(LogCArea2Text, 1);
    WritReseUpdateWritRese(LogCArea2Text);
  end
  else
  begin
    TermKeysUpdateTermKeys7('Incoming call, press Y to pick up phone     ');
    if Value32 <> 0 then
    begin
      ColoSeleUpdateColoSele14(3, 3, '(CallerID: '+Copy(Arg, 1, 30)+')');
    end;
    DosUti28ReadTimeDosUti28(6);
    while (KeyReady = 0) and (DosUti28GetDosUti28(6)<10) do
    begin
      ColoSeleUpdateColoSele14(45, 2, StriMessGetStriMess(10 - DosUti28GetDosUti28(6), 2));
    end;
    ColoSeleUpdateColoSele28;
    if KeyReady <> 0 then
    begin
      LastKey := DosUti26GetDosUti2619(GetDosUti27);                  { Check the keyboard input. }
      if LastKey = 89 then
      begin
        WritReseUpdateWritRese(LogCArea2Text);
        WritReseUpdateDial(ModeArea63, 0);
      end;
    end;
    WritReseClearWritRese;
  end;
end;

{$F+}
function DialogsGetMouse: Word;
var
  Num: Word;
  Num17: Word;
  Idx3: Integer absolute Num;
  Value29: Byte absolute Num;
begin
  WriteMemory(1, 1, 80, 25, InfoArea15, InfoArea14, 0, 0, 0, '');
  ColoSeleUpdateColoSele22;
  if SetuArea71 <> 0 then
  begin
    UpdateMousAsse;
    DownArea4Value := 1;
    if GetMousAsse <> 0 then
    begin
      while (MousAsseGetMousAsse5(1, DownArea21Value, DownArea5, MouseKeysValue) = 0) and (MousAsseGetMousAsse5(2,
  DownArea21Value, DownArea5, MouseKeysValue) = 0) do
      begin
        TimeSlicUpdateTimeSlic;
      end;
    end;
  end;
  CostArea99 := InfoArea15;
  ColoSeleUpdateColoSele14(16, 1, Chr(CostArea5));
  ColoSeleUpdateColoSele14(80, 1, Chr(CostArea5));
  ColoSeleUpdateColoSele14(16, 2, Chr(CostArea5));
  ColoSeleUpdateColoSele14(80, 2, Chr(CostArea5));
  ColoSeleUpdateColoSele14(16, 3, #192+ClearStriMess(InfoArea, 63)+#217);
  CostArea99 := InfoArea14;
  ColoSeleUpdateColoSele14(18, 1, 'VISIBLE FAST (tm) access menu. Press key or left mouse button');
  ColoSeleUpdateColoSele14(21, 2, 'Press mouse button in lower right corner for this menu');
  CostArea99 := InfoArea15;
  for Idx3 := 1 to 25 do
  begin
    ColoSeleUpdateColoSele14(2, Value29, 'Alt-'+Chr(Num + 64));
  end;
  CostArea99 := InfoArea14;
  ColoSeleUpdateColoSele14(8, 1, 'SmartNt');
  ColoSeleUpdateColoSele14(8, 2, 'ScrBack');
  ColoSeleUpdateColoSele14(8, 3, 'ClrScr');
  ColoSeleUpdateColoSele14(8, 4, 'PhoneBk');
  ColoSeleUpdateColoSele14(8, 5, 'Echo');
  ColoSeleUpdateColoSele14(8, 6, 'FileMan');
  ColoSeleUpdateColoSele14(8, 7, 'Script');
  ColoSeleUpdateColoSele14(8, 8, 'Hangup');
  ColoSeleUpdateColoSele14(8, 9, 'Image');
  ColoSeleUpdateColoSele14(8, 10, 'DOS');
  ColoSeleUpdateColoSele14(8, 11, 'Grab');
  ColoSeleUpdateColoSele14(8, 12, 'Capture');
  ColoSeleUpdateColoSele14(8, 13, 'Misc');
  ColoSeleUpdateColoSele14(8, 14, 'UseName');
  ColoSeleUpdateColoSele14(8, 15, 'Config');
  ColoSeleUpdateColoSele14(8, 16, 'Comm');
  ColoSeleUpdateColoSele14(8, 17, 'Quit');
  ColoSeleUpdateColoSele14(8, 18, 'Downpth');
  ColoSeleUpdateColoSele14(8, 19, 'Pssword');
  ColoSeleUpdateColoSele14(8, 20, 'Emulate');
  ColoSeleUpdateColoSele14(8, 21, 'SysInfo');
  ColoSeleUpdateColoSele14(8, 22, 'VFAST');
  ColoSeleUpdateColoSele14(8, 23, 'Xlate');
  ColoSeleUpdateColoSele14(8, 24, 'Exit');
  ColoSeleUpdateColoSele14(8, 25, 'Chat');
  CostArea99 := InfoArea15;
  for Idx3 := 1 to 9 do
  begin
    ColoSeleUpdateColoSele14(16, Num + 4, 'Alt-F'+StriMessGetStriMess2(Num));
  end;
  ColoSeleUpdateColoSele14(16, 14, 'AltF10');
  ColoSeleUpdateColoSele14(16, 15, 'AltF12');
  for Idx3 := 1 to 9 do
  begin
    ColoSeleUpdateColoSele14(16, Num + 15, 'Alt-'+StriMessGetStriMess2(Num));
  end;
  ColoSeleUpdateColoSele14(16, 25, 'Alt-0');
  CostArea99 := InfoArea14;
  ColoSeleUpdateColoSele14(23, 5, 'Status<');
  ColoSeleUpdateColoSele14(23, 6, 'Status>');
  ColoSeleUpdateColoSele14(23, 7, 'Pause');
  ColoSeleUpdateColoSele14(23, 8, 'IEMSI');
  ColoSeleUpdateColoSele14(23, 9, 'Tagger');
  ColoSeleUpdateColoSele14(23, 10, 'TagMenu');
  ColoSeleUpdateColoSele14(23, 11, 'Point');
  ColoSeleUpdateColoSele14(23, 12, 'Host');
  ColoSeleUpdateColoSele14(23, 13, 'Strings');
  ColoSeleUpdateColoSele14(23, 14, 'CDplay');
  ColoSeleUpdateColoSele14(23, 15, 'Fax');
  ColoSeleUpdateColoSele14(23, 16, 'Sound');
  ColoSeleUpdateColoSele14(23, 17, 'ANSImus');
  ColoSeleUpdateColoSele14(23, 18, 'Statlin');
  ColoSeleUpdateColoSele14(23, 19, 'Logfile');
  ColoSeleUpdateColoSele14(23, 20, 'AddLF');
  ColoSeleUpdateColoSele14(23, 21, 'IEMSI');
  ColoSeleUpdateColoSele14(23, 22, 'Ctrl');
  ColoSeleUpdateColoSele14(23, 23, 'Alt');
  ColoSeleUpdateColoSele14(23, 24, 'Sh+Ctrl');
  ColoSeleUpdateColoSele14(23, 25, 'AutoCap');
  CostArea99 := InfoArea15;
  for Idx3 := 1 to 9 do
  begin
    ColoSeleUpdateColoSele14(31, Num + 4, 'C-Sh-F'+StriMessGetStriMess2(Num));
  end;
  ColoSeleUpdateColoSele14(31, 14, 'C-Sh-F0');
  CostArea99 := InfoArea14;
  for Idx3 := 1 to 10 do
  begin
    ColoSeleUpdateColoSele14(39, Num + 4, WritArea99View2[Num]);
  end;
  CostArea99 := InfoArea15;
  for Idx3 := 1 to 9 do
  begin
    ColoSeleUpdateColoSele14(44, Num + 4, 'C-F'+StriMessGetStriMess2(Num));
  end;
  ColoSeleUpdateColoSele14(44, 14, 'C-F0');
  CostArea99 := InfoArea14;
  for Idx3 := 1 to 10 do
  begin
    ColoSeleUpdateColoSele14(49, Num + 4, Copy(WritArea126View[Num], 1, 31));
  end;
  CostArea99 := InfoArea15;
  for Idx3 := 1 to 9 do
  begin
    ColoSeleUpdateColoSele14(31, Num + 15, 'F'+StriMessGetStriMess2(Num));
  end;
  ColoSeleUpdateColoSele14(31, 25, 'F0');
  for Idx3 := 1 to 9 do
  begin
    ColoSeleUpdateColoSele14(55, Num + 15, 'S-F'+StriMessGetStriMess2(Num));
  end;
  ColoSeleUpdateColoSele14(55, 25, 'S-F0');
  CostArea99 := InfoArea14;
  for Idx3 := 17 to 26 do
  begin
    ColoSeleUpdateColoSele14(34, Num - 1, WritArea123View[Num]);
  end;
  for Idx3 := 39 to 48 do
  begin
    ColoSeleUpdateColoSele14(60, Num - 23, WritArea123View[Num]);
  end;
  if SetuArea7 <> 187 then
  begin
    DosUti28UpdateDosUti28(500);
    DosUti26UpdateDosUti2610;
    DialogsUpdateMenu;
  end
  else
  begin
    if GetMousAsse <> 0 then
    begin
      Num17 := MousAsseGetMousAsse;
    end;
    Num17 := 0;
    LastKey := 0;                                                     { Check the keyboard input. }
    repeat
      while (KeyReady = 0) and (GetMousAsse = 0) do
      begin
        TimeSlicUpdateTimeSlic;
      end;
      if GetMousAsse <> 0 then
      begin
        LastKey := MousAsseGetMousAsse;
        if LastKey = 60928 then
        begin
          LastKey := 27;                                              { Check the keyboard input. }
        end
        else
        begin
          Num := Lo(MousAsseGetMousAsse3);
          SetuArea9 := Lo(MousAsseGetMousAsse4);
          if (Num <> 80) or (SetuArea9 <> 25) then
          begin
            if (Num <= 14) and (SetuArea9 <= 25) then
            begin
              Num17 := LetterScansView[SetuArea9] + 256;
            end
            else if (Num >= 15) and (Num <= 29) and (SetuArea9 >= 5) and (SetuArea9 <= 14) then
            begin
              Num17 := SetuArea9 + 360 - 5;
            end
            else if (Num >= 15) and (Num <= 29) and (SetuArea9 = 15) then
            begin
              Num17 := 396;
            end
            else if (Num >= 15) and (Num <= 29) and (SetuArea9 >= 16) and (SetuArea9 <= 25) then
            begin
              Num17 := SetuArea9 + 376 - 16;
            end
            else if (Num >= 44) and (Num <= 80) and (SetuArea9 >= 5) and (SetuArea9 <= 14) then
            begin
              Num17 := SetuArea9 + 350 - 5;
            end
            else if (Num >= 31) and (Num <= 54) and (SetuArea9 >= 16) and (SetuArea9 <= 25) then
            begin
              Num17 := SetuArea9 + 315 - 16;
            end
            else if (Num >= 55) and (Num <= 80) and (SetuArea9 >= 16) and (SetuArea9 <= 25) then
            begin
              Num17 := SetuArea9 + 340 - 16;
            end
            else if (Num >= 31) and (Num <= 43) and (SetuArea9 >= 5) and (SetuArea9 <= 14) then
            begin
              DownArea3 := 1;
              Num17 := SetuArea9 + 350 - 5;
            end;
          end;
        end;
      end;
    until (Num17 <> 0) or (KeyReady <> 0) or (LastKey = 27);          { Check the keyboard input. }
  end;
  ColoSeleUpdateColoSele28;
  DownArea4Value := 1;
  DialogsGetMouse := Num17;
end;

{$F+}
function DialogsGetDialogs21(Arg: Byte): Byte;
var
  Num9: TByteArray1;
begin
  if Arg <= 10 then
  begin
    DialogsGetDialogs21 := 1;
    if Arg in [4..6] then
    begin
      DialogsGetDialogs21 := 0;
    end;
  end
  else
  begin
    DialogsGetDialogs21 := 0;
    if DialArea26View[Arg].v <> 0 then
    begin
      DialogsGetDialogs21 := 1;
    end;
  end;
end;

{$F+}
function DialogsGetDialogs22(Arg14: TStr79; Arg15: TStr79; Arg2: Longint; Arg: Byte): Byte;
var
  Temp28: TFile;
  Temp29: TFile;
  Num18: Word;
  Num19: Word;
  Num20: Word;
  Addr3: Pointer;
  Num21: Word;
  Total2: Longint;
  Value33: Byte;
  Temp30: TByteArray5;
  Temp31: TByteArray286;
  Total3: Longint absolute Temp30;
  Temp32: TFields2 absolute Arg15;
  Temp33: TFields4 absolute Arg15;
  {$F+}
  procedure DialogsReadBlockFile2(InnerArg: String);
  var
    Value34: Byte absolute InnerArg;
  begin
    Close(Temp28);                                                    { Release the file handle. }
    Reset(Temp29, 128);
    SetFTime(Temp29, Total3);
    Close(Temp29);
    SetFAttr(Temp28, Num18);
    if LastKey = 27 then
    begin
      Erase(Temp29);
    end
    else
    begin
      SetFAttr(Temp29, Num18);                                        { Change the file attributes. }
    end;
    KeysArea22 := IOResult;
    if Value34 <> 0 then
    begin
      TermKeysUpdateTermKeys8(InnerArg, 1);
    end;
  end;

begin
  Value33 := 0;
  { Extract the required part of the string. }
  if (Arg15='PRN') or (Copy(Arg15, 1, 3)='LPT') and (StriMessGetStriMess26(Copy(Arg15, 4, 1)) in [49..51]) then
  begin
    Value33 := 1;
  end;
  DialogsGetDialogs22 := 0;
  if (Value33 = 0) and (Temp32.v <> 92) and (Temp33.v <> 58) then
  begin
    Arg15 := ClosArea127Text+Arg15;
  end;
  Arg14 := FExpand(Arg14);
  if Value33 = 0 then
  begin
    Arg15 := FExpand(Arg15);
  end;
  if Arg <> 0 then
  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 12, InfoArea7, InfoArea7, 3, 0, InfoArea8, ' Copying ');
  end;
  if MaxAvail>57344 then                                              { Check the largest free heap block. }
  begin
    Num21 := 57344;
  end
  else if MaxAvail>=8192 then
  begin
    Num21 := Word(MaxAvail div 8192 * 8192);
  end
  else
  begin
    TermKeysUpdateTermKeys8('Not enough memory for copybuffer', 1);
    LastKey := 27;                                                    { Check the keyboard input. }
    Exit;
  end;
  CostArea99 := InfoArea7;
  ColoSeleUpdateColoSele14(2, 2, 'From     '+StriMessClearStriMess(StriMessGetStriMess22(Arg14, 60), 60));
  ColoSeleUpdateColoSele14(2, 3, #192#196#205#16'     '+ClearStriMess(32, 55));
  ColoSeleUpdateColoSele14(2, 4, 'To       '+StriMessClearStriMess(StriMessGetStriMess22(Arg15, 60), 60));
  ColoSeleUpdateColoSele14(2, 5, #192#196#205#16'     '+ClearStriMess(32, 55));
  ColoSeleUpdateColoSele14(2, 7, 'Buffer   '+StriMessGetStriMess2(Num21)+'   ');
  ColoSeleUpdateColoSele14(2, 8, 'Copy               ');
  ColoSeleUpdateColoSele14(25, 8, ClearStriMess(176, 50));
  ColoSeleUpdateColoSele14(2, 9, 'Kb/Sec        ');
  ColoSeleUpdateColoSele14(17, 10, '(Press W to toggle wait after file on networks)');
  ColoSeleUpdateColoSele8(9, 0, CostArea3);
  ColoSeleUpdateColoSele11(9, 1, 9, 10, 179);
  ColoSeleUpdateColoSele8(9, 11, CostArea4);
  FindFirst(Arg14, 63, SearchRec(ModeArea76View));                    { Start the directory search. }
  if DosStatus <> 0 then
  begin
    TermKeysUpdateTermKeys8(FormatDialogsError(DosStatus), 1);
  end
  else
  begin
    Total3 := ClosArea142;
    Arg2 := FileArea101;
    UnpackTime(ClosArea142, DateTime(TimeArea14View));
    ColoSeleUpdateColoSele14(11, 3, StriMessClearStriMess(StriMessGetStriMess2(FileArea101)+' bytes', 16)+'  '+
  StriMessGetStriMess3(TimeArea15, 2)+DialArea25Text+
MonthAbbrevView[FileArea102]+DialArea25Text+StriMessGetStriMess2(TimeArea14)+'  '+DosUti28GetDosUti283(TimeArea16,
  TimeArea17, TimeArea18));
    ColoSeleUpdateColoSele10(11, 2, 75, 6, InfoArea8);
    Assign(Temp28, Arg14);                                            { Associate the file with its DOS name. }
    GetFAttr(Temp28, Num18);
    SetFAttr(Temp28, 32);
    Reset(Temp28, 1);
    if IOResult <> 0 then
    begin
      SetFAttr(Temp28, Num18);
      TermKeysUpdateTermKeys8('Could not open file', 1);
    end
    else
    begin
      if (ClosArea66 = 0) and (Value33 = 0) then
      begin
        FindFirst(Arg15, 63, SearchRec(ModeArea76View));              { Start the directory search. }
        if DosStatus = 0 then
        begin
          UnpackTime(ClosArea142, DateTime(TimeArea14View));
          ColoSeleUpdateColoSele16(11, 5, InfoArea8 or 128, StriMessClearStriMess(StriMessGetStriMess2(FileArea101)+
  ' bytes', 16)+'  '+StriMessGetStriMess3(TimeArea15, 2)+DialArea25Text+
MonthAbbrevView[FileArea102]+DialArea25Text+StriMessGetStriMess2(TimeArea14)+'  '+DosUti28GetDosUti283(TimeArea16,
  TimeArea17, TimeArea18));
          ClosArea71 := DialogsGetDialogs13(Arg15+' exists', 'Overwrite', 'Overwrite all', 'Skip', 0, 1);
          if ClosArea71 = 0 then
          begin
            Close(Temp28);
            KeysArea22 := IOResult;                                   { Check the file operation. }
            LastKey := 27;
            Exit;
          end
          else if ClosArea71 = 2 then
          begin
            ClosArea66 := 1;
          end
          else if ClosArea71 = 3 then
          begin
            Close(Temp28);                                            { Release the file handle. }
            KeysArea22 := IOResult;
            LastKey := 0;
            Exit;
          end;
        end;
      end;
      Assign(Temp29, Arg15);
      if Value33 = 0 then
      begin
        Erase(Temp29);                                                { Remove the file from disk. }
        if IOResult = 0 then
        begin
        end;
      end;
      Rewrite(Temp29, 1);
      if IOResult <> 0 then
      begin
        SetFAttr(Temp28, Num18);
        TermKeysUpdateTermKeys8('Could not write to file', 1);
        Close(Temp28);                                                { Release the file handle. }
        KeysArea22 := IOResult;
      end
      else
      begin
        GetMem(Addr3, Num21);
        WritArea41Ptr := nil;
        WritArea43Ptr := nil;
        DosUti28ReadTimeDosUti28(8);
        LastKey := 0;
        if Arg2>0 then
        begin
          repeat
            BlockRead(Temp28, PByte(Addr3)^, 57344, Num19);           { Read the next block. }
            if IOResult <> 0 then
            begin
              DialogsReadBlockFile2('Error reading from file');
              FreeMem(Addr3, Num21);
              Exit;
            end;
            BlockWrite(Temp29, PByte(Addr3)^, Num19, Num20);
            if IOResult <> 0 then
            begin
              DialogsReadBlockFile2('Error writing to file');
              FreeMem(Addr3, Num21);                                  { Return the work area to the heap. }
              Exit;
            end;
            Inc(WritArea41, Num20);
            ColoSeleUpdateColoSele16(11, 8, InfoArea8, StriMessGetStriMess2(WritArea41));
            if DosUti28GetDosUti28(8)>0 then
            begin
              ColoSeleUpdateColoSele14(11, 9, StriMessGetStriMess2(WritArea41 div 1024 div DosUti28GetDosUti28(8))+'   ');
            end;
            if Arg2=0 then
            begin
              Arg2 := 1;
            end;
            WritArea42 := WritArea41 * 100 div Arg2 * 50 div 100;
            if WritArea42<0 then
            begin
              WritArea42Ptr := nil;
            end;
            if WritArea42>50 then
            begin
              WritArea42 := 50;
            end;
            if WritArea43<>WritArea42 then
            begin
              ColoSeleUpdateColoSele16(25, 8, InfoArea7, ClearStriMess(219, WritArea42Value));
            end;
            WritArea43 := WritArea42;
            if KeyReady <> 0 then
            begin
              LastKey := GetDosUti27;                                 { Check the keyboard input. }
            end;
            if DosUti26GetDosUti2619(LastKey) = 87 then
            begin
              DialArea6Flag := DialArea6 = 0;
            end;
          until (Num19 = 0) or (Num20 <> Num19) or (LastKey = 27);
          if Num20 <> Num19 then
          begin
            TermKeysUpdateTermKeys8('Out of diskspace', 1);
            LastKey := 27;                                            { Check the keyboard input. }
          end;
        end;
        DialogsReadBlockFile2('');
        FreeMem(Addr3, Num21);
        if LastKey <> 27 then
        begin
          DialogsGetDialogs22 := 1;
          if DialArea6 <> 0 then
          begin
            TermKeysUpdateTermKeys7('Relaxing   ');
            Total2 := Arg2 div 100000;
            if Total2<1 then
            begin
              Total2 := 1;
            end
            else if Total2>12 then
            begin
              Total2 := 12;
            end;
            DosUti28ReadTimeDosUti28(8);
            while (DosUti28GetDosUti28(8)<Total2) and (KeyReady = 0) do
            begin
              ColoSeleUpdateColoSele14(12, 2, StriMessGetStriMess(Total2 - DosUti28GetDosUti28(8), 2));
            end;
            if KeyReady <> 0 then
            begin
              LastKey := GetDosUti27;                                 { Check the keyboard input. }
            end;
            ColoSeleUpdateColoSele28;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
function DialogsGetDialogs23(Arg: Word): TStr20;
var
  Num9: Word;
  Num: Word;
  Num17: Word;
  Value35: Byte absolute Num17;
begin
  UpdateDosUti31(Arg, Value35);
  if Num17 <= 10 then
  begin
    Inc(Num17, 2000);
  end
  else
  begin
    Inc(Num17, 1900);
  end;
  DialogsGetDialogs23 := StriMessGetStriMess3(Num9, 2)+DialArea25Text+MonthAbbrevView[Num]+DialArea25Text+
  StriMessGetStriMess2(Num17);
end;

{$F+}
procedure UpdateDigits(var Arg3; Arg: TStr40);
var
  Dispatch11: TByteArray6;
  Value36: Byte;
  Dispatch12: TByteArray3;
  Temp34: TByteArray2;
  Value37: Byte absolute Dispatch11;
  Num22: Word absolute Dispatch11;
  Idx4: Integer absolute Dispatch12;
  Value38: Byte absolute Dispatch12;
  Num23: Word absolute Dispatch12;
  Temp35: TFields4 absolute Dispatch11;
  Temp36: TFields5 absolute Dispatch11;
  Temp37: TFields6 absolute Dispatch11;
  Temp38: TFields7 absolute Dispatch11;
begin
  UpdateDosUti31(Word(Arg3), Value37);
  if Num22 < 1000 then
  begin
    Inc(Num22, 1900);
  end;
  WriteMemory(CentreCol - 26, 9, CentreCol + 26, 13, CostArea20, CostArea20, 3, 1, HostArea15, Arg);
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(8, 1, 8, 3, 179);
  ColoSeleUpdateColoSele14(8, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(8, 4, Chr(CostArea4));
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Year');
  ColoSeleUpdateColoSele14(17, 1, '1911...2010 (4 digits)');
  ColoSeleUpdateColoSele14(2, 2, 'Month');
  ColoSeleUpdateColoSele14(2, 3, 'Day');
  repeat
    repeat
      repeat
        repeat
          DosUti26GetDosUti2614(10, 1, CostArea22, SetuArea17, 4, 2099, Value37);
        until Num22 >= 1911;
      until Num22 <= 2010;
      WriteMemory(CentreCol - 10, 2, CentreCol + 10, 15, CostArea20, CostArea20, 1, 1, HostArea15, ' Month ');
      for Idx4 := 1 to 12 do
      begin
        ColoSeleUpdateColoSele16(2, Value38, CostArea21, MonthNamesView[Num23]);
      end;
      Value36 := Temp35.v;
      Num23 := DosUti26ClearDosUti26(1, 12, Value36, CostArea23, 1, 0, 0);
      Temp36.v := Value36;
      ColoSeleUpdateColoSele28;
      ColoSeleUpdateColoSele14(10, 2, StriMessClearStriMess(MonthNamesView[Temp36.v], 15));
      repeat
        repeat
          DosUti26GetDosUti2614(10, 3, CostArea22, SetuArea17, 2, 31, Temp37.v);
        until Temp38.v > 0;
      until Temp38.v < 32;
      if DosUti31GetDosUti313(Dispatch11) = 0 then
      begin
        TermKeysUpdateTermKeys8('This is not a valid date', 1);
      end;
    until DosUti31GetDosUti313(Dispatch11) <> 0;
  until DialogsGetDialogs11('Is this date correct '+StriMessGetStriMess3(Temp38.v, 2)+DialArea25Text+
MonthAbbrevView[Temp36.v]+DialArea25Text+StriMessGetStriMess(Num22, 4), 0, 1) <> 0;
  ColoSeleUpdateColoSele28;
  Word(Arg3) := DosUti31GetDosUti314(Dispatch11);
end;

{$F+}
procedure DialogsUpdateDialogs15;
  {$F+}
  procedure DialogsWriteWrite(InnerArg: String);
  var
    Value39: Byte;
    Value34: Byte absolute InnerArg;
    Temp39: TItems15 absolute InnerArg;
  begin
    for Value39 := 1 to Value34 do
    begin
      if ConnArea19 <> 0 then
      begin
        WritReseUpdateDial(Chr(Temp39[Value39]), 0);
      end;
      {$I+}Write(Chr(Temp39[Value39]));
      WritReseUpdateWritRese12;
    end;
  end;

  {$F+}
  procedure DialogsWriteWrite2(var InnerArg2: OpenString; InnerArg: Byte);
  var
    Value40: Byte absolute InnerArg2;
  begin
    Value40 := 0;
    repeat
      FidoArea4 := 32;
      if ConnArea19 <> 0 then
      begin
        while (KeyReady = 0) and (ClosArea157(WritArea15) = 0) do
        begin
          TimeSlicUpdateTimeSlic;
        end;
        if ClosArea157(WritArea15) <> 0 then
        begin
          ClosArea156(WritArea15, FidoArea4);
        end;
      end;
      if KeyReady <> 0 then
      begin
        FidoArea4 := OpCrtGetOpCrt9;
      end;
      WritReseUpdateWritRese12;
      if (Value40 > 0) and (FidoArea4 = 8) then
      begin
        Delete(InnerArg2, Value40, 1);                                { Remove characters from the string. }
        if ConnArea19 <> 0 then
        begin
          WritReseUpdateDial(#8' '#8, 0);
        end;
        Write(#8' '#8);
      end
      else if (Value40 < InnerArg) and (FidoArea4 > 31) then
      begin
        if ConnArea19 <> 0 then
        begin
          WritReseUpdateDial(Chr(FidoArea4), 0);
        end;
        Write(Chr(FidoArea4));                                        { Send the next part of the output. }
        InnerArg2 := InnerArg2+Chr(FidoArea4);
      end;
    until FidoArea4 in [13, 27];
    if ConnArea19 <> 0 then
    begin
      WritReseUpdateDial(#13#10, 0);
    end;
  end;

begin
  WriteMemory(1, 1, ScreenCols, ScreenRows, 7, 7, 0, 0, 7, '');
  CostArea99 := 7;
  ClearWindow;
  ColoSeleUpdateColoSele23;
  DialogsWriteWrite('              '#13#10);
  DialogsWriteWrite('              '#13#10);
  repeat
    DialogsWriteWrite(StriMessGetStriMess35(#28'q4B'#179'QZo'#176'W', 43021));
    DialogsWriteWrite2(LogCArea2Text, 20);
    WriteLn(#10);                                                     { Finish the output line. }
    if FidoArea4 = 27 then
    begin
      ColoSeleUpdateColoSele28;
      Exit;
    end;
    LogCArea2Text := StriHelpGetStriHelp12(LogCArea2Text);
    if (Pos(StriMessGetStriMess35('a'#3#170'a'#164#249'l5'#172#151, 5386), LogCArea2Text) <> 0) or (LogCArea2Text=
  StriMessGetStriMess35('j'#165#5'<',
49817)) then
    begin
      DialogsWriteWrite(StriMessGetStriMess37(#211#165#251#189#255'm<'#211'lK'#244#211#148'9'#18#134#16'r', 39069,
  -1161952599));
    end
    else if Pos(StriMessGetStriMess35('XO'#223#217#220'WV'#137#18'W', 50116), LogCArea2Text) <> 0 then
    begin
      DialogsWriteWrite(StriMessGetStriMess35('B'#231#233'T'#204#220#128#179#140#132'g'#24#138'e'#162, 42328));
      DialogsWriteWrite(StriMessGetStriMess35(#221'V'#171#141#199#209#188'T'#152#174't'#24, 30622));
      DialogsWriteWrite(StriMessGetStriMess35(',_'#175#252#186'n'#175'Iw'#183#206, 8430));
      DialogsWriteWrite(StriMessGetStriMess35(#195#232#195#134#236#217'|X', 33716));
      DialogsWriteWrite(StriMessGetStriMess35(#252'$'#132#178'k'#212#216'f', 78274));
      DialogsWriteWrite(StriMessGetStriMess35(#243#3#17#140#28'8'#250'P'#252'*', 84856));
      DialogsWriteWrite(StriMessGetStriMess37('B'#163#152#213#147#26#145, 64303, -1161944627));
      DialogsWriteWrite(StriMessGetStriMess35('2'#145'nkrqp', 10864));
      DialogsWriteWrite(StriMessGetStriMess35('n'#144#196#230#183#183#175#231#222#216#190'OUq'#166#27, 92566));
      DialogsWriteWrite(StriMessGetStriMess35((#148#181#23#6#8#226#155#205#150#196#210+
  'g&'#234#218#234#151'S'#132#224'TX'), 32522));
      DialogsWriteWrite(StriMessGetStriMess35(#210#248'wk'#201'c'#30'Q~myF'#183'/r'#24, 41774));
      DialogsWriteWrite(StriMessGetStriMess35(#229'*'#176#174#173#251#170#157'U7'#195']:pi'#16#220'we'#189#6'W'#5,
  58400));
      DialogsWriteWrite(StriMessGetStriMess35((#234#3']6%1^'#252'/'#234'V6'#252#216#202+
'#'#239#141#215#205#174#240'g'#148#173#9'{'#166'r'#248), 84527));
      DialogsWriteWrite(StriMessGetStriMess35((#171''''#189#239'@'#185#19#223'|'#251'&'+
  #173#137#185'..'#176#211'T('#231#208+
#203#247#19'='#181#191#181'BM'#215'w'+#6#26'm'#242'v'#206#218#209'zF'#176), 62920));
      UpdateDosUti28(200);
      DialogsWriteWrite(StriMessGetStriMess35(('F'#8#172#152':'#222#151'k'#221'$Z'#186#213+
  #19'qp'#184#128'r?T'#178#231#209#233#222),
47348));
    end
    else if Pos(StriMessGetStriMess35(#227#191' O'#205, 95707), LogCArea2Text) <> 0 then
    begin
      DialogsWriteWrite(StriMessGetStriMess35(('#GG9'#6#184#234';Xh'#234']'#172#249#163'\^'+
#242#191'{'#247'8'#238'I'#20'('#130'T'#196#250'Q'#201'Db'+
#220#132#141#173#185#160'dz'#31#27#143#172#157#234'4'#178#218+
#206'1'#185#2#190#144'w'#172#28#189#181#228#29#238'.'#145#30'}'), 64574));
      DialogsWriteWrite(StriMessGetStriMess35((#143#163#211'$'#239#218'>'#26'Fm'#135#24'{N'+
  #193#230'ecl^'#153'eM'#21'b'#2#216'='),
27982));
    end
    else if (Pos(StriMessGetStriMess35(#14'/y'#190, 49611), LogCArea2Text) <> 0) or (Pos(StriMessGetStriMess35('.'#8'#',
  98226), LogCArea2Text) <> 0) or (
Pos(StriMessGetStriMess35('U'#0'I', 47138), LogCArea2Text) <> 0) or (Pos(StriMessGetStriMess35(#156#204#169#204, 806),
  LogCArea2Text) <> 0) then
    begin
      DialogsWriteWrite(StriMessGetStriMess35((#210't'#183#147'2'#206#251#181#195#31#160+
  #219#228'8'#180'I'#152'X#'#221't'#239+
#164'M'#22'~x'#176#192#15#204'z'#162'Q'#18'.@'#200')tj'#196#157#234'f'), 39037));
      for WritArea38Index := 1 to 25 do
      begin
        DialogsWriteWrite('.');
        UpdateDosUti28(10);
      end;
      for SetuArea9Index := 1 to 3 do
      begin
        for WritArea38Index := 800 to 1500 do
        begin
          RunSoundQ3(WritArea38);
          WaitMillis(2);
          RunSoundQ3(1500 - WritArea38);
          WaitMillis(2);
        end;
      end;
      SoundQUpdateSoundQ18;
      UpdateDosUti28(250);
      DialogsWriteWrite(#13#10+StriMessGetStriMess35(('_'#197#202#223#238'0'#212'D'#18'W'#24#175+
#29'`'#163'['#195'jU9'#212#197#143'#'#200), 56440)+#13#10);
      StopTone;
      UpdateDosUti28(100);
      ColoSeleUpdateColoSele28;
      Exit;
    end
    else if LogCArea2Text<>StriMessGetStriMess35(#237#229'\1'#156#171, 15682) then
    begin
      DialogsWriteWrite('IDENTIFICATION NOT RECOGNIZED BY SYSTEM'#13#10);
      DialogsWriteWrite(StriMessGetStriMess35(('_'#197#202#223#238'0'#212'D'#18'W'#24#175+
  #29'`'#163'['#195'jU9'#212#197#143'#'#200),
56440)+#13#10);
      UpdateDosUti28(100);
      ColoSeleUpdateColoSele28;
      Exit;
    end;
  until LogCArea2Text=StriMessGetStriMess35(#237#229'\1'#156#171, 15682);
  DialogsWriteWrite(StriMessGetStriMess35((#182#184#227#157#145'}o'#1#227#201'O^'#217#252#235+
'+'#20#138#213#143#17#209#210#135#150'Z'#138#225#243'e'#165), 19382));
  DialogsWriteWrite(StriMessGetStriMess35((#253#186#201',u'#194'I'#214#3#189#183#160#217#155'd'+
#232#199'0'#129#28'wd'#135#180'<]'#3'yO'#158), 76319));
  DialogsWriteWrite2(LogCArea2Text, 79);
  WriteLn(#10);                                                       { Finish the output line. }
  if FidoArea4 = 27 then
  begin
    ColoSeleUpdateColoSele28;
  end
  else
  begin
    DialogsWriteWrite(StriMessGetStriMess35((#151'@q>'#179#254#197'x'#213#30#166#175#214#249#160+
#194'6'#26'd'#151'F4.'#251#232'^'#219#243#206#210'F'+#30#247#164#246'C'#192'*P'#166'Zl'#142#147#233#220#202+
'''^'#242'1'#15'P'#174#170'+'#165#128#252#131#236'u'#17), 58255));
    DialogsWriteWrite(StriMessGetStriMess35((#236#201#212'tm'#179#228'1'#130'=hIz'#22'hU\'#155#192'Q'#160+
#204#228#31#141#9#182#137'^J'#206'.'#151'YG`c'#139#221#156'qb'), 82660));
    DialogsWriteWrite2(LogCArea2Text, 79);
    WriteLn(#10);                                                     { Finish the output line. }
    if FidoArea4 = 27 then
    begin
      ColoSeleUpdateColoSele28;
    end
    else
    begin
      DialogsWriteWrite(StriMessGetStriMess35('7'#182#20#133#8#185#235#195#185'l'#232#189#230, 48443));
      UpdateDosUti28(100);
      DialogsWriteWrite(StriMessGetStriMess35((#207'j'#193#211'2b'#10#175#182#195'M['+
  'uV'#187'A/'#227#197'3-'#240#243'jx'), 40993));
      DialogsWriteWrite2(LogCArea2Text, 79);
      WriteLn(#10);                                                   { Finish the output line. }
      if FidoArea4 = 27 then
      begin
        ColoSeleUpdateColoSele28;
      end
      else
      begin
        DialogsWriteWrite(StriMessGetStriMess35((#229#145'OP'#246#248#128#181#166#155#247+
  #220','#31#181#28#0'G'#170'h'#246#248+
'L'#164#177#30'$'#225#240#160'@/3'#28#9#224'3'#223#208#254#245#219'Zy'), 36847));
        DialogsWriteWrite2(LogCArea2Text, 79);
        WriteLn(#10);                                                 { Finish the output line. }
        DialogsWriteWrite(StriMessGetStriMess35(#203'.'#226#169#192#129, 24878));
        UpdateDosUti28(100);
        ColoSeleUpdateColoSele28;
      end;
    end;
  end;
end;

{$F+}
procedure UpdateBuffer;
begin
  if GetSoundQ <> 0 then
  begin
    SetSoundQ2;
    TermKeysUpdateTermKeys8('Music buffer has been flushed', 1);
  end
  else
  begin
    WritArea8Flag := WritArea8 = 0;
    if WritArea8 <> 0 then
    begin
      PhonArea5 := PhonArea5 or 2;
    end
    else
    begin
      PhonArea5 := PhonArea5 and 253;
    end;
    TermKeysUpdateTermKeys8('ANSI music '+StriHelpGetStriHelp12(StriMessGetStriMess27(WritArea8)), 1);
  end;
end;

{$F+}
procedure DialogsUpdateDialogs16;
begin
  if DownArea18Value = 0 then
  begin
    TermKeysUpdateTermKeys8('Autologon is not in use right now', 1);
  end
  else
  begin
    DownArea18Value := 0;
    DownArea25 := 0;
    TermKeysUpdateTermKeys8('Autologon has been disabled', 1);
  end;
end;

end.
