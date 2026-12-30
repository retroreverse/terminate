{ Object methods. }
{$G+,A+}
unit ObjeTyp5;
interface
uses TTypes, TermVars, Dos, TermCnst;
type TObjeTyp5Object=object F: array[1..4] of Byte;
  constructor InitObjeTyp5;
  destructor DoneObjeTyp5;
end; PObjeTyp5Object=^TObjeTyp5Object;
type
  PPointer = ^Pointer;
  PLongint = ^Longint;
  TFields = record x: array[1..4] of Byte; v: Longint end;
  PFields = ^TFields;
  PByte = ^Byte;
  PString = ^String;
procedure UpdateObjeTyp5(Arg: String; var Arg2);
function GetObjeTyp5(var Arg2): String;
function ObjeTyp5GetObjeTyp5(var Arg2): String;
implementation

{$F+}
constructor TObjeTyp5Object.InitObjeTyp5;
begin
  PPointer(@Self)^ := nil;
end;

{$F+}
destructor TObjeTyp5Object.DoneObjeTyp5;
var
  Total: Pointer;
  Total2: Longint absolute Total;
begin
  while PLongint(@Self)^<>0 do
  begin
    Total2 := PLongint(@Self)^;
    PLongint(@Self)^ := PFields(PPointer(@Self)^)^.v;
    FreeMem(PPointer(Total)^, PByte(PPointer(Total)^)^ + 1);          { Return the work area to the heap. }
    FreeMem(Total, 8);
  end;
end;

{$F+}
procedure UpdateObjeTyp5(Arg: String; var Arg2);
var
  Addr: Pointer;
  Total3: Longint absolute Addr;
  Value: Byte absolute Arg;
begin
  GetMem(Addr, 8);                                                    { Allocate the work area. }
  GetMem(PPointer(Addr)^, Value + 1);
  PFields(Addr)^.v := Longint(Arg2);
  PString(PPointer(Addr)^)^ := Arg;
  Longint(Arg2) := Total3;
end;

{$F+}
function GetObjeTyp5(var Arg2): String;
var
  Total: Longint;
begin
  if Longint(Arg2)<>0 then
  begin
    GetObjeTyp5 := PString(PPointer(Pointer(Arg2))^)^;
    Total := PFields(Pointer(Arg2))^.v;
    { Return the work area to the heap. }
    FreeMem(PPointer(Pointer(Arg2))^, PByte(PPointer(Pointer(Arg2))^)^ + 1);
    FreeMem(Pointer(Arg2), 8);
    Longint(Arg2) := Total;
  end
  else
  begin
    GetObjeTyp5 := #0#0#0#0#0'###STACKEMPTY###';
  end;
end;

{$F+}
function ObjeTyp5GetObjeTyp5(var Arg2): String;
begin
  if Longint(Arg2)<>0 then
  begin
    ObjeTyp5GetObjeTyp5 := PString(PPointer(Pointer(Arg2))^)^;
  end
  else
  begin
    ObjeTyp5GetObjeTyp5 := #0#0#0#0#0'###STACKEMPTY###';
  end;
end;

end.
