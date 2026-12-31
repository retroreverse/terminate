{ HyperDisk cache control. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HyperDs3;
interface
uses Imports;
implementation

procedure HyperDskUpdateHyperDsk11; near; assembler;

  asm
    mov ah,byte ptr HypeArea
    mov bx,offset HypeArea2
    int $2F
  end;

end.
