{ FOSSIL communications services. }
{$G+,A-}
unit ApFossil;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro8, AsynPr11;
type
  TView = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..80] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..82] of Byte; FieldValue2: Byte) end;
  PFields = ^TView;
  TFields = record x: array[1..74] of Byte; v: Shortint end;
  PFields2 = ^TFields;
  TItems = array[0..16249] of Longint;
  TView2 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..4] of Byte; FieldWord2: Word);
    2: (Filler3: array[1..6] of Byte; FieldWord3: Word);
    3: (Filler4: array[1..8] of Byte; FieldWord4: Word);
    4: (Filler5: array[1..10] of Byte; FieldWord5: Word);
    5: (Filler6: array[1..22] of Byte; FieldValue3: Byte);
    6: (Filler7: array[1..26] of Byte; FieldValue4: Byte);
    7: (Filler8: array[1..26] of Byte; FieldCount: Longint);
    8: (Filler9: array[1..26] of Byte; FieldPtr: Pointer);
    9: (Filler10: array[1..30] of Byte; FieldCount2: Longint);
    10: (Filler11: array[1..30] of Byte; FieldPtr2: Pointer);
    11: (Filler12: array[1..34] of Byte; FieldCount3: Longint);
    12: (Filler13: array[1..38] of Byte; FieldCount4: Longint);
    13: (Filler14: array[1..38] of Byte; FieldPtr3: Pointer);
    14: (Filler15: array[1..38] of Byte; FieldWord6: Word);
    15: (Filler16: array[1..42] of Byte; FieldPtr4: Pointer);
    16: (Filler17: array[1..46] of Byte; FieldPtr5: Pointer);
    17: (Filler18: array[1..54] of Byte; FieldPtr6: Pointer);
    18: (Filler19: array[1..58] of Byte; FieldPtr7: Pointer);
    19: (Filler20: array[1..62] of Byte; FieldPtr8: Pointer);
    20: (Filler21: array[1..66] of Byte; FieldPtr9: Pointer);
    21: (Filler22: array[1..74] of Byte; FieldValue5: Byte);
    22: (Filler23: array[1..78] of Byte; FieldValue6: Byte);
    23: (Filler24: array[1..81] of Byte; FieldValue7: Byte);
    24: (Filler25: array[1..82] of Byte; FieldValue2: Byte);
    25: (Filler26: array[1..84] of Byte; FieldValue8: Byte);
    26: (Filler27: array[1..85] of Byte; FieldValue9: Byte);
    27: (Filler28: array[1..86] of Byte; FieldValue10: Byte);
    28: (Filler29: array[1..87] of Byte; FieldValue11: Byte);
    29: (Filler30: array[1..88] of Byte; FieldValue12: Byte);
    30: (Filler31: array[1..89] of Byte; FieldValue13: Byte);
    31: (Filler32: array[1..90] of Byte; FieldValue14: Byte);
    32: (Filler33: array[1..91] of Byte; FieldValue15: Byte);
    33: (Filler34: array[1..93] of Byte; FieldValue16: Byte);
    34: (Filler35: array[1..94] of Byte; FieldValue17: Byte);
    35: (Filler36: array[1..96] of Byte; FieldValue18: Byte);
    36: (Filler37: array[1..97] of Byte; FieldValue19: Byte);
    37: (Filler38: array[1..98] of Byte; FieldValue20: Byte);
    38: (Filler39: array[1..100] of Byte; FieldValue21: Byte);
    39: (Filler40: array[1..102] of Byte; FieldValue22: Byte);
    40: (Filler41: array[1..104] of Byte; FieldValue23: Byte);
    41: (Filler42: array[1..105] of Byte; FieldValue24: Byte);
    42: (Filler43: array[1..107] of Byte; FieldValue25: Byte);
    43: (Filler44: array[1..108] of Byte; FieldValue26: Byte);
    44: (Filler45: array[1..109] of Byte; FieldPtr10: Pointer);
    45: (Filler46: array[1..113] of Byte; FieldPtr11: Pointer);
    46: (Filler47: array[1..117] of Byte; FieldPtr12: Pointer);
    47: (Filler48: array[1..121] of Byte; FieldPtr13: Pointer) end;
  PFields3 = ^TView2;
  TItems2 = array[0..16249] of Pointer;
  TView3 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..78] of Byte; FieldValue6: Byte) end;
  PFields4 = ^TView3;
  TFields2 = record x: array[1..78] of Byte; v: Byte end;
  PFields5 = ^TFields2;
  TView4 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..26] of Byte; FieldValue4: Byte) end;
  PFields6 = ^TView4;
  TFields3 = record x: array[1..22] of Byte; v: Longint end;
  PFields7 = ^TFields3;
  TFields4 = record x: array[1..74] of Byte; v: Byte end;
  PFields8 = ^TFields4;
  TView5 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldCount5: Longint);
    1: (Filler2: array[1..96] of Byte; FieldValue18: Byte);
    2: (Filler3: array[1..97] of Byte; FieldValue19: Byte);
    3: (Filler4: array[1..98] of Byte; FieldValue20: Byte) end;
  PFields9 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..81] of Byte; FieldValue7: Byte) end;
  TView7 = record case Byte of 0: (Filler: array[1..6] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..26] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..30] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..30] of Byte; FieldWord7: Word);
    4: (Filler5: array[1..32] of Byte; FieldWord8: Word);
    5: (Filler6: array[1..38] of Byte; FieldCount4: Longint);
    6: (Filler7: array[1..74] of Byte; FieldData: Shortint) end;
  PFields10 = ^TView7;
  TView8 = record case Byte of 0: (Filler: array[1..26] of Byte; FieldCount: Longint);
    1: (Filler2: array[1..26] of Byte; FieldWord9: Word);
    2: (Filler3: array[1..30] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..30] of Byte; FieldWord7: Word);
    4: (Filler5: array[1..34] of Byte; FieldWord10: Word);
    5: (Filler6: array[1..38] of Byte; FieldWord6: Word) end;
  PFields11 = ^TView8;
  TView9 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..82] of Byte; FieldValue2: Byte) end;
  PFields12 = ^TView9;
  PByte = ^Byte;
  TView10 = record case Byte of 0: (Filler: array[1..6] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..26] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..30] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..34] of Byte; FieldCount3: Longint);
    4: (Filler5: array[1..34] of Byte; FieldPtr14: Pointer);
    5: (Filler6: array[1..34] of Byte; FieldWord10: Word);
    6: (Filler7: array[1..38] of Byte; FieldCount4: Longint) end;
  PFields13 = ^TView10;
  TFields5 = record x: array[1..2] of Byte; v: Word end;
  PFields14 = ^TFields5;
  TView11 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..30] of Byte; FieldCount2: Longint);
    2: (Filler3: array[1..34] of Byte; FieldCount3: Longint) end;
  PFields15 = ^TView11;
  TView12 = record case Byte of 0: (Filler: array[1..107] of Byte; FieldValue25: Byte);
    1: (Filler2: array[1..113] of Byte; FieldPtr11: Pointer);
    2: (Filler3: array[1..113] of Byte; FieldData2: TCallBack22);
    3: (Filler4: array[1..117] of Byte; FieldCount6: Longint) end;
  PFields16 = ^TView12;
  TFields6 = record x: array[1..82] of Byte; v: Byte end;
  PFields17 = ^TFields6;
  TFields7 = record x: array[1..80] of Byte; v: Byte end;
  PFields18 = ^TFields7;
  TView13 = record case Byte of 0: (Filler: array[1..84] of Byte; FieldValue8: Byte) end;
  PFields19 = ^TView13;
  TView14 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..104] of Byte; FieldValue23: Byte) end;
  PFields20 = ^TView14;
  TFields8 = record x: array[1..104] of Byte; v: Byte end;
  TView15 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..84] of Byte; FieldValue8: Byte);
    2: (Filler3: array[1..104] of Byte; FieldValue23: Byte) end;
  TFields9 = record x: array[1..84] of Byte; v: Byte end;
  TView16 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word) end;
  PFields21 = ^TView16;
  TView17 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint) end;
var
  FossArea8Word: Word absolute FossArea8;
  FossArea9Word: Word absolute FossArea9;
  FossArea4Word: Word absolute FossArea4;
  WritArea77Word: Word absolute WritArea77;
  DosUArea46Ptr: Pointer absolute DosUArea46;
  FaxCArea25Ptr: Pointer absolute FaxCArea25;
  ClosArea156Ptr: Pointer absolute ClosArea156;
  FaxCArea26Ptr: Pointer absolute FaxCArea26;
  ClosArea157Ptr: Pointer absolute ClosArea157;
  FaxCArea27Ptr: Pointer absolute FaxCArea27;
  ClosArea154View: TItems absolute ClosArea154;
  ClosArea154View2: TItems2 absolute ClosArea154;
procedure ApFossilUpdateApFossil26(var Arg);
procedure SetApFossil(Arg: Pointer);
procedure SetApFossil2(Arg2: Pointer; var Arg);
procedure AllocateApFossil(var Arg3; Arg2: Byte; Arg: Longint);
procedure fInitPort(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg3: Byte; Arg2: Word; Arg10:
  Word; Arg: Word);
procedure ApFossilUpdateApFossil27(var Arg);
procedure ApFossilUpdateApFossil28(Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
function GetApFossil(Arg2: Longint; var Arg): Byte;
procedure fSetLine(Arg8: Pointer; Arg3: Longint; Arg2: Byte; Arg10: Byte; Arg: Byte);
procedure DispatchApFossil(Arg4: Pointer; var Arg6; var Arg8; var Arg3; var Arg10; Arg: Byte);
procedure SetApFossil12(var Arg2; Arg10: Byte; Arg: Byte);
procedure ApFossilUpdateApFossil29(Arg8: Word; Arg9: Word; var Arg2; var Arg);
function fCharReady(Arg: Pointer): Byte;
procedure ApFossilUpdateApFossil31(Arg: Pointer);
procedure fGetChar(Arg2: Pointer; var Arg);
procedure ApFossilUpdateApFossil32(Arg2: Pointer; var Arg);
procedure ApFossilUpdateApFossil33(Arg2: Pointer; var Arg);
procedure fPutChar(Arg10: Pointer; Arg: Byte);
function ApFossilGetApFossil5(Arg: Pointer): Byte;
function fTransReady(var Arg): Byte;
procedure ApFossilUpdateApFossil34(Arg10: Word; Arg: Word);
procedure ApFossilUpdateApFossil35(Arg2: Word; Arg10: Word; Arg: Word);
procedure ApFossilUpdateApFossil36(Arg2: Word; Arg10: Word; Arg: Word);
procedure ApFossilUpdateApFossil37(Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
procedure ApFossilUpdateApFossil38(Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
procedure SetApFossil6(Arg10: Pointer; Arg: Word);
function ApFossilGetApFossil6(Arg: Pointer): Byte;
function ApFossilGetApFossil7(Arg: Pointer): Byte;
procedure RunApFossil11(Arg9: Pointer; Arg3: Byte; Arg2: Word; Arg10: Word; Arg: Word);
function ApFossilGetApFossil8(var Arg): Byte;
procedure SetApFossil8(var Arg9; Arg3: Byte; Arg2: Word; Arg10: Word; Arg: Word);
function ApFossilGetApFossil9(var Arg): Byte;
procedure ApFossilUpdateApFossil40(Arg9: Word; Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
procedure SetApFossil9(Arg5: Pointer; var Arg7; var Arg9; var Arg2; var Arg);
procedure fBufferFlush(var Arg2; Arg10: Byte; Arg: Byte);
procedure SetApFossil10;
procedure ApFossilUpdateApFossil41;
implementation

{$F+}
procedure ApFossilUpdateApFossil26(var Arg);
begin
  Intr(20, Registers(TByteArray20(Arg)));                             { Call the Serial BIOS. }
end;

{$F+}
procedure SetApFossil(Arg: Pointer);
begin
  with PFields(Arg)^ do
  begin
    FossArea5 := 3;
    FossArea8Word := FieldData;
    ApFossilUpdateApFossil26(FossArea4);
    FieldValue := FossArea4 and FossArea2;
    FieldValue2 := FossArea5 and FossArea;
  end;
end;

{$F+}
procedure SetApFossil2(Arg2: Pointer; var Arg);
begin
  FillChar(Byte(Arg), 21, 255);                                       { Initialise the work area. }
  FossArea10 := Seg(Byte(Arg));
  FossArea9Word := Ofs(Byte(Arg));
  FossArea5 := 27;
  FossArea7 := 21;
  FossArea8Word := PFields2(Arg2)^.v;
  ApFossilUpdateApFossil26(FossArea4);
end;

{$F+}
procedure AllocateApFossil(var Arg3; Arg2: Byte; Arg: Longint);
var
  Value: Byte;
  Num: Byte;
  Temp: Shortint absolute Arg2;
begin
  PortResult := 0;
  FillChar(FossArea4, 20, 0);                                         { Initialise the work area. }
  FossArea5 := 4;
  FossArea6 := 0;
  FossArea8Word := Temp;
  ApFossilUpdateApFossil26(FossArea4);
  if FossArea4Word <> 6484 then
  begin
    PortResult := 2950;
  end
  else if GetAsynPr11(Byte(Arg3), 137) = 0 then
  begin
    PortResult := 8;
  end
  else
  begin
    with PFields3(Pointer(Arg3))^ do
    begin
      Value := 0;
      Num := 9;
      while (Value = 0) and (Num <= 36) do
      begin
        if ClosArea154View[Num]=0 then
        begin
          FieldValue6 := Num;
          ClosArea154View[Num] := Longint(Arg3);
          Value := 1;
        end
        else
        begin
          Inc(Num);
        end;
      end;
      if Value = 0 then
      begin
        UpdateAsynPr11(Byte(Arg3), 137);
        PortResult := 2900;
      end
      else
      begin
        FieldValue5 := Arg2;
        FieldValue7 := 0;
        FieldValue8 := 0;
        FieldValue9 := 0;
        FieldValue10 := 0;
        FieldValue11 := AsynArea57;
        FieldValue12 := AsynArea58;
        FieldValue22 := 0;
        FieldValue23 := 0;
        FieldValue24 := 0;
        FieldValue21 := 0;
        FieldWord := WritArea77Word or WritArea4;
        FieldValue16 := 0;
        FieldValue13 := 0;
        FieldValue14 := 1;
        FieldValue15 := 0;
        FieldValue2 := 0;
        FieldPtr10 := @ApFossilUpdateApFossil27;
        FieldPtr11 := @UpdateAsynPro8;
        FieldPtr12 := nil;
        FieldPtr13 := @AsynPro8GetAsynPro88;
        FieldValue25 := 0;
        FieldValue26 := 0;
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
        FieldValue17 := 0;
        FieldPtr7 := nil;
        FieldPtr8 := nil;
        FieldPtr9 := nil;
        if GetAsynPr11(FieldValue4, FossArea3) = 0 then
        begin
          PortResult := 8;
          ApFossilUpdateApFossil27(Byte(Arg3));
        end
        else
        begin
          FieldCount2 := FieldCount;
          FieldCount3 := FieldCount;
          FieldCount4 := FieldCount;
          Inc(FieldWord6, FossArea3);
          DispatchApFossil(Pointer(Arg3), FieldValue3, FieldValue18, FieldValue19, FieldValue20, 1);
        end;
      end;
    end;
  end;
end;

{$F+}
procedure fInitPort(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg3: Byte; Arg2: Word; Arg10:
  Word; Arg: Word);
var
  Total: Longint absolute Arg10;
  Total2: Longint absolute Arg7;
begin
  PortResult := 0;
  AllocateApFossil(Byte(Arg4), Arg5, Total);
  if PortResult <> 0 then
  begin
    Exit;
  end;
  with PFields4(Pointer(Arg4))^ do
  begin
    fSetLine(Pointer(Arg4), Total2, Arg8, Arg9, Arg3);
    if PortResult <> 0 then
    begin
      UpdateAsynPr11(Byte(Arg4), 137);
      ClosArea154View2[FieldValue6] := nil;
    end;
    FieldWord := Arg or 4096;
  end;
end;

{$F+}
procedure ApFossilUpdateApFossil27(var Arg);
var
  Num: Word;
begin
  PortResult := 0;
  if Longint(Arg)=0 then
  begin
    Exit;
  end;
  Num := PFields5(Pointer(Arg))^.v;
  FossArea5 := 5;
  FossArea8Word := PFields2(Pointer(Arg))^.v;
  ApFossilUpdateApFossil26(FossArea4);
  with PFields6(Pointer(Arg))^ do
  begin
    if FlagIsSet(FieldWord, 4096) <> 0 then                           { Test the selected bits. }
    begin
      UpdateAsynPr11(FieldValue4, FossArea3);
    end;
  end;
  UpdateAsynPr11(Byte(Arg), 137);
  Pointer(Arg) := nil;
  ClosArea154View2[Num] := nil;
end;

{$F+}
procedure ApFossilUpdateApFossil28(Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
begin
  PortResult := 18911;
end;

{$F+}
function GetApFossil(Arg2: Longint; var Arg): Byte;
begin
  GetApFossil := 1;
  case Word(Arg2 div 10) of
    30:
      begin
        Byte(Arg) := 2;
      end;
    60:
      begin
        Byte(Arg) := 3;
      end;
    120:
      begin
        Byte(Arg) := 4;
      end;
    240:
      begin
        Byte(Arg) := 5;
      end;
    480:
      begin
        Byte(Arg) := 6;
      end;
    960:
      begin
        Byte(Arg) := 7;
      end;
    1920:
      begin
        Byte(Arg) := 0;
      end;
    3840:
      begin
        Byte(Arg) := 1;
      end;
  else
    Byte(Arg) := 0;
    GetApFossil := 0;
  end;
end;

{$F+}
procedure fSetLine(Arg8: Pointer; Arg3: Longint; Arg2: Byte; Arg10: Byte; Arg: Byte);
var
  Value: Byte;
  Num: Byte;
  Temp2: Byte;
  Value2: Byte;
  Temp3: Word;
  Temp4: Shortint absolute Arg;
  Temp5: Shortint absolute Arg10;
begin
  PortResult := 0;
  FossArea5 := 0;
  if Arg3=0 then
  begin
    if GetApFossil(PFields7(Arg8)^.v, Value) <> 0 then
    begin
    end;
  end
  else if GetApFossil(Arg3, Value) = 0 then
  begin
    SetApFossil6(Arg8, 8903);
    Exit;
  end;
  case Arg2 of
    0:
      begin
        Num := 0;
      end;
    1:
      begin
        Num := 1;
      end;
    2:
      begin
        Num := 3;
      end;
  else
    SetApFossil6(Arg8, 8907);
    Exit;
  end;
  Value2 := Temp4 - 1;
  Temp2 := Temp5 - 5;
  FossArea4 := Value shl 5 + Num shl 3 + Value2 shl 2 + Temp2;
  FossArea8Word := Shortint(PFields8(Arg8)^.v and 7);
  Temp3 := FossArea4Word;
  ApFossilUpdateApFossil26(FossArea4);
  if Temp3 = FossArea4Word then
  begin
    SetApFossil6(Arg8, 8900);
  end
  else
  begin
    with PFields9(Arg8)^ do
    begin
      if Arg3<>0 then
      begin
        FieldCount5 := Arg3;
      end;
      FieldValue18 := Arg2;
      FieldValue19 := Arg10;
      FieldValue20 := Arg;
    end;
  end;
end;

{$F+}
procedure DispatchApFossil(Arg4: Pointer; var Arg6; var Arg8; var Arg3; var Arg10; Arg: Byte);
var
  Temp2: TByteArray3;
  Temp6: TByteArray18;
  Value3: Byte absolute Temp6;
  Value4: Byte absolute Temp2;
begin
  with PFields9(Arg4)^ do
  begin
    if Arg = 0 then
    begin
      Longint(Arg6) := FieldCount5;
      Byte(Arg8) := FieldValue18;
      Byte(Arg3) := FieldValue19;
      Byte(Arg10) := FieldValue20;
    end
    else
    begin
      SetApFossil2(Arg4, Value3);
      case Value4 shr 5 of
        2:
          begin
            Longint(Arg6) := 300;
          end;
        3:
          begin
            Longint(Arg6) := 600;
          end;
        4:
          begin
            Longint(Arg6) := 1200;
          end;
        5:
          begin
            Longint(Arg6) := 2400;
          end;
        6:
          begin
            Longint(Arg6) := 4800;
          end;
        7:
          begin
            Longint(Arg6) := 9600;
          end;
        0:
          begin
            Longint(Arg6) := 19200;
          end;
        1:
          begin
            Longint(Arg6) := 38400;
          end;
      end;
      Byte(Arg8) := 0;
      Byte(Arg3) := 8;
      Byte(Arg10) := 1;
    end;
  end;
end;

{$F+}
procedure SetApFossil12(var Arg2; Arg10: Byte; Arg: Byte);
begin
  with TView6(Arg2) do
  begin
    FossArea5 := 6;
    FossArea4 := Arg10;
    FossArea8Word := FieldData;
    ApFossilUpdateApFossil26(FossArea4);
    if Arg10 <> 0 then
    begin
      FieldValue7 := FieldValue7 or 1;
    end
    else
    begin
      FieldValue7 := FieldValue7 and 254;
    end;
    if Arg <> 0 then
    begin
      FieldValue7 := FieldValue7 or 2;
    end
    else
    begin
      FieldValue7 := FieldValue7 and 253;
    end;
  end;
end;

{$F+}
procedure ApFossilUpdateApFossil29(Arg8: Word; Arg9: Word; var Arg2; var Arg);
var
  Addr: Pointer absolute Arg9;
begin
  SetApFossil6(Addr, 18911);
  Byte(Arg2) := 1;
  Byte(Arg) := 1;
end;

{$F+}
function fCharReady(Arg: Pointer): Byte;
begin
  with PFields(Arg)^ do
  begin
    FossArea5 := 3;
    FossArea8Word := FieldData;
    ApFossilUpdateApFossil26(FossArea4);
    FieldValue := FossArea4 and FossArea2;
    FieldValue2 := FossArea5 and FossArea;
  end;
  fCharReady := Ord(Odd(FossArea5));
end;

{$F+}
procedure ApFossilUpdateApFossil31(Arg: Pointer);
var
  Num: Word;
  Idx: Integer absolute Num;
  {$F+}
  procedure ApFossilUpdateApFossil30;
  begin
    with PFields10(Arg)^ do
    begin
      FossArea5 := 24;
      FossArea10 := FieldWord8;
      FossArea9Word := FieldWord7;
      FossArea7 := Num;
      FossArea8Word := FieldData;
      ApFossilUpdateApFossil26(FossArea4);
      Inc(FieldWord3, FossArea4Word);
      Inc(FieldWord7, FossArea4Word);
      if FieldCount2=FieldCount4 then
      begin
        FieldCount2 := FieldCount;
      end;
    end;
  end;

begin
  with PFields11(Arg)^ do
  begin
    if FieldWord7 >= FieldWord10 then
    begin
      if fCharReady(Arg) <> 0 then
      begin
        Num := FieldWord6 - FieldWord7;
        ApFossilUpdateApFossil30;
      end;
      if (fCharReady(Arg) <> 0) and (FieldCount=FieldCount2) then
      begin
        Num := FieldWord10 - FieldWord9;
        if Idx > 0 then
        begin
          ApFossilUpdateApFossil30;
        end;
      end;
    end
    else if fCharReady(Arg) <> 0 then
    begin
      Num := FieldWord10 - FieldWord7;
      if Idx > 0 then
      begin
        ApFossilUpdateApFossil30;
      end;
    end;
  end;
end;

{$F+}
procedure fGetChar(Arg2: Pointer; var Arg);
begin
  with PFields12(Arg2)^ do
  begin
    if ApFossilGetApFossil5(Arg2) <> 0 then
    begin
      FossArea5 := 2;
      FossArea8Word := FieldData;
      ApFossilUpdateApFossil26(FossArea4);
      if FossArea5 and 7 = 7 then
      begin
        Byte(Arg) := 255;
        SetApFossil6(Arg2, 12923);
      end
      else
      begin
        Byte(Arg) := FossArea4;
        FieldValue2 := FossArea5 and FossArea;
      end;
    end
    else
    begin
      SetApFossil6(Arg2, 12922);
    end;
  end;
end;

{$F+}
procedure ApFossilUpdateApFossil32(Arg2: Pointer; var Arg);
begin
  with PFields13(Arg2)^ do
  begin
    if (FieldCount2=FieldCount3) and (fCharReady(Arg2) <> 0) then
    begin
      ApFossilUpdateApFossil31(Arg2);
    end;
    if FieldWord3 > 0 then
    begin
      Byte(Arg) := PByte(FieldPtr14)^;
      Inc(FieldWord10);
      if FieldCount3=FieldCount4 then
      begin
        FieldCount3 := FieldCount;
      end;
      Dec(FieldWord3);
    end
    else
    begin
      SetApFossil6(Arg2, 12922);
    end;
  end;
end;

{$F+}
procedure ApFossilUpdateApFossil33(Arg2: Pointer; var Arg);
begin
  PortResult := 0;
  if FlagIsSet(PFields14(Arg2)^.v, 4096) <> 0 then                    { Test the selected bits. }
  begin
    ApFossilUpdateApFossil32(Arg2, Byte(Arg));
  end
  else
  begin
    fGetChar(Arg2, Byte(Arg));
  end;
end;

{$F+}
procedure fPutChar(Arg10: Pointer; Arg: Byte);
begin
  PortResult := 0;
  with PFields(Arg10)^ do
  begin
    FossArea4 := Arg;
    if FlagIsSet(FossArea11, 8192) <> 0 then                          { Test the selected bits. }
    begin
      FossArea5 := 1;
    end
    else
    begin
      FossArea5 := 11;
    end;
    FossArea8Word := FieldData;
    ApFossilUpdateApFossil26(FossArea4);
    { Test the selected bits. }
    if (FlagIsSet(FossArea11, 8192) = 0) and (FossArea4Word = 0) then
    begin
      SetApFossil6(Arg10, 12921);
    end
    else
    begin
      FieldValue := FossArea4 and FossArea2;
      FieldValue2 := FossArea5 and FossArea;
    end;
  end;
end;

{$F+}
function ApFossilGetApFossil5(Arg: Pointer): Byte;
begin
  with PFields15(Arg)^ do
  begin
    ApFossilGetApFossil5 := fCharReady(Arg);
    { Test the selected bits. }
    if (FlagIsSet(FieldWord, 4096) <> 0) and (FieldCount2<>FieldCount3) then
    begin
      ApFossilGetApFossil5 := 1;
    end;
  end;
end;

{$F+}
function fTransReady(var Arg): Byte;
begin
  with TView(Arg) do
  begin
    FossArea5 := 3;
    FossArea8Word := FieldData;
    ApFossilUpdateApFossil26(FossArea4);
    FieldValue := FossArea4 and FossArea2;
    FieldValue2 := FossArea5 and FossArea;
  end;
  fTransReady := Ord(FossArea5 and 32 = 32);
end;

{$F+}
procedure ApFossilUpdateApFossil34(Arg10: Word; Arg: Word);
var
  Addr2: Pointer absolute Arg;
begin
  SetApFossil6(Addr2, 18911);
end;

{$F+}
procedure ApFossilUpdateApFossil35(Arg2: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure ApFossilUpdateApFossil36(Arg2: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure ApFossilUpdateApFossil37(Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure ApFossilUpdateApFossil38(Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure SetApFossil6(Arg10: Pointer; Arg: Word);
var
  Value5: Byte absolute Arg;
begin
  PortResult := Arg;
  with PFields16(Arg10)^ do
  begin
    if @UpdateAsynPro8<>FieldPtr11 then
    begin
      FieldData2(FieldCount6, Value5);
      if FieldValue25 <> 0 then
      begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;

{$F+}
function ApFossilGetApFossil6(Arg: Pointer): Byte;
begin
  SetApFossil(Arg);
  ApFossilGetApFossil6 := PFields17(Arg)^.v;
end;

{$F+}
function ApFossilGetApFossil7(Arg: Pointer): Byte;
begin
  SetApFossil(Arg);
  ApFossilGetApFossil7 := PFields18(Arg)^.v;
end;

{$F+}
procedure RunApFossil11(Arg9: Pointer; Arg3: Byte; Arg2: Word; Arg10: Word; Arg: Word);
  {$F+}
  procedure ApFossilUpdateApFossil39(var InnerArg);
  begin
    with PFields19(Arg9)^ do
    begin
      if FlagIsSet(FieldValue8, 2) <> 0 then                          { Test the selected bits. }
      begin
        Byte(InnerArg) := Byte(InnerArg) or 1;
      end;
      if FlagIsSet(FieldValue8, 1) <> 0 then
      begin
        Byte(InnerArg) := Byte(InnerArg) or 8;
      end;
    end;
  end;

begin
  PortResult := 0;
  with PFields20(Arg9)^ do
  begin
    if Arg3 <> 0 then
    begin
      if Arg and 10 <> 10 then
      begin
        SetApFossil6(Arg9, 8904);
        Exit;
      end;
      FossArea5 := 15;
      FossArea4 := 2;
      ApFossilUpdateApFossil39(FossArea4);
      FossArea8Word := FieldData;
      ApFossilUpdateApFossil26(FossArea4);
      FieldValue23 := 1;
    end
    else
    begin
      FossArea5 := 15;
      FossArea4 := 0;
      ApFossilUpdateApFossil39(FossArea4);
      FossArea8Word := FieldData;
      ApFossilUpdateApFossil26(FossArea4);
      FieldValue23 := 0;
    end;
  end;
end;

{$F+}
function ApFossilGetApFossil8(var Arg): Byte;
var
  Temp3: TByteArray5;
begin
  if TFields8(Arg).v = 1 then
  begin
    ApFossilGetApFossil8 := 1;
  end
  else
  begin
    ApFossilGetApFossil8 := 0;
  end;
end;

{$F+}
procedure SetApFossil8(var Arg9; Arg3: Byte; Arg2: Word; Arg10: Word; Arg: Word);
var
  Value5: Byte absolute Arg;
begin
  PortResult := 0;
  with TView15(Arg9) do
  begin
    if Arg3 <> 0 then
    begin
      if FlagIsSet(Arg, 2) <> 0 then                                  { Test the selected bits. }
      begin
        FossArea4 := 1;
      end
      else
      begin
        FossArea4 := 0;
      end;
      if FlagIsSet(Arg, 1) <> 0 then
      begin
        FossArea4 := FossArea4 or 8;
      end;
      FossArea5 := 15;
      FossArea8Word := FieldData;
      if FieldValue23 = 1 then
      begin
        FossArea4 := FossArea4 or 2;
      end;
      ApFossilUpdateApFossil26(FossArea4);
      FieldValue8 := Value5;
    end
    else
    begin
      FossArea5 := 15;
      FossArea4 := 0;
      if FieldValue23 = 1 then
      begin
        FossArea4 := FossArea4 or 2;
      end;
      FossArea8Word := FieldData;
      ApFossilUpdateApFossil26(FossArea4);
      FieldValue8 := 0;
    end;
  end;
end;

{$F+}
function ApFossilGetApFossil9(var Arg): Byte;
var
  Temp3: TByteArray5;
begin
  if TFields9(Arg).v <> 0 then
  begin
    ApFossilGetApFossil9 := 1;
  end
  else
  begin
    ApFossilGetApFossil9 := 0;
  end;
end;

{$F+}
procedure ApFossilUpdateApFossil40(Arg9: Word; Arg3: Word; Arg2: Word; Arg10: Word; Arg: Word);
var
  Addr3: Pointer absolute Arg3;
begin
  SetApFossil6(Addr3, 18911);
end;

{$F+}
procedure SetApFossil9(Arg5: Pointer; var Arg7; var Arg9; var Arg2; var Arg);
var
  Temp7: TByteArray7;
  Num2: Word;
  Num3: Word;
  Num4: Word;
  Temp6: TByteArray8;
  Num5: Word;
  Num6: Word;
  Temp8: TByteArray4;
  Value3: Byte absolute Temp6;
  Num7: Word absolute Temp7;
  Num8: Word absolute Temp8;
begin
  SetApFossil2(Arg5, Value3);
  with PFields21(Arg5)^ do
  begin
    Word(Arg7) := Num3;
    if FieldWord and 16384 = 16384 then
    begin
      Num6 := Num7;
      { Test the selected bits. }
      if (FlagIsSet(FieldWord, 32768) <> 0) and (Num2 - 1 = Num6) then
      begin
        Num6 := Num2;
      end;
      Word(Arg9) := Num6;
    end
    else
    begin
      Word(Arg9) := 0;
      if Num2 <> 0 then
      begin
        Num8 := Word(Longint(Num7) * 100 div Num2);
        if Num8 > 90 then
        begin
          Word(Arg9) := 65535;
        end;
      end
      else
      begin
        Word(Arg9) := 65535;
      end;
    end;
    Word(Arg2) := Num4 - Num3;
    Num5 := Num2 - Num7;
    if (FlagIsSet(FieldWord, 32768) <> 0) and (Num5 = 1) then         { Test the selected bits. }
    begin
      Num5 := 0;
    end;
  end;
  Word(Arg) := Num5;
end;

{$F+}
procedure fBufferFlush(var Arg2; Arg10: Byte; Arg: Byte);
begin
  with TView17(Arg2) do
  begin
    if Arg10 <> 0 then
    begin
      FossArea5 := 10;
      FossArea8Word := FieldData;
      ApFossilUpdateApFossil26(FossArea4);
    end;
    if Arg <> 0 then
    begin
      FossArea5 := 9;
      FossArea8Word := FieldData;
      ApFossilUpdateApFossil26(FossArea4);
    end;
  end;
end;

{$F+}
procedure SetApFossil10;
begin
  WritArea129 := @fInitPort;
  AsynArea86 := @AllocateApFossil;
  WritArea130 := @ApFossilUpdateApFossil27;
  DosUArea46Ptr := @fSetLine;
  AsynArea87 := @DispatchApFossil;
  FaxCArea25Ptr := @SetApFossil12;
  WritArea131 := @ApFossilUpdateApFossil29;
  ClosArea156Ptr := @ApFossilUpdateApFossil33;
  FaxCArea26Ptr := @fPutChar;
  ClosArea157Ptr := @ApFossilGetApFossil5;
  AsynArea90 := @fTransReady;
  DownArea52 := @ApFossilUpdateApFossil34;
  MainArea12 := @ApFossilUpdateApFossil35;
  MainArea13 := @ApFossilUpdateApFossil36;
  MainArea14 := @ApFossilUpdateApFossil37;
  MainArea15 := @ApFossilUpdateApFossil38;
  FaxCArea27Ptr := @SetApFossil6;
  AsynArea91 := @ApFossilGetApFossil6;
  AsynArea92 := @ApFossilGetApFossil7;
  AsynArea93 := @RunApFossil11;
  AsynArea94 := @ApFossilGetApFossil8;
  AsynArea95 := @SetApFossil8;
  AsynArea96 := @ApFossilGetApFossil9;
  AsynArea97 := @ApFossilUpdateApFossil40;
  AsynArea98 := @SetApFossil9;
  AsynArea99 := @fBufferFlush;
  AsynArea100 := @ApFossilUpdateApFossil28;
end;

{$F+}
procedure ApFossilUpdateApFossil41;
begin
  AsynArea101 := @fPutChar;
end;

end.
