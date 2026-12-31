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
function MenuFmtGet: longint;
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
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Num6: word absolute Buf194;
begin
  Total8 := ElapsedSecs(Arg);
  ClockHour := Num6 div 3600;
  ClockMinute := (Total8 - (3600 * ClockHour)) div 60;
  ClockSecond := (Total8 - (3600 * ClockHour)) - (60 * ClockMinute);
  GetMenuFmt := ZeroPad(ClockHour, 2)+MenuArea+ZeroPad(ClockMinute, 2)+MenuArea+ZeroPad(ClockSecond, 2);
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
  Buf195: array[1..10] of byte;
  Val: byte absolute Buf195;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf196: byte;
  Temp: TStr10 absolute Buf196;
begin
  gettime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  if (MenuFlag<>0) or (MenuFlag2<>0) then begin
    MenuFmtReadTime2 := ZeroPad(ClockHour, 2)+MenuArea+ZeroPad(ClockMinute, 2)+' ';
  end else begin
    if ClockHour>=12 then begin
      Temp := ZeroPad(ClockHour - 12, 2)+MenuArea+ZeroPad(ClockMinute, 2)+'p';
    end else begin
      Temp := ZeroPad(ClockHour, 2)+MenuArea+ZeroPad(ClockMinute, 2)+'a';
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
  Buf195: array[1..10] of byte;
  Val: byte absolute Buf195;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf196: byte;
  Temp: TStr10 absolute Buf196;
begin
  gettime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  if (MenuFlag<>0) or (MenuFlag2<>0) then begin
    MenuFmtReadTime3 := ZeroPad(ClockHour, 2)+MenuArea+ZeroPad(ClockMinute, 2)+MenuArea+ZeroPad(ClockSecond, 2)+' ';
  end else begin
    if ClockHour>=12 then begin
      Temp := ZeroPad(ClockHour - 12, 2)+MenuArea+ZeroPad(ClockMinute, 2)+MenuArea+ZeroPad(ClockSecond, 2)+'p';
    end else begin
      Temp := ZeroPad(ClockHour, 2)+MenuArea+ZeroPad(ClockMinute, 2)+MenuArea+ZeroPad(ClockSecond, 2)+'a';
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
    GetMenuFmt2 := ZeroPad(Arg, 2)+MenuArea+ZeroPad(Arg2, 2)+MenuArea+ZeroPad(Arg3, 2)+' ';
  end else begin
    if Arg>=12 then begin
      GetMenuFmt2 := ZeroPad(Arg - 12, 2)+MenuArea+ZeroPad(Arg2, 2)+MenuArea+ZeroPad(Arg3, 2)+'p';
    end else begin
      GetMenuFmt2 := ZeroPad(Arg, 2)+MenuArea+ZeroPad(Arg2, 2)+MenuArea+ZeroPad(Arg3, 2)+'a';
    end;
  end;
end;
{ Read the system date. }
function MenuFmtReadDate: string;
begin
  getdate(MenuNum, MenuNum2, MenuNum3, MenuNum4);
  MenuFmtReadDate := NumberField(MenuNum3, 2)+NodeArea+MonthAbbrevBuffer[MenuNum2]+NodeArea+LongStr(MenuNum);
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
{ Convert the number to text. }
function TimeMenuFmt2(Arg: longint): string;
var
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Buf197: array[1..4] of byte;
  Temp2: longint absolute Buf197;
  Buf198: array[1..254] of byte;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Temp3: string absolute Val6;
begin
  Total8 := Arg div 60;
  Temp2 := Arg mod 60;
  str(Temp2: 2, Temp3);
  if Val5=32 then begin
    Val5 := 48;
  end;
  TimeMenuFmt2 := NumberField(Total8, 4)+MenuArea+Temp3;
end;
{ Read the system date. }
function MenuFmtGet: longint;
var
  Buf199: array[1..2] of byte;
  Num7: word absolute Buf199;
  Buf197: array[1..2] of byte;
  Num8: word absolute Buf197;
  Buf195: array[1..2] of byte;
  Num9: word absolute Buf195;
  Buf196: array[1..2] of byte;
  Num10: word absolute Buf196;
  Buf200: array[1..2] of byte;
  Num11: word absolute Buf200;
  Buf201: array[1..2] of byte;
  Num12: word absolute Buf201;
  Temp4: TByteArray12 absolute Buf201;
  Buf202: array[1..2] of byte;
  Num13: word absolute Buf202;
  Buf203: array[1..4] of byte;
  Total9: longint absolute Buf203;
begin
  getdate(Num12, Num11, Num10, Num7);
  gettime(Num9, Num8, Num7, Num13);
  packtime(DateTime(Temp4), Total9);
  MenuFmtGet := Total9;
end;
begin
  for MenuFlag3 := 0 to 8 do begin
    StartClock(MenuFlag3);                                              { Mark the start of the interval. }
  end;
end.
