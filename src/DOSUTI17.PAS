{ DOS utilities. }
{$G+,A+}
unit DosUti17;
interface
uses TTypes, TermVars, Dos, TermCnst, StriMess;
type
  TItems = array[0..64999] of Byte;
  TFields = record x: array[1..1] of Byte; v: Byte end;
function GetDosUti17(Arg: String): String;
function DosUti17GetDosUti17(Arg2: String; Arg: Byte): String;
function DosUti17GetDosUti172(Arg3: String; Arg2: Word; Arg: Byte): Byte;
function DosUti17GetDosUti173(Arg2: String; Arg: Byte): Byte;
function DosUti17GetDosUti174(Arg: String): String;
function DosUti17GetDosUti175(Arg2: String; Arg: Word): Byte;
implementation

{$F+}
function GetDosUti17(Arg: String): String;
var
  Value: Byte;
  Value2: Byte;
  Temp: TItems absolute Arg;
  Value3: Byte absolute Arg;
begin
  Delete(Arg, 1, Pos('(', Arg));                                      { Remove characters from the string. }
  Value := 1;
  Value2 := 1;
  repeat
    if Temp[Value] = 40 then
    begin
      Inc(Value2);
    end
    else if Temp[Value] = 41 then
    begin
      Dec(Value2);
    end;
    Inc(Value);
  until (Value >= Value3) or (Value2 = 0);
  GetDosUti17 := Copy(Arg, 1, Value - 1);                             { Extract the required part of the string. }
end;

{$F+}
function DosUti17GetDosUti17(Arg2: String; Arg: Byte): String;
var
  Value: Byte;
  Value2: Byte;
  Value4: Byte;
  Temp2: TByteArray257;
  Value5: Byte absolute Temp2;
  TextBuf: String absolute Temp2;
  Value6: Byte absolute Arg2;
  Temp3: TItems absolute Arg2;
begin
  Value4 := 0;
  Inc(Arg);
  DosUti17GetDosUti17 := '';
  if Value6 <> 0 then
  begin
    Arg2 := ' '+Arg2;
    Value := 1;
    Value2 := 0;
    Value5 := 0;
    while (Value <= Value6) and (Arg > 0) do
    begin
      if Temp3[Value] = 40 then
      begin
        Inc(Value4);
      end
      else if Temp3[Value] = 41 then
      begin
        Dec(Value4);
      end
      else
      begin
        if Temp3[Value] = 34 then
        begin
          Value2 := (Value2 + 1) mod 2;
        end;
        if (Temp3[Value] = 32) and (Value2 = 0) and (Value4 = 0) then
        begin
          Dec(Arg);
        end;
      end;
      if Arg = 1 then
      begin
        TextBuf := TextBuf+Chr(Temp3[Value]);
      end;
      Inc(Value);
    end;
    DosUti17GetDosUti17 := StriMessGetStriMess16(TextBuf);
  end;
end;

{$F+}
function DosUti17GetDosUti172(Arg3: String; Arg2: Word; Arg: Byte): Byte;
var
  Num: Word;
  Num2: Word;
  Num3: Integer;
  Num4: Word;
  Num5: Word absolute Num3;
  Idx: Integer absolute Num;
  Idx2: Integer absolute Num2;
  Value7: Byte absolute Arg3;
  Temp4: TItems absolute Arg3;
begin
  DosUti17GetDosUti172 := 0;
  if (Arg2 = 0) and (Value7 = 0) or (Arg2 = 65281) then
  begin
    DosUti17GetDosUti172 := 1;
  end
  else if Value7 <> 0 then
  begin
    Num := 1;
    Num2 := 0;
    Num5 := 1;
    Num4 := 0;
    while Value7 >= Idx do
    begin
      if Temp4[Num] = 40 then
      begin
        Inc(Num4);
      end;
      if Temp4[Num] = 41 then
      begin
        Dec(Num4);
      end;
      if Temp4[Num] = 34 then
      begin
        Num2 := (Idx2 + 1) mod 2;
      end;
      if (Num2 = 0) and (Num4 = 0) and (Temp4[Num] = Arg) then
      begin
        Inc(Num5);
      end;
      Inc(Num);
    end;
    if (Num5 = Arg2) or (Arg2 = 65535) and (Num3 >= 1) or (Arg2 = 65534) and (Num3 >= 2) or (Arg2 = 65533) and (Num3 >= 3)
or (Arg2 = 65532) and (Num3 >= 4) then
    begin
      DosUti17GetDosUti172 := 1;
    end;
  end;
end;

{$F+}
function DosUti17GetDosUti173(Arg2: String; Arg: Byte): Byte;
var
  Num: Word;
  Num2: Word;
  Num3: Word;
  Num4: Word;
  Idx: Integer absolute Num;
  Idx2: Integer absolute Num2;
  Value8: Byte absolute Num3;
  Value6: Byte absolute Arg2;
  Temp3: TItems absolute Arg2;
begin
  DosUti17GetDosUti173 := 0;
  if Value6 <> 0 then
  begin
    Num := 1;
    Num2 := 0;
    Num3 := 1;
    Num4 := 0;
    while Value6 >= Idx do
    begin
      if Temp3[Num] = 40 then
      begin
        Inc(Num4);
      end;
      if Temp3[Num] = 41 then
      begin
        Dec(Num4);
      end;
      if Temp3[Num] = 34 then
      begin
        Num2 := (Idx2 + 1) mod 2;
      end;
      if (Num2 = 0) and (Num4 = 0) and (Temp3[Num] = Arg) then
      begin
        Inc(Num3);
      end;
      Inc(Num);
    end;
    DosUti17GetDosUti173 := Value8;
  end;
end;

{$F+}
function DosUti17GetDosUti174(Arg: String): String;
var
  Num: TByteArray4;
  Value3: Byte absolute Arg;
  Temp5: TFields absolute Arg;
  Temp: TItems absolute Arg;
begin
  DosUti17GetDosUti174 := Arg;
  if Value3 = 0 then
  begin
    Exit;
  end;
  if Temp5.v = 34 then
  begin
    Delete(Arg, 1, 1);                                                { Remove characters from the string. }
  end;
  if Temp[Value3] = 34 then
  begin
    Delete(Arg, Value3, 1);
  end;
  DosUti17GetDosUti174 := Arg;
end;

{$F+}
function DosUti17GetDosUti175(Arg2: String; Arg: Word): Byte;
var
  Num: Word;
  Value6: Byte absolute Arg2;
  Value3: Byte absolute Arg;
  Temp3: TItems absolute Arg2;
begin
  Num := 0;
  while Value3 <= Value6 do
  begin
    if Temp3[Value3] = 40 then
    begin
      Inc(Num);
    end;
    if Temp3[Value3] = 41 then
    begin
      Dec(Num);
      if Num = 0 then
      begin
        Break;
      end;
    end;
    Inc(Value3);
  end;
  if Num = 0 then
  begin
    DosUti17GetDosUti175 := Value3;
  end
  else
  begin
    DosUti17GetDosUti175 := 0;
  end;
end;

end.
