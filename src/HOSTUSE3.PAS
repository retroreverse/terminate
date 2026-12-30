{ Host user database. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostUse3;
interface
uses Imports;
type
  TObjectView = object x: array[0..304] of byte;
    constructor InitHostUser(Arg4: TStr79);
  end;
  PObjectView = ^TObjectView;
function HostUserGetHostUser(Arg2: byte; var Arg): TStr50;
procedure HostUserUpdateHostUser(Arg2: byte; var Arg);
function HostUserGetKeyboard(Arg: byte): TStr50;
implementation
constructor TObjectView.InitHostUser(Arg4: TStr79);
begin end;
function HostUserGetHostUser(Arg2: byte; var Arg): TStr50;
begin end;
procedure HostUserUpdateHostUser(Arg2: byte; var Arg);
begin end;

function HostUserGetKeyboard(Arg: byte): TStr50;
var
  Addr: pointer;
  Temp: TByteArray1;
  Temp2: TStr8;

begin
  if UserArea62<>0 then begin
    Temp2 := ShowDialogsPassword(' Keyboard locked ');
    if Temp2<>GetStrUtil13(UserArea62View, pointer(656511)) then begin
      TermKeysUpdateTermKeys19('Contact your Administrator/Supervisor', 1);
      exit;
    end;
  end;
  Addr := nil;
  Addr := new(PObjectView, InitHostUser(HostArea29+'T-USERS.BBS'));
  if Addr=nil then begin
    exit;
  end;
  HostUserGetKeyboard := HostUserGetHostUser(Arg, PByte(Addr)^);
  HostUserUpdateHostUser(1, PByte(Addr)^);
end;

end.
