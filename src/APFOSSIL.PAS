{ FOSSIL communications services. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApFossil;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure fInitPort(var Arg; Arg2: byte; Arg3: integer; Arg4: integer; Arg5: byte; Arg6: byte; Arg7: byte; Arg8: integer;
  Arg9: integer;
  Arg10: integer);
procedure AllocateApFossil(var Arg7; Arg8: byte; Arg10: longint);
procedure fDonePort(var Arg10);
procedure SetApFossil3(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure fSetLine(Arg5: pointer; Arg7: longint; Arg8: byte; Arg9: byte; Arg10: byte);
procedure DispatchApFossil(Arg: pointer; var Arg3; var Arg5; var Arg7; var Arg9; Arg10: byte);
procedure SetApFossil4(var Arg8; Arg9: byte; Arg10: integer);
procedure SetApFossil5(Arg5: integer; Arg6: integer; var Arg8; var Arg10);
procedure fGetChar(Arg8: pointer; var Arg10);
procedure fPutChar(Arg9: pointer; Arg10: byte);
function fCharReady(Arg10: pointer): boolean;
function fTransReady(var Arg10): boolean;
procedure RunApFossil(Arg9: integer; Arg10: integer);
procedure RunApFossil2(Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApFossil3(Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApFossil4(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApFossil5(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure SetApFossil6(Arg9: pointer; Arg10: integer);
function GetApFossil2(Arg10: pointer): byte;
function GetApFossil3(Arg10: pointer): byte;
procedure SetApFossil7(Arg6: pointer; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
function GetApFossil4(var Arg10): boolean;
procedure SetApFossil8(var Arg6; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
function GetApFossil5(var Arg10): boolean;
procedure RunApFossil6(Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure SetApFossil9(Arg2: pointer; var Arg4; var Arg6; var Arg8; var Arg10);
procedure fBufferFlush(var Arg8; Arg9: byte; Arg10: byte);
procedure SetApFossil10;
implementation
uses ApInt14, ApPort, HeapUtil;
type
  TReadProc=procedure(Arg11: longint; var Arg12);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Addr: pointer);
    2: (Filler: array[1..22] of byte; Total2: longint);
    3: (Filler2: array[1..74] of byte; Temp: shortint);
    4: (Filler3: array[1..74] of byte; Val: byte);
    5: (Filler4: array[1..78] of byte; Val2: byte);
    6: (Filler5: array[1..80] of byte; Val3: byte);
    7: (Filler6: array[1..82] of byte; Val4: byte);
    8: (Filler7: array[1..84] of byte; Val5: byte);
    9: (Filler8: array[1..104] of byte; Val6: byte) end;
  TVariantFieldRec=record case word of 0: (Filler9: array[1..74] of byte; ItemField: shortint);
    1: (Filler10: array[1..80] of byte; ItemValue: byte);
    2: (Filler11: array[1..82] of byte; ItemValue2: byte) end;
  TVariantFieldRec2=record case word of 0: (Filler12: array[1..107] of byte; ItemValue3: byte);
    1: (Filler13: array[1..112] of byte; ItemField2: TReadProc);
    2: (Filler14: array[1..112] of byte; ItemCount: longint);
    3: (Filler15: array[1..116] of byte; ItemCount2: longint) end;
  TVariantFieldRec3=record case word of 0: (Filler16: array[1..74] of byte; ItemField3: shortint);
    1: (Filler17: array[1..104] of byte; ItemValue4: byte) end;
  TVariantFieldRec4=record case word of 0: (Filler18: array[1..74] of byte; ItemField4: shortint);
    1: (Filler19: array[1..84] of byte; ItemValue5: byte) end;
  TVariantFieldRec5=record case word of 0: (Filler20: array[1..2] of byte; ItemIndex: integer) end;
  TVariantFieldRec6=record case word of 0: (Filler21: array[1..74] of byte; ItemField5: shortint) end;
  TVariantFieldRec7=record case word of 0: (Filler22: array[1..2] of byte; ItemIndex2: integer);
    1: (Filler23: array[1..4] of byte; ItemWord: word);
    2: (Filler24: array[1..6] of byte; ItemIndex3: integer);
    3: (Filler25: array[1..8] of byte; ItemWord2: word);
    4: (Filler26: array[1..10] of byte; ItemIndex4: integer);
    5: (Filler27: array[1..22] of byte; ItemValue6: byte);
    6: (Filler28: array[1..26] of byte; ItemCount3: longint);
    7: (Filler29: array[1..30] of byte; ItemCount4: longint);
    8: (Filler30: array[1..38] of byte; ItemCount5: longint);
    9: (Filler31: array[1..42] of byte; ItemCount6: longint);
    10: (Filler32: array[1..46] of byte; ItemCount7: longint);
    11: (Filler33: array[1..54] of byte; ItemCount8: longint);
    12: (Filler34: array[1..58] of byte; ItemCount9: longint);
    13: (Filler35: array[1..62] of byte; ItemCount10: longint);
    14: (Filler36: array[1..66] of byte; ItemCount11: longint);
    15: (Filler37: array[1..74] of byte; ItemValue7: byte);
    16: (Filler38: array[1..78] of byte; ItemValue8: byte);
    17: (Filler39: array[1..81] of byte; ItemValue9: byte);
    18: (Filler40: array[1..82] of byte; ItemValue10: byte);
    19: (Filler41: array[1..84] of byte; ItemValue11: byte);
    20: (Filler42: array[1..85] of byte; ItemValue12: byte);
    21: (Filler43: array[1..86] of byte; ItemValue13: byte);
    22: (Filler44: array[1..87] of byte; ItemValue14: byte);
    23: (Filler45: array[1..88] of byte; ItemValue15: byte);
    24: (Filler46: array[1..89] of byte; ItemValue16: byte);
    25: (Filler47: array[1..90] of byte; ItemValue17: byte);
    26: (Filler48: array[1..91] of byte; ItemValue18: byte);
    27: (Filler49: array[1..93] of byte; ItemValue19: byte);
    28: (Filler50: array[1..94] of byte; ItemValue20: byte);
    29: (Filler51: array[1..96] of byte; ItemValue21: byte);
    30: (Filler52: array[1..97] of byte; ItemValue22: byte);
    31: (Filler53: array[1..98] of byte; ItemValue23: byte);
    32: (Filler54: array[1..100] of byte; ItemValue24: byte);
    33: (Filler55: array[1..102] of byte; ItemValue25: byte);
    34: (Filler56: array[1..104] of byte; ItemValue26: byte);
    35: (Filler57: array[1..105] of byte; ItemValue27: byte);
    36: (Filler58: array[1..107] of byte; ItemValue28: byte);
    37: (Filler59: array[1..108] of byte; ItemPtr: pointer);
    38: (Filler60: array[1..112] of byte; ItemPtr2: pointer);
    39: (Filler61: array[1..116] of byte; ItemCount12: longint);
    40: (Filler62: array[1..120] of byte; ItemPtr3: pointer) end;
  TVariantFieldRec8=record case word of 0: (Filler63: array[1..2] of byte; ItemIndex5: integer);
    1: (Filler64: array[1..78] of byte; ItemValue29: byte) end;
  TVariantFieldRec9=record case word of 0: (Filler65: array[1..22] of byte; ItemCount13: longint);
    1: (Filler66: array[1..96] of byte; ItemValue30: byte);
    2: (Filler67: array[1..97] of byte; ItemValue31: byte);
    3: (Filler68: array[1..98] of byte; ItemValue32: byte) end;
  TVariantFieldRec10=record case word of 0: (Filler69: array[1..22] of byte; ItemCount14: longint);
    1: (Filler70: array[1..96] of byte; ItemValue33: byte);
    2: (Filler71: array[1..97] of byte; ItemValue34: byte);
    3: (Filler72: array[1..98] of byte; ItemValue35: byte) end;
  TVariantFieldRec11=record case word of 0: (Filler73: array[1..74] of byte; ItemField6: shortint);
    1: (Filler74: array[1..82] of byte; ItemValue36: byte) end;
  TVariantFieldRec12=record case word of 0: (Filler75: array[1..74] of byte; ItemField7: shortint);
    1: (Filler76: array[1..80] of byte; ItemValue37: byte);
    2: (Filler77: array[1..82] of byte; ItemValue38: byte) end;
  TVariantFieldRec13=record case word of 0: (Filler78: array[1..74] of byte; ItemField8: shortint);
    1: (Filler79: array[1..80] of byte; ItemValue39: byte);
    2: (Filler80: array[1..82] of byte; ItemValue40: byte) end;
  TVariantFieldRec14=record case word of 0: (Filler81: array[1..74] of byte; ItemField9: shortint);
    1: (Filler82: array[1..80] of byte; ItemValue41: byte);
    2: (Filler83: array[1..82] of byte; ItemValue42: byte) end;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
  PVariant3=^TVariantFieldRec3;
  PVariant4=^TVariantFieldRec5;
  PVariant5=^TVariantFieldRec7;
  PVariant6=^TVariantFieldRec8;
  PVariant7=^TVariantFieldRec9;
  PVariant8=^TVariantFieldRec10;
  PVariant9=^TVariantFieldRec11;
  PVariant10=^TVariantFieldRec12;
  PVariant11=^TVariantFieldRec13;
var
  PortNumBuffer: array[0..16379] of longint absolute PortNum;
  FossFlagValue: byte absolute FossFlag;
  FossFlag2Value: byte absolute FossFlag2;
  ParityOptionsValue: byte absolute ParityOptions;
  DigiFlagValue: byte absolute DigiFlag;
  DigiFlag2Value: byte absolute DigiFlag2;
  FossFlag3Value: byte absolute FossFlag3;
  FossFlag4Value: byte absolute FossFlag4;
  UtilNum2Index: integer absolute UtilNum2;
  UtilLongIndex: integer absolute UtilLong;
  FossFlag3Index: integer absolute FossFlag3;
  FossNumIndex: integer absolute FossNum;
  FossNum2Index: integer absolute FossNum2;
  FossBufIndex: integer absolute FossBuf;
  FossNum4Index: integer absolute FossNum4;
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
  FossLongWord: word absolute FossLong;
  FossNum3Word: word absolute FossNum3;
  DigiNum3Word: word absolute DigiNum3;
{$F+}
procedure ApFossilCallDos(var Arg10); forward;
procedure SetApFossil(Arg10: pointer); forward;
procedure SetApFossil2(Arg8: pointer; var Arg10); forward;
function GetApFossil(Arg8: longint; var Arg10): boolean; forward;
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Call the Serial BIOS. }
procedure ApFossilCallDos(var Arg10);
begin
  intr(20, Registers(TByteArray20(Arg10)));
end;
{ Set the FOSSIL driver. }
procedure SetApFossil(Arg10: pointer);
begin
  with PVariant(Arg10)^ do
  begin
    FossFlag4Value := 3;
    FossBufIndex := ItemField;
    ApFossilCallDos(FossFlag3Value);
    ItemValue := (FossFlag3Value and FossFlag2Value);
    ItemValue2 := (FossFlag4Value and FossFlagValue);
  end;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil2(Arg8: pointer; var Arg10);
begin
  FossNum3Word := seg(Arg10);
  FossLongWord := ofs(byte(Arg10));
  FossFlag4Value := 27;
  FossNum2Index := 19;
  FossBufIndex := PDataView(Arg8)^.Temp;
  ApFossilCallDos(FossFlag3Value);
end;
{ Install the service routine. }
procedure AllocateApFossil(var Arg7; Arg8: byte; Arg10: longint);
var Val7: byte;
  Val8: byte;
  Temp2: shortint absolute Arg8;
begin
  DigiNum3Index := 0;
  if (Temp2>7) then
    DigiNum3Index := 8900
  else
  begin
    FossFlag4Value := 4;
    FossNumIndex := 0;
    FossBufIndex := Temp2;
    ApFossilCallDos(FossFlag3Value);
    if (FossFlag3Index<>6484) then
      DigiNum3Index := 2950
    else
    begin
      if (not TryGetMem(Arg7, 136)) then
        DigiNum3Index := 8
      else
      begin
        with PVariant5(pointer(Arg7))^ do
        begin
          Val7 := 0;
          Val8 := 1;
          while ((Val7=0) and (Val8<=36)) do
          begin
            if (PortNumBuffer[Val8]=0) then
            begin
              ItemValue8 := Val8;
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
            ItemValue7 := Arg8;
            ItemValue9 := 0;
            ItemValue11 := 0;
            ItemValue12 := 0;
            ItemValue13 := 0;
            ItemValue14 := DigiFlagValue;
            ItemValue15 := DigiFlag2Value;
            ItemValue25 := 0;
            ItemValue26 := 0;
            ItemValue27 := 0;
            ItemValue24 := 0;
            ItemIndex2 := (UtilLongIndex + UtilNum2Index);
            ItemValue19 := 0;
            ItemValue16 := 0;
            ItemValue17 := 1;
            ItemValue18 := 0;
            ItemValue10 := 0;
            ItemPtr := @fDonePort;
            ItemPtr2 := @RunApPort;
            ItemCount12 := 0;
            ItemPtr3 := @GetApPort7;
            ItemValue28 := 0;
            ItemCount3 := 0;
            ItemCount4 := 0;
            ItemCount5 := 0;
            ItemWord := 65535;
            ItemIndex3 := 0;
            ItemCount6 := 0;
            ItemCount7 := 0;
            ItemCount8 := 0;
            ItemWord2 := 65535;
            ItemIndex4 := 0;
            ItemValue20 := 0;
            ItemCount9 := 0;
            ItemCount10 := 0;
            ItemCount11 := 0;
            DispatchApFossil(pointer(Arg7), ItemValue6, ItemValue21, ItemValue22, ItemValue23, 1);
          end;
        end;
      end;
    end;
  end;
end;
{ Init port. }
procedure fInitPort(var Arg; Arg2: byte; Arg3: integer; Arg4: integer; Arg5: byte; Arg6: byte; Arg7: byte; Arg8: integer;
  Arg9: integer;
  Arg10: integer);
var Temp3: TDataView absolute Arg9;
  Temp4: TDataView absolute Arg4;
begin
  DigiNum3Index := 0;
  AllocateApFossil(Arg, Arg2, Temp3.Total);
  if (DigiNum3Index<>0) then exit;
  with PVariant6(pointer(Arg))^ do
  begin
    fSetLine(pointer(Arg), Temp4.Total, Arg5, Arg6, Arg7);
    if (DigiNum3Index<>0) then
    begin
      ReleaseMem(Arg, 136);
      PortNumBuffer[ItemValue29] := 0;
    end;
    ItemIndex5 := Arg10;
  end;
end;
{ Done port. }
procedure fDonePort(var Arg10);
var Idx: integer;
begin
  DigiNum3Index := 0;
  if (longint(Arg10)=0) then exit;
  Idx := PDataView(pointer(Arg10))^.Val2;
  FossFlag4Value := 5;
  FossBufIndex := PDataView(pointer(Arg10))^.Temp;
  ApFossilCallDos(FossFlag3Value);
  ReleaseMem(Arg10, 136);
  longint(Arg10) := 0;
  PortNumBuffer[Idx] := 0;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil3(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
  DigiNum3Index := 18911;
end;
{ Return the FOSSIL driver. }
function GetApFossil(Arg8: longint; var Arg10): boolean;
var ParamView: integer absolute Arg8;
begin
  GetApFossil := true;
  case ParamView of
    300:
      byte(Arg10) := 2;
    600:
      byte(Arg10) := 3;
    1200:
      byte(Arg10) := 4;
    2400:
      byte(Arg10) := 5;
    4800:
      byte(Arg10) := 6;
    9600:
      byte(Arg10) := 7;
    19200:
      byte(Arg10) := 0;
  else
    if (Arg8=38400) then
      byte(Arg10) := 1
    else
    begin
      byte(Arg10) := 0;
      GetApFossil := false;
    end;
  end;
end;
{ Set line. }
procedure fSetLine(Arg5: pointer; Arg7: longint; Arg8: byte; Arg9: byte; Arg10: byte);
var Val7: byte;
  Val8: byte;
  Val9: byte;
  Val10: byte;
  Idx2: integer;
  Temp5: shortint absolute Arg10;
  Temp6: shortint absolute Arg9;
begin
  DigiNum3Index := 0;
  FossFlag4Value := 0;
  if (Arg7=0) then
  begin
    if GetApFossil(PDataView(Arg5)^.Total2, Val7) then;
  end
  else
  begin
    if (not GetApFossil(Arg7, Val7)) then
    begin
      SetApFossil6(Arg5, 8903);
      exit;
    end;
  end;
  case Arg8 of
    0:
      Val8 := 0;
    1:
      Val8 := 1;
    2:
      Val8 := 3;
  else
    SetApFossil6(Arg5, 8907);
    exit;
  end;
  Val10 := (Temp5 - 1);
  Val9 := (Temp6 - 5);
  FossFlag3Value := (Val9 + (((Val7 shl 5) + (Val8 shl 3)) + (Val10 shl 2)));
  FossBufIndex := shortint((PDataView(Arg5)^.Val and 7));
  Idx2 := FossFlag3Index;
  ApFossilCallDos(FossFlag3Value);
  if (Idx2=FossFlag3Index) then
    SetApFossil6(Arg5, 8900)
  else
  begin
    with PVariant7(Arg5)^ do
    begin
      if (Arg7<>0) then
        ItemCount13 := Arg7;
      ItemValue30 := Arg8;
      ItemValue31 := Arg9;
      ItemValue32 := Arg10;
    end;
  end;
end;
{ Dispatch the FOSSIL driver. }
procedure DispatchApFossil(Arg: pointer; var Arg3; var Arg5; var Arg7; var Arg9; Arg10: byte);
var Val7: byte;
  Buf2: array[1..18] of byte;
  Val11: byte absolute Buf2;
begin
  with PVariant8(Arg)^ do
  begin
    if (Arg10=0) then
    begin
      longint(Arg3) := ItemCount14;
      byte(Arg5) := ItemValue33;
      byte(Arg7) := ItemValue34;
      byte(Arg9) := ItemValue35;
      exit;
    end;
  end;
  SetApFossil2(Arg, Val11);
  case (Val7 shr 5) of
    2:
      longint(Arg3) := 300;
    3:
      longint(Arg3) := 600;
    4:
      longint(Arg3) := 1200;
    5:
      longint(Arg3) := 2400;
    6:
      longint(Arg3) := 4800;
    7:
      longint(Arg3) := 9600;
    0:
      longint(Arg3) := 19200;
    1:
      longint(Arg3) := 38400;
  end;
  byte(Arg5) := 0;
  byte(Arg7) := 8;
  byte(Arg9) := 1;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil4(var Arg8; Arg9: byte; Arg10: integer);
begin
  with TDataView(Arg8) do
  begin
    FossFlag4Value := 6;
    FossFlag3Value := Arg9;
    FossBufIndex := Temp;
  end;
  ApFossilCallDos(FossFlag3Value);
end;
{ Set the FOSSIL driver. }
procedure SetApFossil5(Arg5: integer; Arg6: integer; var Arg8; var Arg10);
var ParamView2: TDataView absolute Arg6;
begin
  SetApFossil6(ParamView2.Addr, 18911);
  byte(Arg8) := 0;
  byte(Arg10) := 0;
end;
{ Get char. }
procedure fGetChar(Arg8: pointer; var Arg10);
begin
  DigiNum3Index := 0;
  with PVariant9(Arg8)^ do
  begin
    if fCharReady(Arg8) then
    begin
      FossFlag4Value := 2;
      FossBufIndex := ItemField6;
      ApFossilCallDos(FossFlag3Value);
      if ((FossFlag4Value and 7)=7) then
      begin
        byte(Arg10) := 255;
        SetApFossil6(Arg8, 12923);
      end
      else
      begin
        byte(Arg10) := FossFlag3Value;
        ItemValue36 := (FossFlag4Value and FossFlagValue);
      end;
      exit;
    end;
  end;
  SetApFossil6(Arg8, 12922);
end;
{ Put char. }
procedure fPutChar(Arg9: pointer; Arg10: byte);
begin
  DigiNum3Index := 0;
  with PVariant10(Arg9)^ do
  begin
    FossFlag3Value := Arg10;
    if FlagIsSet(FossNum4Index, 8192) then
      FossFlag4Value := 1
    else
      FossFlag4Value := 11;
    FossBufIndex := ItemField7;
    ApFossilCallDos(FossFlag3Value);
    if ((not FlagIsSet(FossNum4Index, 8192)) and (FossFlag3Index=0)) then
      SetApFossil6(Arg9, 12921)
    else
    begin
      ItemValue37 := (FossFlag3Value and FossFlag2Value);
      ItemValue38 := (FossFlag4Value and FossFlagValue);
    end;
  end;
end;
{ Char ready. }
function fCharReady(Arg10: pointer): boolean;
begin
  with PVariant11(Arg10)^ do
  begin
    FossFlag4Value := 3;
    FossBufIndex := ItemField8;
    ApFossilCallDos(FossFlag3Value);
    ItemValue39 := (FossFlag3Value and FossFlag2Value);
    ItemValue40 := (FossFlag4Value and FossFlagValue);
  end;
  fCharReady := odd(FossFlag4Value);
end;
{ Trans ready. }
function fTransReady(var Arg10): boolean;
begin
  with TVariantFieldRec14(Arg10) do
  begin
    FossFlag4Value := 3;
    FossBufIndex := ItemField9;
    ApFossilCallDos(FossFlag3Value);
    ItemValue41 := (FossFlag3Value and FossFlag2Value);
    ItemValue42 := (FossFlag4Value and FossFlagValue);
  end;
  fTransReady := ((FossFlag4Value and 32)=32);
end;
{ Call the FOSSIL driver. }
procedure RunApFossil(Arg9: integer; Arg10: integer);
var Temp7: TDataView absolute Arg10;
begin
  SetApFossil6(Temp7.Addr, 18911);
end;
{ Call the FOSSIL driver. }
procedure RunApFossil2(Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Call the FOSSIL driver. }
procedure RunApFossil3(Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Call the FOSSIL driver. }
procedure RunApFossil4(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Call the FOSSIL driver. }
procedure RunApFossil5(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Set the FOSSIL driver. }
procedure SetApFossil6(Arg9: pointer; Arg10: integer);
var Val12: byte absolute Arg10;
begin
  DigiNum3Index := Arg10;
  with PVariant2(Arg9)^ do
  begin
    if (longint(@RunApPort)<>ItemCount) then
    begin
      ItemField2(ItemCount2, Val12);
      if (ItemValue3<>0) then
        DigiNum3Word := (DigiNum3Word mod 10000);
    end;
  end;
end;
{ Return the FOSSIL driver. }
function GetApFossil2(Arg10: pointer): byte;
begin
  SetApFossil(Arg10);
  GetApFossil2 := PDataView(Arg10)^.Val4;
end;
{ Return the FOSSIL driver. }
function GetApFossil3(Arg10: pointer): byte;
begin
  SetApFossil(Arg10);
  GetApFossil3 := PDataView(Arg10)^.Val3;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil7(Arg6: pointer; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
begin
  DigiNum3Index := 0;
  with PVariant3(Arg6)^ do
  begin
    if (Arg7<>0) then
    begin
      if ((Arg10 and 10)<>10) then
      begin
        SetApFossil6(Arg6, 8904);
        exit;
      end;
      FossFlag4Value := 15;
      FossFlag3Value := 2;
      FossBufIndex := ItemField3;
      ApFossilCallDos(FossFlag3Value);
      ItemValue4 := 1;
    end
    else
    begin
      FossFlag4Value := 15;
      FossFlag3Value := 0;
      FossBufIndex := ItemField3;
      ApFossilCallDos(FossFlag3Value);
      ItemValue4 := 0;
    end;
  end;
end;
{ Return the FOSSIL driver. }
function GetApFossil4(var Arg10): boolean;
var padL: array[1..4] of byte;
begin
  if (TDataView(Arg10).Val6=1) then
    GetApFossil4 := true
  else
    GetApFossil4 := false;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil8(var Arg6; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
var Val12: byte absolute Arg10;
begin
  DigiNum3Index := 0;
  with TVariantFieldRec4(Arg6) do
  begin
    if (Arg7<>0) then
    begin
      if FlagIsSet(Arg10, 2) then
        FossFlag3Value := 1
      else
        FossFlag3Value := 0;
      if FlagIsSet(Arg10, 1) then
        FossFlag3Value := (FossFlag3Value or 8);
      FossFlag4Value := 15;
      FossBufIndex := ItemField4;
      ApFossilCallDos(FossFlag3Value);
      ItemValue5 := Val12;
    end
    else
    begin
      FossFlag4Value := 15;
      FossFlag3Value := 0;
      FossBufIndex := ItemField4;
      ApFossilCallDos(FossFlag3Value);
      ItemValue5 := 0;
    end;
  end;
end;
{ Return the FOSSIL driver. }
function GetApFossil5(var Arg10): boolean;
var padL: array[1..4] of byte;
begin
  if (TDataView(Arg10).Val5<>0) then
    GetApFossil5 := true
  else
    GetApFossil5 := false;
end;
{ Call the FOSSIL driver. }
procedure RunApFossil6(Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
var ParamView3: TDataView absolute Arg7;
begin
  SetApFossil6(ParamView3.Addr, 18911);
end;
{ Set the FOSSIL driver. }
procedure SetApFossil9(Arg2: pointer; var Arg4; var Arg6; var Arg8; var Arg10);
var Buf3: array[1..5] of byte;
  Idx3: integer absolute Buf3;
  Num7: word absolute Buf3;
  Idx4: integer;
  Num8: word absolute Idx4;
  Idx5: integer;
  Idx6: integer;
  Buf2: array[1..8] of byte;
  Val11: byte absolute Buf2;
  Idx7: integer;
  Idx8: integer;
  Buf4: array[1..4] of byte;
  Idx9: integer absolute Buf4;
  Num9: word absolute Buf4;
begin
  SetApFossil2(Arg2, Val11);
  with PVariant4(Arg2)^ do
  begin
    integer(Arg4) := Idx5;
    if ((ItemIndex and 16384)=16384) then
    begin
      Idx8 := Idx3;
      if (FlagIsSet(ItemIndex, 32768) and ((Idx4 - 1)=Idx8)) then
        Idx8 := Idx4;
      integer(Arg6) := Idx8;
    end
    else
    begin
      if (Idx4=0) then
        word(Arg6) := 65535
      else
      begin
        Idx9 := ((longint(Num7) * 100) div Num8);
        if (Num9>90) then
          word(Arg6) := 65535
        else
          integer(Arg6) := 0;
      end;
    end;
    integer(Arg8) := (Idx6 - Idx5);
    Idx7 := (Idx4 - Idx3);
    if (FlagIsSet(ItemIndex, 32768) and (Idx7=1)) then
      Idx7 := 0;
  end;
  integer(Arg10) := Idx7;
end;
{ Buffer flush. }
procedure fBufferFlush(var Arg8; Arg9: byte; Arg10: byte);
begin
  with TVariantFieldRec6(Arg8) do
  begin
    if (Arg9<>0) then
    begin
      FossFlag4Value := 10;
      FossBufIndex := ItemField5;
      ApFossilCallDos(FossFlag3Value);
    end;
    if (Arg10<>0) then
    begin
      FossFlag4Value := 9;
      FossBufIndex := ItemField5;
      ApFossilCallDos(FossFlag3Value);
    end;
  end;
end;
{ Install the service routine. }
procedure SetApFossil10;
begin
  IrqPLongPtr := @fInitPort;
  DigiNum2Ptr := @AllocateApFossil;
  IrqPLong2Ptr := @fDonePort;
  UtilLong10Ptr := @fSetLine;
  DigiLongPtr := @DispatchApFossil;
  UtilLong11Ptr := @SetApFossil4;
  UtilLong12Ptr := @SetApFossil5;
  RegFLongPtr := @fGetChar;
  UILongPtr := @fPutChar;
  UILong2Ptr := @fCharReady;
  DigiLong2Ptr := @fTransReady;
  KeysLong2Ptr := @RunApFossil;
  MainLongPtr := @RunApFossil2;
  MainLong2Ptr := @RunApFossil3;
  MainLong3Ptr := @RunApFossil4;
  MainLong4Ptr := @RunApFossil5;
  DigiLong3Ptr := @SetApFossil6;
  ParityOptionsValue := 3;
  DigiLong4Ptr := @GetApFossil2;
  DigiLong5Ptr := @GetApFossil3;
  ComLong2Ptr := @SetApFossil7;
  DigiLong6Ptr := @GetApFossil4;
  ComLong3Ptr := @SetApFossil8;
  DigiLong7Ptr := @GetApFossil5;
  DigiLong8Ptr := @RunApFossil6;
  DigiLong9Ptr := @SetApFossil9;
  DigiLong10Ptr := @fBufferFlush;
  DigiLong11Ptr := @SetApFossil3;
end;
begin
  DigiLong12Ptr := @fPutChar;
end.
