{ Ymodem batch file transfers. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApYmodem;
interface
uses TTypes;
procedure RunApYmodem(var Arg; Arg2: longint; Arg3: byte; Arg4: byte);
procedure FreeApYmodem2(var Arg);
procedure ApYmodemCheckStatus(Arg: pointer);
procedure ApYmodemCheckStatus2(Arg: pointer);
procedure ApYmodemSetStatus(var Arg; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: word);
procedure ApYmodemSetStatus2(Arg: pointer);
function RunApYmodem2(Arg: pointer): byte;
procedure SetApYmodem2(Arg: pointer);
function RunApYmodem3(Arg: pointer): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApXmodem, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  TDataFields=record case byte of 0: (p: array[0..126] of byte; v: byte) end; PField=^TDataFields;
  TFields=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..4] of byte; Val2: byte); 2: (Buf191: array[0..5] of
byte; Val3: byte); 3: (Buf192: array[0..6] of byte; Val4: byte); 4: (Buf193: array[0..7] of byte; Val5: byte); 5: (
  Buf194: array[0..8] of byte; Val6: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf195: array[0..365] of byte; Num6: word); 1: (Buf196: array[0..367] of byte;
Num7: word); 2: (Buf197: array[0..21] of byte; Val7: byte); 3: (Buf198: array[0..16] of byte; Val8: byte); 4: (
  Buf199: array[0..3] of byte; Val9: byte); 5: (Buf200: array[0..362] of byte; Val10: byte); 6: (Buf201: array[0..557] of
  byte;
Val11: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf202: array[0..126] of byte; Val12: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..125] of byte; Val13: byte); 2: (Buf191:
  array[0..40]
of byte; Val14: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf195: array[0..248] of byte; Val15: byte); 1: (Buf196: array[0..253] of byte;
Num8: word); 2: (Total8: longint) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..6] of byte; Val4: byte) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf195: array[0..345] of byte; Num9: word); 1: (Buf196: array[0..347] of byte;
Num10: word) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Addr2: pointer); 1: (Buf203: array[0..40] of byte; Val16: byte); 2: (Buf204:
  array[0..16]
of byte; Val17: byte); 3: (Buf205: array[0..8] of byte; Val18: byte); 4: (Buf206: array[0..6] of byte; Val19: byte); 5: (
  Buf207: array[0..16] of byte; Temp: TByteArray8); 6: (Buf208: array[0..41] of byte; Val20: byte); 7: (Buf209:
  array[0..41] of byte;
Temp2: string); 8: (Buf210: array[0..126] of byte; Addr3: pointer); 9: (Buf211: array[0..121] of byte; Total9: longint);
10: (Buf212: array[0..126] of byte; Total10: longint); 11: (Buf213: array[0..4] of byte; Val21: byte); 12: (Buf214:
  array[0..3]
of byte; Val22: byte); 13: (Buf215: array[0..29] of byte; Num11: word); 14: (Buf216: array[0..31] of byte; Num12: word);
  15: (
  Buf217: array[0..125] of byte; Val23: byte); 16: (Buf218: array[0..5] of byte; Val24: byte); 17: (Buf219: array[0..7]
  of byte;
Val25: byte); 18: (Buf220: array[0..39] of byte; Val26: byte); 19: (Buf221: array[0..10] of byte; Num13: word) end;
  PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf222: array[0..325] of byte; Temp3: TCallBack2); 1: (Buf223: array[0..369] of byte;
Temp4: TByteArray8); 2: (Buf224: array[0..377] of byte; Val27: byte); 3: (Buf225: array[0..369] of byte; Val28: byte); 4:
  (
  Buf226: array[0..378] of byte; Num14: word); 5: (Buf227: array[0..26] of byte; Num15: word); 6: (Total11: longint); 7: (
  Buf228: array[0..349] of byte; Val29: byte); 8: (Buf229: array[0..34] of byte; Num16: word); 9: (Buf230: array[0..121]
  of byte;
Temp5: TCallBack11); 10: (Buf231: array[0..41] of byte; Temp6: TStr79); 11: (Buf232: array[0..32] of byte; Num17: word);
  12: (
  Buf233: array[0..380] of byte; Temp7: TCallBack6); 13: (Buf234: array[0..4] of byte; Total12: longint); 14: (
  Buf235: array[0..8] of byte; Total13: longint); 15: (Buf236: array[0..28] of byte; Num18: word); 16: (Buf237:
  array[0..337] of
byte; Total14: longint); 17: (Buf238: array[0..341] of byte; Total15: longint); 18: (Buf239: array[0..357] of byte;
Total16: longint); 19: (Buf240: array[0..41] of byte; Val30: byte); 20: (Buf241: array[0..30] of byte; Num19: word); 21: (
  Buf242: array[0..361] of byte; Val31: byte); 22: (Buf243: array[0..21] of byte; Val32: byte); 23: (Buf244:
  array[0..388] of
byte; Temp8: TCallBack6) end; PFields9=^TFields9;
  TFields10=record case byte of 0: (Addr: pointer) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf195: array[0..333] of byte; Temp9: TCallBack6) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..40] of byte; Val14: byte) end;
  PFields12=^TFields12;
  TFields13=record case byte of 0: (Total8: longint); 1: (Buf196: array[0..36] of byte; Val33: byte); 2: (Buf197:
  array[0..377]
of byte; Val34: byte) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..6] of byte; Val4: byte) end;
  PFields14=^TFields14;
  TFields15=record case byte of 0: (Buf195: array[0..345] of byte; Num9: word); 1: (Buf196: array[0..347] of byte;
Num10: word) end; PFields15=^TFields15;
  TFields16=record case byte of 0: (Addr2: pointer); 1: (Buf203: array[0..40] of byte; Val16: byte); 2: (Buf204:
  array[0..126]
of byte; Addr3: pointer); 3: (Buf205: array[0..35] of byte; Num20: word); 4: (Buf206: array[0..4] of byte; Val21: byte);
  5: (
  Buf207: array[0..16] of byte; Val17: byte); 6: (Buf208: array[0..16] of byte; Temp: TByteArray8); 7: (Buf209:
  array[0..12] of byte;
Val35: byte); 8: (Buf210: array[0..14] of byte; Val36: byte); 9: (Buf211: array[0..15] of byte; Val37: byte); 10: (
  Buf212: array[0..9] of byte; Val38: byte); 11: (Buf213: array[0..33] of byte; Num21: word); 12: (Buf214: array[0..8] of
  byte;
Val18: byte); 13: (Buf215: array[0..6] of byte; Val19: byte); 14: (Buf216: array[0..126] of byte; Total10: longint); 15: (
  Buf217: array[0..130] of byte; Total17: longint); 16: (Buf218: array[0..7] of byte; Val25: byte); 17: (Buf219:
  array[0..121] of
byte; Total9: longint) end; PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf222: array[0..369] of byte; Temp4: TByteArray8); 1: (Buf223: array[0..377] of byte;
Val27: byte); 2: (Buf224: array[0..369] of byte; Val28: byte); 3: (Buf225: array[0..378] of byte; Num14: word); 4: (
  Buf226: array[0..361] of byte; Val31: byte); 5: (Buf227: array[0..4] of byte; Total12: longint); 6: (Buf245:
  array[0..337] of byte;
 Total14: longint); 7: (Buf228: array[0..341] of byte; Total15: longint); 8: (Buf229: array[0..357] of byte; Total16:
  longint);
9: (Buf230: array[0..30] of byte; Num19: word); 10: (Buf231: array[0..41] of byte; Val30: byte); 11: (Buf232:
  array[0..21] of
byte; Val32: byte); 12: (Total11: longint); 13: (Buf234: array[0..22] of byte; Num22: word); 14: (Buf235: array[0..345]
  of byte;
 Num23: word); 15: (Buf236: array[0..28] of byte; Num18: word); 16: (Buf237: array[0..349] of byte; Val29: byte); 17: (
  Buf238: array[0..41] of byte; Temp6: TStr79); 18: (Buf239: array[0..41] of byte; Temp10: string); 19: (Buf240:
  array[0..32]
of byte; Num17: word); 20: (Buf241: array[0..257] of byte; Temp11: string); 21: (Buf242: array[0..12] of byte;
Temp12: TCallBack8) end; PFields17=^TFields17;
  TFields18=record case byte of 0: (Addr: pointer) end; PFields18=^TFields18;
  TFields19=record case byte of 0: (Buf195: array[0..333] of byte; Temp9: TCallBack6) end; PFields19=^TFields19;
var
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Lo case mac. }
function LoCaseMac(Ch: byte): byte; inline($58/$3C/$41/$72/$06/$3C/$5A/$77/$02/$0C/$20);
{ Call the Ymodem batch. }
procedure RunApYmodem(var Arg; Arg2: longint; Arg3: byte; Arg4: byte);
begin
  ApYmodemSetStatus(Arg, Arg2, Arg3, Arg4, XferNum3);
end;
{ Check the result of the port operation. }
procedure ApYmodemSetStatus(var Arg; Arg2: longint; Arg3: byte; Arg4: byte; Arg5: word);
var
  Buf246: array[1..4] of byte;
  Val39: byte absolute Buf246;
  Total18: longint absolute Buf246;
begin
  SetPortStatus(0);
  longint(Arg) := 0;
  ApAbsPclSetStatus(Val39, Arg2, Arg5);
  if PortStatus=0 then begin
    if TryGetMem(Arg, 135)=0 then begin
      FreeApAbsPcl4(Val39);
      FaxCAddr3View(Arg2, 8);
    end else begin
      if (TryGetMem(PField(longint(Arg))^.v, 1024))=0 then begin
        FreeApAbsPcl4(Val39);
        ReleaseMem(Arg, 135);
        FaxCAddr3View(Arg2, 8);
      end else begin
        if (TryGetMem(POctetAt26(longint(Arg))^.v, 1029))=0 then begin
          FreeApAbsPcl4(Val39);
          ReleaseMem(PField(longint(Arg))^.v, 1024);
          ReleaseMem(Arg, 135);
        end else begin
          PLongAt0(longint(Arg))^ := Total18;
          with PFields(pointer(Arg))^ do begin
            with PFields2(Addr)^ do begin
              Val2 := Arg3;
              Set1KMode(pointer(Arg), Arg3);
              Val3 := 91;
              Val4 := YmodFlag;
              Val5 := 1;
              Num6 := YmodNum;
              Num7 := YmodNum2;
              Val7 := 3;
              Val8 := 1;
              Val6 := Arg4;
              if Val6<>0 then begin
                Val9 := 5;
                Num7 := 0;
              end else begin
                Val9 := 4;
              end;
              Val10 := 0;
              Val11 := 1;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Free ap ymodem. }
procedure FreeApYmodem2(var Arg);
begin
  with PFields3(pointer(Arg))^ do begin
    FreeApAbsPcl4(pointer(Arg)^);
    ReleaseMem(Val12, 1024);
  end;
  ReleaseMem(POctetAt26(longint(Arg))^.v, 1029);
  ReleaseMem(Arg, 135);
end;
{ Check the result of the port operation. }
procedure ApYmodemSetStatus2(Arg: pointer);
begin
  with PFields4(Arg)^ do begin
    with PFields5(Addr)^ do begin
      Val15 := 1;
      Num8 := 0;
      Val13 := 0;
      POctetAt107(Total8)^.v := 1;
    end;
    ResetStatus(Arg);
    SetPortStatus(9909);
    ShowFirstStatus(Arg);
    SetPortStatus(0);
    Val14 := 0;
  end;
end;
{ Call the Ymodem batch. }
function RunApYmodem2(Arg: pointer): byte;
var
  Buf247: array[1..255] of byte;
  Buf248: array[1..2] of byte absolute Buf247;
  Val40: byte absolute Buf247;
  Val41: byte;
  Val42: byte absolute Val41;
  Temp13: string absolute Val41;
  Val43: byte;
  Val44: byte absolute Val43;
  Buf249: array[1..2] of byte;
  Idx: integer absolute Buf249;
  Buf250: array[1..68] of byte;
  Temp14: TStr67 absolute Buf250;
  Val45: array[1..8] of byte;
  Val46: byte;
  Temp15: string absolute Val46;
  Temp16: TStr8 absolute Val46;
  Buf251: array[1..5] of byte;
  Temp17: string absolute Buf251;
  Temp18: TStr4 absolute Buf251;
  Val47: byte;
  Val48: byte absolute Val47;
  Val49: byte;
  Val50: byte absolute Val49;
  { Check for timeout. }
  function ApYmodemStartTimer: byte;
  begin
    with PFields6(Arg)^ do begin
      with PFields7(Addr)^ do begin
        inc(Num9);
        inc(Num10);
        ApYmodemStartTimer := byte(Val4<Num9);
      end;
    end;
  end;
begin
  with PFields8(Arg)^ do begin
    with PFields9(Addr2)^ do begin
      if Val16<>7 then begin
        if (Val16<>9) and (Val16<>8) and (ApXmodemSetStatus2(Arg)<>0) then begin
          Val16 := 8;
          Temp3(longint(Arg), 6);
        end;
        if (TimerExpired(Temp4)<>0) or (Val27<>0) then begin
          Val27 := 0;
          NewTimer(Val28, Num14);
          ApAbsPclSetStatus5(Arg, 0, 0);
        end;
      end;
      case Val16 of
        0: begin
          Val16 := 1;
          Num15 := 0;
          if ApXmodemStartTimer(Arg)=0 then begin
            Val16 := 8;
          end;
        end;
        1: begin
          if UIAddr3View(Total11)<>0 then begin
            if ApXmodemSetStatus10(Arg)<>0 then begin
              NewTimer(Val29, 1);                                       { Start the timeout. }
              NewTimer(Val17, Num16);
              Val16 := 2;
              if Val18<>0 then begin
                Val19 := 0;
              end;
            end else begin
              if PortStatus=9901 then begin
                Val16 := 8;
              end else begin
                if ApXmodemStartTimer(Arg)=0 then begin
                  Val16 := 8;
                end;
              end;
            end;
          end else begin
            if (TimerExpired(Temp)<>0) and (ApXmodemStartTimer(Arg)=0) then begin
              Val16 := 8;
            end;
          end;
        end;
        2: begin
          if (Temp5(longint(Arg), @Val20))<>0 then begin
            Temp6 := UpperText(Temp2);
            fillchar(Addr3^, 1024, 0);
            fsplit(Temp2, Temp14, Temp16, Temp18);
            if FlagIsSet(Num17, 1)<>0 then begin
              Temp13 := Temp2;
            end else begin
              Temp13 := Temp15+Temp17;
            end;
            Val44 := Val42;
            for Idx := 1 to Val44 do begin
              Buf248[Idx] := LoCaseMac(Buf248[Idx]);
              if Buf248[Idx]=92 then begin
                Buf248[Idx] := 47;
              end;
            end;
            move(Val40, Addr3^, Val44);
            Temp7(longint(Arg));
            if PortStatus=0 then begin
              Total9 := Total12;
              str(Total12, Temp13);
              move(Val40, POctetAt0(Total10)^[Val44 + 2], Val42);
              inc(Val44, Val42);
              if Total13<>0 then begin
                Temp13 := ' '+OctalStr(ApAbsPclUnpackDate(Total13));
                move(Val40, POctetAt0(Total10)^[Val44 + 2], Val42);
                Val44 := (Val44 + 2) + Val42;
              end;
              if Val44<=128 then begin
                Num18 := 128;
                Val21 := 0;
                Val22 := 1;
              end else begin
                Num18 := 1024;
                Val21 := 1;
                Val22 := 2;
              end;
              Total12 := Num18;
              Total14 := Num18;
              Total15 := 0;
              Total16 := 0;
              Val30 := 0;
              Val16 := 3;
              Num11 := 0;
              Num12 := 1;
            end else begin
              FaxCAddr3View(Total11, PortStatus);
              ShowLastStatus(Arg);
              Val16 := 11;
              POctetAt107(Total11)^.v := 0;
            end;
          end else begin
            Val16 := 8;
          end;
        end;
        3: begin
          Num19 := 0;
          ProcessApXmodem(Arg, Addr3^, Num18, 32);
          if PortStatus<>0 then begin
            Val16 := 8;
            RunApYmodem2 := 0;
            exit;
          end;
          Val23 := 1;
          Val16 := 4;
          NewTimer(Val17, 1092);                                        { Start the timeout. }
        end;
        4: begin
          if (OutBuffUsed(Total11)<=1) or (TimerExpired(Temp)<>0) then begin
            NewTimer(Val17, Val24);
            Val16 := 5;
          end;
        end;
        5: begin
          if UIAddr3View(Total11)<>0 then begin
            if Val18<>0 then begin
              Val16 := 6;
            end else begin
              if ApXmodemSetStatus3(Arg)<>0 then begin
                Val16 := 6;
              end else begin
                if ApYmodemStartTimer<>0 then begin
                  Val16 := 8;
                end else begin
                  Val16 := 3;
                end;
              end;
            end;
          end else begin
            if TimerExpired(Temp)<>0 then begin
              if ApYmodemStartTimer<>0 then begin
                Val16 := 8;
              end else begin
                Val16 := 3;
              end;
            end;
          end;
        end;
        6: begin
          Total15 := 0;
          Total16 := 0;
          inc(Val31);
          Temp6 := UpperText(Temp2);
          Total12 := Total9;
          Total14 := Total9;
          Val21 := 1;
          Num18 := 1024;
          Val22 := 2;
          Val25 := 1;
          Val32 := 1;
          Val27 := 1;
          Val26 := 0;
          Val16 := 7;
          Val50 := 0;
        end;
        7: begin
          Val50 := ApXmodemSetStatus6(Arg);
          if Val50=2 then begin
            if PortStatus=0 then begin
              Val16 := 0;
            end else begin
              Val23 := 0;
              Val16 := 8;
            end;
          end;
          POctetAt107(Total11)^.v := 1;
        end;
        8: begin
          Val16 := 9;
          Temp8(longint(Arg));
          if (PortStatus=2926) or (PortStatus=9902) then begin
            ShowLastStatus(Arg);
            Val16 := 11;
            POctetAt107(Total11)^.v := 0;
          end;
          if (Val23<>0) and (Val16<>11) then begin
            fillchar(Addr3^, 128, 0);
            Num19 := 0;
            Val21 := 0;
            Num18 := 128;
            Val22 := 1;
            Num11 := 0;
            Num12 := 1;
            ProcessApXmodem(Arg, Addr3^, Num18, 32);
          end;
          NewTimer(Val17, Num13);                                       { Start the timeout. }
        end;
        9: begin
          if (OutBuffUsed(Total11)<=1) or (TimerExpired(Temp)<>0) then begin
            Val16 := 10;
            NewTimer(Val17, Val24);
          end;
        end;
        10: begin
          if (UIAddr3View(Total11)<>0) or (TimerExpired(Temp)<>0) then begin
            if UIAddr3View(Total11)<>0 then begin
              InfoAddrView(Total11, @Val48);
            end;
            Val16 := 11;
            ShowLastStatus(Arg);
            POctetAt107(Total11)^.v := 0;
          end;
        end;
      end;
    end;
    case Val16 of
      7: begin
        RunApYmodem2 := Val50;
      end;
      0, 2, 3, 6, 8: begin
        RunApYmodem2 := 0;
      end;
      10, 9, 1, 4, 5: begin
        RunApYmodem2 := 1;
      end;
      11: begin
        RunApYmodem2 := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApYmodemCheckStatus(Arg: pointer);
var
  Val51: byte;
  Val52: byte absolute Val51;
begin
  with PFields10(Arg)^ do begin
    with PFields11(Addr)^ do begin
      ApYmodemSetStatus2(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Val52 := RunApYmodem2(Arg);
        if Val52=1 then begin
          Temp9(longint(Arg));
        end;
      until Val52=2;
    end;
  end;
end;
{ Set the Ymodem batch. }
procedure SetApYmodem2(Arg: pointer);
begin
  with PFields12(Arg)^ do begin
    with PFields13(Addr)^ do begin
      POctetAt107(Total8)^.v := 1;
      Val33 := 0;
      ResetStatus(Arg);
      ShowFirstStatus(Arg);
      Val34 := 1;
    end;
    Val14 := 12;
  end;
end;
{ Call the Ymodem batch. }
function RunApYmodem3(Arg: pointer): byte;
var
  Val45: byte;
  Buf252: array[1..66] of byte;
  Val53: byte;
  Temp19: TStr67 absolute Val53;
  Buf253: array[1..9] of byte;
  Temp20: string absolute Buf253;
  Temp21: TStr8 absolute Buf253;
  Buf254: array[1..4] of byte;
  Val54: byte;
  Temp22: string absolute Val54;
  Temp23: TStr4 absolute Val54;
  Val55: byte;
  Val56: byte absolute Val55;
  Buf255: array[1..128] of byte;
  Val57: byte absolute Buf255;
  Temp24: file absolute Buf255;
  Buf256: array[1..256] of byte;
  Buf257: array[0..1] of byte absolute Buf256;
  Val58: byte absolute Buf256;
  Temp25: string absolute Buf256;
  Buf258: array[1..4] of byte;
  Total19: longint absolute Buf258;
  Buf259: array[1..2] of byte;
  Val59: byte absolute Buf259;
  Num24: word absolute Buf259;
  Buf260: array[1..2] of byte;
  Idx2: integer absolute Buf260;
  Buf261: array[1..2] of byte;
  Val60: byte absolute Buf261;
  Idx3: integer absolute Buf261;
  Val61: byte;
  Val62: byte absolute Val61;
  Val63: byte;
  Val64: byte;
  Idx4: integer absolute Val64;
  Num25: word absolute Val64;
  Val65: byte;
  Val66: byte;
  Num26: word absolute Val66;
  Val67: byte;
  Val68: byte absolute Val67;
  Buf262: array[1..2] of byte;
  Num27: word absolute Buf262;
  Buf263: array[1..2] of byte;
  Num28: word absolute Buf263; label Branch;
  { Check for timeout. }
  function ApYmodemAssignFile: byte;
  begin
    with PFields14(Arg)^ do begin
      with PFields15(Addr)^ do begin
        inc(Num9);
        inc(Num10);
        ApYmodemAssignFile := byte(Val4<Num9);
      end;
    end;
  end;
begin
  with PFields16(Arg)^ do begin
    with PFields17(Addr2)^ do begin
      if Val16<>20 then begin
        if ApXmodemSetStatus2(Arg)<>0 then begin
          Val16 := 21;
        end;
        if (TimerExpired(Temp4)<>0) or (Val27<>0) then begin
          Val27 := 0;
          NewTimer(Val28, Num14);
          if Val31<>0 then begin
            ApAbsPclSetStatus5(Arg, 0, 0);
          end;
        end;
      end;
      case Val16 of
        12: begin
          Total12 := 0;
          Total14 := 0;
          Total15 := 0;
          Total16 := 0;
          Num19 := 0;
          Val30 := 0;
          fillchar(Addr3^, 1024, 0);
          Val32 := 3;
          Num20 := 4;
          Val21 := 0;
          Num24 := 128;
          Num19 := 0;
          NewTimer(Val17, ZmodFlag4);                                   { Start the timeout. }
          Val16 := 13;
        end;
        13: begin
          if TimerExpired(Temp)<>0 then begin
            Val35 := GetHandshakeChar(Arg);
            UIAddr2View(Total11, Val35);
            Val36 := 0;
            Val37 := 0;
            Val16 := 14;
            NewTimer(Val17, Num22);
            Val38 := 1;
          end;
        end;
        14: begin
          if UIAddr3View(Total11)<>0 then begin
            Val16 := 15;
          end else begin
            if TimerExpired(Temp)<>0 then begin
              if ApYmodemAssignFile<>0 then begin
                Val16 := 21;
              end else begin
                if Num23>3 then begin
                  Val32 := 1;
                  Val35 := 21;
                  Num20 := 3;
                end;
                UIAddr2View(Total11, Val35);
                NewTimer(Val17, Num22);                                 { Start the timeout. }
              end;
            end;
          end;
        end;
        15: begin
          if UIAddr3View(Total11)<>0 then begin
            if ApXmodemSetStatus13(Arg, Val56)<>0 then begin
              case Val56 of
                1, 2: begin
                  if Val56=1 then begin
                    Num18 := 128;
                  end else begin
                    Num18 := 1024;
                  end;
                  if Val38<>0 then begin
                    NewTimer(Val29, 1);
                  end;
                  Val16 := 16;
                  Num21 := 0;
                  if Val18<>0 then begin
                    Val19 := 0;
                  end;
                end;
                24: begin
                  Val36 := 0;
                  inc(Val37);
                  if Val37>2 then begin
                    ApXmodemSetStatus(Arg);
                    Val16 := 21;
                  end;
                end;
                4: begin
                  Val37 := 0;
                  inc(Val36);
                  if Val36=1 then begin
                    UIAddr2View(Total11, 21);
                  end else begin
                    UIAddr2View(Total11, 6);
                    Val16 := 21;
                  end;
                end;
              end;
            end;
          end else begin
            if TimerExpired(Temp)<>0 then begin
              if ApYmodemAssignFile<>0 then begin
                Val16 := 21;
              end else begin
                FlushInBuffer(Total11);
                Val16 := 13;
              end;
            end;
          end;
        end;
        16: begin
          if UIAddr3View(Total11)<>0 then begin
            Num28 := 1;
            while (UIAddr3View(Total11)<>0) and (Num28<10) and ((Num18 + Num20)>Num21) do begin
              InfoAddrView(Total11, @Val56);
              inc(Num21);
              inc(Num28);
              POctetAt0(Total10)^[Num21] := Val56;
            end;
            if (Num18 + Num20)<=Num21 then begin
              Val16 := 17;
            end else begin
              if TimerExpired(Temp)<>0 then begin
                if ApYmodemAssignFile<>0 then begin
                  Val16 := 21;
                end else begin
                  Val16 := 12;
                end;
              end;
            end;
          end;
        end;
        17: begin
          ApXmodemSetStatus4(Arg, Addr3^, Val59, Val35);
          Num27 := PortStatus;
          SendHandshakeChar(Arg, Val35);
          if Num27=0 then begin
            Val62 := 1;
            Idx3 := 1;
            while (Idx3<129) and (Val62<>0) do begin
              if (POctetAt0(Total10)^[Idx3])<>0 then begin
                Val62 := 0;
              end;
              inc(Idx3);
            end;
            if Val62<>0 then begin
              Val16 := 21;
              goto Branch;
            end;
            Idx2 := 1;
            Idx3 := 0;
            while ((POctetAt0(Total10)^[Idx2])<>0) and (Idx2<255) do begin
              inc(Idx3);
              Buf257[Idx3] := POctetAt0(Total10)^[Idx2];
              inc(Idx2);
            end;
            Val58 := Val60;
            for Idx3 := 1 to Val58 do begin
              if Buf257[Idx3]=47 then begin
                Buf257[Idx3] := 92;
              end;
              Buf257[Idx3] := CountryUpper(Buf257[Idx3]);
            end;
            Temp6 := Temp25;
            fsplit(Temp10, Temp19, Temp21, Temp23);
            if FlagIsSet(Num17, 2)=0 then begin
              Temp6 := GetStrCase(Temp11)+Temp20+Temp22;
            end;
            Idx3 := 1;
            inc(Idx2);
            while ((POctetAt0(Total10)^[Idx2])<>0) and ((POctetAt0(Total10)^[Idx2])<>32) and (Idx3<=255) do begin
              Buf257[Idx3] := POctetAt0(Total10)^[Idx2];
              inc(Idx3);
              inc(Idx2);
            end;
            dec(Idx3);
            Val58 := Val60;
            if Val58=0 then begin
              Total12 := 0;
            end else begin
              val(Temp25, Total12, Idx4);
              if Num25<>0 then begin
                Total12 := 0;
              end;
            end;
            Total14 := Total12;
            Idx3 := 1;
            inc(Idx2);
            while ((POctetAt0(Total10)^[Idx2])<>0) and ((POctetAt0(Total10)^[Idx2])<>32) and (Idx3<=255) do begin
              Buf257[Idx3] := POctetAt0(Total10)^[Idx2];
              inc(Idx3);
              inc(Idx2);
            end;
            dec(Idx3);
            Val58 := Val60;
            if Val58=0 then begin
              Total17 := 0;
            end else begin
              Total17 := OctalStr2Long(Temp25);
              if Total17=0 then begin
                FaxCAddr3View(Total11, 19913);
                Total17 := 0;
                Temp12(longint(Arg), 0, 0);
                SetPortStatus(0);
              end;
            end;
            Total15 := 0;
            Total16 := 0;
            Val32 := 3;
            Val21 := 1;
            Num18 := 1024;
            Val25 := 1;
            Total9 := Total12;
            Val16 := 19;
          end else begin
            if Val18<>0 then begin
              Val16 := 21;
            end else begin
              Val16 := 14;
              NewTimer(Val17, Num22);                                   { Start the timeout. }
            end;
          end;
        end;
        19: begin
          ApXmodemSetStatus14(Arg);
          Val16 := 20;
          Val68 := 0;
        end;
        20: begin
          Val68 := RunApXmodem2(Arg);
          if Val68=2 then begin
            if PortStatus=0 then begin
              assign(Temp24, Temp10);
              reset(Temp24, 1);
              if ioresult=0 then begin
                if Total9<>0 then begin
                  Total19 := filesize(Temp24);
                  if (Total19 - Total9)<1024 then begin
                    seek(Temp24, Total9);
                    truncate(Temp24);
                    Num26 := ioresult;
                    if Num26<>0 then begin
                      FaxCAddr3View(Total11, Num26 + 10000);
                      SetPortStatus(0);
                    end;
                  end;
                end;
                if Total17<>0 then begin
                  Total17 := ApAbsPclPackDate(Total17);
                  setftime(Val57, Total17);
                  Num26 := ioresult;
                  if Num26<>0 then begin
                    FaxCAddr3View(Total11, Num26 + 10000);
                    SetPortStatus(0);
                  end;
                end;
              end;
              close(Temp24);
              if ioresult<>0 then begin
              end;
              Val16 := 12;
              NewTimer(Val17, Num22);                                   { Start the timeout. }
              Val27 := 1;
            end else begin
              Val16 := 21;
            end;
          end;
          POctetAt107(Total11)^.v := 1;
        end;
        21: begin
          ShowLastStatus(Arg);
          Val16 := 22;
          POctetAt107(Total11)^.v := 0;
        end;
      end;
    end;
    Branch: ;
    case Val16 of
      20: begin
        RunApYmodem3 := Val68;
      end;
      12, 18, 17, 21, 19: begin
        RunApYmodem3 := 0;
      end;
      13, 14, 15, 16: begin
        RunApYmodem3 := 1;
      end;
      22: begin
        RunApYmodem3 := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApYmodemCheckStatus2(Arg: pointer);
var
  Val51: byte;
  Val52: byte absolute Val51;
begin
  with PFields18(Arg)^ do begin
    with PFields19(Addr)^ do begin
      SetApYmodem2(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Val52 := RunApYmodem3(Arg);
        if Val52=1 then begin
          Temp9(longint(Arg));
        end;
      until Val52=2;
    end;
  end;
end;
end.
