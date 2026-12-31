{ CPU detection. }
{$G+,A+}
unit CpuProbe;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti31, HyperDsk, StriMess;
type
  TFields = record x: array[1..14] of Byte; v: Word end;
  TFields2 = record x: array[1..6] of Byte; v: Word end;
  TFields3 = record x: array[1..2] of Byte; v: Word end;
  TItems = array[0..64999] of Byte;
  TFields4 = record x: array[1..4] of Byte; v: Word end;
  TFields5 = record x: array[1..10] of Byte; v: Word end;
  TFields6 = record x: array[1..12] of Byte; v: Word end;
  TFields7 = record x: array[1..9] of Byte; v: Byte end;
  TFields8 = record x: array[1..8] of Byte; v: Byte end;
  TFields9 = record x: array[1..3] of Byte; v: Byte end;
var
  CpuPArea9Flag: Boolean absolute CpuPArea9;
  CpuPArea12View: TStr1 absolute CpuPArea12;
  CpuPArea13View: TStr1 absolute CpuPArea13;
  CpuPArea14View: TStr1 absolute CpuPArea14;
  CpuPArea15View: TStr1 absolute CpuPArea15;
  PbSeArea13Value: Byte absolute PbSeArea13;
  PbSeArea12Flag: Boolean absolute PbSeArea12;
  ScrArea13Word: Word absolute ScrArea13;
  ScrArea7Word: Word absolute ScrArea7;
  ScrArea9Value: Byte absolute ScrArea9;
  CpuPAreaWord: Word absolute CpuPArea;
  CpuPArea9Value: Byte absolute CpuPArea9;
  ScrArea4Flag: Boolean absolute ScrArea4;
  ScrArea5Flag: Boolean absolute ScrArea5;
  ScrArea6Value: Byte absolute ScrArea6;
  ScrArea10Word: Word absolute ScrArea10;
  ScrArea12Value: Byte absolute ScrArea12;
  PbSeArea7Value: Byte absolute PbSeArea7;
  CpuPArea14Text: String absolute CpuPArea14;
  CpuPArea15Text: String absolute CpuPArea15;
  CpuPArea12Text: String absolute CpuPArea12;
  StriArea3View: TStr1 absolute StriArea3;
  CpuPArea13Text: String absolute CpuPArea13;
  StriArea4Value: Byte absolute StriArea4;
  CpuPArea2Value: Byte absolute CpuPArea2;
  CpuPArea2View: TStr8 absolute CpuPArea2;
var
  Num: Word absolute $40: $10;
function CpuProbeGetCpuProbe8(Arg: Byte): String;
procedure RunCpuProbe7(var Arg2; var Arg);
procedure CpuProbeUpdateCpuProbe10;
procedure CpuProbeUpdateCpuProbe11;
procedure CpuProbeUpdateCpuProbe12(Arg: Word);
procedure CpuProbeUpdateCpuProbe14;
procedure CpuProbeCallDos(var Arg3; var Arg4; var Arg2; var Arg);
procedure CpuProbeUpdateCpuProbe15;
function RunCpuProbe4: Word;
procedure CpuProbeClearCpuProbe3;
procedure CpuProbeUpdateCpuProbe16;
function CpuProbeClearBuffer2: Word;
procedure CpuProbeUpdateCpuProbe17;
procedure LinkCpuProbe;
implementation
{$L CpuProbe.OBJ}
{$F-} procedure CpuProbeClearCpuProbe2; forward;
{$F-} procedure CpuProbeUpdateCpuProbe13; forward;
{$F-} procedure ProcessCpuProbe(Arg5: Word); forward;
{$F-} function RunCpuProbe3: Word; forward;
{$F-} procedure CpuProbeClearCpuProbe4; forward;

{$F+}
function CpuProbeGetCpuProbe8(Arg: Byte): String;
begin
  case Arg of
    0:
      begin
        CpuProbeGetCpuProbe8 := '8088';
      end;
    1:
      begin
        CpuProbeGetCpuProbe8 := '8086';
      end;
    2:
      begin
        CpuProbeGetCpuProbe8 := 'NEC V20';
      end;
    3:
      begin
        CpuProbeGetCpuProbe8 := 'NEC V30';
      end;
    4:
      begin
        CpuProbeGetCpuProbe8 := '80188';
      end;
    5:
      begin
        CpuProbeGetCpuProbe8 := '80186';
      end;
    6:
      begin
        CpuProbeGetCpuProbe8 := '80286';
      end;
    7:
      begin
        CpuProbeGetCpuProbe8 := '80386';
      end;
    8:
      begin
        CpuProbeGetCpuProbe8 := '80486sx';
      end;
    9:
      begin
        CpuProbeGetCpuProbe8 := '80486';
      end;
    10:
      begin
        CpuProbeGetCpuProbe8 := 'Pentium';
      end;
  else
    CpuProbeGetCpuProbe8 := 'Unknown';
  end;
end;

{$F+}
procedure RunCpuProbe7(var Arg2; var Arg);
var
  Num2: Longint;
  Temp: Longint;
  Value: Longint;
  Value2: Word;
  vEb: Byte absolute Value2;
  {$F-}
  function GetCpuProbe2(InnerArg: Byte): Byte;
  var
    Temp2: TByteArray1;
  begin
    case InnerArg of
      0:
        begin
          GetCpuProbe2 := 165;
        end;
      1:
        begin
          GetCpuProbe2 := 165;
        end;
      2:
        begin
          GetCpuProbe2 := 25;
        end;
      3:
        begin
          GetCpuProbe2 := 103;
        end;
    else
      GetCpuProbe2 := 42;
    end;
  end;

{$F-}
function RunCpuProbe6: Word; assembler;
asm
  cli
  mov cx,$4D2
  xor dx,dx
  xor ax,ax
  mov al,$B8
  out $43,al
  in al,$61
  or al,1
  out $61,al
  xor al,al
  out $42,al
  out $42,al
  xor ax,ax
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  idiv cx
  in al,$42
  mov ah,al
  in al,$42
  xchg al,ah
  neg ax
  sti
end;

{$F-}
function SetCpuProbe3: Word; assembler;
asm
  cli
  mov al,$B8
  out $43,al
  in al,$61
  or al,1
  out $61,al
  xor al,al
  out $42,al
  out $42,al
  db $66,$B8,$00,$00,$00,$80
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  db $66,$0F,$BC,$C8
  in al,$42
  mov ah,al
  in al,$42
  xchg al,ah
  neg ax
  sti
end;

begin
  if CpuPArea < 6 then
  begin
    Value2 := 1;
  end
  else if CpuPArea < 7 then
  begin
    Value2 := 2;
  end
  else if CpuPArea < 8 then
  begin
    Value2 := 3;
  end
  else
  begin
    Value2 := 4;
  end;
  if Value2 < 3 then
  begin
    Num2 := RunCpuProbe6;
  end
  else
  begin
    Num2 := SetCpuProbe3;
  end;
  Temp := GetCpuProbe2(vEb) * 20;
  Value := Temp * 119318 div Num2;
  Word(Arg2) := Word(Value div 100000);
  Word(Arg) := Word((Value mod 100000 + 500) div 1000);
end;

{$F-}
procedure CpuProbeClearCpuProbe2;
begin
  FillChar(CpuPArea3, 7, 0);                                          { Initialise the work area. }
  CpuPArea3 := Num and 57344 shr 14;
  CpuPArea4 := Num and 8192 <> 0;
  CpuPArea5 := Num and 4096 <> 0;
  CpuPArea6 := Num and 3584 shr 9;
  CpuPArea7 := Num and 1 = 1;
  CpuPArea8 := Num and 192 shr 6 + 1;
  CpuPArea9Flag := Num and 2 = 2;
end;

{$F+}
procedure CpuProbeUpdateCpuProbe10;
begin
  if CpuPArea < 8 then
  begin
    Exit;
  end;
  asm
    cli
    db $0F,$09
    db $0F,$20,$C0
    db $66,$25,$FF,$FF,$FF,$9F
    db $0F,$22,$C0
    jmp @@Temp3
  @@Temp3:
    sti
  end;
end;

{$F+}
procedure CpuProbeUpdateCpuProbe11;
begin
  if CpuPArea < 8 then
  begin
    Exit;
  end;
  asm
    cli
    db $0F,$20,$C0
    db $66,$0D,$00,$00,$00,$60
    db $0F,$22,$C0
    db $0F,$09
    jmp @@Temp4
  @@Temp4:
    sti
  end;
end;

{$F+}
procedure CpuProbeUpdateCpuProbe12(Arg: Word);
var
  Temp5: TByteArray18;
  Value3: Byte;
  Dispatch4: Byte;
  Value4: Byte;
  Temp6: TByteArray1;
  Value5: Byte;
  Dispatch5: TByteArray1;
  Value6: Byte;
  Temp7: TByteArray1;
  Value7: Byte;
  Dispatch6: TByteArray1;
  Value8: Byte;
  Dispatch8: TByteArray7;
  Value9: Byte;
  Temp8: TByteArray21;
  Num3: Word absolute Temp8;
  Temp9: TFields absolute Temp8;
  Temp10: TFields2 absolute Temp8;
  Value10: Byte absolute Dispatch8;
  Temp11: TByteArray20 absolute Temp8;
  Temp12: TFields3 absolute Temp8;
  Temp13: TItems absolute Dispatch8;
begin
  Num3 := 14336;
  Temp9.v := SSeg;
  Temp10.v := Ofs(Value10);
  MsDos(Registers(Temp11));
  PbSeArea7 := Temp12.v;
  CpuPArea10 := Value10;
  Value9 := 2;
  while (Value9 < 7) and (Temp13[Value9] <> 0) do
  begin
    CpuPArea11 := CpuPArea11+Chr(Temp13[Value9]);
    Inc(Value9);
  end;
  if Value8 <> 0 then
  begin
    CpuPArea12View := Chr(Value8);
  end;
  if Value7 <> 0 then
  begin
    CpuPArea13View := Chr(Value7);
  end;
  if Value6 <> 0 then
  begin
    CpuPArea14View := Chr(Value6);
  end;
  if Value5 <> 0 then
  begin
    CpuPArea15View := Chr(Value5);
  end;
  CpuPArea16 := Value4 and 1 <> 1;
  CpuPArea17 := Value4 and 2 = 2;
  CpuPArea18 := Value4 and 4 = 4;
  PbSeArea13Value := Dispatch4;
  PbSeArea12Flag := Value3 and 1 = 1;
end;

{$F-}
procedure CpuProbeUpdateCpuProbe13;
var
  Temp14: Word;
  Num2: Word;
  Num4: Word;
  Value11: Byte;
  Temp: Byte;
  Value12: Byte;
  Value13: Byte;
  Value14: Byte;
  Value: Byte;
  Value15: Byte;
  Value2: Byte;
  Value16: Byte absolute Num4;
begin
  asm
    mov ax,$CDCD
    mov bx,$FFF2
    mov cx,1
    mov dx,0
    int $25
    mov word ptr Value16,ax
  end;
  if (Num4 = 52685) and (Value2 = 205) and (Value15 = 205) and (Value = 1) and (Value14 = 0) then
  begin
    Temp14 := Value11 shl 8 + Temp;
    Num2 := Value12 shl 8 + Value13;
    Num4 := (Mem[Temp14: Num2 + 3] shl 8 + Mem[Temp14: Num2 + 2]) * 100;
    ScrArea13Word := Num4 div 10000 shl 8 + Num4 mod 10000 div 100;
  end;
end;

{$F-}
procedure ProcessCpuProbe(Arg5: Word);
begin
  asm
    mov dx,word ptr Arg5
    add dl,6
    mov al,1
    out dx,al
  end;
  inline($EB/$00);
  inline($EB/$00);
  inline($EB/$00);
  asm
    dec ax
    out dx,al
    add dl,4
    mov cx,$64
  @@Temp15:
    in al,dx
    cmp al,$AA
    je @@Temp16
    loop @@Temp15
    xor al,al
    jmp @@Temp17
  @@Temp16:
    mov al,1
  @@Temp17:
    or al,al
  end;
end;

{$F-}
function RunCpuProbe3: Word; assembler;
asm
  mov ax,$220
@@Temp18:
  push ax
  push ax
  call ProcessCpuProbe
  pop ax
  jne @@Temp19
  add al,$10
  cmp al,$70
  jne @@Temp18
  xor ax,ax
@@Temp19:
end;

{$F+}
procedure CpuProbeUpdateCpuProbe14;
begin
  ScrArea3 := RunCpuProbe3;
end;

{$F+}
procedure CpuProbeCallDos(var Arg3; var Arg4; var Arg2; var Arg);
var
  Dispatch4: TByteArray20;
  Num5: Word absolute Dispatch4;
  Temp20: TFields3 absolute Dispatch4;
  Temp21: TFields4 absolute Dispatch4;
  Temp22: TFields2 absolute Dispatch4;
  Temp23: TFields5 absolute Dispatch4;
  Temp24: TFields6 absolute Dispatch4;
  Total: Longint absolute Dispatch4;
begin
  Pointer(Arg3) := nil;
  Pointer(Arg4) := nil;
  Pointer(Arg2) := nil;
  Pointer(Arg) := nil;
  if ScrArea7Word <> 0 then
  begin
    Num5 := 18960;
    Temp20.v := 0;
    Temp21.v := 60331;
    Intr(47, Registers(Dispatch4));                                   { Call the Multiplex interrupt. }
    if Num5 = 47806 then
    begin
      Longint(Arg3) := Temp20.v + Longint(Temp22.v) shl 16;
      Longint(Arg4) := Temp23.v + Longint(Temp24.v) shl 16;
      Total := 281104;
      Intr(47, Registers(Dispatch4));
      Longint(Arg2) := Longint(Num5) * Temp21.v;
      Longint(Arg) := Longint(Temp22.v) * Temp21.v;
    end;
  end;
end;

{$F+}
procedure CpuProbeUpdateCpuProbe15;
var
  Dispatch4: TByteArray20;
  Total: Longint absolute Dispatch4;
begin
  if ScrArea9Value <> 0 then
  begin
    HyperDskUpdateHyperDsk10;
  end
  else if ScrArea7Word <> 0 then
  begin
    Total := 84496;
    Intr(47, Registers(Dispatch4));                                   { Call the Multiplex interrupt. }
  end;
end;

{$F+}
function RunCpuProbe4: Word; assembler;
asm
  mov ah,$52
  int $21
  les bx,dword ptr es:[bx+4]
  xor ax,ax
@@Temp25:
  add ax,word ptr es:[bx+4]
  cmp word ptr es:[bx],$FFFF
  je @@Temp26
  les bx,dword ptr es:[bx]
  jmp @@Temp25
@@Temp26:
end;

{$F+}
procedure CpuProbeClearCpuProbe3;
var
  Value17: Byte;
  Temp6: TByteArray21;
  Num6: Word absolute Temp6;
  Temp27: TByteArray20 absolute Temp6;
  Value18: Byte absolute Temp6;
  Temp28: TFields3 absolute Temp6;
  Temp29: TFields4 absolute Temp6;
  Temp30: TFields7 absolute Temp6;
  Temp31: TFields8 absolute Temp6;
  Temp32: TFields9 absolute Temp6;
begin
  CpuPAreaWord := Lo(CpuProbeClearBuffer2);
  if (CpuPAreaWord = 9) and (CpuPArea9Value = 0) then
  begin
    CpuPAreaWord := 8;
  end;
  CpuProbeUpdateCpuProbe13;
  Num6 := 4096;
  Intr(47, Registers(Temp27));                                        { Call the Multiplex interrupt. }
  ScrArea4Flag := Value18 = 255;
  asm
    mov ax,$F800
    mov cx,$4455
    mov dl,$45
    int $2F
    mov byte ptr Value17,al
  end;
  ScrArea5Flag := Value17 = 255;
  FillChar(Value18, 20, 0);                                           { Initialise the work area. }
  Num6 := 18961;
  Intr(47, Registers(Temp27));
  if (Num6 = 0) and (Temp28.v = 17485) then
  begin
    ScrArea6Value := 1;
  end;
  if RunHyperDsk2 <> 0 then
  begin
    ScrArea9Value := 1;
  end
  else
  begin
    Num6 := 18960;
    Temp28.v := 0;
    Temp29.v := 60331;
    Intr(47, Registers(Temp27));                                      { Call the Multiplex interrupt. }
    if Num6 = 47806 then
    begin
      ScrArea7Word := StriMessGetStriMess44(Temp30.v) shl 8 + StriMessGetStriMess44(Temp31.v);
    end;
  end;
  Num6 := 54349;
  Temp32.v := 0;
  Intr(47, Registers(Temp27));
  if Num6 = 17629 then
  begin
    ScrArea10Word := Temp28.v;
  end;
  Num6 := 31232;
  Intr(47, Registers(Temp27));                                        { Call the Multiplex interrupt. }
  if Value18 = 255 then
  begin
    ScrArea12Value := 1;
  end;
end;

{$F-}
procedure CpuProbeClearCpuProbe4;
var
  Value17: Byte;
  Temp: TByteArray7;
  Temp33: TFields3 absolute Temp;
  Temp34: TFields4 absolute Temp;
  Num7: Word absolute Temp;
  Temp35: TByteArray6 absolute Temp;
begin
  CpuProbeClearCpuProbe2;
  FillChar(PbSeArea7Value, 23, 0);                                    { Initialise the work area. }
  CpuProbeUpdateCpuProbe12(0);
  ClosArea63 := CpuPArea14Text;
  DosUArea26 := CpuPArea15Text;
  StriArea2 := CpuPArea12Text;
  StriArea3View := CpuPArea13Text;
  StriArea4Value := PbSeArea13Value;
  CpuPArea2Value := 0;
  for Value17 := 0 to 7 do
  begin
    CpuPArea2View := CpuPArea2+Chr(Mem[61440: Value17 + 65525]);
  end;
  Temp33.v := Word(StriMessGetStriMess5(Copy(CpuPArea2, 1, 2)));      { Extract the required part of the string. }
  Temp34.v := Word(StriMessGetStriMess5(Copy(CpuPArea2, 4, 2)));
  Num7 := Word(StriMessGetStriMess5(Copy(CpuPArea2, 7, 2)));
  if (DosUti31GetDosUti313(Temp35) = 0) or (Num7 = 0) then
  begin
    CpuPArea2View := 'Unknown';
  end;
end;

{$F+}
procedure CpuProbeUpdateCpuProbe16;
begin
  CpuProbeClearCpuProbe4;
end;

{$F+}
function CpuProbeClearBuffer2: Word; external;

{$F+}
procedure CpuProbeUpdateCpuProbe17; external;

procedure LinkCpuProbe; begin
ErrorAddr := @CpuProbeClearCpuProbe2;                                 { Keep the procedure addresses together. }
ErrorAddr := @CpuProbeUpdateCpuProbe13;
ErrorAddr := @ProcessCpuProbe;
ErrorAddr := @RunCpuProbe3;
ErrorAddr := @CpuProbeClearCpuProbe4;
end;
end.
