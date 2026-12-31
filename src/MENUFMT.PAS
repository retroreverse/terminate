{ Menus. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit MenuFmt;
interface
uses TTypes;
procedure StartClock(Clock: byte);
function GetMenuFmt(Arg: byte): string;
function ElapsedSecs(Clock: byte): longint;
function ElapsedTicks(Clock: byte): longint;
function MenuFmtReadTime2: string;
function MenuFmtReadTime3: string;
function GetMenuFmt2(Arg: word; Arg2: word; Arg3: word): string;
function MenuFmtReadDate: string;
function MenuFmtReadTime4: word;
procedure WaitTicks(Ticks: longint);
procedure ScanMenuFmt(Arg: longint);
function MenuFmtReadDate2: byte;
function TimeMenuFmt2(Arg: longint): string;
procedure MenuFmtReadTime(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TaskEnv, StrUtil, OpCrt;
var
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  MenuNum4Value: byte absolute MenuNum4;
  StartTimes: array[0..1] of longint absolute MenuBuf;            { Clock start readings }
  StopTimes: array[0..1] of longint absolute MenuBuf2;            { Clock end readings }
{ Read the system clock. }
procedure MenuFmtReadTime(Arg: byte);
begin
  gettime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  StopTimes[Arg] := ClockFrac + (((longint(ClockHour) * 360000) + (longint(ClockMinute) * 6000)) + (longint(ClockSecond)
  * 100));
  while StartTimes[Arg]>StopTimes[Arg] do begin
    StopTimes[Arg] := StopTimes[Arg] + 8640000;
  end;
end;
{ Record the start time in hundredths of a second. }
procedure StartClock(Clock: byte);
begin
  gettime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  StartTimes[Clock] := ClockFrac + (((longint(ClockHour) * 360000) + (longint(ClockMinute) * 6000)) + (longint(
  ClockSecond) * 100));
end;
{ Return the menu state. }
function GetMenuFmt(Arg: byte): string;
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Num6: word absolute Buf190;
begin
  Total8 := ElapsedSecs(Arg);
  ClockHour := Num6 div 3600;
  ClockMinute := (Total8 - (3600 * ClockHour)) div 60;
  ClockSecond := (Total8 - (3600 * ClockHour)) - (60 * ClockMinute);
  GetMenuFmt := ZeroPad(ClockHour, 2)+MenuArea2+ZeroPad(ClockMinute, 2)+MenuArea2+ZeroPad(ClockSecond, 2);
end;
{ Return the number of whole seconds on this clock. }
function ElapsedSecs(Clock: byte): longint;
begin
  MenuFmtReadTime(Clock);
  ElapsedSecs := (StopTimes[Clock] - StartTimes[Clock]) div 100;
end;
{ Elapsed ticks. }
function ElapsedTicks(Clock: byte): longint;
begin
  MenuFmtReadTime(Clock);
  ElapsedTicks := StopTimes[Clock] - StartTimes[Clock];
end;
{ Read the system clock. }
function MenuFmtReadTime2: string;
var
  Buf191: array[1..10] of byte;
  Val: byte absolute Buf191;
  Val2: byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Temp: TStr10 absolute Val4;
begin
  gettime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  if (MenuFlag<>0) or (MenuFlag2<>0) then begin
    MenuFmtReadTime2 := ZeroPad(ClockHour, 2)+MenuArea2+ZeroPad(ClockMinute, 2)+' ';
  end else begin
    if ClockHour>=12 then begin
      Temp := ZeroPad(ClockHour - 12, 2)+MenuArea2+ZeroPad(ClockMinute, 2)+'p';
    end else begin
      Temp := ZeroPad(ClockHour, 2)+MenuArea2+ZeroPad(ClockMinute, 2)+'a';
    end;
    if copy(Temp, 1, 2)='00' then begin
      Val3 := 49;
      Val := 50;
    end;
    MenuFmtReadTime2 := Temp;
  end;
end;
{ Read the system clock. }
function MenuFmtReadTime3: string;
var
  Buf191: array[1..10] of byte;
  Val: byte absolute Buf191;
  Val2: byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Temp: TStr10 absolute Val4;
begin
  gettime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  if (MenuFlag<>0) or (MenuFlag2<>0) then begin
    MenuFmtReadTime3 := ZeroPad(ClockHour, 2)+MenuArea2+ZeroPad(ClockMinute, 2)+MenuArea2+ZeroPad(ClockSecond, 2)+' ';
  end else begin
    if ClockHour>=12 then begin
      Temp := ZeroPad(ClockHour - 12, 2)+MenuArea2+ZeroPad(ClockMinute, 2)+MenuArea2+ZeroPad(ClockSecond, 2)+'p';
    end else begin
      Temp := ZeroPad(ClockHour, 2)+MenuArea2+ZeroPad(ClockMinute, 2)+MenuArea2+ZeroPad(ClockSecond, 2)+'a';
    end;
    if copy(Temp, 1, 2)='00' then begin
      Val3 := 49;
      Val := 50;
    end;
    MenuFmtReadTime3 := Temp;
  end;
end;
{ Return the menu state. }
function GetMenuFmt2(Arg: word; Arg2: word; Arg3: word): string;
begin
  if (MenuFlag<>0) or (MenuFlag2<>0) then begin
    GetMenuFmt2 := ZeroPad(Arg, 2)+MenuArea2+ZeroPad(Arg2, 2)+MenuArea2+ZeroPad(Arg3, 2)+' ';
  end else begin
    if Arg>=12 then begin
      GetMenuFmt2 := ZeroPad(Arg - 12, 2)+MenuArea2+ZeroPad(Arg2, 2)+MenuArea2+ZeroPad(Arg3, 2)+'p';
    end else begin
      GetMenuFmt2 := ZeroPad(Arg, 2)+MenuArea2+ZeroPad(Arg2, 2)+MenuArea2+ZeroPad(Arg3, 2)+'a';
    end;
  end;
end;
{ Read the system date. }
function MenuFmtReadDate: string;
begin
  getdate(MenuNum, MenuNum2, MenuNum3, MenuNum4);
  MenuFmtReadDate := NumberField(MenuNum3, 2)+MenuArea+MonthAbbrevBuffer[MenuNum2]+MenuArea+LongStr(MenuNum);
end;
{ Read the system clock. }
function MenuFmtReadTime4: word;
begin
  gettime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  MenuFmtReadTime4 := (60 * ClockHour) + ClockMinute;
end;
{ Mark the start of the interval. }
procedure WaitTicks(Ticks: longint);
var
  Arg4: array[1..4] of byte;
begin
  StartClock(0);
  while ElapsedTicks(0)<Ticks do begin
    RunTaskEnv2;
  end;
end;
{ Scan the menu state. }
procedure ScanMenuFmt(Arg: longint);
begin
  Arg := Arg div 20;
  while (Arg>0) and (KeyReady=0) do begin
    WaitTicks(20);
    dec(Arg, 1);
  end;
end;
{ Read the system date. }
function MenuFmtReadDate2: byte;
begin
  getdate(MenuNum, MenuNum2, MenuNum3, MenuNum4);
  MenuFmtReadDate2 := MenuNum4Value;
end;
{ Mark the start of the interval. }
function TimeMenuFmt2(Arg: longint): string;
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Buf192: array[1..4] of byte;
  Temp2: longint absolute Buf192;
  Buf193: array[1..254] of byte;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Temp3: string absolute Val7;
begin
  Total8 := Arg div 60;
  Temp2 := Arg mod 60;
  str(Temp2: 2, Temp3);
  if Val6=32 then begin
    Val6 := 48;
  end;
  TimeMenuFmt2 := NumberField(Total8, 4)+MenuArea2+Temp3;
end;
begin
  for MenuFlag3 := 0 to 8 do begin
    StartClock(MenuFlag3);
  end;
end.
