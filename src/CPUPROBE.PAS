{ CPU detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CpuProbe;
interface
uses Imports;
function CpuProbeClearBuffer2: byte;
function GetCpuProbe(Arg: byte): string;
procedure RunCpuProbe7(var Arg2; var Arg);
procedure RunCpuProbe;
procedure RunCpuProbe2;
procedure ScanCpuProbe(Arg: word);
procedure CpuProbeUpdateCpuProbe18;
procedure CpuProbeCallDos(var Arg3; var Arg4; var Arg2; var Arg);
procedure CpuProbeUpdateCpuProbe19;
function RunCpuProbe4: word;
procedure CpuProbeClearCpuProbe3;
procedure CpuProbeUpdateCpuProbe20;
implementation
{ Leave state unchanged; this entry has an empty body. }
function CpuProbeClearBuffer2: byte;
begin end;
procedure CpuProbeClearBuffer; near; forward;
procedure SetCpuProbe; near; forward;
procedure ProcessCpuProbe(Arg5: word); near; forward;
function RunCpuProbe3: word; near; forward;
procedure CpuProbeClearCpuProbe5; near; forward;

{ Dispatch on Arg. }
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
  else
    GetCpuProbe := 'Unknown';
  end;
end;


{ Update Temp. }
procedure RunCpuProbe7(var Arg2; var Arg);
var
  Num: longint;
  Num2: longint;
  Temp: longint;  { temp }
  Value: word;
  Value2: byte absolute Value;

  { Dispatch on Arg6. }
  function GetCpuProbe2(Arg6: byte): byte; near;

  begin
    case Arg6 of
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
    else
      GetCpuProbe2 := 42;
    end;
  end;


  { Write to the hardware I/O port from assembly. }
  function RunCpuProbe6: word; near; assembler;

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


  { Update Temp. }
  function SetCpuProbe3: word; near; assembler;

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
      db $66,$B8,0,0,0,$80
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      db $66,$F,$BC,$C8
      in al,$42
      mov ah,al
      in al,$42
      xchg al,ah
      neg ax
      sti
    end;


begin
  if ScrArea5<6 then begin
    Value := 1;
  end else if ScrArea5<7 then begin
    Value := 2;
  end else if ScrArea5<8 then begin
    Value := 3;
  end else begin
    Value := 4;
  end;
  if Value<3 then begin
    Num := RunCpuProbe6;
  end else begin
    Num := SetCpuProbe3;
  end;
  Num2 := GetCpuProbe2(Value2)*20;
  Temp := Num2*119318 div Num;
  word(Arg2) := Temp div 100000;
  word(Arg) := (Temp mod 100000+500) div 1000;
end;


{ Fill the buffer at CpuPArea3. }
procedure CpuProbeClearBuffer;

begin
  fillchar(CpuPArea3, 7, 0);                                          { Initialise the work area. }
  CpuPArea3 := EquipmentFlags and 57344 shr 14;
  CpuPArea4 := EquipmentFlags and 8192<>0;
  CpuPArea5 := EquipmentFlags and 4096<>0;
  CpuPArea6 := EquipmentFlags and 3584 shr 9;
  CpuPArea7 := EquipmentFlags and 1=1;
  CpuPArea8 := EquipmentFlags and 192 shr 6+1;
  CpuPArea9 := EquipmentFlags and 2=2;
end;


{ Test ScrArea5<8 before continuing. }
procedure RunCpuProbe;
label Branch;

begin
  if ScrArea5<8 then begin
    exit;
  end;
  asm
    cli
    db $F,9
    db $F,$20,$C0
    db $66,$25,$FF,$FF,$FF,$9F
    db $F,$22,$C0
  end;
  goto Branch;
Branch:
  asm
    sti
  end;
end;


{ Test ScrArea5<8 before continuing. }
procedure RunCpuProbe2;
label Branch2;

begin
  if ScrArea5<8 then begin
    exit;
  end;
  asm
    cli
    db $F,$20,$C0
    db $66,$D,0,0,0,$60
    db $F,$22,$C0
    db $F,9
  end;
  goto Branch2;
Branch2:
  asm
    sti
  end;
end;


{ Update PbSeArea7, CpuPArea10, CpuPArea11 and call MsDos. }
procedure ScanCpuProbe(Arg: word);
var
  Num3: TByteArray18;
  Value3: byte;
  Num4: byte;
  Value4: byte;
  Num5: TByteArray1;
  Letter: char;  { letter }
  Temp2: TByteArray1;  { temp2 }
  Letter2: char;  { letter2 }
  Temp3: TByteArray1;  { temp3 }
  Letter3: char;  { letter3 }
  Temp4: TByteArray1;  { temp4 }
  Letter4: char;  { letter4 }
  Temp5: TStr6;  { temp5 }
  Value5: byte;
  Temp6: TByteArray5;  { temp6 }
  Num6: word;
  Temp7: TByteArray6;  { temp7 }
  Num7: word;
  Temp8: TByteArray2;  { temp8 }
  Num8: word;
  Num9: word;
  Value6: byte absolute Temp5;
  Temp9: TCharArray7 absolute Temp5;

begin
  Num9 := 14336;
  Num6 := sseg;
  Num7 := ofs(Value6);
  MsDos(Num9);
  PbSeArea7 := Num8;
  CpuPArea10 := Value6;
  Value5 := 2;
  while (Value5<7) and (Temp9[Value5]<>#0) do begin
    CpuPArea11 := CpuPArea11+Temp9[Value5];
    inc(Value5);
  end;
  if Letter4<>#0 then begin
    CpuPArea12 := Letter4;
  end;
  if Letter3<>#0 then begin
    CpuPArea13 := Letter3;
  end;
  if Letter2<>#0 then begin
    CpuPArea14 := Letter2;
  end;
  if Letter<>#0 then begin
    CpuPArea15 := Letter;
  end;
  CpuPArea16 := Value4 and 1<>1;
  CpuPArea17 := Value4 and 2=2;
  CpuPArea18 := Value4 and 4=4;
  CpuPArea19 := Num4;
  PbSeArea12 := Value3 and 1=1;
end;


{ Update Temp10, DgroArea45. }
procedure SetCpuProbe;
var
  Temp10: word;  { temp10 }
  Num: word;
  Num10: word;
  Value7: byte;
  Num2: byte;
  Value8: byte;
  Num11: byte;
  Value9: byte;
  Temp: byte;  { temp }
  Value10: byte;
  Value: byte;

begin
  asm
    mov ax,$CDCD
    mov bx,$FFF2
    mov cx,1
    mov dx,0
    int $25
    mov word ptr Num10,ax
  end;
  if (Num10=52685) and ((Value=205) and ((Value10=205) and ((Temp=1) and (Value9=0)))) then begin
    Temp10 := Value7*256+Num2;
    Num := Value8*256+Num11;
    Num10 := (mem[Temp10: Num+3]*256+mem[Temp10: Num+1+1])*100;
    DgroArea45 := Num10 div 10000*256+Num10 mod 10000 div 100;
  end;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ProcessCpuProbe(Arg5: word);

begin
end;


{ Leave state unchanged; this entry has an empty body. }
function RunCpuProbe3: word;

begin
end;


{ Update ScrArea4. }
procedure CpuProbeUpdateCpuProbe18;

begin
  ScrArea4 := RunCpuProbe3;
end;


{ Update Temp12.f, Temp11 and call Intr. }
procedure CpuProbeCallDos(var Arg3; var Arg4; var Arg2; var Arg);
var
  Num10: TByteArray6;
  Num2: word;
  Num11: word;
  Temp: TByteArray2;  { temp }
  Value: word;
  Temp11: word;  { temp11 }
  Num4: longint;
  Num12: word absolute Num4;
  Temp12: TFields absolute Num4;

begin
  longint(Arg3) := 0;
  longint(Arg4) := 0;
  longint(Arg2) := 0;
  longint(Arg) := 0;
  if CpuPArea<>0 then begin
    Num12 := 18960;
    Temp12.f := 0;
    Temp11 := 60331;
    Intr(47, Num12);                                                  { Call the Multiplex interrupt. }
    if Num12=47806 then begin
      longint(Arg3) := Temp12.f+longint(Value) shl 16;
      longint(Arg4) := Num11+longint(Num2) shl 16;
      Num4 := 281104;
      Intr(47, Num12);
      longint(Arg2) := longint(Num12)*Temp11;
      longint(Arg) := longint(Value)*Temp11;
    end;
  end;
end;


{ Call HyperDskUpdateHyperDsk14 and Intr. }
procedure CpuProbeUpdateCpuProbe19;
var
  Temp11: TByteArray16;  { temp11 }
  Num4: longint;

begin
  if CpuPArea2<>0 then begin
    HyperDskUpdateHyperDsk14;
  end else if CpuPArea<>0 then begin
    Num4 := 84496;
    Intr(47, Num4);                                                   { Call the Multiplex interrupt. }
  end;
end;


{ Walk the DOS data structures returned by interrupt 21h function 52h. }
function RunCpuProbe4: word; assembler;

  asm
    mov ah,$52
    int $21
    les bx,dword ptr es:[bx+4]
    xor ax,ax
  @Branch1:
    add ax,word ptr es:[bx+4]
    cmp word ptr es:[bx],$FFFF
    je @Branch2
    les bx,dword ptr es:[bx]
    jmp @Branch1
  @Branch2:
  end;


{ Fill the buffer at Num5. }
procedure CpuProbeClearCpuProbe3;
var
  Value11: byte;
  Temp: TByteArray11;  { temp }
  Value10: byte;
  Value: byte;
  Temp11: TByteArray2;  { temp11 }
  Num3: word;
  Num4: word;
  Num5: word;
  Value12: byte absolute Num5;
  Temp12: TFields2 absolute Num4;

begin
  ScrArea5 := CpuProbeClearBuffer2;
  if (ScrArea5=9) and not CpuPArea9 then begin
    ScrArea5 := 8;
  end;
  SetCpuProbe;
  Num5 := 4096;
  Intr(47, Num5);                                                     { Call the Multiplex interrupt. }
  DgroArea35 := Value12=255;
  asm
    mov ax,$F800
    mov cx,$4455
    mov dl,$45
    int $2F
    mov byte ptr Value11,al
    cmp byte ptr Value11,$FF
    mov al,0
    jne @Branch3
    inc ax
  @Branch3:
    mov byte ptr DgroArea36,al
  end;
  fillchar(Num5, 20, 0);                                              { Initialise the work area. }
  Num5 := 18961;
  Intr(47, Num5);
  if (Num5=0) and (Num4=17485) then begin
    DgroArea37 := 1;
  end;
  if RunHyperDsk2 then begin
    CpuPArea2 := 1;
  end else begin
    Num5 := 18960;
    Num4 := 0;
    Num3 := 60331;
    Intr(47, Num5);                                                   { Call the Multiplex interrupt. }
    if Num5=47806 then begin
      CpuPArea := GetStrUtil16(Value10)*256+GetStrUtil16(Value);
    end;
  end;
  Num5 := 54349;
  Temp12.f := 0;
  Intr(47, Num5);
  if Num5=17629 then begin
    DgroArea41 := Num4;
  end;
  Num5 := 31232;
  Intr(47, Num5);                                                     { Call the Multiplex interrupt. }
  if Value12=255 then begin
    DgroArea43 := 1;
  end;
end;


{ Fill the buffer at PbSeArea7. }
procedure CpuProbeClearCpuProbe5;
var
  Value11: byte;
  Temp10: TByteArray1;  { temp10 }
  Num: word;
  Num10: word;
  Num2: word;
  Temp13: TByteArray6 absolute Num2;

begin
  CpuProbeClearBuffer;
  fillchar(PbSeArea7, 23, 0);                                         { Initialise the work area. }
  ScanCpuProbe(0);
  NodeArea7 := CpuPArea14;
  MenuArea2 := CpuPArea15;
  StrUArea := CpuPArea12;
  WinPArea19 := CpuPArea13;
  WinPArea21 := CpuPArea19;
  ScrArea13 := 0;
  for Value11 := 0 to 7 do begin
    ScrArea13View := ScrArea13View+char(mem[61440: Value11+65525]);
  end;
  Num10 := LeadingNumber(copy(ScrArea13View, 1, 2));                  { Extract the required part of the string. }
  Num := LeadingNumber(copy(ScrArea13View, 4, 2));
  Num2 := LeadingNumber(copy(ScrArea13View, 7, 2));
  if not ValidDate(Temp13) or (Num2=0) then begin
    ScrArea13View := 'Unknown';
  end;
end;


{ Call CpuProbeClearCpuProbe5. }
procedure CpuProbeUpdateCpuProbe20;

begin
  CpuProbeClearCpuProbe5;
end;

end.
