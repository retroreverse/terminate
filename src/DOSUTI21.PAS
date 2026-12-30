{ DOS utilities. }
{$G+,A+}
unit DosUti21;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti29;
type
  TFields = record x: array[1..2] of Byte; v: Word end;
  TFields2 = record x: array[1..4] of Byte; v: Word end;
  TFields3 = record x: array[1..10] of Byte; v: Word end;
  TFields4 = record x: array[1..6] of Byte; v: Word end;
  TFields5 = record x: array[1..8] of Byte; v: Word end;
  TFields6 = record x: array[1..2] of Byte; v: Byte end;
  TFields7 = record x: array[1..4] of Byte; v: Byte end;
procedure UpdateDosUti21(Arg: Word; Arg2: Word; Arg3: Word; var Arg4);
procedure DosUti21UpdateDosUti21(Arg5: Longint; var Arg; var Arg3; var Arg4);
function GetDosUti21(Arg4: Longint): String;
function DosUti21GetDosUti21(Arg4: String): Longint;
implementation

{$F+}
procedure UpdateDosUti21(Arg: Word; Arg2: Word; Arg3: Word; var Arg4);
var
  Total: Longint;
  Total2: Longint;
  Idx: Integer absolute Arg2;
  Idx2: Integer absolute Arg;
  Idx3: Integer absolute Arg3;
begin
  if Idx <= 2 then
  begin
    Arg := Arg - 1;
    Arg2 := Arg2 + 12;
  end;
  Arg2 := Arg2 - 3;
  Total := Idx2 div 100;
  Total2 := Idx2 mod 100;
  Total := Total * 146097 shr 2;
  Total2 := Total2 * 1461 shr 2;
  Longint(Arg4) := Longint((Idx * 153 + 2) div 5 + Idx3) + 1721119 + Total2 + Total;
end;

{$F+}
procedure DosUti21UpdateDosUti21(Arg5: Longint; var Arg; var Arg3; var Arg4);
var
  Total: Longint;
  Total2: Longint;
  Num: Word;
  Temp: Word;
  Num2: Word;
  vCi: Integer absolute Temp;
  vEi: Integer absolute Num2;
  vAi: Integer absolute Num;
begin
  Total := (Arg5 - 1721119) shl 2 - 1;
  Total2 := Total mod 146097 or 3;
  Arg5 := Total div 146097;
  Num := Word(Total2 div 1461);
  Total := (Total2 mod 1461 + 4) shr 2 * 5 - 3;
  Temp := Word(Total div 153);
  if vCi >= 10 then
  begin
    Num := Num + 1;
    Temp := Temp - 12;
  end;
  Temp := Temp + 3;
  Num2 := Word(Total mod 153);
  Num2 := (vEi + 5) div 5;
  Word(Arg) := Word(vAi + Arg5 * 100);
  Word(Arg3) := Temp;
  Word(Arg4) := Num2;
end;

{$F+}
function GetDosUti21(Arg4: Longint): String;
var
  Temp: TByteArray12;
  Dispatch3: Longint;
  Dispatch4: Longint;
  Dispatch5: Longint;
  vCw: Word absolute Temp;
  Temp2: TFields absolute Temp;
  Temp3: TFields2 absolute Temp;
  Value: Byte absolute Dispatch4;
  Temp4: TFields3 absolute Temp;
  Temp5: TFields4 absolute Temp;
  Temp6: TFields5 absolute Temp;
begin
  UnpackTime(Arg4, DateTime(Temp));                                   { Separate the DOS date and time. }
  UpdateDosUti21(vCw, Temp2.v, Temp3.v, Value);
  Dispatch5 := Dispatch4 - 2440588;
  Dispatch3 := Dispatch5 * 86400;
  Dispatch3 := Temp4.v + (Temp5.v * 3600 + Dispatch3 + Temp6.v * 60);
  GetDosUti21 := DosUti29GetDosUti29(Dispatch3);
end;

{$F+}
function DosUti21GetDosUti21(Arg4: String): Longint;
var
  Temp7: TByteArray12;
  Total3: Longint;
  Total4: Longint;
  Value2: Byte absolute Temp7;
  Temp8: TFields6 absolute Temp7;
  Temp9: TFields7 absolute Temp7;
  Temp10: TFields4 absolute Temp7;
  Temp11: TFields5 absolute Temp7;
  Temp12: TFields3 absolute Temp7;
begin
  Total3 := UppercaseDosUti29(Arg4);
  Total4 := Total3 div 86400 + 2440588;
  DosUti21UpdateDosUti21(Total4, Value2, Temp8.v, Temp9.v);
  Total3 := Total3 mod 86400;
  Temp10.v := Word(Total3 div 3600);
  Total3 := Total3 mod 3600;
  Temp11.v := Word(Total3 div 60);
  Temp12.v := Word(Total3 mod 60);
  PackTime(DateTime(Temp7), Total3);                                  { Pack the date and time for DOS. }
  DosUti21GetDosUti21 := Total3;
end;

end.
