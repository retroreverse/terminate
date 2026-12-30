{ Com driver thunks. }
{$G+,A-}
unit UartPort;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32, AsynPro8, AsynPr11;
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
    5: (Filler6: array[1..26] of Byte; FieldValue3: Byte);
    6: (Filler7: array[1..26] of Byte; FieldCount: Longint);
    7: (Filler8: array[1..26] of Byte; FieldPtr: Pointer);
    8: (Filler9: array[1..30] of Byte; FieldCount2: Longint);
    9: (Filler10: array[1..30] of Byte; FieldPtr2: Pointer);
    10: (Filler11: array[1..34] of Byte; FieldCount3: Longint);
    11: (Filler12: array[1..38] of Byte; FieldCount4: Longint);
    12: (Filler13: array[1..38] of Byte; FieldPtr3: Pointer);
    13: (Filler14: array[1..38] of Byte; FieldWord6: Word);
    14: (Filler15: array[1..42] of Byte; FieldPtr4: Pointer);
    15: (Filler16: array[1..46] of Byte; FieldPtr5: Pointer);
    16: (Filler17: array[1..54] of Byte; FieldPtr6: Pointer);
    17: (Filler18: array[1..58] of Byte; FieldPtr7: Pointer);
    18: (Filler19: array[1..62] of Byte; FieldPtr8: Pointer);
    19: (Filler20: array[1..66] of Byte; FieldPtr9: Pointer);
    20: (Filler21: array[1..74] of Byte; FieldValue4: Byte);
    21: (Filler22: array[1..74] of Byte; FieldData: Shortint);
    22: (Filler23: array[1..78] of Byte; FieldValue5: Byte);
    23: (Filler24: array[1..81] of Byte; FieldValue6: Byte);
    24: (Filler25: array[1..82] of Byte; FieldValue2: Byte);
    25: (Filler26: array[1..84] of Byte; FieldValue7: Byte);
    26: (Filler27: array[1..85] of Byte; FieldValue8: Byte);
    27: (Filler28: array[1..86] of Byte; FieldValue9: Byte);
    28: (Filler29: array[1..87] of Byte; FieldValue10: Byte);
    29: (Filler30: array[1..88] of Byte; FieldValue11: Byte);
    30: (Filler31: array[1..89] of Byte; FieldValue12: Byte);
    31: (Filler32: array[1..90] of Byte; FieldValue13: Byte);
    32: (Filler33: array[1..91] of Byte; FieldValue14: Byte);
    33: (Filler34: array[1..93] of Byte; FieldValue15: Byte);
    34: (Filler35: array[1..94] of Byte; FieldValue16: Byte);
    35: (Filler36: array[1..100] of Byte; FieldValue17: Byte);
    36: (Filler37: array[1..102] of Byte; FieldValue18: Byte);
    37: (Filler38: array[1..104] of Byte; FieldValue19: Byte);
    38: (Filler39: array[1..105] of Byte; FieldValue20: Byte);
    39: (Filler40: array[1..107] of Byte; FieldValue21: Byte);
    40: (Filler41: array[1..108] of Byte; FieldValue22: Byte);
    41: (Filler42: array[1..109] of Byte; FieldPtr10: Pointer);
    42: (Filler43: array[1..113] of Byte; FieldPtr11: Pointer);
    43: (Filler44: array[1..117] of Byte; FieldPtr12: Pointer);
    44: (Filler45: array[1..121] of Byte; FieldPtr13: Pointer) end;
  PFields2 = ^TView2;
  TItems2 = array[0..16249] of Pointer;
  TView3 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..74] of Byte; FieldData: Shortint);
    2: (Filler3: array[1..78] of Byte; FieldValue5: Byte) end;
  PFields3 = ^TView3;
  TFields = record x: array[1..78] of Byte; v: Byte end;
  PFields4 = ^TFields;
  TView4 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..26] of Byte; FieldValue3: Byte) end;
  PFields5 = ^TView4;
  TFields2 = record x: array[1..74] of Byte; v: Shortint end;
  PFields6 = ^TFields2;
  TFields3 = record x: array[1..22] of Byte; v: Longint end;
  PFields7 = ^TFields3;
  TView5 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldCount5: Longint);
    1: (Filler2: array[1..80] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..82] of Byte; FieldValue2: Byte);
    3: (Filler4: array[1..96] of Byte; FieldValue23: Byte);
    4: (Filler5: array[1..97] of Byte; FieldValue24: Byte);
    5: (Filler6: array[1..98] of Byte; FieldValue25: Byte) end;
  PFields8 = ^TView5;
  TView6 = record case Byte of 0: (Filler: array[1..22] of Byte; FieldCount5: Longint);
    1: (Filler2: array[1..74] of Byte; FieldData: Shortint);
    2: (Filler3: array[1..96] of Byte; FieldValue23: Byte);
    3: (Filler4: array[1..97] of Byte; FieldValue24: Byte);
    4: (Filler5: array[1..98] of Byte; FieldValue25: Byte) end;
  PFields9 = ^TView6;
  TView7 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..80] of Byte; FieldValue: Byte);
    2: (Filler3: array[1..81] of Byte; FieldValue6: Byte);
    3: (Filler4: array[1..82] of Byte; FieldValue2: Byte) end;
  TView8 = record case Byte of 0: (Filler: array[1..6] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..26] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..30] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..30] of Byte; FieldWord7: Word);
    4: (Filler5: array[1..32] of Byte; FieldWord8: Word);
    5: (Filler6: array[1..38] of Byte; FieldCount4: Longint);
    6: (Filler7: array[1..74] of Byte; FieldData: Shortint) end;
  PFields10 = ^TView8;
  TView9 = record case Byte of 0: (Filler: array[1..26] of Byte; FieldCount: Longint);
    1: (Filler2: array[1..26] of Byte; FieldWord9: Word);
    2: (Filler3: array[1..30] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..30] of Byte; FieldWord7: Word);
    4: (Filler5: array[1..34] of Byte; FieldWord10: Word);
    5: (Filler6: array[1..38] of Byte; FieldWord6: Word) end;
  PFields11 = ^TView9;
  TView10 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint);
    1: (Filler2: array[1..82] of Byte; FieldValue2: Byte);
    2: (Filler3: array[1..89] of Byte; FieldValue12: Byte) end;
  PFields12 = ^TView10;
  PByte = ^Byte;
  TView11 = record case Byte of 0: (Filler: array[1..6] of Byte; FieldWord3: Word);
    1: (Filler2: array[1..26] of Byte; FieldCount: Longint);
    2: (Filler3: array[1..30] of Byte; FieldCount2: Longint);
    3: (Filler4: array[1..34] of Byte; FieldCount3: Longint);
    4: (Filler5: array[1..34] of Byte; FieldPtr14: Pointer);
    5: (Filler6: array[1..34] of Byte; FieldWord10: Word);
    6: (Filler7: array[1..38] of Byte; FieldCount4: Longint) end;
  PFields13 = ^TView11;
  TFields4 = record x: array[1..2] of Byte; v: Word end;
  PFields14 = ^TFields4;
  TView12 = record case Byte of 0: (Filler: array[1..2] of Byte; FieldWord: Word);
    1: (Filler2: array[1..30] of Byte; FieldCount2: Longint);
    2: (Filler3: array[1..34] of Byte; FieldCount3: Longint) end;
  PFields15 = ^TView12;
  TView13 = record case Byte of 0: (Filler: array[1..74] of Byte; FieldData: Shortint) end;
  TView14 = record case Byte of 0: (Filler: array[1..107] of Byte; FieldValue21: Byte);
    1: (Filler2: array[1..113] of Byte; FieldPtr11: Pointer);
    2: (Filler3: array[1..113] of Byte; FieldData2: TCallBack22);
    3: (Filler4: array[1..117] of Byte; FieldCount6: Longint) end;
  PFields16 = ^TView14;
  TFields5 = record x: array[1..82] of Byte; v: Byte end;
  PFields17 = ^TFields5;
  TFields6 = record x: array[1..80] of Byte; v: Byte end;
  PFields18 = ^TFields6;
  TView15 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldWord2: Word);
    1: (Filler2: array[1..74] of Byte; FieldData: Shortint);
    2: (Filler3: array[1..84] of Byte; FieldValue7: Byte);
    3: (Filler4: array[1..104] of Byte; FieldValue19: Byte) end;
  PFields19 = ^TView15;
  TFields7 = record x: array[1..104] of Byte; v: Byte end;
  TView16 = record case Byte of 0: (Filler: array[1..4] of Byte; FieldWord2: Word);
    1: (Filler2: array[1..8] of Byte; FieldWord4: Word);
    2: (Filler3: array[1..74] of Byte; FieldData: Shortint);
    3: (Filler4: array[1..84] of Byte; FieldValue7: Byte);
    4: (Filler5: array[1..104] of Byte; FieldValue19: Byte) end;
  PFields20 = ^TView16;
  TFields8 = record x: array[1..84] of Byte; v: Byte end;
  PFields21 = ^TView13;
  TFields9 = record x: array[1..4] of Byte; v: Word end;
  PFields22 = ^TFields9;
  TFields10 = record x: array[1..8] of Byte; v: Word end;
  PFields23 = ^TFields10;
  TView17 = record case Byte of 0: (Filler: Byte) end;
  PFields24 = ^TView17;
var
  UartArea8Word: Word absolute UartArea8;
  UartArea6Word: Word absolute UartArea6;
  WritArea77Word: Word absolute WritArea77;
  UartArea4Word: Word absolute UartArea4;
  UartArea9Value: Byte absolute UartArea9;
  UartArea2Word: Word absolute UartArea2;
  DosUArea46Ptr: Pointer absolute DosUArea46;
  FaxCArea25Ptr: Pointer absolute FaxCArea25;
  ClosArea156Ptr: Pointer absolute ClosArea156;
  FaxCArea26Ptr: Pointer absolute FaxCArea26;
  ClosArea157Ptr: Pointer absolute ClosArea157;
  FaxCArea27Ptr: Pointer absolute FaxCArea27;
  ClosArea154View: TItems absolute ClosArea154;
  ClosArea154View2: TItems2 absolute ClosArea154;
procedure UpdateUartPort(var Arg);
procedure UartPortUpdateUartPort(Arg: Pointer);
procedure UartPortUpdateUartPort2(var Arg2; Arg3: Byte; Arg: Longint);
procedure UartPortUpdateUartPort3(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg2: Byte; Arg3:
  Word; Arg10: Word; Arg: Word);
procedure UartPortUpdateUartPort4(var Arg);
procedure UartPortUpdateUartPort5(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
function GetUartPort(Arg3: Longint; var Arg): Byte;
procedure UartPortUpdateUartPort6(Arg8: Pointer; Arg2: Longint; Arg3: Byte; Arg10: Byte; Arg: Byte);
procedure UartPortUpdateUartPort7(Arg4: Pointer; var Arg6; var Arg8; var Arg2; var Arg10; Arg: Byte);
procedure UartPortUpdateUartPort8(var Arg3; Arg10: Byte; Arg: Byte);
procedure UartPortUpdateUartPort9(var Arg9; var Arg3; var Arg);
function UartPortGetUartPort(Arg: Pointer): Byte;
procedure UartPortUpdateUartPort11(Arg: Pointer);
procedure UartPortUpdateUartPort12(Arg3: Pointer; var Arg);
procedure UartPortUpdateUartPort13(Arg3: Pointer; var Arg);
procedure UartPortUpdateUartPort14(Arg3: Pointer; var Arg);
procedure UartPortUpdateUartPort15(Arg10: Pointer; Arg: Byte);
function UartPortGetUartPort2(Arg: Pointer): Byte;
function UartPortGetUartPort3(var Arg): Byte;
procedure UartPortUpdateUartPort16(var Arg);
procedure UartPortUpdateUartPort17(Arg3: Word; Arg10: Word; Arg: Word);
procedure UartPortUpdateUartPort18(Arg3: Word; Arg10: Word; Arg: Word);
procedure UartPortUpdateUartPort19(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure UartPortUpdateUartPort20(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
procedure UartPortUpdateUartPort21(Arg10: Pointer; Arg: Word);
function UartPortGetUartPort4(Arg: Pointer): Byte;
function UartPortGetUartPort5(Arg: Pointer): Byte;
procedure UartPortUpdateUartPort22(Arg9: Pointer; Arg2: Byte; Arg3: Word; Arg10: Word; Arg: Word);
function UartPortGetUartPort6(var Arg): Byte;
procedure UartPortUpdateUartPort23(Arg9: Pointer; Arg2: Byte; Arg3: Word; Arg10: Word; Arg: Word);
function UartPortGetUartPort7(var Arg): Byte;
procedure UartPortUpdateUartPort24(Arg2: Pointer; Arg3: Byte; Arg10: Byte; Arg: Byte);
procedure UartPortUpdateUartPort25(Arg5: Pointer; var Arg7; var Arg9; var Arg3; var Arg);
procedure UartPortUpdateUartPort26(Arg3: Pointer; Arg10: Byte; Arg: Byte);
procedure UartPortUpdateUartPort27;
procedure UartPortUpdateUartPort28;
implementation

{$F+}
procedure UpdateUartPort(var Arg);
begin
  Intr(20, Registers(TByteArray20(Arg)));                             { Call the Serial BIOS. }
end;

{$F+}
procedure UartPortUpdateUartPort(Arg: Pointer);
begin
  with PFields(Arg)^ do
  begin
    UartArea3 := 3;
    UartArea8Word := FieldData;
    UpdateUartPort(UartArea2);
    FieldValue := UartArea2;
    FieldValue2 := UartArea3;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort2(var Arg2; Arg3: Byte; Arg: Longint);
var
  Value: Byte;
  Temp: Byte;
  Temp2: TByteArray2;
  Temp3: Shortint absolute Arg3;
begin
  PortResult := 0;
  UartArea3 := 6;
  UartArea2 := 1;
  UartArea8Word := Temp3;
  UartArea6Word := 255;
  UpdateUartPort(UartArea2);
  if UartArea6Word = 255 then
  begin
    PortResult := 8900;
  end
  else if UartArea3 = 255 then
  begin
    PortResult := 2960;
  end;
  if PortResult = 0 then
  begin
    if GetAsynPr11(Byte(Arg2), 137) = 0 then
    begin
      PortResult := 8;
    end
    else
    begin
      with PFields2(Pointer(Arg2))^ do
      begin
        Value := 0;
        Temp := 9;
        while (Value = 0) and (Temp <= 36) do
        begin
          if ClosArea154View[Temp]=0 then
          begin
            FieldValue5 := Temp;
            ClosArea154View[Temp] := Longint(Arg2);
            Value := 1;
          end
          else
          begin
            Inc(Temp);
          end;
        end;
        if Value = 0 then
        begin
          UpdateAsynPr11(Byte(Arg2), 137);
          PortResult := 2900;
        end
        else
        begin
          FieldValue4 := Arg3;
          FieldValue6 := 0;
          FieldValue7 := 0;
          FieldValue8 := 0;
          FieldValue9 := 0;
          FieldValue10 := AsynArea57;
          FieldValue11 := AsynArea58;
          FieldValue18 := 0;
          FieldValue19 := 0;
          FieldValue20 := 0;
          FieldValue17 := 0;
          FieldWord := WritArea77Word or WritArea3;
          FieldValue15 := 0;
          FieldValue12 := 0;
          FieldValue13 := 1;
          FieldValue14 := 0;
          FieldValue2 := 0;
          FieldPtr10 := @UartPortUpdateUartPort4;
          FieldPtr11 := @UpdateAsynPro8;
          FieldPtr12 := nil;
          FieldPtr13 := @AsynPro8GetAsynPro88;
          FieldValue21 := 0;
          FieldValue22 := 0;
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
          FieldValue16 := 0;
          FieldPtr7 := nil;
          FieldPtr8 := nil;
          FieldPtr9 := nil;
          UartArea3 := 27;
          UartArea8Word := FieldData;
          UartArea2 := 0;
          UartArea4Word := 0;
          UpdateUartPort(UartArea2);
          if UartArea9Value <> 255 then
          begin
            FieldWord4 := UartArea4Word;
          end;
          UartArea3 := 27;
          UartArea8Word := FieldData;
          UartArea2 := 1;
          UpdateUartPort(UartArea2);
          if UartArea9Value <> 255 then
          begin
            FieldWord2 := UartArea4Word;
          end;
          if GetAsynPr11(FieldValue3, UartArea) = 0 then
          begin
            PortResult := 8;
            UartPortUpdateUartPort4(Byte(Arg2));
          end
          else
          begin
            FieldCount2 := FieldCount;
            FieldCount3 := FieldCount;
            FieldCount4 := FieldCount;
            Inc(FieldWord6, UartArea);
            UartArea3 := 32;
            UartArea8Word := FieldData;
            if UartArea11 and 32768 = 32768 then
            begin
              UartArea2 := 1;
            end
            else
            begin
              UartArea2 := 0;
            end;
            UpdateUartPort(UartArea2);
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort3(var Arg4; Arg5: Byte; Arg6: Word; Arg7: Word; Arg8: Byte; Arg9: Byte; Arg2: Byte; Arg3:
  Word; Arg10: Word; Arg: Word);
var
  Total: Longint absolute Arg10;
  Total2: Longint absolute Arg7;
begin
  PortResult := 0;
  UartPortUpdateUartPort2(Byte(Arg4), Arg5, Total);
  if PortResult = 0 then
  begin
    with PFields3(Pointer(Arg4))^ do
    begin
      UartPortUpdateUartPort6(Pointer(Arg4), Total2, Arg8, Arg9, Arg2);
      if PortResult <> 0 then
      begin
        UpdateAsynPr11(Byte(Arg4), 137);
        ClosArea154View2[FieldValue5] := nil;
      end;
      FieldWord := Arg or 4096;
      if FieldWord and 16384 = 16384 then
      begin
        UartArea3 := 30;
        UartArea8Word := FieldData;
        UartArea4Word := 0;
        UpdateUartPort(UartArea2);
      end;
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort4(var Arg);
var
  Temp: Word;
begin
  PortResult := 0;
  Temp := PFields4(Pointer(Arg))^.v;
  with PFields5(Pointer(Arg))^ do
  begin
    if FlagIsSet(FieldWord, 4096) <> 0 then                           { Test the selected bits. }
    begin
      UpdateAsynPr11(FieldValue3, UartArea);
    end;
  end;
  UpdateAsynPr11(Byte(Arg), 137);
  Pointer(Arg) := nil;
  ClosArea154View2[Temp] := nil;
end;

{$F+}
procedure UartPortUpdateUartPort5(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
function GetUartPort(Arg3: Longint; var Arg): Byte;
begin
  GetUartPort := 1;
  case Word(Arg3 div 10) of
    11:
      begin
        Byte(Arg) := 0;
      end;
    15:
      begin
        Byte(Arg) := 1;
      end;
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
        Byte(Arg) := 8;
      end;
    3840:
      begin
        Byte(Arg) := 9;
      end;
    5760:
      begin
        Byte(Arg) := 10;
      end;
    7680:
      begin
        Byte(Arg) := 11;
      end;
    11520:
      begin
        Byte(Arg) := 12;
      end;
    5:
      begin
        Byte(Arg) := 13;
      end;
    7:
      begin
        Byte(Arg) := 14;
      end;
    13:
      begin
        Byte(Arg) := 15;
      end;
    20:
      begin
        Byte(Arg) := 16;
      end;
    180:
      begin
        Byte(Arg) := 17;
      end;
  else
    Byte(Arg) := 0;
    GetUartPort := 0;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort6(Arg8: Pointer; Arg2: Longint; Arg3: Byte; Arg10: Byte; Arg: Byte);
var
  Temp4: Shortint absolute Arg;
  Temp5: Shortint absolute Arg10;
begin
  PortResult := 0;
  UartArea3 := 4;
  UartArea8Word := PFields6(Arg8)^.v;
  UartArea2 := 0;
  case Arg3 of
    0:
      begin
        UartArea5 := 0;
      end;
    1:
      begin
        UartArea5 := 1;
      end;
    2:
      begin
        UartArea5 := 2;
      end;
  else
    UartPortUpdateUartPort21(Arg8, 8904);
    Exit;
  end;
  UartArea4 := Temp4 - 1;
  UartArea7 := Temp5 - 5;
  if Arg2=0 then
  begin
    if GetUartPort(PFields7(Arg8)^.v, UartArea6) <> 0 then
    begin
    end;
  end
  else if GetUartPort(Arg2, UartArea6) = 0 then
  begin
    UartPortUpdateUartPort21(Arg8, 8903);
    Exit;
  end;
  UpdateUartPort(UartArea2);
  if UartArea3 = 255 then
  begin
    UartPortUpdateUartPort21(Arg8, 12960);
  end
  else
  begin
    with PFields8(Arg8)^ do
    begin
      FieldValue2 := UartArea3;
      FieldValue := UartArea2;
      if Arg2<>0 then
      begin
        FieldCount5 := Arg2;
      end;
      FieldValue23 := Arg3;
      FieldValue24 := Arg10;
      FieldValue25 := Arg;
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort7(Arg4: Pointer; var Arg6; var Arg8; var Arg2; var Arg10; Arg: Byte);
begin
  with PFields9(Arg4)^ do
  begin
    if Arg <> 0 then
    begin
      UartArea3 := 12;
      UartArea8Word := FieldData;
      UpdateUartPort(UartArea2);
      if UartArea3 = 255 then
      begin
        UartPortUpdateUartPort21(Arg4, 12960);
      end
      else
      begin
        case UartArea5 of
          0:
            begin
              FieldValue23 := 0;
            end;
          1:
            begin
              FieldValue23 := 1;
            end;
          2:
            begin
              FieldValue23 := 2;
            end;
        end;
        FieldValue25 := UartArea4 + 1;
        FieldValue24 := UartArea7 + 5;
        case UartArea6 of
          2:
            begin
              FieldCount5 := 300;
            end;
          3:
            begin
              FieldCount5 := 600;
            end;
          4:
            begin
              FieldCount5 := 1200;
            end;
          5:
            begin
              FieldCount5 := 2400;
            end;
          6:
            begin
              FieldCount5 := 4800;
            end;
          7:
            begin
              FieldCount5 := 9600;
            end;
          8:
            begin
              FieldCount5 := 19200;
            end;
          9:
            begin
              FieldCount5 := 38400;
            end;
          10:
            begin
              FieldCount5 := 57600;
            end;
          12:
            begin
              FieldCount5 := 115200;
            end;
        end;
      end;
    end;
    Longint(Arg6) := FieldCount5;
    Byte(Arg8) := FieldValue23;
    Byte(Arg2) := FieldValue24;
    Byte(Arg10) := FieldValue25;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort8(var Arg3; Arg10: Byte; Arg: Byte);
begin
  with TView7(Arg3) do
  begin
    UartArea3 := 5;
    UartArea8Word := FieldData;
    UartArea2 := 1;
    UartArea4 := 0;
    FieldValue6 := 0;
    if Arg10 <> 0 then
    begin
      UartArea4 := 1;
      FieldValue6 := 1;
    end;
    if Arg <> 0 then
    begin
      UartArea4 := UartArea4 or 2;
      FieldValue6 := FieldValue6 or 2;
    end;
    UpdateUartPort(UartArea2);
    FieldValue2 := UartArea3;
    FieldValue := UartArea2;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort9(var Arg9; var Arg3; var Arg);
begin
  with TView(Arg9) do
  begin
    UartArea3 := 5;
    UartArea8Word := FieldData;
    UartArea2 := 0;
    UpdateUartPort(UartArea2);
    FieldValue2 := UartArea3;
    FieldValue := UartArea2;
  end;
  Boolean(Arg3) := UartArea4 and 1 = 1;
  Boolean(Arg) := UartArea4 and 2 = 2;
end;

{$F+}
function UartPortGetUartPort(Arg: Pointer): Byte;
begin
  with PFields(Arg)^ do
  begin
    UartArea3 := 3;
    UartArea8Word := FieldData;
    UpdateUartPort(UartArea2);
    FieldValue := UartArea2;
    FieldValue2 := UartArea3;
  end;
  UartPortGetUartPort := Ord(Odd(UartArea3));
end;

{$F+}
procedure UartPortUpdateUartPort11(Arg: Pointer);
var
  Temp: Word;
  Idx: Integer absolute Temp;
  {$F+}
  procedure UartPortUpdateUartPort10;
  begin
    with PFields10(Arg)^ do
    begin
      UartArea3 := 15;
      UartArea10 := FieldWord8;
      UartArea4Word := FieldWord7;
      UartArea6Word := Temp;
      UartArea8Word := FieldData;
      UpdateUartPort(UartArea2);
      Inc(FieldWord3, UartArea2Word);
      Inc(FieldWord7, UartArea2Word);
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
      if UartPortGetUartPort(Arg) <> 0 then
      begin
        Temp := FieldWord6 - FieldWord7;
        UartPortUpdateUartPort10;
      end;
      if (UartPortGetUartPort(Arg) <> 0) and (FieldCount=FieldCount2) then
      begin
        Temp := FieldWord10 - FieldWord9;
        if Idx > 0 then
        begin
          UartPortUpdateUartPort10;
        end;
      end;
    end
    else if UartPortGetUartPort(Arg) <> 0 then
    begin
      Temp := FieldWord10 - FieldWord7;
      if Idx > 0 then
      begin
        UartPortUpdateUartPort10;
      end;
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort12(Arg3: Pointer; var Arg);
begin
  with PFields12(Arg3)^ do
  begin
    UartArea3 := 2;
    UartArea8Word := FieldData;
    UpdateUartPort(UartArea2);
    if UartArea3 and 128 = 128 then
    begin
      Byte(Arg) := 255;
      UartPortUpdateUartPort21(Arg3, 12922);
    end
    else
    begin
      Byte(Arg) := UartArea2;
      FieldValue2 := UartArea3;
      if FieldValue2 and 14 <> 0 then
      begin
        if FieldValue2 and 2 = 2 then
        begin
          PortResult := 2901;
        end
        else if FieldValue2 and 4 = 4 then
        begin
          PortResult := 2902;
        end
        else if FieldValue2 and 8 = 8 then
        begin
          PortResult := 2903;
        end;
        UartPortUpdateUartPort21(Arg3, PortResult + 10000);
      end;
      if FieldValue2 and 16 = 16 then
      begin
        FieldValue12 := 1;
      end;
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort13(Arg3: Pointer; var Arg);
var
  Temp: TByteArray2;
begin
  with PFields13(Arg3)^ do
  begin
    if (FieldCount2=FieldCount3) and (UartPortGetUartPort(Arg3) <> 0) then
    begin
      UartPortUpdateUartPort11(Arg3);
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
      UartPortUpdateUartPort21(Arg3, 12922);
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort14(Arg3: Pointer; var Arg);
begin
  PortResult := 0;
  if FlagIsSet(PFields14(Arg3)^.v, 4096) <> 0 then                    { Test the selected bits. }
  begin
    UartPortUpdateUartPort13(Arg3, Byte(Arg));
  end
  else
  begin
    UartPortUpdateUartPort12(Arg3, Byte(Arg));
  end;
end;

{$F+}
procedure UartPortUpdateUartPort15(Arg10: Pointer; Arg: Byte);
begin
  PortResult := 0;
  with PFields(Arg10)^ do
  begin
    UartArea3 := 1;
    UartArea8Word := FieldData;
    UartArea2 := Arg;
    UpdateUartPort(UartArea2);
    if UartArea3 = 255 then
    begin
      UartPortUpdateUartPort21(Arg10, 12960);
    end
    else if UartArea3 and 128 = 128 then
    begin
      UartPortUpdateUartPort21(Arg10, 12921);
    end
    else
    begin
      FieldValue2 := UartArea3;
      FieldValue := UartArea2;
    end;
  end;
end;

{$F+}
function UartPortGetUartPort2(Arg: Pointer): Byte;
begin
  with PFields15(Arg)^ do
  begin
    UartPortGetUartPort2 := UartPortGetUartPort(Arg);
    { Test the selected bits. }
    if (FlagIsSet(FieldWord, 4096) <> 0) and (FieldCount2<>FieldCount3) then
    begin
      UartPortGetUartPort2 := 1;
    end;
  end;
end;

{$F+}
function UartPortGetUartPort3(var Arg): Byte;
begin
  with TView(Arg) do
  begin
    UartArea3 := 3;
    UartArea8Word := FieldData;
    UpdateUartPort(UartArea2);
    FieldValue := UartArea2;
    FieldValue2 := UartArea3;
  end;
  UartPortGetUartPort3 := Ord(UartArea3 and 64 = 64);
end;

{$F+}
procedure UartPortUpdateUartPort16(var Arg);
begin
  with TView13(Arg) do
  begin
    UartArea3 := 7;
    UartArea8Word := FieldData;
  end;
  UartArea2 := 0;
  UpdateUartPort(UartArea2);
end;

{$F+}
procedure UartPortUpdateUartPort17(Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure UartPortUpdateUartPort18(Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure UartPortUpdateUartPort19(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure UartPortUpdateUartPort20(Arg2: Word; Arg3: Word; Arg10: Word; Arg: Word);
begin
end;

{$F+}
procedure UartPortUpdateUartPort21(Arg10: Pointer; Arg: Word);
var
  Value2: Byte absolute Arg;
begin
  PortResult := Arg;
  with PFields16(Arg10)^ do
  begin
    if @UpdateAsynPro8<>FieldPtr11 then
    begin
      FieldData2(FieldCount6, Value2);
      if FieldValue21 <> 0 then
      begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;

{$F+}
function UartPortGetUartPort4(Arg: Pointer): Byte;
begin
  UartPortUpdateUartPort(Arg);
  UartPortGetUartPort4 := PFields17(Arg)^.v;
end;

{$F+}
function UartPortGetUartPort5(Arg: Pointer): Byte;
begin
  UartPortUpdateUartPort(Arg);
  UartPortGetUartPort5 := PFields18(Arg)^.v;
end;

{$F+}
procedure UartPortUpdateUartPort22(Arg9: Pointer; Arg2: Byte; Arg3: Word; Arg10: Word; Arg: Word);
var
  Value: Byte;
begin
  PortResult := 0;
  with PFields19(Arg9)^ do
  begin
    if Arg2 <> 0 then
    begin
      if Arg and 240 <> 0 then
      begin
        UartPortUpdateUartPort21(Arg9, 18904);
        Exit;
      end;
      if (Arg10 >= Arg3) or (Arg3 >= FieldWord2) then
      begin
        UartPortUpdateUartPort21(Arg9, 18904);
        Exit;
      end;
      UartArea3 := 28;
      UartArea8Word := FieldData;
      UartArea2 := 2;
      UartArea4Word := Arg3;
      UpdateUartPort(UartArea2);
      UartArea3 := 28;
      UartArea8Word := FieldData;
      UartArea2 := 1;
      UartArea4Word := Arg10;
      UpdateUartPort(UartArea2);
      Value := 0;
      if Arg and 1 = 1 then
      begin
        Value := Value or 1;
      end;
      if Arg and 2 = 2 then
      begin
        Value := Value or 2;
      end;
      if Arg and 4 = 4 then
      begin
        Value := Value or 32;
      end;
      if Arg and 8 = 8 then
      begin
        Value := Value or 16;
      end;
      UartArea3 := 30;
      UartArea8Word := FieldData;
      UartArea5 := 0;
      UartArea4 := Value;
      UpdateUartPort(UartArea2);
      if UartArea3 = 255 then
      begin
        UartPortUpdateUartPort21(Arg9, 12960);
        FieldValue19 := 0;
      end
      else
      begin
        FieldValue19 := 1;
        FieldValue7 := 0;
      end;
    end
    else
    begin
      UartArea3 := 30;
      UartArea8Word := FieldData;
      UartArea5 := 0;
      UartArea4 := 0;
      UpdateUartPort(UartArea2);
      if UartArea3 = 255 then
      begin
        UartPortUpdateUartPort21(Arg9, 12960);
      end;
      FieldValue19 := 0;
    end;
  end;
end;

{$F+}
function UartPortGetUartPort6(var Arg): Byte;
var
  Temp6: TByteArray5;
begin
  if TFields7(Arg).v = 1 then
  begin
    UartPortGetUartPort6 := 1;
  end
  else
  begin
    UartPortGetUartPort6 := 0;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort23(Arg9: Pointer; Arg2: Byte; Arg3: Word; Arg10: Word; Arg: Word);
var
  Value2: Byte absolute Arg;
begin
  PortResult := 0;
  with PFields20(Arg9)^ do
  begin
    if Arg2 <> 0 then
    begin
      if FlagIsSet(Arg, 1) <> 0 then                                  { Test the selected bits. }
      begin
        if (Arg10 >= Arg3) or (Arg3 >= FieldWord2) or (Arg3 >= FieldWord4) then
        begin
          UartPortUpdateUartPort21(Arg9, 18904);
          Exit;
        end;
        UartArea3 := 28;
        UartArea8Word := FieldData;
        UartArea2 := 2;
        UartArea4Word := Arg3;
        UpdateUartPort(UartArea2);
        UartArea3 := 28;
        UartArea8Word := FieldData;
        UartArea2 := 1;
        UartArea4Word := Arg10;
        UpdateUartPort(UartArea2);
      end;
      if FlagIsSet(Arg, 2) <> 0 then                                  { Test the selected bits. }
      begin
        UartArea5 := 1;
      end
      else
      begin
        UartArea5 := 0;
      end;
      if FlagIsSet(Arg, 1) <> 0 then
      begin
        UartArea5 := UartArea5 or 2;
      end;
      UartArea3 := 30;
      UartArea8Word := FieldData;
      UartArea4 := 0;
      UpdateUartPort(UartArea2);
      if UartArea3 = 255 then
      begin
        UartPortUpdateUartPort21(Arg9, 12960);
        FieldValue7 := 0;
      end
      else
      begin
        FieldValue7 := Value2;
        FieldValue19 := 0;
      end;
    end
    else
    begin
      UartArea3 := 30;
      UartArea8Word := FieldData;
      UartArea4Word := 0;
      UpdateUartPort(UartArea2);
      FieldValue7 := 0;
    end;
  end;
end;

{$F+}
function UartPortGetUartPort7(var Arg): Byte;
var
  Temp6: TByteArray5;
begin
  if TFields8(Arg).v <> 0 then
  begin
    UartPortGetUartPort7 := 1;
  end
  else
  begin
    UartPortGetUartPort7 := 0;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort24(Arg2: Pointer; Arg3: Byte; Arg10: Byte; Arg: Byte);
begin
  PortResult := 0;
  with PFields21(Arg2)^ do
  begin
    if Arg <> 0 then
    begin
      UartArea3 := 23;
      UartArea8Word := FieldData;
      UartArea2 := 1;
      UpdateUartPort(UartArea2);
    end;
    if Arg3 <> Arg10 then
    begin
      UartArea3 := 30;
      UartArea8Word := FieldData;
      UartArea5 := 2;
      UartArea6 := Arg3;
      UartArea7 := Arg10;
      UpdateUartPort(UartArea2);
      if UartArea3 = 255 then
      begin
        UartPortUpdateUartPort21(Arg2, 12960);
      end;
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort25(Arg5: Pointer; var Arg7; var Arg9; var Arg3; var Arg);
begin
  with PFields21(Arg5)^ do
  begin
    UartArea3 := 10;
    UartArea8Word := FieldData;
  end;
  UpdateUartPort(UartArea2);
  if UartArea9Value = 255 then
  begin
    UartPortUpdateUartPort21(Arg5, 12960);
    Word(Arg3) := 0;
    Word(Arg7) := 0;
  end
  else
  begin
    Word(Arg3) := UartArea2Word;
    Word(Arg7) := PFields22(Arg5)^.v - Word(Arg3);
  end;
  UartArea3 := 18;
  UartArea8Word := PFields6(Arg5)^.v;
  UpdateUartPort(UartArea2);
  if UartArea9Value = 255 then
  begin
    UartPortUpdateUartPort21(Arg5, 12960);
    Word(Arg) := 0;
    Word(Arg9) := 0;
  end
  else
  begin
    Word(Arg9) := UartArea2Word;
    Word(Arg) := PFields23(Arg5)^.v - Word(Arg9);
  end;
end;

{$F+}
procedure UartPortUpdateUartPort26(Arg3: Pointer; Arg10: Byte; Arg: Byte);
begin
  with PFields24(Arg3)^ do
  begin
    if Arg10 <> 0 then
    begin
      UartArea3 := 16;
      UartArea8Word := PFields6(Arg3)^.v;
      UpdateUartPort(UartArea2);
      if UartArea3 = 255 then
      begin
        UartPortUpdateUartPort21(Arg3, 12960);
      end;
    end;
    if Arg <> 0 then
    begin
      UartArea3 := 17;
      UartArea8Word := PFields6(Arg3)^.v;
      UpdateUartPort(UartArea2);
      if UartArea3 = 255 then
      begin
        UartPortUpdateUartPort21(Arg3, 12960);
      end;
    end;
  end;
end;

{$F+}
procedure UartPortUpdateUartPort27;
begin
  WritArea129 := @UartPortUpdateUartPort3;
  AsynArea86 := @UartPortUpdateUartPort2;
  WritArea130 := @UartPortUpdateUartPort4;
  DosUArea46Ptr := @UartPortUpdateUartPort6;
  AsynArea87 := @UartPortUpdateUartPort7;
  FaxCArea25Ptr := @UartPortUpdateUartPort8;
  WritArea131 := @UartPortUpdateUartPort9;
  ClosArea156Ptr := @UartPortUpdateUartPort14;
  FaxCArea26Ptr := @UartPortUpdateUartPort15;
  ClosArea157Ptr := @UartPortGetUartPort2;
  AsynArea90 := @UartPortGetUartPort3;
  DownArea52 := @UartPortUpdateUartPort16;
  MainArea12 := @UartPortUpdateUartPort17;
  MainArea13 := @UartPortUpdateUartPort18;
  MainArea14 := @UartPortUpdateUartPort19;
  MainArea15 := @UartPortUpdateUartPort20;
  FaxCArea27Ptr := @UartPortUpdateUartPort21;
  AsynArea91 := @UartPortGetUartPort4;
  AsynArea92 := @UartPortGetUartPort5;
  AsynArea93 := @UartPortUpdateUartPort22;
  AsynArea94 := @UartPortGetUartPort6;
  AsynArea95 := @UartPortUpdateUartPort23;
  AsynArea96 := @UartPortGetUartPort7;
  AsynArea97 := @UartPortUpdateUartPort24;
  AsynArea98 := @UartPortUpdateUartPort25;
  AsynArea99 := @UartPortUpdateUartPort26;
  AsynArea100 := @UartPortUpdateUartPort5;
end;

{$F+}
procedure UartPortUpdateUartPort28;
begin
  AsynArea101 := @UartPortUpdateUartPort15;
end;

end.
