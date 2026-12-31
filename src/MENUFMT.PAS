{ Menus. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit MenuFmt;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure StartClock(Clock: byte);
function GetMenuFmt(Arg: byte): string;
function ElapsedSecs(Clock: byte): longint;
function ElapsedTicks(Clock: byte): longint;
function MenuFmtReadTime2: string;
function MenuFmtReadTime3: string;
function GetMenuFmt2(Arg2: integer; Arg3: integer; Arg: integer): string;
function MenuFmtReadDate: string;
function MenuFmtReadTime4: word;
procedure WaitTicks(Ticks: longint);
procedure ScanMenuFmt(Arg: longint);
function MenuFmtReadDate2: byte;
function TimeMenuFmt(Arg: longint): string;
implementation
uses StrUtil, TaskEnv, OpCrt;
type
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TStr10);
    1: (Temp2: TStr11);
    2: (Buf2: array[1..12] of byte);
    3: (Filler: array[1..1] of byte; Val: byte);
    4: (Filler2: array[1..2] of byte; Val2: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp: TStr10);
    1: (Temp2: TStr11);
    2: (Buf3: array[1..12] of byte);
    3: (Filler3: array[1..1] of byte; Val: byte);
    4: (Filler4: array[1..2] of byte; Val2: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp3: string);
    1: (Buf4: array[1..256] of byte);
    2: (Filler5: array[1..1] of byte; Val3: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  MonthAbbrevBuffer: array[0..16379] of TBlock4 absolute MonthAbbrev;
  MenuBufBuffer: array[0..16379] of longint absolute MenuBuf;
  MenuBuf2Buffer: array[0..16379] of longint absolute MenuBuf2;
  SetuNum4Value: byte absolute SetuNum4;
  MenuNum10Value: byte absolute MenuNum10;
  MenuNum11Value: byte absolute MenuNum11;
  MenuNum4Index: integer absolute MenuNum4;
  MenuNum5Index: integer absolute MenuNum5;
  MenuNum8Index: integer absolute MenuNum8;
  MenuNumView: TStr1 absolute MenuNum;
  MenuNum2View: TStr1 absolute MenuNum2;
  MenuNumText: string absolute MenuNum;
  MenuNum2Text: string absolute MenuNum2;
  MenuNum3Word: word absolute MenuNum3;
  MenuNum4Word: word absolute MenuNum4;
  MenuNum5Word: word absolute MenuNum5;
  MenuNum6Word: word absolute MenuNum6;
  MenuNum7Word: word absolute MenuNum7;
  MenuNum8Word: word absolute MenuNum8;
  MenuNum9Word: word absolute MenuNum9;
  MenuNum10Word: word absolute MenuNum10;
{$F+}
procedure MenuFmtReadTime(Arg: byte); forward;
{ Read the system clock. }
procedure MenuFmtReadTime(Arg: byte);
begin
  gettime(MenuNum3Word, MenuNum4Word, MenuNum5Word, MenuNum6Word);
  MenuBuf2Buffer[Arg] := (MenuNum6Word + (((longint(MenuNum3Word) * 360000) + (longint(MenuNum4Word) * 6000)) + (longint(
  MenuNum5Word) * 100)));
  while (MenuBufBuffer[Arg]>MenuBuf2Buffer[Arg]) do
    MenuBuf2Buffer[Arg] := (MenuBuf2Buffer[Arg] + 8640000);
end;
{ Record the start time in hundredths of a second. }
procedure StartClock(Clock: byte);
begin
  gettime(MenuNum3Word, MenuNum4Word, MenuNum5Word, MenuNum6Word);
  MenuBufBuffer[Clock] := (MenuNum6Word + (((longint(MenuNum3Word) * 360000) + (longint(MenuNum4Word) * 6000)) + (longint(
  MenuNum5Word) * 100)));
end;
{ Return the menu state. }
function GetMenuFmt(Arg: byte): string;
var Total: longint;
  Num7: word absolute Total;
begin
  Total := ElapsedSecs(Arg);
  MenuNum3Word := (Num7 div 3600);
  MenuNum4Index := ((Total - (MenuNum3Word * 3600)) div 60);
  MenuNum5Index := ((Total - (MenuNum3Word * 3600)) - (MenuNum4Word * 60));
  GetMenuFmt := ZeroPad(MenuNum3Word, 2)+MenuNum2Text+ZeroPad(MenuNum4Word, 2)+MenuNum2Text+ZeroPad(MenuNum5Word, 2);
end;
{ Return the number of whole seconds on this clock. }
function ElapsedSecs(Clock: byte): longint;
begin
  MenuFmtReadTime(Clock);
  ElapsedSecs := ((MenuBuf2Buffer[Clock] - MenuBufBuffer[Clock]) div 100);
end;
{ Elapsed ticks. }
function ElapsedTicks(Clock: byte): longint;
begin
  MenuFmtReadTime(Clock);
  ElapsedTicks := (MenuBuf2Buffer[Clock] - MenuBufBuffer[Clock]);
end;
{ Read the system clock. }
function MenuFmtReadTime2: string;
var Temp4: TVariantFieldRec;
begin
  gettime(MenuNum3Word, MenuNum4Word, MenuNum5Word, MenuNum6Word);
  if (SetuNum4Value<>0) then
    MenuFmtReadTime2 := ZeroPad(MenuNum3Word, 2)+MenuNum2Text+ZeroPad(MenuNum4Word, 2)+' '
  else
  begin
    if (MenuNum3Word>=12) then
      Temp4.Temp := ZeroPad((MenuNum3Word - 12), 2)+MenuNum2Text+ZeroPad(MenuNum4Word, 2)+'p'
    else
      Temp4.Temp := ZeroPad(MenuNum3Word, 2)+MenuNum2Text+ZeroPad(MenuNum4Word, 2)+'a';
    if (copy(Temp4.Temp2, 1, 2)='00') then
    begin
      Temp4.Val := 49;
      Temp4.Val2 := 50;
    end;
    MenuFmtReadTime2 := Temp4.Temp2;
  end;
end;
{ Read the system clock. }
function MenuFmtReadTime3: string;
var Temp4: TVariantFieldRec2;
begin
  gettime(MenuNum3Word, MenuNum4Word, MenuNum5Word, MenuNum6Word);
  if (SetuNum4Value<>0) then
    MenuFmtReadTime3 := ZeroPad(MenuNum3Word, 2)+MenuNum2Text+ZeroPad(MenuNum4Word, 2)+MenuNum2Text+ZeroPad(MenuNum5Word,
  2)+' '
  else
  begin
    if (MenuNum3Word>=12) then
      Temp4.Temp := ZeroPad((MenuNum3Word - 12), 2)+MenuNum2Text+ZeroPad(MenuNum4Word, 2)+MenuNum2Text+ZeroPad(
  MenuNum5Word, 2)+'p'
    else
      Temp4.Temp := ZeroPad(MenuNum3Word, 2)+MenuNum2Text+ZeroPad(MenuNum4Word, 2)+MenuNum2Text+ZeroPad(MenuNum5Word, 2)+
  'a';
    if (copy(Temp4.Temp2, 1, 2)='00') then
    begin
      Temp4.Val := 49;
      Temp4.Val2 := 50;
    end;
    MenuFmtReadTime3 := Temp4.Temp2;
  end;
end;
{ Return the menu state. }
function GetMenuFmt2(Arg2: integer; Arg3: integer; Arg: integer): string;
var ParamView: word absolute Arg2;
  Num8: word absolute Arg3;
  Num9: word absolute Arg;
begin
  if (SetuNum4Value<>0) then
    GetMenuFmt2 := ZeroPad(ParamView, 2)+MenuNum2Text+ZeroPad(Num8, 2)+MenuNum2Text+ZeroPad(Num9, 2)+' '
  else
  begin
    if (ParamView>=12) then
      GetMenuFmt2 := ZeroPad((ParamView - 12), 2)+MenuNum2Text+ZeroPad(Num8, 2)+MenuNum2Text+ZeroPad(Num9, 2)+'p'
    else
      GetMenuFmt2 := ZeroPad(ParamView, 2)+MenuNum2Text+ZeroPad(Num8, 2)+MenuNum2Text+ZeroPad(Num9, 2)+'a';
  end;
end;
{ Read the system date. }
function MenuFmtReadDate: string;
begin
  getdate(MenuNum7Word, MenuNum8Word, MenuNum9Word, MenuNum10Word);
  MenuFmtReadDate := NumberField(MenuNum9Word, 2)+MenuNumText+PString(@MonthAbbrevBuffer[MenuNum8Index].f)^+MenuNumText+
  LongStr(MenuNum7Word);
end;
{ Read the system clock. }
function MenuFmtReadTime4: word;
begin
  gettime(MenuNum3Word, MenuNum4Word, MenuNum5Word, MenuNum6Word);
  MenuFmtReadTime4 := ((MenuNum3Word * 60) + MenuNum4Word);
end;
{ Mark the start of the interval. }
procedure WaitTicks(Ticks: longint);
var padL: array[1..4] of byte;
begin
  StartClock(0);
  while (ElapsedTicks(0)<Ticks) do
    RunTaskEnv2;
end;
{ Scan the menu state. }
procedure ScanMenuFmt(Arg: longint);
begin
  Arg := (Arg div 20);
  while ((Arg>0) and (KeyReady=0)) do
  begin
    WaitTicks(20);
    dec(Arg, 1);
  end;
end;
{ Read the system date. }
function MenuFmtReadDate2: byte;
begin
  getdate(MenuNum7Word, MenuNum8Word, MenuNum9Word, MenuNum10Word);
  MenuFmtReadDate2 := MenuNum10Value;
end;
{ Mark the start of the interval. }
function TimeMenuFmt(Arg: longint): string;
var Total: longint;
  Temp5: longint;
  Temp6: TVariantFieldRec3;
begin
  Total := (Arg div 60);
  Temp5 := (Arg mod 60);
  str(Temp5: 2, Temp6.Temp3);
  if (Temp6.Val3=32) then
    Temp6.Val3 := 48;
  TimeMenuFmt := NumberField(Total, 4)+MenuNum2Text+Temp6.Temp3;
end;
begin
  for MenuNum11Value := 0 to 8 do
    StartClock(MenuNum11Value);
  SetuNum4Value := 1;
  MenuNum2View := ':';
  MenuNumView := '-';
end.
