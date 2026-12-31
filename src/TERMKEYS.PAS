{ Terminal keyboard commands. }
{$G+,A+}
unit TermKeys;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, Dialogs, TermScr, DosUti29, FileText, Startup, PhoneUI, PbFiles, InfoText,
  KeybWrit, SeleDire, ClosRes3, FileClos, FileSend, ClosRes7, ConnStar, EntrUser, CommObj, TermEmul, CpuProbe, ClosRe10,
  DosUti24, DosUti26, ColoSele, DosUti28, TermMain, WritRese, SoundQ, DosUti27, TimeSlic, MousAsse, StriMess, StriHelp,
  OpCrt;
type
  TItem = record v: Byte; x: array[1..16] of Byte end;
  TItems = array[0..3822] of TItem;
  TItems2 = array[0..3822] of TStr16;
  TItems3 = array[0..64999] of Byte;
  TItems4 = array[0..1249] of TStr51;
  TItems5 = array[0..1381] of TStr46;
  TFields = record x: array[1..30] of Byte; v: String end;
  TFields2 = record x: array[1..22] of Byte; v: Longint end;
  TFields3 = record x: array[1..30] of Byte; v: Byte end;
  TItem2 = record v: Word; x: array[1..219] of Byte end;
  TItems6 = array[0..293] of TItem2;
  TFields4 = record x: array[1..6] of Byte; v: Word end;
  TFields5 = record x: array[1..2] of Byte; v: Word end;
  TFields6 = record x: array[1..4] of Byte; v: Word end;
  TFields7 = record x: array[1..229] of Byte; v: Longint end;
  TItems7 = array[0..16249] of Pointer;
  PFields = ^TFields7;
  TFields8 = record x: array[1..241] of Byte; v: Longint end;
  PFields2 = ^TFields8;
  TFields9 = record x: array[1..245] of Byte; v: Longint end;
  PFields3 = ^TFields9;
  TItem3 = record v: Byte; x: array[1..3] of Byte end;
  TItems8 = array[0..16249] of TItem3;
  TItem4 = record v: Word; x: array[1..2] of Byte end;
  TItems9 = array[0..16249] of TItem4;
  TFields10 = record x: array[1..847] of Byte; v: Byte end;
  PFields4 = ^TFields10;
  TFields11 = record x: array[1..848] of Byte; v: Byte end;
  PFields5 = ^TFields11;
  PByte = ^Byte;
  TFields12 = record x: array[1..1] of Byte; v: Byte end;
  PFields6 = ^TFields12;
  TFields13 = record x: array[1..15] of Byte; v: Byte end;
  PFields7 = ^TFields13;
  TFields14 = record x: array[1..20] of Byte; v: Byte end;
  PFields8 = ^TFields14;
  TFields15 = record x: array[1..350] of Byte; v: Longint end;
  PFields9 = ^TFields15;
  TFields16 = record x: array[1..349] of Byte; v: Byte end;
  PFields10 = ^TFields16;
  TItem5 = record v: Byte; x: array[1..38] of Byte end;
  TItems10 = array[0..1665] of TItem5;
  TFields17 = record x: array[1..18] of Byte; v: Byte end;
  PFields11 = ^TFields17;
  TFields18 = record x: array[1..981] of Byte; v: Byte end;
  PFields12 = ^TFields18;
  TFields19 = record x: array[1..5] of Byte; v: Byte end;
  PFields13 = ^TFields19;
  TFields20 = record x: array[1..16] of Byte; v: Byte end;
  PFields14 = ^TFields20;
  TFields21 = record x: array[1..19] of Byte; v: Byte end;
  PFields15 = ^TFields21;
  TFields22 = record x: array[1..17] of Byte; v: Byte end;
  PFields16 = ^TFields22;
  TView = record case Byte of 0: (Filler: array[1..1] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..22] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..23] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..25] of Byte; FieldValue4: Byte);
    4: (Filler5: array[1..26] of Byte; FieldValue5: Byte);
    5: (Filler6: array[1..27] of Byte; FieldValue6: Byte);
    6: (Filler7: array[1..28] of Byte; FieldValue7: Byte);
    7: (Filler8: array[1..30] of Byte; FieldValue8: Byte);
    8: (Filler9: array[1..31] of Byte; FieldValue9: Byte);
    9: (Filler10: array[1..32] of Byte; FieldWord: Word);
    10: (Filler11: array[1..34] of Byte; FieldValue10: Byte);
    11: (Filler12: array[1..35] of Byte; FieldValue11: Byte);
    12: (Filler13: array[1..36] of Byte; FieldValue12: Byte);
    13: (Filler14: array[1..37] of Byte; FieldValue13: Byte);
    14: (Filler15: array[1..38] of Byte; FieldValue14: Byte) end;
  TItems11 = array[0..1665] of TView;
  TItem6 = record v: Byte; x: array[1..59] of Byte end;
  TItems12 = array[0..1082] of TItem6;
  TItems13 = array[1..1274] of TStr50;
  TFields23 = record x: array[1..51] of Byte; v: TStr50 end;
  TFields24 = record x: array[1..51] of Byte; v: String end;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  KeysArea7Value: Byte absolute KeysArea7;
  WritArea39Word: Word absolute WritArea39;
  LogCArea2Text: String absolute LogCArea2;
  DownArea6Value: Byte absolute DownArea6;
  StriAreaValue: Byte absolute StriArea;
  DownArea21Word: Word absolute DownArea21;
  WritArea41Ptr: Pointer absolute WritArea41;
  DosStatus: Word absolute DosError;                              { DOS result code }
  InfoArea3Index: Integer absolute InfoArea3;
  KeysArea16View: TStr8 absolute KeysArea16;
  KeysArea17View: TStr8 absolute KeysArea17;
  KeysArea18View: TStr8 absolute KeysArea18;
  KeysArea19View: TStr8 absolute KeysArea19;
  KeysArea14Value: Byte absolute KeysArea14;
  KeysArea15View: TStr8 absolute KeysArea15;
  ClosArea67View: TStr8 absolute ClosArea67;
  ClosArea68View: TStr8 absolute ClosArea68;
  ClosArea69View: TStr8 absolute ClosArea69;
  KeysArea17Value: Byte absolute KeysArea17;
  KeysArea18Value: Byte absolute KeysArea18;
  AllCharsView: TSet32 absolute AllChars;
  DownArea23Text: String absolute DownArea23;
  ClosArea152Value: Byte absolute ClosArea152;
  KeysArea32Value: Byte absolute KeysArea32;
  PhonArea18Text: String absolute PhonArea18;
  KeysArea30Text: String absolute KeysArea30;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  KeysArea35Value: Byte absolute KeysArea35;
  CostArea27Text: String absolute CostArea27;
  SetuArea110Value: Byte absolute SetuArea110;
  WritArea33Value: Byte absolute WritArea33;
  WritArea34Value: Byte absolute WritArea34;
  WritArea47Value: Byte absolute WritArea47;
  ClosArea149Text: String absolute ClosArea149;
  PhonArea3Ptr: Pointer absolute PhonArea3;
  KeysArea27Count: Longint absolute KeysArea27;
  WritArea39Index: Integer absolute WritArea39;
  KeysArea26Value: Byte absolute KeysArea26;
  PhonArea38View: TFileB absolute PhonArea38;
  KeysArea9Value: Byte absolute KeysArea9;
  ScrArea43Value: Byte absolute ScrArea43;
  KeysArea39Value: Byte absolute KeysArea39;
  UtilityCharsView: TSet32 absolute UtilityChars;
  DialArea29Value: Byte absolute DialArea29;
  KeysArea23View: TStr8 absolute KeysArea23;
  PbSeArea411View: TFile absolute PbSeArea411;
  PbSeArea411View2: TFileB absolute PbSeArea411;
  PhonAreaCount: Longint absolute PhonArea;
  SetuArea9Index: Integer absolute SetuArea9;
  KeysArea40Value: Byte absolute KeysArea40;
  PhonArea3Count: Longint absolute PhonArea3;
  PhonArea4Count: Longint absolute PhonArea4;
  PhonArea4Ptr: Pointer absolute PhonArea4;
  WritArea5Value: Byte absolute WritArea5;
  WritArea38Index: Integer absolute WritArea38;
  KeysArea37Value: Byte absolute KeysArea37;
  WritArea118Value: Byte absolute WritArea118;
  WritArea15Ptr: Pointer absolute WritArea15;
  CostArea16View2: TItems absolute CostArea16;
  CostArea16View: TItems2 absolute CostArea16;
  StarArea8View: TItems3 absolute StarArea8;
  KeysArea25View: TItems3 absolute KeysArea25;
  CostArea70View: TItems4 absolute CostArea70;
  ModeArea73View: TItems5 absolute ModeArea73;
  ImpoArea11View: TItems6 absolute ImpoArea11;
  ImpoArea12View: TItems6 absolute ImpoArea12;
  LogCArea2View: TItems3 absolute LogCArea2;
  PbFiArea8View: TItems7 absolute PbFiArea8;
  DownArea40View: TItems5 absolute DownArea40;
  HostArea28View: TItems8 absolute HostArea28;
  HostArea26View: TItems9 absolute HostArea26;
  KeysArea33View: TItems10 absolute KeysArea33;
  CostArea24View7: TItems11 absolute CostArea24;
  PbSeArea370View3: TItems12 absolute PbSeArea370;
  HostArea41View: TItems12 absolute HostArea41;
function TermKeysGetTermKeys2(Arg: Byte): Byte;
function TermKeysGetTermKeys3: String;
procedure TermKeysUpdateTermKeys4;
procedure TermKeysUpdateTermKeys5;
function TermKeysGetTermKeys4: TStr20;
function TermKeysGetTermKeys5(Arg: Byte): String;
procedure TermKeysUpdateTermKeys6;
procedure ReadTimeTermKeys;
function TermKeysGetTermKeys6: Byte;
procedure TermKeysSetReset(var Arg2; Arg3: Longint; Arg4: Word; Arg5: Longint; Arg6: Word; Arg7: Longint; Arg: Word);
procedure TermKeysSetReset2(var Arg);
procedure WriteTermKeys;
procedure ReadTimeClose;
procedure TermKeysSetClose;
function TermKeysGetTermKeys7(Arg8: String; var Arg): Byte;
function FindTermKeys(Arg: Byte): String;
function TermKeysGetTermKeys8(var Arg7: OpenString; Arg: Word): Byte;
function TermKeysGetTermKeys9(Arg: TByteArray8): String;
procedure ClearTermKeys(Arg8: TStr20; var Arg);
procedure ReadTermKeys(Arg: Byte);
function TermKeysGetTermKeys10: Byte;
function TermKeysGetTermKeys11(Arg: TByteArray8): Byte;
function TermKeysGetTermKeys12(Arg8: String; Arg: TByteArray8): Byte;
function TermKeysFindTermKeys(Arg: String): Byte;
function TermKeysFindTermKeys2(Arg: String): Byte;
function TermKeysSetReset3(Arg: String): Byte;
function SetTermKeys(Arg7: String; Arg: Byte): Byte;
function CreateTermKeys(var Arg): Byte;
procedure TermKeysUpdateTime(Arg8: Byte; Arg: Longint);
procedure TermKeysUpdateTermKeys7(Arg: String);
procedure TermKeysUpdateTermKeys8(Arg7: String; Arg: Byte);
procedure TermKeysUpdateTermKeys9(Arg8: String; Arg7: Word; Arg: Byte);
procedure TermKeysUpdateTermKeys10(var Arg9; Arg5: Word; var Arg8; var Arg);
function TermKeysGetTermKeys13(Arg: String): String;
function TermKeysGetTermKeys14(Arg: TStr30): TStr30;
function TermKeysGetTermKeys15(Arg: TStr50): TStr50;
function TermKeysGetTermKeys16: Word;
procedure TermKeysUpdateTermKeys11(Arg: Byte);
procedure TermKeysUpdateTermKeys12;
procedure TermKeysUpdateTermKeys13;
procedure TermKeysSetWrite(Arg: Word);
function TermKeysSetClose2(var Arg8; Arg: TStr79): Byte;
procedure SetCapture(Arg: Byte);
function TermKeysGetTermKeys17(var Arg9; Arg6: TStr80; Arg8: Byte; Arg: TSet32): Word;
function TermKeysGetTermKeys18(var Arg6; Arg7: TStr80; Arg: Byte): Byte;
procedure ClearLoad(Arg: TStr8);
procedure TermKeysUpdateTermKeys14;
function TermKeysSetReset4(Arg: TStr79): Byte;
procedure UpdateTransfer(Arg: Byte);
function TermKeysGetTermKeys19(Arg: String): String;
function TermKeysGetTermKeys20(Arg: String): String;
procedure TermKeysUpdateTermKeys15(Arg: Byte);
procedure TermKeysUpdateConvert(Arg: String);
procedure TermKeysUpdateKey;
function TermKeysGetTermKeys21(Arg: Byte): TStr5;
function GetLine(Arg: Word): TStr30;
procedure TermKeysCloseClose;
procedure TermKeysUpdateError;
procedure TermKeysUpdateTermKeys16(Arg9: Byte; Arg5: Byte; Arg8: TStr1; Arg: TStr80);
procedure TermKeysUpdateSelect(var Arg);
procedure TermKeysUpdateTermKeys17;
procedure TermKeysUpdateDirectory(Arg7: String; Arg: Byte);
procedure UpdateKeyboard;
implementation

{$F+}
function TermKeysGetTermKeys2(Arg: Byte): Byte;
var
  Total: TStr16;
begin
  TermKeysGetTermKeys2 := 1;
  if (CostArea16View2[Arg].v = 0) or (SetuArea7 <> 187) then
  begin
    Exit;
  end;
  Total := DialogsGetDialogs19(' Access password ');
  if Total<>StriMessGetStriMess35(CostArea16View[Arg], 542323) then
  begin
    TermKeysUpdateTermKeys8('Contact your Administrator/Supervisor', 1);
    TermKeysGetTermKeys2 := 0;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

{$F+}
function TermKeysGetTermKeys3: String;
begin
  if (SetuArea7 = 187) and (KeysArea38 = 2) then
  begin
    Randomize;
    WritArea38 := Random(2);
    if WritArea38 = 0 then
    begin
      TermKeysGetTermKeys3 := '';
    end
    else
    begin
      TermKeysGetTermKeys3 := '.';
    end;
  end
  else
  begin
    TermKeysGetTermKeys3 := '';
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys4;
var
  Value: Byte;
  Num: TByteArray1;
begin
  Randomize;
  Value := Random(3);
  if (KeysArea7Value = 0) and (Value = 1) and (KeysArea20 - KeysArea28 > 1) and (KeysArea38 <> 2) and (
  DosUti28GetDosUti28(5)>10) then
  begin
    KeysArea7Value := 1;
    WritArea39Word := 1000;
    if (StarArea4>0) and (WritArea39Word + 2906>StarArea4) then
    begin
      KeysArea38 := 2;
    end;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys5;
begin
  if SetuArea7 = 187 then
  begin
    LogCArea2Text := StriMessGetStriMess39(StriMessGetStriMess17(StartupGetStartup2(1, 1)));
  end
  else if DownArea6Value in [1..2] then
  begin
    LogCArea2Text := TermKeysGetTermKeys4+'/'+StriMessGetStriMess39(StriMessGetStriMess13(StriMessGetStriMess35(
  KeysArea36, 666), [32], 95));
  end
  else if KeysArea28 + 21 < KeysArea20 then
  begin
    LogCArea2Text := 'Expired_'+StriMessGetStriMess2(KeysArea20 - KeysArea28)+'_days_'+StriMessGetStriMess39(
  StriMessGetStriMess13(StriMessGetStriMess35(KeysArea36, 666), [32], 95));
  end
  else
  begin
    LogCArea2Text := StriMessGetStriMess2(KeysArea28 + 21 - KeysArea20)+'_days_left_'+StriMessGetStriMess39(
  StriMessGetStriMess13(StriMessGetStriMess35(KeysArea36, 666), [32], 95));
  end;
  if StriAreaValue <> 0 then
  begin
    ReadTimeTermKeys;
  end;
end;

{$F+}
function TermKeysGetTermKeys4: TStr20;
begin
  if SetuArea7 = 187 then
  begin
    TermKeysGetTermKeys4 := StriMessGetStriMess37(#175#141#15#190#140#22#23#187#170#255#202#147, 9710, -1161939719);
  end
  else
  begin
    case DownArea6Value of
      0:
        begin
          TermKeysGetTermKeys4 := StriMessGetStriMess37(#219#209#185'4'#175'gb['#153, 20308, -1161937784);
        end;
      1:
        begin
          TermKeysGetTermKeys4 := StriMessGetStriMess37(#250#187'"'#130, 94687, -1161945068);
        end;
      2:
        begin
          TermKeysGetTermKeys4 := StriMessGetStriMess37(#228'p'#237'"', 32819, -1161944632);
        end;
    end;
  end;
end;

{$F+}
function TermKeysGetTermKeys5(Arg: Byte): String;
var
  Value: Byte;
begin
  Randomize;
  Value := Random(5);
  case Value of
    0:
      begin
        LogCArea2Text := StriMessGetStriMess37(('x'#129#205#188'}'#137#16#243's'#151#195+
  'PX;~'#155#3#240'7'#137#165#1' '), 15462,
-1161946097);
      end;
    1:
      begin
        LogCArea2Text := StriMessGetStriMess37(#149#130#135#197#245'K'#224'W_'#150'>'#239#233#175'z', 67962, -1161950311);
      end;
    2:
      begin
        LogCArea2Text := StriMessGetStriMess37('L'#3#227'bH'#211'!'#134#222#202'!'#29'1'#199#192#204#165#134'R', 38521,
  -1161947043);
      end;
    3:
      begin
        LogCArea2Text := StriMessGetStriMess37('Q'#230'mx'#246#129#218#135#148'@'#2#191'7ck'#222#166#152, 39382,
  -1161947593);
      end;
    4:
      begin
        LogCArea2Text := StriMessGetStriMess37(#157'r,/pm-'#246#4'C'#224#235'n'#138#220#178'*'#161'R', 55155,
  -1161949713);
      end;
  end;
  if Arg <> 0 then
  begin
    if SetuArea7 = 187 then
    begin
      TermKeysGetTermKeys5 := '{'+StriMessGetStriMess39(LogCArea2Text)+','+StriMessGetStriMess39(KeysArea4)+',+'+
  StriMessGetStriMess39(StriMessGetStriMess13(StriMessGetStriMess17(StartupGetStartup2(1,
1)), [32], 95))+'}{}';
    end
    else if DownArea6Value in [1..2] then
    begin
      TermKeysGetTermKeys5 := '{'+StriMessGetStriMess39(LogCArea2Text)+','+StriMessGetStriMess39(KeysArea4)+','+
  TermKeysGetTermKeys4+'_'+StriMessGetStriMess39(StriMessGetStriMess13(StriMessGetStriMess35(
KeysArea36, 666), [32], 95))+'}{}';
    end
    else if KeysArea28 + 21 < KeysArea20 then
    begin
      TermKeysGetTermKeys5 := '{'+StriMessGetStriMess39(LogCArea2Text)+','+StriMessGetStriMess39(KeysArea4)+',Expired_'+
  StriMessGetStriMess2(KeysArea20 - KeysArea28)+'_days_'+
StriMessGetStriMess39(StriMessGetStriMess13(StriMessGetStriMess35(KeysArea36, 666), [32], 95))+'}{}';
    end
    else
    begin
      TermKeysGetTermKeys5 := '{'+StriMessGetStriMess39(LogCArea2Text)+','+StriMessGetStriMess39(KeysArea4)+','+
  StriMessGetStriMess2(KeysArea28 + 21 - KeysArea20)+'_days_left_'+
StriMessGetStriMess39(StriMessGetStriMess13(StriMessGetStriMess35(KeysArea36, 666), [32], 95))+'}{}';
    end;
  end
  else if SetuArea7 = 187 then
  begin
    TermKeysGetTermKeys5 := LogCArea2Text+','+KeysArea4+','+StriMessGetStriMess17(StartupGetStartup2(1, 1))+','+
  PbSeArea348+',Registered';
  end
  else if DownArea6Value in [1..2] then
  begin
    TermKeysGetTermKeys5 := LogCArea2Text+','+KeysArea4+','+TermKeysGetTermKeys4+','+StriMessGetStriMess35(KeysArea36,
  666);
  end
  else if KeysArea28 + 21 < KeysArea20 then
  begin
    TermKeysGetTermKeys5 := LogCArea2Text+','+KeysArea4+','+PbSeArea351+','+PbSeArea348+',Expired_'+StriMessGetStriMess2(
  KeysArea20 - KeysArea28)+'_days_'+StriMessGetStriMess35(
KeysArea36, 666);
  end
  else
  begin
    TermKeysGetTermKeys5 := LogCArea2Text+','+KeysArea4+','+PbSeArea351+','+PbSeArea348+','+StriMessGetStriMess2(
  KeysArea28 + 21 - KeysArea20)+'_days_left_'+StriMessGetStriMess35(
KeysArea36, 666);
  end;
  if StriAreaValue <> 0 then
  begin
    ReadTimeTermKeys;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys6;
begin
  WritArea41 := MemL[0: 4];
  WritArea42 := MemL[0: 12];
  Inc(KeysArea29);
end;

{$F+}
procedure ReadTimeTermKeys;
begin
  GetTime(WritArea38, SetuArea9, DownArea21Word, WritArea39Word);     { Read the system clock. }
  GetDate(WritArea38, SetuArea9, DownArea21Word, WritArea39Word);
  Inc(WritArea38);
  if WritArea38 = 1001 then
  begin
    ClosArea72 := GetWritRese(FidoArea4);
  end;
  ReadTimeTermKeys;
end;

{$F+}
function TermKeysGetTermKeys6: Byte;
var
  Temp: TByteArray3;
  Value2: Byte absolute Temp;
  Num2: Word absolute Temp;
begin
  TermKeysGetTermKeys6 := 0;
  Exit;
  asm
    mov ah,9
    mov al,$13
    mov bx,$FFFF
    mov dx,$1672
    mov si,$4647
    mov di,$4A4D
    int 3
    mov word ptr Value2,ax
  end;
  if Num2 = 25 then
  begin
    TermKeysGetTermKeys6 := 1;
  end;
end;

{$F+}
procedure TermKeysSetReset(var Arg2; Arg3: Longint; Arg4: Word; Arg5: Longint; Arg6: Word; Arg7: Longint; Arg: Word);
var
  Num: Word;
  Temp2: Longint;
  Total2: Real;
  Num3: Word;
  Total: Longint;
  Dispatch5: Real;
  Temp3: Real;
  Total3: Longint;
  Dispatch9: Real;
  Temp4: Real;
  Dispatch12: Real;
  Temp5: Real;
  Dispatch15: Real;
  Temp6: Real;
  Value3: Byte;
  Temp7: TByteArray3;
  Total4: Longint;
  Dispatch19: Word;
  Dispatch20: Longint;
  Temp8: Real;
  Dispatch22: Word;
  Dispatch23: Longint;
  Num4: Word;
  Total5: Longint;
  Dispatch26: Real;
  Num5: Word;
  Total6: Longint;
  Dispatch29: Real;
  Temp9: Real;
  Dispatch32: Real;
  Temp10: Real;
  Dispatch35: Real;
  Temp11: Real;
  Temp12: TByteArray52;
  Value4: Byte;
  Temp13: Real absolute Temp2;
  Temp14: Real absolute Total;
  Temp15: Real absolute Total4;
  Temp16: Real absolute Dispatch20;
  Temp17: Real absolute Dispatch23;
  Temp18: Real absolute Total5;
  Temp19: TStr50 absolute Temp12;
  Num6: Word absolute Temp7;
  Temp20: Real absolute Total6;
  Temp21: Real absolute Arg;
  Temp22: Real absolute Arg6;
  Temp23: Real absolute Arg4;
begin
  KeysArea := 1;
  DosUti28ReadTimeDosUti28(1);
  Temp2 := -1610612588;
  Num := 8898;
  Total2 := Temp13;
  Temp14 := Temp13;
  Dispatch5 := Temp13;
  Temp3 := Temp13;
  Dispatch9 := Temp13;
  Temp4 := Temp13;
  Dispatch12 := Temp13;
  Dispatch15 := Temp13;
  Temp6 := Temp13;
  Temp15 := Temp13;
  Temp16 := Temp13;
  Temp17 := Temp13;
  Temp18 := Temp13;
  Temp18 := Temp13;
  Dispatch26 := Temp13;
  Dispatch29 := Temp13;
  Temp9 := Temp13;
  Dispatch32 := Temp13;
  Dispatch35 := Temp13;
  Temp11 := Temp13;
  WriteMemory(8, 2, 72, 7, 112, 112, 3, 0, 240, StriMessGetStriMess35(
  '`'#201#140#183#13#10#217#28#181#158#194#212#182#206#230'<', 23456));
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele14(3, 2, StriMessGetStriMess35((#240#233'Y'#255#155#227#132'#r'#199't'#212#141#169+
'm'#204'='#243#232#205#209#184'f'#25#19'eMh?'+'%'#159'3xX'#11'*)Gc'#176'^'#14#169#27+
#192'T'#156#208#15#208'I'#161#0#139#182#200#249']'#164), 3476));
  ColoSeleUpdateColoSele14(2, 3, StriMessGetStriMess35(('{'#206's'#168#198#165'}>9w'#130#173'Oi^'+
  #240#138'R0'#231'+'#30#23#224#254#210'b1<'#186+
'T'#203#154#194'qI'#28#200#8'yH''"'#30#2+'5'#12'6 '#20#231#19'V'#157#229'Z'#139'K'#204']'#201), 1111222));
  UpdateDosUti28(90);
  ImpoArea := 0;
  FileMode := 194;
  { Associate the file with its DOS name. }
  Assign(TFile(Arg2), PhonArea17+StriMessGetStriMess35(#11#5#249, 1932));
  SetFAttr(TFile(Arg2), 32);
  Reset(TFile(Arg2), 1);
  if IOResult <> 0 then
  begin
    Assign(TFile(Arg2), PhonArea17+StriMessGetStriMess35('^Uy', 1931));
    SetFAttr(TFile(Arg2), 32);
    Reset(TFile(Arg2), 1);
    if IOResult <> 0 then
    begin
      TermKeysUpdateTermKeys8(StriMessGetStriMess35((#196#20'`C*'#204#242#137#202#29']'#138'd'#8+
#211#182'k'#237#187'K'#219'/a'#228#28#142#178#137#149+#127#0'_'#18'{pR'#168#192#10#219'>'#227'b'#138+
#219#156#200'=&n?'#188'Se'#149#13'S'#229'J'), 9876), 1);
      ColoSeleUpdateColoSele28;
      Exit;
    end;
  end;
  Temp2 := 1981942677;
  Num := 15979;
  Temp10 := Temp21;
  Temp19 := StriMessGetStriMess37(('1'#27#174'='#191#194#210#228'T'#198']'#17'};J'#132'V8'#151+
#158'M6F'#236#231#158#241#207#2#251#164#19'@'#203#145#131#226#246'j'+#175'Y'#28#178#224#171#169'b'#155#166+
#16'N'#193#223#140#132#233':'#127'A'+#163'J'#174#24's'#163#217'C'#232#145#173#131'@VI'#139#252'Q'#181'Q'), 64555,
-1161890383);
  Total2 := 1485845.781666 * Temp13 * 2313.412 * Temp14;
  Total4 := -1305670004;
  Num6 := 11043;
  Total6 := -1752346484;
  Num5 := 4246;
  Dispatch20 := -1099511410;
  Dispatch19 := 6525;
  Temp19 := StriMessGetStriMess37((#2'a'#224','#141#140'e'#246#0'Nr'#154#155#16'>'+
#14#128#221'q'#204'2'#226#248#229'9(0'#155'T'#208#155+#255'.BS'#193#150#193'6'#30'@6GR'#177#192#161+
#180'F'#190#244'e'#224#132#147'>'#254' f '#229#8#149), 10171, -1161916241);
  Dispatch23 := -68719219;
  Dispatch22 := 30136;
  Total5 := 446676620;
  Num4 := 4247;
  Temp5 := Temp22;
  Total3 := -39313;
  Temp8 := Temp23;
  Total := 252755860;
  Num3 := 29098;
  Temp19 := StriMessGetStriMess37((#143#203'G'#225'c'#153#228'Uk'#16'<'#175'$G'#184#136'3'#197+
'v'#30'y'#17#173#228#209#1#2#235'9'#223',#5'#177#238#223+'-rO'#242'B'#136#252'p'#146'('#141#164#213#199#182'p'#217'_'+
'>r'#31#129#150#238'b1'#26'hbL&dEl'#254#221), 70068, -1161915127);
  Temp10 := Temp10 * Temp20 - Temp8;
  Dispatch5 := 235845.7666633 * Temp20 * Temp21;
  Temp3 := 44545.7816663/Dispatch5 * Total2 + Temp14;
  if Temp13 + Temp10<=Dispatch5 then
  begin
    Temp4 := Dispatch5 + Temp3;
  end
  else
  begin
    Total2 := Total2 * Dispatch5 - Temp20 + Temp21;
  end;
  Dispatch26 := (Random(59685)) * Temp3;
  Temp19 := StriMessGetStriMess37(('3'#12#162#127#129#15'cM'#194'V'#252'b'#20'8K'#148#216'Y'+
'b'#160#150#212#239'kD'#132#236'+'#6#10#158'!'#146#216'QL4'+
'>'#17'A'#228'D'#199#179#25'f'#209'WQ'#225'*'#234#164#187'6'#21+
#243'v'#226#247'rP'#172'h'#168#160#139'pX)'#24#197'B'#244#167), 33652, -1161888533);
  if Temp5>89873.12948 then
  begin
    Total6 := -453118828;
    Num5 := 22011;
  end;
  Temp8 := Temp10 * Temp20 - Temp21;
  Temp16 := Temp8;
  Temp19 := StriMessGetStriMess37(('f'#177#185#11#215#160#131'K'#222'`'#141'~-'#208'f'#162+
#137'd'#222#145#172#163#182'^q'#239#140#27#7#140'#'#250'h'+#226#251#21#210#234'a'#249#166'3'#189#17'!$'#18#201#168'N'+
#164#156#156'z'#184#16#15#180#131#155#7#26'X'#144#192#217#231), 59228, -1161893681);
  Dispatch29 := KeysArea20;
  Temp19 := StriMessGetStriMess37((#247#148''''#237'('#232#215'K8'#166',Q'#145#227#6+
'j;'#252#27#149#162'z'#169'8'#232'R#H'#127'1'#174+')7o'#8#181'T?fT'#16#225#191'w'#213#156+
'7'#255'T'#168'%7u9'#229#197#5#213'?k'#164#233), 77549, -1161914849);
  WritArea41Ptr := nil;
  {$I+}WritArea41 := FileSize(TFile(Arg2)) - 1;                       { Get the file length in records. }
  ClosArea71 := 6;
  ClosArea72 := 0;
  Value3 := 0;
  Temp19 := StriMessGetStriMess37((#231#194'07'#186#148'O'#178#17'''O)'#251#221'z'#200+
#160#188#210#133#17'='#220#164#131#219#29#158#223':'#133''''+#235#185#175'AV~'#218#182'.'#166#195#163#183#22#185#14+
'm'#205'\'#241#7#187'|'#253'R0'#130'p'#140' 1e'), 9340, -1161912801)+StriMessGetStriMess2(DosUti28GetDosUti28(1))+' '+
  StriMessGetStriMess37(
#16#129''''#164'@'#218#181'bv'#162, 27248, -1161940885);
  ColoArea12 := 0;
  ColoSeleUpdateColoSele12(15, 8, 65, 8, 11, 220);
  ColoSeleUpdateColoSele12(15, 9, 65, 11, 3, 176);
  ColoSeleUpdateColoSele12(15, 12, 65, 12, 11, 223);
  Temp19 := StriMessGetStriMess37(('`w'#191#131#139#7#234#219'`'#140'RW'#188'+'#182'Q'#171+
'v'#199#162'j'#159'rd'#129#187#191#14'R'#223'2I'#228'X'+'F1,'#228'I'#146#153#130#26'#'#251#154'2'#253#214'p'#205+
#237'v4'#21'p'#12#174#142'~Jq['#236'+wh'#128), 63195, -1161894718);
  repeat
    repeat
      repeat
        repeat
          repeat
            repeat
              if WritArea41=666666 then
              begin
                StartTone(2827);
                Value4 := TermKeysGetTermKeys6;
              end;
              Dispatch29 := Dispatch29 * Temp9 + (Total3);
              if WritArea41 mod 200=0 then
              begin
                Inc(Value3);
                if Value3 > 51 then
                begin
                  ColoSeleUpdateColoSele12(15, 9, 65, 11, 3, 176);
                  Value3 := 1;
                end;
                ColoSeleUpdateColoSele12(15, 9, Value3 + 14, 11, 3, 177);
              end;
              if WritArea41>27875 then
              begin
                Seek(TFile(Arg2), WritArea41);                        { Position the file before the next transfer. }
                Read(TFileB(Arg2), FidoArea4);
              end
              else
              begin
                WaitMillis(1);
              end;
              Dispatch32 := (FidoArea4 * 25) + Dispatch32;
              Dec(WritArea41);
              case ClosArea71 of
                6:
                  begin
                    if StarArea8View[ClosArea71] = FidoArea4 then
                    begin
                      Dec(ClosArea71);
                    end;
                  end;
              else
                if StarArea8View[ClosArea71] = FidoArea4 then
                begin
                  Dec(ClosArea71);
                end
                else
                begin
                  ClosArea71 := 6;
                end;
              end;
              Total3 := UpdateCrc32(FidoArea4, Total3);
            until (ClosArea71 = 0) or (WritArea41=0) or (ClosArea72 <> 0);
          until Temp15<553745.561;
        until Temp16>7823.466;
      until Temp17<587863.173;
    until Temp20<575498.545;
  until Temp18>2213.494;
  ColoArea12 := 1;
  ColoSeleUpdateColoSele28;
  CostArea99 := 7;
  ClearWindow;
  KeysArea := 0;
end;

{$F+}
procedure TermKeysSetReset2(var Arg);
begin
  WriteMemory(CentreCol - 20, ScreenRows shr 1 - 1, CentreCol + 20, ScreenRows shr 1 + 1, CostArea20, CostArea21, 3, 1,
  HostArea15, ' Please wait ');
  ColoSeleUpdateColoSele22;
  CostArea99 := CostArea21;
  UpdateDosUti28(100);
  ImpoArea := 0;
  FileMode := 194;
  { Associate the file with its DOS name. }
  Assign(TFile(Arg), PhonArea17+StriMessGetStriMess35(#11#5#249, 1932));
  SetFAttr(TFile(Arg), 32);
  {$I-}Reset(TFile(Arg), 1);
  if IOResult <> 0 then
  begin
    Assign(TFile(Arg), PhonArea17+StriMessGetStriMess35('^Uy', 1931));
    SetFAttr(TFile(Arg), 32);
    Reset(TFile(Arg), 1);
    if IOResult <> 0 then
    begin
      TermKeysUpdateTermKeys8('Could not open TERMINAT.EXE', 1);
      ColoSeleUpdateColoSele28;
      Exit;
    end;
  end;
  WritArea41Ptr := nil;
  {$I+}WritArea41 := FileSize(TFile(Arg)) - 1;                        { Get the file length in records. }
  ClosArea71 := 6;
  ClosArea72 := 0;
  repeat
    if WritArea41 mod 90=0 then
    begin
      Write(#254);
    end;
    Seek(TFile(Arg), WritArea41);
    Read(TFileB(Arg), FidoArea4);
    Dec(WritArea41);
    case ClosArea71 of
      6:
        begin
          if KeysArea25View[ClosArea71] = FidoArea4 then
          begin
            Dec(ClosArea71);
          end;
        end;
    else
      if KeysArea25View[ClosArea71] = FidoArea4 then
      begin
        Dec(ClosArea71);
      end
      else
      begin
        ClosArea71 := 6;
      end;
    end;
  until (ClosArea71 = 0) or (WritArea41=0) or (ClosArea72 <> 0);
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure WriteTermKeys;
begin
  ColoArea36 := 0;
  ClearWindow;
  ColoSeleUpdateColoSele21;
  { Finish the output line. }
  WriteLn(StriMessGetStriMess37(('L{'#150'a'#0#10#229'.'#220#128#219#234'D'#178'o'#206#249#226's'#202+
'Y'#136#229'y@'#244#142'e'#193#156#254#214')P'#172'z66]'#7), 79546, -1161929408));
  WriteLn(StriMessGetStriMess37((#9#218'p$'#238#11'y'#201#202#193#146#234+#18#4#26#189#160#17#191' '#209#222#11'y'+
'`'#159'$'#13#148't_B>'#19#133's'+'M'#12'?n'#240#130#198'U'#222'y'#19#240#9), 74805, -1161907763));
end;

{$F+}
procedure ReadTimeClose;
var
  Num: Word;
  Temp: Word;
  Temp2: Word;
  Addr: Word;
  Dispatch33: TFile;
  Value2: Byte absolute Temp;
begin
  GetTime(Num, Temp, Temp2, Addr);                                    { Read the system clock. }
  if Value2 in [1..30, 40..60] then
  begin
  end
  else
  begin
    Assign(Dispatch33, PhonArea17+StriMessGetStriMess35('I'#155#137, 1928));
    SetFAttr(Dispatch33, 32);
    {$I-}Rewrite(Dispatch33, 128);
    Close(Dispatch33);
    WriteTermKeys;
    Halt(254);
  end;
end;

{$F+}
procedure TermKeysSetClose;
var
  Dispatch31: TFile;
begin
  DownArea15 := 1;
  { Associate the file with its DOS name. }
  Assign(Dispatch31, PhonArea17+StriMessGetStriMess35('I'#155#137, 1928));
  SetFAttr(Dispatch31, 32);
  Rewrite(Dispatch31, 128);
  Close(Dispatch31);
  WriteTermKeys;
  Halt(255);
end;

{$F+}
function TermKeysGetTermKeys7(Arg8: String; var Arg): Byte;
var
  Value5: Byte;
  Num7: TByteArray1;
begin
  TermKeysGetTermKeys7 := 0;
  for Value5 := 1 to 10 do
  begin
    if Pos(CostArea70View[Value5], Arg8) = 1 then                     { Locate the text in the string. }
    begin
      TermKeysGetTermKeys7 := 1;
      Byte(Arg) := Value5;
      Break;
    end;
  end;
end;

{$F+}
function FindTermKeys(Arg: Byte): String;
var
  Temp24: TStr129;
  Temp25: TByteArray44;
  Temp26: TByteArray4;
  Temp27: TStr128 absolute Temp24;
  Temp28: TByteArray43 absolute Temp25;
  Temp29: TFields absolute Temp25;
  Temp30: TFields2 absolute Temp25;
  Temp31: TFields3 absolute Temp25;
begin
  FindTermKeys := '';
  Temp27 := StriMessGetStriMess12(ModeArea73View[Arg], [32]);
  if (Pos('?', Temp24) <> 0) or (Pos('*', Temp24) <> 0) then          { Locate the text in the string. }
  begin
    FindFirst(Temp24, 32, SearchRec(Temp28));
    if DosStatus = 0 then
    begin
      FindTermKeys := StriHelpGetStriHelp8(ClosRe10GetClosRe102(Temp24))+Temp29.v;
    end
    else
    begin
      FindTermKeys := Temp24;
    end;
    WritArea41Ptr := nil;
    while DosStatus = 0 do                                            { Check the DOS return code. }
    begin
      if Temp30.v>WritArea41 then
      begin
        Val(Copy(Temp29.v, Temp31.v - 2, 255), WritArea42, InfoArea3Index);
        if InfoArea3 = 0 then
        begin
          FindTermKeys := StriHelpGetStriHelp8(ClosRe10GetClosRe102(Temp24))+Temp29.v;
          WritArea41 := Temp30.v;
        end;
      end;
      FindNext(SearchRec(Temp28));                                    { Continue the directory search. }
    end;
  end
  else
  begin
    FindTermKeys := Temp24;
  end;
end;

{$F+}
function TermKeysGetTermKeys8(var Arg7: OpenString; Arg: Word): Byte;
var
  Dispatch12: TStr50;
  Value6: Byte;
  Value7: Byte;
  Value8: Byte absolute Dispatch12;
  Temp32: TItems3 absolute Dispatch12;
begin
  TermKeysGetTermKeys8 := 0;
  Dispatch12 := StriMessGetStriMess17(Arg7);
  KeysArea16View := StriMessGetStriMess2(Arg);
  KeysArea17View := '0';
  KeysArea18View := '0';
  KeysArea19View := '0';
  KeysArea14Value := 0;
  KeysArea15View := KeysArea16;
  ClosArea67View := '0';
  ClosArea68View := '0';
  ClosArea69View := '0';
  ClosArea72 := 1;
  for Value6 := 1 to Value8 do
  begin
    if not (Temp32[Value6] in [42, 46..58]) then
    begin
      ClosArea72 := 0;
    end;
  end;
  if ClosArea72 <> 0 then
  begin
    Value6 := Pos(':', Dispatch12);                                   { Locate the text in the string. }
    if Value6 > Integer(Pos('/', Dispatch12)) then
    begin
      ClosArea72 := 0;
    end
    else
    begin
      if Value6 <> 0 then
      begin
        KeysArea16View := Copy(Dispatch12, 1, Value6 - 1);
      end;
      Delete(Dispatch12, 1, Value6);                                  { Remove characters from the string. }
      Value6 := Pos('/', Dispatch12);
      if Value6 <> 0 then
      begin
        KeysArea17View := Copy(Dispatch12, 1, Value6 - 1);
      end
      else
      begin
        KeysArea17View := StriMessGetStriMess2(ImpoArea11View[CostArea93].v);
      end;
      if KeysArea17Value = 0 then
      begin
        KeysArea17View := '*';
      end;
      Delete(Dispatch12, 1, Value6);                                  { Remove characters from the string. }
      Value7 := Pos('.', Dispatch12);
      if Value7 = 0 then
      begin
        KeysArea18View := Dispatch12;
      end
      else
      begin
        if Value6 = 0 then
        begin
          KeysArea18View := StriMessGetStriMess2(ImpoArea12View[CostArea93].v);
        end
        else
        begin
          KeysArea18View := Copy(Dispatch12, 1, Value7 - 1);          { Extract the required part of the string. }
        end;
        KeysArea19View := Copy(Dispatch12, Value7 + 1, 255);
      end;
      if KeysArea18Value = 0 then
      begin
        KeysArea18View := '*';
      end;
      Arg7 := KeysArea16+':'+KeysArea17+'/'+KeysArea18;
      if KeysArea19<>'0' then
      begin
        Arg7 := Arg7+'.'+KeysArea19;
      end;
      TermKeysGetTermKeys8 := 1;
    end;
  end;
  if ClosArea72 = 0 then
  begin
    Arg7 := StriMessGetStriMess13(Arg7, [32], 95);
  end;
end;

{$F+}
function TermKeysGetTermKeys9(Arg: TByteArray8): String;
var
  Dispatch3: TStr7;
  Value9: Byte absolute Dispatch3;
  Temp33: TStr6 absolute Dispatch3;
  Temp34: TFields4 absolute Arg;
  Num8: Word absolute Arg;
  Temp35: TFields5 absolute Arg;
  Temp36: TFields6 absolute Arg;
begin
  if Temp34.v = 0 then
  begin
    Value9 := 0;
  end
  else
  begin
    Temp33 := '.'+StriMessGetStriMess2(Temp34.v);
  end;
  TermKeysGetTermKeys9 := StriMessGetStriMess2(Num8)+':'+StriMessGetStriMess2(Temp35.v)+'/'+StriMessGetStriMess2(
  Temp36.v)+Dispatch3;
end;

{$F+}
procedure ClearTermKeys(Arg8: TStr20; var Arg);
var
  Value10: Byte;
  Dispatch5: TByteArray1;
  Value11: Byte absolute Arg8;
begin
  if Pos('@', Arg8) <> 0 then                                         { Locate the text in the string. }
  begin
    Delete(Arg8, Pos('@', Arg8), 255);
  end;
  if Value11 = 0 then
  begin
    Arg8 := '0:0/0';
  end
  else
  begin
    Arg8 := StriMessGetStriMess12(Arg8, AllCharsView-[46..58]);
  end;
  FillChar(Byte(Arg), 8, 0);                                          { Initialise the work area. }
  Value10 := Pos(':', Arg8);
  if Value10 <> 0 then
  begin
    Word(Arg) := Word(StriMessGetStriMess5(Copy(Arg8, 1, Value10 - 1)));
    Delete(Arg8, 1, Value10);
  end
  else
  begin
    Word(Arg) := ClosArea107;
  end;
  if Word(Arg) > 4096 then
  begin
    Word(Arg) := 4096;
  end;
  Value10 := Pos('/', Arg8);                                          { Locate the text in the string. }
  if Value10 <> 0 then
  begin
    TFields5(Arg).v := Word(StriMessGetStriMess5(Copy(Arg8, 1, Value10 - 1)));
    Delete(Arg8, 1, Value10);
  end
  else
  begin
    TFields5(Arg).v := PbSeArea353;
  end;
  Value10 := Pos('.', Arg8);                                          { Locate the text in the string. }
  if Value10 = 0 then
  begin
    TFields6(Arg).v := Word(StriMessGetStriMess5(Arg8));
  end
  else
  begin
    TFields6(Arg).v := Word(StriMessGetStriMess5(Copy(Arg8, 1, Value10 - 1)));
    Delete(Arg8, 1, Value10);
    TFields4(Arg).v := Word(StriMessGetStriMess5(Arg8));
  end;
end;

{$F+}
procedure ReadTermKeys(Arg: Byte);
var
  Value: Byte;
  Num: Byte;
  Value12: Byte;
begin
  {$I+}ReadLn(LogCArea20, LogCArea2Text);
  Inc(WritArea41);
  if (LogCArea2 = 0) or (CostArea8 = 59) then
  begin
    LogCArea2 := 0;
  end
  else
  begin
    Value := 1;
    if Arg <> 0 then
    begin
      for Value12 := 8 to 13 do
      begin
        if StriHelpGetStriHelp12(StriMessGetStriMess31(LogCArea2Text, Value12))='MO' then
        begin
          Value := 0;
        end;
      end;
    end;
    ClosArea69View := '0';
    DownArea23Text := StriHelpGetStriHelp12(StriMessGetStriMess31(LogCArea2Text, 1));
    if DownArea23Text='ZONE' then
    begin
      KeysArea15View := StriMessGetStriMess31(LogCArea2Text, 2);
      ClosArea67View := KeysArea15;
      ClosArea68View := '0';
      ClosArea69View := '0';
      KeysArea14Value := 0;
    end
    else if DownArea23Text='HOST' then
    begin
      ClosArea69View := '0';
      Value12 := Pos('UBOSS:', LogCArea2Text);                        { Locate the text in the string. }
      if Value12 <> 0 then
      begin
        Inc(Value12, 6);
        Num := Value12;
        while (Num <= LogCArea2) and (LogCArea2View[Num] <> 44) do
        begin
          Inc(Num);
        end;
        ClearTermKeys(Copy(LogCArea2Text, Value12, Num - Value12), ClosArea152Value);
        ClosArea67View := StriMessGetStriMess2(ClosArea153);
        ClosArea68View := StriMessGetStriMess2(ClosArea154);
        KeysArea14Value := 1;
      end
      else
      begin
        ClosArea67View := StriMessGetStriMess31(LogCArea2Text, 2);
        ClosArea68View := '0';
        KeysArea14Value := 0;
      end;
    end
    else if DownArea23Text='REGION' then
    begin
      ClosArea67View := StriMessGetStriMess31(LogCArea2Text, 2);
      ClosArea68View := '0';
      ClosArea69View := '0';
      KeysArea14Value := 0;
    end
    else if DownArea23Text='POINT' then
    begin
      ClosArea69View := StriMessGetStriMess31(LogCArea2Text, 2);
      KeysArea14Value := 0;
    end
    else if DownArea23Text='BOSS' then
    begin
      ClearTermKeys(StriMessGetStriMess31(LogCArea2Text, 2), ClosArea152Value);
      KeysArea15View := StriMessGetStriMess2(ClosArea152);
      ClosArea67View := StriMessGetStriMess2(ClosArea153);
      ClosArea68View := StriMessGetStriMess2(ClosArea154);
      ClosArea69View := StriMessGetStriMess2(ClosArea155);
      KeysArea14Value := 1;
    end
    else if KeysArea14Value <> 0 then
    begin
      ClosArea69View := StriMessGetStriMess31(LogCArea2Text, 2);
    end
    else
    begin
      ClosArea68View := StriMessGetStriMess31(LogCArea2Text, 2);
    end;
    if Value = 0 then
    begin
      LogCArea2 := 0;
      DownArea23 := 0;
    end;
  end;
end;

{$F+}
function TermKeysGetTermKeys10: Byte;
var
  Num: TByteArray1;
begin
  TermKeysGetTermKeys10 := 1;
  if (KeysArea19<>'*') and (KeysArea19<>ClosArea69) then
  begin
    TermKeysGetTermKeys10 := 0;
  end
  else if (KeysArea18<>'*') and (KeysArea18<>ClosArea68) then
  begin
    TermKeysGetTermKeys10 := 0;
  end
  else if (KeysArea17<>'*') and (KeysArea17<>ClosArea67) then
  begin
    TermKeysGetTermKeys10 := 0;
  end
  else if (KeysArea16<>'*') and (KeysArea16<>KeysArea15) then
  begin
    TermKeysGetTermKeys10 := 0;
  end
  else
  begin
  end;
end;

{$F+}
function TermKeysGetTermKeys11(Arg: TByteArray8): Byte;
var
  Temp35: TFields5 absolute Arg;
  Temp36: TFields6 absolute Arg;
  Temp34: TFields4 absolute Arg;
begin
  TermKeysGetTermKeys11 := 1;
  if (Temp35.v <> 0) or (Temp36.v <> 0) or (Temp34.v <> 0) then
  begin
    TermKeysGetTermKeys11 := 0;
  end;
end;

{$F+}
function TermKeysGetTermKeys12(Arg8: String; Arg: TByteArray8): Byte;
var
  Num9: Word;
  Num10: Word;
  Num11: Word;
  Num12: Word;
  Value13: Byte absolute Num12;
  Num8: Word absolute Arg;
  Temp35: TFields5 absolute Arg;
  Temp36: TFields6 absolute Arg;
  Temp34: TFields4 absolute Arg;
begin
  TermKeysGetTermKeys12 := 0;
  ClearTermKeys(Arg8, Value13);
  if ((Num8 = Num12) or (CostArea65 = 0)) and (Temp35.v = Num11) and (Temp36.v = Num10) and (
Temp34.v = Num9) then
  begin
    TermKeysGetTermKeys12 := 1;
  end;
end;

{$F+}
function TermKeysFindTermKeys(Arg: String): Byte;
begin
  TermKeysFindTermKeys := 0;
  if (KeysArea30 = 0) or (KeysArea31 <> 92) and (KeysArea32Value <> 58) then
  begin
    { Start the directory search. }
    FindFirst(PhonArea18Text+KeysArea30Text+Arg, 32, SearchRec(ModeArea76View));
  end
  else
  begin
    FindFirst(KeysArea30Text+Arg, 32, SearchRec(ModeArea76View));
  end;
  if DosStatus = 0 then
  begin
    TermKeysFindTermKeys := 1;
  end;
end;

{$F+}
function TermKeysFindTermKeys2(Arg: String): Byte;
begin
  TermKeysFindTermKeys2 := 0;
  if (CostArea27 = 0) or (KeysArea34 <> 92) and (KeysArea35Value <> 58) then
  begin
    { Start the directory search. }
    FindFirst(PhonArea18Text+CostArea27Text+Arg, 32, SearchRec(ModeArea76View));
  end
  else
  begin
    FindFirst(CostArea27Text+Arg, 32, SearchRec(ModeArea76View));
  end;
  if DosStatus = 0 then
  begin
    TermKeysFindTermKeys2 := 1;
  end;
end;

{$F+}
function TermKeysSetReset3(Arg: String): Byte;
begin
  TermKeysSetReset3 := 0;
  if (KeysArea30 <> 0) and (KeysArea32Value <> 58) and (KeysArea31 <> 92) then
  begin
    Assign(LogCArea20, PhonArea18Text+KeysArea30Text+Arg);            { Associate the file with its DOS name. }
  end
  else
  begin
    Assign(LogCArea20, KeysArea30Text+Arg);
  end;
  SetTextBuf(LogCArea20, SetuArea110Value, 4096);
  {$I-}Reset(LogCArea20);
  KeysArea22 := IOResult;
  if KeysArea22 <> 0 then
  begin
    Assign(LogCArea20, PhonArea18Text+Arg);                           { Associate the file with its DOS name. }
    {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
    {$I-}Reset(LogCArea20);
    KeysArea22 := IOResult;
  end;
  if KeysArea22 = 0 then
  begin
    TermKeysSetReset3 := 1;
  end;
end;

{$F+}
function SetTermKeys(Arg7: String; Arg: Byte): Byte;
var
  Temp37: TStr67;
  Temp38: TStr9;
  Temp39: TStr5;
begin
  SetTermKeys := 0;
  if Arg <> 0 then
  begin
    Assign(LogCArea20, Arg7);                                         { Associate the file with its DOS name. }
    Append(LogCArea20);
    KeysArea22 := IOResult;
    if KeysArea22 <> 0 then
    begin
      FSplit(Arg7, Temp37, Temp38, Temp39);
      Assign(LogCArea20, KeysArea30Text+Temp38+Temp39);
      Append(LogCArea20);
      KeysArea22 := IOResult;
      if KeysArea22 <> 0 then
      begin
        Assign(LogCArea20, Arg7);                                     { Associate the file with its DOS name. }
        Rewrite(LogCArea20);
        KeysArea22 := IOResult;
      end;
    end;
  end
  else
  begin
    Assign(LogCArea20, Arg7);
    Rewrite(LogCArea20);
    KeysArea22 := IOResult;                                           { Check the file operation. }
  end;
  {$I+}SetTextBuf(LogCArea20, SetuArea110Value, 4096);
  if KeysArea22 = 0 then
  begin
    SetTermKeys := 1;
  end;
end;

{$F+}
function CreateTermKeys(var Arg): Byte;
var
  Num: TByteArray1;
begin
  CreateTermKeys := 1;
  {$I-}Append(Text(Arg));
  if IOResult <> 0 then                                               { Check the file operation. }
  begin
    Rewrite(Text(Arg));
    if IOResult <> 0 then
    begin
      CreateTermKeys := 0;
    end;
  end;
end;

{$F+}
procedure TermKeysUpdateTime(Arg8: Byte; Arg: Longint);
var
  Dispatch19: TStr79;
  Dispatch20: Longint;
  Addr2: Pointer absolute Dispatch20;
  Value14: Byte absolute Dispatch19;
begin
  LogCArea2 := 0;
  if SendArea <> 65535 then
  begin
    if Arg=0 then
    begin
      Dispatch20 := DosUti28GetDosUti28(1);
    end
    else
    begin
      Dispatch20 := Arg;
    end;
    if Dispatch20<0 then
    begin
      Addr2 := nil;
    end;
    KeysArea21 := WritReseGetWritRese3(Dispatch20);
    if WritArea33Value <> 0 then
    begin
      Inc(Dispatch20, WritArea34Value);
    end;
    Inc(WritArea114, KeysArea21);
    Inc(PFields(PbFiArea8View[SendArea])^.v, Dispatch20);
    if SendArea = 0 then
    begin
      Inc(WritArea94, KeysArea21);
    end
    else
    begin
      Inc(PFields2(PbFiArea8View[SendArea])^.v, KeysArea21);
      Inc(PFields3(PbFiArea8View[SendArea])^.v, KeysArea21);
    end;
    if Arg8 <> 0 then
    begin
      Value14 := 0;
      if (PbSeArea368 <> 0) and (KeysArea21>0) then
      begin
        LogCArea2Text := 'Costs: '+WritReseGetWritRese(Dispatch20)+' = '+StriMessClearStriMess(WritArea112, 6)+
  StriMessGetStriMess43(KeysArea21);
        if HostArea35<>0 then
        begin
          Dispatch19 := 'Costs: '+WritReseGetWritRese(Dispatch20)+' = '+StriMessClearStriMess(HostArea34, 6)+
  StriMessGetStriMess43(KeysArea21 * HostArea35 div 1000);
        end;
      end
      else if DosUti28GetDosUti28(1)>=3 then
      begin
        LogCArea2Text := 'Time used: '+WritReseGetWritRese(Dispatch20);
      end
      else
      begin
        LogCArea2 := 0;
      end;
      if LogCArea2 <> 0 then
      begin
        if ClosArea110 <> 0 then
        begin
          TermKeysUpdateTermKeys9(LogCArea2Text, 30, 1);
        end;
        WritReseUpdateWritRese(LogCArea2Text);
        if Value14 <> 0 then
        begin
          WritReseUpdateWritRese(Dispatch19);
        end;
      end;
    end;
    SendArea := 65535;
  end;
  UpdateConnStar;
end;

{$F+}
procedure TermKeysUpdateTermKeys7(Arg: String);
var
  Value15: Word;
  Num7: Word;
  Num13: Word;
  Value16: Byte absolute Arg;
begin
  Value15 := Value16 div 70;
  Num7 := Value16;
  if Num7 > 70 then
  begin
    Num7 := 70;
  end;
  Num13 := Num7 shr 1 + 2;
  WriteMemory(CentreCol - Num13 - 1, 9, CentreCol + Num13 + Num7 mod 2, Value15 + 13, InfoArea7, InfoArea8, 2, 0, 0, '');
  ColoSeleUpdateColoSele22;
  for Num7 := 0 to Value15 do
  begin
    ColoSeleUpdateColoSele14(3, Num7 + 2, Copy(Arg, Num7 * 70 + 1, 70));
  end;
  MoveCursor(3, 2);                                                   { Position the cursor in the window. }
end;

{$F+}
procedure TermKeysUpdateTermKeys8(Arg7: String; Arg: Byte);
begin
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele30;
  TermKeysUpdateTermKeys7(Arg7);
  DosUti28ReadTimeDosUti28(8);
  while (PbSeArea52 * 10>DosUti28GetDosUti282(8)) and (KeyReady = 0) do
  begin
    TimeSlicUpdateTimeSlic;
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Arg <> 0 then
  begin
    DosUti26UpdateDosUti2610;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys9(Arg8: String; Arg7: Word; Arg: Byte);
begin
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele30;
  TermKeysUpdateTermKeys7(Arg8);
  DosUti28ReadTimeDosUti28(8);
  while (Arg7 * 10>DosUti28GetDosUti282(8)) and (KeyReady = 0) do
  begin
    TimeSlicUpdateTimeSlic;
  end;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if Arg <> 0 then
  begin
    DosUti26UpdateDosUti2610;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys10(var Arg9; Arg5: Word; var Arg8; var Arg);
var
  Value: Byte;
begin
  Value := Pos('!M', StriHelpGetStriHelp12(String(Arg9)));            { Locate the text in the string. }
  if Value <> 0 then
  begin
    Byte(Arg8) := 1;
    Delete(String(Arg9), Value, 2);
  end;
  Value := Pos('!W', StriHelpGetStriHelp12(String(Arg9)));
  if Value <> 0 then
  begin
    Byte(Arg) := 1;
    Delete(String(Arg9), Value, 2);                                   { Remove characters from the string. }
  end;
end;

{$F+}
function TermKeysGetTermKeys13(Arg: String): String;
var
  Value17: Byte;
  Value15: Byte;
  TextBuf: String;
begin
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!B', TextBuf);                                      { Locate the text in the string. }
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);
    Insert(StriMessGetStriMess2(ModeArea8), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!L', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);                                          { Remove characters from the string. }
    Insert(StriMessGetStriMess2(ConnArea17), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!P', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);
    Insert(StriMessGetStriMess2(WritArea47Value), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!C', TextBuf);                                      { Locate the text in the string. }
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);
    Insert(StriMessGetStriMess2(WritArea47Value), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!0', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);                                          { Remove characters from the string. }
    Value15 := FileArea51;
    if Value15 = 0 then
    begin
      Value15 := 1;
    end;
    Insert(StriMessGetStriMess24(DownArea40View[Value15]), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!I', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);                                          { Remove characters from the string. }
    Insert(StriMessGetStriMess2(HostArea28View[WritArea47Value].v), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!A', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);
    Insert(StriMessGetStriMess2(HostArea26View[WritArea47Value].v), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!H', TextBuf);                                      { Locate the text in the string. }
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);
    Insert(DosUti29GetDosUti292(HostArea26View[WritArea47Value].v), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!F2', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 3);                                          { Remove characters from the string. }
    Insert(ClosArea148, Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!F', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);
    Insert(KeysArea40, Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!D2', TextBuf);                                     { Locate the text in the string. }
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 3);
    Insert(StriMessGetStriMess24(ClosArea149Text), Arg, Value17);
  end;
  TextBuf := StriHelpGetStriHelp12(Arg);
  Value17 := Pos('!D', TextBuf);
  if Value17 <> 0 then
  begin
    Delete(Arg, Value17, 2);                                          { Remove characters from the string. }
    Insert(StriMessGetStriMess24(ClosArea151), Arg, Value17);
  end;
  TermKeysGetTermKeys13 := Arg;
end;

{$F+}
function TermKeysGetTermKeys14(Arg: TStr30): TStr30;
var
  Value16: Byte absolute Arg;
begin
  if PbSeArea78 <> 0 then
  begin
    TermKeysGetTermKeys14 := ClearStriMess(46, Value16);
  end
  else
  begin
    TermKeysGetTermKeys14 := Arg;
  end;
end;

{$F+}
function TermKeysGetTermKeys15(Arg: TStr50): TStr50;
var
  Value16: Byte absolute Arg;
begin
  if SetuArea50 <> 0 then
  begin
    TermKeysGetTermKeys15 := ClearStriMess(46, Value16);
  end
  else
  begin
    TermKeysGetTermKeys15 := Arg;
  end;
end;

{$F+}
function TermKeysGetTermKeys16: Word;
begin
  DosUti28ReadTimeDosUti28(6);
  WritArea41Ptr := nil;
  WritArea42 := 1;
  while (DosUti28GetDosUti282(6)<100) and (KeyReady = 0) do
  begin
    WritArea43 := 1;
    for WritArea42 := 1 to 100 do
    begin
      WritArea43 := WritArea43 * 2;
    end;
    Inc(WritArea41);
  end;
  if CpuPArea < 7 then
  begin
    TermKeysGetTermKeys16 := Word(WritArea41 div 5);
  end
  else
  begin
    TermKeysGetTermKeys16 := Word(WritArea41 * 10 div 32);
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys11(Arg: Byte);
begin
  CostArea99 := Arg;
  case KeysArea24 of
    1..9, 12:
      begin
        SetTermEmul11(Arg);
      end;
    10, 11:
      begin
        PFields4(PhonArea3Ptr)^.v := Arg;
        PFields5(PhonArea3Ptr)^.v := Arg;
      end;
    13, 14:
      begin
        CostArea99 := Arg;
      end;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys12;
begin
  TermKeysUpdateTermKeys11(KeysArea10);
  if DownArea26 <> 0 then
  begin
    ColoSeleUpdateColoSele12(1, 1, ScreenCols, ScreenRows - 1, KeysArea10, 32);
  end
  else
  begin
    ColoSeleUpdateColoSele12(1, 1, ScreenCols, ScreenRows, KeysArea10, 32);
  end;
  MoveCursor(1, 1);                                                   { Position the cursor in the window. }
  if KeysArea24 in [1..9, 12] then
  begin
    RunTermEmul11(1, 1);
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys13;
begin
  RandSeed := KeysArea27Count + 6789;
  for WritArea39Index := 14 to 21481 do
  begin
    Mem[DSeg: Ofs(KeysArea26Value) + WritArea39Word] := Mem[DSeg: Ofs(KeysArea26Value) + WritArea39Word] xor
  StriMessGetStriMess41(256);
  end;
end;

{$F+}
procedure TermKeysSetWrite(Arg: Word);
var
  Dispatch19: TStr79;
  Temp40: TStr79;
  Idx: Integer;
  Num14: Word absolute Idx;
begin
  if SetuArea53 <> 0 then
  begin
    if SetuArea54 <> 0 then
    begin
      if Pos('.', KeysArea8) = 0 then                                 { Locate the text in the string. }
      begin
        Dispatch19 := KeysArea8+'.2CB';
      end
      else
      begin
        Dispatch19 := Copy(KeysArea8, 1, Pos('.', KeysArea8))+'2CB';
      end;
      Assign(ImpoArea17, Dispatch19);
      Erase(ImpoArea17);
      KeysArea22 := IOResult;                                         { Check the file operation. }
      if Pos('.', KeysArea8) = 0 then
      begin
        Temp40 := KeysArea8+'.CBK';
      end
      else
      begin
        Temp40 := Copy(KeysArea8, 1, Pos('.', KeysArea8))+'CBK';
      end;
      Assign(ImpoArea17, Temp40);
      Rename(ImpoArea17, Dispatch19);                                 { Change the DOS filename. }
      KeysArea22 := IOResult;
    end;
    if Pos('.', KeysArea8) = 0 then
    begin
      Dispatch19 := KeysArea8+'.CBK';
    end
    else
    begin
      Dispatch19 := Copy(KeysArea8, 1, Pos('.', KeysArea8))+'CBK';
    end;
    Assign(ImpoArea17, Dispatch19);                                   { Associate the file with its DOS name. }
    Erase(ImpoArea17);
    KeysArea22 := IOResult;
    Assign(ImpoArea17, KeysArea8);
    Rename(ImpoArea17, Dispatch19);
    KeysArea22 := IOResult;
  end;
  PhonArea35 := KeysArea20;
  PbSeArea15 := KeysArea4;
  Erase(PhonArea38);
  KeysArea22 := IOResult;                                             { Check the file operation. }
  Rewrite(PhonArea38, 21482);
  if IOResult = 0 then
  begin
    PhonArea34 := SetuArea64;
    Randomize;
    KeysArea27Count := StriMessGetStriMess41(40000);
    if PhonArea34 <> 0 then
    begin
      TermKeysUpdateTermKeys13;
    end;
    KeysArea26 := -1;
    for Idx := 4 to 21481 do
    begin
      KeysArea26 := UpdateCrc32(Mem[DSeg: Ofs(KeysArea26Value) + Num14], KeysArea26);
    end;
    {$I+}Write(PhonArea38View, KeysArea26Value);
    if PhonArea34 <> 0 then
    begin
      TermKeysUpdateTermKeys13;
    end;
    {$I-}Close(PhonArea38);
    KeysArea22 := IOResult;                                           { Check the file operation. }
  end;
  if SetuArea74 <> 0 then
  begin
    CpuProbeUpdateCpuProbe15;
  end;
end;

{$F+}
function TermKeysSetClose2(var Arg8; Arg: TStr79): Byte;
var
  Temp41: TFile;
  Temp42: TStr79;
begin
  TermKeysSetClose2 := 0;
  Reset(Text(Arg8));                                                  { Open an existing file. }
  KeysArea22 := IOResult;
  if KeysArea22 <> 0 then
  begin
    Rewrite(Text(Arg8));
    KeysArea22 := IOResult;
  end
  else
  begin
    KeysArea22 := 99;
    ClosArea71 := DialogsGetDialogs13('Capture file exists', 'Append', 'Overwrite', 'Cancel', 3, 1);
    if ClosArea71 = 3 then
    begin
      Close(Text(Arg8));                                              { Release the file handle. }
      KeysArea22 := IOResult;
    end
    else
    begin
      if ClosArea71 = 1 then
      begin
        Append(Text(Arg8));
      end
      else
      begin
        Temp42 := StriHelpGetStriHelp3(Arg, 'BAK');
        Assign(Temp41, Temp42);                                       { Associate the file with its DOS name. }
        Erase(Temp41);
        KeysArea22 := IOResult;
        Assign(Temp41, Arg);
        Rename(Temp41, Temp42);
        KeysArea22 := IOResult;
        Assign(Text(Arg8), Arg);
        Rewrite(Text(Arg8));
      end;
      KeysArea22 := IOResult;
    end;
  end;
  if KeysArea22 = 0 then
  begin
    TermKeysSetClose2 := 1;
  end
  else if KeysArea22 <> 99 then
  begin
    TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
  end;
end;

{$F+}
procedure SetCapture(Arg: Byte);
var
  Dispatch19: TStr79;
  Temp40: TStr79;
  Temp43: Text;
  Temp44: TFile absolute Temp43;
begin
  if WritArea26 = 0 then
  begin
    if (Arg = 0) or (Arg <> 0) and (TermKeysGetTermKeys18(KeysArea9Value, 'Capture(PRN)', 2) <> 0) then
    begin
      ClosArea72 := 0;
      if (KeysArea9='PRN') or (Pos('LPT', KeysArea9) = 1) then        { Locate the text in the string. }
      begin
        Dispatch19 := KeysArea9;
        Assign(KeysArea39, Dispatch19);
        {$I+}SetTextBuf(KeysArea39, ScrArea43Value, 1024);
        {$I-}Rewrite(KeysArea39);
        if IOResult = 0 then
        begin
          ClosArea72 := 1;
        end;
      end
      else
      begin
        Dispatch19 := FExpand(StriMessGetStriMess38(SetuArea84+KeysArea9)+'.CAP');
        Assign(KeysArea39, Dispatch19);                               { Associate the file with its DOS name. }
        {$I+}SetTextBuf(KeysArea39, ScrArea43Value, 1024);
        if SetuArea59 <> 0 then
        begin
          Temp40 := StriHelpGetStriHelp3(Dispatch19, 'BAK');
          Assign(Temp43, Temp40);
          {$I-}Erase(Temp44);
          KeysArea22 := IOResult;
          Assign(Temp43, Dispatch19);
          Rename(Temp44, Temp40);
          KeysArea22 := IOResult;                                     { Check the file operation. }
          Rewrite(KeysArea39);
          if IOResult = 0 then
          begin
            ClosArea72 := 1;
          end;
        end
        else if SetuArea60 <> 0 then
        begin
          Append(KeysArea39);
          if IOResult = 0 then                                        { Check the file operation. }
          begin
            ClosArea72 := 1;
          end
          else
          begin
            Rewrite(KeysArea39);
            if IOResult = 0 then
            begin
              ClosArea72 := 1;
            end;
          end;
        end
        else
        begin
          ClosArea72 := TermKeysSetClose2(KeysArea39Value, Dispatch19);
        end;
      end;
      if ClosArea72 <> 0 then
      begin
        { Finish the output line. }
        WriteLn(KeysArea39, StriMessGetStriMess9('Capture file opened '+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282,
  40));
        WriteLn(KeysArea39, ClearStriMess(WritArea104, 79)+#13#10);
        if IOResult = 0 then
        begin
          WritArea26 := 1;
        end;
      end;
    end;
  end
  else
  begin
    { Finish the output line. }
    WriteLn(KeysArea39, #13#10+ClearStriMess(WritArea104, 79)+#13#10);
    KeysArea22 := IOResult;
    Close(KeysArea39);
    KeysArea22 := IOResult;
    WritArea26 := 0;
    TermKeysUpdateTermKeys8('Capture file closed', 1);
  end;
end;

{$F+}
function TermKeysGetTermKeys17(var Arg9; Arg6: TStr80; Arg8: Byte; Arg: TSet32): Word;
var
  Value18: Byte;
  Temp45: TByteArray1;
begin
  if Byte(Arg9) > 70 then
  begin
    Delete(String(Arg9), 71, 255);                                    { Remove characters from the string. }
  end;
  if Arg8 mod 2 = 0 then
  begin
    Value18 := 1;
  end
  else
  begin
    Value18 := 0;
  end;
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 2 - Arg8 shr 1, ScreenRows shr 1 - 1, CentreCol + 2 + Arg8 shr 1 - Value18, ScreenRows shr 1 +
  1, CostArea20, CostArea21, 3, 1, HostArea15,
' '+Arg6+' ');
  { Check the keyboard input. }
  LastKey := DosUti26GetDosUti2611(2, 1, CostArea22, SetuArea17, Arg8, TStr80(Arg9), Arg);
  if Byte(Arg9) = 0 then
  begin
    LastKey := 65535;
  end;
  TermKeysGetTermKeys17 := LastKey;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
function TermKeysGetTermKeys18(var Arg6; Arg7: TStr80; Arg: Byte): Byte;
begin
  ColoSeleUpdateColoSele30;
  if Arg = 0 then
  begin
    WriteMemory(CentreCol - 30, ScreenRows shr 1 - 1, CentreCol + 30, ScreenRows shr 1 + 1, CostArea20, CostArea21, 3, 1,
  HostArea15, Arg7);
  end
  else
  begin
    WriteMemory(CentreCol - 8, ScreenRows shr 1 - 1, CentreCol + 7, ScreenRows shr 1 + 1, CostArea20, CostArea21, 3, 1,
  HostArea15, Arg7);
  end;
  CostArea := 1;
  if Arg = 0 then
  begin
    SetuArea9 := WritReseGetWritRese2(2, 1, 57, TStr80(Arg6));
  end
  else if Arg = 1 then
  begin
    SetuArea9 := WritReseGetWritRese2(2, 1, 12, TStr80(Arg6));
  end
  else if Arg = 2 then
  begin
    SetuArea9 := DosUti26GetDosUti2611(4, 1, CostArea22, SetuArea17, 8, TStr80(Arg6), AllCharsView-UtilityCharsView);
  end;
  CostArea := 0;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
  if (SetuArea9 = 27) or (Byte(Arg6) = 0) then
  begin
    TermKeysGetTermKeys18 := 0;
  end
  else
  begin
    TermKeysGetTermKeys18 := 1;
  end;
  LastKey := 0;                                                       { Check the keyboard input. }
end;

{$F+}
procedure ClearLoad(Arg: TStr8);
var
  Value16: Byte absolute Arg;
begin
  FillChar(DialArea29Value, 2000, 0);
  if Value16 <> 0 then
  begin
    KeysArea23View := Arg;
    Assign(PbSeArea411View, PbFiArea19+Arg+'.KBD');                   { Associate the file with its DOS name. }
    Reset(PbSeArea411View, 2000);
    if IOResult = 0 then
    begin
      Read(PbSeArea411View2, DialArea29Value);
      KeysArea22 := IOResult;
      Close(PbSeArea411View);
      KeysArea22 := IOResult;
    end
    else
    begin
      TermKeysUpdateTermKeys8('Could not load '+Arg+'.KBD', 1);
      DialogsUpdateDialogs11;
    end;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys14;
var
  Num: Word;
  Temp: Word;
  Addr: Pointer;
  Total2: Longint;
  Value19: Byte absolute Num;
  Value2: Byte absolute Temp;
begin
  if KeysArea6 = 149 then
  begin
    StriMessUpdateStriMess2(PhonAreaCount, Value19, Value2);
    GetMem(Addr, 354);                                                { Allocate the work area. }
    Total2 := -1;
    for SetuArea9Index := 1 to 9 do
    begin
      WritArea38 := 350;
      Move(Mem[Num: (SetuArea9 - 1) * (WritArea38 + 4) + Temp], PByte(Addr)^, WritArea38 + 4);
      if (SetuArea9 = 1) and (Mem[Seg(PByte(Addr)^): Ofs(PFields6(Addr)^.v)] = 84) and (Mem[Seg(PByte(Addr)^): Ofs(
  PFields7(
Addr)^.v)] = 75) and (Mem[Seg(PByte(Addr)^): Ofs(PFields8(Addr)^.v)] = 46) then
      begin
        KeysArea6 := 133;
      end;
      if SetuArea9 = 8 then
      begin
        if PFields9(Addr)^.v xor 255<>Total2 then
        begin
          Randomize;
          if KeysArea5 = 1 then
          begin
            KeysArea6 := 133;
          end;
        end
        else
        begin
          KeysArea6 := 150;
          KeysArea38 := 1;
        end;
      end;
      for WritArea38 := Ofs(PByte(Addr)^) to Ofs(PFields10(Addr)^.v) do
      begin
        Total2 := UpdateCrc32(Mem[Seg(PByte(Addr)^): WritArea38], Total2);
      end;
    end;
    FreeMem(Addr, 354);                                               { Return the work area to the heap. }
    if Pos(StriMessGetStriMess35('C'#199#232#206'T'#247'm'#183#174#178#128'5', 123), StartupGetStartup2(1, 0)) <> 0 then
    begin
      KeysArea6 := 133;
    end;
  end;
end;

{$F+}
function TermKeysSetReset4(Arg: TStr79): Byte;
var
  Temp46: Text;
  Temp47: TStr81;
  Temp48: TStr80 absolute Temp47;
begin
  TermKeysSetReset4 := 0;
  if HostArea24 <> 0 then
  begin
    if TermKeysFindTermKeys(Arg) <> 0 then
    begin
      Assign(Temp46, KeysArea30Text+Arg);                             { Associate the file with its DOS name. }
    end
    else
    begin
      Assign(Temp46, Arg);
    end;
    Reset(Temp46);
    if IOResult = 0 then
    begin
      while (Byte(Eof(Temp46)) = 0) and (KeyReady = 0) do
      begin
        ReadLn(Temp46, Temp48);                                       { Read through the end of the line. }
        if Pos('TONE', StriHelpGetStriHelp12(Temp47)) = 1 then
        begin
          ScanSoundQ(Word(StriMessGetStriMess5(StriMessGetStriMess29(Temp47, 2))), Word(StriMessGetStriMess5(
  StriMessGetStriMess29(Temp47, 3)) div 5));
        end
        else if Pos('WAIT', StriHelpGetStriHelp12(Temp47)) = 1 then
        begin
          ScanSoundQ(32767, Word(StriMessGetStriMess5(StriMessGetStriMess29(Temp47, 2)) div 5));
        end;
      end;
      Close(Temp46);                                                  { Release the file handle. }
      KeysArea22 := IOResult;
      DosUti26UpdateDosUti2610;
      TermKeysSetReset4 := 1;
    end;
  end;
end;

{$F+}
procedure UpdateTransfer(Arg: Byte);
var
  Value: Byte;
  Temp: TByteArray3;
  Value20: Byte;
  Num2: Word absolute Temp;
  Idx2: Integer absolute Temp;
begin
  if SetuArea36 <> 0 then
  begin
    WriteMemory(1, 1, ScreenCols, ScreenRows, 15, 15, 0, 0, 15, '');
    ColoSeleUpdateColoSele12(1, 1, ScreenCols, ScreenRows, 15, 219);
    ColoSeleUpdateColoSele14(CentreCol - 6, ScreenRows shr 1, ' S O U N D ');
    DosUti28UpdateDosUti28(45);
    ColoSeleUpdateColoSele28;
  end;
  if WritArea105 <> 0 then
  begin
    case Arg of
      0:
        begin
          for Value := 1 to 10 do
          begin
            ScanSoundQ(Value * 10 + 1000, 1);
          end;
          SoundQUpdateSoundQ17;
        end;
      1:
        begin
          if TermKeysSetReset4('CONNECT.SND') = 0 then
          begin
            for Value := 1 to 10 do
            begin
              ScanSoundQ(Value * 20 + 1200, 1);
            end;
          end;
          SoundQUpdateSoundQ17;
        end;
      2:
        begin
          Value20 := 0;
          if SetuArea38 <> 0 then
          begin
            TermKeysUpdateTermKeys7('Transfer complete, press any key');
          end
          else
          begin
            TermKeysUpdateTermKeys7('Transfer complete');
            Value20 := 1;
          end;
          DosUti28ReadTimeDosUti28(6);
          repeat
            if TermKeysSetReset4('TRANSFER.SND') = 0 then
            begin
              Num2 := 20;
              while Num2 > 1 do
              begin
                RunSoundQ3(1200);
                WaitMillis(Num2 + 10);
                SoundQUpdateSoundQ18;
                RunSoundQ3(1400);
                WaitMillis(Num2 + 10);
                SoundQUpdateSoundQ18;
                RunSoundQ3(1000);
                WaitMillis(Num2 + 10);
                SoundQUpdateSoundQ18;
                Num2 := Num2 - 1;
              end;
            end;
          until (Value20 <> 0) or (KeyReady <> 0) or (DosUti28GetDosUti28(6)>60);
          DosUti26UpdateDosUti2610;
          SoundQUpdateSoundQ18;
          DosUti28ReadTimeDosUti28(6);
          ColoSeleUpdateColoSele28;
        end;
      3:
        begin
          if TermKeysSetReset4('ABORT.SND') = 0 then
          begin
            RunSoundQ3(800);
            UpdateDosUti28(30);
            RunSoundQ3(600);
            UpdateDosUti28(30);
            SoundQUpdateSoundQ18;
          end;
        end;
      4:
        begin
          for Idx2 := 1 to 12 do
          begin
            RunSoundQ3(1000);
            WaitMillis(40);
            RunSoundQ3(800);
            WaitMillis(40);
          end;
          SoundQUpdateSoundQ18;
        end;
    end;
  end;
end;

{$F+}
function TermKeysGetTermKeys19(Arg: String): String;
var
  Value17: Byte;
  Value15: TByteArray1;
  Value16: Byte absolute Arg;
  Temp49: TItems3 absolute Arg;
begin
  while Pos('^', Arg) <> 0 do                                         { Locate the text in the string. }
  begin
    Value17 := Pos('^', Arg);
    Delete(Arg, Value17, 1);
    if (Value17 <= Value16) and (Temp49[Value17] > 64) then
    begin
      Temp49[Value17] := Temp49[Value17] - 64;
    end;
  end;
  TermKeysGetTermKeys19 := Arg;
end;

{$F+}
function TermKeysGetTermKeys20(Arg: String): String;
var
  Value17: Byte;
  Value15: TByteArray1;
  Value16: Byte absolute Arg;
  Temp49: TItems3 absolute Arg;
begin
  KeysArea40Value := 0;
  Value17 := 1;
  while Value17 < Value16 do
  begin
    if Temp49[Value17] <> 94 then
    begin
      KeysArea40 := KeysArea40+Chr(Temp49[Value17]);
    end
    else
    begin
      KeysArea40 := KeysArea40+Chr(Temp49[Value17 + 1] - 64);
      Inc(Value17);
    end;
    Inc(Value17);
  end;
  TermKeysGetTermKeys20 := KeysArea40;
end;

{$F+}
procedure TermKeysUpdateTermKeys15(Arg: Byte);
var
  Value: Byte;
  Temp: TByteArray3;
  Value20: Byte;
  Temp2: TByteArray1;
  Num2: Word absolute Temp;
begin
  if PhonArea3Count<>0 then
  begin
    FreeMem(PhonArea3Ptr, 2004);                                      { Return the work area to the heap. }
    PhonArea3Ptr := nil;
  end;
  if PhonArea4Count<>0 then
  begin
    FreeMem(PhonArea4Ptr, 2560);
    PhonArea4Ptr := nil;
  end;
  with CostArea24View7[Arg] do
  begin
    KeysArea24 := FieldValue;
    KeysArea10 := FieldValue3;
    if WritArea25 <> 0 then
    begin
      DownArea26 := 0;
    end
    else
    begin
      DownArea26 := FieldValue2;
    end;
    case KeysArea24 of
      1..9, 12:
        begin
          GetMem(PhonArea4Ptr, 2560);                                 { Allocate the work area. }
          ProcessTermEmul2(EmulArea22, EmulArea21);
          case KeysArea24 of
            1:
              begin
                SetTermEmul10(0);
                SetTermEmul9;
                KeysArea2 := 1;
              end;
            2:
              begin
                SetTermEmul10(0);
                SetTermEmul9;
                KeysArea2 := 0;
              end;
            3:
              begin
                SetTermEmul10(1);
                KeysArea2 := 1;
              end;
            4:
              begin
                SetTermEmul10(0);
                KeysArea2 := 1;
              end;
            5:
              begin
                SetTermEmul10(0);
                KeysArea2 := 0;
              end;
            6:
              begin
                SetTermEmul10(1);
                KeysArea2 := 0;
              end;
            7:
              begin
                SetTermEmul10(1);
                EmulArea26 := 0;
              end;
            8:
              begin
                SetTermEmul10(0);
                EmulArea26 := 0;
              end;
            9:
              begin
                DispatchTermEmul3(4);
                SetTermEmul9;
                EmulArea23 := 1;
                EmulArea24 := 1;
                EmulArea25 := 0;
                WritArea8 := 0;
              end;
            12:
              begin
                DispatchTermEmul3(0);
              end;
          end;
          SetTermEmul11(KeysArea10);
          EmulArea25 := FieldValue4;
          WritArea5Value := FieldValue5;
          WritArea59 := FieldValue7;
          DownArea27 := FieldValue6;
          WritArea60 := 255;
          if KeysArea33View[Arg].v <> 0 then
          begin
            WritArea60 := 127;
          end;
          EmulArea24 := FieldValue8;
          WritArea8 := FieldValue9;
        end;
      10, 11:
        begin
          DownArea27 := FieldValue6;
          if FieldWord = 0 then
          begin
            Num2 := PbSeArea4;
          end
          else
          begin
            Num2 := FieldWord;
          end;
          Value20 := InfoTextGetInfoText2(Num2);
          if Value20 <= 1 then
          begin
            Value := 1;
          end
          else
          begin
            Value := Value20 - 2;
          end;
          case KeysArea24 of
            10:
              begin
                PhonArea3Count := Longint(New(PCommObjObject, InitCommObj(0, Value)));
              end;
            11:
              begin
                PhonArea3Count := Longint(New(PCommObjObject, InitCommObj(1, Value)));
              end;
          end;
          PFields4(PhonArea3Ptr)^.v := KeysArea10;
          PFields5(PhonArea3Ptr)^.v := KeysArea10;
          PFields11(PhonArea3Ptr)^.v := FieldValue12;
          PFields12(PhonArea3Ptr)^.v := FieldValue4;
          PFields6(PhonArea3Ptr)^.v := FieldValue5;
          PFields13(PhonArea3Ptr)^.v := FieldValue13;
          PFields14(PhonArea3Ptr)^.v := FieldValue10;
          PFields15(PhonArea3Ptr)^.v := FieldValue14;
          if FieldValue11 = 0 then
          begin
            PFields16(PhonArea3Ptr)^.v := InfoTextGetInfoText4;
          end
          else
          begin
            PFields16(PhonArea3Ptr)^.v := FieldValue11;
          end;
        end;
      13, 14:
        begin
          CostArea99 := KeysArea10;
        end;
    end;
  end;
  WritReseUpdateWritRese15;
  DialogsUpdateDialogs12;
end;

{$F+}
procedure TermKeysUpdateConvert(Arg: String);
var
  Value17: Byte;
  Value15: Byte;
  Value16: Byte absolute Arg;
  Temp49: TItems3 absolute Arg;
begin
  ClearStart;
  Randomize;
  if (Random(4) = 2) and (KeysArea38 = 2) and (SetuArea7 = 187) then
  begin
    PhonArea23 := 1;
  end;
  WritArea38 := 7;
  if WritArea38 + 6<DosUti28GetDosUti28(1) then
  begin
    PhonArea19 := 0;
    KeysArea5 := Random(3) + 7;
  end;
  if Pos('/HOST', Arg) <> 0 then                                      { Locate the text in the string. }
  begin
    Value16 := 0;
    FileClosUpdateFileClos11;
  end
  else if Pos('/SCRIPT', Arg) <> 0 then
  begin
    Value17 := Pos('/SCRIPT', Arg);
    Delete(Arg, 1, Value17 + 7);
    UpdateSeleDire(StriMessGetStriMess29(Arg, 1), StriMessGetStriMess16(StriMessGetStriMess30(Arg, 1)));
    Value16 := 0;
  end
  else if Pos('/POINT', Arg) <> 0 then
  begin
    UpdateDosUti28(200);
    DosUti24UpdateDosUti2412(WritArea15);
    Value16 := 0;
    ClosRes3UpdateClosRes37(0, '', 0);
    LastKey := 65535;                                                 { Check the keyboard input. }
  end
  else if Pos('/BOSS', Arg) <> 0 then
  begin
    WritArea38 := Pos('/BOSS', Arg) + 5;
    SetuArea9 := 0;
    if (Temp49[WritArea38] = 58) and (Temp49[WritArea38 + 1] in [48..56]) then
    begin
      SetuArea9 := Word(StriMessGetStriMess5(Chr(Temp49[WritArea38 + 1])));
      if (SetuArea9 < 0) or (SetuArea9 > 8) then
      begin
        SetuArea9 := 1;
      end;
    end;
    if SetuArea9 = 0 then
    begin
      WritArea38 := 0;
      for WritArea38Index := 1 to 8 do
      begin
        if (PbSeArea370View3[WritArea38].v <> 0) and (HostArea41View[WritArea38].v <> 0) then
        begin
          Inc(WritArea38);
        end;
      end;
      if (WritArea38 = 0) or (WritArea38 = 1) and (KeysArea37Value <> 0) then
      begin
        SetuArea9 := 1;
      end;
    end;
    Value16 := 0;
    UpdateDosUti28(200);
    DosUti24UpdateDosUti2412(WritArea15);
    ClosRes3UpdateClosRes37(1, '', SetuArea9);
    LastKey := 65535;                                                 { Check the keyboard input. }
  end
  else if Pos('/CALL:', Arg) <> 0 then
  begin
    ClosRes3UpdateClosRes37(1, StriMessGetStriMess13(StriMessGetStriMess17(Copy(Arg, Pos('/CALL:', Arg) + 6, 255)), [32],
  95), 0);
    Value16 := 0;
    LastKey := 65535;
  end
  else if Pos('/COMPILE ', Arg) <> 0 then
  begin
    UpdateClosRes7(1);
    Value16 := 0;
    LastKey := 65535;                                                 { Check the keyboard input. }
  end
  else if Pos('/DIAL:', Arg) <> 0 then
  begin
    SetSize;
    if ClosArea65 <> 0 then
    begin
      Value17 := Pos('/DIAL:', Arg);
      Value15 := Pos('/', Copy(Arg, Value17 + 6, 255)) - 1;
      if Value15 = 0 then
      begin
        Value15 := 255;
      end;
      EntrUserUpdateEntrUser4(Copy(Arg, Value17 + 6, Value15));
      EntrUserUpdateEntrUser15(1);
    end;
  end
  else if (Pos('/FAX', Arg) <> 0) or (Pos('/CONVERT', Arg) <> 0) or (Pos('/PRINT', Arg) <> 0) then
  begin
    FileSendClearConvert(Arg);
    LastKey := 65535;                                                 { Check the keyboard input. }
  end
  else
  begin
    if DownArea26 = 0 then
    begin
      TermKeysUpdateTermKeys8('Press Alt-Z for help', 0);
    end;
    if SetuArea43 <> 0 then
    begin
      EntrUserUpdateEntrUser15(65535);
    end;
  end;
end;

{$F+}
procedure TermKeysUpdateKey;
begin
  DownArea12 := 0;
  LastKey := 0;                                                       { Check the keyboard input. }
  repeat
    while GetWritRese(FileArea50) <> 0 do
    begin
      WritArea79(FileArea50);
    end;
    while (ClosArea157(WritArea15) = 0) and (MousAsseGetMousAsse2 = 0) do
    begin
      DosUti28ReadTimeDosUti28(2);
      WriteMemory(1, ScreenRows, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
      ColoSeleUpdateColoSele22;
      while (ClosArea157(WritArea15) = 0) and (KeyReady = 0) and (SetuArea20>=DosUti28GetDosUti28(2)) do
      begin
        CostArea99 := WritArea97;
        ColoSeleUpdateColoSele14(1, 1, StriMessClearStriMess('Pause: sending '''+SetuArea21+''' in '+StriMessGetStriMess(
  SetuArea20 - DosUti28GetDosUti28(2), 3)+
' seconds, press any key to abort', ScreenCols));
        UpdateDosUti28(100);
      end;
      ColoSeleUpdateColoSele28;
      if (KeyReady = 0) and (ClosArea157(WritArea15) = 0) then
      begin
        WritReseUpdateDial(SetuArea21, 0);
      end;
    end;
  until KeyReady <> 0;
  LastKey := GetDosUti27;                                             { Check the keyboard input. }
  LastKey := 0;
  DownArea12 := 0;
  DosUti28ReadTimeDosUti28(6);
end;

{$F+}
function TermKeysGetTermKeys21(Arg: Byte): TStr5;
begin
  case Arg of
    1:
      begin
        TermKeysGetTermKeys21 := 'Yes';
      end;
    2:
      begin
        TermKeysGetTermKeys21 := 'Ask';
      end;
  else
    TermKeysGetTermKeys21 := 'No ';
  end;
end;

{$F+}
function GetLine(Arg: Word): TStr30;
var
  Temp50: TStr25;
  Value21: Byte;
  Dispatch6: TByteArray1;
begin
  Temp50 := StriMessGetStriMess17(' '+PbSeArea128);
  Value21 := Pos('@LINE', StriHelpGetStriHelp12(Temp50));             { Locate the text in the string. }
  if Value21 <> 0 then
  begin
    Delete(Temp50, Value21, 5);
    if Arg <> 0 then
    begin
      Insert(StriMessGetStriMess2(Arg), Temp50, Value21);
    end;
  end;
  GetLine := Temp50;
end;

{$F+}
procedure TermKeysCloseClose;
begin
  if WritArea26 <> 0 then
  begin
    Close(KeysArea39);                                                { Release the file handle. }
    KeysArea22 := IOResult;
    KeysArea12 := 1;
  end
  else
  begin
    KeysArea12 := 0;
  end;
  if KeysArea11 <> 0 then
  begin
    Close(WritArea118);                                               { Release the file handle. }
    KeysArea22 := IOResult;
    KeysArea13 := 1;
  end
  else
  begin
    KeysArea13 := 0;
  end;
end;

{$F+}
procedure TermKeysUpdateError;
var
  Value: TByteArray1;
begin
  if KeysArea12 <> 0 then
  begin
    WritArea26 := CreateTermKeys(KeysArea39Value);
    if WritArea26 = 0 then
    begin
      TermKeysUpdateTermKeys8('Error reopening capture file', 1);
    end;
  end;
  if KeysArea13 <> 0 then
  begin
    KeysArea11 := CreateTermKeys(WritArea118Value);
    if KeysArea11 = 0 then
    begin
      TermKeysUpdateTermKeys8('Error reopening log file', 1);
    end;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys16(Arg9: Byte; Arg5: Byte; Arg8: TStr1; Arg: TStr80);
var
  Value22: Byte;
  Value23: Byte;
begin
  Value23 := CostArea99;
  ColoSeleUpdateColoSele16(Arg9, Arg5, CostArea21, Arg);
  { Locate the text in the string. }
  Value22 := Pos(StriHelpGetStriHelp12(Arg8), StriHelpGetStriHelp12(Arg));
  if Value22 > 0 then
  begin
    ColoSeleUpdateColoSele9(Arg9 + Value22 - 1, Arg5, ModeArea44);
  end;
  CostArea99 := Value23;
end;

{$F+}
procedure TermKeysUpdateSelect(var Arg);
var
  Value: Byte;
  Dispatch25: TStr102;
  Temp51: TStr101;
  Temp52: TStr50 absolute Temp51;
  Temp53: TFields23 absolute Temp51;
  Temp54: TStr50 absolute Dispatch25;
  Temp55: TFields23 absolute Dispatch25;
  Temp56: TFields24 absolute Temp51;
  Temp57: TFields24 absolute Dispatch25;
  Temp58: TItems13 absolute Temp51;
begin
  Temp52 := GetStriMess(String(Arg));
  Temp53.v := String(Arg);
  Temp54 := StriHelpGetStriHelp12(String(Arg));
  Temp55.v := StriHelpGetStriHelp11(String(Arg));
  Value := DialogsGetDialogs14('Select name style, ESC to edit                  ', Temp51, Temp56.v, Dispatch25, Temp57.v,
  0, 1);
  if Value > 0 then
  begin
    TStr50(Arg) := Temp58[Value];
  end
  else
  begin
    Byte(Arg) := 0;
  end;
end;

{$F+}
procedure TermKeysUpdateTermKeys17;
var
  Temp: TStr3;
begin
  if SetuArea7 = 187 then
  begin
    Temp := '+';
  end
  else
  begin
    Temp := '-';
  end;
  DosUti24UpdateDosUti249(WritArea15Ptr, 'T001;'+StriMessGetStriMess3(DownArea6Value, 2)+';'+Temp+';'+KeysArea4);
  WritReseClearWritRese;
end;

{$F+}
procedure TermKeysUpdateDirectory(Arg7: String; Arg: Byte);
var
  Temp59: TStr7;
  Temp60: TStr129;
  Num15: Word;
  Idx3: Integer;
  Temp61: TByteArray8;
  Temp62: TByteArray8;
  TextBuf2: String;
  Temp63: TStr6 absolute Temp59;
  Value24: Byte absolute Temp61;
  Num16: Word absolute Temp61;
  Temp64: TStr128 absolute Temp60;
  Temp65: TFields5 absolute Temp61;
  Value25: Byte absolute TextBuf2;
  Value26: Byte absolute Temp60;
  Value27: Byte absolute Temp62;
  Num17: Word absolute Temp62;
  Value28: Byte absolute Arg7;
begin
  Temp63 := 'PROMPT';
  if Value28 <> 0 then
  begin
    if ChangeClosRe10(Arg7) = 0 then
    begin
      TermKeysUpdateTermKeys8('Could not change to directory', 1);
    end;
  end
  else
  begin
    ChangeClosRe10(ClosArea64);
  end;
  FileTextUpdateFileText3(Value24);
  if Num16 <> 0 then
  begin
    TextBuf2 := GetEnv(Temp59);
    Temp64 := TextBuf2+'[TE] ';
    Num15 := Temp65.v;
    if Value25 < Value26 then
    begin
      Inc(Num15, Value26 - Value25);
    end;
    FileTextClearFileText(Value27, Num15);
    if Num17 <> 0 then
    begin
      FileTextClearFileText2(Temp61, Temp62);
      TextBuf2 := ParamStr(0);
      if FileTextClearFileText3(Temp62, Temp59, Temp60) = 0 then
      begin
        Exit;
      end;
      if FileTextGetFileText4(Temp62, TextBuf2) = 0 then
      begin
      end;
      FileTextUpdateFileText5(Temp62);
      if RunExternalProgram('', '', Arg, 0, 1) <> 0 then
      begin
      end;
      FileTextUpdateFileText5(Temp61);
      if Idx3 >= 0 then
      begin
        FileTextUpdateFileText4(Value27);
      end;
    end;
  end;
end;

{$F+}
procedure UpdateKeyboard;
begin
  WritArea38 := DialogsGetDialogs12('Select keyboard action               ', 'Edit current keyboard ('+KeysArea23+'.KBD)',
'Load new keyboard', 0, 1);
  if WritArea38 = 1 then
  begin
    UpdateKeybWrit(KeysArea23, 0, 0);
  end
  else if WritArea38 = 2 then
  begin
    TermScrUpdateTermScr9;
  end;
end;

end.
