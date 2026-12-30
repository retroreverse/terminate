{ Sound queue and timer services. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit SoundQ;
interface
uses TTypes;
procedure SetSoundQ; interrupt;
procedure ScanSoundQ(Arg: integer; Arg2: integer);
procedure SetSoundQ2;
function GetSoundQ: word;
procedure ScanSoundQ3;
procedure SoundQSetVector;
procedure SoundQSetVector2(Arg: byte);
procedure SetSoundQ3(Arg: byte; Arg2: byte; Arg3: byte);
procedure RunSoundQ(Arg: byte; Arg2: byte; Arg3: byte);
procedure ProcessSoundQ(Arg: byte; Arg2: byte; var Arg3);
function GetSoundQ2(var Arg): byte;
function GetSoundQ3(var Arg): byte;
procedure ProcessSoundQ2(var Arg);
procedure DispatchSoundQ(Arg: word);
procedure RunSoundQ2;
procedure RunSoundQ3(Arg: word);
procedure RunSoundQ6;
procedure RunSoundQ5;
procedure SetSoundQ4;
implementation
uses Dos, Overlay, TermCnst, TermVars, SoundTmr, TaskEnv, OpCrt;
type
  TFields=record case byte of 0: (Num6: word); 1: (Buf190: array[0..1] of byte; Num7: word) end;
  PFields=^TFields;
  TFields2=record case byte of 0: (Num6: word); 1: (Buf190: array[0..1] of byte; Num7: word); 99: (Buf191: array[1..4] of
byte) end;
var
  SpeakerIndexBuffer: array[0..1] of integer absolute SpeakerIndex;
  NoteNumbersBuffer: array[0..1] of byte absolute NoteNumbers;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  SounAddrView: TCallBack15 absolute SounAddr;
  SounBuf2Count: longint absolute SounBuf2;
  SounBuf3Buffer: array[0..1] of TByteArray4 absolute SounBuf3;
  Slot143: array[0..1] of record v: word; f: array[1..2] of byte end absolute SounFlag6;
{ Set the sound queue. }
procedure SetSoundQ;
begin
  with PFields(@SounBuf3Buffer[SounFlag9])^ do begin
    if SounPosn<=1 then begin
      SounPosn := 0;
      if SounFlag2<>0 then begin
        SounFlag2 := 0;
        RunSoundQ6;
      end;
      if SounFlag9<>SounFlag10 then begin
        if Num6<>0 then begin
          RunSoundQ3(Num6);
          SounFlag2 := 1;
        end;
        SounPosn := Num7;
        inc(SounFlag9);
        if SounFlag9>120 then begin
          SounFlag9 := 1;
        end;
      end;
    end else begin
      dec(SounPosn);
    end;
  end;
  asm
    pushf
  end;
  SounAddrView;
end;
{ Scan the sound queue. }
procedure ScanSoundQ(Arg: integer; Arg2: integer);
begin
  if Arg<20 then begin
    Arg := 20;
  end;
  if Arg2>=1 then begin
    if SounFlag9=SounFlag10 then begin
      SounNum := 65535;
    end;
    if (KeysFlag and 2)<>0 then begin
      if SounFlag=0 then begin
        RunSoundQ3(Arg);
        PollSoundTmr(Arg2);
        RunSoundQ6;
      end else begin
        if (SounFlag5<>0) and ((SounFlag7=0) or (SounFlag6=0)) then begin
          RunTaskEnv3(Arg, Arg2);
        end else begin
          if word(Arg)=SounNum then begin
            if SpeakerIndex=SounFlag9 then begin
              asm
                cli
              end;
              inc(SounPosn, Arg2);
              asm
                sti
              end;
            end else begin
              inc(Slot143[SpeakerIndex].v, Arg2);
            end;
          end else begin
            while (pred(SounFlag9)=SounFlag10) or ((SounFlag10=120) and (SounFlag9=1)) do begin
            end;
            with TFields2(SounBuf3Buffer[SounFlag10]) do begin
              Num6 := Arg;
              Num7 := Arg2;
            end;
            SounNum := Arg;
            SpeakerIndex := SounFlag10;
            inc(SounFlag10);
            if SounFlag10>120 then begin
              SounFlag10 := 1;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Set the sound queue. }
procedure SetSoundQ2;
begin
  SounFlag10 := SounFlag9;
  SounPosn := 0;
  RunSoundQ6;
end;
{ Return the sound queue. }
function GetSoundQ: word;
begin
  if SounFlag10>=SounFlag9 then begin
    GetSoundQ := SounFlag10 - SounFlag9;
  end else begin
    GetSoundQ := (120 - SounFlag9) + SounFlag10;
  end;
end;
{ Scan the sound queue. }
procedure ScanSoundQ3;
begin
  while integer(GetSoundQ)>0 do begin
    RunTaskEnv2;
  end;
end;
{ Sound q set vector. }
procedure SoundQSetVector;
begin
  if SounFlag5=0 then begin
    setintvec(28, SounAddr);
    RunSoundQ6;
    ExitAddress := SounBuf2Count;
    SounFlag := 0;
  end;
end;
{ Save the interrupt vector. }
procedure SoundQSetVector2(Arg: byte);
begin
  if Arg<>0 then begin
    SounFlag := 1;
    if SounFlag5=0 then begin
      fillchar(SounFlag8, 480, 1);
      SounFlag10 := 1;
      SounFlag9 := 1;
      if @SoundQSetVector=Slot5 then begin
        exit;
      end;
      SounBuf2Count := ExitAddress;
      getintvec(28, SounAddr);
      Slot5 := @SoundQSetVector;
      setintvec(28, @SetSoundQ);
    end;
  end else begin
    if (SounFlag<>0) and (SounFlag5=0) then begin
      setintvec(28, SounAddr);
      StopTone;
      ExitAddress := SounBuf2Count;
    end;
    SounFlag := 0;
  end;
end;
{ Set the sound queue. }
procedure SetSoundQ3(Arg: byte; Arg2: byte; Arg3: byte);
var
  Val: byte;
  Val2: byte absolute Val;
begin
  if Arg<14 then begin
    Val2 := NoteNumbersBuffer[Arg];
    Val2 := Val2 + (Arg2 * 12);
    if Arg2<0 then begin
      Arg2 := 0;
    end else begin
      if Arg2>7 then begin
        Arg2 := 7;
      end;
    end;
    if (Arg=3) and (Arg2<7) then begin
      inc(Val2, 12);
    end;
    ScanSoundQ(SpeakerIndexBuffer[Val2], Arg3);
  end else begin
    ScanSoundQ(32767, Arg3);
  end;
end;
{ Call the sound queue. }
procedure RunSoundQ(Arg: byte; Arg2: byte; Arg3: byte);
begin
  SetSoundQ3(Arg, shortint(Arg2) + 3, Arg3 shl 1);
end;
{ Process the sound queue. }
procedure ProcessSoundQ(Arg: byte; Arg2: byte; var Arg3);
var
  Val: byte;
  Val2: byte absolute Val;
begin
  port[word(Arg3)] := Arg;
  for Val2 := 1 to 6 do begin
    Arg := port[word(Arg3)];
  end;
  port[TWordAt22(Arg3).v] := Arg2;
  for Val2 := 1 to 35 do begin
    Arg2 := port[word(Arg3)];
  end;
end;
{ Return the sound queue. }
function GetSoundQ2(var Arg): byte;
begin
  GetSoundQ2 := port[word(Arg)];
end;
{ Return the sound queue. }
function GetSoundQ3(var Arg): byte;
var
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
begin
  ProcessSoundQ(4, 96, Arg);
  ProcessSoundQ(4, 128, Arg);
  Val4 := GetSoundQ2(Arg);
  ProcessSoundQ(2, 255, Arg);
  ProcessSoundQ(4, 33, Arg);
  WaitMillis(1);
  Val6 := GetSoundQ2(Arg);
  ProcessSoundQ(4, 96, Arg);
  ProcessSoundQ(4, 128, Arg);
  GetSoundQ3 := byte(((Val4 and 224)=0) and ((Val6 and 224)=192));
end;
{ Process the sound queue. }
procedure ProcessSoundQ2(var Arg);
var
  Val: byte;
  Val2: byte absolute Val;
begin
  ProcessSoundQ(1, 32, Arg);
  for Val2 := 2 to 245 do begin
    ProcessSoundQ(Val2, 0, Arg);
  end;
  ProcessSoundQ(1, 0, Arg);
end;
{ Dispatch the sound queue. }
procedure DispatchSoundQ(Arg: word);
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Num8: word absolute Val3;
begin
  if SounFlag6<>0 then begin
    if Arg<1 then begin
      Arg := 1;
    end;
    if Arg>6243 then begin
      Arg := 6243;
    end;
    case Arg of
      1..64: begin
        Num8 := round(Arg*10.485759999995935) or 1024;
      end;
      65..128: begin
        Num8 := round(Arg*5.242879999997967) or 2048;
      end;
      129..256: begin
        Num8 := round(Arg*2.6214399999989837) or 3072;
      end;
      257..512: begin
        Num8 := round(Arg*1.3107199999994918) or 4096;
      end;
      513..1024: begin
        Num8 := round(Arg*0.6553599999997459) or 5120;
      end;
      1025..2048: begin
        Num8 := round(Arg*0.32767999999987296) or 6144;
      end;
      2049..6243: begin
        Num8 := round(Arg*0.16383999999993648) or 7168;
      end;
    end;
    ProcessSoundQ(50, 1, OplPorts);
    ProcessSoundQ(82, 16, OplPorts);
    ProcessSoundQ(114, 240, OplPorts);
    ProcessSoundQ(146, 119, OplPorts);
    ProcessSoundQ(53, 1, OplPorts);
    ProcessSoundQ(85, 0, OplPorts);
    ProcessSoundQ(117, 240, OplPorts);
    ProcessSoundQ(149, 119, OplPorts);
    ProcessSoundQ(168, Val4, OplPorts);
    ProcessSoundQ(184, Val2 or 32, OplPorts);
  end;
end;
{ Call the sound queue. }
procedure RunSoundQ2;
begin
  if SounFlag6=0 then begin
    exit;
  end;
  ProcessSoundQ(184, 0, OplPorts);
end;
{ Call the sound queue. }
procedure RunSoundQ3(Arg: word);
begin
  if Arg<>32767 then begin
    if (SounFlag6<>0) and (SounFlag7<>0) then begin
      DispatchSoundQ(Arg);
    end else begin
      StartTone(Arg);
    end;
  end;
end;
{ Call the sound queue. }
procedure RunSoundQ6;
begin
  if (SounFlag6<>0) and (SounFlag7<>0) then begin
    RunSoundQ2;
  end else begin
    StopTone;
  end;
end;
{ Call the sound queue. }
procedure RunSoundQ5;
begin
  if (KeysFlag and 1)=1 then begin
    RunSoundQ(5, 0, 1);
    SetSoundQ3(14, 0, 1);
  end;
end;
{ Set the sound queue. }
procedure SetSoundQ4;
begin
  SounFlag6 := GetSoundQ3(OplPorts);
  SounFlag7 := 1;
  if SounFlag6<>0 then begin
    ProcessSoundQ2(OplPorts);
  end;
end;
end.
