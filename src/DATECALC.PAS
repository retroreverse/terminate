{ Calendar dates and times. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit DateCalc;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function DayNumber(Arg: integer; Arg2: integer; Arg3: integer): longint;
procedure SetDateCalc(Arg4: longint; var Arg5; var Arg; var Arg3);
procedure SetDateCalc2(Arg4: longint; var Arg5; var Arg; var Arg3);
function SecondsSinceMidnight(Arg: byte; Arg2: byte; Arg3: byte): longint;
procedure SetDateCalc3(Arg4: TByteArray8; Arg5: TByteArray8; var Arg; var Arg3);
procedure SetDateCalc4(var Arg6; var Arg7; Arg: integer; Arg3: longint);
implementation
uses HeapUtil;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Total: longint);
    2: (Filler: array[1..2] of byte; Num7: word);
    3: (Filler2: array[1..4] of byte; Total2: longint) end;
  PDataView=^TDataView;
var
  DateNum3Value: byte absolute DateNum3;
  DateNumIndex: integer absolute DateNum;
  DateNum2Word: word absolute DateNum2;
{$F+}
function IsLeapYear(Year: integer): boolean; forward;
function DaysInMonth(Month: integer; Year: integer): integer; forward;
function IsValidDate(Arg: integer; Arg2: integer; Arg3: integer): boolean; forward;
procedure DateCalcReadDate; forward;
{ Test the century and 4000 year exceptions. }
function IsLeapYear(Year: integer): boolean;
begin
  IsLeapYear := (((Year mod 4)=0) and (((Year mod 4000)<>0) and (((Year mod 100)<>0) or ((Year mod 400)=0))));
end;
{ Allow for leap years in February. }
function DaysInMonth(Month: integer; Year: integer): integer;
var Num8: word absolute Year;
begin
  if (Num8<100) then
  begin
    inc(Year, 1900);
    if (Year<DateNumIndex) then
      inc(Year, 100);
  end;
  case Month of
    1, 3, 5, 7, 8, 10, 12:
      DaysInMonth := 31;
    4, 6, 9, 11:
      DaysInMonth := 30;
    2:
      DaysInMonth := (shortint(byte(IsLeapYear(Year))) + 28);
  else
    DaysInMonth := 0;
  end;
end;
{ Is valid date. }
function IsValidDate(Arg: integer; Arg2: integer; Arg3: integer): boolean;
var Num8: word absolute Arg3;
begin
  if (Num8<100) then
  begin
    inc(Arg3, 1900);
    if (Arg3<DateNumIndex) then
      inc(Arg3, 100);
  end;
  if ((Arg<1) or ((Arg3<1600) or (Arg3>3999))) then
    IsValidDate := false
  else
  begin
    case Arg2 of
      1..12:
        IsValidDate := (DaysInMonth(Arg2, Arg3)>=Arg);
    else
      IsValidDate := false;
    end;
  end;
end;
{ Day number. }
function DayNumber(Arg: integer; Arg2: integer; Arg3: integer): longint;
var Num8: word absolute Arg3;
begin
  if (Num8<100) then
  begin
    inc(Arg3, 1900);
    if (Arg3<DateNumIndex) then
      inc(Arg3, 100);
  end;
  if (not IsValidDate(Arg, Arg2, Arg3)) then
    DayNumber := (-1)
  else
  begin
    if ((Arg3=1600) and (Arg2<3)) then
    begin
      if (Arg2=1) then
        DayNumber := (Arg - 1)
      else
        DayNumber := (Arg + 30);
    end
    else
    begin
      if (Arg2>2) then
        dec(Arg2, 3)
      else
      begin
        inc(Arg2, 9);
        dec(Arg3);
      end;
      dec(Arg3, 1600);
      DayNumber := ((Arg + ((((Arg2 * 153) + 2) div 5) + (((longint((Arg3 div 100)) * 146097) div 4) + ((longint((Arg3 mod
  100)) * 1461) div 4)))) + 59);
    end;
  end;
end;
{ Set date calc. }
procedure SetDateCalc(Arg4: longint; var Arg5; var Arg; var Arg3);
var Total3: longint;
  Total4: longint;
begin
  if (Arg4=(-1)) then
  begin
    integer(Arg5) := 0;
    integer(Arg) := 0;
    integer(Arg3) := 0;
  end
  else
  begin
    if (Arg4<=59) then
    begin
      integer(Arg3) := 1600;
      if (Arg4<=30) then
      begin
        integer(Arg) := 1;
        integer(Arg5) := (Arg4 + 1);
      end
      else
      begin
        integer(Arg) := 2;
        integer(Arg5) := (Arg4 - 30);
      end;
    end
    else
    begin
      Total3 := (((Arg4 - 59) * 4) - 1);
      Total4 := ((((Total3 mod 146097) div 4) * 4) + 3);
      integer(Arg3) := (((Total3 div 146097) * 100) + (Total4 div 1461));
      Total3 := (((((Total4 mod 1461) + 4) div 4) * 5) - 3);
      integer(Arg) := (Total3 div 153);
      integer(Arg5) := (((Total3 mod 153) + 5) div 5);
      if (integer(Arg)<10) then
        inc(integer(Arg), 3)
      else
      begin
        dec(integer(Arg), 9);
        inc(integer(Arg3));
      end;
      inc(integer(Arg3), 1600);
    end;
  end;
end;
{ Set date calc. }
procedure SetDateCalc2(Arg4: longint; var Arg5; var Arg; var Arg3);
var Val2: byte absolute Arg4;
begin
  if (Arg4=(-1)) then
  begin
    byte(Arg5) := 0;
    byte(Arg) := 0;
    byte(Arg3) := 0;
    exit;
  end;
  byte(Arg5) := (Arg4 div 3600);
  dec(Arg4, (longint(byte(Arg5)) * 3600));
  byte(Arg) := (Arg4 div 60);
  dec(Arg4, (longint(byte(Arg)) * 60));
  byte(Arg3) := Val2;
end;
{ Seconds since midnight. }
function SecondsSinceMidnight(Arg: byte; Arg2: byte; Arg3: byte): longint;
var Total4: longint;
begin
  Arg := (Arg mod 24);
  Total4 := (Arg3 + ((longint(Arg) * 3600) + (longint(Arg2) * 60)));
  SecondsSinceMidnight := (Total4 mod 86400);
end;
{ Set date calc. }
procedure SetDateCalc3(Arg4: TByteArray8; Arg5: TByteArray8; var Arg; var Arg3);
var Temp: TDataView absolute Arg4;
  ParamView: TDataView absolute Arg5;
begin
  if ((Temp.Total>ParamView.Total) or ((Temp.Total=ParamView.Total) and (Temp.Total2>ParamView.Total2))) then
    asm
    lea di,[bp-8]
    push ss
    push di
    lea di,[bp-16]
    push ss
    push di
    mov ax,8
    push ax
    cld
    mov dx,ds
    pop cx
    pop si
    pop ds
    pop di
    pop es
    shr cx,1
    jcxz @58C
    pushf
@581:
    mov bx,si
    mov ax,word ptr es:[di]
    movsw
    mov word ptr [bx],ax
    loop @581
    popf
@58C:
    jae @595
    mov al,byte ptr [si]
    xchg byte ptr es:[di],al
    mov byte ptr [si],al
@595:
    mov ds,dx
end;
  integer(Arg) := (ParamView.Total - Temp.Total);
  if (ParamView.Total2<Temp.Total2) then
  begin
    dec(integer(Arg));
    inc(ParamView.Total2, 86400);
  end;
  longint(Arg3) := (ParamView.Total2 - Temp.Total2);
end;
{ Set date calc. }
procedure SetDateCalc4(var Arg6; var Arg7; Arg: integer; Arg3: longint);
var Num8: word absolute Arg3;
  Temp2: TDataView absolute Arg3;
begin
  TByteArray8(Arg7) := TByteArray8(Arg6);
  inc(longint(Arg7), Arg);
  if (Arg3<0) then
  begin
    asm
    mov ax,word ptr Num8
    mov dx,word ptr [bp+8]
    not dx
    neg ax
    sbb dx,-1
    mov word ptr Num8,ax
    mov word ptr [bp+8],dx
end;
    dec(longint(Arg7), (Arg3 div 86400));
    Arg3 := (Arg3 mod 86400);
    if (Arg3>TDataView(Arg7).Total2) then
    begin
      dec(longint(Arg7), 1);
      inc(TDataView(Arg7).Total2, 86400);
    end;
    dec(TDataView(Arg7).Total2, Arg3);
    exit;
  end;
  inc(TDataView(Arg7).Total2, Arg3);
  inc(longint(Arg7), (TDataView(Arg7).Total2 div 86400));
  TDataView(Arg7).Total2 := (TDataView(Arg7).Total2 mod 86400);
end;
{ Read the system date. }
procedure DateCalcReadDate;
var Num9: word;
  Val3: byte absolute Num9;
  Num10: word;
  Num11: word;
begin
  getdate(DateNum2Word, Num9, Num10, Num11);
  DateNum3Value := Val3;
end;
begin
  DateCalcReadDate;
end.
