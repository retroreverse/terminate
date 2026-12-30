{ Async Professional timers. }
{$G+,A-}
unit AsynPro7;
interface
uses TTypes, TermVars, Dos, TermCnst;
type
  PLongint = ^Longint;
  TView = record case Byte of 0: (FieldCount: Longint);
    1: (Filler: array[1..4] of Byte; FieldCount2: Longint) end;
  TFields = record x: array[1..4] of Byte; v: Longint end;
var
  BiosSegValue: Byte absolute BiosSeg;
  AsynArea75Value: Byte absolute AsynArea75;
function GetAsynPro7(Arg: Longint): Longint;
function AsynPro7GetAsynPro7(Arg: Longint): Longint;
procedure UpdateAsynPro7(var Arg2; Arg: Longint);
procedure AsynPro7UpdateAsynPro7(var Arg2; Arg: Longint);
function AsynPro7GetAsynPro72(Arg: TByteArray8): Byte;
function AsynPro7GetAsynPro73(Arg: TByteArray8): Longint;
function AsynPro7GetAsynPro74(Arg: TByteArray8): Longint;
function AsynPro7GetAsynPro75(Arg: TByteArray8): Longint;
procedure AsynPro7UpdateAsynPro72;
procedure AsynPro7UpdateAsynPro73(Arg: Word);
procedure AsynPro7UpdateAsynPro74;
procedure AsynPro7UpdateAsynPro75;
implementation

{$F+}
function GetAsynPro7(Arg: Longint): Longint;
begin
  GetAsynPro7 := (Arg + 9) * 92 div 1675;
end;

{$F+}
function AsynPro7GetAsynPro7(Arg: Longint): Longint;
begin
  AsynPro7GetAsynPro7 := Arg * 1675 div 92;
end;

{$F+}
procedure UpdateAsynPro7(var Arg2; Arg: Longint);
begin
  if Arg>1573040 then
  begin
    Arg := 1573040;
  end;
  with TView(Arg2) do
  begin
    FieldCount := PLongint(AsynArea76)^;
    FieldCount2 := FieldCount + Arg;
  end;
end;

{$F+}
procedure AsynPro7UpdateAsynPro7(var Arg2; Arg: Longint);
begin
  UpdateAsynPro7(Byte(Arg2), AsynPro7GetAsynPro7(Arg));
end;

{$F+}
function AsynPro7GetAsynPro72(Arg: TByteArray8): Byte;
var
  Total: Longint;
  Temp: TFields absolute Arg;
  Total2: Longint absolute Arg;
begin
  Total := PLongint(AsynArea76)^;
  AsynPro7GetAsynPro72 := 1;
  if Total>Temp.v then
  begin
    Exit;
  end;
  if (Total<Total2) and (Total + 1573040>Temp.v) then
  begin
    Exit;
  end;
  AsynPro7GetAsynPro72 := 0;
end;

{$F+}
function AsynPro7GetAsynPro73(Arg: TByteArray8): Longint;
var
  Dispatch3: Longint;
  Total2: Longint absolute Arg;
begin
  Dispatch3 := PLongint(AsynArea76)^;
  if Dispatch3>=Total2 then
  begin
    AsynPro7GetAsynPro73 := Dispatch3 - Total2;
  end
  else
  begin
    AsynPro7GetAsynPro73 := 1573040 - Total2 + Dispatch3;
  end;
end;

{$F+}
function AsynPro7GetAsynPro74(Arg: TByteArray8): Longint;
begin
  AsynPro7GetAsynPro74 := GetAsynPro7(AsynPro7GetAsynPro73(Arg));
end;

{$F+}
function AsynPro7GetAsynPro75(Arg: TByteArray8): Longint;
begin
  AsynPro7GetAsynPro75 := AsynPro7GetAsynPro73(Arg) * 55;
end;

{$F+}
procedure AsynPro7UpdateAsynPro72; assembler;
asm
@@Temp2:
  sub ax,1
  sbb dx,0
  jb @@Temp3
  cmp bl,byte ptr es:[di]
  je @@Temp2
@@Temp3:
end;

{$F+}
procedure AsynPro7UpdateAsynPro73(Arg: Word);
begin
  asm
    mov cx,word ptr Arg
    jcxz @@Temp4
    mov es,word ptr BiosSegValue
    xor di,di
    mov bl,byte ptr es:[di]
  @@Temp5:
    mov ax,word ptr AsynArea75Value
    xor dx,dx
    call AsynPro7UpdateAsynPro72
    loop @@Temp5
  @@Temp4:
  end;
end;

{$F+}
procedure AsynPro7UpdateAsynPro74; assembler;
asm
  mov es,word ptr BiosSegValue
  mov di,$6C
  sti
  mov bl,byte ptr es:[di]
@@Temp6:
  cmp bl,byte ptr es:[di]
  je @@Temp6
  mov ax,$FFE4
  cwd
  mov bl,byte ptr es:[di]
  call AsynPro7UpdateAsynPro72
  not ax
  not dx
  mov cx,$37
  div cx
  mov word ptr AsynArea75Value,ax
end;

{$F+}
procedure AsynPro7UpdateAsynPro75;
begin
  AsynArea76 := Ptr(BiosSeg, 108);
  AsynArea77 := Ptr(BiosSeg, 108);
  AsynPro7UpdateAsynPro74;
end;

end.
