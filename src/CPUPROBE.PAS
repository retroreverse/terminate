{ CPU detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit CpuProbe;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure CpuProbeCallDos3;
procedure RunCpuProbe;
procedure RunCpuProbe2;
procedure SetCpuProbe2;
procedure CpuProbeCallDos(var Arg; var Arg2; var Arg3; var Arg4);
procedure CpuProbeCallDos2;
function RunCpuProbe4: integer;
implementation
uses HyperDsk, StrUtil, Calendar;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  PDataView=^TDataView;
var
  CpuPBuf3Buffer: array[0..65519] of byte absolute CpuPBuf3;
  CpuPBuf3Buffer2: array[0..65519] of char absolute CpuPBuf3;
  UINum3Value: byte absolute UINum3;
  UINum4Value: byte absolute UINum4;
  UINum5Value: byte absolute UINum5;
  CpuPBufValue: byte absolute CpuPBuf;
  CpuPFlagValue: byte absolute CpuPFlag;
  CpuPFlag4Value: byte absolute CpuPFlag4;
  CpuPFlag6Value: byte absolute CpuPFlag6;
  CpuPNum2Value: byte absolute CpuPNum2;
  InfoNum3Value: byte absolute InfoNum3;
  CpuPFlag7Value: byte absolute CpuPFlag7;
  InfoNum4Value: byte absolute InfoNum4;
  CpuPFlag15Value: byte absolute CpuPFlag15;
  CpuPFlag16Value: byte absolute CpuPFlag16;
  CpuPFlag17Value: byte absolute CpuPFlag17;
  CpuPFlag18Value: byte absolute CpuPFlag18;
  CpuPFlag19Value: byte absolute CpuPFlag19;
  CpuPFlag20Value: byte absolute CpuPFlag20;
  CpuPFlag21Value: byte absolute CpuPFlag21;
  CpuPFlag22Value: byte absolute CpuPFlag22;
  CpuPNum3Value: byte absolute CpuPNum3;
  CpuPBuf3Value: byte absolute CpuPBuf3;
  CpuPNum7Value: byte absolute CpuPNum7;
  CpuPNum8Value: byte absolute CpuPNum8;
  CpuPNum9Value: byte absolute CpuPNum9;
  CpuPNum10Value: byte absolute CpuPNum10;
  CpuPFlag23Value: byte absolute CpuPFlag23;
  CpuPFlag24Value: byte absolute CpuPFlag24;
  CpuPBuf4Value: byte absolute CpuPBuf4;
  CpuPNum11Value: byte absolute CpuPNum11;
  CpuPFlag26Value: byte absolute CpuPFlag26;
  CpuPFlag27Value: byte absolute CpuPFlag27;
  CpuPFlag28Value: byte absolute CpuPFlag28;
  UserNumValue: byte absolute UserNum;
  CpuPNum7Ch: char absolute CpuPNum7;
  CpuPNum8Ch: char absolute CpuPNum8;
  CpuPNum9Ch: char absolute CpuPNum9;
  CpuPNum10Ch: char absolute CpuPNum10;
  UINum2Index: integer absolute UINum2;
  UIFlag5Index: integer absolute UIFlag5;
  UIFlag7Index: integer absolute UIFlag7;
  CpuPNumIndex: integer absolute CpuPNum;
  InfoNum3Index: integer absolute InfoNum3;
  CpuPNum4Index: integer absolute CpuPNum4;
  CpuPNum5Index: integer absolute CpuPNum5;
  CpuPNum6Index: integer absolute CpuPNum6;
  CpuPNum11Index: integer absolute CpuPNum11;
  CpuPFlag25Index: integer absolute CpuPFlag25;
  UIFlag3Flag: boolean absolute UIFlag3;
  UIFlag4Flag: boolean absolute UIFlag4;
  CpuPFlag2Flag: boolean absolute CpuPFlag2;
  CpuPFlag3Flag: boolean absolute CpuPFlag3;
  CpuPFlag5Flag: boolean absolute CpuPFlag5;
  CpuPNum2Flag: boolean absolute CpuPNum2;
  CpuPFlag12Flag: boolean absolute CpuPFlag12;
  CpuPFlag13Flag: boolean absolute CpuPFlag13;
  CpuPFlag14Flag: boolean absolute CpuPFlag14;
  InfoFlag5Flag: boolean absolute InfoFlag5;
  CpuPFlag8View: TStr1 absolute CpuPFlag8;
  CpuPFlag9View: TStr1 absolute CpuPFlag9;
  CpuPFlag10View: TStr1 absolute CpuPFlag10;
  CpuPFlag11View: TStr1 absolute CpuPFlag11;
  MenuNumView: TStr1 absolute MenuNum;
  MenuNum2View: TStr1 absolute MenuNum2;
  StrUNumView: TStr1 absolute StrUNum;
  StrUFlagView: TStr1 absolute StrUFlag;
  CpuPBufText: string absolute CpuPBuf;
  CpuPBuf2Text: string absolute CpuPBuf2;
  CpuPFlag8Text: string absolute CpuPFlag8;
  CpuPFlag9Text: string absolute CpuPFlag9;
  CpuPFlag10Text: string absolute CpuPFlag10;
  CpuPFlag11Text: string absolute CpuPFlag11;
  CpuPBuf2View: TStr4 absolute CpuPBuf2;
  CpuPBufView: TStr8 absolute CpuPBuf;
  CpuPNumWord: word absolute CpuPNum;
  UIFlag19Word: word absolute UIFlag19;
  CpuPNum11Word: word absolute CpuPNum11;
  CpuPFlag25Word: word absolute CpuPFlag25;
  CpuPNum12Word: word absolute CpuPNum12;
  CpuPNum13Word: word absolute CpuPNum13;
  CpuPNum14Word: word absolute CpuPNum14;
  CpuPNum15Word: word absolute CpuPNum15;
  CpuPLongWord: word absolute CpuPLong;
  CpuPNum11View: TByteArray20 absolute CpuPNum11;
  CpuPNum4View: TByteArray6 absolute CpuPNum4;
var
  Idx: integer absolute $40: $10;
  Num7: word absolute $40: $10;
{$F+}
{$F-}procedure CpuProbeClearBuffer; forward; {$F+}
procedure ScanCpuProbe(Arg4: integer); forward;
{$F-}procedure SetCpuProbe; forward; {$F+}
{$F-}procedure ProcessCpuProbe(Arg5: integer); forward; {$F+}
{$F-}function RunCpuProbe3: integer; forward; {$F+}
function RunCpuProbe5: byte; external;
{$F-}
{ Initialise the work area. }
procedure CpuProbeClearBuffer;
begin
  fillchar(CpuPFlagValue, 7, 0);
  CpuPFlagValue := ((Num7 and 57344) shr 14);
  CpuPFlag2Flag := ((Idx and 8192)<>0);
  CpuPFlag3Flag := ((Idx and 4096)<>0);
  CpuPFlag4Value := ((Num7 and 3584) shr 9);
  CpuPFlag5Flag := ((Idx and 1)=1);
  CpuPFlag6Value := (((Num7 and 192) shr 6) + 1);
  CpuPNum2Flag := ((Idx and 2)=2);
end;
{$F+}
{ Call the processor information. }
procedure RunCpuProbe;
begin
  if CpuPNumIndex<8 then exit;
  inline($FA/
    $0F/$09/
    $0F/$20/$C0/
    $66/$25/$FF/$FF/$FF/$9F/
    $0F/$22/$C0/
    $EB/$00/
    $FB);
end;
{ Call the processor information. }
procedure RunCpuProbe2;
begin
  if CpuPNumIndex<8 then exit;
  inline($FA/
    $0F/$20/$C0/
    $66/$0D/$00/$00/$00/$60/
    $0F/$22/$C0/
    $0F/$09/
    $EB/$00/
    $FB);
end;
{ Scan the processor information. }
procedure ScanCpuProbe(Arg4: integer);
begin
  CpuPNum11Index := 14336;
  CpuPLongWord := dseg;
  CpuPNum13Word := ofs(CpuPBuf3Value);
  msdos(Registers(CpuPNum11View));
  InfoNum3Index := CpuPFlag25Index;
  CpuPFlag7Value := CpuPBuf3Value;
  CpuPNum3Value := 2;
  while ((CpuPNum3Value<7) and (CpuPBuf3Buffer[CpuPNum3Value]<>0)) do
  begin
    CpuPBuf2View := CpuPBuf2Text+CpuPBuf3Buffer2[CpuPNum3Value];
    inc(CpuPNum3Value);
  end;
  if (CpuPNum7Value<>0) then
    CpuPFlag8View := CpuPNum7Ch;
  if (CpuPNum8Value<>0) then
    CpuPFlag9View := CpuPNum8Ch;
  if (CpuPNum9Value<>0) then
    CpuPFlag10View := CpuPNum9Ch;
  if (CpuPNum10Value<>0) then
    CpuPFlag11View := CpuPNum10Ch;
  CpuPFlag12Flag := ((CpuPFlag23Value and 1)<>1);
  CpuPFlag13Flag := ((CpuPFlag23Value and 2)=2);
  CpuPFlag14Flag := ((CpuPFlag23Value and 4)=4);
  InfoNum4Value := CpuPFlag24Value;
  InfoFlag5Flag := ((CpuPBuf4Value and 1)=1);
end;
{$F-}
{ Set the processor information. }
procedure SetCpuProbe;
var Idx2: integer;
  Idx3: integer;
  Num8: word;
  Idx4: integer absolute Num8;
begin
  asm
    mov ax,52685
    mov bx,16806
    mov cx,1
    mov dx,0
    int 37
    mov word ptr Num8,ax
end;
  if ((word(Idx4)=52685) and ((CpuPFlag15Value=205) and ((CpuPFlag16Value=205) and ((CpuPFlag17Value=1) and (
  CpuPFlag18Value=0))))) then
  begin
    Idx2 := ((CpuPFlag22Value * 256) + CpuPFlag21Value);
    Idx3 := ((CpuPFlag20Value * 256) + CpuPFlag19Value);
    Idx4 := (((mem[Idx2: (Idx3 + 3)] * 256) + mem[Idx2: (Idx3 + 2)]) * 100);
    UIFlag19Word := (((Num8 div 10000) * 256) + ((Num8 mod 10000) div 100));
  end;
end;
{$F+}
{$F-}
{ Process the processor information. }
procedure ProcessCpuProbe(Arg5: integer);
assembler;
asm
    mov dx,Arg5
    add dl,6
    mov al,1
    out dx,al
    jmp @1
@1: jmp @2
@2: jmp @3
@3: dec ax
    out dx,al
    add dl,4
    mov cx,100
@4: in al,dx
    cmp al,0AAh
    je @5
    loop @4
    xor al,al
    jmp @6
@5: mov al,1
@6: or al,al
end;
{$F+}
{$F-}
{ Call the processor information. }
function RunCpuProbe3: integer;
assembler;
asm
    mov ax,220h
@1: push ax
    push ax
    call ProcessCpuProbe
    pop ax
    jne @2
    add al,10h
    cmp al,70h
    jne @1
    xor ax,ax
@2:
end;
{$F+}
{ Set the processor information. }
procedure SetCpuProbe2;
begin
  UINum2Index := RunCpuProbe3;
end;
{ Call the Multiplex interrupt. }
procedure CpuProbeCallDos(var Arg; var Arg2; var Arg3; var Arg4);
begin
  longint(Arg) := 0;
  longint(Arg2) := 0;
  longint(Arg3) := 0;
  longint(Arg4) := 0;
  if (UIFlag5Index<>0) then
  begin
    CpuPNum11Index := 18960;
    CpuPFlag25Index := 0;
    CpuPNum12Word := 60331;
    intr(47, Registers(CpuPNum11View));
    if (word(CpuPNum11Index)=47806) then
    begin
      longint(Arg) := (CpuPFlag25Word + (longint(CpuPNum13Word) shl 16));
      longint(Arg2) := (CpuPNum14Word + (longint(CpuPNum15Word) shl 16));
      CpuPNum11Index := 18960;
      CpuPFlag25Index := 4;
      intr(47, Registers(CpuPNum11View));
      longint(Arg3) := (longint(CpuPNum11Word) * CpuPNum12Word);
      longint(Arg4) := (longint(CpuPNum13Word) * CpuPNum12Word);
    end;
  end;
end;
{ Call the Multiplex interrupt. }
procedure CpuProbeCallDos2;
begin
  if (UINum4Value<>0) then
    RunHyperDsk6
  else
  begin
    if (UIFlag5Index<>0) then
    begin
      CpuPNum11Index := 18960;
      CpuPFlag25Index := 1;
      intr(47, Registers(CpuPNum11View));
    end;
  end;
end;
{ Call the processor information. }
function RunCpuProbe4: integer;
assembler;
asm
    mov ah,52h
    int 21h
    les bx,es:[bx+4]
    xor ax,ax
@1: add ax,es:[bx+4]
    cmp word ptr es:[bx],0FFFFh
    je @2
    les bx,es:[bx]
    jmp @1
@2:
end;
{ Initialise the work area. }
procedure CpuProbeCallDos3;
begin
  CpuPNumIndex := RunCpuProbe5;
  if ((CpuPNumIndex=8) and (CpuPNum2Value<>0)) then
    CpuPNumIndex := 9;
  fillchar(CpuPBuf3Value, 36, 0);
  SetCpuProbe;
  CpuPNum11Index := 4096;
  intr(47, Registers(CpuPNum11View));
  UIFlag3Flag := (CpuPNum11Value=255);
  asm
    mov ax,63488
    mov cx,17493
    mov dl,69
    int 47
    mov byte ptr CpuPNum3Value,al
end;
  UIFlag4Flag := (CpuPNum3Value=255);
  fillchar(CpuPNum11Value, 20, 0);
  CpuPNum11Index := 18961;
  intr(47, Registers(CpuPNum11View));
  if ((CpuPNum11Index=0) and (CpuPFlag25Index=17485)) then
    UINum3Value := 1;
  if (RunHyperDsk2<>0) then
    UINum4Value := 1
  else
  begin
    CpuPNum11Index := 18960;
    CpuPFlag25Index := 0;
    CpuPNum12Word := 60331;
    intr(47, Registers(CpuPNum11View));
    if (word(CpuPNum11Index)=47806) then
      UIFlag5Index := ((GetStrUtil16(CpuPFlag28Value) * 256) + GetStrUtil16(CpuPFlag27Value));
  end;
  CpuPNum11Word := 54349;
  CpuPFlag26Value := 0;
  intr(47, Registers(CpuPNum11View));
  if (CpuPNum11Index=17629) then
    UIFlag7Index := CpuPFlag25Index;
  CpuPNum11Index := 31232;
  intr(47, Registers(CpuPNum11View));
  if (CpuPNum11Value=255) then
    UINum5Value := 1;
end;
{$L CpuType.OBJ}
begin
  CpuProbeClearBuffer;
  fillchar(InfoNum3Value, 23, 0);
  ScanCpuProbe(0);
  MenuNumView := CpuPFlag10Text;
  MenuNum2View := CpuPFlag11Text;
  StrUNumView := CpuPFlag8Text;
  StrUFlagView := CpuPFlag9Text;
  UserNumValue := InfoNum4Value;
  CpuPNumWord := 65535;
  CpuPBufValue := 0;
  for CpuPNum3Value := 0 to 7 do
    CpuPBufView := CpuPBufText+char(mem[61440: (CpuPNum3Value + 65525)]);
  CpuPNum5Index := StrUtilParseNumber(copy(CpuPBufText, 1, 2));
  CpuPNum6Index := StrUtilParseNumber(copy(CpuPBufText, 4, 2));
  CpuPNum4Index := StrUtilParseNumber(copy(CpuPBufText, 7, 2));
  if ((not ValidDate(CpuPNum4View)) or (CpuPNum4Index=0)) then
    CpuPBufView := 'Unknown';
end.
