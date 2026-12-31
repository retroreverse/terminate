{ DOS utilities. }
{$G+,A+}
unit DosUti31;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  TFields = record x: array[1..2] of Byte; v: Word end;
  TFields2 = record x: array[1..4] of Byte; v: Word end;
  TView = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word);
    2: (Filler2: array[1..4] of Byte; FieldWord3: Word) end;
function GetDosUti31(Arg: Word): Word;
function DosUti31GetDosUti31(Arg: Word): Byte;
function DosUti31GetDosUti312(Arg: Longint): Word;
function DosUti31GetDosUti313(Arg: TByteArray6): Byte;
function DosUti31GetDosUti314(Arg: TByteArray6): Word;
procedure UpdateDosUti31(Arg2: Word; var Arg);
function ReadDateDosUti31: Word;
implementation

{$F+}
function GetDosUti31(Arg: Word): Word;
var
  Idx: Integer absolute Arg;
begin
  if Idx < 100 then
  begin
    if (Idx >= 0) and (Idx < 80) then
    begin
      Arg := Arg + 2000;
    end
    else
    begin
      Arg := Arg + 1900;
    end;
  end;
  GetDosUti31 := Arg;
end;

{$F+}
function DosUti31GetDosUti31(Arg: Word): Byte;
var
  Temp: TByteArray1;
  Idx: Integer absolute Arg;
begin
  Arg := GetDosUti31(Arg);
  DosUti31GetDosUti31 := Ord((Idx mod 4 = 0) and (Idx mod 4000 <> 0) and ((Idx mod 100 <> 0) or (
Idx mod 400 = 0)));
end;

{$F+}
function DosUti31GetDosUti312(Arg: Longint): Word;
var
  Temp2: TFields absolute Arg;
  Num: Word absolute Arg;
begin
  case Temp2.v of
    1, 3, 5, 7, 8, 10, 12:
      begin
        DosUti31GetDosUti312 := 31;
      end;
    4, 6, 9, 11:
      begin
        DosUti31GetDosUti312 := 30;
      end;
    2:
      begin
        DosUti31GetDosUti312 := Shortint(DosUti31GetDosUti31(Num)) + 28;
      end;
  else
    DosUti31GetDosUti312 := 0;
  end;
end;

{$F+}
function DosUti31GetDosUti313(Arg: TByteArray6): Byte;
var
  Num: Word absolute Arg;
  Temp2: TFields absolute Arg;
  Temp3: TFields2 absolute Arg;
  Total: Longint absolute Arg;
begin
  if (Num = 0) and (Temp2.v = 0) and (Temp3.v = 0) then
  begin
    DosUti31GetDosUti313 := 1;
  end
  else
  begin
    Num := GetDosUti31(Num);
    if (Temp3.v < 1) or (Num < 1900) or (Num > 2078) then
    begin
      DosUti31GetDosUti313 := 0;
    end
    else
    begin
      case Temp2.v of
        1..12:
          begin
            DosUti31GetDosUti313 := Ord(Longint(Temp3.v)<=Integer(DosUti31GetDosUti312(Total)));
          end;
      else
        DosUti31GetDosUti313 := 0;
      end;
    end;
  end;
end;

{$F+}
function DosUti31GetDosUti314(Arg: TByteArray6): Word;
var
  Num: Word absolute Arg;
  Temp2: TFields absolute Arg;
  Temp3: TFields2 absolute Arg;
begin
  Num := GetDosUti31(Num);
  if DosUti31GetDosUti313(Arg) = 0 then
  begin
    DosUti31GetDosUti314 := 65535;
  end
  else if (Num = 1900) and (Temp2.v < 3) then
  begin
    if Temp2.v = 1 then
    begin
      DosUti31GetDosUti314 := Temp3.v - 1;
    end
    else
    begin
      DosUti31GetDosUti314 := Temp3.v + 30;
    end;
  end
  else
  begin
    if Temp2.v > 2 then
    begin
      Dec(Temp2.v, 3);
    end
    else
    begin
      Inc(Temp2.v, 9);
      Dec(Num);
    end;
    Dec(Num, 1900);
    DosUti31GetDosUti314 := Word(Temp3.v + ((Temp2.v * 153 + 2) div 5 + (Longint(Num div 100) * 146097 div
4 + Longint(Num mod 100) * 1461 div 4)) + 58);
  end;
end;

{$F+}
procedure UpdateDosUti31(Arg2: Word; var Arg);
var
  Num2: Longint;
  Num3: Longint;
begin
  with TView(Arg) do
  begin
    if Arg2 = 65535 then
    begin
      FieldWord3 := 0;
      FieldWord2 := 0;
      FieldWord := 0;
    end
    else if Arg2 <= 58 then
    begin
      FieldWord := 1900;
      if Arg2 <= 30 then
      begin
        FieldWord2 := 1;
        FieldWord3 := Arg2 + 1;
      end
      else
      begin
        FieldWord2 := 2;
        FieldWord3 := Arg2 - 30;
      end;
    end
    else
    begin
      Num2 := Longint(Arg2 - 58) * 4 - 1;
      Num3 := Num2 mod 146097 div 4 * 4 + 3;
      FieldWord := Word(Num2 div 146097 * 100 + Num3 div 1461);
      Num2 := (Num3 mod 1461 + 4) div 4 * 5 - 3;
      FieldWord2 := Word(Num2 div 153);
      FieldWord3 := Word((Num2 mod 153 + 5) div 5);
      if FieldWord2 < 10 then
      begin
        Inc(FieldWord2, 3);
      end
      else
      begin
        Dec(FieldWord2, 9);
        Inc(FieldWord);
      end;
      Inc(FieldWord, 1900);
    end;
    if FieldWord >= 1900 then
    begin
      if FieldWord >= 2000 then
      begin
        FieldWord := FieldWord - 2000;
      end
      else
      begin
        FieldWord := FieldWord - 1900;
      end;
    end;
  end;
end;

{$F+}
function ReadDateDosUti31: Word;
var
  Num2: Word;
  Num4: Word;
  Num3: Word;
  Num5: Word;
  Dispatch3: TByteArray6;
  Num6: Word absolute Dispatch3;
  Temp4: TFields absolute Dispatch3;
  Temp5: TFields2 absolute Dispatch3;
begin
  GetDate(Num2, Num4, Num3, Num5);                                    { Read the system date. }
  Num6 := Num2;
  Temp4.v := Num4;
  Temp5.v := Num3;
  ReadDateDosUti31 := DosUti31GetDosUti314(Dispatch3);
end;

end.
