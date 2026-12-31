{ Transfer control, disk-space checks, hang-up. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ExtProto;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure ExtProtoFindFileDownload(Arg: byte);
procedure ReportExtProtoError;
procedure ReportExtProtoError2;
procedure ExtProtoFindFileDownload2(Arg: byte);
procedure RunExtProto;
procedure ExtProtoAssignFileDownload;
implementation
uses FileMgr, TermMain, Config, TermHelp, Dialogs, TermUtil, FileAttr, XferWin, ApAscii, ApAbsPcl, ApCom, FileUtil,
  StrCase, WinPick, KeyInput, Windows, MenuFmt, StrUtil, OpCrt;
type
  TWriteProc=procedure(Arg2: longint; Arg3: byte);
  TBlock263=record case byte of 0: (f: byte); 1: (x: array[1..263] of byte) end;
  TBlock2632=record case byte of 0: (f: string); 1: (x: array[1..263] of byte) end;
  TBlock47=record case byte of 0: (f: byte); 1: (x: array[1..47] of byte) end;
  TBlock60=record case byte of 0: (f: byte); 1: (x: array[1..60] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..79] of byte);
    2: (Filler: array[1..233] of byte; Total: longint);
    3: (Filler2: array[1..237] of byte; Total2: longint);
    4: (Filler3: array[1..249] of byte; Val2: byte);
    5: (Filler4: array[1..254] of byte; Idx: integer) end;
  TVariantFieldRec=record case word of 0: (Temp: TStr79);
    1: (Temp2: TStr80);
    2: (Buf3: array[1..81] of byte);
    3: (Filler5: array[1..1] of byte; Val3: byte) end;
  TVariantFieldRec2=record case word of 0: (Temp3: TStr79);
    1: (Temp4: TStr79);
    2: (Buf4: array[1..80] of byte);
    3: (Filler6: array[1..1] of byte; Val4: byte) end;
  TVariantFieldRec3=record case word of 0: (Temp5: TByteArray43);
    1: (Buf5: array[1..312] of byte);
    2: (Filler7: array[1..26] of byte; Total3: longint);
    3: (Filler8: array[1..30] of byte; Temp6: string) end;
  YP=^pointer;
  PString=^string;
  PDataView=^TDataView;
var
  UILongView: TWriteProc absolute UILong;
  UIFlag40Buffer: array[0..65519] of byte absolute UIFlag40;
  FileFlag15Buffer: array[0..65519] of byte absolute FileFlag15;
  FileFlag15Buffer2: array[0..65519] of char absolute FileFlag15;
  ProtFlag7Buffer: array[0..248] of TBlock263 absolute ProtFlag7;
  InfoFlag68Buffer: array[0..248] of TBlock263 absolute InfoFlag68;
  InfoFlag69Buffer: array[0..248] of TBlock263 absolute InfoFlag69;
  ProtBuf4Buffer2: array[0..248] of TBlock2632 absolute ProtBuf4;
  ProtBuf5Buffer2: array[0..248] of TBlock2632 absolute ProtBuf5;
  ProtBuf6Buffer2: array[0..248] of TBlock2632 absolute ProtBuf6;
  ConfBuf8Buffer: array[0..1393] of TBlock47 absolute ConfBuf8;
  PhonBuf9Buffer: array[0..16379] of pointer absolute PhonBuf9;
  SetuBuf15Buffer: array[0..1091] of TBlock60 absolute SetuBuf15;
  SetuBuf16Buffer2: array[0..1091] of TBlock60 absolute SetuBuf16;
  XferNumValue: byte absolute XferNum;
  UtilBuf6Value: byte absolute UtilBuf6;
  HostBuf3Value: byte absolute HostBuf3;
  FidoLong3Value: byte absolute FidoLong3;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  HelpFlag2Value: byte absolute HelpFlag2;
  HelpFlag3Value: byte absolute HelpFlag3;
  MainFlag8Value: byte absolute MainFlag8;
  MainFlag9Value: byte absolute MainFlag9;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  InfoFlag28Value: byte absolute InfoFlag28;
  SetuFlag23Value: byte absolute SetuFlag23;
  ConfFlag43Value: byte absolute ConfFlag43;
  SetuBuf18Value: byte absolute SetuBuf18;
  SetuBuf23Value: byte absolute SetuBuf23;
  SetuBuf24Value: byte absolute SetuBuf24;
  ProtFlag9Value: byte absolute ProtFlag9;
  ProtFlag10Value: byte absolute ProtFlag10;
  InfoFlag72Value: byte absolute InfoFlag72;
  InfoFlag73Value: byte absolute InfoFlag73;
  ProtFlag11Value: byte absolute ProtFlag11;
  ProtFlag12Value: byte absolute ProtFlag12;
  ProtFlag13Value: byte absolute ProtFlag13;
  ProtFlag14Value: byte absolute ProtFlag14;
  ProtFlag20Value: byte absolute ProtFlag20;
  ProtFlag21Value: byte absolute ProtFlag21;
  ExtPBufValue: byte absolute ExtPBuf;
  DialBuf39Value: byte absolute DialBuf39;
  HelpBuf8Value: byte absolute HelpBuf8;
  ConfNum7Value: byte absolute ConfNum7;
  UILong4Value: byte absolute UILong4;
  ConfFlag48Value: byte absolute ConfFlag48;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  FileFlag16Value: byte absolute FileFlag16;
  InfoBuf213Value: byte absolute InfoBuf213;
  KeysFlag14Value: byte absolute KeysFlag14;
  UIFlag45Value: byte absolute UIFlag45;
  DialFlag35Value: byte absolute DialFlag35;
  DialFlag36Value: byte absolute DialFlag36;
  KeysFlag20Value: byte absolute KeysFlag20;
  DialFlag39Value: byte absolute DialFlag39;
  ProtFlag22Value: byte absolute ProtFlag22;
  StarFlag21Value: byte absolute StarFlag21;
  KeysBuf3Value: byte absolute KeysBuf3;
  MainFlag18Value: byte absolute MainFlag18;
  DialFlag34Ch: char absolute DialFlag34;
  ConfBuf10View: file absolute ConfBuf10;
  FileNum3Index: integer absolute FileNum3;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  UINum17Index: integer absolute UINum17;
  HostNum2Index: integer absolute HostNum2;
  ExtPNumIndex: integer absolute ExtPNum;
  FidoNum7Index: integer absolute FidoNum7;
  DosStatus: integer absolute DosError;                           { DOS result code }
  SwapBytesCount: longint absolute SwapBytes;
  ExtPLongCount: longint absolute ExtPLong;
  ExtPLong2Count: longint absolute ExtPLong2;
  ExtPLong3Count: longint absolute ExtPLong3;
  HostLongCount: longint absolute HostLong;
  FidoLong3Count: longint absolute FidoLong3;
  HostNum2Count: longint absolute HostNum2;
  PhonLong17Count: longint absolute PhonLong17;
  DialLongCount: longint absolute DialLong;
  UtilLong13Count: longint absolute UtilLong13;
  HelpLong2Count: longint absolute HelpLong2;
  ConfLong3Count: longint absolute ConfLong3;
  SwapBytesPtr: pointer absolute SwapBytes;
  FidoLong3Ptr: pointer absolute FidoLong3;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  SetuBuf18Text: string absolute SetuBuf18;
  SetuBuf23Text: string absolute SetuBuf23;
  SetuBuf24Text: string absolute SetuBuf24;
  InfoBuf213View: TStr79 absolute InfoBuf213;
  HostBuf3View: TStr80 absolute HostBuf3;
  ExtPBufText: string absolute ExtPBuf;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  InfoBuf213Text: string absolute InfoBuf213;
  ProgBuf2Text: string absolute ProgBuf2;
  DialBuf39File: text absolute DialBuf39;
  ConfNum7Word: word absolute ConfNum7;
  ConfNum8Word: word absolute ConfNum8;
  UILong4Word: word absolute UILong4;
  ConfBuf11View: TByteArray43 absolute ConfBuf11;
{$F+}
procedure FormatExtProtoUpload(Arg4: TStr80; Arg5: longint; Arg: longint); forward;
{ Window for Download manager. }
procedure ExtProtoFindFileDownload(Arg: byte);
var Val5: byte;
  Temp7: TVariantFieldRec;
  Temp8: TVariantFieldRec2;
  Temp9: TVariantFieldRec3;
begin
  OpenWindow((CentreColValue - 38), 4, (CentreColValue + 38), 18, HelpFlag2Value, HelpFlag3Value, 3, 1, HelpFlag3Value,
  ' Download manager ');
  RunWindows4;
  WriteColourAt(2, 1, HelpFlag2Value, 'Current download directory');
  WriteAt(2, 4, 'Filename:               Wildcard:               Files:     Kb:');
  WriteAt(2, 7, 'Move:');
  WriteAt(2, 9, 'To:');
  WriteAt(2, 11, 'Result:');
  WriteColourAt(2, 2, HelpFlag3Value, copy(fexpand(PString(@ConfBuf8Buffer[DialFlag39Value].f)^), 1, 55));
  LastKeyIndex := 0;
  HostNum2Count := 0;
  UILong4Index := 0;
  findfirst(fexpand(PString(@ConfBuf8Buffer[DialFlag39Value].f)^)+'*.*', 32, SearchRec(Temp9.Temp5));
  while ((DosStatus=0) and (LastKeyIndex<>27)) do
  begin
    inc(UILong4Index);
    inc(HostNum2Count, Temp9.Total3);
    WriteAt(12, 4, PadRight(Temp9.Temp6, 12));
    WriteAt(56, 4, NumberField(UILong4Word, 3));
    WriteAt(64, 4, NumberField((HostNum2Count div 1024), 7));
    Val5 := UpperXferWinMail(Temp9.Temp6);
    if (Val5<>0) then
    begin
      Temp7.Temp := fexpand(PString(@ConfBuf8Buffer[DialFlag39Value].f)^)+Temp9.Temp6;
      Temp8.Temp3 := fexpand(PString(@SetuBuf16Buffer2[Val5].f)^)+Temp9.Temp6;
      if ((Temp7.Temp2<>Temp8.Temp4) and (not FileAttrAssignFile2(Temp7.Temp2, Temp8.Temp4, ConfNum7Value))) then
      begin
        WriteAt(36, 4, PadRight(PString(@SetuBuf15Buffer[Val5].f)^, 12));
        WriteAt(2, 8, PadRight(copy(Temp7.Temp2, 1, 60), 60));
        WriteAt(2, 10, PadRight(copy(Temp8.Temp4, 1, 60), 60));
        if (Temp7.Val3=Temp8.Val4) then
        begin
          assign(ConfBuf10View, Temp7.Temp2);
          rename(ConfBuf10View, Temp8.Temp4);
          UINum17Index := ioresult;
          WriteAt(2, 12, PadRight(FormatDialogsError(UINum17Index), 40));
        end
        else
        begin
          DialFlag35Value := 0;
          DialFlag36Value := 0;
          UINum17Index := 0;
          if RunDialogs(Temp7.Temp2, Temp8.Temp4, Temp9.Total3, 1) then
          begin
            assign(ConfBuf10View, Temp7.Temp2);
            erase(ConfBuf10View);
            UINum17Index := ioresult;
          end;
          CloseWindow;
          WriteAt(2, 12, PadRight(FormatDialogsError(UINum17Index), 40));
        end;
      end
      else
        WriteAt(36, 4, 'Same as path');
    end
    else
      WriteAt(36, 4, 'Keep in path');
    findnext(SearchRec(Temp9.Temp5));
  end;
  if (Arg<>0) then
  begin
    WriteAt(30, 14, ' Press any key ');
    LastKeyIndex := ReadKeyCode;
  end
  else
    ScanMenuFmt((InfoFlag28Value * 10));
  ScanWinPick;
  CloseWindow;
end;
{ Report ext proto error. }
procedure ReportExtProtoError;
begin
  if ((SetuBuf23Value<>0) and (not RunExternalProgram('', SetuBuf23Text, 0, 0, 1))) then
    ShowErrorMessage('Error running after download program', 1);
end;
{ Report ext proto error. }
procedure ReportExtProtoError2;
begin
  if ((SetuBuf24Value<>0) and (not RunExternalProgram('', SetuBuf24Text, 0, 0, 1))) then
    ShowErrorMessage('Error running after upload program', 1);
end;
{ Start the directory search. }
procedure ExtProtoFindFileDownload2(Arg: byte);
var Val5: byte;
begin
  Val5 := UILong4Value;
  ExtPLong3Count := 0;
  findfirst(ExpandEnv(PString(@ConfBuf8Buffer[DialFlag39Value].f)^)+'*.*', 32, SearchRec(ConfBuf11View));
  while (DosStatus=0) do
  begin
    inc(ExtPLong3Count, HelpLong2Count);
    findnext(SearchRec(ConfBuf11View));
  end;
  if ((InfoFlag69Buffer[Arg].f<>0) and (ConfBuf8Buffer[DialFlag39Value].f<>0)) then
  begin
    InfoBuf213Value := 0;
    if (not ChangeDirectory(PString(@ConfBuf8Buffer[DialFlag39Value].f)^)) then
      ShowErrorMessage('Could not change to download directory', 1);
  end
  else
    InfoBuf213View := PString(@ConfBuf8Buffer[DialFlag39Value].f)^;
  StartClock(5);
  FileFlag15Value := 0;
  if ((pos(':', ProtBuf4Buffer2[Arg].f)=0) and ((pos('\', ProtBuf4Buffer2[Arg].f)=0) and (SetuBuf18Value<>0))) then
  begin
    if (pos(':', SetuBuf18Text)=0) then
      FileFlag15Text := ProgBuf2Text+SetuBuf18Text
    else
      FileFlag15Text := SetuBuf18Text;
  end;
  FileFlag16Value := 0;
  if (ProtFlag7Buffer[Arg].f<>0) then
  begin
    if ShowTermUtil3(FileFlag16Value, 'Enter filename', 0) then;
  end;
  if RunExternalProgram(FileFlag15Text+ProtBuf4Buffer2[Arg].f, ProtBuf6Buffer2[Arg].f+' '+InfoBuf213Text+FileFlag16Text,
  0, 0, 1) then
  begin
    PhonLong17Count := (ElapsedSecs(5) - 2);
    ShowTermUtilTransfer(2);
    DialLongCount := 0;
    findfirst(ExpandEnv(PString(@ConfBuf8Buffer[DialFlag39Value].f)^)+'*.*', 32, SearchRec(ConfBuf11View));
    while (DosStatus=0) do
    begin
      inc(DialLongCount, HelpLong2Count);
      findnext(SearchRec(ConfBuf11View));
    end;
    ExtPLong3Count := (DialLongCount - ExtPLong3Count);
    if ((ExtPLong3Count<=0) or (PhonLong17Count<=1)) then
      ShowErrorMessage('Nothing downloaded', 1)
    else
    begin
      if ((StarFlag21Value<>0) and (word(FidoNum7Index)<>65535)) then
        inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Total2, (ExtPLong3Count div 1024));
      ShowTermUtil('External download complete ('+LongStr((ExtPLong3Count div 1024))+'k, cps: '+LongStr((ExtPLong3Count
  div PhonLong17Count))+
  ')');
      FileFlag15Value := 0;
      if ((ConfLong3Count div 10)>0) then
        FileFlag15Text := ' ('+NumberField((((ExtPLong3Count div PhonLong17Count) * 100) div (ConfLong3Count div 10)), 3)+
  '%)';
      RunTermUtil2('Download  : External      Size:'+NumberField(ExtPLong3Count, 8)+' cps:'+NumberField((ExtPLong3Count
  div PhonLong17Count), 5)+
  ExpandEnv(FileFlag15Text));
      ScanMenuFmt(200);
      ScanWinPick;
      CloseWindow;
    end;
    TermUtilClearBuffer;
    XferNumValue := ProtFlag21Value;
    DrawXferWin(ProtFlag20Value);
    ReportExtProtoError;
    if (ConfFlag43Value<>0) then
      ExtProtoFindFileDownload(0);
  end;
  UILong4Index := Val5;
end;
{ Remove characters from the string. }
procedure FormatExtProtoUpload(Arg4: TStr80; Arg5: longint; Arg: longint);
var ParamView: TDataView absolute Arg4;
begin
  if ((word(FidoNum7Index)<>65535) and (StarFlag21Value<>0)) then
    inc(PDataView(PhonBuf9Buffer[FidoNum7Index])^.Total, (Arg5 div 1024));
  if (Arg>1) then
    ExtPLong2Count := (Arg5 div Arg)
  else
    ExtPLong2Count := 0;
  if ((ConfLong3Count div 10)>1) then
    ExtPLongCount := ((ExtPLong2Count * 100) div (ConfLong3Count div 10))
  else
    ExtPLongCount := 1;
  if (ExtPLongCount>999) then
    ExtPLongCount := 999;
  ConfNum7Index := ParamView.Val;
  while ((ConfNum7Word>0) and (not (ParamView.Buf2[ConfNum7Index] in [58, 92]))) do
    dec(ConfNum7Index);
  delete(Arg4, 1, ConfNum7Index);
  FileFlag15Text := 'Upload    : '+PadRight(Arg4, 13)+' Size: '+LongStr(Arg5)+', '+LongStr(ExtPLong2Count)+' CPS, '+
  LongStr(ExtPLongCount)+
  '%';
  RunTermUtil2(ExpandEnv(FileFlag15Text));
end;
{ Run ext proto. }
procedure RunExtProto;
  { Read the next block. }
  procedure ExtProtoReadBlockTransfer(Temp10: TStr79);
  begin
    WriteColourAt(30, (ScreenRowsValue - 1), MainFlag9Value, PadRight(FileFlag15Text, 50));
    MainFlag18Value := MainFlag8Value;
    HostNum2Count := 0;
    assign(ConfBuf10View, ExpandEnv(Temp10));
    reset(ConfBuf10View, 1);
    if (ioresult=0) then
    begin
  {$I+}    while ((not eof(ConfBuf10View)) and (LastKeyIndex<>27)) do{$I-}
      begin
        {$I+}blockread(ConfBuf10View, HelpBuf8Value, 4096, UILong4Word); {$I-}
        for ConfNum7Word := 1 to UILong4Word do
        begin
          DialFlag34Value := UIFlag40Buffer[ConfNum7Index];
          if (ProtFlag9Value<>0) then
            DialFlag34Value := (DialFlag34Value and 127);
          inc(HostNum2Count, 1);
          if ((HostNum2Count mod 100)=0) then
          begin
            if (KeyReady<>0) then
              LastKeyIndex := ReadKeyCode;
            if (LastKeyIndex=27) then
            begin
              ShowTermUtilTransfer(3);
              ShowErrorMessage('Transfer aborted', 1);
              LastKeyIndex := 27;
              {$I+}close(ConfBuf10View); {$I-}
              exit;
            end;
            if ((ProtFlag10Value<>0) and (TermUtilCopyData(RegFFlag2Value) and (RegFFlag2Value=ProtFlag10Value))) then
            begin
              ShowTermUtilTransfer(3);
              ShowErrorMessage('Transfer aborted by remote', 1);
              LastKeyIndex := 27;
              {$I+}close(ConfBuf10View); {$I-}
              exit;
            end;
            MainFlag18Value := MainFlag9Value;
            WriteNumberAt(8, (ScreenRowsValue - 1), ExtPNumIndex, HostNum2Index);
            MainFlag18Value := MainFlag8Value;
          end;
          FileFlag15Text := DialFlag34Ch;
          if (DialFlag34Value=13) then
          begin
            if (ProtFlag13Value=1) then
              FileFlag15Value := 0
            else
            begin
              if (ProtFlag13Value=2) then
                FileFlag15Text := #13#10;
            end;
          end;
          if (DialFlag34Value=10) then
          begin
            if (ProtFlag14Value=1) then
              FileFlag15Value := 0
            else
            begin
              if (ProtFlag14Value=2) then
                FileFlag15Text := #13#10;
            end;
          end;
          if ((ProtFlag11Value<>0) and ((UIFlag43Value=13) or (UIFlag43Value=10))) then
            WaitTicks((ProtFlag11Value * 10));
          if (InfoFlag73Value<>0) then
          begin
            if (not (DialFlag34Value in [10, 13])) then
              InfoBuf213Value := 0
            else
            begin
              if ((FileFlag15Text=#13) and (InfoBuf213Text=#13#10)) then
                FileFlag15Text := ' '#13
              else
              begin
                if ((DialFlag34Value=13) and (InfoBuf213Value=0)) then
                begin
                  InfoBuf213View := #13;
                  DialFlag34Value := 0;
                end
                else
                begin
                  if ((DialFlag34Value=10) and (InfoBuf213Text=#13)) then
                  begin
                    InfoBuf213View := #13#10;
                    DialFlag34Value := 0;
                  end;
                end;
              end;
            end;
          end;
          for ConfNum8Word := 1 to FileFlag15Value do
          begin
            UILongView(SwapBytesCount, FileFlag15Buffer[ConfNum8Index]);
            if (InfoFlag72Value<>0) then
            begin
              {$I+}write(TrimChars(FileFlag15Buffer2[ConfNum8Index], [7])); {$I-}
            end;
          end;
          if (ProtFlag12Value<>0) then
            WaitTicks((ProtFlag12Value * 10));
        end;
      end;
      {$I+}close(ConfBuf10View); {$I-}
    end
    else
      ShowErrorMessage('Could not open '+Temp10, 1);
  end;
begin
  if (SwapBytesCount<>0) then
  begin
    SetHelpTopic('TERMINAT.HLP', '^bPageUp^n');                         { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    XferNumValue := ProtFlag21Value;
    if (ShowConfigProtocol(ProtFlag22Value, ' Select upload protocol ')<>27) then
    begin
      FileMgrShowHelp(1);
      if ((HostLongCount<>0) and (LastKeyIndex<>27)) then
      begin
        case ProtFlag22Value of
          3:
          begin
            ConfNum7Index := ShowDialogs('Ascii transfer', 'Upload', 'Send/View', 3, 1);
            if (ConfNum7Index=1) then
              RunXferWin3(DialNum3Index, SwapBytesIndex, 0, 8, 0, '')
            else
            begin
              if (ConfNum7Index=2) then
              begin
                assign(DialBuf39File, ExpandEnv(ExtPBufText));
                {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
                OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, ConfFlag33Value, MainFlag8Value, 6, 0, ConfFlag34Value,
  ' Ascii transfer in progress, ESC to abort ');
                ClearWindow;
                WriteColourAt(1, (ScreenRowsValue - 1), MainFlag9Value, PadRight(' Char #        Sending file: ', 80));
                InfoBuf213View := #13#10;
                LastKeyIndex := 0;
                InitAscii(FidoLong3Value, DialNum3Index, SwapBytesIndex);
                PDataView(YP(FidoLong3Ptr)^)^.Val2 := 1;
                PDataView(YP(FidoLong3Ptr)^)^.Idx := 0;
                SetNextFileFunc(FidoLong3Ptr, @ApAbsPclSetStatus4);
                SetFileList(FidoLong3Ptr, HostLongCount);
                InfoFlag169Value := 0;
                while (ApAbsPclSetStatus4(FidoLong3Ptr, FileFlag16Value) and (LastKeyIndex<>27)) do
                  ExtProtoReadBlockTransfer(FileFlag16Text);
                FreeApAscii(FidoLong3Value);
                if (LastKeyIndex<>27) then
                  ShowTermUtilTransfer(2);
                CloseWindow;
                UtilBuf6Value := 0;
              end;
            end;
          end;
          1..9:
          begin
            case ProtFlag22Value of
              1:
                ConfFlag48Value := 6;
              2:
              begin
                ConfFlag48Value := 9;
                PutString(SwapBytesPtr, 'ZAP');
              end;
              4:
                ConfFlag48Value := 0;
              5:
                ConfFlag48Value := 2;
              6:
                ConfFlag48Value := 3;
              7:
                ConfFlag48Value := 4;
              8:
                ConfFlag48Value := 5;
              9:
                ConfFlag48Value := 7;
            end;
            RunXferWin3(DialNum3Index, SwapBytesIndex, 0, ConfFlag48Value, 0, '');
          end;
          10..21:
          begin
            FileFlag15Text := ProtBuf5Buffer2[ProtFlag22Value].f;
            ExtPLong3Count := 0;
            InitAscii(FidoLong3Value, DialNum3Index, SwapBytesIndex);
            PDataView(YP(FidoLong3Ptr)^)^.Val2 := 1;
            PDataView(YP(FidoLong3Ptr)^)^.Idx := 0;
            SetNextFileFunc(FidoLong3Ptr, @ApAbsPclSetStatus4);
            SetFileList(FidoLong3Ptr, HostLongCount);
            InfoFlag169Value := 0;
            while ApAbsPclSetStatus4(FidoLong3Ptr, FileFlag16Value) do
            begin
              FileFlag16Text := ExpandEnv(FileFlag16Text);
              if ((InfoFlag169Value=0) and (InfoFlag68Buffer[ProtFlag22Value].f<>0)) then
              begin
                InfoBuf213View := StrCaseCopyText5(FileFlag16Text);
                if (not ChangeDirectory(InfoBuf213Text)) then
                  ShowErrorMessage('Could not change to upload path', 1);
                InfoFlag169Value := 1;
              end;
              findfirst(FileFlag16Text, 32, SearchRec(ConfBuf11View));  { Start the directory search. }
              if (DosStatus=0) then
                inc(ExtPLong3Count, HelpLong2Count);
              if ((InfoFlag68Buffer[ProtFlag22Value].f<>0) and ((InfoBuf213Text=StrCaseCopyText5(FileFlag16Text)) and (((
  FileFlag15Value + length(StrCaseCopyText3(FileFlag16Text))) +
  1)<255))) then
                FileFlag15Text := FileFlag15Text+' '+StrCaseCopyText3(FileFlag16Text)
              else
              begin
                if (((FileFlag15Value + FileFlag16Value) + 1)<255) then
                  FileFlag15Text := FileFlag15Text+' '+FileFlag16Text;
              end;
            end;
            FreeApAscii(FidoLong3Value);
            FileFlag16Value := 0;
            if ((not GetStrUtil8([58, 92], ProtBuf4Buffer2[ProtFlag22Value].f)) and (SetuBuf18Value<>0)) then
            begin
              if (pos(':', SetuBuf18Text)=0) then
                FileFlag16Text := ProgBuf2Text+SetuBuf18Text
              else
                FileFlag16Text := SetuBuf18Text;
            end;
            StartClock(5);
            if RunExternalProgram(FileFlag16Text+ProtBuf4Buffer2[ProtFlag22Value].f, FileFlag15Text, 0, 0, 1) then
            begin
              PhonLong17Count := (ElapsedSecs(5) - 3);
              if (PhonLong17Count<=0) then
                PhonLong17Count := 1;
              if (((ExtPLong3Count div PhonLong17Count)<((ConfLong3Count div 10) * 2)) and (PhonLong17Count>2)) then
              begin
                FormatExtProtoUpload('External', ExtPLong3Count, PhonLong17Count);
                ShowTermUtilTransfer(2);
                ShowTermUtil('External upload complete ('+LongStr((ExtPLong3Count div 1024))+' Kb, CPS: '+LongStr((
  ExtPLong3Count div
  PhonLong17Count))+')');
                ScanMenuFmt(200);
                ScanWinPick;
                CloseWindow;
                DrawXferWin(ProtFlag20Value);
              end
              else
                ShowErrorMessage('Nothing uploaded', 1);
              ReportExtProtoError2;
            end;
          end;
        end;
        FreeApAbsPcl2(FidoLong3Count, HostLongCount, FileNum3Index);
      end;
    end;
  end;
end;
{ Select help for this screen. }
procedure ExtProtoAssignFileDownload;
begin
  if (SwapBytesCount<>0) then
  begin
    SetHelpTopic('TERMINAT.HLP', '^bPageDown^n');
    HelpBuf4Ptr := @ShowContextHelp;
    XferNumValue := ProtFlag21Value;
    if (ShowConfigProtocol(ProtFlag22Value, ' Select download protocol ')<>27) then
    begin
      case ProtFlag22Value of
        3:
        begin
          if (UIFlag45Value<>0) then
            ShowErrorMessage('Quit chatmode first', 1)
          else
          begin
            if ShowTermUtil3(ExtPBufValue, ' Enter filename to recieve in ', 0) then
            begin
              ConfNum7Index := ShowDialogs('Ascii transfer', 'Download', 'Receive/view', 3, 1);
              if (ConfNum7Index=1) then
              begin
                HostBuf3View := ExtPBufText;
                RunXferWin3(DialNum3Index, SwapBytesIndex, 1, 8, 0, '');
              end
              else
              begin
                if (ConfNum7Index=2) then
                begin
                  assign(DialBuf39File, ExpandEnv(ExtPBufText));
                  {$I+}settextbuf(DialBuf39File, HelpBuf8Value, 4096); {$I-}
                  if TermUtilCreateFileCapture(DialBuf39Value) then
                  begin
                    {$I+}writeln(DialBuf39File, CentreText('Ascii download '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40));
  {$I-}
                    {$I+}writeln(DialBuf39File, RepeatChar(SetuFlag23Value, 79)+#13#10); {$I-}
                    UtilLong13Count := 0;
                    KeysFlag14Value := 1;
                    if (KeysFlag20Value=0) then
                      TimeTermUtil('Press ESC to stop ascii download', 30, 1);
                  end;
                end;
              end;
            end;
          end;
        end;
        1..9:
        begin
          case ProtFlag22Value of
            4..6:
            begin
              if (not ShowTermUtil3(HostBuf3Value, ' Enter filename to download ', 0)) then exit;
            end;
          end;
          case ProtFlag22Value of
            1:
              ConfFlag48Value := 6;
            2:
              ConfFlag48Value := 9;
            4:
              ConfFlag48Value := 0;
            5:
              ConfFlag48Value := 2;
            6:
              ConfFlag48Value := 3;
            7:
              ConfFlag48Value := 4;
            8:
              ConfFlag48Value := 5;
            9:
              ConfFlag48Value := 7;
          end;
          RunXferWin3(DialNum3Index, SwapBytesIndex, 1, ConfFlag48Value, 0, '');
        end;
        10..21:
        begin
          if (ProtFlag7Buffer[ProtFlag22Value].f<>0) then
          begin
            if ShowTermUtil3(KeysBuf3Value, ' Enter file(s) to download ', 0) then;
          end;
          ExtProtoFindFileDownload2(ProtFlag22Value);
        end;
      end;
    end;
  end;
end;
end.
