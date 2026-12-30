{ Fax Class 1/2 command layer. }
{$G+,A+}
unit FaxClass;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro8, AsynPro9, ApFax, DosUti24, AsynPro7, FaxData, AsynPr11,
  StriHelp;
type
  TView = record case Byte of 0: (Filler: array[1..1] of Byte; FieldValue: Byte);
    1: (Filler2: array[1..3] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..4] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..6] of Byte; FieldValue4: Byte);
    4: (Filler5: array[1..11] of Byte; FieldValue5: Byte);
    5: (Filler6: array[1..12] of Byte; FieldValue6: Byte);
    6: (Filler7: array[1..14] of Byte; FieldValue7: Byte);
    7: (Filler8: array[1..16] of Byte; FieldValue8: Byte);
    8: (Filler9: array[1..17] of Byte; FieldValue9: Byte);
    9: (Filler10: array[1..21] of Byte; FieldWord: Word);
    10: (Filler11: array[1..23] of Byte; FieldWord2: Word);
    11: (Filler12: array[1..25] of Byte; FieldWord3: Word);
    12: (Filler13: array[1..27] of Byte; FieldWord4: Word);
    13: (Filler14: array[1..35] of Byte; FieldWord5: Word);
    14: (Filler15: array[1..43] of Byte; FieldWord6: Word);
    15: (Filler16: array[1..45] of Byte; FieldWord7: Word);
    16: (Filler17: array[1..49] of Byte; FieldPtr: Pointer);
    17: (Filler18: array[1..57] of Byte; FieldPtr2: Pointer);
    18: (Filler19: array[1..61] of Byte; FieldValue10: Byte);
    19: (Filler20: array[1..65] of Byte; FieldCount: Longint);
    20: (Filler21: array[1..617] of Byte; FieldValue11: Byte);
    21: (Filler22: array[1..658] of Byte; FieldValue12: Byte) end;
  PFields = ^TView;
  TFields = record x: array[1..61] of Byte; v: Byte end;
  PFields2 = ^TFields;
  TView2 = record case Byte of 0: (Filler: array[1..617] of Byte; FieldValue11: Byte);
    1: (Filler2: array[1..617] of Byte; FieldText: String);
    2: (Filler3: array[1..617] of Byte; FieldData: TStr40);
    3: (Filler4: array[1..618] of Byte; FieldValue13: Byte) end;
  PFields3 = ^TView2;
  TFields2 = record x: array[1..4] of Byte; v: Pointer end;
  PFields4 = ^TFields2;
  TView3 = record case Byte of 0: (Filler: array[1..44] of Byte; FieldValue14: Byte) end;
  PFields5 = ^TView3;
  TView4 = record case Byte of 0: (Filler: Byte) end;
  PFields6 = ^TView4;
  TView5 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer) end;
  PFields7 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..12] of Byte; FieldValue15: Byte);
    1: (Filler2: array[1..53] of Byte; FieldCount2: Longint);
    2: (Filler3: array[1..57] of Byte; FieldCount3: Longint);
    3: (Filler4: array[1..65] of Byte; FieldPtr5: Pointer) end;
  PFields8 = ^TView6;
  TView7 = record case Byte of 0: (Filler: array[1..53] of Byte; FieldValue16: Byte);
    1: (Filler2: array[1..53] of Byte; FieldCount2: Longint);
    2: (Filler3: array[1..57] of Byte; FieldCount3: Longint);
    3: (Filler4: array[1..65] of Byte; FieldCount4: Longint) end;
  PFields9 = ^TView7;
  TFields3 = record x: array[1..121] of Byte; v: TCallBack34 end;
  PFields10 = ^TFields3;
  TView8 = record case Byte of 0: (Filler: array[1..65] of Byte; FieldCount4: Longint);
    1: (Filler2: array[1..65] of Byte; FieldPtr5: Pointer) end;
  PFields11 = ^TView8;
  TView9 = record case Byte of 0: (Filler: array[1..69] of Byte; FieldData2: TFile);
    1: (Filler2: array[1..489] of Byte; FieldWord8: Word);
    2: (Filler3: array[1..491] of Byte; FieldCount5: Longint) end;
  PFields12 = ^TView9;
  TView10 = record case Byte of 0: (Filler: array[1..197] of Byte; FieldText2: String) end;
  PFields13 = ^TView10;
  TView11 = record case Byte of 0: (Filler: array[1..65] of Byte; FieldCount4: Longint) end;
  PFields14 = ^TView11;
  TView12 = record case Byte of 0: (Filler: array[1..9] of Byte; FieldValue17: Byte);
    1: (Filler2: array[1..19] of Byte; FieldValue18: Byte);
    2: (Filler3: array[1..20] of Byte; FieldValue19: Byte);
    3: (Filler4: array[1..21] of Byte; FieldWord9: Word);
    4: (Filler5: array[1..197] of Byte; FieldValue20: Byte);
    5: (Filler6: array[1..699] of Byte; FieldValue21: Byte) end;
  PFields15 = ^TView12;
  TItems = array[0..64999] of Byte;
  TView13 = record case Byte of 0: (Filler: array[1..65] of Byte; FieldPtr5: Pointer);
    1: (Filler2: array[1..197] of Byte; FieldValue20: Byte);
    2: (Filler3: array[1..197] of Byte; FieldText3: String);
    3: (Filler4: array[1..699] of Byte; FieldData3: TByteArray8) end;
  PFields16 = ^TView13;
  TView14 = record case Byte of 0: (Filler: array[1..197] of Byte; FieldText3: String) end;
  PFields17 = ^TView14;
  TView15 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldPtr4: Pointer) end;
  PFields18 = ^TView15;
  TView16 = record case Byte of 0: (Filler: array[1..11] of Byte; FieldValue22: Byte);
    1: (Filler2: array[1..197] of Byte; FieldText3: String);
    2: (Filler3: array[1..617] of Byte; FieldValue23: Byte);
    3: (Filler4: array[1..617] of Byte; FieldText4: String) end;
  PFields19 = ^TView16;
  TView17 = record case Byte of 0: (Filler: array[1..14] of Byte; FieldValue7: Byte);
    1: (Filler2: array[1..27] of Byte; FieldWord4: Word) end;
  PFields20 = ^TView17;
  TFields4 = record x: array[1..27] of Byte; v: Word end;
  PFields21 = ^TFields4;
  TView18 = record case Byte of 0: (FieldValue24: Byte);
    1: (Filler2: array[1..1] of Byte; FieldValue25: Byte);
    2: (Filler3: array[1..18] of Byte; FieldWord10: Word);
    3: (Filler4: array[1..24] of Byte; FieldCount6: Longint);
    4: (Filler5: array[1..28] of Byte; FieldCount7: Longint) end;
  PFields22 = ^TView18;
  TView19 = record case Byte of 0: (Filler: array[1..65] of Byte; FieldCount4: Longint);
    1: (Filler2: array[1..489] of Byte; FieldWord8: Word) end;
  PFields23 = ^TView19;
  TFields5 = record x: array[1..66] of Byte; v: String end;
  PFields24 = ^TFields5;
  TView20 = record case Byte of 0: (Filler: array[1..3] of Byte; FieldValue2: Byte);
    1: (Filler2: array[1..4] of Byte; FieldValue3: Byte);
    2: (Filler3: array[1..49] of Byte; FieldCount8: Longint) end;
  PFields25 = ^TView20;
  TFields6 = record x: array[1..33] of Byte; v: Word end;
  PFields26 = ^TFields6;
  TItems2 = array[0..1] of Byte;
  TItems3 = array[0..32499] of TItems2;
  TView21 = record case Byte of 0: (Filler: array[1..3] of Byte; FieldData4: Shortint);
    1: (Filler2: array[1..17] of Byte; FieldValue26: Byte);
    2: (Filler3: array[1..31] of Byte; FieldWord11: Word);
    3: (Filler4: array[1..49] of Byte; FieldCount9: Longint) end;
  PFields27 = ^TView21;
  TItems4 = array[0..64293] of Byte;
  TItems5 = array[0..64287] of Byte;
  TItems6 = array[0..32499] of Word;
  TView22 = record case Byte of 0: (Filler: array[1..3] of Byte; FieldFlag: Boolean);
    1: (Filler2: array[1..4] of Byte; FieldValue3: Byte);
    2: (Filler3: array[1..15] of Byte; FieldValue27: Byte);
    3: (Filler4: array[1..17] of Byte; FieldValue9: Byte);
    4: (Filler5: array[1..27] of Byte; FieldWord4: Word);
    5: (Filler6: array[1..29] of Byte; FieldWord12: Word);
    6: (Filler7: array[1..49] of Byte; FieldCount8: Longint);
    7: (Filler8: array[1..706] of Byte; FieldData5: TItems4);
    8: (Filler9: array[1..712] of Byte; FieldData6: TItems5);
    9: (Filler10: array[1..713] of Byte; FieldValue28: Byte);
    10: (Filler11: array[1..714] of Byte; FieldValue29: Byte);
    11: (Filler12: array[1..715] of Byte; FieldValue30: Byte);
    12: (Filler13: array[1..716] of Byte; FieldValue31: Byte);
    13: (Filler14: array[1..717] of Byte; FieldFlag2: Boolean);
    14: (Filler15: array[1..718] of Byte; FieldFlag3: Boolean) end;
  PFields28 = ^TView22;
  TFields7 = record x: array[1..3] of Byte; v: Byte end;
  TFields8 = record x: array[1..1] of Byte; v: Byte end;
  TView23 = record case Byte of 0: (Filler: array[1..3] of Byte; FieldFlag: Boolean);
    1: (Filler2: array[1..4] of Byte; FieldValue3: Byte);
    2: (Filler3: array[1..17] of Byte; FieldValue9: Byte);
    3: (Filler4: array[1..49] of Byte; FieldCount8: Longint);
    4: (Filler5: array[1..208] of Byte; FieldValue32: Byte);
    5: (Filler6: array[1..212] of Byte; FieldValue33: Byte) end;
  PFields29 = ^TView23;
  TView24 = record case Byte of 0: (Filler: array[1..29] of Byte; FieldWord13: Word);
    1: (Filler2: array[1..706] of Byte; FieldData7: TItems4);
    2: (Filler3: array[1..712] of Byte; FieldData8: TItems5) end;
  PFields30 = ^TView24;
  TItems7 = array[0..64293] of Boolean;
  TItems8 = array[0..16249] of TStr3;
  TView25 = record case Byte of 0: (Filler: array[1..21] of Byte; FieldWord9: Word);
    1: (Filler2: array[1..29] of Byte; FieldWord13: Word);
    2: (Filler3: array[1..65] of Byte; FieldPtr5: Pointer);
    3: (Filler4: array[1..197] of Byte; FieldValue20: Byte);
    4: (Filler5: array[1..197] of Byte; FieldText3: String);
    5: (Filler6: array[1..699] of Byte; FieldValue21: Byte);
    6: (Filler7: array[1..699] of Byte; FieldData3: TByteArray8);
    7: (Filler8: array[1..706] of Byte; FieldData9: TItems7);
    8: (Filler9: array[1..706] of Byte; FieldData7: TItems4);
    9: (Filler10: array[1..707] of Byte; FieldValue34: Byte);
    10: (Filler11: array[1..708] of Byte; FieldValue35: Byte) end;
  PFields31 = ^TView25;
  TItems9 = array[0..64954] of Byte;
  TView26 = record case Byte of 0: (Filler: array[1..45] of Byte; FieldValue36: Byte);
    1: (Filler2: array[1..45] of Byte; FieldData10: TItems9) end;
  PFields32 = ^TView26;
  TView27 = record case Byte of 0: (Filler: array[1..3] of Byte; FieldData4: Shortint);
    1: (Filler2: array[1..15] of Byte; FieldValue37: Byte);
    2: (Filler3: array[1..17] of Byte; FieldValue26: Byte);
    3: (Filler4: array[1..29] of Byte; FieldWord13: Word);
    4: (Filler5: array[1..65] of Byte; FieldCount4: Longint);
    5: (Filler6: array[1..453] of Byte; FieldData11: TStr3) end;
  PFields33 = ^TView27;
  TView28 = record case Byte of 0: (Filler: array[1..27] of Byte; FieldWord14: Word);
    1: (Filler2: array[1..65] of Byte; FieldCount4: Longint) end;
  PFields34 = ^TView28;
  TItems10 = array[0..64933] of Byte;
  TItems11 = array[0..64802] of Byte;
  TView29 = record case Byte of 0: (Filler: array[1..14] of Byte; FieldWord15: Word);
    1: (Filler2: array[1..66] of Byte; FieldValue38: Byte);
    2: (Filler3: array[1..66] of Byte; FieldData12: TItems10) end;
  PFields35 = ^TView29;
  TView30 = record case Byte of 0: (FieldValue39: Byte);
    1: (Filler2: array[1..13] of Byte; FieldValue40: Byte);
    2: (Filler3: array[1..18] of Byte; FieldValue41: Byte);
    3: (Filler4: array[1..29] of Byte; FieldWord13: Word);
    4: (Filler5: array[1..197] of Byte; FieldValue20: Byte);
    5: (Filler6: array[1..197] of Byte; FieldText3: String);
    6: (Filler7: array[1..197] of Byte; FieldData13: TItems11);
    7: (Filler8: array[1..198] of Byte; FieldValue42: Byte);
    8: (Filler9: array[1..199] of Byte; FieldValue43: Byte);
    9: (Filler10: array[1..200] of Byte; FieldValue44: Byte);
    10: (Filler11: array[1..202] of Byte; FieldValue45: Byte);
    11: (Filler12: array[1..203] of Byte; FieldValue46: Byte);
    12: (Filler13: array[1..453] of Byte; FieldData11: TStr3) end;
  PFields36 = ^TView30;
  TView31 = record case Byte of 0: (FieldValue47: Byte);
    1: (FieldCount10: Longint);
    2: (Filler3: array[1..4] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..4] of Byte; FieldCount11: Longint);
    4: (Filler5: array[1..13] of Byte; FieldPtr6: Pointer);
    5: (Filler6: array[1..530] of Byte; FieldValue48: Byte) end;
  PFields37 = ^TView31;
  TView32 = record case Byte of 0: (FieldValue24: Byte);
    1: (Filler2: array[1..24] of Byte; FieldPtr7: Pointer);
    2: (Filler3: array[1..28] of Byte; FieldPtr8: Pointer);
    3: (Filler4: array[1..66] of Byte; FieldValue38: Byte);
    4: (Filler5: array[1..397] of Byte; FieldValue49: Byte);
    5: (Filler6: array[1..653] of Byte; FieldValue50: Byte);
    6: (Filler7: array[1..909] of Byte; FieldValue51: Byte) end;
  PFields38 = ^TView32;
  TView33 = record case Byte of 0: (Filler: array[1..537] of Byte; FieldValue52: Byte) end;
  PFields39 = ^TView33;
  TView34 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..11] of Byte; FieldWord16: Word);
    3: (Filler4: array[1..13] of Byte; FieldValue53: Byte);
    4: (Filler5: array[1..13] of Byte; FieldCount12: Longint);
    5: (Filler6: array[1..18] of Byte; FieldValue54: Byte) end;
  PFields40 = ^TView34;
  TView35 = record case Byte of 0: (FieldValue47: Byte);
    1: (Filler2: array[1..4] of Byte; FieldValue3: Byte);
    2: (Filler3: array[1..13] of Byte; FieldValue53: Byte);
    3: (Filler4: array[1..13] of Byte; FieldCount12: Longint) end;
  PFields41 = ^TView35;
  TView36 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldText5: String) end;
  PFields42 = ^TView36;
  TView37 = record case Byte of 0: (Filler: array[1..658] of Byte; FieldData14: TStr40) end;
  PFields43 = ^TView37;
  TView38 = record case Byte of 0: (Filler: array[1..31] of Byte; FieldWord11: Word);
    1: (Filler2: array[1..65] of Byte; FieldCount4: Longint);
    2: (Filler3: array[1..65] of Byte; FieldPtr5: Pointer) end;
  PFields44 = ^TView38;
  TItems12 = array[1..65000] of Byte;
  TView39 = record case Byte of 0: (Filler: array[1..24] of Byte; FieldCount6: Longint) end;
  PFields45 = ^TView39;
  TView40 = record case Byte of 0: (Filler: array[1..31] of Byte; FieldWord11: Word);
    1: (Filler2: array[1..65] of Byte; FieldCount4: Longint) end;
  PFields46 = ^TView40;
  TView41 = record case Byte of 0: (Filler: array[1..1185] of Byte; FieldValue55: Byte) end;
  PFields47 = ^TView41;
  TView42 = record case Byte of 0: (Filler: array[1..69] of Byte; FieldData2: TFile);
    1: (Filler2: array[1..457] of Byte; FieldValue56: Byte);
    2: (Filler3: array[1..537] of Byte; FieldText6: String);
    3: (Filler4: array[1..537] of Byte; FieldData15: TStr79) end;
  PFields48 = ^TView42;
  TView43 = record case Byte of 0: (Filler: array[1..1] of Byte; FieldValue25: Byte);
    1: (Filler2: array[1..18] of Byte; FieldWord10: Word);
    2: (Filler3: array[1..24] of Byte; FieldPtr7: Pointer);
    3: (Filler4: array[1..268] of Byte; FieldValue57: Byte) end;
  PFields49 = ^TView43;
  TView44 = record case Byte of 0: (Filler: array[1..8] of Byte; FieldValue58: Byte);
    1: (Filler2: array[1..10] of Byte; FieldValue59: Byte);
    2: (Filler3: array[1..15] of Byte; FieldValue37: Byte);
    3: (Filler4: array[1..65] of Byte; FieldCount4: Longint);
    4: (Filler5: array[1..69] of Byte; FieldData2: TFile);
    5: (Filler6: array[1..521] of Byte; FieldValue60: Byte);
    6: (Filler7: array[1..525] of Byte; FieldWord17: Word);
    7: (Filler8: array[1..537] of Byte; FieldText6: String) end;
  PFields50 = ^TView44;
  TView45 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..274] of Byte; FieldFile: Text);
    3: (Filler4: array[1..530] of Byte; FieldValue48: Byte) end;
  PFields51 = ^TView45;
  TView46 = record case Byte of 0: (Filler: array[1..5] of Byte; FieldValue61: Byte);
    1: (Filler2: array[1..19] of Byte; FieldValue18: Byte);
    2: (Filler3: array[1..20] of Byte; FieldValue19: Byte);
    3: (Filler4: array[1..33] of Byte; FieldWord18: Word);
    4: (Filler5: array[1..65] of Byte; FieldCount4: Longint);
    5: (Filler6: array[1..197] of Byte; FieldValue20: Byte);
    6: (Filler7: array[1..197] of Byte; FieldText3: String) end;
  PFields52 = ^TView46;
  TView47 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..17] of Byte; FieldValue9: Byte) end;
  PFields53 = ^TView47;
  PByte = ^Byte;
  PFields54 = ^TItems;
  TView48 = record case Byte of 0: (Filler: array[1..31] of Byte; FieldWord11: Word);
    1: (Filler2: array[1..37] of Byte; FieldWord19: Word);
    2: (Filler3: array[1..61] of Byte; FieldPtr9: Pointer);
    3: (Filler4: array[1..69] of Byte; FieldData2: TFile) end;
  PFields55 = ^TView48;
  TFields9 = record x: array[1..389] of Byte; v: Byte end;
  PPointer = ^Pointer;
  PFields56 = ^TFields9;
  TFields10 = record x: array[1..108] of Byte; v: Byte end;
  PFields57 = ^TFields10;
  TView49 = record case Byte of 0: (Filler: array[1..1] of Byte; FieldValue25: Byte);
    1: (Filler2: array[1..2] of Byte; FieldWord20: Word);
    2: (Filler3: array[1..4] of Byte; FieldWord21: Word);
    3: (Filler4: array[1..8] of Byte; FieldWord22: Word);
    4: (Filler5: array[1..10] of Byte; FieldWord23: Word);
    5: (Filler6: array[1..12] of Byte; FieldWord24: Word);
    6: (Filler7: array[1..14] of Byte; FieldWord15: Word);
    7: (Filler8: array[1..18] of Byte; FieldIndex: Integer);
    8: (Filler9: array[1..18] of Byte; FieldWord10: Word);
    9: (Filler10: array[1..20] of Byte; FieldWord25: Word);
    10: (Filler11: array[1..22] of Byte; FieldWord26: Word);
    11: (Filler12: array[1..24] of Byte; FieldCount6: Longint);
    12: (Filler13: array[1..24] of Byte; FieldPtr7: Pointer);
    13: (Filler14: array[1..28] of Byte; FieldCount7: Longint);
    14: (Filler15: array[1..44] of Byte; FieldValue14: Byte);
    15: (Filler16: array[1..45] of Byte; FieldText7: String);
    16: (Filler17: array[1..45] of Byte; FieldData16: TStr20);
    17: (Filler18: array[1..66] of Byte; FieldData17: TStr20);
    18: (Filler19: array[1..188] of Byte; FieldValue62: Byte);
    19: (Filler20: array[1..188] of Byte; FieldText8: String);
    20: (Filler21: array[1..268] of Byte; FieldValue57: Byte);
    21: (Filler22: array[1..268] of Byte; FieldText9: String);
    22: (Filler23: array[1..348] of Byte; FieldValue63: Byte);
    23: (Filler24: array[1..348] of Byte; FieldText10: String);
    24: (Filler25: array[1..389] of Byte; FieldValue64: Byte);
    25: (Filler26: array[1..389] of Byte; FieldData18: TByteArray8);
    26: (Filler27: array[1..1185] of Byte; FieldValue55: Byte) end;
  PFields58 = ^TView49;
  TView50 = record case Byte of 0: (FieldValue39: Byte);
    1: (Filler2: array[1..5] of Byte; FieldValue61: Byte);
    2: (Filler3: array[1..6] of Byte; FieldValue65: Byte);
    3: (Filler4: array[1..8] of Byte; FieldValue58: Byte);
    4: (Filler5: array[1..10] of Byte; FieldFlag4: Boolean);
    5: (Filler6: array[1..10] of Byte; FieldValue59: Byte);
    6: (Filler7: array[1..13] of Byte; FieldValue40: Byte);
    7: (Filler8: array[1..14] of Byte; FieldValue66: Byte);
    8: (Filler9: array[1..15] of Byte; FieldValue37: Byte);
    9: (Filler10: array[1..18] of Byte; FieldValue41: Byte);
    10: (Filler11: array[1..21] of Byte; FieldWord9: Word);
    11: (Filler12: array[1..23] of Byte; FieldWord27: Word);
    12: (Filler13: array[1..25] of Byte; FieldWord28: Word);
    13: (Filler14: array[1..31] of Byte; FieldWord11: Word);
    14: (Filler15: array[1..33] of Byte; FieldWord18: Word);
    15: (Filler16: array[1..37] of Byte; FieldValue67: Byte);
    16: (Filler17: array[1..37] of Byte; FieldWord19: Word);
    17: (Filler18: array[1..41] of Byte; FieldWord29: Word);
    18: (Filler19: array[1..43] of Byte; FieldIndex2: Integer);
    19: (Filler20: array[1..61] of Byte; FieldPtr9: Pointer);
    20: (Filler21: array[1..65] of Byte; FieldCount4: Longint);
    21: (Filler22: array[1..65] of Byte; FieldPtr5: Pointer);
    22: (Filler23: array[1..69] of Byte; FieldData2: TFile);
    23: (Filler24: array[1..197] of Byte; FieldValue20: Byte);
    24: (Filler25: array[1..197] of Byte; FieldText3: String);
    25: (Filler26: array[1..198] of Byte; FieldValue42: Byte);
    26: (Filler27: array[1..453] of Byte; FieldText11: String);
    27: (Filler28: array[1..457] of Byte; FieldValue56: Byte);
    28: (Filler29: array[1..489] of Byte; FieldWord8: Word);
    29: (Filler30: array[1..521] of Byte; FieldValue60: Byte);
    30: (Filler31: array[1..521] of Byte; FieldCount13: Longint);
    31: (Filler32: array[1..525] of Byte; FieldWord17: Word);
    32: (Filler33: array[1..658] of Byte; FieldText12: String);
    33: (Filler34: array[1..699] of Byte; FieldValue21: Byte);
    34: (Filler35: array[1..699] of Byte; FieldData3: TByteArray8) end;
  PFields59 = ^TView50;
  TView51 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..8] of Byte; FieldValue68: Byte);
    3: (Filler4: array[1..9] of Byte; FieldIndex3: Integer);
    4: (Filler5: array[1..9] of Byte; FieldWord30: Word);
    5: (Filler6: array[1..11] of Byte; FieldIndex4: Integer);
    6: (Filler7: array[1..13] of Byte; FieldPtr6: Pointer);
    7: (Filler8: array[1..17] of Byte; FieldValue9: Byte);
    8: (Filler9: array[1..17] of Byte; FieldData19: Shortint);
    9: (Filler10: array[1..18] of Byte; FieldValue54: Byte);
    10: (Filler11: array[1..18] of Byte; FieldText5: String);
    11: (Filler12: array[1..274] of Byte; FieldFile: Text);
    12: (Filler13: array[1..530] of Byte; FieldValue48: Byte);
    13: (Filler14: array[1..531] of Byte; FieldValue69: Byte) end;
  PFields60 = ^TView51;
  TView52 = record case Byte of 0: (Filler: array[1..12] of Byte; FieldWord24: Word);
    1: (Filler2: array[1..14] of Byte; FieldWord15: Word);
    2: (Filler3: array[1..32] of Byte; FieldCount14: Longint);
    3: (Filler4: array[1..40] of Byte; FieldCount15: Longint);
    4: (Filler5: array[1..44] of Byte; FieldValue14: Byte) end;
  PFields61 = ^TView52;
  TView53 = record case Byte of 0: (Filler: array[1..11] of Byte; FieldValue22: Byte);
    1: (Filler2: array[1..65] of Byte; FieldPtr5: Pointer);
    2: (Filler3: array[1..457] of Byte; FieldValue56: Byte);
    3: (Filler4: array[1..617] of Byte; FieldValue23: Byte);
    4: (Filler5: array[1..617] of Byte; FieldText4: String) end;
  PFields62 = ^TView53;
  TView54 = record case Byte of 0: (FieldValue47: Byte);
    1: (FieldCount10: Longint);
    2: (Filler3: array[1..4] of Byte; FieldValue3: Byte);
    3: (Filler4: array[1..4] of Byte; FieldCount11: Longint) end;
  PFields63 = ^TView54;
  TView55 = record case Byte of 0: (FieldValue24: Byte);
    1: (Filler2: array[1..18] of Byte; FieldWord10: Word) end;
  PFields64 = ^TView55;
  TView56 = record case Byte of 0: (Filler: array[1..35] of Byte; FieldWord31: Word);
    1: (Filler2: array[1..457] of Byte; FieldValue56: Byte);
    2: (Filler3: array[1..521] of Byte; FieldValue60: Byte) end;
  PFields65 = ^TView56;
  TView57 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..8] of Byte; FieldValue68: Byte);
    3: (Filler4: array[1..9] of Byte; FieldValue70: Byte);
    4: (Filler5: array[1..10] of Byte; FieldValue71: Byte);
    5: (Filler6: array[1..12] of Byte; FieldValue6: Byte);
    6: (Filler7: array[1..13] of Byte; FieldValue53: Byte) end;
  PFields66 = ^TView57;
  TView58 = record case Byte of 0: (FieldValue47: Byte);
    1: (Filler2: array[1..4] of Byte; FieldValue3: Byte) end;
  PFields67 = ^TView58;
  TView59 = record case Byte of 0: (Filler: array[1..44] of Byte; FieldValue14: Byte);
    1: (Filler2: array[1..45] of Byte; FieldText7: String) end;
  PFields68 = ^TView59;
  TView60 = record case Byte of 0: (Filler: array[1..11] of Byte; FieldValue22: Byte);
    1: (Filler2: array[1..16] of Byte; FieldValue72: Byte);
    2: (Filler3: array[1..65] of Byte; FieldCount4: Longint);
    3: (Filler4: array[1..617] of Byte; FieldValue23: Byte);
    4: (Filler5: array[1..617] of Byte; FieldText4: String) end;
  PFields69 = ^TView60;
  TView61 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldWord10: Word);
    1: (Filler2: array[1..24] of Byte; FieldPtr7: Pointer);
    2: (Filler3: array[1..66] of Byte; FieldValue38: Byte);
    3: (Filler4: array[1..188] of Byte; FieldValue62: Byte);
    4: (Filler5: array[1..348] of Byte; FieldValue63: Byte) end;
  PFields70 = ^TView61;
  TView62 = record case Byte of 0: (Filler: array[1..1] of Byte; FieldValue73: Byte);
    1: (Filler2: array[1..11] of Byte; FieldValue22: Byte);
    2: (Filler3: array[1..21] of Byte; FieldWord9: Word);
    3: (Filler4: array[1..197] of Byte; FieldValue20: Byte);
    4: (Filler5: array[1..537] of Byte; FieldValue52: Byte);
    5: (Filler6: array[1..699] of Byte; FieldValue21: Byte) end;
  PFields71 = ^TView62;
  TView63 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..9] of Byte; FieldValue70: Byte);
    3: (Filler4: array[1..11] of Byte; FieldValue5: Byte);
    4: (Filler5: array[1..13] of Byte; FieldValue53: Byte) end;
  PFields72 = ^TView63;
  TView64 = record case Byte of 0: (Filler: array[1..45] of Byte; FieldWord7: Word) end;
  PFields73 = ^TView64;
  TView65 = record case Byte of 0: (Filler: array[1..16] of Byte; FieldValue8: Byte) end;
  PFields74 = ^TView65;
  TView66 = record case Byte of 0: (Filler: array[1..8] of Byte; FieldValue68: Byte) end;
  PFields75 = ^TView66;
  TView67 = record case Byte of 0: (Filler: array[1..35] of Byte; FieldWord31: Word);
    1: (Filler2: array[1..61] of Byte; FieldPtr9: Pointer);
    2: (Filler3: array[1..65] of Byte; FieldCount4: Longint);
    3: (Filler4: array[1..69] of Byte; FieldData2: TFile) end;
  PFields76 = ^TView67;
  TView68 = record case Byte of 0: (Filler: array[1..35] of Byte; FieldWord31: Word);
    1: (Filler2: array[1..61] of Byte; FieldPtr9: Pointer) end;
  PFields77 = ^TView68;
  TView69 = record case Byte of 0: (Filler: array[1..21] of Byte; FieldWord9: Word);
    1: (Filler2: array[1..65] of Byte; FieldCount4: Longint);
    2: (Filler3: array[1..699] of Byte; FieldValue21: Byte);
    3: (Filler4: array[1..699] of Byte; FieldData3: TByteArray8) end;
  PFields78 = ^TView69;
  TView70 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..10] of Byte; FieldValue71: Byte) end;
  PFields79 = ^TView70;
  TView71 = record case Byte of 0: (Filler: array[1..6] of Byte; FieldCount16: Longint);
    1: (Filler2: array[1..10] of Byte; FieldData20: TStr20) end;
  TView72 = record case Byte of 0: (Filler: array[1..45] of Byte; FieldText7: String) end;
  PFields80 = ^TView72;
  TView73 = record case Byte of 0: (Filler: array[1..69] of Byte; FieldData2: TFile);
    1: (Filler2: array[1..457] of Byte; FieldValue56: Byte);
    2: (Filler3: array[1..457] of Byte; FieldData21: TView71) end;
  PFields81 = ^TView73;
  TView74 = record case Byte of 0: (Filler: array[1..69] of Byte; FieldData2: TFile) end;
  PFields82 = ^TView74;
  TView75 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..12] of Byte; FieldValue6: Byte) end;
  PFields83 = ^TView75;
  TView76 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldWord10: Word);
    1: (Filler2: array[1..66] of Byte; FieldText13: String);
    2: (Filler3: array[1..188] of Byte; FieldText8: String);
    3: (Filler4: array[1..188] of Byte; FieldData22: TStr79) end;
  PFields84 = ^TView76;
  TView77 = record case Byte of 0: (Filler: array[1..69] of Byte; FieldData2: TFile);
    1: (Filler2: array[1..457] of Byte; FieldValue56: Byte);
    2: (Filler3: array[1..463] of Byte; FieldCount17: Longint);
    3: (Filler4: array[1..467] of Byte; FieldData23: TStr20);
    4: (Filler5: array[1..489] of Byte; FieldWord8: Word);
    5: (Filler6: array[1..491] of Byte; FieldCount5: Longint) end;
  PFields85 = ^TView77;
  TView78 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldWord10: Word);
    1: (Filler2: array[1..24] of Byte; FieldCount6: Longint) end;
  PFields86 = ^TView78;
  TView79 = record case Byte of 0: (Filler: array[1..489] of Byte; FieldWord8: Word);
    1: (Filler2: array[1..521] of Byte; FieldValue60: Byte);
    2: (Filler3: array[1..521] of Byte; FieldCount13: Longint) end;
  PFields87 = ^TView79;
  TView80 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldWord32: Word) end;
  PFields88 = ^TView80;
  TView81 = record case Byte of 0: (Filler: array[1..6] of Byte; FieldWord33: Word);
    1: (Filler2: array[1..10] of Byte; FieldWord23: Word);
    2: (Filler3: array[1..12] of Byte; FieldWord24: Word);
    3: (Filler4: array[1..14] of Byte; FieldWord15: Word);
    4: (Filler5: array[1..18] of Byte; FieldWord10: Word);
    5: (Filler6: array[1..24] of Byte; FieldCount6: Longint);
    6: (Filler7: array[1..24] of Byte; FieldPtr7: Pointer);
    7: (Filler8: array[1..44] of Byte; FieldValue14: Byte);
    8: (Filler9: array[1..66] of Byte; FieldValue38: Byte);
    9: (Filler10: array[1..66] of Byte; FieldText13: String);
    10: (Filler11: array[1..66] of Byte; FieldData17: TStr20);
    11: (Filler12: array[1..188] of Byte; FieldValue62: Byte);
    12: (Filler13: array[1..188] of Byte; FieldText8: String);
    13: (Filler14: array[1..348] of Byte; FieldValue63: Byte);
    14: (Filler15: array[1..389] of Byte; FieldValue64: Byte);
    15: (Filler16: array[1..389] of Byte; FieldData18: TByteArray8) end;
  PFields89 = ^TView81;
  TView82 = record case Byte of 0: (FieldValue39: Byte);
    1: (Filler2: array[1..1] of Byte; FieldValue73: Byte);
    2: (Filler3: array[1..2] of Byte; FieldFlag5: Boolean);
    3: (Filler4: array[1..2] of Byte; FieldValue74: Byte);
    4: (Filler5: array[1..3] of Byte; FieldValue75: Byte);
    5: (Filler6: array[1..5] of Byte; FieldValue61: Byte);
    6: (Filler7: array[1..7] of Byte; FieldValue76: Byte);
    7: (Filler8: array[1..14] of Byte; FieldValue66: Byte);
    8: (Filler9: array[1..18] of Byte; FieldValue41: Byte);
    9: (Filler10: array[1..21] of Byte; FieldWord9: Word);
    10: (Filler11: array[1..25] of Byte; FieldWord28: Word);
    11: (Filler12: array[1..33] of Byte; FieldWord18: Word);
    12: (Filler13: array[1..35] of Byte; FieldWord31: Word);
    13: (Filler14: array[1..39] of Byte; FieldWord34: Word);
    14: (Filler15: array[1..45] of Byte; FieldIndex5: Integer);
    15: (Filler16: array[1..47] of Byte; FieldIndex6: Integer);
    16: (Filler17: array[1..47] of Byte; FieldWord35: Word);
    17: (Filler18: array[1..65] of Byte; FieldCount4: Longint);
    18: (Filler19: array[1..65] of Byte; FieldPtr5: Pointer);
    19: (Filler20: array[1..69] of Byte; FieldData2: TFile);
    20: (Filler21: array[1..197] of Byte; FieldValue20: Byte);
    21: (Filler22: array[1..197] of Byte; FieldText3: String);
    22: (Filler23: array[1..198] of Byte; FieldValue42: Byte);
    23: (Filler24: array[1..453] of Byte; FieldText11: String);
    24: (Filler25: array[1..521] of Byte; FieldValue60: Byte);
    25: (Filler26: array[1..525] of Byte; FieldWord17: Word);
    26: (Filler27: array[1..537] of Byte; FieldValue52: Byte);
    27: (Filler28: array[1..699] of Byte; FieldValue21: Byte);
    28: (Filler29: array[1..699] of Byte; FieldData3: TByteArray8) end;
  PFields90 = ^TView82;
  TView83 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..8] of Byte; FieldValue68: Byte);
    3: (Filler4: array[1..9] of Byte; FieldValue70: Byte);
    4: (Filler5: array[1..10] of Byte; FieldValue71: Byte);
    5: (Filler6: array[1..11] of Byte; FieldValue5: Byte);
    6: (Filler7: array[1..12] of Byte; FieldValue6: Byte);
    7: (Filler8: array[1..12] of Byte; FieldData24: Shortint) end;
  PFields91 = ^TView83;
  TView84 = record case Byte of 0: (Filler: array[1..12] of Byte; FieldWord24: Word);
    1: (Filler2: array[1..44] of Byte; FieldValue14: Byte);
    2: (Filler3: array[1..45] of Byte; FieldText7: String) end;
  PFields92 = ^TView84;
  TView85 = record case Byte of 0: (Filler: array[1..11] of Byte; FieldValue22: Byte);
    1: (Filler2: array[1..16] of Byte; FieldValue72: Byte);
    2: (Filler3: array[1..27] of Byte; FieldWord14: Word);
    3: (Filler4: array[1..29] of Byte; FieldWord13: Word);
    4: (Filler5: array[1..65] of Byte; FieldPtr5: Pointer);
    5: (Filler6: array[1..617] of Byte; FieldValue23: Byte);
    6: (Filler7: array[1..617] of Byte; FieldText4: String) end;
  PFields93 = ^TView85;
  TView86 = record case Byte of 0: (FieldPtr3: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..12] of Byte; FieldValue6: Byte);
    3: (Filler4: array[1..13] of Byte; FieldValue53: Byte) end;
  PFields94 = ^TView86;
var
  AsynArea87View: TCallBack33 absolute AsynArea87;
  FaxSignatureView: TCharArray6 absolute FaxSignature;
  FaxCArea19Word: Word absolute FaxCArea19;
  FaxSignatureValue: Byte absolute FaxSignature;
  FaxScanTimesView: TItems3 absolute FaxScanTimes;
  FaxRateTailView: TItems6 absolute FaxRateTail;
  FaxRateTextView: TItems8 absolute FaxRateText;
  FaxScanCodesView: TItems3 absolute FaxScanCodes;
function FaxClassGetFaxClass20(Arg: Byte): Byte;
procedure FaxClassUpdateFaxClass40(var Arg2; Arg: Longint);
procedure FaxClassUpdateFaxClass41(var Arg);
procedure FaxClassUpdateFaxClass42(Arg2: Pointer; Arg: String);
function GetFaxClass(Arg3: Pointer; Arg: Byte): Byte;
procedure SetFaxClass3(Arg3: Pointer; Arg: Byte);
procedure FaxClassUpdateFaxClass43(Arg4: Pointer; Arg2: Longint; Arg: Longint);
function FaxClassGetFaxClass21(Arg: Pointer): Byte;
function FaxClassReadBlock(Arg3: Pointer; Arg: Word): Word;
function FaxClassFindText(Arg: Pointer): Byte;
function FaxClassFindText2(Arg: Pointer): Byte;
function FaxClassFindTextCarrier(Arg: Pointer): Byte;
function FaxClassFindTextError(Arg: Pointer): Byte;
function FaxClassFindText3(Arg: Pointer): Byte;
function FaxClassCopyText(Arg: Pointer): Word;
function FaxClassSetStatus3(Arg5: Pointer; var Arg3; Arg: Word): Byte;
procedure FaxClassStartTimer(Arg: Pointer);
procedure ProcessFaxClass(Arg2: Pointer; Arg: String);
procedure RunFaxClass2(Arg2: Pointer; Arg: String);
procedure RunFaxClass3(Arg2: Pointer; Arg: String);
procedure RunFaxClass4(Arg: Pointer);
procedure RunFaxClass5(Arg: Pointer);
function FaxClassSetStatus4(Arg2: Pointer; Arg: String): Byte;
procedure FaxClassUpdateFaxClass44(Arg: Pointer);
function FaxClassFindText4(Arg6: Pointer; var Arg5; var Arg3; Arg: Byte): Byte;
function FaxClassGetFaxClass22(Arg7: Pointer; var Arg6; var Arg5; var Arg3; Arg: Byte): Byte;
function FaxClassCopyText2(Arg8: Pointer; var Arg9; var Arg7: OpenString; var Arg4: OpenString; var Arg3: OpenString;
  Arg: Byte): Byte;
procedure DispatchFaxClass(Arg4: Pointer; var Arg2; var Arg);
procedure FaxClassUpdateFaxClass45(Arg5: Pointer; Arg3: Longint; Arg: Byte);
function GetFaxClass2(Arg: Pointer): Byte;
procedure SetFaxClass5(Arg10: Pointer; var Arg11; var Arg4; var Arg2; var Arg);
function FaxClassGetFaxClass23(Arg: Pointer): TStr20;
procedure FaxClassUpdateFaxClass46(Arg11: Pointer; var Arg4; var Arg2; var Arg);
function FaxClassGetFaxClass24(Arg: Pointer): Word;
procedure SetFaxClass7(Arg: Pointer);
procedure FaxClassClearBuffer(Arg5: Pointer; Arg2: Byte; Arg3: Byte; Arg: Byte);
procedure DispatchFaxClass2(Arg2: Pointer; Arg: String);
function GetFaxClass5(Arg: Pointer): Byte;
procedure FaxClassSetStatus5(Arg3: Pointer; Arg: Byte);
procedure FaxClassUpdateFaxClass47(Arg3: Pointer; Arg: Byte);
procedure FaxClassUpdateFaxClass48(Arg: Pointer);
procedure FaxClassUpdateFaxClass49(Arg3: Pointer; Arg: Byte);
procedure ProcessFaxClass2(Arg: Pointer);
procedure DispatchFaxClass3(Arg3: Pointer; Arg: Byte);
procedure ProcessFaxClass3(Arg: Pointer);
procedure FaxClassUpdateFaxClass50(Arg: Pointer);
function FaxClassGetFaxClass25(Arg2: Pointer; var Arg): Byte;
procedure FaxClassSetStatus7(var Arg4; Arg2: TStr20; Arg: Longint);
procedure FaxClassUpdateFaxClass51(var Arg);
procedure FaxClassUpdateFaxClass52(Arg2: Pointer; Arg: String);
procedure FaxClassUpdateFaxClass53(Arg2: Pointer; Arg: String);
procedure ProcessFaxClass5(Arg3: Pointer; Arg: Word);
procedure FaxClassUpdateFaxClass54(Arg5: Pointer; var Arg3; Arg: Word);
procedure PollFaxClass(Arg5: Pointer; var Arg3; Arg: Word);
function FaxClassReadBlock2(Arg2: Pointer; Arg: TStr79): Word;
function FaxClassReadBlock3(Arg: Pointer): Byte;
function RunFaxClass10(Arg: Pointer): Byte;
procedure FaxClassSetStatus8(Arg: Pointer);
procedure FaxClassClearFaxClass5(var Arg4; Arg2: TStr20; Arg: Longint);
procedure FreeFaxClass3(var Arg);
function GetFaxClass6(Arg: Pointer): Byte;
procedure FaxClassUpdateFaxClass55(Arg: Pointer);
procedure FaxClassUpdateFaxClass56(Arg3: Pointer; Arg: Word);
procedure FaxClassUpdateFaxClass57(Arg3: Pointer; Arg: Byte);
procedure FaxClassUpdateFaxClass58(Arg3: Pointer; Arg: Byte);
procedure FaxClassWriteBlock(Arg: Pointer);
function RunFaxClass11(Arg: Pointer): Byte;
function FaxClassWriteBlock2(Arg: Pointer): Word;
function FaxClassWriteBlock3(Arg5: Pointer; Arg2: Word; var Arg): Word;
function RunFaxClass12(Arg: Pointer): Byte;
procedure FaxClassSetStatus12(Arg: Pointer);
implementation

{$F+}
function FaxClassGetFaxClass20(Arg: Byte): Byte; assembler;
asm
  mov dl,byte ptr Arg
  xor ax,ax
  mov cx,8
@@Temp:
  shr dl,1
  rcl al,1
  loop @@Temp
end;

{$F+}
procedure FaxClassUpdateFaxClass40(var Arg2; Arg: Longint);
begin
  if GetAsynPr11(Byte(Arg2), 719) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      if GetAsynPr11(FieldValue10, 4096) = 0 then
      begin
        UpdateAsynPro9(8);
        FaxClassUpdateFaxClass41(Byte(Arg2));
      end
      else
      begin
        FieldCount := Arg;
        FieldValue4 := 1;
        FieldValue11 := 0;
        FieldValue12 := 0;
        FieldWord6 := FileArea9;
        FieldWord4 := 9600;
        FieldValue7 := 48;
        FieldWord7 := 1;
        FieldWord5 := 0;
        FieldWord := PathArea;
        FieldWord2 := FaxCArea9;
        FieldWord3 := ClosArea29;
        FieldValue := 0;
        FieldValue8 := 48;
        FieldPtr := nil;
        FieldValue9 := 0;
        FieldValue2 := 0;
        FieldValue3 := 0;
        FieldValue5 := 0;
        FieldValue6 := 0;
        FieldPtr2 := nil;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass41(var Arg);
var
  Temp2: TByteArray4;
begin
  UpdateAsynPr11(PFields2(Pointer(Arg))^.v, 4096);
  UpdateAsynPr11(Byte(Arg), 719);
end;

{$F+}
procedure FaxClassUpdateFaxClass42(Arg2: Pointer; Arg: String);
var
  Temp3: TByteArray4;
begin
  with PFields3(PFields4(Arg2)^.v)^ do
  begin
    FieldData := StriHelpGetStriHelp12(Arg);
    if (FieldValue11 <> 0) and (FieldValue13 <> 65) then
    begin
      FieldData := 'AT'+FieldText;
    end;
  end;
end;

{$F+}
function GetFaxClass(Arg3: Pointer; Arg: Byte): Byte;
var
  Value: Byte;
  Value2: Byte;
  Temp2: TByteArray1;
begin
  with PFields7(Arg3)^ do
  begin
    with PFields6(FieldPtr4)^ do
    begin
      with PFields5(FieldPtr3)^ do
      begin
        if Arg = 1 then
        begin
          if FaxClassFindText4(Arg3, Value, Value2, 0) <> 0 then
          begin
            if Value2 <> 0 then
            begin
              FieldValue14 := 3;
            end
            else if Value <> 0 then
            begin
              FieldValue14 := 2;
            end
            else
            begin
              FieldValue14 := 0;
            end;
          end
          else
          begin
            FieldValue14 := 0;
          end;
        end
        else
        begin
          FieldValue14 := Arg;
        end;
        GetFaxClass := FieldValue14;
      end;
    end;
  end;
end;

{$F+}
procedure SetFaxClass3(Arg3: Pointer; Arg: Byte);
begin
  with PFields7(Arg3)^ do
  begin
    with PFields8(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        if Arg <> 0 then
        begin
          if (FieldCount3<>0) and (FieldValue15 <> 0) then
          begin
            AsynPro7UpdateAsynPro73(FaxCArea21);
            UpdateDosUti24(FieldPtr5, FieldCount2);
            FieldValue15 := 0;
          end;
        end
        else if (FieldCount3<>0) and (FieldValue15 = 0) then
        begin
          AsynPro7UpdateAsynPro73(FaxCArea21);
          UpdateDosUti24(FieldPtr5, FieldCount3);
          FieldValue15 := 1;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass43(Arg4: Pointer; Arg2: Longint; Arg: Longint);
var
  Value3: Byte;
  Value: Byte;
  Value2: Byte;
  Temp2: TByteArray1;
begin
  with PFields7(Arg4)^ do
  begin
    with PFields9(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FieldCount3 := Arg2;
        if Arg=0 then
        begin
          AsynArea87View(FieldCount4, FieldValue16, Value3, Value, Value2, 0);
        end
        else
        begin
          FieldCount2 := Arg;
        end;
      end;
    end;
  end;
  SetFaxClass3(Arg4, 0);
end;

{$F+}
function FaxClassGetFaxClass21(Arg: Pointer): Byte;
var
  Value: TByteArray1;
begin
  with PFields7(Arg)^ do
  begin
    with PFields11(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        if PFields10(FieldPtr5)^.v <> 0 then
        begin
          FaxCArea27(FieldCount4, 2926);
          FaxClassGetFaxClass21 := 1;
        end
        else
        begin
          FaxClassGetFaxClass21 := 0;
        end;
      end;
    end;
  end;
end;

{$F+}
function FaxClassReadBlock(Arg3: Pointer; Arg: Word): Word;
var
  Temp2: Word;
  Value4: Longint;
  Num: Word;
  Num2: TByteArray16;
  Value5: Byte absolute Num2;
  Total: Longint absolute Num2;
begin
  with PFields7(Arg3)^ do
  begin
    with PFields12(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FaxClassReadBlock := 100;
        if (Arg = 0) or (Arg > FieldWord8) then
        begin
          Exit;
        end;
        Seek(FieldData2, FieldCount5);                                { Position the file before the next transfer. }
        Num := IOResult;
        if Num <> 0 then
        begin
          FaxClassReadBlock := Num;
        end
        else
        begin
          if Arg > 1 then
          begin
            for Temp2 := 1 to Arg - 1 do
            begin
              BlockRead(FieldData2, Value5, 16);                      { Read the next block. }
              Num := IOResult;
              if Num <> 0 then
              begin
                FaxClassReadBlock := Num;
                Exit;
              end;
              Value4 := FilePos(FieldData2);
              Inc(Value4, Total);
              Seek(FieldData2, Value4);
              Num := IOResult;                                        { Check the file operation. }
              if Num <> 0 then
              begin
                FaxClassReadBlock := Num;
                Exit;
              end;
            end;
          end;
          FaxClassReadBlock := Num;
        end;
      end;
    end;
  end;
end;

{$F+}
function FaxClassFindText(Arg: Pointer): Byte;
var
  Value6: TByteArray5;
begin
  with PFields13(PFields4(Arg)^.v)^ do
  begin
    FaxClassFindText := Ord(Integer(Pos('OK', FieldText2)) > 0);      { Locate the text in the string. }
  end;
end;

{$F+}
function FaxClassFindText2(Arg: Pointer): Byte;
var
  Value6: TByteArray5;
begin
  with PFields13(PFields4(Arg)^.v)^ do
  begin
    { Locate the text in the string. }
    FaxClassFindText2 := Ord(Integer(Pos('CONNECT', FieldText2)) > 0);
  end;
end;

{$F+}
function FaxClassFindTextCarrier(Arg: Pointer): Byte;
var
  Value6: TByteArray5;
begin
  with PFields13(PFields4(Arg)^.v)^ do
  begin
    { Locate the text in the string. }
    FaxClassFindTextCarrier := Ord(Integer(Pos('CARRIER', FieldText2)) > 0);
  end;
end;

{$F+}
function FaxClassFindTextError(Arg: Pointer): Byte;
var
  Value6: TByteArray5;
begin
  with PFields13(PFields4(Arg)^.v)^ do
  begin
    { Locate the text in the string. }
    FaxClassFindTextError := Ord(Integer(Pos('ERROR', FieldText2)) > 0);
  end;
end;

{$F+}
function FaxClassFindText3(Arg: Pointer): Byte;
var
  Value6: TByteArray5;
begin
  with PFields13(PFields4(Arg)^.v)^ do
  begin
    { Locate the text in the string. }
    FaxClassFindText3 := Ord(Integer(Pos('FHNG', FieldText2)) > 0);
  end;
end;

{$F+}
function FaxClassCopyText(Arg: Pointer): Word;
var
  Dispatch5: TStr21;
  Num2: Word;
  Value7: Byte;
  Temp4: TByteArray3;
  Temp5: TByteArray4;
  Temp6: TStr20 absolute Dispatch5;
  Idx: Integer absolute Temp4;
begin
  with PFields13(PFields4(Arg)^.v)^ do
  begin
    Value7 := Pos(':', FieldText2);                                   { Locate the text in the string. }
    if Value7 <> 0 then
    begin
      Temp6 := Copy(FieldText2, Value7 + 1, 3);
      Temp6 := ApFaxGetApFax24(Dispatch5);
      Num2 := 0;
      Val(Dispatch5, Num2, Idx);
      FaxClassCopyText := Num2;
    end
    else
    begin
      FaxClassCopyText := 0;
    end;
  end;
end;

{$F+}
function FaxClassSetStatus3(Arg5: Pointer; var Arg3; Arg: Word): Byte;
var
  Value: Byte;
begin
  with PFields7(Arg5)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FaxClassSetStatus3 := 0;
        UpdateAsynPro9(0);
        while ClosArea157(FieldCount4) <> 0 do
        begin
          ClosArea156(FieldCount4, Value);
          if Value = 13 then
          begin
            if Byte(Arg3) <> 0 then
            begin
              FaxClassSetStatus3 := 1;
              Break;
            end;
          end
          else if Value >= 32 then
          begin
            ApFaxCopyData(Byte(Arg3), Arg, Value);
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassStartTimer(Arg: Pointer);
begin
  with PFields7(Arg)^ do
  begin
    with PFields15(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FieldValue20 := 0;
        FieldValue18 := 0;
        FieldValue19 := 0;
        FieldValue17 := 1;
        UpdateAsynPro7(FieldValue21, FieldWord9);
      end;
    end;
  end;
end;

{$F+}
procedure ProcessFaxClass(Arg2: Pointer; Arg: String);
var
  Temp7: Word;
  Value8: Byte absolute Arg;
  Temp8: TItems absolute Arg;
begin
  with PFields7(Arg2)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        for Temp7 := 1 to Value8 do
        begin
          AsynPro7UpdateAsynPro73(FaxCArea20);
          FaxCArea26(FieldCount4, Temp8[Temp7]);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure RunFaxClass2(Arg2: Pointer; Arg: String);
var
  Temp7: TByteArray2;
begin
  with PFields7(Arg2)^ do
  begin
    with PFields6(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        AsynPro7UpdateAsynPro73(FaxCArea16);
        ProcessFaxClass(Arg2, Arg+#13);
        FaxClassStartTimer(Arg2);
      end;
    end;
  end;
end;

{$F+}
procedure RunFaxClass3(Arg2: Pointer; Arg: String);
begin
  with PFields7(Arg2)^ do
  begin
    with PFields6(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        AsynPro7UpdateAsynPro73(FaxCArea17);
        ProcessFaxClass(Arg2, Arg+#13);
        FaxClassStartTimer(Arg2);
      end;
    end;
  end;
end;

{$F+}
procedure RunFaxClass4(Arg: Pointer);
begin
  with PFields7(Arg)^ do
  begin
    with PFields6(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        AsynPro7UpdateAsynPro73(FaxCArea17);
        ProcessFaxClass(Arg, 'AT+FRH=3'#13);
        FaxClassStartTimer(Arg);
      end;
    end;
  end;
end;

{$F+}
procedure RunFaxClass5(Arg: Pointer);
begin
  with PFields7(Arg)^ do
  begin
    with PFields6(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        AsynPro7UpdateAsynPro73(FaxCArea17);
        ProcessFaxClass(Arg, 'AT+FTH=3'#13);
        FaxClassStartTimer(Arg);
      end;
    end;
  end;
end;

{$F+}
function FaxClassSetStatus4(Arg2: Pointer; Arg: String): Byte;
var
  Temp9: TByteArray258;
  Value9: Byte;
  Temp10: TByteArray1;
  Value10: Byte absolute Temp9;
begin
  with PFields7(Arg2)^ do
  begin
    with PFields16(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FaxClassSetStatus4 := 0;
        RunFaxClass2(Arg2, Arg);
        repeat
          Value9 := 0;
          FieldValue20 := 0;
          repeat
            Value9 := FaxClassSetStatus3(Arg2, FieldValue20, 255);
          until (Value9 <> 0) or (GetDosUti24(FieldPtr5, FieldData3) <> 0);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            Exit;
          end;
        until FieldValue20 <> 0;
        if FaxClassFindTextError(Arg2) = 0 then
        begin
          if Pos('OK', FieldText3) = 0 then                           { Locate the text in the string. }
          begin
            Value10 := 0;
            Value9 := 0;
            repeat
              Value9 := FaxClassSetStatus3(Arg2, Value10, 255);
            until (Value9 <> 0) or (GetDosUti24(FieldPtr5, FieldData3) <> 0);
            if AsynPro9GetAsynPro95 = 2926 then
            begin
              Exit;
            end;
          end;
          FaxClassSetStatus4 := 1;
        end
        else
        begin
          FaxClassSetStatus4 := 0;
          UpdateAsynPro9(9950);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass44(Arg: Pointer);
begin
  with PFields7(Arg)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        DosUti24UpdateDosUti2412(FieldCount4);
        DosUti24UpdateDosUti2413(FieldCount4);
        FaxCArea25(FieldCount4, 0, 0);
        AsynPro7UpdateAsynPro73(FaxCArea13);
        FaxCArea25(FieldCount4, 1, 1);
      end;
    end;
  end;
  AsynPro7UpdateAsynPro73(FaxCArea13);
end;

{$F+}
function FaxClassFindText4(Arg6: Pointer; var Arg5; var Arg3; Arg: Byte): Byte;
var
  Temp2: TByteArray3;
  Dispatch6: TByteArray24;
  Num3: Word absolute Temp2;
  Idx2: Integer absolute Temp2;
begin
  with PFields18(Arg6)^ do
  begin
    with PFields17(FieldPtr4)^ do
    begin
      FaxClassFindText4 := 0;
      Byte(Arg5) := 0;
      Byte(Arg3) := 0;
      if Arg <> 0 then
      begin
        Num3 := 0;
        repeat
          FaxClassUpdateFaxClass44(Arg6);
          Inc(Num3);
          if (Idx2 > 2) or (FaxClassSetStatus4(Arg6, FaxCArea10) = 0) then
          begin
            Exit;
          end;
        until FaxClassFindText(Arg6) <> 0;
      end;
      if FaxClassSetStatus4(Arg6, 'AT+FCLASS=?') = 0 then
      begin
        Exit;
      end;
      ApFaxFindText(FieldText3);
      Boolean(Arg5) := Integer(Pos('1', FieldText3)) > 0;             { Locate the text in the string. }
      Boolean(Arg3) := Integer(Pos('2', FieldText3)) > 0;
    end;
  end;
  FaxClassFindText4 := 1;
end;

{$F+}
function FaxClassGetFaxClass22(Arg7: Pointer; var Arg6; var Arg5; var Arg3; Arg: Byte): Byte;
var
  Temp2: TByteArray3;
  Dispatch6: TByteArray24;
  Num3: Word absolute Temp2;
  Idx2: Integer absolute Temp2;
begin
  with PFields18(Arg7)^ do
  begin
    with PFields17(FieldPtr4)^ do
    begin
      FaxClassGetFaxClass22 := 0;
      Byte(Arg6) := 0;
      Byte(Arg5) := 0;
      Byte(Arg3) := 0;
      if Arg <> 0 then
      begin
        Num3 := 0;
        repeat
          FaxClassUpdateFaxClass44(Arg7);
          Inc(Num3);
          if (Idx2 > 2) or (FaxClassSetStatus4(Arg7, FaxCArea10) = 0) then
          begin
            Exit;
          end;
        until FaxClassFindText(Arg7) <> 0;
      end;
      if FaxClassSetStatus4(Arg7, 'AT+FCLASS=?') = 0 then
      begin
        Exit;
      end;
      ApFaxFindText(FieldText3);
      Boolean(Arg6) := Integer(Pos('1', FieldText3)) > 0;             { Locate the text in the string. }
      if Integer(Pos('2.0', FieldText3)) > 0 then
      begin
        Byte(Arg3) := 1;
        Boolean(Arg5) := Integer(Pos('2,', FieldText3)) > 0;
      end
      else
      begin
        Boolean(Arg5) := Integer(Pos('2', FieldText3)) > 0;
      end;
    end;
  end;
  FaxClassGetFaxClass22 := 1;
end;

{$F+}
function FaxClassCopyText2(Arg8: Pointer; var Arg9; var Arg7: OpenString; var Arg4: OpenString; var Arg3: OpenString;
  Arg: Byte): Byte;
var
  Value: Byte;
  Value2: Byte;
  Temp2: Byte;
  Value11: Byte absolute Arg7;
  Value12: Byte absolute Arg4;
  Value13: Byte absolute Arg3;
begin
  with PFields18(Arg8)^ do
  begin
    with PFields19(FieldPtr4)^ do
    begin
      FaxClassCopyText2 := 0;
      Byte(Arg9) := 48;
      Value11 := 0;
      Value12 := 0;
      Value13 := 0;
      if Arg <> 0 then
      begin
        FaxClassUpdateFaxClass44(Arg8);
        if (FieldValue23 <> 0) and (FaxClassSetStatus4(Arg8, FieldText4) = 0) then
        begin
          Exit;
        end;
        if FaxClassSetStatus4(Arg8, FaxCArea10) = 0 then
        begin
          Exit;
        end;
      end;
      FieldValue22 := 1;
      if FaxClassGetFaxClass22(Arg8, Value, Value2, Temp2, 0) <> 0 then
      begin
        if Temp2 <> 0 then
        begin
          Byte(Arg9) := 66;
        end
        else if Value2 <> 0 then
        begin
          Byte(Arg9) := 50;
        end
        else if Value <> 0 then
        begin
          Byte(Arg9) := 49;
        end
        else
        begin
          Exit;
        end;
        if FaxClassSetStatus4(Arg8, 'AT+FMDL?') <> 0 then
        begin
          ApFaxFindText(FieldText3);
          Arg7 := FieldText3;
        end;
        if FaxClassSetStatus4(Arg8, 'AT+FMFR?') <> 0 then
        begin
          ApFaxFindText(FieldText3);
          Arg4 := FieldText3;
        end;
        if FaxClassSetStatus4(Arg8, 'AT+FREV?') <> 0 then
        begin
          ApFaxFindText(FieldText3);
          Arg3 := FieldText3;
        end;
        UpdateAsynPro9(0);
        FaxClassCopyText2 := 1;
      end;
    end;
  end;
end;

{$F+}
procedure DispatchFaxClass(Arg4: Pointer; var Arg2; var Arg);
var
  Value3: Byte;
  Value: Byte;
  Value2: Byte;
  Value6: TByteArray3;
begin
  with PFields7(Arg4)^ do
  begin
    with PFields6(FieldPtr4)^ do
    begin
      with PFields5(FieldPtr3)^ do
      begin
        Pointer(Arg2) := nil;
        Byte(Arg) := 48;
        if FieldValue14 = 3 then
        begin
          Value3 := 53;
          Value2 := 0;
          repeat
            if (FaxClassSetStatus4(Arg4, 'AT+FDIS=0,'+Chr(Value3)+',0,0,0,0,0,3') <> 0) and (FaxClassFindText(Arg4) <> 0)
  then
            begin
              Value := Value3;
              Value2 := 1;
            end;
            Dec(Value3);
            if (Value3 = 49) and (Value2 = 0) then
            begin
              Value := Value3;
              Value2 := 1;
            end;
          until Value2 <> 0;
          case Value of
            48:
              begin
                Longint(Arg2) := 2400;
              end;
            49:
              begin
                Longint(Arg2) := 4800;
              end;
            50:
              begin
                Longint(Arg2) := 7200;
              end;
            51:
              begin
                Longint(Arg2) := 9600;
              end;
            52:
              begin
                Longint(Arg2) := 12000;
              end;
            53:
              begin
                Longint(Arg2) := 14400;
              end;
          end;
          Value2 := 0;
          if (FaxClassSetStatus4(Arg4, 'AT+FDIS=0,0,0,0,0,1,0,3') <> 0) and (FaxClassFindText(Arg4) <> 0) then
          begin
            Byte(Arg) := 49;
          end
          else
          begin
            Byte(Arg) := 48;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass45(Arg5: Pointer; Arg3: Longint; Arg: Byte);
var
  Temp2: TByteArray4;
  Num4: Word absolute Arg3;
begin
  with PFields20(PFields4(Arg5)^.v)^ do
  begin
    FieldWord4 := Num4;
    FieldValue7 := Arg;
  end;
end;

{$F+}
function GetFaxClass2(Arg: Pointer): Byte;
var
  Num: TByteArray9;
begin
  case PFields21(PFields4(Arg)^.v)^.v of
    2400:
      begin
        GetFaxClass2 := 48;
      end;
    4800:
      begin
        GetFaxClass2 := 49;
      end;
    7200:
      begin
        GetFaxClass2 := 50;
      end;
    12000:
      begin
        GetFaxClass2 := 52;
      end;
    14400:
      begin
        GetFaxClass2 := 53;
      end;
  else
    GetFaxClass2 := 51;
  end;
end;

{$F+}
procedure SetFaxClass5(Arg10: Pointer; var Arg11; var Arg4; var Arg2; var Arg);
var
  Value: Word;
begin
  with PFields7(Arg10)^ do
  begin
    with PFields23(FieldPtr4)^ do
    begin
      with PFields22(FieldPtr3)^ do
      begin
        if FieldValue24 <> 0 then
        begin
          Word(Arg11) := FieldWord8;
          if FieldValue25 <> 0 then
          begin
            Word(Arg4) := 0;
          end
          else
          begin
            Word(Arg4) := FieldWord10;
          end;
          Value := DosUti24GetDosUti242(FieldCount4);
          if Value = 1 then
          begin
            Value := 0;
          end;
          Longint(Arg2) := FieldCount6 - Value;
          if Longint(Arg2)<0 then
          begin
            Pointer(Arg2) := nil;
          end;
          Longint(Arg) := FieldCount7;
        end
        else
        begin
          Word(Arg11) := 0;
          Word(Arg4) := FieldWord10;
          Longint(Arg2) := FieldCount6;
          Pointer(Arg) := nil;
        end;
      end;
    end;
  end;
end;

{$F+}
function FaxClassGetFaxClass23(Arg: Pointer): TStr20;
begin
  with PFields7(Arg)^ do
  begin
    with PFields6(FieldPtr4)^ do
    begin
      FaxClassGetFaxClass23 := PFields24(FieldPtr3)^.v;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass46(Arg11: Pointer; var Arg4; var Arg2; var Arg);
var
  Temp2: TByteArray4;
begin
  with PFields25(PFields4(Arg11)^.v)^ do
  begin
    Longint(Arg4) := FieldCount8;
    Byte(Arg2) := FieldValue2;
    Byte(Arg) := FieldValue3;
  end;
end;

{$F+}
function FaxClassGetFaxClass24(Arg: Pointer): Word;
var
  Num: TByteArray8;
begin
  FaxClassGetFaxClass24 := PFields26(PFields4(Arg)^.v)^.v;
end;

{$F+}
procedure SetFaxClass7(Arg: Pointer);
begin
  with PFields7(Arg)^ do
  begin
    with PFields27(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FieldWord11 := Word(FaxScanTimesView[FieldValue26][FieldData4] * FieldCount9 div 8000);
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassClearBuffer(Arg5: Pointer; Arg2: Byte; Arg3: Byte; Arg: Byte);
var
  Temp2: TByteArray4;
begin
  with PFields28(PFields4(Arg5)^.v)^ do
  begin
    FillChar(FieldValue28, 6, 0);                                     { Initialise the work area. }
    FieldValue28 := 1;
    FieldValue29 := 1;
    if Arg2 <> 0 then
    begin
      FieldFlag3 := Arg3 and 32 = 32;
      FieldFlag2 := Arg3 and 16 = 16;
      case Arg3 and 12 of
        4:
          begin
            FieldValue31 := 1;
          end;
        12:
          begin
            FieldValue30 := 1;
            FieldValue31 := 1;
          end;
      end;
      FieldWord12 := 7;
      repeat
        repeat
          repeat
            Dec(FieldWord12);
          until FieldData5[FieldWord12] <> 0;
        until FieldData6[FieldWord12] <> 0;
      until FaxRateTailView[FieldWord12] <= FieldWord4;
      FieldCount8 := FaxRateTailView[FieldWord12];
    end
    else
    begin
      if Arg3 and 32 = 32 then
      begin
        FieldWord12 := 6;
      end
      else if Arg3 and 16 = 16 then
      begin
        FieldWord12 := 5;
      end
      else
      begin
        case Arg3 and 12 of
          0:
            begin
              FieldWord12 := 1;
            end;
          8:
            begin
              FieldWord12 := 2;
            end;
          4:
            begin
              FieldWord12 := 4;
            end;
        else
          FieldWord12 := 3;
        end;
      end;
      FieldCount8 := FaxRateTailView[FieldWord12];
    end;
    if Arg2 <> 0 then
    begin
      FieldFlag := FieldValue27 = 49;
    end
    else
    begin
      FieldFlag := Arg3 and 64 = 64;
    end;
    FieldValue3 := 0;
    case Arg and 112 of
      112:
        begin
          FieldValue9 := 0;
        end;
      16:
        begin
          FieldValue9 := 1;
        end;
      96:
        begin
          FieldValue9 := 2;
        end;
      32:
        begin
          FieldValue9 := 3;
        end;
      48:
        begin
          FieldValue9 := 4;
        end;
      0:
        begin
          FieldValue9 := 5;
        end;
      80:
        begin
          FieldValue9 := 6;
        end;
      64:
        begin
          FieldValue9 := 7;
        end;
    end;
  end;
  SetFaxClass7(Arg5);
end;

{$F+}
procedure DispatchFaxClass2(Arg2: Pointer; Arg: String);
var
  Temp3: TByteArray4;
  Temp11: TFields7 absolute Arg;
  Temp12: TFields8 absolute Arg;
begin
  with PFields29(PFields4(Arg2)^.v)^ do
  begin
    case Temp11.v of
      48:
        begin
          FieldCount8 := 2400;
        end;
      49:
        begin
          FieldCount8 := 4800;
        end;
      50:
        begin
          FieldCount8 := 7200;
        end;
      52:
        begin
          FieldCount8 := 12000;
        end;
      53:
        begin
          FieldCount8 := 14400;
        end;
    else
      FieldCount8 := 9600;
    end;
    FieldFlag := Temp12.v = 49;
    case FieldValue32 of
      49, 50:
        begin
          FieldValue3 := 1;
        end;
    else
      FieldValue3 := 0;
    end;
    FieldValue9 := FieldValue33 - 48;
  end;
  SetFaxClass7(Arg2);
end;

{$F+}
function GetFaxClass5(Arg: Pointer): Byte;
var
  Value: TByteArray1;
begin
  with PFields7(Arg)^ do
  begin
    with PFields30(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        repeat
          Dec(FieldWord13);
        until (FieldWord13 = 0) or (FieldData7[FieldWord13] <> 0) and (FieldData8[FieldWord13]
<> 0);
        GetFaxClass5 := Ord(FieldWord13 <> 0);
      end;
    end;
  end;
  SetFaxClass7(Arg);
end;

{$F+}
procedure FaxClassSetStatus5(Arg3: Pointer; Arg: Byte);
var
  Value3: Byte;
  Temp2: TByteArray3;
  Idx2: Integer absolute Temp2;
  Num3: Word absolute Temp2;
  Temp13: Boolean absolute Value3;
begin
  with PFields7(Arg3)^ do
  begin
    with PFields31(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FillChar(FieldValue34, 6, 0);                                 { Initialise the work area. }
        FieldValue34 := 1;
        FieldValue35 := 1;
        if Arg <> 0 then
        begin
          RunFaxClass2(Arg3, 'AT+FTM=?');
        end
        else
        begin
          RunFaxClass2(Arg3, 'AT+FRM=?');
        end;
        UpdateAsynPro7(FieldValue21, FieldWord9);
        repeat
          Value3 := 0;
          FieldValue20 := 0;
          repeat
            Value3 := FaxClassSetStatus3(Arg3, FieldValue20, 255);
          until (Value3 <> 0) or (GetDosUti24(FieldPtr5, FieldData3) <> 0);
          if Pos(',', FieldText3) <> 0 then                           { Locate the text in the string. }
          begin
            for Idx2 := 3 to 6 do
            begin
              FieldData9[Num3] := Pos(FaxRateTextView[Num3], FieldText3) <> 0;
            end;
            FieldWord13 := 6;
            while FieldData7[FieldWord13] = 0 do
            begin
              Dec(FieldWord13);
            end;
          end;
          if AsynPro9GetAsynPro95 = 2923 then
          begin
            UpdateAsynPro9(0);
            Value3 := 1;
          end
          else
          begin
            UpdateAsynPro7(FieldValue21, 36);
            Temp13 := (FaxClassFindText(Arg3) <> 0) or (FaxClassFindTextError(Arg3) <> 0);
          end;
        until (Value3 <> 0) or (GetDosUti24(FieldPtr5, FieldData3) <> 0);
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass47(Arg3: Pointer; Arg: Byte);
begin
  with PFields7(Arg3)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        AsynPro7UpdateAsynPro73(FaxCArea14);
        FaxCArea26(FieldCount4, 255);
        if Arg <> 0 then
        begin
          FaxCArea26(FieldCount4, 19);
        end
        else
        begin
          FaxCArea26(FieldCount4, 3);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass48(Arg: Pointer);
begin
  with PFields7(Arg)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FaxCArea26(FieldCount4, 16);
        FaxCArea26(FieldCount4, 3);
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass49(Arg3: Pointer; Arg: Byte);
begin
  with PFields7(Arg3)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FaxClassUpdateFaxClass47(Arg3, 1);
        FaxCArea26(FieldCount4, Arg);
      end;
    end;
  end;
  FaxClassUpdateFaxClass48(Arg3);
end;

{$F+}
procedure ProcessFaxClass2(Arg: Pointer);
var
  Value: Word;
begin
  with PFields7(Arg)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields32(FieldPtr3)^ do
      begin
        FaxClassUpdateFaxClass47(Arg, 0);
        FaxCArea26(FieldCount4, 67);
        for Value := 19 downto FieldValue36 do
        begin
          FaxCArea26(FieldCount4, 32);
        end;
        for Value := FieldValue36 downto 1 do
        begin
          FaxCArea26(FieldCount4, FieldData10[Value]);
        end;
      end;
    end;
  end;
  FaxClassUpdateFaxClass48(Arg);
end;

{$F+}
procedure DispatchFaxClass3(Arg3: Pointer; Arg: Byte);
var
  Value3: Byte;
  Value: TByteArray1;
begin
  with PFields7(Arg3)^ do
  begin
    with PFields33(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        FaxClassUpdateFaxClass47(Arg3, 1);
        if Arg <> 0 then
        begin
          FaxCArea26(FieldCount4, 128);
        end
        else
        begin
          FaxCArea26(FieldCount4, 131);
        end;
        FaxCArea26(FieldCount4, 0);
        Value3 := 2;
        if (Arg <> 0) or (FieldValue37 = 49) then
        begin
          Value3 := Value3 or 64;
        end;
        if Arg <> 0 then
        begin
          case FieldWord13 of
            6:
              begin
                Value3 := Value3 or 4 or 32;
              end;
            5:
              begin
                Value3 := Value3 or 4 or 16;
              end;
            3:
              begin
                Value3 := Value3 or 12;
              end;
            2:
              begin
                Value3 := Value3 or 8;
              end;
            1:
              begin
                Value3 := Value3 or 0;
              end;
          else
            Value3 := Value3 or 12;
          end;
        end
        else
        begin
          case FieldWord13 of
            6:
              begin
                Value3 := Value3 or 32;
              end;
            5:
              begin
                Value3 := Value3 or 16;
              end;
            3:
              begin
                Value3 := Value3 or 12;
              end;
            2:
              begin
                Value3 := Value3 or 8;
              end;
            1:
              begin
                Value3 := Value3 or 0;
              end;
          else
            Value3 := Value3 or 4;
          end;
        end;
        FaxCArea26(FieldCount4, Value3);
        if Arg = 0 then
        begin
          FieldData11 := FaxRateTextView[FieldWord13];
        end;
        if Arg <> 0 then
        begin
          Value3 := 248;
        end
        else
        begin
          Value3 := FaxScanCodesView[FieldValue26][FieldData4] or 136;
        end;
        FaxCArea26(FieldCount4, Value3);
        FaxCArea26(FieldCount4, 0);
      end;
    end;
  end;
  FaxClassUpdateFaxClass48(Arg3);
end;

{$F+}
procedure ProcessFaxClass3(Arg: Pointer);
var
  Value: Word;
begin
  with PFields7(Arg)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields32(FieldPtr3)^ do
      begin
        FaxClassUpdateFaxClass47(Arg, 0);
        FaxCArea26(FieldCount4, 64);
        for Value := 19 downto FieldValue36 do
        begin
          FaxCArea26(FieldCount4, 32);
        end;
        for Value := FieldValue36 downto 1 do
        begin
          FaxCArea26(FieldCount4, FieldData10[Value]);
        end;
      end;
    end;
  end;
  FaxClassUpdateFaxClass48(Arg);
end;

{$F+}
procedure FaxClassUpdateFaxClass50(Arg: Pointer);
var
  Value: Word;
  Temp2: Word;
begin
  with PFields7(Arg)^ do
  begin
    with PFields34(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        Value := FieldWord14 div 100 * 17;
        for Temp2 := 1 to Value do
        begin
          FaxCArea26(FieldCount4, 0);
        end;
      end;
    end;
  end;
  FaxClassUpdateFaxClass48(Arg);
end;

{$F+}
function FaxClassGetFaxClass25(Arg2: Pointer; var Arg): Byte;
var
  Temp2: TByteArray3;
  Idx2: Integer absolute Temp2;
  Num3: Word absolute Temp2;
begin
  with PFields7(Arg2)^ do
  begin
    with PFields36(FieldPtr4)^ do
    begin
      with PFields35(FieldPtr3)^ do
      begin
        Byte(Arg) := 0;
        while (FieldValue42 <> 255) and (FieldValue20 > 1) do
        begin
          Delete(FieldText3, 1, 1);                                   { Remove characters from the string. }
        end;
        FaxClassGetFaxClass25 := Ord(FieldValue43 and 16 = 16);
        FieldValue41 := FieldValue44;
        case FieldValue41 and 254 of
          66, 64:
            begin
              for Idx2 := 1 to 20 do
              begin
                FieldData12[Num3] := FieldData13[24 - Num3];
              end;
              FieldValue38 := 20;
              FieldWord15 := 41;
              FieldValue39 := 1;
            end;
          128:
            begin
              FaxClassClearBuffer(Arg2, 1, FieldValue45, FieldValue46);
              FieldWord15 := 40;
              FieldValue39 := 1;
            end;
          130:
            begin
              FaxClassClearBuffer(Arg2, 0, FieldValue45, FieldValue46);
              FieldData11 := FaxRateTextView[FieldWord13];
              FieldWord15 := 40;
              FieldValue39 := 1;
            end;
          132:
            begin
              FieldValue40 := 1;
            end;
          32:
            begin
            end;
          76, 68:
            begin
              Byte(Arg) := 1;
            end;
          250:
            begin
              UpdateAsynPro9(9902);
            end;
        end;
      end;
    end;
  end;
  FaxClassStartTimer(Arg2);
end;

{$F+}
procedure FaxClassSetStatus7(var Arg4; Arg2: TStr20; Arg: Longint);
begin
  if GetAsynPr11(Byte(Arg4), 532) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields37(Pointer(Arg4))^ do
    begin
      FieldPtr6 := nil;
      FaxClassUpdateFaxClass40(FieldValue3, Arg);
      if FieldCount11=0 then
      begin
        UpdateAsynPro9(8);
        FaxClassUpdateFaxClass51(Byte(Arg4));
        Exit;
      end;
      FaxDataSetStatus(FieldValue47, Arg2);
      if FieldCount10=0 then
      begin
        FaxClassUpdateFaxClass51(Byte(Arg4));
        Exit;
      end;
      FieldValue48 := 0;
    end;
    with PFields40(Pointer(Arg4))^ do
    begin
      with PFields39(FieldPtr4)^ do
      begin
        with PFields38(FieldPtr3)^ do
        begin
          ApFaxUpdateApFax52(FieldValue53);
          if FieldCount12=0 then
          begin
            UpdateAsynPro9(0);
            FaxClassUpdateFaxClass51(Byte(Arg4));
          end
          else
          begin
            FieldValue38 := 0;
            FieldValue52 := 0;
            FieldValue54 := 0;
            FieldValue49 := 0;
            FieldValue51 := 0;
            FieldValue50 := 0;
            FieldWord16 := FaxCArea8;
            FieldPtr7 := nil;
            FieldPtr8 := nil;
            FieldValue24 := 1;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass51(var Arg);
begin
  with PFields41(Pointer(Arg))^ do
  begin
    FaxDataUpdateFaxData14(FieldValue47);
    if FieldCount12<>0 then
    begin
      ApFaxUpdateApFax53(FieldValue53);
    end;
    FaxClassUpdateFaxClass41(FieldValue3);
  end;
  UpdateAsynPr11(Byte(Arg), 532);
end;

{$F+}
procedure FaxClassUpdateFaxClass52(Arg2: Pointer; Arg: String);
begin
  with PFields42(Arg2)^ do
  begin
    FieldText5 := Arg;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass53(Arg2: Pointer; Arg: String);
var
  Temp3: TByteArray4;
begin
  with PFields43(PFields4(Arg2)^.v)^ do
  begin
    FieldData14 := Arg;
  end;
end;

{$F+}
procedure ProcessFaxClass5(Arg3: Pointer; Arg: Word);
var
  Value: Word;
  Temp2: Word;
begin
  with PFields7(Arg3)^ do
  begin
    with PFields44(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        for Value := 1 to Arg do
        begin
          DosUti24UpdateDosUti249(FieldPtr5, #0#128#178'Y'#1#0);
          for Temp2 := 6 to FieldWord11 do
          begin
            FaxCArea26(FieldCount4, 0);
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass54(Arg5: Pointer; var Arg3; Arg: Word);
var
  Value: Word;
  Temp2: TByteArray2;
begin
  with PFields7(Arg5)^ do
  begin
    with PFields14(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        for Value := 1 to Arg do
        begin
          if TItems12(Arg3)[Value] = 16 then
          begin
            FaxCArea26(FieldCount4, 16);
          end;
          FaxCArea26(FieldCount4, TItems12(Arg3)[Value]);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure PollFaxClass(Arg5: Pointer; var Arg3; Arg: Word);
var
  Value: Word;
  Temp2: Word;
  Value6: Word;
begin
  with PFields7(Arg5)^ do
  begin
    with PFields46(FieldPtr4)^ do
    begin
      with PFields45(FieldPtr3)^ do
      begin
        Temp2 := 1;
        repeat
          Value6 := TItems12(Arg3)[Temp2];
          Value6 := TItems12(Arg3)[Temp2 + 1] shl 8 + Value6;
          Inc(Temp2, 2);
          for Value := Temp2 to Temp2 + Value6 - 1 do
          begin
            if TItems12(Arg3)[Value] = 16 then
            begin
              FaxCArea26(FieldCount4, 16);
            end;
            FaxCArea26(FieldCount4, TItems12(Arg3)[Value]);
          end;
          if Value6 < FieldWord11 then
          begin
            for Value := 1 to FieldWord11 - Value6 do
            begin
              FaxCArea26(FieldCount4, 0);
            end;
            Inc(FieldCount6, FieldWord11);
          end
          else
          begin
            Inc(FieldCount6, Value6);
          end;
          Inc(Temp2, Value6);
        until Temp2 >= Arg;
      end;
    end;
  end;
end;

{$F+}
function FaxClassReadBlock2(Arg2: Pointer; Arg: TStr79): Word;
var
  Dispatch20: Word;
  Temp14: TByteArray6;
  Value14: Byte;
  Dispatch22: Byte;
  TextBuf: String absolute Dispatch22;
begin
  with PFields7(Arg2)^ do
  begin
    with PFields48(FieldPtr4)^ do
    begin
      with PFields47(FieldPtr3)^ do
      begin
        FieldData15 := ApFaxGetApFax23(Arg, FileArea53);
        FieldValue55 := FileMode;
        FileMode := 64;
        Assign(FieldData2, FieldText6);                               { Associate the file with its DOS name. }
        Reset(FieldData2, 1);
        FileMode := FieldValue55;
        Dispatch20 := IOResult;
        if Dispatch20 <> 0 then
        begin
          FaxClassReadBlock2 := Dispatch20;
        end
        else
        begin
          BlockRead(FieldData2, FieldValue56, 64);                    { Read the next block. }
          Dispatch20 := IOResult;
          if Dispatch20 <> 0 then
          begin
            Close(FieldData2);
            if IOResult = 0 then
            begin
            end;
            FaxClassReadBlock2 := Dispatch20;
          end
          else
          begin
            Move(FieldValue56, Value14, 6);                           { Copy the data to the destination. }
            Dispatch22 := 6;
            if TextBuf<>FaxSignatureView then
            begin
              FaxClassReadBlock2 := 9970;
              Close(FieldData2);
              if IOResult <> 0 then
              begin
              end;
            end
            else
            begin
              FaxClassReadBlock2 := 0;
            end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
function FaxClassReadBlock3(Arg: Pointer): Byte;
var
  Temp2: TByteArray3;
begin
  with PFields51(Arg)^ do
  begin
    with PFields50(FieldPtr4)^ do
    begin
      with PFields49(FieldPtr3)^ do
      begin
        FaxClassReadBlock3 := 0;
        if FieldValue25 <> 0 then
        begin
          if FieldValue59 <> 0 then
          begin
            Close(FieldData2);                                        { Release the file handle. }
            UpdateAsynPro9(FaxClassReadBlock2(Arg, FieldText6));
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
              Exit;
            end;
          end
          else
          begin
            Close(FieldFile);                                         { Release the file handle. }
            if IOResult <> 0 then
            begin
            end;
            FieldValue48 := 0;
          end;
          FieldValue25 := 0;
          FieldValue57 := 0;
        end
        else
        begin
          Inc(FieldWord10);
          FieldPtr7 := nil;
        end;
        UpdateAsynPro9(FaxClassReadBlock(Arg, FieldWord10));
      end;
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
      end
      else
      begin
        BlockRead(FieldData2, FieldValue60, 16);                      { Read the next block. }
        FieldValue58 := FlagIsSet(FieldWord17, 4);
        UpdateAsynPro9(IOResult);
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
        end
        else
        begin
          if FieldWord17 and 1 <> 0 then
          begin
            FieldValue37 := 49;
          end
          else
          begin
            FieldValue37 := 48;
          end;
          FaxClassReadBlock3 := 1;
        end;
      end;
    end;
  end;
end;

{$F+}
function RunFaxClass10(Arg: Pointer): Byte;
label Branch;
var
  Value: Byte;
  Value2: Byte;
  Temp2: Byte;
  Value15: Byte;
  Value4: TByteArray3;
  Num: Word;
  Num5: Word;
  TextBuf2: String;
  Temp15: TFields8 absolute TextBuf2;
  Value16: Byte absolute TextBuf2;
  vAb: Byte absolute Num;
  Num6: Word absolute Value4;
  {$F+}
  procedure FaxClassCheckStatus;
  begin
    with PFields53(Arg)^ do
    begin
      with PFields52(FieldPtr4)^ do
      begin
        with PFields6(FieldPtr3)^ do
        begin
          Value := 0;
          Value2 := 0;
          while (ClosArea157(FieldCount4) <> 0) and (Value = 0) do
          begin
            ClosArea156(FieldCount4, Value15);
            FieldText3 := FieldText3+Chr(Value15);
            if UppercaseAsynPro8(FieldValue18, Value15, #13#10, 0) <> 0 then
            begin
              FieldText3 := ApFaxGetApFax24(FieldText3);
              if FieldValue20 <> 0 then
              begin
                Value := 1;
                Value2 := 1;
                if FaxClassFindTextError(Arg) <> 0 then
                begin
                  case FieldValue9 of
                    31, 32, 29:
                      begin
                      end;
                  else
                    FaxCArea27(FieldCount4, 9940);
                    FieldValue9 := 43;
                  end;
                end
                else if (FaxClassFindText3(Arg) <> 0) and (FieldValue9 <> 38) then
                begin
                  FaxCArea27(FieldCount4, 9807);
                  FieldWord18 := FaxClassCopyText(Arg);
                  FieldValue9 := 43;
                end;
              end;
            end
            else if UppercaseAsynPro8(FieldValue19, Value15, #16#3, 0) <> 0 then
            begin
              FieldValue61 := FaxClassGetFaxClass25(Arg, Temp2);
              if AsynPro9GetAsynPro95 = 9902 then
              begin
                FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                FieldValue9 := 43;
                Value2 := 1;
              end;
              if Temp2 <> 0 then
              begin
                if GetFaxClass5(Arg) <> 0 then
                begin
                  RunFaxClass5(Arg);
                  FieldValue9 := 11;
                end
                else
                begin
                  FaxCArea27(FieldCount4, 9806);
                  FieldValue9 := 43;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;

  {$F+}
  function FaxClassReadBlock4: Word;
  var
    Num7: Word;
    Temp16: TByteArray2;
    Value17: Byte absolute Num7;
  begin
    with PFields7(Arg)^ do
    begin
      with PFields55(FieldPtr4)^ do
      begin
        with PFields45(FieldPtr3)^ do
        begin
          BlockRead(FieldData2, Value17, 2, FieldWord19);             { Read the next block. }
          if Num7 > 4096 then
          begin
            Num7 := 4096;
          end;
          BlockRead(FieldData2, PByte(FieldPtr9)^, Num7, FieldWord19);
          FaxClassReadBlock4 := IOResult;
          if Num7 < FieldWord11 then
          begin
            FillChar(PFields54(FieldPtr9)^[Num7], FieldWord11 - FieldWord19, 0);
            FieldWord19 := FieldWord11;
          end;
          Inc(FieldCount6, Num7 + 2);
        end;
      end;
    end;
  end;

  {$F+}
  procedure FaxClassReadBlock5;
  begin
    with PFields7(Arg)^ do
    begin
      with PFields11(FieldPtr4)^ do
      begin
        with PFields6(FieldPtr3)^ do
        begin
          if DosUti24GetDosUti249(FieldCount4) <> 0 then
          begin
            AsynPro7UpdateAsynPro73(FaxCArea15);
            DosUti24UpdateDosUti249(FieldPtr5, '+++');
            AsynPro7UpdateAsynPro73(FaxCArea15);
            RunFaxClass2(Arg, 'ATH0');
            AsynPro7UpdateAsynPro73(FaxCArea15);
            DosUti24UpdateDosUti2412(FieldCount4);
            if DosUti24GetDosUti249(FieldCount4) <> 0 then
            begin
              FaxClassUpdateFaxClass44(Arg);
            end;
          end
          else
          begin
            RunFaxClass2(Arg, 'ATH0');
          end;
        end;
      end;
    end;
  end;

begin
  with PFields60(Arg)^ do
  begin
    with PFields59(FieldPtr4)^ do
    begin
      with PFields58(FieldPtr3)^ do
      begin
        UpdateAsynPro9(FieldWord24);
        if (AsynPro9GetAsynPro95 <> 2926) and (FaxClassGetFaxClass21(Arg) <> 0) then
        begin
          DosUti24UpdateDosUti2413(FieldCount4);
          DosUti24UpdateDosUti249(FieldPtr5, #16#3);
          if (FieldValue14 = 3) and (FieldData19 > 17) and (FieldData19 < 41) then
          begin
            DosUti24UpdateDosUti249(FieldPtr5, 'AT+FK'#13);
          end;
          UpdateAsynPro9(2926);
          FieldValue9 := 43;
        end;
        if (AsynPro7GetAsynPro72(FieldData18) <> 0) or (FieldValue39 <> 0) then
        begin
          FieldValue39 := 0;
          UpdateAsynPro7(FieldValue64, FieldWord28);
          FaxDataUpdateFaxData16(Arg, 0, 0);
        end;
        case FieldValue9 of
          1, 2, 7, 8, 22, 23, 19, 20, 21, 24, 25, 26, 28, 36, 40, 41, 42, 43:
            begin
            end;
        else
          FaxClassCheckStatus;
          if AsynPro7GetAsynPro72(FieldData3) <> 0 then
          begin
            case FieldValue9 of
              32:
                begin
                  FaxCArea26(FieldCount4, 32);
                  FieldValue9 := 28;
                end;
              35:
                begin
                  FaxClassReadBlock5;
                  FieldValue9 := 41;
                end;
            else
              FaxCArea27(FieldCount4, 2923);
              FieldValue9 := 43;
            end;
          end
          else if Value2 = 0 then
          begin
            goto Branch;
          end;
        end;
        case FieldValue9 of
          1:
            begin
              if FaxDataGetFaxData8(Arg, FieldValue63, 40, FieldValue62, FieldValue57) <> 0 then
              begin
                RunFaxData2(Arg, FieldText10, FieldText8, 0);
                FieldWord21 := 0;
                FieldValue25 := 0;
                FieldValue59 := 0;
                FieldWord25 := 0;
                FieldWord26 := 0;
                FieldWord10 := 1;
                FieldWord30 := 0;
                FieldWord18 := 0;
                if FieldValue62 <> 0 then
                begin
                  UpdateAsynPro9(FaxClassReadBlock2(Arg, FieldText8));
                  if AsynPro9GetAsynPro95 <> 0 then
                  begin
                    FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                    FieldValue9 := 43;
                    goto Branch;
                  end;
                  Move(FieldValue56, Temp15.v, 6);                    { Copy the data to the destination. }
                  Value16 := 6;
                  if TextBuf2<>FaxSignatureView then
                  begin
                    FaxCArea27(FieldCount4, 9970);
                    FieldValue9 := 43;
                    goto Branch;
                  end;
                  FieldWord25 := FieldWord8;
                end
                else if FieldValue57 <> 0 then
                begin
                  FieldWord25 := 0;
                end
                else
                begin
                  FaxCArea27(FieldCount4, 9917);
                  FieldValue9 := 43;
                  goto Branch;
                end;
                FieldValue9 := 2;
                FieldWord15 := 1;
                if FlagIsSet(FieldWord23, 16) = 0 then                { Test the selected bits. }
                begin
                  DosUti24UpdateDosUti2417(FieldCount4);
                end;
              end
              else
              begin
                FieldValue9 := 42;
              end;
            end;
          2:
            begin
              FieldData16 := StriHelpGetStriHelp12(FieldText7);
              if FieldValue62 <> 0 then
              begin
                UpdateAsynPro9(FaxClassReadBlock(Arg, FieldWord10));
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue9 := 43;
                  goto Branch;
                end;
                BlockRead(FieldData2, FieldValue60, 16);              { Read the next block. }
                FieldValue58 := FlagIsSet(FieldWord17, 4);
                UpdateAsynPro9(IOResult);
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue9 := 43;
                  goto Branch;
                end;
                if FieldWord17 and 1 <> 0 then
                begin
                  FieldValue37 := 49;
                end
                else
                begin
                  FieldValue37 := 48;
                end;
              end
              else
              begin
                FieldValue37 := 48;
              end;
              FieldWord15 := 1;
              FieldValue39 := 1;
              if FieldValue14 = 2 then
              begin
                FieldValue9 := 3;
                RunFaxClass2(Arg, 'AT+FCLASS=1');
              end
              else
              begin
                RunFaxClass2(Arg, 'AT+FCLASS=2');
                FieldValue9 := 4;
              end;
            end;
          3:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue9 := 7;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9805);
                FieldValue9 := 43;
              end;
            end;
          4:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass2(Arg, 'AT+FLID="'+FieldText7+'"');
                FieldValue9 := 5;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9805);
                FieldValue9 := 43;
              end;
            end;
          5:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass2(Arg, 'AT+FDIS='+Chr(FieldValue37)+','+Chr(GetFaxClass2(Arg))+',0,2,0,'+Chr(FieldValue66)+
  ',0,0');
                FieldValue9 := 6;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9805);
                FieldValue9 := 43;
              end;
            end;
          6:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue9 := 7;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9805);
                FieldValue9 := 43;
              end;
            end;
          7:
            begin
              if FieldValue65 <> 0 then
              begin
                Value16 := 0;
              end
              else
              begin
                Value16 := 0;
              end;
              TextBuf2 := TextBuf2+FieldText12+FieldText10;
              RunFaxClass2(Arg, TextBuf2);
              UpdateAsynPro7(FieldValue21, FieldIndex2);
              FieldWord15 := 2;
              FieldValue39 := 1;
              if FieldValue14 = 2 then
              begin
                FieldValue9 := 9;
              end
              else
              begin
                FieldValue9 := 17;
              end;
            end;
          8:
            begin
              FieldWord15 := 3;
              if AsynPro7GetAsynPro72(FieldData3) <> 0 then
              begin
                FieldValue9 := 7;
              end;
            end;
          9:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                if FieldValue61 <> 0 then
                begin
                  AsynPro7UpdateAsynPro73(FaxCArea18);
                  RunFaxClass5(Arg);
                  FieldValue61 := 0;
                  FieldValue9 := 10;
                end
                else
                begin
                  RunFaxClass4(Arg);
                end;
              end
              else if (Pos('BUSY', FieldText3) <> 0) or (Pos('ANSWER', FieldText3) <> 0) then
              begin
                Inc(FieldWord21);
                if (FieldWord21 < FieldWord20) or (FieldWord20 = 0) then
                begin
                  FieldWord15 := 3;
                  FieldValue39 := 1;
                  FieldValue9 := 8;
                  UpdateAsynPro7(FieldValue21, FieldWord22);
                end
                else
                begin
                  FaxDataUpdateFaxData16(Arg, 0, 0);
                  if FlagIsSet(FieldWord23, 1) <> 0 then              { Test the selected bits. }
                  begin
                    FaxCArea27(FieldCount4, 9802);
                    FieldValue9 := 43;
                  end
                  else
                  begin
                    Close(FieldData2);
                    if IOResult = 0 then
                    begin
                    end;
                    FaxCArea27(FieldCount4, 9802);
                    RunFaxData2(Arg, FieldText10, FieldText8, 2);
                    UpdateAsynPro9(0);
                    FieldWord15 := 1;
                    FieldValue9 := 1;
                  end;
                end;
              end
              else if Integer(Pos('VOICE', FieldText3)) > 0 then
              begin
                FaxCArea27(FieldCount4, 9800);
                FieldValue9 := 43;
              end
              else if Integer(Pos('NO DIAL', FieldText3)) > 0 then
              begin
                FaxCArea27(FieldCount4, 9944);
                FieldValue9 := 43;
              end
              else if FaxClassFindTextCarrier(Arg) <> 0 then
              begin
                FaxCArea27(FieldCount4, 9943);
                FieldValue9 := 43;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          10:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                ProcessFaxClass2(Arg);
                FaxClassStartTimer(Arg);
                FieldValue9 := 11;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          11:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                DispatchFaxClass3(Arg, 0);
                FaxClassStartTimer(Arg);
                FieldValue9 := 12;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          12:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass3(Arg, 'AT+FTM='+FieldText11);
                FieldValue9 := 13;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          13:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                if FlagIsSet(FieldWord23, 16) = 0 then                { Test the selected bits. }
                begin
                  DosUti24UpdateDosUti2416(FieldCount4, 0, 0, 2);
                end;
                FaxClassUpdateFaxClass50(Arg);
                FaxClassStartTimer(Arg);
                FieldValue9 := 14;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          14:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                if FlagIsSet(FieldWord23, 16) = 0 then                { Test the selected bits. }
                begin
                  DosUti24UpdateDosUti2417(FieldCount4);
                end;
                AsynPro7UpdateAsynPro73(FaxCArea18);
                RunFaxClass4(Arg);
                FieldValue9 := 15;
                FieldValue40 := 0;
              end;
            end;
          15:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                if FieldValue61 <> 0 then
                begin
                  if FieldValue40 <> 0 then
                  begin
                    AsynPro7UpdateAsynPro73(FaxCArea18);
                    RunFaxClass3(Arg, 'AT+FTM='+FieldText11);
                    FieldValue61 := 0;
                    FieldValue9 := 16;
                  end
                  else
                  begin
                    AsynPro7UpdateAsynPro73(FaxCArea18);
                    RunFaxClass5(Arg);
                    FieldValue9 := 11;
                  end;
                end
                else
                begin
                  RunFaxClass4(Arg);
                  FaxClassStartTimer(Arg);
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          16:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FieldValue9 := 19;
                UpdateAsynPro7(FieldValue21, 18);
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          17:
            begin
              if Pos('+FCON', FieldText3) <> 0 then                   { Locate the text in the string. }
              begin
                UpdateAsynPro7(FieldValue21, FieldWord9);
                FieldValue20 := 0;
                FieldValue9 := 18;
              end
              else if (Pos('BUSY', FieldText3) <> 0) or (Pos('ANSWER', FieldText3) <> 0) then
              begin
                Inc(FieldWord21);
                if (FieldWord21 < FieldWord20) or (FieldWord20 = 0) then
                begin
                  FieldWord15 := 3;
                  FieldValue39 := 1;
                  FieldValue9 := 8;
                  UpdateAsynPro7(FieldValue21, FieldWord22);
                end
                else
                begin
                  FaxDataUpdateFaxData16(Arg, 0, 0);
                  if FlagIsSet(FieldWord23, 1) <> 0 then              { Test the selected bits. }
                  begin
                    FaxCArea27(FieldCount4, 9802);
                    FieldValue39 := 1;
                    FieldValue9 := 43;
                  end
                  else
                  begin
                    Close(FieldData2);
                    if IOResult = 0 then
                    begin
                    end;
                    FaxCArea27(FieldCount4, 9802);
                    RunFaxData2(Arg, FieldText10, FieldText8, 2);
                    UpdateAsynPro9(0);
                    FieldValue9 := 1;
                  end;
                end;
              end
              else if Integer(Pos('VOICE', FieldText3)) > 0 then
              begin
                FaxCArea27(FieldCount4, 9800);
                FieldValue9 := 43;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          18:
            begin
              if Pos('+FDIS', FieldText3) <> 0 then                   { Locate the text in the string. }
              begin
                ApFaxFindText(FieldText3);
                DispatchFaxClass2(Arg, FieldText3);
                FieldWord15 := 40;
                FieldValue39 := 1;
                FaxClassStartTimer(Arg);
              end
              else if Pos('FCSI', FieldText3) <> 0 then
              begin
                ApFaxFindText(FieldText3);
                FieldData17 := GetApFax(FieldText3);
                FieldWord15 := 41;
                FieldValue39 := 1;
                FaxClassStartTimer(Arg);
              end
              else if Integer(Pos('+FDCS', FieldText3)) > 0 then
              begin
                ApFaxFindText(FieldText3);
                DispatchFaxClass2(Arg, FieldText3);
                FieldWord15 := 40;
                FieldValue39 := 1;
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass2(Arg, 'AT+FDT');
              end
              else if FaxClassFindText2(Arg) <> 0 then
              begin
                FieldValue9 := 19;
                UpdateAsynPro7(FieldValue21, 18);
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          19:
            begin
              if ClosArea157(FieldCount4) <> 0 then
              begin
                ClosArea156(FieldCount4, Value15);
              end
              else
              begin
                Value15 := 0;
              end;
              if (Value15 = 17) or (AsynPro7GetAsynPro72(FieldData3) <> 0) then
              begin
                FieldValue9 := 20;
                UpdateAsynPro7(FieldValue21, FieldWord27);
              end;
            end;
          20:
            begin
              if FlagIsSet(FieldWord23, 16) = 0 then                  { Test the selected bits. }
              begin
                DosUti24UpdateDosUti2416(FieldCount4, 0, 0, 2);
              end;
              FieldWord15 := 4;
              if DosUti24GetDosUti243(FieldCount4) >= 2048 then
              begin
                FieldValue9 := 21;
              end
              else if AsynPro7GetAsynPro72(FieldData3) <> 0 then
              begin
                FaxCArea27(FieldCount4, 2923);
                FieldValue9 := 43;
              end;
            end;
          21:
            begin
              if FieldValue57 <> 0 then
              begin
                FieldWord26 := 1;
                FieldValue25 := 1;
                { Locate the text in the string. }
                FieldFlag4 := Pos('.'+FileArea53, FieldText9) <> 0;
              end;
              if ApFaxReadBlock(FieldPtr6, 16, Ord(FieldValue37 = 49)) = 0 then
              begin
                FaxCArea27(FieldCount4, 9803);
                FieldValue9 := 43;
                goto Branch;
              end;
              if FieldValue54 <> 0 then
              begin
                TextBuf2 := FaxDataGetFaxData10(Arg, FieldText5);
                ProcessFaxClass5(Arg, FaxCArea);
                Num5 := DosUti24GetDosUti242(FieldCount4);
                for Num := Num5 to FaxCArea3 do
                begin
                  FaxCArea26(FieldCount4, 0);
                end;
                for Num := 1 to PFields56(PPointer(FieldPtr6)^)^.v do
                begin
                  RunApFax9(FieldPtr6, TextBuf2, vAb, PByte(FieldPtr9)^, FieldValue67, 1);
                  PollFaxClass(Arg, PByte(FieldPtr9)^, FieldWord19);
                end;
                FieldWord19 := 1;
              end
              else
              begin
                ProcessFaxClass5(Arg, FaxCArea);
              end;
              Num5 := DosUti24GetDosUti242(FieldCount4);
              for Num := Num5 to FaxCArea3 do
              begin
                FaxCArea26(FieldCount4, 0);
              end;
              if FieldValue57 = 0 then
              begin
                FieldValue9 := 24;
              end
              else
              begin
                FieldValue9 := 22;
              end;
            end;
          22:
            begin
              FieldPtr7 := nil;
              if FieldValue59 <> 0 then
              begin
                Close(FieldData2);                                    { Release the file handle. }
                UpdateAsynPro9(IOResult);
                UpdateAsynPro9(FaxClassReadBlock2(Arg, FieldText9));
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue9 := 43;
                  goto Branch;
                end;
                UpdateAsynPro9(FaxClassReadBlock(Arg, FieldWord10));
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue9 := 43;
                  goto Branch;
                end;
                BlockRead(FieldData2, FieldValue60, 16);              { Read the next block. }
                FieldValue58 := FlagIsSet(FieldWord17, 4);
                Num6 := IOResult;
                if Num6 <> 0 then
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue9 := 43;
                  goto Branch;
                end;
                FieldValue9 := 24;
              end
              else
              begin
                FieldValue55 := FileMode;
                FileMode := 64;
                Assign(FieldFile, FieldText9);                        { Associate the file with its DOS name. }
                Reset(FieldFile);
                FileMode := FieldValue55;
                UpdateAsynPro9(IOResult);
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue9 := 43;
                  goto Branch;
                end
                else
                begin
                  FieldValue48 := 1;
                  FieldValue9 := 23;
                  if ApFaxReadBlock(FieldPtr6, 48, Ord(FieldValue37 = 49)) = 0 then
                  begin
                    FaxCArea27(FieldCount4, 9803);
                    FieldValue9 := 43;
                    goto Branch;
                  end;
                end;
                UpdateAsynPro7(FieldValue21, FieldWord27);
                FieldWord15 := 4;
              end;
            end;
          23:
            begin
              if DosUti24GetDosUti243(FieldCount4) >= 4096 then
              begin
                if Byte(Eof(FieldFile)) = 0 then                      { Check for the end of the file. }
                begin
                  ReadLn(FieldFile, TextBuf2);
                  UpdateAsynPro9(IOResult);
                  if AsynPro9GetAsynPro95 <> 0 then
                  begin
                    FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                    FieldValue9 := 43;
                    goto Branch;
                  end;
                  TextBuf2 := FaxDataGetFaxData10(Arg, TextBuf2);
                  for Num := 1 to PFields56(PPointer(FieldPtr6)^)^.v do
                  begin
                    RunApFax9(FieldPtr6, TextBuf2, vAb, PByte(FieldPtr9)^, FieldValue67, 1);
                    PollFaxClass(Arg, PByte(FieldPtr9)^, FieldWord19);
                  end;
                end
                else
                begin
                  ApFaxCopyData4(FieldPtr6, PByte(FieldPtr9)^, FieldValue67);
                  FaxClassUpdateFaxClass54(Arg, PByte(FieldPtr9)^, FieldWord19);
                  for Num := FieldWord19 to FieldWord11 do
                  begin
                    FaxCArea26(FieldCount4, 0);
                  end;
                  if FieldValue14 = 2 then
                  begin
                    FaxClassUpdateFaxClass48(Arg);
                    FieldWord15 := 4;
                  end;
                  FieldValue9 := 26;
                end;
                FieldWord15 := 4;
                FieldValue39 := 1;
                UpdateAsynPro7(FieldValue21, FieldWord27);
              end
              else if AsynPro7GetAsynPro72(FieldData3) <> 0 then
              begin
                FaxCArea27(FieldCount4, 2921);
                FieldValue39 := 1;
                FieldValue9 := 43;
                goto Branch;
              end;
            end;
          24:
            begin
              FieldPtr7 := nil;
              FieldCount7 := FieldCount13;
              FieldValue9 := 25;
              FieldValue39 := 1;
              UpdateAsynPro7(FieldValue21, FieldWord27);
            end;
          25:
            begin
              if DosUti24GetDosUti243(FieldCount4) >= 4096 then
              begin
                Num5 := 0;
                while (Num5 < FaxCArea2) and (DosUti24GetDosUti242(FieldCount4) <= FaxCArea3) and (DosUti24GetDosUti243(
  FieldCount4) >= 4096) do
                begin
                  Inc(Num5);
                  if FieldCount6<FieldCount7 then
                  begin
                    if FieldValue58 <> 0 then
                    begin
                      UpdateAsynPro9(FaxClassReadBlock4);
                    end
                    else
                    begin
                      { Read the next block. }
                      BlockRead(FieldData2, PByte(FieldPtr9)^, 4096, FieldWord19);
                      Inc(FieldCount6, FieldWord19);
                      UpdateAsynPro9(IOResult);
                    end;
                    if AsynPro9GetAsynPro95 <> 0 then
                    begin
                      FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                      FieldValue9 := 43;
                      goto Branch;
                    end;
                    FaxClassUpdateFaxClass54(Arg, PByte(FieldPtr9)^, FieldWord19);
                    UpdateAsynPro7(FieldValue21, FieldWord27);
                  end
                  else
                  begin
                    if FieldValue14 = 2 then
                    begin
                      FaxClassUpdateFaxClass48(Arg);
                      FieldWord15 := 4;
                    end;
                    FieldValue9 := 26;
                    UpdateAsynPro7(FieldValue21, FieldWord27);
                    Num5 := FaxCArea2 + 1;
                  end;
                end;
              end
              else if AsynPro7GetAsynPro72(FieldData3) <> 0 then
              begin
                FaxCArea27(FieldCount4, 2921);
                FieldValue39 := 1;
                FieldValue9 := 43;
                goto Branch;
              end;
            end;
          26:
            begin
              if DosUti24GetDosUti242(FieldCount4) <= 1 then
              begin
                if FlagIsSet(FieldWord23, 16) = 0 then                { Test the selected bits. }
                begin
                  DosUti24UpdateDosUti2417(FieldCount4);
                end;
                if FieldValue14 = 2 then
                begin
                  FieldValue9 := 27;
                end
                else
                begin
                  FieldValue9 := 36;
                end;
                FieldValue39 := 1;
                FieldWord15 := 4;
              end
              else if AsynPro7GetAsynPro72(FieldData3) <> 0 then
              begin
                FaxCArea27(FieldCount4, 2923);
                FieldValue39 := 1;
                FieldValue9 := 43;
              end;
            end;
          27:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                FieldWord29 := 0;
                FieldValue9 := 28;
                FieldWord15 := 5;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          28:
            begin
              Inc(FieldWord29);
              if FieldWord29 > 3 then
              begin
                FaxCArea27(FieldCount4, 2923);
                FieldValue39 := 1;
                FieldValue9 := 43;
              end
              else
              begin
                AsynPro7UpdateAsynPro73(FaxCArea19Word);
                RunFaxClass5(Arg);
                FieldValue9 := 29;
              end;
            end;
          29:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                if (FieldValue62 <> 0) and ((Longint(FieldIndex)<FieldWord8) or (FieldValue25 <> 0)) then
                begin
                  FaxClassUpdateFaxClass49(Arg, 79);
                end
                else
                begin
                  FaxClassUpdateFaxClass49(Arg, 47);
                end;
                FaxClassStartTimer(Arg);
                FieldValue9 := 30;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          30:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                AsynPro7UpdateAsynPro73(FaxCArea18);
                RunFaxClass4(Arg);
                FieldValue9 := 32;
                UpdateAsynPro7(FieldValue21, 54);
                FieldValue68 := 0;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          31:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                AsynPro7UpdateAsynPro73(FaxCArea18);
                RunFaxClass4(Arg);
                FieldValue9 := 32;
                UpdateAsynPro7(FieldValue21, 54);
                FieldValue68 := 0;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          32:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FieldValue68 := 1;
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindTextError(Arg) <> 0 then
              begin
                FieldValue9 := 28;
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                if FieldValue61 <> 0 then
                begin
                  FieldValue61 := 0;
                  case FieldValue41 of
                    204:
                      begin
                        if (Longint(FieldIndex)<FieldWord8) or (FieldValue25 <> 0) then
                        begin
                          if FaxClassReadBlock3(Arg) = 0 then
                          begin
                            FieldValue9 := 43;
                            goto Branch;
                          end;
                          RunFaxClass5(Arg);
                          FieldValue9 := 11;
                        end
                        else
                        begin
                          RunFaxClass5(Arg);
                          FieldValue9 := 33;
                        end;
                      end;
                    76:
                      begin
                        FaxCArea27(FieldCount4, 9807);
                        FieldValue9 := 43;
                      end;
                    140:
                      begin
                        if (Longint(FieldIndex)<FieldWord8) or (FieldValue25 <> 0) then
                        begin
                          if FaxClassReadBlock3(Arg) = 0 then
                          begin
                            FieldValue9 := 43;
                            goto Branch;
                          end;
                          RunFaxClass3(Arg, 'AT+FTM='+FieldText11);
                          FieldValue9 := 16;
                        end
                        else
                        begin
                          RunFaxClass5(Arg);
                          FieldValue9 := 33;
                        end;
                      end;
                  end;
                end
                else
                begin
                  RunFaxClass4(Arg);
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          33:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassUpdateFaxClass49(Arg, 251);
                FaxClassStartTimer(Arg);
                FieldValue9 := 34;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          34:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass2(Arg, 'ATH');
                UpdateAsynPro7(FieldValue21, 36);
                FieldValue9 := 35;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          35:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue9 := 41;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          36:
            begin
              FaxCArea26(FieldCount4, 16);
              FaxCArea26(FieldCount4, 3);
              FieldValue9 := 37;
              FieldValue20 := 0;
              UpdateAsynPro7(FieldValue21, FieldWord27);
              FieldWord15 := 5;
              FieldValue39 := 1;
            end;
          37:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                if (FieldValue62 <> 0) and ((FieldValue25 <> 0) or (Longint(FieldIndex)<FieldWord8)) then
                begin
                  TextBuf2 := 'AT+FET=0';
                end
                else
                begin
                  TextBuf2 := 'AT+FET=2';
                end;
                RunFaxClass2(Arg, TextBuf2);
                FieldValue9 := 38;
                UpdateAsynPro7(FieldValue21, FieldWord9);
              end
              else
              begin
                FaxCArea27(FieldCount4, 9807);
                FieldValue9 := 43;
              end;
            end;
          38:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue9 := 40;
              end
              else if FaxClassFindText3(Arg) <> 0 then
              begin
                FieldWord18 := FaxClassCopyText(Arg);
                FaxClassStartTimer(Arg);
              end
              else if Pos('FPTS', FieldText3) <> 0 then
              begin
                ApFaxFindText(FieldText3);
                FieldValue69 := 0;
                case FieldValue42 of
                  49, 51:
                    begin
                      FieldWord15 := 7;
                      FieldValue39 := 1;
                      FaxClassStartTimer(Arg);
                    end;
                  50:
                    begin
                      FieldValue69 := 1;
                      FieldWord15 := 6;
                      FieldValue9 := 39;
                      FieldValue39 := 1;
                      FaxClassStartTimer(Arg);
                    end;
                  52, 53:
                    begin
                      FaxCArea27(FieldCount4, 9902);
                      FieldValue39 := 1;
                      FieldValue9 := 43;
                    end;
                else
                  FaxCArea27(FieldCount4, 9809);
                  FieldValue39 := 1;
                  FieldValue9 := 43;
                end;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9809);
                FieldValue39 := 1;
                FieldValue9 := 43;
              end;
            end;
          39:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                Inc(FieldWord30);
                if FieldIndex3 > FieldIndex4 then
                begin
                  DosUti24UpdateDosUti249(FieldPtr5, 'AT+FK');
                  FaxCArea27(FieldCount4, 9807);
                  FieldValue39 := 1;
                  FieldValue9 := 43;
                end
                else
                begin
                  RunFaxClass2(Arg, 'AT+FDT');
                  if FieldValue62 <> 0 then
                  begin
                    UpdateAsynPro9(FaxClassReadBlock(Arg, FieldWord10));
                    if AsynPro9GetAsynPro95 <> 0 then
                    begin
                      FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                      FieldValue9 := 43;
                      goto Branch;
                    end;
                    BlockRead(FieldData2, FieldValue60, 16);          { Read the next block. }
                    FieldValue58 := FlagIsSet(FieldWord17, 4);
                    UpdateAsynPro9(IOResult);
                    if AsynPro9GetAsynPro95 <> 0 then
                    begin
                      FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                      FieldValue9 := 43;
                      goto Branch;
                    end;
                  end
                  else
                  begin
                    Close(FieldFile);                                 { Release the file handle. }
                    if IOResult <> 0 then
                    begin
                    end;
                    FieldValue48 := 0;
                  end;
                end;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9807);
                FieldValue39 := 1;
                FieldValue9 := 43;
              end;
            end;
          40:
            begin
              if (FieldValue62 <> 0) and ((Longint(FieldIndex)<FieldWord8) or (FieldValue25 <> 0)) then
              begin
                if FaxClassReadBlock3(Arg) = 0 then
                begin
                  FieldValue9 := 43;
                  goto Branch;
                end;
                RunFaxClass2(Arg, 'AT+FDT');
                FieldValue9 := 18;
              end
              else
              begin
                FieldValue9 := 41;
              end;
            end;
          41:
            begin
              if FieldValue48 <> 0 then
              begin
                Close(FieldFile);                                     { Release the file handle. }
                if IOResult = 0 then
                begin
                end;
                FieldValue48 := 0;
              end;
              Close(FieldData2);
              if IOResult = 0 then
              begin
              end;
              FieldWord30 := 0;
              FieldValue25 := 0;
              RunFaxData2(Arg, FieldText10, FieldText8, 1);
              FieldValue9 := 1;
              SetFaxClass3(Arg, 0);
            end;
          43:
            begin
              Close(FieldData2);                                      { Release the file handle. }
              if IOResult <> 0 then
              begin
              end;
              if FieldValue48 <> 0 then
              begin
                Close(FieldFile);
                if IOResult <> 0 then
                begin
                end;
                FieldValue48 := 0;
              end;
              FieldWord24 := AsynPro9GetAsynPro95;
              RunFaxData2(Arg, FieldText10, FieldText8, 2);
              FaxClassReadBlock5;
              UpdateAsynPro9(FieldWord24);
              { Test the selected bits. }
              if (FlagIsSet(FieldWord23, 4) <> 0) or (FlagIsSet(FieldWord23, 1) <> 0) or (AsynPro9GetAsynPro95 = 2926)
  then
              begin
                FaxDataUpdateFaxData16(Arg, 0, 1);
                PFields57(FieldPtr5)^.v := 0;
                FieldValue9 := 44;
              end
              else
              begin
                FieldValue9 := 1;
              end;
            end;
          42:
            begin
              UpdateAsynPro9(0);
              FaxDataUpdateFaxData16(Arg, 0, 1);
              FieldValue9 := 44;
              PFields57(FieldPtr5)^.v := 0;
            end;
        end;
        Branch:
        RunFaxClass10 := 1;
        case FieldValue9 of
          9, 10, 11, 12, 13, 14, 15, 16:
            begin
              RunFaxClass10 := 2;
            end;
          1, 7, 22, 21, 24, 41, 42, 43:
            begin
              RunFaxClass10 := 0;
            end;
          44:
            begin
              RunFaxClass10 := 3;
            end;
        end;
        FieldWord24 := AsynPro9GetAsynPro95;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassSetStatus8(Arg: Pointer);
var
  Value: TByteArray2;
begin
  with PFields53(Arg)^ do
  begin
    with PFields62(FieldPtr4)^ do
    begin
      with PFields61(FieldPtr3)^ do
      begin
        PFields57(FieldPtr5)^.v := 1;
        FillChar(FieldValue56, 64, 0);                                { Initialise the work area. }
        FaxDataUpdateFaxData16(Arg, 1, 0);
        UpdateAsynPro9(0);
        FieldWord24 := 0;
        FieldValue9 := 1;
        FieldWord15 := 1;
        FieldCount15 := FieldCount14;
        if (FieldValue14 = 1) and (GetFaxClass(Arg, 1) = 0) then
        begin
          UpdateAsynPro9(9940);
        end
        else
        begin
          if FieldValue22 = 0 then
          begin
            if (FieldValue23 <> 0) and (FaxClassSetStatus4(Arg, FieldText4) = 0) then
            begin
              Exit;
            end;
            if FaxClassSetStatus4(Arg, FaxCArea10) = 0 then
            begin
              Exit;
            end;
            FieldValue22 := 1;
          end;
          if FieldValue14 = 2 then
          begin
            if FaxClassSetStatus4(Arg, 'AT+FCLASS=1') = 0 then
            begin
              Exit;
            end;
          end
          else if FaxClassSetStatus4(Arg, 'AT+FCLASS=2') = 0 then
          begin
            Exit;
          end;
          SetFaxClass3(Arg, 1);
          if FieldValue14 = 2 then
          begin
            FaxClassSetStatus5(Arg, 1);
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassClearFaxClass5(var Arg4; Arg2: TStr20; Arg: Longint);
begin
  if GetAsynPr11(Byte(Arg4), 14) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields63(Pointer(Arg4))^ do
    begin
      FaxClassUpdateFaxClass40(FieldValue3, Arg);
      if FieldCount11=0 then
      begin
        UpdateAsynPro9(8);
        FreeFaxClass3(Byte(Arg4));
        Exit;
      end;
      FaxDataSetStatus(FieldValue47, Arg2);
      if FieldCount10=0 then
      begin
        FreeFaxClass3(Byte(Arg4));
        Exit;
      end;
    end;
    with PFields66(Pointer(Arg4))^ do
    begin
      with PFields65(FieldPtr4)^ do
      begin
        with PFields64(FieldPtr3)^ do
        begin
          FillChar(FieldValue56, 64, 0);                              { Initialise the work area. }
          FillChar(FieldValue60, 16, 0);
          FieldWord10 := 1;
          FieldWord31 := 0;
          FieldValue71 := 255;
          FieldValue24 := 0;
        end;
      end;
      FieldValue6 := 1;
      FieldValue68 := 0;
      FieldValue70 := 0;
      FieldValue53 := 1;
    end;
  end;
end;

{$F+}
procedure FreeFaxClass3(var Arg);
begin
  with PFields67(Pointer(Arg))^ do
  begin
    FaxDataUpdateFaxData14(FieldValue47);
    FaxClassUpdateFaxClass41(FieldValue3);
  end;
  UpdateAsynPr11(Byte(Arg), 14);
end;

{$F+}
function GetFaxClass6(Arg: Pointer): Byte;
var
  Value4: TStr6;
  Temp17: TStr3 absolute Value4;
begin
  with PFields7(Arg)^ do
  begin
    with PFields69(FieldPtr4)^ do
    begin
      with PFields68(FieldPtr3)^ do
      begin
        GetFaxClass6 := 0;
        FaxClassUpdateFaxClass44(Arg);
        if ((FieldValue23 = 0) or (FaxClassSetStatus4(Arg, FieldText4) <> 0)) and (FaxClassSetStatus4(Arg, FaxCArea10) <>
  0) then
        begin
          FieldValue22 := 1;
          if FieldValue14 = 1 then
          begin
            FieldValue14 := GetFaxClass(Arg, FieldValue14);
          end;
          case FieldValue14 of
            2:
              begin
                Temp17 := '1';
              end;
            3:
              begin
                Temp17 := '2';
              end;
          else
            FaxCArea27(FieldCount4, 9805);
            Exit;
          end;
          if FaxClassSetStatus4(Arg, 'AT+FCLASS='+Value4) = 0 then
          begin
            Exit;
          end;
          SetFaxClass3(Arg, 1);
          if FieldValue14 = 3 then
          begin
            if FaxClassSetStatus4(Arg, 'AT+FCR=1') = 0 then
            begin
              Exit;
            end;
            if FaxClassSetStatus4(Arg, 'AT+FLID="'+FieldText7+'"') = 0 then
            begin
              Exit;
            end;
            if FaxClassSetStatus4(Arg, 'AT+FAA='+Chr(FieldValue72)) = 0 then
            begin
              Exit;
            end;
            if FaxClassSetStatus4(Arg, 'AT+FDCC=1,'+Chr(GetFaxClass2(Arg))+',0,2,0,0,0,0') = 0 then
            begin
              Exit;
            end;
          end;
          GetFaxClass6 := 1;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass55(Arg: Pointer);
begin
  with PFields72(Arg)^ do
  begin
    with PFields71(FieldPtr4)^ do
    begin
      with PFields70(FieldPtr3)^ do
      begin
        FieldValue53 := 19;
        FieldValue5 := 3;
        FieldValue22 := 1;
        FieldValue20 := 0;
        FieldValue73 := 1;
        UpdateAsynPro9(0);
        FieldWord10 := 0;
        FieldPtr7 := nil;
        FieldValue52 := 0;
        FieldValue38 := 0;
        FieldValue63 := 0;
        FieldValue62 := 0;
      end;
      FieldValue70 := 1;
      FaxDataUpdateFaxData16(Arg, 1, 0);
      UpdateAsynPro7(FieldValue21, FieldWord9);
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass56(Arg3: Pointer; Arg: Word);
var
  Temp2: TByteArray4;
begin
  with PFields73(PFields4(Arg3)^.v)^ do
  begin
    FieldWord7 := Arg;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass57(Arg3: Pointer; Arg: Byte);
var
  Temp2: TByteArray4;
begin
  with PFields74(PFields4(Arg3)^.v)^ do
  begin
    if Arg <> 0 then
    begin
      FieldValue8 := 49;
    end
    else
    begin
      FieldValue8 := 48;
    end;
  end;
end;

{$F+}
procedure FaxClassUpdateFaxClass58(Arg3: Pointer; Arg: Byte);
begin
  with PFields75(Arg3)^ do
  begin
    FieldValue68 := Arg;
  end;
end;

{$F+}
procedure FaxClassWriteBlock(Arg: Pointer);
var
  Value: Word;
begin
  with PFields7(Arg)^ do
  begin
    with PFields76(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        { Write the buffered data. }
        BlockWrite(FieldData2, PByte(FieldPtr9)^, FieldWord31, Value);
        UpdateAsynPro9(IOResult);
        if Value <> FieldWord31 then
        begin
          UpdateAsynPro9(160);
        end;
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
        end;
        FieldWord31 := 0;
      end;
    end;
  end;
end;

{$F+}
function RunFaxClass11(Arg: Pointer): Byte;
var
  Value: Byte;
  Temp2: Word;
  {$F+}
  function FaxClassSetStatus10(InnerArg: Byte): Byte;
  var
    Temp18: TByteArray1;
  begin
    with PFields7(Arg)^ do
    begin
      with PFields77(FieldPtr4)^ do
      begin
        with PFields5(FieldPtr3)^ do
        begin
          FaxClassSetStatus10 := 1;
          if FieldValue14 = 3 then
          begin
            PFields54(FieldPtr9)^[FieldWord31] := FaxClassGetFaxClass20(InnerArg);
          end
          else
          begin
            PFields54(FieldPtr9)^[FieldWord31] := InnerArg;
          end;
        end;
        Inc(FieldWord31);
        if FieldWord31 >= 4096 then
        begin
          FaxClassWriteBlock(Arg);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            FaxClassSetStatus10 := 0;
          end;
        end;
      end;
    end;
  end;

begin
  with PFields79(Arg)^ do
  begin
    with PFields78(FieldPtr4)^ do
    begin
      with PFields45(FieldPtr3)^ do
      begin
        RunFaxClass11 := 0;
        UpdateAsynPro9(0);
        if ClosArea157(FieldCount4) <> 0 then
        begin
          Temp2 := 0;
          while ClosArea157(FieldCount4) <> 0 do
          begin
            Inc(Temp2);
            if Temp2 > FaxCArea11 then
            begin
              Exit;
            end;
            ClosArea156(FieldCount4, Value);
            UpdateAsynPro9(0);
            if (Value = 3) and (FieldValue71 = 16) then
            begin
              FaxClassWriteBlock(Arg);
              RunFaxClass11 := 1;
              Exit;
            end;
            if (Value <> 16) or (Value = 16) and (FieldValue71 = 16) then
            begin
              if FaxClassSetStatus10(Value) <> 0 then
              begin
                Inc(FieldCount6);
              end
              else
              begin
                RunFaxClass11 := 1;
                Exit;
              end;
              if FieldValue71 = 16 then
              begin
                FieldValue71 := 255;
              end
              else
              begin
                FieldValue71 := Value;
              end;
            end
            else
            begin
              FieldValue71 := Value;
            end;
          end;
          UpdateAsynPro7(FieldValue21, FieldWord9);
        end
        else if AsynPro7GetAsynPro72(FieldData3) <> 0 then
        begin
          UpdateAsynPro9(2923);
          RunFaxClass11 := 1;
        end;
      end;
    end;
  end;
end;

{$F+}
function FaxClassWriteBlock2(Arg: Pointer): Word;
var
  Temp2: Word;
  Value4: Longint;
  Num: Word;
begin
  with PFields7(Arg)^ do
  begin
    with PFields81(FieldPtr4)^ do
    begin
      with PFields80(FieldPtr3)^ do
      begin
        with FieldData21 do
        begin
          FieldData20 := FieldText7;
          FieldCount16 := ApFaxReadDate;
        end;
      end;
      Value4 := FilePos(FieldData2);                                  { Read the current record number. }
      Temp2 := IOResult;
      if Temp2 <> 0 then
      begin
        FaxClassWriteBlock2 := Temp2;
      end
      else
      begin
        Seek(FieldData2, 0);
        if Temp2 <> 0 then
        begin
          FaxClassWriteBlock2 := Temp2;
        end
        else
        begin
          BlockWrite(FieldData2, FieldValue56, 64, Num);              { Write the buffered data. }
          Temp2 := IOResult;
          if (Temp2 = 0) and (Num <> 64) then
          begin
            Temp2 := 160;
          end;
          if Temp2 <> 0 then
          begin
            FaxClassWriteBlock2 := Temp2;
          end
          else
          begin
            Seek(FieldData2, Value4);                                 { Position the file before the next transfer. }
            Temp2 := IOResult;
            FaxClassWriteBlock2 := Temp2;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
function FaxClassWriteBlock3(Arg5: Pointer; Arg2: Word; var Arg): Word;
var
  Temp2: Word;
  Value6: Word;
  Num: Longint;
begin
  with PFields7(Arg5)^ do
  begin
    with PFields82(FieldPtr4)^ do
    begin
      with PFields6(FieldPtr3)^ do
      begin
        Num := FilePos(FieldData2);                                   { Read the current record number. }
        Temp2 := IOResult;
        if Temp2 <> 0 then
        begin
          FaxClassWriteBlock3 := Temp2;
        end
        else
        begin
          Temp2 := FaxClassReadBlock(Arg5, Arg2);
          if Temp2 <> 0 then
          begin
            FaxClassWriteBlock3 := Temp2;
          end
          else
          begin
            BlockWrite(FieldData2, Byte(Arg), 16, Value6);            { Write the buffered data. }
            Temp2 := IOResult;
            if (Temp2 = 0) and (Value6 <> 16) then
            begin
              Temp2 := 160;
            end;
            if Temp2 <> 0 then
            begin
              FaxClassWriteBlock3 := Temp2;
            end
            else
            begin
              Seek(FieldData2, Num);                                  { Position the file before the next transfer. }
              Temp2 := IOResult;
              FaxClassWriteBlock3 := Temp2;
            end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
function RunFaxClass12(Arg: Pointer): Byte;
label Branch2;
var
  Temp2: TByteArray3;
  Value15: Byte;
  Value6: Byte;
  Value18: Byte;
  Value4: Byte;
  Num: Word;
  Num3: Word absolute Temp2;
  {$F+}
  procedure FaxClassSetStatus11;
  begin
    with PFields83(Arg)^ do
    begin
      with PFields52(FieldPtr4)^ do
      begin
        with PFields6(FieldPtr3)^ do
        begin
          Value6 := 0;
          Value18 := 0;
          while (ClosArea157(FieldCount4) <> 0) and (Value6 = 0) do
          begin
            ClosArea156(FieldCount4, Value15);
            FieldText3 := FieldText3+Chr(Value15);
            if UppercaseAsynPro8(FieldValue18, Value15, #13#10, 0) <> 0 then
            begin
              FieldText3 := ApFaxGetApFax24(FieldText3);
              if FieldValue20 <> 0 then
              begin
                Value6 := 1;
                Value18 := 1;
                if FaxClassFindTextError(Arg) <> 0 then
                begin
                  FaxCArea27(FieldCount4, 9940);
                  FieldValue6 := 32;
                end
                else if (FaxClassFindText3(Arg) <> 0) and (FieldValue6 <> 30) then
                begin
                  FaxCArea27(FieldCount4, 9807);
                  FieldWord18 := FaxClassCopyText(Arg);
                  FieldValue6 := 32;
                end;
              end;
            end
            else if UppercaseAsynPro8(FieldValue19, Value15, #16#3, 0) <> 0 then
            begin
              FieldValue61 := FaxClassGetFaxClass25(Arg, Value4);
              if AsynPro9GetAsynPro95 = 9902 then
              begin
                if FieldValue6 <> 27 then
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue6 := 32;
                  Value18 := 1;
                end
                else
                begin
                  UpdateAsynPro9(0);
                end;
              end;
              if Value4 <> 0 then
              begin
                AsynPro7UpdateAsynPro73(FaxCArea18);
                RunFaxClass4(Arg);
                FieldValue6 := 10;
              end;
            end;
          end;
        end;
      end;
    end;
  end;

  {$F+}
  function FaxClassClearFaxClass6: Byte;
  var
    Temp18: TByteArray1;
  begin
    with PFields7(Arg)^ do
    begin
      with PFields85(FieldPtr4)^ do
      begin
        with PFields84(FieldPtr3)^ do
        begin
          FaxClassClearFaxClass6 := 0;
          FieldWord10 := 1;
          FillChar(FieldValue56, 64, 0);                              { Initialise the work area. }
          Move(FaxSignatureValue, FieldValue56, 6);
          FieldCount17 := ApFaxReadDate;
          FieldData23 := ClearStriHelp(FieldText13, 32, 20);
          FieldWord8 := 0;
          FieldCount5 := 64;
          FieldData22 := FaxDataGetFaxData9(Arg);
          Assign(FieldData2, FieldText8);
        end;
        Rewrite(FieldData2, 1);
        UpdateAsynPro9(IOResult);
        if AsynPro9GetAsynPro95 = 0 then
        begin
          BlockWrite(FieldData2, FieldValue56, 64);                   { Write the buffered data. }
          UpdateAsynPro9(IOResult);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            Exit;
          end;
        end
        else
        begin
          Exit;
        end;
      end;
    end;
    FaxClassClearFaxClass6 := 1;
  end;

  {$F+}
  function FaxClassWriteBlock5: Word;
  var
    Num7: Word;
  begin
    with PFields7(Arg)^ do
    begin
      with PFields87(FieldPtr4)^ do
      begin
        with PFields86(FieldPtr3)^ do
        begin
          Inc(FieldWord8);
          Num7 := FaxClassWriteBlock2(Arg);
          if Num7 = 0 then
          begin
            FieldCount13 := FieldCount6;
            Num7 := FaxClassWriteBlock3(Arg, FieldWord10, FieldValue60);
          end;
        end;
      end;
    end;
    FaxClassWriteBlock5 := Num7;
  end;

begin
  with PFields91(Arg)^ do
  begin
    with PFields90(FieldPtr4)^ do
    begin
      with PFields89(FieldPtr3)^ do
      begin
        UpdateAsynPro9(FieldWord24);
        if (AsynPro9GetAsynPro95 <> 2926) and (FaxClassGetFaxClass21(Arg) <> 0) then
        begin
          if (FieldValue14 = 3) and (FieldData24 > 7) then
          begin
            DosUti24UpdateDosUti249(FieldPtr5, 'AT+FK'#13);
          end;
          UpdateAsynPro9(2926);
          FieldValue6 := 32;
        end;
        if (FieldValue70 <> 0) and ((AsynPro7GetAsynPro72(FieldData18) <> 0) or (FieldValue39 <> 0)) then
        begin
          FieldValue39 := 0;
          UpdateAsynPro7(FieldValue64, FieldWord28);
          FaxDataUpdateFaxData16(Arg, 0, 0);
        end;
        case FieldValue6 of
          2, 3, 4, 5, 6, 8, 9, 10, 13, 11, 14, 15, 16, 17, 23, 24, 26, 27, 28, 20, 18, 19, 29, 30:
            begin
              FaxClassSetStatus11;
              if FieldValue6 = 6 then
              begin
                UpdateAsynPro7(FieldValue21, FieldWord9);
              end;
              if AsynPro7GetAsynPro72(FieldData3) <> 0 then
              begin
                case FieldValue6 of
                  10:
                    begin
                      if FieldWord33 < FaxCArea22 then
                      begin
                        Inc(FieldWord33);
                        FaxCArea26(FieldCount4, 103);
                        UpdateAsynPro7(FieldValue21, FaxCArea23);
                        FieldValue6 := 13;
                        goto Branch2;
                      end
                      else
                      begin
                        FaxCArea27(FieldCount4, 2923);
                        FieldValue6 := 32;
                      end;
                    end;
                  27:
                    begin
                      FieldValue6 := 31;
                    end;
                else
                  FaxCArea27(FieldCount4, 2923);
                  FieldValue6 := 32;
                end;
              end
              else if Value18 = 0 then
              begin
                goto Branch2;
              end;
            end;
        end;
        case FieldValue6 of
          1:
            begin
              FieldWord31 := 0;
              FieldValue71 := 255;
              FieldValue20 := 0;
              FieldValue5 := 3;
              FieldWord10 := 0;
              FieldWord35 := 0;
              FieldPtr7 := nil;
              FieldValue52 := 0;
              FieldValue38 := 0;
              FieldValue63 := 0;
              FieldValue62 := 0;
              FieldWord33 := 0;
              FieldValue76 := 0;
              FaxCArea25(FieldCount4, 1, 1);
              if FieldValue14 = 2 then
              begin
                FieldValue6 := 2;
                RunFaxClass2(Arg, 'AT+FCLASS=1');
              end
              else
              begin
                FieldValue6 := 3;
                RunFaxClass2(Arg, 'AT+FCLASS=2');
              end;
              UpdateAsynPro7(FieldValue21, FieldWord9);
              DosUti24UpdateDosUti2412(FieldCount4);
              if FlagIsSet(FieldWord23, 16) = 0 then                  { Test the selected bits. }
              begin
                DosUti24UpdateDosUti2417(FieldCount4);
              end;
            end;
          2:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                SetFaxClass3(Arg, 1);
                FieldValue6 := 6;
                FieldWord15 := 20;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9805);
                FieldValue6 := 32;
              end;
            end;
          3:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                SetFaxClass3(Arg, 1);
                RunFaxClass2(Arg, 'AT+FDCC=1,'+Chr(GetFaxClass2(Arg))+',0,2,0,'+Chr(FieldValue66)+',0,0');
                FieldValue6 := 5;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9805);
                FieldValue6 := 32;
              end;
            end;
          5:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue6 := 6;
                FieldWord15 := 20;
              end
              else
              begin
                FaxCArea27(FieldCount4, 9805);
                FieldValue6 := 32;
              end;
            end;
          6:
            begin
              if Integer(Pos('RING', FieldText3)) > 0 then            { Locate the text in the string. }
              begin
                Inc(FieldWord35);
                if FieldIndex6 >= FieldIndex5 then
                begin
                  FieldValue5 := 3;
                  FieldValue6 := 7;
                  FieldValue70 := 1;
                  FaxDataUpdateFaxData16(Arg, 1, 0);
                  UpdateAsynPro7(FieldValue21, FieldWord9);
                end;
              end
              else if Integer(Pos('NO C', FieldText3)) > 0 then
              begin
                FieldWord15 := 21;
                FieldValue39 := 1;
              end
              else if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxCArea27(FieldCount4, 9801);
                FieldValue6 := 32;
              end
              else if Integer(Pos('VOICE', FieldText3)) > 0 then
              begin
                FaxCArea27(FieldCount4, 9800);
                FieldValue6 := 32;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          7:
            begin
              AsynPro7UpdateAsynPro7(FieldValue21, FieldWord9);
              RunFaxClass2(Arg, 'ATA');
              FieldWord15 := 22;
              FieldValue39 := 1;
              if FieldValue14 = 2 then
              begin
                FieldValue6 := 8;
              end
              else
              begin
                FieldValue6 := 18;
              end;
            end;
          8:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                ProcessFaxClass3(Arg);
                FieldValue6 := 9;
                FaxClassStartTimer(Arg);
                FieldValue73 := 1;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          9:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                DispatchFaxClass3(Arg, 1);
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass4(Arg);
                UpdateAsynPro7(FieldValue21, FaxCArea23);
                FieldValue6 := 10;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          10:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                if FieldValue61 <> 0 then
                begin
                  RunFaxClass3(Arg, 'AT+FRM='+FieldText11);
                  FieldValue6 := 11;
                  if FlagIsSet(FieldWord23, 16) = 0 then              { Test the selected bits. }
                  begin
                    with PFields88(FieldPtr5)^ do
                    begin
                      DosUti24UpdateDosUti2416(FieldCount4, FieldWord32 - FieldWord32 shr 2, FieldWord32 shr 2, 1);
                    end;
                  end;
                end
                else
                begin
                  RunFaxClass4(Arg);
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          13:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass5(Arg);
                FieldValue6 := 8;
              end
              else
              begin
                Inc(FieldWord33);
                FaxClassStartTimer(Arg);
              end;
            end;
          11:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FieldValue6 := 12;
                FieldPtr7 := nil;
                FieldWord34 := 0;
                UpdateAsynPro7(FieldValue21, FieldWord9);
                FieldWord24 := AsynPro9GetAsynPro95;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          12:
            begin
              if ClosArea157(FieldCount4) <> 0 then
              begin
                FieldWord24 := AsynPro9GetAsynPro95;
                while (ClosArea157(FieldCount4) <> 0) and (FieldValue6 = 12) do
                begin
                  ClosArea156(FieldCount4, Value15);
                  Inc(FieldCount6);
                  if Value15 <> 0 then
                  begin
                    Inc(FieldWord34);
                  end;
                  if Value15 = 16 then
                  begin
                    AsynPro7UpdateAsynPro73(10);
                    ClosArea156(FieldCount4, Value15);
                    if Value15 = 3 then
                    begin
                      Num := Word(Longint(FieldWord34) * 100 div FieldCount6);
                      if Num < FaxCArea12 then
                      begin
                        FieldValue6 := 15;
                        FaxClassStartTimer(Arg);
                      end
                      else
                      begin
                        RunFaxClass5(Arg);
                        FieldValue6 := 14;
                      end;
                    end;
                  end;
                end;
                UpdateAsynPro9(FieldWord24);
              end;
            end;
          14:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassUpdateFaxClass49(Arg, 68);
                if FieldText11<>'24' then
                begin
                  FaxClassStartTimer(Arg);
                end
                else
                begin
                  FaxCArea27(FieldCount4, 9806);
                  FieldValue6 := 32;
                end;
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass4(Arg);
                FieldValue6 := 10;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          15:
            begin
              if FaxClassFindTextCarrier(Arg) <> 0 then
              begin
                if FlagIsSet(FieldWord23, 16) = 0 then                { Test the selected bits. }
                begin
                  DosUti24UpdateDosUti2417(FieldCount4);
                end;
                RunFaxClass5(Arg);
                FieldValue6 := 16;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          16:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassUpdateFaxClass49(Arg, 132);
                FaxClassStartTimer(Arg);
                with PFields88(FieldPtr5)^ do
                begin
                  DosUti24UpdateDosUti2416(FieldCount4, FieldWord32 - FieldWord32 shr 2, FieldWord32 shr 2, 1);
                end;
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass3(Arg, 'AT+FRM='+FieldText11);
                FieldValue6 := 17;
                FieldValue73 := 0;
                if GetFaxData3(Arg, FieldText13) = 0 then
                begin
                  FaxCArea27(FieldCount4, 19919);
                  FieldValue39 := 1;
                  RunFaxData2(Arg, FieldText13, '', 5);
                  FieldValue6 := 31;
                end
                else if FaxClassClearFaxClass6 <> 0 then
                begin
                  RunFaxData2(Arg, FieldText13, FieldText8, 3);
                  FieldValue5 := 2;
                  FieldWord10 := 0;
                end
                else
                begin
                  FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                  FieldValue6 := 32;
                  goto Branch2;
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          17:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FieldValue6 := 21;
                FieldWord15 := 40;
                FieldValue39 := 1;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          18:
            begin
              if Integer(Pos('+FCON', FieldText3)) > 0 then           { Locate the text in the string. }
              begin
                UpdateAsynPro7(FieldValue21, FieldWord9);
                FieldWord15 := 23;
                FieldValue6 := 19;
                FieldValue73 := 1;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          19:
            begin
              if Integer(Pos('+FTSI', FieldText3)) > 0 then           { Locate the text in the string. }
              begin
                AsynPro7UpdateAsynPro7(FieldValue21, FieldWord9);
                ApFaxFindText(FieldText3);
                FieldData17 := GetApFax(FieldText3);
                if GetFaxData3(Arg, FieldText13) = 0 then
                begin
                  DosUti24UpdateDosUti249(FieldPtr5, 'AT+FKS'#13);
                  FaxCArea27(FieldCount4, 19919);
                  FieldValue39 := 1;
                  RunFaxData2(Arg, FieldText13, '', 5);
                  FieldValue6 := 31;
                end
                else
                begin
                  FieldWord15 := 41;
                  FieldValue39 := 1;
                  if FaxClassClearFaxClass6 <> 0 then
                  begin
                    RunFaxData2(Arg, FieldText13, FieldText8, 3);
                    FieldValue5 := 2;
                    FieldWord10 := 0;
                  end
                  else
                  begin
                    FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                    FieldValue6 := 32;
                    goto Branch2;
                  end;
                end;
              end
              else if Integer(Pos('+FDCS', FieldText3)) > 0 then
              begin
                AsynPro7UpdateAsynPro7(FieldValue21, FieldWord9);
                ApFaxFindText(FieldText3);
                DispatchFaxClass2(Arg, FieldText3);
                FieldWord15 := 40;
                FieldValue39 := 1;
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                RunFaxClass2(Arg, 'AT+FDR');
                FieldValue73 := 0;
                FieldValue39 := 1;
                FieldValue6 := 20;
                AsynPro7UpdateAsynPro7(FieldValue21, FieldWord9);
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          20:
            begin
              if Integer(Pos('+FDCS', FieldText3)) > 0 then           { Locate the text in the string. }
              begin
                UpdateAsynPro7(FieldValue21, FieldWord9);
                ApFaxFindText(FieldText3);
                DispatchFaxClass2(Arg, FieldText3);
                FieldWord15 := 40;
                FieldValue39 := 1;
              end
              else if FaxClassFindText2(Arg) <> 0 then
              begin
                with PFields88(FieldPtr5)^ do
                begin
                  DosUti24UpdateDosUti2416(FieldCount4, FieldWord32 - FieldWord32 shr 2, FieldWord32 shr 2, 1);
                end;
                FieldValue6 := 21;
                FieldValue73 := 1;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          21:
            begin
              FieldValue73 := 0;
              Inc(FieldWord10);
              case FieldValue5 of
                2:
                  begin
                    FillChar(FieldValue60, 16, 0);                    { Initialise the work area. }
                    if FieldValue75 <> 0 then
                    begin
                      FieldWord17 := FieldWord17 or 1;
                    end;
                    BlockWrite(FieldData2, FieldValue60, 16);
                    UpdateAsynPro9(IOResult);
                    if AsynPro9GetAsynPro95 <> 0 then
                    begin
                      FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                      FieldValue6 := 32;
                      goto Branch2;
                    end;
                  end;
                3:
                  begin
                    Close(FieldData2);                                { Release the file handle. }
                    if IOResult = 0 then
                    begin
                    end;
                    if FaxClassClearFaxClass6 <> 0 then
                    begin
                      RunFaxData2(Arg, FieldText13, FieldText8, 3);
                      FillChar(FieldValue60, 16, 0);
                      if FieldValue75 <> 0 then
                      begin
                        FieldWord17 := FieldWord17 or 1;
                      end;
                      BlockWrite(FieldData2, FieldValue60, 16);       { Write the buffered data. }
                      UpdateAsynPro9(IOResult);
                      if AsynPro9GetAsynPro95 <> 0 then
                      begin
                        FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                        FieldValue6 := 32;
                        goto Branch2;
                      end;
                    end
                    else
                    begin
                      FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                      FieldValue6 := 32;
                      goto Branch2;
                    end;
                  end;
              end;
              FieldWord31 := 0;
              FieldValue71 := 255;
              UpdateAsynPro7(FieldValue21, FieldWord9);
              FieldPtr7 := nil;
              if FieldValue14 = 3 then
              begin
                FaxCArea26(FieldCount4, 18);
              end;
              FieldValue6 := 22;
              FieldWord15 := 24;
              FieldValue39 := 1;
            end;
          22:
            begin
              if RunFaxClass11(Arg) <> 0 then
              begin
                if AsynPro9GetAsynPro95 = 0 then
                begin
                  FieldValue71 := 255;
                  FieldWord15 := 24;
                  FieldValue39 := 1;
                  FaxClassStartTimer(Arg);
                  if FlagIsSet(FieldWord23, 16) = 0 then              { Test the selected bits. }
                  begin
                    DosUti24UpdateDosUti2417(FieldCount4);
                  end;
                  if FieldValue14 = 2 then
                  begin
                    FieldValue6 := 23;
                  end
                  else
                  begin
                    FieldValue73 := 1;
                    FieldValue6 := 29;
                  end;
                end
                else
                begin
                  FieldValue6 := 32;
                  FieldValue39 := 1;
                end;
              end;
            end;
          23:
            begin
              if FaxClassFindTextCarrier(Arg) <> 0 then
              begin
                RunFaxClass4(Arg);
                FieldValue6 := 24;
                FieldValue73 := 1;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          24:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                if FieldValue61 <> 0 then
                begin
                  FieldValue61 := 0;
                  FieldFlag5 := FieldValue41 and 254 = 78;
                  FieldValue6 := 25;
                  FieldWord15 := 25;
                  FieldValue76 := 1;
                  FieldValue39 := 1;
                end
                else
                begin
                  RunFaxClass4(Arg);
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          25:
            begin
              Num3 := FaxClassWriteBlock5;
              if Num3 <> 0 then
              begin
                FieldValue6 := 32;
                goto Branch2;
              end;
              RunFaxClass5(Arg);
              FieldValue6 := 26;
              FieldWord15 := 26;
              FieldValue76 := 1;
              FieldValue39 := 1;
            end;
          26:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassUpdateFaxClass49(Arg, 140);
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue73 := 0;
                if FieldValue74 <> 0 then
                begin
                  RunFaxClass3(Arg, 'AT+FRM='+FieldText11);
                  FieldValue5 := 2;
                  FieldValue6 := 21;
                end
                else
                begin
                  AsynPro7UpdateAsynPro73(FaxCArea18);
                  RunFaxClass4(Arg);
                  FieldValue6 := 27;
                  Close(FieldData2);                                  { Release the file handle. }
                  if IOResult = 0 then
                  begin
                  end;
                  RunFaxData2(Arg, FieldText13, FieldText8, 4);
                  FieldValue62 := 0;
                  FieldWord15 := 27;
                  FieldValue39 := 1;
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          27:
            begin
              if FaxClassFindText2(Arg) <> 0 then
              begin
                FaxClassStartTimer(Arg);
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                if FieldValue61 <> 0 then
                begin
                  RunFaxClass2(Arg, 'ATH0');
                  FieldValue6 := 28;
                end
                else
                begin
                  RunFaxClass4(Arg);
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          28:
            begin
              if FaxClassFindText(Arg) <> 0 then
              begin
                FieldWord15 := 28;
                FieldValue39 := 1;
                FieldValue6 := 31;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          29:
            begin
              if Integer(Pos('+FPTS', FieldText3)) > 0 then           { Locate the text in the string. }
              begin
                FieldWord15 := 25;
                FieldValue39 := 1;
                ApFaxFindText(FieldText3);
                case FieldValue42 of
                  49, 51, 53:
                    begin
                      FieldValue76 := 1;
                      UpdateAsynPro9(FaxClassWriteBlock5);
                      if AsynPro9GetAsynPro95 <> 0 then
                      begin
                        FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                        FieldValue6 := 32;
                        goto Branch2;
                      end;
                    end;
                else
                  FieldValue76 := 0;
                  if FaxClassReadBlock(Arg, FieldWord10) <> 0 then
                  begin
                    FieldValue6 := 32;
                  end
                  else
                  begin
                    Truncate(FieldData2);
                    UpdateAsynPro9(IOResult);
                    if AsynPro9GetAsynPro95 <> 0 then
                    begin
                      FaxCArea27(FieldCount4, AsynPro9GetAsynPro95);
                      FieldValue6 := 32;
                      goto Branch2;
                    end;
                  end;
                end;
              end
              else if Integer(Pos('+FET', FieldText3)) > 0 then
              begin
                FieldWord15 := 26;
                FieldValue39 := 1;
                ApFaxFindText(FieldText3);
                case FieldValue42 of
                  48:
                    begin
                      FieldValue5 := 2;
                    end;
                  49:
                    begin
                      FieldValue5 := 3;
                    end;
                  50:
                    begin
                      FieldValue5 := 4;
                    end;
                  51:
                    begin
                      FieldValue5 := 1;
                    end;
                else
                  FieldValue5 := 0;
                end;
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue73 := 0;
                RunFaxClass2(Arg, 'AT+FDR');
                if FieldValue5 = 4 then
                begin
                  Close(FieldData2);                                  { Release the file handle. }
                  if IOResult = 0 then
                  begin
                  end;
                  RunFaxData2(Arg, FieldText13, FieldText8, 4);
                  FieldValue62 := 0;
                  FieldValue6 := 30;
                  FieldWord15 := 27;
                  FieldValue39 := 1;
                end
                else
                begin
                  FieldValue6 := 20;
                end;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          30:
            begin
              if FaxClassFindText3(Arg) <> 0 then
              begin
                FieldWord18 := FaxClassCopyText(Arg);
                FieldWord15 := 28;
                FieldValue39 := 1;
                FieldValue20 := 0;
              end
              else if Integer(Pos('+FET', FieldText3)) > 0 then
              begin
                FieldWord15 := 27;
                FieldValue39 := 1;
                FieldValue20 := 0;
              end
              else if FaxClassFindText(Arg) <> 0 then
              begin
                FieldValue6 := 31;
              end
              else
              begin
                FaxClassStartTimer(Arg);
              end;
            end;
          32:
            begin
              FieldValue73 := 0;
              FieldWord24 := AsynPro9GetAsynPro95;
              if FieldValue62 <> 0 then
              begin
                if FaxClassWriteBlock5 <> 0 then
                begin
                end;
                Close(FieldData2);                                    { Release the file handle. }
                if IOResult <> 0 then
                begin
                end;
                RunFaxData2(Arg, FieldText13, FieldText8, 6);
              end;
              if DosUti24GetDosUti249(FieldCount4) <> 0 then
              begin
                AsynPro7UpdateAsynPro73(FaxCArea15);
                DosUti24UpdateDosUti249(FieldPtr5, '+++');
                AsynPro7UpdateAsynPro73(FaxCArea15);
                RunFaxClass2(Arg, 'ATH');
              end;
              if DosUti24GetDosUti249(FieldCount4) <> 0 then
              begin
                FaxClassUpdateFaxClass44(Arg);
              end;
              UpdateAsynPro9(FieldWord24);
              if FieldValue70 <> 0 then
              begin
                FaxDataUpdateFaxData16(Arg, 0, 1);
                FieldValue70 := 0;
              end;
              { Test the selected bits. }
              if (FlagIsSet(FieldWord23, 4) <> 0) or (AsynPro9GetAsynPro95 = 2926) then
              begin
                FieldValue6 := 33;
                PFields57(FieldPtr5)^.v := 0;
              end
              else
              begin
                FieldValue6 := 1;
              end;
            end;
          31:
            begin
              SetFaxClass3(Arg, 0);
              FaxDataUpdateFaxData16(Arg, 0, 1);
              FieldValue70 := 0;
              if FieldValue68 <> 0 then
              begin
                FieldValue6 := 33;
                UpdateAsynPro9(0);
                PFields57(FieldPtr5)^.v := 0;
              end
              else
              begin
                FieldValue6 := 1;
              end;
            end;
        end;
        Branch2:
        RunFaxClass12 := 2;
        case FieldValue6 of
          2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 22, 29, 23, 24, 25, 26, 27, 28, 30:
            begin
              if FieldValue73 <> 0 then
              begin
                RunFaxClass12 := 2;
              end
              else
              begin
                RunFaxClass12 := 1;
              end;
            end;
          1, 7, 21, 31, 32:
            begin
              if FieldValue73 <> 0 then
              begin
                RunFaxClass12 := 2;
              end
              else
              begin
                RunFaxClass12 := 0;
              end;
            end;
          33:
            begin
              RunFaxClass12 := 3;
            end;
        end;
        FieldWord24 := AsynPro9GetAsynPro95;
      end;
    end;
  end;
end;

{$F+}
procedure FaxClassSetStatus12(Arg: Pointer);
begin
  with PFields94(Arg)^ do
  begin
    with PFields93(FieldPtr4)^ do
    begin
      with PFields92(FieldPtr3)^ do
      begin
        FieldValue6 := FieldValue53;
        UpdateAsynPro9(0);
        FieldWord24 := 0;
        PFields57(FieldPtr5)^.v := 1;
        if (FieldValue14 = 1) and (GetFaxClass(Arg, 1) = 0) then
        begin
          UpdateAsynPro9(9940);
        end
        else
        begin
          if FieldValue22 = 0 then
          begin
            if (FieldValue23 <> 0) and (FaxClassSetStatus4(Arg, FieldText4) = 0) then
            begin
              Exit;
            end;
            if FaxClassSetStatus4(Arg, FaxCArea10) = 0 then
            begin
              Exit;
            end;
            FieldValue22 := 1;
          end;
          if FieldValue53 <> 19 then
          begin
            if FieldValue14 = 2 then
            begin
              if FaxClassSetStatus4(Arg, 'AT+FCLASS=1') = 0 then
              begin
                Exit;
              end;
              SetFaxClass3(Arg, 1);
            end
            else
            begin
              if FaxClassSetStatus4(Arg, 'AT+FCLASS=2') = 0 then
              begin
                Exit;
              end;
              SetFaxClass3(Arg, 1);
              if FaxClassSetStatus4(Arg, 'AT+FCR=1') = 0 then
              begin
                Exit;
              end;
              if FaxClassSetStatus4(Arg, 'AT+FLID="'+FieldText7+'"') = 0 then
              begin
                Exit;
              end;
              if FaxClassSetStatus4(Arg, 'AT+FAA='+Chr(FieldValue72)) = 0 then
              begin
                Exit;
              end;
            end;
          end;
          if FieldValue14 = 2 then
          begin
            FaxClassSetStatus5(Arg, 0);
            Inc(FieldWord13);
            repeat
              Dec(FieldWord13);
            until FaxRateTailView[FieldWord13] <= FieldWord14;
          end;
        end;
      end;
    end;
  end;
end;

end.
