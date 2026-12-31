{ DOS and Unix time conversion. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileTime;
interface
uses TTypes;
function EncodeFileTime(Stamp: longint): string;
function DecodeFileTime(Stamp: string): longint;
procedure JulianDay(Year: integer; Month: integer; Day: integer; var DateNo);
procedure JulianDate(DateNo: longint; var Year; var Month; var Day);
implementation
uses Dos, Overlay, TermCnst, TermVars, HexTools;
{ Convert a calendar date to its Julian day number. }
procedure JulianDay(Year: integer; Month: integer; Day: integer; var DateNo);
var
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Buf195: array[1..4] of byte;
  Total9: longint absolute Buf195;
begin
  if Month<=2 then begin
    Year := Year - 1;
    Month := Month + 12;
  end;
  Month := Month - 3;
  Total8 := Year div 100;
  Total9 := Year mod 100;
  Total8 := (Total8 * 146097) shr 2;
  Total9 := (Total9 * 1461) shr 2;
  longint(DateNo) := ((((((153 * Month) + 2) div 5) + Day) + 1721119) + Total9) + Total8;
end;
{ Separate the day number into year, month and day. }
procedure JulianDate(DateNo: longint; var Year; var Month; var Day);
var
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Buf195: array[1..4] of byte;
  Total9: longint absolute Buf195;
  Buf196: array[1..2] of byte;
  Idx: integer absolute Buf196;
  Buf197: array[1..2] of byte;
  Idx2: integer absolute Buf197;
  Buf198: array[1..2] of byte;
  Idx3: integer absolute Buf198;
begin
  Total8 := ((DateNo - 1721119) shl 2) - 1;
  Total9 := (Total8 mod 146097) or 3;
  DateNo := Total8 div 146097;
  Idx := Total9 div 1461;
  Total8 := ((((Total9 mod 1461) + 4) shr 2) * 5) - 3;
  Idx2 := Total8 div 153;
  if Idx2>=10 then begin
    Idx := Idx + 1;
    Idx2 := Idx2 - 12;
  end;
  Idx2 := Idx2 + 3;
  Idx3 := Total8 mod 153;
  Idx3 := (Idx3 + 5) div 5;
  word(Year) := Idx + (DateNo * 100);
  word(Month) := Idx2;
  word(Day) := Idx3;
end;
{ Count whole seconds from the Unix epoch. }
function EncodeFileTime(Stamp: longint): string;
var
  Buf199: array[1..2] of byte;
  Num6: word absolute Buf199;
  Buf194: array[1..2] of byte;
  Num7: word absolute Buf194;
  Buf200: array[1..2] of byte;
  Num8: word absolute Buf200;
  Buf195: array[1..2] of byte;
  Num9: word absolute Buf195;
  Buf196: array[1..2] of byte;
  Num10: word absolute Buf196;
  Buf197: array[1..2] of byte;
  Num11: word absolute Buf197;
  Temp: TByteArray12 absolute Buf197;
  Buf201: array[1..4] of byte;
  Total10: longint absolute Buf201;
  Buf202: array[1..4] of byte;
  Val: byte absolute Buf202;
  Total11: longint absolute Buf202;
  Buf203: array[1..4] of byte;
  Total12: longint absolute Buf203;
begin
  unpacktime(Stamp, DateTime(Temp));
  JulianDay(Num11, Num10, Num9, Val);
  Total12 := Total11 - 2440588;
  Total10 := Total12 * 86400;
  Total10 := Num6 + (((3600 * Num8) + Total10) + (60 * Num7));
  EncodeFileTime := HexLong(Total10);
end;
{ Pack the date and time into DOS format. }
function DecodeFileTime(Stamp: string): longint;
var
  Buf204: array[1..2] of byte;
  Num12: word absolute Buf204;
  Buf205: array[1..2] of byte;
  Num13: word absolute Buf205;
  Buf206: array[1..2] of byte;
  Num14: word absolute Buf206;
  Buf207: array[1..2] of byte;
  Val2: byte absolute Buf207;
  Buf208: array[1..2] of byte;
  Val3: byte absolute Buf208;
  Buf209: array[1..2] of byte;
  Val4: byte absolute Buf209;
  Temp2: TByteArray12 absolute Buf209;
  Buf210: array[1..4] of byte;
  Total13: longint absolute Buf210;
  Buf211: array[1..4] of byte;
  Total14: longint absolute Buf211;
begin
  Total13 := HexToLong(Stamp);
  Total14 := (Total13 div 86400) + 2440588;
  JulianDate(Total14, Val4, Val3, Val2);
  Total13 := Total13 mod 86400;
  Num14 := Total13 div 3600;
  Total13 := Total13 mod 3600;
  Num13 := Total13 div 60;
  Num12 := Total13 mod 60;
  packtime(DateTime(Temp2), Total13);
  DecodeFileTime := Total13;
end;
end.
