{ HyperDisk cache control. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HyperDsk;
interface
uses Imports;
function RunHyperDsk2: boolean;
procedure HyperDskUpdateHyperDsk12;
procedure HyperDskUpdateHyperDsk13(Arg: byte);
procedure HyperDskUpdateHyperDsk14;
implementation
procedure RunHyperDsk; near; forward;
procedure HyperDskUpdateHyperDsk11; near; forward;

{ Set up the HyperDisk multiplex request and save its function number. }
procedure RunHyperDsk;

begin
end;


{ Transfer control to RunHyperDsk in assembly. }
function RunHyperDsk2: boolean; assembler;

  asm
    mov ah,$DF
    call RunHyperDsk
    jae @Branch1
    mov ah,$C0
    mov cx,$40
  @Branch2:
    push ax
    push cx
    call RunHyperDsk
    pop cx
    pop ax
    jae @Branch1
    loop @Branch2
    xor al,al
    jmp @Branch3
  @Branch1:
    mov al,1
  @Branch3:
  end;


{ Send the saved HyperDisk request through interrupt 2Fh. }
procedure HyperDskUpdateHyperDsk11;

begin
end;


{ Transfer control to HyperDskUpdateHyperDsk11 in assembly. }
procedure HyperDskUpdateHyperDsk12; assembler;

  asm
    mov al,1
    call HyperDskUpdateHyperDsk11
    mov al,dl
  end;


{ Transfer control to HyperDskUpdateHyperDsk11 in assembly. }
procedure HyperDskUpdateHyperDsk13(Arg: byte); assembler;

  asm
    mov dl,byte ptr Arg
    mov al,2
    call HyperDskUpdateHyperDsk11
  end;


{ Transfer control to HyperDskUpdateHyperDsk12 in assembly. }
procedure HyperDskUpdateHyperDsk14; assembler;

  asm
    call HyperDskUpdateHyperDsk12
    push ax
    xor al,3
    push ax
    call HyperDskUpdateHyperDsk13
    call HyperDskUpdateHyperDsk13
  end;

end.
