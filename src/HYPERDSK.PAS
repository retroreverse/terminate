{ HyperDisk cache control. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit HyperDsk;
interface
uses TTypes;
function RunHyperDsk2: byte;
function RunHyperDsk10: byte;
function RunHyperDsk8: byte;
procedure RunHyperDsk9(Arg: word);
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  FileFlag5Value: byte absolute FileFlag5;
{$F-}
procedure RunHyperDsk; forward;
procedure RunHyperDsk7; forward;
{$F+}
{$F-}

{ Run hyper dsk. }
procedure RunHyperDsk; assembler;
asm
    mov FileFlag5Value,ah
    xor al,al
    mov bx,$4448
    xor cx,cx
    xor dx,dx
    int $2F
    inc al
    jne @no
    cmp cx,$5948
    je @yes
@no:
    stc
@yes:
end;
{$F+}

{ Run hyper dsk. }
function RunHyperDsk2: byte; assembler;
asm
    mov ah,$DF
    call RunHyperDsk
    jnc @found
    mov ah,$C0
    mov cx,$40
@next:
    push ax
    push cx
    call RunHyperDsk
    pop cx
    pop ax
    jnc @found
    loop @next
    xor al,al
    jmp @done
@found:
    mov al,1
@done:
end;
{$F-}

{ Run hyper dsk. }
procedure RunHyperDsk7; assembler;
asm
    mov ah,FileFlag5Value
    mov bx,$4448
    int $2F
end;
{$F+}

{ Run hyper dsk. }
function RunHyperDsk8: byte; assembler;
asm
    mov al,1
    call RunHyperDsk7
    mov al,dl
end;
{ Run hyper dsk. }
procedure RunHyperDsk9(Arg: word);
begin
  asm
    mov dl,byte ptr Arg
    mov al,2
    call RunHyperDsk7
  end;
end;

{ Run hyper dsk. }
function RunHyperDsk10: byte; assembler;
asm
    call RunHyperDsk8
    push ax
    xor al,3
    push ax
    call RunHyperDsk9
    call RunHyperDsk9
end;
end.
