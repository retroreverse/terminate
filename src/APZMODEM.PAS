{ Zmodem file transmission and reception. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApZmodem;
interface
uses Imports;
procedure InitZmodem(var Arg7; Arg4: longint);
procedure ApZmodemSetStatus(var Arg5; Arg6: longint; Arg4: word);
procedure FreeApZmodem2(var Arg4);
procedure SetFileMgmtOptions(Arg5: pointer; Arg7: byte; Arg6: byte; Arg4: byte);
procedure ApZmodemUpdateApZmodem27(Arg6: pointer; Arg4: byte);
procedure SetApZmodem2(Arg6: pointer; Arg4: shortint);
procedure UpdateBlockCheck(Arg6: pointer; Arg4: byte);
procedure SendBlockCheck(Arg4: pointer);
function VerifyBlockCheck(Arg4: pointer): boolean;
procedure ApZmodemSetStatus2(Arg4: pointer);
procedure RunApZmodem(Arg4: pointer);
function GetApZmodem(Arg4: pointer): boolean;
procedure ApZmodemSetStatus7(Arg7: pointer; var Arg4);
procedure ApZmodemStartTimer(Arg4: pointer);
procedure PutCharHex(Arg6: pointer; Arg4: byte);
procedure ProcessApZmodem(Arg6: pointer; Arg4: byte);
procedure ApZmodemSetStatus8(Arg7: pointer; var Arg4);
procedure RunApZmodem3(Arg7: pointer; var Arg4);
function ApZmodemCheckStatus(Arg4: pointer): boolean;
function ApZmodemCheckStatus2(Arg6: pointer; Arg4: byte): boolean;
procedure ApZmodemSetStatus3(Arg4: pointer);
function ApZmodemSetStatus9(Arg8: pointer; var Arg9; var Arg7; var Arg4): boolean;
procedure ApZmodemUpdateApZmodem28(Arg4: pointer);
procedure ApZmodemAssignFile(Arg4: pointer);
procedure ApZmodemWriteBlock(Arg4: pointer);
procedure ApZmodemSetStatus4(Arg4: pointer);
procedure ApZmodemSetStatus5(Arg4: pointer);
function ApZmodemSetStatusFile(Arg4: pointer): byte;
procedure ApZmodemCheckStatus3(Arg4: pointer);
procedure ApZmodemUpdateApZmodem29(Arg6: pointer; Arg4: byte);
procedure ProcessApZmodem2(Arg6: pointer; Arg4: byte);
function ApZmodemGetApZmodem7(Arg6: pointer; Arg4: char): TStr2;
procedure ApZmodemCopyData(Arg5: pointer; var Arg6; Arg4: word);
procedure SetApZmodem3(Arg4: pointer);
procedure ApZmodemUpdateApZmodem30(Arg4: pointer);
procedure ApZmodemClearApZmodem2(Arg4: pointer);
procedure ApZmodemSetStatus6(Arg4: pointer);
function ApZmodemSetStatusFile2(Arg4: pointer): byte;
procedure ApZmodemUpdateApZmodem31(Arg4: pointer);
implementation

{ Call ApZmodemSetStatus. }
procedure InitZmodem(var Arg7; Arg4: longint);

begin
  ApZmodemSetStatus(byte(Arg7), Arg4, ExtPArea24);
end;


{ Fill the buffer at FieldValue11. }
procedure ApZmodemSetStatus(var Arg5; Arg6: longint; Arg4: word);
var
  Temp: longint;  { argument to ApAbsPclSetStatus }

begin
  ApMiscUpdateApMisc(0);
  ZmodArea4 := 0;
  ZmodArea5 := 0;
  ZmodArea := 1;
  ZmodArea3 := 0;
  ApAbsPclSetStatus(Temp, pointer(Arg6), Arg4);
  if PortStatus=0 then begin
    if not GetSmalHel3(pointer(Arg5), 115) then begin
      CompArea6(Arg6, 8);
      FreeApAbsPcl4(Temp);
    end else begin
      PLongint(pointer(Arg5))^ := Temp;
      with PView3(pointer(Arg5))^ do begin
        with PView2(FieldPtr2)^ do begin
          FieldData := byte(FlagIsSet(Arg4, 32768));                  { Test the selected bits. }
          with PView(FieldPtr)^ do begin
            if (FieldValue<>0) and (ZmodemWindowsView[FieldData]+30>FieldWord) then begin
              ApMiscUpdateApMisc(19936);
              FreeApAbsPcl4(Temp);
            end else if not GetSmalHel3(FieldValue6, DgroArea134View[FieldData]) or not GetSmalHel3(FieldValue7,
  ZmodemWindowsView[FieldData]) then
    begin
              UpdateSmalHel3(FieldValue6, DgroArea134View[FieldData]);
              UpdateSmalHel3(FieldValue7, ZmodemWindowsView[FieldData]);
              FreeApAbsPcl4(Temp);
              CompArea6(Arg6, 8);
            end else begin
              FieldValue2 := 6;
              FieldValue3 := 1;
              FieldCount := 0;
              FieldCount5 := 0;
              if DgroArea129<>0 then begin
                FieldValue4 := 4;
                FieldValue8 := 1;
                FieldValue9 := 1;
              end else begin
                FieldValue4 := 3;
                FieldValue8 := 0;
                FieldValue9 := 0;
              end;
              FieldCount2 := 0;
              FieldValue10 := 0;
              FieldData := 0;
              FieldWord2 := DgroArea134View[FieldData];
              fillchar(FieldValue11, 32, 0);                          { Initialise the work area. }
              FieldValue12 := 5;
              FieldValue13 := 0;
              FieldValue5 := 0;
              FieldWord3 := DgroArea133;
              FieldWord4 := DgroArea132;
              FieldWord5 := 2184;
              FieldCount3 := longint(@ApZmodemAssignFile);
              FieldCount4 := longint(@ApZmodemWriteBlock);
              FieldValue14 := 0;
              FieldWord6 := 0;
              FieldValue15 := 0;
              FieldValue16 := 0;
              FieldWord7 := FidoArea12;
              FieldValue17 := DgroArea130;
              FieldValue18 := 0;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Call UpdateSmalHel3 and FreeApAbsPcl4. }
procedure FreeApZmodem2(var Arg4);

begin
  with PView4(pointer(Arg4))^ do begin
    UpdateSmalHel3(FieldValue19, DgroArea134View[FieldData2]);
    UpdateSmalHel3(FieldValue20, ZmodemWindowsView[FieldData2]);
  end;
  FreeApAbsPcl4(PByte(pointer(Arg4))^);
  UpdateSmalHel3(pointer(Arg4), 115);
end;


{ Update FieldValue21, FieldValue22. }
procedure SetFileMgmtOptions(Arg5: pointer; Arg7: byte; Arg6: byte; Arg4: byte);
var
  Value: byte;

begin
  with PView5(Arg5)^ do begin
    FieldValue21 := Arg7;
    if Arg6<>0 then begin
      Value := 128;
    end else begin
      Value := 0;
    end;
    FieldValue22 := Arg4 and 7 or Value;
  end;
end;


{ Call PFields. }
procedure ApZmodemUpdateApZmodem27(Arg6: pointer; Arg4: byte);

begin
  PFields(Arg6)^.f := Arg4;
end;


{ Update FieldData3, FieldWord9. }
procedure SetApZmodem2(Arg6: pointer; Arg4: shortint);

begin
  with PView7(Arg6)^ do begin
    with PView6(FieldPtr3)^ do begin
      if FlagIsSet(FieldWord8, 32768) then begin                      { Test the selected bits. }
        FieldData3 := Arg4;
        FieldWord9 := DgroArea134View[Arg4];
      end;
    end;
  end;
end;


{ Update FieldCount6. }
procedure UpdateBlockCheck(Arg6: pointer; Arg4: byte);

begin
  with PView9(Arg6)^ do begin
    with PView8(FieldPtr4)^ do begin
      if FieldValue23<>0 then begin
        FieldCount6 := UpdateCrc32(Arg4, FieldCount6);
      end else begin
        FieldCount6 := UpdateCrc(Arg4, FieldWord10);
      end;
    end;
  end;
end;


{ Call ApZmodemUpdateApZmodem29 and UpdateBlockCheck. }
procedure SendBlockCheck(Arg4: pointer);
var
  Value: byte;

begin
  with PView11(Arg4)^ do begin
    with PView10(FieldPtr5)^ do begin
      if FieldValue26<>0 then begin
        FieldCount7 := not FieldCount7;
        for Value := 1 to 4 do begin
          ApZmodemUpdateApZmodem29(Arg4, FieldData4[Value]);
        end;
      end else begin
        UpdateBlockCheck(Arg4, 0);
        UpdateBlockCheck(Arg4, 0);
        ApZmodemUpdateApZmodem29(Arg4, FieldValue24);
        ApZmodemUpdateApZmodem29(Arg4, FieldValue25);
      end;
    end;
  end;
end;


{ Call UpdateBlockCheck and compute the return value. }
function VerifyBlockCheck(Arg4: pointer): boolean;
var
  Value2: TByteArray2;

begin
  with PView13(Arg4)^ do begin
    with PView12(FieldPtr7)^ do begin
      VerifyBlockCheck := false;
      if FieldValue27<>0 then begin
        if FieldCount8<>(-558161693) then begin
          exit;
        end;
      end else begin
        UpdateBlockCheck(Arg4, 0);
        UpdateBlockCheck(Arg4, 0);
        if FieldPtr6<>nil then begin
          exit;
        end;
      end;
    end;
  end;
  VerifyBlockCheck := true;
end;


{ Call FlushOutBuffer and PutString. }
procedure ApZmodemSetStatus2(Arg4: pointer);
var
  Num: word;
  Temp: word;  { OutBuffUsed result }
  Temp2: TByteArray4;  { temp2 }

begin
  with PView14(PPointer(Arg4)^)^ do begin
    Temp := OutBuffUsed(PLongint(PPointer(Arg4)^)^);
    if Temp>FieldWord11 then begin
      Num := Temp div FieldWord11*FieldWord12;
      dec(FieldCount9, Temp-Num);
    end;
    FlushOutBuffer(FieldCount10);
    PutString(pointer(FieldCount10), #24#24#24#24#24#24#24#24#8#8#8#8#8#8#8#8#8#8);
    ApComUpdateApCom13(pointer(FieldCount10), 1);
  end;
  ApMiscUpdateApMisc(9902);
end;


{ Call ApZmodemSetStatus2 and CompArea6. }
procedure RunApZmodem(Arg4: pointer);
var
  Num2: TByteArray6;

begin
  with PView15(PPointer(Arg4)^)^ do begin
    ApZmodemSetStatus2(Arg4);
    CompArea6(FieldCount11, 9902);
  end;
end;


{ Call RunApZmodem and compute the return value. }
function GetApZmodem(Arg4: pointer): boolean;
var
  Addr: TByteArray9;  { addr }

begin
  if PFields2(PLongint(PPointer(Arg4)^)^)^.f<>0 then begin
    RunApZmodem(Arg4);
    GetApZmodem := true;
  end else begin
    GetApZmodem := false;
  end;
end;


{ Call CompArea4 and ApMiscUpdateApMisc. }
procedure ApZmodemSetStatus7(Arg7: pointer; var Arg4);

begin
  with PView17(Arg7)^ do begin
    with PView16(FieldPtr8)^ do begin
      repeat
        if CompArea5(FieldCount12)<>0 then begin
          CompArea4(FieldCount12, byte(Arg4));
        end else begin
          ApMiscUpdateApMisc(2922);
        end;
      until not (byte(Arg4) in [17, 19]) or (PortStatus<>0);
      byte(Arg4) := byte(Arg4) and 127;
      if byte(Arg4)=24 then begin
        inc(FieldValue28);
        if FieldValue28>=5 then begin
          CompArea6(FieldCount12, 9902);
        end;
      end else begin
        FieldValue28 := 0;
      end;
    end;
  end;
end;


{ Call UartArea42 and NewTimer. }
procedure ApZmodemStartTimer(Arg4: pointer);
var
  Num: word;
  Addr: TByteArray8;  { argument to NewTimer }
  Temp3: TByteArray8 absolute Addr;

begin
  with PView19(Arg4)^ do begin
    with PView18(FieldPtr9)^ do begin
      Num := 1;
      while FieldData5[Num]<>0 do begin
        case FieldData5[Num] of
          221: begin
            UartArea42(FieldCount13);
          end;
          222: begin
            NewTimer(Addr, 18);                                       { Start the timeout. }
            repeat
            until TimerExpired(Temp3);
          end;
        else
          FaxCArea30(FieldCount13, FieldData5[Num]);
          if PortStatus<>0 then begin
            exit;
          end;
        end;
        inc(Num);
      end;
    end;
  end;
end;


{ Call FaxCArea30. }
procedure PutCharHex(Arg6: pointer; Arg4: byte);

begin
  with PView20(PPointer(Arg6)^)^ do begin
    FaxCArea30(FieldCount14, ZmodArea8View[Arg4 shr 4]);
    FaxCArea30(FieldCount14, ZmodArea8View[byte(Arg4 and 15)]);
  end;
end;


{ Update Total, FieldValue29, FieldCount15 and call PutString. }
procedure ProcessApZmodem(Arg6: pointer; Arg4: byte);
var
  Num: word;
  Value2: byte;
  Temp: byte;  { argument to FaxCArea30 }
  Total: byte;  { total }
  Temp4: TFields3 absolute Num;
  Value3: byte absolute Num;

begin
  with PView22(Arg6)^ do begin
    with PView21(FieldPtr10)^ do begin
      Total := FieldValue29;
      FieldValue29 := 0;
      FieldCount15 := 0;
      PutString(pointer(FieldCount16), '**'#24'B');
      PutCharHex(Arg6, Arg4);
      UpdateBlockCheck(Arg6, Arg4);
      for Value2 := 0 to 3 do begin
        PutCharHex(Arg6, FieldData6[Value2]);
        UpdateBlockCheck(Arg6, FieldData6[Value2]);
      end;
      UpdateBlockCheck(Arg6, 0);
      UpdateBlockCheck(Arg6, 0);
      Num := FieldWord13;
      PutCharHex(Arg6, Temp4.f);
      PutCharHex(Arg6, Value3);
      FaxCArea30(FieldCount16, 13);
      Temp := 138;
      FaxCArea30(FieldCount16, Temp);
      if (Arg4<>8) and (Arg4<>3) then begin
        FaxCArea30(FieldCount16, 17);
      end;
    end;
    FieldValue30 := Arg4;
    FieldValue29 := Total;
  end;
end;


{ Update FieldValue31, FieldValue33, FieldValue32 and call CompArea4. }
procedure ApZmodemSetStatus8(Arg7: pointer; var Arg4);

begin
  with PView24(Arg7)^ do begin
    with PView23(FieldPtr11)^ do begin
      FieldValue31 := 0;
      if FieldValue32<>0 then begin
      end else begin
        CompArea4(FieldCount17, byte(Arg4));
        case byte(Arg4) of
          17, 19, 145, 147: begin
            FieldValue31 := 1;
            exit;
          end;
          24: begin
            inc(FieldValue33);
            if FieldValue33>5 then begin
              CompArea6(FieldCount17, 9902);
              exit;
            end;
          end;
        else
          FieldValue33 := 0;
          exit;
        end;
      end;
      if CompArea5(FieldCount17)<>0 then begin
        FieldValue32 := 0;
        CompArea4(FieldCount17, byte(Arg4));
        if byte(Arg4)=24 then begin
          inc(FieldValue33);
          if FieldValue33=5 then begin
            CompArea6(FieldCount17, 9902);
          end;
        end else begin
          FieldValue33 := 0;
          case byte(Arg4) of
            104: begin
              ApMiscUpdateApMisc(9925);
            end;
            105: begin
              ApMiscUpdateApMisc(9928);
            end;
            106: begin
              ApMiscUpdateApMisc(9927);
            end;
            107: begin
              ApMiscUpdateApMisc(9926);
            end;
            108: begin
              byte(Arg4) := 127;
            end;
            109: begin
              byte(Arg4) := 255;
            end;
          else
            byte(Arg4) := byte(Arg4) xor 64;
          end;
        end;
      end else begin
        FieldValue32 := 1;
      end;
    end;
  end;
end;


{ Update FieldValue36, FieldValue35. }
procedure RunApZmodem3(Arg7: pointer; var Arg4);

  { Update FieldValue34, FieldValue36, FieldValue35 and call CompArea4. }
  function ApZmodemFindText: byte;
  var
    Value4: byte;
    Letter: char;  { argument to CompArea4 }

  begin
    with PView26(Arg7)^ do begin
      with PView25(FieldPtr12)^ do begin
        ApZmodemFindText := 0;
        CompArea4(FieldCount18, Letter);
        if Letter=#24 then begin
          inc(FieldValue34);
          if FieldValue34>=5 then begin
            CompArea6(FieldCount18, 9902);
            exit;
          end;
        end else begin
          FieldValue34 := 0;
        end;
        Value4 := pos(Letter, ZmodArea8);                             { Locate the text in the string. }
      end;
    end;
    if Value4<>0 then begin
      dec(Value4);
    end;
    if Value4<>0 then begin
      ApZmodemFindText := Value4;
    end else begin
      ApZmodemFindText := 0;
    end;
  end;


begin
  with PView28(Arg7)^ do begin
    with PView27(FieldPtr13)^ do begin
      if FieldValue35<>0 then begin
      end else begin
        FieldValue36 := ApZmodemFindText shl 4;
      end;
      if CompArea5(FieldCount19)<>0 then begin
        FieldValue35 := 0;
        FieldValue36 := FieldValue36+ApZmodemFindText;
        byte(Arg4) := FieldValue36;
      end else begin
        FieldValue35 := 1;
      end;
    end;
  end;
end;


{ Dispatch on FieldData7 and call RunApZmodem3, UpdateBlockCheck. }
function ApZmodemCheckStatus(Arg4: pointer): boolean;
var
  Num: byte;

begin
  with PView30(Arg4)^ do begin
    with PView29(FieldPtr14)^ do begin
      ApZmodemCheckStatus := false;
      if CompArea5(FieldCount20)<>0 then begin
        RunApZmodem3(Arg4, Num);
        if (FieldValue37=0) and (PortStatus<>9902) then begin
          if FieldData7=0 then begin
            FieldCount21 := 0;
          end;
          FieldValue38 := 0;
          UpdateBlockCheck(Arg4, Num);
          case FieldData7 of
            0: begin
              FieldValue39 := Num;
            end;
            1..4: begin
              FieldData8[FieldData7-1] := Num;
            end;
            5: begin
            end;
            6: begin
              if not VerifyBlockCheck(Arg4) then begin
                CompArea6(FieldCount20, 19915);
                inc(FieldWord14);
                FieldValue40 := 0;
              end else begin
                ApZmodemCheckStatus := true;
              end;
            end;
          end;
          inc(FieldData7);
        end;
      end;
    end;
  end;
end;


{ Dispatch on FieldData9 and call ApZmodemSetStatus8, UpdateBlockCheck. }
function ApZmodemCheckStatus2(Arg6: pointer; Arg4: byte): boolean;
var
  Num: byte;

begin
  with PView32(Arg6)^ do begin
    with PView31(FieldPtr15)^ do begin
      ApZmodemCheckStatus2 := false;
      if CompArea5(FieldCount22)<>0 then begin
        ApZmodemSetStatus8(Arg6, Num);
        if (FieldValue41<>0) or (FieldValue42<>0) then begin
          exit;
        end;
        if PortStatus<>9902 then begin
          if FieldData9=0 then begin
            FieldValue43 := Arg4;
            if FieldValue43<>0 then begin
              FieldCount23 := -1;
            end else begin
              FieldCount23 := 0;
            end;
          end;
          UpdateBlockCheck(Arg6, Num);
          case FieldData9 of
            0: begin
              FieldValue44 := Num;
            end;
            1..4: begin
              FieldData10[FieldData9-1] := Num;
            end;
            6: begin
              if FieldValue43=0 then begin
                if not VerifyBlockCheck(Arg6) then begin
                  CompArea6(FieldCount22, 19915);
                  inc(FieldWord15);
                  FieldValue45 := 0;
                end else begin
                  ApZmodemCheckStatus2 := true;
                end;
              end;
            end;
            8: begin
              if not VerifyBlockCheck(Arg6) then begin
                CompArea6(FieldCount22, 19915);
                inc(FieldWord15);
                FieldValue45 := 0;
              end else begin
                ApZmodemCheckStatus2 := true;
              end;
            end;
          end;
          inc(FieldData9);
        end;
      end;
    end;
  end;
end;


{ Dispatch on FieldValue46 and call ApMiscUpdateApMisc, ApZmodemSetStatus7. }
procedure ApZmodemSetStatus3(Arg4: pointer);
var
  Value: byte;

begin
  with PView34(Arg4)^ do begin
    with PView33(FieldPtr16)^ do begin
      ApMiscUpdateApMisc(9938);
      while CompArea5(FieldCount24)<>0 do begin
        case FieldValue46 of
          0, 1, 2: begin
            ApZmodemSetStatus7(Arg4, Value);
            if PortStatus=9902 then begin
              exit;
            end;
          end;
        end;
        ApMiscUpdateApMisc(9938);
        case FieldValue46 of
          0: begin
            if Value=42 then begin
              FieldValue46 := 1;
            end;
          end;
          1: begin
            case Value of
              42: begin
              end;
              24: begin
                FieldValue46 := 2;
              end;
            else
              FieldValue46 := 0;
            end;
          end;
          2: begin
            case Value of
              65: begin
                FieldValue47 := 0;
                FieldValue46 := 3;
                FieldValue48 := 0;
                FieldValue49 := 0;
                if ApZmodemCheckStatus2(Arg4, 0) then begin
                  FieldValue46 := 6;
                end;
              end;
              67: begin
                FieldValue47 := 0;
                FieldValue46 := 4;
                FieldValue48 := 0;
                FieldValue49 := 0;
                if ApZmodemCheckStatus2(Arg4, 1) then begin
                  FieldValue46 := 6;
                end;
              end;
              66: begin
                FieldValue47 := 1;
                FieldValue46 := 5;
                FieldValue50 := 0;
                FieldValue51 := 0;
                if ApZmodemCheckStatus(Arg4) then begin
                  FieldValue46 := 6;
                end;
              end;
            else
              FieldValue46 := 0;
            end;
          end;
          3: begin
            if ApZmodemCheckStatus2(Arg4, 0) then begin
              FieldValue46 := 6;
            end;
          end;
          4: begin
            if ApZmodemCheckStatus2(Arg4, 1) then begin
              FieldValue46 := 6;
            end;
          end;
          5: begin
            if ApZmodemCheckStatus(Arg4) then begin
              FieldValue46 := 6;
            end;
          end;
        end;
        if FieldValue46=6 then begin
          ApMiscUpdateApMisc(9937);
          case FieldValue52 of
            9, 3, 10, 11: begin
              FieldCount25 := FieldCount26;
            end;
          end;
          FieldValue52 := FieldValue53;
          exit;
        end;
        if (PortStatus<>0) and (PortStatus<>9938) then begin
          exit;
        end;
      end;
    end;
  end;
end;


{ Dispatch on FieldValue54 and call ApZmodemSetStatus8, UpdateBlockCheck. }
function ApZmodemSetStatus9(Arg8: pointer; var Arg9; var Arg7; var Arg4): boolean;
var
  Num: byte;

begin
  with PView36(Arg8)^ do begin
    with PView35(FieldPtr17)^ do begin
      ApZmodemSetStatus9 := false;
      while CompArea5(FieldCount27)<>0 do begin
        if (FieldWord19=0) and (FieldValue54=0) then begin
          if FieldValue55<>0 then begin
            FieldCount28 := -1;
          end else begin
            FieldCount28 := 0;
          end;
        end;
        ApZmodemSetStatus8(Arg8, Num);
        if (FieldValue56<>0) or (FieldValue57<>0) then begin
          exit;
        end;
        if PortStatus=9902 then begin
          exit;
        end;
        UpdateBlockCheck(Arg8, Num);
        case FieldValue54 of
          0: begin
            case PortStatus of
              0: begin
                inc(FieldWord19);
                if FieldWord19>FieldWord16 then begin
                  CompArea6(FieldCount27, 19907);
                  inc(FieldWord17);
                  inc(FieldWord18);
                  ApZmodemSetStatus9 := true;
                  exit;
                end;
                TItems2(Arg9)[FieldWord19] := Num;
              end;
              9925, 9928, 9927, 9926: begin
                FieldValue54 := 1;
                FieldValue58 := 0;
                FieldWord20 := PortStatus;
              end;
              9902: begin
                exit;
              end;
            else
              inc(FieldWord19);
              if FieldWord19>FieldWord16 then begin
                CompArea6(FieldCount27, 19907);
                inc(FieldWord17);
                inc(FieldWord18);
                ApZmodemSetStatus9 := true;
                exit;
              end;
              TItems2(Arg9)[FieldWord19] := Num;
            end;
          end;
          1: begin
            inc(FieldValue58);
            if (FieldValue55<>0) and (FieldValue58=4) or (FieldValue55=0) and (FieldValue58=2) then begin
              if not VerifyBlockCheck(Arg8) then begin
                inc(FieldWord18);
                inc(FieldWord17);
                CompArea6(FieldCount27, 19915);
              end else begin
                ApMiscUpdateApMisc(FieldWord20);
              end;
              ApZmodemSetStatus9 := true;
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Update Temp9, Idx, FieldData11 and call FSplit. }
procedure ApZmodemUpdateApZmodem28(Arg4: pointer);
var
  Num: word;
  Temp5: string;  { TrimZeros result }
  Idx: integer;
  Num3: word;
  Temp6: TByteArray68;  { argument to FSplit }
  Temp7: TStr8;  { argument to FSplit }
  Temp8: TStr4;  { argument to FSplit }
  Temp9: TCharArray256 absolute Temp5;
  Value5: byte absolute Temp5;
  Value6: byte absolute Idx;

begin
  with PView38(Arg4)^ do begin
    with PView37(FieldPtr19)^ do begin
      Num := 1;
      while (PItems3(FieldPtr20)^[Num]<>#0) and (Num<255) do begin
        Temp9[Num] := PItems3(FieldPtr20)^[Num];
        inc(Num);
      end;
      Value5 := Num-1;
      for Idx := 1 to Value5 do begin
        if Temp9[Idx]='/' then begin
          Temp9[Idx] := chr(92);
        end;
        Temp9[Idx] := UpdateApmiApmo2(ord(Temp9[Idx]));
      end;
      FieldData11 := Temp5;
      if not FlagIsSet(FieldWord21, 2) then begin                     { Test the selected bits. }
        FSplit(FieldData11, Temp6, Temp7, Temp8);
        FieldData11 := ApmiApmoGetApmiApmo9(FieldText)+Temp7+Temp8;
      end;
      Idx := 1;
      inc(Num);
      while (PItems3(FieldPtr20)^[Num]<>#0) and ((PItems3(FieldPtr20)^[Num]<>' ') and (Idx<=255)) do begin
        Temp9[Idx] := PItems3(FieldPtr20)^[Num];
        inc(Idx);
        inc(Num);
      end;
      dec(Idx);
      Value5 := Value6;
      if Value5=0 then begin
        FieldCount29 := 0;
      end else begin
        val(Temp5, FieldCount29, Num3);                               { Read the number and return the error position. }
        if Num3<>0 then begin
          FieldCount29 := 0;
        end;
      end;
      FieldCount30 := FieldCount29;
      FieldCount31 := 0;
      Idx := 1;
      inc(Num);
      while (PItems3(FieldPtr20)^[Num]<>#0) and ((PItems3(FieldPtr20)^[Num]<>' ') and (Idx<=255)) do begin
        Temp9[Idx] := PItems3(FieldPtr20)^[Num];
        inc(Idx);
        inc(Num);
      end;
      dec(Idx);
      Value5 := Value6;
      Temp5 := TrimZeros(Temp5);
      if Value5=0 then begin
        FieldPtr18 := pointer(ApAbsPclGetApAbsPcl9);
      end else begin
        FieldPtr18 := pointer(OctalStr2Long(Temp5));
      end;
    end;
    Idx := 1;
    inc(Num);
    while (PItems3(FieldPtr20)^[Num]<>#0) and ((PItems3(FieldPtr20)^[Num]<>' ') and (Idx<=255)) do begin
      Temp9[Idx] := PItems3(FieldPtr20)^[Num];
      inc(Idx);
      inc(Num);
    end;
    dec(Idx);
    Value5 := Value6;
    if (Value5=0) or (ZmodArea4>0) then begin
      exit;
    end;
    Idx := 1;
    inc(Num);
    while (PItems3(FieldPtr20)^[Num]<>#0) and ((PItems3(FieldPtr20)^[Num]<>' ') and (Idx<=255)) do begin
      Temp9[Idx] := PItems3(FieldPtr20)^[Num];
      inc(Idx);
      inc(Num);
    end;
    dec(Idx);
    Value5 := Value6;
    if (Value5=0) or (ZmodArea4>0) then begin
      exit;
    end;
    Idx := 1;
    inc(Num);
    while (PItems3(FieldPtr20)^[Num]<>#0) and ((PItems3(FieldPtr20)^[Num]<>' ') and (Idx<=255)) do begin
      Temp9[Idx] := PItems3(FieldPtr20)^[Num];
      inc(Idx);
      inc(Num);
    end;
    dec(Idx);
    Value5 := Value6;
    if Value5<>0 then begin
      val(Temp5, ZmodArea4, Num3);                                    { Read the number and return the error position. }
      if Num3<>0 then begin
        ZmodArea4 := 0;
      end;
    end else begin
      exit;
    end;
    Idx := 1;
    inc(Num);
    while (PItems3(FieldPtr20)^[Num]<>#0) and ((PItems3(FieldPtr20)^[Num]<>' ') and (Idx<=255)) do begin
      Temp9[Idx] := PItems3(FieldPtr20)^[Num];
      inc(Idx);
      inc(Num);
    end;
  end;
  dec(Idx);
  Value5 := Value6;
  if Value5<>0 then begin
    val(Temp5, ZmodArea5, Num3);                                      { Read the number and return the error position. }
    if Num3<>0 then begin
      ZmodArea5 := 0;
    end;
  end;
end;


{ Associate a path with FieldData12. }
procedure ApZmodemAssignFile(Arg4: pointer);
label Branch;
var
  Num: word;
  Value2: boolean;
  Num4: longint;
  Temp10: TByteArray4;  { temp10 }
  Total2: longint;  { ApAbsPclUnpackDate result }
  Value7: byte;
  Flag: boolean;  { boolean for ApZmodemAssignFile }
  Total3: longint;  { argument to pointer }
  Total4: longint;  { total4 }

begin
  with PView40(Arg4)^ do begin
    with PView39(FieldPtr21)^ do begin
      ApMiscUpdateApMisc(0);
      Flag := FieldValue61 and 128=128;
      Value7 := FieldValue61 and 7;
      if FieldValue62<>0 then begin
        FieldValue63 := FieldValue63 or 3;
      end;
      FieldCh := FaxArea12;
      FaxArea12 := ApMiscGetApMisc3;
      assign(FieldData12, FieldText2);                                { Associate the file with its DOS name. }
      reset(FieldData12, 1);
      FaxArea12 := FieldCh;
      Num := ioresult;
      if (Num<>0) and (Num<>2) then begin
        CompArea6(FieldCount32, Num+0);
      end else begin
        Value2 := Num=0;
        if Value2 then begin
          Num4 := filesize(FieldData12);
          GetFTime(FieldValue59, Total2);                             { Read the packed file time. }
          Total2 := ApAbsPclUnpackDate(Total2);
        end;
        close(FieldData12);
        if ioresult=0 then begin
        end;
        if Value2 and ((FieldCount33>Num4) and (FieldValue63 and 3=3)) then begin
          Total3 := Num4;
          Total4 := Num4;
          FieldCount34 := Num4;
        end else begin
          FieldCount34 := 0;
          if Flag and not Value2 then begin
            ApMiscUpdateApMisc(9932);
            goto Branch;
          end;
          Total3 := 0;
          Total4 := 0;
          case Value7 of
            1: begin
              if Value2 and ((FieldCount35<=Total2) and (FieldCount33<=Num4)) then begin
                ApMiscUpdateApMisc(9933);
                goto Branch;
              end;
            end;
            3: begin
              if Value2 then begin
                Total3 := Num4;
              end;
            end;
            4: begin
            end;
            6: begin
              if Value2 and ((FieldCount35=Total2) and (FieldCount33=Num4)) then begin
                ApMiscUpdateApMisc(9933);
                goto Branch;
              end;
            end;
            7: begin
              if Value2 then begin
                ApMiscUpdateApMisc(9933);
                goto Branch;
              end;
            end;
            2, 5: begin
              if Value2 and (FieldCount35<=Total2) then begin
                ApMiscUpdateApMisc(9933);
                goto Branch;
              end;
            end;
          end;
        end;
        assign(FieldData12, FieldText2);                              { Associate the file with its DOS name. }
        if pointer(Total3)=nil then begin
          rewrite(FieldData12, 1);
        end else begin
          reset(FieldData12, 1);
          seek(FieldData12, Total3);
        end;
        Num := ioresult;
        if Num<>0 then begin
          CompArea6(FieldCount32, Num+0);
        end else begin
          FieldCount36 := Total4;
          FieldCount37 := Total4;
          FieldCount38 := Total4;
          FieldCount39 := FieldCount37+8192;
          FieldValue60 := 1;
          exit;
        end;
      end;
Branch:
      close(FieldData12);                                             { Release the file handle. }
    end;
  end;
  if ioresult<>0 then begin
  end;
end;


{ Write a block to FieldData13. }
procedure ApZmodemWriteBlock(Arg4: pointer);
var
  Num: word;
  Temp: word;  { temp }
  Num2: word;
  Addr: pointer;  { ApAbsPclPackDate result }
  Temp11: TByteArray4;  { temp11 }

begin
  with PView41(PPointer(Arg4)^)^ do begin
    if FieldValue64<>0 then begin
      Num := FieldCount40-FieldCount41;
      blockwrite(FieldData13, PByte(FieldPtr22)^, Num, Temp);         { Write the buffered data. }
      Num2 := ioresult;
      if (Num2<>0) or (Num<>Temp) then begin
        CompArea6(FieldCount42, Num2+0);
      end;
      if DgroArea128=0 then begin
        Addr := ApAbsPclPackDate(FieldCount43);
        SetFTime(FieldValue65, longint(Addr));
      end;
      close(FieldData13);
      if ioresult<>0 then begin                                       { Check the file operation. }
      end;
      FieldValue64 := 0;
    end;
  end;
end;


{ Update FieldWord23, FieldCount47 and call ApZmodemSetStatus2. }
procedure ApZmodemSetStatus4(Arg4: pointer);
var
  Num: TByteArray2;
  Value2: byte;

begin
  with PView43(Arg4)^ do begin
    with PView42(FieldPtr23)^ do begin
      Value2 := lo(FieldData14(Arg4, PByte(FieldPtr24)^, FieldWord22));
      if Value2<>0 then begin
        FieldWord23 := PortStatus;
        ApZmodemSetStatus2(Arg4);
        ApMiscUpdateApMisc(FieldWord23);
      end else begin
        inc(FieldCount44, FieldWord22);
        dec(FieldCount45, FieldWord22);
        inc(FieldCount46, FieldWord22);
        FieldCount47 := ElapsedTime(FieldData15);
      end;
    end;
  end;
end;


{ Update FieldValue66, FieldValue68, FieldValue69 and call PFields5. }
procedure ApZmodemSetStatus5(Arg4: pointer);

begin
  with PView45(Arg4)^ do begin
    with PView44(FieldPtr26)^ do begin
      PFields5(FieldPtr25)^.f := 1;
      FieldValue66 := 0;
      ResetStatus(Arg4);
      ShowFirstStatus(Arg4);
      NewTimer(FieldValue67, FieldWord24);                            { Start the timeout. }
      FlushInBuffer(longint(FieldPtr25));
    end;
    FieldValue68 := 1;
    FieldValue69 := 17;
    FieldValue70 := 0;
    FieldWord25 := 0;
  end;
  ApMiscUpdateApMisc(0);
end;


{ Write "Request file" and other text. }
function ApZmodemSetStatusFile(Arg4: pointer): byte;
label Branch2;
var
  Temp: TByteArray3;  { temp }
  Total: byte;  { argument to CompArea4View3 }
  Temp12: TFields3 absolute Temp;

begin
  with PView47(Arg4)^ do begin
    with PView46(FieldPtr28)^ do begin
      ApMiscUpdateApMisc(FieldWord32);
      if (FieldWord32<>9902) and GetApZmodem(Arg4) then begin
        ApMiscUpdateApMisc(9902);
        FieldValue75 := 33;
      end;
      { Test for timeout. }
      if (FieldValue71<>0) or TimerExpired(FieldData16) then begin
        ApAbsPclSetStatus5(Arg4, false, false);
        NewTimer(FieldValue72, FieldWord26);
        FieldValue71 := 0;
      end;
      if FieldValue75 in [19, 26, 29] then begin
        if CompArea5View4(FieldPtr27)<>0 then begin
          ApZmodemSetStatus3(Arg4);
          if PortStatus=9902 then begin
            FieldValue75 := 33;
          end;
        end else if TimerExpired(FieldData22) then begin
          ApMiscUpdateApMisc(2923);
        end else begin
          ApMiscUpdateApMisc(9938);
        end;
      end;
      case FieldValue75 of
        17: begin
          if ZmodArea9 then begin
            writeln(StdOutput, 'Request file');                       { Finish the output line. }
          end;
          FieldValue76 := 0;
          FieldCount53 := 0;
          FieldValue77 := 39;
          NewTimer(FieldValue78, word(DgroArea143));
          FieldValue75 := 18;
        end;
        18: begin
          if TimerExpired(FieldData22) then begin
            ProcessApZmodem(Arg4, FieldValue79);
            FieldValue75 := 19;
            FieldValue80 := 0;
            NewTimer(FieldValue78, FieldWord27);                      { Start the timeout. }
          end;
        end;
        22: begin
          if CompArea5View4(FieldPtr27)<>0 then begin
            CompArea4View3(FieldPtr27, Total);
            inc(FieldWord33);
            if FieldWord33=2 then begin
              FieldValue75 := 23;
            end;
          end else if TimerExpired(FieldData22) then begin
            inc(FieldWord28);
            inc(FieldWord29);
            if FieldWord29<FieldWord30 then begin
              FieldValue75 := 17;
            end else begin
              FieldValue75 := 35;
            end;
          end;
        end;
        23: begin
          if CompArea5View4(FieldPtr27)<>0 then begin
            if ApZmodemSetStatus9(Arg4, PByte(FieldPtr29)^, Temp12.f, Temp) then begin
              if PortStatus=9915 then begin
                FieldValue75 := 17;
              end else begin
                FieldValue75 := 21;
              end;
            end else if PortStatus=9902 then begin
              FieldValue75 := 33;
            end;
          end else if TimerExpired(FieldData22) then begin
            inc(FieldWord28);
            if FieldWord28<FieldWord30 then begin
              ProcessApZmodem(Arg4, 6);
              NewTimer(FieldValue78, FieldWord27);                    { Start the timeout. }
              FieldValue75 := 19;
              FieldValue80 := 0;
            end else begin
              FieldValue75 := 35;
            end;
          end;
        end;
        21: begin
          move(PByte(FieldPtr29)^, FieldValue81, 32);
          FieldFlag := FieldValue82 and 64=64;
          ProcessApZmodem(Arg4, 3);
          FieldValue75 := 19;
          NewTimer(FieldValue78, FieldWord27);                        { Start the timeout. }
        end;
        19: begin
          case PortStatus of
            9937: begin
              if ZmodArea9 then begin
                writeln(StdOutput, 'Wait file ');
              end;
              case FieldValue83 of
                0: begin
                  FieldValue75 := 17;
                end;
                4: begin
                  FieldValue84 := FieldValue82;
                  FieldValue85 := FieldValue86;
                  if FieldValue87=0 then begin
                    FieldValue88 := FieldValue89;
                  end;
                  if FieldValue88=0 then begin
                    FieldValue88 := 5;
                  end;
                  FieldValue75 := 20;
                  FieldWord28 := 0;
                  FieldWord34 := 0;
                  FieldValue90 := 0;
                  NewTimer(FieldValue78, FieldWord27);                { Start the timeout. }
                end;
                2: begin
                  FieldWord28 := 0;
                  FieldWord34 := 0;
                  FieldValue90 := 0;
                  NewTimer(FieldValue78, FieldWord27);
                  if FieldValue91<>0 then begin
                    FieldValue75 := 22;
                    FieldWord33 := 0;
                  end else begin
                    FieldValue75 := 23;
                  end;
                end;
                17: begin
                  FieldCount53 := DiskFree(0);
                  ProcessApZmodem(Arg4, 3);
                end;
                18: begin
                  ProcessApZmodem(Arg4, 6);
                end;
                15, 8: begin
                  FieldValue75 := 31;
                  FieldWord28 := 0;
                end;
              end;
              NewTimer(FieldValue78, FieldWord27);                    { Start the timeout. }
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(FieldWord28);
              if FieldWord28<FieldWord30 then begin
                FieldValue75 := 17;
              end else begin
                CompArea6View5(FieldPtr27, 19934);
                FieldValue75 := 35;
              end;
            end;
          end;
        end;
        20: begin
          if CompArea5View4(FieldPtr27)<>0 then begin
            if ApZmodemSetStatus9(Arg4, PByte(FieldPtr29)^, Temp12.f, Temp) then begin
              if PortStatus=9915 then begin
                FieldValue75 := 17;
              end else begin
                FieldValue75 := 25;
              end;
            end else if PortStatus=9902 then begin
              FieldValue75 := 33;
            end;
          end else if TimerExpired(FieldData22) then begin
            inc(FieldWord28);
            if FieldWord28<FieldWord30 then begin
              ProcessApZmodem(Arg4, 6);
              NewTimer(FieldValue78, FieldWord27);                    { Start the timeout. }
            end else begin
              FieldValue75 := 35;
            end;
          end;
        end;
        25: begin
          if ZmodArea9 then begin
            writeln(StdOutput, 'Start file');
          end;
          ApZmodemUpdateApZmodem28(Arg4);
          FieldData17(Arg4, 0);
          if FieldData18(Arg4)=0 then begin
            FieldValue79 := 5;
            FieldData17(Arg4, 3);
            FieldValue75 := 17;
            ApMiscUpdateApMisc(9933);
            FieldValue71 := 1;
            goto Branch2;
          end;
          FieldData19(Arg4);
          case PortStatus mod 10000 of
            0: begin
            end;
            9933, 9932: begin
              FieldValue79 := 5;
              FieldData17(Arg4, 3);
              FieldValue75 := 17;
              FieldValue71 := 1;
              goto Branch2;
            end;
          else
            FieldWord32 := PortStatus;
            ApZmodemSetStatus2(Arg4);
            ApMiscUpdateApMisc(FieldWord32);
            FieldValue75 := 33;
            goto Branch2;
          end;
          FieldValue75 := 24;
          FieldValue71 := 1;
          FieldValue92 := 1;
        end;
        24: begin
          if ZmodArea9 then begin
            writeln(StdOutput, 'Synchronize');                        { Finish the output line. }
          end;
          FlushInBuffer(longint(FieldPtr27));
          NewTimer(FieldValue78, FieldWord27);
          FieldCount53 := FieldCount48;
          ProcessApZmodem(Arg4, 9);
          FieldCount49 := FieldCount50-FieldCount48;
          FieldCount51 := FieldCount48;
          if FieldValue92<>0 then begin
            FieldValue92 := 0;
            NewTimer(FieldValue73, 1);                                { Start the timeout. }
          end;
          FieldValue75 := 26;
          FieldValue80 := 0;
        end;
        26: begin
          case PortStatus of
            9937: begin
              case FieldValue83 of
                10: begin
                  if FieldCount48<>FieldCount54 then begin
                    inc(FieldWord28);
                    inc(FieldWord29);
                    if FieldWord28>ZmodArea7 then begin
                      ApZmodemSetStatus2(Arg4);
                      CompArea6View5(FieldPtr27, 9920);
                      FieldValue75 := 33;
                      goto Branch2;
                    end;
                    ApZmodemStartTimer(Arg4);
                    FieldValue75 := 24;
                  end else begin
                    FieldWord28 := 0;
                    FieldValue75 := 27;
                    FieldWord34 := 0;
                    FieldValue90 := 0;
                    NewTimer(FieldValue78, FieldWord27);              { Start the timeout. }
                  end;
                end;
                6: begin
                  FieldCount52 := ElapsedTime(FieldData20);
                  inc(FieldWord29);
                  inc(FieldWord28);
                  if FieldWord28>ZmodArea7 then begin
                    ApZmodemSetStatus2(Arg4);
                    CompArea6View5(FieldPtr27, 9920);
                    FieldValue75 := 33;
                  end else begin
                    FieldValue75 := 24;
                  end;
                end;
                4: begin
                  FieldValue75 := 24;
                end;
                11: begin
                  PFields6(FieldPtr28)^.f := 1;
                  FieldCount52 := ElapsedTime(FieldData20);
                  ApMiscUpdateApMisc(9908);
                  FieldValue75 := 30;
                end;
              else
                inc(FieldWord29);
                inc(FieldWord28);
                if FieldWord28>ZmodArea7 then begin
                  ApZmodemSetStatus2(Arg4);
                  CompArea6View5(FieldPtr27, 9920);
                  FieldValue75 := 33;
                  goto Branch2;
                end;
                ApZmodemStartTimer(Arg4);
                FieldValue75 := 24;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              if ZmodArea9 then begin
                writeln(StdOutput, 'Request file');                   { Finish the output line. }
              end;
              inc(FieldWord28);
              inc(FieldWord29);
              if FieldWord28>FieldWord30 then begin
                CompArea6View5(FieldPtr27, 9934);
                FieldValue75 := 33;
              end else begin
                FieldValue75 := 24;
              end;
            end;
          end;
        end;
        27: begin
          if CompArea5View4(FieldPtr27)<>0 then begin
            NewTimer(FieldValue78, FieldWord27);                      { Start the timeout. }
            if ZmodArea2<>0 then begin
              if ZmodArea9 then begin
                writeln(StdOutput, 'Skip file');
              end;
              FieldValue79 := 5;
              FieldData17(Arg4, 3);
              FieldValue75 := 17;
              FieldData21(Arg4);
              ZmodArea2 := 0;
              FlushInBuffer(longint(FieldPtr27));
              goto Branch2;
            end else if ApZmodemSetStatus9(Arg4, PByte(FieldPtr29)^, Temp12.f, Temp) then begin
              if ZmodArea9 then begin
                writeln(StdOutput, 'Received block');                 { Finish the output line. }
              end;
              FieldWord32 := PortStatus;
              case PortStatus of
                9902: begin
                  FieldValue75 := 33;
                end;
                9926: begin
                  ApZmodemSetStatus4(Arg4);
                  if PortStatus=0 then begin
                    FieldCount53 := FieldCount48;
                    ProcessApZmodem(Arg4, 3);
                    FieldValue75 := 26;
                    FieldValue80 := 0;
                  end else begin
                    FieldValue75 := 33;
                  end;
                end;
                9927: begin
                  ApZmodemSetStatus4(Arg4);
                  if PortStatus=0 then begin
                    FieldCount53 := FieldCount48;
                    ProcessApZmodem(Arg4, 3);
                  end else begin
                    FieldValue75 := 33;
                  end;
                end;
                9928: begin
                  ApZmodemSetStatus4(Arg4);
                  if PortStatus<>0 then begin
                    FieldValue75 := 33;
                  end;
                end;
                9925: begin
                  ApZmodemSetStatus4(Arg4);
                  if PortStatus=0 then begin
                    FieldValue75 := 29;
                    FieldValue80 := 0;
                    FieldWord28 := 0;
                  end else begin
                    FieldValue75 := 33;
                  end;
                end;
              else
                if FieldWord28<ZmodArea7 then begin
                  ApZmodemStartTimer(Arg4);
                  FieldValue75 := 24;
                end else begin
                  CompArea6View5(FieldPtr27, 9929);
                  FieldValue75 := 33;
                end;
              end;
              if PortStatus<>0 then begin
                ApMiscUpdateApMisc(FieldWord32);
              end;
              FieldValue71 := 1;
              FieldWord34 := 0;
              FieldValue90 := 0;
            end else if PortStatus=9902 then begin
              FieldValue75 := 33;
            end;
          end else if TimerExpired(FieldData22) then begin
            inc(FieldWord28);
            if FieldWord28<ZmodArea7 then begin
              ApZmodemStartTimer(Arg4);
              inc(FieldWord29);
              inc(FieldWord28);
              FieldValue75 := 24;
            end else begin
              FieldValue75 := 33;
            end;
          end;
        end;
        29: begin
          case PortStatus of
            9937: begin
              if FieldValue83 in [11] then begin
                PFields6(FieldPtr28)^.f := 1;
                FieldCount52 := ElapsedTime(FieldData20);
                ApMiscUpdateApMisc(9908);
                ApAbsPclSetStatus5(Arg4, false, false);
                FieldWord32 := PortStatus;
                FieldData21(Arg4);
                ApMiscUpdateApMisc(FieldWord32);
                if PortStatus=9908 then begin
                  FieldData17(Arg4, 1);
                end else begin
                  FieldData17(Arg4, 2);
                end;
                FieldValue75 := 17;
              end else begin
                inc(FieldWord29);
                inc(FieldWord28);
                if FieldWord28>ZmodArea7 then begin
                  ApZmodemSetStatus2(Arg4);
                  CompArea6View5(FieldPtr27, 9920);
                  FieldValue75 := 33;
                  goto Branch2;
                end;
                ApZmodemStartTimer(Arg4);
                FieldValue75 := 24;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(FieldWord28);
              inc(FieldWord29);
              if FieldWord28>FieldWord30 then begin
                CompArea6View5(FieldPtr27, 9934);
                FieldValue75 := 33;
              end else begin
                FieldValue75 := 24;
              end;
            end;
          end;
        end;
        30: begin
          if FieldCount48=FieldCount54 then begin
            if ZmodArea9 then begin
              writeln(StdOutput, 'End of file');                      { Finish the output line. }
            end;
            FieldData21(Arg4);
            ApMiscUpdateApMisc(FieldWord32);
            if PortStatus=9908 then begin
              FieldData17(Arg4, 1);
            end else begin
              FieldData17(Arg4, 2);
            end;
            FieldValue75 := 17;
          end else begin
            FieldValue75 := 24;
          end;
        end;
        31: begin
          FieldCount53 := FieldCount48;
          if FidoArea11<>0 then begin
            ProcessApZmodem(Arg4, 8);
          end;
          FieldValue75 := 32;
          NewTimer(FieldValue78, FieldWord35);                        { Start the timeout. }
          FieldValue93 := 0;
        end;
        32: begin
          if CompArea5View4(FieldPtr27)<>0 then begin
            CompArea4View3(FieldPtr27, Total);
            if Total=79 then begin
              inc(FieldValue93);
              if FieldValue93=2 then begin
                FieldValue75 := 35;
              end;
            end;
          end else if TimerExpired(FieldData22) then begin
            inc(FieldWord28);
            if FieldValue94>FieldWord28 then begin
              FieldValue75 := 31;
            end else begin
              FieldValue75 := 35;
            end;
          end;
        end;
        33: begin
          if ZmodArea9 then begin
            writeln(StdOutput, 'Receive error');                      { Finish the output line. }
          end;
          if FieldValue74<>0 then begin
            FieldWord32 := PortStatus;
            FieldData21(Arg4);
            ApMiscUpdateApMisc(FieldWord32);
            FieldData17(Arg4, 2);
          end;
          FieldValue75 := 35;
          if OutBuffUsed(longint(FieldPtr27))>0 then begin
            NewTimer(FieldValue78, FieldWord31);                      { Start the timeout. }
            FieldValue75 := 34;
          end else begin
            FieldValue75 := 35;
          end;
        end;
        34: begin
          if (OutBuffUsed(longint(FieldPtr27))=0) or TimerExpired(FieldData22) then begin
            FieldValue75 := 35;
          end;
        end;
        35: begin
          ShowLastStatus(Arg4);
          FlushInBuffer(longint(FieldPtr27));
          PFields5(FieldPtr27)^.f := 0;
          FieldValue75 := 36;
        end;
      end;
    end;
Branch2:
    case FieldValue75 of
      17, 21, 23, 22, 24, 25, 28, 30, 31, 33, 35: begin
        ApZmodemSetStatusFile := 0;
      end;
      32, 18, 34, 19, 20, 26, 27, 29: begin
        ApZmodemSetStatusFile := 1;
      end;
      36: begin
        ApZmodemSetStatusFile := 2;
      end;
    end;
    if (PortStatus=9937) or (PortStatus=9938) then begin
      ApMiscUpdateApMisc(0);
    end;
    if FieldValue80=6 then begin
      FieldValue80 := 0;
    end;
    FieldWord32 := PortStatus;
  end;
end;


{ Call ApZmodemSetStatus5 and FieldData23. }
procedure ApZmodemCheckStatus3(Arg4: pointer);
var
  Value: byte;
  Total: TByteArray4;  { total }

begin
  with PView48(PPointer(Arg4)^)^ do begin
    ApZmodemSetStatus5(Arg4);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      Value := ApZmodemSetStatusFile(Arg4);
      if Value=1 then begin
        FieldData23(Arg4);
      end;
    until Value=2;
  end;
end;


{ Dispatch on Arg4 and call FaxCArea30. }
procedure ApZmodemUpdateApZmodem29(Arg6: pointer; Arg4: byte);
var
  Value: byte;
  Num: byte;

begin
  with PView50(Arg6)^ do begin
    with PView49(FieldPtr30)^ do begin
      if (FieldValue95<>0) and (Arg4 and 96=0) then begin
        FaxCArea30(FieldCount55, 24);
        FieldValue96 := Arg4 xor 64;
      end else if Arg4 and 17=0 then begin
        FieldValue96 := Arg4;
      end else begin
        Value := Arg4 and 127;
        Num := FieldValue96 and 127;
        case Arg4 of
          17, 19, 16, 145, 147, 144, 24: begin
            FaxCArea30(FieldCount55, 24);
            FieldValue96 := Arg4 xor 64;
          end;
        else
          if (Value=13) and (Num=64) then begin
            FaxCArea30(FieldCount55, 24);
            FieldValue96 := Arg4 xor 64;
          end else begin
            FieldValue96 := Arg4;
          end;
        end;
      end;
      FaxCArea30(FieldCount55, FieldValue96);
    end;
  end;
end;


{ Update FieldValue97, FieldCount57, FieldValue99 and call FaxCArea30. }
procedure ProcessApZmodem2(Arg6: pointer; Arg4: byte);
var
  Num: word;

begin
  with PView52(Arg6)^ do begin
    with PView51(FieldPtr31)^ do begin
      FieldValue97 := FieldValue98;
      FaxCArea30(FieldCount56, 42);
      FaxCArea30(FieldCount56, 24);
      if FieldValue97<>0 then begin
        ApZmodemUpdateApZmodem29(Arg6, 67);
        FieldCount57 := -1;
      end else begin
        ApZmodemUpdateApZmodem29(Arg6, 65);
        FieldCount57 := 0;
      end;
    end;
    ApZmodemUpdateApZmodem29(Arg6, Arg4);
    UpdateBlockCheck(Arg6, Arg4);
    for Num := 0 to 3 do begin
      ApZmodemUpdateApZmodem29(Arg6, FieldData24[Num]);
      UpdateBlockCheck(Arg6, FieldData24[Num]);
    end;
    SendBlockCheck(Arg6);
    FieldValue99 := Arg4;
  end;
end;


{ Dispatch on Arg4. }
function ApZmodemGetApZmodem7(Arg6: pointer; Arg4: char): TStr2;
var
  Value: byte;
  Num: byte;

begin
  with PView54(Arg6)^ do begin
    with PView53(FieldPtr32)^ do begin
      if (FieldValue101<>0) and (ord(Arg4) and 96=0) then begin
        ApZmodemGetApZmodem7 := #24+chr(ord(Arg4) xor 64);
        exit;
      end else if ord(Arg4) and 17=0 then begin
        FieldCh2 := Arg4;
      end else begin
        Value := ord(Arg4) and 127;
        Num := ord(FieldCh2) and 127;
        case Arg4 of
          #17, #19, #16, #145, #147, #144, #24: begin
            FieldCh2 := char(ord(Arg4) xor 64);
            ApZmodemGetApZmodem7 := #24+FieldCh2;
            exit;
          end;
        else
          if (Value=13) and (Num=64) then begin
            FieldCh2 := char(ord(Arg4) xor 64);
            ApZmodemGetApZmodem7 := #24+FieldCh2;
            exit;
          end else begin
            FieldCh2 := Arg4;
          end;
        end;
      end;
      ApZmodemGetApZmodem7 := FieldCh2;
    end;
  end;
end;


{ Update FieldValue103, FieldCount58, FieldWord36 and call UpdateBlockCheck. }
procedure ApZmodemCopyData(Arg5: pointer; var Arg6; Arg4: word);
var
  Num: word;
  Total: TStr2;  { ApZmodemGetApZmodem7 result }
  Temp13: TFields3 absolute Total;
  Value8: byte absolute Total;

begin
  with PView56(Arg5)^ do begin
    with PView55(FieldPtr33)^ do begin
      if FieldValue102<>0 then begin
        FieldValue103 := 1;
        FieldCount58 := -1;
      end else begin
        FieldValue103 := 0;
        FieldCount58 := 0;
      end;
      if Arg4>0 then begin
        FieldWord36 := 1;
        Num := 1;
        repeat
          Total := ApZmodemGetApZmodem7(Arg5, char(TItems2(Arg6)[Num]));
          UpdateBlockCheck(Arg5, TItems2(Arg6)[Num]);
          { Copy the data to the destination. }
          move(Temp13.f, PItems2(FieldCount59)^[FieldWord36], Value8);
          inc(Num);
          inc(FieldWord36, Value8);
        until Num>Arg4;
        dec(FieldWord36);
      end else begin
        FieldWord36 := 0;
      end;
    end;
  end;
end;


{ Call ApComUpdateApCom12 and UpdateBlockCheck. }
procedure SetApZmodem3(Arg4: pointer);
var
  Num: TByteArray2;

begin
  with PView58(Arg4)^ do begin
    with PView57(FieldPtr34)^ do begin
      if FieldWord37<>0 then begin
        ApComUpdateApCom12(pointer(FieldCount60), PByte(FieldPtr35)^, FieldWord37, Num);
      end;
      UpdateBlockCheck(Arg4, FieldValue105);
      FaxCArea30(FieldCount60, 24);
      FaxCArea30(FieldCount60, FieldValue105);
      SendBlockCheck(Arg4);
      if FieldValue105=107 then begin
        FaxCArea30(FieldCount60, 17);
      end;
      inc(FieldCount61, FieldWord38);
      inc(FieldCount62, FieldWord38);
      dec(FieldCount63, FieldWord38);
      FieldValue104 := 1;
    end;
  end;
end;


{ Update FieldWord39, FieldFlag2, FieldValue106. }
procedure ApZmodemUpdateApZmodem30(Arg4: pointer);

begin
  with PView60(Arg4)^ do begin
    with PView59(FieldPtr36)^ do begin
      FieldWord39 := FieldValue107+FieldValue108 shl 8;
      FieldFlag2 := FieldValue109 and 32=32;
      if FieldFlag2 then begin
        FieldValue106 := 4;
      end else begin
        FieldValue106 := 3;
      end;
    end;
    FieldFlag3 := FieldValue109 and 64=64;
  end;
end;


{ Update FieldData25, Temp17, Temp19 and call fillchar. }
procedure ApZmodemClearApZmodem2(Arg4: pointer);
var
  Num: word;
  Temp14: TByteArray68;  { argument to FSplit }
  Temp15: TStr8;  { argument to FSplit }
  Temp16: TStr4;  { argument to FSplit }
  Temp17: string;  { argument to str }
  Temp18: TStr100;  { argument to str }
  Value9: byte;
  Value10: byte absolute Temp17;
  Temp19: TByteArray256 absolute Temp17;
  Temp20: TFields3 absolute Temp17;

begin
  with PView62(Arg4)^ do begin
    with PView61(FieldPtr38)^ do begin
      fillchar(PByte(FieldPtr39)^, 1024, 0);                          { Initialise the work area. }
      FieldData25 := UpdateApmiApmo4(FieldData25);
      FSplit(FieldData25, Temp14, Temp15, Temp16);
      if FlagIsSet(FieldWord40, 1) then begin
        Temp17 := FieldData25;
      end else begin
        Temp17 := Temp15+Temp16;
      end;
      Value9 := Value10;
      for Num := 1 to Value9 do begin
        Temp19[Num] := byte(LoCase(char(Temp19[Num])));
        if Temp19[Num]=92 then begin
          Temp19[Num] := 47;
        end;
      end;
      move(Temp20.f, PByte(FieldPtr39)^, Value9);                     { Copy the data to the destination. }
      str(FieldCount64, Temp17);
      move(Temp20.f, PItems2(FieldPtr39)^[Value9+1+1], Value10);
      inc(Value9, Value10+1);
      if FieldPtr37<>nil then begin
        Temp17 := ' '+OctalStr(ApAbsPclUnpackDate(longint(FieldPtr37)));
        move(Temp20.f, PItems2(FieldPtr39)^[Value9+1], Value10);
        Value9 := Value9+Value10;
      end;
      if ZmodArea5>0 then begin
        str(ZmodArea4, Temp17);                                       { Convert the number to text. }
        str(ZmodArea5, Temp18);
        Temp17 := ' 0 0 '+Temp17+' '+Temp18;
      end else begin
        Temp17 := ' 0 0';
      end;
      move(Temp20.f, PItems2(FieldPtr39)^[Value9+1], Value10);
      inc(Value9, Value10+1);
      FieldWord41 := Value9;
      FieldCount65 := FieldCount64;
      FieldCount66 := 0;
      FieldValue110 := 1;
    end;
  end;
end;


{ Update FieldValue111, FieldWord42, FieldValue114 and call PFields5. }
procedure ApZmodemSetStatus6(Arg4: pointer);

begin
  with PView64(Arg4)^ do begin
    with PView63(FieldPtr41)^ do begin
      FieldValue111 := 1;
      FieldWord42 := 0;
      PFields5(FieldPtr40)^.f := 1;
      FieldValue114 := 0;
      ResetStatus(Arg4);
      ShowFirstStatus(Arg4);
      NewTimer(FieldValue112, FieldWord43);                           { Start the timeout. }
      FieldValue113 := 0;
    end;
    FieldValue115 := 0;
    FieldValue116 := 0;
    FieldValue117 := 0;
    FieldWord44 := 0;
  end;
  ApMiscUpdateApMisc(0);
end;


{ Write "Skip file" and other text. }
function ApZmodemSetStatusFile2(Arg4: pointer): byte;
label Branch3;
var
  Total: longint;  { ApAbsPclReadBlock result }
  Num4: word;

begin
  with PView66(Arg4)^ do begin
    with PView65(FieldPtr43)^ do begin
      ApMiscUpdateApMisc(FieldWord52);
      if (PortStatus<>9902) and GetApZmodem(Arg4) then begin
        ApMiscUpdateApMisc(9902);
        FieldValue121 := 14;
      end;
      { Test for timeout. }
      if (FieldValue118<>0) or TimerExpired(FieldData26) then begin
        if FieldValue122<>0 then begin
          FieldCount67 := ElapsedTime(FieldData27);
        end;
        ApAbsPclSetStatus5(Arg4, false, false);
        if FieldValue121=10 then begin
          Num4 := ZmodArea6;
        end else begin
          Num4 := FieldWord45;
        end;
        NewTimer(FieldValue119, Num4);                                { Start the timeout. }
        FieldValue118 := 0;
      end;
      case FieldValue121 of
        1, 4, 11, 13, 7, 8: begin
          if CompArea5View4(FieldPtr42)<>0 then begin
            ApZmodemSetStatus3(Arg4);
            if PortStatus=9902 then begin
              FieldValue121 := 14;
            end;
          end else if TimerExpired(FieldData33) then begin
            ApMiscUpdateApMisc(2923);
          end else begin
            ApMiscUpdateApMisc(9938);
          end;
        end;
      end;
      case FieldValue121 of
        0: begin
          FieldValue123 := 0;
          move(ZmodemReceive, FieldValue124, 4);                        { Copy the data to the destination. }
          ApZmodemStartTimer(Arg4);
          fillchar(FieldValue124, 32, 0);
          FieldCount73 := 0;
          ProcessApZmodem(Arg4, 0);
          FieldWord46 := 0;
          NewTimer(FieldValue125, FieldWord47);
          FieldValue121 := 1;
          FieldValue126 := 0;
        end;
        1: begin
          case PortStatus of
            9937: begin
              case FieldValue127 of
                1: begin
                  ApZmodemUpdateApZmodem30(Arg4);
                  FieldValue121 := 2;
                end;
                14: begin
                  FieldCount73 := FieldCount74;
                  ProcessApZmodem(Arg4, 3);
                end;
                18: begin
                  ProcessApZmodem(Arg4, 6);
                end;
                0: begin
                end;
              else
                ProcessApZmodem(Arg4, 6);
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(FieldWord46);
              inc(FieldWord48);
              if FieldWord46>FieldWord49 then begin
                CompArea6View5(FieldPtr42, 9934);
                FieldValue121 := 14;
              end else begin
                ProcessApZmodem(Arg4, 0);
                NewTimer(FieldValue125, FieldWord47);                 { Start the timeout. }
              end;
            end;
          end;
        end;
        2: begin
          if FieldData28(Arg4, FieldData29)=0 then begin
            FieldValue121 := 12;
            goto Branch3;
          end else begin
            FieldValue128 := 1;
          end;
          FieldData29 := UpdateApmiApmo4(FieldData29);
          FieldData30(Arg4, 4);
          FieldData31(Arg4);
          if PortStatus<>0 then begin
            ApZmodemSetStatus2(Arg4);
            FieldValue121 := 14;
            goto Branch3;
          end;
          NewTimer(FieldValue120, 1);                                 { Start the timeout. }
          FieldValue122 := 1;
          FieldCount73 := 0;
          FieldValue129 := FieldValue130;
          if FieldValue131<>0 then begin
            FieldValue132 := 3;
          end;
          ApZmodemClearApZmodem2(Arg4);
          FieldValue118 := 1;
          FieldValue121 := 3;
        end;
        3: begin
          ProcessApZmodem2(Arg4, 4);
          FieldValue133 := 107;
          ApZmodemCopyData(Arg4, PByte(FieldPtr44)^, FieldWord53);
          SetApZmodem3(Arg4);
          FieldCount68 := 0;
          FieldCount69 := 0;
          FieldWord46 := 0;
          NewTimer(FieldValue125, FieldWord47);                       { Start the timeout. }
          FieldValue121 := 4;
          FieldValue126 := 0;
        end;
        4: begin
          case PortStatus of
            9937: begin
              case FieldValue127 of
                1: begin
                end;
                13: begin
                  Total := ApAbsPclReadBlock(Arg4, FieldData29, nil);
                  if PortStatus=0 then begin
                    FieldCount73 := Total;
                    ProcessApZmodem(Arg4, 13);
                  end else begin
                    FieldValue121 := 14;
                  end;
                end;
                5: begin
                  if ZmodArea9 then begin
                    writeln(StdOutput, 'Skip file');                  { Finish the output line. }
                  end;
                  ApMiscUpdateApMisc(9930);
                  ApAbsPclSetStatus5(Arg4, false, false);
                  ApMiscUpdateApMisc(0);
                  ApAbsPclCloseFile(Arg4);
                  FieldData30(Arg4, 7);
                  FieldValue121 := 2;
                end;
                9: begin
                  if ZmodArea9 then begin
                    writeln(StdOutput, 'Position');                   { Finish the output line. }
                  end;
                  FieldCount70 := FieldCount74;
                  FieldCount68 := FieldCount70;
                  FieldCount71 := FieldCount70;
                  FieldCount69 := FieldCount72-FieldCount68;
                  FieldValue121 := 5;
                end;
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(FieldWord46);
              inc(FieldWord48);
              if FieldWord46>FieldWord49 then begin
                CompArea6View5(FieldPtr42, 2923);
                FieldValue121 := 14;
              end else begin
                ProcessApZmodem2(Arg4, 4);
                SetApZmodem3(Arg4);
                NewTimer(FieldValue125, FieldWord47);                 { Start the timeout. }
              end;
            end;
          end;
        end;
        5: begin
          if ZmodArea9 then begin
            writeln(StdOutput, 'Start transmit');
          end;
          FieldWord54 := 0;
          FieldWord46 := 0;
          FieldCount73 := FieldCount70;
          ProcessApZmodem2(Arg4, 10);
          FieldValue121 := 6;
        end;
        6: begin
          if FieldValue134<>0 then begin
            inc(FieldWord55);
            if FieldWord55>4 then begin
              FieldValue134 := 0;
              if DgroArea134View[FieldData34]>FieldWord50 then begin
                FieldWord50 := DgroArea134View[FieldData34];
              end;
            end;
          end;
          FieldWord53 := FieldWord50;
          FieldValue135 := lo(FieldData32(Arg4, PByte(FieldPtr44)^, FieldWord53));
          if PortStatus<>0 then begin
            FieldWord52 := PortStatus;
            ApZmodemSetStatus2(Arg4);
            ApMiscUpdateApMisc(FieldWord52);
            FieldValue121 := 14;
            goto Branch3;
          end;
          if FieldWord56<>0 then begin
            inc(FieldWord54, FieldWord53);
          end;
          if FieldValue135<>0 then begin
            FieldValue133 := 104;
          end else if (FieldWord56<>0) and (FieldWord54>=FieldWord56) then begin
            FieldValue133 := 107;
          end else begin
            FieldValue133 := 105;
          end;
          ApZmodemCopyData(Arg4, PByte(FieldPtr44)^, FieldWord53);
          FieldValue121 := 7;
          NewTimer(FieldValue125, FieldWord51);                       { Start the timeout. }
          FieldWord46 := 0;
        end;
        7: begin
          case PortStatus of
            9938: begin
              if (EngArea3<>0) or (FieldWord57+30<OutBuffFree(longint(FieldPtr42))) then begin
                if ZmodArea9 then begin
                  writeln(StdOutput, 'Transmit block');
                end;
                SetApZmodem3(Arg4);
                if FieldValue135<>0 then begin
                  FieldValue121 := 9;
                  FieldWord46 := 0;
                end else if FieldValue133=107 then begin
                  NewTimer(FieldValue125, FieldWord51);               { Start the timeout. }
                  FieldValue121 := 8;
                end else begin
                  FieldValue121 := 6;
                end;
                FieldValue118 := 1;
              end;
            end;
            9937: begin
              case FieldValue127 of
                16, 7: begin
                  CompArea6View5(FieldPtr42, 9902);
                  FieldValue121 := 14;
                end;
                9: begin
                  if ZmodArea9 then begin
                    writeln(StdOutput, 'Position');                   { Finish the output line. }
                  end;
                  inc(FieldWord48);
                  FieldCount70 := FieldCount74;
                  FieldCount68 := FieldCount70;
                  FieldCount69 := FieldCount72-FieldCount68;
                  if FieldWord50>256 then begin
                    FieldWord50 := FieldWord50 shr 1;
                  end;
                  FieldValue134 := 1;
                  FieldWord55 := 0;
                  FlushOutBuffer(longint(FieldPtr42));
                  FieldValue121 := 5;
                end;
                3: begin
                end;
                5, 1: begin
                  if ZmodArea9 then begin
                    writeln(StdOutput, 'Skip file');                  { Finish the output line. }
                  end;
                  FieldValue121 := 11;
                end;
              else
                if ZmodArea9 then begin
                  writeln(StdOutput, 'ZNak');
                end;
                ProcessApZmodem2(Arg4, 6);
              end;
            end;
            9915: begin
              ProcessApZmodem2(Arg4, 6);
            end;
            2923: begin
              if TimerExpired(FieldData33) then begin                 { Test for timeout. }
                CompArea6View5(FieldPtr42, 2921);
                FieldValue121 := 14;
              end;
            end;
          end;
        end;
        8: begin
          case PortStatus of
            9937: begin
              case FieldValue127 of
                16, 7: begin
                  CompArea6View5(FieldPtr42, 9902);
                  FieldValue121 := 14;
                end;
                3: begin
                  FieldValue121 := 5;
                end;
                9: begin
                  FieldCount70 := FieldCount74;
                  FieldCount68 := FieldCount70;
                  FieldCount69 := FieldCount72-FieldCount68;
                  inc(FieldWord48);
                  if FieldWord50>256 then begin
                    FieldWord50 := FieldWord50 shr 1;
                  end;
                  FieldValue134 := 1;
                  FieldWord55 := 0;
                  FlushOutBuffer(longint(FieldPtr42));
                  FieldValue121 := 5;
                end;
              else
                ProcessApZmodem2(Arg4, 6);
              end;
            end;
            9915, 2923: begin
              inc(FieldWord48);
              if FieldWord46>ZmodArea7 then begin
                FieldValue121 := 14;
              end else begin
                FieldValue121 := 5;
              end;
            end;
          end;
        end;
        9: begin
          FieldCount73 := FieldCount70;
          ProcessApZmodem2(Arg4, 11);
          NewTimer(FieldValue125, FieldWord51);                       { Start the timeout. }
          FieldValue121 := 10;
          NewTimer(FieldValue119, ZmodArea6);
        end;
        10: begin
          if OutBuffUsed(longint(FieldPtr42))=0 then begin
            FieldValue121 := 11;
            FieldValue126 := 0;
            NewTimer(FieldValue125, FieldWord58);
          end else if TimerExpired(FieldData33) then begin
            ApMiscUpdateApMisc(2923);
            FieldValue121 := 14;
          end;
        end;
        11: begin
          case PortStatus of
            9937: begin
              case FieldValue127 of
                16, 7: begin
                  CompArea6View5(FieldPtr42, 9902);
                  FieldValue121 := 14;
                end;
                9: begin
                  FieldCount70 := FieldCount74;
                  FieldCount68 := FieldCount70;
                  FieldCount69 := FieldCount72-FieldCount68;
                  if FieldWord50>256 then begin
                    FieldWord50 := FieldWord50 shr 1;
                  end;
                  FieldValue134 := 1;
                  FieldWord55 := 0;
                  FlushOutBuffer(longint(FieldPtr42));
                  FieldValue121 := 5;
                end;
                3: begin
                end;
                5, 1: begin
                  ApAbsPclCloseFile(Arg4);
                  ApMiscUpdateApMisc(0);
                  FieldData30(Arg4, 5);
                  FieldValue121 := 2;
                end;
              else
                ProcessApZmodem2(Arg4, 6);
              end;
            end;
            9938: begin
            end;
            9915, 2923: begin
              inc(FieldWord46);
              inc(FieldWord48);
              if FieldWord46>ZmodArea7 then begin
                FieldValue121 := 14;
              end else begin
                FieldValue121 := 9;
              end;
            end;
          end;
        end;
        12: begin
          FieldCount73 := FieldCount70;
          if ExtPArea23<>0 then begin
            ProcessApZmodem(Arg4, 8);
            NewTimer(FieldValue125, FieldWord58);                     { Start the timeout. }
          end;
          FieldWord46 := 0;
          FieldValue121 := 13;
          FieldValue126 := 0;
        end;
        13: begin
          if ExtPArea23=0 then begin
            FieldValue121 := 16;
            PortResult := 0;
          end else begin
            case PortStatus of
              9937: begin
                if FieldValue127 in [8] then begin
                  FaxCArea30View2(FieldPtr42, 79);
                  FaxCArea30View2(FieldPtr42, 79);
                  FieldValue121 := 15;
                end else begin
                  ApMiscUpdateApMisc(0);
                  FieldValue121 := 15;
                end;
              end;
              9938: begin
              end;
              9915, 2923: begin
                FieldValue121 := 15;
                ApMiscUpdateApMisc(0);
              end;
            end;
          end;
        end;
        14: begin
          if FieldValue128<>0 then begin
            ApAbsPclCloseFile(Arg4);
            FieldData30(Arg4, 6);
          end;
          FieldValue121 := 15;
          FlushOutBuffer(longint(FieldPtr42));
        end;
        15: begin
          FlushInBuffer(longint(FieldPtr42));
          ShowLastStatus(Arg4);
          PFields5(FieldPtr42)^.f := 0;
          FieldValue121 := 16;
          if (PortStatus=0) and (FieldValue128=0) then begin
            ApMiscUpdateApMisc(9906);
          end;
          FieldValue122 := 0;
        end;
      end;
    end;
Branch3:
    case FieldValue121 of
      1, 4, 6, 7, 8, 10, 11, 13: begin
        ApZmodemSetStatusFile2 := 1;
      end;
      0, 2, 3, 5, 9, 12, 14, 15: begin
        ApZmodemSetStatusFile2 := 0;
      end;
      16: begin
        ApZmodemSetStatusFile2 := 2;
      end;
    end;
    if (PortStatus=9937) or (PortStatus=9938) then begin
      ApMiscUpdateApMisc(0);
    end;
    if FieldValue126=6 then begin
      FieldValue126 := 0;
    end;
    FieldWord52 := PortStatus;
  end;
end;


{ Update FieldValue137, ZmodArea, FieldValue136 and call ApZmodemSetStatus6. }
procedure ApZmodemUpdateApZmodem31(Arg4: pointer);

begin
  with PView68(Arg4)^ do begin
    with PView67(FieldPtr46)^ do begin
      ApZmodemSetStatus6(Arg4);
      if PortStatus<>0 then begin
        exit;
      end;
      if ZmodArea3<>0 then begin
        FieldValue137 := 12;
      end else if ZmodArea<>0 then begin
        FieldValue137 := 0;
        ZmodArea := 0;
      end else begin
        FieldValue137 := 2;
      end;
      repeat
        FieldData35(Arg4);
      until ApZmodemSetStatusFile2(Arg4)=2;
      if ZmodArea=0 then begin
        FieldValue136 := 0;
      end;
      ShowLastStatus(Arg4);
      PFields5(FieldPtr45)^.f := 0;
    end;
  end;
end;

end.
