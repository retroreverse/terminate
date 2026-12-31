{ Archive handling. }
{$G+,A+}
unit ArchHan2;
interface
uses TTypes, TermVars, Dos, TermCnst;
type TArchHan2Object=object F: array[1..8] of Byte;
  constructor InitArchHan2;
  destructor DoneArchHan2;
end; PArchHan2Object=^TArchHan2Object;
type
  PPointer = ^Pointer;
  TFields = record x: array[1..4] of Byte; v: Pointer end;
  PFields = ^TFields;
  PLongint = ^Longint;
  TFields2 = record x: array[1..4] of Byte; v: Longint end;
  PFields2 = ^TFields2;
  PByte = ^Byte;
  PString = ^String;
procedure UpdateArchHan2(Arg: String; var Arg2);
function GetArchHan2(var Arg2): String;
function ArchHan2GetArchHan2(var Arg2): String;
implementation

{$F+}
constructor TArchHan2Object.InitArchHan2;
begin
  PPointer(@Self)^ := nil;
  PFields(@Self)^.v := nil;
end;

{$F+}
destructor TArchHan2Object.DoneArchHan2;
var
  Total: Pointer;
  Total2: Longint absolute Total;
begin
  while PLongint(@Self)^<>0 do
  begin
    Total2 := PLongint(@Self)^;
    PLongint(@Self)^ := PFields2(PPointer(@Self)^)^.v;
    FreeMem(PPointer(Total)^, PByte(PPointer(Total)^)^ + 1);          { Return the work area to the heap. }
    FreeMem(Total, 8);
  end;
end;

{$F+}
procedure UpdateArchHan2(Arg: String; var Arg2);
var
  Addr: Pointer;
  Total3: Longint absolute Addr;
  Value: Byte absolute Arg;
begin
  GetMem(Addr, 8);                                                    { Allocate the work area. }
  GetMem(PPointer(Addr)^, Value + 1);
  if Longint(Arg2)=0 then
  begin
    Longint(Arg2) := Total3;
  end
  else
  begin
    PFields2(TFields(Arg2).v)^.v := Total3;
  end;
  TFields2(Arg2).v := Total3;
  PString(PPointer(Addr)^)^ := Arg;
  PFields(Addr)^.v := nil;
end;

{$F+}
function GetArchHan2(var Arg2): String;
var
  Total: Longint;
begin
  if Longint(Arg2)<>0 then
  begin
    GetArchHan2 := PString(PPointer(Pointer(Arg2))^)^;
    Total := PFields2(Pointer(Arg2))^.v;
    { Return the work area to the heap. }
    FreeMem(PPointer(Pointer(Arg2))^, PByte(PPointer(Pointer(Arg2))^)^ + 1);
    FreeMem(Pointer(Arg2), 8);
    Longint(Arg2) := Total;
  end
  else
  begin
    GetArchHan2 := #0#0#0#0#0'###QUEUEEMPTY###';
  end;
end;

{$F+}
function ArchHan2GetArchHan2(var Arg2): String;
begin
  if Longint(Arg2)<>0 then
  begin
    ArchHan2GetArchHan2 := PString(PPointer(Pointer(Arg2))^)^;
  end
  else
  begin
    ArchHan2GetArchHan2 := #0#0#0#0#0'###QUEUEEMPTY###';
  end;
end;

end.
