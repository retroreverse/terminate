{ ASCII file transfers. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ApAscii;
interface
uses TTypes;
procedure InitAscii(var Arg; Arg2: longint);
procedure FreeApAscii2(var Arg);
procedure SetDelays(Arg: pointer; Arg2: word; Arg3: word);
procedure ApAsciiCheckStatus(Arg: pointer);
procedure ApAsciiCheckStatus2(Arg: pointer);
procedure ApAsciiSetStatus(var Arg; Arg2: longint; Arg3: word; Arg4: word; Arg5: word);
function ApAsciiSetStatus2(Arg: pointer): byte;
function GetApAscii(Arg: pointer; var Arg2): byte;
procedure ProcessApAscii(Arg: pointer; var Arg2; var Arg3; var Arg4);
procedure ApAsciiSetStatus3(Arg: pointer);
function ApAsciiSetStatus4(Arg: pointer): byte;
procedure ApAsciiSetStatus5(Arg: pointer);
function ApAsciiSetStatus6(Arg: pointer): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApAbsPcl, ApCom, ApTimer, ApMisc, HeapUtil, StrCase;
type
  TFields=record case byte of 0: (Total8: longint); 1: (Buf190: array[0..19] of byte; Val: byte); 2: (Buf191: array[0..3]
of byte; Num6: word); 3: (Buf192: array[0..5] of byte; Num7: word); 4: (Buf193: array[0..7] of byte; Val2: byte); 5: (
  Buf194: array[0..8] of byte; Val3: byte); 6: (Buf195: array[0..9] of byte; Num8: word); 7: (Buf196: array[0..12] of
  byte;
Num9: word) end; PFields=^TFields;
  TFields2=record case byte of 0: (Val4: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf197: array[0..3] of byte; Num6: word); 1: (Buf190: array[0..5] of byte; Num7: word)
end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..14] of byte; Num10: word); 2: (Buf191:
  array[0..3] of
byte; Num6: word); 3: (Buf192: array[0..12] of byte; Num9: word); 4: (Buf193: array[0..7] of byte; Val2: byte); 5: (
  Buf194: array[0..5] of byte; Num7: word); 6: (Buf195: array[0..16] of byte; Num11: word) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf198: array[0..32] of byte; Num12: word); 1: (Total9: longint); 2: (Buf199:
  array[0..341]
of byte; Total10: longint) end; PFields5=^TFields5;
  TFields6=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..8] of byte; Val3: byte) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf198: array[0..341] of byte; Total10: longint); 1: (Buf200: array[0..337] of byte;
Total11: longint); 2: (Buf199: array[0..357] of byte; Total12: longint); 3: (Buf201: array[0..349] of byte; Temp:
  TByteArray8) end;
  PFields7=^TFields7;
  TFields8=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..8] of byte; Val3: byte); 2: (Buf191: array[0..18]
  of
byte; Val5: byte) end; PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf198: array[0..248] of byte; Val6: byte); 1: (Buf200: array[0..253] of byte;
Num13: word); 2: (Total9: longint); 3: (Buf201: array[0..30] of byte; Num14: word); 4: (Buf202: array[0..121] of byte;
Temp2: TCallBack11); 5: (Buf203: array[0..41] of byte; Val7: byte); 6: (Buf204: array[0..377] of byte; Val8: byte) end;
  PFields9=^TFields9;
  TFields10=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..18] of byte; Val5: byte); 2: (Buf191:
  array[0..23]
of byte; Val9: byte); 3: (Buf192: array[0..16] of byte; Num11: word); 4: (Buf193: array[0..19] of byte; Addr2: pointer);
  5: (
  Buf194: array[0..16] of byte; Val10: byte); 6: (Buf195: array[0..24] of byte; Val11: byte); 7: (Buf196: array[0..14] of
  byte;
Num10: word); 8: (Buf205: array[0..24] of byte; Temp3: TByteArray8) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf198: array[0..377] of byte; Val8: byte); 1: (Buf200: array[0..369] of byte;
Temp4: TByteArray8); 2: (Buf199: array[0..369] of byte; Val12: byte); 3: (Buf201: array[0..378] of byte; Num15: word); 4:
  (
  Buf202: array[0..41] of byte; Temp5: TStr79); 5: (Buf203: array[0..41] of byte; Temp6: string); 6: (Buf204:
  array[0..325] of
byte; Temp7: TCallBack2); 7: (Buf206: array[0..548] of byte; Total13: longint); 8: (Buf207: array[0..349] of byte;
Val13: byte); 9: (Buf208: array[0..28] of byte; Num16: word); 10: (Buf209: array[0..34] of byte; Num17: word); 11: (
Total9: longint); 12: (Buf210: array[0..30] of byte; Num14: word); 13: (Buf211: array[0..357] of byte; Total12: longint);
  14: (
  Buf212: array[0..349] of byte; Temp: TByteArray8) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..18] of byte; Val5: byte) end;
  PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf198: array[0..333] of byte; Temp8: TCallBack6) end; PFields13=^TFields13;
  TFields14=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..11] of byte; Val14: byte); 2: (Buf191:
  array[0..18]
of byte; Val5: byte) end; PFields14=^TFields14;
  TFields15=record case byte of 0: (Total9: longint); 1: (Buf200: array[0..36] of byte; Val15: byte) end;
  PFields15=^TFields15;
  TFields16=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..18] of byte; Val5: byte); 2: (Buf191:
  array[0..24]
of byte; Val11: byte); 3: (Buf192: array[0..9] of byte; Num8: word); 4: (Buf193: array[0..11] of byte; Val14: byte); 5: (
  Buf194: array[0..32] of byte; Num18: word); 6: (Buf195: array[0..19] of byte; Total14: longint); 7: (Buf196:
  array[0..24] of byte;
Temp3: TByteArray8); 8: (Buf205: array[0..8] of byte; Val3: byte); 9: (Buf213: array[0..19] of byte; Addr2: pointer) end;
  PFields16=^TFields16;
  TFields17=record case byte of 0: (Buf198: array[0..377] of byte; Val8: byte); 1: (Buf200: array[0..369] of byte;
Temp4: TByteArray8); 2: (Buf199: array[0..369] of byte; Val12: byte); 3: (Buf201: array[0..378] of byte; Num15: word); 4:
  (
  Buf202: array[0..41] of byte; Val7: byte); 5: (Total9: longint); 6: (Buf204: array[0..41] of byte; Temp6: string); 7: (
  Buf206: array[0..257] of byte; Val16: byte); 8: (Buf207: array[0..41] of byte; Temp5: TStr79); 9: (Buf208:
  array[0..257] of byte;
 Temp9: string); 10: (Buf209: array[0..325] of byte; Temp7: TCallBack2); 11: (Buf214: array[0..329] of byte;
Temp10: TCallBack3); 12: (Buf210: array[0..548] of byte; Total13: longint); 13: (Buf211: array[0..30] of byte; Num14:
  word);
14: (Buf212: array[0..28] of byte; Num16: word); 15: (Buf215: array[0..349] of byte; Val13: byte) end;
  PFields17=^TFields17;
  TFields18=record case byte of 0: (Addr: pointer) end; PFields18=^TFields18;
  TFields19=record case byte of 0: (Buf198: array[0..333] of byte; Temp8: TCallBack6) end; PFields19=^TFields19;
var
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Init ascii. }
procedure InitAscii(var Arg; Arg2: longint);
begin
  ApAsciiSetStatus(Arg, Arg2, AsciNum, AsciNum2, XferNum3);
end;
{ Check the result of the port operation. }
procedure ApAsciiSetStatus(var Arg; Arg2: longint; Arg3: word; Arg4: word; Arg5: word);
var
  Buf216: array[1..4] of byte;
  Val17: byte absolute Buf216;
  Total15: longint absolute Buf216;
begin
  SetPortStatus(0);
  ApAbsPclSetStatus(Val17, Arg2, Arg5);
  if PortStatus=0 then begin
    if TryGetMem(Arg, 35)=0 then begin
      FreeApAbsPcl4(Val17);
      FaxCAddr3View(Arg2, 8);
    end else begin
      with PFields(pointer(Arg))^ do begin
        Total8 := Total15;
        if TryGetMem(Val, 1024)=0 then begin
          FreeApAbsPcl4(Val17);
          ReleaseMem(Arg, 35);
          FaxCAddr3View(PLongAt0(Total8)^, 8);
        end else begin
          POctetAt4(Total8)^.v := 8;
          Num6 := Arg3;
          Num7 := Arg4;
          Val2 := AsciFlag;
          Val3 := 0;
          Num8 := AsciNum3;
          Num9 := AsciNum5;
          PWordAt29(Total8)^.v := AsciNum4;
        end;
      end;
    end;
  end;
end;
{ Free ap ascii. }
procedure FreeApAscii2(var Arg);
begin
  with PFields2(pointer(Arg))^ do begin
    FreeApAbsPcl4(pointer(Arg)^);
    ReleaseMem(POctetAt202(longint(Arg))^.v, 1024);
    ReleaseMem(Arg, 35);
  end;
end;
{ Set delays. }
procedure SetDelays(Arg: pointer; Arg2: word; Arg3: word);
begin
  with PFields3(Arg)^ do begin
    Num6 := Arg2;
    Num7 := Arg3;
  end;
end;
{ Check the result of the port operation. }
function ApAsciiSetStatus2(Arg: pointer): byte;
var
  Arg6: array[1..8] of byte;
begin
  if (PFieldAt121(PLongAt0(PLongAt0(longint(Arg))^)^)^.v)<>0 then begin
    SetPortStatus(2926);
    ApAsciiSetStatus2 := 1;
  end else begin
    ApAsciiSetStatus2 := 0;
  end;
end;
{ Return the ASCII transfer state. }
function GetApAscii(Arg: pointer; var Arg2): byte;
var
  Val18: byte;
  Val19: byte absolute Val18;
  Val20: byte;
  Val21: byte absolute Val20;
begin
  with PFields4(Arg)^ do begin
    with PFields5(Addr)^ do begin
      GetApAscii := 0;
      Val21 := 0;
      repeat
        Val19 := TByteArray2Form2(Arg2)[Num10];
        if (Val19=26) and (FlagIsSet(Num12, 2048)<>0) then begin
          GetApAscii := 1;
          exit;
        end;
        UIAddr2View(Total9, Val19);
        inc(Num10);
        inc(Total10, 1);
        if Num6>0 then begin
          Delay(Num6);
          inc(Val21);
          if Val21>Num9 then begin
            exit;
          end;
        end;
        if (Val19=Val2) and (Num7>0) then begin
          Delay(Num7);
          inc(Val21);
          if Val21>Num9 then begin
            exit;
          end;
        end;
      until Num10>Num11;
    end;
  end;
  GetApAscii := 1;
end;
{ Process the ASCII transfer state. }
procedure ProcessApAscii(Arg: pointer; var Arg2; var Arg3; var Arg4);
var
  Val18: array[1..2] of byte;
  Num19: word absolute Val18;
begin
  with PFields6(Arg)^ do begin
    with PFields7(Addr)^ do begin
      for Num19 := 1 to word(Arg3) do begin
        if (TByteArray2Form2(Arg2)[Num19])=26 then begin
          word(Arg3) := Num19;
          Val3 := 1;
        end;
      end;
      inc(Total10, word(Arg3));
      dec(Total11, word(Arg3));
      if Total11<0 then begin
        Total11 := 0;
      end;
      Total12 := ElapsedTime(Temp);
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApAsciiSetStatus3(Arg: pointer);
begin
  with PFields8(Arg)^ do begin
    with PFields9(Addr)^ do begin
      Val6 := 1;
      Num13 := 0;
      POctetAt107(Total9)^.v := 1;
      SetPortStatus(0);
      ResetStatus(Arg);
      ShowFirstStatus(Arg);
      Val3 := 0;
      Num14 := 0;
      Val6 := 1;
      if (Temp2(longint(Arg), @Val7))=0 then begin
        ShowLastStatus(Arg);
        POctetAt107(Total9)^.v := 0;
      end else begin
        Val8 := 1;
        Val5 := 0;
      end;
    end;
  end;
end;
{ Check for timeout. }
function ApAsciiSetStatus4(Arg: pointer): byte;
label Branch;
begin
  with PFields10(Arg)^ do begin
    with PFields11(Addr)^ do begin
      if ApAsciiSetStatus2(Arg)<>0 then begin
        Val5 := 5;
        Val8 := 0;
      end;
      if (TimerExpired(Temp4)<>0) or (Val8<>0) then begin
        Val8 := 0;
        NewTimer(Val12, Num15);
        ApAbsPclSetStatus5(Arg, 0, 0);
      end;
      case Val5 of
        0: begin
          ResetStatus(Arg);
          Val9 := 0;
          Temp5 := UpperText(Temp6);
          Temp7(longint(Arg), 4);
          ApAbsPclAssignFile4(Arg);
          if PortStatus<>0 then begin
            Val5 := 5;
            goto Branch;
          end;
          Total13 := 0;
          Val5 := 1;
          NewTimer(Val13, 1);                                           { Start the timeout. }
        end;
        1: begin
          Num11 := Num16;
          Val9 := ApAbsPclReadBlock2(Arg, Addr2^, Val10);
          Val5 := 2;
          NewTimer(Val11, Num17);
          Num10 := 1;
        end;
        2: begin
          if OutBuffFree(Total9)>Num16 then begin
            Val5 := 3;
          end else begin
            if TimerExpired(Temp3)<>0 then begin
              FaxCAddr3View(Total9, 2921);
              Val5 := 5;
            end;
          end;
        end;
        3: begin
          if Num11<=0 then begin
            Val5 := 5;
          end else begin
            if PortStatus=0 then begin
              if GetApAscii(Arg, Addr2^)<>0 then begin
                if PortStatus<>0 then begin
                  FlushOutBuffer(Total9);
                  Val5 := 5;
                  goto Branch;
                end;
                inc(Num14);
                inc(Total13, Num16);
                if Val9<>0 then begin
                  Val5 := 4;
                  NewTimer(Val11, Num17);                               { Start the timeout. }
                end else begin
                  Val5 := 1;
                end;
                Val8 := 1;
                Total12 := ElapsedTime(Temp);
              end;
            end else begin
              Val5 := 5;
            end;
          end;
        end;
        4: begin
          if OutBuffUsed(Total9)<=1 then begin
            Val5 := 5;
            SetPortStatus(9908);
          end;
          if TimerExpired(Temp3)<>0 then begin
            FaxCAddr3View(Total9, 12923);
            Val5 := 5;
          end;
        end;
        5: begin
          if PortStatus=9902 then begin
            FlushInBuffer(Total9);
          end;
          ApAbsPclCloseFile(Arg);
          if PortStatus=9908 then begin
            SetPortStatus(0);
            Temp7(longint(Arg), 5);
          end else begin
            Temp7(longint(Arg), 6);
          end;
          ShowLastStatus(Arg);
          Val5 := 6;
          POctetAt107(Total9)^.v := 0;
        end;
      end;
    end;
    Branch: ;
    case Val5 of
      0, 1, 3, 5: begin
        ApAsciiSetStatus4 := 0;
      end;
      4, 2: begin
        ApAsciiSetStatus4 := 1;
      end;
      6: begin
        ApAsciiSetStatus4 := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApAsciiCheckStatus(Arg: pointer);
var
  Val22: byte;
  Val23: byte absolute Val22;
begin
  with PFields12(Arg)^ do begin
    with PFields13(Addr)^ do begin
      ApAsciiSetStatus3(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      Val5 := 0;
      repeat
        Val23 := ApAsciiSetStatus4(Arg);
        if Val23=1 then begin
          Temp8(longint(Arg));
        end;
      until Val23=2;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApAsciiSetStatus5(Arg: pointer);
begin
  with PFields14(Arg)^ do begin
    with PFields15(Addr)^ do begin
      POctetAt107(Total9)^.v := 1;
      Val15 := 0;
    end;
    SetPortStatus(0);
    Val14 := 0;
    Val5 := 7;
  end;
  ResetStatus(Arg);
  SetPortStatus(0);
  ShowFirstStatus(Arg);
end;
{ Check for timeout. }
function ApAsciiSetStatus6(Arg: pointer): byte;
var
  Val18: byte;
  Val19: byte absolute Val18;
  Buf216: array[1..2] of byte;
  Val17: byte absolute Buf216;
  Num20: word absolute Buf216;
  Val24: byte;
  Val25: byte absolute Val24;
  Val26: byte;
  Val27: byte absolute Val26;
  Buf217: array[1..2] of byte;
  Num21: word absolute Buf217; label Branch2;
begin
  with PFields16(Arg)^ do begin
    with PFields17(Addr)^ do begin
      if ApAsciiSetStatus2(Arg)<>0 then begin
        Val5 := 10;
        SetPortStatus(9908);
        Val8 := 0;
      end;
      if (TimerExpired(Temp4)<>0) or (Val8<>0) then begin
        Val8 := 0;
        NewTimer(Val12, Num15);
        Num21 := PortStatus;
        if PortStatus=0 then begin
          SetPortStatus(9918);
        end;
        ApAbsPclSetStatus5(Arg, 0, 0);
        SetPortStatus(Num21);
      end;
      case Val5 of
        7: begin
          if Val7=0 then begin
            FaxCAddr3View(Total9, 9917);
            Val5 := 10;
            goto Branch2;
          end else begin
            if (StrCaseCopyText5(Temp6)='') and (Val16<>0) then begin
              Temp5 := GetStrCase(Temp9)+Temp6;
            end;
            Temp5 := UpperText(Temp6);
          end;
          Temp7(longint(Arg), 0);
          if (Temp10(longint(Arg)))=0 then begin
            FaxCAddr3View(Total9, 19919);
            Val5 := 10;
            goto Branch2;
          end;
          ApAbsPclAssignFile5(Arg);
          if PortStatus<>0 then begin
            Val5 := 10;
            goto Branch2;
          end;
          Val5 := 8;
          Total13 := 0;
          Num14 := 1;
          NewTimer(Val11, Num8);                                        { Start the timeout. }
          Val14 := 1;
          Num18 := 0;
          Val8 := 1;
        end;
        8: begin
          while (UIAddr3View(Total9)<>0) and (Num18<Num16) do begin
            if Val14<>0 then begin
              Val14 := 0;
              NewTimer(Val13, 1);
            end;
            InfoAddrView(Total9, @Val19);
            inc(Num18);
            POctetAt0(Total14)^[Num18] := Val19;
          end;
          if Num18>=Num16 then begin
            Val5 := 9;
          end else begin
            if TimerExpired(Temp3)<>0 then begin
              Val3 := 1;
              Val5 := 9;
            end;
          end;
        end;
        9: begin
          Num20 := Num18;
          ProcessApAscii(Arg, Addr2^, Val17, Val27);
          if PortStatus=0 then begin
            Val25 := RunApAbsPcl4(Arg, Addr2^, Num20);
            if PortStatus=0 then begin
              inc(Total13, Num20);
              NewTimer(Val11, Num8);                                    { Start the timeout. }
              Val8 := 1;
              Num18 := 0;
              if Val3<>0 then begin
                Val5 := 10;
              end else begin
                Val5 := 8;
              end;
            end else begin
              Val5 := 10;
            end;
          end else begin
            Val5 := 10;
          end;
        end;
        10: begin
          ApAbsPclWriteBlock(Arg);
          Temp7(longint(Arg), 1);
          ShowLastStatus(Arg);
          POctetAt107(Total9)^.v := 0;
          Val5 := 11;
          SetPortStatus(0);
        end;
      end;
    end;
    Branch2: ;
    case Val5 of
      7, 9, 10: begin
        ApAsciiSetStatus6 := 0;
      end;
      8: begin
        ApAsciiSetStatus6 := 1;
      end;
      11: begin
        ApAsciiSetStatus6 := 2;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure ApAsciiCheckStatus2(Arg: pointer);
var
  Val22: byte;
  Val23: byte absolute Val22;
begin
  with PFields18(Arg)^ do begin
    with PFields19(Addr)^ do begin
      ApAsciiSetStatus5(Arg);
      if PortStatus<>0 then begin
        exit;
      end;
      repeat
        Val23 := ApAsciiSetStatus6(Arg);
        if Val23=1 then begin
          Temp8(longint(Arg));
        end;
      until Val23=2;
    end;
  end;
end;
end.
