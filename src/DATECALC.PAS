{ Calendar dates and times. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DateCalc;
interface
uses Imports;
function IsLeapYear(Year: integer): boolean;
function DaysInMonth(Arg4: longint): integer;
function IsValidDate(Arg4: real): boolean;
function DayNumber(Arg3: integer; Arg5: integer; Arg4: integer): longint;
procedure SetDateCalc(Arg: longint; var Arg2; var Arg3; var Arg4);
procedure SetDateCalc2(Arg: longint; var Arg2; var Arg3; var Arg4);
function SecondsSinceMidnight(Arg3: byte; Arg5: byte; Arg4: byte): longint;
procedure SetDateCalc3(Arg: TByteArray8; Arg2: TByteArray8; var Arg3; var Arg4);
procedure SetDateCalc4(var Arg6; var Arg7; Arg3: integer; Arg4: longint);
procedure DosUtil4UpdateDosUtil44(var Arg3; var Arg4);
procedure ClearDosUtil4(var Arg3; var Arg4);
procedure DateCalcReadDate;
procedure DosUtil4UpdateDosUtil45;
implementation

{ Test the century and 4000 year exceptions. }
function IsLeapYear(Year: integer): boolean;

begin
  IsLeapYear := (Year mod 4=0) and ((Year mod 4000<>0) and ((Year mod 100<>0) or (Year mod 400=0)));
end;


{ Allow for leap years in February. }
function DaysInMonth(Arg4: longint): integer;
var
  ArgView: word absolute Arg4;
  ArgView2: TFields absolute Arg4;

begin
  if ArgView<100 then begin
    inc(ArgView, 1900);
    if integer(ArgView)<DateArea then begin
      inc(ArgView, 100);
    end;
  end;
  case ArgView2.f of
    1, 3, 5, 7, 8, 10, 12: begin
      DaysInMonth := 31;
    end;
    4, 6, 9, 11: begin
      DaysInMonth := 30;
    end;
    2: begin
      DaysInMonth := shortint(IsLeapYear(ArgView))+28;
    end;
  else
    DaysInMonth := 0;
  end;
end;


{ Dispatch on ArgView3.f. }
function IsValidDate(Arg4: real): boolean;
var
  ArgView: integer absolute Arg4;
  ArgView2: TFields2 absolute Arg4;
  ArgView3: TFields3 absolute Arg4;
  ArgView4: longint absolute Arg4;

begin
  if word(ArgView)<100 then begin
    inc(ArgView, 1900);
    if ArgView<DateArea then begin
      inc(ArgView, 100);
    end;
  end;
  if (ArgView2.f<1) or ((ArgView<1600) or (ArgView>3999)) then begin
    IsValidDate := false;
  end else begin
  case ArgView3.f of
    1..12: begin
      IsValidDate := DaysInMonth(ArgView4)>=ArgView2.f;
    end;
  else
    IsValidDate := false;
  end;
  end;
end;


{ Set the result to -1 or Arg3-1. }
function DayNumber(Arg3: integer; Arg5: integer; Arg4: integer): longint;
var
  ArgView: real absolute Arg4;

begin
  if word(Arg4)<100 then begin
    inc(Arg4, 1900);
    if Arg4<DateArea then begin
      inc(Arg4, 100);
    end;
  end;
  if not IsValidDate(ArgView) then begin
    DayNumber := -1;
  end else if (Arg4=1600) and (Arg5<3) then begin
    if Arg5=1 then begin
      DayNumber := Arg3-1;
    end else begin
      DayNumber := Arg3+30;
    end;
  end else begin
    if Arg5>2 then begin
      dec(Arg5, 3);
    end else begin
      inc(Arg5, 9);
      dec(Arg4);
    end;
    dec(Arg4, 1600);
    DayNumber := Arg3+((153*Arg5+1+1) div 5+(Arg4 div 100*146097 div 4+longint(Arg4 mod 100)*1461 div 4))+59;
  end;
end;


{ Update Temp. }
procedure SetDateCalc(Arg: longint; var Arg2; var Arg3; var Arg4);
var
  Temp: longint;  { temp }
  Value: longint;

begin
  if Arg=(-1) then begin
    word(Arg2) := 0;
    integer(Arg3) := 0;
    word(Arg4) := 0;
  end else if Arg<=59 then begin
    word(Arg4) := 1600;
    if Arg<=30 then begin
      integer(Arg3) := 1;
      word(Arg2) := Arg+1;
    end else begin
      integer(Arg3) := 2;
      word(Arg2) := Arg-30;
    end;
  end else begin
    Temp := (Arg-59)*4-1;
    Value := Temp mod 146097 div 4*4+3;
    word(Arg4) := Temp div 146097*100+Value div 1461;
    Temp := (Value mod 1461+4) div 4*5-3;
    integer(Arg3) := Temp div 153;
    word(Arg2) := (Temp mod 153+5) div 5;
    if integer(Arg3)<10 then begin
      inc(integer(Arg3), 3);
    end else begin
      dec(integer(Arg3), 9);
      inc(word(Arg4));
    end;
    inc(word(Arg4), 1600);
  end;
end;


{ Apply dec to Arg. }
procedure SetDateCalc2(Arg: longint; var Arg2; var Arg3; var Arg4);
var
  ArgView5: byte absolute Arg;

begin
  if Arg=(-1) then begin
    byte(Arg2) := 0;
    byte(Arg3) := 0;
    byte(Arg4) := 0;
  end else begin
    byte(Arg2) := Arg div 3600;
    dec(Arg, longint(word(byte(Arg2)))*3600);
    byte(Arg3) := Arg div 60;
    dec(Arg, longint(word(byte(Arg3)))*60);
    byte(Arg4) := ArgView5;
  end;
end;


{ Return Value mod 86400. }
function SecondsSinceMidnight(Arg3: byte; Arg5: byte; Arg4: byte): longint;
var
  Value: longint;

begin
  Arg3 := Arg3 mod 24;
  Value := word(Arg4)+(longint(word(Arg3))*3600+longint(word(Arg5))*60);
  SecondsSinceMidnight := Value mod 86400;
end;


{ Copy words from the source to the destination buffer. }
procedure SetDateCalc3(Arg: TByteArray8; Arg2: TByteArray8; var Arg3; var Arg4);
var
  ArgView5: longint absolute Arg;
  ArgView6: longint absolute Arg2;
  ArgView7: TFields4 absolute Arg;
  ArgView8: TFields4 absolute Arg2;

begin
  if (ArgView5>ArgView6) or (ArgView5=ArgView6) and (ArgView7.f>ArgView8.f) then begin
    asm
      lea di,Arg
      push ss
      push di
      lea di,Arg2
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
      jcxz @Branch1
      pushf
    @Branch2:
      mov bx,si
      mov ax,word ptr es:[di]
      movsw
      mov word ptr [bx],ax
      loop @Branch2
      popf
    @Branch1:
      jae @Branch3
      mov al,byte ptr [si]
      xchg byte ptr es:[di],al
      mov byte ptr [si],al
    @Branch3:
      mov ds,dx
    end;
  end;
  word(Arg3) := ArgView6-ArgView5;
  if ArgView8.f<ArgView7.f then begin
    dec(word(Arg3));
    inc(ArgView8.f, 86400);
  end;
  longint(Arg4) := ArgView8.f-ArgView7.f;
end;


{ Call TByteArray8 and TFields4. }
procedure SetDateCalc4(var Arg6; var Arg7; Arg3: integer; Arg4: longint);

begin
  TByteArray8(Arg7) := TByteArray8(Arg6);
  inc(longint(Arg7), Arg3);
  if Arg4<0 then begin
    Arg4 := -Arg4;
    dec(longint(Arg7), Arg4 div 86400);
    Arg4 := Arg4 mod 86400;
    if Arg4>TFields4(Arg7).f then begin
      dec(longint(Arg7), 1);
      inc(TFields4(Arg7).f, 86400);
    end;
    dec(TFields4(Arg7).f, Arg4);
  end else begin
    inc(TFields4(Arg7).f, Arg4);
    inc(longint(Arg7), TFields4(Arg7).f div 86400);
    TFields4(Arg7).f := TFields4(Arg7).f mod 86400;
  end;
end;


{ Call TFields4. }
procedure DosUtil4UpdateDosUtil44(var Arg3; var Arg4);

begin
  longint(Arg4) := DayNumber(TFields5(Arg3).f, TFields(Arg3).f, word(Arg3));
  TFields4(Arg4).f := SecondsSinceMidnight(TFields6(Arg3).f, TFields7(Arg3).f, TFields8(Arg3).f);
end;


{ Call fillchar and SetDateCalc. }
procedure ClearDosUtil4(var Arg3; var Arg4);
var
  Value2: word;
  Temp: word;  { temp }
  Temp2: word;  { temp2 }
  Value3: byte;
  Value: byte;
  Value4: byte;

begin
  fillchar(word(Arg4), 12, 0);                                        { Initialise the work area. }
  SetDateCalc(longint(Arg3), Value2, Temp, Temp2);
  TFields5(Arg4).f := Value2;
  TFields(Arg4).f := Temp;
  word(Arg4) := Temp2;
  SetDateCalc2(TFields4(Arg3).f, Value3, Value, Value4);
  TFields9(Arg4).f := Value3;
  TFields10(Arg4).f := Value;
  TFields11(Arg4).f := Value4;
end;


{ Update DateArea3 and call GetDate. }
procedure DateCalcReadDate;
var
  Temp3: TByteArray1;  { temp3 }
  Value2: byte;
  Temp: TByteArray2;  { argument to GetDate }
  Temp2: TByteArray2;  { argument to GetDate }

begin
  GetDate(DateArea2, Value2, Temp, Temp2);                            { Read the system date. }
  DateArea3 := Value2;
end;


{ Call DateCalcReadDate. }
procedure DosUtil4UpdateDosUtil45;

begin
  DateCalcReadDate;
end;

end.
