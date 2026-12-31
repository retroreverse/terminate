{ Hexadecimal and binary conversion. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit HexTools;
interface
uses TTypes;
function HexLong(Arg: longint): string;
function HexWord(Arg: word): string;
function HexOctet(Arg: byte): string;
function HexToLong(S: string): longint;
function BinaryString(Number: longint; Width: byte): string;
function HexDigit(Digit: byte): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars;
type
  TDataFields=record case byte of 0: (z: array[1..4] of byte); 1: (p: array[1..3] of byte; v: byte) end;
{ Use upper case for digits above nine. }
function HexDigit(Digit: byte): byte;
begin
  if Digit<10 then begin
    HexDigit := Digit + 48;
  end else begin
    HexDigit := Digit + 55;
  end;
end;
{ Hex long. }
function HexLong(Arg: longint): string;
begin
  HexLong := chr(HexDigit((TDataFields(Arg).v) shr 4))+chr(HexDigit((TDataFields(Arg).v) and 15))+chr(HexDigit((
  TOctetView13(
Arg).v) shr 4))+chr(HexDigit((TOctetView13(Arg).v) and 15))+chr(HexDigit((TOctetView12(Arg).v) shr 4))+chr(HexDigit((
  TOctetView12(
Arg).v) and 15))+chr(HexDigit((TOctetView11(Arg).v) shr 4))+chr(HexDigit((TOctetView11(Arg).v) and 15));
end;
{ Hex word. }
function HexWord(Arg: word): string;
begin
  HexWord := chr(HexDigit((TOctetView8(Arg).v) shr 4))+chr(HexDigit((TOctetView8(Arg).v) and 15))+chr(HexDigit((TFieldRec(
  Arg).v)
shr 4))+chr(HexDigit((TFieldRec(Arg).v) and 15));
end;
{ Hex octet. }
function HexOctet(Arg: byte): string;
begin
  HexOctet := chr(HexDigit(Arg shr 4))+chr(HexDigit(Arg and 15));
end;
{ Convert the character to upper case. }
function HexToLong(S: string): longint;
var
  Buf190: array[1..4] of byte;
  Idx: integer absolute Buf190;
  Total8: longint absolute Buf190;
  Buf191: array[1..4] of byte;
  Total9: longint absolute Buf191;
  Buf192: array[1..4] of byte;
  Total10: longint absolute Buf192;
  Val: byte;
  Val2: byte absolute Val;
begin
  Val2 := 0;
  Total9 := 0;
  Total10 := 1;
  for Total8 := longint(TOctetView5(S).v) downto 1 do begin
    if (TOctetView4(S).v[Idx]) in [48..57] then begin
      Total9 := (((TOctetView4(S).v[Idx]) - 48) * Total10) + Total9;
    end else begin
      if (byte(upcase(chr(TOctetView4(S).v[Idx])))) in [65..70] then begin
        Total9 := (((byte(upcase(chr(TOctetView4(S).v[Idx])))) - 55) * Total10) + Total9;
      end else begin
        Val2 := 1;
      end;
    end;
    Total10 := Total10 shl 4;
  end;
  if Val2<>0 then begin
    HexToLong := 0;
  end else begin
    HexToLong := Total9;
  end;
end;
{ Build the string from the low bit upwards. }
function BinaryString(Number: longint; Width: byte): string;
var
  Val3: byte;
  Val4: byte absolute Val3;
  Buf193: array[1..5] of byte;
  Total11: longint absolute Buf193;
  Buf194: array[1..34] of byte;
  Val5: byte absolute Buf194;
  Temp: TStr32 absolute Buf194;
begin
  Total11 := 1;
  Val5 := 0;
  for Val4 := 1 to Width do begin
    if (Number and Total11)>0 then begin
      Temp := '1'+Temp;
    end else begin
      Temp := '0'+Temp;
    end;
    Total11 := Total11 shl 1;
  end;
  BinaryString := Temp;
end;
end.
