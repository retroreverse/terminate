{ Small helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SmalHel3;
interface
uses Imports;
function GetSmalHel3(var Arg2; Arg: word): boolean;
procedure UpdateSmalHel3(var Arg2; Arg: word);
procedure SmalHel3UpdateSmalHel3;
implementation

{ Return pointer(Arg2)<>nil. }
function GetSmalHel3(var Arg2; Arg: word): boolean;

begin
  getmem(pointer(Arg2), Arg);                                         { Allocate the work area. }
  GetSmalHel3 := pointer(Arg2)<>nil;
end;


{ Call freemem. }
procedure UpdateSmalHel3(var Arg2; Arg: word);

begin
  if pointer(Arg2)<>nil then begin
    freemem(pointer(Arg2), Arg);
    pointer(Arg2) := nil;
  end;
end;


{ Update SmalArea. }
procedure SmalHel3UpdateSmalHel3;

begin
  SmalArea := longint(@GetSmalHel4);
end;

end.
