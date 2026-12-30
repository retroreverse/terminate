{ Sound queue and timer services. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit SoundQ;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure SetSoundQ; interrupt;
procedure ScanSoundQ(Arg: integer; Arg2: integer);
procedure SetSoundQ2;
function GetSoundQ: integer;
procedure ScanSoundQ2;
procedure SoundQSetVector;
procedure SoundQSetVector2(Arg2: byte);
procedure SetSoundQ3(Arg3: byte; Arg: byte; Arg2: byte);
procedure RunSoundQ(Arg3: byte; Arg: byte; Arg2: byte);
procedure ProcessSoundQ(Arg4: byte; Arg3: byte; var Arg2);
function GetSoundQ2(var Arg2): byte;
function GetSoundQ3(var Arg2): boolean;
procedure ProcessSoundQ2(var Arg2);
procedure DispatchSoundQ(Arg2: integer);
procedure RunSoundQ2;
procedure RunSoundQ3(Arg2: integer);
procedure RunSoundQ4;
procedure RunSoundQ5;
procedure SetSoundQ4;
implementation
uses SoundTmr, TaskEnv, OpCrt;
type
  TVariantFieldRec=record case word of 0: (ItemIndex: integer);
    1: (Filler: array[1..2] of byte; ItemIndex2: integer) end;
  TBlock4=record case byte of 0: (f: TVariantFieldRec); 1: (x: array[1..4] of byte) end;
  TBlock42=record case byte of 0: (f: integer); 1: (x: array[1..4] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Idx: integer);
    2: (Filler2: array[1..2] of byte; Idx2: integer) end;
  TVariantFieldRec2=record case word of 0: (Idx3: integer);
    1: (Val: byte);
    2: (Buf2: array[1..2] of byte);
    3: (Filler3: array[1..1] of byte; Val2: byte) end;
  PDataView=^TDataView;
var
  NoteNumbersBuffer: array[0..65519] of byte absolute NoteNumbers;
  SpeakerHzBuffer: array[0..32759] of integer absolute SpeakerHz;
  SounNum6Buffer2: array[0..16379] of TBlock4 absolute SounNum6;
  SounNum6Buffer: array[0..1999] of TBlock42 absolute SounNum6;
  SounFlag2Buffer: array[0..16379] of TBlock42 absolute SounFlag2;
  SounNum2Value: byte absolute SounNum2;
  SounNum3Value: byte absolute SounNum3;
  SpeakerHzValue: byte absolute SpeakerHz;
  OplPortsValue: byte absolute OplPorts;
  SetuFlagValue: byte absolute SetuFlag;
  SounFlagValue: byte absolute SounFlag;
  SounFlag2Value: byte absolute SounFlag2;
  SounFlag3Value: byte absolute SounFlag3;
  SounBuf3Value: byte absolute SounBuf3;
  SounFlag4Value: byte absolute SounFlag4;
  SounFlag5Value: byte absolute SounFlag5;
  SounNumIndex: integer absolute SounNum;
  SounNum4Index: integer absolute SounNum4;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  SounLong2Count: longint absolute SounLong2;
  SounNum5Count: longint absolute SounNum5;
  SounFlag2Flag: boolean absolute SounFlag2;
  Addr: pointer absolute ExitProc;
  SounLong2Ptr: pointer absolute SounLong2;
  SounNum4Word: word absolute SounNum4;
{$F+}
{ Set the sound queue. }
procedure SetSoundQ;
begin
  with TDataView(SounNum6Buffer[SounFlag4Value]) do
  begin
    if SounNumIndex<=1 then
    begin
      SounNumIndex := 0;
      if SounNum3Value<>0 then
      begin
        SounNum3Value := 0;
        RunSoundQ4;
      end;
      if SounFlag4Value<>SounFlag5Value then
      begin
        if Idx<>0 then
        begin
          RunSoundQ3(Idx);
          SounNum3Value := 1;
        end;
        SounNumIndex := Idx2;
        inc(SounFlag4Value);
        if SounFlag4Value>120 then SounFlag4Value := 1;
      end;
    end
    else dec(SounNumIndex);
  end;
  asm
    pushf
    call dword ptr SounLong2Count
  end;
end;
{ Scan the sound queue. }
procedure ScanSoundQ(Arg: integer; Arg2: integer);
var Temp: TDataView absolute Arg2;
begin
  if (Arg<20) then
    Arg := 20;
  if (Arg2>=1) then
  begin
    if (SounFlag4Value=SounFlag5Value) then
      SounNum4Word := 65535;
    if ((SetuFlagValue and 2)<>0) then
    begin
      if (SounNum2Value=0) then
      begin
        RunSoundQ3(Arg);
        PollSoundTmr(Arg2);
        RunSoundQ4;
      end
      else
      begin
        if ((SounFlagValue<>0) and ((SounFlag3Value=0) or (SounFlag2Value=0))) then
          RunTaskEnv(Temp.Total)
        else
        begin
          if (Arg=SounNum4Index) then
          begin
            if (SpeakerHzValue=SounFlag4Value) then
            begin
              asm
    cli
end;
              inc(SounNumIndex, Arg2);
              asm
    sti
end;
            end
            else
              inc(SounFlag2Buffer[SpeakerHzValue].f, Arg2);
          end
          else
          begin
            while ((pred(SounFlag4Value)=SounFlag5Value) or ((SounFlag5Value=120) and (SounFlag4Value=1))) do
            begin
            end;
            with SounNum6Buffer2[SounFlag5Value].f do
            begin
              ItemIndex := Arg;
              ItemIndex2 := Arg2;
            end;
            SounNum4Index := Arg;
            SpeakerHzValue := SounFlag5Value;
            inc(SounFlag5Value);
            if (SounFlag5Value>120) then
              SounFlag5Value := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Set the sound queue. }
procedure SetSoundQ2;
begin
  SounFlag5Value := SounFlag4Value;
  SounNumIndex := 0;
  RunSoundQ4;
end;
{ Return the sound queue. }
function GetSoundQ: integer;
begin
  if (SounFlag5Value>=SounFlag4Value) then
    GetSoundQ := (SounFlag5Value - SounFlag4Value)
  else
    GetSoundQ := ((120 - SounFlag4Value) + SounFlag5Value);
end;
{ Scan the sound queue. }
procedure ScanSoundQ2;
begin
  while (GetSoundQ>0) do
    RunTaskEnv2;
end;
{ Sound q set vector. }
procedure SoundQSetVector;
begin
  if (SounFlagValue=0) then
  begin
    setintvec(28, SounLong2Ptr);
    RunSoundQ4;
    ExitAddress := SounNum5Count;
    SounNum2Value := 0;
  end;
end;
{ Save the interrupt vector. }
procedure SoundQSetVector2(Arg2: byte);
begin
  if (Arg2<>0) then
  begin
    SounNum2Value := 1;
    if (SounFlagValue=0) then
    begin
      fillchar(SounBuf3Value, 480, 1);
      SounFlag5Value := 1;
      SounFlag4Value := 1;
      if (longint(@SoundQSetVector)=ExitAddress) then exit;
      SounNum5Count := ExitAddress;
      getintvec(28, SounLong2Ptr);
      Addr := @SoundQSetVector;
      setintvec(28, @SetSoundQ);
    end;
  end
  else
  begin
    if ((SounNum2Value<>0) and (SounFlagValue=0)) then
    begin
      setintvec(28, SounLong2Ptr);
      StopTone;
      ExitAddress := SounNum5Count;
    end;
    SounNum2Value := 0;
  end;
end;
{ Set the sound queue. }
procedure SetSoundQ3(Arg3: byte; Arg: byte; Arg2: byte);
var Val3: byte;
begin
  if (Arg3<14) then
  begin
    Val3 := NoteNumbersBuffer[Arg3];
    Val3 := (Val3 + (Arg * 12));
    if (Arg<0) then
      Arg := 0
    else
    begin
      if (Arg>7) then
        Arg := 7;
    end;
    if ((Arg3=3) and (Arg<7)) then
      inc(Val3, 12);
    ScanSoundQ(SpeakerHzBuffer[Val3], Arg2);
  end
  else
    ScanSoundQ(32767, Arg2);
end;
{ Call the sound queue. }
procedure RunSoundQ(Arg3: byte; Arg: byte; Arg2: byte);
var Temp2: shortint absolute Arg;
begin
  SetSoundQ3(Arg3, (Temp2 + 3), (Arg2*2));
end;
{ Process the sound queue. }
procedure ProcessSoundQ(Arg4: byte; Arg3: byte; var Arg2);
var Val3: byte;
begin
  Port[integer(Arg2)] := Arg4;
  for Val3 := 1 to 6 do
    Arg4 := Port[integer(Arg2)];
  Port[TDataView(Arg2).Idx2] := Arg3;
  for Val3 := 1 to 35 do
    Arg3 := Port[integer(Arg2)];
end;
{ Return the sound queue. }
function GetSoundQ2(var Arg2): byte;
begin
  GetSoundQ2 := Port[integer(Arg2)];
end;
{ Return the sound queue. }
function GetSoundQ3(var Arg2): boolean;
var Val4: byte;
  Val5: byte;
begin
  ProcessSoundQ(4, 96, Arg2);
  ProcessSoundQ(4, 128, Arg2);
  Val4 := GetSoundQ2(Arg2);
  ProcessSoundQ(2, 255, Arg2);
  ProcessSoundQ(4, 33, Arg2);
  WaitMillis(1);
  Val5 := GetSoundQ2(Arg2);
  ProcessSoundQ(4, 96, Arg2);
  ProcessSoundQ(4, 128, Arg2);
  GetSoundQ3 := (((Val4 and 224)=0) and ((Val5 and 224)=192));
end;
{ Process the sound queue. }
procedure ProcessSoundQ2(var Arg2);
var Val3: byte;
begin
  ProcessSoundQ(1, 32, Arg2);
  for Val3 := 2 to 245 do
    ProcessSoundQ(Val3, 0, Arg2);
  ProcessSoundQ(1, 0, Arg2);
end;
{ Dispatch the sound queue. }
procedure DispatchSoundQ(Arg2: integer);
var Temp3: TVariantFieldRec2;
  Num7: word absolute Arg2;
begin
  if (SounFlag2Value<>0) then
  begin
    if (Num7<1) then
      Arg2 := 1;
    if (Num7>6243) then
      Arg2 := 6243;
    case Num7 of
      1..64:
        Temp3.Idx3 := (round((Num7*10.48576)) or 1024);
      65..128:
        Temp3.Idx3 := (round((Num7*5.24288)) or 2048);
      129..256:
        Temp3.Idx3 := (round((Num7*2.62144)) or 3072);
      257..512:
        Temp3.Idx3 := (round((Num7*1.31072)) or 4096);
      513..1024:
        Temp3.Idx3 := (round((Num7*0.65536)) or 5120);
      1025..2048:
        Temp3.Idx3 := (round((Num7*0.32768)) or 6144);
      2049..6243:
        Temp3.Idx3 := (round((Num7*0.16384)) or 7168);
    end;
    ProcessSoundQ(50, 1, OplPortsValue);
    ProcessSoundQ(82, 16, OplPortsValue);
    ProcessSoundQ(114, 240, OplPortsValue);
    ProcessSoundQ(146, 119, OplPortsValue);
    ProcessSoundQ(53, 1, OplPortsValue);
    ProcessSoundQ(85, 0, OplPortsValue);
    ProcessSoundQ(117, 240, OplPortsValue);
    ProcessSoundQ(149, 119, OplPortsValue);
    ProcessSoundQ(168, Temp3.Val, OplPortsValue);
    ProcessSoundQ(184, (Temp3.Val2 or 32), OplPortsValue);
  end;
end;
{ Call the sound queue. }
procedure RunSoundQ2;
begin
  if (SounFlag2Value=0) then exit;
  ProcessSoundQ(184, 0, OplPortsValue);
end;
{ Call the sound queue. }
procedure RunSoundQ3(Arg2: integer);
begin
  if (Arg2<>32767) then
  begin
    if ((SounFlag2Value<>0) and (SounFlag3Value<>0)) then
      DispatchSoundQ(Arg2)
    else
      StartTone(Arg2);
  end;
end;
{ Call the sound queue. }
procedure RunSoundQ4;
begin
  if ((SounFlag2Value<>0) and (SounFlag3Value<>0)) then
    RunSoundQ2
  else
    StopTone;
end;
{ Call the sound queue. }
procedure RunSoundQ5;
begin
  if ((SetuFlagValue and 1)=1) then
  begin
    RunSoundQ(5, 0, 1);
    SetSoundQ3(14, 0, 1);
  end;
end;
{ Set the sound queue. }
procedure SetSoundQ4;
begin
  SounFlag2Flag := GetSoundQ3(OplPortsValue);
  SounFlag3Value := 1;
  if (SounFlag2Value<>0) then
    ProcessSoundQ2(OplPortsValue);
end;
end.
