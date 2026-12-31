{ CPU detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CpuProb2;
interface
uses Imports;
implementation

{ Run the assembly loop with CX as the counter. }
procedure ProcessCpuProbe(Arg: word); near; assembler;

  asm
    mov dx,word ptr Arg
    add dl,6
    mov al,1
    out dx,al
    jmp @Branch1
  @Branch1:
    jmp @Branch2
  @Branch2:
    jmp @Branch3
  @Branch3:
    dec ax
    out dx,al
    add dl,4
    mov cx,$64
  @Branch4:
    in al,dx
    cmp al,$AA
    je @Branch5
    loop @Branch4
    xor al,al
    jmp @Branch6
  @Branch5:
    mov al,1
  @Branch6:
    or al,al
  end;

end.
