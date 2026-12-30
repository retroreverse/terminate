{ Transfer window. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit XferWin;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
function UpperXferWinMail(Arg: TStr79): byte;
procedure DrawXferWin(Arg: byte);
procedure RunXferWin3(Arg2: integer; Arg3: integer; Arg4: byte; Arg5: byte; Arg6: byte; Arg: TStr79);
procedure DrawXferWinFile(Arg6: byte; Arg7: byte; Arg: byte);
procedure RunXferWin(Arg6: pointer; Arg7: byte; Arg: byte);
function DrawXferWin5: boolean;
procedure DrawXferWin3(Arg7: integer; Arg: integer);
procedure XferWinAssignFileDownload(Arg6: integer; Arg7: integer; Arg: byte);
function XferWinAssignFile(Arg: pointer): boolean;
procedure RunXferWin2(Arg5: integer; Arg6: integer; var Arg);
implementation
uses ApUart, Config, TermHelp, Dialogs, TermUI, TermUtil, ExtProto, ApAscii, ApKermit, ApZmodem, ApYmodem, ApXmodem,
  ApAbsPcl, ApCom, ApTimer, FileUtil, ApMisc, StrCase, WinPick, KeyInput, TaskEnv, Windows, MenuFmt, StrUtil, OpCrt;
type
  NlbbQ=procedure(Arg8: longint; Arg9: byte; Arg10: byte);
  TBlock10=record case byte of 0: (f: byte); 1: (x: array[1..10] of byte) end;
  TBlock11=record case byte of 0: (f: byte); 1: (x: array[1..11] of byte) end;
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock3=record case byte of 0: (f: byte); 1: (x: array[1..3] of byte) end;
  TBlock47=record case byte of 0: (f: byte); 1: (x: array[1..47] of byte) end;
  TBlock4=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock56=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock60=record case byte of 0: (f: byte); 1: (x: array[1..60] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Addr: pointer);
    1: (Temp: TStr79);
    2: (Buf2: array[0..78] of byte);
    3: (Val: byte);
    4: (Filler: array[1..9] of byte; Total: longint);
    5: (Filler2: array[1..233] of byte; Total2: longint);
    6: (Filler3: array[1..237] of byte; Total3: longint);
    7: (Filler4: array[1..249] of byte; Val2: byte);
    8: (Filler5: array[1..254] of byte; Idx: integer);
    9: (Filler6: array[1..258] of byte; Val3: byte);
    10: (Filler7: array[1..258] of byte; Temp2: string);
    11: (Filler8: array[1..259] of byte; Val4: byte);
    12: (Filler9: array[1..260] of byte; Val5: byte) end;
  TVariantFieldRec=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec2=record case word of 0: (Filler10: array[1..33] of byte; ItemIndex: integer) end;
  TVariantFieldRec3=record case word of 0: (Val6: byte);
    1: (Temp3: string);
    2: (Buf3: array[1..257] of byte);
    3: (Filler11: array[1..1] of byte; Val7: byte) end;
  TVariantFieldRec4=record case word of 0: (Val8: byte);
    1: (Temp4: TStr51);
    2: (Temp5: TStr50);
    3: (Buf4: array[1..52] of byte);
    4: (Filler12: array[1..1] of byte; Temp6: TByteArray45) end;
  YL=^longint;
  YP=^pointer;
  PString=^string;
  PDataView=^TDataView;
  PVariant=^TVariantFieldRec;
  PVariant2=^TVariantFieldRec2;
var
  UtilLong11View: NlbbQ absolute UtilLong11;
  DirectionNamesBuffer: array[0..6551] of TBlock10 absolute DirectionNames;
  BlockProtocolsBuffer: array[0..5955] of TBlock11 absolute BlockProtocols;
  XferBuf10Buffer: array[0..5039] of TBlock13 absolute XferBuf10;
  WeekdayCodesBuffer: array[0..21839] of TBlock3 absolute WeekdayCodes;
  ConfBuf8Buffer: array[0..1393] of TBlock47 absolute ConfBuf8;
  ConfBuf8Buffer2: array[0..1393] of TStr46 absolute ConfBuf8;
  ArchiveTypesBuffer: array[0..16379] of TBlock4 absolute ArchiveTypes;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  StarFlag15Buffer: array[0..1169] of TBlock56 absolute StarFlag15;
  InfoFlag18Buffer: array[0..1169] of TBlock56 absolute InfoFlag18;
  XferBuf9Buffer: array[0..1169] of TBlock56 absolute XferBuf9;
  XferFlag13Buffer: array[0..1169] of TBlock56 absolute XferFlag13;
  XferNum6Buffer: array[0..1169] of TBlock56 absolute XferNum6;
  SetuBuf15Buffer: array[0..1091] of TBlock60 absolute SetuBuf15;
  SetuBuf16Buffer2: array[0..1091] of TBlock60 absolute SetuBuf16;
  XferNumValue: byte absolute XferNum;
  FidoFlag3Value: byte absolute FidoFlag3;
  FidoFlag4Value: byte absolute FidoFlag4;
  XferNum2Value: byte absolute XferNum2;
  XferFlag2Value: byte absolute XferFlag2;
  XferFlag3Value: byte absolute XferFlag3;
  FidoFlag5Value: byte absolute FidoFlag5;
  XferFlag4Value: byte absolute XferFlag4;
  XferFlag5Value: byte absolute XferFlag5;
  ConfFlag3Value: byte absolute ConfFlag3;
  ConfFlag4Value: byte absolute ConfFlag4;
  Val9: byte absolute FileMode;
  HostBuf3Value: byte absolute HostBuf3;
  FidoLong3Value: byte absolute FidoLong3;
  FidoBuf4Value: byte absolute FidoBuf4;
  XferFlag8Value: byte absolute XferFlag8;
  XferFlag9Value: byte absolute XferFlag9;
  XferFlag10Value: byte absolute XferFlag10;
  XferBuf6Value: byte absolute XferBuf6;
  XferFlag11Value: byte absolute XferFlag11;
  XferFlag12Value: byte absolute XferFlag12;
  ScreenColsValue: byte absolute ScreenCols;
  ScreenRowsValue: byte absolute ScreenRows;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  InfoFlag33Value: byte absolute InfoFlag33;
  InfoFlag65Value: byte absolute InfoFlag65;
  ConfFlag43Value: byte absolute ConfFlag43;
  InfoFlag74Value: byte absolute InfoFlag74;
  InfoFlag75Value: byte absolute InfoFlag75;
  ProtFlag17Value: byte absolute ProtFlag17;
  InfoFlag76Value: byte absolute InfoFlag76;
  ProtFlag18Value: byte absolute ProtFlag18;
  ProtFlag19Value: byte absolute ProtFlag19;
  InfoFlag78Value: byte absolute InfoFlag78;
  ProtFlag20Value: byte absolute ProtFlag20;
  InfoFlag103Value: byte absolute InfoFlag103;
  StarBuf6Value: byte absolute StarBuf6;
  StarFlag16Value: byte absolute StarFlag16;
  StarFlag17Value: byte absolute StarFlag17;
  FileFlag15Value: byte absolute FileFlag15;
  DialFlag39Value: byte absolute DialFlag39;
  StarFlag21Value: byte absolute StarFlag21;
  XferFlag14Value: byte absolute XferFlag14;
  MainFlag16Value: byte absolute MainFlag16;
  ConfFlag53Value: byte absolute ConfFlag53;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag5Ch: char absolute ConfFlag5;
  ConfFlag6Ch: char absolute ConfFlag6;
  XferFlag6Ch: char absolute XferFlag6;
  XferFlag7Ch: char absolute XferFlag7;
  AllCharsView: TSB absolute AllChars;
  ModemCharsView: TSB absolute ModemChars;
  ConfBuf10View: file absolute ConfBuf10;
  XferFlag11View: shortint absolute XferFlag11;
  XferNum3Index: integer absolute XferNum3;
  XferNum4Index: integer absolute XferNum4;
  XferLong6Index: integer absolute XferLong6;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  DigiNum3Index: integer absolute DigiNum3;
  UINum17Index: integer absolute UINum17;
  EmsiFlagIndex: integer absolute EmsiFlag;
  FidoNum7Index: integer absolute FidoNum7;
  FidoNum12Index: integer absolute FidoNum12;
  DosStatus: integer absolute DosError;                           { DOS result code }
  XferLongCount: longint absolute XferLong;
  XferLong2Count: longint absolute XferLong2;
  XferLong3Count: longint absolute XferLong3;
  XferLong4Count: longint absolute XferLong4;
  XferLong5Count: longint absolute XferLong5;
  XferFlagCount: longint absolute XferFlag;
  SwapBytesCount: longint absolute SwapBytes;
  HostLongCount: longint absolute HostLong;
  StarLong8Count: longint absolute StarLong8;
  HelpLong2Count: longint absolute HelpLong2;
  ConfLong3Count: longint absolute ConfLong3;
  XferNumFlag: boolean absolute XferNum;
  XferFlag5Flag: boolean absolute XferFlag5;
  XferFlag9Flag: boolean absolute XferFlag9;
  XferNum5Flag: boolean absolute XferNum5;
  SwapBytesPtr: pointer absolute SwapBytes;
  FidoLong3Ptr: pointer absolute FidoLong3;
  XferBuf7Rate: real absolute XferBuf7;
  XferBuf8Rate: real absolute XferBuf8;
  OtherProtocolsView: TStr10 absolute OtherProtocols;
  HostBuf3Text: string absolute HostBuf3;
  UserBuf32Text: string absolute UserBuf32;
  UserBuf36Text: string absolute UserBuf36;
  StarBuf6Text: string absolute StarBuf6;
  FileFlag15Text: string absolute FileFlag15;
  ProgBuf2Text: string absolute ProgBuf2;
  XferNum3Word: word absolute XferNum3;
  LastKeyWord: word absolute LastKey;
  DigiNum3Word: word absolute DigiNum3;
  EmsiFlagWord: word absolute EmsiFlag;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
  XferBuf6View: TByteArray8 absolute XferBuf6;
{$F+}
procedure XferWinFindFilePath(Arg: pointer); forward;
procedure DrawXferWin2(Arg: pointer); forward;
{$F-}procedure DrawXferWin4(Arg4: byte; Arg5: byte; Arg6: byte; Arg11: real); forward; {$F+}
{ Mark the start of the interval. }
procedure DrawXferWin(Arg: byte);
begin
  if (GetApCom3(DialNum3Index, SwapBytesIndex) and (XferNumValue<>0)) then
  begin
    ShowTermUtil('Press Escape to abort hangup     ');
    StartClock(6);
    while ((KeyReady=0) and (Arg>ElapsedSecs(6))) do
      WriteAt(33, 2, NumberField((Arg - ElapsedSecs(6)), 2));
    CloseWindow;
    if (KeyReady<>0) then
    begin
      LastKeyIndex := ReadKeyCode;
      if (LastKeyIndex<>27) then
        ReportDialogsCarrier2(0);
    end
    else
      ReportDialogsCarrier2(0);
    LastKeyIndex := 27;
  end;
end;
{ Start the directory search. }
procedure XferWinFindFilePath(Arg: pointer);
var Val10: byte;
begin
  repeat
    if ((PDataView(YP(Arg)^)^.Val3>1) and (PDataView(YP(Arg)^)^.Val5=58)) then
      XferLongCount := DriveFree((PDataView(YP(Arg)^)^.Val4 - 64))
    else
      XferLongCount := DriveFree(0);
    findfirst(AddBackslash(PDataView(YP(Arg)^)^.Temp2)+'*.*', 32, SearchRec(ConfBuf11View));
    if (DosStatus=3) then
      XferLongCount := 0;
    if (XferLongCount<=1) then
    begin
      ShowTermUtilTransfer(3);
      TimeTermUtil('Path not available for download', 40, 1);
      Val10 := XferNumValue;
      XferNumValue := 1;
      DrawXferWin(30);
      XferNumValue := Val10;
      if GetApCom3(DialNum3Index, SwapBytesIndex) then
      begin
        repeat
          LastKeyIndex := ShowTermUtil2(ConfBuf8Buffer[DialFlag39Value].f, 'New download path', 45, (
  AllCharsView-ModemCharsView));
          ConfBuf8Buffer2[DialFlag39Value] := AddBackslash(TrimChars(PString(@ConfBuf8Buffer[DialFlag39Value].f)^, [32]));
        until (TermUIFindFileDirectory(PString(@ConfBuf8Buffer[DialFlag39Value].f)^) or (LastKeyIndex=27));
      end;
      SetDestinationDirectory(Arg, PString(@ConfBuf8Buffer[DialFlag39Value].f)^);
    end;
  until ((XferLongCount>=1) or (LastKeyIndex=27));
end;
{ Write the text in the active window. }
procedure DrawXferWin2(Arg: pointer);
begin
  if (PDataView(YP(Arg)^)^.Val3=0) then
    WriteAt(13, 17, PadRight(copy(ProgBuf2Text, 1, 45), 45))
  else
    WriteAt(13, 17, PadRight(copy(PDataView(YP(Arg)^)^.Temp2, 1, 45), 45));
end;
{ Check for timeout. }
procedure DrawXferWin3(Arg7: integer; Arg: integer);
var Val10: byte;
  Temp7: TDataView absolute Arg;
begin
  if (InfoFlag65Value<>0) then
  begin
    RunTaskEnv2;
    RunTaskEnv2;
    RunTaskEnv2;
    RunTaskEnv2;
  end;
  if (XferFlag5Value<>0) then
  begin
    if ((not TimerExpired(XferBuf6View)) or (GetApAbsPcl(Temp7.Addr)=0)) then exit;
    NewTimer(XferBuf6Value, 1);
    MainFlag18Value := ConfFlag36Value;
    if (XferFlag8Value<>0) then
    begin
      if ((XferFlag10Value mod 2)=1) then
        WriteAt(((word(XferFlag10Value) div 2) + 18), 12, 'Û')
      else
        WriteAt(((word(XferFlag10Value) div 2) + 18), 12, XferFlag6Ch);
      inc(XferFlag10Value);
      if (XferFlag10Value>79) then
      begin
        XferFlag10Value := 1;
        XferFlag8Value := 0;
      end;
    end
    else
    begin
      if ((XferFlag10Value mod 2)=1) then
        WriteAt(((word(XferFlag10Value) div 2) + 18), 12, ' ')
      else
        WriteAt(((word(XferFlag10Value) div 2) + 18), 12, XferFlag7Ch);
      inc(XferFlag10Value);
      if (XferFlag10Value>78) then
      begin
        WriteAt(((word(XferFlag10Value) div 2) + 18), 12, ' ');
        XferFlag10Value := 1;
        XferFlag8Value := 1;
      end;
    end;
    if ((ElapsedSecs(1) mod 5)=0) then
      Val10 := RunTermUtil5(StarFlag16Value, StarFlag17Value);
  end;
end;
{$F-}
{ Write the text in the active window. }
procedure DrawXferWin4(Arg4: byte; Arg5: byte; Arg6: byte; Arg11: real);
var Temp8: real;
  Val11: byte;
  Temp9: TVariantFieldRec3;
begin
  Temp8 := (100.0/Arg6);
  Val11 := trunc(((Arg11*100.0)/Temp8));
  if (Val11>Arg6) then
    Val11 := Arg6;
  fillchar(Temp9.Val7, Val11, 219);
  Temp9.Val6 := Val11;
  if (Val11<>0) then
    WriteAt(Arg5, Arg4, Temp9.Temp3);
end;
{$F+}
{ Write the text in the active window. }
procedure DrawXferWinFile(Arg6: byte; Arg7: byte; Arg: byte);
var Temp10: TVariantFieldRec4;
begin
  if (DigiNum3Index<>XferNum4Index) then
  begin
    fillchar(Temp10.Temp6, 45, 32);
    Temp10.Val8 := 45;
    WriteAt(Arg7, Arg6, Temp10.Temp4);
    case DigiNum3Index of
      5000:
        Temp10.Temp5 := 'Sending unpacked netmail';
      5001:
        Temp10.Temp5 := 'Nothing to send';
      5002:
        Temp10.Temp5 := 'Making file request';
      5003:
        Temp10.Temp5 := 'Sending files';
      5004:
        Temp10.Temp5 := copy('File not found '+FileFlag15Text, 1, 45);
      5005:
        Temp10.Temp5 := copy('Skipping nul file '+FileFlag15Text, 1, 45);
      5006:
        Temp10.Temp5 := copy('Truncating '+FileFlag15Text, 1, 45);
      5007:
        Temp10.Temp5 := copy('Deleting '+FileFlag15Text, 1, 45);
      6000:
        Temp10.Temp5 := 'Auto RTS low while writing activated';
      9950:
        Temp10.Temp5 := 'Skipping file';
      9951:
        Temp10.Temp5 := 'Out of diskspace, skipping file';
    else
      Temp10.Temp5 := RunApMisc((DigiNum3Word mod 10000));
    end;
    WriteAt(Arg7, Arg6, Temp10.Temp4);
  end;
end;
{ Save the screen for the dialogue. }
procedure RunXferWin(Arg6: pointer; Arg7: byte; Arg: byte);
var Idx2: integer;
  Temp11: real;
  Temp12: real;
  Idx3: integer;
  Num7: word absolute Idx3;
  Total4: longint;
  Total5: longint;
  Num8: word;
  Val12: byte;
  Temp13: TStr20;
  Temp14: string absolute Temp13;
  Idx4: integer;
  Num9: word absolute Idx4;
  Temp15: boolean;
  Val13: byte absolute Temp15;
  padL: array[1..2] of byte;
begin
  if ((Arg7<>0) and ((FidoFlag3Value=0) or (FidoFlag5Value<>0))) then
  begin
    OpenWindow((ScreenColsValue - 79), (ScreenRowsValue - 24), ScreenColsValue, (ScreenRowsValue - 1), ConfFlag33Value,
  ConfFlag35Value, 3, 0, ConfFlag34Value, '');
    RunWindows4;
    SetWindow((ScreenColsValue - 18), (ScreenRowsValue - 22), (ScreenColsValue - 2), (ScreenRowsValue - 2));
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(59, 1, 59, 22, 179);
    PutCellChar(59, 0, ConfFlag3Value);
    PutCellChar(59, 23, ConfFlag4Value);
    WriteAt(0, 7, 'Ã'+RepeatChar(196, 58)+'´');
    WriteAt(0, 11, 'Ã'+RepeatChar(196, 58)+'´');
    WriteAt(0, 19, 'Ã'+RepeatChar(196, 58)+'´');
    ProcessWindows(15, 1, 15, 10, 179);
    PutCellChar(15, 0, ConfFlag3Value);
    PutCellChar(15, 11, 193);
    PutCellChar(15, 7, 197);
    ProcessWindows(30, 1, 30, 10, 179);
    PutCellChar(30, 0, ConfFlag3Value);
    PutCellChar(30, 11, 193);
    PutCellChar(30, 7, 197);
    ProcessWindows(48, 1, 48, 10, 179);
    PutCellChar(48, 0, ConfFlag3Value);
    PutCellChar(48, 11, 193);
    PutCellChar(48, 7, 197);
    ProcessWindows(11, 12, 11, 18, 179);
    PutCellChar(11, 11, 194);
    PutCellChar(11, 19, 193);
    ProcessWindows(26, 20, 26, 22, 179);
    PutCellChar(26, 19, 194);
    PutCellChar(26, 23, ConfFlag4Value);
    WriteAt(61, 0, ConfFlag6Ch+' File transfer '+ConfFlag5Ch);
    ColourRect(62, 0, 76, 0, ConfFlag34Value);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Protocol');
    WriteAt(2, 2, 'Check/size');
    WriteAt(2, 3, 'File name');
    WriteAt(2, 4, 'File size');
    WriteAt(2, 5, 'Bytes '+PString(@DirectionNamesBuffer[XferFlag11View].f)^);
    WriteAt(2, 6, 'Bytes left');
    WriteAt(2, 8, 'Throughput');
    WriteAt(2, 9, 'Efficiency');
    WriteAt(2, 10, 'Diskspace');
    WriteAt(32, 1, 'Total errors');
    WriteAt(32, 2, 'Total blocks');
    WriteAt(32, 3, 'Blocks '+PString(@DirectionNamesBuffer[XferFlag11View].f)^);
    WriteAt(32, 4, 'Blocks left');
    WriteAt(32, 5, 'Total '+StrUtilCopyData(UserBuf32Text, 5));
    WriteAt(32, 6, 'Costs '+StrUtilCopyData(UserBuf32Text, 5));
    WriteAt(32, 8, 'Estimated time');
    WriteAt(32, 9, 'Elapsed time');
    WriteAt(32, 10, 'Remaining time');
    WriteAt(2, 12, 'Activity');
    WriteAt(2, 13, 'Progress');
    WriteAt(2, 14, 'Connect');
    WriteAt(2, 15, 'Status');
    WriteAt(2, 16, 'Log');
    WriteAt(2, 17, 'Path');
    if ((FidoFlag3Value=0) and (XferFlag11Value=1)) then
      PutCellAttr(2, 17, ConfFlag37Value);
    WriteAt(2, 18, 'Device');
    WriteAt(2, 20, 'Software flow');
    WriteAt(2, 21, 'Hangup after');
    PutCellAttr(2, 21, ConfFlag37Value);
    WriteAt(2, 22, 'Skip rest of file');
    WriteAt(28, 20, 'Hardware flowcontrol');
    WriteAt(28, 21, 'RTS low while writing');
    WriteAt(28, 22, 'Toggle Info      Baud');
    PutCellAttr(35, 22, ConfFlag37Value);
    if ((GetProtocol(Arg6) in [6, 9]) and (XferFlag11Value=1)) then
      PutCellAttr(2, 22, ConfFlag37Value);
    MainFlag18Value := ConfFlag36Value;
    WriteAt(26, 8, 'CPS');
    with PVariant(YP(YP(Arg6)^)^)^ do
    begin
      WriteAt(13, 18, PString(@StarFlag15Buffer[MainFlag16Value].f)^);
      if (StarBuf6Value>45) then
        WriteAt(13, 14, copy(StarBuf6Text, 1, 45)+#16)
      else
        WriteAt(13, 14, StarBuf6Text);
      WriteAt(51, 22, LongStr(ConfLong3Count));
      Temp15 := (GetApCom(YL(YP(Arg6)^)^)<>0);
      if (Val13<>0) then
        WriteAt(17, 20, 'Xon/Xoff')
      else
        WriteAt(22, 20, 'Off');
      Temp15 := (GetApCom2(YL(YP(Arg6)^)^)<>0);
      if (Val13<>0) then
      begin
        if (InfoFlag18Buffer[MainFlag16Value].f<>0) then
          WriteAt(51, 20, 'CTS/RTS')
        else
        begin
          if (XferBuf9Buffer[MainFlag16Value].f<>0) then
            WriteAt(51, 20, 'DSR/DTR');
        end;
      end
      else
        WriteAt(51, 20, 'Off');
    end;
    WriteAt(51, 21, YesNo(XferFlag13Buffer[MainFlag16Value].f));
    WriteAt(22, 21, YesNo(XferNumValue));
    if (XferFlag11Value=1) then
    begin
      DrawXferWin2(Arg6);
      WriteAt(16, 10, StrUtilCopyText3(XferLongCount, 13));
    end;
    XferNum2Value := 0;
    XferNum3Index := 0;
    XferLong4Count := 0;
    XferLong5Count := 0;
    if ((XferFlag11Value=0) and ((SupportsBatch(Arg6)<>0) and (FidoFlag5Value<>0))) then
    begin
      SetFileList(FidoLong3Ptr, HostLongCount);
      SetNextFileFunc(FidoLong3Ptr, @ApAbsPclSetStatus4);
      PDataView(YP(FidoLong3Ptr)^)^.Val2 := 1;
      PDataView(YP(FidoLong3Ptr)^)^.Idx := 0;
      while ApAbsPclSetStatus4(FidoLong3Ptr, FileFlag15Value) do
      begin
        findfirst(FileFlag15Text, 32, SearchRec(ConfBuf11View));        { Start the directory search. }
        if (DosStatus=0) then
        begin
          inc(XferNum3Index);
          inc(XferLong4Count, HelpLong2Count);
        end;
      end;
      if (XferNum3Word>1) then
      begin
        XferNum2Value := 1;
        WriteColourAt(59, 7, ConfFlag33Value, 'Å'+RepeatChar(196, 19)+'´');
        MainFlag18Value := ConfFlag35Value;
        WriteAt(61, 1, 'Bytes');
        WriteAt(61, 2, 'Time left');
        WriteAt(61, 3, 'Files left');
        WriteAt(61, 4, 'Bytes');
        WriteAt(61, 5, 'Complete');
        WriteAt(61, 6, UserBuf32Text);
        MainFlag18Value := ConfFlag36Value;
        WriteAt(66, 1, StrUtilCopyText3(XferLong4Count, 12));
        SetWindow((ScreenColsValue - 18), (ScreenRowsValue - 16), (ScreenColsValue - 2), (ScreenRowsValue - 2));
      end;
      PDataView(YP(FidoLong3Ptr)^)^.Val2 := 1;
      PDataView(YP(FidoLong3Ptr)^)^.Idx := 0;
    end;
    MainFlag18Value := ConfFlag36Value;
    WriteAt(17, 1, PString(@BlockProtocolsBuffer[GetProtocol(Arg6)].f)^);
  end;
  MainFlag18Value := ConfFlag36Value;
  with PVariant2(YP(Arg6)^)^ do
  begin
    Idx3 := GetBlockSize(Arg6);
    XferLong2Count := GetFileSize(Arg6);
    Total4 := GetBytesRemaining(Arg6);
    XferLong3Count := GetApAbsPcl(Arg6);
    Total5 := GetElapsedTics(Arg6);
    Num8 := GetBlockNum(Arg6);
    case GetCheckType(Arg6) of
      0:
        Temp13 := 'None';
      1:
        Temp13 := 'Chksum';
      2:
        Temp13 := 'Chksum2';
      3:
        Temp13 := 'Crc16';
      4:
        Temp13 := 'Crc32';
      5:
        Temp13 := 'CrcKer';
    end;
    WriteAt(17, 2, PadRight(copy(Temp14+'/'+LongStr(Num7), 1, 12), 12));
    WriteAt(17, 3, PadRight(UpperString(GetFilename(Arg6)), 12));
    WriteAt(17, 4, PadRight(FormatStrUtil(XferLong2Count), 12));
    WriteAt(17, 5, PadRight(FormatStrUtil(XferLong3Count), 12));
    WriteAt(17, 6, PadRight(FormatStrUtil(Total4), 12));
    if (XferFlag5Value<>0) then
    begin
      WriteAt(49, 1, StrUtilCopyData(FormatStrUtil(GetTotalErrors(Arg6)), 9));
      if ((XferLong2Count=0) or (Idx3=0)) then
        Idx4 := 0
      else
        Idx4 := ((XferLong2Count div Num7) + 1);
      WriteAt(49, 2, StrUtilCopyData(FormatStrUtil(Num9), 9));
      if (XferFlag11Value=1) then
        WriteAt(16, 10, StrUtilCopyText3((XferLongCount - XferLong3Count), 13));
      WriteAt(49, 3, StrUtilCopyData(FormatStrUtil(Num8), 9));
      if (Idx3<>0) then
      begin
        Idx2 := (((Num7 - 1) + Total4) div Num7);
        WriteAt(49, 4, StrUtilCopyData(FormatStrUtil(Idx2), 9));
      end;
      if (InfoFlag103Value<>0) then
      begin
        WriteAt(50, 5, StrUtilDeleteText4((GetTermUtil3(EstimateTransferSecs(Arg6, XferLong2Count)) + StarLong8Count)));
        WriteAt(50, 6, StrUtilDeleteText4((GetTermUtil3(Tics2Secs(Total5)) + StarLong8Count)));
      end;
    end;
    if ((XferFlag11Value=1) and (XferFlag12Value=0)) then
    begin
      Val12 := XferNum6Buffer[MainFlag16Value].f;
      if (Val12=0) then
        XferFlag12Value := 1;
      if ((Val12>0) and ((Val12<=GetTotalErrors(Arg6)) and (XferLong2Count>0))) then
      begin
        Temp15 := (GetApCom2(YL(YP(Arg6)^)^)<>0);
        if (Val13<>0) then
        begin
          if (InfoFlag18Buffer[MainFlag16Value].f<>0) then
            ItemIndex := (ItemIndex or 4);
          DigiNum3Index := 6000;
          XferFlag12Value := 1;
          WriteAt(51, 21, 'AutoOn');
        end;
      end;
    end;
    if (XferFlag5Value<>0) then
    begin
      if ((XferLong3Count=0) or (XferLong3Count<XferFlagCount)) then
        WriteAt(18, 13, RepeatChar(176, 40));
      XferFlagCount := XferLong3Count;
      if (XferLong2Count<>0) then
      begin
        Temp12 := Total4;
        Temp12 := (Temp12/XferLong2Count);
      end
      else
        Temp12 := 1.0;
      DrawXferWin4(13, 18, 40, (1.0-Temp12));
      if (XferLong2Count>0) then
        WriteAt(13, 13, NumberField(((XferLong3Count * 100) div XferLong2Count), 3)+'%');
    end;
    DrawXferWinFile(15, 13, 45);
    if ((XferLong2Count>0) and (Num7<XferLong2Count)) then
    begin
      if (Total5>0) then
      begin
        Temp12 := (XferLong3Count - GetInitialFilePos(Arg6));
        XferBuf7Rate := (Temp12/(Total5/18.2));
      end
      else
        XferBuf7Rate := (ConfLong3Count div 10);
      XferBuf7Rate := (((int(InfoFlag78Value)/100.0)+1.0)*XferBuf7Rate);
      WriteAt(19, 8, NumberField(trunc(XferBuf7Rate), 6));
      SetApAbsPcl3(Arg6, (trunc(XferBuf7Rate) * 10));
      if (XferFlag5Value<>0) then
      begin
        WriteAt(51, 8, TimeMenuFmt(EstimateTransferSecs(Arg6, XferLong2Count)));
        WriteAt(51, 9, TimeMenuFmt(Tics2Secs(Total5)));
        WriteAt(51, 10, TimeMenuFmt(EstimateTransferSecs(Arg6, Total4)));
      end;
    end;
    Temp11 := (ConfLong3Count div 10);
    if (Temp11>0.0) then
      XferBuf8Rate := ((XferBuf7Rate/Temp11)*100.0)
    else
      XferBuf8Rate := 0.0;
    WriteAt(21, 9, FormatReal(XferBuf8Rate, 7, 0)+'%');
  end;
  if (XferNum2Value<>0) then
  begin
    WriteAt(71, 2, TimeMenuFmt(EstimateTransferSecs(Arg6, ((XferLong4Count - XferLong5Count) - XferLong3Count)))+' ');
    if (XferNum3Word<=0) then
      XferNum3Index := 0;
    if (XferLong5Count<=0) then
      XferLong5Count := 0;
    WriteAt(73, 3, NumberField(XferNum3Word, 5));
    WriteAt(66, 4, StrUtilCopyText3(((XferLong4Count - XferLong5Count) - XferLong3Count), 12));
    if (XferLong4Count>0) then
      WriteAt(74, 5, NumberField((((XferLong5Count + XferLong3Count) * 100) div XferLong4Count), 3)+'%');
    WriteAt(70, 6, StrUtilDeleteText4((GetTermUtil3(EstimateTransferSecs(Arg6, XferLong4Count)) + StarLong8Count)));
  end;
  if ((Arg<>0) and ((FidoFlag3Value=0) or (FidoFlag5Value<>0))) then
    CloseWindow;
end;
{ Read a normal or extended key. }
function DrawXferWin5: boolean;
begin
  DrawXferWin5 := false;
  inc(EmsiFlagIndex);
  if ((EmsiFlagWord mod 100)=0) then
  begin
    if (GetApCom3(DialNum3Index, SwapBytesIndex)<>XferNum5Flag) then
      DrawXferWin5 := true;
  end
  else
  begin
    if (KeyReady<>0) then
    begin
      LastKeyWord := GetWinPick10(ReadKeyCode);
      if (LastKeyIndex=27) then
      begin
        DrawXferWin5 := true;
        UtilLong11View(SwapBytesCount, 1, 1);
      end
      else
      begin
        if (LastKeyIndex=315) then
          ShowContextHelp
        else
        begin
          if (LastKeyIndex=72) then
          begin
            XferNumFlag := (XferNumValue=0);
            WriteAt(22, 21, YesNo(XferNumValue));
          end
          else
          begin
            if ((LastKeyIndex=83) and (XferFlag11Value=1)) then
            begin
              XferFlag4Value := 1;
              DigiNum3Index := 9950;
            end
            else
            begin
              if ((LastKeyIndex=80) and ((FidoFlag3Value=0) and (XferFlag11Value=1))) then
              begin
                ShowConfigDownload(DialFlag39Value);
                SetDestinationDirectory(FidoLong3Ptr, PString(@ConfBuf8Buffer[DialFlag39Value].f)^);
                WriteAt(13, 17, PadRight(copy(PDataView(YP(FidoLong3Ptr)^)^.Temp2, 1, 45), 45));
              end
              else
              begin
                if (LastKeyIndex=73) then
                begin
                  XferFlag5Flag := (XferFlag5Value=0);
                  InfoFlag33Value := XferFlag5Value;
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
procedure XferWinAssignFileDownload(Arg6: integer; Arg7: integer; Arg: byte);
var Temp16: file;
  Temp17: TStr79;
  Temp18: string absolute Temp17;
  Val14: byte;
  Temp19: TStr128;
  Val15: byte absolute Temp19;
  Temp20: string absolute Temp19;
  Val16: byte;
  Val17: byte;
  Temp21: TDataView absolute Arg7;
begin
  Temp17 := GetPathname(Temp21.Addr);
  Val14 := GetProtocol(Temp21.Addr);
  Val15 := 0;
  case Arg of
    0:
    begin
    end;
    1:
    begin
      dec(XferLongCount, XferLong3Count);
      if ((word(FidoNum7Index)<>65535) and (StarFlag21Value<>0)) then
        inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Total3, (XferLong2Count div 1024));
      Temp19 := 'Download : '+Temp18+', Size: '+LongStr(XferLong2Count)+', '+LongStr(trunc(XferBuf7Rate))+' CPS, '+
  LongStr(trunc(
  XferBuf8Rate))+'%';
      if (FidoFlag3Value<>0) then
        FidoFlag4Value := 1;
    end;
    2:
    begin
      Temp19 := 'Download : Aborted '+Temp18;
      if ((not GetProtocol(Temp21.Addr)) in [6, 9]) then
      begin
        Temp19 := Temp20+' (deleted)';
        assign(Temp16, Temp18);
        erase(Temp16);
        if (ioresult<>0) then;
      end;
    end;
    3:
      Temp19 := 'Download : Skipped '+Temp18;
    4:
    begin
    end;
    5:
    begin
      if ((word(FidoNum7Index)<>65535) and (StarFlag21Value<>0)) then
        inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Total2, (XferLong2Count div 1024));
      Val17 := 0;
      for Val16 := 1 to 3 do
      begin
        if (NamePart(Temp18)=PString(@XferBuf10Buffer[Val16].f)^) then
          Val17 := Val16;
      end;
      if (Val17<>0) then
      begin
        Temp19 := 'Deleting reply package: '+PString(@XferBuf10Buffer[Val17].f)^;
        RunTermUtil2(Temp20);
        WriteAt(13, 16, PadRight(Temp20, 46));
        WaitTicks(50);
        assign(ConfBuf10View, Temp18);
        erase(ConfBuf10View);
        UINum17Index := ioresult;
      end;
      Temp19 := 'Upload   : '+Temp18+', Size: '+LongStr(XferLong2Count)+', '+LongStr(trunc(XferBuf7Rate))+' CPS, '+
  LongStr(trunc(
  XferBuf8Rate))+'%';
      if (XferNum2Value<>0) then
      begin
        dec(XferNum3Index);
        inc(XferLong5Count, XferLong2Count);
      end;
    end;
    6:
      Temp19 := 'Upload   : Aborted '+Temp18;
    7:
      Temp19 := 'Upload   : Skipped '+Temp18;
  end;
  if (Val15=0) then exit;
  if (Val15>45) then
    WriteAt(13, 16, copy(Temp20, 1, 45)+#16)
  else
    WriteAt(13, 16, PadRight(Temp20, 46));
  RunTermUtil2(Temp20);
end;
{ Fold the text to upper case. }
function UpperXferWinMail(Arg: TStr79): byte;
var Val18: byte;
  Val19: byte;
  Temp7: TDataView absolute Arg;
begin
  UpperXferWinMail := 0;
  if (Temp7.Val<>0) then
  begin
    Temp7.Temp := UpperString(StrCaseCopyText3(Arg));
    for Val18 := 1 to 16 do
    begin
      if (SetuBuf15Buffer[Val18].f<>0) then
      begin
        if (PString(@SetuBuf15Buffer[Val18].f)^='*MAIL') then
        begin
          for Val19 := 1 to 7 do
          begin
            if ((pos('.'+PString(@WeekdayCodesBuffer[Val19].f)^, Arg)<>0) and (Temp7.Buf2[Temp7.Val] in [48..57])) then
            begin
              UpperXferWinMail := Val18;
              exit;
            end;
          end;
        end
        else
        begin
          if (PString(@SetuBuf15Buffer[Val18].f)^='*ARCHIVE') then
          begin
            for Val19 := 1 to 11 do
            begin
              if ((pos('.'+PString(@ArchiveTypesBuffer[Val19].f)^, Arg)<>0) or ((pos('.'+copy(PString(
  @ArchiveTypesBuffer[Val19].f)^, 1, 2), Arg)<>0) and (
  Temp7.Buf2[Temp7.Val] in [48..57]))) then
              begin
                UpperXferWinMail := Val18;
                exit;
              end;
            end;
          end
          else
          begin
            if RunStrUtil2(Arg, PString(@SetuBuf15Buffer[Val18].f)^) then
            begin
              UpperXferWinMail := Val18;
              exit;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ Check the file operation. }
function XferWinAssignFile(Arg: pointer): boolean;
var Temp22: TStr79;
  Temp23: string absolute Temp22;
  Val20: byte absolute Temp22;
  Temp24: file;
  Val21: byte;
  Total6: longint;
begin
  XferWinAssignFile := false;
  if (ConfFlag43Value<>0) then
  begin
    Temp22 := StrCaseCopyText3(GetPathname(Arg));
    Val21 := UpperXferWinMail(Temp23);
    if (Val21<>0) then
    begin
      SetDestinationDirectory(Arg, PString(@SetuBuf16Buffer2[Val21].f)^);
      SetApAbsPcl(Arg, StrCaseCopyText3(Temp23));
    end
    else
    begin
      if (FidoFlag3Value<>0) then
        SetDestinationDirectory(Arg, UserBuf36Text)
      else
        SetDestinationDirectory(Arg, PString(@ConfBuf8Buffer[DialFlag39Value].f)^);
      SetApAbsPcl(Arg, StrCaseCopyText3(Temp23));
    end;
  end;
  DrawXferWin2(Arg);
  Temp22 := GetPathname(Arg);
  XferWinFindFilePath(Arg);
  if ((Val20<>0) and ((SupportsBatch(Arg)<>0) and ((GetFileSize(Arg) + 16384)>XferLongCount))) then
    DigiNum3Index := 9951
  else
  begin
    assign(Temp24, Temp23);
    reset(Temp24, 1);
    UINum17Index := ioresult;
    if (UINum17Index=2) then
      XferWinAssignFile := true
    else
    begin
      if (UINum17Index=0) then
      begin
        {$I+}close(Temp24); {$I-}
        if ((InfoFlag75Value<>0) and (GetFileSize(Arg)>FileLength(Temp23))) then
        begin
          if (ProtFlag18Value<>0) then
          begin
            assign(Temp24, Temp23);
            reset(Temp24, 128);
            getftime(Temp24, Total6);
            close(Temp24);
            UINum17Index := ioresult;
            Total6 := ApAbsPclUnpackDate(Total6);
            if (PDataView(YP(Arg)^)^.Total=Total6) then
            begin
              XferWinAssignFile := true;
              exit;
            end;
          end
          else
          begin
            XferWinAssignFile := true;
            exit;
          end;
        end;
        if (ProtFlag19Value<>0) then
          XferWinAssignFile := true
        else
        begin
          if ((InfoFlag76Value<>0) and ApAbsPclAssignFile2(Val20)) then
          begin
            SetApAbsPcl(Arg, StrCaseCopyText3(Temp23));
            XferWinAssignFile := true;
          end;
        end;
      end;
    end;
  end;
end;
{ Run xfer win. }
procedure RunXferWin2(Arg5: integer; Arg6: integer; var Arg);
var ParamView: TDataView absolute Arg6;
begin
  if (ProtocolInProgress(ParamView.Addr)<>0) then exit;
  if ((word(Arg) mod 10000)<>0) then;
end;
{ Run xfer win. }
procedure RunXferWin3(Arg2: integer; Arg3: integer; Arg4: byte; Arg5: byte; Arg6: byte; Arg: TStr79);
var Temp25: TDataView absolute Arg3;
{$F-}
  { Locate the text in the string. }
  procedure XferWinFindText(var Temp26);
  begin
    XferFlag9Flag := (Arg5<>8);
    XferFlag11Value := Arg4;
    SetApAbsPcl3(pointer(Temp26), ConfLong3Count);
    SetLogFileProc(pointer(Temp26), @XferWinAssignFileDownload);
    SetShowStatusProc(pointer(Temp26), @RunXferWin);
    SetApAbsPcl(pointer(Temp26), '');
    SetNextFileFunc(pointer(Temp26), @ApAbsPclSetStatus4);
    SetFileList(FidoLong3Ptr, HostLongCount);
    if (Arg5<>8) then
      SetBackgroundProc(pointer(Temp26), @DrawXferWin3);
    if ((not Arg5) in [6, 8..9]) then
      SetApAbsPcl2(pointer(Temp26), 1);
    case XferFlag11Value of
      1:
      begin
        case Arg6 of
          2:
            SetDestinationDirectory(pointer(Temp26), Arg);
          1:
            SetDestinationDirectory(pointer(Temp26), UserBuf36Text);
          0:
          begin
            SetDestinationDirectory(pointer(Temp26), PString(@ConfBuf8Buffer[DialFlag39Value].f)^);
            if ((Arg5=8) or (SupportsBatch(pointer(Temp26))=0)) then
            begin
              if ((HostBuf3Value>12) or ((pos(':', HostBuf3Text)<>0) or (pos('\', HostBuf3Text)<>0))) then
              begin
                SetDestinationDirectory(pointer(Temp26), StrCaseCopyText5(HostBuf3Text));
                SetApAbsPcl(pointer(Temp26), StrCaseCopyText3(HostBuf3Text));
              end
              else
                SetApAbsPcl(pointer(Temp26), HostBuf3Text);
            end;
          end;
        end;
      end;
      0:
      begin
        if ((Arg5=8) or (SupportsBatch(pointer(Temp26))=0)) then
        begin
          PDataView(YP(pointer(Temp26))^)^.Val2 := 1;
          PDataView(YP(pointer(Temp26))^)^.Idx := 0;
          if ApAbsPclSetStatus4(pointer(Temp26), HostBuf3Value) then
            SetFileMask(pointer(Temp26), HostBuf3Text);
        end;
      end;
    end;
    XferWinFindFilePath(pointer(Temp26));
  end;
{$F+}
{$F-}
  { Transfering files settings and help. }
  procedure XferWinReadKeyProtocol;
  begin
    case Arg5 of
      6, 9:
      begin
        InitZmodem(FidoLong3Value, Arg2, Arg3);
        if (DigiNum3Index=0) then
        begin
          XferWinFindText(FidoLong3Value);
          if (Arg5=6) then
          begin
            SetApZmodem2(FidoLong3Ptr, 0);
            OtherProtocolsView := 'Zmodem';
          end
          else
          begin
            SetApZmodem2(FidoLong3Ptr, 1);
            OtherProtocolsView := 'ZedZap';
          end;
          SetHandshakeWait(FidoLong3Ptr, integer(Secs2Tics(10)), 5);
          if (ProtFlag19Value<>0) then
            SetFileMgmtOptions(FidoLong3Ptr, 1, 0, 4)
          else
          begin
            if (ProtFlag18Value<>0) then
              SetFileMgmtOptions(FidoLong3Ptr, 1, 0, 1)
            else
              SetFileMgmtOptions(FidoLong3Ptr, 1, 0, 7);
          end;
          SetAcceptFileFunc(FidoLong3Ptr, @XferWinAssignFile);
          SetApZmodem(FidoLong3Ptr, InfoFlag75Value);
          if ((Arg6<>1) or (XferFlag11Value=1)) then
          begin
            case XferFlag11Value of
              0:
                ApZmodemCheckStatus4(FidoLong3Ptr);
              1:
                ApZmodemCheckStatus3(FidoLong3Ptr);
            end;
            FreeApZmodem(FidoLong3Value);
          end;
        end;
      end;
      8:
      begin
        XferLong6Index := 2048;
        InitAscii(FidoLong3Value, Arg2, Arg3);
        if (DigiNum3Index=0) then
        begin
          XferWinFindText(FidoLong3Value);
          case XferFlag11Value of
            0:
            begin
              SetDelays(FidoLong3Ptr, 0, 100);
              SetApAscii(FidoLong3Ptr);
            end;
            1:
              SetApAscii2(FidoLong3Ptr);
          end;
          FreeApAscii(FidoLong3Value);
        end;
      end;
      0, 2, 3:
      begin
        RunApXmodem(FidoLong3Value, Arg2, Arg3, byte((Arg5=2)), byte((Arg5=3)));
        if (DigiNum3Index=0) then
        begin
          XferWinFindText(FidoLong3Value);
          SetApXmodem(FidoLong3Ptr, 182);
          SetHandshakeWait(FidoLong3Ptr, integer(Secs2Tics(10)), 5);
          case XferFlag11Value of
            0:
              ApXmodemCheckStatus(FidoLong3Ptr);
            1:
              ApXmodemCheckStatus2(FidoLong3Ptr);
          end;
          FreeApXmodem(FidoLong3Value);
        end;
      end;
      4, 5:
      begin
        RunApYmodem(FidoLong3Value, Arg2, Arg3, 1, byte((Arg5=5)));
        if (DigiNum3Index=0) then
        begin
          XferWinFindText(FidoLong3Value);
          SetApXmodem(FidoLong3Ptr, 182);
          SetHandshakeWait(FidoLong3Ptr, integer(Secs2Tics(10)), 5);
          case XferFlag11Value of
            0:
              ApYmodemCheckStatus(FidoLong3Ptr);
            1:
              PollApYmodem(FidoLong3Ptr);
          end;
          FreeApYmodem(FidoLong3Value);
        end;
      end;
      7:
      begin
        InitKermit(FidoLong3Value, Arg2, Arg3);
        if (DigiNum3Index=0) then
        begin
          XferWinFindText(FidoLong3Value);
          SetApKermit(FidoLong3Ptr, 1024);
          case XferFlag11Value of
            0:
              SetApKermit4(FidoLong3Ptr);
            1:
              SetApKermit3(FidoLong3Ptr);
          end;
          FreeApKermit(FidoLong3Value);
        end;
      end;
    end;
  end;
{$F+}
begin
  XferFlag14Value := Val9;
  Val9 := 194;
  SetHelpTopic('PROTOCOL.HLP', '^hTransfering files^n');                { Select help for this screen. }
  SetTermUtil(0);
  XferFlag5Value := InfoFlag33Value;
  FidoBuf4Value := Arg5;
  if ((Arg5=9) and (ConfFlag53Value=1)) then
    ChangeBufferSizes(SwapBytesPtr, 0, 16484);
  XferNum5Flag := GetApCom3(DialNum3Index, SwapBytesIndex);
  FidoFlag3Value := 0;
  if (Arg6=1) then
    FidoFlag3Value := 1;
  FidoFlag4Value := 0;
  XferFlag12Value := 0;
  TermUtilClearBuffer;
  SetApCom4(Temp25.Addr, @DrawXferWin5);
  SetApCom3(Temp25.Addr, @RunXferWin2);
  XferFlag8Value := 1;
  XferFlag9Value := 0;
  XferFlag10Value := 1;
  NewTimer(XferBuf6Value, 1);
  XferLong6Index := 0;
  if (XferFlag13Buffer[MainFlag16Value].f<>0) then
    XferLong6Index := 4;
  if (Arg5=9) then
    inc(XferLong6Index, 32768);
  XferFlag3Value := InfoFlag74Value;
  XferFlag2Value := ProtFlag17Value;
  RunTermUtil2('Protocol : '+PString(@BlockProtocolsBuffer[Arg5].f)^+' started');
  XferWinReadKeyProtocol;
  XferFlag5Value := 0;
  if (FidoFlag3Value=0) then
  begin
    if (LastKeyIndex<>27) then
      ShowTermUtilTransfer(2)
    else
      ShowTermUtilTransfer(3);
    if ((Arg5=9) and (ConfFlag53Value=1)) then
      ChangeBufferSizes(SwapBytesPtr, 0, (FidoNum12Index + 100));
    UtilLong11View(SwapBytesCount, 1, 1);
    DrawXferWin(ProtFlag20Value);
    if (XferFlag11Value=1) then
      ReportExtProtoError
    else
      ReportExtProtoError2;
    SetTermUtil(1);
    StartClock(6);                                                      { Mark the start of the interval. }
  end;
  Val9 := XferFlag14Value;
end;
end.
