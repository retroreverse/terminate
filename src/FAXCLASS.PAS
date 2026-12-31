{ Fax Class 1/2 command layer. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxClass;
interface
uses Imports;
function RunFaxClass(Arg8: byte): byte;
procedure FaxClassSetStatus(var Arg9; Arg8: longint);
procedure FreeFaxClass(var Arg8);
procedure SetFaxClass(Arg9: pointer; Arg8: string);
function GetFaxClass(Arg7: pointer; Arg8: byte): byte;
procedure SetFaxClass3(Arg7: pointer; Arg8: byte);
procedure FaxClassUpdateFaxClass43(Arg10: pointer; Arg9: longint; Arg8: pointer);
function FaxClassGetFaxClass26(Arg8: pointer): boolean;
function FaxClassReadBlock(Arg7: pointer; Arg8: word): word;
function FaxClassFindText(Arg8: pointer): boolean;
function FaxClassFindText2(Arg8: pointer): boolean;
function FaxClassFindTextCarrier(Arg8: pointer): boolean;
function FaxClassFindTextError(Arg8: pointer): boolean;
function FaxClassFindText3(Arg8: pointer): boolean;
function FaxClassCopyText(Arg8: pointer): word;
function FaxClassSetStatus3(Arg11: pointer; var Arg7; Arg8: word): boolean;
procedure FaxClassStartTimer(Arg8: pointer);
procedure ProcessFaxClass(Arg9: pointer; Arg8: string);
procedure RunFaxClass2(Arg9: pointer; Arg8: string);
procedure RunFaxClass3(Arg9: pointer; Arg8: string);
procedure RunFaxClass4(Arg8: pointer);
procedure RunFaxClass5(Arg8: pointer);
function FaxClassSetStatus4(Arg9: pointer; Arg8: string): boolean;
procedure RunFaxClass6(Arg8: pointer);
function FaxClassFindText4(Arg13: pointer; var Arg11; var Arg7; Arg8: byte): boolean;
function FaxClassGetFaxClass22(Arg12: pointer; var Arg13; var Arg11; var Arg7; Arg8: byte): boolean;
function FaxClassCopyText2(Arg16: pointer; var Arg17; var Arg14: openstring; var Arg13: openstring; var Arg9: openstring;
  Arg8:
    byte): boolean;
procedure DispatchFaxClass(Arg10: pointer; var Arg9; var Arg8);
procedure FaxClassUpdateFaxClass59(Arg11: pointer; Arg7: longint; Arg8: byte);
function GetFaxClass2(Arg8: pointer): char;
procedure SetFaxClass5(Arg14: pointer; var Arg15; var Arg10; var Arg9; var Arg8);
function GetFaxClass3(Arg8: pointer): TStr20;
procedure SetFaxClass6(Arg15: pointer; var Arg10; var Arg9; var Arg8);
function FaxClassGetFaxClass27(Arg8: pointer): word;
procedure SetFaxClass7(Arg8: pointer);
procedure FaxClassClearBuffer(Arg11: pointer; Arg9: byte; Arg7: byte; Arg8: byte);
procedure DispatchFaxClass2(Arg9: pointer; Arg8: string);
function GetFaxClass5(Arg8: pointer): boolean;
procedure FaxClassSetStatus5(Arg7: pointer; Arg8: byte);
procedure RunFaxClass7(Arg7: pointer; Arg8: byte);
procedure RunFaxClass8(Arg8: pointer);
procedure RunFaxClass9(Arg7: pointer; Arg8: byte);
procedure ProcessFaxClass2(Arg8: pointer);
procedure DispatchFaxClass3(Arg7: pointer; Arg8: byte);
procedure ProcessFaxClass3(Arg8: pointer);
procedure ProcessFaxClass4(Arg8: pointer);
function FaxClassSetStatus6(Arg9: pointer; var Arg8): boolean;
procedure FaxClassSetStatus7(var Arg10; Arg9: TStr20; Arg8: longint);
procedure FreeFaxClass2(var Arg8);
procedure SetFaxClass8(Arg9: pointer; Arg8: string);
procedure SetFaxClass9(Arg9: pointer; Arg8: string);
procedure ProcessFaxClass5(Arg7: pointer; Arg8: word);
procedure ProcessFaxClass6(Arg11: pointer; var Arg7; Arg8: word);
procedure PollFaxClass(Arg11: pointer; var Arg7; Arg8: word);
function FaxClassReadBlock2(Arg9: pointer; Arg8: TStr79): word;
function FaxClassReadBlock3(Arg8: pointer): boolean;
function FaxClassCloseClose5(Arg8: pointer): boolean;
function RunFaxClass10(Arg8: pointer): byte;
procedure FaxClassSetStatus8(Arg8: pointer);
procedure FaxClassSetStatus9(var Arg10; Arg9: TStr20; Arg8: longint);
procedure FreeFaxClass3(var Arg8);
function GetFaxClass6(Arg8: pointer): boolean;
procedure FaxClassUpdateFaxClass60(Arg8: pointer);
procedure FaxClassUpdateFaxClass61(Arg7: pointer; Arg8: word);
procedure SetFaxClass11(Arg7: pointer; Arg8: byte);
procedure SetFaxClass12(Arg7: pointer; Arg8: byte);
procedure FaxClassWriteBlock(Arg8: pointer);
function RunFaxClass11(Arg8: pointer): boolean;
function FaxClassWriteBlock2(Arg8: pointer): word;
function FaxClassWriteBlock3(Arg11: pointer; Arg9: word; var Arg8): word;
function RunFaxClass12(Arg8: pointer): byte;
procedure FaxClassSetStatus12(Arg8: pointer);
implementation

{ Run the assembly loop with CX as the counter. }
function RunFaxClass(Arg8: byte): byte; assembler;

  asm
    mov dl,byte ptr Arg8
    xor ax,ax
    mov cx,8
  @Branch1:
    shr dl,1
    rcl al,1
    loop @Branch1
  end;


{ Update FieldCount, FieldValue2, FieldValue3 and call ApMiscUpdateApMisc. }
procedure FaxClassSetStatus(var Arg9; Arg8: longint);

begin
  if not GetSmalHel3(pointer(Arg9), 722) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView(pointer(Arg9))^ do begin
      if not GetSmalHel3(FieldValue, 4096) then begin
        ApMiscUpdateApMisc(8);
        FreeFaxClass(pointer(Arg9));
      end else begin
        FieldCount := Arg8;
        FieldValue2 := 1;
        FieldValue3 := 0;
        FieldValue4 := 0;
        FieldWord := DgroArea74;
        FieldWord2 := 9600;
        FieldValue5 := 48;
        FieldWord3 := 1;
        FieldWord4 := 0;
        FieldWord5 := FaxVArea;
        FieldWord6 := DgroArea75;
        FieldWord7 := DgroArea76;
        FieldValue6 := 0;
        FieldValue7 := 48;
        FieldCount2 := 0;
        FieldValue8 := 0;
        FieldValue9 := 0;
        FieldValue10 := 0;
        FieldValue11 := 0;
        FieldValue12 := 0;
        FieldValue13 := 0;
        FieldCount3 := 0;
      end;
    end;
  end;
end;


{ Call UpdateSmalHel3. }
procedure FreeFaxClass(var Arg8);
var
  Num: TByteArray4;

begin
  UpdateSmalHel3(PFields(longint(Arg8))^.f, 4096);
  UpdateSmalHel3(longint(Arg8), 722);
end;


{ Update FieldData. }
procedure SetFaxClass(Arg9: pointer; Arg8: string);
var
  Temp: TByteArray4;  { temp }

begin
  with PView2(PFields2(Arg9)^.f)^ do begin
    FieldData := UpdateApmiApmo4(Arg8);
    if (FieldValue14<>0) and (FieldValue15<>65) then begin
      FieldData := 'AT'+FieldData;
    end;
  end;
end;


{ Update FieldValue16. }
function GetFaxClass(Arg7: pointer; Arg8: byte): byte;
var
  Temp2: byte;  { argument to FaxClassFindText4 }
  Value: byte;

begin
  with PView5(Arg7)^ do begin
    with PView4(FieldPtr)^ do begin
      with PView3(FieldPtr2)^ do begin
        if Arg8=1 then begin
          if FaxClassFindText4(Arg7, Temp2, Value, 0) then begin
            if Value<>0 then begin
              FieldValue16 := 3;
            end else if Temp2<>0 then begin
              FieldValue16 := 2;
            end else begin
              FieldValue16 := 0;
            end;
          end else begin
            FieldValue16 := 0;
          end;
        end else begin
          FieldValue16 := Arg8;
        end;
        GetFaxClass := FieldValue16;
      end;
    end;
  end;
end;


{ Call ApTimerUpdateApTimer2 and ChangeBaud. }
procedure SetFaxClass3(Arg7: pointer; Arg8: byte);

begin
  with PView8(Arg7)^ do begin
    with PView7(FieldPtr4)^ do begin
      with PView6(FieldPtr5)^ do begin
      end;
      if Arg8<>0 then begin
        if (FieldPtr3<>nil) and (FieldValue18<>0) then begin
          ApTimerUpdateApTimer2(FaxCArea9);
          ChangeBaud(pointer(FieldCount4), FieldCount5);
          FieldValue18 := 0;
        end;
      end else if (FieldPtr3<>nil) and (FieldValue18=0) then begin
        ApTimerUpdateApTimer2(FaxCArea9);
        ChangeBaud(pointer(FieldCount4), longint(FieldPtr3));
        FieldValue18 := 1;
      end;
    end;
  end;
end;


{ Update FieldCount6, FieldPtr6 and call UartArea38. }
procedure FaxClassUpdateFaxClass43(Arg10: pointer; Arg9: longint; Arg8: pointer);
var
  Value2: TByteArray1;
  Temp2: TByteArray1;  { argument to UartArea38 }
  Value: TByteArray1;

begin
  with PView11(Arg10)^ do begin
    with PView10(FieldPtr7)^ do begin
      with PView9(FieldPtr8)^ do begin
      end;
      FieldCount6 := Arg9;
      if Arg8=nil then begin
        UartArea38(FieldCount7, FieldPtr6, Value2, Temp2, Value, 0);
      end else begin
        FieldPtr6 := Arg8;
      end;
    end;
  end;
  SetFaxClass3(Arg10, 0);
end;


{ Call CompArea6 and compute the return value. }
function FaxClassGetFaxClass26(Arg8: pointer): boolean;

begin
  with PView14(Arg8)^ do begin
    with PView13(FieldPtr9)^ do begin
      with PView12(FieldPtr10)^ do begin
      end;
      if PFields3(FieldCount8)^.f<>0 then begin
        CompArea6(FieldCount8, 2926);
        FaxClassGetFaxClass26 := true;
      end else begin
        FaxClassGetFaxClass26 := false;
      end;
    end;
  end;
end;


{ Read a block from FieldData2. }
function FaxClassReadBlock(Arg7: pointer; Arg8: word): word;
var
  Num: word;
  Value3: longint;
  Num2: word;
  Temp3: TByteArray12;  { temp3 }
  Num3: longint;

begin
  with PView17(Arg7)^ do begin
    with PView16(FieldPtr11)^ do begin
      with PView15(FieldPtr12)^ do begin
        FaxClassReadBlock := 100;
        if (Arg8=0) or (Arg8>FieldWord8) then begin
          exit;
        end;
        seek(FieldData2, FieldCount9);                                { Position the file before the next transfer. }
        Num2 := ioresult;
        if Num2<>0 then begin
          FaxClassReadBlock := Num2;
        end else begin
          if Arg8>1 then begin
            for Num := 1 to Arg8-1 do begin
              blockread(FieldData2, Num3, 16);
              Num2 := ioresult;
              if Num2<>0 then begin
                FaxClassReadBlock := Num2;
                exit;
              end;
              Value3 := filepos(FieldData2);                          { Read the current record number. }
              inc(Value3, Num3);
              seek(FieldData2, Value3);
              Num2 := ioresult;
              if Num2<>0 then begin
                FaxClassReadBlock := Num2;
                exit;
              end;
            end;
          end;
          FaxClassReadBlock := Num2;
        end;
      end;
    end;
  end;
end;


{ Compute the result using PView18. }
function FaxClassFindText(Arg8: pointer): boolean;
var
  Value4: TByteArray5;

begin
  with PView18(PFields2(Arg8)^.f)^ do begin
    FaxClassFindText := pos('OK', FieldText)>0;                       { Locate the text in the string. }
  end;
end;


{ Compute the result using PView19. }
function FaxClassFindText2(Arg8: pointer): boolean;
var
  Value4: TByteArray5;

begin
  with PView19(PFields2(Arg8)^.f)^ do begin
    FaxClassFindText2 := pos('CONNECT', FieldText2)>0;                { Locate the text in the string. }
  end;
end;


{ Compute the result using PView20. }
function FaxClassFindTextCarrier(Arg8: pointer): boolean;
var
  Value4: TByteArray5;

begin
  with PView20(PFields2(Arg8)^.f)^ do begin
    FaxClassFindTextCarrier := pos('CARRIER', FieldText3)>0;          { Locate the text in the string. }
  end;
end;


{ Compute the result using PView21. }
function FaxClassFindTextError(Arg8: pointer): boolean;
var
  Value4: TByteArray5;

begin
  with PView21(PFields2(Arg8)^.f)^ do begin
    FaxClassFindTextError := pos('ERROR', FieldText4)>0;              { Locate the text in the string. }
  end;
end;


{ Compute the result using PView22. }
function FaxClassFindText3(Arg8: pointer): boolean;
var
  Value4: TByteArray5;

begin
  with PView22(PFields2(Arg8)^.f)^ do begin
    FaxClassFindText3 := pos('FHNG', FieldText5)>0;                   { Locate the text in the string. }
  end;
end;


{ Update Temp4. }
function FaxClassCopyText(Arg8: pointer): word;
var
  Value: TByteArray1;
  Temp4: TStr20;  { copy result }
  Num3: word;
  Value5: byte;
  Temp5: TByteArray1;  { temp5 }
  Num4: word;
  Temp6: TByteArray4;  { temp6 }

begin
  with PView23(PFields2(Arg8)^.f)^ do begin
    Value5 := pos(':', FieldText6);                                   { Locate the text in the string. }
    if Value5<>0 then begin
      Temp4 := copy(FieldText6, Value5+1, 3);
      Temp4 := ApmiApmoGetApmiApmo(Temp4);
      Num3 := 0;
      val(Temp4, Num3, Num4);
      FaxClassCopyText := Num3;
    end else begin
      FaxClassCopyText := 0;
    end;
  end;
end;


{ Call ApMiscUpdateApMisc and CompArea4 and compute the return value. }
function FaxClassSetStatus3(Arg11: pointer; var Arg7; Arg8: word): boolean;
var
  Temp2: byte;  { argument to CompArea4 }

begin
  with PView26(Arg11)^ do begin
    with PView25(FieldPtr13)^ do begin
      with PView24(FieldPtr14)^ do begin
      end;
      FaxClassSetStatus3 := false;
      ApMiscUpdateApMisc(0);
      while CompArea5(FieldCount10)<>0 do begin
        CompArea4(FieldCount10, Temp2);
        if Temp2=13 then begin
          if byte(Arg7)<>0 then begin
            FaxClassSetStatus3 := true;
            exit;
          end;
        end else if Temp2>=32 then begin
          ApFaxCopyData(byte(Arg7), Arg8, Temp2);
        end;
      end;
    end;
  end;
end;


{ Update FieldValue19, FieldValue20, FieldValue21 and call NewTimer. }
procedure FaxClassStartTimer(Arg8: pointer);

begin
  with PView29(Arg8)^ do begin
    with PView28(FieldPtr15)^ do begin
      with PView27(FieldPtr16)^ do begin
      end;
      FieldValue19 := 0;
      FieldValue20 := 0;
      FieldValue21 := 0;
      FieldValue22 := 1;
      NewTimer(FieldValue23, FieldWord9);                             { Start the timeout. }
    end;
  end;
end;


{ Call ApTimerUpdateApTimer2 and FaxCArea30. }
procedure ProcessFaxClass(Arg9: pointer; Arg8: string);
var
  Temp7: word;  { argument to FaxCArea30 }
  ArgView: byte absolute Arg8;
  ArgView2: TByteArray256 absolute Arg8;

begin
  with PView32(Arg9)^ do begin
    with PView31(FieldPtr17)^ do begin
      with PView30(FieldPtr18)^ do begin
        for Temp7 := 1 to ArgView do begin
          ApTimerUpdateApTimer2(DgroArea82);
          FaxCArea30(FieldCount11, ArgView2[Temp7]);
        end;
      end;
    end;
  end;
end;


{ Call ApTimerUpdateApTimer2 and ProcessFaxClass. }
procedure RunFaxClass2(Arg9: pointer; Arg8: string);
var
  Temp7: TByteArray2;  { temp7 }

begin
  with PView35(Arg9)^ do begin
    with PView34(FieldPtr19)^ do begin
      with PView33(FieldPtr20)^ do begin
        ApTimerUpdateApTimer2(DgroArea80);
        ProcessFaxClass(Arg9, Arg8+#13);
        FaxClassStartTimer(Arg9);
      end;
    end;
  end;
end;


{ Call ApTimerUpdateApTimer2 and ProcessFaxClass. }
procedure RunFaxClass3(Arg9: pointer; Arg8: string);

begin
  with PView38(Arg9)^ do begin
    with PView37(FieldPtr21)^ do begin
      with PView36(FieldPtr22)^ do begin
        ApTimerUpdateApTimer2(FaxCArea7);
        ProcessFaxClass(Arg9, Arg8+#13);
        FaxClassStartTimer(Arg9);
      end;
    end;
  end;
end;


{ Call ApTimerUpdateApTimer2 and ProcessFaxClass. }
procedure RunFaxClass4(Arg8: pointer);

begin
  with PView41(Arg8)^ do begin
    with PView40(FieldPtr23)^ do begin
      with PView39(FieldPtr24)^ do begin
        ApTimerUpdateApTimer2(FaxCArea7);
        ProcessFaxClass(Arg8, 'AT+FRH=3'#13);
        FaxClassStartTimer(Arg8);
      end;
    end;
  end;
end;


{ Call ApTimerUpdateApTimer2 and ProcessFaxClass. }
procedure RunFaxClass5(Arg8: pointer);

begin
  with PView44(Arg8)^ do begin
    with PView43(FieldPtr25)^ do begin
      with PView42(FieldPtr26)^ do begin
        ApTimerUpdateApTimer2(FaxCArea7);
        ProcessFaxClass(Arg8, 'AT+FTH=3'#13);
        FaxClassStartTimer(Arg8);
      end;
    end;
  end;
end;


{ Call RunFaxClass2 and ApMiscUpdateApMisc and compute the return value. }
function FaxClassSetStatus4(Arg9: pointer; Arg8: string): boolean;
var
  Temp8: TByteArray256;  { temp8 }
  Value6: byte;
  Value7: byte;
  Flag: boolean;  { FaxClassSetStatus3 result }

begin
  with PView47(Arg9)^ do begin
    with PView46(FieldPtr27)^ do begin
      with PView45(FieldPtr28)^ do begin
        FaxClassSetStatus4 := false;
        RunFaxClass2(Arg9, Arg8);
        repeat
          Flag := false;
          FieldValue24 := 0;
          repeat
            Flag := FaxClassSetStatus3(Arg9, FieldValue24, 255);
          until Flag or ApComCheckTimer(FieldCount12, FieldData3);
          if PortStatus<>0 then begin
            exit;
          end;
        until FieldValue24<>0;
        if not FaxClassFindTextError(Arg9) then begin
          if pos('OK', FieldText7)=0 then begin                       { Locate the text in the string. }
            Value7 := 0;
            Flag := false;
            repeat
              Flag := FaxClassSetStatus3(Arg9, Value7, 255);
            until Flag or ApComCheckTimer(FieldCount12, FieldData3);
            if PortStatus=2926 then begin
              exit;
            end;
          end;
          FaxClassSetStatus4 := true;
        end else begin
          FaxClassSetStatus4 := false;
          ApMiscUpdateApMisc(9950);
        end;
      end;
    end;
  end;
end;


{ Call FlushInBuffer and FlushOutBuffer. }
procedure RunFaxClass6(Arg8: pointer);

begin
  with PView50(Arg8)^ do begin
    with PView49(FieldPtr29)^ do begin
      with PView48(FieldPtr30)^ do begin
      end;
      FlushInBuffer(FieldCount13);
      FlushOutBuffer(FieldCount13);
      ExtPArea39(FieldCount13, 0, 0);
      ApTimerUpdateApTimer2(FaxCArea5);
      ExtPArea39(FieldCount13, 1, 1);
    end;
  end;
  ApTimerUpdateApTimer2(FaxCArea5);
end;


{ Call RunFaxClass6 and ApFaxUpdateApFax86 and compute the return value. }
function FaxClassFindText4(Arg13: pointer; var Arg11; var Arg7; Arg8: byte): boolean;
var
  Temp2: TByteArray1;  { temp2 }
  Num: integer;
  Temp9: TByteArray28;  { temp9 }

begin
  with PView51(PFields2(Arg13)^.f)^ do begin
    FaxClassFindText4 := false;
    boolean(Arg11) := false;
    boolean(Arg7) := false;
    if Arg8<>0 then begin
      Num := 0;
      repeat
        RunFaxClass6(Arg13);
        inc(Num);
        if (Num>2) or not FaxClassSetStatus4(Arg13, FaxOptions) then begin
          exit;
        end;
      until FaxClassFindText(Arg13);
    end;
    if not FaxClassSetStatus4(Arg13, 'AT+FCLASS=?') then begin
      exit;
    end;
    ApFaxUpdateApFax86(FieldText8);
    boolean(Arg11) := pos('1', FieldText8)>0;                         { Locate the text in the string. }
    boolean(Arg7) := pos('2', FieldText8)>0;
  end;
  FaxClassFindText4 := true;
end;


{ Call RunFaxClass6 and ApFaxUpdateApFax86 and compute the return value. }
function FaxClassGetFaxClass22(Arg12: pointer; var Arg13; var Arg11; var Arg7; Arg8: byte): boolean;
var
  Temp2: TByteArray1;  { temp2 }
  Num: integer;
  Temp9: TByteArray28;  { temp9 }

begin
  with PView52(PFields2(Arg12)^.f)^ do begin
    FaxClassGetFaxClass22 := false;
    boolean(Arg13) := false;
    boolean(Arg11) := false;
    byte(Arg7) := 0;
    if Arg8<>0 then begin
      Num := 0;
      repeat
        RunFaxClass6(Arg12);
        inc(Num);
        if (Num>2) or not FaxClassSetStatus4(Arg12, FaxOptions) then begin
          exit;
        end;
      until FaxClassFindText(Arg12);
    end;
    if not FaxClassSetStatus4(Arg12, 'AT+FCLASS=?') then begin
      exit;
    end;
    ApFaxUpdateApFax86(FieldText9);
    boolean(Arg13) := pos('1', FieldText9)>0;                         { Locate the text in the string. }
    if pos('2.0', FieldText9)>0 then begin
      byte(Arg7) := 1;
      boolean(Arg11) := pos('2,', FieldText9)>0;
    end else begin
      boolean(Arg11) := pos('2', FieldText9)>0;
    end;
  end;
  FaxClassGetFaxClass22 := true;
end;


{ Update FieldValue26, Arg14, Arg13 and call RunFaxClass6. }
function FaxClassCopyText2(Arg16: pointer; var Arg17; var Arg14: openstring; var Arg13: openstring; var Arg9: openstring;
  Arg8:
    byte): boolean;
var
  Temp2: byte;  { argument to FaxClassGetFaxClass22 }
  Value: byte;
  Num: byte;
  Value3: TByteArray4;

begin
  with PView53(PFields2(Arg16)^.f)^ do begin
    FaxClassCopyText2 := false;
    byte(Arg17) := 48;
    byte(Arg14[0]) := 0;
    byte(Arg13[0]) := 0;
    byte(Arg9[0]) := 0;
    if Arg8<>0 then begin
      RunFaxClass6(Arg16);
      if (FieldValue25<>0) and not FaxClassSetStatus4(Arg16, FieldText10) then begin
        exit;
      end;
      if not FaxClassSetStatus4(Arg16, FaxOptions) then begin
        exit;
      end;
    end;
    FieldValue26 := 1;
    if FaxClassGetFaxClass22(Arg16, Temp2, Value, Num, 0) then begin
      if Num<>0 then begin
        byte(Arg17) := 66;
      end else if Value<>0 then begin
        byte(Arg17) := 50;
      end else if Temp2<>0 then begin
        byte(Arg17) := 49;
      end else begin
        exit;
      end;
      if FaxClassSetStatus4(Arg16, 'AT+FMDL?') then begin
        ApFaxUpdateApFax86(FieldText11);
        Arg14 := FieldText11;
      end;
      if FaxClassSetStatus4(Arg16, 'AT+FMFR?') then begin
        ApFaxUpdateApFax86(FieldText11);
        Arg13 := FieldText11;
      end;
      if FaxClassSetStatus4(Arg16, 'AT+FREV?') then begin
        ApFaxUpdateApFax86(FieldText11);
        Arg9 := FieldText11;
      end;
      ApMiscUpdateApMisc(0);
      FaxClassCopyText2 := true;
    end;
  end;
end;


{ Dispatch on Temp2 and call ApMiscUpdateApMisc. }
procedure DispatchFaxClass(Arg10: pointer; var Arg9; var Arg8);
var
  Value2: char;
  Temp2: char;  { temp2 }
  Value: byte;
  Value4: TByteArray3;

begin
  with PView56(Arg10)^ do begin
    with PView55(FieldPtr31)^ do begin
      with PView54(FieldPtr32)^ do begin
        longint(Arg9) := 0;
        byte(Arg8) := 48;
        if FieldValue27=3 then begin
          Value2 := chr(53);
          Value := 0;
          repeat
            if FaxClassSetStatus4(Arg10, 'AT+FDIS=0,'+Value2+',0,0,0,0,0,3') and FaxClassFindText(Arg10) then begin
              Temp2 := Value2;
              Value := 1;
            end;
            dec(Value2);
            if (Value2='1') and (Value=0) then begin
              Temp2 := Value2;
              Value := 1;
            end;
          until Value<>0;
          case Temp2 of
            #48: begin
              longint(Arg9) := 2400;
            end;
            #49: begin
              longint(Arg9) := 4800;
            end;
            #50: begin
              longint(Arg9) := 7200;
            end;
            #51: begin
              longint(Arg9) := 9600;
            end;
            #52: begin
              longint(Arg9) := 12000;
            end;
            #53: begin
              longint(Arg9) := 14400;
            end;
          end;
          if FaxClassSetStatus4(Arg10, 'AT+FDIS=0,0,0,0,0,1,0,3') and FaxClassFindText(Arg10) then begin
            byte(Arg8) := 49;
          end else begin
            byte(Arg8) := 48;
            ApMiscUpdateApMisc(0);
          end;
        end;
      end;
    end;
  end;
end;


{ Update FieldWord10, FieldValue28. }
procedure FaxClassUpdateFaxClass59(Arg11: pointer; Arg7: longint; Arg8: byte);
var
  Num: TByteArray4;
  ArgView3: word absolute Arg7;

begin
  with PView57(PFields2(Arg11)^.f)^ do begin
    FieldWord10 := ArgView3;
    FieldValue28 := Arg8;
  end;
end;


{ Set the result to chr(48) or chr(49). }
function GetFaxClass2(Arg8: pointer): char;
var
  Num2: TByteArray9;

begin
  case PFields5(PFields2(Arg8)^.f)^.f of
    2400: begin
      GetFaxClass2 := chr(48);
    end;
    4800: begin
      GetFaxClass2 := chr(49);
    end;
    7200: begin
      GetFaxClass2 := chr(50);
    end;
    12000: begin
      GetFaxClass2 := chr(52);
    end;
    14400: begin
      GetFaxClass2 := chr(53);
    end;
  else
    GetFaxClass2 := chr(51);
  end;
end;


{ Update Temp2. }
procedure SetFaxClass5(Arg14: pointer; var Arg15; var Arg10; var Arg9; var Arg8);
var
  Temp2: word;  { temp2 }

begin
  with PView60(Arg14)^ do begin
    with PView59(FieldPtr33)^ do begin
      with PView58(FieldPtr34)^ do begin
        if FieldValue29<>0 then begin
          word(Arg15) := FieldWord12;
          if FieldValue30<>0 then begin
            word(Arg10) := 0;
          end else begin
            word(Arg10) := FieldWord11;
          end;
          Temp2 := OutBuffUsed(FieldCount16);
          if Temp2=1 then begin
            Temp2 := 0;
          end;
          longint(Arg9) := FieldCount14-Temp2;
          if longint(Arg9)<0 then begin
            longint(Arg9) := 0;
          end;
          longint(Arg8) := FieldCount15;
        end else begin
          word(Arg15) := 0;
          word(Arg10) := FieldWord11;
          longint(Arg9) := FieldCount14;
          longint(Arg8) := 0;
        end;
      end;
    end;
  end;
end;


{ Set the result to PFields6(FieldCount17)^.f. }
function GetFaxClass3(Arg8: pointer): TStr20;

begin
  with PView62(Arg8)^ do begin
    with PView61(FieldPtr35)^ do begin
    end;
    GetFaxClass3 := PFields6(FieldCount17)^.f;
  end;
end;


{ Call PView63. }
procedure SetFaxClass6(Arg15: pointer; var Arg10; var Arg9; var Arg8);
var
  Num: TByteArray4;

begin
  with PView63(PFields2(Arg15)^.f)^ do begin
    longint(Arg10) := FieldCount18;
    byte(Arg9) := FieldValue31;
    byte(Arg8) := FieldValue32;
  end;
end;


{ Compute the result using PFields7. }
function FaxClassGetFaxClass27(Arg8: pointer): word;
var
  Num2: TByteArray8;

begin
  FaxClassGetFaxClass27 := PFields7(PFields2(Arg8)^.f)^.f;
end;


{ Update FieldWord13. }
procedure SetFaxClass7(Arg8: pointer);

begin
  with PView66(Arg8)^ do begin
    with PView65(FieldPtr36)^ do begin
      with PView64(FieldPtr37)^ do begin
      end;
      FieldWord13 := word(FaxScanTimesView[FieldValue33][FieldData4])*FieldCount19 div 8000;
    end;
  end;
end;


{ Fill the buffer at FieldValue34. }
procedure FaxClassClearBuffer(Arg11: pointer; Arg9: byte; Arg7: byte; Arg8: byte);
var
  Num: TByteArray4;

begin
  with PView67(PFields2(Arg11)^.f)^ do begin
    fillchar(FieldValue34, 6, 0);                                     { Initialise the work area. }
    FieldValue34 := 1;
    FieldValue35 := 1;
    if Arg9<>0 then begin
      FieldFlag := Arg7 and 32=32;
      FieldFlag2 := Arg7 and 16=16;
      case Arg7 and 12 of
        4: begin
          FieldValue36 := 1;
        end;
        12: begin
          FieldValue37 := 1;
          FieldValue36 := 1;
        end;
      end;
      FieldWord14 := 7;
      repeat
        dec(FieldWord14);
      until (FieldData5[FieldWord14]<>0) and ((FieldData6[FieldWord14]<>0) and (FaxRateTailView[FieldWord14]<=
  FieldWord15));
      FieldCount20 := FaxRateTailView[FieldWord14];
    end else begin
      if Arg7 and 32=32 then begin
        FieldWord14 := 6;
      end else if Arg7 and 16=16 then begin
        FieldWord14 := 5;
      end else begin
        case Arg7 and 12 of
          0: begin
            FieldWord14 := 1;
          end;
          8: begin
            FieldWord14 := 2;
          end;
          4: begin
            FieldWord14 := 4;
          end;
        else
          FieldWord14 := 3;
        end;
      end;
      FieldCount20 := FaxRateTailView[FieldWord14];
    end;
    if Arg9<>0 then begin
      FieldFlag3 := FieldValue38=49;
    end else begin
      FieldFlag3 := Arg7 and 64=64;
    end;
    if Arg9<>0 then begin
      FieldFlag4 := FieldWord16 and 2<>0;
    end else begin
      FieldFlag4 := Arg8 and 3=1;
    end;
    FieldValue39 := 0;
    if Arg9<>0 then begin
      FieldFlag5 := Arg7 and 64=64;
      FieldFlag6 := Arg8 and 3=1;
    end;
    case Arg8 and 112 of
      112: begin
        FieldValue40 := 0;
      end;
      16: begin
        FieldValue40 := 1;
      end;
      96: begin
        FieldValue40 := 2;
      end;
      32: begin
        FieldValue40 := 3;
      end;
      48: begin
        FieldValue40 := 4;
      end;
      0: begin
        FieldValue40 := 5;
      end;
      80: begin
        FieldValue40 := 6;
      end;
      64: begin
        FieldValue40 := 7;
      end;
    end;
  end;
  SetFaxClass7(Arg11);
end;


{ Dispatch on ArgView.f and call SetFaxClass7. }
procedure DispatchFaxClass2(Arg9: pointer; Arg8: string);
var
  Temp: TByteArray4;  { temp }
  ArgView: TFields8 absolute Arg8;
  ArgView2: TFields9 absolute Arg8;
  ArgView4: TFields10 absolute Arg8;

begin
  with PView68(PFields2(Arg9)^.f)^ do begin
    case ArgView.f of
      48: begin
        FieldCount21 := 2400;
      end;
      49: begin
        FieldCount21 := 4800;
      end;
      50: begin
        FieldCount21 := 7200;
      end;
      52: begin
        FieldCount21 := 12000;
      end;
      53: begin
        FieldCount21 := 14400;
      end;
    else
      FieldCount21 := 9600;
    end;
    FieldFlag7 := ArgView2.f=49;
    FieldFlag8 := FieldFlag7;
    FieldFlag9 := ArgView4.f=49;
    FieldFlag10 := FieldFlag9;
    case FieldValue41 of
      49, 50: begin
        FieldValue42 := 1;
      end;
    else
      FieldValue42 := 0;
    end;
    FieldValue43 := FieldValue44-48;
  end;
  SetFaxClass7(Arg9);
end;


{ Call SetFaxClass7 and compute the return value. }
function GetFaxClass5(Arg8: pointer): boolean;

begin
  with PView71(Arg8)^ do begin
    with PView70(FieldPtr38)^ do begin
      with PView69(FieldPtr39)^ do begin
      end;
      repeat
        dec(FieldWord17);
      until (FieldWord17=0) or (FieldData7[FieldWord17]<>0) and (FieldData8[FieldWord17]<>0);
      GetFaxClass5 := FieldWord17<>0;
      if FieldWord17<>0 then begin
        FieldCount22 := FaxRateTailView[FieldWord17];
      end;
    end;
  end;
  SetFaxClass7(Arg8);
end;


{ Fill the buffer at FieldValue45. }
procedure FaxClassSetStatus5(Arg7: pointer; Arg8: byte);
var
  Value2: boolean;
  Temp2: TByteArray1;  { temp2 }
  Num: word;

begin
  with PView74(Arg7)^ do begin
    with PView73(FieldPtr40)^ do begin
      with PView72(FieldPtr41)^ do begin
        fillchar(FieldValue45, 6, 0);                                 { Initialise the work area. }
        FieldValue45 := 1;
        FieldValue46 := 1;
        FieldWord18 := 1;
        if Arg8<>0 then begin
          RunFaxClass2(Arg7, 'AT+FTM=?');
        end else begin
          RunFaxClass2(Arg7, 'AT+FRM=?');
        end;
        NewTimer(FieldValue47, FieldWord19);
        repeat
          Value2 := false;
          FieldValue48 := 0;
          repeat
            Value2 := FaxClassSetStatus3(Arg7, FieldValue48, 255);
          until Value2 or ApComCheckTimer(FieldCount23, FieldData9);
          if pos(',', FieldText12)<>0 then begin                      { Locate the text in the string. }
            for Num := 3 to 6 do begin
              FieldData10[Num] := pos(FaxRateTextView[Num], FieldText12)<>0;
            end;
            FieldWord18 := 6;
            while not FieldData10[FieldWord18] do begin
              dec(FieldWord18);
            end;
          end;
          if PortStatus=2923 then begin
            ApMiscUpdateApMisc(0);
            Value2 := true;
          end else begin
            NewTimer(FieldValue47, 36);                               { Start the timeout. }
            Value2 := FaxClassFindText(Arg7) or FaxClassFindTextError(Arg7);
          end;
        until Value2 or ApComCheckTimer(FieldCount23, FieldData9);
      end;
    end;
  end;
end;


{ Call ApTimerUpdateApTimer2 and FaxCArea30. }
procedure RunFaxClass7(Arg7: pointer; Arg8: byte);

begin
  with PView77(Arg7)^ do begin
    with PView76(FieldPtr42)^ do begin
      with PView75(FieldPtr43)^ do begin
      end;
      ApTimerUpdateApTimer2(DgroArea79);
      FaxCArea30(FieldCount24, 255);
      if Arg8<>0 then begin
        FaxCArea30(FieldCount24, 19);
      end else begin
        FaxCArea30(FieldCount24, 3);
      end;
    end;
  end;
end;


{ Call FaxCArea30. }
procedure RunFaxClass8(Arg8: pointer);

begin
  with PView80(Arg8)^ do begin
    with PView79(FieldPtr44)^ do begin
      with PView78(FieldPtr45)^ do begin
      end;
      FaxCArea30(FieldCount25, 16);
      FaxCArea30(FieldCount25, 3);
    end;
  end;
end;


{ Call RunFaxClass7 and FaxCArea30. }
procedure RunFaxClass9(Arg7: pointer; Arg8: byte);

begin
  with PView83(Arg7)^ do begin
    with PView82(FieldPtr46)^ do begin
      with PView81(FieldPtr47)^ do begin
      end;
      RunFaxClass7(Arg7, 1);
      FaxCArea30(FieldCount26, Arg8);
    end;
  end;
  RunFaxClass8(Arg7);
end;


{ Call RunFaxClass7 and FaxCArea30. }
procedure ProcessFaxClass2(Arg8: pointer);
var
  Temp2: word;  { temp2 }

begin
  with PView86(Arg8)^ do begin
    with PView85(FieldPtr48)^ do begin
      with PView84(FieldPtr49)^ do begin
        RunFaxClass7(Arg8, 0);
        FaxCArea30(FieldCount27, 67);
        for Temp2 := 19 downto FieldValue49 do begin
          FaxCArea30(FieldCount27, 32);
        end;
        for Temp2 := FieldValue49 downto 1 do begin
          FaxCArea30(FieldCount27, FieldData11[Temp2]);
        end;
      end;
    end;
  end;
  RunFaxClass8(Arg8);
end;


{ Dispatch on FieldWord20 and call RunFaxClass7, FaxCArea30. }
procedure DispatchFaxClass3(Arg7: pointer; Arg8: byte);
var
  Value2: byte;

begin
  with PView89(Arg7)^ do begin
    with PView88(FieldPtr50)^ do begin
      with PView87(FieldPtr51)^ do begin
      end;
      RunFaxClass7(Arg7, 1);
      if Arg8<>0 then begin
        FaxCArea30(FieldCount28, 128);
      end else begin
        FaxCArea30(FieldCount28, 131);
      end;
      FaxCArea30(FieldCount28, 0);
      Value2 := 2;
      if (Arg8<>0) or (FieldValue50=49) then begin
        Value2 := Value2 or 64;
      end;
      if Arg8<>0 then begin
        case FieldWord20 of
          6: begin
            Value2 := Value2 or 4 or 32;
          end;
          5: begin
            Value2 := Value2 or 4 or 16;
          end;
          3: begin
            Value2 := Value2 or 12;
          end;
          2: begin
            Value2 := Value2 or 8;
          end;
          1: begin
            Value2 := Value2 or 0;
          end;
        else
          Value2 := Value2 or 12;
        end;
      end else begin
        case FieldWord20 of
          6: begin
            Value2 := Value2 or 32;
          end;
          5: begin
            Value2 := Value2 or 16;
          end;
          3: begin
            Value2 := Value2 or 12;
          end;
          2: begin
            Value2 := Value2 or 8;
          end;
          1: begin
            Value2 := Value2 or 0;
          end;
        else
          Value2 := Value2 or 4;
        end;
      end;
      FaxCArea30(FieldCount28, Value2);
      if Arg8=0 then begin
        FieldData12 := FaxRateTextView[FieldWord20];
      end;
      if Arg8<>0 then begin
        Value2 := 248;
      end else begin
        Value2 := FaxScanCodesView[FieldValue51][FieldData13] or 136;
      end;
      if (Arg8<>0) or (FieldWord21 and 2<>0) then begin
        Value2 := Value2 or 1;
      end;
      FaxCArea30(FieldCount28, Value2);
      FaxCArea30(FieldCount28, 0);
    end;
  end;
  RunFaxClass8(Arg7);
end;


{ Call RunFaxClass7 and FaxCArea30. }
procedure ProcessFaxClass3(Arg8: pointer);
var
  Temp2: word;  { temp2 }

begin
  with PView92(Arg8)^ do begin
    with PView91(FieldPtr52)^ do begin
      with PView90(FieldPtr53)^ do begin
        RunFaxClass7(Arg8, 0);
        FaxCArea30(FieldCount29, 64);
        for Temp2 := 19 downto FieldValue52 do begin
          FaxCArea30(FieldCount29, 32);
        end;
        for Temp2 := FieldValue52 downto 1 do begin
          FaxCArea30(FieldCount29, FieldData14[Temp2]);
        end;
      end;
    end;
  end;
  RunFaxClass8(Arg8);
end;


{ Call FaxCArea30 and RunFaxClass8. }
procedure ProcessFaxClass4(Arg8: pointer);
var
  Temp2: word;  { temp2 }
  Num: word;

begin
  with PView95(Arg8)^ do begin
    with PView94(FieldPtr54)^ do begin
      with PView93(FieldPtr55)^ do begin
        Temp2 := FieldWord22 div 100*17;
        for Num := 1 to Temp2 do begin
          FaxCArea30(FieldCount30, 0);
        end;
        RunFaxClass8(Arg8);
      end;
    end;
  end;
end;


{ Update FieldValue57, FieldData15, FieldValue53 and call delete. }
function FaxClassSetStatus6(Arg9: pointer; var Arg8): boolean;
var
  Temp2: TByteArray1;  { temp2 }
  Num: word;

begin
  with PView98(Arg9)^ do begin
    with PView97(FieldPtr56)^ do begin
      with PView96(FieldPtr57)^ do begin
        byte(Arg8) := 0;
        while (FieldValue54<>255) and (FieldValue55>1) do begin
          delete(FieldText13, 1, 1);                                  { Remove characters from the string. }
        end;
        FaxClassSetStatus6 := FieldValue56 and 16=16;
        FieldValue57 := FieldValue58;
        case FieldValue57 and 254 of
          66, 64: begin
            for Num := 1 to 20 do begin
              FieldData15[Num] := FieldData16[24-Num];
            end;
            FieldValue53 := 20;
            FieldWord23 := 41;
            FieldValue59 := 1;
          end;
          128: begin
            FaxClassClearBuffer(Arg9, 1, FieldValue60, FieldValue61);
            if (FieldValue62=0) and (FieldWord24 and 1<>0) or (FieldValue63=0) and (FieldWord24 and 2<>0) then begin
              ApMiscUpdateApMisc(9810);
            end else begin
              FieldWord23 := 40;
              FieldValue59 := 1;
            end;
          end;
          130: begin
            FaxClassClearBuffer(Arg9, 0, FieldValue60, FieldValue61);
            FieldData17 := FaxRateTextView[FieldWord25];
            FieldWord23 := 40;
            FieldValue59 := 1;
          end;
          132: begin
            FieldValue64 := 1;
          end;
          32: begin
          end;
          76, 68: begin
            byte(Arg8) := 1;
          end;
          250: begin
            ApMiscUpdateApMisc(9902);
          end;
        end;
      end;
    end;
  end;
  FaxClassStartTimer(Arg9);
end;


{ Update FieldPtr58, FieldValue65, FieldValue66 and call ApMiscUpdateApMisc. }
procedure FaxClassSetStatus7(var Arg10; Arg9: TStr20; Arg8: longint);

begin
  if not GetSmalHel3(pointer(Arg10), 532) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView99(pointer(Arg10))^ do begin
      FieldPtr58 := nil;
      FaxClassSetStatus(FieldPtr59, Arg8);
      if FieldPtr59=nil then begin
        ApMiscUpdateApMisc(8);
        FreeFaxClass2(pointer(Arg10));
        exit;
      end;
      FaxDataSetStatus(FieldPtr60, Arg9);
      if FieldPtr60=nil then begin
        FreeFaxClass2(pointer(Arg10));
        exit;
      end;
      FieldValue65 := 0;
    end;
    with PView102(pointer(Arg10))^ do begin
      with PView101(FieldPtr61)^ do begin
        with PView100(FieldPtr62)^ do begin
          ApFaxSetStatus2(FieldPtr63);
          if FieldPtr63=nil then begin
            ApMiscUpdateApMisc(0);
            FreeFaxClass2(pointer(Arg10));
          end else begin
            FieldValue66 := 0;
            FieldValue71 := 0;
            FieldValue72 := 0;
            FieldValue67 := 0;
            FieldValue68 := 0;
            FieldValue69 := 0;
            FieldWord26 := DgroArea73;
            FieldCount31 := 0;
            FieldCount32 := 0;
            FieldValue70 := 1;
          end;
        end;
      end;
    end;
  end;
end;


{ Call FreeFaxData and FreeApFax2. }
procedure FreeFaxClass2(var Arg8);

begin
  with PView103(pointer(Arg8))^ do begin
    FreeFaxData(FieldValue73);
    if FieldPtr64<>nil then begin
      FreeApFax2(FieldPtr64);
    end;
    FreeFaxClass(FieldValue74);
  end;
  UpdateSmalHel3(pointer(Arg8), 532);
end;


{ Update FieldText14. }
procedure SetFaxClass8(Arg9: pointer; Arg8: string);

begin
  with PView104(Arg9)^ do begin
    FieldText14 := Arg8;
  end;
end;


{ Update FieldData18. }
procedure SetFaxClass9(Arg9: pointer; Arg8: string);
var
  Temp: TByteArray4;  { temp }

begin
  with PView105(PFields2(Arg9)^.f)^ do begin
    FieldData18 := Arg8;
  end;
end;


{ Call PutString and FaxCArea30. }
procedure ProcessFaxClass5(Arg7: pointer; Arg8: word);
var
  Temp2: word;  { temp2 }
  Num: word;

begin
  with PView108(Arg7)^ do begin
    with PView107(FieldPtr65)^ do begin
      with PView106(FieldPtr66)^ do begin
        for Temp2 := 1 to Arg8 do begin
          PutString(pointer(FieldCount33), #0'€²Y'#1#0);
          for Num := 6 to FieldWord27 do begin
            FaxCArea30(FieldCount33, 0);
          end;
        end;
      end;
    end;
  end;
end;


{ Call FaxCArea30. }
procedure ProcessFaxClass6(Arg11: pointer; var Arg7; Arg8: word);
var
  Temp2: word;  { temp2 }
  Num: TByteArray2;

begin
  with PView111(Arg11)^ do begin
    with PView110(FieldPtr67)^ do begin
      with PView109(FieldPtr68)^ do begin
        for Temp2 := 1 to Arg8 do begin
          if TItems2(Arg7)[Temp2]=16 then begin
            FaxCArea30(FieldCount34, 16);
          end;
          FaxCArea30(FieldCount34, TItems2(Arg7)[Temp2]);
        end;
      end;
    end;
  end;
end;


{ Call FaxCArea30. }
procedure PollFaxClass(Arg11: pointer; var Arg7; Arg8: word);
var
  Temp2: word;  { temp2 }
  Num: word;
  Value4: word;

begin
  with PView114(Arg11)^ do begin
    with PView113(FieldPtr69)^ do begin
      with PView112(FieldPtr70)^ do begin
        Num := 1;
        repeat
          Value4 := TItems2(Arg7)[Num];
          Value4 := word(TItems2(Arg7)[Num+1] shl 8)+Value4;
          inc(Num, 2);
          for Temp2 := Num to Num+Value4-1 do begin
            if TItems2(Arg7)[Temp2]=16 then begin
              FaxCArea30(FieldCount36, 16);
            end;
            FaxCArea30(FieldCount36, TItems2(Arg7)[Temp2]);
          end;
          if Value4<FieldWord28 then begin
            for Temp2 := 1 to FieldWord28-Value4 do begin
              FaxCArea30(FieldCount36, 0);
            end;
            inc(FieldCount35, FieldWord28);
          end else begin
            inc(FieldCount35, Value4);
          end;
          inc(Num, Value4);
        until Num>=Arg8;
      end;
    end;
  end;
end;


{ Read a block from FieldData20. }
function FaxClassReadBlock2(Arg9: pointer; Arg8: TStr79): word;
var
  Num5: word;
  Temp10: TStr7;  { temp10 }
  Temp11: TFields9 absolute Temp10;
  Value8: byte absolute Temp10;

begin
  with PView117(Arg9)^ do begin
    with PView116(FieldPtr71)^ do begin
      with PView115(FieldPtr72)^ do begin
        FieldData19 := ApmiApmoGetApmiApmo4(Arg8, FaxRArea10);
        FieldCh := FaxArea12;
        FaxArea12 := chr(64);
        assign(FieldData20, FieldData19);                             { Associate the file with its DOS name. }
        reset(FieldData20, 1);
        FaxArea12 := FieldCh;
        Num5 := ioresult;
        if Num5<>0 then begin
          FaxClassReadBlock2 := Num5;
        end else begin
          blockread(FieldData20, FieldValue75, 64);
          Num5 := ioresult;
          if Num5<>0 then begin
            close(FieldData20);                                       { Release the file handle. }
            if ioresult=0 then begin
            end;
            FaxClassReadBlock2 := Num5;
          end else begin
            move(FieldValue75, Temp11.f, 6);
            Value8 := 6;
            if Temp10<>FaxCArea11 then begin
              FaxClassReadBlock2 := 9970;
              close(FieldData20);
              if ioresult<>0 then begin                               { Check the file operation. }
              end;
            end else begin
              FaxClassReadBlock2 := 0;
            end;
          end;
        end;
      end;
    end;
  end;
end;


{ Read a block from FieldData21. }
function FaxClassReadBlock3(Arg8: pointer): boolean;
var
  Num: TByteArray3;

begin
  with PView120(Arg8)^ do begin
    with PView119(FieldPtr73)^ do begin
      with PView118(FieldPtr74)^ do begin
        FaxClassReadBlock3 := false;
        if FieldValue76<>0 then begin
          if FieldValue78<>0 then begin
            close(FieldData21);                                       { Release the file handle. }
            ApMiscUpdateApMisc(FaxClassReadBlock2(Arg8, FieldText15));
            if PortStatus<>0 then begin
              CompArea6(FieldCount38, PortStatus);
              exit;
            end;
          end else begin
            close(FieldFile);
            if ioresult<>0 then begin
            end;
            FieldValue82 := 0;
          end;
          FieldValue76 := 0;
          FieldValue77 := 0;
        end else begin
          inc(FieldWord29);
          FieldCount37 := 0;
        end;
        ApMiscUpdateApMisc(FaxClassReadBlock(Arg8, FieldWord29));
      end;
      if PortStatus<>0 then begin
        CompArea6(FieldCount38, PortStatus);
      end else begin
        blockread(FieldData21, FieldValue79, 16);                     { Read the next block. }
        FieldValue80 := byte(FlagIsSet(FieldWord30, 4));
        ApMiscUpdateApMisc(ioresult);
        if PortStatus<>0 then begin
          CompArea6(FieldCount38, PortStatus);
        end else begin
          if FieldWord30 and 1<>0 then begin
            FieldValue81 := 49;
          end else begin
            FieldValue81 := 48;
          end;
          FaxClassReadBlock3 := true;
        end;
      end;
    end;
  end;
end;


{ Read a block from FieldData22. }
function FaxClassCloseClose5(Arg8: pointer): boolean;

begin
  with PView123(Arg8)^ do begin
    with PView122(FieldPtr75)^ do begin
      with PView121(FieldPtr76)^ do begin
        FaxClassCloseClose5 := false;
        if FieldValue83<>0 then begin
          close(FieldData22);                                         { Release the file handle. }
          if ioresult<>0 then begin
          end;
          ApMiscUpdateApMisc(FaxClassReadBlock2(Arg8, FieldText16));
          if PortStatus<>0 then begin
            CompArea6(FieldCount39, PortStatus);
            exit;
          end;
          ApMiscUpdateApMisc(FaxClassReadBlock(Arg8, 1));
          if PortStatus<>0 then begin
            CompArea6(FieldCount39, PortStatus);
            exit;
          end;
          blockread(FieldData22, FieldValue84, 16);                   { Read the next block. }
          FieldValue85 := byte(FlagIsSet(FieldWord31, 4));
          ApMiscUpdateApMisc(ioresult);
          if PortStatus<>0 then begin
            CompArea6(FieldCount39, PortStatus);
            exit;
          end;
        end else begin
          FieldCh2 := FaxArea12;
          FaxArea12 := chr(64);
          assign(FieldFile2, FieldText16);                            { Associate the file with its DOS name. }
          reset(FieldFile2);
          FaxArea12 := FieldCh2;
          ApMiscUpdateApMisc(ioresult);
          if PortStatus<>0 then begin
            CompArea6(FieldCount39, PortStatus);
            exit;
          end else begin
            FieldValue87 := 1;
            if not ApFaxReadBlock(pointer(FieldCount40), 48, FieldValue86=49) then begin
              CompArea6(FieldCount39, 9803);
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
  FaxClassCloseClose5 := true;
end;


{ Read a block from FieldData28. }
function RunFaxClass10(Arg8: pointer): byte;
label Branch;
var
  Temp2: byte;  { temp2 }
  Value: byte;
  Num: byte;
  Letter: char;  { letter }
  Value4: char;
  Value3: TByteArray2;
  Num2: word;
  Num6: word;
  Temp12: string;  { temp12 }
  Temp13: TFields9 absolute Temp12;
  Value9: byte absolute Temp12;
  Value10: byte absolute Num2;

  { Dispatch on FieldValue92 and call CompArea4, CompArea6. }
  procedure FaxClassCheckStatus;

  begin
    with PView126(Arg8)^ do begin
      with PView125(FieldPtr77)^ do begin
        with PView124(FieldPtr78)^ do begin
          Temp2 := 0;
          Value := 0;
          while (CompArea5(FieldCount41)<>0) and (Temp2=0) do begin
            CompArea4(FieldCount41, Letter);
            FieldText17 := FieldText17+Letter;
            if ApPortUpperChar(FieldValue88, Letter, #13#10, 0) then begin
              FieldText17 := ApmiApmoGetApmiApmo(FieldText17);
              if FieldValue89<>0 then begin
                Temp2 := 1;
                Value := 1;
                if FaxClassFindTextError(Arg8) then begin
                  case FieldValue92 of
                    31, 32, 29: begin
                    end;
                  else
                    CompArea6(FieldCount41, 9940);
                    FieldValue92 := 43;
                  end;
                end else if FaxClassFindText3(Arg8) and (FieldValue92<>38) then begin
                  CompArea6(FieldCount41, 9807);
                  FieldWord32 := FaxClassCopyText(Arg8);
                  FieldValue92 := 43;
                end;
              end;
            end else if ApPortUpperChar(FieldValue90, Letter, #16#3, 0) then begin
              FieldValue91 := byte(FaxClassSetStatus6(Arg8, Num));
              if (PortStatus=9902) or (PortStatus=9810) then begin
                CompArea6(FieldCount41, PortStatus);
                FieldValue92 := 43;
                Value := 1;
              end;
              if Num<>0 then begin
                if GetFaxClass5(Arg8) then begin
                  RunFaxClass5(Arg8);
                  FieldValue92 := 11;
                end else begin
                  CompArea6(FieldCount41, 9806);
                  FieldValue92 := 43;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;


  { Read a block from FieldData23. }
  function FaxClassReadBlock4: word;
  var
    Num7: word;
    Temp14: TByteArray2;  { temp14 }

  begin
    with PView129(Arg8)^ do begin
      with PView128(FieldPtr80)^ do begin
        with PView127(FieldPtr81)^ do begin
          blockread(FieldData23, Num7, 2, FieldWord33);               { Read the next block. }
          if Num7>4096 then begin
            Num7 := 4096;
          end;
          blockread(FieldData23, PByte(FieldPtr79)^, Num7, FieldWord33);
          FaxClassReadBlock4 := ioresult;
          if Num7<FieldWord34 then begin
            fillchar(PByteArray2(FieldPtr79)^[Num7], FieldWord34-FieldWord33, 0);
            FieldWord33 := FieldWord34;
          end;
          inc(FieldCount42, Num7+1+1);
        end;
      end;
    end;
  end;


  { Read a block from FieldData28. }
  procedure FaxClassReadBlock5;

  begin
    with PView132(Arg8)^ do begin
      with PView131(FieldPtr82)^ do begin
        with PView130(FieldPtr83)^ do begin
          if GetApCom3(FieldCount43) then begin
            ApTimerUpdateApTimer2(FaxCArea6);
            PutString(pointer(FieldCount43), '+++');
            ApTimerUpdateApTimer2(FaxCArea6);
            RunFaxClass2(Arg8, 'ATH0');
            ApTimerUpdateApTimer2(FaxCArea6);
            FlushInBuffer(FieldCount43);
            if GetApCom3(FieldCount43) then begin
              RunFaxClass6(Arg8);
            end;
          end else begin
            RunFaxClass2(Arg8, 'ATH0');
          end;
        end;
      end;
    end;
  end;


begin
  with PView135(Arg8)^ do begin
    with PView134(FieldPtr86)^ do begin
      with PView133(FieldPtr87)^ do begin
        ApMiscUpdateApMisc(FieldWord35);
        if (PortStatus<>2926) and FaxClassGetFaxClass26(Arg8) then begin
          FlushOutBuffer(longint(FieldPtr84));
          PutString(FieldPtr84, #16#3);
          if (FieldValue93=3) and ((FieldData29>17) and (FieldData29<41)) then begin
            PutString(FieldPtr84, 'AT+FK'#13);
          end;
          ApMiscUpdateApMisc(2926);
          FieldData29 := 43;
        end;
        { Test for timeout. }
        if TimerExpired(FieldData24) or (FieldValue98<>0) then begin
          FieldValue98 := 0;
          NewTimer(FieldValue94, FieldWord43);
          RunFaxData(Arg8, 0, 0);
        end;
        case FieldData29 of
          1, 2, 7, 8, 22, 23, 19, 20, 21, 24, 25, 26, 28, 36, 40, 41, 42, 43: begin
          end;
        else
          FaxClassCheckStatus;
          if TimerExpired(FieldData27) then begin                     { Test for timeout. }
            case FieldData29 of
              32: begin
                FaxCArea30View(FieldPtr84, 32);
                FieldData29 := 28;
              end;
              35: begin
                FaxClassReadBlock5;
                FieldData29 := 41;
              end;
            else
              CompArea6View(FieldPtr84, 2923);
              FieldData29 := 43;
            end;
          end else if Value=0 then begin
            goto Branch;
          end;
        end;
        case FieldData29 of
          1: begin
            if GetFaxData(Arg8, FieldText18, 40, FieldValue95, FieldValue96)<>0 then begin
              RunFaxData2(Arg8, FieldText18, FieldText19, 0);
              FieldWord36 := 0;
              FieldValue97 := 0;
              FieldFlag11 := false;
              FieldWord37 := 0;
              FieldWord38 := 0;
              FieldIndex := 1;
              FieldIndex3 := 0;
              FieldWord44 := 0;
              if FieldValue95<>0 then begin
                ApMiscUpdateApMisc(FaxClassReadBlock2(Arg8, FieldText19));
                if PortStatus<>0 then begin
                  CompArea6View(FieldPtr84, PortStatus);
                  FieldData29 := 43;
                  goto Branch;
                end;
                move(FieldValue99, Temp13.f, 6);                      { Copy the data to the destination. }
                Value9 := 6;
                if Temp12<>FaxCArea11 then begin
                  CompArea6View(FieldPtr84, 9970);
                  FieldData29 := 43;
                  goto Branch;
                end;
                FieldWord37 := FieldWord45;
              end else if FieldValue96<>0 then begin
                FieldWord37 := 0;
              end else begin
                CompArea6View(FieldPtr84, 9917);
                FieldData29 := 43;
                goto Branch;
              end;
              FieldData29 := 2;
              FieldWord39 := 1;
              if not FlagIsSet(FieldWord40, 16) then begin            { Test the selected bits. }
                RunApCom(longint(FieldPtr84));
              end;
            end else begin
              FieldData29 := 42;
            end;
          end;
          2: begin
            FieldData25 := UpdateApmiApmo4(FieldData25);
            if FieldValue96<>0 then begin
              FieldWord38 := 1;
              FieldValue97 := 1;
              FieldFlag11 := pos('.'+FaxRArea10, FieldText20)<>0;     { Locate the text in the string. }
            end;
            if FieldValue95<>0 then begin
              ApMiscUpdateApMisc(FaxClassReadBlock(Arg8, FieldIndex));
              if PortStatus<>0 then begin
                CompArea6View(FieldPtr84, PortStatus);
                FieldData29 := 43;
                goto Branch;
              end;
              blockread(FieldData28, FieldCount46, 16);
              FieldValue100 := byte(FlagIsSet(FieldWord46, 4));       { Test the selected bits. }
              ApMiscUpdateApMisc(ioresult);
              if PortStatus<>0 then begin
                CompArea6View(FieldPtr84, PortStatus);
                FieldData29 := 43;
                goto Branch;
              end;
              if FieldWord46 and 1<>0 then begin
                FieldCh3 := chr(49);
              end else begin
                FieldCh3 := chr(48);
              end;
            end else begin
              FieldCh3 := chr(48);
              if FieldFlag11 then begin
                if not FaxClassCloseClose5(Arg8) then begin
                  goto Branch;
                end;
                if FieldWord46 and 1<>0 then begin
                  FieldCh3 := chr(49);
                end else begin
                  FieldCh3 := chr(48);
                end;
                close(FieldData28);                                   { Release the file handle. }
                if ioresult<>0 then begin
                end;
              end;
            end;
            FieldWord39 := 1;
            FieldValue98 := 1;
            if FieldValue93=2 then begin
              FieldData29 := 3;
              RunFaxClass2(Arg8, 'AT+FCLASS=1');
            end else begin
              RunFaxClass2(Arg8, 'AT+FCLASS=2');
              FieldData29 := 4;
            end;
          end;
          3: begin
            if FaxClassFindText(Arg8) then begin
              FieldData29 := 7;
            end else begin
              CompArea6View(FieldPtr84, 9805);
              FieldData29 := 43;
            end;
          end;
          4: begin
            if FaxClassFindText(Arg8) then begin
              RunFaxClass2(Arg8, 'AT+FLID="'+FieldData25+'"');
              FieldData29 := 5;
            end else begin
              CompArea6View(FieldPtr84, 9805);
              FieldData29 := 43;
            end;
          end;
          5: begin
            if FaxClassFindText(Arg8) then begin
              if FieldWord46 and 2<>0 then begin
                Value4 := chr(49);
              end else begin
                Value4 := chr(48);
              end;
              RunFaxClass2(Arg8, 'AT+FDIS='+FieldCh3+','+GetFaxClass2(Arg8)+','+Value4+',2,0,'+FieldCh4+',0,0');
              FieldData29 := 6;
            end else begin
              CompArea6View(FieldPtr84, 9805);
              FieldData29 := 43;
            end;
          end;
          6: begin
            if FaxClassFindText(Arg8) then begin
              FieldData29 := 7;
            end else begin
              CompArea6View(FieldPtr84, 9805);
              FieldData29 := 43;
            end;
          end;
          7: begin
            if FieldValue101<>0 then begin
              Value9 := 0;
            end else begin
              Value9 := 0;
            end;
            Temp12 := Temp12+FieldText21+FieldText18;
            RunFaxClass2(Arg8, Temp12);
            NewTimer(FieldValue102, FieldIndex2);                     { Start the timeout. }
            FieldWord39 := 2;
            FieldValue98 := 1;
            if FieldValue93=2 then begin
              FieldData29 := 9;
            end else begin
              FieldData29 := 17;
            end;
          end;
          8: begin
            FieldWord39 := 3;
            if TimerExpired(FieldData27) then begin                   { Test for timeout. }
              FieldData29 := 7;
            end;
          end;
          9: begin
            if FaxClassFindText2(Arg8) then begin
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindText(Arg8) then begin
              if FieldValue103<>0 then begin
                ApTimerUpdateApTimer2(FaxCArea8);
                RunFaxClass5(Arg8);
                FieldValue103 := 0;
                FieldData29 := 10;
              end else begin
                RunFaxClass4(Arg8);
              end;
            end else if (pos('BUSY', FieldText22)<>0) or (pos('ANSWER', FieldText22)<>0) then begin
              inc(FieldWord36);
              if (FieldWord36<FieldWord41) or (FieldWord41=0) then begin
                FieldWord39 := 3;
                FieldValue98 := 1;
                FieldData29 := 8;
                NewTimer(FieldValue102, FieldWord42);                 { Start the timeout. }
              end else begin
                RunFaxData(Arg8, 0, 0);
                if FlagIsSet(FieldWord40, 1) then begin
                  CompArea6View(FieldPtr84, 9802);
                  FieldData29 := 43;
                end else begin
                  close(FieldData28);
                  if ioresult=0 then begin
                  end;
                  CompArea6View(FieldPtr84, 9802);
                  RunFaxData2(Arg8, FieldText18, FieldText19, 2);
                  ApMiscUpdateApMisc(0);
                  FieldWord39 := 1;
                  FieldData29 := 1;
                end;
              end;
            end else if pos('VOICE', FieldText22)>0 then begin
              CompArea6View(FieldPtr84, 9800);
              FieldData29 := 43;
            end else if pos('NO DIAL', FieldText22)>0 then begin
              CompArea6View(FieldPtr84, 9944);
              FieldData29 := 43;
            end else if FaxClassFindTextCarrier(Arg8) then begin
              CompArea6View(FieldPtr84, 9943);
              FieldData29 := 43;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          10: begin
            if FaxClassFindText2(Arg8) then begin
              ProcessFaxClass2(Arg8);
              FaxClassStartTimer(Arg8);
              FieldData29 := 11;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          11: begin
            if FaxClassFindText2(Arg8) then begin
              DispatchFaxClass3(Arg8, 0);
              FaxClassStartTimer(Arg8);
              FieldData29 := 12;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          12: begin
            if FaxClassFindText(Arg8) then begin
              RunFaxClass3(Arg8, 'AT+FTM='+FieldText23);
              FieldData29 := 13;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          13: begin
            if FaxClassFindText2(Arg8) then begin
              if not FlagIsSet(FieldWord40, 16) then begin            { Test the selected bits. }
                SWFlowEnableOpt(longint(FieldPtr84), 0, 0, 2);
              end;
              ProcessFaxClass4(Arg8);
              FaxClassStartTimer(Arg8);
              FieldData29 := 14;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          14: begin
            if FaxClassFindText(Arg8) then begin
              if not FlagIsSet(FieldWord40, 16) then begin            { Test the selected bits. }
                RunApCom(longint(FieldPtr84));
              end;
              ApTimerUpdateApTimer2(FaxCArea8);
              RunFaxClass4(Arg8);
              FieldData29 := 15;
              FieldValue104 := 0;
            end;
          end;
          15: begin
            if FaxClassFindText(Arg8) then begin
              if FieldValue103<>0 then begin
                if FieldValue104<>0 then begin
                  ApTimerUpdateApTimer2(FaxCArea8);
                  RunFaxClass3(Arg8, 'AT+FTM='+FieldText23);
                  FieldValue103 := 0;
                  FieldData29 := 16;
                end else begin
                  ApTimerUpdateApTimer2(FaxCArea8);
                  RunFaxClass5(Arg8);
                  FieldData29 := 11;
                end;
              end else begin
                RunFaxClass4(Arg8);
                FaxClassStartTimer(Arg8);
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          16: begin
            if FaxClassFindText2(Arg8) then begin
              FieldData29 := 19;
              NewTimer(FieldValue102, 18);                            { Start the timeout. }
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          17: begin
            if pos('+FCON', FieldText22)<>0 then begin
              NewTimer(FieldValue102, FieldWord47);
              FieldValue105 := 0;
              FieldData29 := 18;
            end else if (pos('BUSY', FieldText22)<>0) or (pos('ANSWER', FieldText22)<>0) then begin
              inc(FieldWord36);
              if (FieldWord36<FieldWord41) or (FieldWord41=0) then begin
                FieldWord39 := 3;
                FieldValue98 := 1;
                FieldData29 := 8;
                NewTimer(FieldValue102, FieldWord42);                 { Start the timeout. }
              end else begin
                RunFaxData(Arg8, 0, 0);
                if FlagIsSet(FieldWord40, 1) then begin
                  CompArea6View(FieldPtr84, 9802);
                  FieldValue98 := 1;
                  FieldData29 := 43;
                end else begin
                  close(FieldData28);
                  if ioresult=0 then begin
                  end;
                  CompArea6View(FieldPtr84, 9802);
                  RunFaxData2(Arg8, FieldText18, FieldText19, 2);
                  ApMiscUpdateApMisc(0);
                  FieldData29 := 1;
                end;
              end;
            end else if pos('VOICE', FieldText22)>0 then begin
              CompArea6View(FieldPtr84, 9800);
              FieldData29 := 43;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          18: begin
            if pos('+FDIS', FieldText22)<>0 then begin                { Locate the text in the string. }
              ApFaxUpdateApFax86(FieldText22);
              DispatchFaxClass2(Arg8, FieldText22);
              if (FieldWord46 and 2<>0) and (FieldValue106=0) or (FieldWord46 and 1<>0) and (FieldValue107=0) then begin
                ApMiscUpdateApMisc(9810);
                FieldData29 := 43;
              end else begin
                FieldWord39 := 40;
                FieldValue98 := 1;
                FaxClassStartTimer(Arg8);
              end;
            end else if pos('FCSI', FieldText22)<>0 then begin
              ApFaxUpdateApFax86(FieldText22);
              FieldData26 := ApFaxGetApFax33(FieldText22);
              FieldWord39 := 41;
              FieldValue98 := 1;
              FaxClassStartTimer(Arg8);
            end else if pos('+FDCS', FieldText22)>0 then begin
              ApFaxUpdateApFax86(FieldText22);
              DispatchFaxClass2(Arg8, FieldText22);
              FieldWord39 := 40;
              FieldValue98 := 1;
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindText(Arg8) then begin
              RunFaxClass2(Arg8, 'AT+FDT');
            end else if FaxClassFindText2(Arg8) then begin
              FieldData29 := 19;
              NewTimer(FieldValue102, 18);                            { Start the timeout. }
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          19: begin
            if CompArea5View(FieldPtr84)<>0 then begin
              CompArea4View(FieldPtr84, Letter);
            end else begin
              Letter := chr(0);
            end;
            { Test for timeout. }
            if (Letter=#17) or TimerExpired(FieldData27) then begin
              FieldData29 := 20;
              NewTimer(FieldValue102, FieldWord48);
            end;
          end;
          20: begin
            if not FlagIsSet(FieldWord40, 16) then begin
              SWFlowEnableOpt(longint(FieldPtr84), 0, 0, 2);
            end;
            FieldWord39 := 4;
            if OutBuffFree(longint(FieldPtr84))>=2048 then begin
              FieldData29 := 21;
            end else if TimerExpired(FieldData27) then begin
              CompArea6View(FieldPtr84, 2923);
              FieldData29 := 43;
            end;
          end;
          21: begin
            if not ApFaxReadBlock(FieldPtr88, 16, FieldCh3='1') then begin
              CompArea6View(FieldPtr84, 9803);
              FieldData29 := 43;
              goto Branch;
            end;
            if FieldValue110<>0 then begin
              Temp12 := FaxDataCopyText(Arg8, FieldText24);
              ProcessFaxClass5(Arg8, FaxCArea);
              Num6 := OutBuffUsed(longint(FieldPtr84));
              for Num2 := Num6 to FaxCArea3 do begin
                FaxCArea30View(FieldPtr84, 0);
              end;
              for Num2 := 1 to PFields11(PPointer(FieldPtr88)^)^.f do begin
                ApFaxUpdateApFax91(FieldPtr88, Temp12, Value10, PByte(FieldPtr85)^, FieldWord49, 1);
                PollFaxClass(Arg8, PByte(FieldPtr85)^, FieldWord49);
              end;
              FieldWord49 := 1;
            end else begin
              ProcessFaxClass5(Arg8, FaxCArea);
            end;
            Num6 := OutBuffUsed(longint(FieldPtr84));
            for Num2 := Num6 to FaxCArea3 do begin
              FaxCArea30View(FieldPtr84, 0);
            end;
            if FieldValue96=0 then begin
              FieldData29 := 24;
            end else begin
              FieldData29 := 22;
            end;
          end;
          22: begin
            FieldCount44 := 0;
            if not FaxClassCloseClose5(Arg8) then begin
              goto Branch;
            end;
            if FieldFlag11 then begin
              FieldData29 := 24;
            end else begin
              FieldData29 := 23;
              NewTimer(FieldValue102, FieldWord48);                   { Start the timeout. }
              FieldWord39 := 4;
            end;
          end;
          23: begin
            if OutBuffFree(longint(FieldPtr84))>=4096 then begin
              if not eof(FieldFile3) then begin
                readln(FieldFile3, Temp12);
                ApMiscUpdateApMisc(ioresult);
                if PortStatus<>0 then begin
                  CompArea6View(FieldPtr84, PortStatus);
                  FieldData29 := 43;
                  goto Branch;
                end;
                Temp12 := FaxDataCopyText(Arg8, Temp12);
                for Num2 := 1 to PFields11(PPointer(FieldPtr88)^)^.f do begin
                  ApFaxUpdateApFax91(FieldPtr88, Temp12, Value10, PByte(FieldPtr85)^, FieldWord49, 1);
                  PollFaxClass(Arg8, PByte(FieldPtr85)^, FieldWord49);
                end;
              end else begin
                ApFaxCopyData4(FieldPtr88, PByte(FieldPtr85)^, FieldWord49);
                ProcessFaxClass6(Arg8, PByte(FieldPtr85)^, FieldWord49);
                for Num2 := FieldWord49 to FieldWord50 do begin
                  FaxCArea30View(FieldPtr84, 0);
                end;
                if FieldValue93=2 then begin
                  RunFaxClass8(Arg8);
                  FieldWord39 := 4;
                end;
                FieldData29 := 26;
              end;
              FieldWord39 := 4;
              FieldValue98 := 1;
              NewTimer(FieldValue102, FieldWord48);                   { Start the timeout. }
            end else if TimerExpired(FieldData27) then begin
              CompArea6View(FieldPtr84, 2921);
              FieldValue98 := 1;
              FieldData29 := 43;
              goto Branch;
            end;
          end;
          24: begin
            FieldCount44 := 0;
            FieldCount45 := FieldCount46;
            FieldData29 := 25;
            FieldValue98 := 1;
            NewTimer(FieldValue102, FieldWord48);                     { Start the timeout. }
          end;
          25: begin
            if OutBuffFree(longint(FieldPtr84))>=4096 then begin
              Num6 := 0;
              while (Num6<FaxCArea2) and ((OutBuffUsed(longint(FieldPtr84))<=FaxCArea3) and (OutBuffFree(longint(
    FieldPtr84))>=4096)) do begin
                inc(Num6);
                if FieldCount44<FieldCount45 then begin
                  if FieldValue100<>0 then begin
                    ApMiscUpdateApMisc(FaxClassReadBlock4);
                  end else begin
                    { Read the next block. }
                    blockread(FieldData28, PByte(FieldPtr85)^, 4096, FieldWord49);
                    inc(FieldCount44, FieldWord49);
                    ApMiscUpdateApMisc(ioresult);
                  end;
                  if PortStatus<>0 then begin
                    CompArea6View(FieldPtr84, PortStatus);
                    FieldData29 := 43;
                    goto Branch;
                  end;
                  ProcessFaxClass6(Arg8, PByte(FieldPtr85)^, FieldWord49);
                  NewTimer(FieldValue102, FieldWord48);               { Start the timeout. }
                end else begin
                  if FieldValue93=2 then begin
                    RunFaxClass8(Arg8);
                    FieldWord39 := 4;
                  end;
                  FieldData29 := 26;
                  NewTimer(FieldValue102, FieldWord48);
                  Num6 := FaxCArea2+1;
                end;
              end;
            end else if TimerExpired(FieldData27) then begin
              CompArea6View(FieldPtr84, 2921);
              FieldValue98 := 1;
              FieldData29 := 43;
              goto Branch;
            end;
          end;
          26: begin
            if OutBuffUsed(longint(FieldPtr84))<=1 then begin
              if not FlagIsSet(FieldWord40, 16) then begin            { Test the selected bits. }
                RunApCom(longint(FieldPtr84));
              end;
              if FieldValue93=2 then begin
                FieldData29 := 27;
              end else begin
                FieldData29 := 36;
              end;
              FieldValue98 := 1;
              FieldWord39 := 4;
            end else if TimerExpired(FieldData27) then begin
              CompArea6View(FieldPtr84, 2923);
              FieldValue98 := 1;
              FieldData29 := 43;
            end;
          end;
          27: begin
            if FaxClassFindText(Arg8) then begin
              FieldWord51 := 0;
              FieldData29 := 28;
              FieldWord39 := 5;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          28: begin
            inc(FieldWord51);
            if FieldWord51>3 then begin
              CompArea6View(FieldPtr84, 2923);
              FieldValue98 := 1;
              FieldData29 := 43;
            end else begin
              ApTimerUpdateApTimer2(DgroArea81);
              RunFaxClass5(Arg8);
              FieldData29 := 29;
            end;
          end;
          29: begin
            if FaxClassFindText2(Arg8) then begin
              if (FieldValue95<>0) and ((FieldIndex<FieldWord45) or (FieldValue97<>0)) then begin
                RunFaxClass9(Arg8, 79);
              end else begin
                RunFaxClass9(Arg8, 47);
              end;
              FaxClassStartTimer(Arg8);
              FieldData29 := 30;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          30: begin
            if FaxClassFindText(Arg8) then begin
              ApTimerUpdateApTimer2(FaxCArea8);
              RunFaxClass4(Arg8);
              FieldData29 := 32;
              NewTimer(FieldValue102, 54);                            { Start the timeout. }
              FieldValue111 := 0;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          31: begin
            if FaxClassFindText(Arg8) then begin
              ApTimerUpdateApTimer2(FaxCArea8);
              RunFaxClass4(Arg8);
              FieldData29 := 32;
              NewTimer(FieldValue102, 54);                            { Start the timeout. }
              FieldValue111 := 0;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          32: begin
            if FaxClassFindText2(Arg8) then begin
              FieldValue111 := 1;
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindTextError(Arg8) then begin
              FieldData29 := 28;
            end else if FaxClassFindText(Arg8) then begin
              if FieldValue103<>0 then begin
                FieldValue103 := 0;
                case FieldValue108 of
                  204: begin
                    if (FieldIndex<FieldWord45) or (FieldValue97<>0) then begin
                      if not FaxClassReadBlock3(Arg8) then begin
                        FieldData29 := 43;
                        goto Branch;
                      end;
                      RunFaxClass5(Arg8);
                      FieldData29 := 11;
                    end else begin
                      RunFaxClass5(Arg8);
                      FieldData29 := 33;
                    end;
                  end;
                  76: begin
                    CompArea6View(FieldPtr84, 9807);
                    FieldData29 := 43;
                  end;
                  140: begin
                    if (FieldIndex<FieldWord45) or (FieldValue97<>0) and (FieldValue95<>0) then begin
                      if not FaxClassReadBlock3(Arg8) then begin
                        FieldData29 := 43;
                        goto Branch;
                      end;
                      RunFaxClass3(Arg8, 'AT+FTM='+FieldText23);
                      FieldData29 := 16;
                    end else begin
                      RunFaxClass5(Arg8);
                      FieldData29 := 33;
                    end;
                  end;
                end;
              end else begin
                RunFaxClass4(Arg8);
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          33: begin
            if FaxClassFindText2(Arg8) then begin
              RunFaxClass9(Arg8, 251);
              FaxClassStartTimer(Arg8);
              FieldData29 := 34;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          34: begin
            if FaxClassFindText(Arg8) then begin
              RunFaxClass2(Arg8, 'ATH');
              NewTimer(FieldValue102, 36);                            { Start the timeout. }
              FieldData29 := 35;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          35: begin
            if FaxClassFindText(Arg8) then begin
              FieldData29 := 41;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          36: begin
            FaxCArea30View(FieldPtr84, 16);
            FaxCArea30View(FieldPtr84, 3);
            FieldData29 := 37;
            FieldValue105 := 0;
            NewTimer(FieldValue102, FieldWord48);                     { Start the timeout. }
            FieldWord39 := 5;
            FieldValue98 := 1;
          end;
          37: begin
            if FaxClassFindText(Arg8) then begin
              if (FieldValue95<>0) and ((FieldValue97<>0) or (FieldIndex<FieldWord45)) then begin
                Temp12 := 'AT+FET=0';
              end else begin
                Temp12 := 'AT+FET=2';
              end;
              RunFaxClass2(Arg8, Temp12);
              FieldData29 := 38;
              NewTimer(FieldValue102, FieldWord47);                   { Start the timeout. }
            end else begin
              CompArea6View(FieldPtr84, 9807);
              FieldData29 := 43;
            end;
          end;
          38: begin
            if FaxClassFindText(Arg8) then begin
              FieldData29 := 40;
            end else if FaxClassFindText3(Arg8) then begin
              FieldWord44 := FaxClassCopyText(Arg8);
              FaxClassStartTimer(Arg8);
            end else if pos('FPTS', FieldText22)<>0 then begin
              ApFaxUpdateApFax86(FieldText22);
              FieldValue112 := 0;
              case FieldValue109 of
                49, 51: begin
                  FieldWord39 := 7;
                  FieldValue98 := 1;
                  FaxClassStartTimer(Arg8);
                end;
                50: begin
                  FieldValue112 := 1;
                  FieldWord39 := 6;
                  FieldData29 := 39;
                  FieldValue98 := 1;
                  FaxClassStartTimer(Arg8);
                end;
                52, 53: begin
                  CompArea6View(FieldPtr84, 9902);
                  FieldValue98 := 1;
                  FieldData29 := 43;
                end;
              else
                CompArea6View(FieldPtr84, 9809);
                FieldValue98 := 1;
                FieldData29 := 43;
              end;
            end else begin
              CompArea6View(FieldPtr84, 9809);
              FieldValue98 := 1;
              FieldData29 := 43;
            end;
          end;
          39: begin
            if FaxClassFindText(Arg8) then begin
              inc(FieldIndex3);
              if FieldIndex3>FieldIndex4 then begin
                PutString(FieldPtr84, 'AT+FK');
                CompArea6View(FieldPtr84, 9807);
                FieldValue98 := 1;
                FieldData29 := 43;
              end else begin
                RunFaxClass2(Arg8, 'AT+FDT');
                if FieldValue95<>0 then begin
                  ApMiscUpdateApMisc(FaxClassReadBlock(Arg8, FieldIndex));
                  if PortStatus<>0 then begin
                    CompArea6View(FieldPtr84, PortStatus);
                    FieldData29 := 43;
                    goto Branch;
                  end;
                  blockread(FieldData28, FieldCount46, 16);           { Read the next block. }
                  FieldValue100 := byte(FlagIsSet(FieldWord46, 4));
                  ApMiscUpdateApMisc(ioresult);
                  if PortStatus<>0 then begin
                    CompArea6View(FieldPtr84, PortStatus);
                    FieldData29 := 43;
                    goto Branch;
                  end;
                end else begin
                  close(FieldFile3);
                  if ioresult<>0 then begin                           { Check the file operation. }
                  end;
                  FieldValue113 := 0;
                end;
              end;
            end else begin
              CompArea6View(FieldPtr84, 9807);
              FieldValue98 := 1;
              FieldData29 := 43;
            end;
          end;
          40: begin
            if (FieldValue95<>0) and ((FieldIndex<FieldWord45) or (FieldValue97<>0)) then begin
              if not FaxClassReadBlock3(Arg8) then begin
                FieldData29 := 43;
                goto Branch;
              end;
              RunFaxClass2(Arg8, 'AT+FDT');
              FieldData29 := 18;
            end else begin
              FieldData29 := 41;
            end;
          end;
          41: begin
            if FieldValue113<>0 then begin
              close(FieldFile3);                                      { Release the file handle. }
              if ioresult=0 then begin
              end;
              FieldValue113 := 0;
            end;
            close(FieldData28);
            if ioresult=0 then begin
            end;
            FieldIndex3 := 0;
            FieldValue97 := 0;
            RunFaxData2(Arg8, FieldText18, FieldText19, 1);
            FieldData29 := 1;
            SetFaxClass3(Arg8, 0);
          end;
          43: begin
            close(FieldData28);                                       { Release the file handle. }
            if ioresult<>0 then begin
            end;
            if FieldValue113<>0 then begin
              close(FieldFile3);
              if ioresult<>0 then begin
              end;
              FieldValue113 := 0;
            end;
            FieldWord35 := PortStatus;
            RunFaxData2(Arg8, FieldText18, FieldText19, 2);
            FaxClassReadBlock5;
            ApMiscUpdateApMisc(FieldWord35);
            { Test the selected bits. }
            if FlagIsSet(FieldWord40, 4) or (FlagIsSet(FieldWord40, 1) or (PortStatus=2926)) then begin
              RunFaxData(Arg8, 0, 1);
              PFields12(FieldPtr84)^.f := 0;
              FieldData29 := 44;
            end else begin
              FieldData29 := 1;
            end;
            FieldWord35 := PortStatus;
            SetFaxClass3(Arg8, 0);
            ApMiscUpdateApMisc(FieldWord35);
          end;
          42: begin
            ApMiscUpdateApMisc(0);
            RunFaxData(Arg8, 0, 1);
            FieldData29 := 44;
            PFields12(FieldPtr84)^.f := 0;
          end;
        end;
Branch:
        RunFaxClass10 := 1;
        case FieldData29 of
          9, 10, 11, 12, 13, 14, 15, 16: begin
            RunFaxClass10 := 2;
          end;
          1, 7, 22, 21, 24, 41, 42, 43: begin
            RunFaxClass10 := 0;
          end;
          44: begin
            RunFaxClass10 := 3;
          end;
        end;
        FieldWord35 := PortStatus;
      end;
    end;
  end;
end;


{ Fill the buffer at FieldValue115. }
procedure FaxClassSetStatus8(Arg8: pointer);
var
  Temp2: TByteArray2;  { temp2 }

begin
  with PView138(Arg8)^ do begin
    with PView137(FieldPtr90)^ do begin
      with PView136(FieldPtr91)^ do begin
        PFields12(FieldPtr89)^.f := 1;
        fillchar(FieldValue115, 64, 0);                               { Initialise the work area. }
        RunFaxData(Arg8, 1, 0);
        ApMiscUpdateApMisc(0);
        FieldWord52 := 0;
        FieldValue118 := 1;
        FieldWord53 := 1;
        FieldCount47 := FieldCount48;
        if (FieldValue114=1) and (GetFaxClass(Arg8, 1)=0) then begin
          ApMiscUpdateApMisc(9940);
        end else begin
          if FieldValue116=0 then begin
            if (FieldValue117<>0) and not FaxClassSetStatus4(Arg8, FieldText25) then begin
              exit;
            end;
            if not FaxClassSetStatus4(Arg8, FaxOptions) then begin
              exit;
            end;
            FieldValue116 := 1;
          end;
          if FieldValue114=2 then begin
            if not FaxClassSetStatus4(Arg8, 'AT+FCLASS=1') then begin
              exit;
            end;
          end else if not FaxClassSetStatus4(Arg8, 'AT+FCLASS=2') then begin
            exit;
          end;
          SetFaxClass3(Arg8, 1);
          if FieldValue114=2 then begin
            FaxClassSetStatus5(Arg8, 1);
          end;
        end;
      end;
    end;
  end;
end;


{ Fill the buffer at FieldValue120. }
procedure FaxClassSetStatus9(var Arg10; Arg9: TStr20; Arg8: longint);

begin
  if not GetSmalHel3(pointer(Arg10), 14) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView139(pointer(Arg10))^ do begin
      FaxClassSetStatus(FieldPtr92, Arg8);
      if FieldPtr92=nil then begin
        ApMiscUpdateApMisc(8);
        FreeFaxClass3(pointer(Arg10));
        exit;
      end;
      FaxDataSetStatus(FieldPtr93, Arg9);
      if FieldPtr93=nil then begin
        FreeFaxClass3(pointer(Arg10));
        exit;
      end;
    end;
    with PView142(pointer(Arg10))^ do begin
      with PView141(FieldPtr94)^ do begin
        with PView140(FieldPtr95)^ do begin
          fillchar(FieldValue120, 64, 0);                             { Initialise the work area. }
          fillchar(FieldValue121, 16, 0);
          FieldWord54 := 1;
          FieldWord55 := 0;
          FieldValue122 := 255;
          FieldValue119 := 0;
        end;
      end;
      FieldValue123 := 1;
      FieldValue124 := 0;
      FieldValue125 := 0;
      FieldValue126 := 1;
    end;
  end;
end;


{ Call FreeFaxData and FreeFaxClass. }
procedure FreeFaxClass3(var Arg8);

begin
  with PView143(pointer(Arg8))^ do begin
    FreeFaxData(FieldValue127);
    FreeFaxClass(FieldValue128);
  end;
  UpdateSmalHel3(pointer(Arg8), 14);
end;


{ Dispatch on FieldValue129 and call RunFaxClass6, CompArea6. }
function GetFaxClass6(Arg8: pointer): boolean;
var
  Num: TByteArray3;
  Value3: TStr3;

begin
  with PView146(Arg8)^ do begin
    with PView145(FieldPtr96)^ do begin
      with PView144(FieldPtr97)^ do begin
        GetFaxClass6 := false;
        RunFaxClass6(Arg8);
        if ((FieldValue130=0) or FaxClassSetStatus4(Arg8, FieldText27)) and FaxClassSetStatus4(Arg8, FaxOptions) then begin
          FieldValue131 := 1;
          if FieldValue129=1 then begin
            FieldValue129 := GetFaxClass(Arg8, FieldValue129);
          end;
          case FieldValue129 of
            2: begin
              Value3 := '1';
            end;
            3: begin
              Value3 := '2';
            end;
          else
            CompArea6(FieldCount49, 9805);
            exit;
          end;
          if not FaxClassSetStatus4(Arg8, 'AT+FCLASS='+Value3) then begin
            exit;
          end;
          SetFaxClass3(Arg8, 1);
          if FieldValue129=3 then begin
            if not FaxClassSetStatus4(Arg8, 'AT+FCR=1') then begin
              exit;
            end;
            if not FaxClassSetStatus4(Arg8, 'AT+FLID="'+FieldText26+'"') then begin
              exit;
            end;
            if not FaxClassSetStatus4(Arg8, 'AT+FAA='+FieldCh5) then begin
              exit;
            end;
            if not FaxClassSetStatus4(Arg8, 'AT+FDCC=1,'+GetFaxClass2(Arg8)+',1,2,0,0,0,0') then begin
              exit;
            end;
          end;
          GetFaxClass6 := true;
        end;
      end;
    end;
  end;
end;


{ Update FieldValue140, FieldValue141, FieldValue135 and call ApMiscUpdateApMisc. }
procedure FaxClassUpdateFaxClass60(Arg8: pointer);

begin
  with PView149(Arg8)^ do begin
    with PView148(FieldPtr98)^ do begin
      with PView147(FieldPtr99)^ do begin
        FieldValue140 := 19;
        FieldValue141 := 3;
        FieldValue135 := 1;
        FieldValue136 := 0;
        FieldValue137 := 1;
        ApMiscUpdateApMisc(0);
        FieldWord56 := 0;
        FieldCount50 := 0;
        FieldValue138 := 0;
        FieldValue132 := 0;
        FieldValue133 := 0;
        FieldValue134 := 0;
      end;
      FieldValue142 := 1;
      RunFaxData(Arg8, 1, 0);
      NewTimer(FieldValue139, FieldWord57);                           { Start the timeout. }
    end;
  end;
end;


{ Update FieldWord58. }
procedure FaxClassUpdateFaxClass61(Arg7: pointer; Arg8: word);
var
  Num: TByteArray4;

begin
  with PView150(PFields2(Arg7)^.f)^ do begin
    FieldWord58 := Arg8;
  end;
end;


{ Update FieldValue143. }
procedure SetFaxClass11(Arg7: pointer; Arg8: byte);
var
  Num: TByteArray4;

begin
  with PView151(PFields2(Arg7)^.f)^ do begin
    if Arg8<>0 then begin
      FieldValue143 := 49;
    end else begin
      FieldValue143 := 48;
    end;
  end;
end;


{ Update FieldValue144. }
procedure SetFaxClass12(Arg7: pointer; Arg8: byte);

begin
  with PView152(Arg7)^ do begin
    FieldValue144 := Arg8;
  end;
end;


{ Write a block to FieldData30. }
procedure FaxClassWriteBlock(Arg8: pointer);
var
  Temp2: word;  { temp2 }

begin
  with PView155(Arg8)^ do begin
    with PView154(FieldPtr101)^ do begin
      with PView153(FieldPtr102)^ do begin
      end;
      { Write the buffered data. }
      blockwrite(FieldData30, PByte(FieldPtr100)^, FieldWord59, Temp2);
      ApMiscUpdateApMisc(ioresult);
      if Temp2<>FieldWord59 then begin
        ApMiscUpdateApMisc(160);
      end;
      if PortStatus<>0 then begin
        CompArea6(FieldCount51, PortStatus);
      end;
      FieldWord59 := 0;
    end;
  end;
end;


{ Call ApMiscUpdateApMisc and CompArea4 and compute the return value. }
function RunFaxClass11(Arg8: pointer): boolean;
var
  Temp2: byte;  { temp2 }
  Num: word;

  { Update RunFaxClass11, FieldValue147 and call PByteArray2. }
  function FaxClassSetStatus10(Arg18: byte): boolean;

  begin
    with PView158(Arg8)^ do begin
      with PView157(FieldPtr104)^ do begin
        with PView156(FieldPtr105)^ do begin
          FaxClassSetStatus10 := true;
          if FieldValue145=3 then begin
            PByteArray2(FieldPtr103)^[FieldWord60] := RunFaxClass(Arg18);
          end else begin
            PByteArray2(FieldPtr103)^[FieldWord60] := Arg18;
          end;
        end;
        inc(FieldWord60);
        if FieldWord60>=4096 then begin
          FaxClassWriteBlock(Arg8);
          if PortStatus<>0 then begin
            FaxClassSetStatus10 := false;
          end;
        end;
      end;
    end;
  end;


begin
  with PView161(Arg8)^ do begin
    with PView160(FieldPtr106)^ do begin
      with PView159(FieldPtr107)^ do begin
        RunFaxClass11 := false;
        ApMiscUpdateApMisc(0);
        if CompArea5(FieldCount53)<>0 then begin
          Num := 0;
          while CompArea5(FieldCount53)<>0 do begin
            inc(Num);
            if Num>DgroArea77 then begin
              exit;
            end;
            CompArea4(FieldCount53, Temp2);
            ApMiscUpdateApMisc(0);
            if (Temp2=3) and (FieldValue147=16) then begin
              FaxClassWriteBlock(Arg8);
              RunFaxClass11 := true;
              exit;
            end;
            if (Temp2<>16) or (Temp2=16) and (FieldValue147=16) then begin
              if FaxClassSetStatus10(Temp2) then begin
                inc(FieldCount52, 1);
              end else begin
                RunFaxClass11 := true;
                exit;
              end;
              if FieldValue147=16 then begin
                FieldValue147 := 255;
              end else begin
                FieldValue147 := Temp2;
              end;
            end else begin
              FieldValue147 := Temp2;
            end;
          end;
          NewTimer(FieldValue146, FieldWord61);                       { Start the timeout. }
        end else if TimerExpired(FieldData31) then begin
          ApMiscUpdateApMisc(2923);
          RunFaxClass11 := true;
        end;
      end;
    end;
  end;
end;


{ Write a block to FieldData33. }
function FaxClassWriteBlock2(Arg8: pointer): word;
var
  Num: word;
  Value3: longint;
  Num2: word;

begin
  with PView165(Arg8)^ do begin
    with PView164(FieldPtr108)^ do begin
      with PView163(FieldPtr109)^ do begin
        with PView162(@FieldValue148)^ do begin
          FieldData32 := FieldText28;
          FieldCount54 := ApFaxReadDate;
        end;
      end;
      Value3 := filepos(FieldData33);                                 { Read the current record number. }
      Num := ioresult;
      if Num<>0 then begin
        FaxClassWriteBlock2 := Num;
      end else begin
        seek(FieldData33, 0);
        if Num<>0 then begin
          FaxClassWriteBlock2 := Num;
        end else begin
          blockwrite(FieldData33, FieldValue148, 64, Num2);
          Num := ioresult;                                            { Check the file operation. }
          if (Num=0) and (Num2<>64) then begin
            Num := 160;
          end;
          if Num<>0 then begin
            FaxClassWriteBlock2 := Num;
          end else begin
            seek(FieldData33, Value3);
            Num := ioresult;
            FaxClassWriteBlock2 := Num;
          end;
        end;
      end;
    end;
  end;
end;


{ Write a block to FieldData34. }
function FaxClassWriteBlock3(Arg11: pointer; Arg9: word; var Arg8): word;
var
  Num: word;
  Value4: word;
  Num2: longint;

begin
  with PView168(Arg11)^ do begin
    with PView167(FieldPtr110)^ do begin
      with PView166(FieldPtr111)^ do begin
      end;
      Num2 := filepos(FieldData34);                                   { Read the current record number. }
      Num := ioresult;
      if Num<>0 then begin
        FaxClassWriteBlock3 := Num;
      end else begin
        Num := FaxClassReadBlock(Arg11, Arg9);
        if Num<>0 then begin
          FaxClassWriteBlock3 := Num;
        end else begin
          blockwrite(FieldData34, byte(Arg8), 16, Value4);
          Num := ioresult;                                            { Check the file operation. }
          if (Num=0) and (Value4<>16) then begin
            Num := 160;
          end;
          if Num<>0 then begin
            FaxClassWriteBlock3 := Num;
          end else begin
            seek(FieldData34, Num2);
            Num := ioresult;
            FaxClassWriteBlock3 := Num;
          end;
        end;
      end;
    end;
  end;
end;


{ Write a block to FieldData41. }
function RunFaxClass12(Arg8: pointer): byte;
label Branch2;
var
  Temp2: TByteArray1;  { temp2 }
  Num: word;
  Letter: char;  { letter }
  Value4: byte;
  Value11: byte;
  Value3: byte;
  Num2: word;

  { Update FieldText29, FieldValue153, FieldWord62 and call CompArea4. }
  procedure FaxClassSetStatus11;

  begin
    with PView171(Arg8)^ do begin
      with PView170(FieldPtr112)^ do begin
        with PView169(FieldPtr113)^ do begin
          Value4 := 0;
          Value11 := 0;
          while (CompArea5(FieldCount55)<>0) and (Value4=0) do begin
            CompArea4(FieldCount55, Letter);
            FieldText29 := FieldText29+Letter;
            if ApPortUpperChar(FieldValue149, Letter, #13#10, 0) then begin
              FieldText29 := ApmiApmoGetApmiApmo(FieldText29);
              if FieldValue150<>0 then begin
                Value4 := 1;
                Value11 := 1;
                if FaxClassFindTextError(Arg8) then begin
                  CompArea6(FieldCount55, 9940);
                  FieldValue153 := 32;
                end else if FaxClassFindText3(Arg8) and (FieldValue153<>30) then begin
                  CompArea6(FieldCount55, 9807);
                  FieldWord62 := FaxClassCopyText(Arg8);
                  FieldValue153 := 32;
                end;
              end;
            end else if ApPortUpperChar(FieldValue151, Letter, #16#3, 0) then begin
              FieldValue152 := byte(FaxClassSetStatus6(Arg8, Value3));
              if PortStatus=9902 then begin
                if FieldValue153<>27 then begin
                  CompArea6(FieldCount55, PortStatus);
                  FieldValue153 := 32;
                  Value11 := 1;
                end else begin
                  ApMiscUpdateApMisc(0);
                end;
              end;
              if Value3<>0 then begin
                ApTimerUpdateApTimer2(FaxCArea8);
                RunFaxClass4(Arg8);
                FieldValue153 := 10;
              end;
            end;
          end;
        end;
      end;
    end;
  end;


  { Write a block to FieldData37. }
  function FaxClassWriteBlock4: boolean;

  begin
    with PView174(Arg8)^ do begin
      with PView173(FieldPtr114)^ do begin
        with PView172(FieldPtr115)^ do begin
          FaxClassWriteBlock4 := false;
          FieldWord63 := 1;
          fillchar(FieldValue154, 64, 0);                             { Initialise the work area. }
          move(FaxCArea11Value, FieldValue154, 6);
          FieldCount56 := ApFaxReadDate;
          FieldData36 := ClearApmiApmo(FieldText30, 32, 20);
          FieldWord64 := 0;
          FieldCount57 := 64;
          FieldData35 := GetFaxData2(longint(Arg8));
          assign(FieldData37, FieldData35);
        end;
        rewrite(FieldData37, 1);
        ApMiscUpdateApMisc(ioresult);
        if PortStatus=0 then begin
          blockwrite(FieldData37, FieldValue154, 64);                 { Write the buffered data. }
          ApMiscUpdateApMisc(ioresult);
          if PortStatus<>0 then begin
            exit;
          end;
        end else begin
          exit;
        end;
      end;
    end;
    FaxClassWriteBlock4 := true;
  end;


  { Write a block to FieldData41. }
  function FaxClassWriteBlock5: word;
  var
    Num7: word;

  begin
    with PView177(Arg8)^ do begin
      with PView176(FieldPtr116)^ do begin
        with PView175(FieldPtr117)^ do begin
          inc(FieldWord66);
          Num7 := FaxClassWriteBlock2(Arg8);
          if Num7=0 then begin
            FieldCount59 := FieldCount58;
            Num7 := FaxClassWriteBlock3(Arg8, FieldWord65, FieldCount59);
          end;
        end;
      end;
    end;
    FaxClassWriteBlock5 := Num7;
  end;


begin
  with PView183(Arg8)^ do begin
    with PView182(FieldPtr119)^ do begin
      with PView181(FieldPtr120)^ do begin
        ApMiscUpdateApMisc(FieldWord70);
        if (PortStatus<>2926) and FaxClassGetFaxClass26(Arg8) then begin
          if (FieldValue155=3) and (FieldData42>7) then begin
            PutString(FieldPtr118, 'AT+FK'#13);
          end;
          ApMiscUpdateApMisc(2926);
          FieldData42 := 32;
        end;
        { Test for timeout. }
        if (FieldValue172<>0) and (TimerExpired(FieldData38) or (FieldValue160<>0)) then begin
          FieldValue160 := 0;
          NewTimer(FieldValue156, FieldWord75);
          RunFaxData(Arg8, 0, 0);
        end;
        case FieldData42 of
          2, 3, 4, 5, 6, 8, 9, 10, 13, 11, 14, 15, 16, 17, 23, 24, 26, 27, 28, 20, 18, 19, 29, 30: begin
            FaxClassSetStatus11;
            if FieldData42=6 then begin
              NewTimer(FieldValue161, FieldWord76);
            end;
            if TimerExpired(FieldData40) then begin                   { Test for timeout. }
              case FieldData42 of
                10: begin
                  if FieldWord71<DgroArea83 then begin
                    inc(FieldWord71);
                    FaxCArea30View(FieldPtr118, 103);
                    NewTimer(FieldValue161, FaxCArea10);
                    FieldData42 := 13;
                    goto Branch2;
                  end else begin
                    CompArea6View(FieldPtr118, 2923);
                    FieldData42 := 32;
                  end;
                end;
                27: begin
                  FieldData42 := 31;
                end;
              else
                CompArea6View(FieldPtr118, 2923);
                FieldData42 := 32;
              end;
            end else if Value11=0 then begin
              goto Branch2;
            end;
          end;
        end;
        case FieldData42 of
          1: begin
            FieldWord77 := 0;
            FieldValue173 := 255;
            FieldValue162 := 0;
            FieldValue174 := 3;
            FieldWord72 := 0;
            FieldIndex5 := 0;
            FieldCount60 := 0;
            FieldValue163 := 0;
            FieldValue157 := 0;
            FieldValue158 := 0;
            FieldValue159 := 0;
            FieldWord71 := 0;
            FieldValue164 := 0;
            ExtPArea39View(FieldPtr118, 1, 1);
            if FieldValue155=2 then begin
              FieldData42 := 2;
              RunFaxClass2(Arg8, 'AT+FCLASS=1');
            end else begin
              FieldData42 := 3;
              RunFaxClass2(Arg8, 'AT+FCLASS=2');
            end;
            NewTimer(FieldValue161, FieldWord76);                     { Start the timeout. }
            FlushInBuffer(longint(FieldPtr118));
            if not FlagIsSet(FieldWord73, 16) then begin
              RunApCom(longint(FieldPtr118));
            end;
          end;
          2: begin
            if FaxClassFindText(Arg8) then begin
              SetFaxClass3(Arg8, 1);
              FieldData42 := 6;
              FieldWord74 := 20;
            end else begin
              CompArea6View(FieldPtr118, 9805);
              FieldData42 := 32;
            end;
          end;
          3: begin
            if FaxClassFindText(Arg8) then begin
              SetFaxClass3(Arg8, 1);
              RunFaxClass2(Arg8, 'AT+FDCC=1,'+GetFaxClass2(Arg8)+',1,2,0,'+FieldCh6+',0,0');
              FieldData42 := 5;
            end else begin
              CompArea6View(FieldPtr118, 9805);
              FieldData42 := 32;
            end;
          end;
          5: begin
            if FaxClassFindText(Arg8) then begin
              FieldData42 := 6;
              FieldWord74 := 20;
            end else begin
              CompArea6View(FieldPtr118, 9805);
              FieldData42 := 32;
            end;
          end;
          6: begin
            if pos('RING', FieldText32)>0 then begin                  { Locate the text in the string. }
              inc(FieldIndex5);
              if FieldIndex5>=FieldIndex6 then begin
                FieldValue174 := 3;
                FieldData42 := 7;
                FieldValue172 := 1;
                RunFaxData(Arg8, 1, 0);
                NewTimer(FieldValue161, FieldWord76);
              end;
            end else if pos('NO C', FieldText32)>0 then begin
              FieldWord74 := 21;
              FieldValue160 := 1;
            end else if FaxClassFindText2(Arg8) then begin
              CompArea6View(FieldPtr118, 9801);
              FieldData42 := 32;
            end else if pos('VOICE', FieldText32)>0 then begin
              CompArea6View(FieldPtr118, 9800);
              FieldData42 := 32;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          7: begin
            NewTimerSecs(FieldValue161, FieldWord76);
            RunFaxClass2(Arg8, 'ATA');
            FieldWord74 := 22;
            FieldValue160 := 1;
            if FieldValue155=2 then begin
              FieldData42 := 8;
            end else begin
              FieldData42 := 18;
            end;
          end;
          8: begin
            if FaxClassFindText2(Arg8) then begin
              ProcessFaxClass3(Arg8);
              FieldData42 := 9;
              FaxClassStartTimer(Arg8);
              FieldValue165 := 1;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          9: begin
            if FaxClassFindText2(Arg8) then begin
              DispatchFaxClass3(Arg8, 1);
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindText(Arg8) then begin
              RunFaxClass4(Arg8);
              NewTimer(FieldValue161, FaxCArea10);                    { Start the timeout. }
              FieldData42 := 10;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          10: begin
            if FaxClassFindText2(Arg8) then begin
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindText(Arg8) then begin
              if FieldValue166<>0 then begin
                RunFaxClass3(Arg8, 'AT+FRM='+FieldText33);
                FieldData42 := 11;
                if not FlagIsSet(FieldWord73, 16) then begin          { Test the selected bits. }
                  with PView178(FieldPtr118)^ do begin
                    SWFlowEnableOpt(longint(FieldPtr118), FieldWord67-FieldWord67 shr 2, FieldWord67 shr 2, 1);
                  end;
                end;
              end else begin
                RunFaxClass4(Arg8);
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          13: begin
            if FaxClassFindText(Arg8) then begin
              RunFaxClass5(Arg8);
              FieldData42 := 8;
            end else begin
              inc(FieldWord71);
              FaxClassStartTimer(Arg8);
            end;
          end;
          11: begin
            if FaxClassFindText2(Arg8) then begin
              FieldData42 := 12;
              FieldCount60 := 0;
              FieldWord78 := 0;
              NewTimer(FieldValue161, FieldWord76);                   { Start the timeout. }
              FieldWord70 := PortStatus;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          12: begin
            if CompArea5View(FieldPtr118)<>0 then begin
              FieldWord70 := PortStatus;
              while (CompArea5View(FieldPtr118)<>0) and (FieldData42=12) do begin
                CompArea4View(FieldPtr118, Letter);
                inc(FieldCount60, 1);
                if Letter<>#0 then begin
                  inc(FieldWord78);
                end;
                if Letter=#16 then begin
                  ApTimerUpdateApTimer2(10);
                  CompArea4View(FieldPtr118, Letter);
                  if Letter=#3 then begin
                    Num2 := longint(FieldWord78)*100 div FieldCount60;
                    if Num2<DgroArea78 then begin
                      FieldData42 := 15;
                      FaxClassStartTimer(Arg8);
                    end else begin
                      RunFaxClass5(Arg8);
                      FieldData42 := 14;
                    end;
                  end;
                end;
              end;
              ApMiscUpdateApMisc(FieldWord70);
            end;
          end;
          14: begin
            if FaxClassFindText2(Arg8) then begin
              RunFaxClass9(Arg8, 68);
              if FieldText33<>'24' then begin
                FaxClassStartTimer(Arg8);
              end else begin
                CompArea6View(FieldPtr118, 9806);
                FieldData42 := 32;
              end;
            end else if FaxClassFindText(Arg8) then begin
              RunFaxClass4(Arg8);
              FieldData42 := 10;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          15: begin
            if FaxClassFindTextCarrier(Arg8) then begin
              if not FlagIsSet(FieldWord73, 16) then begin            { Test the selected bits. }
                RunApCom(longint(FieldPtr118));
              end;
              RunFaxClass5(Arg8);
              FieldData42 := 16;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          16: begin
            if FaxClassFindText2(Arg8) then begin
              RunFaxClass9(Arg8, 132);
              FaxClassStartTimer(Arg8);
              with PView179(FieldPtr118)^ do begin
                SWFlowEnableOpt(longint(FieldPtr118), FieldWord68-FieldWord68 shr 2, FieldWord68 shr 2, 1);
              end;
            end else if FaxClassFindText(Arg8) then begin
              RunFaxClass3(Arg8, 'AT+FRM='+FieldText33);
              FieldData42 := 17;
              FieldValue165 := 0;
              if GetFaxData3(Arg8, FieldData39)=0 then begin
                CompArea6View(FieldPtr118, 19919);
                FieldValue160 := 1;
                RunFaxData2(Arg8, FieldData39, '', 5);
                FieldData42 := 31;
              end else if FaxClassWriteBlock4 then begin
                RunFaxData2(Arg8, FieldData39, FieldText31, 3);
                FieldValue174 := 2;
                FieldWord72 := 0;
              end else begin
                CompArea6View(FieldPtr118, PortStatus);
                FieldData42 := 32;
                goto Branch2;
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          17: begin
            if FaxClassFindText2(Arg8) then begin
              FieldData42 := 21;
              FieldWord74 := 40;
              FieldValue160 := 1;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          18: begin
            if pos('+FCON', FieldText32)>0 then begin                 { Locate the text in the string. }
              NewTimer(FieldValue161, FieldWord76);
              FieldWord74 := 23;
              FieldData42 := 19;
              FieldValue165 := 1;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          19: begin
            if pos('+FTSI', FieldText32)>0 then begin                 { Locate the text in the string. }
              NewTimerSecs(FieldValue161, FieldWord76);
              ApFaxUpdateApFax86(FieldText32);
              FieldData39 := ApFaxGetApFax33(FieldText32);
              if GetFaxData3(Arg8, FieldData39)=0 then begin
                PutString(FieldPtr118, 'AT+FKS'#13);
                CompArea6View(FieldPtr118, 19919);
                FieldValue160 := 1;
                RunFaxData2(Arg8, FieldData39, '', 5);
                FieldData42 := 31;
              end else begin
                FieldWord74 := 41;
                FieldValue160 := 1;
                if FaxClassWriteBlock4 then begin
                  RunFaxData2(Arg8, FieldData39, FieldText31, 3);
                  FieldValue174 := 2;
                  FieldWord72 := 0;
                end else begin
                  CompArea6View(FieldPtr118, PortStatus);
                  FieldData42 := 32;
                  goto Branch2;
                end;
              end;
            end else if pos('+FDCS', FieldText32)>0 then begin
              NewTimerSecs(FieldValue161, FieldWord76);
              ApFaxUpdateApFax86(FieldText32);
              DispatchFaxClass2(Arg8, FieldText32);
              FieldWord74 := 40;
              FieldValue160 := 1;
            end else if FaxClassFindText(Arg8) then begin
              RunFaxClass2(Arg8, 'AT+FDR');
              FieldValue165 := 0;
              FieldValue160 := 1;
              FieldData42 := 20;
              NewTimerSecs(FieldValue161, FieldWord76);
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          20: begin
            if pos('+FDCS', FieldText32)>0 then begin                 { Locate the text in the string. }
              NewTimer(FieldValue161, FieldWord76);
              ApFaxUpdateApFax86(FieldText32);
              DispatchFaxClass2(Arg8, FieldText32);
              FieldWord74 := 40;
              FieldValue160 := 1;
            end else if FaxClassFindText2(Arg8) then begin
              with PView180(FieldPtr118)^ do begin
                SWFlowEnableOpt(longint(FieldPtr118), FieldWord69-FieldWord69 shr 2, FieldWord69 shr 2, 1);
              end;
              FieldData42 := 21;
              FieldValue165 := 1;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          21: begin
            FieldValue165 := 0;
            inc(FieldWord72);
            case FieldValue174 of
              2: begin
                fillchar(FieldValue167, 16, 0);                       { Initialise the work area. }
                if FieldValue168<>0 then begin
                  FieldWord79 := FieldWord79 or 1;
                end;
                if FieldValue169<>0 then begin
                  FieldWord79 := FieldWord79 or 2;
                end;
                blockwrite(FieldData41, FieldValue167, 16);
                ApMiscUpdateApMisc(ioresult);
                if PortStatus<>0 then begin
                  CompArea6View(FieldPtr118, PortStatus);
                  FieldData42 := 32;
                  goto Branch2;
                end;
              end;
              3: begin
                close(FieldData41);                                   { Release the file handle. }
                if ioresult=0 then begin
                end;
                if FaxClassWriteBlock4 then begin
                  RunFaxData2(Arg8, FieldData39, FieldText31, 3);
                  fillchar(FieldValue167, 16, 0);
                  if FieldValue168<>0 then begin
                    FieldWord79 := FieldWord79 or 1;
                  end;
                  if FieldValue169<>0 then begin
                    FieldWord79 := FieldWord79 or 2;
                  end;
                  blockwrite(FieldData41, FieldValue167, 16);         { Write the buffered data. }
                  ApMiscUpdateApMisc(ioresult);
                  if PortStatus<>0 then begin
                    CompArea6View(FieldPtr118, PortStatus);
                    FieldData42 := 32;
                    goto Branch2;
                  end;
                end else begin
                  CompArea6View(FieldPtr118, PortStatus);
                  FieldData42 := 32;
                  goto Branch2;
                end;
              end;
            end;
            FieldWord77 := 0;
            FieldValue173 := 255;
            NewTimer(FieldValue161, FieldWord76);                     { Start the timeout. }
            FieldCount60 := 0;
            if FieldValue155=3 then begin
              FaxCArea30View(FieldPtr118, 18);
            end;
            FieldData42 := 22;
            FieldWord74 := 24;
            FieldValue160 := 1;
          end;
          22: begin
            if RunFaxClass11(Arg8) then begin
              if PortStatus=0 then begin
                FieldValue173 := 255;
                FieldWord74 := 24;
                FieldValue160 := 1;
                FaxClassStartTimer(Arg8);
                if not FlagIsSet(FieldWord73, 16) then begin          { Test the selected bits. }
                  RunApCom(longint(FieldPtr118));
                end;
                if FieldValue155=2 then begin
                  FieldData42 := 23;
                end else begin
                  FieldValue165 := 1;
                  FieldData42 := 29;
                end;
              end else begin
                FieldData42 := 32;
                FieldValue160 := 1;
              end;
            end;
          end;
          23: begin
            if FaxClassFindTextCarrier(Arg8) then begin
              RunFaxClass4(Arg8);
              FieldData42 := 24;
              FieldValue165 := 1;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          24: begin
            if FaxClassFindText2(Arg8) then begin
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindText(Arg8) then begin
              if FieldValue166<>0 then begin
                FieldValue166 := 0;
                FieldFlag12 := FieldValue170 and 254=78;
                FieldData42 := 25;
                FieldWord74 := 25;
                FieldValue164 := 1;
                FieldValue160 := 1;
              end else begin
                RunFaxClass4(Arg8);
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          25: begin
            Num := FaxClassWriteBlock5;
            if Num<>0 then begin
              FieldData42 := 32;
              goto Branch2;
            end;
            RunFaxClass5(Arg8);
            FieldData42 := 26;
            FieldWord74 := 26;
            FieldValue164 := 1;
            FieldValue160 := 1;
          end;
          26: begin
            if FaxClassFindText2(Arg8) then begin
              RunFaxClass9(Arg8, 140);
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindText(Arg8) then begin
              FieldValue165 := 0;
              if FieldFlag12 then begin
                RunFaxClass3(Arg8, 'AT+FRM='+FieldText33);
                FieldValue174 := 2;
                FieldData42 := 21;
              end else begin
                ApTimerUpdateApTimer2(FaxCArea8);
                RunFaxClass4(Arg8);
                FieldData42 := 27;
                close(FieldData41);                                   { Release the file handle. }
                if ioresult=0 then begin
                end;
                RunFaxData2(Arg8, FieldData39, FieldText31, 4);
                FieldValue159 := 0;
                FieldWord74 := 27;
                FieldValue160 := 1;
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          27: begin
            if FaxClassFindText2(Arg8) then begin
              FaxClassStartTimer(Arg8);
            end else if FaxClassFindText(Arg8) then begin
              if FieldValue166<>0 then begin
                RunFaxClass2(Arg8, 'ATH0');
                FieldData42 := 28;
              end else begin
                RunFaxClass4(Arg8);
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          28: begin
            if FaxClassFindText(Arg8) then begin
              FieldWord74 := 28;
              FieldValue160 := 1;
              FieldData42 := 31;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          29: begin
            if pos('+FPTS', FieldText32)>0 then begin                 { Locate the text in the string. }
              FieldWord74 := 25;
              FieldValue160 := 1;
              ApFaxUpdateApFax86(FieldText32);
              if FieldValue171 in [49, 51, 53] then begin
                FieldValue164 := 1;
                ApMiscUpdateApMisc(FaxClassWriteBlock5);
                if PortStatus<>0 then begin
                  CompArea6View(FieldPtr118, PortStatus);
                  FieldData42 := 32;
                  goto Branch2;
                end;
              end else begin
                FieldValue164 := 0;
                if FaxClassReadBlock(Arg8, FieldWord72)<>0 then begin
                  FieldData42 := 32;
                end else begin
                  truncate(FieldData41);
                  ApMiscUpdateApMisc(ioresult);
                  if PortStatus<>0 then begin
                    CompArea6View(FieldPtr118, PortStatus);
                    FieldData42 := 32;
                    goto Branch2;
                  end;
                end;
              end;
            end else if pos('+FET', FieldText32)>0 then begin
              FieldWord74 := 26;
              FieldValue160 := 1;
              ApFaxUpdateApFax86(FieldText32);
              case FieldValue171 of
                48: begin
                  FieldValue174 := 2;
                end;
                49: begin
                  FieldValue174 := 3;
                end;
                50: begin
                  FieldValue174 := 4;
                end;
                51: begin
                  FieldValue174 := 1;
                end;
              else
                FieldValue174 := 0;
              end;
            end else if FaxClassFindText(Arg8) then begin
              FieldValue165 := 0;
              RunFaxClass2(Arg8, 'AT+FDR');
              if FieldValue174=4 then begin
                close(FieldData41);                                   { Release the file handle. }
                if ioresult=0 then begin
                end;
                RunFaxData2(Arg8, FieldData39, FieldText31, 4);
                FieldValue159 := 0;
                FieldData42 := 30;
                FieldWord74 := 27;
                FieldValue160 := 1;
              end else begin
                FieldData42 := 20;
              end;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          30: begin
            if FaxClassFindText3(Arg8) then begin
              FieldWord80 := FaxClassCopyText(Arg8);
              FieldWord74 := 28;
              FieldValue160 := 1;
              FieldValue162 := 0;
            end else if pos('+FET', FieldText32)>0 then begin
              FieldWord74 := 27;
              FieldValue160 := 1;
              FieldValue162 := 0;
            end else if FaxClassFindText(Arg8) then begin
              FieldData42 := 31;
            end else begin
              FaxClassStartTimer(Arg8);
            end;
          end;
          32: begin
            FieldValue165 := 0;
            FieldWord70 := PortStatus;
            if FieldValue159<>0 then begin
              if FaxClassWriteBlock5<>0 then begin
              end;
              close(FieldData41);                                     { Release the file handle. }
              if ioresult<>0 then begin
              end;
              RunFaxData2(Arg8, FieldData39, FieldText31, 6);
            end;
            ApTimerUpdateApTimer2(FaxCArea6);
            PutString(FieldPtr118, '+++');
            ApTimerUpdateApTimer2(FaxCArea6);
            RunFaxClass2(Arg8, 'ATH');
            ApTimerUpdateApTimer2(FaxCArea6);
            FlushInBuffer(longint(FieldPtr118));
            if GetApCom3(longint(FieldPtr118)) then begin
              RunFaxClass6(Arg8);
            end;
            ApMiscUpdateApMisc(FieldWord70);
            if FieldValue172<>0 then begin
              RunFaxData(Arg8, 0, 1);
              FieldValue172 := 0;
            end;
            { Test the selected bits. }
            if FlagIsSet(FieldWord73, 4) or (PortStatus=2926) then begin
              FieldData42 := 33;
              PFields12(FieldPtr118)^.f := 0;
            end else begin
              FieldData42 := 1;
            end;
          end;
          31: begin
            SetFaxClass3(Arg8, 0);
            RunFaxData(Arg8, 0, 1);
            FieldValue172 := 0;
            if FieldValue175<>0 then begin
              FieldData42 := 33;
              ApMiscUpdateApMisc(0);
              PFields12(FieldPtr118)^.f := 0;
            end else begin
              FieldData42 := 1;
            end;
          end;
        end;
Branch2:
        RunFaxClass12 := 2;
        case FieldData42 of
          2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 22, 29, 23, 24, 25, 26, 27, 28, 30: begin
            if FieldValue165<>0 then begin
              RunFaxClass12 := 2;
            end else begin
              RunFaxClass12 := 1;
            end;
          end;
          1, 7, 21, 31, 32: begin
            if FieldValue165<>0 then begin
              RunFaxClass12 := 2;
            end else begin
              RunFaxClass12 := 0;
            end;
          end;
          33: begin
            RunFaxClass12 := 3;
          end;
        end;
        FieldWord70 := PortStatus;
      end;
    end;
  end;
end;


{ Update FieldValue179, FieldWord81, FieldValue177 and call ApMiscUpdateApMisc. }
procedure FaxClassSetStatus12(Arg8: pointer);

begin
  with PView186(Arg8)^ do begin
    with PView185(FieldPtr122)^ do begin
      with PView184(FieldPtr123)^ do begin
        FieldValue179 := FieldValue180;
        ApMiscUpdateApMisc(0);
        FieldWord81 := 0;
        PFields12(FieldPtr121)^.f := 1;
        if (FieldValue176=1) and (GetFaxClass(Arg8, 1)=0) then begin
          ApMiscUpdateApMisc(9940);
        end else begin
          if FieldValue177=0 then begin
            if (FieldValue178<>0) and not FaxClassSetStatus4(Arg8, FieldText35) then begin
              exit;
            end;
            if not FaxClassSetStatus4(Arg8, FaxOptions) then begin
              exit;
            end;
            FieldValue177 := 1;
          end;
          if FieldValue180<>19 then begin
            if FieldValue176=2 then begin
              if not FaxClassSetStatus4(Arg8, 'AT+FCLASS=1') then begin
                exit;
              end;
              SetFaxClass3(Arg8, 1);
            end else begin
              if not FaxClassSetStatus4(Arg8, 'AT+FCLASS=2') then begin
                exit;
              end;
              SetFaxClass3(Arg8, 1);
              if not FaxClassSetStatus4(Arg8, 'AT+FCR=1') then begin
                exit;
              end;
              if not FaxClassSetStatus4(Arg8, 'AT+FLID="'+FieldText34+'"') then begin
                exit;
              end;
              if not FaxClassSetStatus4(Arg8, 'AT+FAA='+FieldCh7) then begin
                exit;
              end;
            end;
          end;
          if FieldValue176=2 then begin
            FaxClassSetStatus5(Arg8, 0);
            inc(FieldWord82);
            repeat
              dec(FieldWord82);
            until FaxRateTailView[FieldWord82]<=FieldWord83;
          end;
        end;
      end;
    end;
  end;
end;

end.
