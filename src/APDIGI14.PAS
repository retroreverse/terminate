{ Digi serial communications services. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApDigi14;
interface
uses TTypes;
procedure FreeApDigi14(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
procedure AllocateApDigi14(var Arg; Arg2: byte; Arg3: longint);
procedure dDonePort(var Arg);
procedure RunApDigi146(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure DispatchApDigi14(Arg: pointer; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
procedure DispatchApDigi142(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
procedure SetApDigi147(var Arg; Arg2: byte; Arg3: byte);
procedure SetApDigi148(var Arg; var Arg2; var Arg3);
procedure SetApDigi14(Arg: pointer; var Arg2);
procedure SetApDigi142(Arg: pointer; Arg2: byte);
function GetApDigi147(var Arg): byte;
function GetApDigi148(var Arg): byte;
procedure SetApDigi149(var Arg);
procedure RunApDigi147(Arg: word; Arg2: word; Arg3: word);
procedure RunApDigi148(Arg: word; Arg2: word; Arg3: word);
procedure RunApDigi149(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure RunApDigi1410(Arg: word; Arg2: word; Arg3: word; Arg4: word);
procedure SetApDigi143(Arg: pointer; Arg2: word);
function GetApDigi142(Arg: pointer): byte;
function GetApDigi143(Arg: pointer): byte;
procedure SetApDigi1410(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
function GetApDigi144(var Arg): byte;
procedure SetApDigi1411(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
function GetApDigi145(var Arg): byte;
procedure SetApDigi1412(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
procedure SetApDigi144(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5);
procedure SetApDigi1413(Arg: pointer; Arg2: byte; Arg3: byte);
procedure SetApDigi145;
procedure ApDigi14CallDos11(var Arg);
procedure SetApDigi146(Arg: pointer);
function GetApDigi146(Arg: longint; var Arg2): byte;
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
Total17: longint); 38: (Buf228: array[0..73] of byte; Temp: shortint) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..77] of byte; Val3: byte); 1: (Buf191: array[0..1] of byte; Num6:
  word);
 2: (Buf192: array[0..73] of byte; Temp: shortint) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf190: array[0..81] of byte; Val2: byte); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..21] of byte; Total18: longint); 3: (Buf193: array[0..95] of byte; Val22: byte); 4: (
  Buf194: array[0..96] of byte; Val23: byte); 5: (Buf195: array[0..97] of byte; Val24: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..95] of byte;
Val22: byte); 2: (Buf192: array[0..97] of byte; Val24: byte); 3: (Buf193: array[0..96] of byte; Val23: byte); 4: (
  Buf194: array[0..21] of byte; Total18: longint) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..80] of byte;
Val5: byte); 2: (Buf192: array[0..81] of byte; Val2: byte); 3: (Buf193: array[0..79] of byte; Val: byte) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..81] of byte;
Val2: byte); 2: (Buf192: array[0..79] of byte; Val: byte) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..81] of byte;
Val2: byte); 2: (Buf192: array[0..88] of byte; Val16: byte) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..81] of byte;
Val2: byte); 2: (Buf192: array[0..79] of byte; Val: byte) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint); 1: (Buf191: array[0..79] of byte;
Val: byte); 2: (Buf192: array[0..81] of byte; Val2: byte) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf190: array[0..112] of byte; Addr2: pointer); 1: (Buf191: array[0..112] of byte;
Temp2: TCallBack); 2: (Buf192: array[0..116] of byte; Total8: longint); 3: (Buf193: array[0..106] of byte; Val19: byte)
  end;
  PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf190: array[0..3] of byte; Num7: word); 1: (Buf191: array[0..73] of byte;
Temp: shortint); 2: (Buf192: array[0..103] of byte; Val12: byte); 3: (Buf193: array[0..83] of byte; Val6: byte) end;
  PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf190: array[0..3] of byte; Num7: word); 1: (Buf191: array[0..7] of byte; Num9:
  word);
2: (Buf192: array[0..73] of byte; Temp: shortint); 3: (Buf193: array[0..83] of byte; Val6: byte); 4: (Buf194:
  array[0..103] of
byte; Val12: byte) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf190: array[0..73] of byte; Temp: shortint) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Val25: byte) end; PFields18=^TFields18;
var
  DigiFlag3Word: word absolute DigiFlag3;
  DigiFlag5Word: word absolute DigiFlag5;
  DigiFlag7Word: word absolute DigiFlag7;
  DigiFlag9Word: word absolute DigiFlag9;
  FaxDFlag4Buffer: array[0..1] of longint absolute FaxDFlag4;
  DigiBufPtr: pointer absolute DigiBuf;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Call the Serial BIOS. }
procedure ApDigi14CallDos11(var Arg);
begin
  intr(20, Registers(TByteArray20(Arg)));
end;
{ Set ap digi. }
procedure SetApDigi146(Arg: pointer);
begin
  with PFields(Arg)^ do begin
    DigiFlag4 := 3;
    DigiFlag9Word := Temp;
    ApDigi14CallDos11(DigiFlag3);
    Val := DigiFlag3;
    Val2 := DigiFlag4;
  end;
end;
{ Install the service routine. }
procedure AllocateApDigi14(var Arg; Arg2: byte; Arg3: longint);
var
  Val26: byte;
  Val27: byte absolute Val26;
  Buf229: byte;
  Val28: byte absolute Buf229;
  Arg9: array[1..2] of byte;
begin
  PortResult := 0;
  DigiFlag4 := 6;
  DigiFlag3 := 1;
  DigiFlag9Word := shortint(Arg2);
  DigiFlag7Word := 255;
  ApDigi14CallDos11(DigiFlag3);
  if DigiFlag7Word=255 then begin
    PortResult := 8900;
  end else begin
    if DigiFlag4=255 then begin
      PortResult := 2960;
    end;
  end;
  if PortResult=0 then begin
    if TryGetMem(Arg, 137)=0 then begin
      PortResult := 8;
    end else begin
      with PFields2(pointer(Arg))^ do begin
        Val27 := 0;
        Val28 := 5;
        while (Val27=0) and (Val28<=36) do begin
          if FaxDFlag4Buffer[Val28]=0 then begin
            Val3 := Val28;
            FaxDFlag4Buffer[Val28] := longint(Arg);
            Val27 := 1;
          end else begin
            inc(Val28);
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
          Num6 := EngNum3 or EngNum;
          Val15 := 0;
          Val16 := 0;
          Val17 := 1;
          Val18 := 0;
          Val2 := 0;
          Addr := @dDonePort;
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
          DigiFlag4 := 27;
          DigiFlag9Word := Temp;
          DigiFlag3 := 0;
          DigiFlag5Word := 0;
          ApDigi14CallDos11(DigiFlag3);
          if DigiFlag10<>255 then begin
            Num9 := DigiFlag5Word;
          end;
          DigiFlag4 := 27;
          DigiFlag9Word := Temp;
          DigiFlag3 := 1;
          ApDigi14CallDos11(DigiFlag3);
          if DigiFlag10<>255 then begin
            Num7 := DigiFlag5Word;
          end;
          DigiFlag4 := 32;
          DigiFlag9Word := Temp;
          if (DigiNum and 32768)=32768 then begin
            DigiFlag3 := 1;
          end else begin
            DigiFlag3 := 0;
          end;
          ApDigi14CallDos11(DigiFlag3);
        end;
      end;
    end;
  end;
end;
{ Free ap digi. }
procedure FreeApDigi14(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
begin
  PortResult := 0;
  AllocateApDigi14(Arg, Arg2, Arg7);
  if PortResult=0 then begin
    with PFields3(pointer(Arg))^ do begin
      DispatchApDigi14(pointer(Arg), Arg3, Arg4, Arg5, Arg6);
      if PortResult<>0 then begin
        ReleaseMem(Arg, 137);
        FaxDFlag4Buffer[Val3] := 0;
      end;
      Num6 := Arg8;
      if (Num6 and 16384)=16384 then begin
        DigiFlag4 := 30;
        DigiFlag9Word := Temp;
        DigiFlag5Word := 0;
        ApDigi14CallDos11(DigiFlag3);
      end;
    end;
  end;
end;
{ Done port. }
procedure dDonePort(var Arg);
var
  Buf229: array[1..2] of byte;
  Num11: word absolute Buf229;
begin
  PortResult := 0;
  Num11 := POctetAt78(longint(Arg))^.v;
  ReleaseMem(Arg, 137);
  longint(Arg) := 0;
  FaxDFlag4Buffer[Num11] := 0;
end;
{ Run ap digi. }
procedure RunApDigi146(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Get ap digi. }
function GetApDigi146(Arg: longint; var Arg2): byte;
begin
  GetApDigi146 := 1;
  case word(Arg div 10) of
    11: begin
      byte(Arg2) := 0;
    end;
    15: begin
      byte(Arg2) := 1;
    end;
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
      byte(Arg2) := 8;
    end;
    3840: begin
      byte(Arg2) := 9;
    end;
    5760: begin
      byte(Arg2) := 10;
    end;
    7680: begin
      byte(Arg2) := 11;
    end;
    11520: begin
      byte(Arg2) := 12;
    end;
    5: begin
      byte(Arg2) := 13;
    end;
    7: begin
      byte(Arg2) := 14;
    end;
    13: begin
      byte(Arg2) := 15;
    end;
    20: begin
      byte(Arg2) := 16;
    end;
    180: begin
      byte(Arg2) := 17;
    end;
    else begin
      byte(Arg2) := 0;
      GetApDigi146 := 0;
    end;
  end;
end;
{ Dispatch ap digi. }
procedure DispatchApDigi14(Arg: pointer; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
begin
  PortResult := 0;
  DigiFlag4 := 4;
  DigiFlag9Word := PFieldAt74(longint(Arg))^.v;
  DigiFlag3 := 0;
  case Arg3 of
    0: begin
      DigiFlag6 := 0;
    end;
    1: begin
      DigiFlag6 := 1;
    end;
    2: begin
      DigiFlag6 := 2;
    end;
    else begin
      SetApDigi143(Arg, 8904);
      exit;
    end;
  end;
  DigiFlag5 := shortint(Arg5) - 1;
  DigiFlag8 := shortint(Arg4) - 5;
  if Arg2=0 then begin
    if (GetApDigi146(PLongAt22(longint(Arg))^.v, DigiFlag7))<>0 then begin
    end;
  end else begin
    if GetApDigi146(Arg2, DigiFlag7)=0 then begin
      SetApDigi143(Arg, 8903);
      exit;
    end;
  end;
  ApDigi14CallDos11(DigiFlag3);
  if DigiFlag4=255 then begin
    SetApDigi143(Arg, 12960);
  end else begin
    with PFields4(Arg)^ do begin
      Val2 := DigiFlag4;
      Val := DigiFlag3;
      if Arg2<>0 then begin
        Total18 := Arg2;
      end;
      Val22 := Arg3;
      Val23 := Arg4;
      Val24 := Arg5;
    end;
  end;
end;
{ Dispatch ap digi. }
procedure DispatchApDigi142(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
begin
  with PFields5(Arg)^ do begin
    if Arg6<>0 then begin
      DigiFlag4 := 12;
      DigiFlag9Word := Temp;
      ApDigi14CallDos11(DigiFlag3);
      if DigiFlag4=255 then begin
        SetApDigi143(Arg, 12960);
      end else begin
        case DigiFlag6 of
          0: begin
            Val22 := 0;
          end;
          1: begin
            Val22 := 1;
          end;
          2: begin
            Val22 := 2;
          end;
        end;
        Val24 := DigiFlag5 + 1;
        Val23 := DigiFlag8 + 5;
        case DigiFlag7 of
          2: begin
            Total18 := 300;
          end;
          3: begin
            Total18 := 600;
          end;
          4: begin
            Total18 := 1200;
          end;
          5: begin
            Total18 := 2400;
          end;
          6: begin
            Total18 := 4800;
          end;
          7: begin
            Total18 := 9600;
          end;
          8: begin
            Total18 := 19200;
          end;
          9: begin
            Total18 := 38400;
          end;
          10: begin
            Total18 := 57600;
          end;
          12: begin
            Total18 := 115200;
          end;
        end;
      end;
    end;
    longint(Arg2) := Total18;
    byte(Arg3) := Val22;
    byte(Arg4) := Val23;
    byte(Arg5) := Val24;
  end;
end;
{ Set ap digi. }
procedure SetApDigi147(var Arg; Arg2: byte; Arg3: byte);
begin
  with TFields6(Arg) do begin
    DigiFlag4 := 5;
    DigiFlag9Word := Temp;
    DigiFlag3 := 1;
    DigiFlag5 := 0;
    Val5 := 0;
    if Arg2<>0 then begin
      DigiFlag5 := 1;
      Val5 := 1;
    end;
    if Arg3<>0 then begin
      DigiFlag5 := DigiFlag5 or 2;
      Val5 := Val5 or 2;
    end;
    ApDigi14CallDos11(DigiFlag3);
    Val2 := DigiFlag4;
    Val := DigiFlag3;
  end;
end;
{ Set ap digi. }
procedure SetApDigi148(var Arg; var Arg2; var Arg3);
begin
  with TFields7(Arg) do begin
    DigiFlag4 := 5;
    DigiFlag9Word := Temp;
    DigiFlag3 := 0;
    ApDigi14CallDos11(DigiFlag3);
    Val2 := DigiFlag4;
    Val := DigiFlag3;
  end;
  byte(Arg2) := byte((DigiFlag5 and 1)=1);
  byte(Arg3) := byte((DigiFlag5 and 2)=2);
end;
{ Set ap digi. }
procedure SetApDigi14(Arg: pointer; var Arg2);
begin
  PortResult := 0;
  with PFields8(Arg)^ do begin
    DigiFlag4 := 2;
    DigiFlag9Word := Temp;
    ApDigi14CallDos11(DigiFlag3);
    if (DigiFlag4 and 128)=128 then begin
      byte(Arg2) := 255;
      SetApDigi143(Arg, 12922);
    end else begin
      byte(Arg2) := DigiFlag3;
      Val2 := DigiFlag4;
      if (Val2 and 14)<>0 then begin
        if (Val2 and 2)=2 then begin
          PortResult := 2901;
        end else begin
          if (Val2 and 4)=4 then begin
            PortResult := 2902;
          end else begin
            if (Val2 and 8)=8 then begin
              PortResult := 2903;
            end;
          end;
        end;
        SetApDigi143(Arg, PortResult + 10000);
      end;
      if (Val2 and 16)=16 then begin
        Val16 := 1;
      end;
    end;
  end;
end;
{ Set ap digi. }
procedure SetApDigi142(Arg: pointer; Arg2: byte);
begin
  PortResult := 0;
  with PFields9(Arg)^ do begin
    DigiFlag4 := 1;
    DigiFlag9Word := Temp;
    DigiFlag3 := Arg2;
    ApDigi14CallDos11(DigiFlag3);
    if DigiFlag4=255 then begin
      SetApDigi143(Arg, 12960);
    end else begin
      if (DigiFlag4 and 128)=128 then begin
        SetApDigi143(Arg, 12921);
      end else begin
        Val2 := DigiFlag4;
        Val := DigiFlag3;
      end;
    end;
  end;
end;
{ Get ap digi. }
function GetApDigi147(var Arg): byte;
begin
  with TFields10(Arg) do begin
    DigiFlag4 := 3;
    DigiFlag9Word := Temp;
    ApDigi14CallDos11(DigiFlag3);
    Val := DigiFlag3;
    Val2 := DigiFlag4;
  end;
  GetApDigi147 := byte(odd(DigiFlag4));
end;
{ Get ap digi. }
function GetApDigi148(var Arg): byte;
begin
  with TFields11(Arg) do begin
    DigiFlag4 := 3;
    DigiFlag9Word := Temp;
    ApDigi14CallDos11(DigiFlag3);
    Val := DigiFlag3;
    Val2 := DigiFlag4;
  end;
  GetApDigi148 := byte((DigiFlag4 and 64)=64);
end;
{ Set ap digi. }
procedure SetApDigi149(var Arg);
begin
  with TFields12(Arg) do begin
    DigiFlag4 := 7;
    DigiFlag9Word := Temp;
  end;
  DigiFlag3 := 0;
  ApDigi14CallDos11(DigiFlag3);
end;
{ Run ap digi. }
procedure RunApDigi147(Arg: word; Arg2: word; Arg3: word);
begin
end;
{ Run ap digi. }
procedure RunApDigi148(Arg: word; Arg2: word; Arg3: word);
begin
end;
{ Run ap digi. }
procedure RunApDigi149(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Run ap digi. }
procedure RunApDigi1410(Arg: word; Arg2: word; Arg3: word; Arg4: word);
begin
end;
{ Set ap digi. }
procedure SetApDigi143(Arg: pointer; Arg2: word);
begin
  PortResult := Arg2;
  with PFields13(Arg)^ do begin
    if @RunApPort2<>Addr2 then begin
      Temp2(Total8, @Arg2);
      if Val19<>0 then begin
        PortResult := PortResult mod 10000;
      end;
    end;
  end;
end;
{ Get ap digi. }
function GetApDigi142(Arg: pointer): byte;
begin
  SetApDigi146(Arg);
  GetApDigi142 := POctetAt82(longint(Arg))^.v;
end;
{ Get ap digi. }
function GetApDigi143(Arg: pointer): byte;
begin
  SetApDigi146(Arg);
  GetApDigi143 := POctetAt80(longint(Arg))^.v;
end;
{ Set ap digi. }
procedure SetApDigi1410(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
var
  Val26: byte;
  Val27: byte absolute Val26;
begin
  PortResult := 0;
  with PFields14(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      if (Arg5 and 240)<>0 then begin
        SetApDigi143(pointer(Arg), 18904);
        exit;
      end;
      if (Arg4>=Arg3) or (Arg3>=Num7) then begin
        SetApDigi143(pointer(Arg), 18904);
        exit;
      end;
      DigiFlag4 := 28;
      DigiFlag9Word := Temp;
      DigiFlag3 := 2;
      DigiFlag5Word := Arg3;
      ApDigi14CallDos11(DigiFlag3);
      DigiFlag4 := 28;
      DigiFlag9Word := Temp;
      DigiFlag3 := 1;
      DigiFlag5Word := Arg4;
      ApDigi14CallDos11(DigiFlag3);
      Val27 := 0;
      if (Arg5 and 1)=1 then begin
        Val27 := Val27 or 1;
      end;
      if (Arg5 and 2)=2 then begin
        Val27 := Val27 or 2;
      end;
      if (Arg5 and 4)=4 then begin
        Val27 := Val27 or 32;
      end;
      if (Arg5 and 8)=8 then begin
        Val27 := Val27 or 16;
      end;
      DigiFlag4 := 30;
      DigiFlag9Word := Temp;
      DigiFlag6 := 0;
      DigiFlag5 := Val27;
      ApDigi14CallDos11(DigiFlag3);
      if DigiFlag4=255 then begin
        SetApDigi143(pointer(Arg), 12960);
        Val12 := 0;
      end else begin
        Val12 := 1;
        Val6 := 0;
      end;
    end else begin
      DigiFlag4 := 30;
      DigiFlag9Word := Temp;
      DigiFlag6 := 0;
      DigiFlag5 := 0;
      ApDigi14CallDos11(DigiFlag3);
      if DigiFlag4=255 then begin
        SetApDigi143(pointer(Arg), 12960);
      end;
      Val12 := 0;
    end;
  end;
end;
{ Get ap digi. }
function GetApDigi144(var Arg): byte;
var
  Arg9: array[1..4] of byte;
begin
  if (TOctetAt104(Arg).v)=1 then begin
    GetApDigi144 := 1;
  end else begin
    GetApDigi144 := 0;
  end;
end;
{ Set ap digi. }
procedure SetApDigi1411(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
begin
  PortResult := 0;
  with PFields15(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      if FlagIsSet(Arg5, 1)<>0 then begin
        if (Arg4>=Arg3) or (Arg3>=Num7) or (Arg3>=Num9) then begin
          SetApDigi143(pointer(Arg), 18904);
          exit;
        end;
        DigiFlag4 := 28;
        DigiFlag9Word := Temp;
        DigiFlag3 := 2;
        DigiFlag5Word := Arg3;
        ApDigi14CallDos11(DigiFlag3);
        DigiFlag4 := 28;
        DigiFlag9Word := Temp;
        DigiFlag3 := 1;
        DigiFlag5Word := Arg4;
        ApDigi14CallDos11(DigiFlag3);
      end;
      if FlagIsSet(Arg5, 2)<>0 then begin
        DigiFlag6 := 1;
      end else begin
        DigiFlag6 := 0;
      end;
      if FlagIsSet(Arg5, 1)<>0 then begin
        DigiFlag6 := DigiFlag6 or 2;
      end;
      DigiFlag4 := 30;
      DigiFlag9Word := Temp;
      DigiFlag5 := 0;
      ApDigi14CallDos11(DigiFlag3);
      if DigiFlag4=255 then begin
        SetApDigi143(pointer(Arg), 12960);
        Val6 := 0;
      end else begin
        Val6 := TFieldRec(Arg5).v;
        Val12 := 0;
      end;
    end else begin
      DigiFlag4 := 30;
      DigiFlag9Word := Temp;
      DigiFlag5Word := 0;
      ApDigi14CallDos11(DigiFlag3);
      Val6 := 0;
    end;
  end;
end;
{ Get ap digi. }
function GetApDigi145(var Arg): byte;
var
  Arg9: array[1..4] of byte;
begin
  if (TOctetAt84(Arg).v)<>0 then begin
    GetApDigi145 := 1;
  end else begin
    GetApDigi145 := 0;
  end;
end;
{ Set ap digi. }
procedure SetApDigi1412(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
begin
  PortResult := 0;
  with PFields16(Arg)^ do begin
    if Arg4<>0 then begin
      DigiFlag4 := 23;
      DigiFlag9Word := Temp;
      DigiFlag3 := 1;
      ApDigi14CallDos11(DigiFlag3);
    end;
    if Arg2<>Arg3 then begin
      DigiFlag4 := 30;
      DigiFlag9Word := Temp;
      DigiFlag6 := 2;
      DigiFlag7 := Arg2;
      DigiFlag8 := Arg3;
      ApDigi14CallDos11(DigiFlag3);
      if DigiFlag4=255 then begin
        SetApDigi143(Arg, 12960);
      end;
    end;
  end;
end;
{ Set ap digi. }
procedure SetApDigi144(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5);
begin
  with PFields17(Arg)^ do begin
    DigiFlag4 := 10;
    DigiFlag9Word := Temp;
  end;
  ApDigi14CallDos11(DigiFlag3);
  if DigiFlag10=255 then begin
    SetApDigi143(Arg, 12960);
    word(Arg4) := 0;
    word(Arg2) := 0;
  end else begin
    word(Arg4) := DigiFlag3Word;
    word(Arg2) := (PWordAt42(longint(Arg))^.v) - word(Arg4);
  end;
  DigiFlag4 := 18;
  DigiFlag9Word := PFieldAt74(longint(Arg))^.v;
  ApDigi14CallDos11(DigiFlag3);
  if DigiFlag10=255 then begin
    SetApDigi143(Arg, 12960);
    word(Arg5) := 0;
    word(Arg3) := 0;
  end else begin
    word(Arg3) := DigiFlag3Word;
    word(Arg5) := (PWordAt8(longint(Arg))^.v) - word(Arg3);
  end;
end;
{ Set ap digi. }
procedure SetApDigi1413(Arg: pointer; Arg2: byte; Arg3: byte);
begin
  with PFields18(Arg)^ do begin
    if Arg2<>0 then begin
      DigiFlag4 := 16;
      DigiFlag9Word := PFieldAt74(longint(Arg))^.v;
      ApDigi14CallDos11(DigiFlag3);
      if DigiFlag4=255 then begin
        SetApDigi143(Arg, 12960);
      end;
    end;
    if Arg3<>0 then begin
      DigiFlag4 := 17;
      DigiFlag9Word := PFieldAt74(longint(Arg))^.v;
      ApDigi14CallDos11(DigiFlag3);
      if DigiFlag4=255 then begin
        SetApDigi143(Arg, 12960);
      end;
    end;
  end;
end;
{ Install the service routine. }
procedure SetApDigi145;
begin
  IrqPAddr := @FreeApDigi14;
  DigiBufPtr := @AllocateApDigi14;
  IrqPAddr2 := @dDonePort;
  EngAddr10 := @DispatchApDigi14;
  FaxCAddr := @DispatchApDigi142;
  FaxCAddr2 := @SetApDigi147;
  EngAddr11 := @SetApDigi148;
  InfoAddr := @SetApDigi14;
  UIAddr2 := @SetApDigi142;
  UIAddr3 := @GetApDigi147;
  DigiAddr := @GetApDigi148;
  KeysAddr := @SetApDigi149;
  MainAddr := @RunApDigi147;
  MainAddr2 := @RunApDigi148;
  MainAddr3 := @RunApDigi149;
  MainAddr4 := @RunApDigi1410;
  FaxCAddr3 := @SetApDigi143;
  DigiAddr2 := @GetApDigi142;
  DigiAddr3 := @GetApDigi143;
  DigiAddr4 := @SetApDigi1410;
  DigiAddr5 := @GetApDigi144;
  DigiAddr6 := @SetApDigi1411;
  DigiAddr7 := @GetApDigi145;
  DigiAddr8 := @SetApDigi1412;
  DigiAddr9 := @SetApDigi144;
  DigiAddr10 := @SetApDigi1413;
  UartAddr6 := @RunApDigi146;
end;
begin
  DigiAddr11 := @SetApDigi142;
end.
