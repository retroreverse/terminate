{ BIOS serial communications services. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApInt14;
interface
uses TTypes;
procedure iInitPort(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
procedure AllocateApInt14(var Arg; Arg2: byte; Arg3: longint);
procedure iDonePort(var Arg);
procedure RunApInt1411(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure iSetLine(Arg: pointer; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
procedure iGetLine(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
procedure iSetModem(Arg: longint; Arg2: word; Arg3: word);
procedure SetApInt14(Arg: longint; var Arg2; var Arg3);
procedure ApInt14CallDos2(Arg: pointer; var Arg2);
procedure ApInt14CallDos3(Arg: pointer; Arg2: byte);
function iCharReady(var Arg): byte;
function iTransReady(var Arg): byte;
procedure RunApInt142(Arg: longint);
procedure RunApInt1412(Arg: word; Arg2: word; Arg3: word);
procedure RunApInt1413(Arg: word; Arg2: word; Arg3: word);
procedure RunApInt1414(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure RunApInt1415(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApInt142(Arg: pointer; Arg2: word);
function GetApInt14(Arg: pointer): byte;
function GetApInt142(Arg: pointer): byte;
procedure RunApInt147(Arg: longint; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
function GetApInt143(Arg: longint): byte;
procedure RunApInt148(Arg: longint; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
function GetApInt144(Arg: longint): byte;
procedure RunApInt149(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
procedure iBufferStatus(Arg: word; Arg2: word; var Arg3; var Arg4; var Arg5; var Arg6);
procedure RunApInt1416(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApInt143;
procedure ApInt14CallDos(Arg: pointer);
implementation
uses Dos, Overlay, TermCnst, TermVars, ApPort, HeapUtil;
type
  TFields=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..77] of byte; Val3: byte); 1: (Buf191: array[0..73] of byte;
Val4: byte); 2: (Buf192: array[0..80] of byte; Val5: byte); 3: (Buf193: array[0..83] of byte; Val6: byte); 4: (
  Buf194: array[0..84] of byte; Val7: byte); 5: (Buf195: array[0..85] of byte; Val8: byte); 6: (Buf196: array[0..86] of
  byte;
Val9: byte); 7: (Buf197: array[0..87] of byte; Val10: byte); 8: (Buf198: array[0..101] of byte; Val11: byte); 9: (
  Buf199: array[0..103] of byte; Val12: byte); 10: (Buf200: array[0..104] of byte; Val13: byte); 11: (Buf201:
  array[0..99] of
byte; Val14: byte); 12: (Buf202: array[0..1] of byte; Num6: word); 13: (Buf203: array[0..92] of byte; Val15: byte); 14: (
  Buf204: array[0..88] of byte; Val16: byte); 15: (Buf205: array[0..89] of byte; Val17: byte); 16: (Buf206: array[0..90]
  of
byte; Val18: byte); 17: (Buf207: array[0..81] of byte; Val2: byte); 18: (Buf208: array[0..108] of byte; Addr: pointer);
19: (Buf209: array[0..112] of byte; Addr2: pointer); 20: (Buf210: array[0..116] of byte; Total8: longint); 21: (
  Buf211: array[0..120] of byte; Addr3: pointer); 22: (Buf212: array[0..106] of byte; Val19: byte); 23: (Buf213:
  array[0..107]
of byte; Val20: byte); 24: (Buf214: array[0..25] of byte; Total9: longint); 25: (Buf215: array[0..29] of byte;
Total10: longint); 26: (Buf216: array[0..37] of byte; Total11: longint); 27: (Buf217: array[0..3] of byte; Num7: word);
  28: (
  Buf218: array[0..5] of byte; Num8: word); 29: (Buf219: array[0..41] of byte; Total12: longint); 30: (Buf220:
  array[0..45] of
byte; Total13: longint); 31: (Buf221: array[0..53] of byte; Total14: longint); 32: (Buf222: array[0..7] of byte; Num9:
  word);
33: (Buf223: array[0..9] of byte; Num10: word); 34: (Buf224: array[0..93] of byte; Val21: byte); 35: (Buf225:
  array[0..57] of
byte; Total15: longint); 36: (Buf226: array[0..61] of byte; Total16: longint); 37: (Buf227: array[0..65] of byte;
Total17: longint) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..77] of byte; Val3: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf190: array[0..81] of byte; Val2: byte); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..82] of byte; Val22: byte); 3: (Buf193: array[0..80] of byte; Val5: byte); 4: (
  Buf194: array[0..21] of byte; Total18: longint); 5: (Buf195: array[0..95] of byte; Val23: byte); 6: (Buf196:
  array[0..96] of byte;
Val24: byte); 7: (Buf197: array[0..97] of byte; Val25: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..21] of byte; Total18: longint); 1: (Buf191: array[0..95] of byte;
Val23: byte); 2: (Buf192: array[0..96] of byte; Val24: byte); 3: (Buf193: array[0..97] of byte; Val25: byte) end;
  PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..81] of byte;
Val2: byte) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..81] of byte;
Val2: byte) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Buf190: array[0..112] of byte; Addr2: pointer); 1: (Buf191: array[0..112] of byte;
Temp2: TCallBack); 2: (Buf192: array[0..116] of byte; Total8: longint); 3: (Buf193: array[0..106] of byte; Val19: byte)
  end;
  PFields10=^TFields10;
var
  Int1FlagWord: word absolute Int1Flag;
  Int1FlagView: TByteArray20 absolute Int1Flag;
  FaxDFlag4Buffer: array[0..1] of longint absolute FaxDFlag4;
  DigiBufPtr: pointer absolute DigiBuf;
{ Call the Serial BIOS. }
procedure ApInt14CallDos(Arg: pointer);
begin
  with PFields(Arg)^ do begin
    Int1Flag2 := 3;
    Int1Num := Temp;
    intr(20, Registers(Int1FlagView));
    Val := Int1Flag;
    Val2 := Int1Flag2;
  end;
end;
{ Install the service routine. }
procedure AllocateApInt14(var Arg; Arg2: byte; Arg3: longint);
var
  Val26: byte;
  Val27: byte absolute Val26;
  Val28: byte;
  Val29: byte absolute Val28;
begin
  PortResult := 0;
  if shortint(Arg2)>3 then begin
    PortResult := 8900;
  end else begin
    if TryGetMem(Arg, 137)=0 then begin
      PortResult := 8;
    end else begin
      with PFields2(pointer(Arg))^ do begin
        Val27 := 0;
        Val29 := 5;
        while (Val27=0) and (Val29<=36) do begin
          if FaxDFlag4Buffer[Val29]=0 then begin
            Val3 := Val29;
            FaxDFlag4Buffer[Val29] := longint(Arg);
            Val27 := 1;
          end else begin
            inc(Val29);
          end;
        end;
        if Val27=0 then begin
          ReleaseMem(Arg, 137);
          PortResult := 2900;
        end else begin
          Val4 := Arg2;
          Val5 := 0;
          Val6 := 0;
          Val7 := 0;
          Val8 := 0;
          Val9 := DigiFlag;
          Val10 := DigiFlag2;
          Val11 := 0;
          Val12 := 0;
          Val13 := 0;
          Val14 := 0;
          Num6 := EngNum3;
          Val15 := 0;
          Val16 := 0;
          Val17 := 1;
          Val18 := 0;
          Val2 := 0;
          Addr := @iDonePort;
          Addr2 := @RunApPort2;
          Total8 := 0;
          Addr3 := @NoAbortProc;
          Val19 := 0;
          Val20 := 0;
          Total9 := 0;
          Total10 := 0;
          Total11 := 0;
          Num7 := 65535;
          Num8 := 0;
          Total12 := 0;
          Total13 := 0;
          Total14 := 0;
          Num9 := 65535;
          Num10 := 0;
          Val21 := 0;
          Total15 := 0;
          Total16 := 0;
          Total17 := 0;
        end;
      end;
    end;
  end;
end;
{ Init port. }
procedure iInitPort(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
begin
  PortResult := 0;
  AllocateApInt14(Arg, Arg2, Arg7);
  if PortResult<>0 then begin
    exit;
  end;
  with PFields3(pointer(Arg))^ do begin
    iSetLine(pointer(Arg), Arg3, Arg4, Arg5, Arg6);
    if PortResult<>0 then begin
      ReleaseMem(Arg, 137);
      FaxDFlag4Buffer[Val3] := 0;
    end;
  end;
end;
{ Done port. }
procedure iDonePort(var Arg);
begin
  PortResult := 0;
  FaxDFlag4Buffer[POctetAt78(longint(Arg))^.v] := 0;
  ReleaseMem(Arg, 137);
  longint(Arg) := 0;
end;
{ Run ap int. }
procedure RunApInt1411(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Call the Serial BIOS. }
procedure iSetLine(Arg: pointer; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
var
  Val26: byte;
  Val27: byte absolute Val26;
  Val28: byte;
  Val29: byte absolute Val28;
  Val30: byte;
  Val31: byte absolute Val30;
  Val32: byte;
  Val33: byte absolute Val32;
  Buf228: array[1..2] of byte;
  Num11: word absolute Buf228;
begin
  PortResult := 0;
  Int1Flag2 := 0;
  case TWordView(Arg2).v of
    110: begin
      Val27 := 0;
    end;
    150: begin
      Val27 := 1;
    end;
    300: begin
      Val27 := 2;
    end;
    600: begin
      Val27 := 3;
    end;
    1200: begin
      Val27 := 4;
    end;
    2400: begin
      Val27 := 5;
    end;
    4800: begin
      Val27 := 6;
    end;
    9600: begin
      Val27 := 7;
    end;
    else begin
      SetApInt142(Arg, 8903);
      exit;
    end;
  end;
  case Arg3 of
    0: begin
      Val29 := 0;
    end;
    1: begin
      Val29 := 1;
    end;
    2: begin
      Val29 := 3;
    end;
    else begin
      SetApInt142(Arg, 8907);
      exit;
    end;
  end;
  Val33 := shortint(Arg5) - 1;
  Val31 := shortint(Arg4) - 5;
  Int1Flag := Val31 + (((Val27 shl 5) + (Val29 shl 3)) + (Val33 shl 2));
  Int1Num := shortint((POctetAt74(longint(Arg))^.v) and 7);
  Num11 := Int1FlagWord;
  intr(20, Registers(Int1FlagView));
  with PFields4(Arg)^ do begin
    Val2 := Int1Flag2;
    Val := Int1Flag;
    Val22 := 0;
    Val5 := 0;
    Total18 := Arg2;
    Val23 := Arg3;
    Val24 := Arg4;
    Val25 := Arg5;
  end;
end;
{ Get line. }
procedure iGetLine(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
begin
  with PFields5(Arg)^ do begin
    if Arg6=0 then begin
      longint(Arg2) := Total18;
      byte(Arg3) := Val23;
      byte(Arg4) := Val24;
      byte(Arg5) := Val25;
    end else begin
      longint(Arg2) := 0;
      byte(Arg4) := 5;
      byte(Arg5) := 1;
      SetApInt142(Arg, 18911);
    end;
  end;
end;
{ Set modem. }
procedure iSetModem(Arg: longint; Arg2: word; Arg3: word);
begin
  SetApInt142(pointer(Arg), 18911);
end;
{ Set ap int. }
procedure SetApInt14(Arg: longint; var Arg2; var Arg3);
begin
  SetApInt142(pointer(Arg), 18911);
  byte(Arg2) := 0;
  byte(Arg3) := 0;
end;
{ Call the Serial BIOS. }
procedure ApInt14CallDos2(Arg: pointer; var Arg2);
begin
  PortResult := 0;
  with PFields6(Arg)^ do begin
    Int1Flag2 := 2;
    Int1Num := Temp;
    intr(20, Registers(Int1FlagView));
    if (Int1Flag2 and 128)=128 then begin
      byte(Arg2) := 255;
      SetApInt142(Arg, 12923);
    end else begin
      byte(Arg2) := Int1Flag;
      Val2 := Int1Flag2;
      if (Val2 and 14)<>0 then begin
        SetApInt142(Arg, 12911);
      end;
    end;
  end;
end;
{ Call the Serial BIOS. }
procedure ApInt14CallDos3(Arg: pointer; Arg2: byte);
begin
  PortResult := 0;
  with PFields7(Arg)^ do begin
    Int1Flag := Arg2;
    Int1Flag2 := 1;
    Int1Num := Temp;
    intr(20, Registers(Int1FlagView));
    if (Int1Flag2 and 128)=128 then begin
      SetApInt142(Arg, 12910);
    end else begin
      Val2 := Int1Flag2;
    end;
  end;
end;
{ Call the Serial BIOS. }
function iCharReady(var Arg): byte;
var
  Val34: byte;
  Buf229: array[1..12] of byte;
  Val35: byte;
  Num12: word absolute Val35;
  Buf230: array[1..5] of byte;
  Val36: byte absolute Buf230;
  Val37: byte;
  Val38: byte absolute Val37;
  Temp3: TByteArray20 absolute Val37;
begin
  with TFields8(Arg) do begin
    Val36 := 3;
    Num12 := Temp;
    intr(20, Registers(Temp3));
    Val := Val38;
    Val2 := Val36;
  end;
  iCharReady := byte(odd(Val36));
end;
{ Call the Serial BIOS. }
function iTransReady(var Arg): byte;
begin
  with TFields9(Arg) do begin
    Int1Flag2 := 3;
    Int1Num := Temp;
    intr(20, Registers(Int1FlagView));
    Val := Int1Flag;
    Val2 := Int1Flag2;
  end;
  iTransReady := byte((Int1Flag2 and 64)=64);
end;
{ Run ap int. }
procedure RunApInt142(Arg: longint);
begin
  SetApInt142(pointer(Arg), 18911);
end;
{ Run ap int. }
procedure RunApInt1412(Arg: word; Arg2: word; Arg3: word);
begin
end;
{ Run ap int. }
procedure RunApInt1413(Arg: word; Arg2: word; Arg3: word);
begin
end;
{ Run ap int. }
procedure RunApInt1414(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Run ap int. }
procedure RunApInt1415(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Set ap int. }
procedure SetApInt142(Arg: pointer; Arg2: word);
begin
  PortResult := Arg2;
  with PFields10(Arg)^ do begin
    if @RunApPort2<>Addr2 then begin
      Temp2(Total8, @Arg2);
      if Val19<>0 then begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;
{ Get ap int. }
function GetApInt14(Arg: pointer): byte;
begin
  ApInt14CallDos(Arg);
  GetApInt14 := POctetAt82(longint(Arg))^.v;
end;
{ Get ap int. }
function GetApInt142(Arg: pointer): byte;
begin
  ApInt14CallDos(Arg);
  GetApInt142 := POctetAt80(longint(Arg))^.v;
end;
{ Run ap int. }
procedure RunApInt147(Arg: longint; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
begin
  SetApInt142(pointer(Arg), 18911);
end;
{ Get ap int. }
function GetApInt143(Arg: longint): byte;
begin
  SetApInt142(pointer(Arg), 18911);
  GetApInt143 := 0;
end;
{ Run ap int. }
procedure RunApInt148(Arg: longint; Arg2: word; Arg3: word; Arg4: word; Arg5: word);
begin
  SetApInt142(pointer(Arg), 18911);
end;
{ Get ap int. }
function GetApInt144(Arg: longint): byte;
begin
  SetApInt142(pointer(Arg), 18911);
  GetApInt144 := 0;
end;
{ Run ap int. }
procedure RunApInt149(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
begin
  SetApInt142(pointer(Arg), 18911);
end;
{ Buffer status. }
procedure iBufferStatus(Arg: word; Arg2: word; var Arg3; var Arg4; var Arg5; var Arg6);
begin
  word(Arg3) := 65535;
  word(Arg4) := 65535;
  word(Arg5) := 0;
  word(Arg6) := 0;
end;
{ Run ap int. }
procedure RunApInt1416(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Install the service routine. }
procedure SetApInt143;
begin
  IrqPAddr := @iInitPort;
  DigiBufPtr := @AllocateApInt14;
  IrqPAddr2 := @iDonePort;
  EngAddr10 := @iSetLine;
  FaxCAddr := @iGetLine;
  FaxCAddr2 := @iSetModem;
  EngAddr11 := @SetApInt14;
  InfoAddr := @ApInt14CallDos2;
  UIAddr2 := @ApInt14CallDos3;
  UIAddr3 := @iCharReady;
  DigiAddr := @iTransReady;
  KeysAddr := @RunApInt142;
  MainAddr := @RunApInt1412;
  MainAddr2 := @RunApInt1413;
  MainAddr3 := @RunApInt1414;
  MainAddr4 := @RunApInt1415;
  FaxCAddr3 := @SetApInt142;
  DigiAddr2 := @GetApInt14;
  DigiAddr3 := @GetApInt142;
  DigiAddr4 := @RunApInt147;
  DigiAddr5 := @GetApInt143;
  DigiAddr6 := @RunApInt148;
  DigiAddr7 := @GetApInt144;
  DigiAddr8 := @RunApInt149;
  DigiAddr9 := @iBufferStatus;
  DigiAddr10 := @RunApInt1416;
  UartAddr6 := @RunApInt1411;
end;
begin
  DigiAddr11 := @ApInt14CallDos3;
end.
