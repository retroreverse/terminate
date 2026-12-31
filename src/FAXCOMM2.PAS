{ Fax command-line API. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxComm2;
interface
uses Imports;
type
  TObjectView = object x: array[0..1206] of byte;
    constructor InitFaxComm;
  end;
  PObjectView = ^TObjectView;
function FaxCommReadReset(Arg: TStr79; Arg2: string; var Arg3): integer;
procedure UpdateFaxComm(Arg2: byte; var Arg3);
function FaxCommGetFaxComm4(Arg2: TStr79; Arg3: string): longint;
implementation
constructor TObjectView.InitFaxComm;
begin end;
function FaxCommReadReset(Arg: TStr79; Arg2: string; var Arg3): integer;
begin end;
procedure UpdateFaxComm(Arg2: byte; var Arg3);
begin end;

function FaxCommGetFaxComm4(Arg2: TStr79; Arg3: string): longint;
var
  Addr: pointer;
  Value: byte;

begin
  if StarArea28=1 then begin
    for Value := 1 to 4 do begin
      CnstArea106View[Value].a := 0;
      CnstArea107View[Value].a := 0;
    end;
  end;
  Addr := new(PObjectView, InitFaxComm);
  FaxCommReadReset(Arg2, Arg3, PByte(Addr)^);
  UpdateFaxComm(1, PByte(Addr)^);
  if StarArea28=1 then begin
    for Value := 1 to 4 do begin
      if CnstArea106View[Value].a<>0 then begin
        close(CnstArea108View[Value].a);                              { Release the file handle. }
        NodeArea8 := ioresult;
      end;
      if CnstArea107View[Value].a<>0 then begin
        close(CnstArea109View[Value].a);
        NodeArea8 := ioresult;
      end;
    end;
  end;
end;

end.
