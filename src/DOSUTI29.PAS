{ DOS utilities. }
{$G+,A+}
unit DosUti29;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  TFields = record x: array[1..3] of Byte; v: Byte end;
  TFields2 = record x: array[1..2] of Byte; v: Byte end;
  TFields3 = record x: array[1..1] of Byte; v: Byte end;
  TItems = array[0..64999] of Byte;
function GetDosUti29(Arg: Byte): Byte;
function DosUti29GetDosUti29(Arg: Longint): String;
function DosUti29GetDosUti292(Arg: Word): String;
function DosUti29GetDosUti293(Arg: Byte): String;
function UppercaseDosUti29(Arg: String): Longint;
function DosUti29GetDosUti294(Arg2: Longint; Arg: Byte): String;
function DosUti29GetDosUti295(Arg: String): Longint;
implementation

{$F+}
function GetDosUti29(Arg: Byte): Byte;
var
  Temp: TByteArray1;
begin
  if Arg < 10 then
  begin
    GetDosUti29 := Lo(Arg + 48);
  end
  else
  begin
    GetDosUti29 := Lo(Arg + 55);
  end;
end;

{$F+}
function DosUti29GetDosUti29(Arg: Longint): String;
var
  Temp2: TFields absolute Arg;
  Temp3: TFields2 absolute Arg;
  Temp4: TFields3 absolute Arg;
  Value: Byte absolute Arg;
begin
  DosUti29GetDosUti29 := Chr(GetDosUti29(Temp2.v shr 4))+Chr(GetDosUti29(Temp2.v and 15))+Chr(GetDosUti29(
Temp3.v shr 4))+Chr(GetDosUti29(Temp3.v and 15))+Chr(GetDosUti29(Temp4.v shr 4))+Chr(
GetDosUti29(Temp4.v and 15))+Chr(GetDosUti29(Value shr 4))+Chr(GetDosUti29(Value and 15));
end;

{$F+}
function DosUti29GetDosUti292(Arg: Word): String;
var
  Temp4: TFields3 absolute Arg;
  Value: Byte absolute Arg;
begin
  DosUti29GetDosUti292 := Chr(GetDosUti29(Temp4.v shr 4))+Chr(GetDosUti29(Temp4.v and 15))+Chr(GetDosUti29(
Value shr 4))+Chr(GetDosUti29(Value and 15));
end;

{$F+}
function DosUti29GetDosUti293(Arg: Byte): String;
begin
  DosUti29GetDosUti293 := Chr(GetDosUti29(Arg shr 4))+Chr(GetDosUti29(Arg and 15));
end;

{$F+}
function UppercaseDosUti29(Arg: String): Longint;
var
  Total: Longint;
  Total2: Longint;
  Total3: Longint;
  Value2: Byte;
  Temp5: TByteArray1;
  Addr: Pointer absolute Total2;
  Num: Word absolute Total;
  Value: Byte absolute Arg;
  Temp6: TItems absolute Arg;
begin
  Value2 := 0;
  Addr := nil;
  Total3 := 1;
  for Total := Value downto 1 do
  begin
    if Temp6[Num] in [48..57] then
    begin
      Total2 := (Temp6[Num] - 48) * Total3 + Total2;
    end
    else if Byte(UpCase(Char(Temp6[Num]))) in [65..70] then
    begin
      { Convert the character to upper case. }
      Total2 := (Byte(UpCase(Char(Temp6[Num]))) - 55) * Total3 + Total2;
    end
    else
    begin
      Value2 := 1;
    end;
    Total3 := Total3 shl 4;
  end;
  if Value2 <> 0 then
  begin
    UppercaseDosUti29 := 0;
  end
  else
  begin
    UppercaseDosUti29 := Total2;
  end;
end;

{$F+}
function DosUti29GetDosUti294(Arg2: Longint; Arg: Byte): String;
var
  Value3: Byte;
  Temp7: TByteArray5;
  Dispatch9: TStr33;
  Total4: Longint absolute Temp7;
  Value4: Byte absolute Dispatch9;
  Temp8: TStr32 absolute Dispatch9;
begin
  Total4 := 1;
  Value4 := 0;
  for Value3 := 1 to Arg do
  begin
    if Arg2 and Total4>0 then
    begin
      Temp8 := '1'+Dispatch9;
    end
    else
    begin
      Temp8 := '0'+Dispatch9;
    end;
    Total4 := Total4 shl 1;
  end;
  DosUti29GetDosUti294 := Dispatch9;
end;

{$F+}
function DosUti29GetDosUti295(Arg: String): Longint;
var
  Value5: Byte;
  Temp9: TByteArray5;
  Total5: Longint;
  Total6: Longint absolute Temp9;
  Addr2: Pointer absolute Total5;
  Value: Byte absolute Arg;
  Temp6: TItems absolute Arg;
begin
  Total6 := 1;
  Addr2 := nil;
  for Value5 := Value downto 1 do
  begin
    if Temp6[Value5] <> 48 then
    begin
      Total5 := Total5 + Total6;
    end;
    Total6 := Total6 shl 1;
  end;
  DosUti29GetDosUti295 := Total5;
end;

end.
