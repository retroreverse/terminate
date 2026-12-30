{ Transfer window. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit XferWin;
interface
uses TTypes;
function UpperXferWinMail(Arg: TStr79): byte;
procedure DrawXferWin(Arg: byte);
procedure RunXferWin4(Arg: longint; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: TStr79);
procedure DrawXferWinFile2(Arg: byte; Arg2: byte; Arg3: byte);
procedure RunXferWin(Arg: pointer; Arg2: byte; Arg3: byte);
function DrawXferWin5: byte;
procedure DrawXferWin3(Arg: longint);
procedure XferWinAssignFileDownload(Arg: longint; Arg2: byte);
function XferWinAssignFile2(Arg: pointer): byte;
procedure RunXferWin2(Arg: longint; var Arg2);
procedure XferWinFindFilePath(Arg: pointer);
procedure DrawXferWin2(Arg: pointer);
procedure XferWinFindFile(Arg: longint);
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, TermUI, TermUtil, TermEng, ExtProto, FileUtil, ProtoMsg,
  ApAscii, ApKermit, ApZmodem, ApYmodem, ApXmodem, ApAbsPcl, ApCom, ApTimer, WinPick, KeyInput, TaskEnv, Windows, MenuFmt,
  StrUtil, ApMisc, StrCase, OpCrt;
type
  TBlock102=record case byte of 0: (p: array[0..257] of byte; v: byte) end; PField=^TBlock102;
  TBlock1022=record case byte of 0: (p: array[0..257] of byte; v: string) end; PField2=^TBlock1022;
  TBlock103=record case byte of 0: (p: array[0..258] of byte; v: byte) end; PField3=^TBlock103;
  TBlock104=record case byte of 0: (p: array[0..259] of byte; v: byte) end; PField4=^TBlock104;
  TBlock9=record case byte of 0: (p: array[0..8] of byte; v: longint) end; PField5=^TBlock9;
  TFields=record case byte of 0: (Val: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf190: array[0..32] of byte; Num6: word) end; PFields2=^TFields2;
var
  ConfFlagCount: longint absolute ConfFlag;
  XferFlag4Count: longint absolute XferFlag4;
  WeekdayCodesBuffer: array[0..1] of TStr2 absolute WeekdayCodes;
  ArchiveTypesBuffer: array[0..1] of TStr3 absolute ArchiveTypes;
  BlockProtocolsBuffer: array[0..1] of TStr10 absolute BlockProtocols;
  AllCharsView: ZSet absolute AllChars;
  ModemCharsView: ZSet absolute ModemChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot27: byte absolute FileMode;
  XferArea2Value: byte absolute XferArea2;
  XferAddrValue: byte absolute XferAddr;
  XferAddrCount: longint absolute XferAddr;
  XferFlag12View: TByteArray8 absolute XferFlag12;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  SetuFlag29Buffer: array[0..1] of TStr55 absolute SetuFlag29;
  Slot42: array[0..1] of record v: byte; f: array[1..55] of byte end absolute InfoFlag27;
  Slot148: array[0..1] of record v: byte; f: array[1..55] of byte end absolute XferBuf4;
  Slot149: array[0..1] of record v: byte; f: array[1..55] of byte end absolute XferFlag19;
  Slot150: array[0..1] of record v: byte; f: array[1..55] of byte end absolute XferBuf5;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  ExtPBufBuffer2: array[0..1] of TByteArray47 absolute ExtPBuf;
  Slot151: array[0..1] of record v: byte; f: array[1..59] of byte end absolute SetuBuf7;
  SetuBuf7Buffer: array[0..1] of TStr59 absolute SetuBuf7;
  SetuBuf8Buffer: array[0..1] of TStr59 absolute SetuBuf8;
  XferBuf6Buffer: array[0..1] of TStr12 absolute XferBuf6;
  StarFlag20View: TStr79 absolute StarFlag20;
  EmsiFlag5Word: word absolute EmsiFlag5;
  ImpoFlag7Text: string absolute ImpoFlag7;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  FaxCAddr2View: TCallBack8 absolute FaxCAddr2;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{$F-}
procedure DrawXferWin4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: real); forward;
function GetXferWin(Arg: byte): TStr4; forward;
{$F+}
{ Mark the start of the interval. }
procedure DrawXferWin(Arg: byte);
begin
  if (GetApCom3(EngTotal)<>0) and (XferFlag<>0) then begin
    ShowTermUtil4;
    ShowTermUtil('Press Escape to abort hangup     ');
    StartClock(6);
    while (KeyReady=0) and (Arg>ElapsedSecs(6)) do begin
      WriteAt(33, 2, NumberField(Arg - ElapsedSecs(6), 2));
    end;
    CloseWindow;
    CloseTermUtil;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
      if LastKey<>27 then begin
        ReportDialogsCarrier2(0);
      end;
    end else begin
      ReportDialogsCarrier2(0);
    end;
    LastKey := 27;
  end;
end;
{ Start the directory search. }
procedure XferWinFindFilePath(Arg: pointer);
var
  Val2: byte;
  Val3: byte absolute Val2;
begin
  repeat
    if ((PField(PLongAt0(longint(Arg))^)^.v)>1) and ((PField4(PLongAt0(longint(Arg))^)^.v)=58) then begin
      XferTotal := DriveFree((PField3(PLongAt0(longint(Arg))^)^.v) - 64);
    end else begin
      XferTotal := DriveFree(0);
    end;
    findfirst(AddBackslash(PField2(PLongAt0(longint(Arg))^)^.v)+'*.*', 32, SearchRec(ConfBuf9View));
    if DosStatus=3 then begin
      XferTotal := 0;
    end;
    if XferTotal<=1 then begin
      ShowTermUtilTransfer(3);
      TimeTermUtil4('Path not available for download', 40, 1);
      Val3 := XferFlag;
      XferFlag := 1;
      DrawXferWin(30);
      XferFlag := Val3;
      if GetApCom3(EngTotal)<>0 then begin
        repeat
          LastKey := ShowTermUtil2(ExtPBufBuffer2[XferFlag20], 'New download path', 45, AllCharsView-ModemCharsView);
          ExtPBufBuffer[XferFlag20] := AddBackslash(TrimChars(ExtPBufBuffer[XferFlag20], [32]));
        until (TermUIFindFileDirectory(ExtPBufBuffer[XferFlag20])<>0) or (LastKey=27);
      end;
      SetDestinationDirectory(Arg, ExtPBufBuffer[XferFlag20]);
    end;
  until (XferTotal>=1) or (LastKey=27);
end;
{ Write the text in the active window. }
procedure DrawXferWin2(Arg: pointer);
begin
  if XferFlag8<>0 then begin
    exit;
  end;
  if (PField(PLongAt0(longint(Arg))^)^.v)=0 then begin
    WriteAt(13, 17, PadRight(copy(ProgFlagView, 1, 45), 45));
  end else begin
    WriteAt(13, 17, PadRight(copy(PField2(PLongAt0(longint(Arg))^)^.v, 1, 45), 45));
  end;
end;
{ Check for timeout. }
procedure DrawXferWin3(Arg: longint);
var
  Val2: byte;
  Val3: byte absolute Val2;
begin
  if SetuFlag87<>0 then begin
    RunTaskEnv2;
    RunTaskEnv2;
    RunTaskEnv2;
    RunTaskEnv2;
  end;
  if (ZmodFlag5=0) or (XferFlag8<>0) then begin
  end else begin
    if (TimerExpired(XferFlag12View)=0) or ((GetApAbsPcl(pointer(Arg)))=0) then begin
    end else begin
      NewTimer(XferFlag12, 1);
      UserFlag51 := SetuFlag34;
      if XferFlag9<>0 then begin
        if (XferFlag11 mod 2)=1 then begin
          WriteAt((XferFlag11 shr 1) + 18, 12, 'Û');
        end else begin
          WriteAt((XferFlag11 shr 1) + 18, 12, chr(PhonFlag4));
        end;
        inc(XferFlag11);
        if XferFlag11>79 then begin
          XferFlag11 := 1;
          XferFlag9 := 0;
        end;
      end else begin
        if (XferFlag11 mod 2)=1 then begin
          WriteAt((XferFlag11 shr 1) + 18, 12, ' ');
        end else begin
          WriteAt((XferFlag11 shr 1) + 18, 12, chr(PhonFlag5));
        end;
        inc(XferFlag11);
        if XferFlag11>78 then begin
          WriteAt((XferFlag11 shr 1) + 18, 12, ' ');
          XferFlag11 := 1;
          XferFlag9 := 1;
        end;
      end;
      if (ElapsedSecs(1) mod 5)=0 then begin
        Val3 := RunTermEng6(DialFlag17, DialFlag18);
      end;
    end;
  end;
end;
{$F-}
{ Write the text in the active window. }
procedure DrawXferWin4(Arg: byte; Arg2: byte; Arg3: byte; Arg4: real);
var
  Buf191: array[1..6] of byte;
  Temp: real absolute Buf191;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Buf192: array[1..254] of byte;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Val10: byte absolute Val9;
  Temp2: string absolute Val9;
begin
  Temp := 100.0/Arg3;
  Val5 := word(trunc((Arg4*100.0)/Temp));
  if Val5>Arg3 then begin
    Val5 := Arg3;
  end;
  fillchar(Val8, Val5, 219);
  Val10 := Val5;
  if Val5<>0 then begin
    WriteAt(Arg2, Arg, Temp2);
  end;
end;
{$F+}
{ Write the text in the active window. }
procedure DrawXferWinFile2(Arg: byte; Arg2: byte; Arg3: byte);
var
  Buf193: array[1..52] of byte;
  Temp3: TStr50 absolute Buf193;
begin
  if (XferFlag8=0) and (PortResult<>XferNum2) then begin
    WriteAt(Arg2, Arg, RepeatChar(32, 45));
    case PortResult of
      5000: begin
        Temp3 := 'Sending unpacked netmail';
      end;
      5001: begin
        Temp3 := 'Nothing to send';
      end;
      5002: begin
        Temp3 := 'Making file request';
      end;
      5003: begin
        Temp3 := 'Sending files';
      end;
      5004: begin
        Temp3 := copy('File not found '+ImpoFlag7Text, 1, 45);
      end;
      5005: begin
        Temp3 := copy('Skipping nul file '+ImpoFlag7Text, 1, 45);
      end;
      5006: begin
        Temp3 := copy('Truncating '+ImpoFlag7Text, 1, 45);
      end;
      5007: begin
        Temp3 := copy('Deleting '+ImpoFlag7Text, 1, 45);
      end;
      6000: begin
        Temp3 := 'Auto RTS low while writing activated';
      end;
      9950: begin
        Temp3 := 'Skipping file';
      end;
      9951: begin
        Temp3 := 'Out of diskspace, skipping file';
      end;
      else begin
        Temp3 := RunApMisc(PortResult mod 10000);
      end;
    end;
    WriteAt(Arg2, Arg, Temp3);
  end;
end;
{$F-}
{ Get xfer win. }
function GetXferWin(Arg: byte): TStr4;
begin
  if Arg=0 then begin
    GetXferWin := 'sent';
  end else begin
    GetXferWin := 'rcvd';
  end;
end;
{$F+}
{ Run xfer win. }
procedure RunXferWin(Arg: pointer; Arg2: byte; Arg3: byte);
var
  Buf194: array[1..2] of byte;
  Idx: integer absolute Buf194;
  Buf195: array[1..6] of byte;
  Temp4: real absolute Buf195;
  Buf196: array[1..6] of byte;
  Temp5: real absolute Buf196;
  Buf197: array[1..2] of byte;
  Num7: word absolute Buf197;
  Buf198: array[1..4] of byte;
  Total8: longint absolute Buf198;
  Buf199: array[1..4] of byte;
  Total9: longint absolute Buf199;
  Buf200: array[1..2] of byte;
  Num8: word absolute Buf200;
  Val11: byte;
  Val12: byte absolute Val11;
  Buf201: array[1..21] of byte;
  Temp6: TStr20 absolute Buf201;
  Buf202: array[1..2] of byte;
  Num9: word absolute Buf202;
  Val13: byte;
  Val14: byte absolute Val13;
  Arg6: array[1..2] of byte;
  { Window for Blind transfer. }
  procedure XferWinFindFileTime;
  begin
    if Total9>0 then begin
      Temp5 := XferTotal3 - GetInitialFilePos(Arg);
      XferRate := Temp5/(Total9/18.20000000001164);
    end else begin
      XferRate := DialTotal5 div 10;
    end;
    XferRate := ((int(ProtFlag29)/100.0)+1.0)*XferRate;
    SetActualBPS(Arg, trunc(XferRate) * 10);
  end;
begin
  if (Arg2<>0) and ((XferFlag2=0) or (XferFlag7<>0)) then begin
    if XferFlag8<>0 then begin
      OpenWindow(1, 1, 32, 7, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Blind transfer ');
      WriteAt(2, 1, 'Filename');
      WriteAt(2, 2, 'Filesize');
      WriteAt(2, 4, 'CPS');
      WriteAt(2, 5, 'H Hangup');
      if (GetProtocol(Arg) in [6, 10]) and (XferFlag16=1) then begin
        WriteAt(18, 5, 'S Skip file');
      end;
      WriteAt(11, 5, YesNo(XferFlag));
    end else begin
      OpenWindow(ScreenCols - 79, ScreenRows - 24, ScreenCols, ScreenRows - 1, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
  '');
      RunWindows4;
      SetWindow(ScreenCols - 18, ScreenRows - 22, ScreenCols - 2, ScreenRows - 2);
      UserFlag51 := SetuFlag31;
      ProcessWindows(59, 1, 59, 22, 179);
      PutCellChar(59, 0, UserFlag3);
      PutCellChar(59, 23, UserFlag4);
      WriteAt(0, 7, 'Ã'+RepeatChar(196, 58)+'´');
      WriteAt(0, 11, 'Ã'+RepeatChar(196, 58)+'´');
      WriteAt(0, 19, 'Ã'+RepeatChar(196, 58)+'´');
      ProcessWindows(15, 1, 15, 10, 179);
      PutCellChar(15, 0, UserFlag3);
      PutCellChar(15, 11, 193);
      PutCellChar(15, 7, 197);
      ProcessWindows(30, 1, 30, 10, 179);
      PutCellChar(30, 0, UserFlag3);
      PutCellChar(30, 11, 193);
      PutCellChar(30, 7, 197);
      ProcessWindows(48, 1, 48, 10, 179);
      PutCellChar(48, 0, UserFlag3);
      PutCellChar(48, 11, 193);
      PutCellChar(48, 7, 197);
      ProcessWindows(11, 12, 11, 18, 179);
      PutCellChar(11, 11, 194);
      PutCellChar(11, 19, 193);
      ProcessWindows(26, 20, 26, 22, 179);
      PutCellChar(26, 19, 194);
      PutCellChar(26, 23, UserFlag4);
      WriteAt(61, 0, chr(HelpFlag3)+' File transfer '+chr(HelpFlag2));
      ColourRect(62, 0, 76, 0, SetuFlag32);
      UserFlag51 := SetuFlag33;
      WriteAt(2, 1, 'Protocol');
      WriteAt(2, 2, 'Check/size');
      WriteAt(2, 3, 'File name');
      WriteAt(2, 4, 'File size');
      WriteAt(2, 5, 'Bytes '+GetXferWin(XferFlag16));
      WriteAt(2, 6, 'Bytes left');
      WriteAt(2, 8, 'Throughput');
      WriteAt(2, 9, 'Efficiency');
      WriteAt(2, 10, 'Diskspace');
      WriteAt(32, 1, 'Total errors');
      WriteAt(32, 2, 'Total blocks');
      WriteAt(32, 3, 'Blocks '+GetXferWin(XferFlag16));
      WriteAt(32, 4, 'Blocks left');
      WriteAt(32, 5, 'Total '+StrUtilCopyData(CallArea, 5));
      WriteAt(32, 6, 'Costs '+StrUtilCopyData(CallArea, 5));
      WriteAt(32, 8, 'Estimated time');
      WriteAt(32, 9, 'Elapsed time');
      WriteAt(32, 10, 'Remaining time');
      WriteAt(2, 12, 'Activity');
      WriteAt(2, 13, 'Progress');
      WriteAt(2, 14, 'Connect');
      WriteAt(2, 15, 'Status');
      WriteAt(2, 16, 'Log');
      WriteAt(2, 17, 'Path');
      if (XferFlag2=0) and (XferFlag16=1) then begin
        PutCellAttr(2, 17, FileFlag16);
      end;
      WriteAt(2, 18, 'Device');
      WriteAt(2, 20, 'Software flow');
      WriteAt(2, 21, 'Hangup after');
      PutCellAttr(2, 21, FileFlag16);
      WriteAt(2, 22, 'Skip rest of file');
      WriteAt(28, 20, 'Hardware flowcontrol');
      WriteAt(28, 21, 'RTS low while writing');
      WriteAt(28, 22, 'Toggle Info      Baud');
      PutCellAttr(35, 22, FileFlag16);
      if (GetProtocol(Arg) in [6, 10]) and (XferFlag16=1) then begin
        PutCellAttr(2, 22, FileFlag16);
      end;
      UserFlag51 := SetuFlag34;
      WriteAt(26, 8, 'CPS');
      with PFields(PPointerAt0(PLongAt0(longint(Arg))^)^)^ do begin
        WriteAt(13, 18, SetuFlag29Buffer[XferFlag22]);
        if StarFlag20>45 then begin
          WriteAt(13, 14, copy(StarFlag20View, 1, 45)+#16);
        end else begin
          WriteAt(13, 14, StarFlag20View);
        end;
        WriteAt(51, 22, LongStr(DialTotal5));
        Val14 := byte((GetApCom(PLongAt0(PLongAt0(longint(Arg))^)^))<>0);
        if Val14<>0 then begin
          WriteAt(17, 20, 'Xon/Xoff');
        end else begin
          WriteAt(22, 20, 'Off');
        end;
        Val14 := byte((GetApCom2(PLongAt0(PLongAt0(longint(Arg))^)^))<>0);
        if Val14<>0 then begin
          if Slot42[XferFlag22].v<>0 then begin
            WriteAt(51, 20, 'CTS/RTS');
          end else begin
            if Slot148[XferFlag22].v<>0 then begin
              WriteAt(51, 20, 'DSR/DTR');
            end;
          end;
        end else begin
          WriteAt(51, 20, 'Off');
        end;
      end;
        WriteAt(51, 21, YesNo(Slot149[XferFlag22].v));
        WriteAt(22, 21, YesNo(XferFlag));
        if XferFlag16=1 then begin
          DrawXferWin2(Arg);
          WriteAt(16, 10, StrUtilCopyText3(XferTotal, 13));
        end;
        XferFlag3 := 0;
        XferNum := 0;
        XferTotal4 := 0;
        XferTotal5 := 0;
        if (XferFlag16=0) and (SupportsBatch(Arg)<>0) and (XferFlag7<>0) then begin
          SetFileList(XferAddr, ConfFlagCount);
          SetNextFileFunc(XferAddr, @ApAbsPclSetStatus4);
          POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
          PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
          while ApAbsPclSetStatus4(XferAddr, ImpoFlag7Text)<>0 do begin
            findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));      { Start the directory search. }
            if DosStatus=0 then begin
              inc(XferNum);
              inc(XferTotal4, HostTotal);
            end;
          end;
          if XferNum>1 then begin
            XferFlag3 := 1;
            WriteColourAt(59, 7, SetuFlag31, 'Å'+RepeatChar(196, 19)+'´');
            UserFlag51 := SetuFlag33;
            WriteAt(61, 1, 'Bytes');
            WriteAt(61, 2, 'Time left');
            WriteAt(61, 3, 'Files left');
            WriteAt(61, 4, 'Bytes');
            WriteAt(61, 5, 'Complete');
            WriteAt(61, 6, CallArea);
            UserFlag51 := SetuFlag34;
            WriteAt(66, 1, StrUtilCopyText3(XferTotal4, 12));
            SetWindow(ScreenCols - 18, ScreenRows - 16, ScreenCols - 2, ScreenRows - 2);
          end;
          POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
          PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
        end;
        UserFlag51 := SetuFlag34;
        WriteAt(17, 1, BlockProtocolsBuffer[GetProtocol(Arg)]);
    end;
  end;
  if XferFlag8<>0 then begin
    XferTotal2 := GetFileSize(Arg);
    Num7 := GetBlockSize(Arg);
    Total8 := GetBytesRemaining(Arg);
    XferTotal3 := GetApAbsPcl(Arg);
    Total9 := GetElapsedTics(Arg);
    if (XferTotal2>0) and (Num7<XferTotal2) then begin
      XferWinFindFileTime;
      WriteAt(17, 1, PadRight(UpperString(GetFilename(Arg)), 12));
      WriteAt(17, 2, NumberField(XferTotal2, 12));
      if XferTotal2>0 then begin
        WriteAt(2, 3, LongStr((XferTotal3 * 100) div XferTotal2)+'%   ');
      end;
      WriteAt(17, 3, NumberField(XferTotal3, 12));
      WriteAt(17, 4, NumberField(trunc(XferRate), 12));
    end;
    MoveCursor(2, 3);
  end else begin
    UserFlag51 := SetuFlag34;
    with PFields2(PPointerAt0(longint(Arg))^)^ do begin
      Num7 := GetBlockSize(Arg);
      XferTotal2 := GetFileSize(Arg);
      Total8 := GetBytesRemaining(Arg);
      XferTotal3 := GetApAbsPcl(Arg);
      Total9 := GetElapsedTics(Arg);
      Num8 := GetBlockNum(Arg);
      case GetCheckType(Arg) of
        0: begin
          Temp6 := 'None';
        end;
        1: begin
          Temp6 := 'Chksum';
        end;
        2: begin
          Temp6 := 'Chksum2';
        end;
        3: begin
          Temp6 := 'Crc16';
        end;
        4: begin
          Temp6 := 'Crc32';
        end;
        5: begin
          Temp6 := 'CrcKer';
        end;
      end;
      WriteAt(17, 2, PadRight(copy(Temp6+'/'+LongStr(Num7), 1, 12), 12));
      WriteAt(17, 3, PadRight(UpperString(GetFilename(Arg)), 12));
      WriteAt(17, 4, PadRight(FormatStrUtil(XferTotal2), 12));
      WriteAt(17, 5, PadRight(FormatStrUtil(XferTotal3), 12));
      WriteAt(17, 6, PadRight(FormatStrUtil(Total8), 12));
      if ZmodFlag5<>0 then begin
        WriteAt(49, 1, StrUtilCopyData(FormatStrUtil(GetTotalErrors(Arg)), 9));
        if (XferTotal2=0) or (Num7=0) then begin
          Num9 := 0;
        end else begin
          Num9 := (XferTotal2 div Num7) + 1;
        end;
        WriteAt(49, 2, StrUtilCopyData(FormatStrUtil(Num9), 9));
        if XferFlag16=1 then begin
          WriteAt(16, 10, StrUtilCopyText3(XferTotal - XferTotal3, 13));
        end;
        WriteAt(49, 3, StrUtilCopyData(FormatStrUtil(Num8), 9));
        if Num7<>0 then begin
          Idx := ((Num7 - 1) + Total8) div Num7;
          WriteAt(49, 4, StrUtilCopyData(FormatStrUtil(Idx), 9));
        end;
        if InfoFlag83<>0 then begin
          WriteAt(50, 5, StrUtilDeleteText4((GetTermEng4(EstimateTransferSecs(Arg, XferTotal2))) + DialTotal2));
          WriteAt(50, 6, StrUtilDeleteText4((GetTermEng4(Tics2Secs(Total9))) + DialTotal2));
        end;
      end;
      if (XferFlag16=1) and (XferFlag17=0) then begin
        Val12 := Slot150[XferFlag22].v;
        if Val12=0 then begin
          XferFlag17 := 1;
        end;
        if (Val12>0) and (Val12<=GetTotalErrors(Arg)) and (XferTotal2>0) then begin
          Val14 := byte((GetApCom2(PLongAt0(PLongAt0(longint(Arg))^)^))<>0);
          if Val14<>0 then begin
            if Slot42[XferFlag22].v<>0 then begin
              Num6 := Num6 or 4;
            end;
            PortResult := 6000;
            XferFlag17 := 1;
            WriteAt(51, 21, 'AutoOn');
          end;
        end;
      end;
      if ZmodFlag5<>0 then begin
        if (XferTotal3=0) or (XferTotal3<XferFlag4Count) then begin
          WriteAt(18, 13, RepeatChar(176, 40));
        end;
        XferFlag4Count := XferTotal3;
        if XferTotal2<>0 then begin
          Temp5 := Total8;
          Temp5 := Temp5/XferTotal2;
        end else begin
          Temp5 := 1.0;
        end;
        DrawXferWin4(13, 18, 40, 1.0-Temp5);
        if XferTotal2>0 then begin
          WriteAt(13, 13, NumberField((XferTotal3 * 100) div XferTotal2, 3)+'%');
        end;
      end;
      DrawXferWinFile2(15, 13, 45);
      if (XferTotal2>0) and (Num7<XferTotal2) then begin
        XferWinFindFileTime;
        WriteAt(19, 8, NumberField(trunc(XferRate), 6));
        if ZmodFlag5<>0 then begin
          WriteAt(51, 8, TimeMenuFmt2(Tics2Secs(Total9) + EstimateTransferSecs(Arg, Total8)));
          WriteAt(51, 9, TimeMenuFmt2(Tics2Secs(Total9)));
          WriteAt(51, 10, TimeMenuFmt2(EstimateTransferSecs(Arg, Total8)));
        end;
      end;
      Temp4 := DialTotal5 div 10;
      if Temp4>0.0 then begin
        XferRate2 := (XferRate/Temp4)*100.0;
      end else begin
        XferRate2 := 0.0;
      end;
      WriteAt(21, 9, FormatReal(XferRate2, 7, 0)+'%');
      end;
      if XferFlag3<>0 then begin
        WriteAt(71, 2, copy(TimeMenuFmt2(EstimateTransferSecs(Arg, (XferTotal4 - XferTotal5) - XferTotal3)), 1, 7));
        if XferNum<=0 then begin
          XferNum := 0;
        end;
        if XferTotal5<=0 then begin
          XferTotal5 := 0;
        end;
        WriteAt(73, 3, NumberField(XferNum, 5));
        WriteAt(66, 4, StrUtilCopyText3((XferTotal4 - XferTotal5) - XferTotal3, 12));
        if XferTotal4>0 then begin
          WriteAt(74, 5, NumberField(((XferTotal5 + XferTotal3) * 100) div XferTotal4, 3)+'%');
        end;
        WriteAt(70, 6, StrUtilDeleteText4((GetTermEng4(EstimateTransferSecs(Arg, XferTotal4))) + DialTotal2));
      end;
  end;
  if (Arg3<>0) and ((XferFlag2=0) or (XferFlag7<>0)) then begin
    CloseWindow;
  end;
end;
{ Start the directory search. }
procedure XferWinFindFile(Arg: longint);
var
  Buf203: array[1..44] of byte;
  Temp7: TByteArray43 absolute Buf203;
  Buf204: array[1..80] of byte;
  Temp8: TStr79 absolute Buf204;
  Val15: byte;
  Val16: byte absolute Val15;
begin
  Val16 := 0;
  Temp8 := StrCaseCopyText3(GetPathname(pointer(Arg)));
  if XferFlag20=0 then begin
    Val16 := UpperXferWinMail(Temp8);
    if Val16<>0 then begin
      findfirst(SetuBuf8Buffer[Val16]+'*.*', 32, SearchRec(Temp7));
      if (DosStatus=3) and (MakeDirectories(SetuBuf8Buffer[Val16])=0) then begin
        Val16 := 0;
      end;
      if Val16<>0 then begin
        SetDestinationDirectory(pointer(Arg), SetuBuf8Buffer[Val16]);
      end else begin
        Val16 := 0;
      end;
    end;
  end;
  if Val16=0 then begin
    if XferFlag2<>0 then begin
      SetDestinationDirectory(pointer(Arg), UserArea15);
    end else begin
      Val16 := XferFlag20;
      if Val16=0 then begin
        Val16 := 1;
      end;
      SetDestinationDirectory(pointer(Arg), ExtPBufBuffer[XferFlag20]);
    end;
  end;
  SetApAbsPcl5(pointer(Arg), StrCaseCopyText3(Temp8));
end;
{ Read a normal or extended key. }
function DrawXferWin5: byte;
begin
  DrawXferWin5 := 0;
  inc(EmsiFlag5Word);
  if (EmsiFlag5Word mod 100)=0 then begin
    if GetApCom3(EngTotal)<>XferFlag18 then begin
      DrawXferWin5 := 1;
    end;
  end else begin
    if KeyReady<>0 then begin
      LastKey := GetWinPick10(ReadKeyCode);
      if LastKey=27 then begin
        DrawXferWin5 := 1;
        FaxCAddr2View(EngTotal, 1, 1);
      end else begin
        if LastKey=315 then begin
          ShowContextHelp;
        end else begin
          if LastKey=72 then begin
            XferFlag := byte(XferFlag=0);
            if XferFlag8<>0 then begin
              WriteAt(11, 5, YesNo(XferFlag));
            end else begin
              WriteAt(22, 21, YesNo(XferFlag));
            end;
          end else begin
            if (LastKey=83) and (XferFlag16=1) then begin
              ZmodFlag := 1;
              PortResult := 9950;
            end else begin
              if (LastKey=80) and (XferFlag2=0) and (XferFlag16=1) then begin
                ShowConfigDownload(XferFlag20);
                XferWinFindFile(XferAddrCount);
                if XferFlag8=0 then begin
                  WriteAt(13, 17, PadRight(copy(PField2(PLongAt0(XferAddrCount)^)^.v, 1, 45), 45));
                end;
              end else begin
                if (LastKey=73) and (XferFlag8=0) then begin
                  ZmodFlag5 := byte(ZmodFlag5=0);
                  SetuFlag51 := ZmodFlag5;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Write the text in the active window. }
procedure XferWinAssignFileDownload(Arg: longint; Arg2: byte);
var
  Buf205: array[1..128] of byte;
  Temp9: file absolute Buf205;
  Buf206: array[1..80] of byte;
  Temp10: TStr79 absolute Buf206;
  Val17: byte;
  Val18: byte absolute Val17;
  Buf207: array[1..129] of byte;
  Val19: byte absolute Buf207;
  Temp11: TStr128 absolute Buf207;
  Val20: byte;
  Val21: byte absolute Val20;
  Val22: byte;
  Val23: byte absolute Val22;
begin
  Temp10 := GetPathname(pointer(Arg));
  Val18 := GetProtocol(pointer(Arg));
  Val19 := 0;
  case Arg2 of
    0: begin
    end;
    1: begin
      dec(XferTotal, XferTotal3);
      if (KeysPosn<>(-1)) and (FidoFlag26<>0) then begin
        inc(PLongAt237(DialTotalBuffer[KeysPosn])^.v, XferTotal2 div 1024);
      end;
      Temp11 := 'Download : '+Temp10+', Size: '+LongStr(XferTotal2)+', '+LongStr(trunc(XferRate))+' CPS, '+
LongStr(trunc(XferRate2))+'%';
      if XferFlag2<>0 then begin
        FidoFlag5 := 1;
      end;
    end;
    2: begin
      Temp11 := 'Download : Aborted '+Temp10;
      if (not (GetProtocol(pointer(Arg)))) in [6, 10] then begin
        Temp11 := Temp11+' (deleted)';
        assign(Temp9, Temp10);
        erase(Temp9);
        if ioresult<>0 then begin
        end;
      end;
    end;
    3: begin
      Temp11 := 'Download : Skipped '+Temp10;
    end;
    4: begin
    end;
    5: begin
      if (KeysPosn<>(-1)) and (FidoFlag26<>0) then begin
        inc(PLongAt233(DialTotalBuffer[KeysPosn])^.v, XferTotal2 div 1024);
      end;
      Val23 := 0;
      for Val21 := 1 to 3 do begin
        if NamePart(Temp10)=XferBuf6Buffer[Val21] then begin
          Val23 := Val21;
        end;
      end;
      if Val23<>0 then begin
        Temp11 := 'Will Delete reply package: '+XferBuf6Buffer[Val23];
        RunTermEng3(Temp11);
        WriteAt(13, 16, PadRight(Temp11, 46));
        WaitTicks(50);
        assign(ImpoArea5, Temp10);
        erase(ImpoArea5);
        FidoNum3 := ioresult;
      end;
      Temp11 := 'Upload   : '+Temp10+', Size: '+LongStr(XferTotal2)+', '+LongStr(trunc(XferRate))+' CPS, '+
LongStr(trunc(XferRate2))+'%';
      if XferFlag3<>0 then begin
        dec(XferNum);
        inc(XferTotal5, XferTotal2);
      end;
    end;
    6: begin
      Temp11 := 'Upload   : Aborted '+Temp10;
    end;
    7: begin
      Temp11 := 'Upload   : Skipped '+Temp10;
    end;
  end;
  if Val19=0 then begin
    exit;
  end;
  if XferFlag8=0 then begin
    if Val19>45 then begin
      WriteAt(13, 16, copy(Temp11, 1, 45)+#16);
    end else begin
      WriteAt(13, 16, PadRight(Temp11, 46));
    end;
  end;
  RunTermEng3(Temp11);
end;
{ Fold the text to upper case. }
function UpperXferWinMail(Arg: TStr79): byte;
var
  Val24: byte;
  Val25: byte absolute Val24;
  Val26: byte;
  Val27: byte absolute Val26;
begin
  UpperXferWinMail := 0;
  if (TOctetView15(Arg).v)<>0 then begin
    Arg := UpperString(StrCaseCopyText3(Arg));
    for Val25 := 1 to 16 do begin
      if Slot151[Val25].v<>0 then begin
        if SetuBuf7Buffer[Val25]='*MAIL' then begin
          for Val27 := 1 to 7 do begin
            if (pos('.'+WeekdayCodesBuffer[Val27], Arg)<>0) and ((TOctetView14(Arg).v[TOctetView15(Arg).v]) in [48..57]) then
  begin
              UpperXferWinMail := Val25;
              exit;
            end;
          end;
        end else begin
          if SetuBuf7Buffer[Val25]='*ARCHIVE' then begin
            for Val27 := 1 to 11 do begin
              if (pos('.'+ArchiveTypesBuffer[Val27], Arg)<>0) or
      (((pos('.'+copy(ArchiveTypesBuffer[Val27], 1, 2), Arg))<>0) and (
  (
TOctetView14(Arg).v[TOctetView15(Arg).v]) in [48..57])) then begin
                UpperXferWinMail := Val25;
                exit;
              end;
            end;
          end else begin
            if RunStrUtil2(Arg, SetuBuf7Buffer[Val25])<>0 then begin
              UpperXferWinMail := Val25;
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the file operation. }
function XferWinAssignFile2(Arg: pointer): byte;
var
  Buf208: array[1..81] of byte;
  Val28: byte absolute Buf208;
  Temp12: TStr79 absolute Buf208;
  Buf209: array[1..128] of byte;
  Val29: byte absolute Buf209;
  Temp13: file absolute Buf209;
  Buf210: array[1..4] of byte;
  Total10: longint absolute Buf210;
begin
  XferWinAssignFile2 := 0;
  XferWinFindFile(longint(Arg));
  DrawXferWin2(Arg);
  Temp12 := GetPathname(Arg);
  XferWinFindFilePath(Arg);
  if (Val28<>0) and (SupportsBatch(Arg)<>0) and ((GetFileSize(Arg) + 16384)>XferTotal) then begin
    PortResult := 9951;
  end else begin
    assign(Temp13, Temp12);
    reset(Temp13, 1);
    FidoNum3 := ioresult;
    if FidoNum3=2 then begin
      XferWinAssignFile2 := 1;
    end else begin
      if FidoNum3=0 then begin
        {$I+}close(Temp13); {$I-}
        if (ProtFlag23<>0) and (GetFileSize(Arg)>FileLength(Temp12)) then begin
          if ProtFlag26<>0 then begin
            assign(Temp13, Temp12);
            reset(Temp13, 128);
            getftime(Val29, Total10);
            close(Temp13);
            FidoNum3 := ioresult;
            Total10 := ApAbsPclUnpackDate(Total10);
            if (PField5(PLongAt0(longint(Arg))^)^.v)=Total10 then begin
              XferWinAssignFile2 := 1;
              exit;
            end;
          end else begin
            XferWinAssignFile2 := 1;
            exit;
          end;
        end;
        if ProtFlag27<>0 then begin
          XferWinAssignFile2 := 1;
        end else begin
          if (ProtFlag25<>0) and (ApAbsPclAssignFile2(Temp12)<>0) then begin
            SetApAbsPcl5(Arg, StrCaseCopyText3(Temp12));
            XferWinAssignFile2 := 1;
          end;
        end;
      end;
    end;
  end;
end;
{ Run xfer win. }
procedure RunXferWin2(Arg: longint; var Arg2);
begin
  if (ProtocolInProgress(pointer(Arg)))<>0 then begin
    exit;
  end;
  if (word(Arg2) mod 10000)<>0 then begin
  end;
end;
{ Run xfer win. }
procedure RunXferWin4(Arg: longint; Arg2: byte; Arg3: byte; Arg4: byte; Arg5: TStr79);
{$F-}
  { Locate the text in the string. }
  procedure XferWinFindText(var Temp14);
  begin
    XferFlag10 := byte(Arg3<>8);
    XferFlag16 := Arg2;
    SetActualBPS(pointer(Temp14), DialTotal5);
    SetLogFileProc(pointer(Temp14), @XferWinAssignFileDownload);
    SetShowStatusProc(pointer(Temp14), @RunXferWin);
    SetApAbsPcl5(pointer(Temp14), '');
    SetNextFileFunc(pointer(Temp14), @ApAbsPclSetStatus4);
    SetFileList(XferAddr, ConfFlagCount);
    if Arg3<>8 then begin
      SetBackgroundProc(pointer(Temp14), @DrawXferWin3);
    end;
    if (not Arg3) in [6, 8, 10] then begin
      SetOverwriteOption(pointer(Temp14), 1);
    end;
    case XferFlag16 of
      1: begin
        case Arg4 of
          2: begin
            SetDestinationDirectory(pointer(Temp14), Arg5);
          end;
          1: begin
            SetDestinationDirectory(pointer(Temp14), UserArea15);
          end;
          0: begin
            XferWinFindFile(longint(Temp14));
            if (Arg3=8) or ((SupportsBatch(pointer(Temp14)))=0) then begin
              if (XferArea2Value>12) or (pos(':', XferArea2)<>0) or (pos('\', XferArea2)<>0) then begin
                SetDestinationDirectory(pointer(Temp14), StrCaseCopyText5(XferArea2));
                SetApAbsPcl5(pointer(Temp14), StrCaseCopyText3(XferArea2));
              end else begin
                SetApAbsPcl5(pointer(Temp14), XferArea2);
              end;
            end;
          end;
        end;
      end;
      0: begin
        if (Arg3=8) or ((SupportsBatch(pointer(Temp14)))=0) then begin
          POctetAt249(PLongAt0(longint(Temp14))^)^.v := 1;
          PWordAt254(PLongAt0(longint(Temp14))^)^.v := 0;
          if (ApAbsPclSetStatus4(pointer(Temp14), XferArea2))<>0 then begin
            SetFileMask(pointer(Temp14), XferArea2);
          end;
        end;
      end;
    end;
    XferWinFindFilePath(pointer(Temp14));
  end;
{$F+}
{$F-}
  { Transfering files settings and help. }
  procedure XferWinReadKeyProtocol;
  var
    Buf211: array[1..8] of byte;
    Val30: byte absolute Buf211;
    Temp15: TByteArray8 absolute Buf211;
    Val31: byte;
    Val32: byte absolute Val31;
    Val33: byte;
    Val34: byte absolute Val33;
    Val35: byte;
    Val36: byte absolute Val35;
  begin
    case Arg3 of
      6, 10: begin
        InitZmodem(XferAddrValue, Arg);
        if PortResult=0 then begin
          XferWinFindText(XferAddrValue);
          if Arg3=6 then begin
            SetApZmodem2(XferAddr, 0);
            XferArea := 'Zmodem';
          end else begin
            SetApZmodem2(XferAddr, 1);
            XferArea := 'ZedZap';
          end;
          SetHandshakeWait(XferAddr, word(Secs2Tics(10)), 5);
          if ProtFlag27<>0 then begin
            SetFileMgmtOptions(XferAddr, 1, 0, 4);
          end else begin
            if ProtFlag26<>0 then begin
              SetFileMgmtOptions(XferAddr, 1, 0, 1);
            end else begin
              SetFileMgmtOptions(XferAddr, 1, 0, 7);
            end;
          end;
          SetAcceptFileFunc(XferAddr, @XferWinAssignFile2);
          SetApZmodem5(XferAddr, ProtFlag23);
          if (Arg4<>1) or (XferFlag16=1) then begin
            case XferFlag16 of
              0: begin
                ApZmodemCheckStatus4(XferAddr);
              end;
              1: begin
                ApZmodemCheckStatus3(XferAddr);
              end;
            end;
            FreeApZmodem2(XferAddrValue);
          end;
        end;
      end;
      8: begin
        XferNum3 := 2048;
        InitAscii(XferAddrValue, Arg);
        if PortResult=0 then begin
          XferWinFindText(XferAddrValue);
          case XferFlag16 of
            0: begin
              SetDelays(XferAddr, 0, 100);
              ApAsciiCheckStatus(XferAddr);
            end;
            1: begin
              ApAsciiCheckStatus2(XferAddr);
            end;
          end;
          FreeApAscii2(XferAddrValue);
        end;
      end;
      0, 2, 3: begin
        RunApXmodem(XferAddrValue, Arg, byte(Arg3=2), byte(Arg3=3));
        if PortResult=0 then begin
          XferWinFindText(XferAddrValue);
          SetApXmodem5(XferAddr, 182);
          SetHandshakeWait(XferAddr, word(Secs2Tics(10)), 5);
          case XferFlag16 of
            0: begin
              ApXmodemCheckStatus(XferAddr);
            end;
            1: begin
              ApXmodemCheckStatus2(XferAddr);
            end;
          end;
          FreeApXmodem3(XferAddrValue);
        end;
      end;
      4, 5: begin
        RunApYmodem(XferAddrValue, Arg, 1, byte(Arg3=5));
        if PortResult=0 then begin
          XferWinFindText(XferAddrValue);
          SetApXmodem5(XferAddr, 182);
          SetHandshakeWait(XferAddr, word(Secs2Tics(10)), 5);
          case XferFlag16 of
            0: begin
              ApYmodemCheckStatus(XferAddr);
            end;
            1: begin
              ApYmodemCheckStatus2(XferAddr);
            end;
          end;
          FreeApYmodem2(XferAddrValue);
        end;
      end;
      7: begin
        InitKermit(XferAddrValue, Arg);
        if PortResult=0 then begin
          XferWinFindText(XferAddrValue);
          SetApKermit17(XferAddr, 1024);
          case XferFlag16 of
            0: begin
              ApKermitCheckStatus4(XferAddr);
            end;
            1: begin
              ApKermitCheckStatus3(XferAddr);
            end;
          end;
          FreeApKermit3(XferAddrValue);
        end;
      end;
      9: begin
        RunProtoMsg6(XferAddrValue, Arg);
        if PortStatus=0 then begin
          XferWinFindText(XferAddrValue);
          SetOverwriteOption(XferAddr, 1);
          NewTimerSecs(Val30, 10);
          Val32 := 0;
          SetProtoMsg6(XferAddr);
          ShowTermUtil('Waiting for CompuServe');
          LastKey := 0;
          repeat
            if KeyReady<>0 then begin
              LastKey := ReadKeyCode;
            end else begin
              if UIAddr3View(Arg)<>0 then begin
                InfoAddrView(Arg, @Val34);
                if Val34=16 then begin
                  ProtoMsgStartTimer3(XferAddr, Val32, Val36);
                end;
              end;
            end;
          until (Val32<>0) or (TimerExpired(Temp15)<>0) or (LastKey=27);
          if Val32<>0 then begin
            if Val36<>0 then begin
              XferFlag16 := 0;
            end else begin
              XferFlag16 := 1;
            end;
            case XferFlag16 of
              0: begin
                ProtoMsgCheckStatus3(XferAddr);
              end;
              1: begin
                ProtoMsgCheckStatus4(XferAddr);
              end;
            end;
          end;
          FreeProtoMsg(XferAddrValue);
          CloseWindow;
        end;
      end;
    end;
  end;
{$F+}
begin
  XferFlag21 := Slot27;
  Slot27 := 194;
  SetHelpTopic('PROTOCOL.HLP', '^hTransfering files^n');                { Select help for this screen. }
  SetTermEng(0);
  ZmodFlag5 := SetuFlag51;
  XferFlag13 := GetTermEng5(ConfFlag36);
  XferFlag14 := ConfFlag34;
  XferFlag15 := ConfFlag35;
  if ((XferFlag13<>0) or (XferFlag14<>8) or (XferFlag15<>1)) and (Arg3<>7) then begin
    ChangeParity(EngTotalPtr, 0);
    ChangeDataBits(EngTotalPtr, 8);
    ChangeStopBits(EngTotalPtr, 1);
  end;
  XferFlag18 := GetApCom3(EngTotal);
  XferFlag2 := 0;
  if Arg4=1 then begin
    XferFlag2 := 1;
  end;
  if (XferFlag2=0) and (Arg3=10) and (EngFlag40=1) then begin
    ChangeBufferSizes(EngTotalPtr, 0, 16484);
  end;
  FidoFlag5 := 0;
  XferFlag17 := 0;
  TermEngClearBuffer;
  SetApCom6(pointer(Arg), @DrawXferWin5);
  SetApCom3(pointer(Arg), @RunXferWin2);
  XferFlag9 := 1;
  XferFlag10 := 0;
  XferFlag11 := 1;
  NewTimer(XferFlag12, 1);                                              { Start the timeout. }
  XferNum3 := 0;
  if Slot149[XferFlag22].v<>0 then begin
    XferNum3 := 4;
  end;
  if Arg3=10 then begin
    inc(XferNum3, 32768);
  end;
  XferFlag6 := ProtFlag22;
  XferFlag5 := ProtFlag24;
  RunTermEng3('Protocol : '+BlockProtocolsBuffer[Arg3]+' started');
  XferWinReadKeyProtocol;
  ZmodFlag5 := 0;
  if XferFlag2=0 then begin
    if LastKey<>27 then begin
      ShowTermUtilTransfer(2);
    end else begin
      ShowTermUtilTransfer(3);
    end;
    if (Arg3=10) and (EngFlag40=1) then begin
      ChangeBufferSizes(EngTotalPtr, 0, FidoNum7 + 100);
    end;
    FaxCAddr2View(EngTotal, 1, 1);
    DrawXferWin(ProtFlag30);
    if XferFlag16=1 then begin
      ReportExtProtoError;
    end else begin
      ReportExtProtoError2;
    end;
    SetTermEng(1);
    StartClock(6);                                                      { Mark the start of the interval. }
    ChangeParity(EngTotalPtr, XferFlag13);
    ChangeDataBits(EngTotalPtr, XferFlag14);
    ChangeStopBits(EngTotalPtr, XferFlag15);
  end;
  Slot27 := XferFlag21;
end;
end.
