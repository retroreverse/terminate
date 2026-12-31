{ ANSI, AVATAR and VT terminal emulation. }
{$G-,A+}
unit TermEmul;
interface
uses TTypes, TermVars, Dos, TermCnst, SoundQ, OpCrt;
type
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TFields2 = record x: array[1..2] of Byte; v: Byte end;
  TFields3 = record x: array[1..3] of Byte; v: Byte end;
  TFields4 = record x: array[1..4] of Byte; v: Byte end;
  TFields5 = record x: array[1..5] of Byte; v: Byte end;
  TFields6 = record x: array[1..6] of Byte; v: Byte end;
  TFields7 = record x: array[1..7] of Byte; v: Byte end;
  TFields8 = record x: array[1..8] of Byte; v: Byte end;
  TFields9 = record x: array[1..9] of Byte; v: Byte end;
  TFields10 = record x: array[1..10] of Byte; v: Byte end;
  TFields11 = record x: array[1..11] of Byte; v: Byte end;
  TFields12 = record x: array[1..12] of Byte; v: Byte end;
  TFields13 = record x: array[1..15] of Byte; v: Byte end;
  TFields14 = record x: array[1..12] of Byte; v: Boolean end;
  TFields15 = record x: array[1..13] of Byte; v: Boolean end;
  TFields16 = record x: array[1..14] of Byte; v: Boolean end;
  TFields17 = record x: array[1..15] of Byte; v: Boolean end;
  TFields18 = record x: array[1..16] of Byte; v: Byte end;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..2] of Byte; FieldValue3: Byte);
    3: (Filler3: array[1..3] of Byte; FieldValue4: Byte);
    4: (Filler4: array[1..4] of Byte; FieldValue5: Byte);
    5: (Filler5: array[1..5] of Byte; FieldValue6: Byte);
    6: (Filler6: array[1..6] of Byte; FieldValue7: Byte);
    7: (Filler7: array[1..7] of Byte; FieldValue8: Byte);
    8: (Filler8: array[1..8] of Byte; FieldValue9: Byte);
    9: (Filler9: array[1..9] of Byte; FieldValue10: Byte) end;
  TItem = record v: Byte; x: array[1..9] of Byte end;
  TItems = array[0..6499] of TItem;
  PFields = ^TItems;
  TItems2 = array[0..6499] of TView;
  PFields2 = ^TItems2;
  TFields19 = record x: array[1..14] of Byte; v: Byte end;
  TFields20 = record x: array[1..13] of Byte; v: Byte end;
  PFields3 = ^TFields8;
  TItems3 = array[0..64999] of Byte;
  TView2 = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..2] of Byte; FieldValue3: Byte);
    3: (Filler3: array[1..3] of Byte; FieldValue4: Byte) end;
  TItem2 = record v: TView2; x: array[1..6] of Byte end;
  TItems4 = array[0..6499] of TItem2;
  PFields4 = ^TItems4;
  TView3 = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldValue2: Byte);
    2: (Filler2: array[1..2] of Byte; FieldValue3: Byte);
    3: (Filler3: array[1..3] of Byte; FieldValue4: Byte);
    4: (Filler4: array[1..7] of Byte; FieldValue8: Byte);
    5: (Filler5: array[1..8] of Byte; FieldValue9: Byte) end;
  TItem3 = record v: TView3; x: array[1..1] of Byte end;
  TItems5 = array[0..6499] of TItem3;
  PFields5 = ^TItems5;
  TItems6 = array[0..16249] of Pointer;
  TItems7 = array[0..16249] of Longint;
  TItems8 = array[1..65000] of Byte;
  PFields6 = ^TItems8;
  TView4 = record case Byte of 0: (Filler10: array[1..6] of Byte; FieldValue7: Byte);
    1: (Filler: array[1..7] of Byte; FieldValue8: Byte);
    2: (Filler2: array[1..8] of Byte; FieldValue9: Byte) end;
  PFields7 = ^TView4;
  TView5 = record case Byte of 0: (Filler10: array[1..7] of Byte; FieldValue8: Byte);
    1: (Filler: array[1..8] of Byte; FieldValue9: Byte) end;
  PFields8 = ^TView5;
  TView6 = record case Byte of 0: (Filler10: array[1..4] of Byte; FieldValue5: Byte);
    1: (Filler: array[1..5] of Byte; FieldValue6: Byte) end;
  PFields9 = ^TView6;
  TFields21 = record x: array[1..3] of Byte; v: TStr2 end;
  TFields22 = record x: array[1..3] of Byte; v: String end;
var
  WritArea83View: TCallBack39 absolute WritArea83;
  WritArea81View: TCallBack41 absolute WritArea81;
  WritArea80View: TCallBack43 absolute WritArea80;
  PhonArea4Ptr: Pointer absolute PhonArea4;
  WritArea5Value: Byte absolute WritArea5;
  EmulArea3Value: Byte absolute EmulArea3;
  TabStopsView: TSet17 absolute TabStops;
  WritArea6Value: Byte absolute WritArea6;
  PhonArea32View: TCallBack44 absolute PhonArea32;
  EmulArea18Value: Byte absolute EmulArea18;
  EmulArea66Value: Byte absolute EmulArea66;
  EmulArea58Value: Byte absolute EmulArea58;
  EmulArea38Value: Byte absolute EmulArea38;
  AvtPrefixText: String absolute AvtPrefix;
  EmulArea69Value: Byte absolute EmulArea69;
  EmulArea54Flag: Boolean absolute EmulArea54;
  EmulArea23Flag: Boolean absolute EmulArea23;
  WritArea85View: TCallBack47 absolute WritArea85;
  EmulArea60Value: Byte absolute EmulArea60;
  EmulAreaValue: Byte absolute EmulArea;
  EmulArea70Word: Word absolute EmulArea70;
  PhonArea4Count: Longint absolute PhonArea4;
  AvtReplyValue: Byte absolute AvtReply;
  EmulArea15Value: Byte absolute EmulArea15;
  EmulArea52Flag: Boolean absolute EmulArea52;
  EmulArea56Value: Byte absolute EmulArea56;
  EmulArea36Value: Byte absolute EmulArea36;
  EmulArea55Flag: Boolean absolute EmulArea55;
  DosUArea31View: TCallBack48 absolute DosUArea31;
  WritArea84View: TCallBack49 absolute WritArea84;
  WritArea82View: TCallBack50 absolute WritArea82;
  EmulArea19Value: Byte absolute EmulArea19;
  EmulArea70View: TCallBack16 absolute EmulArea70;
  VtGraphicsView: TItems3 absolute VtGraphics;
  EmulArea29View: TItems3 absolute EmulArea29;
  EmulArea39View: TItems6 absolute EmulArea39;
  EmulArea39View2: TItems7 absolute EmulArea39;
procedure SetTermEmul(Arg: Longint; var Arg2);
procedure SetTermEmul2(Arg3: Byte; Arg: Byte; var Arg2);
procedure RunTermEmul(Arg: Byte; var Arg2);
procedure SetTermEmul13(Arg3: Byte; Arg: Byte; var Arg2);
procedure SetTermEmul4(Arg3: Word; Arg: Word; var Arg2);
procedure RunTermEmul2(Arg4: Byte; Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
procedure SetTermEmul5(Arg7: Byte; Arg4: Byte; Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
procedure SetTermEmul6(Arg7: Byte; Arg4: Byte; Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
procedure RunTermEmul3(var Arg2);
procedure RunTermEmul4(var Arg2);
procedure RunTermEmul5(var Arg2);
procedure RunTermEmul6(var Arg2);
procedure RunTermEmul7(Arg: Byte; var Arg2);
procedure RunTermEmul8(Arg3: Byte; Arg: Byte; var Arg2);
procedure RunTermEmul9(Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
procedure SetTermEmul7(Arg: Byte; var Arg2);
procedure SetTermEmul8(var Arg2);
procedure ProcessTermEmul;
procedure SetTermEmul14(Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; Arg8: Byte; Arg2: Byte);
procedure SetTermEmul15(Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; Arg8: Byte; Arg2: Byte);
procedure TermEmulUpdateTermEmul42(Arg2: Byte);
procedure RunTermEmul10(Arg2: Word);
procedure TermEmulUpdateTermEmul43(Arg2: Byte);
procedure TermEmulUpdateTermEmul44(Arg2: Byte);
procedure TermEmulClearBuffer2(Arg2: Byte);
procedure TermEmulCopyData;
procedure TermEmulUpperChar(Arg2: Byte);
procedure DispatchTermEmul2(Arg2: Byte);
procedure TermEmulFormatNumber(Arg2: Byte);
procedure TermEmulClearBuffer4;
function GetTermEmul: Byte;
procedure RunTermEmul11(Arg8: Byte; Arg2: Byte);
procedure TermEmulUpdateTermEmul45(Arg8: Word; Arg2: Word);
procedure ProcessTermEmul2(Arg8: Word; Arg2: Word);
procedure DispatchTermEmul3(Arg2: Byte);
procedure DispatchTermEmul4(Arg2: Byte);
procedure RunTermEmul12(Arg2: Byte);
procedure DispatchTermEmul5(Arg2: Byte);
procedure DispatchTermEmul6(Arg2: Byte);
procedure TermEmulAllocBuffer(Arg2: Byte);
procedure TermEmulFreeBuffer(Arg2: Byte);
procedure RunTermEmul13(Arg2: Byte);
procedure DispatchTermEmul8(Arg2: Byte);
procedure SetTermEmul9;
procedure SetTermEmul10(Arg2: Byte);
procedure SetTermEmul11(Arg2: Byte);
procedure SetTermEmul12(Arg8: Byte; Arg2: Byte);
implementation

{$F+}
procedure SetTermEmul(Arg: Longint; var Arg2);
var
  Temp: TFields2 absolute Arg;
  Value: Byte absolute Arg;
begin
  Byte(Arg2) := 1;
  TFields(Arg2).v := 1;
  TFields2(Arg2).v := Temp.v;
  TFields3(Arg2).v := Value;
  TFields4(Arg2).v := 1;
  TFields5(Arg2).v := 1;
  TFields6(Arg2).v := 0;
  TFields7(Arg2).v := 7;
  TFields8(Arg2).v := 7;
  TFields9(Arg2).v := 0;
end;

{$F+}
procedure SetTermEmul2(Arg3: Byte; Arg: Byte; var Arg2);
var
  Value2: Byte;
  Value3: Byte;
begin
  Value2 := TFields2(Arg2).v - Byte(Arg2) + 1;
  Value3 := TFields3(Arg2).v - TFields(Arg2).v + 1;
  if Arg3 > Value2 then
  begin
    TFields4(Arg2).v := Value2;
  end
  else if Arg3 > 0 then
  begin
    TFields4(Arg2).v := Arg3;
  end;
  if Arg > Value3 then
  begin
    TFields5(Arg2).v := Value3;
  end
  else if Arg > 0 then
  begin
    TFields5(Arg2).v := Arg;
  end;
end;

{$F+}
procedure RunTermEmul(Arg: Byte; var Arg2);
begin
  WritArea83View(Byte(Arg2), TFields(Arg2).v, TFields2(Arg2).v, TFields3(Arg2).v, Arg);
end;

{$F+}
procedure SetTermEmul13(Arg3: Byte; Arg: Byte; var Arg2);
begin
  if Arg3 > TFields10(Arg2).v then
  begin
    TFields4(Arg2).v := TFields10(Arg2).v;
  end
  else if Arg3 > 0 then
  begin
    TFields4(Arg2).v := Arg3;
  end;
  if Arg > EmulArea21 then
  begin
    TFields5(Arg2).v := EmulArea21;
  end
  else if Arg > 0 then
  begin
    TFields5(Arg2).v := Arg;
  end;
  EmulArea72(TFields4(Arg2).v + Byte(Arg2) - 1, TFields5(Arg2).v + TFields(Arg2).v - 1);
end;

{$F+}
procedure SetTermEmul4(Arg3: Word; Arg: Word; var Arg2);
var
  Idx: Integer absolute Arg3;
  Value4: Byte absolute Arg3;
  Idx2: Integer absolute Arg;
  Value: Byte absolute Arg;
begin
  Arg3 := TFields4(Arg2).v + Arg3;
  Arg := TFields5(Arg2).v + Arg;
  if Idx < 1 then
  begin
    TFields4(Arg2).v := 1;
  end
  else if TFields10(Arg2).v < Idx then
  begin
    TFields4(Arg2).v := TFields10(Arg2).v;
  end
  else
  begin
    TFields4(Arg2).v := Value4;
  end;
  if Idx2 < 1 then
  begin
    TFields5(Arg2).v := 1;
  end
  else if TFields11(Arg2).v < Idx2 then
  begin
    TFields5(Arg2).v := TFields11(Arg2).v;
  end
  else
  begin
    TFields5(Arg2).v := Value;
  end;
  EmulArea72(TFields4(Arg2).v + Byte(Arg2) - 1, TFields5(Arg2).v + TFields(Arg2).v - 1);
end;

{$F+}
procedure RunTermEmul2(Arg4: Byte; Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
begin
  WritArea83View(Byte(Arg2) + Arg4 - 1, TFields(Arg2).v + Arg5 - 1, Byte(Arg2) + Arg6 - 1, TFields(Arg2).v + Arg3 - 1,
  Arg);
end;

{$F+}
procedure SetTermEmul5(Arg7: Byte; Arg4: Byte; Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
begin
  if Arg = 0 then
  begin
    if Arg7 < 3 then
    begin
      Arg := Arg3 - Arg5 + 1;
    end
    else
    begin
      Arg := Arg6 - Arg4 + 1;
    end;
  end;
  WritArea81View(Arg7, Byte(Arg2) + Arg4 - 1, TFields(Arg2).v + Arg5 - 1, Byte(Arg2) + Arg6 - 1, TFields(Arg2).v + Arg3 -
  1, Arg, TFields8(
Arg2).v);
end;

{$F+}
procedure SetTermEmul6(Arg7: Byte; Arg4: Byte; Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
var
  Value2: Byte;
  Value3: Byte;
begin
  Value2 := Byte(Arg2) + Arg5 - 1;
  Value3 := TFields(Arg2).v + Arg6 - 1;
  if Value2 > TFields2(Arg2).v then
  begin
    Value2 := TFields2(Arg2).v;
  end;
  if Value3 > TFields3(Arg2).v then
  begin
    Value3 := TFields3(Arg2).v;
  end;
  EmulArea73(Byte(Arg2) + Arg7 - 1, TFields(Arg2).v + Arg4 - 1, Value2, Value3, Arg3, Arg);
end;

{$F+}
procedure RunTermEmul3(var Arg2);
begin
  if TFields12(Arg2).v <> 0 then
  begin
    if TFields13(Arg2).v <> 0 then
    begin
      SetTermEmul6(TFields4(Arg2).v, TFields5(Arg2).v, TFields4(Arg2).v, TFields11(Arg2).v, TFields8(Arg2).v, 32, Byte(
  Arg2));
    end
    else
    begin
      SetTermEmul6(TFields4(Arg2).v, TFields5(Arg2).v, TFields10(Arg2).v, TFields5(Arg2).v, TFields8(Arg2).v, 32, Byte(
  Arg2));
    end;
  end
  else if TFields13(Arg2).v <> 0 then
  begin
    SetTermEmul6(TFields4(Arg2).v, 1, TFields4(Arg2).v, TFields5(Arg2).v, TFields8(Arg2).v, 32, Byte(Arg2));
  end
  else
  begin
    SetTermEmul6(1, TFields5(Arg2).v, TFields4(Arg2).v, TFields5(Arg2).v, TFields8(Arg2).v, 32, Byte(Arg2));
  end;
end;

{$F+}
procedure RunTermEmul4(var Arg2);
begin
  if TFields12(Arg2).v <> 0 then
  begin
    if TFields13(Arg2).v <> 0 then
    begin
      SetTermEmul5(1, TFields4(Arg2).v, TFields5(Arg2).v, TFields4(Arg2).v, TFields11(Arg2).v, 1, Byte(Arg2));
    end
    else
    begin
      SetTermEmul5(3, TFields4(Arg2).v, TFields5(Arg2).v, TFields10(Arg2).v, TFields5(Arg2).v, 1, Byte(Arg2));
    end;
  end
  else if TFields13(Arg2).v <> 0 then
  begin
    SetTermEmul5(2, TFields4(Arg2).v, 1, TFields4(Arg2).v, TFields5(Arg2).v, 1, Byte(Arg2));
  end
  else
  begin
    SetTermEmul5(4, TFields5(Arg2).v, TFields4(Arg2).v, TFields5(Arg2).v, 1, 1, Byte(Arg2));
  end;
end;

{$F+}
procedure RunTermEmul5(var Arg2);
begin
  if TFields13(Arg2).v = 0 then
  begin
    SetTermEmul5(1, 1, Succ(TFields5(Arg2).v), TFields10(Arg2).v, TFields11(Arg2).v, 1, Byte(Arg2));
  end
  else
  begin
    SetTermEmul5(3, Succ(TFields4(Arg2).v), 1, TFields10(Arg2).v, TFields11(Arg2).v, 1, Byte(Arg2));
  end;
end;

{$F+}
procedure RunTermEmul6(var Arg2);
begin
  if TFields13(Arg2).v = 0 then
  begin
    SetTermEmul5(2, 1, TFields5(Arg2).v, TFields10(Arg2).v, Pred(TFields11(Arg2).v), 1, Byte(Arg2));
  end
  else
  begin
    SetTermEmul5(4, TFields4(Arg2).v, 1, Pred(TFields10(Arg2).v), TFields11(Arg2).v, 1, Byte(Arg2));
  end;
end;

{$F+}
procedure RunTermEmul7(Arg: Byte; var Arg2);
begin
  if TFields12(Arg2).v <> 0 then
  begin
    if TFields13(Arg2).v <> 0 then
    begin
      RunTermEmul2(TFields4(Arg2).v, TFields5(Arg2).v, TFields4(Arg2).v, TFields11(Arg2).v, Arg, Byte(Arg2));
    end
    else
    begin
      RunTermEmul2(TFields4(Arg2).v, TFields5(Arg2).v, TFields10(Arg2).v, TFields5(Arg2).v, Arg, Byte(Arg2));
    end;
  end
  else if TFields13(Arg2).v <> 0 then
  begin
    RunTermEmul2(TFields4(Arg2).v, 1, TFields4(Arg2).v, TFields5(Arg2).v, Arg, Byte(Arg2));
  end
  else
  begin
    RunTermEmul2(1, TFields5(Arg2).v, TFields4(Arg2).v, TFields5(Arg2).v, Arg, Byte(Arg2));
  end;
end;

{$F+}
procedure RunTermEmul8(Arg3: Byte; Arg: Byte; var Arg2);
begin
  EmulArea73(Byte(Arg2), TFields(Arg2).v, TFields2(Arg2).v, TFields3(Arg2).v, Arg3, Arg);
end;

{$F+}
procedure RunTermEmul9(Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; var Arg2);
begin
  WritArea80View(Arg5 + Byte(Arg2) - 1, Arg6 + TFields(Arg2).v - 1, Arg3, Arg);
end;

{$F+}
procedure SetTermEmul7(Arg: Byte; var Arg2);
begin
  with PFields2(PhonArea4Ptr)^[Arg] do
  begin
    Byte(Arg2) := FieldValue;
    TFields(Arg2).v := FieldValue2;
    TFields2(Arg2).v := FieldValue3;
    TFields3(Arg2).v := FieldValue4;
    TFields4(Arg2).v := FieldValue5;
    TFields5(Arg2).v := FieldValue6;
    TFields10(Arg2).v := TFields2(Arg2).v - Byte(Arg2) + 1;
    TFields11(Arg2).v := TFields3(Arg2).v - TFields(Arg2).v + 1;
    TFields8(Arg2).v := FieldValue8;
    TFields9(Arg2).v := FieldValue9;
    if WritArea5Value <> 0 then
    begin
      TFields6(Arg2).v := FieldValue7 and 3;
    end
    else
    begin
      TFields6(Arg2).v := 3;
    end;
    TFields7(Arg2).v := FieldValue7 and 12;
    TFields14(Arg2).v := FieldValue7 and 16 = 0;
    TFields15(Arg2).v := FieldValue7 and 32 = 0;
    TFields16(Arg2).v := FieldValue7 and 64 = 64;
    TFields17(Arg2).v := FieldValue7 and 128 = 128;
    TFields18(Arg2).v := FieldValue10;
  end;
  EmulArea72(Byte(Arg2) + TFields4(Arg2).v - 1, TFields(Arg2).v + TFields5(Arg2).v - 1);
  EmulArea3Value := Arg;
end;

{$F+}
procedure SetTermEmul8(var Arg2);
begin
  with PFields2(PhonArea4Ptr)^[EmulArea3Value] do
  begin
    FieldValue := Byte(Arg2);
    FieldValue2 := TFields(Arg2).v;
    FieldValue3 := TFields2(Arg2).v;
    FieldValue4 := TFields3(Arg2).v;
    FieldValue5 := TFields4(Arg2).v;
    FieldValue6 := TFields5(Arg2).v;
    FieldValue8 := TFields8(Arg2).v;
    FieldValue9 := TFields9(Arg2).v;
    FieldValue7 := TFields13(Arg2).v shl 7 or (TFields19(Arg2).v shl 6 or (TFields6(Arg2).v or TFields7(Arg2).v or Byte(
  TFields12(
Arg2).v = 0) shl 4 or Byte(TFields20(Arg2).v = 0) shl 5));
    FieldValue10 := TFields18(Arg2).v;
  end;
end;

{$F+}
procedure ProcessTermEmul;
var
  Value2: Byte;
begin
  if EmulArea44 < EmulArea50 then
  begin
    for Value2 := Succ(EmulArea44) to EmulArea50 do
    begin
      if Value2 in TabStopsView then
      begin
        SetTermEmul13(Value2, EmulArea45, EmulArea40);
        Break;
      end;
    end;
  end;
end;

{$F+}
procedure SetTermEmul14(Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; Arg8: Byte; Arg2: Byte);
begin
  if Arg5 > Arg3 then
  begin
    Arg5 := Arg3;
  end;
  if Arg6 > Arg then
  begin
    Arg6 := Arg;
  end;
  EmulArea73(Arg5, Arg6, Arg3, Arg, Arg8, Arg2);
end;

{$F+}
procedure SetTermEmul15(Arg5: Byte; Arg6: Byte; Arg3: Byte; Arg: Byte; Arg8: Byte; Arg2: Byte);
begin
  if Arg2 = 0 then
  begin
    if Arg5 < 3 then
    begin
      Arg2 := Arg8 - Arg3 + 1;
    end
    else
    begin
      Arg2 := Arg - Arg6 + 1;
    end;
  end;
  WritArea81View(Arg5, Arg6, Arg3, Arg, Arg8, Arg2, EmulArea48);
end;

{$F+}
procedure TermEmulUpdateTermEmul42(Arg2: Byte);
begin
  if EmulArea5 <> 0 then
  begin
    if WritArea6Value > 0 then
    begin
      PhonArea32View(Arg2);
      Exit;
    end;
    if (Arg2 = 0) and (EmulArea18Value = 0) then
    begin
      EmulArea18Value := 1;
      Exit;
    end;
    if EmulArea18Value <> 0 then
    begin
      if EmulArea54 <> 0 then
      begin
        SetTermEmul15(4, EmulArea44, EmulArea45, EmulArea50, EmulArea45, 1);
      end;
      RunTermEmul9(EmulArea44, EmulArea45, EmulArea48, Arg2, EmulArea40);
      if (WritArea5Value = 0) and (EmulArea44 = EmulArea50) then
      begin
        if EmulArea5 = 0 then
        begin
          SetTermEmul13(1, EmulArea45, EmulArea40);
        end;
      end
      else if EmulArea44 = EmulArea50 then
      begin
        if EmulArea45 = EmulArea51 then
        begin
          SetTermEmul15(1, 1, EmulArea57, EmulArea50, EmulArea51, 1);
          SetTermEmul13(1, EmulArea45, EmulArea40);
        end
        else
        begin
          SetTermEmul13(1, Succ(EmulArea45), EmulArea40);
        end;
      end
      else
      begin
        SetTermEmul13(Succ(EmulArea44), EmulArea45, EmulArea40);
      end;
      EmulArea18Value := 0;
      Exit;
    end;
  end;
  if Arg2 = 27 then
  begin
    EmulArea70 := @RunTermEmul10;
  end
  else if (EmulArea59 <> 0) and (Arg2 >= 128) and (Arg2 <= 159) then
  begin
    RunTermEmul10(Arg2 - 64);
  end
  else if EmulArea74(Arg2) <> 0 then
  begin
    if (EmulArea18Value = 0) and (Arg2 in [7..10, 12..15]) then
    begin
      case Arg2 of
        13:
          begin
            SetTermEmul13(1, EmulArea45, EmulArea40);
            EmulArea54 := 0;
          end;
        10:
          begin
            if EmulArea45 = EmulArea51 then
            begin
              SetTermEmul15(1, 1, EmulArea57, EmulArea50, EmulArea51, 1);
            end
            else
            begin
              SetTermEmul13(EmulArea44, Succ(EmulArea45), EmulArea40);
              if EmulArea54 <> 0 then
              begin
                SetTermEmul15(2, 1, EmulArea45, EmulArea50, EmulArea51, 1);
              end;
            end;
          end;
        8:
          begin
            SetTermEmul13(Pred(EmulArea44), EmulArea45, EmulArea40);
            if EmulArea54 <> 0 then
            begin
              SetTermEmul15(3, EmulArea44, EmulArea45, EmulArea50, EmulArea45, 1);
            end
            else if EmulArea25 <> 0 then
            begin
              RunTermEmul9(EmulArea44, EmulArea45, EmulArea48, 32, EmulArea40);
            end;
          end;
        9:
          begin
            ProcessTermEmul;
          end;
        12:
          begin
            RunTermEmul8(PFields3(PhonArea4Ptr)^.v, 32, EmulArea40);
            SetTermEmul13(1, 1, EmulArea40);
          end;
        7:
          begin
            RunSoundQ5;
          end;
        14:
          begin
            if (EmulArea14 <> 0) and (EmulArea5 = 0) then
            begin
              EmulArea13 := 1;
            end;
          end;
        15:
          begin
            if (EmulArea14 <> 0) and (EmulArea5 = 0) then
            begin
              EmulArea13 := 0;
            end;
          end;
      end;
    end
    else if (Arg2 <> 0) or (EmulArea24 = 0) then
    begin
      if EmulArea54 <> 0 then
      begin
        SetTermEmul15(4, EmulArea44, EmulArea45, EmulArea50, EmulArea45, 1);
      end;
      if (EmulArea13 <> 0) and (Arg2 > 94) and (Arg2 < 128) then
      begin
        Arg2 := VtGraphicsView[Arg2 - 94];
      end;
      RunTermEmul9(EmulArea44, EmulArea45, EmulArea48, Arg2, EmulArea40);
      if (WritArea5Value = 0) and (EmulArea44 = EmulArea50) then
      begin
        if EmulArea5 = 0 then
        begin
          SetTermEmul13(1, EmulArea45, EmulArea40);
        end;
      end
      else if EmulArea44 = EmulArea50 then
      begin
        if EmulArea45 = EmulArea51 then
        begin
          if EmulArea5 = 0 then
          begin
            SetTermEmul15(1, 1, EmulArea57, EmulArea50, EmulArea51, 1);
          end;
          SetTermEmul13(1, EmulArea45, EmulArea40);
        end
        else
        begin
          SetTermEmul13(1, Succ(EmulArea45), EmulArea40);
        end;
      end
      else
      begin
        SetTermEmul13(Succ(EmulArea44), EmulArea45, EmulArea40);
      end;
    end;
  end;
end;

{$F+}
procedure RunTermEmul10(Arg2: Word);
var
  Value3: TByteArray2;
  Value5: Byte absolute Arg2;
  {$F+}
  procedure TermEmulClearBuffer;
  begin
    if (EmulArea26 <> 0) and (EmulArea10 <> 0) then
    begin
      EmulArea70 := @DispatchTermEmul5;
    end
    else
    begin
      EmulArea70 := @TermEmulUpdateTermEmul42;
    end;
    TermEmulUpdateTermEmul42(Value5);
    inline($EB/$00);
  end;

begin
  case Value5 of
    91:
      begin
        EmulArea66Value := 1;
        EmulArea70 := @TermEmulClearBuffer2;
        FillChar(EmulArea30, 180, 0);                                 { Initialise the work area. }
        Exit;
      end;
    65:
      begin
        SetTermEmul13(EmulArea44, Pred(EmulArea45), EmulArea40);
      end;
    66:
      begin
        SetTermEmul13(EmulArea44, Succ(EmulArea45), EmulArea40);
      end;
    67:
      begin
        SetTermEmul13(Succ(EmulArea44), EmulArea45, EmulArea40);
      end;
    68:
      begin
        if EmulArea23 <> 0 then
        begin
          SetTermEmul13(Pred(EmulArea44), EmulArea45, EmulArea40);
        end
        else if Succ(EmulArea45) > EmulArea51 then
        begin
          SetTermEmul15(1, 1, EmulArea57, EmulArea50, EmulArea51, 1);
        end
        else
        begin
          SetTermEmul13(EmulArea44, Succ(EmulArea45), EmulArea40);
        end;
      end;
    69:
      begin
        if EmulArea23 <> 0 then
        begin
          RunTermEmul8(PFields3(PhonArea4Ptr)^.v, 32, EmulArea40);
        end
        else if EmulArea45 = EmulArea51 then
        begin
          SetTermEmul15(1, 1, EmulArea57, EmulArea50, EmulArea51, 1);
        end
        else
        begin
          SetTermEmul13(1, Succ(EmulArea45), EmulArea40);
        end;
      end;
    72:
      begin
        if EmulArea23 <> 0 then
        begin
          SetTermEmul13(1, 1, EmulArea40);
        end
        else
        begin
          TabStopsView := TabStopsView+[EmulArea44];
        end;
      end;
    73:
      begin
        if EmulArea23 <> 0 then
        begin
          if EmulArea45 = 1 then
          begin
            SetTermEmul15(2, 1, EmulArea57, EmulArea50, EmulArea51, 1);
          end
          else
          begin
            SetTermEmul13(EmulArea44, Pred(EmulArea45), EmulArea40);
          end;
        end
        else
        begin
          ProcessTermEmul;
        end;
      end;
    74:
      begin
        if EmulArea23 <> 0 then
        begin
          SetTermEmul14(1, EmulArea45, EmulArea50, EmulArea51, EmulArea48, 0);
        end
        else
        begin
          TermEmulClearBuffer;
        end;
      end;
    75:
      begin
        if EmulArea23 <> 0 then
        begin
          SetTermEmul14(EmulArea44, EmulArea45, EmulArea50, EmulArea45, EmulArea48, 0);
        end
        else
        begin
          TermEmulClearBuffer;
        end;
      end;
    76:
      begin
        if EmulArea23 <> 0 then
        begin
          SetTermEmul15(2, 1, Succ(EmulArea45), EmulArea50, EmulArea51, 1);
        end
        else
        begin
          TermEmulClearBuffer;
        end;
      end;
    77:
      begin
        if EmulArea23 <> 0 then
        begin
          SetTermEmul15(1, 1, EmulArea45, EmulArea50, EmulArea51, 1);
        end
        else if EmulArea41 = 1 then
        begin
          SetTermEmul15(2, 1, EmulArea57, EmulArea50, EmulArea58Value, 1);
        end
        else
        begin
          SetTermEmul13(EmulArea44, Pred(EmulArea45), EmulArea40);
        end;
      end;
    78:
      begin
        if EmulArea23 <> 0 then
        begin
          SetTermEmul15(3, EmulArea44, EmulArea45, EmulArea50, EmulArea45, 1);
        end
        else
        begin
          TermEmulClearBuffer;
        end;
      end;
    79:
      begin
        if EmulArea23 <> 0 then
        begin
          EmulArea54 := 0;
        end
        else
        begin
          TermEmulClearBuffer;
        end;
      end;
    89, 32:
      begin
        if EmulArea23 <> 0 then
        begin
          EmulArea70 := @DispatchTermEmul2;
          FillChar(EmulArea30, 180, 0);                               { Initialise the work area. }
          EmulArea66Value := 1;
          EmulArea38Value := Value5;
          Exit;
        end
        else
        begin
          TermEmulClearBuffer;
        end;
      end;
    90:
      begin
        if EmulArea23 <> 0 then
        begin
          EmulArea71(#27'/Z');
        end
        else
        begin
          EmulArea71(AvtPrefixText);
        end;
      end;
    70:
      begin
        if EmulArea23 = 0 then
        begin
          TermEmulClearBuffer;
        end;
      end;
    71:
      begin
        if EmulArea23 = 0 then
        begin
          TermEmulClearBuffer;
        end;
      end;
    64:
      begin
        EmulArea54 := 1;
      end;
    62:
      begin
      end;
    61:
      begin
      end;
    55:
      begin
        EmulArea67 := EmulArea44;
        EmulArea68 := EmulArea45;
        EmulArea69Value := EmulArea48;
      end;
    56:
      begin
        SetTermEmul13(EmulArea67, EmulArea68, EmulArea40);
        EmulArea48 := EmulArea69Value;
      end;
    40:
      begin
        EmulArea70 := @TermEmulUpdateTermEmul43;
        Exit;
      end;
    41:
      begin
        EmulArea70 := @TermEmulUpdateTermEmul44;
        Exit;
      end;
  else
    TermEmulClearBuffer;
  end;
  if (EmulArea26 <> 0) and (EmulArea10 <> 0) then
  begin
    EmulArea70 := @DispatchTermEmul5;
  end
  else
  begin
    EmulArea70 := @TermEmulUpdateTermEmul42;
  end;
end;

{$F+}
procedure TermEmulUpdateTermEmul43(Arg2: Byte);
begin
  if (EmulArea26 <> 0) and (EmulArea10 <> 0) then
  begin
    EmulArea70 := @DispatchTermEmul5;
  end
  else
  begin
    EmulArea70 := @TermEmulUpdateTermEmul42;
  end;
  case Arg2 of
    48:
      begin
        if EmulArea5 = 0 then
        begin
          EmulArea13 := 1;
        end;
      end;
    65, 66:
      begin
        EmulArea13 := 0;
      end;
  end;
end;

{$F+}
procedure TermEmulUpdateTermEmul44(Arg2: Byte);
begin
  if (EmulArea26 <> 0) and (EmulArea10 <> 0) then
  begin
    EmulArea70 := @DispatchTermEmul5;
  end
  else
  begin
    EmulArea70 := @TermEmulUpdateTermEmul42;
  end;
  case Arg2 of
    48:
      begin
        EmulArea14 := 1;
      end;
    65, 66:
      begin
        EmulArea14 := 0;
      end;
  end;
end;

{$F+}
procedure TermEmulClearBuffer2(Arg2: Byte);
begin
  case Arg2 of
    48..57:
      begin
        EmulArea29View[EmulArea66Value] := EmulArea29View[EmulArea66Value] * 10 + (Arg2 - 48);
      end;
    59:
      begin
        if EmulArea66Value < 180 then
        begin
          Inc(EmulArea66Value);
        end;
      end;
    63:
      begin
        EmulArea16 := 1;
      end;
    61:
      begin
        EmulArea17 := 1;
      end;
    77:
      begin
        if (WritArea8 <> 0) and (EmulArea66Value = 1) then
        begin
          FillChar(EmulArea30, 180, 0);                               { Initialise the work area. }
          EmulArea30 := 77;
          EmulArea66Value := 2;
          EmulArea70 := @TermEmulUpperChar;
        end
        else
        begin
          TermEmulFormatNumber(Arg2);
        end;
      end;
  else
    TermEmulFormatNumber(Arg2);
  end;
end;

{$F+}
procedure TermEmulCopyData;
var
  Value6: Longint;
  Total: Longint;
  Total2: Longint;
  Dispatch3: Longint;
  Dispatch4: Longint;
  Num: Word;
  Dispatch5: Word;
  Num2: Word;
  Value7: Byte;
  Dispatch6: Byte;
  Dispatch7: TByteArray4;
  Value8: Byte;
  Value9: Byte;
  Idx3: Integer absolute Num2;
  Temp2: Shortint absolute Dispatch6;
  TextBuf: String absolute Value9;
  Idx4: Integer absolute Num;
  Idx5: Integer absolute Dispatch5;
  Value10: Byte absolute Dispatch5;
  Addr: Pointer absolute Value6;
  Addr2: Pointer absolute Total;
  vCp: Pointer absolute Total2;
  Addr3: Pointer absolute Dispatch3;
  Addr4: Pointer absolute Dispatch4;
  Temp3: Shortint absolute Value7;
  vCi: Integer absolute Total2;
  Num3: Word absolute Value6;
  Num4: Word absolute Dispatch3;
begin
  if (EmulArea26 <> 0) and (EmulArea10 <> 0) then
  begin
    EmulArea70 := @DispatchTermEmul5;
  end
  else
  begin
    EmulArea70 := @TermEmulUpdateTermEmul42;
  end;
  Num2 := 1;
  while EmulArea66Value > Idx3 do
  begin
    case EmulArea29View[Num2] of
      77:
        begin
          case EmulArea29View[Num2 + 1] of
            70:
              begin
              end;
            66:
              begin
              end;
            78:
              begin
                EmulArea65 := 1;
              end;
            76:
              begin
                EmulArea65 := 2;
              end;
            83:
              begin
                EmulArea65 := 3;
              end;
          end;
          Inc(Num2);
        end;
      65..71:
        begin
          Dispatch6 := (EmulArea29View[Num2] - 65) shl 1;
          Num := 0;
          if EmulArea29View[Num2 + 1] = 43 then
          begin
            Inc(Dispatch6);
            if Temp2 > 13 then
            begin
              Dispatch6 := 0;
              Num := 1;
            end;
            Inc(Num2);
          end
          else if EmulArea29View[Num2 + 1] = 45 then
          begin
            Dec(Dispatch6);
            if Temp2 < 0 then
            begin
              Dispatch6 := 13;
              Num := 65535;
            end;
            Inc(Num2);
          end;
          Value7 := EmulArea62 + Num;
          Total := EmulArea64;
          if EmulArea29View[Num2 + 1] in [48..57] then
          begin
            Num := Num2 + 1;
            while EmulArea29View[Num + 1] in [48..57] do
            begin
              Inc(Num);
            end;
            Dispatch5 := Num - Num2;
            Move(EmulArea29View[Num2 + 1], Value8, Num - Num2);       { Copy the data to the destination. }
            Value9 := Num - Num2;
            Val(TextBuf, Total, Idx4);
            if Total>64 then
            begin
              Total := 64;
            end;
            if Total<=0 then
            begin
              Total := 1;
            end;
            Inc(Num2, Dispatch5);
          end;
          Dispatch5 := Word(1092 div (EmulArea63 shr 1 shr 1) div Total);
          if Dispatch5 = 0 then
          begin
            Dispatch5 := 1;
          end;
          while EmulArea29View[Num2 + 1] = 46 do
          begin
            Dispatch5 := 15 * Idx5 div 10;
            Inc(Num2);
          end;
          if PhonArea5 and 2 = 2 then
          begin
            case EmulArea65 of
              1:
                begin
                  SetSoundQ3(Dispatch6, Value7, 7 * Idx5 div 8);
                  SetSoundQ3(14, 0, Idx5 div 8);
                end;
              2:
                begin
                  SetSoundQ3(Dispatch6, Value7, Value10);
                end;
              3:
                begin
                  Dispatch5 := Idx5 * 3 div 4;
                  if Dispatch5 = 0 then
                  begin
                    SetSoundQ3(Dispatch6, Value7, 1);
                    SetSoundQ3(14, Value7, 1);
                  end
                  else
                  begin
                    SetSoundQ3(Dispatch6, Value7, Idx5 * 3 div 4);
                    SetSoundQ3(14, 0, Idx5 div 4);
                  end;
                end;
            end;
          end;
        end;
      78:
        begin
        end;
      79:
        begin
          EmulArea62 := EmulArea29View[Num2 + 1];
          if EmulArea62 > 6 then
          begin
            EmulArea62 := 6;
          end;
          Inc(Num2);
        end;
      76:
        begin
          EmulArea64 := EmulArea29View[Num2 + 1];
          if EmulArea64 > 64 then
          begin
            EmulArea64 := 64;
          end;
          if EmulArea64 = 0 then
          begin
            EmulArea64 := 1;
          end;
          Inc(Num2);
        end;
      80:
        begin
          Num := EmulArea29View[Num2 + 1];
          if Idx4 > 64 then
          begin
            Num := 64;
          end;
          SetSoundQ3(14, 0, 364 div (EmulArea63 shr 1 shr 1) div EmulArea64 * Idx4);
          Inc(Num2);
        end;
      84:
        begin
          EmulArea63 := EmulArea29View[Num2 + 1];
          if EmulArea63 < 32 then
          begin
            EmulArea63 := 32;
          end;
          Inc(Num2);
        end;
      62:
        begin
          if EmulArea62 < 6 then
          begin
            Inc(EmulArea62);
          end;
        end;
      60:
        begin
          if EmulArea62 > 0 then
          begin
            Dec(EmulArea62);
          end;
        end;
      59, 48..57:
        begin
          if EmulArea29View[Num2 + 1] in [48..57, 59] then
          begin
            Addr := nil;
            Addr2 := nil;
            vCp := nil;
            Addr3 := nil;
            Addr4 := nil;
            if EmulArea29View[Num2] = 59 then
            begin
              Inc(Num2);
            end
            else
            begin
              while (EmulArea29View[Num2] <> 59) and (EmulArea66Value > Idx3) do
              begin
                Value6 := EmulArea29View[Num2] - 48 + Value6 * 10;
                Inc(Num2);
              end;
            end;
            if Value6<0 then
            begin
              Addr := nil;
            end;
            if Value6>10000 then
            begin
              Value6 := 10000;
            end;
            Inc(Num2);
            while (EmulArea29View[Num2] <> 59) and (EmulArea66Value > Idx3) do
            begin
              Total := EmulArea29View[Num2] - 48 + Total * 10;
              Inc(Num2);
            end;
            if Total<0 then
            begin
              Addr2 := nil;
            end;
            if Total>10000 then
            begin
              Total := 10000;
            end;
            Inc(Num2);
            while (EmulArea29View[Num2] <> 59) and (EmulArea66Value > Idx3) do
            begin
              Total2 := EmulArea29View[Num2] - 48 + Total2 * 10;
              Inc(Num2);
            end;
            if Total2<0 then
            begin
              vCp := nil;
            end;
            if Total2>10000 then
            begin
              Total2 := 10000;
            end;
            Inc(Num2);
            while (EmulArea29View[Num2] <> 59) and (EmulArea66Value > Idx3) do
            begin
              Dispatch3 := EmulArea29View[Num2] - 48 + Dispatch3 * 10;
              Inc(Num2);
            end;
            if Dispatch3<0 then
            begin
              Addr3 := nil;
            end;
            if Dispatch3>65535 then
            begin
              Dispatch3 := 65535;
            end;
            Inc(Num2);
            Value7 := 1;
            if EmulArea29View[Num2] = 45 then
            begin
              Value7 := 255;
              Inc(Num2);
            end;
            while (EmulArea29View[Num2] <> 32) and (EmulArea66Value > Idx3) do
            begin
              Dispatch4 := EmulArea29View[Num2] - 48 + Dispatch4 * 10;
              Inc(Num2);
            end;
            Dispatch4 := Temp3 * Dispatch4;
            if Dispatch4<-1000 then
            begin
              Dispatch4 := -1000;
            end;
            if Dispatch4>1000 then
            begin
              Dispatch4 := 1000;
            end;
            if PhonArea5 and 2 = 2 then
            begin
              for Idx4 := 1 to vCi do
              begin
                ScanSoundQ(Num3, Word(Total div 55));
                WaitMillis(Num4);
                Inc(Value6, Dispatch4);
              end;
            end;
          end;
        end;
    end;
    Inc(Num2);
  end;
end;

{$F+}
procedure TermEmulUpperChar(Arg2: Byte);
begin
  if not (Arg2 in [10, 13, 14, 27]) and (EmulArea66Value < 180) then
  begin
    if (Arg2 in [48..57]) and not (EmulArea29View[EmulArea66Value - 1] in [32, 35, 43, 45, 48..57, 59, 65..71]) then
    begin
      EmulArea61 := 1;
      EmulArea29View[EmulArea66Value] := EmulArea29View[EmulArea66Value] * 10 + (Arg2 - 48);
    end
    else
    begin
      if EmulArea61 <> 0 then
      begin
        EmulArea61 := 0;
        Inc(EmulArea66Value);
      end;
      { Convert the character to upper case. }
      EmulArea29View[EmulArea66Value] := Byte(UpCase(Char(Arg2)));
      Inc(EmulArea66Value);
    end;
  end
  else
  begin
    TermEmulCopyData;
  end;
end;

{$F+}
procedure DispatchTermEmul2(Arg2: Byte);
begin
  case EmulArea38Value of
    89:
      begin
        EmulArea29View[EmulArea66Value] := Arg2 - 31;
        if EmulArea66Value >= 2 then
        begin
          SetTermEmul13(EmulArea31, EmulArea30, EmulArea40);
          if (EmulArea26 <> 0) and (EmulArea10 <> 0) then
          begin
            EmulArea70 := @DispatchTermEmul5;
          end
          else
          begin
            EmulArea70 := @TermEmulUpdateTermEmul42;
          end;
          EmulArea66Value := 1;
        end
        else
        begin
          Inc(EmulArea66Value);
        end;
      end;
    32:
      begin
        case Arg2 of
          70:
            begin
              EmulArea59 := 0;
            end;
          71:
            begin
              EmulArea59 := 1;
            end;
          64:
            begin
              SetTermEmul15(3, 1, EmulArea57, EmulArea50, EmulArea51, EmulArea30);
            end;
          65:
            begin
              SetTermEmul15(4, 1, EmulArea57, EmulArea50, EmulArea51, EmulArea30);
            end;
        end;
      end;
    35:
      begin
        if Arg2 = 56 then
        begin
          RunTermEmul8(EmulArea48, 69, EmulArea40);
        end;
      end;
  end;
end;

{$F+}
procedure TermEmulFormatNumber(Arg2: Byte);
var
  Num5: TStr5;
  Value11: Byte;
  Idx6: Integer absolute Num5;
  Num6: Word absolute Num5;
  Temp4: TStr2 absolute Num5;
  Temp5: TFields21 absolute Num5;
  Temp6: TFields22 absolute Num5;
begin
  if (EmulArea26 <> 0) and (EmulArea10 <> 0) then
  begin
    EmulArea70 := @DispatchTermEmul5;
  end
  else
  begin
    EmulArea70 := @TermEmulUpdateTermEmul42;
  end;
  case Arg2 of
    109:
      begin
        Value11 := EmulArea48;
        for Idx6 := 1 to EmulArea66Value do
        begin
          case EmulArea29View[Num6] of
            0:
              begin
                Value11 := 7;
              end;
            1:
              begin
                Value11 := Value11 and 255 or 8;
              end;
            5:
              begin
                Value11 := Value11 or 128;
              end;
            30..37:
              begin
                case EmulArea29View[Num6] of
                  30:
                    begin
                      Value11 := Value11 and 248;
                    end;
                  31:
                    begin
                      Value11 := Value11 and 248 or 4;
                    end;
                  32:
                    begin
                      Value11 := Value11 and 248 or 2;
                    end;
                  33:
                    begin
                      Value11 := Value11 and 248 or 6;
                    end;
                  34:
                    begin
                      Value11 := Value11 and 248 or 1;
                    end;
                  35:
                    begin
                      Value11 := Value11 and 248 or 5;
                    end;
                  36:
                    begin
                      Value11 := Value11 and 248 or 3;
                    end;
                  37:
                    begin
                      Value11 := Value11 and 248 or 7;
                    end;
                end;
              end;
            40..47:
              begin
                case EmulArea29View[Num6] of
                  40:
                    begin
                      Value11 := Value11 and 143;
                    end;
                  41:
                    begin
                      Value11 := Value11 and 143 or 64;
                    end;
                  42:
                    begin
                      Value11 := Value11 and 143 or 32;
                    end;
                  43:
                    begin
                      Value11 := Value11 and 143 or 96;
                    end;
                  44:
                    begin
                      Value11 := Value11 and 143 or 16;
                    end;
                  45:
                    begin
                      Value11 := Value11 and 143 or 80;
                    end;
                  46:
                    begin
                      Value11 := Value11 and 143 or 48;
                    end;
                  47:
                    begin
                      Value11 := Value11 and 143 or 112;
                    end;
                end;
              end;
            21, 22, 2:
              begin
                Value11 := Value11 and 247;
              end;
            7:
              begin
                Value11 := Value11 and 136 or 112;
              end;
            27:
              begin
                Value11 := Value11 and 136 or 7;
              end;
            24:
              begin
                Value11 := Value11 and 248 or 4;
              end;
            25:
              begin
                Value11 := Value11 and 127;
              end;
            4:
              begin
                Value11 := Value11 and 248 or 1;
              end;
            8:
              begin
                Value11 := Value11 and 240 or Value11 and 240 shr 4;
              end;
          end;
        end;
        EmulArea48 := Value11;
      end;
    67:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        SetTermEmul13(EmulArea44 + EmulArea30, EmulArea45, EmulArea40);
      end;
    68:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        if EmulArea44 <= EmulArea30 then
        begin
          EmulArea44 := 1;
          SetTermEmul13(EmulArea44, EmulArea45, EmulArea40);
        end
        else
        begin
          SetTermEmul13(EmulArea44 - EmulArea30, EmulArea45, EmulArea40);
        end;
      end;
    65:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        SetTermEmul13(EmulArea44, EmulArea45 - EmulArea30, EmulArea40);
      end;
    66:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        SetTermEmul13(EmulArea44, EmulArea45 + EmulArea30, EmulArea40);
      end;
    72, 102:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        if EmulArea31 = 0 then
        begin
          EmulArea31 := 1;
        end;
        SetTermEmul13(EmulArea31, EmulArea30, EmulArea40);
      end;
    74:
      begin
        if (KeysArea2 <> 0) and (EmulArea66Value = 1) then
        begin
          EmulArea30 := 2;
        end;
        case EmulArea30 of
          2:
            begin
              RunTermEmul8(EmulArea48, 32, EmulArea40);
              if KeysArea2 <> 0 then
              begin
                SetTermEmul13(1, 1, EmulArea40);
              end;
            end;
          0:
            begin
              if EmulArea45 < EmulArea51 then
              begin
                SetTermEmul14(1, Succ(EmulArea45), EmulArea50, EmulArea51, EmulArea48, 0);
              end;
              SetTermEmul14(EmulArea44, EmulArea45, EmulArea50, EmulArea45, EmulArea48, 0);
            end;
          1:
            begin
              if EmulArea45 > 1 then
              begin
                SetTermEmul14(1, 1, EmulArea50, Pred(EmulArea45), EmulArea48, 0);
              end;
              SetTermEmul14(1, EmulArea45, EmulArea44, EmulArea45, EmulArea48, 0);
            end;
        end;
      end;
    75:
      begin
        case EmulArea30 of
          0:
            begin
              SetTermEmul14(EmulArea44, EmulArea45, EmulArea50, EmulArea45, EmulArea48, 0);
            end;
          1:
            begin
              SetTermEmul14(1, EmulArea45, EmulArea44, EmulArea45, EmulArea48, 0);
            end;
          2:
            begin
              SetTermEmul14(1, EmulArea45, EmulArea50, EmulArea45, EmulArea48, 0);
            end;
        end;
      end;
    76:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        SetTermEmul15(2, 1, EmulArea45, EmulArea50, EmulArea51, EmulArea30);
      end;
    77:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        SetTermEmul15(1, 1, EmulArea45, EmulArea50, EmulArea51, EmulArea30);
      end;
    80:
      begin
        if (EmulArea5 <> 0) and (EmulArea66Value = 2) then
        begin
          WritArea6Value := EmulArea31;
        end
        else
        begin
          if EmulArea30 = 0 then
          begin
            EmulArea30 := 1;
          end;
          SetTermEmul15(3, EmulArea44, EmulArea45, EmulArea50, EmulArea45, EmulArea30);
        end;
      end;
    64:
      begin
        if EmulArea30 = 0 then
        begin
          EmulArea30 := 1;
        end;
        SetTermEmul15(4, EmulArea44, EmulArea45, EmulArea50, EmulArea45, EmulArea30);
      end;
    115:
      begin
        EmulArea67 := EmulArea44;
        EmulArea68 := EmulArea45;
      end;
    117:
      begin
        SetTermEmul13(EmulArea67, EmulArea68, EmulArea40);
      end;
    110:
      begin
        case EmulArea30 of
          5:
            begin
              EmulArea71(#27'[0n');
            end;
          6:
            begin
              Str(EmulArea44, Temp4);                                 { Convert the number to text. }
              Str(EmulArea45, Temp5.v);
              if EmulArea30 = 6 then
              begin
                EmulArea71(#27'['+Num5+';'+Temp6.v+'R');
              end;
            end;
        end;
      end;
    114:
      begin
        if EmulArea66Value = 1 then
        begin
          EmulArea41 := 1;
          EmulArea43 := EmulArea21;
        end
        else
        begin
          EmulArea57 := EmulArea30;
          if EmulArea66Value > 1 then
          begin
            EmulArea43 := EmulArea31;
            EmulArea58Value := EmulArea31;
          end;
        end;
        EmulArea51 := EmulArea58Value;
      end;
    103:
      begin
        case EmulArea30 of
          0:
            begin
              TabStopsView := TabStopsView-[EmulArea44];
            end;
          3:
            begin
              TabStopsView := [];
            end;
        end;
      end;
    99:
      begin
        if EmulArea5 <> 0 then
        begin
          EmulArea71(#27'[?128;1;2c');
        end
        else
        begin
          EmulArea71(#27'[?6c');
        end;
      end;
    108, 104:
      begin
        if EmulArea17 <> 0 then
        begin
          case EmulArea30 of
            255:
              begin
                if Arg2 = 104 then
                begin
                  EmulArea5 := 1;
                end
                else if Arg2 = 108 then
                begin
                  EmulArea5 := 0;
                end;
              end;
          end;
          EmulArea17 := 0;
        end
        else if EmulArea16 = 0 then
        begin
          case EmulArea30 of
            4:
              begin
                EmulArea54Flag := Arg2 = 104;
              end;
            20:
              begin
                EmulArea27 := Arg2 = 104;
              end;
          end;
        end
        else
        begin
          case EmulArea30 of
            2:
              begin
                EmulArea23Flag := Arg2 = 108;
              end;
            5:
              begin
                EmulArea60 := Arg2 = 104;
              end;
            6:
              begin
                EmulArea15 := Arg2 = 104;
                EmulArea51 := EmulArea58Value - EmulArea57 + 1;
              end;
            7:
              begin
                if Arg2 = 104 then
                begin
                  EmulArea46 := 0;
                end
                else
                begin
                  EmulArea46 := 3;
                end;
              end;
            25:
              begin
                if Arg2 = 104 then
                begin
                  WritArea85View(4);
                end
                else
                begin
                  WritArea85View(12);
                end;
              end;
          end;
          EmulArea16 := 0;
        end;
      end;
  end;
end;

{$F+}
procedure TermEmulClearBuffer4;
begin
  EmulArea13 := 0;
  EmulArea57 := 1;
  EmulArea58Value := EmulArea21;
  EmulArea51 := EmulArea58Value;
  FillChar(EmulArea30, 180, 0);                                       { Initialise the work area. }
  EmulArea67 := 1;
  EmulArea68 := 1;
  EmulArea69Value := 7;
  EmulArea66Value := 1;
  EmulArea60Value := 0;
  EmulArea59 := 0;
  EmulArea63 := 120;
  EmulArea62 := 4;
  EmulArea64 := 4;
  EmulArea61 := 0;
  EmulArea65 := 1;
end;

{$F+}
function GetTermEmul: Byte;
var
  Value3: TByteArray1;
begin
  GetTermEmul := Ord((Ofs(EmulAreaValue) <> EmulArea70Word) and (Ofs(EmulArea2) <> EmulArea70Word) or (EmulArea7 > 0));
end;

{$F+}
procedure RunTermEmul11(Arg8: Byte; Arg2: Byte);
begin
  SetTermEmul13(Arg8, Arg2, EmulArea40);
end;

{$F+}
procedure TermEmulUpdateTermEmul45(Arg8: Word; Arg2: Word);
var
  Value3: Integer;
  Num7: Word absolute Value3;
  Value12: Byte absolute Arg8;
  Value5: Byte absolute Arg2;
begin
  if PhonArea4Count=0 then
  begin
    Exit;
  end;
  for Value3 := 0 to 255 do
  begin
    with PFields4(PhonArea4Ptr)^[Num7].v do
    begin
      FieldValue := 1;
      FieldValue2 := 1;
      FieldValue3 := Value12;
      FieldValue4 := Value5;
    end;
  end;
  EmulArea22 := Value12;
  EmulArea21 := Value5;
end;

{$F+}
procedure ProcessTermEmul2(Arg8: Word; Arg2: Word);
var
  Value3: Integer;
  Value13: Byte;
  Value6: Byte;
  Num7: Word absolute Value3;
  Value12: Byte absolute Arg8;
  Value5: Byte absolute Arg2;
  Total3: Longint absolute Arg2;
begin
  Value13 := CursorCol;
  Value6 := OpCrtGetOpCrt10;
  EmulArea22 := Value12;
  EmulArea21 := Value5;
  TermEmulClearBuffer4;
  for Value3 := 0 to 255 do
  begin
    SetTermEmul(Total3, PFields(PhonArea4Ptr)^[Num7].v);
  end;
  SetTermEmul7(0, EmulArea40);
  SetTermEmul12(Value13, Value6);
  EmulArea6 := 0;
  EmulArea7 := 0;
  EmulArea8 := 1;
  EmulArea9 := 0;
  EmulArea10 := 1;
  EmulArea11 := 0;
  EmulArea70 := @DispatchTermEmul5;
  WritArea8 := 1;
  EmulArea26 := 0;
  EmulArea25 := 1;
  AvtReplyValue := 49;
  EmulArea59 := 0;
  EmulArea23 := 0;
  EmulArea24 := 0;
  EmulArea20 := 3;
end;

{$F+}
procedure DispatchTermEmul3(Arg2: Byte);
begin
  EmulArea15Value := 1;
  ProcessTermEmul2(EmulArea22, EmulArea21);
  case Arg2 of
    0:
      begin
        EmulArea11 := 1;
        EmulArea8 := 0;
        EmulArea70 := @DispatchTermEmul4;
      end;
    1:
      begin
        SetTermEmul9;
      end;
    2:
      begin
        SetTermEmul10(1);
      end;
    4:
      begin
        SetTermEmul9;
        EmulArea46 := 3;
        EmulArea23 := 1;
        EmulArea24 := 1;
        EmulArea25 := 0;
        WritArea8 := 0;
      end;
  end;
  EmulArea20 := Arg2;
end;

{$F+}
procedure DispatchTermEmul4(Arg2: Byte);
var
  Value3: Word;
begin
  if EmulArea74(Arg2) <> 0 then
  begin
    if Arg2 in [7..10, 13] then
    begin
      case Arg2 of
        13:
          begin
            if EmulArea46 = 2 then
            begin
              EmulArea46 := 0;
              EmulArea52 := 1;
              EmulArea55 := 0;
            end;
            if EmulArea52 <> 0 then
            begin
              if EmulArea55 <> 0 then
              begin
                SetTermEmul13(0, 1, EmulArea40);
              end
              else
              begin
                SetTermEmul13(1, 0, EmulArea40);
              end;
            end
            else if EmulArea55 <> 0 then
            begin
              SetTermEmul13(0, 255, EmulArea40);
            end
            else
            begin
              SetTermEmul13(255, 0, EmulArea40);
            end;
            if EmulArea46 = 1 then
            begin
              EmulArea52Flag := EmulArea52 = 0;
            end;
          end;
        10:
          begin
            if EmulArea53 <> 0 then
            begin
              if EmulArea55 <> 0 then
              begin
                if EmulArea44 = EmulArea50 then
                begin
                  SetTermEmul5(3, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
                end;
                SetTermEmul4(1, 0, EmulArea40);
              end
              else
              begin
                if EmulArea45 = EmulArea51 then
                begin
                  SetTermEmul5(1, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
                end;
                SetTermEmul4(0, 1, EmulArea40);
              end;
            end
            else if EmulArea55 <> 0 then
            begin
              if EmulArea44 = 1 then
              begin
                SetTermEmul5(4, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
              end;
              SetTermEmul4(65535, 0, EmulArea40);
            end
            else
            begin
              if EmulArea45 = 1 then
              begin
                SetTermEmul5(2, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
              end;
              SetTermEmul4(0, 65535, EmulArea40);
            end;
          end;
        8:
          begin
            if EmulArea56Value = 0 then
            begin
              if EmulArea52 <> 0 then
              begin
                if EmulArea55 <> 0 then
                begin
                  SetTermEmul4(0, 65535, EmulArea40);
                end
                else
                begin
                  SetTermEmul4(65535, 0, EmulArea40);
                end;
              end
              else if EmulArea55 <> 0 then
              begin
                SetTermEmul4(0, 1, EmulArea40);
              end
              else
              begin
                SetTermEmul4(1, 0, EmulArea40);
              end;
              if EmulArea25 <> 0 then
              begin
                RunTermEmul9(EmulArea44, EmulArea45, EmulArea48, 32, EmulArea40);
              end;
            end
            else if EmulArea52 <> 0 then
            begin
              if EmulArea55 <> 0 then
              begin
                SetTermEmul5(1, EmulArea44, EmulArea45, EmulArea44, EmulArea51, 1, EmulArea40);
              end
              else
              begin
                SetTermEmul5(3, EmulArea44, EmulArea45, EmulArea50, EmulArea45, 1, EmulArea40);
              end;
            end
            else if EmulArea55 <> 0 then
            begin
              SetTermEmul5(2, EmulArea44, 1, EmulArea44, EmulArea45, 1, EmulArea40);
            end
            else
            begin
              SetTermEmul5(4, 1, EmulArea45, EmulArea44, EmulArea45, 1, EmulArea40);
            end;
          end;
        9:
          begin
            if EmulArea52 <> 0 then
            begin
              if EmulArea55 <> 0 then
              begin
                SetTermEmul4(0, 8, EmulArea40);
              end
              else
              begin
                SetTermEmul4(8, 0, EmulArea40);
              end;
            end
            else if EmulArea55 <> 0 then
            begin
              SetTermEmul4(0, 65528, EmulArea40);
            end
            else
            begin
              SetTermEmul4(65528, 0, EmulArea40);
            end;
          end;
        7:
          begin
            if PhonArea5 and 1 = 1 then
            begin
              RunSoundQ5;
            end;
          end;
      end;
    end
    else if (Arg2 <> 0) or (EmulArea24 = 0) then
    begin
      if EmulArea54 <> 0 then
      begin
        if EmulArea52 <> 0 then
        begin
          if EmulArea55 <> 0 then
          begin
            if Pred(EmulArea51) > EmulArea45 then
            begin
              SetTermEmul5(2, EmulArea44, EmulArea45, EmulArea44, EmulArea51, 1, EmulArea40);
            end
            else if Pred(EmulArea50) > EmulArea44 then
            begin
              SetTermEmul5(4, EmulArea44, EmulArea45, EmulArea50, EmulArea45, 1, EmulArea40);
            end;
          end;
        end
        else if EmulArea55 <> 0 then
        begin
          if EmulArea45 > 1 then
          begin
            SetTermEmul5(1, EmulArea44, 1, EmulArea44, EmulArea45, 1, EmulArea40);
          end
          else if EmulArea44 > 1 then
          begin
            SetTermEmul5(3, 1, EmulArea45, EmulArea44, EmulArea45, 1, EmulArea40);
          end;
        end;
      end;
      if (EmulArea13 <> 0) and (Arg2 > 94) and (Arg2 < 128) then
      begin
        Arg2 := VtGraphicsView[Arg2 - 94];
      end;
      RunTermEmul9(EmulArea44, EmulArea45, EmulArea48, Arg2, EmulArea40);
      if EmulArea56Value = 0 then
      begin
        if EmulArea52 <> 0 then
        begin
          if EmulArea55 <> 0 then
          begin
            if EmulArea45 < EmulArea51 then
            begin
              SetTermEmul4(0, 1, EmulArea40);
            end
            else
            begin
              if EmulArea53 <> 0 then
              begin
                Value3 := 1;
              end
              else
              begin
                Value3 := 65535;
              end;
              if EmulArea46 <= 1 then
              begin
                if (EmulArea53 <> 0) and (EmulArea44 = EmulArea50) then
                begin
                  SetTermEmul5(3, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
                end
                else if (EmulArea53 = 0) and (EmulArea44 = 1) then
                begin
                  SetTermEmul5(4, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
                end;
              end;
              case EmulArea46 of
                0:
                  begin
                    SetTermEmul4(Value3, 65281, EmulArea40);
                  end;
                1:
                  begin
                    SetTermEmul4(Value3, 255, EmulArea40);
                    EmulArea52 := 0;
                  end;
                2:
                  begin
                    SetTermEmul4(65535, 255, EmulArea40);
                    EmulArea52 := 0;
                    EmulArea55 := 0;
                  end;
              end;
            end;
          end
          else if EmulArea44 < EmulArea50 then
          begin
            SetTermEmul4(1, 0, EmulArea40);
          end
          else
          begin
            if EmulArea53 <> 0 then
            begin
              Value3 := 1;
            end
            else
            begin
              Value3 := 65535;
            end;
            if EmulArea46 <= 1 then
            begin
              if (EmulArea53 <> 0) and (EmulArea45 = EmulArea51) then
              begin
                SetTermEmul5(1, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
              end
              else if (EmulArea53 = 0) and (EmulArea45 = 1) then
              begin
                SetTermEmul5(2, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
              end;
            end;
            case EmulArea46 of
              0:
                begin
                  SetTermEmul4(65281, Value3, EmulArea40);
                end;
              1:
                begin
                  SetTermEmul4(255, Value3, EmulArea40);
                  EmulArea52 := 0;
                end;
              2:
                begin
                  SetTermEmul4(255, 1, EmulArea40);
                  EmulArea52 := 1;
                  EmulArea55 := 1;
                end;
            end;
          end;
        end
        else if EmulArea55 <> 0 then
        begin
          if EmulArea45 > 1 then
          begin
            SetTermEmul4(0, 65535, EmulArea40);
          end
          else
          begin
            if EmulArea53 <> 0 then
            begin
              Value3 := 1;
            end
            else
            begin
              Value3 := 65535;
            end;
            if EmulArea46 <= 1 then
            begin
              if (EmulArea53 <> 0) and (EmulArea44 = EmulArea50) then
              begin
                SetTermEmul5(3, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
              end
              else if (EmulArea53 = 0) and (EmulArea44 = 1) then
              begin
                SetTermEmul5(4, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
              end;
            end;
            case EmulArea46 of
              0:
                begin
                  SetTermEmul4(Value3, 255, EmulArea40);
                end;
              1:
                begin
                  SetTermEmul4(Value3, 65281, EmulArea40);
                  EmulArea52 := 1;
                end;
              2:
                begin
                  SetTermEmul4(1, 65281, EmulArea40);
                  EmulArea52 := 1;
                  EmulArea55 := 0;
                end;
            end;
          end;
        end
        else if EmulArea44 > 1 then
        begin
          SetTermEmul4(65535, 0, EmulArea40);
        end
        else
        begin
          if EmulArea53 <> 0 then
          begin
            Value3 := 1;
          end
          else
          begin
            Value3 := 65535;
          end;
          if EmulArea46 <= 1 then
          begin
            if (EmulArea53 <> 0) and (EmulArea45 = EmulArea51) then
            begin
              SetTermEmul5(1, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
            end
            else if (EmulArea53 = 0) and (EmulArea45 = 1) then
            begin
              SetTermEmul5(2, 1, 1, EmulArea50, EmulArea51, 1, EmulArea40);
            end;
          end;
          case EmulArea46 of
            0:
              begin
                SetTermEmul4(255, Value3, EmulArea40);
              end;
            1:
              begin
                SetTermEmul4(65281, Value3, EmulArea40);
                EmulArea52 := 1;
              end;
            2:
              begin
                SetTermEmul4(65281, 65535, EmulArea40);
                EmulArea52 := 0;
                EmulArea55 := 1;
              end;
          end;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure RunTermEmul12(Arg2: Byte);
  {$F+}
  function GetTermEmul2(InnerArg: Byte): TStr2;
  begin
    if (EmulArea8 <> 0) and (InnerArg < 32) then
    begin
      GetTermEmul2 := #16+Chr(InnerArg or 64);
    end
    else
    begin
      GetTermEmul2 := Chr(InnerArg);
    end;
  end;

begin
  case Arg2 and 63 of
    1, 2:
      begin
        EmulArea71(#22#1+GetTermEmul2(EmulArea48));
      end;
    8:
      begin
        EmulArea71(#22+GetTermEmul2(8)+GetTermEmul2(EmulArea45)+GetTermEmul2(EmulArea44));
      end;
    17:
      begin
        EmulArea71(AvtPrefixText);
      end;
    22:
      begin
        EmulArea71(#22#22+GetTermEmul2(EmulArea3Value)+GetTermEmul2(EmulArea49)+GetTermEmul2(EmulArea41)+GetTermEmul2(
  EmulArea40)+GetTermEmul2(EmulArea43)+
GetTermEmul2(EmulArea42));
      end;
    23:
      begin
        EmulArea71(#22#23+GetTermEmul2(EmulArea3Value));
      end;
    28, 29:
      begin
        if EmulArea10 <> 0 then
        begin
          EmulArea71(#22+GetTermEmul2(29));
        end
        else
        begin
          EmulArea71(#22+GetTermEmul2(28));
        end;
      end;
    30, 31:
      begin
        if EmulArea55 <> 0 then
        begin
          EmulArea71(#22+GetTermEmul2(30));
        end
        else
        begin
          EmulArea71(#22+GetTermEmul2(31));
        end;
      end;
    34, 36, 35:
      begin
        case EmulArea46 of
          0:
            begin
              EmulArea71(#22'$');
            end;
          3:
            begin
              EmulArea71(#22'"');
            end;
          2:
            begin
              EmulArea71(#22+GetTermEmul2(15));
            end;
          1:
            begin
              EmulArea71(#22'#');
            end;
        end;
      end;
    37, 38:
      begin
        if EmulArea53 <> 0 then
        begin
          EmulArea71(#22'&');
        end
        else
        begin
          EmulArea71(#22'%');
        end;
      end;
    40, 41:
      begin
        if EmulArea52 <> 0 then
        begin
          EmulArea71(#22'(');
        end
        else
        begin
          EmulArea71(#22')');
        end;
      end;
    58:
      begin
        EmulArea71(#22':0');
      end;
    61:
      begin
        if EmulArea8 <> 0 then
        begin
          EmulArea71(#22'=C');
        end
        else
        begin
          EmulArea71(#22'=R');
        end;
      end;
  end;
end;

{$F+}
procedure DispatchTermEmul5(Arg2: Byte);
begin
  if Arg2 > 27 then
  begin
    if (EmulArea23 <> 0) and (EmulArea59 <> 0) and (EmulArea26 <> 0) and (Arg2 >= 128) and (Arg2 <= 159) and (
  @DispatchTermEmul5=EmulArea70) then
    begin
      RunTermEmul10(Arg2 - 64);
    end
    else
    begin
      DispatchTermEmul4(Arg2);
    end;
  end
  else
  begin
    case Arg2 of
      22:
        begin
          EmulArea70 := @DispatchTermEmul6;
        end;
      12:
        begin
          RunTermEmul8(EmulArea49, 32, EmulArea40);
          EmulArea48 := EmulArea49;
          SetTermEmul13(1, 1, EmulArea40);
          EmulArea54 := 0;
          Exit;
        end;
      25:
        begin
          EmulArea70 := @TermEmulAllocBuffer;
          EmulArea6 := 2;
        end;
      27:
        begin
          if (EmulArea26 <> 0) and (EmulArea7 = 0) then
          begin
            EmulArea70 := @RunTermEmul10;
          end
          else
          begin
            EmulArea70 := @RunTermEmul13;
          end;
        end;
    else
      DispatchTermEmul4(Arg2);
      Exit;
    end;
    EmulArea30 := Arg2;
  end;
end;

{$F+}
procedure DispatchTermEmul6(Arg2: Byte);
begin
  EmulArea70 := @DispatchTermEmul5;
  EmulArea31 := Arg2;
  if not (Arg2 in [22, 23, 25]) then
  begin
    EmulArea54 := 0;
  end;
  case Arg2 of
    1:
      begin
        EmulArea6 := 1;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    8:
      begin
        EmulArea6 := 2;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    2:
      begin
        EmulArea48 := EmulArea48 or 128;
      end;
    5:
      begin
        SetTermEmul4(65535, 0, EmulArea40);
      end;
    6:
      begin
        SetTermEmul4(1, 0, EmulArea40);
      end;
    3:
      begin
        SetTermEmul4(0, 65535, EmulArea40);
      end;
    4:
      begin
        SetTermEmul4(0, 1, EmulArea40);
      end;
    10, 11:
      begin
        EmulArea6 := 5;
        EmulArea70 := @TermEmulAllocBuffer;
        if Arg2 = 10 then
        begin
          EmulArea36Value := 1;
        end
        else
        begin
          EmulArea36Value := 2;
        end;
      end;
    12, 19:
      begin
        EmulArea6 := 3;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    9:
      begin
        EmulArea54 := 1;
      end;
    13:
      begin
        EmulArea6 := 4;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    7:
      begin
        RunTermEmul3(EmulArea40);
      end;
    14:
      begin
        RunTermEmul4(EmulArea40);
      end;
    22:
      begin
        EmulArea6 := 6;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    23:
      begin
        EmulArea6 := 1;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    45:
      begin
        RunTermEmul5(EmulArea40);
      end;
    43:
      begin
        RunTermEmul6(EmulArea40);
      end;
    46:
      begin
        EmulArea55Flag := EmulArea55 = 0;
        RunTermEmul5(EmulArea40);
        EmulArea55Flag := EmulArea55 = 0;
      end;
    44:
      begin
        EmulArea55Flag := EmulArea55 = 0;
        RunTermEmul6(EmulArea40);
        EmulArea55Flag := EmulArea55 = 0;
      end;
    62, 60:
      begin
        EmulArea6 := 5;
        EmulArea70 := @TermEmulAllocBuffer;
        if Arg2 = 60 then
        begin
          EmulArea36Value := 3;
        end
        else
        begin
          EmulArea36Value := 4;
        end;
      end;
    18:
      begin
        EmulArea6 := 0;
        if EmulArea20 <> 2 then
        begin
          ProcessTermEmul2(EmulArea22, EmulArea21);
        end;
      end;
    34:
      begin
        EmulArea46 := 3;
      end;
    35:
      begin
        EmulArea46 := 1;
      end;
    36:
      begin
        EmulArea46 := 0;
      end;
    37:
      begin
        EmulArea53 := 0;
      end;
    38:
      begin
        EmulArea53 := 1;
      end;
    40:
      begin
        EmulArea52 := 1;
      end;
    41:
      begin
        EmulArea52 := 0;
      end;
    30:
      begin
        EmulArea55 := 1;
      end;
    31:
      begin
        EmulArea55 := 0;
      end;
    15:
      begin
        EmulArea46 := 2;
      end;
    17, 20:
      begin
        EmulArea6 := 1;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    33:
      begin
        EmulArea6 := 4;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    63, 21:
      begin
        EmulArea6 := 2;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    48, 49, 58, 61, 47, 42, 39:
      begin
        EmulArea6 := 1;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    25:
      begin
        EmulArea6 := 255;
        EmulArea70 := @TermEmulAllocBuffer;
      end;
    24:
      begin
        DosUArea31View;
      end;
    28:
      begin
        EmulArea10 := 0;
        EmulArea30 := 0;
        EmulArea70 := @TermEmulUpdateTermEmul42;
      end;
  end;
end;

{$F+}
procedure TermEmulAllocBuffer(Arg2: Byte);
var
  Value2: Byte;
  Value3: Byte;
  Value6: Word;
  Num5: Word;
  Idx7: Integer absolute Value6;
  Idx6: Integer absolute Num5;
  Value14: Byte absolute Value6;
  Value15: Byte absolute Num5;
begin
  if EmulArea30 = 22 then
  begin
    case EmulArea31 of
      1:
        begin
          EmulArea48 := Arg2 and 127;
          EmulArea6 := 0;
        end;
      8:
        begin
          if EmulArea6 = 1 then
          begin
            SetTermEmul13(Arg2, EmulArea32, EmulArea40);
          end
          else
          begin
            EmulArea29View[5 - EmulArea6] := Arg2;
          end;
          Dec(EmulArea6);
        end;
      10, 11, 60, 62:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea29View[8 - EmulArea6] := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            SetTermEmul5(EmulArea36Value, EmulArea34, EmulArea33, Arg2, EmulArea35, EmulArea32, EmulArea40);
            EmulArea6 := 0;
          end;
        end;
      12:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea29View[6 - EmulArea6] := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            SetTermEmul6(EmulArea44, EmulArea45, EmulArea44 + Arg2 - 1, EmulArea45 + EmulArea33 - 1, EmulArea32, 32,
  EmulArea40);
            EmulArea48 := EmulArea32;
            EmulArea6 := 0;
          end;
        end;
      13:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea29View[7 - EmulArea6] := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            SetTermEmul6(EmulArea44, EmulArea45, EmulArea44 + Arg2 - 1, EmulArea45 + EmulArea34 - 1, EmulArea32,
  EmulArea33, EmulArea40);
            EmulArea48 := EmulArea32;
            EmulArea6 := 0;
          end;
        end;
      17:
        begin
          RunTermEmul12(Arg2);
          EmulArea6 := 0;
        end;
      19:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea29View[6 - EmulArea6] := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            if PhonArea5 and 2 = 2 then
            begin
              RunSoundQ(EmulArea32, EmulArea33, Arg2);
            end;
            EmulArea6 := 0;
          end;
        end;
      20:
        begin
          RunTermEmul2(EmulArea44, EmulArea45, EmulArea44, EmulArea45, Arg2, EmulArea40);
          EmulArea6 := 0;
        end;
      21:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea29View[5 - EmulArea6] := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            RunTermEmul(Arg2, PFields(PhonArea4Ptr)^[EmulArea32].v);
            EmulArea6 := 0;
          end;
        end;
      22:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea29View[9 - EmulArea6] := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            if EmulArea32 > 0 then
            begin
              with PFields5(PhonArea4Ptr)^[EmulArea32].v do
              begin
                if EmulArea32 = EmulArea3Value then
                begin
                  Value6 := EmulArea40 + EmulArea44 - 1 - EmulArea35;
                  Num5 := EmulArea41 + EmulArea45 - 1 - EmulArea34;
                  if Idx7 < 1 then
                  begin
                    Value6 := 1;
                  end;
                  if Idx6 < 1 then
                  begin
                    Num5 := 1;
                  end;
                  if Arg2 - EmulArea35 < Idx7 then
                  begin
                    Value6 := Arg2 - EmulArea35;
                  end;
                  if Arg2 - EmulArea34 < Idx6 then
                  begin
                    Num5 := Arg2 - EmulArea34;
                  end;
                  SetTermEmul2(Value14, Value15, FieldValue);
                end
                else
                begin
                  SetTermEmul2(1, 1, FieldValue);
                end;
                FieldValue := EmulArea35;
                FieldValue2 := EmulArea34;
                FieldValue3 := Arg2;
                FieldValue4 := EmulArea36Value;
                FieldValue9 := EmulArea33;
                FieldValue8 := FieldValue9;
              end;
              if EmulArea32 = EmulArea3Value then
              begin
                SetTermEmul7(EmulArea3Value, EmulArea40);
              end;
            end;
            EmulArea6 := 0;
          end;
        end;
      23:
        begin
          SetTermEmul8(EmulArea40);
          SetTermEmul7(Arg2, EmulArea40);
          EmulArea6 := 0;
        end;
      33:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea29View[7 - EmulArea6] := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            WritArea80View(Arg2, EmulArea34, EmulArea33, EmulArea32);
            EmulArea6 := 0;
          end;
        end;
      39:
        begin
          case Arg2 of
            1:
              begin
                EmulArea47 := 4;
              end;
            2:
              begin
                EmulArea47 := 12;
              end;
            3:
              begin
                EmulArea47 := 8;
              end;
          end;
          EmulArea6 := 0;
        end;
      42:
        begin
          if Arg2 = 0 then
          begin
            WritArea84View(36000);
          end
          else
          begin
            WritArea84View(Arg2);
          end;
          EmulArea6 := 0;
        end;
      47:
        begin
          case Arg2 of
            91:
              begin
                EmulArea56Value := 1;
              end;
            93:
              begin
                EmulArea56Value := 0;
              end;
          end;
          EmulArea6 := 0;
        end;
      48:
        begin
          RunTermEmul7(Arg2, EmulArea40);
          EmulArea6 := 0;
        end;
      49:
        begin
          EmulArea52Flag := EmulArea52 = 0;
          RunTermEmul7(Arg2, EmulArea40);
          EmulArea52Flag := EmulArea52 = 0;
          EmulArea6 := 0;
        end;
      58:
        begin
          EmulArea71(#22':0');
          EmulArea6 := 0;
        end;
      61:
        begin
          Arg2 := Arg2 and 31;
          case Arg2 of
            18:
              begin
                EmulArea8 := 0;
              end;
            3:
              begin
                EmulArea8 := 1;
              end;
          end;
          EmulArea6 := 0;
        end;
      63:
        begin
          if EmulArea6 > 1 then
          begin
            EmulArea32 := Arg2;
            Dec(EmulArea6);
          end
          else
          begin
            WritArea82View(Arg2, EmulArea32, Value2, Value3);
            EmulArea71(#22'!'+Chr(EmulArea32)+Chr(Arg2)+Chr(Value2)+Chr(Value3));
            EmulArea6 := 0;
          end;
        end;
      25:
        begin
          EmulArea32 := Arg2;
          EmulArea6 := Arg2;
          Inc(EmulArea7);
          if EmulArea7 > 6 then
          begin
            if EmulArea6 > 0 then
            begin
              Dec(EmulArea6);
              DispatchTermEmul8(Arg2);
            end
            else
            begin
              EmulArea70 := @DispatchTermEmul5;
            end;
          end
          else if Arg2 > 0 then
          begin
            EmulArea70 := @TermEmulFreeBuffer;
            EmulArea37 := Arg2;
            GetMem(EmulArea39View[EmulArea7], EmulArea37);            { Allocate the work area. }
            if EmulArea39View2[EmulArea7]=0 then
            begin
              WriteLn('PAVT120: GetMem Failure.');
              EmulArea70 := @DispatchTermEmul5;
              EmulArea6 := 0;
            end;
          end;
          Exit;
        end;
    end;
  end
  else if EmulArea30 = 25 then
  begin
    if EmulArea6 = 1 then
    begin
      for EmulArea32 := Arg2 downto 1 do
      begin
        DispatchTermEmul4(EmulArea31);
      end;
    end
    else
    begin
      EmulArea31 := Arg2;
    end;
    Dec(EmulArea6);
  end;
  if EmulArea6 = 0 then
  begin
    EmulArea70 := @DispatchTermEmul5;
  end;
end;

{$F+}
procedure TermEmulFreeBuffer(Arg2: Byte);
var
  Value2: Byte;
  Value3: Byte;
  Value13: Byte;
  Value6: Byte;
  Value16: Byte;
begin
  if EmulArea6 >= 1 then
  begin
    Dec(EmulArea6);
    PFields6(EmulArea39View[EmulArea7])^[EmulArea32 - EmulArea6] := Arg2;
  end
  else
  begin
    EmulArea70 := @DispatchTermEmul5;
    Value3 := EmulArea32;
    Value2 := EmulArea7;
    Value16 := EmulArea8;
    EmulArea8 := 0;
    for Value6 := 1 to Arg2 do
    begin
      for Value13 := 1 to Value3 do
      begin
        DispatchTermEmul8(PFields6(EmulArea39View[Value2])^[Value13]);
      end;
    end;
    FreeMem(EmulArea39View[EmulArea7], EmulArea37);                   { Return the work area to the heap. }
    Dec(EmulArea7);
    EmulArea70 := @DispatchTermEmul5;
    EmulArea8 := Value16;
  end;
end;

{$F+}
procedure RunTermEmul13(Arg2: Byte);
  {$F+}
  procedure DispatchTermEmul7(InnerArg: TStr3);
  var
    Value17: Byte;
    Value18: Byte absolute InnerArg;
    Temp7: TItems3 absolute InnerArg;
  begin
    DispatchTermEmul4(27);
    for Value17 := 1 to Value18 do
    begin
      DispatchTermEmul4(Temp7[Value17]);
    end;
  end;

begin
  case EmulArea19Value of
    0:
      begin
        if Arg2 <> 91 then
        begin
          EmulArea70 := @DispatchTermEmul5;
          DispatchTermEmul7(Chr(Arg2));
          EmulArea19Value := 0;
          Exit;
        end;
      end;
    91:
      begin
        if Arg2 <> 50 then
        begin
          EmulArea70 := @DispatchTermEmul5;
          DispatchTermEmul7('['+Chr(Arg2));
          EmulArea19Value := 0;
          Exit;
        end;
      end;
    50:
      begin
        if Arg2 <> 74 then
        begin
          DispatchTermEmul7('[2'+Chr(Arg2));
        end
        else
        begin
          RunTermEmul8(EmulArea48, 32, EmulArea40);
        end;
        EmulArea70 := @DispatchTermEmul5;
        EmulArea19Value := 0;
        Exit;
      end;
  end;
  EmulArea19Value := Arg2;
end;

{$F+}
procedure DispatchTermEmul8(Arg2: Byte);
begin
  if EmulArea10 <> 0 then
  begin
    if EmulArea8 <> 0 then
    begin
      if Arg2 <> 16 then
      begin
        if EmulArea9 <> 0 then
        begin
          Arg2 := Arg2 and 63;
          EmulArea9 := 0;
        end;
      end
      else
      begin
        EmulArea9 := 1;
        Exit;
      end;
    end;
    EmulArea70View(Arg2);
  end
  else
  begin
    case EmulArea6 of
      0:
        begin
          if Arg2 <> 22 then
          begin
            EmulArea70View(Arg2);
          end
          else
          begin
            EmulArea6 := 2;
          end;
        end;
      2:
        begin
          case Arg2 of
            17:
              begin
                EmulArea6 := 1;
              end;
            29:
              begin
                EmulArea10 := 1;
                EmulArea6 := 0;
                EmulArea70 := @DispatchTermEmul5;
              end;
          else
            EmulArea70View(22);
            EmulArea70View(Arg2);
            EmulArea6 := 0;
          end;
        end;
      1:
        begin
          RunTermEmul12(Arg2);
          EmulArea6 := 0;
        end;
    end;
  end;
end;

{$F+}
procedure SetTermEmul9;
begin
  EmulArea26 := 0;
  EmulArea10 := 0;
  EmulArea70 := @TermEmulUpdateTermEmul42;
  EmulArea20 := 1;
end;

{$F+}
procedure SetTermEmul10(Arg2: Byte);
begin
  AvtReplyValue := 48;
  EmulArea8 := 0;
  EmulArea26 := Arg2;
  EmulArea25 := 0;
  with PFields7(PhonArea4Ptr)^ do
  begin
    FieldValue8 := 3;
    FieldValue9 := 3;
    FieldValue7 := 0;
  end;
  SetTermEmul7(0, EmulArea40);
  EmulArea20 := 2;
end;

{$F+}
procedure SetTermEmul11(Arg2: Byte);
begin
  with PFields8(PhonArea4Ptr)^ do
  begin
    FieldValue8 := Arg2;
    FieldValue9 := Arg2;
  end;
  SetTermEmul7(0, EmulArea40);
end;

{$F+}
procedure SetTermEmul12(Arg8: Byte; Arg2: Byte);
begin
  with PFields9(PhonArea4Ptr)^ do
  begin
    FieldValue5 := Arg8;
    FieldValue6 := Arg2;
  end;
  SetTermEmul7(0, EmulArea40);
end;

end.
