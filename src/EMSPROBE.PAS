{ Expanded memory detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit EmsProbe;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function DetectEms: boolean;
function FreeEmsPagesCount: integer;
implementation
uses AnsiAttr;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  EmsPNumValue: byte absolute EmsPNum;
{$F+}
{ Detect ems. }
function DetectEms: boolean;
begin
  DetectEms := false;
  asm
    mov ax,3567h
    int 21h
    mov ax,es
    or ax,bx
    jne @1
    jmp @9
@1: cmp byte ptr es:[bx],0CFh
    jne @2
    jmp @9
@2: mov dx,offset EmsDriver
    inc dx
    mov ax,3D02h
    int 21h
    mov bx,ax
    jb @9
    mov ax,4400h
    int 21h
    jb @8
    and dx,80h
    je @8
    mov ax,4407h
    int 21h
    jb @8
    or al,al
    je @8
    push bx
    mov ah,30h
    int 21h
    pop bx
    xchg ah,al
    cmp ax,30Ah
    jb @7
    mov ax,440Ah
    int 21h
    jb @7
    and dx,8000h
    jne @8
@7: mov @Result,1
@8: mov ah,3Eh
    int 21h
@9:
  end;
end;
{ Free ems pages count. }
function FreeEmsPagesCount: integer;
begin
  asm
    mov ah,42h
    int 67h
    mov EmsPNumValue,ah
    or ah,ah
    mov ax,bx
    je @1
    mov ax,-1
@1: mov @Result,ax
  end;
end;
begin
end.
