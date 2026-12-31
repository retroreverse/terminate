{ Expanded memory detection. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit EmsProbe;
interface
uses TTypes;
function DetectEms: byte;
function FreeEmsPagesCount: word;
implementation
uses Dos, Overlay, TermCnst, TermVars;
{ Detect ems. }
function DetectEms: byte;
begin
  DetectEms := 0;
  asm
    mov ax,$3567
    int $21
    mov ax,es
    or ax,bx
    jne @CompareA
    jmp @DoneE
  @CompareA: cmp byte ptr es:[bx],$CF
    jne @StepB
    jmp @DoneE
  @StepB: mov dx,$1E
    inc dx
    mov ax,$3D02
    int $21
    mov bx,ax
    jb @DoneE
    mov ax,$4400
    int $21
    jb @StepD
    and dx,$80
    je @StepD
    mov ax,$4407
    int $21
    jb @StepD
    or al,al
    je @StepD
    push bx
    mov ah,$30
    int $21
    pop bx
    xchg ah,al
    cmp ax,$30A
    jb @StepC
    mov ax,$440A
    int $21
    jb @StepC
    and dx,$8000
    jne @StepD
  @StepC: mov @Result,1
  @StepD: mov ah,$3E
    int $21
  @DoneE:
  end;
end;
{ Free ems pages count. }
function FreeEmsPagesCount: word;
begin
  asm
    mov ah,$42
    int $67
    mov EmsPFlag,ah
    or ah,ah
    mov ax,bx
    je @StepA
    mov ax,$FFFF
  @StepA: mov @Result,ax
  end;
end;
begin
end.
