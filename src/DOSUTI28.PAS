{ DOS utilities. }
{$G+,A+}
unit DosUti28;
interface
uses TTypes, TermVars, Dos, TermCnst, TimeSlic, StriMess, OpCrt;
type
  TItems = array[0..16249] of Longint;
  TFields = record x: array[1..1] of Byte; v: Byte end;
  TFields2 = record x: array[1..2] of Byte; v: Byte end;
  TItems2 = array[0..16249] of TStr3;
  TFields3 = record x: array[1..2] of Byte; v: Word end;
  TFields4 = record x: array[1..4] of Byte; v: Word end;
  TFields5 = record x: array[1..10] of Byte; v: Word end;
  TFields6 = record x: array[1..6] of Byte; v: Word end;
  TFields7 = record x: array[1..8] of Byte; v: Word end;
var
  StopTimes: TItems absolute DosUArea40;                          { Clock end readings }
  StartTimes: TItems absolute DosUArea39;                         { Clock start readings }
  MonthAbbrevView: TItems2 absolute MonthAbbrev;
procedure ReadTimeDosUti28(Arg: Byte);
procedure DosUti28ReadTimeDosUti28(Arg: Byte);
function GetDosUti28(Arg: Byte): String;
function DosUti28GetDosUti28(Arg: Byte): Longint;
function DosUti28GetDosUti282(Arg: Byte): Longint;
function DosUti28ReadTimeDosUti282: String;
function DosUti28ReadTimeDosUti283: String;
function DosUti28GetDosUti283(Arg2: Word; Arg3: Word; Arg: Word): String;
function ReadDateDosUti28: String;
function DosUti28ReadTimeDosUti284: Word;
procedure UpdateDosUti28(Arg: Longint);
procedure DosUti28UpdateDosUti28(Arg: Longint);
function DosUti28ReadDateDosUti28: Byte;
function DosUti28GetDosUti284(Arg: Longint): String;
function DosUti28ReadDateDosUti282: Longint;
function DosUti28GetDosUti285(Arg: Word): String;
procedure DosUti28UpdateDosUti282;
procedure DosUti28UpdateDosUti283;
implementation

{$F+}
procedure ReadTimeDosUti28(Arg: Byte);
var
  Temp: Word;
  Total: Word;
  Num: Word;
  Temp2: Word;
begin
  GetTime(Temp, Total, Num, Temp2);                                   { Read the system clock. }
  StopTimes[Arg] := Temp2 + (Longint(Temp) * 360000 + Longint(Total) * 6000 + Longint(Num) * 100);
  while StartTimes[Arg]>StopTimes[Arg] do
  begin
    StopTimes[Arg] := StopTimes[Arg] + 8640000;
  end;
end;

{$F+}
procedure DosUti28ReadTimeDosUti28(Arg: Byte);
var
  Temp: Word;
  Total: Word;
  Num: Word;
  Temp2: Word;
begin
  GetTime(Temp, Total, Num, Temp2);                                   { Read the system clock. }
  StartTimes[Arg] := Temp2 + (Longint(Temp) * 360000 + Longint(Total) * 6000 + Longint(Num) * 100);
end;

{$F+}
function GetDosUti28(Arg: Byte): String;
var
  Total: Longint;
  Num: Word;
  Temp2: Word;
  Num2: Word;
  Num3: Word absolute Total;
begin
  Total := DosUti28GetDosUti28(Arg);
  Num := Num3 div 3600;
  Temp2 := Word((Total - Num * 3600) div 60);
  Num2 := Word(Total - Num * 3600 - Temp2 * 60);
  GetDosUti28 := StriMessGetStriMess3(Num, 2)+DosUArea26+StriMessGetStriMess3(Temp2, 2)+DosUArea26+StriMessGetStriMess3(
  Num2, 2);
end;

{$F+}
function DosUti28GetDosUti28(Arg: Byte): Longint;
begin
  ReadTimeDosUti28(Arg);
  DosUti28GetDosUti28 := (StopTimes[Arg] - StartTimes[Arg]) div 100;
end;

{$F+}
function DosUti28GetDosUti282(Arg: Byte): Longint;
begin
  ReadTimeDosUti28(Arg);
  DosUti28GetDosUti282 := StopTimes[Arg] - StartTimes[Arg];
end;

{$F+}
function DosUti28ReadTimeDosUti282: String;
var
  Temp3: TStr11;
  Num4: Word;
  Dispatch3: Word;
  Num5: Word;
  Dispatch4: Word;
  Temp4: TStr10 absolute Temp3;
  Temp5: TFields absolute Temp3;
  Temp6: TFields2 absolute Temp3;
begin
  GetTime(Num4, Dispatch3, Num5, Dispatch4);                          { Read the system clock. }
  if (DosUArea24 <> 0) or (DosUArea25 <> 0) then
  begin
    DosUti28ReadTimeDosUti282 := StriMessGetStriMess3(Num4, 2)+DosUArea26+StriMessGetStriMess3(Dispatch3, 2)+' ';
  end
  else
  begin
    if Num4 >= 12 then
    begin
      Temp4 := StriMessGetStriMess3(Num4 - 12, 2)+DosUArea26+StriMessGetStriMess3(Dispatch3, 2)+'p';
    end
    else
    begin
      Temp4 := StriMessGetStriMess3(Num4, 2)+DosUArea26+StriMessGetStriMess3(Dispatch3, 2)+'a';
    end;
    if Copy(Temp3, 1, 2)='00' then                                    { Extract the required part of the string. }
    begin
      Temp5.v := 49;
      Temp6.v := 50;
    end;
    DosUti28ReadTimeDosUti282 := Temp3;
  end;
end;

{$F+}
function DosUti28ReadTimeDosUti283: String;
var
  Temp3: TStr11;
  Num4: Word;
  Dispatch3: Word;
  Num5: Word;
  Dispatch4: Word;
  Temp4: TStr10 absolute Temp3;
  Temp5: TFields absolute Temp3;
  Temp6: TFields2 absolute Temp3;
begin
  GetTime(Num4, Dispatch3, Num5, Dispatch4);                          { Read the system clock. }
  if (DosUArea24 <> 0) or (DosUArea25 <> 0) then
  begin
    DosUti28ReadTimeDosUti283 := StriMessGetStriMess3(Num4, 2)+DosUArea26+StriMessGetStriMess3(Dispatch3, 2)+DosUArea26+
  StriMessGetStriMess3(Num5, 2)+' ';
  end
  else
  begin
    if Num4 >= 12 then
    begin
      Temp4 := StriMessGetStriMess3(Num4 - 12, 2)+DosUArea26+StriMessGetStriMess3(Dispatch3, 2)+DosUArea26+
  StriMessGetStriMess3(Num5, 2)+'p';
    end
    else
    begin
      Temp4 := StriMessGetStriMess3(Num4, 2)+DosUArea26+StriMessGetStriMess3(Dispatch3, 2)+DosUArea26+
  StriMessGetStriMess3(Num5, 2)+'a';
    end;
    if Copy(Temp3, 1, 2)='00' then                                    { Extract the required part of the string. }
    begin
      Temp5.v := 49;
      Temp6.v := 50;
    end;
    DosUti28ReadTimeDosUti283 := Temp3;
  end;
end;

{$F+}
function DosUti28GetDosUti283(Arg2: Word; Arg3: Word; Arg: Word): String;
begin
  if (DosUArea24 <> 0) or (DosUArea25 <> 0) then
  begin
    DosUti28GetDosUti283 := StriMessGetStriMess3(Arg2, 2)+DosUArea26+StriMessGetStriMess3(Arg3, 2)+DosUArea26+
  StriMessGetStriMess3(Arg, 2)+' ';
  end
  else if Arg2 >= 12 then
  begin
    DosUti28GetDosUti283 := StriMessGetStriMess3(Arg2 - 12, 2)+DosUArea26+StriMessGetStriMess3(Arg3, 2)+DosUArea26+
  StriMessGetStriMess3(Arg, 2)+'p';
  end
  else
  begin
    DosUti28GetDosUti283 := StriMessGetStriMess3(Arg2, 2)+DosUArea26+StriMessGetStriMess3(Arg3, 2)+DosUArea26+
  StriMessGetStriMess3(Arg, 2)+'a';
  end;
end;

{$F+}
function ReadDateDosUti28: String;
var
  Temp: Word;
  Total: Word;
  Num: Word;
  Temp2: Word;
begin
  GetDate(Temp, Total, Num, Temp2);                                   { Read the system date. }
  ReadDateDosUti28 := StriMessGetStriMess(Num, 2)+ClosArea63+MonthAbbrevView[Total]+ClosArea63+StriMessGetStriMess2(Temp);
end;

{$F+}
function DosUti28ReadTimeDosUti284: Word;
var
  Total: Word;
  Num: Word;
  Temp2: Word;
  Num2: Word;
begin
  GetTime(Total, Num, Temp2, Num2);                                   { Read the system clock. }
  DosUti28ReadTimeDosUti284 := Total * 60 + Num;
end;

{$F+}
procedure UpdateDosUti28(Arg: Longint);
begin
  DosUti28ReadTimeDosUti28(0);
  while DosUti28GetDosUti282(0)<Arg do
  begin
    TimeSlicUpdateTimeSlic;
  end;
end;

{$F+}
procedure DosUti28UpdateDosUti28(Arg: Longint);
begin
  Arg := Arg div 20;
  while (Arg>0) and (KeyReady = 0) do
  begin
    UpdateDosUti28(20);
    Dec(Arg);
  end;
end;

{$F+}
function DosUti28ReadDateDosUti28: Byte;
var
  Total: TByteArray3;
  Num: Word;
  Temp2: Word;
  Num2: Word;
  Num3: Word absolute Total;
  vAb: Byte absolute Num2;
begin
  GetDate(Num3, Num, Temp2, Num2);                                    { Read the system date. }
  DosUti28ReadDateDosUti28 := vAb;
end;

{$F+}
function DosUti28GetDosUti284(Arg: Longint): String;
var
  Total: Longint;
  Temp2: Longint;
  TextBuf: String;
  Temp7: TFields absolute TextBuf;
begin
  Total := Arg div 60;
  Temp2 := Arg mod 60;
  Str(Temp2: 2, TextBuf);                                             { Convert the number to text. }
  if Temp7.v = 32 then
  begin
    Temp7.v := 48;
  end;
  DosUti28GetDosUti284 := StriMessGetStriMess(Total, 4)+DosUArea26+TextBuf;
end;

{$F+}
function DosUti28ReadDateDosUti282: Longint;
var
  Dispatch3: TByteArray12;
  Num5: Word;
  Total2: Longint;
  Num6: Word absolute Dispatch3;
  Temp8: TFields3 absolute Dispatch3;
  Temp9: TFields4 absolute Dispatch3;
  Temp10: TFields5 absolute Dispatch3;
  Temp11: TFields6 absolute Dispatch3;
  Temp12: TFields7 absolute Dispatch3;
begin
  GetDate(Num6, Temp8.v, Temp9.v, Temp10.v);                          { Read the system date. }
  GetTime(Temp11.v, Temp12.v, Temp10.v, Num5);
  PackTime(DateTime(Dispatch3), Total2);
  DosUti28ReadDateDosUti282 := Total2;
end;

{$F+}
function DosUti28GetDosUti285(Arg: Word): String;
begin
  if DosUArea24 <> 0 then
  begin
    DosUti28GetDosUti285 := StriMessClearStriMess(StriMessGetStriMess(Arg div 60, 2)+DosUArea26+StriMessGetStriMess3(Arg
  mod 60, 2), 5)+' ';
  end
  else if Arg div 60 >= 12 then
  begin
    DosUti28GetDosUti285 := StriMessClearStriMess(StriMessGetStriMess(Arg div 60 - 12, 2)+DosUArea26+StriMessGetStriMess3(
  Arg mod 60, 2)+'p', 5);
  end
  else
  begin
    DosUti28GetDosUti285 := StriMessClearStriMess(StriMessGetStriMess(Arg div 60, 2)+DosUArea26+StriMessGetStriMess3(Arg
  mod 60, 2)+'a', 5);
  end;
end;

{$F+}
procedure DosUti28UpdateDosUti282;
var
  Value: Byte;
  Temp: TByteArray1;
begin
  for Value := 0 to 8 do
  begin
    DosUti28ReadTimeDosUti28(Value);
  end;
end;

{$F+}
procedure DosUti28UpdateDosUti283;
begin
  DosUti28UpdateDosUti282;
end;

end.
