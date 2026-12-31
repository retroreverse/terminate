{ Temporary queue. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxQueue;
interface
uses Imports;
function GetFaxQueue(var Arg2): byte;
procedure FaxQueueClearBuffer(var Arg3; Arg2: byte);
procedure FaxQueueCallDos(var Arg2);
function GetFaxQueue2: boolean;
procedure FaxQueueSetStatus(var Arg; Arg2: TStr20);
procedure FreeFaxQueue(var Arg2);
procedure FaxQueueSetStatus2(Arg6: pointer; Arg: TStr79; var Arg2);
procedure FaxQueueSetStatus3(Arg5: pointer; Arg6: byte; Arg7: byte; Arg: word; var Arg2);
procedure FaxQueueSetStatus4(Arg7: pointer; Arg: byte; var Arg2);
procedure FaxQueueSetStatus5(Arg7: pointer; Arg: word; Arg3: word; Arg2: byte);
procedure FaxQueueSetStatus6(Arg7: pointer; var Arg3; Arg2: word);
procedure FaxQueueSetStatus7(Arg: pointer; var Arg2);
procedure FaxQueueSetStatus8(Arg6: pointer; Arg7: word; Arg: word; Arg2: TStr79);
procedure RunFaxQueue(Arg8: pointer; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg13: string; Arg14: TStr79;
  Arg6:
    string; Arg: TStr79; var Arg2);
procedure SetFaxQueue(Arg: pointer; Arg2: pointer);
procedure FaxQueueCheckStatus(Arg15: pointer; var Arg9; var Arg11; var Arg16; var Arg4; var Arg5; var Arg7; var Arg3;
  Arg2: word);
function FaxQueueSetStatus9(Arg2: pointer): boolean;
procedure SetFaxQueue2(Arg13: pointer; var Arg14; var Arg6; var Arg; var Arg2);
function FaxQueueSetStatus10(Arg2: pointer): byte;
procedure FaxQueueSetStatus11(Arg2: pointer);
procedure PollFaxQueue(Arg2: longint);
function FaxQueueSetStatus12(Arg2: pointer): byte;
implementation

{ Return Temp. }
function GetFaxQueue(var Arg2): byte;
var
  Temp: byte;  { temp }

begin
  Temp := 0;
  while (Temp<255) and (TByteArray2(Arg2)[Temp+1]<>0) do begin
    inc(Temp);
  end;
  GetFaxQueue := Temp;
end;


{ Call fillchar. }
procedure FaxQueueClearBuffer(var Arg3; Arg2: byte);

begin
  fillchar(byte(Arg3), 20, 0);                                        { Initialise the work area. }
  byte(Arg3) := Arg2;
end;


{ Update FaxQArea2, FaxQArea3 and call TFields. }
procedure FaxQueueCallDos(var Arg2);

begin
  TFields(Arg2).f := 203;
  FaxQArea2 := byte(Arg2);
  Intr(47, byte(Arg2));                                               { Call the Multiplex interrupt. }
  FaxQArea3 := word(Arg2);
end;


{ Return Value=255. }
function GetFaxQueue2: boolean;
var
  Temp2: TStr20;  { temp2 }
  Value: byte absolute Temp2;

begin
  FaxQueueClearBuffer(Value, 0);
  FaxQueueCallDos(Value);
  GetFaxQueue2 := Value=255;
end;


{ Update FieldWord, FieldValue, FieldWord2 and call ApMiscUpdateApMisc. }
procedure FaxQueueSetStatus(var Arg; Arg2: TStr20);

begin
  if not GetFaxQueue2 then begin
    ApMiscUpdateApMisc(9804);
  end else if not GetSmalHel3(pointer(Arg), 2433) then begin
    ApMiscUpdateApMisc(8);
  end else begin
    with PView2(pointer(Arg))^ do begin
      FaxDataSetStatus(FieldPtr, Arg2);
      if PortStatus<>0 then begin
        UpdateSmalHel3(pointer(Arg), 2433);
      end else begin
        with PView(FieldPtr)^ do begin
          FieldWord := DgroArea76;
          FieldValue := 5;
        end;
        FieldWord2 := 1;
        FieldValue2 := 0;
        FieldCount := 0;
      end;
    end;
  end;
end;


{ Call FreeFaxData and UpdateSmalHel3. }
procedure FreeFaxQueue(var Arg2);
var
  Num: TByteArray4;

begin
  FreeFaxData(PByte(pointer(Arg2))^);
  UpdateSmalHel3(pointer(Arg2), 2433);
end;


{ Copy data from ArgView.f to Temp3. }
procedure FaxQueueSetStatus2(Arg6: pointer; Arg: TStr79; var Arg2);
var
  Temp3: TByteArray82;  { argument to move }
  ArgView: TFields absolute Arg;
  ArgView2: byte absolute Arg;

begin
  with PView5(Arg6)^ do begin
    with PView4(FieldPtr2)^ do begin
      FaxQueueClearBuffer(FieldValue4, 1);
      move(ArgView.f, Temp3, ArgView2);                               { Copy the data to the destination. }
      Temp3[ArgView2] := 0;
      with PView3(@FieldValue4)^ do begin
        FieldWord3 := sseg;
        FieldWord4 := ofs(Temp3);
        FaxQueueCallDos(FieldValue4);
        if integer(FieldWord5)>0 then begin
          ApMiscUpdateApMisc(0);
          word(Arg2) := FieldWord5;
        end else begin
          word(Arg2) := 0;
          ApMiscUpdateApMisc(-longint(FieldWord5));
        end;
      end;
    end;
  end;
end;


{ Update FieldWord6, FieldValue5, FieldValue6 and call FaxQueueClearBuffer. }
procedure FaxQueueSetStatus3(Arg5: pointer; Arg6: byte; Arg7: byte; Arg: word; var Arg2);

begin
  with PView8(Arg5)^ do begin
    with PView7(FieldPtr3)^ do begin
      with PView6(@FieldValue7)^ do begin
        FaxQueueClearBuffer(FieldValue7, 5);
        FieldWord6 := Arg;
        FieldValue5 := Arg7;
        FieldValue6 := Arg6;
        FaxQueueCallDos(FieldValue7);
        if FieldWord7=0 then begin
          ApMiscUpdateApMisc(0);
          word(Arg2) := FieldWord8;
        end else begin
          ApMiscUpdateApMisc(-longint(FieldWord7));
          word(Arg2) := 0;
        end;
      end;
    end;
  end;
end;


{ Call FaxQueueClearBuffer and FaxQueueCallDos. }
procedure FaxQueueSetStatus4(Arg7: pointer; Arg: byte; var Arg2);

begin
  with PView11(Arg7)^ do begin
    with PView10(FieldPtr4)^ do begin
      with PView9(@FieldValue9)^ do begin
        FaxQueueClearBuffer(FieldValue9, 6);
        FieldValue8 := Arg;
        FaxQueueCallDos(FieldValue9);
        if FieldWord9=0 then begin
          ApMiscUpdateApMisc(0);
          word(Arg2) := FieldWord10;
        end else begin
          ApMiscUpdateApMisc(-longint(FieldWord9));
          word(Arg2) := 0;
        end;
      end;
    end;
  end;
end;


{ Update FieldWord11, FieldWord12, FieldValue10 and call FaxQueueClearBuffer. }
procedure FaxQueueSetStatus5(Arg7: pointer; Arg: word; Arg3: word; Arg2: byte);

begin
  with PView14(Arg7)^ do begin
    with PView13(FieldPtr5)^ do begin
      with PView12(@FieldValue11)^ do begin
        FaxQueueClearBuffer(FieldValue11, 8);
        FieldWord11 := Arg;
        FieldWord12 := Arg3;
        FieldValue10 := Arg2;
        FaxQueueCallDos(FieldValue11);
        if FieldWord13=0 then begin
          ApMiscUpdateApMisc(0);
        end else begin
          ApMiscUpdateApMisc(-longint(FieldWord13));
        end;
      end;
    end;
  end;
end;


{ Update FieldValue12, FieldValue13 and call FaxQueueClearBuffer. }
procedure FaxQueueSetStatus6(Arg7: pointer; var Arg3; Arg2: word);
var
  ArgView3: byte absolute Arg2;

begin
  with PView17(Arg7)^ do begin
    with PView16(FieldPtr6)^ do begin
      with PView15(@FieldValue14)^ do begin
        FaxQueueClearBuffer(FieldValue14, 15);
        FieldValue12 := ArgView3;
        FieldValue13 := byte(Arg3);
        FaxQueueCallDos(FieldValue14);
        if integer(FieldWord14)>=0 then begin
          ApMiscUpdateApMisc(0);
          word(Arg3) := FieldWord14;
        end else begin
          word(Arg3) := 0;
          ApMiscUpdateApMisc(-longint(FieldWord14));
        end;
      end;
    end;
  end;
end;


{ Update FieldWord15, FieldWord16 and call FaxQueueClearBuffer. }
procedure FaxQueueSetStatus7(Arg: pointer; var Arg2);

begin
  with PView20(Arg)^ do begin
    with PView19(FieldPtr7)^ do begin
      with PView18(@FieldValue15)^ do begin
        FaxQueueClearBuffer(FieldValue15, 16);
        FieldWord15 := seg(byte(Arg2));
        FieldWord16 := ofs(byte(Arg2));
        FaxQueueCallDos(FieldValue15);
        if FieldWord17=0 then begin
          ApMiscUpdateApMisc(0);
        end else begin
          ApMiscUpdateApMisc(-longint(FieldWord17));
        end;
      end;
    end;
  end;
end;


{ Copy data from ArgView3.f to Temp3. }
procedure FaxQueueSetStatus8(Arg6: pointer; Arg7: word; Arg: word; Arg2: TStr79);
var
  Temp3: TByteArray82;  { argument to move }
  ArgView3: TFields absolute Arg2;
  ArgView4: byte absolute Arg2;

begin
  with PView23(Arg6)^ do begin
    with PView22(FieldPtr8)^ do begin
      with PView21(@FieldValue16)^ do begin
        move(ArgView3.f, Temp3, ArgView4);                            { Copy the data to the destination. }
        Temp3[ArgView4] := 0;
        FaxQueueClearBuffer(FieldValue16, 20);
        FieldWord18 := Arg7;
        FieldWord19 := Arg;
        FieldWord20 := sseg;
        FieldWord21 := ofs(Temp3);
        FaxQueueCallDos(FieldValue16);
        if FieldWord22=0 then begin
          ApMiscUpdateApMisc(0);
        end else begin
          ApMiscUpdateApMisc(-longint(FieldWord22));
        end;
      end;
    end;
  end;
end;


{ Write a block to Temp13. }
procedure RunFaxQueue(Arg8: pointer; Arg9: word; Arg10: word; Arg11: word; Arg12: word; Arg13: string; Arg14: TStr79;
  Arg6:
    string; Arg: TStr79; var Arg2);
var
  Temp4: TByteArray2;  { temp4 }
  Num2: word;
  Num3: word;
  Num4: word;
  Value2: byte;
  Temp5: TByteArray1;  { temp5 }
  Addr: pointer;  { addr }
  Addr2: pointer;  { addr2 }
  Temp6: TByteArray116;  { temp6 }
  Value3: byte;
  Temp7: TByteArray11;  { temp7 }
  Temp8: TByteArray128;  { temp8 }
  Temp9: string;  { temp9 }
  Temp10: TStr79;  { temp10 }
  Value4: byte absolute Temp9;
  Temp11: TFields absolute Temp9;
  Value5: byte absolute Temp7;
  ArgView5: byte absolute Arg9;
  ArgView6: byte absolute Arg10;
  ArgView7: TFields absolute Arg13;
  ArgView8: byte absolute Arg13;
  ArgView9: TFields absolute Arg14;
  ArgView10: byte absolute Arg14;
  ArgView11: TFields absolute Arg6;
  ArgView12: byte absolute Arg6;
  ArgView13: byte absolute Arg;
  Temp12: TFields absolute Temp7;
  Temp13: TFields2 absolute Temp8;
  Temp14: TFields3 absolute Temp7;
  Temp15: TFields4 absolute Temp6;
  Temp16: TFields5 absolute Temp6;
  Num5: word absolute Addr2;

  { Associate a path with Temp19. }
  function FaxQueueAssignFile(var Arg17): boolean;
  var
    Temp17: TByteArray257;  { temp17 }
    Num6: word;
    Flag: boolean;  { eof result }
    Temp18: TByteArray5;  { temp18 }
    Temp19: text absolute Temp17;  { file used by FaxQueueAssignFile }

  begin
    with PView24(PPointer(Arg8)^)^ do begin
      FaxQueueAssignFile := false;
      FieldCh := FaxArea12;
      FaxArea12 := ApMiscGetApMisc3;
      assign(Temp19, Arg);                                            { Associate the file with its DOS name. }
      reset(Temp19);
      FaxArea12 := FieldCh;
      ApMiscUpdateApMisc(ioresult);
      if PortStatus=0 then begin
        fillchar(byte(Arg17), 2048, 0);
        Num6 := 0;
        Flag := false;
        repeat
          readln(Temp19, Temp9);
          Flag := eof(Temp19);                                        { Check for the end of the file. }
          Temp9 := FaxDataCopyText(Arg8, Temp9);
          if Value4+Num6<2048 then begin
            move(Temp11.f, TByteArray2(Arg17)[Num6], Value4);
            inc(Num6, Value4);
            move(LineEnd, TByteArray2(Arg17)[Num6], 2);
            inc(Num6, 2);
          end else begin
            Flag := true;
          end;
        until Flag;
        close(Temp19);                                                { Release the file handle. }
        if ioresult<>0 then begin
        end;
        Num2 := Num6;
        FaxQueueAssignFile := true;
      end;
    end;
  end;


  { Read a block from Temp24. }
  function FaxQueueReadBlock: word;
  var
    Num7: word;
    Num8: word;
    Num9: word;
    Num10: word;
    Num11: word;
    Temp20: TByteArray128;  { temp20 }
    Temp21: TByteArray256;  { temp21 }
    Temp22: TByteArray4100;  { argument to blockread }
    Letter: char;  { letter }
    Temp23: text absolute Temp21;  { file used by FaxQueueReadBlock }
    Temp24: TFields2 absolute Temp20;  { file used by FaxQueueReadBlock }
    Temp25: TItems absolute Temp22;

  begin
    FaxQueueReadBlock := 0;
    case Value5 of
      0: begin
        Letter := FaxArea12;
        FaxArea12 := ApMiscGetApMisc3;
        assign(Temp23, Arg14);                                        { Associate the file with its DOS name. }
        reset(Temp23);
        FaxArea12 := Letter;
        ApMiscUpdateApMisc(ioresult);
        Num7 := 0;
        Num8 := 0;
        while (PortStatus=0) and not eof(Temp23) do begin
          readln(Temp23, Temp9);
          ApMiscUpdateApMisc(ioresult);
          inc(Num7);
          if (pos(#12, Temp9)<>0) or (Num7>DgroArea66) then begin     { Locate the text in the string. }
            inc(Num8);
            Num7 := 0;
          end;
        end;
        close(Temp23);
        if ioresult<>0 then begin
        end;
        if Num7<>0 then begin
          inc(Num8);
        end;
        FaxQueueReadBlock := Num8;
      end;
      1: begin
        FaxQueueReadBlock := 1;
      end;
      2: begin
        Letter := FaxArea12;
        FaxArea12 := ApMiscGetApMisc3;
        assign(Temp24, Arg14);                                        { Associate the file with its DOS name. }
        reset(Temp24, 1);
        FaxArea12 := Letter;
        blockread(Temp24, Temp22, 4100, Num10);
        close(Temp24);
        ApMiscUpdateApMisc(ioresult);
        if PortStatus<>0 then begin
          exit;
        end;
        if Num10<1028 then begin
          Num9 := (Num10-4) div 4;
        end else begin
          Num9 := 1024;
        end;
        Num11 := 1;
        while (Num11<=Num9) and (Temp25[Num11]<>nil) do begin
          inc(Num11);
        end;
        FaxQueueReadBlock := Num11-1;
      end;
    else
      FaxQueueReadBlock := 1;
    end;
  end;


begin
  with PView30(Arg8)^ do begin
    with PView29(FieldPtr9)^ do begin
      if not FlagIsSet(FieldWord33, 8) then begin                     { Test the selected bits. }
        fillchar(FieldValue32, 2302, 0);
        with PView25(@FieldValue32)^ do begin
          FieldValue17 := ArgView5;
          FieldValue18 := ArgView6;
          FieldWord23 := Arg11;
          FieldWord24 := Arg12;
          move(ArgView7.f, FieldWord25, ArgView8);
          move(ArgView9.f, FieldValue19, ArgView10);
          move(ArgView11.f, FieldValue20, ArgView12);
          FieldValue21 := 0;
          if ArgView13<>0 then begin
            if not FaxQueueAssignFile(FieldValue22) then begin
              exit;
            end;
            FieldValue21 := 1;
          end;
        end;
        with PView26(@FieldValue33)^ do begin
          FaxQueueClearBuffer(FieldValue33, 21);
          FieldWord26 := seg(FieldPtr9);
          FieldWord27 := ofs(FieldValue32);
          FaxQueueCallDos(FieldValue33);
          if FieldWord28>0 then begin
            ApMiscUpdateApMisc(0);
            word(Arg2) := FieldWord28;
          end else begin
            ApMiscUpdateApMisc(-longint(FieldWord28));
            word(Arg2) := 0;
          end;
        end;
      end else begin
        Num3 := 2559;
        if not GetSmalHel3(Addr, Num3) then begin
          word(Arg2) := 0;
          ApMiscUpdateApMisc(8);
        end else begin
          fillchar(PByte(Addr)^, Num3, 0);                            { Initialise the work area. }
          with PView27(Addr)^ do begin
            FieldValue23 := 0;
            FieldValue24 := ArgView5;
            FieldWord29 := Arg11;
            FieldWord30 := Arg12;
            if ArgView10=0 then begin
              FieldWord31 := 0;
            end else begin
              FieldWord31 := 1;
            end;
            move(ArgView11.f, FieldValue25, ArgView12);               { Copy the data to the destination. }
            move(ArgView7.f, FieldValue26, ArgView8);
            move(FieldValue30, FieldValue27, FieldValue31);
            move(FieldValue34, FieldValue28, FieldValue35);
          end;
          fillchar(Value5, 128, 0);
          Temp12.f := ArgView6;
          Value2 := pos('.', Arg14);
          if Value2=0 then begin
            Value5 := 0;
          end else begin
            Temp9 := copy(Arg14, Value2+1, 3);                        { Extract the required part of the string. }
            Temp9 := UpdateApmiApmo4(Temp9);
            if Temp9='PCX' then begin
              Value5 := 1;
            end else if Temp9='DCX' then begin
              Value5 := 2;
            end else begin
              Value5 := 0;
            end;
          end;
          FieldCh2 := FaxArea12;
          FaxArea12 := ApMiscGetApMisc3;
          assign(Temp13, Arg14);                                      { Associate the file with its DOS name. }
          reset(Temp13, 1);
          FaxArea12 := FieldCh2;
          Temp14.f := filesize(Temp13);
          close(Temp13);
          if ioresult<>0 then begin
          end;
          Temp15.f := FaxQueueReadBlock;
          if PortStatus=0 then begin
            move(ArgView9.f, Temp16.f, ArgView10);
            Addr2 := Addr;
            inc(Num5, 383);
            with PView28(Addr)^ do begin
              if ArgView13<>0 then begin
                if not FaxQueueAssignFile(PByte(Addr2)^) then begin
                  UpdateSmalHel3(Addr, Num3);
                  exit;
                end;
                FieldValue29 := 1;
                FieldWord32 := Num2+383;
              end else begin
                Num2 := 0;
                FieldValue29 := 0;
                FieldWord32 := 383;
              end;
            end;
            { Copy the data to the destination. }
            move(Value5, PByteArray2(Addr)^[PFields6(Addr)^.f], 128);
            getdir(0, Temp10);
            Temp9 := ApmiApmoGetApmiApmo9(Temp10)+'TEMP.QUE';
            assign(Temp13, Temp9);
            rewrite(Temp13, 1);
            blockwrite(Temp13, PByte(Addr)^, Num2+511, Num4);
            close(Temp13);
            ApMiscUpdateApMisc(ioresult);
            if Num2+511<>Num4 then begin
              ApMiscUpdateApMisc(101);
            end;
            UpdateSmalHel3(Addr, Num3);
            FaxQueueSetStatus2(Arg8, Temp9, word(Arg2));
          end;
        end;
      end;
    end;
  end;
end;


{ Update FieldCount2. }
procedure SetFaxQueue(Arg: pointer; Arg2: pointer);
var
  ArgView3: longint absolute Arg2;

begin
  with PView32(Arg)^ do begin
    with PView31(FieldPtr10)^ do begin
    end;
    FieldCount2 := ArgView3;
  end;
end;


{ Call FaxQueueSetStatus7 and move. }
procedure FaxQueueCheckStatus(Arg15: pointer; var Arg9; var Arg11; var Arg16; var Arg4; var Arg5; var Arg7; var Arg3;
  Arg2: word);
var
  Temp26: TByteArray114;  { argument to GetFaxQueue }
  Num12: word;
  Temp27: TByteArray6;  { temp27 }
  Total: longint;  { total }
  Temp28: TByteArray168;  { argument to GetFaxQueue }
  Temp29: TByteArray84;  { temp29 }
  Value6: byte;
  Temp30: TByteArray129;  { temp30 }
  Num13: word;
  Temp31: TByteArray1;  { temp31 }
  Value7: byte;
  Value8: byte;
  Temp32: TByteArray5;  { temp32 }
  Temp33: TFields7 absolute Temp30;

begin
  with PView33(PPointer(Arg15)^)^ do begin
  end;
  FaxQueueSetStatus7(Arg15, Value7);
  if PortStatus=0 then begin
    byte(Arg9) := Value7;
    word(Arg11) := Num13;
    word(Arg16) := Temp33.f;
    Value8 := GetFaxQueue(Temp28);
    move(Temp28, TFields(Arg3).f, Value8);                            { Copy the data to the destination. }
    byte(Arg3) := Value8;
    longint(Arg5) := Total;
    word(Arg4) := Num12;
    Value8 := GetFaxQueue(Temp26);
    move(Temp26, TFields(Arg7).f, Value8);
    byte(Arg7) := Value8;
  end;
end;


{ Call ApMiscUpdateApMisc and compute the return value. }
function FaxQueueSetStatus9(Arg2: pointer): boolean;

begin
  with PView35(Arg2)^ do begin
    with PView34(FieldPtr11)^ do begin
    end;
    if FieldPtr12<>nil then begin
      if FieldData<>0 then begin
        ApMiscUpdateApMisc(2926);
        FaxQueueSetStatus9 := true;
      end else begin
        FaxQueueSetStatus9 := false;
      end;
    end else begin
      FaxQueueSetStatus9 := false;
    end;
  end;
end;


{ Call FaxQueueCheckStatus. }
procedure SetFaxQueue2(Arg13: pointer; var Arg14; var Arg6; var Arg; var Arg2);
var
  Temp34: TByteArray6;  { argument to FaxQueueCheckStatus }
  Temp35: TByteArray80;  { temp35 }
  Temp36: TFields5 absolute Temp34;

begin
  with PView37(Arg13)^ do begin
    with PView36(FieldPtr13)^ do begin
      if not FlagIsSet(FieldWord34, 2) then begin                     { Test the selected bits. }
        FaxQueueCheckStatus(Arg13, Temp36.f, Temp34, word(Arg6), word(Arg14), longint(Arg), Temp35, FieldValue36, 20);
      end else begin
        word(Arg14) := FieldWord35;
        word(Arg6) := FieldWord36;
        longint(Arg) := FieldCount3;
        longint(Arg2) := 0;
      end;
    end;
  end;
end;


{ Dispatch on Num14 and call FaxQueueCheckStatus, ApMiscUpdateApMisc. }
function FaxQueueSetStatus10(Arg2: pointer): byte;
var
  Temp34: TByteArray5;  { temp34 }
  Num14: word;
  Num15: word;
  Num16: word;
  Total2: longint;  { argument to FaxQueueCheckStatus }
  Temp37: TByteArray80;  { argument to FaxQueueCheckStatus }
  Temp36: TFields absolute Temp34;
  Temp38: TFields8 absolute Temp34;

begin
  with PView39(Arg2)^ do begin
    with PView38(FieldPtr14)^ do begin
      if (PortStatus<>2926) and FaxQueueSetStatus9(Arg2) then begin
        FieldValue42 := 4;
      end;
      { Test for timeout. }
      if (FieldValue42<>1) and TimerExpired(FieldData2) then begin
        FaxQueueCheckStatus(Arg2, Temp36.f, Num14, Num15, Num16, Total2, Temp37, FieldValue37, 20);
        FieldWord39 := Num16;
        FieldWord40 := Num15;
        FieldCount4 := Total2;
        if PortStatus=0 then begin
          case Num14 of
            0, 1: begin
              FieldWord37 := 20;
            end;
            2: begin
              FieldWord37 := 2;
            end;
            3: begin
              FieldWord37 := 4;
            end;
            5: begin
              ApMiscUpdateApMisc(2926);
            end;
          end;
          NewTimer(FieldValue43, FaxQArea);                           { Start the timeout. }
        end else if PortStatus=514 then begin
          FieldWord37 := 20;
        end else begin
          FieldValue42 := 4;
        end;
        RunFaxData(Arg2, 0, 0);
        NewTimer(FieldValue38, FieldWord41);
      end;
      case FieldValue42 of
        1: begin
          FieldWord37 := 20;
          RunFaxData(Arg2, 1, 0);
          NewTimer(FieldValue38, FieldWord41);                        { Start the timeout. }
          FieldValue42 := 2;
          FieldValue44 := 0;
        end;
        2: begin
          if GetFaxData(Arg2, FieldValue39, 40, FieldValue40, FieldValue41)<>0 then begin
            RunFaxData2(Arg2, FieldText, FieldText2, 0);
            RunFaxQueue(Arg2, FieldWord42, 0, 0, 0, FieldText3, FieldText2, FieldText, FieldText4, Temp38.f);
            if PortStatus=0 then begin
              RunFaxData2(Arg2, FieldText, FieldText2, 1);
            end else begin
              RunFaxData2(Arg2, FieldText, FieldText2, 2);
            end;
          end else begin
            if FlagIsSet(FieldWord38, 2) then begin                   { Test the selected bits. }
              FieldValue42 := 3;
            end else begin
              ApMiscUpdateApMisc(0);
              RunFaxData(Arg2, 0, 1);
              FieldValue42 := 5;
            end;
            NewTimer(FieldValue43, FaxQArea);
          end;
        end;
        3: begin
          if TimerExpired(FieldData3) then begin                      { Test for timeout. }
            ApMiscUpdateApMisc(0);
            RunFaxData(Arg2, 0, 1);
            FieldValue42 := 5;
          end;
        end;
        4: begin
          RunFaxData(Arg2, 0, 1);
          FieldValue42 := 5;
        end;
      end;
    end;
    if FieldValue42=5 then begin
      FaxQueueSetStatus10 := 3;
    end else begin
      FaxQueueSetStatus10 := 1;
    end;
  end;
end;


{ Update FieldWord43, FieldValue46 and call ApMiscUpdateApMisc. }
procedure FaxQueueSetStatus11(Arg2: pointer);

begin
  with PView41(Arg2)^ do begin
    with PView40(FieldPtr15)^ do begin
      ApMiscUpdateApMisc(0);
      FieldWord43 := 20;
      FieldValue46 := 1;
      NewTimer(FieldValue45, FieldWord44);                            { Start the timeout. }
    end;
  end;
end;


{ Call FaxQueueSetStatus11. }
procedure PollFaxQueue(Arg2: longint);
var
  Value9: byte;

begin
  FaxQueueSetStatus11(pointer(Arg2));
  repeat
    Value9 := FaxQueueSetStatus10(pointer(Arg2));
  until Value9=3;
end;


{ Dispatch on Num14 and call FaxQueueCheckStatus, RunFaxData. }
function FaxQueueSetStatus12(Arg2: pointer): byte;
var
  Temp: TByteArray1;  { temp }
  Num: word;
  Temp39: TByteArray1;  { argument to FaxQueueCheckStatus }
  Temp34: TByteArray1;  { temp34 }
  Num14: word;
  Num15: word;
  Num16: word;
  Total2: longint;  { argument to FaxQueueCheckStatus }
  Temp37: TByteArray80;  { argument to FaxQueueCheckStatus }
  Temp40: TByteArray256;  { temp40 }

begin
  with PView43(Arg2)^ do begin
    with PView42(FieldPtr16)^ do begin
      if (PortStatus<>2926) and FaxQueueSetStatus9(Arg2) then begin
        FieldValue49 := 4;
      end;
      { Test for timeout. }
      if (FieldValue49<>1) and TimerExpired(FieldData4) then begin
        FaxQueueCheckStatus(Arg2, Temp39, Num14, Num15, Num16, Total2, Temp37, FieldValue47, 20);
        FieldWord47 := Num16;
        FieldWord48 := Num15;
        FieldCount5 := Total2;
        if (PortStatus=0) and not FieldFlag then begin
          FieldFlag := Num14<>0;
          if FieldFlag then begin
            RunFaxData(Arg2, 1, 0);
          end;
        end else if (PortStatus<>0) and FieldFlag then begin
          NewTimer(FieldValue50, 0);                                  { Start the timeout. }
          FieldFlag := false;
          ApMiscUpdateApMisc(0);
          RunFaxData(Arg2, 0, 1);
        end;
        if PortStatus=0 then begin
          case Num14 of
            0: begin
              if FieldFlag then begin
                NewTimer(FieldValue50, 0);
                FieldFlag := false;
                ApMiscUpdateApMisc(0);
                RunFaxData(Arg2, 0, 1);
              end else begin
                FieldWord45 := 20;
              end;
            end;
            1: begin
              FieldWord45 := 20;
            end;
            4: begin
              FieldWord45 := 24;
            end;
            5: begin
              ApMiscUpdateApMisc(2926);
            end;
          end;
        end else if PortStatus=514 then begin
          FieldWord45 := 20;
          ApMiscUpdateApMisc(0);
        end else begin
          FieldValue49 := 4;
        end;
        if FieldFlag then begin
          RunFaxData(Arg2, 0, 0);
          NewTimer(FieldValue48, FieldWord49);                        { Start the timeout. }
        end;
      end;
      case FieldValue49 of
        1: begin
          FieldWord45 := 20;
          NewTimer(FieldValue48, FieldWord49);
          FieldValue49 := 3;
          FieldFlag := false;
          FieldValue51 := 1;
        end;
        3: begin
          if FieldFlag then begin
            FaxQueueSetStatus12 := 1;
            exit;
          end;
          { Test for timeout. }
          if (FieldValue51<>0) and not TimerExpired(FieldData6) then begin
            FaxQueueSetStatus12 := 1;
            exit;
          end;
          if FieldValue51<>0 then begin
            FaxQueueSetStatus3(Arg2, 1, 0, 0, Num);
            FieldValue51 := 0;
          end else begin
            FaxQueueSetStatus4(Arg2, 1, Num);
          end;
          if PortStatus=0 then begin
            FieldData5 := GetFaxData2(longint(Arg2));
            RunFaxData2(Arg2, '', FieldData5, 3);
            FaxQueueSetStatus8(Arg2, Num, 1, FieldData5);
            if PortStatus=0 then begin
              RunFaxData2(Arg2, '', FieldData5, 4);
              FaxQueueSetStatus5(Arg2, Num, 0, 1);
            end else begin
              RunFaxData2(Arg2, '', FieldData5, 6);
            end;
          end else begin
            FieldValue51 := 1;
            if not FlagIsSet(FieldWord46, 2) then begin               { Test the selected bits. }
              RunFaxData(Arg2, 0, 1);
              FieldValue49 := 5;
            end else begin
              NewTimer(FieldValue50, OpCrArea);
            end;
          end;
        end;
        4: begin
          if FieldFlag then begin
            RunFaxData(Arg2, 0, 1);
          end;
          FieldValue49 := 5;
        end;
      end;
    end;
    if FieldValue49=5 then begin
      FaxQueueSetStatus12 := 3;
    end else begin
      FaxQueueSetStatus12 := 1;
    end;
  end;
end;

end.
