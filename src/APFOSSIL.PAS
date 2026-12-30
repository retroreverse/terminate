{ FOSSIL communications services. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApFossil;
interface
uses TTypes;
procedure fInitPort(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
procedure AllocateApFossil(var Arg; Arg2: byte; Arg3: longint);
procedure fDonePort(var Arg);
procedure SetApFossil11(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure fSetLine(Arg: pointer; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
procedure DispatchApFossil(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
procedure SetApFossil12(var Arg; Arg2: byte; Arg3: byte);
procedure SetApFossil5(Arg: longint; var Arg2; var Arg3);
procedure fGetChar(Arg: longint; var Arg2);
procedure fPutChar(Arg: longint; Arg2: byte);
function fCharReady(Arg: pointer): byte;
function fTransReady(var Arg): byte;
procedure RunApFossil(Arg: longint);
procedure RunApFossil7(Arg: word; Arg2: word; Arg3: word);
procedure RunApFossil8(Arg: word; Arg2: word; Arg3: word);
procedure RunApFossil9(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure RunApFossil10(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApFossil6(Arg: pointer; Arg2: word);
function GetApFossil2(Arg: pointer): byte;
function GetApFossil3(Arg: pointer): byte;
procedure RunApFossil11(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
function GetApFossil4(var Arg): byte;
procedure SetApFossil8(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
function GetApFossil5(var Arg): byte;
procedure RunApFossil6(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
procedure SetApFossil9(Arg: longint; var Arg2; var Arg3; var Arg4; var Arg5);
procedure fBufferFlush(var Arg; Arg2: byte; Arg3: byte);
procedure SetApFossil10;
procedure ApFossilCallDos2(var Arg);
procedure SetApFossil(Arg: pointer);
procedure ApFossilClearBuffer(Arg: pointer; var Arg2);
function GetApFossil(Arg: longint; var Arg2): byte;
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
Total17: longint); 38: (Buf228: array[0..21] of byte; Val22: byte); 39: (Buf229: array[0..95] of byte; Val23: byte); 40: (
  Buf230: array[0..96] of byte; Val24: byte); 41: (Buf231: array[0..97] of byte; Val25: byte) end;
  PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..77] of byte; Val3: byte); 1: (Buf191: array[0..1] of byte; Num6: word)
end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf190: array[0..21] of byte; Total18: longint); 1: (Buf191: array[0..95] of byte;
Val23: byte); 2: (Buf192: array[0..96] of byte; Val24: byte); 3: (Buf193: array[0..97] of byte; Val25: byte) end;
  PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..21] of byte; Total18: longint); 1: (Buf191: array[0..95] of byte;
Val23: byte); 2: (Buf192: array[0..96] of byte; Val24: byte); 3: (Buf193: array[0..97] of byte; Val25: byte) end;
  PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..80] of byte;
Val5: byte) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..81] of byte;
Val2: byte) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf190: array[0..112] of byte; Addr2: pointer); 1: (Buf191: array[0..112] of byte;
Temp2: TCallBack); 2: (Buf192: array[0..116] of byte; Total8: longint); 3: (Buf193: array[0..106] of byte; Val19: byte)
  end;
  PFields11=^TFields11;
  TFields12=record case byte of 0: (Buf190: array[0..83] of byte; Val6: byte) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf232: array[0..73] of byte; Temp3: shortint); 1: (Buf233: array[0..103] of byte;
Val26: byte) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..103] of byte;
Val12: byte); 2: (Buf192: array[0..83] of byte; Val6: byte) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf190: array[0..1] of byte; Num6: word) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint) end; PFields16=^TFields16;
var
  FossFlag3Word: word absolute FossFlag3;
  FaxDFlag4Buffer: array[0..1] of longint absolute FaxDFlag4;
  DigiBufPtr: pointer absolute DigiBuf;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Call the Serial BIOS. }
procedure ApFossilCallDos2(var Arg);
begin
  intr(20, Registers(TByteArray20(Arg)));
end;
{ Set the FOSSIL driver. }
procedure SetApFossil(Arg: pointer);
begin
  with PFields(Arg)^ do begin
    FossFlag4 := 3;
    FossNum3 := Temp;
    ApFossilCallDos2(FossFlag3);
    Val := FossFlag3 and FossFlag2;
    Val2 := FossFlag4 and FossFlag;
  end;
end;
{ Initialise the work area. }
procedure ApFossilClearBuffer(Arg: pointer; var Arg2);
begin
  fillchar(Arg2, 21, 255);
  FossNum5 := seg(Arg2);
  FossNum4 := ofs(Arg2);
  FossFlag4 := 27;
  FossNum2 := 21;
  FossNum3 := PFieldAt74(longint(Arg))^.v;
  ApFossilCallDos2(FossFlag3);
end;
{ Install the service routine. }
procedure AllocateApFossil(var Arg; Arg2: byte; Arg3: longint);
var
  Val27: byte;
  Val28: byte absolute Val27;
  Val29: byte;
  Val30: byte absolute Val29;
begin
  PortResult := 0;
  FossFlag4 := 4;
  FossNum := 0;
  FossNum3 := shortint(Arg2);
  ApFossilCallDos2(FossFlag3);
  if FossFlag3Word<>6484 then begin
    PortResult := 2950;
  end else begin
    if TryGetMem(Arg, 137)=0 then begin
      PortResult := 8;
    end else begin
      with PFields2(pointer(Arg))^ do begin
        Val28 := 0;
        Val30 := 5;
        while (Val28=0) and (Val30<=36) do begin
          if FaxDFlag4Buffer[Val30]=0 then begin
            Val3 := Val30;
            FaxDFlag4Buffer[Val30] := longint(Arg);
            Val28 := 1;
          end else begin
            inc(Val30);
          end;
        end;
        if Val28=0 then begin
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
          Num6 := EngNum3 + EngNum2;
          Val15 := 0;
          Val16 := 0;
          Val17 := 1;
          Val18 := 0;
          Val2 := 0;
          Addr := @fDonePort;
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
          DispatchApFossil(pointer(Arg), Val22, Val23, Val24, Val25, 1);
        end;
      end;
    end;
  end;
end;
{ Init port. }
procedure fInitPort(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
begin
  PortResult := 0;
  AllocateApFossil(Arg, Arg2, Arg7);
  if PortResult<>0 then begin
    exit;
  end;
  with PFields3(pointer(Arg))^ do begin
    fSetLine(pointer(Arg), Arg3, Arg4, Arg5, Arg6);
    if PortResult<>0 then begin
      ReleaseMem(Arg, 137);
      FaxDFlag4Buffer[Val3] := 0;
    end;
    Num6 := Arg8;
  end;
end;
{ Done port. }
procedure fDonePort(var Arg);
var
  Val29: array[1..2] of byte;
  Num11: word absolute Val29;
begin
  PortResult := 0;
  if longint(Arg)=0 then begin
    exit;
  end;
  Num11 := POctetAt78(longint(Arg))^.v;
  FossFlag4 := 5;
  FossNum3 := PFieldAt74(longint(Arg))^.v;
  ApFossilCallDos2(FossFlag3);
  ReleaseMem(Arg, 137);
  longint(Arg) := 0;
  FaxDFlag4Buffer[Num11] := 0;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil11(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
  PortResult := 18911;
end;
{ Return the FOSSIL driver. }
function GetApFossil(Arg: longint; var Arg2): byte;
begin
  GetApFossil := 1;
  case word(Arg div 10) of
    30: begin
      byte(Arg2) := 2;
    end;
    60: begin
      byte(Arg2) := 3;
    end;
    120: begin
      byte(Arg2) := 4;
    end;
    240: begin
      byte(Arg2) := 5;
    end;
    480: begin
      byte(Arg2) := 6;
    end;
    960: begin
      byte(Arg2) := 7;
    end;
    1920: begin
      byte(Arg2) := 0;
    end;
    3840: begin
      byte(Arg2) := 1;
    end;
    else begin
      byte(Arg2) := 0;
      GetApFossil := 0;
    end;
  end;
end;
{ Set line. }
procedure fSetLine(Arg: pointer; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
var
  Val27: byte;
  Val28: byte absolute Val27;
  Val29: byte;
  Val30: byte absolute Val29;
  Val31: byte;
  Val32: byte absolute Val31;
  Val33: byte;
  Val34: byte absolute Val33;
  Buf234: array[1..2] of byte;
  Num12: word absolute Buf234;
begin
  PortResult := 0;
  FossFlag4 := 0;
  if Arg2=0 then begin
    if (GetApFossil(PLongAt22(longint(Arg))^.v, Val28))<>0 then begin
    end;
  end else begin
    if GetApFossil(Arg2, Val28)=0 then begin
      SetApFossil6(Arg, 8903);
      exit;
    end;
  end;
  case Arg3 of
    0: begin
      Val30 := 0;
    end;
    1: begin
      Val30 := 1;
    end;
    2: begin
      Val30 := 3;
    end;
    else begin
      SetApFossil6(Arg, 8907);
      exit;
    end;
  end;
  Val34 := shortint(Arg5) - 1;
  Val32 := shortint(Arg4) - 5;
  FossFlag3 := Val32 + (((Val28 shl 5) + (Val30 shl 3)) + (Val34 shl 2));
  FossNum3 := shortint((POctetAt74(longint(Arg))^.v) and 7);
  Num12 := FossFlag3Word;
  ApFossilCallDos2(FossFlag3);
  if Num12=FossFlag3Word then begin
    SetApFossil6(Arg, 8900);
  end else begin
    with PFields4(Arg)^ do begin
      if Arg2<>0 then begin
        Total18 := Arg2;
      end;
      Val23 := Arg3;
      Val24 := Arg4;
      Val25 := Arg5;
    end;
  end;
end;
{ Dispatch the FOSSIL driver. }
procedure DispatchApFossil(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
var
  Buf235: array[1..2] of byte;
  Val31: byte;
  Val32: byte absolute Val31;
  Val35: byte;
  Val36: array[1..16] of byte;
  Val37: byte;
  Val38: byte absolute Val37;
begin
  with PFields5(Arg)^ do begin
    if Arg6=0 then begin
      longint(Arg2) := Total18;
      byte(Arg3) := Val23;
      byte(Arg4) := Val24;
      byte(Arg5) := Val25;
    end else begin
      ApFossilClearBuffer(Arg, Val38);
      case Val32 shr 5 of
        2: begin
          longint(Arg2) := 300;
        end;
        3: begin
          longint(Arg2) := 600;
        end;
        4: begin
          longint(Arg2) := 1200;
        end;
        5: begin
          longint(Arg2) := 2400;
        end;
        6: begin
          longint(Arg2) := 4800;
        end;
        7: begin
          longint(Arg2) := 9600;
        end;
        0: begin
          longint(Arg2) := 19200;
        end;
        1: begin
          longint(Arg2) := 38400;
        end;
      end;
      byte(Arg3) := 0;
      byte(Arg4) := 8;
      byte(Arg5) := 1;
    end;
  end;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil12(var Arg; Arg2: byte; Arg3: byte);
begin
  with TFields6(Arg) do begin
    FossFlag4 := 6;
    FossFlag3 := Arg2;
    FossNum3 := Temp;
    ApFossilCallDos2(FossFlag3);
    if Arg2<>0 then begin
      Val5 := Val5 or 1;
    end else begin
      Val5 := Val5 and 254;
    end;
    if Arg3<>0 then begin
      Val5 := Val5 or 2;
    end else begin
      Val5 := Val5 and 253;
    end;
  end;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil5(Arg: longint; var Arg2; var Arg3);
begin
  SetApFossil6(pointer(Arg), 18911);
  byte(Arg2) := 0;
  byte(Arg3) := 0;
end;
{ Get char. }
procedure fGetChar(Arg: longint; var Arg2);
begin
  PortResult := 0;
  with PFields7(pointer(Arg))^ do begin
    if (fCharReady(pointer(Arg)))<>0 then begin
      FossFlag4 := 2;
      FossNum3 := Temp;
      ApFossilCallDos2(FossFlag3);
      if (FossFlag4 and 7)=7 then begin
        byte(Arg2) := 255;
        SetApFossil6(pointer(Arg), 12923);
      end else begin
        byte(Arg2) := FossFlag3;
        Val2 := FossFlag4 and FossFlag;
      end;
    end else begin
      SetApFossil6(pointer(Arg), 12922);
    end;
  end;
end;
{ Put char. }
procedure fPutChar(Arg: longint; Arg2: byte);
begin
  PortResult := 0;
  with PFields8(pointer(Arg))^ do begin
    FossFlag3 := Arg2;
    if FlagIsSet(FossNum6, 8192)<>0 then begin
      FossFlag4 := 1;
    end else begin
      FossFlag4 := 11;
    end;
    FossNum3 := Temp;
    ApFossilCallDos2(FossFlag3);
    if (FlagIsSet(FossNum6, 8192)=0) and (FossFlag3Word=0) then begin
      SetApFossil6(pointer(Arg), 12921);
    end else begin
      Val := FossFlag3 and FossFlag2;
      Val2 := FossFlag4 and FossFlag;
    end;
  end;
end;
{ Char ready. }
function fCharReady(Arg: pointer): byte;
begin
  with PFields9(Arg)^ do begin
    FossFlag4 := 3;
    FossNum3 := Temp;
    ApFossilCallDos2(FossFlag3);
    Val := FossFlag3 and FossFlag2;
    Val2 := FossFlag4 and FossFlag;
  end;
  fCharReady := byte(odd(FossFlag4));
end;
{ Trans ready. }
function fTransReady(var Arg): byte;
begin
  with TFields10(Arg) do begin
    FossFlag4 := 3;
    FossNum3 := Temp;
    ApFossilCallDos2(FossFlag3);
    Val := FossFlag3 and FossFlag2;
    Val2 := FossFlag4 and FossFlag;
  end;
  fTransReady := byte((FossFlag4 and 32)=32);
end;
{ Call the FOSSIL driver. }
procedure RunApFossil(Arg: longint);
begin
  SetApFossil6(pointer(Arg), 18911);
end;
{ Call the FOSSIL driver. }
procedure RunApFossil7(Arg: word; Arg2: word; Arg3: word);
begin
end;
{ Call the FOSSIL driver. }
procedure RunApFossil8(Arg: word; Arg2: word; Arg3: word);
begin
end;
{ Call the FOSSIL driver. }
procedure RunApFossil9(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Call the FOSSIL driver. }
procedure RunApFossil10(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Set the FOSSIL driver. }
procedure SetApFossil6(Arg: pointer; Arg2: word);
begin
  PortResult := Arg2;
  with PFields11(Arg)^ do begin
    if @RunApPort2<>Addr2 then begin
      Temp2(Total8, @Arg2);
      if Val19<>0 then begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;
{ Return the FOSSIL driver. }
function GetApFossil2(Arg: pointer): byte;
begin
  SetApFossil(Arg);
  GetApFossil2 := POctetAt82(longint(Arg))^.v;
end;
{ Return the FOSSIL driver. }
function GetApFossil3(Arg: pointer): byte;
begin
  SetApFossil(Arg);
  GetApFossil3 := POctetAt80(longint(Arg))^.v;
end;
{ Call the FOSSIL driver. }
procedure RunApFossil11(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
  { Set the FOSSIL driver. }
  procedure SetApFossil13(var Temp4);
  begin
    with PFields12(pointer(Arg))^ do begin
      if FlagIsSet(Val6, 2)<>0 then begin
        byte(Temp4) := byte(Temp4) or 1;
      end;
      if FlagIsSet(Val6, 1)<>0 then begin
        byte(Temp4) := byte(Temp4) or 8;
      end;
    end;
  end;
begin
  PortResult := 0;
  with PFields13(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      if (Arg5 and 10)<>10 then begin
        SetApFossil6(pointer(Arg), 8904);
        exit;
      end;
      FossFlag4 := 15;
      FossFlag3 := 2;
      SetApFossil13(FossFlag3);
      FossNum3 := Temp3;
      ApFossilCallDos2(FossFlag3);
      Val26 := 1;
    end else begin
      FossFlag4 := 15;
      FossFlag3 := 0;
      SetApFossil13(FossFlag3);
      FossNum3 := Temp3;
      ApFossilCallDos2(FossFlag3);
      Val26 := 0;
    end;
  end;
end;
{ Return the FOSSIL driver. }
function GetApFossil4(var Arg): byte;
var
  Arg9: array[1..4] of byte;
begin
  if (TOctetAt104(Arg).v)=1 then begin
    GetApFossil4 := 1;
  end else begin
    GetApFossil4 := 0;
  end;
end;
{ Set the FOSSIL driver. }
procedure SetApFossil8(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
begin
  PortResult := 0;
  with PFields14(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      if FlagIsSet(Arg5, 2)<>0 then begin
        FossFlag3 := 1;
      end else begin
        FossFlag3 := 0;
      end;
      if FlagIsSet(Arg5, 1)<>0 then begin
        FossFlag3 := FossFlag3 or 8;
      end;
      FossFlag4 := 15;
      FossNum3 := Temp;
      if Val12=1 then begin
        FossFlag3 := FossFlag3 or 2;
      end;
      ApFossilCallDos2(FossFlag3);
      Val6 := TFieldRec(Arg5).v;
    end else begin
      FossFlag4 := 15;
      FossFlag3 := 0;
      if Val12=1 then begin
        FossFlag3 := FossFlag3 or 2;
      end;
      FossNum3 := Temp;
      ApFossilCallDos2(FossFlag3);
      Val6 := 0;
    end;
  end;
end;
{ Return the FOSSIL driver. }
function GetApFossil5(var Arg): byte;
var
  Arg9: array[1..4] of byte;
begin
  if (TOctetAt84(Arg).v)<>0 then begin
    GetApFossil5 := 1;
  end else begin
    GetApFossil5 := 0;
  end;
end;
{ Call the FOSSIL driver. }
procedure RunApFossil6(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
begin
  SetApFossil6(pointer(Arg), 18911);
end;
{ Set the FOSSIL driver. }
procedure SetApFossil9(Arg: longint; var Arg2; var Arg3; var Arg4; var Arg5);
var
  Buf235: array[1..6] of byte;
  Val39: byte;
  Num13: word absolute Val39;
  Val35: byte;
  Val40: byte;
  Num14: word absolute Val40;
  Val36: byte;
  Val41: byte;
  Num15: word absolute Val41;
  Val42: byte;
  Val43: byte;
  Num16: word absolute Val43;
  Val44: byte;
  Buf236: array[1..6] of byte;
  Val37: byte;
  Val38: byte absolute Val37;
  Val45: byte;
  Val46: byte;
  Num17: word absolute Val46;
  Val47: byte;
  Val48: byte;
  Num18: word absolute Val48;
  Val49: byte;
  Buf237: array[1..2] of byte;
  Val50: byte;
  Num19: word absolute Val50;
begin
  ApFossilClearBuffer(pointer(Arg), Val38);
  with PFields15(pointer(Arg))^ do begin
    word(Arg2) := Num15;
    if (Num6 and 16384)=16384 then begin
      Num18 := Num13;
      if (FlagIsSet(Num6, 32768)<>0) and ((Num14 - 1)=Num18) then begin
        Num18 := Num14;
      end;
      word(Arg3) := Num18;
    end else begin
      if Num14=0 then begin
        word(Arg3) := 65535;
      end else begin
        Num19 := (longint(Num13) * 100) div Num14;
        if Num19>90 then begin
          word(Arg3) := 65535;
        end else begin
          word(Arg3) := 0;
        end;
      end;
    end;
    word(Arg4) := Num16 - Num15;
    Num17 := Num14 - Num13;
    if (FlagIsSet(Num6, 32768)<>0) and (Num17=1) then begin
      Num17 := 0;
    end;
  end;
  word(Arg5) := Num17;
end;
{ Buffer flush. }
procedure fBufferFlush(var Arg; Arg2: byte; Arg3: byte);
begin
  with TFields16(Arg) do begin
    if Arg2<>0 then begin
      FossFlag4 := 10;
      FossNum3 := Temp;
      ApFossilCallDos2(FossFlag3);
    end;
    if Arg3<>0 then begin
      FossFlag4 := 9;
      FossNum3 := Temp;
      ApFossilCallDos2(FossFlag3);
    end;
  end;
end;
{ Install the service routine. }
procedure SetApFossil10;
begin
  IrqPAddr := @fInitPort;
  DigiBufPtr := @AllocateApFossil;
  IrqPAddr2 := @fDonePort;
  EngAddr10 := @fSetLine;
  FaxCAddr := @DispatchApFossil;
  FaxCAddr2 := @SetApFossil12;
  EngAddr11 := @SetApFossil5;
  InfoAddr := @fGetChar;
  UIAddr2 := @fPutChar;
  UIAddr3 := @fCharReady;
  DigiAddr := @fTransReady;
  KeysAddr := @RunApFossil;
  MainAddr := @RunApFossil7;
  MainAddr2 := @RunApFossil8;
  MainAddr3 := @RunApFossil9;
  MainAddr4 := @RunApFossil10;
  FaxCAddr3 := @SetApFossil6;
  DigiAddr2 := @GetApFossil2;
  DigiAddr3 := @GetApFossil3;
  DigiAddr4 := @RunApFossil11;
  DigiAddr5 := @GetApFossil4;
  DigiAddr6 := @SetApFossil8;
  DigiAddr7 := @GetApFossil5;
  DigiAddr8 := @RunApFossil6;
  DigiAddr9 := @SetApFossil9;
  DigiAddr10 := @fBufferFlush;
  UartAddr6 := @SetApFossil11;
end;
begin
  DigiAddr11 := @fPutChar;
end.
