{ Run-time support. }
{$G+,A+}
unit Run;
interface
uses TTypes, TermVars, Dos, TermCnst;
function RunGetRun: Byte;
procedure WriteRun;
implementation

{$F+}
function RunGetRun: Byte; assembler;
asm
  pushf
  pop bx
  and bx,$FFF
  push bx
  popf
  pushf
  pop bx
  and bx,$F000
  cmp bx,$F000
  mov ax,0
  je @@Temp
  mov ax,1
@@Temp:
end;

{$F+}
procedure WriteRun;
var
  Temp2: TByteArray1;
begin
  if RunGetRun = 0 then
  begin
    { Finish the output line. }
    WriteLn(('This version of Terminate needs at le'+'ast an 80286-compatible system to run'));
    Halt(1);
  end;
end;

end.
