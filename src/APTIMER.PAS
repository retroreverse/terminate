{ Communications timers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApTimer;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function Tics2Secs(Ticks: longint): longint;
function Secs2Tics(Seconds: longint): longint;
procedure NewTimer(var Timer; Ticks: longint);
procedure NewTimerSecs(var Timer; Seconds: longint);
function TimerExpired(Timer: TByteArray8): boolean;
function ElapsedTime(Timer: TByteArray8): longint;
procedure ApTimerStartTimer(Arg: longint);
procedure Delay(Arg: integer);
implementation
uses FileUtil;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Total: longint);
    1: (Filler: array[1..2] of byte; Idx: integer);
    2: (Filler2: array[1..4] of byte; Total2: longint) end;
  TVariantFieldRec=record case word of 0: (ItemCount: longint);
    1: (Filler3: array[1..4] of byte; ItemCount2: longint) end;
  PInteger=^integer;
  YL=^longint;
  PDataView=^TDataView;
var
  TimeNumIndex: integer absolute TimeNum;
  TimeNum2Index: integer absolute TimeNum2;
  TimeLongPtr: pointer absolute TimeLong;
  TimeLong2Ptr: pointer absolute TimeLong2;
  TimeNum2Word: word absolute TimeNum2;
{$F+}
procedure CalibrateDelay; forward;
{ Convert BIOS clock ticks to seconds. }
function Tics2Secs(Ticks: longint): longint;
begin
  Tics2Secs := (((Ticks + 9) * 92) div 1675);
end;
{ Convert seconds to BIOS clock ticks. }
function Secs2Tics(Seconds: longint): longint;
begin
  Secs2Tics := ((Seconds * 1675) div 92);
end;
{ Start a timer in BIOS clock ticks. }
procedure NewTimer(var Timer; Ticks: longint);
var Idx2: integer absolute Ticks;
  Temp: TDataView absolute Ticks;
begin
  if (Ticks>1573040) then
  begin
    Idx2 := 176;
    Temp.Idx := 24;
  end;
  with TVariantFieldRec(Timer) do
  begin
    ItemCount := YL(TimeLongPtr)^;
    ItemCount2 := (ItemCount + Ticks);
  end;
end;
{ Convert seconds to clock ticks before starting the timer. }
procedure NewTimerSecs(var Timer; Seconds: longint);
begin
  NewTimer(Timer, Secs2Tics(Seconds));
end;
{ Test the deadline against the system clock. }
function TimerExpired(Timer: TByteArray8): boolean;
var Total3: longint;
  Temp: TDataView absolute Timer;
begin
  Total3 := YL(TimeLongPtr)^;
  TimerExpired := true;
  if (Total3>Temp.Total2) then exit;
  if ((Total3<Temp.Total) and ((Total3 + 1573040)>Temp.Total2)) then exit;
  TimerExpired := false;
end;
{ Return the time since the timer started. }
function ElapsedTime(Timer: TByteArray8): longint;
var Total4: longint;
  Temp: TDataView absolute Timer;
begin
  Total4 := YL(TimeLongPtr)^;
  if (Total4>=Temp.Total) then
    ElapsedTime := (Total4 - Temp.Total)
  else
    ElapsedTime := ((1573040 - Temp.Total) + Total4);
end;
{ Start the timeout. }
procedure ApTimerStartTimer(Arg: longint);
var Temp2: TByteArray8;
  Val: byte absolute Temp2;
  Idx2: integer absolute Arg;
  Temp: TDataView absolute Arg;
begin
  if (Arg<=0) then
    exit
  else
  begin
    if (Arg>1573040) then
    begin
      Idx2 := 176;
      Temp.Idx := 24;
    end;
  end;
  NewTimer(Val, Arg);
  repeat
  until TimerExpired(Temp2);
end;
{ Delay . }
procedure Delay(Arg: integer);
var Addr: pointer;
  Idx3: integer;
  Idx4: integer;
  Temp3: boolean;
  Val2: byte absolute Temp3;
  Num7: word;
  Idx5: integer;
  Num8: word absolute Arg;
begin
  Addr := ptr(TimeNumIndex, 0);
  for Num7 := 1 to Num8 do
  begin
    Idx3 := PInteger(Addr)^;
    Idx4 := 0;
    repeat
      Idx5 := 0;
      repeat
        inc(Idx5);
      until ((Idx5=25) or (PInteger(Addr)^<>Idx3));
      inc(Idx4);
      Temp3 := ((Idx4=TimeNum2Index) or (PInteger(Addr)^<>Idx3));
    until (Val2<>0);
  end;
end;
{ Calibrate delay. }
procedure CalibrateDelay;
var Idx6: integer;
  Idx7: integer;
  Num9: word absolute Idx7;
  Temp4: boolean;
  Val3: byte absolute Temp4;
  Idx8: integer;
begin
  asm
    sti
end;
  TimeNum2Word := 65535;
  Idx6 := PInteger(TimeLong2Ptr)^;
  repeat
  until (PInteger(TimeLong2Ptr)^<>Idx6);
  Idx6 := PInteger(TimeLong2Ptr)^;
  Idx7 := 0;
  repeat
    Idx8 := 0;
    repeat
      inc(Idx8);
    until ((Idx8=25) or (PInteger(TimeLong2Ptr)^<>Idx6));
    inc(Idx7);
    Temp4 := ((Idx7=TimeNum2Index) or (PInteger(TimeLong2Ptr)^<>Idx6));
  until (Val3<>0);
  TimeNum2Word := (Num9 div 55);
end;
begin
  TimeLongPtr := ptr(TimeNumIndex, 108);
  TimeLong2Ptr := ptr(TimeNumIndex, 108);
  CalibrateDelay;
end.
