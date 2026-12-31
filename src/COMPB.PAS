{ CompuServe B Plus protocol. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit CompB;
interface
uses Imports;
function GetCompB(Arg5: longint): string;
function CompBGetCompB(Arg5: integer): integer;
procedure UpdateCompB(Arg6: pointer; Arg5: byte);
function CompBGetCompB2(Arg6: pointer; Arg5: word): word;
procedure CompBUpdateCompB(Arg6: pointer; Arg5: byte);
procedure CompBUpdateCompB2(Arg6: pointer; Arg5: byte);
procedure CompBUpdateCompB3(Arg5: pointer);
procedure CompBUpdateCompB4(Arg5: longint);
procedure CompBUpdateCompB5(Arg6: pointer; Arg5: word);
procedure CompBUpdateCompB6(Arg4: pointer; Arg6: byte; Arg5: word);
procedure CompBUpdateCompB7(Arg4: pointer; Arg5: string);
procedure CompBUpdateCompB8(Arg4: pointer; var Arg5);
function CompBGetCompB4(Arg5: pointer): boolean;
function CompBGetCompB5(Arg5: pointer): boolean;
function CompBGetCompB6(Arg6: pointer; Arg5: byte): boolean;
function CompBGetCompB7(Arg5: pointer): boolean;
procedure CompBSetClose(Arg5: pointer);
procedure CompBUpdateCompB9(var Arg4; Arg5: longint);
procedure CompBUpdateCompB10(var Arg9; Arg6: longint; Arg5: word);
procedure CompBUpdateCompB11(var Arg5);
procedure CompBUpdateCompB12(Arg4: pointer; Arg5: TByteArray8);
procedure CompBUpdateCompB13(Arg5: pointer);
procedure ClearCompB(Arg5: pointer);
procedure CompBUpdateCompB14(Arg5: pointer);
procedure CompBClearCompB(Arg5: pointer);
procedure CompBUpdateCompB15(Arg5: pointer);
procedure CompBUpdateUser(Arg5: pointer);
procedure CompBUpdateCompB16(Arg5: pointer);
procedure CompBUpdateCompB17(Arg5: pointer);
procedure CompBUpdateCompB18(Arg8: pointer; var Arg4; var Arg5);
procedure CompBUpdateCompB19(Arg5: pointer);
function CompBGetCompB8(Arg5: pointer): boolean;
procedure CompBCloseFile(Arg5: pointer);
procedure CompBUpdateCompB20(Arg5: pointer);
function CompBReadUser(Arg5: pointer): byte;
procedure CompBUpdateCompB21(Arg5: pointer);
procedure CompBUpdateCompB22(Arg5: pointer);
function CompBGetPacket(Arg5: pointer): byte;
procedure CompBUpdateCompB23(Arg5: pointer);
procedure CompBUpdateCompB24(Arg6: word; Arg5: word);
implementation

{ Return Temp. }
function GetCompB(Arg5: longint): string;
var
  Temp: string;  { argument to str }

begin
  str(Arg5, Temp);                                                    { Convert the number to text. }
  GetCompB := Temp;
end;


{ Return (Arg5+1) mod 10. }
function CompBGetCompB(Arg5: integer): integer;

begin
  CompBGetCompB := (Arg5+1) mod 10;
end;


{ Call FaxCArea30. }
procedure UpdateCompB(Arg6: pointer; Arg5: byte);

begin
  with PView2(Arg6)^ do begin
    with PView(FieldPtr)^ do begin
      FaxCArea30(FieldCount, Arg5);
    end;
    inc(FieldCount2, 1);
  end;
end;


{ Set the result to 1 or Arg5+1. }
function CompBGetCompB2(Arg6: pointer; Arg5: word): word;

begin
  with PView3(Arg6)^ do begin
    if Arg5=FieldWord then begin
      CompBGetCompB2 := 1;
    end else begin
      CompBGetCompB2 := Arg5+1;
    end;
  end;
end;


{ Update FieldWord2. }
procedure CompBUpdateCompB(Arg6: pointer; Arg5: byte);

  { Return CnstArea118View[(Arg11 shr 8 xor Arg10) and 255] xor Arg11 shl 8. }
  function CompBGetCompB3(Arg10: byte; Arg11: word): word;

  begin
    CompBGetCompB3 := CnstArea118View[(Arg11 shr 8 xor Arg10) and 255] xor Arg11 shl 8;
  end;


begin
  with PView5(Arg6)^ do begin
    with PView4(FieldPtr2)^ do begin
      if FieldValue=3 then begin
        FieldWord2 := CompBGetCompB3(Arg5, FieldWord2);
      end else begin
        FieldWord2 := FieldWord2 shl 1;
        if FieldWord2>255 then begin
          FieldWord2 := FieldWord2 and 255+1;
        end;
        FieldWord2 := Arg5+FieldWord2;
        if FieldWord2>255 then begin
          FieldWord2 := FieldWord2 and 255+1;
        end;
      end;
    end;
  end;
end;


{ Call UpdateCompB. }
procedure CompBUpdateCompB2(Arg6: pointer; Arg5: byte);

begin
  with PView6(Arg6)^ do begin
    if FieldData[Arg5]<>0 then begin
      UpdateCompB(Arg6, 16);
      UpdateCompB(Arg6, FieldData[Arg5]);
    end else begin
      UpdateCompB(Arg6, Arg5);
    end;
  end;
end;


{ Call UpdateCompB. }
procedure CompBUpdateCompB3(Arg5: pointer);

begin
  with PView7(Arg5)^ do begin
    UpdateCompB(Arg5, 16);
    UpdateCompB(Arg5, FieldWord3+48);
  end;
end;


{ Call UpdateCompB. }
procedure CompBUpdateCompB4(Arg5: longint);

begin
  UpdateCompB(pointer(Arg5), 21);
end;


{ Call UpdateCompB and CompBUpdateCompB. }
procedure CompBUpdateCompB5(Arg6: pointer; Arg5: word);
var
  Num: integer;

begin
  with PView10(Arg6)^ do begin
    with PView9(FieldPtr4)^ do begin
      with PView8(@FieldData2[Arg5])^ do begin
        if (FieldValue4<>0) and (FieldValue3=3) then begin
          FieldWord6 := 65535;
        end else begin
          FieldWord6 := 0;
        end;
        UpdateCompB(Arg6, 16);
        UpdateCompB(Arg6, 66);
        UpdateCompB(Arg6, FieldWord4+48);
        CompBUpdateCompB(Arg6, FieldWord4+48);
        UpdateCompB(Arg6, FieldValue2);
        CompBUpdateCompB(Arg6, FieldValue2);
        for Num := 1 to FieldWord5 do begin
          CompBUpdateCompB2(Arg6, PItems(FieldPtr3)^[Num]);
          CompBUpdateCompB(Arg6, PItems(FieldPtr3)^[Num]);
        end;
      end;
      UpdateCompB(Arg6, 3);
      CompBUpdateCompB(Arg6, 3);
      if (FieldValue4<>0) and (FieldValue3=3) then begin
        CompBUpdateCompB2(Arg6, FieldValue5);
      end;
    end;
    CompBUpdateCompB2(Arg6, FieldValue6);
  end;
end;


{ Update FieldIndex2, FieldIndex, FieldWord7 and call CompBUpdateCompB5. }
procedure CompBUpdateCompB6(Arg4: pointer; Arg6: byte; Arg5: word);

begin
  with PView13(Arg4)^ do begin
    with PView12(FieldPtr5)^ do begin
      FieldIndex2 := CompBGetCompB(FieldIndex2);
      with PView11(@FieldData3[FieldWord8])^ do begin
        FieldIndex := FieldIndex2;
        FieldWord7 := Arg5;
        FieldValue7 := Arg6;
        CompBUpdateCompB5(Arg4, FieldWord8);
        FieldWord8 := CompBGetCompB2(Arg4, FieldWord8);
        inc(FieldWord9);
        inc(FieldCount3, 1);
      end;
    end;
  end;
end;


{ Update FieldCount4, FieldWord10, FieldValue9 and call move. }
procedure CompBUpdateCompB7(Arg4: pointer; Arg5: string);
var
  ArgView: TFields absolute Arg5;
  ArgView2: byte absolute Arg5;

begin
  with PView16(Arg4)^ do begin
    with PView15(FieldPtr7)^ do begin
      FieldCount4 := 65537;
      FieldWord10 := 0;
      FieldValue9 := 1;
      with PView14(@FieldValue10)^ do begin
        move(ArgView.f, PByte(FieldPtr6)^, ArgView2);                 { Copy the data to the destination. }
        CompBUpdateCompB6(Arg4, 70, ArgView2);
      end;
    end;
  end;
end;


{ Update FieldValue11, FieldValue12 and call CompArea4. }
procedure CompBUpdateCompB8(Arg4: pointer; var Arg5);

begin
  with PView18(Arg4)^ do begin
    with PView17(FieldPtr8)^ do begin
      FieldValue11 := 0;
      if FieldValue12<>0 then begin
      end else begin
        CompArea4(FieldCount5, byte(Arg5));
        if byte(Arg5)<>16 then begin
          exit;
        end;
      end;
      FieldValue11 := 1;
      if CompArea5(FieldCount5)<>0 then begin
        FieldValue12 := 0;
        CompArea4(FieldCount5, byte(Arg5));
        if byte(Arg5)<96 then begin
          byte(Arg5) := byte(Arg5) and 31;
        end else begin
          byte(Arg5) := byte(Arg5) and 31 or 128;
        end;
      end else begin
        FieldValue12 := 1;
      end;
    end;
  end;
end;


{ Dispatch on FieldValue17 and call NewTimer, CompArea6. }
function CompBGetCompB4(Arg5: pointer): boolean;
var
  Num: byte;

begin
  CompBGetCompB4 := false;
  with PView20(Arg5)^ do begin
    with PView19(FieldPtr9)^ do begin
      if CompArea5(FieldCount6)<>0 then begin
        NewTimer(FieldValue16, FieldWord11);                          { Start the timeout. }
      end;
      if TimerExpired(FieldData4) then begin
        CompArea6(FieldCount6, 12923);
        CompBGetCompB4 := true;
      end else begin
        case FieldValue17 of
          0: begin
            if CompArea5(FieldCount6)<>0 then begin
              CompArea4(FieldCount6, Num);
              case Num of
                16: begin
                  FieldValue17 := 1;
                end;
                5: begin
                  FieldValue17 := 8;
                end;
              end;
            end;
          end;
          1: begin
            if CompArea5(FieldCount6)<>0 then begin
              CompArea4(FieldCount6, Num);
              case Num of
                66: begin
                  FieldValue17 := 2;
                end;
                59: begin
                  FieldValue17 := 0;
                end;
                5: begin
                  FieldValue17 := 8;
                end;
              else
                FieldValue17 := 0;
              end;
            end;
          end;
          2: begin
            if FieldValue18<>0 then begin
              NewTimer(FieldValue13, 1);                              { Start the timeout. }
              FieldCount7 := 2;
            end;
            if CompArea5(FieldCount6)<>0 then begin
              CompArea4(FieldCount6, Num);
              if Num in [5] then begin
                FieldValue17 := 8;
              end else begin
                if FieldValue14=3 then begin
                  FieldWord14 := 65535;
                end else begin
                  FieldWord14 := 0;
                end;
                CompBUpdateCompB(Arg5, Num);
                FieldWord15 := Num-48;
                FieldValue17 := 3;
              end;
            end;
          end;
          3: begin
            if CompArea5(FieldCount6)<>0 then begin
              CompBUpdateCompB8(Arg5, Num);
              if FieldValue19<>0 then begin
                exit;
              end;
              CompBUpdateCompB(Arg5, Num);
              FieldValue20 := Num;
              FieldWord16 := 1;
              FieldValue17 := 4;
            end;
          end;
          4: begin
            while CompArea5(FieldCount6)<>0 do begin
              CompBUpdateCompB8(Arg5, Num);
              if FieldValue19<>0 then begin
                exit;
              end;
              CompBUpdateCompB(Arg5, Num);
              if (Num=3) and (FieldValue21=0) then begin
                FieldValue17 := 5;
                exit;
              end else begin
                PItems(FieldPtr10)^[FieldWord16] := Num;
                inc(FieldWord16);
              end;
            end;
          end;
          5: begin
            if CompArea5(FieldCount6)<>0 then begin
              CompBUpdateCompB8(Arg5, Num);
              if FieldValue19<>0 then begin
                exit;
              end;
              if FieldValue14=3 then begin
                CompBUpdateCompB(Arg5, Num);
                FieldValue17 := 6;
              end else begin
                FieldWord17 := Num;
                FieldValue17 := 7;
              end;
            end;
          end;
          6: begin
            if CompArea5(FieldCount6)<>0 then begin
              CompBUpdateCompB8(Arg5, Num);
              if FieldValue19<>0 then begin
                exit;
              end;
              CompBUpdateCompB(Arg5, Num);
              FieldWord17 := 0;
              FieldValue17 := 7;
            end;
          end;
          7: begin
            if FieldWord17<>FieldWord14 then begin
              CompArea6(FieldCount6, 19915);
              FieldValue15 := 1;
              FieldValue17 := 9;
            end else if FieldValue20=70 then begin
              FieldValue17 := 10;
            end else if FieldWord15=FieldWord18 then begin
              CompArea6(FieldCount6, 19903);
              FieldValue15 := 1;
              FieldValue17 := 8;
            end else if FieldWord15<>FieldWord19 then begin
              if CompBGetCompB(FieldWord19)<>integer(FieldWord15) then begin
                CompArea6(FieldCount6, 19904);
                FieldValue15 := 1;
                FieldValue17 := 0;
              end else begin
                FieldValue17 := 0;
              end;
            end else begin
              FieldValue17 := 10;
            end;
          end;
          9: begin
            inc(FieldWord12);
            inc(FieldWord13);
            if FieldWord13>10 then begin
              CompBGetCompB4 := true;
              exit;
            end;
            if (FieldValue22=0) or (FieldValue23=0) then begin
              FieldValue22 := 1;
              CompBUpdateCompB4(longint(Arg5));
            end;
            FieldValue17 := 0;
          end;
          8: begin
            if FieldValue24=0 then begin
              CompBUpdateCompB3(Arg5);
            end;
            FieldValue17 := 0;
          end;
          10: begin
            if FieldValue24=0 then begin
              FieldWord18 := FieldWord15;
            end;
            FieldValue18 := 0;
            FieldWord20 := FieldWord16;
            inc(FieldCount8, 1);
            CompBGetCompB4 := true;
          end;
        end;
      end;
    end;
  end;
end;


{ Dispatch on FieldValue29 and call NewTimer, CompArea4. }
function CompBGetCompB5(Arg5: pointer): boolean;
var
  Value: word;
  Temp2: byte;  { argument to CompArea4 }
  Temp3: word;

begin
  with PView22(Arg5)^ do begin
    with PView21(FieldPtr11)^ do begin
      CompBGetCompB5 := false;
      if (CompArea5(FieldCount9)<>0) and (FieldValue27=0) then begin
        NewTimer(FieldValue28, FieldWord21);                          { Start the timeout. }
      end;
      if TimerExpired(FieldData5) and (FieldValue29<>13) then begin
        FieldValue29 := 10;
      end;
      case FieldValue29 of
        0: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompArea4(FieldCount9, Temp2);
            case Temp2 of
              16: begin
                FieldValue29 := 1;
              end;
              21: begin
                FieldValue29 := 13;
              end;
              3: begin
                FieldValue29 := 12;
              end;
            end;
          end;
        end;
        1: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompArea4(FieldCount9, Temp2);
            FieldValue30 := Temp2;
            case Temp2 of
              48..57: begin
                FieldValue29 := 2;
              end;
              66: begin
                if FieldValue27<>0 then begin
                  FieldValue29 := 5;
                end else begin
                  FieldValue29 := 3;
                end;
              end;
              21: begin
                FieldValue29 := 13;
              end;
              59: begin
                CompArea6(FieldCount9, 19986);
                FieldValue25 := 1;
                FieldValue29 := 0;
              end;
            else
              FieldValue29 := 0;
            end;
          end;
        end;
        3: begin
          FieldValue31 := 3;
          FieldWord22 := 0;
          FieldValue32 := 2;
          FieldValue29 := 4;
        end;
        4: begin
          if CompArea5(FieldCount9)<>0 then begin
            if CompBGetCompB4(Arg5) then begin
              if PortStatus=0 then begin
                FieldWord22 := 0;
                CompBGetCompB5 := true;
              end else begin
                FieldValue29 := 0;
              end;
            end;
          end else if TimerExpired(FieldData5) then begin
            FieldValue29 := 0;
          end;
        end;
        5: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompArea4(FieldCount9, Temp2);
            if Temp2=3 then begin
              CompBUpdateCompB8(Arg5, Temp2);
              if FieldValue33<>0 then begin
                FieldValue29 := 6;
              end else if FieldValue26=3 then begin
                FieldValue29 := 7;
              end else begin
                FieldValue29 := 0;
              end;
            end;
          end;
        end;
        6: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompBUpdateCompB8(Arg5, Temp2);
            FieldValue29 := 7;
          end;
        end;
        7: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompBUpdateCompB8(Arg5, Temp2);
            if FieldValue33<>0 then begin
              FieldValue29 := 8;
            end else begin
              FieldValue29 := 0;
            end;
          end;
        end;
        8: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompBUpdateCompB8(Arg5, Temp2);
            FieldValue29 := 0;
          end;
        end;
        2: begin
          FieldIndex3 := FieldValue30-48;
          if FieldData6[FieldWord24].a=FieldIndex3 then begin
            FieldWord24 := CompBGetCompB2(Arg5, FieldWord24);
            dec(FieldWord25);
            if FieldIndex4>0 then begin
              dec(FieldIndex4);
            end;
            CompBGetCompB5 := true;
            FieldValue29 := 0;
            exit;
          end else if (FieldIndex3=FieldData6[CompBGetCompB2(Arg5, FieldWord24)].a) and (FieldWord25=2) then begin
            CompArea6(FieldCount9, 19904);
            dec(FieldWord25, 2);
            FieldWord24 := CompBGetCompB2(Arg5, FieldWord24);
            FieldWord24 := CompBGetCompB2(Arg5, FieldWord24);
            if FieldIndex4>0 then begin
              dec(FieldIndex4);
            end;
            CompBGetCompB5 := true;
            FieldValue29 := 0;
            exit;
          end else if FieldData6[FieldWord24].a=CompBGetCompB(FieldIndex3) then begin
            if FieldValue34<>0 then begin
              FieldValue29 := 18;
            end else begin
              FieldValue29 := 0;
            end;
          end else if FieldValue27<>0 then begin
            FieldValue29 := 0;
          end else begin
            FieldValue29 := 10;
          end;
          FieldValue34 := 0;
        end;
        10: begin
          CompArea6(FieldCount9, 12923);
          FieldValue25 := 1;
          FieldValue29 := 13;
          NewTimer(FieldValue28, FieldWord21);                        { Start the timeout. }
        end;
        12: begin
          inc(FieldWord22);
          inc(FieldWord23);
          if (FieldWord22>10) or (FieldValue27<>0) then begin
            CompBGetCompB5 := true;
            exit;
          end;
          CompBUpdateCompB4(longint(Arg5));
          FieldValue29 := 0;
        end;
        14: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompArea4(FieldCount9, Temp2);
            if Temp2=16 then begin
              FieldValue29 := 15;
            end;
          end;
        end;
        15: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompArea4(FieldCount9, Temp2);
            case Temp2 of
              66: begin
                if FieldValue27<>0 then begin
                  FieldValue29 := 5;
                end else begin
                  FieldValue29 := 3;
                end;
              end;
              48..57: begin
                FieldValue29 := 16;
              end;
            end;
          end;
        end;
        16: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompArea4(FieldCount9, Temp2);
            if Temp2=16 then begin
              FieldValue29 := 17;
            end;
          end;
        end;
        17: begin
          if CompArea5(FieldCount9)<>0 then begin
            CompArea4(FieldCount9, Temp2);
            case Temp2 of
              66: begin
                if FieldValue27<>0 then begin
                  FieldValue29 := 5;
                end else begin
                  FieldValue29 := 3;
                end;
              end;
              48..57: begin
                FieldValue29 := 2;
              end;
            end;
          end;
        end;
        13: begin
          inc(FieldWord22);
          inc(FieldWord23);
          if (FieldWord22>10) or (FieldValue27<>0) then begin
            CompArea6(FieldCount9, 19920);
            CompBGetCompB5 := true;
            exit;
          end;
          UpdateCompB(Arg5, 5);
          UpdateCompB(Arg5, 5);
          FieldValue29 := 14;
          FieldValue34 := 1;
        end;
        18: begin
          inc(FieldIndex4, 3);
          if FieldIndex4>=12 then begin
            FieldWord26 := 1;
          end;
          Value := FieldWord24;
          for Temp3 := 1 to FieldWord25 do begin
            CompBUpdateCompB5(Arg5, Value);
            Value := CompBGetCompB2(Arg5, Value);
          end;
          FieldValue34 := 0;
          FieldValue29 := 0;
        end;
        19: begin
          CompBGetCompB5 := true;
          FieldValue29 := 0;
        end;
      end;
    end;
  end;
end;


{ Update FieldValue35. }
function CompBGetCompB6(Arg6: pointer; Arg5: byte): boolean;
var
  Num: TByteArray1;

begin
  with PView23(Arg6)^ do begin
    FieldValue35 := Arg5;
  end;
  repeat
    if CompBGetCompB4(Arg6) then begin
      CompBGetCompB6 := PortStatus=0;
      exit;
    end;
  until false;
end;


{ Return PortStatus=0. }
function CompBGetCompB7(Arg5: pointer): boolean;
var
  Temp3: TByteArray5;  { temp3 }

begin
  PFields3(Arg5)^.f := 0;
  repeat
    if CompBGetCompB5(Arg5) then begin
      CompBGetCompB7 := PortStatus=0;
      exit;
    end;
  until false;
end;


{ Read a block from FieldData7. }
procedure CompBSetClose(Arg5: pointer);
label Branch;
var
  Temp4: TStr67;  { argument to FSplit }
  Temp5: TStr8;  { argument to FSplit }
  Temp6: TStr4;  { argument to FSplit }
  Num2: word;
  Value2: byte;
  Temp7: TByteArray8;  { argument to NewTimer }
  Idx: integer;
  Temp8: TStr79;  { GetCompB result }
  Total: longint;  { filesize result }
  Temp9: TByteArray8 absolute Temp7;
  Temp10: TFields absolute Temp8;
  Value3: byte absolute Temp8;
  Temp11: TFields absolute Temp5;

begin
  with PView26(Arg5)^ do begin
    with PView25(FieldPtr13)^ do begin
      FieldValue38 := 0;
      FieldValue36 := 0;
      Value2 := 0;
      FieldCh := FaxArea12;
      FaxArea12 := ApMiscGetApMisc3;
      assign(FieldData7, FieldData8);                                 { Associate the file with its DOS name. }
      reset(FieldData7, 1);
      FaxArea12 := FieldCh;
      Num2 := ioresult;
      if (Num2<>0) and (Num2<>2) then begin
        CompArea6(FieldCount10, Num2+0);
      end else begin
        if Num2=0 then begin
          FieldData9(Arg5);
          case FieldValue37 of
            0: begin
              CompArea6(FieldCount10, 19911);
              goto Branch;
            end;
            3: begin
              FieldValue38 := 1;
            end;
            1: begin
              CompArea6(FieldCount10, 19910);
            end;
            2: begin
              Value2 := 1;
            end;
          end;
        end;
        if FieldValue38<>0 then begin
          CompArea6(FieldCount10, 19989);
          ApAbsPclSetStatus5(Arg5, false, false);
          NewTimer(Temp7, 1);                                         { Start the timeout. }
          Total := filesize(FieldData7);
          with PView24(@FieldData10[FieldWord27])^ do begin
            seek(FieldData7, 0);
            FieldWord28 := 65535;
            repeat
              blockread(FieldData7, PByte(FieldPtr12)^, 512, Num2);
              for Idx := 1 to Num2 do begin
                CompBUpdateCompB(Arg5, PItems(FieldPtr12)^[Idx]);
              end;
              if RemainingTimeInSecs(Temp9)>=10 then begin
                NewTimer(Temp7, 1);                                   { Start the timeout. }
                UpdateCompB(Arg5, 16);
                UpdateCompB(Arg5, 59);
                CompArea6(FieldCount10, 19989);
                ApAbsPclSetStatus5(Arg5, false, false);
              end;
            until (Num2=0) or (ioresult<>0);
            fillchar(PByte(FieldPtr12)^, 2048, 0);
            PByte(FieldPtr12)^ := 114;
            Temp8 := GetCompB(Total)+' '+GetCompB(FieldWord28)+' ';
            move(Temp10.f, PFields(FieldPtr12)^.f, Value3);           { Copy the data to the destination. }
          end;
          CompBUpdateCompB6(Arg5, 84, Value3+1);
          if not CompBGetCompB7(Arg5) then begin
          end;
          CompArea6(FieldCount10, 19990);
          ApAbsPclSetStatus5(Arg5, false, false);
          FieldCount11 := Total;
          FieldCount12 := Total;
          FieldCount13 := Total;
          FieldCount14 := Total;
          FieldCount15 := Total;
          FieldCount16 := FieldCount14+8192;
          seek(FieldData7, Total);                                    { Position the file before the next transfer. }
          ApMiscUpdateApMisc(ioresult);
          if PortStatus<>0 then begin
            ApMiscUpdateApMisc(PortStatus+10000);
            goto Branch;
          end;
          FieldValue36 := 1;
          exit;
        end else begin
          close(FieldData7);
          if ioresult=0 then begin                                    { Check the file operation. }
          end;
          if (Num2=0) and ((FieldValue38=0) and (Value2=0)) then begin
            FSplit(FieldData8, Temp4, Temp5, Temp6);
            Temp11.f := 36;
            FieldData8 := Temp4+Temp5+Temp6;
            CompArea6(FieldCount10, 19910);
          end;
          ApAbsPclSetStatus5(Arg5, false, false);
          ApMiscUpdateApMisc(0);
          assign(FieldData7, FieldData8);                             { Associate the file with its DOS name. }
          rewrite(FieldData7, 1);
          Num2 := ioresult;
          if Num2<>0 then begin
            CompArea6(FieldCount10, Num2+0);
          end else begin
            CompBUpdateCompB3(Arg5);
            FieldCount12 := 0;
            FieldCount17 := 0;
            FieldCount11 := 0;
            FieldCount14 := 0;
            FieldCount15 := 0;
            FieldCount16 := FieldCount14+8192;
            FieldValue36 := 1;
            exit;
          end;
        end;
      end;
Branch:
      close(FieldData7);                                              { Release the file handle. }
    end;
  end;
  if ioresult<>0 then begin
  end;
end;


{ Call CompBUpdateCompB10. }
procedure CompBUpdateCompB9(var Arg4; Arg5: longint);

begin
  CompBUpdateCompB10(byte(Arg4), Arg5, ExtPArea24);
end;


{ Dispatch on FieldWord29 and call ApMiscUpdateApMisc, ApAbsPclSetStatus. }
procedure CompBUpdateCompB10(var Arg9; Arg6: longint; Arg5: word);
var
  Num: word;
  Temp3: longint;  { argument to ApAbsPclSetStatus }

begin
  ApMiscUpdateApMisc(0);
  ApAbsPclSetStatus(Temp3, pointer(Arg6), Arg5);
  if PortStatus=0 then begin
    if not GetSmalHel3(pointer(Arg9), 389) then begin
      CompArea6(Arg6, 8);
      FreeApAbsPcl4(Temp3);
    end else begin
      PLongint(pointer(Arg9))^ := Temp3;
      with PView28(pointer(Arg9))^ do begin
        with PView27(FieldPtr14)^ do begin
          FieldValue39 := 9;
          FieldValue40 := 1;
          FieldCount19 := 0;
          FieldCount20 := 0;
          FieldCount21 := 0;
          FieldCount22 := 0;
          case FieldWord29 of
            0..30: begin
              CompArea3 := 1;
            end;
            31..120: begin
              CompArea3 := 4;
            end;
          else
            CompArea3 := 16;
          end;
          FieldWord33 := DgroArea101;
          FieldWord30 := 546;
          FieldCount23 := longint(@CompBUpdateCompB24);
          FieldValue41 := 0;
          FieldValue42 := 0;
          FieldWord31 := DgroArea103;
          FieldWord32 := DgroArea104;
          FieldCount18 := longint(@CompBSetClose);
        end;
        FieldFlag := not GetSmalHel3(FieldValue43, 2048);
        Num := 1;
        while not FieldFlag and (Num<=2) do begin
          FieldFlag := not GetSmalHel3(FieldData11[Num], 2048);
          inc(Num);
        end;
        if FieldFlag then begin
          CompBUpdateCompB11(pointer(Arg9));
          CompArea6(Arg6, 8);
        end;
      end;
    end;
  end;
end;


{ Call FreeApAbsPcl4 and UpdateSmalHel3. }
procedure CompBUpdateCompB11(var Arg5);
var
  Num: word;

begin
  FreeApAbsPcl4(PByte(pointer(Arg5))^);
  with PView29(pointer(Arg5))^ do begin
    for Num := 1 to 2 do begin
      UpdateSmalHel3(FieldData12[Num], 2048);
    end;
    UpdateSmalHel3(FieldValue44, 2048);
  end;
  UpdateSmalHel3(pointer(Arg5), 389);
end;


{ Update Temp12, FieldData13. }
procedure CompBUpdateCompB12(Arg4: pointer; Arg5: TByteArray8);
var
  Temp12: word;
  Num3: word;
  Num4: word;
  Value4: byte;
  Value5: byte;

begin
  with PView30(Arg4)^ do begin
    Num4 := 0;
    Value5 := 64;
    for Temp12 := 0 to 7 do begin
      if Temp12=4 then begin
        Num4 := 128;
        Value5 := 96;
      end;
      Value4 := Arg5[Temp12];
      for Num3 := 0 to 7 do begin
        if Value4 and 128<>0 then begin
          FieldData13[Num4] := Value5;
        end;
        Value4 := Value4 shl 1;
        inc(Value5);
        inc(Num4);
      end;
    end;
  end;
end;


{ Update FieldCount24, FieldWord35, FieldWord36. }
procedure CompBUpdateCompB13(Arg5: pointer);

begin
  with PView32(Arg5)^ do begin
    with PView31(FieldPtr15)^ do begin
      FieldCount24 := 65537;
      FieldWord35 := 0;
      FieldWord36 := 1;
      FieldWord37 := 0;
      FieldCount25 := 0;
      FieldCount26 := 0;
      FieldCount27 := 0;
      FieldCount28 := 0;
      FieldWord34 := 0;
    end;
    FieldValue45 := 0;
  end;
end;


{ Fill the buffer at FieldValue48. }
procedure ClearCompB(Arg5: pointer);

begin
  with PView34(Arg5)^ do begin
    with PView33(FieldPtr16)^ do begin
      FieldWord39 := 0;
      FieldWord40 := 1;
      FieldWord41 := 0;
      FieldWord38 := 512;
      FieldWord42 := 0;
      FieldValue47 := 0;
      FieldValue46 := 1;
    end;
    fillchar(FieldValue48, 256, 0);                                   { Initialise the work area. }
    fillchar(FieldValue49, 15, 0);
    FieldValue50 := 4;
    FieldData14 := BPlusDefaults;
  end;
  CompBUpdateCompB12(Arg5, BPlusDefaults);
end;


{ Call PByte and PFields. }
procedure CompBUpdateCompB14(Arg5: pointer);

begin
  with PView36(Arg5)^ do begin
    with PView35(@FieldData15[FieldWord43])^ do begin
      PByte(FieldPtr17)^ := 1;
      PFields(FieldPtr17)^.f := 2;
      PFields5(FieldPtr17)^.f := CompArea3;
      PFields6(FieldPtr17)^.f := 1;
      PFields7(FieldPtr17)^.f := 1;
      PFields8(FieldPtr17)^.f := 0;
      move(FieldValue51, PFields9(FieldPtr17)^.f, 8);                 { Copy the data to the destination. }
      PFields10(FieldPtr17)^.f := CompArea2;
      PFields11(FieldPtr17)^.f := 0;
      PFields12(FieldPtr17)^.f := 1;
    end;
  end;
  CompBUpdateCompB6(Arg5, 43, 17);
  if not CompBGetCompB7(Arg5) then begin
  end;
end;


{ Fill the buffer at FieldValue69. }
procedure CompBClearCompB(Arg5: pointer);
var
  Value6: boolean;

begin
  with PView38(Arg5)^ do begin
    with PView37(FieldPtr18)^ do begin
      FieldData16 := BPlusDefaults;
      { Initialise the work area. }
      fillchar(PItems(FieldPtr19)^[FieldIndex5+1], 2048-FieldIndex5, 0);
      move(PByte(FieldPtr19)^, FieldValue54, 4);
      move(PFields9(FieldPtr19)^.f, FieldValue55, 11);
      Value6 := FieldIndex5>=14;
      CompBUpdateCompB12(Arg5, BPlusMask);
      CompBUpdateCompB14(Arg5);
      if FieldValue54<2 then begin
        FieldValue56 := FieldValue54;
      end else begin
        FieldValue56 := 2;
      end;
      if FieldValue56<>0 then begin
        FieldWord45 := 2;
      end;
      if FieldValue57<1 then begin
        FieldValue58 := FieldValue57;
      end else begin
        FieldValue58 := 1;
      end;
      if FieldValue59<CompArea3 then begin
        FieldValue60 := FieldValue59;
      end else begin
        FieldValue60 := CompArea3;
      end;
      if FieldValue60=0 then begin
        FieldValue60 := 4;
      end;
      FieldWord44 := FieldValue60*128;
      if FieldValue61<1 then begin
        FieldValue62 := FieldValue61;
      end else begin
        FieldValue62 := 1;
      end;
      if FieldValue62>0 then begin
        FieldValue52 := 3;
      end;
      if FieldValue63<CompArea2 then begin
        FieldValue64 := FieldValue63;
      end else begin
        FieldValue64 := CompArea2;
      end;
      if FieldValue65<0 then begin
        FieldValue66 := FieldValue65;
      end else begin
        FieldValue66 := 0;
      end;
      if FieldValue67<1 then begin
        FieldValue68 := FieldValue67;
      end else begin
        FieldValue68 := 1;
      end;
      fillchar(FieldValue69, 256, 0);                                 { Initialise the work area. }
      CompBUpdateCompB12(Arg5, FieldData16);
      if Value6 then begin
        CompBUpdateCompB12(Arg5, FieldData17);
      end;
      FieldValue70 := 1;
      BlockProtocolsView[FieldValue53] := 'B Plus';
    end;
  end;
end;


{ Update FieldIndex6, FieldWord47 and call CompBUpdateCompB. }
procedure CompBUpdateCompB15(Arg5: pointer);

begin
  with PView39(Arg5)^ do begin
    FieldIndex6 := CompBGetCompB(FieldWord46);
    FieldWord47 := 1;
  end;
  CompBUpdateCompB(Arg5, 43);
  if CompBGetCompB6(Arg5, 4) then begin
    CompBClearCompB(Arg5);
  end;
end;


{ Dispatch on FieldValue74 and call ResetStatus, ShowFirstStatus. }
procedure CompBUpdateUser(Arg5: pointer);
var
  Num: word;

begin
  with PView41(Arg5)^ do begin
    with PView40(FieldPtr20)^ do begin
      ResetStatus(Arg5);
      ShowFirstStatus(Arg5);
      case PByte(FieldPtr21)^ of
        68: begin
          FieldValue74 := 1;
        end;
        85: begin
          FieldValue74 := 0;
        end;
      else
        CompBUpdateCompB7(Arg5, 'NUnimplemented Transfer Function');
        CompArea6(FieldCount29, 19914);
      end;
      NewTimer(FieldValue71, 1);                                      { Start the timeout. }
      if (PFields(FieldPtr21)^.f<>65) and (PFields(FieldPtr21)^.f<>66) then begin
        CompBUpdateCompB7(Arg5, 'NUnimplemented File Type');
        CompArea6(FieldCount29, 19914);
      end;
      FieldValue72 := 0;
      Num := 2;
      while (PItems(FieldPtr21)^[Num]<>0) and (Num<FieldIndex7-1) do begin
        inc(Num);
        FieldData18 := FieldData18+UpdateApmiApmo2(PItems(FieldPtr21)^[Num]);
      end;
      case FieldValue74 of
        0: begin
          FieldData19(Arg5, 4);
          FieldData20(Arg5);
          if PortStatus<>0 then begin
            CompBUpdateCompB7(Arg5, 'AAborted by user');
            if not CompBGetCompB7(Arg5) then begin
            end;
            ShowLastStatus(Arg5);
            FieldData19(Arg5, 2);
            ApMiscUpdateApMisc(19911);
            exit;
          end;
          FieldCount30 := 0;
        end;
        1: begin
          FieldData19(Arg5, 0);
          if FieldData21(Arg5)=0 then begin
            CompArea6(FieldCount29, 19919);
            FieldValue73 := 1;
            CompBUpdateCompB7(Arg5, 'AFile rejected');
            if not CompBGetCompB7(Arg5) then begin
            end;
          end else begin
            FieldData22(Arg5);
            if PortStatus mod 10000=9911 then begin
              CompBUpdateCompB7(Arg5, 'AAborted by user');
              if not CompBGetCompB7(Arg5) then begin
              end;
              ShowLastStatus(Arg5);
              FieldData19(Arg5, 2);
              ApMiscUpdateApMisc(19911);
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Update FieldIndex8, FieldWord49 and call CompBUpdateCompB. }
procedure CompBUpdateCompB16(Arg5: pointer);

begin
  with PView42(Arg5)^ do begin
    FieldIndex8 := CompBGetCompB(FieldWord48);
    FieldWord49 := 1;
  end;
  CompBUpdateCompB(Arg5, 84);
  if CompBGetCompB6(Arg5, 4) then begin
    CompBUpdateUser(Arg5);
  end;
end;


{ Update FieldValue75 and call ClearCompB. }
procedure CompBUpdateCompB17(Arg5: pointer);

begin
  with PView44(Arg5)^ do begin
    with PView43(FieldPtr22)^ do begin
      FieldValue75 := 0;
      ClearCompB(Arg5);
      PutString(pointer(FieldCount31), #16'++'#16'0');
    end;
  end;
end;


{ Dispatch on Value6 and call PFields13, NewTimer. }
procedure CompBUpdateCompB18(Arg8: pointer; var Arg4; var Arg5);
var
  Value6: byte;
  Num: byte;
  Value: byte;

begin
  with PView46(Arg8)^ do begin
    with PView45(FieldPtr24)^ do begin
      byte(Arg4) := 0;
      Value6 := 0;
      PFields13(FieldPtr23)^.f := 1;
      Num := 0;
      repeat
        case Value6 of
          0: begin
            NewTimer(FieldValue77, FieldWord50);                      { Start the timeout. }
            Value6 := 1;
          end;
          1: begin
            if CompArea5View2(FieldPtr23)<>0 then begin
              CompArea4View2(FieldPtr23, Value);
              if Value=66 then begin
                NewTimer(FieldValue77, FieldWord50);
                Value6 := 2;
              end else begin
                Value6 := 4;
              end;
            end else if TimerExpired(FieldData23) then begin
              Value6 := 4;
            end;
          end;
          2: begin
            if CompArea5View2(FieldPtr23)<>0 then begin
              CompArea4View2(FieldPtr23, Value);
              if FieldValue76=3 then begin
                FieldWord51 := 65535;
              end else begin
                FieldWord51 := 0;
              end;
              CompBUpdateCompB(Arg8, Value);
              Value6 := 3;
              FieldWord52 := Value-48;
            end else if TimerExpired(FieldData23) then begin
              Value6 := 4;
            end;
          end;
          3: begin
            if CompArea5View2(FieldPtr23)<>0 then begin
              CompArea4View2(FieldPtr23, Value);
              case Value of
                43: begin
                  CompBUpdateCompB13(Arg8);
                  CompBUpdateCompB15(Arg8);
                  Num := 1;
                end;
                84: begin
                  CompBUpdateCompB16(Arg8);
                  if PortStatus=0 then begin
                    byte(Arg4) := 1;
                    boolean(Arg5) := FieldValue78=0;
                  end;
                  Num := 1;
                end;
              else
                Value6 := 4;
              end;
            end else if TimerExpired(FieldData23) then begin
              Value6 := 4;
            end;
          end;
          4: begin
            Num := 1;
          end;
        end;
      until Num<>0;
      PFields13(FieldPtr23)^.f := 0;
    end;
  end;
end;


{ Call CompArea6 and ApMiscUpdateApMisc. }
procedure CompBUpdateCompB19(Arg5: pointer);
var
  Num: word;
  Temp3: TByteArray4;  { temp3 }

begin
  with PView47(PPointer(Arg5)^)^ do begin
    Num := PortStatus;
    CompArea6(FieldCount32, 9902);
  end;
  if Num<>2926 then begin
    ApMiscUpdateApMisc(Num);
  end;
end;


{ Call CompBUpdateCompB19 and compute the return value. }
function CompBGetCompB8(Arg5: pointer): boolean;
var
  Temp12: TByteArray9;  { temp12 }

begin
  if PFields14(PLongint(PPointer(Arg5)^)^)^.f<>0 then begin
    CompBUpdateCompB19(Arg5);
    CompBGetCompB8 := true;
  end else begin
    CompBGetCompB8 := false;
  end;
end;


{ Associate a path with FieldData24. }
procedure CompBCloseFile(Arg5: pointer);
var
  Temp4: TStr67;  { argument to FSplit }
  Temp5: TStr8;  { argument to FSplit }
  Temp6: TStr4;  { argument to FSplit }
  Num2: word;
  Temp13: TFields absolute Temp5;

begin
  with PView49(Arg5)^ do begin
    with PView48(FieldPtr25)^ do begin
      close(FieldData24);                                             { Release the file handle. }
      if FieldValue79=1 then begin
        FSplit(FieldData25, Temp4, Temp5, Temp6);
        Temp13.f := 36;
        FieldData25 := Temp4+Temp5+Temp6;
        assign(FieldData24, FieldData25);
        CompArea6(FieldCount33, 19910);
      end;
      rewrite(FieldData24, 1);
      Num2 := ioresult;
      if Num2<>0 then begin
        FieldValue80 := 0;
        CompArea6(FieldCount33, Num2+10000);
        ApAbsPclSetStatus5(Arg5, false, false);
        CompBUpdateCompB7(Arg5, 'CCannot create file');
      end else begin
        FieldCount34 := 0;
        CompArea6(FieldCount33, 19992);
        ApAbsPclSetStatus5(Arg5, false, false);
        FieldValue82 := 0;
        FieldCount37 := 0;
        FieldCount38 := 0;
        CompBUpdateCompB3(Arg5);
        NewTimer(FieldValue81, 1);                                    { Start the timeout. }
        FieldCount35 := 0;
        FieldCount36 := 0;
      end;
    end;
  end;
end;


{ Update FieldValue83, FieldWord53, FieldValue84 and call PFields13. }
procedure CompBUpdateCompB20(Arg5: pointer);

begin
  with PView51(Arg5)^ do begin
    with PView50(FieldPtr27)^ do begin
      FieldValue83 := 1;
      FieldWord53 := 0;
      PFields13(FieldPtr26)^.f := 1;
    end;
    FieldValue84 := 11;
    ApMiscUpdateApMisc(0);
    FieldWord54 := 0;
    FieldWord55 := 0;
  end;
end;


{ Dispatch on FieldWord64 and call ApMiscUpdateApMisc, CompBUpdateCompB7. }
function CompBReadUser(Arg5: pointer): byte;

begin
  with PView57(Arg5)^ do begin
    with PView56(FieldPtr31)^ do begin
      ApMiscUpdateApMisc(FieldWord64);
      case FieldWord64 of
        9902, 9919: begin
        end;
      else
        if CompBGetCompB8(Arg5) then begin
          if FieldValue87=19 then begin
            FieldValue87 := 20;
          end else begin
            CompBUpdateCompB7(Arg5, 'AAborted by user');
            ApMiscUpdateApMisc(9902);
            FieldValue87 := 18;
          end;
          FieldValue85 := 1;
        end;
      end;
      { Test for timeout. }
      if (FieldValue85<>0) or TimerExpired(FieldData26) then begin
        if FieldWord65<>0 then begin
          ApMiscUpdateApMisc(FieldWord65);
        end;
        FieldCount39 := ElapsedTime(FieldData27);
        ApAbsPclSetStatus5(Arg5, false, false);
        NewTimer(FieldValue86, FieldWord59);
        FieldValue85 := 0;
      end;
      case FieldValue87 of
        11: begin
          NewTimer(FieldValue88, FieldWord60);                        { Start the timeout. }
          FieldValue87 := 12;
          FieldValue89 := 0;
        end;
        12: begin
          if FieldValue89<>0 then begin
            FieldValue87 := 16;
          end else begin
            with PView52(@FieldData31[FieldWord66])^ do begin
              if PFields15(FieldPtr30)^.f<>0 then begin
                { Test the selected bits. }
                if (PFields16(FieldPtr30)^.f>4106) and FlagIsSet(FieldWord61, 256) then begin
                  FieldWord56 := FieldWord62;
                end else begin
                  FieldWord56 := 1024;
                end;
              end else begin
                FieldWord56 := FieldWord62;
              end;
              FieldValue89 := lo(FieldData28(Arg5, PByte(FieldPtr28)^, FieldWord56));
              if PortStatus=0 then begin
                inc(FieldCount40, FieldWord56);
                FieldValue87 := 13;
                NewTimer(FieldValue88, FieldWord63);                  { Start the timeout. }
              end else begin
                FieldWord64 := PortStatus;
                CompBUpdateCompB7(Arg5, 'EFile read failure');
                FieldValue87 := 18;
              end;
            end;
          end;
        end;
        13: begin
          with PView53(@FieldData31[FieldWord66])^ do begin
            if FieldWord57 shl 1+10<OutBuffFree(longint(FieldPtr30)) then begin
              FieldValue87 := 14;
            end else if TimerExpired(FieldData32) then begin
              CompBUpdateCompB7(Arg5, 'ETimeout waiting for output buffer space');
              FieldValue87 := 18;
            end;
          end;
        end;
        14: begin
          with PView54(@FieldData31[FieldWord66])^ do begin
            CompBUpdateCompB6(Arg5, 78, FieldWord58);
            FieldWord67 := FieldWord58;
          end;
          FieldValue85 := 1;
          if FieldIndex9=0 then begin
            NewTimer(FieldValue88, FieldWord60);                      { Start the timeout. }
            FieldValue90 := 0;
          end;
          FieldValue87 := 15;
        end;
        15: begin
          if FieldIndex9<FieldIndex10 then begin
            FieldValue87 := 12;
          end else if CompBGetCompB5(Arg5) then begin
            if PortStatus=0 then begin
              FieldValue87 := 12;
              inc(FieldCount41, FieldWord67);
              dec(FieldCount42, FieldWord67);
            end else begin
              FieldValue85 := 1;
              CompBUpdateCompB7(Arg5, 'EToo many errors');
              FieldValue87 := 18;
            end;
          end;
        end;
        16: begin
          with PView55(@FieldData31[FieldWord66])^ do begin
            PByte(FieldPtr29)^ := 67;
          end;
          CompBUpdateCompB6(Arg5, 84, 1);
          NewTimer(FieldValue88, FieldWord60);                        { Start the timeout. }
          FieldValue87 := 17;
          if FieldIndex9=0 then begin
            NewTimer(FieldValue88, FieldWord60);
            FieldValue90 := 0;
          end;
        end;
        17: begin
          if CompBGetCompB5(Arg5) then begin
            if PortStatus=0 then begin
              FieldValue87 := 20;
            end else begin
              CompBUpdateCompB7(Arg5, 'EToo many errors');
              FieldValue85 := 1;
              FieldValue87 := 18;
            end;
          end;
        end;
        18: begin
          FieldWord65 := PortStatus;
          FieldValue87 := 19;
          FieldValue90 := 0;
          NewTimer(FieldValue88, FieldWord68);                        { Start the timeout. }
        end;
        19: begin
          if CompBGetCompB5(Arg5) then begin
            ApMiscUpdateApMisc(FieldWord65);
            FieldValue85 := 1;
            FieldValue87 := 20;
          end;
        end;
        20: begin
          FieldWord64 := PortStatus;
          FieldData29(Arg5);
          ApMiscUpdateApMisc(FieldWord64);
          if PortStatus=0 then begin
            FieldData30(Arg5, 5);
          end else begin
            FieldData30(Arg5, 6);
          end;
          ShowLastStatus(Arg5);
          FlushInBuffer(longint(FieldPtr30));
          PFields13(FieldPtr30)^.f := 0;
          FieldValue87 := 21;
        end;
      end;
    end;
    case FieldValue87 of
      13, 15, 17: begin
        CompBReadUser := 1;
      end;
      11, 12, 14, 16, 18, 20: begin
        CompBReadUser := 0;
      end;
      21: begin
        CompBReadUser := 2;
      end;
    end;
    FieldWord64 := PortStatus;
  end;
end;


{ Call CompBUpdateCompB20 and FieldData33. }
procedure CompBUpdateCompB21(Arg5: pointer);
var
  Temp2: TByteArray4;  { temp2 }

begin
  with PView58(PPointer(Arg5)^)^ do begin
    CompBUpdateCompB20(Arg5);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      FieldData33(Arg5);
    until CompBReadUser(Arg5)=2;
    PFields13(FieldPtr32)^.f := 0;
  end;
end;


{ Update FieldValue91, FieldValue92, FieldWord69 and call PFields13. }
procedure CompBUpdateCompB22(Arg5: pointer);

begin
  with PView60(Arg5)^ do begin
    with PView59(FieldPtr34)^ do begin
      PFields13(FieldPtr33)^.f := 1;
      FieldValue91 := 0;
    end;
    FieldValue92 := 0;
    ApMiscUpdateApMisc(0);
    FieldWord69 := 0;
    FieldWord70 := 0;
  end;
end;


{ Dispatch on FieldWord75 and call ApMiscUpdateApMisc, CompBUpdateCompB7. }
function CompBGetPacket(Arg5: pointer): byte;
var
  Temp14: TStr3;  { temp14 }
  Num5: word;
  Num6: word;
  Temp15: string;  { argument to val }
  Total2: longint;  { total2 }
  Value7: byte absolute Temp14;
  Value8: byte absolute Temp15;

begin
  with PView62(Arg5)^ do begin
    with PView61(FieldPtr36)^ do begin
      ApMiscUpdateApMisc(FieldWord75);
      case FieldWord75 of
        9902, 9919: begin
        end;
      else
        if CompBGetCompB8(Arg5) then begin
          if FieldValue95=8 then begin
            FieldValue95 := 9;
          end else begin
            CompBUpdateCompB7(Arg5, 'AAborted by user');
            ApMiscUpdateApMisc(9902);
            FieldValue95 := 7;
          end;
          FieldValue93 := 1;
        end;
      end;
      { Test for timeout. }
      if (FieldValue93<>0) or TimerExpired(FieldData34) then begin
        if FieldWord76<>0 then begin
          ApMiscUpdateApMisc(FieldWord76);
        end;
        ApAbsPclSetStatus5(Arg5, false, false);
        NewTimer(FieldValue94, FieldWord71);
        FieldValue93 := 0;
      end;
      case FieldValue95 of
        0: begin
          NewTimer(FieldValue96, FieldWord72);                        { Start the timeout. }
          FieldWord76 := 0;
          FieldValue95 := 1;
        end;
        1: begin
          if CompArea5View2(FieldPtr35)<>0 then begin
            CompArea4View2(FieldPtr35, Value7);
            if Value7=16 then begin
              FieldValue95 := 2;
            end else begin
              FieldValue95 := 1;
            end;
          end else if TimerExpired(FieldData39) then begin
            FieldValue95 := 6;
          end;
        end;
        2: begin
          if CompArea5View2(FieldPtr35)<>0 then begin
            CompArea4View2(FieldPtr35, Value7);
            if Value7=66 then begin
              FieldValue95 := 3;
              FieldValue97 := 0;
              FieldIndex11 := CompBGetCompB(FieldWord77);
              FieldWord73 := 0;
              FieldValue98 := 2;
            end else begin
              FieldValue95 := 6;
            end;
          end else if TimerExpired(FieldData39) then begin
            FieldValue95 := 6;
          end;
        end;
        3: begin
          if CompBGetCompB4(Arg5) then begin
            if PortStatus=0 then begin
              FieldWord73 := 0;
              FieldValue95 := 4;
              FieldValue93 := 1;
            end else begin
              FieldValue95 := 6;
              NewTimer(FieldValue96, FieldWord72);                    { Start the timeout. }
            end;
          end;
        end;
        4: begin
          FieldValue93 := 1;
          case FieldValue99 of
            78: begin
              FieldValue100 := lo(FieldData35(Arg5, PByte(FieldPtr37)^, FieldIndex12-1));
              if FieldValue100<>0 then begin
                Num5 := PortStatus;
                CompBUpdateCompB7(Arg5, 'EWrite failure');
                ApMiscUpdateApMisc(Num5);
                FieldValue93 := 1;
                FieldValue95 := 7;
              end else begin
                inc(FieldCount43, FieldIndex12-1);
                dec(FieldCount44, FieldIndex12-1);
                inc(FieldCount45, FieldIndex12-1);
                FieldCount46 := ElapsedTime(FieldData36);
                CompBUpdateCompB3(Arg5);
                FieldValue95 := 1;
                NewTimer(FieldValue96, FieldWord72);                  { Start the timeout. }
              end;
            end;
            84: begin
              case PByte(FieldPtr37)^ of
                67: begin
                  FieldData37(Arg5);
                  CompBUpdateCompB3(Arg5);
                  FieldValue95 := 9;
                end;
                73: begin
                  CompBUpdateCompB3(Arg5);
                  Num6 := 4;
                  Value8 := 0;
                  while (Num6<=FieldIndex12-1) and ((PItems4(FieldPtr37)^[Num6]>='0') and (PItems4(FieldPtr37)^[Num6]<=
  '9')) do
    begin
                    Temp15 := Temp15+PItems4(FieldPtr37)^[Num6];
                    inc(Num6);
                  end;
                  val(Temp15, FieldCount44, Num6);                    { Read the number and return the error position. }
                  if Num6<>0 then begin
                    FieldCount44 := 0;
                  end;
                  FieldCount47 := FieldCount44;
                  FieldCount48 := 0;
                  FieldCount49 := 0;
                  FieldValue95 := 1;
                end;
                102: begin
                  CompBCloseFile(Arg5);
                  FieldValue95 := 1;
                end;
              else
                CompArea6View2(FieldPtr35, 19914);
                CompBUpdateCompB7(Arg5, 'NInvalid T Packet');
                FieldValue95 := 7;
              end;
            end;
            70: begin
              CompArea6View2(FieldPtr35, 19988);
              CompBUpdateCompB3(Arg5);
              FieldValue95 := 9;
            end;
          else
            CompArea6View2(FieldPtr35, 19914);
            CompBUpdateCompB7(Arg5, 'NUnknown packet type');
            FieldValue95 := 7;
          end;
        end;
        6: begin
          CompArea6View2(FieldPtr35, 12923);
          inc(FieldWord73);
          inc(FieldWord74);
          if FieldWord73>10 then begin
            CompBUpdateCompB7(Arg5, 'ATimeout');
            FieldValue95 := 7;
          end else begin
            FieldValue95 := 1;
          end;
        end;
        7: begin
          FieldWord76 := PortStatus;
          FieldValue95 := 8;
          FieldValue101 := 0;
          NewTimer(FieldValue96, FieldWord78);                        { Start the timeout. }
        end;
        8: begin
          if CompBGetCompB5(Arg5) then begin
            ApMiscUpdateApMisc(FieldWord76);
            FieldValue93 := 1;
            FieldValue95 := 9;
          end;
        end;
        9: begin
          FieldWord75 := PortStatus;
          Total2 := FieldCount47;
          FieldData37(Arg5);
          ApMiscUpdateApMisc(FieldWord75);
          FieldCount47 := Total2;
          if PortStatus<>0 then begin
            FieldData38(Arg5, 2);
          end else begin
            FieldData38(Arg5, 1);
          end;
          ShowLastStatus(Arg5);
          FlushInBuffer(longint(FieldPtr35));
          PFields13(FieldPtr35)^.f := 0;
          FieldValue95 := 10;
        end;
      end;
    end;
    case FieldValue95 of
      5, 9, 4, 6, 7: begin
        CompBGetPacket := 0;
      end;
      0, 1, 2, 8, 3: begin
        CompBGetPacket := 1;
      end;
      10: begin
        CompBGetPacket := 2;
      end;
    end;
    FieldWord75 := PortStatus;
  end;
end;


{ Call CompBUpdateCompB22 and FieldData40. }
procedure CompBUpdateCompB23(Arg5: pointer);
var
  Value6: byte;
  Temp14: TByteArray4;  { temp14 }

begin
  with PView63(PPointer(Arg5)^)^ do begin
    CompBUpdateCompB22(Arg5);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      Value6 := CompBGetPacket(Arg5);
      if Value6=1 then begin
        FieldData40(Arg5);
      end;
    until Value6=2;
  end;
end;


{ Leave state unchanged; this entry has an empty body. }
procedure CompBUpdateCompB24(Arg6: word; Arg5: word);

begin
end;

end.
