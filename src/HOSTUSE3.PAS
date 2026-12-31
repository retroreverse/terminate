{ Host user database. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostUse3;
interface
uses Imports;
type
  TObjectView = object x: array[0..304] of byte;
    constructor InitHostUser2(Arg: TStr79);
  end;
  PObjectView = ^TObjectView;
function GetHostUser3(Arg2: byte; var Arg3): TStr50;
procedure HostUserUpdateHostUser(Arg2: byte; var Arg3);
function GetHostUser2(Arg3: byte): TStr50;
implementation
constructor TObjectView.InitHostUser2(Arg: TStr79);
begin end;
function GetHostUser3(Arg2: byte; var Arg3): TStr50;
begin end;
procedure HostUserUpdateHostUser(Arg2: byte; var Arg3);
begin end;

function GetHostUser2(Arg3: byte): TStr50;
var
  Addr: pointer;

begin
  Addr := nil;
  Addr := new(PObjectView, InitHostUser2(HostArea27+'T-USERS.BBS'));
  if Addr=nil then begin
    exit;
  end;
  GetHostUser2 := GetHostUser3(Arg3, PByte(Addr)^);
  HostUserUpdateHostUser(1, PByte(Addr)^);
end;

end.
