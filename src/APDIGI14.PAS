{ Digi serial communications services. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApDigi14;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure FreeApDigi14(var Arg; Arg2: byte; Arg3: integer; Arg4: integer; Arg5: byte; Arg6: byte; Arg7: byte; Arg8:
  integer; Arg9: integer;
  Arg10: integer);
procedure AllocateApDigi14(var Arg7; Arg8: byte; Arg10: longint);
procedure dDonePort(var Arg10);
procedure RunApDigi14(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure DispatchApDigi14(Arg5: pointer; Arg7: longint; Arg8: byte; Arg9: byte; Arg10: byte);
procedure DispatchApDigi142(Arg: pointer; var Arg3; var Arg5; var Arg7; var Arg9; Arg10: byte);
procedure ApDigi14CallDos2(var Arg8; Arg9: byte; Arg10: byte);
procedure ApDigi14CallDos3(var Arg6; var Arg8; var Arg10);
procedure SetApDigi14(Arg8: pointer; var Arg10);
procedure SetApDigi142(Arg9: pointer; Arg10: byte);
function ApDigi14CallDos4(var Arg10): boolean;
function ApDigi14CallDos5(var Arg10): boolean;
procedure ApDigi14CallDos6(var Arg10);
procedure RunApDigi142(Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApDigi143(Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApDigi144(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure RunApDigi145(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
procedure SetApDigi143(Arg9: pointer; Arg10: integer);
function GetApDigi142(Arg10: pointer): byte;
function GetApDigi143(Arg10: pointer): byte;
procedure ApDigi14CallDos7(Arg6: pointer; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
function GetApDigi144(var Arg10): boolean;
procedure ApDigi14CallDos8(Arg6: pointer; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
function GetApDigi145(var Arg10): boolean;
procedure ApDigi14CallDos9(Arg7: pointer; Arg8: byte; Arg9: byte; Arg10: byte);
procedure SetApDigi144(Arg2: pointer; var Arg4; var Arg6; var Arg8; var Arg10);
procedure ApDigi14CallDos10(Arg8: pointer; Arg9: byte; Arg10: byte);
procedure SetApDigi145;
implementation
uses ApFossil, ApPort, HeapUtil;
type
  TReadProc=procedure(Arg11: longint; var Arg12);
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Filler: array[1..4] of byte; Idx: integer);
    2: (Filler2: array[1..22] of byte; Total2: longint);
    3: (Filler3: array[1..74] of byte; Temp: shortint);
    4: (Filler4: array[1..78] of byte; Val: byte);
    5: (Filler5: array[1..80] of byte; Val2: byte);
    6: (Filler6: array[1..82] of byte; Val3: byte);
    7: (Filler7: array[1..84] of byte; Val4: byte);
    8: (Filler8: array[1..104] of byte; Val5: byte) end;
  TVariantFieldRec=record case word of 0: (Filler9: array[1..74] of byte; ItemField: shortint);
    1: (Filler10: array[1..80] of byte; ItemValue: byte);
    2: (Filler11: array[1..82] of byte; ItemValue2: byte) end;
  TVariantFieldRec2=record case word of 0: (Filler12: array[1..74] of byte; ItemField2: shortint);
    1: (Filler13: array[1..80] of byte; ItemValue3: byte);
    2: (Filler14: array[1..82] of byte; ItemValue4: byte) end;
  TVariantFieldRec3=record case word of 0: (Filler15: array[1..74] of byte; ItemField3: shortint);
    1: (Filler16: array[1..80] of byte; ItemValue5: byte);
    2: (Filler17: array[1..82] of byte; ItemValue6: byte) end;
  TVariantFieldRec4=record case word of 0: (Filler18: array[1..107] of byte; ItemValue7: byte);
    1: (Filler19: array[1..112] of byte; ItemField4: TReadProc);
    2: (Filler20: array[1..112] of byte; ItemCount: longint);
    3: (Filler21: array[1..116] of byte; ItemCount2: longint) end;
  TVariantFieldRec5=record case word of 0: (Filler22: array[1..4] of byte; ItemWord: word);
    1: (Filler23: array[1..8] of byte; ItemWord2: word);
    2: (Filler24: array[1..74] of byte; ItemField5: shortint);
    3: (Filler25: array[1..84] of byte; ItemValue8: byte);
    4: (Filler26: array[1..104] of byte; ItemValue9: byte) end;
  TVariantFieldRec6=record case word of 0: (Filler27: array[1..4] of byte; ItemWord3: word);
    1: (Filler28: array[1..8] of byte; ItemWord4: word);
    2: (Filler29: array[1..74] of byte; ItemField6: shortint);
    3: (Filler30: array[1..84] of byte; ItemValue10: byte);
    4: (Filler31: array[1..104] of byte; ItemValue11: byte) end;
  TVariantFieldRec7=record case word of 0: (Filler32: array[1..74] of byte; ItemField7: shortint) end;
  TVariantFieldRec8=record case word of 0: (Filler33: array[1..74] of byte; ItemField8: shortint) end;
  TVariantFieldRec9=record case word of 0: (ItemValue12: byte) end;
  TVariantFieldRec10=record case word of 0: (Filler34: array[1..2] of byte; ItemIndex: integer);
    1: (Filler35: array[1..4] of byte; ItemWord5: word);
    2: (Filler36: array[1..4] of byte; ItemIndex2: integer);
    3: (Filler37: array[1..6] of byte; ItemIndex3: integer);
    4: (Filler38: array[1..8] of byte; ItemWord6: word);
    5: (Filler39: array[1..8] of byte; ItemIndex4: integer);
    6: (Filler40: array[1..10] of byte; ItemIndex5: integer);
    7: (Filler41: array[1..26] of byte; ItemCount3: longint);
    8: (Filler42: array[1..30] of byte; ItemCount4: longint);
    9: (Filler43: array[1..38] of byte; ItemCount5: longint);
    10: (Filler44: array[1..42] of byte; ItemCount6: longint);
    11: (Filler45: array[1..46] of byte; ItemCount7: longint);
    12: (Filler46: array[1..54] of byte; ItemCount8: longint);
    13: (Filler47: array[1..58] of byte; ItemCount9: longint);
    14: (Filler48: array[1..62] of byte; ItemCount10: longint);
    15: (Filler49: array[1..66] of byte; ItemCount11: longint);
    16: (Filler50: array[1..74] of byte; ItemValue13: byte);
    17: (Filler51: array[1..74] of byte; ItemField9: shortint);
    18: (Filler52: array[1..78] of byte; ItemValue14: byte);
    19: (Filler53: array[1..81] of byte; ItemValue15: byte);
    20: (Filler54: array[1..82] of byte; ItemValue16: byte);
    21: (Filler55: array[1..84] of byte; ItemValue17: byte);
    22: (Filler56: array[1..85] of byte; ItemValue18: byte);
    23: (Filler57: array[1..86] of byte; ItemValue19: byte);
    24: (Filler58: array[1..87] of byte; ItemValue20: byte);
    25: (Filler59: array[1..88] of byte; ItemValue21: byte);
    26: (Filler60: array[1..89] of byte; ItemValue22: byte);
    27: (Filler61: array[1..90] of byte; ItemValue23: byte);
    28: (Filler62: array[1..91] of byte; ItemValue24: byte);
    29: (Filler63: array[1..93] of byte; ItemValue25: byte);
    30: (Filler64: array[1..94] of byte; ItemValue26: byte);
    31: (Filler65: array[1..100] of byte; ItemValue27: byte);
    32: (Filler66: array[1..102] of byte; ItemValue28: byte);
    33: (Filler67: array[1..104] of byte; ItemValue29: byte);
    34: (Filler68: array[1..105] of byte; ItemValue30: byte);
    35: (Filler69: array[1..107] of byte; ItemValue31: byte);
    36: (Filler70: array[1..108] of byte; ItemPtr: pointer);
    37: (Filler71: array[1..112] of byte; ItemPtr2: pointer);
    38: (Filler72: array[1..116] of byte; ItemCount12: longint);
    39: (Filler73: array[1..120] of byte; ItemPtr3: pointer) end;
  TVariantFieldRec11=record case word of 0: (Filler74: array[1..2] of byte; ItemIndex6: integer);
    1: (Filler75: array[1..74] of byte; ItemField10: shortint);
    2: (Filler76: array[1..78] of byte; ItemValue32: byte) end;
  TVariantFieldRec12=record case word of 0: (Filler77: array[1..22] of byte; ItemCount13: longint);
    1: (Filler78: array[1..80] of byte; ItemValue33: byte);
    2: (Filler79: array[1..82] of byte; ItemValue34: byte);
    3: (Filler80: array[1..96] of byte; ItemValue35: byte);
    4: (Filler81: array[1..97] of byte; ItemValue36: byte);
    5: (Filler82: array[1..98] of byte; ItemValue37: byte) end;
  TVariantFieldRec13=record case word of 0: (Filler83: array[1..22] of byte; ItemCount14: longint);
    1: (Filler84: array[1..74] of byte; ItemField11: shortint);
    2: (Filler85: array[1..96] of byte; ItemValue38: byte);
    3: (Filler86: array[1..97] of byte; ItemValue39: byte);
    4: (Filler87: array[1..98] of byte; ItemValue40: byte) end;
  TVariantFieldRec14=record case word of 0: (Filler88: array[1..74] of byte; ItemField12: shortint);
    1: (Filler89: array[1..80] of byte; ItemValue41: byte);
    2: (Filler90: array[1..81] of byte; ItemValue42: byte);
    3: (Filler91: array[1..82] of byte; ItemValue43: byte) end;
  TVariantFieldRec15=record case word of 0: (Filler92: array[1..74] of byte; ItemField13: shortint);
    1: (Filler93: array[1..80] of byte; ItemValue44: byte);
    2: (Filler94: array[1..82] of byte; ItemValue45: byte) end;
  TVariantFieldRec16=record case word of 0: (Filler95: array[1..74] of byte; ItemField14: shortint);
    1: (Filler96: array[1..82] of byte; ItemValue46: byte);
    2: (Filler97: array[1..89] of byte; ItemValue47: byte) end;
  TVariantFieldRec17=record case word of 0: (Filler98: array[1..74] of byte; ItemField15: shortint);
    1: (Filler99: array[1..80] of byte; ItemValue48: byte);
    2: (Filler100: array[1..82] of byte; ItemValue49: byte) end;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec4;
  PVariant3=^TVariantFieldRec5;
  PVariant4=^TVariantFieldRec6;
  PVariant5=^TVariantFieldRec7;
  PVariant6=^TVariantFieldRec8;
  PVariant7=^TVariantFieldRec9;
  PVariant8=^TVariantFieldRec10;
  PVariant9=^TVariantFieldRec11;
  PVariant10=^TVariantFieldRec12;
  PVariant11=^TVariantFieldRec13;
  PVariant12=^TVariantFieldRec16;
  PVariant13=^TVariantFieldRec17;
var
  PortNumBuffer: array[0..16379] of longint absolute PortNum;
  ParityOptionsValue: byte absolute ParityOptions;
  DigiFlagValue: byte absolute DigiFlag;
  DigiFlag2Value: byte absolute DigiFlag2;
  DigiFlag3Value: byte absolute DigiFlag3;
  DigiFlag4Value: byte absolute DigiFlag4;
  DigiFlag5Value: byte absolute DigiFlag5;
  DigiFlag6Value: byte absolute DigiFlag6;
  DigiFlag7Value: byte absolute DigiFlag7;
  DigiFlag8Value: byte absolute DigiFlag8;
  DigiBuf2Value: byte absolute DigiBuf2;
  UtilNumIndex: integer absolute UtilNum;
  UtilLongIndex: integer absolute UtilLong;
  DigiFlag3Index: integer absolute DigiFlag3;
  DigiFlag5Index: integer absolute DigiFlag5;
  DigiFlag7Index: integer absolute DigiFlag7;
  DigiFlag9Index: integer absolute DigiFlag9;
  DigiNumIndex: integer absolute DigiNum;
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
  DigiFlag3View: TByteArray20 absolute DigiFlag3;
{$F+}
procedure ApDigi14CallDos(Arg10: pointer); forward;
function GetApDigi14(Arg8: longint; var Arg10): boolean; forward;
{ Flag is set. }
function FlagIsSet(a, b: word): boolean; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Call the Serial BIOS. }
procedure ApDigi14CallDos(Arg10: pointer);
begin
  with PVariant(Arg10)^ do
  begin
    DigiFlag4Value := 3;
    DigiFlag9Index := ItemField;
    intr(20, Registers(DigiFlag3View));
    ItemValue := DigiFlag3Value;
    ItemValue2 := DigiFlag4Value;
  end;
end;
{ Install the service routine. }
procedure AllocateApDigi14(var Arg7; Arg8: byte; Arg10: longint);
var Val6: byte;
  Val7: byte;
  Temp2: shortint absolute Arg8;
  padL: array[1..2] of byte;
begin
  DigiNum3Index := 0;
  DigiFlag4Value := 6;
  DigiFlag3Value := 1;
  DigiFlag9Index := Temp2;
  DigiFlag7Index := 255;
  intr(20, Registers(DigiFlag3View));
  if (DigiFlag7Index=255) then
    DigiNum3Index := 8900
  else
  begin
    if (DigiFlag4Value=255) then
      DigiNum3Index := 2960;
  end;
  if (DigiNum3Index=0) then
  begin
    if (not TryGetMem(Arg7, 136)) then
      DigiNum3Index := 8
    else
    begin
      with PVariant8(pointer(Arg7))^ do
      begin
        Val6 := 0;
        Val7 := 1;
        while ((Val6=0) and (Val7<=36)) do
        begin
          if (PortNumBuffer[Val7]=0) then
          begin
            ItemValue14 := Val7;
            PortNumBuffer[Val7] := longint(Arg7);
            Val6 := 1;
          end
          else
            inc(Val7);
        end;
        if (Val6=0) then
        begin
          ReleaseMem(Arg7, 136);
          DigiNum3Index := 2900;
          exit;
        end;
        ItemValue13 := Arg8;
        ItemValue15 := 0;
        ItemValue17 := 0;
        ItemValue18 := 0;
        ItemValue19 := 0;
        ItemValue20 := DigiFlagValue;
        ItemValue21 := DigiFlag2Value;
        ItemValue28 := 0;
        ItemValue29 := 0;
        ItemValue30 := 0;
        ItemValue27 := 0;
        ItemIndex := (UtilLongIndex or UtilNumIndex);
        ItemValue25 := 0;
        ItemValue22 := 0;
        ItemValue23 := 1;
        ItemValue24 := 0;
        ItemValue16 := 0;
        ItemPtr := @dDonePort;
        ItemPtr2 := @RunApPort;
        ItemCount12 := 0;
        ItemPtr3 := @GetApPort7;
        ItemValue31 := 0;
        ItemCount3 := 0;
        ItemCount4 := 0;
        ItemCount5 := 0;
        ItemWord5 := 65535;
        ItemIndex3 := 0;
        ItemCount6 := 0;
        ItemCount7 := 0;
        ItemCount8 := 0;
        ItemWord6 := 65535;
        ItemIndex5 := 0;
        ItemValue26 := 0;
        ItemCount9 := 0;
        ItemCount10 := 0;
        ItemCount11 := 0;
        DigiFlag4Value := 27;
        DigiFlag9Index := ItemField9;
        DigiFlag3Value := 0;
        DigiFlag5Index := 0;
        intr(20, Registers(DigiFlag3View));
        if (DigiBuf2Value<>255) then
          ItemIndex4 := DigiFlag5Index;
        DigiFlag4Value := 27;
        DigiFlag9Index := ItemField9;
        DigiFlag3Value := 1;
        intr(20, Registers(DigiFlag3View));
        if (DigiBuf2Value<>255) then
          ItemIndex2 := DigiFlag5Index;
        DigiFlag4Value := 32;
        DigiFlag9Index := ItemField9;
      end;
      if ((word(DigiNumIndex) and 32768)=32768) then
        DigiFlag3Value := 1
      else
        DigiFlag3Value := 0;
      intr(20, Registers(DigiFlag3View));
    end;
  end;
end;
{ Call the Serial BIOS. }
procedure FreeApDigi14(var Arg; Arg2: byte; Arg3: integer; Arg4: integer; Arg5: byte; Arg6: byte; Arg7: byte; Arg8:
  integer; Arg9: integer;
  Arg10: integer);
var Temp3: TDataView absolute Arg9;
  Temp4: TDataView absolute Arg4;
begin
  DigiNum3Index := 0;
  AllocateApDigi14(Arg, Arg2, Temp3.Total);
  if (DigiNum3Index=0) then
  begin
    with PVariant9(pointer(Arg))^ do
    begin
      DispatchApDigi14(pointer(Arg), Temp4.Total, Arg5, Arg6, Arg7);
      if (DigiNum3Index<>0) then
      begin
        ReleaseMem(Arg, 136);
        PortNumBuffer[ItemValue32] := 0;
      end;
      ItemIndex6 := Arg10;
      if ((ItemIndex6 and 16384)=16384) then
      begin
        DigiFlag4Value := 30;
        DigiFlag9Index := ItemField10;
        DigiFlag5Index := 0;
        intr(20, Registers(DigiFlag3View));
      end;
    end;
  end;
end;
{ Done port. }
procedure dDonePort(var Arg10);
var Idx2: integer;
begin
  DigiNum3Index := 0;
  Idx2 := PDataView(pointer(Arg10))^.Val;
  ReleaseMem(Arg10, 136);
  longint(Arg10) := 0;
  PortNumBuffer[Idx2] := 0;
end;
{ Run ap digi. }
procedure RunApDigi14(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Get ap digi. }
function GetApDigi14(Arg8: longint; var Arg10): boolean;
begin
  GetApDigi14 := true;
  case word(Arg8 div 10) of
    30: byte(Arg10) := 2;
    60: byte(Arg10) := 3;
    120: byte(Arg10) := 4;
    240: byte(Arg10) := 5;
    480: byte(Arg10) := 6;
    960: byte(Arg10) := 7;
    1920: byte(Arg10) := 8;
    3840: byte(Arg10) := 9;
    5760: byte(Arg10) := 10;
    11520: byte(Arg10) := 12;
  else
    byte(Arg10) := 0;
    GetApDigi14 := false;
  end;
end;
{ Call the Serial BIOS. }
procedure DispatchApDigi14(Arg5: pointer; Arg7: longint; Arg8: byte; Arg9: byte; Arg10: byte);
var Temp5: shortint absolute Arg10;
  Temp6: shortint absolute Arg9;
begin
  DigiNum3Index := 0;
  DigiFlag4Value := 4;
  DigiFlag9Index := PDataView(Arg5)^.Temp;
  DigiFlag3Value := 0;
  case Arg8 of
    0:
      DigiFlag6Value := 0;
    1:
      DigiFlag6Value := 1;
    2:
      DigiFlag6Value := 2;
  else
    SetApDigi143(Arg5, 8904);
    exit;
  end;
  DigiFlag5Value := (Temp5 - 1);
  DigiFlag8Value := (Temp6 - 5);
  if (Arg7=0) then
  begin
    if GetApDigi14(PDataView(Arg5)^.Total2, DigiFlag7Value) then;
  end
  else
  begin
    if (not GetApDigi14(Arg7, DigiFlag7Value)) then
    begin
      SetApDigi143(Arg5, 8903);
      exit;
    end;
  end;
  intr(20, Registers(DigiFlag3View));
  if (DigiFlag4Value=255) then
    SetApDigi143(Arg5, 12960)
  else
  begin
    with PVariant10(Arg5)^ do
    begin
      ItemValue34 := DigiFlag4Value;
      ItemValue33 := DigiFlag3Value;
      if (Arg7<>0) then
        ItemCount13 := Arg7;
      ItemValue35 := Arg8;
      ItemValue36 := Arg9;
      ItemValue37 := Arg10;
    end;
  end;
end;
{ Call the Serial BIOS. }
procedure DispatchApDigi142(Arg: pointer; var Arg3; var Arg5; var Arg7; var Arg9; Arg10: byte);
begin
  with PVariant11(Arg)^ do
  begin
    if (Arg10<>0) then
    begin
      DigiFlag4Value := 12;
      DigiFlag9Index := ItemField11;
      intr(20, Registers(DigiFlag3View));
      if (DigiFlag4Value=255) then
        SetApDigi143(Arg, 12960)
      else
      begin
        case DigiFlag6Value of
          0:
            ItemValue38 := 0;
          1:
            ItemValue38 := 1;
          2:
            ItemValue38 := 2;
        end;
        ItemValue40 := (DigiFlag5Value + 1);
        ItemValue39 := (DigiFlag8Value + 5);
        case DigiFlag7Value of
          2:
            ItemCount14 := 300;
          3:
            ItemCount14 := 600;
          4:
            ItemCount14 := 1200;
          5:
            ItemCount14 := 2400;
          6:
            ItemCount14 := 4800;
          7:
            ItemCount14 := 9600;
          8:
            ItemCount14 := 19200;
          9:
            ItemCount14 := 38400;
          10:
            ItemCount14 := 57600;
          12:
            ItemCount14 := 115200;
        end;
      end;
    end;
    longint(Arg3) := ItemCount14;
    byte(Arg5) := ItemValue38;
    byte(Arg7) := ItemValue39;
    byte(Arg9) := ItemValue40;
  end;
end;
{ Call the Serial BIOS. }
procedure ApDigi14CallDos2(var Arg8; Arg9: byte; Arg10: byte);
begin
  with TVariantFieldRec14(Arg8) do
  begin
    DigiFlag4Value := 5;
    DigiFlag9Index := ItemField12;
    DigiFlag3Value := 1;
    DigiFlag5Value := 0;
    ItemValue42 := 0;
    if (Arg9<>0) then
    begin
      DigiFlag5Value := 1;
      ItemValue42 := 1;
    end;
    if (Arg10<>0) then
    begin
      DigiFlag5Value := (DigiFlag5Value or 2);
      ItemValue42 := (ItemValue42 or 2);
    end;
    intr(20, Registers(DigiFlag3View));
    ItemValue43 := DigiFlag4Value;
    ItemValue41 := DigiFlag3Value;
  end;
end;
{ Call the Serial BIOS. }
procedure ApDigi14CallDos3(var Arg6; var Arg8; var Arg10);
begin
  with TVariantFieldRec15(Arg6) do
  begin
    DigiFlag4Value := 5;
    DigiFlag9Index := ItemField13;
    DigiFlag3Value := 0;
    intr(20, Registers(DigiFlag3View));
    ItemValue45 := DigiFlag4Value;
    ItemValue44 := DigiFlag3Value;
  end;
  boolean(Arg8) := ((DigiFlag5Value and 1)=1);
  boolean(Arg10) := ((DigiFlag5Value and 2)=2);
end;
{ Call the Serial BIOS. }
procedure SetApDigi14(Arg8: pointer; var Arg10);
begin
  DigiNum3Index := 0;
  with PVariant12(Arg8)^ do
  begin
    DigiFlag4Value := 2;
    DigiFlag9Index := ItemField14;
    intr(20, Registers(DigiFlag3View));
    if ((DigiFlag4Value and 128)=128) then
    begin
      byte(Arg10) := 255;
      SetApDigi143(Arg8, 12922);
    end
    else
    begin
      byte(Arg10) := DigiFlag3Value;
      ItemValue46 := DigiFlag4Value;
      if ((ItemValue46 and 14)<>0) then
      begin
        if ((ItemValue46 and 2)=2) then
          DigiNum3Index := 2901
        else
        begin
          if ((ItemValue46 and 4)=4) then
            DigiNum3Index := 2902
          else
          begin
            if ((ItemValue46 and 8)=8) then
              DigiNum3Index := 2903;
          end;
        end;
        SetApDigi143(Arg8, (DigiNum3Index + 10000));
      end;
      if ((ItemValue46 and 16)=16) then
        ItemValue47 := 1;
    end;
  end;
end;
{ Call the Serial BIOS. }
procedure SetApDigi142(Arg9: pointer; Arg10: byte);
begin
  DigiNum3Index := 0;
  with PVariant13(Arg9)^ do
  begin
    DigiFlag4Value := 1;
    DigiFlag9Index := ItemField15;
    DigiFlag3Value := Arg10;
    intr(20, Registers(DigiFlag3View));
    if (DigiFlag4Value=255) then
      SetApDigi143(Arg9, 12960)
    else
    begin
      if ((DigiFlag4Value and 128)=128) then
        SetApDigi143(Arg9, 12921)
      else
      begin
        ItemValue49 := DigiFlag4Value;
        ItemValue48 := DigiFlag3Value;
      end;
    end;
  end;
end;
{ Call the Serial BIOS. }
function ApDigi14CallDos4(var Arg10): boolean;
begin
  with TVariantFieldRec2(Arg10) do
  begin
    DigiFlag4Value := 3;
    DigiFlag9Index := ItemField2;
    intr(20, Registers(DigiFlag3View));
    ItemValue3 := DigiFlag3Value;
    ItemValue4 := DigiFlag4Value;
  end;
  ApDigi14CallDos4 := odd(DigiFlag4Value);
end;
{ Call the Serial BIOS. }
function ApDigi14CallDos5(var Arg10): boolean;
begin
  with TVariantFieldRec3(Arg10) do
  begin
    DigiFlag4Value := 3;
    DigiFlag9Index := ItemField3;
    intr(20, Registers(DigiFlag3View));
    ItemValue5 := DigiFlag3Value;
    ItemValue6 := DigiFlag4Value;
  end;
  ApDigi14CallDos5 := ((DigiFlag4Value and 64)=64);
end;
{ Call the Serial BIOS. }
procedure ApDigi14CallDos6(var Arg10);
begin
  with TDataView(Arg10) do
  begin
    DigiFlag4Value := 7;
    DigiFlag9Index := Temp;
  end;
  DigiFlag3Value := 0;
  intr(20, Registers(DigiFlag3View));
end;
{ Run ap digi. }
procedure RunApDigi142(Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Run ap digi. }
procedure RunApDigi143(Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Run ap digi. }
procedure RunApDigi144(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Run ap digi. }
procedure RunApDigi145(Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer);
begin
end;
{ Set ap digi. }
procedure SetApDigi143(Arg9: pointer; Arg10: integer);
var Val8: byte absolute Arg10;
begin
  DigiNum3Index := Arg10;
  with PVariant2(Arg9)^ do
  begin
    if (longint(@RunApPort)<>ItemCount) then
    begin
      ItemField4(ItemCount2, Val8);
      if (ItemValue7<>0) then
        DigiNum3Word := (DigiNum3Word mod 10000);
    end;
  end;
end;
{ Get ap digi. }
function GetApDigi142(Arg10: pointer): byte;
begin
  ApDigi14CallDos(Arg10);
  GetApDigi142 := PDataView(Arg10)^.Val3;
end;
{ Get ap digi. }
function GetApDigi143(Arg10: pointer): byte;
begin
  ApDigi14CallDos(Arg10);
  GetApDigi143 := PDataView(Arg10)^.Val2;
end;
{ Call the Serial BIOS. }
procedure ApDigi14CallDos7(Arg6: pointer; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
var Val6: byte;
  Num7: word absolute Arg9;
  ParamView: word absolute Arg8;
begin
  DigiNum3Index := 0;
  with PVariant3(Arg6)^ do
  begin
    if (Arg7<>0) then
    begin
      if ((Arg10 and 240)<>0) then
      begin
        SetApDigi143(Arg6, 18904);
        exit;
      end;
      if ((Num7>=ParamView) or ((ParamView>=ItemWord) or (ParamView>=ItemWord2))) then
      begin
        SetApDigi143(Arg6, 18904);
        exit;
      end;
      DigiFlag4Value := 28;
      DigiFlag9Index := ItemField5;
      DigiFlag3Value := 2;
      DigiFlag5Index := Arg8;
      intr(20, Registers(DigiFlag3View));
      DigiFlag4Value := 28;
      DigiFlag9Index := ItemField5;
      DigiFlag3Value := 1;
      DigiFlag5Index := Arg9;
      intr(20, Registers(DigiFlag3View));
      Val6 := 0;
      if ((Arg10 and 1)=1) then
        Val6 := (Val6 or 1);
      if ((Arg10 and 2)=2) then
        Val6 := (Val6 or 2);
      if ((Arg10 and 4)=4) then
        Val6 := (Val6 or 32);
      if ((Arg10 and 8)=8) then
        Val6 := (Val6 or 16);
      DigiFlag4Value := 30;
      DigiFlag9Index := ItemField5;
      DigiFlag6Value := 0;
      DigiFlag5Value := Val6;
      intr(20, Registers(DigiFlag3View));
      if (DigiFlag4Value=255) then
      begin
        SetApDigi143(Arg6, 12960);
        ItemValue9 := 0;
      end
      else
      begin
        ItemValue9 := 1;
        ItemValue8 := 0;
      end;
    end
    else
    begin
      DigiFlag4Value := 30;
      DigiFlag9Index := ItemField5;
      DigiFlag6Value := 0;
      DigiFlag5Value := 0;
      intr(20, Registers(DigiFlag3View));
      if (DigiFlag4Value=255) then
        SetApDigi143(Arg6, 12960);
      ItemValue9 := 0;
    end;
  end;
end;
{ Get ap digi. }
function GetApDigi144(var Arg10): boolean;
var padL: array[1..4] of byte;
begin
  if (TDataView(Arg10).Val5=1) then
    GetApDigi144 := true
  else
    GetApDigi144 := false;
end;
{ Call the Serial BIOS. }
procedure ApDigi14CallDos8(Arg6: pointer; Arg7: byte; Arg8: integer; Arg9: integer; Arg10: integer);
var Num7: word absolute Arg9;
  ParamView: word absolute Arg8;
  Val8: byte absolute Arg10;
begin
  DigiNum3Index := 0;
  with PVariant4(Arg6)^ do
  begin
    if (Arg7<>0) then
    begin
      if FlagIsSet(Arg10, 1) then
      begin
        if ((Num7>=ParamView) or ((ParamView>=ItemWord3) or (ParamView>=ItemWord4))) then
        begin
          SetApDigi143(Arg6, 18904);
          exit;
        end;
        DigiFlag4Value := 28;
        DigiFlag9Index := ItemField6;
        DigiFlag3Value := 2;
        DigiFlag5Index := Arg8;
        intr(20, Registers(DigiFlag3View));
        DigiFlag4Value := 28;
        DigiFlag9Index := ItemField6;
        DigiFlag3Value := 1;
        DigiFlag5Index := Arg9;
        intr(20, Registers(DigiFlag3View));
      end;
      if FlagIsSet(Arg10, 2) then
        DigiFlag6Value := 1
      else
        DigiFlag6Value := 0;
      if FlagIsSet(Arg10, 1) then
        DigiFlag6Value := (DigiFlag6Value or 2);
      DigiFlag4Value := 30;
      DigiFlag9Index := ItemField6;
      DigiFlag5Value := 0;
      intr(20, Registers(DigiFlag3View));
      if (DigiFlag4Value=255) then
      begin
        SetApDigi143(Arg6, 12960);
        ItemValue10 := 0;
      end
      else
      begin
        ItemValue10 := Val8;
        ItemValue11 := 0;
      end;
    end
    else
    begin
      DigiFlag4Value := 30;
      DigiFlag9Index := ItemField6;
      DigiFlag5Index := 0;
      intr(20, Registers(DigiFlag3View));
      ItemValue10 := 0;
    end;
  end;
end;
{ Get ap digi. }
function GetApDigi145(var Arg10): boolean;
var padL: array[1..4] of byte;
begin
  if (TDataView(Arg10).Val4<>0) then
    GetApDigi145 := true
  else
    GetApDigi145 := false;
end;
{ Call the Serial BIOS. }
procedure ApDigi14CallDos9(Arg7: pointer; Arg8: byte; Arg9: byte; Arg10: byte);
begin
  DigiNum3Index := 0;
  with PVariant5(Arg7)^ do
  begin
    if (Arg10<>0) then
    begin
      DigiFlag4Value := 23;
      DigiFlag9Index := ItemField7;
      DigiFlag3Value := 1;
      intr(20, Registers(DigiFlag3View));
    end;
    if (Arg8<>Arg9) then
    begin
      DigiFlag4Value := 30;
      DigiFlag9Index := ItemField7;
      DigiFlag6Value := 2;
      DigiFlag7Value := Arg8;
      DigiFlag8Value := Arg9;
      intr(20, Registers(DigiFlag3View));
      if (DigiFlag4Value=255) then
        SetApDigi143(Arg7, 12960);
    end;
  end;
end;
{ Call the Serial BIOS. }
procedure SetApDigi144(Arg2: pointer; var Arg4; var Arg6; var Arg8; var Arg10);
begin
  with PVariant6(Arg2)^ do
  begin
    DigiFlag4Value := 10;
    DigiFlag9Index := ItemField8;
  end;
  intr(20, Registers(DigiFlag3View));
  if (DigiBuf2Value=255) then
  begin
    SetApDigi143(Arg2, 12960);
    integer(Arg8) := 0;
    integer(Arg4) := 0;
  end
  else
  begin
    integer(Arg8) := DigiFlag3Index;
    integer(Arg4) := (PDataView(Arg2)^.Idx - integer(Arg8));
  end;
  DigiFlag4Value := 18;
  DigiFlag9Index := PDataView(Arg2)^.Temp;
  intr(20, Registers(DigiFlag3View));
  if (DigiBuf2Value=255) then
  begin
    SetApDigi143(Arg2, 12960);
    integer(Arg10) := 0;
    integer(Arg6) := 0;
  end
  else
  begin
    integer(Arg6) := DigiFlag3Index;
    integer(Arg10) := (PDataView(Arg2)^.Idx - integer(Arg6));
  end;
end;
{ Call the Serial BIOS. }
procedure ApDigi14CallDos10(Arg8: pointer; Arg9: byte; Arg10: byte);
begin
  with PVariant7(Arg8)^ do
  begin
    if (Arg9<>0) then
    begin
      DigiFlag4Value := 16;
      DigiFlag9Index := PDataView(Arg8)^.Temp;
      intr(20, Registers(DigiFlag3View));
      if (DigiFlag4Value=255) then
        SetApDigi143(Arg8, 12960);
    end;
  end;
  if (Arg10<>0) then
  begin
    DigiFlag4Value := 17;
    DigiFlag9Index := PDataView(Arg8)^.Temp;
    intr(20, Registers(DigiFlag3View));
    if (DigiFlag4Value=255) then
      SetApDigi143(Arg8, 12960);
  end;
end;
{ Install the service routine. }
procedure SetApDigi145;
begin
  IrqPLongPtr := @FreeApDigi14;
  DigiNum2Ptr := @AllocateApDigi14;
  IrqPLong2Ptr := @dDonePort;
  UtilLong10Ptr := @DispatchApDigi14;
  DigiLongPtr := @DispatchApDigi142;
  UtilLong11Ptr := @ApDigi14CallDos2;
  UtilLong12Ptr := @ApDigi14CallDos3;
  RegFLongPtr := @SetApDigi14;
  UILongPtr := @SetApDigi142;
  UILong2Ptr := @ApDigi14CallDos4;
  DigiLong2Ptr := @ApDigi14CallDos5;
  KeysLong2Ptr := @ApDigi14CallDos6;
  MainLongPtr := @RunApDigi142;
  MainLong2Ptr := @RunApDigi143;
  MainLong3Ptr := @RunApDigi144;
  MainLong4Ptr := @RunApDigi145;
  DigiLong3Ptr := @SetApDigi143;
  ParityOptionsValue := 4;
  DigiLong4Ptr := @GetApDigi142;
  DigiLong5Ptr := @GetApDigi143;
  ComLong2Ptr := @ApDigi14CallDos7;
  DigiLong6Ptr := @GetApDigi144;
  ComLong3Ptr := @ApDigi14CallDos8;
  DigiLong7Ptr := @GetApDigi145;
  DigiLong8Ptr := @ApDigi14CallDos9;
  DigiLong9Ptr := @SetApDigi144;
  DigiLong10Ptr := @ApDigi14CallDos10;
  DigiLong11Ptr := @RunApDigi14;
end;
begin
  DigiLong12Ptr := @SetApDigi142;
end.
