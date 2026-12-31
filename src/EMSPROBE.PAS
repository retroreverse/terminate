{ Expanded memory detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit EmsProbe;
interface
uses Imports;
function DetectEms: boolean;
function EmsProbeGetEmsProbe3: word;
implementation

{ Check for an expanded memory manager at interrupt 67h. }
function DetectEms: boolean;

begin
  asm
    mov byte ptr @Result,0
    mov ax,$3567
    int $21
    mov ax,es
    or ax,bx
    jne @Branch1
    jmp @Branch2
  @Branch1:
    cmp byte ptr es:[bx],$CF
    jne @Branch3
    jmp @Branch2
  @Branch3:
    mov dx,$28
    inc dx
    mov ax,$3D02
    int $21
    mov bx,ax
    jb @Branch2
    mov ax,$4400
    int $21
    jb @Branch4
    and dx,$80
    je @Branch4
    mov ax,$4407
    int $21
    jb @Branch4
    or al,al
    je @Branch4
    push bx
    mov ah,$30
    int $21
    pop bx
    xchg ah,al
    cmp ax,$30A
    jb @Branch5
    mov ax,$440A
    int $21
    jb @Branch5
    and dx,$8000
    jne @Branch4
  @Branch5:
    mov byte ptr @Result,1
  @Branch4:
    mov ah,$3E
    int $21
  @Branch2:
  end;
end;


{ Query EMS page counts and save the driver status. }
function EmsProbeGetEmsProbe3: word;

begin
  asm
    mov ah,$42
    int $67
    mov byte ptr EmsDriver,ah
    or ah,ah
    mov ax,bx
    je @Branch6
    mov ax,$FFFF
  @Branch6:
    mov word ptr @Result,ax
  end;
end;

end.
