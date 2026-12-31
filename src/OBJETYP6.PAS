{ Object methods. }
{$G+,A+}
unit ObjeTyp6;
interface
uses TTypes, TermVars, Dos, TermCnst;
type TObjeTyp6Object=object F: array[1..1020] of Byte;
  constructor InitObjeTyp6;
end; PObjeTyp6Object=^TObjeTyp6Object;
type
  PByte = ^Byte;
  TItems = array[0..16] of Byte;
  TItems2 = array[2..3823] of TItems;
  TFields = record x: array[1..16] of Byte; v: TItems2 end;
  TItems3 = array[1..3823] of TByteArray17;
  TItem = record v: Byte; x: array[1..16] of Byte end;
  TItems4 = array[1..3823] of TItem;
procedure ClearObjeTyp6(var Arg);
procedure UpdateObjeTyp6(Arg2: Byte; Arg3: Byte; Arg4: Byte; var Arg);
function GetObjeTyp6(Arg3: Byte; Arg4: Byte; var Arg): Byte;
procedure ObjeTyp6ClearObjeTyp6(Arg5: Byte; Arg2: Byte; Arg3: Byte; Arg4: Byte; var Arg);
procedure ObjeTyp6UpdateObjeTyp6(Arg5: Byte; Arg2: Byte; Arg3: Byte; Arg4: Byte; var Arg);
implementation

{$F+}
constructor TObjeTyp6Object.InitObjeTyp6;
begin
  ClearObjeTyp6(PByte(@Self)^);
end;

{$F+}
procedure ClearObjeTyp6(var Arg);
begin
  FillChar(Byte(Arg), 1020, 0);                                       { Initialise the work area. }
end;

{$F+}
procedure UpdateObjeTyp6(Arg2: Byte; Arg3: Byte; Arg4: Byte; var Arg);
var
  Value: Byte;
  Value2: Byte;
begin
  if (Arg2 < 1) or (Arg2 > 136) or (Arg3 < 1) or (Arg3 > 60) then
  begin
    Exit;
  end;
  Dec(Arg2);
  Value := Arg2 shr 3;
  Value2 := 1 shl (Arg2 - Value shl 3);
  Inc(Value);
  if Arg4 <> 0 then
  begin
    TFields(Arg).v[Arg3][Value] := TFields(Arg).v[Arg3][Value] or Value2;
  end
  else
  begin
    TFields(Arg).v[Arg3][Value] := TFields(Arg).v[Arg3][Value] and not Value2;
  end;
end;

{$F+}
function GetObjeTyp6(Arg3: Byte; Arg4: Byte; var Arg): Byte;
var
  Value2: Byte;
  Value3: Byte;
  Temp: TByteArray1;
begin
  GetObjeTyp6 := 0;
  if (Arg3 < 1) or (Arg3 > 136) or (Arg4 < 1) or (Arg4 > 60) then
  begin
    Exit;
  end;
  Dec(Arg3);
  Value2 := Arg3 shr 3;
  Value3 := Arg3 - Value2 shl 3;
  Value3 := 1 shl Value3;
  GetObjeTyp6 := TFields(Arg).v[Arg4][Value2 + 1] and Value3;
end;

{$F+}
procedure ObjeTyp6ClearObjeTyp6(Arg5: Byte; Arg2: Byte; Arg3: Byte; Arg4: Byte; var Arg);
var
  Value: Byte;
begin
  if (Arg5 < 1) or (Arg5 > Arg2) or (Arg2 < 1) or (Arg2 > 60) then
  begin
    Exit;
  end;
  if Arg3 + Arg5 > Arg2 then
  begin
    Arg3 := Arg2 - Arg5;
  end;
  case Arg4 of
    1:
      begin
        for Value := Arg5 to Lo(Arg2 - Arg3) do
        begin
          TItems3(Arg)[Value] := TItems3(Arg)[Value + Arg3];
        end;
        FillChar(TItems4(Arg)[Arg2 - Arg3 + 1].v, Arg3 * 17, 0);      { Initialise the work area. }
      end;
    2:
      begin
        for Value := Arg2 downto Lo(Arg5 + Arg3) do
        begin
          TItems3(Arg)[Value] := TItems3(Arg)[Value - Arg3];
        end;
        FillChar(TItems4(Arg)[Arg5].v, Arg3 * 17, 0);
      end;
  end;
end;

{$F+}
procedure ObjeTyp6UpdateObjeTyp6(Arg5: Byte; Arg2: Byte; Arg3: Byte; Arg4: Byte; var Arg);
var
  Value: Byte;
begin
  if (Arg5 < 1) or (Arg5 > 136) or (Arg2 < 1) or (Arg2 > 60) then
  begin
    Exit;
  end;
  if Arg3 + Arg5 > 136 then
  begin
    Arg3 := 136 - Arg5;
  end;
  case Arg4 of
    3:
      begin
        for Value := Arg5 to 136 do
        begin
          UpdateObjeTyp6(Value, Arg2, GetObjeTyp6(Value + Arg3, Arg2, Byte(Arg)), Byte(Arg));
        end;
        for Value := Lo(136 - Arg3 + 1) to 136 do
        begin
          UpdateObjeTyp6(Value, Arg2, 0, Byte(Arg));
        end;
      end;
    4:
      begin
        for Value := 136 downto Lo(Arg5 + Arg3) do
        begin
          UpdateObjeTyp6(Value, Arg2, GetObjeTyp6(Value - Arg3, Arg2, Byte(Arg)), Byte(Arg));
        end;
        for Value := Arg5 to Lo(Arg5 + Arg3 - 1) do
        begin
          UpdateObjeTyp6(Value, Arg2, 0, Byte(Arg));
        end;
      end;
  end;
end;

end.
