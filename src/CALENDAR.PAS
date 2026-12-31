{ Day and month calculations. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit Calendar;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function ValidDate(Arg: TByteArray6): boolean;
function DateToDays(Arg: TByteArray6): word;
procedure DaysToDate(Arg2: integer; var Arg);
implementation
uses OverlayM;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Idx: integer);
    1: (Num7: word);
    2: (Filler: array[1..2] of byte; Num8: word);
    3: (Filler2: array[1..2] of byte; Idx2: integer);
    4: (Filler3: array[1..4] of byte; Num9: word);
    5: (Filler4: array[1..4] of byte; Idx3: integer) end;
  TVariantFieldRec=record case word of 0: (ItemIndex: integer);
    1: (ItemWord: word);
    2: (Filler5: array[1..2] of byte; ItemIndex2: integer);
    3: (Filler6: array[1..2] of byte; ItemWord2: word);
    4: (Filler7: array[1..4] of byte; ItemIndex3: integer) end;
  PDataView=^TDataView;
{$F+}
function FullYear(Year: integer): integer; forward;
function LeapYear(Year: integer): boolean; forward;
function MonthLength(Arg3: integer; Arg: integer): integer; forward;
{ Treat years below 80 as dates in the next century. }
function FullYear(Year: integer): integer;
begin
  if (Year<100) then
  begin
    if ((Year>=0) and (Year<80)) then
      Year := (Year + 2000)
    else
      Year := (Year + 1900);
  end;
  FullYear := Year;
end;
{ Test the century and 4000 year exceptions. }
function LeapYear(Year: integer): boolean;
begin
  Year := FullYear(Year);
  LeapYear := (((Year mod 4)=0) and (((Year mod 4000)<>0) and (((Year mod 100)<>0) or ((Year mod 400)=0))));
end;
{ Month length. }
function MonthLength(Arg3: integer; Arg: integer): integer;
begin
  case Arg3 of
    1, 3, 5, 7, 8, 10, 12:
      MonthLength := 31;
    4, 6, 9, 11:
      MonthLength := 30;
    2:
      MonthLength := (shortint(byte(LeapYear(Arg))) + 28);
  else
    MonthLength := 0;
  end;
end;
{ Valid date. }
function ValidDate(Arg: TByteArray6): boolean;
var Temp: TDataView absolute Arg;
begin
  if ((Temp.Idx=0) and ((Temp.Idx2=0) and (Temp.Idx3=0))) then
    ValidDate := true
  else
  begin
    Temp.Idx := FullYear(Temp.Idx);
    if ((Temp.Num9<1) or ((Temp.Num7<1900) or (Temp.Num7>2078))) then
      ValidDate := false
    else
    begin
      case Temp.Num8 of
        1..12:
          ValidDate := (longint(Temp.Num9)<=MonthLength(Temp.Idx2, Temp.Idx));
      else
        ValidDate := false;
      end;
    end;
  end;
end;
{ Date to days. }
function DateToDays(Arg: TByteArray6): word;
var Temp: TDataView absolute Arg;
begin
  Temp.Idx := FullYear(Temp.Idx);
  if (not ValidDate(Arg)) then
    DateToDays := 65535
  else
  begin
    if ((Temp.Idx=1900) and (Temp.Num8<3)) then
    begin
      if (Temp.Idx2=1) then
        DateToDays := (Temp.Num9 - 1)
      else
        DateToDays := (Temp.Num9 + 30);
    end
    else
    begin
      if (Temp.Num8>2) then
        dec(Temp.Idx2, 3)
      else
      begin
        inc(Temp.Idx2, 9);
        dec(Temp.Idx);
      end;
      dec(Temp.Idx, 1900);
      DateToDays := ((Temp.Num9 + ((((Temp.Num8 * 153) + 2) div 5) + (((longint((Temp.Num7 div 100)) * 146097) div 4) + ((
  longint((Temp.Num7 mod 100)) * 1461) div 4)))) + 58);
    end;
  end;
end;
{ Days to date. }
procedure DaysToDate(Arg2: integer; var Arg);
var Total: longint;
  Total2: longint;
  ParamView: word absolute Arg2;
begin
  with TVariantFieldRec(Arg) do
  begin
    if (word(Arg2)=65535) then
    begin
      ItemIndex3 := 0;
      ItemIndex2 := 0;
      ItemIndex := 0;
    end
    else
    begin
      if (ParamView<=58) then
      begin
        ItemIndex := 1900;
        if (ParamView<=30) then
        begin
          ItemIndex2 := 1;
          ItemIndex3 := (Arg2 + 1);
        end
        else
        begin
          ItemIndex2 := 2;
          ItemIndex3 := (Arg2 - 30);
        end;
      end
      else
      begin
        Total := ((longint((ParamView - 58)) * 4) - 1);
        Total2 := ((((Total mod 146097) div 4) * 4) + 3);
        ItemIndex := (((Total div 146097) * 100) + (Total2 div 1461));
        Total := (((((Total2 mod 1461) + 4) div 4) * 5) - 3);
        ItemIndex2 := (Total div 153);
        ItemIndex3 := (((Total mod 153) + 5) div 5);
        if (ItemWord2<10) then
          inc(ItemIndex2, 3)
        else
        begin
          dec(ItemIndex2, 9);
          inc(ItemIndex);
        end;
        inc(ItemIndex, 1900);
      end;
    end;
    if (ItemWord>=1900) then
    begin
      if (ItemWord>=2000) then
        ItemIndex := (ItemIndex - 2000)
      else
        ItemIndex := (ItemIndex - 1900);
    end;
  end;
end;
end.
