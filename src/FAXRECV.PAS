{ Fax receive service, Class 2 init. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxRecv;
interface
uses TTypes;
procedure FaxRecvAllocBufferFile;
procedure FaxRecvAllocBufferReceive(Arg: string);
procedure FaxRecvUpdate;
procedure FaxRecvReadBlockPrint(Arg: TStr79; Arg2: byte; Arg3: byte);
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
function DrawFaxRecvModem(Arg: byte): byte;
procedure PollFaxRecv;
procedure RunFaxRecv7(Arg: TStr79);
procedure RunFaxRecv8(Arg: TStr79; Arg2: TStr79; Arg3: TStr79; Arg4: byte);
function ShowFaxRecvPage(var Arg; var Arg2): byte;
procedure FaxRecvAssignFileSend2;
procedure ConfirmFaxRecvFile;
procedure ReportFaxRecvError;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, PhoneIO, TermUtil, HostMode, TransEd, FaxPick,
  FaxPrint, PickCall, FaxSetup, FaxCover, FaxConv, FileLock, FaxDial, FaxQueue, FaxClass, FaxData, TermLogo, Dialer,
  PhoneBk, TermEng, FileMgr, FileUtil, ApCom, ApTimer, WinPick, KeyInput, Windows, MenuFmt, StrUtil, ApMisc, StrCase,
  OpCrt;
type
  TFields=record case byte of 0: (Val2: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Addr: pointer); 1: (Buf194: array[0..3] of byte; Addr2: pointer) end;
  PFields2=^TFields2;
  TFields3=record case byte of 0: (Val3: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Val4: byte) end; PFields4=^TFields4;
  TFields5=record case byte of 0: (Val5: byte) end; PFields5=^TFields5;
var
  FaxDTotalPtr: pointer absolute FaxDTotal;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  HostBufBuffer: array[0..1] of byte absolute HostBuf;
  FaxRFlag8Count: longint absolute FaxRFlag8;
  FaxRArea2Value: byte absolute FaxRArea2;
  FaxRFlag13View: TStr12 absolute FaxRFlag13;
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag15Buffer: array[0..1] of byte absolute ConfFlag15;
  ConfNumCount: longint absolute ConfNum;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  DialBuf2View: TStr20 absolute DialBuf2;
  FileFlag17View: TStr46 absolute FileFlag17;
  FileFlag24View: TStr60 absolute FileFlag24;
  FaxSFlag5View: TStr38 absolute FaxSFlag5;
  StarFlag22View: TStr16 absolute StarFlag22;
  FileArea5Value: byte absolute FileArea5;
  FaxRArea4Value: byte absolute FaxRArea4;
  FaxRArea5Value: byte absolute FaxRArea5;
  FaxRArea10Value: byte absolute FaxRArea10;
  CallNumValue: byte absolute CallNum;
  CallTotal3Value: byte absolute CallTotal3;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  KeysPosnValue: byte absolute KeysPosn;
  ProgFlagView: TStr80 absolute ProgFlag;
  EngNum6Count: longint absolute EngNum6;
  FaxRAddr2View: TCallBack7 absolute FaxRAddr2;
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
  Val6: byte;
  Val7: byte absolute Val6;
begin
  LastKey := ReadKeyCode;
  Val7 := GetWinPick10(LastKey);
  FaxRFlag11 := 0;
  if LastKey=315 then begin
    ShowContextHelp;
  end else begin
    case CountryUpper(Val7) of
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
  FaxRecvReadKey := Val7;
  while KeyReady<>0 do begin
    Val7 := ReadKeyChar;
  end;
end;
{ Mark the start of the interval. }
function TimeFaxRecv2: byte;
var
  Val6: byte;
  Val7: byte absolute Val6;
begin
  TimeFaxRecv2 := 0;
  if KeyReady<>0 then begin
    Val7 := FaxRecvReadKey;
    TimeFaxRecv2 := byte(Val7=27);
  end;
  if ElapsedSecs(7)>5 then begin
    if TermEngFindFile<>0 then begin
      HostFlag7 := 249;
      TimeFaxRecv2 := 1;
    end;
    StartClock(7);
  end;
end;
{ Write the text in the active window. }
procedure DrawFaxRecv(Arg: TStr79);
var
  Buf195: array[1..14] of byte;
  Val8: byte absolute Buf195;
  Temp: TStr12 absolute Buf195;
begin
  UserFlag50 := SetuFlag10;
  WriteAt(70, 15, NumberField(FaxRTotal, 4));
  if FaxRFlag20=0 then begin
    Temp := '(Paused)';
  end else begin
    Temp := StrCaseCopyText3(Arg);
  end;
  if Val8=0 then begin
    Temp := '(Nothing)';
    WriteAt(61, 17, '   ');
    WriteAt(69, 17, '   ');
  end;
  WriteAt(66, 16, PadRight(Temp, 12));
end;
{ Run fax recv. }
function RunFaxRecv2(Arg: word; Arg2: word): TStr79;
var
  Val6: array[1..2] of byte;
  Num6: word absolute Val6;
  Buf196: array[1..44] of byte;
  Val9: byte absolute Buf196;
  Temp2: TByteArray43 absolute Buf196;
  Buf197: array[1..4] of byte;
  Temp3: TStr2 absolute Buf197;
  Buf198: array[1..4] of byte;
  Temp4: TStr2 absolute Buf198;
  Buf199: array[1..6] of byte;
  Buf200: array[0..1] of byte absolute Buf199;
  Temp5: TStr4 absolute Buf199;
  Buf201: array[1..256] of byte;
  Temp6: string absolute Buf201;
  Buf202: array[1..2] of byte;
  Num7: word absolute Buf202;
  Buf203: array[1..2] of byte;
  Temp7: word absolute Buf203;
  Buf204: array[1..2] of byte;
  Temp8: word absolute Buf204;
  Buf205: array[1..2] of byte;
  Num8: word absolute Buf205;
  { Read the system date. }
  procedure FaxRecvFindFile(Temp9: word);
  var
    Buf206: array[1..6] of byte;
    Buf207: array[0..1] of byte absolute Buf206;
    Temp10: TStr4 absolute Buf206;
    Buf208: array[1..2] of byte;
    Num9: word absolute Buf208;
  begin
    str(Temp9: 4, Temp10);
    for Num9 := 1 to 4 do begin
      if Buf207[Num9]=32 then begin
        Buf207[Num9] := 48;
      end;
    end;
    Temp6 := Temp5+Temp10;
  end;
begin
  getdate(Num7, Temp7, Temp8, Num8);
  str(Temp7: 2, Temp3);
  str(Temp8: 2, Temp4);
  Temp5 := Temp3+Temp4;
  for Num6 := 1 to 4 do begin
    if Buf200[Num6]=32 then begin
      Buf200[Num6] := 48;
    end;
  end;
  fillchar(Val9, 43, 0);
  Num6 := 0;
  repeat
    inc(Num6);
    FaxRecvFindFile(Num6);
    findfirst(FaxRArea4+Temp6+'.*', 63, SearchRec(Temp2));              { Start the directory search. }
  until (DosStatus<>0) or (Num6=999);
  if (Num6<=999) and (DosStatus<>0) then begin
    RunFaxRecv2 := FaxRArea4+Temp6+'.'+FaxRArea;
  end else begin
    SetPortStatus(4);
    RunFaxRecv2 := 'NONAME.'+FaxRArea;
  end;
end;
{ Fold the text to upper case. }
function FaxRecvAssignFile(Arg: word; Arg2: word; Arg3: TStr20): byte;
var
  Buf209: array[1..256] of byte;
  Temp11: text absolute Buf209;
  Buf210: array[1..80] of byte;
  Val10: byte;
  Val11: byte absolute Val10;
  Val12: byte;
  Val13: byte absolute Val12;
  Temp12: TStr80 absolute Val12;
  Val14: byte;
  Val15: byte absolute Val14;
  Val16: byte;
  Val17: byte absolute Val16;
begin
  FaxRecvAssignFile := 1;
  if FaxRFlag3<>0 then begin
    FaxRecvAssignFile := 0;
  end else begin
    if (FaxSFlag9=0) or (StarFlag17=3) then begin
    end else begin
      assign(Temp11, FaxCArea5+'INCOMING.CTL');
      reset(Temp11);
      if ioresult=0 then begin
        Val15 := 0;
        Val17 := 0;
        Arg3 := UpperString(Arg3);
        {$I+}while (byte(eof(Temp11)))=0 do begin{$I-}
          {$I+}readln(Temp11, Temp12); {$I-}
          if (Val13<>0) and (Val11<>37) then begin
            Temp12 := UpperString(Temp12);
            if pos('$ALLOW', Temp12)<>0 then begin
              Val15 := 1;
            end;
            if pos(Temp12, Arg3)<>0 then begin
              Val17 := 1;
            end;
          end;
        end;
        close(Temp11);
        if Val15<>0 then begin
          FaxRecvAssignFile := Val17;
          if Val17=0 then begin
            RunTermEng3('Rejected caller '+Arg3);
          end else begin
            RunTermEng3('Station ID: '+Arg3);
          end;
        end else begin
          FaxRecvAssignFile := byte(Val17=0);
          if Val17<>0 then begin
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
  Val6: array[1..2] of byte;
  Num6: word absolute Val6;
begin
  Num6 := PortStatus;
  if (Num6<>FaxRNum) and (Num6<>0) then begin
    DrawFaxDial(RunApMisc(Num6));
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
  UserFlag50 := SetuFlag10;
  case Arg of
    1: begin
      if Arg2<>0 then begin
        WriteAt(78, 9, chr(HostBufBuffer[FaxRFlag6]));
        FaxRFlag6 := (FaxRFlag6 + 1) mod 4;
      end else begin
        WriteAt(78, 9, ' ');
        FaxRFlag6 := 0;
      end;
    end;
    2: begin
      if Arg2<>0 then begin
        WriteAt(78, 17, chr(HostBufBuffer[FaxRFlag7]));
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
  Buf211: array[1..4] of byte;
  Total8: longint absolute Buf211;
  Val18: array[1..2] of byte;
  Val19: byte absolute Val18;
  Buf212: array[1..2] of byte;
  Val20: byte absolute Buf212;
  Num10: word absolute Buf212;
  Buf213: array[1..4] of byte;
  Val21: byte absolute Buf213;
  Total9: longint absolute Buf213;
  Buf214: array[1..4] of byte;
  Val22: byte absolute Buf214;
  Buf215: array[1..2] of byte;
  Num11: word absolute Buf215;
  Val23: byte;
  Val24: byte absolute Val23;
  Val25: byte;
  Val26: byte absolute Val25;
  Buf216: array[1..14] of byte;
  Temp13: string absolute Buf216;
  Buf217: array[1..30] of byte;
  Temp14: TByteArray43 absolute Buf217;
begin
  Total8 := 0;
  Num11 := GetFaxData5(pointer(Arg));
  case Num11 of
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
        SetFaxQueue2(pointer(Arg), Val19, Val20, Val21, Val22);
      end else begin
        SetFaxClass5(pointer(Arg), Val19, Val20, Val21, Val22);
      end;
      WriteColourAt(68, 8, SetuFlag10, PadRight(LongStr(Num10), 8));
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
      SetFaxClass6(pointer(Arg), CallTotal3Value, Val24, Val26);
      WriteColourAt(21, 8, SetuFlag10, LongStr(CallTotal3)+'  ');
      WriteAt(21, 10, OnOff(Val26));
      WriteAt(21, 11, OnOff(Val24));
    end;
    41: begin
      DrawFaxDial('Got called-station ID');
      WriteColourAt(21, 9, SetuFlag10, PadRight(copy(TrimLeft(GetFaxClass3(pointer(Arg))), 1, 26), 26));
    end;
  end;
  if (PortStatus div 10000)=0 then begin
    RunFaxRecv3(PortStatus mod 10000);
  end;
  if Arg2<>0 then begin
    FaxRFlag13 := 0;
    WriteColourAt(68, 8, UserFlag9, '        ');
    WriteAt(68, 9, '        ');
    WriteAt(21, 9, PadRight('', 26));
    FaxRFlag4 := 1;
    DrawFaxRecv2(1, 1);
  end else begin
    if Arg3<>0 then begin
      WriteColourAt(21, 12, SetuFlag10, LongStr(FaxRTotal2));
      FaxRFlag4 := 0;
      DrawFaxDial('Waiting for incoming call');
      DrawFaxRecv2(1, 0);
      if (FaxRFlag20=0) and (FileFlag29<>0) and (FileArea5Value<>0) then begin
        findfirst(FaxRArea4+'*.AP?', 32, SearchRec(Temp14));            { Start the directory search. }
        while DosStatus=0 do begin
          if InitFileLock(FaxRArea4+Temp13)=0 then begin
            ReadLockInfo(FaxRArea4+Temp13);
          end;
          findnext(SearchRec(Temp14));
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
  Buf212: array[1..4] of byte;
  Total10: longint absolute Buf212;
  Buf218: array[1..2] of byte;
  Idx: integer absolute Buf218;
  Num12: word absolute Buf218;
  Buf219: array[1..14] of byte;
  Temp15: string absolute Buf219;
  Buf198: array[1..30] of byte;
  Val27: byte absolute Buf198;
  Temp16: TByteArray43 absolute Buf198;
begin
  FaxRecvFindFile2 := 0;
  fillchar(Val27, 43, 0);
  findfirst(FaxRArea4+'*.'+'(#)', 63, SearchRec(Temp16));
  if DosStatus=0 then begin
    val(FaxConvCopyText(Temp15), Total10, Idx);
    if Num12<>0 then begin
      Total10 := 0;
    end;
    FaxRecvFindFile2 := Total10;
  end;
end;
{ Check the file operation. }
procedure FaxRecvAssignFile2(Arg: TStr79; Arg2: TStr4);
var
  Buf220: array[1..128] of byte;
  Temp17: file absolute Buf220;
  Buf221: array[1..68] of byte;
  Temp18: string absolute Buf221;
  Temp19: TStr67 absolute Buf221;
  Buf222: array[1..10] of byte;
  Temp20: string absolute Buf222;
  Temp21: TStr8 absolute Buf222;
  Buf223: array[1..6] of byte;
  Temp22: TStr4 absolute Buf223;
begin
  fsplit(Arg, Temp19, Temp21, Temp22);
  assign(Temp17, Arg);
  rename(Temp17, Temp18+Temp20+'.'+Arg2);
  if ioresult<>0 then begin
  end;
end;
{ Start the directory search. }
procedure FaxRecvFindFileName;
var
  Buf224: array[1..256] of byte;
  Temp23: file absolute Buf224;
  Temp24: text absolute Buf224;
  Buf225: array[1..4] of byte;
  Temp25: longint absolute Buf225;
  Buf226: array[1..2] of byte;
  Idx2: integer absolute Buf226;
  Buf227: array[1..80] of byte;
  Buf228: array[0..1] of byte absolute Buf227;
  Val28: byte absolute Buf227;
  Temp26: TStr79 absolute Buf227;
  Val29: byte;
  Val30: byte absolute Val29;
  Buf229: array[1..13] of byte;
  Val31: byte absolute Buf229;
  Temp27: string absolute Buf229;
  Buf230: array[1..30] of byte;
  Val32: byte absolute Buf230;
  Temp28: TByteArray43 absolute Buf230;
begin
  inc(FaxRTotal2, 1);
  inc(FaxRTotal3, 1);
  inc(FaxRTotal, 1);
  fillchar(Val32, 43, 0);
  findfirst(FaxRArea4+'*.'+'(#)', 63, SearchRec(Temp28));               { Start the directory search. }
  if DosStatus=0 then begin
    Temp25 := 0;
    Val30 := pos('.', Temp27);
    if Val30=0 then begin
      Val30 := Val31;
    end else begin
      dec(Val30);
    end;
    val(copy(Temp27, 1, Val30), Temp25, Idx2);
    inc(Temp25, 1);
    str(Temp25: 8, Temp26);
    for Val30 := 1 to Val28 do begin
      if Buf228[Val30]=32 then begin
        Buf228[Val30] := 48;
      end;
    end;
    assign(Temp24, FaxRArea4+Temp27);
    rename(Temp23, FaxRArea4+Temp26+'.'+'(#)');
    if ioresult<>0 then begin
    end;
  end else begin
    assign(Temp24, FaxRArea4+'00000001.'+'(#)');
    rewrite(Temp24);
    if ioresult=0 then begin
      {$I+}writeln(Temp24, 'The name of this file indicates the total number'); {$I-}
      {$I+}writeln(Temp24, 'of faxes received and stored in this directory.'); {$I-}
      {$I+}close(Temp24); {$I-}
    end;
    if ioresult<>0 then begin
    end;
  end;
end;
{ Display the text with its screen attribute. }
procedure DrawFaxRecv3(Arg: string);
begin
  WriteColourAt(13, 17, SetuFlag10, PadRight(copy(Arg, 1, 40), 40));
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
  Val6: array[1..2] of byte;
  Idx3: integer absolute Val6;
  Val33: byte;
  Val34: byte absolute Val33;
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
      Val34 := GetFaxClass6(FaxRAddr);
    until (Val34<>0) or (KeyReady<>0) or (HostFlag7<>0) or (Idx3>5);
    if Val34=0 then begin
      DrawFaxDial('Failed to reset modem, Status: '+RunApMisc(PortStatus));
    end;
    FaxClassSetStatus12(FaxRAddr);
  end;
end;
{ Write the text in the active window. }
function DrawFaxRecv4(Arg: word; Arg2: word): byte;
begin
  DrawFaxRecv4 := 0;
  UserFlag50 := SetuFlag10;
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
  Buf231: array[1..44] of byte;
  Val35: byte absolute Buf231;
  Temp29: TByteArray43 absolute Buf231;
  Buf232: array[1..4] of byte;
  Total11: longint absolute Buf232;
begin
  FaxRecvFindFile3 := 0;
  Total11 := 0;
  fillchar(Val35, 43, 0);
  findfirst(AddBackslash(Arg)+'*.'+FaxRArea, 63, SearchRec(Temp29));
  while DosStatus=0 do begin
    inc(Total11, 1);
    findnext(SearchRec(Temp29));
  end;
  FaxRecvFindFile3 := Total11;
end;
{ Start the directory search. }
function FaxRecvFindFile4: TStr79;
var
  Buf233: array[1..22] of byte;
  Total12: longint absolute Buf233;
  Buf234: array[1..22] of byte;
  Val36: byte absolute Buf234;
  Temp30: TByteArray43 absolute Buf234;
  Buf235: array[1..14] of byte;
  Temp31: string absolute Buf235;
  Buf236: array[1..8] of byte;
  Total13: longint absolute Buf236;
  Buf237: array[1..22] of byte;
  Temp32: TByteArray43 absolute Buf237;
begin
  FaxRecvFindFile4 := '';
  fillchar(Val36, 43, 0);
  findfirst(FaxRArea4+'*.'+FaxRArea, 63, SearchRec(Temp30));
  if DosStatus<>0 then begin
    exit;
  end;
  Temp32 := Temp30;
  while DosStatus=0 do begin
    findnext(SearchRec(Temp30));
    if (DosStatus=0) and (Total12<Total13) then begin
      Temp32 := Temp30;
    end;
  end;
  FaxRecvFindFile4 := Temp31;
end;
{ Start the directory search. }
procedure FaxRecvFindFileFiles;
var
  Buf238: array[1..128] of byte;
  Temp33: file absolute Buf238;
  Buf239: array[1..14] of byte;
  Temp34: string absolute Buf239;
  Buf240: array[1..30] of byte;
  Val37: byte absolute Buf240;
  Temp35: TByteArray43 absolute Buf240;
begin
  if (ConfirmChoice('Delete all printed fax files (Y/N)?', 0, 0))<>0 then begin
    fillchar(Val37, 43, 0);
    findfirst(FaxRArea4+'*.'+'AP$', 63, SearchRec(Temp35));
    while DosStatus=0 do begin
      assign(Temp33, FaxRArea4+Temp34);
      erase(Temp33);
      if ioresult<>0 then begin
      end;
      findnext(SearchRec(Temp35));
    end;
  end;
end;
{ Start the directory search. }
procedure FaxRecvFindFileReceive;
var
  Buf238: array[1..128] of byte;
  Temp33: file absolute Buf238;
  Buf239: array[1..14] of byte;
  Temp34: string absolute Buf239;
  Buf240: array[1..30] of byte;
  Val37: byte absolute Buf240;
  Temp35: TByteArray43 absolute Buf240;
begin
  if (ConfirmChoice('Delete "Receive Failed" fax files (Y/N)?', 0, 1))<>0 then begin
    fillchar(Val37, 43, 0);
    findfirst(FaxRArea4+'*.'+'AP!', 63, SearchRec(Temp35));
    while DosStatus=0 do begin
      assign(Temp33, FaxRArea4+Temp34);
      erase(Temp33);
      if ioresult<>0 then begin
      end;
      findnext(SearchRec(Temp35));
    end;
  end;
end;
{ Fax recv update. }
procedure FaxRecvUpdate;
begin
  SetFaxData8(FaxRAddr, @RunFaxRecv2);
  SetFaxData2(FaxRAddr, @FaxRecvFindFileCall);
  SetFaxData7(FaxRAddr, @FaxRecvCheckStatus2);
  SetFaxData9(FaxRAddr, @FaxRecvAssignFile);
  if FaxRArea4Value<>0 then begin
    SetFaxData6(FaxRAddr, FaxRArea4);
  end;
  SetFaxClass(FaxRAddr, '');
  SetFaxClass10(FaxRAddr, FaxSFlag6);
  SetFaxClass4(FaxRAddr, FaxSTotal, FaxSFlag4);
end;
{ Mark the start of the interval. }
function DrawFaxRecvModem(Arg: byte): byte;
var
  Buf211: array[1..3] of byte;
  Idx4: integer absolute Buf211;
  Val38: byte;
  Val39: byte absolute Val38;
  Val18: byte;
  Val19: byte absolute Val18;
  Buf212: array[1..2] of byte;
  Num10: word absolute Buf212;
  Buf218: array[1..2] of byte;
  Num12: word absolute Buf218; label Branch;
begin
  DrawFaxRecvModem := 0;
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
  Num10 := EngNum6;
  Num12 := FidoNum7;
  FaxRFlag14 := FaxSFlag3;
  if (Arg=0) and (FaxRFlag14=4) then begin
    FaxQueueSetStatus(FaxRAddrValue, FaxRArea3);
    if FaxRAddrCount=0 then begin
      DrawFaxDial('Could not initialize CAS, falling back ('+LongStr(PortStatus)+')');
      ScanMenuFmt(80);
      FaxRFlag14 := 1;
    end else begin
      FaxRecvUpdate;
      SetFaxQueue(FaxRAddr, @TimeFaxRecv2);
      SetFaxData2(FaxRAddr, @FaxRecvFindFileCall);
      SetFaxData7(FaxRAddr, @FaxRecvCheckStatus2);
      CallNum := 1;
      FaxQueueSetStatus6(FaxRAddr, CallNumValue, 1);
      FaxRArea := 'DCX';
      FaxQueueSetStatus6(FaxRAddr, CallNumValue, 1);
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
    if EngTotal=0 then begin
      DrawFaxDial('Failed to open port');
      goto Branch;
    end;
    FaxRAddrCount := 0;
    FaxClassSetStatus9(FaxRAddrValue, FaxRArea3, EngTotal);
    SetFaxClass11(FaxRAddr, 1);
    if FaxRAddrCount=0 then begin
      DrawFaxDial('Failed to Initialize fax settings');
      goto Branch;
    end;
    FaxRecvUpdate;
  end;
  if Arg<>0 then begin
    FaxRFlag14 := GetFaxClass(FaxRAddr, FaxSFlag2);
    DrawFaxDial('Starting fax retrieve at once...');
    with PFields2(FaxRAddr)^ do begin
      with PFields3(Addr)^ do begin
        with PFields4(Addr2)^ do begin
        end;
      end;
    end;
    with PFields5(EngTotalPtr)^ do begin
      SetFaxClass12(FaxRAddr, 1);
      FaxRFlag4 := 1;
      FaxClassUpdate(FaxRAddr);
    end;
  end else begin
    if FaxSFlag10<>0 then begin
      SetFaxClass2(FaxRAddr, 2400, 0);
    end;
    UpperTermEngDial(FaxSFlag5View, 0);
    WaitTicks(150);
    FlushInBuffer(EngTotal);
    FaxRAddr2View(EngTotal, 1, 1);
    DrawFaxDial('Retrieving modem information...');
    Idx4 := 0;
    repeat
      inc(Idx4);
      Val39 := FaxClassCopyText2(FaxRAddr, POctetAt1(FaxDTotal)^.v, PText60At2(FaxDTotal)^.v, PText60At63(FaxDTotal)^.v,
  PText60At124(FaxDTotal)^.v, 1);
    until (Val39<>0) or (Idx4>5) or (FaxRFlag11=1);
    if Val39<>0 then begin
      POctetAt03(FaxDTotal)^ := 1;
    end else begin
      DrawFaxDial('Unable to identify modem');
      goto Branch;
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
  UserFlag50 := SetuFlag10;
  WriteAt(13, 15, copy(FaxRArea4, 1, 40));
  WriteAt(13, 16, copy(FaxRArea7, 1, 40));
  DrawFaxRecv(FaxRArea2);
  RunFaxRecv4(1);
  Val19 := 0;
  StartClock(7);                                                        { Mark the start of the interval. }
  StartClock(8);
  repeat
    FaxRecvCheckStatusModem;
    if FaxRFlag11<>0 then begin
      StartClock(6);
    end;
    case FaxRFlag11 of
      0: begin
      end;
      1: begin
        Val19 := 1;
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
      Val19 := 1;
    end;
    if (FaxRFlag10=1) and (FaxRTotal>0) and (Val19=0) and (FaxRFlag20<>0) then begin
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
      Val19 := 1;
    end;
  until (Val19<>0) or (HostFlag7<>0);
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
    EngNum6 := Num10;
    FidoNum7 := Num12;
    ReportTermEngAddress(1);
  end;
  CloseWindow;
  FreeFaxPrint(FaxRFlag8);
end;
{ Poll fax recv. }
procedure PollFaxRecv;
var
  Val40: byte;
  Val41: byte absolute Val40;
begin
  repeat
    Val41 := DrawFaxRecvModem(0);
    if Val41<>0 then begin
      StartTone(1000);
      Delay(1000);
      StopTone;
    end;
  until Val41=0;
end;
{ Run fax recv. }
procedure RunFaxRecv7(Arg: TStr79);
begin
  RunExternalProgram(FaxCArea5+'FAXSHOW.EXE', Arg, 1, 0, 1);
end;
{ Run fax recv. }
procedure RunFaxRecv8(Arg: TStr79; Arg2: TStr79; Arg3: TStr79; Arg4: byte);
var
  Val42: byte;
  Val43: byte absolute Val42;
  Val44: byte;
  Val45: byte absolute Val44;
  Buf241: array[1..2] of byte;
  Num13: word absolute Buf241;
  Buf205: array[1..80] of byte;
  Val46: byte absolute Buf205;
  Temp36: TStr79 absolute Buf205;
  { Save the screen for the dialogue. }
  function FaxRecvAssignFileSend(Temp9: TStr79): word;
  var
    Buf242: array[1..2] of byte;
    Num14: word absolute Buf242;
    Buf243: array[1..2] of byte;
    Num15: word absolute Buf243;
    Buf244: array[1..2] of byte;
    Idx5: integer absolute Buf244;
    Buf245: array[1..2] of byte;
    Idx6: integer absolute Buf245;
    Buf210: array[1..254] of byte;
    Val47: byte;
    Val48: byte absolute Val47;
    Val49: byte;
    Buf246: array[0..1] of byte absolute Val49;
    Val50: byte absolute Val49;
    Temp37: string absolute Val49;
    Buf247: array[1..254] of byte;
    Val51: byte absolute Buf247;
    Buf248: array[1..2] of byte;
    Val52: byte absolute Buf248;
    Temp38: string absolute Buf248;
    Buf249: array[1..256] of byte;
    Temp39: text absolute Buf249;
    Buf250: array[1..256] of byte;
    Temp40: text absolute Buf250;
  begin
    Num14 := 0;
    Num15 := 0;
    FaxRecvAssignFileSend := 0;
    assign(Temp39, Temp9);
    assign(Temp40, FaxCArea5+'COVER.TMP');
    reset(Temp39);
    if ioresult=0 then begin
      rewrite(Temp40);
      if ioresult<>0 then begin
        {$I+}close(Temp39); {$I-}
      end else begin
        {$I+}while (byte(eof(Temp39)))=0 do begin{$I-}
          {$I+}readln(Temp39, Temp37); {$I-}
          if (Val50=0) or ((Val50<>0) and (Val48<>37)) then begin
            inc(Num15);
            Idx5 := pos('$', Temp37);
            while Idx5>0 do begin
              Idx6 := Idx5;
              while (Val50>=Idx6) and (Buf246[Idx6]<>32) do begin
                inc(Idx6);
              end;
              dec(Idx6, Idx5);
              Temp38 := copy(Temp37, Idx5, Idx6);
              delete(Temp37, Idx5, Idx6);
              case CountryUpper(Val51) of
                68: begin
                  Temp38 := MenuFmtReadDate;
                end;
                84: begin
                  Temp38 := MenuFmtReadTime2;
                end;
                73: begin
                  Temp38 := FaxRArea3;
                end;
                83: begin
                  Temp38 := Arg2;
                end;
                70: begin
                  Temp38 := FaxRArea8;
                end;
                82: begin
                  Temp38 := FaxRArea9;
                end;
                80: begin
                  Temp38 := FaxRArea10;
                end;
                else begin
                  Val52 := 0;
                end;
              end;
              insert(Temp38, Temp37, Idx5);
              Idx5 := pos('$', Temp37);
            end;
            {$I+}writeln(Temp40, Temp37); {$I-}
          end;
        end;
        close(Temp39);
        close(Temp40);
        if ioresult=0 then begin
          if Num14=0 then begin
            FaxRecvAssignFileSend := Num15;
          end else begin
            FaxRecvAssignFileSend := Num14;
          end;
        end;
      end;
    end;
  end;
begin
  if Arg4<>0 then begin
    Temp36 := FaxCArea5+FaxRArea5;
  end else begin
    Val46 := 0;
  end;
  if Val46<>0 then begin
    Val45 := 0;
    Num13 := FaxRecvAssignFileSend(Temp36);
    if FaxRFlag16<>0 then begin
      ChangeDirectory(FaxCArea5);
      if Num13>0 then begin
        UIFlag41 := 0;
        if FaxCFlag<>0 then begin
          UIFlag41Text := ' /H ';
        end;
        if (RunExternalProgram('COMPOSE.EXE', UIFlag41Text+'COVER.CMP', 1, 0, 0)<>0) and (dosexitcode=0) then begin
          Temp36 := 'COVER.APF';
          Val45 := 1;
        end;
      end;
      ChangeDirectory(ProgFlagView);
    end;
    if Val45=0 then begin
      if RunFaxConv(Temp36)=0 then begin
        if GetFaxConv(Temp36)=1 then begin
          Temp36 := 'COVER.TMP';
        end else begin
          if RunFaxConv2(Temp36, 0, Temp36, 0)=0 then begin
            exit;
          end;
          Temp36 := NamePart(Temp36);
        end;
      end else begin
        Temp36 := NamePart(Temp36);
      end;
    end;
  end;
  Val43 := 0;
  if RunFaxConv(Arg)=0 then begin
    if RunFaxConv2(Arg, 0, Arg, 1)=0 then begin
      exit;
    end;
    Val43 := 1;
  end;
  Arg := fexpand(Arg);
  repeat
    UIFlag41Text := 'Exit';
    CallNum := ShowDialogs2('View fax before sending', 'Send the fax', 'View fax', UIFlag41Text, 4, 1);
    if CallNum=1 then begin
      if (StarFlag5=0) and (StarFlag17<>7) then begin
        ShowDialogsConfiguration;
      end else begin
        SetuNum4 := FaxDialGet(Arg, Arg3, FaxRArea10, FaxRArea8, FaxRArea9, Arg2, Temp36, FaxRFlag15);
        if (SetuNum4<>0) and (SetuNum4<>2) then begin
          OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, FileFlag14, FileFlag14, 0, 0, 0, '');
          WriteColourAt(2, 1, FileFlag14 xor 128, 'Error sending fax, press any key');
          ReadKeyCode;
          CloseWindow;
        end;
        CallNum := 4;
      end;
    end else begin
      if CallNum=2 then begin
        RunFaxRecv7(Arg);
        CallNum := 0;
      end else begin
        if CallNum=3 then begin
          CallNum := 4;
        end;
      end;
    end;
  until (CallNum=4) or (LastKey=27);
  if Val43<>0 then begin
    EraseFile(Arg);
  end;
  LastKey := 0;
end;
{ Window for Send information. }
function ShowFaxRecvPage(var Arg; var Arg2): byte;
var
  Val6: byte;
  Val7: byte absolute Val6;
begin
  ShowFaxRecvPage := 0;
  OpenWindow(CentreCol - 38, 2, CentreCol + 38, 10, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Send information ');
  UserFlag50 := ConfFlag30;
  ProcessWindows(26, 1, 26, 7, DialFlag4);
  WriteAt(26, 0, chr(UserFlag3));
  WriteAt(26, 8, chr(UserFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Send with cover page');
  WriteAt(2, 2, 'Send without cover page');
  WriteAt(2, 3, 'To');
  WriteAt(2, 4, 'Number');
  WriteAt(2, 5, 'From');
  WriteAt(2, 6, 'Subject');
  WriteAt(2, 7, 'Current cover page');
  PutCellAttr(3, 1, FileFlag14);
  ColourRect(2, 2, 2, 5, FileFlag14);
  PutCellAttr(3, 6, FileFlag14);
  PutCellAttr(2, 7, FileFlag14);
  UserFlag50 := SetuFlag10;
  WriteAt(28, 3, FaxRArea9);
  WriteAt(28, 4, FaxRArea10);
  WriteAt(28, 5, FaxRArea8);
  WriteAt(28, 6, string(Arg));
  WriteAt(28, 7, FaxRArea5);
  ProtFlag40 := 1;
  Val7 := 0;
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
    ConfFlag16 := 69;
    ConfFlag17 := 83;
    ConfFlag18 := 84;
    ConfFlag19 := 78;
    ConfFlag20 := 70;
    ConfFlag21 := 85;
    ConfFlag22 := 67;
    LastKey := PickItem(1, 7, ProtFlag40, ConfFlag31, 1, 24, 1);
    if LastKey=13 then begin
      case ProtFlag40 of
        1: begin
          ShowFaxRecvPage := 1;
          byte(Arg2) := 1;
          if FaxRArea10Value<>0 then begin
            Val7 := 1;
          end else begin
            ShowErrorMessage('You must give a fax number!', 1);
          end;
        end;
        2: begin
          ShowFaxRecvPage := 1;
          byte(Arg2) := 0;
          if FaxRArea10Value<>0 then begin
            Val7 := 1;
          end else begin
            ShowErrorMessage('You must give a fax number!', 1);
          end;
        end;
        3: begin
          SetuNum4 := GetTermEng3(28, 3, 30, FaxRArea9);
        end;
        4: begin
          SetuNum4 := GetTermEng3(28, 4, 24, FaxRArea10);
        end;
        5: begin
          SetuNum4 := GetTermEng3(28, 5, 30, FaxRArea8);
        end;
        6: begin
          SetuNum4 := GetTermEng3(28, 6, 40, TStr40(Arg));
        end;
        7: begin
          UserFlag := 1;
          SetuNum4 := GetTermEng3(28, 7, 12, FaxRArea5);
          UserFlag := 0;
          if (FaxRArea5Value<>0) and (ConfirmChoice('Edit cover file', 0, 1)<>0) then begin
            ReportDialogsEditor(FaxCArea5+FaxRArea5);
          end;
        end;
      end;
      LastKey := 0;
    end;
  until (LastKey=27) or (Val7<>0);
  CloseWindow;
end;
{ Window for Send fax menu. }
procedure FaxRecvAssignFileSend2;
var
  Buf238: array[1..128] of byte;
  Temp33: file absolute Buf238;
  Val53: byte;
  Val54: byte absolute Val53;
  Val55: byte;
  Val56: byte absolute Val55;
begin
  OpenWindow(CentreCol - 5, 4, CentreCol + 19, 7, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Send fax menu ');
  WriteAt(2, 1, 'Quick note');
  WriteAt(2, 2, 'File selector');
  ColourRect(2, 1, 2, 2, FileFlag14);
  HelpArea3 := 'Fast note';
  HelpArea4 := 'Use file selector to select a file to fax';
  SetHelpTopic('FAXMANAG.HLP', '');
  HelpBufPtr := @ShowContextHelp;
  ConfFlag16 := 81;
  ConfFlag17 := 70;
  LastKey := PickItem(1, 2, FaxRFlag23, ConfFlag31, 1, 0, 1);
  CloseWindow;
  if LastKey<>27 then begin
    Val54 := FaxSFlag;
    if RunPickCall4(FaxRArea6, FaxRArea9, FaxRArea10, Val54, KeysPosnValue, 1)<>0 then begin
      SetDialer(Val54, 0);
      if (ShowFaxRecvPage(POctetAt108(DialTotalBuffer[KeysPosn])^.v, Val56))<>0 then begin
        if FaxRFlag23=1 then begin
          ImpoFlag8Text := FaxSArea2+'QUICK.TXT';
          if ConfirmChoice('Erase old message', 0, 0)<>0 then begin
            assign(Temp33, ImpoFlag8Text);
            erase(Temp33);
            FidoNum3 := ioresult;
          end;
          if ReportDialogsEditor(ImpoFlag8Text)<>0 then begin
            RunFaxRecv8(ImpoFlag8Text, PText255At108(DialTotalBuffer[KeysPosn])^.v, DialArea29Buffer[POctetAt77(
  DialTotalBuffer[KeysPosn])^.v],
Val56);
          end;
        end else begin
          if FaxRFlag23=2 then begin
            FileMgrClearBuffer(2);
            if ImpoFlag8<>0 then begin
              RunFaxRecv8(ImpoFlag8Text, PText255At108(DialTotalBuffer[KeysPosn])^.v, DialArea29Buffer[POctetAt77(
  DialTotalBuffer[KeysPosn])^.v],
Val56);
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
  if ImpoFlag8<>0 then begin
    if RunFaxConv(ImpoFlag8Text)<>0 then begin
      PhonNum3 := ShowDialogs('Convert fax file to which format', 'PCX', 'DCX (extended PCX)', 0, 1);
      if PhonNum3<>0 then begin
        FidoFlag25 := byte(PhonNum3=2);
        ImpoFlag7 := ConfirmChoice('Reduce width with 50% ?', 0, 0);
        ShowFaxConvError(FidoFlag25, ImpoFlag7, ImpoFlag8Text, 0);
      end;
    end else begin
      RunFaxConv2(ImpoFlag8Text, 1, UIFlag41Text, 0);
    end;
  end;
end;
{ Report fax recv error. }
procedure ReportFaxRecvError;
var
  Val40: byte;
  Val41: byte absolute Val40;
begin
  FileMgrClearBuffer(2);
  if ImpoFlag8<>0 then begin
    Val41 := 0;
    if RunFaxConv(ImpoFlag8Text)=0 then begin
      if RunFaxConv2(ImpoFlag8Text, 0, UIFlag41Text, 0)=0 then begin
        ShowErrorMessage('Error converting', 1);
        exit;
      end;
      ImpoFlag8Text := UIFlag41Text;
      Val41 := 1;
    end;
    RunFaxRecv7(ImpoFlag8Text);
    if Val41<>0 then begin
      EraseFile(ImpoFlag8Text);
    end;
  end;
end;
{ Read a normal or extended key. }
function FaxRecvReadKeyLine(Arg: word; Arg2: word): byte;
var
  Val6: byte;
  Val7: byte absolute Val6;
begin
  FaxRecvReadKeyLine := 0;
  if (Arg mod 10)=0 then begin
    for Val7 := 1 to 25 do begin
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
procedure FaxRecvReadBlockPrint(Arg: TStr79; Arg2: byte; Arg3: byte);
var
  Buf251: array[1..128] of byte;
  Temp41: file absolute Buf251;
  Buf252: array[1..128] of byte;
  Temp42: file absolute Buf252;
  Buf253: array[1..2] of byte;
  Num16: word absolute Buf253;
  Buf254: array[1..2] of byte;
  Num17: word absolute Buf254;
  Buf255: array[1..1024] of byte;
  Val57: byte absolute Buf255;
  Val58: byte;
  Val59: byte absolute Val58;
begin
  if (TOctetView15(Arg).v)=0 then begin
    FileMgrClearBuffer(2);
  end;
  if (ImpoFlag8<>0) or ((TOctetView15(Arg).v)<>0) then begin
    if (TOctetView15(Arg).v)=0 then begin
      if (ConfirmChoice('Are you sure you want to print: '+StrCaseCopyText3(ImpoFlag8Text), 0, 1))=0 then begin
        exit;
      end;
    end else begin
      ImpoFlag8Text := Arg;
    end;
    Val59 := 0;
    if RunFaxConv(ImpoFlag8Text)=0 then begin
      if (GetFaxConv(ImpoFlag8Text)=1) and ((TOctetView15(Arg).v)=0) and (ConfirmChoice('Copy raw text file to printer ?',
  0,
1)<>0) then begin
        ShowTermUtil('Printing');
        assign(Temp41, ImpoFlag8Text);
        assign(Temp42, FaxRArea7);
        reset(Temp41, 1);
        rewrite(Temp42, 1);
        repeat
          blockread(Temp41, Val57, 1024, Num16);                        { Read the next block. }
          blockwrite(Temp42, Val57, Num16, Num17);
        until (Num16=0) or (Num17<>Num16);
        close(Temp41);
        close(Temp42);
        FidoNum3 := ioresult;
        CloseWindow;
        exit;
      end;
      RunFaxConv2(ImpoFlag8Text, 0, UIFlag41Text, 0);
      Val59 := 1;
      ImpoFlag8Text := UIFlag41Text;
    end;
    OpenWindow(CentreCol - 30, 5, CentreCol + 30, 14, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Printing ');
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
      FaxPrintSetStatus9(FaxRFlag8Count, FaxRFlag9, FaxRArea7, ImpoFlag8Text);
      {$I+}writeln(output); {$I-}
      case PortStatus of
        0: begin
          {$I+}writeln(output, ImpoFlag8Text, ' printed successfully'); {$I-}
          FaxRecvAssignFile2(ImpoFlag8Text, 'AP$');
        end;
        2926: begin
          {$I+}writeln(output, 'Print canceled'); {$I-}
        end;
        else begin
          {$I+}writeln(output, 'Error: ', RunApMisc(PortStatus), chr(46)); {$I-}
        end;
      end;
      FreeFaxPrint(FaxRFlag8);
      if Val59<>0 then begin
        EraseFile(ImpoFlag8Text);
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
  Buf256: array[1..62] of byte;
  Temp43: TStr60 absolute Buf256;
  Buf257: array[1..62] of byte;
  Temp44: TStr60 absolute Buf257;
  Val60: byte;
  Val61: byte absolute Val60;
  Buf258: array[1..9] of byte;
  Temp45: TStr8 absolute Buf258;
begin
  if ReportTermUtilPassword(8)<>0 then begin
    getmem(FaxDTotalPtr, 185);
    fillchar(FaxDTotalPtr^, 185, 0);
    POctetAt1(FaxDTotal)^.v := 48;
    Temp45 := PhonArea4;
    if (FidoFlag27<>0) and (Temp45<>FaxRArea6) then begin
      PhoneIOWriteBlockPhonebook(0);
    end;
    PhonArea4 := FaxRArea6;
    Temp43 := FileFlag17View;
    FileFlag17View := fexpand(FaxRArea4);
    Temp44 := FileFlag24View;
    FileFlag24View := fexpand(FaxCArea5);
    Val61 := FileFlag23;
    FileFlag23 := 0;
    OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
    TransEdUpdate3(0);
    DrawTermLogoFax;
    if FaxSFlag2=0 then begin
      ShowFaxSetupError;
    end;
    OpenWindow(4, 6, 30, 21, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Fax manager ');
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
    PutCellAttr(2, 1, FileFlag14);
    PutCellAttr(2, 1, FileFlag14);
    PutCellAttr(12, 2, FileFlag14);
    PutCellAttr(8, 3, FileFlag14);
    ColourRect(2, 4, 2, 5, FileFlag14);
    PutCellAttr(4, 6, FileFlag14);
    ColourRect(2, 7, 2, 10, FileFlag14);
    PutCellAttr(4, 11, FileFlag14);
    PutCellAttr(7, 12, FileFlag14);
    PutCellAttr(2, 13, FileFlag14);
    PutCellAttr(7, 14, FileFlag14);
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
      ImpoFlag8Text := 'RIGSMHCVPFXLEO';
      for CallNum := 1 to 14 do begin
        ConfFlag15Buffer[CallNum] := ImpoFlag8Buffer[CallNum];
      end;
      SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      ConfNumCount := 19136801;
      ConfFlag3 := 1;
      LastKey := PickItem(1, 14, FaxRFlag22, ConfFlag31, 1, 25, 1);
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
            SetDialer(FaxSFlag, 0);
            if (EngTotal<>0) and (GetMemory(1)<>0) then begin
              OpenWindow(CentreCol - 30, 4, CentreCol + 30, 12, TranFlag4, TranFlag5, 3, 1, TranFlag5,
  ' Forced Receive ');
              {$I+}writeln(output, ' Waiting for connection, ESC to abort'); {$I-}
              WriteReceive(1, 0);
              TermEngClearBuffer;
              WaitTicks(100);
              UpperTermEngDial(DialBuf2View, 0);
              StartClock(6);                                            { Mark the start of the interval. }
              while (UpperHostModeFax(1)=0) and (ElapsedSecs(6)<45) and (LastKey<>27) do begin
                if KeyReady<>0 then begin
                  LastKey := ReadKeyCode;
                end;
                if TermEngCopyData(ImpoFlag6)<>0 then begin
                  if ImpoFlag6=10 then begin
                    {$I+}write(output, #10' '); {$I-}
                  end else begin
                    {$I+}write(output, chr(ImpoFlag6)); {$I-}
                  end;
                end;
              end;
              CloseWindow;
              if UpperHostModeFax(1)<>0 then begin
                FaxPickUpdate2;
              end;
              FaxPickUpdate3(1);
              ReportDialogsCarrier2(1);
            end;
          end;
          3: begin
            ShowErrorMessage('Soon available', 1);
          end;
          4: begin
            FaxRecvAssignFileSend2;
          end;
          5: begin
            ShowFaxCoverFile;
          end;
          6: begin
            CallNum := ShowDialogs2('Schedule action', 'Append fax', 'Edit event file', 'Reset event file', 0, 1);
            if CallNum=1 then begin
              ShowErrorMessage('Not available yet', 1);
            end else begin
              if CallNum=2 then begin
                ReportDialogsEditor(FaxCArea5+'FAXEVENT.TXT');
              end else begin
                if CallNum=3 then begin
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
            FaxRecvReadBlockPrint('', 1, 0);
          end;
          10: begin
            FileMgrClearBuffer(1);
          end;
          11: begin
            PhoneBkUpdate2(-2);
          end;
          12: begin
            ReportDialogsList(DialArea31, 1);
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
    until (LastKey=27) or (HostFlag7<>0);
    CloseWindow;
    CloseWindow;
    if FidoFlag27<>0 then begin
      PhoneIOWriteBlockPhonebook(0);
    end;
    PhonArea4 := Temp45;
    FileFlag23 := Val61;
    FileFlag17View := Temp43;
    FileFlag24View := Temp44;
    freemem(FaxDTotalPtr, 185);                                         { Return the work area to the heap. }
    SetDialer(ImpoFlag, 0);
    ReportDialogsCarrier3(ModeFlag4, ModeFlag8);
  end;
end;
{ Allocate the work area. }
procedure FaxRecvAllocBufferReceive(Arg: string);
var
  Val62: byte;
  Val63: byte absolute Val62; label Branch2;
begin
  getmem(FaxDTotalPtr, 185);
  fillchar(FaxDTotalPtr^, 185, 0);
  POctetAt1(FaxDTotal)^.v := 48;
  if WordAt(Arg, 2)='/RECEIVE' then begin
    PollFaxRecv;
  end else begin
    if WordAt(Arg, 1)='/PRINT' then begin
      FaxRecvReadBlockPrint(WordAt(Arg, 2), 0, 0);
    end else begin
      if WordAt(Arg, 1)='/CONVERT' then begin
        ImpoFlag8Text := WordAt(Arg, 2);
        if GetStrUtil8([58, 92], ImpoFlag8Text)=0 then begin
          ImpoFlag8Text := AddBackslash(ShellDirectory)+ImpoFlag8Text;
        end;
        if RunFaxConv(ImpoFlag8Text)=0 then begin
          if RunFaxConv2(ImpoFlag8Text, 0, ImpoFlag8Text, 0)=0 then begin
          end;
        end else begin
          FidoFlag25 := byte(pos('/DCX', Arg)<>0);
          ImpoFlag7 := byte(pos('/HALF', Arg)<>0);
          ShowFaxConvError(FidoFlag25, ImpoFlag7, ImpoFlag8Text, 0);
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
            for CallNum := 1 to paramcount do begin
              Arg := Arg+paramstr(CallNum)+' ';
            end;
            if FidoFlag12<>0 then begin
              PhoneIOReadBlockPhonebook;
              if FidoFlag27<>0 then begin
                PhonArea4 := FaxRArea6;
                KeysPosn := 0;
              end;
            end;
            Val63 := 0;
            ImpoFlag8Text := WordAt(Arg, 3);
            if RunFaxConv(ImpoFlag8Text)=0 then begin
              if RunFaxConv2(ImpoFlag8Text, 0, ImpoFlag8Text, 1)=0 then begin
                HostFlag7 := 6;
                exit;
              end;
              Val63 := 1;
            end;
            HostFlag7 := FaxDialGet(ImpoFlag8Text, StarFlag22View, WordAt(Arg, 4), FaxRArea8, ReplaceChars(paramstr(5),
  [95], 32),
ReplaceChars(paramstr(6), [95], 32), FaxRArea5, FaxRFlag15);
            if Val63<>0 then begin
              EraseFile(ImpoFlag8Text);
            end;
          end else begin
            if WordAt(Arg, 1)='/FAX' then begin
              freemem(FaxDTotalPtr, 185);                               { Return the work area to the heap. }
              FaxRecvAllocBufferFile;
              goto Branch2;
            end else begin
              HostFlag7 := 6;
            end;
          end;
        end;
      end;
    end;
  end;
  freemem(FaxDTotalPtr, 185);
  Branch2: ;
  LastKey := 65535;
end;
end.
