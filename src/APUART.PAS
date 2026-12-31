{ Interrupt-driven serial communications. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApUart;
interface
uses Imports;
procedure AllocateApUart(var Arg6; Arg3: shortint; Arg5: longint);
procedure uInitPort(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg4: longint; Arg5:
    word);
procedure ApUartSetVector(Arg5: pointer);
procedure SetApUart6(Arg6: shortint; Arg3: word; Arg4: char; Arg5: byte);
procedure uSetLine(Arg10: pointer; Arg6: pointer; Arg3: shortint; Arg4: shortint; Arg5: shortint);
procedure uGetLine(Arg7: pointer; var Arg12; var Arg10; var Arg6; var Arg4; Arg5: byte);
procedure uSetModem(Arg3: pointer; Arg4: boolean; Arg5: boolean);
procedure uGetModem(Arg11: pointer; var Arg3; var Arg5);
procedure SetApUart2(Arg3: pointer; Arg5: pointer);
procedure uPeekChar(Arg6: pointer; Arg4: pointer; Arg5: word);
procedure uPutChar(Arg4: pointer; Arg5: byte);
procedure uStartTransmitter(Arg5: pointer);
function uCharReady(Arg5: pointer): boolean;
function uTransReady(Arg5: pointer): boolean;
procedure uSendBreak(Arg5: pointer);
procedure uActivatePort(Arg4: pointer; Arg5: byte);
procedure ApUartSetVector2(Arg4: pointer; Arg5: byte);
procedure uSavePort(Arg3: pointer; Arg5: pointer);
procedure uRestorePort(Arg3: pointer; Arg5: pointer);
procedure SetApUart3(Arg4: pointer; Arg5: word);
function uUpdateLineStatus(Arg5: pointer): byte;
function uUpdateModemStatus(Arg5: pointer): byte;
procedure SetApUart4(Arg11: pointer; Arg6: byte; Arg3: word; Arg4: word; Arg5: word);
function uHWFlowGet(Arg5: pointer): byte;
procedure uSWFlowSet(Arg11: pointer; Arg6: byte; Arg3: word; Arg4: word; Arg5: word);
function uSWFlowGet(Arg5: pointer): byte;
procedure uSWFlowCtl(Arg6: pointer; Arg3: byte; Arg4: byte; Arg5: byte);
procedure uBufferStatus(Arg8: pointer; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg5: pointer);
procedure uBufferFlush(Arg3: pointer; Arg4: byte; Arg5: byte);
function UartTest1(Arg5: word): boolean;
function UartTest2(Arg5: word): boolean;
function ClassifyUart(Arg4: word; Arg5: byte): shortint;
procedure SetFifoBuffering(Arg3: word; Arg4: boolean; Arg5: byte);
function FifoStatus(Arg5: word): boolean;
procedure SaveUartState(Arg3: word; var Arg5);
procedure RestoreUartState(Arg3: word; Arg5: TByteArray12);
procedure ApUartUpdateApUart16;
procedure ActivateApUart;
procedure ApUartUpdateApUart17;
implementation
{ Leave state unchanged; this entry has an empty body. }
procedure ProcessApUart(Arg5: longint; Arg13: byte); near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure RunApUart(Arg13: longint); near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure ApUartUpdateApUart18; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure ApUartUpdateApUart19; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure ApUartUpdateApUart20; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure ApUartUpdateApUart21; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure UartIntOne; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure UartIntTwo; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure UartIntThree; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure UartIntFour; near;
begin end;

{ Update PortResult, FieldCount, CnstArea42View and call SaveUartState. }
procedure AllocateApUart(var Arg6; Arg3: shortint; Arg5: longint);
label Branch;
var
  Temp: byte;  { temp }
  Value: byte;
  Value2: byte;
  Value3: byte;
  Value4: TByteArray1;
  Num: TByteArray1;
  ArgView: TFields absolute Arg5;
  ArgView2: word absolute Arg5;

begin
  PortResult := 0;
  pointer(Arg6) := nil;
  if not CheckRange(ArgView.f, 10, 65521) or not CheckRange(ArgView2, 10, 65521) then begin
    PortResult := 8901;
  end else if not GetSmalHel3(pointer(Arg6), 166) then begin
    PortResult := 8;
  end else begin
    with PView(pointer(Arg6))^ do begin
      FieldCount := 0;
      if not GetSmalHel3(FieldCount2, ArgView.f) or not GetSmalHel3(FieldCount, ArgView2) then begin
        PortResult := 8;
      end else begin
        if (Arg3=2) or (Arg3=3) then begin
          if (UartDefaults=0) or (UartDefaults=2) and IsPS2 then begin
            CnstArea42View[Arg3] := CnstArea149View[Arg3];
            CnstArea43View[Arg3] := PbSeArea2View[Arg3];
            CnstArea44View[Arg3] := PbSeArea3View[Arg3];
          end else if (UartDefaults=1) or (UartDefaults=2) and not IsPS2 then begin
            CnstArea42View[Arg3] := PbSeArea3View2[Arg3];
            CnstArea43View[Arg3] := CnstArea150View[Arg3];
            CnstArea44View[Arg3] := CnstArea151View[Arg3];
          end;
        end;
        FieldWord := CnstArea42View[Arg3];
        FieldValue := CnstArea44View[Arg3];
        FieldData := Arg3;
        if not UartTest1(FieldWord) or not UartTest2(FieldWord) then begin
          PortResult := 8906;
        end else begin
          SaveUartState(FieldWord, FieldValue2);
          Temp := 0;
          Value2 := 1;
          while (Temp=0) and (Value2<=36) do begin
            if TimeArea3View[Value2]=nil then begin
              Value := 0;
              Value3 := 1;
              while (Value=0) and (Value3<=8) do begin
                if CnstArea152View[Value3]=0 then begin
                  Value := 1;
                  CnstArea152View[Value3] := 1;
                  FieldValue3 := Value3;
                end else begin
                  inc(Value3);
                end;
              end;
              if Value=0 then begin
                PortResult := 2900;
                goto Branch;
              end;
              FieldValue4 := Value2;
              TimeArea3View[Value2] := pointer(Arg6);
              Temp := 1;
            end else begin
              inc(Value2);
            end;
          end;
          if Temp=0 then begin
            PortResult := 2900;
          end else begin
            FieldValue5 := 0;
            FieldValue6 := 0;
            FieldValue7 := 0;
            FieldValue8 := DgroArea332;
            FieldValue9 := DgroArea333;
            FieldValue10 := 0;
            FieldValue11 := 0;
            FieldValue12 := 0;
            FieldValue13 := 0;
            FieldValue14 := 1;
            FieldWord2 := ArgView.f;
            FieldWord3 := ArgView2;
            FieldWord4 := 0;
            FieldCount3 := FieldCount2;
            FieldCount4 := FieldCount2;
            FieldCount5 := FieldCount2;
            inc(FieldWord5, FieldWord2);
            FieldWord6 := 0;
            FieldCount6 := FieldCount;
            FieldCount7 := FieldCount;
            FieldCount8 := FieldCount;
            inc(FieldWord7, FieldWord3);
            FieldValue15 := 0;
            FieldCount9 := 0;
            FieldCount10 := 0;
            FieldCount11 := 0;
            FieldWord8 := EngArea48;
            FieldValue16 := 0;
            FieldValue17 := 1;
            FieldValue18 := 1;
            FieldValue19 := 0;
            FieldWord9 := 0;
            FieldCount12 := longint(@ApUartSetVector);
            FieldCount13 := longint(@ApPortUpdateApPort48);
            FieldCount14 := 0;
            FieldCount15 := longint(@ApPortGetApPort7);
            FieldValue20 := 0;
            FieldValue21 := 0;
            FieldValue22 := 0;
            if ClassifyUart(FieldWord, 0)=1 then begin
              FieldValue23 := 1;
            end else begin
              FieldValue23 := 0;
            end;
            uGetLine(pointer(Arg6), FieldValue24, FieldValue25, FieldValue26, FieldValue27, 1);
            FieldValue28 := 0;
            uGetModem(pointer(Arg6), Value4, Num);
            FieldCh := CnstArea43View[FieldData];
            ApUartSetVector2(pointer(Arg6), 0);
            uActivatePort(pointer(Arg6), 1);
            exit;
          end;
        end;
      end;
Branch:
      UpdateSmalHel3(FieldCount2, ArgView.f);
      UpdateSmalHel3(FieldCount, ArgView2);
    end;
    UpdateSmalHel3(pointer(Arg6), 166);
  end;
end;


{ Update TimeArea3View, CnstArea152View, Temp and call AllocateApUart. }
procedure uInitPort(Arg7: pointer; Arg8: byte; Arg9: longint; Arg10: byte; Arg11: byte; Arg6: byte; Arg4: longint; Arg5:
    word);
var
  Temp: byte;  { temp }
  ArgView3: TFields absolute Arg4;
  ArgView4: word absolute Arg4;

begin
  AllocateApUart(PPointer(Arg7)^, Arg8, Arg4);
  if PortResult=0 then begin
    with PView2(PPointer(Arg7)^)^ do begin
      uSetLine(PPointer(Arg7)^, pointer(Arg9), Arg10, Arg11, Arg6);
      if PortResult<>0 then begin
        ApUartSetVector2(PPointer(Arg7)^, 1);
        TimeArea3View[FieldValue29] := nil;
        CnstArea152View[FieldValue30] := 0;
        UpdateSmalHel3(FieldValue31, ArgView3.f);
        UpdateSmalHel3(FieldValue32, ArgView4);
        UpdateSmalHel3(PPointer(Arg7)^, 166);
      end else begin
        Temp := byte(FlagIsSet(FieldWord10, 4096));                   { Test the selected bits. }
        if Temp<>0 then begin
          FieldWord10 := Arg5 or 4096;
        end else begin
          FieldWord10 := Arg5;
        end;
        Temp := byte(FlagIsSet(FieldWord10, 64));
        if Temp<>0 then begin
          FieldValue33 := FieldValue33 or 3;
        end;
        uSetModem(PPointer(Arg7)^, boolean(Temp), boolean(Temp));
      end;
    end;
  end;
end;


{ Update PortResult, FieldValue35, port and call PPointer. }
procedure ApUartSetVector(Arg5: pointer);
var
  Temp: byte;  { temp }
  Value: TByteArray1;
  Value3: word;

begin
  PortResult := 0;
  if PPointer(Arg5)^=nil then begin
    exit;
  end;
  Value3 := PFields2(PPointer(Arg5)^)^.f;
  with PView3(PPointer(Arg5)^)^ do begin
    ApUartSetVector2(PPointer(Arg5)^, 0);
    if FlagIsSet(FieldWord11, 16) then begin                          { Test the selected bits. }
      RestoreUartState(FieldWord12, FieldData2);
    end else begin
      SetIntVec(FieldValue34, FieldCount16);
      FieldValue35 := FieldValue35 and 247;
      port[FieldWord12+4] := FieldValue35;
    end;
    if FlagIsSet(FieldWord11, 32) then begin
      port[FieldWord12+4] := 0;
    end;
    inline($EB/$00);
    Temp := port[FieldWord12+5];                                      { Access the hardware port. }
    inline($EB/$00);
    Temp := port[FieldWord12+6];
    inline($EB/$00);
    Temp := port[FieldWord12];
    inline($EB/$00);
    Temp := port[FieldWord12+1+1];
    UpdateSmalHel3(FieldValue36, FieldWord13);
    UpdateSmalHel3(FieldValue37, FieldWord14);
    if FieldValue38<>0 then begin
      UpdateSmalHel3(FieldValue39, FieldWord13);
    end;
    CnstArea152View[FieldValue40] := 0;
  end;
  UpdateSmalHel3(PPointer(Arg5)^, 166);
  PPointer(Arg5)^ := nil;
  TimeArea3View[Value3] := nil;
end;


{ Update PortResult, CnstArea42View, CnstArea43View. }
procedure SetApUart6(Arg6: shortint; Arg3: word; Arg4: char; Arg5: byte);

begin
  PortResult := 0;
  if Arg3<>0 then begin
    CnstArea42View[Arg6] := Arg3;
  end;
  if Arg4<>#0 then begin
    CnstArea43View[Arg6] := Arg4;
    if Arg5=0 then begin
      if Arg4<#8 then begin
        CnstArea44View[Arg6] := ord(Arg4)+8;
      end else begin
        CnstArea44View[Arg6] := ord(Arg4)+104;
      end;
    end;
  end;
  if Arg5<>0 then begin
    CnstArea44View[Arg6] := Arg5;
    if Arg4=#0 then begin
      if Arg5<=15 then begin
        CnstArea43View[Arg6] := char(Arg5-8);
      end else begin
        CnstArea43View[Arg6] := char(Arg5-104);
      end;
    end;
  end;
  if (Arg6=2) or (Arg6=3) then begin
    UartDefaults := 3;
  end;
end;


{ Update PortResult, port, FieldCount17 and call SetApUart3. }
procedure uSetLine(Arg10: pointer; Arg6: pointer; Arg3: shortint; Arg4: shortint; Arg5: shortint);
var
  Value: word;
  Value2: byte;
  ArgView5: longint absolute Arg6;
  Value5: byte absolute Value;
  Temp2: TFields3 absolute Value;

begin
  PortResult := 0;
  with PView4(Arg10)^ do begin
    if pointer(ArgView5)<>nil then begin
      if (ArgView5<10) or (ArgView5>115200) then begin
        SetApUart3(Arg10, 18903);
        exit;
      end;
      Value := 115200 div ArgView5;
      IntOff;
      port[FieldWord15+3] := 128;                                     { Access the hardware port. }
      inline($EB/$00);
      port[FieldWord15+0] := Value5;
      inline($EB/$00);
      port[FieldWord15+1] := Temp2.f;
      inline($EB/$00);
      port[FieldWord15+3] := FieldValue41;
      IntOn;
      FieldCount17 := ArgView5;
    end;
    FieldValue41 := 0;
    FieldValue41 := CnstArea153View[Arg3] or CnstArea154View[Arg4] or CnstArea155View[Arg5];
    port[FieldWord15+3] := FieldValue41;                              { Access the hardware port. }
    FieldData3 := Arg3;
    FieldData4 := Arg4;
    FieldData5 := Arg5;
    if pointer(ArgView5)<>nil then begin
      FieldValue42 := port[FieldWord15+5];
      inline($EB/$00);
      FieldValue43 := port[FieldWord15+6];
      inline($EB/$00);
      Value2 := port[FieldWord15];
      inline($EB/$00);
      Value2 := port[FieldWord15+1+1];                                { Access the hardware port. }
    end;
  end;
end;


{ Dispatch on Value3 and call IntOff, inline. }
procedure uGetLine(Arg7: pointer; var Arg12; var Arg10; var Arg6; var Arg4; Arg5: byte);
var
  Value: word;
  Value2: byte;
  Value3: byte;
  Value4: byte;
  Num: boolean;
  Num2: word;
  Num3: word;
  Num4: word;

begin
  PortResult := 0;
  with PView5(Arg7)^ do begin
    if Arg5=0 then begin
      longint(Arg12) := FieldCount18;
      byte(Arg10) := FieldValue44;
      byte(Arg6) := FieldValue45;
      byte(Arg4) := FieldValue46;
    end else begin
      IntOff;
      Num4 := 1;
      repeat
        Value4 := port[FieldWord16+5];                                { Access the hardware port. }
        Num := Value4 and 64=64;
        if not Num then begin
          Num4 := Num4+1+1;
          Num4 := Num4-1;
          Num := Num4>30000;
        end;
      until Num;
      Value2 := port[FieldWord16+3];
      inline($EB/$00);
      port[FieldWord16+3] := 128;                                     { Access the hardware port. }
      Num2 := port[FieldWord16+0];
      inline($EB/$00);
      Num3 := port[FieldWord16+1];
      inline($EB/$00);
      port[FieldWord16+3] := Value2;
      IntOn;
      Value := Num3 shl 8+Num2;
      if Value<>0 then begin
        longint(Arg12) := 115200 div Value;
      end else begin
        longint(Arg12) := 115200;
      end;
      byte(Arg6) := byte(Value2 and 3)+5;
      if Value2 and 4=4 then begin
        byte(Arg4) := 2;
      end else begin
        byte(Arg4) := 1;
      end;
      Value3 := Value2 shr 3 and 7;
      case Value3 of
        0, 2, 4, 6: begin
          byte(Arg10) := 0;
        end;
        1: begin
          byte(Arg10) := 1;
        end;
        3: begin
          byte(Arg10) := 2;
        end;
        5: begin
          byte(Arg10) := 3;
        end;
        7: begin
          byte(Arg10) := 4;
        end;
      end;
      FieldCount18 := longint(Arg12);
      FieldValue44 := byte(Arg10);
      FieldValue45 := byte(Arg6);
      FieldValue46 := byte(Arg4);
    end;
  end;
end;


{ Update PortResult, FieldValue47, port. }
procedure uSetModem(Arg3: pointer; Arg4: boolean; Arg5: boolean);
var
  ArgView3: byte absolute Arg4;
  ArgView2: byte absolute Arg5;

begin
  PortResult := 0;
  with PView6(Arg3)^ do begin
    FieldValue47 := 8;
    if ArgView3<>0 then begin
      FieldValue47 := FieldValue47 or 1;
    end;
    if ArgView2<>0 then begin
      FieldValue47 := FieldValue47 or 2;
    end;
    port[FieldWord17+4] := FieldValue47;                              { Access the hardware port. }
  end;
end;


{ Update PortResult, Temp, FieldValue48. }
procedure uGetModem(Arg11: pointer; var Arg3; var Arg5);
var
  Temp: byte;  { temp }

begin
  PortResult := 0;
  with PView7(Arg11)^ do begin
    Temp := port[FieldWord18+4];                                      { Access the hardware port. }
    if Temp and 1=1 then begin
      byte(Arg3) := 1;
    end else begin
      byte(Arg3) := 0;
    end;
    if Temp and 2=2 then begin
      byte(Arg5) := 1;
    end else begin
      byte(Arg5) := 0;
    end;
    FieldValue48 := Temp;
  end;
end;


{ Update PortResult, Temp, FieldPtr and call PByte. }
procedure SetApUart2(Arg3: pointer; Arg5: pointer);
var
  Temp: byte;  { temp }

begin
  PortResult := 0;
  Temp := 0;
  with PView8(Arg3)^ do begin
    if FieldWord19<=0 then begin
      PByte(Arg5)^ := 255;
      SetApUart3(Arg3, 12922);
      PortResult := 2922;
    end else begin
      PByte(Arg5)^ := PByte(FieldPtr)^;
      inc(FieldWord20);
      if longint(FieldPtr)=FieldCount19 then begin
        FieldPtr := FieldPtr2;
      end;
      dec(FieldWord19);
      Temp := FieldValue49;
      if Temp and 2=2 then begin
        PortResult := 2901;
      end else if Temp and 4=4 then begin
        PortResult := 2902;
      end else if Temp and 8=8 then begin
        PortResult := 2903;
      end else begin
        PortResult := 0;
      end;
      if PortResult<>0 then begin
        FieldValue49 := FieldValue49 and 241;
      end;
      if (PortResult=0) and (FieldWord21>0) then begin
        PortResult := 2921;
        FieldWord21 := 0;
      end;
      if PortResult<>0 then begin
        SetApUart3(Arg3, PortResult+10000);
      end;
      if (FieldValue50<>0) and ((FieldValue51<>0) and (FieldWord19<FieldWord22)) then begin
        FieldValue52 := FieldValue52 xor FieldValue50;
        port[FieldWord23+4] := FieldValue52;                          { Access the hardware port. }
        FieldValue51 := 0;
      end;
      if (FieldValue53<>0) and ((FieldValue54<>0) and (FieldWord19<FieldWord24)) then begin
        FieldValue54 := 0;
        ProcessApUart(longint(Arg3), FieldValue55);
      end;
    end;
  end;
end;


{ Call PByte and SetApUart3. }
procedure uPeekChar(Arg6: pointer; Arg4: pointer; Arg5: word);
var
  Value3: pointer;
  Num2: longint;
  Num5: word absolute Value3;
  Num6: word absolute Num2;

begin
  PortResult := 0;
  with PView9(Arg6)^ do begin
    if FieldWord25<Arg5 then begin
      PByte(Arg4)^ := 255;
      SetApUart3(Arg6, 12922);
      PortResult := 2922;
    end else if Arg5>FieldWord26 then begin
      SetApUart3(Arg6, 18904);
      exit;
    end else begin
      dec(Arg5);
      Num2 := FieldWord27;
      inc(Num2, Arg5);
      if (Num2<65521) and (FieldWord28>Num2) then begin
        Num2 := Arg5;
        Value3 := FieldPtr3;
      end else begin
        dec(Num2, FieldWord26+FieldWord29);
        Value3 := FieldPtr4;
      end;
      inc(Num5, Num6);
      PByte(Arg4)^ := PByte(Value3)^;
    end;
  end;
end;


{ Update PortResult, FieldPtr5, port and call IntOff. }
procedure uPutChar(Arg4: pointer; Arg5: byte);

begin
  PortResult := 0;
  with PView10(Arg4)^ do begin
    if FieldValue56<>0 then begin
      if FieldWord30<FieldWord31 then begin
        IntOff;
        PByte(FieldPtr5)^ := Arg5;
        inc(FieldWord30);
        inc(FieldWord32);
        if longint(FieldPtr5)=FieldCount20 then begin
          FieldPtr5 := FieldPtr6;
        end;
        uStartTransmitter(Arg4);
        IntOn;
      end else begin
        SetApUart3(Arg4, 12921);
        exit;
      end;
    end else if port[FieldWord33+5] and 32=32 then begin
      port[FieldWord33] := Arg5;                                      { Access the hardware port. }
    end else begin
      SetApUart3(Arg4, 12921);
      exit;
    end;
  end;
end;


{ Call RunApUart. }
procedure uStartTransmitter(Arg5: pointer);
var
  Value3: TByteArray4;

begin
  if PFields4(Arg5)^.f<>0 then begin
    RunApUart(longint(Arg5));
  end;
end;


{ Set the result to PFields5(Arg5)^.f>0. }
function uCharReady(Arg5: pointer): boolean;
var
  Num: TByteArray5;

begin
  uCharReady := PFields5(Arg5)^.f>0;
end;


{ Compute the result using PView11. }
function uTransReady(Arg5: pointer): boolean;

begin
  with PView11(Arg5)^ do begin
    if FieldValue57<>0 then begin
      uTransReady := FieldWord34>FieldWord35;
    end else begin
      uTransReady := port[FieldWord36+5] and 32=32;                   { Access the hardware port. }
    end;
  end;
end;


{ Update PortResult, Temp, port and call IntOff. }
procedure uSendBreak(Arg5: pointer);
var
  Temp: byte;  { temp }
  Value: byte;

begin
  with PView12(Arg5)^ do begin
    PortResult := 0;
    Temp := port[FieldWord37+3];                                      { Access the hardware port. }
    IntOff;
    repeat
      Value := port[FieldWord37+5];
    until Value and 32=32;
    port[FieldWord37] := 0;
    repeat
      Value := port[FieldWord37+5];
    until Value and 32=32;
    port[FieldWord37+3] := Temp or 64;
    inline($EB/$00);
    repeat
      Value := port[FieldWord37+5];                                   { Access the hardware port. }
    until Value and 64=64;
    port[FieldWord37+3] := Temp;
  end;
  IntOn;
end;


{ Dispatch on FieldCh2 and call IntOff, inline. }
procedure uActivatePort(Arg4: pointer; Arg5: byte);
var
  Temp: byte;  { temp }
  Value: byte;
  Value2: byte;
  Value3: TByteArray1;
  Num: word;
  Num2: word;

begin
  with PView13(Arg4)^ do begin
    IntOff;
    FieldValue58 := 13;
    port[FieldWord38+1] := 0;                                         { Access the hardware port. }
    inline($EB/$00);
    port[FieldWord38+1] := FieldValue58;
    FieldValue59 := port[FieldWord38+5];
    inline($EB/$00);
    FieldValue60 := port[FieldWord38+6];
    inline($EB/$00);
    Num2 := port[FieldWord38];
    inline($EB/$00);
    Num2 := port[FieldWord38+1+1];
    FieldCh2 := CnstArea43View[FieldData6];
    case FieldCh2 of
      #0..#7: begin
        Value2 := 1 shl ord(FieldCh2);
        Num := 33;
        FieldWord39 := FieldWord39 and 61439;
      end;
      #8..#15: begin
        Value2 := 1 shl (ord(FieldCh2)-8);
        Num := 161;
        FieldWord39 := FieldWord39 or 4096;
      end;
    end;
    if Arg5<>0 then begin
      SetIntVec(FieldValue61, UartArea17View[FieldValue62]);          { Set the interrupt vector. }
    end;
    Temp := port[Num];
    Value := not Value2;
    port[Num] := Temp and Value;
    if FieldCh2>#7 then begin
      Value := port[33];
      inline($EB/$00);
      port[33] := Value and 251;
    end;
    FieldValue63 := port[FieldWord38+4];                              { Access the hardware port. }
    FieldValue63 := FieldValue63 or 8;
    port[FieldWord38+4] := FieldValue63;
    FieldValue64 := 1;
    FieldValue65 := 0;
  end;
  IntOn;
end;


{ Dispatch on FieldValue67 and call IntOff, inline. }
procedure ApUartSetVector2(Arg4: pointer; Arg5: byte);
var
  Temp: byte;  { temp }
  Value: byte;
  Value3: word;
  Value4: byte;

begin
  with PView14(Arg4)^ do begin
    IntOff;
    FieldValue66 := FieldValue66 and 247;
    port[FieldWord40+4] := FieldValue66;                              { Access the hardware port. }
    inline($EB/$00);
    port[FieldWord40+1] := 0;
    inline($EB/$00);
    Value4 := port[FieldWord40+5];
    inline($EB/$00);
    Value4 := port[FieldWord40+6];
    inline($EB/$00);
    Value4 := port[FieldWord40];
    inline($EB/$00);
    Value4 := port[FieldWord40+1+1];                                  { Access the hardware port. }
    case FieldValue67 of
      0..7: begin
        Temp := 1 shl FieldValue67;
        Value3 := 33;
      end;
      8..15: begin
        Temp := 1 shl (FieldValue67-8);
        Value3 := 161;
      end;
    end;
    Value := port[Value3];                                            { Access the hardware port. }
    inline($EB/$00);
    port[Value3] := Value or Temp;
    if Arg5<>0 then begin
      SetIntVec(FieldValue68, FieldCount21);
    end;
  end;
  IntOn;
end;


{ Call SaveUartState. }
procedure uSavePort(Arg3: pointer; Arg5: pointer);

begin
  SaveUartState(PWord(Arg3)^, PByte(Arg5)^);
end;


{ Update FieldValue69, FieldValue70, Temp and call RestoreUartState. }
procedure uRestorePort(Arg3: pointer; Arg5: pointer);
var
  Temp: byte;  { temp }

begin
  with PView15(Arg3)^ do begin
    RestoreUartState(FieldWord41, PByteArray12(Arg5)^);
    FieldValue69 := port[FieldWord41+5];                              { Access the hardware port. }
    inline($EB/$00);
    FieldValue70 := port[FieldWord41+6];
    Temp := port[FieldWord41];
    inline($EB/$00);
    Temp := port[FieldWord41+1+1];
  end;
end;


{ Call FieldData7. }
procedure SetApUart3(Arg4: pointer; Arg5: word);

begin
  PortResult := Arg5;
  with PView16(Arg4)^ do begin
    if longint(@ApPortUpdateApPort48)<>FieldCount22 then begin
      FieldData7(FieldCount23, Arg5);
    end;
    if FieldValue71<>0 then begin
      PortResult := PortResult mod 10000;
    end;
  end;
end;


{ Update FieldValue72. }
function uUpdateLineStatus(Arg5: pointer): byte;
var
  Value: TByteArray1;

begin
  with PView17(Arg5)^ do begin
    FieldValue72 := port[FieldWord42+5];                              { Access the hardware port. }
    uUpdateLineStatus := FieldValue72;
  end;
end;


{ Set the result to PFields6(Arg5)^.f. }
function uUpdateModemStatus(Arg5: pointer): byte;

begin
  uUpdateModemStatus := PFields6(Arg5)^.f;
end;


{ Update PortResult, FieldValue73, FieldValue74 and call SetApUart3. }
procedure SetApUart4(Arg11: pointer; Arg6: byte; Arg3: word; Arg4: word; Arg5: word);

begin
  PortResult := 0;
  with PView18(Arg11)^ do begin
    if Arg6<>0 then begin
      if Arg5=0 then begin
        SetApUart3(Arg11, 18904);
        exit;
      end;
      if (Arg5 and 3<>0) and (not CheckRange(Arg3, 10, FieldWord43) or not CheckRange(Arg4, 10, Arg3)) then begin
        SetApUart3(Arg11, 18901);
        exit;
      end;
      FieldValue73 := 0;
      FieldValue74 := 0;
      if FlagIsSet(Arg5, 4) then begin                                { Test the selected bits. }
        FieldValue74 := 32;
        FieldValue73 := FieldValue73 or 32;
        if FlagIsSet(Arg5, 64) then begin
          FieldValue73 := FieldValue73 and 223;
        end;
      end;
      if FlagIsSet(Arg5, 8) then begin
        FieldValue74 := FieldValue74 or 16;
        FieldValue73 := FieldValue73 or 16;
        if FlagIsSet(Arg5, 128) then begin                            { Test the selected bits. }
          FieldValue73 := FieldValue73 and 239;
        end;
      end;
      FieldValue75 := 0;
      FieldValue76 := 0;
      if FlagIsSet(Arg5, 1) then begin
        FieldValue76 := 1;
        FieldValue75 := 1;
        if FlagIsSet(Arg5, 16) then begin
          FieldValue75 := FieldValue75 and 254;
        end;
      end;
      if FlagIsSet(Arg5, 2) then begin                                { Test the selected bits. }
        FieldValue76 := FieldValue76 or 2;
        FieldValue75 := FieldValue75 or 2;
        if FlagIsSet(Arg5, 32) then begin
          FieldValue75 := FieldValue75 and 253;
        end;
      end;
      FieldWord44 := Arg3;
      FieldWord45 := Arg4;
    end else begin
      FieldValue76 := 0;
      FieldValue74 := 0;
    end;
  end;
end;


{ Set the result to Value. }
function uHWFlowGet(Arg5: pointer): byte;
var
  Value: byte;

begin
  with PView19(Arg5)^ do begin
    if (FieldValue77=0) and (FieldValue78=0) then begin
      Value := 0;
    end else if (FieldValue79<>0) and (FieldValue80=1) then begin
      Value := 4;
    end else if FieldValue80=1 then begin
      Value := 2;
    end else if FieldValue79<>0 then begin
      Value := 3;
    end else begin
      Value := 1;
    end;
  end;
  uHWFlowGet := Value;
end;


{ Update PortResult, FieldValue81, FieldWord47 and call SetApUart3. }
procedure uSWFlowSet(Arg11: pointer; Arg6: byte; Arg3: word; Arg4: word; Arg5: word);
var
  ArgView: byte absolute Arg5;

begin
  PortResult := 0;
  with PView20(Arg11)^ do begin
    if Arg6<>0 then begin
      { Test the selected bits. }
      if FlagIsSet(Arg5, 1) and (not CheckRange(Arg3, 10, FieldWord46) or not CheckRange(Arg4, 10, Arg3)) then begin
        SetApUart3(Arg11, 18901);
        exit;
      end;
      FieldValue81 := ArgView;
      FieldWord47 := Arg3;
      FieldWord48 := Arg4;
      FieldValue82 := 0;
      FieldValue83 := 0;
    end else begin
      FieldValue81 := 0;
    end;
  end;
end;


{ Set the result to Value. }
function uSWFlowGet(Arg5: pointer): byte;
var
  Value: byte;

begin
  with PView21(Arg5)^ do begin
    if FieldValue84=0 then begin
      Value := 0;
    end else if (FieldValue85<>0) and (FieldValue86<>0) then begin
      Value := 4;
    end else if FieldValue85<>0 then begin
      Value := 3;
    end else if FieldValue86<>0 then begin
      Value := 2;
    end else begin
      Value := 1;
    end;
  end;
  uSWFlowGet := Value;
end;


{ Update FieldValue87, FieldValue88, FieldValue89 and call uStartTransmitter. }
procedure uSWFlowCtl(Arg6: pointer; Arg3: byte; Arg4: byte; Arg5: byte);

begin
  with PView22(Arg6)^ do begin
    if (Arg5<>0) and (FieldValue87<>0) then begin
      FieldValue87 := 0;
      if FieldWord49>0 then begin
        uStartTransmitter(Arg6);
      end;
    end;
    if Arg3<>Arg4 then begin
      FieldValue88 := Arg3;
      FieldValue89 := Arg4;
    end;
  end;
end;


{ Call PWord. }
procedure uBufferStatus(Arg8: pointer; Arg9: pointer; Arg11: pointer; Arg3: pointer; Arg5: pointer);

begin
  with PView23(Arg8)^ do begin
    PWord(Arg9)^ := FieldWord50-FieldWord51;
    PWord(Arg11)^ := FieldWord52-FieldWord53;
    PWord(Arg3)^ := FieldWord51;
    PWord(Arg5)^ := FieldWord53;
  end;
end;


{ Update FieldCount24, FieldWord54, FieldValue90 and call IntOff. }
procedure uBufferFlush(Arg3: pointer; Arg4: byte; Arg5: byte);

begin
  with PView24(Arg3)^ do begin
    if Arg4<>0 then begin
      IntOff;
      FieldCount24 := FieldCount25;
      FieldWord54 := 0;
      IntOn;
      if FieldValue90<>0 then begin
        FieldValue90 := 0;
        if FlagIsSet(FieldValue91, 1) then begin                      { Test the selected bits. }
          uSetModem(Arg3, FlagIsSet(FieldValue92, 1), FieldValue93 and 2=2);
        end;
        if FlagIsSet(FieldValue91, 2) then begin
          uSetModem(Arg3, FieldValue93 and 1=1, FlagIsSet(FieldValue92, 2));
        end;
      end;
      if (FieldValue94<>0) and (FieldValue95<>0) then begin
        FieldValue95 := 0;
        uPutChar(Arg3, FieldValue96);
      end;
    end;
    if Arg5<>0 then begin
      IntOff;
      FieldCount26 := FieldCount27;
      FieldWord55 := 0;
      IntOn;
    end;
  end;
end;


{ Call inline and compute the return value. }
function UartTest1(Arg5: word): boolean;
var
  Value: byte;
  Value2: byte;
  Value3: byte;

begin
  Value := port[Arg5+1] and 240;                                      { Access the hardware port. }
  inline($EB/$00);
  Value2 := port[Arg5+1+1] and 48;
  inline($EB/$00);
  Value3 := port[Arg5+4] and 224;
  if (Value=0) and ((Value2=0) and (Value3=0)) then begin
    UartTest1 := true;
  end else begin
    UartTest1 := false;
  end;
end;


{ Call inline and compute the return value. }
function UartTest2(Arg5: word): boolean;
var
  Value: byte;

begin
  Value := port[Arg5+1];                                              { Access the hardware port. }
  inline($EB/$00);
  port[Arg5+1] := 0;
  inline($EB/$00);
  if port[Arg5+1]=0 then begin
    UartTest2 := true;
  end else begin
    UartTest2 := false;
  end;
  port[Arg5+1] := Value;
end;


{ Dispatch on Value and call inline. }
function ClassifyUart(Arg4: word; Arg5: byte): shortint;
var
  Value: byte;
  Value2: byte;
  Value3: byte;
  Value4: byte;

begin
  if (Arg5<>0) and (not UartTest1(Arg4) or not UartTest2(Arg4)) then begin
    ClassifyUart := 0;
  end else begin
    Value4 := port[Arg4+7];                                           { Access the hardware port. }
    inline($EB/$00);
    port[Arg4+7] := UartArea5;
    inline($EB/$00);
    Value2 := port[Arg4+7];
    if Value2<>UartArea5 then begin
      ClassifyUart := 1;
      exit;
    end else begin
      port[Arg4+7] := Value4;
      inline($EB/$00);
    end;
    Value3 := port[Arg4+1+1];                                         { Access the hardware port. }
    port[Arg4+1+1] := UartArea3;
    inline($EB/$00);
    Value := port[Arg4+1+1];
    if Value3 and 192<>192 then begin
      port[Arg4+1+1] := UartArea2;
      inline($EB/$00);
      port[Arg4+1+1] := UartArea4;
    end;
    Value := Value shr 6;
    case Value of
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


{ Update Temp, port and call inline. }
procedure SetFifoBuffering(Arg3: word; Arg4: boolean; Arg5: byte);
var
  Temp: byte;  { temp }
  ArgView3: byte absolute Arg4;

begin
  if ArgView3<>0 then begin
    if Arg5<4 then begin
      Temp := 1;
    end else if Arg5<8 then begin
      Temp := 65;
    end else if Arg5<14 then begin
      Temp := 129;
    end else begin
      Temp := 193;
    end;
    port[Arg3+1+1] := UartArea2;                                      { Access the hardware port. }
    inline($EB/$00);
    port[Arg3+1+1] := Temp;
  end else begin
    port[Arg3+1+1] := UartArea2;
    inline($EB/$00);
    port[Arg3+1+1] := UartArea4;
  end;
end;


{ Set the result to true or false. }
function FifoStatus(Arg5: word): boolean;
var
  Value: byte;

begin
  Value := port[Arg5+1+1];                                            { Access the hardware port. }
  if Value and 192=192 then begin
    FifoStatus := true;
  end else begin
    FifoStatus := false;
  end;
end;


{ Update FieldValue97, FieldValue98, FieldValue99 and call inline. }
procedure SaveUartState(Arg3: word; var Arg5);
var
  Temp: shortint;  { temp }

begin
  with PView25(@Arg5)^ do begin
    FieldValue97 := port[Arg3+1];                                     { Access the hardware port. }
    inline($EB/$00);
    FieldValue98 := port[Arg3+4];
    inline($EB/$00);
    FieldValue99 := port[Arg3+3];
    inline($EB/$00);
    IntOff;
    port[Arg3+3] := FieldValue99 or 128;
    inline($EB/$00);
    FieldValue100 := port[Arg3+0];
    inline($EB/$00);
    FieldValue101 := port[Arg3+1];                                    { Access the hardware port. }
    inline($EB/$00);
    port[Arg3+3] := FieldValue99;
    IntOn;
    if ClassifyUart(Arg3, 0)=4 then begin
      FieldValue102 := port[Arg3+1+1];
    end;
    for Temp := 0 to 7 do begin
      if CnstArea42View[Temp]=Arg3 then begin
        GetIntVec(CnstArea44View[Temp], FieldValue103);
        exit;
      end;
    end;
  end;
end;


{ Update port, Temp3 and call inline. }
procedure RestoreUartState(Arg3: word; Arg5: TByteArray12);
var
  Temp3: shortint;  { argument to SetIntVec }
  ArgView: TFields3 absolute Arg5;
  ArgView2: TFields7 absolute Arg5;
  ArgView6: TFields8 absolute Arg5;
  ArgView7: TFields9 absolute Arg5;
  ArgView8: TFields10 absolute Arg5;
  ArgView9: TFields11 absolute Arg5;
  ArgView10: TFields12 absolute Arg5;

begin
  port[Arg3+1] := ArgView.f;                                          { Access the hardware port. }
  inline($EB/$00);
  port[Arg3+4] := ArgView2.f;
  inline($EB/$00);
  IntOff;
  port[Arg3+3] := ArgView6.f or 128;
  inline($EB/$00);
  port[Arg3+0] := ArgView7.f;
  inline($EB/$00);
  port[Arg3+1] := ArgView8.f;
  inline($EB/$00);
  port[Arg3+3] := ArgView6.f;                                         { Access the hardware port. }
  inline($EB/$00);
  IntOn;
  if ClassifyUart(Arg3, 0)=4 then begin
    if ArgView9.f and 192<>192 then begin
      SetFifoBuffering(Arg3, false, 0);
    end else begin
      SetFifoBuffering(Arg3, true, 8);
    end;
  end;
  for Temp3 := 0 to 7 do begin
    if CnstArea42View[Temp3]=Arg3 then begin
      SetIntVec(CnstArea44View[Temp3], ArgView10.f);                  { Set the interrupt vector. }
    end;
  end;
end;


{ Update ExitAddress. }
procedure ApUartUpdateApUart16;

begin
  ExitAddress := UartArea17;
end;


{ Update UartArea35, UartArea36, UartArea37. }
procedure ActivateApUart;

begin
  UartArea35 := longint(@uInitPort);
  UartArea36 := longint(@AllocateApUart);
  UartArea37 := longint(@ApUartSetVector);
  ComArea3 := longint(@uSetLine);
  UartArea38 := longint(@uGetLine);
  ExtPArea39 := longint(@uSetModem);
  UartArea39 := longint(@uGetModem);
  CompArea4 := longint(@SetApUart2);
  UartArea40 := longint(@uPeekChar);
  FaxCArea30 := longint(@uPutChar);
  ComArea4 := longint(@uStartTransmitter);
  CompArea5 := longint(@uCharReady);
  UartArea41 := longint(@uTransReady);
  UartArea42 := longint(@uSendBreak);
  ComArea5 := longint(@uActivatePort);
  UartArea43 := longint(@ApUartSetVector2);
  UartArea44 := longint(@uSavePort);
  UartArea45 := longint(@uRestorePort);
  CompArea6 := longint(@SetApUart3);
  UartArea46 := longint(@uUpdateLineStatus);
  UartArea47 := longint(@uUpdateModemStatus);
  UartArea48 := longint(@SetApUart4);
  UartArea49 := longint(@uHWFlowGet);
  ComArea6 := longint(@uSWFlowSet);
  UartArea50 := longint(@uSWFlowGet);
  UartArea51 := longint(@uSWFlowCtl);
  ComArea7 := longint(@uBufferStatus);
  ComArea8 := longint(@uBufferFlush);
  UartArea52 := longint(@SetApUart6);
end;


{ Update UartArea52, UartArea17, ExitAddress. }
procedure ApUartUpdateApUart17;

begin
  UartArea52 := longint(@SetApUart6);
  UartArea17 := ExitAddress;
  ExitAddress := longint(@ApUartUpdateApUart16);
  UartArea18 := longint(@ApUartUpdateApUart18);
  UartArea19 := longint(@ApUartUpdateApUart19);
  UartArea20 := longint(@ApUartUpdateApUart20);
  UartArea21 := longint(@ApUartUpdateApUart21);
  UartArea22 := longint(@UartIntOne);
  UartArea23 := longint(@UartIntTwo);
  UartArea24 := longint(@UartIntThree);
  UartArea25 := longint(@UartIntFour);
  for UartArea26 := 1 to 8 do begin
    CnstArea152View[UartArea26] := 0;
  end;
  UartArea53 := longint(@uPutChar);
end;

end.
