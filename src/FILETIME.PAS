{ DOS and Unix time conversion. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit FileTime;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function EncodeFileTime(Stamp: longint): string;
function DecodeFileTime(Stamp: string): longint;
implementation
uses FaxRecv, HexTools;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TByteArray12);
    1: (Idx: integer);
    2: (Buf2: array[1..12] of byte);
    3: (Filler: array[1..2] of byte; Idx2: integer);
    4: (Filler2: array[1..4] of byte; Idx3: integer);
    5: (Filler3: array[1..6] of byte; Num7: word);
    6: (Filler4: array[1..8] of byte; Num8: word);
    7: (Filler5: array[1..10] of byte; Num9: word) end;
  TVariantFieldRec2=record case word of 0: (Total: longint);
    1: (Idx4: integer);
    2: (Buf3: array[1..4] of byte);
    3: (Filler6: array[1..2] of byte; Idx5: integer) end;
  TVariantFieldRec3=record case word of 0: (Val: byte);
    1: (Temp2: TByteArray12);
    2: (Buf4: array[1..12] of byte);
    3: (Filler7: array[1..2] of byte; Val2: byte);
    4: (Filler8: array[1..4] of byte; Val3: byte);
    5: (Filler9: array[1..6] of byte; Idx6: integer);
    6: (Filler10: array[1..8] of byte; Idx7: integer);
    7: (Filler11: array[1..10] of byte; Idx8: integer) end;
  PDataView=^TDataView;
{$F+}
procedure JulianDay(Year: integer; Month: integer; Day: integer; var DateNo); forward;
procedure JulianDate(DateNo: longint; var Year; var Month; var Day); forward;
{ Convert a calendar date to its Julian day number. }
procedure JulianDay(Year: integer; Month: integer; Day: integer; var DateNo);
var Total2: longint;
  Total3: longint;
begin
  if (Month<=2) then
  begin
    Year := (Year - 1);
    Month := (Month + 12);
  end;
  Month := (Month - 3);
  Total2 := (Year div 100);
  Total3 := (Year mod 100);
  Total2 := ((Total2 * 146097) shr 2);
  Total3 := ((Total3 * 1461) shr 2);
  longint(DateNo) := (((longint(((((Month * 153) + 2) div 5) + Day)) + 1721119) + Total3) + Total2);
end;
{ Separate the day number into year, month and day. }
procedure JulianDate(DateNo: longint; var Year; var Month; var Day);
var Total2: longint;
  Total3: longint;
  Idx9: integer;
  Idx10: integer;
  Idx11: integer;
begin
  Total2 := (((DateNo - 1721119) shl 2) - 1);
  Total3 := ((Total2 mod 146097) or 3);
  DateNo := (Total2 div 146097);
  Idx9 := (Total3 div 1461);
  Total2 := (((((Total3 mod 1461) + 4) shr 2) * 5) - 3);
  Idx10 := (Total2 div 153);
  if (Idx10>=10) then
  begin
    Idx9 := (Idx9 + 1);
    Idx10 := (Idx10 - 12);
  end;
  Idx10 := (Idx10 + 3);
  Idx11 := (Total2 mod 153);
  Idx11 := ((Idx11 + 5) div 5);
  integer(Year) := (Idx9 + (DateNo * 100));
  integer(Month) := Idx10;
  integer(Day) := Idx11;
end;
{ Count whole seconds from the Unix epoch. }
function EncodeFileTime(Stamp: longint): string;
var Temp3: TVariantFieldRec;
  Temp4: TVariantFieldRec2;
  Total4: longint;
  Val4: byte absolute Total4;
  Total5: longint;
begin
  unpacktime(Stamp, DateTime(Temp3.Temp));
  JulianDay(Temp3.Idx, Temp3.Idx2, Temp3.Idx3, Val4);
  Total5 := (Total4 - 2440588);
  Temp4.Total := (Total5 * 86400);
  Temp4.Total := (Temp3.Num9 + (((Temp3.Num7 * 3600) + Temp4.Total) + (Temp3.Num8 * 60)));
  EncodeFileTime := HexLong(Temp4.Idx5, Temp4.Idx4);
end;
{ Pack the date and time into DOS format. }
function DecodeFileTime(Stamp: string): longint;
var Temp5: TVariantFieldRec3;
  Total6: longint;
  Total7: longint;
begin
  Total6 := HexToLong(Stamp);
  Total7 := ((Total6 div 86400) + 2440588);
  JulianDate(Total7, Temp5.Val, Temp5.Val2, Temp5.Val3);
  Total6 := (Total6 mod 86400);
  Temp5.Idx6 := (Total6 div 3600);
  Total6 := (Total6 mod 3600);
  Temp5.Idx7 := (Total6 div 60);
  Temp5.Idx8 := (Total6 mod 60);
  packtime(DateTime(Temp5.Temp2), Total6);
  DecodeFileTime := Total6;
end;
end.
