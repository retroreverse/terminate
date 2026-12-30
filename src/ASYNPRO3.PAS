{ Async Professional protocol. }
{$G+,A-}
unit AsynPro3;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPro6, DosUti24, AsynPro7, AsynPr11, StriHelp;
type
  PLongint = ^Longint;
  TItems = array[0..32499] of Word;
  TView = record case Byte of 0: (Filler: array[1..8] of Byte; FieldWord: Word);
    1: (Filler2: array[1..93] of Byte; FieldValue: Byte) end;
  PFields = ^TView;
  TView2 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..9] of Byte; FieldPtr2: Pointer);
    3: (Filler4: array[1..17] of Byte; FieldValue3: Byte);
    4: (Filler5: array[1..22] of Byte; FieldValue4: Byte);
    5: (Filler6: array[1..23] of Byte; FieldWord2: Word);
    6: (Filler7: array[1..29] of Byte; FieldWord3: Word);
    7: (Filler8: array[1..366] of Byte; FieldWord4: Word);
    8: (Filler9: array[1..368] of Byte; FieldWord5: Word);
    9: (Filler10: array[1..393] of Byte; FieldPtr3: Pointer);
    10: (Filler11: array[1..401] of Byte; FieldPtr4: Pointer);
    11: (Filler12: array[1..549] of Byte; FieldPtr5: Pointer);
    12: (Filler13: array[1..559] of Byte; FieldValue5: Byte) end;
  PFields2 = ^TView2;
  TView3 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..5] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..6] of Byte; FieldPtr7: Pointer);
    4: (Filler5: array[1..10] of Byte; FieldValue8: Byte);
    5: (Filler6: array[1..43] of Byte; FieldValue9: Byte);
    6: (Filler7: array[1..45] of Byte; FieldValue10: Byte);
    7: (Filler8: array[1..46] of Byte; FieldValue11: Byte);
    8: (Filler9: array[1..47] of Byte; FieldWord6: Word);
    9: (Filler10: array[1..49] of Byte; FieldValue12: Byte);
    10: (Filler11: array[1..51] of Byte; FieldValue13: Byte);
    11: (Filler12: array[1..66] of Byte; FieldValue14: Byte);
    12: (Filler13: array[1..68] of Byte; FieldValue15: Byte);
    13: (Filler14: array[1..86] of Byte; FieldValue16: Byte);
    14: (Filler15: array[1..86] of Byte; FieldData: Shortint);
    15: (Filler16: array[1..87] of Byte; FieldValue17: Byte);
    16: (Filler17: array[1..88] of Byte; FieldWord7: Word);
    17: (Filler18: array[1..90] of Byte; FieldValue18: Byte);
    18: (Filler19: array[1..96] of Byte; FieldValue19: Byte) end;
  PFields3 = ^TView3;
  TView4 = record case Byte of 0: (Filler: array[1..86] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..90] of Byte; FieldValue18: Byte);
    2: (Filler3: array[1..96] of Byte; FieldValue19: Byte) end;
  PFields4 = ^TView4;
  PByte = ^Byte;
  TView5 = record case Byte of 0: (Filler: array[1..43] of Byte; FieldValue9: Byte);
    1: (Filler2: array[1..45] of Byte; FieldValue10: Byte) end;
  PFields5 = ^TView5;
  TFields = record x: array[1..46] of Byte; v: Byte end;
  PFields6 = ^TFields;
  TView6 = record case Byte of 0: (Filler: array[1..29] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..33] of Byte; FieldWord8: Word) end;
  PFields7 = ^TView6;
  TView7 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..86] of Byte; FieldValue16: Byte) end;
  PFields8 = ^TView7;
  TView8 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldCount: Longint);
    1: (Filler2: array[1..18] of Byte; FieldWord9: Word) end;
  PFields9 = ^TView8;
  TView9 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte) end;
  PFields10 = ^TView9;
  TItems2 = array[0..64982] of Byte;
  TView10 = record case Byte of 0: (Filler: array[1..17] of Byte; FieldData2: TItems2);
    1: (Filler2: array[1..18] of Byte; FieldValue20: Byte);
    2: (Filler3: array[1..18] of Byte; FieldCount: Longint);
    3: (Filler4: array[1..19] of Byte; FieldValue21: Byte) end;
  PFields11 = ^TView10;
  TView11 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldCount: Longint) end;
  PFields12 = ^TView11;
  PPointer = ^Pointer;
  TView12 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..29] of Byte; FieldWord3: Word);
    3: (Filler4: array[1..342] of Byte; FieldCount3: Longint);
    4: (Filler5: array[1..366] of Byte; FieldWord4: Word) end;
  PFields13 = ^TView12;
  TView13 = record case Byte of 0: (FieldPtr6: Pointer) end;
  PFields14 = ^TView13;
  TView14 = record case Byte of 0: (FieldCount2: Longint) end;
  PFields15 = ^TView14;
  TFields2 = record x: array[1..121] of Byte; v: TCallBack34 end;
  PFields16 = ^TFields2;
  TView15 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..75] of Byte; FieldValue22: Byte) end;
  PFields17 = ^TView15;
  TItems3 = array[0..64990] of Byte;
  TView16 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..9] of Byte; FieldData3: TItems3) end;
  PFields18 = ^TView16;
  TItems4 = array[0..64999] of Byte;
  TView17 = record case Byte of 0: (FieldCount4: Longint) end;
  PFields19 = ^TView17;
  TItems5 = array[0..64894] of Byte;
  TView18 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..18] of Byte; FieldPtr8: Pointer);
    3: (Filler4: array[1..18] of Byte; FieldWord9: Word) end;
  PFields20 = ^TView18;
  TView19 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..50] of Byte; FieldValue23: Byte);
    3: (Filler4: array[1..105] of Byte; FieldData4: TItems5) end;
  PFields21 = ^TView19;
  TView20 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..68] of Byte; FieldValue15: Byte);
    2: (Filler3: array[1..69] of Byte; FieldValue24: Byte);
    3: (Filler4: array[1..75] of Byte; FieldValue22: Byte) end;
  PFields22 = ^TView20;
  TView21 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..66] of Byte; FieldValue14: Byte);
    2: (Filler3: array[1..67] of Byte; FieldValue25: Byte) end;
  PFields23 = ^TView21;
  TItems6 = array[0..64899] of Byte;
  TView22 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..18] of Byte; FieldPtr8: Pointer);
    2: (Filler3: array[1..348] of Byte; FieldWord10: Word) end;
  PFields24 = ^TView22;
  TView23 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..53] of Byte; FieldValue26: Byte);
    3: (Filler4: array[1..66] of Byte; FieldValue14: Byte);
    4: (Filler5: array[1..71] of Byte; FieldValue27: Byte);
    5: (Filler6: array[1..71] of Byte; FieldData5: Shortint);
    6: (Filler7: array[1..100] of Byte; FieldData6: TItems6);
    7: (Filler8: array[1..104] of Byte; FieldValue28: Byte) end;
  PFields25 = ^TView23;
  TView24 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..18] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..18] of Byte; FieldPtr8: Pointer);
    3: (Filler4: array[1..348] of Byte; FieldWord10: Word) end;
  PFields26 = ^TView24;
  TView25 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..53] of Byte; FieldValue26: Byte);
    3: (Filler4: array[1..68] of Byte; FieldValue15: Byte);
    4: (Filler5: array[1..69] of Byte; FieldValue24: Byte);
    5: (Filler6: array[1..72] of Byte; FieldValue29: Byte);
    6: (Filler7: array[1..72] of Byte; FieldData7: Shortint);
    7: (Filler8: array[1..100] of Byte; FieldData6: TItems6);
    8: (Filler9: array[1..104] of Byte; FieldValue28: Byte) end;
  PFields27 = ^TView25;
  TView26 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldCount5: Longint);
    2: (Filler3: array[1..50] of Byte; FieldValue23: Byte);
    3: (Filler4: array[1..53] of Byte; FieldValue26: Byte);
    4: (Filler5: array[1..66] of Byte; FieldValue14: Byte);
    5: (Filler6: array[1..68] of Byte; FieldValue15: Byte);
    6: (Filler7: array[1..71] of Byte; FieldValue27: Byte);
    7: (Filler8: array[1..72] of Byte; FieldValue29: Byte);
    8: (Filler9: array[1..100] of Byte; FieldCount6: Longint);
    9: (Filler10: array[1..104] of Byte; FieldValue28: Byte) end;
  PFields28 = ^TView26;
  TItems7 = array[1..65000] of Byte;
  TView27 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..18] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..18] of Byte; FieldPtr8: Pointer);
    3: (Filler4: array[1..29] of Byte; FieldWord3: Word);
    4: (Filler5: array[1..346] of Byte; FieldWord11: Word);
    5: (Filler6: array[1..348] of Byte; FieldWord10: Word) end;
  PFields29 = ^TView27;
  TView28 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..68] of Byte; FieldValue15: Byte);
    3: (Filler4: array[1..69] of Byte; FieldValue24: Byte);
    4: (Filler5: array[1..73] of Byte; FieldValue30: Byte);
    5: (Filler6: array[1..78] of Byte; FieldValue31: Byte);
    6: (Filler7: array[1..79] of Byte; FieldWord12: Word);
    7: (Filler8: array[1..94] of Byte; FieldWord13: Word) end;
  PFields30 = ^TView28;
  PFields31 = ^TItems7;
  TView29 = record case Byte of 0: (Filler: array[1..5] of Byte; FieldCount7: Longint);
    1: (Filler2: array[1..5] of Byte; FieldPtr9: Pointer);
    2: (Filler3: array[1..9] of Byte; FieldCount8: Longint);
    3: (Filler4: array[1..33] of Byte; FieldWord8: Word);
    4: (Filler5: array[1..42] of Byte; FieldText: String);
    5: (Filler6: array[1..42] of Byte; FieldData8: TStr79);
    6: (Filler7: array[1..258] of Byte; FieldText2: String);
    7: (Filler8: array[1..338] of Byte; FieldCount9: Longint);
    8: (Filler9: array[1..342] of Byte; FieldPtr10: Pointer) end;
  PFields32 = ^TView29;
  TView30 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..90] of Byte; FieldPtr11: Pointer) end;
  PFields33 = ^TView30;
  TView31 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..5] of Byte; FieldCount7: Longint);
    2: (Filler3: array[1..9] of Byte; FieldCount8: Longint);
    3: (Filler4: array[1..38] of Byte; FieldCount10: Longint);
    4: (Filler5: array[1..38] of Byte; FieldPtr12: Pointer);
    5: (Filler6: array[1..42] of Byte; FieldText: String);
    6: (Filler7: array[1..405] of Byte; FieldData9: TFile);
    7: (Filler8: array[1..537] of Byte; FieldCount11: Longint);
    8: (Filler9: array[1..541] of Byte; FieldCount12: Longint);
    9: (Filler10: array[1..545] of Byte; FieldCount13: Longint);
    10: (Filler11: array[1..549] of Byte; FieldCount14: Longint);
    11: (Filler12: array[1..559] of Byte; FieldValue5: Byte);
    12: (Filler13: array[1..560] of Byte; FieldValue32: Byte) end;
  PFields34 = ^TView31;
  TView32 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..42] of Byte; FieldValue33: Byte);
    2: (Filler3: array[1..43] of Byte; FieldValue9: Byte);
    3: (Filler4: array[1..46] of Byte; FieldValue11: Byte) end;
  TView33 = record case Byte of 0: (FieldCount4: Longint);
    1: (Filler2: array[1..9] of Byte; FieldCount15: Longint);
    2: (Filler3: array[1..405] of Byte; FieldData10: TFile);
    3: (Filler4: array[1..533] of Byte; FieldPtr13: Pointer);
    4: (Filler5: array[1..537] of Byte; FieldCount16: Longint);
    5: (Filler6: array[1..549] of Byte; FieldCount17: Longint);
    6: (Filler7: array[1..559] of Byte; FieldValue34: Byte) end;
  PFields35 = ^TView33;
  TView34 = record case Byte of 0: (Filler: array[1..338] of Byte; FieldCount9: Longint);
    1: (Filler2: array[1..342] of Byte; FieldCount3: Longint);
    2: (Filler3: array[1..350] of Byte; FieldData11: TByteArray8);
    3: (Filler4: array[1..358] of Byte; FieldCount18: Longint);
    4: (Filler5: array[1..397] of Byte; FieldData12: TCallBack59);
    5: (Filler6: array[1..549] of Byte; FieldCount14: Longint) end;
  PFields36 = ^TView34;
  TView35 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..76] of Byte; FieldWord14: Word);
    2: (Filler3: array[1..90] of Byte; FieldPtr11: Pointer);
    3: (Filler4: array[1..94] of Byte; FieldWord13: Word) end;
  PFields37 = ^TView35;
  TFields3 = record x: array[1..107] of Byte; v: Byte end;
  PFields38 = ^TFields3;
  TView36 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..37] of Byte; FieldValue35: Byte);
    3: (Filler4: array[1..370] of Byte; FieldValue36: Byte);
    4: (Filler5: array[1..379] of Byte; FieldWord15: Word) end;
  PFields39 = ^TView36;
  TView37 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..52] of Byte; FieldValue37: Byte);
    2: (Filler3: array[1..53] of Byte; FieldValue26: Byte);
    3: (Filler4: array[1..70] of Byte; FieldValue38: Byte);
    4: (Filler5: array[1..76] of Byte; FieldWord14: Word) end;
  PFields40 = ^TView37;
  TFields4 = record x: array[1..37] of Byte; v: Byte end;
  PFields41 = ^TFields4;
  TView38 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..5] of Byte; FieldCount7: Longint);
    3: (Filler4: array[1..23] of Byte; FieldWord2: Word);
    4: (Filler5: array[1..25] of Byte; FieldWord16: Word);
    5: (Filler6: array[1..35] of Byte; FieldWord17: Word);
    6: (Filler7: array[1..326] of Byte; FieldData13: TCallBack52);
    7: (Filler8: array[1..330] of Byte; FieldData14: TCallBack54);
    8: (Filler9: array[1..338] of Byte; FieldCount9: Longint);
    9: (Filler10: array[1..342] of Byte; FieldCount3: Longint);
    10: (Filler11: array[1..346] of Byte; FieldWord11: Word);
    11: (Filler12: array[1..348] of Byte; FieldWord10: Word);
    12: (Filler13: array[1..350] of Byte; FieldValue39: Byte);
    13: (Filler14: array[1..350] of Byte; FieldData11: TByteArray8);
    14: (Filler15: array[1..358] of Byte; FieldCount18: Longint);
    15: (Filler16: array[1..370] of Byte; FieldValue36: Byte);
    16: (Filler17: array[1..370] of Byte; FieldData15: TByteArray8);
    17: (Filler18: array[1..378] of Byte; FieldValue40: Byte);
    18: (Filler19: array[1..379] of Byte; FieldWord15: Word);
    19: (Filler20: array[1..393] of Byte; FieldData16: TCallBack55);
    20: (Filler21: array[1..401] of Byte; FieldData17: TCallBack60);
    21: (Filler22: array[1..549] of Byte; FieldCount14: Longint);
    22: (Filler23: array[1..559] of Byte; FieldValue5: Byte) end;
  PFields42 = ^TView38;
  TView39 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldCount5: Longint);
    2: (Filler3: array[1..10] of Byte; FieldValue8: Byte);
    3: (Filler4: array[1..42] of Byte; FieldValue33: Byte);
    4: (Filler5: array[1..43] of Byte; FieldValue9: Byte);
    5: (Filler6: array[1..44] of Byte; FieldValue41: Byte);
    6: (Filler7: array[1..45] of Byte; FieldValue10: Byte);
    7: (Filler8: array[1..47] of Byte; FieldWord6: Word);
    8: (Filler9: array[1..49] of Byte; FieldValue12: Byte);
    9: (Filler10: array[1..51] of Byte; FieldFlag: Boolean);
    10: (Filler11: array[1..52] of Byte; FieldValue37: Byte);
    11: (Filler12: array[1..53] of Byte; FieldValue26: Byte);
    12: (Filler13: array[1..54] of Byte; FieldValue42: Byte);
    13: (Filler14: array[1..54] of Byte; FieldData18: TByteArray8);
    14: (Filler15: array[1..70] of Byte; FieldValue38: Byte);
    15: (Filler16: array[1..73] of Byte; FieldValue30: Byte);
    16: (Filler17: array[1..75] of Byte; FieldValue22: Byte);
    17: (Filler18: array[1..76] of Byte; FieldWord14: Word);
    18: (Filler19: array[1..81] of Byte; FieldValue43: Byte);
    19: (Filler20: array[1..82] of Byte; FieldValue44: Byte);
    20: (Filler21: array[1..90] of Byte; FieldPtr11: Pointer);
    21: (Filler22: array[1..94] of Byte; FieldWord13: Word);
    22: (Filler23: array[1..101] of Byte; FieldValue45: Byte);
    23: (Filler24: array[1..102] of Byte; FieldValue46: Byte);
    24: (Filler25: array[1..103] of Byte; FieldValue47: Byte);
    25: (Filler26: array[1..104] of Byte; FieldValue28: Byte);
    26: (Filler27: array[1..105] of Byte; FieldCount19: Longint);
    27: (Filler28: array[1..105] of Byte; FieldPtr14: Pointer);
    28: (Filler29: array[1..108] of Byte; FieldValue48: Byte) end;
  PFields43 = ^TView39;
  TView40 = record case Byte of 0: (Filler: array[1..334] of Byte; FieldData19: TCallBack58) end;
  PFields44 = ^TView40;
  TView41 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..51] of Byte; FieldValue13: Byte);
    2: (Filler3: array[1..111] of Byte; FieldValue49: Byte) end;
  PFields45 = ^TView41;
  TView42 = record case Byte of 0: (FieldCount2: Longint);
    1: (Filler2: array[1..18] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..18] of Byte; FieldPtr8: Pointer) end;
  PFields46 = ^TView42;
  TView43 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..5] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..50] of Byte; FieldValue23: Byte);
    4: (Filler5: array[1..105] of Byte; FieldData4: TItems5) end;
  PFields47 = ^TView43;
  TView44 = record case Byte of 0: (Filler: Byte) end;
  PFields48 = ^TView44;
  TView45 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldCount: Longint);
    1: (Filler2: array[1..18] of Byte; FieldPtr8: Pointer) end;
  PFields49 = ^TView45;
  TView46 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..5] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..62] of Byte; FieldWord18: Word);
    4: (Filler5: array[1..96] of Byte; FieldPtr15: Pointer) end;
  PFields50 = ^TView46;
  TFields5 = record x: array[1..1] of Byte; v: Byte end;
  TView47 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..338] of Byte; FieldCount9: Longint);
    3: (Filler4: array[1..342] of Byte; FieldCount3: Longint);
    4: (Filler5: array[1..378] of Byte; FieldValue40: Byte);
    5: (Filler6: array[1..549] of Byte; FieldCount14: Longint) end;
  PFields51 = ^TView47;
  TView48 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..62] of Byte; FieldWord18: Word);
    2: (Filler3: array[1..65] of Byte; FieldValue50: Byte);
    3: (Filler4: array[1..94] of Byte; FieldWord13: Word);
    4: (Filler5: array[1..96] of Byte; FieldPtr15: Pointer) end;
  PFields52 = ^TView48;
  TView49 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldValue4: Byte) end;
  PFields53 = ^TView49;
  TView50 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..5] of Byte; FieldFlag2: Boolean);
    2: (Filler3: array[1..5] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..51] of Byte; FieldFlag: Boolean);
    4: (Filler5: array[1..100] of Byte; FieldValue51: Byte);
    5: (Filler6: array[1..101] of Byte; FieldValue45: Byte);
    6: (Filler7: array[1..103] of Byte; FieldValue47: Byte);
    7: (Filler8: array[1..109] of Byte; FieldWord19: Word) end;
  PFields54 = ^TView50;
  TView51 = record case Byte of 0: (Filler: array[1..5] of Byte; FieldCount7: Longint);
    1: (Filler2: array[1..9] of Byte; FieldCount8: Longint);
    2: (Filler3: array[1..33] of Byte; FieldWord8: Word);
    3: (Filler4: array[1..42] of Byte; FieldText: String);
    4: (Filler5: array[1..42] of Byte; FieldData8: TStr79);
    5: (Filler6: array[1..338] of Byte; FieldCount9: Longint);
    6: (Filler7: array[1..342] of Byte; FieldPtr10: Pointer);
    7: (Filler8: array[1..378] of Byte; FieldValue40: Byte) end;
  PFields55 = ^TView51;
  TView52 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..90] of Byte; FieldPtr11: Pointer);
    2: (Filler3: array[1..94] of Byte; FieldWord13: Word) end;
  PFields56 = ^TView52;
  TView53 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..249] of Byte; FieldValue52: Byte);
    2: (Filler3: array[1..254] of Byte; FieldWord20: Word);
    3: (Filler4: array[1..370] of Byte; FieldValue36: Byte);
    4: (Filler5: array[1..378] of Byte; FieldValue40: Byte);
    5: (Filler6: array[1..379] of Byte; FieldWord15: Word) end;
  PFields57 = ^TView53;
  TView54 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..52] of Byte; FieldValue37: Byte);
    2: (Filler3: array[1..53] of Byte; FieldValue26: Byte);
    3: (Filler4: array[1..74] of Byte; FieldValue53: Byte);
    4: (Filler5: array[1..76] of Byte; FieldWord14: Word);
    5: (Filler6: array[1..85] of Byte; FieldValue54: Byte) end;
  PFields58 = ^TView54;
  TView55 = record case Byte of 0: (FieldCount2: Longint);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..5] of Byte; FieldCount7: Longint);
    3: (Filler4: array[1..23] of Byte; FieldWord2: Word);
    4: (Filler5: array[1..25] of Byte; FieldWord16: Word);
    5: (Filler6: array[1..29] of Byte; FieldWord3: Word);
    6: (Filler7: array[1..35] of Byte; FieldWord17: Word);
    7: (Filler8: array[1..38] of Byte; FieldCount10: Longint);
    8: (Filler9: array[1..42] of Byte; FieldValue55: Byte);
    9: (Filler10: array[1..42] of Byte; FieldText: String);
    10: (Filler11: array[1..42] of Byte; FieldData8: TStr79);
    11: (Filler12: array[1..122] of Byte; FieldData20: TCallBack61);
    12: (Filler13: array[1..326] of Byte; FieldData13: TCallBack52);
    13: (Filler14: array[1..338] of Byte; FieldCount9: Longint);
    14: (Filler15: array[1..338] of Byte; FieldPtr16: Pointer);
    15: (Filler16: array[1..342] of Byte; FieldCount3: Longint);
    16: (Filler17: array[1..342] of Byte; FieldPtr10: Pointer);
    17: (Filler18: array[1..346] of Byte; FieldWord11: Word);
    18: (Filler19: array[1..348] of Byte; FieldWord10: Word);
    19: (Filler20: array[1..350] of Byte; FieldValue39: Byte);
    20: (Filler21: array[1..350] of Byte; FieldData11: TByteArray8);
    21: (Filler22: array[1..358] of Byte; FieldCount18: Longint);
    22: (Filler23: array[1..370] of Byte; FieldValue36: Byte);
    23: (Filler24: array[1..370] of Byte; FieldData15: TByteArray8);
    24: (Filler25: array[1..378] of Byte; FieldValue40: Byte);
    25: (Filler26: array[1..379] of Byte; FieldWord15: Word);
    26: (Filler27: array[1..381] of Byte; FieldData21: TCallBack53);
    27: (Filler28: array[1..385] of Byte; FieldData22: TCallBack56);
    28: (Filler29: array[1..549] of Byte; FieldCount14: Longint) end;
  PFields59 = ^TView55;
  TView56 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..10] of Byte; FieldValue8: Byte);
    2: (Filler3: array[1..43] of Byte; FieldValue9: Byte);
    3: (Filler4: array[1..46] of Byte; FieldValue11: Byte);
    4: (Filler5: array[1..47] of Byte; FieldWord6: Word);
    5: (Filler6: array[1..52] of Byte; FieldValue37: Byte);
    6: (Filler7: array[1..53] of Byte; FieldValue26: Byte);
    7: (Filler8: array[1..54] of Byte; FieldValue42: Byte);
    8: (Filler9: array[1..54] of Byte; FieldData18: TByteArray8);
    9: (Filler10: array[1..62] of Byte; FieldWord18: Word);
    10: (Filler11: array[1..64] of Byte; FieldValue56: Byte);
    11: (Filler12: array[1..65] of Byte; FieldValue50: Byte);
    12: (Filler13: array[1..74] of Byte; FieldValue53: Byte);
    13: (Filler14: array[1..75] of Byte; FieldValue22: Byte);
    14: (Filler15: array[1..76] of Byte; FieldWord14: Word);
    15: (Filler16: array[1..83] of Byte; FieldWord21: Word);
    16: (Filler17: array[1..85] of Byte; FieldValue54: Byte);
    17: (Filler18: array[1..86] of Byte; FieldData: Shortint);
    18: (Filler19: array[1..87] of Byte; FieldValue17: Byte);
    19: (Filler20: array[1..88] of Byte; FieldWord7: Word);
    20: (Filler21: array[1..90] of Byte; FieldPtr11: Pointer);
    21: (Filler22: array[1..94] of Byte; FieldValue57: Byte);
    22: (Filler23: array[1..94] of Byte; FieldWord13: Word);
    23: (Filler24: array[1..100] of Byte; FieldCount6: Longint);
    24: (Filler25: array[1..104] of Byte; FieldValue28: Byte);
    25: (Filler26: array[1..105] of Byte; FieldCount19: Longint);
    26: (Filler27: array[1..105] of Byte; FieldPtr14: Pointer);
    27: (Filler28: array[1..107] of Byte; FieldValue58: Byte);
    28: (Filler29: array[1..108] of Byte; FieldValue48: Byte);
    29: (Filler30: array[1..109] of Byte; FieldWord19: Word) end;
  PFields60 = ^TView56;
  TView57 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..334] of Byte; FieldData19: TCallBack58) end;
  PFields61 = ^TView57;
  TView58 = record case Byte of 0: (FieldPtr6: Pointer);
    1: (Filler2: array[1..52] of Byte; FieldValue37: Byte) end;
  PFields62 = ^TView58;
var
  ClosArea60Word: Word absolute ClosArea60;
  AsynArea33Ptr: Pointer absolute AsynArea33;
  AsynArea36Value: Byte absolute AsynArea36;
  DownArea52View: TCallBack8 absolute DownArea52;
  ZmodemHexView: TCharArray16 absolute ZmodemHex;
  FileArea42Value: Byte absolute FileArea42;
  ZmodemReceiveValue: Byte absolute ZmodemReceive;
  SpeakerHzValue: Byte absolute SpeakerHz;
  ZmodemWindowsView: TItems absolute ZmodemWindows;
  ZmodemBlocksView: TItems absolute ZmodemBlocks;
  AsynArea42View2: TItems4 absolute ZmodemHex;
procedure UpdateAsynPro3(var Arg; Arg2: Longint);
procedure ClearAsynPro3(var Arg3; Arg4: Longint; Arg2: Word);
procedure AsynPro3UpdateAsynPro3(var Arg2);
procedure AsynPro3UpdateAsynPro32(Arg3: Pointer; Arg: Byte; Arg4: Byte; Arg2: Byte);
procedure AsynPro3UpdateAsynPro33(Arg4: Pointer; Arg2: Byte);
procedure AsynPro3UpdateAsynPro34(Arg4: Pointer; Arg2: Byte);
procedure AsynPro3UpdateAsynPro35(Arg4: Pointer; Arg2: Byte);
procedure AsynPro3UpdateAsynPro36(Arg2: Pointer);
function GetAsynPro3(Arg2: Pointer): Byte;
procedure AsynPro3UpdateAsynPro37(Arg2: Pointer);
procedure AsynPro3UpdateAsynPro38(Arg2: Pointer);
function AsynPro3GetAsynPro3(Arg2: Pointer): Byte;
procedure AsynPro3UpdateAsynPro39(Arg: Pointer; var Arg2);
procedure AsynPro3UpdateAsynPro310(Arg2: Pointer);
procedure AsynPro3UpdateAsynPro311(Arg4: Pointer; Arg2: Byte);
procedure AsynPro3UpdateAsynPro312(Arg4: Pointer; Arg2: Byte);
procedure AsynPro3UpdateAsynPro313(Arg: Pointer; var Arg2);
procedure AsynPro3UpdateAsynPro314(Arg: Pointer; var Arg2);
function AsynPro3GetAsynPro33(Arg2: Pointer): Byte;
function AsynPro3GetAsynPro34(Arg4: Pointer; Arg2: Byte): Byte;
procedure AsynPro3UpdateAsynPro315(Arg2: Pointer);
function AsynPro3GetAsynPro35(Arg5: Pointer; var Arg6; var Arg; var Arg2): Byte;
procedure AsynPro3UpdateAsynPro316(Arg2: Pointer);
procedure AsynPro3SetReset(var Arg2);
procedure AsynPro3WriteClose(var Arg2);
procedure AsynPro3UpdateAsynPro317(Arg2: Pointer);
procedure AsynPro3UpdateAsynPro318(Arg2: Pointer);
function AsynPro3WriteFile(Arg2: Pointer): Byte;
procedure AsynPro3UpdateAsynPro319(Arg2: Pointer);
procedure AsynPro3UpdateAsynPro320(Arg4: Pointer; Arg2: Byte);
procedure AsynPro3UpdateAsynPro321(Arg4: Pointer; Arg2: Byte);
function AsynPro3GetAsynPro36(Arg4: Pointer; Arg2: Byte): TStr2;
procedure AsynPro3UpdateAsynPro322(Arg3: Pointer; var Arg4; Arg2: Word);
procedure AsynPro3UpdateAsynPro323(Arg2: Pointer);
procedure AsynPro3UpdateAsynPro324(Arg2: Pointer);
procedure AsynPro3ClearAsynPro3(Arg2: Pointer);
procedure AsynPro3UpdateAsynPro325(Arg2: Pointer);
function AsynPro3WriteTransmit(Arg2: Pointer): Byte;
procedure AsynPro3UpdateAsynPro326(Arg2: Pointer);
implementation

{$F+}
procedure UpdateAsynPro3(var Arg; Arg2: Longint);
begin
  ClearAsynPro3(Byte(Arg), Arg2, ClosArea60Word);
end;

{$F+}
procedure ClearAsynPro3(var Arg3; Arg4: Longint; Arg2: Word);
var
  Value: Longint;
  Value2: Byte absolute Value;
begin
  UpdateAsynPro9(0);
  AsynArea32 := 0;
  AsynArea33Ptr := nil;
  UpdateAsynPro6(Value2, Arg4, Arg2);
  if AsynPro9GetAsynPro95 = 0 then
  begin
    if GetAsynPr11(Byte(Arg3), 112) = 0 then
    begin
      FaxCArea27(Arg4, 8);
      AsynPro6UpdateAsynPro6(Value2);
    end
    else
    begin
      PLongint(Pointer(Arg3))^ := Value;
      with PFields3(Pointer(Arg3))^ do
      begin
        with PFields2(FieldPtr6)^ do
        begin
          FieldValue16 := FlagIsSet(Arg2, 32768);                     { Test the selected bits. }
          with PFields(FieldPtr)^ do
          begin
            if (FieldValue <> 0) and (ZmodemWindowsView[FieldData] + 30 > FieldWord) then
            begin
              UpdateAsynPro9(19936);
              UpdateAsynPr11(Byte(Arg3), 112);
              AsynPro6UpdateAsynPro6(Value2);
            end
            else if (GetAsynPr11(FieldValue18, ZmodemBlocksView[FieldData]) = 0) or (GetAsynPr11(FieldValue19,
ZmodemWindowsView[FieldData]) = 0) then
            begin
              UpdateAsynPr11(FieldValue18, ZmodemBlocksView[FieldData]);
              UpdateAsynPr11(FieldValue19, ZmodemWindowsView[FieldData]);
              UpdateAsynPr11(Byte(Arg3), 112);
              AsynPro6UpdateAsynPro6(Value2);
              FaxCArea27(Arg4, 8);
            end
            else
            begin
              FieldValue2 := 6;
              FieldValue3 := 1;
              FieldPtr5 := nil;
              FieldPtr7 := nil;
              if FileArea40 <> 0 then
              begin
                FieldValue4 := 4;
                FieldValue6 := 1;
                FieldValue7 := 1;
              end
              else
              begin
                FieldValue4 := 3;
                FieldValue6 := 0;
                FieldValue7 := 0;
              end;
              FieldPtr2 := nil;
              FieldValue11 := 0;
              FieldValue16 := 0;
              FieldWord3 := ZmodemBlocksView[FieldData];
              FillChar(FieldValue8, 32, 0);                           { Initialise the work area. }
              FieldValue9 := 5;
              FieldValue10 := 0;
              FieldValue5 := 0;
              FieldWord4 := AsynArea39;
              FieldWord5 := AsynArea38;
              FieldWord2 := 2184;
              FieldPtr3 := @AsynPro3SetReset;
              FieldPtr4 := @AsynPro3WriteClose;
              FieldValue17 := 0;
              FieldWord7 := 0;
              FieldValue15 := 0;
              FieldValue14 := 0;
              FieldWord6 := AsynArea35;
              FieldValue12 := AsynArea36Value;
              FieldValue13 := 0;
            end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro3(var Arg2);
begin
  with PFields4(Pointer(Arg2))^ do
  begin
    UpdateAsynPr11(FieldValue18, ZmodemBlocksView[FieldData]);
    UpdateAsynPr11(FieldValue19, ZmodemWindowsView[FieldData]);
  end;
  AsynPro6UpdateAsynPro6(PByte(Pointer(Arg2))^);
  UpdateAsynPr11(Byte(Arg2), 112);
end;

{$F+}
procedure AsynPro3UpdateAsynPro32(Arg3: Pointer; Arg: Byte; Arg4: Byte; Arg2: Byte);
var
  Value3: Byte;
begin
  with PFields5(Arg3)^ do
  begin
    FieldValue10 := Arg;
    if Arg4 <> 0 then
    begin
      Value3 := 128;
    end
    else
    begin
      Value3 := 0;
    end;
    FieldValue9 := Arg2 and 7 or Value3;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro33(Arg4: Pointer; Arg2: Byte);
begin
  PFields6(Arg4)^.v := Arg2;
end;

{$F+}
procedure AsynPro3UpdateAsynPro34(Arg4: Pointer; Arg2: Byte);
var
  Temp: Shortint absolute Arg2;
begin
  with PFields8(Arg4)^ do
  begin
    with PFields7(FieldPtr6)^ do
    begin
      if FlagIsSet(FieldWord8, 32768) <> 0 then                       { Test the selected bits. }
      begin
        FieldValue16 := Arg2;
        FieldWord3 := ZmodemBlocksView[Temp];
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro35(Arg4: Pointer; Arg2: Byte);
begin
  with PFields10(Arg4)^ do
  begin
    with PFields9(FieldPtr6)^ do
    begin
      if FieldValue6 <> 0 then
      begin
        FieldCount := UpdateCrc32(Arg2, FieldCount);
      end
      else
      begin
        FieldCount := AsynPro9GetAsynPro92(Arg2, FieldWord9);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro36(Arg2: Pointer);
var
  Value3: Byte;
begin
  with PFields10(Arg2)^ do
  begin
    with PFields11(FieldPtr6)^ do
    begin
      if FieldValue6 <> 0 then
      begin
        FieldCount := not FieldCount;
        for Value3 := 1 to 4 do
        begin
          AsynPro3UpdateAsynPro320(Arg2, FieldData2[Value3]);
        end;
      end
      else
      begin
        AsynPro3UpdateAsynPro35(Arg2, 0);
        AsynPro3UpdateAsynPro35(Arg2, 0);
        AsynPro3UpdateAsynPro320(Arg2, FieldValue21);
        AsynPro3UpdateAsynPro320(Arg2, FieldValue20);
      end;
    end;
  end;
end;

{$F+}
function GetAsynPro3(Arg2: Pointer): Byte;
var
  Temp2: TByteArray2;
begin
  with PFields10(Arg2)^ do
  begin
    with PFields12(FieldPtr6)^ do
    begin
      GetAsynPro3 := 0;
      if FieldValue6 <> 0 then
      begin
        if FieldCount<>-558161693 then
        begin
          Exit;
        end;
      end
      else
      begin
        AsynPro3UpdateAsynPro35(Arg2, 0);
        AsynPro3UpdateAsynPro35(Arg2, 0);
        if FieldCount<>0 then
        begin
          Exit;
        end;
      end;
    end;
  end;
  GetAsynPro3 := 1;
end;

{$F+}
procedure AsynPro3UpdateAsynPro37(Arg2: Pointer);
var
  Num: Word;
  Value: Word;
begin
  with PFields14(Arg2)^ do
  begin
    with PFields13(FieldPtr6)^ do
    begin
      Value := DosUti24GetDosUti242(PLongint(PPointer(Arg2)^)^);
      if Value > FieldWord3 then
      begin
        Num := Value div FieldWord3 * FieldWord4;
        Dec(FieldCount3, Value - Num);
      end;
      DosUti24UpdateDosUti2413(FieldCount2);
      DosUti24UpdateDosUti249(FieldPtr, #24#24#24#24#24#24#24#24#8#8#8#8#8#8#8#8#8#8);
      DosUti24UpdateDosUti2414(FieldPtr, 1);
    end;
  end;
  UpdateAsynPro9(9902);
end;

{$F+}
procedure AsynPro3UpdateAsynPro38(Arg2: Pointer);
var
  Num: TByteArray2;
begin
  with PFields14(Arg2)^ do
  begin
    with PFields15(FieldPtr6)^ do
    begin
      AsynPro3UpdateAsynPro37(Arg2);
      FaxCArea27(FieldCount2, 9902);
    end;
  end;
end;

{$F+}
function AsynPro3GetAsynPro3(Arg2: Pointer): Byte;
var
  Total: TByteArray9;
begin
  if PFields16(PPointer(PPointer(Arg2)^)^)^.v <> 0 then
  begin
    AsynPro3UpdateAsynPro38(Arg2);
    AsynPro3GetAsynPro3 := 1;
  end
  else
  begin
    AsynPro3GetAsynPro3 := 0;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro39(Arg: Pointer; var Arg2);
begin
  with PFields17(Arg)^ do
  begin
    with PFields15(FieldPtr6)^ do
    begin
      repeat
        if ClosArea157(FieldCount2) <> 0 then
        begin
          ClosArea156(FieldCount2, Byte(Arg2));
        end
        else
        begin
          UpdateAsynPro9(2922);
        end;
      until not (Byte(Arg2) in [17, 19]) or (AsynPro9GetAsynPro95 <> 0);
      Byte(Arg2) := Byte(Arg2) and 127;
      if Byte(Arg2) = 24 then
      begin
        Inc(FieldValue22);
        if FieldValue22 >= 5 then
        begin
          FaxCArea27(FieldCount2, 9902);
        end;
      end
      else
      begin
        FieldValue22 := 0;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro310(Arg2: Pointer);
var
  Num: Word;
  Total: TByteArray8;
  vAb: Byte absolute Total;
begin
  with PFields18(Arg2)^ do
  begin
    with PFields15(FieldPtr6)^ do
    begin
      Num := 1;
      while FieldData3[Num] <> 0 do
      begin
        case FieldData3[Num] of
          221:
            begin
              DownArea52View(FieldCount2);
            end;
          222:
            begin
              UpdateAsynPro7(vAb, 18);
              repeat
              until AsynPro7GetAsynPro72(Total) <> 0;
            end;
        else
          FaxCArea26(FieldCount2, FieldData3[Num]);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            Break;
          end;
        end;
        Inc(Num);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro311(Arg4: Pointer; Arg2: Byte);
begin
  with PFields19(PPointer(Arg4)^)^ do
  begin
    FaxCArea26(FieldCount4, AsynArea42View2[Arg2 shr 4]);
    FaxCArea26(FieldCount4, AsynArea42View2[Arg2 and 15]);
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro312(Arg4: Pointer; Arg2: Byte);
var
  Value3: Byte;
  Num: Byte;
  Temp2: Byte;
  Value: Byte;
  Total2: Byte;
  Num2: Word absolute Num;
begin
  with PFields21(Arg4)^ do
  begin
    with PFields20(FieldPtr6)^ do
    begin
      Total2 := FieldValue6;
      FieldValue6 := 0;
      FieldPtr8 := nil;
      DosUti24UpdateDosUti249(FieldPtr, '**'#24'B');
      AsynPro3UpdateAsynPro311(Arg4, Arg2);
      AsynPro3UpdateAsynPro35(Arg4, Arg2);
      for Temp2 := 0 to 3 do
      begin
        AsynPro3UpdateAsynPro311(Arg4, FieldData4[Temp2]);
        AsynPro3UpdateAsynPro35(Arg4, FieldData4[Temp2]);
      end;
      AsynPro3UpdateAsynPro35(Arg4, 0);
      AsynPro3UpdateAsynPro35(Arg4, 0);
      Num2 := FieldWord9;
      AsynPro3UpdateAsynPro311(Arg4, Value3);
      AsynPro3UpdateAsynPro311(Arg4, Num);
      FaxCArea26(FieldCount2, 13);
      Value := 138;
      FaxCArea26(FieldCount2, Value);
      if (Arg2 <> 8) and (Arg2 <> 3) then
      begin
        FaxCArea26(FieldCount2, 17);
      end;
    end;
    FieldValue23 := Arg2;
    FieldValue6 := Total2;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro313(Arg: Pointer; var Arg2);
begin
  with PFields22(Arg)^ do
  begin
    with PFields15(FieldPtr6)^ do
    begin
      FieldValue24 := 0;
      if FieldValue15 <> 0 then
      begin
      end
      else
      begin
        ClosArea156(FieldCount2, Byte(Arg2));
        case Byte(Arg2) of
          17, 19, 145, 147:
            begin
              FieldValue24 := 1;
              Exit;
            end;
          24:
            begin
              Inc(FieldValue22);
              if FieldValue22 > 5 then
              begin
                FaxCArea27(FieldCount2, 9902);
                Exit;
              end;
            end;
        else
          FieldValue22 := 0;
          Exit;
        end;
      end;
      if ClosArea157(FieldCount2) <> 0 then
      begin
        FieldValue15 := 0;
        ClosArea156(FieldCount2, Byte(Arg2));
        if Byte(Arg2) = 24 then
        begin
          Inc(FieldValue22);
          if FieldValue22 = 5 then
          begin
            FaxCArea27(FieldCount2, 9902);
          end;
        end
        else
        begin
          FieldValue22 := 0;
          case Byte(Arg2) of
            104:
              begin
                UpdateAsynPro9(9925);
              end;
            105:
              begin
                UpdateAsynPro9(9928);
              end;
            106:
              begin
                UpdateAsynPro9(9927);
              end;
            107:
              begin
                UpdateAsynPro9(9926);
              end;
            108:
              begin
                Byte(Arg2) := 127;
              end;
            109:
              begin
                Byte(Arg2) := 255;
              end;
          else
            Byte(Arg2) := Byte(Arg2) xor 64;
          end;
        end;
      end
      else
      begin
        FieldValue15 := 1;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro314(Arg: Pointer; var Arg2);
  {$F+}
  function AsynPro3GetAsynPro32: Byte;
  var
    Value4: Byte;
    Value5: Byte;
  begin
    with PFields17(Arg)^ do
    begin
      with PFields15(FieldPtr6)^ do
      begin
        AsynPro3GetAsynPro32 := 0;
        ClosArea156(FieldCount2, Value5);
        if Value5 = 24 then
        begin
          Inc(FieldValue22);
          if FieldValue22 >= 5 then
          begin
            FaxCArea27(FieldCount2, 9902);
            Exit;
          end;
        end
        else
        begin
          FieldValue22 := 0;
        end;
        Value4 := Pos(Chr(Value5), ZmodemHexView);                   { Locate the text in the string. }
        if Value4 <> 0 then
        begin
          Dec(Value4);
        end;
        if Value4 <> 0 then
        begin
          AsynPro3GetAsynPro32 := Value4;
        end
        else
        begin
          AsynPro3GetAsynPro32 := 0;
        end;
      end;
    end;
  end;

begin
  with PFields23(Arg)^ do
  begin
    with PFields15(FieldPtr6)^ do
    begin
      if FieldValue14 <> 0 then
      begin
      end
      else
      begin
        FieldValue25 := AsynPro3GetAsynPro32 shl 4;
      end;
      if ClosArea157(FieldCount2) <> 0 then
      begin
        FieldValue14 := 0;
        FieldValue25 := FieldValue25 + AsynPro3GetAsynPro32;
        Byte(Arg2) := FieldValue25;
      end
      else
      begin
        FieldValue14 := 1;
      end;
    end;
  end;
end;

{$F+}
function AsynPro3GetAsynPro33(Arg2: Pointer): Byte;
var
  Num: Byte;
begin
  with PFields25(Arg2)^ do
  begin
    with PFields24(FieldPtr6)^ do
    begin
      AsynPro3GetAsynPro33 := 0;
      if ClosArea157(FieldCount2) <> 0 then
      begin
        AsynPro3UpdateAsynPro314(Arg2, Num);
        if (FieldValue14 = 0) and (AsynPro9GetAsynPro95 <> 9902) then
        begin
          if FieldValue27 = 0 then
          begin
            FieldPtr8 := nil;
          end;
          FieldValue6 := 0;
          AsynPro3UpdateAsynPro35(Arg2, Num);
          case FieldData5 of
            0:
              begin
                FieldValue28 := Num;
              end;
            1..4:
              begin
                FieldData6[FieldData5 - 1] := Num;
              end;
            5:
              begin
              end;
            6:
              begin
                if GetAsynPro3(Arg2) = 0 then
                begin
                  FaxCArea27(FieldCount2, 19915);
                  Inc(FieldWord10);
                  FieldValue26 := 0;
                end
                else
                begin
                  AsynPro3GetAsynPro33 := 1;
                end;
              end;
          end;
          Inc(FieldValue27);
        end;
      end;
    end;
  end;
end;

{$F+}
function AsynPro3GetAsynPro34(Arg4: Pointer; Arg2: Byte): Byte;
var
  Num: Byte;
begin
  with PFields27(Arg4)^ do
  begin
    with PFields26(FieldPtr6)^ do
    begin
      AsynPro3GetAsynPro34 := 0;
      if ClosArea157(FieldCount2) <> 0 then
      begin
        AsynPro3UpdateAsynPro313(Arg4, Num);
        if (FieldValue15 <> 0) or (FieldValue24 <> 0) then
        begin
          Exit;
        end;
        if AsynPro9GetAsynPro95 <> 9902 then
        begin
          if FieldValue29 = 0 then
          begin
            FieldValue6 := Arg2;
            if FieldValue6 <> 0 then
            begin
              FieldCount := -1;
            end
            else
            begin
              FieldPtr8 := nil;
            end;
          end;
          AsynPro3UpdateAsynPro35(Arg4, Num);
          case FieldData7 of
            0:
              begin
                FieldValue28 := Num;
              end;
            1..4:
              begin
                FieldData6[FieldData7 - 1] := Num;
              end;
            6:
              begin
                if FieldValue6 = 0 then
                begin
                  if GetAsynPro3(Arg4) = 0 then
                  begin
                    FaxCArea27(FieldCount2, 19915);
                    Inc(FieldWord10);
                    FieldValue26 := 0;
                  end
                  else
                  begin
                    AsynPro3GetAsynPro34 := 1;
                  end;
                end;
              end;
            8:
              begin
                if GetAsynPro3(Arg4) = 0 then
                begin
                  FaxCArea27(FieldCount2, 19915);
                  Inc(FieldWord10);
                  FieldValue26 := 0;
                end
                else
                begin
                  AsynPro3GetAsynPro34 := 1;
                end;
              end;
          end;
          Inc(FieldValue29);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro315(Arg2: Pointer);
var
  Value3: Byte;
begin
  with PFields28(Arg2)^ do
  begin
    with PFields15(FieldPtr6)^ do
    begin
      UpdateAsynPro9(9938);
      while ClosArea157(FieldCount2) <> 0 do
      begin
        case FieldValue26 of
          0, 1, 2:
            begin
              AsynPro3UpdateAsynPro39(Arg2, Value3);
              if AsynPro9GetAsynPro95 = 9902 then
              begin
                Break;
              end;
            end;
        end;
        UpdateAsynPro9(9938);
        case FieldValue26 of
          0:
            begin
              if Value3 = 42 then
              begin
                FieldValue26 := 1;
              end;
            end;
          1:
            begin
              case Value3 of
                42:
                  begin
                  end;
                24:
                  begin
                    FieldValue26 := 2;
                  end;
              else
                FieldValue26 := 0;
              end;
            end;
          2:
            begin
              case Value3 of
                65:
                  begin
                    FieldValue26 := 3;
                    FieldValue29 := 0;
                    FieldValue15 := 0;
                    if AsynPro3GetAsynPro34(Arg2, 0) <> 0 then
                    begin
                      FieldValue26 := 6;
                    end;
                  end;
                67:
                  begin
                    FieldValue26 := 4;
                    FieldValue29 := 0;
                    FieldValue15 := 0;
                    if AsynPro3GetAsynPro34(Arg2, 1) <> 0 then
                    begin
                      FieldValue26 := 6;
                    end;
                  end;
                66:
                  begin
                    FieldValue26 := 5;
                    FieldValue27 := 0;
                    FieldValue14 := 0;
                    if AsynPro3GetAsynPro33(Arg2) <> 0 then
                    begin
                      FieldValue26 := 6;
                    end;
                  end;
              else
                FieldValue26 := 0;
              end;
            end;
          3:
            begin
              if AsynPro3GetAsynPro34(Arg2, 0) <> 0 then
              begin
                FieldValue26 := 6;
              end;
            end;
          4:
            begin
              if AsynPro3GetAsynPro34(Arg2, 1) <> 0 then
              begin
                FieldValue26 := 6;
              end;
            end;
          5:
            begin
              if AsynPro3GetAsynPro33(Arg2) <> 0 then
              begin
                FieldValue26 := 6;
              end;
            end;
        end;
        if FieldValue26 = 6 then
        begin
          UpdateAsynPro9(9937);
          case FieldValue23 of
            9, 3, 10, 11:
              begin
                FieldCount5 := FieldCount6;
              end;
          end;
          FieldValue23 := FieldValue28;
          Break;
        end;
        if (AsynPro9GetAsynPro95 <> 0) and (AsynPro9GetAsynPro95 <> 9938) then
        begin
          Break;
        end;
      end;
    end;
  end;
end;

{$F+}
function AsynPro3GetAsynPro35(Arg5: Pointer; var Arg6; var Arg; var Arg2): Byte;
var
  Num: Byte;
begin
  with PFields30(Arg5)^ do
  begin
    with PFields29(FieldPtr6)^ do
    begin
      AsynPro3GetAsynPro35 := 0;
      while ClosArea157(FieldCount2) <> 0 do
      begin
        if (FieldWord13 = 0) and (FieldValue30 = 0) then
        begin
          if FieldValue6 <> 0 then
          begin
            FieldCount := -1;
          end
          else
          begin
            FieldPtr8 := nil;
          end;
        end;
        AsynPro3UpdateAsynPro313(Arg5, Num);
        if (FieldValue15 <> 0) or (FieldValue24 <> 0) then
        begin
          Break;
        end;
        if AsynPro9GetAsynPro95 = 9902 then
        begin
          Break;
        end;
        AsynPro3UpdateAsynPro35(Arg5, Num);
        case FieldValue30 of
          0:
            begin
              case AsynPro9GetAsynPro95 of
                0:
                  begin
                    Inc(FieldWord13);
                    if FieldWord13 > FieldWord3 then
                    begin
                      FaxCArea27(FieldCount2, 19907);
                      Inc(FieldWord10);
                      Inc(FieldWord11);
                      AsynPro3GetAsynPro35 := 1;
                      Break;
                    end;
                    TItems7(Arg6)[FieldWord13] := Num;
                  end;
                9925, 9928, 9927, 9926:
                  begin
                    FieldValue30 := 1;
                    FieldValue31 := 0;
                    FieldWord12 := AsynPro9GetAsynPro95;
                  end;
                9902:
                  begin
                    Break;
                  end;
              else
                Inc(FieldWord13);
                if FieldWord13 > FieldWord3 then
                begin
                  FaxCArea27(FieldCount2, 19907);
                  Inc(FieldWord10);
                  Inc(FieldWord11);
                  AsynPro3GetAsynPro35 := 1;
                  Break;
                end;
                TItems7(Arg6)[FieldWord13] := Num;
              end;
            end;
          1:
            begin
              Inc(FieldValue31);
              if (FieldValue6 <> 0) and (FieldValue31 = 4) or (FieldValue6 = 0) and (FieldValue31 = 2) then
              begin
                if GetAsynPro3(Arg5) = 0 then
                begin
                  Inc(FieldWord11);
                  Inc(FieldWord10);
                  FaxCArea27(FieldCount2, 19915);
                end
                else
                begin
                  UpdateAsynPro9(FieldWord12);
                end;
                AsynPro3GetAsynPro35 := 1;
                Break;
              end;
            end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro316(Arg2: Pointer);
var
  Num: Word;
  TextBuf: String;
  Num3: Word;
  Idx: Integer;
  Temp3: TStr67;
  Temp4: TStr8;
  Temp5: TStr4;
  Temp6: TItems4 absolute TextBuf;
  Value6: Byte absolute TextBuf;
  Idx2: Integer absolute Num3;
  Value7: Byte absolute Num3;
  Num4: Word absolute Idx;
begin
  with PFields33(Arg2)^ do
  begin
    with PFields32(FieldPtr6)^ do
    begin
      Num := 1;
      while (PFields31(FieldPtr11)^[Num] <> 0) and (Num < 255) do
      begin
        Temp6[Num] := PFields31(FieldPtr11)^[Num];
        Inc(Num);
      end;
      Value6 := Num - 1;
      for Idx2 := 1 to Value6 do
      begin
        if Temp6[Num3] = 47 then
        begin
          Temp6[Num3] := 92;
        end;
        Temp6[Num3] := StriHelpGetStriHelp10(Temp6[Num3]);
      end;
      FieldData8 := TextBuf;
      if FlagIsSet(FieldWord8, 2) = 0 then                            { Test the selected bits. }
      begin
        FSplit(FieldText, Temp3, Temp4, Temp5);
        FieldData8 := StriHelpGetStriHelp8(FieldText2)+Temp4+Temp5;
      end;
      Num3 := 1;
      Inc(Num);
      while (PFields31(FieldPtr11)^[Num] <> 0) and (PFields31(FieldPtr11)^[Num] <> 32) and (Idx2
<= 255) do
      begin
        Temp6[Num3] := PFields31(FieldPtr11)^[Num];
        Inc(Num3);
        Inc(Num);
      end;
      Dec(Num3);
      Value6 := Value7;
      if Value6 = 0 then
      begin
        FieldPtr9 := nil;
      end
      else
      begin
        Val(TextBuf, FieldCount7, Idx);                               { Read the number and return the error position. }
        if Num4 <> 0 then
        begin
          FieldPtr9 := nil;
        end;
      end;
      FieldCount9 := FieldCount7;
      FieldPtr10 := nil;
      Num3 := 1;
      Inc(Num);
      while (PFields31(FieldPtr11)^[Num] <> 0) and (PFields31(FieldPtr11)^[Num] <> 32) and (Idx2
<= 255) do
      begin
        Temp6[Num3] := PFields31(FieldPtr11)^[Num];
        Inc(Num3);
        Inc(Num);
      end;
      Dec(Num3);
      Value6 := Value7;
      TextBuf := AsynPro6GetAsynPro617(TextBuf);
      if Value6 = 0 then
      begin
        FieldCount8 := ReadTimeAsynPro6;
      end
      else
      begin
        FieldCount8 := AsynPro6GetAsynPro619(TextBuf);
      end;
    end;
    Num3 := 1;
    Inc(Num);
    while (PFields31(FieldPtr11)^[Num] <> 0) and (PFields31(FieldPtr11)^[Num] <> 32) and (Idx2
<= 255) do
    begin
      Temp6[Num3] := PFields31(FieldPtr11)^[Num];
      Inc(Num3);
      Inc(Num);
    end;
    Dec(Num3);
    Value6 := Value7;
    if (Value6 = 0) or (AsynArea32 > 0) then
    begin
      Exit;
    end;
    Num3 := 1;
    Inc(Num);
    while (PFields31(FieldPtr11)^[Num] <> 0) and (PFields31(FieldPtr11)^[Num] <> 32) and (Idx2
<= 255) do
    begin
      Temp6[Num3] := PFields31(FieldPtr11)^[Num];
      Inc(Num3);
      Inc(Num);
    end;
    Dec(Num3);
    Value6 := Value7;
    if (Value6 = 0) or (AsynArea32 > 0) then
    begin
      Exit;
    end;
    Num3 := 1;
    Inc(Num);
    while (PFields31(FieldPtr11)^[Num] <> 0) and (PFields31(FieldPtr11)^[Num] <> 32) and (Idx2
<= 255) do
    begin
      Temp6[Num3] := PFields31(FieldPtr11)^[Num];
      Inc(Num3);
      Inc(Num);
    end;
    Dec(Num3);
    Value6 := Value7;
    if Value6 <> 0 then
    begin
      Val(TextBuf, AsynArea32, Idx);                                  { Read the number and return the error position. }
      if Num4 <> 0 then
      begin
        AsynArea32 := 0;
      end;
    end
    else
    begin
      Exit;
    end;
    Num3 := 1;
    Inc(Num);
    while (PFields31(FieldPtr11)^[Num] <> 0) and (PFields31(FieldPtr11)^[Num] <> 32) and (Idx2
<= 255) do
    begin
      Temp6[Num3] := PFields31(FieldPtr11)^[Num];
      Inc(Num3);
      Inc(Num);
    end;
  end;
  Dec(Num3);
  Value6 := Value7;
  if Value6 <> 0 then
  begin
    Val(TextBuf, AsynArea33, Idx);                                    { Read the number and return the error position. }
    if Num4 <> 0 then
    begin
      AsynArea33Ptr := nil;
    end;
  end;
end;

{$F+}
procedure AsynPro3SetReset(var Arg2);
label Branch;
var
  Num: Word;
  Temp2: Byte;
  Num5: Longint;
  Temp7: TByteArray8;
  Dispatch3: Byte;
  Temp8: Boolean;
  Total3: Longint;
  Total4: Longint;
  Temp9: Boolean absolute Temp2;
  vFl: Longint absolute Temp7;
  Value8: Byte absolute Temp8;
  Addr: Pointer absolute Total3;
  Addr2: Pointer absolute Total4;
begin
  with TView32(Arg2) do
  begin
    with PFields34(FieldPtr6)^ do
    begin
      UpdateAsynPro9(0);
      Temp8 := FieldValue9 and 128 = 128;
      Dispatch3 := FieldValue9 and 7;
      if FieldValue11 <> 0 then
      begin
        FieldValue33 := FieldValue33 or 3;
      end;
      FieldValue32 := FileMode;
      FileMode := 64;
      Assign(FieldData9, FieldText);                                  { Associate the file with its DOS name. }
      Reset(FieldData9, 1);
      FileMode := FieldValue32;
      Num := IOResult;
      if (Num <> 0) and (Num <> 2) then
      begin
        FaxCArea27(FieldCount2, Num + 0);
      end
      else
      begin
        Temp9 := Num = 0;
        if Temp2 <> 0 then
        begin
          Num5 := FileSize(FieldData9);                               { Get the file length in records. }
          GetFTime(FieldData9, vFl);
          vFl := AsynPro6GetAsynPro620(vFl);
        end;
        Close(FieldData9);
        if IOResult = 0 then
        begin
        end;
        if (Temp2 <> 0) and (FieldCount7>Num5) and (FieldValue33 and 3 = 3) then
        begin
          Total3 := Num5;
          Total4 := Num5;
          FieldCount10 := Num5;
        end
        else
        begin
          FieldPtr12 := nil;
          if (Value8 <> 0) and (Temp2 = 0) then
          begin
            UpdateAsynPro9(9932);
            goto Branch;
          end;
          Addr := nil;
          Addr2 := nil;
          case Dispatch3 of
            1:
              begin
                if (Temp2 <> 0) and (FieldCount8<=vFl) and (FieldCount7<=Num5) then
                begin
                  UpdateAsynPro9(9933);
                  goto Branch;
                end;
              end;
            3:
              begin
                if Temp2 <> 0 then
                begin
                  Total3 := Num5;
                end;
              end;
            4:
              begin
              end;
            6:
              begin
                if (Temp2 <> 0) and (FieldCount8=vFl) and (FieldCount7=Num5) then
                begin
                  UpdateAsynPro9(9933);
                  goto Branch;
                end;
              end;
            7:
              begin
                if Temp2 <> 0 then
                begin
                  UpdateAsynPro9(9933);
                  goto Branch;
                end;
              end;
            2, 5:
              begin
                if (Temp2 <> 0) and (FieldCount8<=vFl) then
                begin
                  UpdateAsynPro9(9933);
                  goto Branch;
                end;
              end;
          end;
        end;
        Assign(FieldData9, FieldText);                                { Associate the file with its DOS name. }
        if Total3=0 then
        begin
          Rewrite(FieldData9, 1);
        end
        else
        begin
          Reset(FieldData9, 1);
          Seek(FieldData9, Total3);
        end;
        Num := IOResult;                                              { Check the file operation. }
        if Num <> 0 then
        begin
          FaxCArea27(FieldCount2, Num + 0);
        end
        else
        begin
          FieldCount14 := Total4;
          FieldCount11 := Total4;
          FieldCount13 := Total4;
          FieldCount12 := FieldCount11 + 8192;
          FieldValue5 := 1;
          Exit;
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
procedure AsynPro3WriteClose(var Arg2);
var
  Num: Word;
  Value: Word;
  Num6: Word;
  Total: Longint;
  Temp10: TByteArray4;
begin
  with PFields35(Pointer(Arg2))^ do
  begin
    if FieldValue34 <> 0 then
    begin
      Num := Word(FieldCount17 - FieldCount16);
      BlockWrite(FieldData10, PByte(FieldPtr13)^, Num, Value);        { Write the buffered data. }
      Num6 := IOResult;
      if (Num6 <> 0) or (Num <> Value) then
      begin
        FaxCArea27(FieldCount4, Num6 + 0);
      end;
      if FileArea39 = 0 then
      begin
        Total := AsynPro6GetAsynPro621(FieldCount15);
        SetFTime(FieldData10, Total);
      end;
      Close(FieldData10);                                             { Release the file handle. }
      if IOResult <> 0 then
      begin
      end;
      FieldValue34 := 0;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro317(Arg2: Pointer);
var
  Temp2: TByteArray3;
  Value9: Byte absolute Temp2;
begin
  with PFields37(Arg2)^ do
  begin
    with PFields36(FieldPtr6)^ do
    begin
      Value9 := FieldData12(Longint(Arg2), PByte(FieldPtr11)^, FieldWord13);
      if Value9 <> 0 then
      begin
        FieldWord14 := AsynPro9GetAsynPro95;
        AsynPro3UpdateAsynPro37(Arg2);
        UpdateAsynPro9(FieldWord14);
      end
      else
      begin
        Inc(FieldCount14, FieldWord13);
        Dec(FieldCount9, FieldWord13);
        Inc(FieldCount3, FieldWord13);
        FieldCount18 := AsynPro7GetAsynPro73(FieldData11);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro318(Arg2: Pointer);
begin
  with PFields40(Arg2)^ do
  begin
    with PFields39(FieldPtr6)^ do
    begin
      PFields38(FieldPtr)^.v := 1;
      FieldValue35 := 0;
      AsynPro6UpdateAsynPro618(Arg2);
      AsynPro6UpdateAsynPro616(Arg2);
      UpdateAsynPro7(FieldValue36, FieldWord15);
      DosUti24UpdateDosUti2412(FieldCount2);
    end;
    FieldValue38 := 1;
    FieldValue37 := 17;
    FieldValue26 := 0;
    FieldWord14 := 0;
  end;
  UpdateAsynPro9(0);
end;

{$F+}
function AsynPro3WriteFile(Arg2: Pointer): Byte;
label Branch2;
var
  Temp2: TByteArray2;
  Value: Byte;
  Total2: Byte;
  Value9: Byte absolute Temp2;
begin
  with PFields43(Arg2)^ do
  begin
    with PFields42(FieldPtr6)^ do
    begin
      UpdateAsynPro9(FieldWord14);
      if (FieldWord14 <> 9902) and (AsynPro3GetAsynPro3(Arg2) <> 0) then
      begin
        UpdateAsynPro9(9902);
        FieldValue37 := 32;
      end;
      if (FieldValue40 <> 0) or (AsynPro7GetAsynPro72(FieldData15) <> 0) then
      begin
        AsynPro6UpdateAsynPro622(Arg2, 0, 0);
        UpdateAsynPro7(FieldValue36, FieldWord15);
        FieldValue40 := 0;
      end;
      case FieldValue37 of
        19, 25, 28:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              AsynPro3UpdateAsynPro315(Arg2);
              if AsynPro9GetAsynPro95 = 9902 then
              begin
                FieldValue37 := 32;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              UpdateAsynPro9(2923);
            end
            else
            begin
              UpdateAsynPro9(9938);
            end;
          end;
      end;
      case FieldValue37 of
        17:
          begin
            if FileArea42Value <> 0 then
            begin
              WriteLn('Request file');                                { Finish the output line. }
            end;
            FieldValue22 := 0;
            FieldPtr14 := nil;
            FieldValue48 := 39;
            UpdateAsynPro7(FieldValue42, AsynArea53);
            FieldValue37 := 18;
          end;
        18:
          begin
            if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              AsynPro3UpdateAsynPro312(Arg2, FieldValue38);
              FieldValue37 := 19;
              FieldValue26 := 0;
              UpdateAsynPro7(FieldValue42, FieldWord2);
            end;
          end;
        22:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              if AsynPro3GetAsynPro35(Arg2, PByte(FieldPtr11)^, Value9, Value) <> 0 then
              begin
                if AsynPro9GetAsynPro95 = 9915 then
                begin
                  FieldValue37 := 17;
                end
                else
                begin
                  FieldValue37 := 21;
                end;
              end
              else if AsynPro9GetAsynPro95 = 9902 then
              begin
                FieldValue37 := 32;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              Inc(FieldWord11);
              if FieldWord11 < FieldWord16 then
              begin
                AsynPro3UpdateAsynPro312(Arg2, 6);
                UpdateAsynPro7(FieldValue42, FieldWord2);
                FieldValue37 := 19;
                FieldValue26 := 0;
              end
              else
              begin
                FieldValue37 := 34;
              end;
            end;
          end;
        21:
          begin
            Move(PByte(FieldPtr11)^, FieldValue8, 32);                { Copy the data to the destination. }
            FieldFlag := FieldValue47 and 64 = 64;
            AsynPro3UpdateAsynPro312(Arg2, 3);
            FieldValue37 := 19;
            UpdateAsynPro7(FieldValue42, FieldWord2);
          end;
        19:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  if FileArea42Value <> 0 then
                  begin
                    WriteLn('Wait file ');                            { Finish the output line. }
                  end;
                  case FieldValue28 of
                    0:
                      begin
                        FieldValue37 := 17;
                      end;
                    4:
                      begin
                        FieldValue33 := FieldValue47;
                        FieldValue41 := FieldValue45;
                        if FieldValue10 = 0 then
                        begin
                          FieldValue9 := FieldValue46;
                        end;
                        if FieldValue9 = 0 then
                        begin
                          FieldValue9 := 5;
                        end;
                        FieldValue37 := 20;
                        FieldWord11 := 0;
                        FieldWord13 := 0;
                        FieldValue30 := 0;
                        UpdateAsynPro7(FieldValue42, FieldWord2);
                      end;
                    2:
                      begin
                        FieldWord11 := 0;
                        FieldWord13 := 0;
                        FieldValue30 := 0;
                        UpdateAsynPro7(FieldValue42, FieldWord2);
                        FieldValue37 := 22;
                      end;
                    17:
                      begin
                        FieldCount19 := DiskFree(0);
                        AsynPro3UpdateAsynPro312(Arg2, 3);
                      end;
                    18:
                      begin
                        AsynPro3UpdateAsynPro312(Arg2, 6);
                      end;
                    15, 8:
                      begin
                        FieldValue37 := 30;
                        FieldWord11 := 0;
                      end;
                  end;
                  UpdateAsynPro7(FieldValue42, FieldWord2);
                end;
              9938:
                begin
                end;
              9915, 2923:
                begin
                  Inc(FieldWord11);
                  if FieldWord11 < FieldWord16 then
                  begin
                    FieldValue37 := 17;
                  end
                  else
                  begin
                    FaxCArea27(FieldCount2, 19934);
                    FieldValue37 := 34;
                  end;
                end;
            end;
          end;
        20:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              if AsynPro3GetAsynPro35(Arg2, PByte(FieldPtr11)^, Value9, Value) <> 0 then
              begin
                if AsynPro9GetAsynPro95 = 9915 then
                begin
                  FieldValue37 := 17;
                end
                else
                begin
                  FieldValue37 := 24;
                end;
              end
              else if AsynPro9GetAsynPro95 = 9902 then
              begin
                FieldValue37 := 32;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              Inc(FieldWord11);
              if FieldWord11 < FieldWord16 then
              begin
                AsynPro3UpdateAsynPro312(Arg2, 6);
                UpdateAsynPro7(FieldValue42, FieldWord2);
              end
              else
              begin
                FieldValue37 := 34;
              end;
            end;
          end;
        24:
          begin
            if FileArea42Value <> 0 then
            begin
              WriteLn('Start file');                                  { Finish the output line. }
            end;
            AsynPro3UpdateAsynPro316(Arg2);
            FieldData13(Longint(Arg2), 0);
            if FieldData14(Longint(Arg2)) = 0 then
            begin
              FieldValue38 := 5;
              FieldData13(Longint(Arg2), 3);
              FieldValue37 := 17;
              UpdateAsynPro9(9933);
              FieldValue40 := 1;
              goto Branch2;
            end;
            FieldData16(Longint(Arg2));
            case AsynPro9GetAsynPro95 mod 10000 of
              0:
                begin
                end;
              9933, 9932:
                begin
                  FieldValue38 := 5;
                  FieldData13(Longint(Arg2), 3);
                  FieldValue37 := 17;
                  FieldValue40 := 1;
                  goto Branch2;
                end;
            else
              FieldWord14 := AsynPro9GetAsynPro95;
              AsynPro3UpdateAsynPro37(Arg2);
              UpdateAsynPro9(FieldWord14);
              FieldValue37 := 32;
              goto Branch2;
            end;
            FieldValue37 := 23;
            FieldValue40 := 1;
            FieldValue44 := 1;
          end;
        23:
          begin
            if FileArea42Value <> 0 then
            begin
              WriteLn('Synchronize');                                 { Finish the output line. }
            end;
            DosUti24UpdateDosUti2412(FieldCount2);
            UpdateAsynPro7(FieldValue42, FieldWord2);
            FieldCount19 := FieldCount14;
            AsynPro3UpdateAsynPro312(Arg2, 9);
            FieldCount9 := FieldCount7 - FieldCount14;
            FieldCount3 := FieldCount14;
            if FieldValue44 <> 0 then
            begin
              FieldValue44 := 0;
              UpdateAsynPro7(FieldValue39, 1);
            end;
            FieldValue37 := 25;
            FieldValue26 := 0;
          end;
        25:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  case FieldValue28 of
                    10:
                      begin
                        if FieldCount14<>FieldCount5 then
                        begin
                          Inc(FieldWord11);
                          Inc(FieldWord10);
                          if FieldWord11 > AsynArea37 then
                          begin
                            AsynPro3UpdateAsynPro37(Arg2);
                            FaxCArea27(FieldCount2, 9920);
                            FieldValue37 := 32;
                            goto Branch2;
                          end;
                          AsynPro3UpdateAsynPro310(Arg2);
                          FieldValue37 := 23;
                        end
                        else
                        begin
                          FieldWord11 := 0;
                          FieldValue37 := 26;
                          FieldWord13 := 0;
                          FieldValue30 := 0;
                          UpdateAsynPro7(FieldValue42, FieldWord2);
                        end;
                      end;
                    6:
                      begin
                        FieldCount18 := AsynPro7GetAsynPro73(FieldData11);
                        Inc(FieldWord10);
                        Inc(FieldWord11);
                        if FieldWord11 > AsynArea37 then
                        begin
                          AsynPro3UpdateAsynPro37(Arg2);
                          FaxCArea27(FieldCount2, 9920);
                          FieldValue37 := 32;
                        end
                        else
                        begin
                          FieldValue37 := 23;
                        end;
                      end;
                    4:
                      begin
                        FieldValue37 := 23;
                      end;
                    11:
                      begin
                        PFields41(FieldPtr6)^.v := 1;
                        FieldCount18 := AsynPro7GetAsynPro73(FieldData11);
                        UpdateAsynPro9(9908);
                        FieldValue37 := 29;
                      end;
                  else
                    Inc(FieldWord10);
                    Inc(FieldWord11);
                    if FieldWord11 > AsynArea37 then
                    begin
                      AsynPro3UpdateAsynPro37(Arg2);
                      FaxCArea27(FieldCount2, 9920);
                      FieldValue37 := 32;
                      goto Branch2;
                    end;
                    AsynPro3UpdateAsynPro310(Arg2);
                    FieldValue37 := 23;
                  end;
                end;
              9938:
                begin
                end;
              9915, 2923:
                begin
                  if FileArea42Value <> 0 then
                  begin
                    WriteLn('Request file');                          { Finish the output line. }
                  end;
                  Inc(FieldWord11);
                  Inc(FieldWord10);
                  if FieldWord11 > FieldWord16 then
                  begin
                    FaxCArea27(FieldCount2, 9934);
                    FieldValue37 := 32;
                  end
                  else
                  begin
                    FieldValue37 := 23;
                  end;
                end;
            end;
          end;
        26:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              UpdateAsynPro7(FieldValue42, FieldWord2);
              if AsynArea31 <> 0 then
              begin
                if FileArea42Value <> 0 then
                begin
                  WriteLn('Skip file');                               { Finish the output line. }
                end;
                FieldData13(Longint(Arg2), 3);
                AsynPro3UpdateAsynPro312(Arg2, 5);
                FieldData17(Longint(Arg2));
                AsynArea31 := 0;
                FieldValue37 := 17;
                DosUti24UpdateDosUti2412(FieldCount2);
              end
              else if AsynPro3GetAsynPro35(Arg2, PByte(FieldPtr11)^, Value9, Value) <> 0 then
              begin
                if FileArea42Value <> 0 then
                begin
                  WriteLn('Received block');                          { Finish the output line. }
                end;
                FieldWord14 := AsynPro9GetAsynPro95;
                case AsynPro9GetAsynPro95 of
                  9902:
                    begin
                      FieldValue37 := 32;
                    end;
                  9926:
                    begin
                      AsynPro3UpdateAsynPro317(Arg2);
                      if AsynPro9GetAsynPro95 = 0 then
                      begin
                        FieldCount19 := FieldCount14;
                        AsynPro3UpdateAsynPro312(Arg2, 3);
                        FieldValue37 := 25;
                        FieldValue26 := 0;
                      end
                      else
                      begin
                        FieldValue37 := 32;
                      end;
                    end;
                  9927:
                    begin
                      AsynPro3UpdateAsynPro317(Arg2);
                      if AsynPro9GetAsynPro95 = 0 then
                      begin
                        FieldCount19 := FieldCount14;
                        AsynPro3UpdateAsynPro312(Arg2, 3);
                      end
                      else
                      begin
                        FieldValue37 := 32;
                      end;
                    end;
                  9928:
                    begin
                      AsynPro3UpdateAsynPro317(Arg2);
                      if AsynPro9GetAsynPro95 <> 0 then
                      begin
                        FieldValue37 := 32;
                      end;
                    end;
                  9925:
                    begin
                      AsynPro3UpdateAsynPro317(Arg2);
                      if AsynPro9GetAsynPro95 = 0 then
                      begin
                        FieldValue37 := 28;
                        FieldValue26 := 0;
                        FieldWord11 := 0;
                      end
                      else
                      begin
                        FieldValue37 := 32;
                      end;
                    end;
                else
                  if FieldWord11 < AsynArea37 then
                  begin
                    AsynPro3UpdateAsynPro310(Arg2);
                    FieldValue37 := 23;
                  end
                  else
                  begin
                    FaxCArea27(FieldCount2, 9929);
                    FieldValue37 := 32;
                  end;
                end;
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  UpdateAsynPro9(FieldWord14);
                end;
                FieldValue40 := 1;
                FieldWord13 := 0;
                FieldValue30 := 0;
              end
              else if AsynPro9GetAsynPro95 = 9902 then
              begin
                FieldValue37 := 32;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              Inc(FieldWord11);
              if FieldWord11 < AsynArea37 then
              begin
                AsynPro3UpdateAsynPro310(Arg2);
                Inc(FieldWord10);
                Inc(FieldWord11);
                FieldValue37 := 23;
              end
              else
              begin
                FieldValue37 := 32;
              end;
            end;
          end;
        28:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  case FieldValue28 of
                    11:
                      begin
                        PFields41(FieldPtr6)^.v := 1;
                        FieldCount18 := AsynPro7GetAsynPro73(FieldData11);
                        UpdateAsynPro9(9908);
                        AsynPro6UpdateAsynPro622(Arg2, 0, 0);
                        FieldWord14 := AsynPro9GetAsynPro95;
                        FieldData17(Longint(Arg2));
                        UpdateAsynPro9(FieldWord14);
                        if AsynPro9GetAsynPro95 = 9908 then
                        begin
                          FieldData13(Longint(Arg2), 1);
                        end
                        else
                        begin
                          FieldData13(Longint(Arg2), 2);
                        end;
                        FieldValue37 := 17;
                      end;
                  else
                    Inc(FieldWord10);
                    Inc(FieldWord11);
                    if FieldWord11 > AsynArea37 then
                    begin
                      AsynPro3UpdateAsynPro37(Arg2);
                      FaxCArea27(FieldCount2, 9920);
                      FieldValue37 := 32;
                      goto Branch2;
                    end;
                    AsynPro3UpdateAsynPro310(Arg2);
                    FieldValue37 := 23;
                  end;
                end;
              9938:
                begin
                end;
              9915, 2923:
                begin
                  Inc(FieldWord11);
                  Inc(FieldWord10);
                  if FieldWord11 > FieldWord16 then
                  begin
                    FaxCArea27(FieldCount2, 9934);
                    FieldValue37 := 32;
                  end
                  else
                  begin
                    FieldValue37 := 23;
                  end;
                end;
            end;
          end;
        29:
          begin
            if FieldCount14=FieldCount5 then
            begin
              if FileArea42Value <> 0 then
              begin
                WriteLn('End of file');                               { Finish the output line. }
              end;
              FieldData17(Longint(Arg2));
              UpdateAsynPro9(FieldWord14);
              if AsynPro9GetAsynPro95 = 9908 then
              begin
                FieldData13(Longint(Arg2), 1);
              end
              else
              begin
                FieldData13(Longint(Arg2), 2);
              end;
              FieldValue37 := 17;
            end
            else
            begin
              FieldValue37 := 23;
            end;
          end;
        30:
          begin
            FieldCount19 := FieldCount14;
            AsynPro3UpdateAsynPro312(Arg2, 8);
            FieldValue37 := 31;
            UpdateAsynPro7(FieldValue42, FieldWord6);
            FieldValue43 := 0;
          end;
        31:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              ClosArea156(FieldCount2, Total2);
              if Total2 = 79 then
              begin
                Inc(FieldValue43);
                if FieldValue43 = 2 then
                begin
                  FieldValue37 := 34;
                end;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              Inc(FieldWord11);
              if FieldValue12 > FieldWord11 then
              begin
                FieldValue37 := 30;
              end
              else
              begin
                FieldValue37 := 34;
              end;
            end;
          end;
        32:
          begin
            if FileArea42Value <> 0 then
            begin
              WriteLn('Receive error');                               { Finish the output line. }
            end;
            if FieldValue5 <> 0 then
            begin
              FieldWord14 := AsynPro9GetAsynPro95;
              FieldData17(Longint(Arg2));
              UpdateAsynPro9(FieldWord14);
              FieldData13(Longint(Arg2), 2);
            end;
            FieldValue37 := 34;
            if DosUti24GetDosUti242(FieldCount2) > 0 then
            begin
              UpdateAsynPro7(FieldValue42, FieldWord17);
              FieldValue37 := 33;
            end
            else
            begin
              FieldValue37 := 34;
            end;
          end;
        33:
          begin
            if (DosUti24GetDosUti242(FieldCount2) = 0) or (AsynPro7GetAsynPro72(FieldData18) <> 0) then
            begin
              FieldValue37 := 34;
            end;
          end;
        34:
          begin
            AsynPro6UpdateAsynPro617(Arg2);
            DosUti24UpdateDosUti2412(FieldCount2);
            PFields38(FieldPtr)^.v := 0;
            FieldValue37 := 35;
          end;
      end;
    end;
    Branch2:
    case FieldValue37 of
      17, 21, 22, 23, 24, 27, 29, 30, 32, 34:
        begin
          AsynPro3WriteFile := 0;
        end;
      31, 18, 33, 19, 20, 25, 26, 28:
        begin
          AsynPro3WriteFile := 1;
        end;
      35:
        begin
          AsynPro3WriteFile := 2;
        end;
    end;
    if (AsynPro9GetAsynPro95 = 9937) or (AsynPro9GetAsynPro95 = 9938) then
    begin
      UpdateAsynPro9(0);
    end;
    if FieldValue26 = 6 then
    begin
      FieldValue26 := 0;
    end;
    FieldWord14 := AsynPro9GetAsynPro95;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro319(Arg2: Pointer);
var
  Value3: Byte;
begin
  with PFields14(Arg2)^ do
  begin
    with PFields44(FieldPtr6)^ do
    begin
      AsynPro3UpdateAsynPro318(Arg2);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        Value3 := AsynPro3WriteFile(Arg2);
        if Value3 = 1 then
        begin
          FieldData19(Longint(Arg2));
        end;
      until Value3 = 2;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro320(Arg4: Pointer; Arg2: Byte);
var
  Value3: Byte;
  Num: Byte;
begin
  with PFields45(Arg4)^ do
  begin
    with PFields15(FieldPtr6)^ do
    begin
      if (FieldValue13 <> 0) and (Arg2 and 96 = 0) then
      begin
        FaxCArea26(FieldCount2, 24);
        FieldValue49 := Arg2 xor 64;
      end
      else if Arg2 and 17 = 0 then
      begin
        FieldValue49 := Arg2;
      end
      else
      begin
        Value3 := Arg2 and 127;
        Num := FieldValue49 and 127;
        case Arg2 of
          17, 19, 16, 145, 147, 144, 24:
            begin
              FaxCArea26(FieldCount2, 24);
              FieldValue49 := Arg2 xor 64;
            end;
        else
          if (Value3 = 13) and (Num = 64) then
          begin
            FaxCArea26(FieldCount2, 24);
            FieldValue49 := Arg2 xor 64;
          end
          else
          begin
            FieldValue49 := Arg2;
          end;
        end;
      end;
      FaxCArea26(FieldCount2, FieldValue49);
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro321(Arg4: Pointer; Arg2: Byte);
var
  Num: Word;
  Idx3: Integer absolute Num;
begin
  with PFields47(Arg4)^ do
  begin
    with PFields46(FieldPtr6)^ do
    begin
      FieldValue6 := FieldValue7;
      FaxCArea26(FieldCount2, 42);
      FaxCArea26(FieldCount2, 24);
      if FieldValue6 <> 0 then
      begin
        AsynPro3UpdateAsynPro320(Arg4, 67);
        FieldCount := -1;
      end
      else
      begin
        AsynPro3UpdateAsynPro320(Arg4, 65);
        FieldPtr8 := nil;
      end;
    end;
    AsynPro3UpdateAsynPro320(Arg4, Arg2);
    AsynPro3UpdateAsynPro35(Arg4, Arg2);
    for Idx3 := 0 to 3 do
    begin
      AsynPro3UpdateAsynPro320(Arg4, FieldData4[Num]);
      AsynPro3UpdateAsynPro35(Arg4, FieldData4[Num]);
    end;
    AsynPro3UpdateAsynPro36(Arg4);
    FieldValue23 := Arg2;
  end;
end;

{$F+}
function AsynPro3GetAsynPro36(Arg4: Pointer; Arg2: Byte): TStr2;
var
  Value3: Byte;
  Num: Byte;
begin
  with PFields45(Arg4)^ do
  begin
    with PFields48(FieldPtr6)^ do
    begin
      if (FieldValue13 <> 0) and (Arg2 and 96 = 0) then
      begin
        AsynPro3GetAsynPro36 := #24+Chr(Arg2 xor 64);
        Exit;
      end
      else if Arg2 and 17 = 0 then
      begin
        FieldValue49 := Arg2;
      end
      else
      begin
        Value3 := Arg2 and 127;
        Num := FieldValue49 and 127;
        case Arg2 of
          17, 19, 16, 145, 147, 144, 24:
            begin
              FieldValue49 := Arg2 xor 64;
              AsynPro3GetAsynPro36 := #24+Chr(FieldValue49);
              Exit;
            end;
        else
          if (Value3 = 13) and (Num = 64) then
          begin
            FieldValue49 := Arg2 xor 64;
            AsynPro3GetAsynPro36 := #24+Chr(FieldValue49);
            Exit;
          end
          else
          begin
            FieldValue49 := Arg2;
          end;
        end;
      end;
      AsynPro3GetAsynPro36 := Chr(FieldValue49);
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro322(Arg3: Pointer; var Arg4; Arg2: Word);
var
  Num: Word;
  Total2: TStr2;
  Temp11: TFields5 absolute Total2;
  Value10: Byte absolute Total2;
begin
  with PFields50(Arg3)^ do
  begin
    with PFields49(FieldPtr6)^ do
    begin
      if FieldValue7 <> 0 then
      begin
        FieldValue6 := 1;
        FieldCount := -1;
      end
      else
      begin
        FieldValue6 := 0;
        FieldPtr8 := nil;
      end;
      if Arg2 > 0 then
      begin
        FieldWord18 := 1;
        Num := 1;
        repeat
          Total2 := AsynPro3GetAsynPro36(Arg3, TItems7(Arg4)[Num]);
          AsynPro3UpdateAsynPro35(Arg3, TItems7(Arg4)[Num]);
          { Copy the data to the destination. }
          Move(Temp11.v, PFields31(FieldPtr15)^[FieldWord18], Value10);
          Inc(Num);
          Inc(FieldWord18, Value10);
        until Num > Arg2;
        Dec(FieldWord18);
      end
      else
      begin
        FieldWord18 := 0;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro323(Arg2: Pointer);
var
  Num: TByteArray2;
  Value11: Byte absolute Num;
begin
  with PFields52(Arg2)^ do
  begin
    with PFields51(FieldPtr6)^ do
    begin
      if FieldWord18 <> 0 then
      begin
        DosUti24UpdateDosUti2411(FieldPtr, PByte(FieldPtr15)^, FieldWord18, Value11);
      end;
      AsynPro3UpdateAsynPro35(Arg2, FieldValue50);
      FaxCArea26(FieldCount2, 24);
      FaxCArea26(FieldCount2, FieldValue50);
      AsynPro3UpdateAsynPro36(Arg2);
      if FieldValue50 = 107 then
      begin
        FaxCArea26(FieldCount2, 17);
      end;
      Inc(FieldCount14, FieldWord13);
      Inc(FieldCount3, FieldWord13);
      Dec(FieldCount9, FieldWord13);
      FieldValue40 := 1;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro324(Arg2: Pointer);
begin
  with PFields54(Arg2)^ do
  begin
    with PFields53(FieldPtr6)^ do
    begin
      FieldWord19 := FieldValue51 + FieldValue45 shl 8;
      FieldFlag2 := FieldValue47 and 32 = 32;
      if FieldValue7 <> 0 then
      begin
        FieldValue4 := 4;
      end
      else
      begin
        FieldValue4 := 3;
      end;
    end;
    FieldFlag := FieldValue47 and 64 = 64;
  end;
end;

{$F+}
procedure AsynPro3ClearAsynPro3(Arg2: Pointer);
var
  Num: Word;
  Temp12: TStr67;
  Temp13: TStr8;
  Dispatch20: TStr4;
  TextBuf2: String;
  Temp14: TStr100;
  Value12: Byte;
  Value13: Byte absolute TextBuf2;
  Temp15: TItems4 absolute TextBuf2;
  Temp16: TFields5 absolute TextBuf2;
begin
  with PFields56(Arg2)^ do
  begin
    with PFields55(FieldPtr6)^ do
    begin
      FillChar(PByte(FieldPtr11)^, 1024, 0);                          { Initialise the work area. }
      FieldData8 := StriHelpGetStriHelp12(FieldText);
      FSplit(FieldText, Temp12, Temp13, Dispatch20);
      if FlagIsSet(FieldWord8, 1) <> 0 then
      begin
        TextBuf2 := FieldText;
      end
      else
      begin
        TextBuf2 := Temp13+Dispatch20;
      end;
      Value12 := Value13;
      for Num := 1 to Value12 do
      begin
        Temp15[Num] := LoCaseB(Temp15[Num]);
        if Temp15[Num] = 92 then
        begin
          Temp15[Num] := 47;
        end;
      end;
      Move(Temp16.v, PByte(FieldPtr11)^, Value12);                    { Copy the data to the destination. }
      Str(FieldCount7, TextBuf2);
      Move(Temp16.v, PFields31(FieldPtr11)^[Value12 + 2], Value13);
      Inc(Value12, Lo(Value13 + 1));
      if FieldCount8<>0 then
      begin
        TextBuf2 := ' '+AsynPro6GetAsynPro618(AsynPro6GetAsynPro620(FieldCount8));
        Move(Temp16.v, PFields31(FieldPtr11)^[Value12 + 1], Value13);
        Value12 := Value12 + Value13;
      end;
      if AsynArea33>0 then
      begin
        Str(AsynArea32, TextBuf2);                                    { Convert the number to text. }
        Str(AsynArea33, Temp14);
        TextBuf2 := ' 0 0 '+TextBuf2+' '+Temp14;
      end
      else
      begin
        TextBuf2 := ' 0 0';
      end;
      Move(Temp16.v, PFields31(FieldPtr11)^[Value12 + 1], Value13);
      Inc(Value12, Lo(Value13 + 1));
      FieldWord13 := Value12;
      FieldCount9 := FieldCount7;
      FieldPtr10 := nil;
      FieldValue40 := 1;
    end;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro325(Arg2: Pointer);
begin
  with PFields58(Arg2)^ do
  begin
    with PFields57(FieldPtr6)^ do
    begin
      FieldValue52 := 1;
      FieldWord20 := 0;
      PFields38(FieldPtr)^.v := 1;
      FieldValue26 := 0;
      AsynPro6UpdateAsynPro618(Arg2);
      AsynPro6UpdateAsynPro616(Arg2);
      UpdateAsynPro7(FieldValue36, FieldWord15);
      FieldValue40 := 0;
    end;
    FieldValue54 := 0;
    FieldValue37 := 0;
    FieldValue53 := 0;
    FieldWord14 := 0;
  end;
  UpdateAsynPro9(0);
end;

{$F+}
function AsynPro3WriteTransmit(Arg2: Pointer): Byte;
label Branch3;
var
  Total2: Longint;
  Num5: Word;
begin
  with PFields60(Arg2)^ do
  begin
    with PFields59(FieldPtr6)^ do
    begin
      UpdateAsynPro9(FieldWord14);
      if (AsynPro9GetAsynPro95 <> 9902) and (AsynPro3GetAsynPro3(Arg2) <> 0) then
      begin
        UpdateAsynPro9(9902);
        FieldValue37 := 14;
      end;
      if (FieldValue40 <> 0) or (AsynPro7GetAsynPro72(FieldData15) <> 0) then
      begin
        if FieldValue54 <> 0 then
        begin
          FieldCount18 := AsynPro7GetAsynPro73(FieldData11);
        end;
        AsynPro6UpdateAsynPro622(Arg2, 0, 0);
        if FieldValue37 = 10 then
        begin
          Num5 := AsynArea34;
        end
        else
        begin
          Num5 := FieldWord15;
        end;
        UpdateAsynPro7(FieldValue36, Num5);
        FieldValue40 := 0;
      end;
      case FieldValue37 of
        1, 4, 11, 13, 7, 8:
          begin
            if ClosArea157(FieldCount2) <> 0 then
            begin
              AsynPro3UpdateAsynPro315(Arg2);
              if AsynPro9GetAsynPro95 = 9902 then
              begin
                FieldValue37 := 14;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              UpdateAsynPro9(2923);
            end
            else
            begin
              UpdateAsynPro9(9938);
            end;
          end;
      end;
      case FieldValue37 of
        0:
          begin
            FieldValue22 := 0;
            Move(ZmodemReceiveValue, FieldValue8, 4);                    { Copy the data to the destination. }
            AsynPro3UpdateAsynPro310(Arg2);
            FillChar(FieldValue8, 32, 0);
            FieldPtr14 := nil;
            AsynPro3UpdateAsynPro312(Arg2, 0);
            FieldWord11 := 0;
            UpdateAsynPro7(FieldValue42, FieldWord2);
            FieldValue37 := 1;
            FieldValue26 := 0;
          end;
        1:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  case FieldValue28 of
                    1:
                      begin
                        AsynPro3UpdateAsynPro324(Arg2);
                        FieldValue37 := 2;
                      end;
                    14:
                      begin
                        FieldCount19 := FieldCount6;
                        AsynPro3UpdateAsynPro312(Arg2, 3);
                      end;
                    18:
                      begin
                        AsynPro3UpdateAsynPro312(Arg2, 6);
                      end;
                    0:
                      begin
                      end;
                  else
                    AsynPro3UpdateAsynPro312(Arg2, 6);
                  end;
                end;
              9938:
                begin
                end;
              9915, 2923:
                begin
                  Inc(FieldWord11);
                  Inc(FieldWord10);
                  if FieldWord11 > FieldWord16 then
                  begin
                    FaxCArea27(FieldCount2, 9934);
                    FieldValue37 := 14;
                  end
                  else
                  begin
                    AsynPro3UpdateAsynPro312(Arg2, 0);
                    UpdateAsynPro7(FieldValue42, FieldWord2);
                  end;
                end;
            end;
          end;
        2:
          begin
            if FieldData20(Longint(Arg2), FieldValue55) = 0 then
            begin
              FieldValue37 := 12;
              goto Branch3;
            end
            else
            begin
              FieldValue53 := 1;
            end;
            FieldData8 := StriHelpGetStriHelp12(FieldText);
            FieldData13(Longint(Arg2), 4);
            FieldData21(Longint(Arg2));
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              AsynPro3UpdateAsynPro37(Arg2);
              FieldValue37 := 14;
              goto Branch3;
            end;
            UpdateAsynPro7(FieldValue39, 1);
            FieldValue54 := 1;
            FieldPtr14 := nil;
            FieldValue58 := FieldValue9;
            if FieldValue11 <> 0 then
            begin
              FieldValue48 := 3;
            end;
            AsynPro3ClearAsynPro3(Arg2);
            FieldValue40 := 1;
            FieldValue37 := 3;
          end;
        3:
          begin
            AsynPro3UpdateAsynPro321(Arg2, 4);
            FieldValue50 := 107;
            AsynPro3UpdateAsynPro322(Arg2, PByte(FieldPtr11)^, FieldWord13);
            AsynPro3UpdateAsynPro323(Arg2);
            FieldPtr10 := nil;
            FieldPtr16 := nil;
            FieldWord11 := 0;
            UpdateAsynPro7(FieldValue42, FieldWord2);
            FieldValue37 := 4;
            FieldValue26 := 0;
          end;
        4:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  case FieldValue28 of
                    1:
                      begin
                      end;
                    13:
                      begin
                        Total2 := AsynPro6SetReset(Arg2, FieldText, 0);
                        if AsynPro9GetAsynPro95 = 0 then
                        begin
                          FieldCount19 := Total2;
                          AsynPro3UpdateAsynPro312(Arg2, 13);
                        end
                        else
                        begin
                          FieldValue37 := 14;
                        end;
                      end;
                    5:
                      begin
                        if FileArea42Value <> 0 then
                        begin
                          WriteLn('Skip file');                       { Finish the output line. }
                        end;
                        UpdateAsynPro9(9930);
                        AsynPro6UpdateAsynPro622(Arg2, 0, 0);
                        UpdateAsynPro9(0);
                        AsynPro6CloseClose(Arg2);
                        FieldData13(Longint(Arg2), 7);
                        FieldValue37 := 2;
                      end;
                    9:
                      begin
                        if FileArea42Value <> 0 then
                        begin
                          WriteLn('Position');                        { Finish the output line. }
                        end;
                        FieldCount14 := FieldCount6;
                        FieldCount3 := FieldCount14;
                        FieldCount10 := FieldCount14;
                        FieldCount9 := FieldCount7 - FieldCount3;
                        FieldValue37 := 5;
                      end;
                  end;
                end;
              9938:
                begin
                end;
              9915, 2923:
                begin
                  Inc(FieldWord11);
                  Inc(FieldWord10);
                  if FieldWord11 > FieldWord16 then
                  begin
                    FaxCArea27(FieldCount2, 2923);
                    FieldValue37 := 14;
                  end
                  else
                  begin
                    AsynPro3UpdateAsynPro321(Arg2, 4);
                    AsynPro3UpdateAsynPro323(Arg2);
                    UpdateAsynPro7(FieldValue42, FieldWord2);
                  end;
                end;
            end;
          end;
        5:
          begin
            if FileArea42Value <> 0 then
            begin
              WriteLn('Start transmit');                              { Finish the output line. }
            end;
            FieldWord21 := 0;
            FieldWord11 := 0;
            FieldCount19 := FieldCount14;
            AsynPro3UpdateAsynPro321(Arg2, 10);
            FieldValue37 := 6;
          end;
        6:
          begin
            if FieldValue17 <> 0 then
            begin
              Inc(FieldWord7);
              if FieldWord7 > 4 then
              begin
                FieldValue17 := 0;
                if ZmodemBlocksView[FieldData] > FieldWord3 then
                begin
                  FieldWord3 := ZmodemBlocksView[FieldData];
                end;
              end;
            end;
            FieldWord13 := FieldWord3;
            FieldValue56 := FieldData22(Longint(Arg2), PByte(FieldPtr11)^, FieldValue57);
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              FieldWord14 := AsynPro9GetAsynPro95;
              AsynPro3UpdateAsynPro37(Arg2);
              UpdateAsynPro9(FieldWord14);
              FieldValue37 := 14;
              goto Branch3;
            end;
            if FieldWord19 <> 0 then
            begin
              Inc(FieldWord21, FieldWord13);
            end;
            if FieldValue56 <> 0 then
            begin
              FieldValue50 := 104;
            end
            else if (FieldWord19 <> 0) and (FieldWord21 >= FieldWord19) then
            begin
              FieldValue50 := 107;
            end
            else
            begin
              FieldValue50 := 105;
            end;
            AsynPro3UpdateAsynPro322(Arg2, PByte(FieldPtr11)^, FieldWord13);
            FieldValue37 := 7;
            UpdateAsynPro7(FieldValue42, FieldWord17);
            FieldWord11 := 0;
          end;
        7:
          begin
            case AsynPro9GetAsynPro95 of
              9938:
                begin
                  if (SpeakerHzValue <> 0) or (FieldWord18 + 30 < DosUti24GetDosUti243(FieldCount2)) then
                  begin
                    if FileArea42Value <> 0 then
                    begin
                      WriteLn('Transmit block');                      { Finish the output line. }
                    end;
                    AsynPro3UpdateAsynPro323(Arg2);
                    if FieldValue56 <> 0 then
                    begin
                      FieldValue37 := 9;
                      FieldWord11 := 0;
                    end
                    else if FieldValue50 = 107 then
                    begin
                      UpdateAsynPro7(FieldValue42, FieldWord17);
                      FieldValue37 := 8;
                    end
                    else
                    begin
                      FieldValue37 := 6;
                    end;
                    FieldValue40 := 1;
                  end;
                end;
              9937:
                begin
                  case FieldValue28 of
                    16, 7:
                      begin
                        FaxCArea27(FieldCount2, 9902);
                        FieldValue37 := 14;
                      end;
                    9:
                      begin
                        if FileArea42Value <> 0 then
                        begin
                          WriteLn('Position');                        { Finish the output line. }
                        end;
                        Inc(FieldWord10);
                        FieldCount14 := FieldCount6;
                        FieldCount3 := FieldCount14;
                        FieldCount9 := FieldCount7 - FieldCount3;
                        if FieldWord3 > 256 then
                        begin
                          FieldWord3 := FieldWord3 shr 1;
                        end;
                        FieldValue17 := 1;
                        FieldWord7 := 0;
                        DosUti24UpdateDosUti2413(FieldCount2);
                        FieldValue37 := 5;
                      end;
                    3:
                      begin
                      end;
                    5, 1:
                      begin
                      end;
                  else
                    if FileArea42Value <> 0 then
                    begin
                      WriteLn('ZNak');                                { Finish the output line. }
                    end;
                    AsynPro3UpdateAsynPro321(Arg2, 6);
                  end;
                end;
              9915:
                begin
                  AsynPro3UpdateAsynPro321(Arg2, 6);
                end;
              2923:
                begin
                  if AsynPro7GetAsynPro72(FieldData18) <> 0 then
                  begin
                    FaxCArea27(FieldCount2, 2921);
                    FieldValue37 := 14;
                  end;
                end;
            end;
          end;
        8:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  case FieldValue28 of
                    16, 7:
                      begin
                        FaxCArea27(FieldCount2, 9902);
                        FieldValue37 := 14;
                      end;
                    3:
                      begin
                        FieldValue37 := 5;
                      end;
                    9:
                      begin
                        FieldCount14 := FieldCount6;
                        FieldCount3 := FieldCount14;
                        FieldCount9 := FieldCount7 - FieldCount3;
                        Inc(FieldWord10);
                        if FieldWord3 > 256 then
                        begin
                          FieldWord3 := FieldWord3 shr 1;
                        end;
                        FieldValue17 := 1;
                        FieldWord7 := 0;
                        DosUti24UpdateDosUti2413(FieldCount2);
                        FieldValue37 := 5;
                      end;
                  else
                    AsynPro3UpdateAsynPro321(Arg2, 6);
                  end;
                end;
              9915, 2923:
                begin
                  Inc(FieldWord10);
                  if FieldWord11 > AsynArea37 then
                  begin
                    FieldValue37 := 14;
                  end
                  else
                  begin
                    FieldValue37 := 5;
                  end;
                end;
            end;
          end;
        9:
          begin
            FieldCount19 := FieldCount14;
            AsynPro3UpdateAsynPro321(Arg2, 11);
            UpdateAsynPro7(FieldValue42, FieldWord17);
            FieldValue37 := 10;
            UpdateAsynPro7(FieldValue36, AsynArea34);
          end;
        10:
          begin
            if DosUti24GetDosUti242(FieldCount2) = 0 then
            begin
              FieldValue37 := 11;
              FieldValue26 := 0;
              UpdateAsynPro7(FieldValue42, FieldWord6);
            end
            else if AsynPro7GetAsynPro72(FieldData18) <> 0 then
            begin
              UpdateAsynPro9(2923);
              FieldValue37 := 14;
            end;
          end;
        11:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  case FieldValue28 of
                    16, 7:
                      begin
                        FaxCArea27(FieldCount2, 9902);
                        FieldValue37 := 14;
                      end;
                    9:
                      begin
                        FieldCount14 := FieldCount6;
                        FieldCount3 := FieldCount14;
                        FieldCount9 := FieldCount7 - FieldCount3;
                        if FieldWord3 > 256 then
                        begin
                          FieldWord3 := FieldWord3 shr 1;
                        end;
                        FieldValue17 := 1;
                        FieldWord7 := 0;
                        DosUti24UpdateDosUti2413(FieldCount2);
                        FieldValue37 := 5;
                      end;
                    3:
                      begin
                      end;
                    5, 1:
                      begin
                        AsynPro6CloseClose(Arg2);
                        UpdateAsynPro9(0);
                        FieldData13(Longint(Arg2), 5);
                        FieldValue37 := 2;
                      end;
                  else
                    AsynPro3UpdateAsynPro321(Arg2, 6);
                  end;
                end;
              9938:
                begin
                end;
              9915, 2923:
                begin
                  Inc(FieldWord11);
                  Inc(FieldWord10);
                  if FieldWord11 > AsynArea37 then
                  begin
                    FieldValue37 := 14;
                  end
                  else
                  begin
                    FieldValue37 := 9;
                  end;
                end;
            end;
          end;
        12:
          begin
            FieldCount19 := FieldCount14;
            if FileArea41 <> 0 then
            begin
              AsynPro3UpdateAsynPro312(Arg2, 8);
              UpdateAsynPro7(FieldValue42, FieldWord6);
            end;
            FieldWord11 := 0;
            FieldValue37 := 13;
            FieldValue26 := 0;
          end;
        13:
          begin
            if FileArea41 = 0 then
            begin
              FieldValue37 := 15;
              PortResult := 0;
            end
            else
            begin
              case AsynPro9GetAsynPro95 of
                9937:
                  begin
                    case FieldValue28 of
                      8:
                        begin
                          FaxCArea26(FieldCount2, 79);
                          FaxCArea26(FieldCount2, 79);
                          FieldValue37 := 15;
                        end;
                    else
                      UpdateAsynPro9(0);
                      FieldValue37 := 15;
                    end;
                  end;
                9938:
                  begin
                  end;
                9915, 2923:
                  begin
                    FieldValue37 := 15;
                    UpdateAsynPro9(0);
                  end;
              end;
            end;
          end;
        14:
          begin
            if FieldValue53 <> 0 then
            begin
              AsynPro6CloseClose(Arg2);
              FieldData13(Longint(Arg2), 6);
            end;
            FieldValue37 := 15;
            DosUti24UpdateDosUti2413(FieldCount2);
          end;
        15:
          begin
            DosUti24UpdateDosUti2412(FieldCount2);
            AsynPro6UpdateAsynPro617(Arg2);
            PFields38(FieldPtr)^.v := 0;
            FieldValue37 := 16;
            if (AsynPro9GetAsynPro95 = 0) and (FieldValue53 = 0) then
            begin
              UpdateAsynPro9(9906);
            end;
            FieldValue54 := 0;
          end;
      end;
    end;
    Branch3:
    case FieldValue37 of
      1, 4, 6, 7, 8, 10, 11, 13:
        begin
          AsynPro3WriteTransmit := 1;
        end;
      0, 2, 3, 5, 9, 12, 14, 15:
        begin
          AsynPro3WriteTransmit := 0;
        end;
      16:
        begin
          AsynPro3WriteTransmit := 2;
        end;
    end;
    if (AsynPro9GetAsynPro95 = 9937) or (AsynPro9GetAsynPro95 = 9938) then
    begin
      UpdateAsynPro9(0);
    end;
    if FieldValue26 = 6 then
    begin
      FieldValue26 := 0;
    end;
    FieldWord14 := AsynPro9GetAsynPro95;
  end;
end;

{$F+}
procedure AsynPro3UpdateAsynPro326(Arg2: Pointer);
begin
  with PFields62(Arg2)^ do
  begin
    with PFields61(FieldPtr6)^ do
    begin
      AsynPro3UpdateAsynPro325(Arg2);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      FieldValue37 := 0;
      repeat
        FieldData19(Longint(Arg2));
      until AsynPro3WriteTransmit(Arg2) = 2;
      AsynPro6UpdateAsynPro617(Arg2);
      PFields38(FieldPtr)^.v := 0;
    end;
  end;
end;

end.
