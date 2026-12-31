{ Host user database. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostUse2;
interface
uses Imports;
type
  TObjectView = object
    Fields: record case byte of  { fields }
      255: (x: array[0..304] of byte);  { raw bytes of TObjectView }
      0: (DataView: TFields);  { data view }
      1: (DataView2: TItems);  { data view2 }
      2: (DataPtr: pointer);  { data ptr }
    end;
    destructor HostUserUpdateHostUser;
  end;
procedure UpdateHostUser(Arg: byte; var Arg2);
function HostUserGetKeyboard(Arg2: byte): TStr50;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure UpdateHostUser(Arg: byte; var Arg2);
begin end;

{ Run cleanup for the TObjectView instance. }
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


{ Leave state unchanged; this entry has an empty body. }
function HostUserGetKeyboard(Arg2: byte): TStr50;
var
  Addr: pointer;  { addr }
  Temp: TByteArray1;  { temp }
  Temp2: TStr8;  { temp2 }

begin
end;

end.
