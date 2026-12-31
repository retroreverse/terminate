{ Xmodem block transfers. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApXmodem;
interface
uses TTypes;
procedure RunApXmodem(var Arg; Arg2: longint; Arg3: byte; Arg4: byte);
procedure FreeApXmodem3(var Arg);
procedure Set1KMode(Arg: pointer; Arg2: byte);
procedure SetApXmodem5(Arg: pointer; Arg2: byte);
procedure SendHandshakeChar(Arg: pointer; Arg2: byte);
function ApXmodemSetStatus6(Arg: pointer): byte;
procedure ApXmodemCheckStatus(Arg: pointer);
procedure ApXmodemSetStatus14(Arg: pointer);
function RunApXmodem2(Arg: pointer): byte;
procedure ApXmodemCheckStatus2(Arg: pointer);
procedure ProcessApXmodem(Arg: pointer; var Arg2; Arg3: word; Arg4: byte);
function GetHandshakeChar(Arg: pointer): byte;
procedure ApXmodemSetStatus4(Arg: pointer; var Arg2; var Arg3; var Arg4);
procedure ApXmodemSetStatus(Arg: pointer);
function ApXmodemStartTimer(Arg: pointer): byte;
function ApXmodemSetStatus10(Arg: pointer): byte;
function ApXmodemSetStatus3(Arg: pointer): byte;
function ApXmodemSetStatus2(Arg: pointer): byte;
function ApXmodemSetStatus13(Arg: pointer; var Arg2): byte;
procedure ApXmodemSetStatus8(var Arg; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: word);
procedure ApXmodemSetStatus9(Arg: pointer);
procedure ApXmodemSetStatus11(Arg: pointer; Arg2: byte);
function ApXmodemSetStatus12(Arg: pointer): byte;
procedure ApXmodemSetStatus5(Arg: pointer);
implementation
uses Dos, Overlay, TermCnst, TermVars, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  TFields=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..4] of byte; Val: byte); 2: (Buf191: array[0..5] of
byte; Val2: byte); 3: (Buf192: array[0..6] of byte; Val3: byte); 4: (Buf193: array[0..7] of byte; Val4: byte); 5: (
  Buf194: array[0..10] of byte; Num6: word); 6: (Buf195: array[0..8] of byte; Val5: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf196: array[0..365] of byte; Num7: word); 1: (Buf197: array[0..367] of byte;
Num8: word); 2: (Buf198: array[0..362] of byte; Val6: byte); 3: (Buf199: array[0..21] of byte; Val7: byte); 4: (
  Buf200: array[0..3] of byte; Val8: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..4] of byte; Val: byte); 2: (Buf191: array[0..3] of
byte; Val9: byte); 3: (Buf192: array[0..8] of byte; Val5: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf196: array[0..3] of byte; Val8: byte); 1: (Buf197: array[0..28] of byte; Num9: word)
end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..8] of byte; Val5: byte) end;
  PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf196: array[0..21] of byte; Val7: byte) end; PFields6=^TFields6;
  TFields7=record case byte of 0: (Total8: longint); 1: (Addr: pointer); 2: (Buf191: array[0..363] of byte; Num10: word);
3: (Buf192: array[0..28] of byte; Num11: word) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..8] of byte; Val5: byte) end;
  PFields8=^TFields8;
  TFields9=record case byte of 0: (Total9: longint); 1: (Buf197: array[0..345] of byte; Num12: word); 2: (
  Buf198: array[0..347] of byte; Num13: word); 3: (Buf199: array[0..21] of byte; Val7: byte); 4: (Buf200: array[0..3] of
  byte;
Val8: byte) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..8] of byte; Val5: byte); 2: (Buf191:
  array[0..15] of
byte; Val10: byte); 3: (Buf192: array[0..29] of byte; Num14: word); 4: (Buf193: array[0..31] of byte; Num15: word) end;
  PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf196: array[0..341] of byte; Total10: longint); 1: (Buf197: array[0..28] of byte;
Num9: word); 2: (Buf198: array[0..337] of byte; Total11: longint); 3: (Buf199: array[0..357] of byte; Total12: longint);
  4: (
  Buf200: array[0..349] of byte; Temp: TByteArray8); 5: (Buf201: array[0..30] of byte; Num16: word); 6: (Buf202:
  array[0..548] of byte;
Total13: longint); 7: (Total9: longint); 8: (Buf203: array[0..345] of byte; Num12: word); 9: (Buf204: array[0..347] of
  byte;
Num13: word) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..6] of byte; Val3: byte); 2: (Buf191: array[0..4]
  of
byte; Val: byte); 3: (Buf192: array[0..3] of byte; Val9: byte); 4: (Buf193: array[0..31] of byte; Num15: word) end;
  PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf196: array[0..345] of byte; Num12: word); 1: (Buf197: array[0..28] of byte;
Num9: word); 2: (Total9: longint); 3: (Buf199: array[0..30] of byte; Val11: byte); 4: (Buf200: array[0..17] of byte;
Total14: longint); 5: (Addr2: pointer); 6: (Buf202: array[0..21] of byte; Val7: byte); 7: (Buf205: array[0..28] of byte;
Idx: integer); 8: (Buf203: array[0..17] of byte; Num17: word); 9: (Buf204: array[0..18] of byte; Val12: byte); 10: (
  Buf206: array[0..17] of byte; Val13: byte) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..13] of byte; Val14: byte) end;
  PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf196: array[0..345] of byte; Num12: word); 1: (Buf197: array[0..30] of byte;
Num16: word); 2: (Total9: longint) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..13] of byte; Val14: byte) end;
  PFields16=^TFields16;
  TFields17=record case byte of 0: (Total9: longint); 1: (Buf197: array[0..345] of byte; Num12: word); 2: (
  Buf198: array[0..347] of byte; Num13: word) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..8] of byte; Val5: byte) end;
  PFields18=^TFields18;
  TFields19=record case byte of 0: (Total9: longint) end; PFields19=^TFields19;
  TFields20=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..14] of byte; Val15: byte); 2: (Buf191:
  array[0..15]
of byte; Val10: byte) end; PFields20=^TFields20;
  TFields21=record case byte of 0: (Buf196: array[0..345] of byte; Num12: word); 1: (Total9: longint) end;
  PFields21=^TFields21;
  TFields22=record case byte of 0: (Addr: pointer) end; PFields22=^TFields22;
  TFields23=record case byte of 0: (Buf196: array[0..345] of byte; Num12: word); 1: (Buf197: array[0..347] of byte;
Num13: word); 2: (Total9: longint); 3: (Buf199: array[0..17] of byte; Total14: longint); 4: (Buf200: array[0..28] of byte;
Num9: word); 5: (Buf201: array[0..21] of byte; Val7: byte); 6: (Buf202: array[0..17] of byte; Num17: word); 7: (
  Buf205: array[0..18] of byte; Val12: byte); 8: (Buf203: array[0..17] of byte; Val13: byte); 9: (Buf204: array[0..30] of
  byte;
Num16: word); 10: (Buf206: array[0..30] of byte; Val11: byte); 11: (Buf207: array[0..341] of byte; Total10: longint); 12:
  (
  Buf208: array[0..337] of byte; Total11: longint); 13: (Buf209: array[0..357] of byte; Total12: longint); 14: (
  Buf210: array[0..349] of byte; Temp: TByteArray8) end; PFields23=^TFields23;
  TFields24=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..16] of byte; Val16: byte) end;
  PFields24=^TFields24;
  TFields25=record case byte of 0: (Buf196: array[0..22] of byte; Num18: word); 1: (Buf197: array[0..26] of byte;
Num19: word); 2: (Buf198: array[0..24] of byte; Num20: word); 3: (Total9: longint) end; PFields25=^TFields25;
  TFields26=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..39] of byte; Val17: byte) end;
  PFields26=^TFields26;
  TFields27=record case byte of 0: (Buf196: array[0..248] of byte; Val18: byte); 1: (Buf197: array[0..253] of byte;
Num21: word); 2: (Total9: longint); 3: (Buf199: array[0..21] of byte; Val7: byte); 4: (Buf200: array[0..121] of byte;
Temp2: TCallBack11); 5: (Buf201: array[0..41] of byte; Val19: byte); 6: (Buf202: array[0..377] of byte; Val20: byte) end;
  PFields27=^TFields27;
  TFields28=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..39] of byte; Val17: byte); 2: (Buf191:
  array[0..24]
of byte; Val21: byte); 3: (Buf192: array[0..7] of byte; Val4: byte); 4: (Buf193: array[0..16] of byte; Val16: byte); 5: (
  Buf194: array[0..8] of byte; Val5: byte); 6: (Buf195: array[0..6] of byte; Val3: byte); 7: (Buf211: array[0..16] of
  byte;
Temp3: TByteArray8); 8: (Buf212: array[0..37] of byte; Num22: word); 9: (Buf213: array[0..29] of byte; Num14: word); 10: (
  Buf214: array[0..31] of byte; Num15: word); 11: (Buf215: array[0..25] of byte; Addr3: pointer); 12: (Buf216:
  array[0..37] of
byte; Val22: byte); 13: (Buf217: array[0..5] of byte; Val2: byte); 14: (Buf218: array[0..15] of byte; Val10: byte); 15: (
  Buf219: array[0..10] of byte; Num6: word) end; PFields28=^TFields28;
  TFields29=record case byte of 0: (Buf196: array[0..369] of byte; Temp4: TByteArray8); 1: (Buf197: array[0..377] of byte;
Val20: byte); 2: (Buf198: array[0..369] of byte; Val23: byte); 3: (Buf199: array[0..378] of byte; Num23: word); 4: (
  Buf200: array[0..41] of byte; Temp5: TStr79); 5: (Buf201: array[0..41] of byte; Temp6: string); 6: (Buf202:
  array[0..325] of
byte; Temp7: TCallBack2); 7: (Buf205: array[0..380] of byte; Temp8: TCallBack6); 8: (Buf203: array[0..30] of byte;
Num16: word); 9: (Total9: longint); 10: (Buf206: array[0..26] of byte; Num19: word); 11: (Buf207: array[0..349] of byte;
Val24: byte); 12: (Buf208: array[0..34] of byte; Num24: word); 13: (Buf209: array[0..548] of byte; Total13: longint); 14:
  (
  Buf210: array[0..28] of byte; Num9: word); 15: (Buf220: array[0..345] of byte; Num12: word); 16: (Buf221: array[0..384]
  of
byte; Temp9: TCallBack16); 17: (Buf222: array[0..363] of byte; Num25: word); 18: (Buf223: array[0..347] of byte;
Num13: word); 19: (Buf224: array[0..388] of byte; Temp10: TCallBack6) end; PFields29=^TFields29;
  TFields30=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..39] of byte; Val17: byte) end;
  PFields30=^TFields30;
  TFields31=record case byte of 0: (Buf196: array[0..333] of byte; Temp11: TCallBack6) end; PFields31=^TFields31;
  TFields32=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..39] of byte; Val17: byte) end;
  PFields32=^TFields32;
  TFields33=record case byte of 0: (Total9: longint); 1: (Buf197: array[0..36] of byte; Val25: byte); 2: (Buf198:
  array[0..377]
of byte; Val20: byte) end; PFields33=^TFields33;
  TFields34=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..39] of byte; Val17: byte) end;
  PFields34=^TFields34;
  TFields35=record case byte of 0: (Total9: longint) end; PFields35=^TFields35;
  TFields36=record case byte of 0: (Addr4: pointer); 1: (Buf225: array[0..6] of byte; Val26: byte) end;
  PFields36=^TFields36;
  TFields37=record case byte of 0: (Buf226: array[0..345] of byte; Num26: word); 1: (Buf227: array[0..347] of byte;
Num27: word) end; PFields37=^TFields37;
  TFields38=record case byte of 0: (Addr5: pointer); 1: (Buf228: array[0..39] of byte; Val27: byte); 2: (Buf229:
  array[0..12]
of byte; Val28: byte); 3: (Buf230: array[0..14] of byte; Val29: byte); 4: (Buf231: array[0..15] of byte; Val30: byte); 5:
  (
  Buf232: array[0..16] of byte; Val31: byte); 6: (Buf233: array[0..9] of byte; Val32: byte); 7: (Buf234: array[0..35] of
  byte;
Num28: word); 8: (Buf235: array[0..16] of byte; Temp12: TByteArray8); 9: (Buf236: array[0..8] of byte; Val33: byte); 10: (
  Buf237: array[0..6] of byte; Val34: byte); 11: (Buf238: array[0..5] of byte; Val35: byte); 12: (Buf239: array[0..33] of
  byte;
Num29: word); 13: (Buf240: array[0..25] of byte; Total15: longint); 14: (Buf241: array[0..25] of byte; Addr6: pointer)
  end;
  PFields38=^TFields38;
  TFields39=record case byte of 0: (Buf242: array[0..41] of byte; Val36: byte); 1: (Total16: longint); 2: (Buf243:
  array[0..41]
of byte; Temp13: string); 3: (Buf244: array[0..257] of byte; Val37: byte); 4: (Buf245: array[0..41] of byte; Temp14:
  TStr79);
 5: (Buf246: array[0..257] of byte; Temp15: string); 6: (Buf247: array[0..325] of byte; Temp16: TCallBack2); 7: (
  Buf248: array[0..329] of byte; Temp17: TCallBack3); 8: (Buf249: array[0..392] of byte; Temp18: TCallBack6); 9: (
  Buf250: array[0..548] of byte; Total17: longint); 10: (Buf251: array[0..30] of byte; Num30: word); 11: (Buf252:
  array[0..22] of
byte; Num31: word); 12: (Buf253: array[0..21] of byte; Val38: byte); 13: (Buf254: array[0..345] of byte; Num32: word);
  14: (
  Buf255: array[0..349] of byte; Val39: byte); 15: (Buf256: array[0..28] of byte; Num33: word); 16: (Buf257:
  array[0..362] of
byte; Val40: byte); 17: (Buf258: array[0..396] of byte; Temp19: TCallBack17); 18: (Buf259: array[0..377] of byte;
Val41: byte); 19: (Buf260: array[0..400] of byte; Temp20: TCallBack6); 20: (Buf261: array[0..369] of byte; Temp21:
  TByteArray8);
21: (Buf262: array[0..369] of byte; Val42: byte); 22: (Buf263: array[0..378] of byte; Num34: word) end;
  PFields39=^TFields39;
  TFields40=record case byte of 0: (Addr: pointer) end; PFields40=^TFields40;
  TFields41=record case byte of 0: (Buf196: array[0..333] of byte; Temp11: TCallBack6) end; PFields41=^TFields41;
var
  XmodemRetriesBuffer: array[0..1] of byte absolute XmodemRetries;
  XmodemChecksBuffer: array[0..1] of byte absolute XmodemChecks;
  XmodemLimitsBuffer: array[0..1] of byte absolute XmodemLimits;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
{ Call the Xmodem block. }
procedure RunApXmodem(var Arg; Arg2: longint; Arg3: byte; Arg4: byte);
begin
  ApXmodemSetStatus8(Arg, Arg2, Arg3, Arg4, XferNum3);
end;
{ Check the result of the port operation. }
procedure ApXmodemSetStatus8(var Arg; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: word);
var
  Buf264: array[1..4] of byte;
  Val43: byte absolute Buf264;
  Total18: longint absolute Buf264;
begin
  SetPortStatus(0);
  longint(Arg) := 0;
  ApAbsPclSetStatus(Val43, Arg2, Arg5);
  if PortStatus=0 then begin
    if TryGetMem(Arg, 41)=0 then begin
      FreeApAbsPcl4(Val43);
      FaxCAddr3View(Arg2, 8);
    end else begin
      if (TryGetMem(POctetAt26(longint(Arg))^.v, 1029))=0 then begin
        FreeApAbsPcl4(Val43);
        ReleaseMem(Arg, 41);
      end else begin
        PLongAt0(longint(Arg))^ := Total18;
        with PFields(pointer(Arg))^ do begin
          with PFields2(Addr)^ do begin
            Val := Arg3;
            Val2 := 91;
            Val3 := YmodFlag;
            Val4 := 1;
            Num7 := YmodNum;
            Num8 := YmodNum2;
            Num6 := XmodNum;
            Val5 := Arg4;
            if Val5<>0 then begin
              Val6 := 0;
              Val := 1;
              Num8 := 0;
            end;
            Val7 := 3;
            Val8 := 1;
          end;
          Set1KMode(pointer(Arg), Val);
        end;
      end;
    end;
  end;
end;
{ Free ap xmodem. }
procedure FreeApXmodem3(var Arg);
begin
  FreeApAbsPcl4(pointer(Arg)^);
  ReleaseMem(POctetAt26(longint(Arg))^.v, 1029);
  ReleaseMem(Arg, 41);
end;
{ Set k mode. }
procedure Set1KMode(Arg: pointer; Arg2: byte);
var
  Val44: byte;
  Val45: byte absolute Val44;
  Temp22: shortint absolute Val44;
begin
  with PFields3(Arg)^ do begin
    with PFields4(Addr)^ do begin
      case Val8 of
        0, 2, 3, 1: begin
          Val45 := 1;
        end;
        else begin
          Val45 := 0;
        end;
      end;
      Val := Arg2;
      if Val<>0 then begin
        Num9 := 1024;
        Val9 := 2;
        if Val5<>0 then begin
          Val8 := XmodemRetriesBuffer[Temp22];
        end else begin
          Val8 := XmodemChecksBuffer[Temp22];
        end;
      end else begin
        Num9 := 128;
        Val9 := 1;
        Val8 := XmodemLimitsBuffer[Temp22];
      end;
    end;
  end;
end;
{ Set the Xmodem block. }
procedure SetApXmodem5(Arg: pointer; Arg2: byte);
begin
  POctetAt6(longint(Arg))^.v := Arg2;
end;
{ Get handshake char. }
function GetHandshakeChar(Arg: pointer): byte;
begin
  with PFields5(Arg)^ do begin
    with PFields6(Addr)^ do begin
      if Val5<>0 then begin
        GetHandshakeChar := 71;
      end else begin
        if Val7=3 then begin
          GetHandshakeChar := 67;
        end else begin
          GetHandshakeChar := 21;
        end;
      end;
    end;
  end;
end;
{ Start the timeout. }
procedure ApXmodemSetStatus(Arg: pointer);
var
  Val46: array[1..8] of byte;
  Val47: byte absolute Val46;
  Temp23: TByteArray8 absolute Val46;
  Buf265: array[1..2] of byte;
  Num35: word absolute Buf265;
  Val48: byte;
  Val49: byte absolute Val48;
  Val50: byte;
  Val51: byte;
  Num36: word absolute Val51;
begin
  with PFields7(PPointerAt0(longint(Arg))^)^ do begin
    Num36 := PortStatus;
    FlushOutBuffer(Total8);
    UIAddr2View(Total8, 24);
    UIAddr2View(Total8, 24);
    UIAddr2View(Total8, 24);
    NewTimer(Val47, 3);
    while (PortStatus=0) and (OutBuffUsed(Total8)<>0) and (ApComCheckTimer(Addr, Temp23)=0) do begin
    end;
    if Num10=0 then begin
      Num10 := 1;
    end;
    Num35 := (Num11 div Num10) * 18;
    if Num35=0 then begin
      Num35 := 9;
    end;
    NewTimer(Val47, Num35);                                             { Start the timeout. }
    repeat
      if UIAddr3View(Total8)<>0 then begin
        InfoAddrView(Total8, @Val49);
      end;
    until TimerExpired(Temp23)<>0;
  end;
  if Num36=0 then begin
    SetPortStatus(9902);
  end else begin
    SetPortStatus(Num36);
  end;
end;
{ Check the result of the port operation. }
procedure ApXmodemSetStatus9(Arg: pointer);
var
  Val52: array[1..2] of byte;
  Num37: word absolute Val52;
begin
  Num37 := PortStatus;
  ApXmodemSetStatus(Arg);
  FaxCAddr3View(PLongAt0(PLongAt0(longint(Arg))^)^, 9902);
  ShowLastStatus(Arg);
  if Num37<>2926 then begin
    SetPortStatus(Num37);
  end;
end;
{ Check the result of the port operation. }
function ApXmodemSetStatus2(Arg: pointer): byte;
var
  Arg6: array[1..8] of byte;
begin
  if (PFieldAt121(PLongAt0(PLongAt0(longint(Arg))^)^)^.v)<>0 then begin
    SetPortStatus(2926);
    ApXmodemSetStatus9(Arg);
    ApXmodemSetStatus2 := 1;
  end else begin
    ApXmodemSetStatus2 := 0;
  end;
end;
{ Check the result of the port operation. }
function ApXmodemSetStatus10(Arg: pointer): byte;
var
  Val52: byte;
  Val53: byte absolute Val52;
begin
  with PFields8(Arg)^ do begin
    with PFields9(Addr)^ do begin
      InfoAddrView(Total9, @Val53);
      if PortStatus<>0 then begin
        inc(Num12);
        inc(Num13);
      end else begin
        case Val53 of
          24: begin
            FaxCAddr3View(Total9, 9901);
          end;
          21: begin
            Val7 := 1;
          end;
          67: begin
            Val7 := 3;
            if Val8=0 then begin
              Val8 := 1;
            end;
          end;
          71: begin
            Val5 := 1;
            Val7 := 3;
          end;
          else begin
            inc(Num12);
            inc(Num13);
            SetPortStatus(9914);
          end;
        end;
      end;
    end;
  end;
  ApXmodemSetStatus10 := byte(PortStatus=0);
end;
{ Check the result of the port operation. }
function ApXmodemSetStatus3(Arg: pointer): byte;
var
  Val52: byte;
  Val53: byte absolute Val52;
begin
  with PFields10(Arg)^ do begin
    with PFields11(Addr)^ do begin
      if Val5<>0 then begin
        SetPortStatus(0);
        inc(Total10, Num9);
        dec(Total11, Num9);
        if Total11<0 then begin
          Total11 := 0;
        end;
        Total12 := ElapsedTime(Temp);
        inc(Num16);
        inc(Total13, Num9);
        if UIAddr3View(Total9)<>0 then begin
          InfoAddrView(Total9, @Val53);
          if Val53=24 then begin
            FaxCAddr3View(Total9, 9902);
          end;
        end;
        ApXmodemSetStatus3 := byte(PortStatus=0);
      end else begin
        InfoAddrView(Total9, @Val53);
        if Val53<>24 then begin
          Val10 := 0;
        end;
        if PortStatus=0 then begin
          case Val53 of
            6: begin
              dec(Num14, Num9);
              inc(Num15, Num9);
              inc(Total10, Num9);
              dec(Total11, Num9);
              if Total11<0 then begin
                Total11 := 0;
              end;
              Total12 := ElapsedTime(Temp);
              inc(Num16);
              inc(Total13, Num9);
            end;
            24: begin
              inc(Val10);
              if Val10>=2 then begin
                FaxCAddr3View(Total9, 9902);
              end;
            end;
            else begin
              inc(Num12);
              inc(Num13);
              FaxCAddr3View(Total9, 19914);
            end;
          end;
        end else begin
          inc(Num12);
          inc(Num13);
        end;
        ApXmodemSetStatus3 := byte(PortStatus=0);
      end;
    end;
  end;
end;
{ Process the Xmodem block. }
procedure ProcessApXmodem(Arg: pointer; var Arg2; Arg3: word; Arg4: byte);
var
  Val52: array[1..2] of byte;
  Idx2: integer absolute Val52;
  Val54: byte;
  Val55: byte absolute Val54;
  Val50: byte;
  Val56: byte;
  Val57: byte absolute Val56;
begin
  with PFields12(Arg)^ do begin
    with PFields13(Addr)^ do begin
      if Val3<Num12 then begin
        if (Val<>0) and (Num9=1024) then begin
          Num9 := 128;
          Val9 := 1;
          Num12 := 0;
        end else begin
          ApXmodemSetStatus(Arg);
          FaxCAddr3View(Total9, 9920);
          exit;
        end;
      end;
      UIAddr2View(Total9, Val9);
      Val55 := Val11;
      UIAddr2View(Total9, Val55);
      UIAddr2View(Total9, not Val55);
      Total14 := 0;
      ApComCopyData(Addr2, TByteArray2Form2(Arg2)[Num15], Num9, Val57);
      if Val7=3 then begin
        for Idx2 := 1 to Idx do begin
          Total14 := UpdateCrc(TByteArray2Form2(Arg2)[word(Num15 + (Idx2 - 1))], Num17);
        end;
      end else begin
        for Idx2 := 1 to Idx do begin
          Total14 := UpdateChecksum(TByteArray2Form2(Arg2)[word(Num15 + (Idx2 - 1))], Num17);
        end;
      end;
      if Val7=3 then begin
        Total14 := UpdateCrc(0, Num17);
        Total14 := UpdateCrc(0, Num17);
        UIAddr2View(Total9, Val12);
        UIAddr2View(Total9, Val13);
      end else begin
        UIAddr2View(Total9, Val13);
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApXmodemSetStatus11(Arg: pointer; Arg2: byte);
begin
  SetPortStatus(0);
  with PFields14(Arg)^ do begin
    with PFields15(Addr)^ do begin
      if Arg2<>0 then begin
        Num12 := 0;
        Val14 := 0;
        dec(Num16);
      end;
      UIAddr2View(Total9, 4);
    end;
  end;
end;
{ Check the result of the port operation. }
function ApXmodemSetStatus12(Arg: pointer): byte;
var
  Val52: byte;
  Val53: byte absolute Val52;
begin
  with PFields16(Arg)^ do begin
    with PFields17(Addr)^ do begin
      InfoAddrView(Total9, @Val53);
      if PortStatus=0 then begin
        case Val53 of
          6: begin
            ApXmodemSetStatus12 := 1;
            SetPortStatus(9908);
          end;
          24: begin
            ApXmodemSetStatus12 := 1;
            SetPortStatus(9902);
          end;
          21: begin
            ApXmodemSetStatus12 := 0;
            inc(Val14);
            if Val14>=3 then begin
              inc(Num12);
              inc(Num13);
            end;
          end;
          else begin
            ApXmodemSetStatus12 := 0;
            inc(Num12);
            inc(Num13);
          end;
        end;
      end else begin
        ApXmodemSetStatus12 := 0;
        inc(Num12);
        inc(Num13);
      end;
    end;
  end;
end;
{ Send handshake char. }
procedure SendHandshakeChar(Arg: pointer; Arg2: byte);
begin
  with PFields18(Arg)^ do begin
    with PFields19(Addr)^ do begin
      if (Val5=0) or (Arg2<>6) then begin
        UIAddr2View(Total9, Arg2);
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
function ApXmodemSetStatus13(Arg: pointer; var Arg2): byte;
begin
  SetPortStatus(0);
  ApXmodemSetStatus13 := 0;
  with PFields20(Arg)^ do begin
    with PFields21(Addr)^ do begin
      Num12 := 0;
      while UIAddr3View(Total9)<>0 do begin
        InfoAddrView(Total9, @Arg2);
        if PortStatus=0 then begin
          case byte(Arg2) of
            1, 2, 4, 24: begin
              ApXmodemSetStatus13 := 1;
              exit;
            end;
            else begin
              FaxCAddr3View(Total9, 19914);
              Val15 := 0;
              Val10 := 0;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApXmodemSetStatus4(Arg: pointer; var Arg2; var Arg3; var Arg4);
var
  Val44: byte;
  Val45: byte absolute Val44;
  Val52: byte;
  Val53: byte absolute Val52;
  Buf266: array[1..4] of byte;
  Num38: word absolute Buf266;
  Val58: byte;
  Val59: byte absolute Val58;
  Val46: byte;
  Val47: byte absolute Val46;
begin
  SetPortStatus(0);
  with PFields22(Arg)^ do begin
    with PFields23(Addr)^ do begin
      byte(Arg4) := 21;
      Val45 := byte(Arg2);
      Val53 := TOctetAt1(Arg2).v;
      if (not Val45)<>Val53 then begin
        inc(Num12);
        inc(Num13);
        FlushInBuffer(Total9);
        ApXmodemSetStatus(Arg);
        FaxCAddr3View(Total9, 9904);
      end else begin
        Total14 := 0;
        for Num38 := 3 to Num9 + 2 do begin
          if Val7=3 then begin
            Total14 := UpdateCrc(TByteArray2Form2(Arg2)[Num38], Num17);
          end else begin
            Total14 := UpdateChecksum(TByteArray2Form2(Arg2)[Num38], Num17);
          end;
        end;
        if Val7=3 then begin
          Total14 := UpdateCrc(0, Num17);
          Total14 := UpdateCrc(0, Num17);
          Val59 := TByteArray2Form2(Arg2)[Num9 + 3];
          Val47 := TByteArray2Form2(Arg2)[Num9 + 4];
        end else begin
          Val47 := TByteArray2Form2(Arg2)[Num9 + 3];
        end;
        if Val7=3 then begin
          if (Val59<>Val12) or (Val47<>Val13) then begin
            inc(Num12);
            inc(Num13);
            FlushInBuffer(Total9);
            FaxCAddr3View(Total9, 19915);
            exit;
          end;
        end else begin
          if Val47<>Val13 then begin
            inc(Num12);
            inc(Num13);
            FlushInBuffer(Total9);
            FaxCAddr3View(Total9, 19915);
            exit;
          end;
        end;
        if byte(Num16 - 1)=Val45 then begin
          byte(Arg4) := 6;
          Num12 := 0;
          FaxCAddr3View(Total9, 19903);
        end else begin
          if Val45<>Val11 then begin
            ApXmodemSetStatus(Arg);
            FaxCAddr3View(Total9, 9904);
          end else begin
            byte(Arg4) := 6;
            SetPortStatus(0);
            move(TOctetAt2(Arg2).v, Arg2, Num9);
            inc(Num16);
            inc(Total10, Num9);
            dec(Total11, Num9);
            if Total11<0 then begin
              Total11 := 0;
            end;
            Total12 := ElapsedTime(Temp);
            Num12 := 0;
            word(Arg3) := Num9;
          end;
        end;
      end;
    end;
  end;
end;
{ Start the timeout. }
function ApXmodemStartTimer(Arg: pointer): byte;
begin
  with PFields24(Arg)^ do begin
    with PFields25(Addr)^ do begin
      NewTimer(Val16, Num18);
      inc(Num19);
      if Num19>Num20 then begin
        ApXmodemStartTimer := 0;
        FaxCAddr3View(Total9, 2923);
      end else begin
        ApXmodemStartTimer := 1;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApXmodemSetStatus5(Arg: pointer);
begin
  with PFields26(Arg)^ do begin
    with PFields27(Addr)^ do begin
      Val18 := 1;
      Num21 := 0;
      POctetAt107(Total9)^.v := 1;
      ResetStatus(Arg);
      Val7 := 1;
      ShowFirstStatus(Arg);
      if (Temp2(longint(Arg), @Val19))=0 then begin
        ShowLastStatus(Arg);
        POctetAt107(Total9)^.v := 0;
      end else begin
        Val20 := 1;
        Val17 := 0;
        SetPortStatus(0);
      end;
    end;
  end;
end;
{ Check for timeout. }
function ApXmodemSetStatus6(Arg: pointer): byte;
var
  Val60: byte; label Branch;
begin
  with PFields28(Arg)^ do begin
    with PFields29(Addr)^ do begin
      if ApXmodemSetStatus2(Arg)<>0 then begin
        Val17 := 11;
      end else begin
        if (TimerExpired(Temp4)<>0) or (Val20<>0) then begin
          Val20 := 0;
          NewTimer(Val23, Num23);
          ApAbsPclSetStatus5(Arg, 0, 0);
        end;
      end;
      case Val17 of
        0: begin
          ResetStatus(Arg);
          Val21 := 0;
          Temp5 := UpperText(Temp6);
          Temp7(longint(Arg), 4);
          Temp8(longint(Arg));
          if PortStatus<>0 then begin
            Val17 := 11;
            goto Branch;
          end;
          Num16 := Val4;
          if InBuffUsed(Total9)>1 then begin
            FlushInBuffer(Total9);
          end;
          Val17 := 1;
          Num19 := 0;
          if ApXmodemStartTimer(Arg)=0 then begin
            Val17 := 11;
          end;
        end;
        1: begin
          if UIAddr3View(Total9)<>0 then begin
            if ApXmodemSetStatus10(Arg)<>0 then begin
              NewTimer(Val24, 1);                                       { Start the timeout. }
              NewTimer(Val16, Num24);
              Val17 := 2;
              Total13 := 0;
              if Val5<>0 then begin
                Val3 := 0;
              end;
            end else begin
              if PortStatus=9901 then begin
                Val17 := 11;
              end else begin
                if ApXmodemStartTimer(Arg)=0 then begin
                  Val17 := 11;
                end;
              end;
            end;
          end else begin
            if (TimerExpired(Temp3)<>0) and (ApXmodemStartTimer(Arg)=0) then begin
              Val17 := 11;
            end;
          end;
        end;
        2: begin
          Num22 := Num9;
          Num14 := Num9;
          Num15 := 1;
          Num12 := 0;
          Val21 := Temp9(longint(Arg), @Addr3^, @Val22);
          if PortStatus=0 then begin
            Val17 := 3;
            NewTimer(Val16, Num24);                                     { Start the timeout. }
          end else begin
            Val17 := 11;
          end;
        end;
        3: begin
          if (Num9 + 5)<OutBuffFree(Total9) then begin
            Val17 := 4;
          end else begin
            if TimerExpired(Temp3)<>0 then begin
              FaxCAddr3View(Total9, 2921);
              Val17 := 11;
            end;
          end;
        end;
        4: begin
          if Num22<=0 then begin
            Val17 := 8;
          end else begin
            if PortStatus=0 then begin
              ProcessApXmodem(Arg, Addr3^, Num9, 32);
              if PortStatus<>0 then begin
                FlushOutBuffer(Total9);
                Val17 := 11;
              end;
              if Val5<>0 then begin
                Val17 := 6;
              end else begin
                Val17 := 5;
                NewTimer(Val16, 1092);                                  { Start the timeout. }
              end;
              Val20 := 1;
            end;
          end;
        end;
        5: begin
          if (OutBuffUsed(Total9)<=1) or (TimerExpired(Temp3)<>0) then begin
            NewTimer(Val16, Val2);
            Val17 := 6;
          end;
        end;
        6: begin
          if (UIAddr3View(Total9)<>0) or (Val5<>0) then begin
            if ApXmodemSetStatus3(Arg)<>0 then begin
              if Val21<>0 then begin
                Val17 := 7;
                if Num25=0 then begin
                  Num25 := 1;
                end;
                NewTimer(Val16, (Secs2Tics((PWordAt8(Total9)^.v) div Num25)) * 2);
              end else begin
                Val17 := 2;
              end;
            end else begin
              if PortStatus=9902 then begin
                FlushOutBuffer(Total9);
                Val17 := 11;
              end else begin
                if Val10>0 then begin
                  Val17 := 6;
                end else begin
                  Val17 := 3;
                  SetPortStatus(0);
                end;
              end;
            end;
          end else begin
            if TimerExpired(Temp3)<>0 then begin
              Val17 := 4;
              inc(Num12);
              inc(Num13);
            end;
          end;
        end;
        7: begin
          if (OutBuffUsed(Total9)<=1) or (TimerExpired(Temp3)<>0) then begin
            Val17 := 8;
          end;
        end;
        8: begin
          ApXmodemSetStatus11(Arg, 1);
          if Val5<>0 then begin
            NewTimer(Val16, Val2 + Num6);                               { Start the timeout. }
          end else begin
            NewTimer(Val16, Val2);
          end;
          Val17 := 10;
        end;
        9: begin
          ApXmodemSetStatus11(Arg, 0);
          NewTimer(Val16, Val2);
          if Val3>=Num12 then begin
            Val17 := 10;
          end else begin
            Val17 := 11;
            FaxCAddr3View(Total9, 9920);
          end;
        end;
        10: begin
          if UIAddr3View(Total9)<>0 then begin
            if ApXmodemSetStatus12(Arg)<>0 then begin
              Val17 := 11;
            end else begin
              Val17 := 9;
            end;
          end else begin
            if TimerExpired(Temp3)<>0 then begin
              Val17 := 9;
            end;
          end;
        end;
        11: begin
          if PortStatus=9902 then begin
            FlushInBuffer(Total9);
          end;
          Temp10(longint(Arg));
          if PortStatus=9908 then begin
            SetPortStatus(0);
            Temp7(longint(Arg), 5);
          end else begin
            Temp7(longint(Arg), 6);
          end;
          ShowLastStatus(Arg);
          Val17 := 12;
          POctetAt107(Total9)^.v := 0;
        end;
      end;
    end;
    Branch: ;
    case Val17 of
      0, 2, 4, 8, 9, 11: begin
        ApXmodemSetStatus6 := 0;
      end;
      7, 1, 3, 5, 6, 10: begin
        ApXmodemSetStatus6 := 1;
      end;
      12: begin
        ApXmodemSetStatus6 := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApXmodemCheckStatus(Arg: pointer);
var
  Val44: byte;
  Val45: byte absolute Val44;
begin
  with PFields30(Arg)^ do begin
    with PFields31(Addr)^ do begin
      ApXmodemSetStatus5(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      Val17 := 0;
      repeat
        Val45 := ApXmodemSetStatus6(Arg);
        if Val45=1 then begin
          Temp11(longint(Arg));
        end;
      until Val45=2;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApXmodemSetStatus14(Arg: pointer);
begin
  with PFields32(Arg)^ do begin
    with PFields33(Addr)^ do begin
      POctetAt107(Total9)^.v := 1;
      Val25 := 0;
      Val17 := 13;
      Val20 := 1;
    end;
  end;
  SetPortStatus(0);
  ResetStatus(Arg);
end;
{ Call the Xmodem block. }
function RunApXmodem2(Arg: pointer): byte;
var
  Val52: byte;
  Val53: byte absolute Val52;
  Buf264: array[1..2] of byte;
  Val43: byte absolute Buf264;
  Num39: word absolute Buf264;
  Val56: byte;
  Val57: byte absolute Val56;
  Val50: byte;
  Val58: byte;
  Num40: word absolute Val58;
  Val61: byte;
  Val62: byte;
  Num41: word absolute Val62; label Branch2;
  { Set the Xmodem block. }
  procedure SetApXmodem6(Val63: byte);
  begin
    with PFields34(Arg)^ do begin
      with PFields35(Addr)^ do begin
        ShowLastStatus(Arg);
        Val17 := 20;
        POctetAt107(Total9)^.v := 0;
      end;
    end;
  end;
  { Start the timeout. }
  function ApXmodemSetStatus7: byte;
  begin
    with PFields36(Arg)^ do begin
      with PFields37(Addr4)^ do begin
        inc(Num26);
        inc(Num27);
        if Val26<Num26 then begin
          ApXmodemSetStatus7 := 1;
          FaxCAddr3View(PLongAt0(PLongAt0(longint(Arg))^)^, 2923);
        end else begin
          ApXmodemSetStatus7 := 0;
        end;
      end;
    end;
  end;
begin
  with PFields38(Arg)^ do begin
    with PFields39(Addr5)^ do begin
      if ApXmodemSetStatus2(Arg)<>0 then begin
        Val27 := 19;
      end;
      case Val27 of
        13: begin
          SetPortStatus(9909);
          ShowFirstStatus(Arg);
          if Val36=0 then begin
            FaxCAddr3View(Total16, 9917);
            SetApXmodem6(1);
            goto Branch2;
          end else begin
            if (StrCaseCopyText5(Temp13)='') and (Val37<>0) then begin
              Temp14 := GetStrCase(Temp15)+Temp13;
            end;
            Temp14 := UpperText(Temp13);
          end;
          Temp16(longint(Arg), 0);
          if (Temp17(longint(Arg)))=0 then begin
            ApXmodemSetStatus(Arg);
            FaxCAddr3View(Total16, 19919);
            Val27 := 18;
            goto Branch2;
          end;
          Temp18(longint(Arg));
          if PortStatus<>0 then begin
            ApXmodemSetStatus(Arg);
            Val27 := 19;
            goto Branch2;
          end;
          Val28 := GetHandshakeChar(Arg);
          Total17 := 0;
          Val27 := 14;
          SendHandshakeChar(Arg, Val28);
          Num30 := 1;
          Val29 := 0;
          Val30 := 0;
          NewTimer(Val31, Num31);                                       { Start the timeout. }
          Val32 := 1;
          if Val38=3 then begin
            Num28 := 4;
          end else begin
            Num28 := 3;
          end;
        end;
        14: begin
          if UIAddr3View(Total16)<>0 then begin
            Val27 := 15;
          end else begin
            if TimerExpired(Temp12)<>0 then begin
              if ApXmodemSetStatus7<>0 then begin
                Val27 := 19;
              end else begin
                if (Val28=67) and (Num32>3) then begin
                  Val28 := 21;
                  Num32 := 0;
                  dec(Num28);
                  Val38 := 1;
                end;
                UIAddr2View(Total16, Val28);
                NewTimer(Val31, Num31);
              end;
            end;
          end;
        end;
        15: begin
          if UIAddr3View(Total16)<>0 then begin
            if Val32<>0 then begin
              NewTimer(Val39, 0);                                       { Start the timeout. }
              Val32 := 0;
              if Val33<>0 then begin
                Val34 := 0;
              end;
            end;
            if ApXmodemSetStatus13(Arg, Val53)<>0 then begin
              case Val53 of
                1, 2: begin
                  if Val53=1 then begin
                    Num33 := 128;
                  end else begin
                    Num33 := 1024;
                  end;
                  Val27 := 16;
                  NewTimer(Val31, Val35);
                  Num29 := 0;
                end;
                24: begin
                  Val29 := 0;
                  inc(Val30);
                  if Val30>2 then begin
                    ApXmodemSetStatus(Arg);
                    Val27 := 19;
                  end;
                end;
                4: begin
                  Val30 := 0;
                  inc(Val29);
                  if Val29>Val40 then begin
                    UIAddr2View(Total16, 6);
                    Val27 := 19;
                    SetPortStatus(9908);
                  end else begin
                    UIAddr2View(Total16, 21);
                    Val27 := 15;
                    NewTimer(Val31, Val35);                             { Start the timeout. }
                  end;
                end;
              end;
            end else begin
              FlushInBuffer(Total16);
              UIAddr2View(Total16, 21);
            end;
          end else begin
            if TimerExpired(Temp12)<>0 then begin
              if Val29<>0 then begin
                UIAddr2View(Total16, 6);
                Val27 := 19;
                SetPortStatus(9908);
              end else begin
                if (ApXmodemSetStatus7<>0) or (Val30<>0) then begin
                  Val27 := 19;
                end else begin
                  Val27 := 14;
                  SendHandshakeChar(Arg, Val28);
                  NewTimer(Val31, Val35);
                end;
              end;
            end;
          end;
        end;
        16: begin
          Num41 := 1;
          while (UIAddr3View(Total16)<>0) and (Num41<10) and ((Num33 + Num28)>Num29) do begin
            InfoAddrView(Total16, @Val53);
            inc(Num29);
            inc(Num41);
            POctetAt0(Total15)^[Num29] := Val53;
          end;
          if (Num33 + Num28)<=Num29 then begin
            Val27 := 17;
          end else begin
            if TimerExpired(Temp12)<>0 then begin
              FaxCAddr3View(Total16, 12923);
              UIAddr2View(Total16, 21);
              Val27 := 15;
              NewTimer(Val31, Val35);                                   { Start the timeout. }
            end;
          end;
        end;
        17: begin
          ApXmodemSetStatus4(Arg, Addr6^, Val43, Val28);
          Num40 := PortStatus;
          SendHandshakeChar(Arg, Val28);
          if Num40=0 then begin
            Val57 := Temp19(longint(Arg), @Addr6^, Num39);
            if PortStatus=0 then begin
              inc(Total17, Num39);
            end else begin
              ApXmodemSetStatus(Arg);
              Val27 := 19;
              goto Branch2;
            end;
            Val27 := 15;
            NewTimer(Val31, Val35);
            Val41 := 1;
          end else begin
            SetPortStatus(Num40);
            if (PortStatus=9904) or (Val33<>0) then begin
              if Val33<>0 then begin
                ApXmodemSetStatus(Arg);
              end;
              FlushOutBuffer(Total16);
              Val27 := 19;
              goto Branch2;
            end else begin
              Val27 := 14;
              Val41 := 1;
              NewTimer(Val31, Num31);                                   { Start the timeout. }
              goto Branch2;
            end;
          end;
        end;
        18: begin
          Temp20(longint(Arg));
          Temp16(longint(Arg), 3);
          SetApXmodem6(1);
          goto Branch2;
        end;
        19: begin
          Temp20(longint(Arg));
          if PortStatus=9908 then begin
            SetPortStatus(0);
            Temp16(longint(Arg), 1);
          end else begin
            Temp16(longint(Arg), 2);
          end;
          SetApXmodem6(1);
          goto Branch2;
        end;
      end;
      if (TimerExpired(Temp21)<>0) or (Val41<>0) then begin
        Val41 := 0;
        NewTimer(Val42, Num34);
        ApAbsPclSetStatus5(Arg, 0, 0);
      end;
    end;
    Branch2: ;
    case Val27 of
      13, 18, 17, 19: begin
        RunApXmodem2 := 0;
      end;
      14, 15, 16: begin
        RunApXmodem2 := 1;
      end;
      20: begin
        RunApXmodem2 := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApXmodemCheckStatus2(Arg: pointer);
var
  Val44: byte;
  Val45: byte absolute Val44;
begin
  with PFields40(Arg)^ do begin
    with PFields41(Addr)^ do begin
      ApXmodemSetStatus14(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Val45 := RunApXmodem2(Arg);
        if Val45=1 then begin
          Temp11(longint(Arg));
        end;
      until Val45=2;
    end;
  end;
end;
end.
