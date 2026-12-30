{ Menus. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit MenuFmt;
interface
uses Imports;
procedure MenuFmtReadTime(Arg4: byte);
procedure StartClock(Clock: byte);
function GetMenuFmt(Arg4: byte): string;
function ElapsedSecs(Clock: byte): longint;
function ElapsedTicks(Clock: byte): longint;
function MenuFmtReadTime2: string;
function MenuFmtReadTime3: string;
function GetMenuFmt2(Arg3: word; Arg5: word; Arg4: word): string;
function MenuFmtGetMenuFmt6: string;
function MenuFmtGetMenuFmt7: word;
procedure WaitTicks(Ticks: longint);
procedure ScanMenuFmt(Arg4: longint);
function MenuFmtGetMenuFmt8: char;
function TimeMenuFmt2(Arg4: longint): string;
function MenuFmtGetMenuFmt9: longint;
function MenuFmtGetMenuFmt10(Arg4: word): TStr10;
procedure MenuFmtUpdateMenuFmt4;
procedure MenuFmtUpdateMenuFmt5;
implementation

procedure MenuFmtReadTime(Arg4: byte);
var
  ClockHour: word;
  ClockMinute: word;
  ClockSecond: word;
  ClockFrac: word;                                                { Hundredths of a second }

begin
  GetTime(ClockHour, ClockMinute, ClockSecond, ClockFrac);            { Read the system clock. }
  StopTimes[Arg4] := ClockFrac+(ClockHour*360000+longint(ClockMinute)*6000+longint(ClockSecond)*100);
  while StartTimes[Arg4]>StopTimes[Arg4] do begin
    StopTimes[Arg4] := StopTimes[Arg4]+8640000;
  end;
end;


{ Record the start time in hundredths of a second. }
procedure StartClock(Clock: byte);
var
  ClockHour: word;
  ClockMinute: word;
  ClockSecond: word;
  ClockFrac: word;                                                { Hundredths of a second }

begin
  GetTime(ClockHour, ClockMinute, ClockSecond, ClockFrac);
  StartTimes[Clock] := ClockFrac+(ClockHour*360000+longint(ClockMinute)*6000+longint(ClockSecond)*100);
end;


function GetMenuFmt(Arg4: byte): string;
var
  Total: longint;
  Temp: word;
  Temp2: word;
  Temp3: word;
  Num: word absolute Total;

begin
  Total := ElapsedSecs(Arg4);
  Temp := Num div 3600;
  Temp2 := (Total-3600*Temp) div 60;
  Temp3 := Total-3600*Temp-60*Temp2;
  GetMenuFmt := ZeroPad(Temp, 2)+MenuArea2+ZeroPad(Temp2, 2)+MenuArea2+ZeroPad(Temp3, 2);
end;


{ Return the number of whole seconds on this clock. }
function ElapsedSecs(Clock: byte): longint;

begin
  MenuFmtReadTime(Clock);
  ElapsedSecs := (StopTimes[Clock]-StartTimes[Clock]) div 100;
end;


function ElapsedTicks(Clock: byte): longint;

begin
  MenuFmtReadTime(Clock);
  ElapsedTicks := StopTimes[Clock]-StartTimes[Clock];
end;


function MenuFmtReadTime2: string;
var
  Value: TByteArray1;
  Temp4: TStr10;
  Temp5: word;
  Temp6: word;
  Temp7: TByteArray2;
  Temp8: TByteArray2;
  Temp9: TFields absolute Temp4;
  Temp10: TFields2 absolute Temp4;

begin
  GetTime(Temp5, Temp6, Temp7, Temp8);                                { Read the system clock. }
  if MenuArea or (FidoArea14<>0) then begin
    MenuFmtReadTime2 := ZeroPad(Temp5, 2)+MenuArea2+ZeroPad(Temp6, 2)+' ';
  end else begin
    if Temp5>=12 then begin
      Temp4 := ZeroPad(Temp5-12, 2)+MenuArea2+ZeroPad(Temp6, 2)+'p';
    end else begin
      Temp4 := ZeroPad(Temp5, 2)+MenuArea2+ZeroPad(Temp6, 2)+'a';
    end;
    if copy(Temp4, 1, 2)='00' then begin
      Temp9.f := 49;
      Temp10.f := 50;
    end;
    MenuFmtReadTime2 := Temp4;
  end;
end;


function MenuFmtReadTime3: string;
var
  Value: TByteArray1;
  Temp4: TStr10;
  Temp5: word;
  Temp6: word;
  Temp7: word;
  Temp8: TByteArray2;
  Temp9: TFields absolute Temp4;
  Temp10: TFields2 absolute Temp4;

begin
  GetTime(Temp5, Temp6, Temp7, Temp8);                                { Read the system clock. }
  if MenuArea or (FidoArea14<>0) then begin
    MenuFmtReadTime3 := ZeroPad(Temp5, 2)+MenuArea2+ZeroPad(Temp6, 2)+MenuArea2+ZeroPad(Temp7, 2)+' ';
  end else begin
    if Temp5>=12 then begin
      Temp4 := ZeroPad(Temp5-12, 2)+MenuArea2+ZeroPad(Temp6, 2)+MenuArea2+ZeroPad(Temp7, 2)+'p';
    end else begin
      Temp4 := ZeroPad(Temp5, 2)+MenuArea2+ZeroPad(Temp6, 2)+MenuArea2+ZeroPad(Temp7, 2)+'a';
    end;
    if copy(Temp4, 1, 2)='00' then begin
      Temp9.f := 49;
      Temp10.f := 50;
    end;
    MenuFmtReadTime3 := Temp4;
  end;
end;


function GetMenuFmt2(Arg3: word; Arg5: word; Arg4: word): string;

begin
  if MenuArea or (FidoArea14<>0) then begin
    GetMenuFmt2 := ZeroPad(Arg3, 2)+MenuArea2+ZeroPad(Arg5, 2)+MenuArea2+ZeroPad(Arg4, 2)+' ';
  end else if Arg3>=12 then begin
    GetMenuFmt2 := ZeroPad(Arg3-12, 2)+MenuArea2+ZeroPad(Arg5, 2)+MenuArea2+ZeroPad(Arg4, 2)+'p';
  end else begin
    GetMenuFmt2 := ZeroPad(Arg3, 2)+MenuArea2+ZeroPad(Arg5, 2)+MenuArea2+ZeroPad(Arg4, 2)+'a';
  end;
end;


function MenuFmtGetMenuFmt6: string;
var
  Num2: word;
  Total: word;
  Temp: word;
  Temp2: TByteArray2;

begin
  GetDate(Num2, Total, Temp, Temp2);                                  { Read the system date. }
  MenuFmtGetMenuFmt6 := NumberField(Temp, 2)+NodeArea7+MonthAbbrevView[Total]+NodeArea7+LongStr(Num2);
end;


function MenuFmtGetMenuFmt7: word;
var
  Total: word;
  Temp: word;
  Temp2: TByteArray2;
  Temp3: TByteArray2;

begin
  GetTime(Total, Temp, Temp2, Temp3);                                 { Read the system clock. }
  MenuFmtGetMenuFmt7 := 60*Total+Temp;
end;


procedure WaitTicks(Ticks: longint);

begin
  StartClock(0);
  while ElapsedTicks(0)<Ticks do begin
    TaskEnvUpdateTaskEnv5;
  end;
end;


procedure ScanMenuFmt(Arg4: longint);

begin
  Arg4 := Arg4 div 20;
  while (Arg4>0) and not GetScreSave do begin
    WaitTicks(20);
    dec(Arg4, 1);
  end;
end;


function MenuFmtGetMenuFmt8: char;
var
  Total: TByteArray3;
  Temp: TByteArray2;
  Temp2: TByteArray2;
  Temp11: TByteArray1;
  Temp3: byte;

begin
  GetDate(Total, Temp, Temp2, Temp3);                                 { Read the system date. }
  MenuFmtGetMenuFmt8 := char(Temp3);
end;


function TimeMenuFmt2(Arg4: longint): string;
var
  Total: longint;
  Temp2: longint;
  Temp12: string;
  Temp13: TFields absolute Temp12;

begin
  Total := Arg4 div 60;
  Temp2 := Arg4 mod 60;
  str(Temp2: 2, Temp12);                                              { Convert the number to text. }
  if Temp13.f=32 then begin
    Temp13.f := 48;
  end;
  TimeMenuFmt2 := NumberField(Total, 4)+MenuArea2+Temp12;
end;


function MenuFmtGetMenuFmt9: longint;
var
  Temp: TByteArray2;
  Temp2: TByteArray2;
  Temp3: TByteArray2;
  Temp4: TByteArray2;
  Temp5: TByteArray2;
  Temp6: TByteArray2;
  Temp7: TByteArray2;
  Total2: longint;

begin
  GetDate(Temp6, Temp5, Temp4, Temp);                                 { Read the system date. }
  GetTime(Temp3, Temp2, Temp, Temp7);
  PackTime(Temp6, Total2);
  MenuFmtGetMenuFmt9 := Total2;
end;


function MenuFmtGetMenuFmt10(Arg4: word): TStr10;

begin
  if MenuArea then begin
    MenuFmtGetMenuFmt10 := PadRight(NumberField(Arg4 div 60, 2)+MenuArea2+ZeroPad(Arg4 mod 60, 2), 5)+' ';
  end else if Arg4 div 60>=12 then begin
    MenuFmtGetMenuFmt10 := PadRight(NumberField(Arg4 div 60-12, 2)+MenuArea2+ZeroPad(Arg4 mod 60, 2)+'p', 5);
  end else begin
    MenuFmtGetMenuFmt10 := PadRight(NumberField(Arg4 div 60, 2)+MenuArea2+ZeroPad(Arg4 mod 60, 2)+'a', 5);
  end;
end;


procedure MenuFmtUpdateMenuFmt4;
var
  Value: byte;

begin
  for Value := 0 to 8 do begin
    StartClock(Value);                                                { Mark the start of the interval. }
  end;
end;


procedure MenuFmtUpdateMenuFmt5;

begin
  MenuFmtUpdateMenuFmt4;
end;

end.
