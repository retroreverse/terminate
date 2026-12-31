{ Xmodem block transfers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApXmodem;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunApXmodem(var Arg; Arg2: integer; Arg3: integer; Arg4: byte; Arg5: byte);
procedure FreeApXmodem(var Arg5);
procedure Set1KMode(Arg4: pointer; Arg5: byte);
procedure SetApXmodem(Arg4: pointer; Arg5: byte);
procedure SendHandshakeChar(Arg4: pointer; Arg5: byte);
function ApXmodemSetStatus6(Arg5: pointer): byte;
procedure ApXmodemCheckStatus(Arg5: pointer);
procedure SetApXmodem4(Arg5: pointer);
function RunApXmodem2(Arg5: pointer): byte;
procedure ApXmodemCheckStatus2(Arg5: pointer);
procedure ProcessApXmodem(Arg: pointer; var Arg3; Arg4: integer; Arg5: byte);
function GetHandshakeChar(Arg5: pointer): byte;
procedure ApXmodemSetStatus4(Arg6: pointer; var Arg; var Arg3; var Arg5);
procedure ApXmodemSetStatus(Arg5: pointer);
function ApXmodemStartTimer(Arg5: pointer): boolean;
function GetApXmodem(Arg5: pointer): boolean;
function ApXmodemSetStatus3(Arg5: pointer): boolean;
function ApXmodemSetStatus2(Arg5: pointer): boolean;
function GetApXmodem3(Arg3: pointer; var Arg5): boolean;
implementation
uses ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  NB=function: byte;
  NlB=function(Arg7: longint): byte;
  NlQ=procedure(Arg7: longint);
  TWriteProc=procedure(Arg7: longint; Arg8: byte);
  NliQ=procedure(Arg7: longint; Arg8: integer);
  NlvB=function(Arg7: longint; var Arg8): byte;
  TReadProc=procedure(Arg7: longint; var Arg8);
  NlviB=function(Arg7: longint; var Arg8; Arg9: integer): byte;
  NlvvB=function(Arg7: longint; var Arg8; var Arg9): byte;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Buf2: array[1..65000] of byte);
    2: (Filler: array[1..1] of byte; Val: byte);
    3: (Filler2: array[1..2] of byte; Val2: byte);
    4: (Filler3: array[1..6] of byte; Val3: byte);
    5: (Filler4: array[1..8] of byte; Num7: word);
    6: (Filler5: array[1..107] of byte; Val4: byte);
    7: (Filler6: array[1..120] of byte; Temp: NB) end;
  TVariantFieldRec=record case word of 0: (ItemPtr: pointer);
    1: (Filler7: array[1..5] of byte; ItemValue: byte);
    2: (Filler8: array[1..6] of byte; ItemValue2: byte);
    3: (Filler9: array[1..7] of byte; ItemValue3: byte);
    4: (Filler10: array[1..8] of byte; ItemValue4: byte);
    5: (Filler11: array[1..9] of byte; ItemValue5: byte);
    6: (Filler12: array[1..11] of byte; ItemIndex: integer) end;
  TVariantFieldRec2=record case word of 0: (ItemPtr2: pointer);
    1: (Filler13: array[1..9] of byte; ItemValue6: byte);
    2: (Filler14: array[1..15] of byte; ItemValue7: byte);
    3: (Filler15: array[1..29] of byte; ItemIndex2: integer);
    4: (Filler16: array[1..31] of byte; ItemIndex3: integer) end;
  TVariantFieldRec3=record case word of 0: (ItemCount: longint);
    1: (Filler17: array[1..29] of byte; ItemWord: word);
    2: (Filler18: array[1..29] of byte; ItemIndex4: integer);
    3: (Filler19: array[1..31] of byte; ItemIndex5: integer);
    4: (Filler20: array[1..338] of byte; ItemCount2: longint);
    5: (Filler21: array[1..342] of byte; ItemCount3: longint);
    6: (Filler22: array[1..346] of byte; ItemIndex6: integer);
    7: (Filler23: array[1..348] of byte; ItemIndex7: integer);
    8: (Filler24: array[1..350] of byte; ItemField: TByteArray8);
    9: (Filler25: array[1..358] of byte; ItemCount4: longint);
    10: (Filler26: array[1..549] of byte; ItemCount5: longint) end;
  TVariantFieldRec4=record case word of 0: (ItemPtr3: pointer);
    1: (Filler27: array[1..4] of byte; ItemValue8: byte);
    2: (Filler28: array[1..5] of byte; ItemValue9: byte);
    3: (Filler29: array[1..7] of byte; ItemValue10: byte);
    4: (Filler30: array[1..31] of byte; ItemIndex8: integer);
    5: (Filler31: array[1..31] of byte; ItemWord2: word) end;
  TVariantFieldRec5=record case word of 0: (ItemCount6: longint);
    1: (ItemPtr4: pointer);
    2: (Filler32: array[1..18] of byte; ItemCount7: longint);
    3: (Filler33: array[1..18] of byte; ItemIndex9: integer);
    4: (Filler34: array[1..18] of byte; ItemValue11: byte);
    5: (Filler35: array[1..19] of byte; ItemValue12: byte);
    6: (Filler36: array[1..22] of byte; ItemValue13: byte);
    7: (Filler37: array[1..29] of byte; ItemIndex10: integer);
    8: (Filler38: array[1..31] of byte; ItemValue14: byte);
    9: (Filler39: array[1..346] of byte; ItemIndex11: integer);
    10: (Filler40: array[1..346] of byte; ItemWord3: word) end;
  TVariantFieldRec6=record case word of 0: (ItemPtr5: pointer);
    1: (Filler41: array[1..13] of byte; ItemValue15: byte) end;
  TVariantFieldRec7=record case word of 0: (ItemCount8: longint);
    1: (Filler42: array[1..31] of byte; ItemIndex12: integer);
    2: (Filler43: array[1..346] of byte; ItemIndex13: integer) end;
  TVariantFieldRec8=record case word of 0: (ItemPtr6: pointer);
    1: (Filler44: array[1..13] of byte; ItemValue16: byte) end;
  TVariantFieldRec9=record case word of 0: (ItemCount9: longint);
    1: (Filler45: array[1..346] of byte; ItemIndex14: integer);
    2: (Filler46: array[1..348] of byte; ItemIndex15: integer) end;
  TVariantFieldRec10=record case word of 0: (ItemPtr7: pointer);
    1: (Filler47: array[1..9] of byte; ItemValue17: byte) end;
  TVariantFieldRec11=record case word of 0: (ItemCount10: longint) end;
  TVariantFieldRec12=record case word of 0: (Filler48: array[1..4] of byte; ItemValue18: byte);
    1: (Filler49: array[1..22] of byte; ItemValue19: byte);
    2: (Filler50: array[1..363] of byte; ItemValue20: byte);
    3: (Filler51: array[1..366] of byte; ItemIndex16: integer);
    4: (Filler52: array[1..368] of byte; ItemIndex17: integer) end;
  TVariantFieldRec13=record case word of 0: (ItemPtr8: pointer);
    1: (Filler53: array[1..14] of byte; ItemValue21: byte);
    2: (Filler54: array[1..15] of byte; ItemValue22: byte) end;
  TVariantFieldRec14=record case word of 0: (ItemCount11: longint);
    1: (Filler55: array[1..346] of byte; ItemIndex18: integer) end;
  TVariantFieldRec15=record case word of 0: (ItemIndex19: integer);
    1: (ItemCount12: longint);
    2: (Filler56: array[1..2] of byte; ItemIndex20: integer);
    3: (Filler57: array[1..18] of byte; ItemCount13: longint);
    4: (Filler58: array[1..18] of byte; ItemIndex21: integer);
    5: (Filler59: array[1..18] of byte; ItemValue23: byte);
    6: (Filler60: array[1..19] of byte; ItemValue24: byte);
    7: (Filler61: array[1..22] of byte; ItemValue25: byte);
    8: (Filler62: array[1..29] of byte; ItemWord4: word);
    9: (Filler63: array[1..29] of byte; ItemIndex22: integer);
    10: (Filler64: array[1..31] of byte; ItemIndex23: integer);
    11: (Filler65: array[1..31] of byte; ItemValue26: byte);
    12: (Filler66: array[1..338] of byte; ItemCount14: longint);
    13: (Filler67: array[1..342] of byte; ItemCount15: longint);
    14: (Filler68: array[1..346] of byte; ItemIndex24: integer);
    15: (Filler69: array[1..348] of byte; ItemIndex25: integer);
    16: (Filler70: array[1..350] of byte; ItemField2: TByteArray8);
    17: (Filler71: array[1..358] of byte; ItemCount16: longint) end;
  TVariantFieldRec16=record case word of 0: (ItemPtr9: pointer);
    1: (Filler72: array[1..16] of byte; ItemValue27: byte) end;
  TVariantFieldRec17=record case word of 0: (ItemCount17: longint);
    1: (Filler73: array[1..23] of byte; ItemWord5: word);
    2: (Filler74: array[1..25] of byte; ItemWord6: word);
    3: (Filler75: array[1..27] of byte; ItemIndex26: integer);
    4: (Filler76: array[1..27] of byte; ItemWord7: word) end;
  TVariantFieldRec18=record case word of 0: (ItemPtr10: pointer);
    1: (Filler77: array[1..25] of byte; ItemCount18: longint);
    2: (Filler78: array[1..39] of byte; ItemValue28: byte) end;
  TVariantFieldRec19=record case word of 0: (ItemPtr11: pointer);
    1: (Filler79: array[1..22] of byte; ItemValue29: byte);
    2: (Filler80: array[1..42] of byte; ItemValue30: byte);
    3: (Filler81: array[1..122] of byte; ItemField3: NlvB);
    4: (Filler82: array[1..249] of byte; ItemValue31: byte);
    5: (Filler83: array[1..254] of byte; ItemIndex27: integer);
    6: (Filler84: array[1..378] of byte; ItemValue32: byte) end;
  TVariantFieldRec20=record case word of 0: (ItemPtr12: pointer);
    1: (Filler85: array[1..6] of byte; ItemValue33: byte);
    2: (Filler86: array[1..7] of byte; ItemValue34: byte);
    3: (Filler87: array[1..8] of byte; ItemValue35: byte);
    4: (Filler88: array[1..9] of byte; ItemValue36: byte);
    5: (Filler89: array[1..11] of byte; ItemWord8: word);
    6: (Filler90: array[1..15] of byte; ItemValue37: byte);
    7: (Filler91: array[1..16] of byte; ItemValue38: byte);
    8: (Filler92: array[1..16] of byte; ItemField4: TByteArray8);
    9: (Filler93: array[1..24] of byte; ItemValue39: byte);
    10: (Filler94: array[1..25] of byte; ItemValue40: byte);
    11: (Filler95: array[1..25] of byte; ItemPtr13: pointer);
    12: (Filler96: array[1..29] of byte; ItemIndex28: integer);
    13: (Filler97: array[1..31] of byte; ItemIndex29: integer);
    14: (Filler98: array[1..37] of byte; ItemIndex30: integer);
    15: (Filler99: array[1..37] of byte; ItemValue41: byte);
    16: (Filler100: array[1..37] of byte; ItemWord9: word);
    17: (Filler101: array[1..39] of byte; ItemValue42: byte) end;
  TVariantFieldRec21=record case word of 0: (ItemCount19: longint);
    1: (ItemPtr14: pointer);
    2: (ItemIndex31: integer);
    3: (Filler102: array[1..2] of byte; ItemIndex32: integer);
    4: (Filler103: array[1..27] of byte; ItemIndex33: integer);
    5: (Filler104: array[1..29] of byte; ItemIndex34: integer);
    6: (Filler105: array[1..29] of byte; ItemWord10: word);
    7: (Filler106: array[1..31] of byte; ItemIndex35: integer);
    8: (Filler107: array[1..35] of byte; ItemWord11: word);
    9: (Filler108: array[1..42] of byte; ItemField5: TStr79);
    10: (Filler109: array[1..42] of byte; ItemText: string);
    11: (Filler110: array[1..326] of byte; ItemField6: TWriteProc);
    12: (Filler111: array[1..346] of byte; ItemIndex36: integer);
    13: (Filler112: array[1..346] of byte; ItemWord12: word);
    14: (Filler113: array[1..348] of byte; ItemIndex37: integer);
    15: (Filler114: array[1..350] of byte; ItemValue43: byte);
    16: (Filler115: array[1..364] of byte; ItemWord13: word);
    17: (Filler116: array[1..370] of byte; ItemValue44: byte);
    18: (Filler117: array[1..370] of byte; ItemField7: TByteArray8);
    19: (Filler118: array[1..378] of byte; ItemValue45: byte);
    20: (Filler119: array[1..379] of byte; ItemWord14: word);
    21: (Filler120: array[1..381] of byte; ItemField8: NlQ);
    22: (Filler121: array[1..385] of byte; ItemField9: NlvvB);
    23: (Filler122: array[1..389] of byte; ItemField10: NlQ);
    24: (Filler123: array[1..549] of byte; ItemCount20: longint) end;
  TVariantFieldRec22=record case word of 0: (ItemPtr15: pointer);
    1: (Filler124: array[1..39] of byte; ItemValue46: byte) end;
  TVariantFieldRec23=record case word of 0: (ItemPtr16: pointer);
    1: (Filler125: array[1..4] of byte; ItemValue47: byte);
    2: (Filler126: array[1..5] of byte; ItemValue48: byte);
    3: (Filler127: array[1..9] of byte; ItemValue49: byte) end;
  TVariantFieldRec24=record case word of 0: (Filler128: array[1..334] of byte; ItemField11: NlQ) end;
  TVariantFieldRec25=record case word of 0: (ItemPtr17: pointer);
    1: (Filler129: array[1..25] of byte; ItemCount21: longint);
    2: (Filler130: array[1..39] of byte; ItemValue50: byte) end;
  TVariantFieldRec26=record case word of 0: (ItemPtr18: pointer);
    1: (Filler131: array[1..37] of byte; ItemValue51: byte);
    2: (Filler132: array[1..378] of byte; ItemValue52: byte) end;
  TVariantFieldRec27=record case word of 0: (ItemPtr19: pointer);
    1: (Filler133: array[1..25] of byte; ItemValue53: byte);
    2: (Filler134: array[1..39] of byte; ItemValue54: byte) end;
  TVariantFieldRec28=record case word of 0: (ItemPtr20: pointer) end;
  TVariantFieldRec29=record case word of 0: (ItemPtr21: pointer);
    1: (Filler135: array[1..7] of byte; ItemValue55: byte) end;
  TVariantFieldRec30=record case word of 0: (Filler136: array[1..346] of byte; ItemIndex38: integer);
    1: (Filler137: array[1..346] of byte; ItemWord15: word);
    2: (Filler138: array[1..348] of byte; ItemIndex39: integer) end;
  TVariantFieldRec31=record case word of 0: (ItemPtr22: pointer);
    1: (Filler139: array[1..6] of byte; ItemValue56: byte);
    2: (Filler140: array[1..7] of byte; ItemValue57: byte);
    3: (Filler141: array[1..9] of byte; ItemValue58: byte);
    4: (Filler142: array[1..10] of byte; ItemValue59: byte);
    5: (Filler143: array[1..14] of byte; ItemValue60: byte);
    6: (Filler144: array[1..15] of byte; ItemValue61: byte);
    7: (Filler145: array[1..16] of byte; ItemValue62: byte);
    8: (Filler146: array[1..16] of byte; ItemField12: TByteArray8);
    9: (Filler147: array[1..25] of byte; ItemValue63: byte);
    10: (Filler148: array[1..25] of byte; ItemPtr23: pointer);
    11: (Filler149: array[1..33] of byte; ItemIndex40: integer);
    12: (Filler150: array[1..33] of byte; ItemWord16: word);
    13: (Filler151: array[1..35] of byte; ItemIndex41: integer);
    14: (Filler152: array[1..35] of byte; ItemWord17: word);
    15: (Filler153: array[1..39] of byte; ItemValue64: byte) end;
  TVariantFieldRec32=record case word of 0: (ItemCount22: longint);
    1: (ItemIndex42: integer);
    2: (Filler154: array[1..2] of byte; ItemIndex43: integer);
    3: (Filler155: array[1..22] of byte; ItemValue65: byte);
    4: (Filler156: array[1..23] of byte; ItemWord18: word);
    5: (Filler157: array[1..29] of byte; ItemIndex44: integer);
    6: (Filler158: array[1..29] of byte; ItemWord19: word);
    7: (Filler159: array[1..31] of byte; ItemIndex45: integer);
    8: (Filler160: array[1..42] of byte; ItemField13: TStr79);
    9: (Filler161: array[1..42] of byte; ItemText2: string);
    10: (Filler162: array[1..42] of byte; ItemValue66: byte);
    11: (Filler163: array[1..326] of byte; ItemField14: TWriteProc);
    12: (Filler164: array[1..330] of byte; ItemField15: NlB);
    13: (Filler165: array[1..346] of byte; ItemIndex46: integer);
    14: (Filler166: array[1..346] of byte; ItemWord20: word);
    15: (Filler167: array[1..350] of byte; ItemValue67: byte);
    16: (Filler168: array[1..363] of byte; ItemValue68: byte);
    17: (Filler169: array[1..370] of byte; ItemValue69: byte);
    18: (Filler170: array[1..370] of byte; ItemField16: TByteArray8);
    19: (Filler171: array[1..378] of byte; ItemValue70: byte);
    20: (Filler172: array[1..379] of byte; ItemWord21: word);
    21: (Filler173: array[1..393] of byte; ItemField17: NlQ);
    22: (Filler174: array[1..397] of byte; ItemField18: NlviB);
    23: (Filler175: array[1..401] of byte; ItemField19: NlQ);
    24: (Filler176: array[1..549] of byte; ItemCount23: longint) end;
  TVariantFieldRec33=record case word of 0: (Filler177: array[1..334] of byte; ItemField20: NlQ) end;
  TVariantFieldRec34=record case word of 0: (Filler178: array[1..4] of byte; ItemValue71: byte);
    1: (Filler179: array[1..29] of byte; ItemIndex47: integer) end;
  TVariantFieldRec35=record case word of 0: (ItemPtr24: pointer);
    1: (Filler180: array[1..9] of byte; ItemValue72: byte) end;
  TVariantFieldRec36=record case word of 0: (Filler181: array[1..22] of byte; ItemValue73: byte) end;
  TVariantFieldRec37=record case word of 0: (ItemIndex48: integer);
    1: (ItemCount24: longint);
    2: (ItemPtr25: pointer);
    3: (Filler182: array[1..2] of byte; ItemIndex49: integer);
    4: (Filler183: array[1..29] of byte; ItemWord22: word);
    5: (Filler184: array[1..364] of byte; ItemWord23: word) end;
  TVariantFieldRec38=record case word of 0: (ItemPtr26: pointer);
    1: (Filler185: array[1..9] of byte; ItemValue74: byte) end;
  TVariantFieldRec39=record case word of 0: (ItemCount25: longint);
    1: (Filler186: array[1..4] of byte; ItemValue75: byte);
    2: (Filler187: array[1..22] of byte; ItemValue76: byte);
    3: (Filler188: array[1..346] of byte; ItemIndex50: integer);
    4: (Filler189: array[1..348] of byte; ItemIndex51: integer) end;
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
  PVariant15=^TVariantFieldRec15;
  PVariant16=^TVariantFieldRec16;
  PVariant17=^TVariantFieldRec17;
  PVariant18=^TVariantFieldRec18;
  PVariant19=^TVariantFieldRec19;
  PVariant20=^TVariantFieldRec20;
  PVariant21=^TVariantFieldRec21;
  PVariant22=^TVariantFieldRec22;
  PVariant23=^TVariantFieldRec23;
  PVariant24=^TVariantFieldRec24;
  PVariant25=^TVariantFieldRec25;
  PVariant26=^TVariantFieldRec26;
  PVariant27=^TVariantFieldRec27;
  PVariant28=^TVariantFieldRec28;
  PVariant29=^TVariantFieldRec29;
  PVariant30=^TVariantFieldRec30;
  PVariant31=^TVariantFieldRec31;
  PVariant32=^TVariantFieldRec32;
  PVariant33=^TVariantFieldRec33;
  PVariant34=^TVariantFieldRec34;
  PVariant35=^TVariantFieldRec35;
  PVariant36=^TVariantFieldRec36;
  PVariant37=^TVariantFieldRec37;
  PVariant38=^TVariantFieldRec38;
  PVariant39=^TVariantFieldRec39;
var
  UILong2View: NlB absolute UILong2;
  UILongView: TWriteProc absolute UILong;
  DigiLong3View: NliQ absolute DigiLong3;
  RegFLongView: TReadProc absolute RegFLong;
  XmodemRetriesBuffer: array[0..65519] of byte absolute XmodemRetries;
  XmodemChecksBuffer: array[0..65519] of byte absolute XmodemChecks;
  XmodemLimitsBuffer: array[0..65519] of byte absolute XmodemLimits;
  YmodFlag2Value: byte absolute YmodFlag2;
  XmodNum5Value: byte absolute XmodNum5;
  XmodNumIndex: integer absolute XmodNum;
  YmodNum2Index: integer absolute YmodNum2;
  YmodemDelayIndex: integer absolute YmodemDelay;
  XferLong6Index: integer absolute XferLong6;
  DigiNum3Index: integer absolute DigiNum3;
{$F+}
procedure AllocateApXmodem(var Arg10; Arg: integer; Arg2: integer; Arg3: byte; Arg4: byte; Arg5: integer); forward;
procedure SetApXmodem2(Arg5: pointer); forward;
procedure SetApXmodem3(Arg4: pointer; Arg5: byte); forward;
function GetApXmodem2(Arg5: pointer): boolean; forward;
procedure ApXmodemSetStatus5(Arg5: pointer); forward;
{ Call the Xmodem block. }
procedure RunApXmodem(var Arg; Arg2: integer; Arg3: integer; Arg4: byte; Arg5: byte);
begin
  AllocateApXmodem(Arg, Arg2, Arg3, Arg4, Arg5, XferLong6Index);
end;
{ Allocate ap xmodem. }
procedure AllocateApXmodem(var Arg10; Arg: integer; Arg2: integer; Arg3: byte; Arg4: byte; Arg5: integer);
var Total2: longint;
  Val5: byte absolute Total2;
  ParamView: TDataView absolute Arg2;
begin
  DigiNum3Index := 0;
  longint(Arg10) := 0;
  ApAbsPclSetStatus(Val5, ParamView.Total, Arg5);
  if (DigiNum3Index=0) then
  begin
    if (not TryGetMem(Arg10, 40)) then
    begin
      FreeApAbsPcl(Val5);
      DigiLong3View(ParamView.Total, 8);
    end
    else
    begin
      YL(pointer(Arg10))^ := Total2;
      with PVariant(pointer(Arg10))^ do
      begin
        with PVariant12(ItemPtr)^ do
        begin
          ItemValue := Arg3;
          ItemValue2 := 91;
          ItemValue3 := YmodFlag2Value;
          ItemValue4 := 1;
          ItemIndex16 := YmodNum2Index;
          ItemIndex17 := YmodemDelayIndex;
          ItemIndex := XmodNumIndex;
          ItemValue5 := Arg4;
          if (ItemValue5<>0) then
          begin
            ItemValue20 := 0;
            ItemValue := 1;
            ItemIndex17 := 0;
          end;
          ItemValue19 := 3;
          ItemValue18 := 1;
        end;
        Set1KMode(pointer(Arg10), ItemValue);
      end;
    end;
  end;
end;
{ Free ap xmodem. }
procedure FreeApXmodem(var Arg5);
begin
  FreeApAbsPcl(POctet(pointer(Arg5))^);
  ReleaseMem(Arg5, 40);
end;
{ Set k mode. }
procedure Set1KMode(Arg4: pointer; Arg5: byte);
var Val6: byte;
  Temp2: shortint absolute Val6;
begin
  with PVariant23(Arg4)^ do
  begin
    with PVariant34(ItemPtr16)^ do
    begin
      case ItemValue71 of
        0, 2, 3, 1:
          Val6 := 1;
      else
        Val6 := 0;
      end;
      ItemValue48 := Arg5;
      if (ItemValue48<>0) then
      begin
        ItemIndex47 := 1024;
        ItemValue47 := 2;
        if (ItemValue49<>0) then
          ItemValue71 := XmodemRetriesBuffer[Temp2]
        else
          ItemValue71 := XmodemChecksBuffer[Temp2];
      end
      else
      begin
        ItemIndex47 := 128;
        ItemValue47 := 1;
        ItemValue71 := XmodemLimitsBuffer[Temp2];
      end;
    end;
  end;
end;
{ Set the Xmodem block. }
procedure SetApXmodem(Arg4: pointer; Arg5: byte);
begin
  PDataView(Arg4)^.Val3 := Arg5;
end;
{ Get handshake char. }
function GetHandshakeChar(Arg5: pointer): byte;
begin
  with PVariant35(Arg5)^ do
  begin
    with PVariant36(ItemPtr24)^ do
    begin
      if (ItemValue72<>0) then
      begin
        GetHandshakeChar := 71;
        exit;
      end;
      if (ItemValue73=3) then
      begin
        GetHandshakeChar := 67;
        exit;
      end;
    end;
  end;
  GetHandshakeChar := 21;
end;
{ Start the timeout. }
procedure ApXmodemSetStatus(Arg5: pointer);
var Temp3: TByteArray8;
  Val7: byte absolute Temp3;
  Num8: word;
  Idx: integer absolute Num8;
  Val8: byte;
  Idx2: integer;
begin
  with PVariant37(YP(Arg5)^)^ do
  begin
    Idx2 := DigiNum3Index;
    FlushOutBuffer(ItemIndex49, ItemIndex48);
    UILongView(ItemCount24, 24);
    UILongView(ItemCount24, 24);
    UILongView(ItemCount24, 24);
    NewTimer(Val7, 3);
    while ((DigiNum3Index=0) and ((OutBuffUsed(ItemCount24)<>0) and (not ApComCheckTimer(ItemPtr25, Temp3)))) do
    begin
    end;
    Num8 := ((ItemWord22 div ItemWord23) * 18);
    if (Idx=0) then
      Idx := 9;
    NewTimer(Val7, Num8);
    repeat
      if (UILong2View(ItemCount24)<>0) then
        RegFLongView(ItemCount24, Val8);
    until TimerExpired(Temp3);
  end;
  if (Idx2=0) then
    DigiNum3Index := 9902
  else
    DigiNum3Index := Idx2;
end;
{ Set the Xmodem block. }
procedure SetApXmodem2(Arg5: pointer);
var Idx3: integer;
begin
  Idx3 := DigiNum3Index;
  ApXmodemSetStatus(Arg5);
  DigiLong3View(YL(YP(Arg5)^)^, 9902);
  ShowLastStatus(Arg5);
  if (Idx3<>2926) then
    DigiNum3Index := Idx3;
end;
{ Ap xmodem set status. }
function ApXmodemSetStatus2(Arg5: pointer): boolean;
var padL: array[1..8] of byte;
begin
  if (PDataView(YP(YP(Arg5)^)^)^.Temp<>0) then
  begin
    DigiNum3Index := 2926;
    SetApXmodem2(Arg5);
    ApXmodemSetStatus2 := true;
  end
  else
    ApXmodemSetStatus2 := false;
end;
{ Return the Xmodem block. }
function GetApXmodem(Arg5: pointer): boolean;
var Val9: byte;
begin
  with PVariant38(Arg5)^ do
  begin
    with PVariant39(ItemPtr26)^ do
    begin
      RegFLongView(ItemCount25, Val9);
      if (DigiNum3Index<>0) then
      begin
        inc(ItemIndex50);
        inc(ItemIndex51);
      end
      else
      begin
        case Val9 of
          24:
            DigiLong3View(ItemCount25, 9901);
          21:
            ItemValue76 := 1;
          67:
          begin
            ItemValue76 := 3;
            if (ItemValue75=0) then
              ItemValue75 := 1;
          end;
          71:
          begin
            ItemValue74 := 1;
            ItemValue76 := 3;
          end;
        else
          inc(ItemIndex50);
          inc(ItemIndex51);
          DigiNum3Index := 9914;
        end;
      end;
    end;
  end;
  GetApXmodem := (DigiNum3Index=0);
end;
{ Ap xmodem set status. }
function ApXmodemSetStatus3(Arg5: pointer): boolean;
var Val9: byte;
begin
  with PVariant2(Arg5)^ do
  begin
    with PVariant3(ItemPtr2)^ do
    begin
      if (ItemValue6<>0) then
      begin
        DigiNum3Index := 0;
        inc(ItemCount3, ItemWord);
        dec(ItemCount2, ItemWord);
        if (ItemCount2<0) then
          ItemCount2 := 0;
        ItemCount4 := ElapsedTime(ItemField);
        inc(ItemIndex5);
        inc(ItemCount5, ItemWord);
        if (UILong2View(ItemCount)<>0) then
        begin
          RegFLongView(ItemCount, Val9);
          if (Val9=24) then
            DigiLong3View(ItemCount, 9902);
        end;
        ApXmodemSetStatus3 := (DigiNum3Index=0);
        exit;
      end;
      RegFLongView(ItemCount, Val9);
      if (Val9<>24) then
        ItemValue7 := 0;
      if (DigiNum3Index=0) then
      begin
        case Val9 of
          6:
          begin
            dec(ItemIndex2, ItemIndex4);
            inc(ItemIndex3, ItemIndex4);
            inc(ItemCount3, ItemWord);
            dec(ItemCount2, ItemWord);
            if (ItemCount2<0) then
              ItemCount2 := 0;
            ItemCount4 := ElapsedTime(ItemField);
            inc(ItemIndex5);
            inc(ItemCount5, ItemWord);
          end;
          24:
          begin
            inc(ItemValue7);
            if (ItemValue7>=2) then
              DigiLong3View(ItemCount, 9902);
          end;
        else
          inc(ItemIndex6);
          inc(ItemIndex7);
          DigiLong3View(ItemCount, 19914);
        end;
      end
      else
      begin
        inc(ItemIndex6);
        inc(ItemIndex7);
      end;
    end;
  end;
  ApXmodemSetStatus3 := (DigiNum3Index=0);
end;
{ Process the Xmodem block. }
procedure ProcessApXmodem(Arg: pointer; var Arg3; Arg4: integer; Arg5: byte);
var Idx3: integer;
  Val10: byte;
  Buf3: array[1..2] of byte;
  Val11: byte absolute Buf3;
begin
  with PVariant4(Arg)^ do
  begin
    with PVariant5(ItemPtr3)^ do
    begin
      if (ItemValue10<ItemWord3) then
      begin
        if ((ItemValue9<>0) and (ItemIndex10=1024)) then
        begin
          ItemIndex10 := 128;
          ItemValue8 := 1;
          ItemIndex11 := 0;
        end
        else
        begin
          ApXmodemSetStatus(Arg);
          DigiLong3View(ItemCount6, 9920);
          exit;
        end;
      end;
      UILongView(ItemCount6, ItemValue8);
      Val10 := ItemValue14;
      UILongView(ItemCount6, Val10);
      UILongView(ItemCount6, (not Val10));
      ItemCount7 := 0;
      ApComCopyData(ItemPtr4, TDataView(Arg3).Buf2[ItemIndex8], ItemIndex10, Val11);
      if (ItemValue13=3) then
      begin
        for Idx3 := 1 to ItemIndex10 do
          ItemCount7 := word(UpdateCrc(TDataView(Arg3).Buf2[word((longint(ItemWord2) + (Idx3 - 1)))], ItemIndex9));
      end
      else
      begin
        for Idx3 := 1 to ItemIndex10 do
          ItemCount7 := word(UpdateChecksum(TDataView(Arg3).Buf2[word((longint(ItemWord2) + (Idx3 - 1)))], ItemIndex9));
      end;
      if (ItemValue13=3) then
      begin
        ItemCount7 := word(UpdateCrc(0, ItemIndex9));
        ItemCount7 := word(UpdateCrc(0, ItemIndex9));
        UILongView(ItemCount6, ItemValue12);
        UILongView(ItemCount6, ItemValue11);
      end
      else
        UILongView(ItemCount6, ItemValue11);
    end;
  end;
end;
{ Set the Xmodem block. }
procedure SetApXmodem3(Arg4: pointer; Arg5: byte);
begin
  DigiNum3Index := 0;
  with PVariant6(Arg4)^ do
  begin
    with PVariant7(ItemPtr5)^ do
    begin
      if (Arg5<>0) then
      begin
        ItemIndex13 := 0;
        ItemValue15 := 0;
        dec(ItemIndex12);
      end;
      UILongView(ItemCount8, 4);
    end;
  end;
end;
{ Return the Xmodem block. }
function GetApXmodem2(Arg5: pointer): boolean;
var Val9: byte;
begin
  with PVariant8(Arg5)^ do
  begin
    with PVariant9(ItemPtr6)^ do
    begin
      RegFLongView(ItemCount9, Val9);
      if (DigiNum3Index=0) then
      begin
        case Val9 of
          6:
          begin
            GetApXmodem2 := true;
            DigiNum3Index := 9908;
          end;
          24:
          begin
            GetApXmodem2 := true;
            DigiNum3Index := 9902;
          end;
          21:
          begin
            GetApXmodem2 := false;
            inc(ItemValue16);
            if (ItemValue16>=3) then
            begin
              inc(ItemIndex14);
              inc(ItemIndex15);
            end;
          end;
        else
          GetApXmodem2 := false;
          inc(ItemIndex14);
          inc(ItemIndex15);
        end;
      end
      else
      begin
        GetApXmodem2 := false;
        inc(ItemIndex14);
        inc(ItemIndex15);
      end;
    end;
  end;
end;
{ Send handshake char. }
procedure SendHandshakeChar(Arg4: pointer; Arg5: byte);
begin
  with PVariant10(Arg4)^ do
  begin
    with PVariant11(ItemPtr7)^ do
    begin
      if ((ItemValue17=0) or (Arg5<>6)) then
        UILongView(ItemCount10, Arg5);
    end;
  end;
end;
{ Return the Xmodem block. }
function GetApXmodem3(Arg3: pointer; var Arg5): boolean;
begin
  DigiNum3Index := 0;
  GetApXmodem3 := false;
  with PVariant13(Arg3)^ do
  begin
    with PVariant14(ItemPtr8)^ do
    begin
      ItemIndex18 := 0;
      while (UILong2View(ItemCount11)<>0) do
      begin
        RegFLongView(ItemCount11, Arg5);
        if (DigiNum3Index=0) then
        begin
          case byte(Arg5) of
            1, 2, 4, 24:
            begin
              GetApXmodem3 := true;
              exit;
            end;
          else
            DigiLong3View(ItemCount11, 19914);
            ItemValue21 := 0;
            ItemValue22 := 0;
          end;
        end;
      end;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApXmodemSetStatus4(Arg6: pointer; var Arg; var Arg3; var Arg5);
var Val6: byte;
  Val9: byte;
  Buf4: array[1..4] of byte;
  Num9: word absolute Buf4;
  Idx4: integer absolute Buf4;
  Val12: byte;
  Val7: byte;
  padL: array[1..4] of byte;
begin
  DigiNum3Index := 0;
  with PVariant15(YP(Arg6)^)^ do
  begin
    byte(Arg5) := 21;
    Val6 := byte(Arg);
    Val9 := TDataView(Arg).Val;
    if ((not Val6)<>Val9) then
    begin
      inc(ItemIndex24);
      inc(ItemIndex25);
      FlushInBuffer(ItemIndex20, ItemIndex19);
      ApXmodemSetStatus(Arg6);
      DigiLong3View(ItemCount12, 9904);
    end
    else
    begin
      ItemCount13 := 0;
      for Num9 := 3 to (ItemWord4 + 2) do
      begin
        if (ItemValue25=3) then
          ItemCount13 := word(UpdateCrc(TDataView(Arg).Buf2[Idx4], ItemIndex21))
        else
          ItemCount13 := word(UpdateChecksum(TDataView(Arg).Buf2[Idx4], ItemIndex21));
      end;
      if (ItemValue25=3) then
      begin
        ItemCount13 := word(UpdateCrc(0, ItemIndex21));
        ItemCount13 := word(UpdateCrc(0, ItemIndex21));
        Val12 := TDataView(Arg).Buf2[(ItemIndex22 + 3)];
        Val7 := TDataView(Arg).Buf2[(ItemIndex22 + 4)];
      end
      else
        Val7 := TDataView(Arg).Buf2[(ItemIndex22 + 3)];
      if (ItemValue25=3) then
      begin
        if ((Val12<>ItemValue24) or (Val7<>ItemValue23)) then
        begin
          inc(ItemIndex24);
          inc(ItemIndex25);
          FlushInBuffer(ItemIndex20, ItemIndex19);
          DigiLong3View(ItemCount12, 19915);
          exit;
        end;
      end
      else
      begin
        if (Val7<>ItemValue23) then
        begin
          inc(ItemIndex24);
          inc(ItemIndex25);
          FlushInBuffer(ItemIndex20, ItemIndex19);
          DigiLong3View(ItemCount12, 19915);
          exit;
        end;
      end;
      if (byte((ItemIndex23 - 1))=Val6) then
      begin
        byte(Arg5) := 6;
        ItemIndex24 := 0;
        DigiLong3View(ItemCount12, 19903);
      end
      else
      begin
        if (Val6<>ItemValue26) then
        begin
          ApXmodemSetStatus(Arg6);
          DigiLong3View(ItemCount12, 9904);
        end
        else
        begin
          byte(Arg5) := 6;
          DigiNum3Index := 0;
          move(TDataView(Arg).Val2, Arg, ItemIndex22);
          inc(ItemIndex23);
          inc(ItemCount15, ItemWord4);
          dec(ItemCount14, ItemWord4);
          if (ItemCount14<0) then
            ItemCount14 := 0;
          ItemCount16 := ElapsedTime(ItemField2);
          ItemIndex24 := 0;
          integer(Arg3) := ItemIndex22;
        end;
      end;
    end;
  end;
end;
{ Start the timeout. }
function ApXmodemStartTimer(Arg5: pointer): boolean;
begin
  with PVariant16(Arg5)^ do
  begin
    with PVariant17(ItemPtr9)^ do
    begin
      NewTimer(ItemValue27, ItemWord5);
      inc(ItemIndex26);
      if (ItemWord7>ItemWord6) then
      begin
        ApXmodemStartTimer := false;
        DigiLong3View(ItemCount17, 2923);
        exit;
      end;
    end;
  end;
  ApXmodemStartTimer := true;
end;
{ Ap xmodem set status. }
procedure ApXmodemSetStatus5(Arg5: pointer);
var Total3: longint absolute Arg5;
begin
  with PVariant18(Arg5)^ do
  begin
    with PVariant19(ItemPtr10)^ do
    begin
      ItemValue31 := 1;
      ItemIndex27 := 0;
      PDataView(ItemPtr11)^.Val4 := 1;
      ResetStatus(Arg5);
      ItemValue29 := 1;
      ShowFirstStatus(Arg5);
      if (ItemField3(Total3, ItemValue30)=0) then
      begin
        ShowLastStatus(Arg5);
        PDataView(ItemPtr11)^.Val4 := 0;
        exit;
      end;
      ItemValue32 := 1;
    end;
    ItemValue28 := 0;
    ItemCount18 := 0;
  end;
  DigiNum3Index := 0;
end;
{ Check for timeout. }
function ApXmodemSetStatus6(Arg5: pointer): byte;
label Branch;
var Total3: longint absolute Arg5;
  padL: array[1..1] of byte;
begin
  with PVariant20(Arg5)^ do
  begin
    with PVariant21(ItemPtr12)^ do
    begin
      if ApXmodemSetStatus2(Arg5) then
      begin
        ItemValue42 := 11;
        ItemValue45 := 0;
      end;
      if (TimerExpired(ItemField7) or (ItemValue45<>0)) then
      begin
        ItemValue45 := 0;
        NewTimer(ItemValue44, ItemWord14);
        SetApAbsPcl4(Arg5, 0, 0);
      end;
      case ItemValue42 of
        0:
        begin
          ResetStatus(Arg5);
          ItemValue39 := 0;
          if (not TryGetMem(ItemValue40, 1029)) then
          begin
            DigiLong3View(ItemCount19, 8);
            ShowLastStatus(Arg5);
            ApXmodemSetStatus6 := 2;
            PDataView(ItemPtr14)^.Val4 := 0;
            exit;
          end;
          ItemField5 := UpperText(ItemText);
          ItemField6(Total3, 4);
          ItemField8(Total3);
          if (DigiNum3Index<>0) then
          begin
            ItemValue42 := 11;
            goto Branch;
          end;
          ItemIndex35 := ItemValue35;
          if (InBuffUsed(ItemIndex32, ItemIndex31)>1) then
            FlushInBuffer(ItemIndex32, ItemIndex31);
          ItemValue42 := 1;
          ItemIndex33 := 0;
          if (not ApXmodemStartTimer(Arg5)) then
            ItemValue42 := 11;
        end;
        1:
        begin
          if (UILong2View(ItemCount19)<>0) then
          begin
            if GetApXmodem(Arg5) then
            begin
              NewTimer(ItemValue43, 1);                                 { Start the timeout. }
              NewTimer(ItemValue38, ItemWord11);
              ItemValue42 := 2;
              ItemCount20 := 0;
              if (ItemValue36<>0) then
                ItemValue34 := 0;
            end
            else
            begin
              if (DigiNum3Index=9901) then
                ItemValue42 := 11
              else
              begin
                if (not ApXmodemStartTimer(Arg5)) then
                  ItemValue42 := 11;
              end;
            end;
          end
          else
          begin
            if (TimerExpired(ItemField4) and (not ApXmodemStartTimer(Arg5))) then
              ItemValue42 := 11;
          end;
        end;
        2:
        begin
          ItemIndex30 := ItemIndex34;
          ItemIndex28 := ItemIndex34;
          ItemIndex29 := 1;
          ItemIndex36 := 0;
          ItemValue39 := ItemField9(Total3, POctet(ItemPtr13)^, ItemValue41);
          ItemValue42 := 3;
          NewTimer(ItemValue38, ItemWord11);                            { Start the timeout. }
        end;
        3:
        begin
          if ((ItemWord10 + 5)<OutBuffFree(ItemIndex32, ItemIndex31)) then
            ItemValue42 := 4
          else
          begin
            if TimerExpired(ItemField4) then
            begin
              DigiLong3View(ItemCount19, 2921);
              ItemValue42 := 11;
            end;
          end;
        end;
        4:
        begin
          if (ItemWord9<=0) then
            ItemValue42 := 8
          else
          begin
            if (DigiNum3Index=0) then
            begin
              ProcessApXmodem(Arg5, POctet(ItemPtr13)^, ItemIndex34, 32);
              if (DigiNum3Index<>0) then
              begin
                FlushOutBuffer(ItemIndex32, ItemIndex31);
                ItemValue42 := 11;
              end;
              if (ItemValue36<>0) then
                ItemValue42 := 6
              else
              begin
                ItemValue42 := 5;
                NewTimer(ItemValue38, 1092);                            { Start the timeout. }
              end;
              ItemValue45 := 1;
            end;
          end;
        end;
        5:
        begin
          if ((OutBuffUsed(ItemCount19)<=1) or TimerExpired(ItemField4)) then
          begin
            NewTimer(ItemValue38, ItemValue33);
            ItemValue42 := 6;
          end;
        end;
        6:
        begin
          if ((UILong2View(ItemCount19)<>0) or (ItemValue36<>0)) then
          begin
            if ApXmodemSetStatus3(Arg5) then
            begin
              if (ItemValue39<>0) then
              begin
                ItemValue42 := 7;
                NewTimer(ItemValue38, (Secs2Tics((PDataView(ItemPtr14)^.Num7 div ItemWord13)) * 2));
              end
              else
                ItemValue42 := 2;
            end
            else
            begin
              if (DigiNum3Index=9902) then
              begin
                FlushOutBuffer(ItemIndex32, ItemIndex31);
                ItemValue42 := 11;
              end
              else
              begin
                if (ItemValue37>0) then
                  ItemValue42 := 6
                else
                begin
                  ItemValue42 := 3;
                  DigiNum3Index := 0;
                end;
              end;
            end;
          end
          else
          begin
            if TimerExpired(ItemField4) then
            begin
              ItemValue42 := 4;
              inc(ItemIndex36);
              inc(ItemIndex37);
            end;
          end;
        end;
        7:
        begin
          if ((OutBuffUsed(ItemCount19)<=1) or TimerExpired(ItemField4)) then
            ItemValue42 := 8;
        end;
        8:
        begin
          SetApXmodem3(Arg5, 1);
          if (ItemValue36<>0) then
            NewTimer(ItemValue38, (ItemValue33 + ItemWord8))            { Start the timeout. }
          else
            NewTimer(ItemValue38, ItemValue33);
          ItemValue42 := 10;
        end;
        9:
        begin
          SetApXmodem3(Arg5, 0);
          NewTimer(ItemValue38, ItemValue33);
          if (ItemValue34>=ItemWord12) then
            ItemValue42 := 10
          else
          begin
            ItemValue42 := 11;
            DigiLong3View(ItemCount19, 9920);
          end;
        end;
        10:
        begin
          if (UILong2View(ItemCount19)<>0) then
          begin
            if GetApXmodem2(Arg5) then
              ItemValue42 := 11
            else
              ItemValue42 := 9;
          end
          else
          begin
            if TimerExpired(ItemField4) then
              ItemValue42 := 9;
          end;
        end;
        11:
        begin
          if (DigiNum3Index=9902) then
            FlushInBuffer(ItemIndex32, ItemIndex31);
          ItemField10(Total3);
          if (DigiNum3Index=9908) then
          begin
            DigiNum3Index := 0;
            ItemField6(Total3, 5);
          end
          else
            ItemField6(Total3, 6);
          ShowLastStatus(Arg5);
          ReleaseMem(ItemValue40, 1029);
          ItemValue42 := 12;
          PDataView(ItemPtr14)^.Val4 := 0;
        end;
      end;
    end;
Branch:
    case ItemValue42 of
      0, 2, 4, 8, 9, 11:
        ApXmodemSetStatus6 := 0;
      7, 1, 3, 5, 6, 10:
        ApXmodemSetStatus6 := 1;
      12:
        ApXmodemSetStatus6 := 2;
    end;
  end;
end;
{ Ap xmodem check status. }
procedure ApXmodemCheckStatus(Arg5: pointer);
var Val6: byte;
  Total3: longint absolute Arg5;
begin
  with PVariant22(Arg5)^ do
  begin
    with PVariant24(ItemPtr15)^ do
    begin
      ApXmodemSetStatus5(Arg5);
      if (DigiNum3Index<>0) then exit;
      ItemValue46 := 0;
      repeat
        Val6 := ApXmodemSetStatus6(Arg5);
        if (Val6=1) then
          ItemField11(Total3);
      until (Val6=2);
    end;
  end;
end;
{ Set the Xmodem block. }
procedure SetApXmodem4(Arg5: pointer);
begin
  with PVariant25(Arg5)^ do
  begin
    with PVariant26(ItemPtr17)^ do
    begin
      PDataView(ItemPtr18)^.Val4 := 1;
      ItemValue51 := 0;
      ItemValue50 := 13;
      ItemValue52 := 1;
    end;
    ItemCount21 := 0;
  end;
  DigiNum3Index := 0;
  ResetStatus(Arg5);
end;
{ Call the Xmodem block. }
function RunApXmodem2(Arg5: pointer): byte;
label Branch2;
var Val9: byte;
  Idx5: integer;
  Val5: byte absolute Idx5;
  Num10: word absolute Idx5;
  Val11: byte;
  Idx6: integer;
  Idx7: integer;
  Num11: word absolute Idx7;
  Total3: longint absolute Arg5;
  { Free ap xmodem. }
  procedure FreeApXmodem2(Val13: byte);
  begin
    with PVariant27(Arg5)^ do
    begin
      with PVariant28(ItemPtr19)^ do
      begin
        if (Val13<>0) then
          ReleaseMem(ItemValue53, 1029);
        ShowLastStatus(Arg5);
        ItemValue54 := 20;
        PDataView(ItemPtr20)^.Val4 := 0;
      end;
    end;
  end;
  { Start the timeout. }
  function ApXmodemSetStatus7: boolean;
  begin
    with PVariant29(Arg5)^ do
    begin
      with PVariant30(ItemPtr21)^ do
      begin
        inc(ItemIndex38);
        inc(ItemIndex39);
        if (ItemValue55<ItemWord15) then
        begin
          ApXmodemSetStatus7 := true;
          DigiLong3View(YL(YP(Arg5)^)^, 2923);
          exit;
        end;
      end;
    end;
    ApXmodemSetStatus7 := false;
  end;
begin
  with PVariant31(Arg5)^ do
  begin
    with PVariant32(ItemPtr22)^ do
    begin
      if ApXmodemSetStatus2(Arg5) then
        ItemValue64 := 19;
      case ItemValue64 of
        13:
        begin
          DigiNum3Index := 9909;
          ShowFirstStatus(Arg5);
          if (not TryGetMem(ItemValue63, 1029)) then
          begin
            DigiLong3View(ItemCount22, 8);
            FreeApXmodem2(0);
            goto Branch2;
          end;
          if (ItemValue66=0) then
          begin
            DigiLong3View(ItemCount22, 9917);
            FreeApXmodem2(1);
            goto Branch2;
          end
          else
            ItemField13 := UpperText(ItemText2);
          ItemField14(Total3, 0);
          if (ItemField15(Total3)=0) then
          begin
            ApXmodemSetStatus(Arg5);
            DigiLong3View(ItemCount22, 19919);
            ItemValue64 := 18;
            goto Branch2;
          end;
          ItemField17(Total3);
          if (DigiNum3Index<>0) then
          begin
            ApXmodemSetStatus(Arg5);
            ItemValue64 := 19;
            goto Branch2;
          end;
          XmodNum5Value := GetHandshakeChar(Arg5);
          ItemCount23 := 0;
          ItemValue64 := 14;
          SendHandshakeChar(Arg5, XmodNum5Value);
          ItemIndex45 := 1;
          ItemValue60 := 0;
          ItemValue61 := 0;
          NewTimer(ItemValue62, ItemWord18);                            { Start the timeout. }
          ItemValue59 := 1;
          if (ItemValue65=3) then
            ItemIndex41 := 4
          else
            ItemIndex41 := 3;
        end;
        14:
        begin
          if (UILong2View(ItemCount22)<>0) then
            ItemValue64 := 15
          else
          begin
            if TimerExpired(ItemField12) then
            begin
              if ApXmodemSetStatus7 then
                ItemValue64 := 19
              else
              begin
                if ((XmodNum5Value=67) and (ItemWord20>3)) then
                begin
                  XmodNum5Value := 21;
                  ItemIndex46 := 0;
                  dec(ItemIndex41);
                  ItemValue65 := 1;
                end;
                UILongView(ItemCount22, XmodNum5Value);
                NewTimer(ItemValue62, ItemWord18);                      { Start the timeout. }
              end;
            end;
          end;
        end;
        15:
        begin
          if (UILong2View(ItemCount22)<>0) then
          begin
            if (ItemValue59<>0) then
            begin
              NewTimer(ItemValue67, 0);
              ItemValue59 := 0;
              if (ItemValue58<>0) then
                ItemValue57 := 0;
            end;
            if GetApXmodem3(Arg5, Val9) then
            begin
              case Val9 of
                1, 2:
                begin
                  if (Val9=1) then
                    ItemIndex44 := 128
                  else
                    ItemIndex44 := 1024;
                  ItemValue64 := 16;
                  NewTimer(ItemValue62, ItemValue56);                   { Start the timeout. }
                  ItemIndex40 := 0;
                end;
                24:
                begin
                  ItemValue60 := 0;
                  inc(ItemValue61);
                  if (ItemValue61>2) then
                  begin
                    ApXmodemSetStatus(Arg5);
                    ItemValue64 := 19;
                  end;
                end;
                4:
                begin
                  ItemValue61 := 0;
                  inc(ItemValue60);
                  if (ItemValue60>ItemValue68) then
                  begin
                    UILongView(ItemCount22, 6);
                    ItemValue64 := 19;
                    DigiNum3Index := 9908;
                  end
                  else
                  begin
                    UILongView(ItemCount22, 21);
                    ItemValue64 := 15;
                    NewTimer(ItemValue62, ItemValue56);                 { Start the timeout. }
                  end;
                end;
              end;
            end
            else
            begin
              FlushInBuffer(ItemIndex43, ItemIndex42);
              UILongView(ItemCount22, 21);
            end;
          end
          else
          begin
            if TimerExpired(ItemField12) then
            begin
              if (ItemValue60<>0) then
              begin
                UILongView(ItemCount22, 6);
                ItemValue64 := 19;
                DigiNum3Index := 9908;
              end
              else
              begin
                if (ApXmodemSetStatus7 or (ItemValue61<>0)) then
                  ItemValue64 := 19
                else
                begin
                  ItemValue64 := 14;
                  SendHandshakeChar(Arg5, XmodNum5Value);
                  NewTimer(ItemValue62, ItemValue56);                   { Start the timeout. }
                end;
              end;
            end;
          end;
        end;
        16:
        begin
          Idx7 := 1;
          while ((UILong2View(ItemCount22)<>0) and ((Num11<10) and ((ItemWord19 + ItemWord17)>ItemWord16))) do
          begin
            RegFLongView(ItemCount22, Val9);
            inc(ItemIndex40);
            inc(Idx7);
            PDataView(ItemPtr23)^.Buf2[ItemIndex40] := Val9;
          end;
          if ((ItemWord19 + ItemWord17)<=ItemWord16) then
            ItemValue64 := 17
          else
          begin
            if TimerExpired(ItemField12) then
            begin
              DigiLong3View(ItemCount22, 12923);
              UILongView(ItemCount22, 21);
              ItemValue64 := 15;
              NewTimer(ItemValue62, ItemValue56);
            end;
          end;
        end;
        17:
        begin
          ApXmodemSetStatus4(Arg5, POctet(ItemPtr23)^, Val5, XmodNum5Value);
          Idx6 := DigiNum3Index;
          SendHandshakeChar(Arg5, XmodNum5Value);
          if (Idx6=0) then
          begin
            Val11 := ItemField18(Total3, POctet(ItemPtr23)^, Idx5);
            if (DigiNum3Index=0) then
              inc(ItemCount23, Num10)
            else
            begin
              ApXmodemSetStatus(Arg5);
              ItemValue64 := 19;
              goto Branch2;
            end;
            ItemValue64 := 15;
            NewTimer(ItemValue62, ItemValue56);                         { Start the timeout. }
            ItemValue70 := 1;
          end
          else
          begin
            DigiNum3Index := Idx6;
            if ((DigiNum3Index=9904) or (ItemValue58<>0)) then
            begin
              if (ItemValue58<>0) then
                ApXmodemSetStatus(Arg5);
              FlushOutBuffer(ItemIndex43, ItemIndex42);
              ItemValue64 := 19;
              goto Branch2;
            end
            else
            begin
              ItemValue64 := 14;
              ItemValue70 := 1;
              NewTimer(ItemValue62, ItemWord18);
              goto Branch2;
            end;
          end;
        end;
        18:
        begin
          ItemField19(Total3);
          ItemField14(Total3, 3);
          FreeApXmodem2(1);
          goto Branch2;
        end;
        19:
        begin
          ItemField19(Total3);
          if (DigiNum3Index=9908) then
          begin
            DigiNum3Index := 0;
            ItemField14(Total3, 1);
          end
          else
            ItemField14(Total3, 2);
          FreeApXmodem2(1);
          goto Branch2;
        end;
      end;
      if (TimerExpired(ItemField16) or (ItemValue70<>0)) then
      begin
        ItemValue70 := 0;
        NewTimer(ItemValue69, ItemWord21);                              { Start the timeout. }
        SetApAbsPcl4(Arg5, 0, 0);
      end;
    end;
Branch2:
    case ItemValue64 of
      13, 18, 17, 19:
        RunApXmodem2 := 0;
      14, 15, 16:
        RunApXmodem2 := 1;
      20:
        RunApXmodem2 := 2;
    end;
  end;
end;
{ Ap xmodem check status. }
procedure ApXmodemCheckStatus2(Arg5: pointer);
var Val6: byte;
  Total3: longint absolute Arg5;
  padL: array[1..4] of byte;
begin
  with PVariant33(YP(Arg5)^)^ do
  begin
    SetApXmodem4(Arg5);
    if (DigiNum3Index<>0) then exit;
    repeat
      Val6 := RunApXmodem2(Arg5);
      if (Val6=1) then
        ItemField20(Total3);
    until (Val6=2);
  end;
end;
end.
