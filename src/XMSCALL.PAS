{ XMS calls. }
{$G+,A+}
unit XmsCall;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti32;
type
  TFields = record x: array[1..1] of Byte; v: Longint end;
  TFields2 = record x: array[1..5] of Byte; v: Word end;
  TFields3 = record x: array[1..7] of Byte; v: Longint end;
  TFields4 = record x: array[1..11] of Byte; v: Word end;
  TFields5 = record x: array[1..13] of Byte; v: Longint end;
  TFields6 = record x: array[1..1] of Byte; v: Byte end;
var
  ExecArea28Count: Longint absolute ExecArea28;
  ExecArea28Value: Byte absolute ExecArea28;
  ExecArea28View: TCallBack28 absolute ExecArea28;
  ExecArea29Value: Byte absolute ExecArea29;
function GetXmsCall: Byte;
function XmsCallGetXmsCall(var Arg; var Arg2): Byte;
function XmsCallGetXmsCall2(Arg: Word; var Arg2): Byte;
function XmsCallGetXmsCall3(Arg2: Word): Byte;
function XmsCallGetXmsCall4(Arg3: Longint; Arg4: Word; Arg5: Longint; Arg: Word; Arg2: Longint): Byte;
procedure UpdateXmsCall;
implementation

{$F+}
function GetXmsCall: Byte;
var
  Value: TByteArray1;
begin
  GetXmsCall := Ord(ExecArea28Count<>0);
end;

{$F+}
function XmsCallGetXmsCall(var Arg; var Arg2): Byte;
var
  Value: Byte;
begin
  inline(
      $B4/$08/
      $FF/$1E/>ExecArea28Value/
      $09/$C0/
      $74/$10/
      $30/$DB/
      $C4/$BE/>Arg/
      $26/$89/$15/
      $C4/$BE/>Arg2/
      $26/$89/$05/
      $88/$5E/<Value);
  XmsCallGetXmsCall := Value;
end;

{$F+}
function XmsCallGetXmsCall2(Arg: Word; var Arg2): Byte;
var
  Value: Byte;
begin
  inline(
      $B4/$09/
      $8B/$96/>Arg/
      $FF/$1E/>ExecArea28Value/
      $A9/$01/$00/
      $74/$09/
      $30/$DB/
      $C4/$BE/>Arg2/
      $26/$89/$15/
      $88/$5E/<Value);
  XmsCallGetXmsCall2 := Value;
end;

{$F+}
function XmsCallGetXmsCall3(Arg2: Word): Byte;
var
  Value: Byte;
begin
  inline(
      $B4/$0A/
      $8B/$96/>Arg2);
  ExecArea28View;
  asm
    test ax,1
    je @@Temp
    xor bl,bl
  @@Temp:
    mov byte ptr Value,bl
  end;
  XmsCallGetXmsCall3 := Value;
end;

{$F+}
function XmsCallGetXmsCall4(Arg3: Longint; Arg4: Word; Arg5: Longint; Arg: Word; Arg2: Longint): Byte;
var
  Temp2: TByteArray17;
  Temp3: TFields absolute Temp2;
  Temp4: TFields2 absolute Temp2;
  Temp5: TFields3 absolute Temp2;
  Temp6: TFields4 absolute Temp2;
  Temp7: TFields5 absolute Temp2;
  Temp8: TFields6 absolute Temp2;
begin
  Temp3.v := Arg3;
  Temp4.v := Arg4;
  Temp5.v := Arg5;
  Temp6.v := Arg;
  Temp7.v := Arg2;
  XmsCallGetXmsCall4 := XmsMove(@Temp8.v);
end;

{$F+}
procedure UpdateXmsCall;
begin
  asm
    mov ah,$30
    int $21
    cmp al,3
    jb @@Temp9
    mov ax,$4300
    int $2F
    cmp al,$80
    jne @@Temp10
    mov al,1
    jmp @@Temp11
  @@Temp10:
    xor al,al
  @@Temp11:
    or al,al
    je @@Temp12
    mov ax,$4310
    int $2F
    mov ax,bx
    mov dx,es
    mov word ptr ExecArea28Value,ax
    mov word ptr ExecArea29Value,dx
    jmp @@Temp13
  @@Temp12:
    xor ax,ax
    mov word ptr ExecArea28Value,ax
    mov word ptr ExecArea29Value,ax
  @@Temp13:
    jmp @@Temp14
  @@Temp9:
    xor ax,ax
    mov word ptr ExecArea28Value,ax
    mov word ptr ExecArea29Value,ax
  @@Temp14:
  end;
end;

end.
