{ Expanded memory detection. }
{$G+,A+}
unit EmsProbe;
interface
uses TTypes, TermVars, Dos, TermCnst;
var
  EmsDriverValue: Byte absolute EmsDriver;
function DetectEms: Byte;
function EmsProbeGetEmsProbe2: Word;
implementation

{$F+}
function DetectEms: Byte;
var
  Temp: TByteArray1;
begin
  DetectEms := 0;
  asm
    mov ax,$3567
    int $21
    mov ax,es
    or ax,bx
    jne @@Temp2
    jmp @@Temp3
  @@Temp2:
    cmp byte ptr es:[bx],$CF
    jne @@Temp4
    jmp @@Temp3
  @@Temp4:
    mov dx,$26
    inc dx
    mov ax,$3D02
    int $21
    mov bx,ax
    jb @@Temp3
    mov ax,$4400
    int $21
    jb @@Temp5
    and dx,$80
    je @@Temp5
    mov ax,$4407
    int $21
    jb @@Temp5
    or al,al
    je @@Temp5
    push bx
    mov ah,$30
    int $21
    pop bx
    xchg ah,al
    cmp ax,$30A
    jb @@Temp6
    mov ax,$440A
    int $21
    jb @@Temp6
    and dx,$8000
    jne @@Temp5
  @@Temp6:
    mov byte ptr @Result,1
  @@Temp5:
    mov ah,$3E
    int $21
  @@Temp3:
  end;
end;

{$F+}
function EmsProbeGetEmsProbe2: Word;
begin
  asm
    mov ah,$42
    int $67
    mov byte ptr EmsDriverValue,ah
    or ah,ah
    mov ax,bx
    je @@Temp7
    mov ax,$FFFF
  @@Temp7:
    mov word ptr @Result,ax
  end;
end;

end.
