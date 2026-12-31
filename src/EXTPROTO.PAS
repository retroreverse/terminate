{ Transfer control, disk-space checks, hang-up. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ExtProto;
interface
uses TTypes;
procedure ExtProtoFindFileDownload(Arg: byte);
procedure ReportExtProtoError;
procedure ReportExtProtoError2;
procedure ExtProtoFindFileDownload2(Arg: byte);
procedure RunExtProto;
procedure ExtProtoAssignFileDownload;
procedure FormatExtProtoUpload(Arg: TStr80; Arg2: longint; Arg3: longint);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUtil, TermEng, FileMgr, FileAttr, XferWin,
  FileUtil, ApAscii, ApAbsPcl, ApCom, WinPick, KeyInput, Windows, MenuFmt, StrUtil, StrCase, OpCrt;
type
  TDataFields=record case byte of 0: (z: array[1..81] of byte); 1: (v: array[0..1] of byte) end;
var
  ConfFlagCount: longint absolute ConfFlag;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  ExtPFlagCount: longint absolute ExtPFlag;
  XferAddrValue: byte absolute XferAddr;
  XferAddrCount: longint absolute XferAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  Slot54: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf6;
  Slot56: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag6;
  Slot33: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag7;
  Slot34: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag8;
  Slot57: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf7;
  Slot59: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf8;
  Slot140: array[0..1] of record v: byte; f: array[1..46] of byte end absolute ExtPBuf;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  SetuBuf3Buffer: array[0..1] of TStr59 absolute SetuBuf3;
  SetuBuf4Buffer: array[0..1] of TStr59 absolute SetuBuf4;
  ExtPAreaValue: byte absolute ExtPArea;
  SetuFlag71Text: string absolute SetuFlag71;
  SetuFlag72Text: string absolute SetuFlag72;
  PhonStreamValue: byte absolute PhonStream;
  RegIFlag5Buffer: array[0..1] of byte absolute RegIFlag5;
  CallNumValue: byte absolute CallNum;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  InfoArea198Value: byte absolute InfoArea198;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  FidoFlag29View: TStr80 absolute FidoFlag29;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Window for Download manager. }
procedure ExtProtoFindFileDownload(Arg: byte);
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf194: array[1..78] of byte;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Temp: TStr79 absolute Val7;
  Buf195: array[1..78] of byte;
  Val8: byte;
  Val9: byte absolute Val8;
  Val10: byte;
  Temp2: TStr79 absolute Val10;
  Buf196: array[1..282] of byte;
  Temp3: string absolute Buf196;
  Buf197: array[1..4] of byte;
  Total8: longint absolute Buf197;
  Buf198: array[1..26] of byte;
  Temp4: TByteArray43 absolute Buf198;
begin
  OpenWindow(CentreCol - 38, 4, CentreCol + 38, 18, TranFlag4, TranFlag5, 3, 1, TranFlag5, ' Download manager ');
  RunWindows4;
  WriteColourAt(2, 1, TranFlag4, 'Current download directory');
  WriteAt(2, 4, 'Filename:               Wildcard:               Files:     Kb:');
  WriteAt(2, 7, 'Move:');
  WriteAt(2, 9, 'To:');
  WriteAt(2, 11, 'Result:');
  Val2 := XferFlag21;
  if Val2=0 then begin
    Val2 := 1;
  end;
  WriteColourAt(2, 2, TranFlag5, copy(fexpand(ExtPBufBuffer[Val2]), 1, 55));
  LastKey := 0;
  CallTotal3 := 0;
  PhonNum3 := 0;
  findfirst(fexpand(ExtPBufBuffer[Val2])+'*.*', 32, SearchRec(Temp4));  { Start the directory search. }
  while (DosStatus=0) and (LastKey<>27) do begin
    inc(PhonNum3);
    inc(CallTotal3, Total8);
    WriteAt(12, 4, PadRight(Temp3, 12));
    WriteAt(56, 4, NumberField(PhonNum3, 3));
    WriteAt(64, 4, NumberField(CallTotal3 div 1024, 7));
    Val4 := UpperXferWinMail(Temp3);
    if Val4<>0 then begin
      Temp := fexpand(ExtPBufBuffer[Val2])+Temp3;
      Temp2 := fexpand(SetuBuf4Buffer[Val4])+Temp3;
      if (Temp<>Temp2) and (FileAttrAssignFile(Temp, Temp2, CallNumValue)=0) then begin
        WriteAt(36, 4, PadRight(SetuBuf3Buffer[Val4], 12));
        WriteAt(2, 8, PadRight(copy(Temp, 1, 60), 60));
        WriteAt(2, 10, PadRight(copy(Temp2, 1, 60), 60));
        if Val6=Val9 then begin
          assign(ImpoArea5, Temp);
          rename(ImpoArea5, Temp2);
          FidoNum3 := ioresult;
          WriteAt(2, 12, PadRight(FormatDialogsError(FidoNum3), 40));
        end else begin
          FileFlag35 := 0;
          DialFlag20 := 0;
          FidoNum3 := 0;
          if RunDialogs(Temp, Temp2, Total8, 1)<>0 then begin
            assign(ImpoArea5, Temp);
            erase(ImpoArea5);
            FidoNum3 := ioresult;
          end;
          CloseWindow;
          WriteAt(2, 12, PadRight(FormatDialogsError(FidoNum3), 40));
        end;
      end else begin
        WriteAt(36, 4, 'Same as path');
      end;
    end else begin
      WriteAt(36, 4, 'Keep in path');
    end;
    findnext(SearchRec(Temp4));
  end;
  if Arg<>0 then begin
    WriteAt(30, 14, ' Press any key ');
    LastKey := ReadKeyCode;
  end else begin
    ScanMenuFmt(InfoFlag29 * 10);
  end;
  ScanWinPick2;
  CloseWindow;
end;
{ Report ext proto error. }
procedure ReportExtProtoError;
begin
  if (SetuFlag71<>0) and (RunExternalProgram('', SetuFlag71Text, 0, 0, 1)=0) then begin
    ShowErrorMessage('Error running after download program', 1);
  end;
end;
{ Report ext proto error. }
procedure ReportExtProtoError2;
begin
  if (SetuFlag72<>0) and (RunExternalProgram('', SetuFlag72Text, 0, 0, 1)=0) then begin
    ShowErrorMessage('Error running after upload program', 1);
  end;
end;
{ Start the directory search. }
procedure ExtProtoFindFileDownload2(Arg: byte);
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Val11: byte;
  Val12: byte absolute Val11;
begin
  Val2 := PhonNum3Value;
  Val4 := XferFlag21;
  if Val4=0 then begin
    Val4 := 1;
  end;
  ExtPTotal2 := 0;
  findfirst(ExpandEnv(ExtPBufBuffer[Val4])+'*.*', 32, SearchRec(ConfBuf9View));
  while DosStatus=0 do begin
    inc(ExtPTotal2, NodeTotal2);
    findnext(SearchRec(ConfBuf9View));
  end;
  if (Slot34[Arg].v<>0) and (Slot140[Val4].v<>0) then begin
    InfoArea198Value := 0;
    if ChangeDirectory(ExtPBufBuffer[Val4])=0 then begin
      ShowErrorMessage('Could not change to download directory', 1);
    end;
  end else begin
    InfoArea198 := ExtPBufBuffer[Val4];
  end;
  StartClock(5);                                                        { Mark the start of the interval. }
  ImpoFlag8 := 0;
  if (pos(':', Slot54[Arg].v)=0) and (pos('\', Slot54[Arg].v)=0) and (ExtPAreaValue<>0) then begin
    if pos(':', ExtPArea)=0 then begin
      ImpoFlag8Text := ProgFlagView+ExtPArea;
    end else begin
      ImpoFlag8Text := ExtPArea;
    end;
  end;
  UIFlag41 := 0;
  if (Slot56[Arg].v<>0) and (ShowTermUtil3(UIFlag41Text, 'Enter filename', 0)<>0) then begin
  end;
  if pos('.BAT', Slot54[Arg].v)=0 then begin
    Val12 := RunExternalProgram(ImpoFlag8Text+Slot54[Arg].v, Slot59[Arg].v+' '+InfoArea198+UIFlag41Text, 0, 0, 1);
  end else begin
    Val12 := RunExternalProgram(getenv('COMSPEC')+' /C '+ImpoFlag8Text+Slot54[Arg].v, ' '+Slot59[Arg].v+' '+
InfoArea198+UIFlag41Text, 0, 0, 1);
  end;
  if Val12<>0 then begin
    CallTotal4 := ElapsedSecs(5) - 2;
    ShowTermUtilTransfer(2);
    CallTotal5 := 0;
    findfirst(ExpandEnv(ExtPBufBuffer[Val4])+'*.*', 32, SearchRec(ConfBuf9View));
    while DosStatus=0 do begin
      inc(CallTotal5, NodeTotal2);
      findnext(SearchRec(ConfBuf9View));
    end;
    ExtPTotal2 := CallTotal5 - ExtPTotal2;
    if (ExtPTotal2<=0) or (CallTotal4<=1) then begin
      ShowErrorMessage('Nothing downloaded', 1);
    end else begin
      if (FidoFlag27<>0) and (KeysPosn<>(-1)) then begin
        inc(PLongAt237(DialTotalBuffer[KeysPosn])^.v, ExtPTotal2 div 1024);
      end;
      ShowTermUtil('External download complete ('+LongStr(ExtPTotal2 div 1024)+'k, cps: '+LongStr(ExtPTotal2 div
CallTotal4)+')');
      ImpoFlag8 := 0;
      if (DialTotal6 div 10)>0 then begin
        ImpoFlag8Text := ' ('+NumberField(((ExtPTotal2 div CallTotal4) * 100) div (DialTotal6 div 10), 3)+'%)';
      end;
      RunTermEng3('Download  : External      Size:'+NumberField(ExtPTotal2, 8)+' cps:'+NumberField(ExtPTotal2 div
  CallTotal4, 5)+
ExpandEnv(ImpoFlag8Text));
      ScanMenuFmt(200);
      ScanWinPick2;
      CloseWindow;
    end;
    TermEngClearBuffer;
    XferFlag := ProtFlag31;
    DrawXferWin(ProtFlag30);
    ReportExtProtoError;
    if XferFlag21=0 then begin
      ExtProtoFindFileDownload(0);
    end;
  end;
  PhonNum3 := Val2;
end;
{ Remove characters from the string. }
procedure FormatExtProtoUpload(Arg: TStr80; Arg2: longint; Arg3: longint);
begin
  if (KeysPosn<>(-1)) and (FidoFlag27<>0) then begin
    inc(PLongAt233(DialTotalBuffer[KeysPosn])^.v, Arg2 div 1024);
  end;
  if Arg3>1 then begin
    ExtPTotal := Arg2 div Arg3;
  end else begin
    ExtPTotal := 0;
  end;
  if (DialTotal6 div 10)>1 then begin
    ExtPFlagCount := (ExtPTotal * 100) div (DialTotal6 div 10);
  end else begin
    ExtPFlagCount := 1;
  end;
  if ExtPFlagCount>999 then begin
    ExtPFlagCount := 999;
  end;
  CallNum := TOctetView17(Arg).v;
  while (CallNum>0) and (not ((TDataFields(Arg).v[CallNum]) in [58, 92])) do begin
    dec(CallNum);
  end;
  delete(Arg, 1, CallNum);
  ImpoFlag8Text := 'Upload    : '+PadRight(Arg, 13)+' Size: '+LongStr(Arg2)+', '+LongStr(ExtPTotal)+' CPS, '+LongStr(
ExtPFlagCount)+'%';
  RunTermEng3(ExpandEnv(ImpoFlag8Text));
end;
{ Run ext proto. }
procedure RunExtProto;
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  { PageUp settings and help. }
  procedure ExtProtoReadBlockTransfer(Temp5: TStr79);
  begin
    WriteColourAt(30, ScreenRows - 1, TranFlag6, PadRight(ImpoFlag8Text, 50));
    UserFlag50 := SetuFlag9;
    CallTotal3 := 0;
    assign(ImpoArea5, ExpandEnv(Temp5));
    reset(ImpoArea5, 1);
    if ioresult=0 then begin
      {$I+}while ((byte(eof(ImpoArea5)))=0) and (LastKey<>27) do begin{$I-}
        {$I+}blockread(ImpoArea5, PhonFlag33, 4096, PhonNum3); {$I-}
        for CallNum := 1 to PhonNum3 do begin
          ImpoFlag6 := RegIFlag5Buffer[CallNum];
          if (Val2<>0) and (ImpoFlag6 in [0..8, 11..12, 14..32]) then begin
            ImpoFlag6 := 32;
          end;
          if ProtFlag12<>0 then begin
            ImpoFlag6 := ImpoFlag6 and 127;
          end;
          inc(CallTotal3, 1);
          if (CallTotal3 mod 100)=0 then begin
            if KeyReady<>0 then begin
              LastKey := ReadKeyCode;
            end;
            if LastKey=27 then begin
              ShowTermUtilTransfer(3);
              ShowErrorMessage('Transfer aborted', 1);
              LastKey := 27;
              {$I+}close(ImpoArea5); {$I-}
              exit;
            end;
            if (ProtFlag13<>0) and (TermEngCopyData(HostFlag39)<>0) and (HostFlag39=ProtFlag13) then begin
              ShowTermUtilTransfer(3);
              ShowErrorMessage('Transfer aborted by remote', 1);
              LastKey := 27;
              {$I+}close(ImpoArea5); {$I-}
              exit;
            end;
            UserFlag50 := TranFlag6;
            WriteNumberAt(8, ScreenRows - 1, CallTotal3);
            UserFlag50 := SetuFlag9;
          end;
          ImpoFlag8Text := chr(ImpoFlag6);
          if ImpoFlag6=13 then begin
            if ProtFlag18=1 then begin
              ImpoFlag8 := 0;
            end else begin
              if ProtFlag18=2 then begin
                ImpoFlag8Text := #13#10;
              end;
            end;
          end;
          if ImpoFlag6=10 then begin
            if ProtFlag19=1 then begin
              ImpoFlag8 := 0;
            end else begin
              if ProtFlag19=2 then begin
                ImpoFlag8Text := #13#10;
              end;
            end;
          end;
          if (ProtFlag16<>0) and ((ImpoFlag9=13) or (ImpoFlag9=10)) then begin
            WaitTicks(ProtFlag16 * 10);
          end;
          if ProtFlag15<>0 then begin
            if not (ImpoFlag6 in [10, 13]) then begin
              InfoArea198Value := 0;
            end else begin
              if (ImpoFlag8Text=#13) and (InfoArea198=#13#10) then begin
                ImpoFlag8Text := ' '#13;
              end else begin
                if (ImpoFlag6=13) and (InfoArea198Value=0) then begin
                  InfoArea198 := #13;
                  ImpoFlag6 := 0;
                end else begin
                  if (ImpoFlag6=10) and (InfoArea198=#13) then begin
                    InfoArea198 := #13#10;
                    ImpoFlag6 := 0;
                  end;
                end;
              end;
            end;
          end;
          for SetuNum4 := 1 to ImpoFlag8 do begin
            UIAddr2View(EngTotal, ImpoFlag8Buffer[SetuNum4]);
            if ProtFlag14<>0 then begin
              {$I+}write(output, TrimChars(chr(ImpoFlag8Buffer[SetuNum4]), [7])); {$I-}
            end;
          end;
          if ProtFlag17<>0 then begin
            WaitTicks(ProtFlag17 * 10);
          end;
        end;
      end;
      {$I+}close(ImpoArea5); {$I-}
    end else begin
      ShowErrorMessage('Could not open '+Temp5, 1);
    end;
  end;
begin
  if EngTotal<>0 then begin
    SetHelpTopic('TERMINAT.HLP', '^hPageUp^n');                         { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    XferFlag := ProtFlag31;
    if RunConfig5(ExtPFlag2, ' Select upload protocol ', 1)<>27 then begin
      if ConfFlagCount=0 then begin
        FileMgrClearBuffer(0);
      end;
      if (ConfFlagCount<>0) and (LastKey=27) then begin
        FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
      end else begin
        if (ConfFlagCount<>0) and (LastKey<>27) then begin
          case ExtPFlag2 of
            3: begin
              CallNum := ShowDialogs('ASCII transfer', 'Upload', 'Send/View', 3, 1);
              if CallNum=1 then begin
                RunXferWin4(EngTotal, 0, 8, 0, '');
              end else begin
                if CallNum=2 then begin
                  Val2 := ConfirmChoice('Strip characters below ASCII 32', 0, 1);
                  assign(PhonStream, ExpandEnv(ExtPArea2));
                  {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
                  OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, SetuFlag9, 6, 0, HostFlag27,
' ASCII transfer in progress, ESC to abort ');
                  ClearWindow;
                  WriteColourAt(1, ScreenRows - 1, TranFlag6, PadRight(' Char #        Sending file: ', 80));
                  InfoArea198 := #13#10;
                  LastKey := 0;
                  InitAscii(XferAddrValue, EngTotal);
                  POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
                  PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
                  SetNextFileFunc(XferAddr, @ApAbsPclSetStatus4);
                  SetFileList(XferAddr, ConfFlagCount);
                  FidoFlag25 := 0;
                  while (ApAbsPclSetStatus4(XferAddr, UIFlag41Text)<>0) and (LastKey<>27) do begin
                    ExtProtoReadBlockTransfer(UIFlag41Text);
                  end;
                  FreeApAscii2(XferAddrValue);
                  if LastKey<>27 then begin
                    ShowTermUtilTransfer(2);
                  end;
                  CloseWindow;
                  EngFlag11 := 0;
                end;
              end;
            end;
            1..10: begin
              case ExtPFlag2 of
                1: begin
                  FileFlag32 := 6;
                end;
                2: begin
                  FileFlag32 := 10;
                  PutString(EngTotalPtr, 'ZAP');
                end;
                4: begin
                  FileFlag32 := 0;
                end;
                5: begin
                  FileFlag32 := 2;
                end;
                6: begin
                  FileFlag32 := 3;
                end;
                7: begin
                  FileFlag32 := 4;
                end;
                8: begin
                  FileFlag32 := 5;
                end;
                9: begin
                  FileFlag32 := 7;
                end;
                10: begin
                  FileFlag32 := 9;
                end;
              end;
              RunXferWin4(EngTotal, 0, FileFlag32, 0, '');
            end;
            11..22: begin
              ImpoFlag8Text := Slot57[ExtPFlag2].v;
              ExtPTotal2 := 0;
              InitAscii(XferAddrValue, EngTotal);
              POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
              PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
              SetNextFileFunc(XferAddr, @ApAbsPclSetStatus4);
              SetFileList(XferAddr, ConfFlagCount);
              FidoFlag25 := 0;
              while ApAbsPclSetStatus4(XferAddr, UIFlag41Text)<>0 do begin
                UIFlag41Text := ExpandEnv(UIFlag41Text);
                if (FidoFlag25=0) and (Slot33[ExtPFlag2].v<>0) then begin
                  InfoArea198 := StrCaseCopyText5(UIFlag41Text);
                  if ChangeDirectory(InfoArea198)=0 then begin
                    ShowErrorMessage('Could not change to upload path', 1);
                  end;
                  FidoFlag25 := 1;
                end;
                findfirst(UIFlag41Text, 32, SearchRec(ConfBuf9View));   { Start the directory search. }
                if DosStatus=0 then begin
                  inc(ExtPTotal2, NodeTotal2);
                end;
                if (Slot33[ExtPFlag2].v<>0) and (InfoArea198=StrCaseCopyText5(UIFlag41Text)) and (((ImpoFlag8 + (length(
StrCaseCopyText3(UIFlag41Text)))) + 1)<255) then begin
                  ImpoFlag8Text := ImpoFlag8Text+' '+StrCaseCopyText3(UIFlag41Text);
                end else begin
                  if ((ImpoFlag8 + UIFlag41) + 1)<255 then begin
                    ImpoFlag8Text := ImpoFlag8Text+' '+UIFlag41Text;
                  end;
                end;
              end;
              FreeApAscii2(XferAddrValue);
              UIFlag41 := 0;
              if (GetStrUtil8([58, 92], Slot54[ExtPFlag2].v)=0) and (ExtPAreaValue<>0) then begin
                if pos(':', ExtPArea)=0 then begin
                  UIFlag41Text := ProgFlagView+ExtPArea;
                end else begin
                  UIFlag41Text := ExtPArea;
                end;
              end;
              StartClock(5);
              if pos('.BAT', Slot54[ExtPFlag2].v)=0 then begin
                Val4 := RunExternalProgram(UIFlag41Text+Slot54[ExtPFlag2].v, ImpoFlag8Text, 0, 0, 1);
              end else begin
                Val4 := RunExternalProgram(getenv('COMSPEC')+' /C '+UIFlag41Text+Slot54[ExtPFlag2].v, ImpoFlag8Text, 0, 0,
  1);
              end;
              if Val4<>0 then begin
                CallTotal4 := ElapsedSecs(5) - 3;
                if CallTotal4<=0 then begin
                  CallTotal4 := 1;
                end;
                if ((ExtPTotal2 div CallTotal4)<((DialTotal6 div 10) * 2)) and (CallTotal4>2) then begin
                  FormatExtProtoUpload('External', ExtPTotal2, CallTotal4);
                  ShowTermUtilTransfer(2);
                  ShowTermUtil('External upload complete ('+LongStr(ExtPTotal2 div 1024)+' Kb, CPS: '+LongStr(
ExtPTotal2 div CallTotal4)+')');
                  ScanMenuFmt(200);
                  ScanWinPick2;
                  CloseWindow;
                  DrawXferWin(ProtFlag30);
                end else begin
                  ShowErrorMessage('Nothing uploaded', 1);
                end;
                ReportExtProtoError2;
              end;
            end;
          end;
          FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
        end;
      end;
    end;
  end;
end;
{ PageDown settings and help. }
procedure ExtProtoAssignFileDownload;
begin
  if EngTotal<>0 then begin
    SetHelpTopic('TERMINAT.HLP', '^hPageDown^n');
    HelpBufPtr := @ShowContextHelp;
    XferFlag := ProtFlag31;
    if RunConfig5(ExtPFlag2, ' Select download protocol ', 0)<>27 then begin
      case ExtPFlag2 of
        3: begin
          if KeysFlag21<>0 then begin
            ShowErrorMessage('Quit chatmode first', 1);
          end else begin
            if ShowTermUtil3(ExtPArea2, ' Enter filename to recieve in ', 0)<>0 then begin
              CallNum := ShowDialogs('ASCII transfer', 'Download', 'Receive/view', 3, 1);
              if CallNum=1 then begin
                XferArea2 := ExtPArea2;
                RunXferWin4(EngTotal, 1, 8, 0, '');
              end else begin
                if CallNum=2 then begin
                  assign(PhonStream, ExpandEnv(ExtPArea2));
                  {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
                  if (TermUtilCreateFileCapture(PhonStreamValue, ExpandEnv(ExtPArea2)))<>0 then begin
                    {$I+}writeln(PhonStream, CentreText('ASCII download '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40));
  {$I-}
                    {$I+}writeln(PhonStream, RepeatChar(CallFlag3, 79)+#13#10); {$I-}
                    EngTotal3 := 0;
                    EngFlag28 := 1;
                    if KeysFlag24=0 then begin
                      TimeTermUtil4('Press ESC to stop ASCII download', 30, 1);
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        1..10: begin
          if (ExtPFlag2 in [4..6]) and (ShowTermUtil3(XferArea2, ' Enter filename to download ', 0)=0) then begin
            exit;
          end;
          case ExtPFlag2 of
            1: begin
              FileFlag32 := 6;
            end;
            2: begin
              FileFlag32 := 10;
            end;
            4: begin
              FileFlag32 := 0;
            end;
            5: begin
              FileFlag32 := 2;
            end;
            6: begin
              FileFlag32 := 3;
            end;
            7: begin
              FileFlag32 := 4;
            end;
            8: begin
              FileFlag32 := 5;
            end;
            9: begin
              FileFlag32 := 7;
            end;
            10: begin
              FileFlag32 := 9;
            end;
          end;
          RunXferWin4(EngTotal, 1, FileFlag32, 0, '');
        end;
        11..22: begin
          if (Slot56[ExtPFlag2].v<>0) and ((ShowTermUtil3(FidoFlag29View, ' Enter file(s) to download ', 0))<>0) then
  begin
          end;
          ExtProtoFindFileDownload2(ExtPFlag2);
        end;
      end;
    end;
  end;
end;
end.
