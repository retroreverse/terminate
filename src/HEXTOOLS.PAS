{ Hexadecimal and binary conversion. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit HexTools;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function HexLong(Arg: integer; Arg2: integer): string;
function HexWord(Arg2: integer): string;
function HexOctet(Arg2: byte): string;
function HexToLong(S: string): longint;
function BinaryString(Number: longint; Width: byte): string;
implementation
uses Country;
type
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..254] of byte);
    2: (Buf3: array[0..254] of char);
    3: (Filler: array[1..1] of byte; Val2: byte) end;
  PDataView=^TDataView;
{$F+}
function HexDigit(Digit: byte): byte; forward;
{ Use upper case for digits above nine. }
function HexDigit(Digit: byte): byte;
begin
  if (Digit<10) then
    HexDigit := (Digit + 48)
  else
    HexDigit := (Digit + 55);
end;
{ Hex long. }
function HexLong(Arg: integer; Arg2: integer): string;
var Val3: byte absolute Arg;
  Val4: byte absolute Arg2;
  Temp: TDataView absolute Arg;
  Temp2: TDataView absolute Arg2;
begin
  HexLong := chr(HexDigit((Temp.Val2 shr 4)))+chr(HexDigit((Temp.Val2 and 15)))+chr(HexDigit((Val3 shr 4)))+chr(
  HexDigit((Val3 and 15)))+chr(HexDigit((Temp2.Val2 shr 4)))+chr(HexDigit((Temp2.Val2 and 15)))+chr(HexDigit((Val4 shr
  4)))+chr(HexDigit((Val4 and 15)));
end;
{ Hex word. }
function HexWord(Arg2: integer): string;
var Val4: byte absolute Arg2;
  Temp2: TDataView absolute Arg2;
begin
  HexWord := chr(HexDigit((Temp2.Val2 shr 4)))+chr(HexDigit((Temp2.Val2 and 15)))+chr(HexDigit((Val4 shr 4)))+chr(
  HexDigit((Val4 and 15)));
end;
{ Hex octet. }
function HexOctet(Arg2: byte): string;
begin
  HexOctet := chr(HexDigit((Arg2 shr 4)))+chr(HexDigit((Arg2 and 15)));
end;
{ Convert the character to upper case. }
function HexToLong(S: string): longint;
var Total: longint;
  Idx: integer absolute Total;
  Total2: longint;
  Total3: longint;
  Val5: byte;
  Temp2: TDataView absolute S;
begin
  Val5 := 0;
  Total2 := 0;
  Total3 := 1;
  for Total := Temp2.Val downto 1 do
  begin
    case Temp2.Buf2[Idx] of
      48..57:
        Total2 := (((Temp2.Buf2[Idx] - 48) * Total3) + Total2);
    else
      if (byte(upcase(Temp2.Buf3[Idx])) in [65..70]) then
        Total2 := (((ord(upcase(Temp2.Buf3[Idx])) - 55) * Total3) + Total2)
      else
        Val5 := 1;
    end;
    Total3 := (Total3 shl 4);
  end;
  if (Val5<>0) then
    HexToLong := 0
  else
    HexToLong := Total2;
end;
{ Build the string from the low bit upwards. }
function BinaryString(Number: longint; Width: byte): string;
var Val6: byte;
  Total4: longint;
  Temp3: TStr32;
  Val7: byte absolute Temp3;
  Temp4: string absolute Temp3;
begin
  Total4 := 1;
  Val7 := 0;
  for Val6 := 1 to Width do
  begin
    if ((Number and Total4)>0) then
      Temp3 := '1'+Temp4
    else
      Temp3 := '0'+Temp4;
    Total4 := (Total4 shl 1);
  end;
  BinaryString := Temp4;
end;
end.
