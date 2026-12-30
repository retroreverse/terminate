{ User entries. }
{$G+,A+}
unit EntrUser;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, CounCode, DosUti31, PbFiles, LogCfg, TermKeys,
  ConnStar, WritTime, LineTime, SortMenu, ClosRe10, ConnStri, DosUti24, DosUti26, ColoSele, DosUti28, WritRese, DosUti27,
  TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..293] of TStr220;
  TItem = record v: TStr50; x: array[1..170] of Byte end;
  TItems2 = array[0..293] of TItem;
  TItems3 = array[0..16249] of Pointer;
  PWord = ^Word;
  PFields = ^TByteArray249;
  TFields = record x: array[1..2] of Byte; v: TByteArray247 end;
  PFields2 = ^TFields;
  TFields2 = record x: array[1..219] of Byte; v: Byte end;
  PFields3 = ^TFields2;
  TFields3 = record x: array[1..220] of Byte; v: Byte end;
  PFields4 = ^TFields3;
  TFields4 = record x: array[1..221] of Byte; v: Byte end;
  PFields5 = ^TFields4;
  TFields5 = record x: array[1..222] of Byte; v: Byte end;
  PFields6 = ^TFields5;
  TFields6 = record x: array[1..58] of Byte; v: Byte end;
  PFields7 = ^TFields6;
  TFields7 = record x: array[1..63] of Byte; v: Byte end;
  PFields8 = ^TFields7;
  TFields8 = record x: array[1..59] of Byte; v: Longint end;
  PFields9 = ^TFields8;
  TView = record case Byte of 0: (Filler: Byte) end;
  TItem2 = record v: TView; x: array[1..55] of Byte end;
  TItems4 = array[0..1159] of TItem2;
  TItem3 = record v: Byte; x: array[1..38] of Byte end;
  TItems5 = array[0..1665] of TItem3;
  TItems6 = array[0..1249] of TStr51;
  TItems7 = array[0..16249] of TStr3;
  TItems8 = array[0..1584] of TStr40;
  TItems9 = array[0..32499] of Word;
  TItems10 = array[0..64999] of Byte;
  TView2 = record case Byte of 0: (FieldText: String);
    1: (FieldData: TStr30);
    2: (Filler2: array[1..31] of Byte; FieldValue: Byte);
    3: (Filler3: array[1..31] of Byte; FieldText2: String);
    4: (Filler4: array[1..31] of Byte; FieldData2: TStr24);
    5: (Filler5: array[1..56] of Byte; FieldValue2: Byte);
    6: (Filler6: array[1..57] of Byte; FieldValue3: Byte);
    7: (Filler7: array[1..61] of Byte; FieldValue4: Byte);
    8: (Filler8: array[1..64] of Byte; FieldValue5: Byte);
    9: (Filler9: array[1..64] of Byte; FieldText3: String);
    10: (Filler10: array[1..73] of Byte; FieldValue6: Byte);
    11: (Filler11: array[1..74] of Byte; FieldValue7: Byte);
    12: (Filler12: array[1..75] of Byte; FieldValue8: Byte);
    13: (Filler13: array[1..76] of Byte; FieldValue9: Byte);
    14: (Filler14: array[1..76] of Byte; FieldText4: String);
    15: (Filler15: array[1..76] of Byte; FieldData3: TStr24);
    16: (Filler16: array[1..101] of Byte; FieldValue10: Byte);
    17: (Filler17: array[1..101] of Byte; FieldWord: Word);
    18: (Filler18: array[1..103] of Byte; FieldValue11: Byte);
    19: (Filler19: array[1..103] of Byte; FieldWord2: Word);
    20: (Filler20: array[1..105] of Byte; FieldValue12: Byte);
    21: (Filler21: array[1..106] of Byte; FieldText5: String);
    22: (Filler22: array[1..106] of Byte; FieldData4: TStr40);
    23: (Filler23: array[1..147] of Byte; FieldText6: String);
    24: (Filler24: array[1..147] of Byte; FieldData5: TStr40);
    25: (Filler25: array[1..188] of Byte; FieldValue13: Byte);
    26: (Filler26: array[1..189] of Byte; FieldValue14: Byte);
    27: (Filler27: array[1..190] of Byte; FieldValue15: Byte);
    28: (Filler28: array[1..190] of Byte; FieldText7: String);
    29: (Filler29: array[1..199] of Byte; FieldValue16: Byte);
    30: (Filler30: array[1..199] of Byte; FieldText8: String);
    31: (Filler31: array[1..199] of Byte; FieldData6: TStr8);
    32: (Filler32: array[1..208] of Byte; FieldValue17: Byte);
    33: (Filler33: array[1..208] of Byte; FieldText9: String);
    34: (Filler34: array[1..217] of Byte; FieldValue18: Byte);
    35: (Filler35: array[1..218] of Byte; FieldValue19: Byte);
    36: (Filler36: array[1..219] of Byte; FieldValue20: Byte);
    37: (Filler37: array[1..220] of Byte; FieldValue21: Byte);
    38: (Filler38: array[1..221] of Byte; FieldWord3: Word);
    39: (Filler39: array[1..223] of Byte; FieldWord4: Word);
    40: (Filler40: array[1..225] of Byte; FieldValue22: Byte);
    41: (Filler41: array[1..225] of Byte; FieldWord5: Word);
    42: (Filler42: array[1..227] of Byte; FieldValue23: Byte);
    43: (Filler43: array[1..227] of Byte; FieldCount: Longint);
    44: (Filler44: array[1..231] of Byte; FieldValue24: Byte);
    45: (Filler45: array[1..231] of Byte; FieldCount2: Longint);
    46: (Filler46: array[1..235] of Byte; FieldValue25: Byte);
    47: (Filler47: array[1..235] of Byte; FieldCount3: Longint);
    48: (Filler48: array[1..239] of Byte; FieldValue26: Byte);
    49: (Filler49: array[1..239] of Byte; FieldCount4: Longint);
    50: (Filler50: array[1..243] of Byte; FieldValue27: Byte);
    51: (Filler51: array[1..243] of Byte; FieldCount5: Longint) end;
  TFields9 = record x: array[1..2] of Byte; v: Byte end;
  PFields10 = ^TFields9;
  TFields10 = record x: array[1..2] of Byte; v: TView2 end;
  PFields11 = ^TFields10;
  TFields11 = record x: array[1..2] of Byte; v: String end;
  PFields12 = ^TFields11;
  TFields12 = record x: array[1..33] of Byte; v: String end;
  PFields13 = ^TFields12;
  TFields13 = record x: array[1..33] of Byte; v: Byte end;
  PFields14 = ^TFields13;
  TView3 = record case Byte of 0: (Filler: array[1..28] of Byte; FieldValue28: Byte);
    1: (Filler52: array[1..29] of Byte; FieldValue29: Byte);
    2: (Filler2: array[1..30] of Byte; FieldValue30: Byte) end;
  TItem4 = record v: TView3; x: array[1..25] of Byte end;
  TItems11 = array[0..1159] of TItem4;
  TFields14 = record x: array[1..108] of Byte; v: String end;
  PFields15 = ^TFields14;
  TFields15 = record x: array[1..149] of Byte; v: String end;
  PFields16 = ^TFields15;
  TFields16 = record x: array[1..78] of Byte; v: String end;
  PFields17 = ^TFields16;
  TFields17 = record x: array[1..103] of Byte; v: Word end;
  PFields18 = ^TFields17;
  TFields18 = record x: array[1..105] of Byte; v: Word end;
  PFields19 = ^TFields18;
  TFields19 = record x: array[1..107] of Byte; v: Byte end;
  PFields20 = ^TFields19;
  TFields20 = record x: array[1..201] of Byte; v: Byte end;
  PFields21 = ^TFields20;
  TFields21 = record x: array[1..210] of Byte; v: Byte end;
  PFields22 = ^TFields21;
  TFields22 = record x: array[1..77] of Byte; v: Byte end;
  PFields23 = ^TFields22;
  TFields23 = record x: array[1..76] of Byte; v: Byte end;
  PFields24 = ^TFields23;
  TFields24 = record x: array[1..223] of Byte; v: Word end;
  PFields25 = ^TFields24;
  TFields25 = record x: array[1..225] of Byte; v: Word end;
  PFields26 = ^TFields25;
  TFields26 = record x: array[1..227] of Byte; v: Word end;
  PFields27 = ^TFields26;
  TFields27 = record x: array[1..229] of Byte; v: Longint end;
  PFields28 = ^TFields27;
  TFields28 = record x: array[1..241] of Byte; v: Longint end;
  PFields29 = ^TFields28;
  TFields29 = record x: array[1..237] of Byte; v: Longint end;
  PFields30 = ^TFields29;
  TFields30 = record x: array[1..233] of Byte; v: Longint end;
  PFields31 = ^TFields30;
  TFields31 = record x: array[1..75] of Byte; v: Byte end;
  PFields32 = ^TFields31;
  TItems12 = array[0..1159] of TStr55;
  TItem5 = record v: TStr8; x: array[1..47] of Byte end;
  TItems13 = array[0..1159] of TItem5;
  TFields32 = record x: array[1..201] of Byte; v: String end;
  PFields33 = ^TFields32;
  TFields33 = record x: array[1..210] of Byte; v: String end;
  PFields34 = ^TFields33;
var
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  ModeArea40Count: Longint absolute ModeArea40;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  AllCharsView: TSet32 absolute AllChars;
  LogCArea3Index: Integer absolute LogCArea3;
  SendAreaIndex: Integer absolute SendArea;
  WritArea96Word: Word absolute WritArea96;
  WritArea128Value: Byte absolute WritArea128;
  EntrArea9Word: Word absolute EntrArea9;
  LogCArea2Text: String absolute LogCArea2;
  DownArea6Value: Byte absolute DownArea6;
  KeyTAreaValue: Byte absolute KeyTArea;
  ConfigCharsView: TSet32 absolute ConfigChars;
  UtilityCharsView: TSet32 absolute UtilityChars;
  WritArea41Ptr: Pointer absolute WritArea41;
  WritArea41Value: Byte absolute WritArea41;
  EntrArea4Value: Byte absolute EntrArea4;
  DownArea23Text: String absolute DownArea23;
  WritArea103Text: String absolute WritArea103;
  WritArea91Value: Byte absolute WritArea91;
  EntrArea11Index: Integer absolute EntrArea11;
  WritArea42Word: Word absolute WritArea42;
  EntrArea12Value: Byte absolute EntrArea12;
  EntrArea11Value: Byte absolute EntrArea11;
  LogCArea3Value: Byte absolute LogCArea3;
  WritArea39Word: Word absolute WritArea39;
  EntrArea5Value: Byte absolute EntrArea5;
  WritArea64Value: Byte absolute WritArea64;
  CostArea46View: TItems absolute CostArea46;
  CostArea46View4: TItems2 absolute CostArea46;
  PbFiArea8View: TItems3 absolute PbFiArea8;
  CfgArea5View6: TItems4 absolute CfgArea5;
  ModeArea68View: TItems5 absolute ModeArea68;
  ModeArea51View: TItems6 absolute ModeArea51;
  ModeArea52View: TItems6 absolute ModeArea52;
  ModeArea54View: TItems6 absolute ModeArea54;
  ModeArea55View: TItems6 absolute ModeArea55;
  MonthAbbrevView: TItems7 absolute MonthAbbrev;
  WritArea111View: TItems8 absolute WritArea111;
  ModeArea39View: TItems9 absolute ModeArea39;
  ModeArea26View: TItems10 absolute ModeArea26;
  CfgArea5View4: TItems11 absolute CfgArea5;
  EntrArea15View: TItems12 absolute EntrArea15;
  ModeArea46View: TItems12 absolute ModeArea46;
  EntrArea15View2: TItems13 absolute EntrArea15;
function EntrUserGetUser(var Arg): Word;
procedure UpdateEntrUser(Arg2: Word; Arg: TByteArray247);
procedure EntrUserUpdateEntrUser(Arg: Word);
procedure EntrUserUpdateEntrUser3(Arg3: Word; Arg: Byte);
procedure EntrUserUpdateEntrUser4(Arg: String);
procedure EntrUserUpdateEntrUser15(Arg: Word);
implementation

{$F+}
function EntrUserGetUser(var Arg): Word;
begin
  WriteMemory(CentreCol - 32, 3, CentreCol + 32, 16, CostArea20, CostArea21, 3, 2, HostArea15,
  ' Select user profile to use at login ');
  ColoSeleUpdateColoSele16(54, 13, CostArea20, Chr(ModeArea6)+' E Edit '+Chr(ModeArea5));
  ColoSeleUpdateColoSele10(55, 13, 62, 13, HostArea15);
  CostArea99 := CostArea21;
  for WritArea38Index := 1 to 12 do
  begin
    ColoSeleUpdateColoSele14(2, WritArea38Value, 'User '+StriMessGetStriMess(WritArea38, 2));
  end;
  CostArea99 := CostArea22;
  for WritArea38Index := 1 to 12 do
  begin
    ColoSeleUpdateColoSele14(13, WritArea38Value, CostArea46View[WritArea38]);
  end;
  ClosArea71 := Byte(Arg);
  repeat
    ModeArea4 := 1;
    ModeArea40Count := 2097221;
    DosUti26UpdateDosUti2611('USERSSET.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 12, ClosArea71, CostArea23, 1, 9, 0);
    if LastKey = 13 then
    begin
      Byte(Arg) := ClosArea71;
    end
    else if (LastKey = 69) or (LastKey = 32) then
    begin
      LastKey := DosUti26GetDosUti2611(13, ClosArea71, CostArea22, SetuArea17, 50, CostArea46View4[ClosArea71].v,
  AllCharsView);
      CostArea46View4[ClosArea71].v := StriMessGetStriMess17(CostArea46View[ClosArea71]);
      LastKey := 0;
    end;
  until (LastKey = 27) or (LastKey = 13);                             { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
  EntrUserGetUser := LastKey;
  LastKey := 0;
end;

{$F+}
procedure UpdateEntrUser(Arg2: Word; Arg: TByteArray247);
var
  Num: Word;
begin
  if LogCArea3Index < 500 then
  begin
    if (SendAreaIndex > 0) and (Longint(Arg2)<=SendAreaIndex) then
    begin
      Inc(SendArea);
    end;
    if Longint(Arg2)>LogCArea3Index + 1 then
    begin
      Arg2 := LogCArea3 + 1;
    end;
    if Arg2 = 0 then
    begin
      Arg2 := 1;
    end;
    Inc(LogCArea3);
    GetMem(PbFiArea8View[LogCArea3], 249);                            { Allocate the work area. }
    PWord(PbFiArea8View[LogCArea3])^ := 0;
    for Num := LogCArea3 - 1 downto Arg2 do
    begin
      PFields(PbFiArea8View[Num + 1])^ := PFields(PbFiArea8View[Num])^;
    end;
    PFields2(PbFiArea8View[Arg2])^.v := Arg;
    Inc(WritArea96Word);
  end;
end;

{$F+}
procedure EntrUserUpdateEntrUser(Arg: Word);
var
  Num2: Word;
begin
  for Num2 := Arg to LogCArea3 - 1 do
  begin
    PFields(PbFiArea8View[Num2])^ := PFields(PbFiArea8View[Num2 + 1])^;
  end;
  FreeMem(PbFiArea8View[LogCArea3], 249);                             { Return the work area to the heap. }
  Dec(LogCArea3);
end;

{$F+}
procedure EntrUserUpdateEntrUser3(Arg3: Word; Arg: Byte);
var
  Value: Byte;
  {$F+}
  procedure EntrUserUpdateEntrUser2(InnerArg: Byte);
  begin
    CostArea99 := CostArea22;
    case InnerArg of
      1:
        begin
          ColoSeleUpdateColoSele24(70, 15, PFields3(PbFiArea8View[Arg3])^.v);
        end;
      2:
        begin
          ColoSeleUpdateColoSele24(70, 16, PFields4(PbFiArea8View[Arg3])^.v);
        end;
      3:
        begin
          ColoSeleUpdateColoSele24(70, 17, PFields5(PbFiArea8View[Arg3])^.v);
        end;
      4:
        begin
          SetuArea9 := ColoSeleGetColoSele4(53, 3, CostArea20, CostArea21, HostArea15, PFields6(PbFiArea8View[Arg3])^.v);
          ColoSeleUpdateColoSele9(70, 18, PFields6(PbFiArea8View[Arg3])^.v);
        end;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
  end;

  {$F+}
  procedure ClearPhone;
  var
    Addr: Pointer;
    Value2: Byte absolute Addr;
    Total: Longint absolute Addr;
  begin
    Value := DialogsGetDialogs20(PFields7(PbFiArea8View[Arg3])^.v);
    Addr := nil;
    Move(PFields8(PbFiArea8View[Arg3])^.v, Value2, 3);                { Copy the data to the destination. }
    with CfgArea5View6[Value].v do
    begin
      ColoSeleUpdateColoSele16(34, 19, CostArea22, StriMessGetStriMess2(Total)+'     ');
      ColoSeleUpdateColoSele14(64, 19, StriMessGetStriMess2(PFields9(PbFiArea8View[Arg3])^.v)+'      ');
    end;
  end;

begin
  if TermKeysGetTermKeys2(2) <> 0 then
  begin
    DosUArea16 := 1;
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, CostArea20, CostArea21, 3, 0, HostArea15,
  ' View/Edit phone entry ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(0, ScreenRows - 2, Chr(ColoArea17)+ClearStriMess(ColoArea14, 78)+Chr(ColoArea18));
    if ScreenRows > 25 then                                           { Allow for the current screen height. }
    begin
      ColoSeleUpdateColoSele14(0, 23, Chr(ModeArea5)+ClearStriMess(ColoArea14, 78)+Chr(ModeArea6));
    end;
    ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele11(21, 1, 21, 22, 179);
    ColoSeleUpdateColoSele14(21, 23, Chr(CostArea4));
    ColoSeleUpdateColoSele14(0, ScreenRows - 1, ClearStriMess(32, 80));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'System name');
    TermKeysUpdateTermKeys16(2, 2, 'P', 'Phone number');
    TermKeysUpdateTermKeys16(2, 3, 'D', 'Device');
    TermKeysUpdateTermKeys16(2, 4, 'U', 'User profile');
    TermKeysUpdateTermKeys16(2, 5, 'W', 'Password');
    TermKeysUpdateTermKeys16(2, 6, 'O', 'Opening hours');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Terminal');
    TermKeysUpdateTermKeys16(2, 8, 'X', 'Dial prefix');
    TermKeysUpdateTermKeys16(2, 9, 'F', 'Dial suffix');
    TermKeysUpdateTermKeys16(2, 10, 'R', 'Clear last call');
    TermKeysUpdateTermKeys16(2, 11, 'A', 'Autologin');
    TermKeysUpdateTermKeys16(2, 12, '', 'Comment 1');
    TermKeysUpdateTermKeys16(2, 13, '', 'Comment 2');
    TermKeysUpdateTermKeys16(2, 14, 'L', 'Download path');
    TermKeysUpdateTermKeys16(2, 15, 'K', 'Keyboard mapping');
    TermKeysUpdateTermKeys16(2, 16, 'B', 'Translation table');
    TermKeysUpdateTermKeys16(2, 17, 'C', 'Capture file');
    TermKeysUpdateTermKeys16(2, 18, 'N', 'Note file');
    TermKeysUpdateTermKeys16(2, 19, 'I', 'Baud information');
    TermKeysUpdateTermKeys16(2, 20, 'M', 'Time used/Connects');
    TermKeysUpdateTermKeys16(2, 21, 'G', 'Transfer guess');
    TermKeysUpdateTermKeys16(2, 22, 'E', 'Costs used');
    ColoSeleUpdateColoSele14(23, 19, 'Minimum  :                Last call  :');
    ColoSeleUpdateColoSele14(23, 20, 'Time used:                Connects   :');
    ColoSeleUpdateColoSele14(23, 21, 'Upload kb:                Download kb:');
    ColoSeleUpdateColoSele14(23, 22, 'Total    :                This month :');
    ColoSeleUpdateColoSele14(31, 15, '.KBD');
    ColoSeleUpdateColoSele14(31, 16, '.XLT');
    ColoSeleUpdateColoSele14(31, 17, '.CAP');
    ColoSeleUpdateColoSele14(31, 18, '.NOT');
    ColoSeleUpdateColoSele14(49, 15, '1 Local Echo');
    ColoSeleUpdateColoSele14(49, 16, '2 StripHigh');
    ColoSeleUpdateColoSele14(49, 17, '3 Erase backspace');
    ColoSeleUpdateColoSele14(49, 18, '4 Color');
    ColoSeleUpdateColoSele10(49, 15, 49, 18, ModeArea44);
    CostArea99 := CostArea22;
    with PFields11(PbFiArea8View[Arg3])^.v do
    begin
      ColoSeleUpdateColoSele14(23, 1, FieldText);
      ColoSeleUpdateColoSele14(23, 2, TermKeysGetTermKeys15(FieldText2));
      ColoSeleUpdateColoSele14(23, 3, GetError(FieldValue2));
      ColoSeleUpdateColoSele14(23, 4, CostArea46View[FieldValue12]);
      ColoSeleUpdateColoSele14(23, 5, TermKeysGetTermKeys14(FieldText4));
      ColoSeleUpdateColoSele14(23, 6, StriMessGetStriMess3(FieldWord div 60, 2)+':'+StriMessGetStriMess3(FieldWord mod 60,
  2)+' - '+StriMessGetStriMess3(
FieldWord2 div 60, 2)+':'+StriMessGetStriMess3(FieldWord2 mod 60, 2));
      ColoSeleUpdateColoSele14(23, 7, Copy(DialogsGetTerminal(ModeArea68View[FieldValue6].v, 0), 1, 12));
      ColoSeleUpdateColoSele14(23, 8, StriMessClearStriMess(ModeArea51View[FieldValue8], 17)+'('+TermKeysGetTermKeys15(
ModeArea52View[FieldValue8])+')');
      ColoSeleUpdateColoSele14(23, 9, StriMessClearStriMess(ModeArea54View[FieldValue7], 17)+'('+TermKeysGetTermKeys15(
ModeArea55View[FieldValue7])+')');
      if FieldWord3 <> 0 then
      begin
        UpdateDosUti31(FieldWord3, WritArea128Value);
        ColoSeleUpdateColoSele14(23, 10, StriMessGetStriMess(LogCArea22, 2)+'-'+MonthAbbrevView[LogCArea21]+'-'+
  StriMessGetStriMess2(WritArea128)+'  '+DosUti28GetDosUti285(
FieldWord4)+' ('+StriMessGetStriMess2(KeysArea20 - FieldWord3)+' days ago)');
      end;
      if FieldValue13 = 0 then
      begin
        ColoSeleUpdateColoSele14(23, 11, 'Autologin disabled');
      end
      else
      begin
        ColoSeleUpdateColoSele14(23, 11, WritArea111View[FieldValue13]);
      end;
      ColoSeleUpdateColoSele14(23, 12, FieldText5);
      ColoSeleUpdateColoSele14(23, 13, FieldText6);
      ColoSeleUpdateColoSele14(23, 14, ModemEdGetModemEd2(FieldValue14));
      ColoSeleUpdateColoSele14(23, 15, FieldText3);
      ColoSeleUpdateColoSele14(23, 16, FieldText7);
      ColoSeleUpdateColoSele14(23, 17, FieldText8);
      ColoSeleUpdateColoSele14(23, 18, FieldText9);
      ClearPhone;
      ColoSeleUpdateColoSele14(36, 20, WritReseGetWritRese(FieldCount));
      ColoSeleUpdateColoSele14(64, 20, StriMessGetStriMess2(FieldWord5));
      ColoSeleUpdateColoSele14(36, 21, StriMessGetStriMess2(FieldCount2));
      ColoSeleUpdateColoSele14(64, 21, StriMessGetStriMess2(FieldCount3));
      ColoSeleUpdateColoSele14(36, 22, StriMessGetStriMess43(FieldCount4));
      ColoSeleUpdateColoSele14(64, 22, StriMessGetStriMess43(FieldCount5));
      ColoSeleUpdateColoSele14(70, 15, StriMessGetStriMess27(FieldValue18));
      ColoSeleUpdateColoSele14(70, 16, StriMessGetStriMess27(FieldValue19));
      ColoSeleUpdateColoSele14(70, 17, StriMessGetStriMess27(FieldValue20));
      ColoSeleUpdateColoSele16(70, 18, FieldValue21, #254);
      ColoSeleUpdateColoSele16(0, ScreenRows - 1, 7, '  ');
      repeat
        DosUti26UpdateDosUti2611('PHONEBOO.HLP', '');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        DosUArea18 := CentreCol - 37;
        DosUArea17 := 78;
        if EntrArea2 = 1 then
        begin
          LineTimeOpenLine(35);
          ModeArea4 := 1;
          for WritArea38Index := 1 to 4 do
          begin
            ModeArea39View[WritArea38] := WritArea38 + 48;
          end;
          ModeArea42 := 21692755;
          ModeArea43 := 19988813;
          EntrArea8 := 19267593;
          EntrArea9Word := 271;
          LogCArea2Text := 'SPDUWOTXFRA'#0#0'LKBCNIMGE';
          Move(CostArea8, CostArea9, LogCArea2);                      { Copy the data to the destination. }
          LastKey := DosUti26ClearDosUti26(1, 22, EntrArea3, CostArea23, 1, 20, 1);
          if (LastKey >= 49) and (LastKey <= 52) then
          begin
            EntrUserUpdateEntrUser2(LastKey - 48);
          end
          else if (LastKey = 331) or (LastKey = 333) or (LastKey = 9) or (LastKey = 271) then
          begin
            EntrArea2 := 2;
          end
          else if LastKey = 305 then
          begin
            if DownArea6Value <> 0 then
            begin
              DialogsUpdateMenu;
            end
            else if FieldValue17 = 0 then
            begin
              TermKeysUpdateTermKeys8('No notefile defined', 1);
            end
            else if ReportDialogsEditor(PbFiArea19+FieldText9+'.NOT') <> 0 then
            begin
            end;
          end
          else if LastKey = 294 then
          begin
            if FieldValue16 = 0 then
            begin
              TermKeysUpdateTermKeys8('No capturefile defined for this entry', 1);
            end
            else if ReportDialogsEditor(SetuArea84+FieldText8+'.CAP') <> 0 then
            begin
            end;
          end
          else if (LastKey <> 27) and (LastKey <> 339) or ((EntrArea3 = 15) or (EntrArea3 = 16) or (EntrArea3 = 18)) and (
  LastKey =
339) then
          begin
            case EntrArea3 of
              1:
                begin
                  SetuArea9 := WritReseGetWritRese2(23, 1, 30, FieldData);
                end;
              2:
                begin
                  if (FieldValue = 0) and (DialogsGetDialogs11('International number', 0, 0) <> 0) then
                  begin
                    WritArea38 := PbSeArea53;
                    ModemEdUpdateModemEd8(WritArea38Value);
                    FieldData2 := CounCodeGetCounCode5(PbSeArea53);
                    if LastKey = 13 then                              { Check the keyboard input. }
                    begin
                      FieldData2 := FieldText2+StriMessGetStriMess2(WritArea38);
                    end;
                    KeyTAreaValue := 0;
                    LastKey := 0;
                  end;
                  SetuArea9 := WritReseGetWritRese2(23, 2, 24, FieldData2);
                  ColoSeleUpdateColoSele16(23, 2, CostArea22, StriMessClearStriMess(TermKeysGetTermKeys15(FieldText2),
  25));
                end;
              3:
                begin
                  ShowDialogsDevice(50, FieldValue2);
                  ColoSeleUpdateColoSele16(23, 3, CostArea22, GetError(FieldValue2));
                end;
              4:
                begin
                  SetuArea9 := EntrUserGetUser(FieldValue12);
                  ColoSeleUpdateColoSele16(23, 4, CostArea22, StriMessClearStriMess(CostArea46View[FieldValue12], 50));
                end;
              5:
                begin
                  SetDialogsPassword(FieldValue9);
                  CostArea2 := 0;
                  repeat
                    SetuArea9 := DosUti26GetDosUti2611(23, 5, CostArea22, SetuArea17, 24, FieldData3, AllCharsView);
                  until (SetuArea9 = 27) or (DialogsAllocBufferPassword(FieldValue9, 24, 1) <> 0);
                  CostArea2 := 1;
                  if FieldValue9 = 0 then
                  begin
                    FillChar(FieldValue9, 25, 0);                     { Initialise the work area. }
                  end;
                  ColoSeleUpdateColoSele14(23, 5, StriMessClearStriMess(TermKeysGetTermKeys14(FieldText4), 24));
                end;
              6:
                begin
                  LogCArea2Text := StriMessGetStriMess3(FieldWord div 60, 2)+':'+StriMessGetStriMess3(FieldWord mod 60,
  2);
                  SetuArea9 := DosUti26GetDosUti2611(23, 6, CostArea22, SetuArea17, 5, LogCArea2Text, ConfigCharsView+[58]);
                  WritReseUpdateWritRese19(LogCArea2Text, FieldValue10);
                  ColoSeleUpdateColoSele16(23, 6, CostArea22, StriMessGetStriMess3(FieldWord div 60, 2)+':'+
  StriMessGetStriMess3(FieldWord mod 60, 2));
                  if SetuArea9 <> 27 then
                  begin
                    LogCArea2Text := StriMessGetStriMess3(FieldWord2 div 60, 2)+':'+StriMessGetStriMess3(FieldWord2 mod
  60, 2);
                    SetuArea9 := DosUti26GetDosUti2611(31, 6, CostArea22, SetuArea17, 5, LogCArea2Text, ConfigCharsView+
  [58]);
                    WritReseUpdateWritRese19(LogCArea2Text, FieldValue11);
                    ColoSeleUpdateColoSele16(31, 6, CostArea22, StriMessGetStriMess3(FieldWord2 div 60, 2)+':'+
  StriMessGetStriMess3(FieldWord2 mod 60, 2));
                  end;
                end;
              7:
                begin
                  ModemEdUpdateTerminal(FieldValue6);
                  ColoSeleUpdateColoSele16(23, 7, CostArea22, StriMessClearStriMess(Copy(DialogsGetTerminal(
  ModeArea68View[FieldValue6].v, 0), 1, 12),
12));
                end;
              8:
                begin
                  ModemEdUpdateDial(FieldValue8);
                  ColoSeleUpdateColoSele16(23, 8, CostArea22, StriMessClearStriMess(ModeArea51View[FieldValue8], 17)+'('+
  StriMessClearStriMess(TermKeysGetTermKeys15(
ModeArea52View[FieldValue8])+')', 36));
                end;
              9:
                begin
                  ModemEdUpdateDial2(FieldValue7);
                  ColoSeleUpdateColoSele16(23, 9, CostArea22, StriMessClearStriMess(ModeArea54View[FieldValue7], 17)+'('+
  StriMessClearStriMess(TermKeysGetTermKeys15(
ModeArea55View[FieldValue7])+')', 36));
                end;
              10:
                begin
                  FieldWord3 := 0;
                  FieldWord4 := 0;
                  CostArea99 := CostArea22;
                  ColoSeleUpdateColoSele13(23, 10, 32, 40);
                end;
              11:
                begin
                  WritTimeUpdateSelect(FieldValue13);
                  CostArea99 := CostArea22;
                  if FieldValue13 = 0 then
                  begin
                    ColoSeleUpdateColoSele14(23, 11, StriMessClearStriMess('Autologin disabled', 40));
                  end
                  else
                  begin
                    ColoSeleUpdateColoSele14(23, 11, StriMessClearStriMess(WritArea111View[FieldValue13], 40));
                  end;
                  LastKey := 0;                                       { Check the keyboard input. }
                end;
              12:
                begin
                  SetuArea9 := WritReseGetWritRese2(23, 12, 40, FieldData4);
                end;
              13:
                begin
                  SetuArea9 := WritReseGetWritRese2(23, 13, 40, FieldData5);
                end;
              14:
                begin
                  ModemEdUpdateDownload(FieldValue14);
                  ColoSeleUpdateColoSele16(23, 14, CostArea22, StriMessClearStriMess(ModemEdGetModemEd2(FieldValue14),
  47));
                end;
              15:
                begin
                  if LastKey = 339 then                               { Check the keyboard input. }
                  begin
                    FieldValue5 := 0;
                  end
                  else
                  begin
                    ModemEdUpdateModemEd3('Keyboards', PbFiArea19, 'KBD', 0, FieldValue5);
                  end;
                  ColoSeleUpdateColoSele16(23, 15, CostArea22, StriMessClearStriMess(FieldText3, 8));
                end;
              16:
                begin
                  if LastKey = 339 then                               { Check the keyboard input. }
                  begin
                    FieldValue15 := 0;
                  end
                  else
                  begin
                    TermScrWriteClose(FieldValue15);
                  end;
                  ColoSeleUpdateColoSele16(23, 16, CostArea22, StriMessClearStriMess(FieldText7, 8));
                end;
              17:
                begin
                  if FieldValue16 = 0 then
                  begin
                    { Extract the required part of the string. }
                    FieldData6 := StriHelpGetStriHelp12(Copy(StriMessGetStriMess12(FieldText, AllCharsView-[48..57,
  65..90, 97..122]), 1, 8));
                  end;
                  CostArea := 1;
                  SetuArea9 := DosUti26GetDosUti2611(23, 17, CostArea22, SetuArea17, 8, FieldData6,
  AllCharsView-UtilityCharsView);
                  CostArea := 0;
                end;
              18:
                begin
                  if DownArea6Value <> 0 then
                  begin
                    DialogsUpdateMenu;
                  end
                  else
                  begin
                    if LastKey = 339 then                             { Check the keyboard input. }
                    begin
                      FieldValue17 := 0;
                    end
                    else
                    begin
                      ModemEdUpdateModemEd3('Note files', PbFiArea19, 'NOT', 0, FieldValue17);
                    end;
                    ColoSeleUpdateColoSele16(23, 18, CostArea22, StriMessClearStriMess(FieldText9, 8));
                  end;
                end;
              19:
                begin
                  WritArea41Ptr := nil;
                  Move(FieldValue4, WritArea41Value, 3);              { Copy the data to the destination. }
                  UpdateWritTime(34, WritArea41Value);
                  Move(WritArea41Value, FieldValue4, 3);
                  UpdateWritTime(64, FieldValue3);
                  ClearPhone;
                end;
              20:
                begin
                  ColoSeleUpdateColoSele14(36, 20, ClearStriMess(32, 9));
                  SetuArea9 := DosUti26GetDosUti2616(36, 20, CostArea22, SetuArea17, 8, 99999999, FieldValue23);
                  ColoSeleUpdateColoSele14(36, 20, WritReseGetWritRese(FieldCount));
                  if SetuArea9 <> 27 then
                  begin
                    SetuArea9 := DosUti26GetDosUti2614(64, 20, CostArea22, SetuArea17, 5, 65535, FieldValue22);
                  end;
                end;
              21:
                begin
                  SetuArea9 := DosUti26GetDosUti2616(36, 21, CostArea22, SetuArea17, 8, 99999999, FieldValue24);
                  if SetuArea9 <> 27 then
                  begin
                    SetuArea9 := DosUti26GetDosUti2616(64, 21, CostArea22, SetuArea17, 8, 99999999, FieldValue25);
                  end;
                end;
              22:
                begin
                  SetuArea9 := DosUti26GetDosUti2617(36, 22, CostArea22, SetuArea17, 8, 99999999, FieldValue26);
                  if SetuArea9 <> 27 then
                  begin
                    SetuArea9 := DosUti26GetDosUti2617(64, 22, CostArea22, SetuArea17, 8, 99999999, FieldValue27);
                  end;
                end;
            end;
            LastKey := 0;                                             { Check the keyboard input. }
          end;
        end
        else if EntrArea2 = 2 then
        begin
          for WritArea38Index := 1 to 4 do
          begin
            ModeArea26View[WritArea38] := WritArea38 + 48;
          end;
          ModeArea4 := 1;
          ModeArea40Count := 21823819;
          EntrArea8 := 17760265;
          LineTimeOpenLine(36);
          { Check the keyboard input. }
          LastKey := DosUti26ClearDosUti26(15, 4, EntrArea4Value, CostArea23, 51, 65, 1);
          if (LastKey = 331) or (LastKey = 333) or (LastKey = 9) or (LastKey = 271) then
          begin
            EntrArea2 := 1;
          end
          else if LastKey <> 27 then
          begin
            EntrUserUpdateEntrUser2(EntrArea4Value);
          end;
        end;
      until LastKey = 27;                                             { Check the keyboard input. }
    end;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
  end;
end;

{$F+}
procedure EntrUserUpdateEntrUser4(Arg: String);
var
  Num3: Word;
  Value3: Byte absolute Num3;
  Value4: Byte absolute Arg;
begin
  for Num3 := 1 to LogCArea3 do
  begin
    PWord(PbFiArea8View[Num3])^ := 0;
  end;
  if (Value4 <> 0) and (StriMessGetStriMess15(AllCharsView-[32, 44, 48..57, 59], Arg) <> 0) then
  begin
    Arg := StriHelpGetStriHelp12(Arg);
    for Num3 := 1 to LogCArea3 do
    begin
      { Locate the text in the string. }
      if Pos(Arg, StriHelpGetStriHelp12(PFields12(PbFiArea8View[Num3])^.v)) <> 0 then
      begin
        PWord(PbFiArea8View[Num3])^ := 65535;
      end;
    end;
  end
  else
  begin
    Arg := StriMessGetStriMess13(Arg, [44, 59], 32);
    Num3 := 1;
    repeat
      DownArea23Text := StriMessGetStriMess29(Arg, Value3);
      if (StriMessGetStriMess5(DownArea23Text)>0) and (LogCArea3Index>=StriMessGetStriMess5(DownArea23Text)) then
      begin
        PWord(PbFiArea8View[Word(StriMessGetStriMess5(DownArea23Text))])^ := 65535;
      end;
      Inc(Num3);
    until DownArea23 = 0;
  end;
end;

{$F+}
procedure EntrUserUpdateEntrUser15(Arg: Word);
var
  Value: Byte;
  Temp: TByteArray247;
  Value5: Byte absolute Temp;
  Temp2: Boolean absolute Value;
  Idx: Integer absolute Arg;
  {$F+}
  procedure EntrUserUpdateEntrUser14(InnerArg: Byte);
  var
    Num4: Word;
    Temp3: TStr21;
    Temp4: Shortint;
    Value6: Byte absolute Temp4;
    Idx2: Integer absolute Num4;
    Value7: Byte absolute Temp3;
    Temp5: TStr20 absolute Temp3;
    {$F+}
    procedure EntrUserUpdateEntrUser5(cA: Word; TextBuf: Word);
    var
      Temp6: Byte;
      Idx3: TByteArray1;
    begin
      if TextBuf > 0 then
      begin
        if PWord(PbFiArea8View[TextBuf])^ <> 0 then
        begin
          LogCArea2Text := Chr(ClosArea99);
        end
        else
        begin
          LogCArea2Text := ' ';
        end;
        LogCArea2Text := LogCArea2Text+StriMessGetStriMess(TextBuf, 3)+'  '+StriMessClearStriMess(PFields12(
  PbFiArea8View[TextBuf])^.v, 30)+' ';
        case EntrArea13 of
          1:
            begin
              LogCArea2Text := LogCArea2Text+StriMessClearStriMess(TermKeysGetTermKeys15(PFields13(
  PbFiArea8View[TextBuf])^.v), 25);
              if PFields14(PbFiArea8View[TextBuf])^.v <> 0 then
              begin
                Temp6 := DialogsGetDialogs20(PFields7(PbFiArea8View[TextBuf])^.v);
                with CfgArea5View4[Temp6].v do
                begin
                  LogCArea2Text := LogCArea2Text+StriMessGetStriMess(PFields9(PbFiArea8View[TextBuf])^.v, 7)+' '+
  StriMessGetStriMess2(
FieldValue28)+'-'+Chr(FieldValue29)+'-'+StriMessGetStriMess2(FieldValue30)+' ';
                end;
                if PFields3(PbFiArea8View[TextBuf])^.v <> 0 then
                begin
                  LogCArea2Text := LogCArea2Text+'E';
                end
                else
                begin
                  LogCArea2Text := LogCArea2Text+' ';
                end;
                if PFields4(PbFiArea8View[TextBuf])^.v <> 0 then
                begin
                  LogCArea2Text := LogCArea2Text+'S';
                end
                else
                begin
                  LogCArea2Text := LogCArea2Text+' ';
                end;
                if PFields5(PbFiArea8View[TextBuf])^.v <> 0 then
                begin
                  LogCArea2Text := LogCArea2Text+' ';
                end
                else
                begin
                  LogCArea2Text := LogCArea2Text+'R';
                end;
              end;
            end;
          2:
            begin
              LogCArea2Text := LogCArea2Text+PFields15(PbFiArea8View[TextBuf])^.v;
            end;
          3:
            begin
              LogCArea2Text := LogCArea2Text+PFields16(PbFiArea8View[TextBuf])^.v;
            end;
          4:
            begin
              LogCArea2Text := LogCArea2Text+StriMessClearStriMess(TermKeysGetTermKeys14(PFields17(
  PbFiArea8View[TextBuf])^.v), 28)+StriMessClearStriMess(
StriMessGetStriMess3(PFields18(PbFiArea8View[TextBuf])^.v div 60, 2)+WritArea103Text+StriMessGetStriMess3(PFields18(
PbFiArea8View[TextBuf])^.v mod 60, 2), 5)+' - '+StriMessClearStriMess(StriMessGetStriMess3(PFields19(
PbFiArea8View[TextBuf])^.v div 60, 2)+WritArea103Text+StriMessGetStriMess3(PFields19(PbFiArea8View[TextBuf])^.v mod 60,
2), 5);
            end;
          5:
            begin
              LogCArea2Text := LogCArea2Text+StriMessClearStriMess(StriMessGetStriMess22(CostArea46View[PFields20(
PbFiArea8View[TextBuf])^.v], 31), 32);
              if PFields21(PbFiArea8View[TextBuf])^.v <> 0 then
              begin
                LogCArea2Text := LogCArea2Text+Chr(ClosArea99);
              end
              else
              begin
                LogCArea2Text := LogCArea2Text+' ';
              end;
              LogCArea2Text := LogCArea2Text+'   ';
              if PFields22(PbFiArea8View[TextBuf])^.v <> 0 then
              begin
                LogCArea2Text := LogCArea2Text+Chr(ClosArea99);
              end;
            end;
          6:
            begin
              { Extract the required part of the string. }
              LogCArea2Text := LogCArea2Text+StriMessClearStriMess(TermKeysGetTermKeys15(Copy(ModeArea52View[PFields23(
PbFiArea8View[TextBuf])^.v], 1, 30)), 31)+TermKeysGetTermKeys15(Copy(ModeArea55View[PFields24(
PbFiArea8View[TextBuf])^.v], 1, 11));
            end;
          7:
            begin
              if PFields25(PbFiArea8View[TextBuf])^.v = 0 then
              begin
                LogCArea2Text := LogCArea2Text+ClearStriMess(32, 30);
              end
              else
              begin
                UpdateDosUti31(PFields25(PbFiArea8View[TextBuf])^.v, WritArea128Value);
                LogCArea2Text := LogCArea2Text+StriMessGetStriMess(LogCArea22, 2)+'-'+MonthAbbrevView[LogCArea21]+'-'+
  StriMessGetStriMess(WritArea128, 2)+
'  '+DosUti28GetDosUti285(PFields26(PbFiArea8View[TextBuf])^.v)+'  ';
                case KeysArea20 - PFields25(PbFiArea8View[TextBuf])^.v of
                  0:
                    begin
                      LogCArea2Text := LogCArea2Text+'      Today';
                    end;
                  1:
                    begin
                      LogCArea2Text := LogCArea2Text+'  Yesterday';
                    end;
                else
                  LogCArea2Text := LogCArea2Text+'       '+StriMessGetStriMess(KeysArea20 - PFields25(
  PbFiArea8View[TextBuf])^.v, 4);
                end;
              end;
              if PFields27(PbFiArea8View[TextBuf])^.v > 0 then
              begin
                LogCArea2Text := LogCArea2Text+'   '+StriMessGetStriMess(PFields27(PbFiArea8View[TextBuf])^.v, 8);
              end;
            end;
          8:
            begin
              if PFields28(PbFiArea8View[TextBuf])^.v<>0 then
              begin
                LogCArea2Text := LogCArea2Text+StriMessClearStriMess(WritReseGetWritRese(PFields28(
  PbFiArea8View[TextBuf])^.v), 9);
              end
              else
              begin
                LogCArea2Text := LogCArea2Text+'         ';
              end;
              LogCArea2Text := LogCArea2Text+'  ';
              if PFields29(PbFiArea8View[TextBuf])^.v<>0 then
              begin
                LogCArea2Text := LogCArea2Text+StriMessGetStriMess43(PFields29(PbFiArea8View[TextBuf])^.v);
              end
              else
              begin
                LogCArea2Text := LogCArea2Text+'        ';
              end;
              LogCArea2Text := LogCArea2Text+'   ';
              if PFields30(PbFiArea8View[TextBuf])^.v<>0 then
              begin
                LogCArea2Text := LogCArea2Text+StriMessGetStriMess(PFields30(PbFiArea8View[TextBuf])^.v, 8);
              end
              else
              begin
                LogCArea2Text := LogCArea2Text+'        ';
              end;
              LogCArea2Text := LogCArea2Text+'   ';
              if PFields31(PbFiArea8View[TextBuf])^.v<>0 then
              begin
                LogCArea2Text := LogCArea2Text+StriMessGetStriMess(PFields31(PbFiArea8View[TextBuf])^.v, 8);
              end
              else
              begin
                LogCArea2Text := LogCArea2Text+'        ';
              end;
            end;
          9:
            begin
              { Extract the required part of the string. }
              LogCArea2Text := LogCArea2Text+Copy(DialogsGetTerminal(ModeArea68View[PFields32(
PbFiArea8View[TextBuf])^.v].v, 0), 1, 12)+'   '+GetError(PFields7(PbFiArea8View[TextBuf])^.v);
            end;
        end;
        CostArea99 := PFields6(PbFiArea8View[TextBuf])^.v;
        if (Value <> 0) and (EntrArea16 <> 0) and (PFields25(PbFiArea8View[TextBuf])^.v + EntrArea16 < KeysArea20) and (
PFields25(PbFiArea8View[TextBuf])^.v <> 0) then
        begin
          CostArea99 := CostArea99 or 128;
        end;
        ColoSeleUpdateColoSele14(1, cA + 3, StriMessClearStriMess(LogCArea2Text, 80));
      end;
    end;

    {$F+}
    procedure EntrUserUpdateName;
    begin
      CostArea99 := InfoArea11;
      ColoSeleUpdateColoSele14(1, 1, Chr(EntrArea6)+ClearStriMess(32, 78)+Chr(EntrArea7));
      LogCArea2Text := ' '+PbFiArea2+' ';
      if WritArea91Value <> 0 then
      begin
        LogCArea2Text := LogCArea2Text+'( '+WritArea91+' ) ';
      end;
      ColoSeleUpdateColoSele14((80 - LogCArea2) shr 1, 1, LogCArea2Text);
      LogCArea2 := 0;
      ColoSeleUpdateColoSele14(1, 2, Chr(EntrArea6)+'  #  Name ');
      case EntrArea13 of
        1:
          begin
            LogCArea2Text := LogCArea2Text+'Phone Number                Baud Comm.';
          end;
        2:
          begin
            LogCArea2Text := LogCArea2Text+'Comment 1';
          end;
        3:
          begin
            LogCArea2Text := LogCArea2Text+'Comment 2';
          end;
        4:
          begin
            LogCArea2Text := LogCArea2Text+'Password                    Opening hours';
          end;
        5:
          begin
            LogCArea2Text := LogCArea2Text+'Username to use at login        Cap Note';
          end;
        6:
          begin
            LogCArea2Text := LogCArea2Text+'Prefix                         Suffix';
          end;
        7:
          begin
            LogCArea2Text := LogCArea2Text+'   Last called        Days ago   Connects';
          end;
        8:
          begin
            LogCArea2Text := LogCArea2Text+'Time used     '+StriMessClearStriMess2(WritArea112, 5)+
  '  Downloads    Uploads';
          end;
        9:
          begin
            LogCArea2Text := LogCArea2Text+'Terminal       Device';
          end;
      end;
      ColoSeleUpdateColoSele14(38, 2, StriMessClearStriMess(LogCArea2Text, 42)+Chr(EntrArea7));
      ColoSeleUpdateColoSele14(28, 2, #176#176#176#176#176#176#176#176#176' ');
      CostArea99 := InfoArea12;
      ColoSeleUpdateColoSele14(EntrArea13 + 27, 2, #29);
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser6;
    begin
      CostArea99 := InfoArea11;
      ColoSeleUpdateColoSele14(12, 2, #176#176#176#176#176#176#176#176#176#176#176#176#176#176#176' ');
      Num4 := 1;
      if LogCArea3Index > 0 then
      begin
        WritArea41 := EntrArea11Index;
        WritArea42 := LogCArea3Index;
        WritArea41 := WritArea41 * 100 div WritArea42;
        WritArea42 := WritArea41 * 15 div 100;
        Num4 := WritArea42Word;
        if Idx2 < 1 then
        begin
          Num4 := 1;
        end;
        if Idx2 > 15 then
        begin
          Num4 := 15;
        end;
      end;
      if LogCArea3 = 1 then
      begin
        Num4 := 1;
      end;
      if EntrArea11 = 1 then
      begin
        Num4 := 1;
      end;
      CostArea99 := InfoArea12;
      ColoSeleUpdateColoSele14(Num4 + 11, 2, #18);
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser7;
    begin
      ColoSeleUpdateColoSele10(1, EntrArea12 + 3, 80, EntrArea12 + 3, InfoArea13);
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser8;
    begin
      EntrUserUpdateEntrUser5(EntrArea12, EntrArea11);
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser9;
    begin
      if EntrArea12 > 1 then
      begin
        EntrUserUpdateEntrUser8;
        Dec(EntrArea12Value);
        Dec(EntrArea11);
        EntrUserUpdateEntrUser7;
      end
      else if EntrArea11Index > 1 then
      begin
        EntrUserUpdateEntrUser8;
        ColoSeleUpdateColoSele33(2, 1, 4, 80, ScreenRows - 3, 1, InfoArea12);
        Dec(EntrArea11);
        EntrUserUpdateEntrUser5(EntrArea12, EntrArea11);
        EntrUserUpdateEntrUser7;
      end;
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser10;
    begin
      if EntrArea11Index < LogCArea3Index then
      begin
        if EntrArea12 < Temp4 then
        begin
          EntrUserUpdateEntrUser8;
          Inc(EntrArea12Value);
          Inc(EntrArea11);
          EntrUserUpdateEntrUser7;
        end
        else
        begin
          EntrUserUpdateEntrUser8;
          ColoSeleUpdateColoSele33(1, 1, 4, 80, ScreenRows - 3, 1, InfoArea12);
          Inc(EntrArea11);
          EntrUserUpdateEntrUser5(EntrArea12, EntrArea11);
          EntrUserUpdateEntrUser7;
        end;
      end;
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser11;
    var
      Idx3: Integer;
      Num5: Word absolute Idx3;
    begin
      if EntrArea11Index > LogCArea3Index then
      begin
        EntrArea11 := LogCArea3;
      end;
      if EntrArea11Index < 1 then
      begin
        EntrArea11 := 1;
      end;
      if EntrArea12 > EntrArea11Index then
      begin
        EntrArea12Value := EntrArea11Value;
      end
      else if EntrArea12 > Temp4 then
      begin
        EntrArea12Value := Value6;
      end;
      if EntrArea12 < 1 then
      begin
        EntrArea12Value := 1;
      end;
      if LogCArea3 = 0 then
      begin
        ColoSeleUpdateColoSele12(1, 4, 80, Temp4 + 3, InfoArea12, 32);
      end
      else
      begin
        for Idx3 := 1 to Temp4 do
        begin
          if EntrArea11Index - EntrArea12 + Idx3 <= LogCArea3Index then
          begin
            EntrUserUpdateEntrUser5(Num5, EntrArea11Index - EntrArea12 + Idx3);
          end
          else
          begin
            ColoSeleUpdateColoSele12(1, Num5 + 3, 80, Num5 + 3, InfoArea12, 32);
          end;
        end;
      end;
      EntrUserUpdateEntrUser7;
      EntrUserUpdateEntrUser6;
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser12;
    begin
      if EntrArea11Index > 1 then
      begin
        if Temp4 < EntrArea11Index then
        begin
          Dec(EntrArea11, Temp4);
        end
        else
        begin
          EntrArea11 := 1;
        end;
        EntrArea12Value := 1;
        EntrUserUpdateEntrUser11;
      end;
    end;

    {$F+}
    procedure EntrUserUpdateEntrUser13;
    begin
      if EntrArea11Index < LogCArea3Index then
      begin
        Inc(EntrArea11, Temp4);
        if EntrArea11Index > LogCArea3Index then
        begin
          EntrArea11 := LogCArea3;
        end;
        if Temp4 < LogCArea3Index then
        begin
          EntrArea12Value := Value6;
        end
        else
        begin
          EntrArea12Value := LogCArea3Value;
        end;
        EntrUserUpdateEntrUser11;
      end;
    end;

    {$F+}
    function EntrUserGetDial(cC: Byte; TextBuf: String): Byte;
    var
      Temp7: TByteArray1;
      Value8: Byte absolute TextBuf;
    begin
      EntrUserGetDial := 0;
      KeyTAreaValue := 0;
      { Check the keyboard input. }
      LastKey := TermKeysGetTermKeys17(Value8, 'Quick dialing, enter numbers/keyword to dial', 60, AllCharsView);
      if LastKey = 27 then
      begin
        Value8 := 0;
      end;
      LastKey := 0;
      if Value8 <> 0 then
      begin
        if (EntrArea14 <> 0) and ((ScreenRows = 43) or (ScreenRows = 50)) then
        begin
          ColoSeleUpdateColoSele4;
          DialogsUpdateDialogs12;
          WritReseGetWritRese4(ConnArea14, ConnArea15);
        end;
        EntrUserUpdateEntrUser4(TextBuf);
        if cC <> 0 then
        begin
          ColoSeleUpdateColoSele28;
        end;
        ConnStarUpdateConnStar3(1);
        EntrUserGetDial := 1;
      end;
    end;

    {$F+}
    procedure WriteEntry;
    var
      Temp6: TByteArray1;
    begin
      if (LogCArea3Index > 0) and (EntrArea11Index <= LogCArea3Index) then
      begin
        ClosArea72 := 1;
        if (PFields10(PbFiArea8View[EntrArea11])^.v <> 0) or (PFields14(PbFiArea8View[EntrArea11])^.v
<> 0) then
        begin
          ClosArea72 := DialogsGetDialogs11('Delete entry ?', 0, 1);
        end;
        if ClosArea72 <> 0 then
        begin
          EntrUserUpdateEntrUser(EntrArea11);
          if EntrArea11 = SendArea then
          begin
            SendArea := 65535;
          end
          else if (SendAreaIndex > 0) and (EntrArea11Index < SendAreaIndex) then
          begin
            Dec(SendArea);
          end;
        end;
      end;
    end;

  begin
    Inc(EntrArea);
    if (SetuArea48 <> 0) and (EntrUserGetDial(0, '') <> 0) then
    begin
      Exit;
    end;
    WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
    if (EntrArea14 <> 0) and (ScreenRows = 25) then                   { Allow for the current screen height. }
    begin
      ColoSeleUpdateColoSele6;
    end;
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, InfoArea12, InfoArea12, 0, 0, 0, '');
    ColoSeleUpdateColoSele22;
    DosUArea16 := 1;
    EntrUserUpdateName;
    EntrUserUpdateEntrUser6;
    CostArea99 := InfoArea11;
    ColoSeleUpdateColoSele14(1, 3, #219+ClearStriMess(220, 78)+#219);
    ColoSeleUpdateColoSele14(1, ScreenRows - 2, #219+ClearStriMess(223, 78)+#219);
    ClosArea71 := ColoSeleGetColoSele2(1, 1) xor 8;
    LogCArea2Text := '^'+StriMessGetStriMess2(ClosArea71);
    DownArea23Text := '^'+StriMessGetStriMess2(InfoArea11);
    ColoSeleUpdateColoSele14(1, ScreenRows - 1, Chr(EntrArea6)+ClearStriMess(32, 78)+Chr(EntrArea7));
    ColoSeleUpdateColoSele17(3, ScreenRows - 1, LogCArea2Text+#24#25#27#26+DownArea23Text+'  '+LogCArea2Text+'Ins'+
  DownArea23Text+'/'+LogCArea2Text+'Del'+DownArea23Text+
'  '+LogCArea2Text+'A'+DownArea23Text+'dd  '+LogCArea2Text+'E'+DownArea23Text+'dit/View  '+LogCArea2Text+'D'+
  DownArea23Text+'ial  '+LogCArea2Text+'M'+
DownArea23Text+'anual  '+LogCArea2Text+'F'+DownArea23Text+'ind    Tagging: '+LogCArea2Text+'Space'+DownArea23Text+', '+
  LogCArea2Text+'+-*'+DownArea23Text+
' All');
    ColoSeleUpdateColoSele14(1, ScreenRows, Chr(EntrArea6)+ClearStriMess(32, 78)+Chr(EntrArea7));
    ColoSeleUpdateColoSele17(3, ScreenRows, LogCArea2Text+'S'+DownArea23Text+'ort '+LogCArea2Text+'I'+DownArea23Text+
  'mport '+LogCArea2Text+'P'+DownArea23Text+'honebook '+
LogCArea2Text+'O'+DownArea23Text+'ther'+' '+LogCArea2Text+'G'+DownArea23Text+'lobal Sa'+LogCArea2Text+'v'+DownArea23Text+
  'e Voiceca'+LogCArea2Text+'l'+
DownArea23Text+'l '+LogCArea2Text+'C'+DownArea23Text+'opy'+' Cap'+LogCArea2Text+'t'+DownArea23Text+'ure '+LogCArea2Text+
  'N'+DownArea23Text+'ote'+' '+
LogCArea2Text+'W'+DownArea23Text+'arndays');
    Value6 := ScreenRows - 6;                                         { Allow for the current screen height. }
    if EntrArea12 > Temp4 then
    begin
      EntrArea12Value := Value6;
    end;
    EntrUserUpdateEntrUser11;
    repeat
      DosUti26UpdateDosUti2611('PHONEBOO.HLP', '');
      EntrUserUpdateEntrUser6;
      MoveCursor(7, EntrArea12 + 3);
      DosUti28ReadTimeDosUti28(6);
      if ConnArea <> 0 then
      begin
        UpdateMousAsse;
      end;
      while (MousAsseGetMousAsse2 = 0) and (FileArea47 = 0) do
      begin
        if (WritArea98 > 0) and (WritArea98<DosUti28GetDosUti28(6)) then
        begin
          TermScrUpdateTermScr7(1, 1);
        end;
        if (WritArea102 > 0) and (WritArea102<DosUti28GetDosUti28(6)) then
        begin
          FileArea47 := 250;
        end;
        TimeSlicUpdateTimeSlic;
      end;
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
      end
      else if GetMousAsse <> 0 then
      begin
        LastKey := MousAsseGetMousAsse;
      end;
      if LastKey = 60928 then
      begin
        LastKey := 27;
      end;
      MousAsseUpdateMousAsse;
      case LastKey of                                                 { Check the keyboard input. }
        315:
          begin
            SetupIntlUpdateSetupIntl9;
          end;
        61184:
          begin
            if (EntrArea10 = 2) and (SetuArea16 >= CentreCol - 12) and (SetuArea16 <= CentreCol - 4) then
            begin
              EntrArea13 := SetuArea16 - (CentreCol - 13);
              EntrUserUpdateName;
              EntrUserUpdateEntrUser11;
            end
            else if (EntrArea10 = 2) and (SetuArea16 >= CentreCol - 28) and (SetuArea16 <= CentreCol - 14) then
            begin
              WritArea38 := SetuArea16 - (CentreCol - 29);
              if Longint(WritArea38)<>Idx2 then
              begin
                if Longint(WritArea38)<=Idx2 then
                begin
                  EntrUserUpdateEntrUser12;
                end
                else
                begin
                  EntrUserUpdateEntrUser13;
                end;
                EntrUserUpdateEntrUser11;
              end;
            end
            else if EntrArea10 > 3 then
            begin
              Dec(EntrArea10, 3);
              if (EntrArea10 <= LogCArea3Index) and (EntrArea10 <= Temp4) then
              begin
                if EntrArea10 < EntrArea12 then
                begin
                  Dec(EntrArea11, EntrArea12 - EntrArea10);
                  Dec(EntrArea12Value, Lo(Word(EntrArea12 - EntrArea10)));
                end
                else if EntrArea10 > EntrArea12 then
                begin
                  Inc(EntrArea11, EntrArea10 - EntrArea12);
                  Inc(EntrArea12Value, Lo(Word(EntrArea10 - EntrArea12)));
                end;
                LastKey := 13;                                        { Check the keyboard input. }
              end;
            end;
          end;
        328:
          begin
            EntrUserUpdateEntrUser9;
          end;
        336:
          begin
            EntrUserUpdateEntrUser10;
          end;
        329:
          begin
            EntrUserUpdateEntrUser12;
          end;
        337:
          begin
            EntrUserUpdateEntrUser13;
          end;
        331:
          begin
            Dec(EntrArea13);
            if EntrArea13 < 1 then
            begin
              EntrArea13 := 9;
            end;
            EntrUserUpdateName;
            EntrUserUpdateEntrUser11;
          end;
        333:
          begin
            Inc(EntrArea13);
            if EntrArea13 > 9 then
            begin
              EntrArea13 := 1;
            end;
            EntrUserUpdateName;
            EntrUserUpdateEntrUser11;
          end;
        327:
          begin
            if EntrArea11Index > 1 then
            begin
              EntrArea11 := 1;
              EntrArea12Value := 1;
              EntrUserUpdateEntrUser11;
            end
            else
            begin
              EntrArea13 := 1;
              EntrUserUpdateName;
              EntrUserUpdateEntrUser11;
            end;
          end;
        335:
          begin
            if EntrArea11Index < LogCArea3Index then
            begin
              if Temp4 < LogCArea3Index then
              begin
                EntrArea12Value := Value6;
              end
              else
              begin
                EntrArea12Value := LogCArea3Value;
              end;
              EntrArea11 := LogCArea3;
              EntrUserUpdateEntrUser11;
            end
            else
            begin
              EntrArea13 := 9;
              EntrUserUpdateName;
              EntrUserUpdateEntrUser11;
            end;
          end;
        32:
          begin
            if LogCArea3Index > 0 then
            begin
              PWord(PbFiArea8View[EntrArea11])^ := not PWord(PbFiArea8View[EntrArea11])^;
              EntrUserUpdateEntrUser5(EntrArea12, EntrArea11);
              EntrUserUpdateEntrUser7;
              if ClosArea101 <> 0 then
              begin
                EntrUserUpdateEntrUser10;
              end;
            end;
          end;
        42:
          begin
            for WritArea38 := 1 to LogCArea3 do
            begin
              if PWord(PbFiArea8View[WritArea38])^ = 0 then
              begin
                PWord(PbFiArea8View[WritArea38])^ := 65535;
              end
              else
              begin
                PWord(PbFiArea8View[WritArea38])^ := 0;
              end;
            end;
            EntrUserUpdateEntrUser11;
          end;
        43:
          begin
            for WritArea38 := 1 to LogCArea3 do
            begin
              if PWord(PbFiArea8View[WritArea38])^ = 0 then
              begin
                PWord(PbFiArea8View[WritArea38])^ := 65535;
              end;
            end;
            EntrUserUpdateEntrUser11;
          end;
        45:
          begin
            for WritArea38 := 1 to LogCArea3 do
            begin
              PWord(PbFiArea8View[WritArea38])^ := 0;
            end;
            EntrUserUpdateEntrUser11;
          end;
        48..57:
          begin
            if (LogCArea3Index > 0) and (EntrUserGetDial(1, Chr(DosUArea15)) <> 0) then
            begin
              Exit;
            end;
          end;
        65, 97:
          begin
            if (TermKeysGetTermKeys2(2) <> 0) and (LogCArea3Index < 500) then
            begin
              Inc(LogCArea3);
              GetMem(PbFiArea8View[LogCArea3], 249);                  { Allocate the work area. }
              ClearLogCfg(PFields10(PbFiArea8View[LogCArea3])^.v);
              PWord(PbFiArea8View[LogCArea3])^ := 0;
              if LogCArea3Index > 1 then
              begin
                PFields6(PbFiArea8View[LogCArea3])^.v := PFields6(PbFiArea8View[LogCArea3 -
1])^.v;
              end;
              WritArea96Word := LogCArea3;
              EntrUserUpdateEntrUser11;
            end;
          end;
        338:
          begin
            if (TermKeysGetTermKeys2(2) <> 0) and (LogCArea3Index < 500) then
            begin
              ClearLogCfg(Value5);
              UpdateEntrUser(EntrArea11, Temp);
              if EntrArea11Index > 1 then
              begin
                PFields6(PbFiArea8View[EntrArea11])^.v := PFields6(PbFiArea8View[EntrArea11 -
1])^.v;
              end;
              PWord(PbFiArea8View[EntrArea11])^ := 0;
              EntrUserUpdateEntrUser11;
            end;
          end;
        339:
          begin
            if (TermKeysGetTermKeys2(2) <> 0) and (LogCArea3Index > 0) then
            begin
              WritArea39Word := 0;
              for WritArea38 := 1 to LogCArea3 do
              begin
                if PWord(PbFiArea8View[WritArea38])^ <> 0 then
                begin
                  Inc(WritArea39Word);
                end;
              end;
              if WritArea39Word > 0 then
              begin
                WritArea38 := DialogsGetDialogs13('WARNING '+StriMessGetStriMess2(WritArea39Word)+
  ' entries has been tagged',
'Delete all tagged entries', 'Delete this entry only', 'Skip', 3, 3);
                if WritArea38 = 1 then
                begin
                  if DialogsGetDialogs11('Are you sure to delete ALL '+StriMessGetStriMess2(WritArea39Word)+' entries', 0,
  0) <> 0 then
                  begin
                    for WritArea38 := LogCArea3 downto 1 do
                    begin
                      if PWord(PbFiArea8View[WritArea38])^ <> 0 then
                      begin
                        EntrUserUpdateEntrUser(WritArea38);
                      end;
                    end;
                    SendArea := 65535;
                  end;
                end
                else if WritArea38 = 2 then
                begin
                  WriteEntry;
                end;
              end
              else
              begin
                WriteEntry;
              end;
              WritArea96Word := LogCArea3;
              WritArea95 := 1;
              EntrUserUpdateEntrUser11;
            end;
          end;
        83, 115:
          begin
            if (TermKeysGetTermKeys2(2) <> 0) and (LogCArea3Index > 0) then
            begin
              SortMenuUpdateSort;
              EntrUserUpdateEntrUser11;
            end;
          end;
        86, 118:
          begin
            if ClearSave(1) <> 0 then
            begin
              TermKeysUpdateTermKeys8('Phonebook saved', 1);
            end;
          end;
        79, 111:
          begin
            WritTimeUpdateWritTime3;
            EntrUserUpdateName;
          end;
        71, 103:
          begin
            if (TermKeysGetTermKeys2(2) <> 0) and (LogCArea3Index > 0) then
            begin
              WritTimeUpdateClear;
              EntrUserUpdateEntrUser11;
            end;
          end;
        73, 105:
          begin
            if TermKeysGetTermKeys2(2) <> 0 then
            begin
              LogCfgUpdateLogCfg;
              EntrUserUpdateEntrUser11;
              EntrUserUpdateName;
            end;
          end;
        69, 101:
          begin
            if LogCArea3Index > 0 then
            begin
              EntrUserUpdateEntrUser3(EntrArea11, 0);
              EntrUserUpdateEntrUser11;
            end;
          end;
        67, 99:
          begin
            if (TermKeysGetTermKeys2(2) <> 0) and (LogCArea3Index > 0) then
            begin
              WritTimeWriteCopy;
              EntrUserUpdateEntrUser11;
              EntrUserUpdateName;
            end;
          end;
        70, 102:
          begin
            if LogCArea3Index > 0 then
            begin
              WritArea38 := 1;
              ImpoArea := WritArea11;
              WritArea11 := 0;
              Value7 := 0;
              LastKey := 0;                                           { Check the keyboard input. }
              repeat
                WriteMemory(CentreCol - 12, 10, CentreCol + 12, 12, InfoArea7, InfoArea7, 3, 1, ScrArea30,
  ' Speed search ');
                ColoSeleUpdateColoSele16(3, 2, InfoArea7, ' Ctrl-Enter = Next ');
                ColoSeleUpdateColoSele21;
                CostArea99 := InfoArea8;
                ColoSeleUpdateColoSele13(2, 1, 32, 20);
                MoveCursor(2, 1);
                Write(Temp3);
                LastKey := GetDosUti27;
                if LastKey = 10 then                                  { Check the keyboard input. }
                begin
                  Inc(WritArea38);
                end
                else if LastKey > 255 then
                begin
                end
                else if (LastKey = 8) and (Value7 <> 0) then
                begin
                  Delete(Temp3, Value7, 1);
                  WritArea38 := 1;
                end
                else if (Value7 < 21) and (LastKey > 31) then
                begin
                  Temp5 := Temp3+Chr(DosUArea15);
                  WritArea38 := 1;
                end;
                Temp5 := StriHelpGetStriHelp12(Temp3);
                ColoSeleUpdateColoSele28;
                ColoSeleUpdateColoSele22;
                if Value7 <> 0 then
                begin
                  ClosArea72 := 0;
                  while (Longint(WritArea38)<=LogCArea3Index) and (ClosArea72 = 0) do
                  begin
                    { Locate the text in the string. }
                    if (Pos(Temp3, StriHelpGetStriHelp12(PFields12(PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(Temp3,
StriHelpGetStriHelp12(PFields13(PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(Temp3, StriHelpGetStriHelp12(PFields17(
PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(Temp3, StriHelpGetStriHelp12(PFields15(
PbFiArea8View[WritArea38])^.v)) <> 0) or (Pos(Temp3, StriHelpGetStriHelp12(PFields16(
PbFiArea8View[WritArea38])^.v)) <> 0) then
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
                    EntrArea11 := WritArea38;
                    if Temp4 >= LogCArea3Index then
                    begin
                      EntrArea12Value := EntrArea11Value;
                    end
                    else if LogCArea3Index - EntrArea11Index >= Temp4 then
                    begin
                      EntrArea12Value := 1;
                    end
                    else
                    begin
                      EntrArea12Value := Temp4 - (LogCArea3Index - EntrArea11Index);
                    end;
                    EntrUserUpdateEntrUser11;
                    EntrUserUpdateEntrUser6;
                  end;
                end;
              { Check the keyboard input. }
              until (LastKey = 13) or (LastKey = 27) or (LastKey = 328) or (LastKey = 336) or (Value7 = 0);
              if LastKey <> 13 then
              begin
                LastKey := 0;
              end;
              WritArea11 := ImpoArea;
            end;
          end;
        77, 109:
          begin
            if TermKeysGetTermKeys2(2) <> 0 then
            begin
              LastKey := 4096;                                        { Check the keyboard input. }
            end;
          end;
        80, 112:
          begin
            if TermKeysGetTermKeys2(2) <> 0 then
            begin
              ClosArea72 := 0;
              if SendArea <> 65535 then
              begin
                ClosArea72 := DialogsGetDialogs11('You are still online a system in this phonebook, assume hangup ?', 0,
  0);
                if ClosArea72 <> 0 then
                begin
                  ReportDialogsCarrier(0);
                  ClosArea72 := 1;
                end;
              end
              else
              begin
                ClosArea72 := 1;
              end;
              if ClosArea72 <> 0 then
              begin
                DosUti26UpdateDosUti2611('PHONEBOO.HLP', '^hP^n');
                SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
                LogCArea2Text := PbFiArea2;
                ModemEdUpdateModemEd9(LogCArea2);
                if LogCArea2Text<>PbFiArea2 then
                begin
                  if EntrArea15View[FileArea52]<>LogCArea2Text then
                  begin
                    ClosArea72 := 1;
                    if SetuArea45 <> 0 then
                    begin
                      ClosArea72 := DialogsGetDialogs11('Use as default book for '+ModeArea46View[FileArea52], 0, 0);
                    end;
                    if ClosArea72 <> 0 then
                    begin
                      EntrArea15View2[FileArea52].v := LogCArea2Text;
                    end;
                  end;
                  if ClosArea65 <> 0 then
                  begin
                    ClearSave(0);
                  end;
                  PbFiArea2 := LogCArea2Text;
                  SetSize;
                  if ClosArea65 <> 0 then
                  begin
                    EntrUserUpdateName;
                    EntrUserUpdateEntrUser11;
                  end
                  else
                  begin
                    LastKey := 65520;                                 { Check the keyboard input. }
                  end;
                end;
              end;
            end;
          end;
        84, 116, 294:
          begin
            if LogCArea3Index > 0 then
            begin
              if PFields21(PbFiArea8View[EntrArea11])^.v = 0 then
              begin
                TermKeysUpdateTermKeys8('No capturefile defined for this entry', 1);
              end
              else
              begin
                LogCArea2Text := SetuArea84+PFields33(PbFiArea8View[EntrArea11])^.v+'.CAP';
                if (ReportDialogsEditor(LogCArea2Text) <> 0) and (DialogsGetDialogs11('Delete '+ClosRe10GetClosRe10(
  LogCArea2Text), 0, 0) <> 0) then
                begin
                  SetClosRe10(LogCArea2Text);
                end;
              end;
            end;
          end;
        78, 110, 305:
          begin
            if DownArea6Value <> 0 then
            begin
              DialogsUpdateMenu;
            end
            else if LogCArea3Index > 0 then
            begin
              if PFields22(PbFiArea8View[EntrArea11])^.v = 0 then
              begin
                TermKeysUpdateTermKeys8('No notefile defined for this entry', 1);
              end
              else if ReportDialogsEditor(PbFiArea19+PFields34(PbFiArea8View[EntrArea11])^.v+'.NOT') <> 0 then
              begin
              end;
            end;
          end;
        292:
          begin
            TermKeysUpdateDirectory(SetuArea85, SwapMode);
          end;
        119, 87:
          begin
            Temp2 := Value = 0;
            EntrUserUpdateEntrUser11;
            if (Value <> 0) and (EntrArea16 > 0) then
            begin
              TermKeysUpdateTermKeys9('Flashing entries has not been called in '+StriMessGetStriMess2(EntrArea16)+' days',
  30, 1);
            end;
          end;
        301:
          begin
            WritReseUpdateWritRese24;
          end;
      end;
    { Check the keyboard input. }
    until ((DosUArea15 in [13, 27, 68, 76, 100, 108]) and (EntrArea5Value = 0) or (LastKey = 65520) or (LastKey = 4096))
  and (LogCArea3Index > 0)
or (LastKey = 27) and (LogCArea3 = 0) or (LastKey = 65535) or (FileArea47 <> 0);
    ColoSeleUpdateColoSele28;
    if (EntrArea14 <> 0) and ((ScreenRows = 43) or (ScreenRows = 50)) then
    begin
      ColoSeleUpdateColoSele4;
      DialogsUpdateDialogs12;
      WritReseGetWritRese4(ConnArea14, ConnArea15);
    end;
    ColoSeleUpdateColoSele28;
    if (InnerArg <> 0) or (LastKey = 4096) then                       { Check the keyboard input. }
    begin
      if (DosUArea15 in [13, 68, 100]) and (EntrArea5Value = 0) and (LogCArea3Index > 0) then
      begin
        ConnStarUpdateConnStar3(1);
      end
      else if (LastKey <> 27) and ((ConnArea18 <> 0) or (DosUti24GetDosUti249(WritArea15) <> 0)) then
      begin
        TermKeysUpdateTermKeys8('You are allready online, hangup first', 1);
      end
      else if LastKey = 4096 then
      begin
        SetDial(InnerArg);
      end
      else if (DosUArea15 in [76, 108]) and (EntrArea5Value = 0) and (LogCArea3Index > 0) then
      begin
        UpdateTime(1);
      end;
    end
    else if LastKey <> 27 then
    begin
      TermKeysUpdateTermKeys8('You cannot call from here', 1);
    end;
  end;

begin
  if ClosArea65 = 0 then
  begin
    SetSize;
  end;
  if ClosArea65 <> 0 then
  begin
    if MaxAvail<16384 then                                            { Check the largest free heap block. }
    begin
      TermKeysUpdateTermKeys8('Not enough memory', 1);
    end
    else
    begin
      if Idx < 0 then
      begin
        Value := 0;
        repeat
          EntrUserUpdateEntrUser14(Ord(Arg <> 65534));
        until LastKey <> 4095;                                        { Check the keyboard input. }
        if (EntrArea > 189) and (PhonArea2 <> 0) and (DosUti28GetDosUti28(1)>30) then
        begin
          TermKeysUpdateTermKeys14;
        end;
      end
      else if LogCArea3Index > 0 then
      begin
        if Idx <= LogCArea3Index then
        begin
          EntrArea11 := Arg;
        end;
        ConnStarUpdateConnStar3(1);
      end;
      WritArea64Value := 0;
      DosUti28ReadTimeDosUti28(6);
    end;
  end;
end;

end.
