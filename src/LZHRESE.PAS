{ LZH. }
{$G+,A+}
unit LzhRese;
interface
uses TTypes, TermVars, Dos, TermCnst;
type TLzhReseObject=object F: array[1..10] of Byte;
  constructor InitLzhRese;
  destructor DoneLzhRese;
end; PLzhReseObject=^TLzhReseObject;
type
  PPointer = ^Pointer;
  TFields = record x: array[1..4] of Byte; v: Pointer end;
  PFields = ^TFields;
  TFields2 = record x: array[1..8] of Byte; v: Word end;
  PFields2 = ^TFields2;
  PLongint = ^Longint;
  TFields3 = record x: array[1..35] of Byte; v: Longint end;
  PFields3 = ^TFields3;
  TFields4 = record x: array[1..4] of Byte; v: Longint end;
  TFields5 = record x: array[1..35] of Byte; v: Pointer end;
  PFields4 = ^TFields5;
  PFields5 = ^TStr30;
  TFields6 = record x: array[1..31] of Byte; v: Longint end;
  PFields6 = ^TFields6;
  PString = ^String;
function GetLzhRese(Arg: TStr30; Arg2: Longint; var Arg3): Word;
procedure UpdateLzhRese(Arg: TStr30; Arg2: Longint; var Arg3);
function LzhReseGetLzhRese(var Arg2; var Arg3): Word;
function LzhReseGetLzhRese2(Arg2: Word; var Arg3): Longint;
procedure LzhReseUpdateLzhRese(Arg: TStr30; Arg2: Longint; var Arg3);
procedure LzhReseUpdateLzhRese2(var Arg3);
implementation

{$F+}
constructor TLzhReseObject.InitLzhRese;
begin
  PPointer(@Self)^ := nil;
  PFields(@Self)^.v := nil;
  PFields2(@Self)^.v := 0;
end;

{$F+}
destructor TLzhReseObject.DoneLzhRese;
var
  Total: Longint;
begin
  while PLongint(@Self)^<>0 do
  begin
    Total := PFields3(PPointer(@Self)^)^.v;
    FreeMem(PPointer(@Self)^, 39);                                    { Return the work area to the heap. }
    PLongint(@Self)^ := Total;
  end;
end;

{$F+}
function GetLzhRese(Arg: TStr30; Arg2: Longint; var Arg3): Word;
var
  Dispatch8: TByteArray2;
  Value: Byte absolute Arg;
begin
  if LzhReseGetLzhRese(Value, Byte(Arg3)) = 0 then
  begin
    UpdateLzhRese(Arg, Arg2, Byte(Arg3));
  end
  else
  begin
    LzhReseUpdateLzhRese(Arg, Arg2, Byte(Arg3));
  end;
  GetLzhRese := LzhReseGetLzhRese(Value, Byte(Arg3));
end;

{$F+}
procedure UpdateLzhRese(Arg: TStr30; Arg2: Longint; var Arg3);
var
  Dispatch8: Pointer;
  Total2: Longint absolute Dispatch8;
begin
  GetMem(Dispatch8, 39);                                              { Allocate the work area. }
  if Longint(Arg3)=0 then
  begin
    Longint(Arg3) := Total2;
  end
  else
  begin
    PFields3(TFields(Arg3).v)^.v := Total2;
  end;
  TFields4(Arg3).v := Total2;
  PFields4(Dispatch8)^.v := nil;
  PFields5(Dispatch8)^ := Arg;
  PFields6(Dispatch8)^.v := Arg2;
end;

{$F+}
function LzhReseGetLzhRese(var Arg2; var Arg3): Word;
var
  Total: Word;
  Addr: Pointer;
  Total3: Longint absolute Addr;
begin
  Total := 1;
  Total3 := Longint(Arg3);
  if Total3<>0 then
  begin
    while (PString(Addr)^<>String(Arg2)) and (PFields3(Addr)^.v<>0) do
    begin
      Total3 := PFields3(Addr)^.v;
      Inc(Total);
    end;
    if String(Arg2)=PString(Addr)^ then
    begin
      LzhReseGetLzhRese := Total;
    end
    else
    begin
      LzhReseGetLzhRese := 0;
    end;
  end
  else
  begin
    LzhReseGetLzhRese := 0;
  end;
end;

{$F+}
function LzhReseGetLzhRese2(Arg2: Word; var Arg3): Longint;
var
  Addr: Pointer;
  Num: Word;
  Total3: Longint absolute Addr;
begin
  Num := 1;
  Total3 := Longint(Arg3);
  while (Num <> Arg2) and (PFields3(Addr)^.v<>0) do
  begin
    Total3 := PFields3(Addr)^.v;
    Inc(Num);
  end;
  if Num <> Arg2 then
  begin
    LzhReseGetLzhRese2 := -1;
  end
  else
  begin
    LzhReseGetLzhRese2 := PFields6(Addr)^.v;
  end;
end;

{$F+}
procedure LzhReseUpdateLzhRese(Arg: TStr30; Arg2: Longint; var Arg3);
var
  Dispatch8: Pointer;
  Total2: Longint absolute Dispatch8;
begin
  Total2 := Longint(Arg3);
  while (PString(Dispatch8)^<>Arg) and (PFields3(Dispatch8)^.v<>0) do
  begin
    Total2 := PFields3(Dispatch8)^.v;
  end;
  if (PString(Dispatch8)^=Arg) and (PFields6(Dispatch8)^.v=-1) then
  begin
    PFields6(Dispatch8)^.v := Arg2;
  end;
end;

{$F+}
procedure LzhReseUpdateLzhRese2(var Arg3);
var
  Total: Longint;
  Temp: TByteArray1;
  Addr2: Pointer absolute Total;
begin
  WriteLn;
  Total := Longint(Arg3);
  while Total<>0 do
  begin
    Write(PString(Addr2)^, ', ');                                     { Send the next part of the output. }
    Total := PFields3(Addr2)^.v;
  end;
  WriteLn;
end;

end.
