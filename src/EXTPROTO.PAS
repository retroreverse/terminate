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

procedure UpdateEscape(Arg4: byte);

begin
  if GetApCom3(longint(EngArea8)) and ExtPArea2 then begin
    UpdateWindows;
    TermKeysUpdateTermKeys18('Press Escape to abort hangup     ');
    StartClock(6);                                                    { Mark the start of the interval. }
    while not GetScreSave and (word(Arg4)>ElapsedSecs(6)) do begin
      WriteAt(33, 2, NumberField(word(Arg4)-ElapsedSecs(6), 2));
    end;
    CloseWindow;
    UpdateWindows2;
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
    FindFirst(AddBackslash(PFields4(PPointer(Arg4)^)^.f)+'*.*', 32, PbSeArea409);
    if DosStatus=3 then begin
      ExtPArea6 := 0;
    end;
    if ExtPArea6<=1 then begin
      TermKeysUpdateTransfer(3);
      TermKeysUpdateTermKeys20('Path not available for download', 40, 1);
      Value := ExtPArea2;
      ExtPArea2 := true;
      UpdateEscape(30);
      ExtPArea2 := Value;
      if GetApCom3(longint(EngArea8)) then begin
        repeat
          { Check the keyboard input. }
          LastKey := TermKeysGetTermKeys30(CnstArea23View[ExtPArea26], 'New download path', 45, SetuArea-SetuArea2);
          CnstArea23View[ExtPArea26] := AddBackslash(TrimChars(CnstArea23View[SetuArea90], [32]));
        until (LastKey=27) or TermScrFindDirectory(CnstArea23View[SetuArea90]);
      end;
      SetDestinationDirectory(Arg4, CnstArea23View[ExtPArea26]);
    end;
  until (LastKey=27) or ((ExtPArea6>=1) or not GetApCom3(longint(EngArea8)));
end;


procedure ExtProtoUpdateExtProto(Arg4: pointer);

begin
  if (ExtPArea23<>0) and (ExtPArea35<>0) then begin
    exit;
  end;
  if PFields(PPointer(Arg4)^)^.f=0 then begin
    WriteAt(13, 16, PadRight(copy(StarArea15, 1, 45), 45));
  end else begin
    WriteAt(13, 16, PadRight(StrUtilGetStrUtil50(PFields4(PPointer(Arg4)^)^.f, 46), 46));
  end;
end;


procedure ExtProtoUpdateExtProto2(Arg4: longint);
var
  Value: boolean;
  Temp: TByteArray9;

begin
  { Test for timeout. }
  if not ZmodArea7 or ((ExtPArea23<>0) and (ExtPArea35<>0) or (not TimerExpired(ExtPArea29) or (GetApAbsPcl(pointer(
  Arg4))=0))) then begin
    exit;
  end;
  if not ModeArea4 then begin
    if SetuArea86<>0 then begin
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
      TaskEnvUpdateTaskEnv5;
    end else begin
      TaskEnvUpdateTaskEnv5;
    end;
  end else if EngArea24=#5 then begin
    WinPArea14 := false;
    { Display the text with its screen attribute. }
    WriteColourAt(1, 1, char(7), 'capi>  '+DigiArea+'        R:'+PadRight(LongStr(DgroArea109), 6)+copy(LongStr(word(
    DgroArea110)), 1, 1)+'T:'+PadRight(LongStr(DgroArea112), 18)+DigiArea2+'        '+PadRight(PFields5(DigiArea7)^.f,
  20));
    WinPArea14 := true;
  end;
  NewTimer(ExtPArea29Value, 1);
  UserArea95 := UserArea33;
  if ExtPArea19<40 then begin
    if ExtPArea18<ExtPArea19 then begin
      ExtPArea18 := ExtPArea19;
    end;
    if ExtPArea13<>0 then begin
      if ExtPArea18<=40 then begin
        WriteAt(ExtPArea18+17, 12, '±');
        inc(ExtPArea18);
      end;
      if ExtPArea18>40 then begin
        ExtPArea18 := ExtPArea19;
        ExtPArea13 := 0;
      end;
    end else begin
      if ExtPArea18<=40 then begin
        WriteAt(ExtPArea18+17, 12, '°');
        inc(ExtPArea18);
      end;
      if ExtPArea18>40 then begin
        ExtPArea18 := ExtPArea19;
        ExtPArea13 := 1;
      end;
    end;
  end;
  if ElapsedSecs(1) mod 5=0 then begin
    Value := TermEngGetTermEng11(DialArea20, DialArea21);
  end;
end;


procedure ClearExtProto(Arg9: byte; Arg5: byte; Arg6: byte; Arg15: real);
var
  Temp2: real;
  Value2: byte;
  Temp3: TStr50;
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
  ExtPArea19 := Value2+1;
end;


procedure ExtProtoUpdateFile(Arg6: byte; Arg7: byte; Arg4: byte);
var
  Value: TByteArray1;
  Temp5: TStr50;

begin
  if ((ExtPArea23=0) or (ExtPArea35=0)) and (PortResult<>DgroArea73) then begin
    WriteAt(Arg7, Arg6, RepeatChar(32, 45));
    case PortResult of
      5000: begin
        Temp5 := 'Sending unpacked netmail';
      end;
      5001: begin
        Temp5 := 'Nothing to send';
      end;
      5002: begin
        Temp5 := 'Making file request';
      end;
      5003: begin
        Temp5 := 'Sending files';
      end;
      5004: begin
        Temp5 := copy('File not found '+PbFiArea2, 1, 45);            { Extract the required part of the string. }
      end;
      5005: begin
        Temp5 := copy('Skipping nul file '+PbFiArea2, 1, 45);
      end;
      5006: begin
        Temp5 := copy('Truncating '+PbFiArea2, 1, 45);
      end;
      5007: begin
        Temp5 := copy('Deleting '+PbFiArea2, 1, 45);
      end;
      6000: begin
        Temp5 := 'Auto RTS low while writing activated';
      end;
      9950: begin
        Temp5 := 'Skipping file';
      end;
      9951: begin
        Temp5 := 'Out of diskspace, skipping file';
      end;
    else
      Temp5 := RunApMisc(PortResult mod 10000);
    end;
    WriteAt(Arg7, Arg6, Temp5);
  end;
end;


function GetExtProto(Arg15: byte): TStr4;

begin
  if Arg15=0 then begin
    GetExtProto := 'sent';
  end else begin
    GetExtProto := 'rcvd';
  end;
end;


procedure ExtProtoUpdateExtProto3;

begin
  if (ExtPArea23<>0) and (ExtPArea35<>0) then begin
    exit;
  end;
  WriteAt(18, 12, RepeatChar(176, 40));
  ExtPArea13 := 1;
  ExtPArea18 := 1;
  ExtPArea19 := 1;
  NewTimer(ExtPArea29Value, 1);                                       { Start the timeout. }
end;


procedure ExtProtoUpdateExtProto4;

begin
  if (ExtPArea23<>0) and (ExtPArea35<>0) then begin
    exit;
  end;
  WriteAt(18, 12, RepeatChar(219, 40));
end;


procedure ExtProtoUpdateExtProto5;
var
  Value: byte;

begin
  if (ExtPArea23=0) or (ExtPArea35=0) then begin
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


function ExtProtoGetExtProto: byte;
var
  Temp2: TByteArray5;
  Value2: byte;
  Temp6: byte;
  Temp7: TByteArray6;
  Num: TByteArray2;
  Temp8: word;
  Num2: TByteArray8;
  Num3: word;
  Num4: word;
  Num5: word;
  Num6: word;

begin
  Num6 := 36866;
  Num3 := ord(ModeArea5)-1;
  Num4 := 13;
  Temp8 := sseg;
  Num5 := ofs(Temp7);
  Intr(20, Num6);                                                     { Call the Serial BIOS. }
  if (Num6=0) and (Num4=13) then begin
    ExtProtoGetExtProto := Temp6;
  end else begin
    ExtProtoGetExtProto := 1;
  end;
end;


procedure ExtProtoUpdateExtProto6(Arg6: pointer; Arg7: byte; Arg4: byte);
var
  Temp9: integer;
  Temp6: real;
  Temp7: real;
  Num: word;
  Num7: longint;
  Total: longint;
  Num2: word;
  Value4: byte;
  Temp10: TStr20;
  Num8: word;
  Flag: boolean;
  Temp5: TByteArray1;
  Num9: word;
  Temp11: TByteArray20;

  procedure ExtProtoWriteFile;

  begin
    if Total>0 then begin
      Temp7 := ExtPArea8-GetInitialFilePos(Arg6);
      TransferRate := Temp7/(Total/18.20000000001164);
    end else begin
      TransferRate := DialArea23 div 10;
    end;
    TransferRate := (int(word(ProtArea42))/100.0+1.0)*TransferRate;
    if TransferRate<0.0 then begin
      TransferRate := 0.0;
    end;
    ApAbsPclUpdateApAbsPcl20(Arg6, trunc(TransferRate)*10);
  end;


begin
  if (Arg7<>0) and ((ExtPArea4<>1) or (ExtPArea20<>0)) then begin
    ExtPArea3 := 1;
    if (ExtPArea23<>0) and (ExtPArea35<>0) then begin
      UpdateWindows;
      { Save the screen for the dialogue. }
      OpenWindow(1, 1, char(33), char(7), UserArea31, UserArea32, 3, 0, HostArea11, ' Blind transfer ');
      if ExtPArea34=1 then begin
        WriteAt(2, 1, 'Receiving file');
      end else begin
        WriteAt(2, 1, 'Sending file');
      end;
      WriteAt(2, 4, 'CPS/Errors');
      WriteAt(2, 5, 'H Hangup');
      if (GetProtocol(Arg6) in [6, 10]) and (ExtPArea34=1) then begin
        WriteAt(18, 5, 'S Skip file');
      end;
      WriteAt(11, 5, YesNo(ExtPArea2));
    end else begin
      if ScreenRows=#25 then begin                                    { Allow for the current screen height. }
        ExtPArea5 := 1;
        OpenWindow(1, 1, ScreenCols, char(1), char(7), char(7), 0, 0, char(0), '');
      end;
      UpdateDeviDial(1);
      OpenWindow(ord(ScreenCols)-79, ord(ScreenRows)-23, ScreenCols, char(ord(ScreenRows)-1), UserArea31, UserArea32, 3,
  0, HostArea11, '');
      RunWindows4;
      UpdateOpCrt9(ord(ScreenCols)-18, ord(ScreenRows)-21, ord(ScreenCols)-1-1, ord(ScreenRows)-1-1);
      UserArea95 := UserArea31;
      ProcessWindows(59, 1, 59, 21, ord(UserArea12));
      PutCellChar(59, 0, UserArea8);
      PutCellChar(59, 22, UserArea9);
      WriteAt(0, 7, UserArea13+RepeatChar(ord(ProtArea), 58)+UserArea14);
      WriteAt(0, 11, UserArea13+RepeatChar(ord(ProtArea), 58)+UserArea14);
      WriteAt(0, 18, UserArea13+RepeatChar(ord(ProtArea), 58)+UserArea14);
      ProcessWindows(30, 1, 30, 10, ord(UserArea12));
      PutCellChar(30, 0, UserArea8);
      PutCellChar(30, 11, char(193));
      PutCellChar(30, 7, UserArea15);
      ProcessWindows(11, 12, 11, 17, ord(UserArea12));
      PutCellChar(11, 11, char(194));
      PutCellChar(11, 18, UserArea15);
      ProcessWindows(11, 19, 11, 21, ord(UserArea12));
      PutCellChar(11, 22, UserArea9);
      ProcessWindows(31, 19, 31, 21, ord(UserArea12));
      PutCellChar(31, 18, char(194));
      PutCellChar(31, 22, UserArea9);
      WriteAt(61, 0, ModeArea3+' File transfer '+ModeArea2);
      ColourRect(62, 0, 76, 0, ord(HostArea11));
      UserArea95 := UserArea32;
      WriteAt(2, 1, 'Protocol');
      WriteAt(2, 2, 'Check/size');
      WriteAt(2, 3, 'File name');
      WriteAt(2, 4, 'File size');
      WriteAt(2, 5, 'Bytes '+GetExtProto(ExtPArea34));
      WriteAt(2, 6, 'Bytes left');
      WriteAt(2, 8, 'Throughput');
      WriteAt(2, 9, 'Efficiency');
      WriteAt(2, 10, 'Diskspace');
      WriteAt(32, 1, 'Total errors');
      WriteAt(32, 2, 'Total blocks');
      WriteAt(32, 3, 'Blocks '+GetExtProto(ExtPArea34));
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
      if (ExtPArea4<>1) and (ExtPArea34=1) then begin
        PutCellAttr(2, 16, ModeArea39);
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
      if ProtArea4>0 then begin
        Num9 := ExtProtoGetExtProto;
        if GetApCom3(longint(EngArea8)) and (Num9=0) then begin
          Num9 := 1;
        end;
        WriteColourAt(49, 19, UserArea33, LongStr(Num9));             { Display the text with its screen attribute. }
        if DgroArea174<>0 then begin
          WriteAt(51, 19, '(cFos)');
        end;
        ColourRect(33, 20, 33, 21, ord(ModeArea39));
      end;
      ColourRect(2, 19, 2, 20, ord(ModeArea39));
      if (GetProtocol(Arg6) in [6, 10]) and (ExtPArea34=1) then begin
        PutCellAttr(2, 21, ModeArea39);
      end;
      UserArea95 := UserArea33;
      WriteAt(26, 8, 'CPS');
      with PView(PPointer(PPointer(Arg6)^)^)^ do begin
        WriteAt(13, 17, CnstAreaView[ord(ExtPArea27)].a);
        WriteAt(13, 13, StrUtilGetStrUtil50(DialArea6, 46));
        Flag := GetApCom(longint(PPointer(PPointer(Arg6)^)^))<>0;
        if Flag then begin
          WriteAt(23, 21, 'Xon/Xoff');
        end else begin
          WriteAt(23, 21, 'Off');
        end;
        Flag := GetApCom2(longint(PPointer(PPointer(Arg6)^)^))<>0;
        if Flag then begin
          if PbSeArea22View[ord(ExtPArea27)].a then begin
            WriteAt(23, 20, 'CTS/RTS');
          end else if CnstArea111View[ord(ExtPArea27)].a<>0 then begin
            WriteAt(23, 20, 'DSR/DTR');
          end;
        end else begin
          WriteAt(23, 20, 'Off');
        end;
      end;
      WriteAt(23, 19, YesNo(boolean(CnstArea112View[ord(ExtPArea27)].a)));
      WriteAt(9, 20, copy(YesNo(ExtPArea2), 1, 1));
      if ExtPArea34=1 then begin
        ExtProtoUpdateExtProto(Arg6);
        WriteAt(16, 10, StrUtilCopyText3(ExtPArea6, 13));
      end;
      ExtPArea12 := 0;
      ExtPArea9 := 0;
      ExtPArea10 := 0;
      ExtPArea11 := 0;
      if SupportsBatch(Arg6) and ((ExtPArea34=0) and (ExtPArea20<>0) or (ExtPArea34=1) and (GetProtocol(Arg6) in [6,
  10])) then begin
        if ExtPArea34=0 then begin
          SetFileList(ExtPArea, longint(XferArea));
          SetNextFileFunc(ExtPArea, @ApAbsPclSetStatus4);
          PFields10(PPointer(ExtPArea)^)^.f := 1;
          PFields11(PPointer(ExtPArea)^)^.f := 0;
          while ApAbsPclSetStatus4(ExtPArea, PbFiArea2) do begin
            FindFirst(PbFiArea2, 32, PbSeArea409);                    { Start the directory search. }
            if DosStatus=0 then begin
              inc(ExtPArea9);
              inc(ExtPArea10, NodeArea13);
            end;
          end;
          PFields10(PPointer(ExtPArea)^)^.f := 1;
          PFields11(PPointer(ExtPArea)^)^.f := 0;
          ZmodArea2 := ExtPArea9;
          ZmodArea3 := ExtPArea10;
        end;
        ExtPArea12 := 1;
        { Display the text with its screen attribute. }
        WriteColourAt(59, 7, UserArea31, 'Å'+RepeatChar(196, 19)+'´');
        UserArea95 := UserArea32;
        WriteAt(61, 1, 'Bytes');
        WriteAt(61, 2, 'Time left');
        WriteAt(61, 3, 'Files left');
        WriteAt(61, 4, 'Bytes');
        WriteAt(61, 5, 'Complete');
        WriteAt(61, 6, CallArea17);
        UserArea95 := UserArea33;
        if ExtPArea10>0 then begin
          WriteAt(66, 1, StrUtilCopyText3(ExtPArea10, 12));
        end;
        UpdateOpCrt9(ord(ScreenCols)-18, ord(ScreenRows)-15, ord(ScreenCols)-1-1, ord(ScreenRows)-1-1);
      end;
      if SetuArea10=139 then begin
        UserArea95 := ModeArea39;
        if PbSeArea56=49 then begin
          writeln(StdOutput, 'Bitte upgraden');                       { Finish the output line. }
        end else begin
          writeln(StdOutput, 'Please upgrade');
        end;
      end;
      UserArea95 := UserArea33;
      WriteAt(17, 1, BlockProtocolsView[GetProtocol(Arg6)]);
      ExtProtoUpdateExtProto3;
    end;
  end;
  if (ExtPArea23<>0) and (ExtPArea35<>0) then begin
    ExtPArea7 := GetFileSize(Arg6);
    Num := GetBlockSize(Arg6);
    Num7 := GetBytesRemaining(Arg6);
    ExtPArea8 := GetApAbsPcl(Arg6);
    Total := GetElapsedTics(Arg6);
    if (ExtPArea7>0) and (Num<ExtPArea7) then begin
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
  end else if TimerExpired(ExtPArea30) then begin
    NewTimer(ExtPArea30Value, 6);                                     { Start the timeout. }
    UserArea95 := UserArea33;
    with PView2(PPointer(Arg6)^)^ do begin
      Num := GetBlockSize(Arg6);
      ExtPArea7 := GetFileSize(Arg6);
      Num7 := GetBytesRemaining(Arg6);
      ExtPArea8 := GetApAbsPcl(Arg6);
      Total := GetElapsedTics(Arg6);
      Num2 := GetBlockNum(Arg6);
      case GetCheckType(Arg6) of
        0: begin
          Temp10 := 'None';
        end;
        1: begin
          Temp10 := 'Chksum';
        end;
        2: begin
          Temp10 := 'Chksum2';
        end;
        3: begin
          Temp10 := 'Crc16';
        end;
        4: begin
          Temp10 := 'Crc32';
        end;
        5: begin
          Temp10 := 'CrcKer';
        end;
      end;
      if (ExtPArea9=0) and (ZmodArea2>0) then begin
        ExtPArea9 := ZmodArea2;
        ExtPArea10 := ZmodArea3;
      end;
      WriteAt(17, 2, PadRight(copy(Temp10+'/'+LongStr(Num), 1, 12), 12));
      WriteAt(17, 3, PadRight(UpdateApmiApmo4(GetFilename(Arg6)), 12));
      WriteAt(17, 4, PadRight(FormatStrUtil(pointer(ExtPArea7)), 12));
      WriteAt(17, 5, PadRight(FormatStrUtil(pointer(ExtPArea8)), 12));
      WriteAt(17, 6, PadRight(FormatStrUtil(pointer(Num7)), 12));
      WriteAt(49, 1, StrUtilCopyData(FormatStrUtil(pointer(longint(GetTotalErrors(Arg6)))), 9));
      if ProtArea4>0 then begin
        { Display the text with its screen attribute. }
        WriteColourAt(49, 19, UserArea33, LongStr(word(ExtProtoGetExtProto)));
      end;
      if ZmodArea7 then begin
        if (pointer(ExtPArea7)=nil) or (Num=0) then begin
          Num8 := 0;
        end else begin
          Num8 := ExtPArea7 div Num+1;
        end;
        WriteAt(49, 2, StrUtilCopyData(FormatStrUtil(pointer(longint(Num8))), 9));
        if ExtPArea34=1 then begin
          WriteAt(16, 10, StrUtilCopyText3(ExtPArea6-ExtPArea8, 13));
        end;
        WriteAt(49, 3, StrUtilCopyData(FormatStrUtil(pointer(longint(Num2))), 9));
        if Num<>0 then begin
          Temp9 := (Num-1+Num7) div Num;
          WriteAt(49, 4, StrUtilCopyData(FormatStrUtil(pointer(longint(Temp9))), 9));
        end;
        if PbSeArea373<>0 then begin
          WriteAt(50, 5, StrUtilDeleteText4(TermEngGetTermEng10(pointer(ApAbsPclGetApAbsPcl7(Arg6, pointer(
  ExtPArea7))))));
          WriteAt(50, 6, StrUtilDeleteText4(TermEngGetTermEng10(pointer(Tics2Secs(Total)))));
        end;
        if (pointer(ExtPArea8)=nil) or (ExtPArea8<TransferStart) then begin
          WriteAt(18, 12, RepeatChar(176, ExtPArea19-1));
        end;
        TransferStart := ExtPArea8;
        if pointer(ExtPArea7)<>nil then begin
          Temp7 := Num7;
          Temp7 := Temp7/ExtPArea7;
        end else begin
          Temp7 := 1.0;
        end;
        ClearExtProto(12, 18, 40, 1.0-Temp7);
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
      if (ExtPArea34=1) and (ExtPArea15=0) then begin
        Value4 := CnstArea113View[ord(ExtPArea27)].a;
        if Value4=0 then begin
          ExtPArea15 := 1;
        end;
        if (Value4>0) and ((Value4<=GetTotalErrors(Arg6)) and (ExtPArea7>0)) then begin
          Flag := GetApCom2(longint(PPointer(PPointer(Arg6)^)^))<>0;
          if Flag then begin
            if PbSeArea22View[ord(ExtPArea27)].a then begin
              FieldWord := FieldWord or 4;
            end;
            PortResult := 6000;
            ExtPArea15 := 1;
            WriteAt(23, 19, 'AutoOn');
          end;
        end;
      end;
      ExtProtoUpdateFile(14, 13, 45);
      if (ExtPArea7>0) and (Num<ExtPArea7) then begin
        ExtProtoWriteFile;
        WriteAt(19, 8, NumberField(trunc(TransferRate), 6));
        if ZmodArea7 then begin
          WriteAt(51, 8, TimeMenuFmt2(Tics2Secs(Total)+ApAbsPclGetApAbsPcl7(Arg6, pointer(Num7))));
          WriteAt(51, 9, TimeMenuFmt2(Tics2Secs(Total)));
          WriteAt(51, 10, TimeMenuFmt2(ApAbsPclGetApAbsPcl7(Arg6, pointer(Num7))));
        end;
      end;
      Temp6 := DialArea23 div 10;
      if Temp6>0.0 then begin
        ExtPArea17 := TransferRate/Temp6*100.0;
      end else begin
        ExtPArea17 := 0.0;
      end;
      WriteAt(21, 9, FormatReal(DgroArea72, ExtPArea17Word, 7, 0)+'%');
    end;
  end;
  if (Arg4<>0) and ((ExtPArea4<>1) or (ExtPArea20<>0)) then begin
    ExtPArea3 := 0;
    UpdateDeviDial(0);
    ExtProtoUpdateExtProto5;
    if ExtPArea5<>0 then begin
      CloseWindow;
    end;
    CloseWindow;
    UpdateWindows2;
  end;
end;


procedure ExtProtoUpdateExtProto7(Arg4: longint);
var
  Temp12: TByteArray44;
  Temp13: TStr79;
  Value5: byte;

begin
  Value5 := 0;
  Temp13 := ApmiApmoGetApmiApmo6(GetPathname(pointer(Arg4)));
  if ExtPArea26=0 then begin
    Value5 := GetArchive(Temp13);
    if Value5<>0 then begin
      FindFirst(CnstArea45View[Value5].a+'*.*', 32, Temp12);          { Start the directory search. }
      if (DosStatus=3) and not FaxTablGetFaxTabl6(CnstArea45View[Value5].a) then begin
        Value5 := 0;
      end;
      if Value5<>0 then begin
        SetDestinationDirectory(pointer(Arg4), CnstArea45View[Value5].a);
      end else begin
        Value5 := 0;
      end;
    end;
  end;
  if Value5=0 then begin
    case ExtPArea4 of
      0: begin
        Value5 := ExtPArea26;
        if (Value5=0) or (Value5>8) then begin
          Value5 := 1;
        end;
        SetDestinationDirectory(pointer(Arg4), CnstArea23View[Value5]);
      end;
      1: begin
        SetDestinationDirectory(pointer(Arg4), UserArea63);
      end;
      2: begin
      end;
    end;
  end;
  SetApAbsPcl5(pointer(Arg4), ApmiApmoGetApmiApmo6(Temp13));
end;


function WriteRemove: byte;
var
  Temp9: byte;
  Temp7: TByteArray12;
  Num: word;
  Temp8: TByteArray2;
  Num7: word;
  Num10: word;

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
      FaxCArea34(EngArea8, 1, 1);
    end else if LastKey=315 then begin
      SetupIntlUpdateSetupIntl15;
    end else if LastKey=72 then begin
      ExtPArea2 := not ExtPArea2;
      if (ExtPArea23<>0) and (ExtPArea35<>0) then begin
        WriteAt(11, 5, YesNo(ExtPArea2));
      end else begin
        WriteAt(9, 20, copy(YesNo(ExtPArea2), 1, 1));
      end;
    end else if (LastKey=83) and (ExtPArea34=1) then begin
      ZmodArea := 1;
      PortResult := 9950;
    end else if (LastKey=80) and ((ExtPArea4<>1) and (ExtPArea34=1)) then begin
      ModemEdUpdateDownload2(ExtPArea26);
      if (ExtPArea23=0) or (ExtPArea35=0) then begin
        WriteAt(13, 16, PadRight(StrUtilGetStrUtil50(ModemEdGetModemEd2(ExtPArea26), 46), 46));
      end;
    end else if LastKey=360 then begin
      inc(FidoArea11);
      if FidoArea11>4 then begin
        FidoArea11 := 1;
      end;
      if TermEngGetTermEng11(DialArea20, DialArea21) then begin
      end;
    end else if LastKey=361 then begin
      inc(ExtPArea28);
      if ExtPArea28>6 then begin
        ExtPArea28 := 1;
      end;
      if TermEngGetTermEng11(DialArea20, DialArea21) then begin
      end;
    end else if LastKey=292 then begin
      Temp9 := CnstArea114View[ord(ExtPArea27)].a;
      CnstArea114View[ord(ExtPArea27)].a := 0;
      if ShowDialogs('WARNING, DOS-shell not recommended while transfering files', 'Ignore warning',
    'Wait until transfer is finished', 0, 2)=1 then begin
        TermKeysUpdateDirectory('', SwapMode);
      end;
      CnstArea114View[ord(ExtPArea27)].a := Temp9;
    end else if (LastKey=328) or (LastKey=336) then begin
      if ProtArea4>0 then begin
        if ProtArea4<4 then begin
          TermKeysUpdateTermKeys19('Function not supported by fossil', 1);
        end else if (LastKey=336) and (ExtProtoGetExtProto=1) then begin
          TermKeysUpdateTermKeys19('No B-channels to remove', 1);
        end else begin
          Num10 := 36868;
          Num := ord(ModeArea5)-1;
          if LastKey=328 then begin                                   { Check the keyboard input. }
            Num7 := 1;
          end else begin
            Num7 := 2;
          end;
          Intr(20, Num10);
          if Num10<>0 then begin
            TermKeysUpdateTermKeys19('Not available', 1);
          end;
        end;
      end else begin
        TermKeysUpdateTermKeys19('Only available with cFos (ISDN fossil driver)', 1);
      end;
    end else if (LastKey=73) and ((ExtPArea23=0) or (ExtPArea35=0)) then begin
      ZmodArea7 := not ZmodArea7;
      PbSeArea82 := ZmodArea7;
      if not ZmodArea7 then begin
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


procedure ExtProtoSetDownload2(Arg7: longint; Arg4: byte);
var
  Temp14: TByteArray128;
  Temp15: TStr79;
  Value6: byte;
  Temp16: TStr128;
  Temp17: TByteArray1;
  Temp18: TStr50;
  Value7: byte;
  Value8: byte;
  Value9: byte absolute Temp16;
  Value10: byte absolute Temp18;
  Temp19: TFields15 absolute Temp14;
  Value11: byte absolute Temp15;

begin
  Temp15 := GetPathname(pointer(Arg7));
  Value6 := GetProtocol(pointer(Arg7));
  Value9 := 0;
  Value10 := 0;
  case Arg4 of
    0, 4: begin
      ExtProtoUpdateExtProto3;
    end;
    1: begin
      dec(ExtPArea6, ExtPArea8);
      if (FileArea15<>(-1)) and (FidoArea8<>0) then begin
        inc(PFields13(DialArea27View[FileArea15])^.f, ExtPArea7 div 1024);
      end;
      Temp16 := 'Rcvd:'+NumberField(trunc(TransferRate), 5)+' CPS  '+NumberField(trunc(ExtPArea17), 3)+'% '+NumberField(
  ExtPArea7, 9)+'b  ';
      Temp18 := Temp15;
      if ExtPArea4=1 then begin
        FidoArea7 := 1;
      end;
      ExtProtoUpdateExtProto7(longint(ExtPArea));
      if ExtPArea3<>0 then begin
        if (ExtPArea23=0) or (ExtPArea35=0) then begin
          WriteAt(13, 16, PadRight(copy(PFields4(PPointer(ExtPArea)^)^.f, 1, 45), 45));
        end;
        ExtProtoUpdateExtProto4;
      end;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
      if (ExtPArea23<>0) and EngArea50 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(600);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    2: begin
      Temp16 := 'Download : Aborted '+Temp15;
      if not GetProtocol(pointer(Arg7)) in [6, 10] then begin
        Temp16 := Temp16+' (deleted)';
        assign(Temp19, Temp15);                                       { Associate the file with its DOS name. }
        erase(Temp19);
        if ioresult<>0 then begin
        end;
      end;
      if (ExtPArea23<>0) and EngArea50 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(300);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    3: begin
      Temp16 := 'Rcvd: Skipped '+Temp15;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
    end;
    5: begin
      if (FileArea15<>(-1)) and (FidoArea8<>0) then begin
        inc(PFields14(DialArea27View[FileArea15])^.f, ExtPArea7 div 1024);
      end;
      Value8 := 0;
      for Value7 := 1 to 4 do begin
        if FaxTablGetFaxTabl2(Temp15)=CnstArea115View[Value7] then begin
          Value8 := Value7;
        end;
      end;
      if Value8<>0 then begin
        Temp16 := 'Will Delete reply package: '+CnstArea115View[Value8];
        RunTermEng3(Temp16);
        if ExtPArea3<>0 then begin
          WriteAt(13, 15, PadRight(Temp16, 46));
        end;
        WaitTicks(50);
        assign(ImpoArea12, Temp15);                                   { Associate the file with its DOS name. }
        erase(ImpoArea12);
        NodeArea7 := ioresult;
      end;
      Temp16 := 'Sent:'+NumberField(trunc(TransferRate), 5)+' CPS  '+NumberField(trunc(ExtPArea17), 3)+'% '+NumberField(
  ExtPArea7, 9)+'b  ';
      Temp18 := Temp15;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
      if ExtPArea3<>0 then begin
        ExtProtoUpdateExtProto4;
      end;
      if (ExtPArea23<>0) and EngArea50 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(600);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    6: begin
      Temp16 := 'Sent: Aborted '+Temp15;
      if (ExtPArea23<>0) and EngArea50 then begin
        UpdateOpCrt12(500);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt12(300);
        ApTimerUpdateApTimer2(50);
        UpdateOpCrt13;
      end;
    end;
    7: begin
      Temp16 := 'Sent: Skipped '+Temp15;
      if ExtPArea12<>0 then begin
        dec(ExtPArea9);
        inc(ExtPArea11, ExtPArea7);
      end;
    end;
  end;
  if Value9<>0 then begin
    if ((ExtPArea23=0) or (ExtPArea35=0)) and (ExtPArea3<>0) then begin
      WriteAt(13, 15, PadRight(StrUtilGetStrUtil50(Temp16+FaxTablGetFaxTabl2(Temp18), 46), 46));
    end;
    if Value11=0 then begin
      RunTermEng3(Temp16);
    end else begin
      RunTermEng3(Temp16);
      RunTermEng3(Temp15);
    end;
  end;
end;


function GetArchive(Arg4: TStr79): byte;
var
  Value12: byte;
  Value13: byte;
  ArgView: byte absolute Arg4;
  ArgView2: TByteArray80 absolute Arg4;

begin
  GetArchive := 0;
  if ArgView<>0 then begin
    Arg4 := UpdateApmiApmo4(ApmiApmoGetApmiApmo6(Arg4));
    for Value12 := 1 to 19 do begin
      if CnstArea59View[Value12].a<>0 then begin
        if CnstArea59View3[Value12]='*MAIL' then begin
          for Value13 := 1 to 7 do begin
            { Locate the text in the string. }
            if (pos('.'+WeekdayCodesView[Value13], Arg4)<>0) and (ArgView2[ArgView] in [48..57, 65..70]) or (pos('.PKT',
  Arg4)<>0) then
    begin
              GetArchive := Value12;
              exit;
            end;
          end;
        end else if CnstArea59View3[Value12]='*ARCHIVE' then begin
          for Value13 := 1 to 12 do begin
            if (pos('.'+ArchiveTypesView[Value13], Arg4)<>0) or (pos('.'+copy(ArchiveTypesView[Value13], 1, 2), Arg4)<>0)
  and (ArgView2[ArgView]
    in [48..57]) then begin
              GetArchive := Value12;
              exit;
            end;
          end;
        end else if CnstArea59View3[Value12]='*PICTURES' then begin
          for Value13 := 1 to 12 do begin
            { Locate the text in the string. }
            if pos('.'+ImageTypesView[Value13], Arg4)<>0 then begin
              GetArchive := Value12;
              exit;
            end;
          end;
        end else if CnstArea59View3[Value12]='*SOUND' then begin
          for Value13 := 1 to 5 do begin
            if pos('.'+MediaTypesView[Value13], Arg4)<>0 then begin
              GetArchive := Value12;
              exit;
            end;
          end;
        end else if RunStrUtil2(Arg4, CnstArea59View3[Value12]) then begin
          GetArchive := Value12;
          exit;
        end;
      end;
    end;
  end;
end;


function ExtProtoSetReset(Arg4: pointer): byte;
var
  Temp9: TByteArray1;
  Temp20: TStr79;
  Temp21: TByteArray128;
  Total2: longint;
  Value14: byte absolute Temp20;
  Temp22: TFields15 absolute Temp21;

begin
  ExtProtoSetReset := 0;
  ExtProtoUpdateExtProto7(longint(Arg4));
  ExtProtoUpdateExtProto(Arg4);
  Temp20 := GetPathname(Arg4);
  ExtProtoUpdateDownload(Arg4);
  if (Value14<>0) and (SupportsBatch(Arg4) and (GetFileSize(Arg4)+16384>ExtPArea6)) then begin
    PortResult := 9951;
  end else begin
    assign(Temp22, Temp20);                                           { Associate the file with its DOS name. }
    reset(Temp22, 1);
    NodeArea7 := ioresult;
    if NodeArea7=2 then begin
      ExtProtoSetReset := 1;
    end else if NodeArea7=0 then begin
      {$I+}close(Temp22); {$I-}
      if (ProtArea35<>0) and (GetFileSize(Arg4)>FaxTablSetReset(Temp20)) then begin
        if ProtArea38<>0 then begin
          assign(Temp22, Temp20);
          reset(Temp22, 128);                                         { Open an existing file. }
          GetFTime(Temp21, Total2);
          close(Temp22);
          NodeArea7 := ioresult;
          Total2 := ApAbsPclUnpackDate(Total2);
          if PFields17(PPointer(Arg4)^)^.f=Total2 then begin
            ExtProtoSetReset := 1;
            exit;
          end;
        end else begin
          ExtProtoSetReset := 1;
          exit;
        end;
      end;
      if ProtArea39<>0 then begin
        ExtProtoSetReset := 1;
      end else if (ProtArea37<>0) and ApAbsPclAssignFile2(Temp20) then begin
        SetApAbsPcl5(Arg4, ApmiApmoGetApmiApmo6(Temp20));
        ExtProtoSetReset := 1;
      end;
    end;
  end;
end;


procedure ExtProtoUpdateExtProto8(Arg6: longint; Arg4: pointer);

begin
  if ProtocolInProgress(pointer(Arg6)) then begin
    exit;
  end;
  if PWord(Arg4)^ mod 10000<>0 then begin
  end;
end;


procedure ExtProtoUpdateExtProto10(Arg8: longint; Arg9: byte; Arg5: byte; Arg6: byte; Arg4: TStr79);

  procedure ExtProtoUpdateExtProto9(var Arg16); near;

  begin
    ExtPArea14 := Arg5<>8;
    ExtPArea34 := Arg9;
    ApAbsPclUpdateApAbsPcl20(pointer(Arg16), DialArea23);
    SetLogFileProc(pointer(Arg16), @ExtProtoSetDownload2);
    SetShowStatusProc(pointer(Arg16), @ExtProtoUpdateExtProto6);
    SetApAbsPcl5(pointer(Arg16), '');
    SetNextFileFunc(pointer(Arg16), @ApAbsPclSetStatus4);
    SetFileList(ExtPArea, longint(XferArea));
    if Arg5<>8 then begin
      SetBackgroundProc(pointer(Arg16), @ExtProtoUpdateExtProto2);
    end;
    if not Arg5 in [6, 8, 10] then begin
      UpdateApAbsPcl(pointer(Arg16), 1);
    end;
    case ExtPArea34 of
      1: begin
        case Arg6 of
          2: begin
            SetDestinationDirectory(pointer(Arg16), Arg4);
          end;
          1: begin
            SetDestinationDirectory(pointer(Arg16), UserArea63);
          end;
          0: begin
            ExtProtoUpdateExtProto7(longint(pointer(Arg16)));
            if (Arg5=8) or not SupportsBatch(pointer(Arg16)) then begin
              { Locate the text in the string. }
              if (HostArea2>12) or ((pos(':', HostArea2View)<>0) or (pos('\', HostArea2View)<>0)) then begin
                SetDestinationDirectory(pointer(Arg16), ApmiApmoGetApmiApmo8(HostArea2View));
                SetApAbsPcl5(pointer(Arg16), ApmiApmoGetApmiApmo6(HostArea2View));
              end else begin
                SetApAbsPcl5(pointer(Arg16), HostArea2View);
              end;
            end;
          end;
        end;
      end;
      0: begin
        if (Arg5=8) or not SupportsBatch(pointer(Arg16)) then begin
          PFields10(PPointer(pointer(Arg16))^)^.f := 1;
          PFields11(PPointer(pointer(Arg16))^)^.f := 0;
          if ApAbsPclSetStatus4(pointer(Arg16), HostArea2) then begin
            SetFileMask(pointer(Arg16), HostArea2View);
          end;
        end;
      end;
    end;
    ExtProtoUpdateDownload(pointer(Arg16));
  end;


  procedure ExtProtoUpdateProtocol; near;
  var
    Temp23: TByteArray10;
    Value15: byte;
    Temp24: TFields18 absolute Temp23;
    Temp25: TFields6 absolute Temp23;
    Value16: byte absolute Temp23;
    Temp26: TFields19 absolute Temp23;

  begin
    case Arg5 of
      6, 10: begin
        InitZmodem(ExtPArea, Arg8);
        if PortResult=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          if Arg5=6 then begin
            SetApZmodem2(ExtPArea, 0);
            ExtPArea22 := 'Zmodem';
          end else begin
            SetApZmodem2(ExtPArea, 1);
            ExtPArea22 := 'ZedZap';
          end;
          SetHandshakeWait(ExtPArea, Secs2Tics(10), 5);
          if ProtArea39<>0 then begin
            SetFileMgmtOptions(ExtPArea, 1, 0, 4);
          end else if ProtArea38<>0 then begin
            SetFileMgmtOptions(ExtPArea, 1, 0, 1);
          end else begin
            SetFileMgmtOptions(ExtPArea, 1, 0, 7);
          end;
          SetAcceptFileFunc(ExtPArea, @ExtProtoSetReset);
          UpdateApZmodem(ExtPArea, ProtArea35);
          if (Arg6<>1) or (ExtPArea34=1) then begin
            case ExtPArea34 of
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
        ExtPArea21 := 2048;
        UpdateProtHelp(ExtPArea, Arg8);
        if PortResult=0 then begin
          ExtProtoUpdateExtProto9(ExtPArea);
          case ExtPArea34 of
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
          UpdateApXmodem(ExtPArea, 182);
          SetHandshakeWait(ExtPArea, Secs2Tics(10), 5);
          case ExtPArea34 of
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
          UpdateApXmodem(ExtPArea, 182);
          SetHandshakeWait(ExtPArea, Secs2Tics(10), 5);
          case ExtPArea34 of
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
          case ExtPArea34 of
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
          UpdateApAbsPcl(ExtPArea, 1);
          NewTimerSecs(Temp24.f, 10);
          Temp25.f := 0;
          CompBUpdateCompB17(ExtPArea);
          TermKeysUpdateTermKeys18('Waiting for CompuServe');
          LastKey := 0;                                               { Check the keyboard input. }
          repeat
            if GetScreSave then begin
              LastKey := ScreSaveGetScreSave;
            end else if CompArea4(Arg8)<>0 then begin
              CompArea3(Arg8, Value16);
              if Value16=16 then begin
                CompBUpdateCompB18(ExtPArea, Temp25.f, Value15);
              end;
            end;
          { Check the keyboard input. }
          until (Temp25.f<>0) or (TimerExpired(Temp26.f) or (LastKey=27));
          if Temp25.f<>0 then begin
            if Value15<>0 then begin
              ExtPArea34 := 0;
            end else begin
              ExtPArea34 := 1;
            end;
            case ExtPArea34 of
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
    if (ExtPArea34=0) and ((PortResult=9902) and (LastKey<>27)) then begin
      TermKeysUpdateTermKeys20('Upload was cancelled by remote, possible out of diskspace', 25, 1);
      RunTermEng3('Remote cancelled transfer');
      LastKey := 27;
    end;
  end;


begin
  NewTimer(ExtPArea30Value, 6);
  ExtPArea5 := 0;
  ExtPArea24 := FaxArea8;
  if Arg9=0 then begin
    FaxArea8 := chr(192);
  end else begin
    FaxArea8 := chr(194);
  end;
  SetHelpTopic('PROTOCOL.HLP', '^hTransfering files^n');              { Select help for this screen. }
  SetTermEng(0);
  ZmodArea7 := PbSeArea82;
  ExtPArea25 := OpCrArea11;
  OpCrArea11 := 1;
  ExtPArea31 := GetTermEng5(ord(ModeArea9));
  ExtPArea32 := ModeArea7;
  ExtPArea33 := ModeArea8;
  if ((ExtPArea31<>0) or ((ExtPArea32<>8) or (ExtPArea33<>#1))) and (Arg5<>7) then begin
    ChangeParity(EngArea8, 0);
    ChangeDataBits(EngArea8, 8);
    ChangeStopBits(EngArea8, 1);
  end;
  ExtPArea16 := GetApCom3(longint(EngArea8));
  ExtPArea4 := Arg6;
  if ExtPArea4=1 then begin
    ExtPArea26 := 0;
  end;
  if (ExtPArea4<>1) and ((Arg5=10) and (EngArea24=#1)) then begin
    ChangeBufferSizes(EngArea8, 0, 16484);
  end;
  FidoArea7 := 0;
  ExtPArea15 := 0;
  TermEngClearBuffer;
  SetApCom6(pointer(Arg8), @WriteRemove);
  SetApCom3(pointer(Arg8), @ExtProtoUpdateExtProto8);
  ExtPArea14 := false;
  ExtPArea21 := 0;
  if CnstArea112View[ord(ExtPArea27)].a<>0 then begin
    ExtPArea21 := 4;
  end;
  if Arg5=10 then begin
    inc(ExtPArea21, 32768);
  end;
  DgroArea90 := ProtArea34;
  DgroArea89 := ProtArea36;
  RunTermEng3('Protocol : '+BlockProtocolsView[Arg5]+' started');
  ExtProtoUpdateProtocol;
  ZmodArea7 := false;
  if ExtPArea4<>1 then begin
    if LastKey<>27 then begin                                         { Check the keyboard input. }
      TermKeysUpdateTransfer(2);
    end else begin
      TermKeysUpdateTransfer(3);
    end;
    if (Arg5=10) and (EngArea24=#1) then begin
      ChangeBufferSizes(EngArea8, 0, FidoArea10+100);
    end;
    UpdateEscape(ProtArea43);
    if ExtPArea34=1 then begin
      XferWinUpdateError;
    end else begin
      XferWinUpdateError2;
    end;
    SetTermEng(1);
    StartClock(6);                                                    { Mark the start of the interval. }
    ChangeParity(EngArea8, ExtPArea31);
    ChangeDataBits(EngArea8, ExtPArea32);
    ChangeStopBits(EngArea8, ord(ExtPArea33));
    OpCrArea11 := ExtPArea25;
    FaxCArea34(EngArea8, 1, 1);
    SetDTR(EngArea8, 1);
    SetRTS(EngArea8, true);
  end;
  FaxArea8 := ExtPArea24;
end;

end.
