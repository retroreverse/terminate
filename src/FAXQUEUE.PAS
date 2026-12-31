{ Temporary queue. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxQueue;
interface
uses TTypes;
procedure FaxQueueSetStatus(var Arg; Arg2: TStr20);
procedure FreeFaxQueue(var Arg);
procedure FaxQueueSetStatus6(Arg: pointer; var Arg2; Arg3: word);
procedure SetFaxQueue2(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5);
procedure SetFaxQueue(Arg: pointer; Arg2: pointer);
procedure PollFaxQueue(Arg: longint);
function FaxQueueSetStatus12(Arg: pointer): byte;
function GetFaxQueue(var Arg): byte;
procedure FaxQueueClearBuffer(var Arg; Arg2: byte);
procedure FaxQueueCallDos(var Arg);
function GetFaxQueue2: byte;
procedure FaxQueueSetStatus2(Arg: pointer; Arg2: TStr79; var Arg3);
procedure FaxQueueSetStatus3(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: word; var Arg5);
procedure FaxQueueSetStatus4(Arg: pointer; Arg2: byte; var Arg3);
procedure FaxQueueSetStatus5(Arg: pointer; Arg2: word; Arg3: word; Arg4: byte);
procedure FaxQueueSetStatus7(Arg: pointer; var Arg2);
procedure FaxQueueSetStatus8(Arg: pointer; Arg2: word; Arg3: word; Arg4: TStr79);
procedure RunFaxQueue(Arg: pointer; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: string; Arg7: TStr79; Arg8:
  string; Arg9: TStr79; var Arg10);
procedure FaxQueueCheckStatus(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; var Arg7; var Arg8; Arg9:
  word);
function FaxQueueSetStatus9(Arg: pointer): byte;
function FaxQueueSetStatus10(Arg: pointer): byte;
procedure FaxQueueSetStatus11(Arg: pointer);
implementation
uses Dos, Overlay, TermCnst, TermVars, FaxData, ApTimer, ApMisc, HeapUtil, StrCase;
type
  TFields=record case byte of 0: (Val: byte); 1: (Addr: pointer); 2: (Buf190: array[0..11] of byte; Num6: word); 3: (
  Buf191: array[0..9] of byte; Num7: word); 4: (Buf192: array[0..2344] of byte; Val2: byte); 5: (Buf193: array[0..17] of
  byte;
Total8: longint) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf194: array[0..41] of byte; Val3: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..21] of byte; Val4: byte) end;
  PFields3=^TFields3;
  TFields4=record case byte of 0: (Val5: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf196: array[0..13] of byte; Num8: word); 1: (Buf197: array[0..5] of byte; Num9:
  word);
2: (Idx: integer); 3: (Num10: word) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..21] of byte; Val4: byte) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Val5: byte) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf196: array[0..3] of byte; Num11: word); 1: (Buf197: array[0..6] of byte; Val6:
  byte);
2: (Buf198: array[0..5] of byte; Val7: byte); 3: (Num10: word); 4: (Buf199: array[0..1] of byte; Num12: word) end;
  PFields8=^TFields8;
  TFields9=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..21] of byte; Val4: byte) end;
  PFields9=^TFields9;
  TFields10=record case byte of 0: (Val5: byte) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf196: array[0..5] of byte; Val7: byte); 1: (Num10: word); 2: (Buf198: array[0..1] of
byte; Num12: word) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..21] of byte; Val4: byte) end;
  PFields12=^TFields12;
  TFields13=record case byte of 0: (Val5: byte) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Buf196: array[0..1] of byte; Num12: word); 1: (Buf197: array[0..3] of byte; Num11:
  word);
2: (Buf198: array[0..5] of byte; Val7: byte); 3: (Num10: word) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..21] of byte; Val4: byte) end;
  PFields15=^TFields15;
  TFields16=record case byte of 0: (Val5: byte) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf196: array[0..5] of byte; Val7: byte); 1: (Buf197: array[0..6] of byte; Val6:
  byte);
2: (Idx: integer); 3: (Num10: word) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..21] of byte; Val4: byte) end;
  PFields18=^TFields18;
  TFields19=record case byte of 0: (Val5: byte) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Buf196: array[0..13] of byte; Num8: word); 1: (Buf197: array[0..5] of byte; Num9:
  word);
2: (Num10: word) end; PFields20=^TFields20;
  TFields21=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..21] of byte; Val4: byte) end;
  PFields21=^TFields21;
  TFields22=record case byte of 0: (Val5: byte) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf196: array[0..1] of byte; Num12: word); 1: (Buf197: array[0..3] of byte; Num11:
  word);
2: (Buf198: array[0..13] of byte; Num8: word); 3: (Buf200: array[0..5] of byte; Num9: word); 4: (Num10: word) end;
  PFields23=^TFields23;
  TFields24=record case byte of 0: (Val8: byte) end; PFields24=^TFields24;
  TFields25=record case byte of 0: (Addr2: pointer); 1: (Buf201: array[0..42] of byte; Val9: byte); 2: (Buf202:
  array[0..21]
of byte; Val10: byte); 3: (Val11: byte); 4: (Buf203: array[0..2345] of byte; Val12: byte); 5: (Buf204: array[0..2344] of
  byte;
Val13: byte) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Buf196: array[0..7] of byte; Num13: word); 1: (Buf197: array[0..907] of byte;
Val14: byte); 2: (Buf198: array[0..906] of byte; Val15: byte) end; PFields26=^TFields26;
  TFields27=record case byte of 0: (Val16: byte); 1: (Buf205: array[0..0] of byte; Val17: byte); 2: (Buf206: array[0..1]
  of
byte; Num14: word); 3: (Buf207: array[0..3] of byte; Num15: word); 4: (Buf208: array[0..5] of byte; Val18: byte); 5: (
  Buf209: array[0..37] of byte; Val19: byte); 6: (Buf210: array[0..117] of byte; Val20: byte); 7: (Buf211: array[0..229]
  of byte;
Val21: byte); 8: (Buf212: array[0..253] of byte; Val22: byte) end; PFields27=^TFields27;
  TFields28=record case byte of 0: (Buf213: array[0..13] of byte; Num16: word); 1: (Buf214: array[0..5] of byte; Num17:
  word);
2: (Num18: word) end; PFields28=^TFields28;
  TFields29=record case byte of 0: (Val23: byte); 1: (Buf215: array[0..0] of byte; Val24: byte); 2: (Buf216: array[0..3]
  of
byte; Num19: word); 3: (Buf217: array[0..5] of byte; Num20: word); 4: (Buf218: array[0..7] of byte; Num21: word); 5: (
  Buf219: array[0..11] of byte; Val25: byte); 6: (Buf220: array[0..238] of byte; Val26: byte); 7: (Buf221: array[0..270]
  of byte;
Val27: byte); 8: (Buf222: array[0..302] of byte; Val28: byte) end; PFields29=^TFields29;
  TFields30=record case byte of 0: (Buf223: array[0..136] of byte; Val29: byte); 1: (Buf224: array[0..9] of byte;
Num22: word) end; PFields30=^TFields30;
  TFields31=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..17] of byte; Total8: longint) end;
  PFields31=^TFields31;
  TFields32=record case byte of 0: (Val5: byte) end; PFields32=^TFields32;
  TFields33=record case byte of 0: (Val8: byte) end; PFields33=^TFields33;
  TFields34=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..17] of byte; Total8: longint); 2: (
  Buf190: array[0..17] of byte; Temp: TCallBack7) end; PFields34=^TFields34;
  TFields35=record case byte of 0: (Val5: byte) end; PFields35=^TFields35;
  TFields36=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..5] of byte; Num23: word); 2: (Buf190:
  array[0..7] of
byte; Num24: word); 3: (Buf191: array[0..13] of byte; Total9: longint) end; PFields36=^TFields36;
  TFields37=record case byte of 0: (Buf194: array[0..7] of byte; Num25: word); 1: (Buf201: array[0..63] of byte; Val30:
  byte)
end; PFields37=^TFields37;
  TFields38=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..41] of byte; Val31: byte); 2: (Buf190:
  array[0..5]
of byte; Num23: word); 3: (Buf191: array[0..7] of byte; Num24: word); 4: (Buf192: array[0..13] of byte; Total9: longint);
  5: (
  Buf193: array[0..2424] of byte; Val32: byte); 6: (Buf225: array[0..11] of byte; Num6: word); 7: (Buf226: array[0..4] of
  byte;
Val33: byte); 8: (Buf227: array[0..9] of byte; Num7: word); 9: (Buf228: array[0..2424] of byte; Temp2: TByteArray8) end;
  PFields38=^TFields38;
  TFields39=record case byte of 0: (Buf194: array[0..386] of byte; Temp3: TByteArray8); 1: (Buf201: array[0..63] of byte;
Val30: byte); 2: (Buf202: array[0..11] of byte; Num26: word); 3: (Buf229: array[0..386] of byte; Val34: byte); 4: (
  Buf203: array[0..345] of byte; Val35: byte); 5: (Buf204: array[0..185] of byte; Val36: byte); 6: (Buf230: array[0..265]
  of byte;
 Val37: byte); 7: (Buf231: array[0..345] of byte; Temp4: string); 8: (Buf232: array[0..185] of byte; Temp5: string);
9: (Buf233: array[0..650] of byte; Temp6: string); 10: (Buf234: array[0..265] of byte; Temp7: string); 11: (
  Buf235: array[0..7] of byte; Num25: word) end; PFields39=^TFields39;
  TFields40=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..41] of byte; Val31: byte); 2: (Buf190:
  array[0..11]
of byte; Num6: word) end; PFields40=^TFields40;
  TFields41=record case byte of 0: (Buf194: array[0..11] of byte; Num26: word); 1: (Buf201: array[0..386] of byte;
Val34: byte) end; PFields41=^TFields41;
  TFields42=record case byte of 0: (Addr: pointer); 1: (Buf195: array[0..41] of byte; Val31: byte); 2: (Buf190:
  array[0..5]
of byte; Num23: word); 3: (Buf191: array[0..7] of byte; Num24: word); 4: (Buf192: array[0..13] of byte; Total9: longint);
  5: (
  Buf193: array[0..4] of byte; Val33: byte); 6: (Buf225: array[0..2424] of byte; Val32: byte); 7: (Buf226: array[0..11]
  of byte;
Num6: word); 8: (Buf227: array[0..3] of byte; Val38: byte); 9: (Buf228: array[0..2424] of byte; Temp2: TByteArray8) end;
  PFields42=^TFields42;
  TFields43=record case byte of 0: (Buf194: array[0..386] of byte; Temp3: TByteArray8); 1: (Buf201: array[0..63] of byte;
Val30: byte); 2: (Buf202: array[0..11] of byte; Num26: word); 3: (Buf229: array[0..386] of byte; Val34: byte); 4: (
  Buf203: array[0..185] of byte; Temp8: TStr79); 5: (Buf204: array[0..185] of byte; Temp5: string); 6: (Buf230:
  array[0..7] of
byte; Num25: word) end; PFields43=^TFields43;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Get fax queue. }
function GetFaxQueue(var Arg): byte;
var
  Val39: byte;
  Val40: byte absolute Val39;
begin
  Val40 := 0;
  while (Val40<255) and ((TOctetAt0(Arg)[Val40 + 1])<>0) do begin
    inc(Val40);
  end;
  GetFaxQueue := Val40;
end;
{ Initialise the work area. }
procedure FaxQueueClearBuffer(var Arg; Arg2: byte);
begin
  fillchar(Arg, 20, 0);
  byte(Arg) := Arg2;
end;
{ Call the Multiplex interrupt. }
procedure FaxQueueCallDos(var Arg);
begin
  TOctetAt1(Arg).v := 203;
  FaxQNum5 := byte(Arg);
  intr(47, Registers(TByteArray20(Arg)));
  FaxQNum6 := word(Arg);
end;
{ Get fax queue. }
function GetFaxQueue2: byte;
var
  Buf236: array[1..21] of byte;
  Val41: byte absolute Buf236;
begin
  FaxQueueClearBuffer(Val41, 0);
  FaxQueueCallDos(Val41);
  GetFaxQueue2 := byte(Val41=255);
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus(var Arg; Arg2: TStr20);
begin
  if GetFaxQueue2=0 then begin
    SetPortStatus(9804);
  end else begin
    if TryGetMem(Arg, 2433)=0 then begin
      SetPortStatus(8);
    end else begin
      with PFields(pointer(Arg))^ do begin
        FaxDataSetStatus(Val, Arg2);
        if PortStatus<>0 then begin
          ReleaseMem(Arg, 2433);
        end else begin
          with PFields2(Addr)^ do begin
            Num6 := FaxQNum4;
            Val3 := 4;
          end;
          Num7 := 1;
          Val2 := 0;
          Total8 := 0;
        end;
      end;
    end;
  end;
end;
{ Free fax queue. }
procedure FreeFaxQueue(var Arg);
var
  Arg11: array[1..4] of byte;
begin
  FreeFaxData(pointer(Arg)^);
  ReleaseMem(Arg, 2433);
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus2(Arg: pointer; Arg2: TStr79; var Arg3);
var
  Buf237: array[1..82] of byte;
  Buf238: array[0..1] of byte absolute Buf237;
  Val42: byte absolute Buf237;
begin
  with PFields3(Arg)^ do begin
    with PFields4(Addr)^ do begin
      FaxQueueClearBuffer(Val4, 1);
      move(TOctetView16(Arg2).v, Val42, TOctetView15(Arg2).v);
      Buf238[TOctetView15(Arg2).v] := 0;
      with PFields5(@Val4)^ do begin
        Num8 := sseg;
        Num9 := ofs(Val42);
        FaxQueueCallDos(Val4);
        if Idx>0 then begin
          SetPortStatus(0);
          word(Arg3) := Num10;
        end else begin
          word(Arg3) := 0;
          SetPortStatus(word(-longint(Num10)));
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus3(Arg: pointer; Arg2: byte; Arg3: byte; Arg4: word; var Arg5);
begin
  with PFields6(Arg)^ do begin
    with PFields7(Addr)^ do begin
      with PFields8(@Val4)^ do begin
        FaxQueueClearBuffer(Val4, 5);
        Num11 := Arg4;
        Val6 := Arg3;
        Val7 := Arg2;
        FaxQueueCallDos(Val4);
        if Num10=0 then begin
          SetPortStatus(0);
          word(Arg5) := Num12;
        end else begin
          SetPortStatus(word(-longint(Num10)));
          word(Arg5) := 0;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus4(Arg: pointer; Arg2: byte; var Arg3);
begin
  with PFields9(Arg)^ do begin
    with PFields10(Addr)^ do begin
      with PFields11(@Val4)^ do begin
        FaxQueueClearBuffer(Val4, 6);
        Val7 := Arg2;
        FaxQueueCallDos(Val4);
        if Num10=0 then begin
          SetPortStatus(0);
          word(Arg3) := Num12;
        end else begin
          SetPortStatus(word(-longint(Num10)));
          word(Arg3) := 0;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus5(Arg: pointer; Arg2: word; Arg3: word; Arg4: byte);
begin
  with PFields12(Arg)^ do begin
    with PFields13(Addr)^ do begin
      with PFields14(@Val4)^ do begin
        FaxQueueClearBuffer(Val4, 8);
        Num12 := Arg2;
        Num11 := Arg3;
        Val7 := Arg4;
        FaxQueueCallDos(Val4);
        if Num10=0 then begin
          SetPortStatus(0);
        end else begin
          SetPortStatus(word(-longint(Num10)));
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus6(Arg: pointer; var Arg2; Arg3: word);
begin
  with PFields15(Arg)^ do begin
    with PFields16(Addr)^ do begin
      with PFields17(@Val4)^ do begin
        FaxQueueClearBuffer(Val4, 15);
        Val7 := TFieldRec(Arg3).v;
        Val6 := byte(Arg2);
        FaxQueueCallDos(Val4);
        if Idx>=0 then begin
          SetPortStatus(0);
          word(Arg2) := Num10;
        end else begin
          word(Arg2) := 0;
          SetPortStatus(word(-longint(Num10)));
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus7(Arg: pointer; var Arg2);
begin
  with PFields18(Arg)^ do begin
    with PFields19(Addr)^ do begin
      with PFields20(@Val4)^ do begin
        FaxQueueClearBuffer(Val4, 16);
        Num8 := seg(Arg2);
        Num9 := ofs(Arg2);
        FaxQueueCallDos(Val4);
        if Num10=0 then begin
          SetPortStatus(0);
        end else begin
          SetPortStatus(word(-longint(Num10)));
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxQueueSetStatus8(Arg: pointer; Arg2: word; Arg3: word; Arg4: TStr79);
var
  Buf237: array[1..82] of byte;
  Buf238: array[0..1] of byte absolute Buf237;
  Val42: byte absolute Buf237;
begin
  with PFields21(Arg)^ do begin
    with PFields22(Addr)^ do begin
      with PFields23(@Val4)^ do begin
        move(TOctetView16(Arg4).v, Val42, TOctetView15(Arg4).v);
        Buf238[TOctetView15(Arg4).v] := 0;
        FaxQueueClearBuffer(Val4, 20);
        Num12 := Arg2;
        Num11 := Arg3;
        Num8 := sseg;
        Num9 := ofs(Val42);
        FaxQueueCallDos(Val4);
        if Num10=0 then begin
          SetPortStatus(0);
        end else begin
          SetPortStatus(word(-longint(Num10)));
        end;
      end;
    end;
  end;
end;
{ Run fax queue. }
procedure RunFaxQueue(Arg: pointer; Arg2: word; Arg3: word; Arg4: word; Arg5: word; Arg6: string; Arg7: TStr79; Arg8:
  string; Arg9: TStr79; var Arg10);
var
  Buf239: array[1..4] of byte;
  Num27: word absolute Buf239;
  Buf240: array[1..2] of byte;
  Num28: word absolute Buf240;
  Buf241: array[1..2] of byte;
  Num29: word absolute Buf241;
  Val43: byte;
  Val44: byte absolute Val43;
  Buf242: array[1..5] of byte;
  Val45: byte absolute Buf242;
  Total10: longint absolute Buf242;
  Addr3: pointer absolute Buf242;
  Buf243: array[1..4] of byte;
  Total11: longint absolute Buf243;
  Addr4: pointer absolute Buf243;
  Num30: word absolute Buf243;
  Buf244: array[1..112] of byte;
  Val46: byte;
  Val47: byte absolute Val46;
  Val48: byte;
  Val49: byte;
  Num31: word absolute Val49;
  Val50: byte;
  Buf245: array[1..4] of byte;
  Val51: byte;
  Total12: longint absolute Val51;
  Val52: byte;
  Buf246: array[1..4] of byte;
  Val53: byte;
  Val54: byte absolute Val53;
  Val55: byte;
  Val56: byte absolute Val55;
  Buf247: array[1..128] of byte;
  Temp9: file absolute Buf247;
  Buf248: array[1..254] of byte;
  Val57: byte;
  Val58: byte absolute Val57;
  Val59: byte;
  Val60: byte absolute Val59;
  Temp10: string absolute Val59;
  Buf249: array[1..80] of byte;
  Temp11: TStr79 absolute Buf249;
  { Check the result of the port operation. }
  function FaxQueueAssignFile(var Temp12): byte;
  var
    Buf250: array[1..257] of byte;
    Temp13: text absolute Buf250;
    Buf251: array[1..2] of byte;
    Num32: word absolute Buf251;
    Val61: byte;
    Val62: byte absolute Val61;
    Arg11: array[1..4] of byte;
  begin
    with PFields24(PPointerAt0(longint(Arg))^)^ do begin
      FaxQueueAssignFile := 0;
      assign(Temp13, Arg9);
      reset(Temp13);
      SetPortStatus(ioresult);
      if PortStatus=0 then begin
        fillchar(Temp12, 2048, 0);
        Num32 := 0;
        Val62 := 0;
        repeat
          readln(Temp13, Temp10);
          Val62 := byte(eof(Temp13));
          Temp10 := FaxDataCopyText(Arg, Temp10);
          if (Val60 + Num32)<2048 then begin
            move(Val58, TOctetAt0(Temp12)[Num32], Val60);
            inc(Num32, Val60);
            move(FaxQFlag, TOctetAt0(Temp12)[Num32], 2);
            inc(Num32, 2);
          end else begin
            Val62 := 1;
          end;
        until Val62<>0;
        close(Temp13);
        if ioresult<>0 then begin
        end;
        Num27 := Num32;
        FaxQueueAssignFile := 1;
      end;
    end;
  end;
  { Read the next block. }
  function FaxQueueReadBlock: word;
  var
    Buf252: array[1..2] of byte;
    Num33: word absolute Buf252;
    Buf253: array[1..2] of byte;
    Num34: word absolute Buf253;
    Buf254: array[1..2] of byte;
    Num35: word absolute Buf254;
    Buf255: array[1..2] of byte;
    Num36: word absolute Buf255;
    Buf256: array[1..2] of byte;
    Num37: word absolute Buf256;
    Buf257: array[1..128] of byte;
    Temp14: file absolute Buf257;
    Buf258: array[1..256] of byte;
    Temp15: text absolute Buf258;
    Buf259: array[1..4100] of byte;
    Buf260: array[0..1] of longint absolute Buf259;
    Val63: byte absolute Buf259;
  begin
    FaxQueueReadBlock := 0;
    case Val56 of
      0: begin
        assign(Temp15, Arg7);
        reset(Temp15);
        SetPortStatus(ioresult);
        Num33 := 0;
        Num34 := 0;
        while (PortStatus=0) and ((byte(eof(Temp15)))=0) do begin
          readln(Temp15, Temp10);
          SetPortStatus(ioresult);
          inc(Num33);
          if (pos(#12, Temp10)<>0) or (Num33>FaxQNum) then begin
            inc(Num34);
            Num33 := 0;
          end;
        end;
        close(Temp15);
        if ioresult<>0 then begin
        end;
        if Num33<>0 then begin
          inc(Num34);
        end;
        FaxQueueReadBlock := Num34;
      end;
      1: begin
        FaxQueueReadBlock := 1;
      end;
      2: begin
        assign(Temp14, Arg7);
        reset(Temp14, 1);
        blockread(Temp14, Val63, 4100, Num36);                          { Read the next block. }
        close(Temp14);
        SetPortStatus(ioresult);
        if PortStatus<>0 then begin
          exit;
        end;
        if Num36<1028 then begin
          Num35 := (Num36 - 4) div 4;
        end else begin
          Num35 := 1024;
        end;
        Num37 := 1;
        while (Num37<=Num35) and (Buf260[Num37]<>0) do begin
          inc(Num37);
        end;
        FaxQueueReadBlock := Num37 - 1;
      end;
      else begin
        FaxQueueReadBlock := 1;
      end;
    end;
  end;
begin
  with PFields25(Arg)^ do begin
    with PFields26(Addr2)^ do begin
      if FlagIsSet(Num13, 8)=0 then begin
        fillchar(Val9, 2302, 0);
        with PFields27(@Val9)^ do begin
          Val16 := TFieldRec(Arg2).v;
          Val17 := TFieldRec(Arg3).v;
          Num14 := Arg4;
          Num15 := Arg5;
          move(TOctetView6(Arg6).v, Val18, TOctetView5(Arg6).v);
          move(TOctetView16(Arg7).v, Val19, TOctetView15(Arg7).v);
          move(TOctetView6(Arg8).v, Val20, TOctetView5(Arg8).v);
          Val21 := 0;
          if (TOctetView15(Arg9).v)<>0 then begin
            if FaxQueueAssignFile(Val22)=0 then begin
              exit;
            end;
            Val21 := 1;
          end;
        end;
        with PFields28(@Val10)^ do begin
          FaxQueueClearBuffer(Val10, 21);
          Num16 := seg(Val11);
          Num17 := ofs(Val9);
          FaxQueueCallDos(Val10);
          if Num18>0 then begin
            SetPortStatus(0);
            word(Arg10) := Num18;
          end else begin
            SetPortStatus(word(-longint(Num18)));
            word(Arg10) := 0;
          end;
        end;
      end else begin
        Num28 := 2559;
        if TryGetMem(Val45, Num28)=0 then begin
          word(Arg10) := 0;
          SetPortStatus(8);
        end else begin
          fillchar(Addr3^, Num28, 0);
          with PFields29(Addr3)^ do begin
            Val23 := 0;
            Val24 := TFieldRec(Arg2).v;
            Num19 := Arg4;
            Num20 := Arg5;
            if (TOctetView15(Arg7).v)=0 then begin
              Num21 := 0;
            end else begin
              Num21 := 1;
            end;
            move(TOctetView6(Arg8).v, Val25, TOctetView5(Arg8).v);
            move(TOctetView6(Arg6).v, Val26, TOctetView5(Arg6).v);
            move(Val14, Val27, Val15);
            move(Val12, Val28, Val13);
          end;
          fillchar(Val56, 128, 0);
          Val54 := TFieldRec(Arg3).v;
          Val44 := pos('.', Arg7);
          if Val44=0 then begin
            Val56 := 0;
          end else begin
            Temp10 := copy(Arg7, Val44 + 1, 3);
            Temp10 := UpperText(Temp10);
            if Temp10='PCX' then begin
              Val56 := 1;
            end else begin
              if Temp10='DCX' then begin
                Val56 := 2;
              end else begin
                Val56 := 0;
              end;
            end;
          end;
          assign(Temp9, Arg7);
          reset(Temp9, 1);
          Total12 := filesize(Temp9);
          close(Temp9);
          if ioresult<>0 then begin
          end;
          Num31 := FaxQueueReadBlock;
          if PortStatus<>0 then begin
            exit;
          end;
          move(TOctetView16(Arg7).v, Val47, TOctetView15(Arg7).v);
          Total11 := Total10;
          inc(Num30, 383);
          with PFields30(Addr3)^ do begin
            if (TOctetView15(Arg9).v)<>0 then begin
              if FaxQueueAssignFile(Addr4^)=0 then begin
                ReleaseMem(Val45, Num28);
                exit;
              end;
              Val29 := 1;
              Num22 := Num27 + 383;
            end else begin
              Num27 := 0;
              Val29 := 0;
              Num22 := 383;
            end;
          end;
          move(Val56, POctetAt02(Total10)^[PWordAt10(Total10)^.v], 128);
          getdir(0, Temp11);
          Temp10 := GetStrCase(Temp11)+'TEMP.QUE';
          assign(Temp9, Temp10);
          rewrite(Temp9, 1);
          blockwrite(Temp9, Addr3^, Num27 + 511, Num29);                { Write the buffered data. }
          close(Temp9);
          SetPortStatus(ioresult);
          if (Num27 + 511)<>Num29 then begin
            SetPortStatus(101);
          end;
          ReleaseMem(Val45, Num28);
          FaxQueueSetStatus2(Arg, Temp10, Arg10);
        end;
      end;
    end;
  end;
end;
{ Set fax queue. }
procedure SetFaxQueue(Arg: pointer; Arg2: pointer);
begin
  with PFields31(Arg)^ do begin
    with PFields32(Addr)^ do begin
      Total8 := longint(Arg2);
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxQueueCheckStatus(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5; var Arg6; var Arg7; var Arg8; Arg9:
  word);
var
  Buf261: array[1..114] of byte;
  Val64: byte absolute Buf261;
  Buf262: array[1..2] of byte;
  Num38: word absolute Buf262;
  Buf263: array[1..10] of byte;
  Total13: longint absolute Buf263;
  Buf264: array[1..168] of byte;
  Val65: byte absolute Buf264;
  Buf244: array[1..86] of byte;
  Val66: byte;
  Num39: word absolute Val66;
  Buf265: array[1..129] of byte;
  Num40: word absolute Buf265;
  Buf266: array[1..2] of byte;
  Val67: byte absolute Buf266;
  Val68: byte;
  Val69: byte absolute Val68;
  Arg11: array[1..4] of byte;
begin
  with PFields33(PPointerAt0(longint(Arg))^)^ do begin
    FaxQueueSetStatus7(Arg, Val67);
    if PortStatus=0 then begin
      byte(Arg2) := Val67;
      word(Arg3) := Num40;
      word(Arg4) := Num39;
      Val69 := GetFaxQueue(Val65);
      move(Val65, TOctetAt1(Arg8).v, Val69);
      byte(Arg8) := Val69;
      longint(Arg6) := Total13;
      word(Arg5) := Num38;
      Val69 := GetFaxQueue(Val64);
      move(Val64, TOctetAt1(Arg7).v, Val69);
      byte(Arg7) := Val69;
    end;
  end;
end;
{ Check the result of the port operation. }
function FaxQueueSetStatus9(Arg: pointer): byte;
begin
  with PFields34(Arg)^ do begin
    with PFields35(Addr)^ do begin
      if Total8<>0 then begin
        if Temp<>0 then begin
          SetPortStatus(2926);
          FaxQueueSetStatus9 := 1;
        end else begin
          FaxQueueSetStatus9 := 0;
        end;
      end else begin
        FaxQueueSetStatus9 := 0;
      end;
    end;
  end;
end;
{ Set fax queue. }
procedure SetFaxQueue2(Arg: pointer; var Arg2; var Arg3; var Arg4; var Arg5);
var
  Buf244: array[1..2] of byte;
  Val70: byte;
  Val71: byte absolute Val70;
  Buf267: array[1..3] of byte;
  Val72: byte absolute Buf267;
  Buf268: array[1..80] of byte;
  Val73: byte absolute Buf268;
begin
  with PFields36(Arg)^ do begin
    with PFields37(Addr)^ do begin
      if FlagIsSet(Num25, 2)=0 then begin
        FaxQueueCheckStatus(Arg, Val71, Val72, Arg3, Arg2, Arg4, Val73, Val30, 20);
      end else begin
        word(Arg2) := Num23;
        word(Arg3) := Num24;
        longint(Arg4) := Total9;
        longint(Arg5) := 0;
      end;
    end;
  end;
end;
{ Check for timeout. }
function FaxQueueSetStatus10(Arg: pointer): byte;
var
  Buf269: array[1..3] of byte;
  Val74: byte absolute Buf269;
  Val75: byte;
  Val76: byte absolute Val75;
  Buf270: array[1..3] of byte;
  Val77: byte absolute Buf270;
  Num41: word absolute Buf270;
  Buf271: array[1..2] of byte;
  Val78: byte absolute Buf271;
  Num42: word absolute Buf271;
  Buf272: array[1..2] of byte;
  Val79: byte absolute Buf272;
  Num43: word absolute Buf272;
  Buf273: array[1..4] of byte;
  Val80: byte absolute Buf273;
  Total14: longint absolute Buf273;
  Buf274: array[1..80] of byte;
  Val81: byte absolute Buf274;
begin
  with PFields38(Arg)^ do begin
    with PFields39(Addr)^ do begin
      if (PortStatus<>2926) and (FaxQueueSetStatus9(Arg)<>0) then begin
        Val31 := 4;
      end;
      if (Val31<>1) and (TimerExpired(Temp3)<>0) then begin
        FaxQueueCheckStatus(Arg, Val76, Val77, Val78, Val79, Val80, Val81, Val30, 20);
        Num23 := Num43;
        Num24 := Num42;
        Total9 := Total14;
        if PortStatus=0 then begin
          case Num41 of
            0, 1: begin
              Num26 := 20;
            end;
            2: begin
              Num26 := 2;
            end;
            3: begin
              Num26 := 4;
            end;
            5: begin
              SetPortStatus(2926);
            end;
          end;
          NewTimer(Val32, FaxQNum2);                                    { Start the timeout. }
        end else begin
          if PortStatus=514 then begin
            Num26 := 20;
          end else begin
            Val31 := 4;
          end;
        end;
        RunFaxData(Arg, 0, 0);
        NewTimer(Val34, Num6);
      end;
      case Val31 of
        1: begin
          Num26 := 20;
          RunFaxData(Arg, 1, 0);
          NewTimer(Val34, Num6);
          Val31 := 2;
          Val33 := 0;
        end;
        2: begin
          if GetFaxData(Arg, Val35, 40, Val36, Val37)<>0 then begin
            RunFaxData2(Arg, Temp4, Temp5, 0);
            RunFaxQueue(Arg, Num7, 0, 0, 0, Temp6, Temp5, Temp4, Temp7, Val74);
            if PortStatus=0 then begin
              RunFaxData2(Arg, Temp4, Temp5, 1);
            end else begin
              RunFaxData2(Arg, Temp4, Temp5, 2);
            end;
          end else begin
            if FlagIsSet(Num25, 2)<>0 then begin
              Val31 := 3;
            end else begin
              SetPortStatus(0);
              RunFaxData(Arg, 0, 1);
              Val31 := 5;
            end;
            NewTimer(Val32, FaxQNum2);                                  { Start the timeout. }
          end;
        end;
        3: begin
          if TimerExpired(Temp2)<>0 then begin
            SetPortStatus(0);
            RunFaxData(Arg, 0, 1);
            Val31 := 5;
          end;
        end;
        4: begin
          RunFaxData(Arg, 0, 1);
          Val31 := 5;
        end;
      end;
    end;
    if Val31=5 then begin
      FaxQueueSetStatus10 := 3;
    end else begin
      FaxQueueSetStatus10 := 1;
    end;
  end;
end;
{ Start the timeout. }
procedure FaxQueueSetStatus11(Arg: pointer);
begin
  with PFields40(Arg)^ do begin
    with PFields41(Addr)^ do begin
      SetPortStatus(0);
      Num26 := 20;
      Val31 := 1;
      NewTimer(Val34, Num6);
    end;
  end;
end;
{ Poll fax queue. }
procedure PollFaxQueue(Arg: longint);
var
  Val82: byte;
  Val83: byte absolute Val82;
begin
  FaxQueueSetStatus11(pointer(Arg));
  repeat
    Val83 := FaxQueueSetStatus10(pointer(Arg));
  until Val83=3;
end;
{ Check for timeout. }
function FaxQueueSetStatus12(Arg: pointer): byte;
var
  Buf269: array[1..3] of byte;
  Val74: byte absolute Buf269;
  Num44: word absolute Buf269;
  Val75: byte;
  Val76: byte absolute Val75;
  Buf270: array[1..3] of byte;
  Val77: byte absolute Buf270;
  Num41: word absolute Buf270;
  Buf271: array[1..2] of byte;
  Val78: byte absolute Buf271;
  Num42: word absolute Buf271;
  Buf272: array[1..2] of byte;
  Val79: byte absolute Buf272;
  Num43: word absolute Buf272;
  Buf273: array[1..4] of byte;
  Val80: byte absolute Buf273;
  Total14: longint absolute Buf273;
  Buf274: array[1..80] of byte;
  Val81: byte absolute Buf274;
  Arg11: array[1..256] of byte;
begin
  with PFields42(Arg)^ do begin
    with PFields43(Addr)^ do begin
      if (PortStatus<>2926) and (FaxQueueSetStatus9(Arg)<>0) then begin
        Val31 := 4;
      end;
      if (Val31<>1) and (TimerExpired(Temp3)<>0) then begin
        FaxQueueCheckStatus(Arg, Val76, Val77, Val78, Val79, Val80, Val81, Val30, 20);
        Num23 := Num43;
        Num24 := Num42;
        Total9 := Total14;
        if (PortStatus=0) and (Val33=0) then begin
          Val33 := byte(Num41<>0);
          if Val33<>0 then begin
            RunFaxData(Arg, 1, 0);
          end;
        end else begin
          if (PortStatus<>0) and (Val33<>0) then begin
            NewTimer(Val32, 0);                                         { Start the timeout. }
            Val33 := 0;
            SetPortStatus(0);
            RunFaxData(Arg, 0, 1);
          end;
        end;
        if PortStatus=0 then begin
          case Num41 of
            0: begin
              if Val33<>0 then begin
                NewTimer(Val32, 0);
                Val33 := 0;
                SetPortStatus(0);
                RunFaxData(Arg, 0, 1);
              end else begin
                Num26 := 20;
              end;
            end;
            1: begin
              Num26 := 20;
            end;
            4: begin
              Num26 := 24;
            end;
            5: begin
              SetPortStatus(2926);
            end;
          end;
        end else begin
          if PortStatus=514 then begin
            Num26 := 20;
            SetPortStatus(0);
          end else begin
            Val31 := 4;
          end;
        end;
        if Val33<>0 then begin
          RunFaxData(Arg, 0, 0);
          NewTimer(Val34, Num6);                                        { Start the timeout. }
        end;
      end;
      case Val31 of
        1: begin
          Num26 := 20;
          NewTimer(Val34, Num6);
          Val31 := 3;
          Val33 := 0;
          Val38 := 1;
        end;
        3: begin
          if Val33<>0 then begin
            FaxQueueSetStatus12 := 1;
            exit;
          end;
          if (Val38<>0) and (TimerExpired(Temp2)=0) then begin
            FaxQueueSetStatus12 := 1;
            exit;
          end;
          if Val38<>0 then begin
            FaxQueueSetStatus3(Arg, 1, 0, 0, Val74);
            Val38 := 0;
          end else begin
            FaxQueueSetStatus4(Arg, 1, Val74);
          end;
          if PortStatus=0 then begin
            Temp8 := GetFaxData2(Arg);
            RunFaxData2(Arg, '', Temp5, 3);
            FaxQueueSetStatus8(Arg, Num44, 1, Temp5);
            if PortStatus=0 then begin
              RunFaxData2(Arg, '', Temp5, 4);
              FaxQueueSetStatus5(Arg, Num44, 0, 1);
            end else begin
              RunFaxData2(Arg, '', Temp5, 6);
            end;
          end else begin
            Val38 := 1;
            if FlagIsSet(Num25, 2)=0 then begin
              RunFaxData(Arg, 0, 1);
              Val31 := 5;
            end else begin
              NewTimer(Val32, FaxQNum3);                                { Start the timeout. }
            end;
          end;
        end;
        4: begin
          if Val33<>0 then begin
            RunFaxData(Arg, 0, 1);
          end;
          Val31 := 5;
        end;
      end;
    end;
    if Val31=5 then begin
      FaxQueueSetStatus12 := 3;
    end else begin
      FaxQueueSetStatus12 := 1;
    end;
  end;
end;
end.
