{ Day and month calculations. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit Calendar;
interface
uses Imports;
function FullYear(Year: integer): integer;
function LeapYear(Year: integer): boolean;
function MonthLength(Arg4: longint): integer;
function ValidDate(Arg4: TByteArray6): boolean;
function DateToDays(Arg4: TByteArray6): word;
procedure DaysToDate(Arg3: word; var Arg4);
function DosUtil8GetDosUtil85: word;
implementation

{ Treat years below 80 as dates in the next century. }
function FullYear(Year: integer): integer;

begin
  if Year<100 then begin
    if (Year>=0) and (Year<80) then begin
      Year := Year+2000;
    end else begin
      Year := Year+1900;
    end;
  end;
  FullYear := Year;
end;


{ Test the century and 4000 year exceptions. }
function LeapYear(Year: integer): boolean;

begin
  Year := FullYear(Year);
  LeapYear := (Year mod 4=0) and ((Year mod 4000<>0) and ((Year mod 100<>0) or (Year mod 400=0)));
end;


{ Dispatch on ArgView.f. }
function MonthLength(Arg4: longint): integer;
var
  ArgView: TFields absolute Arg4;
  ArgView2: word absolute Arg4;

begin
  case ArgView.f of
    1, 3, 5, 7, 8, 10, 12: begin
      MonthLength := 31;
    end;
    4, 6, 9, 11: begin
      MonthLength := 30;
    end;
    2: begin
      MonthLength := shortint(LeapYear(ArgView2))+28;
    end;
  else
    MonthLength := 0;
  end;
end;


{ Dispatch on ArgView2.f. }
function ValidDate(Arg4: TByteArray6): boolean;
var
  ArgView: word absolute Arg4;  { FullYear result }
  ArgView2: TFields absolute Arg4;
  ArgView3: TFields2 absolute Arg4;
  ArgView4: longint absolute Arg4;

begin
  if (ArgView=0) and ((ArgView2.f=0) and (ArgView3.f=0)) then begin
    ValidDate := true;
  end else begin
    ArgView := FullYear(ArgView);
    if (ArgView3.f<1) or ((ArgView<1900) or (ArgView>2078)) then begin
      ValidDate := false;
    end else begin
    case ArgView2.f of
      1..12: begin
        ValidDate := ArgView3.f<=MonthLength(ArgView4);
      end;
    else
      ValidDate := false;
    end;
    end;
  end;
end;


{ Update ArgView. }
function DateToDays(Arg4: TByteArray6): word;
var
  ArgView: word absolute Arg4;  { FullYear result }
  ArgView2: TByteArray6 absolute Arg4;
  ArgView3: TFields absolute Arg4;
  ArgView4: TFields2 absolute Arg4;

begin
  ArgView := FullYear(ArgView);
  if not ValidDate(ArgView2) then begin
    DateToDays := 65535;
  end else if (ArgView=1900) and (ArgView3.f<3) then begin
    if ArgView3.f=1 then begin
      DateToDays := ArgView4.f-1;
    end else begin
      DateToDays := ArgView4.f+30;
    end;
  end else begin
    if ArgView3.f>2 then begin
      dec(ArgView3.f, 3);
    end else begin
      inc(ArgView3.f, 9);
      dec(ArgView);
    end;
    dec(ArgView, 1900);
    DateToDays := ArgView4.f+((153*ArgView3.f+1+1) div 5+(ArgView div 100*146097 div 4+longint(ArgView mod 100)*1461 div
  4))+58;
  end;
end;


{ Update FieldWord, FieldWord2, FieldWord3. }
procedure DaysToDate(Arg3: word; var Arg4);
var
  Num: longint;
  Num2: longint;

begin
  with PView(@Arg4)^ do begin
    if Arg3=65535 then begin
      FieldWord := 0;
      FieldWord2 := 0;
      FieldWord3 := 0;
    end else if Arg3<=58 then begin
      FieldWord3 := 1900;
      if Arg3<=30 then begin
        FieldWord2 := 1;
        FieldWord := Arg3+1;
      end else begin
        FieldWord2 := 2;
        FieldWord := Arg3-30;
      end;
    end else begin
      Num := longint(Arg3-58)*4-1;
      Num2 := Num mod 146097 div 4*4+3;
      FieldWord3 := Num div 146097*100+Num2 div 1461;
      Num := (Num2 mod 1461+4) div 4*5-3;
      FieldWord2 := Num div 153;
      FieldWord := (Num mod 153+5) div 5;
      if FieldWord2<10 then begin
        inc(FieldWord2, 3);
      end else begin
        dec(FieldWord2, 9);
        inc(FieldWord3);
      end;
      inc(FieldWord3, 1900);
    end;
    if FieldWord3>=1900 then begin
      if FieldWord3>=2000 then begin
        FieldWord3 := FieldWord3-2000;
      end else begin
        FieldWord3 := FieldWord3-1900;
      end;
    end;
  end;
end;


{ Return DateToDays(Temp2). }
function DosUtil8GetDosUtil85: word;
var
  Num: word;
  Num3: word;
  Num2: word;
  Temp: TByteArray2;  { argument to GetDate }
  Num4: word;
  Num5: word;
  Num6: word;
  Temp2: TByteArray6 absolute Num6;

begin
  GetDate(Num, Num3, Num2, Temp);                                     { Read the system date. }
  Num6 := Num;
  Num5 := Num3;
  Num4 := Num2;
  DosUtil8GetDosUtil85 := DateToDays(Temp2);
end;

end.
