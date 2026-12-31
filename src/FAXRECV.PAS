{ Fax receive service, Class 2 init. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxRecv;
interface
uses TTypes;
function RunFaxRecv6(Arg: byte): byte;
procedure FaxRecvAllocBufferFile;
procedure FaxRecvAllocBufferReceive(Arg: string);
function TimeFaxRecv2: byte;
function RunFaxRecv2(Arg: word; Arg2: word): TStr79;
function FaxRecvAssignFile(Arg: word; Arg2: word; Arg3: TStr20): byte;
procedure FaxRecvFindFileCall(Arg: longint; Arg2: byte; Arg3: byte);
procedure FaxRecvCheckStatus2(Arg: longint; Arg2: string; Arg3: TStr79; Arg4: byte);
function DrawFaxRecv4(Arg: word; Arg2: word): byte;
function GetFaxRecv(Arg: word; Arg2: word): byte;
function GetFaxRecv2(Arg: word): byte;
function FaxRecvReadKeyLine(Arg: word; Arg2: word): byte;
function FaxRecvReadKey2(Arg: word; Arg2: word): byte;
procedure SetFaxRecv(Arg: byte);
function FaxRecvReadKey: byte;
procedure DrawFaxRecv(Arg: TStr79);
procedure FaxRecvCheckStatus;
procedure RunFaxRecv3(Arg: word);
procedure DrawFaxRecv2(Arg: byte; Arg2: byte);
procedure DispatchFaxRecv(Arg: byte);
function FaxRecvFindFile2: longint;
procedure FaxRecvAssignFile2(Arg: TStr79; Arg2: TStr4);
procedure FaxRecvFindFileName;
procedure DrawFaxRecv3(Arg: string);
procedure FaxRecvCheckStatus3(Arg: TStr79);
procedure RunFaxRecv4(Arg: byte);
procedure RunFaxRecv5(Arg: byte);
procedure FaxRecvCheckStatusModem;
function FaxRecvFindFile3(Arg: string): longint;
function FaxRecvFindFile4: TStr79;
procedure FaxRecvFindFileFiles;
procedure FaxRecvFindFileReceive;
procedure PollFaxRecv;
procedure RunFaxRecv7(Arg: TStr79);
procedure RunFaxRecv8(Arg: TStr79; Arg2: TStr79; Arg3: TStr79; Arg4: byte);
function ShowFaxRecvPage(var Arg; var Arg2): byte;
procedure FaxRecvAssignFileSend2;
procedure ConfirmFaxRecvFile;
procedure ReportFaxRecvError;
procedure FaxRecvReadBlockPrint(Arg: TStr79; Arg2: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, InfoText, PhoneIO, TermUtil, FaxPrint, PickCall,
  FaxSetup, FaxCover, FaxConv, FileLock, FaxDial, FaxQueue, FaxClass, FaxData, TermLogo, Dialer, PhoneBk, TermEng,
  FileMgr, FileUtil, ApCom, ApTimer, WinPick, KeyInput, Windows, MenuFmt, StrUtil, ApMisc, StrCase, OpCrt;
type
TBlock0=TStr40; PField=^TBlock0;
  TFields=record case byte of 0: (Val2: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Addr: pointer); 1: (Buf190: array[0..3] of byte; Addr2: pointer); 2: (Buf191:
  array[0..11]
of byte; Val3: byte); 3: (Buf192: array[0..8] of byte; Val4: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf193: array[0..9] of byte; Num6: word); 1: (Buf194: array[0..11] of byte; Num7:
  word);
2: (Buf195: array[0..41] of byte; Val5: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Buf196: array[0..697] of byte; Val6: byte); 1: (Buf197: array[0..19] of byte;
Num8: word); 2: (Buf198: array[0..195] of byte; Temp: string); 3: (Val7: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Val8: byte) end; PFields5=^TFields5;
var
  FaxDTotalPtr: pointer absolute FaxDTotal;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  BusySpinnerBuffer: array[0..1] of byte absolute BusySpinner;
  FaxRFlag8Count: longint absolute FaxRFlag8;
  FaxRArea2Value: byte absolute FaxRArea2;
  FaxRFlag13View: TStr12 absolute FaxRFlag13;
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag14Buffer: array[0..1] of byte absolute ConfFlag14;
  ConfNumCount: longint absolute ConfNum;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  FileFlag19View: TStr46 absolute FileFlag19;
  FileFlag26View: TStr60 absolute FileFlag26;
  FileArea6Value: byte absolute FileArea6;
  FaxRArea4Value: byte absolute FaxRArea4;
  FaxRArea5Value: byte absolute FaxRArea5;
  FileNum19Value: byte absolute FileNum19;
  CallTotal3Value: byte absolute CallTotal3;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  KeysPosnValue: byte absolute KeysPosn;
  ProgFlagView: TStr80 absolute ProgFlag;
  EngNum6Count: longint absolute EngNum6;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Set fax recv. }
procedure SetFaxRecv(Arg: byte);
begin
  if Arg=FaxRFlag3 then begin
    exit;
  end;
  if (FaxRFlag3<>0) and (Arg=0) then begin
    DrawFaxDial('Disk space available again');
  end else begin
    if (FaxRFlag3=0) and (Arg<>0) then begin
      DrawFaxDial('Out of disk space. Faxes will be refused');
    end;
  end;
  FaxRFlag3 := Arg;
end;
{ Read a normal or extended key. }
function FaxRecvReadKey: byte;
var
  Val9: byte;
  Val10: byte absolute Val9;
begin
  LastKey := ReadKeyCode;
  Val10 := GetWinPick10(LastKey);
  FaxRFlag11 := 0;
  if LastKey=315 then begin
    ShowContextHelp;
  end else begin
    case CountryUpper(Val10) of
      27: begin
        FaxRFlag11 := 1;
        if FaxRFlag2<>0 then begin
          DrawFaxDial('Shutting down...');
        end;
      end;
      68: begin
        FaxRFlag11 := 5;
      end;
      83: begin
        FaxRFlag11 := 12;
      end;
      80: begin
        FaxRFlag11 := 6;
      end;
      84: begin
        FaxRFlag11 := 8;
      end;
      86: begin
        FaxRFlag11 := 3;
      end;
    end;
  end;
  FaxRecvReadKey := Val10;
  while KeyReady<>0 do begin
    Val10 := ReadKeyChar;
  end;
end;
{ Mark the start of the interval. }
function TimeFaxRecv2: byte;
var
  Val9: byte;
  Val10: byte absolute Val9;
begin
  TimeFaxRecv2 := 0;
  if KeyReady<>0 then begin
    Val10 := FaxRecvReadKey;
    TimeFaxRecv2 := byte(Val10=27);
  end;
  if ElapsedSecs(7)>5 then begin
    if TermEngFindFile<>0 then begin
      HostFlag := 249;
      TimeFaxRecv2 := 1;
    end;
    StartClock(7);
  end;
end;
{ Write the text in the active window. }
procedure DrawFaxRecv(Arg: TStr79);
var
  Buf199: array[1..14] of byte;
  Val11: byte absolute Buf199;
  Temp2: TStr12 absolute Buf199;
begin
  UserFlag51 := SetuFlag34;
  WriteAt(70, 15, NumberField(FaxRTotal, 4));
  if FaxRFlag20=0 then begin
    Temp2 := '(Paused)';
  end else begin
    Temp2 := StrCaseCopyText3(Arg);
  end;
  if Val11=0 then begin
    Temp2 := '(Nothing)';
    WriteAt(61, 17, '   ');
    WriteAt(69, 17, '   ');
  end;
  WriteAt(66, 16, PadRight(Temp2, 12));
end;
{ Run fax recv. }
function RunFaxRecv2(Arg: word; Arg2: word): TStr79;
var
  Val9: array[1..2] of byte;
  Num9: word absolute Val9;
  Buf200: array[1..44] of byte;
  Val12: byte absolute Buf200;
  Temp3: TByteArray43 absolute Buf200;
  Buf201: array[1..4] of byte;
  Temp4: TStr2 absolute Buf201;
  Buf202: array[1..4] of byte;
  Temp5: TStr2 absolute Buf202;
  Buf203: array[1..6] of byte;
  Buf204: array[0..1] of byte absolute Buf203;
  Temp6: TStr4 absolute Buf203;
  Buf205: array[1..256] of byte;
  Temp7: string absolute Buf205;
  Buf206: array[1..2] of byte;
  Num10: word absolute Buf206;
  Buf207: array[1..2] of byte;
  Temp8: word absolute Buf207;
  Buf208: array[1..2] of byte;
  Temp9: word absolute Buf208;
  Buf209: array[1..2] of byte;
  Num11: word absolute Buf209;
  { Read the system date. }
  procedure FaxRecvFindFile(Temp10: word);
  var
    Buf210: array[1..6] of byte;
    Buf211: array[0..1] of byte absolute Buf210;
    Temp11: TStr4 absolute Buf210;
    Buf212: array[1..2] of byte;
    Num12: word absolute Buf212;
  begin
    str(Temp10: 4, Temp11);
    for Num12 := 1 to 4 do begin
      if Buf211[Num12]=32 then begin
        Buf211[Num12] := 48;
      end;
    end;
    Temp7 := Temp6+Temp11;
  end;
begin
  getdate(Num10, Temp8, Temp9, Num11);
  str(Temp8: 2, Temp4);
  str(Temp9: 2, Temp5);
  Temp6 := Temp4+Temp5;
  for Num9 := 1 to 4 do begin
    if Buf204[Num9]=32 then begin
      Buf204[Num9] := 48;
    end;
  end;
  fillchar(Val12, 43, 0);
  Num9 := 0;
  repeat
    inc(Num9);
    FaxRecvFindFile(Num9);
    findfirst(FaxRArea4+Temp7+'.*', 63, SearchRec(Temp3));              { Start the directory search. }
  until (DosStatus<>0) or (Num9=999);
  if (Num9<=999) and (DosStatus<>0) then begin
    RunFaxRecv2 := FaxRArea4+Temp7+'.'+FaxRArea;
  end else begin
    SetPortStatus(4);
    RunFaxRecv2 := 'NONAME.'+FaxRArea;
  end;
end;
{ Fold the text to upper case. }
function FaxRecvAssignFile(Arg: word; Arg2: word; Arg3: TStr20): byte;
var
  Buf213: array[1..256] of byte;
  Temp12: text absolute Buf213;
  Buf214: array[1..80] of byte;
  Val13: byte;
  Val14: byte absolute Val13;
  Val15: byte;
  Val16: byte absolute Val15;
  Temp13: TStr80 absolute Val15;
  Val17: byte;
  Val18: byte absolute Val17;
  Val19: byte;
  Val20: byte absolute Val19;
begin
  FaxRecvAssignFile := 1;
  if FaxRFlag3<>0 then begin
    FaxRecvAssignFile := 0;
  end else begin
    if (FaxSFlag8=0) or (StarFlag16=3) then begin
    end else begin
      assign(Temp12, FaxCArea5+'INCOMING.CTL');
      reset(Temp12);
      if ioresult=0 then begin
        Val18 := 0;
        Val20 := 0;
        Arg3 := UpperString(Arg3);
        {$I+}while (byte(eof(Temp12)))=0 do begin{$I-}
          {$I+}readln(Temp12, Temp13); {$I-}
          if (Val16<>0) and (Val14<>37) then begin
            Temp13 := UpperString(Temp13);
            if pos('$ALLOW', Temp13)<>0 then begin
              Val18 := 1;
            end;
            if pos(Temp13, Arg3)<>0 then begin
              Val20 := 1;
            end;
          end;
        end;
        close(Temp12);
        if Val18<>0 then begin
          FaxRecvAssignFile := Val20;
          if Val20=0 then begin
            RunTermEng3('Rejected caller '+Arg3);
          end else begin
            RunTermEng3('Station ID: '+Arg3);
          end;
        end else begin
          FaxRecvAssignFile := byte(Val20=0);
          if Val20<>0 then begin
            RunTermEng3('Rejected caller '+Arg3);
          end else begin
            RunTermEng3('Station ID: '+Arg3);
          end;
        end;
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxRecvCheckStatus;
var
  Val9: array[1..2] of byte;
  Num9: word absolute Val9;
begin
  Num9 := PortStatus;
  if (Num9<>FaxRNum) and (Num9<>0) then begin
    DrawFaxDial(RunApMisc(Num9));
  end;
end;
{ Run fax recv. }
procedure RunFaxRecv3(Arg: word);
begin
  if (Arg=101) or (Arg=160) then begin
    SetFaxRecv(1);
  end;
end;
{ Write the text in the active window. }
procedure DrawFaxRecv2(Arg: byte; Arg2: byte);
begin
  UserFlag51 := SetuFlag34;
  case Arg of
    1: begin
      if Arg2<>0 then begin
        WriteAt(78, 9, chr(BusySpinnerBuffer[FaxRFlag6]));
        FaxRFlag6 := (FaxRFlag6 + 1) mod 4;
      end else begin
        WriteAt(78, 9, ' ');
        FaxRFlag6 := 0;
      end;
    end;
    2: begin
      if Arg2<>0 then begin
        WriteAt(78, 17, chr(BusySpinnerBuffer[FaxRFlag7]));
        FaxRFlag7 := (FaxRFlag7 + 1) mod 4;
      end else begin
        WriteAt(78, 17, ' ');
        FaxRFlag7 := 0;
      end;
    end;
  end;
end;
{ Mark the start of the interval. }
procedure FaxRecvFindFileCall(Arg: longint; Arg2: byte; Arg3: byte);
var
  Buf215: array[1..4] of byte;
  Total8: longint absolute Buf215;
  Val21: array[1..2] of byte;
  Val22: byte absolute Val21;
  Buf216: array[1..2] of byte;
  Val23: byte absolute Buf216;
  Num13: word absolute Buf216;
  Buf217: array[1..4] of byte;
  Val24: byte absolute Buf217;
  Total9: longint absolute Buf217;
  Buf218: array[1..4] of byte;
  Val25: byte absolute Buf218;
  Buf219: array[1..2] of byte;
  Num14: word absolute Buf219;
  Val26: byte;
  Val27: byte absolute Val26;
  Val28: byte;
  Val29: byte absolute Val28;
  Buf220: array[1..14] of byte;
  Temp14: string absolute Buf220;
  Buf221: array[1..30] of byte;
  Temp15: TByteArray43 absolute Buf221;
begin
  Total8 := 0;
  Num14 := GetFaxData5(pointer(Arg));
  case Num14 of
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
      if FaxRFlag14=4 then begin
        SetFaxQueue2(pointer(Arg), Val22, Val23, Val24, Val25);
      end else begin
        SetFaxClass5(pointer(Arg), Val22, Val23, Val24, Val25);
      end;
      WriteColourAt(68, 8, SetuFlag34, PadRight(LongStr(Num13), 8));
      WriteAt(68, 9, PadRight(LongStr(Total9), 8));
      if ElapsedSecs(1)>0 then begin
        WriteAt(68, 10, PadRight(LongStr(Total9 div ElapsedSecs(1)), 8));
      end;
      WriteAt(68, 11, copy(GetMenuFmt(1), 4, 5));
      FaxRFlag13View := StrCaseCopyText3(GetFaxData4(pointer(Arg)));
      WriteAt(21, 13, PadRight(FaxRFlag13View, 12));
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
      StartClock(1);                                                    { Mark the start of the interval. }
      DrawFaxDial('Getting connection params');
      SetFaxClass6(pointer(Arg), CallTotal3Value, Val27, Val29);
      WriteColourAt(21, 8, SetuFlag34, LongStr(CallTotal3)+'  ');
      WriteAt(21, 10, OnOff(Val29));
      WriteAt(21, 11, OnOff(Val27));
    end;
    41: begin
      DrawFaxDial('Got called-station ID');
      WriteColourAt(21, 9, SetuFlag34, PadRight(copy(TrimLeft(GetFaxClass3(pointer(Arg))), 1, 26), 26));
    end;
  end;
  if (PortStatus div 10000)=0 then begin
    RunFaxRecv3(PortStatus mod 10000);
  end;
  if Arg2<>0 then begin
    FaxRFlag13 := 0;
    WriteColourAt(68, 8, SetuFlag33, '        ');
    WriteAt(68, 9, '        ');
    WriteAt(21, 9, PadRight('', 26));
    FaxRFlag4 := 1;
    DrawFaxRecv2(1, 1);
  end else begin
    if Arg3<>0 then begin
      WriteColourAt(21, 12, SetuFlag34, LongStr(FaxRTotal2));
      FaxRFlag4 := 0;
      DrawFaxDial('Waiting for incoming call');
      DrawFaxRecv2(1, 0);
      if (FaxRFlag20=0) and (FileFlag31<>0) and (FileArea6Value<>0) then begin
        findfirst(FaxRArea4+'*.AP?', 32, SearchRec(Temp15));            { Start the directory search. }
        while DosStatus=0 do begin
          if InitFileLock(FaxRArea4+Temp14)=0 then begin
            ReadLockInfo(FaxRArea4+Temp14);
          end;
          findnext(SearchRec(Temp15));
        end;
      end;
    end else begin
      if FaxRTotal<>Total8 then begin
        DrawFaxRecv(FaxRArea2);
        Total8 := FaxRTotal;
      end;
      DrawFaxRecv2(1, 1);
    end;
  end;
  FaxRecvCheckStatus;
end;
{ Dispatch fax recv. }
procedure DispatchFaxRecv(Arg: byte);
begin
  FaxRFlag := 0;
  case Arg of
    1: begin
      FaxRFlag9 := 0;
    end;
    2: begin
      FaxRFlag9 := 1;
    end;
    3: begin
      FaxRFlag9 := 2;
    end;
    4: begin
      FaxRFlag9 := 3;
    end;
    5: begin
      FaxRFlag9 := 2;
      FaxRFlag := 1;
    end;
    6: begin
      FaxRFlag9 := 3;
      FaxRFlag := 1;
    end;
  end;
end;
{ Start the directory search. }
function FaxRecvFindFile2: longint;
var
  Buf216: array[1..4] of byte;
  Total10: longint absolute Buf216;
  Buf222: array[1..2] of byte;
  Idx: integer absolute Buf222;
  Num15: word absolute Buf222;
  Buf223: array[1..14] of byte;
  Temp16: string absolute Buf223;
  Buf202: array[1..30] of byte;
  Val30: byte absolute Buf202;
  Temp17: TByteArray43 absolute Buf202;
begin
  FaxRecvFindFile2 := 0;
  fillchar(Val30, 43, 0);
  findfirst(FaxRArea4+'*.'+'(#)', 63, SearchRec(Temp17));
  if DosStatus=0 then begin
    val(FaxConvCopyText(Temp16), Total10, Idx);
    if Num15<>0 then begin
      Total10 := 0;
    end;
    FaxRecvFindFile2 := Total10;
  end;
end;
{ Check the file operation. }
procedure FaxRecvAssignFile2(Arg: TStr79; Arg2: TStr4);
var
  Buf224: array[1..128] of byte;
  Temp18: file absolute Buf224;
  Buf225: array[1..68] of byte;
  Temp19: string absolute Buf225;
  Temp20: TStr67 absolute Buf225;
  Buf226: array[1..10] of byte;
  Temp21: string absolute Buf226;
  Temp22: TStr8 absolute Buf226;
  Buf227: array[1..6] of byte;
  Temp23: TStr4 absolute Buf227;
begin
  fsplit(Arg, Temp20, Temp22, Temp23);
  assign(Temp18, Arg);
  rename(Temp18, Temp19+Temp21+'.'+Arg2);
  if ioresult<>0 then begin
  end;
end;
{ Start the directory search. }
procedure FaxRecvFindFileName;
var
  Buf228: array[1..256] of byte;
  Temp24: file absolute Buf228;
  Temp25: text absolute Buf228;
  Buf229: array[1..4] of byte;
  Temp26: longint absolute Buf229;
  Buf230: array[1..2] of byte;
  Idx2: integer absolute Buf230;
  Buf231: array[1..80] of byte;
  Buf232: array[0..1] of byte absolute Buf231;
  Val31: byte absolute Buf231;
  Temp27: TStr79 absolute Buf231;
  Val32: byte;
  Val33: byte absolute Val32;
  Buf233: array[1..13] of byte;
  Val34: byte absolute Buf233;
  Temp28: string absolute Buf233;
  Buf234: array[1..30] of byte;
  Val35: byte absolute Buf234;
  Temp29: TByteArray43 absolute Buf234;
begin
  inc(FaxRTotal2, 1);
  inc(FaxRTotal3, 1);
  inc(FaxRTotal, 1);
  fillchar(Val35, 43, 0);
  findfirst(FaxRArea4+'*.'+'(#)', 63, SearchRec(Temp29));               { Start the directory search. }
  if DosStatus=0 then begin
    Temp26 := 0;
    Val33 := pos('.', Temp28);
    if Val33=0 then begin
      Val33 := Val34;
    end else begin
      dec(Val33);
    end;
    val(copy(Temp28, 1, Val33), Temp26, Idx2);
    inc(Temp26, 1);
    str(Temp26: 8, Temp27);
    for Val33 := 1 to Val31 do begin
      if Buf232[Val33]=32 then begin
        Buf232[Val33] := 48;
      end;
    end;
    assign(Temp25, FaxRArea4+Temp28);
    rename(Temp24, FaxRArea4+Temp27+'.'+'(#)');
    if ioresult<>0 then begin
    end;
  end else begin
    assign(Temp25, FaxRArea4+'00000001.'+'(#)');
    rewrite(Temp25);
    if ioresult=0 then begin
      {$I+}writeln(Temp25, 'The name of this file indicates the total number'); {$I-}
      {$I+}writeln(Temp25, 'of faxes received and stored in this directory.'); {$I-}
      {$I+}close(Temp25); {$I-}
    end;
    if ioresult<>0 then begin
    end;
  end;
end;
{ Display the text with its screen attribute. }
procedure DrawFaxRecv3(Arg: string);
begin
  WriteColourAt(13, 17, SetuFlag34, PadRight(copy(Arg, 1, 40), 40));
  RunTermEng3(Arg);
end;
{ Check the result of the port operation. }
procedure FaxRecvCheckStatus2(Arg: longint; Arg2: string; Arg3: TStr79; Arg4: byte);
begin
  with PFields(pointer(Arg))^ do begin
    case Arg4 of
      3: begin
        DrawFaxRecv3('StartReceive '+Arg3+'  Remote ID: '+Arg2);
      end;
      4: begin
        DrawFaxRecv3('EndReceive ');
        FaxRecvFindFileName;
      end;
      6: begin
        DrawFaxRecv3('FailReceive ('+RunApMisc(PortStatus)+')');
        FaxRecvAssignFile2(FaxRArea4+Arg3, 'AP!');
      end;
      5: begin
        DrawFaxRecv3('SkipReceive ('+RunApMisc(PortStatus)+')');
      end;
      else begin
        DrawFaxRecv3('UnkStatus ('+RunApMisc(PortStatus)+')');
      end;
    end;
  end;
end;
{ Check the result of the port operation. }
procedure FaxRecvCheckStatus3(Arg: TStr79);
begin
  if PortStatus=0 then begin
    DrawFaxRecv3('PrintFax '+Arg);
  end else begin
    DrawFaxRecv3('PrintFail ('+RunApMisc(PortStatus)+'): '+Arg);
  end;
end;
{ Run fax recv. }
procedure RunFaxRecv4(Arg: byte);
begin
  if Arg<>0 then begin
    DrawFaxRecv3('Fax started ');
  end else begin
    DrawFaxRecv3('Fax ended');
  end;
end;
{ Run fax recv. }
procedure RunFaxRecv5(Arg: byte);
begin
  if Arg=0 then begin
    DrawFaxRecv3('PrintPaused ');
  end else begin
    DrawFaxRecv3('PrintResumed ');
  end;
end;
{ Check the result of the port operation. }
procedure FaxRecvCheckStatusModem;
var
  Val9: array[1..2] of byte;
  Idx3: integer absolute Val9;
  Val36: byte;
  Val37: byte absolute Val36;
begin
  if FaxRFlag14=4 then begin
    repeat
      FaxRFlag10 := FaxQueueSetStatus12(FaxRAddr);
    until FaxRFlag10<>2;
  end else begin
    repeat
      FaxRFlag10 := RunFaxClass12(FaxRAddr);
    until FaxRFlag10<>2;
  end;
  if (FaxRFlag10=3) and (FaxRFlag11<>1) then begin
    if FaxRFlag13<>0 then begin
      FaxRecvAssignFile2(FaxRArea4+FaxRFlag13View, 'AP!');
    end;
    Idx3 := 0;
    repeat
      inc(Idx3);
      Val37 := GetFaxClass6(FaxRAddr);
    until (Val37<>0) or (KeyReady<>0) or (HostFlag<>0) or (Idx3>5);
    if Val37=0 then begin
      DrawFaxDial('Failed to reset modem, Status: '+RunApMisc(PortStatus));
    end;
    FaxClassSetStatus12(FaxRAddr);
  end;
end;
{ Write the text in the active window. }
function DrawFaxRecv4(Arg: word; Arg2: word): byte;
begin
  DrawFaxRecv4 := 0;
  UserFlag51 := SetuFlag34;
  WriteAt(61, 17, NumberField(Arg, 3));
  WriteAt(69, 17, '   ');
  if (Arg2>0) and (Arg2>=Arg) then begin
    WriteAt(69, 17, NumberField(Arg2, 3));
  end else begin
    WriteAt(69, 17, '???');
  end;
end;
{ Get fax recv. }
function GetFaxRecv(Arg: word; Arg2: word): byte;
begin
  GetFaxRecv := 0;
  DrawFaxRecv2(2, 1);
end;
{ Get fax recv. }
function GetFaxRecv2(Arg: word): byte;
begin
  GetFaxRecv2 := 0;
  FaxRecvCheckStatusModem;
end;
{ Start the directory search. }
function FaxRecvFindFile3(Arg: string): longint;
var
  Buf235: array[1..44] of byte;
  Val38: byte absolute Buf235;
  Temp30: TByteArray43 absolute Buf235;
  Buf236: array[1..4] of byte;
  Total11: longint absolute Buf236;
begin
  FaxRecvFindFile3 := 0;
  Total11 := 0;
  fillchar(Val38, 43, 0);
  findfirst(AddBackslash(Arg)+'*.'+FaxRArea, 63, SearchRec(Temp30));
  while DosStatus=0 do begin
    inc(Total11, 1);
    findnext(SearchRec(Temp30));
  end;
  FaxRecvFindFile3 := Total11;
end;
{ Start the directory search. }
function FaxRecvFindFile4: TStr79;
var
  Buf237: array[1..22] of byte;
  Total12: longint absolute Buf237;
  Buf238: array[1..22] of byte;
  Val39: byte absolute Buf238;
  Temp31: TByteArray43 absolute Buf238;
  Buf239: array[1..14] of byte;
  Temp32: string absolute Buf239;
  Buf240: array[1..8] of byte;
  Total13: longint absolute Buf240;
  Buf241: array[1..22] of byte;
  Temp33: TByteArray43 absolute Buf241;
begin
  FaxRecvFindFile4 := '';
  fillchar(Val39, 43, 0);
  findfirst(FaxRArea4+'*.'+FaxRArea, 63, SearchRec(Temp31));
  if DosStatus<>0 then begin
    exit;
  end;
  Temp33 := Temp31;
  while DosStatus=0 do begin
    findnext(SearchRec(Temp31));
    if (DosStatus=0) and (Total12<Total13) then begin
      Temp33 := Temp31;
    end;
  end;
  FaxRecvFindFile4 := Temp32;
end;
{ Start the directory search. }
procedure FaxRecvFindFileFiles;
var
  Buf242: array[1..128] of byte;
  Temp34: file absolute Buf242;
  Buf243: array[1..14] of byte;
  Temp35: string absolute Buf243;
  Buf244: array[1..30] of byte;
  Val40: byte absolute Buf244;
  Temp36: TByteArray43 absolute Buf244;
begin
  if (ConfirmChoice('Delete all printed fax files (Y/N)?', 0, 0))<>0 then begin
    fillchar(Val40, 43, 0);
    findfirst(FaxRArea4+'*.'+'AP$', 63, SearchRec(Temp36));
    while DosStatus=0 do begin
      assign(Temp34, FaxRArea4+Temp35);
      erase(Temp34);
      if ioresult<>0 then begin
      end;
      findnext(SearchRec(Temp36));
    end;
  end;
end;
{ Start the directory search. }
procedure FaxRecvFindFileReceive;
var
  Buf242: array[1..128] of byte;
  Temp34: file absolute Buf242;
  Buf243: array[1..14] of byte;
  Temp35: string absolute Buf243;
  Buf244: array[1..30] of byte;
  Val40: byte absolute Buf244;
  Temp36: TByteArray43 absolute Buf244;
begin
  if (ConfirmChoice('Delete "Receive Failed" fax files (Y/N)?', 0, 1))<>0 then begin
    fillchar(Val40, 43, 0);
    findfirst(FaxRArea4+'*.'+'AP!', 63, SearchRec(Temp36));
    while DosStatus=0 do begin
      assign(Temp34, FaxRArea4+Temp35);
      erase(Temp34);
      if ioresult<>0 then begin
      end;
      findnext(SearchRec(Temp36));
    end;
  end;
end;
{ Run fax recv. }
function RunFaxRecv6(Arg: byte): byte;
var
  Buf215: array[1..3] of byte;
  Idx4: integer absolute Buf215;
  Val41: byte;
  Val42: byte absolute Val41;
  Val21: byte;
  Val22: byte absolute Val21;
  Buf216: array[1..2] of byte;
  Num13: word absolute Buf216;
  Buf222: array[1..2] of byte;
  Num15: word absolute Buf222; label Branch;
  { Mark the start of the interval. }
  procedure DrawFaxRecvModem;
  begin
    SetFaxData8(FaxRAddr, @RunFaxRecv2);
    SetFaxData2(FaxRAddr, @FaxRecvFindFileCall);
    SetFaxData7(FaxRAddr, @FaxRecvCheckStatus2);
    SetFaxData9(FaxRAddr, @FaxRecvAssignFile);
    if FaxRArea4Value<>0 then begin
      SetFaxData6(FaxRAddr, FaxRArea4);
    end;
    SetFaxClass(FaxRAddr, FaxSArea);
    SetFaxClass10(FaxRAddr, FaxSFlag5);
    SetFaxClass4(FaxRAddr, FaxSTotal, FaxSFlag4);
  end;
begin
  RunFaxRecv6 := 0;
  DispatchFaxRecv(FaxRFlag17);
  FaxPrintSetStatus(FaxRFlag8);
  if PortStatus<>0 then begin
    ShowErrorMessage('Failed to initialize print data', 1);
  end;
  SetFaxPrint5(FaxRFlag8, @DrawFaxRecv4);
  SetFaxPrint3(FaxRFlag8, @GetFaxRecv);
  SetFaxPrint4(FaxRFlag8, @GetFaxRecv2);
  if FaxRFlag17>2 then begin
    RunFaxPrint8(FaxRFlag8, FaxRFlag);
  end;
  RunFaxPrint6(FaxRFlag8, FaxRFlag18);
  RunFaxPrint7(FaxRFlag8, FaxRFlag21);
  RunFaxPrint9(FaxRFlag8, FaxRFlag19);
  FaxRFlag11 := 0;
  FaxRTotal := 0;
  FaxRTotal2 := 0;
  FaxRArea2Value := 0;
  FaxRFlag12 := 0;
  ShowFaxDialPage(0);
  FaxRTotal := FaxRecvFindFile3(FaxRArea4);
  FaxRTotal3 := FaxRecvFindFile2;
  SetApCom6(EngTotalPtr, @TimeFaxRecv2);
  Num13 := EngNum6;
  Num15 := FidoNum7;
  FaxRFlag14 := FaxSFlag3;
  if (Arg=0) and (FaxRFlag14=4) then begin
    FaxQueueSetStatus(FaxRAddrValue, FaxRArea3);
    if FaxRAddrCount=0 then begin
      DrawFaxDial('Could not initialize CAS, falling back ('+LongStr(PortStatus)+')');
      ScanMenuFmt(80);
      FaxRFlag14 := 1;
    end else begin
      DrawFaxRecvModem;
      SetFaxQueue(FaxRAddr, @TimeFaxRecv2);
      SetFaxData2(FaxRAddr, @FaxRecvFindFileCall);
      SetFaxData7(FaxRAddr, @FaxRecvCheckStatus2);
      FileNum19 := 1;
      FaxQueueSetStatus6(FaxRAddr, FileNum19Value, 1);
      FaxRArea := 'DCX';
      FaxQueueSetStatus6(FaxRAddr, FileNum19Value, 1);
    end;
  end;
  if FaxRFlag14<>4 then begin
    DrawFaxDial('Initializing fax settings...');
    SetDialer(FaxSFlag, 0);
    if EngFlag40=1 then begin
      if ConfTotal5>19200 then begin
        ChangeBaud(EngTotalPtr, 19200);
      end;
      RunTermEng7;
      EngNum6Count := 134225920;
      ReportTermEngAddress(1);
      SetApCom6(EngTotalPtr, @TimeFaxRecv2);
    end;
    FaxRAddrCount := 0;
    FaxClassSetStatus9(FaxRAddrValue, FaxRArea3, EngTotal);
    SetFaxClass11(FaxRAddr, 1);
    if FaxRAddrCount=0 then begin
      DrawFaxDial('Failed to Initialize fax settings');
      goto Branch;
    end;
    DrawFaxRecvModem;
  end;
  if Arg<>0 then begin
    FaxRFlag14 := GetFaxClass(FaxRAddr, FaxSFlag2);
    DrawFaxDial('Starting fax retrieve at once...');
    with PFields2(FaxRAddr)^ do begin
      with PFields3(Addr)^ do begin
        with PFields4(Addr2)^ do begin
          with PFields5(EngTotalPtr)^ do begin
            SetFaxClass12(FaxRAddr, 1);
            FaxRFlag4 := 1;
            NewTimerSecs(Val6, Num8);
            SetPortStatus(0);
            Num6 := 0;
            POctetAt108(EngTotal)^.v := 1;
            Val3 := 1;
            FaxRFlag10 := RunFaxClass12(FaxRAddr);
            Val3 := 3;
            FaxRFlag10 := RunFaxClass12(FaxRAddr);
            FaxRFlag10 := RunFaxClass12(FaxRAddr);
            Temp := 'RING';
            Val4 := 1;
            RunFaxData(FaxRAddr, 1, 0);
            NewTimerSecs(Val6, Num8);
            Num7 := 22;
            Val7 := 1;
            if Val5=2 then begin
              Val3 := 8;
            end else begin
              Val3 := 17;
            end;
            Temp := '+FCON';
          end;
        end;
      end;
    end;
  end else begin
    if FaxSFlag9<>0 then begin
      SetFaxClass2(FaxRAddr, 2400, 0);
    end;
    if (POctetAt03(FaxDTotal)^)=0 then begin
      DrawFaxDial('Retrieving modem information...');
      Idx4 := 0;
      repeat
        inc(Idx4);
        Val42 := FaxClassCopyText2(FaxRAddr, POctetAt1(FaxDTotal)^.v, PText60At2(FaxDTotal)^.v, PText60At63(FaxDTotal)^.v,
  PText60At124(FaxDTotal)^.v, 1);
      until (Val42<>0) or (Idx4>5) or (FaxRFlag11=1);
      if Val42<>0 then begin
        POctetAt03(FaxDTotal)^ := 1;
      end else begin
        DrawFaxDial('Unable to identify modem');
        goto Branch;
      end;
    end;
    if (POctetAt1(FaxDTotal)^.v)<>50 then begin
      FaxRFlag14 := 2;
    end;
    FaxRFlag14 := GetFaxClass(FaxRAddr, FaxRFlag14);
    if not (FaxRFlag14 in [2..4]) then begin
      DrawFaxDial('Failed to set fax class');
      goto Branch;
    end;
    DrawFaxDial('Initializing modem for fax receive...');
    if GetFaxClass6(FaxRAddr)=0 then begin
      DrawFaxDial('Failed to prepare modem, Status: '+RunApMisc(PortStatus));
      goto Branch;
    end;
    FaxClassSetStatus12(FaxRAddr);
    DrawFaxDial('Waiting for incoming call');
  end;
  DrawFaxDial2;
  UserFlag51 := SetuFlag34;
  WriteAt(13, 15, copy(FaxRArea4, 1, 40));
  WriteAt(13, 16, copy(FaxRArea7, 1, 40));
  DrawFaxRecv(FaxRArea2);
  RunFaxRecv4(1);
  Val22 := 0;
  StartClock(7);                                                        { Mark the start of the interval. }
  StartClock(8);
  repeat
    FaxRecvCheckStatusModem;
    if FaxRFlag11<>0 then begin
      StartClock(6);
    end;
    if FaxRFlag11=2 then begin
    end;
    case FaxRFlag11 of
      0: begin
      end;
      1: begin
        Val22 := 1;
      end;
      12: begin
        if (FaxRFlag5=0) and (FaxRFlag4=0) then begin
          FaxRTotal3 := FaxRecvFindFile2;
        end;
      end;
      6: begin
        if (FaxRFlag5=0) and (FaxRFlag4=0) then begin
          FaxRecvFindFileFiles;
        end;
      end;
      7: begin
        if (FaxRFlag5=0) and (FaxRFlag4=0) then begin
          FaxRecvFindFileReceive;
        end;
      end;
      8: begin
        if FaxRFlag5=0 then begin
          FaxRFlag20 := byte(FaxRFlag20=0);
          FaxRFlag12 := 0;
          RunFaxRecv5(FaxRFlag20);
          FaxRTotal := FaxRecvFindFile3(FaxRArea4);
          DrawFaxRecv(FaxRArea2);
        end;
      end;
      3: begin
        if (FaxRFlag4=0) and (FaxRFlag5=0) then begin
        end;
      end;
      4: begin
        if (FaxRFlag4=0) and (FaxRFlag5=0) then begin
        end;
      end;
      5: begin
        if (FaxRFlag5=0) and (FaxRFlag4=0) then begin
        end;
      end;
      9: begin
        if FaxRFlag5=0 then begin
          FaxRFlag19 := byte(FaxRFlag19=0);
          RunFaxPrint9(FaxRFlag8, FaxRFlag19);
        end;
      end;
      10: begin
        FaxRTotal2 := 0;
      end;
      11: begin
        FaxRTotal3 := 0;
      end;
      else begin
        runerror(13);
      end;
    end;
    FaxRFlag11 := 0;
    if PortStatus=2926 then begin
      Val22 := 1;
    end;
    if (FaxRFlag10=1) and (FaxRTotal>0) and (Val22=0) and (FaxRFlag20<>0) then begin
      FaxRArea2 := FaxRecvFindFile4;
      DrawFaxRecv(FaxRArea2);
      if FaxRArea2Value>0 then begin
        FaxRFlag5 := 1;
        FaxPrintSetStatus9(FaxRFlag8Count, FaxRFlag9, FaxRArea7, FaxRArea4+FaxRArea2);
        if PortStatus=0 then begin
          FaxRFlag12 := 0;
          FaxRecvCheckStatus3(FaxRArea2);
          FaxRecvAssignFile2(FaxRArea4+FaxRArea2, 'AP$');
          FaxRArea2Value := 0;
          dec(FaxRTotal, 1);
          DrawFaxDial('Waiting for incoming call');
        end else begin
          inc(FaxRFlag12);
          if FaxRFlag12=1 then begin
            FaxRecvCheckStatus3(FaxRArea2);
          end;
          if FaxRFlag12>5 then begin
            FaxRFlag20 := 0;
            RunFaxRecv5(FaxRFlag20);
          end;
          FaxRecvCheckStatus;
        end;
        if InitFileLock(FaxRArea4+FaxRArea2)=0 then begin
          ReadLockInfo(FaxRArea4+FaxRArea2);
        end;
        FaxRFlag5 := 0;
        DrawFaxRecv(FaxRArea2);
      end;
      DrawFaxRecv2(2, 0);
    end;
    if (Arg<>0) and (FaxRFlag4=0) and (FaxRFlag5=0) then begin
      Val22 := 1;
    end;
  until (Val22<>0) or (HostFlag<>0);
  Branch: ;
  if FaxRAddrCount<>0 then begin
    if FaxRFlag14=4 then begin
      FreeFaxQueue(FaxRAddrValue);
    end else begin
      FreeFaxClass3(FaxRAddrValue);
    end;
  end;
  SetFaxRecv(0);
  RunFaxRecv4(0);
  if EngFlag40=1 then begin
    ChangeBaud(EngTotalPtr, ConfTotal5);
    RunTermEng7;
    EngNum6 := Num13;
    FidoNum7 := Num15;
    ReportTermEngAddress(1);
  end;
  CloseWindow;
  FreeFaxPrint(FaxRFlag8);
end;
{ Poll fax recv. }
procedure PollFaxRecv;
var
  Val43: byte;
  Val44: byte absolute Val43;
begin
  repeat
    Val44 := RunFaxRecv6(0);
    if Val44<>0 then begin
      StartTone(1000);
      Delay(1000);
      StopTone;
    end;
  until Val44=0;
end;
{ Run fax recv. }
procedure RunFaxRecv7(Arg: TStr79);
begin
  RunExternalProgram(FaxCArea5+'FAXSHOW.EXE', Arg, 1, 0, 1);
end;
{ Run fax recv. }
procedure RunFaxRecv8(Arg: TStr79; Arg2: TStr79; Arg3: TStr79; Arg4: byte);
var
  Val45: byte;
  Val46: byte absolute Val45;
  Val47: byte;
  Val48: byte absolute Val47;
  Buf245: array[1..2] of byte;
  Num16: word absolute Buf245;
  Buf209: array[1..80] of byte;
  Val49: byte absolute Buf209;
  Temp37: TStr79 absolute Buf209;
  { Save the screen for the dialogue. }
  function FaxRecvAssignFileSend(Temp10: TStr79): word;
  var
    Buf246: array[1..2] of byte;
    Num17: word absolute Buf246;
    Buf247: array[1..2] of byte;
    Num18: word absolute Buf247;
    Buf248: array[1..2] of byte;
    Idx5: integer absolute Buf248;
    Buf249: array[1..2] of byte;
    Idx6: integer absolute Buf249;
    Buf214: array[1..254] of byte;
    Val50: byte;
    Val51: byte absolute Val50;
    Val52: byte;
    Buf250: array[0..1] of byte absolute Val52;
    Val53: byte absolute Val52;
    Temp38: string absolute Val52;
    Buf251: array[1..254] of byte;
    Val54: byte absolute Buf251;
    Buf252: array[1..2] of byte;
    Val55: byte absolute Buf252;
    Temp39: string absolute Buf252;
    Buf253: array[1..256] of byte;
    Temp40: text absolute Buf253;
    Buf254: array[1..256] of byte;
    Temp41: text absolute Buf254;
  begin
    Num17 := 0;
    Num18 := 0;
    FaxRecvAssignFileSend := 0;
    assign(Temp40, Temp10);
    assign(Temp41, FaxCArea5+'COVER.TMP');
    reset(Temp40);
    if ioresult=0 then begin
      rewrite(Temp41);
      if ioresult<>0 then begin
        {$I+}close(Temp40); {$I-}
      end else begin
        {$I+}while (byte(eof(Temp40)))=0 do begin{$I-}
          {$I+}readln(Temp40, Temp38); {$I-}
          if (Val53=0) or ((Val53<>0) and (Val51<>37)) then begin
            inc(Num18);
            Idx5 := pos('$', Temp38);
            while Idx5>0 do begin
              Idx6 := Idx5;
              while (Val53>=Idx6) and (Buf250[Idx6]<>32) do begin
                inc(Idx6);
              end;
              dec(Idx6, Idx5);
              Temp39 := copy(Temp38, Idx5, Idx6);
              delete(Temp38, Idx5, Idx6);
              case CountryUpper(Val54) of
                68: begin
                  Temp39 := MenuFmtReadDate;
                end;
                84: begin
                  Temp39 := MenuFmtReadTime2;
                end;
                73: begin
                  Temp39 := FaxRArea3;
                end;
                83: begin
                  Temp39 := Arg2;
                end;
                70: begin
                  Temp39 := FaxRArea8;
                end;
                82: begin
                  Temp39 := FaxRArea9;
                end;
                80: begin
                  Temp39 := FaxRArea10;
                end;
                else begin
                  Val55 := 0;
                end;
              end;
              insert(Temp39, Temp38, Idx5);
              Idx5 := pos('$', Temp38);
            end;
            {$I+}writeln(Temp41, Temp38); {$I-}
          end;
        end;
        close(Temp40);
        close(Temp41);
        if ioresult=0 then begin
          if Num17=0 then begin
            FaxRecvAssignFileSend := Num18;
          end else begin
            FaxRecvAssignFileSend := Num17;
          end;
        end;
      end;
    end;
  end;
begin
  if Arg4<>0 then begin
    Temp37 := FaxCArea5+FaxRArea5;
  end else begin
    Val49 := 0;
  end;
  if Val49<>0 then begin
    Val48 := 0;
    Num16 := FaxRecvAssignFileSend(Temp37);
    if FaxRFlag16<>0 then begin
      ChangeDirectory(FaxCArea5);
      if Num16>0 then begin
        UIFlag45 := 0;
        if FaxCFlag<>0 then begin
          UIFlag45Text := ' /H ';
        end;
        if (RunExternalProgram('COMPOSE.EXE', UIFlag45Text+'COVER.CMP', 1, 0, 0)<>0) and (dosexitcode=0) then begin
          Temp37 := 'COVER.APF';
          Val48 := 1;
        end;
      end;
      ChangeDirectory(ProgFlagView);
    end;
    if Val48=0 then begin
      if RunFaxConv(Temp37)=0 then begin
        if GetFaxConv(Temp37)=1 then begin
          Temp37 := 'COVER.TMP';
        end else begin
          if RunFaxConv2(Temp37, 0, Temp37, 0)=0 then begin
            exit;
          end;
          Temp37 := NamePart(Temp37);
        end;
      end else begin
        Temp37 := NamePart(Temp37);
      end;
    end;
  end;
  Val46 := 0;
  if RunFaxConv(Arg)=0 then begin
    if RunFaxConv2(Arg, 0, Arg, 1)=0 then begin
      exit;
    end;
    Val46 := 1;
  end;
  Arg := fexpand(Arg);
  repeat
    UIFlag45Text := 'Exit';
    FileNum19 := ShowDialogs2('View fax before sending', 'Send the fax', 'View fax', UIFlag45Text, 4, 1);
    if FileNum19=1 then begin
      if (SetuFlag3=0) and (StarFlag16<>7) then begin
        ShowDialogsConfiguration;
      end else begin
        SetuNum5 := RunFaxDial2(Arg, Arg3, FaxRArea10, FaxRArea8, FaxRArea9, Arg2, Temp37, FaxRFlag15);
        if (SetuNum5<>0) and (SetuNum5<>2) then begin
          OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, FileFlag16, FileFlag16, 0, 0, 0, '');
          WriteColourAt(2, 1, FileFlag16 xor 128, 'Error sending fax, press any key');
          ReadKeyCode;
          CloseWindow;
        end;
        FileNum19 := 4;
      end;
    end else begin
      if FileNum19=2 then begin
        RunFaxRecv7(Arg);
        FileNum19 := 0;
      end else begin
        if FileNum19=3 then begin
          FileNum19 := 4;
        end;
      end;
    end;
  until (FileNum19=4) or (LastKey=27);
  if Val46<>0 then begin
    EraseFile(Arg);
  end;
  LastKey := 0;
end;
{ Window for Send information. }
function ShowFaxRecvPage(var Arg; var Arg2): byte;
var
  Val9: byte;
  Val10: byte absolute Val9;
begin
  ShowFaxRecvPage := 0;
  OpenWindow(CentreCol - 38, 2, CentreCol + 38, 10, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Send information ');
  UserFlag51 := SetuFlag31;
  ProcessWindows(26, 1, 26, 7, 179);
  WriteAt(26, 0, chr(UserFlag3));
  WriteAt(26, 8, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Send with cover page');
  WriteAt(2, 2, 'Send without cover page');
  WriteAt(2, 3, 'To');
  WriteAt(2, 4, 'Number');
  WriteAt(2, 5, 'From');
  WriteAt(2, 6, 'Subject');
  WriteAt(2, 7, 'Current cover page');
  UserFlag51 := SetuFlag34;
  WriteAt(28, 3, FaxRArea9);
  WriteAt(28, 4, FaxRArea10);
  WriteAt(28, 5, FaxRArea8);
  WriteAt(28, 6, string(Arg));
  WriteAt(28, 7, FaxRArea5);
  ProtFlag40 := 1;
  Val10 := 0;
  repeat
    SetHelpTopic('FAXMANAG.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    HelpArea3 := 'Send the fax with a cover page';
    HelpArea4 := 'Send the fax without a cover page';
    HelpArea5 := 'Name of the firm or person to receive the fax';
    HelpArea6 := 'Number to dial';
    HelpArea7 := 'Who is the fax from';
    HelpArea8 := 'Subject used in header/cover page';
    HelpArea9 := 'Which cover page to use';
    LastKey := PickItem(1, 7, ProtFlag40, SetuFlag36, 1, 24, 1);
    if LastKey=13 then begin
      case ProtFlag40 of
        1: begin
          ShowFaxRecvPage := 1;
          byte(Arg2) := 1;
          Val10 := 1;
        end;
        2: begin
          ShowFaxRecvPage := 1;
          byte(Arg2) := 0;
          Val10 := 1;
        end;
        3: begin
          SetuNum5 := GetTermEng3(28, 3, 30, FaxRArea9);
        end;
        4: begin
          SetuNum5 := GetTermEng3(28, 4, 24, FaxRArea10);
        end;
        5: begin
          SetuNum5 := GetTermEng3(28, 5, 30, FaxRArea8);
        end;
        6: begin
          SetuNum5 := GetTermEng3(28, 6, 40, TStr40(Arg));
        end;
        7: begin
          UserFlag := 1;
          SetuNum5 := GetTermEng3(28, 7, 12, FaxRArea5);
          UserFlag := 0;
          if (FaxRArea5Value<>0) and (ConfirmChoice('Edit cover file', 0, 1)<>0) then begin
            ReportDialogsEditor(FaxCArea5+FaxRArea5);
          end;
        end;
      end;
      LastKey := 0;
    end;
  until (LastKey=27) or (Val10<>0);
  CloseWindow;
end;
{ Window for Send fax menu. }
procedure FaxRecvAssignFileSend2;
var
  Buf242: array[1..128] of byte;
  Temp34: file absolute Buf242;
  Val56: byte;
  Val57: byte absolute Val56;
  Val58: byte;
  Val59: byte absolute Val58;
begin
  OpenWindow(CentreCol - 5, 4, CentreCol + 19, 7, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Send fax menu ');
  WriteAt(2, 1, 'Quick note');
  WriteAt(2, 2, 'File selector');
  HelpArea3 := 'Fast note';
  HelpArea4 := 'Use file selector to select a file to fax';
  SetHelpTopic('FAXMANAG.HLP', '');
  HelpBufPtr := @ShowContextHelp;
  LastKey := PickItem(1, 2, FaxRFlag23, SetuFlag36, 1, 0, 1);
  CloseWindow;
  if LastKey<>27 then begin
    Val57 := FaxSFlag;
    if RunPickCall4(FaxRArea6, FaxRArea9, FaxRArea10, Val57, KeysPosnValue, 1)<>0 then begin
      SetDialer(Val57, 0);
      if (ShowFaxRecvPage(POctetAt108(DialTotalBuffer[KeysPosn])^.v, Val59))<>0 then begin
        if FaxRFlag23=1 then begin
          ImpoFlag7Text := FaxSArea4+'QUICK.TXT';
          if ConfirmChoice('Erase old message', 0, 0)<>0 then begin
            assign(Temp34, ImpoFlag7Text);
            erase(Temp34);
            FidoNum3 := ioresult;
          end;
          if ReportDialogsEditor(ImpoFlag7Text)<>0 then begin
            RunFaxRecv8(ImpoFlag7Text, PText255At108(DialTotalBuffer[KeysPosn])^.v, DialArea29Buffer[POctetAt77(
  DialTotalBuffer[KeysPosn])^.v],
Val59);
          end;
        end else begin
          if FaxRFlag23=2 then begin
            FileMgrClearBuffer(2);
            if ImpoFlag7<>0 then begin
              RunFaxRecv8(ImpoFlag7Text, PText255At108(DialTotalBuffer[KeysPosn])^.v, DialArea29Buffer[POctetAt77(
  DialTotalBuffer[KeysPosn])^.v],
Val59);
            end;
          end;
        end;
      end;
    end;
    KeysPosn := -1;
  end;
end;
{ Confirm fax recv file. }
procedure ConfirmFaxRecvFile;
begin
  FileMgrClearBuffer(2);
  if ImpoFlag7<>0 then begin
    if RunFaxConv(ImpoFlag7Text)<>0 then begin
      PhonNum3 := ShowDialogs('Convert fax file to which format', 'PCX', 'DCX (extended PCX)', 0, 1);
      if PhonNum3<>0 then begin
        FidoFlag23 := byte(PhonNum3=2);
        FileFlag33 := ConfirmChoice('Reduce width with 50% ?', 0, 0);
        ShowFaxConvError(FidoFlag23, FileFlag33, ImpoFlag7Text, 0);
      end;
    end else begin
      RunFaxConv2(ImpoFlag7Text, 1, UIFlag45Text, 0);
    end;
  end;
end;
{ Report fax recv error. }
procedure ReportFaxRecvError;
var
  Val43: byte;
  Val44: byte absolute Val43;
begin
  FileMgrClearBuffer(2);
  if ImpoFlag7<>0 then begin
    Val44 := 0;
    if RunFaxConv(ImpoFlag7Text)=0 then begin
      if RunFaxConv2(ImpoFlag7Text, 0, UIFlag45Text, 0)=0 then begin
        ShowErrorMessage('Error converting', 1);
        exit;
      end;
      ImpoFlag7Text := UIFlag45Text;
      Val44 := 1;
    end;
    RunFaxRecv7(ImpoFlag7Text);
    if Val44<>0 then begin
      EraseFile(ImpoFlag7Text);
    end;
  end;
end;
{ Read a normal or extended key. }
function FaxRecvReadKeyLine(Arg: word; Arg2: word): byte;
var
  Val9: byte;
  Val10: byte absolute Val9;
begin
  FaxRecvReadKeyLine := 0;
  if (Arg mod 10)=0 then begin
    for Val10 := 1 to 25 do begin
      {$I+}write(output, chr(8)); {$I-}
    end;
    {$I+}write(output, CallTotal4: 3, ',   Raster line: ', Arg: 5); {$I-}
  end;
  if KeyReady<>0 then begin
    LastKey := ReadKeyCode;
  end;
  if LastKey=27 then begin
    FaxRecvReadKeyLine := 1;
  end;
end;
{ Read a normal or extended key. }
function FaxRecvReadKey2(Arg: word; Arg2: word): byte;
begin
  FaxRecvReadKey2 := 0;
  CallTotal4 := Arg;
  CallTotal5 := Arg2;
  if KeyReady<>0 then begin
    LastKey := ReadKeyCode;
  end;
  if LastKey=27 then begin
    FaxRecvReadKey2 := 1;
  end;
end;
{ Window for Printing. }
procedure FaxRecvReadBlockPrint(Arg: TStr79; Arg2: byte);
var
  Buf255: array[1..128] of byte;
  Temp42: file absolute Buf255;
  Buf256: array[1..128] of byte;
  Temp43: file absolute Buf256;
  Buf257: array[1..2] of byte;
  Num19: word absolute Buf257;
  Buf258: array[1..2] of byte;
  Num20: word absolute Buf258;
  Buf259: array[1..1024] of byte;
  Val60: byte absolute Buf259;
  Val61: byte;
  Val62: byte absolute Val61;
begin
  if (TOctetView15(Arg).v)=0 then begin
    FileMgrClearBuffer(2);
  end;
  if (ImpoFlag7<>0) or ((TOctetView15(Arg).v)<>0) then begin
    if (TOctetView15(Arg).v)=0 then begin
      if (ConfirmChoice('Are you sure you want to print: '+StrCaseCopyText3(ImpoFlag7Text), 0, 1))=0 then begin
        exit;
      end;
    end else begin
      ImpoFlag7Text := Arg;
    end;
    Val62 := 0;
    if RunFaxConv(ImpoFlag7Text)=0 then begin
      if (GetFaxConv(ImpoFlag7Text)=1) and ((TOctetView15(Arg).v)=0) and (ConfirmChoice('Copy raw text file to printer ?',
  0,
1)<>0) then begin
        ShowTermUtil('Printing');
        assign(Temp42, ImpoFlag7Text);
        assign(Temp43, FaxRArea7);
        reset(Temp42, 1);
        rewrite(Temp43, 1);
        repeat
          blockread(Temp42, Val60, 1024, Num19);                        { Read the next block. }
          blockwrite(Temp43, Val60, Num19, Num20);
        until (Num19=0) or (Num20<>Num19);
        close(Temp42);
        close(Temp43);
        FidoNum3 := ioresult;
        CloseWindow;
        exit;
      end;
      RunFaxConv2(ImpoFlag7Text, 0, UIFlag45Text, 0);
      Val62 := 1;
      ImpoFlag7Text := UIFlag45Text;
    end;
    OpenWindow(CentreCol - 30, 5, CentreCol + 30, 14, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Printing ');
    LastKey := 0;
    DispatchFaxRecv(FaxRFlag17);
    {$I+}writeln(output, 'Printer: '+GetFaxSetup(FaxRFlag17)); {$I-}
    FaxPrintSetStatus(FaxRFlag8);
    if PortStatus=0 then begin
      SetFaxPrint5(FaxRFlag8, @FaxRecvReadKey2);
      SetFaxPrint3(FaxRFlag8, @FaxRecvReadKeyLine);
      if FaxRFlag17>2 then begin
        RunFaxPrint8(FaxRFlag8, FaxRFlag);
      end;
      RunFaxPrint6(FaxRFlag8, FaxRFlag18);
      RunFaxPrint7(FaxRFlag8, FaxRFlag21);
      RunFaxPrint9(FaxRFlag8, FaxRFlag19);
      {$I+}writeln(output); {$I-}
      {$I+}writeln(output, 'ESC to abort'); {$I-}
      {$I+}write(output, 'Printing - Page:                          '); {$I-}
      FaxPrintSetStatus9(FaxRFlag8Count, FaxRFlag9, FaxRArea7, ImpoFlag7Text);
      {$I+}writeln(output); {$I-}
      case PortStatus of
        0: begin
          {$I+}writeln(output, ImpoFlag7Text, ' printed successfully'); {$I-}
        end;
        2926: begin
          {$I+}writeln(output, 'Print canceled'); {$I-}
        end;
        else begin
          {$I+}writeln(output, 'Error: ', RunApMisc(PortStatus), chr(46)); {$I-}
        end;
      end;
      FreeFaxPrint(FaxRFlag8);
      if Val62<>0 then begin
        EraseFile(ImpoFlag7Text);
      end;
    end;
    if Arg2<>0 then begin
      {$I+}writeln(output, 'Press any key'); {$I-}
      ReadKeyCode;
    end;
    CloseWindow;
  end;
end;
{ Window for Fax manager. }
procedure FaxRecvAllocBufferFile;
var
  Buf260: array[1..62] of byte;
  Temp44: TStr60 absolute Buf260;
  Buf261: array[1..62] of byte;
  Temp45: TStr60 absolute Buf261;
  Val63: byte;
  Val64: byte absolute Val63;
  Buf262: array[1..9] of byte;
  Temp46: TStr8 absolute Buf262;
begin
  if ReportTermUtilPassword(8)<>0 then begin
    getmem(FaxDTotalPtr, 185);
    fillchar(FaxDTotalPtr^, 185, 0);
    POctetAt1(FaxDTotal)^.v := 48;
    Temp46 := PhonArea4;
    if (FidoFlag26<>0) and (Temp46<>FaxRArea6) then begin
      PhoneIOWriteBlockPhonebook(0);
    end;
    PhonArea4 := FaxRArea6;
    Temp44 := FileFlag19View;
    FileFlag19View := fexpand(FaxRArea4);
    Temp45 := FileFlag26View;
    FileFlag26View := fexpand(FaxCArea5);
    Val64 := FileFlag25;
    FileFlag25 := 0;
    OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
    DrawInfoTextTerminal(0);
    DrawTermLogoFax;
    if FaxSFlag2=0 then begin
      ShowFaxSetupError;
    end;
    OpenWindow(4, 6, 30, 21, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Fax manager ');
    WriteAt(2, 1, 'Receive faxes');
    WriteAt(2, 2, 'Force receive');
    WriteAt(2, 3, 'Polling fax');
    WriteAt(2, 4, 'Send fax');
    WriteAt(2, 5, 'Multi fax');
    WriteAt(2, 6, 'Schedule fax');
    WriteAt(2, 7, 'Convert');
    WriteAt(2, 8, 'View faxes');
    WriteAt(2, 9, 'Print files');
    WriteAt(2, 10, 'File manager');
    WriteAt(2, 11, 'Fax phonebook');
    WriteAt(2, 12, 'View logfile');
    WriteAt(2, 13, 'Encryption menu');
    WriteAt(2, 14, 'Fax configuration');
    PutCellAttr(2, 1, FileFlag16);
    PutCellAttr(2, 1, FileFlag16);
    PutCellAttr(12, 2, FileFlag16);
    PutCellAttr(8, 3, FileFlag16);
    ColourRect(2, 4, 2, 5, FileFlag16);
    PutCellAttr(4, 6, FileFlag16);
    ColourRect(2, 7, 2, 10, FileFlag16);
    PutCellAttr(4, 11, FileFlag16);
    PutCellAttr(7, 12, FileFlag16);
    PutCellAttr(2, 13, FileFlag16);
    PutCellAttr(7, 14, FileFlag16);
    repeat
      HelpArea3 := 'Start the fax receive server';
      HelpArea4 := 'Pick up phone and answer call manually';
      HelpArea5 := 'Call and collect a waiting fax';
      HelpArea6 := 'Send a quick note or select a file to send';
      HelpArea7 := 'Send same fax to several fax numbers';
      HelpArea8 := 'Send faxes at specific times';
      HelpArea9 := 'Convert textfiles,APF,PCX,DCX,TIFF';
      HelpArea10 := 'View a fax file or how a fax file will look';
      HelpArea11 := 'Print (and convert if needed) any file';
      HelpArea12 := 'Start the filemanager (Alt-F)';
      HelpArea13 := 'Edit the fax phonebook';
      HelpArea14 := 'Call the external lister and view the logfile';
      HelpArea15 := 'Encrypt/decrypt faxes';
      HelpArea16 := 'Setup the fax manager';
      ImpoFlag7Text := 'RIGSMHCVPFXLEO';
      for FileNum19 := 1 to 14 do begin
        ConfFlag14Buffer[FileNum19] := ImpoFlag7Buffer[FileNum19];
      end;
      SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      ConfNumCount := 19136801;
      ConfFlag3 := 1;
      LastKey := PickItem(1, 14, FaxRFlag22, SetuFlag36, 1, 25, 1);
      if LastKey=292 then begin
        ShellInDirectory(FaxCArea5);
      end else begin
        if LastKey=289 then begin
          FaxRFlag22 := 10;
          LastKey := 13;
        end;
      end;
      if LastKey=13 then begin
        ShowTermUtil4;
        case FaxRFlag22 of
          1: begin
            PollFaxRecv;
          end;
          2: begin
            ShowErrorMessage('Not available yet', 1);
          end;
          3: begin
            ShowErrorMessage('Not available yet', 1);
          end;
          4: begin
            FaxRecvAssignFileSend2;
          end;
          5: begin
            ShowFaxCoverFile;
          end;
          6: begin
            FileNum19 := ShowDialogs2('Schedule action', 'Append fax', 'Edit event file', 'Reset event file', 0, 1);
            if FileNum19=1 then begin
              ShowErrorMessage('Not available yet', 1);
            end else begin
              if FileNum19=2 then begin
                ReportDialogsEditor(FaxCArea5+'FAXEVENT.TXT');
              end else begin
                if FileNum19=3 then begin
                  FaxCoverAssignFileError('FAXEVENT.TXT');
                end;
              end;
            end;
          end;
          7: begin
            ConfirmFaxRecvFile;
          end;
          8: begin
            ReportFaxRecvError;
          end;
          9: begin
            FaxRecvReadBlockPrint('', 1);
          end;
          10: begin
            FileMgrClearBuffer(1);
          end;
          11: begin
            ReportPhoneBkMemory(-2);
          end;
          12: begin
            ReportDialogsList(DialArea31);
          end;
          13: begin
            FileLockMenu;
          end;
          14: begin
            RunFaxSetup2;
          end;
        end;
        LastKey := 0;
        CloseTermUtil;
      end;
    until (LastKey=27) or (HostFlag<>0);
    CloseWindow;
    CloseWindow;
    if FidoFlag26<>0 then begin
      PhoneIOWriteBlockPhonebook(0);
    end;
    PhonArea4 := Temp46;
    FileFlag25 := Val64;
    FileFlag19View := Temp44;
    FileFlag26View := Temp45;
    freemem(FaxDTotalPtr, 185);                                         { Return the work area to the heap. }
    SetDialer(ImpoFlag, 0);
    ReportDialogsCarrier3(ModeFlag4, ModeFlag9);
  end;
end;
{ Allocate the work area. }
procedure FaxRecvAllocBufferReceive(Arg: string);
var
  Val65: byte;
  Val66: byte absolute Val65;
begin
  getmem(FaxDTotalPtr, 185);
  fillchar(FaxDTotalPtr^, 185, 0);
  POctetAt1(FaxDTotal)^.v := 48;
  if WordAt(Arg, 2)='/RECEIVE' then begin
    PollFaxRecv;
  end else begin
    if WordAt(Arg, 1)='/PRINT' then begin
      FaxRecvReadBlockPrint(WordAt(Arg, 2), 0);
    end else begin
      if WordAt(Arg, 1)='/CONVERT' then begin
        ImpoFlag7Text := WordAt(Arg, 2);
        if GetStrUtil8([58, 92], ImpoFlag7Text)=0 then begin
          ImpoFlag7Text := AddBackslash(ShellDirectory)+ImpoFlag7Text;
        end;
        if RunFaxConv(ImpoFlag7Text)=0 then begin
          if RunFaxConv2(ImpoFlag7Text, 0, ImpoFlag7Text, 0)=0 then begin
          end;
        end else begin
          FidoFlag23 := byte(pos('/DCX', Arg)<>0);
          FileFlag33 := byte(pos('/HALF', Arg)<>0);
          ShowFaxConvError(FidoFlag23, FileFlag33, ImpoFlag7Text, 0);
        end;
        CloseWindows2;
        RunWindows3;
        PositionWindows2;
        chdir(ShellDirectory);
        FidoNum3 := ioresult;
        halt;
      end else begin
        if WordAt(Arg, 2)='/MULTI' then begin
          FaxCArea3 := copy(WordAt(Arg, 3), 1, 12);
          FaxCArea2 := copy(WordAt(Arg, 4), 1, 12);
          if pos('/RESET', Arg)<>0 then begin
            FaxCoverAssignFileError(FaxCArea2);
          end;
          FaxCoverAssignFile;
        end else begin
          if WordAt(Arg, 2)='/SEND' then begin
            TOctetView5(Arg).v := 0;
            for FileNum19 := 1 to paramcount do begin
              Arg := Arg+paramstr(FileNum19)+' ';
            end;
            if InfoFlag83<>0 then begin
              PhoneIOReadBlockPhonebook;
              if FidoFlag26<>0 then begin
                PhonArea4 := FaxRArea6;
                KeysPosn := 0;
              end;
            end;
            Val66 := 0;
            ImpoFlag7Text := WordAt(Arg, 3);
            if RunFaxConv(ImpoFlag7Text)=0 then begin
              if RunFaxConv2(ImpoFlag7Text, 0, ImpoFlag7Text, 1)=0 then begin
                HostFlag := 6;
                exit;
              end;
              Val66 := 1;
            end;
            HostFlag := RunFaxDial2(ImpoFlag7Text, FaxSArea2, WordAt(Arg, 4), FaxRArea8, ReplaceChars(paramstr(5), [95],
  32),
ReplaceChars(paramstr(6), [95], 32), FaxRArea5, FaxRFlag15);
            if Val66<>0 then begin
              EraseFile(ImpoFlag7Text);
            end;
          end else begin
            HostFlag := 6;
          end;
        end;
      end;
    end;
  end;
  freemem(FaxDTotalPtr, 185);                                           { Return the work area to the heap. }
end;
end.
