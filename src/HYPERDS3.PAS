{ HyperDisk cache control. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HyperDs3;
interface
uses Imports;
implementation

procedure UpdateHyperDsk; near; assembler;

  asm
    mov ah,byte ptr HypeArea
    mov bx,$4448
    int $2F
  end;

end.
