{ Transfer control. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ExtProto;
interface
uses Imports;
procedure UpdateEscape(Arg4: byte);
procedure ExtProtoUpdateDownload(Arg4: pointer);
procedure ExtProtoUpdateExtProto(Arg4: pointer);
procedure ExtProtoUpdateExtProto2(Arg4: longint);
procedure ExtProtoUpdateFile(Arg6: byte; Arg7: byte; Arg4: byte);
procedure ExtProtoUpdateExtProto6(Arg6: pointer; Arg7: byte; Arg4: byte);
procedure ExtProtoUpdateExtProto7(Arg4: longint);
function WriteRemove: byte;
procedure ExtProtoSetDownload2(Arg7: longint; Arg4: byte);
function GetArchive(Arg4: TStr79): byte;
function ExtProtoSetReset(Arg4: pointer): byte;
procedure ExtProtoUpdateExtProto8(Arg6: longint; Arg4: pointer);
procedure ExtProtoUpdateExtProto10(Arg8: longint; Arg9: byte; Arg5: byte; Arg6: byte; Arg4: TStr79);
implementation
procedure ClearExtProto(Arg9: byte; Arg5: byte; Arg6: byte; Arg15: real); near; forward;
function GetExtProto(Arg15: byte): TStr4; near; forward;
procedure ExtProtoUpdateExtProto3; near; forward;
procedure ExtProtoUpdateExtProto4; near; forward;
procedure ExtProtoUpdateExtProto5; near; forward;
function ExtProtoGetExtProto: byte; near; forward;

{ Call WinPickUpdateWinPick17 and TermKeysUpdateTermKeys18. }
procedure UpdateEscape(Arg4: byte);

begin
  if GetApCom3(longint(EngArea8)) and ExtPArea2 then begin
    WinPickUpdateWinPick17;
    TermKeysUpdateTermKeys18('Press Escape to abort hangup     ');
    StartClock(6);                                                    { Mark the start of the interval. }
    while not GetScreSave and (word(Arg4)>ElapsedSecs(6)) do begin
      WriteAt(33, 2, NumberField(word(Arg4)-ElapsedSecs(6), 2));
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
    if GetScreSave then begin
      LastKey := ScreSaveGetScreSave;
      if LastKey<>27 then begin
        ReportDialogsCarrier2(0);
      end;
    end else begin
      ReportDialogsCarrier2(0);
    end;
    LastKey := 27;                                                    { Check the keyboard input. }
  end;
end;


{ Update ExtPArea6, ExtPArea2, LastKey and call FindFirst. }
procedure ExtProtoUpdateDownload(Arg4: pointer);
var
  Value: boolean;

begin
  repeat
    if (PFields(PPointer(Arg4)^)^.f>1) and (PFields2(PPointer(Arg4)^)^.f=58) then begin
      ExtPArea6 := FaxTablGetFaxTabl5(PFields3(PPointer(Arg4)^)^.f-64);
    end else begin
      ExtPArea6 := FaxTablGetFaxTabl5(0);
    end;
    { Start the directory search. }
    FindFirst(AddBackslash(PFields4(PPointer(Arg4)^)^.f)+'*.*', 32, PbSeArea408);
    if DosStatus=3 then begin
      ExtPArea6 := 0;
    end;
    if ExtPArea6<=0 then begin
      TermKeysUpdateTransfer(3);
      TermKeysUpdateTermKeys20('Path not available for download', 40, 1);
      Value := ExtPArea2;
      ExtPArea2 := true;
      UpdateEscape(30);
      ExtPArea2 := Value;
      if GetApCom3(longint(EngArea8)) then begin
        repeat
          { Check the keyboard input. }
          LastKey := TermKeysGetTermKeys30(CnstArea23View[ExtPArea29], 'New download path', 45, SetuArea-SetuArea2);
          CnstArea23View[ExtPArea29] := AddBackslash(TrimChars(CnstArea23View[SetuArea87], [32]));
        until (LastKey=27) or TermScrFindDirectory(CnstArea23View[SetuArea87]);
      end;
      SetDestinationDirectory(Arg4, CnstArea23View[ExtPArea29]);
    end;
  until (LastKey=27) or ((ExtPArea6>=1) or not GetApCom3(longint(EngArea8)));
end;


{ Call WriteAt. }
procedure ExtProtoUpdateExtProto(Arg4: pointer);

begin
  if (ExtPArea26<>0) and (ExtPArea38<>0) then begin
    exit;
  end;
  if PFields(PPointer(Arg4)^)^.f=0 then begin
    WriteAt(13, 16, PadRight(copy(StarArea19, 1, 45), 45));
  end else begin
    WriteAt(13, 16, PadRight(StrUtilGetStrUtil50(PFields4(PPointer(Arg4)^)^.f, 46), 46));
  end;
end;


{ Update WinPArea18, UserArea76, ExtPArea20 and call TaskEnvUpdateTaskEnv5. }
procedure ExtProtoUpdateExtProto2(Arg4: longint);
var
  Value: boolean;
  Temp: TByteArray9;  { temp }

begin
  { Test for timeout. }
  if not ZmodArea9 or ((ExtPArea26<>0) and (ExtPArea38<>0) or (not TimerExpired(ExtPArea32) or (GetApAbsPcl(pointer(
  Arg4))=0))) then begin
    exit;
  end;
  if not ModeArea4 then begin
    if SetuArea84<>0 then begin
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
    end else begin
      TaskEnvUpdateTaskEnv5;
    end;
  end else if EngArea24=#5 then begin
    WinPArea18 := false;
    { Display the text with its screen attribute. }
    WriteColourAt(1, 1, char(7), 'capi>  '+DigiArea+'        R:'+PadRight(LongStr(DgroArea149), 6)+copy(LongStr(word(
    DgroArea150)), 1, 1)+'T:'+PadRight(LongStr(DgroArea152), 18)+DigiArea2+'        '+PadRight(PFields5(DigiArea7)^.f,
  20));
    WinPArea18 := true;
  end;
  NewTimer(ExtPArea32Value, 1);
  UserArea76 := SetuArea17;
  if ExtPArea21<40 then begin
    if ExtPArea20<ExtPArea21 then begin
      ExtPArea20 := ExtPArea21;
    end;
    if ExtPArea13<>0 then begin
      if ExtPArea20<=40 then begin
        WriteAt(ExtPArea20+17, 12, '±');
        inc(ExtPArea20);
      end;
      if ExtPArea20>40 then begin
        ExtPArea20 := ExtPArea21;
        ExtPArea13 := 0;
      end;
    end else begin
      if ExtPArea20<=40 then begin
        WriteAt(ExtPArea20+17, 12, '°');
        inc(ExtPArea20);
      end;
      if ExtPArea20>40 then begin
        ExtPArea20 := ExtPArea21;
        ExtPArea13 := 1;
      end;
    end;
  end;
  if ElapsedSecs(1) mod 5=0 then begin
    Value := TermEngGetTermEng11(FidoArea20, FidoArea21);
  end;
end;


{ Fill the buffer at Temp4.f. }
procedure ClearExtProto(Arg9: byte; Arg5: byte; Arg6: byte; Arg15: real);
var
  Temp2: real;  { copied from 100.0 }
  Value2: byte;
  Temp3: TStr50;  { argument to WriteAt }
  Temp4: TFields6 absolute Temp3;
  Value3: byte absolute Temp3;

begin
  Temp2 := 100.0/word(Arg6);
  Value2 := trunc(Arg15*100.0/Temp2);
  if Value2>Arg6 then begin
    Value2 := Arg6;
  end;
  fillchar(Temp4.f, Value2, 219);                                     { Initialise the work area. }
  Value3 := Value2;
  if Value2<>0 then begin
    WriteAt(Arg5, Arg9, Temp3);
  end;
  ExtPArea21 := Value2+1;
end;


{ Dispatch on PortResult and call WriteAt. }
procedure ExtProtoUpdateFile(Arg6: byte; Arg7: byte; Arg4: byte);
var
  Value: TByteArray1;
  Num: TStr50;

begin
  if ((ExtPArea26=0) or (ExtPArea38=0)) and (PortResult<>DgroArea20) then begin
    WriteAt(Arg7, Arg6, RepeatChar(32, 45));
    case PortResult of
      5000: begin
        Num := 'Sending unpacked netmail';
      end;
      5001: begin
        Num := 'Nothing to send';
      end;
      5002: begin
        Num := 'Making file request';
      end;
      5003: begin
        Num := 'Sending files';
      end;
      5004: begin
        Num := copy('File not found '+PbFiArea2, 1, 45);              { Extract the required part of the string. }
      end;
      5005: begin
        Num := copy('Skipping nul file '+PbFiArea2, 1, 45);
      end;
      5006: begin
        Num := copy('Truncating '+PbFiArea2, 1, 45);
      end;
      5007: begin
        Num := copy('Deleting '+PbFiArea2, 1, 45);
      end;
      6000: begin
        Num := 'Auto RTS low while writing activated';
      end;
      9950: begin
        Num := 'Skipping file';
      end;
      9951: begin
        Num := 'Out of diskspace, skipping file';
      end;
    else
      Num := RunApMisc(PortResult mod 10000);
    end;
    WriteAt(Arg7, Arg6, Num);
  end;
end;


{ Test Arg15=0 before continuing. }
function GetExtProto(Arg15: byte): TStr4;

begin
  if Arg15=0 then begin
    GetExtProto := 'sent';
  end else begin
    GetExtProto := 'rcvd';
  end;
end;


{ Update ExtPArea13, ExtPArea20, ExtPArea21 and call WriteAt. }
procedure ExtProtoUpdateExtProto3;

begin
  if (ExtPArea26<>0) and (ExtPArea38<>0) then begin
    exit;
  end;
  WriteAt(18, 12, RepeatChar(176, 40));
  ExtPArea13 := 1;
  ExtPArea20 := 1;
  ExtPArea21 := 1;
  NewTimer(ExtPArea32Value, 1);                                       { Start the timeout. }
end;


{ Call WriteAt. }
procedure ExtProtoUpdateExtProto4;

begin
  if (ExtPArea26<>0) and (ExtPArea38<>0) then begin
    exit;
  end;
  WriteAt(18, 12, RepeatChar(219, 40));
end;


{ Call WriteColourAt and WriteAt. }
procedure ExtProtoUpdateExtProto5;
var
  Value: byte;

begin
  if (ExtPArea26=0) or (ExtPArea38=0) then begin
    for Value := 0 to 11 do begin
      WriteColourAt(0, Value, char(7), RepeatChar(32, 80));           { Display the text with its screen attribute. }
      WriteAt(0, 22-Value, RepeatChar(32, 80));
      ApTimerUpdateApTimer2(10);
      if GetScreSave then begin
        break;
      end;
    end;
    WriteColourAt(0, 10, char(1), RepeatChar(196, 80));
    for Value := 0 to 39 do begin
      WriteColourAt(Value, 10, char(1), ' Ä');
      WriteAt(79-Value, 10, 'Ä ');
      ApTimerUpdateApTimer2(10);
      if GetScreSave then begin
        exit;
      end;
    end;
  end;
end;


{ Call Intr and compute the return value. }
function ExtProtoGetExtProto: byte;
var
  Temp2: TByteArray5;  { temp2 }
  Value2: byte;
  Value4: byte;
  Temp5: TByteArray6;  { argument to ofs }
  Num2: TByteArray2;
  Temp6: word;  { temp6 }
  Total: TByteArray8;  { total }
  Num3: word;
  Num4: word;
  Num5: word;
  Num6: word;

begin
  Num6 := 36866;
  Num3 := ord(ModeArea5)-1;
  Num4 := 13;
  Temp6 := sseg;
  Num5 := ofs(Temp5);
  Intr(20, Num6);                                                     { Call the Serial BIOS. }
  if (Num6=0) and (Num4=13) then begin
    ExtProtoGetExtProto := Value4;
  end else begin
    ExtProtoGetExtProto := 1;
  end;
end;


{ Write "Bitte upgraden" and other text. }
procedure ExtProtoUpdateExtProto6(Arg6: pointer; Arg7: byte; Arg4: byte);
var
  Total2: longint;  { total2 }
  Temp: real;  { temp }
  Num2: real;
  Temp6: word;  { temp6 }
  Num7: longint;
  Total: longint;  { total }
  Num3: word;
  Value5: byte;
  Temp7: TStr20;  { temp7 }
  Num: word;
  Flag: boolean;  { boolean for ExtProtoUpdateExtProto6 }
  Temp8: TByteArray1;  { temp8 }
  Num8: word;
  Temp9: TByteArray20;  { temp9 }

  { Write "Bitte upgraden" and other text. }
  procedure ExtProtoWriteFile;

  begin
    if Total>0 then begin
      Num2 := ExtPArea8-GetInitialFilePos(Arg6);
      TransferRate := Num2/(Total/18.20000000001164);
    end else begin
      TransferRate := DialArea21 div 10;
    end;
    TransferRate := (int(word(ProtArea40))/100.0+1.0)*TransferRate;
    if TransferRate<0.0 then begin
      TransferRate := 0.0;
    end;
    ApAbsPclUpdateApAbsPcl20(Arg6, trunc(TransferRate)*10);
  end;


begin
  if (Arg7<>0) and ((ExtPArea4<>1) or (ExtPArea23<>0)) then begin
    ExtPArea3 := 1;
    if (ExtPArea26<>0) and (ExtPArea38<>0) then begin
      WinPickUpdateWinPick17;
      { Save the screen for the dialogue. }
      OpenWindow(1, 1, char(33), char(7), UserArea26, UserArea28, 3, 0, UserArea27, ' Blind transfer ');
      if ExtPArea37=1 then begin
        WriteAt(2, 1, 'Receiving file');
      end else begin
        WriteAt(2, 1, 'Sending file');
      end;
      WriteAt(2, 4, 'CPS/Errors');
      WriteAt(2, 5, 'H Hangup');
      if (GetProtocol(Arg6) in [6, 10]) and (ExtPArea37=1) then begin
        WriteAt(18, 5, 'S Skip file');
      end;
      WriteAt(11, 5, YesNo(ExtPArea2));
    end else begin
      if ScreenRows=#25 then begin                                    { Allow for the current screen height. }
        ExtPArea5 := 1;
        OpenWindow(1, 1, ScreenCols, char(1), char(7), char(7), 0, 0, char(0), '');
      end;
      UpdateDeviDial(1);
      OpenWindow(ord(ScreenCols)-79, ord(ScreenRows)-23, ScreenCols, char(ord(ScreenRows)-1), UserArea26, UserArea28, 3,
  0, UserArea27, '');
      RunWindows4;
      UpdateOpCrt9(ord(ScreenCols)-18, ord(ScreenRows)-21, ord(ScreenCols)-1-1, ord(ScreenRows)-1-1);
      UserArea76 := UserArea26;
      ProcessWindows(59, 1, 59, 21, ord(DialArea4));
      PutCellChar(59, 0, ModeArea2);
      PutCellChar(59, 22, ModeArea3);
      WriteAt(0, 7, UserArea11+RepeatChar(ord(UserArea10), 58)+SmarArea3);
      WriteAt(0, 11, UserArea11+RepeatChar(ord(UserArea10), 58)+SmarArea3);
      WriteAt(0, 18, UserArea11+RepeatChar(ord(UserArea10), 58)+SmarArea3);
      ProcessWindows(30, 1, 30, 10, ord(DialArea4));
      PutCellChar(30, 0, ModeArea2);
      PutCellChar(30, 11, char(193));
      PutCellChar(30, 7, CfgArea);
      ProcessWindows(11, 12, 11, 17, ord(DialArea4));
      PutCellChar(11, 11, char(194));
      PutCellChar(11, 18, CfgArea);
      ProcessWindows(11, 19, 11, 21, ord(DialArea4));
      PutCellChar(11, 22, ModeArea3);
      ProcessWindows(31, 19, 31, 21, ord(DialArea4));
      PutCellChar(31, 18, char(194));
      PutCellChar(31, 22, ModeArea3);
      WriteAt(61, 0, HostArea4+' File transfer '+HostArea3);
      ColourRect(62, 0, 76, 0, ord(UserArea27));
      UserArea76 := UserArea28;
      WriteAt(2, 1, 'Protocol');
      WriteAt(2, 2, 'Check/size');
      WriteAt(2, 3, 'File name');
      WriteAt(2, 4, 'File size');
      WriteAt(2, 5, 'Bytes '+GetExtProto(ExtPArea37));
      WriteAt(2, 6, 'Bytes left');
      WriteAt(2, 8, 'Throughput');
      WriteAt(2, 9, 'Efficiency');
      WriteAt(2, 10, 'Diskspace');
      WriteAt(32, 1, 'Total errors');
      WriteAt(32, 2, 'Total blocks');
      WriteAt(32, 3, 'Blocks '+GetExtProto(ExtPArea37));
      WriteAt(32, 4, 'Blocks left');
      WriteAt(32, 5, 'Total '+StrUtilCopyData(CallArea17, 5));
      WriteAt(32, 6, 'Costs '+StrUtilCopyData(CallArea17, 5));
      WriteAt(32, 8, 'Estimated time');
      WriteAt(32, 9, 'Elapsed time');
      WriteAt(32, 10, 'Remaining time');
      WriteAt(2, 12, 'Progress');
      WriteAt(2, 13, 'Connect');
      WriteAt(2, 14, 'Status');
      WriteAt(2, 15, 'Log');
      WriteAt(2, 16, 'Path');
      WriteAt(2, 17, 'Device');
      if (ExtPArea4<>1) and (ExtPArea37=1) then begin
        PutCellAttr(2, 16, ModeArea37);
      end;
      WriteAt(2, 19, 'Info');
      WriteAt(2, 20, 'Hangup');
      WriteAt(2, 21, 'Skip');
      WriteAt(13, 19, 'RTS write');
      WriteAt(13, 20, 'Hardflow');
      WriteAt(13, 21, 'Softflow');
      WriteAt(33, 19, 'ISDN B-channels');
      WriteAt(33, 20, #24' Add');
      WriteAt(33, 21, #25' Remove');
      if ProtArea3>0 then begin
        Num8 := ExtProtoGetExtProto;
        if GetApCom3(longint(EngArea8)) and (Num8=0) then begin
          Num8 := 1;
        end;
        WriteColourAt(49, 19, SetuArea17, LongStr(Num8));             { Display the text with its screen attribute. }
        if DgroArea302<>0 then begin
          WriteAt(51, 19, '(cFos)');
        end;
        ColourRect(33, 20, 33, 21, ord(ModeArea37));
      end;
      ColourRect(2, 19, 2, 20, ord(ModeArea37));
      if (GetProtocol(Arg6) in [6, 10]) and (ExtPArea37=1) then begin
        PutCellAttr(2, 21, ModeArea37);
      end;
      UserArea76 := SetuArea17;
      WriteAt(26, 8, 'CPS');
      with PView(PPointer(PPointer(Arg6)^)^)^ do begin
        WriteAt(13, 17, CnstAreaView[ord(ExtPArea30)].a);
        WriteAt(13, 13, StrUtilGetStrUtil50(DialArea6, 46));
        Flag := GetApCom(longint(PPointer(PPointer(Arg6)^)^))<>0;
        if Flag then begin
          WriteAt(23, 21, 'Xon/Xoff');
        end else begin
          WriteAt(23, 21, 'Off');
        end;
        Flag := GetApCom2(longint(PPointer(PPointer(Arg6)^)^))<>0;
        if Flag then begin
          if PbSeArea23View[ord(ExtPArea30)].a then begin
            WriteAt(23, 20, 'CTS/RTS');
          end else if CnstArea101View[ord(ExtPArea30)].a<>0 then begin
            WriteAt(23, 20, 'DSR/DTR');
          end;
        end else begin
          WriteAt(23, 20, 'Off');
        end;
      end;
      WriteAt(23, 19, YesNo(boolean(CnstArea102View[ord(ExtPArea30)].a)));
      WriteAt(9, 20, copy(YesNo(ExtPArea2), 1, 1));
      if ExtPArea37=1 then begin
        ExtProtoUpdateExtProto(Arg6);
        WriteAt(16, 10, StrUtilCopyText3(ExtPArea6, 13));
      end;
      ExtPArea12 := 0;
      ExtPArea9 := 0;
      ExtPArea10 := 0;
      ExtPArea11 := 0;
      if SupportsBatch(Arg6) and ((ExtPArea37=0) and (ExtPArea23<>0) or (ExtPArea37=1) and (GetProtocol(Arg6) in [6,
  10])) then begin
        if ExtPArea37=0 then begin
          SetFileList(ExtPArea, longint(XferArea));
          SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
          PFields10(PPointer(ExtPArea)^)^.f := 1;
          PFields11(PPointer(ExtPArea)^)^.f := 0;
          while ApAbsPclSetStatus4(ExtPArea, PbFiArea2) do begin
            FindFirst(PbFiArea2, 32, PbSeArea408);                    { Start the directory search. }
            if DosStatus=0 then begin
              inc(ExtPArea9);
              inc(ExtPArea10, NodeArea16);
            end;
          end;
          PFields10(PPointer(ExtPArea)^)^.f := 1;
          PFields11(PPointer(ExtPArea)^)^.f := 0;
          ZmodArea4 := ExtPArea9;
          ZmodArea5 := ExtPArea10;
        end;
        ExtPArea12 := 1;
        { Display the text with its screen attribute. }
        WriteColourAt(59, 7, UserArea26, 'Å'+RepeatChar(196, 19)+'´');
        UserArea76 := UserArea28;
        WriteAt(61, 1, 'Bytes');
        WriteAt(61, 2, 'Time left');
        WriteAt(61, 3, 'Files left');
        WriteAt(61, 4, 'Bytes');
        WriteAt(61, 5, 'Complete');
        WriteAt(61, 6, CallArea17);
        UserArea76 := SetuArea17;
        if ExtPArea10>0 then begin
          WriteAt(66, 1, StrUtilCopyText3(ExtPArea10, 12));
        end;
        UpdateOpCrt9(ord(ScreenCols)-18, ord(ScreenRows)-15, ord(ScreenCols)-1-1, ord(ScreenRows)-1-1);
      end;
      if SetuArea10=139 then begin
        UserArea76 := ModeArea37;
        if PbSeArea57=49 then begin
          writeln(StdOutput, 'Bitte upgraden');                       { Finish the output line. }
        end else begin
          writeln(StdOutput, 'Please upgrade');
        end;
      end;
      UserArea76 := SetuArea17;
      WriteAt(17, 1, BlockProtocolsView[GetProtocol(Arg6)]);
      ExtProtoUpdateExtProto3;
    end;
  end;
  if (ExtPArea26<>0) and (ExtPArea38<>0) then begin
    ExtPArea7 := GetFileSize(Arg6);
    Temp6 := GetBlockSize(Arg6);
    Num7 := GetBytesRemaining(Arg6);
    ExtPArea8 := GetApAbsPcl(Arg6);
    Total := GetElapsedTics(Arg6);
    if (ExtPArea7>0) and (Temp6<ExtPArea7) then begin
      ExtProtoWriteFile;
      WriteAt(2, 2, PadRight(UpdateApmiApmo4(GetFilename(Arg6)), 12));
      WriteAt(15, 2, 'Size'+NumberField(ExtPArea7, 11));
      if ExtPArea7>0 then begin
        WriteAt(2, 3, LongStr(ExtPArea8*100 div ExtPArea7)+'%   ');
      end;
      WriteAt(17, 3, NumberField(ExtPArea8, 13));
      WriteAt(14, 4, NumberField(trunc(TransferRate), 5));
      WriteAt(23, 4, NumberField(GetTotalErrors(Arg6), 3));
    end;
    UpdateOpCrt5(2, 3);
  end else if TimerExpired(ExtPArea33) then begin
    NewTimer(ExtPArea33Value, 6);                                     { Start the timeout. }
    UserArea76 := SetuArea17;
    with PView2(PPointer(Arg6)^)^ do begin
      Temp6 := GetBlockSize(Arg6);
      ExtPArea7 := GetFileSize(Arg6);
      Num7 := GetBytesRemaining(Arg6);
      ExtPArea8 := GetApAbsPcl(Arg6);
      Total := GetElapsedTics(Arg6);
      Num3 := GetBlockNum(Arg6);
      case GetCheckType(Arg6) of
        0: begin
          Temp7 := 'None';
        end;
        1: begin
          Temp7 := 'Chksum';
        end;
        2: begin
          Temp7 := 'Chksum2';
        end;
        3: begin
          Temp7 := 'Crc16';
        end;
        4: begin
          Temp7 := 'Crc32';
        end;
        5: begin
          Temp7 := 'CrcKer';
        end;
      end;
      if (ExtPArea9=0) and (ZmodArea4>0) then begin
        ExtPArea9 := ZmodArea4;
        ExtPArea10 := ZmodArea5;
      end;
      WriteAt(17, 2, PadRight(copy(Temp7+'/'+LongStr(Temp6), 1, 12), 12));
      WriteAt(17, 3, PadRight(UpdateApmiApmo4(GetFilename(Arg6)), 12));
      WriteAt(17, 4, PadRight(FormatStrUtil(pointer(ExtPArea7)), 12));
      WriteAt(17, 5, PadRight(FormatStrUtil(pointer(ExtPArea8)), 12));
      WriteAt(17, 6, PadRight(FormatStrUtil(pointer(Num7)), 12));
      WriteAt(49, 1, StrUtilCopyData(FormatStrUtil(pointer(longint(GetTotalErrors(Arg6)))), 9));
      if ProtArea3>0 then begin
        { Display the text with its screen attribute. }
        WriteColourAt(49, 19, SetuArea17, LongStr(word(ExtProtoGetExtProto)));
      end;
      if ZmodArea9 then begin
        if (pointer(ExtPArea7)=nil) or (Temp6=0) then begin
          Num := 0;
        end else begin
          Num := ExtPArea7 div Temp6+1;
        end;
        WriteAt(49, 2, StrUtilCopyData(FormatStrUtil(pointer(longint(Num))), 9));
        if ExtPArea37=1 then begin
          WriteAt(16, 10, StrUtilCopyText3(ExtPArea6-ExtPArea8, 13));
        end;
        WriteAt(49, 3, StrUtilCopyData(FormatStrUtil(pointer(longint(Num3))), 9));
        if Temp6<>0 then begin
          Total2 := (Temp6-1+Num7) div Temp6;
          WriteAt(49, 4, StrUtilCopyData(FormatStrUtil(pointer(Total2)), 9));
        end;
        if PbSeArea373<>0 then begin
          WriteAt(50, 5, StrUtilDeleteText4(TermEngGetTermEng10(pointer(ApAbsPclGetApAbsPcl7(Arg6, pointer(
  ExtPArea7))))));
          WriteAt(50, 6, StrUtilDeleteText4(TermEngGetTermEng10(pointer(Tics2Secs(Total)))));
        end;
        if (pointer(ExtPArea8)=nil) or (ExtPArea8<TransferStart) then begin
          WriteAt(18, 12, RepeatChar(176, ExtPArea21-1));
        end;
        TransferStart := ExtPArea8;
        if pointer(ExtPArea7)<>nil then begin
          Num2 := Num7;
          Num2 := Num2/ExtPArea7;
        end else begin
          Num2 := 1.0;
        end;
        ClearExtProto(12, 18, 40, 1.0-Num2);
        if ExtPArea7>0 then begin
          WriteAt(13, 12, NumberField(ExtPArea8*100 div ExtPArea7, 3)+'%');
        end;
        if (ExtPArea12<>0) and (ExtPArea10>0) then begin
          if ExtPArea11<=0 then begin
            ExtPArea11 := 0;
          end;
          if ExtPArea10>=0 then begin
            WriteAt(66, 1, StrUtilCopyText3(ExtPArea10, 12));
            WriteAt(74, 5, NumberField((ExtPArea11+ExtPArea8)*100 div ExtPArea10, 3)+'%');
            CallArea5 := ExtPArea10-ExtPArea11-ExtPArea8;
            if CallArea5>0 then begin
              WriteAt(66, 4, StrUtilCopyText3(CallArea5, 12));
              WriteAt(71, 2, copy(TimeMenuFmt2(ApAbsPclGetApAbsPcl7(Arg6, pointer(ExtPArea10-ExtPArea11-ExtPArea8))), 1,
  7));
            end;
          end;
          if ExtPArea9>0 then begin
            WriteAt(73, 3, NumberField(ExtPArea9, 5));
          end;
          if PbSeArea373<>0 then begin
            WriteAt(70, 6, StrUtilDeleteText4(TermEngGetTermEng10(pointer(ApAbsPclGetApAbsPcl7(Arg6, pointer(
  ExtPArea10))))));
          end;
        end;
      end;
      if (ExtPArea37=1) and (ExtPArea15=0) then begin
        Value5 := CnstArea103View[ord(ExtPArea30)].a;
        if Value5=0 then begin
          ExtPArea15 := 1;
        end;
        if (Value5>0) and ((Value5<=GetTotalErrors(Arg6)) and (ExtPArea7>0)) then begin
          Flag := GetApCom2(longint(PPointer(PPointer(Arg6)^)^))<>0;
          if Flag then begin
            if PbSeArea23View[ord(ExtPArea30)].a then begin
              FieldWord := FieldWord or 4;
            end;
            PortResult := 6000;
            ExtPArea15 := 1;
            WriteAt(23, 19, 'AutoOn');
          end;
        end;
      end;
      ExtProtoUpdateFile(14, 13, 45);
      if (ExtPArea7>0) and (Temp6<ExtPArea7) then begin
        ExtProtoWriteFile;
        WriteAt(19, 8, NumberField(trunc(TransferRate), 6));
        if ZmodArea9 then begin
          WriteAt(51, 8, TimeMenuFmt2(Tics2Secs(Total)+ApAbsPclGetApAbsPcl7(Arg6, pointer(Num7))));
          WriteAt(51, 9, TimeMenuFmt2(Tics2Secs(Total)));
          WriteAt(51, 10, TimeMenuFmt2(ApAbsPclGetApAbsPcl7(Arg6, pointer(Num7))));
        end;
      end;
      Temp := DialArea21 div 10;
      if Temp>0.0 then begin
        ExtPArea18 := TransferRate/Temp*100.0;
      end else begin
        ExtPArea18 := 0.0;
      end;
      WriteAt(21, 9, FormatReal(TransferTotal, ExtPArea18Word, 7, 0)+'%');
    end;
  end;
  if (Arg4<>0) and ((ExtPArea4<>1) or (ExtPArea23<>0)) then begin
    ExtPArea3 := 0;
    UpdateDeviDial(0);
    ExtProtoUpdateExtProto5;
    if ExtPArea5<>0 then begin
      CloseWindow;
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;
end;


{ Dispatch on ExtPArea4 and call SetDestinationDirectory, SetApAbsPcl5. }
procedure ExtProtoUpdateExtProto7(Arg4: longint);
var
  Temp10: TByteArray44;  { argument to FindFirst }
  Temp11: TStr79;  { ApmiApmoGetApmiApmo6 result }
  Value6: byte;

begin
  Value6 := 0;
  Temp11 := ApmiApmoGetApmiApmo6(GetPathname(pointer(Arg4)));
  if (ExtPArea4=1) and (pos('.REQ', Temp11)<>0) then begin            { Locate the text in the string. }
    if (FidoArea4<>0) and ((HostArea73<>0) and (pos('.REQ', Temp11)=0)) then begin
      SetDestinationDirectory(pointer(Arg4), HostArea73View);
    end else begin
      SetDestinationDirectory(pointer(Arg4), HostArea50);
    end;
    SetApAbsPcl5(pointer(Arg4), ApmiApmoGetApmiApmo6(Temp11));
    exit;
  end;
  if ExtPArea29=0 then begin
    Value6 := GetArchive(Temp11);
    if Value6<>0 then begin
      FindFirst(CnstArea45View[Value6].a+'*.*', 32, Temp10);          { Start the directory search. }
      if (DosStatus=3) and not FaxTablGetFaxTabl6(CnstArea45View[Value6].a) then begin
        Value6 := 0;
      end;
      if Value6<>0 then begin
        SetDestinationDirectory(pointer(Arg4), CnstArea45View[Value6].a);
      end else begin
        Value6 := 0;
      end;
    end;
  end;
  if Value6=0 then begin
    case ExtPArea4 of
      0: begin
        Value6 := ExtPArea29;
        if (Value6=0) or (Value6>8) then begin
          Value6 := 1;
        end;
        SetDestinationDirectory(pointer(Arg4), CnstArea23View[Value6]);
      end;
      1: begin
        SetDestinationDirectory(pointer(Arg4), HostArea50);
      end;
      2: begin
      end;
    end;
  end;
  SetApAbsPcl5(pointer(Arg4), ApmiApmoGetApmiApmo6(Temp11));
end;


{ Write "WARNING, DOS-shell not recommended while transfering files" and other text. }
function WriteRemove: byte;
var
  Temp12: byte;  { temp12 }
  Temp5: TByteArray12;  { temp5 }
  Num2: word;
  Temp6: TByteArray2;  { temp6 }
  Num9: word;
  Num7: word;

begin
  WriteRemove := 0;
  inc(IemsArea2);
  if IemsArea2 mod 100=0 then begin
    if GetApCom3(longint(EngArea8))<>ExtPArea16 then begin
      WriteRemove := 1;
    end;
  end else if GetScreSave then begin
    LastKey := GetWinPick10(ScreSaveGetScreSave);                     { Check the keyboard input. }
    if LastKey=27 then begin
      WriteRemove := 1;
      ExtPArea39(EngArea8, 1, 1);
    end else if LastKey=315 then begin
      SetupIntlUpdateSetupIntl15;
    end else if (LastKey=324) or (LastKey=369) then begin
      ShowCdPlayerTime;
    end else if LastKey=72 then begin
      ExtPArea2 := not ExtPArea2;
      if (ExtPArea26<>0) and (ExtPArea38<>0) then begin
        WriteAt(11, 5, YesNo(ExtPArea2));
      end else begin
        WriteAt(9, 20, copy(YesNo(ExtPArea2), 1, 1));
      end;
    end else if (LastKey=83) and (ExtPArea37=1) then begin
      ZmodArea2 := 1;
      PortResult := 9950;
    end else if (LastKey=80) and ((ExtPArea4<>1) and (ExtPArea37=1)) then begin
      ModemEdUpdateDownload2(ExtPArea29);
      if (ExtPArea26=0) or (ExtPArea38=0) then begin
        WriteAt(13, 16, PadRight(StrUtilGetStrUtil50(ModemEdGetModemEd2(ExtPArea29), 46), 46));
      end;
    end else if LastKey=360 then begin
      inc(FidoArea23);
      if FidoArea23>4 then begin
        FidoArea23 := 1;
      end;
      if TermEngGetTermEng11(FidoArea20, FidoArea21) then begin
      end;
    end else if LastKey=361 then begin
      inc(ExtPArea31);
      if ExtPArea31>6 then begin
        ExtPArea31 := 1;
      end;
      if TermEngGetTermEng11(FidoArea20, FidoArea21) then begin
      end;
    end else if LastKey=292 then begin
      Temp12 := CnstArea104View[ord(ExtPArea30)].a;
      CnstArea104View[ord(ExtPArea30)].a := 0;
      if ShowDialogs('WARNING, DOS-shell not recommended while transfering files', 'Ignore warning',
    'Wait until transfer is finished', 0, 2)=1 then begin
        TermKeysUpdateDirectory('', SwapMode);
      end;
      CnstArea104View[ord(ExtPArea30)].a := Temp12;
    end else if (LastKey=328) or (LastKey=336) then begin
      if ProtArea3>0 then begin
        if ProtArea3<4 then begin
          TermKeysUpdateTermKeys19('Function not supported by fossil', 1);
        end else if (LastKey=336) and (ExtProtoGetExtProto=1) then begin
          TermKeysUpdateTermKeys19('No B-channels to remove', 1);
        end else begin
          Num7 := 36868;
          Num2 := ord(ModeArea5)-1;
          if LastKey=328 then begin                                   { Check the keyboard input. }
            Num9 := 1;
          end else begin
            Num9 := 2;
          end;
          Intr(20, Num7);
          if Num7<>0 then begin
            TermKeysUpdateTermKeys19('Not available', 1);
          end;
        end;
      end else begin
        TermKeysUpdateTermKeys19('Only available with cFos (ISDN fossil driver)', 1);
      end;
    end else if (LastKey=73) and ((ExtPArea26=0) or (ExtPArea38=0)) then begin
      ZmodArea9 := not ZmodArea9;
      PbSeArea83 := ZmodArea9;
      if not ZmodArea9 then begin
        WriteAt(49, 2, '         ');
        WriteAt(16, 10, '             ');
        WriteAt(49, 3, '         ');
        WriteAt(49, 4, '         ');
        WriteAt(50, 5, '        ');
        WriteAt(50, 6, '        ');
        ExtProtoUpdateExtProto3;
        WriteAt(13, 12, '    ');
        WriteAt(51, 8, '       ');
        WriteAt(51, 9, '       ');
        WriteAt(51, 10, '       ');
        if ExtPArea12<>0 then begin
          WriteAt(66, 1, '            ');
          WriteAt(74, 5, '    ');
          WriteAt(66, 4, '            ');
          WriteAt(71, 2, '       ');
          WriteAt(73, 3, '     ');
          WriteAt(70, 6, '        ');
        end;
        UpdateOpCrt10;
        writeln(StdOutput, 'Full speed');                             { Finish the output line. }
      end;
    end;
  end;
end;


{ Associate a path with Temp18. }
procedure ExtProtoSetDownload2(Arg7: longint; Arg4: byte);
var
  Temp13: TByteArray128;  { temp13 }
  Temp14: TStr79;  { GetPathname result }
  Value7: byte;
  Temp15: TStr128;  { argument to RunTermEng3 }
  Temp16: TByteArray1;  { temp16 }
  Temp17: TStr50;  { argument to FaxTablGetFaxTabl2 }
  Value8: byte;
  Value9: byte;
  Value10: byte absolute Temp15;
  Value11: byte absolute Temp17;
  Temp18: TFields15 absolute Temp13;  { file used by ExtProtoSetDownload2 }
  Value12: byte absolute Temp14;

begin
  Temp14 := GetPathname(pointer(Arg7));
  Value7 := GetProtocol(pointer(Arg7));
  Value10 := 0;
  Value11 := 0;
  case Arg4 of
    0, 4: begin
      ExtProtoUpdateExtProto3;
    end;
    1: begin
      if pointer(ExtPArea8)=nil then begin
        ExtPArea8 := GetApAbsPcl(pointer(Arg7));
      end;
      if pointer(ExtPArea7)=nil then begin
        ExtPArea7 := GetFileSize(pointer(Arg7));
      end;
      if TransferRate=0.0 then begin
        TransferRate := ExtPArea7;
      end;
      if ExtPArea18=0.0 then begin
        ExtPArea18Count := 135;
        ExtPArea19 := 18432;
      end;
      dec(ExtPArea6, ExtPArea8);
      if (FileArea20<>(-1)) and (FidoArea16<>0) then begin
        inc(PFields13(FidoArea32View[FileArea20])^.f, ExtPArea7 div 1024);
      end;
      Temp15 := 'Rcvd:'+NumberField(trunc(TransferRate), 5)+' CPS  '+NumberField(trunc(ExtPArea18), 3)+'% '+NumberField(
  ExtPArea7, 9)+'b  ';
      Temp17 := Temp14;
      if ExtPArea4=1 then begin
        FidoArea3 := 1;
      end;
      ExtProtoUpdateExtProto7(longint(ExtPArea));
      if ExtPArea3<>0 then begin
        if (ExtPArea26=0) or (ExtPArea38=0) then begin
          WriteAt(13, 16, PadRight(copy(PFields4(PPointer(ExtPArea)^)^.f, 1, 45), 45));
        end;
        ExtProtoUpdateExtProto4;
      end;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
      if (ExtPArea26<>0) and EngArea52 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(600);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    2: begin
      Temp15 := 'Download : Aborted '+Temp14;
      if not GetProtocol(pointer(Arg7)) in [6, 10] then begin
        Temp15 := Temp15+' (deleted)';
        assign(Temp18, Temp14);                                       { Associate the file with its DOS name. }
        erase(Temp18);
        if ioresult<>0 then begin
        end;
      end;
      if (ExtPArea26<>0) and EngArea52 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(300);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    3: begin
      Temp15 := 'Rcvd: Skipped '+Temp14;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
    end;
    5: begin
      if pointer(ExtPArea8)=nil then begin
        ExtPArea8 := GetApAbsPcl(pointer(Arg7));
      end;
      if pointer(ExtPArea7)=nil then begin
        ExtPArea7 := GetFileSize(pointer(Arg7));
      end;
      if TransferRate=0.0 then begin
        TransferRate := ExtPArea7;
      end;
      if ExtPArea18=0.0 then begin
        ExtPArea18Count := 135;
        ExtPArea19 := 18432;
      end;
      if (FileArea20<>(-1)) and (FidoArea16<>0) then begin
        inc(PFields14(FidoArea32View[FileArea20])^.f, ExtPArea7 div 1024);
      end;
      Value9 := 0;
      for Value8 := 1 to 4 do begin
        if FaxTablGetFaxTabl2(Temp14)=CnstArea105View[Value8] then begin
          Value9 := Value8;
        end;
      end;
      if Value9<>0 then begin
        Temp15 := 'Will Delete reply package: '+CnstArea105View[Value9];
        RunTermEng3(Temp15);
        if ExtPArea3<>0 then begin
          WriteAt(13, 15, PadRight(Temp15, 46));
        end;
        WaitTicks(50);
        assign(ImpoArea12, Temp14);                                   { Associate the file with its DOS name. }
        erase(ImpoArea12);
        NodeArea8 := ioresult;
      end;
      Temp15 := 'Sent:'+NumberField(trunc(TransferRate), 5)+' CPS  '+NumberField(trunc(ExtPArea18), 3)+'% '+NumberField(
  ExtPArea7, 9)+'b  ';
      Temp17 := Temp14;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
      if ExtPArea3<>0 then begin
        ExtProtoUpdateExtProto4;
      end;
      if (ExtPArea26<>0) and EngArea52 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(600);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    6: begin
      Temp15 := 'Sent: Aborted '+Temp14;
      if (ExtPArea26<>0) and EngArea52 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(300);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    7: begin
      Temp15 := 'Sent: Skipped '+Temp14;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
    end;
  end;
  if Value10<>0 then begin
    if ((ExtPArea26=0) or (ExtPArea38=0)) and (ExtPArea3<>0) then begin
      WriteAt(13, 15, PadRight(StrUtilGetStrUtil50(Temp15+FaxTablGetFaxTabl2(Temp17), 46), 46));
    end;
    if Value12=0 then begin
      RunTermEng3(Temp15);
    end else begin
      RunTermEng3(Temp15);
      RunTermEng3(Temp14);
    end;
  end;
end;


{ Update Arg4. }
function GetArchive(Arg4: TStr79): byte;
var
  Value13: byte;
  Value14: byte;
  ArgView: byte absolute Arg4;
  ArgView2: TByteArray80 absolute Arg4;

begin
  GetArchive := 0;
  if ArgView<>0 then begin
    Arg4 := UpdateApmiApmo4(ApmiApmoGetApmiApmo6(Arg4));
    for Value13 := 1 to 19 do begin
      if CnstArea59View[Value13].a<>0 then begin
        if CnstArea59View3[Value13]='*MAIL' then begin
          for Value14 := 1 to 7 do begin
            { Locate the text in the string. }
            if (pos('.'+WeekdayCodesView[Value14], Arg4)<>0) and (ArgView2[ArgView] in [48..57, 65..70]) or (pos('.PKT',
  Arg4)<>0) then
    begin
              GetArchive := Value13;
              exit;
            end;
          end;
        end else if CnstArea59View3[Value13]='*ARCHIVE' then begin
          for Value14 := 1 to 13 do begin
            if (pos('.'+ArchiveTypesView[Value14], Arg4)<>0) or (pos('.'+copy(ArchiveTypesView[Value14], 1, 2), Arg4)<>0) and
  (ArgView2[ArgView]
    in [48..57]) then begin
              GetArchive := Value13;
              exit;
            end;
          end;
        end else if CnstArea59View3[Value13]='*PICTURES' then begin
          for Value14 := 1 to 12 do begin
            { Locate the text in the string. }
            if pos('.'+ImageTypesView[Value14], Arg4)<>0 then begin
              GetArchive := Value13;
              exit;
            end;
          end;
        end else if CnstArea59View3[Value13]='*SOUND' then begin
          for Value14 := 1 to 5 do begin
            if pos('.'+MediaTypesView[Value14], Arg4)<>0 then begin
              GetArchive := Value13;
              exit;
            end;
          end;
        end else if RunStrUtil2(Arg4, CnstArea59View3[Value13]) then begin
          GetArchive := Value13;
          exit;
        end;
      end;
    end;
  end;
end;


{ Associate a path with Temp21. }
function ExtProtoSetReset(Arg4: pointer): byte;
var
  Temp12: TByteArray1;  { temp12 }
  Temp19: TStr79;  { GetPathname result }
  Temp20: TByteArray128;  { argument to GetFTime }
  Total3: longint;  { ApAbsPclUnpackDate result }
  Value15: byte absolute Temp19;
  Temp21: TFields15 absolute Temp20;  { file used by ExtProtoSetReset }

begin
  ExtProtoSetReset := 0;
  ExtProtoUpdateExtProto7(longint(Arg4));
  ExtProtoUpdateExtProto(Arg4);
  Temp19 := GetPathname(Arg4);
  ExtProtoUpdateDownload(Arg4);
  if (Value15<>0) and (SupportsBatch(Arg4) and (GetFileSize(Arg4)+16384>ExtPArea6)) then begin
    PortResult := 9951;
  end else begin
    assign(Temp21, Temp19);                                           { Associate the file with its DOS name. }
    reset(Temp21, 1);
    NodeArea8 := ioresult;
    if NodeArea8=2 then begin
      ExtProtoSetReset := 1;
    end else if NodeArea8=0 then begin
      {$I+}close(Temp21); {$I-}
      if (ProtArea33<>0) and (GetFileSize(Arg4)>FaxTablSetReset(Temp19)) then begin
        if ProtArea36<>0 then begin
          assign(Temp21, Temp19);
          reset(Temp21, 128);                                         { Open an existing file. }
          GetFTime(Temp20, Total3);
          close(Temp21);
          NodeArea8 := ioresult;
          Total3 := ApAbsPclUnpackDate(Total3);
          if PFields17(PPointer(Arg4)^)^.f=Total3 then begin
            ExtProtoSetReset := 1;
            exit;
          end;
        end else begin
          ExtProtoSetReset := 1;
          exit;
        end;
      end;
      if ProtArea37<>0 then begin
        ExtProtoSetReset := 1;
      end else if (ProtArea35<>0) and ApAbsPclAssignFile2(Temp19) then begin
        SetApAbsPcl5(Arg4, ApmiApmoGetApmiApmo6(Temp19));
        ExtProtoSetReset := 1;
      end;
    end;
  end;
end;


{ Call ProtocolInProgress. }
procedure ExtProtoUpdateExtProto8(Arg6: longint; Arg4: pointer);

begin
  if ProtocolInProgress(pointer(Arg6)) then begin
    exit;
  end;
  if PWord(Arg4)^ mod 10000<>0 then begin
  end;
end;


{ Update ExtPArea5, ExtPArea27, FaxArea12 and call NewTimer. }
procedure ExtProtoUpdateExtProto10(Arg8: longint; Arg9: byte; Arg5: byte; Arg6: byte; Arg4: TStr79);

  { Dispatch on ExtPArea37 and call ApAbsPclUpdateApAbsPcl20, SetLogFileProc. }
  procedure ExtProtoUpdateExtProto9(var Arg16); near;

  begin
    ExtPArea14 := Arg5<>8;
    ExtPArea37 := Arg9;
    ApAbsPclUpdateApAbsPcl20(pointer(Arg16), DialArea21);
    SetLogFileProc(pointer(Arg16), @ExtProtoSetDownload2);
    SetShowStatusProc(pointer(Arg16), @ExtProtoUpdateExtProto6);
    SetApAbsPcl5(pointer(Arg16), '');
    SetNextFileFunc(pointer(Arg16), @ApAbsPclSetStatus4);
    SetFileList(ExtPArea, longint(XferArea));
    if Arg5<>8 then begin
      SetBackgroundProc(pointer(Arg16), @ExtProtoUpdateExtProto2);
    end;
    if not Arg5 in [6, 8, 10] then begin
      ApAbsPclUpdateApAbsPcl19(pointer(Arg16), 1);
    end;
    case ExtPArea37 of
      1: begin
        case Arg6 of
          2: begin
            SetDestinationDirectory(pointer(Arg16), Arg4);
          end;
          1: begin
            SetDestinationDirectory(pointer(Arg16), HostArea50);
          end;
          0: begin
            ExtProtoUpdateExtProto7(longint(pointer(Arg16)));
            if (Arg5=8) or not SupportsBatch(pointer(Arg16)) then begin
              { Locate the text in the string. }
              if (XferArea3>12) or ((pos(':', XferArea3View)<>0) or (pos('\', XferArea3View)<>0)) then begin
                SetDestinationDirectory(pointer(Arg16), ApmiApmoGetApmiApmo8(XferArea3View));
                SetApAbsPcl5(pointer(Arg16), ApmiApmoGetApmiApmo6(XferArea3View));
              end else begin
                SetApAbsPcl5(pointer(Arg16), XferArea3View);
              end;
            end;
          end;
        end;
      end;
      0: begin
        if (Arg5=8) or not SupportsBatch(pointer(Arg16)) then begin
          PFields10(PPointer(pointer(Arg16))^)^.f := 1;
          PFields11(PPointer(pointer(Arg16))^)^.f := 0;
          if ApAbsPclSetStatus4(pointer(Arg16), XferArea3View) then begin
            SetFileMask(pointer(Arg16), XferArea3View);
          end;
        end;
      end;
    end;
    ExtProtoUpdateDownload(pointer(Arg16));
  end;


  { Dispatch on Arg5 and call InitZmodem, ExtProtoUpdateExtProto9. }
  procedure ExtProtoUpdateProtocol; near;
  var
    Temp22: TByteArray10;  { temp22 }
    Value16: byte;
    Temp23: TFields18 absolute Temp22;
    Temp24: TFields6 absolute Temp22;
    Value17: byte absolute Temp22;
    Temp25: TFields19 absolute Temp22;

  begin
    case Arg5 of
      6, 10: begin
        InitZmodem(ExtPArea, Arg8);
        if PortResult=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          if Arg5=6 then begin
            SetApZmodem2(ExtPArea, 0);
            OtherProtocols := 'Zmodem';
          end else begin
            SetApZmodem2(ExtPArea, 1);
            OtherProtocols := 'ZedZap';
          end;
          SetHandshakeWait(ExtPArea, Secs2Tics(10), 5);
          if ProtArea37<>0 then begin
            SetFileMgmtOptions(ExtPArea, 1, 0, 4);
          end else if ProtArea36<>0 then begin
            SetFileMgmtOptions(ExtPArea, 1, 0, 1);
          end else begin
            SetFileMgmtOptions(ExtPArea, 1, 0, 7);
          end;
          SetAcceptFileFunc(ExtPArea, @ExtProtoSetReset);
          ApZmodemUpdateApZmodem27(ExtPArea, ProtArea33);
          if (Arg6<>1) or (ExtPArea37=1) then begin
            case ExtPArea37 of
              0: begin
                ApZmodemUpdateApZmodem31(ExtPArea);
              end;
              1: begin
                ApZmodemCheckStatus3(ExtPArea);
              end;
            end;
            FreeApZmodem2(ExtPArea);
          end;
        end;
      end;
      8: begin
        ExtPArea24 := 2048;
        UpdateProtHelp(ExtPArea, Arg8);
        if PortResult=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          case ExtPArea37 of
            0: begin
              ProtHelpUpdateProtHelp3(ExtPArea, 0, 100);
              ProtHelpUpdateProtHelp6(ExtPArea);
            end;
            1: begin
              ProtHelpUpdateProtHelp8(ExtPArea);
            end;
          end;
          ProtHelpUpdateProtHelp2(ExtPArea);
        end;
      end;
      0, 2, 3: begin
        RunApXmodem(ExtPArea, Arg8, Arg5=2, Arg5=3);
        if PortResult=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          ApXmodemUpdateApXmodem21(ExtPArea, 182);
          SetHandshakeWait(ExtPArea, Secs2Tics(10), 5);
          case ExtPArea37 of
            0: begin
              ApXmodemCheckStatus(ExtPArea);
            end;
            1: begin
              ApXmodemCheckStatus2(ExtPArea);
            end;
          end;
          FreeApXmodem3(ExtPArea);
        end;
      end;
      4, 5: begin
        RunApYmodem(ExtPArea, Arg8, 1, Arg5=5);
        if PortResult=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          ApXmodemUpdateApXmodem21(ExtPArea, 182);
          SetHandshakeWait(ExtPArea, Secs2Tics(10), 5);
          case ExtPArea37 of
            0: begin
              ApYmodemCheckStatus(ExtPArea);
            end;
            1: begin
              ApYmodemCheckStatus2(ExtPArea);
            end;
          end;
          FreeApYmodem2(ExtPArea);
        end;
      end;
      7: begin
        InitKermit(ExtPArea, Arg8);
        if PortResult=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          SetApKermit17(ExtPArea, 1024);
          case ExtPArea37 of
            0: begin
              ApKermitCheckStatus4(ExtPArea);
            end;
            1: begin
              ApKermitCheckStatus3(ExtPArea);
            end;
          end;
          FreeApKermit3(ExtPArea);
        end;
      end;
      9: begin
        CompBUpdateCompB9(ExtPArea, Arg8);
        if PortStatus=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          ApAbsPclUpdateApAbsPcl19(ExtPArea, 1);
          NewTimerSecs(Temp23.f, 10);
          Temp24.f := 0;
          CompBUpdateCompB17(ExtPArea);
          TermKeysUpdateTermKeys18('Waiting for CompuServe');
          LastKey := 0;                                               { Check the keyboard input. }
          repeat
            if GetScreSave then begin
              LastKey := ScreSaveGetScreSave;
            end else if CompArea5(Arg8)<>0 then begin
              CompArea4(Arg8, Value17);
              if Value17=16 then begin
                CompBUpdateCompB18(ExtPArea, Temp24.f, Value16);
              end;
            end;
          { Check the keyboard input. }
          until (Temp24.f<>0) or (TimerExpired(Temp25.f) or (LastKey=27));
          if Temp24.f<>0 then begin
            if Value16<>0 then begin
              ExtPArea37 := 0;
            end else begin
              ExtPArea37 := 1;
            end;
            case ExtPArea37 of
              0: begin
                CompBUpdateCompB21(ExtPArea);
              end;
              1: begin
                CompBUpdateCompB23(ExtPArea);
              end;
            end;
          end;
          CompBUpdateCompB11(ExtPArea);
          CloseWindow;
        end;
      end;
    end;
    { Check the keyboard input. }
    if (ExtPArea37=0) and ((PortResult=9902) and (LastKey<>27)) then begin
      TermKeysUpdateTermKeys20('Upload was cancelled by remote, possible out of diskspace', 25, 1);
      RunTermEng3('Remote cancelled transfer');
      LastKey := 27;
    end;
  end;


begin
  NewTimer(ExtPArea33Value, 6);
  ExtPArea5 := 0;
  ExtPArea27 := FaxArea12;
  if Arg9=0 then begin
    FaxArea12 := chr(192);
  end else begin
    FaxArea12 := chr(194);
  end;
  SetHelpTopic('PROTOCOL.HLP', '^hTransfering files^n');              { Select help for this screen. }
  SetTermEng(0);
  ZmodArea9 := PbSeArea83;
  ExtPArea28 := OpCrArea12;
  OpCrArea12 := 1;
  ExtPArea34 := GetTermEng5(ord(ModeArea9));
  ExtPArea35 := ModeArea7;
  ExtPArea36 := ModeArea8;
  if ((ExtPArea34<>0) or ((ExtPArea35<>8) or (ExtPArea36<>#1))) and (Arg5<>7) then begin
    ChangeParity(EngArea8, 0);
    ChangeDataBits(EngArea8, 8);
    ChangeStopBits(EngArea8, 1);
  end;
  ExtPArea16 := GetApCom3(longint(EngArea8));
  ExtPArea4 := Arg6;
  if ExtPArea4=1 then begin
    ExtPArea29 := 0;
  end;
  if (ExtPArea4<>1) and ((Arg5=10) and (EngArea24=#1)) then begin
    ChangeBufferSizes(EngArea8, 0, 16484);
  end;
  FidoArea3 := 0;
  ExtPArea15 := 0;
  TermEngClearBuffer;
  SetApCom6(pointer(Arg8), @WriteRemove);
  SetApCom3(pointer(Arg8), @ExtProtoUpdateExtProto8);
  ExtPArea14 := false;
  ExtPArea24 := 0;
  if CnstArea102View[ord(ExtPArea30)].a<>0 then begin
    ExtPArea24 := 4;
  end;
  if Arg5=10 then begin
    inc(ExtPArea24, 32768);
  end;
  DgroArea129 := ProtArea32;
  DgroArea128 := ProtArea34;
  RunTermEng3('Protocol : '+BlockProtocolsView[Arg5]+' started');
  ExtProtoUpdateProtocol;
  ZmodArea9 := false;
  if ExtPArea4<>1 then begin
    if LastKey<>27 then begin                                         { Check the keyboard input. }
      TermKeysUpdateTransfer(2);
    end else begin
      TermKeysUpdateTransfer(3);
    end;
    if (Arg5=10) and (EngArea24=#1) then begin
      ChangeBufferSizes(EngArea8, 0, FidoArea22+100);
    end;
    UpdateEscape(ProtArea41);
    if ExtPArea37=1 then begin
      XferWinUpdateError;
    end else begin
      XferWinUpdateError2;
    end;
    SetTermEng(1);
    StartClock(6);                                                    { Mark the start of the interval. }
    ChangeParity(EngArea8, ExtPArea34);
    ChangeDataBits(EngArea8, ExtPArea35);
    ChangeStopBits(EngArea8, ord(ExtPArea36));
    OpCrArea12 := ExtPArea28;
    ExtPArea39(EngArea8, 1, 1);
    SetDTR(EngArea8, 1);
    SetRTS(EngArea8, true);
  end;
  FaxArea12 := ExtPArea27;
end;

end.
