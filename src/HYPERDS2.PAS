{ HyperDisk cache control. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HyperDs2;
interface
uses Imports;
implementation

{ Set up the HyperDisk multiplex request and save its function number. }
procedure RunHyperDsk; near; assembler;

  asm
    mov byte ptr HypeArea,ah
    xor al,al
    mov bx,offset HypeArea2
    xor cx,cx
    xor dx,dx
    int $2F
    inc al
    jne @Branch1
    cmp cx,$5948
    je @Branch2
  @Branch1:
    stc
  @Branch2:
  end;

end.
