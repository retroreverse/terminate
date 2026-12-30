{ Interrupt-driven serial communications. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApUart;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure AllocateApUart(var Arg; Arg2: byte; Arg3: integer; Arg4: integer);
procedure uInitPort(var Arg5; Arg6: byte; Arg7: integer; Arg8: integer; Arg9: byte; Arg10: byte; Arg: byte; Arg2: integer;
  Arg3: integer;
  Arg4: integer);
procedure ApUartSetVector(var Arg4);
procedure SetApUart(Arg: byte; Arg2: integer; Arg3: byte; Arg4: byte);
procedure uSetLine(Arg9: pointer; Arg: longint; Arg2: byte; Arg3: byte; Arg4: byte);
procedure uGetLine(Arg5: pointer; var Arg7; var Arg9; var Arg; var Arg3; Arg4: byte);
procedure uSetModem(Arg2: pointer; Arg3: byte; Arg4: byte);
procedure uGetModem(Arg10: pointer; var Arg2; var Arg4);
procedure SetApUart2(Arg2: pointer; var Arg4);
procedure uPeekChar(Arg: pointer; var Arg3; Arg4: integer);
procedure uPutChar(Arg3: pointer; Arg4: byte);
procedure uStartTransmitter(Arg4: pointer);
function uCharReady(var Arg4): boolean;
function uTransReady(var Arg4): boolean;
procedure uSendBreak(var Arg4);
procedure uActivatePort(Arg3: pointer; Arg4: byte);
procedure ApUartSetVector2(Arg3: pointer; Arg4: byte);
procedure uSavePort(var Arg2; var Arg4);
procedure uRestorePort(var Arg2; var Arg4);
procedure SetApUart3(Arg3: pointer; Arg4: integer);
function uUpdateLineStatus(var Arg4): byte;
function uUpdateModemStatus(var Arg4): byte;
procedure SetApUart4(Arg10: pointer; Arg: byte; Arg2: integer; Arg3: integer; Arg4: integer);
function uHWFlowGet(var Arg4): byte;
procedure uSWFlowSet(Arg10: pointer; Arg: byte; Arg2: integer; Arg3: integer; Arg4: integer);
function uSWFlowGet(var Arg4): byte;
procedure uSWFlowCtl(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
procedure uBufferStatus(var Arg6; var Arg8; var Arg10; var Arg2; var Arg4);
procedure uBufferFlush(Arg2: pointer; Arg3: byte; Arg4: byte);
function UartTest1(Arg4: integer): boolean;
function UartTest2(Arg4: integer): boolean;
function ClassifyUart(Arg3: integer; Arg4: byte): byte;
procedure SetFifoBuffering(Arg2: integer; Arg3: byte; Arg4: byte);
function FifoStatus(Arg4: integer): boolean;
procedure SaveUartState(Arg2: integer; var Arg4);
procedure RestoreUartState(Arg2: integer; Arg4: TByteArray12);
procedure SetApUart5;
procedure ActivateApUart;
implementation
uses ApAscii, ApPort, ApMisc, HeapUtil;
type
  TReadProc=procedure(Arg11: longint; var Arg12);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Filler: array[1..1] of byte; Val: byte);
    2: (Filler2: array[1..2] of byte; Val2: byte);
    3: (Filler3: array[1..3] of byte; Val3: byte);
    4: (Filler4: array[1..4] of byte; Val4: byte);
    5: (Filler5: array[1..5] of byte; Val5: byte);
    6: (Filler6: array[1..6] of byte; Num7: word);
    7: (Filler7: array[1..6] of byte; Val6: byte);
    8: (Filler8: array[1..8] of byte; Addr: pointer);
    9: (Filler9: array[1..78] of byte; Val7: byte);
    10: (Filler10: array[1..80] of byte; Val8: byte);
    11: (Filler11: array[1..82] of byte; Val9: byte);
    12: (Filler12: array[1..90] of byte; Val10: byte) end;
  TVariantFieldRec=record case word of 0: (ItemIndex: integer);
    1: (Filler13: array[1..2] of byte; ItemIndex2: integer);
    2: (Filler14: array[1..4] of byte; ItemIndex3: integer);
    3: (Filler15: array[1..6] of byte; ItemIndex4: integer);
    4: (Filler16: array[1..8] of byte; ItemIndex5: integer);
    5: (Filler17: array[1..10] of byte; ItemIndex6: integer);
    6: (Filler18: array[1..12] of byte; ItemIndex7: integer);
    7: (Filler19: array[1..22] of byte; ItemValue: byte);
    8: (Filler20: array[1..26] of byte; ItemCount: longint);
    9: (Filler21: array[1..26] of byte; ItemValue2: byte);
    10: (Filler22: array[1..30] of byte; ItemCount2: longint);
    11: (Filler23: array[1..34] of byte; ItemCount3: longint);
    12: (Filler24: array[1..38] of byte; ItemCount4: longint);
    13: (Filler25: array[1..38] of byte; ItemIndex8: integer);
    14: (Filler26: array[1..42] of byte; ItemCount5: longint);
    15: (Filler27: array[1..42] of byte; ItemValue3: byte);
    16: (Filler28: array[1..46] of byte; ItemCount6: longint);
    17: (Filler29: array[1..50] of byte; ItemCount7: longint);
    18: (Filler30: array[1..54] of byte; ItemCount8: longint);
    19: (Filler31: array[1..54] of byte; ItemIndex9: integer);
    20: (Filler32: array[1..58] of byte; ItemCount9: longint);
    21: (Filler33: array[1..62] of byte; ItemCount10: longint);
    22: (Filler34: array[1..66] of byte; ItemCount11: longint);
    23: (Filler35: array[1..74] of byte; ItemValue4: byte);
    24: (Filler36: array[1..74] of byte; ItemField: shortint);
    25: (Filler37: array[1..75] of byte; ItemValue5: byte);
    26: (Filler38: array[1..76] of byte; ItemValue6: byte);
    27: (Filler39: array[1..78] of byte; ItemValue7: byte);
    28: (Filler40: array[1..79] of byte; ItemValue8: byte);
    29: (Filler41: array[1..83] of byte; ItemValue9: byte);
    30: (Filler42: array[1..84] of byte; ItemValue10: byte);
    31: (Filler43: array[1..85] of byte; ItemValue11: byte);
    32: (Filler44: array[1..86] of byte; ItemValue12: byte);
    33: (Filler45: array[1..87] of byte; ItemValue13: byte);
    34: (Filler46: array[1..88] of byte; ItemValue14: byte);
    35: (Filler47: array[1..89] of byte; ItemValue15: byte);
    36: (Filler48: array[1..90] of byte; ItemValue16: byte);
    37: (Filler49: array[1..91] of byte; ItemValue17: byte);
    38: (Filler50: array[1..92] of byte; ItemValue18: byte);
    39: (Filler51: array[1..93] of byte; ItemValue19: byte);
    40: (Filler52: array[1..94] of byte; ItemValue20: byte);
    41: (Filler53: array[1..95] of byte; ItemValue21: byte);
    42: (Filler54: array[1..96] of byte; ItemValue22: byte);
    43: (Filler55: array[1..97] of byte; ItemValue23: byte);
    44: (Filler56: array[1..98] of byte; ItemValue24: byte);
    45: (Filler57: array[1..100] of byte; ItemValue25: byte);
    46: (Filler58: array[1..102] of byte; ItemValue26: byte);
    47: (Filler59: array[1..104] of byte; ItemValue27: byte);
    48: (Filler60: array[1..105] of byte; ItemValue28: byte);
    49: (Filler61: array[1..106] of byte; ItemValue29: byte);
    50: (Filler62: array[1..107] of byte; ItemValue30: byte);
    51: (Filler63: array[1..108] of byte; ItemPtr: pointer);
    52: (Filler64: array[1..112] of byte; ItemPtr2: pointer);
    53: (Filler65: array[1..116] of byte; ItemCount12: longint);
    54: (Filler66: array[1..120] of byte; ItemPtr3: pointer);
    55: (Filler67: array[1..124] of byte; ItemValue31: byte) end;
  TVariantFieldRec2=record case word of 0: (ItemIndex10: integer);
    1: (Filler68: array[1..8] of byte; ItemWord: word);
    2: (Filler69: array[1..10] of byte; ItemIndex11: integer);
    3: (Filler70: array[1..10] of byte; ItemWord2: word);
    4: (Filler71: array[1..42] of byte; ItemCount13: longint);
    5: (Filler72: array[1..46] of byte; ItemPtr4: pointer);
    6: (Filler73: array[1..46] of byte; ItemIndex12: integer);
    7: (Filler74: array[1..46] of byte; ItemCount14: longint);
    8: (Filler75: array[1..54] of byte; ItemCount15: longint);
    9: (Filler76: array[1..91] of byte; ItemValue32: byte) end;
  TVariantFieldRec3=record case word of 0: (ItemIndex13: integer);
    1: (Filler77: array[1..8] of byte; ItemWord3: word);
    2: (Filler78: array[1..10] of byte; ItemWord4: word);
    3: (Filler79: array[1..91] of byte; ItemValue33: byte) end;
  TVariantFieldRec4=record case word of 0: (ItemIndex14: integer) end;
  TVariantFieldRec5=record case word of 0: (ItemIndex15: integer);
    1: (Filler80: array[1..2] of byte; ItemIndex16: integer);
    2: (Filler81: array[1..2] of byte; ItemWord5: word);
    3: (Filler82: array[1..74] of byte; ItemField2: shortint);
    4: (Filler83: array[1..75] of byte; ItemValue34: byte);
    5: (Filler84: array[1..76] of byte; ItemValue35: byte);
    6: (Filler85: array[1..77] of byte; ItemValue36: byte);
    7: (Filler86: array[1..79] of byte; ItemValue37: byte);
    8: (Filler87: array[1..80] of byte; ItemValue38: byte);
    9: (Filler88: array[1..81] of byte; ItemValue39: byte);
    10: (Filler89: array[1..82] of byte; ItemValue40: byte);
    11: (Filler90: array[1..90] of byte; ItemValue41: byte);
    12: (Filler91: array[1..92] of byte; ItemValue42: byte) end;
  TVariantFieldRec6=record case word of 0: (ItemIndex17: integer);
    1: (Filler92: array[1..75] of byte; ItemValue43: byte);
    2: (Filler93: array[1..76] of byte; ItemValue44: byte);
    3: (Filler94: array[1..81] of byte; ItemValue45: byte);
    4: (Filler95: array[1..132] of byte; ItemPtr5: pointer) end;
  TVariantFieldRec7=record case word of 0: (ItemIndex18: integer);
    1: (Filler96: array[1..80] of byte; ItemValue46: byte);
    2: (Filler97: array[1..82] of byte; ItemValue47: byte) end;
  TVariantFieldRec8=record case word of 0: (Filler98: array[1..107] of byte; ItemValue48: byte);
    1: (Filler99: array[1..112] of byte; ItemField3: TReadProc);
    2: (Filler100: array[1..112] of byte; ItemCount16: longint);
    3: (Filler101: array[1..116] of byte; ItemCount17: longint) end;
  TVariantFieldRec9=record case word of 0: (Filler102: array[1..4] of byte; ItemIndex19: integer);
    1: (Filler103: array[1..18] of byte; ItemIndex20: integer);
    2: (Filler104: array[1..20] of byte; ItemIndex21: integer);
    3: (Filler105: array[1..101] of byte; ItemValue49: byte);
    4: (Filler106: array[1..102] of byte; ItemValue50: byte);
    5: (Filler107: array[1..103] of byte; ItemValue51: byte);
    6: (Filler108: array[1..104] of byte; ItemValue52: byte) end;
  TVariantFieldRec10=record case word of 0: (Filler109: array[1..100] of byte; ItemValue53: byte);
    1: (Filler110: array[1..102] of byte; ItemValue54: byte);
    2: (Filler111: array[1..104] of byte; ItemValue55: byte);
    3: (Filler112: array[1..105] of byte; ItemValue56: byte) end;
  TVariantFieldRec11=record case word of 0: (Filler113: array[1..4] of byte; ItemIndex22: integer);
    1: (Filler114: array[1..14] of byte; ItemIndex23: integer);
    2: (Filler115: array[1..16] of byte; ItemIndex24: integer);
    3: (Filler116: array[1..84] of byte; ItemValue57: byte);
    4: (Filler117: array[1..85] of byte; ItemValue58: byte);
    5: (Filler118: array[1..86] of byte; ItemValue59: byte) end;
  TVariantFieldRec12=record case word of 0: (Filler119: array[1..2] of byte; ItemIndex25: integer);
    1: (Filler120: array[1..26] of byte; ItemValue60: byte);
    2: (Filler121: array[1..42] of byte; ItemValue61: byte);
    3: (Filler122: array[1..78] of byte; ItemValue62: byte);
    4: (Filler123: array[1..79] of byte; ItemValue63: byte);
    5: (Filler124: array[1..81] of byte; ItemValue64: byte) end;
  TVariantFieldRec13=record case word of 0: (Filler125: array[1..84] of byte; ItemValue65: byte);
    1: (Filler126: array[1..85] of byte; ItemValue66: byte);
    2: (Filler127: array[1..86] of byte; ItemValue67: byte) end;
  TVariantFieldRec14=record case word of 0: (Filler128: array[1..10] of byte; ItemWord6: word);
    1: (Filler129: array[1..85] of byte; ItemValue68: byte);
    2: (Filler130: array[1..87] of byte; ItemValue69: byte);
    3: (Filler131: array[1..88] of byte; ItemValue70: byte) end;
  TVariantFieldRec15=record case word of 0: (Filler132: array[1..4] of byte; ItemIndex26: integer);
    1: (Filler133: array[1..6] of byte; ItemIndex27: integer);
    2: (Filler134: array[1..8] of byte; ItemIndex28: integer);
    3: (Filler135: array[1..10] of byte; ItemIndex29: integer) end;
  TVariantFieldRec16=record case word of 0: (Filler136: array[1..6] of byte; ItemIndex30: integer);
    1: (Filler137: array[1..10] of byte; ItemIndex31: integer);
    2: (Filler138: array[1..30] of byte; ItemCount18: longint);
    3: (Filler139: array[1..34] of byte; ItemCount19: longint);
    4: (Filler140: array[1..46] of byte; ItemCount20: longint);
    5: (Filler141: array[1..50] of byte; ItemCount21: longint);
    6: (Filler142: array[1..81] of byte; ItemValue71: byte);
    7: (Filler143: array[1..84] of byte; ItemValue72: byte);
    8: (Filler144: array[1..86] of byte; ItemValue73: byte);
    9: (Filler145: array[1..87] of byte; ItemValue74: byte);
    10: (Filler146: array[1..103] of byte; ItemValue75: byte);
    11: (Filler147: array[1..104] of byte; ItemValue76: byte);
    12: (Filler148: array[1..105] of byte; ItemValue77: byte) end;
  TVariantFieldRec17=record case word of 0: (Filler149: array[1..1] of byte; ItemValue78: byte);
    1: (Filler150: array[1..2] of byte; ItemValue79: byte);
    2: (Filler151: array[1..3] of byte; ItemValue80: byte);
    3: (Filler152: array[1..4] of byte; ItemValue81: byte);
    4: (Filler153: array[1..5] of byte; ItemValue82: byte);
    5: (Filler154: array[1..6] of byte; ItemValue83: byte);
    6: (Filler155: array[1..8] of byte; ItemPtr6: pointer) end;
  TVariantFieldRec18=record case word of 0: (Idx: integer);
    1: (Val11: byte);
    2: (Buf2: array[1..2] of byte);
    3: (Filler156: array[1..1] of byte; Val12: byte) end;
  TVariantFieldRec19=record case word of 0: (ItemIndex32: integer);
    1: (Filler157: array[1..2] of byte; ItemIndex33: integer);
    2: (Filler158: array[1..4] of byte; ItemIndex34: integer);
    3: (Filler159: array[1..8] of byte; ItemIndex35: integer);
    4: (Filler160: array[1..26] of byte; ItemValue84: byte);
    5: (Filler161: array[1..42] of byte; ItemValue85: byte);
    6: (Filler162: array[1..58] of byte; ItemValue86: byte);
    7: (Filler163: array[1..75] of byte; ItemValue87: byte);
    8: (Filler164: array[1..79] of byte; ItemValue88: byte);
    9: (Filler165: array[1..81] of byte; ItemValue89: byte);
    10: (Filler166: array[1..94] of byte; ItemValue90: byte);
    11: (Filler167: array[1..124] of byte; ItemField4: TByteArray12);
    12: (Filler168: array[1..132] of byte; ItemPtr7: pointer) end;
  TVariantFieldRec20=record case word of 0: (ItemIndex36: integer);
    1: (Filler169: array[1..22] of byte; ItemCount22: longint);
    2: (Filler170: array[1..80] of byte; ItemValue91: byte);
    3: (Filler171: array[1..82] of byte; ItemValue92: byte);
    4: (Filler172: array[1..83] of byte; ItemValue93: byte);
    5: (Filler173: array[1..96] of byte; ItemValue94: byte);
    6: (Filler174: array[1..97] of byte; ItemValue95: byte);
    7: (Filler175: array[1..98] of byte; ItemValue96: byte) end;
  TVariantFieldRec21=record case word of 0: (ItemIndex37: integer);
    1: (Filler176: array[1..22] of byte; ItemCount23: longint);
    2: (Filler177: array[1..96] of byte; ItemValue97: byte);
    3: (Filler178: array[1..97] of byte; ItemValue98: byte);
    4: (Filler179: array[1..98] of byte; ItemValue99: byte) end;
  TVariantFieldRec22=record case word of 0: (ItemIndex38: integer);
    1: (Filler180: array[1..81] of byte; ItemValue100: byte) end;
  TVariantFieldRec23=record case word of 0: (ItemIndex39: integer);
    1: (Filler181: array[1..81] of byte; ItemValue101: byte) end;
  TVariantFieldRec24=record case word of 0: (ItemIndex40: integer);
    1: (Filler182: array[1..6] of byte; ItemIndex41: integer);
    2: (Filler183: array[1..6] of byte; ItemWord7: word);
    3: (Filler184: array[1..12] of byte; ItemIndex42: integer);
    4: (Filler185: array[1..12] of byte; ItemWord8: word);
    5: (Filler186: array[1..16] of byte; ItemWord9: word);
    6: (Filler187: array[1..20] of byte; ItemWord10: word);
    7: (Filler188: array[1..26] of byte; ItemCount24: longint);
    8: (Filler189: array[1..34] of byte; ItemPtr8: pointer);
    9: (Filler190: array[1..34] of byte; ItemIndex43: integer);
    10: (Filler191: array[1..34] of byte; ItemCount25: longint);
    11: (Filler192: array[1..38] of byte; ItemCount26: longint);
    12: (Filler193: array[1..81] of byte; ItemValue102: byte);
    13: (Filler194: array[1..82] of byte; ItemValue103: byte);
    14: (Filler195: array[1..84] of byte; ItemValue104: byte);
    15: (Filler196: array[1..86] of byte; ItemValue105: byte);
    16: (Filler197: array[1..87] of byte; ItemValue106: byte);
    17: (Filler198: array[1..104] of byte; ItemValue107: byte);
    18: (Filler199: array[1..105] of byte; ItemValue108: byte) end;
  TVariantFieldRec25=record case word of 0: (Filler200: array[1..4] of byte; ItemWord11: word);
    1: (Filler201: array[1..6] of byte; ItemWord12: word);
    2: (Filler202: array[1..26] of byte; ItemWord13: word);
    3: (Filler203: array[1..26] of byte; ItemCount27: longint);
    4: (Filler204: array[1..34] of byte; ItemWord14: word);
    5: (Filler205: array[1..34] of byte; ItemCount28: longint);
    6: (Filler206: array[1..38] of byte; ItemWord15: word) end;
  POctet=^byte;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec5;
  PVariant4=^TVariantFieldRec6;
  PVariant5=^TVariantFieldRec8;
  PVariant6=^TVariantFieldRec9;
  PVariant7=^TVariantFieldRec11;
  PVariant8=^TVariantFieldRec12;
  PVariant9=^TVariantFieldRec14;
  PVariant10=^TVariantFieldRec16;
  PVariant11=^TVariantFieldRec19;
  PVariant12=^TVariantFieldRec20;
  PVariant13=^TVariantFieldRec21;
  PVariant14=^TVariantFieldRec22;
  PVariant15=^TVariantFieldRec23;
  PVariant16=^TVariantFieldRec24;
  PVariant17=^TVariantFieldRec25;
var
  PortIrqsBuffer: array[0..65519] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..65519] of byte absolute PortControls;
  InfoNum2Buffer: array[0..65519] of byte absolute InfoNum2;
  UartNumBuffer: array[0..65519] of byte absolute UartNum;
  UartNum2Buffer: array[0..65519] of byte absolute UartNum2;
  PortVectorsBuffer: array[0..65519] of byte absolute PortVectors;
  UartFlagBuffer: array[0..65519] of byte absolute UartFlag;
  UartOffsetsBuffer: array[0..65519] of byte absolute UartOffsets;
  UartCascadeBuffer: array[0..65519] of byte absolute UartCascade;
  UartBuf4Buffer: array[0..65519] of byte absolute UartBuf4;
  PortAddressesBuffer: array[0..32759] of integer absolute PortAddresses;
  UartControlsBuffer: array[0..32759] of integer absolute UartControls;
  UartNumBuffer2: array[0..32759] of integer absolute UartNum;
  PortNumBuffer: array[0..16379] of longint absolute PortNum;
  UartLong3Buffer: array[0..16379] of pointer absolute UartLong3;
  UartFlag2Value: byte absolute UartFlag2;
  UartFlag3Value: byte absolute UartFlag3;
  UartNum3Value: byte absolute UartNum3;
  UartNum4Value: byte absolute UartNum4;
  ParityOptionsValue: byte absolute ParityOptions;
  DigiFlagValue: byte absolute DigiFlag;
  DigiFlag2Value: byte absolute DigiFlag2;
  UartDefaultsValue: byte absolute UartDefaults;
  UtilLongIndex: integer absolute UtilLong;
  UartNum5Index: integer absolute UartNum5;
  DigiNum3Index: integer absolute DigiNum3;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  UartLong3Count: longint absolute UartLong3;
  Addr2: pointer absolute ExitProc;
  UartLong4Ptr: pointer absolute UartLong4;
  UartLong5Ptr: pointer absolute UartLong5;
  UartLong6Ptr: pointer absolute UartLong6;
  UartBuf3Ptr: pointer absolute UartBuf3;
  IrqPLongPtr: pointer absolute IrqPLong;
  DigiNum2Ptr: pointer absolute DigiNum2;
  IrqPLong2Ptr: pointer absolute IrqPLong2;
  UtilLong10Ptr: pointer absolute UtilLong10;
  DigiLongPtr: pointer absolute DigiLong;
  UtilLong11Ptr: pointer absolute UtilLong11;
  UtilLong12Ptr: pointer absolute UtilLong12;
  RegFLongPtr: pointer absolute RegFLong;
  UartLong7Ptr: pointer absolute UartLong7;
  UILongPtr: pointer absolute UILong;
  UartLong8Ptr: pointer absolute UartLong8;
  UILong2Ptr: pointer absolute UILong2;
  DigiLong2Ptr: pointer absolute DigiLong2;
  KeysLong2Ptr: pointer absolute KeysLong2;
  MainLongPtr: pointer absolute MainLong;
  MainLong2Ptr: pointer absolute MainLong2;
  MainLong3Ptr: pointer absolute MainLong3;
  MainLong4Ptr: pointer absolute MainLong4;
  DigiLong3Ptr: pointer absolute DigiLong3;
  DigiLong4Ptr: pointer absolute DigiLong4;
  DigiLong5Ptr: pointer absolute DigiLong5;
  ComLong2Ptr: pointer absolute ComLong2;
  DigiLong6Ptr: pointer absolute DigiLong6;
  ComLong3Ptr: pointer absolute ComLong3;
  DigiLong7Ptr: pointer absolute DigiLong7;
  DigiLong8Ptr: pointer absolute DigiLong8;
  DigiLong9Ptr: pointer absolute DigiLong9;
  DigiLong10Ptr: pointer absolute DigiLong10;
  DigiLong11Ptr: pointer absolute DigiLong11;
  DigiLong12Ptr: pointer absolute DigiLong12;
  DigiNum3Word: word absolute DigiNum3;
{$F+}
{$F-}procedure ProcessApUart(Arg4: longint; Arg13: byte); external; {$F+}
{$F-}procedure RunApUart(Arg13: longint); external; {$F+}
{$F-}procedure UartIntOne; external; {$F+}
{$F-}procedure UartIntTwo; external; {$F+}
{$F-}procedure UartIntThree; external; {$F+}
{$F-}procedure UartIntFour; external; {$F+}
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Install the service routine. }
procedure AllocateApUart(var Arg; Arg2: byte; Arg3: integer; Arg4: integer);
label Branch;
var Val13: byte;
  Val14: byte;
  Val15: byte;
  Val16: byte;
  Val17: byte;
  Val18: byte;
  Temp: shortint absolute Arg2;
begin
  DigiNum3Index := 0;
  longint(Arg) := 0;
  if ((not GetApMisc(Arg3, 10, (-15))) or (not GetApMisc(Arg4, 10, (-15)))) then
    DigiNum3Index := 8901
  else
  begin
    if (not TryGetMem(Arg, 136)) then
      DigiNum3Index := 8
    else
    begin
      with PVariant(pointer(Arg))^ do
      begin
        ItemCount5 := 0;
        if ((not TryGetMem(ItemValue2, Arg3)) or (not TryGetMem(ItemValue3, Arg4))) then
          DigiNum3Index := 8
        else
        begin
          if ((Arg2=2) or (Arg2=3)) then
          begin
            if ((UartDefaultsValue=0) or ((UartDefaultsValue=2) and IsPS2)) then
            begin
              PortAddressesBuffer[Temp] := UartControlsBuffer[Temp];
              PortIrqsBuffer[Temp] := InfoNum2Buffer[Temp];
              PortControlsBuffer[Temp] := UartNumBuffer[Temp];
            end
            else
            begin
              if ((UartDefaultsValue=1) or ((UartDefaultsValue=2) and (not IsPS2))) then
              begin
                PortAddressesBuffer[Temp] := UartNumBuffer2[Temp];
                PortIrqsBuffer[Temp] := UartNum2Buffer[Temp];
                PortControlsBuffer[Temp] := PortVectorsBuffer[Temp];
              end;
            end;
          end;
          ItemIndex := PortAddressesBuffer[Temp];
          ItemValue5 := PortControlsBuffer[Temp];
          ItemValue4 := Arg2;
          if ((not UartTest1(ItemIndex)) or (not UartTest2(ItemIndex))) then
            DigiNum3Index := 8906
          else
          begin
            SaveUartState(ItemIndex, ItemValue31);
            Val13 := 0;
            Val15 := 1;
            while ((Val13=0) and (Val15<=36)) do
            begin
              if (PortNumBuffer[Val15]=0) then
              begin
                Val14 := 0;
                Val16 := 1;
                while ((Val14=0) and (Val16<=4)) do
                begin
                  if (UartBuf4Buffer[Val16]=0) then
                  begin
                    Val14 := 1;
                    UartBuf4Buffer[Val16] := 1;
                    ItemValue8 := Val16;
                  end
                  else
                    inc(Val16);
                end;
                if (Val14=0) then
                begin
                  DigiNum3Index := 2900;
                  goto Branch;
                end;
                ItemValue7 := Val15;
                PortNumBuffer[Val15] := longint(Arg);
                Val13 := 1;
              end
              else
                inc(Val15);
            end;
            if (Val13=0) then
              DigiNum3Index := 2900
            else
            begin
              ItemValue10 := 0;
              ItemValue11 := 0;
              ItemValue12 := 0;
              ItemValue13 := DigiFlagValue;
              ItemValue14 := DigiFlag2Value;
              ItemValue27 := 0;
              ItemValue26 := 0;
              ItemValue28 := 0;
              ItemValue25 := 0;
              ItemValue19 := 1;
              ItemIndex3 := Arg3;
              ItemIndex5 := Arg4;
              ItemIndex4 := 0;
              ItemCount2 := ItemCount;
              ItemCount3 := ItemCount;
              ItemCount4 := ItemCount;
              inc(ItemIndex8, ItemIndex3);
              ItemIndex6 := 0;
              ItemCount6 := ItemCount5;
              ItemCount7 := ItemCount5;
              ItemCount8 := ItemCount5;
              inc(ItemIndex9, ItemIndex5);
              ItemValue20 := 0;
              ItemCount9 := 0;
              ItemCount10 := 0;
              ItemCount11 := 0;
              ItemIndex2 := UtilLongIndex;
              ItemValue15 := 0;
              ItemValue16 := 1;
              ItemValue17 := 1;
              ItemValue18 := 0;
              ItemIndex7 := 0;
              ItemPtr := @ApUartSetVector;
              ItemPtr2 := @RunApPort;
              ItemCount12 := 0;
              ItemPtr3 := @GetApPort7;
              ItemValue30 := 0;
              ItemValue29 := 0;
              if (ClassifyUart(ItemIndex, 0)=1) then
                ItemValue21 := 1
              else
                ItemValue21 := 0;
              uGetLine(pointer(Arg), ItemValue, ItemValue22, ItemValue23, ItemValue24, 1);
              ItemValue9 := 0;
              uGetModem(pointer(Arg), Val17, Val18);
              ItemValue6 := PortIrqsBuffer[ItemField];
              ApUartSetVector2(pointer(Arg), 0);
              uActivatePort(pointer(Arg), 1);
              exit;
            end;
          end;
        end;
Branch:
        ReleaseMem(ItemValue2, Arg3);
        ReleaseMem(ItemValue3, Arg4);
      end;
      ReleaseMem(Arg, 136);
    end;
  end;
end;
{ Init port. }
procedure uInitPort(var Arg5; Arg6: byte; Arg7: integer; Arg8: integer; Arg9: byte; Arg10: byte; Arg: byte; Arg2: integer;
  Arg3: integer;
  Arg4: integer);
var Temp2: boolean;
  Val13: byte absolute Temp2;
  Temp3: TDataView absolute Arg8;
begin
  AllocateApUart(Arg5, Arg6, Arg2, Arg3);
  if (DigiNum3Index=0) then
  begin
    with PVariant8(pointer(Arg5))^ do
    begin
      uSetLine(pointer(Arg5), Temp3.Total, Arg9, Arg10, Arg);
      if (DigiNum3Index<>0) then
      begin
        ApUartSetVector2(pointer(Arg5), 1);
        PortNumBuffer[ItemValue62] := 0;
        UartBuf4Buffer[ItemValue63] := 0;
        ReleaseMem(Arg5, 136);
        ReleaseMem(ItemValue60, Arg2);
        ReleaseMem(ItemValue61, Arg3);
        exit;
      end;
      Temp2 := FlagIsSet(ItemIndex25, 4096);
      if (Val13<>0) then
        ItemIndex25 := (Arg4 or 4096)
      else
        ItemIndex25 := Arg4;
      Temp2 := FlagIsSet(ItemIndex25, 64);
      if (Val13<>0) then
        ItemValue64 := (ItemValue64 or 3);
    end;
    uSetModem(pointer(Arg5), Val13, Val13);
  end;
end;
{ Ap uart set vector. }
procedure ApUartSetVector(var Arg4);
label Branch2, Branch3, Branch4, Branch5;
var Val13: byte;
  Idx2: integer;
begin
  DigiNum3Index := 0;
  if (longint(Arg4)=0) then exit;
  Idx2 := PDataView(pointer(Arg4))^.Val7;
  with PVariant11(pointer(Arg4))^ do
  begin
    ApUartSetVector2(pointer(Arg4), 0);
    if FlagIsSet(ItemIndex33, 16) then
      RestoreUartState(ItemIndex32, ItemField4)
    else
    begin
      setintvec(ItemValue87, ItemPtr7);
      ItemValue89 := (ItemValue89 and 247);
      Port[(ItemIndex32 + 4)] := ItemValue89;
    end;
    if FlagIsSet(ItemIndex33, 32) then
      Port[(ItemIndex32 + 4)] := 0;
    goto Branch2;
Branch2:
    Val13 := Port[(ItemIndex32 + 5)];
    goto Branch3;
Branch3:
    Val13 := Port[(ItemIndex32 + 6)];
    goto Branch4;
Branch4:
    Val13 := Port[ItemIndex32];
    goto Branch5;
Branch5:
    Val13 := Port[(ItemIndex32 + 2)];
    ReleaseMem(ItemValue84, ItemIndex34);
    ReleaseMem(ItemValue85, ItemIndex35);
    if (ItemValue90<>0) then
      ReleaseMem(ItemValue86, ItemIndex34);
    UartBuf4Buffer[ItemValue88] := 0;
  end;
  ReleaseMem(Arg4, 136);
  longint(Arg4) := 0;
  PortNumBuffer[Idx2] := 0;
end;
{ Set the UART registers. }
procedure SetApUart(Arg: byte; Arg2: integer; Arg3: byte; Arg4: byte);
var Temp4: shortint absolute Arg;
begin
  DigiNum3Index := 0;
  if (Arg2<>0) then
    PortAddressesBuffer[Temp4] := Arg2;
  if (Arg3<>0) then
    PortIrqsBuffer[Temp4] := Arg3;
  if (Arg4<>0) then
    PortControlsBuffer[Temp4] := Arg4;
end;
{ Set line. }
procedure uSetLine(Arg9: pointer; Arg: longint; Arg2: byte; Arg3: byte; Arg4: byte);
label Branch6, Branch7, Branch8, Branch9, Branch10, Branch11;
var Temp5: TVariantFieldRec18;
  Val15: byte;
  Temp: shortint absolute Arg2;
  Temp6: shortint absolute Arg3;
  Temp7: shortint absolute Arg4;
begin
  DigiNum3Index := 0;
  with PVariant12(Arg9)^ do
  begin
    if (Arg<>0) then
    begin
      if ((Arg<1) or (Arg>115200)) then
      begin
        SetApUart3(Arg9, 18903);
        exit;
      end;
      Temp5.Idx := (115200 div Arg);
      asm
    pushf
    cli
end;
      Port[(ItemIndex36 + 3)] := 128;
      goto Branch6;
Branch6:
      Port[(ItemIndex36 + 0)] := Temp5.Val11;
      goto Branch7;
Branch7:
      Port[(ItemIndex36 + 1)] := Temp5.Val12;
      goto Branch8;
Branch8:
      Port[(ItemIndex36 + 3)] := ItemValue93;
      asm
    popf
end;
      ItemCount22 := Arg;
    end;
    ItemValue93 := 0;
    ItemValue93 := ((UartFlagBuffer[Temp] or UartOffsetsBuffer[Temp6]) or UartCascadeBuffer[Temp7]);
    Port[(ItemIndex36 + 3)] := ItemValue93;
    ItemValue94 := Arg2;
    ItemValue95 := Arg3;
    ItemValue96 := Arg4;
    if (Arg<>0) then
    begin
      ItemValue92 := Port[(ItemIndex36 + 5)];
      goto Branch9;
Branch9:
      ItemValue91 := Port[(ItemIndex36 + 6)];
      goto Branch10;
Branch10:
      Val15 := Port[ItemIndex36];
      goto Branch11;
Branch11:
      Val15 := Port[(ItemIndex36 + 2)];
    end;
  end;
end;
{ Get line. }
procedure uGetLine(Arg5: pointer; var Arg7; var Arg9; var Arg; var Arg3; Arg4: byte);
label Branch12, Branch13, Branch14;
var Idx3: integer;
  Num8: word absolute Idx3;
  Val15: byte;
  Val16: byte;
  Val17: byte;
  Temp8: boolean;
  Val18: byte absolute Temp8;
  Idx4: integer;
  Idx5: integer;
  Idx6: integer;
  Num9: word absolute Idx6;
begin
  DigiNum3Index := 0;
  with PVariant13(Arg5)^ do
  begin
    if (Arg4=0) then
    begin
      longint(Arg7) := ItemCount23;
      byte(Arg9) := ItemValue97;
      byte(Arg) := ItemValue98;
      byte(Arg3) := ItemValue99;
    end
    else
    begin
      asm
    pushf
    cli
end;
      Idx6 := 1;
      repeat
        Val17 := Port[(ItemIndex37 + 5)];
        Temp8 := ((Val17 and 64)=64);
        if (Val18=0) then
        begin
          Idx6 := (Idx6 + 2);
          Idx6 := (Idx6 - 1);
          Temp8 := (Num9>30000);
        end;
      until (Val18<>0);
      Val15 := Port[(ItemIndex37 + 3)];
      goto Branch12;
Branch12:
      Port[(ItemIndex37 + 3)] := 128;
      Idx4 := Port[(ItemIndex37 + 0)];
      goto Branch13;
Branch13:
      Idx5 := Port[(ItemIndex37 + 1)];
      goto Branch14;
Branch14:
      Port[(ItemIndex37 + 3)] := Val15;
      asm
    popf
end;
      Idx3 := ((Idx5 shl 8) + Idx4);
      if (Idx3<>0) then
        longint(Arg7) := (115200 div longint(Num8))
      else
        longint(Arg7) := 115200;
      byte(Arg) := ((Val15 and 3) + 5);
      if ((Val15 and 4)=4) then
        byte(Arg3) := 2
      else
        byte(Arg3) := 1;
      Val16 := ((Val15 shr 3) and 7);
      case Val16 of
        0, 2, 4, 6:
          byte(Arg9) := 0;
        1:
          byte(Arg9) := 1;
        3:
          byte(Arg9) := 2;
        5:
          byte(Arg9) := 3;
        7:
          byte(Arg9) := 4;
      end;
      ItemCount23 := longint(Arg7);
      ItemValue97 := byte(Arg9);
      ItemValue98 := byte(Arg);
      ItemValue99 := byte(Arg3);
    end;
  end;
end;
{ Set modem. }
procedure uSetModem(Arg2: pointer; Arg3: byte; Arg4: byte);
begin
  DigiNum3Index := 0;
  with PVariant14(Arg2)^ do
  begin
    ItemValue100 := 8;
    if (Arg3<>0) then
      ItemValue100 := (ItemValue100 or 1);
    if (Arg4<>0) then
      ItemValue100 := (ItemValue100 or 2);
    Port[(ItemIndex38 + 4)] := ItemValue100;
  end;
end;
{ Get modem. }
procedure uGetModem(Arg10: pointer; var Arg2; var Arg4);
var Val13: byte;
begin
  DigiNum3Index := 0;
  with PVariant15(Arg10)^ do
  begin
    Val13 := Port[(ItemIndex39 + 4)];
    if ((Val13 and 1)=1) then
      byte(Arg2) := 1
    else
      byte(Arg2) := 0;
    if ((Val13 and 2)=2) then
      byte(Arg4) := 1
    else
      byte(Arg4) := 0;
    ItemValue101 := Val13;
  end;
end;
{ Set the UART registers. }
procedure SetApUart2(Arg2: pointer; var Arg4);
var Val13: byte;
  ParamView: longint absolute Arg2;
begin
  DigiNum3Index := 0;
  with PVariant16(Arg2)^ do
  begin
    if (ItemWord7<=0) then
    begin
      byte(Arg4) := 255;
      SetApUart3(Arg2, 12922);
      DigiNum3Index := 2922;
    end
    else
    begin
      byte(Arg4) := POctet(ItemPtr8)^;
      inc(ItemIndex43);
      if (ItemCount25=ItemCount26) then
        ItemCount25 := ItemCount24;
      dec(ItemIndex41);
      Val13 := ItemValue103;
      if ((Val13 and 2)=2) then
        DigiNum3Index := 2901
      else
      begin
        if ((Val13 and 4)=4) then
          DigiNum3Index := 2902
        else
        begin
          if ((Val13 and 8)=8) then
            DigiNum3Index := 2903
          else
            DigiNum3Index := 0;
        end;
      end;
      if (DigiNum3Index<>0) then
        ItemValue103 := (ItemValue103 and 241);
      if ((DigiNum3Index=0) and (ItemWord8>0)) then
      begin
        DigiNum3Index := 2921;
        ItemIndex42 := 0;
      end;
      if (DigiNum3Index<>0) then
        SetApUart3(Arg2, (DigiNum3Index + 10000));
      if ((ItemValue107<>0) and ((ItemValue108<>0) and (ItemWord7<ItemWord10))) then
      begin
        ItemValue102 := (ItemValue102 xor ItemValue107);
        Port[(ItemIndex40 + 4)] := ItemValue102;
        ItemValue108 := 0;
      end;
      if ((ItemValue104<>0) and ((ItemValue105<>0) and (ItemWord7<ItemWord9))) then
      begin
        ItemValue105 := 0;
        ProcessApUart(ParamView, ItemValue106);
      end;
    end;
  end;
end;
{ Peek char. }
procedure uPeekChar(Arg: pointer; var Arg3; Arg4: integer);
var Total2: longint;
  Idx2: integer absolute Total2;
  Addr3: pointer absolute Total2;
  Total3: longint;
  Idx4: integer absolute Total3;
  Num10: word absolute Arg4;
begin
  DigiNum3Index := 0;
  with PVariant17(Arg)^ do
  begin
    if (ItemWord12<Num10) then
    begin
      byte(Arg3) := 255;
      SetApUart3(Arg, 12922);
      DigiNum3Index := 2922;
      exit;
    end;
    if (Num10>ItemWord11) then
    begin
      SetApUart3(Arg, 18904);
      exit;
      exit;
    end;
    dec(Arg4);
    Total3 := ItemWord14;
    inc(Total3, Num10);
    if ((Total3<65521) and (ItemWord15>Total3)) then
    begin
      Total3 := Num10;
      Total2 := ItemCount28;
    end
    else
    begin
      dec(Total3, (ItemWord11 + ItemWord13));
      Total2 := ItemCount27;
    end;
  end;
  inc(Idx2, Idx4);
  byte(Arg3) := POctet(Addr3)^;
end;
{ Put char. }
procedure uPutChar(Arg3: pointer; Arg4: byte);
begin
  DigiNum3Index := 0;
  with PVariant2(Arg3)^ do
  begin
    if (ItemValue32<>0) then
    begin
      if (ItemWord2<ItemWord) then
      begin
        asm
    pushf
    cli
end;
        POctet(ItemPtr4)^ := Arg4;
        inc(ItemIndex11);
        inc(ItemIndex12);
        if (ItemCount14=ItemCount15) then
          ItemCount14 := ItemCount13;
        uStartTransmitter(Arg3);
        asm
    popf
end;
      end
      else
      begin
        SetApUart3(Arg3, 12921);
        exit;
      end;
      exit;
    end;
    if ((Port[(ItemIndex10 + 5)] and 32)=32) then
    begin
      Port[ItemIndex10] := Arg4;
      exit;
    end;
  end;
  SetApUart3(Arg3, 12921);
  exit;
end;
{ Start transmitter. }
procedure uStartTransmitter(Arg4: pointer);
var Total4: longint absolute Arg4;
  padL: array[1..4] of byte;
begin
  if (PDataView(Arg4)^.Val10<>0) then
    RunApUart(Total4);
end;
{ Char ready. }
function uCharReady(var Arg4): boolean;
var padL: array[1..4] of byte;
begin
  uCharReady := (TDataView(Arg4).Num7>0);
end;
{ Trans ready. }
function uTransReady(var Arg4): boolean;
begin
  with TVariantFieldRec3(Arg4) do
  begin
    if (ItemValue33<>0) then
      uTransReady := (ItemWord3>ItemWord4)
    else
      uTransReady := ((Port[(ItemIndex13 + 5)] and 32)=32);
  end;
end;
{ Send break. }
procedure uSendBreak(var Arg4);
label Branch15;
var Val13: byte;
  Val14: byte;
begin
  with TVariantFieldRec4(Arg4) do
  begin
    DigiNum3Index := 0;
    Val13 := Port[(ItemIndex14 + 3)];
    asm
    pushf
    cli
end;
    repeat
      Val14 := Port[(ItemIndex14 + 5)];
    until ((Val14 and 32)=32);
    Port[ItemIndex14] := 0;
    repeat
      Val14 := Port[(ItemIndex14 + 5)];
    until ((Val14 and 32)=32);
    Port[(ItemIndex14 + 3)] := (Val13 or 64);
    goto Branch15;
Branch15:
    repeat
      Val14 := Port[(ItemIndex14 + 5)];
    until ((Val14 and 64)=64);
    Port[(ItemIndex14 + 3)] := Val13;
  end;
  asm
    popf
end;
end;
{ Activate port. }
procedure uActivatePort(Arg3: pointer; Arg4: byte);
label Branch16, Branch17, Branch18, Branch19, Branch20;
var Val13: byte;
  Val14: byte;
  Val15: byte;
  Idx7: integer;
  Idx4: integer;
begin
  with PVariant3(Arg3)^ do
  begin
    asm
    pushf
    cli
end;
    ItemValue36 := 13;
    Port[(ItemIndex15 + 1)] := 0;
    goto Branch16;
Branch16:
    Port[(ItemIndex15 + 1)] := ItemValue36;
    ItemValue40 := Port[(ItemIndex15 + 5)];
    goto Branch17;
Branch17:
    ItemValue38 := Port[(ItemIndex15 + 6)];
    goto Branch18;
Branch18:
    Idx4 := Port[ItemIndex15];
    goto Branch19;
Branch19:
    Idx4 := Port[(ItemIndex15 + 2)];
    ItemValue35 := PortIrqsBuffer[ItemField2];
    case ItemValue35 of
      0..7:
      begin
        Val15 := (1 shl ItemValue35);
        Idx7 := 33;
        ItemWord5 := (word(ItemIndex16) and 61439);
      end;
      8..15:
      begin
        Val15 := (1 shl (ItemValue35 - 8));
        Idx7 := 161;
        ItemIndex16 := (ItemIndex16 or 4096);
      end;
    end;
    if (Arg4<>0) then
      setintvec(ItemValue34, UartLong3Buffer[ItemValue37]);
    Val13 := Port[Idx7];
    Val14 := (not Val15);
    Port[Idx7] := (Val13 and Val14);
    if (ItemValue35>7) then
    begin
      Val14 := Port[33];
      goto Branch20;
Branch20:
      Port[33] := (Val14 and 251);
    end;
    ItemValue39 := Port[(ItemIndex15 + 4)];
    ItemValue39 := (ItemValue39 or 8);
    Port[(ItemIndex15 + 4)] := ItemValue39;
    ItemValue41 := 1;
    ItemValue42 := 0;
  end;
  asm
    popf
end;
end;
{ Ap uart set vector. }
procedure ApUartSetVector2(Arg3: pointer; Arg4: byte);
label Branch21, Branch22, Branch23, Branch24, Branch25, Branch26;
var Val13: byte;
  Val14: byte;
  Idx2: integer;
  Val17: byte;
begin
  with PVariant4(Arg3)^ do
  begin
    asm
    pushf
    cli
end;
    ItemValue45 := (ItemValue45 and 247);
    Port[(ItemIndex17 + 4)] := ItemValue45;
    goto Branch21;
Branch21:
    Port[(ItemIndex17 + 1)] := 0;
    goto Branch22;
Branch22:
    Val17 := Port[(ItemIndex17 + 5)];
    goto Branch23;
Branch23:
    Val17 := Port[(ItemIndex17 + 6)];
    goto Branch24;
Branch24:
    Val17 := Port[ItemIndex17];
    goto Branch25;
Branch25:
    Val17 := Port[(ItemIndex17 + 2)];
    case ItemValue44 of
      0..7:
      begin
        Val13 := (1 shl ItemValue44);
        Idx2 := 33;
      end;
      8..15:
      begin
        Val13 := (1 shl (ItemValue44 - 8));
        Idx2 := 161;
      end;
    end;
    Val14 := Port[Idx2];
    goto Branch26;
Branch26:
    Port[Idx2] := (Val14 or Val13);
    if (Arg4<>0) then
      setintvec(ItemValue43, ItemPtr5);
  end;
  asm
    popf
end;
end;
{ Save port. }
procedure uSavePort(var Arg2; var Arg4);
begin
  SaveUartState(integer(Arg2), Arg4);
end;
{ Restore port. }
procedure uRestorePort(var Arg2; var Arg4);
label Branch27, Branch28;
var Val13: byte;
begin
  with TVariantFieldRec7(Arg2) do
  begin
    RestoreUartState(ItemIndex18, TByteArray12(Arg4));
    ItemValue47 := Port[(ItemIndex18 + 5)];
    goto Branch27;
Branch27:
    ItemValue46 := Port[(ItemIndex18 + 6)];
    Val13 := Port[ItemIndex18];
    goto Branch28;
Branch28:
    Val13 := Port[(ItemIndex18 + 2)];
  end;
end;
{ Set the UART registers. }
procedure SetApUart3(Arg3: pointer; Arg4: integer);
var Val19: byte absolute Arg4;
begin
  DigiNum3Index := Arg4;
  with PVariant5(Arg3)^ do
  begin
    if (longint(@RunApPort)<>ItemCount16) then
      ItemField3(ItemCount17, Val19);
    if (ItemValue48<>0) then
      DigiNum3Word := (DigiNum3Word mod 10000);
  end;
end;
{ Update line status. }
function uUpdateLineStatus(var Arg4): byte;
var padL: array[1..4] of byte;
begin
  TDataView(Arg4).Val9 := Port[(integer(Arg4) + 5)];
  uUpdateLineStatus := TDataView(Arg4).Val9;
end;
{ Update modem status. }
function uUpdateModemStatus(var Arg4): byte;
begin
  uUpdateModemStatus := TDataView(Arg4).Val8;
end;
{ Set the UART registers. }
procedure SetApUart4(Arg10: pointer; Arg: byte; Arg2: integer; Arg3: integer; Arg4: integer);
begin
  DigiNum3Index := 0;
  with PVariant6(Arg10)^ do
  begin
    if (Arg<>0) then
    begin
      if (Arg4=0) then
      begin
        SetApUart3(Arg10, 18904);
        exit;
      end;
      if ((not GetApMisc(Arg2, 10, ItemIndex19)) or (not GetApMisc(Arg3, 10, Arg2))) then
      begin
        SetApUart3(Arg10, 18901);
        exit;
      end;
      ItemValue49 := 0;
      ItemValue50 := 0;
      if FlagIsSet(Arg4, 4) then
      begin
        ItemValue50 := 32;
        ItemValue49 := (ItemValue49 or 32);
        if FlagIsSet(Arg4, 64) then
          ItemValue49 := (ItemValue49 and 223);
      end;
      if FlagIsSet(Arg4, 8) then
      begin
        ItemValue50 := (ItemValue50 or 16);
        ItemValue49 := (ItemValue49 or 16);
        if FlagIsSet(Arg4, 128) then
          ItemValue49 := (ItemValue49 and 239);
      end;
      ItemValue51 := 0;
      ItemValue52 := 0;
      if FlagIsSet(Arg4, 1) then
      begin
        ItemValue52 := 1;
        ItemValue51 := 1;
        if FlagIsSet(Arg4, 16) then
          ItemValue51 := (ItemValue51 and 254);
      end;
      if FlagIsSet(Arg4, 2) then
      begin
        ItemValue52 := (ItemValue52 or 2);
        ItemValue51 := (ItemValue51 or 2);
        if FlagIsSet(Arg4, 32) then
          ItemValue51 := (ItemValue51 and 253);
      end;
      ItemIndex20 := Arg2;
      ItemIndex21 := Arg3;
    end
    else
    begin
      ItemValue52 := 0;
      ItemValue50 := 0;
    end;
  end;
end;
{ H w flow get. }
function uHWFlowGet(var Arg4): byte;
var Val14: byte;
begin
  with TVariantFieldRec10(Arg4) do
  begin
    if ((ItemValue55=0) and (ItemValue54=0)) then
      Val14 := 0
    else
    begin
      if ((ItemValue56<>0) and (ItemValue53=1)) then
        Val14 := 4
      else
      begin
        if (ItemValue53=1) then
          Val14 := 2
        else
        begin
          if (ItemValue56<>0) then
            Val14 := 3
          else
            Val14 := 1;
        end;
      end;
    end;
  end;
  uHWFlowGet := Val14;
end;
{ S w flow set. }
procedure uSWFlowSet(Arg10: pointer; Arg: byte; Arg2: integer; Arg3: integer; Arg4: integer);
var Val19: byte absolute Arg4;
begin
  DigiNum3Index := 0;
  with PVariant7(Arg10)^ do
  begin
    if (Arg<>0) then
    begin
      if (FlagIsSet(Arg4, 1) and ((not GetApMisc(Arg2, 10, ItemIndex22)) or (not GetApMisc(Arg3, 10, Arg2)))) then
      begin
        SetApUart3(Arg10, 18901);
        exit;
      end;
      ItemValue57 := Val19;
      ItemIndex23 := Arg2;
      ItemIndex24 := Arg3;
      ItemValue58 := 0;
      ItemValue59 := 0;
    end
    else
      ItemValue57 := 0;
  end;
end;
{ S w flow get. }
function uSWFlowGet(var Arg4): byte;
var Val14: byte;
begin
  with TVariantFieldRec13(Arg4) do
  begin
    if (ItemValue65=0) then
      Val14 := 0
    else
    begin
      if ((ItemValue67<>0) and (ItemValue66<>0)) then
        Val14 := 4
      else
      begin
        if (ItemValue67<>0) then
          Val14 := 3
        else
        begin
          if (ItemValue66<>0) then
            Val14 := 2
          else
            Val14 := 1;
        end;
      end;
    end;
  end;
  uSWFlowGet := Val14;
end;
{ S w flow ctl. }
procedure uSWFlowCtl(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
begin
  with PVariant9(Arg)^ do
  begin
    if ((Arg4<>0) and (ItemValue68<>0)) then
    begin
      ItemValue68 := 0;
      if (ItemWord6>0) then
        uStartTransmitter(Arg);
    end;
    if (Arg2<>Arg3) then
    begin
      ItemValue69 := Arg2;
      ItemValue70 := Arg3;
    end;
  end;
end;
{ Buffer status. }
procedure uBufferStatus(var Arg6; var Arg8; var Arg10; var Arg2; var Arg4);
begin
  with TVariantFieldRec15(Arg6) do
  begin
    integer(Arg8) := (ItemIndex26 - ItemIndex27);
    integer(Arg10) := (ItemIndex28 - ItemIndex29);
    integer(Arg2) := ItemIndex27;
    integer(Arg4) := ItemIndex29;
  end;
end;
{ Buffer flush. }
procedure uBufferFlush(Arg2: pointer; Arg3: byte; Arg4: byte);
begin
  with PVariant10(Arg2)^ do
  begin
    if (Arg3<>0) then
    begin
      asm
    pushf
    cli
end;
      ItemCount19 := ItemCount18;
      ItemIndex30 := 0;
      asm
    popf
end;
      if (ItemValue77<>0) then
      begin
        ItemValue77 := 0;
        if FlagIsSet(ItemValue76, 1) then
          uSetModem(Arg2, byte(FlagIsSet(ItemValue75, 1)), byte(((ItemValue71 and 2)=2)));
        if FlagIsSet(ItemValue76, 2) then
          uSetModem(Arg2, byte(((ItemValue71 and 1)=1)), byte(FlagIsSet(ItemValue75, 2)));
      end;
      if ((ItemValue72<>0) and (ItemValue73<>0)) then
      begin
        ItemValue73 := 0;
        uPutChar(Arg2, ItemValue74);
      end;
    end;
    if (Arg4<>0) then
    begin
      asm
    pushf
    cli
end;
      ItemCount21 := ItemCount20;
      ItemIndex31 := 0;
      asm
    popf
end;
    end;
  end;
end;
{ Uart test. }
function UartTest1(Arg4: integer): boolean;
label Branch29, Branch30;
var Val14: byte;
  Val15: byte;
  Val16: byte;
begin
  Val14 := (Port[(Arg4 + 1)] and 240);
  goto Branch29;
Branch29:
  Val15 := (Port[(Arg4 + 2)] and 48);
  goto Branch30;
Branch30:
  Val16 := (Port[(Arg4 + 4)] and 224);
  if ((Val14=0) and ((Val15=0) and (Val16=0))) then
    UartTest1 := true
  else
    UartTest1 := false;
end;
{ Uart test. }
function UartTest2(Arg4: integer): boolean;
label Branch31, Branch32;
var Val14: byte;
begin
  Val14 := Port[(Arg4 + 1)];
  goto Branch31;
Branch31:
  Port[(Arg4 + 1)] := 0;
  goto Branch32;
Branch32:
  if (Port[(Arg4 + 1)]=0) then
    UartTest2 := true
  else
    UartTest2 := false;
  Port[(Arg4 + 1)] := Val14;
end;
{ Classify uart. }
function ClassifyUart(Arg3: integer; Arg4: byte): byte;
label Branch33, Branch34, Branch35, Branch36, Branch37;
var Val14: byte;
  Val15: byte;
  Val16: byte;
  Val17: byte;
begin
  if ((Arg4<>0) and ((not UartTest1(Arg3)) or (not UartTest2(Arg3)))) then
    ClassifyUart := 0
  else
  begin
    Val17 := Port[(Arg3 + 7)];
    goto Branch33;
Branch33:
    Port[(Arg3 + 7)] := UartNum4Value;
    goto Branch34;
Branch34:
    Val15 := Port[(Arg3 + 7)];
    if (Val15<>UartNum4Value) then
    begin
      ClassifyUart := 1;
      exit;
    end
    else
    begin
      Port[(Arg3 + 7)] := Val17;
      goto Branch35;
    end;
Branch35:
    Val16 := Port[(Arg3 + 2)];
    Port[(Arg3 + 2)] := UartFlag3Value;
    goto Branch36;
Branch36:
    Val14 := Port[(Arg3 + 2)];
    if ((Val16 and 192)<>192) then
    begin
      Port[(Arg3 + 2)] := UartFlag2Value;
      goto Branch37;
Branch37:
      Port[(Arg3 + 2)] := UartNum3Value;
    end;
    Val14 := (Val14 shr 6);
    case Val14 of
      0:
        ClassifyUart := 2;
      2:
        ClassifyUart := 3;
      3:
        ClassifyUart := 4;
    end;
  end;
end;
{ Set fifo buffering. }
procedure SetFifoBuffering(Arg2: integer; Arg3: byte; Arg4: byte);
label Branch38, Branch39;
var Val13: byte;
begin
  if (Arg3<>0) then
  begin
    if (Arg4<4) then
      Val13 := 1
    else
    begin
      if (Arg4<8) then
        Val13 := 65
      else
      begin
        if (Arg4<14) then
          Val13 := 129
        else
          Val13 := 193;
      end;
    end;
    Port[(Arg2 + 2)] := UartFlag2Value;
    goto Branch38;
Branch38:
    Port[(Arg2 + 2)] := Val13;
  end
  else
  begin
    Port[(Arg2 + 2)] := UartFlag2Value;
    goto Branch39;
Branch39:
    Port[(Arg2 + 2)] := UartNum3Value;
  end;
end;
{ Fifo status. }
function FifoStatus(Arg4: integer): boolean;
var Val14: byte;
begin
  Val14 := Port[(Arg4 + 2)];
  if ((Val14 and 192)=192) then
    FifoStatus := true
  else
    FifoStatus := false;
end;
{ Save the interrupt vector. }
procedure SaveUartState(Arg2: integer; var Arg4);
label Branch40, Branch41, Branch42, Branch43, Branch44, Branch45;
var Val13: byte;
  Temp9: shortint absolute Val13;
begin
  with TVariantFieldRec17(Arg4) do
  begin
    ItemValue78 := Port[(Arg2 + 1)];
    goto Branch40;
Branch40:
    ItemValue79 := Port[(Arg2 + 4)];
    goto Branch41;
Branch41:
    ItemValue80 := Port[(Arg2 + 3)];
    goto Branch42;
Branch42:
    asm
    pushf
    cli
end;
    Port[(Arg2 + 3)] := (ItemValue80 or 128);
    goto Branch43;
Branch43:
    ItemValue81 := Port[(Arg2 + 0)];
    goto Branch44;
Branch44:
    ItemValue82 := Port[(Arg2 + 1)];
    goto Branch45;
Branch45:
    Port[(Arg2 + 3)] := ItemValue80;
    asm
    popf
end;
    if (ClassifyUart(Arg2, 0)=4) then
      ItemValue83 := Port[(Arg2 + 2)];
    for Val13 := 0 to 7 do
    begin
      if (PortAddressesBuffer[Temp9]=Arg2) then
      begin
        getintvec(PortControlsBuffer[Temp9], ItemPtr6);                    { Save the interrupt vector. }
        exit;
      end;
    end;
  end;
end;
{ Restore uart state. }
procedure RestoreUartState(Arg2: integer; Arg4: TByteArray12);
label Branch46, Branch47, Branch48, Branch49, Branch50, Branch51;
var Val20: byte;
  Temp10: shortint absolute Val20;
  Temp11: TDataView absolute Arg4;
begin
  Port[(Arg2 + 1)] := Temp11.Val;
  goto Branch46;
Branch46:
  Port[(Arg2 + 4)] := Temp11.Val2;
  goto Branch47;
Branch47:
  asm
    pushf
    cli
end;
  Port[(Arg2 + 3)] := (Temp11.Val3 or 128);
  goto Branch48;
Branch48:
  Port[(Arg2 + 0)] := Temp11.Val4;
  goto Branch49;
Branch49:
  Port[(Arg2 + 1)] := Temp11.Val5;
  goto Branch50;
Branch50:
  Port[(Arg2 + 3)] := Temp11.Val3;
  goto Branch51;
Branch51:
  asm
    popf
end;
  if (ClassifyUart(Arg2, 0)=4) then
  begin
    if ((Temp11.Val6 and 192)<>192) then
      SetFifoBuffering(Arg2, 0, 0)
    else
      SetFifoBuffering(Arg2, 1, 8);
  end;
  for Val20 := 0 to 7 do
  begin
    if (PortAddressesBuffer[Temp10]=Arg2) then
      setintvec(PortControlsBuffer[Temp10], Temp11.Addr);
  end;
end;
{ Set the UART registers. }
procedure SetApUart5;
begin
  ExitAddress := UartLong3Count;
end;
{ Install the service routine. }
procedure ActivateApUart;
begin
  IrqPLongPtr := @uInitPort;
  DigiNum2Ptr := @AllocateApUart;
  IrqPLong2Ptr := @ApUartSetVector;
  UtilLong10Ptr := @uSetLine;
  DigiLongPtr := @uGetLine;
  UtilLong11Ptr := @uSetModem;
  UtilLong12Ptr := @uGetModem;
  RegFLongPtr := @SetApUart2;
  UartLong7Ptr := @uPeekChar;
  UILongPtr := @uPutChar;
  UartLong8Ptr := @uStartTransmitter;
  UILong2Ptr := @uCharReady;
  DigiLong2Ptr := @uTransReady;
  KeysLong2Ptr := @uSendBreak;
  MainLongPtr := @uActivatePort;
  MainLong2Ptr := @ApUartSetVector2;
  MainLong3Ptr := @uSavePort;
  MainLong4Ptr := @uRestorePort;
  DigiLong3Ptr := @SetApUart3;
  ParityOptionsValue := 1;
  DigiLong4Ptr := @uUpdateLineStatus;
  DigiLong5Ptr := @uUpdateModemStatus;
  ComLong2Ptr := @SetApUart4;
  DigiLong6Ptr := @uHWFlowGet;
  ComLong3Ptr := @uSWFlowSet;
  DigiLong7Ptr := @uSWFlowGet;
  DigiLong8Ptr := @uSWFlowCtl;
  DigiLong9Ptr := @uBufferStatus;
  DigiLong10Ptr := @uBufferFlush;
  DigiLong11Ptr := @SetApUart;
end;
{$L UartIsr.OBJ}
begin
  DigiLong11Ptr := @SetApUart;
  UartLong3Count := ExitAddress;
  Addr2 := @SetApUart5;
  UartLong4Ptr := @UartIntOne;
  UartLong5Ptr := @UartIntTwo;
  UartLong6Ptr := @UartIntThree;
  UartBuf3Ptr := @UartIntFour;
  for UartNum5Index := 1 to 4 do
    UartBuf4Buffer[UartNum5Index] := 0;
  DigiLong12Ptr := @uPutChar;
end.
