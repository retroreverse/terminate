{ Fax encoder / scan-line tables. }
{$G+,A+}
unit ApFax;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro9, DosUti28, AsynPr11, StriHelp;
type
  TView = record case Byte of 0: (Value: Byte);
    1: (Filler: array[1..2] of Byte; Num: Word) end;
  Temp = array[0..16249] of TView;
  Temp2 = array[0..64999] of Byte;
  Temp3 = record x: array[1..1] of Byte; v: Byte end;
  Temp4 = record x: array[1..2] of Byte; v: Word end;
  Temp5 = record x: array[1..4] of Byte; v: Word end;
  Temp6 = record x: array[1..6] of Byte; v: Word end;
  Temp7 = record x: array[1..8] of Byte; v: Word end;
  Temp8 = record x: array[1..10] of Byte; v: Word end;
  QA = record x: array[1..2] of Byte; v: Byte end;
  PByte = ^Byte;
  TView2 = record case Byte of 0: (Filler2: array[1..6] of Byte; QB: Integer);
    1: (Filler: array[1..8] of Byte; QC: Integer) end;
  TView3 = record case Byte of 0: (Filler2: array[1..6] of Byte; QD: Word);
    1: (Filler: array[1..8] of Byte; QE: Word);
    2: (Filler3: array[1..10] of Byte; QF: Integer) end;
  TView4 = record case Byte of 0: (Filler2: array[1..6] of Byte; QB: Integer);
    1: (Filler: array[1..8] of Byte; QC: Integer);
    2: (Filler3: array[1..8] of Byte; QG: Word);
    3: (Filler4: array[1..10] of Byte; QH: Integer);
    4: (Filler5: array[1..10] of Byte; QI: Word);
    5: (Filler6: array[1..12] of Byte; QJ: Integer) end;
  TView5 = record case Byte of 0: (Filler2: array[1..6] of Byte; QK: Longint);
    1: (Filler: array[1..10] of Byte; QL: TStr20) end;
  QM = array[0..16247] of Longint;
  QN = array[0..15223] of Longint;
  TView6 = record case Byte of 0: (Filler2: array[1..8] of Byte; QO: Word);
    1: (Filler: array[1..10] of Byte; QP: Word);
    2: (Filler3: array[1..30] of Byte; QQ: Pointer);
    3: (Filler4: array[1..1] of Byte; QR: Byte);
    4: (Filler5: array[1..2] of Byte; QS: Byte);
    5: (Filler6: array[1..3] of Byte; QT: Byte);
    6: (Filler7: array[1..6] of Byte; QU: Word);
    7: (Filler8: array[1..12] of Byte; QV: Word);
    8: (Filler9: array[1..18] of Byte; QW: Word);
    9: (Filler10: array[1..20] of Byte; QX: Word);
    10: (Filler11: array[1..22] of Byte; QY: Word);
    11: (Filler12: array[1..24] of Byte; QZ: Word);
    12: (Filler13: array[1..26] of Byte; Addr: Pointer);
    13: (Filler14: array[1..30] of Byte; Value2: Byte);
    14: (Filler15: array[1..34] of Byte; Value3: Byte);
    15: (Filler16: array[1..34] of Byte; Addr2: Pointer);
    16: (Filler17: array[1..38] of Byte; Value4: Byte);
    17: (Filler18: array[1..38] of Byte; Addr3: Pointer);
    18: (Filler19: array[1..306] of Byte; Value5: Byte);
    19: (Filler20: array[1..340] of Byte; Total: Longint);
    20: (Filler21: array[1..370] of Byte; Value6: Byte);
    21: (Filler22: array[1..780] of Byte; Temp9: TStr20);
    22: (Filler23: array[1..801] of Byte; Value7: Byte);
    23: (Filler24: array[1..881] of Byte; Value8: Byte);
    24: (Filler25: array[1..961] of Byte; Value9: Byte);
    25: (Filler26: array[1..1041] of Byte; Addr4: Pointer);
    26: (Value: Byte);
    27: (Total2: Longint);
    28: (Filler27: array[1..1041] of Byte; Total3: Longint);
    29: (Filler28: array[1..1041] of Byte; Temp10: TCallBack36);
    30: (Filler29: array[1..26] of Byte; Total4: Longint);
    31: (Filler30: array[1..801] of Byte; Temp11: TStr79);
    32: (Addr5: Pointer);
    33: (Filler31: array[1..14] of Byte; Num2: Word);
    34: (Filler32: array[1..46] of Byte; Addr6: Pointer);
    35: (Filler33: array[1..42] of Byte; Addr7: Pointer);
    36: (Filler34: array[1..660] of Byte; Value10: Byte);
    37: (Filler35: array[1..660] of Byte; Temp12: TView2);
    38: (Filler36: array[1..646] of Byte; Value11: Byte);
    39: (Filler37: array[1..646] of Byte; Temp13: TView3);
    40: (Filler38: array[1..660] of Byte; Temp14: TView4);
    41: (Filler39: array[1..16] of Byte; Num3: Word);
    42: (Filler40: array[1..390] of Byte; Temp15: TFile);
    43: (Filler41: array[1..42] of Byte; Value12: Byte);
    44: (Filler42: array[1..46] of Byte; Value13: Byte);
    45: (Filler43: array[1..518] of Byte; Temp16: TFile);
    46: (Filler44: array[1..801] of Byte; TextBuf: String);
    47: (Filler45: array[1..881] of Byte; TextBuf2: String);
    48: (Filler46: array[1..881] of Byte; Temp17: TStr79);
    49: (Filler47: array[1..306] of Byte; Temp18: TView5);
    50: (Filler48: array[1..780] of Byte; TextBuf3: String);
    51: (Filler49: array[1..338] of Byte; Num4: Word);
    52: (Filler50: array[1..370] of Byte; Total5: Longint);
    53: (Filler51: array[1..4] of Byte; Value14: Byte);
    54: (Filler52: array[1..4] of Byte; Addr8: Pointer);
    55: (Filler53: array[1..8] of Byte; Temp19: Text);
    56: (Filler54: array[1..6] of Byte; Value15: Byte);
    57: (Filler55: array[1..6] of Byte; Addr9: Pointer);
    58: (Filler56: array[1..10] of Byte; Value16: Byte);
    59: (Filler57: array[1..8] of Byte; Value17: Byte);
    60: (Filler58: array[1..8] of Byte; Temp20: QM);
    61: (Filler59: array[1..12] of Byte; Value18: Byte);
    62: (Filler60: array[1..12] of Byte; Total6: Longint);
    63: (Filler61: array[1..4104] of Byte; Temp21: QN);
    64: (Filler62: array[1..4108] of Byte; Value19: Byte);
    65: (Filler63: array[1..4108] of Byte; Total7: Longint);
    66: (Filler64: array[1..8204] of Byte; Num5: Word);
    67: (Filler65: array[1..8] of Byte; Total8: Longint);
    68: (Filler66: array[1..24] of Byte; Addr10: Pointer);
    69: (Filler67: array[1..28] of Byte; Addr11: Pointer);
    70: (Filler68: array[1..32] of Byte; Addr12: Pointer);
    71: (Filler69: array[1..44] of Byte; Addr13: Pointer);
    72: (Filler70: array[1..48] of Byte; Value20: Byte);
    73: (Filler71: array[1..48] of Byte; Addr14: Pointer);
    74: (Filler72: array[1..52] of Byte; Temp22: TFile);
    75: (Filler73: array[1..5] of Byte; Value21: Byte);
    76: (Filler74: array[1..24] of Byte; Total9: Longint);
    77: (Filler75: array[1..28] of Byte; Total10: Longint);
    78: (Filler76: array[1..32] of Byte; Total11: Longint);
    79: (Filler77: array[1..40] of Byte; Total12: Longint);
    80: (Filler78: array[1..36] of Byte; Value22: Byte);
    81: (Filler79: array[1..36] of Byte; Addr15: Pointer);
    82: (Filler80: array[1..14] of Byte; Idx: Integer);
    83: (Filler81: array[1..44] of Byte; Total13: Longint);
    84: (Filler82: array[1..16] of Byte; Idx2: Integer);
    85: (Num6: Word);
    86: (Filler83: array[1..2] of Byte; Num: Word);
    87: (Filler84: array[1..20] of Byte; Value23: Byte);
    88: (Filler85: array[1..20] of Byte; Total14: Longint);
    89: (Filler86: array[1..20] of Byte; Addr16: Pointer);
    90: (Filler87: array[1..24] of Byte; Value24: Byte);
    91: (Filler88: array[1..28] of Byte; Value25: Byte);
    92: (Filler89: array[1..32] of Byte; Value26: Byte);
    93: (Filler90: array[1..118] of Byte; Addr17: Pointer);
    94: (Filler91: array[1..126] of Byte; Value27: Byte);
    95: (Filler92: array[1..118] of Byte; Total15: Longint);
    96: (Filler93: array[1..116] of Byte; Value28: Byte);
    97: (Filler94: array[1..117] of Byte; Temp23: Boolean);
    98: (Filler95: array[1..117] of Byte; Value29: Byte);
    99: (Filler96: array[1..4] of Byte; Num7: Word);
    100: (Filler97: array[1..100] of Byte; Value30: Byte);
    101: (Filler98: array[1..118] of Byte; Temp24: TCallBack37);
    102: (Filler99: array[1..68] of Byte; Num8: Word);
    103: (Filler100: array[1..70] of Byte; Total16: Longint);
    104: (Filler101: array[1..100] of Byte; Total17: Longint);
    105: (Filler102: array[1..104] of Byte; Num9: Word);
    106: (Filler103: array[1..4] of Byte; Total18: Longint);
    107: (Filler104: array[1..8] of Byte; Temp25: TCallBack38) end;
  PFields = ^TView6;
  PPointer = ^Pointer;
  Temp26 = ^Temp2;
  TView7 = record case Byte of 0: (Value31: Byte);
    1: (Filler: array[1..2] of Byte; Value32: Byte);
    2: (Filler3: array[1..3] of Byte; Value33: Byte) end;
  TView8 = record case Byte of 0: (Filler2: Byte) end;
  Temp27 = array[0..32162] of Word;
  Temp28 = array[0..32142] of Word;
  TView9 = record case Byte of 0: (Filler2: array[1..2] of Byte; Value32: Byte);
    1: (Filler: array[1..6] of Byte; QD: Word);
    2: (Filler3: array[1..8] of Byte; Idx3: Integer);
    3: (Filler4: array[1..8] of Byte; QE: Word);
    4: (Filler5: array[1..10] of Byte; QF: Integer);
    5: (Filler6: array[1..10] of Byte; Num10: Word);
    6: (Filler7: array[1..12] of Byte; Value34: Byte) end;
  TView10 = record case Byte of 0: (Filler2: array[1..8] of Byte; Idx4: Integer);
    1: (Filler: array[1..8] of Byte; Num11: Word);
    2: (Filler3: array[1..10] of Byte; Idx5: Integer) end;
  TView11 = record case Byte of 0: (Filler2: array[1..3] of Byte; Value35: Byte);
    1: (Filler: array[1..6] of Byte; Num12: Word);
    2: (Filler3: array[1..8] of Byte; Num11: Word);
    3: (Filler4: array[1..10] of Byte; Num13: Word);
    4: (Filler5: array[1..12] of Byte; Num14: Word) end;
  TView12 = record case Byte of 0: (Value31: Byte);
    1: (Filler: array[1..1] of Byte; Value36: Byte);
    2: (Filler3: array[1..2] of Byte; Value32: Byte);
    3: (Filler4: array[1..3] of Byte; Value33: Byte) end;
  TView13 = record case Byte of 0: (Filler2: array[1..4] of Byte; Num15: Word) end;
  TView14 = record case Byte of 0: (Filler2: array[1..4] of Byte; Num16: Word) end;
  TView15 = record case Byte of 0: (Filler2: array[1..1] of Byte; Value37: Byte);
    1: (Filler: array[1..38] of Byte; Addr18: Pointer);
    2: (Filler3: array[1..386] of Byte; Value38: Byte);
    3: (Filler4: array[1..386] of Byte; Total19: Longint);
    4: (Filler5: array[1..386] of Byte; Temp29: TView7);
    5: (Filler6: array[1..1045] of Byte; Value39: Byte);
    6: (Filler7: array[1..4] of Byte; Value40: Byte);
    7: (Filler8: array[1..4] of Byte; Temp30: Shortint);
    8: (Filler9: array[1..646] of Byte; Value41: Byte);
    9: (Filler10: array[1..646] of Byte; Temp31: TView8);
    10: (Filler11: array[1..656] of Byte; Num17: Word);
    11: (Filler12: array[1..674] of Byte; Temp32: Temp27);
    12: (Filler13: array[1..714] of Byte; Temp33: Temp28);
    13: (Filler14: array[1..46] of Byte; Addr19: Pointer);
    14: (Filler15: array[1..390] of Byte; Temp34: TFile);
    15: (Value42: Byte);
    16: (Filler17: array[1..14] of Byte; Num18: Word);
    17: (Filler18: array[1..16] of Byte; Num19: Word);
    18: (Filler19: array[1..42] of Byte; Value43: Byte);
    19: (Filler20: array[1..42] of Byte; Addr20: Pointer);
    20: (Filler21: array[1..46] of Byte; Value44: Byte);
    21: (Filler22: array[1..389] of Byte; Value45: Byte);
    22: (Filler23: array[1..646] of Byte; Temp35: TView9);
    23: (Filler24: array[1..646] of Byte; Temp36: TView10);
    24: (Filler25: array[1..648] of Byte; Value46: Byte);
    25: (Filler26: array[1..660] of Byte; Value47: Byte);
    26: (Filler105: array[1..660] of Byte; Temp37: TView11);
    27: (Filler106: array[1..2] of Byte; Value48: Byte);
    28: (Filler27: array[1..8] of Byte; QG: Word);
    29: (Filler28: array[1..10] of Byte; QI: Word);
    30: (Filler29: array[1..12] of Byte; Num20: Word);
    31: (Filler30: array[1..18] of Byte; Num21: Word);
    32: (Filler107: array[1..30] of Byte; Addr21: Pointer);
    33: (Filler31: array[1..8] of Byte; Value49: Byte);
    34: (Filler32: array[1..50] of Byte; Value50: Byte);
    35: (Filler33: array[1..386] of Byte; Temp38: TView12);
    36: (Filler34: array[1..961] of Byte; TextBuf4: String);
    37: (Filler35: array[1..3] of Byte; Value51: Byte);
    38: (Filler36: array[1..20] of Byte; Num22: Word);
    39: (Filler37: array[1..22] of Byte; Num23: Word);
    40: (Filler38: array[1..24] of Byte; Idx6: Integer);
    41: (Filler39: array[1..26] of Byte; Total20: Longint);
    42: (Filler40: array[1..34] of Byte; Addr22: Pointer);
    43: (Filler41: array[1..338] of Byte; Num24: Word);
    44: (Filler42: array[1..370] of Byte; Value52: Byte);
    45: (Filler43: array[1..370] of Byte; Temp39: TView13);
    46: (Filler44: array[1..518] of Byte; Temp40: TFile);
    47: (Filler45: array[1..961] of Byte; Temp41: TStr79);
    48: (Filler46: array[1..2] of Byte; Temp42: Boolean);
    49: (Filler47: array[1..6] of Byte; Num25: Word);
    50: (Filler48: array[1..370] of Byte; Temp43: TView14);
    51: (Filler49: array[1..4] of Byte; Temp44: TFile);
    52: (Num26: Word);
    53: (Filler51: array[1..132] of Byte; Total21: Longint);
    54: (Filler52: array[1..2] of Byte; Num27: Word);
    55: (Filler53: array[1..216] of Byte; Value53: Byte);
    56: (Filler54: array[1..4] of Byte; Num28: Word);
    57: (Filler55: array[1..28] of Byte; Total22: Longint);
    58: (Filler56: array[1..28] of Byte; Addr23: Pointer);
    59: (Filler57: array[1..100] of Byte; Value54: Byte);
    60: (Filler58: array[1..118] of Byte; Total23: Longint);
    61: (Filler59: array[1..118] of Byte; Addr24: Pointer);
    62: (Filler60: array[1..36] of Byte; Value55: Byte);
    63: (Filler61: array[1..68] of Byte; Num29: Word) end;
  PFields2 = ^TView15;
  Temp45 = array[1..65000] of Byte;
  Temp46 = ^Temp45;
  PFields3 = ^TView8;
  Temp47 = record x: array[1..390] of Byte; v: TFile end;
  Temp48 = ^Temp47;
  PLongint = ^Longint;
  Temp49 = record x: array[1..6] of Byte; v: Byte end;
  Temp50 = ^Temp49;
  TView16 = record case Byte of 0: (Value56: Byte);
    1: (Filler: array[1..2] of Byte; Value57: Byte);
    2: (Filler3: array[1..3] of Byte; Value35: Byte);
    3: (Filler4: array[1..4] of Byte; Num16: Word);
    4: (Filler5: array[1..8] of Byte; Num11: Word) end;
  TView17 = record case Byte of 0: (Filler2: array[1..4] of Byte; Num16: Word);
    1: (Filler: array[1..8] of Byte; Num11: Word) end;
  Temp51 = array[0..64783] of Byte;
  TView18 = record case Byte of 0: (Filler2: array[1..10] of Byte; Value58: Byte);
    1: (Filler: array[1..10] of Byte; Temp52: TView16);
    2: (Num30: Word);
    3: (Filler4: array[1..2] of Byte; Num31: Word);
    4: (Filler5: array[1..4] of Byte; Num15: Word);
    5: (Filler6: array[1..6] of Byte; Addr25: Pointer);
    6: (Filler7: array[1..11] of Byte; Value59: Byte);
    7: (Filler8: array[1..76] of Byte; Num32: Word);
    8: (Filler9: array[1..138] of Byte; Total24: Longint);
    9: (Filler10: array[1..138] of Byte; Num33: Word);
    10: (Filler11: array[1..142] of Byte; Temp53: TFile);
    11: (Total25: Longint);
    12: (Filler13: array[1..10] of Byte; Temp54: TView17);
    13: (Filler14: array[1..10] of Byte; Temp55: TView8);
    14: (Filler15: array[1..14] of Byte; Num34: Word);
    15: (Filler16: array[1..18] of Byte; Num35: Word);
    16: (Filler17: array[1..10] of Byte; Num10: Word);
    17: (Filler18: array[1..216] of Byte; Temp56: Temp51);
    18: (Filler19: array[1..4] of Byte; Temp57: TFile);
    19: (Filler20: array[1..132] of Byte; Addr26: Pointer);
    20: (Filler21: array[1..136] of Byte; TextBuf5: String);
    21: (Filler22: array[1..136] of Byte; Temp58: TStr79);
    22: (Filler23: array[1..132] of Byte; Total26: Longint) end;
  PFields4 = ^TView18;
  Temp59 = record v: Longint; x: array[1..4] of Byte end;
  Temp60 = array[1..8124] of Temp59;
  Temp61 = record x: array[1..4] of Byte; v: Temp60 end;
  Temp62 = ^Temp61;
  Temp63 = array[1..8125] of Temp59;
  Temp64 = ^Temp63;
  TView19 = record case Byte of 0: (Num26: Word);
    1: (Filler: array[1..2] of Byte; Num27: Word) end;
  Temp65 = array[0..16249] of TView19;
  Temp66 = ^Temp65;
  Temp67 = record x: array[1..44] of Byte; v: Word end;
  Temp68 = ^Temp67;
  Temp69 = record x: array[1..116] of Byte; v: Byte end;
  Temp70 = ^Temp69;
  Temp71 = record v: Word; x: array[1..2] of Byte end;
  Temp72 = array[0..16248] of Temp71;
  Temp73 = record x: array[1..2] of Byte; v: Temp72 end;
  Temp74 = ^Temp73;
  Temp75 = array[0..16249] of Temp71;
  Temp76 = ^Temp75;
  Temp77 = record x: array[1..122] of Byte; v: Longint end;
  Temp78 = ^Temp77;
  Temp79 = record x: array[1..4] of Byte; v: Byte end;
  Temp80 = ^Temp79;
  Temp81 = array[0..32499] of Word;
  Temp82 = array[0..16249] of Longint;
var
  FaxWhiteTermValue: Byte absolute FaxWhiteTerm;
  FaxWhiteMakeupValue: Byte absolute FaxWhiteMakeup;
  FaxBlackTermValue: Byte absolute FaxBlackTerm;
  FaxBlackMakeupValue: Byte absolute FaxBlackMakeup;
  FaxArea11Value: Byte absolute FaxArea11;
  FaxArea13Value: Byte absolute FaxArea13;
  FaxSignatureView: TCharArray6 absolute FaxSignature;
  FaxSignatureValue: Byte absolute FaxSignature;
  FaxArea23Value: Byte absolute FaxArea23;
  FaxArea24Value: Byte absolute FaxArea24;
  FaxArea25Value: Byte absolute FaxArea25;
  FaxArea6Word: Word absolute FaxArea6;
  Temp83: Temp2 absolute FaxBitMask;
  Temp84: Temp2 absolute FaxFlags;
  Temp85: Temp2 absolute FaxLeftMask;
  Temp86: Temp81 absolute FaxPageWidth;
  Temp87: Temp81 absolute FaxPageHeight;
procedure RunApFax(var Arg; Arg2: Word);
procedure ProcessApFax(var Arg3; var Arg2);
procedure RunApFax2;
function ApFaxGetApFax23(Arg3: String; Arg2: TStr4): String;
function ApFaxGetApFax24(Arg2: String): String;
function GetApFax(Arg2: String): String;
function ApFaxReadDate: Longint;
procedure ApFaxCopyData(var Arg3; Arg: Word; Arg2: Byte);
procedure ApFaxFindText(var Arg2: OpenString);
function ApFaxGetApFax25(var Arg2): Byte;
function ApFaxGetApFax26: String;
function ApFaxGetApFax27: String;
procedure ApFaxClearApFax11(Arg2: Pointer);
procedure ApFaxClearApFax12(var Arg2);
procedure ApFaxUpdateApFax51(var Arg2);
procedure ApFaxUpdateApFax52(var Arg2);
procedure ApFaxUpdateApFax53(var Arg2);
function GetApFax5(Arg3: Pointer; Arg: Byte; Arg2: Byte): Byte;
procedure ApFaxUpdateApFax54(Arg3: Pointer; Arg2: Pointer);
procedure ApFaxUpdateApFax55(Arg4: Pointer; var Arg3; var Arg2);
procedure ApFaxUpdateApFax56(Arg3: Pointer; Arg2: TStr79);
procedure ApFaxUpdateApFax57(Arg3: Pointer; Arg2: TStr20);
procedure ApFaxUpdateApFax58(Arg3: Pointer; Arg: Word; Arg2: Word);
function ApFaxReadBlock(Arg3: Pointer; Arg: Byte; Arg2: Byte): Byte;
procedure RunApFax4(Arg: Pointer; Arg2: Byte);
procedure RunApFax5(Arg: Pointer; Arg2: Byte);
function ApFaxReadBlock2(Arg2: Pointer): Longint;
function ApFaxReadBlock3(Arg2: Pointer): Byte;
function ApFaxReadBlock4(Arg2: Pointer): Byte;
function ApFaxReadBlock5(Arg2: Pointer): Byte;
function RunApFax6(Arg5: Pointer; Arg: TStr79; Arg2: Byte): Byte;
procedure ApFaxUpdateApFax59(Arg: Pointer; Arg2: Word);
procedure ApFaxUpdateApFax60(Arg: Pointer; Arg2: Byte);
procedure ApFaxClearApFax13(Arg2: Pointer);
function ApFaxWriteBlock(Arg3: Pointer; Arg2: TStr79): Word;
function ApFaxWriteBlock2(Arg2: Pointer): Word;
function ApFaxReadBlock7(Arg: Pointer; Arg2: Word): Word;
function ApFaxWriteBlock3(Arg5: Pointer; Arg3: Word; var Arg2): Word;
procedure SetApFax9(Arg3: Pointer; Arg: Word; Arg2: Word);
procedure RunApFax7(Arg3: Pointer; Arg: Word; Arg2: Byte);
procedure ApFaxClearBuffer4(Arg3: Pointer; var Arg2);
procedure RunApFax8(var Arg3; Arg2: Pointer);
procedure RunApFax9(Arg6: Pointer; Arg7: String; Arg8: Byte; var Arg5; var Arg; Arg2: Byte);
procedure ApFaxCopyData4(Arg4: Pointer; var Arg3; var Arg2);
function ApFaxWriteBlock4(Arg4: Pointer; var Arg3; Arg: Word; Arg2: Byte): Byte;
function ApFaxGetApFax28(Arg5: Pointer; var Arg; Arg2: Word): Byte;
function ApFaxCopyData5(Arg: Pointer; Arg2: Word): Byte;
procedure ApFaxUpdateApFax61(var Arg2);
procedure ApFaxUpdateApFax62(var Arg2);
function ApFaxSetReset7(Arg2: Pointer): Word;
procedure ApFaxCloseClose9(Arg3: Pointer; Arg2: TStr79);
procedure ApFaxClearApFax14(var Arg2);
procedure ApFaxUpdateApFax63(var Arg2);
function GetApFax8(Arg2: Pointer): Byte;
procedure ApFaxReadBlock8(Arg3: Pointer; var Arg2);
procedure ApFaxClearApFax15(Arg2: Pointer);
function ApFaxSetReset8(Arg2: Pointer): Word;
procedure ApFaxUpdateApFax64(var Arg2);
procedure ApFaxUpdateApFax65(var Arg2);
procedure ApFaxCloseClose10(Arg3: Pointer; Arg2: TStr79);
procedure ApFaxUpdateApFax66(var Arg2);
procedure ApFaxUpdateApFax67(var Arg2);
function ApFaxReadBlock10(Arg2: Pointer): Word;
procedure ApFaxCloseClose11(Arg3: Pointer; Arg2: TStr79);
procedure ApFaxUpdateApFax68(var Arg2);
procedure ApFaxUpdateApFax69(var Arg2);
function ApFaxSetReset9(Arg2: Pointer): Word;
function ApFaxSeekFile(Arg3: Pointer; Arg2: Longint): Byte;
function ApFaxReadApFax6(Arg2: Pointer): Byte;
function ApFaxGetApFax29(Arg2: Pointer): Word;
function ApFaxGetApFax30(Arg2: Pointer): Longint;
function GetApFax11(Arg2: Pointer): Byte;
function RunApFax10(Arg2: Pointer): Longint;
function ApFaxCheckStatus(Arg2: Pointer): Byte;
procedure ApFaxClearBuffer5(Arg3: Pointer; var Arg2);
procedure ApFaxUpdateApFax70(Arg2: Pointer);
procedure ApFaxUpdateApFax71(Arg3: Pointer; Arg2: TStr79);
procedure ApFaxUpdateApFax72(Arg5: Pointer; Arg: Pointer; Arg2: Word);
procedure ApFaxUpdateApFax73(Arg4: Pointer; Arg3: Pointer; Arg: Word; Arg2: Word);
function GetApFax12(Arg4: Pointer; var Arg3; var Arg2): Word;
procedure DispatchApFax(Arg7: Pointer; Arg4: Longint; var Arg3; var Arg2);
procedure ApFaxClearApFax16(Arg3: Pointer; var Arg2);
procedure ApFaxCheckStatus2(Arg2: Pointer);
procedure ApFaxUpdateApFax74(Arg2: Pointer);
procedure ApFaxUpdateApFax75(var Arg2);
procedure ApFaxUpdateApFax76(var Arg2);
procedure ApFaxUpdateApFax77(Arg: Pointer; Arg2: Word);
procedure ApFaxSetReset10(Arg4: Pointer; Arg3: TStr79; var Arg2);
procedure ApFaxUpdateApFax78(Arg3: Pointer; Arg2: Pointer);
procedure SetApFax14(Arg3: Pointer; Arg: Byte; Arg2: Word);
function GetApFax13(Arg: Pointer; Arg2: Word): Byte;
function ApFaxGetApFax32(Arg2: Pointer): Byte;
procedure RunApFax12(Arg5: Pointer; Arg: TStr79; Arg2: Word);
procedure ApFaxReadBlock15(Arg3: Pointer; Arg2: TStr79);
procedure ApFaxUpdateApFax79(var Arg2);
procedure ApFaxUpdateApFax80(var Arg2);
procedure ApFaxUpdateApFax81(var Arg2);
procedure FreeApFax11(var Arg2);
procedure ApFaxClearApFax17(Arg2: Pointer);
procedure ApFaxWriteBlock6(Arg2: Pointer);
procedure ApFaxWriteBlock7(Arg: Pointer; Arg2: Byte);
function GetApFax14(var Arg8; Arg4: Word; Arg5: Word; Arg3: Word; Arg2: TByteArray16): Byte;
procedure ApFaxAssignFile3(Arg4: Pointer; Arg3: TStr79; Arg2: TStr79);
procedure ApFaxUpdateApFax82(var Arg2);
procedure ApFaxUpdateApFax83(var Arg2);
procedure ApFaxWriteBlock8(Arg4: Pointer; Arg3: TStr79; Arg2: TStr79);
procedure ApFaxUpdateApFax84;
implementation

{$F+}
procedure RunApFax(var Arg; Arg2: Word);
begin
  asm
    les di,dword ptr Arg
    mov dx,word ptr es:[di]
    xor ax,ax
    mov cx,$10
  @@Temp88:
    shr dx,1
    rcl ax,1
    loop @@Temp88
    mov cx,$10
    sub cx,word ptr Arg2
    shr ax,cl
    mov word ptr es:[di],ax
  end;
end;

{$F+}
procedure ProcessApFax(var Arg3; var Arg2);
var
  Temp89: Integer;
  Num36: Word absolute Temp89;
begin
  for Temp89 := 0 to 63 do
  begin
    with Temp(Arg3)[Num36] do
    begin
      RunApFax(Value, Num);
    end;
  end;
  for Temp89 := 0 to 26 do
  begin
    with Temp(Arg2)[Num36] do
    begin
      RunApFax(Value, Num);
    end;
  end;
end;

{$F+}
procedure RunApFax2;
begin
  ProcessApFax(FaxWhiteTermValue, FaxWhiteMakeupValue);
  ProcessApFax(FaxBlackTermValue, FaxBlackMakeupValue);
  RunApFax(FaxArea11Value, FaxArea12);
  RunApFax(FaxArea13Value, FaxArea14);
end;

{$F+}
function ApFaxGetApFax23(Arg3: String; Arg2: TStr4): String;
var
  Temp90: Word;
  Value60: Byte absolute Temp90;
  Value61: Byte absolute Arg3;
  {$F+}
  function ApFaxCopyText(InnerArg: String; var InnerArg2): Byte;
  var
    Num37: Word;
    Value62: Byte absolute InnerArg;
    Temp91: Temp2 absolute InnerArg;
  begin
    Word(InnerArg2) := 0;
    for Num37 := Value62 downto 1 do
    begin
      if (Temp91[Num37] = 46) and (Word(InnerArg2) = 0) then
      begin
        Word(InnerArg2) := Num37;
      end;
    end;
    { Locate the text in the string. }
    ApFaxCopyText := Ord((Word(InnerArg2) > 0) and (Pos('\', Copy(InnerArg, Word(InnerArg2) + 1, 64)) = 0));
  end;

begin
  if Value61 = 0 then
  begin
    ApFaxGetApFax23 := '';
  end
  else if ApFaxCopyText(Arg3, Value60) <> 0 then
  begin
    ApFaxGetApFax23 := Copy(Arg3, 1, Temp90)+Arg2;                    { Extract the required part of the string. }
  end
  else
  begin
    ApFaxGetApFax23 := Arg3+'.'+Arg2;
  end;
end;

{$F+}
function ApFaxGetApFax24(Arg2: String): String;
var
  Num38: Word;
  Value63: Byte absolute Arg2;
  Temp92: Temp2 absolute Arg2;
begin
  while (Value63 > 0) and (Temp92[Value63] <= 32) do
  begin
    Dec(Value63);
  end;
  Num38 := 1;
  while (Value63 >= Num38) and (Temp92[Num38] <= 32) do
  begin
    Inc(Num38);
  end;
  Dec(Num38);
  if Num38 > 0 then
  begin
    Delete(Arg2, 1, Num38);                                           { Remove characters from the string. }
  end;
  ApFaxGetApFax24 := Arg2;
end;

{$F+}
function GetApFax(Arg2: String): String;
var
  Temp93: Temp3 absolute Arg2;
  Value63: Byte absolute Arg2;
  Temp92: Temp2 absolute Arg2;
begin
  Arg2 := ApFaxGetApFax24(Arg2);
  if Temp93.v = 34 then
  begin
    Temp93.v := 32;
  end;
  while (Value63 > 0) and not (StriHelpGetStriHelp10(Temp92[Value63]) in [48..57, 65..90]) do
  begin
    Dec(Value63);
  end;
  GetApFax := ApFaxGetApFax24(Arg2);
end;

{$F+}
function ApFaxReadDate: Longint;
var
  Num39: Longint;
  Dispatch4: TByteArray12;
  Num40: Word;
  Num41: Word absolute Dispatch4;
  Temp94: Temp4 absolute Dispatch4;
  Temp95: Temp5 absolute Dispatch4;
  Temp96: Temp6 absolute Dispatch4;
  Temp97: Temp7 absolute Dispatch4;
  Temp98: Temp8 absolute Dispatch4;
begin
  GetDate(Num41, Temp94.v, Temp95.v, Num40);                          { Read the system date. }
  GetTime(Temp96.v, Temp97.v, Temp98.v, Num40);
  PackTime(DateTime(Dispatch4), Num39);
  ApFaxReadDate := Num39;
end;

{$F+}
procedure ApFaxCopyData(var Arg3; Arg: Word; Arg2: Byte);
begin
  if Byte(Arg3) > 254 then
  begin
    Move(QA(Arg3).v, Temp3(Arg3).v, Byte(Arg3) - 1);                  { Copy the data to the destination. }
  end
  else
  begin
    Inc(Byte(Arg3));
  end;
  Temp2(Arg3)[Byte(Arg3)] := Arg2;
end;

{$F+}
procedure ApFaxFindText(var Arg2: OpenString);
var
  Temp89: Word;
  Idx7: Integer absolute Temp89;
begin
  Arg2 := ApFaxGetApFax24(Arg2);
  Temp89 := Pos(':', Arg2);                                           { Locate the text in the string. }
  if Temp89 = 0 then
  begin
    Temp89 := Pos('=', Arg2);
  end;
  if Idx7 > 0 then
  begin
    Delete(Arg2, 1, Temp89);
  end;
  Arg2 := ApFaxGetApFax24(Arg2);
end;

{$F+}
function ApFaxGetApFax25(var Arg2): Byte;
var
  Temp89: TByteArray1;
begin
  ApFaxGetApFax25 := Ord(TCharArray6(Arg2)=FaxSignatureView);
end;

{$F+}
function ApFaxGetApFax26: String;
begin
  ApFaxGetApFax26 := ReadDateDosUti28;
end;

{$F+}
function ApFaxGetApFax27: String;
begin
  ApFaxGetApFax27 := DosUti28ReadTimeDosUti282;
end;

{$F+}
procedure ApFaxClearApFax11(Arg2: Pointer);
begin
  with PFields(Arg2)^ do
  begin
    FillChar(PByte(QQ)^, 2048, 0);                                    { Initialise the work area. }
    QO := 0;
    QP := 0;
  end;
end;

{$F+}
procedure ApFaxClearApFax12(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 1046) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      QQ := nil;
      Addr2 := nil;
      Addr3 := nil;
      if (GetAsynPr11(Value2, 2048) = 0) or (GetAsynPr11(Value3, 2048) = 0) or (GetAsynPr11(Value4, FaxArea8) = 0)
then
      begin
        ApFaxUpdateApFax51(Byte(Arg2));
      end
      else
      begin
        ApFaxClearApFax11(Pointer(Arg2));
        Value7 := 0;
        Value8 := 0;
        Value9 := 0;
        Temp9 := ClearStriHelp(' ', 32, 20);
        Addr4 := nil;
        FillChar(Value5, 64, 0);                                      { Initialise the work area. }
        Move(FaxSignatureValue, Value5, 6);
        Total := 64;
        FillChar(Value6, 16, 0);
        Addr := nil;
        QY := 0;
        QZ := 0;
        QR := 0;
        QS := 0;
        QU := FaxArea5;
        QV := 1728;
        QT := 0;
        QW := FaxArea2;
        QX := FaxArea3;
        UpdateAsynPro9(0);
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax51(var Arg2);
begin
  if Longint(Arg2)=0 then
  begin
    Exit;
  end;
  with PFields(Pointer(Arg2))^ do
  begin
    UpdateAsynPr11(Value4, FaxArea8);
    UpdateAsynPr11(Value3, 2048);
    UpdateAsynPr11(Value2, 2048);
  end;
  UpdateAsynPr11(Byte(Arg2), 1046);
end;

{$F+}
procedure ApFaxUpdateApFax52(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 4) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      ApFaxClearApFax12(Value);
      if Total2=0 then
      begin
        UpdateAsynPro9(8);
        UpdateAsynPr11(Byte(Arg2), 4);
      end
      else
      begin
        UpdateAsynPro9(0);
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax53(var Arg2);
var
  Num42: TByteArray4;
begin
  ApFaxUpdateApFax51(PByte(Pointer(Arg2))^);
  UpdateAsynPr11(Byte(Arg2), 4);
end;

{$F+}
function GetApFax5(Arg3: Pointer; Arg: Byte; Arg2: Byte): Byte;
var
  Temp99: TByteArray5;
begin
  with PFields(PPointer(Arg3)^)^ do
  begin
    if Total3<>0 then
    begin
      GetApFax5 := Temp10(Longint(Arg3), Arg, Arg2);
    end
    else
    begin
      GetApFax5 := 0;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax54(Arg3: Pointer; Arg2: Pointer);
var
  Num42: TByteArray4;
begin
  with PFields(PPointer(Arg3)^)^ do
  begin
    Total3 := Longint(Arg2);
  end;
end;

{$F+}
procedure ApFaxUpdateApFax55(Arg4: Pointer; var Arg3; var Arg2);
var
  Num42: TByteArray4;
begin
  with PFields(PPointer(Arg4)^)^ do
  begin
    Longint(Arg3) := Total4;
    Word(Arg2) := QY;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax56(Arg3: Pointer; Arg2: TStr79);
var
  Dispatch20: TByteArray4;
begin
  with PFields(PPointer(Arg3)^)^ do
  begin
    Temp11 := Arg2;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax57(Arg3: Pointer; Arg2: TStr20);
var
  Addr27: TByteArray4;
begin
  with PFields(PPointer(Arg3)^)^ do
  begin
    Temp9 := ClearStriHelp(Arg2, 32, 20);
  end;
end;

{$F+}
procedure ApFaxUpdateApFax58(Arg3: Pointer; Arg: Word; Arg2: Word);
var
  Num42: TByteArray4;
begin
  with PFields(PPointer(Arg3)^)^ do
  begin
    QW := Arg;
    QX := Arg2;
  end;
end;

{$F+}
function ApFaxReadBlock(Arg3: Pointer; Arg: Byte; Arg2: Byte): Byte;
var
  Temp100: TByteArray129;
  Dispatch32: Word;
  Num43: Word;
  Dispatch33: Integer;
  Idx8: Integer;
  Dispatch34: Word;
  Num44: Word;
  Dispatch35: Word;
  Temp101: TFile absolute Temp100;
  Value64: Byte absolute Dispatch35;
begin
  with PFields(Arg3)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      ApFaxReadBlock := 0;
      Value39 := FileMode;
      FileMode := 64;
      Assign(Temp101, FileArea10);                                    { Associate the file with its DOS name. }
      Reset(Temp101, 1);
      FileMode := Value39;
      UpdateAsynPro9(IOResult);
      if AsynPro9GetAsynPro95 = 0 then
      begin
        FillChar(PByte(Addr18)^, FaxArea8, 0);
        case Arg of
          16:
            begin
              Total19 := FaxArea9;
            end;
          48:
            begin
              Total19 := FaxArea10;
              Seek(Temp101, 4096);                                    { Position the file before the next transfer. }
            end;
        end;
        UpdateAsynPro9(IOResult);
        if AsynPro9GetAsynPro95 = 0 then
        begin
          Dispatch32 := Value38 shl 8;
          BlockRead(Temp101, PByte(Addr18)^, Dispatch32, Num43);
          UpdateAsynPro9(IOResult);
          if Num43 <> Dispatch32 then
          begin
            UpdateAsynPro9(161);
          end;
          if AsynPro9GetAsynPro95 = 0 then
          begin
            if (Arg2 <> 0) and (AsynPro9GetAsynPro95 = 0) then
            begin
              with Temp29 do
              begin
                Dispatch35 := Value31 shl 1;
                for Idx8 := 255 downto 0 do
                begin
                  Num44 := 0;
                  Dispatch34 := 0;
                  for Dispatch33 := 1 to Value33 do
                  begin
                    { Copy the data to the destination. }
                    Move(Temp26(Addr18)^[Word(Longint(Value31 * Idx8) + Dispatch34)], Temp26(
Addr18)^[Word(Num44 + Longint(Idx8) * Dispatch35)], Value32);
                    Move(Temp26(Addr18)^[Word(Longint(Value31 * Idx8) + Dispatch34)], Temp26(
Addr18)^[Word(Value32 + (Num44 + Longint(Idx8) * Dispatch35))], Value32);
                    Inc(Dispatch34, Value32);
                    Inc(Num44, Value32 shl 1);
                  end;
                end;
                Value31 := Value64;
                Value33 := Value33 shl 1;
              end;
            end;
            Value37 := 1;
            ApFaxReadBlock := 1;
          end;
        end;
        Close(Temp101);                                               { Release the file handle. }
        if IOResult = 0 then
        begin
        end;
      end;
    end;
  end;
end;

{$F+}
procedure RunApFax4(Arg: Pointer; Arg2: Byte);
var
  Temp89: Word;
  Num42: Word;
  Temp99: Integer;
  Temp102: TByteArray512;
  Temp103: TByteArray1;
  Temp104: TByteArray1;
  Num45: Word;
  Value65: Byte absolute Temp102;
  Num46: Word absolute Temp99;
  Total27: Longint absolute Temp99;
  Num47: Word absolute Temp104;
  Temp105: Temp2 absolute Temp103;
  {$F+}
  function GetApFax6(InnerArg3: Word; InnerArg2: Word): Byte;
  var
    Num48: TByteArray3;
    Temp106: Word;
    Temp107: TByteArray4;
    Num49: Word absolute Num48;
  begin
    with PFields(PPointer(Arg)^)^ do
    begin
      Num49 := (InnerArg3 - 1) * Num2 + (InnerArg2 - 1) shr 3 + 1;
      Temp106 := InnerArg2 mod 8;
      if Temp106 = 0 then
      begin
        Temp106 := 8;
      end;
      GetApFax6 := Ord(Temp46(Addr6)^[Num49] and Temp83[Temp106] =
Temp83[Temp106]);
    end;
  end;

  {$F+}
  procedure ApFaxClearBuffer2(InnerArg2: Longint);
  var
    Num50: Word;
    Num48: Word;
    Temp108: Temp4 absolute InnerArg2;
    Num51: Word absolute InnerArg2;
  begin
    with PFields(Arg)^ do
    begin
      with PFields3(Addr5)^ do
      begin
        Num50 := (Temp108.v - 1) * 3 + (Num51 - 1) shr 3 + 1;
        Num48 := Num51 mod 8;
        if Num48 = 0 then
        begin
          Num48 := 8;
        end;
        Temp105[Num50] := Temp105[Num50] or Temp83[Num48];
      end;
    end;
  end;

begin
  with PFields(Arg)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      FillChar(Value65, 512, 0);                                      { Initialise the work area. }
      with Temp31 do
      begin
        for Num42 := 1 to Num17 do
        begin
          for Temp99 := 1 to 20 do
          begin
            if GetApFax6(Num42, Temp32[Num46]) <> 0 then
            begin
              ApFaxClearBuffer2(Total27);
            end;
          end;
        end;
        if Value40 <> 0 then
        begin
          Num45 := 96;
        end
        else
        begin
          Num45 := 48;
        end;
        Num42 := 0;
        for Num47 := 1 to Temp84[Temp30] do
        begin
          Temp89 := Temp33[Num47];
          Temp26(Addr18)^[Arg2 * Num45 + Num42] := Temp105[Temp89 + 1];
          Temp26(Addr18)^[Arg2 * Num45 + Num42 + 1] := Temp105[Temp89 + 2];
          Temp26(Addr18)^[Arg2 * Num45 + Num42 + 2] := Temp105[Temp89 + 3];
          Inc(Num42, 3);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure RunApFax5(Arg: Pointer; Arg2: Byte);
var
  Temp89: Word;
  Num42: Word;
  Temp99: Word;
  Num39: Word;
  Num52: Word;
  Total28: Word;
  Num53: Word;
  Num54: TByteArray4;
  vEl: Longint absolute Num53;
  {$F+}
  procedure SetApFax6(InnerArg2: Word);
  begin
    with PFields(Arg)^ do
    begin
      with PFields2(Addr5)^ do
      begin
        Temp89 := InnerArg2 shr 3 + 1;
        Num42 := InnerArg2 mod 8 + 1;
        if Temp89 <= 1024 then
        begin
          Temp46(Addr19)^[Temp89] := Temp46(Addr19)^[Temp89] or Temp83[Num42];
        end;
      end;
    end;
  end;

  {$F+}
  function ApFaxClearBuffer3(InnerArg2: Longint): Byte;
  var
    Temp106: TByteArray5;
    Temp108: Temp4 absolute InnerArg2;
    Num51: Word absolute InnerArg2;
  begin
    with PFields(PPointer(Arg)^)^ do
    begin
      with Temp12 do
      begin
        Temp108.v := Word(Longint(Temp108.v) - QC);
        Num51 := Word(Longint(Num51) - QB - 1);
      end;
      Temp89 := (Temp108.v - 1) * Temp99 + Num51 shr 3 + 1;
      Num42 := Num51 mod 8 + 1;
      if Temp89 <= 1024 then
      begin
        ApFaxClearBuffer3 := Ord(Temp46(Addr7)^[Temp89] and Temp83[Num42] =
Temp83[Num42]);
      end
      else
      begin
        ApFaxClearBuffer3 := 0;
      end;
    end;
  end;

begin
  with PFields(PPointer(Arg)^)^ do
  begin
    with Temp14 do
    begin
      with Temp13 do
      begin
        QG := QD - QG;
        Temp99 := (QI + 7) shr 3;
        Num39 := (QE + 7) and 248;
        FillChar(PByte(Addr6)^, 2048, 0);                             { Initialise the work area. }
        for Num52 := 1 to Word(Longint(Num39) * QF) do
        begin
          Total28 := Num52 div Num39 + 1;
          Num53 := Num52 mod Num39 + 1;
          if (Longint(Total28)>QC) and (Longint(Total28)<=QJ + QC) and (Longint(
Num53)>QB) and (Longint(Num53)<=QH + QB) and (ApFaxClearBuffer3(vEl) <> 0) then
          begin
            SetApFax6(Num52);
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
function ApFaxReadBlock2(Arg2: Pointer): Longint;
var
  Num39: Longint;
  Num52: Word;
  Num54: TStr7;
  Value66: Byte;
  Dispatch4: TByteArray1;
  Temp109: Temp2 absolute Num54;
  Value67: Byte absolute Num54;
  vAb: Byte absolute Num52;
  vAi: Integer absolute Num52;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      Num52 := 1;
      repeat
        BlockRead(Temp34, Value66, 1);                                { Read the next block. }
        Temp109[Num52] := Value66;
        Inc(Num52);
      until (Value66 < 48) or (Value66 > 57);
    end;
  end;
  Num52 := Num52 - 2;
  Value67 := vAb;
  Val(Num54, Num39, vAi);
  ApFaxReadBlock2 := Num39;
end;

{$F+}
function ApFaxReadBlock3(Arg2: Pointer): Byte;
var
  Num42: TByteArray3;
  Temp99: Word;
  Num39: TByteArray2;
  Value68: Byte;
  Num52: Byte;
  vAstr: String absolute Num52;
  Num55: Word absolute Num42;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      ApFaxReadBlock3 := 0;
      BlockRead(Temp34, Value68, 3, Temp99);                          { Read the next block. }
      Num52 := 3;
      if vAstr<>#27')s' then
      begin
        Exit;
      end;
      Num55 := Word(ApFaxReadBlock2(Arg2));
      BlockRead(Temp34, Value41, 14, Temp99);
      if (Temp99 <> 14) or (IOResult <> 0) then
      begin
        Exit;
      end;
      Seek(Temp34, Num55 - 14 + FilePos(Temp34));                     { Position the file before the next transfer. }
    end;
  end;
  if IOResult <> 0 then
  begin
    Exit;
  end;
  ApFaxReadBlock3 := 1;
end;

{$F+}
function ApFaxReadBlock4(Arg2: Pointer): Byte;
var
  Num42: TByteArray3;
  Value69: Byte;
  Temp99: Byte;
  Num39: Word;
  Dispatch3: TByteArray8;
  TextBuf6: String absolute Temp99;
begin
  BlockRead(Temp48(PPointer(Arg2)^)^.v, Value69, 3, Num39);           { Read the next block. }
  Temp99 := 3;
  if TextBuf6=#27'*c' then
  begin
    ApFaxReadBlock4 := Byte(ApFaxReadBlock2(Arg2));
  end
  else
  begin
    ApFaxReadBlock4 := 0;
  end;
end;

{$F+}
function ApFaxReadBlock5(Arg2: Pointer): Byte;
var
  Num42: TByteArray3;
  Temp99: Word;
  Num39: TByteArray2;
  Value68: Byte;
  Num52: Byte;
  Num53: TByteArray4;
  vAstr: String absolute Num52;
  Num55: Word absolute Num42;
begin
  with PFields(PPointer(Arg2)^)^ do
  begin
    BlockRead(Temp15, Value68, 3, Temp99);                            { Read the next block. }
    Num52 := 3;
    if vAstr=#27'(s' then
    begin
      Num55 := Word(ApFaxReadBlock2(Arg2));
      BlockRead(Temp15, Value10, 16, Temp99);
      Num3 := Num55 - 16;
      ApFaxReadBlock5 := Ord((Temp99 = 16) and (IOResult = 0));
    end
    else
    begin
      ApFaxReadBlock5 := 0;
    end;
  end;
end;

{$F+}
function RunApFax6(Arg5: Pointer; Arg: TStr79; Arg2: Byte): Byte;
var
  Dispatch20: Word;
  Num56: Word;
  Dispatch21: Word;
  Temp110: Real;
  Idx9: Integer absolute Dispatch21;
  Temp111: Shortint absolute Arg2;
  {$F+}
  procedure ApFaxCloseClose8;
  var
    Num48: TByteArray4;
  begin
    with PFields(PPointer(Arg5)^)^ do
    begin
      Close(Temp15);                                                  { Release the file handle. }
      if IOResult <> 0 then
      begin
      end;
      UpdateAsynPr11(Value12, 1024);
      UpdateAsynPr11(Value13, 2048);
    end;
  end;

begin
  with PFields(Arg5)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      RunApFax6 := 0;
      Value40 := Arg2;
      Value39 := FileMode;
      FileMode := 64;
      Assign(Temp34, Arg);                                            { Associate the file with its DOS name. }
      Reset(Temp34, 1);
      FileMode := Value39;
      Dispatch20 := IOResult;
      if Dispatch20 <> 0 then
      begin
        UpdateAsynPro9(Dispatch20);
      end
      else
      begin
        Addr20 := nil;
        Addr19 := nil;
        if (GetAsynPr11(Value43, 1024) = 0) or (GetAsynPr11(Value44, 2048) = 0) then
        begin
          ApFaxCloseClose8;
          UpdateAsynPro9(8);
        end
        else
        begin
          UpdateAsynPro9(9971);
          if ApFaxReadBlock3(Arg5) = 0 then
          begin
            ApFaxCloseClose8;
          end
          else
          begin
            with Temp35 do
            begin
              QD := Swap(QD);
              QE := Swap(QE);
              Num10 := Swap(Num10);
              if (Value32 <> 0) or (Value34 <> 0) or ((Idx3 + 7) shr 3 * QF > 2048) then
              begin
                ApFaxCloseClose8;
              end
              else
              begin
                FillChar(PByte(Addr18)^, FaxArea8, 0);                { Initialise the work area. }
                with Temp36 do
                begin
                  Num18 := (Num11 + 7) shr 3;
                  Temp110 := (Idx4)/20.0;
                  for Idx9 := 1 to 20 do
                  begin
                    Temp32[Dispatch21] := Word(Round((Dispatch21) * Temp110));
                  end;
                  if Arg2 <> 0 then
                  begin
                    Temp110 := (Idx5)/32.0;
                  end
                  else
                  begin
                    Temp110 := (Idx5)/16.0;
                  end;
                  for Dispatch21 := 1 to Temp84[Temp111] do
                  begin
                    Temp33[Dispatch21] := Word(Round((Dispatch21 - 1) * Temp110) * 3);
                  end;
                end;
                repeat
                  Value42 := ApFaxReadBlock4(Arg5);
                  if Value42 <> 0 then
                  begin
                    if ApFaxReadBlock5(Arg5) = 0 then
                    begin
                      ApFaxCloseClose8;
                      Exit;
                    end;
                    with Temp37 do
                    begin
                      if Value46 = 0 then
                      begin
                        Num13 := Swap(Num13);
                        Num14 := Swap(Num14);
                        Num12 := Swap(Num12);
                        Num11 := Swap(Num11);
                      end;
                      if Value35 > 1 then
                      begin
                        ApFaxCloseClose8;
                        Exit;
                      end;
                    end;
                    if Num19 > 1024 then
                    begin
                      Num19 := 1024;
                    end;
                    { Read the next block. }
                    BlockRead(Temp34, PByte(Addr20)^, Num19, Num56);
                    Dispatch20 := IOResult;
                    if Num56 <> Num19 then
                    begin
                      Dispatch20 := 100;
                    end;
                    if Dispatch20 <> 0 then
                    begin
                      ApFaxCloseClose8;
                      UpdateAsynPro9(Dispatch20);
                      Exit;
                    end;
                    UpdateAsynPro9(9972);
                    if GetApFax5(Arg5, 0, 0) <> 0 then
                    begin
                      ApFaxCloseClose8;
                      UpdateAsynPro9(2926);
                      Exit;
                    end;
                    RunApFax5(Arg5, Value42);
                    RunApFax4(Arg5, Value42);
                  end;
                until Byte(Eof(Temp34)) <> 0;                         { Check for the end of the file. }
                ApFaxCloseClose8;
                UpdateAsynPro9(0);
                RunApFax6 := 1;
                Value37 := 1;
                Total19 := FaxArea10;
                if Arg2 <> 0 then
                begin
                  Value45 := 32;
                  Value38 := 96;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax59(Arg: Pointer; Arg2: Word);
var
  Num42: TByteArray4;
begin
  with PFields(PPointer(Arg)^)^ do
  begin
    QZ := Arg2;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax60(Arg: Pointer; Arg2: Byte);
var
  Num42: TByteArray4;
begin
  with PFields(PPointer(Arg)^)^ do
  begin
    QT := Arg2;
  end;
end;

{$F+}
procedure ApFaxClearApFax13(Arg2: Pointer);
var
  Num42: TByteArray4;
begin
  with PFields(PPointer(Arg2)^)^ do
  begin
    FillChar(Value5, 64, 0);                                          { Initialise the work area. }
    Move(FaxSignatureValue, Value5, 6);
    Total := 64;
    FillChar(Value6, 16, 0);
  end;
end;

{$F+}
function ApFaxWriteBlock(Arg3: Pointer; Arg2: TStr79): Word;
var
  Dispatch20: Word;
  Num56: Word;
  Num57: TByteArray4;
begin
  with PFields(PPointer(Arg3)^)^ do
  begin
    if Value7 = 0 then
    begin
      Arg2 := StriHelpGetStriHelp12(Arg2);
      Temp17 := StriHelpGetStriHelp8(StriHelpGetStriHelp7(Arg2))+ApFaxGetApFax23(StriHelpGetStriHelp5(Arg2), FileArea53);
    end
    else
    begin
      Arg2 := StriHelpGetStriHelp5(Arg2);
      Temp17 := StriHelpGetStriHelp8(TextBuf)+ApFaxGetApFax23(StriHelpGetStriHelp12(Arg2), FileArea53);
    end;
    Assign(Temp16, TextBuf2);                                         { Associate the file with its DOS name. }
    Rewrite(Temp16, 1);
    Dispatch20 := IOResult;
    if Dispatch20 = 0 then
    begin
      BlockWrite(Temp16, Value5, 64, Num56);
      Dispatch20 := IOResult;
      if (Dispatch20 = 0) and (Num56 <> 64) then
      begin
        Dispatch20 := 160;
      end;
    end;
  end;
  ApFaxWriteBlock := Dispatch20;
end;

{$F+}
function ApFaxWriteBlock2(Arg2: Pointer): Word;
var
  Num42: Word;
  Num39: Longint;
  Num52: Word;
  Num53: TByteArray4;
begin
  with PFields(PPointer(Arg2)^)^ do
  begin
    with Temp18 do
    begin
      QL := TextBuf3;
      QK := ApFaxReadDate;
    end;
    Num39 := FilePos(Temp16);                                         { Read the current record number. }
    Num42 := IOResult;
    if Num42 <> 0 then
    begin
    end
    else
    begin
      Seek(Temp16, 0);
      Num42 := IOResult;
      if Num42 <> 0 then
      begin
      end
      else
      begin
        BlockWrite(Temp16, Value5, 64, Num52);                        { Write the buffered data. }
        Num42 := IOResult;
        if (Num42 = 0) and (Num52 <> 64) then
        begin
          Num42 := 160;
        end;
        if Num42 <> 0 then
        begin
        end
        else
        begin
          Seek(Temp16, Num39);                                        { Position the file before the next transfer. }
          Num42 := IOResult;
        end;
      end;
    end;
  end;
  ApFaxWriteBlock2 := Num42;
end;

{$F+}
function ApFaxReadBlock7(Arg: Pointer; Arg2: Word): Word;
var
  Num42: Word;
  Temp99: Integer;
  Num52: Longint;
  Addr27: TByteArray16;
  Temp112: TByteArray4;
  Value70: Byte absolute Addr27;
  Total29: Longint absolute Addr27;
  Idx10: Integer absolute Arg2;
begin
  with PFields(PPointer(Arg)^)^ do
  begin
    if (Arg2 < 1) or (Arg2 > Num4) then
    begin
      ApFaxReadBlock7 := 65535;
    end
    else
    begin
      Num52 := Total;
      Seek(Temp16, Num52);                                            { Position the file before the next transfer. }
      Num42 := IOResult;
      if (Num42 <> 0) or (Arg2 = 1) then
      begin
      end
      else
      begin
        for Temp99 := 1 to Idx10 - 1 do
        begin
          BlockRead(Temp16, Value70, 16);
          Num42 := IOResult;                                          { Check the file operation. }
          if Num42 <> 0 then
          begin
            Break;
          end;
          Inc(Num52, Total29 + 16);
          Seek(Temp16, Num52);
          Num42 := IOResult;
          if Num42 <> 0 then
          begin
            Break;
          end;
        end;
      end;
      ApFaxReadBlock7 := Num42;
    end;
  end;
end;

{$F+}
function ApFaxWriteBlock3(Arg5: Pointer; Arg3: Word; var Arg2): Word;
var
  Num42: Word;
  Temp99: Word;
  Num52: Longint;
  Num53: TByteArray4;
begin
  with PFields(PPointer(Arg5)^)^ do
  begin
    Num52 := FilePos(Temp16);                                         { Read the current record number. }
    Num42 := IOResult;
    if Num42 <> 0 then
    begin
    end
    else
    begin
      Num42 := ApFaxReadBlock7(Arg5, Arg3);
      if Num42 <> 0 then
      begin
      end
      else
      begin
        BlockWrite(Temp16, Byte(Arg2), 16, Temp99);                   { Write the buffered data. }
        Num42 := IOResult;
        if (Num42 = 0) and (Temp99 <> 16) then
        begin
          Num42 := 160;
        end;
        if Num42 <> 0 then
        begin
        end
        else
        begin
          Seek(Temp16, Num52);                                        { Position the file before the next transfer. }
          Num42 := IOResult;
        end;
      end;
    end;
  end;
  ApFaxWriteBlock3 := Num42;
end;

{$F+}
procedure SetApFax9(Arg3: Pointer; Arg: Word; Arg2: Word);
var
  Num42: Longint;
  Value71: Byte absolute Num42;
begin
  with PFields(Arg3)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      Num42 := PLongint(Arg3)^;
      asm
        les di,dword ptr Value71
        mov ax,word ptr Arg
        xor dx,dx
        mov cx,word ptr es:[di+$A]
        mov si,cx
        jcxz @@Temp113
      @@Temp114:
        shl ax,1
        rcl dx,1
        loop @@Temp114
      @@Temp113:
        mov bx,word ptr es:[di+8]
        add si,word ptr Arg2
        mov cx,si
        shr cx,1
        shr cx,1
        shr cx,1
        add word ptr es:[di+8],cx
        and si,7
        mov word ptr es:[di+$A],si
        les di,dword ptr es:[di+$1E]
        add di,bx
        or word ptr es:[di],ax
        or byte ptr es:[di+2],dl
      end;
    end;
  end;
end;

{$F+}
procedure RunApFax7(Arg3: Pointer; Arg: Word; Arg2: Byte); assembler;
asm
  mov al,byte ptr Arg2
  mov bx,word ptr Arg
  cmp bx,$40
  jb @@Temp115
  or al,al
  je @@Temp116
  shr bx,1
  shr bx,1
  shr bx,1
  shr bx,1
  shr bx,1
  shr bx,1
  dec bx
  mov si,$57A
  call @@Temp117
  mov bx,word ptr Arg
  and bx,$3F
  mov si,$47A
  jmp @@Temp118
@@Temp116:
  shr bx,1
  shr bx,1
  shr bx,1
  shr bx,1
  shr bx,1
  shr bx,1
  dec bx
  mov si,$6E6
  call @@Temp117
  mov bx,word ptr Arg
  and bx,$3F
  mov si,$5E6
  jmp @@Temp118
@@Temp115:
  or al,al
  je @@Temp119
  mov si,$47A
  jmp @@Temp118
@@Temp119:
  mov si,$5E6
@@Temp118:
  call @@Temp117
  jmp @@Temp120
@@Temp117:
  shl bx,1
  shl bx,1
  les di,dword ptr Arg3
  push es
  push di
  push word ptr [bx+si]
  push word ptr [bx+si+2]
  call SetApFax9
  retn
@@Temp120:
end;

{$F+}
procedure ApFaxClearBuffer4(Arg3: Pointer; var Arg2);
var
  Temp89: Word;
  Num42: Word;
  Num39: Pointer;
  Value68: Byte;
  Num52: Byte;
  Value72: Byte;
  Total28: Byte;
  Num53: Word;
  Dispatch3: Word;
  Num54: Word;
  Value73: Byte absolute Num39;
  Value71: Byte absolute Num42;
  vBbool: Boolean absolute Value72;
  Value67: Byte absolute Num54;
  Value74: Byte absolute Dispatch3;
  vEb: Byte absolute Num53;
  Value75: Byte absolute Temp89;
  Total30: Longint absolute Num39;
begin
  with PFields(Arg3)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      FillChar(PByte(Addr21)^, QG + 1, 0);                            { Initialise the work area. }
      QG := 0;
      QI := 0;
      SetApFax9(Arg3, FaxArea13, FaxArea14);
      Total28 := Value48;
      Num39 := @Byte(Arg2);
      Num42 := Num20;
      asm
        les di,dword ptr Value73
        xor al,al
        mov cx,word ptr Value71
        shr cx,1
        shr cx,1
        shr cx,1
        cld
        repe scasb
      end;
      Num52 := 1;
      asm
        je @@Temp121
        mov byte ptr Num52,0
      @@Temp121:
      end;
      if Num52 <> 0 then
      begin
        RunApFax7(Arg3, Num42, 1);
      end
      else
      begin
        Dispatch3 := 1728;
        Num54 := Num21;
        if Num54 <> 0 then
        begin
          RunApFax7(Arg3, Num21, 1);
          RunApFax7(Arg3, 0, 0);
          Dec(Dispatch3, Num54);
        end;
        Num53 := 0;
        Value68 := PByte(Num39)^;
        vBbool := Value68 and 128 = 0;
        if Value72 <> 0 then
        begin
          Num52 := 1;
        end
        else
        begin
          RunApFax7(Arg3, 0, 1);
          Num52 := 0;
        end;
        Temp89 := 1;
        asm
          mov dl,byte ptr Value68
          mov dh,$40
          mov bh,byte ptr Value72
          mov cx,word ptr Value71
          sub cx,word ptr Value67
        @@Temp122:
          mov bl,1
          test dl,dh
          je @@Temp123
          dec bl
        @@Temp123:
          mov al,dh
          shr al,1
          jne @@Temp124
          inc word ptr Value73
          les di,dword ptr Value73
          mov dl,byte ptr es:[di]
          mov al,$80
        @@Temp124:
          mov dh,al
          cmp bh,bl
          jne @@Temp125
          cmp cx,1
          jne @@Temp126
          test byte ptr Total28,1
          je @@Temp125
          mov ax,word ptr Value74
          sub ax,word ptr vEb
          mov word ptr Value75,ax
          shr word ptr Value75,1
        @@Temp125:
          push bx
          push cx
          push dx
          test byte ptr Total28,1
          je @@Temp127
          shl word ptr Value75,1
        @@Temp127:
          mov ax,word ptr vEb
          add ax,word ptr Value75
          mov word ptr vEb,ax
          les di,dword ptr Arg3
          push es
          push di
          push word ptr Value75
          push word ptr Num52
          call RunApFax7
          pop dx
          pop cx
          pop bx
          xor byte ptr Num52,1
          mov word ptr Value75,0
          mov bh,bl
        @@Temp126:
          inc word ptr Value75
          loop @@Temp122
        end;
      end;
    end;
    Total30 := Total2;
  end;
  asm
    les di,dword ptr Value73
    mov ax,word ptr es:[di+8]
    add ax,2
    mov word ptr es:[di+8],ax
  end;
end;

{$F+}
procedure RunApFax8(var Arg3; Arg2: Pointer);
begin
  asm
    les di,dword ptr Arg2
    add di,word ptr FaxArea23Value
    mov cx,word ptr FaxArea24Value
    mov dx,word ptr FaxArea25Value
    cld
    push ds
    lds si,dword ptr Arg3
  @@Temp128:
    lodsb
    xor ah,ah
    ror ax,cl
    or word ptr es:[di],ax
    mov ax,dx
    cmp ax,8
    jb @@Temp129
    inc di
    sub dx,8
    jne @@Temp128
    jmp @@Temp130
  @@Temp129:
    sub dx,ax
    add cx,ax
    mov ax,cx
    shr ax,1
    shr ax,1
    shr ax,1
    add di,ax
    and cx,7
    or dx,dx
    jne @@Temp128
  @@Temp130:
    pop ds
    mov si,word ptr Arg2
    sub di,si
    mov word ptr FaxArea23Value,di
    mov word ptr FaxArea24Value,cx
  end;
end;

{$F+}
procedure RunApFax9(Arg6: Pointer; Arg7: String; Arg8: Byte; var Arg5; var Arg; Arg2: Byte);
var
  Num38: Word;
  Idx11: Integer;
  Temp90: TByteArray4;
  Num58: Word;
  Num59: Word;
  Num60: Word;
  Num61: Word;
  Idx12: Integer absolute Num58;
  Idx13: Integer absolute Num38;
  Value76: Byte absolute Num38;
  Num62: Word absolute Temp90;
  Num63: Word absolute Idx11;
  Value77: Byte absolute Arg7;
  Temp131: Temp2 absolute Arg7;
  {$F+}
  procedure ApFaxCopyData3;
  var
    TextBuf7: String;
    Num64: Word;
    Value78: Byte absolute TextBuf7;
    Temp132: Temp2 absolute TextBuf7;
  begin
    FillChar(Value78, 256, 32);                                       { Initialise the work area. }
    Value78 := 1;
    for Num64 := 1 to Value77 do
    begin
      if Temp131[Num64] = 9 then
      begin
        repeat
          Inc(Value78);
        until Value78 mod FaxArea4 = 1;
      end
      else
      begin
        Temp132[Value78] := Temp131[Num64];
        Inc(Value78);
      end;
    end;
    Dec(Value78);
    Arg7 := TextBuf7;
  end;

begin
  with PFields(Arg6)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      Word(Arg) := 0;
      if Value37 = 0 then
      begin
        Exit;
      end;
      with Temp38 do
      begin
        Num60 := Value33;
        Num59 := Value32;
        Num61 := Value31;
        FaxArea25 := Value36;
      end;
      Value77 := Value77;
      if Value77 = 0 then
      begin
        FillChar(Value50, 256, 0);                                    { Initialise the work area. }
        ApFaxClearBuffer4(Arg6, Value50);
        if Arg2 <> 0 then
        begin
          Temp2(Arg5)[Word(Arg)] := Value49;
          Temp2(Arg5)[Word(Arg) + 1] := QG shr 8;
          Inc(Word(Arg), 2);
        end;
        Move(PByte(Addr21)^, Temp2(Arg5)[Word(Arg)], QG);
        Inc(Word(Arg), QG);
      end
      else
      begin
        ApFaxCopyData3;
        Num58 := Num21 div FaxArea25;
        Num38 := Word(Longint(Num20 div FaxArea25) - Idx12);
        if Value77 > Idx13 then
        begin
          Value77 := Value76;
        end;
        Num62 := (Arg8 - 1) * Num59;
        FillChar(Value50, 256, 0);                                    { Initialise the work area. }
        FaxArea23 := 0;
        FaxArea24 := 0;
        for Idx11 := 1 to Value77 do
        begin
          RunApFax8(Temp26(Addr18)^[Temp131[Num63] * Num61 + Num62], @Value50);
        end;
        ApFaxClearBuffer4(Arg6, Value50);
        if Arg2 <> 0 then
        begin
          Temp2(Arg5)[Word(Arg)] := Value49;
          Temp2(Arg5)[Word(Arg) + 1] := QG shr 8;
          Inc(Word(Arg), 2);
        end;
        if Word(Arg) + QG <= 2048 then
        begin
          Move(PByte(Addr21)^, Temp2(Arg5)[Word(Arg)], QG);           { Copy the data to the destination. }
          Inc(Word(Arg), QG);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxCopyData4(Arg4: Pointer; var Arg3; var Arg2);
var
  Temp89: Integer;
begin
  with PFields(Arg4)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      ApFaxClearApFax11(Addr5);
      for Temp89 := 1 to 6 do
      begin
        SetApFax9(Arg4, FaxArea11, FaxArea12);
      end;
      Move(PByte(Addr21)^, Byte(Arg3), QG);                           { Copy the data to the destination. }
      Word(Arg2) := QG;
    end;
  end;
end;

{$F+}
function ApFaxWriteBlock4(Arg4: Pointer; var Arg3; Arg: Word; Arg2: Byte): Byte;
var
  Num42: TByteArray3;
  Num39: TByteArray4;
  Num55: Word absolute Num42;
begin
  with PFields(PPointer(Arg4)^)^ do
  begin
    BlockWrite(Temp16, Byte(Arg3), Arg, Num55);                       { Write the buffered data. }
    ApFaxWriteBlock4 := Ord((IOResult = 0) and (Num55 = Arg));
    if Arg2 <> 0 then
    begin
      Inc(Total5, Arg);
    end;
  end;
end;

{$F+}
function ApFaxGetApFax28(Arg5: Pointer; var Arg; Arg2: Word): Byte;
var
  Temp89: TByteArray1;
  Value63: Byte absolute Arg2;
begin
  with PFields(Arg5)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      ApFaxGetApFax28 := Ord((ApFaxWriteBlock4(Arg5, Value63, 2, 1) <> 0) and (ApFaxWriteBlock4(Arg5, Byte(Arg), Arg2, 1)
  <> 0));
    end;
  end;
end;

{$F+}
function ApFaxCopyData5(Arg: Pointer; Arg2: Word): Byte;
var
  Num42: TByteArray3;
  Temp99: Word;
  Num55: Word absolute Num42;
  Value79: Byte absolute Temp99;
begin
  with PFields(Arg)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      ApFaxClearApFax11(Addr5);
      Temp99 := 4;
      for Num55 := 1 to Arg2 do
      begin
        Move(Value79, Temp26(Addr21)^[QG], 2);                        { Copy the data to the destination. }
        Inc(QG, 2);
        SetApFax9(Arg, FaxArea11, FaxArea12);
        RunApFax7(Arg, Num20, 1);
        Inc(QG);
        QI := 0;
      end;
      ApFaxCopyData5 := ApFaxWriteBlock4(Arg, PByte(Addr21)^, Arg2 shl 1 * 3, 1);
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax61(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 264) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      Addr8 := nil;
      ApFaxClearApFax12(Value);
      if Total2=0 then
      begin
        UpdateAsynPro9(8);
        ApFaxUpdateApFax62(Byte(Arg2));
      end
      else if GetAsynPr11(Value14, 8192) = 0 then
      begin
        UpdateAsynPro9(8);
        ApFaxUpdateApFax62(Byte(Arg2));
      end
      else
      begin
        UpdateAsynPro9(0);
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax62(var Arg2);
begin
  with PFields(Pointer(Arg2))^ do
  begin
    ApFaxUpdateApFax51(Value);
    UpdateAsynPr11(Value14, 8192);
  end;
  UpdateAsynPr11(Byte(Arg2), 264);
end;

{$F+}
function ApFaxSetReset7(Arg2: Pointer): Word;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      Assign(Temp19, TextBuf4);                                       { Associate the file with its DOS name. }
    end;
    SetTextBuf(Temp19, PByte(Addr8)^, 8192);
    Reset(Temp19);
  end;
  ApFaxSetReset7 := IOResult;
end;

{$F+}
procedure ApFaxCloseClose9(Arg3: Pointer; Arg2: TStr79);
label Branch;
var
  Num65: Integer;
  Dispatch20: Integer;
  Value80: Byte;
  Num56: Byte;
  Dispatch21: Word;
  TextBuf8: String;
  Num66: Word absolute Num65;
  Value81: Byte absolute TextBuf8;
  Temp133: Temp3 absolute TextBuf8;
  Value82: Byte absolute Dispatch20;
  Value83: Byte absolute Dispatch21;
begin
  with PFields(Arg3)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      ApFaxClearApFax13(Arg3);
      Num23 := 0;
      Temp41 := StriHelpGetStriHelp12(Arg2);
      Temp41 := StriHelpGetStriHelp2(TextBuf4, 'TXT');
      if (Value37 = 0) and (ApFaxReadBlock(Arg3, 48, Value51) = 0) then
      begin
        UpdateAsynPro9(9803);
      end
      else
      begin
        UpdateAsynPro9(0);
        if GetApFax5(Arg3, 1, 0) <> 0 then
        begin
          UpdateAsynPro9(2926);
        end
        else
        begin
          UpdateAsynPro9(ApFaxSetReset7(Arg3));
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            if GetApFax5(Arg3, 0, 1) <> 0 then
            begin
            end;
          end
          else
          begin
            UpdateAsynPro9(ApFaxWriteBlock(Arg3, Arg2));
            if AsynPro9GetAsynPro95 = 0 then
            begin
              Num56 := 0;
              while True do
              begin
                Inc(Num23);
                Total20 := 1;
                FillChar(Value52, 16, 0);                             { Initialise the work area. }
                with Temp39 do
                begin
                  Num15 := 4;
                  if Value51 <> 0 then
                  begin
                    Num15 := Num15 or 1;
                  end;
                end;
                if ApFaxWriteBlock4(Arg3, Value52, 16, 0) = 0 then
                begin
                  UpdateAsynPro9(160);
                  Break;
                end;
                Value80 := 0;
                Num66 := 0;
                if (Num22 <> 0) and (ApFaxCopyData5(Arg3, Num22) = 0) then
                begin
                  UpdateAsynPro9(160);
                  Break;
                end;
                { Check for the end of the file. }
                while (Byte(Eof(Temp19)) = 0) and (Value80 = 0) do
                begin
                  if Num56 = 0 then
                  begin
                    ReadLn(Temp19, TextBuf8);
                  end;
                  Num56 := 0;
                  if IOResult <> 0 then
                  begin
                    UpdateAsynPro9(161);
                    goto Branch;
                  end;
                  if (Value81 <> 0) and (Temp133.v = 12) then
                  begin
                    Value80 := 1;
                    Delete(TextBuf8, 1, 1);                           { Remove characters from the string. }
                    Num56 := 1;
                  end
                  else
                  begin
                    for Dispatch20 := 1 to Value45 do
                    begin
                      RunApFax9(Arg3, TextBuf8, Value82, PByte(Addr22)^, Value83, 1);
                      if ApFaxWriteBlock4(Arg3, PByte(Addr22)^, Dispatch21, 1) = 0 then
                      begin
                        UpdateAsynPro9(160);
                        goto Branch;
                      end;
                    end;
                    Inc(Total20);
                    Inc(Num66);
                    if (Idx6 > 0) and (Num65 >= Idx6) then
                    begin
                      Value80 := 1;
                    end;
                    if GetApFax5(Arg3, 0, 0) <> 0 then
                    begin
                      UpdateAsynPro9(2926);
                      goto Branch;
                    end;
                  end;
                end;
                { Check for the end of the file. }
                if (Byte(Eof(Temp19)) <> 0) and (Idx6 > 0) and (Num65 < Idx6) then
                begin
                  for Dispatch20 := Num65 to Idx6 - 1 do
                  begin
                    if ApFaxCopyData5(Arg3, Value45) = 0 then
                    begin
                      UpdateAsynPro9(160);
                      goto Branch;
                    end;
                  end;
                end;
                ApFaxCopyData4(Arg3, PByte(Addr22)^, Value83);
                if ApFaxGetApFax28(Arg3, PByte(Addr22)^, Dispatch21) = 0 then
                begin
                  UpdateAsynPro9(160);
                  Break;
                end;
                if GetApFax5(Arg3, 0, 0) <> 0 then
                begin
                  UpdateAsynPro9(2926);
                  Break;
                end;
                Inc(Num24);
                if ApFaxWriteBlock3(Arg3, Num24, Value52) <> 0 then
                begin
                  UpdateAsynPro9(160);
                  Break;
                end;
                if Byte(Eof(Temp19)) <> 0 then                        { Check for the end of the file. }
                begin
                  if ApFaxWriteBlock2(Arg3) <> 0 then
                  begin
                    UpdateAsynPro9(160);
                    Break;
                  end;
                  Close(Temp40);
                  if IOResult = 0 then
                  begin
                  end;
                  Close(Temp19);                                      { Release the file handle. }
                  if IOResult = 0 then
                  begin
                  end;
                  UpdateAsynPro9(0);
                  if GetApFax5(Arg3, 0, 1) <> 0 then
                  begin
                  end;
                  Exit;
                end;
              end;
            end;
            Branch:
            Close(Temp40);                                            { Release the file handle. }
            if IOResult = 0 then
            begin
            end;
            Erase(Temp40);
            if IOResult = 0 then
            begin
            end;
            Close(Temp19);
            if IOResult = 0 then
            begin
            end;
            if GetApFax5(Arg3, 0, 1) <> 0 then
            begin
            end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxClearApFax14(var Arg2);
begin
  Pointer(Arg2) := nil;
  if GetAsynPr11(Byte(Arg2), 270) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      Addr9 := nil;
      if GetAsynPr11(Value15, 8192) = 0 then
      begin
        ApFaxUpdateApFax63(Byte(Arg2));
      end
      else
      begin
        FillChar(Value16, 128, 0);                                    { Initialise the work area. }
        UpdateAsynPro9(0);
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax63(var Arg2);
var
  Num42: TByteArray4;
begin
  UpdateAsynPr11(Temp50(Pointer(Arg2))^.v, 8192);
  UpdateAsynPr11(Byte(Arg2), 270);
end;

{$F+}
function GetApFax8(Arg2: Pointer): Byte;
var
  Temp89: TByteArray1;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        GetApFax8 := 0;
        with Temp52 do
        begin
          if (Value56 <> 10) or (Value57 <> 1) then
          begin
            Exit;
          end;
          if Value35 <> 1 then
          begin
            Exit;
          end;
          if Num11 - Num16 > Num20 then
          begin
            Exit;
          end;
        end;
      end;
    end;
  end;
  GetApFax8 := 1;
end;

{$F+}
procedure ApFaxReadBlock8(Arg3: Pointer; var Arg2);
var
  Temp89: Word;
  Value84: Byte;
  Num42: Byte;
  Value69: Byte;
  Temp99: Byte;
  Idx7: Integer absolute Temp89;
  Temp134: Boolean absolute Temp99;
begin
  with PFields(Arg3)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        UpdateAsynPro9(0);
        Value69 := 0;
        Temp89 := 0;
        while (Total24>0) and (Longint(Idx7)<Num32) do
        begin
          if Num31 >= Num30 then
          begin
            BlockRead(Temp53, PByte(Addr25)^, 8192, Num30);           { Read the next block. }
            UpdateAsynPro9(IOResult);
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              Break;
            end;
            if Num30>Total24 then
            begin
              Num30 := Num33;
            end;
            Num31 := 0;
          end;
          Value84 := Temp26(Addr25)^[Num31];
          Inc(Num31);
          if Value69 <> 0 then
          begin
            Value84 := not Value84;
            if Num42 + Idx7 < 2048 then
            begin
              if Value59 <= 3 then
              begin
                Temp134 := Longint(Num42 + Idx7)<=Num15;
              end
              else
              begin
                Temp99 := 1;
              end;
              if Temp99 <> 0 then
              begin
                FillChar(Temp2(Arg2)[Temp89], Num42, Value84);        { Initialise the work area. }
              end;
            end;
            Inc(Temp89, Num42);
            Value69 := 0;
          end
          else if Value84 and 192 = 192 then
          begin
            Num42 := Value84 and 63;
            Value69 := 1;
          end
          else
          begin
            if Idx7 < 2048 then
            begin
              Temp2(Arg2)[Temp89] := not Value84;
            end;
            Inc(Temp89);
          end;
          Dec(Total24);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxClearApFax15(Arg2: Pointer);
var
  Temp89: Word;
  Num42: Word;
  Temp99: Word;
  Num39: Word;
  Idx7: Integer absolute Temp89;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        if GetApFax8(Arg2) = 0 then
        begin
          UpdateAsynPro9(9973);
        end
        else
        begin
          with Temp54 do
          begin
            Num42 := Num11 - Num16 + 1;
          end;
          if FlagIsSet(Num25, 1) <> 0 then                            { Test the selected bits. }
          begin
            Temp42 := (Value51 = 0) and (Num42 shl 1 <= Num20 - Num21);
          end;
          Temp99 := 0;
          if (FlagIsSet(Num25, 2) <> 0) and (Num20 - Num42 >= 16) then
          begin
            if Value48 <> 0 then
            begin
              Temp99 := (Num20 - Num42 shl 1) shr 5;
            end
            else
            begin
              Temp99 := (Num20 - Num42) shr 4;
            end;
          end;
          FillChar(Value52, 16, 0);                                   { Initialise the work area. }
          with Temp43 do
          begin
            Num16 := 4;
            if Value51 <> 0 then
            begin
              Num16 := Num16 or 1;
            end;
          end;
          if ApFaxWriteBlock4(Arg2, Value52, 16, 0) = 0 then
          begin
            UpdateAsynPro9(160);
          end
          else if (Num22 <> 0) and (ApFaxCopyData5(Arg2, Num22) = 0) then
          begin
            UpdateAsynPro9(160);
          end
          else
          begin
            Temp89 := 0;
            Total25 := -65535;
            while (Total24>0) and (AsynPro9GetAsynPro95 = 0) and (Num30 <> 0) do
            begin
              FillChar(PByte(Addr22)^, 2048, 0);                      { Initialise the work area. }
              ApFaxReadBlock8(Arg2, PByte(Addr22)^);
              if Num30 <> 0 then
              begin
                Num39 := Num42 shr 3;
                if (Temp99 <> 0) and (Temp99 + Num39 < 2048) then
                begin
                  Move(PByte(Addr22)^, Temp26(Addr22)^[Temp99], Num42 shr 3);
                  FillChar(PByte(Addr22)^, Temp99, 0);
                end;
                ApFaxClearBuffer4(Arg2, PByte(Addr22)^);
                if ApFaxGetApFax28(Arg2, PByte(Addr21)^, QG) = 0 then
                begin
                  UpdateAsynPro9(160);
                  Break;
                end;
                Inc(Temp89);
                if Longint(Idx7)>=FaxArea then
                begin
                  Inc(Total20);
                  Temp89 := 0;
                  if GetApFax5(Arg2, 0, 0) <> 0 then
                  begin
                    UpdateAsynPro9(2926);
                    Break;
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

{$F+}
function ApFaxSetReset8(Arg2: Pointer): Word;
var
  Num42: Word;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        Value39 := FileMode;
        FileMode := 64;
        Assign(Temp53, TextBuf4);                                     { Associate the file with its DOS name. }
        Reset(Temp53, 1);
        FileMode := Value39;
        Num42 := IOResult;
        if Num42 = 0 then
        begin
          BlockRead(Temp53, Value58, 128);
          Num42 := IOResult;
        end;
        if Num42 = 0 then
        begin
          Total24 := FileSize(Temp53) - 128;                          { Get the file length in records. }
        end;
        with Temp55 do
        begin
          Num15 := (Num35 - Num34 + 1) shr 3;
        end;
      end;
    end;
  end;
  ApFaxSetReset8 := Num42;
end;

{$F+}
procedure ApFaxUpdateApFax64(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 8) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      Addr8 := nil;
      Addr5 := nil;
      ApFaxClearApFax14(Value14);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        ApFaxUpdateApFax65(Byte(Arg2));
      end
      else
      begin
        ApFaxClearApFax12(Value);
        if Total2=0 then
        begin
          ApFaxUpdateApFax65(Byte(Arg2));
          UpdateAsynPro9(8);
        end
        else
        begin
          UpdateAsynPro9(0);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax65(var Arg2);
begin
  with PFields(Pointer(Arg2))^ do
  begin
    ApFaxUpdateApFax63(Value14);
    ApFaxUpdateApFax51(Value);
  end;
  UpdateAsynPr11(Byte(Arg2), 8);
end;

{$F+}
procedure ApFaxCloseClose10(Arg3: Pointer; Arg2: TStr79);
var
  Num65: Word;
  Value85: Byte absolute Num65;
begin
  with PFields(Arg3)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        ApFaxClearApFax13(Arg3);
        Num23 := 1;
        Temp41 := StriHelpGetStriHelp12(Arg2);
        Temp41 := StriHelpGetStriHelp2(TextBuf4, 'PCX');
        UpdateAsynPro9(0);
        if GetApFax5(Arg3, 1, 0) <> 0 then
        begin
          UpdateAsynPro9(2926);
        end
        else
        begin
          UpdateAsynPro9(ApFaxSetReset8(Arg3));
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            if GetApFax5(Arg3, 0, 1) <> 0 then
            begin
            end;
          end
          else
          begin
            UpdateAsynPro9(ApFaxWriteBlock(Arg3, Arg2));
            if AsynPro9GetAsynPro95 = 0 then
            begin
              ApFaxClearApFax15(Arg3);
              if AsynPro9GetAsynPro95 = 0 then
              begin
                ApFaxCopyData4(Arg3, PByte(Addr22)^, Value85);
                if ApFaxGetApFax28(Arg3, PByte(Addr22)^, Num65) = 0 then
                begin
                  UpdateAsynPro9(160);
                end
                else
                begin
                  Inc(Num24);
                  if ApFaxWriteBlock3(Arg3, Num24, Value52) <> 0 then
                  begin
                    UpdateAsynPro9(160);
                  end
                  else if ApFaxWriteBlock2(Arg3) <> 0 then
                  begin
                    UpdateAsynPro9(160);
                  end
                  else if GetApFax5(Arg3, 0, 0) <> 0 then
                  begin
                    UpdateAsynPro9(2926);
                  end
                  else
                  begin
                    UpdateAsynPro9(0);
                    Close(Temp53);                                    { Release the file handle. }
                    if IOResult = 0 then
                    begin
                    end;
                    Close(Temp40);
                    if IOResult = 0 then
                    begin
                    end;
                    Value48 := 0;
                    Exit;
                  end;
                end;
              end;
            end;
            Close(Temp40);                                            { Release the file handle. }
            Erase(Temp40);
            if IOResult = 0 then
            begin
            end;
            Close(Temp53);
            if IOResult = 0 then
            begin
            end;
            if GetApFax5(Arg3, 0, 1) <> 0 then
            begin
            end;
            Value48 := 0;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax66(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 8206) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      Addr8 := nil;
      Addr5 := nil;
      ApFaxClearApFax14(Value14);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        ApFaxUpdateApFax67(Byte(Arg2));
      end
      else
      begin
        ApFaxClearApFax12(Value);
        if Total2=0 then
        begin
          ApFaxUpdateApFax65(Byte(Arg2));
          UpdateAsynPro9(8);
        end
        else
        begin
          UpdateAsynPro9(0);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax67(var Arg2);
begin
  with PFields(Pointer(Arg2))^ do
  begin
    ApFaxUpdateApFax63(Value14);
    ApFaxUpdateApFax51(Value);
  end;
  UpdateAsynPr11(Byte(Arg2), 8206);
end;

{$F+}
function ApFaxReadBlock10(Arg2: Pointer): Word;
var
  Num42: Word;
  Temp99: Word;
  Num39: Word;
  Num52: Word;
  Total28: Word;
  Dispatch3: Longint;
  Dispatch4: Longint;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        Value39 := FileMode;
        FileMode := 64;
        Assign(Temp53, TextBuf4);                                     { Associate the file with its DOS name. }
        Reset(Temp53, 1);
        FileMode := Value39;
        Num42 := IOResult;
        if Num42 = 0 then
        begin
          BlockRead(Temp53, Value17, 4100, Temp99);
          Dispatch4 := FileSize(Temp53);
          Num42 := IOResult;
          if Num42 = 0 then
          begin
            Num5 := 1;
            while Temp20[Num5]<>0 do
            begin
              Inc(Num5);
            end;
            Dec(Num5);
            Move(Value18, Value19, Num5 shl 2);                       { Copy the data to the destination. }
            if Num5 > 1 then
            begin
              repeat
                Dispatch3 := Total7;
                for Num52 := 2 to Num5 do
                begin
                  Total28 := Num52 - 1;
                  if Temp21[Total28]>Temp21[Num52] then
                  begin
                    Dispatch3 := Temp21[Total28];
                    Temp21[Total28] := Temp21[Num52];
                    Temp21[Num52] := Dispatch3;
                  end;
                end;
              until Dispatch3=Total7;
              for Num39 := 1 to Num5 - 1 do
              begin
                Temp21[Num39] := Temp21[Num39 + 1] - Temp21[Num39];
              end;
              Temp21[Num5] := Dispatch4 - Temp21[Num5];
            end
            else
            begin
              Total7 := FileSize(Temp53) - Total6 + 1;                { Get the file length in records. }
            end;
          end;
        end;
      end;
    end;
  end;
  ApFaxReadBlock10 := Num42;
end;

{$F+}
procedure ApFaxCloseClose11(Arg3: Pointer; Arg2: TStr79);
label Branch2;
var
  Num65: Word;
  Value85: Byte absolute Num65;
begin
  with PFields(Arg3)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        ApFaxClearApFax13(Arg3);
        Temp41 := StriHelpGetStriHelp12(Arg2);
        Temp41 := StriHelpGetStriHelp2(TextBuf4, 'DCX');
        UpdateAsynPro9(0);
        if GetApFax5(Arg3, 1, 0) <> 0 then
        begin
          UpdateAsynPro9(2926);
        end
        else
        begin
          UpdateAsynPro9(ApFaxReadBlock10(Arg3));
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            if GetApFax5(Arg3, 0, 1) <> 0 then
            begin
            end;
          end
          else if Total8<>987654321 then
          begin
            UpdateAsynPro9(9973);
          end
          else
          begin
            UpdateAsynPro9(ApFaxWriteBlock(Arg3, Arg2));
            if AsynPro9GetAsynPro95 = 0 then
            begin
              Num23 := 1;
              while Temp20[Num23]<>0 do
              begin
                Total20 := 1;
                if GetApFax5(Arg3, 0, 0) <> 0 then
                begin
                  UpdateAsynPro9(2926);
                  goto Branch2;
                end;
                Seek(Temp53, Temp20[Num23]);                          { Position the file before the next transfer. }
                BlockRead(Temp53, Value58, 128);
                UpdateAsynPro9(IOResult);
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  goto Branch2;
                end;
                Total24 := Temp21[Num23] - 128;
                ApFaxClearApFax15(Arg3);
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  goto Branch2;
                end;
                ApFaxCopyData4(Arg3, PByte(Addr22)^, Value85);
                if ApFaxGetApFax28(Arg3, PByte(Addr22)^, Num65) = 0 then
                begin
                  UpdateAsynPro9(160);
                  goto Branch2;
                end;
                Inc(Num24);
                if ApFaxWriteBlock3(Arg3, Num24, Value52) <> 0 then
                begin
                  UpdateAsynPro9(160);
                  goto Branch2;
                end;
                Inc(Num23);
              end;
              Dec(Num23);
              UpdateAsynPro9(ApFaxWriteBlock2(Arg3));
              if AsynPro9GetAsynPro95 <> 0 then
              begin
              end
              else
              begin
                Close(Temp53);                                        { Release the file handle. }
                if IOResult = 0 then
                begin
                end;
                Close(Temp40);
                if IOResult = 0 then
                begin
                end;
                UpdateAsynPro9(0);
                Value48 := 0;
                if GetApFax5(Arg3, 0, 1) <> 0 then
                begin
                end;
                Exit;
              end;
            end;
            Branch2:
            Close(Temp53);                                            { Release the file handle. }
            if IOResult = 0 then
            begin
            end;
            Close(Temp40);
            if IOResult = 0 then
            begin
            end;
            Erase(Temp40);
            if IOResult = 0 then
            begin
            end;
            Value48 := 0;
            if GetApFax5(Arg3, 0, 1) <> 0 then
            begin
            end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax68(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 180) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      Addr14 := nil;
      ApFaxClearApFax12(Value);
      if Total2=0 then
      begin
        ApFaxUpdateApFax69(Byte(Arg2));
        UpdateAsynPro9(8);
      end
      else if GetAsynPr11(Value20, 8192) = 0 then
      begin
        UpdateAsynPro9(8);
        ApFaxUpdateApFax69(Byte(Arg2));
      end
      else
      begin
        QV := 0;
        Num2 := 0;
        Num3 := 0;
        QW := 0;
        QX := 1;
        QY := 0;
        Addr10 := nil;
        Addr11 := nil;
        Addr12 := nil;
        Addr13 := nil;
        UpdateAsynPro9(0);
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax69(var Arg2);
begin
  with PFields(Pointer(Arg2))^ do
  begin
    ApFaxUpdateApFax51(Value);
    UpdateAsynPr11(Value20, 8192);
  end;
  UpdateAsynPr11(Byte(Arg2), 180);
end;

{$F+}
function ApFaxSetReset9(Arg2: Pointer): Word;
var
  Num42: Word;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      QU := 0;
      QO := 65535;
      Value39 := FileMode;
      FileMode := 64;
      Assign(Temp22, TextBuf4);                                       { Associate the file with its DOS name. }
      Reset(Temp22, 1);
      FileMode := Value39;
    end;
  end;
  Num42 := IOResult;
  ApFaxSetReset9 := Num42;
end;

{$F+}
function ApFaxSeekFile(Arg3: Pointer; Arg2: Longint): Byte;
var
  Temp89: TByteArray1;
begin
  with PFields(Arg3)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      Seek(Temp22, Arg2);                                             { Position the file before the next transfer. }
      UpdateAsynPro9(IOResult);
      ApFaxSeekFile := Ord(AsynPro9GetAsynPro95 = 0);
      QU := 0;
      QO := 999;
    end;
  end;
end;

{$F+}
function ApFaxReadApFax6(Arg2: Pointer): Byte;
var
  Temp89: TByteArray1;
begin
  with PFields(Arg2)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      UpdateAsynPro9(0);
      if QO >= QU then
      begin
        BlockRead(Temp22, PByte(Addr14)^, 8192, QU);                  { Read the next block. }
        UpdateAsynPro9(IOResult);
        QO := 0;
      end;
      ApFaxReadApFax6 := Temp26(Addr14)^[QO];
      Inc(QO);
    end;
  end;
end;

{$F+}
function ApFaxGetApFax29(Arg2: Pointer): Word;
var
  Value84: Byte;
  Num42: Byte;
begin
  with PFields(Arg2)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      Value84 := ApFaxReadApFax6(Arg2);
      Num42 := ApFaxReadApFax6(Arg2);
      if Value14 <> 0 then
      begin
        ApFaxGetApFax29 := Value84 + Num42 shl 8;
      end
      else
      begin
        ApFaxGetApFax29 := Num42 + Value84 shl 8;
      end;
    end;
  end;
end;

{$F+}
function ApFaxGetApFax30(Arg2: Pointer): Longint;
var
  Value69: Byte;
  Temp99: Byte;
  Value86: Byte;
  Num39: Byte;
begin
  with PFields(Arg2)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      Value69 := ApFaxReadApFax6(Arg2);
      Temp99 := ApFaxReadApFax6(Arg2);
      Value86 := ApFaxReadApFax6(Arg2);
      Num39 := ApFaxReadApFax6(Arg2);
      if Value14 <> 0 then
      begin
        ApFaxGetApFax30 := Value69 + (Longint(Num39) shl 24 + Longint(Value86) shl 16 + Longint(Temp99) shl 8);
      end
      else
      begin
        ApFaxGetApFax30 := Num39 + (Longint(Value69) shl 24 + Longint(Temp99) shl 16 + Longint(Value86) shl 8);
      end;
    end;
  end;
end;

{$F+}
function GetApFax11(Arg2: Pointer): Byte;
var
  Temp89: Byte;
  Value84: Byte;
  Num39: TByteArray5;
  Total30: Longint absolute Num39;
begin
  with PFields(Arg2)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      GetApFax11 := 0;
      Temp89 := ApFaxReadApFax6(Arg2);
      Value84 := ApFaxReadApFax6(Arg2);
      if (Temp89 = 73) and (Value84 = 73) then
      begin
        Value14 := 1;
      end
      else if (Temp89 = 77) and (Value84 = 77) then
      begin
        Value14 := 0;
      end
      else
      begin
        Exit;
      end;
      QP := ApFaxGetApFax29(Arg2);
      if QP <> 42 then
      begin
        Exit;
      end;
    end;
  end;
  Total30 := ApFaxGetApFax30(Arg2);
  if (Total30>0) and (ApFaxSeekFile(Arg2, Total30) <> 0) then
  begin
    GetApFax11 := 1;
  end;
end;

{$F+}
function RunApFax10(Arg2: Pointer): Longint;
var
  Temp99: Word;
  Num39: Word;
  Total28: Longint;
  Dispatch3: Longint;
  Num67: Word absolute Dispatch3;
  {$F+}
  function ApFaxGetApFax31(InnerArg2: Word): Word;
  begin
    with PFields(Arg2)^ do
    begin
      with PFields3(Addr5)^ do
      begin
        if InnerArg2 and 7 <> 0 then
        begin
          ApFaxGetApFax31 := InnerArg2 shr 3 + 1;
        end
        else
        begin
          ApFaxGetApFax31 := InnerArg2 shr 3;
        end;
      end;
    end;
  end;

begin
  with PFields(Arg2)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      if AsynPro9GetAsynPro95 = 0 then
      begin
        Temp99 := ApFaxGetApFax29(Arg2);
        Num39 := ApFaxGetApFax29(Arg2);
        case Num39 of
          3:
            begin
              Total28 := ApFaxGetApFax29(Arg2);
              if ApFaxGetApFax29(Arg2) = 0 then
              begin
              end;
              Dispatch3 := ApFaxGetApFax29(Arg2);
              if ApFaxGetApFax29(Arg2) = 0 then
              begin
              end;
            end;
          4:
            begin
              Total28 := ApFaxGetApFax30(Arg2);
              Dispatch3 := ApFaxGetApFax30(Arg2);
            end;
        else
          Total28 := ApFaxGetApFax30(Arg2);
          Dispatch3 := ApFaxGetApFax30(Arg2);
        end;
        case Temp99 of
          255:
            begin
              QV := Num67;
            end;
          256:
            begin
              Num2 := Num67;
              Num3 := ApFaxGetApFax31(Num2) - 1;
              Value21 := Temp85[Num2 mod 8];
            end;
          257:
            begin
              QW := Num67;
            end;
          278:
            begin
              if Num39 = 4 then
              begin
                Total9 := Dispatch3;
              end
              else
              begin
                Total9 := Dispatch3 and 65535;
              end;
            end;
          273:
            begin
              if Num39 = 4 then
              begin
                Total10 := Dispatch3;
                Total11 := Total28;
              end
              else
              begin
                Total10 := Dispatch3 and 65535;
                Total11 := Total28 and 65535;
              end;
            end;
          259:
            begin
              QX := Num67;
              if (QX <> 1) and (QX <> 32773) then
              begin
                UpdateAsynPro9(9973);
              end;
            end;
          262:
            begin
              QY := Num67;
            end;
          258:
            begin
              if Dispatch3<>1 then
              begin
                UpdateAsynPro9(9973);
              end;
            end;
          279:
            begin
              Total12 := Dispatch3;
            end;
        else
        end;
        RunApFax10 := Total28;
      end;
    end;
  end;
end;

{$F+}
function ApFaxCheckStatus(Arg2: Pointer): Byte;
var
  Num42: TByteArray3;
  Temp99: Word;
  Num55: Word absolute Num42;
begin
  with PFields(Arg2)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      ApFaxCheckStatus := 0;
      Num55 := ApFaxGetApFax29(Arg2);
      for Temp99 := 1 to Num55 do
      begin
        if RunApFax10(Arg2)=0 then
        begin
        end;
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          Exit;
        end;
      end;
      if (Num2 = 0) or (QW = 0) or (Total10=0) then
      begin
        Exit;
      end;
    end;
  end;
  ApFaxCheckStatus := 1;
end;

{$F+}
procedure ApFaxClearBuffer5(Arg3: Pointer; var Arg2);
var
  Temp89: Word;
  Value84: Byte;
  Num42: Byte;
begin
  with PFields(Arg3)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      if QX = 1 then
      begin
        for Temp89 := 0 to Num3 do
        begin
          Temp2(Arg2)[Temp89] := ApFaxReadApFax6(Arg3);
        end;
      end
      else if QX = 32773 then
      begin
        Temp89 := 0;
        while Temp89 < Num3 do
        begin
          Value84 := ApFaxReadApFax6(Arg3);
          if Value84 > 128 then
          begin
            Value84 := not Value84 + 2;
            Num42 := ApFaxReadApFax6(Arg3);
            if Value84 + Temp89 < 2048 then
            begin
              FillChar(Temp2(Arg2)[Temp89], Value84, Num42);          { Initialise the work area. }
            end;
            Inc(Temp89, Value84);
          end
          else
          begin
            Value84 := Value84 + 1;
            while Value84 > 0 do
            begin
              if Temp89 < 2048 then
              begin
                Temp2(Arg2)[Temp89] := ApFaxReadApFax6(Arg3);
              end;
              Inc(Temp89);
              Dec(Value84);
            end;
          end;
        end;
      end;
      if QY > 0 then
      begin
        for Temp89 := 0 to Num3 do
        begin
          Temp2(Arg2)[Temp89] := not Temp2(Arg2)[Temp89];
          if Temp89 = Num3 then
          begin
            Temp2(Arg2)[Temp89] := Temp2(Arg2)[Temp89] and Value21;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax70(Arg2: Pointer);
var
  Temp89: Word;
  Num42: Word;
begin
  with PFields(Arg2)^ do
  begin
    with PFields3(Addr5)^ do
    begin
      Temp89 := Word(Total11 * 8);
      if GetAsynPr11(Value22, Temp89) = 0 then
      begin
        UpdateAsynPro9(8);
      end
      else if ApFaxSeekFile(Arg2, Total12) <> 0 then
      begin
        Num42 := 1;
        while (Num42<=Total11) and (AsynPro9GetAsynPro95 = 0) do
        begin
          Temp62(Addr15)^.v[Num42].v := ApFaxGetApFax30(Arg2);
          Inc(Num42);
        end;
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          Exit;
        end;
        if ApFaxSeekFile(Arg2, Total10) = 0 then
        begin
          Exit;
        end;
        Num42 := 1;
        while (Num42<=Total11) and (AsynPro9GetAsynPro95 = 0) do
        begin
          Temp64(Addr15)^[Num42].v := ApFaxGetApFax30(Arg2);
          Inc(Num42);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax71(Arg3: Pointer; Arg2: TStr79);
label Branch3;
var
  Num65: Word;
  Num56: TByteArray4;
  Num57: Longint;
  Dispatch23: TByteArray6;
  Num68: Word;
  Dispatch24: Word;
  Num69: Word absolute Dispatch23;
  Num70: Word absolute Num57;
  Value87: Byte absolute Num56;
  Num71: Word absolute Num56;
  Idx14: Integer absolute Num65;
  {$F+}
  procedure ClearClose;
  var
    Num50: Word;
  begin
    with PFields(Arg3)^ do
    begin
      with PFields2(Addr5)^ do
      begin
        Num65 := 0;
        for Num50 := 0 to QW - 1 do
        begin
          FillChar(PByte(Addr22)^, 2048, 0);                          { Initialise the work area. }
          ApFaxClearBuffer5(Arg3, PByte(Addr22)^);
          Num68 := Idx shr 3 + Ord(Num2 mod 8 <> 0);
          if (Num69 <> 0) and (Num69 + Num68 < 2048) then
          begin
            Move(PByte(Addr22)^, Temp26(Addr22)^[Num69], Num68);
            FillChar(PByte(Addr22)^, Num69, 0);
          end;
          ApFaxClearBuffer4(Arg3, PByte(Addr22)^);
          if ApFaxGetApFax28(Arg3, PByte(Addr21)^, QG) = 0 then
          begin
            UpdateAsynPro9(160);
            Break;
          end;
          Inc(Num65);
          if Longint(Idx14)>=FaxArea then
          begin
            Inc(Total20);
            Num65 := 0;
            if GetApFax5(Arg3, 0, 0) <> 0 then
            begin
              UpdateAsynPro9(2926);
              Break;
            end;
          end;
        end;
      end;
    end;
  end;

begin
  with PFields(Arg3)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      ApFaxClearApFax13(Arg3);
      Num23 := 1;
      Temp41 := StriHelpGetStriHelp12(Arg2);
      Temp41 := StriHelpGetStriHelp2(TextBuf4, 'TIF');
      UpdateAsynPro9(0);
      if GetApFax5(Arg3, 1, 0) <> 0 then
      begin
        UpdateAsynPro9(2926);
      end
      else
      begin
        UpdateAsynPro9(ApFaxSetReset9(Arg3));
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          if GetApFax5(Arg3, 0, 1) <> 0 then
          begin
          end;
        end
        else
        begin
          if (GetApFax11(Arg3) = 0) or (ApFaxCheckStatus(Arg3) = 0) then
          begin
            UpdateAsynPro9(9973);
          end
          else
          begin
            if Total11>1 then
            begin
              ApFaxUpdateApFax70(Arg3);
              if AsynPro9GetAsynPro95 <> 0 then
              begin
                goto Branch3;
              end;
            end;
            UpdateAsynPro9(ApFaxWriteBlock(Arg3, Arg2));
            if AsynPro9GetAsynPro95 = 0 then
            begin
              FillChar(Value52, 16, 0);                               { Initialise the work area. }
              with Temp39 do
              begin
                Num15 := 4;
                if Value51 <> 0 then
                begin
                  Num15 := Num15 or 1;
                end;
              end;
              if ApFaxWriteBlock4(Arg3, Value52, 16, 0) = 0 then
              begin
                UpdateAsynPro9(160);
              end
              else if (Num22 <> 0) and (ApFaxCopyData5(Arg3, Num22) = 0) then
              begin
                UpdateAsynPro9(160);
              end
              else
              begin
                if FlagIsSet(Num25, 1) <> 0 then                      { Test the selected bits. }
                begin
                  Temp42 := (Value51 = 0) and (Num2 shl 1 <= Num20 - Num21);
                end;
                Num69 := 0;
                if (FlagIsSet(Num25, 2) <> 0) and (Num20 - Num2 >= 16) then
                begin
                  if Value48 <> 0 then
                  begin
                    Num69 := (Num20 - Num2 shl 1) shr 5;
                  end
                  else
                  begin
                    Num69 := (Num20 - Num2) shr 4;
                  end;
                end;
                Num65 := 0;
                if Total11=1 then
                begin
                  if ApFaxSeekFile(Arg3, Total13 + Total10) = 0 then
                  begin
                    goto Branch3;
                  end;
                  ClearClose;
                  if AsynPro9GetAsynPro95 <> 0 then
                  begin
                    goto Branch3;
                  end;
                end
                else
                begin
                  for Num57 := 1 to Total11 do
                  begin
                    if ApFaxSeekFile(Arg3, Temp64(Addr15)^[Num70].v) = 0 then
                    begin
                      goto Branch3;
                    end;
                    QW := Word(Temp62(Addr15)^.v[Num70].v div Num3);
                    if Temp62(Addr15)^.v[Num70].v mod Num3<>0 then
                    begin
                      Inc(QW);
                    end;
                    ClearClose;
                    if AsynPro9GetAsynPro95 <> 0 then
                    begin
                      goto Branch3;
                    end;
                  end;
                  Dispatch24 := Word(Total11 * 8);
                  UpdateAsynPr11(Value22, Dispatch24);
                end;
                ApFaxCopyData4(Arg3, PByte(Addr22)^, Value87);
                if ApFaxGetApFax28(Arg3, PByte(Addr22)^, Num71) = 0 then
                begin
                  UpdateAsynPro9(160);
                end
                else
                begin
                  Inc(Num24);
                  if ApFaxWriteBlock3(Arg3, Num24, Value52) <> 0 then
                  begin
                    UpdateAsynPro9(160);
                  end
                  else if ApFaxWriteBlock2(Arg3) <> 0 then
                  begin
                    UpdateAsynPro9(160);
                  end
                  else if GetApFax5(Arg3, 0, 0) <> 0 then
                  begin
                    UpdateAsynPro9(2926);
                  end
                  else
                  begin
                    UpdateAsynPro9(0);
                  end;
                end;
              end;
            end;
          end;
          Branch3:
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            Erase(Temp40);                                            { Remove the file from disk. }
          end
          else
          begin
            Close(Temp40);
          end;
          if IOResult = 0 then
          begin
          end;
          Close(Temp22);
          if IOResult = 0 then                                        { Check the file operation. }
          begin
          end;
          if GetApFax5(Arg3, 0, 1) <> 0 then
          begin
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax72(Arg5: Pointer; Arg: Pointer; Arg2: Word);
begin
  with PFields(Arg5)^ do
  begin
    Inc(Num3);
    if Idx2 > 306 then
    begin
      Exit;
    end;
    with Temp66(Arg)^[Num2] do
    begin
      if Arg2 = 1 then
      begin
        Num27 := Num3;
      end
      else
      begin
        Num26 := Num3;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax73(Arg4: Pointer; Arg3: Pointer; Arg: Word; Arg2: Word);
begin
  with PFields(Arg4)^ do
  begin
    with Temp66(Arg3)^[Num3] do
    begin
      Num26 := Arg;
      Num27 := Arg2;
    end;
  end;
end;

{$F+}
function GetApFax12(Arg4: Pointer; var Arg3; var Arg2): Word;
var
  Num42: Word;
  Temp99: Word;
  Value79: Byte absolute Temp99;
  Idx15: Integer absolute Num42;
begin
  with PFields(Arg4)^ do
  begin
    Temp99 := Num6;
    RunApFax(Value79, Num);
    for Idx15 := 0 to 63 do
    begin
      with Temp65(Arg3)[Num42] do
      begin
        if (Temp99 = Num26) and (Num = Num27) then
        begin
          GetApFax12 := Num42;
          Exit;
        end;
      end;
    end;
    for Idx15 := 0 to 26 do
    begin
      with Temp65(Arg2)[Num42] do
      begin
        if (Temp99 = Num26) and (Num = Num27) then
        begin
          GetApFax12 := (Num42 + 1) shl 6;
          Exit;
        end;
      end;
    end;
    if (Temp99 = FaxArea11) and (Num = FaxArea12) then
    begin
      GetApFax12 := 65534;
    end
    else
    begin
      GetApFax12 := 65535;
    end;
  end;
end;

{$F+}
procedure DispatchApFax(Arg7: Pointer; Arg4: Longint; var Arg3; var Arg2);
var
  Temp89: Word;
begin
  with PFields(Arg7)^ do
  begin
    if Num < 13 then
    begin
      ApFaxUpdateApFax72(Arg7, Pointer(Arg4), 0);
      Inc(Num);
      Num6 := Num6 shl 1;
      QW := GetApFax12(Arg7, Byte(Arg3), Byte(Arg2));
      case QW of
        65534:
          begin
            ApFaxUpdateApFax73(Arg7, Pointer(Arg4), 65534, 0);
          end;
        65535:
          begin
            Temp89 := Num2;
            Num2 := Num3;
            DispatchApFax(Arg7, Arg4, Byte(Arg3), Byte(Arg2));
            Num2 := Temp89;
          end;
      else
        ApFaxUpdateApFax73(Arg7, Pointer(Arg4), 65535, QW);
      end;
      ApFaxUpdateApFax72(Arg7, Pointer(Arg4), 1);
      Num6 := Num6 or 1;
      QW := GetApFax12(Arg7, Byte(Arg3), Byte(Arg2));
      case QW of
        65534:
          begin
            ApFaxUpdateApFax73(Arg7, Pointer(Arg4), 65534, 0);
          end;
        65535:
          begin
            Temp89 := Num2;
            Num2 := Num3;
            DispatchApFax(Arg7, Arg4, Byte(Arg3), Byte(Arg2));
            Num2 := Temp89;
          end;
      else
        ApFaxUpdateApFax73(Arg7, Pointer(Arg4), 65535, QW);
      end;
      Num6 := Num6 shr 1;
      Dec(Num);
    end;
  end;
end;

{$F+}
procedure ApFaxClearApFax16(Arg3: Pointer; var Arg2);
begin
  with PFields(Arg3)^ do
  begin
    if GetAsynPr11(Byte(Arg2), 1228) <> 0 then
    begin
      FillChar(PByte(Pointer(Arg2))^, 1228, 0);                       { Initialise the work area. }
      Num2 := 0;
      Num3 := 0;
      Num6 := 0;
      Num := 0;
      UpdateAsynPro9(0);
    end
    else
    begin
      UpdateAsynPro9(8);
    end;
  end;
end;

{$F+}
procedure ApFaxCheckStatus2(Arg2: Pointer);
begin
  with PFields(Arg2)^ do
  begin
    ApFaxClearApFax16(Arg2, Value23);
    if AsynPro9GetAsynPro95 <> 0 then
    begin
      Exit;
    end;
    DispatchApFax(Arg2, Total14, FaxWhiteTermValue, FaxWhiteMakeupValue);
    Temp68(Addr16)^.v := 11;
    ApFaxClearApFax16(Arg2, Value24);
    if AsynPro9GetAsynPro95 <> 0 then
    begin
      Exit;
    end;
    DispatchApFax(Arg2, Total9, FaxBlackTermValue, FaxBlackMakeupValue);
    Temp68(Addr10)^.v := 11;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax74(Arg2: Pointer);
begin
  with PFields(Arg2)^ do
  begin
    UpdateAsynPr11(Value23, 1228);
    UpdateAsynPr11(Value24, 1228);
  end;
end;

{$F+}
procedure ApFaxUpdateApFax75(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 127) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      Addr11 := nil;
      Addr12 := nil;
      Addr16 := nil;
      Addr10 := nil;
      if (GetAsynPr11(Value25, 512) = 0) or (GetAsynPr11(Value26, 2048) = 0) then
      begin
        ApFaxUpdateApFax76(Byte(Arg2));
      end
      else
      begin
        ApFaxCheckStatus2(Pointer(Arg2));
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          ApFaxUpdateApFax76(Byte(Arg2));
        end
        else
        begin
          Addr17 := nil;
          UpdateAsynPro9(0);
          QP := FaxArea6Word;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax76(var Arg2);
begin
  with PFields(Pointer(Arg2))^ do
  begin
    ApFaxUpdateApFax74(Pointer(Arg2));
    UpdateAsynPr11(Value26, 2048);
    UpdateAsynPr11(Value25, 512);
  end;
  UpdateAsynPr11(Byte(Arg2), 127);
end;

{$F+}
procedure ApFaxUpdateApFax77(Arg: Pointer; Arg2: Word);
begin
  with PFields(Arg)^ do
  begin
    QP := Arg2 and 65535 or QP;
  end;
end;

{$F+}
procedure ApFaxSetReset10(Arg4: Pointer; Arg3: TStr79; var Arg2);
var
  Temp135: TFile;
begin
  with PFields(Arg4)^ do
  begin
    UpdateAsynPro9(0);
    Value27 := FileMode;
    FileMode := 64;
    Assign(Temp135, Arg3);                                            { Associate the file with its DOS name. }
    Reset(Temp135, 1);
    FileMode := Value27;
  end;
  UpdateAsynPro9(IOResult);
  if AsynPro9GetAsynPro95 <> 0 then
  begin
    Exit;
  end;
  BlockRead(Temp135, Byte(Arg2), 64);
  UpdateAsynPro9(IOResult);
  if AsynPro9GetAsynPro95 <> 0 then
  begin
  end
  else if ApFaxGetApFax25(Byte(Arg2)) = 0 then
  begin
    UpdateAsynPro9(9970);
  end;
  Close(Temp135);                                                     { Release the file handle. }
  if IOResult <> 0 then
  begin
  end;
end;

{$F+}
procedure ApFaxUpdateApFax78(Arg3: Pointer; Arg2: Pointer);
begin
  with PFields(Arg3)^ do
  begin
    Total15 := Longint(Arg2);
  end;
end;

{$F+}
procedure SetApFax14(Arg3: Pointer; Arg: Byte; Arg2: Word);
var
  Value63: Byte absolute Arg2;
  Idx10: Integer absolute Arg2;
begin
  with PFields(Arg3)^ do
  begin
    if Value28 <> 0 then
    begin
      if Odd(Value63) then
      begin
        Arg2 := Arg2 shr 1;
        if Value29 <> 0 then
        begin
          Inc(Arg2);
        end;
        Temp23 := Value29 = 0;
      end
      else
      begin
        Arg2 := Arg2 shr 1;
      end;
    end;
  end;
  if Idx10 > 0 then
  begin
    if Arg <> 0 then
    begin
      asm
        les di,dword ptr Arg3
        mov bx,word ptr es:[di+6]
        add bx,word ptr Arg2
        mov ax,bx
        shr ax,1
        shr ax,1
        shr ax,1
        add word ptr es:[di+4],ax
        and bx,7
        mov word ptr es:[di+6],bx
      end;
    end
    else
    begin
      asm
        mov cx,word ptr Arg2
        les di,dword ptr Arg3
        mov bx,word ptr es:[di+6]
        mov ax,word ptr es:[di+4]
        les di,dword ptr es:[di+$1C]
        add di,ax
        cmp bx,0
        je @@Temp136
        mov dx,cx
        mov al,$80
        mov cl,bl
        shr al,cl
        mov cx,dx
      @@Temp137:
        or byte ptr es:[di],al
        inc bx
        shr al,1
        dec cx
        cmp bx,8
        jae @@Temp138
        jcxz @@Temp138
        jmp @@Temp137
      @@Temp138:
        mov ax,bx
        shr ax,1
        shr ax,1
        shr ax,1
        add di,ax
        and bx,7
      @@Temp136:
        cmp cx,8
        jb @@Temp139
        mov dx,cx
        shr cx,1
        shr cx,1
        shr cx,1
        cld
        mov al,$FF
        rep stosb
        and dx,7
        mov cx,dx
      @@Temp139:
        jcxz @@Temp140
        mov dx,cx
        mov al,$80
        mov cl,bl
        shr al,cl
        mov cx,dx
      @@Temp141:
        or byte ptr es:[di],al
        inc bx
        shr al,1
        loop @@Temp141
      @@Temp140:
        mov ax,di
        les di,dword ptr Arg3
        sub ax,word ptr es:[di+$1C]
        mov word ptr es:[di+4],ax
        mov word ptr es:[di+6],bx
      end;
    end;
  end;
end;

{$F+}
function GetApFax13(Arg: Pointer; Arg2: Word): Byte;
var
  Temp99: TByteArray5;
begin
  if Temp70(Arg)^.v <> 0 then
  begin
    GetApFax13 := Ord((Arg2 = 108) or (Arg2 = 128));
  end
  else
  begin
    GetApFax13 := Ord((Arg2 = 216) or (Arg2 = 256));
  end;
end;

{$F+}
function ApFaxGetApFax32(Arg2: Pointer): Byte;
var
  Temp89: TByteArray1;
begin
  with PFields(Arg2)^ do
  begin
    UpdateAsynPro9(0);
    if Total15<>0 then
    begin
      ApFaxGetApFax32 := Temp24(Longint(Arg2), Total10, Num7, Value30);
    end
    else
    begin
      RunError(211);
    end;
  end;
end;

{$F+}
procedure RunApFax12(Arg5: Pointer; Arg: TStr79; Arg2: Word);
label Branch4, Branch5;
var
  Value88: Byte;
  Num65: Byte;
  Dispatch20: Word;
  Num56: Word;
  Dispatch21: Word;
  Num57: Word;
  Dispatch22: Word;
  Dispatch23: Longint;
  Value89: Byte;
  Temp142: TByteArray129;
  Value90: Byte;
  Temp143: TByteArray3;
  Total31: Longint;
  Total32: Longint;
  Value91: Byte;
  Temp144: TByteArray3;
  Temp145: TFile absolute Temp142;
  Num72: Word absolute Temp143;
  vEEp: Pointer absolute Total32;
  Num73: Word absolute Temp144;
  Addr28: Pointer absolute Dispatch23;
  Idx16: Integer absolute Dispatch22;
  Temp146: Boolean absolute Value89;
  {$F+}
  function ApFaxReadBlock14: Word;
  var
    Num48: Word;
    Value92: Byte absolute Num48;
  begin
    with PFields(Arg5)^ do
    begin
      BlockRead(Temp145, Value92, 2, Num56);                          { Read the next block. }
      if Num56 <> 2 then
      begin
        ApFaxReadBlock14 := 100;
      end
      else
      begin
        if Num48 > 2048 then
        begin
          Num48 := 2048;
        end;
        BlockRead(Temp145, PByte(Addr12)^, Num48, Num56);             { Read the next block. }
        if Num56 = Num48 then
        begin
          ApFaxReadBlock14 := 0;
        end
        else
        begin
          ApFaxReadBlock14 := 100;
        end;
      end;
    end;
  end;

begin
  with PFields(Arg5)^ do
  begin
    QV := 0;
    Value90 := 1;
    Value27 := FileMode;
    FileMode := 64;
    Assign(Temp145, Arg);                                             { Associate the file with its DOS name. }
    Reset(Temp145, 1);
    FileMode := Value27;
    UpdateAsynPro9(IOResult);
    if AsynPro9GetAsynPro95 = 0 then
    begin
      QO := Arg2;
      BlockRead(Temp145, Value22, 64);
      UpdateAsynPro9(IOResult);
      if AsynPro9GetAsynPro95 = 0 then
      begin
        if ApFaxGetApFax25(Value22) = 0 then
        begin
          UpdateAsynPro9(9970);
        end
        else if Arg2 > Num8 then
        begin
          UpdateAsynPro9(9970);
        end
        else
        begin
          Seek(Temp145, Total16);                                     { Position the file before the next transfer. }
          UpdateAsynPro9(IOResult);
          if AsynPro9GetAsynPro95 = 0 then
          begin
            BlockRead(Temp145, Value30, 16);
            Value91 := FlagIsSet(Num9, 4);
            UpdateAsynPro9(IOResult);
            if AsynPro9GetAsynPro95 = 0 then
            begin
              Total31 := FilePos(Temp145);
              if Arg2 > 1 then
              begin
                for Num72 := 1 to Arg2 - 1 do
                begin
                  Inc(Total31, Total17);
                  Seek(Temp145, Total31);                             { Position the file before the next transfer. }
                  UpdateAsynPro9(IOResult);
                  if AsynPro9GetAsynPro95 <> 0 then
                  begin
                    goto Branch5;
                  end;
                  BlockRead(Temp145, Value30, 16);
                  Value91 := FlagIsSet(Num9, 4);
                  UpdateAsynPro9(IOResult);
                  if AsynPro9GetAsynPro95 <> 0 then
                  begin
                    goto Branch5;
                  end;
                  Total31 := FilePos(Temp145);                        { Read the current record number. }
                end;
              end;
              FillChar(PByte(Addr11)^, 512, 0);
              Value89 := 1;
              Dispatch23 := Total14;
              Num57 := 0;
              Num7 := 0;
              QU := 0;
              Dispatch21 := 0;
              Dispatch20 := 0;
              Num56 := 0;
              vEEp := nil;
              Value28 := FlagIsSet(QP, 1);                            { Test the selected bits. }
              while Dispatch21 < 3 do
              begin
                if Dispatch20 >= Num56 then
                begin
                  if Value91 <> 0 then
                  begin
                    Num73 := ApFaxReadBlock14;
                    if Num73 <> 0 then
                    begin
                      UpdateAsynPro9(Num73);
                      Break;
                    end;
                  end
                  else
                  begin
                    Branch4:
                    if (Total32>=Total17) and (Total32>0) then
                    begin
                      Break;
                    end;
                    { Read the next block. }
                    BlockRead(Temp145, PByte(Addr12)^, 2048, Num56);
                    UpdateAsynPro9(IOResult);
                    if AsynPro9GetAsynPro95 <> 0 then
                    begin
                      Break;
                    end;
                    if Num56 = 0 then
                    begin
                      UpdateAsynPro9(9970);
                      Break;
                    end;
                  end;
                  Inc(Total32, Num56);
                  Dispatch20 := 0;
                end;
                if Value90 <> 0 then
                begin
                  while (Dispatch20 < Num56) and (Temp26(Addr12)^[Dispatch20] <> 0) do
                  begin
                    Inc(Dispatch20);
                  end;
                  if Dispatch20 >= Num56 then
                  begin
                    goto Branch4;
                  end
                  else
                  begin
                    Value90 := 0;
                  end;
                end;
                Value88 := Temp26(Addr12)^[Dispatch20];
                Inc(Dispatch20);
                Num65 := 1;
                while Num65 <> 0 do
                begin
                  if Value88 and Num65 <> 0 then
                  begin
                    Num57 := Temp74(Addr28)^.v[Num57].v;
                  end
                  else
                  begin
                    Num57 := Temp76(Addr28)^[Num57].v;
                  end;
                  case Temp76(Addr28)^[Num57].v of
                    65535:
                      begin
                        Dispatch22 := Temp74(Addr28)^.v[Num57].v;
                        if Longint(Num7) + Idx16 shr 3<512 then
                        begin
                          SetApFax14(Arg5, Value89, Dispatch22);
                          if Idx16 < 64 then
                          begin
                            Temp146 := Value89 = 0;
                            if Value89 <> 0 then
                            begin
                              Dispatch23 := Total14;
                            end
                            else
                            begin
                              Dispatch23 := Total9;
                            end;
                          end;
                        end;
                        Num57 := 0;
                        Dispatch21 := 0;
                      end;
                    65534:
                      begin
                        if (Num7 > 0) or (QU > 0) then
                        begin
                          if (GetApFax13(Arg5, Num7) <> 0) and (ApFaxGetApFax32(Arg5) <> 0) then
                          begin
                            UpdateAsynPro9(2926);
                            goto Branch5;
                          end;
                          FillChar(PByte(Addr11)^, Num7, 0);          { Initialise the work area. }
                          Num7 := 0;
                          QU := 0;
                          Value89 := 1;
                          Dispatch23 := Total14;
                        end;
                        Num57 := 0;
                        Inc(Dispatch21);
                      end;
                    0:
                      begin
                        Num57 := 0;
                        Inc(QV);
                      end;
                  end;
                  Num65 := Num65 shl 1;
                end;
              end;
            end;
          end;
        end;
      end;
      Branch5:
      Close(Temp145);                                                 { Release the file handle. }
      if IOResult = 0 then
      begin
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxReadBlock15(Arg3: Pointer; Arg2: TStr79);
var
  Num65: Word;
  Temp147: TFile;
  Num74: Word;
begin
  with PFields(Arg3)^ do
  begin
    Value27 := FileMode;
    FileMode := 64;
    Assign(Temp147, Arg2);                                            { Associate the file with its DOS name. }
    Reset(Temp147, 1);
    FileMode := Value27;
    UpdateAsynPro9(IOResult);
    if AsynPro9GetAsynPro95 = 0 then
    begin
      BlockRead(Temp147, Value22, 64);
      UpdateAsynPro9(IOResult);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        Close(Temp147);                                               { Release the file handle. }
        if IOResult <> 0 then
        begin
        end;
      end
      else
      begin
        Num74 := Num8;
        Close(Temp147);
        if IOResult <> 0 then
        begin
        end;
        for Num65 := 1 to Num74 do
        begin
          RunApFax12(Arg3, Arg2, Num65);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            Break;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax79(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 728) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
  end;
end;

{$F+}
procedure ApFaxUpdateApFax80(var Arg2);
begin
  UpdateAsynPr11(Byte(Arg2), 728);
end;

{$F+}
procedure ApFaxUpdateApFax81(var Arg2);
begin
  if GetAsynPr11(Byte(Arg2), 12) = 0 then
  begin
    UpdateAsynPro9(8);
  end
  else
  begin
    with PFields(Pointer(Arg2))^ do
    begin
      Addr5 := nil;
      Addr8 := nil;
      ApFaxUpdateApFax79(Value);
      if AsynPro9GetAsynPro95 <> 0 then
      begin
        FreeApFax11(Byte(Arg2));
      end
      else
      begin
        ApFaxUpdateApFax75(Value14);
        if AsynPro9GetAsynPro95 <> 0 then
        begin
          FreeApFax11(Byte(Arg2));
          UpdateAsynPro9(8);
        end
        else
        begin
          Temp78(Addr8)^.v := Longint(Arg2);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure FreeApFax11(var Arg2);
begin
  ApFaxUpdateApFax80(PByte(Pointer(Arg2))^);
  ApFaxUpdateApFax76(Temp80(Pointer(Arg2))^.v);
  UpdateAsynPr11(Byte(Arg2), 12);
end;

{$F+}
procedure ApFaxClearApFax17(Arg2: Pointer);
var
  Dispatch14: TByteArray60;
  Num75: Word;
  Value93: Byte;
  Temp148: TByteArray55;
  Dispatch29: Word;
  Dispatch30: TByteArray4;
  Value94: Byte;
  Value95: Byte;
  Value96: Byte;
  Dispatch31: Byte;
  Temp149: Shortint;
  Temp100: TByteArray1;
  Value97: Byte absolute Temp149;
  Num76: Word absolute Temp148;
  Num77: Word absolute Dispatch14;
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields4(Addr8)^ do
      begin
        Value97 := FlagIsSet(Num10, 1);                               { Test the selected bits. }
      end;
      FillChar(Dispatch31, 128, 0);
      Dispatch31 := 10;
      Value96 := 2;
      Value95 := 1;
      Value94 := 1;
      Dispatch29 := Temp86[Temp149];
      Num76 := 0;
      Value93 := 1;
      Num75 := Temp87[Temp149];
      Num77 := 0;
      BlockWrite(Temp44, Dispatch31, 128);                            { Write the buffered data. }
    end;
  end;
  UpdateAsynPro9(IOResult);
end;

{$F+}
procedure ApFaxWriteBlock6(Arg2: Pointer);
begin
  with PFields(Arg2)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields3(Addr8)^ do
      begin
        Seek(Temp44, Total21 + 10);                                   { Position the file before the next transfer. }
        Dec(Num26, 2);
        if IOResult = 0 then
        begin
          BlockWrite(Temp44, Value42, 2);
        end;
      end;
    end;
  end;
  if IOResult = 0 then
  begin
  end;
end;

{$F+}
procedure ApFaxWriteBlock7(Arg: Pointer; Arg2: Byte);
begin
  with PFields(Arg)^ do
  begin
    with PFields2(Addr5)^ do
    begin
      with PFields3(Addr8)^ do
      begin
        if (Arg2 <> 0) or (Num27 > 500) then
        begin
          BlockWrite(Temp44, Value53, Num27);                         { Write the buffered data. }
          UpdateAsynPro9(IOResult);
          Num27 := 0;
        end;
      end;
    end;
  end;
end;

{$F+}
function GetApFax14(var Arg8; Arg4: Word; Arg5: Word; Arg3: Word; Arg2: TByteArray16): Byte;
var
  Dispatch4: Word;
  Num40: Word;
  Addr27: Pointer;
  Total29: Longint absolute Addr27;
  Idx17: Integer absolute Num40;
  Idx18: Integer absolute Dispatch4;
  Value98: Byte absolute Dispatch4;
begin
  Total29 := Temp77(Arg8).v;
  with PFields(Addr27)^ do
  begin
    with PFields2(Addr8)^ do
    begin
      with PFields4(Addr5)^ do
      begin
        Inc(Num30);
        Num40 := 0;
        while Longint(Idx17)<Num28 do
        begin
          Dispatch4 := 0;
          while (Temp26(Addr23)^[Num40 + Dispatch4] = Temp26(Addr23)^[Num40 + Dispatch4 + 1]) and
(Longint(Idx17 + Idx18)<Num28) and (Idx18 < 63) do
          begin
            Inc(Dispatch4);
          end;
          if Idx18 > 0 then
          begin
            Temp56[Num31] := Value98 or 192;
            Temp56[Num31 + 1] := not Temp26(Addr23)^[Num40];
            Inc(Num31, 2);
            ApFaxWriteBlock7(Addr27, 0);
            Inc(Num40, Dispatch4);
          end
          else
          begin
            if not Temp26(Addr23)^[Num40] and 192 = 192 then
            begin
              Temp56[Num31] := 193;
              Inc(Num31);
            end;
            Temp56[Num31] := not Temp26(Addr23)^[Num40];
            Inc(Num31);
            ApFaxWriteBlock7(Addr27, 0);
            Inc(Num40);
          end;
        end;
      end;
      if Total8<>0 then
      begin
        GetApFax14 := Temp25(Total18, Total22, Num28 + 1, Value54);
      end
      else
      begin
        GetApFax14 := 0;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxAssignFile3(Arg4: Pointer; Arg3: TStr79; Arg2: TStr79);
begin
  with PFields(Arg4)^ do
  begin
    with PFields2(Addr8)^ do
    begin
      with PFields4(Addr5)^ do
      begin
        UpdateAsynPro9(0);
        Total8 := Total23;
        Addr24 := @GetApFax14;
        Temp58 := Arg2;
        Assign(Temp57, TextBuf5);                                     { Associate the file with its DOS name. }
        Rewrite(Temp57, 1);
        UpdateAsynPro9(IOResult);
        if AsynPro9GetAsynPro95 = 0 then
        begin
          Addr26 := nil;
          ApFaxClearApFax17(Arg4);
          if AsynPro9GetAsynPro95 <> 0 then
          begin
            Close(Temp57);
            if IOResult <> 0 then                                     { Check the file operation. }
            begin
            end;
          end
          else
          begin
            Num30 := 0;
            Num31 := 0;
            ApFaxReadBlock15(Addr8, Arg3);
            if AsynPro9GetAsynPro95 <> 0 then
            begin
              Close(Temp57);                                          { Release the file handle. }
              if IOResult <> 0 then
              begin
              end;
            end
            else
            begin
              ApFaxWriteBlock7(Arg4, 1);
              ApFaxWriteBlock6(Arg4);
              Close(Temp57);
              UpdateAsynPro9(IOResult);
            end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax82(var Arg2);
begin
  ApFaxUpdateApFax81(Byte(Arg2));
end;

{$F+}
procedure ApFaxUpdateApFax83(var Arg2);
begin
  FreeApFax11(Byte(Arg2));
end;

{$F+}
procedure ApFaxWriteBlock8(Arg4: Pointer; Arg3: TStr79; Arg2: TStr79);
label Branch6;
var
  Temp150: TByteArray4100;
  Num78: Word;
  Value99: Byte absolute Temp150;
  Total33: Longint absolute Temp150;
  Temp151: Temp82 absolute Temp150;
begin
  with PFields(Arg4)^ do
  begin
    with PFields2(Addr8)^ do
    begin
      with PFields4(Addr5)^ do
      begin
        UpdateAsynPro9(0);
        Total8 := Total23;
        Addr24 := @GetApFax14;
        Temp58 := Arg2;
        Assign(Temp57, TextBuf5);                                     { Associate the file with its DOS name. }
        Rewrite(Temp57, 1);
        UpdateAsynPro9(IOResult);
        if AsynPro9GetAsynPro95 = 0 then
        begin
          FillChar(Value99, 4100, 0);
          Total33 := 987654321;
          BlockWrite(Temp57, Value99, 4100);
          UpdateAsynPro9(IOResult);
          if AsynPro9GetAsynPro95 = 0 then
          begin
            ApFaxSetReset10(Addr8, Arg3, Value55);
            if AsynPro9GetAsynPro95 = 0 then
            begin
              for Num78 := 1 to Num29 do
              begin
                Total26 := FileSize(Temp57);                          { Get the file length in records. }
                Temp151[Num78] := Total26;
                Seek(Temp57, Total26);
                ApFaxClearApFax17(Arg4);
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  goto Branch6;
                end;
                Num30 := 0;
                Num31 := 0;
                RunApFax12(Addr8, Arg3, Num78);
                if AsynPro9GetAsynPro95 <> 0 then
                begin
                  goto Branch6;
                end;
                ApFaxWriteBlock7(Arg4, 1);
                ApFaxWriteBlock6(Arg4);
              end;
              Seek(Temp57, 0);                                        { Position the file before the next transfer. }
              BlockWrite(Temp57, Value99, 4100);
              UpdateAsynPro9(IOResult);
              if AsynPro9GetAsynPro95 <> 0 then
              begin
              end
              else
              begin
                Close(Temp57);
                Exit;
              end;
            end;
          end;
          Branch6:
          Close(Temp57);                                              { Release the file handle. }
          if IOResult = 0 then
          begin
          end;
          Erase(Temp57);
          if IOResult = 0 then
          begin
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApFaxUpdateApFax84;
begin
  RunApFax2;
end;

end.
