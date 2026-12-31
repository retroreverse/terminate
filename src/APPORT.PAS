{ Communications driver dispatch. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApPort;
interface
uses TTypes;
function IsPS2: byte;
function ComNameString(Arg: byte): string;
function ApPortUpperChar(var Arg; Arg2: byte; Arg3: string; Arg4: byte): byte;
function NoAbortProc: byte;
procedure RunApPort2(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApPort23;
procedure SetApPort24(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word; Arg8: word;
  Arg9: word; Arg10: word; Arg11: word);
procedure SetApPort25(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
procedure SetApPort26(Arg: word; Arg2: word);
procedure SetApPort27(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word);
procedure SetApPort28(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word; Arg8: word;
  Arg9: word; Arg10: word; Arg11: word);
procedure SetApPort29(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApPort30(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
procedure SetApPort31(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApPort32(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
procedure SetApPort33(Arg: word; Arg2: word; Arg3: word);
procedure SetApPort34(Arg: word; Arg2: word);
function GetApPort(Arg: word; Arg2: word): byte;
function GetApPort2(Arg: word; Arg2: word): byte;
procedure SetApPort35(Arg: word; Arg2: word);
procedure SetApPort36(Arg: word; Arg2: word; Arg3: word);
procedure SetApPort37(Arg: word; Arg2: word; Arg3: word);
procedure SetApPort38(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApPort39(Arg: word; Arg2: word; Arg3: word; Arg4: word);
function GetApPort3(Arg: word; Arg2: word): byte;
function GetApPort4(Arg: word; Arg2: word): byte;
procedure SetApPort40(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
function GetApPort5(Arg: word; Arg2: word): byte;
procedure SetApPort41(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
function GetApPort6(Arg: word; Arg2: word): byte;
procedure SetApPort42(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
procedure SetApPort43(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word; Arg8: word;
  Arg9: word; Arg10: word);
procedure SetApPort44(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApPort45(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure ProcessApPort;
implementation
uses Dos, Overlay, TermCnst, TermVars;
type
  TDataFields=record case byte of 0: (p: array[0..108] of byte; v: TCallBack5) end; PField=^TDataFields;
  TFields=record case byte of 0: (Buf194: array[0..2] of byte; Val: byte); 1: (Buf195: array[0..1] of byte; Val2: byte)
end; PFields=^TFields;
var
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  FaxDFlag4Buffer: array[0..1] of longint absolute FaxDFlag4;
  FaxDFlag4Buffer2: array[0..1] of TByteArray4 absolute FaxDFlag4;
  DigiBufPtr: pointer absolute DigiBuf;
{ Is p s. }
function IsPS2: byte;
var
  Val3: byte;
  Val4: byte;
  Num6: word absolute Val4;
  Val5: byte;
  Val6: byte;
  Addr: pointer absolute Val6;
  Num7: word absolute Val6;
  Val7: byte;
  Val8: byte;
  Val9: byte absolute Val8;
  Val10: byte;
  Val11: byte;
  Num8: word absolute Val11;
  Val12: byte;
  Buf196: array[1..12] of byte;
  Val13: byte;
  Num9: word absolute Val13;
  Val14: byte;
  Val15: byte;
  Num10: word absolute Val15;
  Temp: TByteArray20 absolute Val15;
  Val16: byte;
  Buf197: array[1..2] of byte;
  Val17: byte;
  Total8: longint absolute Val17;
  Addr2: pointer absolute Val17;
begin
  IsPS2 := 0;
  Addr2 := ptr(OpCrNum, 65534);
  if (POctetAt03(Total8)^)>252 then begin
    exit;
  end;
  Num10 := 49152;
  Num8 := 0;
  Num9 := 0;
  intr(21, Registers(Temp));
  if ((Num8=0) and (Num9=0)) or (odd(Val9)) then begin
  end else begin
    Num6 := Num8;
    Num7 := Num9;
    with PFields(Addr)^ do begin
      if ((Val and 128)=128) and (Val2<>248) then begin
        exit;
      end;
      if (Val2<252) or ((Val2=252) and (Val>3)) then begin
        IsPS2 := 1;
      end;
    end;
  end;
end;
{ Convert the number to text. }
function ComNameString(Arg: byte): string;
var
  Buf198: array[1..4] of byte;
  Temp2: TStr3 absolute Buf198;
begin
  str(shortint(Arg) + 1, Temp2);
  ComNameString := 'COM'+Temp2;
end;
{ Convert the character to upper case. }
function ApPortUpperChar(var Arg; Arg2: byte; Arg3: string; Arg4: byte): byte;
begin
  ApPortUpperChar := 0;
  inc(byte(Arg));
  if Arg4<>0 then begin
    Arg2 := byte(upcase(chr(Arg2)));
    TOctetView4(Arg3).v[byte(Arg)] := byte(upcase(chr(TOctetView4(Arg3).v[byte(Arg)])));
  end;
  if (TOctetView4(Arg3).v[byte(Arg)])=Arg2 then begin
    if byte(Arg)=(TOctetView5(Arg3).v) then begin
      byte(Arg) := 0;
      ApPortUpperChar := 1;
    end;
  end else begin
    if (byte(upcase(chr(TOctetView6(Arg3).v))))=Arg2 then begin
      byte(Arg) := 1;
    end else begin
      byte(Arg) := 0;
    end;
  end;
end;
{ Call the communications driver. }
procedure RunApPort2(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Set the communications driver. }
procedure SetApPort24(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word; Arg8: word;
  Arg9: word; Arg10: word; Arg11: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort25(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort26(Arg: word; Arg2: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort27(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort28(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word; Arg8: word;
  Arg9: word; Arg10: word; Arg11: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort29(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort30(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort31(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort32(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort33(Arg: word; Arg2: word; Arg3: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort34(Arg: word; Arg2: word);
begin
  PortResult := 8905;
end;
{ Return the communications driver. }
function GetApPort(Arg: word; Arg2: word): byte;
begin
  PortResult := 8905;
  GetApPort := 0;
end;
{ Return the communications driver. }
function GetApPort2(Arg: word; Arg2: word): byte;
begin
  PortResult := 8905;
  GetApPort2 := 0;
end;
{ Set the communications driver. }
procedure SetApPort35(Arg: word; Arg2: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort36(Arg: word; Arg2: word; Arg3: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort37(Arg: word; Arg2: word; Arg3: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort38(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort39(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
  PortResult := 8905;
end;
{ Return the communications driver. }
function GetApPort3(Arg: word; Arg2: word): byte;
begin
  PortResult := 8905;
  GetApPort3 := 0;
end;
{ Return the communications driver. }
function GetApPort4(Arg: word; Arg2: word): byte;
begin
  PortResult := 8905;
  GetApPort4 := 0;
end;
{ Set the communications driver. }
procedure SetApPort40(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
begin
  PortResult := 8905;
end;
{ Return the communications driver. }
function GetApPort5(Arg: word; Arg2: word): byte;
begin
  PortResult := 8905;
  GetApPort5 := 0;
end;
{ Set the communications driver. }
procedure SetApPort41(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word);
begin
  PortResult := 8905;
end;
{ Return the communications driver. }
function GetApPort6(Arg: word; Arg2: word): byte;
begin
  PortResult := 8905;
  GetApPort6 := 0;
end;
{ Set the communications driver. }
procedure SetApPort42(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort43(Arg: word; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: word; Arg7: word; Arg8: word;
  Arg9: word; Arg10: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort44(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
  PortResult := 8905;
end;
{ Set the communications driver. }
procedure SetApPort45(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
  PortResult := 8905;
end;
{ Install the service routine. }
procedure SetApPort23;
begin
  IrqPAddr := @SetApPort24;
  DigiBufPtr := @SetApPort25;
  IrqPAddr2 := @SetApPort26;
  EngAddr10 := @SetApPort27;
  FaxCAddr := @SetApPort28;
  FaxRAddr2 := @SetApPort29;
  EngAddr11 := @SetApPort30;
  InfoAddr := @SetApPort31;
  UartAddr4 := @SetApPort32;
  UIAddr2 := @SetApPort33;
  UartAddr5 := @SetApPort34;
  UIAddr3 := @GetApPort;
  DigiAddr := @GetApPort2;
  KeysAddr := @SetApPort35;
  MainAddr := @SetApPort36;
  MainAddr2 := @SetApPort37;
  MainAddr3 := @SetApPort38;
  MainAddr4 := @SetApPort39;
  DigiAddr2 := @GetApPort3;
  DigiAddr3 := @GetApPort4;
  DigiAddr4 := @SetApPort40;
  DigiAddr5 := @GetApPort5;
  DigiAddr6 := @SetApPort41;
  DigiAddr7 := @GetApPort6;
  DigiAddr8 := @SetApPort42;
  DigiAddr9 := @SetApPort43;
  DigiAddr10 := @SetApPort44;
  UartAddr6 := @SetApPort45;
end;
{ No abort proc. }
function NoAbortProc: byte;
begin
  NoAbortProc := 0;
end;
{ Install the service routine. }
procedure ProcessApPort;
var
  Val18: byte;
  Val19: byte absolute Val18;
begin
  ExitAddress := PortTotal;
  for Val19 := 1 to 36 do begin
    if FaxDFlag4Buffer[Val19]<>0 then begin
      PField(FaxDFlag4Buffer[Val19])^.v(@FaxDFlag4Buffer2[Val19]);
    end;
  end;
end;
begin
  SetApPort23;
  for PortNum := 1 to 36 do begin
    FaxDFlag4Buffer[PortNum] := 0;
  end;
  PortTotal := ExitAddress;
  Slot5 := @ProcessApPort;
  DigiAddr11 := @SetApPort33;
end.
