{ String list object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit StriList;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..11] of byte);  { raw bytes of TObjectView }
      0: (DataCount: longint);  { data count }
      1: (DataView: TFields);  { data view }
    end;
    constructor InitStriList;
  end;
  TObjectView2 = object
    Fields: record case byte of  { fields }
      255: (x: array[0..11] of byte);  { raw bytes of TObjectView2 }
      0: (DataPtr: pointer);  { data ptr }
    end;
    destructor UpdateStriList2;
  end;
procedure UpdateStriList(Arg: string; var Arg2);
function GetStriList(var Arg2): string;
function StriListGetStriList(var Arg2): string;
implementation

{ Initialize the TObjectView instance. }
constructor TObjectView.InitStriList;

begin
  Fields.DataCount := 0;
  Fields.DataView.f := 0;
end;


{ Run cleanup for the TObjectView2 instance. }
destructor TObjectView2.UpdateStriList2;
var
  Addr: pointer;  { copied from Fields.DataPtr }

begin
  while Fields.DataPtr<>nil do begin
    Addr := Fields.DataPtr;
    Fields.DataPtr := PFields2(Fields.DataPtr)^.f;
    if @PFields3(Addr)^.f<>PPointer(Addr)^ then begin
      freemem(PPointer(Addr)^, PByte(PPointer(Addr)^)^+1);            { Return the work area to the heap. }
    end;
    freemem(Addr, 29);
  end;
end;


{ Allocate storage for Addr2. }
procedure UpdateStriList(Arg: string; var Arg2);
var
  Addr2: pointer;  { argument to getmem }
  ArgView: byte absolute Arg;

begin
  getmem(Addr2, 29);                                                  { Allocate the work area. }
  if ArgView<21 then begin
    PPointer(Addr2)^ := @PFields3(Addr2)^.f;
  end else begin
    getmem(PPointer(Addr2)^, ArgView+1);
  end;
  if pointer(Arg2)=nil then begin
    pointer(Arg2) := Addr2;
    TFields2(Arg2).f := Addr2;
    PString(PLongint(pointer(Arg2))^)^ := Arg;
    PFields(pointer(Arg2))^.f := 0;
  end else begin
    PFields2(TFields2(Arg2).f)^.f := Addr2;
    TFields2(Arg2).f := Addr2;
    PString(PPointer(Addr2)^)^ := Arg;
    PFields(Addr2)^.f := 0;
  end;
end;


{ Call TFields4 and compute the return value. }
function GetStriList(var Arg2): string;

begin
  TFields4(Arg2).f := pointer(Arg2);
  if TFields4(Arg2).f<>nil then begin
    GetStriList := PString(PLongint(TFields4(Arg2).f)^)^;
  end else begin
    GetStriList := #0#0#0#0#0'###LISTEMPTY###';
  end;
end;


{ Call TFields4 and compute the return value. }
function StriListGetStriList(var Arg2): string;

begin
  TFields4(Arg2).f := PFields2(TFields4(Arg2).f)^.f;
  if TFields4(Arg2).f<>nil then begin
    StriListGetStriList := PString(PLongint(TFields4(Arg2).f)^)^;
  end else begin
    StriListGetStriList := #0#0#0#0#0'###LISTEMPTY###';
  end;
end;

end.
