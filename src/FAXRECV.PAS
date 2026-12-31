{ Fax receive service. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxRecv;
interface
uses Imports;
procedure SetFaxRecv(Arg4: byte);
function FaxRecvGetFaxRecv9: byte;
function FaxRecvGetFaxRecv10: boolean;
procedure DrawFaxRecv(Arg4: TStr79);
function FaxRecvGetFaxRecv11(Arg5: word; Arg4: word): TStr79;
function FaxRecvSetReset2(Arg6: word; Arg7: word; Arg4: TStr20): byte;
procedure FaxRecvUpdateFaxRecv15;
procedure FaxRecvCheckStatus;
procedure RunFaxRecv3(Arg4: word);
procedure DrawFaxRecv2(Arg5: byte; Arg4: byte);
procedure FaxRecvFindFileCall(Arg7: longint; Arg5: byte; Arg4: byte);
procedure DispatchFaxRecv(Arg4: byte);
function FaxRecvFindFile2: longint;
procedure FaxRecvAssignFile2(Arg7: TStr79; Arg4: TStr4);
procedure FaxRecvFindFileName;
procedure DrawFaxRecv3(Arg4: string);
procedure FaxRecvCheckStatus2(Arg13: pointer; Arg6: string; Arg5: TStr79; Arg4: byte);
procedure FaxRecvCheckStatus3(Arg4: TStr79);
procedure RunFaxRecv4(Arg4: byte);
procedure RunFaxRecv5(Arg4: byte);
procedure FaxRecvCheckStatusModem;
function DrawFaxRecv4(Arg5: word; Arg4: word): byte;
function GetFaxRecv(Arg5: word; Arg4: word): byte;
function GetFaxRecv2(Arg4: word): byte;
function FaxRecvFindFile3(Arg4: string): longint;
function FaxRecvFindFile4: TStr79;
procedure FaxRecvFindFileFiles;
procedure FaxRecvFindFileReceive;
procedure FaxRecvUpdateFaxRecv16;
function GetModem(Arg4: byte): byte;
procedure FaxRecvUpdateFaxRecv17;
procedure RunFaxRecv7(Arg4: TStr79);
procedure FaxRecvUpdateFaxRecv18(Arg13: TStr79; Arg6: TStr79; Arg5: TStr79; Arg4: byte);
function ShowFaxRecvPage(var Arg9; var Arg7; var Arg4): boolean;
procedure FaxRecvAssignFileSend2;
procedure ConfirmFaxRecvFile;
procedure ReportFaxRecvError;
function FaxRecvReadKeyLine(Arg5: word; Arg4: word): byte;
function FaxRecvGetFaxRecv12(Arg5: word; Arg4: word): byte;
procedure FaxRecvReadBlockPrint(Arg7: TStr79; Arg5: byte; Arg4: byte);
procedure FaxRecvAllocBufferFile;
procedure FaxRecvAllocBufferReceive(Arg4: string);
implementation

{ Call DrawFaxDial. }
procedure SetFaxRecv(Arg4: byte);

begin
  if Arg4=FaxRArea3 then begin
    exit;
  end;
  if (FaxRArea3<>0) and (Arg4=0) then begin
    DrawFaxDial('Disk space available again');
  end else if (FaxRArea3=0) and (Arg4<>0) then begin
    DrawFaxDial('Out of disk space. Faxes will be refused');
  end;
  FaxRArea3 := Arg4;
end;


{ Update LastKey, FaxRArea18 and call SetupIntlUpdateSetupIntl15. }
function FaxRecvGetFaxRecv9: byte;
var
  Value: byte;

begin
  LastKey := ScreSaveGetScreSave;                                     { Check the keyboard input. }
  Value := lo(GetWinPick10(LastKey));
  FaxRArea18 := 0;
  if LastKey=315 then begin
    SetupIntlUpdateSetupIntl15;
  end else begin
    case UpdateApmiApmo2(Value) of
      #27: begin
        FaxRArea18 := 1;
        if DgroArea50<>0 then begin
          DrawFaxDial('Shutting down...');
        end;
      end;
      #84: begin
        FaxRArea18 := 8;
      end;
    end;
  end;
  FaxRecvGetFaxRecv9 := Value;
  WinPickUpdateWinPick20;
end;


{ Update HostArea6, LastKey and call StartClock. }
function FaxRecvGetFaxRecv10: boolean;
var
  Value: byte;

begin
  FaxRecvGetFaxRecv10 := false;
  if GetScreSave then begin
    Value := FaxRecvGetFaxRecv9;
    FaxRecvGetFaxRecv10 := Value=27;
  end;
  if ElapsedSecs(7)>5 then begin
    if TermEngSetReset then begin
      HostArea6 := 249;
      FaxRecvGetFaxRecv10 := true;
    end;
    StartClock(7);                                                    { Mark the start of the interval. }
  end;
  if ((FaxRArea13=0) and (FaxRArea=0) or (FaxRArea<>0)) and ((FaxRArea23>0) and (word(FaxRArea23)<ElapsedSecs(8))) then
  begin
    FaxRecvGetFaxRecv10 := true;
    TermKeysUpdateTermKeys19('Forced timeout, aborting', 1);
    LastKey := 27;
  end;
end;


{ Update UserArea76, Temp2 and call WriteAt. }
procedure DrawFaxRecv(Arg4: TStr79);
var
  Temp: TByteArray1;  { temp }
  Temp2: TStr12;  { ApmiApmoGetApmiApmo6 result }
  Value2: byte absolute Temp2;

begin
  UserArea76 := SetuArea17;
  WriteAt(70, 15, NumberField(FaxRArea14, 4));
  if not FaxRArea34 then begin
    Temp2 := '(Paused)';
  end else begin
    Temp2 := ApmiApmoGetApmiApmo6(Arg4);
  end;
  if Value2=0 then begin
    Temp2 := '(Nothing)';
    WriteAt(61, 17, '   ');
    WriteAt(69, 17, '   ');
  end;
  WriteAt(66, 16, PadRight(Temp2, 12));
end;


{ Fill the buffer at Temp3. }
function FaxRecvGetFaxRecv11(Arg5: word; Arg4: word): TStr79;
var
  Value: word;
  Temp3: TByteArray44;  { temp3 }
  Temp4: TByteArray1;  { temp4 }
  Temp5: TStr2;  { temp5 }
  Temp6: TByteArray1;  { temp6 }
  Temp7: TStr2;  { temp7 }
  Temp8: TByteArray1;  { temp8 }
  Temp9: TStr4;  { temp9 }
  Temp10: string;  { temp10 }
  Temp11: TByteArray2;  { temp11 }
  Temp12: word;  { temp12 }
  Temp13: word;  { temp13 }
  Temp14: TByteArray2;  { temp14 }
  Temp15: TByteArray5 absolute Temp9;

  { Fill the buffer at Temp3. }
  procedure FaxRecvFindFile(Arg18: word);
  var
    Temp16: TByteArray1;  { temp16 }
    Temp17: TStr4;  { argument to str }
    Num: word;
    Temp18: TByteArray5 absolute Temp17;

  begin
    str(Arg18: 4, Temp17);                                            { Convert the number to text. }
    for Num := 1 to 4 do begin
      if Temp18[Num]=32 then begin
        Temp18[Num] := 48;
      end;
    end;
    Temp10 := Temp9+Temp17;
  end;


begin
  GetDate(Temp11, Temp12, Temp13, Temp14);                            { Read the system date. }
  str(Temp12: 2, Temp5);
  str(Temp13: 2, Temp7);
  Temp9 := Temp5+Temp7;
  for Value := 1 to 4 do begin
    if Temp15[Value]=32 then begin
      Temp15[Value] := 48;
    end;
  end;
  fillchar(Temp3, 43, 0);
  Value := 0;
  repeat
    inc(Value);
    FaxRecvFindFile(Value);
    { Start the directory search. }
    FindFirst(PFields(PLongint(FaxRArea7)^)^.f+Temp10+'.*', 63, Temp3);
  until (DosStatus<>0) or (Value=999);
  if (Value<=999) and (DosStatus<>0) then begin
    FaxRecvGetFaxRecv11 := PFields(PLongint(FaxRArea7)^)^.f+Temp10+'.'+FaxRArea10;
  end else begin
    ApMiscUpdateApMisc(4);
    FaxRecvGetFaxRecv11 := 'NONAME.'+FaxRArea10;
  end;
end;


{ Associate a path with Temp24. }
function FaxRecvSetReset2(Arg6: word; Arg7: word; Arg4: TStr20): byte;
var
  Temp19: TByteArray256;  { temp19 }
  Temp20: TByteArray1;  { temp20 }
  Temp21: TStr80;  { UpdateApmiApmo4 result }
  Temp22: TByteArray1;  { temp22 }
  Value3: byte;
  Temp23: TStr79;  { TrimLeft result }
  Value4: byte;
  Value5: byte;
  Temp24: text absolute Temp19;  { file used by FaxRecvSetReset2 }
  Value6: byte absolute Temp23;
  Value7: byte absolute Temp21;
  Temp25: TFields2 absolute Temp21;

begin
  FaxRecvSetReset2 := 1;
  if FaxRArea3<>0 then begin
    FaxRecvSetReset2 := 0;
  end else begin
    if (FaxVArea17=0) or (SetuArea10=139) then begin
      exit;
    end;
    assign(Temp24, FaxCArea28+'INCOMING.CTL');                        { Associate the file with its DOS name. }
    reset(Temp24);
    if ioresult=0 then begin
      Value4 := 0;
      Value5 := 1;
      Value6 := 0;
      Value3 := 0;
      Arg4 := TrimLeft(TrimRight(UpdateApmiApmo4(Arg4)));
      {$I+}while not eof(Temp24) and (Value3=0) do begin{$I-}
        {$I+}readln(Temp24, Temp21); {$I-}
        if (Value7<>0) and (Temp25.f<>37) then begin
          Temp21 := UpdateApmiApmo4(Temp21);
          if pos('@KILLALIENS', Temp21)<>0 then begin                 { Locate the text in the string. }
            Value4 := 1;
          end else if pos('@WELCOME', Temp21)<>0 then begin
            Value5 := 1;
          end else if pos('@GOAWAY', Temp21)<>0 then begin
            Value5 := 0;
          end else if pos(ReplaceChars(WordAt(Temp21, 1), [95], 32), Arg4)<>0 then begin
            Value3 := 1;
            if Value5<>0 then begin
              Temp23 := TrimLeft(SkipWord(Temp21, 1));
            end;
          end;
        end;
      end;
      close(Temp24);                                                  { Release the file handle. }
      if (Value4<>0) and (Value3=0) then begin
        Value5 := 0;
      end;
      FaxRecvSetReset2 := Value5;
      if Value5=0 then begin
        RunTermEng3('Rejected caller '+Arg4);
      end else begin
        RunTermEng3('Station ID: '+Arg4);
        if Value6=0 then begin
          Temp23 := FaxRArea26;
        end;
        SetFaxData6(FaxRArea7, AddBackslash(Temp23));
        WriteAt(13, 15, PadRight(StrUtilGetStrUtil50(Temp23, 40), 40));
      end;
    end;
  end;
end;


{ Call SetFaxData6 and WriteAt. }
procedure FaxRecvUpdateFaxRecv15;

begin
  SetFaxData6(FaxRArea7, FaxRArea26);
  WriteAt(13, 15, PadRight(StrUtilGetStrUtil50(FaxRArea26, 40), 40));
end;


{ Call DrawFaxDial. }
procedure FaxRecvCheckStatus;
var
  Value: word;

begin
  Value := PortStatus;
  if (Value<>DgroArea51) and (Value<>0) then begin
    DrawFaxDial(RunApMisc(Value));
  end;
end;


{ Call SetFaxRecv. }
procedure RunFaxRecv3(Arg4: word);

begin
  if (Arg4=101) or (Arg4=160) then begin
    SetFaxRecv(1);
  end;
end;


{ Dispatch on Arg5 and call WriteAt. }
procedure DrawFaxRecv2(Arg5: byte; Arg4: byte);

begin
  UserArea76 := SetuArea17;
  case Arg5 of
    1: begin
      if Arg4<>0 then begin
        WriteAt(78, 9, ProtArea3View[FaxRArea5]);
        FaxRArea5 := (FaxRArea5+1) mod 4;
      end else begin
        WriteAt(78, 9, ' ');
        FaxRArea5 := 0;
      end;
    end;
    2: begin
      if Arg4<>0 then begin
        WriteAt(78, 17, ProtArea3View[FaxRArea6]);
        FaxRArea6 := (FaxRArea6+1) mod 4;
      end else begin
        WriteAt(78, 17, ' ');
        FaxRArea6 := 0;
      end;
    end;
  end;
end;


{ Dispatch on Temp28 and call StartClock, DrawFaxDial. }
procedure FaxRecvFindFileCall(Arg7: longint; Arg5: byte; Arg4: byte);
var
  Idx: longint;
  Value8: TByteArray2;
  Num2: word;
  Temp26: longint;  { argument to LongStr }
  Temp27: TByteArray4;  { temp27 }
  Temp28: word;  { FaxDataGetFaxData15 result }
  Value9: byte;
  Value10: byte;
  Temp29: TStr13;  { temp29 }
  Temp30: TByteArray30;  { argument to FindNext }

begin
  Idx := 0;
  if FaxRArea9<>Temp26 then begin
    StartClock(8);                                                    { Mark the start of the interval. }
    FaxRArea9 := Temp26;
  end;
  Temp28 := FaxDataGetFaxData15(pointer(Arg7));
  case Temp28 of
    20: begin
      DrawFaxDial('Waiting for incoming call');
    end;
    21: begin
      DrawFaxDial('No connect on this call');
    end;
    22: begin
      DrawFaxDial('Answering incoming call');
    end;
    23: begin
      DrawFaxDial('Incoming call validated as fax');
    end;
    24: begin
      DrawFaxDial('Getting page data');
      if FaxRArea21=5 then begin
        SetFaxQueue2(pointer(Arg7), Value8, Num2, Temp26, Temp27);
      end else begin
        SetFaxClass5(pointer(Arg7), Value8, Num2, Temp26, Temp27);
      end;
      { Display the text with its screen attribute. }
      WriteColourAt(68, 8, SetuArea17, PadRight(LongStr(Num2), 8));
      WriteAt(68, 9, PadRight(LongStr(Temp26), 8));
      UpdateOpCrt5(68, 9);
      if ElapsedSecs(1)>0 then begin
        WriteAt(68, 10, PadRight(LongStr(Temp26 div ElapsedSecs(1)), 8));
      end;
      WriteAt(68, 11, copy(GetMenuFmt(1), 4, 5));
      FaxRArea20 := ApmiApmoGetApmiApmo6(GetFaxData4(pointer(Arg7)));
      WriteAt(21, 13, PadRight(FaxRArea20, 12));
    end;
    25: begin
      DrawFaxDial('Getting end-of-page signal');
    end;
    26: begin
      DrawFaxDial('Getting end-of-document status');
    end;
    27: begin
      DrawFaxDial('Getting hangup command');
    end;
    28: begin
      DrawFaxDial('Got Class 2 FHNG code');
    end;
    40: begin
      StartClock(1);                                                  { Mark the start of the interval. }
      DrawFaxDial('Getting connection params');
      SetFaxClass6(pointer(Arg7), CallArea5, Value9, Value10);
      WriteColourAt(21, 8, SetuArea17, LongStr(CallArea5)+'  ');
      WriteAt(21, 10, OnOff(boolean(Value10)));
      WriteAt(21, 11, OnOff(boolean(Value9)));
    end;
    41: begin
      DrawFaxDial('Got called-station ID');
      WriteColourAt(21, 9, SetuArea17, PadRight(copy(TrimLeft(GetFaxClass3(pointer(Arg7))), 1, 26), 26));
    end;
  end;
  if PortStatus div 10000=0 then begin
    RunFaxRecv3(PortStatus mod 10000);
  end;
  if Arg5<>0 then begin
    FaxRArea20Value := 0;
    WriteColourAt(68, 8, UserArea28, '        ');                     { Display the text with its screen attribute. }
    WriteAt(68, 9, '        ');
    WriteAt(21, 9, PadRight('', 26));
    FaxRArea := 1;
    DrawFaxRecv2(1, 1);
  end else if Arg4<>0 then begin
    WriteColourAt(21, 12, SetuArea17, LongStr(FaxRArea15));
    FaxRArea := 0;
    DrawFaxDial('Waiting for incoming call');
    DrawFaxRecv2(1, 0);
    if not FaxRArea34 and ((FaxRArea25<>0) and (FileArea48<>0)) then begin
      { Start the directory search. }
      FindFirst(PFields(PLongint(FaxRArea7)^)^.f+'*.AP?', 32, Temp30);
      while DosStatus=0 do begin
        if GetFileLock(PFields(PLongint(FaxRArea7)^)^.f+Temp29)=0 then begin
          UpdateFileLock(PFields(PLongint(FaxRArea7)^)^.f+Temp29);
        end;
        FindNext(Temp30);
      end;
      FaxRecvUpdateFaxRecv15;
    end;
  end else begin
    if FaxRArea14<>Idx then begin
      DrawFaxRecv(FaxRArea17);
      Idx := FaxRArea14;
    end;
    DrawFaxRecv2(1, 1);
  end;
  FaxRecvCheckStatus;
end;


{ Dispatch on Arg4. }
procedure DispatchFaxRecv(Arg4: byte);

begin
  FaxRArea2 := 0;
  case Arg4 of
    1: begin
      FaxRArea12 := 0;
    end;
    2: begin
      FaxRArea12 := 1;
    end;
    3: begin
      FaxRArea12 := 2;
    end;
    4: begin
      FaxRArea12 := 3;
    end;
    5: begin
      FaxRArea12 := 2;
      FaxRArea2 := 1;
    end;
    6: begin
      FaxRArea12 := 3;
      FaxRArea2 := 1;
    end;
  end;
end;


{ Fill the buffer at Temp7. }
function FaxRecvFindFile2: longint;
var
  Num2: longint;
  Num3: word;
  Temp31: TByteArray14;  { temp31 }
  Temp7: TByteArray30;  { argument to fillchar }
  Temp32: TStr13 absolute Temp31;

begin
  FaxRecvFindFile2 := 0;
  fillchar(Temp7, 43, 0);                                             { Initialise the work area. }
  FindFirst(FaxRArea26+'*.'+'(#)', 63, Temp7);
  if DosStatus=0 then begin
    val(FaxConvCopyText(Temp32), Num2, Num3);
    if Num3<>0 then begin
      Num2 := 0;
    end;
    FaxRecvFindFile2 := Num2;
  end;
end;


{ Associate a path with Temp37. }
procedure FaxRecvAssignFile2(Arg7: TStr79; Arg4: TStr4);
var
  Temp33: TByteArray128;  { temp33 }
  Temp34: TStr67;  { argument to FSplit }
  Temp35: TStr9;  { argument to FSplit }
  Temp36: TByteArray6;  { argument to FSplit }
  Temp37: TFields3 absolute Temp33;  { file used by FaxRecvAssignFile2 }

begin
  FSplit(Arg7, Temp34, Temp35, Temp36);                               { Separate the drive, path, name and extension. }
  assign(Temp37, Arg7);
  rename(Temp37, Temp34+Temp35+'.'+Arg4);
  if ioresult<>0 then begin
  end;
end;


{ Write "The name of this file indicates the total number" and other text. }
procedure FaxRecvFindFileName;
var
  Temp38: TByteArray256;  { temp38 }
  Temp39: longint;  { argument to str }
  Num4: word;
  Temp40: TStr79;  { argument to str }
  Value11: byte;
  Temp41: TStr12;  { argument to pos }
  Temp42: TByteArray30;  { argument to fillchar }
  Value12: byte absolute Temp41;
  Value13: byte absolute Temp40;
  Temp43: TByteArray80 absolute Temp40;
  Temp44: text absolute Temp38;  { file used by FaxRecvFindFileName }
  Temp45: TFields3 absolute Temp38;

begin
  inc(FaxRArea15, 1);
  inc(FaxRArea16, 1);
  inc(FaxRArea14, 1);
  fillchar(Temp42, 43, 0);                                            { Initialise the work area. }
  FindFirst(PFields(PLongint(FaxRArea7)^)^.f+'*.'+'(#)', 63, Temp42);
  if DosStatus=0 then begin
    Temp39 := 0;
    Value11 := pos('.', Temp41);
    if Value11=0 then begin
      Value11 := Value12;
    end else begin
      dec(Value11);
    end;
    val(copy(Temp41, 1, Value11), Temp39, Num4);                      { Read the number and return the error position. }
    inc(Temp39, 1);
    str(Temp39: 8, Temp40);
    for Value11 := 1 to Value13 do begin
      if Temp43[Value11]=32 then begin
        Temp43[Value11] := 48;
      end;
    end;
    assign(Temp44, PFields(PLongint(FaxRArea7)^)^.f+Temp41);
    rename(Temp45, PFields(PLongint(FaxRArea7)^)^.f+Temp40+'.'+'(#)');
    if ioresult<>0 then begin                                         { Check the file operation. }
    end;
  end else begin
    assign(Temp44, PFields(PLongint(FaxRArea7)^)^.f+'00000001.'+'(#)');
    rewrite(Temp44);
    if ioresult=0 then begin
      {$I+}writeln(Temp44, 'The name of this file indicates the total number'); {$I-}
      {$I+}writeln(Temp44, 'of faxes received and stored in this directory.'); {$I-}
      {$I+}close(Temp44); {$I-}
    end;
    if ioresult<>0 then begin                                         { Check the file operation. }
    end;
  end;
end;


{ Call WriteColourAt and RunTermEng3. }
procedure DrawFaxRecv3(Arg4: string);

begin
  WriteColourAt(13, 17, SetuArea17, PadRight(copy(Arg4, 1, 40), 40));
  RunTermEng3(Arg4);
end;


{ Dispatch on Arg4 and call DrawFaxRecv3, FaxRecvFindFileName. }
procedure FaxRecvCheckStatus2(Arg13: pointer; Arg6: string; Arg5: TStr79; Arg4: byte);
var
  Num5: TByteArray4;

begin
  with PView(Arg13)^ do begin
  end;
  case Arg4 of
    3: begin
      DrawFaxRecv3('StartReceive '+Arg5+'  Remote ID: '+Arg6);
    end;
    4: begin
      DrawFaxRecv3('EndReceive ');
      FaxRecvFindFileName;
    end;
    6: begin
      DrawFaxRecv3('FailReceive ('+RunApMisc(PortStatus)+')');
      FaxRecvAssignFile2(PFields(PLongint(FaxRArea7)^)^.f+Arg5, 'AP!');
    end;
    5: begin
      DrawFaxRecv3('SkipReceive ('+RunApMisc(PortStatus)+')');
    end;
  else
    DrawFaxRecv3('UnkStatus ('+RunApMisc(PortStatus)+')');
  end;
end;


{ Write "+RunApMisc(PortStatus)+". }
procedure FaxRecvCheckStatus3(Arg4: TStr79);

begin
  if PortStatus=0 then begin
    DrawFaxRecv3('PrintFax '+Arg4);
  end else begin
    DrawFaxRecv3('PrintFail ('+RunApMisc(PortStatus)+'): '+Arg4);
  end;
end;


{ Call DrawFaxRecv3. }
procedure RunFaxRecv4(Arg4: byte);

begin
  if Arg4<>0 then begin
    DrawFaxRecv3('Fax started ');
  end else begin
    DrawFaxRecv3('Fax ended');
  end;
end;


{ Call DrawFaxRecv3. }
procedure RunFaxRecv5(Arg4: byte);

begin
  if Arg4=0 then begin
    DrawFaxRecv3('PrintPaused ');
  end else begin
    DrawFaxRecv3('PrintResumed ');
  end;
end;


{ Call FaxRecvAssignFile2 and ApTimerUpdateApTimer2. }
procedure FaxRecvCheckStatusModem;
var
  Value: integer;
  Flag: boolean;  { GetFaxClass6 result }

begin
  if FaxRArea21=5 then begin
    repeat
      FaxRArea13 := FaxQueueSetStatus12(FaxRArea7);
    until FaxRArea13<>2;
  end else begin
    repeat
      FaxRArea13 := RunFaxClass12(FaxRArea7);
    until FaxRArea13<>2;
  end;
  if (FaxRArea13=3) and (FaxRArea18<>1) then begin
    if FaxRArea20Value<>0 then begin
      FaxRecvAssignFile2(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea20, 'AP!');
    end;
    Value := 0;
    repeat
      inc(Value);
      ApTimerUpdateApTimer2(250);
      Flag := GetFaxClass6(FaxRArea7);
    until Flag or (GetScreSave or ((HostArea6<>0) or (Value>5)));
    if not Flag then begin
      DrawFaxDial('Failed to reset modem, Status: '+RunApMisc(PortStatus));
    end;
    FaxClassSetStatus12(FaxRArea7);
  end;
end;


{ Call WriteAt and compute the return value. }
function DrawFaxRecv4(Arg5: word; Arg4: word): byte;

begin
  DrawFaxRecv4 := 0;
  UserArea76 := SetuArea17;
  WriteAt(61, 17, NumberField(Arg5, 3));
  WriteAt(69, 17, '   ');
  if (Arg4>0) and (Arg4>=Arg5) then begin
    WriteAt(69, 17, NumberField(Arg4, 3));
  end else begin
    WriteAt(69, 17, '???');
  end;
end;


{ Call DrawFaxRecv2 and compute the return value. }
function GetFaxRecv(Arg5: word; Arg4: word): byte;

begin
  GetFaxRecv := 0;
  DrawFaxRecv2(2, 1);
end;


{ Call FaxRecvCheckStatusModem and compute the return value. }
function GetFaxRecv2(Arg4: word): byte;

begin
  GetFaxRecv2 := 0;
  FaxRecvCheckStatusModem;
end;


{ Fill the buffer at Temp46. }
function FaxRecvFindFile3(Arg4: string): longint;
var
  Temp46: TByteArray44;  { argument to fillchar }
  Total: longint;  { total }

begin
  FaxRecvFindFile3 := 0;
  Total := 0;
  fillchar(Temp46, 43, 0);                                            { Initialise the work area. }
  FindFirst(AddBackslash(Arg4)+'*.'+FaxRArea10, 63, Temp46);
  while DosStatus=0 do begin
    inc(Total, 1);
    FindNext(Temp46);
  end;
  FaxRecvFindFile3 := Total;
end;


{ Fill the buffer at Temp47. }
function FaxRecvFindFile4: TStr79;
var
  Temp28: TByteArray18;  { temp28 }
  Total2: longint;  { total2 }
  Temp47: TByteArray22;  { argument to fillchar }
  Temp48: TStr13;  { temp48 }
  Temp49: TByteArray4;  { temp49 }
  Total3: longint;  { total3 }
  Temp50: TByteArray22;  { temp50 }
  Temp51: TByteArray43 absolute Temp50;
  Temp52: TByteArray43 absolute Temp47;

begin
  FaxRecvFindFile4 := '';
  fillchar(Temp47, 43, 0);                                            { Initialise the work area. }
  FindFirst(PFields(PLongint(FaxRArea7)^)^.f+'*.'+FaxRArea10, 63, Temp47);
  if DosStatus<>0 then begin
    exit;
  end;
  Temp51 := Temp52;
  while DosStatus=0 do begin
    FindNext(Temp47);
    if (DosStatus=0) and (Total2<Total3) then begin
      Temp51 := Temp52;
    end;
  end;
  FaxRecvFindFile4 := Temp48;
end;


{ Associate a path with Temp56. }
procedure FaxRecvFindFileFiles;
var
  Temp53: TByteArray128;  { temp53 }
  Temp54: TStr13;  { argument to assign }
  Temp55: TByteArray30;  { argument to fillchar }
  Temp56: TFields3 absolute Temp53;  { file used by FaxRecvFindFileFiles }

begin
  if ConfirmChoice('Delete all printed fax files (Y/N)?', 0, 0) then begin
    fillchar(Temp55, 43, 0);                                          { Initialise the work area. }
    FindFirst(FaxRArea26+'*.'+'AP$', 63, Temp55);
    while DosStatus=0 do begin
      assign(Temp56, FaxRArea26+Temp54);
      erase(Temp56);
      if ioresult<>0 then begin
      end;
      FindNext(Temp55);
    end;
  end;
end;


{ Associate a path with Temp56. }
procedure FaxRecvFindFileReceive;
var
  Temp53: TByteArray128;  { temp53 }
  Temp54: TStr13;  { argument to assign }
  Temp55: TByteArray30;  { argument to fillchar }
  Temp56: TFields3 absolute Temp53;  { file used by FaxRecvFindFileReceive }

begin
  if ConfirmChoice('Delete "Receive Failed" fax files (Y/N)?', 0, 1) then begin
    fillchar(Temp55, 43, 0);                                          { Initialise the work area. }
    FindFirst(FaxRArea26+'*.'+'AP!', 63, Temp55);
    while DosStatus=0 do begin
      assign(Temp56, FaxRArea26+Temp54);
      erase(Temp56);
      if ioresult<>0 then begin
      end;
      FindNext(Temp55);
    end;
  end;
end;


{ Call SetFaxData8 and SetFaxData2. }
procedure FaxRecvUpdateFaxRecv16;

begin
  SetFaxData8(FaxRArea7, @FaxRecvGetFaxRecv11);
  SetFaxData2(FaxRArea7, @FaxRecvFindFileCall);
  SetFaxData7(FaxRArea7, @FaxRecvCheckStatus2);
  SetFaxData9(FaxRArea7, @FaxRecvSetReset2);
  if FaxRArea26Value<>0 then begin
    SetFaxData6(FaxRArea7, FaxRArea26);
  end;
  SetFaxClass(FaxRArea7, '');
  FaxClassUpdateFaxClass61(FaxRArea7, FaxVArea16);
  FaxClassUpdateFaxClass59(FaxRArea7, FaxVArea5, FaxVArea8);
end;


{ Write "FAXPRINT.APF". }
function GetModem(Arg4: byte): byte;
label Branch;
var
  Value: TByteArray1;
  Idx: integer;
  Flag2: boolean;  { FaxClassCopyText2 result }
  Value8: byte;
  Num2: word;
  Num3: word;
  Temp26: TByteArray2;  { temp26 }
  Value14: byte;

begin
  FaxRArea9 := -1;
  StartClock(8);                                                      { Mark the start of the interval. }
  GetModem := 0;
  DispatchFaxRecv(FaxRArea29);
  FaxPrintSetStatus(FaxRArea11);
  if PortStatus<>0 then begin
    TermKeysUpdateTermKeys19('Failed to initialize print data', 1);
  end;
  SetFaxPrint5(FaxRArea11, @DrawFaxRecv4);
  SetFaxPrint3(FaxRArea11, @GetFaxRecv);
  SetFaxPrint4(FaxRArea11, @GetFaxRecv2);
  if FaxRArea29>2 then begin
    RunFaxPrint8(FaxRArea11, FaxRArea2);
  end;
  RunFaxPrint6(FaxRArea11, FaxRArea32);
  RunFaxPrint7(FaxRArea11, FaxRArea35);
  RunFaxPrint9(FaxRArea11, ord(FaxRArea33));
  FaxRArea18 := 0;
  FaxRArea14 := 0;
  FaxRArea15 := 0;
  FaxRArea17Value := 0;
  FaxRArea19 := 0;
  ShowFaxDialPage(0);
  FaxRArea14 := FaxRecvFindFile3(FaxRArea26);
  FaxRArea16 := FaxRecvFindFile2;
  SetApCom6(EngArea8, @FaxRecvGetFaxRecv10);
  Num2 := EngArea25;
  Num3 := FidoArea22;
  FaxRArea21 := FaxVArea4;
  if (Arg4=0) and (FaxRArea21=5) then begin
    FaxQueueSetStatus(FaxRArea7, FaxRArea22);
    if FaxRArea7=nil then begin
      DrawFaxDial('Could not initialize CAS, falling back ('+LongStr(PortStatus)+')');
      ScanMenuFmt(80);
      FaxRArea21 := 1;
    end else begin
      FaxRecvUpdateFaxRecv16;
      SetFaxQueue(FaxRArea7, @FaxRecvGetFaxRecv10);
      SetFaxData2(FaxRArea7, @FaxRecvFindFileCall);
      SetFaxData7(FaxRArea7, @FaxRecvCheckStatus2);
      CallArea4 := 1;
      FaxQueueSetStatus6(FaxRArea7, CallArea4, 1);
      FaxRArea10 := 'DCX';
      FaxQueueSetStatus6(FaxRArea7, CallArea4, 1);
    end;
  end;
  if FaxRArea21<>5 then begin
    DrawFaxDial('Initializing fax settings...');
    SetDialer(char(FaxVArea2), 0);
    if EngArea24=#1 then begin
      if ModeArea6>19200 then begin
        ChangeBaud(EngArea8, 19200);
      end;
      RunTermEng7;
      EngArea25Count := 134225920;
      ReportTermEngAddress(1);
      SetApCom6(EngArea8, @FaxRecvGetFaxRecv10);
    end;
    if EngArea8=nil then begin
      DrawFaxDial('Failed to open port');
      goto Branch;
    end;
    FaxRArea7 := nil;
    FaxClassSetStatus9(FaxRArea7, FaxRArea22, longint(EngArea8));
    SetFaxClass11(FaxRArea7, 1);
    if FaxRArea7=nil then begin
      DrawFaxDial('Failed to Initialize fax settings');
      goto Branch;
    end;
    FaxRecvUpdateFaxRecv16;
  end;
  if Arg4<>0 then begin
    FaxRArea21 := GetFaxClass(FaxRArea7, FaxVArea3);
    DrawFaxDial('Starting fax retrieve at once...');
    with PView4(FaxRArea7)^ do begin
      with PView2(FieldPtr)^ do begin
      end;
      with PView3(FieldPtr2)^ do begin
      end;
    end;
    with PView5(EngArea8)^ do begin
    end;
    SetFaxClass12(FaxRArea7, 1);
    FaxRArea := 1;
    FaxClassUpdateFaxClass60(FaxRArea7);
  end else begin
    if FaxVArea6<>0 then begin
      FaxClassUpdateFaxClass43(FaxRArea7, 2400, nil);
    end;
    TermEngWriteWrite10(FaxVArea7, 0);
    WaitTicks(150);
    FlushInBuffer(longint(EngArea8));
    ExtPArea39(EngArea8, 1, 1);
    DrawFaxDial('Retrieving modem information...');
    Idx := 0;
    repeat
      inc(Idx);
      Flag2 := FaxClassCopyText2(FaxRArea7, PFields2(FaxRArea8)^.f, PFields4(FaxRArea8)^.f, PFields5(FaxRArea8)^.f,
  PFields6(FaxRArea8)^.f, 1);
    until Flag2 or ((Idx>5) or (FaxRArea18=1));
    if Flag2 then begin
      PByte(FaxRArea8)^ := 1;
      FaxClassGetFaxClass22(FaxRArea7, PFields7(FaxRArea8)^.f, PFields8(FaxRArea8)^.f, PFields9(FaxRArea8)^.f, 0);
    end else begin
      DrawFaxDial('Unable to identify modem');
      goto Branch;
    end;
    if (FaxRArea21=1) and (PFields8(FaxRArea8)^.f=0) then begin
      FaxRArea21 := 2;
    end;
    FaxRArea21 := GetFaxClass(FaxRArea7, FaxRArea21);
    if not (FaxRArea21 in [2..3, 5]) then begin
      DrawFaxDial('Failed to set fax class');
      goto Branch;
    end;
    DrawFaxDial('Initializing modem for fax receive...');
    if not GetFaxClass6(FaxRArea7) then begin
      DrawFaxDial('Failed to prepare modem, Status: '+RunApMisc(PortStatus));
      goto Branch;
    end;
    FaxClassSetStatus12(FaxRArea7);
    DrawFaxDial('Waiting for incoming call');
  end;
  DrawFaxDial2;
  UserArea76 := SetuArea17;
  WriteAt(13, 15, StrUtilGetStrUtil50(FaxRArea26, 40));
  WriteAt(13, 16, StrUtilGetStrUtil50(FaxRArea30, 40));
  DrawFaxRecv(FaxRArea17);
  RunFaxRecv4(1);
  Value8 := 0;
  StartClock(6);                                                      { Mark the start of the interval. }
  StartClock(7);
  StartClock(8);
  repeat
    FaxRecvCheckStatusModem;
    if (FaxRArea=0) and ((EngArea51>0) and (EngArea51<ElapsedSecs(6))) then begin
      TermScrUpdateTermScr15(0, 0, 0);
    end;
    if FaxRArea18<>0 then begin
      StartClock(6);
    end;
    case FaxRArea18 of
      0: begin
      end;
      1: begin
        Value8 := 1;
      end;
      12: begin
        if (FaxRetryDelay=0) and (FaxRArea=0) then begin
          FaxRArea16 := FaxRecvFindFile2;
        end;
      end;
      6: begin
        if (FaxRetryDelay=0) and (FaxRArea=0) then begin
          FaxRecvFindFileFiles;
        end;
      end;
      7: begin
        if (FaxRetryDelay=0) and (FaxRArea=0) then begin
          FaxRecvFindFileReceive;
        end;
      end;
      8: begin
        if FaxRetryDelay=0 then begin
          FaxRArea34 := not FaxRArea34;
          FaxRArea19 := 0;
          RunFaxRecv5(ord(FaxRArea34));
          FaxRArea14 := FaxRecvFindFile3(PFields(PLongint(FaxRArea7)^)^.f);
          DrawFaxRecv(FaxRArea17);
        end;
      end;
      3: begin
        if FaxRArea=0 then begin
          if FaxRetryDelay=0 then begin
          end;
        end;
      end;
      4: begin
        if FaxRArea=0 then begin
          if FaxRetryDelay=0 then begin
          end;
        end;
      end;
      5: begin
        if FaxRetryDelay=0 then begin
          if FaxRArea=0 then begin
          end;
        end;
      end;
      9: begin
        if FaxRetryDelay=0 then begin
          FaxRArea33 := not FaxRArea33;
          RunFaxPrint9(FaxRArea11, ord(FaxRArea33));
        end;
      end;
      10: begin
        FaxRArea15 := 0;
      end;
      11: begin
        FaxRArea16 := 0;
      end;
    else
      runerror(13);
    end;
    FaxRArea18 := 0;
    if PortStatus=2926 then begin
      Value8 := 1;
    end;
    if (FaxRArea13=1) and ((FaxRArea14>0) and ((Value8=0) and FaxRArea34)) then begin
      FaxRArea17 := FaxRecvFindFile4;
      DrawFaxRecv(FaxRArea17);
      if FaxRArea17Value>0 then begin
        if FaxRArea29=7 then begin
          if FaxTablCloseClose(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17, FaxCArea28+'PRINTFAX.APF') then begin
            ShowFaxConvError(0, 0, FaxCArea28+'FAXPRINT.APF', FaxCArea28+'FAXPRINT', 0);
            if PortResult=0 then begin
              RunExternalProgram('', FaxRArea31, 0, 0, 1);
            end;
          end;
          FaxRArea19 := 0;
          FaxRecvCheckStatus3(FaxRArea17);
          if (FaxRArea25<>0) and (GetFileLock(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17)=0) then begin
            UpdateFileLock(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17);
          end;
          FaxRecvAssignFile2(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17, 'AP$');
          FaxRArea17Value := 0;
          dec(FaxRArea14, 1);
          DrawFaxDial('Waiting for incoming call');
        end else begin
          FaxRetryDelay := 1;
          FaxPrintSetStatus9(pointer(FaxRArea11), FaxRArea12, FaxRArea30, PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17);
          if PortStatus=0 then begin
            FaxRArea19 := 0;
            FaxRecvCheckStatus3(FaxRArea17);
            if (FaxRArea25<>0) and (GetFileLock(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17)=0) then begin
              UpdateFileLock(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17);
            end;
            FaxRecvAssignFile2(PFields(PLongint(FaxRArea7)^)^.f+FaxRArea17, 'AP$');
            FaxRArea17Value := 0;
            dec(FaxRArea14, 1);
            DrawFaxDial('Waiting for incoming call');
          end else begin
            inc(FaxRArea19);
            if FaxRArea19=1 then begin
              FaxRecvCheckStatus3(FaxRArea17);
            end;
            if FaxRArea19>5 then begin
              FaxRArea34 := false;
              RunFaxRecv5(ord(FaxRArea34));
            end;
            FaxRecvCheckStatus;
          end;
        end;
        FaxRetryDelay := 0;
        DrawFaxRecv(FaxRArea17);
        FaxRecvUpdateFaxRecv15;
      end;
      DrawFaxRecv2(2, 0);
    end;
    if (Arg4<>0) and ((FaxRArea=0) and (FaxRetryDelay=0)) then begin
      Value8 := 1;
    end;
  until (Value8<>0) or (HostArea6<>0);
Branch:
  if FaxRArea7<>nil then begin
    if FaxRArea21=5 then begin
      FreeFaxQueue(FaxRArea7);
    end else begin
      FreeFaxClass3(FaxRArea7);
    end;
  end;
  SetFaxRecv(0);
  RunFaxRecv4(0);
  if EngArea24=#1 then begin
    ChangeBaud(EngArea8, ModeArea6);
    RunTermEng7;
    EngArea25 := Num2;
    FidoArea22 := Num3;
    ReportTermEngAddress(1);
  end;
  CloseWindow;
  FreeFaxPrint(FaxRArea11);
end;


{ Update Temp57 and call UpdateOpCrt12. }
procedure FaxRecvUpdateFaxRecv17;
var
  Temp57: byte;  { GetModem result }

begin
  repeat
    Temp57 := GetModem(0);
    if Temp57<>0 then begin
      UpdateOpCrt12(1000);
      ApTimerUpdateApTimer2(1000);
      UpdateOpCrt13;
    end;
  until Temp57=0;
end;


{ Call RunExternalProgram. }
procedure RunFaxRecv7(Arg4: TStr79);

begin
  RunExternalProgram('', FaxCArea28+FaxVArea20+' '+Arg4, 1, 0, 1);
end;


{ Write "View fax before sending". }
procedure FaxRecvUpdateFaxRecv18(Arg13: TStr79; Arg6: TStr79; Arg5: TStr79; Arg4: byte);
var
  Value15: byte;
  Value16: byte;
  Num6: word;
  Temp14: TStr79;  { temp14 }
  Value17: byte absolute Temp14;

  { Write "View fax before sending". }
  function FaxRecvAssignFileSend(Arg18: TStr79): word;
  var
    Num7: word;
    Num8: word;
    Idx2: integer;
    Idx3: integer;
    Temp58: string;  { argument to readln }
    Temp59: string;  { copy result }
    Temp60: TByteArray256;  { temp60 }
    Temp61: TByteArray256;  { temp61 }
    Temp62: TByteArray30;  { temp62 }
    Num9: word;
    Temp63: TByteArray32;  { argument to fillchar }
    Temp64: TByteArray128;  { temp64 }
    Temp65: text absolute Temp60;  { file used by FaxRecvAssignFileSend }
    Temp66: text absolute Temp61;  { file used by FaxRecvAssignFileSend }
    Value18: byte absolute Temp58;
    Temp67: TFields2 absolute Temp58;
    Temp68: TByteArray256 absolute Temp58;
    Temp69: TFields7 absolute Temp59;
    Temp70: TFields3 absolute Temp64;  { file used by FaxRecvAssignFileSend }
    Value19: byte absolute Temp59;
    Temp71: TByteArray32 absolute Temp63;
    Temp72: TFields10 absolute Temp64;

  begin
    Num7 := 0;
    Num8 := 0;
    FaxRecvAssignFileSend := 0;
    assign(Temp65, Arg18);                                            { Associate the file with its DOS name. }
    assign(Temp66, FaxCArea28+'COVER.TMP');
    reset(Temp65);
    if ioresult=0 then begin
      rewrite(Temp66);
      if ioresult<>0 then begin
        {$I+}close(Temp65); {$I-}
      end else begin
        {$I+}while not eof(Temp65) do begin{$I-}
          {$I+}readln(Temp65, Temp58); {$I-}
          if (Value18=0) or (Value18<>0) and (Temp67.f<>37) then begin
            inc(Num8);
            Idx2 := pos('$', Temp58);                                 { Locate the text in the string. }
            while Idx2>0 do begin
              Idx3 := Idx2;
              while (Value18>=Idx3) and (Temp68[Idx3]<>32) do begin
                inc(Idx3);
              end;
              dec(Idx3, Idx2);
              Temp59 := copy(Temp58, Idx2, Idx3);
              delete(Temp58, Idx2, Idx3);
              case UpdateApmiApmo2(Temp69.f) of
                #68: begin
                  Temp59 := MenuFmtGetMenuFmt6;
                end;
                #84: begin
                  Temp59 := MenuFmtReadTime2;
                end;
                #73: begin
                  Temp59 := FaxRArea22;
                end;
                #83: begin
                  Temp59 := Arg6;
                end;
                #70: begin
                  Temp59 := FaxRArea36;
                end;
                #82: begin
                  Temp59 := FaxRArea37;
                end;
                #80: begin
                  Temp59 := FaxRArea38;
                end;
                #78, #88: begin
                  assign(Temp70, Arg13);                              { Associate the file with its DOS name. }
                  reset(Temp70, 64);
                  if ioresult<>0 then begin
                    Value19 := 0;
                  end else begin
                    fillchar(Temp63, 64, 0);
                    read(Temp72, Temp71);
                    if ioresult=0 then begin
                    end;
                    close(Temp70);
                    if ioresult=0 then begin                          { Check the file operation. }
                    end;
                    if UpdateApmiApmo2(Temp69.f)='N' then begin
                      inc(Num9);
                    end;
                    Temp59 := LongStr(Num9);
                  end;
                end;
              else
                Value19 := 0;
              end;
              insert(Temp59, Temp58, Idx2);                           { Insert the text at the requested position. }
              Idx2 := pos('$', Temp58);
            end;
            {$I+}writeln(Temp66, Temp58); {$I-}
          end;
        end;
        close(Temp65);
        close(Temp66);
        if ioresult=0 then begin
          if Num7=0 then begin
            FaxRecvAssignFileSend := Num8;
          end else begin
            FaxRecvAssignFileSend := Num7;
          end;
        end;
      end;
    end;
  end;


begin
  Value15 := 0;
  if not RunFaxConv(Arg13) then begin
    if not RunFaxConv2(Arg13, 0, Arg13, 1) then begin
      exit;
    end;
    Value15 := 1;
  end;
  Arg13 := FExpand(Arg13);
  if Arg4<>0 then begin
    Temp14 := FaxCArea28+FaxRArea27;
  end else begin
    Value17 := 0;
  end;
  if Value17<>0 then begin
    Value16 := 0;
    Num6 := FaxRecvAssignFileSend(Temp14);
    if Value16=0 then begin
      if not RunFaxConv(Temp14) then begin
        if GetFaxConv(Temp14)=1 then begin
          Temp14 := 'COVER.TMP';
        end else begin
          if not RunFaxConv2(Temp14, 0, Temp14, 0) then begin
            exit;
          end;
          Temp14 := FaxTablGetFaxTabl2(Temp14);
        end;
      end else begin
        Temp14 := FaxTablGetFaxTabl2(Temp14);
      end;
    end;
  end;
  repeat
    ImpoArea3 := 'Exit';
    CallArea4 := ord(ShowDialogs2('View fax before sending', 'Send the fax', 'View fax', ImpoArea3, 4, 1));
    if CallArea4=1 then begin
      UserArea12 := RunFaxDial2(Arg13, Arg5, FaxRArea38, FaxRArea36, FaxRArea37, Arg6, Temp14, FaxRArea24);
      if (UserArea12<>0) and (UserArea12<>2) then begin
        { Save the screen for the dialogue. }
        OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, ModeArea37, ModeArea37, 0, 0, char(0), '');
        WriteColourAt(2, 1, char(ord(ModeArea37) xor 128), 'Error sending fax, press any key');
        ScreSaveGetScreSave;
        CloseWindow;
      end;
      CallArea4 := 4;
    end else if CallArea4=2 then begin
      RunFaxRecv7(Arg13);
      CallArea4 := 0;
    end else if CallArea4=3 then begin
      CallArea4 := 4;
    end;
  until (CallArea4=4) or (LastKey=27);                                { Check the keyboard input. }
  if Value15<>0 then begin
    SetFaxTabl(Arg13);
  end;
  LastKey := 0;
end;


{ Dispatch on ProtArea2 and call WinPickUpdateWinPick17, OpenWindow. }
function ShowFaxRecvPage(var Arg9; var Arg7; var Arg4): boolean;
var
  Value: byte;

begin
  ShowFaxRecvPage := false;
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 2, char(CentreCol+38), char(11), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Send information ');
  UserArea76 := UserArea26;
  ProcessWindows(26, 1, 26, 8, ord(DialArea4));
  WriteAt(26, 0, ModeArea2);
  WriteAt(26, 9, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Send with cover page');
  WriteAt(2, 2, 'Send without cover page');
  WriteAt(2, 3, 'To');
  WriteAt(2, 4, 'Number');
  WriteAt(2, 5, 'From');
  WriteAt(2, 6, 'Subject');
  WriteAt(2, 7, 'Current cover page');
  WriteAt(2, 8, 'Dial Prefix');
  PutCellAttr(3, 1, ModeArea37);
  ColourRect(2, 2, 2, 5, ord(ModeArea37));
  PutCellAttr(3, 6, ModeArea37);
  PutCellAttr(2, 7, ModeArea37);
  PutCellAttr(2, 8, ModeArea37);
  UserArea76 := SetuArea17;
  WriteAt(28, 3, FaxRArea37);
  WriteAt(28, 4, FaxRArea38);
  WriteAt(28, 5, FaxRArea36);
  WriteAt(28, 6, string(Arg9));
  WriteAt(28, 7, FaxRArea27);
  WriteAt(28, 8, string(Arg4));
  ProtArea2 := 1;
  Value := 0;
  repeat
    SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    HelpArea := 'Send the fax with a cover page';
    HelpArea2 := 'Send the fax without a cover page';
    HelpArea3 := 'Name of the firm or person to receive the fax';
    HelpArea4 := 'Number to dial';
    HelpArea5 := 'Who is the fax from';
    HelpArea6 := 'Subject used in header/cover page';
    HelpArea7 := 'Which cover page to use';
    HelpArea8 := 'Which dial prefix to use for sending fax';
    PbFiArea2 := 'ESTNFUCD';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    LastKey := PickItem(1, 8, ProtArea2, ord(ModeArea38), 1, 24, 1);
    if LastKey=13 then begin
      case ProtArea2 of
        1: begin
          ShowFaxRecvPage := true;
          byte(Arg7) := 1;
          if FaxRArea38Value<>0 then begin
            Value := 1;
          end else begin
            TermKeysUpdateTermKeys19('You must give a fax number!', 1);
          end;
        end;
        2: begin
          ShowFaxRecvPage := true;
          byte(Arg7) := 0;
          if FaxRArea38Value<>0 then begin
            Value := 1;
          end else begin
            TermKeysUpdateTermKeys19('You must give a fax number!', 1);
          end;
        end;
        3: begin
          UserArea12 := GetTermEng3(28, 3, 30, FaxRArea37);
        end;
        4: begin
          UserArea12 := GetTermEng3(28, 4, 24, FaxRArea38);
        end;
        5: begin
          UserArea12 := GetTermEng3(28, 5, 30, FaxRArea36);
        end;
        6: begin
          UserArea12 := GetTermEng3(28, 6, 40, TStr40(Arg9));
        end;
        7: begin
          SetuArea8 := 1;
          UserArea12 := GetTermEng3(28, 7, 12, FaxRArea27);
          SetuArea8 := 0;
          if (FaxRArea27Value<>0) and ConfirmChoice('Edit cover file', 0, 1) then begin
            ReportDialogsEditor(FaxCArea28+FaxRArea27);
          end;
        end;
        8: begin
          UserArea12 := GetTermEng3(28, 8, 35, TStr40(Arg4));
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until (LastKey=27) or (Value<>0);
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Associate a path with Temp76.f. }
procedure FaxRecvAssignFileSend2;
var
  Temp73: TByteArray130;  { temp73 }
  Temp74: TByteArray1;  { temp74 }
  Temp55: TStr40;  { temp55 }
  Temp75: TFields2 absolute Temp73;
  Value20: byte absolute Temp73;
  Temp76: TFields14 absolute Temp73;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-5, 4, char(CentreCol+19), char(7), UserArea26, UserArea28, 3, 1, UserArea27, ' Send fax menu ');
  WriteAt(2, 1, 'Quick note');
  WriteAt(2, 2, 'File selector');
  ColourRect(2, 1, 2, 2, ord(ModeArea37));
  HelpArea := 'Fast note';
  HelpArea2 := 'Use file selector to select a file to fax';
  SetHelpTopic('FAXMANAG.HLP', '');
  ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
  HostArea27 := 81;
  ModeArea22 := 70;
  { Check the keyboard input. }
  LastKey := PickItem(1, 2, FaxRArea40, ord(ModeArea38), 1, 0, 1);
  CloseWindow;
  if LastKey<>27 then begin
    Temp75.f := FaxVArea2;
    if RunPickCall4(FaxRArea28, FaxRArea37, FaxRArea38, Temp75.f, FileArea20, 1) then begin
      SetDialer(char(Temp75.f), 0);
      if FileArea20=0 then begin
        Temp55 := FaxVArea14;
      end else begin
        Temp55 := CnstArea12View[PFields12(FidoArea32View[FileArea20])^.f].a;
      end;
      if ShowFaxRecvPage(PFields13(FidoArea32View[FileArea20])^.f, Value20, Temp55) then begin
        if FaxRArea40=1 then begin
          PbFiArea2 := FaxVArea18+'QUICK.TXT';
          if ConfirmChoice('Erase old message', 0, 0) then begin
            assign(Temp76.f, PbFiArea2);                              { Associate the file with its DOS name. }
            erase(Temp76.f);
            NodeArea8 := ioresult;
          end;
          if ReportDialogsEditor(PbFiArea2) then begin
            FaxRecvUpdateFaxRecv18(PbFiArea2, PFields(FidoArea32View[FileArea20])^.f, Temp55, Value20);
          end;
        end else if FaxRArea40=2 then begin
          ChangeFileMgr(2);
          if PbFiArea2Ch<>#0 then begin
            FaxRecvUpdateFaxRecv18(PbFiArea2, PFields(FidoArea32View[FileArea20])^.f, Temp55, Value20);
          end;
        end;
      end;
    end;
    FileArea20 := -1;
  end;
end;


{ Write "Convert fax file to which format". }
procedure ConfirmFaxRecvFile;

begin
  ChangeFileMgr(2);
  if PbFiArea2Ch<>#0 then begin
    if RunFaxConv(PbFiArea2) then begin
      PbFiArea := ShowDialogs('Convert fax file to which format', 'PCX', 'DCX (extended PCX)', 0, 1);
      if PbFiArea<>0 then begin
        FidoArea18 := PbFiArea=2;
        ImpoArea := ConfirmChoice('Reduce width with 50% ?', 0, 0);
        ShowFaxConvError(ord(FidoArea18), ord(ImpoArea), PbFiArea2, '', 0);
      end;
    end else begin
      RunFaxConv2(PbFiArea2, 1, ImpoArea3, 0);
    end;
  end;
end;


{ Update Temp57, PbFiArea2 and call ChangeFileMgr. }
procedure ReportFaxRecvError;
var
  Temp57: byte;  { temp57 }

begin
  ChangeFileMgr(2);
  if PbFiArea2Ch<>#0 then begin
    Temp57 := 0;
    if not RunFaxConv(PbFiArea2) then begin
      if not RunFaxConv2(PbFiArea2, 0, ImpoArea3, 0) then begin
        TermKeysUpdateTermKeys19('Error converting', 1);
        exit;
      end;
      PbFiArea2 := ImpoArea3;
      Temp57 := 1;
    end;
    RunFaxRecv7(PbFiArea2);
    if Temp57<>0 then begin
      SetFaxTabl(PbFiArea2);
    end;
  end;
end;


{ Write ",   Raster line:". }
function FaxRecvReadKeyLine(Arg5: word; Arg4: word): byte;
var
  Value: byte;

begin
  FaxRecvReadKeyLine := 0;
  if Arg5 mod 10=0 then begin
    for Value := 1 to 25 do begin
      {$I+}write(StdOutput, chr(8)); {$I-}
    end;
    {$I+}write(StdOutput, CallArea6: 3, ',   Raster line: ', Arg5: 5); {$I-}
  end;
  if GetScreSave then begin
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
  end;
  if LastKey=27 then begin
    FaxRecvReadKeyLine := 1;
  end;
end;


{ Update CallArea6, CallArea7, LastKey. }
function FaxRecvGetFaxRecv12(Arg5: word; Arg4: word): byte;

begin
  FaxRecvGetFaxRecv12 := 0;
  CallArea6 := Arg5;
  CallArea7 := Arg4;
  if GetScreSave then begin
    LastKey := ScreSaveGetScreSave;                                   { Check the keyboard input. }
  end;
  if LastKey=27 then begin
    FaxRecvGetFaxRecv12 := 1;
  end;
end;


{ Write "FAXPRINT" and other text. }
procedure FaxRecvReadBlockPrint(Arg7: TStr79; Arg5: byte; Arg4: byte);
var
  Temp77: TByteArray128;  { temp77 }
  Temp78: TByteArray128;  { temp78 }
  Num10: word;
  Num5: word;
  Temp79: TByteArray1024;  { argument to blockread }
  Value21: byte;
  Temp80: TStr80;  { argument to UpdateApmiApmo4 }
  Value22: byte;
  ArgView: byte absolute Arg7;
  Temp81: TFields3 absolute Temp77;  { file used by FaxRecvReadBlockPrint }
  Temp82: TFields3 absolute Temp78;  { file used by FaxRecvReadBlockPrint }

begin
  if ArgView=0 then begin
    ChangeFileMgr(2);
  end;
  if (PbFiArea2Ch<>#0) or (ArgView<>0) then begin
    if ArgView=0 then begin
      if not ConfirmChoice('Are you sure you want to print: '+ApmiApmoGetApmiApmo6(PbFiArea2), 0, 1) then begin
        exit;
      end;
    end else begin
      PbFiArea2 := Arg7;
    end;
    Value21 := 0;
    if not RunFaxConv(PbFiArea2) then begin
      if (GetFaxConv(PbFiArea2)=1) and ((ArgView=0) and ConfirmChoice('Copy raw text file to printer ?', 0, 1)) then begin
        TermKeysUpdateTermKeys18('Printing');
        assign(Temp81, PbFiArea2);                                    { Associate the file with its DOS name. }
        assign(Temp82, FaxRArea30);
        reset(Temp81, 1);
        rewrite(Temp82, 1);
        repeat
          blockread(Temp81, Temp79, 1024, Num10);
          blockwrite(Temp82, Temp79, Num10, Num5);
        until (Num10=0) or (Num5<>Num10);
        close(Temp81);
        close(Temp82);
        NodeArea8 := ioresult;                                        { Check the file operation. }
        CloseWindow;
        exit;
      end;
      RunFaxConv2(PbFiArea2, 0, ImpoArea3, 0);
      Value21 := 1;
      PbFiArea2 := ImpoArea3;
    end;
    if FaxRArea29=7 then begin
      Temp80 := FaxRArea31;
      Value22 := 0;
      CallArea4 := pos('/DCX', UpdateApmiApmo4(Temp80));              { Locate the text in the string. }
      if CallArea4<>0 then begin
        delete(Temp80, CallArea4, 4);
        Value22 := 1;
      end;
      ShowFaxConvError(1, 0, PbFiArea2, FaxCArea28+'FAXPRINT', 0);
      if PortResult=0 then begin
        RunExternalProgram('', FaxRArea31, 0, 0, 1);
      end;
    end else begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-30, 5, char(CentreCol+30), char(14), UserArea26, UserArea28, 3, 1, UserArea27, ' Printing ');
      LastKey := 0;
      DispatchFaxRecv(FaxRArea29);
      {$I+}writeln(StdOutput, 'Printer: '+GetPrint(FaxRArea29)); {$I-}
      FaxPrintSetStatus(FaxRArea11);
      if PortStatus=0 then begin
        SetFaxPrint5(FaxRArea11, @FaxRecvGetFaxRecv12);
        SetFaxPrint3(FaxRArea11, @FaxRecvReadKeyLine);
        if FaxRArea29>2 then begin
          RunFaxPrint8(FaxRArea11, FaxRArea2);
        end;
        RunFaxPrint6(FaxRArea11, FaxRArea32);
        RunFaxPrint7(FaxRArea11, FaxRArea35);
        RunFaxPrint9(FaxRArea11, ord(FaxRArea33));
        {$I+}writeln(StdOutput); {$I-}
        {$I+}writeln(StdOutput, 'ESC to abort'); {$I-}
        {$I+}write(StdOutput, 'Printing - Page:                          '); {$I-}
        FaxPrintSetStatus9(pointer(FaxRArea11), FaxRArea12, FaxRArea30, PbFiArea2);
        {$I+}writeln(StdOutput); {$I-}
        case PortStatus of
          0: begin
            {$I+}writeln(StdOutput, PbFiArea2, ' printed successfully'); {$I-}
            FaxRecvAssignFile2(PbFiArea2, 'AP$');
          end;
          2926: begin
            {$I+}writeln(StdOutput, 'Print canceled'); {$I-}
          end;
        else
          {$I+}writeln(StdOutput, 'Error: ', RunApMisc(PortStatus), chr(46)); {$I-}
        end;
        FreeFaxPrint(FaxRArea11);
        if Value21<>0 then begin
          SetFaxTabl(PbFiArea2);
        end;
      end;
      if Arg5<>0 then begin
        {$I+}writeln(StdOutput, 'Press any key'); {$I-}
        ScreSaveGetScreSave;
      end;
      CloseWindow;
    end;
  end;
end;


{ Write "Waiting for connection, ESC to abort". }
procedure FaxRecvAllocBufferFile;
var
  Temp57: TByteArray1;  { temp57 }
  Temp49: TStr60;  { temp49 }
  Temp83: TByteArray1;  { temp83 }
  Temp84: TStr60;  { temp84 }
  Flag3: boolean;  { boolean for FaxRecvAllocBufferFile }
  Temp85: TStr8;  { temp85 }
  Temp86: TByteArray22;  { argument to FaxPickUpdateFaxPick }

begin
  if TermKeysGetTermKeys22(8) then begin
    getmem(FaxRArea8, 188);                                           { Allocate the work area. }
    fillchar(PByte(FaxRArea8)^, 188, 0);
    PFields2(FaxRArea8)^.f := 48;
    Temp85 := PhonArea3;
    if (FidoArea16<>0) and (Temp85<>FaxRArea28) then begin
      PhoneUIClearSave(0);
    end;
    PhonArea3 := FaxRArea28;
    Temp49 := SetuArea88;
    SetuArea88 := FExpand(FaxRArea26);
    Temp84 := ShellDirectory;
    ShellDirectory := FExpand(FaxCArea28);
    Flag3 := FileArea40;
    FileArea40 := false;
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
    ProtoMsgUpdateProtoMsg27(0);
    TFaxUpdateTFax2;
    if FaxVArea3=0 then begin
      OpenInit;
    end;
    OpenWindow(4, 6, char(30), char(19), UserArea26, UserArea28, 3, 1, UserArea27, ' Fax manager ');
    TermKeysUpdateTermKeys16(2, 1, 'R', 'Receive faxes');
    TermKeysUpdateTermKeys16(2, 2, 'I', 'Force receive');
    TermKeysUpdateTermKeys16(2, 3, 'S', 'Send fax');
    TermKeysUpdateTermKeys16(2, 4, 'M', 'Multi fax');
    TermKeysUpdateTermKeys16(2, 5, 'C', 'Convert');
    TermKeysUpdateTermKeys16(2, 6, 'V', 'View faxes');
    TermKeysUpdateTermKeys16(2, 7, 'P', 'Print files');
    TermKeysUpdateTermKeys16(2, 8, 'F', 'File manager');
    TermKeysUpdateTermKeys16(2, 9, 'X', 'Fax phonebook');
    TermKeysUpdateTermKeys16(2, 10, 'L', 'View logfile');
    TermKeysUpdateTermKeys16(2, 11, 'E', 'Encryption menu');
    TermKeysUpdateTermKeys16(2, 12, 'O', 'Fax configuration');
    repeat
      HelpArea := 'Start the fax receive server';
      HelpArea2 := 'Pick up phone and answer call manually';
      HelpArea3 := 'Send a quick note or select a file to send';
      HelpArea4 := 'Send same fax to several fax numbers';
      HelpArea5 := 'Convert textfiles,APF,PCX,DCX,TIFF,BMP';
      HelpArea6 := 'View a fax file or how a fax file will look';
      HelpArea7 := 'Print (and convert if needed) any file';
      HelpArea8 := 'Start the filemanager (Alt-F)';
      HelpArea9 := 'Edit the fax phonebook';
      HelpArea10 := 'Call the external lister and view the logfile';
      HelpArea11 := 'Encrypt/decrypt faxes';
      HelpArea12 := 'Setup the fax manager';
      PbFiArea2 := 'RISMCVPFXLEO';
      for CallArea4 := 1 to 12 do begin
        CnstArea3View[CallArea4] := PbFiArea2View[CallArea4];
      end;
      SetHelpTopic('FAXMANAG.HLP', '');                               { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      ModeArea35 := 19136801;
      ModeArea := 1;
      LastKey := PickItem(1, 12, FaxRArea39, ord(ModeArea38), 1, 25, 1);
      if LastKey=292 then begin
        TermKeysUpdateDirectory(FaxCArea28, SwapMode);
      end else if LastKey=289 then begin
        FaxRArea39 := 8;
        LastKey := 13;
      end;
      if LastKey=13 then begin                                        { Check the keyboard input. }
        WinPickUpdateWinPick17;
        case FaxRArea39 of
          1: begin
            FaxRecvUpdateFaxRecv17;
          end;
          2: begin
            SetDialer(char(FaxVArea2), 0);
            if (EngArea8<>nil) and GetMemory(1) then begin
              OpenWindow(CentreCol-30, 4, char(CentreCol+30), char(12), ProtArea10, NodeArea11, 3, 1, ScrArea17,
  ' Forced Receive ');
              {$I+}writeln(StdOutput, ' Waiting for connection, ESC to abort'); {$I-}
              WriteReceive(1, 0);
              TermEngClearBuffer;
              WaitTicks(100);
              TermEngWriteWrite10(ModeArea46, 0);
              StartClock(6);                                          { Mark the start of the interval. }
              while not GetReceive(1) and ((ElapsedSecs(6)<45) and (LastKey<>27)) do begin
                if GetScreSave then begin
                  LastKey := ScreSaveGetScreSave;
                end;
                if TermEngGetTermEng9(InfoArea4) then begin
                  if InfoArea4=#10 then begin
                    {$I+}write(StdOutput, #10' '); {$I-}
                  end else begin
                    {$I+}write(StdOutput, InfoArea4); {$I-}
                  end;
                end;
              end;
              CloseWindow;
              if GetReceive(1) then begin
                FaxPickUpdateFaxPick(Temp86);
              end;
              FaxPickUpdateFaxPick2(1);
              ReportDialogsCarrier2(1);
            end;
          end;
          3: begin
            FaxRecvAssignFileSend2;
          end;
          4: begin
            ShowFaxCoverFile;
          end;
          5: begin
            ConfirmFaxRecvFile;
          end;
          6: begin
            ReportFaxRecvError;
          end;
          7: begin
            FaxRecvReadBlockPrint('', 1, 0);
          end;
          8: begin
            ChangeFileMgr(1);
          end;
          9: begin
            UserProfUpdateUserProf15(-2);
          end;
          10: begin
            ReportDialogsList(DialArea45, 1);
          end;
          11: begin
            UpdateFileLock2;
          end;
          12: begin
            if TermKeysGetTermKeys22(1) then begin
              FaxViewUpdateFaxView2;
            end;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
        WinPickUpdateWinPick18;
      end;
    until (LastKey=27) or (HostArea6<>0);
    CloseWindow;
    CloseWindow;
    if FidoArea16<>0 then begin
      PhoneUIClearSave(0);
    end;
    PhonArea3 := Temp85;
    FileArea40 := Flag3;
    SetuArea88 := Temp49;
    ShellDirectory := Temp84;
    freemem(FaxRArea8, 188);                                          { Return the work area to the heap. }
    SetDialer(ImpoArea4, 0);
    ReportDialogsCarrier3(ModeArea39, ModeArea50, 0);
  end;
end;


{ Allocate storage for FaxRArea8. }
procedure FaxRecvAllocBufferReceive(Arg4: string);
var
  Value23: byte;

begin
  DgroArea74 := Secs2Tics(FaxVArea15);
  if WordAt(Arg4, 2)='/RECEIVE' then begin
    getmem(FaxRArea8, 188);                                           { Allocate the work area. }
    fillchar(PByte(FaxRArea8)^, 188, 0);
    PFields2(FaxRArea8)^.f := 48;
    FaxRecvUpdateFaxRecv17;
    freemem(FaxRArea8, 188);
    FaxRArea8 := nil;
  end else if WordAt(Arg4, 1)='/PRINT' then begin
    FaxRecvReadBlockPrint(WordAt(Arg4, 2), 0, 0);
  end else if WordAt(Arg4, 1)='/CONVERT' then begin
    PbFiArea2 := WordAt(Arg4, 2);
    if not GetStrUtil8([58, 92], PbFiArea2) then begin
      PbFiArea2 := AddBackslash(FileArea17)+PbFiArea2;
    end;
    if not RunFaxConv(PbFiArea2) then begin
      if not RunFaxConv2(PbFiArea2, 0, PbFiArea2, 0) then begin
      end;
    end else begin
      FidoArea18 := pos('/DCX', Arg4)<>0;                             { Locate the text in the string. }
      ImpoArea := pos('/HALF', Arg4)<>0;
      ShowFaxConvError(ord(FidoArea18), ord(ImpoArea), PbFiArea2, '', 0);
    end;
    WindowsUpdateWindows45;
    RunWindows3;
    PositionWindows2;
    chdir(FileArea17);
    NodeArea8 := ioresult;
    HostArea6 := 1;
  end else if WordAt(Arg4, 2)='/MULTI' then begin
    getmem(FaxRArea8, 188);                                           { Allocate the work area. }
    fillchar(PByte(FaxRArea8)^, 188, 0);
    PFields2(FaxRArea8)^.f := 48;
    FaxCArea25 := copy(WordAt(Arg4, 3), 1, 12);
    FaxCArea24 := copy(WordAt(Arg4, 4), 1, 12);
    if pos('/RESET', Arg4)<>0 then begin
      FaxCoverAssignFileError(FaxCArea24);
    end;
    if SetuArea10=139 then begin
      ShowDialogsConfiguration;
    end else begin
      FaxCoverAssignFile;
    end;
    freemem(FaxRArea8, 188);                                          { Return the work area to the heap. }
    FaxRArea8 := nil;
  end else if WordAt(Arg4, 2)='/SEND' then begin
    getmem(FaxRArea8, 188);
    fillchar(PByte(FaxRArea8)^, 188, 0);
    PFields2(FaxRArea8)^.f := 48;
    if PbSeArea373<>0 then begin
      PhoneUISetSize;
      if FidoArea16<>0 then begin
        PhonArea3 := FaxRArea28;
        FileArea20 := 0;
      end;
    end;
    Value23 := 0;
    PbFiArea2 := WordAt(Arg4, 3);
    if not RunFaxConv(PbFiArea2) then begin
      if not RunFaxConv2(PbFiArea2, 0, PbFiArea2, 1) then begin
        HostArea6 := 6;
        freemem(FaxRArea8, 188);                                      { Return the work area to the heap. }
        exit;
      end;
      Value23 := 1;
    end;
    HostArea6 := RunFaxDial2(PbFiArea2, FaxVArea14, WordAt(Arg4, 4), FaxRArea36, ReplaceChars(WordAt(Arg4, 5), [95], 32),
  ReplaceChars(
    WordAt(Arg4, 6), [95], 32), FaxRArea27, FaxRArea24);
    if Value23<>0 then begin
      SetFaxTabl(PbFiArea2);
    end;
    freemem(FaxRArea8, 188);                                          { Return the work area to the heap. }
    FaxRArea8 := nil;
  end else if WordAt(Arg4, 1)='/FAX' then begin
    FaxRecvAllocBufferFile;
  end else begin
    HostArea6 := 6;
  end;
  LastKey := 65535;
end;

end.
