{ Protocol helper. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ProtHelp;
interface
uses Imports;
procedure UpdateProtHelp(var Arg6; Arg3: longint);
procedure ProtHelpUpdateProtHelp(var Arg8; Arg4: longint; Arg6: word; Arg5: word; Arg3: word);
procedure ProtHelpUpdateProtHelp2(var Arg3);
procedure ProtHelpUpdateProtHelp3(Arg6: pointer; Arg5: word; Arg3: word);
function GetProtHelp(Arg3: pointer): boolean;
function ProtHelpGetProtHelp(Arg6: pointer; var Arg3): boolean;
procedure ProtHelpUpdateProtHelp4(Arg9: pointer; var Arg7; var Arg6; var Arg3);
procedure ProtHelpUpdateProtHelp5(Arg3: pointer);
function ProtHelpGetProtHelp2(Arg3: pointer): byte;
procedure ProtHelpUpdateProtHelp6(Arg3: pointer);
procedure ProtHelpUpdateProtHelp7(Arg3: pointer);
function ProtHelpGetProtHelp3(Arg3: pointer): byte;
procedure ProtHelpUpdateProtHelp8(Arg3: pointer);
implementation

{ Call ProtHelpUpdateProtHelp. }
procedure UpdateProtHelp(var Arg6; Arg3: longint);

begin
  ProtHelpUpdateProtHelp(byte(Arg6), Arg3, DgroArea107, DgroArea108, ExtPArea24);
end;


{ Update FieldPtr, FieldWord, FieldWord2 and call ApMiscUpdateApMisc. }
procedure ProtHelpUpdateProtHelp(var Arg8; Arg4: longint; Arg6: word; Arg5: word; Arg3: word);
var
  Num: pointer;

begin
  ApMiscUpdateApMisc(0);
  ApAbsPclSetStatus(Num, pointer(Arg4), Arg3);
  if PortStatus=0 then begin
    if not GetSmalHel3(pointer(Arg8), 35) then begin
      FreeApAbsPcl4(Num);
      CompArea6(Arg4, 8);
    end else begin
      with PView(pointer(Arg8))^ do begin
        FieldPtr := Num;
        if not GetSmalHel3(FieldValue, 1024) then begin
          FreeApAbsPcl4(Num);
          UpdateSmalHel3(pointer(Arg8), 35);
          CompArea6(PLongint(FieldPtr)^, 8);
        end else begin
          PFields(FieldPtr)^.f := 8;
          FieldWord := Arg6;
          FieldWord2 := Arg5;
          FieldValue2 := DgroArea109;
          FieldValue3 := 0;
          FieldWord3 := DgroArea111;
          FieldWord4 := DgroArea113;
          PFields2(FieldPtr)^.f := DgroArea112;
        end;
      end;
    end;
  end;
end;


{ Call FreeApAbsPcl4 and UpdateSmalHel3. }
procedure ProtHelpUpdateProtHelp2(var Arg3);

begin
  with PView2(pointer(Arg3))^ do begin
  end;
  FreeApAbsPcl4(PByte(pointer(Arg3))^);
  UpdateSmalHel3(PFields3(pointer(Arg3))^.f, 1024);
  UpdateSmalHel3(pointer(Arg3), 35);
end;


{ Update FieldWord5, FieldWord6. }
procedure ProtHelpUpdateProtHelp3(Arg6: pointer; Arg5: word; Arg3: word);

begin
  with PView3(Arg6)^ do begin
    FieldWord5 := Arg5;
    FieldWord6 := Arg3;
  end;
end;


{ Call ApMiscUpdateApMisc and compute the return value. }
function GetProtHelp(Arg3: pointer): boolean;
var
  Temp: TByteArray9;  { temp }

begin
  if PFields4(PLongint(PPointer(Arg3)^)^)^.f<>0 then begin
    ApMiscUpdateApMisc(2926);
    GetProtHelp := true;
  end else begin
    GetProtHelp := false;
  end;
end;


{ Call FaxCArea30 and ApTimerUpdateApTimer2 and compute the return value. }
function ProtHelpGetProtHelp(Arg6: pointer; var Arg3): boolean;
var
  Value: byte;
  Value2: byte;

begin
  with PView5(Arg6)^ do begin
    with PView4(FieldPtr2)^ do begin
      ProtHelpGetProtHelp := false;
      Value2 := 0;
      repeat
        Value := TItems(Arg3)[FieldWord8];
        if (Value=26) and FlagIsSet(FieldWord7, 2048) then begin      { Test the selected bits. }
          ProtHelpGetProtHelp := true;
          exit;
        end;
        FaxCArea30(FieldCount, Value);
        inc(FieldWord8);
        inc(FieldCount2, 1);
        if FieldWord9>0 then begin
          ApTimerUpdateApTimer2(FieldWord9);
          inc(Value2);
          if Value2>FieldWord10 then begin
            exit;
          end;
        end;
        if (Value=FieldValue5) and (FieldWord11>0) then begin
          ApTimerUpdateApTimer2(FieldWord11);
          inc(Value2);
          if Value2>FieldWord10 then begin
            exit;
          end;
        end;
      until FieldWord8>FieldWord12;
    end;
  end;
  ProtHelpGetProtHelp := true;
end;


{ Update FieldValue6, FieldCount4, FieldCount5. }
procedure ProtHelpUpdateProtHelp4(Arg9: pointer; var Arg7; var Arg6; var Arg3);
var
  Value: word;

begin
  with PView7(Arg9)^ do begin
    with PView6(FieldPtr3)^ do begin
      for Value := 1 to word(Arg6) do begin
        if TItems(Arg7)[Value]=26 then begin
          word(Arg6) := Value;
          FieldValue6 := 1;
        end;
      end;
      inc(FieldCount3, word(Arg6));
      dec(FieldCount4, word(Arg6));
      if FieldCount4<0 then begin
        FieldCount4 := 0;
      end;
      FieldCount5 := ElapsedTime(FieldData);
    end;
  end;
end;


{ Update FieldValue7, FieldWord13, FieldValue10 and call PFields5. }
procedure ProtHelpUpdateProtHelp5(Arg3: pointer);

begin
  with PView9(Arg3)^ do begin
    with PView8(FieldPtr5)^ do begin
      FieldValue7 := 1;
      FieldWord13 := 0;
      PFields5(FieldPtr4)^.f := 1;
      ApMiscUpdateApMisc(0);
      ResetStatus(Arg3);
      ShowFirstStatus(Arg3);
      FieldValue10 := 0;
      FieldWord14 := 0;
      FieldValue7 := 1;
      if FieldData2(Arg3, FieldValue8)=0 then begin
        ShowLastStatus(Arg3);
        PFields5(FieldPtr4)^.f := 0;
      end else begin
        FieldValue9 := 1;
        FieldValue11 := 0;
      end;
    end;
  end;
end;


{ Dispatch on FieldValue15 and call NewTimer, ApAbsPclSetStatus5. }
function ProtHelpGetProtHelp2(Arg3: pointer): byte;
label Branch;

begin
  with PView11(Arg3)^ do begin
    with PView10(FieldPtr7)^ do begin
      if GetProtHelp(Arg3) then begin
        FieldValue15 := 5;
        FieldValue12 := 0;
      end;
      if TimerExpired(FieldData3) or (FieldValue12<>0) then begin     { Test for timeout. }
        FieldValue12 := 0;
        NewTimer(FieldValue13, FieldWord15);
        ApAbsPclSetStatus5(Arg3, false, false);
      end;
      case FieldValue15 of
        0: begin
          ResetStatus(Arg3);
          FieldValue16 := 0;
          FieldData4 := UpdateApmiApmo4(FieldData4);
          FieldData5(Arg3, 4);
          ApAbsPclAssignFile4(Arg3);
          if PortStatus<>0 then begin
            FieldValue15 := 5;
            goto Branch;
          end;
          FieldCount6 := 0;
          FieldValue15 := 1;
          NewTimer(FieldValue14, 1);                                  { Start the timeout. }
        end;
        1: begin
          FieldWord19 := FieldWord16;
          FieldValue16 := ApAbsPclReadBlock2(Arg3, PByte(FieldPtr8)^, FieldWord19);
          FieldValue15 := 2;
          NewTimer(FieldValue17, FieldWord17);
          FieldWord20 := 1;
        end;
        2: begin
          if OutBuffFree(longint(FieldPtr6))>FieldWord16 then begin
            FieldValue15 := 3;
          end else if TimerExpired(FieldData7) then begin
            CompArea6View3(FieldPtr6, 2921);
            FieldValue15 := 5;
          end;
        end;
        3: begin
          if FieldWord19<=0 then begin
            FieldValue15 := 5;
          end else if PortStatus=0 then begin
            if ProtHelpGetProtHelp(Arg3, PByte(FieldPtr8)^) then begin
              if PortStatus<>0 then begin
                FlushOutBuffer(longint(FieldPtr6));
                FieldValue15 := 5;
                goto Branch;
              end;
              inc(FieldWord18);
              inc(FieldCount6, FieldWord16);
              if FieldValue16<>0 then begin
                FieldValue15 := 4;
                NewTimer(FieldValue17, FieldWord17);                  { Start the timeout. }
              end else begin
                FieldValue15 := 1;
              end;
              FieldValue12 := 1;
              FieldCount7 := ElapsedTime(FieldData6);
            end;
          end else begin
            FieldValue15 := 5;
          end;
        end;
        4: begin
          if OutBuffUsed(longint(FieldPtr6))<=1 then begin
            FieldValue15 := 5;
            ApMiscUpdateApMisc(9908);
          end;
          if TimerExpired(FieldData7) then begin                      { Test for timeout. }
            CompArea6View3(FieldPtr6, 12923);
            FieldValue15 := 5;
          end;
        end;
        5: begin
          if PortStatus=9902 then begin
            FlushInBuffer(longint(FieldPtr6));
          end;
          ApAbsPclCloseFile(Arg3);
          if PortStatus=9908 then begin
            ApMiscUpdateApMisc(0);
            FieldData5(Arg3, 5);
          end else begin
            FieldData5(Arg3, 6);
          end;
          ShowLastStatus(Arg3);
          FieldValue15 := 6;
          PFields5(FieldPtr6)^.f := 0;
        end;
      end;
    end;
Branch:
    case FieldValue15 of
      0, 1, 3, 5: begin
        ProtHelpGetProtHelp2 := 0;
      end;
      4, 2: begin
        ProtHelpGetProtHelp2 := 1;
      end;
      6: begin
        ProtHelpGetProtHelp2 := 2;
      end;
    end;
  end;
end;


{ Call ProtHelpUpdateProtHelp5 and FieldData8. }
procedure ProtHelpUpdateProtHelp6(Arg3: pointer);
var
  Value3: byte;

begin
  with PView13(Arg3)^ do begin
    with PView12(FieldPtr9)^ do begin
      ProtHelpUpdateProtHelp5(Arg3);
      if PortStatus<>0 then begin
        exit;
      end;
      FieldValue18 := 0;
      repeat
        Value3 := ProtHelpGetProtHelp2(Arg3);
        if Value3=1 then begin
          FieldData8(Arg3);
        end;
      until Value3=2;
    end;
  end;
end;


{ Update FieldValue19, FieldValue20, FieldValue21 and call PFields5. }
procedure ProtHelpUpdateProtHelp7(Arg3: pointer);

begin
  with PView15(Arg3)^ do begin
    with PView14(FieldPtr11)^ do begin
      PFields5(FieldPtr10)^.f := 1;
      FieldValue19 := 0;
    end;
    ApMiscUpdateApMisc(0);
    FieldValue20 := 0;
    FieldValue21 := 7;
  end;
  ResetStatus(Arg3);
  ApMiscUpdateApMisc(0);
  ShowFirstStatus(Arg3);
end;


{ Dispatch on FieldValue27 and call ApMiscUpdateApMisc, NewTimer. }
function ProtHelpGetProtHelp3(Arg3: pointer): byte;
label Branch2;
var
  Value: byte;
  Num: word;
  Value4: byte;
  Temp2: TByteArray1;  { temp2 }
  Num2: word;
  Value5: byte;

begin
  with PView17(Arg3)^ do begin
    with PView16(FieldPtr13)^ do begin
      if FieldValue27<>10 then begin
        if GetProtHelp(Arg3) then begin
          FieldValue27 := 9;
          ApMiscUpdateApMisc(9908);
          FieldValue22 := 0;
          Value5 := 1;
        end else begin
          Value5 := 0;
        end;
      end;
      { Test for timeout. }
      if (FieldValue27<>10) and (TimerExpired(FieldData9) or (FieldValue22<>0)) then begin
        FieldValue22 := 0;
        NewTimer(FieldValue23, FieldWord21);
        Num2 := PortStatus;
        if PortStatus=0 then begin
          ApMiscUpdateApMisc(9918);
        end;
        ApAbsPclSetStatus5(Arg3, false, false);
        ApMiscUpdateApMisc(Num2);
      end;
      case FieldValue27 of
        7: begin
          if FieldValue24=0 then begin
            CompArea6View3(FieldPtr12, 9917);
            FieldValue27 := 10;
            goto Branch2;
          end else begin
            if (length(ApmiApmoGetApmiApmo8(FieldData10))=0) and (FieldValue25<>0) then begin
              FieldData10 := ApmiApmoGetApmiApmo9(FieldText)+FieldData10;
            end;
            FieldData10 := UpdateApmiApmo4(FieldData10);
          end;
          FieldData11(Arg3, 0);
          if FieldData12(Arg3)=0 then begin
            CompArea6View3(FieldPtr12, 19919);
            FieldValue27 := 10;
            goto Branch2;
          end;
          ApAbsPclAssignFile5(Arg3);
          if PortStatus<>0 then begin
            FieldValue27 := 10;
            goto Branch2;
          end;
          FieldValue27 := 8;
          FieldCount8 := 0;
          FieldWord22 := 1;
          NewTimer(FieldValue28, FieldWord24);                        { Start the timeout. }
          FieldValue29 := 1;
          FieldWord25 := 0;
          FieldValue22 := 1;
        end;
        8: begin
          while (CompArea5(FieldPtr12)<>0) and (FieldWord25<FieldWord23) do begin
            if FieldValue29<>0 then begin
              FieldValue29 := 0;
              NewTimer(FieldValue26, 1);
            end;
            CompArea4(FieldPtr12, Value);
            inc(FieldWord25);
            PItems(FieldPtr14)^[FieldWord25] := Value;
          end;
          if FieldWord25>=FieldWord23 then begin
            FieldValue27 := 9;
          end else if TimerExpired(FieldData13) then begin
            FieldValue30 := 1;
            FieldValue27 := 9;
          end;
        end;
        9: begin
          Num := FieldWord25;
          ProtHelpUpdateProtHelp4(Arg3, PByte(FieldPtr14)^, Num, Temp2);
          if (PortStatus=0) or (PortStatus=9908) then begin
            Value4 := RunApAbsPcl4(Arg3, PByte(FieldPtr14)^, Num);
            if PortStatus=0 then begin
              inc(FieldCount8, Num);
              NewTimer(FieldValue28, FieldWord24);                    { Start the timeout. }
              FieldValue22 := 1;
              FieldWord25 := 0;
              if (FieldValue30<>0) or (Value5<>0) then begin
                FieldValue27 := 10;
              end else begin
                FieldValue27 := 8;
              end;
            end else begin
              FieldValue27 := 10;
            end;
          end else begin
            FieldValue27 := 10;
          end;
        end;
        10: begin
          ApAbsPclWriteBlock(Arg3);
          FieldData11(Arg3, 1);
          ShowLastStatus(Arg3);
          PFields5(FieldPtr12)^.f := 0;
          FieldValue27 := 11;
          ApMiscUpdateApMisc(0);
        end;
      end;
    end;
Branch2:
    case FieldValue27 of
      7, 9, 10: begin
        ProtHelpGetProtHelp3 := 0;
      end;
      8: begin
        ProtHelpGetProtHelp3 := 1;
      end;
      11: begin
        ProtHelpGetProtHelp3 := 2;
      end;
    end;
  end;
end;


{ Call ProtHelpUpdateProtHelp7 and FieldData14. }
procedure ProtHelpUpdateProtHelp8(Arg3: pointer);
var
  Value3: byte;
  Temp2: TByteArray5;  { temp2 }

begin
  with PView18(PPointer(Arg3)^)^ do begin
    ProtHelpUpdateProtHelp7(Arg3);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      Value3 := ProtHelpGetProtHelp3(Arg3);
      if Value3=1 then begin
        FieldData14(Arg3);
      end;
    until Value3=2;
  end;
end;

end.
