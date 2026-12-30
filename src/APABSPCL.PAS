{ Common file transfer state and callbacks. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApAbsPcl;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ApAbsPclSetStatus(var Arg; Arg2: longint; Arg3: integer);
procedure FreeApAbsPcl(var Arg3);
procedure SetShowStatusProc(Arg4: pointer; Arg3: pointer);
procedure SetNextFileFunc(Arg4: pointer; Arg3: pointer);
procedure SetFileMask(Arg4: pointer; Arg3: TStr79);
procedure SetFileList(Arg4: pointer; Arg3: longint);
procedure ApAbsPclSetStatus2(Arg: pointer; var Arg2; Arg3: integer);
procedure FreeApAbsPcl2(Arg: longint; Arg2: longint; Arg3: integer);
procedure ApAbsPclSetStatus3(Arg5: pointer; Arg4: pointer; Arg3: TStr79);
procedure SetDestinationDirectory(Arg4: pointer; Arg3: TStr67);
procedure SetApAbsPcl(Arg4: pointer; Arg3: TStr79);
procedure SetLogFileProc(Arg4: pointer; Arg3: pointer);
procedure SetAcceptFileFunc(Arg4: pointer; Arg3: pointer);
procedure SetBackgroundProc(Arg4: pointer; Arg3: pointer);
procedure SetHandshakeWait(Arg4: pointer; Arg2: integer; Arg3: integer);
procedure SetApAbsPcl2(Arg2: pointer; Arg3: byte);
procedure SetApAbsPcl3(Arg4: pointer; Arg3: longint);
function GetFilename(Arg3: pointer): TStr79;
function GetPathname(Arg3: pointer): TStr79;
function GetFileSize(Arg3: pointer): longint;
function GetBytesRemaining(Arg3: pointer): longint;
function GetApAbsPcl(Arg3: pointer): longint;
function GetElapsedTics(Arg3: pointer): longint;
function GetTotalErrors(Arg3: pointer): word;
function GetProtocol(Arg3: pointer): byte;
function GetBlockSize(Arg3: pointer): integer;
function GetBlockNum(Arg3: pointer): word;
function SupportsBatch(Arg3: pointer): byte;
function GetCheckType(Arg3: pointer): byte;
function GetInitialFilePos(Arg3: pointer): longint;
function EstimateTransferSecs(Arg4: pointer; Arg3: longint): longint;
procedure ShowFirstStatus(Arg3: pointer);
procedure ShowLastStatus(Arg3: pointer);
procedure ResetStatus(Arg3: pointer);
function ApAbsPclStartTimer(Arg4: pointer; Arg2: integer; Arg3: integer): boolean;
function ApAbsPclReadBlock(Arg5: pointer; Arg4: TStr79; Arg3: longint): longint;
procedure RunApAbsPcl(Arg: integer; Arg4: integer; Arg2: integer; Arg3: integer);
procedure RunApAbsPcl2(Arg4: integer; Arg2: integer; Arg3: integer);
function GetApAbsPcl2(Arg2: integer; Arg3: integer): boolean;
procedure RunApAbsPcl3(Arg2: integer; Arg3: integer);
function ApAbsPclFindFile(var Arg4; var Arg3): boolean;
function ApAbsPclSetStatus4(Arg4: pointer; var Arg3): boolean;
procedure ApAbsPclAssignFile(Arg3: pointer);
procedure FreeApAbsPcl3(Arg3: pointer);
function ApAbsPclReadBlock2(var Arg5; var Arg4; var Arg3): boolean;
procedure ApAbsPclAssignFile3(Arg3: pointer);
function ApAbsPclAssignFile2(var Arg3): boolean;
procedure ApAbsPclWriteBlock(Arg3: pointer);
function RunApAbsPcl4(Arg: pointer; var Arg2; Arg3: integer): boolean;
procedure SetApAbsPcl4(Arg4: pointer; Arg2: byte; Arg3: byte);
function TrimZeros(Arg3: string): string;
function OctalStr(Arg3: longint): string;
function OctalStr2Long(Arg3: string): longint;
function ApAbsPclUnpackDate(Arg3: longint): longint;
function ApAbsPclPackDate(Arg2: integer; Arg3: integer): longint;
function CurrentTimeStamp: longint;
implementation
uses PhoneBk, ApCom, ApTimer, DateCalc, HeapUtil, StrCase;
type
  NlbbQ=procedure(Arg6: longint; Arg7: byte; Arg8: byte);
  NliQ=procedure(Arg6: longint; Arg7: integer);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Buf2: array[0..254] of byte);
    1: (Val2: byte);
    2: (Buf3: array[1..65000] of byte);
    3: (Buf4: array[0..254] of char);
    4: (Total: longint);
    5: (Filler: array[1..1] of byte; Val3: byte);
    6: (Filler2: array[1..2] of byte; Idx: integer);
    7: (Filler3: array[1..4] of byte; Val4: byte);
    8: (Filler4: array[1..5] of byte; Total2: longint);
    9: (Filler5: array[1..13] of byte; Total3: longint);
    10: (Filler6: array[1..17] of byte; Val5: byte);
    11: (Filler7: array[1..22] of byte; Total4: longint);
    12: (Filler8: array[1..22] of byte; Val6: byte);
    13: (Filler9: array[1..29] of byte; Idx2: integer);
    14: (Filler10: array[1..29] of byte; Num7: word);
    15: (Filler11: array[1..38] of byte; Total5: longint);
    16: (Filler12: array[1..42] of byte; Temp: TStr79);
    17: (Filler13: array[1..42] of byte; Temp2: string);
    18: (Filler14: array[1..103] of byte; Val7: byte);
    19: (Filler15: array[1..104] of byte; Val8: byte);
    20: (Filler16: array[1..122] of byte; Total6: longint);
    21: (Filler17: array[1..169] of byte; Temp3: TStr79);
    22: (Filler18: array[1..250] of byte; Total7: longint);
    23: (Filler19: array[1..256] of byte; Idx3: integer);
    24: (Filler20: array[1..258] of byte; Temp4: TStr67);
    25: (Filler21: array[1..258] of byte; Temp5: string);
    26: (Filler22: array[1..326] of byte; Total8: longint);
    27: (Filler23: array[1..330] of byte; Total9: longint);
    28: (Filler24: array[1..334] of byte; Total10: longint);
    29: (Filler25: array[1..348] of byte; Num8: word);
    30: (Filler26: array[1..358] of byte; Total11: longint);
    31: (Filler27: array[1..364] of byte; Idx4: integer);
    32: (Filler28: array[1..558] of byte; Val9: byte) end;
  TVariantFieldRec=record case word of 0: (ItemCount: longint);
    1: (ItemPtr: pointer);
    2: (Filler29: array[1..5] of byte; ItemCount2: longint);
    3: (Filler30: array[1..9] of byte; ItemCount3: longint);
    4: (Filler31: array[1..13] of byte; ItemPtr2: pointer);
    5: (Filler32: array[1..17] of byte; ItemValue: byte);
    6: (Filler33: array[1..22] of byte; ItemValue2: byte);
    7: (Filler34: array[1..23] of byte; ItemCount4: longint);
    8: (Filler35: array[1..29] of byte; ItemIndex: integer);
    9: (Filler36: array[1..33] of byte; ItemIndex2: integer);
    10: (Filler37: array[1..35] of byte; ItemIndex3: integer);
    11: (Filler38: array[1..38] of byte; ItemCount5: longint);
    12: (Filler39: array[1..42] of byte; ItemValue3: byte);
    13: (Filler40: array[1..122] of byte; ItemPtr3: pointer);
    14: (Filler41: array[1..169] of byte; ItemValue4: byte);
    15: (Filler42: array[1..258] of byte; ItemValue5: byte);
    16: (Filler43: array[1..326] of byte; ItemPtr4: pointer);
    17: (Filler44: array[1..330] of byte; ItemPtr5: pointer);
    18: (Filler45: array[1..334] of byte; ItemPtr6: pointer);
    19: (Filler46: array[1..338] of byte; ItemCount6: longint);
    20: (Filler47: array[1..342] of byte; ItemCount7: longint);
    21: (Filler48: array[1..358] of byte; ItemCount8: longint);
    22: (Filler49: array[1..362] of byte; ItemValue6: byte);
    23: (Filler50: array[1..363] of byte; ItemValue7: byte);
    24: (Filler51: array[1..364] of byte; ItemIndex4: integer);
    25: (Filler52: array[1..366] of byte; ItemIndex5: integer);
    26: (Filler53: array[1..368] of byte; ItemIndex6: integer);
    27: (Filler54: array[1..379] of byte; ItemIndex7: integer);
    28: (Filler55: array[1..381] of byte; ItemPtr7: pointer);
    29: (Filler56: array[1..385] of byte; ItemPtr8: pointer);
    30: (Filler57: array[1..389] of byte; ItemPtr9: pointer);
    31: (Filler58: array[1..393] of byte; ItemPtr10: pointer);
    32: (Filler59: array[1..397] of byte; ItemPtr11: pointer);
    33: (Filler60: array[1..401] of byte; ItemPtr12: pointer);
    34: (Filler61: array[1..558] of byte; ItemValue8: byte);
    35: (Filler62: array[1..559] of byte; ItemValue9: byte) end;
  TVariantFieldRec2=record case word of 0: (Filler63: array[1..5] of byte; ItemCount9: longint);
    1: (Filler64: array[1..31] of byte; ItemIndex8: integer);
    2: (Filler65: array[1..338] of byte; ItemCount10: longint);
    3: (Filler66: array[1..342] of byte; ItemCount11: longint);
    4: (Filler67: array[1..346] of byte; ItemIndex9: integer);
    5: (Filler68: array[1..348] of byte; ItemIndex10: integer);
    6: (Filler69: array[1..358] of byte; ItemCount12: longint);
    7: (Filler70: array[1..362] of byte; ItemValue10: byte) end;
  TVariantFieldRec3=record case word of 0: (ItemIndex11: integer);
    1: (ItemPtr13: pointer);
    2: (Filler71: array[1..2] of byte; ItemIndex12: integer) end;
  TVariantFieldRec4=record case word of 0: (ItemCount13: longint);
    1: (Filler72: array[1..126] of byte; ItemField: TByteArray43);
    2: (Filler73: array[1..156] of byte; ItemText: string);
    3: (Filler74: array[1..169] of byte; ItemValue11: byte);
    4: (Filler75: array[1..169] of byte; ItemText2: string);
    5: (Filler76: array[1..249] of byte; ItemValue12: byte) end;
  TVariantFieldRec5=record case word of 0: (ItemCount14: longint);
    1: (Filler77: array[1..250] of byte; ItemPtr14: pointer);
    2: (Filler78: array[1..254] of byte; ItemIndex13: integer);
    3: (Filler79: array[1..254] of byte; ItemWord: word) end;
  TVariantFieldRec6=record case word of 0: (ItemCount15: longint);
    1: (Filler80: array[1..5] of byte; ItemCount16: longint);
    2: (Filler81: array[1..9] of byte; ItemCount17: longint);
    3: (Filler82: array[1..42] of byte; ItemText3: string);
    4: (Filler83: array[1..42] of byte; ItemValue13: byte);
    5: (Filler84: array[1..338] of byte; ItemCount18: longint);
    6: (Filler85: array[1..405] of byte; ItemField2: file);
    7: (Filler86: array[1..533] of byte; ItemValue14: byte);
    8: (Filler87: array[1..537] of byte; ItemCount19: longint);
    9: (Filler88: array[1..541] of byte; ItemCount20: longint);
    10: (Filler89: array[1..545] of byte; ItemCount21: longint);
    11: (Filler90: array[1..557] of byte; ItemValue15: byte);
    12: (Filler91: array[1..559] of byte; ItemValue16: byte) end;
  TVariantFieldRec7=record case word of 0: (Filler92: array[1..405] of byte; ItemField3: file);
    1: (Filler93: array[1..533] of byte; ItemValue17: byte);
    2: (Filler94: array[1..559] of byte; ItemValue18: byte) end;
  TVariantFieldRec8=record case word of 0: (ItemCount22: longint);
    1: (Filler95: array[1..405] of byte; ItemField4: file);
    2: (Filler96: array[1..533] of byte; ItemPtr15: pointer);
    3: (Filler97: array[1..537] of byte; ItemCount23: longint);
    4: (Filler98: array[1..541] of byte; ItemCount24: longint);
    5: (Filler99: array[1..545] of byte; ItemCount25: longint);
    6: (Filler100: array[1..549] of byte; ItemCount26: longint);
    7: (Filler101: array[1..553] of byte; ItemCount27: longint);
    8: (Filler102: array[1..553] of byte; ItemIndex14: integer);
    9: (Filler103: array[1..557] of byte; ItemValue19: byte) end;
  TVariantFieldRec9=record case word of 0: (ItemCount28: longint);
    1: (Filler104: array[1..42] of byte; ItemText4: string);
    2: (Filler105: array[1..42] of byte; ItemField5: TStr79);
    3: (Filler106: array[1..405] of byte; ItemField6: file);
    4: (Filler107: array[1..533] of byte; ItemValue20: byte);
    5: (Filler108: array[1..537] of byte; ItemCount29: longint);
    6: (Filler109: array[1..541] of byte; ItemCount30: longint);
    7: (Filler110: array[1..545] of byte; ItemCount31: longint);
    8: (Filler111: array[1..558] of byte; ItemValue21: byte);
    9: (Filler112: array[1..559] of byte; ItemValue22: byte) end;
  TVariantFieldRec10=record case word of 0: (ItemCount32: longint);
    1: (Filler113: array[1..405] of byte; ItemField7: file);
    2: (Filler114: array[1..533] of byte; ItemPtr16: pointer);
    3: (Filler115: array[1..533] of byte; ItemValue23: byte);
    4: (Filler116: array[1..537] of byte; ItemCount33: longint);
    5: (Filler117: array[1..549] of byte; ItemCount34: longint);
    6: (Filler118: array[1..559] of byte; ItemValue24: byte) end;
  TVariantFieldRec11=record case word of 0: (ItemPtr17: pointer);
    1: (Filler119: array[1..33] of byte; ItemIndex15: integer);
    2: (Filler120: array[1..405] of byte; ItemField8: file);
    3: (Filler121: array[1..533] of byte; ItemPtr18: pointer) end;
  TVariantFieldRec12=record case word of 0: (ItemCount35: longint);
    1: (Filler122: array[1..256] of byte; ItemWord2: word) end;
  TVariantFieldRec13=record case word of 0: (ItemCount36: longint);
    1: (Filler123: array[1..405] of byte; ItemField9: file);
    2: (Filler124: array[1..533] of byte; ItemPtr19: pointer);
    3: (Filler125: array[1..537] of byte; ItemCount37: longint);
    4: (Filler126: array[1..541] of byte; ItemCount38: longint);
    5: (Filler127: array[1..545] of byte; ItemCount39: longint);
    6: (Filler128: array[1..549] of byte; ItemCount40: longint);
    7: (Filler129: array[1..559] of byte; ItemValue25: byte) end;
  TVariantFieldRec14=record case word of 0: (Filler130: array[1..13] of byte; ItemField10: NlbbQ) end;
  TVariantFieldRec15=record case word of 0: (Temp6: TStr8);
    1: (Temp7: TStr8);
    2: (Buf5: array[1..9] of byte);
    3: (Filler131: array[1..1] of byte; Val10: byte) end;
  TVariantFieldRec16=record case word of 0: (Temp8: TByteArray12);
    1: (Idx5: integer);
    2: (Buf6: array[1..12] of byte);
    3: (Filler132: array[1..2] of byte; Idx6: integer);
    4: (Filler133: array[1..4] of byte; Idx7: integer);
    5: (Filler134: array[1..6] of byte; Val11: byte);
    6: (Filler135: array[1..8] of byte; Val12: byte);
    7: (Filler136: array[1..10] of byte; Val13: byte) end;
  TVariantFieldRec17=record case word of 0: (Total12: longint);
    1: (Val14: byte);
    2: (Temp9: TByteArray8);
    3: (Buf7: array[1..8] of byte);
    4: (Filler137: array[1..4] of byte; Total13: longint) end;
  TVariantFieldRec18=record case word of 0: (Val15: byte);
    1: (Temp8: TByteArray12);
    2: (Buf8: array[1..12] of byte);
    3: (Filler138: array[1..2] of byte; Val16: byte);
    4: (Filler139: array[1..4] of byte; Val17: byte);
    5: (Filler140: array[1..6] of byte; Idx8: integer);
    6: (Filler141: array[1..8] of byte; Idx9: integer);
    7: (Filler142: array[1..10] of byte; Idx10: integer) end;
  TVariantFieldRec19=record case word of 0: (Num9: word);
    1: (Temp10: TByteArray12);
    2: (Buf9: array[1..12] of byte);
    3: (Filler143: array[1..2] of byte; Num10: word);
    4: (Filler144: array[1..4] of byte; Num11: word);
    5: (Filler145: array[1..6] of byte; Num12: word);
    6: (Filler146: array[1..8] of byte; Num13: word);
    7: (Filler147: array[1..10] of byte; Num14: word) end;
  TVariantFieldRec20=record case word of 0: (Filler148: array[1..23] of byte; ItemIndex16: integer);
    1: (Filler149: array[1..25] of byte; ItemIndex17: integer) end;
  TVariantFieldRec21=record case word of 0: (Filler150: array[1..42] of byte; ItemText5: string) end;
  TVariantFieldRec22=record case word of 0: (Filler151: array[1..5] of byte; ItemCount41: longint) end;
  TVariantFieldRec23=record case word of 0: (Filler152: array[1..29] of byte; ItemWord3: word);
    1: (Filler153: array[1..342] of byte; ItemCount42: longint);
    2: (Filler154: array[1..366] of byte; ItemIndex18: integer) end;
  TVariantFieldRec24=record case word of 0: (Filler155: array[1..29] of byte; ItemWord4: word);
    1: (Filler156: array[1..364] of byte; ItemWord5: word);
    2: (Filler157: array[1..366] of byte; ItemWord6: word);
    3: (Filler158: array[1..368] of byte; ItemWord7: word) end;
  TVariantFieldRec25=record case word of 0: (Filler159: array[1..362] of byte; ItemValue26: byte) end;
  TVariantFieldRec26=record case word of 0: (Filler160: array[1..362] of byte; ItemValue27: byte) end;
  POctet=^byte;
  YL=^longint;
  YP=^pointer;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec3;
  PVariant4=^TVariantFieldRec4;
  PVariant5=^TVariantFieldRec5;
  PVariant6=^TVariantFieldRec6;
  PVariant7=^TVariantFieldRec7;
  PVariant8=^TVariantFieldRec8;
  PVariant9=^TVariantFieldRec9;
  PVariant10=^TVariantFieldRec10;
  PVariant11=^TVariantFieldRec11;
  PVariant12=^TVariantFieldRec12;
  PVariant13=^TVariantFieldRec13;
  PVariant14=^TVariantFieldRec14;
  PVariant15=^TVariantFieldRec20;
  PVariant16=^TVariantFieldRec21;
  PVariant17=^TVariantFieldRec22;
  PVariant18=^TVariantFieldRec23;
  PVariant19=^TVariantFieldRec24;
  PVariant20=^TVariantFieldRec25;
  PVariant21=^TVariantFieldRec26;
var
  DigiLong3View: NliQ absolute DigiLong3;
  OctalDigitsBuffer: array[0..65519] of char absolute OctalDigits;
  OctalWeightsBuffer: array[0..16379] of longint absolute OctalWeights;
  AbsPFlagValue: byte absolute AbsPFlag;
  AbsPFlag2Value: byte absolute AbsPFlag2;
  AbsPLong2Value: byte absolute AbsPLong2;
  AbsPNumView: TSB absolute AbsPNum;
  DigiNum3Index: integer absolute DigiNum3;
  DosStatus: integer absolute DosError;                           { DOS result code }
  AbsPLong2Count: longint absolute AbsPLong2;
  AbsPLong3Count: longint absolute AbsPLong3;
  StarNum5Word: word absolute StarNum5;
  AbsPLong2View: TByteArray8 absolute AbsPLong2;
{$F+}
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Include one character in the running CRC. }
function UpdateCrc32(b: byte; c: longint): longint;
inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>StarNum5Word/$8B/$07/
$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/$81/$E2/$FF/$00/
$59/$31/$D8/$89/$CB/$31/$DA);
{ Install the service routine. }
procedure ApAbsPclSetStatus(var Arg; Arg2: longint; Arg3: integer);
begin
  DigiNum3Index := 0;
  if (not TryGetMem(Arg, 560)) then
    DigiLong3View(Arg2, 8)
  else
  begin
    with PVariant(pointer(Arg))^ do
    begin
      ItemCount := Arg2;
      ItemPtr2 := @RunApAbsPcl;
      ItemCount4 := 655542;
      ItemIndex := 128;
      ItemValue3 := 0;
      ItemCount2 := 0;
      ItemCount3 := 0;
      ItemCount8 := 0;
      ItemCount6 := 0;
      ItemCount7 := 0;
      ItemValue6 := 0;
      ItemValue7 := 1;
      ItemValue := 0;
      ItemValue8 := 0;
      ItemValue9 := 0;
      ItemPtr3 := @ApAbsPclFindFile;
      ItemValue4 := 0;
      ItemIndex2 := Arg3;
      ItemPtr4 := @RunApAbsPcl2;
      ItemPtr5 := @GetApAbsPcl2;
      ItemPtr6 := @RunApAbsPcl3;
      ItemValue5 := 0;
      ItemValue2 := 0;
      ItemIndex4 := (PDataView(ItemPtr)^.Total4 div 10);
      ItemIndex7 := 91;
      ItemIndex5 := 0;
      ItemIndex6 := 0;
      ItemCount5 := 0;
      ItemIndex3 := 1092;
      ItemPtr7 := @ApAbsPclAssignFile;
      ItemPtr8 := @ApAbsPclReadBlock2;
      ItemPtr9 := @FreeApAbsPcl3;
      ItemPtr10 := @ApAbsPclAssignFile3;
      ItemPtr11 := @RunApAbsPcl4;
      ItemPtr12 := @ApAbsPclWriteBlock;
    end;
  end;
end;
{ Free ap abs pcl. }
procedure FreeApAbsPcl(var Arg3);
begin
  ReleaseMem(Arg3, 560);
end;
{ Set show status proc. }
procedure SetShowStatusProc(Arg4: pointer; Arg3: pointer);
var Total14: longint absolute Arg3;
begin
  PDataView(YP(Arg4)^)^.Total3 := Total14;
end;
{ Set next file func. }
procedure SetNextFileFunc(Arg4: pointer; Arg3: pointer);
var Total14: longint absolute Arg3;
begin
  PDataView(YP(Arg4)^)^.Total6 := Total14;
end;
{ Set file mask. }
procedure SetFileMask(Arg4: pointer; Arg3: TStr79);
begin
  PDataView(YP(Arg4)^)^.Temp3 := Arg3;
end;
{ Set file list. }
procedure SetFileList(Arg4: pointer; Arg3: longint);
begin
  PDataView(YP(Arg4)^)^.Total7 := Arg3;
end;
{ Initialise the work area. }
procedure ApAbsPclSetStatus2(Arg: pointer; var Arg2; Arg3: integer);
begin
  DigiNum3Index := 0;
  if TryGetMem(Arg2, Arg3) then
  begin
    fillchar(POctet(pointer(Arg2))^, Arg3, 0);
    PDataView(YP(Arg)^)^.Idx3 := Arg3;
  end
  else
    DigiLong3View(YL(YP(Arg)^)^, 8);
end;
{ Free ap abs pcl. }
procedure FreeApAbsPcl2(Arg: longint; Arg2: longint; Arg3: integer);
var Val18: byte absolute Arg2;
begin
  ReleaseMem(Val18, Arg3);
end;
{ Copy the data to the destination. }
procedure ApAbsPclSetStatus3(Arg5: pointer; Arg4: pointer; Arg3: TStr79);
var Num15: word;
  Idx11: integer absolute Num15;
  Temp11: TDataView absolute Arg3;
begin
  DigiNum3Index := 0;
  with PVariant12(YP(Arg5)^)^ do
  begin
    for Num15 := 0 to (ItemWord2 - 1) do
    begin
      if (PDataView(Arg4)^.Buf2[Idx11]=0) then
      begin
        if (ItemWord2<=((longint(Num15) + Temp11.Val2) + 1)) then
        begin
          DigiLong3View(ItemCount35, 10008);
          exit;
        end
        else
        begin
          if (Idx11<>0) then
          begin
            PDataView(Arg4)^.Buf2[Idx11] := 59;
            inc(Idx11);
          end;
          move(Temp11.Val3, PDataView(Arg4)^.Buf2[Idx11], Temp11.Val2);
          PDataView(Arg4)^.Buf2[(Temp11.Val2 + Idx11)] := 0;
          exit;
        end;
      end;
    end;
  end;
  DigiLong3View(YL(YP(Arg5)^)^, 8909);
end;
{ Set destination directory. }
procedure SetDestinationDirectory(Arg4: pointer; Arg3: TStr67);
begin
  PDataView(YP(Arg4)^)^.Temp4 := UpperText(Arg3);
end;
{ Set the transfer control record. }
procedure SetApAbsPcl(Arg4: pointer; Arg3: TStr79);
begin
  PDataView(YP(Arg4)^)^.Temp := GetStrCase(PDataView(YP(Arg4)^)^.Temp5)+Arg3;
end;
{ Set log file proc. }
procedure SetLogFileProc(Arg4: pointer; Arg3: pointer);
var Total14: longint absolute Arg3;
begin
  PDataView(YP(Arg4)^)^.Total8 := Total14;
end;
{ Set accept file func. }
procedure SetAcceptFileFunc(Arg4: pointer; Arg3: pointer);
var Total14: longint absolute Arg3;
begin
  PDataView(YP(Arg4)^)^.Total9 := Total14;
end;
{ Set background proc. }
procedure SetBackgroundProc(Arg4: pointer; Arg3: pointer);
var Total14: longint absolute Arg3;
begin
  PDataView(YP(Arg4)^)^.Total10 := Total14;
end;
{ Set handshake wait. }
procedure SetHandshakeWait(Arg4: pointer; Arg2: integer; Arg3: integer);
begin
  with PVariant15(YP(Arg4)^)^ do
  begin
    if (Arg2<>0) then
      ItemIndex16 := Arg2;
    if (Arg3<>0) then
      ItemIndex17 := Arg3;
  end;
end;
{ Set the transfer control record. }
procedure SetApAbsPcl2(Arg2: pointer; Arg3: byte);
begin
  PDataView(YP(Arg2)^)^.Val9 := Arg3;
end;
{ Set the transfer control record. }
procedure SetApAbsPcl3(Arg4: pointer; Arg3: longint);
begin
  PDataView(YP(Arg4)^)^.Idx4 := (Arg3 div 10);
end;
{ Get filename. }
function GetFilename(Arg3: pointer): TStr79;
begin
  with PVariant16(YP(Arg3)^)^ do
    GetFilename := StrCaseCopyText3(ItemText5);
end;
{ Get pathname. }
function GetPathname(Arg3: pointer): TStr79;
var padL: array[1..4] of byte;
begin
  GetPathname := PDataView(YP(Arg3)^)^.Temp2;
end;
{ Get file size. }
function GetFileSize(Arg3: pointer): longint;
var padL: array[1..4] of byte;
begin
  GetFileSize := PDataView(YP(Arg3)^)^.Total2;
end;
{ Get bytes remaining. }
function GetBytesRemaining(Arg3: pointer): longint;
var Total15: longint;
begin
  with PVariant17(YP(Arg3)^)^ do
    Total15 := (ItemCount41 - GetApAbsPcl(Arg3));
  if (Total15<0) then
    Total15 := 0;
  GetBytesRemaining := Total15;
end;
{ Return the transfer control record. }
function GetApAbsPcl(Arg3: pointer): longint;
var Num16: word;
  Num17: word;
  Total16: longint;
begin
  with PVariant18(YP(Arg3)^)^ do
  begin
    Num17 := OutBuffUsed(YL(YP(Arg3)^)^);
    if (Num17>=ItemWord3) then
    begin
      Num16 := ((Num17 div ItemWord3) * word(ItemIndex18));
      Total16 := (ItemCount42 - (Num17 - Num16));
      if (Total16>0) then
        GetApAbsPcl := Total16
      else
        GetApAbsPcl := 0;
    end
    else
      GetApAbsPcl := ItemCount42;
  end;
end;
{ Get elapsed tics. }
function GetElapsedTics(Arg3: pointer): longint;
var padL: array[1..4] of byte;
begin
  GetElapsedTics := PDataView(YP(Arg3)^)^.Total11;
end;
{ Get total errors. }
function GetTotalErrors(Arg3: pointer): word;
var padL: array[1..4] of byte;
begin
  GetTotalErrors := PDataView(YP(Arg3)^)^.Num8;
end;
{ Get protocol. }
function GetProtocol(Arg3: pointer): byte;
var padL: array[1..4] of byte;
begin
  GetProtocol := PDataView(YP(Arg3)^)^.Val4;
end;
{ Get block size. }
function GetBlockSize(Arg3: pointer): integer;
var padL: array[1..4] of byte;
begin
  GetBlockSize := PDataView(YP(Arg3)^)^.Idx2;
end;
{ Get block num. }
function GetBlockNum(Arg3: pointer): word;
var padL: array[1..4] of byte;
begin
  GetBlockNum := (GetApAbsPcl(Arg3) div PDataView(YP(Arg3)^)^.Num7);
end;
{ Supports batch. }
function SupportsBatch(Arg3: pointer): byte;
var padL: array[1..4] of byte;
begin
  SupportsBatch := PDataView(YP(Arg3)^)^.Val5;
end;
{ Get check type. }
function GetCheckType(Arg3: pointer): byte;
var padL: array[1..4] of byte;
begin
  GetCheckType := PDataView(YP(Arg3)^)^.Val6;
end;
{ Get initial file pos. }
function GetInitialFilePos(Arg3: pointer): longint;
var padL: array[1..4] of byte;
begin
  GetInitialFilePos := PDataView(YP(Arg3)^)^.Total5;
end;
{ Estimate transfer secs. }
function EstimateTransferSecs(Arg4: pointer; Arg3: longint): longint;
var Total15: longint;
  Total16: longint;
begin
  with PVariant19(YP(Arg4)^)^ do
  begin
    if (Arg3=0) then
    begin
      EstimateTransferSecs := 0;
      exit;
    end;
    Total15 := ((longint(ItemWord4) * 100) div ((ItemWord4 + ItemWord6) + ((ItemWord7 * ItemWord5) div 1000)));
    Total16 := ((ItemWord5 * Total15) div 100);
  end;
  if (Total16>0) then
    EstimateTransferSecs := (Arg3 div Total16)
  else
    EstimateTransferSecs := 0;
end;
{ Show first status. }
procedure ShowFirstStatus(Arg3: pointer);
begin
  with PVariant20(YP(Arg3)^)^ do
  begin
    SetApAbsPcl4(Arg3, byte((ItemValue26=0)), 0);
    inc(ItemValue26);
  end;
end;
{ Show last status. }
procedure ShowLastStatus(Arg3: pointer);
begin
  with PVariant21(YP(Arg3)^)^ do
  begin
    if (ItemValue27<>0) then
    begin
      dec(ItemValue27);
      SetApAbsPcl4(Arg3, 0, byte((ItemValue27=0)));
    end;
  end;
end;
{ Reset status. }
procedure ResetStatus(Arg3: pointer);
begin
  with PVariant2(YP(Arg3)^)^ do
  begin
    if (ItemValue10=0) then
    begin
      ItemCount9 := 0;
      ItemCount10 := 0;
    end;
    ItemCount11 := 0;
    ItemCount12 := 0;
    ItemIndex9 := 0;
    ItemIndex10 := 0;
    ItemIndex8 := 0;
  end;
end;
{ Start the timeout. }
function ApAbsPclStartTimer(Arg4: pointer; Arg2: integer; Arg3: integer): boolean;
var Temp12: TByteArray8;
  Val19: byte absolute Temp12;
  Num18: word absolute Arg3;
  Num19: word absolute Arg2;
  padL: array[1..4] of byte;
begin
  with PVariant3(YP(Arg4)^)^ do
  begin
    ApAbsPclStartTimer := true;
    NewTimer(Val19, Num18);
    while ((OutBuffFree(ItemIndex12, ItemIndex11)<Num19) and (not ApComCheckTimer(ItemPtr13, Temp12))) do
    begin
    end;
  end;
  if (DigiNum3Index<>0) then
    ApAbsPclStartTimer := false;
end;
{ Read the next block. }
function ApAbsPclReadBlock(Arg5: pointer; Arg4: TStr79; Arg3: longint): longint;
var Num20: word;
  Idx12: integer absolute Num20;
  Num21: word;
  Idx13: integer absolute Num21;
  Idx14: integer;
  Temp13: file;
  Addr: pointer;
  Val20: byte absolute Addr;
  Total17: longint;
  Total18: longint;
  Num18: word absolute Arg3;
  Temp11: TDataView absolute Arg3;
begin
  DigiNum3Index := 0;
  if (Arg3=0) then
  begin
    Num18 := 65535;
    Temp11.Idx := 32767;
  end;
  if (not TryGetMem(Val20, 8192)) then
    DigiLong3View(YL(YP(Arg5)^)^, 10008)
  else
  begin
    assign(Temp13, Arg4);
    reset(Temp13, 1);
    Idx14 := ioresult;
    if (Idx14<>0) then
      DigiLong3View(YL(YP(Arg5)^)^, (Idx14 + 10000))
    else
    begin
      Total18 := (-1);
      Total17 := 0;
      repeat
        blockread(Temp13, POctet(Addr)^, 8192, Num20);                  { Read the next block. }
        Idx14 := ioresult;
        if (Idx14=0) then
        begin
          if (Arg3<>2147483647) then
          begin
            inc(Total17, Num20);
            if (Total17>Arg3) then
              Idx12 := (Num20 - (Total17 - Arg3));
          end;
          for Num21 := 1 to Num20 do
            Total18 := UpdateCrc32(PDataView(Addr)^.Buf3[Idx13], Total18);
        end;
      until ((Idx12=0) or ((Idx14<>0) or (Total17>=Arg3)));
      close(Temp13);
      if (ioresult=0) then;
    end;
    ApAbsPclReadBlock := Total18;
    ReleaseMem(Val20, 8192);
  end;
end;
{ Call the transfer control record. }
procedure RunApAbsPcl(Arg: integer; Arg4: integer; Arg2: integer; Arg3: integer);
begin
end;
{ Call the transfer control record. }
procedure RunApAbsPcl2(Arg4: integer; Arg2: integer; Arg3: integer);
begin
end;
{ Return the transfer control record. }
function GetApAbsPcl2(Arg2: integer; Arg3: integer): boolean;
begin
  GetApAbsPcl2 := true;
end;
{ Call the transfer control record. }
procedure RunApAbsPcl3(Arg2: integer; Arg3: integer);
begin
end;
{ Start the directory search. }
function ApAbsPclFindFile(var Arg4; var Arg3): boolean;
begin
  DigiNum3Index := 0;
  with PVariant4(pointer(Arg4))^ do
  begin
    if (ItemValue11=0) then
    begin
      DigiLong3View(ItemCount13, 9916);
      DigiNum3Index := 9916;
      ApAbsPclFindFile := false;
      exit;
    end;
    if (ItemValue12<>0) then
    begin
      findfirst(ItemText2, 39, SearchRec(ItemField));
      if (DosStatus=18) then
      begin
        DigiLong3View(ItemCount13, 9906);
        byte(Arg3) := 0;
        ApAbsPclFindFile := false;
        exit;
      end
      else
        ItemValue12 := 0;
    end
    else
      findnext(SearchRec(ItemField));
    if (DosStatus<>0) then
    begin
      case DosStatus of
        3:
          DigiLong3View(ItemCount13, 9905);
      end;
      byte(Arg3) := 0;
      ApAbsPclFindFile := false;
      exit;
    end;
    TStr79(Arg3) := GetStrCase(StrCaseCopyText5(ItemText2))+ItemText;
  end;
  ApAbsPclFindFile := true;
end;
{ Copy the data to the destination. }
function ApAbsPclSetStatus4(Arg4: pointer; var Arg3): boolean;
var Num22: word;
  Idx15: integer absolute Num22;
  Num23: word;
  Idx16: integer absolute Num23;
  Idx17: integer;
  Val21: byte absolute Idx17;
begin
  DigiNum3Index := 0;
  with PVariant5(YP(Arg4)^)^ do
  begin
    if (PDataView(ItemPtr14)^.Buf2[ItemIndex13]=0) then
    begin
      ApAbsPclSetStatus4 := false;
      byte(Arg3) := 0;
      exit;
    end;
    if (ItemIndex13<>0) then
      inc(ItemIndex13);
    if ((longint(ItemWord) + 80)>65535) then
      Num22 := 65535
    else
      Idx15 := (ItemIndex13 + 80);
    for Num23 := ItemWord to Num22 do
    begin
      if ((PDataView(ItemPtr14)^.Buf2[Idx16]=59) or (PDataView(ItemPtr14)^.Buf2[Idx16]=0)) then
      begin
        Idx17 := (Idx16 - ItemIndex13);
        move(PDataView(ItemPtr14)^.Buf2[ItemIndex13], TDataView(Arg3).Val3, Idx17);
        byte(Arg3) := Val21;
        ApAbsPclSetStatus4 := true;
        inc(ItemIndex13, Idx17);
        exit;
      end;
    end;
    DigiLong3View(ItemCount14, 8909);
  end;
  ApAbsPclSetStatus4 := false;
  byte(Arg3) := 0;
end;
{ Check the file operation. }
procedure ApAbsPclAssignFile(Arg3: pointer);
var Idx18: integer;
  padL: array[1..4] of byte;
begin
  with PVariant6(YP(Arg3)^)^ do
  begin
    DigiNum3Index := 0;
    if (ItemValue16<>0) then exit;
    begin
      if (ItemValue13=0) then
        DigiLong3View(ItemCount15, 2)
      else
      begin
        if (not TryGetMem(ItemValue14, 8192)) then
          DigiLong3View(ItemCount15, 8)
        else
        begin
          assign(ItemField2, ItemText3);
          reset(ItemField2, 1);
          Idx18 := ioresult;
          if (Idx18<>0) then
          begin
            DigiLong3View(ItemCount15, (Idx18 + 0));
            ReleaseMem(ItemValue14, 8192);
          end
          else
          begin
            ItemCount16 := filesize(ItemField2);
            ItemCount18 := ItemCount16;
            SetApAbsPcl4(Arg3, 0, 0);
            getftime(ItemField2, ItemCount17);
            ItemCount19 := 0;
            ItemCount20 := 0;
            ItemCount21 := 0;
            ItemValue15 := 0;
            ItemValue16 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the file operation. }
procedure FreeApAbsPcl3(Arg3: pointer);
begin
  with PVariant7(YP(Arg3)^)^ do
  begin
    if (ItemValue18<>0) then
    begin
      close(ItemField3);
      if (ioresult<>0) then;
      ReleaseMem(ItemValue17, 8192);
      ItemValue18 := 0;
    end;
  end;
end;
{ Read the next block. }
function ApAbsPclReadBlock2(var Arg5; var Arg4; var Arg3): boolean;
var Num22: word;
  Idx16: integer;
  Num23: word absolute Idx16;
  Idx17: integer;
  Num24: word absolute Idx17;
  Idx19: integer;
begin
  DigiNum3Index := 0;
  with PVariant8(pointer(Arg5))^ do
  begin
    if (ItemCount26>ItemCount24) then
      ItemCount24 := ItemCount26;
    if (ItemCount26<ItemCount25) then
      ItemCount24 := ItemCount26;
    if ((word(Arg3) + ItemCount26)>ItemCount24) then
    begin
      Idx16 := (ItemCount24 - ItemCount26);
      if (Num23>0) then
        move(PDataView(ItemPtr15)^.Buf2[word((ItemCount26 - ItemCount23))], POctet(ItemPtr15)^, Idx16);
      Idx17 := (8192 - Idx16);
      seek(ItemField4, ItemCount24);
      blockread(ItemField4, PDataView(ItemPtr15)^.Buf2[Idx16], Idx17, Num22);
      Idx19 := ioresult;
      if (Idx19<>0) then
      begin
        DigiLong3View(ItemCount22, (Idx19 + 0));
        ApAbsPclReadBlock2 := true;
        integer(Arg3) := 0;
        exit;
      end
      else
      begin
        ItemCount23 := ItemCount26;
        ItemCount24 := (ItemCount26 + 8192);
      end;
      if (Num22<Num24) then
      begin
        ItemCount27 := (Num23 + Num22);
        fillchar(PDataView(ItemPtr15)^.Buf2[ItemIndex14], word((8192 - ItemCount27)), AbsPFlagValue);
        inc(ItemCount27, ItemCount23);
        ItemValue19 := 1;
      end
      else
        ItemValue19 := 0;
    end;
    move(PDataView(ItemPtr15)^.Buf2[word((ItemCount26 - ItemCount23))], Arg4, integer(Arg3));
    ApAbsPclReadBlock2 := false;
    ItemCount25 := ItemCount26;
    if ((ItemValue19<>0) and ((word(Arg3) + ItemCount26)>=ItemCount27)) then
    begin
      ApAbsPclReadBlock2 := true;
      integer(Arg3) := (ItemCount27 - ItemCount26);
    end;
  end;
end;
{ Check the file operation. }
function ApAbsPclAssignFile2(var Arg3): boolean;
var Temp14: TStr67;
  Temp15: string absolute Temp14;
  Temp16: TStr8;
  Temp17: string absolute Temp16;
  Temp18: TStr4;
  Val22: byte absolute Temp18;
  Temp19: string absolute Temp18;
  Idx20: integer;
  Temp20: file;
  Buf10: array[0..32759] of byte absolute Temp18;
begin
  fsplit(string(Arg3), Temp14, Temp16, Temp18);
  Buf10[Val22] := 49;
  repeat
    TStr79(Arg3) := Temp15+Temp17+Temp19;
    assign(Temp20, string(Arg3));
    reset(Temp20, 1);
    Idx20 := ioresult;
    if (Idx20=0) then
    begin
      close(Temp20);
      Buf10[Val22] := (Buf10[Val22] + 1);
    end;
  until ((Idx20<>0) or (Buf10[Val22]>57));
  if (Idx20=0) then
  begin
    Buf10[Val22] := 65;
    repeat
      TStr79(Arg3) := Temp15+Temp17+Temp19;
      assign(Temp20, string(Arg3));
      reset(Temp20, 1);
      Idx20 := ioresult;
      if (Idx20=0) then
      begin
        close(Temp20);
        Buf10[Val22] := (Buf10[Val22] + 1);
      end;
    until ((Idx20<>0) or (Buf10[Val22]>90));
  end;
  ApAbsPclAssignFile2 := (Idx20<>0);
end;
{ Check the file operation. }
procedure ApAbsPclAssignFile3(Arg3: pointer);
var Temp21: TStr67;
  Temp22: string absolute Temp21;
  Temp23: TVariantFieldRec15;
  Temp24: TStr4;
  Temp25: string absolute Temp24;
  Idx21: integer;
begin
  with PVariant9(YP(Arg3)^)^ do
  begin
    if (not TryGetMem(ItemValue20, 8192)) then
    begin
      DigiLong3View(ItemCount28, 8);
      ShowLastStatus(Arg3);
    end
    else
    begin
      assign(ItemField6, ItemText4);
      reset(ItemField6, 1);
      Idx21 := ioresult;
      if ((Idx21<>0) and (Idx21<>2)) then
        DigiLong3View(ItemCount28, (Idx21 + 0))
      else
      begin
        if ((Idx21=0) and (ItemValue21=0)) then
          DigiLong3View(ItemCount28, 19911)
        else
        begin
          close(ItemField6);
          if (ioresult=0) then;
          if ((Idx21=0) and (ItemValue21=1)) then
          begin
            fsplit(ItemText4, Temp21, Temp23.Temp6, Temp24);
            Temp23.Val10 := 36;
            ItemField5 := Temp22+Temp23.Temp7+Temp25;
            DigiLong3View(ItemCount28, 19910);
          end;
          SetApAbsPcl4(Arg3, 0, 0);
          DigiNum3Index := 0;
          assign(ItemField6, ItemText4);
          rewrite(ItemField6, 1);
          Idx21 := ioresult;
          if (Idx21<>0) then
            DigiLong3View(ItemCount28, (Idx21 + 0))
          else
          begin
            ItemCount29 := 0;
            ItemCount31 := 0;
            ItemCount30 := (ItemCount29 + 8192);
            ItemValue22 := 1;
            DigiNum3Index := 0;
            exit;
          end;
        end;
      end;
      close(ItemField6);
      if (ioresult<>0) then;
      ReleaseMem(ItemValue20, 8192);
    end;
  end;
end;
{ Write the buffered data. }
procedure ApAbsPclWriteBlock(Arg3: pointer);
var Idx18: integer;
  Num25: word;
  Idx22: integer absolute Num25;
  Idx23: integer;
begin
  with PVariant10(YP(Arg3)^)^ do
  begin
    if (ItemValue24<>0) then
    begin
      Idx18 := (ItemCount34 - ItemCount33);
      blockwrite(ItemField7, POctet(ItemPtr16)^, Idx18, Num25);
      Idx23 := ioresult;
      if (Idx23<>0) then
        DigiLong3View(ItemCount32, (Idx23 + 0));
      if (Idx18<>Idx22) then
        DigiLong3View(ItemCount32, 101);
      close(ItemField7);
      if (ioresult<>0) then;
      ReleaseMem(ItemValue23, 8192);
      ItemValue24 := 0;
    end;
  end;
end;
{ Call the transfer control record. }
function RunApAbsPcl4(Arg: pointer; var Arg2; Arg3: integer): boolean;
var Idx15: integer;
  Idx16: integer;
  Num24: word;
  Idx17: integer absolute Num24;
  Num18: word absolute Arg3;
  { Write the buffered data. }
  procedure ApAbsPclWriteBlock2;
  var Val23: byte;
    padL: array[1..4] of byte;
  begin
    with PVariant11(YP(Arg)^)^ do
    begin
      if FlagIsSet(ItemIndex15, 4) then
      begin
        if (FlagIsSet(PDataView(ItemPtr17)^.Val8, 2) and FlagIsSet(PDataView(ItemPtr17)^.Val7, 32)) then
          Val23 := 1
        else
          Val23 := 0;
        SetRTS(ItemPtr17, Val23);
      end;
      blockwrite(ItemField8, POctet(ItemPtr18)^, Idx16, Num24);
      if FlagIsSet(ItemIndex15, 4) then
        SetRTS(ItemPtr17, byte((Val23=0)));
    end;
  end;
begin
  DigiNum3Index := 0;
  RunApAbsPcl4 := true;
  with PVariant13(YP(Arg)^)^ do
  begin
    if (ItemValue25=0) then
    begin
      DigiLong3View(ItemCount36, 103);
      exit;
    end;
    if (ItemCount40<ItemCount39) then
    begin
      if (ItemCount40>ItemCount37) then
      begin
        seek(ItemField9, ItemCount37);
        Idx16 := (ItemCount40 - ItemCount37);
        ApAbsPclWriteBlock2;
        Idx15 := ioresult;
        if (Idx15<>0) then
        begin
          DigiLong3View(ItemCount36, (Idx15 + 0));
          exit;
        end;
        if (Idx16<>Idx17) then
        begin
          DigiLong3View(ItemCount36, 101);
          exit;
        end;
      end
      else
      begin
        ItemCount37 := ItemCount40;
        ItemCount38 := (ItemCount37 + 8192);
        seek(ItemField9, ItemCount40);
        Idx15 := ioresult;
        if (Idx15<>0) then
        begin
          DigiLong3View(ItemCount36, (Idx15 + 0));
          exit;
        end;
      end;
    end;
    if ((Num18 + ItemCount40)>ItemCount38) then
    begin
      Idx16 := (ItemCount40 - ItemCount37);
      ApAbsPclWriteBlock2;
      Idx15 := ioresult;
      if (Idx15<>0) then
      begin
        DigiLong3View(ItemCount36, (Idx15 + 0));
        exit;
      end;
      if (Idx16<>Idx17) then
      begin
        DigiLong3View(ItemCount36, 101);
        exit;
      end;
      ItemCount37 := ItemCount40;
      ItemCount38 := (ItemCount37 + 8192);
      ItemCount39 := ItemCount40;
    end;
    move(Arg2, PDataView(ItemPtr19)^.Buf2[word((ItemCount40 - ItemCount37))], Arg3);
    inc(ItemCount39, Num18);
  end;
  RunApAbsPcl4 := false;
end;
{ Set the transfer control record. }
procedure SetApAbsPcl4(Arg4: pointer; Arg2: byte; Arg3: byte);
var Idx18: integer;
  ParamView: longint absolute Arg4;
begin
  with PVariant14(YP(Arg4)^)^ do
  begin
    Idx18 := DigiNum3Index;
    if ((DigiNum3Index=9938) or (DigiNum3Index=9937)) then
      DigiNum3Index := 0;
    ItemField10(ParamView, Arg2, Arg3);
  end;
  DigiNum3Index := Idx18;
end;
{ Remove characters from the string. }
function TrimZeros(Arg3: string): string;
var Idx24: integer;
  Num26: word absolute Idx24;
  Temp11: TDataView absolute Arg3;
begin
  while ((Temp11.Val2>0) and (Temp11.Buf2[Temp11.Val2]<=32)) do
    dec(Temp11.Val2);
  Idx24 := 1;
  while ((Temp11.Val2>=Num26) and ((Temp11.Buf2[Idx24]<=32) or (Temp11.Buf2[Idx24]=48))) do
    inc(Idx24);
  dec(Idx24);
  if (Num26>0) then
    delete(Arg3, 1, Idx24);
  TrimZeros := Arg3;
end;
{ Octal str. }
function OctalStr(Arg3: longint): string;
var Idx18: integer;
begin
  OctalStr[0] := chr(12);
  for Idx18 := 0 to 11 do
  begin
    OctalStr[(12 - Idx18)] := OctalDigitsBuffer[word((Arg3 and 7))];
    Arg3 := (Arg3 shr 3);
  end;
end;
{ Convert the text to a number. }
function OctalStr2Long(Arg3: string): longint;
var Idx25: integer;
  Idx26: integer;
  Total19: longint;
  Total20: longint;
  Idx27: integer;
  Temp11: TDataView absolute Arg3;
  AbsPNumView2: set of 48..55 absolute AbsPNum;
begin
  OctalStr2Long := 0;
  Arg3 := TrimZeros(Arg3);
  if (Temp11.Val2<=10) then
  begin
    Total20 := 0;
    Idx26 := 1;
    for Idx25 := Temp11.Val2 downto 1 do
    begin
      if (not (Temp11.Buf2[Idx25] in AbsPNumView2)) then exit;
      val(Temp11.Buf4[Idx25], Total19, Idx27);
      Total20 := ((Total19 * OctalWeightsBuffer[Idx26]) + Total20);
      inc(Idx26);
    end;
    OctalStr2Long := Total20;
  end;
end;
{ Separate the DOS date and time. }
function ApAbsPclUnpackDate(Arg3: longint): longint;
var Temp26: TVariantFieldRec16;
  Temp27: TVariantFieldRec17;
  Num27: word;
  Val24: byte absolute Num27;
  Total21: longint;
  Val25: byte absolute Total21;
begin
  unpacktime(Arg3, DateTime(Temp26.Temp8));
  Temp27.Total12 := DayNumber(Temp26.Idx7, Temp26.Idx6, Temp26.Idx5);
  Temp27.Total13 := SecondsSinceMidnight(Temp26.Val11, Temp26.Val12, Temp26.Val13);
  SetDateCalc4(Temp27.Val14, Temp27.Val14, 0, (-(AbsPFlag2Value * 3600)));
  SetDateCalc3(Temp27.Temp9, AbsPLong2View, Val24, Val25);
  ApAbsPclUnpackDate := ((longint(Num27) * 86400) + Total21);
end;
{ Ap abs pcl pack date. }
function ApAbsPclPackDate(Arg2: integer; Arg3: integer): longint;
var Temp26: TVariantFieldRec18;
  Total22: longint;
  Total23: longint;
  Val26: byte absolute Total23;
  Total24: longint;
  Val27: byte;
  Val25: byte;
  Val28: byte;
  Temp11: TDataView absolute Arg3;
begin
  SetDateCalc4(AbsPLong2Value, Val26, 0, Temp11.Total);
  SetDateCalc4(Val26, Val26, 0, (AbsPFlag2Value * 3600));
  SetDateCalc(Total23, Temp26.Val17, Temp26.Val16, Temp26.Val15);
  SetDateCalc2(Total22, Val27, Val25, Val28);
  Temp26.Idx8 := Val27;
  Temp26.Idx9 := Val25;
  Temp26.Idx10 := Val28;
  packtime(DateTime(Temp26.Temp8), Total24);
  ApAbsPclPackDate := Total24;
end;
{ Read the system clock. }
function CurrentTimeStamp: longint;
var Total15: longint;
  Temp28: TVariantFieldRec19;
  Num28: word;
  Num29: word;
begin
  gettime(Temp28.Num12, Temp28.Num13, Temp28.Num14, Num28);
  getdate(Temp28.Num9, Temp28.Num10, Temp28.Num11, Num29);
  packtime(DateTime(Temp28.Temp10), Total15);
  CurrentTimeStamp := ApAbsPclUnpackDate(Total15);
end;
begin
  AbsPLong3Count := 0;
  AbsPLong2Count := DayNumber(1, 1, 1970);
end.
