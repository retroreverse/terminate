{ Object methods. }
{$G+,A+}
unit ObjeTyp7;
interface
uses TTypes, TermVars, Dos, TermCnst;
type TObjeTyp7Object=object F: array[1..24] of Byte;
  constructor InitObjeTyp7;
end; PObjeTyp7Object=^TObjeTyp7Object;
type
  PByte = ^Byte;
  TFields = record x: array[1..17] of Byte; v: Byte end;
  PFields = ^TFields;
  TFields2 = record x: array[1..23] of Byte; v: Byte end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..17] of Byte; v: TStr5 end;
  TFields4 = record x: array[1..17] of Byte; v: String end;
  TItems = array[0..64998] of Byte;
  TFields5 = record x: array[1..1] of Byte; v: TItems end;
function GetObjeTyp7(Arg: Byte; var Arg2): Byte;
function ObjeTyp7GetObjeTyp7(Arg: Byte; var Arg2): Byte;
function ObjeTyp7GetObjeTyp72(var Arg2): Byte;
implementation

{$F+}
constructor TObjeTyp7Object.InitObjeTyp7;
var
  Temp: TByteArray2;
begin
  PByte(@Self)^ := 0;
  PFields(@Self)^.v := 0;
  PFields2(@Self)^.v := 0;
end;

{$F+}
function GetObjeTyp7(Arg: Byte; var Arg2): Byte;
var
  Temp2: TByteArray3;
  Idx: Integer;
  Num: Word absolute Temp2;
  Num2: Word absolute Idx;
  Idx2: Integer absolute Temp2;
  Value: Byte absolute Temp2;
begin
  if Arg in [48..57] then
  begin
    TFields3(Arg2).v := TFields4(Arg2).v+Chr(Arg);
    TFields2(Arg2).v := Arg;
    GetObjeTyp7 := 1;
  end
  else
  begin
    if (TFields(Arg2).v > 0) or (Arg = 59) or (TFields2(Arg2).v = 59) then
    begin
      if TFields(Arg2).v > 0 then
      begin
        Val(TFields4(Arg2).v, Num, Idx);                              { Read the number and return the error position. }
        if Num2 <> 0 then
        begin
          Num := 0;
        end;
        if Idx2 < 0 then
        begin
          Num := 0;
        end
        else if Idx2 > 255 then
        begin
          Num := 255;
        end;
        TFields(Arg2).v := 0;
      end
      else
      begin
        Num := 0;
      end;
      if Byte(Arg2) < 16 then
      begin
        TFields5(Arg2).v[Byte(Arg2)] := Value;
        Inc(Byte(Arg2));
      end;
    end;
    TFields2(Arg2).v := Arg;
    GetObjeTyp7 := Ord(Arg = 59);
  end;
end;

{$F+}
function ObjeTyp7GetObjeTyp7(Arg: Byte; var Arg2): Byte;
var
  Temp: TByteArray1;
begin
  if (Arg >= 1) and (Arg <= Byte(Arg2)) then
  begin
    ObjeTyp7GetObjeTyp7 := TFields5(Arg2).v[Arg - 1];
  end
  else
  begin
    ObjeTyp7GetObjeTyp7 := 0;
  end;
end;

{$F+}
function ObjeTyp7GetObjeTyp72(var Arg2): Byte;
var
  Temp: TByteArray1;
begin
  ObjeTyp7GetObjeTyp72 := Byte(Arg2);
end;

end.
