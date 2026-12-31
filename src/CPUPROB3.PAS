{ CPU detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CpuProb3;
interface
uses Imports;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure ProcessCpuProbe(Arg: word); near;
begin end;

{ Transfer control to ProcessCpuProbe in assembly. }
function RunCpuProbe3: word; near; assembler;

  asm
    mov ax,$220
  @Branch1:
    push ax
    push ax
    call ProcessCpuProbe
    pop ax
    jne @Branch2
    add al,$10
    cmp al,$70
    jne @Branch1
    xor ax,ax
  @Branch2:
  end;

end.
