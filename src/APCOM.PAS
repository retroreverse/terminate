{ Communications port services. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A-,D-,L-,N-,E-,P-,T-}
unit ApCom;
interface
uses TTypes;
procedure ChangeBaud(Arg: pointer; Arg2: longint);
procedure ChangeParity(Arg: pointer; Arg2: byte);
procedure ChangeDataBits(Arg: pointer; Arg2: byte);
procedure ChangeStopBits(Arg: pointer; Arg2: byte);
procedure ChangeBufferSizes(Arg: pointer; Arg2: word; Arg3: word);
procedure PutString(Arg: pointer; Arg2: string);
procedure ApComCopyData(Arg: pointer; var Arg2; Arg3: word; var Arg4);
procedure FlushInBuffer(Arg: longint);
procedure FlushOutBuffer(Arg: longint);
function InBuffUsed(Arg: longint): word;
function OutBuffUsed(Arg: longint): word;
function OutBuffFree(Arg: longint): word;
procedure DrainOutBuffer(Arg: pointer; Arg2: word);
procedure SWFlowEnable(Arg: longint; Arg2: word; Arg3: word);
procedure SWFlowEnableOpt(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
procedure RunApCom(Arg: longint);
function GetApCom(Arg: longint): byte;
procedure HWFlowEnable(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
procedure RunApCom2(Arg: longint);
function GetApCom2(Arg: longint): byte;
procedure SetDTR(Arg: pointer; Arg2: byte);
procedure SetRTS(Arg: pointer; Arg2: byte);
function CheckCTS(Arg: longint): byte;
function CheckDSR(Arg: longint): byte;
function GetApCom3(Arg: longint): byte;
function CheckDeltaRI(Arg: longint): byte;
function GetBaseAddr(Arg: pointer): word;
procedure SetApCom3(Arg: pointer; Arg2: pointer);
procedure SetApCom6(Arg: pointer; Arg2: pointer);
function ProtocolInProgress(Arg: pointer): byte;
function ApComCheckTimer(Arg: pointer; Arg2: TByteArray8): byte;
procedure SetApCom5(Arg: word; Arg2: word; Arg3: word);
procedure PutBlock(Arg: pointer; var Arg2; Arg3: word; var Arg4);
function GetModemStatusPrim(Arg: pointer; Arg2: byte): byte;
implementation
uses Dos, Overlay, TermCnst, TermVars, ApTimer, ApMisc, HeapUtil;
type
  TBlock79=record case byte of 0: (p: array[0..120] of byte; v: longint) end; PField=^TBlock79;
  THandler=procedure(Arg5: longint; Arg: pointer; Arg2: pointer; Arg3: pointer; Arg4: pointer);
  THandler2=procedure(Arg5: longint; Arg: byte; Arg2: word; Arg3: word; Arg4: word);
  TFields=record case byte of 0: (Buf190: array[0..95] of byte; Val: byte); 1: (Buf191: array[0..96] of byte;
Val2: byte); 2: (Buf192: array[0..97] of byte; Val3: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..96] of byte; Val2: byte); 1: (Buf191: array[0..97] of byte;
Val3: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf190: array[0..95] of byte; Val: byte); 1: (Buf191: array[0..97] of byte;
Val3: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf190: array[0..95] of byte; Val: byte); 1: (Buf191: array[0..96] of byte;
Val2: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Buf190: array[0..3] of byte; Num6: word); 1: (Buf191: array[0..5] of byte; Num7: word);
2: (Buf192: array[0..29] of byte; Total8: longint); 3: (Buf193: array[0..25] of byte; Total9: longint); 4: (Buf194:
  array[0..33] of
byte; Total10: longint); 5: (Buf195: array[0..37] of byte; Total11: longint); 6: (Buf196: array[0..37] of byte; Num8:
  word) end;
  PFields5=^TFields5;
  TFields6=record case byte of 0: (Buf197: array[0..7] of byte; Num9: word); 1: (Buf198: array[0..9] of byte; Num10:
  word);
2: (Buf199: array[0..45] of byte; Total12: longint); 3: (Buf200: array[0..41] of byte; Total13: longint); 4: (Buf201:
  array[0..49] of
byte; Total14: longint); 5: (Buf202: array[0..53] of byte; Total15: longint); 6: (Buf203: array[0..53] of byte; Num11:
  word) end;
  PFields6=^TFields6;
  TFields7=record case byte of 0: (Buf204: array[0..61] of byte; Total16: longint); 1: (Buf205: array[0..57] of byte;
Total17: longint); 2: (Buf206: array[0..65] of byte; Total18: longint); 3: (Buf207: array[0..69] of byte; Total19:
  longint); 4: (
  Buf208: array[0..69] of byte; Num12: word); 5: (Buf209: array[0..3] of byte; Num13: word) end; PFields7=^TFields7;
  TFields8=record case byte of 0: (Buf210: array[0..92] of byte; Val4: byte); 1: (Buf211: array[0..3] of byte; Num14:
  word);
 2: (Buf212: array[0..25] of byte; Val5: byte); 3: (Buf213: array[0..93] of byte; Val6: byte); 4: (Buf214: array[0..57]
  of byte;
 Val7: byte); 5: (Buf215: array[0..41] of byte; Val8: byte); 6: (Buf216: array[0..7] of byte; Num15: word) end;
  PFields8=^TFields8;
  TFields9=record case byte of 0: (Buf190: array[0..45] of byte; Num16: word); 1: (Buf191: array[0..49] of byte;
Num17: word); 2: (Buf192: array[0..53] of byte; Num18: word); 3: (Buf193: array[0..45] of byte; Addr: pointer); 4: (
  Buf194: array[0..41] of byte; Addr2: pointer); 5: (Buf195: array[0..45] of byte; Total20: longint); 6: (Buf196:
  array[0..41] of
byte; Total21: longint); 7: (Buf217: array[0..9] of byte; Num19: word); 8: (Buf218: array[0..53] of byte; Total22:
  longint) end;
  PFields9=^TFields9;
  TFields10=record case byte of 0: (Buf190: array[0..80] of byte; Val9: byte) end; PFields10=^TFields10;
  TFields11=record case byte of 0: (Buf190: array[0..80] of byte; Val9: byte) end; PFields11=^TFields11;
  TFields12=record case byte of 0: (Buf190: array[0..79] of byte; Val10: byte) end; PFields12=^TFields12;
  TFields13=record case byte of 0: (Buf190: array[0..112] of byte; Total23: longint); 1: (Buf191: array[0..116] of byte;
Total24: longint) end; PFields13=^TFields13;
var
  EngAddr10View: TCallBack14 absolute EngAddr10;
  FaxCAddr2View: TCallBack8 absolute FaxCAddr2;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UartAddr5View: TCallBack6 absolute UartAddr5;
  MainAddrView: TCallBack2 absolute MainAddr;
  FaxCAddr3View: TCallBack9 absolute FaxCAddr3;
  DigiAddr3View: TCallBack3 absolute DigiAddr3;
  DigiAddr4View: THandler2 absolute DigiAddr4;
  DigiAddr5View: TCallBack3 absolute DigiAddr5;
  DigiAddr6View: THandler2 absolute DigiAddr6;
  DigiAddr7View: TCallBack3 absolute DigiAddr7;
  DigiAddr9View: THandler absolute DigiAddr9;
  DigiAddr10View: TCallBack8 absolute DigiAddr10;
{ Flag is set. }
function FlagIsSet(Flags, FlagMask: word): byte; inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
{ Check for timeout. }
function ApComCheckTimer(Arg: pointer; Arg2: TByteArray8): byte;
begin
  ApComCheckTimer := 1;
  if TimerExpired(Arg2)<>0 then begin
    PortResult := 2923;
  end else begin
    if (PFieldAt121(longint(Arg))^.v)<>0 then begin
      PortResult := 2926;
    end else begin
      ApComCheckTimer := 0;
    end;
  end;
end;
{ Change baud. }
procedure ChangeBaud(Arg: pointer; Arg2: longint);
begin
  with PFields(Arg)^ do begin
    EngAddr10View(longint(Arg), Arg2, Val, Val2, Val3);
  end;
end;
{ Change parity. }
procedure ChangeParity(Arg: pointer; Arg2: byte);
begin
  with PFields2(Arg)^ do begin
    EngAddr10View(longint(Arg), 0, Arg2, Val2, Val3);
  end;
end;
{ Change data bits. }
procedure ChangeDataBits(Arg: pointer; Arg2: byte);
begin
  with PFields3(Arg)^ do begin
    EngAddr10View(longint(Arg), 0, Val, Arg2, Val3);
  end;
end;
{ Change stop bits. }
procedure ChangeStopBits(Arg: pointer; Arg2: byte);
begin
  with PFields4(Arg)^ do begin
    EngAddr10View(longint(Arg), 0, Val, Val2, Arg2);
  end;
end;
{ Change buffer sizes. }
procedure ChangeBufferSizes(Arg: pointer; Arg2: word; Arg3: word);
var
  Buf219: array[1..2] of byte;
  Num20: word absolute Buf219; label Branch, Branch2, Branch3;
  { Set the port status. }
  procedure SetApCom(Num21: word);
  begin
    with PFields5(Arg)^ do begin
      Num6 := Num21;
      Num7 := 0;
      Total8 := Total9;
      Total10 := Total9;
      Total11 := Total9;
      inc(Num8, Num6);
    end;
  end;
  { Set the port status. }
  procedure SetApCom2(Num21: word);
  begin
    with PFields6(Arg)^ do begin
      Num9 := Num21;
      Num10 := 0;
      Total12 := Total13;
      Total14 := Total13;
      Total15 := Total13;
      inc(Num11, Num9);
    end;
  end;
  { Allocate ap com. }
  procedure AllocateApCom;
  begin
    with PFields7(Arg)^ do begin
      Total16 := Total17;
      Total18 := Total17;
      Total19 := Total17;
      inc(Num12, Num13);
    end;
  end;
begin
  PortResult := 0;
  if (Arg2<>0) or (Arg3<>0) then begin
    if (Arg2<>0) and (CheckRange(Arg2, 10, 65521)=0) then begin
      FaxCAddr3View(longint(Arg), 18904);
    end else begin
      if (Arg3<>0) and (CheckRange(Arg3, 10, 65521)=0) then begin
        FaxCAddr3View(longint(Arg), 18904);
      end else begin
        with PFields8(Arg)^ do begin
          if Val4=0 then begin
            FaxCAddr3View(longint(Arg), 18910);
          end else begin
            MainAddrView(longint(Arg), 0);
            Num20 := Num14;
            if Arg2<>0 then begin
              ReleaseMem(Val5, Num14);
              if TryGetMem(Val5, Arg2)=0 then begin
                if TryGetMem(Val5, Num14)<>0 then begin
                end;
                SetApCom(Num14);
                goto Branch3;
              end;
              if Val6<>0 then begin
                ReleaseMem(Val7, Num14);
                if TryGetMem(Val7, Arg2)=0 then begin
                  if TryGetMem(Val7, Num14)<>0 then begin
                  end;
                  Num14 := Num20;
                  AllocateApCom;
                  goto Branch2;
                end;
              end;
            end;
            if Arg3<>0 then begin
              ReleaseMem(Val8, Num15);
              if TryGetMem(Val8, Arg3)=0 then begin
                if TryGetMem(Val8, Num15)<>0 then begin
                end;
                SetApCom2(Num15);
                goto Branch;
              end;
            end;
            if Arg2<>0 then begin
              SetApCom(Arg2);
              if Val6<>0 then begin
                AllocateApCom;
              end;
            end;
            if Arg3<>0 then begin
              SetApCom2(Arg3);
            end;
            MainAddrView(longint(Arg), 0);
            exit;
            Branch: ;
            if (Arg2<>0) and (Val6<>0) then begin
              ReleaseMem(Val7, Arg2);
              if TryGetMem(Val7, Num14)<>0 then begin
              end;
              AllocateApCom;
            end;
            Branch2: ;
            if Arg2<>0 then begin
              ReleaseMem(Val5, Arg2);
              if TryGetMem(Val5, Num14)<>0 then begin
              end;
              SetApCom(Num14);
            end;
            Branch3: ;
            MainAddrView(longint(Arg), 0);
            FaxCAddr3View(longint(Arg), 10008);
          end;
        end;
      end;
    end;
  end;
end;
{ Put string. }
procedure PutString(Arg: pointer; Arg2: string);
var
  Buf220: array[1..2] of byte;
  Idx: integer absolute Buf220;
begin
  PortResult := 0;
  if ((FlagIsSet(PWordAt22(longint(Arg))^.v, 4))=0) and ((TOctetView5(Arg2).v)>(OutBuffFree(longint(Arg)))) then begin
    FaxCAddr3View(longint(Arg), 12921);
  end else begin
    for Idx := 1 to TOctetView5(Arg2).v do begin
      UIAddr2View(longint(Arg), TOctetView4(Arg2).v[Idx]);
      if PortResult<>0 then begin
        exit;
      end;
    end;
  end;
end;
{ Put block. }
procedure PutBlock(Arg: pointer; var Arg2; Arg3: word; var Arg4);
var
  Buf219: array[1..2] of byte;
  Num20: word absolute Buf219;
begin
  PortResult := 0;
  word(Arg4) := 0;
  if Arg3=0 then begin
    FaxCAddr3View(longint(Arg), 18904);
  end else begin
    if ((FlagIsSet(PWordAt22(longint(Arg))^.v, 4))=0) and ((OutBuffFree(longint(Arg)))<Arg3) then begin
      FaxCAddr3View(longint(Arg), 12921);
    end else begin
      Num20 := 0;
      repeat
        UIAddr2View(longint(Arg), TOctetAt0(Arg2)[Num20]);
        if PortResult=0 then begin
          inc(Num20);
        end;
      until (PortResult<>0) or (Num20=Arg3);
      word(Arg4) := Num20;
    end;
  end;
end;
{ Copy the data to the destination. }
procedure ApComCopyData(Arg: pointer; var Arg2; Arg3: word; var Arg4);
var
  Buf219: array[1..2] of byte;
  Num20: word absolute Buf219;
  Buf221: array[1..2] of byte;
  Num22: word absolute Buf221;
  Buf222: array[1..2] of byte;
  Num23: word absolute Buf222;
  Buf223: array[1..2] of byte;
  Num24: word absolute Buf223;
  Buf224: array[1..2] of byte;
  Num25: word absolute Buf224;
begin
  PortResult := 0;
  word(Arg4) := 0;
  if Arg3=0 then begin
    FaxCAddr3View(longint(Arg), 18904);
  end else begin
    if (POctetAt93(longint(Arg))^.v)=0 then begin
      PutBlock(Arg, Arg2, Arg3, Arg4);
    end else begin
      if ((FlagIsSet(PWordAt22(longint(Arg))^.v, 4))=0) and ((OutBuffFree(longint(Arg)))<Arg3) then begin
        FaxCAddr3View(longint(Arg), 12921);
      end else begin
        if (FlagIsSet(PWordAt22(longint(Arg))^.v, 128))<>0 then begin
          Num22 := 0;
          Num24 := Arg3;
          repeat
            Num25 := PFieldAt74(longint(Arg))^.v;
            asm
              les di,Arg2
              add di,Num22
              mov ah,$19
              mov cx,Num24
              mov dx,Num25
              int $14
              mov Num23,ax
            end;
            word(Arg4) := Num23;
            inc(Num22, Num23);
            dec(Num24, Num23);
          until Num22>=Arg3;
          word(Arg4) := Arg3;
        end else begin
          if (OutBuffFree(longint(Arg)))<Arg3 then begin
            Arg3 := OutBuffFree(longint(Arg));
          end;
          with PFields9(Arg)^ do begin
            asm
              pushf
              cli
            end;
            if Num16>=Num17 then begin
              Num20 := Num18 - Num16;
              if Num20>=Arg3 then begin
                move(Arg2, Addr^, Arg3);
                inc(Num16, Arg3);
              end else begin
                move(Arg2, Addr^, Num20);
                move(TOctetAt0(Arg2)[Num20], Addr2^, Arg3 - Num20);
                Total20 := Total21;
                inc(Num16, Arg3 - Num20);
              end;
            end else begin
              move(Arg2, Addr^, Arg3);
              inc(Num16, Arg3);
            end;
            inc(Num19, Arg3);
            if Total20=Total22 then begin
              Total20 := Total21;
            end;
          end;
          UartAddr5View(longint(Arg));
          asm
            popf
          end;
          word(Arg4) := Arg3;
        end;
      end;
    end;
  end;
end;
{ Flush in buffer. }
procedure FlushInBuffer(Arg: longint);
begin
  DigiAddr10View(Arg, 1, 0);
end;
{ Flush out buffer. }
procedure FlushOutBuffer(Arg: longint);
begin
  DigiAddr10View(Arg, 0, 1);
end;
{ In buff used. }
function InBuffUsed(Arg: longint): word;
var
  Buf221: array[1..2] of byte;
  Val11: byte absolute Buf221;
  Buf222: array[1..2] of byte;
  Val12: byte absolute Buf222;
  Buf223: array[1..2] of byte;
  Val13: byte absolute Buf223;
  Num24: word absolute Buf223;
  Buf224: array[1..2] of byte;
  Val14: byte absolute Buf224;
begin
  DigiAddr9View(Arg, @Val11, @Val12, @Val13, @Val14);
  InBuffUsed := Num24;
end;
{ Out buff used. }
function OutBuffUsed(Arg: longint): word;
var
  Buf221: array[1..2] of byte;
  Val11: byte absolute Buf221;
  Buf222: array[1..2] of byte;
  Val12: byte absolute Buf222;
  Buf223: array[1..2] of byte;
  Val13: byte absolute Buf223;
  Buf224: array[1..2] of byte;
  Val14: byte absolute Buf224;
  Num25: word absolute Buf224;
begin
  DigiAddr9View(Arg, @Val11, @Val12, @Val13, @Val14);
  OutBuffUsed := Num25;
end;
{ Out buff free. }
function OutBuffFree(Arg: longint): word;
var
  Buf221: array[1..2] of byte;
  Val11: byte absolute Buf221;
  Buf222: array[1..2] of byte;
  Val12: byte absolute Buf222;
  Num23: word absolute Buf222;
  Buf223: array[1..2] of byte;
  Val13: byte absolute Buf223;
  Buf224: array[1..2] of byte;
  Val14: byte absolute Buf224;
begin
  DigiAddr9View(Arg, @Val11, @Val12, @Val13, @Val14);
  OutBuffFree := Num23;
end;
{ Start the timeout. }
procedure DrainOutBuffer(Arg: pointer; Arg2: word);
var
  Buf223: array[1..8] of byte;
  Val13: byte absolute Buf223;
  Temp: TByteArray8 absolute Buf223;
begin
  PortResult := 0;
  NewTimer(Val13, Arg2);
  while (PortResult=0) and ((PWordAt10(longint(Arg))^.v)<>0) and (ApComCheckTimer(Arg, Temp)=0) do begin
  end;
  if ((PortResult mod 10000)=2923) or ((PortResult mod 10000)=2926) then begin
    FaxCAddr3View(longint(Arg), (PortResult mod 10000) + 10000);
  end;
end;
{ S w flow enable. }
procedure SWFlowEnable(Arg: longint; Arg2: word; Arg3: word);
begin
  DigiAddr6View(Arg, 1, Arg2, Arg3, 3);
end;
{ S w flow enable opt. }
procedure SWFlowEnableOpt(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
begin
  DigiAddr6View(Arg, 1, Arg2, Arg3, TFieldRec(Arg4).v);
end;
{ Call the port status. }
procedure RunApCom(Arg: longint);
begin
  DigiAddr6View(Arg, 0, 0, 0, 0);
end;
{ Return the port status. }
function GetApCom(Arg: longint): byte;
begin
  GetApCom := DigiAddr7View(Arg);
end;
{ H w flow enable. }
procedure HWFlowEnable(Arg: longint; Arg2: word; Arg3: word; Arg4: word);
begin
  DigiAddr4View(Arg, 1, Arg2, Arg3, Arg4);
end;
{ Call the port status. }
procedure RunApCom2(Arg: longint);
begin
  DigiAddr4View(Arg, 0, 0, 0, 0);
end;
{ Return the port status. }
function GetApCom2(Arg: longint): byte;
begin
  GetApCom2 := DigiAddr5View(Arg);
end;
{ Set d t r. }
procedure SetDTR(Arg: pointer; Arg2: byte);
begin
  with PFields10(Arg)^ do begin
    FaxCAddr2View(longint(Arg), Arg2, byte((Val9 and 2)=2));
  end;
end;
{ Set r t s. }
procedure SetRTS(Arg: pointer; Arg2: byte);
begin
  with PFields11(Arg)^ do begin
    FaxCAddr2View(longint(Arg), byte((Val9 and 1)=1), Arg2);
  end;
end;
{ Get modem status prim. }
function GetModemStatusPrim(Arg: pointer; Arg2: byte): byte;
begin
  with PFields12(Arg)^ do begin
    asm
      pushf
      cli
    end;
    POctetAt80(longint(Arg))^.v := DigiAddr3View(longint(Arg));
    asm
      popf
    end;
    GetModemStatusPrim := Val10;
    asm
      pushf
      cli
    end;
    Val10 := Val10 and Arg2;
  end;
  asm
    popf
  end;
end;
{ Check c t s. }
function CheckCTS(Arg: longint): byte;
begin
  CheckCTS := byte(((GetModemStatusPrim(pointer(Arg), 255)) and 16)=16);
end;
{ Check d s r. }
function CheckDSR(Arg: longint): byte;
begin
  CheckDSR := byte(((GetModemStatusPrim(pointer(Arg), 255)) and 32)=32);
end;
{ Return the port status. }
function GetApCom3(Arg: longint): byte;
begin
  GetApCom3 := byte(((GetModemStatusPrim(pointer(Arg), 255)) and ComFlag)=ComFlag);
end;
{ Check delta r i. }
function CheckDeltaRI(Arg: longint): byte;
begin
  CheckDeltaRI := byte(((GetModemStatusPrim(pointer(Arg), 251)) and 4)=4);
end;
{ Get base addr. }
function GetBaseAddr(Arg: pointer): word;
begin
  GetBaseAddr := PWordAt02(longint(Arg))^;
end;
{ Set the port status. }
procedure SetApCom3(Arg: pointer; Arg2: pointer);
begin
  with PFields13(Arg)^ do begin
    Total23 := longint(Arg2);
    Total24 := longint(Arg);
  end;
end;
{ Set the port status. }
procedure SetApCom6(Arg: pointer; Arg2: pointer);
begin
  PField(longint(Arg))^.v := longint(Arg2);
end;
{ Protocol in progress. }
function ProtocolInProgress(Arg: pointer): byte;
begin
  ProtocolInProgress := POctetAt107(longint(Arg))^.v;
end;
{ Install the service routine. }
procedure SetApCom5(Arg: word; Arg2: word; Arg3: word);
begin
end;
begin
  ComAddr := @SetApCom5;
end.
