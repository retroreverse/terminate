{ BIOS serial communications services. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApInt14;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure iInitPort(var Arg; Arg2: byte; Arg3: integer; Arg4: integer; Arg5: byte; Arg6: byte; Arg7: byte; Arg8: integer;
  Arg9: integer;
  Arg10: integer);
procedure AllocateApInt14(var Arg7; Arg8: byte; Arg10: longint);
procedure iDonePort(var Arg10);
procedure RunApInt14(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure iSetLine(Arg5: pointer; Arg7: longint; Arg8: byte; Arg9: byte; Arg10: byte);
procedure iGetLine(Arg: pointer; var Arg3; var Arg5; var Arg7; var Arg9; Arg10: byte);
procedure iSetModem(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure SetApInt14(Arg5: integer; Arg6: integer; var Arg8; var Arg10);
procedure ApInt14CallDos2(Arg8: pointer; var Arg10);
procedure ApInt14CallDos3(Arg9: pointer; Arg10: byte);
function iCharReady(var Arg10): boolean;
function iTransReady(var Arg10): boolean;
procedure RunApInt142(Arg9: integer; Arg10: integer);
procedure RunApInt143(Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApInt144(Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApInt145(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApInt146(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure SetApInt142(Arg9: pointer; Arg10: integer);
function GetApInt14(Arg10: pointer): byte;
function GetApInt142(Arg10: pointer): byte;
procedure RunApInt147(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
function GetApInt143(Arg9: integer; Arg10: integer): boolean;
procedure RunApInt148(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
function GetApInt144(Arg9: integer; Arg10: integer): boolean;
procedure RunApInt149(Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure iBufferStatus(Arg: integer; Arg2: integer; var Arg4; var Arg6; var Arg8; var Arg10);
procedure RunApInt1410(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure SetApInt143;
implementation
uses ExtProto, ApPort, HeapUtil;
type
  TReadProc=procedure(Arg11: longint; var Arg12);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Addr: pointer);
    2: (Filler: array[1..74] of byte; Val: byte);
    3: (Filler2: array[1..78] of byte; Val2: byte);
    4: (Filler3: array[1..80] of byte; Val3: byte);
    5: (Filler4: array[1..82] of byte; Val4: byte) end;
  TVariantFieldRec=record case word of 0: (Filler5: array[1..74] of byte; ItemField: shortint);
    1: (Filler6: array[1..80] of byte; ItemValue: byte);
    2: (Filler7: array[1..82] of byte; ItemValue2: byte) end;
  TVariantFieldRec2=record case word of 0: (Filler8: array[1..107] of byte; ItemValue3: byte);
    1: (Filler9: array[1..112] of byte; ItemField2: TReadProc);
    2: (Filler10: array[1..112] of byte; ItemCount: longint);
    3: (Filler11: array[1..116] of byte; ItemCount2: longint) end;
  TVariantFieldRec3=record case word of 0: (Temp: TByteArray20);
    1: (Val5: byte);
    2: (Buf2: array[1..20] of byte);
    3: (Filler12: array[1..1] of byte; Val6: byte);
    4: (Filler13: array[1..6] of byte; Idx: integer) end;
  TVariantFieldRec4=record case word of 0: (Filler14: array[1..2] of byte; ItemIndex: integer);
    1: (Filler15: array[1..4] of byte; ItemWord: word);
    2: (Filler16: array[1..6] of byte; ItemIndex2: integer);
    3: (Filler17: array[1..8] of byte; ItemWord2: word);
    4: (Filler18: array[1..10] of byte; ItemIndex3: integer);
    5: (Filler19: array[1..26] of byte; ItemCount3: longint);
    6: (Filler20: array[1..30] of byte; ItemCount4: longint);
    7: (Filler21: array[1..38] of byte; ItemCount5: longint);
    8: (Filler22: array[1..42] of byte; ItemCount6: longint);
    9: (Filler23: array[1..46] of byte; ItemCount7: longint);
    10: (Filler24: array[1..54] of byte; ItemCount8: longint);
    11: (Filler25: array[1..58] of byte; ItemCount9: longint);
    12: (Filler26: array[1..62] of byte; ItemCount10: longint);
    13: (Filler27: array[1..66] of byte; ItemCount11: longint);
    14: (Filler28: array[1..74] of byte; ItemValue4: byte);
    15: (Filler29: array[1..78] of byte; ItemValue5: byte);
    16: (Filler30: array[1..81] of byte; ItemValue6: byte);
    17: (Filler31: array[1..82] of byte; ItemValue7: byte);
    18: (Filler32: array[1..84] of byte; ItemValue8: byte);
    19: (Filler33: array[1..85] of byte; ItemValue9: byte);
    20: (Filler34: array[1..86] of byte; ItemValue10: byte);
    21: (Filler35: array[1..87] of byte; ItemValue11: byte);
    22: (Filler36: array[1..88] of byte; ItemValue12: byte);
    23: (Filler37: array[1..89] of byte; ItemValue13: byte);
    24: (Filler38: array[1..90] of byte; ItemValue14: byte);
    25: (Filler39: array[1..91] of byte; ItemValue15: byte);
    26: (Filler40: array[1..93] of byte; ItemValue16: byte);
    27: (Filler41: array[1..94] of byte; ItemValue17: byte);
    28: (Filler42: array[1..100] of byte; ItemValue18: byte);
    29: (Filler43: array[1..102] of byte; ItemValue19: byte);
    30: (Filler44: array[1..104] of byte; ItemValue20: byte);
    31: (Filler45: array[1..105] of byte; ItemValue21: byte);
    32: (Filler46: array[1..107] of byte; ItemValue22: byte);
    33: (Filler47: array[1..108] of byte; ItemPtr: pointer);
    34: (Filler48: array[1..112] of byte; ItemPtr2: pointer);
    35: (Filler49: array[1..116] of byte; ItemCount12: longint);
    36: (Filler50: array[1..120] of byte; ItemPtr3: pointer) end;
  TVariantFieldRec5=record case word of 0: (Filler51: array[1..78] of byte; ItemValue23: byte) end;
  TVariantFieldRec6=record case word of 0: (Filler52: array[1..22] of byte; ItemCount13: longint);
    1: (Filler53: array[1..80] of byte; ItemValue24: byte);
    2: (Filler54: array[1..81] of byte; ItemValue25: byte);
    3: (Filler55: array[1..82] of byte; ItemValue26: byte);
    4: (Filler56: array[1..83] of byte; ItemValue27: byte);
    5: (Filler57: array[1..96] of byte; ItemValue28: byte);
    6: (Filler58: array[1..97] of byte; ItemValue29: byte);
    7: (Filler59: array[1..98] of byte; ItemValue30: byte) end;
  TVariantFieldRec7=record case word of 0: (Filler60: array[1..22] of byte; ItemCount14: longint);
    1: (Filler61: array[1..96] of byte; ItemValue31: byte);
    2: (Filler62: array[1..97] of byte; ItemValue32: byte);
    3: (Filler63: array[1..98] of byte; ItemValue33: byte) end;
  TVariantFieldRec8=record case word of 0: (Filler64: array[1..74] of byte; ItemField3: shortint);
    1: (Filler65: array[1..82] of byte; ItemValue34: byte) end;
  TVariantFieldRec9=record case word of 0: (Filler66: array[1..74] of byte; ItemField4: shortint);
    1: (Filler67: array[1..82] of byte; ItemValue35: byte) end;
  TVariantFieldRec10=record case word of 0: (Filler68: array[1..74] of byte; ItemField5: shortint);
    1: (Filler69: array[1..80] of byte; ItemValue36: byte);
    2: (Filler70: array[1..82] of byte; ItemValue37: byte) end;
  TVariantFieldRec11=record case word of 0: (Filler71: array[1..74] of byte; ItemField6: shortint);
    1: (Filler72: array[1..80] of byte; ItemValue38: byte);
    2: (Filler73: array[1..82] of byte; ItemValue39: byte) end;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec4;
  PVariant4=^TVariantFieldRec5;
  PVariant5=^TVariantFieldRec6;
  PVariant6=^TVariantFieldRec7;
  PVariant7=^TVariantFieldRec8;
  PVariant8=^TVariantFieldRec9;
var
  PortNumBuffer: array[0..16379] of longint absolute PortNum;
  ParityOptionsValue: byte absolute ParityOptions;
  DigiFlagValue: byte absolute DigiFlag;
  DigiFlag2Value: byte absolute DigiFlag2;
  Int1FlagValue: byte absolute Int1Flag;
  Int1BufValue: byte absolute Int1Buf;
  UtilLongIndex: integer absolute UtilLong;
  Int1FlagIndex: integer absolute Int1Flag;
  Int1Buf2Index: integer absolute Int1Buf2;
  DigiNum3Index: integer absolute DigiNum3;
  IrqPLongPtr: pointer absolute IrqPLong;
  DigiNum2Ptr: pointer absolute DigiNum2;
  IrqPLong2Ptr: pointer absolute IrqPLong2;
  UtilLong10Ptr: pointer absolute UtilLong10;
  DigiLongPtr: pointer absolute DigiLong;
  UtilLong11Ptr: pointer absolute UtilLong11;
  UtilLong12Ptr: pointer absolute UtilLong12;
  RegFLongPtr: pointer absolute RegFLong;
  UILongPtr: pointer absolute UILong;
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
  Int1FlagView: TByteArray20 absolute Int1Flag;
{$F+}
procedure ApInt14CallDos(Arg10: pointer); forward;
{ Call the Serial BIOS. }
procedure ApInt14CallDos(Arg10: pointer);
begin
  with PVariant(Arg10)^ do
  begin
    Int1BufValue := 3;
    Int1Buf2Index := ItemField;
    intr(20, Registers(Int1FlagView));
    ItemValue := Int1FlagValue;
    ItemValue2 := Int1BufValue;
  end;
end;
{ Install the service routine. }
procedure AllocateApInt14(var Arg7; Arg8: byte; Arg10: longint);
var Val7: byte;
  Val8: byte;
  Temp2: shortint absolute Arg8;
begin
  DigiNum3Index := 0;
  if (Temp2>3) then
    DigiNum3Index := 8900
  else
  begin
    if (not TryGetMem(Arg7, 136)) then
      DigiNum3Index := 8
    else
    begin
      with PVariant3(pointer(Arg7))^ do
      begin
        Val7 := 0;
        Val8 := 1;
        while ((Val7=0) and (Val8<=36)) do
        begin
          if (PortNumBuffer[Val8]=0) then
          begin
            ItemValue5 := Val8;
            PortNumBuffer[Val8] := longint(Arg7);
            Val7 := 1;
          end
          else
            inc(Val8);
        end;
        if (Val7=0) then
        begin
          ReleaseMem(Arg7, 136);
          DigiNum3Index := 2900;
        end
        else
        begin
          ItemValue4 := Arg8;
          ItemValue6 := 0;
          ItemValue8 := 0;
          ItemValue9 := 0;
          ItemValue10 := 0;
          ItemValue11 := DigiFlagValue;
          ItemValue12 := DigiFlag2Value;
          ItemValue19 := 0;
          ItemValue20 := 0;
          ItemValue21 := 0;
          ItemValue18 := 0;
          ItemIndex := UtilLongIndex;
          ItemValue16 := 0;
          ItemValue13 := 0;
          ItemValue14 := 1;
          ItemValue15 := 0;
          ItemValue7 := 0;
          ItemPtr := @iDonePort;
          ItemPtr2 := @RunApPort;
          ItemCount12 := 0;
          ItemPtr3 := @GetApPort7;
          ItemValue22 := 0;
          ItemCount3 := 0;
          ItemCount4 := 0;
          ItemCount5 := 0;
          ItemWord := 65535;
          ItemIndex2 := 0;
          ItemCount6 := 0;
          ItemCount7 := 0;
          ItemCount8 := 0;
          ItemWord2 := 65535;
          ItemIndex3 := 0;
          ItemValue17 := 0;
          ItemCount9 := 0;
          ItemCount10 := 0;
          ItemCount11 := 0;
        end;
      end;
    end;
  end;
end;
{ Init port. }
procedure iInitPort(var Arg; Arg2: byte; Arg3: integer; Arg4: integer; Arg5: byte; Arg6: byte; Arg7: byte; Arg8: integer;
  Arg9: integer;
  Arg10: integer);
var Temp3: TDataView absolute Arg9;
  Temp4: TDataView absolute Arg4;
begin
  DigiNum3Index := 0;
  AllocateApInt14(Arg, Arg2, Temp3.Total);
  if (DigiNum3Index<>0) then exit;
  with PVariant4(pointer(Arg))^ do
  begin
    iSetLine(pointer(Arg), Temp4.Total, Arg5, Arg6, Arg7);
    if (DigiNum3Index<>0) then
    begin
      ReleaseMem(Arg, 136);
      PortNumBuffer[ItemValue23] := 0;
    end;
  end;
end;
{ Done port. }
procedure iDonePort(var Arg10);
begin
  DigiNum3Index := 0;
  PortNumBuffer[PDataView(pointer(Arg10))^.Val2] := 0;
  ReleaseMem(Arg10, 136);
  longint(Arg10) := 0;
end;
{ Run ap int. }
procedure RunApInt14(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Call the Serial BIOS. }
procedure iSetLine(Arg5: pointer; Arg7: longint; Arg8: byte; Arg9: byte; Arg10: byte);
var Val7: byte;
  Val8: byte;
  Val9: byte;
  Val10: byte;
  Idx2: integer;
  ParamView: integer absolute Arg7;
  Temp5: shortint absolute Arg10;
  Temp6: shortint absolute Arg9;
begin
  DigiNum3Index := 0;
  Int1BufValue := 0;
  case ParamView of
    110:
      Val7 := 0;
    150:
      Val7 := 1;
    300:
      Val7 := 2;
    600:
      Val7 := 3;
    1200:
      Val7 := 4;
    2400:
      Val7 := 5;
    4800:
      Val7 := 6;
    9600:
      Val7 := 7;
  else
    SetApInt142(Arg5, 8903);
    exit;
  end;
  case Arg8 of
    0:
      Val8 := 0;
    1:
      Val8 := 1;
    2:
      Val8 := 3;
  else
    SetApInt142(Arg5, 8907);
    exit;
  end;
  Val10 := (Temp5 - 1);
  Val9 := (Temp6 - 5);
  Int1FlagValue := (Val9 + (((Val7 shl 5) + (Val8 shl 3)) + (Val10 shl 2)));
  Int1Buf2Index := shortint((PDataView(Arg5)^.Val and 7));
  Idx2 := Int1FlagIndex;
  intr(20, Registers(Int1FlagView));
  with PVariant5(Arg5)^ do
  begin
    ItemValue26 := Int1BufValue;
    ItemValue24 := Int1FlagValue;
    ItemValue27 := 0;
    ItemValue25 := 0;
    ItemCount13 := Arg7;
    ItemValue28 := Arg8;
    ItemValue29 := Arg9;
    ItemValue30 := Arg10;
  end;
end;
{ Get line. }
procedure iGetLine(Arg: pointer; var Arg3; var Arg5; var Arg7; var Arg9; Arg10: byte);
begin
  with PVariant6(Arg)^ do
  begin
    if (Arg10=0) then
    begin
      longint(Arg3) := ItemCount14;
      byte(Arg5) := ItemValue31;
      byte(Arg7) := ItemValue32;
      byte(Arg9) := ItemValue33;
      exit;
    end;
  end;
  longint(Arg3) := 0;
  byte(Arg7) := 5;
  byte(Arg9) := 1;
  SetApInt142(Arg, 18911);
end;
{ Set modem. }
procedure iSetModem(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
var ParamView2: TDataView absolute Arg8;
begin
  SetApInt142(ParamView2.Addr, 18911);
end;
{ Set ap int. }
procedure SetApInt14(Arg5: integer; Arg6: integer; var Arg8; var Arg10);
var ParamView3: TDataView absolute Arg6;
begin
  SetApInt142(ParamView3.Addr, 18911);
  byte(Arg8) := 0;
  byte(Arg10) := 0;
end;
{ Call the Serial BIOS. }
procedure ApInt14CallDos2(Arg8: pointer; var Arg10);
begin
  DigiNum3Index := 0;
  with PVariant7(Arg8)^ do
  begin
    Int1BufValue := 2;
    Int1Buf2Index := ItemField3;
    intr(20, Registers(Int1FlagView));
    if ((Int1BufValue and 7)=7) then
    begin
      byte(Arg10) := 255;
      SetApInt142(Arg8, 12923);
    end
    else
    begin
      byte(Arg10) := Int1FlagValue;
      ItemValue34 := Int1BufValue;
      if (ItemValue34<>0) then
        SetApInt142(Arg8, 12911);
    end;
  end;
end;
{ Call the Serial BIOS. }
procedure ApInt14CallDos3(Arg9: pointer; Arg10: byte);
begin
  DigiNum3Index := 0;
  with PVariant8(Arg9)^ do
  begin
    Int1FlagValue := Arg10;
    Int1BufValue := 1;
    Int1Buf2Index := ItemField4;
    intr(20, Registers(Int1FlagView));
    if ((Int1BufValue and 7)=7) then
      SetApInt142(Arg9, 12910)
    else
      ItemValue35 := Int1BufValue;
  end;
end;
{ Call the Serial BIOS. }
function iCharReady(var Arg10): boolean;
var Temp7: TVariantFieldRec3;
begin
  with TVariantFieldRec10(Arg10) do
  begin
    Temp7.Val6 := 3;
    Temp7.Idx := ItemField5;
    intr(20, Registers(Temp7.Temp));
    ItemValue36 := Temp7.Val5;
    ItemValue37 := Temp7.Val6;
  end;
  iCharReady := odd(Temp7.Val6);
end;
{ Call the Serial BIOS. }
function iTransReady(var Arg10): boolean;
begin
  with TVariantFieldRec11(Arg10) do
  begin
    Int1BufValue := 3;
    Int1Buf2Index := ItemField6;
    intr(20, Registers(Int1FlagView));
    ItemValue38 := Int1FlagValue;
    ItemValue39 := Int1BufValue;
  end;
  iTransReady := ((Int1BufValue and 64)=64);
end;
{ Run ap int. }
procedure RunApInt142(Arg9: integer; Arg10: integer);
var Temp8: TDataView absolute Arg10;
begin
  SetApInt142(Temp8.Addr, 18911);
end;
{ Run ap int. }
procedure RunApInt143(Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Run ap int. }
procedure RunApInt144(Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Run ap int. }
procedure RunApInt145(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Run ap int. }
procedure RunApInt146(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Set ap int. }
procedure SetApInt142(Arg9: pointer; Arg10: integer);
var Val11: byte absolute Arg10;
begin
  DigiNum3Index := Arg10;
  with PVariant2(Arg9)^ do
  begin
    if (longint(@RunApPort)<>ItemCount) then
    begin
      ItemField2(ItemCount2, Val11);
      if (ItemValue3<>0) then
        DigiNum3Word := (DigiNum3Word mod 10000);
    end;
  end;
end;
{ Get ap int. }
function GetApInt14(Arg10: pointer): byte;
begin
  ApInt14CallDos(Arg10);
  GetApInt14 := PDataView(Arg10)^.Val4;
end;
{ Get ap int. }
function GetApInt142(Arg10: pointer): byte;
begin
  ApInt14CallDos(Arg10);
  GetApInt142 := PDataView(Arg10)^.Val3;
end;
{ Run ap int. }
procedure RunApInt147(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
var ParamView3: TDataView absolute Arg6;
begin
  SetApInt142(ParamView3.Addr, 18911);
end;
{ Get ap int. }
function GetApInt143(Arg9: integer; Arg10: integer): boolean;
var Temp8: TDataView absolute Arg10;
begin
  SetApInt142(Temp8.Addr, 18911);
  GetApInt143 := false;
end;
{ Run ap int. }
procedure RunApInt148(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
var ParamView3: TDataView absolute Arg6;
begin
  SetApInt142(ParamView3.Addr, 18911);
end;
{ Get ap int. }
function GetApInt144(Arg9: integer; Arg10: integer): boolean;
var Temp8: TDataView absolute Arg10;
begin
  SetApInt142(Temp8.Addr, 18911);
  GetApInt144 := false;
end;
{ Run ap int. }
procedure RunApInt149(Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
var ParamView4: TDataView absolute Arg7;
begin
  SetApInt142(ParamView4.Addr, 18911);
end;
{ Buffer status. }
procedure iBufferStatus(Arg: integer; Arg2: integer; var Arg4; var Arg6; var Arg8; var Arg10);
begin
  word(Arg4) := 65535;
  word(Arg6) := 65535;
  integer(Arg8) := 0;
  integer(Arg10) := 0;
end;
{ Run ap int. }
procedure RunApInt1410(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
var ParamView2: TDataView absolute Arg8;
begin
  SetApInt142(ParamView2.Addr, 18911);
end;
{ Install the service routine. }
procedure SetApInt143;
begin
  IrqPLongPtr := @iInitPort;
  DigiNum2Ptr := @AllocateApInt14;
  IrqPLong2Ptr := @iDonePort;
  UtilLong10Ptr := @iSetLine;
  DigiLongPtr := @iGetLine;
  UtilLong11Ptr := @iSetModem;
  UtilLong12Ptr := @SetApInt14;
  RegFLongPtr := @ApInt14CallDos2;
  UILongPtr := @ApInt14CallDos3;
  UILong2Ptr := @iCharReady;
  DigiLong2Ptr := @iTransReady;
  KeysLong2Ptr := @RunApInt142;
  MainLongPtr := @RunApInt143;
  MainLong2Ptr := @RunApInt144;
  MainLong3Ptr := @RunApInt145;
  MainLong4Ptr := @RunApInt146;
  DigiLong3Ptr := @SetApInt142;
  ParityOptionsValue := 2;
  DigiLong4Ptr := @GetApInt14;
  DigiLong5Ptr := @GetApInt142;
  ComLong2Ptr := @RunApInt147;
  DigiLong6Ptr := @GetApInt143;
  ComLong3Ptr := @RunApInt148;
  DigiLong7Ptr := @GetApInt144;
  DigiLong8Ptr := @RunApInt149;
  DigiLong9Ptr := @iBufferStatus;
  DigiLong10Ptr := @RunApInt1410;
  DigiLong11Ptr := @RunApInt14;
end;
begin
  DigiLong12Ptr := @ApInt14CallDos3;
end.
