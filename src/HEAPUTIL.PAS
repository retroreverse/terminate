{ Heap allocation and error handling. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit HeapUtil;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function HeapFailure(Size: integer): integer;
function TryGetMem(var Block; Size: integer): boolean;
procedure ReleaseMem(var Block; Size: integer);
implementation
uses StrCase;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  Addr: pointer absolute HeapError;
{$F+}
{ Allow the caller to handle a full heap. }
function HeapFailure(Size: integer): integer;
begin
  if (Size=0) then
    HeapFailure := 2
  else
    HeapFailure := 1;
end;
{ Return a nil pointer if the heap is full. }
function TryGetMem(var Block; Size: integer): boolean;
begin
  getmem(pointer(Block), Size);
  TryGetMem := (longint(Block)<>0);
end;
{ Free the block and clear its pointer. }
procedure ReleaseMem(var Block; Size: integer);
begin
  if (longint(Block)<>0) then
  begin
    freemem(pointer(Block), Size);
    longint(Block) := 0;
  end;
end;
begin
  Addr := @HeapFailure;
end.
