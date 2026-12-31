{ XMS driver interface. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit XmsDrv;
interface
uses TTypes;
function GetXmsDrv: byte;
function GetXmsDrv2(var Arg; var Arg2): byte;
function GetXmsDrv3(Arg: word; var Arg2): byte;
function GetXmsDrv4(Arg: word): byte;
function SetXmsDrv(Arg: longint; Arg2: word; Arg3: longint; Arg4: word; Arg5: longint): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars;
var
  XmsDNumCount: longint absolute XmsDNum;
{ Get xms drv. }
function GetXmsDrv: byte;
begin
  GetXmsDrv := byte(XmsDNumCount<>0);
end;
{ Get xms drv. }
function GetXmsDrv2(var Arg; var Arg2): byte;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  inline(
    $B4/$08/
    $FF/$1E/XmsDNumCount/
    $09/$C0/
    $74/$10/
    $30/$DB/
    $C4/$BE/Arg/
    $26/$89/$15/
    $C4/$BE/Arg2/
    $26/$89/$05/
    $88/$5E/<Val2)  ;
  GetXmsDrv2 := Val2;
end;
{ Get xms drv. }
function GetXmsDrv3(Arg: word; var Arg2): byte;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  inline(
    $B4/$09/
    $8B/$96/Arg/
    $FF/$1E/XmsDNumCount/
    $A9/$01/$00/
    $74/$09/
    $30/$DB/
    $C4/$BE/Arg2/
    $26/$89/$15/
    $88/$5E/<Val2)  ;
  GetXmsDrv3 := Val2;
end;
{ Get xms drv. }
function GetXmsDrv4(Arg: word): byte;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  inline(
    $B4/$0A/
    $8B/$96/Arg/
    $FF/$1E/XmsDNumCount/
    $A9/$01/$00/
    $74/$02/
    $30/$DB/
    $88/$5E/<Val2)  ;
  GetXmsDrv4 := Val2;
end;
{ Set xms drv. }
function SetXmsDrv(Arg: longint; Arg2: word; Arg3: longint; Arg4: word; Arg5: longint): byte;
var
  Val3: byte;
  Buf190: array[1..2] of byte;
  Val4: byte;
  Total8: longint absolute Val4;
  Val5: byte;
  Val6: byte;
  Num6: word absolute Val6;
  Val7: byte;
  Buf191: array[1..2] of byte;
  Val8: byte;
  Total9: longint absolute Val8;
  Val9: byte;
  Val10: byte;
  Num7: word absolute Val10;
  Val11: byte;
  Buf192: array[1..2] of byte;
  Val12: byte;
  Total10: longint absolute Val12;
begin
  Total10 := Arg;
  Num7 := Arg2;
  Total9 := Arg3;
  Num6 := Arg4;
  Total8 := Arg5;
  asm
    lea di,Total10
    push ss
    push di
    mov ax,ds
    mov es,ax
    pop si
    pop ds
    push ax
    mov ah,$B
    call dword ptr es:[$BE6A]
    pop ds
    test ax,1
    jne @ClearRegA
    mov al,bl
    jmp @StepB
  @ClearRegA: xor al,al
  @StepB: mov @Result,al
  end;
end;
begin
  asm
    mov ah,$30
    int $21
    cmp al,3
    jb @ClearRegE
    mov ax,$4300
    int $2F
    cmp al,$80
    jne @ClearRegA
    mov al,1
    jmp @TestBitsB
  @ClearRegA: xor al,al
  @TestBitsB: or al,al
    je @ClearRegC
    mov ax,$4310
    int $2F
    mov ax,bx
    mov dx,es
    mov XmsDNum,ax
    mov XmsDNum2,dx
    jmp @ContinueD
  @ClearRegC: xor ax,ax
    mov XmsDNum,ax
    mov XmsDNum2,ax
  @ContinueD: jmp @DoneF
  @ClearRegE: xor ax,ax
    mov XmsDNum,ax
    mov XmsDNum2,ax
  @DoneF:
  end;
end.
