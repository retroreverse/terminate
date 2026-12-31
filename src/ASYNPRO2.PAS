{ Async Professional Kermit. }
{$G+,A-}
unit AsynPro2;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, AsynPro6, DosUti24, AsynPro7, AsynPr11, StriHelp;
type
  TView = record case Byte of 0: (Filler: array[1..29] of Byte; FieldWord: Word) end;
  PFields = ^TView;
  TView2 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..74] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..264] of Byte; FieldValue2: Byte) end;
  PFields2 = ^TView2;
  TView3 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldValue3: Byte);
    1: (Filler2: array[1..17] of Byte; FieldValue4: Byte);
    2: (Filler3: array[1..29] of Byte; FieldWord: Word);
    3: (Filler4: array[1..366] of Byte; FieldWord2: Word);
    4: (Filler5: array[1..368] of Byte; FieldWord3: Word);
    5: (Filler6: array[1..549] of Byte; FieldPtr2: Pointer);
    6: (Filler7: array[1..559] of Byte; FieldValue5: Byte) end;
  PFields3 = ^TView3;
  TView4 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..25] of Byte; FieldValue6: Byte);
    2: (Filler3: array[1..26] of Byte; FieldData: TByteArray13);
    3: (Filler4: array[1..52] of Byte; FieldValue7: Byte);
    4: (Filler5: array[1..53] of Byte; FieldValue8: Byte);
    5: (Filler6: array[1..54] of Byte; FieldValue9: Byte);
    6: (Filler7: array[1..62] of Byte; FieldValue10: Byte) end;
  PFields4 = ^TView4;
  TView5 = record case Byte of 0: (Filler: array[1..10] of Byte; FieldPtr3: Pointer);
    1: (Filler2: array[1..65] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..264] of Byte; FieldPtr5: Pointer) end;
  PFields5 = ^TView5;
  PLongint = ^Longint;
  TFields = record x: array[1..11] of Byte; v: Word end;
  TFields2 = record x: array[1..10] of Byte; v: Byte end;
  TItems = array[0..64999] of Byte;
  TFields3 = record x: array[1..7] of Byte; v: Byte end;
  TView6 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldValue11: Byte);
    1: (Filler2: array[1..29] of Byte; FieldWord: Word);
    2: (Filler3: array[1..401] of Byte; FieldPtr6: Pointer) end;
  PFields6 = ^TView6;
  TView7 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..10] of Byte; FieldValue12: Byte);
    2: (Filler3: array[1..26] of Byte; FieldData: TByteArray13);
    3: (Filler4: array[1..65] of Byte; FieldValue13: Byte);
    4: (Filler5: array[1..74] of Byte; FieldValue: Byte) end;
  PFields7 = ^TView7;
  TView8 = record case Byte of 0: (Filler: Byte) end;
  PFields8 = ^TView8;
  TView9 = record case Byte of 0: (FieldValue14: Byte);
    1: (FieldPtr: Pointer);
    2: (Filler3: array[1..10] of Byte; FieldValue12: Byte);
    3: (Filler4: array[1..65] of Byte; FieldValue13: Byte) end;
  PFields9 = ^TView9;
  TView10 = record case Byte of 0: (Filler: array[1..9] of Byte; FieldValue15: Byte);
    1: (Filler2: array[1..11] of Byte; FieldWord4: Word) end;
  TView11 = record case Byte of 0: (Filler: array[1..9] of Byte; FieldValue15: Byte) end;
  TView12 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler2: array[1..29] of Byte; FieldWord: Word);
    2: (Filler3: array[1..33] of Byte; FieldWord5: Word) end;
  PFields10 = ^TView12;
  TView13 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..26] of Byte; FieldValue16: Byte);
    2: (Filler3: array[1..26] of Byte; FieldData2: TView10);
    3: (Filler4: array[1..26] of Byte; FieldData3: TView11) end;
  PFields11 = ^TView13;
  TView14 = record case Byte of 0: (Filler: array[1..18] of Byte; FieldCount2: Longint);
    1: (Filler2: array[1..18] of Byte; FieldWord6: Word) end;
  PFields12 = ^TView14;
  TView15 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..33] of Byte; FieldValue17: Byte);
    2: (Filler3: array[1..59] of Byte; FieldWord7: Word);
    3: (Filler4: array[1..61] of Byte; FieldValue18: Byte) end;
  PFields13 = ^TView15;
  TView16 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler2: array[1..18] of Byte; FieldValue19: Byte);
    2: (Filler3: array[1..18] of Byte; FieldWord6: Word) end;
  PFields14 = ^TView16;
  TView17 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..33] of Byte; FieldValue17: Byte);
    2: (Filler3: array[1..59] of Byte; FieldWord7: Word);
    3: (Filler4: array[1..61] of Byte; FieldValue18: Byte);
    4: (Filler5: array[1..287] of Byte; FieldValue20: Byte) end;
  PFields15 = ^TView17;
  PPointer = ^Pointer;
  TView18 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler2: array[1..18] of Byte; FieldPtr7: Pointer);
    2: (Filler3: array[1..31] of Byte; FieldValue21: Byte);
    3: (Filler4: array[1..31] of Byte; FieldWord8: Word) end;
  PFields16 = ^TView18;
  TView19 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..57] of Byte; FieldWord9: Word);
    2: (Filler3: array[1..59] of Byte; FieldWord7: Word) end;
  PFields17 = ^TView19;
  TItems2 = array[1..65000] of Byte;
  TView20 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr8: Pointer) end;
  PFields18 = ^TView20;
  TView21 = record case Byte of 0: (FieldPtr: Pointer) end;
  PFields19 = ^TView21;
  TView22 = record case Byte of 0: (FieldCount: Longint) end;
  PFields20 = ^TView22;
  TView23 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..30] of Byte; FieldValue22: Byte) end;
  PFields21 = ^TView23;
  TView24 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldValue23: Byte);
    1: (Filler2: array[1..3] of Byte; FieldValue24: Byte) end;
  PByte = ^Byte;
  TView25 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldWord10: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer);
    3: (Filler4: array[1..26] of Byte; FieldValue16: Byte);
    4: (Filler5: array[1..26] of Byte; FieldData4: TView24);
    5: (Filler6: array[1..33] of Byte; FieldValue17: Byte) end;
  PFields22 = ^TView25;
  TView26 = record case Byte of 0: (Filler: array[1..31] of Byte; FieldWord8: Word) end;
  PFields23 = ^TView26;
  TFields4 = record x: array[1..1] of Byte; v: Byte end;
  TView27 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldWord10: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer) end;
  PFields24 = ^TView27;
  TView28 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldWord10: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer);
    3: (Filler4: array[1..33] of Byte; FieldValue17: Byte);
    4: (Filler5: array[1..63] of Byte; FieldValue25: Byte) end;
  PFields25 = ^TView28;
  TFields5 = record x: array[1..121] of Byte; v: TCallBack34 end;
  PFields26 = ^TFields5;
  TView29 = record case Byte of 0: (Filler: array[1..5] of Byte; FieldPtr9: Pointer);
    1: (Filler2: array[1..31] of Byte; FieldWord11: Word);
    2: (Filler3: array[1..338] of Byte; FieldPtr10: Pointer);
    3: (Filler4: array[1..342] of Byte; FieldPtr11: Pointer);
    4: (Filler5: array[1..346] of Byte; FieldWord12: Word);
    5: (Filler6: array[1..348] of Byte; FieldWord13: Word);
    6: (Filler7: array[1..358] of Byte; FieldPtr12: Pointer);
    7: (Filler8: array[1..362] of Byte; FieldValue26: Byte) end;
  PFields27 = ^TView29;
  PFields28 = ^TItems;
  TView30 = record case Byte of 0: (Filler: array[1..5] of Byte; FieldValue27: Byte);
    1: (Filler2: array[1..6] of Byte; FieldValue28: Byte);
    2: (Filler3: array[1..8] of Byte; FieldValue29: Byte) end;
  TView31 = record case Byte of 0: (Filler: array[1..26] of Byte; FieldValue16: Byte);
    1: (Filler2: array[1..26] of Byte; FieldData5: TView30);
    2: (Filler3: array[1..52] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..53] of Byte; FieldValue8: Byte);
    4: (Filler5: array[1..264] of Byte; FieldPtr5: Pointer) end;
  PFields29 = ^TView31;
  TView32 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler2: array[1..18] of Byte; FieldCount2: Longint);
    2: (Filler3: array[1..18] of Byte; FieldPtr7: Pointer) end;
  PFields30 = ^TView32;
  TView33 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldIndex: Integer);
    2: (Filler3: array[1..6] of Byte; FieldWord14: Word);
    3: (Filler4: array[1..15] of Byte; FieldValue30: Byte);
    4: (Filler5: array[1..25] of Byte; FieldValue6: Byte);
    5: (Filler6: array[1..33] of Byte; FieldValue17: Byte);
    6: (Filler7: array[1..55] of Byte; FieldWord15: Word);
    7: (Filler8: array[1..59] of Byte; FieldWord7: Word);
    8: (Filler9: array[1..61] of Byte; FieldValue18: Byte);
    9: (Filler10: array[1..276] of Byte; FieldCount3: Longint);
    10: (Filler11: array[1..280] of Byte; FieldWord16: Word);
    11: (Filler12: array[1..284] of Byte; FieldFlag: Boolean);
    12: (Filler13: array[1..284] of Byte; FieldValue31: Byte);
    13: (Filler14: array[1..285] of Byte; FieldValue32: Byte);
    14: (Filler15: array[1..285] of Byte; FieldWord17: Word) end;
  PFields31 = ^TView33;
  TView34 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldValue: Byte) end;
  PFields32 = ^TView34;
  TItem = record v: Byte; x: array[1..6] of Byte end;
  TItems3 = array[0..9275] of TItem;
  TView35 = record case Byte of 0: (Filler: array[1..68] of Byte; FieldData6: TItems3);
    1: (Filler2: array[1..268] of Byte; FieldValue33: Byte) end;
  PFields33 = ^TView35;
  TView36 = record case Byte of 0: (Filler: array[1..68] of Byte; FieldData6: TItems3);
    1: (Filler2: array[1..74] of Byte; FieldValue: Byte) end;
  PFields34 = ^TView36;
  TItem2 = record v: Word; x: array[1..5] of Byte end;
  TItems4 = array[0..9274] of TItem2;
  TView37 = record case Byte of 0: (Filler: array[1..71] of Byte; FieldData7: TItems4);
    1: (Filler2: array[1..74] of Byte; FieldValue: Byte) end;
  PFields35 = ^TView37;
  TView38 = record case Byte of 0: (Filler: array[1..68] of Byte; FieldData6: TItems3) end;
  PFields36 = ^TView38;
  TView39 = record case Byte of 0: (Filler: array[1..397] of Byte; FieldData8: TCallBack59);
    1: (Filler2: array[1..549] of Byte; FieldCount4: Longint) end;
  PFields37 = ^TView39;
  TView40 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..65] of Byte; FieldPtr4: Pointer) end;
  PFields38 = ^TView40;
  TItem3 = record v: Integer; x: array[1..5] of Byte end;
  TItems5 = array[0..9274] of TItem3;
  PFields39 = ^TItems2;
  TView41 = record case Byte of 0: (Filler: array[1..29] of Byte; FieldWord: Word);
    1: (Filler2: array[1..397] of Byte; FieldData8: TCallBack59);
    2: (Filler3: array[1..549] of Byte; FieldCount4: Longint) end;
  PFields40 = ^TView41;
  TView42 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..65] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..69] of Byte; FieldData9: TItems5) end;
  PFields41 = ^TView42;
  TItems6 = array[0..9274] of TItem;
  TView43 = record case Byte of 0: (Filler: array[1..55] of Byte; FieldValue34: Byte);
    1: (Filler2: array[1..71] of Byte; FieldData10: TItems6);
    2: (Filler3: array[1..74] of Byte; FieldValue: Byte);
    3: (Filler4: array[1..269] of Byte; FieldValue35: Byte) end;
  PFields42 = ^TView43;
  TView44 = record case Byte of 0: (FieldValue36: Byte);
    1: (Filler2: array[1..5] of Byte; FieldValue37: Byte) end;
  TItem4 = record v: TView44; x: array[1..1] of Byte end;
  TItems7 = array[0..9275] of TItem4;
  TView45 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..55] of Byte; FieldValue34: Byte);
    2: (Filler3: array[1..68] of Byte; FieldData6: TItems3);
    3: (Filler4: array[1..68] of Byte; FieldData11: TItems7);
    4: (Filler5: array[1..74] of Byte; FieldValue: Byte);
    5: (Filler6: array[1..268] of Byte; FieldValue33: Byte) end;
  PFields43 = ^TView45;
  TView46 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldWord14: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer);
    3: (Filler4: array[1..68] of Byte; FieldData6: TItems3);
    4: (Filler5: array[1..69] of Byte; FieldData12: TItems4);
    5: (Filler6: array[1..71] of Byte; FieldData10: TItems6);
    6: (Filler7: array[1..71] of Byte; FieldData7: TItems4);
    7: (Filler8: array[1..73] of Byte; FieldData13: TItems6);
    8: (Filler9: array[1..264] of Byte; FieldPtr5: Pointer);
    9: (Filler10: array[1..268] of Byte; FieldValue33: Byte);
    10: (Filler11: array[1..269] of Byte; FieldValue35: Byte) end;
  PFields44 = ^TView46;
  TView47 = record case Byte of 0: (Filler: array[1..31] of Byte; FieldValue21: Byte);
    1: (Filler2: array[1..31] of Byte; FieldWord8: Word) end;
  PFields45 = ^TView47;
  TView48 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..33] of Byte; FieldValue17: Byte) end;
  PFields46 = ^TView48;
  TView49 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..69] of Byte; FieldData9: TItems5) end;
  PFields47 = ^TView49;
  TView50 = record case Byte of 0: (Filler: array[1..31] of Byte; FieldValue21: Byte);
    1: (Filler2: array[1..31] of Byte; FieldWord8: Word);
    2: (Filler3: array[1..338] of Byte; FieldCount5: Longint);
    3: (Filler4: array[1..342] of Byte; FieldCount6: Longint);
    4: (Filler5: array[1..350] of Byte; FieldData14: TByteArray8);
    5: (Filler6: array[1..358] of Byte; FieldCount7: Longint) end;
  PFields48 = ^TView50;
  TView51 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..55] of Byte; FieldValue34: Byte);
    2: (Filler3: array[1..55] of Byte; FieldWord15: Word);
    3: (Filler4: array[1..71] of Byte; FieldData7: TItems4);
    4: (Filler5: array[1..268] of Byte; FieldValue33: Byte) end;
  PFields49 = ^TView51;
  TView52 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..68] of Byte; FieldData6: TItems3);
    2: (Filler3: array[1..68] of Byte; FieldData11: TItems7);
    3: (Filler4: array[1..268] of Byte; FieldValue33: Byte) end;
  PFields50 = ^TView52;
  TView53 = record case Byte of 0: (Filler: array[1..405] of Byte; FieldData15: TFile);
    1: (Filler2: array[1..559] of Byte; FieldValue5: Byte) end;
  PFields51 = ^TView53;
  TView54 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..8] of Byte; FieldWord18: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer) end;
  PFields52 = ^TView54;
  TView55 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler2: array[1..18] of Byte; FieldValue19: Byte);
    2: (Filler3: array[1..18] of Byte; FieldCount2: Longint) end;
  PFields53 = ^TView55;
  TView56 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldWord14: Word);
    2: (Filler3: array[1..8] of Byte; FieldWord18: Word);
    3: (Filler4: array[1..10] of Byte; FieldPtr3: Pointer);
    4: (Filler5: array[1..16] of Byte; FieldValue38: Byte);
    5: (Filler6: array[1..33] of Byte; FieldValue17: Byte);
    6: (Filler7: array[1..59] of Byte; FieldWord7: Word);
    7: (Filler8: array[1..61] of Byte; FieldValue18: Byte);
    8: (Filler9: array[1..272] of Byte; FieldWord19: Word);
    9: (Filler10: array[1..276] of Byte; FieldCount3: Longint);
    10: (Filler11: array[1..280] of Byte; FieldWord16: Word);
    11: (Filler12: array[1..287] of Byte; FieldValue20: Byte);
    12: (Filler13: array[1..288] of Byte; FieldValue39: Byte);
    13: (Filler14: array[1..289] of Byte; FieldValue40: Byte);
    14: (Filler15: array[1..290] of Byte; FieldValue41: Byte) end;
  PFields54 = ^TView56;
  TView57 = record case Byte of 0: (Filler: array[1..33] of Byte; FieldWord5: Word);
    1: (Filler2: array[1..42] of Byte; FieldValue42: Byte);
    2: (Filler3: array[1..42] of Byte; FieldText: String);
    3: (Filler4: array[1..42] of Byte; FieldData16: TStr79);
    4: (Filler5: array[1..43] of Byte; FieldValue43: Byte);
    5: (Filler6: array[1..258] of Byte; FieldText2: String) end;
  PFields55 = ^TView57;
  TView58 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..8] of Byte; FieldValue44: Byte);
    2: (Filler3: array[1..8] of Byte; FieldWord18: Word);
    3: (Filler4: array[1..10] of Byte; FieldPtr3: Pointer) end;
  PFields56 = ^TView58;
  TView59 = record case Byte of 0: (FieldValue36: Byte);
    1: (Filler2: array[1..1] of Byte; FieldValue45: Byte);
    2: (Filler3: array[1..2] of Byte; FieldValue23: Byte);
    3: (Filler4: array[1..3] of Byte; FieldValue24: Byte);
    4: (Filler5: array[1..4] of Byte; FieldValue46: Byte);
    5: (Filler6: array[1..5] of Byte; FieldValue37: Byte);
    6: (Filler7: array[1..6] of Byte; FieldValue47: Byte);
    7: (Filler8: array[1..7] of Byte; FieldValue48: Byte);
    8: (Filler9: array[1..8] of Byte; FieldValue49: Byte);
    9: (Filler10: array[1..9] of Byte; FieldValue15: Byte);
    10: (Filler11: array[1..10] of Byte; FieldValue50: Byte);
    11: (Filler12: array[1..11] of Byte; FieldWord4: Word) end;
  TView60 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..26] of Byte; FieldValue16: Byte);
    2: (Filler3: array[1..26] of Byte; FieldData17: TView59) end;
  PFields57 = ^TView60;
  TView61 = record case Byte of 0: (Filler: array[1..8] of Byte; FieldIndex2: Integer);
    1: (Filler2: array[1..10] of Byte; FieldPtr3: Pointer) end;
  PFields58 = ^TView61;
  TView62 = record case Byte of 0: (Filler: array[1..29] of Byte; FieldWord: Word);
    1: (Filler2: array[1..31] of Byte; FieldWord8: Word) end;
  PFields59 = ^TView62;
  TView63 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldWord10: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer);
    3: (Filler4: array[1..69] of Byte; FieldData12: TItems4);
    4: (Filler5: array[1..71] of Byte; FieldData7: TItems4);
    5: (Filler6: array[1..264] of Byte; FieldPtr5: Pointer) end;
  PFields60 = ^TView63;
  TView64 = record case Byte of 0: (Filler: array[1..33] of Byte; FieldWord5: Word);
    1: (Filler2: array[1..42] of Byte; FieldText: String) end;
  PFields61 = ^TView64;
  TFields6 = record x: array[1..11] of Byte; v: Byte end;
  PFields62 = ^TFields6;
  TFields7 = record x: array[1..12] of Byte; v: Byte end;
  PFields63 = ^TFields7;
  TView65 = record case Byte of 0: (FieldValue36: Byte);
    1: (Filler2: array[1..11] of Byte; FieldWord4: Word) end;
  TView66 = record case Byte of 0: (FieldCount: Longint);
    1: (Filler2: array[1..22] of Byte; FieldValue11: Byte);
    2: (Filler3: array[1..29] of Byte; FieldWord: Word);
    3: (Filler4: array[1..33] of Byte; FieldWord5: Word);
    4: (Filler5: array[1..368] of Byte; FieldWord3: Word) end;
  PFields64 = ^TView66;
  TView67 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldWord14: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer);
    3: (Filler4: array[1..14] of Byte; FieldValue51: Byte);
    4: (Filler5: array[1..26] of Byte; FieldValue16: Byte);
    5: (Filler6: array[1..26] of Byte; FieldData18: TView65);
    6: (Filler7: array[1..32] of Byte; FieldValue52: Byte);
    7: (Filler8: array[1..33] of Byte; FieldValue17: Byte);
    8: (Filler9: array[1..34] of Byte; FieldValue53: Byte);
    9: (Filler10: array[1..35] of Byte; FieldValue54: Byte);
    10: (Filler11: array[1..36] of Byte; FieldValue55: Byte);
    11: (Filler12: array[1..37] of Byte; FieldWord20: Word);
    12: (Filler13: array[1..39] of Byte; FieldValue56: Byte);
    13: (Filler14: array[1..39] of Byte; FieldData19: TByteArray13);
    14: (Filler15: array[1..45] of Byte; FieldValue57: Byte);
    15: (Filler16: array[1..46] of Byte; FieldValue58: Byte);
    16: (Filler17: array[1..47] of Byte; FieldValue59: Byte);
    17: (Filler18: array[1..48] of Byte; FieldValue60: Byte);
    18: (Filler19: array[1..49] of Byte; FieldValue61: Byte);
    19: (Filler20: array[1..52] of Byte; FieldValue7: Byte);
    20: (Filler21: array[1..53] of Byte; FieldValue8: Byte);
    21: (Filler22: array[1..62] of Byte; FieldValue10: Byte);
    22: (Filler23: array[1..74] of Byte; FieldValue: Byte) end;
  PFields65 = ^TView67;
  PFields66 = ^TFields4;
  TFields8 = record x: array[1..2] of Byte; v: Byte end;
  PFields67 = ^TFields8;
  TFields9 = record x: array[1..3] of Byte; v: Byte end;
  PFields68 = ^TFields9;
  TFields10 = record x: array[1..4] of Byte; v: Byte end;
  PFields69 = ^TFields10;
  TFields11 = record x: array[1..5] of Byte; v: Byte end;
  PFields70 = ^TFields11;
  TFields12 = record x: array[1..6] of Byte; v: Byte end;
  PFields71 = ^TFields12;
  PFields72 = ^TFields3;
  TFields13 = record x: array[1..8] of Byte; v: Byte end;
  PFields73 = ^TFields13;
  TFields14 = record x: array[1..9] of Byte; v: Byte end;
  PFields74 = ^TFields14;
  PFields75 = ^TFields2;
  TView68 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..10] of Byte; FieldPtr3: Pointer);
    2: (Filler3: array[1..26] of Byte; FieldValue16: Byte);
    3: (Filler4: array[1..37] of Byte; FieldWord20: Word);
    4: (Filler5: array[1..61] of Byte; FieldValue18: Byte) end;
  PFields76 = ^TView68;
  TView69 = record case Byte of 0: (Filler: array[1..25] of Byte; FieldWord21: Word);
    1: (Filler2: array[1..346] of Byte; FieldWord12: Word);
    2: (Filler3: array[1..348] of Byte; FieldWord13: Word);
    3: (Filler4: array[1..378] of Byte; FieldValue62: Byte) end;
  PFields77 = ^TView69;
  TView70 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..54] of Byte; FieldValue9: Byte);
    2: (Filler3: array[1..65] of Byte; FieldPtr4: Pointer);
    3: (Filler4: array[1..69] of Byte; FieldWord22: Word) end;
  PFields78 = ^TView70;
  TView71 = record case Byte of 0: (Filler: array[1..385] of Byte; FieldData20: TCallBack56);
    1: (Filler2: array[1..549] of Byte; FieldCount4: Longint) end;
  PFields79 = ^TView71;
  TView72 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..65] of Byte; FieldPtr4: Pointer);
    2: (Filler3: array[1..69] of Byte; FieldValue63: Byte);
    3: (Filler4: array[1..69] of Byte; FieldWord22: Word);
    4: (Filler5: array[1..73] of Byte; FieldValue64: Byte) end;
  PFields80 = ^TView72;
  TView73 = record case Byte of 0: (Filler: array[1..5] of Byte; FieldValue37: Byte);
    1: (Filler2: array[1..6] of Byte; FieldValue47: Byte);
    2: (Filler3: array[1..8] of Byte; FieldValue49: Byte) end;
  TView74 = record case Byte of 0: (Filler: array[1..338] of Byte; FieldCount5: Longint);
    1: (Filler2: array[1..342] of Byte; FieldCount6: Longint);
    2: (Filler3: array[1..350] of Byte; FieldData14: TByteArray8);
    3: (Filler4: array[1..358] of Byte; FieldCount7: Longint) end;
  PFields81 = ^TView74;
  TView75 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldWord10: Word);
    2: (Filler3: array[1..10] of Byte; FieldPtr3: Pointer);
    3: (Filler4: array[1..26] of Byte; FieldValue16: Byte);
    4: (Filler5: array[1..26] of Byte; FieldData21: TView73);
    5: (Filler6: array[1..37] of Byte; FieldWord20: Word);
    6: (Filler7: array[1..52] of Byte; FieldValue7: Byte);
    7: (Filler8: array[1..53] of Byte; FieldValue8: Byte);
    8: (Filler9: array[1..62] of Byte; FieldValue10: Byte);
    9: (Filler10: array[1..65] of Byte; FieldPtr4: Pointer);
    10: (Filler11: array[1..69] of Byte; FieldWord22: Word);
    11: (Filler12: array[1..71] of Byte; FieldWord23: Word);
    12: (Filler13: array[1..73] of Byte; FieldValue64: Byte) end;
  PFields82 = ^TView75;
  TView76 = record case Byte of 0: (Filler: array[1..5] of Byte; FieldPtr13: Pointer);
    1: (Filler2: array[1..23] of Byte; FieldWord24: Word);
    2: (Filler3: array[1..31] of Byte; FieldWord8: Word);
    3: (Filler4: array[1..326] of Byte; FieldData22: TCallBack52);
    4: (Filler5: array[1..330] of Byte; FieldData23: TCallBack54);
    5: (Filler6: array[1..338] of Byte; FieldPtr14: Pointer);
    6: (Filler7: array[1..342] of Byte; FieldPtr15: Pointer);
    7: (Filler8: array[1..346] of Byte; FieldWord25: Word);
    8: (Filler9: array[1..348] of Byte; FieldWord26: Word);
    9: (Filler10: array[1..350] of Byte; FieldValue65: Byte);
    10: (Filler11: array[1..393] of Byte; FieldData24: TCallBack55);
    11: (Filler12: array[1..549] of Byte; FieldPtr2: Pointer) end;
  PFields83 = ^TView76;
  TView77 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..14] of Byte; FieldValue51: Byte);
    2: (Filler3: array[1..17] of Byte; FieldValue66: Byte);
    3: (Filler4: array[1..55] of Byte; FieldValue34: Byte);
    4: (Filler5: array[1..55] of Byte; FieldWord15: Word);
    5: (Filler6: array[1..63] of Byte; FieldValue25: Byte);
    6: (Filler7: array[1..75] of Byte; FieldValue67: Byte);
    7: (Filler8: array[1..78] of Byte; FieldWord27: Word);
    8: (Filler9: array[1..268] of Byte; FieldValue33: Byte);
    9: (Filler10: array[1..269] of Byte; FieldValue35: Byte);
    10: (Filler11: array[1..274] of Byte; FieldWord28: Word);
    11: (Filler12: array[1..282] of Byte; FieldValue68: Byte);
    12: (Filler13: array[1..283] of Byte; FieldValue69: Byte) end;
  PFields84 = ^TView77;
  TFields15 = record x: array[1..107] of Byte; v: Byte end;
  PFields85 = ^TFields15;
  TView78 = record case Byte of 0: (FieldPtr8: Pointer);
    1: (Filler2: array[1..31] of Byte; FieldWord8: Word);
    2: (Filler3: array[1..37] of Byte; FieldValue70: Byte);
    3: (Filler4: array[1..338] of Byte; FieldPtr14: Pointer);
    4: (Filler5: array[1..342] of Byte; FieldPtr15: Pointer);
    5: (Filler6: array[1..348] of Byte; FieldWord26: Word);
    6: (Filler7: array[1..358] of Byte; FieldPtr16: Pointer);
    7: (Filler8: array[1..370] of Byte; FieldValue71: Byte);
    8: (Filler9: array[1..378] of Byte; FieldValue72: Byte);
    9: (Filler10: array[1..379] of Byte; FieldWord29: Word) end;
  PFields86 = ^TView78;
  TView79 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..14] of Byte; FieldValue51: Byte);
    2: (Filler3: array[1..15] of Byte; FieldValue30: Byte);
    3: (Filler4: array[1..61] of Byte; FieldValue18: Byte);
    4: (Filler5: array[1..63] of Byte; FieldValue25: Byte);
    5: (Filler6: array[1..64] of Byte; FieldValue73: Byte);
    6: (Filler7: array[1..75] of Byte; FieldValue67: Byte);
    7: (Filler8: array[1..268] of Byte; FieldValue33: Byte);
    8: (Filler9: array[1..269] of Byte; FieldValue35: Byte);
    9: (Filler10: array[1..274] of Byte; FieldWord28: Word);
    10: (Filler11: array[1..282] of Byte; FieldValue68: Byte) end;
  PFields87 = ^TView79;
  TView80 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr8: Pointer);
    2: (Filler3: array[1..13] of Byte; FieldData25: TCallBack62);
    3: (Filler4: array[1..23] of Byte; FieldWord24: Word);
    4: (Filler5: array[1..31] of Byte; FieldWord8: Word);
    5: (Filler6: array[1..33] of Byte; FieldWord5: Word);
    6: (Filler7: array[1..326] of Byte; FieldData22: TCallBack52);
    7: (Filler8: array[1..346] of Byte; FieldWord25: Word);
    8: (Filler9: array[1..350] of Byte; FieldData14: TByteArray8);
    9: (Filler10: array[1..358] of Byte; FieldCount7: Longint);
    10: (Filler11: array[1..370] of Byte; FieldValue71: Byte);
    11: (Filler12: array[1..370] of Byte; FieldData26: TByteArray8);
    12: (Filler13: array[1..378] of Byte; FieldValue72: Byte);
    13: (Filler14: array[1..379] of Byte; FieldWord29: Word);
    14: (Filler15: array[1..389] of Byte; FieldData27: TCallBack57);
    15: (Filler16: array[1..401] of Byte; FieldData28: TCallBack60) end;
  PFields88 = ^TView80;
  TView81 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..6] of Byte; FieldWord14: Word);
    2: (Filler3: array[1..8] of Byte; FieldWord18: Word);
    3: (Filler4: array[1..10] of Byte; FieldPtr3: Pointer);
    4: (Filler5: array[1..14] of Byte; FieldValue51: Byte);
    5: (Filler6: array[1..15] of Byte; FieldValue30: Byte);
    6: (Filler7: array[1..16] of Byte; FieldValue38: Byte);
    7: (Filler8: array[1..17] of Byte; FieldValue66: Byte);
    8: (Filler9: array[1..17] of Byte; FieldData29: TByteArray8);
    9: (Filler10: array[1..25] of Byte; FieldValue6: Byte);
    10: (Filler11: array[1..55] of Byte; FieldValue34: Byte);
    11: (Filler12: array[1..55] of Byte; FieldWord15: Word);
    12: (Filler13: array[1..63] of Byte; FieldValue25: Byte);
    13: (Filler14: array[1..74] of Byte; FieldValue: Byte);
    14: (Filler15: array[1..272] of Byte; FieldWord19: Word);
    15: (Filler16: array[1..274] of Byte; FieldWord28: Word);
    16: (Filler17: array[1..282] of Byte; FieldValue68: Byte);
    17: (Filler18: array[1..283] of Byte; FieldValue69: Byte) end;
  PFields89 = ^TView81;
  TView82 = record case Byte of 0: (Filler: array[1..334] of Byte; FieldData30: TCallBack58) end;
  PFields90 = ^TView82;
  TView83 = record case Byte of 0: (FieldPtr8: Pointer);
    1: (Filler2: array[1..31] of Byte; FieldWord8: Word);
    2: (Filler3: array[1..249] of Byte; FieldValue74: Byte);
    3: (Filler4: array[1..254] of Byte; FieldWord30: Word);
    4: (Filler5: array[1..338] of Byte; FieldPtr14: Pointer);
    5: (Filler6: array[1..342] of Byte; FieldPtr15: Pointer);
    6: (Filler7: array[1..348] of Byte; FieldWord26: Word);
    7: (Filler8: array[1..358] of Byte; FieldPtr16: Pointer);
    8: (Filler9: array[1..370] of Byte; FieldValue71: Byte);
    9: (Filler10: array[1..378] of Byte; FieldValue72: Byte);
    10: (Filler11: array[1..379] of Byte; FieldWord29: Word) end;
  PFields91 = ^TView83;
  TView84 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..14] of Byte; FieldValue51: Byte);
    2: (Filler3: array[1..15] of Byte; FieldValue30: Byte);
    3: (Filler4: array[1..61] of Byte; FieldValue18: Byte);
    4: (Filler5: array[1..63] of Byte; FieldValue25: Byte);
    5: (Filler6: array[1..64] of Byte; FieldValue73: Byte);
    6: (Filler7: array[1..75] of Byte; FieldValue67: Byte);
    7: (Filler8: array[1..274] of Byte; FieldWord28: Word);
    8: (Filler9: array[1..282] of Byte; FieldValue68: Byte) end;
  PFields92 = ^TView84;
  TView85 = record case Byte of 0: (FieldCount: Longint);
    1: (FieldPtr8: Pointer);
    2: (Filler3: array[1..13] of Byte; FieldData25: TCallBack62);
    3: (Filler4: array[1..23] of Byte; FieldWord24: Word);
    4: (Filler5: array[1..25] of Byte; FieldWord31: Word);
    5: (Filler6: array[1..29] of Byte; FieldWord: Word);
    6: (Filler7: array[1..31] of Byte; FieldWord8: Word);
    7: (Filler8: array[1..35] of Byte; FieldWord32: Word);
    8: (Filler9: array[1..42] of Byte; FieldValue42: Byte);
    9: (Filler10: array[1..42] of Byte; FieldText: String);
    10: (Filler11: array[1..42] of Byte; FieldData16: TStr79);
    11: (Filler12: array[1..122] of Byte; FieldData31: TCallBack61);
    12: (Filler13: array[1..326] of Byte; FieldData22: TCallBack52);
    13: (Filler14: array[1..346] of Byte; FieldWord25: Word);
    14: (Filler15: array[1..350] of Byte; FieldValue65: Byte);
    15: (Filler16: array[1..350] of Byte; FieldData14: TByteArray8);
    16: (Filler17: array[1..358] of Byte; FieldCount7: Longint);
    17: (Filler18: array[1..370] of Byte; FieldValue71: Byte);
    18: (Filler19: array[1..370] of Byte; FieldData26: TByteArray8);
    19: (Filler20: array[1..378] of Byte; FieldValue72: Byte);
    20: (Filler21: array[1..379] of Byte; FieldWord29: Word);
    21: (Filler22: array[1..381] of Byte; FieldData32: TCallBack53);
    22: (Filler23: array[1..385] of Byte; FieldData20: TCallBack56);
    23: (Filler24: array[1..389] of Byte; FieldData27: TCallBack57);
    24: (Filler25: array[1..549] of Byte; FieldCount4: Longint);
    25: (Filler26: array[1..549] of Byte; FieldPtr2: Pointer) end;
  PFields93 = ^TView85;
  TView86 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..4] of Byte; FieldWord10: Word);
    2: (Filler3: array[1..6] of Byte; FieldWord14: Word);
    3: (Filler4: array[1..10] of Byte; FieldPtr3: Pointer);
    4: (Filler5: array[1..14] of Byte; FieldValue51: Byte);
    5: (Filler6: array[1..15] of Byte; FieldValue30: Byte);
    6: (Filler7: array[1..16] of Byte; FieldValue38: Byte);
    7: (Filler8: array[1..17] of Byte; FieldValue66: Byte);
    8: (Filler9: array[1..17] of Byte; FieldData29: TByteArray8);
    9: (Filler10: array[1..25] of Byte; FieldValue6: Byte);
    10: (Filler11: array[1..55] of Byte; FieldWord15: Word);
    11: (Filler12: array[1..57] of Byte; FieldWord9: Word);
    12: (Filler13: array[1..61] of Byte; FieldValue18: Byte);
    13: (Filler14: array[1..64] of Byte; FieldValue73: Byte);
    14: (Filler15: array[1..65] of Byte; FieldPtr4: Pointer);
    15: (Filler16: array[1..68] of Byte; FieldData6: TItems3);
    16: (Filler17: array[1..69] of Byte; FieldValue63: Byte);
    17: (Filler18: array[1..69] of Byte; FieldData9: TItems5);
    18: (Filler19: array[1..69] of Byte; FieldData12: TItems4);
    19: (Filler20: array[1..69] of Byte; FieldWord22: Word);
    20: (Filler21: array[1..71] of Byte; FieldData7: TItems4);
    21: (Filler22: array[1..71] of Byte; FieldWord23: Word);
    22: (Filler23: array[1..73] of Byte; FieldValue64: Byte);
    23: (Filler24: array[1..74] of Byte; FieldData33: TItems6);
    24: (Filler25: array[1..264] of Byte; FieldPtr5: Pointer);
    25: (Filler26: array[1..268] of Byte; FieldValue33: Byte);
    26: (Filler27: array[1..270] of Byte; FieldWord33: Word);
    27: (Filler28: array[1..272] of Byte; FieldWord19: Word);
    28: (Filler29: array[1..274] of Byte; FieldWord28: Word);
    29: (Filler30: array[1..282] of Byte; FieldValue68: Byte) end;
  PFields94 = ^TView86;
  TView87 = record case Byte of 0: (FieldPtr: Pointer);
    1: (Filler2: array[1..14] of Byte; FieldValue51: Byte) end;
  PFields95 = ^TView87;
var
  KermitLocalValue: Byte absolute KermitLocal;
  KermitLocalView: TByteArray13 absolute KermitLocal;
  ClosArea60Word: Word absolute ClosArea60;
  KermitQuoteValue: Byte absolute KermitQuote;
  KermitWaitValue: Byte absolute KermitWait;
  KermitRemoteView: TByteArray13 absolute KermitRemote;
  KermitRetriesWord: Word absolute KermitRetries;
  KermitStatesView: TItems absolute KermitStates;
  KermitSendView: TItems absolute KermitSend;
  KermitRecvView: TItems absolute KermitRecv;
  AsynArea28View: TItems absolute AsynArea28;
  KermitEndView: TItems absolute KermitEnd;
  KermitStartView: TItems absolute KermitStart;
function GetAsynPro2(Arg: Pointer): Byte;
procedure UpdateAsynPro2(Arg: Pointer);
procedure AsynPro2UpdateAsynPro2(Arg: Pointer);
procedure AsynPro2UpdateAsynPro22(var Arg2; Arg: Longint);
procedure AsynPro2UpdateAsynPro23(var Arg3; Arg4: Longint; Arg5: TByteArray13; Arg: Word);
procedure AsynPro2UpdateAsynPro24(var Arg);
procedure AsynPro2UpdateAsynPro25(Arg5: Pointer; Arg: Word);
procedure AsynPro2UpdateAsynPro26(Arg5: Pointer; Arg: Byte);
procedure AsynPro2UpdateAsynPro27(Arg: Pointer);
procedure AsynPro2UpdateAsynPro28(Arg5: Pointer; Arg: Byte);
procedure AsynPro2UpdateAsynPro29(Arg2: Pointer; Arg5: Byte; Arg: Word);
procedure AsynPro2UpdateAsynPro210(Arg6: Pointer; var Arg2; Arg5: Word; Arg: Byte);
procedure AsynPro2UpdateAsynPro211(Arg: Pointer);
procedure AsynPro2UpdateAsynPro212(Arg5: Pointer; Arg: Byte);
procedure AsynPro2UpdateAsynPro213(Arg2: Pointer; Arg: String);
procedure AsynPro2UpdateAsynPro214(Arg: Pointer);
procedure AsynPro2UpdateAsynPro215(Arg: Pointer);
function AsynPro2GetAsynPro2(Arg: Pointer): Byte;
procedure AsynPro2UpdateAsynPro216(Arg: Pointer);
procedure AsynPro2UpdateAsynPro217(Arg7: Pointer; var Arg6; var Arg2; var Arg);
procedure AsynPro2UpdateAsynPro218(Arg: Pointer);
function AsynPro2GetAsynPro22(Arg5: Pointer; Arg: Word): Word;
function AsynPro2GetAsynPro23(Arg5: Pointer; Arg: Word): Word;
function AsynPro2GetAsynPro24(Arg: Pointer): Byte;
function AsynPro2GetAsynPro25(Arg: Pointer): Byte;
function AsynPro2GetAsynPro26(Arg5: Pointer; Arg: Word): Word;
procedure AsynPro2UpdateAsynPro219(Arg5: Pointer; Arg: Word);
procedure AsynPro2UpdateAsynPro220(Arg5: Pointer; Arg: Byte);
function AsynPro2GetAsynPro27(Arg2: Pointer; Arg5: Byte; Arg: Byte): Byte;
function AsynPro2GetAsynPro28(Arg: Pointer): Byte;
function AsynPro2GetAsynPro29(Arg: Pointer): Byte;
function AsynPro2GetAsynPro210(Arg2: Pointer; Arg5: Byte; Arg: Byte): Byte;
procedure AsynPro2UpdateAsynPro221(Arg5: Pointer; Arg: Byte);
procedure AsynPro2UpdateAsynPro222(Arg: Pointer);
procedure AsynPro2UpdateAsynPro223(Arg5: Pointer; Arg: Byte);
function AsynPro2GetAsynPro211(Arg5: Pointer; Arg: Byte): Word;
procedure AsynPro2UpdateAsynPro224(Arg: Pointer);
function AsynPro2GetAsynPro212(Arg2: Pointer; Arg5: Byte; Arg: Byte): Byte;
procedure AsynPro2UpdateAsynPro225(Arg: Pointer);
procedure RemoveAsynPro2(Arg: Pointer);
procedure AsynPro2UpdateAsynPro226(Arg: Pointer);
procedure AsynPro2UpdateAsynPro227(Arg: Pointer);
procedure AsynPro2UpdateAsynPro228(Arg: Pointer);
procedure AsynPro2WriteWrite(Arg: Pointer);
procedure AsynPro2UpdateAsynPro229(Arg5: Pointer; Arg: Word);
procedure AsynPro2UpdateAsynPro230(Arg: Pointer);
procedure AsynPro2UpdateAsynPro231(Arg: Pointer);
procedure AsynPro2UpdateAsynPro232(Arg: Pointer);
function AsynPro2GetAsynPro213(Arg: Pointer): Byte;
procedure AsynPro2UpdateAsynPro233(Arg: Pointer);
procedure AsynPro2ClearFile(Arg: Pointer);
procedure AsynPro2ClearAsynPro2(Arg: Pointer);
function AsynPro2GetProtocol(Arg: Pointer): Byte;
procedure AsynPro2UpdateAsynPro234(Arg: Pointer);
procedure AsynPro2ClearAsynPro22(Arg: Pointer);
function AsynPro2GetAsynPro216(Arg: Pointer): Byte;
procedure AsynPro2UpdateAsynPro235(Arg: Pointer);
implementation

{$F+}
function GetAsynPro2(Arg: Pointer): Byte;
begin
  with PFields2(Arg)^ do
  begin
    with PFields(FieldPtr)^ do
    begin
      GetAsynPro2 := GetAsynPr11(FieldValue2, FieldValue * FieldWord);
    end;
  end;
end;

{$F+}
procedure UpdateAsynPro2(Arg: Pointer);
begin
  with PFields2(Arg)^ do
  begin
    with PFields(FieldPtr)^ do
    begin
      UpdateAsynPr11(FieldValue2, FieldValue * FieldWord);
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro2(Arg: Pointer);
begin
  with PFields4(Arg)^ do
  begin
    with PFields3(FieldPtr)^ do
    begin
      FieldValue3 := 7;
      FieldPtr2 := nil;
      FieldWord := KermitLocalValue;
      FieldValue5 := 0;
      FieldValue7 := 0;
      FieldValue8 := 0;
      FieldData := KermitLocalView;
      FieldValue6 := 32;
      FieldValue9 := AsynArea16;
      FieldValue4 := 1;
      FieldValue10 := 0;
      FieldWord2 := AsynArea19;
      FieldWord3 := AsynArea20;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro22(var Arg2; Arg: Longint);
begin
  AsynPro2UpdateAsynPro23(Byte(Arg2), Arg, KermitLocalView, ClosArea60Word);
end;

{$F+}
procedure AsynPro2UpdateAsynPro23(var Arg3; Arg4: Longint; Arg5: TByteArray13; Arg: Word);
var
  Total: Longint;
  Value: Byte absolute Total;
  Temp: TFields absolute Arg5;
  Value2: Byte absolute Arg5;
  Temp2: TFields2 absolute Arg5;
  Temp3: TFields3 absolute Arg5;
begin
  UpdateAsynPro9(0);
  Pointer(Arg3) := nil;
  UpdateAsynPro6(Value, Arg4, Arg);
  if AsynPro9GetAsynPro95 = 0 then
  begin
    if GetAsynPr11(Byte(Arg3), 291) = 0 then
    begin
      FaxCArea27(Arg4, 8);
      AsynPro6UpdateAsynPro6(Value);
    end
    else
    begin
      with PFields5(Pointer(Arg3))^ do
      begin
        FieldPtr3 := nil;
        FieldPtr4 := nil;
        FieldPtr5 := nil;
      end;
      PLongint(Pointer(Arg3))^ := Total;
      with PFields7(Pointer(Arg3))^ do
      begin
        with PFields6(FieldPtr)^ do
        begin
          AsynPro2UpdateAsynPro2(Pointer(Arg3));
          FieldPtr6 := @RemoveAsynPro2;
          FieldData := Arg5;
          if Temp.v = 0 then
          begin
            FieldWord := Value2;
          end
          else
          begin
            FieldWord := Temp.v;
          end;
          if Temp2.v = 0 then
          begin
            FieldValue := 1;
          end
          else
          begin
            FieldValue := Temp2.v;
          end;
          FieldValue11 := KermitStatesView[Temp3.v - 48];
        end;
        if (GetAsynPr11(FieldValue12, 1024) = 0) or (GetAsynPr11(FieldValue13, 1024) = 0) then
        begin
          FaxCArea27(Arg4, 8);
        end
        else if GetAsynPro2(Pointer(Arg3)) = 0 then
        begin
          FaxCArea27(Arg4, 8);
        end
        else
        begin
          Exit;
        end;
      end;
      AsynPro2UpdateAsynPro24(Byte(Arg3));
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro24(var Arg);
begin
  with PFields9(Pointer(Arg))^ do
  begin
    with PFields8(FieldPtr)^ do
    begin
      UpdateAsynPro2(Pointer(Arg));
      AsynPro6UpdateAsynPro6(FieldValue14);
      UpdateAsynPr11(FieldValue12, 1024);
      UpdateAsynPr11(FieldValue13, 1024);
    end;
  end;
  UpdateAsynPr11(Byte(Arg), 291);
end;

{$F+}
procedure AsynPro2UpdateAsynPro25(Arg5: Pointer; Arg: Word);
begin
  with PFields11(Arg5)^ do
  begin
    with PFields10(FieldPtr)^ do
    begin
      if Arg > 1024 then
      begin
        FaxCArea27(FieldCount, 18904);
      end
      else
      begin
        UpdateAsynPro2(Arg5);
        if Arg > 0 then
        begin
          SetFlag(FieldWord5, 8192);                                  { Set the selected bits. }
          with FieldData2 do
          begin
            FieldValue15 := FieldValue15 or 2;
            FieldWord4 := Arg;
          end;
          FieldWord := Arg;
        end
        else
        begin
          ClearFlag(FieldWord5, 8192);                                { Clear the selected bits. }
          with FieldData3 do
          begin
            FieldValue15 := FieldValue15 and 253;
          end;
          FieldWord := 80;
        end;
        if GetAsynPro2(Arg5) = 0 then
        begin
          FaxCArea27(FieldCount, 8);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro26(Arg5: Pointer; Arg: Byte);
begin
  with PFields13(Arg5)^ do
  begin
    with PFields12(FieldPtr)^ do
    begin
      if (FieldValue18 = 0) or (FieldValue17 = 49) or (FieldValue17 = 50) then
      begin
        FieldCount2 := AsynPro9GetAsynPro9(Arg, FieldWord6);
      end;
    end;
    if (FieldValue18 = 0) or (FieldValue17 = 51) then
    begin
      FieldWord7 := AsynPro9GetAsynPro93(Arg, FieldWord7);
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro27(Arg: Pointer);
var
  Num: Word;
  Num2: Byte;
  Num3: TByteArray1;
begin
  with PFields15(Arg)^ do
  begin
    with PFields14(FieldPtr)^ do
    begin
      if FieldValue18 <> 0 then
      begin
        FieldValue20 := FieldValue17;
      end
      else
      begin
        FieldValue20 := 49;
      end;
      case FieldValue20 of
        49:
          begin
            Num := FieldValue19;
            Num2 := ToChar((Num shr 6 + Num) and 63);
            FaxCArea26(FieldCount, Num2);
          end;
        50:
          begin
            Num := FieldWord6;
            Num2 := ToChar(Num shr 6 and 63);
            FaxCArea26(FieldCount, Num2);
            Num2 := ToChar(Num and 63);
            FaxCArea26(FieldCount, Num2);
          end;
        51:
          begin
            Num := FieldWord7;
            Num2 := ToChar(Num shr 12 and 15);
            FaxCArea26(FieldCount, Num2);
            Num2 := ToChar(Num shr 6 and 63);
            FaxCArea26(FieldCount, Num2);
            Num2 := ToChar(Num and 63);
            FaxCArea26(FieldCount, Num2);
          end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro28(Arg5: Pointer; Arg: Byte);
var
  Num4: TByteArray8;
begin
  FaxCArea26(PLongint(PPointer(Arg5)^)^, ToChar(Arg));
end;

{$F+}
procedure AsynPro2UpdateAsynPro29(Arg2: Pointer; Arg5: Byte; Arg: Word);
var
  Value3: Byte;
  Value4: Byte absolute Arg;
begin
  with PFields17(Arg2)^ do
  begin
    with PFields16(FieldPtr)^ do
    begin
      FieldPtr7 := nil;
      FieldWord7 := 0;
      FaxCArea26(FieldCount, 1);
      if Arg <= 96 then
      begin
        AsynPro2UpdateAsynPro28(Arg2, Value4);
        AsynPro2UpdateAsynPro28(Arg2, FieldValue21);
        FaxCArea26(FieldCount, Arg5);
        AsynPro2UpdateAsynPro26(Arg2, ToChar(Value4));
        AsynPro2UpdateAsynPro26(Arg2, ToChar(FieldValue21));
        AsynPro2UpdateAsynPro26(Arg2, Arg5);
      end
      else
      begin
        Dec(Arg, 2);
        AsynPro2UpdateAsynPro28(Arg2, 0);
        AsynPro2UpdateAsynPro28(Arg2, FieldValue21);
        FaxCArea26(FieldCount, Arg5);
        Value3 := 32;
        Inc(Value3, ToChar(FieldValue21));
        Inc(Value3, Arg5);
        AsynPro2UpdateAsynPro28(Arg2, Arg div 95);
        Inc(Value3, ToChar(Arg div 95));
        AsynPro2UpdateAsynPro28(Arg2, Arg mod 95);
        Inc(Value3, ToChar(Arg mod 95));
        Value3 := (Value3 + Value3 shr 6) and 63;
        AsynPro2UpdateAsynPro28(Arg2, Value3);
        AsynPro2UpdateAsynPro26(Arg2, ToChar(0));
        AsynPro2UpdateAsynPro26(Arg2, ToChar(FieldValue21));
        AsynPro2UpdateAsynPro26(Arg2, Arg5);
        AsynPro2UpdateAsynPro26(Arg2, ToChar(Arg div 95));
        AsynPro2UpdateAsynPro26(Arg2, ToChar(Arg mod 95));
        AsynPro2UpdateAsynPro26(Arg2, ToChar(Value3));
      end;
      FieldWord9 := FieldWord8;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro210(Arg6: Pointer; var Arg2; Arg5: Word; Arg: Byte);
var
  Num: Word;
  Num3: Word;
  Value5: Byte absolute Num;
begin
  with PFields19(Arg6)^ do
  begin
    with PFields18(FieldPtr)^ do
    begin
      if Arg5 = 0 then
      begin
        Exit;
      end;
      DosUti24UpdateDosUti2411(FieldPtr8, Byte(Arg2), Arg5, Value5);
      if (AsynPro9GetAsynPro95 <> 0) or (Num <> Arg5) then
      begin
        FaxCArea27(FieldCount, 12921);
      end
      else
      begin
        for Num3 := 1 to Arg5 do
        begin
          AsynPro2UpdateAsynPro26(Arg6, TItems2(Arg2)[Num3]);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro211(Arg: Pointer);
begin
  with PFields21(Arg)^ do
  begin
    with PFields20(FieldPtr)^ do
    begin
      FaxCArea26(FieldCount, FieldValue22);
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro212(Arg5: Pointer; Arg: Byte);
var
  Num: Word;
  Num2: Byte;
begin
  with PFields22(Arg5)^ do
  begin
    with PFields20(FieldPtr)^ do
    begin
      with FieldData4 do
      begin
        for Num2 := 1 to FieldValue23 do
        begin
          FaxCArea26(FieldCount, FieldValue24);
        end;
      end;
    end;
    Num := KermitSendView[FieldValue17 - 48] + FieldWord10;
    AsynPro2UpdateAsynPro29(Arg5, Arg, Num);
    AsynPro2UpdateAsynPro210(Arg5, PByte(FieldPtr3)^, FieldWord10, Arg);
  end;
  AsynPro2UpdateAsynPro27(Arg5);
  AsynPro2UpdateAsynPro211(Arg5);
end;

{$F+}
procedure AsynPro2UpdateAsynPro213(Arg2: Pointer; Arg: String);
var
  Value4: Byte absolute Arg;
  Temp4: TFields4 absolute Arg;
begin
  with PFields24(Arg2)^ do
  begin
    with PFields23(FieldPtr)^ do
    begin
      FieldWord8 := Inc64(FieldWord8);
    end;
    FieldWord10 := Value4;
    Move(Temp4.v, PByte(FieldPtr3)^, FieldWord10);                    { Copy the data to the destination. }
  end;
  AsynPro2UpdateAsynPro212(Arg2, 69);
end;

{$F+}
procedure AsynPro2UpdateAsynPro214(Arg: Pointer);
var
  Value3: Byte;
  Num: TByteArray1;
begin
  with PFields25(Arg)^ do
  begin
    with PFields23(FieldPtr)^ do
    begin
      if KermitQuoteValue <> 0 then
      begin
        AsynPro2UpdateAsynPro213(Arg, 'Canceled');
      end
      else if FieldValue25 <> 0 then
      begin
        Value3 := KermitRecvView[FieldValue17 - 48];
        PByte(FieldPtr3)^ := 90;
        AsynPro2UpdateAsynPro29(Arg, 89, Value3 + 1);
        AsynPro2UpdateAsynPro210(Arg, PByte(FieldPtr3)^, 1, 89);
        AsynPro2UpdateAsynPro27(Arg);
        AsynPro2UpdateAsynPro211(Arg);
      end
      else
      begin
        FieldWord10 := 1;
        PByte(FieldPtr3)^ := 68;
        FieldWord8 := Inc64(FieldWord8);
        AsynPro2UpdateAsynPro212(Arg, 90);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro215(Arg: Pointer);
var
  Num: TByteArray2;
begin
  with PFields19(Arg)^ do
  begin
    with PFields20(FieldPtr)^ do
    begin
      AsynPro2UpdateAsynPro214(Arg);
      FaxCArea27(FieldCount, 9902);
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro2(Arg: Pointer): Byte;
var
  Num5: TByteArray9;
begin
  if PFields26(PPointer(PPointer(Arg)^)^)^.v <> 0 then
  begin
    AsynPro2UpdateAsynPro215(Arg);
    AsynPro2GetAsynPro2 := 1;
  end
  else
  begin
    AsynPro2GetAsynPro2 := 0;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro216(Arg: Pointer);
var
  Num3: TByteArray4;
begin
  with PFields27(PPointer(Arg)^)^ do
  begin
    if FieldValue26 = 0 then
    begin
      FieldPtr10 := nil;
      FieldWord11 := 0;
    end;
    FieldPtr9 := nil;
    FieldPtr11 := nil;
    FieldPtr12 := nil;
    FieldWord12 := 0;
    FieldWord13 := 0;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro217(Arg7: Pointer; var Arg6; var Arg2; var Arg);
var
  Value3: Byte;
  Num: Byte;
  Num2: Byte;
  Num3: Byte;
begin
  with PFields29(Arg7)^ do
  begin
    Value3 := 0;
    Num := 0;
    Num2 := 0;
    Num3 := 0;
    Word(Arg) := 1;
    with FieldData5 do
    begin
      repeat
        Byte(Arg6) := PFields28(FieldPtr5)^[Word(Arg2)];
        Inc(Word(Arg2));
        if (Byte(Arg6) = FieldValue28) and (FieldValue7 <> 0) and (Num2 = 0) then
        begin
          if Num <> 0 then
          begin
            Break;
          end;
          Num2 := 1;
        end
        else if Byte(Arg6) = FieldValue27 then
        begin
          if Num <> 0 then
          begin
            if Num2 <> 0 then
            begin
              Byte(Arg6) := Byte(Arg6) or 128;
            end;
            Break;
          end
          else
          begin
            Num := 1;
          end;
        end
        else if (Byte(Arg6) = FieldValue29) and (FieldValue8 <> 0) and (Num3 = 0) then
        begin
          if Num <> 0 then
          begin
            if Num2 <> 0 then
            begin
              Byte(Arg6) := Byte(Arg6) or 128;
            end;
            Break;
          end
          else
          begin
            Byte(Arg6) := PFields28(FieldPtr5)^[Word(Arg2)];
            Inc(Word(Arg2));
            Num3 := 1;
            Word(Arg) := UnChar(Byte(Arg6));
          end;
        end
        else
        begin
          Value3 := 1;
          if (Num2 <> 0) and (FieldValue7 <> 0) then
          begin
            Byte(Arg6) := Byte(Arg6) or 128;
          end;
          if Num <> 0 then
          begin
            if (FieldValue27 or 128 = Byte(Arg6)) or (FieldValue8 <> 0) and (FieldValue29 or 128 = Byte(Arg6)) or (
  FieldValue7 <>
0) and (FieldValue28 or 128 = Byte(Arg6)) or (Byte(Arg6) = FieldValue29) then
            begin
            end
            else
            begin
              Byte(Arg6) := Ctl(Byte(Arg6));
            end;
          end;
        end;
      until Value3 <> 0;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro218(Arg: Pointer);
var
  Value3: Byte;
begin
  with PFields31(Arg)^ do
  begin
    with PFields30(FieldPtr)^ do
    begin
      UpdateAsynPro9(9938);
      if FieldValue30 <> 0 then
      begin
        FieldCount2 := FieldCount3;
        FieldWord7 := FieldWord16;
      end;
      while (ClosArea157(FieldCount) <> 0) and (FieldValue30 <> 7) do
      begin
        ClosArea156(FieldCount, Value3);
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          Exit;
        end;
        case FieldValue30 of
          0:
            begin
              if Value3 = 1 then
              begin
                FieldValue30 := 1;
                FieldPtr7 := nil;
                FieldWord7 := 0;
                FieldWord17 := 32;
              end;
            end;
          1:
            begin
              FieldValue30 := 2;
              AsynPro2UpdateAsynPro26(Arg, Value3);
              Value3 := UnChar(Value3);
              FieldFlag := Value3 = 0;
              FieldWord14 := Value3;
            end;
          2:
            begin
              FieldValue30 := 3;
              AsynPro2UpdateAsynPro26(Arg, Value3);
              Inc(FieldWord17, Value3);
              Value3 := UnChar(Value3);
              FieldWord15 := Value3;
            end;
          3:
            begin
              FieldValue6 := Value3;
              AsynPro2UpdateAsynPro26(Arg, Value3);
              Inc(FieldWord17, Value3);
              if FieldValue31 <> 0 then
              begin
                FieldValue30 := 4;
              end
              else
              begin
                FieldValue30 := 7;
              end;
            end;
          4:
            begin
              FieldValue30 := 5;
              AsynPro2UpdateAsynPro26(Arg, Value3);
              Inc(FieldWord17, Value3);
              Value3 := UnChar(Value3);
              FieldWord14 := Value3 * 95;
            end;
          5:
            begin
              FieldValue30 := 6;
              AsynPro2UpdateAsynPro26(Arg, Value3);
              Inc(FieldWord17, Value3);
              Value3 := UnChar(Value3);
              Inc(FieldWord14, Value3);
            end;
          6:
            begin
              FieldValue30 := 7;
              FieldWord17 := (FieldWord17 shr 6 + FieldWord17) and 63;
              AsynPro2UpdateAsynPro26(Arg, Value3);
              Value3 := UnChar(Value3);
              if Value3 = FieldValue32 then
              begin
                FaxCArea27(FieldCount, 19915);
              end;
              Inc(FieldWord14, 2);
            end;
        end;
      end;
      if FieldValue30 = 7 then
      begin
        UpdateAsynPro9(9937);
        if FieldValue18 <> 0 then
        begin
          Dec(FieldWord14, AsynArea28View[FieldValue17 - 48]);
        end
        else
        begin
          Dec(FieldWord14, KermitWaitValue);
        end;
        if FieldIndex < 0 then
        begin
          FieldWord14 := 0;
        end;
      end
      else
      begin
        UpdateAsynPro9(9938);
        FieldCount3 := FieldCount2;
        FieldWord16 := FieldWord7;
      end;
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro22(Arg5: Pointer; Arg: Word): Word;
var
  Idx: Integer absolute Arg;
begin
  with PFields32(Arg5)^ do
  begin
    Inc(Arg);
    if FieldValue < Idx then
    begin
      Arg := 1;
    end;
  end;
  AsynPro2GetAsynPro22 := Arg;
end;

{$F+}
function AsynPro2GetAsynPro23(Arg5: Pointer; Arg: Word): Word;
begin
  with PFields32(Arg5)^ do
  begin
    Dec(Arg);
    if Arg = 0 then
    begin
      Arg := FieldValue;
    end;
  end;
  AsynPro2GetAsynPro23 := Arg;
end;

{$F+}
function AsynPro2GetAsynPro24(Arg: Pointer): Byte;
var
  Num2: TByteArray2;
begin
  with PFields33(Arg)^ do
  begin
    AsynPro2GetAsynPro24 := FieldData6[AsynPro2GetAsynPro22(Arg, FieldValue33)].v;
  end;
end;

{$F+}
function AsynPro2GetAsynPro25(Arg: Pointer): Byte;
var
  Num2: Integer;
  Num6: Word absolute Num2;
begin
  with PFields34(Arg)^ do
  begin
    AsynPro2GetAsynPro25 := 1;
    for Num2 := 1 to FieldValue do
    begin
      if FieldData6[Num6].v <> 0 then
      begin
        Exit;
      end;
    end;
  end;
  AsynPro2GetAsynPro25 := 0;
end;

{$F+}
function AsynPro2GetAsynPro26(Arg5: Pointer; Arg: Word): Word;
var
  Num3: Word;
  Idx2: Integer absolute Num3;
begin
  with PFields35(Arg5)^ do
  begin
    AsynPro2GetAsynPro26 := 65535;
    for Idx2 := 1 to FieldValue do
    begin
      if FieldData7[Num3].v = Arg then
      begin
        AsynPro2GetAsynPro26 := Num3;
        Break;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro219(Arg5: Pointer; Arg: Word);
var
  Num: Word;
begin
  with PFields36(Arg5)^ do
  begin
    Num := AsynPro2GetAsynPro26(Arg5, Arg);
    if Num <> 65535 then
    begin
      FieldData6[Num].v := 0;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro220(Arg5: Pointer; Arg: Byte);
var
  Num: Word;
  Num3: Word;
  Num7: Word;
  Num4: Word;
  Num5: Word;
  Num8: Word;
  Value6: Byte;
  Value7: Byte;
  Value5: Byte absolute Num;
  Value8: Byte absolute Num4;
  {$F+}
  procedure ClearAsynPro2;
  begin
    with PFields38(Arg5)^ do
    begin
      with PFields37(FieldPtr)^ do
      begin
        Value7 := FieldData8(Longint(Arg5), PByte(FieldPtr4)^, 1024);
        Inc(FieldCount4, 1024);
      end;
    end;
    Num3 := 1;
    Num5 := 1024;
  end;

begin
  with PFields41(Arg5)^ do
  begin
    with PFields40(FieldPtr)^ do
    begin
      Num := (Arg - 1) * FieldWord;
      Num7 := Word(Longint(Num) + FieldData9[Arg].v);
      Num3 := 1;
      Value7 := 0;
      repeat
        AsynPro2UpdateAsynPro217(Arg5, Value6, Value5, Value8);
        if Num4 = 1 then
        begin
          PFields39(FieldPtr4)^[Num3] := Value6;
          Inc(Num3);
        end
        else
        begin
          Num5 := 1024 - (Num3 - 1);
          Num8 := Num4;
          repeat
            if Num5 >= Num8 then
            begin
              { Initialise the work area. }
              FillChar(PFields39(FieldPtr4)^[Num3], Num8, Value6);
              Inc(Num3, Num8);
              Num8 := 0;
            end
            else
            begin
              FillChar(PFields39(FieldPtr4)^[Num3], Num5, Value6);
              Inc(Num3, Num5);
              Dec(Num8, Num5);
            end;
            if Num3 = 1025 then
            begin
              ClearAsynPro2;
            end;
          until (Num8 = 0) or (Value7 <> 0);
        end;
        if Num3 = 1025 then
        begin
          ClearAsynPro2;
        end;
      until (Num = Num7) or (Value7 <> 0);
      if Num3 <> 1 then
      begin
        Value7 := FieldData8(Longint(Arg5), PByte(FieldPtr4)^, Num3 - 1);
        Inc(FieldCount4, Num3 - 1);
      end;
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro27(Arg2: Pointer; Arg5: Byte; Arg: Byte): Byte;
var
  Num2: Integer;
  Num6: Word absolute Num2;
begin
  with PFields8(Arg2)^ do
  begin
    Num6 := Arg5 - Arg;
    if Num2 > 0 then
    begin
      AsynPro2GetAsynPro27 := Ord(Num2 < 32);
    end
    else
    begin
      AsynPro2GetAsynPro27 := Ord(Abs(Num2) > 32);
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro28(Arg: Pointer): Byte;
begin
  with PFields42(Arg)^ do
  begin
    if FieldValue = 1 then
    begin
      AsynPro2GetAsynPro28 := FieldValue34;
    end
    else
    begin
      AsynPro2GetAsynPro28 := FieldData10[FieldValue35].v;
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro29(Arg: Pointer): Byte;
var
  Num: Byte;
  Num3: TByteArray2;
  Value9: Byte absolute Num3;
begin
  with PFields43(Arg)^ do
  begin
    with PFields8(FieldPtr)^ do
    begin
      if FieldValue = 1 then
      begin
        AsynPro2GetAsynPro29 := FieldValue34;
      end
      else
      begin
        Num := AsynPro2GetAsynPro23(Arg, FieldValue33);
        Value9 := 0;
        repeat
          with FieldData11[Num].v do
          begin
            if (FieldValue37 <> 0) or (FieldValue36 = 0) then
            begin
              Inc(Value9);
            end;
          end;
          Num := AsynPro2GetAsynPro23(Arg, Num);
        until Num = FieldValue33;
        asm
          mov al,byte ptr es:[di+$37]
          add byte ptr Value9,al
        end;
        if Value9 > 64 then
        begin
          Dec(Value9, 64);
        end;
        AsynPro2GetAsynPro29 := Value9;
      end;
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro210(Arg2: Pointer; Arg5: Byte; Arg: Byte): Byte;
begin
  with PFields8(Arg2)^ do
  begin
    if Arg5 > Arg then
    begin
      AsynPro2GetAsynPro210 := Lo(Arg5 - Arg);
    end
    else
    begin
      AsynPro2GetAsynPro210 := Lo(Arg5 + 64 - Arg);
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro221(Arg5: Pointer; Arg: Byte);
var
  Value3: Byte;
  Num: Byte;
  Num3: Word;
  Num7: Word;
begin
  with PFields44(Arg5)^ do
  begin
    with PFields(FieldPtr)^ do
    begin
      Num := FieldData10[FieldValue33].v;
      if AsynPro2GetAsynPro27(Arg5, Arg, Num) <> 0 then
      begin
        Num7 := AsynPro2GetAsynPro210(Arg5, Arg, Num);
        for Num3 := 1 to Num7 do
        begin
          FieldValue33 := AsynPro2GetAsynPro22(Arg5, FieldValue33);
          if FieldValue33 = FieldValue35 then
          begin
            if FieldData6[FieldValue35].v <> 0 then
            begin
              AsynPro2UpdateAsynPro220(Arg5, FieldValue35);
              FieldData6[FieldValue35].v := 0;
              FieldData13[FieldValue35].v := 0;
            end;
            FieldValue35 := AsynPro2GetAsynPro22(Arg5, FieldValue35);
          end;
        end;
        Num3 := FieldValue33;
      end
      else
      begin
        Value3 := Num;
        Num3 := FieldValue33;
        while Value3 <> Arg do
        begin
          asm
            mov al,byte ptr Value3
            xor ah,ah
            push ax
            pop ax
            dec ax
            jns @@Temp5
            mov ax,$3F
          @@Temp5:
            mov byte ptr Value3,al
          end;
          Num3 := AsynPro2GetAsynPro23(Arg5, Num3);
        end;
      end;
      FieldData7[Num3].v := Arg;
      FieldData13[Num3].v := 1;
      FieldData12[Num3].v := FieldWord14;
      FieldData6[Num3].v := 1;
      { Copy the data to the destination. }
      Move(PByte(FieldPtr3)^, PFields28(FieldPtr5)^[(Num3 - 1) * FieldWord], FieldWord14);
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro222(Arg: Pointer);
begin
  with PFields8(Arg)^ do
  begin
    AsynPro2UpdateAsynPro29(Arg, 78, 3);
    AsynPro2UpdateAsynPro27(Arg);
    AsynPro2UpdateAsynPro211(Arg);
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro223(Arg5: Pointer; Arg: Byte);
var
  Value3: Byte;
  Num: Byte;
begin
  with PFields46(Arg5)^ do
  begin
    with PFields45(FieldPtr)^ do
    begin
      Value3 := KermitEndView[FieldValue17 - 48];
      Num := FieldValue21;
      FieldWord8 := Arg;
      AsynPro2UpdateAsynPro29(Arg5, 89, Value3);
      AsynPro2UpdateAsynPro27(Arg5);
      AsynPro2UpdateAsynPro211(Arg5);
      FieldWord8 := Num;
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro211(Arg5: Pointer; Arg: Byte): Word;
var
  Num3: Word;
  Num7: Word;
  Num4: Word;
  Num5: Word;
  Num9: Byte;
  Value9: Byte absolute Num3;
  vAb: Byte absolute Num5;
begin
  with PFields47(Arg5)^ do
  begin
    with PFields(FieldPtr)^ do
    begin
      Num3 := (Arg - 1) * FieldWord;
    end;
    Num4 := Word(Longint(Num3) + FieldData9[Arg].v);
  end;
  Num7 := 1;
  repeat
    AsynPro2UpdateAsynPro217(Arg5, Num9, Value9, vAb);
    Inc(Num7, Num5);
  until Num3 = Num4;
  AsynPro2GetAsynPro211 := Num7 - 1;
end;

{$F+}
procedure AsynPro2UpdateAsynPro224(Arg: Pointer);
var
  Num: Word;
  Num3: Word;
begin
  with PFields49(Arg)^ do
  begin
    with PFields48(FieldPtr)^ do
    begin
      UpdateAsynPro9(0);
      if ((AsynPro2GetAsynPro27(Arg, FieldValue34, AsynPro2GetAsynPro28(Arg)) <> 0) or (AsynPro2GetAsynPro28(Arg) =
  FieldWord15)) and ((AsynPro2GetAsynPro27(Arg,
AsynPro2GetAsynPro29(Arg), FieldValue34) <> 0) or (AsynPro2GetAsynPro29(Arg) = FieldWord15)) then
      begin
        AsynPro2UpdateAsynPro221(Arg, FieldValue34);
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          Exit;
        end;
        if AsynPro2GetAsynPro27(Arg, FieldValue34, FieldValue21) <> 0 then
        begin
          Num := FieldWord8;
          repeat
            AsynPro2UpdateAsynPro222(Arg);
            Num := Inc64(Num);
          until Num = FieldWord15;
        end
        else if FieldWord15 = FieldWord8 then
        begin
          Num3 := AsynPro2GetAsynPro211(Arg, FieldValue33);
          Inc(FieldCount6, Num3);
          Dec(FieldCount5, Num3);
          FieldCount7 := AsynPro7GetAsynPro73(FieldData14);
        end;
        AsynPro2UpdateAsynPro223(Arg, FieldValue34);
        FieldWord8 := Inc64(FieldData7[FieldValue33].v);
      end
      else
      begin
        FieldWord8 := FieldWord8;
      end;
    end;
  end;
end;

{$F+}
function AsynPro2GetAsynPro212(Arg2: Pointer; Arg5: Byte; Arg: Byte): Byte;
begin
  with PFields32(Arg2)^ do
  begin
    Inc(Arg5, Arg);
    if Arg5 > FieldValue then
    begin
      Dec(Arg5, FieldValue);
    end;
  end;
  AsynPro2GetAsynPro212 := Arg5;
end;

{$F+}
procedure AsynPro2UpdateAsynPro225(Arg: Pointer);
var
  Num: Word;
  Num3: Word;
  Value9: Byte absolute Num3;
begin
  with PFields50(Arg)^ do
  begin
    with PFields20(FieldPtr)^ do
    begin
      Num := AsynPro2GetAsynPro212(Arg, FieldValue33, 1);
      Num3 := Num;
      repeat
        with FieldData11[Num3].v do
        begin
          if FieldValue36 <> 0 then
          begin
            if FieldValue37 <> 0 then
            begin
              AsynPro2UpdateAsynPro220(Arg, Value9);
            end
            else
            begin
              UpdateAsynPro9(2930);
              FaxCArea27(FieldCount, 2930);
              Break;
            end;
          end;
        end;
        Num3 := AsynPro2GetAsynPro212(Arg, Value9, 1);
      until Num3 = Num;
    end;
  end;
end;

{$F+}
procedure RemoveAsynPro2(Arg: Pointer);
begin
  with PFields52(Arg)^ do
  begin
    with PFields51(FieldPtr)^ do
    begin
      if FieldValue5 <> 0 then
      begin
        AsynPro6WriteClose(Arg);
        if (FieldWord18 >= 1) and (PByte(FieldPtr3)^ = 68) then
        begin
          Erase(FieldData15);                                         { Remove the file from disk. }
          if IOResult = 0 then
          begin
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro226(Arg: Pointer);
var
  Value3: Byte;
  Num3: TByteArray3;
  Num7: Word;
  Num4: Word;
  Num10: Word absolute Num3;
begin
  with PFields54(Arg)^ do
  begin
    with PFields53(FieldPtr)^ do
    begin
      if FieldWord14 > 1024 then
      begin
        FieldWord14 := 1024;
      end;
      FieldWord18 := FieldWord14;
      if FieldWord19 <> 1 then
      begin
        FieldCount2 := FieldCount3;
        FieldWord7 := FieldWord16;
      end;
      if FieldValue18 <> 0 then
      begin
        FieldValue20 := FieldValue17;
      end
      else
      begin
        FieldValue20 := 49;
      end;
      while ClosArea157(FieldCount) <> 0 do
      begin
        ClosArea156(FieldCount, Value3);
        case FieldValue38 of
          0:
            begin
              PFields39(FieldPtr3)^[FieldWord19] := Value3;
              AsynPro2UpdateAsynPro26(Arg, Value3);
              Inc(FieldWord19);
              if FieldWord19 > FieldWord14 then
              begin
                FieldValue38 := 1;
              end;
            end;
          1:
            begin
              FieldValue39 := UnChar(Value3);
              if FieldValue20 = 49 then
              begin
                Num10 := FieldValue19;
                Num10 := (Num10 shr 6 + Num10) and 63;
                if FieldValue39 <> Num10 then
                begin
                  FaxCArea27(FieldCount, 9915);
                end
                else
                begin
                  UpdateAsynPro9(9954);
                end;
                Exit;
              end
              else
              begin
                FieldValue38 := 2;
              end;
            end;
          2:
            begin
              FieldValue40 := UnChar(Value3);
              if FieldValue20 = 50 then
              begin
                Num10 := Word(FieldCount2 shr 6 and 63);
                Num7 := Word(FieldCount2 and 63);
                if (FieldValue39 <> Num10) or (FieldValue40 <> Num7) then
                begin
                  FaxCArea27(FieldCount, 9915);
                end
                else
                begin
                  UpdateAsynPro9(9954);
                end;
                Exit;
              end
              else
              begin
                FieldValue38 := 3;
              end;
            end;
          3:
            begin
              FieldValue41 := UnChar(Value3);
              Num10 := FieldWord7 shr 12 and 15;
              Num7 := FieldWord7 shr 6 and 63;
              Num4 := FieldWord7 and 63;
              if (FieldValue39 <> Num10) or (FieldValue40 <> Num7) or (FieldValue41 <> Num4) then
              begin
                FaxCArea27(FieldCount, 9915);
              end
              else
              begin
                UpdateAsynPro9(9954);
              end;
              Exit;
            end;
        end;
      end;
      UpdateAsynPro9(9955);
      FieldCount3 := FieldCount2;
    end;
    FieldWord16 := FieldWord7;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro227(Arg: Pointer);
var
  Dispatch16: TStr67;
  Temp6: TStr8;
  Temp7: TStr4;
begin
  with PFields56(Arg)^ do
  begin
    with PFields55(FieldPtr)^ do
    begin
      Move(PByte(FieldPtr3)^, FieldValue43, FieldWord18);             { Copy the data to the destination. }
      FieldValue42 := FieldValue44;
      if FlagIsSet(FieldWord5, 2) = 0 then
      begin
        FSplit(FieldText, Dispatch16, Temp6, Temp7);
        FieldData16 := StriHelpGetStriHelp8(FieldText2)+Temp6+Temp7;
        FieldData16 := StriHelpGetStriHelp12(FieldText);
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro228(Arg: Pointer);
var
  Value3: Byte;
  Num: TByteArray1;
begin
  with PFields57(Arg)^ do
  begin
    with PFields20(FieldPtr)^ do
    begin
      AsynPro2UpdateAsynPro29(Arg, 83, 16);
      with FieldData17 do
      begin
        FieldValue50 := FieldValue50 and 31;
        AsynPro2UpdateAsynPro28(Arg, FieldValue36);
        AsynPro2UpdateAsynPro28(Arg, FieldValue45);
        AsynPro2UpdateAsynPro28(Arg, FieldValue23);
        FaxCArea26(FieldCount, Ctl(FieldValue24));
        AsynPro2UpdateAsynPro28(Arg, FieldValue46);
        FaxCArea26(FieldCount, FieldValue37);
        FaxCArea26(FieldCount, FieldValue47);
        FaxCArea26(FieldCount, FieldValue48);
        FaxCArea26(FieldCount, FieldValue49);
        AsynPro2UpdateAsynPro28(Arg, FieldValue15);
        AsynPro2UpdateAsynPro28(Arg, FieldValue50);
        AsynPro2UpdateAsynPro28(Arg, FieldWord4 div 95);
        AsynPro2UpdateAsynPro28(Arg, FieldWord4 mod 95);
        Value3 := FieldValue48;
        FieldValue48 := 49;
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldValue36));
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldValue45));
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldValue23));
        AsynPro2UpdateAsynPro26(Arg, Ctl(FieldValue24));
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldValue46));
        AsynPro2UpdateAsynPro26(Arg, FieldValue37);
        AsynPro2UpdateAsynPro26(Arg, FieldValue47);
        AsynPro2UpdateAsynPro26(Arg, Value3);
        AsynPro2UpdateAsynPro26(Arg, FieldValue49);
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldValue15));
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldValue50));
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldWord4 div 95));
        AsynPro2UpdateAsynPro26(Arg, ToChar(FieldWord4 mod 95));
        AsynPro2UpdateAsynPro27(Arg);
        AsynPro2UpdateAsynPro211(Arg);
        DosUti24UpdateDosUti2412(FieldCount);
        FieldValue48 := Value3;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2WriteWrite(Arg: Pointer);
var
  Num: Integer;
  Num11: Word absolute Num;
begin
  with PFields58(Arg)^ do
  begin
    for Num := 1 to FieldIndex2 do
    begin
      Write(Chr(PFields39(FieldPtr3)^[Num11]));                       { Send the next part of the output. }
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro229(Arg5: Pointer; Arg: Word);
var
  Num: Word;
begin
  with PFields60(Arg5)^ do
  begin
    with PFields59(FieldPtr)^ do
    begin
      FieldWord10 := FieldData12[Arg].v;
      { Copy the data to the destination. }
      Move(PFields28(FieldPtr5)^[(Arg - 1) * FieldWord], PByte(FieldPtr3)^, FieldWord10);
      Num := FieldWord8;
      FieldWord8 := FieldData7[Arg].v;
      AsynPro2UpdateAsynPro212(Arg5, 68);
      FieldWord8 := Num;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro230(Arg: Pointer);
var
  Dispatch19: TStr79;
  Temp8: TFields4 absolute Dispatch19;
  Value10: Byte absolute Dispatch19;
begin
  with PFields24(Arg)^ do
  begin
    with PFields61(FieldPtr)^ do
    begin
      if FlagIsSet(FieldWord5, 8) <> 0 then                           { Test the selected bits. }
      begin
        Dispatch19 := FieldText;
      end
      else
      begin
        Dispatch19 := StriHelpGetStriHelp5(FieldText);
      end;
    end;
    Move(Temp8.v, PByte(FieldPtr3)^, Value10);
    FieldWord10 := Value10;
  end;
  AsynPro2UpdateAsynPro212(Arg, 70);
end;

{$F+}
procedure AsynPro2UpdateAsynPro231(Arg: Pointer);
var
  Value3: Byte;
  Num2: Word;
  Temp9: Word;
  Num12: Word;
  Value11: Byte absolute Temp9;
begin
  with PFields65(Arg)^ do
  begin
    with PFields64(FieldPtr)^ do
    begin
      UpdateAsynPro9(0);
      FieldValue8 := 0;
      FieldValue7 := 0;
      FieldData19 := KermitRemoteView;
      Move(PByte(FieldPtr3)^, FieldValue56, FieldWord14);             { Copy the data to the destination. }
      Value3 := FieldValue59;
      if (Value3 = FieldValue53) and ((Value3 > 32) and (Value3 < 63) or (Value3 > 95) and (Value3 < 127)) then
      begin
        FieldValue8 := 1;
      end;
      Value3 := FieldValue57;
      if (Value3 > 32) and (Value3 < 63) or (Value3 > 95) and (Value3 < 127) then
      begin
        FieldValue7 := 1;
        FieldValue52 := FieldValue57;
      end;
      if FieldValue7 = 0 then
      begin
        Value3 := FieldValue52;
        if ((Value3 > 32) and (Value3 < 63) or (Value3 > 95) and (Value3 < 127)) and (FieldValue57 = 89) then
        begin
          FieldValue7 := 1;
        end;
      end;
      { Test the selected bits. }
      if (FieldValue60 and 2 <> 0) and (FlagIsSet(FieldWord5, 8192) <> 0) then
      begin
        FieldValue54 := FieldValue54 or 2;
        Num2 := UnChar(PFields62(FieldPtr3)^.v) * 95 + UnChar(PFields63(FieldPtr3)^.v);
        if Num2 = 0 then
        begin
          FieldWord20 := FieldValue16;
        end
        else if (Num2 > 0) and (Num2 <= 1024) then
        begin
          FieldWord20 := Num2;
        end
        else
        begin
          FieldWord20 := 500;
        end;
        FieldValue10 := 1;
      end
      else
      begin
        FieldValue54 := FieldValue54 and 253;
      end;
      Temp9 := FieldValue;
      { Test the selected bits. }
      if (FieldValue60 and 4 <> 0) and (FlagIsSet(FieldWord5, 16384) <> 0) then
      begin
        FieldValue54 := FieldValue54 or 4;
        Value3 := FieldValue61 and 31;
        if Value3 < FieldValue55 then
        begin
          FieldValue55 := Value3;
          Temp9 := Value3;
        end;
      end
      else
      begin
        Temp9 := 1;
        FieldValue55 := 1;
        FieldValue54 := FieldValue54 and 251;
      end;
      if FieldValue51 = 23 then
      begin
        if (FieldValue58 >= 49) and (FieldValue58 <= 51) then
        begin
          FieldValue17 := FieldValue58;
        end
        else if FieldValue17 <> FieldValue58 then
        begin
          FieldValue17 := 49;
        end;
      end;
      FieldValue11 := KermitStatesView[FieldValue17 - 48];
      Num12 := FieldWord;
      with FieldData18 do
      begin
        if FieldValue10 <> 0 then
        begin
          Num12 := FieldWord4;
        end
        else
        begin
          Num12 := FieldValue36;
        end;
      end;
      if Temp9 > 1 then
      begin
        FieldWord3 := KermitRetriesWord;
      end
      else
      begin
        FieldWord3 := AsynArea20;
      end;
      if (FieldValue <> Temp9) or (Num12 <> FieldWord) then
      begin
        UpdateAsynPro2(Arg);
        FieldValue := Value11;
        FieldWord := Num12;
        if GetAsynPro2(Arg) = 0 then
        begin
          FaxCArea27(FieldCount, 8);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro232(Arg: Pointer);
var
  Value3: Byte;
begin
  with PFields76(Arg)^ do
  begin
    with PFields20(FieldPtr)^ do
    begin
      Move(FieldValue16, PByte(FieldPtr3)^, 13);                      { Copy the data to the destination. }
      PFields62(FieldPtr3)^.v := FieldWord20 div 95;
      PFields63(FieldPtr3)^.v := FieldWord20 mod 95;
      Value3 := 16;
      AsynPro2UpdateAsynPro29(Arg, 89, Value3);
      AsynPro2UpdateAsynPro28(Arg, PByte(FieldPtr3)^);
      AsynPro2UpdateAsynPro26(Arg, ToChar(PByte(FieldPtr3)^));
      AsynPro2UpdateAsynPro28(Arg, PFields66(FieldPtr3)^.v);
      AsynPro2UpdateAsynPro26(Arg, ToChar(PFields66(FieldPtr3)^.v));
      AsynPro2UpdateAsynPro28(Arg, PFields67(FieldPtr3)^.v);
      AsynPro2UpdateAsynPro26(Arg, ToChar(PFields67(FieldPtr3)^.v));
      FaxCArea26(FieldCount, Ctl(PFields68(FieldPtr3)^.v));
      AsynPro2UpdateAsynPro26(Arg, Ctl(PFields68(FieldPtr3)^.v));
      AsynPro2UpdateAsynPro28(Arg, PFields69(FieldPtr3)^.v);
      AsynPro2UpdateAsynPro26(Arg, ToChar(PFields69(FieldPtr3)^.v));
      FaxCArea26(FieldCount, PFields70(FieldPtr3)^.v);
      AsynPro2UpdateAsynPro26(Arg, PFields70(FieldPtr3)^.v);
      FaxCArea26(FieldCount, PFields71(FieldPtr3)^.v);
      AsynPro2UpdateAsynPro26(Arg, PFields71(FieldPtr3)^.v);
      FaxCArea26(FieldCount, PFields72(FieldPtr3)^.v);
      AsynPro2UpdateAsynPro26(Arg, PFields72(FieldPtr3)^.v);
      FaxCArea26(FieldCount, PFields73(FieldPtr3)^.v);
    end;
    AsynPro2UpdateAsynPro26(Arg, PFields73(FieldPtr3)^.v);
    AsynPro2UpdateAsynPro28(Arg, PFields74(FieldPtr3)^.v);
    AsynPro2UpdateAsynPro26(Arg, ToChar(PFields74(FieldPtr3)^.v));
    AsynPro2UpdateAsynPro28(Arg, PFields75(FieldPtr3)^.v);
    AsynPro2UpdateAsynPro26(Arg, ToChar(PFields75(FieldPtr3)^.v));
    AsynPro2UpdateAsynPro28(Arg, PFields62(FieldPtr3)^.v);
    AsynPro2UpdateAsynPro26(Arg, ToChar(PFields62(FieldPtr3)^.v));
    AsynPro2UpdateAsynPro28(Arg, PFields63(FieldPtr3)^.v);
    AsynPro2UpdateAsynPro26(Arg, ToChar(PFields63(FieldPtr3)^.v));
    AsynPro2UpdateAsynPro27(Arg);
    AsynPro2UpdateAsynPro211(Arg);
    FieldValue18 := 1;
  end;
end;

{$F+}
function AsynPro2GetAsynPro213(Arg: Pointer): Byte;
var
  Temp9: TByteArray4;
begin
  with PFields77(PPointer(Arg)^)^ do
  begin
    FieldValue62 := 1;
    if AsynPro9GetAsynPro95 mod 10000 = 9902 then
    begin
      AsynPro2GetAsynPro213 := 1;
    end
    else
    begin
      Inc(FieldWord12);
      Inc(FieldWord13);
      AsynPro2GetAsynPro213 := Ord(FieldWord12 > FieldWord21);
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro233(Arg: Pointer);
label Branch;
var
  Num: Word;
  Num3: Word;
  Num7: Word;
  Num4: Word;
  Value12: Byte;
  Num9: Word;
  Value8: Byte absolute Num4;
  {$F+}
  function AsynPro2GetAsynPro214(InnerArg: Byte; var InnerArg2): Byte;
  var
    Num13: Word;
  begin
    with PFields78(Arg)^ do
    begin
      with PFields8(FieldPtr)^ do
      begin
        Num13 := Num;
        Word(InnerArg2) := 1;
        while (Num13 <= FieldWord22) and (PFields39(FieldPtr4)^[Num13] = InnerArg) and (Word(InnerArg2) < 94) do
        begin
          Inc(Word(InnerArg2));
          Inc(Num13);
        end;
        AsynPro2GetAsynPro214 := Ord(FieldValue9 < Word(InnerArg2));
      end;
    end;
  end;

  {$F+}
  function AsynPro2GetAsynPro215: Byte;
  begin
    with PFields80(Arg)^ do
    begin
      with PFields79(FieldPtr)^ do
      begin
        AsynPro2GetAsynPro215 := 0;
        if (FieldValue64 = 0) or (Num <= FieldWord22) then
        begin
          if Num > 1024 then
          begin
            FieldWord22 := 1024;
            FieldValue64 := FieldData20(Longint(Arg), PByte(FieldPtr4)^, FieldValue63);
            if (FieldValue64 <> 0) and (FieldWord22 = 0) then
            begin
              Exit;
            end;
            if AsynPro9GetAsynPro95 = 0 then
            begin
              Num := 1;
              Inc(FieldCount4, FieldWord22);
            end
            else
            begin
              AsynPro2UpdateAsynPro215(Arg);
              Exit;
            end;
          end;
          AsynPro2GetAsynPro215 := 1;
        end;
      end;
    end;
  end;

begin
  with PFields82(Arg)^ do
  begin
    with PFields81(FieldPtr)^ do
    begin
      if (FieldValue64 <> 0) and (FieldWord23 > FieldWord22) then
      begin
        UpdateAsynPro9(9908);
      end
      else
      begin
        with FieldData21 do
        begin
          Num := FieldWord23;
          Num3 := 1;
          Num9 := 0;
          if FieldValue10 <> 0 then
          begin
            Num7 := FieldWord20 - 5;
          end
          else
          begin
            Num7 := FieldValue16 - 5;
          end;
          while Num3 < Num7 do
          begin
            Value12 := PFields39(FieldPtr4)^[Num];
            Inc(Num);
            Inc(Num9);
            if (FieldValue8 <> 0) and (AsynPro2GetAsynPro214(Value12, Value8) <> 0) then
            begin
              PFields39(FieldPtr3)^[Num3] := FieldValue49;
              PFields39(FieldPtr3)^[Num3 + 1] := ToChar(Value8);
              Inc(Num3, 2);
              Inc(Num, Num4 - 1);
              Inc(Num9, Num4 - 1);
            end;
            if FieldValue7 <> 0 then
            begin
              if (Value12 = FieldValue47) or (FieldValue47 or 128 = Value12) then
              begin
                if HiBitB(Value12) <> 0 then
                begin
                  PFields39(FieldPtr3)^[Num3] := FieldValue47;
                  Inc(Num3);
                end;
                PFields39(FieldPtr3)^[Num3] := FieldValue37;
                PFields39(FieldPtr3)^[Num3 + 1] := FieldValue47;
                Inc(Num3, 2);
                goto Branch;
              end
              else if HiBitB(Value12) <> 0 then
              begin
                Value12 := Value12 and 127;
                PFields39(FieldPtr3)^[Num3] := FieldValue47;
                Inc(Num3);
              end;
            end;
            if IsCtlB(Value12) <> 0 then
            begin
              PFields39(FieldPtr3)^[Num3] := FieldValue37;
              PFields39(FieldPtr3)^[Num3 + 1] := Ctl(Value12);
              Inc(Num3, 2);
            end
            else if (Value12 = FieldValue37) or (SetHi(FieldValue37) = Value12) then
            begin
              PFields39(FieldPtr3)^[Num3] := FieldValue37;
              PFields39(FieldPtr3)^[Num3 + 1] := Value12;
              Inc(Num3, 2);
            end
            else if (FieldValue8 <> 0) and ((Value12 = FieldValue49) or (SetHi(FieldValue49) = Value12)) then
            begin
              PFields39(FieldPtr3)^[Num3] := FieldValue37;
              PFields39(FieldPtr3)^[Num3 + 1] := Value12;
              Inc(Num3, 2);
            end
            else
            begin
              PFields39(FieldPtr3)^[Num3] := Value12;
              Inc(Num3);
            end;
            Branch:
            if AsynPro2GetAsynPro215 = 0 then
            begin
              FieldWord10 := Num3 - 1;
              Dec(FieldCount5, Num9);
              Inc(FieldCount6, Num9);
              FieldCount7 := AsynPro7GetAsynPro73(FieldData14);
              FieldWord23 := Num;
              Exit;
            end;
          end;
        end;
        FieldWord10 := Num3 - 1;
        Dec(FieldCount5, Num9);
        Inc(FieldCount6, Num9);
        FieldCount7 := AsynPro7GetAsynPro73(FieldData14);
        FieldWord23 := Num;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2ClearFile(Arg: Pointer);
begin
  with PFields84(Arg)^ do
  begin
    with PFields83(FieldPtr)^ do
    begin
      FieldValue51 := 30;
      AsynPro2UpdateAsynPro227(Arg);
      FieldData22(Longint(Arg), 0);
      FieldValue69 := 0;
      if FieldData23(Longint(Arg)) = 0 then
      begin
        AsynPro2UpdateAsynPro214(Arg);
        FieldValue69 := 1;
      end
      else
      begin
        FieldPtr2 := nil;
        FieldWord8 := Inc64(FieldWord15);
        FieldWord25 := 0;
        UpdateAsynPro7(FieldValue65, 1);
        FieldValue68 := 0;
        FieldPtr14 := nil;
        FieldPtr15 := nil;
        FieldWord26 := 0;
        FieldPtr13 := nil;
        UpdateAsynPro9(0);
        FieldData24(Longint(Arg));
        if AsynPro9GetAsynPro95 = 0 then
        begin
          FieldValue25 := 1;
          AsynPro2UpdateAsynPro223(Arg, FieldValue34);
          FieldValue33 := 1;
          FieldValue35 := 1;
          FillChar(FieldValue67, 189, 0);                             { Initialise the work area. }
          FieldWord27 := FieldWord15;
          FieldValue51 := 26;
          UpdateAsynPro7(FieldValue66, FieldWord24);
        end
        else if AsynPro9GetAsynPro95 = 9911 then
        begin
          FieldValue69 := 1;
          AsynPro2UpdateAsynPro213(Arg, 'Not allowed to overwrite existing file');
          UpdateAsynPro9(9911);
        end
        else
        begin
          FieldWord28 := AsynPro9GetAsynPro95;
          AsynPro2UpdateAsynPro213(Arg, 'Error opening or writing file');
          UpdateAsynPro9(FieldWord28);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure AsynPro2ClearAsynPro2(Arg: Pointer);
begin
  with PFields87(Arg)^ do
  begin
    with PFields86(FieldPtr)^ do
    begin
      PFields85(FieldPtr8)^.v := 1;
      FieldValue70 := 0;
      UpdateAsynPro9(0);
      FieldWord8 := 0;
      FieldValue25 := 0;
      FieldValue73 := 0;
      FieldPtr14 := nil;
      FieldPtr15 := nil;
      FieldWord26 := 0;
      FieldValue72 := 1;
      FieldValue51 := 21;
      FieldValue30 := 0;
      FieldWord28 := 0;
      FillChar(FieldValue67, 189, 0);                                 { Initialise the work area. }
      FieldPtr16 := nil;
      AsynPro2UpdateAsynPro216(Arg);
      AsynPro6UpdateAsynPro616(Arg);
      UpdateAsynPro7(FieldValue71, FieldWord29);
    end;
    FieldValue33 := 1;
    FieldValue35 := 1;
    FieldValue68 := 0;
    FieldValue18 := 0;
  end;
end;

{$F+}
function AsynPro2GetProtocol(Arg: Pointer): Byte;
begin
  with PFields89(Arg)^ do
  begin
    with PFields88(FieldPtr)^ do
    begin
      UpdateAsynPro9(FieldWord28);
      if (AsynPro9GetAsynPro95 <> 9902) and (AsynPro2GetAsynPro2(Arg) <> 0) then
      begin
        UpdateAsynPro9(9902);
        UpdateAsynPro7(FieldValue66, AsynArea18);
        FieldValue51 := 29;
      end;
      if (FieldValue72 <> 0) or (AsynPro7GetAsynPro72(FieldData26) <> 0) then
      begin
        if FieldValue68 <> 0 then
        begin
          FieldCount7 := AsynPro7GetAsynPro73(FieldData14);
        end;
        FieldData25(Longint(Arg), 0, 0);
        UpdateAsynPro7(FieldValue71, FieldWord29);
        FieldValue72 := 0;
      end;
      case FieldValue51 of
        22, 24, 26:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              AsynPro2UpdateAsynPro218(Arg);
              case AsynPro9GetAsynPro95 of
                0, 9938, 9937:
                  begin
                  end;
              else
                if AsynPro2GetAsynPro213(Arg) <> 0 then
                begin
                  FieldValue51 := 30;
                end;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData29) <> 0 then
            begin
              if AsynPro2GetAsynPro213(Arg) <> 0 then
              begin
                FieldValue51 := 30;
              end
              else
              begin
                UpdateAsynPro9(2923);
              end;
            end
            else
            begin
              UpdateAsynPro9(9938);
            end;
          end;
      end;
      case FieldValue51 of
        23, 25, 27:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              AsynPro2UpdateAsynPro226(Arg);
              case AsynPro9GetAsynPro95 of
                0, 9955, 9954:
                  begin
                  end;
              else
                FieldValue72 := 1;
                if AsynPro2GetAsynPro213(Arg) <> 0 then
                begin
                  FieldValue51 := 30;
                end;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData29) <> 0 then
            begin
              FieldValue72 := 1;
              if AsynPro2GetAsynPro213(Arg) <> 0 then
              begin
                FieldValue51 := 30;
              end
              else
              begin
                UpdateAsynPro9(2923);
              end;
            end
            else
            begin
              UpdateAsynPro9(9955);
            end;
          end;
      end;
      case FieldValue51 of
        21:
          begin
            FieldWord8 := 0;
            UpdateAsynPro7(FieldValue66, FieldWord24);
            FieldValue51 := 22;
            FieldWord14 := 0;
          end;
        22:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 23;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                end;
            else
              UpdateAsynPro7(FieldValue66, FieldWord24);
            end;
          end;
        23:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    83:
                      begin
                        AsynPro2UpdateAsynPro231(Arg);
                        if AsynPro9GetAsynPro95 = 0 then
                        begin
                          AsynPro2UpdateAsynPro232(Arg);
                          FieldWord25 := 0;
                          FieldValue51 := 24;
                        end
                        else
                        begin
                          FieldValue51 := 30;
                        end;
                      end;
                    69:
                      begin
                        FieldValue51 := 30;
                      end;
                  else
                    FieldValue51 := 22;
                    UpdateAsynPro7(FieldValue66, FieldWord24);
                  end;
                end;
              9955:
                begin
                end;
            else
              FieldValue51 := 22;
              UpdateAsynPro7(FieldValue66, FieldWord24);
            end;
          end;
        24:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 25;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                end;
            else
              AsynPro2UpdateAsynPro222(Arg);
            end;
          end;
        25:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    70:
                      begin
                        AsynPro2ClearFile(Arg);
                      end;
                    83:
                      begin
                        AsynPro2UpdateAsynPro231(Arg);
                        if AsynPro9GetAsynPro95 = 0 then
                        begin
                          AsynPro2UpdateAsynPro232(Arg);
                          FieldWord25 := 0;
                          FieldValue51 := 24;
                        end
                        else
                        begin
                          FieldValue51 := 30;
                        end;
                      end;
                    88:
                      begin
                        if FlagIsSet(FieldWord5, 4096) <> 0 then      { Test the selected bits. }
                        begin
                          AsynPro2WriteWrite(Arg);
                        end;
                      end;
                    66:
                      begin
                        AsynPro2UpdateAsynPro223(Arg, FieldValue34);
                        FieldValue51 := 28;
                      end;
                    90:
                      begin
                        AsynPro2UpdateAsynPro223(Arg, FieldValue34);
                        if AsynPro2GetAsynPro213(Arg) <> 0 then
                        begin
                          AsynPro2UpdateAsynPro213(Arg, 'Failed to syncronize protocol');
                          FieldValue51 := 30;
                        end;
                        FieldValue51 := 24;
                      end;
                  else
                    FieldValue51 := 30;
                  end;
                end;
              9955:
                begin
                end;
            else
              FieldValue51 := 24;
              AsynPro2UpdateAsynPro222(Arg);
              UpdateAsynPro7(FieldValue66, FieldWord24);
            end;
          end;
        26:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 27;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                end;
            else
              UpdateAsynPro7(FieldValue66, FieldWord24);
            end;
          end;
        27:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    68:
                      begin
                        FieldValue72 := 1;
                        AsynPro2UpdateAsynPro224(Arg);
                        if AsynPro9GetAsynPro95 = 0 then
                        begin
                          FieldWord25 := 0;
                          FieldValue51 := 26;
                          UpdateAsynPro7(FieldValue66, FieldWord24);
                        end
                        else
                        begin
                          FieldWord28 := AsynPro9GetAsynPro95;
                          AsynPro2UpdateAsynPro214(Arg);
                          UpdateAsynPro9(FieldWord28);
                          FieldValue51 := 30;
                        end;
                      end;
                    90:
                      begin
                        if (FieldWord18 > 1) and (PByte(FieldPtr3)^ = 68) then
                        begin
                          FieldValue51 := 30;
                          UpdateAsynPro9(9902);
                        end
                        else
                        begin
                          AsynPro2UpdateAsynPro225(Arg);
                          FieldData28(Longint(Arg));
                          UpdateAsynPro9(0);
                          FieldData22(Longint(Arg), 1);
                          FieldValue25 := 0;
                          AsynPro2UpdateAsynPro223(Arg, FieldValue34);
                          FieldWord8 := AsynPro2GetAsynPro22(Arg, FieldWord15);
                          FieldWord25 := 0;
                          FieldValue51 := 24;
                          FieldValue68 := 0;
                        end;
                      end;
                    70:
                      begin
                        AsynPro2UpdateAsynPro223(Arg, FieldValue34);
                        if AsynPro2GetAsynPro213(Arg) <> 0 then
                        begin
                          AsynPro2UpdateAsynPro213(Arg, 'Failed to syncronize protocol');
                          FieldValue51 := 30;
                        end
                        else
                        begin
                          UpdateAsynPro7(FieldValue66, FieldWord24);
                        end;
                      end;
                  end;
                end;
              9955:
                begin
                end;
            else
              if FieldValue = 1 then
              begin
                AsynPro2UpdateAsynPro222(Arg);
              end;
              FieldValue51 := 26;
              UpdateAsynPro7(FieldValue66, FieldWord24);
            end;
          end;
        28:
          begin
            FieldValue51 := 31;
            AsynPro6UpdateAsynPro617(Arg);
            PFields85(FieldPtr8)^.v := 0;
          end;
        29:
          begin
            if (AsynPro7GetAsynPro72(FieldData29) <> 0) or (DosUti24GetDosUti242(FieldCount) <= 1) then
            begin
              FieldValue51 := 30;
            end;
          end;
        30:
          begin
            if AsynPro9GetAsynPro95 = 0 then
            begin
              UpdateAsynPro9(9902);
            end;
            FieldData27(Longint(Arg));
            if FieldValue69 <> 0 then
            begin
              FieldData22(Longint(Arg), 3);
            end
            else
            begin
              FieldData22(Longint(Arg), 2);
            end;
            FieldValue51 := 31;
            AsynPro6UpdateAsynPro617(Arg);
            PFields85(FieldPtr8)^.v := 0;
          end;
      end;
    end;
    if AsynPro9GetAsynPro95 = 9937 then
    begin
      FieldValue30 := 0;
    end;
    case AsynPro9GetAsynPro95 of
      9937, 9938, 9954, 9955:
        begin
          UpdateAsynPro9(0);
        end;
    end;
    FieldWord28 := AsynPro9GetAsynPro95;
    case FieldValue51 of
      22, 23, 24, 25, 26, 27, 29:
        begin
          AsynPro2GetProtocol := 1;
        end;
      21, 30, 28:
        begin
          AsynPro2GetProtocol := 0;
        end;
      31:
        begin
          AsynPro2GetProtocol := 2;
        end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro234(Arg: Pointer);
var
  Value3: Byte;
begin
  with PFields19(Arg)^ do
  begin
    with PFields90(FieldPtr)^ do
    begin
      AsynPro2ClearAsynPro2(Arg);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      repeat
        Value3 := AsynPro2GetProtocol(Arg);
        if Value3 = 1 then
        begin
          FieldData30(Longint(Arg));
        end;
      until Value3 = 2;
    end;
  end;
end;

{$F+}
procedure AsynPro2ClearAsynPro22(Arg: Pointer);
begin
  with PFields92(Arg)^ do
  begin
    with PFields91(FieldPtr)^ do
    begin
      FieldValue74 := 1;
      FieldWord30 := 0;
      PFields85(FieldPtr8)^.v := 1;
      UpdateAsynPro9(0);
      FieldWord8 := 0;
      FieldValue25 := 0;
      FieldValue73 := 0;
      FieldPtr14 := nil;
      FieldPtr15 := nil;
      FieldWord26 := 0;
      FieldValue72 := 1;
      FieldValue51 := 0;
      FieldValue30 := 0;
      FieldWord28 := 0;
      FillChar(FieldValue67, 189, 0);                                 { Initialise the work area. }
      FieldPtr16 := nil;
      AsynPro2UpdateAsynPro216(Arg);
      AsynPro6UpdateAsynPro616(Arg);
      UpdateAsynPro7(FieldValue71, FieldWord29);
    end;
    FieldValue68 := 0;
    FieldValue18 := 0;
  end;
end;

{$F+}
function AsynPro2GetAsynPro216(Arg: Pointer): Byte;
begin
  with PFields94(Arg)^ do
  begin
    with PFields93(FieldPtr)^ do
    begin
      UpdateAsynPro9(FieldWord28);
      if (AsynPro9GetAsynPro95 <> 9902) and (AsynPro2GetAsynPro2(Arg) <> 0) then
      begin
        UpdateAsynPro9(9902);
        UpdateAsynPro7(FieldValue66, AsynArea18);
        FieldValue51 := 18;
      end;
      if (FieldValue72 <> 0) or (AsynPro7GetAsynPro72(FieldData26) <> 0) then
      begin
        if FieldValue68 <> 0 then
        begin
          FieldCount7 := AsynPro7GetAsynPro73(FieldData14);
        end;
        FieldData25(Longint(Arg), 0, 0);
        UpdateAsynPro7(FieldValue71, FieldWord29);
        FieldValue72 := 0;
      end;
      case FieldValue51 of
        1, 5, 9, 12, 15:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              AsynPro2UpdateAsynPro218(Arg);
            end
            else if AsynPro7GetAsynPro72(FieldData29) <> 0 then
            begin
              FieldValue72 := 1;
              if AsynPro2GetAsynPro213(Arg) <> 0 then
              begin
                FieldValue51 := 19;
              end
              else
              begin
                UpdateAsynPro9(2923);
              end;
            end
            else
            begin
              UpdateAsynPro9(9938);
            end;
          end;
      end;
      case FieldValue51 of
        2, 6, 10, 13, 16:
          begin
            if ClosArea157(FieldCount) <> 0 then
            begin
              AsynPro2UpdateAsynPro226(Arg);
              case AsynPro9GetAsynPro95 of
                0, 9955, 9954:
                  begin
                  end;
              else
                FieldValue72 := 1;
                if AsynPro2GetAsynPro213(Arg) <> 0 then
                begin
                  FieldValue51 := 19;
                end;
              end;
            end
            else if AsynPro7GetAsynPro72(FieldData29) <> 0 then
            begin
              FieldValue72 := 1;
              if AsynPro2GetAsynPro213(Arg) <> 0 then
              begin
                FieldValue51 := 19;
              end
              else
              begin
                UpdateAsynPro9(2923);
              end;
            end
            else
            begin
              UpdateAsynPro9(9955);
            end;
          end;
      end;
      case FieldValue51 of
        0:
          begin
            FieldWord8 := 0;
            AsynPro2UpdateAsynPro228(Arg);
            UpdateAsynPro7(FieldValue66, FieldWord24);
            FieldValue51 := 1;
          end;
        1:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 2;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                end;
            else
              FieldValue51 := 0;
            end;
          end;
        2:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    89:
                      begin
                        AsynPro2UpdateAsynPro231(Arg);
                        if AsynPro9GetAsynPro95 = 0 then
                        begin
                          FieldValue51 := 3;
                          FieldWord25 := 0;
                          FieldValue18 := 1;
                        end
                        else
                        begin
                          FieldValue51 := 19;
                        end;
                      end;
                    69:
                      begin
                        FieldValue51 := 19;
                      end;
                  else
                    if AsynPro2GetAsynPro213(Arg) <> 0 then
                    begin
                      FieldValue51 := 19;
                    end
                    else
                    begin
                      FieldValue51 := 0;
                    end;
                  end;
                end;
              9955:
                begin
                end;
            else
              FieldValue51 := 0;
            end;
          end;
        3:
          begin
            FieldValue72 := 1;
            AsynPro2UpdateAsynPro216(Arg);
            if FieldData31(Longint(Arg), FieldValue42) = 0 then
            begin
              FieldValue51 := 19;
            end
            else
            begin
              FieldValue72 := 1;
              FieldData16 := StriHelpGetStriHelp12(FieldText);
              FieldData32(Longint(Arg));
              if AsynPro9GetAsynPro95 = 0 then
              begin
                FieldWord22 := 1024;
                FieldPtr2 := nil;
                FieldValue64 := FieldData20(Longint(Arg), PByte(FieldPtr4)^, FieldValue63);
                if AsynPro9GetAsynPro95 = 0 then
                begin
                  FieldCount4 := FieldWord22;
                  FieldWord23 := 1;
                  FieldValue73 := 1;
                  FieldData22(Longint(Arg), 4);
                  FieldValue51 := 4;
                  UpdateAsynPro7(FieldValue65, 1);
                  FieldValue68 := 1;
                end
                else
                begin
                  FieldValue51 := 19;
                end;
              end
              else
              begin
                FieldValue51 := 19;
              end;
            end;
          end;
        4:
          begin
            FieldValue72 := 1;
            FieldWord8 := Inc64(FieldWord8);
            AsynPro2UpdateAsynPro230(Arg);
            UpdateAsynPro7(FieldValue66, FieldWord24);
            FieldValue51 := 5;
          end;
        5:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 6;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                end;
            else
              FieldValue51 := 4;
            end;
          end;
        6:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    89:
                      begin
                        if FieldWord15 = FieldWord9 then
                        begin
                          FieldWord25 := 0;
                          FieldValue33 := 1;
                          FieldValue51 := 7;
                        end
                        else if AsynPro2GetAsynPro213(Arg) <> 0 then
                        begin
                          FieldValue51 := 19;
                        end
                        else
                        begin
                          FieldValue51 := 4;
                        end;
                      end;
                    90, 69:
                      begin
                        FieldValue51 := 19;
                      end;
                  else
                    if AsynPro2GetAsynPro213(Arg) <> 0 then
                    begin
                      FieldValue51 := 19;
                    end
                    else
                    begin
                      FieldValue51 := 4;
                    end;
                  end;
                end;
              9955:
                begin
                end;
            else
              FieldValue51 := 4;
            end;
          end;
        7:
          begin
            if AsynPro2GetAsynPro24(Arg) = 0 then
            begin
              AsynPro2UpdateAsynPro233(Arg);
              if AsynPro9GetAsynPro95 = 9908 then
              begin
                if AsynPro2GetAsynPro25(Arg) <> 0 then
                begin
                  FieldValue51 := 9;
                end
                else
                begin
                  FieldValue51 := 11;
                end;
              end
              else
              begin
                FieldWord8 := Inc64(FieldWord8);
                FieldValue33 := AsynPro2GetAsynPro22(Arg, FieldValue33);
                { Copy the data to the destination. }
                Move(PByte(FieldPtr3)^, PFields28(FieldPtr5)^[(FieldValue33 - 1) * FieldWord],
FieldWord10);
                FieldData12[FieldValue33].v := FieldWord10;
                FieldData6[FieldValue33].v := 1;
                FieldData7[FieldValue33].v := FieldWord8;
                FieldData33[FieldValue33].v := 0;
                FieldWord33 := FieldValue33;
                FieldValue51 := 8;
                UpdateAsynPro7(FieldValue66, FieldWord32);
              end;
            end
            else
            begin
              FieldValue51 := 9;
            end;
          end;
        8:
          begin
            if Longint(FieldData9[FieldWord33].v + 20)<DosUti24GetDosUti243(FieldCount) then
            begin
              FieldValue72 := 1;
              AsynPro2UpdateAsynPro229(Arg, FieldWord33);
              FieldValue51 := 9;
              UpdateAsynPro7(FieldValue66, FieldWord24);
            end
            else if AsynPro7GetAsynPro72(FieldData29) <> 0 then
            begin
              FaxCArea27(FieldCount, 2923);
              FieldValue51 := 19;
            end;
          end;
        9:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 10;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                  FieldValue51 := 7;
                end;
            else
              FieldValue51 := 8;
              UpdateAsynPro7(FieldValue66, FieldWord32);
            end;
          end;
        10:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    89:
                      begin
                        FieldWord25 := 0;
                        if (FieldWord14 > 0) and (PByte(FieldPtr3)^ in [68, 88, 90]) then
                        begin
                          FieldValue51 := 19;
                        end
                        else
                        begin
                          AsynPro2UpdateAsynPro219(Arg, FieldWord15);
                          FieldValue51 := 7;
                          UpdateAsynPro7(FieldValue66, FieldWord24);
                        end;
                      end;
                    69:
                      begin
                        FieldValue51 := 19;
                      end;
                  else
                    if AsynPro2GetAsynPro213(Arg) <> 0 then
                    begin
                      FieldValue51 := 19;
                    end
                    else
                    begin
                      FieldWord33 := AsynPro2GetAsynPro26(Arg, FieldWord15);
                      if FieldWord33 <> 65535 then
                      begin
                        Inc(FieldData33[FieldWord33].v);
                        if FieldData33[FieldWord33].v < FieldWord31 then
                        begin
                          FieldValue51 := 8;
                          UpdateAsynPro7(FieldValue66, FieldWord32);
                        end
                        else
                        begin
                          FieldValue51 := 19;
                        end;
                      end
                      else
                      begin
                        FieldWord33 := FieldValue33;
                        FieldValue51 := 7;
                      end;
                    end;
                  end;
                end;
              9955:
                begin
                end;
            else
              FieldValue51 := 8;
            end;
          end;
        11:
          begin
            FieldValue72 := 1;
            FieldData27(Longint(Arg));
            UpdateAsynPro9(0);
            FieldData22(Longint(Arg), 5);
            FieldValue73 := 0;
            FieldWord10 := 0;
            FieldWord8 := Inc64(FieldWord8);
            AsynPro2UpdateAsynPro212(Arg, 90);
            FieldValue51 := 12;
            UpdateAsynPro7(FieldValue66, FieldWord24);
          end;
        12:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 13;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                end;
            else
              FieldValue51 := 11;
            end;
          end;
        13:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    89:
                      begin
                        FieldWord25 := 0;
                        if FieldData31(Longint(Arg), FieldValue42) = 0 then
                        begin
                          FieldValue51 := 14;
                          UpdateAsynPro9(0);
                        end
                        else
                        begin
                          AsynPro2UpdateAsynPro216(Arg);
                          FieldData16 := StriHelpGetStriHelp12(FieldText);
                          FieldData32(Longint(Arg));
                          if AsynPro9GetAsynPro95 = 0 then
                          begin
                            FieldWord22 := 1024;
                            FieldPtr2 := nil;
                            FieldValue64 := FieldData20(Longint(Arg), PByte(FieldPtr4)^, FieldValue63);
                            if AsynPro9GetAsynPro95 = 0 then
                            begin
                              FieldCount4 := FieldWord22;
                              FieldWord23 := 1;
                              FieldValue73 := 1;
                              FieldData22(Longint(Arg), 4);
                              FieldValue51 := 4;
                              UpdateAsynPro7(FieldValue65, 1);
                              FieldValue68 := 1;
                            end
                            else
                            begin
                              FieldValue51 := 19;
                            end;
                          end
                          else
                          begin
                            FieldValue51 := 19;
                          end;
                        end;
                      end;
                    69:
                      begin
                        FieldValue51 := 19;
                      end;
                  else
                    if AsynPro2GetAsynPro213(Arg) <> 0 then
                    begin
                      FieldValue51 := 19;
                    end
                    else
                    begin
                      FieldValue51 := 11;
                    end;
                  end;
                end;
              9955:
                begin
                end;
            else
              FieldValue51 := 11;
            end;
          end;
        14:
          begin
            FieldValue72 := 1;
            FieldWord10 := 0;
            FieldWord8 := Inc64(FieldWord8);
            AsynPro2UpdateAsynPro212(Arg, 66);
            FieldValue51 := 15;
          end;
        15:
          begin
            case AsynPro9GetAsynPro95 of
              9937:
                begin
                  FieldValue51 := 16;
                  FieldValue38 := KermitStartView[Ord(FieldWord14 = 0)];
                  FieldWord19 := 1;
                end;
              9938:
                begin
                end;
            else
              FieldValue51 := 14;
            end;
          end;
        16:
          begin
            case AsynPro9GetAsynPro95 of
              9954:
                begin
                  case FieldValue6 of
                    89:
                      begin
                        FieldValue51 := 17;
                      end;
                  else
                    FieldValue51 := 19;
                  end;
                end;
              9955:
                begin
                end;
            else
              FieldValue51 := 14;
            end;
          end;
        17:
          begin
            FieldValue51 := 20;
            AsynPro6UpdateAsynPro617(Arg);
            FieldValue68 := 0;
            PFields85(FieldPtr8)^.v := 0;
          end;
        18:
          begin
            if (AsynPro7GetAsynPro72(FieldData29) <> 0) or (DosUti24GetDosUti242(FieldCount) <= 1) then
            begin
              FieldValue51 := 19;
            end;
          end;
        19:
          begin
            if AsynPro9GetAsynPro95 = 0 then
            begin
              UpdateAsynPro9(9902);
            end;
            FieldData27(Longint(Arg));
            FieldData22(Longint(Arg), 6);
            FieldValue51 := 20;
            AsynPro6UpdateAsynPro617(Arg);
            FieldValue68 := 0;
            PFields85(FieldPtr8)^.v := 0;
          end;
      end;
    end;
    if AsynPro9GetAsynPro95 = 9937 then
    begin
      FieldValue30 := 0;
    end;
    case AsynPro9GetAsynPro95 of
      9937, 9938, 9954, 9955:
        begin
          UpdateAsynPro9(0);
        end;
    end;
    FieldWord28 := AsynPro9GetAsynPro95;
    case FieldValue51 of
      1, 2, 5, 6, 9, 10, 12, 13, 15, 16, 18:
        begin
          AsynPro2GetAsynPro216 := 1;
        end;
      0, 3, 4, 7, 8, 11, 14, 17, 19:
        begin
          AsynPro2GetAsynPro216 := 0;
        end;
      20:
        begin
          AsynPro2GetAsynPro216 := 2;
        end;
    end;
  end;
end;

{$F+}
procedure AsynPro2UpdateAsynPro235(Arg: Pointer);
begin
  with PFields95(Arg)^ do
  begin
    with PFields90(FieldPtr)^ do
    begin
      AsynPro2ClearAsynPro22(Arg);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Exit;
      end;
      FieldValue51 := 0;
      repeat
        FieldData30(Longint(Arg));
      until AsynPro2GetAsynPro216(Arg) = 2;
    end;
  end;
end;

end.
