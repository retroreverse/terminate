{ HyperDisk cache control. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit HyperDsk;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function RunHyperDsk2: byte;
procedure RunHyperDsk6;
procedure RunHyperDsk4;
procedure RunHyperDsk5(Arg: integer);
implementation
uses ApPort;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  HypeNumValue: byte absolute HypeNum;
{$F+}
{$F-}procedure RunHyperDsk; forward; {$F+}
{$F-}procedure RunHyperDsk3; forward; {$F+}
{$F-}
{ Run hyper dsk. }
procedure RunHyperDsk;
assembler;
asm
    mov HypeNumValue,ah
    xor al,al
    mov bx,4448h
    xor cx,cx
    xor dx,dx
    int 2Fh
    inc al
    jne @1
    cmp cx,5948h
    je @2
@1: stc
@2:
end;
{$F+}
{ Run hyper dsk. }
function RunHyperDsk2: byte;
assembler;
asm
    mov ah,0DFh
    call RunHyperDsk
    jnc @2
    mov ah,0C0h
    mov cx,40h
@1: push ax
    push cx
    call RunHyperDsk
    pop cx
    pop ax
    jnc @2
    loop @1
    xor al,al
    jmp @3
@2: mov al,1
@3:
end;
{$F-}
{ Run hyper dsk. }
procedure RunHyperDsk3;
assembler;
asm
    mov ah,HypeNumValue
    mov bx,4448h
    int 2Fh
end;
{$F+}
{ Run hyper dsk. }
procedure RunHyperDsk4;
assembler;
asm
    mov al,1
    call RunHyperDsk3
    mov al,dl
end;
{ Run hyper dsk. }
procedure RunHyperDsk5(Arg: integer);
assembler;
asm
    mov dl,byte ptr Arg
    mov al,2
    call RunHyperDsk3
end;
{ Run hyper dsk. }
procedure RunHyperDsk6;
assembler;
asm
    call RunHyperDsk4
    push ax
    xor al,3
    push ax
    call RunHyperDsk5
    call RunHyperDsk5
end;
end.
