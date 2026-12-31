{ Async Professional UART layer. }
{$G+,A+}
unit AsynProf;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro8, AsynPro9, AsynPr11;
type
  TFields = record x: array[1..2] of Byte; v: Word end;
  TItems = array[0..32499] of Word;
  TItems2 = array[0..64999] of Byte;
  TItems3 = array[0..16249] of Longint;
  TView = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word);
    2: (Filler2: array[1..4] of Byte; FieldWord3: Word);
    3: (Filler3: array[1..6] of Byte; FieldWord4: Word);
    4: (Filler4: array[1..8] of Byte; FieldWord5: Word);
    5: (Filler5: array[1..10] of Byte; FieldWord6: Word);
    6: (Filler6: array[1..12] of Byte; FieldWord7: Word);
    7: (Filler7: array[1..22] of Byte; FieldValue: Byte);
    8: (Filler8: array[1..26] of Byte; FieldValue2: Byte);
    9: (Filler9: array[1..26] of Byte; FieldCount: Longint);
    10: (Filler10: array[1..30] of Byte; FieldCount2: Longint);
    11: (Filler11: array[1..34] of Byte; FieldCount3: Longint);
    12: (Filler12: array[1..38] of Byte; FieldCount4: Longint);
    13: (Filler13: array[1..38] of Byte; FieldWord8: Word);
    14: (Filler14: array[1..42] of Byte; FieldValue3: Byte);
    15: (Filler15: array[1..42] of Byte; FieldCount5: Longint);
    16: (Filler16: array[1..42] of Byte; FieldPtr: Pointer);
    17: (Filler17: array[1..46] of Byte; FieldCount6: Longint);
    18: (Filler18: array[1..50] of Byte; FieldCount7: Longint);
    19: (Filler19: array[1..54] of Byte; FieldCount8: Longint);
    20: (Filler20: array[1..54] of Byte; FieldWord9: Word);
    21: (Filler21: array[1..58] of Byte; FieldPtr2: Pointer);
    22: (Filler22: array[1..62] of Byte; FieldPtr3: Pointer);
    23: (Filler23: array[1..66] of Byte; FieldPtr4: Pointer);
    24: (Filler24: array[1..74] of Byte; FieldValue4: Byte);
    25: (Filler25: array[1..74] of Byte; FieldData: Shortint);
    26: (Filler26: array[1..75] of Byte; FieldValue5: Byte);
    27: (Filler27: array[1..76] of Byte; FieldValue6: Byte);
    28: (Filler28: array[1..78] of Byte; FieldValue7: Byte);
    29: (Filler29: array[1..79] of Byte; FieldValue8: Byte);
    30: (Filler30: array[1..83] of Byte; FieldValue9: Byte);
    31: (Filler31: array[1..84] of Byte; FieldValue10: Byte);
    32: (Filler32: array[1..85] of Byte; FieldValue11: Byte);
    33: (Filler33: array[1..86] of Byte; FieldValue12: Byte);
    34: (Filler34: array[1..87] of Byte; FieldValue13: Byte);
    35: (Filler35: array[1..88] of Byte; FieldValue14: Byte);
    36: (Filler36: array[1..89] of Byte; FieldValue15: Byte);
    37: (Filler37: array[1..90] of Byte; FieldValue16: Byte);
    38: (Filler38: array[1..91] of Byte; FieldValue17: Byte);
    39: (Filler39: array[1..92] of Byte; FieldValue18: Byte);
    40: (Filler40: array[1..93] of Byte; FieldValue19: Byte);
    41: (Filler41: array[1..94] of Byte; FieldValue20: Byte);
    42: (Filler42: array[1..95] of Byte; FieldValue21: Byte);
    43: (Filler43: array[1..96] of Byte; FieldValue22: Byte);
    44: (Filler44: array[1..97] of Byte; FieldValue23: Byte);
    45: (Filler45: array[1..98] of Byte; FieldValue24: Byte);
    46: (Filler46: array[1..100] of Byte; FieldValue25: Byte);
    47: (Filler47: array[1..102] of Byte; FieldValue26: Byte);
    48: (Filler48: array[1..104] of Byte; FieldValue27: Byte);
    49: (Filler49: array[1..105] of Byte; FieldValue28: Byte);
    50: (Filler50: array[1..106] of Byte; FieldValue29: Byte);
    51: (Filler51: array[1..107] of Byte; FieldValue30: Byte);
    52: (Filler52: array[1..108] of Byte; FieldValue31: Byte);
    53: (Filler53: array[1..109] of Byte; FieldPtr5: Pointer);
    54: (Filler54: array[1..113] of Byte; FieldPtr6: Pointer);
    55: (Filler55: array[1..117] of Byte; FieldPtr7: Pointer);
    56: (Filler56: array[1..121] of Byte; FieldPtr8: Pointer);
    57: (Filler57: array[1..125] of Byte; FieldValue32: Byte) end;
  PFields = ^TView;
  TItems4 = array[0..16249] of Pointer;
  TView2 = record case Byte of 0: (Filler58: array[1..2] of Byte; FieldWord2: Word);
    1: (Filler: array[1..26] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..42] of Byte; FieldValue3: Byte);
    3: (Filler3: array[1..78] of Byte; FieldValue7: Byte);
    4: (Filler4: array[1..79] of Byte; FieldValue8: Byte);
    5: (Filler5: array[1..81] of Byte; FieldValue33: Byte) end;
  PFields2 = ^TView2;
  TFields2 = record x: array[1..78] of Byte; v: Byte end;
  PFields3 = ^TFields2;
  TView3 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word);
    2: (Filler2: array[1..4] of Byte; FieldWord3: Word);
    3: (Filler3: array[1..8] of Byte; FieldWord5: Word);
    4: (Filler4: array[1..26] of Byte; FieldValue2: Byte);
    5: (Filler5: array[1..42] of Byte; FieldValue3: Byte);
    6: (Filler6: array[1..58] of Byte; FieldValue34: Byte);
    7: (Filler7: array[1..75] of Byte; FieldValue5: Byte);
    8: (Filler8: array[1..79] of Byte; FieldValue8: Byte);
    9: (Filler9: array[1..81] of Byte; FieldValue33: Byte);
    10: (Filler10: array[1..94] of Byte; FieldValue20: Byte);
    11: (Filler11: array[1..125] of Byte; FieldData2: TByteArray12);
    12: (Filler12: array[1..133] of Byte; FieldPtr9: Pointer) end;
  PFields4 = ^TView3;
  TView4 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..22] of Byte; FieldCount9: Longint);
    2: (Filler2: array[1..80] of Byte; FieldValue35: Byte);
    3: (Filler3: array[1..82] of Byte; FieldValue36: Byte);
    4: (Filler4: array[1..83] of Byte; FieldValue9: Byte);
    5: (Filler5: array[1..96] of Byte; FieldValue22: Byte);
    6: (Filler6: array[1..97] of Byte; FieldValue23: Byte);
    7: (Filler7: array[1..98] of Byte; FieldValue24: Byte) end;
  PFields5 = ^TView4;
  TView5 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..22] of Byte; FieldCount9: Longint);
    2: (Filler2: array[1..96] of Byte; FieldValue22: Byte);
    3: (Filler3: array[1..97] of Byte; FieldValue23: Byte);
    4: (Filler4: array[1..98] of Byte; FieldValue24: Byte) end;
  PFields6 = ^TView5;
  TView6 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..81] of Byte; FieldValue33: Byte) end;
  PFields7 = ^TView6;
  PByte = ^Byte;
  TView7 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..6] of Byte; FieldWord4: Word);
    2: (Filler2: array[1..12] of Byte; FieldWord7: Word);
    3: (Filler3: array[1..16] of Byte; FieldWord10: Word);
    4: (Filler4: array[1..20] of Byte; FieldWord11: Word);
    5: (Filler5: array[1..26] of Byte; FieldCount: Longint);
    6: (Filler6: array[1..34] of Byte; FieldCount3: Longint);
    7: (Filler7: array[1..34] of Byte; FieldPtr10: Pointer);
    8: (Filler8: array[1..34] of Byte; FieldWord12: Word);
    9: (Filler9: array[1..38] of Byte; FieldCount4: Longint);
    10: (Filler10: array[1..81] of Byte; FieldValue33: Byte);
    11: (Filler11: array[1..82] of Byte; FieldValue36: Byte);
    12: (Filler12: array[1..84] of Byte; FieldValue10: Byte);
    13: (Filler13: array[1..86] of Byte; FieldValue12: Byte);
    14: (Filler14: array[1..87] of Byte; FieldValue13: Byte);
    15: (Filler15: array[1..104] of Byte; FieldValue27: Byte);
    16: (Filler16: array[1..105] of Byte; FieldValue28: Byte) end;
  PFields8 = ^TView7;
  TView8 = record case Byte of 0: (Filler58: array[1..4] of Byte; FieldWord3: Word);
    1: (Filler: array[1..6] of Byte; FieldWord4: Word);
    2: (Filler2: array[1..26] of Byte; FieldCount: Longint);
    3: (Filler3: array[1..26] of Byte; FieldWord13: Word);
    4: (Filler4: array[1..34] of Byte; FieldCount3: Longint);
    5: (Filler5: array[1..34] of Byte; FieldWord12: Word);
    6: (Filler6: array[1..38] of Byte; FieldWord8: Word) end;
  PFields9 = ^TView8;
  TView9 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..8] of Byte; FieldWord5: Word);
    2: (Filler2: array[1..10] of Byte; FieldWord6: Word);
    3: (Filler3: array[1..42] of Byte; FieldCount5: Longint);
    4: (Filler4: array[1..46] of Byte; FieldCount6: Longint);
    5: (Filler5: array[1..46] of Byte; FieldPtr11: Pointer);
    6: (Filler6: array[1..46] of Byte; FieldWord14: Word);
    7: (Filler7: array[1..54] of Byte; FieldCount8: Longint);
    8: (Filler8: array[1..91] of Byte; FieldValue17: Byte) end;
  PFields10 = ^TView9;
  TFields3 = record x: array[1..90] of Byte; v: Byte end;
  PFields11 = ^TFields3;
  TFields4 = record x: array[1..6] of Byte; v: Word end;
  TView10 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..8] of Byte; FieldWord5: Word);
    2: (Filler2: array[1..10] of Byte; FieldWord6: Word);
    3: (Filler3: array[1..91] of Byte; FieldValue17: Byte) end;
  TView11 = record case Byte of 0: (FieldWord: Word) end;
  TView12 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word);
    2: (Filler2: array[1..74] of Byte; FieldData: Shortint);
    3: (Filler3: array[1..75] of Byte; FieldValue5: Byte);
    4: (Filler4: array[1..76] of Byte; FieldValue6: Byte);
    5: (Filler5: array[1..77] of Byte; FieldValue37: Byte);
    6: (Filler6: array[1..79] of Byte; FieldValue8: Byte);
    7: (Filler7: array[1..80] of Byte; FieldValue35: Byte);
    8: (Filler8: array[1..81] of Byte; FieldValue33: Byte);
    9: (Filler9: array[1..82] of Byte; FieldValue36: Byte);
    10: (Filler10: array[1..90] of Byte; FieldValue16: Byte);
    11: (Filler11: array[1..92] of Byte; FieldValue18: Byte) end;
  PFields12 = ^TView12;
  TView13 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..75] of Byte; FieldValue5: Byte);
    2: (Filler2: array[1..76] of Byte; FieldValue6: Byte);
    3: (Filler3: array[1..81] of Byte; FieldValue33: Byte);
    4: (Filler4: array[1..133] of Byte; FieldPtr9: Pointer) end;
  PFields13 = ^TView13;
  TView14 = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..80] of Byte; FieldValue35: Byte);
    2: (Filler2: array[1..82] of Byte; FieldValue36: Byte) end;
  TView15 = record case Byte of 0: (Filler58: array[1..107] of Byte; FieldValue30: Byte);
    1: (Filler: array[1..113] of Byte; FieldPtr6: Pointer);
    2: (Filler2: array[1..113] of Byte; FieldData3: TCallBack22);
    3: (Filler3: array[1..117] of Byte; FieldCount10: Longint) end;
  PFields14 = ^TView15;
  TFields5 = record x: array[1..82] of Byte; v: Byte end;
  TFields6 = record x: array[1..80] of Byte; v: Byte end;
  TView16 = record case Byte of 0: (Filler58: array[1..4] of Byte; FieldWord3: Word);
    1: (Filler: array[1..18] of Byte; FieldWord15: Word);
    2: (Filler2: array[1..20] of Byte; FieldWord11: Word);
    3: (Filler3: array[1..101] of Byte; FieldValue38: Byte);
    4: (Filler4: array[1..102] of Byte; FieldValue26: Byte);
    5: (Filler5: array[1..103] of Byte; FieldValue39: Byte);
    6: (Filler6: array[1..104] of Byte; FieldValue27: Byte) end;
  PFields15 = ^TView16;
  TView17 = record case Byte of 0: (Filler58: array[1..100] of Byte; FieldValue25: Byte);
    1: (Filler: array[1..102] of Byte; FieldValue26: Byte);
    2: (Filler2: array[1..104] of Byte; FieldValue27: Byte);
    3: (Filler3: array[1..105] of Byte; FieldValue28: Byte) end;
  TView18 = record case Byte of 0: (Filler58: array[1..4] of Byte; FieldWord3: Word);
    1: (Filler: array[1..14] of Byte; FieldWord16: Word);
    2: (Filler2: array[1..16] of Byte; FieldWord10: Word);
    3: (Filler3: array[1..84] of Byte; FieldValue10: Byte);
    4: (Filler4: array[1..85] of Byte; FieldValue11: Byte);
    5: (Filler5: array[1..86] of Byte; FieldValue12: Byte) end;
  PFields16 = ^TView18;
  TView19 = record case Byte of 0: (Filler58: array[1..84] of Byte; FieldValue10: Byte);
    1: (Filler: array[1..85] of Byte; FieldValue11: Byte);
    2: (Filler2: array[1..86] of Byte; FieldValue12: Byte) end;
  TView20 = record case Byte of 0: (Filler58: array[1..10] of Byte; FieldWord6: Word);
    1: (Filler: array[1..85] of Byte; FieldValue11: Byte);
    2: (Filler2: array[1..87] of Byte; FieldValue13: Byte);
    3: (Filler3: array[1..88] of Byte; FieldValue14: Byte) end;
  PFields17 = ^TView20;
  TView21 = record case Byte of 0: (Filler58: array[1..4] of Byte; FieldWord3: Word);
    1: (Filler: array[1..6] of Byte; FieldWord4: Word);
    2: (Filler2: array[1..8] of Byte; FieldWord5: Word);
    3: (Filler3: array[1..10] of Byte; FieldWord6: Word) end;
  TView22 = record case Byte of 0: (Filler58: array[1..6] of Byte; FieldWord4: Word);
    1: (Filler: array[1..10] of Byte; FieldWord6: Word);
    2: (Filler2: array[1..30] of Byte; FieldCount2: Longint);
    3: (Filler3: array[1..34] of Byte; FieldCount3: Longint);
    4: (Filler4: array[1..46] of Byte; FieldCount6: Longint);
    5: (Filler5: array[1..50] of Byte; FieldCount7: Longint);
    6: (Filler6: array[1..81] of Byte; FieldValue33: Byte);
    7: (Filler7: array[1..84] of Byte; FieldValue10: Byte);
    8: (Filler8: array[1..86] of Byte; FieldValue12: Byte);
    9: (Filler9: array[1..87] of Byte; FieldValue13: Byte);
    10: (Filler10: array[1..103] of Byte; FieldValue39: Byte);
    11: (Filler11: array[1..104] of Byte; FieldValue27: Byte);
    12: (Filler12: array[1..105] of Byte; FieldValue28: Byte) end;
  PFields18 = ^TView22;
  TView23 = record case Byte of 0: (Filler58: array[1..1] of Byte; FieldValue40: Byte);
    1: (Filler: array[1..2] of Byte; FieldValue41: Byte);
    2: (Filler2: array[1..3] of Byte; FieldValue42: Byte);
    3: (Filler3: array[1..4] of Byte; FieldValue43: Byte);
    4: (Filler4: array[1..5] of Byte; FieldValue44: Byte);
    5: (Filler5: array[1..6] of Byte; FieldValue45: Byte);
    6: (Filler6: array[1..8] of Byte; FieldPtr12: Pointer) end;
  TFields7 = record x: array[1..1] of Byte; v: Byte end;
  TFields8 = record x: array[1..2] of Byte; v: Byte end;
  TFields9 = record x: array[1..3] of Byte; v: Byte end;
  TFields10 = record x: array[1..4] of Byte; v: Byte end;
  TFields11 = record x: array[1..5] of Byte; v: Byte end;
  TFields12 = record x: array[1..6] of Byte; v: Byte end;
  TFields13 = record x: array[1..8] of Byte; v: Pointer end;
var
  UartDefaultsValue: Byte absolute UartDefaults;
  WritArea77Word: Word absolute WritArea77;
  AsynArea15Value: Byte absolute AsynArea15;
  AsynArea14Value: Byte absolute AsynArea14;
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  DosUArea46Ptr: Pointer absolute DosUArea46;
  FaxCArea25Ptr: Pointer absolute FaxCArea25;
  ClosArea156Ptr: Pointer absolute ClosArea156;
  FaxCArea26Ptr: Pointer absolute FaxCArea26;
  ClosArea157Ptr: Pointer absolute ClosArea157;
  FaxCArea27Ptr: Pointer absolute FaxCArea27;
  AsynArea70Ptr: Pointer absolute AsynArea70;
  AsynArea72Word: Word absolute AsynArea72;
  PortAddressesView: TItems absolute PortAddresses;
  UartControlsView: TItems absolute UartControls;
  PortIrqsView: TItems2 absolute PortIrqs;
  AsynArea5View: TItems2 absolute AsynArea5;
  PortControlsView: TItems2 absolute PortControls;
  AsynArea6View: TItems2 absolute AsynArea6;
  AsynArea6View2: TItems absolute AsynArea6;
  AsynArea7View: TItems2 absolute AsynArea7;
  PortVectorsView: TItems2 absolute PortVectors;
  ClosArea154View: TItems3 absolute ClosArea154;
  AsynArea71View: TItems2 absolute AsynArea71;
  ClosArea154View2: TItems4 absolute ClosArea154;
  AsynArea9View: TItems2 absolute AsynArea9;
  UartOffsetsView: TItems2 absolute UartOffsets;
  UartCascadeView: TItems2 absolute UartCascade;
  AsynArea62View: TItems4 absolute AsynArea62;
procedure UpdateAsynProf(var Arg; Arg2: Byte; Arg3: Longint);
procedure AsynProfUpdateAsynProf(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg: Byte; Arg2:
  Word; Arg10: Word; Arg3: Word);
procedure AsynProfUpdateAsynProf2(var Arg3);
procedure AsynProfUpdateAsynProf3(Arg: Byte; Arg2: Word; Arg10: Byte; Arg3: Byte);
procedure AsynProfUpdateAsynProf4(Arg8: Pointer; Arg: Longint; Arg2: Byte; Arg10: Byte; Arg3: Byte);
procedure AsynProfUpdateAsynProf5(Arg4: Pointer; var Arg6; var Arg8; var Arg; var Arg10; Arg3: Byte);
procedure AsynProfUpdateAsynProf6(Arg2: Pointer; Arg10: Byte; Arg3: Byte);
procedure AsynProfUpdateAsynProf7(Arg9: Pointer; var Arg2; var Arg3);
procedure AsynProfUpdateAsynProf8(Arg2: Pointer; var Arg3);
procedure AsynProfUpdateAsynProf9(Arg: Pointer; var Arg10; Arg3: Word);
procedure AsynProfUpdateAsynProf10(Arg10: Pointer; Arg3: Byte);
procedure AsynProfUpdateAsynProf11(Arg3: Pointer);
function GetAsynProf(var Arg3): Byte;
function AsynProfGetAsynProf(var Arg3): Byte;
procedure AsynProfUpdateAsynProf12(var Arg3);
procedure AsynProfUpdateAsynProf13(Arg10: Pointer; Arg3: Byte);
procedure AsynProfUpdateAsynProf14(Arg10: Pointer; Arg3: Byte);
procedure AsynProfUpdateAsynProf15(var Arg2; var Arg3);
procedure AsynProfUpdateAsynProf16(var Arg2; var Arg3);
procedure AsynProfUpdateAsynProf17(Arg10: Pointer; Arg3: Word);
function AsynProfGetAsynProf2(var Arg3): Byte;
function AsynProfGetAsynProf3(var Arg3): Byte;
procedure AsynProfUpdateAsynProf18(Arg9: Pointer; Arg: Byte; Arg2: Word; Arg10: Word; Arg3: Word);
function AsynProfGetAsynProf4(var Arg3): Byte;
procedure AsynProfUpdateAsynProf19(Arg9: Pointer; Arg: Byte; Arg2: Word; Arg10: Word; Arg3: Word);
function AsynProfGetAsynProf5(var Arg3): Byte;
procedure AsynProfUpdateAsynProf20(Arg: Pointer; Arg2: Byte; Arg10: Byte; Arg3: Byte);
procedure AsynProfUpdateAsynProf21(var Arg5; var Arg7; var Arg9; var Arg2; var Arg3);
procedure AsynProfUpdateAsynProf22(Arg2: Pointer; Arg10: Byte; Arg3: Byte);
function AsynProfGetAsynProf6(Arg3: Word): Byte;
function AsynProfGetAsynProf7(Arg3: Word): Byte;
function AsynProfGetAsynProf8(Arg10: Word; Arg3: Byte): Byte;
procedure AsynProfUpdateAsynProf23(Arg2: Word; Arg10: Byte; Arg3: Byte);
function AsynProfGetAsynProf9(Arg3: Word): Byte;
procedure AsynProfUpdateAsynProf24(Arg2: Word; var Arg3);
procedure AsynProfUpdateAsynProf25(Arg2: Word; Arg3: TByteArray12);
procedure AsynProfUpdateAsynProf26;
procedure AsynProfUpdateAsynProf27;
procedure AsynProfUpdateAsynProf28;
procedure AsynProfUpdateAsynProf29;
procedure AsynProfUpdateAsynProf30;
procedure AsynProfUpdateAsynProf31;
procedure AsynProfUpdateAsynProf32;
procedure AsynProfUpdateAsynProf33;
procedure AsynProfUpdateAsynProf34;
procedure AsynProfUpdateAsynProf35;
procedure AsynProfUpdateAsynProf36;
procedure LinkAsynProf;
implementation
{$L AsynProf.OBJ}
{$F-} procedure AsynProfUpdateAsynProf37(Arg11: Longint); forward;
{$F-} procedure AsynProfUpdateAsynProf38; forward;
{$F-} procedure AsynProfUpdateAsynProf39(Arg3: Longint; Arg11: Byte); forward;

{$F+}
procedure UpdateAsynProf(var Arg; Arg2: Byte; Arg3: Longint);
label Branch;
var
  Value: Byte;
  Temp: Byte;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Temp2: Byte;
  Temp3: TFields absolute Arg3;
  Num: Word absolute Arg3;
  Temp4: Shortint absolute Arg2;
begin
  PortResult := 0;
  Pointer(Arg) := nil;
  if (AsynPro9GetAsynPro94(Temp3.v, 10, 65521) = 0) or (AsynPro9GetAsynPro94(Num, 10, 65521) = 0) then
  begin
    PortResult := 8901;
  end
  else if GetAsynPr11(Byte(Arg), 137) = 0 then
  begin
    PortResult := 8;
  end
  else
  begin
    with PFields(Pointer(Arg))^ do
    begin
      FieldPtr := nil;
      if (GetAsynPr11(FieldValue2, Temp3.v) = 0) or (GetAsynPr11(FieldValue3, Num) = 0) then
      begin
        PortResult := 8;
      end
      else
      begin
        if (Arg2 = 2) or (Arg2 = 3) then
        begin
          if (UartDefaultsValue = 0) or (UartDefaultsValue = 2) and (GetAsynPro8 <> 0) then
          begin
            PortAddressesView[Temp4] := UartControlsView[Temp4];
            PortIrqsView[Temp4] := AsynArea5View[Temp4];
            PortControlsView[Temp4] := AsynArea6View[Temp4];
          end
          else if (UartDefaultsValue = 1) or (UartDefaultsValue = 2) and (GetAsynPro8 = 0) then
          begin
            PortAddressesView[Temp4] := AsynArea6View2[Temp4];
            PortIrqsView[Temp4] := AsynArea7View[Temp4];
            PortControlsView[Temp4] := PortVectorsView[Temp4];
          end;
        end;
        FieldWord := PortAddressesView[Temp4];
        FieldValue5 := PortControlsView[Temp4];
        FieldValue4 := Arg2;
        if (AsynProfGetAsynProf6(FieldWord) = 0) or (AsynProfGetAsynProf7(FieldWord) = 0) then
        begin
          PortResult := 8906;
        end
        else
        begin
          AsynProfUpdateAsynProf24(FieldWord, FieldValue32);
          Value := 0;
          Value2 := 1;
          while (Value = 0) and (Value2 <= 36) do
          begin
            if ClosArea154View[Value2]=0 then
            begin
              Temp := 0;
              Value3 := 1;
              while (Temp = 0) and (Value3 <= 8) do
              begin
                if AsynArea71View[Value3] = 0 then
                begin
                  Temp := 1;
                  AsynArea71View[Value3] := 1;
                  FieldValue8 := Value3;
                end
                else
                begin
                  Inc(Value3);
                end;
              end;
              if Temp = 0 then
              begin
                PortResult := 2900;
                goto Branch;
              end;
              FieldValue7 := Value2;
              ClosArea154View[Value2] := Longint(Arg);
              Value := 1;
            end
            else
            begin
              Inc(Value2);
            end;
          end;
          if Value = 0 then
          begin
            PortResult := 2900;
          end
          else
          begin
            FieldValue10 := 0;
            FieldValue11 := 0;
            FieldValue12 := 0;
            FieldValue13 := AsynArea57;
            FieldValue14 := AsynArea58;
            FieldValue27 := 0;
            FieldValue26 := 0;
            FieldValue28 := 0;
            FieldValue25 := 0;
            FieldValue19 := 1;
            FieldWord3 := Temp3.v;
            FieldWord5 := Num;
            FieldWord4 := 0;
            FieldCount2 := FieldCount;
            FieldCount3 := FieldCount;
            FieldCount4 := FieldCount;
            Inc(FieldWord8, FieldWord3);
            FieldWord6 := 0;
            FieldCount6 := FieldCount5;
            FieldCount7 := FieldCount5;
            FieldCount8 := FieldCount5;
            Inc(FieldWord9, FieldWord5);
            FieldValue20 := 0;
            FieldPtr2 := nil;
            FieldPtr3 := nil;
            FieldPtr4 := nil;
            FieldWord2 := WritArea77Word;
            FieldValue15 := 0;
            FieldValue16 := 1;
            FieldValue17 := 1;
            FieldValue18 := 0;
            FieldWord7 := 0;
            FieldPtr5 := @AsynProfUpdateAsynProf2;
            FieldPtr6 := @UpdateAsynPro8;
            FieldPtr7 := nil;
            FieldPtr8 := @AsynPro8GetAsynPro88;
            FieldValue30 := 0;
            FieldValue31 := 0;
            FieldValue29 := 0;
            if AsynProfGetAsynProf8(FieldWord, 0) = 1 then
            begin
              FieldValue21 := 1;
            end
            else
            begin
              FieldValue21 := 0;
            end;
            AsynProfUpdateAsynProf5(Pointer(Arg), FieldValue, FieldValue22, FieldValue23, FieldValue24, 1);
            FieldValue9 := 0;
            AsynProfUpdateAsynProf7(Pointer(Arg), Value4, Temp2);
            FieldValue6 := PortIrqsView[FieldData];
            AsynProfUpdateAsynProf14(Pointer(Arg), 0);
            AsynProfUpdateAsynProf13(Pointer(Arg), 1);
            Exit;
          end;
        end;
      end;
      Branch:
      UpdateAsynPr11(FieldValue2, Temp3.v);
      UpdateAsynPr11(FieldValue3, Num);
    end;
    UpdateAsynPr11(Byte(Arg), 137);
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg: Byte; Arg2:
  Word; Arg10: Word; Arg3: Word);
var
  Value: Byte;
  Temp: TByteArray1;
  Total: Longint absolute Arg10;
  Total2: Longint absolute Arg7;
begin
  UpdateAsynProf(Byte(Arg4), Arg5, Total);
  if PortResult = 0 then
  begin
    with PFields2(Pointer(Arg4))^ do
    begin
      AsynProfUpdateAsynProf4(Pointer(Arg4), Total2, Arg8, Arg9, Arg);
      if PortResult <> 0 then
      begin
        AsynProfUpdateAsynProf14(Pointer(Arg4), 1);
        ClosArea154View2[FieldValue7] := nil;
        AsynArea71View[FieldValue8] := 0;
        UpdateAsynPr11(Byte(Arg4), 137);
        UpdateAsynPr11(FieldValue2, Arg2);
        UpdateAsynPr11(FieldValue3, Arg10);
      end
      else
      begin
        Value := FlagIsSet(FieldWord2, 4096);                         { Test the selected bits. }
        if Value <> 0 then
        begin
          FieldWord2 := Arg3 or 4096;
        end
        else
        begin
          FieldWord2 := Arg3;
        end;
        Value := FlagIsSet(FieldWord2, 64);
        if Value <> 0 then
        begin
          FieldValue33 := FieldValue33 or 3;
        end;
        AsynProfUpdateAsynProf6(Pointer(Arg4), Value, Value);
      end;
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf2(var Arg3);
var
  Value: Byte;
  Value3: TByteArray3;
  Num2: Word absolute Value3;
begin
  PortResult := 0;
  if Longint(Arg3)=0 then
  begin
    Exit;
  end;
  Num2 := PFields3(Pointer(Arg3))^.v;
  with PFields4(Pointer(Arg3))^ do
  begin
    AsynProfUpdateAsynProf14(Pointer(Arg3), 0);
    if FlagIsSet(FieldWord2, 16) <> 0 then                            { Test the selected bits. }
    begin
      AsynProfUpdateAsynProf25(FieldWord, FieldData2);
    end
    else
    begin
      SetIntVec(FieldValue5, FieldPtr9);
      FieldValue33 := FieldValue33 and 247;
      Port[FieldWord + 4] := FieldValue33;
    end;
    if FlagIsSet(FieldWord2, 32) <> 0 then                            { Test the selected bits. }
    begin
      Port[FieldWord + 4] := 0;
    end;
    inline($EB/$00);
    Value := Port[FieldWord + 5];
    inline($EB/$00);
    Value := Port[FieldWord + 6];
    inline($EB/$00);
    Value := Port[FieldWord];
    inline($EB/$00);
    Value := Port[FieldWord + 2];                                     { Access the hardware port. }
    UpdateAsynPr11(FieldValue2, FieldWord3);
    UpdateAsynPr11(FieldValue3, FieldWord5);
    if FieldValue20 <> 0 then
    begin
      UpdateAsynPr11(FieldValue34, FieldWord3);
    end;
    AsynArea71View[FieldValue8] := 0;
  end;
  UpdateAsynPr11(Byte(Arg3), 137);
  Pointer(Arg3) := nil;
  ClosArea154View2[Num2] := nil;
end;

{$F+}
procedure AsynProfUpdateAsynProf3(Arg: Byte; Arg2: Word; Arg10: Byte; Arg3: Byte);
var
  Temp5: Shortint absolute Arg;
begin
  PortResult := 0;
  if Arg2 <> 0 then
  begin
    PortAddressesView[Temp5] := Arg2;
  end;
  if Arg10 <> 0 then
  begin
    PortIrqsView[Temp5] := Arg10;
    if Arg3 = 0 then
    begin
      if Arg10 < 8 then
      begin
        PortControlsView[Temp5] := Arg10 + 8;
      end
      else
      begin
        PortControlsView[Temp5] := Arg10 + 104;
      end;
    end;
  end;
  if Arg3 <> 0 then
  begin
    PortControlsView[Temp5] := Arg3;
    if Arg10 = 0 then
    begin
      if Arg3 <= 15 then
      begin
        PortIrqsView[Temp5] := Arg3 - 8;
      end
      else
      begin
        PortIrqsView[Temp5] := Arg3 - 104;
      end;
    end;
  end;
  if (Arg = 2) or (Arg = 3) then
  begin
    UartDefaultsValue := 3;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf4(Arg8: Pointer; Arg: Longint; Arg2: Byte; Arg10: Byte; Arg3: Byte);
var
  Value: Byte;
  Temp: Byte;
  Value2: Byte;
  Value3: TByteArray1;
  Num3: Word absolute Temp;
  Temp4: Shortint absolute Arg2;
  Temp6: Shortint absolute Arg10;
  Temp7: Shortint absolute Arg3;
begin
  PortResult := 0;
  with PFields5(Arg8)^ do
  begin
    if Arg<>0 then
    begin
      if (Arg<110) or (Arg>115200) then
      begin
        AsynProfUpdateAsynProf17(Arg8, 18903);
        Exit;
      end;
      Num3 := Word(115200 div Arg);
      IntOff;
      Port[FieldWord + 3] := 128;                                     { Access the hardware port. }
      inline($EB/$00);
      Port[FieldWord + 0] := Temp;
      inline($EB/$00);
      Port[FieldWord + 1] := Value;
      inline($EB/$00);
      Port[FieldWord + 3] := FieldValue9;
      IntOn;
      FieldCount9 := Arg;
    end;
    FieldValue9 := 0;
    FieldValue9 := AsynArea9View[Temp4] or UartOffsetsView[Temp6] or
UartCascadeView[Temp7];
    Port[FieldWord + 3] := FieldValue9;                               { Access the hardware port. }
    FieldValue22 := Arg2;
    FieldValue23 := Arg10;
    FieldValue24 := Arg3;
    if Arg<>0 then
    begin
      FieldValue36 := Port[FieldWord + 5];
      inline($EB/$00);
      FieldValue35 := Port[FieldWord + 6];
      inline($EB/$00);
      Value2 := Port[FieldWord];                                      { Access the hardware port. }
      inline($EB/$00);
      Value2 := Port[FieldWord + 2];
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf5(Arg4: Pointer; var Arg6; var Arg8; var Arg; var Arg10; Arg3: Byte);
var
  Temp: Word;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Temp2: Boolean;
  Num4: Word;
  Num5: Word;
  Num6: Word;
  Value5: Byte absolute Temp2;
begin
  PortResult := 0;
  with PFields6(Arg4)^ do
  begin
    if Arg3 = 0 then
    begin
      Longint(Arg6) := FieldCount9;
      Byte(Arg8) := FieldValue22;
      Byte(Arg) := FieldValue23;
      Byte(Arg10) := FieldValue24;
    end
    else
    begin
      IntOff;
      Num6 := 1;
      repeat
        Value4 := Port[FieldWord + 5];                                { Access the hardware port. }
        Temp2 := Value4 and 64 = 64;
        if Value5 = 0 then
        begin
          Num6 := Num6 + 2;
          Num6 := Num6 - 1;
          Temp2 := Num6 > 30000;
        end;
      until Value5 <> 0;
      Value2 := Port[FieldWord + 3];
      inline($EB/$00);
      Port[FieldWord + 3] := 128;                                     { Access the hardware port. }
      Num4 := Port[FieldWord + 0];
      inline($EB/$00);
      Num5 := Port[FieldWord + 1];
      inline($EB/$00);
      Port[FieldWord + 3] := Value2;
      IntOn;
      Temp := Num5 shl 8 + Num4;
      if Temp <> 0 then
      begin
        Longint(Arg6) := 115200 div Longint(Temp);
      end
      else
      begin
        Longint(Arg6) := 115200;
      end;
      Byte(Arg) := Value2 and 3 + 5;
      if Value2 and 4 = 4 then
      begin
        Byte(Arg10) := 2;
      end
      else
      begin
        Byte(Arg10) := 1;
      end;
      Value3 := Value2 shr 3 and 7;
      case Value3 of
        0, 2, 4, 6:
          begin
            Byte(Arg8) := 0;
          end;
        1:
          begin
            Byte(Arg8) := 1;
          end;
        3:
          begin
            Byte(Arg8) := 2;
          end;
        5:
          begin
            Byte(Arg8) := 3;
          end;
        7:
          begin
            Byte(Arg8) := 4;
          end;
      end;
      FieldCount9 := Longint(Arg6);
      FieldValue22 := Byte(Arg8);
      FieldValue23 := Byte(Arg);
      FieldValue24 := Byte(Arg10);
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf6(Arg2: Pointer; Arg10: Byte; Arg3: Byte);
begin
  PortResult := 0;
  with PFields7(Arg2)^ do
  begin
    FieldValue33 := 8;
    if Arg10 <> 0 then
    begin
      FieldValue33 := FieldValue33 or 1;
    end;
    if Arg3 <> 0 then
    begin
      FieldValue33 := FieldValue33 or 2;
    end;
    Port[FieldWord + 4] := FieldValue33;                              { Access the hardware port. }
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf7(Arg9: Pointer; var Arg2; var Arg3);
var
  Value: Byte;
  Temp: TByteArray1;
begin
  PortResult := 0;
  with PFields7(Arg9)^ do
  begin
    Value := Port[FieldWord + 4];                                     { Access the hardware port. }
    if Value and 1 = 1 then
    begin
      Byte(Arg2) := 1;
    end
    else
    begin
      Byte(Arg2) := 0;
    end;
    if Value and 2 = 2 then
    begin
      Byte(Arg3) := 1;
    end
    else
    begin
      Byte(Arg3) := 0;
    end;
    FieldValue33 := Value;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf8(Arg2: Pointer; var Arg3);
var
  Value: Byte;
  Temp: TByteArray1;
begin
  PortResult := 0;
  Value := 0;
  with PFields8(Arg2)^ do
  begin
    if FieldWord4 <= 0 then
    begin
      Byte(Arg3) := 255;
      AsynProfUpdateAsynProf17(Arg2, 12922);
      PortResult := 2922;
    end
    else
    begin
      Byte(Arg3) := PByte(FieldPtr10)^;
      Inc(FieldWord12);
      if FieldCount3=FieldCount4 then
      begin
        FieldCount3 := FieldCount;
      end;
      Dec(FieldWord4);
      Value := FieldValue36;
      if Value and 2 = 2 then
      begin
        PortResult := 2901;
      end
      else if Value and 4 = 4 then
      begin
        PortResult := 2902;
      end
      else if Value and 8 = 8 then
      begin
        PortResult := 2903;
      end
      else
      begin
        PortResult := 0;
      end;
      if PortResult <> 0 then
      begin
        FieldValue36 := FieldValue36 and 241;
      end;
      if (PortResult = 0) and (FieldWord7 > 0) then
      begin
        PortResult := 2921;
        FieldWord7 := 0;
      end;
      if PortResult <> 0 then
      begin
        AsynProfUpdateAsynProf17(Arg2, PortResult + 10000);
      end;
      if (FieldValue27 <> 0) and (FieldValue28 <> 0) and (FieldWord4 < FieldWord11) then
      begin
        FieldValue33 := FieldValue33 xor FieldValue27;
        Port[FieldWord + 4] := FieldValue33;                          { Access the hardware port. }
        FieldValue28 := 0;
      end;
      if (FieldValue10 <> 0) and (FieldValue12 <> 0) and (FieldWord4 < FieldWord10) then
      begin
        FieldValue12 := 0;
        AsynProfUpdateAsynProf39(Longint(Arg2), FieldValue13);
      end;
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf9(Arg: Pointer; var Arg10; Arg3: Word);
var
  Value3: Longint;
  Num4: Longint;
  Num2: Word absolute Value3;
  Num7: Word absolute Num4;
  Addr: Pointer absolute Value3;
begin
  PortResult := 0;
  with PFields9(Arg)^ do
  begin
    if FieldWord4 < Arg3 then
    begin
      Byte(Arg10) := 255;
      AsynProfUpdateAsynProf17(Arg, 12922);
      PortResult := 2922;
    end
    else if Arg3 > FieldWord3 then
    begin
      AsynProfUpdateAsynProf17(Arg, 18904);
      Exit;
    end
    else
    begin
      Dec(Arg3);
      Num4 := FieldWord12;
      Inc(Num4, Arg3);
      if (Num4<65521) and (FieldWord8>Num4) then
      begin
        Num4 := Arg3;
        Value3 := FieldCount3;
      end
      else
      begin
        Dec(Num4, FieldWord3 + FieldWord13);
        Value3 := FieldCount;
      end;
      Inc(Num2, Num7);
      Byte(Arg10) := PByte(Addr)^;
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf10(Arg10: Pointer; Arg3: Byte);
begin
  PortResult := 0;
  with PFields10(Arg10)^ do
  begin
    if FieldValue17 <> 0 then
    begin
      if FieldWord6 < FieldWord5 then
      begin
        IntOff;
        PByte(FieldPtr11)^ := Arg3;
        Inc(FieldWord6);
        Inc(FieldWord14);
        if FieldCount6=FieldCount8 then
        begin
          FieldCount6 := FieldCount5;
        end;
        AsynProfUpdateAsynProf11(Arg10);
        IntOn;
      end
      else
      begin
        AsynProfUpdateAsynProf17(Arg10, 12921);
        Exit;
      end;
    end
    else if Port[FieldWord + 5] and 32 = 32 then
    begin
      Port[FieldWord] := Arg3;                                        { Access the hardware port. }
    end
    else
    begin
      AsynProfUpdateAsynProf17(Arg10, 12921);
      inline($EB/$00);
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf11(Arg3: Pointer);
var
  Value3: TByteArray4;
begin
  if PFields11(Arg3)^.v <> 0 then
  begin
    AsynProfUpdateAsynProf37(Longint(Arg3));
  end;
end;

{$F+}
function GetAsynProf(var Arg3): Byte;
var
  Temp2: TByteArray5;
begin
  GetAsynProf := Ord(TFields4(Arg3).v > 0);
end;

{$F+}
function AsynProfGetAsynProf(var Arg3): Byte;
var
  Temp: TByteArray1;
begin
  with TView10(Arg3) do
  begin
    if FieldValue17 <> 0 then
    begin
      AsynProfGetAsynProf := Ord(FieldWord5 > FieldWord6);
    end
    else
    begin
      { Access the hardware port. }
      AsynProfGetAsynProf := Ord(Port[FieldWord + 5] and 32 = 32);
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf12(var Arg3);
var
  Value: Byte;
  Temp: Byte;
begin
  with TView11(Arg3) do
  begin
    PortResult := 0;
    Value := Port[FieldWord + 3];                                     { Access the hardware port. }
    IntOff;
    repeat
      Temp := Port[FieldWord + 5];
    until Temp and 32 = 32;
    Port[FieldWord] := 0;
    repeat
      Temp := Port[FieldWord + 5];
    until Temp and 32 = 32;
    Port[FieldWord + 3] := Value or 64;
    inline($EB/$00);
    repeat
      Temp := Port[FieldWord + 5];                                    { Access the hardware port. }
    until Temp and 64 = 64;
    Port[FieldWord + 3] := Value;
  end;
  IntOn;
end;

{$F+}
procedure AsynProfUpdateAsynProf13(Arg10: Pointer; Arg3: Byte);
var
  Value: Byte;
  Temp: Byte;
  Value2: Byte;
  Temp2: TByteArray3;
  Num4: Word;
  Num8: Word absolute Temp2;
begin
  with PFields12(Arg10)^ do
  begin
    IntOff;
    FieldValue37 := 13;
    Port[FieldWord + 1] := 0;                                         { Access the hardware port. }
    inline($EB/$00);
    Port[FieldWord + 1] := FieldValue37;
    FieldValue36 := Port[FieldWord + 5];
    inline($EB/$00);
    FieldValue35 := Port[FieldWord + 6];
    inline($EB/$00);
    Num4 := Port[FieldWord];
    inline($EB/$00);
    Num4 := Port[FieldWord + 2];
    FieldValue6 := PortIrqsView[FieldData];
    case FieldValue6 of
      0..7:
        begin
          Value2 := 1 shl FieldValue6;
          Num8 := 33;
          FieldWord2 := FieldWord2 and 61439;
        end;
      8..15:
        begin
          Value2 := 1 shl (FieldValue6 - 8);
          Num8 := 161;
          FieldWord2 := FieldWord2 or 4096;
        end;
    end;
    if Arg3 <> 0 then
    begin
      SetIntVec(FieldValue5, AsynArea62View[FieldValue8]);            { Set the interrupt vector. }
    end;
    Value := Port[Num8];
    Temp := not Value2;
    Port[Num8] := Value and Temp;
    if FieldValue6 > 7 then
    begin
      asm
        in al,$21
        mov byte ptr Temp,al
      end;
      inline($EB/$00);
      asm
        mov al,byte ptr Temp
        and al,$FB
        out $21,al
      end;
    end;
    FieldValue33 := Port[FieldWord + 4];                              { Access the hardware port. }
    FieldValue33 := FieldValue33 or 8;
    Port[FieldWord + 4] := FieldValue33;
    FieldValue16 := 1;
    FieldValue18 := 0;
  end;
  IntOn;
end;

{$F+}
procedure AsynProfUpdateAsynProf14(Arg10: Pointer; Arg3: Byte);
var
  Value: Byte;
  Temp: Byte;
  Value3: Word;
  Value4: Byte;
  Temp2: TByteArray1;
begin
  with PFields13(Arg10)^ do
  begin
    IntOff;
    FieldValue33 := FieldValue33 and 247;
    Port[FieldWord + 4] := FieldValue33;                              { Access the hardware port. }
    inline($EB/$00);
    Port[FieldWord + 1] := 0;
    inline($EB/$00);
    Value4 := Port[FieldWord + 5];
    inline($EB/$00);
    Value4 := Port[FieldWord + 6];
    inline($EB/$00);
    Value4 := Port[FieldWord];
    inline($EB/$00);
    Value4 := Port[FieldWord + 2];                                    { Access the hardware port. }
    case FieldValue6 of
      0..7:
        begin
          Value := 1 shl FieldValue6;
          Value3 := 33;
        end;
      8..15:
        begin
          Value := 1 shl (FieldValue6 - 8);
          Value3 := 161;
        end;
    end;
    Temp := Port[Value3];                                             { Access the hardware port. }
    inline($EB/$00);
    Port[Value3] := Temp or Value;
    if Arg3 <> 0 then
    begin
      SetIntVec(FieldValue5, FieldPtr9);
    end;
  end;
  IntOn;
end;

{$F+}
procedure AsynProfUpdateAsynProf15(var Arg2; var Arg3);
begin
  AsynProfUpdateAsynProf24(Word(Arg2), Byte(Arg3));
end;

{$F+}
procedure AsynProfUpdateAsynProf16(var Arg2; var Arg3);
var
  Value: Byte;
  Temp: TByteArray1;
begin
  with TView14(Arg2) do
  begin
    AsynProfUpdateAsynProf25(FieldWord, TByteArray12(Arg3));
    FieldValue36 := Port[FieldWord + 5];                              { Access the hardware port. }
    inline($EB/$00);
    FieldValue35 := Port[FieldWord + 6];
    Value := Port[FieldWord];
    inline($EB/$00);
    Value := Port[FieldWord + 2];
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf17(Arg10: Pointer; Arg3: Word);
var
  Value6: Byte absolute Arg3;
begin
  PortResult := Arg3;
  with PFields14(Arg10)^ do
  begin
    if @UpdateAsynPro8<>FieldPtr6 then
    begin
      FieldData3(FieldCount10, Value6);
    end;
    if FieldValue30 <> 0 then
    begin
      PortResult := PortResult mod 10000;
    end;
  end;
end;

{$F+}
function AsynProfGetAsynProf2(var Arg3): Byte;
var
  Temp2: TByteArray5;
begin
  TFields5(Arg3).v := Port[Word(Arg3) + 5];                           { Access the hardware port. }
  AsynProfGetAsynProf2 := TFields5(Arg3).v;
end;

{$F+}
function AsynProfGetAsynProf3(var Arg3): Byte;
var
  Temp: TByteArray1;
begin
  AsynProfGetAsynProf3 := TFields6(Arg3).v;
end;

{$F+}
procedure AsynProfUpdateAsynProf18(Arg9: Pointer; Arg: Byte; Arg2: Word; Arg10: Word; Arg3: Word);
begin
  PortResult := 0;
  with PFields15(Arg9)^ do
  begin
    if Arg <> 0 then
    begin
      if Arg3 = 0 then
      begin
        AsynProfUpdateAsynProf17(Arg9, 18904);
        Exit;
      end;
      if (Arg3 and 3 <> 0) and ((AsynPro9GetAsynPro94(Arg2, 10, FieldWord3) = 0) or (AsynPro9GetAsynPro94(Arg10, 10,
  Arg2) = 0)) then
      begin
        AsynProfUpdateAsynProf17(Arg9, 18901);
        Exit;
      end;
      FieldValue38 := 0;
      FieldValue26 := 0;
      if FlagIsSet(Arg3, 4) <> 0 then                                 { Test the selected bits. }
      begin
        FieldValue26 := 32;
        FieldValue38 := FieldValue38 or 32;
        if FlagIsSet(Arg3, 64) <> 0 then
        begin
          FieldValue38 := FieldValue38 and 223;
        end;
      end;
      if FlagIsSet(Arg3, 8) <> 0 then
      begin
        FieldValue26 := FieldValue26 or 16;
        FieldValue38 := FieldValue38 or 16;
        if FlagIsSet(Arg3, 128) <> 0 then                             { Test the selected bits. }
        begin
          FieldValue38 := FieldValue38 and 239;
        end;
      end;
      FieldValue39 := 0;
      FieldValue27 := 0;
      if FlagIsSet(Arg3, 1) <> 0 then
      begin
        FieldValue27 := 1;
        FieldValue39 := 1;
        if FlagIsSet(Arg3, 16) <> 0 then                              { Test the selected bits. }
        begin
          FieldValue39 := FieldValue39 and 254;
        end;
      end;
      if FlagIsSet(Arg3, 2) <> 0 then
      begin
        FieldValue27 := FieldValue27 or 2;
        FieldValue39 := FieldValue39 or 2;
        if FlagIsSet(Arg3, 32) <> 0 then
        begin
          FieldValue39 := FieldValue39 and 253;
        end;
      end;
      FieldWord15 := Arg2;
      FieldWord11 := Arg10;
    end
    else
    begin
      FieldValue27 := 0;
      FieldValue26 := 0;
    end;
  end;
end;

{$F+}
function AsynProfGetAsynProf4(var Arg3): Byte;
var
  Temp: Byte;
begin
  with TView17(Arg3) do
  begin
    if (FieldValue27 = 0) and (FieldValue26 = 0) then
    begin
      Temp := 0;
    end
    else if (FieldValue28 <> 0) and (FieldValue25 = 1) then
    begin
      Temp := 4;
    end
    else if FieldValue25 = 1 then
    begin
      Temp := 2;
    end
    else if FieldValue28 <> 0 then
    begin
      Temp := 3;
    end
    else
    begin
      Temp := 1;
    end;
  end;
  AsynProfGetAsynProf4 := Temp;
end;

{$F+}
procedure AsynProfUpdateAsynProf19(Arg9: Pointer; Arg: Byte; Arg2: Word; Arg10: Word; Arg3: Word);
var
  Value6: Byte absolute Arg3;
begin
  PortResult := 0;
  with PFields16(Arg9)^ do
  begin
    if Arg <> 0 then
    begin
      { Test the selected bits. }
      if (FlagIsSet(Arg3, 1) <> 0) and ((AsynPro9GetAsynPro94(Arg2, 10, FieldWord3) = 0) or (AsynPro9GetAsynPro94(Arg10,
  10, Arg2) = 0)) then
      begin
        AsynProfUpdateAsynProf17(Arg9, 18901);
        Exit;
      end;
      FieldValue10 := Value6;
      FieldWord16 := Arg2;
      FieldWord10 := Arg10;
      FieldValue11 := 0;
      FieldValue12 := 0;
    end
    else
    begin
      FieldValue10 := 0;
    end;
  end;
end;

{$F+}
function AsynProfGetAsynProf5(var Arg3): Byte;
var
  Temp: Byte;
begin
  with TView19(Arg3) do
  begin
    if FieldValue10 = 0 then
    begin
      Temp := 0;
    end
    else if (FieldValue12 <> 0) and (FieldValue11 <> 0) then
    begin
      Temp := 4;
    end
    else if FieldValue12 <> 0 then
    begin
      Temp := 3;
    end
    else if FieldValue11 <> 0 then
    begin
      Temp := 2;
    end
    else
    begin
      Temp := 1;
    end;
  end;
  AsynProfGetAsynProf5 := Temp;
end;

{$F+}
procedure AsynProfUpdateAsynProf20(Arg: Pointer; Arg2: Byte; Arg10: Byte; Arg3: Byte);
begin
  with PFields17(Arg)^ do
  begin
    if (Arg3 <> 0) and (FieldValue11 <> 0) then
    begin
      FieldValue11 := 0;
      if FieldWord6 > 0 then
      begin
        AsynProfUpdateAsynProf11(Arg);
      end;
    end;
    if Arg2 <> Arg10 then
    begin
      FieldValue13 := Arg2;
      FieldValue14 := Arg10;
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf21(var Arg5; var Arg7; var Arg9; var Arg2; var Arg3);
begin
  with TView21(Arg5) do
  begin
    Word(Arg7) := FieldWord3 - FieldWord4;
    Word(Arg9) := FieldWord5 - FieldWord6;
    Word(Arg2) := FieldWord4;
    Word(Arg3) := FieldWord6;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf22(Arg2: Pointer; Arg10: Byte; Arg3: Byte);
begin
  with PFields18(Arg2)^ do
  begin
    if Arg10 <> 0 then
    begin
      IntOff;
      FieldCount3 := FieldCount2;
      FieldWord4 := 0;
      IntOn;
      if FieldValue28 <> 0 then
      begin
        FieldValue28 := 0;
        if FlagIsSet(FieldValue27, 1) <> 0 then                       { Test the selected bits. }
        begin
          AsynProfUpdateAsynProf6(Arg2, FlagIsSet(FieldValue39, 1), Ord(FieldValue33 and 2 = 2));
        end;
        if FlagIsSet(FieldValue27, 2) <> 0 then
        begin
          AsynProfUpdateAsynProf6(Arg2, Ord(FieldValue33 and 1 = 1), FlagIsSet(FieldValue39, 2));
        end;
      end;
      if (FieldValue10 <> 0) and (FieldValue12 <> 0) then
      begin
        FieldValue12 := 0;
        AsynProfUpdateAsynProf10(Arg2, FieldValue13);
      end;
    end;
    if Arg3 <> 0 then
    begin
      IntOff;
      FieldCount7 := FieldCount6;
      FieldWord6 := 0;
      IntOn;
    end;
  end;
end;

{$F+}
function AsynProfGetAsynProf6(Arg3: Word): Byte;
var
  Temp: Byte;
  Value2: Byte;
  Value3: Byte;
begin
  Temp := Port[Arg3 + 1] and 240;                                     { Access the hardware port. }
  inline($EB/$00);
  Value2 := Port[Arg3 + 2] and 48;
  inline($EB/$00);
  Value3 := Port[Arg3 + 4] and 224;
  if (Temp = 0) and (Value2 = 0) and (Value3 = 0) then
  begin
    AsynProfGetAsynProf6 := 1;
  end
  else
  begin
    AsynProfGetAsynProf6 := 0;
  end;
end;

{$F+}
function AsynProfGetAsynProf7(Arg3: Word): Byte;
var
  Temp: Byte;
begin
  Temp := Port[Arg3 + 1];                                             { Access the hardware port. }
  inline($EB/$00);
  Port[Arg3 + 1] := 0;
  inline($EB/$00);
  if Port[Arg3 + 1] = 0 then
  begin
    AsynProfGetAsynProf7 := 1;
  end
  else
  begin
    AsynProfGetAsynProf7 := 0;
  end;
  Port[Arg3 + 1] := Temp;                                             { Access the hardware port. }
end;

{$F+}
function AsynProfGetAsynProf8(Arg10: Word; Arg3: Byte): Byte;
var
  Temp: Byte;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Temp2: TByteArray1;
begin
  if (Arg3 <> 0) and ((AsynProfGetAsynProf6(Arg10) = 0) or (AsynProfGetAsynProf7(Arg10) = 0)) then
  begin
    AsynProfGetAsynProf8 := 0;
  end
  else
  begin
    Value4 := Port[Arg10 + 7];                                        { Access the hardware port. }
    inline($EB/$00);
    Port[Arg10 + 7] := AsynArea15Value;
    inline($EB/$00);
    Value2 := Port[Arg10 + 7];
    if Value2 <> AsynArea15Value then
    begin
      AsynProfGetAsynProf8 := 1;
      Exit;
    end
    else
    begin
      Port[Arg10 + 7] := Value4;                                      { Access the hardware port. }
      inline($EB/$00);
    end;
    Value3 := Port[Arg10 + 2];
    Port[Arg10 + 2] := AsynArea13;
    inline($EB/$00);
    Temp := Port[Arg10 + 2];
    if Value3 and 192 <> 192 then
    begin
      Port[Arg10 + 2] := AsynArea12;
      inline($EB/$00);
      Port[Arg10 + 2] := AsynArea14Value;                             { Access the hardware port. }
    end;
    Temp := Temp shr 6;
    case Temp of
      0:
        begin
          AsynProfGetAsynProf8 := 2;
        end;
      2:
        begin
          AsynProfGetAsynProf8 := 3;
        end;
      3:
        begin
          AsynProfGetAsynProf8 := 4;
        end;
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf23(Arg2: Word; Arg10: Byte; Arg3: Byte);
var
  Value: Byte;
  Temp: TByteArray1;
begin
  if Arg10 <> 0 then
  begin
    if Arg3 < 4 then
    begin
      Value := 1;
    end
    else if Arg3 < 8 then
    begin
      Value := 65;
    end
    else if Arg3 < 14 then
    begin
      Value := 129;
    end
    else
    begin
      Value := 193;
    end;
    Port[Arg2 + 2] := AsynArea12;                                     { Access the hardware port. }
    inline($EB/$00);
    Port[Arg2 + 2] := Value;
  end
  else
  begin
    Port[Arg2 + 2] := AsynArea12;
    inline($EB/$00);
    Port[Arg2 + 2] := AsynArea14Value;
  end;
end;

{$F+}
function AsynProfGetAsynProf9(Arg3: Word): Byte;
var
  Temp: Byte;
begin
  Temp := Port[Arg3 + 2];                                             { Access the hardware port. }
  if Temp and 192 = 192 then
  begin
    AsynProfGetAsynProf9 := 1;
  end
  else
  begin
    AsynProfGetAsynProf9 := 0;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf24(Arg2: Word; var Arg3);
var
  Value: Byte;
  Temp: TByteArray1;
  Temp8: Shortint absolute Value;
begin
  with TView23(Arg3) do
  begin
    FieldValue40 := Port[Arg2 + 1];                                   { Access the hardware port. }
    inline($EB/$00);
    FieldValue41 := Port[Arg2 + 4];
    inline($EB/$00);
    FieldValue42 := Port[Arg2 + 3];
    inline($EB/$00);
    IntOff;
    Port[Arg2 + 3] := FieldValue42 or 128;
    inline($EB/$00);
    FieldValue43 := Port[Arg2 + 0];
    inline($EB/$00);
    FieldValue44 := Port[Arg2 + 1];                                   { Access the hardware port. }
    inline($EB/$00);
    Port[Arg2 + 3] := FieldValue42;
    IntOn;
    if AsynProfGetAsynProf8(Arg2, 0) = 4 then
    begin
      FieldValue45 := Port[Arg2 + 2];
    end;
    for Value := 0 to 7 do
    begin
      if PortAddressesView[Temp8] = Arg2 then
      begin
        GetIntVec(PortControlsView[Temp8], FieldPtr12);                  { Save the interrupt vector. }
        Break;
      end;
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf25(Arg2: Word; Arg3: TByteArray12);
var
  Value7: Byte;
  Temp9: TByteArray1;
  vDh: Shortint absolute Value7;
  Temp10: TFields7 absolute Arg3;
  Temp11: TFields8 absolute Arg3;
  Temp12: TFields9 absolute Arg3;
  Temp13: TFields10 absolute Arg3;
  Temp14: TFields11 absolute Arg3;
  Temp15: TFields12 absolute Arg3;
  Temp16: TFields13 absolute Arg3;
begin
  Port[Arg2 + 1] := Temp10.v;                                         { Access the hardware port. }
  inline($EB/$00);
  Port[Arg2 + 4] := Temp11.v;
  inline($EB/$00);
  IntOff;
  Port[Arg2 + 3] := Temp12.v or 128;
  inline($EB/$00);
  Port[Arg2 + 0] := Temp13.v;
  inline($EB/$00);
  Port[Arg2 + 1] := Temp14.v;
  inline($EB/$00);
  Port[Arg2 + 3] := Temp12.v;                                         { Access the hardware port. }
  inline($EB/$00);
  IntOn;
  if AsynProfGetAsynProf8(Arg2, 0) = 4 then
  begin
    if Temp15.v and 192 <> 192 then
    begin
      AsynProfUpdateAsynProf23(Arg2, 0, 0);
    end
    else
    begin
      AsynProfUpdateAsynProf23(Arg2, 1, 8);
    end;
  end;
  for Value7 := 0 to 7 do
  begin
    if PortAddressesView[vDh] = Arg2 then
    begin
      SetIntVec(PortControlsView[vDh], Temp16.v);                        { Set the interrupt vector. }
    end;
  end;
end;

{$F+}
procedure AsynProfUpdateAsynProf26;
begin
  ExitAddress := AsynArea62;
end;

{$F+}
procedure AsynProfUpdateAsynProf27;
begin
  WritArea129 := @AsynProfUpdateAsynProf;
  AsynArea86 := @UpdateAsynProf;
  WritArea130 := @AsynProfUpdateAsynProf2;
  DosUArea46Ptr := @AsynProfUpdateAsynProf4;
  AsynArea87 := @AsynProfUpdateAsynProf5;
  FaxCArea25Ptr := @AsynProfUpdateAsynProf6;
  WritArea131 := @AsynProfUpdateAsynProf7;
  ClosArea156Ptr := @AsynProfUpdateAsynProf8;
  AsynArea88 := @AsynProfUpdateAsynProf9;
  FaxCArea26Ptr := @AsynProfUpdateAsynProf10;
  AsynArea89 := @AsynProfUpdateAsynProf11;
  ClosArea157Ptr := @GetAsynProf;
  AsynArea90 := @AsynProfGetAsynProf;
  DownArea52 := @AsynProfUpdateAsynProf12;
  MainArea12 := @AsynProfUpdateAsynProf13;
  MainArea13 := @AsynProfUpdateAsynProf14;
  MainArea14 := @AsynProfUpdateAsynProf15;
  MainArea15 := @AsynProfUpdateAsynProf16;
  FaxCArea27Ptr := @AsynProfUpdateAsynProf17;
  AsynArea91 := @AsynProfGetAsynProf2;
  AsynArea92 := @AsynProfGetAsynProf3;
  AsynArea93 := @AsynProfUpdateAsynProf18;
  AsynArea94 := @AsynProfGetAsynProf4;
  AsynArea95 := @AsynProfUpdateAsynProf19;
  AsynArea96 := @AsynProfGetAsynProf5;
  AsynArea97 := @AsynProfUpdateAsynProf20;
  AsynArea98 := @AsynProfUpdateAsynProf21;
  AsynArea99 := @AsynProfUpdateAsynProf22;
  AsynArea100 := @AsynProfUpdateAsynProf3;
end;

{$F+}
procedure AsynProfUpdateAsynProf28;
begin
  AsynArea100 := @AsynProfUpdateAsynProf3;
  AsynArea62 := ExitAddress;
  ExitProc := @AsynProfUpdateAsynProf26;                              { Set the DOS exit procedure. }
  AsynArea63 := @AsynProfUpdateAsynProf29;
  AsynArea64 := @AsynProfUpdateAsynProf30;
  AsynArea65 := @AsynProfUpdateAsynProf31;
  AsynArea66 := @AsynProfUpdateAsynProf32;
  AsynArea67 := @AsynProfUpdateAsynProf33;
  AsynArea68 := @AsynProfUpdateAsynProf34;
  AsynArea69 := @AsynProfUpdateAsynProf35;
  AsynArea70Ptr := @AsynProfUpdateAsynProf36;
  for AsynArea72 := 1 to 8 do
  begin
    AsynArea71View[AsynArea72Word] := 0;
  end;
  AsynArea101 := @AsynProfUpdateAsynProf10;
end;

{$F+}
procedure AsynProfUpdateAsynProf29; external;

{$F+}
procedure AsynProfUpdateAsynProf30; external;

{$F+}
procedure AsynProfUpdateAsynProf31; external;

{$F+}
procedure AsynProfUpdateAsynProf32; external;

{$F+}
procedure AsynProfUpdateAsynProf33; external;

{$F+}
procedure AsynProfUpdateAsynProf34; external;

{$F+}
procedure AsynProfUpdateAsynProf35; external;

{$F+}
procedure AsynProfUpdateAsynProf36; external;

{$F-}
procedure AsynProfUpdateAsynProf37(Arg11: Longint); external;

{$F-}
procedure AsynProfUpdateAsynProf38; external;

{$F-}
procedure AsynProfUpdateAsynProf39(Arg3: Longint; Arg11: Byte); external;

procedure LinkAsynProf; begin
ErrorAddr := @AsynProfUpdateAsynProf37;                               { Keep the procedure addresses together. }
ErrorAddr := @AsynProfUpdateAsynProf38;
ErrorAddr := @AsynProfUpdateAsynProf39;
end;
end.
