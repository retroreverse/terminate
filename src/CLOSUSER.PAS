{ File and resource handling. }
{$G+,A-}
unit ClosUser;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPro6, DosUti24, AsynPro7, AsynPr11, StriHelp;
type
  TView = record case Byte of 0: (FieldCount: Longint) end;
  PFields = ^TView;
  TView2 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..343] of Byte; FieldCount2: Longint) end;
  PFields2 = ^TView2;
  TView3 = record case Byte of 0: (Filler2: array[1..329] of Byte; FieldWord: Word) end;
  PFields3 = ^TView3;
  TItems = array[0..32499] of Word;
  TView4 = record case Byte of 0: (Filler2: array[1..22] of Byte; FieldValue: Byte) end;
  PFields4 = ^TView4;
  TView5 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..261] of Byte; FieldWord2: Word) end;
  PFields5 = ^TView5;
  TItems2 = array[0..64994] of Byte;
  TView6 = record case Byte of 0: (Filler2: array[1..5] of Byte; FieldData: TItems2) end;
  PFields6 = ^TView6;
  TView7 = record case Byte of 0: (Filler2: array[1..323] of Byte; FieldWord3: Word) end;
  PFields7 = ^TView7;
  TItems3 = array[1..65000] of Byte;
  PFields8 = ^TItems3;
  TView8 = record case Byte of 0: (FieldWord4: Word);
    1: (Filler: array[1..2] of Byte; FieldIndex: Integer);
    2: (Filler3: array[1..4] of Byte; FieldValue2: Byte);
    3: (Filler4: array[1..5] of Byte; FieldPtr2: Pointer) end;
  TItem = record v: Byte; x: array[1..8] of Byte end;
  TItems4 = array[0..7188] of TItem;
  TItems5 = array[0..7188] of TView8;
  TView9 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..261] of Byte; FieldValue3: Byte);
    2: (Filler3: array[1..261] of Byte; FieldWord2: Word);
    3: (Filler4: array[1..262] of Byte; FieldValue4: Byte);
    4: (Filler5: array[1..296] of Byte; FieldData2: TItems4);
    5: (Filler6: array[1..296] of Byte; FieldData3: TItems5);
    6: (Filler7: array[1..298] of Byte; FieldValue5: Byte) end;
  PFields9 = ^TView9;
  TView10 = record case Byte of 0: (FieldWord4: Word);
    1: (Filler: array[1..2] of Byte; FieldWord5: Word);
    2: (Filler3: array[1..4] of Byte; FieldValue2: Byte) end;
  TItem2 = record v: TView10; x: array[1..4] of Byte end;
  TItems6 = array[0..7188] of TItem2;
  TView11 = record case Byte of 0: (Filler2: Byte) end;
  PFields10 = ^TView11;
  TView12 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..296] of Byte; FieldData2: TItems4);
    2: (Filler3: array[1..296] of Byte; FieldData4: TItems6);
    3: (Filler4: array[1..323] of Byte; FieldWord3: Word);
    4: (Filler5: array[1..327] of Byte; FieldWord6: Word);
    5: (Filler6: array[1..331] of Byte; FieldWord7: Word);
    6: (Filler7: array[1..347] of Byte; FieldCount3: Longint) end;
  PFields11 = ^TView12;
  TFields = record x: array[1..1] of Byte; v: Byte end;
  PByte = ^Byte;
  TView13 = record case Byte of 0: (Filler2: array[1..5] of Byte; FieldPtr2: Pointer) end;
  TView14 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..297] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..305] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..305] of Byte; FieldData5: TView13);
    4: (Filler5: array[1..325] of Byte; FieldCount4: Longint);
    5: (Filler6: array[1..331] of Byte; FieldWord7: Word) end;
  PFields12 = ^TView14;
  TView15 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..4] of Byte; FieldValue8: Byte);
    2: (Filler3: array[1..362] of Byte; FieldValue9: Byte) end;
  PFields13 = ^TView15;
  TView16 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler: array[1..22] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..23] of Byte; FieldWord8: Word);
    3: (Filler4: array[1..346] of Byte; FieldWord9: Word);
    4: (Filler5: array[1..348] of Byte; FieldWord10: Word);
    5: (Filler6: array[1..350] of Byte; FieldValue10: Byte);
    6: (Filler7: array[1..378] of Byte; FieldValue11: Byte) end;
  PFields14 = ^TView16;
  TView17 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..4] of Byte; FieldValue8: Byte);
    2: (Filler3: array[1..261] of Byte; FieldWord2: Word);
    3: (Filler4: array[1..296] of Byte; FieldValue12: Byte);
    4: (Filler5: array[1..297] of Byte; FieldValue6: Byte);
    5: (Filler6: array[1..298] of Byte; FieldValue5: Byte);
    6: (Filler7: array[1..299] of Byte; FieldWord11: Word);
    7: (Filler8: array[1..301] of Byte; FieldPtr3: Pointer);
    8: (Filler9: array[1..323] of Byte; FieldWord3: Word);
    9: (Filler10: array[1..335] of Byte; FieldCount5: Longint);
    10: (Filler11: array[1..339] of Byte; FieldCount6: Longint);
    11: (Filler12: array[1..352] of Byte; FieldValue13: Byte);
    12: (Filler13: array[1..354] of Byte; FieldValue14: Byte);
    13: (Filler14: array[1..354] of Byte; FieldData6: TByteArray8);
    14: (Filler15: array[1..362] of Byte; FieldValue9: Byte);
    15: (Filler16: array[1..364] of Byte; FieldValue15: Byte);
    16: (Filler17: array[1..365] of Byte; FieldWord12: Word);
    17: (Filler18: array[1..367] of Byte; FieldValue16: Byte);
    18: (Filler19: array[1..371] of Byte; FieldWord13: Word);
    19: (Filler20: array[1..373] of Byte; FieldWord14: Word);
    20: (Filler21: array[1..383] of Byte; FieldWord15: Word) end;
  PFields15 = ^TView17;
  TItem3 = record v: Word; x: array[1..7] of Byte end;
  TItems7 = array[0..7188] of TItem3;
  TView18 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler: array[1..22] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..23] of Byte; FieldWord8: Word);
    3: (Filler4: array[1..346] of Byte; FieldWord9: Word);
    4: (Filler5: array[1..348] of Byte; FieldWord10: Word);
    5: (Filler6: array[1..378] of Byte; FieldValue11: Byte) end;
  PFields16 = ^TView18;
  TView19 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..296] of Byte; FieldData7: TItems7);
    2: (Filler3: array[1..297] of Byte; FieldValue6: Byte);
    3: (Filler4: array[1..325] of Byte; FieldWord16: Word);
    4: (Filler5: array[1..329] of Byte; FieldWord: Word);
    5: (Filler6: array[1..331] of Byte; FieldWord7: Word);
    6: (Filler7: array[1..333] of Byte; FieldIndex2: Integer);
    7: (Filler8: array[1..333] of Byte; FieldWord17: Word);
    8: (Filler9: array[1..351] of Byte; FieldValue17: Byte);
    9: (Filler10: array[1..352] of Byte; FieldValue13: Byte);
    10: (Filler11: array[1..353] of Byte; FieldValue18: Byte);
    11: (Filler12: array[1..354] of Byte; FieldValue14: Byte);
    12: (Filler13: array[1..354] of Byte; FieldData6: TByteArray8);
    13: (Filler14: array[1..362] of Byte; FieldValue9: Byte);
    14: (Filler15: array[1..363] of Byte; FieldValue19: Byte);
    15: (Filler16: array[1..371] of Byte; FieldIndex3: Integer);
    16: (Filler17: array[1..371] of Byte; FieldWord13: Word);
    17: (Filler18: array[1..382] of Byte; FieldValue20: Byte) end;
  PFields17 = ^TView19;
  TView20 = record case Byte of 0: (Filler2: array[1..352] of Byte; FieldValue13: Byte) end;
  PFields18 = ^TView20;
  TFields2 = record x: array[1..353] of Byte; v: Byte end;
  PFields19 = ^TFields2;
  PFields20 = ^TFields;
  TItems8 = array[0..7188] of TView13;
  TView21 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler: array[1..38] of Byte; FieldCount7: Longint);
    2: (Filler3: array[1..42] of Byte; FieldText: String);
    3: (Filler4: array[1..42] of Byte; FieldData8: TStr79);
    4: (Filler5: array[1..338] of Byte; FieldPtr4: Pointer);
    5: (Filler6: array[1..342] of Byte; FieldCount8: Longint);
    6: (Filler7: array[1..342] of Byte; FieldPtr5: Pointer);
    7: (Filler8: array[1..405] of Byte; FieldData9: TFile);
    8: (Filler9: array[1..537] of Byte; FieldCount9: Longint);
    9: (Filler10: array[1..537] of Byte; FieldPtr6: Pointer);
    10: (Filler11: array[1..541] of Byte; FieldCount10: Longint);
    11: (Filler12: array[1..545] of Byte; FieldCount11: Longint);
    12: (Filler13: array[1..545] of Byte; FieldPtr7: Pointer);
    13: (Filler14: array[1..549] of Byte; FieldCount12: Longint);
    14: (Filler15: array[1..549] of Byte; FieldPtr8: Pointer);
    15: (Filler16: array[1..558] of Byte; FieldValue21: Byte);
    16: (Filler17: array[1..559] of Byte; FieldValue22: Byte);
    17: (Filler18: array[1..560] of Byte; FieldValue23: Byte) end;
  PFields21 = ^TView21;
  TView22 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..261] of Byte; FieldWord2: Word);
    2: (Filler3: array[1..296] of Byte; FieldValue12: Byte);
    3: (Filler4: array[1..296] of Byte; FieldData2: TItems4);
    4: (Filler5: array[1..296] of Byte; FieldData10: TItems8);
    5: (Filler6: array[1..327] of Byte; FieldWord6: Word);
    6: (Filler7: array[1..385] of Byte; FieldData11: TCallBack51) end;
  PFields22 = ^TView22;
  PLongint = ^Longint;
  TView23 = record case Byte of 0: (Filler2: array[1..4] of Byte; FieldValue24: Byte);
    1: (Filler: array[1..22] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..23] of Byte; FieldWord8: Word);
    3: (Filler4: array[1..364] of Byte; FieldWord18: Word);
    4: (Filler5: array[1..366] of Byte; FieldWord19: Word);
    5: (Filler6: array[1..368] of Byte; FieldWord20: Word);
    6: (Filler7: array[1..393] of Byte; FieldPtr9: Pointer) end;
  PFields23 = ^TView23;
  TItems9 = array[0..7187] of TItem;
  TView24 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..301] of Byte; FieldValue25: Byte);
    2: (Filler3: array[1..301] of Byte; FieldData12: TItems9);
    3: (Filler4: array[1..335] of Byte; FieldPtr10: Pointer);
    4: (Filler5: array[1..339] of Byte; FieldPtr11: Pointer);
    5: (Filler6: array[1..343] of Byte; FieldPtr12: Pointer);
    6: (Filler7: array[1..347] of Byte; FieldPtr13: Pointer);
    7: (Filler8: array[1..362] of Byte; FieldValue9: Byte);
    8: (Filler9: array[1..370] of Byte; FieldFlag: Boolean);
    9: (Filler10: array[1..370] of Byte; FieldValue26: Byte);
    10: (Filler11: array[1..377] of Byte; FieldWord21: Word);
    11: (Filler12: array[1..382] of Byte; FieldValue20: Byte);
    12: (Filler13: array[1..385] of Byte; FieldPtr14: Pointer) end;
  PFields24 = ^TView24;
  TView25 = record case Byte of 0: (Filler2: array[1..301] of Byte; FieldValue25: Byte);
    1: (Filler: array[1..301] of Byte; FieldData12: TItems9) end;
  PFields25 = ^TView25;
  TItems10 = array[0..64999] of Byte;
  TView26 = record case Byte of 0: (Filler2: array[1..348] of Byte; FieldWord10: Word) end;
  PFields26 = ^TView26;
  TView27 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..294] of Byte; FieldWord22: Word);
    2: (Filler3: array[1..296] of Byte; FieldValue12: Byte);
    3: (Filler4: array[1..325] of Byte; FieldCount4: Longint);
    4: (Filler5: array[1..329] of Byte; FieldWord: Word);
    5: (Filler6: array[1..331] of Byte; FieldWord7: Word);
    6: (Filler7: array[1..335] of Byte; FieldPtr10: Pointer);
    7: (Filler8: array[1..339] of Byte; FieldPtr11: Pointer);
    8: (Filler9: array[1..343] of Byte; FieldPtr12: Pointer);
    9: (Filler10: array[1..347] of Byte; FieldPtr13: Pointer) end;
  PFields27 = ^TView27;
  TView28 = record case Byte of 0: (Filler2: array[1..22] of Byte; FieldValue: Byte);
    1: (Filler: array[1..29] of Byte; FieldWord23: Word) end;
  PFields28 = ^TView28;
  TView29 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..5] of Byte; FieldValue27: Byte);
    2: (Filler3: array[1..279] of Byte; FieldValue28: Byte);
    3: (Filler4: array[1..281] of Byte; FieldValue29: Byte);
    4: (Filler5: array[1..283] of Byte; FieldData13: TByteArray8);
    5: (Filler6: array[1..294] of Byte; FieldWord22: Word);
    6: (Filler7: array[1..298] of Byte; FieldValue5: Byte);
    7: (Filler8: array[1..323] of Byte; FieldWord3: Word);
    8: (Filler9: array[1..329] of Byte; FieldWord: Word);
    9: (Filler10: array[1..333] of Byte; FieldWord17: Word) end;
  PFields29 = ^TView29;
  TFields3 = record x: array[1..2] of Byte; v: Byte end;
  PFields30 = ^TFields3;
  TFields4 = record x: array[1..3] of Byte; v: Byte end;
  PFields31 = ^TFields4;
  TFields5 = record x: array[1..4] of Byte; v: Byte end;
  PFields32 = ^TFields5;
  TFields6 = record x: array[1..5] of Byte; v: Byte end;
  PFields33 = ^TFields6;
  TFields7 = record x: array[1..6] of Byte; v: Byte end;
  PFields34 = ^TFields7;
  TFields8 = record x: array[1..14] of Byte; v: Byte end;
  PFields35 = ^TFields8;
  TFields9 = record x: array[1..15] of Byte; v: Byte end;
  PFields36 = ^TFields9;
  TFields10 = record x: array[1..16] of Byte; v: Byte end;
  PFields37 = ^TFields10;
  TView30 = record case Byte of 0: (Filler2: array[1..5] of Byte; FieldPtr15: Pointer) end;
  TItems11 = array[0..7188] of TView30;
  TView31 = record case Byte of 0: (Filler2: array[1..283] of Byte; FieldValue30: Byte);
    1: (Filler: array[1..296] of Byte; FieldData2: TItems4);
    2: (Filler3: array[1..296] of Byte; FieldData14: TItems11);
    3: (Filler4: array[1..327] of Byte; FieldWord6: Word) end;
  PFields38 = ^TView31;
  TItems12 = array[0..5908] of TStr10;
  TView32 = record case Byte of 0: (Filler2: array[1..4] of Byte; FieldValue24: Byte);
    1: (Filler: array[1..22] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..29] of Byte; FieldWord23: Word) end;
  PFields39 = ^TView32;
  TView33 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..5] of Byte; FieldValue27: Byte);
    2: (Filler3: array[1..264] of Byte; FieldValue31: Byte);
    3: (Filler4: array[1..265] of Byte; FieldValue32: Byte);
    4: (Filler5: array[1..266] of Byte; FieldValue33: Byte);
    5: (Filler6: array[1..267] of Byte; FieldValue34: Byte);
    6: (Filler7: array[1..268] of Byte; FieldValue35: Byte);
    7: (Filler8: array[1..268] of Byte; FieldData15: TByteArray8);
    8: (Filler9: array[1..276] of Byte; FieldValue36: Byte);
    9: (Filler10: array[1..277] of Byte; FieldValue37: Byte);
    10: (Filler11: array[1..278] of Byte; FieldValue38: Byte);
    11: (Filler12: array[1..279] of Byte; FieldValue28: Byte);
    12: (Filler13: array[1..280] of Byte; FieldValue39: Byte);
    13: (Filler14: array[1..281] of Byte; FieldValue29: Byte);
    14: (Filler15: array[1..282] of Byte; FieldValue40: Byte);
    15: (Filler16: array[1..283] of Byte; FieldData13: TByteArray8);
    16: (Filler17: array[1..291] of Byte; FieldValue41: Byte);
    17: (Filler18: array[1..292] of Byte; FieldValue42: Byte);
    18: (Filler19: array[1..293] of Byte; FieldValue43: Byte);
    19: (Filler20: array[1..298] of Byte; FieldValue5: Byte);
    20: (Filler21: array[1..299] of Byte; FieldIndex4: Integer);
    21: (Filler22: array[1..299] of Byte; FieldWord11: Word);
    22: (Filler23: array[1..301] of Byte; FieldPtr3: Pointer);
    23: (Filler24: array[1..329] of Byte; FieldWord: Word) end;
  PFields40 = ^TView33;
  TView34 = record case Byte of 0: (Filler2: array[1..323] of Byte; FieldWord3: Word);
    1: (Filler: array[1..365] of Byte; FieldWord12: Word);
    2: (Filler3: array[1..373] of Byte; FieldWord14: Word) end;
  PFields41 = ^TView34;
  TView35 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler: array[1..42] of Byte; FieldValue44: Byte);
    2: (Filler3: array[1..42] of Byte; FieldText: String);
    3: (Filler4: array[1..42] of Byte; FieldData8: TStr79);
    4: (Filler5: array[1..326] of Byte; FieldData16: TCallBack52);
    5: (Filler6: array[1..330] of Byte; FieldData17: TCallBack54);
    6: (Filler7: array[1..350] of Byte; FieldValue10: Byte);
    7: (Filler8: array[1..378] of Byte; FieldValue11: Byte);
    8: (Filler9: array[1..381] of Byte; FieldData18: TCallBack53);
    9: (Filler10: array[1..393] of Byte; FieldData19: TCallBack55);
    10: (Filler11: array[1..549] of Byte; FieldPtr8: Pointer) end;
  PFields42 = ^TView35;
  TView36 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..263] of Byte; FieldValue45: Byte);
    2: (Filler3: array[1..299] of Byte; FieldIndex4: Integer);
    3: (Filler4: array[1..301] of Byte; FieldPtr3: Pointer) end;
  PFields43 = ^TView36;
  TView37 = record case Byte of 0: (FieldPtr16: Pointer) end;
  PFields44 = ^TView37;
  TView38 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..297] of Byte; FieldValue6: Byte) end;
  PFields45 = ^TView38;
  TFields11 = record x: array[1..107] of Byte; v: Byte end;
  PFields46 = ^TFields11;
  TView39 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr16: Pointer);
    2: (Filler3: array[1..22] of Byte; FieldValue: Byte);
    3: (Filler4: array[1..23] of Byte; FieldWord8: Word) end;
  PFields47 = ^TView39;
  TView40 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..261] of Byte; FieldWord2: Word);
    2: (Filler3: array[1..263] of Byte; FieldValue45: Byte);
    3: (Filler4: array[1..354] of Byte; FieldValue14: Byte);
    4: (Filler5: array[1..354] of Byte; FieldData6: TByteArray8);
    5: (Filler6: array[1..371] of Byte; FieldWord13: Word) end;
  PFields48 = ^TView40;
  TView41 = record case Byte of 0: (FieldPtr: Pointer) end;
  PFields49 = ^TView41;
  TFields12 = record x: array[1..121] of Byte; v: TCallBack34 end;
  PPointer = ^Pointer;
  PFields50 = ^TFields12;
  TView42 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler: array[1..38] of Byte; FieldPtr17: Pointer);
    2: (Filler3: array[1..42] of Byte; FieldText: String);
    3: (Filler4: array[1..42] of Byte; FieldData8: TStr79);
    4: (Filler5: array[1..342] of Byte; FieldPtr5: Pointer);
    5: (Filler6: array[1..350] of Byte; FieldValue10: Byte);
    6: (Filler7: array[1..405] of Byte; FieldData9: TFile);
    7: (Filler8: array[1..549] of Byte; FieldPtr8: Pointer);
    8: (Filler9: array[1..558] of Byte; FieldValue21: Byte);
    9: (Filler10: array[1..559] of Byte; FieldValue22: Byte) end;
  PFields51 = ^TView42;
  TView43 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..296] of Byte; FieldValue12: Byte);
    2: (Filler3: array[1..339] of Byte; FieldPtr11: Pointer);
    3: (Filler4: array[1..347] of Byte; FieldPtr13: Pointer) end;
  PFields52 = ^TView43;
  TView44 = record case Byte of 0: (FieldPtr16: Pointer);
    1: (Filler: array[1..249] of Byte; FieldValue46: Byte);
    2: (Filler3: array[1..254] of Byte; FieldWord24: Word) end;
  PFields53 = ^TView44;
  TView45 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..351] of Byte; FieldValue17: Byte);
    2: (Filler3: array[1..368] of Byte; FieldWord25: Word);
    3: (Filler4: array[1..375] of Byte; FieldWord26: Word) end;
  PFields54 = ^TView45;
  TFields13 = record x: array[1..93] of Byte; v: Byte end;
  PFields55 = ^TFields13;
  TFields14 = record x: array[1..8] of Byte; v: Word end;
  PFields56 = ^TFields14;
  TView46 = record case Byte of 0: (Filler2: array[1..2] of Byte; FieldValue47: Byte);
    1: (Filler: array[1..2] of Byte; FieldWord5: Word);
    2: (Filler3: array[1..5] of Byte; FieldPtr2: Pointer) end;
  TItems13 = array[0..7188] of TView46;
  TView47 = record case Byte of 0: (Filler2: array[1..2] of Byte; FieldWord5: Word) end;
  TItem4 = record v: TView47; x: array[1..5] of Byte end;
  TItems14 = array[0..7188] of TItem4;
  TView48 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr16: Pointer);
    2: (Filler3: array[1..23] of Byte; FieldWord8: Word);
    3: (Filler4: array[1..29] of Byte; FieldWord23: Word);
    4: (Filler5: array[1..33] of Byte; FieldWord27: Word);
    5: (Filler6: array[1..35] of Byte; FieldWord28: Word);
    6: (Filler7: array[1..326] of Byte; FieldData16: TCallBack52);
    7: (Filler8: array[1..338] of Byte; FieldCount13: Longint);
    8: (Filler9: array[1..342] of Byte; FieldCount8: Longint);
    9: (Filler10: array[1..350] of Byte; FieldData20: TByteArray8);
    10: (Filler11: array[1..358] of Byte; FieldCount14: Longint);
    11: (Filler12: array[1..370] of Byte; FieldValue48: Byte);
    12: (Filler13: array[1..370] of Byte; FieldData21: TByteArray8);
    13: (Filler14: array[1..378] of Byte; FieldValue11: Byte);
    14: (Filler15: array[1..379] of Byte; FieldWord29: Word);
    15: (Filler16: array[1..385] of Byte; FieldData22: TCallBack56);
    16: (Filler17: array[1..389] of Byte; FieldData23: TCallBack57);
    17: (Filler18: array[1..549] of Byte; FieldCount12: Longint) end;
  PFields57 = ^TView48;
  TView49 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..296] of Byte; FieldData2: TItems4);
    2: (Filler3: array[1..296] of Byte; FieldData24: TItems14);
    3: (Filler4: array[1..296] of Byte; FieldData10: TItems8);
    4: (Filler5: array[1..296] of Byte; FieldData25: TItems13);
    5: (Filler6: array[1..327] of Byte; FieldWord6: Word);
    6: (Filler7: array[1..329] of Byte; FieldIndex5: Integer);
    7: (Filler8: array[1..331] of Byte; FieldIndex6: Integer);
    8: (Filler9: array[1..331] of Byte; FieldWord7: Word);
    9: (Filler10: array[1..351] of Byte; FieldValue17: Byte);
    10: (Filler11: array[1..353] of Byte; FieldValue18: Byte);
    11: (Filler12: array[1..354] of Byte; FieldValue14: Byte);
    12: (Filler13: array[1..354] of Byte; FieldData6: TByteArray8);
    13: (Filler14: array[1..368] of Byte; FieldWord25: Word);
    14: (Filler15: array[1..375] of Byte; FieldWord26: Word);
    15: (Filler16: array[1..377] of Byte; FieldWord21: Word);
    16: (Filler17: array[1..379] of Byte; FieldValue49: Byte);
    17: (Filler18: array[1..380] of Byte; FieldWord30: Word) end;
  PFields58 = ^TView49;
  TView50 = record case Byte of 0: (FieldPtr16: Pointer);
    1: (Filler: array[1..334] of Byte; FieldData26: TCallBack58) end;
  PFields59 = ^TView50;
  TView51 = record case Byte of 0: (FieldPtr16: Pointer);
    1: (Filler: array[1..37] of Byte; FieldValue50: Byte) end;
  PFields60 = ^TView51;
  TView52 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr16: Pointer);
    2: (Filler3: array[1..5] of Byte; FieldCount15: Longint);
    3: (Filler4: array[1..23] of Byte; FieldWord8: Word);
    4: (Filler5: array[1..326] of Byte; FieldData16: TCallBack52);
    5: (Filler6: array[1..338] of Byte; FieldCount13: Longint);
    6: (Filler7: array[1..338] of Byte; FieldPtr4: Pointer);
    7: (Filler8: array[1..342] of Byte; FieldCount8: Longint);
    8: (Filler9: array[1..346] of Byte; FieldWord9: Word);
    9: (Filler10: array[1..348] of Byte; FieldWord10: Word);
    10: (Filler11: array[1..350] of Byte; FieldData20: TByteArray8);
    11: (Filler12: array[1..358] of Byte; FieldCount14: Longint);
    12: (Filler13: array[1..370] of Byte; FieldValue48: Byte);
    13: (Filler14: array[1..370] of Byte; FieldData21: TByteArray8);
    14: (Filler15: array[1..378] of Byte; FieldValue11: Byte);
    15: (Filler16: array[1..379] of Byte; FieldWord29: Word);
    16: (Filler17: array[1..397] of Byte; FieldData27: TCallBack59);
    17: (Filler18: array[1..401] of Byte; FieldData28: TCallBack60);
    18: (Filler19: array[1..549] of Byte; FieldCount12: Longint) end;
  PFields61 = ^TView52;
  TView53 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler: array[1..299] of Byte; FieldIndex4: Integer);
    2: (Filler3: array[1..299] of Byte; FieldWord11: Word);
    3: (Filler4: array[1..301] of Byte; FieldPtr3: Pointer);
    4: (Filler5: array[1..323] of Byte; FieldWord3: Word);
    5: (Filler6: array[1..339] of Byte; FieldPtr11: Pointer);
    6: (Filler7: array[1..347] of Byte; FieldPtr13: Pointer);
    7: (Filler8: array[1..351] of Byte; FieldValue17: Byte);
    8: (Filler9: array[1..352] of Byte; FieldValue13: Byte);
    9: (Filler10: array[1..353] of Byte; FieldValue18: Byte);
    10: (Filler11: array[1..354] of Byte; FieldValue14: Byte);
    11: (Filler12: array[1..354] of Byte; FieldData6: TByteArray8);
    12: (Filler13: array[1..364] of Byte; FieldValue15: Byte);
    13: (Filler14: array[1..365] of Byte; FieldWord12: Word);
    14: (Filler15: array[1..367] of Byte; FieldValue16: Byte);
    15: (Filler16: array[1..368] of Byte; FieldWord25: Word);
    16: (Filler17: array[1..370] of Byte; FieldValue26: Byte);
    17: (Filler18: array[1..375] of Byte; FieldWord26: Word);
    18: (Filler19: array[1..377] of Byte; FieldWord21: Word) end;
  PFields62 = ^TView53;
  TView54 = record case Byte of 0: (Filler2: array[1..334] of Byte; FieldData26: TCallBack58) end;
  PFields63 = ^TView54;
var
  ClosArea60Word: Word absolute ClosArea60;
  BPlusOptionsWord: Word absolute BPlusOptions;
  BPlusRetriesWord: Word absolute BPlusRetries;
  Crc16TableView: TItems absolute Crc16Table;
  BlockProtocolsView: TItems12 absolute BlockProtocols;
function GetClosUser(Arg: Longint): String;
function ClosUserGetClosUser(Arg: Word): Word;
procedure UpdateClosUser(Arg2: Pointer; Arg: Byte);
function ClosUserGetClosUser2(Arg2: Pointer; Arg: Word): Word;
procedure ClosUserUpdateClosUser(Arg2: Pointer; Arg: Byte);
procedure ClosUserUpdateClosUser2(Arg2: Pointer; Arg: Byte);
procedure ClosUserUpdateClosUser3(Arg: Pointer);
procedure ClosUserUpdateClosUser4(Arg: Longint);
procedure ClosUserUpdateClosUser5(Arg2: Pointer; Arg: Word);
procedure ClosUserUpdateClosUser6(Arg3: Pointer; Arg2: Byte; Arg: Word);
procedure ClosUserUpdateClosUser7(Arg3: Pointer; Arg: String);
procedure ClosUserUpdateClosUser8(Arg3: Pointer; var Arg);
function ClosUserGetClosUser4(Arg: Pointer): Byte;
function ClosUserGetClosUser5(Arg: Pointer): Byte;
function ClosUserGetClosUser6(Arg2: Pointer; Arg: Byte): Byte;
function ClosUserGetClosUser7(Arg: Pointer): Byte;
procedure ClosUserSetClose(Arg: Pointer);
procedure ClosUserUpdateClosUser9(var Arg3; Arg: Longint);
procedure ClosUserUpdateClosUser10(var Arg4; Arg2: Longint; Arg: Word);
procedure ClosUserUpdateClosUser11(var Arg);
procedure ClosUserUpdateClosUser12(Arg3: Pointer; Arg: TByteArray8);
procedure ClosUserUpdateClosUser13(Arg: Pointer);
procedure ClearClosUser(Arg: Pointer);
procedure ClosUserUpdateClosUser14(Arg: Pointer);
procedure ClosUserClearClosUser(Arg: Pointer);
procedure ClosUserUpdateClosUser15(Arg: Pointer);
procedure UpdateUser(Arg: Pointer);
procedure ClosUserUpdateClosUser16(Arg: Pointer);
procedure ClosUserUpdateClosUser17(Arg: Pointer);
procedure ClosUserUpdateClosUser18(Arg5: Pointer; var Arg3; var Arg);
procedure ClosUserUpdateClosUser19(Arg: Pointer);
function ClosUserGetClosUser8(Arg: Pointer): Byte;
procedure CloseFile(Arg: Pointer);
procedure ClosUserUpdateClosUser20(Arg: Pointer);
function ReadUser(Arg: Pointer): Byte;
procedure ClosUserUpdateClosUser21(Arg: Pointer);
procedure ClosUserUpdateClosUser22(Arg: Pointer);
function GetPacket(Arg: Pointer): Byte;
procedure ClosUserUpdateClosUser23(Arg: Pointer);
procedure ClosUserUpdateClosUser24(Arg2: Word; Arg: Word);
implementation
var
  BPlusMaskView: TByteArray8 absolute BPlusMask;
  BPlusDefaultsView: TByteArray8 absolute BPlusDefaults;

{$F+}
function GetClosUser(Arg: Longint): String;
var
  TextBuf: String;
begin
  Str(Arg, TextBuf);                                                  { Convert the number to text. }
  GetClosUser := TextBuf;
end;

{$F+}
function ClosUserGetClosUser(Arg: Word): Word;
var
  Idx: Integer absolute Arg;
begin
  ClosUserGetClosUser := (Idx + 1) mod 10;
end;

{$F+}
procedure UpdateClosUser(Arg2: Pointer; Arg: Byte);
begin
  with PFields2(Arg2)^ do
  begin
    with PFields(FieldPtr)^ do
    begin
      FaxCArea26(FieldCount, Arg);
    end;
    Inc(FieldCount2);
  end;
end;

{$F+}
function ClosUserGetClosUser2(Arg2: Pointer; Arg: Word): Word;
begin
  with PFields3(Arg2)^ do
  begin
    if Arg = FieldWord then
    begin
      ClosUserGetClosUser2 := 1;
    end
    else
    begin
      ClosUserGetClosUser2 := Arg + 1;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser(Arg2: Pointer; Arg: Byte);
  {$F+}
  function ClosUserGetClosUser3(InnerArg: Byte; InnerArg2: Word): Word;
  begin
    ClosUserGetClosUser3 := Crc16TableView[(InnerArg2 shr 8 xor InnerArg) and 255] xor InnerArg2 shl 8;
  end;

begin
  with PFields5(Arg2)^ do
  begin
    with PFields4(FieldPtr)^ do
    begin
      if FieldValue = 3 then
      begin
        FieldWord2 := ClosUserGetClosUser3(Arg, FieldWord2);
      end
      else
      begin
        FieldWord2 := FieldWord2 shl 1;
        if FieldWord2 > 255 then
        begin
          FieldWord2 := FieldWord2 and 255 + 1;
        end;
        FieldWord2 := Arg + FieldWord2;
        if FieldWord2 > 255 then
        begin
          FieldWord2 := FieldWord2 and 255 + 1;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser2(Arg2: Pointer; Arg: Byte);
begin
  with PFields6(Arg2)^ do
  begin
    if FieldData[Arg] <> 0 then
    begin
      UpdateClosUser(Arg2, 16);
      UpdateClosUser(Arg2, FieldData[Arg]);
    end
    else
    begin
      UpdateClosUser(Arg2, Arg);
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser3(Arg: Pointer);
begin
  with PFields7(Arg)^ do
  begin
    UpdateClosUser(Arg, 16);
    UpdateClosUser(Arg, FieldWord3 + 48);
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser4(Arg: Longint);
begin
  UpdateClosUser(Pointer(Arg), 21);
end;

{$F+}
procedure ClosUserUpdateClosUser5(Arg2: Pointer; Arg: Word);
var
  Num: Integer;
  Num2: Word absolute Num;
begin
  with PFields9(Arg2)^ do
  begin
    with PFields4(FieldPtr)^ do
    begin
      with FieldData3[Arg] do
      begin
        if (FieldValue5 <> 0) and (FieldValue = 3) then
        begin
          FieldWord2 := 65535;
        end
        else
        begin
          FieldWord2 := 0;
        end;
        UpdateClosUser(Arg2, 16);
        UpdateClosUser(Arg2, 66);
        UpdateClosUser(Arg2, FieldWord4 + 48);
        ClosUserUpdateClosUser(Arg2, FieldWord4 + 48);
        UpdateClosUser(Arg2, FieldValue2);
        ClosUserUpdateClosUser(Arg2, FieldValue2);
        for Num := 1 to FieldIndex do
        begin
          ClosUserUpdateClosUser2(Arg2, PFields8(FieldPtr2)^[Num2]);
          ClosUserUpdateClosUser(Arg2, PFields8(FieldPtr2)^[Num2]);
        end;
      end;
      UpdateClosUser(Arg2, 3);
      ClosUserUpdateClosUser(Arg2, 3);
      if (FieldValue5 <> 0) and (FieldValue = 3) then
      begin
        ClosUserUpdateClosUser2(Arg2, FieldValue4);
      end;
    end;
    ClosUserUpdateClosUser2(Arg2, FieldValue3);
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser6(Arg3: Pointer; Arg2: Byte; Arg: Word);
begin
  with PFields11(Arg3)^ do
  begin
    with PFields10(FieldPtr)^ do
    begin
      FieldWord3 := ClosUserGetClosUser(FieldWord3);
      with FieldData4[FieldWord6].v do
      begin
        FieldWord4 := FieldWord3;
        FieldWord5 := Arg;
        FieldValue2 := Arg2;
      end;
      ClosUserUpdateClosUser5(Arg3, FieldWord6);
      FieldWord6 := ClosUserGetClosUser2(Arg3, FieldWord6);
      Inc(FieldWord7);
      Inc(FieldCount3);
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser7(Arg3: Pointer; Arg: String);
var
  Temp: TFields absolute Arg;
  Value: Byte absolute Arg;
begin
  with PFields12(Arg3)^ do
  begin
    with PFields10(FieldPtr)^ do
    begin
      FieldCount4 := 65537;
      FieldWord7 := 0;
      FieldValue6 := 1;
      with FieldData5 do
      begin
        Move(Temp.v, PByte(FieldPtr2)^, Value);                       { Copy the data to the destination. }
      end;
    end;
  end;
  ClosUserUpdateClosUser6(Arg3, 70, Value);
end;

{$F+}
procedure ClosUserUpdateClosUser8(Arg3: Pointer; var Arg);
begin
  with PFields13(Arg3)^ do
  begin
    with PFields(FieldPtr)^ do
    begin
      FieldValue8 := 0;
      if FieldValue9 <> 0 then
      begin
      end
      else
      begin
        ClosArea156(FieldCount, Byte(Arg));
        if Byte(Arg) <> 16 then
        begin
          Exit;
        end;
      end;
      FieldValue8 := 1;
      if ClosArea157(FieldCount) <> 0 then
      begin
        FieldValue9 := 0;
        ClosArea156(FieldCount, Byte(Arg));
        if Byte(Arg) < 96 then
        begin
          Byte(Arg) := Byte(Arg) and 31;
        end
        else
        begin
          Byte(Arg) := Byte(Arg) and 31 or 128;
        end;
      end
      else
      begin
        FieldValue9 := 1;
      end;
    end;
  end;
end;

{$F+}
function ClosUserGetClosUser4(Arg: Pointer): Byte;
var
  Num: Byte;
begin
  ClosUserGetClosUser4 := 0;
  with PFields15(Arg)^ do
  begin
    with PFields14(FieldPtr)^ do
    begin
      if ClosArea157(FieldCount) <> 0 then
      begin
        UpdateAsynPro7(FieldValue14, FieldWord8);
      end;
      if AsynPro7GetAsynPro72(FieldData6) <> 0 then
      begin
        FaxCArea27(FieldCount, 12923);
        ClosUserGetClosUser4 := 1;
      end
      else
      begin
        case FieldValue13 of
          0:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosArea156(FieldCount, Num);
                case Num of
                  16:
                    begin
                      FieldValue13 := 1;
                    end;
                  5:
                    begin
                      FieldValue13 := 8;
                    end;
                end;
              end;
            end;
          1:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosArea156(FieldCount, Num);
                case Num of
                  66:
                    begin
                      FieldValue13 := 2;
                    end;
                  59:
                    begin
                      FieldValue13 := 0;
                    end;
                  5:
                    begin
                      FieldValue13 := 8;
                    end;
                else
                  FieldValue13 := 0;
                end;
              end;
            end;
          2:
            begin
              if FieldValue12 <> 0 then
              begin
                UpdateAsynPro7(FieldValue10, 1);
                FieldCount5 := 2;
              end;
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosArea156(FieldCount, Num);
                case Num of
                  5:
                    begin
                      FieldValue13 := 8;
                    end;
                else
                  if FieldValue = 3 then
                  begin
                    FieldWord2 := 65535;
                  end
                  else
                  begin
                    FieldWord2 := 0;
                  end;
                  ClosUserUpdateClosUser(Arg, Num);
                  FieldWord13 := Num - 48;
                  FieldValue13 := 3;
                end;
              end;
            end;
          3:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosUserUpdateClosUser8(Arg, Num);
                if FieldValue9 <> 0 then
                begin
                  Exit;
                end;
                ClosUserUpdateClosUser(Arg, Num);
                FieldValue15 := Num;
                FieldWord14 := 1;
                FieldValue13 := 4;
              end;
            end;
          4:
            begin
              while ClosArea157(FieldCount) <> 0 do
              begin
                ClosUserUpdateClosUser8(Arg, Num);
                if FieldValue9 <> 0 then
                begin
                  Exit;
                end;
                ClosUserUpdateClosUser(Arg, Num);
                if (Num = 3) and (FieldValue8 = 0) then
                begin
                  FieldValue13 := 5;
                  Exit;
                end
                else
                begin
                  PFields8(FieldPtr3)^[FieldWord14] := Num;
                  Inc(FieldWord14);
                end;
              end;
            end;
          5:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosUserUpdateClosUser8(Arg, Num);
                if FieldValue9 <> 0 then
                begin
                  Exit;
                end;
                if FieldValue = 3 then
                begin
                  ClosUserUpdateClosUser(Arg, Num);
                  FieldValue13 := 6;
                end
                else
                begin
                  FieldWord15 := Num;
                  FieldValue13 := 7;
                end;
              end;
            end;
          6:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosUserUpdateClosUser8(Arg, Num);
                if FieldValue9 <> 0 then
                begin
                  Exit;
                end;
                ClosUserUpdateClosUser(Arg, Num);
                FieldWord15 := 0;
                FieldValue13 := 7;
              end;
            end;
          7:
            begin
              if FieldWord15 <> FieldWord2 then
              begin
                FaxCArea27(FieldCount, 19915);
                FieldValue11 := 1;
                FieldValue13 := 9;
              end
              else if FieldValue15 = 70 then
              begin
                FieldValue13 := 10;
              end
              else if FieldWord13 = FieldWord3 then
              begin
                FaxCArea27(FieldCount, 19903);
                FieldValue11 := 1;
                FieldValue13 := 8;
              end
              else if FieldWord13 <> FieldWord12 then
              begin
                if ClosUserGetClosUser(FieldWord12) <> FieldWord13 then
                begin
                  FaxCArea27(FieldCount, 19904);
                  FieldValue11 := 1;
                  FieldValue13 := 0;
                end
                else
                begin
                  FieldValue13 := 0;
                end;
              end
              else
              begin
                FieldValue13 := 10;
              end;
            end;
          9:
            begin
              Inc(FieldWord10);
              Inc(FieldWord9);
              if FieldWord9 > 10 then
              begin
                ClosUserGetClosUser4 := 1;
                Exit;
              end;
              if (FieldValue16 = 0) or (FieldValue5 = 0) then
              begin
                FieldValue16 := 1;
                ClosUserUpdateClosUser4(Longint(Arg));
              end;
              FieldValue13 := 0;
            end;
          8:
            begin
              if FieldValue6 = 0 then
              begin
                ClosUserUpdateClosUser3(Arg);
              end;
              FieldValue13 := 0;
            end;
          10:
            begin
              if FieldValue6 = 0 then
              begin
                FieldWord3 := FieldWord13;
              end;
              FieldValue12 := 0;
              FieldWord11 := FieldWord14;
              Inc(FieldCount6);
              ClosUserGetClosUser4 := 1;
            end;
        end;
      end;
    end;
  end;
end;

{$F+}
function ClosUserGetClosUser5(Arg: Pointer): Byte;
var
  Value2: Word;
  Value3: Byte;
  Total: Word;
begin
  with PFields17(Arg)^ do
  begin
    with PFields16(FieldPtr)^ do
    begin
      ClosUserGetClosUser5 := 0;
      if (ClosArea157(FieldCount) <> 0) and (FieldValue6 = 0) then
      begin
        UpdateAsynPro7(FieldValue14, FieldWord8);
      end;
      if (AsynPro7GetAsynPro72(FieldData6) <> 0) and (FieldValue18 <> 13) then
      begin
        FieldValue18 := 10;
      end;
      case FieldValue18 of
        0:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value3);
              case Value3 of
                16:
                  begin
                    FieldValue18 := 1;
                  end;
                21:
                  begin
                    FieldValue18 := 13;
                  end;
                3:
                  begin
                    FieldValue18 := 12;
                  end;
              end;
            end;
          end;
        1:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value3);
              FieldValue19 := Value3;
              case Value3 of
                48..57:
                  begin
                    FieldValue18 := 2;
                  end;
                66:
                  begin
                    if FieldValue6 <> 0 then
                    begin
                      FieldValue18 := 5;
                    end
                    else
                    begin
                      FieldValue18 := 3;
                    end;
                  end;
                21:
                  begin
                    FieldValue18 := 13;
                  end;
                59:
                  begin
                    FaxCArea27(FieldCount, 19986);
                    FieldValue11 := 1;
                    FieldValue18 := 0;
                  end;
              else
                FieldValue18 := 0;
              end;
            end;
          end;
        3:
          begin
            FieldValue17 := 3;
            FieldWord9 := 0;
            FieldValue13 := 2;
            FieldValue18 := 4;
          end;
        4:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              if ClosUserGetClosUser4(Arg) <> 0 then
              begin
                if AsynPro9GetAsynPro95 = 0 then
                begin
                  FieldWord9 := 0;
                  ClosUserGetClosUser5 := 1;
                end
                else
                begin
                  FieldValue18 := 0;
                end;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
            begin
              FieldValue18 := 0;
            end;
          end;
        5:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value3);
              if Value3 = 3 then
              begin
                ClosUserUpdateClosUser8(Arg, Value3);
                if FieldValue9 <> 0 then
                begin
                  FieldValue18 := 6;
                end
                else if FieldValue = 3 then
                begin
                  FieldValue18 := 7;
                end
                else
                begin
                  FieldValue18 := 0;
                end;
              end;
            end;
          end;
        6:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosUserUpdateClosUser8(Arg, Value3);
              FieldValue18 := 7;
            end;
          end;
        7:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosUserUpdateClosUser8(Arg, Value3);
              if FieldValue9 <> 0 then
              begin
                FieldValue18 := 8;
              end
              else
              begin
                FieldValue18 := 0;
              end;
            end;
          end;
        8:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosUserUpdateClosUser8(Arg, Value3);
              FieldValue18 := 0;
            end;
          end;
        2:
          begin
            FieldWord13 := FieldValue19 - 48;
            if Longint(FieldData7[FieldWord16].v)=FieldIndex3 then
            begin
              FieldWord16 := ClosUserGetClosUser2(Arg, FieldWord16);
              Dec(FieldWord7);
              if FieldIndex2 > 0 then
              begin
                Dec(FieldWord17);
              end;
              ClosUserGetClosUser5 := 1;
              FieldValue18 := 0;
              Exit;
            end
            else if (Longint(FieldIndex3)=FieldData7[ClosUserGetClosUser2(Arg, FieldWord16)].v) and (FieldWord7
= 2) then
            begin
              FaxCArea27(FieldCount, 19904);
              Dec(FieldWord7, 2);
              FieldWord16 := ClosUserGetClosUser2(Arg, FieldWord16);
              FieldWord16 := ClosUserGetClosUser2(Arg, FieldWord16);
              if FieldIndex2 > 0 then
              begin
                Dec(FieldWord17);
              end;
              ClosUserGetClosUser5 := 1;
              FieldValue18 := 0;
              Exit;
            end
            else if Longint(FieldData7[FieldWord16].v)=Integer(ClosUserGetClosUser(FieldWord13)) then
            begin
              if FieldValue20 <> 0 then
              begin
                FieldValue18 := 18;
              end
              else
              begin
                FieldValue18 := 0;
              end;
            end
            else if FieldValue6 <> 0 then
            begin
              FieldValue18 := 0;
            end
            else
            begin
              FieldValue18 := 10;
            end;
            FieldValue20 := 0;
          end;
        10:
          begin
            FaxCArea27(FieldCount, 12923);
            FieldValue11 := 1;
            FieldValue18 := 13;
            UpdateAsynPro7(FieldValue14, FieldWord8);
          end;
        12:
          begin
            Inc(FieldWord9);
            Inc(FieldWord10);
            if (FieldWord9 > 10) or (FieldValue6 <> 0) then
            begin
              ClosUserGetClosUser5 := 1;
              Exit;
            end;
            ClosUserUpdateClosUser4(Longint(Arg));
            FieldValue18 := 0;
          end;
        14:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value3);
              if Value3 = 16 then
              begin
                FieldValue18 := 15;
              end;
            end;
          end;
        15:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value3);
              case Value3 of
                66:
                  begin
                    if FieldValue6 <> 0 then
                    begin
                      FieldValue18 := 5;
                    end
                    else
                    begin
                      FieldValue18 := 3;
                    end;
                  end;
                48..57:
                  begin
                    FieldValue18 := 16;
                  end;
              end;
            end;
          end;
        16:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value3);
              if Value3 = 16 then
              begin
                FieldValue18 := 17;
              end;
            end;
          end;
        17:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value3);
              case Value3 of
                66:
                  begin
                    if FieldValue6 <> 0 then
                    begin
                      FieldValue18 := 5;
                    end
                    else
                    begin
                      FieldValue18 := 3;
                    end;
                  end;
                48..57:
                  begin
                    FieldValue18 := 2;
                  end;
              end;
            end;
          end;
        13:
          begin
            Inc(FieldWord9);
            Inc(FieldWord10);
            if (FieldWord9 > 10) or (FieldValue6 <> 0) then
            begin
              FaxCArea27(FieldCount, 19920);
              ClosUserGetClosUser5 := 1;
              Exit;
            end;
            UpdateClosUser(Arg, 5);
            UpdateClosUser(Arg, 5);
            FieldValue18 := 14;
            FieldValue20 := 1;
          end;
        18:
          begin
            Inc(FieldWord17, 3);
            if FieldIndex2 >= 12 then
            begin
              FieldWord := 1;
            end;
            Value2 := FieldWord16;
            for Total := 1 to FieldWord7 do
            begin
              ClosUserUpdateClosUser5(Arg, Value2);
              Value2 := ClosUserGetClosUser2(Arg, Value2);
            end;
            FieldValue20 := 0;
            FieldValue18 := 0;
          end;
        19:
          begin
            ClosUserGetClosUser5 := 1;
            FieldValue18 := 0;
          end;
      end;
    end;
  end;
end;

{$F+}
function ClosUserGetClosUser6(Arg2: Pointer; Arg: Byte): Byte;
begin
  with PFields18(Arg2)^ do
  begin
    FieldValue13 := Arg;
  end;
  while True do
  begin
    if ClosUserGetClosUser4(Arg2) <> 0 then
    begin
      ClosUserGetClosUser6 := Ord(AsynPro9GetAsynPro95 = 0);
      Break;
    end;
  end;
end;

{$F+}
function ClosUserGetClosUser7(Arg: Pointer): Byte;
var
  Total: TByteArray5;
begin
  PFields19(Arg)^.v := 0;
  while True do
  begin
    if ClosUserGetClosUser5(Arg) <> 0 then
    begin
      ClosUserGetClosUser7 := Ord(AsynPro9GetAsynPro95 = 0);
      Break;
    end;
  end;
end;

{$F+}
procedure ClosUserSetClose(Arg: Pointer);
label Branch;
var
  Dispatch16: TStr67;
  Dispatch18: TByteArray8;
  Temp2: TByteArray1;
  Temp3: TStr4;
  Dispatch20: Word;
  Value4: Byte;
  Temp4: TByteArray8;
  Idx2: Integer;
  Temp5: TStr79;
  Total2: Longint;
  Value5: Byte absolute Temp4;
  Idx3: Integer absolute Dispatch20;
  Num3: Word absolute Idx2;
  Temp6: TFields absolute Temp5;
  vAFb: Byte absolute Temp5;
  TextBuf2: String absolute Temp2;
  Value6: Byte absolute Dispatch18;
begin
  with PFields22(Arg)^ do
  begin
    with PFields21(FieldPtr)^ do
    begin
      FieldValue12 := 0;
      FieldValue22 := 0;
      Value4 := 0;
      FieldValue23 := FileMode;
      FileMode := 64;
      Assign(FieldData9, FieldText);                                  { Associate the file with its DOS name. }
      Reset(FieldData9, 1);
      FileMode := FieldValue23;
      Dispatch20 := IOResult;
      if (Dispatch20 <> 0) and (Dispatch20 <> 2) then
      begin
        FaxCArea27(FieldCount, Dispatch20 + 0);
      end
      else
      begin
        if Dispatch20 = 0 then
        begin
          FieldData11(Longint(Arg));
          case FieldValue21 of
            0:
              begin
                FaxCArea27(FieldCount, 19911);
                goto Branch;
              end;
            3:
              begin
                FieldValue12 := 1;
              end;
            1:
              begin
                FaxCArea27(FieldCount, 19910);
              end;
            2:
              begin
                Value4 := 1;
              end;
          end;
        end;
        if FieldValue12 <> 0 then
        begin
          FaxCArea27(FieldCount, 19989);
          AsynPro6UpdateAsynPro622(Arg, 0, 0);
          UpdateAsynPro7(Value5, 1);
          Total2 := FileSize(FieldData9);                             { Get the file length in records. }
          with FieldData10[FieldWord6] do
          begin
            Seek(FieldData9, 0);
            FieldWord2 := 65535;
            repeat
              BlockRead(FieldData9, PByte(FieldPtr2)^, 512, Dispatch20);
              for Idx2 := 1 to Idx3 do
              begin
                ClosUserUpdateClosUser(Arg, PFields8(FieldPtr2)^[Num3]);
              end;
              if AsynPro7GetAsynPro74(Temp4)>=10 then
              begin
                UpdateAsynPro7(Value5, 1);
                UpdateClosUser(Arg, 16);
                UpdateClosUser(Arg, 59);
                FaxCArea27(FieldCount, 19989);
                AsynPro6UpdateAsynPro622(Arg, 0, 0);
              end;
            until (Dispatch20 = 0) or (IOResult <> 0);                { Check the file operation. }
            FillChar(PByte(FieldPtr2)^, 2048, 0);
            PByte(FieldPtr2)^ := 114;
            Temp5 := GetClosUser(Total2)+' '+GetClosUser(FieldWord2)+' ';
            Move(Temp6.v, PFields20(FieldPtr2)^.v, vAFb);
          end;
          ClosUserUpdateClosUser6(Arg, 84, vAFb + 1);
          if ClosUserGetClosUser7(Arg) = 0 then
          begin
          end;
          FaxCArea27(FieldCount, 19990);
          AsynPro6UpdateAsynPro622(Arg, 0, 0);
          FieldCount12 := Total2;
          FieldCount8 := Total2;
          FieldCount7 := Total2;
          FieldCount9 := Total2;
          FieldCount11 := Total2;
          FieldCount10 := FieldCount9 + 8192;
          Seek(FieldData9, Total2);                                   { Position the file before the next transfer. }
          UpdateAsynPro9(IOResult);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            UpdateAsynPro9(AsynPro9GetAsynPro95 + 10000);
            goto Branch;
          end;
          FieldValue22 := 1;
          Exit;
        end
        else
        begin
          Close(FieldData9);                                          { Release the file handle. }
          if IOResult = 0 then
          begin
          end;
          if (Dispatch20 = 0) and (FieldValue12 = 0) and (Value4 = 0) then
          begin
            FSplit(FieldText, Dispatch16, TextBuf2, Temp3);
            Value6 := 36;
            FieldData8 := Dispatch16+TextBuf2+Temp3;
            FaxCArea27(FieldCount, 19910);
          end;
          AsynPro6UpdateAsynPro622(Arg, 0, 0);
          UpdateAsynPro9(0);
          Assign(FieldData9, FieldText);                              { Associate the file with its DOS name. }
          Rewrite(FieldData9, 1);
          Dispatch20 := IOResult;
          if Dispatch20 <> 0 then
          begin
            FaxCArea27(FieldCount, Dispatch20 + 0);
          end
          else
          begin
            ClosUserUpdateClosUser3(Arg);
            FieldPtr5 := nil;
            FieldPtr4 := nil;
            FieldPtr8 := nil;
            FieldPtr6 := nil;
            FieldPtr7 := nil;
            FieldCount10 := FieldCount9 + 8192;
            FieldValue22 := 1;
            Exit;
          end;
        end;
      end;
      Branch:
      Close(FieldData9);                                              { Release the file handle. }
    end;
  end;
  if IOResult <> 0 then
  begin
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser9(var Arg3; Arg: Longint);
begin
  ClosUserUpdateClosUser10(Byte(Arg3), Arg, ClosArea60Word);
end;

{$F+}
procedure ClosUserUpdateClosUser10(var Arg4; Arg2: Longint; Arg: Word);
var
  Num: Word;
  Total: Longint;
  Value7: Byte absolute Total;
begin
  UpdateAsynPro9(0);
  UpdateAsynPro6(Value7, Arg2, Arg);
  if AsynPro9GetAsynPro95 = 0 then
  begin
    if GetAsynPr11(Byte(Arg4), 389) = 0 then
    begin
      FaxCArea27(Arg2, 8);
      AsynPro6UpdateAsynPro6(Value7);
    end
    else
    begin
      PLongint(Pointer(Arg4))^ := Total;
      with PFields24(Pointer(Arg4))^ do
      begin
        with PFields23(FieldPtr)^ do
        begin
          FieldValue24 := 9;
          FieldValue := 1;
          FieldPtr10 := nil;
          FieldPtr11 := nil;
          FieldPtr12 := nil;
          FieldPtr13 := nil;
          case FieldWord18 of
            0..30:
              begin
                ClosArea59 := 1;
              end;
            31..120:
              begin
                ClosArea59 := 4;
              end;
          else
            ClosArea59 := 16;
          end;
          FieldWord21 := BPlusOptionsWord;
          FieldWord8 := 546;
          FieldPtr14 := @ClosUserUpdateClosUser24;
          FieldValue9 := 0;
          FieldValue20 := 0;
          FieldWord20 := ClosArea54;
          FieldWord19 := BPlusRetriesWord;
          FieldPtr9 := @ClosUserSetClose;
        end;
        FieldFlag := GetAsynPr11(FieldValue25, 2048) = 0;
        Num := 1;
        while (FieldValue26 = 0) and (Num <= 2) do
        begin
          FieldFlag := GetAsynPr11(FieldData12[Num].v, 2048) = 0;
          Inc(Num);
        end;
        if FieldValue26 <> 0 then
        begin
          ClosUserUpdateClosUser11(Byte(Arg4));
          FaxCArea27(Arg2, 8);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser11(var Arg);
var
  Num: Integer;
  Num2: Word absolute Num;
begin
  AsynPro6UpdateAsynPro6(PByte(Pointer(Arg))^);
  with PFields25(Pointer(Arg))^ do
  begin
    for Num := 1 to 2 do
    begin
      UpdateAsynPr11(FieldData12[Num2].v, 2048);
    end;
    UpdateAsynPr11(FieldValue25, 2048);
  end;
  UpdateAsynPr11(Byte(Arg), 389);
end;

{$F+}
procedure ClosUserUpdateClosUser12(Arg3: Pointer; Arg: TByteArray8);
var
  Temp7: Integer;
  Idx4: Integer;
  Num4: Word;
  Value8: Byte;
  Dispatch3: Byte;
  vAw: Word absolute Temp7;
  Temp8: TItems10 absolute Arg;
begin
  with PFields6(Arg3)^ do
  begin
    Num4 := 0;
    Dispatch3 := 64;
    for Temp7 := 0 to 7 do
    begin
      if vAw = 4 then
      begin
        Num4 := 128;
        Dispatch3 := 96;
      end;
      Value8 := Temp8[vAw];
      for Idx4 := 0 to 7 do
      begin
        if Value8 and 128 <> 0 then
        begin
          FieldData[Num4] := Dispatch3;
        end;
        Value8 := Value8 shl 1;
        Inc(Dispatch3);
        Inc(Num4);
      end;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser13(Arg: Pointer);
begin
  with PFields27(Arg)^ do
  begin
    with PFields26(FieldPtr)^ do
    begin
      FieldCount4 := 65537;
      FieldWord7 := 0;
      FieldWord := 1;
      FieldWord22 := 0;
      FieldPtr11 := nil;
      FieldPtr10 := nil;
      FieldPtr13 := nil;
      FieldPtr12 := nil;
      FieldWord10 := 0;
    end;
    FieldValue12 := 0;
  end;
end;

{$F+}
procedure ClearClosUser(Arg: Pointer);
begin
  with PFields29(Arg)^ do
  begin
    with PFields28(FieldPtr)^ do
    begin
      FieldWord3 := 0;
      FieldWord := 1;
      FieldWord17 := 0;
      FieldWord23 := 512;
      FieldWord22 := 0;
      FieldValue5 := 0;
      FieldValue := 1;
    end;
    FillChar(FieldValue27, 256, 0);                                   { Initialise the work area. }
    FillChar(FieldValue28, 15, 0);
    FieldValue29 := 4;
    FieldData13 := BPlusDefaultsView;
  end;
  ClosUserUpdateClosUser12(Arg, BPlusDefaultsView);
end;

{$F+}
procedure ClosUserUpdateClosUser14(Arg: Pointer);
begin
  with PFields38(Arg)^ do
  begin
    with FieldData14[FieldWord6] do
    begin
      PByte(FieldPtr15)^ := 1;
      PFields20(FieldPtr15)^.v := 2;
      PFields30(FieldPtr15)^.v := ClosArea59;
      PFields31(FieldPtr15)^.v := 1;
      PFields32(FieldPtr15)^.v := 1;
      PFields33(FieldPtr15)^.v := 0;
      Move(FieldValue30, PFields34(FieldPtr15)^.v, 8);                { Copy the data to the destination. }
      PFields35(FieldPtr15)^.v := ClosArea58;
      PFields36(FieldPtr15)^.v := 0;
      PFields37(FieldPtr15)^.v := 1;
    end;
  end;
  ClosUserUpdateClosUser6(Arg, 43, 17);
  if ClosUserGetClosUser7(Arg) = 0 then
  begin
  end;
end;

{$F+}
procedure ClosUserClearClosUser(Arg: Pointer);
var
  Value9: Boolean;
  Value10: Byte absolute Value9;
begin
  with PFields40(Arg)^ do
  begin
    with PFields39(FieldPtr)^ do
    begin
      FieldData13 := BPlusDefaultsView;
      { Initialise the work area. }
      FillChar(PFields8(FieldPtr3)^[FieldWord11 + 1], 2048 - FieldWord11, 0);
      Move(PByte(FieldPtr3)^, FieldValue31, 4);
      Move(PFields34(FieldPtr3)^.v, FieldValue35, 11);
      Value9 := FieldIndex4 >= 14;
      ClosUserUpdateClosUser12(Arg, BPlusMaskView);
      ClosUserUpdateClosUser14(Arg);
      if FieldValue31 < 2 then
      begin
        FieldValue28 := FieldValue31;
      end
      else
      begin
        FieldValue28 := 2;
      end;
      if FieldValue28 <> 0 then
      begin
        FieldWord := 2;
      end;
      if FieldValue32 < 1 then
      begin
        FieldValue39 := FieldValue32;
      end
      else
      begin
        FieldValue39 := 1;
      end;
      if FieldValue33 < ClosArea59 then
      begin
        FieldValue29 := FieldValue33;
      end
      else
      begin
        FieldValue29 := ClosArea59;
      end;
      if FieldValue29 = 0 then
      begin
        FieldValue29 := 4;
      end;
      FieldWord23 := FieldValue29 shl 7;
      if FieldValue34 < 1 then
      begin
        FieldValue40 := FieldValue34;
      end
      else
      begin
        FieldValue40 := 1;
      end;
      if FieldValue40 > 0 then
      begin
        FieldValue := 3;
      end;
      if FieldValue36 < ClosArea58 then
      begin
        FieldValue41 := FieldValue36;
      end
      else
      begin
        FieldValue41 := ClosArea58;
      end;
      if FieldValue37 < 0 then
      begin
        FieldValue42 := FieldValue37;
      end
      else
      begin
        FieldValue42 := 0;
      end;
      if FieldValue38 < 1 then
      begin
        FieldValue43 := FieldValue38;
      end
      else
      begin
        FieldValue43 := 1;
      end;
      FillChar(FieldValue27, 256, 0);                                 { Initialise the work area. }
      ClosUserUpdateClosUser12(Arg, FieldData13);
      if Value10 <> 0 then
      begin
        ClosUserUpdateClosUser12(Arg, FieldData15);
      end;
      FieldValue5 := 1;
      BlockProtocolsView[FieldValue24] := 'B Plus';
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser15(Arg: Pointer);
begin
  with PFields41(Arg)^ do
  begin
    FieldWord12 := ClosUserGetClosUser(FieldWord3);
    FieldWord14 := 1;
  end;
  ClosUserUpdateClosUser(Arg, 43);
  if ClosUserGetClosUser6(Arg, 4) <> 0 then
  begin
    ClosUserClearClosUser(Arg);
  end;
end;

{$F+}
procedure UpdateUser(Arg: Pointer);
var
  Num: Word;
begin
  with PFields43(Arg)^ do
  begin
    with PFields42(FieldPtr)^ do
    begin
      AsynPro6UpdateAsynPro618(Arg);
      AsynPro6UpdateAsynPro616(Arg);
      case PByte(FieldPtr3)^ of
        68:
          begin
            FieldValue45 := 1;
          end;
        85:
          begin
            FieldValue45 := 0;
          end;
      else
        ClosUserUpdateClosUser7(Arg, 'NUnimplemented Transfer Function');
        FaxCArea27(FieldCount, 19914);
      end;
      UpdateAsynPro7(FieldValue10, 1);
      if (PFields20(FieldPtr3)^.v <> 65) and (PFields20(FieldPtr3)^.v <> 66) then
      begin
        ClosUserUpdateClosUser7(Arg, 'NUnimplemented File Type');
        FaxCArea27(FieldCount, 19914);
      end;
      FieldValue44 := 0;
      Num := 2;
      while (PFields8(FieldPtr3)^[Num] <> 0) and (Longint(Num)<FieldIndex4 - 1) do
      begin
        Inc(Num);
        FieldData8 := FieldText+Chr(StriHelpGetStriHelp10(PFields8(FieldPtr3)^[Num]));
      end;
      case FieldValue45 of
        0:
          begin
            FieldData16(Longint(Arg), 4);
            FieldData18(Longint(Arg));
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              ClosUserUpdateClosUser7(Arg, 'AAborted by user');
              if ClosUserGetClosUser7(Arg) = 0 then
              begin
              end;
              AsynPro6UpdateAsynPro617(Arg);
              FieldData16(Longint(Arg), 2);
              UpdateAsynPro9(19911);
              Exit;
            end;
            FieldPtr8 := nil;
          end;
        1:
          begin
            FieldData16(Longint(Arg), 0);
            if FieldData17(Longint(Arg)) = 0 then
            begin
              FaxCArea27(FieldCount, 19919);
              FieldValue11 := 1;
              ClosUserUpdateClosUser7(Arg, 'AFile rejected');
              if ClosUserGetClosUser7(Arg) = 0 then
              begin
              end;
            end
            else
            begin
              FieldData19(Longint(Arg));
              case AsynPro9GetAsynPro95 mod 10000 of
                9911:
                  begin
                    ClosUserUpdateClosUser7(Arg, 'AAborted by user');
                    if ClosUserGetClosUser7(Arg) = 0 then
                    begin
                    end;
                    AsynPro6UpdateAsynPro617(Arg);
                    FieldData16(Longint(Arg), 2);
                    UpdateAsynPro9(19911);
                  end;
              else
              end;
            end;
          end;
      end;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser16(Arg: Pointer);
begin
  with PFields41(Arg)^ do
  begin
    FieldWord12 := ClosUserGetClosUser(FieldWord3);
    FieldWord14 := 1;
  end;
  ClosUserUpdateClosUser(Arg, 84);
  if ClosUserGetClosUser6(Arg, 4) <> 0 then
  begin
    UpdateUser(Arg);
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser17(Arg: Pointer);
begin
  with PFields45(Arg)^ do
  begin
    with PFields44(FieldPtr)^ do
    begin
      FieldValue6 := 0;
      ClearClosUser(Arg);
      DosUti24UpdateDosUti249(FieldPtr16, #16'++'#16'0');
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser18(Arg5: Pointer; var Arg3; var Arg);
var
  Value9: Byte;
  Num: Byte;
  Value2: Byte;
begin
  with PFields48(Arg5)^ do
  begin
    with PFields47(FieldPtr)^ do
    begin
      Byte(Arg3) := 0;
      Value9 := 0;
      PFields46(FieldPtr16)^.v := 1;
      Num := 0;
      repeat
        case Value9 of
          0:
            begin
              UpdateAsynPro7(FieldValue14, FieldWord8);
              Value9 := 1;
            end;
          1:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosArea156(FieldCount, Value2);
                if Value2 = 66 then
                begin
                  UpdateAsynPro7(FieldValue14, FieldWord8);
                  Value9 := 2;
                end
                else
                begin
                  Value9 := 4;
                end;
              end
              else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
              begin
                Value9 := 4;
              end;
            end;
          2:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosArea156(FieldCount, Value2);
                if FieldValue = 3 then
                begin
                  FieldWord2 := 65535;
                end
                else
                begin
                  FieldWord2 := 0;
                end;
                ClosUserUpdateClosUser(Arg5, Value2);
                Value9 := 3;
                FieldWord13 := Value2 - 48;
              end
              else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
              begin
                Value9 := 4;
              end;
            end;
          3:
            begin
              if ClosArea157(FieldCount) <> 0 then
              begin
                ClosArea156(FieldCount, Value2);
                case Value2 of
                  43:
                    begin
                      ClosUserUpdateClosUser13(Arg5);
                      ClosUserUpdateClosUser15(Arg5);
                      Num := 1;
                    end;
                  84:
                    begin
                      ClosUserUpdateClosUser16(Arg5);
                      if AsynPro9GetAsynPro95 = 0 then
                      begin
                        Byte(Arg3) := 1;
                        Boolean(Arg) := FieldValue45 = 0;
                      end;
                      Num := 1;
                    end;
                else
                  Value9 := 4;
                end;
              end
              else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
              begin
                Value9 := 4;
              end;
            end;
          4:
            begin
              Num := 1;
            end;
        end;
      until Num <> 0;
      PFields46(FieldPtr16)^.v := 0;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser19(Arg: Pointer);
var
  Num: Word;
begin
  with PFields49(Arg)^ do
  begin
    with PFields(FieldPtr)^ do
    begin
      Num := AsynPro9GetAsynPro95;
      FaxCArea27(FieldCount, 9902);
    end;
  end;
  if Num <> 2926 then
  begin
    UpdateAsynPro9(Num);
  end;
end;

{$F+}
function ClosUserGetClosUser8(Arg: Pointer): Byte;
var
  Temp7: TByteArray9;
begin
  if PFields50(PPointer(PPointer(Arg)^)^)^.v <> 0 then
  begin
    ClosUserUpdateClosUser19(Arg);
    ClosUserGetClosUser8 := 1;
  end
  else
  begin
    ClosUserGetClosUser8 := 0;
  end;
end;

{$F+}
procedure CloseFile(Arg: Pointer);
var
  Dispatch16: TStr67;
  Dispatch18: TByteArray8;
  Temp2: TByteArray1;
  Temp3: TStr4;
  Dispatch20: Word;
  TextBuf2: String absolute Temp2;
  Value6: Byte absolute Dispatch18;
begin
  with PFields52(Arg)^ do
  begin
    with PFields51(FieldPtr)^ do
    begin
      Close(FieldData9);                                              { Release the file handle. }
      if FieldValue21 = 1 then
      begin
        FSplit(FieldText, Dispatch16, TextBuf2, Temp3);
        Value6 := 36;
        FieldData8 := Dispatch16+TextBuf2+Temp3;
        Assign(FieldData9, FieldText);
        FaxCArea27(FieldCount, 19910);
      end;
      Rewrite(FieldData9, 1);
      Dispatch20 := IOResult;                                         { Check the file operation. }
      if Dispatch20 <> 0 then
      begin
        FieldValue22 := 0;
        FaxCArea27(FieldCount, Dispatch20 + 10000);
        AsynPro6UpdateAsynPro622(Arg, 0, 0);
        ClosUserUpdateClosUser7(Arg, 'CCannot create file');
      end
      else
      begin
        FieldPtr5 := nil;
        FaxCArea27(FieldCount, 19992);
        AsynPro6UpdateAsynPro622(Arg, 0, 0);
        FieldValue12 := 0;
        FieldPtr11 := nil;
        FieldPtr13 := nil;
        ClosUserUpdateClosUser3(Arg);
        UpdateAsynPro7(FieldValue10, 1);
        FieldPtr8 := nil;
        FieldPtr17 := nil;
      end;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser20(Arg: Pointer);
begin
  with PFields54(Arg)^ do
  begin
    with PFields53(FieldPtr)^ do
    begin
      FieldValue46 := 1;
      FieldWord24 := 0;
      PFields46(FieldPtr16)^.v := 1;
    end;
    FieldValue17 := 11;
    UpdateAsynPro9(0);
    FieldWord25 := 0;
    FieldWord26 := 0;
  end;
end;

{$F+}
function ReadUser(Arg: Pointer): Byte;
begin
  with PFields58(Arg)^ do
  begin
    with PFields57(FieldPtr)^ do
    begin
      UpdateAsynPro9(FieldWord25);
      case FieldWord25 of
        9902, 9919:
          begin
          end;
      else
        if ClosUserGetClosUser8(Arg) <> 0 then
        begin
          if FieldValue17 = 19 then
          begin
            FieldValue17 := 20;
          end
          else
          begin
            ClosUserUpdateClosUser7(Arg, 'AAborted by user');
            UpdateAsynPro9(9902);
            FieldValue17 := 18;
          end;
          FieldValue11 := 1;
        end;
      end;
      if (FieldValue11 <> 0) or (AsynPro7GetAsynPro72(FieldData21) <> 0) then
      begin
        if FieldWord26 <> 0 then
        begin
          UpdateAsynPro9(FieldWord26);
        end;
        FieldCount14 := AsynPro7GetAsynPro73(FieldData20);
        AsynPro6UpdateAsynPro622(Arg, 0, 0);
        UpdateAsynPro7(FieldValue48, FieldWord29);
        FieldValue11 := 0;
      end;
      case FieldValue17 of
        11:
          begin
            UpdateAsynPro7(FieldValue14, FieldWord8);
            FieldValue17 := 12;
            FieldValue49 := 0;
          end;
        12:
          begin
            if FieldValue49 <> 0 then
            begin
              FieldValue17 := 16;
            end
            else
            begin
              with FieldData25[FieldWord6] do
              begin
                if PFields55(FieldPtr16)^.v <> 0 then
                begin
                  { Test the selected bits. }
                  if (PFields56(FieldPtr16)^.v > 4106) and (FlagIsSet(FieldWord27, 256) <> 0) then
                  begin
                    FieldWord5 := FieldWord23;
                  end
                  else
                  begin
                    FieldWord5 := 1024;
                  end;
                end
                else
                begin
                  FieldWord5 := FieldWord23;
                end;
                FieldValue49 := FieldData22(Longint(Arg), PByte(FieldPtr2)^, FieldValue47);
                if AsynPro9GetAsynPro95 = 0 then
                begin
                  Inc(FieldCount12, FieldWord5);
                  FieldValue17 := 13;
                  UpdateAsynPro7(FieldValue14, FieldWord28);
                end
                else
                begin
                  FieldWord25 := AsynPro9GetAsynPro95;
                  ClosUserUpdateClosUser7(Arg, 'EFile read failure');
                  FieldValue17 := 18;
                end;
              end;
            end;
          end;
        13:
          begin
            with FieldData24[FieldWord6].v do
            begin
              if FieldWord5 shl 1 + 10 < DosUti24GetDosUti243(FieldCount) then
              begin
                FieldValue17 := 14;
              end
              else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
              begin
                ClosUserUpdateClosUser7(Arg, 'ETimeout waiting for output buffer space');
                FieldValue17 := 18;
              end;
            end;
          end;
        14:
          begin
            with FieldData24[FieldWord6].v do
            begin
              ClosUserUpdateClosUser6(Arg, 78, FieldWord5);
              FieldWord30 := FieldWord5;
            end;
            FieldValue11 := 1;
            if FieldWord7 = 0 then
            begin
              UpdateAsynPro7(FieldValue14, FieldWord8);
              FieldValue18 := 0;
            end;
            FieldValue17 := 15;
          end;
        15:
          begin
            if FieldIndex6 < FieldIndex5 then
            begin
              FieldValue17 := 12;
            end
            else if ClosUserGetClosUser5(Arg) <> 0 then
            begin
              if AsynPro9GetAsynPro95 = 0 then
              begin
                FieldValue17 := 12;
                Inc(FieldCount8, FieldWord30);
                Dec(FieldCount13, FieldWord30);
              end
              else
              begin
                FieldValue11 := 1;
                ClosUserUpdateClosUser7(Arg, 'EToo many errors');
                FieldValue17 := 18;
              end;
            end;
          end;
        16:
          begin
            with FieldData10[FieldWord6] do
            begin
              PByte(FieldPtr2)^ := 67;
            end;
            ClosUserUpdateClosUser6(Arg, 84, 1);
            UpdateAsynPro7(FieldValue14, FieldWord8);
            FieldValue17 := 17;
            if FieldWord7 = 0 then
            begin
              UpdateAsynPro7(FieldValue14, FieldWord8);
              FieldValue18 := 0;
            end;
          end;
        17:
          begin
            if ClosUserGetClosUser5(Arg) <> 0 then
            begin
              if AsynPro9GetAsynPro95 = 0 then
              begin
                FieldValue17 := 20;
              end
              else
              begin
                ClosUserUpdateClosUser7(Arg, 'EToo many errors');
                FieldValue11 := 1;
                FieldValue17 := 18;
              end;
            end;
          end;
        18:
          begin
            FieldWord26 := AsynPro9GetAsynPro95;
            FieldValue17 := 19;
            FieldValue18 := 0;
            UpdateAsynPro7(FieldValue14, FieldWord21);
          end;
        19:
          begin
            if ClosUserGetClosUser5(Arg) <> 0 then
            begin
              UpdateAsynPro9(FieldWord26);
              FieldValue11 := 1;
              FieldValue17 := 20;
            end;
          end;
        20:
          begin
            FieldWord25 := AsynPro9GetAsynPro95;
            FieldData23(Longint(Arg));
            UpdateAsynPro9(FieldWord25);
            if AsynPro9GetAsynPro95 = 0 then
            begin
              FieldData16(Longint(Arg), 5);
            end
            else
            begin
              FieldData16(Longint(Arg), 6);
            end;
            AsynPro6UpdateAsynPro617(Arg);
            DosUti24UpdateDosUti2412(FieldCount);
            PFields46(FieldPtr16)^.v := 0;
            FieldValue17 := 21;
          end;
      end;
    end;
    case FieldValue17 of
      13, 15, 17:
        begin
          ReadUser := 1;
        end;
      11, 12, 14, 16, 18, 20:
        begin
          ReadUser := 0;
        end;
      21:
        begin
          ReadUser := 2;
        end;
    end;
    FieldWord25 := AsynPro9GetAsynPro95;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser21(Arg: Pointer);
begin
  with PFields49(Arg)^ do
  begin
    with PFields59(FieldPtr)^ do
    begin
      ClosUserUpdateClosUser20(Arg);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        FieldData26(Longint(Arg));
      until ReadUser(Arg) = 2;
      PFields46(FieldPtr16)^.v := 0;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser22(Arg: Pointer);
begin
  with PFields54(Arg)^ do
  begin
    with PFields60(FieldPtr)^ do
    begin
      PFields46(FieldPtr16)^.v := 1;
      FieldValue50 := 0;
    end;
    FieldValue17 := 0;
    UpdateAsynPro9(0);
    FieldWord25 := 0;
    FieldWord26 := 0;
  end;
end;

{$F+}
function GetPacket(Arg: Pointer): Byte;
var
  Temp9: TByteArray4;
  Num5: Word;
  Num6: Word;
  TextBuf3: String;
  Total3: Longint;
  Value11: Byte absolute Temp9;
  Value12: Byte absolute TextBuf3;
  Idx5: Integer absolute Num6;
begin
  with PFields62(Arg)^ do
  begin
    with PFields61(FieldPtr)^ do
    begin
      UpdateAsynPro9(FieldWord25);
      case FieldWord25 of
        9902, 9919:
          begin
          end;
      else
        if ClosUserGetClosUser8(Arg) <> 0 then
        begin
          if FieldValue17 = 8 then
          begin
            FieldValue17 := 9;
          end
          else
          begin
            ClosUserUpdateClosUser7(Arg, 'AAborted by user');
            UpdateAsynPro9(9902);
            FieldValue17 := 7;
          end;
          FieldValue11 := 1;
        end;
      end;
      if (FieldValue11 <> 0) or (AsynPro7GetAsynPro72(FieldData21) <> 0) then
      begin
        if FieldWord26 <> 0 then
        begin
          UpdateAsynPro9(FieldWord26);
        end;
        AsynPro6UpdateAsynPro622(Arg, 0, 0);
        UpdateAsynPro7(FieldValue48, FieldWord29);
        FieldValue11 := 0;
      end;
      case FieldValue17 of
        0:
          begin
            UpdateAsynPro7(FieldValue14, FieldWord8);
            FieldWord26 := 0;
            FieldValue17 := 1;
          end;
        1:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value11);
              if Value11 = 16 then
              begin
                FieldValue17 := 2;
              end
              else
              begin
                FieldValue17 := 1;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
            begin
              FieldValue17 := 6;
            end;
          end;
        2:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              ClosArea156(FieldCount, Value11);
              if Value11 = 66 then
              begin
                FieldValue17 := 3;
                FieldValue16 := 0;
                FieldWord12 := ClosUserGetClosUser(FieldWord3);
                FieldWord9 := 0;
                FieldValue13 := 2;
              end
              else
              begin
                FieldValue17 := 6;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData6) <> 0 then
            begin
              FieldValue17 := 6;
            end;
          end;
        3:
          begin
            if ClosUserGetClosUser4(Arg) <> 0 then
            begin
              if AsynPro9GetAsynPro95 = 0 then
              begin
                FieldWord9 := 0;
                FieldValue17 := 4;
                FieldValue11 := 1;
              end
              else
              begin
                FieldValue17 := 6;
                UpdateAsynPro7(FieldValue14, FieldWord8);
              end;
            end;
          end;
        4:
          begin
            FieldValue11 := 1;
            case FieldValue15 of
              78:
                begin
                  FieldValue26 := FieldData27(Longint(Arg), PByte(FieldPtr3)^, FieldWord11 - 1);
                  if FieldValue26 <> 0 then
                  begin
                    Num5 := AsynPro9GetAsynPro95;
                    ClosUserUpdateClosUser7(Arg, 'EWrite failure');
                    UpdateAsynPro9(Num5);
                    FieldValue11 := 1;
                    FieldValue17 := 7;
                  end
                  else
                  begin
                    Inc(FieldCount12, FieldIndex4 - 1);
                    Dec(FieldCount13, FieldIndex4 - 1);
                    Inc(FieldCount8, FieldIndex4 - 1);
                    FieldCount14 := AsynPro7GetAsynPro73(FieldData20);
                    ClosUserUpdateClosUser3(Arg);
                    FieldValue17 := 1;
                    UpdateAsynPro7(FieldValue14, FieldWord8);
                  end;
                end;
              84:
                begin
                  case PByte(FieldPtr3)^ of
                    67:
                      begin
                        FieldData28(Longint(Arg));
                        ClosUserUpdateClosUser3(Arg);
                        FieldValue17 := 9;
                      end;
                    73:
                      begin
                        ClosUserUpdateClosUser3(Arg);
                        Num6 := 4;
                        Value12 := 0;
                        while (Longint(Num6)<=FieldIndex4 - 1) and (PFields8(FieldPtr3)^[Num6] >= 48)
and (PFields8(FieldPtr3)^[Num6] <= 57) do
                        begin
                          TextBuf3 := TextBuf3+Chr(PFields8(FieldPtr3)^[Num6]);
                          Inc(Num6);
                        end;
                        Val(TextBuf3, FieldCount13, Idx5);            { Read the number and return the error position. }
                        if Num6 <> 0 then
                        begin
                          FieldPtr4 := nil;
                        end;
                        FieldCount15 := FieldCount13;
                        FieldPtr11 := nil;
                        FieldPtr13 := nil;
                        FieldValue17 := 1;
                      end;
                    102:
                      begin
                        CloseFile(Arg);
                        FieldValue17 := 1;
                      end;
                  else
                    FaxCArea27(FieldCount, 19914);
                    ClosUserUpdateClosUser7(Arg, 'NInvalid T Packet');
                    FieldValue17 := 7;
                  end;
                end;
              70:
                begin
                  FaxCArea27(FieldCount, 19988);
                  ClosUserUpdateClosUser3(Arg);
                  FieldValue17 := 9;
                end;
            else
              FaxCArea27(FieldCount, 19914);
              ClosUserUpdateClosUser7(Arg, 'NUnknown packet type');
              FieldValue17 := 7;
            end;
          end;
        6:
          begin
            FaxCArea27(FieldCount, 12923);
            Inc(FieldWord9);
            Inc(FieldWord10);
            if FieldWord9 > 10 then
            begin
              ClosUserUpdateClosUser7(Arg, 'ATimeout');
              FieldValue17 := 7;
            end
            else
            begin
              FieldValue17 := 1;
            end;
          end;
        7:
          begin
            FieldWord26 := AsynPro9GetAsynPro95;
            FieldValue17 := 8;
            FieldValue18 := 0;
            UpdateAsynPro7(FieldValue14, FieldWord21);
          end;
        8:
          begin
            if ClosUserGetClosUser5(Arg) <> 0 then
            begin
              UpdateAsynPro9(FieldWord26);
              FieldValue11 := 1;
              FieldValue17 := 9;
            end;
          end;
        9:
          begin
            FieldWord25 := AsynPro9GetAsynPro95;
            Total3 := FieldCount15;
            FieldData28(Longint(Arg));
            UpdateAsynPro9(FieldWord25);
            FieldCount15 := Total3;
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              FieldData16(Longint(Arg), 2);
            end
            else
            begin
              FieldData16(Longint(Arg), 1);
            end;
            AsynPro6UpdateAsynPro617(Arg);
            DosUti24UpdateDosUti2412(FieldCount);
            PFields46(FieldPtr16)^.v := 0;
            FieldValue17 := 10;
          end;
      end;
    end;
    case FieldValue17 of
      5, 9, 4, 6, 7:
        begin
          GetPacket := 0;
        end;
      0, 1, 2, 8, 3:
        begin
          GetPacket := 1;
        end;
      10:
        begin
          GetPacket := 2;
        end;
    end;
    FieldWord25 := AsynPro9GetAsynPro95;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser23(Arg: Pointer);
var
  Value9: Byte;
begin
  with PFields49(Arg)^ do
  begin
    with PFields63(FieldPtr)^ do
    begin
      ClosUserUpdateClosUser22(Arg);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        Value9 := GetPacket(Arg);
        if Value9 = 1 then
        begin
          FieldData26(Longint(Arg));
        end;
      until Value9 = 2;
    end;
  end;
end;

{$F+}
procedure ClosUserUpdateClosUser24(Arg2: Word; Arg: Word);
begin
end;

end.
