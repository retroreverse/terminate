{ Host user database. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostUse2;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of
      255: (x: array[0..304] of byte);
      0: (DataView: TFields);
      1: (DataView2: TItems);
      2: (DataPtr: pointer);
    end;
    destructor HostUserUpdateHostUser;
  end;
procedure UpdateHostUser(Arg: byte; var Arg2);
function HostUserGetKeyboard(Arg2: byte): TStr50;
implementation
procedure UpdateHostUser(Arg: byte; var Arg2);
begin end;

destructor TObjectView.HostUserUpdateHostUser;
var
  Value: byte;

begin
  for Value := 1 to Fields.DataView.f do begin
    freemem(pointer(Fields.DataView2[Value]), 512);                   { Return the work area to the heap. }
  end;
  CloseWindow;
  UpdateHostUser(1, PByte(Fields.DataPtr)^);
end;


function HostUserGetKeyboard(Arg2: byte): TStr50;
var
  Addr: pointer;
  Temp: TByteArray1;
  Temp2: TStr8;

begin
end;

end.
