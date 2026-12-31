{ Heap allocation and error handling. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit HeapUtil;
interface
uses TTypes;
function HeapFailure(Size: word): word;
function TryGetMem(var Block; Size: word): byte;
procedure ReleaseMem(var Block; Size: word);
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  Slot169: pointer absolute HeapError;
{ Allow the caller to handle a full heap. }
function HeapFailure(Size: word): word;
begin
  if Size=0 then begin
    HeapFailure := 2;
  end else begin
    HeapFailure := 1;
  end;
end;
{ Return a nil pointer if the heap is full. }
function TryGetMem(var Block; Size: word): byte;
begin
  getmem(pointer(Block), Size);
  TryGetMem := byte(longint(Block)<>0);
end;
{ Free the block and clear its pointer. }
procedure ReleaseMem(var Block; Size: word);
begin
  if longint(Block)<>0 then begin
    freemem(pointer(Block), Size);
    longint(Block) := 0;
  end;
end;
begin
  Slot169 := @HeapFailure;
end.
