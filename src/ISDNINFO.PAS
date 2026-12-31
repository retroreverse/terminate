{ ISDN/CAPI helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit IsdnInfo;
interface
uses Imports;
function GetIsdnInfo(var Arg): string;
implementation

{ Call move and compute the return value. }
function GetIsdnInfo(var Arg): string;
var
  Temp: string;  { temp }
  Value: byte absolute Temp;
  Temp2: TFields absolute Temp;

begin
  Value := 0;
  while (Value<255) and (TByteArray2(Arg)[Value]<>0) do begin
    inc(Value);
  end;
  if Value>0 then begin
    move(byte(Arg), Temp2.f, Value);                                  { Copy the data to the destination. }
  end;
  GetIsdnInfo := Temp;
end;

end.
