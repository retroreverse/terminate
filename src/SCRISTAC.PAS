{ Script stack object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriStac;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..3] of byte);  { raw bytes of TObjectView }
      0: (DataCount: longint);  { data count }
    end;
    constructor InitScriStac;
  end;
  TObjectView2 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..3] of byte);  { raw bytes of TObjectView2 }
      0: (DataPtr: pointer);  { data ptr }
    end;
    destructor UpdateScriStac2;
  end;
procedure UpdateScriStac(Arg: string; var Arg2);
function GetScriStac(var Arg2): string;
function ScriStacGetScriStac(var Arg2): string;
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitScriStac;

begin
  Fields.DataCount := 0;
end;


{ Run cleanup for the TObjectView2 instance. }
destructor TObjectView2.UpdateScriStac2;
var
  Addr: pointer;  { copied from Fields.DataPtr }

begin
  while Fields.DataPtr<>nil do begin
    Addr := Fields.DataPtr;
    Fields.DataPtr := PFields(Fields.DataPtr)^.f;
    freemem(PPointer(Addr)^, PByte(PPointer(Addr)^)^+1);              { Return the work area to the heap. }
    freemem(Addr, 8);
  end;
end;


{ Allocate storage for Addr2. }
procedure UpdateScriStac(Arg: string; var Arg2);
var
  Addr2: pointer;  { argument to getmem }
  ArgView: byte absolute Arg;

begin
  getmem(Addr2, 8);                                                   { Allocate the work area. }
  getmem(PPointer(Addr2)^, ArgView+1);
  PFields(Addr2)^.f := pointer(Arg2);
  PString(PPointer(Addr2)^)^ := Arg;
  pointer(Arg2) := Addr2;
end;


{ Call freemem and compute the return value. }
function GetScriStac(var Arg2): string;
var
  Addr: pointer;  { PFields result }

begin
  if pointer(Arg2)<>nil then begin
    GetScriStac := PString(PPointer(pointer(Arg2))^)^;
    Addr := PFields(pointer(Arg2))^.f;
    { Return the work area to the heap. }
    freemem(PPointer(pointer(Arg2))^, PByte(PPointer(pointer(Arg2))^)^+1);
    freemem(pointer(Arg2), 8);
    pointer(Arg2) := Addr;
  end else begin
    GetScriStac := #0#0#0#0#0'###STACKEMPTY###';
  end;
end;


{ Compute the result using pointer. }
function ScriStacGetScriStac(var Arg2): string;

begin
  if pointer(Arg2)<>nil then begin
    ScriStacGetScriStac := PString(PLongint(pointer(Arg2))^)^;
  end else begin
    ScriStacGetScriStac := #0#0#0#0#0'###STACKEMPTY###';
  end;
end;

end.
