{ Xmodem block transfers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApXmodem;
interface
uses Imports;
procedure RunApXmodem(var Arg9; Arg7: longint; Arg6: boolean; Arg4: boolean);
procedure ApXmodemSetStatus8(var Arg8; Arg5: longint; Arg7: byte; Arg6: byte; Arg4: word);
procedure FreeApXmodem3(var Arg4);
procedure Set1KMode(Arg6: pointer; Arg4: byte);
procedure ApXmodemUpdateApXmodem21(Arg6: pointer; Arg4: byte);
function GetHandshakeChar(Arg4: pointer): byte;
procedure ApXmodemSetStatus(Arg4: pointer);
procedure ApXmodemSetStatus9(Arg4: pointer);
function ApXmodemSetStatus2(Arg4: pointer): boolean;
function ApXmodemSetStatus10(Arg4: pointer): boolean;
function ApXmodemSetStatus3(Arg4: pointer): boolean;
procedure ProcessApXmodem(Arg9: pointer; var Arg7; Arg6: word; Arg4: byte);
procedure ApXmodemSetStatus11(Arg6: pointer; Arg4: byte);
function ApXmodemSetStatus12(Arg4: pointer): boolean;
procedure SendHandshakeChar(Arg6: pointer; Arg4: byte);
function ApXmodemSetStatus13(Arg7: pointer; var Arg4): boolean;
procedure ApXmodemSetStatus4(Arg10: pointer; var Arg9; var Arg7; var Arg4);
function ApXmodemStartTimer(Arg4: pointer): boolean;
procedure ApXmodemSetStatus5(Arg4: pointer);
function ApXmodemSetStatus6(Arg4: pointer): byte;
procedure ApXmodemCheckStatus(Arg4: pointer);
procedure ApXmodemSetStatus14(Arg4: pointer);
function RunApXmodem2(Arg4: pointer): byte;
procedure ApXmodemCheckStatus2(Arg4: pointer);
implementation

{ Call ApXmodemSetStatus8. }
procedure RunApXmodem(var Arg9; Arg7: longint; Arg6: boolean; Arg4: boolean);
var
  ArgView: byte absolute Arg6;
  ArgView2: byte absolute Arg4;

begin
  ApXmodemSetStatus8(byte(Arg9), Arg7, ArgView, ArgView2, ExtPArea24);
end;


{ Update FieldValue4, FieldValue5, FieldValue6 and call ApMiscUpdateApMisc. }
procedure ApXmodemSetStatus8(var Arg8; Arg5: longint; Arg7: byte; Arg6: byte; Arg4: word);
var
  Num: longint;

begin
  ApMiscUpdateApMisc(0);
  pointer(Arg8) := nil;
  ApAbsPclSetStatus(Num, pointer(Arg5), Arg4);
  if PortStatus=0 then begin
    if not GetSmalHel3(pointer(Arg8), 41) then begin
      FreeApAbsPcl4(Num);
      CompArea6(Arg5, 8);
    end else if not GetSmalHel3(PFields(pointer(Arg8))^.f, 1029) then begin
      FreeApAbsPcl4(Num);
      UpdateSmalHel3(pointer(Arg8), 41);
    end else begin
      PLongint(pointer(Arg8))^ := Num;
      with PView2(pointer(Arg8))^ do begin
        with PView(FieldPtr)^ do begin
          FieldValue4 := Arg7;
          FieldValue5 := 91;
          FieldValue6 := DgroArea137;
          FieldValue7 := 1;
          FieldWord := DgroArea139;
          FieldWord2 := DgroArea140;
          FieldWord3 := DgroArea138;
          FieldValue8 := Arg6;
          if FieldValue8<>0 then begin
            FieldValue := 0;
            FieldValue4 := 1;
            FieldWord2 := 0;
          end;
          FieldValue2 := 3;
          FieldValue3 := 1;
        end;
        Set1KMode(pointer(Arg8), FieldValue4);
      end;
    end;
  end;
end;


{ Call FreeApAbsPcl4 and UpdateSmalHel3. }
procedure FreeApXmodem3(var Arg4);

begin
  FreeApAbsPcl4(PByte(pointer(Arg4))^);
  UpdateSmalHel3(PFields(pointer(Arg4))^.f, 1029);
  UpdateSmalHel3(pointer(Arg4), 41);
end;


{ Dispatch on FieldValue9. }
procedure Set1KMode(Arg6: pointer; Arg4: byte);
var
  Value: shortint;

begin
  with PView4(Arg6)^ do begin
    with PView3(FieldPtr2)^ do begin
      case FieldValue9 of
        0, 2, 3, 1: begin
          Value := 1;
        end;
      else
        Value := 0;
      end;
      FieldValue10 := Arg4;
      if FieldValue10<>0 then begin
        FieldWord4 := 1024;
        FieldValue11 := 2;
        if FieldValue12<>0 then begin
          FieldValue9 := CnstArea119View[Value];
        end else begin
          FieldValue9 := CnstArea120View[Value];
        end;
      end else begin
        FieldWord4 := 128;
        FieldValue11 := 1;
        FieldValue9 := CnstArea121View[Value];
      end;
    end;
  end;
end;


{ Call PFields2. }
procedure ApXmodemUpdateApXmodem21(Arg6: pointer; Arg4: byte);

begin
  PFields2(Arg6)^.f := Arg4;
end;


{ Set the result to 71 or 67. }
function GetHandshakeChar(Arg4: pointer): byte;

begin
  with PView6(Arg4)^ do begin
    with PView5(FieldPtr3)^ do begin
      if FieldValue14<>0 then begin
        GetHandshakeChar := 71;
      end else if FieldValue13=3 then begin
        GetHandshakeChar := 67;
      end else begin
        GetHandshakeChar := 21;
      end;
    end;
  end;
end;


{ Call FlushOutBuffer and FaxCArea30. }
procedure ApXmodemSetStatus(Arg4: pointer);
var
  Value2: TByteArray8;
  Temp: word;  { argument to NewTimer }
  Temp2: TByteArray1;  { argument to CompArea4 }
  Num2: word;
  Temp3: TByteArray8 absolute Value2;

begin
  with PView7(PPointer(Arg4)^)^ do begin
    Num2 := PortStatus;
    FlushOutBuffer(FieldCount);
    FaxCArea30(FieldCount, 24);
    FaxCArea30(FieldCount, 24);
    FaxCArea30(FieldCount, 24);
    NewTimer(Value2, 3);                                              { Start the timeout. }
    while (PortStatus=0) and ((OutBuffUsed(FieldCount)<>0) and not ApComCheckTimer(FieldCount, Temp3)) do begin
    end;
    Temp := FieldWord5 div FieldWord6*18;
    if Temp=0 then begin
      Temp := 9;
    end;
    NewTimer(Value2, Temp);
    repeat
      if CompArea5(FieldCount)<>0 then begin
        CompArea4(FieldCount, Temp2);
      end;
    until TimerExpired(Temp3);                                        { Test for timeout. }
  end;
  if Num2=0 then begin
    ApMiscUpdateApMisc(9902);
  end else begin
    ApMiscUpdateApMisc(Num2);
  end;
end;


{ Call ApXmodemSetStatus and CompArea6. }
procedure ApXmodemSetStatus9(Arg4: pointer);
var
  Value3: word;

begin
  Value3 := PortStatus;
  ApXmodemSetStatus(Arg4);
  CompArea6(PLongint(PPointer(Arg4)^)^, 9902);
  ShowLastStatus(Arg4);
  if Value3<>2926 then begin
    ApMiscUpdateApMisc(Value3);
  end;
end;


{ Call ApMiscUpdateApMisc and ApXmodemSetStatus9 and compute the return value. }
function ApXmodemSetStatus2(Arg4: pointer): boolean;
var
  Temp: TByteArray9;  { temp }

begin
  if PFields3(PLongint(PPointer(Arg4)^)^)^.f<>0 then begin
    ApMiscUpdateApMisc(2926);
    ApXmodemSetStatus9(Arg4);
    ApXmodemSetStatus2 := true;
  end else begin
    ApXmodemSetStatus2 := false;
  end;
end;


{ Dispatch on Value3 and call CompArea4, CompArea6. }
function ApXmodemSetStatus10(Arg4: pointer): boolean;
var
  Value3: byte;

begin
  with PView9(Arg4)^ do begin
    with PView8(FieldPtr4)^ do begin
      CompArea4(FieldCount2, Value3);
      if PortStatus<>0 then begin
        inc(FieldWord7);
        inc(FieldWord8);
      end else begin
        case Value3 of
          24: begin
            CompArea6(FieldCount2, 9901);
          end;
          21: begin
            FieldValue15 := 1;
          end;
          67: begin
            FieldValue15 := 3;
            if FieldValue16=0 then begin
              FieldValue16 := 1;
            end;
          end;
          71: begin
            FieldValue17 := 1;
            FieldValue15 := 3;
          end;
        else
          inc(FieldWord7);
          inc(FieldWord8);
          ApMiscUpdateApMisc(9914);
        end;
      end;
    end;
  end;
  ApXmodemSetStatus10 := PortStatus=0;
end;


{ Dispatch on Value3 and call ApMiscUpdateApMisc, CompArea4. }
function ApXmodemSetStatus3(Arg4: pointer): boolean;
var
  Value3: byte;

begin
  with PView11(Arg4)^ do begin
    with PView10(FieldPtr5)^ do begin
      if FieldValue18<>0 then begin
        ApMiscUpdateApMisc(0);
        inc(FieldCount3, FieldWord9);
        dec(FieldCount4, FieldWord9);
        if FieldCount4<0 then begin
          FieldCount4 := 0;
        end;
        FieldCount5 := ElapsedTime(FieldData);
        inc(FieldWord10);
        inc(FieldCount6, FieldWord9);
        if CompArea5(FieldCount7)<>0 then begin
          CompArea4(FieldCount7, Value3);
          if Value3=24 then begin
            CompArea6(FieldCount7, 9902);
          end;
        end;
        ApXmodemSetStatus3 := PortStatus=0;
      end else begin
        CompArea4(FieldCount7, Value3);
        if Value3<>24 then begin
          FieldValue19 := 0;
        end;
        if PortStatus=0 then begin
          case Value3 of
            6: begin
              dec(FieldWord13, FieldWord9);
              inc(FieldWord14, FieldWord9);
              inc(FieldCount3, FieldWord9);
              dec(FieldCount4, FieldWord9);
              if FieldCount4<0 then begin
                FieldCount4 := 0;
              end;
              FieldCount5 := ElapsedTime(FieldData);
              inc(FieldWord10);
              inc(FieldCount6, FieldWord9);
            end;
            24: begin
              inc(FieldValue19);
              if FieldValue19>=2 then begin
                CompArea6(FieldCount7, 9902);
              end;
            end;
          else
            inc(FieldWord11);
            inc(FieldWord12);
            CompArea6(FieldCount7, 19914);
          end;
        end else begin
          inc(FieldWord11);
          inc(FieldWord12);
        end;
        ApXmodemSetStatus3 := PortStatus=0;
      end;
    end;
  end;
end;


{ Update FieldWord16, FieldValue26, FieldWord15 and call ApXmodemSetStatus. }
procedure ProcessApXmodem(Arg9: pointer; var Arg7; Arg6: word; Arg4: byte);
var
  Value3: integer;
  Temp4: byte;  { argument to FaxCArea30 }
  Temp5: TByteArray2;  { temp5 }

begin
  with PView13(Arg9)^ do begin
    with PView12(FieldPtr6)^ do begin
      if FieldValue24<FieldWord15 then begin
        if (FieldValue25<>0) and (FieldWord16=1024) then begin
          FieldWord16 := 128;
          FieldValue26 := 1;
          FieldWord15 := 0;
        end else begin
          ApXmodemSetStatus(Arg9);
          CompArea6(FieldCount8, 9920);
          exit;
        end;
      end;
      FaxCArea30(FieldCount8, FieldValue26);
      Temp4 := FieldValue20;
      FaxCArea30(FieldCount8, Temp4);
      FaxCArea30(FieldCount8, not Temp4);
      FieldCount9 := 0;
      ApComUpdateApCom12(pointer(FieldCount8), TItems(Arg7)[FieldWord18], FieldWord16, Temp5);
      if FieldValue21=3 then begin
        for Value3 := 1 to FieldWord16 do begin
          FieldCount9 := UpdateCrc(TItems(Arg7)[FieldWord18+(Value3-1)], FieldWord17);
        end;
      end else begin
        for Value3 := 1 to FieldWord16 do begin
          FieldCount9 := UpdateChecksum(TItems(Arg7)[FieldWord18+(Value3-1)], FieldWord17);
        end;
      end;
      if FieldValue21=3 then begin
        FieldCount9 := UpdateCrc(0, FieldWord17);
        FieldCount9 := UpdateCrc(0, FieldWord17);
        FaxCArea30(FieldCount8, FieldValue22);
        FaxCArea30(FieldCount8, FieldValue23);
      end else begin
        FaxCArea30(FieldCount8, FieldValue23);
      end;
    end;
  end;
end;


{ Update FieldWord19, FieldValue27 and call ApMiscUpdateApMisc. }
procedure ApXmodemSetStatus11(Arg6: pointer; Arg4: byte);

begin
  ApMiscUpdateApMisc(0);
  with PView15(Arg6)^ do begin
    with PView14(FieldPtr7)^ do begin
      if Arg4<>0 then begin
        FieldWord19 := 0;
        FieldValue27 := 0;
        dec(FieldWord20);
      end;
      FaxCArea30(FieldCount10, 4);
    end;
  end;
end;


{ Dispatch on Value3 and call CompArea4, ApMiscUpdateApMisc. }
function ApXmodemSetStatus12(Arg4: pointer): boolean;
var
  Value3: byte;

begin
  with PView17(Arg4)^ do begin
    with PView16(FieldPtr8)^ do begin
      CompArea4(FieldCount11, Value3);
      if PortStatus=0 then begin
        case Value3 of
          6: begin
            ApXmodemSetStatus12 := true;
            ApMiscUpdateApMisc(9908);
          end;
          24: begin
            ApXmodemSetStatus12 := true;
            ApMiscUpdateApMisc(9902);
          end;
          21: begin
            ApXmodemSetStatus12 := false;
            inc(FieldValue28);
            if FieldValue28>=3 then begin
              inc(FieldWord21);
              inc(FieldWord22);
            end;
          end;
        else
          ApXmodemSetStatus12 := false;
          inc(FieldWord21);
          inc(FieldWord22);
        end;
      end else begin
        ApXmodemSetStatus12 := false;
        inc(FieldWord21);
        inc(FieldWord22);
      end;
    end;
  end;
end;


{ Call FaxCArea30. }
procedure SendHandshakeChar(Arg6: pointer; Arg4: byte);

begin
  with PView19(Arg6)^ do begin
    with PView18(FieldPtr9)^ do begin
      if (FieldValue29=0) or (Arg4<>6) then begin
        FaxCArea30(FieldCount12, Arg4);
      end;
    end;
  end;
end;


{ Update FieldWord23, FieldValue30, FieldValue31 and call ApMiscUpdateApMisc. }
function ApXmodemSetStatus13(Arg7: pointer; var Arg4): boolean;

begin
  ApMiscUpdateApMisc(0);
  ApXmodemSetStatus13 := false;
  with PView21(Arg7)^ do begin
    with PView20(FieldPtr10)^ do begin
      FieldWord23 := 0;
      while CompArea5(FieldCount13)<>0 do begin
        CompArea4(FieldCount13, byte(Arg4));
        if PortStatus=0 then begin
          case byte(Arg4) of
            1, 2, 4, 24: begin
              ApXmodemSetStatus13 := true;
              exit;
            end;
          else
            CompArea6(FieldCount13, 19914);
            FieldValue30 := 0;
            FieldValue31 := 0;
          end;
        end;
      end;
    end;
  end;
end;


{ Update FieldCount15, FieldWord24, FieldCount17 and call ApMiscUpdateApMisc. }
procedure ApXmodemSetStatus4(Arg10: pointer; var Arg9; var Arg7; var Arg4);
var
  Value: byte;
  Value3: byte;
  Num: TByteArray2;
  Num3: word;
  Num4: byte;
  Value2: byte;
  Temp6: TByteArray4;  { temp6 }

begin
  ApMiscUpdateApMisc(0);
  with PView22(PPointer(Arg10)^)^ do begin
    byte(Arg4) := 21;
    Value := byte(Arg9);
    Value3 := TFields4(Arg9).f;
    if not Value<>Value3 then begin
      inc(FieldWord24);
      inc(FieldWord25);
      FlushInBuffer(FieldCount14);
      ApXmodemSetStatus(Arg10);
      CompArea6(FieldCount14, 9904);
    end else begin
      FieldCount15 := 0;
      for Num3 := 3 to FieldWord26+1+1 do begin
        if FieldValue32=3 then begin
          FieldCount15 := UpdateCrc(TItems(Arg9)[Num3], FieldWord27);
        end else begin
          FieldCount15 := UpdateChecksum(TItems(Arg9)[Num3], FieldWord27);
        end;
      end;
      if FieldValue32=3 then begin
        FieldCount15 := UpdateCrc(0, FieldWord27);
        FieldCount15 := UpdateCrc(0, FieldWord27);
        Num4 := TItems(Arg9)[FieldWord26+3];
        Value2 := TItems(Arg9)[FieldWord26+4];
      end else begin
        Value2 := TItems(Arg9)[FieldWord26+3];
      end;
      if FieldValue32=3 then begin
        if (Num4<>FieldValue33) or (Value2<>FieldValue34) then begin
          inc(FieldWord24);
          inc(FieldWord25);
          FlushInBuffer(FieldCount14);
          CompArea6(FieldCount14, 19915);
          exit;
        end;
      end else if Value2<>FieldValue34 then begin
        inc(FieldWord24);
        inc(FieldWord25);
        FlushInBuffer(FieldCount14);
        CompArea6(FieldCount14, 19915);
        exit;
      end;
      if lo(FieldWord28-1)=Value then begin
        byte(Arg4) := 6;
        FieldWord24 := 0;
        CompArea6(FieldCount14, 19903);
      end else if Value<>FieldValue35 then begin
        ApXmodemSetStatus(Arg10);
        CompArea6(FieldCount14, 9904);
      end else begin
        byte(Arg4) := 6;
        ApMiscUpdateApMisc(0);
        move(TFields5(Arg9).f, byte(Arg9), FieldWord26);              { Copy the data to the destination. }
        inc(FieldWord28);
        inc(FieldCount16, FieldWord26);
        dec(FieldCount17, FieldWord26);
        if FieldCount17<0 then begin
          FieldCount17 := 0;
        end;
        FieldCount18 := ElapsedTime(FieldData2);
        FieldWord24 := 0;
        word(Arg7) := FieldWord26;
      end;
    end;
  end;
end;


{ Call NewTimer and CompArea6 and compute the return value. }
function ApXmodemStartTimer(Arg4: pointer): boolean;

begin
  with PView24(Arg4)^ do begin
    with PView23(FieldPtr11)^ do begin
      NewTimer(FieldValue36, FieldWord29);                            { Start the timeout. }
      inc(FieldWord30);
      if FieldWord30>FieldWord31 then begin
        ApXmodemStartTimer := false;
        CompArea6(FieldCount19, 2923);
      end else begin
        ApXmodemStartTimer := true;
      end;
    end;
  end;
end;


{ Update FieldValue37, FieldWord32, FieldValue38 and call PFields6. }
procedure ApXmodemSetStatus5(Arg4: pointer);

begin
  with PView26(Arg4)^ do begin
    with PView25(FieldPtr13)^ do begin
      FieldValue37 := 1;
      FieldWord32 := 0;
      PFields6(FieldPtr12)^.f := 1;
      ResetStatus(Arg4);
      FieldValue38 := 1;
      ShowFirstStatus(Arg4);
      if FieldData3(Arg4, FieldValue39)=0 then begin
        ShowLastStatus(Arg4);
        PFields6(FieldPtr12)^.f := 0;
      end else begin
        FieldValue40 := 1;
        FieldValue41 := 0;
        ApMiscUpdateApMisc(0);
      end;
    end;
  end;
end;


{ Dispatch on FieldValue45 and call NewTimer, ApAbsPclSetStatus5. }
function ApXmodemSetStatus6(Arg4: pointer): byte;
label Branch;
var
  Temp4: TByteArray1;  { temp4 }

begin
  with PView28(Arg4)^ do begin
    with PView27(FieldPtr15)^ do begin
      if ApXmodemSetStatus2(Arg4) then begin
        FieldValue45 := 11;
      end else if TimerExpired(FieldData4) or (FieldValue42<>0) then begin
        FieldValue42 := 0;
        NewTimer(FieldValue43, FieldWord33);                          { Start the timeout. }
        ApAbsPclSetStatus5(Arg4, false, false);
      end;
      case FieldValue45 of
        0: begin
          ResetStatus(Arg4);
          FieldValue46 := 0;
          FieldData5 := UpdateApmiApmo4(FieldData5);
          FieldData6(Arg4, 4);
          FieldData7(Arg4);
          if PortStatus<>0 then begin
            FieldValue45 := 11;
            goto Branch;
          end;
          FieldWord34 := FieldValue47;
          if InBuffUsed(longint(FieldPtr14))>1 then begin
            FlushInBuffer(longint(FieldPtr14));
          end;
          FieldValue45 := 1;
          FieldWord35 := 0;
          if not ApXmodemStartTimer(Arg4) then begin
            FieldValue45 := 11;
          end;
        end;
        1: begin
          if CompArea5View5(FieldPtr14)<>0 then begin
            if ApXmodemSetStatus10(Arg4) then begin
              NewTimer(FieldValue44, 1);                              { Start the timeout. }
              NewTimer(FieldValue48, FieldWord36);
              FieldValue45 := 2;
              FieldCount20 := 0;
              if FieldValue49<>0 then begin
                FieldValue50 := 0;
              end;
            end else if PortStatus=9901 then begin
              FieldValue45 := 11;
            end else if not ApXmodemStartTimer(Arg4) then begin
              FieldValue45 := 11;
            end;
          end else if TimerExpired(FieldData10) and not ApXmodemStartTimer(Arg4) then begin
            FieldValue45 := 11;
          end;
        end;
        2: begin
          FieldWord41 := FieldWord37;
          FieldWord42 := FieldWord37;
          FieldWord43 := 1;
          FieldWord38 := 0;
          FieldValue46 := lo(FieldData8(Arg4, PByte(FieldPtr16)^, FieldWord41));
          if PortStatus=0 then begin
            FieldValue45 := 3;
            NewTimer(FieldValue48, FieldWord36);                      { Start the timeout. }
          end else begin
            FieldValue45 := 11;
          end;
        end;
        3: begin
          if FieldWord37+5<OutBuffFree(longint(FieldPtr14)) then begin
            FieldValue45 := 4;
          end else if TimerExpired(FieldData10) then begin
            CompArea6View7(FieldPtr14, 2921);
            FieldValue45 := 11;
          end;
        end;
        4: begin
          if FieldWord41<=0 then begin
            FieldValue45 := 8;
          end else if PortStatus=0 then begin
            ProcessApXmodem(Arg4, PByte(FieldPtr16)^, FieldWord37, 32);
            if PortStatus<>0 then begin
              FlushOutBuffer(longint(FieldPtr14));
              FieldValue45 := 11;
            end;
            if FieldValue49<>0 then begin
              FieldValue45 := 6;
            end else begin
              FieldValue45 := 5;
              NewTimer(FieldValue48, 1092);                           { Start the timeout. }
            end;
            FieldValue42 := 1;
          end;
        end;
        5: begin
          if (OutBuffUsed(longint(FieldPtr14))<=1) or TimerExpired(FieldData10) then begin
            NewTimer(FieldValue48, word(FieldValue51));
            FieldValue45 := 6;
          end;
        end;
        6: begin
          if (CompArea5View5(FieldPtr14)<>0) or (FieldValue49<>0) then begin
            if ApXmodemSetStatus3(Arg4) then begin
              if FieldValue46<>0 then begin
                FieldValue45 := 7;
                { Start the timeout. }
                NewTimer(FieldValue48, Secs2Tics(PFields7(FieldPtr14)^.f div FieldWord39)*2);
              end else begin
                FieldValue45 := 2;
              end;
            end else if PortStatus=9902 then begin
              FlushOutBuffer(longint(FieldPtr14));
              FieldValue45 := 11;
            end else if FieldValue52>0 then begin
              FieldValue45 := 6;
            end else begin
              FieldValue45 := 3;
              ApMiscUpdateApMisc(0);
            end;
          end else if TimerExpired(FieldData10) then begin
            FieldValue45 := 4;
            inc(FieldWord38);
            inc(FieldWord40);
          end;
        end;
        7: begin
          { Test for timeout. }
          if (OutBuffUsed(longint(FieldPtr14))<=1) or TimerExpired(FieldData10) then begin
            FieldValue45 := 8;
          end;
        end;
        8: begin
          ApXmodemSetStatus11(Arg4, 1);
          if FieldValue49<>0 then begin
            NewTimer(FieldValue48, FieldValue51+FieldWord44);
          end else begin
            NewTimer(FieldValue48, word(FieldValue51));
          end;
          FieldValue45 := 10;
        end;
        9: begin
          ApXmodemSetStatus11(Arg4, 0);
          NewTimer(FieldValue48, word(FieldValue51));                 { Start the timeout. }
          if FieldValue50>=FieldWord38 then begin
            FieldValue45 := 10;
          end else begin
            FieldValue45 := 11;
            CompArea6View7(FieldPtr14, 9920);
          end;
        end;
        10: begin
          if CompArea5View5(FieldPtr14)<>0 then begin
            if ApXmodemSetStatus12(Arg4) then begin
              FieldValue45 := 11;
            end else begin
              FieldValue45 := 9;
            end;
          end else if TimerExpired(FieldData10) then begin
            FieldValue45 := 9;
          end;
        end;
        11: begin
          if PortStatus=9902 then begin
            FlushInBuffer(longint(FieldPtr14));
          end;
          FieldData9(Arg4);
          if PortStatus=9908 then begin
            ApMiscUpdateApMisc(0);
            FieldData6(Arg4, 5);
          end else begin
            FieldData6(Arg4, 6);
          end;
          ShowLastStatus(Arg4);
          FieldValue45 := 12;
          PFields6(FieldPtr14)^.f := 0;
        end;
      end;
    end;
Branch:
    case FieldValue45 of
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


{ Call ApXmodemSetStatus5 and FieldData11. }
procedure ApXmodemCheckStatus(Arg4: pointer);
var
  Value: byte;

begin
  with PView30(Arg4)^ do begin
    with PView29(FieldPtr17)^ do begin
      ApXmodemSetStatus5(Arg4);
      if PortStatus<>0 then begin
        exit;
      end;
      FieldValue53 := 0;
      repeat
        Value := ApXmodemSetStatus6(Arg4);
        if Value=1 then begin
          FieldData11(Arg4);
        end;
      until Value=2;
    end;
  end;
end;


{ Update FieldValue54, FieldValue56, FieldValue55 and call PFields6. }
procedure ApXmodemSetStatus14(Arg4: pointer);

begin
  with PView32(Arg4)^ do begin
    with PView31(FieldPtr19)^ do begin
      PFields6(FieldPtr18)^.f := 1;
      FieldValue54 := 0;
      FieldValue56 := 13;
      FieldValue55 := 1;
    end;
  end;
  ApMiscUpdateApMisc(0);
  ResetStatus(Arg4);
end;


{ Dispatch on FieldValue66 and call ApMiscUpdateApMisc, ShowFirstStatus. }
function RunApXmodem2(Arg4: pointer): byte;
label Branch2;
var
  Value3: byte;
  Num: word;
  Temp5: byte;  { temp5 }
  Num4: word;

  { Update FieldValue57 and call ShowLastStatus. }
  procedure SetApXmodem6(Arg11: byte);

  begin
    with PView34(Arg4)^ do begin
      with PView33(FieldPtr21)^ do begin
        ShowLastStatus(Arg4);
        FieldValue57 := 20;
        PFields6(FieldPtr20)^.f := 0;
      end;
    end;
  end;


  { Dispatch on FieldValue66 and call CompArea6, ApMiscUpdateApMisc. }
  function ApXmodemSetStatus7: boolean;

  begin
    with PView36(Arg4)^ do begin
      with PView35(FieldPtr22)^ do begin
        inc(FieldWord45);
        inc(FieldWord46);
        if FieldValue58<FieldWord45 then begin
          ApXmodemSetStatus7 := true;
          CompArea6(PLongint(PPointer(Arg4)^)^, 2923);
        end else begin
          ApXmodemSetStatus7 := false;
        end;
      end;
    end;
  end;


begin
  with PView38(Arg4)^ do begin
    with PView37(FieldPtr23)^ do begin
      if ApXmodemSetStatus2(Arg4) then begin
        FieldValue66 := 19;
      end;
      case FieldValue66 of
        13: begin
          ApMiscUpdateApMisc(9909);
          ShowFirstStatus(Arg4);
          if FieldValue59=0 then begin
            CompArea6(FieldCount21, 9917);
            SetApXmodem6(1);
            goto Branch2;
          end else begin
            if (length(ApmiApmoGetApmiApmo8(FieldData12))=0) and (FieldValue60<>0) then begin
              FieldData12 := ApmiApmoGetApmiApmo9(FieldText)+FieldData12;
            end;
            FieldData12 := UpdateApmiApmo4(FieldData12);
          end;
          FieldData13(Arg4, 0);
          if FieldData14(Arg4)=0 then begin
            ApXmodemSetStatus(Arg4);
            CompArea6(FieldCount21, 19919);
            FieldValue66 := 18;
            goto Branch2;
          end;
          FieldData15(Arg4);
          if PortStatus<>0 then begin
            ApXmodemSetStatus(Arg4);
            FieldValue66 := 19;
            goto Branch2;
          end;
          FieldValue67 := GetHandshakeChar(Arg4);
          FieldCount22 := 0;
          FieldValue66 := 14;
          SendHandshakeChar(Arg4, FieldValue67);
          FieldWord47 := 1;
          FieldValue68 := 0;
          FieldValue69 := 0;
          NewTimer(FieldValue70, FieldWord48);                        { Start the timeout. }
          FieldValue71 := 1;
          if FieldValue61=3 then begin
            FieldWord52 := 4;
          end else begin
            FieldWord52 := 3;
          end;
        end;
        14: begin
          if CompArea5(FieldCount21)<>0 then begin
            FieldValue66 := 15;
          end else if TimerExpired(FieldData19) then begin
            if ApXmodemSetStatus7 then begin
              FieldValue66 := 19;
            end else begin
              if (FieldValue67=67) and (FieldWord49>3) then begin
                FieldValue67 := 21;
                FieldWord49 := 0;
                dec(FieldWord52);
                FieldValue61 := 1;
              end;
              FaxCArea30(FieldCount21, FieldValue67);
              NewTimer(FieldValue70, FieldWord48);                    { Start the timeout. }
            end;
          end;
        end;
        15: begin
          if CompArea5(FieldCount21)<>0 then begin
            if FieldValue71<>0 then begin
              NewTimer(FieldValue62, 0);
              FieldValue71 := 0;
              if FieldValue72<>0 then begin
                FieldValue73 := 0;
              end;
            end;
            if ApXmodemSetStatus13(Arg4, Value3) then begin
              case Value3 of
                1, 2: begin
                  if Value3=1 then begin
                    FieldWord50 := 128;
                  end else begin
                    FieldWord50 := 1024;
                  end;
                  FieldValue66 := 16;
                  NewTimer(FieldValue70, word(FieldValue74));         { Start the timeout. }
                  FieldWord53 := 0;
                end;
                24: begin
                  FieldValue68 := 0;
                  inc(FieldValue69);
                  if FieldValue69>2 then begin
                    ApXmodemSetStatus(Arg4);
                    FieldValue66 := 19;
                  end;
                end;
                4: begin
                  FieldValue69 := 0;
                  inc(FieldValue68);
                  if FieldValue68>FieldValue63 then begin
                    FaxCArea30(FieldCount21, 6);
                    FieldValue66 := 19;
                    ApMiscUpdateApMisc(9908);
                  end else begin
                    FaxCArea30(FieldCount21, 21);
                    FieldValue66 := 15;
                    NewTimer(FieldValue70, word(FieldValue74));       { Start the timeout. }
                  end;
                end;
              end;
            end else if not ApXmodemSetStatus7 then begin
              FlushInBuffer(FieldCount21);
              FaxCArea30(FieldCount21, 21);
            end else begin
              FieldValue66 := 19;
            end;
          end else if TimerExpired(FieldData19) then begin
            if FieldValue68<>0 then begin
              FaxCArea30(FieldCount21, 6);
              FieldValue66 := 19;
              ApMiscUpdateApMisc(9908);
            end else if ApXmodemSetStatus7 or (FieldValue69<>0) then begin
              FieldValue66 := 19;
            end else begin
              FieldValue66 := 14;
              SendHandshakeChar(Arg4, FieldValue67);
              NewTimer(FieldValue70, word(FieldValue74));             { Start the timeout. }
            end;
          end;
        end;
        16: begin
          while (CompArea5(FieldCount21)<>0) and (FieldWord50+FieldWord52>FieldWord53) do begin
            CompArea4(FieldCount21, Value3);
            inc(FieldWord53);
            PItems(FieldPtr24)^[FieldWord53] := Value3;
            NewTimer(FieldValue70, word(FieldValue74));
          end;
          if FieldWord50+FieldWord52<=FieldWord53 then begin
            FieldValue66 := 17;
          end else if TimerExpired(FieldData19) then begin
            CompArea6(FieldCount21, 12923);
            FaxCArea30(FieldCount21, 21);
            FieldValue66 := 15;
            NewTimer(FieldValue70, word(FieldValue74));               { Start the timeout. }
          end;
        end;
        17: begin
          ApXmodemSetStatus4(Arg4, PByte(FieldPtr24)^, Num, FieldValue67);
          Num4 := PortStatus;
          SendHandshakeChar(Arg4, FieldValue67);
          if Num4=0 then begin
            Temp5 := lo(FieldData16(Arg4, PByte(FieldPtr24)^, Num));
            if PortStatus=0 then begin
              inc(FieldCount22, Num);
            end else begin
              ApXmodemSetStatus(Arg4);
              FieldValue66 := 19;
              goto Branch2;
            end;
            FieldValue66 := 15;
            NewTimer(FieldValue70, word(FieldValue74));               { Start the timeout. }
            FieldValue64 := 1;
          end else begin
            ApMiscUpdateApMisc(Num4);
            if (PortStatus=9904) or (FieldValue72<>0) then begin
              if FieldValue72<>0 then begin
                ApXmodemSetStatus(Arg4);
              end;
              FlushOutBuffer(FieldCount21);
              FieldValue66 := 19;
              goto Branch2;
            end else begin
              FieldValue66 := 14;
              FieldValue64 := 1;
              NewTimer(FieldValue70, FieldWord48);                    { Start the timeout. }
              goto Branch2;
            end;
          end;
        end;
        18: begin
          FieldData17(Arg4);
          FieldData13(Arg4, 3);
          SetApXmodem6(1);
          goto Branch2;
        end;
        19: begin
          FieldData17(Arg4);
          if PortStatus=9908 then begin
            ApMiscUpdateApMisc(0);
            FieldData13(Arg4, 1);
          end else begin
            FieldData13(Arg4, 2);
          end;
          SetApXmodem6(1);
          goto Branch2;
        end;
      end;
      { Test for timeout. }
      if TimerExpired(FieldData18) or (FieldValue64<>0) then begin
        FieldValue64 := 0;
        NewTimer(FieldValue65, FieldWord51);
        ApAbsPclSetStatus5(Arg4, false, false);
      end;
    end;
Branch2:
    case FieldValue66 of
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


{ Call ApXmodemSetStatus14 and FieldData20. }
procedure ApXmodemCheckStatus2(Arg4: pointer);
var
  Value: byte;
  Temp5: TByteArray4;  { temp5 }

begin
  with PView39(PPointer(Arg4)^)^ do begin
    ApXmodemSetStatus14(Arg4);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      Value := RunApXmodem2(Arg4);
      if Value=1 then begin
        FieldData20(Arg4);
      end;
    until Value=2;
  end;
end;

end.
