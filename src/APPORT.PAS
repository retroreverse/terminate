{ Communications driver dispatch. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApPort;
interface
uses Imports;
function IsPS2: boolean;
function ComNameString(Arg3: shortint): string;
function ApPortUpperChar(var Arg4; Arg5: char; Arg6: string; Arg3: byte): boolean;
procedure UpdateApPort(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort2(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort3(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort4(Arg6: word; Arg3: word);
procedure UpdateApPort5(Arg11: word; Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort6(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort7(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort8(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort9(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort10(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort11(Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort12(Arg6: word; Arg3: word);
function GetApPort(Arg6: word; Arg3: word): byte;
function GetApPort2(Arg6: word; Arg3: word): byte;
procedure UpdateApPort13(Arg6: word; Arg3: word);
procedure UpdateApPort14(Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort15(Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort16(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort17(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
function GetApPort3(Arg6: word; Arg3: word): byte;
function GetApPort4(Arg6: word; Arg3: word): byte;
procedure UpdateApPort18(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
function GetApPort5(Arg6: word; Arg3: word): byte;
procedure UpdateApPort19(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
function GetApPort6(Arg6: word; Arg3: word): byte;
procedure UpdateApPort20(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort21(Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word; Arg2:
  word;
    Arg6: word; Arg3: word);
procedure UpdateApPort22(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure UpdateApPort23(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure SetApPort23;
function GetApPort7: byte;
procedure ApPortUpdateApPort71;
procedure ApPortUpdateApPort72;
implementation

function IsPS2: boolean;
var
  Addr: pointer;
  Temp: TByteArray1;
  Value: byte;
  Num: word;
  Temp2: TByteArray12;
  Num2: word;
  Num3: word;
  Addr2: pointer;
  Temp3: TFields absolute Addr;
  Num4: word absolute Addr;

begin
  IsPS2 := false;
  Addr2 := ptr(OpCrArea10, 65534);
  if PByte(Addr2)^>252 then begin
    exit;
  end;
  Num3 := 49152;
  Num := 0;
  Num2 := 0;
  Intr(21, Num3);
  if (Num=0) and (Num2=0) or odd(Value) then begin
    exit;
  end;
  Temp3.f := Num;
  Num4 := Num2;
  with PView(Addr)^ do begin
    if FieldValue and 128=128 then begin
      exit;
    end;
    if (FieldValue2<252) or (FieldValue2=252) and (FieldValue>3) then begin
      IsPS2 := true;
    end;
  end;
end;


function ComNameString(Arg3: shortint): string;
var
  Temp4: TStr3;

begin
  str(Arg3+1, Temp4);                                                 { Convert the number to text. }
  ComNameString := 'COM'+Temp4;
end;


function ApPortUpperChar(var Arg4; Arg5: char; Arg6: string; Arg3: byte): boolean;
var
  ArgView: TCharArray256 absolute Arg6;
  ArgView2: byte absolute Arg6;
  ArgView3: TFields2 absolute Arg6;

begin
  ApPortUpperChar := false;
  inc(byte(Arg4));
  if Arg3<>0 then begin
    Arg5 := upcase(Arg5);                                             { Convert the character to upper case. }
    ArgView[byte(Arg4)] := upcase(ArgView[byte(Arg4)]);
  end;
  if ArgView[byte(Arg4)]=Arg5 then begin
    if byte(Arg4)=ArgView2 then begin
      byte(Arg4) := 0;
      ApPortUpperChar := true;
    end;
  end else if upcase(ArgView3.f)=Arg5 then begin
    byte(Arg4) := 1;
  end else begin
    byte(Arg4) := 0;
  end;
end;


procedure UpdateApPort(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
end;


procedure UpdateApPort2(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort3(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort4(Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort5(Arg11: word; Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort6(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort7(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort8(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort9(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort10(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort11(Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort12(Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


function GetApPort(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort := 0;
end;


function GetApPort2(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort2 := 0;
end;


procedure UpdateApPort13(Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort14(Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort15(Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort16(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort17(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


function GetApPort3(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort3 := 0;
end;


function GetApPort4(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort4 := 0;
end;


procedure UpdateApPort18(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


function GetApPort5(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort5 := 0;
end;


procedure UpdateApPort19(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


function GetApPort6(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort6 := 0;
end;


procedure UpdateApPort20(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort21(Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word; Arg2:
  word;
    Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort22(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure UpdateApPort23(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


procedure SetApPort23;

begin
  UartArea34 := longint(@UpdateApPort2);
  UartArea35 := longint(@UpdateApPort3);
  UartArea36 := longint(@UpdateApPort4);
  ComArea2 := longint(@UpdateApPort5);
  UartArea37 := longint(@UpdateApPort6);
  FaxCArea34 := longint(@UpdateApPort7);
  UartArea38 := longint(@UpdateApPort8);
  CompArea3 := longint(@UpdateApPort9);
  UartArea39 := longint(@UpdateApPort10);
  FaxCArea35 := longint(@UpdateApPort11);
  ComArea3 := longint(@UpdateApPort12);
  CompArea4 := longint(@GetApPort);
  UartArea40 := longint(@GetApPort2);
  UartArea41 := longint(@UpdateApPort13);
  ComArea4 := longint(@UpdateApPort14);
  UartArea42 := longint(@UpdateApPort15);
  UartArea43 := longint(@UpdateApPort16);
  UartArea44 := longint(@UpdateApPort17);
  UartArea45 := longint(@GetApPort3);
  UartArea46 := longint(@GetApPort4);
  UartArea47 := longint(@UpdateApPort18);
  UartArea48 := longint(@GetApPort5);
  ComArea5 := longint(@UpdateApPort19);
  UartArea49 := longint(@GetApPort6);
  UartArea50 := longint(@UpdateApPort20);
  ComArea6 := longint(@UpdateApPort21);
  ComArea7 := longint(@UpdateApPort22);
  UartArea51 := longint(@UpdateApPort23);
end;


function GetApPort7: byte;

begin
  GetApPort7 := 0;
end;


procedure ApPortUpdateApPort71;
var
  Value2: byte;

begin
  ExitAddress := PortArea5;
  for Value2 := 1 to 36 do begin
    if TimeArea3View[Value2]<>nil then begin
      PFields3(TimeArea3View[Value2])^.f(TimeArea3View[Value2]);
    end;
  end;
end;


procedure ApPortUpdateApPort72;

begin
  SetApPort23;
  for PortArea6 := 1 to 36 do begin
    TimeArea3View[PortArea6] := nil;
  end;
  PortArea5 := ExitAddress;
  ExitAddress := longint(@ApPortUpdateApPort71);
  UartArea52 := longint(@UpdateApPort11);
end;

end.
