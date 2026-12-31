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


function FaxRecvGetFaxRecv9: byte;
var
  Value: byte;

begin
  LastKey := ScreSaveGetScreSave;                                     { Check the keyboard input. }
  Value := lo(GetWinPick10(LastKey));
  FaxRArea17 := 0;
  if LastKey=315 then begin
    SetupIntlUpdateSetupIntl15;
  end else begin
    case UpdateApmiApmo2(Value) of
      #27: begin
        FaxRArea17 := 1;
        if DgroArea22<>0 then begin
          DrawFaxDial('Shutting down...');
        end;
      end;
      #84: begin
        FaxRArea17 := 8;
      end;
    end;
  end;
  FaxRecvGetFaxRecv9 := Value;
  WinPickUpdateWinPick20;
end;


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
    if GetTermEng then begin
      HostArea4 := 249;
      FaxRecvGetFaxRecv10 := true;
    end;
    StartClock(7);                                                    { Mark the start of the interval. }
  end;
  if ((FaxRArea12=0) and (FaxRArea=0) or (FaxRArea<>0)) and ((FaxPArea6>0) and (word(FaxPArea6)<ElapsedSecs(8))) then
  begin
    FaxRecvGetFaxRecv10 := true;
    TermKeysUpdateTermKeys19('Forced timeout, aborting', 1);
    LastKey := 27;
  end;
end;


procedure DrawFaxRecv(Arg4: TStr79);
var
  Temp: TByteArray1;
  Temp2: TStr12;
  Value2: byte absolute Temp2;

begin
  UserArea95 := UserArea33;
  WriteAt(70, 15, NumberField(FaxRArea13, 4));
  if not FaxRArea32 then begin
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


function FaxRecvGetFaxRecv11(Arg5: word; Arg4: word): TStr79;
var
  Value: word;
  Temp3: TByteArray44;
  Temp4: TByteArray1;
  Temp5: TStr2;
  Temp6: TByteArray1;
  Temp7: TStr2;
  Temp8: TByteArray1;
  Temp9: TStr4;
  Temp10: string;
  Temp11: TByteArray2;
  Temp12: word;
  Temp13: word;
  Temp14: TByteArray2;
  Temp15: TByteArray5 absolute Temp9;

  procedure FaxRecvFindFile(Arg18: word);
  var
    Temp16: TByteArray1;
    Temp17: TStr4;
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
    FindFirst(PFields(PLongint(FaxRArea6)^)^.f+Temp10+'.*', 63, Temp3);
  until (DosStatus<>0) or (Value=999);
  if (Value<=999) and (DosStatus<>0) then begin
    FaxRecvGetFaxRecv11 := PFields(PLongint(FaxRArea6)^)^.f+Temp10+'.'+FaxRArea9;
  end else begin
    UpdateApMisc(4);
    FaxRecvGetFaxRecv11 := 'NONAME.'+FaxRArea9;
  end;
end;


function FaxRecvSetReset2(Arg6: word; Arg7: word; Arg4: TStr20): byte;
var
  Temp19: TByteArray256;
  Temp20: TByteArray1;
  Temp21: TStr80;
  Temp22: TByteArray1;
  Value3: byte;
  Temp23: TStr79;
  Value4: byte;
  Value5: byte;
  Temp24: text absolute Temp19;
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
    assign(Temp24, FaxCArea32+'INCOMING.CTL');                        { Associate the file with its DOS name. }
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
          Temp23 := FaxRArea24;
        end;
        SetFaxData6(FaxRArea6, AddBackslash(Temp23));
        WriteAt(13, 15, PadRight(StrUtilGetStrUtil50(Temp23, 40), 40));
      end;
    end;
  end;
end;


procedure FaxRecvUpdateFaxRecv15;

begin
  SetFaxData6(FaxRArea6, FaxRArea24);
  WriteAt(13, 15, PadRight(StrUtilGetStrUtil50(FaxRArea24, 40), 40));
end;


procedure FaxRecvCheckStatus;
var
  Value: word;

begin
  Value := PortStatus;
  if (Value<>DgroArea23) and (Value<>0) then begin
    DrawFaxDial(RunApMisc(Value));
  end;
end;


procedure RunFaxRecv3(Arg4: word);

begin
  if (Arg4=101) or (Arg4=160) then begin
    SetFaxRecv(1);
  end;
end;


procedure DrawFaxRecv2(Arg5: byte; Arg4: byte);

begin
  UserArea95 := UserArea33;
  case Arg5 of
    1: begin
      if Arg4<>0 then begin
        WriteAt(78, 9, ProtArea4View[FaxRArea4]);
        FaxRArea4 := (FaxRArea4+1) mod 4;
      end else begin
        WriteAt(78, 9, ' ');
        FaxRArea4 := 0;
      end;
    end;
    2: begin
      if Arg4<>0 then begin
        WriteAt(78, 17, ProtArea4View[FaxRArea5]);
        FaxRArea5 := (FaxRArea5+1) mod 4;
      end else begin
        WriteAt(78, 17, ' ');
        FaxRArea5 := 0;
      end;
    end;
  end;
end;


procedure FaxRecvFindFileCall(Arg7: longint; Arg5: byte; Arg4: byte);
var
  Idx: longint;
  Value8: TByteArray2;
  Num2: word;
  Temp26: longint;
  Temp27: TByteArray4;
  Temp28: word;
  Value9: byte;
  Value10: byte;
  Temp29: TStr13;
  Temp30: TByteArray30;

begin
  Idx := 0;
  if FaxRArea8<>Temp26 then begin
    StartClock(8);                                                    { Mark the start of the interval. }
    FaxRArea8 := Temp26;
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
      if FaxRArea20=5 then begin
        SetFaxQueue2(pointer(Arg7), Value8, Num2, Temp26, Temp27);
      end else begin
        SetFaxClass5(pointer(Arg7), Value8, Num2, Temp26, Temp27);
      end;
      { Display the text with its screen attribute. }
      WriteColourAt(68, 8, UserArea33, PadRight(LongStr(Num2), 8));
      WriteAt(68, 9, PadRight(LongStr(Temp26), 8));
      UpdateOpCrt5(68, 9);
      if ElapsedSecs(1)>0 then begin
        WriteAt(68, 10, PadRight(LongStr(Temp26 div ElapsedSecs(1)), 8));
      end;
      WriteAt(68, 11, copy(GetMenuFmt(1), 4, 5));
      FaxRArea19 := ApmiApmoGetApmiApmo6(GetFaxData4(pointer(Arg7)));
      WriteAt(21, 13, PadRight(FaxRArea19, 12));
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
      WriteColourAt(21, 8, UserArea33, LongStr(CallArea5)+'  ');
      WriteAt(21, 10, OnOff(boolean(Value10)));
      WriteAt(21, 11, OnOff(boolean(Value9)));
    end;
    41: begin
      DrawFaxDial('Got called-station ID');
      WriteColourAt(21, 9, UserArea33, PadRight(copy(TrimLeft(GetFaxClass3(pointer(Arg7))), 1, 26), 26));
    end;
  end;
  if PortStatus div 10000=0 then begin
    RunFaxRecv3(PortStatus mod 10000);
  end;
  if Arg5<>0 then begin
    FaxRArea19Value := 0;
    WriteColourAt(68, 8, UserArea32, '        ');                     { Display the text with its screen attribute. }
    WriteAt(68, 9, '        ');
    WriteAt(21, 9, PadRight('', 26));
    FaxRArea := 1;
    DrawFaxRecv2(1, 1);
  end else if Arg4<>0 then begin
    WriteColourAt(21, 12, UserArea33, LongStr(FaxRArea14));
    FaxRArea := 0;
    DrawFaxDial('Waiting for incoming call');
    DrawFaxRecv2(1, 0);
    if not FaxRArea32 and ((FaxRArea23<>0) and (FileArea41<>0)) then begin
      { Start the directory search. }
      FindFirst(PFields(PLongint(FaxRArea6)^)^.f+'*.AP?', 32, Temp30);
      while DosStatus=0 do begin
        if GetFileLock(PFields(PLongint(FaxRArea6)^)^.f+Temp29)=0 then begin
          UpdateFileLock(PFields(PLongint(FaxRArea6)^)^.f+Temp29);
        end;
        FindNext(Temp30);
      end;
      FaxRecvUpdateFaxRecv15;
    end;
  end else begin
    if FaxRArea13<>Idx then begin
      DrawFaxRecv(FaxRArea16);
      Idx := FaxRArea13;
    end;
    DrawFaxRecv2(1, 1);
  end;
  FaxRecvCheckStatus;
end;


procedure DispatchFaxRecv(Arg4: byte);

begin
  FaxRArea2 := 0;
  case Arg4 of
    1: begin
      FaxRArea11 := 0;
    end;
    2: begin
      FaxRArea11 := 1;
    end;
    3: begin
      FaxRArea11 := 2;
    end;
    4: begin
      FaxRArea11 := 3;
    end;
    5: begin
      FaxRArea11 := 2;
      FaxRArea2 := 1;
    end;
    6: begin
      FaxRArea11 := 3;
      FaxRArea2 := 1;
    end;
  end;
end;


function FaxRecvFindFile2: longint;
var
  Num2: longint;
  Num3: word;
  Temp31: TByteArray14;
  Temp7: TByteArray30;
  Temp32: TStr13 absolute Temp31;

begin
  FaxRecvFindFile2 := 0;
  fillchar(Temp7, 43, 0);                                             { Initialise the work area. }
  FindFirst(FaxRArea24+'*.'+'(#)', 63, Temp7);
  if DosStatus=0 then begin
    val(FaxConvCopyText(Temp32), Num2, Num3);
    if Num3<>0 then begin
      Num2 := 0;
    end;
    FaxRecvFindFile2 := Num2;
  end;
end;


procedure FaxRecvAssignFile2(Arg7: TStr79; Arg4: TStr4);
var
  Temp33: TByteArray128;
  Temp34: TStr67;
  Temp35: TStr9;
  Temp36: TByteArray6;
  Temp37: TFields3 absolute Temp33;

begin
  FSplit(Arg7, Temp34, Temp35, Temp36);                               { Separate the drive, path, name and extension. }
  assign(Temp37, Arg7);
  rename(Temp37, Temp34+Temp35+'.'+Arg4);
  if ioresult<>0 then begin
  end;
end;


procedure FaxRecvFindFileName;
var
  Temp38: TByteArray256;
  Temp39: longint;
  Num4: word;
  Temp40: TStr79;
  Value11: byte;
  Temp41: TStr12;
  Temp42: TByteArray30;
  Value12: byte absolute Temp41;
  Value13: byte absolute Temp40;
  Temp43: TByteArray80 absolute Temp40;
  Temp44: text absolute Temp38;
  Temp45: TFields3 absolute Temp38;

begin
  inc(FaxRArea14, 1);
  inc(FaxRArea15, 1);
  inc(FaxRArea13, 1);
  fillchar(Temp42, 43, 0);                                            { Initialise the work area. }
  FindFirst(PFields(PLongint(FaxRArea6)^)^.f+'*.'+'(#)', 63, Temp42);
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
    assign(Temp44, PFields(PLongint(FaxRArea6)^)^.f+Temp41);
    rename(Temp45, PFields(PLongint(FaxRArea6)^)^.f+Temp40+'.'+'(#)');
    if ioresult<>0 then begin                                         { Check the file operation. }
    end;
  end else begin
    assign(Temp44, PFields(PLongint(FaxRArea6)^)^.f+'00000001.'+'(#)');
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


procedure DrawFaxRecv3(Arg4: string);

begin
  WriteColourAt(13, 17, UserArea33, PadRight(copy(Arg4, 1, 40), 40));
  RunTermEng3(Arg4);
end;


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
      FaxRecvAssignFile2(PFields(PLongint(FaxRArea6)^)^.f+Arg5, 'AP!');
    end;
    5: begin
      DrawFaxRecv3('SkipReceive ('+RunApMisc(PortStatus)+')');
    end;
  else
    DrawFaxRecv3('UnkStatus ('+RunApMisc(PortStatus)+')');
  end;
end;


procedure FaxRecvCheckStatus3(Arg4: TStr79);

begin
  if PortStatus=0 then begin
    DrawFaxRecv3('PrintFax '+Arg4);
  end else begin
    DrawFaxRecv3('PrintFail ('+RunApMisc(PortStatus)+'): '+Arg4);
  end;
end;


procedure RunFaxRecv4(Arg4: byte);

begin
  if Arg4<>0 then begin
    DrawFaxRecv3('Fax started ');
  end else begin
    DrawFaxRecv3('Fax ended');
  end;
end;


procedure RunFaxRecv5(Arg4: byte);

begin
  if Arg4=0 then begin
    DrawFaxRecv3('PrintPaused ');
  end else begin
    DrawFaxRecv3('PrintResumed ');
  end;
end;


procedure FaxRecvCheckStatusModem;
var
  Value: integer;
  Flag: boolean;

begin
  if FaxRArea20=5 then begin
    repeat
      FaxRArea12 := FaxQueueSetStatus12(FaxRArea6);
    until FaxRArea12<>2;
  end else begin
    repeat
      FaxRArea12 := RunFaxClass12(FaxRArea6);
    until FaxRArea12<>2;
  end;
  if (FaxRArea12=3) and (FaxRArea17<>1) then begin
    if FaxRArea19Value<>0 then begin
      FaxRecvAssignFile2(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea19, 'AP!');
    end;
    Value := 0;
    repeat
      inc(Value);
      ApTimerUpdateApTimer2(250);
      Flag := GetFaxClass6(FaxRArea6);
    until Flag or (GetScreSave or ((HostArea4<>0) or (Value>5)));
    if not Flag then begin
      DrawFaxDial('Failed to reset modem, Status: '+RunApMisc(PortStatus));
    end;
    FaxClassSetStatus12(FaxRArea6);
  end;
end;


function DrawFaxRecv4(Arg5: word; Arg4: word): byte;

begin
  DrawFaxRecv4 := 0;
  UserArea95 := UserArea33;
  WriteAt(61, 17, NumberField(Arg5, 3));
  WriteAt(69, 17, '   ');
  if (Arg4>0) and (Arg4>=Arg5) then begin
    WriteAt(69, 17, NumberField(Arg4, 3));
  end else begin
    WriteAt(69, 17, '???');
  end;
end;


function GetFaxRecv(Arg5: word; Arg4: word): byte;

begin
  GetFaxRecv := 0;
  DrawFaxRecv2(2, 1);
end;


function GetFaxRecv2(Arg4: word): byte;

begin
  GetFaxRecv2 := 0;
  FaxRecvCheckStatusModem;
end;


function FaxRecvFindFile3(Arg4: string): longint;
var
  Temp46: TByteArray44;
  Total: longint;

begin
  FaxRecvFindFile3 := 0;
  Total := 0;
  fillchar(Temp46, 43, 0);                                            { Initialise the work area. }
  FindFirst(AddBackslash(Arg4)+'*.'+FaxRArea9, 63, Temp46);
  while DosStatus=0 do begin
    inc(Total, 1);
    FindNext(Temp46);
  end;
  FaxRecvFindFile3 := Total;
end;


function FaxRecvFindFile4: TStr79;
var
  Temp28: TByteArray18;
  Total2: longint;
  Temp47: TByteArray22;
  Temp48: TStr13;
  Temp49: TByteArray4;
  Total3: longint;
  Temp50: TByteArray22;
  Temp51: TByteArray43 absolute Temp50;
  Temp52: TByteArray43 absolute Temp47;

begin
  FaxRecvFindFile4 := '';
  fillchar(Temp47, 43, 0);                                            { Initialise the work area. }
  FindFirst(PFields(PLongint(FaxRArea6)^)^.f+'*.'+FaxRArea9, 63, Temp47);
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


procedure FaxRecvFindFileFiles;
var
  Temp53: TByteArray128;
  Temp54: TStr13;
  Temp55: TByteArray30;
  Temp56: TFields3 absolute Temp53;

begin
  if ConfirmChoice('Delete all printed fax files (Y/N)?', 0, 0) then begin
    fillchar(Temp55, 43, 0);                                          { Initialise the work area. }
    FindFirst(FaxRArea24+'*.'+'AP$', 63, Temp55);
    while DosStatus=0 do begin
      assign(Temp56, FaxRArea24+Temp54);
      erase(Temp56);
      if ioresult<>0 then begin
      end;
      FindNext(Temp55);
    end;
  end;
end;


procedure FaxRecvFindFileReceive;
var
  Temp53: TByteArray128;
  Temp54: TStr13;
  Temp55: TByteArray30;
  Temp56: TFields3 absolute Temp53;

begin
  if ConfirmChoice('Delete "Receive Failed" fax files (Y/N)?', 0, 1) then begin
    fillchar(Temp55, 43, 0);                                          { Initialise the work area. }
    FindFirst(FaxRArea24+'*.'+'AP!', 63, Temp55);
    while DosStatus=0 do begin
      assign(Temp56, FaxRArea24+Temp54);
      erase(Temp56);
      if ioresult<>0 then begin
      end;
      FindNext(Temp55);
    end;
  end;
end;


procedure FaxRecvUpdateFaxRecv16;

begin
  SetFaxData8(FaxRArea6, @FaxRecvGetFaxRecv11);
  SetFaxData2(FaxRArea6, @FaxRecvFindFileCall);
  SetFaxData7(FaxRArea6, @FaxRecvCheckStatus2);
  SetFaxData9(FaxRArea6, @FaxRecvSetReset2);
  if FaxRArea24Value<>0 then begin
    SetFaxData6(FaxRArea6, FaxRArea24);
  end;
  SetFaxClass(FaxRArea6, '');
  FaxClassUpdateFaxClass61(FaxRArea6, FaxVArea16);
  FaxClassUpdateFaxClass59(FaxRArea6, FaxVArea5, FaxVArea8);
end;


function GetModem(Arg4: byte): byte;
label Branch;
var
  Value: TByteArray1;
  Idx: integer;
  Flag2: boolean;
  Value8: byte;
  Num2: word;
  Num3: word;
  Temp26: TByteArray2;
  Value14: byte;

begin
  FaxRArea8 := -1;
  StartClock(8);                                                      { Mark the start of the interval. }
  GetModem := 0;
  DispatchFaxRecv(FaxRArea27);
  FaxPrintSetStatus(FaxRArea10);
  if PortStatus<>0 then begin
    TermKeysUpdateTermKeys19('Failed to initialize print data', 1);
  end;
  SetFaxPrint5(FaxRArea10, @DrawFaxRecv4);
  SetFaxPrint3(FaxRArea10, @GetFaxRecv);
  SetFaxPrint4(FaxRArea10, @GetFaxRecv2);
  if FaxRArea27>2 then begin
    RunFaxPrint8(FaxRArea10, FaxRArea2);
  end;
  RunFaxPrint6(FaxRArea10, FaxRArea30);
  RunFaxPrint7(FaxRArea10, FaxRArea33);
  RunFaxPrint9(FaxRArea10, ord(FaxRArea31));
  FaxRArea17 := 0;
  FaxRArea13 := 0;
  FaxRArea14 := 0;
  FaxRArea16Value := 0;
  FaxRArea18 := 0;
  ShowFaxDialPage(0);
  FaxRArea13 := FaxRecvFindFile3(FaxRArea24);
  FaxRArea15 := FaxRecvFindFile2;
  SetApCom6(EngArea8, @FaxRecvGetFaxRecv10);
  Num2 := EngArea25;
  Num3 := FidoArea10;
  FaxRArea20 := FaxVArea4;
  if (Arg4=0) and (FaxRArea20=5) then begin
    FaxQueueSetStatus(FaxRArea6, FaxRArea21);
    if FaxRArea6=nil then begin
      DrawFaxDial('Could not initialize CAS, falling back ('+LongStr(PortStatus)+')');
      ScanMenuFmt(80);
      FaxRArea20 := 1;
    end else begin
      FaxRecvUpdateFaxRecv16;
      SetFaxQueue(FaxRArea6, @FaxRecvGetFaxRecv10);
      SetFaxData2(FaxRArea6, @FaxRecvFindFileCall);
      SetFaxData7(FaxRArea6, @FaxRecvCheckStatus2);
      CallArea4 := 1;
      FaxQueueSetStatus6(FaxRArea6, CallArea4, 1);
      FaxRArea9 := 'DCX';
      FaxQueueSetStatus6(FaxRArea6, CallArea4, 1);
    end;
  end;
  if FaxRArea20<>5 then begin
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
    FaxRArea6 := nil;
    FaxClassSetStatus9(FaxRArea6, FaxRArea21, longint(EngArea8));
    SetFaxClass11(FaxRArea6, 1);
    if FaxRArea6=nil then begin
      DrawFaxDial('Failed to Initialize fax settings');
      goto Branch;
    end;
    FaxRecvUpdateFaxRecv16;
  end;
  if Arg4<>0 then begin
    FaxRArea20 := GetFaxClass(FaxRArea6, FaxVArea3);
    DrawFaxDial('Starting fax retrieve at once...');
    with PView4(FaxRArea6)^ do begin
      with PView2(FieldPtr)^ do begin
      end;
      with PView3(FieldPtr2)^ do begin
      end;
    end;
    with PView5(EngArea8)^ do begin
    end;
    SetFaxClass12(FaxRArea6, 1);
    FaxRArea := 1;
    FaxClassUpdateFaxClass60(FaxRArea6);
  end else begin
    if FaxVArea6<>0 then begin
      FaxClassUpdateFaxClass43(FaxRArea6, 2400, nil);
    end;
    TermEngWriteWrite10(FaxVArea7, 0);
    WaitTicks(150);
    FlushInBuffer(longint(EngArea8));
    FaxCArea34(EngArea8, 1, 1);
    DrawFaxDial('Retrieving modem information...');
    Idx := 0;
    repeat
      inc(Idx);
      Flag2 := FaxClassCopyText2(FaxRArea6, PFields2(FaxRArea7)^.f, PFields4(FaxRArea7)^.f, PFields5(FaxRArea7)^.f,
  PFields6(FaxRArea7)^.f, 1);
    until Flag2 or ((Idx>5) or (FaxRArea17=1));
    if Flag2 then begin
      PByte(FaxRArea7)^ := 1;
      FaxClassGetFaxClass22(FaxRArea6, PFields7(FaxRArea7)^.f, PFields8(FaxRArea7)^.f, PFields9(FaxRArea7)^.f, 0);
    end else begin
      DrawFaxDial('Unable to identify modem');
      goto Branch;
    end;
    if (FaxRArea20=1) and (PFields8(FaxRArea7)^.f=0) then begin
      FaxRArea20 := 2;
    end;
    FaxRArea20 := GetFaxClass(FaxRArea6, FaxRArea20);
    if not (FaxRArea20 in [2..3, 5]) then begin
      DrawFaxDial('Failed to set fax class');
      goto Branch;
    end;
    DrawFaxDial('Initializing modem for fax receive...');
    if not GetFaxClass6(FaxRArea6) then begin
      DrawFaxDial('Failed to prepare modem, Status: '+RunApMisc(PortStatus));
      goto Branch;
    end;
    FaxClassSetStatus12(FaxRArea6);
    DrawFaxDial('Waiting for incoming call');
  end;
  DrawFaxDial2;
  UserArea95 := UserArea33;
  WriteAt(13, 15, StrUtilGetStrUtil50(FaxRArea24, 40));
  WriteAt(13, 16, StrUtilGetStrUtil50(FaxRArea28, 40));
  DrawFaxRecv(FaxRArea16);
  RunFaxRecv4(1);
  Value8 := 0;
  StartClock(6);                                                      { Mark the start of the interval. }
  StartClock(7);
  StartClock(8);
  repeat
    FaxRecvCheckStatusModem;
    if (FaxRArea=0) and ((EngArea49>0) and (EngArea49<ElapsedSecs(6))) then begin
      TermScrUpdateTermScr15(0, 0, 0);
    end;
    if FaxRArea17<>0 then begin
      StartClock(6);
    end;
    case FaxRArea17 of
      0: begin
      end;
      1: begin
        Value8 := 1;
      end;
      12: begin
        if (FaxRetryDelay=0) and (FaxRArea=0) then begin
          FaxRArea15 := FaxRecvFindFile2;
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
          FaxRArea32 := not FaxRArea32;
          FaxRArea18 := 0;
          RunFaxRecv5(ord(FaxRArea32));
          FaxRArea13 := FaxRecvFindFile3(PFields(PLongint(FaxRArea6)^)^.f);
          DrawFaxRecv(FaxRArea16);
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
          FaxRArea31 := not FaxRArea31;
          RunFaxPrint9(FaxRArea10, ord(FaxRArea31));
        end;
      end;
      10: begin
        FaxRArea14 := 0;
      end;
      11: begin
        FaxRArea15 := 0;
      end;
    else
      runerror(13);
    end;
    FaxRArea17 := 0;
    if PortStatus=2926 then begin
      Value8 := 1;
    end;
    if (FaxRArea12=1) and ((FaxRArea13>0) and ((Value8=0) and FaxRArea32)) then begin
      FaxRArea16 := FaxRecvFindFile4;
      DrawFaxRecv(FaxRArea16);
      if FaxRArea16Value>0 then begin
        if FaxRArea27=7 then begin
          if FaxTablCloseClose(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16, FaxCArea32+'PRINTFAX.APF') then begin
            ShowFaxConvError(0, 0, FaxCArea32+'FAXPRINT.APF', FaxCArea32+'FAXPRINT', 0);
            if PortResult=0 then begin
              RunExternalProgram('', FaxRArea29, 0, 0, 1);
            end;
          end;
          FaxRArea18 := 0;
          FaxRecvCheckStatus3(FaxRArea16);
          if (FaxRArea23<>0) and (GetFileLock(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16)=0) then begin
            UpdateFileLock(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16);
          end;
          FaxRecvAssignFile2(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16, 'AP$');
          FaxRArea16Value := 0;
          dec(FaxRArea13, 1);
          DrawFaxDial('Waiting for incoming call');
        end else begin
          FaxRetryDelay := 1;
          FaxPrintSetStatus9(pointer(FaxRArea10), FaxRArea11, FaxRArea28, PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16);
          if PortStatus=0 then begin
            FaxRArea18 := 0;
            FaxRecvCheckStatus3(FaxRArea16);
            if (FaxRArea23<>0) and (GetFileLock(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16)=0) then begin
              UpdateFileLock(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16);
            end;
            FaxRecvAssignFile2(PFields(PLongint(FaxRArea6)^)^.f+FaxRArea16, 'AP$');
            FaxRArea16Value := 0;
            dec(FaxRArea13, 1);
            DrawFaxDial('Waiting for incoming call');
          end else begin
            inc(FaxRArea18);
            if FaxRArea18=1 then begin
              FaxRecvCheckStatus3(FaxRArea16);
            end;
            if FaxRArea18>5 then begin
              FaxRArea32 := false;
              RunFaxRecv5(ord(FaxRArea32));
            end;
            FaxRecvCheckStatus;
          end;
        end;
        FaxRetryDelay := 0;
        DrawFaxRecv(FaxRArea16);
        FaxRecvUpdateFaxRecv15;
      end;
      DrawFaxRecv2(2, 0);
    end;
    if (Arg4<>0) and ((FaxRArea=0) and (FaxRetryDelay=0)) then begin
      Value8 := 1;
    end;
  until (Value8<>0) or (HostArea4<>0);
Branch:
  if FaxRArea6<>nil then begin
    if FaxRArea20=5 then begin
      FreeFaxQueue(FaxRArea6);
    end else begin
      FreeFaxClass3(FaxRArea6);
    end;
  end;
  SetFaxRecv(0);
  RunFaxRecv4(0);
  if EngArea24=#1 then begin
    ChangeBaud(EngArea8, ModeArea6);
    RunTermEng7;
    EngArea25 := Num2;
    FidoArea10 := Num3;
    ReportTermEngAddress(1);
  end;
  CloseWindow;
  FreeFaxPrint(FaxRArea10);
end;


procedure FaxRecvUpdateFaxRecv17;
var
  Temp57: byte;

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


procedure RunFaxRecv7(Arg4: TStr79);

begin
  RunExternalProgram('', FaxCArea32+FaxVArea20+' '+Arg4, 1, 0, 1);
end;


procedure FaxRecvUpdateFaxRecv18(Arg13: TStr79; Arg6: TStr79; Arg5: TStr79; Arg4: byte);
var
  Value15: byte;
  Value16: byte;
  Num6: word;
  Temp14: TStr79;
  Value17: byte absolute Temp14;

  function FaxRecvAssignFileSend(Arg18: TStr79): word;
  var
    Num7: word;
    Num8: word;
    Idx2: integer;
    Idx3: integer;
    Temp58: string;
    Temp59: string;
    Temp60: TByteArray256;
    Temp61: TByteArray256;
    Temp62: TByteArray30;
    Num9: word;
    Temp63: TByteArray32;
    Temp64: TByteArray128;
    Temp65: text absolute Temp60;
    Temp66: text absolute Temp61;
    Value18: byte absolute Temp58;
    Temp67: TFields2 absolute Temp58;
    Temp68: TByteArray256 absolute Temp58;
    Temp69: TFields7 absolute Temp59;
    Temp70: TFields3 absolute Temp64;
    Value19: byte absolute Temp59;
    Temp71: TByteArray32 absolute Temp63;
    Temp72: TFields10 absolute Temp64;

  begin
    Num7 := 0;
    Num8 := 0;
    FaxRecvAssignFileSend := 0;
    assign(Temp65, Arg18);                                            { Associate the file with its DOS name. }
    assign(Temp66, FaxCArea32+'COVER.TMP');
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
                  Temp59 := FaxRArea21;
                end;
                #83: begin
                  Temp59 := Arg6;
                end;
                #70: begin
                  Temp59 := FaxRArea34;
                end;
                #82: begin
                  Temp59 := FaxRArea35;
                end;
                #80: begin
                  Temp59 := FaxRArea36;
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
    Temp14 := FaxCArea32+FaxRArea25;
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
      SetuArea12 := RunFaxDial2(Arg13, Arg5, FaxRArea36, FaxRArea34, FaxRArea35, Arg6, Temp14, FaxRArea22);
      if (SetuArea12<>0) and (SetuArea12<>2) then begin
        { Save the screen for the dialogue. }
        OpenWindow(1, ord(ScreenRows), ScreenCols, ScreenRows, ModeArea39, ModeArea39, 0, 0, char(0), '');
        WriteColourAt(2, 1, char(ord(ModeArea39) xor 128), 'Error sending fax, press any key');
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


function ShowFaxRecvPage(var Arg9; var Arg7; var Arg4): boolean;
var
  Value: byte;

begin
  ShowFaxRecvPage := false;
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 2, char(CentreCol+38), char(11), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Send information ');
  UserArea95 := UserArea31;
  ProcessWindows(26, 1, 26, 8, ord(UserArea12));
  WriteAt(26, 0, UserArea8);
  WriteAt(26, 9, UserArea9);
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Send with cover page');
  WriteAt(2, 2, 'Send without cover page');
  WriteAt(2, 3, 'To');
  WriteAt(2, 4, 'Number');
  WriteAt(2, 5, 'From');
  WriteAt(2, 6, 'Subject');
  WriteAt(2, 7, 'Current cover page');
  WriteAt(2, 8, 'Dial Prefix');
  PutCellAttr(3, 1, ModeArea39);
  ColourRect(2, 2, 2, 5, ord(ModeArea39));
  PutCellAttr(3, 6, ModeArea39);
  PutCellAttr(2, 7, ModeArea39);
  PutCellAttr(2, 8, ModeArea39);
  UserArea95 := UserArea33;
  WriteAt(28, 3, FaxRArea35);
  WriteAt(28, 4, FaxRArea36);
  WriteAt(28, 5, FaxRArea34);
  WriteAt(28, 6, string(Arg9));
  WriteAt(28, 7, FaxRArea25);
  WriteAt(28, 8, string(Arg4));
  ProtArea3 := 1;
  Value := 0;
  repeat
    SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    HelpArea := 'Send the fax with a cover page';
    HelpArea2 := 'Send the fax without a cover page';
    HelpArea3 := 'Name of the firm or person to receive the fax';
    HelpArea4 := 'Number to dial';
    HelpArea5 := 'Who is the fax from';
    HelpArea6 := 'Subject used in header/cover page';
    HelpArea7 := 'Which cover page to use';
    HelpArea8 := 'Which dial prefix to use for sending fax';
    PbFiArea2 := 'ESTNFUCD';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    LastKey := PickItem(1, 8, ProtArea3, ord(UserArea34), 1, 24, 1);
    if LastKey=13 then begin
      case ProtArea3 of
        1: begin
          ShowFaxRecvPage := true;
          byte(Arg7) := 1;
          if FaxRArea36Value<>0 then begin
            Value := 1;
          end else begin
            TermKeysUpdateTermKeys19('You must give a fax number!', 1);
          end;
        end;
        2: begin
          ShowFaxRecvPage := true;
          byte(Arg7) := 0;
          if FaxRArea36Value<>0 then begin
            Value := 1;
          end else begin
            TermKeysUpdateTermKeys19('You must give a fax number!', 1);
          end;
        end;
        3: begin
          SetuArea12 := GetTermEng3(28, 3, 30, FaxRArea35);
        end;
        4: begin
          SetuArea12 := GetTermEng3(28, 4, 24, FaxRArea36);
        end;
        5: begin
          SetuArea12 := GetTermEng3(28, 5, 30, FaxRArea34);
        end;
        6: begin
          SetuArea12 := GetTermEng3(28, 6, 40, TStr40(Arg9));
        end;
        7: begin
          UserArea6 := 1;
          SetuArea12 := GetTermEng3(28, 7, 12, FaxRArea25);
          UserArea6 := 0;
          if (FaxRArea25Value<>0) and ConfirmChoice('Edit cover file', 0, 1) then begin
            ReportDialogsEditor(FaxCArea32+FaxRArea25);
          end;
        end;
        8: begin
          SetuArea12 := GetTermEng3(28, 8, 35, TStr40(Arg4));
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until (LastKey=27) or (Value<>0);
  CloseWindow;
  UpdateWindows2;
end;


procedure FaxRecvAssignFileSend2;
var
  Temp73: TByteArray130;
  Temp74: TByteArray1;
  Temp55: TStr40;
  Temp75: TFields2 absolute Temp73;
  Value20: byte absolute Temp73;
  Temp76: TFields14 absolute Temp73;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-5, 4, char(CentreCol+19), char(7), UserArea31, UserArea32, 3, 1, HostArea11, ' Send fax menu ');
  WriteAt(2, 1, 'Quick note');
  WriteAt(2, 2, 'File selector');
  ColourRect(2, 1, 2, 2, ord(ModeArea39));
  HelpArea := 'Fast note';
  HelpArea2 := 'Use file selector to select a file to fax';
  SetHelpTopic('FAXMANAG.HLP', '');
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  UserArea18 := 81;
  ModeArea24 := 70;
  { Check the keyboard input. }
  LastKey := PickItem(1, 2, FaxRArea38, ord(UserArea34), 1, 0, 1);
  CloseWindow;
  if LastKey<>27 then begin
    Temp75.f := FaxVArea2;
    if RunPickCall4(FaxRArea26, FaxRArea35, FaxRArea36, Temp75.f, FileArea15, 1) then begin
      SetDialer(char(Temp75.f), 0);
      if FileArea15=0 then begin
        Temp55 := FaxVArea14;
      end else begin
        Temp55 := CnstArea12View[PFields12(DialArea27View[FileArea15])^.f].a;
      end;
      if ShowFaxRecvPage(PFields13(DialArea27View[FileArea15])^.f, Value20, Temp55) then begin
        if FaxRArea38=1 then begin
          PbFiArea2 := FaxVArea18+'QUICK.TXT';
          if ConfirmChoice('Erase old message', 0, 0) then begin
            assign(Temp76.f, PbFiArea2);                              { Associate the file with its DOS name. }
            erase(Temp76.f);
            NodeArea7 := ioresult;
          end;
          if ReportDialogsEditor(PbFiArea2) then begin
            FaxRecvUpdateFaxRecv18(PbFiArea2, PFields(DialArea27View[FileArea15])^.f, Temp55, Value20);
          end;
        end else if FaxRArea38=2 then begin
          ChangeFileMgr(2);
          if PbFiArea2Ch<>#0 then begin
            FaxRecvUpdateFaxRecv18(PbFiArea2, PFields(DialArea27View[FileArea15])^.f, Temp55, Value20);
          end;
        end;
      end;
    end;
    FileArea15 := -1;
  end;
end;


procedure ConfirmFaxRecvFile;

begin
  ChangeFileMgr(2);
  if PbFiArea2Ch<>#0 then begin
    if RunFaxConv(PbFiArea2) then begin
      PbFiArea := ShowDialogs('Convert fax file to which format', 'PCX', 'DCX (extended PCX)', 0, 1);
      if PbFiArea<>0 then begin
        FidoArea9 := PbFiArea=2;
        ImpoArea := ConfirmChoice('Reduce width with 50% ?', 0, 0);
        ShowFaxConvError(ord(FidoArea9), ord(ImpoArea), PbFiArea2, '', 0);
      end;
    end else begin
      RunFaxConv2(PbFiArea2, 1, ImpoArea3, 0);
    end;
  end;
end;


procedure ReportFaxRecvError;
var
  Temp57: byte;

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


procedure FaxRecvReadBlockPrint(Arg7: TStr79; Arg5: byte; Arg4: byte);
var
  Temp77: TByteArray128;
  Temp78: TByteArray128;
  Num10: word;
  Num5: word;
  Temp79: TByteArray1024;
  Value21: byte;
  Temp80: TStr80;
  Value22: byte;
  ArgView: byte absolute Arg7;
  Temp81: TFields3 absolute Temp77;
  Temp82: TFields3 absolute Temp78;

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
        assign(Temp82, FaxRArea28);
        reset(Temp81, 1);
        rewrite(Temp82, 1);
        repeat
          blockread(Temp81, Temp79, 1024, Num10);
          blockwrite(Temp82, Temp79, Num10, Num5);
        until (Num10=0) or (Num5<>Num10);
        close(Temp81);
        close(Temp82);
        NodeArea7 := ioresult;                                        { Check the file operation. }
        CloseWindow;
        exit;
      end;
      RunFaxConv2(PbFiArea2, 0, ImpoArea3, 0);
      Value21 := 1;
      PbFiArea2 := ImpoArea3;
    end;
    if FaxRArea27=7 then begin
      Temp80 := FaxRArea29;
      Value22 := 0;
      CallArea4 := pos('/DCX', UpdateApmiApmo4(Temp80));              { Locate the text in the string. }
      if CallArea4<>0 then begin
        delete(Temp80, CallArea4, 4);
        Value22 := 1;
      end;
      ShowFaxConvError(1, 0, PbFiArea2, FaxCArea32+'FAXPRINT', 0);
      if PortResult=0 then begin
        RunExternalProgram('', FaxRArea29, 0, 0, 1);
      end;
    end else begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-30, 5, char(CentreCol+30), char(14), UserArea31, UserArea32, 3, 1, HostArea11, ' Printing ');
      LastKey := 0;
      DispatchFaxRecv(FaxRArea27);
      {$I+}writeln(StdOutput, 'Printer: '+GetPrint(FaxRArea27)); {$I-}
      FaxPrintSetStatus(FaxRArea10);
      if PortStatus=0 then begin
        SetFaxPrint5(FaxRArea10, @FaxRecvGetFaxRecv12);
        SetFaxPrint3(FaxRArea10, @FaxRecvReadKeyLine);
        if FaxRArea27>2 then begin
          RunFaxPrint8(FaxRArea10, FaxRArea2);
        end;
        RunFaxPrint6(FaxRArea10, FaxRArea30);
        RunFaxPrint7(FaxRArea10, FaxRArea33);
        RunFaxPrint9(FaxRArea10, ord(FaxRArea31));
        {$I+}writeln(StdOutput); {$I-}
        {$I+}writeln(StdOutput, 'ESC to abort'); {$I-}
        {$I+}write(StdOutput, 'Printing - Page:                          '); {$I-}
        FaxPrintSetStatus9(pointer(FaxRArea10), FaxRArea11, FaxRArea28, PbFiArea2);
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
        FreeFaxPrint(FaxRArea10);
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


procedure FaxRecvAllocBufferFile;
var
  Temp57: TByteArray1;
  Temp49: TStr60;
  Temp83: TByteArray1;
  Temp84: TStr60;
  Flag3: boolean;
  Temp85: TStr8;

begin
  if TermKeysGetTermKeys22(8) then begin
    getmem(FaxRArea7, 188);                                           { Allocate the work area. }
    fillchar(PByte(FaxRArea7)^, 188, 0);
    PFields2(FaxRArea7)^.f := 48;
    Temp85 := PhonArea2;
    if (FidoArea8<>0) and (Temp85<>FaxRArea26) then begin
      PhoneUIClearSave(0);
    end;
    PhonArea2 := FaxRArea26;
    Temp49 := SetuArea91;
    SetuArea91 := FExpand(FaxRArea24);
    Temp84 := ShellDirectory;
    ShellDirectory := FExpand(FaxCArea32);
    Flag3 := FileArea33;
    FileArea33 := false;
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea31, UserArea32, 0, 0, HostArea11, '');
    ProtoMsgUpdateProtoMsg27(0);
    TFaxUpdateTFax2;
    if FaxVArea3=0 then begin
      OpenInit;
    end;
    OpenWindow(4, 6, char(30), char(19), UserArea31, UserArea32, 3, 1, HostArea11, ' Fax manager ');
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
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      ModeArea36 := 19136801;
      ModeArea := 1;
      LastKey := PickItem(1, 12, FaxRArea37, ord(UserArea34), 1, 25, 1);
      if LastKey=292 then begin
        TermKeysUpdateDirectory(FaxCArea32, SwapMode);
      end else if LastKey=289 then begin
        FaxRArea37 := 8;
        LastKey := 13;
      end;
      if LastKey=13 then begin                                        { Check the keyboard input. }
        UpdateWindows;
        case FaxRArea37 of
          1: begin
            FaxRecvUpdateFaxRecv17;
          end;
          2: begin
            SetDialer(char(FaxVArea2), 0);
            if (EngArea8<>nil) and GetMemory(1) then begin
              OpenWindow(CentreCol-30, 4, char(CentreCol+30), char(12), ProtArea11, ProtArea12, 3, 1, ScrArea13,
  ' Forced Receive ');
              {$I+}writeln(StdOutput, ' Waiting for connection, ESC to abort'); {$I-}
              WriteReceive(1, 0);
              TermEngClearBuffer;
              WaitTicks(100);
              TermEngWriteWrite10(ModeArea47, 0);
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
                FaxPickUpdateFaxPick;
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
            ReportDialogsList(DialArea48, 1);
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
        UpdateWindows2;
      end;
    until (LastKey=27) or (HostArea4<>0);
    CloseWindow;
    CloseWindow;
    if FidoArea8<>0 then begin
      PhoneUIClearSave(0);
    end;
    PhonArea2 := Temp85;
    FileArea33 := Flag3;
    SetuArea91 := Temp49;
    ShellDirectory := Temp84;
    freemem(FaxRArea7, 188);                                          { Return the work area to the heap. }
    SetDialer(ImpoArea4, 0);
    ReportDialogsCarrier3(ModeArea40, ModeArea51, 0);
  end;
end;


procedure FaxRecvAllocBufferReceive(Arg4: string);
var
  Value23: byte;

begin
  DgroArea31 := Secs2Tics(FaxVArea15);
  if WordAt(Arg4, 2)='/RECEIVE' then begin
    getmem(FaxRArea7, 188);                                           { Allocate the work area. }
    fillchar(PByte(FaxRArea7)^, 188, 0);
    PFields2(FaxRArea7)^.f := 48;
    FaxRecvUpdateFaxRecv17;
    freemem(FaxRArea7, 188);
    FaxRArea7 := nil;
  end else if WordAt(Arg4, 1)='/PRINT' then begin
    FaxRecvReadBlockPrint(WordAt(Arg4, 2), 0, 0);
  end else if WordAt(Arg4, 1)='/CONVERT' then begin
    PbFiArea2 := WordAt(Arg4, 2);
    if not GetStrUtil8([58, 92], PbFiArea2) then begin
      PbFiArea2 := AddBackslash(FileArea12)+PbFiArea2;
    end;
    if not RunFaxConv(PbFiArea2) then begin
      if not RunFaxConv2(PbFiArea2, 0, PbFiArea2, 0) then begin
      end;
    end else begin
      FidoArea9 := pos('/DCX', Arg4)<>0;                              { Locate the text in the string. }
      ImpoArea := pos('/HALF', Arg4)<>0;
      ShowFaxConvError(ord(FidoArea9), ord(ImpoArea), PbFiArea2, '', 0);
    end;
    WindowsUpdateWindows45;
    RunWindows3;
    PositionWindows2;
    chdir(FileArea12);
    NodeArea7 := ioresult;
    HostArea4 := 1;
  end else if WordAt(Arg4, 2)='/MULTI' then begin
    getmem(FaxRArea7, 188);                                           { Allocate the work area. }
    fillchar(PByte(FaxRArea7)^, 188, 0);
    PFields2(FaxRArea7)^.f := 48;
    FaxCArea29 := copy(WordAt(Arg4, 3), 1, 12);
    FaxCArea28 := copy(WordAt(Arg4, 4), 1, 12);
    if pos('/RESET', Arg4)<>0 then begin
      FaxCoverAssignFileError(FaxCArea28);
    end;
    if SetuArea10=139 then begin
      ShowDialogsConfiguration;
    end else begin
      FaxCoverAssignFile;
    end;
    freemem(FaxRArea7, 188);                                          { Return the work area to the heap. }
    FaxRArea7 := nil;
  end else if WordAt(Arg4, 2)='/SEND' then begin
    getmem(FaxRArea7, 188);
    fillchar(PByte(FaxRArea7)^, 188, 0);
    PFields2(FaxRArea7)^.f := 48;
    if PbSeArea373<>0 then begin
      PhoneUISetSize;
      if FidoArea8<>0 then begin
        PhonArea2 := FaxRArea26;
        FileArea15 := 0;
      end;
    end;
    Value23 := 0;
    PbFiArea2 := WordAt(Arg4, 3);
    if not RunFaxConv(PbFiArea2) then begin
      if not RunFaxConv2(PbFiArea2, 0, PbFiArea2, 1) then begin
        HostArea4 := 6;
        freemem(FaxRArea7, 188);                                      { Return the work area to the heap. }
        exit;
      end;
      Value23 := 1;
    end;
    HostArea4 := RunFaxDial2(PbFiArea2, FaxVArea14, WordAt(Arg4, 4), FaxRArea34, ReplaceChars(WordAt(Arg4, 5), [95], 32),
  ReplaceChars(
    WordAt(Arg4, 6), [95], 32), FaxRArea25, FaxRArea22);
    if Value23<>0 then begin
      SetFaxTabl(PbFiArea2);
    end;
    freemem(FaxRArea7, 188);                                          { Return the work area to the heap. }
    FaxRArea7 := nil;
  end else if WordAt(Arg4, 1)='/FAX' then begin
    FaxRecvAllocBufferFile;
  end else begin
    HostArea4 := 6;
  end;
  LastKey := 65535;
end;

end.
