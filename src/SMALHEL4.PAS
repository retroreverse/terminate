{ Small helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SmalHel4;
interface
uses Imports;
function GetSmalHel4(Arg: word): word;
implementation

{ Set the result to 2 or 1. }
function GetSmalHel4(Arg: word): word;

begin
  if Arg=0 then begin
    GetSmalHel4 := 2;
  end else begin
    GetSmalHel4 := 1;
  end;
end;

end.
