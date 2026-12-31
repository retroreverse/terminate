{ Communications driver dispatch. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApPort;
interface
uses Imports;
function IsPS2: boolean;
function ComNameString(Arg3: shortint): string;
function ApPortUpperChar(var Arg4; Arg5: char; Arg6: string; Arg3: byte): boolean;
procedure ApPortUpdateApPort48(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort49(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word;
  Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort50(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort51(Arg6: word; Arg3: word);
procedure ApPortUpdateApPort52(Arg11: word; Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort53(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word;
  Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort54(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort55(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort56(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort57(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort58(Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort59(Arg6: word; Arg3: word);
function GetApPort(Arg6: word; Arg3: word): byte;
function GetApPort2(Arg6: word; Arg3: word): byte;
procedure ApPortUpdateApPort60(Arg6: word; Arg3: word);
procedure ApPortUpdateApPort61(Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort62(Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort63(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort64(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
function GetApPort3(Arg6: word; Arg3: word): byte;
function GetApPort4(Arg6: word; Arg3: word): byte;
procedure ApPortUpdateApPort65(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
function GetApPort5(Arg6: word; Arg3: word): byte;
procedure ApPortUpdateApPort66(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
function GetApPort6(Arg6: word; Arg3: word): byte;
procedure ApPortUpdateApPort67(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort68(Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word;
  Arg2: word;
    Arg6: word; Arg3: word);
procedure ApPortUpdateApPort69(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure ApPortUpdateApPort70(Arg5: word; Arg2: word; Arg6: word; Arg3: word);
procedure SetApPort23;
function ApPortGetApPort7: byte;
procedure ApPortUpdateApPort71;
procedure ApPortUpdateApPort72;
implementation

{ Update Addr2, Temp3.f and call Intr. }
function IsPS2: boolean;
var
  Addr: pointer;  { argument to PView }
  Temp: TByteArray1;  { temp }
  Value: byte;
  Num: word;
  Temp2: TByteArray12;  { temp2 }
  Num2: word;
  Num3: word;
  Addr2: pointer;  { argument to PByte }
  Temp3: TFields absolute Addr;
  Num4: word absolute Addr;

begin
  IsPS2 := false;
  Addr2 := ptr(OpCrArea11, 65534);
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


{ Return +Temp4. }
function ComNameString(Arg3: shortint): string;
var
  Temp4: TStr3;  { argument to str }

begin
  str(Arg3+1, Temp4);                                                 { Convert the number to text. }
  ComNameString := 'COM'+Temp4;
end;


{ Update Arg5, ArgView. }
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


{ Leave state unchanged; this entry has an empty body. }
procedure ApPortUpdateApPort48(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
end;


{ Update PortResult. }
procedure ApPortUpdateApPort49(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word;
  Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort50(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort51(Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort52(Arg11: word; Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort53(Arg7: word; Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word;
  Arg5: word;
    Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort54(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort55(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort56(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort57(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort58(Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort59(Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
function GetApPort(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort := 0;
end;


{ Update PortResult. }
function GetApPort2(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort2 := 0;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort60(Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort61(Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort62(Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort63(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort64(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
function GetApPort3(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort3 := 0;
end;


{ Update PortResult. }
function GetApPort4(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort4 := 0;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort65(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
function GetApPort5(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort5 := 0;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort66(Arg12: word; Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
function GetApPort6(Arg6: word; Arg3: word): byte;

begin
  PortResult := 8905;
  GetApPort6 := 0;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort67(Arg4: word; Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort68(Arg8: word; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg4: word; Arg5: word;
  Arg2: word;
    Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort69(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update PortResult. }
procedure ApPortUpdateApPort70(Arg5: word; Arg2: word; Arg6: word; Arg3: word);

begin
  PortResult := 8905;
end;


{ Update UartArea35, UartArea36, UartArea37. }
procedure SetApPort23;

begin
  UartArea35 := longint(@ApPortUpdateApPort49);
  UartArea36 := longint(@ApPortUpdateApPort50);
  UartArea37 := longint(@ApPortUpdateApPort51);
  ComArea3 := longint(@ApPortUpdateApPort52);
  UartArea38 := longint(@ApPortUpdateApPort53);
  ExtPArea39 := longint(@ApPortUpdateApPort54);
  UartArea39 := longint(@ApPortUpdateApPort55);
  CompArea4 := longint(@ApPortUpdateApPort56);
  UartArea40 := longint(@ApPortUpdateApPort57);
  FaxCArea30 := longint(@ApPortUpdateApPort58);
  ComArea4 := longint(@ApPortUpdateApPort59);
  CompArea5 := longint(@GetApPort);
  UartArea41 := longint(@GetApPort2);
  UartArea42 := longint(@ApPortUpdateApPort60);
  ComArea5 := longint(@ApPortUpdateApPort61);
  UartArea43 := longint(@ApPortUpdateApPort62);
  UartArea44 := longint(@ApPortUpdateApPort63);
  UartArea45 := longint(@ApPortUpdateApPort64);
  UartArea46 := longint(@GetApPort3);
  UartArea47 := longint(@GetApPort4);
  UartArea48 := longint(@ApPortUpdateApPort65);
  UartArea49 := longint(@GetApPort5);
  ComArea6 := longint(@ApPortUpdateApPort66);
  UartArea50 := longint(@GetApPort6);
  UartArea51 := longint(@ApPortUpdateApPort67);
  ComArea7 := longint(@ApPortUpdateApPort68);
  ComArea8 := longint(@ApPortUpdateApPort69);
  UartArea52 := longint(@ApPortUpdateApPort70);
end;


{ Set the result to 0. }
function ApPortGetApPort7: byte;

begin
  ApPortGetApPort7 := 0;
end;


{ Update ExitAddress and call PFields3. }
procedure ApPortUpdateApPort71;
var
  Value2: byte;

begin
  ExitAddress := PortArea4;
  for Value2 := 1 to 36 do begin
    if TimeArea3View[Value2]<>nil then begin
      PFields3(TimeArea3View[Value2])^.f(TimeArea3View[Value2]);
    end;
  end;
end;


{ Update PortArea5, TimeArea3View, PortArea4 and call SetApPort23. }
procedure ApPortUpdateApPort72;

begin
  SetApPort23;
  for PortArea5 := 1 to 36 do begin
    TimeArea3View[PortArea5] := nil;
  end;
  PortArea4 := ExitAddress;
  ExitAddress := longint(@ApPortUpdateApPort71);
  UartArea53 := longint(@ApPortUpdateApPort58);
end;

end.
