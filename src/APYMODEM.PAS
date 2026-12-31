{ Ymodem batch file transfers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApYmodem;
interface
uses Imports;
procedure RunApYmodem(var Arg9; Arg7: longint; Arg6: byte; Arg4: boolean);
procedure ApYmodemSetStatus(var Arg10; Arg5: longint; Arg7: byte; Arg6: byte; Arg4: word);
procedure FreeApYmodem2(var Arg4);
procedure ApYmodemSetStatus2(Arg4: pointer);
function RunApYmodem2(Arg4: pointer): byte;
procedure ApYmodemCheckStatus(Arg4: pointer);
procedure SetApYmodem2(Arg4: pointer);
function RunApYmodem3(Arg4: pointer): byte;
procedure ApYmodemCheckStatus2(Arg4: pointer);
implementation

{ Call ApYmodemSetStatus. }
procedure RunApYmodem(var Arg9; Arg7: longint; Arg6: byte; Arg4: boolean);
var
  ArgView: byte absolute Arg4;

begin
  ApYmodemSetStatus(byte(Arg9), Arg7, Arg6, ArgView, ExtPArea24);
end;


{ Update FieldValue6, FieldValue7, FieldValue8 and call ApMiscUpdateApMisc. }
procedure ApYmodemSetStatus(var Arg10; Arg5: longint; Arg7: byte; Arg6: byte; Arg4: word);
var
  Total: longint;  { argument to ApAbsPclSetStatus }

begin
  ApMiscUpdateApMisc(0);
  pointer(Arg10) := nil;
  ApAbsPclSetStatus(Total, pointer(Arg5), Arg4);
  if PortStatus=0 then begin
    if not GetSmalHel3(pointer(Arg10), 135) then begin
      FreeApAbsPcl4(Total);
      CompArea6(Arg5, 8);
    end else if not GetSmalHel3(PFields(pointer(Arg10))^.f, 1024) then begin
      FreeApAbsPcl4(Total);
      UpdateSmalHel3(pointer(Arg10), 135);
      CompArea6(Arg5, 8);
    end else if not GetSmalHel3(PFields2(pointer(Arg10))^.f, 1029) then begin
      FreeApAbsPcl4(Total);
      UpdateSmalHel3(PFields(pointer(Arg10))^.f, 1024);
      UpdateSmalHel3(pointer(Arg10), 135);
    end else begin
      PLongint(pointer(Arg10))^ := Total;
      with PView2(pointer(Arg10))^ do begin
        with PView(FieldPtr)^ do begin
          FieldValue6 := Arg7;
          Set1KMode(pointer(Arg10), Arg7);
          FieldValue7 := 91;
          FieldValue8 := DgroArea137;
          FieldValue9 := 1;
          FieldWord := DgroArea139;
          FieldWord2 := DgroArea140;
          FieldValue := 3;
          FieldValue2 := 1;
          FieldValue10 := Arg6;
          if FieldValue10<>0 then begin
            FieldValue3 := 5;
            FieldWord2 := 0;
          end else begin
            FieldValue3 := 4;
          end;
          FieldValue4 := 0;
          FieldValue5 := 1;
        end;
      end;
    end;
  end;
end;


{ Call FreeApAbsPcl4 and UpdateSmalHel3. }
procedure FreeApYmodem2(var Arg4);

begin
  with PView3(pointer(Arg4))^ do begin
    FreeApAbsPcl4(PByte(pointer(Arg4))^);
    UpdateSmalHel3(FieldValue11, 1024);
  end;
  UpdateSmalHel3(PFields2(pointer(Arg4))^.f, 1029);
  UpdateSmalHel3(pointer(Arg4), 135);
end;


{ Update FieldValue12, FieldWord3, FieldValue13 and call PFields3. }
procedure ApYmodemSetStatus2(Arg4: pointer);

begin
  with PView5(Arg4)^ do begin
    with PView4(FieldPtr3)^ do begin
      FieldValue12 := 1;
      FieldWord3 := 0;
      FieldValue13 := 0;
      PFields3(FieldPtr2)^.f := 1;
    end;
    ResetStatus(Arg4);
    ApMiscUpdateApMisc(9909);
    ShowFirstStatus(Arg4);
    ApMiscUpdateApMisc(0);
    FieldValue14 := 0;
  end;
end;


{ Dispatch on FieldValue22 and call FieldData, NewTimer. }
function RunApYmodem2(Arg4: pointer): byte;
var
  Temp: string;  { temp }
  Value: byte;
  Idx: integer;
  Temp2: TByteArray68;  { temp2 }
  Temp3: TStr8;  { temp3 }
  Temp4: TByteArray6;  { temp4 }
  Value2: byte;
  Temp5: TFields4 absolute Temp4;
  Value3: byte absolute Temp;
  Temp6: TByteArray256 absolute Temp;
  Temp7: TFields5 absolute Temp;

  { Dispatch on FieldValue22 and call FieldData, NewTimer. }
  function ApYmodemStartTimer: boolean;

  begin
    with PView7(Arg4)^ do begin
      with PView6(FieldPtr4)^ do begin
        inc(FieldWord4);
        inc(FieldWord5);
        ApYmodemStartTimer := FieldValue15<FieldWord4;
      end;
    end;
  end;


begin
  with PView9(Arg4)^ do begin
    with PView8(FieldPtr7)^ do begin
      if FieldValue22<>7 then begin
        if (FieldValue22<>9) and ((FieldValue22<>8) and ApXmodemSetStatus2(Arg4)) then begin
          FieldValue22 := 8;
          FieldData(Arg4, 6);
        end;
        { Test for timeout. }
        if TimerExpired(FieldData2) or (FieldValue16<>0) then begin
          FieldValue16 := 0;
          NewTimer(FieldValue17, FieldWord6);
          ApAbsPclSetStatus5(Arg4, false, false);
        end;
      end;
      case FieldValue22 of
        0: begin
          FieldValue22 := 1;
          FieldWord7 := 0;
          if not ApXmodemStartTimer(Arg4) then begin
            FieldValue22 := 8;
          end;
        end;
        1: begin
          if CompArea5(FieldPtr5)<>0 then begin
            if ApXmodemSetStatus10(Arg4) then begin
              NewTimer(FieldValue18, 1);                              { Start the timeout. }
              NewTimer(FieldValue23, FieldWord8);
              FieldValue22 := 2;
              if FieldValue24<>0 then begin
                FieldValue25 := 0;
              end;
            end else if PortStatus=9901 then begin
              FieldValue22 := 8;
            end else if not ApXmodemStartTimer(Arg4) then begin
              FieldValue22 := 8;
            end;
          end else if TimerExpired(FieldData7) and not ApXmodemStartTimer(Arg4) then begin
            FieldValue22 := 8;
          end;
        end;
        2: begin
          if FieldData3(Arg4, FieldText)<>0 then begin
            FieldData4 := UpdateApmiApmo4(FieldText);
            fillchar(PByte(FieldPtr8)^, 1024, 0);                     { Initialise the work area. }
            FSplit(FieldText, Temp2, Temp3, Temp5.f);
            if FlagIsSet(FieldWord9, 1) then begin
              Temp := FieldText;
            end else begin
              Temp := Temp3+Temp5.f;
            end;
            Value := Value3;
            for Idx := 1 to Value do begin
              Temp6[Idx] := byte(LoCase(char(Temp6[Idx])));
              if Temp6[Idx]=92 then begin
                Temp6[Idx] := 47;
              end;
            end;
            move(Temp7.f, PByte(FieldPtr8)^, Value);                  { Copy the data to the destination. }
            FieldData5(Arg4);
            if PortStatus=0 then begin
              FieldCount5 := FieldCount;
              str(FieldCount, Temp);
              move(Temp7.f, PItems(FieldPtr8)^[Value+1+1], Value3);
              inc(Value, Value3);
              if FieldPtr6<>nil then begin
                Temp := ' '+OctalStr(ApAbsPclUnpackDate(longint(FieldPtr6)));
                move(Temp7.f, PItems(FieldPtr8)^[Value+1+1], Value3);
                Value := Value+1+1+Value3;
              end;
              if Value<=128 then begin
                FieldWord10 := 128;
                FieldValue26 := 0;
                FieldValue27 := 1;
              end else begin
                FieldWord10 := 1024;
                FieldValue26 := 1;
                FieldValue27 := 2;
              end;
              FieldCount := FieldWord10;
              FieldCount2 := FieldWord10;
              FieldCount3 := 0;
              FieldCount4 := 0;
              FieldValue19 := 0;
              FieldValue22 := 3;
              FieldWord12 := 0;
              FieldWord13 := 1;
            end else begin
              CompArea6View6(FieldPtr5, PortStatus);
              ShowLastStatus(Arg4);
              FieldValue22 := 11;
              PFields3(FieldPtr5)^.f := 0;
            end;
          end else begin
            FieldValue22 := 8;
          end;
        end;
        3: begin
          FieldWord11 := 0;
          ProcessApXmodem(Arg4, PByte(FieldPtr8)^, FieldWord10, 32);
          if PortStatus<>0 then begin
            FieldValue22 := 8;
            RunApYmodem2 := 0;
            exit;
          end;
          FieldValue28 := 1;
          FieldValue22 := 4;
          NewTimer(FieldValue23, 1092);                               { Start the timeout. }
        end;
        4: begin
          if (OutBuffUsed(longint(FieldPtr5))<=1) or TimerExpired(FieldData7) then begin
            NewTimer(FieldValue23, word(FieldValue29));
            FieldValue22 := 5;
          end;
        end;
        5: begin
          if CompArea5(FieldPtr5)<>0 then begin
            if FieldValue24<>0 then begin
              FieldValue22 := 6;
            end else if ApXmodemSetStatus3(Arg4) then begin
              FieldValue22 := 6;
            end else if ApYmodemStartTimer then begin
              FieldValue22 := 8;
            end else begin
              FieldValue22 := 3;
            end;
          end else if TimerExpired(FieldData7) then begin
            if ApYmodemStartTimer then begin
              FieldValue22 := 8;
            end else begin
              FieldValue22 := 3;
            end;
          end;
        end;
        6: begin
          FieldCount3 := 0;
          FieldCount4 := 0;
          inc(FieldValue20);
          FieldData4 := UpdateApmiApmo4(FieldText);
          FieldCount := FieldCount5;
          FieldCount2 := FieldCount5;
          FieldValue26 := 1;
          FieldWord10 := 1024;
          FieldValue27 := 2;
          FieldValue30 := 1;
          FieldValue21 := 1;
          FieldValue16 := 1;
          FieldValue31 := 0;
          FieldValue22 := 7;
          Value2 := 0;
        end;
        7: begin
          Value2 := ApXmodemSetStatus6(Arg4);
          if Value2=2 then begin
            if PortStatus=0 then begin
              FieldValue22 := 0;
            end else begin
              FieldValue28 := 0;
              FieldValue22 := 8;
            end;
          end;
          PFields3(FieldPtr5)^.f := 1;
        end;
        8: begin
          FieldValue22 := 9;
          FieldData6(Arg4);
          if (PortStatus=2926) or (PortStatus=9902) then begin
            ShowLastStatus(Arg4);
            FieldValue22 := 11;
            PFields3(FieldPtr5)^.f := 0;
          end;
          if (FieldValue28<>0) and (FieldValue22<>11) then begin
            fillchar(PByte(FieldPtr8)^, 128, 0);                      { Initialise the work area. }
            FieldWord11 := 0;
            FieldValue26 := 0;
            FieldWord10 := 128;
            FieldValue27 := 1;
            FieldWord12 := 0;
            FieldWord13 := 1;
            ProcessApXmodem(Arg4, PByte(FieldPtr8)^, FieldWord10, 32);
          end;
          NewTimer(FieldValue23, FieldWord14);
        end;
        9: begin
          { Test for timeout. }
          if (OutBuffUsed(longint(FieldPtr5))<=1) or TimerExpired(FieldData7) then begin
            FieldValue22 := 10;
            NewTimer(FieldValue23, word(FieldValue29));
          end;
        end;
        10: begin
          if (CompArea5(FieldPtr5)<>0) or TimerExpired(FieldData7) then begin
            if CompArea5(FieldPtr5)<>0 then begin
              CompArea4(FieldPtr5, Temp4);
            end;
            FieldValue22 := 11;
            ShowLastStatus(Arg4);
            PFields3(FieldPtr5)^.f := 0;
          end;
        end;
      end;
    end;
    case FieldValue22 of
      7: begin
        RunApYmodem2 := Value2;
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


{ Call ApYmodemSetStatus2 and FieldData8. }
procedure ApYmodemCheckStatus(Arg4: pointer);
var
  Value4: byte;
  Temp8: TByteArray4;  { temp8 }

begin
  with PView10(PPointer(Arg4)^)^ do begin
    ApYmodemSetStatus2(Arg4);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      Value4 := RunApYmodem2(Arg4);
      if Value4=1 then begin
        FieldData8(Arg4);
      end;
    until Value4=2;
  end;
end;


{ Update FieldValue32, FieldValue33, FieldValue34 and call PFields3. }
procedure SetApYmodem2(Arg4: pointer);

begin
  with PView12(Arg4)^ do begin
    with PView11(FieldPtr10)^ do begin
      PFields3(FieldPtr9)^.f := 1;
      FieldValue32 := 0;
      ResetStatus(Arg4);
      ShowFirstStatus(Arg4);
      FieldValue33 := 1;
    end;
    FieldValue34 := 12;
  end;
end;


{ Associate a path with Temp16. }
function RunApYmodem3(Arg4: pointer): byte;
label Branch;
var
  Temp9: TByteArray68;  { temp9 }
  Temp10: TStr8;  { temp10 }
  Temp11: TStr5;  { temp11 }
  Temp12: TByteArray128;  { temp12 }
  Temp13: string;  { temp13 }
  Total2: longint;  { total2 }
  Num: word;
  Idx2: integer;
  Idx3: integer;
  Value5: byte;
  Num2: word;
  Num3: word;
  Value6: byte;
  Num4: word;
  Letter: char absolute Temp11;
  Temp14: TCharArray256 absolute Temp13;
  Value7: byte absolute Temp13;
  Value8: byte absolute Idx3;
  Temp15: TFields4 absolute Temp11;
  Temp16: TFields6 absolute Temp12;

  { Associate a path with Temp16. }
  function ApYmodemAssignFile: boolean;

  begin
    with PView14(Arg4)^ do begin
      with PView13(FieldPtr11)^ do begin
        inc(FieldWord15);
        inc(FieldWord16);
        ApYmodemAssignFile := FieldValue35<FieldWord15;
      end;
    end;
  end;


begin
  with PView16(Arg4)^ do begin
    with PView15(FieldPtr13)^ do begin
      if FieldValue42<>20 then begin
        if ApXmodemSetStatus2(Arg4) then begin
          FieldValue42 := 21;
        end;
        { Test for timeout. }
        if TimerExpired(FieldData9) or (FieldValue36<>0) then begin
          FieldValue36 := 0;
          NewTimer(FieldValue37, FieldWord17);
          if FieldValue38<>0 then begin
            ApAbsPclSetStatus5(Arg4, false, false);
          end;
        end;
      end;
      case FieldValue42 of
        12: begin
          FieldCount6 := 0;
          FieldCount7 := 0;
          FieldCount8 := 0;
          FieldCount9 := 0;
          FieldWord18 := 0;
          FieldValue39 := 0;
          fillchar(PByte(FieldPtr14)^, 1024, 0);                      { Initialise the work area. }
          FieldValue40 := 3;
          FieldWord23 := 4;
          FieldValue43 := 0;
          Num := 128;
          FieldWord18 := 0;
          NewTimer(FieldValue44, word(DgroArea143));
          FieldValue42 := 13;
        end;
        13: begin
          if TimerExpired(FieldData12) then begin                     { Test for timeout. }
            FieldValue45 := GetHandshakeChar(Arg4);
            FaxCArea30(FieldPtr12, FieldValue45);
            FieldValue46 := 0;
            FieldValue47 := 0;
            FieldValue42 := 14;
            NewTimer(FieldValue44, FieldWord19);
            FieldValue48 := 1;
          end;
        end;
        14: begin
          if CompArea5(FieldPtr12)<>0 then begin
            FieldValue42 := 15;
          end else if TimerExpired(FieldData12) then begin
            if ApYmodemAssignFile then begin
              FieldValue42 := 21;
            end else begin
              if FieldWord20>3 then begin
                FieldValue40 := 1;
                FieldValue45 := 21;
                FieldWord23 := 3;
              end;
              FaxCArea30(FieldPtr12, FieldValue45);
              NewTimer(FieldValue44, FieldWord19);                    { Start the timeout. }
            end;
          end;
        end;
        15: begin
          if CompArea5(FieldPtr12)<>0 then begin
            if ApXmodemSetStatus13(Arg4, Letter) then begin
              case Letter of
                #1, #2: begin
                  if Letter=#1 then begin
                    FieldWord21 := 128;
                  end else begin
                    FieldWord21 := 1024;
                  end;
                  if FieldValue48<>0 then begin
                    NewTimer(FieldValue41, 1);                        { Start the timeout. }
                  end;
                  FieldValue42 := 16;
                  FieldWord24 := 0;
                  if FieldValue49<>0 then begin
                    FieldValue50 := 0;
                  end;
                end;
                #24: begin
                  FieldValue46 := 0;
                  inc(FieldValue47);
                  if FieldValue47>2 then begin
                    ApXmodemSetStatus(Arg4);
                    FieldValue42 := 21;
                  end;
                end;
                #4: begin
                  FieldValue47 := 0;
                  inc(FieldValue46);
                  if FieldValue46=1 then begin
                    FaxCArea30(FieldPtr12, 21);
                  end else begin
                    FaxCArea30(FieldPtr12, 6);
                    FieldValue42 := 21;
                  end;
                end;
              end;
            end;
          end else if TimerExpired(FieldData12) then begin
            if ApYmodemAssignFile then begin
              FieldValue42 := 21;
            end else begin
              FlushInBuffer(longint(FieldPtr12));
              FieldValue42 := 13;
            end;
          end;
        end;
        16: begin
          if CompArea5(FieldPtr12)<>0 then begin
            while (CompArea5(FieldPtr12)<>0) and (FieldWord21+FieldWord23>FieldWord24) do begin
              CompArea4(FieldPtr12, Letter);
              inc(FieldWord24);
              PItems2(FieldPtr14)^[FieldWord24] := Letter;
            end;
            if FieldWord21+FieldWord23<=FieldWord24 then begin
              FieldValue42 := 17;
            end else if TimerExpired(FieldData12) then begin
              if ApYmodemAssignFile then begin
                FieldValue42 := 21;
              end else begin
                FieldValue42 := 12;
              end;
            end;
          end;
        end;
        17: begin
          ApXmodemSetStatus4(Arg4, PByte(FieldPtr14)^, Num, FieldValue45);
          Num4 := PortStatus;
          SendHandshakeChar(Arg4, FieldValue45);
          if Num4=0 then begin
            Value5 := 1;
            Idx3 := 1;
            while (Idx3<120) and (Value5<>0) do begin
              if PItems2(FieldPtr14)^[Idx3]<>#0 then begin
                Value5 := 0;
              end;
              inc(Idx3);
            end;
            if Value5<>0 then begin
              FieldValue42 := 21;
              goto Branch;
            end;
            Idx2 := 1;
            Idx3 := 0;
            while (PItems2(FieldPtr14)^[Idx2]<>#0) and (Idx2<255) do begin
              inc(Idx3);
              Temp14[Idx3] := PItems2(FieldPtr14)^[Idx2];
              inc(Idx2);
            end;
            Value7 := Value8;
            for Idx3 := 1 to Value7 do begin
              if Temp14[Idx3]='/' then begin
                Temp14[Idx3] := chr(92);
              end;
              Temp14[Idx3] := UpdateApmiApmo2(ord(Temp14[Idx3]));
            end;
            FieldData10 := Temp13;
            FSplit(FieldValue39, Temp9, Temp10, Temp15.f);            { Separate the drive, path, name and extension. }
            if not FlagIsSet(FieldWord22, 2) then begin
              FieldData10 := ApmiApmoGetApmiApmo9(FieldText2)+Temp10+Temp15.f;
            end;
            Idx3 := 1;
            inc(Idx2);
            while (PItems2(FieldPtr14)^[Idx2]<>#0) and ((PItems2(FieldPtr14)^[Idx2]<>' ') and (Idx3<=255)) do begin
              Temp14[Idx3] := PItems2(FieldPtr14)^[Idx2];
              inc(Idx3);
              inc(Idx2);
            end;
            dec(Idx3);
            Value7 := Value8;
            if Value7=0 then begin
              FieldCount6 := 0;
            end else begin
              val(Temp13, FieldCount6, Num2);                         { Read the number and return the error position. }
              if Num2<>0 then begin
                FieldCount6 := 0;
              end;
            end;
            FieldCount7 := FieldCount6;
            Idx3 := 1;
            inc(Idx2);
            while (PItems2(FieldPtr14)^[Idx2]<>#0) and ((PItems2(FieldPtr14)^[Idx2]<>' ') and (Idx3<=255)) do begin
              Temp14[Idx3] := PItems2(FieldPtr14)^[Idx2];
              inc(Idx3);
              inc(Idx2);
            end;
            dec(Idx3);
            Value7 := Value8;
            if Value7=0 then begin
              FieldPtr15 := nil;
            end else begin
              FieldPtr15 := pointer(OctalStr2Long(Temp13));
              if FieldPtr15=nil then begin
                CompArea6View6(FieldPtr12, 19913);
                FieldPtr15 := nil;
                FieldData11(Arg4, 0, 0);
                ApMiscUpdateApMisc(0);
              end;
            end;
            FieldCount8 := 0;
            FieldCount9 := 0;
            FieldValue40 := 3;
            FieldValue43 := 1;
            FieldWord21 := 1024;
            FieldValue51 := 1;
            FieldCount10 := FieldCount6;
            FieldValue42 := 19;
          end else if FieldValue49<>0 then begin
            FieldValue42 := 21;
          end else begin
            FieldValue42 := 14;
            NewTimer(FieldValue44, FieldWord19);                      { Start the timeout. }
          end;
        end;
        19: begin
          ApXmodemSetStatus14(Arg4);
          FieldValue42 := 20;
          Value6 := 0;
        end;
        20: begin
          Value6 := RunApXmodem2(Arg4);
          if Value6=2 then begin
            if PortStatus=0 then begin
              assign(Temp16, FieldData10);                            { Associate the file with its DOS name. }
              reset(Temp16, 1);
              if ioresult=0 then begin
                if pointer(FieldCount10)<>nil then begin
                  Total2 := filesize(Temp16);
                  if Total2-FieldCount10<1024 then begin
                    seek(Temp16, FieldCount10);
                    truncate(Temp16);
                    Num3 := ioresult;
                    if Num3<>0 then begin
                      CompArea6View6(FieldPtr12, Num3+10000);
                      ApMiscUpdateApMisc(0);
                    end;
                  end;
                end;
                if FieldPtr15<>nil then begin
                  FieldPtr15 := ApAbsPclPackDate(longint(FieldPtr15));
                  SetFTime(Temp12, longint(FieldPtr15));              { Set the file date and time. }
                  Num3 := ioresult;
                  if Num3<>0 then begin
                    CompArea6View6(FieldPtr12, Num3+10000);
                    ApMiscUpdateApMisc(0);
                  end;
                end;
              end;
              close(Temp16);
              if ioresult<>0 then begin
              end;
              FieldValue42 := 12;
              NewTimer(FieldValue44, FieldWord19);                    { Start the timeout. }
              FieldValue36 := 1;
            end else begin
              FieldValue42 := 21;
            end;
          end;
          PFields3(FieldPtr12)^.f := 1;
        end;
        21: begin
          ShowLastStatus(Arg4);
          FieldValue42 := 22;
          PFields3(FieldPtr12)^.f := 0;
        end;
      end;
    end;
Branch:
    case FieldValue42 of
      20: begin
        RunApYmodem3 := Value6;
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


{ Call SetApYmodem2 and FieldData13. }
procedure ApYmodemCheckStatus2(Arg4: pointer);
var
  Value4: byte;
  Temp8: TByteArray4;  { temp8 }

begin
  with PView17(PPointer(Arg4)^)^ do begin
    SetApYmodem2(Arg4);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      Value4 := RunApYmodem3(Arg4);
      if Value4=1 then begin
        FieldData13(Arg4);
      end;
    until Value4=2;
  end;
end;

end.
