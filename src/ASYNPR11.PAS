{ Async Professional. }
{$G+,A+}
unit AsynPr11;
interface
uses TTypes, TermVars, Dos, TermCnst, HeapErro;
function GetAsynPr11(var Arg; Arg2: Word): Byte;
procedure UpdateAsynPr11(var Arg; Arg2: Word);
procedure AsynPr11UpdateAsynPr11;
implementation

{$F+}
function GetAsynPr11(var Arg; Arg2: Word): Byte;
var
  Temp: TByteArray1;
begin
  GetMem(Pointer(Arg), Arg2);                                         { Allocate the work area. }
  GetAsynPr11 := Ord(Longint(Arg)<>0);
end;

{$F+}
procedure UpdateAsynPr11(var Arg; Arg2: Word);
begin
  if Longint(Arg)<>0 then
  begin
    FreeMem(Pointer(Arg), Arg2);
    Pointer(Arg) := nil;
  end;
end;

{$F+}
procedure AsynPr11UpdateAsynPr11;
begin
  HeapError := @GetHeapErro;
end;

end.
