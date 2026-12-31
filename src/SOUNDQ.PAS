{ Sound queue and timer services. }
{$G-,A+}
unit SoundQ;
interface
uses TTypes, TermVars, Dos, TermCnst, DosUti25, TimeSlic, OpCrt;
type
  TView = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldWord2: Word) end;
  TItems = array[0..16249] of TView;
  TItem = record v: Word; x: array[1..2] of Byte end;
  TItems2 = array[0..16249] of TItem;
  TItems3 = array[0..64999] of Byte;
  TItems4 = array[0..32499] of Word;
  TFields = record x: array[1..2] of Byte; v: Word end;
var
  SounArea2Index: Integer absolute SounArea2;
  SounArea4Value: Byte absolute SounArea4;
  SounArea9View: TCallBack23 absolute SounArea9;
  SounArea3Value: Byte absolute SounArea3;
  SounArea6Value: Byte absolute SounArea6;
  ExitAddress: Longint absolute ExitProc;                         { Previous termination routine }
  SounArea10Count: Longint absolute SounArea10;
  SounArea14Value: Byte absolute SounArea14;
  OplPortsValue: Byte absolute OplPorts;
  SounArea11View: TItems absolute SounArea11;
  SounArea12View: TItems2 absolute SounArea12;
  NoteNumbersView: TItems3 absolute NoteNumbers;
  SpeakerHzView: TItems4 absolute SpeakerHz;
procedure SetSoundQ; interrupt;
procedure ScanSoundQ(Arg: Word; Arg2: Word);
procedure SetSoundQ2;
function GetSoundQ: Word;
procedure SoundQUpdateSoundQ17;
procedure SoundQSetVector;
procedure SoundQSetVector2(Arg2: Byte);
procedure SetSoundQ3(Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure RunSoundQ(Arg3: Byte; Arg: Byte; Arg2: Byte);
procedure ProcessSoundQ(Arg4: Byte; Arg3: Byte; var Arg2);
function GetSoundQ2(var Arg2): Byte;
function GetSoundQ3(var Arg2): Byte;
procedure ProcessSoundQ2(var Arg2);
procedure DispatchSoundQ(Arg2: Word);
procedure RunSoundQ2;
procedure RunSoundQ3(Arg2: Word);
procedure SoundQUpdateSoundQ18;
procedure RunSoundQ5;
procedure SetSoundQ4;
implementation

{$F+}
procedure SetSoundQ;
begin
  with SounArea11View[SounArea15] do
  begin
    if SounArea2Index <= 1 then
    begin
      SounArea2 := 0;
      if SounArea4Value <> 0 then
      begin
        SounArea4Value := 0;
        SoundQUpdateSoundQ18;
      end;
      if SounArea15 <> SounArea16 then
      begin
        if FieldWord <> 0 then
        begin
          RunSoundQ3(FieldWord);
          SounArea4Value := 1;
        end;
        SounArea2 := FieldWord2;
        Inc(SounArea15);
        if SounArea15 > 120 then
        begin
          SounArea15 := 1;
        end;
      end;
    end
    else
    begin
      Dec(SounArea2);
    end;
  end;
  asm
    pushf
  end;
  SounArea9View;
end;

{$F+}
procedure ScanSoundQ(Arg: Word; Arg2: Word);
var
  Idx: Integer absolute Arg;
  Idx2: Integer absolute Arg2;
  Total: Longint absolute Arg2;
begin
  if Idx < 20 then
  begin
    Arg := 20;
  end;
  if Idx2 >= 1 then
  begin
    if SounArea15 = SounArea16 then
    begin
      SounArea5 := 65535;
    end;
    if PhonArea5 and 2 <> 0 then
    begin
      if SounArea3Value = 0 then
      begin
        RunSoundQ3(Arg);
        DosUti25UpdateDosUti2511(Arg2);
        SoundQUpdateSoundQ18;
      end
      else if (SounArea8 <> 0) and ((SounArea13 = 0) or (SounArea12 = 0)) then
      begin
        UpdateTimeSlic(Total);
      end
      else if Arg = SounArea5 then
      begin
        if SounArea6Value = SounArea15 then
        begin
          inline($FA);
          Inc(SounArea2, Arg2);
          inline($FB);
        end
        else
        begin
          Inc(SounArea12View[SounArea6Value].v, Arg2);
        end;
      end
      else
      begin
        while (Pred(SounArea15) = SounArea16) or (SounArea16 = 120) and (SounArea15 = 1) do
        begin
        end;
        with SounArea11View[SounArea16] do
        begin
          FieldWord := Arg;
          FieldWord2 := Arg2;
        end;
        SounArea5 := Arg;
        SounArea6Value := SounArea16;
        Inc(SounArea16);
        if SounArea16 > 120 then
        begin
          SounArea16 := 1;
        end;
      end;
    end;
  end;
end;

{$F+}
procedure SetSoundQ2;
begin
  SounArea16 := SounArea15;
  SounArea2 := 0;
  SoundQUpdateSoundQ18;
end;

{$F+}
function GetSoundQ: Word;
begin
  if SounArea16 >= SounArea15 then
  begin
    GetSoundQ := SounArea16 - SounArea15;
  end
  else
  begin
    GetSoundQ := 120 - SounArea15 + SounArea16;
  end;
end;

{$F+}
procedure SoundQUpdateSoundQ17;
begin
  while Integer(GetSoundQ) > 0 do
  begin
    TimeSlicUpdateTimeSlic;
  end;
end;

{$F+}
procedure SoundQSetVector;
begin
  if SounArea8 = 0 then
  begin
    SetIntVec(28, SounArea9);                                         { Set the interrupt vector. }
    SoundQUpdateSoundQ18;
    ExitAddress := SounArea10Count;
    SounArea3Value := 0;
  end;
end;

{$F+}
procedure SoundQSetVector2(Arg2: Byte);
begin
  if Arg2 <> 0 then
  begin
    SounArea3Value := 1;
    if SounArea8 = 0 then
    begin
      FillChar(SounArea14Value, 480, 1);                              { Initialise the work area. }
      SounArea16 := 1;
      SounArea15 := 1;
      if @SoundQSetVector=ExitProc then
      begin
        Exit;
      end;
      SounArea10Count := ExitAddress;
      GetIntVec(28, SounArea9);
      ExitProc := @SoundQSetVector;
      SetIntVec(28, @SetSoundQ);                                      { Set the interrupt vector. }
    end;
  end
  else
  begin
    if (SounArea3Value <> 0) and (SounArea8 = 0) then
    begin
      SetIntVec(28, SounArea9);
      StopTone;
      ExitAddress := SounArea10Count;
    end;
    SounArea3Value := 0;
  end;
end;

{$F+}
procedure SetSoundQ3(Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Value: Byte;
  Value2: TByteArray1;
begin
  if Arg3 < 14 then
  begin
    Value := NoteNumbersView[Arg3];
    Value := Value + Arg * 12;
    if Arg < 0 then
    begin
      Arg := 0;
    end
    else if Arg > 7 then
    begin
      Arg := 7;
    end;
    if (Arg3 = 3) and (Arg < 7) then
    begin
      Inc(Value, 12);
    end;
    ScanSoundQ(SpeakerHzView[Value], Arg2);
  end
  else
  begin
    ScanSoundQ(32767, Arg2);
  end;
end;

{$F+}
procedure RunSoundQ(Arg3: Byte; Arg: Byte; Arg2: Byte);
var
  Temp: Shortint absolute Arg;
begin
  SetSoundQ3(Arg3, Temp + 3, Arg2 shl 1);
end;

{$F+}
procedure ProcessSoundQ(Arg4: Byte; Arg3: Byte; var Arg2);
var
  Value: Byte;
  Value2: TByteArray1;
begin
  Port[Word(Arg2)] := Arg4;                                           { Access the hardware port. }
  for Value := 1 to 6 do
  begin
    Arg4 := Port[Word(Arg2)];
  end;
  Port[TFields(Arg2).v] := Arg3;
  for Value := 1 to 35 do
  begin
    Arg3 := Port[Word(Arg2)];
  end;
end;

{$F+}
function GetSoundQ2(var Arg2): Byte;
var
  Value2: TByteArray1;
begin
  GetSoundQ2 := Port[Word(Arg2)];                                     { Access the hardware port. }
end;

{$F+}
function GetSoundQ3(var Arg2): Byte;
var
  Value2: Byte;
  Value3: Byte;
  Temp2: TByteArray1;
begin
  ProcessSoundQ(4, 96, Byte(Arg2));
  ProcessSoundQ(4, 128, Byte(Arg2));
  Value2 := GetSoundQ2(Byte(Arg2));
  ProcessSoundQ(2, 255, Byte(Arg2));
  ProcessSoundQ(4, 33, Byte(Arg2));
  WaitMillis(1);
  Value3 := GetSoundQ2(Byte(Arg2));
  ProcessSoundQ(4, 96, Byte(Arg2));
  ProcessSoundQ(4, 128, Byte(Arg2));
  GetSoundQ3 := Ord((Value2 and 224 = 0) and (Value3 and 224 = 192));
end;

{$F+}
procedure ProcessSoundQ2(var Arg2);
var
  Value: Byte;
  Value2: TByteArray1;
begin
  ProcessSoundQ(1, 32, Byte(Arg2));
  for Value := 2 to 245 do
  begin
    ProcessSoundQ(Value, 0, Byte(Arg2));
  end;
  ProcessSoundQ(1, 0, Byte(Arg2));
end;

{$F+}
procedure DispatchSoundQ(Arg2: Word);
var
  Value: Byte;
  Value2: Byte;
  Num: Word absolute Value2;
begin
  if SounArea12 <> 0 then
  begin
    if Arg2 < 1 then
    begin
      Arg2 := 1;
    end;
    if Arg2 > 6243 then
    begin
      Arg2 := 6243;
    end;
    case Arg2 of
      1..64:
        begin
          Num := Word(Round((Arg2) * 10.48576) or 1024);
        end;
      65..128:
        begin
          Num := Word(Round((Arg2) * 5.24288) or 2048);
        end;
      129..256:
        begin
          Num := Word(Round((Arg2) * 2.62144) or 3072);
        end;
      257..512:
        begin
          Num := Word(Round((Arg2) * 1.31072) or 4096);
        end;
      513..1024:
        begin
          Num := Word(Round((Arg2) * 0.65536) or 5120);
        end;
      1025..2048:
        begin
          Num := Word(Round((Arg2) * 0.32768) or 6144);
        end;
      2049..6243:
        begin
          Num := Word(Round((Arg2) * 0.16384) or 7168);
        end;
    end;
    ProcessSoundQ(50, 1, OplPortsValue);
    ProcessSoundQ(82, 16, OplPortsValue);
    ProcessSoundQ(114, 240, OplPortsValue);
    ProcessSoundQ(146, 119, OplPortsValue);
    ProcessSoundQ(53, 1, OplPortsValue);
    ProcessSoundQ(85, 0, OplPortsValue);
    ProcessSoundQ(117, 240, OplPortsValue);
    ProcessSoundQ(149, 119, OplPortsValue);
    ProcessSoundQ(168, Value2, OplPortsValue);
    ProcessSoundQ(184, Value or 32, OplPortsValue);
  end;
end;

{$F+}
procedure RunSoundQ2;
begin
  if SounArea12 = 0 then
  begin
    Exit;
  end;
  ProcessSoundQ(184, 0, OplPortsValue);
end;

{$F+}
procedure RunSoundQ3(Arg2: Word);
begin
  if Arg2 <> 32767 then
  begin
    if (SounArea12 <> 0) and (SounArea13 <> 0) then
    begin
      DispatchSoundQ(Arg2);
    end
    else
    begin
      StartTone(Arg2);
    end;
  end;
end;

{$F+}
procedure SoundQUpdateSoundQ18;
begin
  if (SounArea12 <> 0) and (SounArea13 <> 0) then
  begin
    RunSoundQ2;
  end
  else
  begin
    StopTone;
  end;
end;

{$F+}
procedure RunSoundQ5;
begin
  if PhonArea5 and 1 = 1 then
  begin
    RunSoundQ(7, 0, 1);
    SetSoundQ3(14, 0, 1);
  end;
end;

{$F+}
procedure SetSoundQ4;
begin
  SounArea12 := GetSoundQ3(OplPortsValue);
  SounArea13 := 1;
  if SounArea12 <> 0 then
  begin
    ProcessSoundQ2(OplPortsValue);
  end;
end;

end.
