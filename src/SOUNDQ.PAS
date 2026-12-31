{ Sound queue and timer services. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SoundQ;
interface
uses Imports;
procedure SetSoundQ; interrupt;
procedure ScanSoundQ(Arg3: integer; Arg: integer);
procedure SetSoundQ2;
function GetSoundQ: integer;
procedure SoundQUpdateSoundQ19;
procedure SoundQSetVector;
procedure SoundQSetVector2(Arg: byte);
procedure SetSoundQ3(Arg2: byte; Arg3: byte; Arg: byte);
procedure RunSoundQ(Arg2: byte; Arg3: shortint; Arg: byte);
procedure ProcessSoundQ(Arg4: byte; Arg2: byte; var Arg);
function GetSoundQ2(var Arg): byte;
function GetSoundQ3(var Arg): boolean;
procedure ProcessSoundQ2(var Arg);
procedure DispatchSoundQ(Arg: word);
procedure RunSoundQ2;
procedure RunSoundQ3(Arg: word);
procedure SoundQUpdateSoundQ20;
procedure RunSoundQ5;
procedure SetSoundQ4;
implementation

{ Update SounArea, SounArea3, SounArea13 and call SoundQUpdateSoundQ20. }
procedure SetSoundQ;

begin
  with PView(@CnstArea156View[SounArea13])^ do begin
    if SounArea<=1 then begin
      SounArea := 0;
      if SounArea3<>0 then begin
        SounArea3 := 0;
        SoundQUpdateSoundQ20;
      end;
      if SounArea13<>SounArea14 then begin
        if FieldWord<>0 then begin
          RunSoundQ3(FieldWord);
          SounArea3 := 1;
        end;
        SounArea := FieldIndex;
        inc(SounArea13);
        if SounArea13>120 then begin
          SounArea13 := 1;
        end;
      end;
    end else begin
      dec(SounArea);
    end;
  end;
  asm
    pushf
    call dword ptr SounArea8
  end;
end;


{ Update Arg3, SounArea4, FieldIndex2 and call RunSoundQ3. }
procedure ScanSoundQ(Arg3: integer; Arg: integer);
var
  ArgView: longint absolute Arg;

begin
  if Arg3<20 then begin
    Arg3 := 20;
  end;
  if Arg>=1 then begin
    if SounArea13=SounArea14 then begin
      SounArea4 := -1;
    end;
    if StarArea2 and 2<>0 then begin
      if SounArea2=0 then begin
        RunSoundQ3(Arg3);
        PollSoundTmr(Arg);
        SoundQUpdateSoundQ20;
      end else if (SounArea7<>0) and ((SounArea11=0) or (SounArea10=0)) then begin
        TaskEnvUpdateTaskEnv4(ArgView);
      end else if Arg3=SounArea4 then begin
        if SounArea5=SounArea13 then begin
          asm
            cli
          end;
          inc(SounArea, Arg);
          asm
            sti
          end;
        end else begin
          inc(SounArea10View[SounArea5].a, Arg);
        end;
      end else begin
        while (pred(SounArea13)=SounArea14) or (SounArea14=120) and (SounArea13=1) do begin
        end;
        with PView2(@CnstArea156View[SounArea14])^ do begin
          FieldIndex2 := Arg3;
          FieldIndex3 := Arg;
        end;
        SounArea4 := Arg3;
        SounArea5 := SounArea14;
        inc(SounArea14);
        if SounArea14>120 then begin
          SounArea14 := 1;
        end;
      end;
    end;
  end;
end;


{ Update SounArea14, SounArea and call SoundQUpdateSoundQ20. }
procedure SetSoundQ2;

begin
  SounArea14 := SounArea13;
  SounArea := 0;
  SoundQUpdateSoundQ20;
end;


{ Set the result to SounArea14-SounArea13 or 120-SounArea13+SounArea14. }
function GetSoundQ: integer;

begin
  if SounArea14>=SounArea13 then begin
    GetSoundQ := SounArea14-SounArea13;
  end else begin
    GetSoundQ := 120-SounArea13+SounArea14;
  end;
end;


{ Call TaskEnvUpdateTaskEnv5. }
procedure SoundQUpdateSoundQ19;

begin
  while GetSoundQ>0 do begin
    TaskEnvUpdateTaskEnv5;
  end;
end;


{ Update ExitAddress, SounArea2 and call SetIntVec. }
procedure SoundQSetVector;

begin
  if SounArea7=0 then begin
    SetIntVec(28, SounArea8Count);                                    { Set the interrupt vector. }
    SoundQUpdateSoundQ20;
    ExitAddress := SounArea9;
    SounArea2 := 0;
  end;
end;


{ Fill the buffer at SounArea12. }
procedure SoundQSetVector2(Arg: byte);

begin
  if Arg<>0 then begin
    SounArea2 := 1;
    if SounArea7=0 then begin
      fillchar(SounArea12, 480, 1);                                   { Initialise the work area. }
      SounArea14 := 1;
      SounArea13 := 1;
      if longint(@SoundQSetVector)=ExitAddress then begin
        exit;
      end;
      SounArea9 := ExitAddress;
      GetIntVec(28, SounArea8Count);
      ExitAddress := longint(@SoundQSetVector);
      SetIntVec(28, longint(@SetSoundQ));
    end;
  end else begin
    if (SounArea2<>0) and (SounArea7=0) then begin
      SetIntVec(28, SounArea8Count);                                  { Set the interrupt vector. }
      UpdateOpCrt13;
      ExitAddress := SounArea9;
    end;
    SounArea2 := 0;
  end;
end;


{ Call ScanSoundQ. }
procedure SetSoundQ3(Arg2: byte; Arg3: byte; Arg: byte);
var
  Value: byte;

begin
  if Arg2<14 then begin
    Value := NoteNumbersView[Arg2];
    Value := Value+Arg3*12;
    if Arg3<0 then begin
      Arg3 := 0;
    end else if Arg3>7 then begin
      Arg3 := 7;
    end;
    if (Arg2=3) and (Arg3<7) then begin
      inc(Value, 12);
    end;
    ScanSoundQ(DgroArea155View[Value], Arg);
  end else begin
    ScanSoundQ(32767, Arg);
  end;
end;


{ Call SetSoundQ3. }
procedure RunSoundQ(Arg2: byte; Arg3: shortint; Arg: byte);

begin
  SetSoundQ3(Arg2, Arg3+3, Arg shl 1);
end;


{ Update port, Arg4, Arg2. }
procedure ProcessSoundQ(Arg4: byte; Arg2: byte; var Arg);
var
  Value: byte;

begin
  port[word(Arg)] := Arg4;                                            { Access the hardware port. }
  for Value := 1 to 6 do begin
    Arg4 := port[word(Arg)];
  end;
  port[TFields2(Arg).f] := Arg2;
  for Value := 1 to 35 do begin
    Arg2 := port[word(Arg)];
  end;
end;


{ Return port[word(Arg)]. }
function GetSoundQ2(var Arg): byte;

begin
  GetSoundQ2 := port[word(Arg)];                                      { Access the hardware port. }
end;


{ Return (Num and 224=0) and (Value2 and 224=192). }
function GetSoundQ3(var Arg): boolean;
var
  Num: byte;
  Value2: byte;

begin
  ProcessSoundQ(4, 96, byte(Arg));
  ProcessSoundQ(4, 128, byte(Arg));
  Num := GetSoundQ2(byte(Arg));
  ProcessSoundQ(2, 255, byte(Arg));
  ProcessSoundQ(4, 33, byte(Arg));
  UpdateOpCrt11(1);
  Value2 := GetSoundQ2(byte(Arg));
  ProcessSoundQ(4, 96, byte(Arg));
  ProcessSoundQ(4, 128, byte(Arg));
  GetSoundQ3 := (Num and 224=0) and (Value2 and 224=192);
end;


{ Call ProcessSoundQ. }
procedure ProcessSoundQ2(var Arg);
var
  Value: byte;

begin
  ProcessSoundQ(1, 32, byte(Arg));
  for Value := 2 to 245 do begin
    ProcessSoundQ(Value, 0, byte(Arg));
  end;
  ProcessSoundQ(1, 0, byte(Arg));
end;


{ Dispatch on Arg and call ProcessSoundQ. }
procedure DispatchSoundQ(Arg: word);
var
  Num: word;
  Value3: byte absolute Num;
  Temp: TFields3 absolute Num;

begin
  if SounArea10<>0 then begin
    if Arg<1 then begin
      Arg := 1;
    end;
    if Arg>6243 then begin
      Arg := 6243;
    end;
    case Arg of
      1..64: begin
        Num := round(Arg*10.485759999995935) or 1024;
      end;
      65..128: begin
        Num := round(Arg*5.242879999997967) or 2048;
      end;
      129..256: begin
        Num := round(Arg*2.6214399999989837) or 3072;
      end;
      257..512: begin
        Num := round(Arg*1.3107199999994918) or 4096;
      end;
      513..1024: begin
        Num := round(Arg*0.6553599999997459) or 5120;
      end;
      1025..2048: begin
        Num := round(Arg*0.32767999999987296) or 6144;
      end;
      2049..6243: begin
        Num := round(Arg*0.16383999999993648) or 7168;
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
    ProcessSoundQ(168, Value3, OplPorts);
    ProcessSoundQ(184, Temp.f or 32, OplPorts);
  end;
end;


{ Call ProcessSoundQ. }
procedure RunSoundQ2;

begin
  if SounArea10=0 then begin
    exit;
  end;
  ProcessSoundQ(184, 0, OplPorts);
end;


{ Call DispatchSoundQ and UpdateOpCrt12. }
procedure RunSoundQ3(Arg: word);

begin
  if Arg<>32767 then begin
    if (SounArea10<>0) and (SounArea11<>0) then begin
      DispatchSoundQ(Arg);
    end else begin
      UpdateOpCrt12(Arg);
    end;
  end;
end;


{ Call RunSoundQ2 and UpdateOpCrt13. }
procedure SoundQUpdateSoundQ20;

begin
  if (SounArea10<>0) and (SounArea11<>0) then begin
    RunSoundQ2;
  end else begin
    UpdateOpCrt13;
  end;
end;


{ Call RunSoundQ and SetSoundQ3. }
procedure RunSoundQ5;

begin
  if StarArea2 and 1=1 then begin
    RunSoundQ(7, 0, 1);
    SetSoundQ3(14, 0, 1);
  end;
end;


{ Update SounArea10, SounArea11 and call ProcessSoundQ2. }
procedure SetSoundQ4;

begin
  SounArea10 := byte(GetSoundQ3(OplPorts));
  SounArea11 := 1;
  if SounArea10<>0 then begin
    ProcessSoundQ2(OplPorts);
  end;
end;

end.
