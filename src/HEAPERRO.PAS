{ Heap error handler. }
{$G+,A+}
unit HeapErro;
interface
uses TTypes, TermVars, Dos, TermCnst;
function GetHeapErro(Arg: Word): Word;
implementation

{$F+}
function GetHeapErro(Arg: Word): Word;
begin
  if Arg = 0 then
  begin
    GetHeapErro := 2;
  end
  else
  begin
    GetHeapErro := 1;
  end;
end;

end.
