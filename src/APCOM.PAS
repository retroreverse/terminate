{ Communications port services. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApCom;
interface
uses Imports;
function ApComCheckTimer(Arg7: longint; Arg6: TByteArray8): boolean;
procedure ChangeBaud(Arg7: pointer; Arg6: longint);
procedure ChangeParity(Arg8: pointer; Arg6: byte);
procedure ChangeDataBits(Arg8: pointer; Arg6: byte);
procedure ChangeStopBits(Arg8: pointer; Arg6: byte);
procedure ChangeBufferSizes(Arg7: pointer; Arg8: word; Arg6: word);
procedure ApComStartTimer(Arg10: longint; var Arg8; Arg6: word);
procedure PutString(Arg7: pointer; Arg6: string);
procedure ApComUpdateApCom11(Arg9: pointer; var Arg10; Arg7: word; var Arg6);
procedure ApComUpdateApCom12(Arg9: pointer; var Arg10; Arg7: word; var Arg6);
procedure FlushInBuffer(Arg6: longint);
procedure FlushOutBuffer(Arg6: longint);
function InBuffUsed(Arg6: longint): word;
function OutBuffUsed(Arg6: longint): word;
function OutBuffFree(Arg6: longint): word;
procedure ApComUpdateApCom13(Arg8: pointer; Arg6: word);
procedure SWFlowEnable(Arg7: longint; Arg8: word; Arg6: word);
procedure SWFlowEnableOpt(Arg10: longint; Arg7: word; Arg8: word; Arg6: word);
procedure RunApCom(Arg6: longint);
function GetApCom(Arg6: longint): byte;
procedure HWFlowEnable(Arg10: longint; Arg7: word; Arg8: word; Arg6: word);
procedure RunApCom2(Arg6: longint);
function GetApCom2(Arg6: longint): byte;
procedure SetDTR(Arg8: pointer; Arg6: byte);
procedure SetRTS(Arg8: pointer; Arg6: boolean);
function ApComGetApCom4(Arg8: pointer; Arg6: byte): byte;
function CheckCTS(Arg6: longint): boolean;
function CheckDSR(Arg6: longint): boolean;
function GetApCom3(Arg6: longint): boolean;
function CheckDeltaRI(Arg6: longint): boolean;
function GetBaseAddr(Arg6: pointer): word;
procedure SetApCom3(Arg7: pointer; Arg6: pointer);
procedure SetApCom6(Arg7: pointer; Arg6: pointer);
function ProtocolInProgress(Arg6: pointer): boolean;
procedure ApComUpdateApCom14(Arg7: word; Arg8: word; Arg6: word);
procedure ApComUpdateApCom15;
implementation

{ Test whether the communications timer has expired. }
function ApComCheckTimer(Arg7: longint; Arg6: TByteArray8): boolean;
var
  ArgView: TByteArray8 absolute Arg6;

begin
  ApComCheckTimer := true;
  if TimerExpired(ArgView) then begin                                 { Test for timeout. }
    PortResult := 2923;
  end else if PFields(Arg7)^.f<>0 then begin
    PortResult := 2926;
  end else begin
    ApComCheckTimer := false;
  end;
end;


{ Set the port speed while retaining parity, data bits and stop bits. }
procedure ChangeBaud(Arg7: pointer; Arg6: longint);

begin
  with PView(Arg7)^ do begin
    ComArea3(Arg7, Arg6, FieldValue, FieldValue2, FieldValue3);
  end;
end;


{ Change parity without replacing the other framing settings. }
procedure ChangeParity(Arg8: pointer; Arg6: byte);

begin
  with PView2(Arg8)^ do begin
    ComArea3(Arg8, 0, Arg6, FieldValue4, FieldValue5);
  end;
end;


{ Set the data width and keep the current parity and stop bits. }
procedure ChangeDataBits(Arg8: pointer; Arg6: byte);

begin
  with PView3(Arg8)^ do begin
    ComArea3(Arg8, 0, FieldValue6, Arg6, FieldValue7);
  end;
end;


{ Change the stop bit count without changing the data width or parity. }
procedure ChangeStopBits(Arg8: pointer; Arg6: byte);

begin
  with PView4(Arg8)^ do begin
    ComArea3(Arg8, 0, FieldValue8, FieldValue9, Arg6);
  end;
end;


{ Update PortResult, FieldWord9 and call CompArea6. }
procedure ChangeBufferSizes(Arg7: pointer; Arg8: word; Arg6: word);
label Branch, Branch2, Branch3;
var
  Num: word;

  { Update FieldWord, FieldWord2, FieldCount. }
  procedure SetApCom(Arg11: word);

  begin
    with PView5(Arg7)^ do begin
      FieldWord := Arg11;
      FieldWord2 := 0;
      FieldCount := FieldCount2;
      FieldCount3 := FieldCount2;
      FieldCount4 := FieldCount2;
      inc(FieldWord3, FieldWord);
    end;
  end;


  { Update FieldWord4, FieldWord5, FieldCount5. }
  procedure SetApCom2(Arg11: word);

  begin
    with PView6(Arg7)^ do begin
      FieldWord4 := Arg11;
      FieldWord5 := 0;
      FieldCount5 := FieldCount6;
      FieldCount7 := FieldCount6;
      FieldCount8 := FieldCount6;
      inc(FieldWord6, FieldWord4);
    end;
  end;


  { Update FieldCount9, FieldCount11, FieldCount12 and call CompArea6. }
  procedure AllocateApCom;

  begin
    with PView7(Arg7)^ do begin
      FieldCount9 := FieldCount10;
      FieldCount11 := FieldCount10;
      FieldCount12 := FieldCount10;
      inc(FieldWord7, FieldWord8);
    end;
  end;


begin
  PortResult := 0;
  if (PFields2(Arg7)^.f<>5) and ((Arg8<>0) or (Arg6<>0)) then begin
    if (Arg8<>0) and not CheckRange(Arg8, 10, 65521) then begin
      CompArea6(Arg7, 18904);
    end else if (Arg6<>0) and not CheckRange(Arg6, 10, 65521) then begin
      CompArea6(Arg7, 18904);
    end else begin
      with PView8(Arg7)^ do begin
        if FieldValue10=0 then begin
          CompArea6(Arg7, 18910);
        end else begin
          ComArea5(Arg7, 0);
          Num := FieldWord9;
          if Arg8<>0 then begin
            UpdateSmalHel3(FieldValue11, FieldWord9);
            if not GetSmalHel3(FieldValue11, Arg8) then begin
              if GetSmalHel3(FieldValue11, FieldWord9) then begin
              end;
              SetApCom(FieldWord9);
              goto Branch3;
            end;
            if FieldValue12<>0 then begin
              UpdateSmalHel3(FieldValue13, FieldWord9);
              if not GetSmalHel3(FieldValue13, Arg8) then begin
                if GetSmalHel3(FieldValue13, FieldWord9) then begin
                end;
                FieldWord9 := Num;
                AllocateApCom;
                goto Branch2;
              end;
            end;
          end;
          if Arg6<>0 then begin
            UpdateSmalHel3(FieldValue14, FieldWord10);
            if not GetSmalHel3(FieldValue14, Arg6) then begin
              if GetSmalHel3(FieldValue14, FieldWord10) then begin
              end;
              SetApCom2(FieldWord10);
              goto Branch;
            end;
          end;
          if Arg8<>0 then begin
            SetApCom(Arg8);
            if FieldValue12<>0 then begin
              AllocateApCom;
            end;
          end;
          if Arg6<>0 then begin
            SetApCom2(Arg6);
          end;
          ComArea5(Arg7, 0);
          exit;
Branch:
          if (Arg8<>0) and (FieldValue12<>0) then begin
            UpdateSmalHel3(FieldValue13, Arg8);
            if GetSmalHel3(FieldValue13, FieldWord9) then begin
            end;
            AllocateApCom;
          end;
Branch2:
          if Arg8<>0 then begin
            UpdateSmalHel3(FieldValue11, Arg8);
            if GetSmalHel3(FieldValue11, FieldWord9) then begin
            end;
            SetApCom(FieldWord9);
          end;
Branch3:
          ComArea5(Arg7, 0);
          CompArea6(Arg7, 10008);
        end;
      end;
    end;
  end;
end;


{ Call CompArea4 and NewTimer. }
procedure ApComStartTimer(Arg10: longint; var Arg8; Arg6: word);
var
  Temp: TByteArray8;  { argument to NewTimer }
  Temp2: TByteArray8 absolute Temp;

begin
  PortResult := 0;
  byte(Arg8) := 255;
  if CompArea5(Arg10)<>0 then begin
    CompArea4(Arg10, byte(Arg8));
  end else begin
    NewTimer(Temp, Arg6);                                             { Start the timeout. }
    repeat
    until (CompArea5(Arg10)<>0) or ApComCheckTimer(Arg10, Temp2);
    if (PortResult=2923) or (PortResult=2926) then begin
      CompArea6View9(Arg10, PortResult+10000);
    end else begin
      CompArea4(Arg10, byte(Arg8));
    end;
  end;
end;


{ Update PortResult, Idx and call CompArea6. }
procedure PutString(Arg7: pointer; Arg6: string);
var
  Idx: integer;
  ArgView: byte absolute Arg6;
  ArgView2: TByteArray256 absolute Arg6;

begin
  PortResult := 0;
  { Test the selected bits. }
  if not FlagIsSet(PFields3(Arg7)^.f, 4) and (ArgView>OutBuffFree(longint(Arg7))) then begin
    CompArea6(Arg7, 12921);
  end else begin
    for Idx := 1 to ArgView do begin
      FaxCArea30(Arg7, ArgView2[Idx]);
      if PortResult<>0 then begin
        exit;
      end;
    end;
  end;
end;


{ Update PortResult, Temp3 and call CompArea6. }
procedure ApComUpdateApCom11(Arg9: pointer; var Arg10; Arg7: word; var Arg6);
var
  Num: word;
  Temp3: word;  { temp3 }
  Temp4: TByteArray10;  { argument to NewTimerSecs }
  Temp5: TByteArray8 absolute Temp4;

begin
  PortResult := 0;
  word(Arg6) := 0;
  if Arg7=0 then begin
    CompArea6(Arg9, 18904);
  end else if not FlagIsSet(PFields3(Arg9)^.f, 4) and (OutBuffFree(longint(Arg9))<Arg7) then begin
    CompArea6(Arg9, 12921);
  end else if PFields2(Arg9)^.f=5 then begin
    NewTimerSecs(Temp4, 15);
    Num := 0;
    Temp3 := Arg7;
    repeat
      ApDigi14UpdateApDigi1457(Arg9, TByteArray2(Arg10)[Num], Temp3, word(Arg6));
      inc(Num, word(Arg6));
      dec(Temp3, word(Arg6));
    until (Num>=Arg7) or TimerExpired(Temp5);                         { Test for timeout. }
    word(Arg6) := Arg7;
  end else begin
    Num := 0;
    repeat
      FaxCArea30(Arg9, TByteArray2(Arg10)[Num]);
      if PortResult=0 then begin
        inc(Num);
      end;
    until (PortResult<>0) or (Num=Arg7);
    word(Arg6) := Num;
  end;
end;


{ Update PortResult, Temp3, Temp6 and call CompArea6. }
procedure ApComUpdateApCom12(Arg9: pointer; var Arg10; Arg7: word; var Arg6);
var
  Num: word;
  Temp3: word;  { temp3 }
  Num2: word;
  Temp: word;  { PFields4 result }
  Temp6: word;  { temp6 }
  Num3: word;
  Temp7: TByteArray8;  { argument to NewTimerSecs }
  Temp8: TByteArray8 absolute Temp7;

begin
  PortResult := 0;
  word(Arg6) := 0;
  if Arg7=0 then begin
    CompArea6(Arg9, 18904);
  end else if EngArea3<>0 then begin
    NewTimerSecs(Temp7, 15);
    Temp3 := 0;
    Temp6 := Arg7;
    repeat
      Temp := PFields4(Arg9)^.f;
      IntOff;
      asm
        les di,dword ptr Arg10
        add di,word ptr Temp3
        mov ah,$19
        mov cx,word ptr Temp6
        mov dx,word ptr Temp
        int $14
        mov word ptr Num3,ax
      end;
      IntOn;
      word(Arg6) := Num3;
      inc(Temp3, Num3);
      dec(Temp6, Num3);
    until (Temp3>=Arg7) or TimerExpired(Temp8);                       { Test for timeout. }
    word(Arg6) := Arg7;
  end else if PFields5(Arg9)^.f=0 then begin
    ApComUpdateApCom11(Arg9, byte(Arg10), Arg7, word(Arg6));
  end else begin
    Num2 := OutBuffFree(longint(Arg9));
    if not FlagIsSet(PFields3(Arg9)^.f, 4) and (Num2<Arg7) then begin
      CompArea6(Arg9, 12921);
    end else begin
      if Arg7>Num2 then begin
        Arg7 := Num2;
      end;
      with PView9(Arg9)^ do begin
        IntOff;
        if FieldWord11>=FieldWord12 then begin
          Num := FieldWord13-FieldWord11;
          if Num>=Arg7 then begin
            move(byte(Arg10), PByte(FieldPtr)^, Arg7);                { Copy the data to the destination. }
            inc(FieldWord11, Arg7);
          end else begin
            move(byte(Arg10), PByte(FieldPtr)^, Num);
            move(TByteArray2(Arg10)[Num], PByte(FieldPtr2)^, Arg7-Num);
            FieldPtr := FieldPtr2;
            inc(FieldWord11, Arg7-Num);
          end;
        end else begin
          move(byte(Arg10), PByte(FieldPtr)^, Arg7);
          inc(FieldWord11, Arg7);
        end;
        inc(FieldWord14, Arg7);
        if longint(FieldPtr)=FieldCount13 then begin
          FieldPtr := FieldPtr2;
        end;
      end;
      ComArea4(Arg9);
      IntOn;
      word(Arg6) := Arg7;
    end;
  end;
end;


{ Call ComArea8. }
procedure FlushInBuffer(Arg6: longint);

begin
  ComArea8(Arg6, 1, 0);
end;


{ Call ComArea8. }
procedure FlushOutBuffer(Arg6: longint);

begin
  ComArea8(Arg6, 0, 1);
end;


{ Return Temp. }
function InBuffUsed(Arg6: longint): word;
var
  Temp3: TByteArray2;  { argument to ComArea7 }
  Num2: TByteArray2;
  Temp: word;  { argument to ComArea7 }
  Temp6: TByteArray2;  { argument to ComArea7 }

begin
  ComArea7(Arg6, Temp3, Num2, Temp, Temp6);
  InBuffUsed := Temp;
end;


{ Return Temp6. }
function OutBuffUsed(Arg6: longint): word;
var
  Temp3: TByteArray2;  { argument to ComArea7 }
  Num2: TByteArray2;
  Temp: TByteArray2;  { argument to ComArea7 }
  Temp6: word;  { argument to ComArea7 }

begin
  ComArea7(Arg6, Temp3, Num2, Temp, Temp6);
  OutBuffUsed := Temp6;
end;


{ Return Num2. }
function OutBuffFree(Arg6: longint): word;
var
  Temp3: TByteArray2;  { argument to ComArea7 }
  Num2: word;
  Temp: TByteArray2;  { argument to ComArea7 }
  Temp6: TByteArray2;  { argument to ComArea7 }

begin
  ComArea7(Arg6, Temp3, Num2, Temp, Temp6);
  OutBuffFree := Num2;
end;


{ Call NewTimer and CompArea6. }
procedure ApComUpdateApCom13(Arg8: pointer; Arg6: word);
var
  Temp: TByteArray8;  { argument to NewTimer }
  Temp2: TByteArray8 absolute Temp;

begin
  PortResult := 0;
  NewTimer(Temp, Arg6);                                               { Start the timeout. }
  if PFields2(Arg8)^.f=5 then begin
    while (PortResult=0) and ((PFields6(Arg8)^.f<>0) and not ApComCheckTimer(longint(Arg8), Temp2)) do begin
      if ApDigi14GetApDigi1412(Arg8) then begin
      end;
    end;
  end else begin
    while (PortResult=0) and ((PFields7(Arg8)^.f<>0) and not ApComCheckTimer(longint(Arg8), Temp2)) do begin
    end;
  end;
  if (PortResult mod 10000=2923) or (PortResult mod 10000=2926) then begin
    CompArea6(Arg8, PortResult mod 10000+10000);
  end;
end;


{ Call ComArea6. }
procedure SWFlowEnable(Arg7: longint; Arg8: word; Arg6: word);
var
  ArgView: longint absolute Arg6;

begin
  ComArea6(Arg7, 1, ArgView, 3);
end;


{ Call ComArea6. }
procedure SWFlowEnableOpt(Arg10: longint; Arg7: word; Arg8: word; Arg6: word);
var
  ArgView3: longint absolute Arg8;
  ArgView2: byte absolute Arg6;

begin
  ComArea6(Arg10, 1, ArgView3, ArgView2);
end;


{ Call ComArea6View. }
procedure RunApCom(Arg6: longint);

begin
  ComArea6View(Arg6, 0, 0, 0, 0);
end;


{ Return lo(UartArea50(Arg6)). }
function GetApCom(Arg6: longint): byte;

begin
  GetApCom := lo(UartArea50(Arg6));
end;


{ Call UartArea48. }
procedure HWFlowEnable(Arg10: longint; Arg7: word; Arg8: word; Arg6: word);
var
  ArgView3: longint absolute Arg8;

begin
  UartArea48(Arg10, 1, ArgView3, Arg6);
end;


{ Call UartArea48View. }
procedure RunApCom2(Arg6: longint);

begin
  UartArea48View(Arg6, 0, 0, 0, 0);
end;


{ Return lo(UartArea49(Arg6)). }
function GetApCom2(Arg6: longint): byte;

begin
  GetApCom2 := lo(UartArea49(Arg6));
end;


{ Call ExtPArea39. }
procedure SetDTR(Arg8: pointer; Arg6: byte);

begin
  with PView10(Arg8)^ do begin
    ExtPArea39(Arg8, Arg6, ord(FieldValue15 and 2=2));
  end;
end;


{ Call ExtPArea39. }
procedure SetRTS(Arg8: pointer; Arg6: boolean);
var
  ArgView: byte absolute Arg6;

begin
  with PView11(Arg8)^ do begin
    ExtPArea39(Arg8, ord(FieldValue16 and 1=1), ArgView);
  end;
end;


{ Call IntOff and PFields8 and compute the return value. }
function ApComGetApCom4(Arg8: pointer; Arg6: byte): byte;

begin
  if Arg8=nil then begin
    ApComGetApCom4 := 0;
  end else begin
    with PView12(Arg8)^ do begin
      IntOff;
      PFields8(Arg8)^.f := lo(UartArea47(Arg8));
      IntOn;
      ApComGetApCom4 := FieldValue17;
      IntOff;
      FieldValue17 := FieldValue17 and Arg6;
    end;
    IntOn;
  end;
end;


{ Return ApComGetApCom4(pointer(Arg6), 255) and 16=16. }
function CheckCTS(Arg6: longint): boolean;

begin
  CheckCTS := ApComGetApCom4(pointer(Arg6), 255) and 16=16;
end;


{ Return ApComGetApCom4(pointer(Arg6), 255) and 32=32. }
function CheckDSR(Arg6: longint): boolean;

begin
  CheckDSR := ApComGetApCom4(pointer(Arg6), 255) and 32=32;
end;


{ Return ApComGetApCom4(pointer(Arg6), 255) and PortMask=PortMask. }
function GetApCom3(Arg6: longint): boolean;

begin
  GetApCom3 := ApComGetApCom4(pointer(Arg6), 255) and PortMask=PortMask;
end;


{ Return ApComGetApCom4(pointer(Arg6), 251) and 4=4. }
function CheckDeltaRI(Arg6: longint): boolean;

begin
  CheckDeltaRI := ApComGetApCom4(pointer(Arg6), 251) and 4=4;
end;


{ Set the result to PWord(Arg6)^. }
function GetBaseAddr(Arg6: pointer): word;

begin
  GetBaseAddr := PWord(Arg6)^;
end;


{ Update FieldCount14, FieldPtr3. }
procedure SetApCom3(Arg7: pointer; Arg6: pointer);
var
  ArgView: longint absolute Arg6;

begin
  with PView13(Arg7)^ do begin
    FieldCount14 := ArgView;
    FieldPtr3 := Arg7;
  end;
end;


{ Call PFields9. }
procedure SetApCom6(Arg7: pointer; Arg6: pointer);
var
  ArgView: longint absolute Arg6;

begin
  PFields9(Arg7)^.f := ArgView;
end;


{ Set the result to boolean(PFields10(Arg6)^.f). }
function ProtocolInProgress(Arg6: pointer): boolean;

begin
  ProtocolInProgress := boolean(PFields10(Arg6)^.f);
end;


{ Leave state unchanged; this entry has an empty body. }
procedure ApComUpdateApCom14(Arg7: word; Arg8: word; Arg6: word);

begin
end;


{ Update ComArea2. }
procedure ApComUpdateApCom15;

begin
  ComArea2 := longint(@ApComUpdateApCom14);
end;

end.
