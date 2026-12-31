{ Interrupt-driven serial communications. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ApUart;
interface
uses TTypes;
procedure AllocateApUart(var Arg; Arg2: byte; Arg3: longint);
procedure uInitPort(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
procedure ApUartSetVector(var Arg);
procedure SetApUart6(Arg: byte; Arg2: word; Arg3: byte; Arg4: byte);
procedure uSetLine(Arg: longint; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
procedure uGetLine(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
procedure uSetModem(Arg: pointer; Arg2: byte; Arg3: byte);
procedure uGetModem(Arg: pointer; var Arg2; var Arg3);
procedure SetApUart2(Arg: pointer; var Arg2);
procedure uPeekChar(Arg: pointer; var Arg2; Arg3: word);
procedure uPutChar(Arg: pointer; Arg2: byte);
procedure uStartTransmitter(Arg: pointer);
function uCharReady(var Arg): byte;
function uTransReady(var Arg): byte;
procedure uSendBreak(var Arg);
procedure uActivatePort(Arg: longint; Arg2: byte);
procedure ApUartSetVector2(Arg: longint; Arg2: byte);
procedure uSavePort(var Arg; var Arg2);
procedure uRestorePort(var Arg; var Arg2);
procedure SetApUart3(Arg: pointer; Arg2: word);
function uUpdateLineStatus(var Arg): byte;
function uUpdateModemStatus(var Arg): byte;
procedure SetApUart4(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
function uHWFlowGet(var Arg): byte;
procedure uSWFlowSet(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
function uSWFlowGet(var Arg): byte;
procedure uSWFlowCtl(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
procedure uBufferStatus(var Arg; var Arg2; var Arg3; var Arg4; var Arg5);
procedure uBufferFlush(Arg: longint; Arg2: byte; Arg3: byte);
function UartTest1(Arg: word): byte;
function UartTest2(Arg: word): byte;
function ClassifyUart(Arg: word; Arg2: byte): byte;
procedure SetFifoBuffering(Arg: word; Arg2: byte; Arg3: byte);
function FifoStatus(Arg: word): byte;
procedure SaveUartState(Arg: word; var Arg2);
procedure RestoreUartState(Arg: word; Arg2: TByteArray12);
procedure SetApUart7;
procedure ActivateApUart;
procedure UartIntOne;
procedure UartIntTwo;
procedure UartIntThree;
procedure UartIntFour;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApPort, ApMisc, HeapUtil;
type
TBlock0=TByteArray12; PField=^TBlock0;
  TDataFields=record case byte of 0: (p: array[0..89] of byte; v: byte) end; PField2=^TDataFields;
  TFields=record case byte of 0: (Buf190: array[0..41] of byte; Total8: longint); 1: (Buf191: array[0..25] of byte;
Val: byte); 2: (Buf192: array[0..41] of byte; Val2: byte); 3: (Num6: word); 4: (Buf193: array[0..74] of byte; Val3: byte);
5: (Buf194: array[0..73] of byte; Val4: byte); 6: (Buf195: array[0..124] of byte; Val5: byte); 7: (Buf196: array[0..78]
  of byte;
 Val6: byte); 8: (Buf197: array[0..77] of byte; Val7: byte); 9: (Buf198: array[0..83] of byte; Val8: byte); 10: (
  Buf199: array[0..84] of byte; Val9: byte); 11: (Buf200: array[0..85] of byte; Val10: byte); 12: (Buf201: array[0..86] of
byte; Val11: byte); 13: (Buf202: array[0..87] of byte; Val12: byte); 14: (Buf203: array[0..103] of byte; Val13: byte);
  15: (
  Buf204: array[0..101] of byte; Val14: byte); 16: (Buf205: array[0..104] of byte; Val15: byte); 17: (Buf206:
  array[0..99] of
byte; Val16: byte); 18: (Buf207: array[0..92] of byte; Val17: byte); 19: (Buf208: array[0..3] of byte; Num7: word); 20: (
  Buf209: array[0..7] of byte; Num8: word); 21: (Buf210: array[0..5] of byte; Num9: word); 22: (Buf211: array[0..29] of
  byte;
Total9: longint); 23: (Buf212: array[0..25] of byte; Total10: longint); 24: (Buf213: array[0..33] of byte; Total11:
  longint);
25: (Buf214: array[0..37] of byte; Total12: longint); 26: (Buf215: array[0..37] of byte; Num10: word); 27: (Buf216:
  array[0..9]
of byte; Num11: word); 28: (Buf217: array[0..45] of byte; Total13: longint); 29: (Buf218: array[0..49] of byte;
Total14: longint); 30: (Buf219: array[0..53] of byte; Total15: longint); 31: (Buf220: array[0..53] of byte; Num12: word);
  32: (
  Buf221: array[0..93] of byte; Val18: byte); 33: (Buf222: array[0..57] of byte; Total16: longint); 34: (Buf223:
  array[0..61] of
byte; Total17: longint); 35: (Buf224: array[0..65] of byte; Total18: longint); 36: (Buf225: array[0..1] of byte; Num13:
  word);
37: (Buf226: array[0..88] of byte; Val19: byte); 38: (Buf227: array[0..89] of byte; Val20: byte); 39: (Buf228:
  array[0..90] of
byte; Val21: byte); 40: (Buf229: array[0..91] of byte; Val22: byte); 41: (Buf230: array[0..11] of byte; Num14: word); 42:
  (
  Buf231: array[0..108] of byte; Addr: pointer); 43: (Buf232: array[0..112] of byte; Addr2: pointer); 44: (
  Buf233: array[0..116] of byte; Total19: longint); 45: (Buf234: array[0..120] of byte; Addr3: pointer); 46: (
  Buf235: array[0..106] of byte; Val23: byte); 47: (Buf236: array[0..107] of byte; Val24: byte); 48: (Buf237:
  array[0..105] of
byte; Val25: byte); 49: (Buf238: array[0..94] of byte; Val26: byte); 50: (Buf239: array[0..21] of byte; Val27: byte); 51:
  (
  Buf240: array[0..95] of byte; Val28: byte); 52: (Buf241: array[0..96] of byte; Val29: byte); 53: (Buf242: array[0..97]
  of
byte; Val30: byte); 54: (Buf243: array[0..82] of byte; Val31: byte); 55: (Buf244: array[0..75] of byte; Val32: byte); 56:
  (
  Buf245: array[0..73] of byte; Temp: shortint) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..77] of byte; Val7: byte); 1: (Buf191: array[0..78] of byte;
Val6: byte); 2: (Buf192: array[0..25] of byte; Val: byte); 3: (Buf246: array[0..41] of byte; Val2: byte); 4: (
  Buf193: array[0..1] of byte; Num13: word); 5: (Buf194: array[0..80] of byte; Val33: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..1] of byte; Num13: word); 1: (Num6: word); 2: (Buf192: array[0..124]
  of
byte; Temp2: TByteArray12); 3: (Buf246: array[0..74] of byte; Val3: byte); 4: (Buf193: array[0..132] of byte; Addr4:
  pointer); 5: (
  Buf194: array[0..80] of byte; Val33: byte); 6: (Buf195: array[0..25] of byte; Val: byte); 7: (Buf196: array[0..3] of
  byte;
Num7: word); 8: (Buf197: array[0..41] of byte; Val2: byte); 9: (Buf198: array[0..7] of byte; Num8: word); 10: (
  Buf199: array[0..93] of byte; Val18: byte); 11: (Buf200: array[0..57] of byte; Val34: byte); 12: (Buf201: array[0..78]
  of
byte; Val6: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Num6: word); 1: (Buf191: array[0..82] of byte; Val31: byte); 2: (Buf192: array[0..21]
  of
byte; Total20: longint); 3: (Buf246: array[0..95] of byte; Val28: byte); 4: (Buf193: array[0..96] of byte; Val29: byte);
  5: (
  Buf194: array[0..97] of byte; Val30: byte); 6: (Buf195: array[0..81] of byte; Val35: byte); 7: (Buf196: array[0..79] of
  byte;
Val36: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..21] of byte; Total20: longint); 1: (Buf191: array[0..95] of byte;
Val28: byte); 2: (Buf192: array[0..96] of byte; Val29: byte); 3: (Buf246: array[0..97] of byte; Val30: byte); 4: (Num6:
  word)
end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf190: array[0..80] of byte; Val33: byte); 1: (Num6: word) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Num6: word); 1: (Buf191: array[0..80] of byte; Val33: byte) end;
  PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf190: array[0..5] of byte; Num9: word); 1: (Buf191: array[0..33] of byte;
Total11: longint); 2: (Buf192: array[0..33] of byte; Num15: word); 3: (Buf246: array[0..37] of byte; Total12: longint);
  4: (
  Buf193: array[0..25] of byte; Total10: longint); 5: (Buf194: array[0..81] of byte; Val35: byte); 6: (Buf195:
  array[0..11] of byte;
Num14: word); 7: (Buf196: array[0..103] of byte; Val13: byte); 8: (Buf197: array[0..104] of byte; Val15: byte); 9: (
  Buf198: array[0..19] of byte; Num16: word); 10: (Buf199: array[0..80] of byte; Val33: byte); 11: (Num6: word); 12: (
  Buf201: array[0..83] of byte; Val8: byte); 13: (Buf202: array[0..85] of byte; Val10: byte); 14: (Buf203: array[0..15] of
byte; Num17: word) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf190: array[0..5] of byte; Num9: word); 1: (Buf191: array[0..3] of byte; Num7: word);
2: (Buf192: array[0..33] of byte; Num15: word); 3: (Buf246: array[0..37] of byte; Num10: word); 4: (Buf193: array[0..33]
  of byte;
Total11: longint); 5: (Buf194: array[0..25] of byte; Num18: word); 6: (Buf195: array[0..25] of byte; Total10: longint)
  end;
  PFields9=^TFields9;
  TFields10=record case byte of 0: (Buf190: array[0..90] of byte; Val21: byte); 1: (Buf191: array[0..9] of byte; Num11:
  word);
 2: (Buf192: array[0..7] of byte; Num8: word); 3: (Buf246: array[0..45] of byte; Total13: longint); 4: (Buf193:
  array[0..45] of
byte; Num19: word); 5: (Buf194: array[0..53] of byte; Total15: longint); 6: (Buf195: array[0..41] of byte; Total8:
  longint); 7: (
Num6: word) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf190: array[0..90] of byte; Val21: byte); 1: (Buf191: array[0..7] of byte; Num8:
  word);
 2: (Buf192: array[0..9] of byte; Num11: word); 3: (Num6: word) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Num6: word) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf190: array[0..76] of byte; Val37: byte); 1: (Num6: word); 2: (Buf192: array[0..81]
  of
byte; Val35: byte); 3: (Buf246: array[0..79] of byte; Val36: byte); 4: (Buf193: array[0..75] of byte; Val32: byte); 5: (
  Buf194: array[0..73] of byte; Temp: shortint); 6: (Buf195: array[0..1] of byte; Num13: word); 7: (Buf196: array[0..74]
  of byte;
Val3: byte); 8: (Buf197: array[0..78] of byte; Val6: byte); 9: (Buf198: array[0..80] of byte; Val33: byte); 10: (
  Buf199: array[0..89] of byte; Val20: byte); 11: (Buf200: array[0..91] of byte; Val22: byte) end;
  PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf190: array[0..80] of byte; Val33: byte); 1: (Num6: word); 2: (Buf192: array[0..75]
  of
byte; Val32: byte); 3: (Buf246: array[0..74] of byte; Val3: byte); 4: (Buf193: array[0..132] of byte; Addr4: pointer) end;
  PFields14=^TFields14;
  TFields15=record case byte of 0: (Num6: word); 1: (Buf191: array[0..81] of byte; Val35: byte); 2: (Buf192: array[0..79]
  of
byte; Val36: byte) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Buf190: array[0..112] of byte; Addr2: pointer); 1: (Buf191: array[0..112] of byte;
Temp3: TCallBack); 2: (Buf192: array[0..116] of byte; Total19: longint); 3: (Buf246: array[0..106] of byte; Val23: byte)
  end;
  PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf190: array[0..3] of byte; Num7: word); 1: (Buf191: array[0..100] of byte;
Val38: byte); 2: (Buf192: array[0..101] of byte; Val14: byte); 3: (Buf246: array[0..102] of byte; Val39: byte); 4: (
  Buf193: array[0..103] of byte; Val13: byte); 5: (Buf194: array[0..17] of byte; Num20: word); 6: (Buf195: array[0..19]
  of byte;
Num16: word) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Buf190: array[0..103] of byte; Val13: byte); 1: (Buf191: array[0..101] of byte;
Val14: byte); 2: (Buf192: array[0..104] of byte; Val15: byte); 3: (Buf246: array[0..99] of byte; Val16: byte) end;
  PFields18=^TFields18;
  TFields19=record case byte of 0: (Buf190: array[0..3] of byte; Num7: word); 1: (Buf191: array[0..83] of byte; Val8:
  byte);
 2: (Buf192: array[0..13] of byte; Num21: word); 3: (Buf246: array[0..15] of byte; Num17: word); 4: (Buf193: array[0..84]
  of byte;
Val9: byte); 5: (Buf194: array[0..85] of byte; Val10: byte) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Buf190: array[0..83] of byte; Val8: byte); 1: (Buf191: array[0..85] of byte;
Val10: byte); 2: (Buf192: array[0..84] of byte; Val9: byte) end; PFields20=^TFields20;
  TFields21=record case byte of 0: (Buf190: array[0..84] of byte; Val9: byte); 1: (Buf191: array[0..9] of byte; Num11:
  word);
 2: (Buf192: array[0..86] of byte; Val11: byte); 3: (Buf246: array[0..87] of byte; Val12: byte) end;
  PFields21=^TFields21;
  TFields22=record case byte of 0: (Buf190: array[0..3] of byte; Num7: word); 1: (Buf191: array[0..5] of byte; Num9:
  word);
2: (Buf192: array[0..7] of byte; Num8: word); 3: (Buf246: array[0..9] of byte; Num11: word) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf190: array[0..33] of byte; Total11: longint); 1: (Buf191: array[0..29] of byte;
Total9: longint); 2: (Buf192: array[0..5] of byte; Num9: word); 3: (Buf246: array[0..104] of byte; Val15: byte); 4: (
  Buf193: array[0..103] of byte; Val13: byte); 5: (Buf194: array[0..102] of byte; Val39: byte); 6: (Buf195: array[0..80]
  of byte;
Val33: byte); 7: (Buf196: array[0..83] of byte; Val8: byte); 8: (Buf197: array[0..85] of byte; Val10: byte); 9: (
  Buf198: array[0..86] of byte; Val11: byte); 10: (Buf199: array[0..49] of byte; Total14: longint); 11: (Buf200:
  array[0..45] of
byte; Total13: longint); 12: (Buf201: array[0..9] of byte; Num11: word) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Buf190: array[0..0] of byte; Val40: byte); 1: (Buf191: array[0..1] of byte; Val41:
  byte);
2: (Buf192: array[0..2] of byte; Val42: byte); 3: (Buf246: array[0..3] of byte; Val43: byte); 4: (Buf193: array[0..4] of
  byte;
Val44: byte); 5: (Buf194: array[0..5] of byte; Val45: byte); 6: (Buf195: array[0..7] of byte; Addr5: pointer) end;
  PFields24=^TFields24;
  TDataFields2=record case byte of 0: (z: array[1..12] of byte); 1: (p: array[1..1] of byte; v: byte) end;
  TDataFields3=record case byte of 0: (z: array[1..12] of byte); 1: (p: array[1..2] of byte; v: byte) end;
  TDataFields4=record case byte of 0: (z: array[1..12] of byte); 1: (p: array[1..3] of byte; v: byte) end;
  TDataFields5=record case byte of 0: (z: array[1..12] of byte); 1: (p: array[1..4] of byte; v: byte) end;
  TDataFields6=record case byte of 0: (z: array[1..12] of byte); 1: (p: array[1..5] of byte; v: byte) end;
  TDataFields7=record case byte of 0: (z: array[1..12] of byte); 1: (p: array[1..6] of byte; v: byte) end;
  TDataFields8=record case byte of 0: (z: array[1..12] of byte); 1: (p: array[1..8] of byte; v: pointer) end;
var
  PortAddressesBuffer: array[0..1] of word absolute PortAddresses;
  PortIrqsBuffer: array[0..1] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..1] of byte absolute PortControls;
  UartControlsBuffer: array[0..1] of word absolute UartControls;
  InfoNum2Buffer: array[0..1] of byte absolute InfoNum2;
  UartFlagBuffer: array[0..1] of byte absolute UartFlag;
  UartFlagBuffer2: array[0..1] of word absolute UartFlag;
  UartBuf2Buffer: array[0..1] of byte absolute UartBuf2;
  PortVectorsBuffer: array[0..1] of byte absolute PortVectors;
  UartFlag2Buffer: array[0..1] of byte absolute UartFlag2;
  UartOffsetsBuffer: array[0..1] of byte absolute UartOffsets;
  UartCascadeBuffer: array[0..1] of byte absolute UartCascade;
  ExitAddress: longint absolute ExitProc;                         { Previous termination routine }
  Slot5: pointer absolute ExitProc;
  UartTotalBuffer: array[0..1] of pointer absolute UartTotal;
  UartBuf6Ptr: pointer absolute UartBuf6;
  UartBuf7Buffer: array[0..1] of byte absolute UartBuf7;
  FaxDFlag4Buffer: array[0..1] of longint absolute FaxDFlag4;
  DigiBufPtr: pointer absolute DigiBuf;
{$L UARTISR}
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{$F-}
procedure RunApUart; forward;
procedure ProcessApUart; forward;
{$F+}
{ Install the service routine. }
procedure AllocateApUart(var Arg; Arg2: byte; Arg3: longint);
var
  Val46: byte;
  Val47: byte absolute Val46;
  Val48: byte;
  Val49: byte absolute Val48;
  Val50: byte;
  Val51: byte absolute Val50;
  Val52: byte;
  Val53: byte absolute Val52;
  Val54: byte;
  Val55: byte absolute Val54;
  Buf247: byte;
  Val56: byte absolute Buf247; label Branch;
begin
  PortResult := 0;
  longint(Arg) := 0;
  if ((CheckRange(TWordView2(Arg3).v, 10, 65521))=0) or ((CheckRange(TWordView(Arg3).v, 10, 65521))=0) then begin
    PortResult := 8901;
  end else begin
    if TryGetMem(Arg, 137)=0 then begin
      PortResult := 8;
    end else begin
      with PFields(pointer(Arg))^ do begin
        Total8 := 0;
        if ((TryGetMem(Val, TWordView2(Arg3).v))=0) or ((TryGetMem(Val2, TWordView(Arg3).v))=0) then begin
          PortResult := 8;
        end else begin
          if (Arg2=2) or (Arg2=3) then begin
            if (UartFlag7=0) or ((UartFlag7=2) and (IsPS2<>0)) then begin
              PortAddressesBuffer[shortint(Arg2)] := UartControlsBuffer[shortint(Arg2)];
              PortIrqsBuffer[shortint(Arg2)] := InfoNum2Buffer[shortint(Arg2)];
              PortControlsBuffer[shortint(Arg2)] := UartFlagBuffer[shortint(Arg2)];
            end else begin
              if (UartFlag7=1) or ((UartFlag7=2) and (IsPS2=0)) then begin
                PortAddressesBuffer[shortint(Arg2)] := UartFlagBuffer2[shortint(Arg2)];
                PortIrqsBuffer[shortint(Arg2)] := UartBuf2Buffer[shortint(Arg2)];
                PortControlsBuffer[shortint(Arg2)] := PortVectorsBuffer[shortint(Arg2)];
              end;
            end;
          end;
          Num6 := PortAddressesBuffer[shortint(Arg2)];
          Val3 := PortControlsBuffer[shortint(Arg2)];
          Val4 := Arg2;
          if (UartTest1(Num6)=0) or (UartTest2(Num6)=0) then begin
            PortResult := 8906;
          end else begin
            SaveUartState(Num6, Val5);
            Val47 := 0;
            Val51 := 1;
            while (Val47=0) and (Val51<=36) do begin
              if FaxDFlag4Buffer[Val51]=0 then begin
                Val49 := 0;
                Val53 := 1;
                while (Val49=0) and (Val53<=4) do begin
                  if UartBuf7Buffer[Val53]=0 then begin
                    Val49 := 1;
                    UartBuf7Buffer[Val53] := 1;
                    Val6 := Val53;
                  end else begin
                    inc(Val53);
                  end;
                end;
                if Val49=0 then begin
                  PortResult := 2900;
                  goto Branch;
                end;
                Val7 := Val51;
                FaxDFlag4Buffer[Val51] := longint(Arg);
                Val47 := 1;
              end else begin
                inc(Val51);
              end;
            end;
            if Val47=0 then begin
              PortResult := 2900;
            end else begin
              Val8 := 0;
              Val9 := 0;
              Val10 := 0;
              Val11 := DigiFlag;
              Val12 := DigiFlag2;
              Val13 := 0;
              Val14 := 0;
              Val15 := 0;
              Val16 := 0;
              Val17 := 1;
              Num7 := TWordView2(Arg3).v;
              Num8 := TWordView(Arg3).v;
              Num9 := 0;
              Total9 := Total10;
              Total11 := Total10;
              Total12 := Total10;
              inc(Num10, Num7);
              Num11 := 0;
              Total13 := Total8;
              Total14 := Total8;
              Total15 := Total8;
              inc(Num12, Num8);
              Val18 := 0;
              Total16 := 0;
              Total17 := 0;
              Total18 := 0;
              Num13 := EngNum3;
              Val19 := 0;
              Val20 := 1;
              Val21 := 1;
              Val22 := 0;
              Num14 := 0;
              Addr := @ApUartSetVector;
              Addr2 := @RunApPort2;
              Total19 := 0;
              Addr3 := @NoAbortProc;
              Val23 := 0;
              Val24 := 0;
              Val25 := 0;
              if ClassifyUart(Num6, 0)=1 then begin
                Val26 := 1;
              end else begin
                Val26 := 0;
              end;
              uGetLine(pointer(Arg), Val27, Val28, Val29, Val30, 1);
              Val31 := 0;
              uGetModem(pointer(Arg), Val55, Val56);
              Val32 := PortIrqsBuffer[Temp];
              ApUartSetVector2(longint(Arg), 0);
              uActivatePort(longint(Arg), 1);
              exit;
            end;
          end;
        end;
        Branch: ;
        ReleaseMem(Val, TWordView2(Arg3).v);
        ReleaseMem(Val2, TWordView(Arg3).v);
      end;
      ReleaseMem(Arg, 137);
    end;
  end;
end;
{ Init port. }
procedure uInitPort(var Arg; Arg2: byte; Arg3: longint; Arg4: byte; Arg5: byte; Arg6: byte; Arg7: longint; Arg8: word);
var
  Val46: byte;
  Val47: byte absolute Val46;
begin
  AllocateApUart(Arg, Arg2, Arg7);
  if PortResult=0 then begin
    with PFields2(pointer(Arg))^ do begin
      uSetLine(longint(Arg), Arg3, Arg4, Arg5, Arg6);
      if PortResult<>0 then begin
        ApUartSetVector2(longint(Arg), 1);
        FaxDFlag4Buffer[Val7] := 0;
        UartBuf7Buffer[Val6] := 0;
        ReleaseMem(Arg, 137);
        ReleaseMem(Val, TWordView2(Arg7).v);
        ReleaseMem(Val2, TWordView(Arg7).v);
      end else begin
        Val47 := FlagIsSet(Num13, 4096);
        if Val47<>0 then begin
          Num13 := Arg8 or 4096;
        end else begin
          Num13 := Arg8;
        end;
        Val47 := FlagIsSet(Num13, 64);
        if Val47<>0 then begin
          Val33 := Val33 or 3;
        end;
        uSetModem(pointer(Arg), Val47, Val47);
      end;
    end;
  end;
end;
{ Ap uart set vector. }
procedure ApUartSetVector(var Arg);
var
  Val46: byte;
  Val47: byte absolute Val46;
  Val52: array[1..3] of byte;
  Num22: word absolute Val52; label Branch2, Branch3, Branch4, Branch5;
begin
  PortResult := 0;
  if longint(Arg)=0 then begin
    exit;
  end;
  Num22 := POctetAt78(longint(Arg))^.v;
  with PFields3(pointer(Arg))^ do begin
    ApUartSetVector2(longint(Arg), 0);
    if FlagIsSet(Num13, 16)<>0 then begin
      RestoreUartState(Num6, Temp2);
    end else begin
      setintvec(Val3, Addr4);
      Val33 := Val33 and 247;
      port[Num6 + 4] := Val33;
    end;
    if FlagIsSet(Num13, 32)<>0 then begin
      port[Num6 + 4] := 0;
    end;
    goto Branch2;
    Branch2: ;
    Val47 := port[Num6 + 5];
    goto Branch3;
    Branch3: ;
    Val47 := port[Num6 + 6];
    goto Branch4;
    Branch4: ;
    Val47 := port[Num6];
    goto Branch5;
    Branch5: ;
    Val47 := port[Num6 + 2];
    ReleaseMem(Val, Num7);
    ReleaseMem(Val2, Num8);
    if Val18<>0 then begin
      ReleaseMem(Val34, Num7);
    end;
    UartBuf7Buffer[Val6] := 0;
  end;
  ReleaseMem(Arg, 137);
  longint(Arg) := 0;
  FaxDFlag4Buffer[Num22] := 0;
end;
{ Set the UART registers. }
procedure SetApUart6(Arg: byte; Arg2: word; Arg3: byte; Arg4: byte);
begin
  PortResult := 0;
  if Arg2<>0 then begin
    PortAddressesBuffer[shortint(Arg)] := Arg2;
  end;
  if Arg3<>0 then begin
    PortIrqsBuffer[shortint(Arg)] := Arg3;
    if Arg4=0 then begin
      if Arg3<8 then begin
        PortControlsBuffer[shortint(Arg)] := Arg3 + 8;
      end else begin
        PortControlsBuffer[shortint(Arg)] := Arg3 + 104;
      end;
    end;
  end;
  if Arg4<>0 then begin
    PortControlsBuffer[shortint(Arg)] := Arg4;
    if Arg3=0 then begin
      if Arg4<=15 then begin
        PortIrqsBuffer[shortint(Arg)] := Arg4 - 8;
      end else begin
        PortIrqsBuffer[shortint(Arg)] := Arg4 - 104;
      end;
    end;
  end;
  if (Arg=2) or (Arg=3) then begin
    UartFlag7 := 3;
  end;
end;
{ Set line. }
procedure uSetLine(Arg: longint; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: byte);
var
  Val46: byte;
  Val47: byte absolute Val46;
  Val48: byte;
  Val49: byte absolute Val48;
  Num23: word absolute Val48;
  Val50: byte;
  Val51: byte absolute Val50; label Branch6, Branch7, Branch8, Branch9, Branch10, Branch11;
begin
  PortResult := 0;
  with PFields4(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      if (Arg2<110) or (Arg2>115200) then begin
        SetApUart3(pointer(Arg), 18903);
        exit;
      end;
      Num23 := 115200 div Arg2;
      asm
        pushf
        cli
      end;
      port[Num6 + 3] := 128;
      goto Branch6;
      Branch6: ;
      port[Num6 + 0] := Val49;
      goto Branch7;
      Branch7: ;
      port[Num6 + 1] := Val47;
      goto Branch8;
      Branch8: ;
      port[Num6 + 3] := Val31;
      asm
        popf
      end;
      Total20 := Arg2;
    end;
    Val31 := 0;
    Val31 := ((UartFlag2Buffer[shortint(Arg3)]) or (UartOffsetsBuffer[shortint(Arg4)])) or
      (UartCascadeBuffer[shortint(Arg5)]);
    port[Num6 + 3] := Val31;
    Val28 := Arg3;
    Val29 := Arg4;
    Val30 := Arg5;
    if Arg2<>0 then begin
      Val35 := port[Num6 + 5];
      goto Branch9;
      Branch9: ;
      Val36 := port[Num6 + 6];
      goto Branch10;
      Branch10: ;
      Val51 := port[Num6];
      goto Branch11;
      Branch11: ;
      Val51 := port[Num6 + 2];
    end;
  end;
end;
{ Get line. }
procedure uGetLine(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; Arg6: byte);
var
  Val48: array[1..2] of byte;
  Num23: word absolute Val48;
  Val50: byte;
  Val51: byte absolute Val50;
  Val52: byte;
  Val53: byte absolute Val52;
  Val54: byte;
  Val55: byte absolute Val54;
  Buf247: byte;
  Val56: byte absolute Buf247;
  Buf248: array[1..2] of byte;
  Num24: word absolute Buf248;
  Buf249: array[1..2] of byte;
  Num25: word absolute Buf249;
  Buf250: array[1..2] of byte;
  Num26: word absolute Buf250; label Branch12, Branch13, Branch14;
begin
  PortResult := 0;
  with PFields5(Arg)^ do begin
    if Arg6=0 then begin
      longint(Arg2) := Total20;
      byte(Arg3) := Val28;
      byte(Arg4) := Val29;
      byte(Arg5) := Val30;
    end else begin
      asm
        pushf
        cli
      end;
      Num26 := 1;
      repeat
        Val55 := port[Num6 + 5];
        Val56 := byte((Val55 and 64)=64);
        if Val56=0 then begin
          Num26 := Num26 + 2;
          Num26 := Num26 - 1;
          Val56 := byte(Num26>30000);
        end;
      until Val56<>0;
      Val51 := port[Num6 + 3];
      goto Branch12;
      Branch12: ;
      port[Num6 + 3] := 128;
      Num24 := port[Num6 + 0];
      goto Branch13;
      Branch13: ;
      Num25 := port[Num6 + 1];
      goto Branch14;
      Branch14: ;
      port[Num6 + 3] := Val51;
      asm
        popf
      end;
      Num23 := (Num25 shl 8) + Num24;
      if Num23<>0 then begin
        longint(Arg2) := 115200 div longint(Num23);
      end else begin
        longint(Arg2) := 115200;
      end;
      byte(Arg4) := (Val51 and 3) + 5;
      if (Val51 and 4)=4 then begin
        byte(Arg5) := 2;
      end else begin
        byte(Arg5) := 1;
      end;
      Val53 := (Val51 shr 3) and 7;
      case Val53 of
        0, 2, 4, 6: begin
          byte(Arg3) := 0;
        end;
        1: begin
          byte(Arg3) := 1;
        end;
        3: begin
          byte(Arg3) := 2;
        end;
        5: begin
          byte(Arg3) := 3;
        end;
        7: begin
          byte(Arg3) := 4;
        end;
      end;
      Total20 := longint(Arg2);
      Val28 := byte(Arg3);
      Val29 := byte(Arg4);
      Val30 := byte(Arg5);
    end;
  end;
end;
{ Set modem. }
procedure uSetModem(Arg: pointer; Arg2: byte; Arg3: byte);
begin
  PortResult := 0;
  with PFields6(Arg)^ do begin
    Val33 := 8;
    if Arg2<>0 then begin
      Val33 := Val33 or 1;
    end;
    if Arg3<>0 then begin
      Val33 := Val33 or 2;
    end;
    port[Num6 + 4] := Val33;
  end;
end;
{ Get modem. }
procedure uGetModem(Arg: pointer; var Arg2; var Arg3);
var
  Val46: byte;
  Val47: byte absolute Val46;
begin
  PortResult := 0;
  with PFields7(Arg)^ do begin
    Val47 := port[Num6 + 4];
    if (Val47 and 1)=1 then begin
      byte(Arg2) := 1;
    end else begin
      byte(Arg2) := 0;
    end;
    if (Val47 and 2)=2 then begin
      byte(Arg3) := 1;
    end else begin
      byte(Arg3) := 0;
    end;
    Val33 := Val47;
  end;
end;
{ Set the UART registers. }
procedure SetApUart2(Arg: pointer; var Arg2);
var
  Val46: byte;
  Val47: byte absolute Val46;
begin
  PortResult := 0;
  Val47 := 0;
  with PFields8(Arg)^ do begin
    if Num9<=0 then begin
      byte(Arg2) := 255;
      SetApUart3(Arg, 12922);
      PortResult := 2922;
    end else begin
      byte(Arg2) := POctetAt03(Total11)^;
      inc(Num15);
      if Total11=Total12 then begin
        Total11 := Total10;
      end;
      dec(Num9);
      Val47 := Val35;
      if (Val47 and 2)=2 then begin
        PortResult := 2901;
      end else begin
        if (Val47 and 4)=4 then begin
          PortResult := 2902;
        end else begin
          if (Val47 and 8)=8 then begin
            PortResult := 2903;
          end else begin
            PortResult := 0;
          end;
        end;
      end;
      if PortResult<>0 then begin
        Val35 := Val35 and 241;
      end;
      if (PortResult=0) and (Num14>0) then begin
        PortResult := 2921;
        Num14 := 0;
      end;
      if PortResult<>0 then begin
        SetApUart3(Arg, PortResult + 10000);
      end;
      if (Val13<>0) and (Val15<>0) and (Num9<Num16) then begin
        Val33 := Val33 xor Val13;
        port[Num6 + 4] := Val33;
        Val15 := 0;
      end;
      if (Val8<>0) and (Val10<>0) and (Num9<Num17) then begin
        Val10 := 0;
        asm
          push word ptr Arg+2
          push word ptr Arg
          mov al,byte ptr es:[di+$57]
          push ax
          call ProcessApUart
        end;
      end;
    end;
  end;
end;
{ Peek char. }
procedure uPeekChar(Arg: pointer; var Arg2; Arg3: word);
var
  Val52: array[1..4] of byte;
  Total21: longint absolute Val52;
  Num22: word absolute Val52;
  Buf248: array[1..4] of byte;
  Total22: longint absolute Buf248;
  Num24: word absolute Buf248;
begin
  PortResult := 0;
  with PFields9(Arg)^ do begin
    if Num9<Arg3 then begin
      byte(Arg2) := 255;
      SetApUart3(Arg, 12922);
      PortResult := 2922;
    end else begin
      if Arg3>Num7 then begin
        SetApUart3(Arg, 18904);
        exit;
      end else begin
        dec(Arg3);
        Total22 := Num15;
        inc(Total22, Arg3);
        if (Total22<65521) and (Num10>Total22) then begin
          Total22 := Arg3;
          Total21 := Total11;
        end else begin
          dec(Total22, Num7 + Num18);
          Total21 := Total10;
        end;
        inc(Num22, Num24);
        byte(Arg2) := POctetAt03(Total21)^;
      end;
    end;
  end;
end;
{ Put char. }
procedure uPutChar(Arg: pointer; Arg2: byte);
begin
  PortResult := 0;
  with PFields10(Arg)^ do begin
    if Val21<>0 then begin
      if Num11<Num8 then begin
        asm
          pushf
          cli
        end;
        POctetAt03(Total13)^ := Arg2;
        inc(Num11);
        inc(Num19);
        if Total13=Total15 then begin
          Total13 := Total8;
        end;
        uStartTransmitter(Arg);
        asm
          popf
        end;
      end else begin
        SetApUart3(Arg, 12921);
        exit;
      end;
    end else begin
      if ((port[Num6 + 5]) and 32)=32 then begin
        port[Num6] := Arg2;
      end else begin
        SetApUart3(Arg, 12921);
        exit;
      end;
    end;
  end;
end;
{ Start transmitter. }
procedure uStartTransmitter(Arg: pointer);
var
  Arg9: array[1..4] of byte;
begin
  if (PField2(longint(Arg))^.v)<>0 then begin
    asm
      push word ptr Arg+2
      push word ptr Arg
      call RunApUart
    end;
  end;
end;
{ Char ready. }
function uCharReady(var Arg): byte;
var
  Arg9: array[1..4] of byte;
begin
  uCharReady := byte((TWordAt62(Arg).v)>0);
end;
{ Trans ready. }
function uTransReady(var Arg): byte;
begin
  with TFields11(Arg) do begin
    if Val21<>0 then begin
      uTransReady := byte(Num8>Num11);
    end else begin
      uTransReady := byte(((port[Num6 + 5]) and 32)=32);
    end;
  end;
end;
{ Send break. }
procedure uSendBreak(var Arg);
var
  Val46: byte;
  Val47: byte absolute Val46;
  Val48: byte;
  Val49: byte absolute Val48;
begin
  with TFields12(Arg) do begin
    PortResult := 0;
    Val47 := port[Num6 + 3];
    asm
      pushf
      cli
    end;
    repeat
      Val49 := port[Num6 + 5];
    until (Val49 and 32)=32;
    port[Num6] := 0;
    repeat
      Val49 := port[Num6 + 5];
    until (Val49 and 32)=32;
    port[Num6 + 3] := Val47 or 64;
    inline($EB/$00);
    repeat
      Val49 := port[Num6 + 5];
    until (Val49 and 64)=64;
    port[Num6 + 3] := Val47;
  end;
  asm
    popf
  end;
end;
{ Activate port. }
procedure uActivatePort(Arg: longint; Arg2: byte);
var
  Val46: byte;
  Val47: byte absolute Val46;
  Val48: byte;
  Val49: byte absolute Val48;
  Val50: byte;
  Val51: byte absolute Val50;
  Buf247: array[1..3] of byte;
  Num27: word absolute Buf247;
  Buf248: array[1..2] of byte;
  Num24: word absolute Buf248; label Branch15, Branch16, Branch17, Branch18, Branch19;
begin
  with PFields13(pointer(Arg))^ do begin
    asm
      pushf
      cli
    end;
    Val37 := 13;
    port[Num6 + 1] := 0;
    goto Branch15;
    Branch15: ;
    port[Num6 + 1] := Val37;
    Val35 := port[Num6 + 5];
    goto Branch16;
    Branch16: ;
    Val36 := port[Num6 + 6];
    goto Branch17;
    Branch17: ;
    Num24 := port[Num6];
    goto Branch18;
    Branch18: ;
    Num24 := port[Num6 + 2];
    Val32 := PortIrqsBuffer[Temp];
    case Val32 of
      0..7: begin
        Val51 := 1 shl Val32;
        Num27 := 33;
        Num13 := Num13 and 61439;
      end;
      8..15: begin
        Val51 := 1 shl (Val32 - 8);
        Num27 := 161;
        Num13 := Num13 or 4096;
      end;
    end;
    if Arg2<>0 then begin
      setintvec(Val3, UartTotalBuffer[Val6]);
    end;
    Val47 := port[Num27];
    Val49 := not Val51;
    port[Num27] := Val47 and Val49;
    if Val32>7 then begin
      Val49 := port[33];
      goto Branch19;
      Branch19: ;
      port[33] := Val49 and 251;
    end;
    Val33 := port[Num6 + 4];
    Val33 := Val33 or 8;
    port[Num6 + 4] := Val33;
    Val20 := 1;
    Val22 := 0;
  end;
  asm
    popf
  end;
end;
{ Ap uart set vector. }
procedure ApUartSetVector2(Arg: longint; Arg2: byte);
var
  Val46: byte;
  Val47: byte absolute Val46;
  Val48: byte;
  Val49: byte absolute Val48;
  Val52: array[1..2] of byte;
  Num22: word absolute Val52;
  Val54: byte;
  Val55: byte absolute Val54; label Branch20, Branch21, Branch22, Branch23, Branch24, Branch25;
begin
  with PFields14(pointer(Arg))^ do begin
    asm
      pushf
      cli
    end;
    Val33 := Val33 and 247;
    port[Num6 + 4] := Val33;
    goto Branch20;
    Branch20: ;
    port[Num6 + 1] := 0;
    goto Branch21;
    Branch21: ;
    Val55 := port[Num6 + 5];
    goto Branch22;
    Branch22: ;
    Val55 := port[Num6 + 6];
    goto Branch23;
    Branch23: ;
    Val55 := port[Num6];
    goto Branch24;
    Branch24: ;
    Val55 := port[Num6 + 2];
    case Val32 of
      0..7: begin
        Val47 := 1 shl Val32;
        Num22 := 33;
      end;
      8..15: begin
        Val47 := 1 shl (Val32 - 8);
        Num22 := 161;
      end;
    end;
    Val49 := port[Num22];
    goto Branch25;
    Branch25: ;
    port[Num22] := Val49 or Val47;
    if Arg2<>0 then begin
      setintvec(Val3, Addr4);
    end;
  end;
  asm
    popf
  end;
end;
{ Save port. }
procedure uSavePort(var Arg; var Arg2);
begin
  SaveUartState(word(Arg), Arg2);
end;
{ Restore port. }
procedure uRestorePort(var Arg; var Arg2);
var
  Val46: byte;
  Val47: byte absolute Val46; label Branch26, Branch27;
begin
  with TFields15(Arg) do begin
    RestoreUartState(Num6, TByteArray12(Arg2));
    Val35 := port[Num6 + 5];
    goto Branch26;
    Branch26: ;
    Val36 := port[Num6 + 6];
    Val47 := port[Num6];
    goto Branch27;
    Branch27: ;
    Val47 := port[Num6 + 2];
  end;
end;
{ Set the UART registers. }
procedure SetApUart3(Arg: pointer; Arg2: word);
begin
  PortResult := Arg2;
  with PFields16(Arg)^ do begin
    if @RunApPort2<>Addr2 then begin
      Temp3(Total19, @Arg2);
    end;
    if Val23<>0 then begin
      PortResult := PortResult mod 10000;
    end;
  end;
end;
{ Update line status. }
function uUpdateLineStatus(var Arg): byte;
var
  Arg9: array[1..4] of byte;
begin
  TOctetAt82(Arg).v := port[word(Arg) + 5];
  uUpdateLineStatus := TOctetAt82(Arg).v;
end;
{ Update modem status. }
function uUpdateModemStatus(var Arg): byte;
begin
  uUpdateModemStatus := TOctetAt80(Arg).v;
end;
{ Set the UART registers. }
procedure SetApUart4(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
begin
  PortResult := 0;
  with PFields17(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      if Arg5=0 then begin
        SetApUart3(pointer(Arg), 18904);
        exit;
      end;
      if ((Arg5 and 3)<>0) and ((CheckRange(Arg3, 10, Num7)=0) or (CheckRange(Arg4, 10, Arg3)=0)) then begin
        SetApUart3(pointer(Arg), 18901);
        exit;
      end;
      Val38 := 0;
      Val14 := 0;
      if FlagIsSet(Arg5, 4)<>0 then begin
        Val14 := 32;
        Val38 := Val38 or 32;
        if FlagIsSet(Arg5, 64)<>0 then begin
          Val38 := Val38 and 223;
        end;
      end;
      if FlagIsSet(Arg5, 8)<>0 then begin
        Val14 := Val14 or 16;
        Val38 := Val38 or 16;
        if FlagIsSet(Arg5, 128)<>0 then begin
          Val38 := Val38 and 239;
        end;
      end;
      Val39 := 0;
      Val13 := 0;
      if FlagIsSet(Arg5, 1)<>0 then begin
        Val13 := 1;
        Val39 := 1;
        if FlagIsSet(Arg5, 16)<>0 then begin
          Val39 := Val39 and 254;
        end;
      end;
      if FlagIsSet(Arg5, 2)<>0 then begin
        Val13 := Val13 or 2;
        Val39 := Val39 or 2;
        if FlagIsSet(Arg5, 32)<>0 then begin
          Val39 := Val39 and 253;
        end;
      end;
      Num20 := Arg3;
      Num16 := Arg4;
    end else begin
      Val13 := 0;
      Val14 := 0;
    end;
  end;
end;
{ H w flow get. }
function uHWFlowGet(var Arg): byte;
var
  Val48: byte;
  Val49: byte absolute Val48;
begin
  with TFields18(Arg) do begin
    if (Val13=0) and (Val14=0) then begin
      Val49 := 0;
    end else begin
      if (Val15<>0) and (Val16=1) then begin
        Val49 := 4;
      end else begin
        if Val16=1 then begin
          Val49 := 2;
        end else begin
          if Val15<>0 then begin
            Val49 := 3;
          end else begin
            Val49 := 1;
          end;
        end;
      end;
    end;
  end;
  uHWFlowGet := Val49;
end;
{ S w flow set. }
procedure uSWFlowSet(Arg: longint; Arg2: byte; Arg3: word; Arg4: word; Arg5: word);
begin
  PortResult := 0;
  with PFields19(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      if (FlagIsSet(Arg5, 1)<>0) and ((CheckRange(Arg3, 10, Num7)=0) or (CheckRange(Arg4, 10, Arg3)=0)) then begin
        SetApUart3(pointer(Arg), 18901);
        exit;
      end;
      Val8 := TFieldRec(Arg5).v;
      Num21 := Arg3;
      Num17 := Arg4;
      Val9 := 0;
      Val10 := 0;
    end else begin
      Val8 := 0;
    end;
  end;
end;
{ S w flow get. }
function uSWFlowGet(var Arg): byte;
var
  Val48: byte;
  Val49: byte absolute Val48;
begin
  with TFields20(Arg) do begin
    if Val8=0 then begin
      Val49 := 0;
    end else begin
      if (Val10<>0) and (Val9<>0) then begin
        Val49 := 4;
      end else begin
        if Val10<>0 then begin
          Val49 := 3;
        end else begin
          if Val9<>0 then begin
            Val49 := 2;
          end else begin
            Val49 := 1;
          end;
        end;
      end;
    end;
  end;
  uSWFlowGet := Val49;
end;
{ S w flow ctl. }
procedure uSWFlowCtl(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: byte);
begin
  with PFields21(Arg)^ do begin
    if (Arg4<>0) and (Val9<>0) then begin
      Val9 := 0;
      if Num11>0 then begin
        uStartTransmitter(Arg);
      end;
    end;
    if Arg2<>Arg3 then begin
      Val11 := Arg2;
      Val12 := Arg3;
    end;
  end;
end;
{ Buffer status. }
procedure uBufferStatus(var Arg; var Arg2; var Arg3; var Arg4; var Arg5);
begin
  with TFields22(Arg) do begin
    word(Arg2) := Num7 - Num9;
    word(Arg3) := Num8 - Num11;
    word(Arg4) := Num9;
    word(Arg5) := Num11;
  end;
end;
{ Buffer flush. }
procedure uBufferFlush(Arg: longint; Arg2: byte; Arg3: byte);
begin
  with PFields23(pointer(Arg))^ do begin
    if Arg2<>0 then begin
      asm
        pushf
        cli
      end;
      Total11 := Total9;
      Num9 := 0;
      asm
        popf
      end;
      if Val15<>0 then begin
        Val15 := 0;
        if FlagIsSet(Val13, 1)<>0 then begin
          uSetModem(pointer(Arg), FlagIsSet(Val39, 1), byte((Val33 and 2)=2));
        end;
        if FlagIsSet(Val13, 2)<>0 then begin
          uSetModem(pointer(Arg), byte((Val33 and 1)=1), FlagIsSet(Val39, 2));
        end;
      end;
      if (Val8<>0) and (Val10<>0) then begin
        Val10 := 0;
        uPutChar(pointer(Arg), Val11);
      end;
    end;
    if Arg3<>0 then begin
      asm
        pushf
        cli
      end;
      Total14 := Total13;
      Num11 := 0;
      asm
        popf
      end;
    end;
  end;
end;
{ Uart test. }
function UartTest1(Arg: word): byte;
var
  Val48: byte;
  Val49: byte absolute Val48;
  Val50: byte;
  Val51: byte absolute Val50;
  Val52: byte;
  Val53: byte absolute Val52; label Branch28, Branch29;
begin
  Val49 := (port[Arg + 1]) and 240;
  goto Branch28;
  Branch28: ;
  Val51 := (port[Arg + 2]) and 48;
  goto Branch29;
  Branch29: ;
  Val53 := (port[Arg + 4]) and 224;
  if (Val49=0) and (Val51=0) and (Val53=0) then begin
    UartTest1 := 1;
  end else begin
    UartTest1 := 0;
  end;
end;
{ Uart test. }
function UartTest2(Arg: word): byte;
var
  Val48: byte;
  Val49: byte absolute Val48; label Branch30, Branch31;
begin
  Val49 := port[Arg + 1];
  goto Branch30;
  Branch30: ;
  port[Arg + 1] := 0;
  goto Branch31;
  Branch31: ;
  if (port[Arg + 1])=0 then begin
    UartTest2 := 1;
  end else begin
    UartTest2 := 0;
  end;
  port[Arg + 1] := Val49;
end;
{ Classify uart. }
function ClassifyUart(Arg: word; Arg2: byte): byte;
var
  Val48: byte;
  Val49: byte absolute Val48;
  Val50: byte;
  Val51: byte absolute Val50;
  Val52: byte;
  Val53: byte absolute Val52;
  Val54: byte;
  Val55: byte absolute Val54; label Branch32, Branch33, Branch34, Branch35, Branch36;
begin
  if (Arg2<>0) and ((UartTest1(Arg)=0) or (UartTest2(Arg)=0)) then begin
    ClassifyUart := 0;
  end else begin
    Val55 := port[Arg + 7];
    goto Branch32;
    Branch32: ;
    port[Arg + 7] := UartFlag6;
    goto Branch33;
    Branch33: ;
    Val51 := port[Arg + 7];
    if Val51<>UartFlag6 then begin
      ClassifyUart := 1;
      exit;
    end else begin
      port[Arg + 7] := Val55;
      goto Branch34;
    end;
    Branch34: ;
    Val53 := port[Arg + 2];
    port[Arg + 2] := UartFlag4;
    goto Branch35;
    Branch35: ;
    Val49 := port[Arg + 2];
    if (Val53 and 192)<>192 then begin
      port[Arg + 2] := UartFlag3;
      goto Branch36;
      Branch36: ;
      port[Arg + 2] := UartFlag5;
    end;
    Val49 := Val49 shr 6;
    case Val49 of
      0: begin
        ClassifyUart := 2;
      end;
      2: begin
        ClassifyUart := 3;
      end;
      3: begin
        ClassifyUart := 4;
      end;
    end;
  end;
end;
{ Set fifo buffering. }
procedure SetFifoBuffering(Arg: word; Arg2: byte; Arg3: byte);
var
  Val46: byte;
  Val47: byte absolute Val46; label Branch37, Branch38;
begin
  if Arg2<>0 then begin
    if Arg3<4 then begin
      Val47 := 1;
    end else begin
      if Arg3<8 then begin
        Val47 := 65;
      end else begin
        if Arg3<14 then begin
          Val47 := 129;
        end else begin
          Val47 := 193;
        end;
      end;
    end;
    port[Arg + 2] := UartFlag3;
    goto Branch37;
    Branch37: ;
    port[Arg + 2] := Val47;
  end else begin
    port[Arg + 2] := UartFlag3;
    goto Branch38;
    Branch38: ;
    port[Arg + 2] := UartFlag5;
  end;
end;
{ Fifo status. }
function FifoStatus(Arg: word): byte;
var
  Val48: byte;
  Val49: byte absolute Val48;
begin
  Val49 := port[Arg + 2];
  if (Val49 and 192)=192 then begin
    FifoStatus := 1;
  end else begin
    FifoStatus := 0;
  end;
end;
{ Save the interrupt vector. }
procedure SaveUartState(Arg: word; var Arg2);
var
  Val46: byte;
  Val47: byte absolute Val46;
  Temp4: shortint absolute Val46; label Branch39, Branch40, Branch41, Branch42, Branch43, Branch44;
begin
  with TFields24(Arg2) do begin
    Val40 := port[Arg + 1];
    goto Branch39;
    Branch39: ;
    Val41 := port[Arg + 4];
    goto Branch40;
    Branch40: ;
    Val42 := port[Arg + 3];
    goto Branch41;
    Branch41: ;
    asm
      pushf
      cli
    end;
    port[Arg + 3] := Val42 or 128;
    goto Branch42;
    Branch42: ;
    Val43 := port[Arg + 0];
    goto Branch43;
    Branch43: ;
    Val44 := port[Arg + 1];
    goto Branch44;
    Branch44: ;
    port[Arg + 3] := Val42;
    asm
      popf
    end;
    if ClassifyUart(Arg, 0)=4 then begin
      Val45 := port[Arg + 2];
    end;
    for Val47 := 0 to 7 do begin
      if PortAddressesBuffer[Temp4]=Arg then begin
        getintvec(PortControlsBuffer[Temp4], Addr5);                        { Save the interrupt vector. }
        exit;
      end;
    end;
  end;
end;
{ Restore uart state. }
procedure RestoreUartState(Arg: word; Arg2: TByteArray12);
var
  Val57: byte;
  Val58: byte absolute Val57;
  Temp5: shortint absolute Val57; label Branch45, Branch46, Branch47, Branch48, Branch49, Branch50;
begin
  port[Arg + 1] := TDataFields2(Arg2).v;
  goto Branch45;
  Branch45: ;
  port[Arg + 4] := TDataFields3(Arg2).v;
  goto Branch46;
  Branch46: ;
  asm
    pushf
    cli
  end;
  port[Arg + 3] := (TDataFields4(Arg2).v) or 128;
  goto Branch47;
  Branch47: ;
  port[Arg + 0] := TDataFields5(Arg2).v;
  goto Branch48;
  Branch48: ;
  port[Arg + 1] := TDataFields6(Arg2).v;
  goto Branch49;
  Branch49: ;
  port[Arg + 3] := TDataFields4(Arg2).v;
  goto Branch50;
  Branch50: ;
  asm
    popf
  end;
  if ClassifyUart(Arg, 0)=4 then begin
    if ((TDataFields7(Arg2).v) and 192)<>192 then begin
      SetFifoBuffering(Arg, 0, 0);
    end else begin
      SetFifoBuffering(Arg, 1, 8);
    end;
  end;
  for Val58 := 0 to 7 do begin
    if PortAddressesBuffer[Temp5]=Arg then begin
      setintvec(PortControlsBuffer[Temp5], TDataFields8(Arg2).v);
    end;
  end;
end;
{ Set the UART registers. }
procedure SetApUart7;
begin
  ExitAddress := UartTotal;
end;
{ Install the service routine. }
procedure ActivateApUart;
begin
  IrqPAddr := @uInitPort;
  DigiBufPtr := @AllocateApUart;
  IrqPAddr2 := @ApUartSetVector;
  EngAddr10 := @uSetLine;
  FaxCAddr := @uGetLine;
  FaxCAddr2 := @uSetModem;
  EngAddr11 := @uGetModem;
  InfoAddr := @SetApUart2;
  UartAddr4 := @uPeekChar;
  UIAddr2 := @uPutChar;
  UartAddr5 := @uStartTransmitter;
  UIAddr3 := @uCharReady;
  DigiAddr := @uTransReady;
  KeysAddr := @uSendBreak;
  MainAddr := @uActivatePort;
  MainAddr2 := @ApUartSetVector2;
  MainAddr3 := @uSavePort;
  MainAddr4 := @uRestorePort;
  FaxCAddr3 := @SetApUart3;
  DigiAddr2 := @uUpdateLineStatus;
  DigiAddr3 := @uUpdateModemStatus;
  DigiAddr4 := @SetApUart4;
  DigiAddr5 := @uHWFlowGet;
  DigiAddr6 := @uSWFlowSet;
  DigiAddr7 := @uSWFlowGet;
  DigiAddr8 := @uSWFlowCtl;
  DigiAddr9 := @uBufferStatus;
  DigiAddr10 := @uBufferFlush;
  UartAddr6 := @SetApUart6;
end;
procedure UartIntOne; external;
procedure UartIntTwo; external;
procedure UartIntThree; external;
procedure UartIntFour; external;
{$F-}
procedure RunApUart; external;
{$F+}
{$F-}
procedure ProcessApUart; external;
{$F+}
begin
  UartAddr6 := @SetApUart6;
  UartTotal := ExitAddress;
  Slot5 := @SetApUart7;
  UartAddr := @UartIntOne;
  UartAddr2 := @UartIntTwo;
  UartAddr3 := @UartIntThree;
  UartBuf6Ptr := @UartIntFour;
  for UartNum := 1 to 4 do begin
    UartBuf7Buffer[UartNum] := 0;
  end;
  DigiAddr11 := @uPutChar;
end.
