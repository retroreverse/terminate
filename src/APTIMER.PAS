{ Communications timers. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApTimer;
interface
uses TTypes;
function Tics2Secs(Ticks: longint): longint;
function Secs2Tics(Seconds: longint): longint;
procedure NewTimer(var Timer; Ticks: longint);
procedure NewTimerSecs(var Timer; Seconds: longint);
function TimerExpired(Timer: TByteArray8): byte;
function ElapsedTime(Timer: TByteArray8): longint;
function RemainingTimeInSecs(Timer: TByteArray8): longint;
procedure Delay(Arg: word);
procedure CalibrateDelay;
implementation
uses Dos, Overlay, TermCnst, TermVars;
type
  TFields=record case byte of 0: (Total8: longint); 1: (Buf194: array[0..3] of byte; Total9: longint) end;
  PFields=^TFields;
var
  TimeTotalPtr: pointer absolute TimeTotal;
  TimeTotal2Ptr: pointer absolute TimeTotal2;
{ Convert BIOS clock ticks to seconds. }
function Tics2Secs(Ticks: longint): longint;
begin
  Tics2Secs := ((Ticks + 9) * 92) div 1675;
end;
{ Convert seconds to BIOS clock ticks. }
function Secs2Tics(Seconds: longint): longint;
begin
  Secs2Tics := (Seconds * 1675) div 92;
end;
{ Start a timer in BIOS clock ticks. }
procedure NewTimer(var Timer; Ticks: longint);
begin
  if Ticks>1573040 then begin
    Ticks := 1573040;
  end;
  with TFields(Timer) do begin
    Total8 := PLongAt0(TimeTotal)^;
    Total9 := Total8 + Ticks;
  end;
end;
{ Convert seconds to clock ticks before starting the timer. }
procedure NewTimerSecs(var Timer; Seconds: longint);
begin
  NewTimer(Timer, Secs2Tics(Seconds));
end;
{ Test the deadline against the system clock. }
function TimerExpired(Timer: TByteArray8): byte;
var
  Val: byte;
  Val2: array[1..2] of byte;
  Val3: byte;
  Total10: longint absolute Val3;
begin
  Total10 := PLongAt0(TimeTotal)^;
  TimerExpired := 1;
  if Total10>(TLongView2(Timer).v) then begin
  end else begin
    if (Total10<(TLongView(Timer).v)) and ((Total10 + 1573040)>(TLongView2(Timer).v)) then begin
    end else begin
      TimerExpired := 0;
    end;
  end;
end;
{ Return the time since the timer started. }
function ElapsedTime(Timer: TByteArray8): longint;
var
  Buf195: array[1..4] of byte;
  Total11: longint absolute Buf195;
begin
  Total11 := PLongAt0(TimeTotal)^;
  if Total11>=(TLongView(Timer).v) then begin
    ElapsedTime := Total11 - (TLongView(Timer).v);
  end else begin
    ElapsedTime := (1573040 - (TLongView(Timer).v)) + Total11;
  end;
end;
{ Remaining time in secs. }
function RemainingTimeInSecs(Timer: TByteArray8): longint;
begin
  RemainingTimeInSecs := Tics2Secs(ElapsedTime(Timer));
end;
{ Delay . }
procedure Delay(Arg: word);
var
  Buf196: array[1..4] of byte;
  Total12: longint absolute Buf196;
  Addr: pointer absolute Buf196;
  Buf197: array[1..2] of byte;
  Num6: word absolute Buf197;
  Buf198: array[1..2] of byte;
  Num7: word absolute Buf198;
  Val4: byte;
  Val5: byte absolute Val4;
  Val: byte;
  Val6: byte;
  Num8: word absolute Val6;
  Val2: byte;
  Val3: byte;
  Num9: word absolute Val3;
begin
  Addr := ptr(TimeNum, 0);
  for Num8 := 1 to Arg do begin
    Num6 := PWordAt02(Total12)^;
    Num7 := 0;
    repeat
      Num9 := 0;
      repeat
        inc(Num9);
      until (Num9=25) or ((PWordAt02(Total12)^)<>Num6);
      inc(Num7);
      Val5 := byte((Num7=TimeNum2) or ((PWordAt02(Total12)^)<>Num6));
    until Val5<>0;
  end;
end;
{ Calibrate delay. }
procedure CalibrateDelay;
var
  Buf199: array[1..2] of byte;
  Num10: word absolute Buf199;
  Buf196: array[1..2] of byte;
  Num11: word absolute Buf196;
  Val7: byte;
  Val8: byte absolute Val7;
  Val: byte;
  Val9: byte;
  Num12: word absolute Val9;
begin
  asm
    sti
  end;
  TimeNum2 := 65535;
  Num10 := PWordAt02(TimeTotal2)^;
  repeat
  until (PWordAt02(TimeTotal2)^)<>Num10;
  Num10 := PWordAt02(TimeTotal2)^;
  Num11 := 0;
  repeat
    Num12 := 0;
    repeat
      inc(Num12);
    until (Num12=25) or ((PWordAt02(TimeTotal2)^)<>Num10);
    inc(Num11);
    Val8 := byte((Num11=TimeNum2) or ((PWordAt02(TimeTotal2)^)<>Num10));
  until Val8<>0;
  TimeNum2 := Num11 div 55;
end;
begin
  TimeTotalPtr := ptr(TimeNum, 108);
  TimeTotal2Ptr := ptr(TimeNum, 108);
  CalibrateDelay;
end.
