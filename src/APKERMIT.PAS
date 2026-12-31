{ Kermit packet handling and file transfers. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ApKermit;
interface
uses Imports;
function AllocateApKermit2(Arg5: pointer): boolean;
procedure FreeApKermit2(Arg5: pointer);
procedure SetApKermit16(Arg5: pointer);
procedure InitKermit(var Arg8; Arg5: longint);
procedure ApKermitSetStatus(var Arg7; Arg6: longint; Arg4: TByteArray13; Arg5: word);
procedure FreeApKermit3(var Arg5);
procedure SetApKermit17(Arg4: pointer; Arg5: word);
procedure SetApKermit5(Arg4: pointer; Arg5: byte);
procedure DispatchApKermit2(Arg5: pointer);
procedure PutToChar(Arg4: pointer; Arg5: byte);
procedure SetApKermit9(Arg8: pointer; Arg4: byte; Arg5: word);
procedure ApKermitCheckStatus(Arg10: pointer; var Arg8; Arg4: word; Arg5: byte);
procedure RunApKermit(Arg5: pointer);
procedure ProcessApKermit(Arg4: pointer; Arg5: byte);
procedure ApKermitCopyData5(Arg8: pointer; Arg5: string);
procedure SetApKermit18(Arg5: pointer);
procedure RunApKermit8(Arg5: pointer);
function GetApKermit14(Arg5: pointer): boolean;
procedure SetApKermit2(Arg5: pointer);
procedure PollApKermit2(Arg9: pointer; var Arg10; var Arg8; var Arg5);
procedure ApKermitSetStatus2(Arg5: pointer);
function GetApKermit15(Arg4: pointer; Arg5: integer): integer;
function GetApKermit16(Arg4: pointer; Arg5: word): word;
function GetApKermit17(Arg5: pointer): boolean;
function GetApKermit18(Arg5: pointer): boolean;
function GetApKermit19(Arg4: pointer; Arg5: word): integer;
procedure SetApKermit19(Arg4: pointer; Arg5: word);
procedure RunApKermit9(Arg4: pointer; Arg5: byte);
function GetApKermit20(Arg8: pointer; Arg4: byte; Arg5: byte): boolean;
function GetApKermit21(Arg5: pointer): byte;
function GetApKermit22(Arg5: pointer): byte;
function GetApKermit23(Arg8: pointer; Arg4: byte; Arg5: byte): byte;
procedure ApKermitCopyData6(Arg4: pointer; Arg5: byte);
procedure RunApKermit5(Arg5: pointer);
procedure SetApKermit20(Arg4: pointer; Arg5: byte);
function GetApKermit24(Arg4: pointer; Arg5: byte): word;
procedure ApKermitSetStatus3(Arg5: pointer);
function GetApKermit25(Arg8: pointer; Arg4: byte; Arg5: byte): byte;
procedure ApKermitSetStatus4(Arg5: pointer);
procedure ApKermitRemoveFile2(Arg5: pointer);
procedure ApKermitSetStatus5(Arg5: pointer);
procedure ApKermitCopyData(Arg5: pointer);
procedure SetApKermit14(Arg5: pointer);
procedure ApKermitWriteText(Arg5: pointer);
procedure ApKermitCopyData7(Arg4: pointer; Arg5: word);
procedure ApKermitCopyData2(Arg5: pointer);
procedure ApKermitSetStatus6(Arg5: pointer);
procedure ApKermitCopyData4(Arg5: pointer);
function ApKermitCheckStatus2(Arg5: pointer): boolean;
procedure RunApKermit6(Arg5: pointer);
procedure ApKermitSetStatusFile(Arg5: pointer);
procedure ApKermitSetStatus8(Arg5: pointer);
function ApKermitSetStatusProtocol(Arg5: pointer): byte;
procedure ApKermitCheckStatus3(Arg5: pointer);
procedure ApKermitSetStatus9(Arg5: pointer);
function ApKermitSetStatus10(Arg5: pointer): byte;
procedure ApKermitCheckStatus4(Arg5: pointer);
implementation

{ Return GetSmalHel3(FieldValue, FieldValue2*FieldWord). }
function AllocateApKermit2(Arg5: pointer): boolean;

begin
  with PView2(Arg5)^ do begin
    with PView(FieldPtr)^ do begin
      AllocateApKermit2 := GetSmalHel3(FieldValue, FieldValue2*FieldWord);
    end;
  end;
end;


{ Call UpdateSmalHel3. }
procedure FreeApKermit2(Arg5: pointer);

begin
  with PView4(Arg5)^ do begin
    with PView3(FieldPtr2)^ do begin
      UpdateSmalHel3(FieldValue3, FieldValue4*FieldWord2);
    end;
  end;
end;


{ Update FieldValue5, FieldCount, FieldWord3. }
procedure SetApKermit16(Arg5: pointer);

begin
  with PView6(Arg5)^ do begin
    with PView5(FieldPtr3)^ do begin
      FieldValue5 := 7;
      FieldCount := 0;
      FieldWord3 := KermitLocal;
      FieldValue6 := 0;
      FieldValue8 := 0;
      FieldValue9 := 0;
      FieldData := KermitLocalView;
      FieldValue10 := 32;
      FieldValue11 := DgroArea114;
      FieldValue7 := 1;
      FieldValue12 := 0;
      FieldWord4 := DgroArea116;
      FieldWord5 := KermArea2;
    end;
  end;
end;


{ Call ApKermitSetStatus. }
procedure InitKermit(var Arg8; Arg5: longint);

begin
  ApKermitSetStatus(byte(Arg8), Arg5, KermitLocalView, ExtPArea24);
end;


{ Update FieldCount2, FieldCount3, FieldCount4 and call ApMiscUpdateApMisc. }
procedure ApKermitSetStatus(var Arg7; Arg6: longint; Arg4: TByteArray13; Arg5: word);
var
  Total: longint;  { argument to ApAbsPclSetStatus }
  ArgView: TByteArray13 absolute Arg4;
  ArgView2: TFields absolute Arg4;
  ArgView3: byte absolute Arg4;
  ArgView4: TFields2 absolute Arg4;
  ArgView5: TFields3 absolute Arg4;

begin
  ApMiscUpdateApMisc(0);
  with PView7(@Arg7)^ do begin
    FieldCount2 := 0;
  end;
  ApAbsPclSetStatus(Total, pointer(Arg6), Arg5);
  if PortStatus=0 then begin
    if not GetSmalHel3(pointer(Arg7), 290) then begin
      CompArea6(Arg6, 8);
      FreeApAbsPcl4(Total);
    end else begin
      with PView8(pointer(Arg7))^ do begin
        FieldCount3 := 0;
        FieldCount4 := 0;
        FieldCount5 := 0;
      end;
      PLongint(pointer(Arg7))^ := Total;
      with PView10(pointer(Arg7))^ do begin
        with PView9(FieldPtr4)^ do begin
          SetApKermit16(pointer(Arg7));
          FieldCount6 := longint(@ApKermitRemoveFile2);
          FieldData2 := ArgView;
          if ArgView2.f=0 then begin
            FieldWord6 := ArgView3;
          end else begin
            FieldWord6 := ArgView2.f;
          end;
          if ArgView4.f=0 then begin
            FieldValue14 := 1;
          end else begin
            FieldValue14 := ArgView4.f;
          end;
          FieldValue13 := KermitStatesView[ArgView5.f-48];
        end;
        if not GetSmalHel3(FieldValue15, 1024) or not GetSmalHel3(FieldValue16, 1024) then begin
          CompArea6(Arg6, 8);
        end else if not AllocateApKermit2(pointer(Arg7)) then begin
          CompArea6(Arg6, 8);
        end else begin
          exit;
        end;
      end;
      FreeApKermit3(pointer(Arg7));
    end;
  end;
end;


{ Call FreeApKermit2 and FreeApAbsPcl4. }
procedure FreeApKermit3(var Arg5);

begin
  with PView12(pointer(Arg5))^ do begin
    with PView11(FieldPtr5)^ do begin
    end;
    FreeApKermit2(pointer(Arg5));
    FreeApAbsPcl4(FieldPtr5);
    UpdateSmalHel3(FieldValue18, 1024);
    UpdateSmalHel3(FieldValue19, 1024);
  end;
  UpdateSmalHel3(pointer(Arg5), 290);
end;


{ Update FieldValue20, FieldWord7, FieldWord9 and call CompArea6. }
procedure SetApKermit17(Arg4: pointer; Arg5: word);

begin
  with PView16(Arg4)^ do begin
    with PView15(FieldPtr6)^ do begin
      if Arg5>1024 then begin
        CompArea6(FieldCount7, 18904);
      end else begin
        FreeApKermit2(Arg4);
        if Arg5>0 then begin
          SetFlag(FieldWord8, 8192);                                  { Set the selected bits. }
          with PView13(@FieldValue22)^ do begin
            FieldValue20 := FieldValue20 or 2;
            FieldWord7 := Arg5;
          end;
          FieldWord9 := Arg5;
        end else begin
          ClearFlag(FieldWord8, 8192);
          with PView14(@FieldValue22)^ do begin
            FieldValue21 := FieldValue21 and 253;
          end;
          FieldWord9 := 80;
        end;
        if not AllocateApKermit2(Arg4) then begin
          CompArea6(FieldCount7, 8);
        end;
      end;
    end;
  end;
end;


{ Update FieldCount8, FieldWord11. }
procedure SetApKermit5(Arg4: pointer; Arg5: byte);

begin
  with PView18(Arg4)^ do begin
    with PView17(FieldPtr7)^ do begin
      if (FieldValue23=0) or ((FieldValue24=49) or (FieldValue24=50)) then begin
        FieldCount8 := UpdateChecksum(Arg5, FieldWord10);
      end;
    end;
    if (FieldValue23=0) or (FieldValue24=51) then begin
      FieldWord11 := UpdateCrcKermit(Arg5, FieldWord11);
    end;
  end;
end;


{ Dispatch on FieldValue27 and call FaxCArea30. }
procedure DispatchApKermit2(Arg5: pointer);
var
  Num: word;
  Num2: byte;
  Temp: TByteArray1;  { temp }

begin
  with PView20(Arg5)^ do begin
    with PView19(FieldPtr8)^ do begin
      if FieldValue26<>0 then begin
        FieldValue27 := FieldValue28;
      end else begin
        FieldValue27 := 49;
      end;
      case FieldValue27 of
        49: begin
          Num := FieldValue25;
          Num2 := byte(ToChar(char((Num shr 6+Num) and 63)));
          FaxCArea30(FieldCount9, Num2);
        end;
        50: begin
          Num := FieldWord12;
          Num2 := byte(ToChar(char(Num shr 6 and 63)));
          FaxCArea30(FieldCount9, Num2);
          Num2 := byte(ToChar(char(Num and 63)));
          FaxCArea30(FieldCount9, Num2);
        end;
        51: begin
          Num := FieldWord13;
          Num2 := byte(ToChar(char(Num shr 12 and 15)));
          FaxCArea30(FieldCount9, Num2);
          Num2 := byte(ToChar(char(Num shr 6 and 63)));
          FaxCArea30(FieldCount9, Num2);
          Num2 := byte(ToChar(char(Num and 63)));
          FaxCArea30(FieldCount9, Num2);
        end;
      end;
    end;
  end;
end;


{ Call FaxCArea30. }
procedure PutToChar(Arg4: pointer; Arg5: byte);
var
  Num3: TByteArray8;

begin
  FaxCArea30(PLongint(PPointer(Arg4)^)^, ord(ToChar(char(Arg5))));
end;


{ Update FieldCount10, FieldWord15, FieldWord16 and call FaxCArea30. }
procedure SetApKermit9(Arg8: pointer; Arg4: byte; Arg5: word);
var
  Value: byte;
  ArgView6: byte absolute Arg5;

begin
  with PView22(Arg8)^ do begin
    with PView21(FieldPtr9)^ do begin
      FieldCount10 := 0;
      FieldWord15 := 0;
      FaxCArea30(FieldCount11, 1);
      if Arg5<=96 then begin
        PutToChar(Arg8, ArgView6);
        PutToChar(Arg8, FieldValue29);
        FaxCArea30(FieldCount11, Arg4);
        SetApKermit5(Arg8, ord(ToChar(char(ArgView6))));
        SetApKermit5(Arg8, ord(ToChar(char(FieldValue29))));
        SetApKermit5(Arg8, Arg4);
      end else begin
        dec(Arg5, 2);
        PutToChar(Arg8, 0);
        PutToChar(Arg8, FieldValue29);
        FaxCArea30(FieldCount11, Arg4);
        Value := 32;
        inc(Value, ord(ToChar(char(FieldValue29))));
        inc(Value, Arg4);
        PutToChar(Arg8, Arg5 div 95);
        inc(Value, ord(ToChar(char(Arg5 div 95))));
        PutToChar(Arg8, Arg5 mod 95);
        inc(Value, ord(ToChar(char(Arg5 mod 95))));
        Value := (Value+Value shr 6) and 63;
        PutToChar(Arg8, Value);
        SetApKermit5(Arg8, ord(ToChar(char(0))));
        SetApKermit5(Arg8, ord(ToChar(char(FieldValue29))));
        SetApKermit5(Arg8, Arg4);
        SetApKermit5(Arg8, ord(ToChar(char(Arg5 div 95))));
        SetApKermit5(Arg8, ord(ToChar(char(Arg5 mod 95))));
        SetApKermit5(Arg8, ord(ToChar(char(Value))));
      end;
      FieldWord16 := FieldWord14;
    end;
  end;
end;


{ Call ApComUpdateApCom12 and CompArea6. }
procedure ApKermitCheckStatus(Arg10: pointer; var Arg8; Arg4: word; Arg5: byte);
var
  Num: word;
  Num4: word;
  Num3: TByteArray4;

begin
  with PView23(PPointer(Arg10)^)^ do begin
    if Arg4=0 then begin
      exit;
    end;
    ApComUpdateApCom12(pointer(FieldCount12), byte(Arg8), Arg4, Num);
    if (PortStatus<>0) or (Num<>Arg4) then begin
      CompArea6(FieldCount12, 12921);
    end else begin
      for Num4 := 1 to Arg4 do begin
        SetApKermit5(Arg10, TItems(Arg8)[Num4]);
      end;
    end;
  end;
end;


{ Call FaxCArea30. }
procedure RunApKermit(Arg5: pointer);

begin
  with PView25(Arg5)^ do begin
    with PView24(FieldPtr10)^ do begin
      FaxCArea30(FieldCount13, FieldValue30);
    end;
  end;
end;


{ Call FaxCArea30 and SetApKermit9. }
procedure ProcessApKermit(Arg4: pointer; Arg5: byte);
var
  Num: word;
  Num2: byte;

begin
  with PView28(Arg4)^ do begin
    with PView27(FieldPtr11)^ do begin
      with PView26(@FieldValue33)^ do begin
        for Num2 := 1 to FieldValue31 do begin
          FaxCArea30(FieldCount14, FieldValue32);
        end;
      end;
    end;
    Num := KermitSendView[FieldValue34-48]+FieldWord17;
    SetApKermit9(Arg4, Arg5, Num);
    ApKermitCheckStatus(Arg4, PByte(FieldPtr12)^, FieldWord17, Arg5);
  end;
  DispatchApKermit2(Arg4);
  RunApKermit(Arg4);
end;


{ Update FieldWord18, FieldWord19 and call move. }
procedure ApKermitCopyData5(Arg8: pointer; Arg5: string);
var
  ArgView6: byte absolute Arg5;
  ArgView7: TFields4 absolute Arg5;

begin
  with PView30(Arg8)^ do begin
    with PView29(FieldPtr13)^ do begin
      FieldWord18 := Inc64(FieldWord18);
    end;
    FieldWord19 := ArgView6;
    move(ArgView7.f, PByte(FieldPtr14)^, FieldWord19);                { Copy the data to the destination. }
  end;
  ProcessApKermit(Arg8, 69);
end;


{ Update FieldWord21, FieldWord20 and call ApKermitCopyData5. }
procedure SetApKermit18(Arg5: pointer);
var
  Value: byte;
  Num2: TByteArray1;

begin
  with PView32(Arg5)^ do begin
    with PView31(FieldPtr15)^ do begin
      if KermitQuote<>0 then begin
        ApKermitCopyData5(Arg5, 'Canceled');
      end else if FieldValue35<>0 then begin
        Value := KermitRecvView[FieldValue36-48];
        PByte(FieldPtr16)^ := 90;
        SetApKermit9(Arg5, 89, Value+1);
        ApKermitCheckStatus(Arg5, PByte(FieldPtr16)^, 1, 89);
        DispatchApKermit2(Arg5);
        RunApKermit(Arg5);
      end else begin
        FieldWord21 := 1;
        PByte(FieldPtr16)^ := 68;
        FieldWord20 := Inc64(FieldWord20);
        ProcessApKermit(Arg5, 90);
      end;
    end;
  end;
end;


{ Call SetApKermit18 and CompArea6. }
procedure RunApKermit8(Arg5: pointer);
var
  Num5: TByteArray6;

begin
  with PView33(PPointer(Arg5)^)^ do begin
    SetApKermit18(Arg5);
    CompArea6(FieldCount15, 9902);
  end;
end;


{ Call RunApKermit8 and compute the return value. }
function GetApKermit14(Arg5: pointer): boolean;
var
  Num6: TByteArray9;

begin
  if PFields5(PLongint(PPointer(Arg5)^)^)^.f<>0 then begin
    RunApKermit8(Arg5);
    GetApKermit14 := true;
  end else begin
    GetApKermit14 := false;
  end;
end;


{ Update FieldCount16, FieldWord22, FieldCount17. }
procedure SetApKermit2(Arg5: pointer);
var
  Num4: TByteArray4;

begin
  with PView34(PPointer(Arg5)^)^ do begin
    if FieldValue37=0 then begin
      FieldCount16 := 0;
      FieldWord22 := 0;
    end;
    FieldCount17 := 0;
    FieldCount18 := 0;
    FieldCount19 := 0;
    FieldWord23 := 0;
    FieldWord24 := 0;
  end;
end;


{ Apply inc to word. }
procedure PollApKermit2(Arg9: pointer; var Arg10; var Arg8; var Arg5);
var
  Value: byte;
  Num: byte;
  Num2: byte;
  Num4: byte;

begin
  with PView36(Arg9)^ do begin
    Value := 0;
    Num := 0;
    Num2 := 0;
    Num4 := 0;
    word(Arg5) := 1;
    with PView35(@FieldValue41)^ do begin
      repeat
        byte(Arg10) := PByteArray2(FieldPtr17)^[word(Arg8)];
        inc(word(Arg8));
        if (byte(Arg10)=FieldValue38) and ((FieldValue42<>0) and (Num2=0)) then begin
          if Num<>0 then begin
            exit;
          end;
          Num2 := 1;
        end else if byte(Arg10)=FieldValue39 then begin
          if Num<>0 then begin
            if Num2<>0 then begin
              byte(Arg10) := byte(Arg10) or 128;
            end;
            exit;
          end else begin
            Num := 1;
          end;
        end else if (byte(Arg10)=FieldValue40) and ((FieldValue43<>0) and (Num4=0)) then begin
          if Num<>0 then begin
            if Num2<>0 then begin
              byte(Arg10) := byte(Arg10) or 128;
            end;
            exit;
          end else begin
            byte(Arg10) := PByteArray2(FieldPtr17)^[word(Arg8)];
            inc(word(Arg8));
            Num4 := 1;
            word(Arg5) := ord(UnChar(char(byte(Arg10))));
          end;
        end else begin
          Value := 1;
          if Num2<>0 then begin
            if FieldValue42<>0 then begin
              byte(Arg10) := byte(Arg10) or 128;
            end;
          end;
          if Num<>0 then begin
            if (FieldValue39 or 128=byte(Arg10)) or ((FieldValue43<>0) and (FieldValue40 or 128=byte(Arg10)) or ((
  FieldValue42<>0) and (
    FieldValue38 or 128=byte(Arg10)) or (byte(Arg10)=FieldValue40))) then begin
            end else begin
              byte(Arg10) := byte(Ctl(char(byte(Arg10))));
            end;
          end;
        end;
      until Value<>0;
    end;
  end;
end;


{ Dispatch on FieldValue44 and call ApMiscUpdateApMisc, CompArea4. }
procedure ApKermitSetStatus2(Arg5: pointer);
var
  Value: byte;

begin
  with PView38(Arg5)^ do begin
    with PView37(FieldPtr18)^ do begin
      ApMiscUpdateApMisc(9938);
      if FieldValue44<>0 then begin
        FieldCount20 := FieldCount22;
        FieldWord25 := FieldWord26;
      end;
      while (CompArea5(FieldCount21)<>0) and (FieldValue44<>7) do begin
        CompArea4(FieldCount21, Value);
        if PortStatus<>0 then begin
          exit;
        end;
        case FieldValue44 of
          0: begin
            if Value=1 then begin
              FieldValue44 := 1;
              FieldCount20 := 0;
              FieldWord25 := 0;
              FieldValue45 := 32;
            end;
          end;
          1: begin
            FieldValue44 := 2;
            SetApKermit5(Arg5, Value);
            Value := byte(UnChar(char(Value)));
            FieldFlag := Value=0;
            FieldIndex := Value;
          end;
          2: begin
            FieldValue44 := 3;
            SetApKermit5(Arg5, Value);
            inc(FieldValue45, Value);
            Value := byte(UnChar(char(Value)));
            FieldWord27 := Value;
          end;
          3: begin
            FieldValue46 := Value;
            SetApKermit5(Arg5, Value);
            inc(FieldValue45, Value);
            if FieldFlag then begin
              FieldValue44 := 4;
            end else begin
              FieldValue44 := 7;
            end;
          end;
          4: begin
            FieldValue44 := 5;
            SetApKermit5(Arg5, Value);
            inc(FieldValue45, Value);
            Value := byte(UnChar(char(Value)));
            FieldIndex := Value*95;
          end;
          5: begin
            FieldValue44 := 6;
            SetApKermit5(Arg5, Value);
            inc(FieldValue45, Value);
            Value := byte(UnChar(char(Value)));
            inc(FieldIndex, Value);
          end;
          6: begin
            FieldValue44 := 7;
            FieldValue45 := (FieldValue45+FieldValue45 shr 6) and 63;
            SetApKermit5(Arg5, Value);
            Value := byte(UnChar(char(Value)));
            if Value<>FieldValue45 then begin
              CompArea6(FieldCount21, 19915);
            end;
            inc(FieldIndex, 2);
          end;
        end;
      end;
      if FieldValue44=7 then begin
        ApMiscUpdateApMisc(9937);
        if FieldValue47<>0 then begin
          dec(FieldIndex, KermitIdleView[FieldValue48-48]);
        end else begin
          dec(FieldIndex, KermitWait);
        end;
        if FieldIndex<0 then begin
          FieldIndex := 0;
        end;
      end else begin
        ApMiscUpdateApMisc(9938);
        FieldCount22 := FieldCount20;
        FieldWord26 := FieldWord25;
      end;
    end;
  end;
end;


{ Return Arg5. }
function GetApKermit15(Arg4: pointer; Arg5: integer): integer;

begin
  with PView39(Arg4)^ do begin
    inc(Arg5);
    if FieldValue49<Arg5 then begin
      Arg5 := 1;
    end;
  end;
  GetApKermit15 := Arg5;
end;


{ Return Arg5. }
function GetApKermit16(Arg4: pointer; Arg5: word): word;

begin
  with PView40(Arg4)^ do begin
    dec(Arg5);
    if Arg5=0 then begin
      Arg5 := FieldValue50;
    end;
  end;
  GetApKermit16 := Arg5;
end;


{ Return boolean(FieldData3[GetApKermit15(Arg5, FieldValue51)].a). }
function GetApKermit17(Arg5: pointer): boolean;
var
  Num2: TByteArray2;

begin
  with PView41(Arg5)^ do begin
    GetApKermit17 := boolean(FieldData3[GetApKermit15(Arg5, FieldValue51)].a);
  end;
end;


{ Set the result to true or false. }
function GetApKermit18(Arg5: pointer): boolean;
var
  Num2: integer;

begin
  with PView42(Arg5)^ do begin
    GetApKermit18 := true;
    for Num2 := 1 to FieldValue52 do begin
      if FieldData4[Num2].a<>0 then begin
        exit;
      end;
    end;
  end;
  GetApKermit18 := false;
end;


{ Set the result to -1 or Num4. }
function GetApKermit19(Arg4: pointer; Arg5: word): integer;
var
  Num4: integer;

begin
  with PView43(Arg4)^ do begin
    GetApKermit19 := -1;
    for Num4 := 1 to FieldValue53 do begin
      if FieldData5[Num4].a=Arg5 then begin
        GetApKermit19 := Num4;
        exit;
      end;
    end;
  end;
end;


{ Call PView44. }
procedure SetApKermit19(Arg4: pointer; Arg5: word);
var
  Num: word;

begin
  with PView44(Arg4)^ do begin
    Num := GetApKermit19(Arg4, Arg5);
    if Num<>65535 then begin
      FieldData6[Num].a := 0;
    end;
  end;
end;


{ Call PollApKermit2 and PItems. }
procedure RunApKermit9(Arg4: pointer; Arg5: byte);
var
  Num: word;
  Num4: word;
  Num5: word;
  Num3: word;
  Num6: word;
  Num7: word;
  Value2: byte;
  Value3: byte;

  { Call PollApKermit2 and PItems. }
  procedure ApKermitClearBuffer2;

  begin
    with PView46(Arg4)^ do begin
      with PView45(FieldPtr19)^ do begin
        Value3 := lo(FieldData7(Arg4, PByte(FieldPtr20)^, 1024));
        inc(FieldCount23, 1024);
      end;
    end;
    Num4 := 1;
    Num6 := 1024;
  end;


begin
  with PView48(Arg4)^ do begin
    with PView47(FieldPtr21)^ do begin
      Num := word(Arg5-1)*FieldWord28;
      Num5 := Num+FieldData9[Arg5].a;
      Num4 := 1;
      Value3 := 0;
      repeat
        PollApKermit2(Arg4, Value2, Num, Num3);
        if Num3=1 then begin
          PItems(FieldPtr22)^[Num4] := Value2;
          inc(Num4);
        end else begin
          Num6 := 1024-(Num4-1);
          Num7 := Num3;
          repeat
            if Num6>=Num7 then begin
              fillchar(PItems(FieldPtr22)^[Num4], Num7, Value2);      { Initialise the work area. }
              inc(Num4, Num7);
              Num7 := 0;
            end else begin
              fillchar(PItems(FieldPtr22)^[Num4], Num6, Value2);
              inc(Num4, Num6);
              dec(Num7, Num6);
            end;
            if Num4=1025 then begin
              ApKermitClearBuffer2;
            end;
          until (Num7=0) or (Value3<>0);
        end;
        if Num4=1025 then begin
          ApKermitClearBuffer2;
        end;
      until (Num=Num5) or (Value3<>0);
      if Num4<>1 then begin
        Value3 := lo(FieldData8(Arg4, PByte(FieldPtr22)^, Num4-1));
        inc(FieldCount24, Num4-1);
      end;
    end;
  end;
end;


{ Set the result to Num2<32 or abs(Num2)>32. }
function GetApKermit20(Arg8: pointer; Arg4: byte; Arg5: byte): boolean;
var
  Num2: integer;
  Num4: TByteArray1;

begin
  with PView49(Arg8)^ do begin
  end;
  Num2 := Arg4-Arg5;
  if Num2>0 then begin
    GetApKermit20 := Num2<32;
  end else begin
    GetApKermit20 := abs(Num2)>32;
  end;
end;


{ Set the result to FieldValue55 or FieldData10[FieldValue56].a. }
function GetApKermit21(Arg5: pointer): byte;

begin
  with PView50(Arg5)^ do begin
    if FieldValue54=1 then begin
      GetApKermit21 := FieldValue55;
    end else begin
      GetApKermit21 := FieldData10[FieldValue56].a;
    end;
  end;
end;


{ Set the result to FieldValue60 or Num4. }
function GetApKermit22(Arg5: pointer): byte;
var
  Num: byte;
  Num2: TByteArray1;
  Num4: byte;

begin
  with PView53(Arg5)^ do begin
    with PView52(FieldPtr23)^ do begin
      if FieldValue59=1 then begin
        GetApKermit22 := FieldValue60;
      end else begin
        Num := lo(GetApKermit16(Arg5, FieldValue61));
        Num4 := 0;
        repeat
          with PView51(@FieldData11[Num].a)^ do begin
            if (FieldValue57<>0) or (FieldValue58=0) then begin
              inc(Num4);
            end;
            Num := lo(GetApKermit16(Arg5, Num));
          end;
        until Num=FieldValue61;
        inc(Num4, FieldValue60);
        if Num4>64 then begin
          dec(Num4, 64);
        end;
        GetApKermit22 := Num4;
      end;
    end;
  end;
end;


{ Set the result to Arg4-Arg5 or Arg4+64-Arg5. }
function GetApKermit23(Arg8: pointer; Arg4: byte; Arg5: byte): byte;
var
  Num: TByteArray1;

begin
  with PView54(Arg8)^ do begin
  end;
  if Arg4>Arg5 then begin
    GetApKermit23 := Arg4-Arg5;
  end else begin
    GetApKermit23 := Arg4+64-Arg5;
  end;
end;


{ Update FieldValue62, FieldValue63 and call RunApKermit9. }
procedure ApKermitCopyData6(Arg4: pointer; Arg5: byte);
var
  Value: byte;
  Num: byte;
  Num4: word;
  Num5: word;

begin
  with PView56(Arg4)^ do begin
    with PView55(FieldPtr24)^ do begin
      Num := FieldData12[FieldValue62].a;
      if GetApKermit20(Arg4, Arg5, Num) then begin
        Num5 := GetApKermit23(Arg4, Arg5, Num);
        for Num4 := 1 to Num5 do begin
          FieldValue62 := lo(GetApKermit15(Arg4, FieldValue62));
          if FieldValue62=FieldValue63 then begin
            if FieldData13[FieldValue63].a<>0 then begin
              RunApKermit9(Arg4, FieldValue63);
              FieldData13[FieldValue63].a := 0;
              FieldData14[FieldValue63].a := 0;
            end;
            FieldValue63 := lo(GetApKermit15(Arg4, FieldValue63));
          end;
        end;
        Num4 := FieldValue62;
      end else begin
        Value := Num;
        Num4 := FieldValue62;
        while Value<>Arg5 do begin
          Value := Dec64(Value);
          Num4 := GetApKermit16(Arg4, Num4);
        end;
      end;
      FieldData15[Num4].a := Arg5;
      FieldData14[Num4].a := 1;
      FieldData16[Num4].a := FieldWord30;
      FieldData13[Num4].a := 1;
      { Copy the data to the destination. }
      move(PByte(FieldPtr25)^, PByteArray2(FieldCount25)^[(Num4-1)*FieldWord29], FieldWord30);
    end;
  end;
end;


{ Call SetApKermit9 and DispatchApKermit2. }
procedure RunApKermit5(Arg5: pointer);

begin
  with PView57(Arg5)^ do begin
  end;
  SetApKermit9(Arg5, 78, 3);
  DispatchApKermit2(Arg5);
  RunApKermit(Arg5);
end;


{ Call SetApKermit9 and DispatchApKermit2. }
procedure SetApKermit20(Arg4: pointer; Arg5: byte);
var
  Value: byte;
  Num: byte;

begin
  with PView59(Arg4)^ do begin
    with PView58(FieldPtr26)^ do begin
      Value := KermitEndView[FieldValue65-48];
      Num := FieldValue64;
      FieldWord31 := Arg5;
      SetApKermit9(Arg4, 89, Value);
      DispatchApKermit2(Arg4);
      RunApKermit(Arg4);
      FieldWord31 := Num;
    end;
  end;
end;


{ Call PollApKermit2 and compute the return value. }
function GetApKermit24(Arg4: pointer; Arg5: byte): word;
var
  Num4: word;
  Num5: word;
  Num3: word;
  Num6: word;
  Num8: TByteArray1;

begin
  with PView61(Arg4)^ do begin
    with PView60(FieldPtr27)^ do begin
      Num4 := word(Arg5-1)*FieldWord32;
    end;
    Num3 := Num4+FieldData17[Arg5].a;
  end;
  Num5 := 1;
  repeat
    PollApKermit2(Arg4, Num8, Num4, Num6);
    inc(Num5, Num6);
  until Num4=Num3;
  GetApKermit24 := Num5-1;
end;


{ Update FieldCount28, FieldWord33 and call ApMiscUpdateApMisc. }
procedure ApKermitSetStatus3(Arg5: pointer);
var
  Num: word;
  Num4: word;

begin
  with PView63(Arg5)^ do begin
    with PView62(FieldPtr28)^ do begin
      ApMiscUpdateApMisc(0);
      if (GetApKermit20(Arg5, FieldValue67, GetApKermit21(Arg5)) or (GetApKermit21(Arg5)=FieldWord34)) and (GetApKermit20(
  Arg5, GetApKermit22(Arg5),
    FieldValue67) or (GetApKermit22(Arg5)=FieldWord34)) then begin
        ApKermitCopyData6(Arg5, FieldValue67);
        if PortStatus<>0 then begin
          exit;
        end;
        if GetApKermit20(Arg5, FieldValue67, FieldValue66) then begin
          Num := FieldWord33;
          repeat
            RunApKermit5(Arg5);
            Num := Inc64(Num);
          until Num=FieldWord34;
        end else if FieldWord34=FieldWord33 then begin
          Num4 := GetApKermit24(Arg5, FieldValue68);
          inc(FieldCount26, Num4);
          dec(FieldCount27, Num4);
          FieldCount28 := ElapsedTime(FieldData18);
        end;
        SetApKermit20(Arg5, FieldValue67);
        FieldWord33 := Inc64(FieldData19[FieldValue68].a);
      end else begin
        FieldWord33 := FieldWord33;
      end;
    end;
  end;
end;


{ Return Arg4. }
function GetApKermit25(Arg8: pointer; Arg4: byte; Arg5: byte): byte;
var
  Num: TByteArray1;

begin
  with PView64(Arg8)^ do begin
    inc(Arg4, Arg5);
    if Arg4>FieldValue69 then begin
      dec(Arg4, FieldValue69);
    end;
  end;
  GetApKermit25 := Arg4;
end;


{ Call RunApKermit9 and ApMiscUpdateApMisc. }
procedure ApKermitSetStatus4(Arg5: pointer);
var
  Num: word;
  Num4: word;
  Value4: byte absolute Num4;

begin
  with PView67(Arg5)^ do begin
    with PView66(FieldPtr29)^ do begin
      Num := GetApKermit25(Arg5, FieldValue72, 1);
      Num4 := Num;
      repeat
        with PView65(@FieldData20[Num4].a)^ do begin
          if FieldValue70<>0 then begin
            if FieldValue71<>0 then begin
              RunApKermit9(Arg5, Value4);
            end else begin
              ApMiscUpdateApMisc(2930);
              CompArea6(FieldCount29, 2930);
              exit;
            end;
          end;
        end;
        Num4 := GetApKermit25(Arg5, Value4, 1);
      until Num4=Num;
    end;
  end;
end;


{ Call ApAbsPclWriteBlock and erase. }
procedure ApKermitRemoveFile2(Arg5: pointer);

begin
  with PView69(Arg5)^ do begin
    with PView68(FieldPtr30)^ do begin
      if FieldValue73<>0 then begin
        ApAbsPclWriteBlock(Arg5);
        if (FieldWord35>=1) and (PByte(FieldPtr31)^=68) then begin
          erase(FieldData21);                                         { Remove the file from disk. }
          if ioresult=0 then begin
          end;
        end;
      end;
    end;
  end;
end;


{ Dispatch on FieldValue78 and call CompArea4, PItems. }
procedure ApKermitSetStatus5(Arg5: pointer);
var
  Value: byte;
  Num: TByteArray1;
  Num4: word;
  Num5: word;
  Num3: word;

begin
  with PView71(Arg5)^ do begin
    with PView70(FieldPtr32)^ do begin
      if FieldWord36>1024 then begin
        FieldWord36 := 1024;
      end;
      FieldWord37 := FieldWord36;
      if FieldWord38<>1 then begin
        FieldCount30 := FieldCount32;
        FieldWord39 := FieldWord40;
      end;
      if FieldValue75<>0 then begin
        FieldValue76 := FieldValue77;
      end else begin
        FieldValue76 := 49;
      end;
      while CompArea5(FieldCount31)<>0 do begin
        CompArea4(FieldCount31, Value);
        case FieldValue78 of
          0: begin
            PItems(FieldPtr33)^[FieldWord38] := Value;
            SetApKermit5(Arg5, Value);
            inc(FieldWord38);
            if FieldWord38>FieldWord36 then begin
              FieldValue78 := 1;
            end;
          end;
          1: begin
            FieldValue79 := byte(UnChar(char(Value)));
            if FieldValue76=49 then begin
              Num4 := FieldValue74;
              Num4 := (Num4 shr 6+Num4) and 63;
              if FieldValue79<>Num4 then begin
                CompArea6(FieldCount31, 9915);
              end else begin
                ApMiscUpdateApMisc(9954);
              end;
              exit;
            end else begin
              FieldValue78 := 2;
            end;
          end;
          2: begin
            FieldValue80 := byte(UnChar(char(Value)));
            if FieldValue76=50 then begin
              Num4 := FieldCount30 shr 6 and 63;
              Num5 := FieldCount30 and 63;
              if (FieldValue79<>Num4) or (FieldValue80<>Num5) then begin
                CompArea6(FieldCount31, 9915);
              end else begin
                ApMiscUpdateApMisc(9954);
              end;
              exit;
            end else begin
              FieldValue78 := 3;
            end;
          end;
          3: begin
            FieldValue81 := byte(UnChar(char(Value)));
            Num4 := FieldWord39 shr 12 and 15;
            Num5 := FieldWord39 shr 6 and 63;
            Num3 := FieldWord39 and 63;
            if (FieldValue79<>Num4) or ((FieldValue80<>Num5) or (FieldValue81<>Num3)) then begin
              CompArea6(FieldCount31, 9915);
            end else begin
              ApMiscUpdateApMisc(9954);
            end;
            exit;
          end;
        end;
      end;
      ApMiscUpdateApMisc(9955);
      FieldCount32 := FieldCount30;
    end;
    FieldWord40 := FieldWord39;
  end;
end;


{ Update FieldValue83, FieldData22 and call move. }
procedure ApKermitCopyData(Arg5: pointer);
var
  Temp2: TByteArray68;  { argument to FSplit }
  Temp3: TStr8;  { argument to FSplit }
  Temp4: TStr4;  { argument to FSplit }

begin
  with PView73(Arg5)^ do begin
    with PView72(FieldPtr34)^ do begin
      move(PByte(FieldPtr35)^, FieldValue82, FieldWord42);            { Copy the data to the destination. }
      FieldValue83 := FieldValue84;
      if not FlagIsSet(FieldWord41, 2) then begin
        FSplit(FieldValue83, Temp2, Temp3, Temp4);
        FieldData22 := ApmiApmoGetApmiApmo9(FieldText)+Temp3+Temp4;
        FieldData22 := UpdateApmiApmo4(FieldData22);
      end;
    end;
  end;
end;


{ Update FieldValue85, FieldValue93 and call SetApKermit9. }
procedure SetApKermit14(Arg5: pointer);
var
  Value: byte;
  Num2: TByteArray1;

begin
  with PView76(Arg5)^ do begin
    with PView75(FieldPtr36)^ do begin
      SetApKermit9(Arg5, 83, 16);
      with PView74(@FieldValue96)^ do begin
        FieldValue85 := FieldValue85 and 31;
        PutToChar(Arg5, FieldValue86);
        PutToChar(Arg5, FieldValue87);
        PutToChar(Arg5, FieldValue88);
        FaxCArea30(FieldCount33, ord(Ctl(char(FieldValue89))));
        PutToChar(Arg5, FieldValue90);
        FaxCArea30(FieldCount33, FieldValue91);
        FaxCArea30(FieldCount33, FieldValue92);
        FaxCArea30(FieldCount33, FieldValue93);
        FaxCArea30(FieldCount33, FieldValue94);
        PutToChar(Arg5, FieldValue95);
        PutToChar(Arg5, FieldValue85);
        PutToChar(Arg5, FieldWord43 div 95);
        PutToChar(Arg5, FieldWord43 mod 95);
        Value := FieldValue93;
        FieldValue93 := 49;
        SetApKermit5(Arg5, ord(ToChar(char(FieldValue86))));
        SetApKermit5(Arg5, ord(ToChar(char(FieldValue87))));
        SetApKermit5(Arg5, ord(ToChar(char(FieldValue88))));
        SetApKermit5(Arg5, ord(Ctl(char(FieldValue89))));
        SetApKermit5(Arg5, ord(ToChar(char(FieldValue90))));
        SetApKermit5(Arg5, FieldValue91);
        SetApKermit5(Arg5, FieldValue92);
        SetApKermit5(Arg5, Value);
        SetApKermit5(Arg5, FieldValue94);
        SetApKermit5(Arg5, ord(ToChar(char(FieldValue95))));
        SetApKermit5(Arg5, ord(ToChar(char(FieldValue85))));
        SetApKermit5(Arg5, ord(ToChar(char(FieldWord43 div 95))));
        SetApKermit5(Arg5, ord(ToChar(char(FieldWord43 mod 95))));
        DispatchApKermit2(Arg5);
        RunApKermit(Arg5);
        FlushInBuffer(FieldCount33);
        FieldValue93 := Value;
      end;
    end;
  end;
end;


{ Apply write to StdOutput. }
procedure ApKermitWriteText(Arg5: pointer);
var
  Num: integer;

begin
  with PView77(Arg5)^ do begin
    for Num := 1 to FieldWord44 do begin
      write(StdOutput, PItems5(FieldPtr37)^[Num]);                    { Send the next part of the output. }
    end;
  end;
end;


{ Update FieldWord47, FieldWord46 and call move. }
procedure ApKermitCopyData7(Arg4: pointer; Arg5: word);
var
  Num: word;

begin
  with PView79(Arg4)^ do begin
    with PView78(FieldPtr38)^ do begin
      FieldWord47 := FieldData23[Arg5].a;
      { Copy the data to the destination. }
      move(PByteArray2(FieldCount34)^[(Arg5-1)*FieldWord45], PByte(FieldPtr39)^, FieldWord47);
      Num := FieldWord46;
      FieldWord46 := FieldData24[Arg5].a;
      ProcessApKermit(Arg4, 68);
      FieldWord46 := Num;
    end;
  end;
end;


{ Update Temp5, FieldWord49 and call move. }
procedure ApKermitCopyData2(Arg5: pointer);
var
  Temp5: TStr79;  { ApmiApmoGetApmiApmo6 result }
  Temp6: TFields4 absolute Temp5;
  Value5: byte absolute Temp5;

begin
  with PView81(Arg5)^ do begin
    with PView80(FieldPtr40)^ do begin
      if FlagIsSet(FieldWord48, 8) then begin                         { Test the selected bits. }
        Temp5 := FieldText2;
      end else begin
        Temp5 := ApmiApmoGetApmiApmo6(FieldText2);
      end;
    end;
    move(Temp6.f, PByte(FieldPtr41)^, Value5);
    FieldWord49 := Value5;
  end;
  ProcessApKermit(Arg5, 70);
end;


{ Update FieldValue99, FieldValue100, FieldData25 and call ApMiscUpdateApMisc. }
procedure ApKermitSetStatus6(Arg5: pointer);
var
  Value: byte;
  Num2: word;
  Temp: word;  { temp }
  Num9: word;
  Value6: byte absolute Temp;

begin
  with PView84(Arg5)^ do begin
    with PView83(FieldPtr42)^ do begin
      ApMiscUpdateApMisc(0);
      FieldValue99 := 0;
      FieldValue100 := 0;
      FieldData25 := KermitRemote;
      move(PByte(FieldPtr43)^, FieldValue101, FieldWord54);           { Copy the data to the destination. }
      Value := FieldValue102;
      if (Value=FieldValue103) and ((Value>32) and (Value<63) or (Value>95) and (Value<127)) then begin
        FieldValue99 := 1;
      end;
      Value := FieldValue104;
      if (Value>32) and (Value<63) or (Value>95) and (Value<127) then begin
        FieldValue100 := 1;
        FieldValue105 := FieldValue104;
      end;
      if FieldValue100=0 then begin
        Value := FieldValue105;
        if ((Value>32) and (Value<63) or (Value>95) and (Value<127)) and (FieldValue104=89) then begin
          FieldValue100 := 1;
        end;
      end;
      { Test the selected bits. }
      if (FieldValue106 and 2<>0) and FlagIsSet(FieldWord51, 8192) then begin
        FieldValue107 := FieldValue107 or 2;
        Num2 := ord(UnChar(char(PFields10(FieldPtr43)^.f)))*95+ord(UnChar(char(PFields11(FieldPtr43)^.f)));
        if Num2=0 then begin
          FieldWord55 := FieldValue108;
        end else if (Num2>0) and (Num2<=1024) then begin
          FieldWord55 := Num2;
        end else begin
          FieldWord55 := 500;
        end;
        FieldValue109 := 1;
      end else begin
        FieldValue107 := FieldValue107 and 253;
      end;
      Temp := FieldValue110;
      { Test the selected bits. }
      if (FieldValue106 and 4<>0) and FlagIsSet(FieldWord51, 16384) then begin
        FieldValue107 := FieldValue107 or 4;
        Value := FieldValue111 and 31;
        if Value<FieldValue112 then begin
          FieldValue112 := Value;
          Temp := Value;
        end;
      end else begin
        Temp := 1;
        FieldValue112 := 1;
        FieldValue107 := FieldValue107 and 251;
      end;
      if FieldValue113=23 then begin
        if (FieldValue114>=49) and (FieldValue114<=51) then begin
          FieldValue115 := FieldValue114;
        end else if FieldValue115<>FieldValue114 then begin
          FieldValue115 := 49;
        end;
      end;
      FieldValue98 := KermitStatesView[FieldValue115-48];
      Num9 := FieldWord52;
      with PView82(@FieldValue108)^ do begin
        if FieldValue109<>0 then begin
          Num9 := FieldWord50;
        end else begin
          Num9 := FieldValue97;
        end;
      end;
      if Temp>1 then begin
        FieldWord53 := DgroArea117;
      end else begin
        FieldWord53 := KermArea2;
      end;
      if (FieldValue110<>Temp) or (Num9<>FieldWord52) then begin
        FreeApKermit2(Arg5);
        FieldValue110 := Value6;
        FieldWord52 := Num9;
        if not AllocateApKermit2(Arg5) then begin
          CompArea6(FieldCount35, 8);
        end;
      end;
    end;
  end;
end;


{ Call move and PFields10. }
procedure ApKermitCopyData4(Arg5: pointer);
var
  Value: byte;

begin
  with PView86(Arg5)^ do begin
    with PView85(FieldPtr44)^ do begin
      move(FieldValue116, PByte(FieldPtr45)^, 13);                    { Copy the data to the destination. }
      PFields10(FieldPtr45)^.f := FieldWord56 div 95;
      PFields11(FieldPtr45)^.f := FieldWord56 mod 95;
      Value := 16;
      SetApKermit9(Arg5, 89, Value);
      PutToChar(Arg5, PByte(FieldPtr45)^);
      SetApKermit5(Arg5, ord(ToChar(char(PByte(FieldPtr45)^))));
      PutToChar(Arg5, PFields4(FieldPtr45)^.f);
      SetApKermit5(Arg5, ord(ToChar(char(PFields4(FieldPtr45)^.f))));
      PutToChar(Arg5, PFields12(FieldPtr45)^.f);
      SetApKermit5(Arg5, ord(ToChar(char(PFields12(FieldPtr45)^.f))));
      FaxCArea30(FieldCount36, ord(Ctl(char(PFields13(FieldPtr45)^.f))));
      SetApKermit5(Arg5, ord(Ctl(char(PFields13(FieldPtr45)^.f))));
      PutToChar(Arg5, PFields14(FieldPtr45)^.f);
      SetApKermit5(Arg5, ord(ToChar(char(PFields14(FieldPtr45)^.f))));
      FaxCArea30(FieldCount36, PFields15(FieldPtr45)^.f);
      SetApKermit5(Arg5, PFields15(FieldPtr45)^.f);
      FaxCArea30(FieldCount36, PFields16(FieldPtr45)^.f);
      SetApKermit5(Arg5, PFields16(FieldPtr45)^.f);
      FaxCArea30(FieldCount36, PFields3(FieldPtr45)^.f);
      SetApKermit5(Arg5, PFields3(FieldPtr45)^.f);
      FaxCArea30(FieldCount36, PFields17(FieldPtr45)^.f);
    end;
    SetApKermit5(Arg5, PFields17(FieldPtr45)^.f);
    PutToChar(Arg5, PFields18(FieldPtr45)^.f);
    SetApKermit5(Arg5, ord(ToChar(char(PFields18(FieldPtr45)^.f))));
    PutToChar(Arg5, PFields2(FieldPtr45)^.f);
    SetApKermit5(Arg5, ord(ToChar(char(PFields2(FieldPtr45)^.f))));
    PutToChar(Arg5, PFields10(FieldPtr45)^.f);
    SetApKermit5(Arg5, ord(ToChar(char(PFields10(FieldPtr45)^.f))));
    PutToChar(Arg5, PFields11(FieldPtr45)^.f);
    SetApKermit5(Arg5, ord(ToChar(char(PFields11(FieldPtr45)^.f))));
    DispatchApKermit2(Arg5);
    RunApKermit(Arg5);
    FieldValue117 := 1;
  end;
end;


{ Update FieldValue118. }
function ApKermitCheckStatus2(Arg5: pointer): boolean;
var
  Temp: TByteArray4;  { temp }

begin
  with PView87(PPointer(Arg5)^)^ do begin
    FieldValue118 := 1;
    if PortStatus mod 10000=9902 then begin
      ApKermitCheckStatus2 := true;
    end else begin
      inc(FieldWord57);
      inc(FieldWord58);
      ApKermitCheckStatus2 := FieldWord57>FieldWord59;
    end;
  end;
end;


{ Update FieldWord65, FieldCount40, FieldWord62 and call ApMiscUpdateApMisc. }
procedure RunApKermit6(Arg5: pointer);
label Branch;
var
  Num: word;
  Num4: word;
  Num5: word;
  Num3: word;
  Value7: byte;
  Num8: word;
  Value8: byte absolute Num3;

  { Return FieldValue119<word(Arg12). }
  function GetApKermit26(Arg11: byte; var Arg12): boolean;
  var
    Num10: word;

  begin
    with PView89(Arg5)^ do begin
      with PView88(FieldPtr46)^ do begin
      end;
      Num10 := Num;
      word(Arg12) := 1;
      while (Num10<=FieldWord60) and ((PItems(FieldPtr47)^[Num10]=Arg11) and (word(Arg12)<94)) do begin
        inc(word(Arg12));
        inc(Num10);
      end;
      GetApKermit26 := FieldValue119<word(Arg12);
    end;
  end;


  { Update FieldWord61, FieldValue120, FieldWord65 and call RunApKermit8. }
  function ApKermitSetStatus7: boolean;

  begin
    with PView91(Arg5)^ do begin
      with PView90(FieldPtr48)^ do begin
        ApKermitSetStatus7 := false;
        if (FieldValue120=0) or (Num<=FieldWord61) then begin
          if Num>1024 then begin
            FieldWord61 := 1024;
            FieldValue120 := lo(FieldData26(Arg5, PByte(FieldPtr49)^, FieldWord61));
            if (FieldValue120<>0) and (FieldWord61=0) then begin
              exit;
            end;
            if PortStatus=0 then begin
              Num := 1;
              inc(FieldCount37, FieldWord61);
            end else begin
              RunApKermit8(Arg5);
              exit;
            end;
          end;
          ApKermitSetStatus7 := true;
        end;
      end;
    end;
  end;


begin
  with PView94(Arg5)^ do begin
    with PView93(FieldPtr50)^ do begin
      if (FieldValue124<>0) and (FieldWord62>FieldWord63) then begin
        ApMiscUpdateApMisc(9908);
      end else begin
        with PView92(@FieldValue125)^ do begin
          Num := FieldWord62;
          Num4 := 1;
          Num8 := 0;
          if FieldValue126<>0 then begin
            Num5 := FieldWord64-5;
          end else begin
            Num5 := FieldValue125-5;
          end;
          while Num4<Num5 do begin
            Value7 := PItems(FieldPtr51)^[Num];
            inc(Num);
            inc(Num8);
            if (FieldValue127<>0) and GetApKermit26(Value7, Value8) then begin
              PItems(FieldPtr52)^[Num4] := FieldValue121;
              PItems(FieldPtr52)^[Num4+1] := byte(ToChar(char(Value8)));
              inc(Num4, 2);
              inc(Num, Num3-1);
              inc(Num8, Num3-1);
            end;
            if FieldValue128<>0 then begin
              if (Value7=FieldValue122) or (FieldValue122 or 128=Value7) then begin
                if IsHiBit(char(Value7)) then begin
                  PItems(FieldPtr52)^[Num4] := FieldValue122;
                  inc(Num4);
                end;
                PItems(FieldPtr52)^[Num4] := FieldValue123;
                PItems(FieldPtr52)^[Num4+1] := FieldValue122;
                inc(Num4, 2);
                goto Branch;
              end else if IsHiBit(char(Value7)) then begin
                Value7 := Value7 and 127;
                PItems(FieldPtr52)^[Num4] := FieldValue122;
                inc(Num4);
              end;
            end;
            if IsCtl(char(Value7)) then begin
              PItems(FieldPtr52)^[Num4] := FieldValue123;
              PItems(FieldPtr52)^[Num4+1] := byte(Ctl(char(Value7)));
              inc(Num4, 2);
            end else if (Value7=FieldValue123) or (ord(HiBit(char(FieldValue123)))=Value7) then begin
              PItems(FieldPtr52)^[Num4] := FieldValue123;
              PItems(FieldPtr52)^[Num4+1] := Value7;
              inc(Num4, 2);
            end else if (FieldValue127<>0) and ((Value7=FieldValue121) or (ord(HiBit(char(FieldValue121)))=Value7)) then
  begin
              PItems(FieldPtr52)^[Num4] := FieldValue123;
              PItems(FieldPtr52)^[Num4+1] := Value7;
              inc(Num4, 2);
            end else begin
              PItems(FieldPtr52)^[Num4] := Value7;
              inc(Num4);
            end;
Branch:
            if not ApKermitSetStatus7 then begin
              FieldWord65 := Num4-1;
              dec(FieldCount38, Num8);
              inc(FieldCount39, Num8);
              FieldCount40 := ElapsedTime(FieldData27);
              FieldWord62 := Num;
              exit;
            end;
          end;
        end;
        FieldWord65 := Num4-1;
        dec(FieldCount38, Num8);
        inc(FieldCount39, Num8);
        FieldCount40 := ElapsedTime(FieldData27);
        FieldWord62 := Num;
      end;
    end;
  end;
end;


{ Fill the buffer at FieldValue137. }
procedure ApKermitSetStatusFile(Arg5: pointer);

begin
  with PView96(Arg5)^ do begin
    with PView95(FieldPtr53)^ do begin
      FieldValue130 := 30;
      ApKermitCopyData(Arg5);
      FieldData28(Arg5, 0);
      FieldValue131 := 0;
      if FieldData29(Arg5)=0 then begin
        SetApKermit18(Arg5);
        FieldValue131 := 1;
      end else begin
        FieldCount41 := 0;
        FieldWord66 := Inc64(FieldWord70);
        FieldWord67 := 0;
        NewTimer(FieldValue129, 1);                                   { Start the timeout. }
        FieldValue132 := 0;
        FieldCount42 := 0;
        FieldCount43 := 0;
        FieldWord68 := 0;
        FieldCount44 := 0;
        ApMiscUpdateApMisc(0);
        FieldData30(Arg5);
        if PortStatus=0 then begin
          FieldValue133 := 1;
          SetApKermit20(Arg5, FieldValue134);
          FieldValue135 := 1;
          FieldValue136 := 1;
          fillchar(FieldValue137, 189, 0);                            { Initialise the work area. }
          FieldWord71 := FieldWord70;
          FieldValue130 := 26;
          NewTimer(FieldValue138, FieldWord69);
        end else if PortStatus=9911 then begin
          FieldValue131 := 1;
          ApKermitCopyData5(Arg5, 'Not allowed to overwrite existing file');
          ApMiscUpdateApMisc(9911);
        end else begin
          FieldWord72 := PortStatus;
          ApKermitCopyData5(Arg5, 'Error opening or writing file');
          ApMiscUpdateApMisc(FieldWord72);
        end;
      end;
    end;
  end;
end;


{ Fill the buffer at FieldValue146. }
procedure ApKermitSetStatus8(Arg5: pointer);

begin
  with PView98(Arg5)^ do begin
    with PView97(FieldPtr55)^ do begin
      PFields19(FieldPtr54)^.f := 1;
      FieldValue139 := 0;
      ApMiscUpdateApMisc(0);
      FieldWord73 := 0;
      FieldValue142 := 0;
      FieldValue143 := 0;
      FieldCount45 := 0;
      FieldCount46 := 0;
      FieldWord74 := 0;
      FieldValue140 := 1;
      FieldValue144 := 21;
      FieldValue145 := 0;
      FieldWord76 := 0;
      fillchar(FieldValue146, 189, 0);                                { Initialise the work area. }
      FieldCount47 := 0;
      SetApKermit2(Arg5);
      ShowFirstStatus(Arg5);
      NewTimer(FieldValue141, FieldWord75);
    end;
    FieldValue147 := 1;
    FieldValue148 := 1;
    FieldValue149 := 0;
    FieldValue150 := 0;
  end;
end;


{ Dispatch on PortStatus and call ApMiscUpdateApMisc, NewTimer. }
function ApKermitSetStatusProtocol(Arg5: pointer): byte;

begin
  with PView100(Arg5)^ do begin
    with PView99(FieldPtr57)^ do begin
      ApMiscUpdateApMisc(FieldWord82);
      if (PortStatus<>9902) and GetApKermit14(Arg5) then begin
        ApMiscUpdateApMisc(9902);
        NewTimer(FieldValue153, KermArea);                            { Start the timeout. }
        FieldValue154 := 29;
      end;
      if (FieldValue151<>0) or TimerExpired(FieldData31) then begin
        if FieldValue155<>0 then begin
          FieldCount48 := ElapsedTime(FieldData32);
        end;
        FieldData33(Arg5, 0, 0);
        NewTimer(FieldValue152, FieldWord77);
        FieldValue151 := 0;
      end;
      if FieldValue154 in [22, 24, 26] then begin
        if CompArea5View3(FieldPtr56)<>0 then begin
          ApKermitSetStatus2(Arg5);
          case PortStatus of
            0, 9938, 9937: begin
            end;
          else
            if ApKermitCheckStatus2(Arg5) then begin
              FieldValue154 := 30;
            end;
          end;
        end else if TimerExpired(FieldData37) then begin
          if ApKermitCheckStatus2(Arg5) then begin
            FieldValue154 := 30;
          end else begin
            ApMiscUpdateApMisc(2923);
          end;
        end else begin
          ApMiscUpdateApMisc(9938);
        end;
      end;
      if FieldValue154 in [23, 25, 27] then begin
        if CompArea5View3(FieldPtr56)<>0 then begin
          ApKermitSetStatus5(Arg5);
          case PortStatus of
            0, 9955, 9954: begin
            end;
          else
            FieldValue151 := 1;
            if ApKermitCheckStatus2(Arg5) then begin
              FieldValue154 := 30;
            end;
          end;
        end else if TimerExpired(FieldData37) then begin
          FieldValue151 := 1;
          if ApKermitCheckStatus2(Arg5) then begin
            FieldValue154 := 30;
          end else begin
            ApMiscUpdateApMisc(2923);
          end;
        end else begin
          ApMiscUpdateApMisc(9955);
        end;
      end;
      case FieldValue154 of
        21: begin
          FieldWord78 := 0;
          NewTimer(FieldValue153, FieldWord79);                       { Start the timeout. }
          FieldValue154 := 22;
          FieldWord83 := 0;
        end;
        22: begin
          case PortStatus of
            9937: begin
              FieldValue154 := 23;
              FieldValue156 := KermitStartView[shortint(FieldWord83=0)];
              FieldWord84 := 1;
            end;
            9938: begin
            end;
          else
            NewTimer(FieldValue153, FieldWord79);                     { Start the timeout. }
          end;
        end;
        23: begin
          case PortStatus of
            9954: begin
              case FieldValue157 of
                83: begin
                  ApKermitSetStatus6(Arg5);
                  if PortStatus=0 then begin
                    ApKermitCopyData4(Arg5);
                    FieldWord80 := 0;
                    FieldValue154 := 24;
                  end else begin
                    FieldValue154 := 30;
                  end;
                end;
                69: begin
                  FieldValue154 := 30;
                end;
              else
                FieldValue154 := 22;
                NewTimer(FieldValue153, FieldWord79);                 { Start the timeout. }
              end;
            end;
            9955: begin
            end;
          else
            FieldValue154 := 22;
            NewTimer(FieldValue153, FieldWord79);
          end;
        end;
        24: begin
          case PortStatus of
            9937: begin
              FieldValue154 := 25;
              FieldValue156 := KermitStartView[shortint(FieldWord83=0)];
              FieldWord84 := 1;
            end;
            9938: begin
            end;
          else
            RunApKermit5(Arg5);
          end;
        end;
        25: begin
          case PortStatus of
            9954: begin
              case FieldValue157 of
                70: begin
                  ApKermitSetStatusFile(Arg5);
                end;
                83: begin
                  ApKermitSetStatus6(Arg5);
                  if PortStatus=0 then begin
                    ApKermitCopyData4(Arg5);
                    FieldWord80 := 0;
                    FieldValue154 := 24;
                  end else begin
                    FieldValue154 := 30;
                  end;
                end;
                88: begin
                  if FlagIsSet(FieldWord81, 4096) then begin          { Test the selected bits. }
                    ApKermitWriteText(Arg5);
                  end;
                end;
                66: begin
                  SetApKermit20(Arg5, FieldValue158);
                  FieldValue154 := 28;
                end;
                90: begin
                  SetApKermit20(Arg5, FieldValue158);
                  if ApKermitCheckStatus2(Arg5) then begin
                    ApKermitCopyData5(Arg5, 'Failed to syncronize protocol');
                    FieldValue154 := 30;
                  end;
                  FieldValue154 := 24;
                end;
              else
                FieldValue154 := 30;
              end;
            end;
            9955: begin
            end;
          else
            FieldValue154 := 24;
            RunApKermit5(Arg5);
            NewTimer(FieldValue153, FieldWord79);                     { Start the timeout. }
          end;
        end;
        26: begin
          case PortStatus of
            9937: begin
              FieldValue154 := 27;
              FieldValue156 := KermitStartView[shortint(FieldWord83=0)];
              FieldWord84 := 1;
            end;
            9938: begin
            end;
          else
            NewTimer(FieldValue153, FieldWord79);                     { Start the timeout. }
          end;
        end;
        27: begin
          case PortStatus of
            9954: begin
              case FieldValue157 of
                68: begin
                  FieldValue151 := 1;
                  ApKermitSetStatus3(Arg5);
                  if PortStatus=0 then begin
                    FieldWord80 := 0;
                    FieldValue154 := 26;
                    NewTimer(FieldValue153, FieldWord79);             { Start the timeout. }
                  end else begin
                    FieldWord82 := PortStatus;
                    SetApKermit18(Arg5);
                    ApMiscUpdateApMisc(FieldWord82);
                    FieldValue154 := 30;
                  end;
                end;
                90: begin
                  if (FieldWord85>1) and (PByte(FieldPtr58)^=68) then begin
                    FieldValue154 := 30;
                    ApMiscUpdateApMisc(9902);
                  end else begin
                    ApKermitSetStatus4(Arg5);
                    FieldData34(Arg5);
                    ApMiscUpdateApMisc(0);
                    FieldData35(Arg5, 1);
                    FieldValue159 := 0;
                    SetApKermit20(Arg5, FieldValue158);
                    FieldWord78 := GetApKermit15(Arg5, FieldWord86);
                    FieldWord80 := 0;
                    FieldValue154 := 24;
                    FieldValue155 := 0;
                  end;
                end;
                70: begin
                  SetApKermit20(Arg5, FieldValue158);
                  if ApKermitCheckStatus2(Arg5) then begin
                    ApKermitCopyData5(Arg5, 'Failed to syncronize protocol');
                    FieldValue154 := 30;
                  end else begin
                    NewTimer(FieldValue153, FieldWord79);             { Start the timeout. }
                  end;
                end;
              end;
            end;
            9955: begin
            end;
          else
            if FieldValue160=1 then begin
              RunApKermit5(Arg5);
            end;
            FieldValue154 := 26;
            NewTimer(FieldValue153, FieldWord79);                     { Start the timeout. }
          end;
        end;
        28: begin
          FieldValue154 := 31;
          ShowLastStatus(Arg5);
          PFields19(FieldPtr56)^.f := 0;
        end;
        29: begin
          if TimerExpired(FieldData37) or (OutBuffUsed(longint(FieldPtr56))<=1) then begin
            FieldValue154 := 30;
          end;
        end;
        30: begin
          if PortStatus=0 then begin
            ApMiscUpdateApMisc(9902);
          end;
          FieldData36(Arg5);
          if FieldValue161<>0 then begin
            FieldData35(Arg5, 3);
          end else begin
            FieldData35(Arg5, 2);
          end;
          FieldValue154 := 31;
          ShowLastStatus(Arg5);
          PFields19(FieldPtr56)^.f := 0;
        end;
      end;
    end;
    if PortStatus=9937 then begin
      FieldValue162 := 0;
    end;
    case PortStatus of
      9937, 9938, 9954, 9955: begin
        ApMiscUpdateApMisc(0);
      end;
    end;
    FieldWord82 := PortStatus;
    case FieldValue154 of
      22, 23, 24, 25, 26, 27, 29: begin
        ApKermitSetStatusProtocol := 1;
      end;
      21, 30, 28: begin
        ApKermitSetStatusProtocol := 0;
      end;
      31: begin
        ApKermitSetStatusProtocol := 2;
      end;
    end;
  end;
end;


{ Call ApKermitSetStatus8 and FieldData38. }
procedure ApKermitCheckStatus3(Arg5: pointer);
var
  Value: byte;
  Temp: TByteArray4;  { temp }

begin
  with PView101(PPointer(Arg5)^)^ do begin
    ApKermitSetStatus8(Arg5);
    if PortStatus<>0 then begin
      exit;
    end;
    repeat
      Value := ApKermitSetStatusProtocol(Arg5);
      if Value=1 then begin
        FieldData38(Arg5);
      end;
    until Value=2;
  end;
end;


{ Fill the buffer at FieldValue170. }
procedure ApKermitSetStatus9(Arg5: pointer);

begin
  with PView103(Arg5)^ do begin
    with PView102(FieldPtr60)^ do begin
      FieldValue163 := 1;
      FieldWord87 := 0;
      PFields19(FieldPtr59)^.f := 1;
      ApMiscUpdateApMisc(0);
      FieldWord88 := 0;
      FieldValue166 := 0;
      FieldValue167 := 0;
      FieldCount49 := 0;
      FieldCount50 := 0;
      FieldWord89 := 0;
      FieldValue164 := 1;
      FieldValue168 := 0;
      FieldValue169 := 0;
      FieldWord91 := 0;
      fillchar(FieldValue170, 189, 0);                                { Initialise the work area. }
      FieldCount51 := 0;
      SetApKermit2(Arg5);
      ShowFirstStatus(Arg5);
      NewTimer(FieldValue165, FieldWord90);
    end;
    FieldValue171 := 0;
    FieldValue172 := 0;
  end;
end;


{ Dispatch on PortStatus and call ApMiscUpdateApMisc, NewTimer. }
function ApKermitSetStatus10(Arg5: pointer): byte;

begin
  with PView105(Arg5)^ do begin
    with PView104(FieldPtr62)^ do begin
      ApMiscUpdateApMisc(FieldWord99);
      if (PortStatus<>9902) and GetApKermit14(Arg5) then begin
        ApMiscUpdateApMisc(9902);
        NewTimer(FieldValue176, KermArea);                            { Start the timeout. }
        FieldValue177 := 18;
      end;
      if (FieldValue173<>0) or TimerExpired(FieldData39) then begin
        if FieldValue178<>0 then begin
          FieldCount52 := ElapsedTime(FieldData40);
        end;
        FieldData41(Arg5, 0, 0);
        NewTimer(FieldValue174, FieldWord92);
        FieldValue173 := 0;
      end;
      if FieldValue177 in [1, 5, 9, 12, 15] then begin
        if CompArea5View3(FieldPtr61)<>0 then begin
          ApKermitSetStatus2(Arg5);
        end else if TimerExpired(FieldData48) then begin
          FieldValue173 := 1;
          if ApKermitCheckStatus2(Arg5) then begin
            FieldValue177 := 19;
          end else begin
            ApMiscUpdateApMisc(2923);
          end;
        end else begin
          ApMiscUpdateApMisc(9938);
        end;
      end;
      if FieldValue177 in [2, 6, 10, 13, 16] then begin
        if CompArea5View3(FieldPtr61)<>0 then begin
          ApKermitSetStatus5(Arg5);
          case PortStatus of
            0, 9955, 9954: begin
            end;
          else
            FieldValue173 := 1;
            if ApKermitCheckStatus2(Arg5) then begin
              FieldValue177 := 19;
            end;
          end;
        end else if TimerExpired(FieldData48) then begin
          FieldValue173 := 1;
          if ApKermitCheckStatus2(Arg5) then begin
            FieldValue177 := 19;
          end else begin
            ApMiscUpdateApMisc(2923);
          end;
        end else begin
          ApMiscUpdateApMisc(9955);
        end;
      end;
      case FieldValue177 of
        0: begin
          FieldWord93 := 0;
          SetApKermit14(Arg5);
          NewTimer(FieldValue176, FieldWord94);                       { Start the timeout. }
          FieldValue177 := 1;
        end;
        1: begin
          case PortStatus of
            9937: begin
              FieldValue177 := 2;
              FieldValue179 := KermitStartView[shortint(FieldWord100=0)];
              FieldWord101 := 1;
            end;
            9938: begin
            end;
          else
            FieldValue177 := 0;
          end;
        end;
        2: begin
          case PortStatus of
            9954: begin
              case FieldValue180 of
                89: begin
                  ApKermitSetStatus6(Arg5);
                  if PortStatus=0 then begin
                    FieldValue177 := 3;
                    FieldWord95 := 0;
                    FieldValue181 := 1;
                  end else begin
                    FieldValue177 := 19;
                  end;
                end;
                69: begin
                  FieldValue177 := 19;
                end;
              else
                if ApKermitCheckStatus2(Arg5) then begin
                  FieldValue177 := 19;
                end else begin
                  FieldValue177 := 0;
                end;
              end;
            end;
            9955: begin
            end;
          else
            FieldValue177 := 0;
          end;
        end;
        3: begin
          FieldValue173 := 1;
          SetApKermit2(Arg5);
          if FieldData42(Arg5, FieldData43)=0 then begin
            FieldValue177 := 19;
          end else begin
            FieldValue173 := 1;
            FieldData43 := UpdateApmiApmo4(FieldData43);
            FieldData44(Arg5);
            if PortStatus=0 then begin
              FieldWord102 := 1024;
              FieldCount53 := 0;
              FieldValue182 := lo(FieldData45(Arg5, PByte(FieldPtr63)^, FieldWord102));
              if PortStatus=0 then begin
                FieldCount53 := FieldWord102;
                FieldWord103 := 1;
                FieldValue183 := 1;
                FieldData46(Arg5, 4);
                FieldValue177 := 4;
                NewTimer(FieldValue175, 1);                           { Start the timeout. }
                FieldValue178 := 1;
              end else begin
                FieldValue177 := 19;
              end;
            end else begin
              FieldValue177 := 19;
            end;
          end;
        end;
        4: begin
          FieldValue173 := 1;
          FieldWord93 := Inc64(FieldWord93);
          ApKermitCopyData2(Arg5);
          NewTimer(FieldValue176, FieldWord94);                       { Start the timeout. }
          FieldValue177 := 5;
        end;
        5: begin
          case PortStatus of
            9937: begin
              FieldValue177 := 6;
              FieldValue179 := KermitStartView[shortint(FieldWord100=0)];
              FieldWord101 := 1;
            end;
            9938: begin
            end;
          else
            FieldValue177 := 4;
          end;
        end;
        6: begin
          case PortStatus of
            9954: begin
              case FieldValue180 of
                89: begin
                  if FieldWord104=FieldWord105 then begin
                    FieldWord95 := 0;
                    FieldValue184 := 1;
                    FieldValue177 := 7;
                  end else if ApKermitCheckStatus2(Arg5) then begin
                    FieldValue177 := 19;
                  end else begin
                    FieldValue177 := 4;
                  end;
                end;
                90, 69: begin
                  FieldValue177 := 19;
                end;
              else
                if ApKermitCheckStatus2(Arg5) then begin
                  FieldValue177 := 19;
                end else begin
                  FieldValue177 := 4;
                end;
              end;
            end;
            9955: begin
            end;
          else
            FieldValue177 := 4;
          end;
        end;
        7: begin
          if not GetApKermit17(Arg5) then begin
            RunApKermit6(Arg5);
            if PortStatus=9908 then begin
              if GetApKermit18(Arg5) then begin
                FieldValue177 := 9;
              end else begin
                FieldValue177 := 11;
              end;
            end else begin
              FieldWord93 := Inc64(FieldWord93);
              FieldValue184 := lo(GetApKermit15(Arg5, FieldValue184));
              { Copy the data to the destination. }
              move(PByte(FieldPtr64)^, PByteArray2(FieldCount54)^[word(FieldValue184-1)*FieldWord96], FieldIndex2);
              FieldData49[FieldValue184].a := FieldIndex2;
              FieldData50[FieldValue184].a := 1;
              FieldData51[FieldValue184].a := FieldWord93;
              FieldData52[FieldValue184].a := 0;
              FieldWord106 := FieldValue184;
              FieldValue177 := 8;
              NewTimer(FieldValue176, FieldWord97);
            end;
          end else begin
            FieldValue177 := 9;
          end;
        end;
        8: begin
          if FieldData49[FieldWord106].a+20<OutBuffFree(longint(FieldPtr61)) then begin
            FieldValue173 := 1;
            ApKermitCopyData7(Arg5, FieldWord106);
            FieldValue177 := 9;
            NewTimer(FieldValue176, FieldWord94);                     { Start the timeout. }
          end else if TimerExpired(FieldData48) then begin
            CompArea6View4(FieldPtr61, 2923);
            FieldValue177 := 19;
          end;
        end;
        9: begin
          case PortStatus of
            9937: begin
              FieldValue177 := 10;
              FieldValue179 := KermitStartView[shortint(FieldWord100=0)];
              FieldWord101 := 1;
            end;
            9938: begin
              FieldValue177 := 7;
            end;
          else
            FieldValue177 := 8;
            NewTimer(FieldValue176, FieldWord97);                     { Start the timeout. }
          end;
        end;
        10: begin
          case PortStatus of
            9954: begin
              case FieldValue180 of
                89: begin
                  FieldWord95 := 0;
                  if (FieldWord100>0) and (PByte(FieldPtr64)^ in [68, 88, 90]) then begin
                    FieldValue177 := 19;
                  end else begin
                    SetApKermit19(Arg5, FieldWord104);
                    FieldValue177 := 7;
                    NewTimer(FieldValue176, FieldWord94);             { Start the timeout. }
                  end;
                end;
                69: begin
                  FieldValue177 := 19;
                end;
              else
                if ApKermitCheckStatus2(Arg5) then begin
                  FieldValue177 := 19;
                end else begin
                  FieldWord106 := GetApKermit19(Arg5, FieldWord104);
                  if FieldWord106<>65535 then begin
                    inc(FieldData52[FieldWord106].a);
                    if FieldData52[FieldWord106].a<FieldWord98 then begin
                      FieldValue177 := 8;
                      NewTimer(FieldValue176, FieldWord97);           { Start the timeout. }
                    end else begin
                      FieldValue177 := 19;
                    end;
                  end else begin
                    FieldWord106 := FieldValue184;
                    FieldValue177 := 7;
                  end;
                end;
              end;
            end;
            9955: begin
            end;
          else
            FieldValue177 := 8;
          end;
        end;
        11: begin
          FieldValue173 := 1;
          FieldData47(Arg5);
          ApMiscUpdateApMisc(0);
          FieldData46(Arg5, 5);
          FieldValue183 := 0;
          FieldIndex2 := 0;
          FieldWord93 := Inc64(FieldWord93);
          ProcessApKermit(Arg5, 90);
          FieldValue177 := 12;
          NewTimer(FieldValue176, FieldWord94);                       { Start the timeout. }
        end;
        12: begin
          case PortStatus of
            9937: begin
              FieldValue177 := 13;
              FieldValue179 := KermitStartView[shortint(FieldWord100=0)];
              FieldWord101 := 1;
            end;
            9938: begin
            end;
          else
            FieldValue177 := 11;
          end;
        end;
        13: begin
          case PortStatus of
            9954: begin
              case FieldValue180 of
                89: begin
                  FieldWord95 := 0;
                  if FieldData42(Arg5, FieldData43)=0 then begin
                    FieldValue177 := 14;
                    ApMiscUpdateApMisc(0);
                  end else begin
                    SetApKermit2(Arg5);
                    FieldData43 := UpdateApmiApmo4(FieldData43);
                    FieldData44(Arg5);
                    if PortStatus=0 then begin
                      FieldWord102 := 1024;
                      FieldCount53 := 0;
                      FieldValue182 := lo(FieldData45(Arg5, PByte(FieldPtr63)^, FieldWord102));
                      if PortStatus=0 then begin
                        FieldCount53 := FieldWord102;
                        FieldWord103 := 1;
                        FieldValue183 := 1;
                        FieldData46(Arg5, 4);
                        FieldValue177 := 4;
                        NewTimer(FieldValue175, 1);                   { Start the timeout. }
                        FieldValue178 := 1;
                      end else begin
                        FieldValue177 := 19;
                      end;
                    end else begin
                      FieldValue177 := 19;
                    end;
                  end;
                end;
                69: begin
                  FieldValue177 := 19;
                end;
              else
                if ApKermitCheckStatus2(Arg5) then begin
                  FieldValue177 := 19;
                end else begin
                  FieldValue177 := 11;
                end;
              end;
            end;
            9955: begin
            end;
          else
            FieldValue177 := 11;
          end;
        end;
        14: begin
          FieldValue173 := 1;
          FieldIndex2 := 0;
          FieldWord93 := Inc64(FieldWord93);
          ProcessApKermit(Arg5, 66);
          FieldValue177 := 15;
        end;
        15: begin
          case PortStatus of
            9937: begin
              FieldValue177 := 16;
              FieldValue179 := KermitStartView[shortint(FieldWord100=0)];
              FieldWord101 := 1;
            end;
            9938: begin
            end;
          else
            FieldValue177 := 14;
          end;
        end;
        16: begin
          case PortStatus of
            9954: begin
              if FieldValue180 in [89] then begin
                FieldValue177 := 17;
              end else begin
                FieldValue177 := 19;
              end;
            end;
            9955: begin
            end;
          else
            FieldValue177 := 14;
          end;
        end;
        17: begin
          FieldValue177 := 20;
          ShowLastStatus(Arg5);
          FieldValue178 := 0;
          PFields19(FieldPtr61)^.f := 0;
        end;
        18: begin
          { Test for timeout. }
          if TimerExpired(FieldData48) or (OutBuffUsed(longint(FieldPtr61))<=1) then begin
            FieldValue177 := 19;
          end;
        end;
        19: begin
          if PortStatus=0 then begin
            ApMiscUpdateApMisc(9902);
          end;
          FieldData47(Arg5);
          FieldData46(Arg5, 6);
          FieldValue177 := 20;
          ShowLastStatus(Arg5);
          FieldValue178 := 0;
          PFields19(FieldPtr61)^.f := 0;
        end;
      end;
    end;
    if PortStatus=9937 then begin
      FieldValue185 := 0;
    end;
    case PortStatus of
      9937, 9938, 9954, 9955: begin
        ApMiscUpdateApMisc(0);
      end;
    end;
    FieldWord99 := PortStatus;
    case FieldValue177 of
      1, 2, 5, 6, 9, 10, 12, 13, 15, 16, 18: begin
        ApKermitSetStatus10 := 1;
      end;
      0, 3, 4, 7, 8, 11, 14, 17, 19: begin
        ApKermitSetStatus10 := 0;
      end;
      20: begin
        ApKermitSetStatus10 := 2;
      end;
    end;
  end;
end;


{ Call ApKermitSetStatus9 and FieldData53. }
procedure ApKermitCheckStatus4(Arg5: pointer);

begin
  with PView107(Arg5)^ do begin
    with PView106(FieldPtr65)^ do begin
      ApKermitSetStatus9(Arg5);
      if PortStatus<>0 then begin
        exit;
      end;
      FieldValue186 := 0;
      repeat
        FieldData53(Arg5);
      until ApKermitSetStatus10(Arg5)=2;
    end;
  end;
end;

end.
