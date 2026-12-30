{ Script queue object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ScriQueu;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of
      255: (x: array[0..7] of byte);
      0: (DataCount: longint);
      1: (DataView: TFields);
    end;
    constructor InitScriQueu;
  end;
  TObjectView2 = object
    Fields: record case byte of
      255: (x: array[0..7] of byte);
      0: (DataPtr: pointer);
    end;
    destructor UpdateScriQueu2;
  end;
procedure UpdateScriQueu(Arg: string; var Arg2);
function GetScriQueu(var Arg2): string;
function ScriQueuGetScriQueu(var Arg2): string;
implementation

constructor TObjectView.InitScriQueu;

begin
  Fields.DataCount := 0;
  Fields.DataView.f := 0;
end;


destructor TObjectView2.UpdateScriQueu2;
var
  Addr: pointer;

begin
  while Fields.DataPtr<>nil do begin
    Addr := Fields.DataPtr;
    Fields.DataPtr := PFields2(Fields.DataPtr)^.f;
    freemem(PPointer(Addr)^, PByte(PPointer(Addr)^)^+1);              { Return the work area to the heap. }
    freemem(Addr, 8);
  end;
end;


procedure UpdateScriQueu(Arg: string; var Arg2);
var
  Addr2: pointer;
  ArgView: byte absolute Arg;

begin
  getmem(Addr2, 8);                                                   { Allocate the work area. }
  getmem(PPointer(Addr2)^, ArgView+1);
  if pointer(Arg2)=nil then begin
    pointer(Arg2) := Addr2;
  end else begin
    PFields2(TFields2(Arg2).f)^.f := Addr2;
  end;
  TFields2(Arg2).f := Addr2;
  PString(PPointer(Addr2)^)^ := Arg;
  PFields(Addr2)^.f := 0;
end;


function GetScriQueu(var Arg2): string;
var
  Addr: pointer;

begin
  if pointer(Arg2)<>nil then begin
    GetScriQueu := PString(PPointer(pointer(Arg2))^)^;
    Addr := PFields2(pointer(Arg2))^.f;
    { Return the work area to the heap. }
    freemem(PPointer(pointer(Arg2))^, PByte(PPointer(pointer(Arg2))^)^+1);
    freemem(pointer(Arg2), 8);
    pointer(Arg2) := Addr;
  end else begin
    GetScriQueu := #0#0#0#0#0'###QUEUEEMPTY###';
  end;
end;


function ScriQueuGetScriQueu(var Arg2): string;

begin
  if pointer(Arg2)<>nil then begin
    ScriQueuGetScriQueu := PString(PLongint(pointer(Arg2))^)^;
  end else begin
    ScriQueuGetScriQueu := #0#0#0#0#0'###QUEUEEMPTY###';
  end;
end;

end.
