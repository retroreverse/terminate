{ List base object. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ListBase;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of
      255: (x: array[0..9] of byte);
      0: (DataCount: longint);
      1: (DataView: TFields);
      2: (DataView2: TFields2);
    end;
    constructor InitListBase;
  end;
  TObjectView2 = object
    Fields: record case byte of
      255: (x: array[0..9] of byte);
      0: (DataPtr: pointer);
    end;
    destructor UpdateListBase2;
  end;
function GetListBase(Arg: TStr30; Arg2: longint; var Arg3): word;
procedure UpdateListBase(Arg: TStr30; Arg2: longint; var Arg3);
function ListBaseGetListBase(var Arg2; var Arg3): word;
function ListBaseGetListBase2(Arg2: word; var Arg3): longint;
procedure ListBaseUpdateListBase(Arg: TStr30; Arg2: longint; var Arg3);
procedure ListBaseUpdateListBase2(var Arg3);
implementation

constructor TObjectView.InitListBase;

begin
  Fields.DataCount := 0;
  Fields.DataView.f := 0;
  Fields.DataView2.f := 0;
end;


destructor TObjectView2.UpdateListBase2;
var
  Addr: pointer;

begin
  while Fields.DataPtr<>nil do begin
    Addr := PFields3(Fields.DataPtr)^.f;
    freemem(Fields.DataPtr, 39);                                      { Return the work area to the heap. }
    Fields.DataPtr := Addr;
  end;
end;


function GetListBase(Arg: TStr30; Arg2: longint; var Arg3): word;
var
  Addr2: TByteArray2;

begin
  if ListBaseGetListBase(Arg, byte(Arg3))=0 then begin
    UpdateListBase(Arg, Arg2, byte(Arg3));
  end else begin
    ListBaseUpdateListBase(Arg, Arg2, byte(Arg3));
  end;
  GetListBase := ListBaseGetListBase(Arg, byte(Arg3));
end;


procedure UpdateListBase(Arg: TStr30; Arg2: longint; var Arg3);
var
  Addr2: pointer;

begin
  getmem(Addr2, 39);                                                  { Allocate the work area. }
  if pointer(Arg3)=nil then begin
    pointer(Arg3) := Addr2;
  end else begin
    PFields3(TFields4(Arg3).f)^.f := Addr2;
  end;
  TFields4(Arg3).f := Addr2;
  PFields5(Addr2)^.f := 0;
  PStr30(Addr2)^ := Arg;
  PFields6(Addr2)^.f := Arg2;
end;


function ListBaseGetListBase(var Arg2; var Arg3): word;
var
  Addr: word;
  Addr3: pointer;

begin
  Addr := 1;
  Addr3 := pointer(Arg3);
  if Addr3<>nil then begin
    while (PString(Addr3)^<>string(Arg2)) and (PFields3(Addr3)^.f<>nil) do begin
      Addr3 := PFields3(Addr3)^.f;
      inc(Addr);
    end;
    if string(Arg2)=PString(Addr3)^ then begin
      ListBaseGetListBase := Addr;
    end else begin
      ListBaseGetListBase := 0;
    end;
  end else begin
    ListBaseGetListBase := 0;
  end;
end;


function ListBaseGetListBase2(Arg2: word; var Arg3): longint;
var
  Addr3: pointer;
  Num: word;

begin
  Num := 1;
  Addr3 := pointer(Arg3);
  while (Num<>Arg2) and (PFields3(Addr3)^.f<>nil) do begin
    Addr3 := PFields3(Addr3)^.f;
    inc(Num);
  end;
  if Num<>Arg2 then begin
    ListBaseGetListBase2 := -1;
  end else begin
    ListBaseGetListBase2 := PFields6(Addr3)^.f;
  end;
end;


procedure ListBaseUpdateListBase(Arg: TStr30; Arg2: longint; var Arg3);
var
  Addr2: pointer;

begin
  Addr2 := pointer(Arg3);
  while (PString(Addr2)^<>Arg) and (PFields3(Addr2)^.f<>nil) do begin
    Addr2 := PFields3(Addr2)^.f;
  end;
  if (PString(Addr2)^=Arg) and (PFields6(Addr2)^.f=(-1)) then begin
    PFields6(Addr2)^.f := Arg2;
  end;
end;


procedure ListBaseUpdateListBase2(var Arg3);
var
  Addr: pointer;

begin
  writeln(StdOutput);                                                 { Finish the output line. }
  Addr := pointer(Arg3);
  while Addr<>nil do begin
    write(StdOutput, PString(Addr)^, ', ');
    Addr := PFields3(Addr)^.f;
  end;
  writeln(StdOutput);
end;

end.
