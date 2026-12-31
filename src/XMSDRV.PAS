{ XMS driver interface. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit XmsDrv;
interface
uses Imports;
function GetXmsDrv: boolean;
function GetXmsDrv2(var Arg; var Arg2): boolean;
function GetXmsDrv3(Arg: word; var Arg2): boolean;
function GetXmsDrv4(Arg2: word): boolean;
function XmsDrvGetXmsDrv5(Arg3: longint; Arg4: word; Arg5: longint; Arg: word; Arg2: longint): boolean;
procedure UpdateXmsDrv;
implementation

{ Return XmsDArea<>nil. }
function GetXmsDrv: boolean;

begin
  GetXmsDrv := XmsDArea<>nil;
end;


{ Return boolean(Value). }
function GetXmsDrv2(var Arg; var Arg2): boolean;
var
  Value: byte;

begin
  inline(
    $B4/$08/
    $FF/$1E/>XmsDArea/
    $09/$C0/
    $74/$10/
    $30/$DB/
    $C4/$BE/>Arg/
    $26/$89/$15/
    $C4/$BE/>Arg2/
    $26/$89/$05/
    $88/$5E/<Value);
  GetXmsDrv2 := boolean(Value);
end;


{ Return boolean(Value). }
function GetXmsDrv3(Arg: word; var Arg2): boolean;
var
  Value: byte;

begin
  inline(
    $B4/$09/
    $8B/$96/>Arg/
    $FF/$1E/>XmsDArea/
    $A9/$01/$00/
    $74/$09/
    $30/$DB/
    $C4/$BE/>Arg2/
    $26/$89/$15/
    $88/$5E/<Value);
  GetXmsDrv3 := boolean(Value);
end;


{ Return boolean(Value). }
function GetXmsDrv4(Arg2: word): boolean;
var
  Value: byte;

begin
  inline(
    $B4/$0A/
    $8B/$96/>Arg2/
    $FF/$1E/>XmsDArea/
    $A9/$01/$00/
    $74/$02/
    $30/$DB/
    $88/$5E/<Value);
  GetXmsDrv4 := boolean(Value);
end;


{ Update Temp2.f, Temp3.f, Temp4.f. }
function XmsDrvGetXmsDrv5(Arg3: longint; Arg4: word; Arg5: longint; Arg: word; Arg2: longint): boolean;
var
  Temp: TByteArray17;  { temp }
  Temp2: TFields absolute Temp;
  Temp3: TFields2 absolute Temp;
  Temp4: TFields3 absolute Temp;
  Temp5: TFields4 absolute Temp;
  Temp6: TFields5 absolute Temp;

begin
  Temp2.f := Arg3;
  Temp3.f := Arg4;
  Temp4.f := Arg5;
  Temp5.f := Arg;
  Temp6.f := Arg2;
  asm
    lea di,Temp+1
    push ss
    push di
    mov ax,ds
    mov es,ax
    pop si
    pop ds
    push ax
    mov ah,$B
    call dword ptr es:[$E40C]
    pop ds
    test ax,1
    jne @Branch1
    mov al,bl
    jmp @Branch2
  @Branch1:
    xor al,al
  @Branch2:
    mov byte ptr @Result,al
  end;
end;


{ Check the DOS version and query the XMS manager through interrupt 2Fh. }
procedure UpdateXmsDrv;

begin
  asm
    mov ah,$30
    int $21
    cmp al,3
    jb @Branch3
    mov ax,$4300
    int $2F
    cmp al,$80
    jne @Branch4
    mov al,1
    jmp @Branch5
  @Branch4:
    xor al,al
  @Branch5:
    or al,al
    je @Branch6
    mov ax,$4310
    int $2F
    mov ax,bx
    mov dx,es
    mov word ptr XmsDArea,ax
    mov word ptr XmsDArea2,dx
    jmp @Branch7
  @Branch6:
    xor ax,ax
    mov word ptr XmsDArea,ax
    mov word ptr XmsDArea2,ax
  @Branch7:
    jmp @Branch8
  @Branch3:
    xor ax,ax
    mov word ptr XmsDArea,ax
    mov word ptr XmsDArea2,ax
  @Branch8:
  end;
end;

end.
