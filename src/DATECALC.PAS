{ Calendar dates and times. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit DateCalc;
interface
uses TTypes;
function DayNumber(Arg: integer; Arg2: integer; Arg3: integer): longint;
procedure SetDateCalc(Arg: longint; var Arg2; var Arg3; var Arg4);
procedure SetDateCalc2(Arg: longint; var Arg2; var Arg3; var Arg4);
function SecondsSinceMidnight(Arg: byte; Arg2: byte; Arg3: byte): longint;
procedure SetDateCalc3(Arg: TByteArray8; Arg2: TByteArray8; var Arg3; var Arg4);
procedure SetDateCalc4(var Arg; var Arg2; Arg3: integer; Arg4: longint);
function IsLeapYear(Year: integer): byte;
function DaysInMonth(Month: word; Year: word): word;
function IsValidDate(Arg: integer; Arg2: integer; Arg3: integer): byte;
procedure DateCalcReadDate;
implementation
uses Dos, Overlay, TermCnst, TermVars;
type
TBlock0=TByteArray8; PField=^TBlock0;
{ Test the century and 4000 year exceptions. }
function IsLeapYear(Year: integer): byte;
begin
  IsLeapYear := byte(((Year mod 4)=0) and ((Year mod 4000)<>0) and (((Year mod 100)<>0) or ((Year mod 400)=0)));
end;
{ Allow for leap years in February. }
function DaysInMonth(Month: word; Year: word): word;
begin
  if Year<100 then begin
    inc(Year, 1900);
    if integer(Year)<DatePosn then begin
      inc(Year, 100);
    end;
  end;
  case Month of
    1, 3, 5, 7, 8, 10, 12: begin
      DaysInMonth := 31;
    end;
    4, 6, 9, 11: begin
      DaysInMonth := 30;
    end;
    2: begin
      DaysInMonth := (shortint(IsLeapYear(Year))) + 28;
    end;
    else begin
      DaysInMonth := 0;
    end;
  end;
end;
{ Is valid date. }
function IsValidDate(Arg: integer; Arg2: integer; Arg3: integer): byte;
begin
  if word(Arg3)<100 then begin
    inc(Arg3, 1900);
    if Arg3<DatePosn then begin
      inc(Arg3, 100);
    end;
  end;
  if (Arg<1) or (Arg3<1600) or (Arg3>3999) then begin
    IsValidDate := 0;
  end else begin
    case Arg2 of
      1..12: begin
        IsValidDate := byte((integer(DaysInMonth(Arg2, Arg3)))>=Arg);
      end;
      else begin
        IsValidDate := 0;
      end;
    end;
  end;
end;
{ Day number. }
function DayNumber(Arg: integer; Arg2: integer; Arg3: integer): longint;
begin
  if word(Arg3)<100 then begin
    inc(Arg3, 1900);
    if Arg3<DatePosn then begin
      inc(Arg3, 100);
    end;
  end;
  if IsValidDate(Arg, Arg2, Arg3)=0 then begin
    DayNumber := -1;
  end else begin
    if (Arg3=1600) and (Arg2<3) then begin
      if Arg2=1 then begin
        DayNumber := Arg - 1;
      end else begin
        DayNumber := Arg + 30;
      end;
    end else begin
      if Arg2>2 then begin
        dec(Arg2, 3);
      end else begin
        inc(Arg2, 9);
        dec(Arg3);
      end;
      dec(Arg3, 1600);
      DayNumber := (Arg + ((((153 * Arg2) + 2) div 5) + ((((Arg3 div 100) * 146097) div 4) + ((longint(Arg3 mod 100) *
  1461)
div 4)))) + 59;
    end;
  end;
end;
{ Set date calc. }
procedure SetDateCalc(Arg: longint; var Arg2; var Arg3; var Arg4);
var
  Buf190: array[1..4] of byte;
  Total8: longint absolute Buf190;
  Buf191: array[1..4] of byte;
  Total9: longint absolute Buf191;
begin
  if Arg=(-1) then begin
    word(Arg2) := 0;
    word(Arg3) := 0;
    word(Arg4) := 0;
  end else begin
    if Arg<=59 then begin
      word(Arg4) := 1600;
      if Arg<=30 then begin
        word(Arg3) := 1;
        word(Arg2) := Arg + 1;
      end else begin
        word(Arg3) := 2;
        word(Arg2) := Arg - 30;
      end;
    end else begin
      Total8 := ((Arg - 59) * 4) - 1;
      Total9 := (((Total8 mod 146097) div 4) * 4) + 3;
      word(Arg4) := ((Total8 div 146097) * 100) + (Total9 div 1461);
      Total8 := ((((Total9 mod 1461) + 4) div 4) * 5) - 3;
      word(Arg3) := Total8 div 153;
      word(Arg2) := ((Total8 mod 153) + 5) div 5;
      if integer(Arg3)<10 then begin
        inc(word(Arg3), 3);
      end else begin
        dec(word(Arg3), 9);
        inc(word(Arg4));
      end;
      inc(word(Arg4), 1600);
    end;
  end;
end;
{ Set date calc. }
procedure SetDateCalc2(Arg: longint; var Arg2; var Arg3; var Arg4);
begin
  if Arg=(-1) then begin
    byte(Arg2) := 0;
    byte(Arg3) := 0;
    byte(Arg4) := 0;
  end else begin
    byte(Arg2) := word(Arg div 3600);
    dec(Arg, (longint(byte(Arg2))) * 3600);
    byte(Arg3) := word(Arg div 60);
    dec(Arg, (longint(byte(Arg3))) * 60);
    byte(Arg4) := TOctetView11(Arg).v;
  end;
end;
{ Seconds since midnight. }
function SecondsSinceMidnight(Arg: byte; Arg2: byte; Arg3: byte): longint;
var
  Buf191: array[1..4] of byte;
  Total9: longint absolute Buf191;
begin
  Arg := Arg mod 24;
  Total9 := Arg3 + ((longint(Arg) * 3600) + (longint(Arg2) * 60));
  SecondsSinceMidnight := Total9 mod 86400;
end;
{ Set date calc. }
procedure SetDateCalc3(Arg: TByteArray8; Arg2: TByteArray8; var Arg3; var Arg4);
begin
  if ((TLongView(Arg).v)>(TLongView(Arg2).v)) or (((TLongView(Arg).v)=(TLongView(Arg2).v)) and ((TLongView2(Arg).v)>(
  TLongView2(Arg2).v))) then
begin
    asm
      lea di,TLongView(Arg).v
      push ss
      push di
      lea di,TLongView(Arg2).v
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
      jcxz @StepB
      pushf
    @StepA: mov bx,si
      mov ax,word ptr es:[di]
      movsw
      mov word ptr [bx],ax
      loop @StepA
      popf
    @StepB: jae @StepC
      mov al,byte ptr [si]
      xchg byte ptr es:[di],al
      mov byte ptr [si],al
    @StepC: mov ds,dx
    end;
  end;
  word(Arg3) := (TLongView(Arg2).v) - (TLongView(Arg).v);
  if (TLongView2(Arg2).v)<(TLongView2(Arg).v) then begin
    dec(word(Arg3));
    inc(TLongView2(Arg2).v, 86400);
  end;
  longint(Arg4) := (TLongView2(Arg2).v) - (TLongView2(Arg).v);
end;
{ Set date calc. }
procedure SetDateCalc4(var Arg; var Arg2; Arg3: integer; Arg4: longint);
begin
  TByteArray8(Arg2) := TByteArray8(Arg);
  inc(longint(Arg2), Arg3);
  if Arg4<0 then begin
    Arg4 := -Arg4;
    dec(longint(Arg2), Arg4 div 86400);
    Arg4 := Arg4 mod 86400;
    if Arg4>(TLongAt4(Arg2).v) then begin
      dec(longint(Arg2), 1);
      inc(TLongAt4(Arg2).v, 86400);
    end;
    dec(TLongAt4(Arg2).v, Arg4);
  end else begin
    inc(TLongAt4(Arg2).v, Arg4);
    inc(longint(Arg2), (TLongAt4(Arg2).v) div 86400);
    TLongAt4(Arg2).v := (TLongAt4(Arg2).v) mod 86400;
  end;
end;
{ Read the system date. }
procedure DateCalcReadDate;
var
  Buf192: array[1..2] of byte;
  Val: byte absolute Buf192;
  Num6: word absolute Buf192;
  Buf190: array[1..2] of byte;
  Num7: word absolute Buf190;
  Buf193: array[1..2] of byte;
  Num8: word absolute Buf193;
begin
  getdate(DateNum, Num6, Num7, Num8);
  DateFlag := Val;
end;
begin
  DateCalcReadDate;
end.
