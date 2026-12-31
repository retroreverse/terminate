{ CPU detection. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit CpuProbe;
interface
uses TTypes;
procedure CpuProbeCallDos3;
function GetCpuProbe(Arg: byte): string;
procedure RunCpuProbe7(var Arg; var Arg2);
procedure RunCpuProbe;
procedure RunCpuProbe2;
procedure RunCpuProbe8;
procedure CpuProbeCallDos(var Arg; var Arg2; var Arg3; var Arg4);
procedure CpuProbeCallDos2;
function RunCpuProbe4: word;
procedure ScanCpuProbe(Arg: word);
function CpuProbeClearBuffer2: byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, HyperDsk, StrUtil, Calendar;
var
  UIFlag5Word: word absolute UIFlag5;
  UIFlag7Word: word absolute UIFlag7;
  CpuPAreaValue: byte absolute CpuPArea;
  InfoNum4Value: byte absolute InfoNum4;
  InfoFlag4View: TStr1 absolute InfoFlag4;
  InfoFlag6View: TStr1 absolute InfoFlag6;
  InfoFlag8View: TStr1 absolute InfoFlag8;
  InfoFlag10View: TStr1 absolute InfoFlag10;
  UIFlag17Word: word absolute UIFlag17;
  CpuPNumView: TByteArray6 absolute CpuPNum;
  CpuPFlag23Buffer: array[0..1] of byte absolute CpuPFlag23;
  CpuPNum4Value: byte absolute CpuPNum4;
  CpuPNum4Count: longint absolute CpuPNum4;
  CpuPNum4View: TByteArray20 absolute CpuPNum4;
  CpuPFlag31Word: word absolute CpuPFlag31;
  StrUFlagView: TStr1 absolute StrUFlag;
Num6: word absolute $0040: $0010;
{$L CpuType}
{$F-}
procedure CpuProbeClearBuffer; forward;
procedure SetCpuProbe; forward;
procedure ProcessCpuProbe(Arg: word); forward;
procedure RunCpuProbe3; forward;
{$F+}
{ Return the processor information. }
function GetCpuProbe(Arg: byte): string;
begin
  case Arg of
    0: begin
      GetCpuProbe := '8088';
    end;
    1: begin
      GetCpuProbe := '8086';
    end;
    2: begin
      GetCpuProbe := 'NEC V20';
    end;
    3: begin
      GetCpuProbe := 'NEC V30';
    end;
    4: begin
      GetCpuProbe := '80188';
    end;
    5: begin
      GetCpuProbe := '80186';
    end;
    6: begin
      GetCpuProbe := '80286';
    end;
    7: begin
      GetCpuProbe := '80386';
    end;
    8: begin
      GetCpuProbe := '80486sx';
    end;
    9: begin
      GetCpuProbe := '80486';
    end;
    10: begin
      GetCpuProbe := 'Pentium';
    end;
    else begin
      GetCpuProbe := 'Unknown';
    end;
  end;
end;
{ Call the processor information. }
procedure RunCpuProbe7(var Arg; var Arg2);
var Buf190: array[1..4] of byte; Total8: longint absolute Buf190; Buf191: array[1..4] of byte; Total9: longint absolute
Buf191; Buf192: array[1..4] of byte; Total10: longint absolute Buf192; Buf193: array[1..2] of byte; Val: byte absolute
Buf193; Num7: word absolute Buf193;
{$F-}
  { Return the processor information. }
  function GetCpuProbe2(Val2: byte): byte;
  begin
    case Val2 of
      0: begin
        GetCpuProbe2 := 165;
      end;
      1: begin
        GetCpuProbe2 := 165;
      end;
      2: begin
        GetCpuProbe2 := 25;
      end;
      3: begin
        GetCpuProbe2 := 103;
      end;
      else begin
        GetCpuProbe2 := 42;
      end;
    end;
  end;
{$F+}
{$F-}
  { Call the processor information. }
  function RunCpuProbe6: word; assembler;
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
{$F+}
{$F-}
  { Set the processor information. }
  function SetCpuProbe3: word; assembler;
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
{$F+}
begin
  if CpuPPosn<6 then begin
    Num7 := 1;
  end else begin
    if CpuPPosn<7 then begin
      Num7 := 2;
    end else begin
      if CpuPPosn<8 then begin
        Num7 := 3;
      end else begin
        Num7 := 4;
      end;
    end;
  end;
  if Num7<3 then begin
    Total8 := RunCpuProbe6;
  end else begin
    Total8 := SetCpuProbe3;
  end;
  Total9 := GetCpuProbe2(Val) * 20;
  Total10 := (Total9 * 119318) div Total8;
  word(Arg) := Total10 div 100000;
  word(Arg2) := ((Total10 mod 100000) + 500) div 1000;
end;
{$F-}
{ Initialise the work area. }
procedure CpuProbeClearBuffer;
begin
  fillchar(CpuPFlag2, 7, 0);
  CpuPFlag2 := (Num6 and 57344) shr 14;
  CpuPFlag3 := byte((Num6 and 8192)<>0);
  CpuPFlag4 := byte((Num6 and 4096)<>0);
  CpuPFlag5 := (Num6 and 3584) shr 9;
  CpuPFlag6 := byte((Num6 and 1)=1);
  CpuPFlag7 := ((Num6 and 192) shr 6) + 1;
  CpuPFlag8 := byte((Num6 and 2)=2);
end;
{$F+}
{ Call the processor information. }
procedure RunCpuProbe;
label Branch;
begin
  if CpuPPosn<8 then begin
    exit;
  end;
  asm
    cli
    db $0F,$09
    db $0F,$20,$C0
    db $66,$25,$FF,$FF,$FF,$9F
    db $0F,$22,$C0
  end;
  goto Branch;
  Branch: ;
  asm
    sti
  end;
end;
{ Call the processor information. }
procedure RunCpuProbe2;
label Branch2;
begin
  if CpuPPosn<8 then begin
    exit;
  end;
  asm
    cli
    db $0F,$20,$C0
    db $66,$0D,$00,$00,$00,$60
    db $0F,$22,$C0
    db $0F,$09
  end;
  goto Branch2;
  Branch2: ;
  asm
    sti
  end;
end;
{ Scan the processor information. }
procedure ScanCpuProbe(Arg: word);
begin
  CpuPNum4 := 14336;
  CpuPNum9 := dseg;
  CpuPNum6 := ofs(CpuPFlag23);
  msdos(Registers(CpuPNum4View));
  InfoNum4 := CpuPFlag31Word;
  CpuPFlag9 := CpuPFlag23;
  CpuPFlag22 := 2;
  while (CpuPFlag22<7) and (CpuPFlag23Buffer[CpuPFlag22]<>0) do begin
    CpuPArea2 := CpuPArea2+chr(CpuPFlag23Buffer[CpuPFlag22]);
    inc(CpuPFlag22);
  end;
  if CpuPFlag24<>0 then begin
    InfoFlag4View := chr(CpuPFlag24);
  end;
  if CpuPFlag25<>0 then begin
    InfoFlag6View := chr(CpuPFlag25);
  end;
  if CpuPFlag26<>0 then begin
    InfoFlag8View := chr(CpuPFlag26);
  end;
  if CpuPFlag27<>0 then begin
    InfoFlag10View := chr(CpuPFlag27);
  end;
  CpuPFlag10 := byte((CpuPFlag28 and 1)<>1);
  CpuPFlag11 := byte((CpuPFlag28 and 2)=2);
  CpuPFlag12 := byte((CpuPFlag28 and 4)=4);
  CpuPFlag13 := CpuPFlag29;
  InfoFlag12 := byte((CpuPFlag30 and 1)=1);
end;
{$F-}
{ Set the processor information. }
procedure SetCpuProbe;
var
  Buf194: array[1..2] of byte;
  Temp: word absolute Buf194;
  Buf190: array[1..2] of byte;
  Num8: word absolute Buf190;
  Buf195: array[1..2] of byte;
  Num9: word absolute Buf195;
begin
  asm
    mov ax,$CDCD
    mov bx,$2690
    mov cx,1
    mov dx,0
    int $25
    mov Num9,ax
  end;
  if (Num9=52685) and (CpuPFlag14=205) and (CpuPFlag15=205) and (CpuPFlag16=1) and (CpuPFlag17=0) then begin
    Temp := (CpuPFlag21 * 256) + CpuPFlag20;
    Num8 := (CpuPFlag19 * 256) + CpuPFlag18;
    Num9 := (((mem[Temp: Num8 + 3]) * 256) + (mem[Temp: Num8 + 2])) * 100;
    UIFlag17Word := ((Num9 div 10000) * 256) + ((Num9 mod 10000) div 100);
  end;
end;
{$F+}
{$F-}
{ Process the processor information. }
procedure ProcessCpuProbe(Arg: word);
begin
  asm
    mov dx,Arg
    add dl,6
    mov al,1
    out dx,al
    jmp @ContinueA
  @ContinueA: jmp @ContinueB
  @ContinueB: jmp @CountDownC
  @CountDownC: dec ax
    out dx,al
    add dl,4
    mov cx,$64
  @ReadPortD: in al,dx
    cmp al,$AA
    je @StepE
    loop @ReadPortD
    xor al,al
    jmp @TestBitsF
  @StepE: mov al,1
  @TestBitsF: or al,al
  end;
end;
{$F+}
{$F-}

{ Call the processor information. }
procedure RunCpuProbe3; assembler;
asm
    mov ax,$220
@next:
    push ax
    push ax
    call ProcessCpuProbe
    pop ax
    jne @found
    add al,$10
    cmp al,$70
    jne @next
    xor ax,ax
@found:
end;
{$F+}
{ Call the processor information. }
procedure RunCpuProbe8;
begin
  asm
    call RunCpuProbe3
    mov UINum,ax
  end;
end;
{ Call the Multiplex interrupt. }
procedure CpuProbeCallDos(var Arg; var Arg2; var Arg3; var Arg4);
begin
  longint(Arg) := 0;
  longint(Arg2) := 0;
  longint(Arg3) := 0;
  longint(Arg4) := 0;
  if UIFlag5Word<>0 then begin
    CpuPNum4 := 18960;
    CpuPFlag31Word := 0;
    CpuPNum5 := 60331;
    intr(47, Registers(CpuPNum4View));
    if CpuPNum4=47806 then begin
      longint(Arg) := CpuPFlag31Word + (longint(CpuPNum6) shl 16);
      longint(Arg2) := CpuPNum7 + (longint(CpuPNum8) shl 16);
      CpuPNum4Count := 281104;
      intr(47, Registers(CpuPNum4View));
      longint(Arg3) := longint(CpuPNum4) * CpuPNum5;
      longint(Arg4) := longint(CpuPNum6) * CpuPNum5;
    end;
  end;
end;
{ Call the Multiplex interrupt. }
procedure CpuProbeCallDos2;
begin
  if CpuPFlag<>0 then begin
    RunHyperDsk10;
  end else begin
    if UIFlag5Word<>0 then begin
      CpuPNum4Count := 84496;
      intr(47, Registers(CpuPNum4View));
    end;
  end;
end;

{ Call the processor information. }
function RunCpuProbe4: word; assembler;
asm
    mov ah,$52
    int $21
    les bx,dword ptr es:[bx+4]
    xor ax,ax
@table:
    add ax,word ptr es:[bx+4]
    cmp word ptr es:[bx],$FFFF
    je @last
    les bx,dword ptr es:[bx]
    jmp @table
@last:
end;
{ Initialise the work area. }
procedure CpuProbeCallDos3;
begin
  CpuPPosn := CpuProbeClearBuffer2;
  if (CpuPPosn=9) and (CpuPFlag8=0) then begin
    CpuPPosn := 8;
  end;
  fillchar(CpuPFlag23, 36, 0);
  SetCpuProbe;
  CpuPNum4 := 4096;
  intr(47, Registers(CpuPNum4View));
  UIFlag2 := byte(CpuPNum4Value=255);
  asm
    mov ax,$F800
    mov cx,$4455
    mov dl,$45
    int $2F
    mov CpuPFlag22,al
  end;
  UIFlag3 := byte(CpuPFlag22=255);
  fillchar(CpuPNum4Value, 20, 0);
  CpuPNum4 := 18961;
  intr(47, Registers(CpuPNum4View));
  if (CpuPNum4=0) and (CpuPFlag31Word=17485) then begin
    UIFlag4 := 1;
  end;
  if RunHyperDsk2<>0 then begin
    CpuPFlag := 1;
  end else begin
    CpuPNum4 := 18960;
    CpuPFlag31Word := 0;
    CpuPNum5 := 60331;
    intr(47, Registers(CpuPNum4View));
    if CpuPNum4=47806 then begin
      UIFlag5Word := (GetStrUtil16(CpuPFlag34) * 256) + GetStrUtil16(CpuPFlag33);
    end;
  end;
  CpuPNum4 := 54349;
  CpuPFlag32 := 0;
  intr(47, Registers(CpuPNum4View));
  if CpuPNum4=17629 then begin
    UIFlag7Word := CpuPFlag31Word;
  end;
  CpuPNum4 := 31232;
  intr(47, Registers(CpuPNum4View));
  if CpuPNum4Value=255 then begin
    UIFlag9 := 1;
  end;
end;
function CpuProbeClearBuffer2: byte; external;
begin
  CpuProbeClearBuffer;
  fillchar(InfoNum4Value, 23, 0);
  ScanCpuProbe(0);
  MenuArea := InfoFlag8View;
  MenuArea2 := InfoFlag10View;
  StrUArea := InfoFlag4View;
  StrUFlagView := InfoFlag6View;
  WinPFlag16 := CpuPFlag13;
  CpuPPosn := -1;
  CpuPAreaValue := 0;
  for CpuPFlag22 := 0 to 7 do begin
    CpuPArea := CpuPArea+chr(mem[61440: integer(CpuPFlag22) + (-11)]);
  end;
  CpuPNum2 := LeadingNumber(copy(CpuPArea, 1, 2));
  CpuPNum3 := LeadingNumber(copy(CpuPArea, 4, 2));
  CpuPNum := LeadingNumber(copy(CpuPArea, 7, 2));
  if (ValidDate(CpuPNumView)=0) or (CpuPNum=0) then begin
    CpuPArea := 'Unknown';
  end;
end.
