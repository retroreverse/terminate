{ HyperDisk cache control. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HyperDsk;
interface
uses Imports;
function RunHyperDsk2: boolean;
procedure UpdateHyperDsk2;
procedure UpdateHyperDsk3(Arg: byte);
procedure HyperDskUpdateHyperDsk14;
implementation
procedure RunHyperDsk; near; forward;
procedure UpdateHyperDsk; near; forward;

procedure RunHyperDsk;

begin
end;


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


procedure UpdateHyperDsk;

begin
end;


procedure UpdateHyperDsk2; assembler;

  asm
    mov al,1
    call UpdateHyperDsk
    mov al,dl
  end;


procedure UpdateHyperDsk3(Arg: byte); assembler;

  asm
    mov dl,byte ptr Arg
    mov al,2
    call UpdateHyperDsk
  end;


procedure HyperDskUpdateHyperDsk14; assembler;

  asm
    call UpdateHyperDsk2
    push ax
    xor al,3
    push ax
    call UpdateHyperDsk3
    call UpdateHyperDsk3
  end;

end.
