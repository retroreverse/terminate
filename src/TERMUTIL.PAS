{ Common UI, log, capture. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit TermUtil;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function TermUtilCopyData(var Arg): boolean;
procedure RunTermUtil2(Arg: string);
procedure SetTermUtil(Arg: byte);
procedure RunTermUtil3;
procedure SetTermUtil6;
procedure TermUtilReadDate;
procedure SetTermUtil7;
function PadTermUtil(Arg: longint): string;
procedure TermUtilReadBlock;
function GetTermUtil(Arg2: byte; Arg3: byte; Arg4: byte; var Arg: openstring): integer;
procedure PositionTermUtil3(Arg: byte);
procedure PositionTermUtil4(Arg: byte);
procedure SetTermUtil8(Arg5: integer; Arg: byte);
function TermUtilFindText(Arg: string): string;
function GetTermUtil2(Arg: string): string;
procedure UpperTermUtilDial(Arg5: string; Arg: byte);
procedure TermUtilClearBuffer;
function TermUtilFindFile(Arg: string): boolean;
function TermUtilAssignFile(Arg: string): boolean;
function TermUtilAssignFile2(Arg5: string; Arg: byte): boolean;
function TermUtilCreateFile(var Arg): boolean;
procedure RunTermUtil4(Arg: string);
procedure DrawTermUtil(Arg5: byte; Arg: byte);
procedure SetTermUtilTime(Arg: byte);
function GetTermUtil3(Arg: longint): longint;
function RunTermUtil5(var Arg6; var Arg): byte;
procedure ShowTermUtil(Arg: string);
procedure ShowErrorMessage(MessageText: string; Mode: byte);
procedure TimeTermUtil(Arg6: string; Arg5: integer; Arg: byte);
procedure ShowTermUtilTransfer(Arg: byte);
procedure TermUtilFindText2(var Arg2; Arg3: integer; var Arg6; var Arg);
function FormatTermUtil(Arg: string): string;
function GetTermUtil4(Arg: TStr30): TStr30;
function TimeTermUtil2: word;
procedure PositionTermUtil5;
procedure TermUtilCopyText(Arg6: TStr12; var Arg);
procedure ProcessTermUtil3;
procedure TermUtilAssignFile3(Arg: byte);
function TermUtilCreateFileCapture(var Arg): boolean;
procedure TermUtilAssignFileCapture(Arg: byte);
function ShowTermUtil2(var Arg2; Arg4: TStr80; Arg6: byte; Arg: TSB): integer;
function ShowTermUtil3(var Arg4; Arg5: TStr80; Arg: byte): boolean;
procedure TermUtilAssignFile4(Arg: TStr8);
procedure TermUtilAllocBuffer;
function GetTermUtilUpload: boolean;
procedure SetTermUtil9(Arg: byte);
procedure RunTermUtil6;
procedure ReportTermUtilAddress;
procedure ReportTermUtil(Arg: byte);
function TermUtilFindText3(Arg6: string; var Arg): boolean;
procedure FormatTermUtilHost(Arg: byte);
function GetTermUtil5: boolean;
function GetTermUtil6(Arg: TByteArray8): boolean;
function GetTermUtil7(Arg6: string; Arg: TByteArray8): boolean;
function TermUtilFindFile2(Arg: byte): string;
function FormatTermUtil2(var Arg5: openstring; Arg: integer): boolean;
function FormatTermUtil3(Arg: TByteArray8): string;
procedure TermUtilClearBuffer2(Arg6: TStr20; var Arg);
procedure RunTermUtil7;
procedure ConfirmTermUtil;
function UpperTermUtil: boolean;
function TimeTermUtil3(var Arg6; var Arg): boolean;
procedure PositionTermUtil(Arg5: byte; Arg: byte);
procedure PositionTermUtil2(Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
procedure SetTermUtil2(Arg7: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
procedure SetTermUtil3(Arg2: byte; Arg3: byte; var Arg6; var Arg);
procedure ProcessTermUtil(Arg3: byte; Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
procedure SetTermUtil4(Arg2: byte; Arg3: byte; Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
procedure ProcessTermUtil2(Arg: integer);
procedure DispatchTermUtil(Arg: byte);
implementation
uses ApDigi14, Dialogs, TermUI, ApFossil, ApInt14, ExtProto, ApUart, PhoneBk, RegInfo, ApCom, FileUtil, TermEmul, SoundQ,
  PhoneIO, CpuProbe, ApPort, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, HexTools, Calendar, OpCrt;
type
  NbQ=procedure(Arg8: byte);
  NlB=function(Arg8: longint): byte;
  TWriteProc=procedure(Arg8: longint; Arg9: byte);
  NlbbQ=procedure(Arg8: longint; Arg9: byte; Arg10: byte);
  NllbbbQ=procedure(Arg8: longint; Arg9: longint; Arg10: byte; Arg11: byte; Arg12: byte);
  TReadProc=procedure(Arg8: longint; var Arg9);
  NlvvQ=procedure(Arg8: longint; var Arg9; var Arg10);
  NvQ=procedure(var Arg8);
  NvblbbbiiiQ=procedure(var Arg8; Arg9: byte; Arg10: longint; Arg11: byte; Arg12: byte; Arg13: byte; Arg14: integer;
  Arg15: integer; Arg16: integer);
  TBlock190=record case byte of 0: (f: word); 1: (x: array[1..190] of byte) end;
  TBlock21=record case byte of 0: (f: byte); 1: (x: array[1..21] of byte) end;
  TBlock22=record case byte of 0: (f: byte); 1: (x: array[1..22] of byte) end;
  TBlock222=record case byte of 0: (f: integer); 1: (x: array[1..22] of byte) end;
  TBlock26=record case byte of 0: (f: byte); 1: (x: array[1..26] of byte) end;
  TBlock29=record case byte of 0: (f: byte); 1: (x: array[1..29] of byte) end;
  TBlock41=record case byte of 0: (f: byte); 1: (x: array[1..41] of byte) end;
  TBlock46=record case byte of 0: (f: byte); 1: (x: array[1..46] of byte) end;
  TBlock47=record case byte of 0: (f: byte); 1: (x: array[1..47] of byte) end;
  TVariantFieldRec=record case word of 0: (ItemValue: byte);
    1: (Filler: array[1..1] of byte; ItemValue2: byte);
    2: (Filler2: array[1..23] of byte; ItemCount: longint);
    3: (Filler3: array[1..27] of byte; ItemValue3: byte);
    4: (Filler4: array[1..28] of byte; ItemValue4: byte);
    5: (Filler5: array[1..29] of byte; ItemValue5: byte);
    6: (Filler6: array[1..30] of byte; ItemValue6: byte);
    7: (Filler7: array[1..31] of byte; ItemIndex: integer);
    8: (Filler8: array[1..33] of byte; ItemIndex2: integer);
    9: (Filler9: array[1..35] of byte; ItemValue7: byte);
    10: (Filler10: array[1..36] of byte; ItemValue8: byte);
    11: (Filler11: array[1..37] of byte; ItemValue9: byte);
    12: (Filler12: array[1..38] of byte; ItemValue10: byte);
    13: (Filler13: array[1..39] of byte; ItemValue11: byte);
    14: (Filler14: array[1..42] of byte; ItemValue12: byte);
    15: (Filler15: array[1..43] of byte; ItemValue13: byte);
    16: (Filler16: array[1..55] of byte; ItemValue14: byte) end;
  TBlock56=record case byte of 0: (f: TVariantFieldRec); 1: (x: array[1..56] of byte) end;
  TBlock562=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock66=record case byte of 0: (f: byte); 1: (x: array[1..66] of byte) end;
  TBlock81=record case byte of 0: (f: byte); 1: (x: array[1..81] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val2: byte);
    1: (Buf2: array[0..254] of byte);
    2: (Buf3: array[0..254] of char);
    3: (Temp: TStr12);
    4: (Idx: integer);
    5: (Num7: word);
    6: (Temp2: TStr20);
    7: (Filler17: array[1..1] of byte; Val3: byte);
    8: (Filler18: array[1..2] of byte; Temp3: string);
    9: (Filler19: array[1..2] of byte; Idx2: integer);
    10: (Filler20: array[1..2] of byte; Num8: word);
    11: (Filler21: array[1..4] of byte; Idx3: integer);
    12: (Filler22: array[1..4] of byte; Num9: word);
    13: (Filler23: array[1..6] of byte; Idx4: integer);
    14: (Filler24: array[1..6] of byte; Num10: word);
    15: (Filler25: array[1..227] of byte; Idx5: integer);
    16: (Filler26: array[1..229] of byte; Total: longint);
    17: (Filler27: array[1..241] of byte; Total2: longint);
    18: (Filler28: array[1..245] of byte; Total3: longint);
    19: (Filler29: array[1..349] of byte; Val4: byte);
    20: (Filler30: array[1..350] of byte; Total4: longint) end;
  TVariantFieldRec2=record case word of 0: (Temp4: TStr5);
    1: (Temp5: TStr6);
    2: (Buf4: array[1..7] of byte);
    3: (Filler31: array[1..1] of byte; Val5: byte);
    4: (Filler32: array[1..2] of byte; Val6: byte);
    5: (Filler33: array[1..4] of byte; Val7: byte);
    6: (Filler34: array[1..5] of byte; Val8: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp6: TStr30);
    1: (Temp7: TStr30);
    2: (Buf5: array[1..31] of byte);
    3: (Filler35: array[1..1] of byte; Val9: byte);
    4: (Filler36: array[1..2] of byte; Val10: byte);
    5: (Filler37: array[1..3] of byte; Val11: byte);
    6: (Filler38: array[1..4] of byte; Val12: byte);
    7: (Filler39: array[1..5] of byte; Val13: byte);
    8: (Filler40: array[1..6] of byte; Val14: byte);
    9: (Filler41: array[1..8] of byte; Val15: byte);
    10: (Filler42: array[1..9] of byte; Val16: byte);
    11: (Filler43: array[1..11] of byte; Val17: byte);
    12: (Filler44: array[1..12] of byte; Val18: byte);
    13: (Filler45: array[1..13] of byte; Val19: byte);
    14: (Filler46: array[1..14] of byte; Val20: byte);
    15: (Filler47: array[1..16] of byte; Val21: byte);
    16: (Filler48: array[1..17] of byte; Val22: byte);
    17: (Filler49: array[1..18] of byte; Val23: byte);
    18: (Filler50: array[1..19] of byte; Val24: byte);
    19: (Filler51: array[1..20] of byte; Val25: byte);
    20: (Filler52: array[1..21] of byte; Val26: byte);
    21: (Filler53: array[1..22] of byte; Val27: byte);
    22: (Filler54: array[1..23] of byte; Val28: byte) end;
  TVariantFieldRec4=record case word of 0: (Temp8: TByteArray43);
    1: (Buf6: array[1..44] of byte);
    2: (Filler55: array[1..22] of byte; Total5: longint);
    3: (Filler56: array[1..30] of byte; Temp9: TStr13);
    4: (Filler57: array[1..30] of byte; Val29: byte) end;
  POctet=^byte;
  PString=^string;
  PDataView=^TDataView;
var
  EmulLong2View: NbQ absolute EmulLong2;
  UILong2View: NlB absolute UILong2;
  UILongView: TWriteProc absolute UILong;
  UtilLong11View: NlbbQ absolute UtilLong11;
  UtilLong10View: NllbbbQ absolute UtilLong10;
  RegFLongView: TReadProc absolute RegFLong;
  UtilLong12View: NlvvQ absolute UtilLong12;
  IrqPLong2View: NvQ absolute IrqPLong2;
  IrqPLongView: NvblbbbiiiQ absolute IrqPLong;
  ImpoFlag3Buffer2: array[0..343] of TBlock190 absolute ImpoFlag3;
  KeysFlag12Buffer2: array[0..343] of TBlock190 absolute KeysFlag12;
  UIBuf5Buffer: array[0..65519] of byte absolute UIBuf5;
  UIBuf6Buffer: array[0..65519] of byte absolute UIBuf6;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  DialBuf4Buffer: array[0..3119] of TBlock21 absolute DialBuf4;
  WindFlag9Buffer: array[0..2977] of TBlock22 absolute WindFlag9;
  StarFlag7Buffer: array[0..2977] of TBlock22 absolute StarFlag7;
  UtilFlag11Buffer: array[0..2977] of TBlock22 absolute UtilFlag11;
  UtilFlag12Buffer: array[0..2977] of TBlock22 absolute UtilFlag12;
  UtilFlag13Buffer: array[0..2977] of TBlock22 absolute UtilFlag13;
  UtilNum5Buffer: array[0..2977] of TBlock222 absolute UtilNum5;
  UINum15Buffer: array[0..2977] of TBlock222 absolute UINum15;
  UserBuf38Buffer: array[0..2519] of TBlock26 absolute UserBuf38;
  ConfFlag44Buffer: array[0..2258] of TBlock29 absolute ConfFlag44;
  UtilFlag17Buffer: array[0..2258] of TBlock29 absolute UtilFlag17;
  UtilFlag18Buffer: array[0..2258] of TBlock29 absolute UtilFlag18;
  UtilFlag19Buffer: array[0..2258] of TBlock29 absolute UtilFlag19;
  UtilFlag20Buffer: array[0..2258] of TBlock29 absolute UtilFlag20;
  UtilFlag21Buffer: array[0..2258] of TBlock29 absolute UtilFlag21;
  InfoFlag95Buffer: array[0..2258] of TBlock29 absolute InfoFlag95;
  ConfFlag45Buffer: array[0..2258] of TBlock29 absolute ConfFlag45;
  InfoBuf132Buffer: array[0..2258] of TBlock29 absolute InfoBuf132;
  InfoBuf4Buffer: array[0..1597] of TBlock41 absolute InfoBuf4;
  UserBuf37Buffer2: array[0..1423] of TBlock46 absolute UserBuf37;
  ConfBuf8Buffer: array[0..1393] of TBlock47 absolute ConfBuf8;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  PortFlag4Buffer: array[0..1169] of TBlock56 absolute PortFlag4;
  UtilFlag15Buffer: array[0..1169] of TBlock562 absolute UtilFlag15;
  SetuBuf12Buffer: array[0..991] of TBlock66 absolute SetuBuf12;
  UtilFlag6Buffer: array[0..807] of TBlock81 absolute UtilFlag6;
  UtilFlagValue: byte absolute UtilFlag;
  EmsOptionValue: byte absolute EmsOption;
  UtilNum3Value: byte absolute UtilNum3;
  DialFlag2Value: byte absolute DialFlag2;
  DialFlag3Value: byte absolute DialFlag3;
  SetuFlagValue: byte absolute SetuFlag;
  UtilFlag2Value: byte absolute UtilFlag2;
  UtilFlag3Value: byte absolute UtilFlag3;
  KeysFlag2Value: byte absolute KeysFlag2;
  UtilFlag4Value: byte absolute UtilFlag4;
  UtilFlag5Value: byte absolute UtilFlag5;
  PortFlagValue: byte absolute PortFlag;
  HelpFlagValue: byte absolute HelpFlag;
  KeysNumValue: byte absolute KeysNum;
  SwapBytesValue: byte absolute SwapBytes;
  StarFlag6Value: byte absolute StarFlag6;
  UtilFlag7Value: byte absolute UtilFlag7;
  UtilBuf3Value: byte absolute UtilBuf3;
  UtilFlag8Value: byte absolute UtilFlag8;
  UtilBuf4Value: byte absolute UtilBuf4;
  DialFlag8Value: byte absolute DialFlag8;
  MainNumValue: byte absolute MainNum;
  UIBuf4Value: byte absolute UIBuf4;
  UIBuf5Value: byte absolute UIBuf5;
  UIBuf6Value: byte absolute UIBuf6;
  DialFlag9Value: byte absolute DialFlag9;
  DialFlag10Value: byte absolute DialFlag10;
  UtilBuf6Value: byte absolute UtilBuf6;
  UIFlag14Value: byte absolute UIFlag14;
  UIFlag15Value: byte absolute UIFlag15;
  UIFlag16Value: byte absolute UIFlag16;
  UIFlag17Value: byte absolute UIFlag17;
  NodeNumValue: byte absolute NodeNum;
  UtilBuf11Value: byte absolute UtilBuf11;
  UtilBuf12Value: byte absolute UtilBuf12;
  DialFlag11Value: byte absolute DialFlag11;
  KeysFlag6Value: byte absolute KeysFlag6;
  KeysFlag7Value: byte absolute KeysFlag7;
  KeysFlag8Value: byte absolute KeysFlag8;
  UtilFlag9Value: byte absolute UtilFlag9;
  UtilFlag10Value: byte absolute UtilFlag10;
  UIFlag18Value: byte absolute UIFlag18;
  UtilNum4Value: byte absolute UtilNum4;
  MainFlag6Value: byte absolute MainFlag6;
  DialFlag13Value: byte absolute DialFlag13;
  DialFlag14Value: byte absolute DialFlag14;
  UINum16Value: byte absolute UINum16;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  UtilFlag14Value: byte absolute UtilFlag14;
  UtilNum6Value: byte absolute UtilNum6;
  UtilNum7Value: byte absolute UtilNum7;
  DialBuf5Value: byte absolute DialBuf5;
  UtilBuf14Value: byte absolute UtilBuf14;
  UtilBuf15Value: byte absolute UtilBuf15;
  DialFlag15Value: byte absolute DialFlag15;
  StarLong5Value: byte absolute StarLong5;
  StarFlag14Value: byte absolute StarFlag14;
  UserBuf9Value: byte absolute UserBuf9;
  SetuFlag12Value: byte absolute SetuFlag12;
  SetuFlag13Value: byte absolute SetuFlag13;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  MainFlag8Value: byte absolute MainFlag8;
  MainFlag9Value: byte absolute MainFlag9;
  InfoFlag9Value: byte absolute InfoFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag38Value: byte absolute ConfFlag38;
  UIFlag30Value: byte absolute UIFlag30;
  InfoFlag15Value: byte absolute InfoFlag15;
  InfoFlag27Value: byte absolute InfoFlag27;
  InfoFlag28Value: byte absolute InfoFlag28;
  SetuFlag23Value: byte absolute SetuFlag23;
  KeysFlag9Value: byte absolute KeysFlag9;
  InfoFlag34Value: byte absolute InfoFlag34;
  DialFlag25Value: byte absolute DialFlag25;
  InfoFlag37Value: byte absolute InfoFlag37;
  InfoFlag39Value: byte absolute InfoFlag39;
  InfoFlag45Value: byte absolute InfoFlag45;
  InfoFlag46Value: byte absolute InfoFlag46;
  MainFlag13Value: byte absolute MainFlag13;
  InfoFlag53Value: byte absolute InfoFlag53;
  InfoFlag54Value: byte absolute InfoFlag54;
  InfoFlag56Value: byte absolute InfoFlag56;
  InfoFlag58Value: byte absolute InfoFlag58;
  InfoFlag60Value: byte absolute InfoFlag60;
  InfoFlag64Value: byte absolute InfoFlag64;
  InfoFlag70Value: byte absolute InfoFlag70;
  InfoFlag71Value: byte absolute InfoFlag71;
  UtilFlag16Value: byte absolute UtilFlag16;
  UtilBuf17Value: byte absolute UtilBuf17;
  InfoFlag103Value: byte absolute InfoFlag103;
  InfoFlag105Value: byte absolute InfoFlag105;
  InfoFlag108Value: byte absolute InfoFlag108;
  InfoFlag142Value: byte absolute InfoFlag142;
  ConfFlag47Value: byte absolute ConfFlag47;
  UIFlag39Value: byte absolute UIFlag39;
  InfoBuf210Value: byte absolute InfoBuf210;
  HelpBuf8Value: byte absolute HelpBuf8;
  MainBuf2Value: byte absolute MainBuf2;
  UIBuf10Value: byte absolute UIBuf10;
  DialFlag33Value: byte absolute DialFlag33;
  MainNum2Value: byte absolute MainNum2;
  ConfNum7Value: byte absolute ConfNum7;
  ConfFlag48Value: byte absolute ConfFlag48;
  EmsiFlagValue: byte absolute EmsiFlag;
  UtilFlag22Value: byte absolute UtilFlag22;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  FileFlag16Value: byte absolute FileFlag16;
  FidoBuf11Value: byte absolute FidoBuf11;
  UtilFlag23Value: byte absolute UtilFlag23;
  UtilFlag24Value: byte absolute UtilFlag24;
  UtilFlag25Value: byte absolute UtilFlag25;
  KeysFlag14Value: byte absolute KeysFlag14;
  StarFlag19Value: byte absolute StarFlag19;
  UIFlag45Value: byte absolute UIFlag45;
  UtilBuf18Value: byte absolute UtilBuf18;
  UIBuf13Value: byte absolute UIBuf13;
  KeysFlag15Value: byte absolute KeysFlag15;
  KeysFlag16Value: byte absolute KeysFlag16;
  KeysFlag17Value: byte absolute KeysFlag17;
  SetuFlag31Value: byte absolute SetuFlag31;
  KeysFlag19Value: byte absolute KeysFlag19;
  KeysFlag20Value: byte absolute KeysFlag20;
  UtilFlag26Value: byte absolute UtilFlag26;
  KeysFlag21Value: byte absolute KeysFlag21;
  KeysFlag22Value: byte absolute KeysFlag22;
  DialFlag38Value: byte absolute DialFlag38;
  DialFlag39Value: byte absolute DialFlag39;
  IemsFlagValue: byte absolute IemsFlag;
  DialFlag40Value: byte absolute DialFlag40;
  StarFlag20Value: byte absolute StarFlag20;
  UtilFlag27Value: byte absolute UtilFlag27;
  UtilFlag28Value: byte absolute UtilFlag28;
  DialFlag41Value: byte absolute DialFlag41;
  DialFlag42Value: byte absolute DialFlag42;
  StarFlag21Value: byte absolute StarFlag21;
  DialNum15Value: byte absolute DialNum15;
  FidoNum8Value: byte absolute FidoNum8;
  UtilFlag29Value: byte absolute UtilFlag29;
  MainFlag16Value: byte absolute MainFlag16;
  ConfFlag53Value: byte absolute ConfFlag53;
  ConfFlag54Value: byte absolute ConfFlag54;
  UtilFlag30Value: byte absolute UtilFlag30;
  ConfFlag55Value: byte absolute ConfFlag55;
  ConfFlag56Value: byte absolute ConfFlag56;
  ConfFlag57Value: byte absolute ConfFlag57;
  UtilFlag31Value: byte absolute UtilFlag31;
  UtilFlag32Value: byte absolute UtilFlag32;
  UtilFlag33Value: byte absolute UtilFlag33;
  UtilFlag34Value: byte absolute UtilFlag34;
  UtilNum10Value: byte absolute UtilNum10;
  SetuFlag32Value: byte absolute SetuFlag32;
  MainFlag18Value: byte absolute MainFlag18;
  RegFFlag2Ch: char absolute RegFFlag2;
  ConfFlag57Ch: char absolute ConfFlag57;
  AllCharsView: TSB absolute AllChars;
  UtilityCharsView: TSB absolute UtilityChars;
  UserBuf7View: file absolute UserBuf7;
  InfoBuf7View: file absolute InfoBuf7;
  StarBuf5View: file absolute StarBuf5;
  ConfBuf10View: file absolute ConfBuf10;
  UserBuf7View2: TDataFile absolute UserBuf7;
  InfoBuf7View2: TDataFile absolute InfoBuf7;
  StarBuf5View2: TDataFile absolute StarBuf5;
  UtilNumIndex: integer absolute UtilNum;
  UtilNum2Index: integer absolute UtilNum2;
  UtilLongIndex: integer absolute UtilLong;
  LastKeyIndex: integer absolute LastKey;
  KeyIFlagIndex: integer absolute KeyIFlag;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  UINum9Index: integer absolute UINum9;
  DialNum4Index: integer absolute DialNum4;
  CpuPNumIndex: integer absolute CpuPNum;
  DigiNum3Index: integer absolute DigiNum3;
  VideoSegIndex: integer absolute VideoSeg;
  StarNum6Index: integer absolute StarNum6;
  SetuNum8Index: integer absolute SetuNum8;
  SetuNum9Index: integer absolute SetuNum9;
  InfoNum17Index: integer absolute InfoNum17;
  InfoNum18Index: integer absolute InfoNum18;
  UserNum3Index: integer absolute UserNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  EmsiFlagIndex: integer absolute EmsiFlag;
  UtilNum8Index: integer absolute UtilNum8;
  FidoNum7Index: integer absolute FidoNum7;
  StarNum7Index: integer absolute StarNum7;
  InfoNum24Index: integer absolute InfoNum24;
  InfoNum25Index: integer absolute InfoNum25;
  PhonNum9Index: integer absolute PhonNum9;
  InfoNum27Index: integer absolute InfoNum27;
  InfoNum28Index: integer absolute InfoNum28;
  InfoBuf214Index: integer absolute InfoBuf214;
  UtilNum9Index: integer absolute UtilNum9;
  FidoNum12Index: integer absolute FidoNum12;
  StarFlag25Index: integer absolute StarFlag25;
  WindFlag21Index: integer absolute WindFlag21;
  DosStatus: integer absolute DosError;                           { DOS result code }
  StarLongCount: longint absolute StarLong;
  Branch: longint absolute RandSeed;
  SwapBytesCount: longint absolute SwapBytes;
  CallLong2Count: longint absolute CallLong2;
  UserLongCount: longint absolute UserLong;
  StarLong5Count: longint absolute StarLong5;
  UtilBuf16Count: longint absolute UtilBuf16;
  UserLong2Count: longint absolute UserLong2;
  UserLong3Count: longint absolute UserLong3;
  StarLong6Count: longint absolute StarLong6;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  DialLongCount: longint absolute DialLong;
  UtilLong13Count: longint absolute UtilLong13;
  StarLong7Count: longint absolute StarLong7;
  StarLong8Count: longint absolute StarLong8;
  StarLong9Count: longint absolute StarLong9;
  ConfLong2Count: longint absolute ConfLong2;
  ConfLong3Count: longint absolute ConfLong3;
  KeysFlagFlag: boolean absolute KeysFlag;
  InfoFlag169Flag: boolean absolute InfoFlag169;
  SwapBytesPtr: pointer absolute SwapBytes;
  ShellEntryPtr: pointer absolute ShellEntry;
  ShellExitPtr: pointer absolute ShellExit;
  EmulLong3Ptr: pointer absolute EmulLong3;
  UtilLong2Ptr: pointer absolute UtilLong2;
  UtilLong3Ptr: pointer absolute UtilLong3;
  UtilLong4Ptr: pointer absolute UtilLong4;
  UtilLong5Ptr: pointer absolute UtilLong5;
  UtilLong6Ptr: pointer absolute UtilLong6;
  UtilLong7Ptr: pointer absolute UtilLong7;
  UtilLong8Ptr: pointer absolute UtilLong8;
  UtilLong9Ptr: pointer absolute UtilLong9;
  UtilBuf5View: TStr132 absolute UtilBuf5;
  UtilBuf6View: TStr132 absolute UtilBuf6;
  BlankFieldText: string absolute BlankField;
  StarFlag6Text: string absolute StarFlag6;
  UtilBuf5Text: string absolute UtilBuf5;
  UtilBuf6Text: string absolute UtilBuf6;
  SetuBuf10Text: string absolute SetuBuf10;
  SetuBuf11Text: string absolute SetuBuf11;
  UtilBuf7Text: string absolute UtilBuf7;
  UtilBuf8Text: string absolute UtilBuf8;
  NodeBufText: string absolute NodeBuf;
  UtilBuf9Text: string absolute UtilBuf9;
  UtilBuf10Text: string absolute UtilBuf10;
  UtilBuf11Text: string absolute UtilBuf11;
  UtilBuf12Text: string absolute UtilBuf12;
  UtilBuf13Text: string absolute UtilBuf13;
  UIBuf4View: TStr54 absolute UIBuf4;
  InfoBuf8View: TStr5 absolute InfoBuf8;
  InfoFlag29Text: string absolute InfoFlag29;
  ModeBuf23Text: string absolute ModeBuf23;
  InfoBuf64Text: string absolute InfoBuf64;
  SetuBuf19Text: string absolute SetuBuf19;
  InfoFlag71Text: string absolute InfoFlag71;
  SetuBuf22Text: string absolute SetuBuf22;
  FidoBuf11View2: TStr79 absolute FidoBuf11;
  UtilBuf7View: TStr8 absolute UtilBuf7;
  UtilBuf8View: TStr8 absolute UtilBuf8;
  NodeBufView: TStr8 absolute NodeBuf;
  UtilBuf9View: TStr8 absolute UtilBuf9;
  UtilBuf10View: TStr8 absolute UtilBuf10;
  UtilBuf11View: TStr8 absolute UtilBuf11;
  UtilBuf12View: TStr8 absolute UtilBuf12;
  UtilBuf13View: TStr8 absolute UtilBuf13;
  InfoBuf185Text: string absolute InfoBuf185;
  UserBuf32Text: string absolute UserBuf32;
  ExtPBufText: string absolute ExtPBuf;
  StarBuf7Text: string absolute StarBuf7;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  FileBuf15Text: string absolute FileBuf15;
  FidoBuf11Text: string absolute FidoBuf11;
  NodeFlag9Text: string absolute NodeFlag9;
  FidoBuf12Text: string absolute FidoBuf12;
  UtilBuf18Text: string absolute UtilBuf18;
  UIBuf13Text: string absolute UIBuf13;
  ProgBuf2Text: string absolute ProgBuf2;
  MainBufFile: text absolute MainBuf;
  DialBuf39File: text absolute DialBuf39;
  MainBuf2File: text absolute MainBuf2;
  LastKeyWord: word absolute LastKey;
  UINum9Word: word absolute UINum9;
  StarNum5Word: word absolute StarNum5;
  SetuNum5Word: word absolute SetuNum5;
  ConfNum5Word: word absolute ConfNum5;
  SetuNum7Word: word absolute SetuNum7;
  UserNum3Word: word absolute UserNum3;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  EmsiFlagWord: word absolute EmsiFlag;
  FidoNum7Word: word absolute FidoNum7;
  StarNum7Word: word absolute StarNum7;
  InfoNum24Word: word absolute InfoNum24;
  InfoNum25Word: word absolute InfoNum25;
  PhonNum9Word: word absolute PhonNum9;
  InfoNum26Word: word absolute InfoNum26;
  FidoNum8Word: word absolute FidoNum8;
  FidoNum9Word: word absolute FidoNum9;
  FidoNum10Word: word absolute FidoNum10;
  FidoNum11Word: word absolute FidoNum11;
  UtilNum9Word: word absolute UtilNum9;
  UIBuf5View: TByteArray256 absolute UIBuf5;
  UIBuf6View: TByteArray256 absolute UIBuf6;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  InfoNum27View: TByteArray6 absolute InfoNum27;
{$F+}
procedure TermUtilCopyData2; forward;
{$F-}procedure SetTermUtil5; forward; {$F+}
{ Include one character in the running CRC. }
function UpdateCrc32(b: byte; c: longint): longint;
inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>StarNum5Word/$8B/$07/
$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/
$59/$31/$D8/$89/$CB/$31/$DA);
{ Copy the data to the destination. }
function TermUtilCopyData(var Arg): boolean;
begin
  if (UILong2View(SwapBytesCount)<>0) then
  begin
    RegFLongView(SwapBytesCount, Arg);
    move(mem[dseg: ofs(UtilBuf3Value)], mem[dseg: ofs(UtilFlag7Value)], 254);
    UtilFlag8Value := byte(Arg);
    TermUtilCopyData := true;
  end
  else
    TermUtilCopyData := false;
end;
{ Call the terminal settings. }
procedure RunTermUtil2(Arg: string);
var Temp10: TStr30;
  Temp11: string absolute Temp10;
  Val30: byte absolute Temp10;
  Temp12: TByteArray81;
  Val31: byte absolute Temp12;
  Temp13: TStr80 absolute Temp12;
  Temp14: string absolute Temp12;
  Temp15: TDataView absolute Arg;
  { Call the terminal settings. }
  procedure RunTermUtil(QA: string; Val32: byte);
  var Val33: byte;
    uQA: TDataView absolute QA;
    { Initialise the work area. }
    procedure TermUtilAssignFileLog;
    var Val34: byte;
    begin
      Branch := UserLongCount;
      if (UserLongCount<>0) then
      begin
        for Val34 := 0 to 80 do
          mem[seg(Temp15.Val2): (ofs(Val31) + Val34)] := (mem[seg(Temp15.Val2): (ofs(Val31) + Val34)] xor random(256));
      end;
      write(UserBuf7View2, Val31);
    end;
  begin
    fillchar(Temp12, 81, 0);
    if (length(Temp11+QA)<=80) then
    begin
      Temp13 := Temp11+QA;
      if (Val32<>0) then
        TermUtilAssignFileLog
      else
        writeln(MainBufFile, Temp14);
      UINum17Index := ioresult;
    end
    else
    begin
      Val33 := (80 - Val30);
      while ((Val33>0) and (uQA.Buf2[Val33]<>32)) do
        dec(Val33);
      if (Val33=0) then
        Val33 := (80 - Val30);
      Temp13 := Temp11+copy(QA, 1, (Val33 - 1));
      if (Val32<>0) then
        TermUtilAssignFileLog
      else
        writeln(MainBufFile, Temp14);
      RunTermUtil(copy(QA, (Val33 + 1), 255), Val32);
      UINum17Index := ioresult;
    end;
  end;
begin
  if ((Temp15.Val2<>0) and ((KeysFlag19Value<>0) or (UserBuf9Value<>0))) then
  begin
    if ((MainNumValue=0) and (KeysFlag19Value<>0)) then
    begin
      if GetStrUtil8([58, 92], SetuBuf22Text) then
        assign(MainBufFile, ExpandEnv(SetuBuf22Text))
      else
        assign(MainBufFile, ProgBuf2Text+ExpandEnv(SetuBuf22Text));
      append(MainBufFile);
      if (ioresult<>0) then
      begin
        rewrite(MainBufFile);
        if (ioresult<>0) then
        begin
          ShowErrorMessage('Error writing to logfile, disabling log', 1);
          KeysFlag19Value := 0;
          exit;
        end;
        writeln(MainBufFile, #13#10+CentreText('Terminate log file', 40));
        writeln(MainBufFile, RepeatChar(196, 80));
        UINum17Index := ioresult;
      end;
      MainNumValue := 1;
      writeln(MainBufFile);
      UINum17Index := ioresult;
    end;
    Temp10 := MenuFmtReadDate+' '+MenuFmtReadTime2+' ';
    Arg := TrimRight(Arg);
    if (KeysFlag19Value<>0) then
      RunTermUtil(Arg, 0);
    if (UserBuf9Value<>0) then
    begin
      reset(UserBuf7View, 81);
      UINum17Index := ioresult;
      if (UINum17Index<>0) then
      begin
        rewrite(UserBuf7View, 81);
        UINum17Index := ioresult;
        if (UINum17Index=0) then
          RunTermUtil('Logfile for user: '+InfoBuf185Text, 1);
      end
      else
        seek(UserBuf7View, filesize(UserBuf7View));
      if (UINum17Index=0) then
      begin
        RunTermUtil(Arg, 1);
        close(UserBuf7View);
        UINum17Index := ioresult;
      end;
    end;
  end;
end;
{ Set the terminal settings. }
procedure SetTermUtil(Arg: byte);
begin
  if (Arg<>0) then
  begin
    KeysFlag15Value := UtilFlag23Value;
    KeysFlag16Value := UtilFlag24Value;
    KeysFlag17Value := UtilFlag25Value;
  end
  else
  begin
    UtilFlag23Value := KeysFlag15Value;
    UtilFlag24Value := KeysFlag16Value;
    UtilFlag25Value := KeysFlag17Value;
    KeysFlag15Value := 0;
    KeysFlag16Value := 0;
    KeysFlag17Value := 0;
  end;
end;
{ Allow for the width of the current screen. }
procedure PositionTermUtil(Arg5: byte; Arg: byte);
begin
  inc(Arg5, DialFlag38Value);
  if (Arg5>ScreenColsValue) then
    Arg5 := ScreenColsValue;
  MoveCursor(Arg5, Arg);
end;
{ Allow for the width of the current screen. }
procedure TermUtilCopyData2;
var padL: array[1..2] of byte;
begin
  if ((MainNum2Value<>0) and (InfoFlag60Value=0)) then
  begin
    FileFlag15Value := ScreenColsValue;
    move(mem[seg(PDataView(ShellEntryPtr)^.Buf2[UINum9Index]): ofs(PDataView(ShellEntryPtr)^.Buf2[(DialFlag38Value +
  UINum9Index)])], mem[dseg: ofs(UIFlag43Value)], ScreenColsValue);
    {$I+}writeln(MainBuf2File, TrimRight(FileFlag15Text)); {$I-}
  end;
  inc(UINum9Index, ScreenColsValue);
  if ((UINum9Word - ScreenColsValue)>=(((ConfNum5Word - word((ScreenColsValue*4))) div ScreenColsValue) *
  ScreenColsValue)) then
    UINum9Index := 0;
  fillchar(PDataView(ShellEntryPtr)^.Buf2[UINum9Index], (ScreenColsValue*4), 32);
  fillchar(PDataView(ShellExitPtr)^.Buf2[UINum9Index], (ScreenColsValue*4), MainFlag8Value);
end;
{ Allow for the width of the current screen. }
procedure PositionTermUtil2(Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
var Idx6: integer;
  Val35: byte;
begin
  inc(Arg4, DialFlag38Value);
  if (Arg4>ScreenColsValue) then
    Arg4 := ScreenColsValue;
  if (SetuFlag31Value<>0) then
  begin
    Idx6 := (Arg + (Arg5 shl 8));
    if (SetuFlag32Value<>0) then
      WaitRetrace;
    integer(memw[VideoSegIndex: CellOffset(Arg4, Arg6)]) := Idx6;
  end
  else
  begin
    MoveCursor(Arg4, Arg6);
    Val35 := Arg;
    asm
    mov ah,9
    mov al,byte ptr Val35
    mov bh,0
    mov bl,byte ptr Arg5
    mov cx,1
    int 16
end;
  end;
  if (UtilNum4Value<>Arg6) then
  begin
    TermUtilCopyData2;
    UtilNum4Value := Arg6;
  end;
  PDataView(ShellEntryPtr)^.Buf2[((Arg4 + UINum9Index) - 1)] := Arg;
  PDataView(ShellExitPtr)^.Buf2[((Arg4 + UINum9Index) - 1)] := Arg5;
end;
{ Allow for the width of the current screen. }
procedure SetTermUtil2(Arg7: byte; Arg2: byte; Arg3: byte; Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
begin
  inc(Arg2, DialFlag38Value);
  if (Arg2>ScreenColsValue) then
    Arg2 := ScreenColsValue;
  inc(Arg4, DialFlag38Value);
  if (Arg4>ScreenColsValue) then
    Arg4 := ScreenColsValue;
  DispatchWindows(Arg7, Arg2, Arg3, Arg4, Arg6, Arg5, Arg);
  if (Arg7=1) then
    TermUtilCopyData2;
end;
{ Allow for the width of the current screen. }
procedure SetTermUtil3(Arg2: byte; Arg3: byte; var Arg6; var Arg);
begin
  inc(Arg2, DialFlag38Value);
  if (Arg2>ScreenColsValue) then
    Arg2 := ScreenColsValue;
  EmsiFlagIndex := integer(memw[VideoSegIndex: CellOffset(Arg2, Arg3)]);
  byte(Arg) := EmsiFlagValue;
  byte(Arg6) := UtilFlag22Value;
end;
{ Allow for the width of the current screen. }
procedure ProcessTermUtil(Arg3: byte; Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
var Val36: byte;
  Val37: byte;
  Val35: byte;
  Val38: byte;
begin
  inc(Arg3, DialFlag38Value);
  if (Arg3>ScreenColsValue) then
    Arg3 := ScreenColsValue;
  inc(Arg6, DialFlag38Value);
  if (Arg6>ScreenColsValue) then
    Arg6 := ScreenColsValue;
  if (Arg3>Arg6) then
    Arg3 := Arg6;
  if (Arg4>Arg5) then
    Arg4 := Arg5;
  for Val36 := Arg3 to Arg6 do
  begin
    for Val37 := Arg4 to Arg5 do
    begin
      SetTermUtil3(Val36, Val37, Val35, Val38);
      PositionTermUtil2(Val36, Val37, Arg, Val38);
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure SetTermUtil4(Arg2: byte; Arg3: byte; Arg4: byte; Arg6: byte; Arg5: byte; Arg: byte);
begin
  inc(Arg2, DialFlag38Value);
  if (Arg2>ScreenColsValue) then
    Arg2 := ScreenColsValue;
  inc(Arg4, DialFlag38Value);
  if (Arg4>ScreenColsValue) then
    Arg4 := ScreenColsValue;
  ProcessWindows2(Arg2, Arg3, Arg4, Arg6, Arg5, Arg);
end;
{ Process the terminal settings. }
procedure ProcessTermUtil2(Arg: integer);
var Num11: word absolute Arg;
begin
  for Num11 := Num11 downto 1 do
  begin
    WaitTicks(10);
    if (KeyReady<>0) then
      Arg := 1;
  end;
end;
{ Dispatch the terminal settings. }
procedure DispatchTermUtil(Arg: byte);
begin
  case Arg of
    4:
      RunWindows3;
    8:
      RunWindows5;
    12:
      RunWindows4;
  end;
end;
{$F-}
{ Install the service routine. }
procedure SetTermUtil5;
begin
  UtilLong8Ptr := @ProcessTermUtil2;
  UtilLong7Ptr := @ProcessTermUtil;
  UtilLong6Ptr := @SetTermUtil3;
  UtilLong5Ptr := @SetTermUtil4;
  UtilLong4Ptr := @SetTermUtil2;
  UtilLong3Ptr := @PositionTermUtil;
  UtilLong2Ptr := @PositionTermUtil2;
  UtilLong9Ptr := @DispatchTermUtil;
end;
{$F+}
{ Call the terminal settings. }
procedure RunTermUtil3;
begin
  RunSoundQ3(800);
  WaitMillis(8);
  RunSoundQ3(250);
  WaitMillis(8);
  RunSoundQ4;
  WaitMillis(18);
end;
{ Set the terminal settings. }
procedure SetTermUtil6;
begin
  if ((SetuNum8Index<>0) and (SetuNum9Index<>0)) then
  begin
    ConfNum7Index := SetuNum8Index;
    ConfNum8Index := SetuNum9Index;
    if (ConfNum7Word>ConfNum8Word) then
      ConfNum8Index := (ConfNum8Index + 1440);
    UILong4Word := MenuFmtReadTime4;
    if (UILong4Word<ConfNum7Word) then
      UILong4Index := (UILong4Index + 1440);
    if ((UILong4Word>ConfNum8Word) or (UILong4Word<ConfNum7Word)) then
    begin
      KeysFlag2Value := 0;
      DialFlag13Value := 0;
      KeysFlag9Value := 0;
      SetuFlagValue := 0;
    end
    else
    begin
      KeysFlag2Value := InfoBuf132Buffer[DialFlag40Value].f;
      DialFlag13Value := SetuFlag12Value;
      KeysFlag9Value := 1;
      SetuFlagValue := 1;
      if (KeysFlag2Value<>0) then
        SetuFlagValue := (SetuFlagValue or 2);
    end;
  end;
end;
{ Mark the start of the interval. }
procedure TermUtilReadDate;
begin
  StartClock(7);
  getdate(InfoNum24Word, PhonNum9Word, InfoNum25Word, InfoNum26Word);
  InfoNum27Index := InfoNum24Index;
  InfoNum28Index := PhonNum9Index;
  InfoBuf214Index := InfoNum25Index;
  StarNum7Word := DateToDays(InfoNum27View);
  if (StarNum7Index<>StarNum6Index) then
    StarLong6Count := 0;
  SetTermUtil6;
  if ((UserLong2Count>0) and ((DialFlag41Value=0) and ((StarLong7Count>UserLong2Count) and (KeysFlag8Value<>0)))) then
  begin
    for ConfNum7Index := 1 to 3 do
      ShowTermUtilTransfer(3);
    if (ConfirmChoice('Max costs has been exceeded, do you want to hang up', 0, 0)<>0) then
      ReportDialogsCarrier2(0);
    DialFlag41Value := 1;
  end;
  if ((UserLong3Count>0) and ((DialFlag42Value=0) and (((StarLong6Count + StarLong7Count)>UserLong3Count) and (
  KeysFlag8Value<>0)))) then
  begin
    TimeTermUtil('Maximum costs was exceeded, you have used '+StrUtilDeleteText4((StarLong6Count + StarLong7Count)), 40,
  1);
    if (ConfirmChoice('Reset costs used today ?', 0, 0)<>0) then
      StarLong6Count := 0;
    if (ConfirmChoice('Would you like hangup now ?', 0, 0)<>0) then
      ReportDialogsCarrier2(0);
    DialFlag42Value := 1;
  end;
  if ((InfoFlag27Value>0) and ((DialFlag8Value=0) and ((KeysFlag8Value<>0) and (InfoFlag27Value<=(ElapsedSecs(1) div
  60))))) then
  begin
    ShowTermUtil('You have now been online for '+LongStr((ElapsedSecs(1) div 60))+' minutes');
    ConfNum7Index := 0;
    LastKeyIndex := 0;
    while ((ConfNum7Word<4) and ((LastKeyIndex<>27) and (LastKeyIndex<>13))) do
    begin
      ShowTermUtilTransfer(3);
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode;
      inc(ConfNum7Index);
    end;
    if (KeyReady<>0) then
      LastKeyIndex := ReadKeyCode
    else
      ScanMenuFmt(200);
    CloseWindow;
    DialFlag8Value := 1;
  end;
  if (DialFlag15Value=3) then
  begin
    if ((UtilFlag28Value=0) and ((ElapsedSecs(1)>word((RunStrUtil(15) + 720))) and GetApCom3(DialNum3Index,
  SwapBytesIndex))) then
    begin
      UtilFlag28Value := 1;
      ShowTermUtil(GetStrUtil14('¹NÀ'#27'æÍò˜›ì§'#25'sQPþõøm'#23'¡Â:k3þ'#5'‡'#15'ëIU±‹Ç|', 13856, (-1161929611)));
      InfoFlag169Value := KeysFlag9Value;
      KeysFlag9Value := 1;
      for ConfNum7Index := 1 to 8 do
        ShowTermUtilTransfer(3);
      KeysFlag9Value := InfoFlag169Value;
      CloseWindow;
    end;
  end
  else
  begin
    if ((UtilFlag27Value=0) and ((StarFlag20Value=3) and (ElapsedSecs(1)>word((RunStrUtil(5) + 119))))) then
    begin
      UtilFlag27Value := 1;
      ConfNum7Index := 1001;
      InfoNum27Index := (ConfNum7Index + 991);
      InfoNum28Index := (ConfNum7Index - 989);
      InfoBuf214Index := (ConfNum7Index - 976);
      ConfNum7Word := DateToDays(InfoNum27View);
      ReadUserRecords;
      InfoNum27Index := (ConfNum7Index + 123);
      InfoNum28Index := (ConfNum7Index - 124);
      InfoBuf214Index := (ConfNum7Index - 122);
      KeysFlagFlag := MissingUserInfo;
    end;
  end;
  if ((SetuNum7Word>0) and (SetuNum7Word<ElapsedSecs(6))) then
    LastKeyWord := 65534;
  if ((SetuNum5Word>0) and (SetuNum5Word<ElapsedSecs(6))) then
    RunTermUI7;
end;
{ Set the terminal settings. }
procedure SetTermUtil7;
begin
  if ((EmsOptionValue<140) and (ElapsedSecs(1)>(random(25) + 360))) then
  begin
    InfoFlag142Value := 2;
    EmsOptionValue := 143;
  end;
end;
{ Pad term util. }
function PadTermUtil(Arg: longint): string;
begin
  PadTermUtil := PadRight(NumberField((Arg div 3600), 3)+InfoFlag29Text+ZeroPad(((Arg div 60) mod 60), 2)+InfoFlag29Text+
  ZeroPad((Arg mod
  60), 2), 9);
end;
{ Read the next block. }
procedure TermUtilReadBlock;
begin
  if (UIBuf13Value<>0) then
  begin
    assign(ConfBuf10View, ExpandEnv(InfoBuf64Text+UIBuf13Text)+'.XLT');
    reset(ConfBuf10View, 1);
    if (ioresult=0) then
    begin
      {$I+}blockread(ConfBuf10View, UIBuf4Value, 55); {$I-}
      {$I+}blockread(ConfBuf10View, UIBuf5Value, 256); {$I-}
      {$I+}blockread(ConfBuf10View, UIBuf6Value, 256); {$I-}
      close(ConfBuf10View);
      UINum17Index := ioresult;
    end
    else
      ShowErrorMessage('Could not read translation tables ('+UIBuf13Text+'.XLT)', 1);
  end
  else
  begin
    for ConfNum7Index := 0 to 255 do
    begin
      UIBuf4View := 'Default translation tables for terminate';
      UIBuf5Buffer[ConfNum7Index] := ConfNum7Value;
      UIBuf6Buffer[ConfNum7Index] := ConfNum7Value;
    end;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil(Arg2: byte; Arg3: byte; Arg4: byte; var Arg: openstring): integer;
begin
  GetTermUtil := RunWinPick4(Arg2, Arg3, ConfFlag36Value, ConfFlag38Value, Arg4, Arg, AllCharsView);
end;
{ Allow for the width of the current screen. }
procedure PositionTermUtil3(Arg: byte);
var Val36: byte;
  Val37: byte;
  Val35: byte;
  Temp16: char absolute Arg;
begin
  RunMouseDrv2;
  SetWindow(1, (((word((ScreenRowsValue - 4)) div 2) + 1) + word((ScreenRowsValue mod 2))), ScreenColsValue, (
  ScreenRowsValue - 5));
  MainFlag18Value := InfoFlag15Value;
  if ((InfoFlag58Value<>0) and (UIFlag16Value=ScreenColsValue)) then
  begin
    Val37 := (((word((ScreenRowsValue - 4)) div 2) + 1) + word((ScreenRowsValue mod 2)));
    Val36 := (ScreenColsValue - 1);
    while ((ReadCellChar(Val36, ((UIFlag17Value + Val37) - 1))<>32) and (Val36>0)) do
      dec(Val36);
    if (Val36>0) then
    begin
      FileFlag15Value := 0;
      for Val35 := (Val36 + 1) to (ScreenColsValue - 1) do
        FileFlag15Text := FileFlag15Text+chr(ReadCellChar(Val35, ((UIFlag17Value + Val37) - 1)));
      ProcessWindows((Val36 + 1), ((UIFlag17Value + Val37) - 1), (ScreenColsValue - 1), ((UIFlag17Value + Val37) - 1),
  32);
      MoveCursor(UIFlag16Value, UIFlag17Value);
      {$I+}write(#13#10+FileFlag15Text); {$I-}
      UIFlag16Value := CursorCol;
      UIFlag17Value := CursorRow;
    end;
  end;
  MoveCursor(UIFlag16Value, UIFlag17Value);
  Arg := UIBuf6Buffer[Arg];
  if (MainNum2Value<>0) then
  begin
    if (Arg=13) then
    begin
      {$I+}writeln(MainBuf2File, Temp16); {$I-}
    end
    else
    begin
      {$I+}write(MainBuf2File, Temp16); {$I-}
    end;
  end;
  case Arg of
    13:
    begin
      {$I+}writeln; {$I-}
      UpperTermUtilDial(#13#10, 0);
    end;
    8:
    begin
      {$I+}write(#8' '#8); {$I-}
      SetTermUtil8(8, 0);
    end;
  else
    {$I+}write(Temp16); {$I-}
    SetTermUtil8(Arg, 1);
  end;
  UIFlag16Value := CursorCol;
  UIFlag17Value := CursorRow;
  if (DialFlag25Value<>0) then
    RunMouseDrv;
end;
{ Allow for the width of the current screen. }
procedure PositionTermUtil4(Arg: byte);
var Num12: word;
  Val37: byte absolute Num12;
  Idx7: integer;
  Val38: byte absolute Idx7;
  Num13: word absolute Idx7;
  Temp16: char absolute Arg;
begin
  if (UIFlag45Value=0) then
  begin
    if (not GetTermEmul) then
    begin
      Arg := UIBuf5Buffer[Arg];
      if (UtilFlag26Value<>0) then
        Arg := (Arg and 127);
      if ((KeysFlag22Value<>0) and (Arg=13)) then
      begin
        DispatchTermEmul8(13);
        DispatchTermEmul8(10);
      end;
    end;
    if (KeysFlag14Value<>0) then
    begin
      {$I+}write(DialBuf39File, Temp16); {$I-}
      inc(UtilLong13Count, 1);
    end;
    if ((MainNum2Value<>0) and (InfoFlag60Value<>0)) then
    begin
      {$I+}write(MainBuf2File, Temp16); {$I-}
    end;
    if (IemsFlagValue<7) then
      DispatchTermEmul8(Arg)
    else
    begin
      if (IemsFlagValue<>12) then
        EmulLong2View(Arg)
      else
        DispatchTermEmul4(Arg);
    end;
  end
  else
  begin
    RunMouseDrv2;
    SetWindow(1, 2, ScreenColsValue, (((word((ScreenRowsValue - 4)) div 2) - 1) + word((ScreenRowsValue mod 2))));
    MainFlag18Value := UIFlag30Value;
    if ((InfoFlag58Value<>0) and ((UIFlag14Value=ScreenColsValue) and (Arg<>8))) then
    begin
      Idx7 := (ScreenColsValue - 1);
      while ((ReadCellChar(Val38, (UIFlag15Value + 1))<>32) and (Num13>0)) do
        dec(Idx7);
      if (Num13>0) then
      begin
        FileFlag15Value := 0;
        for Num12 := (Num13 + 1) to (ScreenColsValue - 1) do
          FileFlag15Text := FileFlag15Text+chr(ReadCellChar(Val37, (UIFlag15Value + 1)));
        ProcessWindows((Idx7 + 1), (UIFlag15Value + 1), (ScreenColsValue - 1), (UIFlag15Value + 1), 32);
        MoveCursor(UIFlag14Value, UIFlag15Value);
        {$I+}write(#13#10+FileFlag15Text); {$I-}
        UIFlag14Value := CursorCol;
        UIFlag15Value := CursorRow;
      end;
    end;
    MoveCursor(UIFlag14Value, UIFlag15Value);
    Arg := UIBuf5Buffer[Arg];
    if (MainNum2Value<>0) then
    begin
      {$I+}write(MainBuf2File, Temp16); {$I-}
    end;
    if (Arg=8) then
    begin
      {$I+}write(#8' '#8); {$I-}
    end
    else
    begin
      {$I+}write(Temp16); {$I-}
    end;
    UIFlag14Value := CursorCol;
    UIFlag15Value := CursorRow;
    if (DialFlag25Value<>0) then
      RunMouseDrv;
  end;
end;
{ Locate the text in the string. }
function TermUtilFindText(Arg: string): string;
var Val39: byte;
  Temp15: TDataView absolute Arg;
begin
  while (pos('^', Arg)<>0) do
  begin
    Val39 := pos('^', Arg);
    delete(Arg, Val39, 1);
    if ((Val39<=Temp15.Val2) and (Temp15.Buf2[Val39]>64)) then
      Temp15.Buf2[Val39] := (Temp15.Buf2[Val39] - 64);
  end;
  TermUtilFindText := Arg;
end;
{ Return the terminal settings. }
function GetTermUtil2(Arg: string): string;
var Val39: byte;
  Temp15: TDataView absolute Arg;
begin
  FidoBuf11Value := 0;
  Val39 := 1;
  while (Val39<Temp15.Val2) do
  begin
    if (Temp15.Buf2[Val39]<>94) then
      FidoBuf11View2 := FidoBuf11Text+Temp15.Buf3[Val39]
    else
    begin
      FidoBuf11View2 := FidoBuf11Text+chr((Temp15.Buf2[(Val39 + 1)] - 64));
      inc(Val39);
    end;
    inc(Val39);
  end;
  GetTermUtil2 := FidoBuf11Text;
end;
{ Fold the text to upper case. }
procedure UpperTermUtilDial(Arg5: string; Arg: byte);
var Val39: byte;
  Val40: byte;
  Val41: byte;
  Temp17: TDataView absolute Arg5;
begin
  Val41 := Temp17.Val2;
  if (Val41<>0) then
  begin
    if (Temp17.Val3=64) then
    begin
      Val40 := pos('@DIAL', UpperString(Arg5));
      if (Val40<>0) then
      begin
        if (UIFlag18Value<>0) then
        begin
          if (StarFlag21Value=0) then
            PhoneIOReadBlockPhonebook;
          if (StarFlag21Value<>0) then
          begin
            UpperPhoneBk(copy(Arg5, 6, 249));
            ReportPhoneBkMemory(1);
          end;
        end;
        Val41 := 0;
      end;
    end;
    if (Arg<>0) then
    begin
      for Val39 := 1 to Val41 do
        Temp17.Buf2[Val39] := UIBuf6Buffer[Temp17.Buf2[Val39]];
    end;
    Val39 := 1;
    while (Val39<=Val41) do
    begin
      if (not (Temp17.Buf2[Val39] in [60, 62, 94, 124, 126])) then
      begin
        UILongView(SwapBytesCount, Temp17.Buf2[Val39]);
        if (KeysFlag21Value<>0) then
          PositionTermUtil4(Temp17.Buf2[Val39]);
      end
      else
      begin
        if (Temp17.Buf2[Val39]=126) then
          WaitTicks(50)
        else
        begin
          if (Temp17.Buf2[Val39]=124) then
          begin
            UILongView(SwapBytesCount, 13);
            if (KeysFlag21Value<>0) then
              PositionTermUtil4(13);
          end
          else
          begin
            if (Val39<Val41) then
            begin
              case Temp17.Buf2[Val39] of
                60:
                begin
                  if (Temp17.Buf2[(Val39 + 1)]=60) then
                  begin
                    SetDTR(SwapBytesPtr, 0);
                    inc(Val39);
                  end
                  else
                  begin
                    UILongView(SwapBytesCount, Temp17.Buf2[Val39]);
                    if (KeysFlag21Value<>0) then
                      PositionTermUtil4(Temp17.Buf2[Val39]);
                  end;
                end;
                62:
                begin
                  if (Temp17.Buf2[(Val39 + 1)]=62) then
                  begin
                    SetDTR(SwapBytesPtr, 1);
                    inc(Val39);
                  end
                  else
                  begin
                    UILongView(SwapBytesCount, Temp17.Buf2[Val39]);
                    if (KeysFlag21Value<>0) then
                      PositionTermUtil4(Temp17.Buf2[Val39]);
                  end;
                end;
                94:
                begin
                  if (Temp17.Buf2[(Val39 + 1)]<>94) then
                  begin
                    UILongView(SwapBytesCount, (Temp17.Buf2[(Val39 + 1)] - 64));
                    if (KeysFlag21Value<>0) then
                      PositionTermUtil4((Temp17.Buf2[(Val39 + 1)] - 64));
                    inc(Val39);
                  end
                  else
                  begin
                    UILongView(SwapBytesCount, 94);
                    if (KeysFlag21Value<>0) then
                      PositionTermUtil4(Temp17.Buf2[Val39]);
                    inc(Val39);
                  end;
                end;
              end;
            end
            else
            begin
              UILongView(SwapBytesCount, Temp17.Buf2[Val39]);
              if (KeysFlag21Value<>0) then
                PositionTermUtil4(Temp17.Buf2[Val39]);
            end;
          end;
        end;
      end;
      inc(Val39);
      if (InfoFlag70Value>0) then
        WaitTicks(InfoFlag70Value)
      else
        WaitMillis(3);
    end;
  end;
end;
{ Set the terminal settings. }
procedure SetTermUtil8(Arg5: integer; Arg: byte);
var Val42: byte absolute Arg5;
  Num14: word absolute Arg5;
  Temp17: TDataView absolute Arg5;
begin
  if ((StarFlag19Value<>0) and ((Num14>=255) and ((Num14<=65280) and (Val42=0)))) then
  begin
    UILongView(SwapBytesCount, 0);
    UILongView(SwapBytesCount, Temp17.Val3);
  end
  else
  begin
    if ((Arg<>0) and (StarFlag19Value=0)) then
      DialFlag34Value := UIBuf6Buffer[Val42]
    else
      DialFlag34Value := Val42;
    UILongView(SwapBytesCount, DialFlag34Value);
  end;
end;
{ Initialise the work area. }
procedure TermUtilClearBuffer;
begin
  fillchar(StarFlag6Value, 256, 0);
  StarFlag6Value := 255;
  FlushInBuffer(DialNum3Index, SwapBytesIndex);
end;
{ Start the directory search. }
function TermUtilFindFile(Arg: string): boolean;
begin
  TermUtilFindFile := false;
  if ((InfoFlag71Value=0) or ((UtilFlag16Value<>92) and (UtilBuf17Value<>58))) then
    findfirst(ProgBuf2Text+InfoFlag71Text+Arg, 32, SearchRec(ConfBuf11View))
  else
    findfirst(InfoFlag71Text+Arg, 32, SearchRec(ConfBuf11View));
  if (DosStatus=0) then
    TermUtilFindFile := true;
end;
{ Check the file operation. }
function TermUtilAssignFile(Arg: string): boolean;
begin
  TermUtilAssignFile := false;
  if ((InfoFlag71Value<>0) and ((UtilBuf17Value<>58) and (UtilFlag16Value<>92))) then
    assign(DialBuf39File, ProgBuf2Text+InfoFlag71Text+Arg)
  else
    assign(DialBuf39File, InfoFlag71Text+Arg);
  {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
  reset(DialBuf39File);
  UINum17Index := ioresult;
  if (UINum17Index<>0) then
  begin
    assign(DialBuf39File, ProgBuf2Text+Arg);
    {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
    reset(DialBuf39File);
    UINum17Index := ioresult;
  end;
  if (UINum17Index=0) then
    TermUtilAssignFile := true;
end;
{ Check the file operation. }
function TermUtilAssignFile2(Arg5: string; Arg: byte): boolean;
var Temp18: TStr67;
  Temp19: TStr8;
  Temp20: string absolute Temp19;
  Temp21: TStr4;
  Temp22: string absolute Temp21;
begin
  TermUtilAssignFile2 := false;
  if (Arg<>0) then
  begin
    assign(DialBuf39File, Arg5);
    append(DialBuf39File);
    UINum17Index := ioresult;
    if (UINum17Index<>0) then
    begin
      fsplit(Arg5, Temp18, Temp19, Temp21);
      assign(DialBuf39File, InfoFlag71Text+Temp20+Temp22);
      append(DialBuf39File);
      UINum17Index := ioresult;
      if (UINum17Index<>0) then
      begin
        assign(DialBuf39File, Arg5);
        rewrite(DialBuf39File);
        UINum17Index := ioresult;
      end;
    end;
  end
  else
  begin
    assign(DialBuf39File, Arg5);
    rewrite(DialBuf39File);
    UINum17Index := ioresult;
  end;
  {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
  if (UINum17Index=0) then
    TermUtilAssignFile2 := true;
end;
{ Check the file operation. }
function TermUtilCreateFile(var Arg): boolean;
begin
  TermUtilCreateFile := true;
  append(text(Arg));
  if (ioresult<>0) then
  begin
    rewrite(text(Arg));
    if (ioresult<>0) then
      TermUtilCreateFile := false;
  end;
end;
{ Call the terminal settings. }
procedure RunTermUtil4(Arg: string);
begin
  WaitTicks(25);
  if ((InfoFlag37Value<>0) and (IemsFlagValue<>12)) then
    UpperTermUtilDial(Arg, 0);
end;
{ Set the terminal settings. }
procedure SetTermUtilTime(Arg: byte);
begin
  if (word(FidoNum7Index)<>65535) then
  begin
    if (ElapsedSecs(1)>12) then
      inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Idx5);
    StarLong7Count := (GetTermUtil3(ElapsedSecs(1)) + StarLong8Count);
    inc(StarLong6Count, StarLong7Count);
    inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Total, ElapsedSecs(1));
    if (FidoNum7Index=0) then
      inc(CallLong2Count, StarLong7Count)
    else
    begin
      inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Total2, StarLong7Count);
      inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Total3, StarLong7Count);
    end;
    if (Arg<>0) then
    begin
      if ((InfoFlag103Value<>0) and (StarLong7Count>0)) then
        FileFlag15Text := 'Costs: '+PadTermUtil(ElapsedSecs(1))+' = '+UserBuf32Text+' '+StrUtilDeleteText4(StarLong7Count)
      else
      begin
        if (ElapsedSecs(1)>=3) then
          FileFlag15Text := 'Time used: '+PadTermUtil(ElapsedSecs(1))
        else
          FileFlag15Value := 0;
      end;
      if (FileFlag15Value<>0) then
      begin
        if (InfoFlag105Value<>0) then
          TimeTermUtil(FileFlag15Text, 30, 1);
        RunTermUtil2(FileFlag15Text);
      end;
    end;
    FidoNum7Word := 65535;
  end;
  StarLong7Count := 0;
  StarLong9Count := 0;
  StarLong8Count := 0;
end;
{ Return the terminal settings. }
function GetTermUtil3(Arg: longint): longint;
begin
  GetTermUtil3 := 0;
  if (Arg<>0) then
  begin
    if (UserNum3Index=0) then
      GetTermUtil3 := ((((StarLong9Count * 100) div 60) * Arg) div 100)
    else
    begin
      if (StarLong9Count<>0) then
        GetTermUtil3 := (UserNum3Word * (Arg div StarLong9Count));
    end;
  end;
end;
{ Allow for the width of the current screen. }
procedure DrawTermUtil(Arg5: byte; Arg: byte);
begin
  MainFlag18Value := MainFlag9Value;
  FileFlag15Text := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
  for ConfNum7Index := 1 to 10 do
  begin
    EmsiFlagIndex := SetuBuf12Buffer[ConfNum7Index].f;
    delete(FileFlag15Text, (((ConfNum7Index - 1) * 8) + 5), EmsiFlagIndex);
    insert(copy(PString(@SetuBuf12Buffer[ConfNum7Index].f)^, 1, EmsiFlagIndex), FileFlag15Text, (((ConfNum7Index - 1) *
  8) + 5));
  end;
  WriteAt(Arg5, Arg, FileFlag15Text);
  if (Arg5=0) then
  begin
    for ConfNum7Index := 1 to 10 do
      ColourRect(((((ConfNum7Index - 1) * 8) + 2) - 1), Arg, ((((ConfNum7Index - 1) * 8) + 3) - 1), Arg, InfoFlag9Value);
  end
  else
  begin
    for ConfNum7Index := 1 to 10 do
      ColourRect((word((((ConfNum7Index - 1) * 8) + 2)) + (word((ScreenColsValue - 80)) div 2)), Arg, (word((((
  ConfNum7Index - 1) * 8) + 3)) + (word(
  (ScreenColsValue - 80)) div 2)), Arg, InfoFlag9Value);
  end;
end;
{ Call the terminal settings. }
function RunTermUtil5(var Arg6; var Arg): byte;
var Temp23: TVariantFieldRec2;
  Temp24: TStr15;
  Temp25: string absolute Temp24;
  Temp26: TStr3;
  Temp27: string absolute Temp26;
  Val43: byte;
  Temp28: char absolute Val43;
  Temp29: TVariantFieldRec3;
  Val44: byte;
  Val45: byte;
  Total6: longint;
{$F-}
  { Save the screen for the dialogue. }
  procedure ShowTermUtilHelp;
  begin
    UtilFlag14Value := UtilFlag11Buffer[MainFlag6Value].f;
    UtilNum6Value := UtilFlag12Buffer[MainFlag6Value].f;
    StarFlag25Index := UtilNum5Buffer[MainFlag6Value].f;
    WindFlag21Index := UINum15Buffer[MainFlag6Value].f;
    MoveCursor(WindFlag9Buffer[MainFlag6Value].f, StarFlag7Buffer[MainFlag6Value].f);
    MainFlag18Value := UtilFlag13Buffer[MainFlag6Value].f;
  end;
{$F+}
begin
  DialFlag14Value := 0;
  StarLong7Count := (GetTermUtil3(ElapsedSecs(1)) + StarLong8Count);
  Val45 := (word((ScreenColsValue - 80)) div 2);
  if ((KeysFlag16Value<>0) and (GetWinPick2 and (UILong2View(SwapBytesCount)=0))) then
  begin
    InfoFlag169Value := DialFlag13Value;
    DialFlag13Value := 0;
    OpenWindow(1, ScreenRowsValue, ScreenColsValue, ScreenRowsValue, MainFlag9Value, MainFlag9Value, 0, 0, 0, '');
    MainFlag18Value := MainFlag9Value;
    FileFlag15Text := ' '+SetuBuf10Text+'F1'+SetuBuf11Text+'ú< '+SetuBuf10Text+'F2'+SetuBuf11Text+'ú> '+SetuBuf10Text+
  'F3'+SetuBuf11Text+'úPause '+SetuBuf10Text+'F4'+SetuBuf11Text+'úIEMSI '+
  SetuBuf10Text+'F5'+SetuBuf11Text+'úTag '+SetuBuf10Text+'F6'+SetuBuf11Text+'úTagMenu '+SetuBuf10Text+'F7'+SetuBuf11Text+
  'úPoint '+SetuBuf10Text+'F8'+SetuBuf11Text+'úSch '+SetuBuf10Text+'F9'+
  SetuBuf11Text+'úHistry '+SetuBuf10Text+'F10'+SetuBuf11Text+'úCD';
    WindowsCopyText((Val45 + 1), 1, FileFlag15Text);
    ShowTermUtilHelp;
    while (GetWinPick2 and ((KeyReady=0) and (UILong2View(SwapBytesCount)=0))) do
      RunTaskEnv2;
    CloseWindow;
    DialFlag13Value := InfoFlag169Value;
    UtilBuf6Value := 0;
  end
  else
  begin
    if ((KeysFlag17Value<>0) and (GetWinPick4 and (GetWinPick3 and (UILong2View(SwapBytesCount)=0)))) then
    begin
      UtilFlagValue := 1;
      InfoFlag169Value := DialFlag13Value;
      DialFlag13Value := 0;
      OpenWindow(1, ScreenRowsValue, ScreenColsValue, ScreenRowsValue, MainFlag9Value, MainFlag9Value, 0, 0, 0, '');
      DrawTermUtil((Val45 + 1), 1);
      ShowTermUtilHelp;
      while (GetWinPick4 and (GetWinPick3 and ((KeyReady=0) and (UILong2View(SwapBytesCount)=0)))) do
        RunTaskEnv2;
      if (UILong2View(SwapBytesCount)<>0) then
        UtilFlagValue := 0;
      CloseWindow;
      DialFlag13Value := InfoFlag169Value;
      UtilBuf6Value := 0;
    end
    else
    begin
      if ((KeysFlag15Value<>0) and ((UtilFlagValue=0) and (GetWinPick3 and ((not GetWinPick4) and (UILong2View(
  SwapBytesCount)=0))))) then
      begin
        UtilFlagValue := 1;
        InfoFlag169Value := DialFlag13Value;
        DialFlag13Value := 0;
        OpenWindow(1, ScreenRowsValue, ScreenColsValue, ScreenRowsValue, MainFlag9Value, MainFlag9Value, 0, 0, 0, '');
        MainFlag18Value := MainFlag9Value;
        FileFlag15Text := ' F1ú     F2ú     F3ú     F4ú     F5ú     F6ú     F7ú     F8ú     F9ú     F0ú    ';
        for Val44 := 1 to 10 do
        begin
          EmsiFlagIndex := InfoBuf4Buffer[Val44].f;
          if (EmsiFlagWord>4) then
            EmsiFlagIndex := 4;
          delete(FileFlag15Text, (((Val44 - 1) * 8) + 5), EmsiFlagIndex);
          insert(copy(PString(@InfoBuf4Buffer[Val44].f)^, 1, EmsiFlagIndex), FileFlag15Text, (((Val44 - 1) * 8) + 5));
        end;
        WriteAt((Val45 + 1), 1, FileFlag15Text);
        for Val44 := 1 to 10 do
          ColourRect(((Val45 + ((Val44 - 1) * 8)) + 2), 1, ((Val45 + ((Val44 - 1) * 8)) + 3), 1, InfoFlag9Value);
        ShowTermUtilHelp;
        while (GetWinPick3 and ((not GetWinPick4) and ((KeyReady=0) and (UILong2View(SwapBytesCount)=0)))) do
          RunTaskEnv2;
        if (UILong2View(SwapBytesCount)<>0) then
          UtilFlagValue := 0;
        CloseWindow;
        DialFlag13Value := InfoFlag169Value;
        UtilBuf6Value := 0;
      end;
    end;
  end;
  if ((not GetWinPick4) and GetWinPick3) then
    UtilFlagValue := 1
  else
    UtilFlagValue := 0;
  if (KeysFlag20Value<>0) then
  begin
    if (KeysFlag14Value<>0) then
      UtilBuf5View := PadRight(' ESC to stop  Received'+NumberField(UtilLong13Count, 7)+' bytes in '+ExtPBufText,
  ScreenColsValue)
    else
    begin
      if (KeysNumValue=0) then
      begin
        if (StarFlag19Value<>0) then
          Temp29.Temp6 := ' Doorway (Scroll-Lock) '
        else
        begin
          case DialFlag9Value of
            1:
              Temp29.Temp6 := ' Alt-Z Help ³ Terminate';
            2:
            begin
              Temp29.Temp6 := 'dsrdtr cd sdrd ctsrtsri';
              if CheckDSR(DialNum3Index, SwapBytesIndex) then
              begin
                Temp29.Val9 := 68;
                Temp29.Val10 := 83;
                Temp29.Val11 := 82;
              end;
              UtilLong12View(SwapBytesCount, UtilFlag9Value, UtilFlag10Value);
              if (UtilFlag9Value<>0) then
              begin
                Temp29.Val12 := 68;
                Temp29.Val13 := 84;
                Temp29.Val14 := 82;
              end;
              InfoFlag169Value := DialFlag11Value;
              DialFlag11Value := 0;
              if GetApCom3(DialNum3Index, SwapBytesIndex) then
              begin
                Temp29.Val15 := 67;
                Temp29.Val16 := 68;
              end;
              DialFlag11Value := InfoFlag169Value;
              if (KeysFlag6Value<>0) then
              begin
                Temp29.Val17 := 83;
                Temp29.Val18 := 68;
              end;
              if (KeysFlag7Value<>0) then
              begin
                Temp29.Val19 := 82;
                Temp29.Val20 := 68;
              end;
              if CheckDeltaRI(DialNum3Index, SwapBytesIndex) then
              begin
                Temp29.Val27 := 82;
                Temp29.Val28 := 73;
              end;
              if CheckCTS(DialNum3Index, SwapBytesIndex) then
              begin
                Temp29.Val21 := 67;
                Temp29.Val22 := 84;
                Temp29.Val23 := 83;
              end;
              if (UtilFlag10Value<>0) then
              begin
                Temp29.Val24 := 82;
                Temp29.Val25 := 84;
                Temp29.Val26 := 83;
              end;
            end;
            3:
            begin
              if (FidoNum7Index>0) then
                Temp29.Temp6 := ' '+copy(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Temp3, 1, (ScreenColsValue - 58))
              else
                Temp29.Temp6 := ' Manual mode';
            end;
          end;
        end;
        Temp23.Temp4 := '     ';
        if (KeysFlag19Value<>0) then
          Temp23.Val5 := 76;
        if (MainNum2Value<>0) then
          Temp23.Val6 := 67;
        if (KeysFlag9Value<>0) then
          Temp23.Val7 := 13;
        if (KeysFlag2Value<>0) then
          Temp23.Val8 := 14;
        case DialFlag10Value of
          1:
            Temp24 := 'Time '+MenuFmtReadTime3;
          2:
          begin
            if (DialFlag33Value<>0) then
              Temp24 := ' Online '+copy(GetMenuFmt(1), 4, 5)
            else
              Temp24 := ' Offline';
          end;
          3:
            Temp24 := PadRight(UserBuf32Text, 5)+StrUtilDeleteText4(StarLong7Count);
          4:
          begin
            if (DialFlag33Value<>0) then
              Temp24 := ' Online '+copy(GetMenuFmt(1), 1, 5)
            else
              Temp24 := ' Offline';
          end;
        end;
        if (KeysFlag21Value<>0) then
          Temp26 := 'HX'
        else
          Temp26 := 'FX';
        if (DialNum15Value>0) then
          Val43 := 65
        else
          Val43 := 32;
        if (InfoFlag64Value<>0) then
          Total6 := ConfLong3Count
        else
          Total6 := ConfLong2Count;
        UtilBuf5View := PadRight(PadRight(Temp29.Temp7, (CentreColValue - 16))+'³ COM'+LongStr(ConfFlag54Value)+':'+
  NumberField(Total6, 6)+'ú'+
  LongStr(ConfFlag55Value)+ConfFlag57Ch+LongStr(ConfFlag56Value)+' '+Temp27+Temp28+'³ '+PadRight(copy(GetDialogsTerminal(
  IemsFlagValue), 1, 12), 12)+'³'+
  Temp23.Temp5+RepeatChar(32, Val45)+'³'+Temp25, ScreenColsValue);
      end
      else
        UtilBuf5View := PadRight(RepeatChar(32, (word((ScreenColsValue - 80)) div 2))+PString(
  @UtilFlag6Buffer[KeysNumValue].f)^, ScreenColsValue);
    end;
    if (UtilBuf5Text<>UtilBuf6Text) then
    begin
      UtilBuf6View := UtilBuf5Text;
      SetWindows;
      MainFlag18Value := MainFlag9Value;
      UINum16Value := 0;
      InfoFlag169Value := UtilNum7Value;
      RunMouseDrv2;
      WriteAt(1, ScreenRowsValue, UtilBuf5Text);
      if ((KeysFlag14Value=0) and (KeysNumValue=0)) then
      begin
        if (DialNum15Value>0) then
          PutCellAttr((Val45 + 45), ScreenRowsValue, (InfoFlag9Value or 128));
        if (DialFlag9Value=2) then
        begin
          if (KeysFlag6Value<>0) then
            KeysFlag6Value := 0;
          if (KeysFlag7Value<>0) then
            KeysFlag7Value := 0;
        end;
        if (GetSoundQ<>0) then
          PutCellAttr((Val45 + 65), ScreenRowsValue, InfoFlag9Value);
        if ((DialFlag8Value<>0) or ((DialFlag41Value<>0) or (DialFlag42Value<>0))) then
          ColourRect((ScreenColsValue - 13), ScreenRowsValue, ScreenColsValue, ScreenRowsValue, (InfoFlag9Value or 128));
      end;
      UINum16Value := 1;
      PositionWindows;
      if (InfoFlag169Value<>0) then
        RunMouseDrv;
      SetMousePos(MouseCol, MouseRow);
    end;
  end;
  DialFlag14Value := SetuFlag13Value;
end;
{ Save the screen for the dialogue. }
procedure ShowTermUtil(Arg: string);
var Idx8: integer;
  Num15: word absolute Idx8;
  Idx9: integer;
  Num16: word absolute Idx9;
  Num17: word;
  Idx10: integer absolute Num17;
  Temp15: TDataView absolute Arg;
begin
  Idx8 := (Temp15.Val2 div 70);
  Idx9 := Temp15.Val2;
  if (Num16>70) then
    Idx9 := 70;
  Num17 := ((Num16 div 2) + 2);
  OpenWindow(((CentreColValue - Idx10) - 1), 9, (word((CentreColValue + Idx10)) + (Num16 mod 2)), (Idx8 + 13),
  HelpFlag2Value, HelpFlag3Value, 2, 0, 0, '');
  RunWindows4;
  for Num16 := 0 to Num15 do
    WriteAt(3, (Idx9 + 2), copy(Arg, ((Idx9 * 70) + 1), 70));
  MoveCursor(3, 2);
end;
{ Mark the start of the interval. }
procedure ShowErrorMessage(MessageText: string; Mode: byte);
begin
  ScanWinPick;
  ShowTermUtil(MessageText);
  StartClock(8);
  while (((InfoFlag28Value * 10)>ElapsedTicks(8)) and (KeyReady=0)) do
    RunTaskEnv2;
  CloseWindow;
  if (Mode<>0) then
    ScanWinPick;
end;
{ Mark the start of the interval. }
procedure TimeTermUtil(Arg6: string; Arg5: integer; Arg: byte);
var Num14: word absolute Arg5;
begin
  ScanWinPick;
  ShowTermUtil(Arg6);
  StartClock(8);
  while (((Num14 * 10)>ElapsedTicks(8)) and (KeyReady=0)) do
    RunTaskEnv2;
  CloseWindow;
  if (Arg<>0) then
    ScanWinPick;
end;
{ Mark the start of the interval. }
procedure ShowTermUtilTransfer(Arg: byte);
var Val36: byte;
  Idx7: integer;
  Num13: word absolute Idx7;
begin
  if (KeysFlag9Value<>0) then
  begin
    case Arg of
      0:
      begin
        for Val36 := 1 to 10 do
          ScanSoundQ(((Val36 * 10) + 1000), 1);
      end;
      1:
      begin
        for Val36 := 1 to 10 do
          ScanSoundQ(((Val36 * 20) + 1200), 1);
      end;
      2:
      begin
        InfoFlag169Value := 0;
        if (InfoFlag54Value<>0) then
          ShowTermUtil('Transfer complete, press any key')
        else
        begin
          ShowTermUtil('Transfer complete');
          InfoFlag169Value := 1;
        end;
        StartClock(6);                                                  { Mark the start of the interval. }
        repeat
          Idx7 := 20;
          while (Num13>1) do
          begin
            RunSoundQ3(1200);
            WaitMillis((Idx7 + 10));
            RunSoundQ4;
            RunSoundQ3(1400);
            WaitMillis((Idx7 + 10));
            RunSoundQ4;
            RunSoundQ3(1000);
            WaitMillis((Idx7 + 10));
            RunSoundQ4;
            Idx7 := (Idx7 - 1);
          end;
        until ((InfoFlag169Value<>0) or ((KeyReady<>0) or (ElapsedSecs(6)>60)));
        ScanWinPick;
        RunSoundQ4;
        StartClock(6);
        CloseWindow;
      end;
      3:
      begin
        RunSoundQ3(800);
        WaitTicks(30);
        RunSoundQ3(600);
        WaitTicks(30);
        RunSoundQ4;
      end;
    end;
  end;
end;
{ Fold the text to upper case. }
procedure TermUtilFindText2(var Arg2; Arg3: integer; var Arg6; var Arg);
var Val36: byte;
begin
  Val36 := pos('!M', UpperString(string(Arg2)));
  if (Val36<>0) then
  begin
    byte(Arg6) := 1;
    delete(string(Arg2), Val36, 2);
  end;
  Val36 := pos('!W', UpperString(string(Arg2)));
  if (Val36<>0) then
  begin
    byte(Arg) := 1;
    delete(string(Arg2), Val36, 2);
  end;
end;
{ Fold the text to upper case. }
function FormatTermUtil(Arg: string): string;
var Val39: byte;
begin
  Val39 := pos('!B', UpperString(Arg));
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 2);
    insert(LongStr(ConfLong2Count), Arg, Val39);
  end;
  Val39 := pos('!P', UpperString(Arg));
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 2);
    insert(LongStr(ConfFlag54Value), Arg, Val39);
  end;
  Val39 := pos('!C', UpperString(Arg));
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 2);
    insert(LongStr(ConfFlag54Value), Arg, Val39);
  end;
  Val39 := pos('!0', Arg);
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 2);
    insert(StripBackslash(PString(@ConfBuf8Buffer[DialFlag39Value].f)^), Arg, Val39);
  end;
  Val39 := pos('!F2', UpperString(Arg));
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 3);
    insert(FileBuf15Text, Arg, Val39);
  end;
  Val39 := pos('!F', UpperString(Arg));
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 2);
    insert(FidoBuf11Text, Arg, Val39);
  end;
  Val39 := pos('!D2', UpperString(Arg));
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 3);
    insert(NodeFlag9Text, Arg, Val39);
  end;
  Val39 := pos('!D', UpperString(Arg));
  if (Val39<>0) then
  begin
    delete(Arg, Val39, 2);
    insert(FidoBuf12Text, Arg, Val39);
  end;
  FormatTermUtil := Arg;
end;
{ Return the terminal settings. }
function GetTermUtil4(Arg: TStr30): TStr30;
var Temp15: TDataView absolute Arg;
begin
  if (InfoFlag34Value<>0) then
    GetTermUtil4 := RepeatChar(46, Temp15.Val2)
  else
    GetTermUtil4 := Arg;
end;
{ Mark the start of the interval. }
function TimeTermUtil2: word;
begin
  StartClock(6);
  HostNum2Count := 0;
  PhonLong17Count := 1;
  while ((ElapsedTicks(6)<100) and (KeyReady=0)) do
  begin
    DialLongCount := 1;
    for PhonLong17Count := 1 to 100 do
      DialLongCount := (DialLongCount * 2);
    inc(HostNum2Count, 1);
  end;
  if (CpuPNumIndex<7) then
    TimeTermUtil2 := (HostNum2Count div 5)
  else
    TimeTermUtil2 := ((HostNum2Count * 10) div 32);
end;
{ Allow for the width of the current screen. }
procedure PositionTermUtil5;
begin
  SetTermEmul11(MainFlag8Value);
  MainFlag18Value := MainFlag8Value;
  if (KeysFlag20Value<>0) then
    ProcessWindows2(1, 1, ScreenColsValue, (ScreenRowsValue - 1), MainFlag8Value, 32)
  else
    ProcessWindows2(1, 1, ScreenColsValue, ScreenRowsValue, MainFlag8Value, 32);
  MoveCursor(1, 1);
  RunTermEmul11(1, 1);
end;
{ Extract the required part of the string. }
procedure TermUtilCopyText(Arg6: TStr12; var Arg);
var ParamView: TDataView absolute Arg6;
begin
  ParamView.Temp := TrimChars(Arg6, [58]);
  integer(Arg) := ((StrUtilParseNumber(copy(Arg6, 1, 2)) * 60) + StrUtilParseNumber(copy(Arg6, 3, 2)));
  if (word(Arg)>1440) then
    integer(Arg) := 1440;
end;
{ Process the terminal settings. }
procedure ProcessTermUtil3;
begin
  Branch := (UtilBuf16Count + 6789);
  for EmsiFlagIndex := 14 to 15701 do
    mem[dseg: ofs(StarLong5Value)+EmsiFlagWord] := (mem[dseg: ofs(StarLong5Value)+EmsiFlagWord] xor RunStrUtil(256));
end;
{ Check the file operation. }
procedure TermUtilAssignFile3(Arg: byte);
var Temp30: TStr79;
  Temp31: string absolute Temp30;
  Temp32: TStr79;
  Temp33: string absolute Temp32;
  Idx11: integer;
  Num18: word absolute Idx11;
begin
  if (InfoFlag53Value<>0) then
  begin
    if (InfoBuf210Value<>0) then
    begin
      if (pos('.', StarBuf7Text)=0) then
        Temp30 := StarBuf7Text+'.2CB'
      else
        Temp30 := copy(StarBuf7Text, 1, pos('.', StarBuf7Text))+'2CB';
      assign(ConfBuf10View, Temp31);
      erase(ConfBuf10View);
      UINum17Index := ioresult;
      if (pos('.', StarBuf7Text)=0) then
        Temp32 := StarBuf7Text+'.CBK'
      else
        Temp32 := copy(StarBuf7Text, 1, pos('.', StarBuf7Text))+'CBK';
      assign(ConfBuf10View, Temp33);
      rename(ConfBuf10View, Temp31);
      UINum17Index := ioresult;
    end;
    if (pos('.', StarBuf7Text)=0) then
      Temp30 := StarBuf7Text+'.CBK'
    else
      Temp30 := copy(StarBuf7Text, 1, pos('.', StarBuf7Text))+'CBK';
    assign(ConfBuf10View, Temp31);
    erase(ConfBuf10View);
    UINum17Index := ioresult;
    assign(ConfBuf10View, StarBuf7Text);
    rename(ConfBuf10View, Temp31);
    UINum17Index := ioresult;
  end;
  StarNum6Index := StarNum7Index;
  InfoBuf8View := BlankFieldText;
  erase(StarBuf5View);
  UINum17Index := ioresult;
  rewrite(StarBuf5View, 15702);
  if (ioresult=0) then
  begin
    StarFlag14Value := InfoFlag46Value;
    randomize;
    UtilBuf16Count := word(RunStrUtil((-25536)));
    if (StarFlag14Value<>0) then
      ProcessTermUtil3;
    StarLong5Count := (-1);
    for Idx11 := 4 to 15701 do
      StarLong5Count := UpdateCrc32(mem[dseg: ofs(StarLong5Value)+Num18], StarLong5Count);
    {$I+}write(StarBuf5View2, StarLong5Value); {$I-}
    if (StarFlag14Value<>0) then
      ProcessTermUtil3;
    close(StarBuf5View);
    UINum17Index := ioresult;
  end;
  if (Arg<>0) then
  begin
    if (InfoFlag45Value<>0) then
      ShowErrorMessage('Saved. Autosave is enabled, so there is really no need', 1)
    else
      ShowErrorMessage('Saved', 1);
  end;
  if (MainFlag13Value<>0) then
    CpuProbeCallDos2;
end;
{ Check the file operation. }
function TermUtilCreateFileCapture(var Arg): boolean;
begin
  TermUtilCreateFileCapture := false;
  reset(text(Arg));
  UINum17Index := ioresult;
  if (UINum17Index<>0) then
  begin
    rewrite(text(Arg));
    UINum17Index := ioresult;
  end
  else
  begin
    UINum17Index := 99;
    ConfFlag48Value := ShowDialogs2('Capture file exists', 'Append', 'Overwrite', 'Cancel', 3, 1);
    if (ConfFlag48Value<3) then
    begin
      if (ConfFlag48Value=1) then
        append(text(Arg))
      else
        rewrite(text(Arg));
      UINum17Index := ioresult;
    end;
  end;
  if (UINum17Index=0) then
    TermUtilCreateFileCapture := true
  else
  begin
    if (UINum17Index<>99) then
      ShowErrorMessage('Unable to open file', 1);
  end;
end;
{ Check the file operation. }
procedure TermUtilAssignFileCapture(Arg: byte);
begin
  if (MainNum2Value=0) then
  begin
    if ((Arg=0) or ((Arg<>0) and ShowTermUtil3(UtilBuf18Value, ' Capture ', 2))) then
    begin
      assign(MainBuf2File, ExpandEnv(SetuBuf19Text+UtilBuf18Text)+'.CAP');
      {$I+}settextbuf(MainBuf2File, UIBuf10Value, 2048); {$I-}
      InfoFlag169Value := 0;
      if (InfoFlag56Value<>0) then
      begin
        rewrite(MainBuf2File);
        if (ioresult=0) then
          InfoFlag169Value := 1;
      end
      else
        InfoFlag169Flag := TermUtilCreateFileCapture(MainBuf2Value);
      if (InfoFlag169Value<>0) then
      begin
        {$I+}writeln(MainBuf2File, CentreText('Capture file opened '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40)); {$I-}
        {$I+}writeln(MainBuf2File, RepeatChar(SetuFlag23Value, 79)+#13#10); {$I-}
        MainNum2Value := 1;
      end;
    end;
  end
  else
  begin
    {$I+}writeln(MainBuf2File, #13#10+RepeatChar(SetuFlag23Value, 79)+#13#10); {$I-}
    close(MainBuf2File);
    UINum17Index := ioresult;
    MainNum2Value := 0;
    ShowErrorMessage('Capture file closed', 1);
  end;
end;
{ Save the screen for the dialogue. }
function ShowTermUtil2(var Arg2; Arg4: TStr80; Arg6: byte; Arg: TSB): integer;
begin
  if (byte(Arg2)>70) then
    delete(string(Arg2), 71, 255);
  if ((Arg6 mod 2)=0) then
    ConfNum7Index := 1
  else
    ConfNum7Index := 0;
  OpenWindow((word((CentreColValue - 2)) - (word(Arg6) div 2)), ((word(ScreenRowsValue) div 2) - 1), ((word((
  CentreColValue + 2)) + (word(Arg6) div 2)) -
  word(ConfNum7Index)), ((word(ScreenRowsValue) div 2) + 1), ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, ' '+
  Arg4+' ');
  LastKeyIndex := RunWinPick4(2, 1, ConfFlag36Value, ConfFlag38Value, Arg6, TStr80(Arg2), Arg);
  if (byte(Arg2)=0) then
    LastKeyWord := 65535;
  ShowTermUtil2 := LastKeyIndex;
  LastKeyIndex := 0;
  CloseWindow;
end;
{ Save the screen for the dialogue. }
function ShowTermUtil3(var Arg4; Arg5: TStr80; Arg: byte): boolean;
begin
  if (Arg=0) then
    OpenWindow((CentreColValue - 30), ((word(ScreenRowsValue) div 2) - 1), (CentreColValue + 30), ((word(ScreenRowsValue)
  div 2) + 1), ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, Arg5)
  else
    OpenWindow((CentreColValue - 8), ((word(ScreenRowsValue) div 2) - 1), (CentreColValue + 7), ((word(ScreenRowsValue)
  div 2) + 1), ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value, Arg5);
  HelpFlagValue := 1;
  if (Arg=0) then
    ConfNum8Index := GetTermUtil(2, 1, 57, TStr80(Arg4))
  else
  begin
    if (Arg=1) then
      ConfNum8Index := GetTermUtil(2, 1, 12, TStr80(Arg4))
    else
    begin
      if (Arg=2) then
        ConfNum8Index := RunWinPick4(4, 1, ConfFlag36Value, ConfFlag38Value, 8, TStr80(Arg4), (
  AllCharsView-UtilityCharsView));
    end;
  end;
  HelpFlagValue := 0;
  CloseWindow;
  if ((ConfNum8Index=27) or (byte(Arg4)=0)) then
    ShowTermUtil3 := false
  else
    ShowTermUtil3 := true;
  LastKeyIndex := 0;
end;
{ Initialise the work area. }
procedure TermUtilAssignFile4(Arg: TStr8);
var Temp15: TDataView absolute Arg;
begin
  fillchar(DialBuf5Value, 2000, 0);
  if (Temp15.Val2<>0) then
  begin
    assign(InfoBuf7View, InfoBuf64Text+Arg+'.KBD');
    reset(InfoBuf7View, 2000);
    if (ioresult=0) then
    begin
      read(InfoBuf7View2, DialBuf5Value);
      UINum17Index := ioresult;
      close(InfoBuf7View);
      UINum17Index := ioresult;
    end
    else
    begin
      ShowErrorMessage('Could not load '+Arg+'.KBD', 1);
      SetDialogs;
    end;
  end;
end;
{ Allocate the work area. }
procedure TermUtilAllocBuffer;
var Idx6: integer;
  Val37: byte absolute Idx6;
  Idx7: integer;
  Val38: byte absolute Idx7;
  Addr: pointer;
  Total7: longint;
begin
  if (EmsOptionValue=149) then
  begin
    StrUtilCopyData2(StarLongCount, Val37, Val38);
    getmem(Addr, 354);
    Total7 := (-1);
    for ConfNum8Index := 1 to 9 do
    begin
      ConfNum7Index := 350;
      move(mem[Idx6: (((ConfNum8Index - 1) * (ConfNum7Index + 4)) + Idx7)], POctet(Addr)^, (ConfNum7Index + 4));
      if ((ConfNum8Index=1) and ((mem[seg(Addr^): ofs(Addr^)+1]=84) and ((mem[seg(Addr^): ofs(Addr^)+15]=75) and (mem[seg(
  Addr^): ofs(
  Addr^)+20]=46)))) then
        EmsOptionValue := 133;
      if (ConfNum8Index=8) then
      begin
        if ((PDataView(Addr)^.Total4 xor 255)<>Total7) then
        begin
          randomize;
          if (StarFlag20Value=1) then
            EmsOptionValue := 133;
        end
        else
        begin
          EmsOptionValue := 150;
          InfoFlag142Value := 1;
        end;
      end;
      for ConfNum7Word := ofs(POctet(Addr)^) to ofs(PDataView(Addr)^.Val4) do
        Total7 := UpdateCrc32(mem[seg(Addr^): ConfNum7Index], Total7);
    end;
    freemem(Addr, 354);                                                 { Return the work area to the heap. }
    if (pos(GetStrUtil13('CÇèÎT÷m·®²€5', 123), RegistrationLine(1, 0))<>0) then
      EmsOptionValue := 133;
  end;
end;
{ Return the terminal settings. }
function GetTermUtilUpload: boolean;
var Val37: byte;
  padL: array[1..4] of byte;
begin
  GetTermUtilUpload := true;
  Val37 := 0;
  case KeyIFlagIndex of
    14122:
      Val37 := 1;
    18989:
      Val37 := 2;
    20011:
      Val37 := 3;
    21292:
      Val37 := 4;
    -8145:
      Val37 := 5;
    -8179:
    begin
      if (UIFlag45Value=0) then
        Val37 := 6
      else
        GetTermUtilUpload := false;
    end;
    3852:
      Val37 := 7;
    3840:
      Val37 := 8;
    20992:
      Val37 := 9;
    21248:
      Val37 := 10;
    3592:
    begin
      if (UIFlag45Value=0) then
        Val37 := 11
      else
        GetTermUtilUpload := false;
    end;
    30464:
      Val37 := 12;
    29952:
      Val37 := 13;
    -31744:
      Val37 := 14;
    30208:
      Val37 := 15;
    3711:
      Val37 := 16;
    21040:
      Val37 := 29;
    20273:
      Val37 := 30;
    20530:
      Val37 := 31;
    20787:
      Val37 := 32;
    19252:
      Val37 := 33;
    19509:
      Val37 := 34;
    19766:
      Val37 := 35;
    18231:
      Val37 := 36;
    18488:
      Val37 := 37;
    18745:
      Val37 := 38;
    18656:
      Val37 := 51;
    20704:
      Val37 := 52;
    19424:
      Val37 := 53;
    19936:
      Val37 := 54;
    21216:
      Val37 := 55;
    21472:
      Val37 := 56;
    18400:
      Val37 := 57;
    20448:
      Val37 := 58;
    18688, 18912:
    begin
      if (UtilBuf14Value<>0) then
        Val37 := 59
      else
      begin
        RunExtProto;
        GetTermUtilUpload := false;
        Val37 := 0;
      end;
    end;
    20736, 20960:
    begin
      if (UtilBuf15Value<>0) then
        Val37 := 60
      else
      begin
        ExtProtoAssignFileDownload;
        GetTermUtilUpload := false;
        Val37 := 0;
      end;
    end;
    18432:
      Val37 := 61;
    20480:
      Val37 := 62;
    19200:
      Val37 := 63;
    19712:
      Val37 := 64;
    18176:
      Val37 := 65;
    20224:
      Val37 := 66;
    7181:
    begin
      if (UIFlag45Value=0) then
        Val37 := 67
      else
        GetTermUtilUpload := false;
    end;
  else
    GetTermUtilUpload := false;
  end;
  if (Val37<>0) then
  begin
    if (((Val37=59) and (UtilBuf14Value=0)) or (PString(@DialBuf4Buffer[Val37].f)^='@UPLOAD')) then
      RunExtProto
    else
    begin
      if (((Val37=60) and (UtilBuf15Value=0)) or (PString(@DialBuf4Buffer[Val37].f)^='@DOWNLOAD')) then
        ExtProtoAssignFileDownload
      else
      begin
        UIFlag18Value := 1;
        UpperTermUtilDial(PString(@DialBuf4Buffer[Val37].f)^, 0);
        UIFlag18Value := 0;
      end;
    end;
    LastKeyIndex := 0;
  end;
end;
{ Set the terminal settings. }
procedure SetTermUtil9(Arg: byte);
begin
  MainFlag16Value := Arg;
  with PortFlag4Buffer[Arg].f do
  begin
    ConfFlag53Value := ItemValue;
    ConfFlag54Value := ItemValue2;
    ConfLong2Count := ItemCount;
    UtilFlag30Value := ItemValue3;
    ConfLong3Count := ItemCount;
    ConfFlag55Value := ItemValue4;
    ConfFlag57Value := ItemValue5;
    ConfFlag56Value := ItemValue6;
    UtilNum9Index := ItemIndex;
    FidoNum12Index := ItemIndex2;
    UtilFlag31Value := ItemValue7;
    UtilFlag32Value := ItemValue8;
    UtilFlag33Value := ItemValue9;
    UtilFlag34Value := ItemValue10;
    UtilNum10Value := ItemValue11;
    PortFlagValue := ItemValue12;
    UIFlag39Value := ItemValue13;
    UtilFlag29Value := ItemValue14;
  end;
end;
{ Call the terminal settings. }
procedure RunTermUtil6;
begin
  if (SwapBytesCount=0) then exit;
  if ((UtilNum10Value=0) and ((ConfFlag53Value=1) and (ClassifyUart(GetBaseAddr(SwapBytesPtr), 0)=4))) then
    SetFifoBuffering(GetBaseAddr(SwapBytesPtr), byte((UtilFlag34Value<>0)), 0);
  IrqPLong2View(SwapBytesValue);
end;
{ Report term util address. }
procedure ReportTermUtilAddress;
var Buf7: array[1..6] of byte;
  Idx12: integer absolute Buf7;
  Num19: word absolute Buf7;
  Val46: byte;
  Val47: byte;
  Total7: longint;
begin
  Total7 := ConfLong2Count;
  case ConfFlag57Value of
    79:
      Val47 := 1;
    69:
      Val47 := 2;
    77:
      Val47 := 3;
    83:
      Val47 := 4;
  else
    Val47 := 0;
  end;
  if (SwapBytesCount=0) then
  begin
    case ConfFlag53Value of
      0:
      begin
        SetApPort23;
        exit;
      end;
      1:
      begin
        ActivateApUart;
        Idx12 := UtilLongIndex;
      end;
      2:
      begin
        SetApInt143;
        Idx12 := UtilLongIndex;
      end;
      3:
      begin
        if (Total7>38400) then
          Total7 := 38400;
        SetApFossil10;
        Idx12 := (UtilLongIndex or UtilNum2Index);
      end;
      4:
      begin
        SetApDigi145;
        Idx12 := (UtilLongIndex or UtilNumIndex);
      end;
    end;
    Num19 := (word(Idx12) and 65503);
    if (UtilFlag15Buffer[MainFlag16Value].f=0) then
      Num19 := (word(Idx12) and 65519);
    Val46 := (ConfFlag54Value - 1);
    IrqPLongView(SwapBytesValue, Val46, Total7, Val47, ConfFlag55Value, ConfFlag56Value, UtilNum9Index, (FidoNum12Index +
  100), Idx12);
    if (DigiNum3Index=0) then
    begin
      RunApCom(DialNum3Index, SwapBytesIndex);
      if (UtilFlag31Value<>0) then
        SWFlowEnable(DialNum3Index, SwapBytesIndex, ((UtilNum9Word div 4) * 3), (UtilNum9Word div 4));
      RunApCom2(DialNum3Index, SwapBytesIndex);
      if (UtilFlag32Value<>0) then
        HWFlowEnable(DialNum3Index, SwapBytesIndex, ((UtilNum9Word div 10) * 9), (UtilNum9Word div 10), 10)
      else
      begin
        if (UtilFlag33Value<>0) then
          HWFlowEnable(DialNum3Index, SwapBytesIndex, ((UtilNum9Word div 10) * 9), (UtilNum9Word div 10), 5)
        else
        begin
          if ((UtilFlag32Value<>0) and (UtilFlag33Value<>0)) then
            HWFlowEnable(DialNum3Index, SwapBytesIndex, ((UtilNum9Word div 10) * 9), (UtilNum9Word div 10), 15);
        end;
      end;
      SetDTR(SwapBytesPtr, 1);
      SetRTS(SwapBytesPtr, 1);
      UtilLong11View(SwapBytesCount, 1, 1);
      if ((ConfFlag53Value=1) and (ClassifyUart(GetBaseAddr(SwapBytesPtr), 0)=4)) then
        SetFifoBuffering(GetBaseAddr(SwapBytesPtr), byte((UtilFlag34Value<>0)), UtilFlag34Value);
    end
    else
    begin
      if ((ConfFlag53Value=1) and (ClassifyUart(GetBaseAddr(SwapBytesPtr), 0)=0)) then
        ShowErrorMessage('No serial chip found at address: $'+HexWord(GetBaseAddr(SwapBytesPtr)), 1)
      else
        ShowErrorMessage('Could not open port '+HexWord(DigiNum3Index), 1);
      SetApPort23;
      SwapBytesCount := 0;
    end;
  end
  else
    UtilLong10View(SwapBytesCount, ConfLong2Count, Val47, ConfFlag55Value, ConfFlag56Value);
end;
{ Report term util. }
procedure ReportTermUtil(Arg: byte);
begin
  ProcessTermEmul2(DialFlag3Value, DialFlag2Value);
  IemsFlagValue := ConfFlag44Buffer[Arg].f;
  case IemsFlagValue of
    1:
    begin
      SetTermEmul10(1);
      UtilFlag3Value := 1;
    end;
    2:
    begin
      SetTermEmul10(1);
      UtilFlag3Value := 0;
    end;
    3:
    begin
      SetTermEmul10(1);
      UtilFlag5Value := 0;
    end;
    4:
    begin
      SetTermEmul10(0);
      UtilFlag3Value := 1;
    end;
    5:
    begin
      SetTermEmul10(0);
      UtilFlag3Value := 0;
    end;
    6:
    begin
      SetTermEmul10(0);
      UtilFlag5Value := 0;
    end;
    7:
    begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag3Value := 1;
    end;
    8:
    begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag3Value := 0;
    end;
    9:
      DispatchTermEmul3(4);
    10:
    begin
      SetTermEmul10(0);
      SetTermEmul9;
      UtilFlag3Value := 0;
    end;
    11:
      ShowErrorMessage('This emulation is not ready yet', 1);
    12:
      DispatchTermEmul3(0);
  end;
  SetTermEmul11(MainFlag8Value);
  UtilFlag4Value := UtilFlag21Buffer[Arg].f;
  UtilNum3Value := UtilFlag17Buffer[Arg].f;
  KeysFlag21Value := UtilFlag18Buffer[Arg].f;
  KeysFlag22Value := UtilFlag19Buffer[Arg].f;
  UtilFlag26Value := UtilFlag20Buffer[Arg].f;
  UtilFlag2Value := InfoFlag95Buffer[Arg].f;
  KeysFlag20Value := ConfFlag45Buffer[Arg].f;
  KeysFlag2Value := InfoBuf132Buffer[Arg].f;
end;
{ Locate the text in the string. }
function TermUtilFindText3(Arg6: string; var Arg): boolean;
var Val41: byte;
begin
  TermUtilFindText3 := false;
  for Val41 := 1 to 5 do
  begin
    if (pos(PString(@UserBuf38Buffer[Val41].f)^, Arg6)=1) then
    begin
      TermUtilFindText3 := true;
      byte(Arg) := Val41;
      exit;
    end;
  end;
end;
{ Fold the text to upper case. }
procedure FormatTermUtilHost(Arg: byte);
var Val36: byte;
  Val37: byte;
  Val35: byte;
begin
  {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
  inc(HostNum2Count, 1);
  if ((FileFlag15Value=0) or (UIFlag43Value=59)) then
    FileFlag15Value := 0
  else
  begin
    Val36 := 1;
    if (Arg<>0) then
    begin
      for Val35 := 8 to 13 do
      begin
        if (UpperString(StrUtilCopyText4(FileFlag15Text, Val35))='MO') then
          Val36 := 0;
      end;
    end;
    if (Val36<>0) then
    begin
      UtilBuf9View := '0';
      FileFlag16Text := UpperString(StrUtilCopyText4(FileFlag15Text, 1));
      if (FileFlag16Text='ZONE') then
      begin
        UtilBuf7View := StrUtilCopyText4(FileFlag15Text, 2);
        UtilBuf8View := '0';
        NodeBufView := '0';
        UtilBuf9View := '0';
        NodeNumValue := 0;
      end
      else
      begin
        if (FileFlag16Text='HOST') then
        begin
          UtilBuf9View := '0';
          Val35 := pos('UBOSS:', FileFlag15Text);
          if (Val35<>0) then
          begin
            inc(Val35, 6);
            Val37 := Val35;
            while ((Val37<=FileFlag15Value) and (FileFlag15Buffer[Val37]<>44)) do
              inc(Val37);
            TermUtilClearBuffer2(copy(FileFlag15Text, Val35, (Val37 - Val35)), FidoNum8Value);
            UtilBuf8View := LongStr(FidoNum9Word);
            NodeBufView := LongStr(FidoNum10Word);
            NodeNumValue := 1;
          end
          else
          begin
            UtilBuf8View := StrUtilCopyText4(FileFlag15Text, 2);
            NodeBufView := '0';
            NodeNumValue := 0;
          end;
        end
        else
        begin
          if (FileFlag16Text='REGION') then
          begin
            UtilBuf8View := StrUtilCopyText4(FileFlag15Text, 2);
            NodeBufView := '0';
            UtilBuf9View := '0';
            NodeNumValue := 0;
          end
          else
          begin
            if (FileFlag16Text='POINT') then
            begin
              UtilBuf9View := StrUtilCopyText4(FileFlag15Text, 2);
              NodeNumValue := 0;
            end
            else
            begin
              if (FileFlag16Text='BOSS') then
              begin
                TermUtilClearBuffer2(StrUtilCopyText4(FileFlag15Text, 2), FidoNum8Value);
                UtilBuf7View := LongStr(FidoNum8Word);
                UtilBuf8View := LongStr(FidoNum9Word);
                NodeBufView := LongStr(FidoNum10Word);
                UtilBuf9View := LongStr(FidoNum11Word);
                NodeNumValue := 1;
              end
              else
              begin
                if (NodeNumValue<>0) then
                  UtilBuf9View := StrUtilCopyText4(FileFlag15Text, 2)
                else
                  NodeBufView := StrUtilCopyText4(FileFlag15Text, 2);
              end;
            end;
          end;
        end;
      end;
    end
    else
    begin
      FileFlag15Value := 0;
      FileFlag16Value := 0;
    end;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil5: boolean;
begin
  GetTermUtil5 := true;
  if ((UtilBuf13Text<>'*') and (UtilBuf13Text<>UtilBuf9Text)) then
    GetTermUtil5 := false
  else
  begin
    if ((UtilBuf12Text<>'*') and (UtilBuf12Text<>NodeBufText)) then
      GetTermUtil5 := false
    else
    begin
      if ((UtilBuf11Text<>'*') and (UtilBuf11Text<>UtilBuf8Text)) then
        GetTermUtil5 := false
      else
      begin
        if ((UtilBuf10Text<>'*') and (UtilBuf10Text<>UtilBuf7Text)) then
        begin
          GetTermUtil5 := false;
          exit;
        end;
      end;
    end;
  end;
end;
{ Return the terminal settings. }
function GetTermUtil6(Arg: TByteArray8): boolean;
var Temp15: TDataView absolute Arg;
begin
  GetTermUtil6 := true;
  if ((Temp15.Idx2<>0) or ((Temp15.Idx3<>0) or (Temp15.Idx4<>0))) then
    GetTermUtil6 := false;
end;
{ Return the terminal settings. }
function GetTermUtil7(Arg6: string; Arg: TByteArray8): boolean;
var Idx13: integer;
  Idx14: integer;
  Idx15: integer;
  Idx16: integer;
  Val48: byte absolute Idx16;
  Temp15: TDataView absolute Arg;
begin
  GetTermUtil7 := false;
  TermUtilClearBuffer2(Arg6, Val48);
  if (((Temp15.Idx=Idx16) or (InfoFlag108Value<>0)) and ((Temp15.Idx2=Idx15) and ((Temp15.Idx3=Idx14) and (Temp15.Idx4=
  Idx13)))) then
    GetTermUtil7 := true;
end;
{ Start the directory search. }
function TermUtilFindFile2(Arg: byte): string;
var Temp34: TStr128;
  Temp35: string absolute Temp34;
  Temp36: TVariantFieldRec4;
  padL: array[1..4] of byte;
begin
  Temp34 := TrimChars(PString(@UserBuf37Buffer2[Arg].f)^, [32]);
  if ((pos('?', Temp35)<>0) or (pos('*', Temp35)<>0)) then
  begin
    findfirst(Temp35, 32, SearchRec(Temp36.Temp8));
    TermUtilFindFile2 := AddBackslash(DirectoryPart(Temp35))+Temp36.Temp9;
    HostNum2Count := 0;
    while (DosStatus=0) do
    begin
      if (Temp36.Total5>HostNum2Count) then
      begin
        val(copy(Temp36.Temp9, (Temp36.Val29 - 2), 255), PhonLong17Count, UtilNum8Index);
        if (UtilNum8Index=0) then
        begin
          TermUtilFindFile2 := AddBackslash(DirectoryPart(Temp35))+Temp36.Temp9;
          HostNum2Count := Temp36.Total5;
        end;
      end;
      findnext(SearchRec(Temp36.Temp8));
    end;
  end
  else
    TermUtilFindFile2 := Temp35;
end;
{ Locate the text in the string. }
function FormatTermUtil2(var Arg5: openstring; Arg: integer): boolean;
var Temp37: TStr50;
  Val49: byte absolute Temp37;
  Temp38: string absolute Temp37;
  Val50: byte;
  Val51: byte;
  Buf8: array[0..32759] of byte absolute Temp37;
  Num11: word absolute Arg;
begin
  FormatTermUtil2 := false;
  Temp37 := TrimRight(Arg5);
  UtilBuf10View := LongStr(Num11);
  UtilBuf11View := '0';
  UtilBuf12View := '0';
  UtilBuf13View := '0';
  NodeNumValue := 0;
  UtilBuf7View := UtilBuf10Text;
  UtilBuf8View := '0';
  NodeBufView := '0';
  UtilBuf9View := '0';
  InfoFlag169Value := 1;
  for Val50 := 1 to Val49 do
  begin
    if (not (Buf8[Val50] in [42, 46..58])) then
      InfoFlag169Value := 0;
  end;
  if (InfoFlag169Value<>0) then
  begin
    Val50 := pos(':', Temp38);
    if (Val50>pos('/', Temp38)) then
      InfoFlag169Value := 0
    else
    begin
      if (Val50<>0) then
        UtilBuf10View := copy(Temp38, 1, (Val50 - 1));
      delete(Temp38, 1, Val50);
      Val50 := pos('/', Temp38);
      if (Val50<>0) then
        UtilBuf11View := copy(Temp38, 1, (Val50 - 1))
      else
        UtilBuf11View := LongStr(ImpoFlag3Buffer2[ConfFlag47Value].f);
      if (UtilBuf11Value=0) then
        UtilBuf11View := '*';
      delete(Temp38, 1, Val50);
      Val51 := pos('.', Temp38);
      if (Val51=0) then
        UtilBuf12View := Temp38
      else
      begin
        if (Val50=0) then
          UtilBuf12View := LongStr(KeysFlag12Buffer2[ConfFlag47Value].f)
        else
          UtilBuf12View := copy(Temp38, 1, (Val51 - 1));
        UtilBuf13View := copy(Temp38, (Val51 + 1), 255);
      end;
      if (UtilBuf12Value=0) then
        UtilBuf12View := '*';
      Arg5 := UtilBuf10Text+':'+UtilBuf11Text+'/'+UtilBuf12Text;
      if (UtilBuf13Text<>'0') then
        Arg5 := Arg5+'.'+UtilBuf13Text;
      FormatTermUtil2 := true;
    end;
  end;
  if (InfoFlag169Value=0) then
    Arg5 := ReplaceChars(Arg5, [32], 95);
end;
{ Format term util. }
function FormatTermUtil3(Arg: TByteArray8): string;
var Temp39: TStr6;
  Val52: byte absolute Temp39;
  Temp40: string absolute Temp39;
  Temp15: TDataView absolute Arg;
begin
  if (Temp15.Idx4=0) then
    Val52 := 0
  else
    Temp39 := '.'+LongStr(Temp15.Num10);
  FormatTermUtil3 := LongStr(Temp15.Num7)+':'+LongStr(Temp15.Num8)+'/'+LongStr(Temp15.Num9)+Temp40;
end;
{ Initialise the work area. }
procedure TermUtilClearBuffer2(Arg6: TStr20; var Arg);
var Val53: byte;
  ParamView: TDataView absolute Arg6;
begin
  if (pos('@', Arg6)<>0) then
    delete(Arg6, pos('@', Arg6), 255);
  if (ParamView.Val2=0) then
    ParamView.Temp2 := '0:0/0'
  else
    ParamView.Temp2 := TrimChars(Arg6, (AllCharsView-[46..58]));
  fillchar(Arg, 8, 0);
  Val53 := pos(':', Arg6);
  if (Val53<>0) then
  begin
    integer(Arg) := StrUtilParseNumber(copy(Arg6, 1, (Val53 - 1)));
    delete(Arg6, 1, Val53);
  end
  else
    integer(Arg) := InfoNum17Index;
  if (word(Arg)>4096) then
    integer(Arg) := 4096;
  Val53 := pos('/', Arg6);
  if (Val53<>0) then
  begin
    TDataView(Arg).Idx2 := StrUtilParseNumber(copy(Arg6, 1, (Val53 - 1)));
    delete(Arg6, 1, Val53);
  end
  else
    TDataView(Arg).Idx2 := InfoNum18Index;
  Val53 := pos('.', Arg6);
  if (Val53=0) then
    TDataView(Arg).Idx3 := StrUtilParseNumber(Arg6)
  else
  begin
    TDataView(Arg).Idx3 := StrUtilParseNumber(copy(Arg6, 1, (Val53 - 1)));
    delete(Arg6, 1, Val53);
    TDataView(Arg).Idx4 := StrUtilParseNumber(Arg6);
  end;
end;
{ Call the terminal settings. }
procedure RunTermUtil7;
begin
  if ((SetuNum5Word>0) and (SetuNum5Word<ElapsedSecs(6))) then
    RunTermUI7;
end;
{ Confirm Are you sure you want to Terminate. }
procedure ConfirmTermUtil;
begin
  LastKeyWord := 65535;
  if (InfoFlag39Value<>0) then
  begin
    if (ConfirmChoice('Are you sure you want to Terminate', 0, 1)<>0) then
      LastKeyWord := 65535
    else
      LastKeyIndex := 0;
  end;
end;
{ Fold the text to upper case. }
function UpperTermUtil: boolean;
begin
  FileFlag15Value := 0;
  ConfNum7Index := pos(TermUtilFindText(ModeBuf23Text), StarFlag6Text);
  if (ConfNum7Index=0) then
  begin
    ConfNum7Index := pos('RING ', UpperString(StarFlag6Text));
    if (ConfNum7Index<>0) then
    begin
      FileFlag15Text := copy(StarFlag6Text, (ConfNum7Index + 5), 255);
      ConfNum8Index := pos(#13, FileFlag15Text);
      if ((ConfNum8Index=0) or (not (UIFlag43Value in [48..57]))) then
        ConfNum7Index := 0
      else
        FileFlag15Text := copy(FileFlag15Text, 1, (ConfNum8Index - 1));
    end;
  end;
  UpperTermUtil := (ConfNum7Index<>0);
end;
{ Mark the start of the interval. }
function TimeTermUtil3(var Arg6; var Arg): boolean;
begin
  TimeTermUtil3 := false;
  StartClock(6);
  while ((UILong2View(SwapBytesCount)<>0) and (ElapsedSecs(6)<1)) do
  begin
    MoveCursor(byte(Arg6), byte(Arg));
    if (KeyReady=0) then
      StartClock(6);
    if TermUtilCopyData(RegFFlag2Value) then
    begin
      {$I+}write(RegFFlag2Ch); {$I-}
    end;
    byte(Arg6) := CursorCol;
    byte(Arg) := CursorRow;
  end;
  RunTermUtil5(StarFlag16Value, StarFlag17Value);
end;
begin
  SetTermUtil5;
  EmulLong3Ptr := @RunTermUtil4;
  DialNum4Index := 0;
  DialFlag8Value := 0;
  MainNumValue := 0;
  UtilBuf6Value := 0;
  UtilNum4Value := 0;
  UtilBuf4Value := 0;
  for ConfNum7Index := 0 to 255 do
    UIBuf5Buffer[ConfNum7Index] := ConfNum7Value;
  UIBuf6View := UIBuf5View;
  UIBuf4Value := 0;
  UIBuf13Value := 0;
  TermUtilClearBuffer;
  UIFlag18Value := 0;
end.
