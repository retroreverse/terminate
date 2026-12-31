{ Day and month calculations. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit Calendar;
interface
uses TTypes;
function ValidDate(Arg: TByteArray6): byte;
function DateToDays(Arg: TByteArray6): word;
procedure DaysToDate(Arg: word; var Arg2);
function CalendarGet: word;
function FullYear(Year: integer): word;
function LeapYear(Year: integer): byte;
function MonthLength(Arg: longint): word;
implementation
uses Dos, Overlay, TermCnst, TermVars;
type
  TFields=record case byte of 0: (Buf194: array[0..3] of byte; Num6: word); 1: (Buf195: array[0..1] of byte; Num7: word);
2: (Num8: word) end; PFields=^TFields;
  TDataFields=record case byte of 0: (z: array[1..6] of byte); 1: (v: longint) end;
  TDataFields2=record case byte of 0: (z: array[1..6] of byte); 1: (v: word) end;
  TDataFields3=record case byte of 0: (z: array[1..6] of byte); 1: (p: array[1..2] of byte; v: word) end;
  TDataFields4=record case byte of 0: (z: array[1..6] of byte); 1: (p: array[1..4] of byte; v: word) end;
{ Treat years below 80 as dates in the next century. }
function FullYear(Year: integer): word;
begin
  if Year<100 then begin
    if (Year>=0) and (Year<80) then begin
      Year := Year + 2000;
    end else begin
      Year := Year + 1900;
    end;
  end;
  FullYear := Year;
end;
{ Test the century and 4000 year exceptions. }
function LeapYear(Year: integer): byte;
begin
  Year := FullYear(Year);
  LeapYear := byte(((Year mod 4)=0) and ((Year mod 4000)<>0) and (((Year mod 100)<>0) or ((Year mod 400)=0)));
end;
{ Month length. }
function MonthLength(Arg: longint): word;
begin
  case TWordView2(Arg).v of
    1, 3, 5, 7, 8, 10, 12: begin
      MonthLength := 31;
    end;
    4, 6, 9, 11: begin
      MonthLength := 30;
    end;
    2: begin
      MonthLength := (shortint(LeapYear(TWordView(Arg).v))) + 28;
    end;
    else begin
      MonthLength := 0;
    end;
  end;
end;
{ Valid date. }
function ValidDate(Arg: TByteArray6): byte;
begin
  if ((TDataFields2(Arg).v)=0) and ((TDataFields3(Arg).v)=0) and ((TDataFields4(Arg).v)=0) then begin
    ValidDate := 1;
  end else begin
    TDataFields2(Arg).v := FullYear(TDataFields2(Arg).v);
    if ((TDataFields4(Arg).v)<1) or ((TDataFields2(Arg).v)<1900) or ((TDataFields2(Arg).v)>2078) then begin
      ValidDate := 0;
    end else begin
      case TDataFields3(Arg).v of
        1..12: begin
          ValidDate := byte((TDataFields4(Arg).v)<=(integer(MonthLength(TDataFields(Arg).v))));
        end;
        else begin
          ValidDate := 0;
        end;
      end;
    end;
  end;
end;
{ Date to days. }
function DateToDays(Arg: TByteArray6): word;
begin
  TDataFields2(Arg).v := FullYear(TDataFields2(Arg).v);
  if ValidDate(Arg)=0 then begin
    DateToDays := 65535;
  end else begin
    if ((TDataFields2(Arg).v)=1900) and ((TDataFields3(Arg).v)<3) then begin
      if (TDataFields3(Arg).v)=1 then begin
        DateToDays := (TDataFields4(Arg).v) - 1;
      end else begin
        DateToDays := (TDataFields4(Arg).v) + 30;
      end;
    end else begin
      if (TDataFields3(Arg).v)>2 then begin
        dec(TDataFields3(Arg).v, 3);
      end else begin
        inc(TDataFields3(Arg).v, 9);
        dec(TDataFields2(Arg).v);
      end;
      dec(TDataFields2(Arg).v, 1900);
      DateToDays := ((TDataFields4(Arg).v) + ((((153 * (TDataFields3(Arg).v)) + 2) div 5) + ((((longint((TDataFields2(
  Arg).v) div 100)) *
146097) div 4) + (((longint((TDataFields2(Arg).v) mod 100)) * 1461) div 4)))) + 58;
    end;
  end;
end;
{ Days to date. }
procedure DaysToDate(Arg: word; var Arg2);
var
  Buf196: array[1..4] of byte;
  Total8: longint absolute Buf196;
  Buf197: array[1..4] of byte;
  Total9: longint absolute Buf197;
begin
  with TFields(Arg2) do begin
    if Arg=65535 then begin
      Num6 := 0;
      Num7 := 0;
      Num8 := 0;
    end else begin
      if Arg<=58 then begin
        Num8 := 1900;
        if Arg<=30 then begin
          Num7 := 1;
          Num6 := Arg + 1;
        end else begin
          Num7 := 2;
          Num6 := Arg - 30;
        end;
      end else begin
        Total8 := (longint(Arg - 58) * 4) - 1;
        Total9 := (((Total8 mod 146097) div 4) * 4) + 3;
        Num8 := ((Total8 div 146097) * 100) + (Total9 div 1461);
        Total8 := ((((Total9 mod 1461) + 4) div 4) * 5) - 3;
        Num7 := Total8 div 153;
        Num6 := ((Total8 mod 153) + 5) div 5;
        if Num7<10 then begin
          inc(Num7, 3);
        end else begin
          dec(Num7, 9);
          inc(Num8);
        end;
        inc(Num8, 1900);
      end;
    end;
    if Num8>=1900 then begin
      if Num8>=2000 then begin
        Num8 := Num8 - 2000;
      end else begin
        Num8 := Num8 - 1900;
      end;
    end;
  end;
end;
{ Read the system date. }
function CalendarGet: word;
var
  Buf196: array[1..2] of byte;
  Num9: word absolute Buf196;
  Buf198: array[1..2] of byte;
  Num10: word absolute Buf198;
  Buf197: array[1..2] of byte;
  Num11: word absolute Buf197;
  Buf199: array[1..2] of byte;
  Num12: word absolute Buf199;
  Buf200: array[1..2] of byte;
  Num13: word absolute Buf200;
  Buf201: array[1..2] of byte;
  Num14: word absolute Buf201;
  Buf202: array[1..2] of byte;
  Num15: word absolute Buf202;
  Temp: TByteArray6 absolute Buf202;
begin
  getdate(Num9, Num10, Num11, Num12);
  Num15 := Num9;
  Num14 := Num10;
  Num13 := Num11;
  CalendarGet := DateToDays(Temp);
end;
end.
