{ Communications driver dispatch. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ApPort;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function IsPS2: boolean;
function ComNameString(Arg: byte): string;
function GetApPort7: boolean;
procedure RunApPort(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort23;
procedure SetApPort(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer; Arg11:
  integer; Arg2: integer;
  Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort2(Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort3(Arg4: integer; Arg: integer);
procedure SetApPort4(Arg9: integer; Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg:
  integer);
procedure SetApPort5(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer; Arg11:
  integer; Arg2: integer;
  Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort6(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort7(Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort8(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort9(Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort10(Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort11(Arg4: integer; Arg: integer);
function GetApPort(Arg4: integer; Arg: integer): boolean;
function GetApPort2(Arg4: integer; Arg: integer): boolean;
procedure SetApPort12(Arg4: integer; Arg: integer);
procedure SetApPort13(Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort14(Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort15(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort16(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
function GetApPort3(Arg4: integer; Arg: integer): boolean;
function GetApPort4(Arg4: integer; Arg: integer): boolean;
procedure SetApPort17(Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
function GetApPort5(Arg4: integer; Arg: integer): boolean;
procedure SetApPort18(Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
function GetApPort6(Arg4: integer; Arg: integer): boolean;
procedure SetApPort19(Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort20(Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer; Arg11: integer; Arg2:
  integer; Arg3: integer;
  Arg4: integer; Arg: integer);
procedure SetApPort21(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure SetApPort22(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
procedure ProcessApPort;
implementation
uses ApMisc;
type
  NvQ=procedure(var Arg12);
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Filler: array[1..108] of byte; Temp: NvQ) end;
  TVariantFieldRec=record case word of 0: (Filler2: array[1..2] of byte; ItemValue: byte);
    1: (Filler3: array[1..3] of byte; ItemValue2: byte) end;
  TVariantFieldRec2=record case word of 0: (Idx: integer);
    1: (Addr: pointer);
    2: (Buf2: array[1..4] of byte);
    3: (Filler4: array[1..2] of byte; Idx2: integer) end;
  TVariantFieldRec3=record case word of 0: (Num7: word);
    1: (Temp2: TByteArray20);
    2: (Buf3: array[1..20] of byte);
    3: (Filler5: array[1..2] of byte; Idx3: integer);
    4: (Filler6: array[1..16] of byte; Idx4: integer);
    5: (Filler7: array[1..18] of byte; Val: byte) end;
  POctet=^byte;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
var
  PortNumBuffer2: array[0..16379] of TBlock4 absolute PortNum;
  PortNumBuffer: array[0..16379] of longint absolute PortNum;
  PortNumBuffer3: array[0..16379] of pointer absolute PortNum;
  ParityOptionsValue: byte absolute ParityOptions;
  VideoPageFlagsIndex: integer absolute VideoPageFlags;
  PortNum2Index: integer absolute PortNum2;
  DigiNum3Index: integer absolute DigiNum3;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  PortLongCount: longint absolute PortLong;
  Addr2: pointer absolute ExitProc;
  IrqPLongPtr: pointer absolute IrqPLong;
  DigiNum2Ptr: pointer absolute DigiNum2;
  IrqPLong2Ptr: pointer absolute IrqPLong2;
  UtilLong10Ptr: pointer absolute UtilLong10;
  DigiLongPtr: pointer absolute DigiLong;
  UtilLong11Ptr: pointer absolute UtilLong11;
  UtilLong12Ptr: pointer absolute UtilLong12;
  RegFLongPtr: pointer absolute RegFLong;
  UartLong7Ptr: pointer absolute UartLong7;
  UILongPtr: pointer absolute UILong;
  UartLong8Ptr: pointer absolute UartLong8;
  UILong2Ptr: pointer absolute UILong2;
  DigiLong2Ptr: pointer absolute DigiLong2;
  KeysLong2Ptr: pointer absolute KeysLong2;
  MainLongPtr: pointer absolute MainLong;
  MainLong2Ptr: pointer absolute MainLong2;
  MainLong3Ptr: pointer absolute MainLong3;
  MainLong4Ptr: pointer absolute MainLong4;
  DigiLong4Ptr: pointer absolute DigiLong4;
  DigiLong5Ptr: pointer absolute DigiLong5;
  ComLong2Ptr: pointer absolute ComLong2;
  DigiLong6Ptr: pointer absolute DigiLong6;
  ComLong3Ptr: pointer absolute ComLong3;
  DigiLong7Ptr: pointer absolute DigiLong7;
  DigiLong8Ptr: pointer absolute DigiLong8;
  DigiLong9Ptr: pointer absolute DigiLong9;
  DigiLong10Ptr: pointer absolute DigiLong10;
  DigiLong11Ptr: pointer absolute DigiLong11;
  DigiLong12Ptr: pointer absolute DigiLong12;
{$F+}
{ Is p s. }
function IsPS2: boolean;
var Temp3: TVariantFieldRec2;
  Temp4: TVariantFieldRec3;
  Addr3: pointer;
begin
  IsPS2 := false;
  Addr3 := ptr(VideoPageFlagsIndex, 65534);
  if (POctet(Addr3)^>252) then exit;
  Temp4.Num7 := 49152;
  Temp4.Idx4 := 0;
  Temp4.Idx3 := 0;
  intr(21, Registers(Temp4.Temp2));
  if (((Temp4.Idx4=0) and (Temp4.Idx3=0)) or odd(Temp4.Val)) then exit;
  Temp3.Idx2 := Temp4.Idx4;
  Temp3.Idx := Temp4.Idx3;
  with PVariant(Temp3.Addr)^ do
  begin
    if ((ItemValue2 and 128)=128) then exit;
    if ((ItemValue<252) or ((ItemValue=252) and (ItemValue2>3))) then
      IsPS2 := true;
  end;
end;
{ Convert the number to text. }
function ComNameString(Arg: byte): string;
var Temp5: TStr3;
  Temp6: string absolute Temp5;
  Temp7: shortint absolute Arg;
begin
  str((Temp7 + 1), Temp5);
  ComNameString := 'COM'+Temp6;
end;
{ Call the communications driver. }
procedure RunApPort(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
end;
{ Set the communications driver. }
procedure SetApPort(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer; Arg11:
  integer; Arg2: integer;
  Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort2(Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort3(Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort4(Arg9: integer; Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg:
  integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort5(Arg5: integer; Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer; Arg11:
  integer; Arg2: integer;
  Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort6(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort7(Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort8(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort9(Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort10(Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort11(Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Return the communications driver. }
function GetApPort(Arg4: integer; Arg: integer): boolean;
begin
  DigiNum3Index := 8905;
  GetApPort := false;
end;
{ Return the communications driver. }
function GetApPort2(Arg4: integer; Arg: integer): boolean;
begin
  DigiNum3Index := 8905;
  GetApPort2 := false;
end;
{ Set the communications driver. }
procedure SetApPort12(Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort13(Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort14(Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort15(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort16(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Return the communications driver. }
function GetApPort3(Arg4: integer; Arg: integer): boolean;
begin
  DigiNum3Index := 8905;
  GetApPort3 := false;
end;
{ Return the communications driver. }
function GetApPort4(Arg4: integer; Arg: integer): boolean;
begin
  DigiNum3Index := 8905;
  GetApPort4 := false;
end;
{ Set the communications driver. }
procedure SetApPort17(Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Return the communications driver. }
function GetApPort5(Arg4: integer; Arg: integer): boolean;
begin
  DigiNum3Index := 8905;
  GetApPort5 := false;
end;
{ Set the communications driver. }
procedure SetApPort18(Arg10: integer; Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Return the communications driver. }
function GetApPort6(Arg4: integer; Arg: integer): boolean;
begin
  DigiNum3Index := 8905;
  GetApPort6 := false;
end;
{ Set the communications driver. }
procedure SetApPort19(Arg11: integer; Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort20(Arg6: integer; Arg7: integer; Arg8: integer; Arg9: integer; Arg10: integer; Arg11: integer; Arg2:
  integer; Arg3: integer;
  Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort21(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Set the communications driver. }
procedure SetApPort22(Arg2: integer; Arg3: integer; Arg4: integer; Arg: integer);
begin
  DigiNum3Index := 8905;
end;
{ Install the service routine. }
procedure SetApPort23;
begin
  IrqPLongPtr := @SetApPort;
  DigiNum2Ptr := @SetApPort2;
  IrqPLong2Ptr := @SetApPort3;
  UtilLong10Ptr := @SetApPort4;
  DigiLongPtr := @SetApPort5;
  UtilLong11Ptr := @SetApPort6;
  UtilLong12Ptr := @SetApPort7;
  RegFLongPtr := @SetApPort8;
  UartLong7Ptr := @SetApPort9;
  UILongPtr := @SetApPort10;
  UartLong8Ptr := @SetApPort11;
  UILong2Ptr := @GetApPort;
  DigiLong2Ptr := @GetApPort2;
  KeysLong2Ptr := @SetApPort12;
  MainLongPtr := @SetApPort13;
  MainLong2Ptr := @SetApPort14;
  MainLong3Ptr := @SetApPort15;
  MainLong4Ptr := @SetApPort16;
  ParityOptionsValue := 0;
  DigiLong4Ptr := @GetApPort3;
  DigiLong5Ptr := @GetApPort4;
  ComLong2Ptr := @SetApPort17;
  DigiLong6Ptr := @GetApPort5;
  ComLong3Ptr := @SetApPort18;
  DigiLong7Ptr := @GetApPort6;
  DigiLong8Ptr := @SetApPort19;
  DigiLong9Ptr := @SetApPort20;
  DigiLong10Ptr := @SetApPort21;
  DigiLong11Ptr := @SetApPort22;
end;
{ Return the communications driver. }
function GetApPort7: boolean;
begin
  GetApPort7 := false;
end;
{ Install the service routine. }
procedure ProcessApPort;
var Val2: byte;
begin
  ExitAddress := PortLongCount;
  for Val2 := 1 to 36 do
  begin
    if (PortNumBuffer[Val2]<>0) then
      PDataView(PortNumBuffer3[Val2])^.Temp(PortNumBuffer2[Val2].f);
  end;
end;
begin
  SetApPort23;
  for PortNum2Index := 1 to 36 do
    PortNumBuffer[PortNum2Index] := 0;
  PortLongCount := ExitAddress;
  Addr2 := @ProcessApPort;
  DigiLong12Ptr := @SetApPort10;
end.
