{ Small device-layer objects. }
{$G+,A+}
unit CommObj;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, DosUti24, ObjeTyp6, AnceOf, ColoSele, WritRese, SoundQ, StriMess, OpCrt;
type TCommObjObject=object(TAnceOfObject) Temp: array[1..1161] of Byte;
  constructor InitCommObj(Arg: Byte; Arg2: Byte);
end; PCommObjObject=^TCommObjObject;
type
  TFields = record x: array[1..848] of Byte; v: Byte end;
  TFields2 = record x: array[1..982] of Byte; v: Byte end;
  TFields3 = record x: array[1..843] of Byte; v: Byte end;
  PFields = ^TFields3;
  TFields4 = record x: array[1..844] of Byte; v: Byte end;
  PFields2 = ^TFields4;
  TFields5 = record x: array[1..845] of Byte; v: Byte end;
  PFields3 = ^TFields5;
  TFields6 = record x: array[1..846] of Byte; v: Byte end;
  PFields4 = ^TFields6;
  TFields7 = record x: array[1..847] of Byte; v: Byte end;
  PFields5 = ^TFields7;
  PFields6 = ^TFields;
  TFields8 = record x: array[1..981] of Byte; v: Byte end;
  PFields7 = ^TFields8;
  TFields9 = record x: array[1..2] of Byte; v: Byte end;
  PFields8 = ^TFields9;
  TFields10 = record x: array[1..3] of Byte; v: Byte end;
  PFields9 = ^TFields10;
  PByte = ^Byte;
  TFields11 = record x: array[1..982] of Byte; v: TObjeTyp6Object end;
  PFields10 = ^TFields11;
  TItems = array[0..64151] of Byte;
  TFields12 = record x: array[1..848] of Byte; v: TItems end;
  TFields13 = record x: array[1..5] of Byte; v: Byte end;
  TFields14 = record x: array[1..12] of Byte; v: Byte end;
  TFields15 = record x: array[1..1] of Byte; v: Byte end;
  TFields16 = record x: array[1..4] of Byte; v: Byte end;
  TFields17 = record x: array[1..14] of Byte; v: Byte end;
  TFields18 = record x: array[1..13] of Byte; v: Byte end;
  TItem = record v: Byte; x: array[1..20] of Byte end;
  TItems2 = array[0..3094] of TItem;
  TItems3 = array[0..3094] of TStr20;
var
  WritArea15Ptr: Pointer absolute WritArea15;
  CommAreaValue: Byte absolute CommArea;
  WritArea123View2: TItems2 absolute WritArea123;
  WritArea123View: TItems3 absolute WritArea123;
procedure UpdateCommObj(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj2(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj3(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj4(var Arg5);
procedure CommObjUpdateCommObj5(var Arg5);
procedure CommObjUpdateCommObj6(var Arg5);
procedure CommObjUpdateCommObj7(Arg4: String; Arg6: Word; Arg5: Word);
procedure CommObjUpdateCommObj8(Arg4: Byte; var Arg5);
procedure CommObjWriteWrite(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj9(Arg4: Byte; Arg6: Word; Arg5: Word);
procedure CommObjUpdateCommObj10(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj11(Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj12(Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj13(var Arg; var Arg4; var Arg5);
procedure CommObjUpdateCommObj14(Arg7: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj15(var Arg8; var Arg9; var Arg7; var Arg; var Arg4; var Arg5);
procedure CommObjUpdateCommObj16(var Arg5);
procedure CommObjUpdateCommObj17(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj18(Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj19(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj20(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj21(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj22(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj23(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj24(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj25(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj26(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj27(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj28(Arg6: Word; Arg5: Word);
procedure CommObjUpdateCommObj29(Arg4: Word; Arg6: Word; Arg5: Word);
procedure CommObjUpdateCommObj30(Arg4: Byte; Arg6: Word; Arg5: Word);
procedure CommObjUpdateCommObj31(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj32(Arg4: Word; Arg6: Word; Arg5: Word);
procedure CommObjUpdateCommObj33(var Arg5);
function SetWrite(Arg6: Word; Arg5: Word): Byte;
procedure CommObjUpdateCommObj34(var Arg5);
procedure CommObjWriteWrite2(Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj35(Arg4: Byte; var Arg5);
procedure CommObjUpdateCommObj36(Arg4: Byte; Arg6: Word; Arg5: Word);
procedure CommObjUpdateCommObj37(Arg: Byte; Arg4: String; Arg6: Word; Arg5: Word);
implementation

{$F+}
procedure UpdateCommObj(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
begin
  ColoSeleUpdateColoSele33(1, 1, Arg3, ScreenCols, Arg, Arg2, TFields(Arg5).v);
  if Arg4 <> 0 then
  begin
    ObjeTyp6ClearObjeTyp6(Arg3, Arg, Arg2, 1, TFields2(Arg5).v);
  end;
  ClearWritRese;
end;

{$F+}
procedure CommObjUpdateCommObj(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
begin
  ColoSeleUpdateColoSele33(2, 1, Arg3, ScreenCols, Arg, Arg2, TFields(Arg5).v);
  if Arg4 <> 0 then
  begin
    ObjeTyp6ClearObjeTyp6(Arg3, Arg, Arg2, 2, TFields2(Arg5).v);
  end;
end;

{$F+}
procedure CommObjUpdateCommObj2(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
begin
  ColoSeleUpdateColoSele33(3, Arg3, Arg, ScreenCols, Arg, Arg2, TFields(Arg5).v);
  if Arg4 <> 0 then
  begin
    ObjeTyp6UpdateObjeTyp6(Arg3, Arg, Arg2, 3, TFields2(Arg5).v);
  end;
end;

{$F+}
procedure CommObjUpdateCommObj3(Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
begin
  ColoSeleUpdateColoSele33(4, Arg3, Arg, ScreenCols, Arg, Arg2, TFields(Arg5).v);
  if Arg4 <> 0 then
  begin
    ObjeTyp6UpdateObjeTyp6(Arg3, Arg, Arg2, 4, TFields2(Arg5).v);
  end;
end;

{$F+}
constructor TCommObjObject.InitCommObj(Arg: Byte; Arg2: Byte);
begin
  TAnceOfObject.InitAnceOf(Arg, Arg2);
  PFields(@Self)^.v := 0;
  PFields2(@Self)^.v := 0;
  PFields3(@Self)^.v := 0;
  PFields4(@Self)^.v := 0;
  PFields5(@Self)^.v := 23;
  PFields6(@Self)^.v := 23;
  PFields7(@Self)^.v := 0;
  PFields8(@Self)^.v := 1;
  PFields9(@Self)^.v := 24;
  CommObjUpdateCommObj5(PByte(@Self)^);
  PFields10(@Self)^.v.InitObjeTyp6;
end;

{$F+}
procedure CommObjUpdateCommObj4(var Arg5);
var
  Value: Byte;
begin
  for Value := 1 to ScreenCols do                                     { Allow for the width of the current screen. }
  begin
    TFields12(Arg5).v[Value] := 0;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj5(var Arg5);
var
  Value: Byte;
  Temp2: TByteArray1;
begin
  CommObjUpdateCommObj4(Byte(Arg5));
  Value := 1;
  repeat
    TFields12(Arg5).v[Value] := 1;
    Inc(Value, 8);
  until Value > 132;
end;

{$F+}
procedure CommObjUpdateCommObj6(var Arg5);
var
  Value: Byte;
begin
  for Value := Lo(CursorCol + 1) to ScreenCols do                     { Allow for the width of the current screen. }
  begin
    if TFields12(Arg5).v[Value] <> 0 then
    begin
      MoveCursor(Value, OpCrtGetOpCrt10);
      Break;
    end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj7(Arg4: String; Arg6: Word; Arg5: Word);
begin
  DosUti24UpdateDosUti249(WritArea15Ptr, Arg4);
end;

{$F+}
procedure CommObjUpdateCommObj8(Arg4: Byte; var Arg5);
var
  Value: Byte;
  Temp2: TByteArray1;
begin
  Value := CursorCol;
  WritReseUpdateWritRese4(Value, OpCrtGetOpCrt10, CostArea99, Arg4);
  if (Value < 80) or (Value < 132) and (ScreenCols = 132) then        { Allow for the width of the current screen. }
  begin
    MoveCursor(Value + 1, OpCrtGetOpCrt10);
  end
  else if TFields13(Arg5).v <> 0 then
  begin
    if TFields14(Arg5).v <> 0 then
    begin
      TCommObject(Arg5).Dispatch33(10);
    end;
    TCommObject(Arg5).Dispatch4(13);
    TCommObject(Arg5).Dispatch4(10);
  end;
end;

{$F+}
procedure CommObjWriteWrite(Arg4: Byte; var Arg5);
var
  Temp2: TByteArray2;
  Value2: Byte absolute Temp2;
begin
  case Arg4 of
    13:
      begin
        MoveCursor(1, OpCrtGetOpCrt10);                               { Position the cursor in the window. }
      end;
    10, 12, 11:
      begin
        Value2 := OpCrtGetOpCrt10;
        if Value2 < 24 then
        begin
          Inc(Value2);
          MoveCursor(CursorCol, Value2);
        end
        else if TFields15(Arg5).v <> 0 then
        begin
          UpdateCommObj(TFields9(Arg5).v, TFields10(Arg5).v, 1, Ord(Shortint(GetAnceOf(Byte(Arg5))) > 0), Byte(Arg5));
        end;
      end;
    9:
      begin
        CommObjUpdateCommObj6(Byte(Arg5));
      end;
    8:
      begin
        if CursorCol > 1 then
        begin
          MoveCursor(CursorCol - 1, OpCrtGetOpCrt10);                 { Position the cursor in the window. }
          if TFields8(Arg5).v <> 0 then
          begin
            Write(' ');
            MoveCursor(CursorCol - 1, OpCrtGetOpCrt10);
          end;
        end;
      end;
    7:
      begin
        RunSoundQ5;
      end;
    5:
      begin
      end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj9(Arg4: Byte; Arg6: Word; Arg5: Word);
var
  Value: Byte;
  Temp2: Byte;
begin
  if Arg4 <> 0 then
  begin
    ClearWindow;
  end
  else
  begin
    Value := CursorCol;
    Temp2 := OpCrtGetOpCrt10;
    ClearWindow;
    MoveCursor(Value, Temp2);                                         { Position the cursor in the window. }
  end;
end;

{$F+}
procedure CommObjUpdateCommObj10(Arg4: Byte; var Arg5);
begin
  case Arg4 of
    0:
      begin
        TFields3(Arg5).v := 0;
        TFields4(Arg5).v := 0;
        TFields5(Arg5).v := 0;
        TFields6(Arg5).v := 0;
      end;
    1:
      begin
        TFields3(Arg5).v := 1;
      end;
    4:
      begin
        TFields6(Arg5).v := 1;
      end;
    5:
      begin
        TFields4(Arg5).v := 1;
      end;
    7:
      begin
        TFields5(Arg5).v := 1;
      end;
    22:
      begin
        TFields3(Arg5).v := 0;
      end;
    24:
      begin
        TFields6(Arg5).v := 0;
      end;
    25:
      begin
        TFields4(Arg5).v := 0;
      end;
    27:
      begin
        TFields5(Arg5).v := 0;
      end;
  end;
  if ErroArea8 <> 0 then
  begin
    if TFields5(Arg5).v <> 0 then
    begin
      TFields(Arg5).v := ColoSeleGetColoSele3(TFields7(Arg5).v);
    end
    else
    begin
      TFields(Arg5).v := TFields7(Arg5).v;
    end;
    if TFields6(Arg5).v <> 0 then
    begin
      TFields(Arg5).v := TFields(Arg5).v xor 4;
    end;
    if TFields3(Arg5).v <> 0 then
    begin
      TFields(Arg5).v := TFields(Arg5).v or 8;
    end;
    if TFields4(Arg5).v <> 0 then
    begin
      TFields(Arg5).v := TFields(Arg5).v or 128;
    end;
  end
  else
  begin
    if TFields5(Arg5).v <> 0 then
    begin
      TFields(Arg5).v := 112;
    end
    else
    begin
      TFields(Arg5).v := 7;
      if TFields6(Arg5).v <> 0 then
      begin
        TFields(Arg5).v := TFields(Arg5).v or 1;
      end;
    end;
    if TFields3(Arg5).v <> 0 then
    begin
      TFields(Arg5).v := TFields(Arg5).v or 8;
    end;
    if TFields4(Arg5).v <> 0 then
    begin
      TFields(Arg5).v := TFields(Arg5).v or 128;
    end;
  end;
  CostArea99 := TFields(Arg5).v;
end;

{$F+}
procedure CommObjUpdateCommObj11(Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
var
  Temp2: Word;
  Num: Word;
  Idx: Integer absolute Temp2;
  Idx2: Integer absolute Num;
  Value2: Byte absolute Temp2;
  Value3: Byte absolute Num;
begin
  Temp2 := CursorCol;
  Num := OpCrtGetOpCrt10;
  case Arg of
    0:
      begin
        Dec(Temp2, Arg2);
        if Idx < 1 then
        begin
          Temp2 := 1;
        end;
      end;
    1:
      begin
        Inc(Temp2, Arg2);
        if ScreenCols < Idx then                                      { Allow for the width of the current screen. }
        begin
          Temp2 := ScreenCols;
        end;
      end;
    2:
      begin
        Dec(Num, Arg2);
        if TFields9(Arg5).v > Idx2 then
        begin
          if Arg4 <> 0 then
          begin
            CommObjUpdateCommObj(TFields9(Arg5).v, TFields10(Arg5).v, Arg2, Ord(Shortint(GetAnceOf(Byte(Arg5))) > 0),
  Byte(Arg5));
          end;
          Num := TFields9(Arg5).v;
        end;
      end;
    3:
      begin
        Inc(Num, Arg2);
        if TFields10(Arg5).v < Idx2 then
        begin
          if Arg4 <> 0 then
          begin
            UpdateCommObj(TFields9(Arg5).v, TFields10(Arg5).v, Arg2, Ord(Shortint(GetAnceOf(Byte(Arg5))) > 0), Byte(
  Arg5));
          end;
          Num := TFields10(Arg5).v;
        end;
      end;
  end;
  MoveCursor(Value2, Value3);                                         { Position the cursor in the window. }
end;

{$F+}
procedure CommObjUpdateCommObj12(Arg2: Byte; Arg4: Byte; var Arg5);
begin
  if Arg2 < 1 then
  begin
    Arg2 := 1;
  end
  else if Arg2 > ScreenCols then
  begin
    Arg2 := ScreenCols;                                               { Allow for the width of the current screen. }
  end;
  if TFields16(Arg5).v = 1 then
  begin
    if Arg4 < TFields9(Arg5).v then
    begin
      Arg4 := TFields9(Arg5).v;
    end
    else if Arg4 > TFields10(Arg5).v then
    begin
      Arg4 := TFields10(Arg5).v;
    end;
    Inc(Arg4, Lo(TFields9(Arg5).v - 1));
    if Arg4 > TFields10(Arg5).v then
    begin
      Arg4 := TFields10(Arg5).v;
    end;
  end
  else if Arg4 < 1 then
  begin
    Arg4 := 1;
  end
  else if Arg4 > 24 then
  begin
    Arg4 := 24;
  end;
  MoveCursor(Arg2, Arg4);                                             { Position the cursor in the window. }
end;

{$F+}
procedure CommObjUpdateCommObj13(var Arg; var Arg4; var Arg5);
begin
  Byte(Arg) := CursorCol;
  Byte(Arg4) := OpCrtGetOpCrt10;
  if TFields16(Arg5).v = 1 then
  begin
    Inc(Byte(Arg4), Lo(TFields9(Arg5).v - 1));
  end;
end;

{$F+}
procedure CommObjUpdateCommObj14(Arg7: Byte; Arg3: Byte; Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
begin
  TFields(Arg5).v := Arg7;
  TFields3(Arg5).v := Arg3;
  TFields4(Arg5).v := Arg;
  TFields5(Arg5).v := Arg2;
  TFields6(Arg5).v := Arg4;
end;

{$F+}
procedure CommObjUpdateCommObj15(var Arg8; var Arg9; var Arg7; var Arg; var Arg4; var Arg5);
begin
  Byte(Arg8) := TFields(Arg5).v;
  Byte(Arg9) := TFields3(Arg5).v;
  Byte(Arg7) := TFields4(Arg5).v;
  Byte(Arg) := TFields5(Arg5).v;
  Byte(Arg4) := TFields6(Arg5).v;
end;

{$F+}
procedure CommObjUpdateCommObj16(var Arg5);
begin
  TFields12(Arg5).v[CursorCol] := 1;
end;

{$F+}
procedure CommObjUpdateCommObj17(Arg4: Byte; var Arg5);
begin
  if Arg4 <> 0 then
  begin
    CommObjUpdateCommObj4(Byte(Arg5));
  end
  else
  begin
    TFields12(Arg5).v[CursorCol] := 0;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj18(Arg2: Byte; Arg4: Byte; var Arg5);
begin
  if Arg2 < 1 then
  begin
    Arg2 := 1;
  end
  else if Arg2 > 23 then
  begin
    Arg2 := 23;
  end;
  if Arg4 < 2 then
  begin
    Arg4 := 2;
  end
  else if Arg4 > 24 then
  begin
    Arg4 := 24;
  end;
  if Arg2 >= Arg4 then
  begin
    Arg2 := Arg4 - 1;
  end;
  TFields9(Arg5).v := Arg2;
  TFields10(Arg5).v := Arg4;
  MoveCursor(1, 1);                                                   { Position the cursor in the window. }
end;

{$F+}
procedure CommObjUpdateCommObj19(Arg4: Byte; var Arg5);
var
  Value: Byte;
  Temp2: TByteArray1;
begin
  Value := OpCrtGetOpCrt10;
  if (Arg4 > 0) and (Value >= TFields9(Arg5).v) and (Value <= TFields10(Arg5).v) then
  begin
    CommObjUpdateCommObj(Value, TFields10(Arg5).v, Arg4, Ord(Shortint(GetAnceOf(Byte(Arg5))) > 0), Byte(Arg5));
    MoveCursor(1, Value);                                             { Position the cursor in the window. }
  end;
end;

{$F+}
procedure CommObjUpdateCommObj20(Arg4: Byte; var Arg5);
var
  Value: Byte;
  Temp2: TByteArray1;
begin
  Value := OpCrtGetOpCrt10;
  if (Arg4 > 0) and (Value >= TFields9(Arg5).v) and (Value <= TFields10(Arg5).v) then
  begin
    UpdateCommObj(Value, TFields10(Arg5).v, Arg4, Ord(Shortint(GetAnceOf(Byte(Arg5))) > 0), Byte(Arg5));
    MoveCursor(1, Value);                                             { Position the cursor in the window. }
  end;
end;

{$F+}
procedure CommObjUpdateCommObj21(Arg4: Byte; var Arg5);
begin
  CommObjUpdateCommObj3(CursorCol, OpCrtGetOpCrt10, Arg4, Ord(Shortint(GetAnceOf(Byte(Arg5))) > 0), Byte(Arg5));
end;

{$F+}
procedure CommObjUpdateCommObj22(Arg4: Byte; var Arg5);
begin
  CommObjUpdateCommObj2(CursorCol, OpCrtGetOpCrt10, Arg4, Ord(Shortint(GetAnceOf(Byte(Arg5))) > 0), Byte(Arg5));
end;

{$F+}
procedure CommObjUpdateCommObj23(Arg4: Byte; var Arg5);
var
  Value: Byte;
  Temp2: TByteArray1;
begin
  Value := OpCrtGetOpCrt10;
  case Arg4 of
    0:
      begin
        ColoSeleUpdateColoSele12(1, Value, ScreenCols, Value, TFields(Arg5).v, 32);
      end;
    1:
      begin
        ColoSeleUpdateColoSele12(1, Value, CursorCol, Value, TFields(Arg5).v, 32);
      end;
    2:
      begin
        ColoSeleUpdateColoSele12(CursorCol, Value, ScreenCols, Value, TFields(Arg5).v, 32);
      end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj24(Arg4: Byte; var Arg5);
var
  Value: Byte;
  Temp2: TByteArray1;
begin
  Value := OpCrtGetOpCrt10;
  case Arg4 of
    0:
      begin
        ColoSeleUpdateColoSele12(1, 1, ScreenCols, 24, TFields(Arg5).v, 32);
      end;
    1:
      begin
        if Value > 1 then
        begin
          ColoSeleUpdateColoSele12(1, 1, ScreenCols, Value - 1, TFields(Arg5).v, 32);
        end;
        TCommObject(Arg5).Dispatch19(1);
      end;
    2:
      begin
        TCommObject(Arg5).Dispatch19(2);
        if Value < 24 then
        begin
          ColoSeleUpdateColoSele12(1, Value + 1, ScreenCols, 24, TFields(Arg5).v, 32);
        end;
      end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj25(Arg4: Byte; var Arg5);
begin
  if Arg4 > 0 then
  begin
    ColoSeleUpdateColoSele12(CursorCol, OpCrtGetOpCrt10, Arg4 + CursorCol, OpCrtGetOpCrt10, TFields(Arg5).v, 32);
  end;
end;

{$F+}
procedure CommObjUpdateCommObj26(Arg4: Byte; var Arg5);
var
  Value: Byte;
  Temp2: Byte;
begin
  Value := OpCrtGetOpCrt10;
  case Arg4 of
    0:
      begin
        for Temp2 := 1 to ScreenCols do                               { Allow for the width of the current screen. }
        begin
          if GetObjeTyp6(Temp2, Value, TFields2(Arg5).v) = 0 then
          begin
            ColoSeleUpdateColoSele16(Temp2, Value, TFields(Arg5).v, ' ');
          end;
        end;
      end;
    1:
      begin
        for Temp2 := 1 to CursorCol do
        begin
          if GetObjeTyp6(Temp2, Value, TFields2(Arg5).v) = 0 then
          begin
            ColoSeleUpdateColoSele16(Temp2, Value, TFields(Arg5).v, ' ');
          end;
        end;
      end;
    2:
      begin
        for Temp2 := CursorCol to ScreenCols do                       { Allow for the width of the current screen. }
        begin
          if GetObjeTyp6(Temp2, Value, TFields2(Arg5).v) = 0 then
          begin
            ColoSeleUpdateColoSele16(Temp2, Value, TFields(Arg5).v, ' ');
          end;
        end;
      end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj27(Arg4: Byte; var Arg5);
var
  Value: Byte;
  Temp2: Byte;
  Value4: Byte;
begin
  Value := OpCrtGetOpCrt10;
  case Arg4 of
    0:
      begin
        for Temp2 := 1 to 24 do
        begin
          for Value4 := 1 to ScreenCols do                            { Allow for the width of the current screen. }
          begin
            if GetObjeTyp6(Value4, Temp2, TFields2(Arg5).v) = 0 then
            begin
              ColoSeleUpdateColoSele16(Value4, Temp2, TFields(Arg5).v, ' ');
            end;
          end;
        end;
      end;
    1:
      begin
        if Value > 1 then
        begin
          for Temp2 := 1 to Lo(Value - 1) do
          begin
            for Value4 := 1 to ScreenCols do                          { Allow for the width of the current screen. }
            begin
              if GetObjeTyp6(Value4, Temp2, TFields2(Arg5).v) = 0 then
              begin
                ColoSeleUpdateColoSele16(Value4, Temp2, TFields(Arg5).v, ' ');
              end;
            end;
          end;
        end;
        TCommObject(Arg5).Dispatch22(1);
      end;
    2:
      begin
        TCommObject(Arg5).Dispatch22(2);
        if Value < 24 then
        begin
          for Temp2 := Lo(Value + 1) to 24 do
          begin
            for Value4 := 1 to ScreenCols do                          { Allow for the width of the current screen. }
            begin
              if GetObjeTyp6(Value4, Temp2, TFields2(Arg5).v) = 0 then
              begin
                ColoSeleUpdateColoSele16(Value4, Temp2, TFields(Arg5).v, ' ');
              end;
            end;
          end;
        end;
      end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj28(Arg6: Word; Arg5: Word);
begin
end;

{$F+}
procedure CommObjUpdateCommObj29(Arg4: Word; Arg6: Word; Arg5: Word);
begin
  if Arg4 = 132 then
  begin
    DialogsUpdateSetup(1);
  end
  else
  begin
    DialogsUpdateSetup(0);
  end;
end;

{$F+}
procedure CommObjUpdateCommObj30(Arg4: Byte; Arg6: Word; Arg5: Word);
begin
  if Arg4 <> 0 then
  begin
    ColoSeleUpdateColoSele21;
  end
  else
  begin
    ColoSeleUpdateColoSele22;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj31(Arg4: Byte; var Arg5);
begin
  ColoSeleUpdateColoSele12(1, 1, ScreenCols, ScreenRows, TFields7(Arg5).v, Arg4);
end;

{$F+}
procedure CommObjUpdateCommObj32(Arg4: Word; Arg6: Word; Arg5: Word);
begin
end;

{$F+}
procedure CommObjUpdateCommObj33(var Arg5);
begin
  ClearObjeTyp6(TFields2(Arg5).v);
end;

{$F+}
function SetWrite(Arg6: Word; Arg5: Word): Byte;
var
  Value5: TByteArray257;
  Num2: Word;
  Temp3: Text absolute Value5;
begin
  SetWrite := 0;
  if CommAreaValue = 0 then
  begin
    Exit;
  end;
  Assign(Temp3, CommArea);                                            { Associate the file with its DOS name. }
  Append(Temp3);
  Num2 := IOResult;
  if Num2 <> 0 then
  begin
    Rewrite(Temp3);
    Num2 := IOResult;
  end;
  if Num2 = 0 then
  begin
    Write(Temp3, #13);                                                { Send the next part of the output. }
    SetWrite := Ord(IOResult = 0);
    Close(Temp3);
    Num2 := IOResult;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj34(var Arg5);
begin
  if TFields17(Arg5).v = 0 then
  begin
    TCommObject(Arg5).Dispatch32(1, 24, 10);
  end
  else if TFields17(Arg5).v = 1 then
  begin
    TCommObject(Arg5).Dispatch32(TFields9(Arg5).v, TFields10(Arg5).v, 10);
  end;
end;

{$F+}
procedure CommObjWriteWrite2(Arg: Byte; Arg2: Byte; Arg4: Byte; var Arg5);
var
  Temp4: Text;
  Value6: Byte;
  Value5: Byte;
  Num2: Word;
  Temp5: TStr161;
  Value7: Byte absolute Temp5;
  Temp6: TStr160 absolute Temp5;
begin
  if CommAreaValue <> 0 then
  begin
    Assign(Temp4, CommArea);                                          { Associate the file with its DOS name. }
    Append(Temp4);
    Num2 := IOResult;
    if Num2 <> 0 then
    begin
      Rewrite(Temp4);
      Num2 := IOResult;
    end;
    if Num2 = 0 then
    begin
      for Value5 := Arg to Arg2 do
      begin
        Value7 := 0;
        for Value6 := 1 to ScreenCols do                              { Allow for the width of the current screen. }
        begin
          Temp6 := Temp5+Chr(ColoSeleGetColoSele(Value6, Value5));
        end;
        Write(Temp4, StriMessGetStriMess17(Temp5)+#13+Chr(Arg4));
        Num2 := IOResult;
        if Num2 <> 0 then
        begin
          Break;
        end;
      end;
      if (Num2 = 0) and (TFields18(Arg5).v <> 0) then
      begin
        Write(Temp4, #12);                                            { Send the next part of the output. }
        Num2 := IOResult;
      end;
      Close(Temp4);
      Num2 := IOResult;
    end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj35(Arg4: Byte; var Arg5);
begin
  TCommObject(Arg5).Dispatch32(OpCrtGetOpCrt10, OpCrtGetOpCrt10, Arg4);
end;

{$F+}
procedure CommObjUpdateCommObj36(Arg4: Byte; Arg6: Word; Arg5: Word);
var
  Value: Byte;
  Temp2: TByteArray1;
begin
  if Arg4 <> 0 then
  begin
    for Value := 22 to 26 do
    begin
      WritArea123View2[Value].v := 0;
    end;
    for Value := 39 to 48 do
    begin
      WritArea123View2[Value].v := 0;
    end;
  end;
end;

{$F+}
procedure CommObjUpdateCommObj37(Arg: Byte; Arg4: String; Arg6: Word; Arg5: Word);
begin
  case Arg of
    17..21:
      begin
        WritArea123View[Arg + 5] := Copy(Arg4, 1, 20);                { Extract the required part of the string. }
      end;
    23..26, 31..34:
      begin
        WritArea123View[Arg + 16] := Copy(Arg4, 1, 20);
      end;
    28..29:
      begin
        WritArea123View[Arg + 15] := Copy(Arg4, 1, 20);
      end;
  end;
end;

end.
