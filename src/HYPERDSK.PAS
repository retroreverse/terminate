{ HyperDisk cache control. }
{$G+,A+}
unit HyperDsk;
interface
uses TTypes, TermVars, Dos, TermCnst;
var
  HypeAreaValue: Byte absolute HypeArea;
function RunHyperDsk2: Byte;
procedure HyperDskUpdateHyperDsk8;
procedure HyperDskUpdateHyperDsk9(Arg: Byte);
procedure HyperDskUpdateHyperDsk10;
procedure LinkHyperDsk;
implementation
{$F-} procedure RunHyperDsk; forward;
{$F-} procedure HyperDskUpdateHyperDsk7; forward;

{$F-}
procedure RunHyperDsk; assembler;
asm
  mov byte ptr HypeAreaValue,ah
  xor al,al
  mov bx,$4448
  xor cx,cx
  xor dx,dx
  int $2F
  inc al
  jne @@Temp
  cmp cx,$5948
  je @@Temp2
@@Temp:
  stc
@@Temp2:
end;

{$F+}
function RunHyperDsk2: Byte; assembler;
asm
  mov ah,$DF
  call RunHyperDsk
  jae @@Temp3
  mov ah,$C0
  mov cx,$40
@@Temp4:
  push ax
  push cx
  call RunHyperDsk
  pop cx
  pop ax
  jae @@Temp3
  loop @@Temp4
  xor al,al
  jmp @@Temp5
@@Temp3:
  mov al,1
@@Temp5:
end;

{$F-}
procedure HyperDskUpdateHyperDsk7; assembler;
asm
  mov ah,byte ptr HypeAreaValue
  mov bx,$4448
  int $2F
end;

{$F+}
procedure HyperDskUpdateHyperDsk8; assembler;
asm
  mov al,1
  call HyperDskUpdateHyperDsk7
  mov al,dl
end;

{$F+}
procedure HyperDskUpdateHyperDsk9(Arg: Byte); assembler;
asm
  mov dl,byte ptr Arg
  mov al,2
  call HyperDskUpdateHyperDsk7
end;

{$F+}
procedure HyperDskUpdateHyperDsk10; assembler;
asm
  call HyperDskUpdateHyperDsk8
  push ax
  xor al,3
  push ax
  call HyperDskUpdateHyperDsk9
  call HyperDskUpdateHyperDsk9
end;

procedure LinkHyperDsk; begin
ErrorAddr := @RunHyperDsk;                                            { Keep the procedure addresses together. }
ErrorAddr := @HyperDskUpdateHyperDsk7;
end;
end.
