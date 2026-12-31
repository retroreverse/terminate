{ BIOS serial communications services. }
{$G+,A-}
unit ApInt14;
interface
uses TTypes, TermVars, Dos, TermCnst, AsynPro8, AsynPr11;
type
  TView = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..80] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..82] of Byte; FieldValue2: Byte) end;
  PFields = ^TView;
  TItems = array[0..16249] of Longint;
  TView2 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..4] of Byte; FieldWord2: Word);
    2: (Filler3: array[1..6] of Byte; FieldWord3: Word);
    3: (Filler4: array[1..8] of Byte; FieldWord4: Word);
    4: (Filler5: array[1..10] of Byte; FieldWord5: Word);
    5: (Filler6: array[1..26] of Byte; FieldPtr: Pointer);
    6: (Filler7: array[1..30] of Byte; FieldPtr2: Pointer);
    7: (Filler8: array[1..38] of Byte; FieldPtr3: Pointer);
    8: (Filler9: array[1..42] of Byte; FieldPtr4: Pointer);
    9: (Filler10: array[1..46] of Byte; FieldPtr5: Pointer);
    10: (Filler11: array[1..54] of Byte; FieldPtr6: Pointer);
    11: (Filler12: array[1..58] of Byte; FieldPtr7: Pointer);
    12: (Filler13: array[1..62] of Byte; FieldPtr8: Pointer);
    13: (Filler14: array[1..66] of Byte; FieldPtr9: Pointer);
    14: (Filler15: array[1..74] of Byte; FieldValue3: Byte);
    15: (Filler16: array[1..78] of Byte; FieldValue4: Byte);
    16: (Filler17: array[1..81] of Byte; FieldValue5: Byte);
    17: (Filler18: array[1..82] of Byte; FieldValue2: Byte);
    18: (Filler19: array[1..84] of Byte; FieldValue6: Byte);
    19: (Filler20: array[1..85] of Byte; FieldValue7: Byte);
    20: (Filler21: array[1..86] of Byte; FieldValue8: Byte);
    21: (Filler22: array[1..87] of Byte; FieldValue9: Byte);
    22: (Filler23: array[1..88] of Byte; FieldValue10: Byte);
    23: (Filler24: array[1..89] of Byte; FieldValue11: Byte);
    24: (Filler25: array[1..90] of Byte; FieldValue12: Byte);
    25: (Filler26: array[1..91] of Byte; FieldValue13: Byte);
    26: (Filler27: array[1..93] of Byte; FieldValue14: Byte);
    27: (Filler28: array[1..94] of Byte; FieldValue15: Byte);
    28: (Filler29: array[1..100] of Byte; FieldValue16: Byte);
    29: (Filler30: array[1..102] of Byte; FieldValue17: Byte);
    30: (Filler31: array[1..104] of Byte; FieldValue18: Byte);
    31: (Filler32: array[1..105] of Byte; FieldValue19: Byte);
    32: (Filler33: array[1..106] of Byte; FieldValue20: Byte);
    33: (Filler34: array[1..107] of Byte; FieldValue21: Byte);
    34: (Filler35: array[1..108] of Byte; FieldValue22: Byte);
    35: (Filler36: array[1..109] of Byte; FieldPtr10: Pointer);
    36: (Filler37: array[1..113] of Byte; FieldPtr11: Pointer);
    37: (Filler38: array[1..117] of Byte; FieldPtr12: Pointer);
    38: (Filler39: array[1..121] of Byte; FieldPtr13: Pointer) end;
  PFields2 = ^TView2;
  TItems2 = array[0..16249] of Pointer;
  TView3 = record case Byte of 0: (Filler: array[1..78] of Byte; FieldValue4: Byte) end;
  PFields3 = ^TView3;
  TFields = record x: array[1..78] of Byte; v: Byte end;
  PFields4 = ^TFields;
  TFields2 = record x: array[1..74] of Byte; v: Byte end;
  PFields5 = ^TFields2;
  TView4 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldCount: Longint);
    1: (Filler2: array[1..80] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..81] of Byte; FieldValue5: Byte);
    3: (Filler4: array[1..82] of Byte; FieldValue2: Byte);
    4: (Filler5: array[1..83] of Byte; FieldValue23: Byte);
    5: (Filler6: array[1..96] of Byte; FieldValue24: Byte);
    6: (Filler7: array[1..97] of Byte; FieldValue25: Byte);
    7: (Filler8: array[1..98] of Byte; FieldValue26: Byte) end;
  PFields6 = ^TView4;
  TView5 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldCount: Longint);
    1: (Filler2: array[1..96] of Byte; FieldValue24: Byte);
    2: (Filler3: array[1..97] of Byte; FieldValue25: Byte);
    3: (Filler4: array[1..98] of Byte; FieldValue26: Byte) end;
  PFields7 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..82] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..99] of Byte; FieldValue27: Byte);
    3: (Filler4: array[1..106] of Byte; FieldValue20: Byte) end;
  PFields8 = ^TView6;
  TView7 = record case Byte of 0: (Filler: array[1..99] of Byte; FieldValue27: Byte);
    1: (Filler2: array[1..106] of Byte; FieldValue20: Byte) end;
  PFields9 = ^TView7;
  TView8 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..82] of Byte; FieldValue2: Byte) end;
  PFields10 = ^TView8;
  TFields3 = record x: array[1..1] of Byte; v: Byte end;
  TFields4 = record x: array[1..6] of Byte; v: Word end;
  TView9 = record case Byte of 0: (Filler: array[1..107] of Byte; FieldValue21: Byte);
    1: (Filler2: array[1..113] of Byte; FieldPtr11: Pointer);
    2: (Filler3: array[1..113] of Byte; FieldData2: TCallBack22);
    3: (Filler4: array[1..117] of Byte; FieldCount2: Longint) end;
  PFields11 = ^TView9;
  TFields5 = record x: array[1..82] of Byte; v: Byte end;
  PFields12 = ^TFields5;
  TFields6 = record x: array[1..80] of Byte; v: Byte end;
  PFields13 = ^TFields6;
var
  Int1Area2Value: Byte absolute Int1Area2;
  Int1Area3Word: Word absolute Int1Area3;
  Int1AreaView: TByteArray20 absolute Int1Area;
  WritArea77Word: Word absolute WritArea77;
  Int1AreaWord: Word absolute Int1Area;
  DosUArea46Ptr: Pointer absolute DosUArea46;
  FaxCArea25Ptr: Pointer absolute FaxCArea25;
  ClosArea156Ptr: Pointer absolute ClosArea156;
  FaxCArea26Ptr: Pointer absolute FaxCArea26;
  ClosArea157Ptr: Pointer absolute ClosArea157;
  FaxCArea27Ptr: Pointer absolute FaxCArea27;
  ClosArea154View: TItems absolute ClosArea154;
  ClosArea154View2: TItems2 absolute ClosArea154;
procedure ApInt14UpdateApInt1423(Arg: Pointer);
procedure AllocateApInt14(var Arg2; Arg3: Byte; Arg: Longint);
procedure iInitPort(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg2: Byte; Arg3: Word; Arg10:
  Word; Arg: Word);
procedure ApInt14UpdateApInt1424(var Arg);
procedure ApInt14UpdateApInt1425(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure iSetLine(Arg8: Pointer; Arg2: Longint; Arg3: Byte; Arg10: Byte; Arg: Byte);
procedure iGetLine(Arg4: Pointer; var Arg6; var Arg8; var Arg2; var Arg10; Arg: Byte);
procedure ApInt14UpdateApInt1426(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure ApInt14UpdateApInt1427(Arg8: Word; Arg9: Word; var Arg3; var Arg);
procedure ApInt14UpdateApInt1428(Arg3: Pointer; var Arg);
procedure ApInt14UpdateApInt1429(Arg2: Pointer; var Arg10; Arg: Word);
procedure ApInt14UpdateApInt1430(Arg10: Pointer; Arg: Byte);
function iCharReady(Arg: Pointer): Byte;
function iTransReady(var Arg): Byte;
procedure ApInt14UpdateApInt1431(Arg10: Word; Arg: Word);
procedure ApInt14UpdateApInt1432(Arg3: Word; Arg10: Word; Arg: Word);
procedure ApInt14UpdateApInt1433(Arg3: Word; Arg10: Word; Arg: Word);
procedure ApInt14UpdateApInt1434(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure ApInt14UpdateApInt1435(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure SetApInt142(Arg10: Pointer; Arg: Word);
function ApInt14GetApInt144(Arg: Pointer): Byte;
function ApInt14GetApInt145(Arg: Pointer): Byte;
procedure ApInt14UpdateApInt1436(Arg8: Word; Arg9: Word; Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
function ApInt14GetApInt146(Arg10: Word; Arg: Word): Byte;
procedure ApInt14UpdateApInt1437(Arg8: Word; Arg9: Word; Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
function ApInt14GetApInt147(Arg10: Word; Arg: Word): Byte;
procedure ApInt14UpdateApInt1438(Arg9: Word; Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure ApInt14UpdateApInt1439(Arg4: Word; Arg5: Word; var Arg7; var Arg9; var Arg3; var Arg);
procedure ApInt14UpdateApInt1440(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure SetApInt143;
procedure ApInt14UpdateApInt1441;
implementation

{$F+}
procedure ApInt14UpdateApInt1423(Arg: Pointer);
begin
  with PFields(Arg)^ do
  begin
    Int1Area2Value := 3;
    Int1Area3Word := FieldData;
    Intr(20, Registers(Int1AreaView));                                { Call the Serial BIOS. }
    FieldValue := Int1Area;
    FieldValue2 := Int1Area2Value;
  end;
end;

{$F+}
procedure AllocateApInt14(var Arg2; Arg3: Byte; Arg: Longint);
var
  Value: Byte;
  Value2: Byte;
  Temp: Shortint absolute Arg3;
begin
  PortResult := 0;
  if Temp > 3 then
  begin
    PortResult := 8900;
  end
  else if GetAsynPr11(Byte(Arg2), 137) = 0 then
  begin
    PortResult := 8;
  end
  else
  begin
    with PFields2(Pointer(Arg2))^ do
    begin
      Value := 0;
      Value2 := 9;
      while (Value = 0) and (Value2 <= 36) do
      begin
        if ClosArea154View[Value2]=0 then
        begin
          FieldValue4 := Value2;
          ClosArea154View[Value2] := Longint(Arg2);
          Value := 1;
        end
        else
        begin
          Inc(Value2);
        end;
      end;
      if Value = 0 then
      begin
        UpdateAsynPr11(Byte(Arg2), 137);
        PortResult := 2900;
      end
      else
      begin
        FieldValue3 := Arg3;
        FieldValue5 := 0;
        FieldValue6 := 0;
        FieldValue7 := 0;
        FieldValue8 := 0;
        FieldValue9 := AsynArea57;
        FieldValue10 := AsynArea58;
        FieldValue17 := 0;
        FieldValue18 := 0;
        FieldValue19 := 0;
        FieldValue16 := 0;
        FieldWord := WritArea77Word;
        FieldValue14 := 0;
        FieldValue11 := 0;
        FieldValue12 := 1;
        FieldValue13 := 0;
        FieldValue2 := 0;
        FieldPtr10 := @ApInt14UpdateApInt1424;
        FieldPtr11 := @UpdateAsynPro8;
        FieldPtr12 := nil;
        FieldPtr13 := @AsynPro8GetAsynPro88;
        FieldValue21 := 0;
        FieldValue22 := 0;
        FieldValue20 := 0;
        FieldPtr := nil;
        FieldPtr2 := nil;
        FieldPtr3 := nil;
        FieldWord2 := 65535;
        FieldWord3 := 0;
        FieldPtr4 := nil;
        FieldPtr5 := nil;
        FieldPtr6 := nil;
        FieldWord4 := 65535;
        FieldWord5 := 0;
        FieldValue15 := 0;
        FieldPtr7 := nil;
        FieldPtr8 := nil;
        FieldPtr9 := nil;
      end;
    end;
  end;
end;

{$F+}
procedure iInitPort(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg2: Byte; Arg3: Word; Arg10:
  Word; Arg: Word);
var
  Total: Longint absolute Arg10;
  Total2: Longint absolute Arg7;
begin
  PortResult := 0;
  AllocateApInt14(Byte(Arg4), Arg5, Total);
  if PortResult <> 0 then
  begin
    Exit;
  end;
  with PFields3(Pointer(Arg4))^ do
  begin
    iSetLine(Pointer(Arg4), Total2, Arg8, Arg9, Arg2);
    if PortResult <> 0 then
    begin
      UpdateAsynPr11(Byte(Arg4), 137);
      ClosArea154View2[FieldValue4] := nil;
    end;
  end;
end;

{$F+}
procedure ApInt14UpdateApInt1424(var Arg);
begin
  PortResult := 0;
  ClosArea154View2[PFields4(Pointer(Arg))^.v] := nil;
  UpdateAsynPr11(Byte(Arg), 137);
  Pointer(Arg) := nil;
end;

{$F+}
procedure ApInt14UpdateApInt1425(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure iSetLine(Arg8: Pointer; Arg2: Longint; Arg3: Byte; Arg10: Byte; Arg: Byte);
var
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Num: Word;
  Num2: Word absolute Arg2;
  Temp2: Shortint absolute Arg;
  Temp3: Shortint absolute Arg10;
begin
  PortResult := 0;
  Int1Area2Value := 0;
  case Num2 of
    110:
      begin
        Value := 0;
      end;
    150:
      begin
        Value := 1;
      end;
    300:
      begin
        Value := 2;
      end;
    600:
      begin
        Value := 3;
      end;
    1200:
      begin
        Value := 4;
      end;
    2400:
      begin
        Value := 5;
      end;
    4800:
      begin
        Value := 6;
      end;
    9600:
      begin
        Value := 7;
      end;
  else
    SetApInt142(Arg8, 8903);
    Exit;
  end;
  case Arg3 of
    0:
      begin
        Value2 := 0;
      end;
    1:
      begin
        Value2 := 1;
      end;
    2:
      begin
        Value2 := 3;
      end;
  else
    SetApInt142(Arg8, 8907);
    Exit;
  end;
  Value4 := Temp2 - 1;
  Value3 := Temp3 - 5;
  Int1Area := Value shl 5 + Value2 shl 3 + Value4 shl 2 + Value3;
  Int1Area3Word := Shortint(PFields5(Arg8)^.v and 7);
  Num := Int1AreaWord;
  Intr(20, Registers(Int1AreaView));                                  { Call the Serial BIOS. }
  with PFields6(Arg8)^ do
  begin
    FieldValue2 := Int1Area2Value;
    FieldValue := Int1Area;
    FieldValue23 := 0;
    FieldValue5 := 0;
    FieldCount := Arg2;
    FieldValue24 := Arg3;
    FieldValue25 := Arg10;
    FieldValue26 := Arg;
  end;
end;

{$F+}
procedure iGetLine(Arg4: Pointer; var Arg6; var Arg8; var Arg2; var Arg10; Arg: Byte);
begin
  with PFields7(Arg4)^ do
  begin
    if Arg = 0 then
    begin
      Longint(Arg6) := FieldCount;
      Byte(Arg8) := FieldValue24;
      Byte(Arg2) := FieldValue25;
      Byte(Arg10) := FieldValue26;
    end
    else
    begin
      Pointer(Arg6) := nil;
      Byte(Arg2) := 5;
      Byte(Arg10) := 1;
      SetApInt142(Arg4, 18911);
    end;
  end;
end;

{$F+}
procedure ApInt14UpdateApInt1426(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
var
  Addr: Pointer absolute Arg3;
begin
  SetApInt142(Addr, 18911);
end;

{$F+}
procedure ApInt14UpdateApInt1427(Arg8: Word; Arg9: Word; var Arg3; var Arg);
var
  Addr2: Pointer absolute Arg9;
begin
  SetApInt142(Addr2, 18911);
  Byte(Arg3) := 0;
  Byte(Arg) := 0;
end;

{$F+}
procedure ApInt14UpdateApInt1428(Arg3: Pointer; var Arg);
begin
  PortResult := 0;
  with PFields8(Arg3)^ do
  begin
    if FieldValue20 <> 0 then
    begin
      FieldValue20 := 0;
      Byte(Arg) := FieldValue27;
    end
    else
    begin
      Int1Area2Value := 2;
      Int1Area3Word := FieldData;
      Intr(20, Registers(Int1AreaView));                              { Call the Serial BIOS. }
      if Int1Area2Value and 128 = 128 then
      begin
        Byte(Arg) := 255;
        SetApInt142(Arg3, 12923);
      end
      else
      begin
        Byte(Arg) := Int1Area;
        FieldValue2 := Int1Area2Value;
        if FieldValue2 and 14 <> 0 then
        begin
          SetApInt142(Arg3, 12911);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure ApInt14UpdateApInt1429(Arg2: Pointer; var Arg10; Arg: Word);
begin
  with PFields9(Arg2)^ do
  begin
    if Arg <> 1 then
    begin
      Byte(Arg10) := 255;
      SetApInt142(Arg2, 18904);
    end
    else if FieldValue20 <> 0 then
    begin
      Byte(Arg10) := FieldValue27;
    end
    else if iCharReady(Arg2) = 0 then
    begin
      Byte(Arg10) := 255;
      SetApInt142(Arg2, 12922);
    end
    else
    begin
      ApInt14UpdateApInt1428(Arg2, Byte(Arg10));
      FieldValue27 := Byte(Arg10);
      FieldValue20 := 1;
    end;
  end;
end;

{$F+}
procedure ApInt14UpdateApInt1430(Arg10: Pointer; Arg: Byte);
begin
  PortResult := 0;
  with PFields10(Arg10)^ do
  begin
    Int1Area := Arg;
    Int1Area2Value := 1;
    Int1Area3Word := FieldData;
    Intr(20, Registers(Int1AreaView));                                { Call the Serial BIOS. }
    if Int1Area2Value and 128 = 128 then
    begin
      SetApInt142(Arg10, 12910);
    end
    else
    begin
      FieldValue2 := Int1Area2Value;
    end;
  end;
end;

{$F+}
function iCharReady(Arg: Pointer): Byte;
var
  Temp4: TByteArray20;
  Temp5: TFields3 absolute Temp4;
  Temp6: TFields4 absolute Temp4;
  Value5: Byte absolute Temp4;
begin
  with PFields(Arg)^ do
  begin
    Temp5.v := 3;
    Temp6.v := FieldData;
    Intr(20, Registers(Temp4));                                       { Call the Serial BIOS. }
    FieldValue := Value5;
    FieldValue2 := Temp5.v;
  end;
  iCharReady := Ord(Odd(Temp5.v));
end;

{$F+}
function iTransReady(var Arg): Byte;
begin
  with TView(Arg) do
  begin
    Int1Area2Value := 3;
    Int1Area3Word := FieldData;
    Intr(20, Registers(Int1AreaView));                                { Call the Serial BIOS. }
    FieldValue := Int1Area;
    FieldValue2 := Int1Area2Value;
  end;
  iTransReady := Ord(Int1Area2Value and 64 = 64);
end;

{$F+}
procedure ApInt14UpdateApInt1431(Arg10: Word; Arg: Word);
var
  Addr3: Pointer absolute Arg;
begin
  SetApInt142(Addr3, 18911);
end;

{$F+}
procedure ApInt14UpdateApInt1432(Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure ApInt14UpdateApInt1433(Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure ApInt14UpdateApInt1434(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure ApInt14UpdateApInt1435(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure SetApInt142(Arg10: Pointer; Arg: Word);
var
  Value6: Byte absolute Arg;
begin
  PortResult := Arg;
  with PFields11(Arg10)^ do
  begin
    if @UpdateAsynPro8<>FieldPtr11 then
    begin
      FieldData2(FieldCount2, Value6);
      if FieldValue21 <> 0 then
      begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;

{$F+}
function ApInt14GetApInt144(Arg: Pointer): Byte;
begin
  ApInt14UpdateApInt1423(Arg);
  ApInt14GetApInt144 := PFields12(Arg)^.v;
end;

{$F+}
function ApInt14GetApInt145(Arg: Pointer): Byte;
begin
  ApInt14UpdateApInt1423(Arg);
  ApInt14GetApInt145 := PFields13(Arg)^.v;
end;

{$F+}
procedure ApInt14UpdateApInt1436(Arg8: Word; Arg9: Word; Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
var
  Addr2: Pointer absolute Arg9;
begin
  SetApInt142(Addr2, 18911);
end;

{$F+}
function ApInt14GetApInt146(Arg10: Word; Arg: Word): Byte;
var
  Addr3: Pointer absolute Arg;
begin
  SetApInt142(Addr3, 18911);
  ApInt14GetApInt146 := 0;
end;

{$F+}
procedure ApInt14UpdateApInt1437(Arg8: Word; Arg9: Word; Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
var
  Addr2: Pointer absolute Arg9;
begin
  SetApInt142(Addr2, 18911);
end;

{$F+}
function ApInt14GetApInt147(Arg10: Word; Arg: Word): Byte;
var
  Addr3: Pointer absolute Arg;
begin
  SetApInt142(Addr3, 18911);
  ApInt14GetApInt147 := 0;
end;

{$F+}
procedure ApInt14UpdateApInt1438(Arg9: Word; Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
var
  Addr4: Pointer absolute Arg2;
begin
  SetApInt142(Addr4, 18911);
end;

{$F+}
procedure ApInt14UpdateApInt1439(Arg4: Word; Arg5: Word; var Arg7; var Arg9; var Arg3; var Arg);
begin
  Word(Arg7) := 65535;
  Word(Arg9) := 65535;
  Word(Arg3) := 1;
  Word(Arg) := 0;
end;

{$F+}
procedure ApInt14UpdateApInt1440(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure SetApInt143;
begin
  WritArea129 := @iInitPort;
  AsynArea86 := @AllocateApInt14;
  WritArea130 := @ApInt14UpdateApInt1424;
  DosUArea46Ptr := @iSetLine;
  AsynArea87 := @iGetLine;
  FaxCArea25Ptr := @ApInt14UpdateApInt1426;
  WritArea131 := @ApInt14UpdateApInt1427;
  AsynArea88 := @ApInt14UpdateApInt1429;
  ClosArea156Ptr := @ApInt14UpdateApInt1428;
  FaxCArea26Ptr := @ApInt14UpdateApInt1430;
  ClosArea157Ptr := @iCharReady;
  AsynArea90 := @iTransReady;
  DownArea52 := @ApInt14UpdateApInt1431;
  MainArea12 := @ApInt14UpdateApInt1432;
  MainArea13 := @ApInt14UpdateApInt1433;
  MainArea14 := @ApInt14UpdateApInt1434;
  MainArea15 := @ApInt14UpdateApInt1435;
  FaxCArea27Ptr := @SetApInt142;
  AsynArea91 := @ApInt14GetApInt144;
  AsynArea92 := @ApInt14GetApInt145;
  AsynArea93 := @ApInt14UpdateApInt1436;
  AsynArea94 := @ApInt14GetApInt146;
  AsynArea95 := @ApInt14UpdateApInt1437;
  AsynArea96 := @ApInt14GetApInt147;
  AsynArea97 := @ApInt14UpdateApInt1438;
  AsynArea98 := @ApInt14UpdateApInt1439;
  AsynArea99 := @ApInt14UpdateApInt1440;
  AsynArea100 := @ApInt14UpdateApInt1425;
end;

{$F+}
procedure ApInt14UpdateApInt1441;
begin
  AsynArea101 := @ApInt14UpdateApInt1430;
end;

end.
