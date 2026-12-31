{ Archive handling. }
{$G+,A+}
unit ArchHand;
interface
uses TTypes, TermVars, Dos, TermCnst;
type TArchHandObject=object F: array[1..12] of Byte;
  constructor InitArchHand;
  destructor DoneArchHand;
end; PArchHandObject=^TArchHandObject;
type
  PPointer = ^Pointer;
  TFields = record x: array[1..4] of Byte; v: Pointer end;
  PFields = ^TFields;
  PLongint = ^Longint;
  TFields2 = record x: array[1..4] of Byte; v: Longint end;
  PFields2 = ^TFields2;
  TFields3 = record x: array[1..8] of Byte; v: Byte end;
  PFields3 = ^TFields3;
  PByte = ^Byte;
  PString = ^String;
  TFields4 = record x: array[1..8] of Byte; v: Longint end;
  TFields5 = record x: array[1..8] of Byte; v: Pointer end;
procedure UpdateArchHand(Arg: String; var Arg2);
function GetArchHand(var Arg2): String;
function ArchHandGetArchHand(var Arg2): String;
implementation

{$F+}
constructor TArchHandObject.InitArchHand;
begin
  PPointer(@Self)^ := nil;
  PFields(@Self)^.v := nil;
end;

{$F+}
destructor TArchHandObject.DoneArchHand;
var
  Addr: Pointer;
  Total: Longint absolute Addr;
begin
  while PLongint(@Self)^<>0 do
  begin
    Total := PLongint(@Self)^;
    PLongint(@Self)^ := PFields2(PPointer(@Self)^)^.v;
    if Longint(@PFields3(Addr)^.v)<>PLongint(Addr)^ then
    begin
      FreeMem(PPointer(Addr)^, PByte(PPointer(Addr)^)^ + 1);          { Return the work area to the heap. }
    end;
    FreeMem(Addr, 29);
  end;
end;

{$F+}
procedure UpdateArchHand(Arg: String; var Arg2);
var
  Addr2: Pointer;
  Total2: Longint absolute Addr2;
  Value: Byte absolute Arg;
begin
  GetMem(Addr2, 29);                                                  { Allocate the work area. }
  if Value < 21 then
  begin
    PPointer(Addr2)^ := @PFields3(Addr2)^.v;
  end
  else
  begin
    GetMem(PPointer(Addr2)^, Value + 1);
  end;
  if Longint(Arg2)=0 then
  begin
    Longint(Arg2) := Total2;
    TFields2(Arg2).v := Total2;
    PString(PPointer(Pointer(Arg2))^)^ := Arg;
    PFields(Pointer(Arg2))^.v := nil;
  end
  else
  begin
    PFields2(TFields(Arg2).v)^.v := Total2;
    TFields2(Arg2).v := Total2;
    PString(PPointer(Addr2)^)^ := Arg;
    PFields(Addr2)^.v := nil;
  end;
end;

{$F+}
function GetArchHand(var Arg2): String;
begin
  TFields4(Arg2).v := Longint(Arg2);
  if TFields4(Arg2).v<>0 then
  begin
    GetArchHand := PString(PPointer(TFields5(Arg2).v)^)^;
  end
  else
  begin
    GetArchHand := #0#0#0#0#0'###LISTEMPTY###';
  end;
end;

{$F+}
function ArchHandGetArchHand(var Arg2): String;
begin
  TFields4(Arg2).v := PFields2(TFields5(Arg2).v)^.v;
  if TFields4(Arg2).v<>0 then
  begin
    ArchHandGetArchHand := PString(PPointer(TFields5(Arg2).v)^)^;
  end
  else
  begin
    ArchHandGetArchHand := #0#0#0#0#0'###LISTEMPTY###';
  end;
end;

end.
