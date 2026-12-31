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
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  XferAddrValue: byte absolute XferAddr;
  XferAddrCount: longint absolute XferAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  Slot55: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf7;
  Slot57: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag6;
  Slot34: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag7;
  Slot35: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag8;
  Slot58: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf8;
  Slot60: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf9;
  Slot144: array[0..1] of record v: byte; f: array[1..46] of byte end absolute ExtPBuf;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  SetuBuf7Buffer: array[0..1] of TStr59 absolute SetuBuf7;
  SetuBuf8Buffer: array[0..1] of TStr59 absolute SetuBuf8;
  ExtPAreaValue: byte absolute ExtPArea;
  SetuFlag94Text: string absolute SetuFlag94;
  SetuFlag95Text: string absolute SetuFlag95;
  FidoStreamValue: byte absolute FidoStream;
  UIFlag39Buffer: array[0..1] of byte absolute UIFlag39;
  FileNum19Value: byte absolute FileNum19;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  InfoArea191Value: byte absolute InfoArea191;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  KeysFlag30View: TStr80 absolute KeysFlag30;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Window for Download manager. }
procedure ExtProtoFindFileDownload(Arg: byte);
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf190: array[1..78] of byte;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Temp: TStr79 absolute Val7;
  Buf191: array[1..78] of byte;
  Val8: byte;
  Val9: byte absolute Val8;
  Val10: byte;
  Temp2: TStr79 absolute Val10;
  Buf192: array[1..282] of byte;
  Temp3: string absolute Buf192;
  Buf193: array[1..4] of byte;
  Total8: longint absolute Buf193;
  Buf194: array[1..26] of byte;
  Temp4: TByteArray43 absolute Buf194;
begin
  OpenWindow(CentreCol - 38, 4, CentreCol + 38, 18, InfoFlag14, InfoFlag15, 3, 1, InfoFlag15, ' Download manager ');
  RunWindows4;
  WriteColourAt(2, 1, InfoFlag14, 'Current download directory');
  WriteAt(2, 4, 'Filename:               Wildcard:               Files:     Kb:');
  WriteAt(2, 7, 'Move:');
  WriteAt(2, 9, 'To:');
  WriteAt(2, 11, 'Result:');
  Val2 := XferFlag20;
  if Val2=0 then begin
    Val2 := 1;
  end;
  WriteColourAt(2, 2, InfoFlag15, copy(fexpand(ExtPBufBuffer[Val2]), 1, 55));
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
      Temp2 := fexpand(SetuBuf8Buffer[Val4])+Temp3;
      if (Temp<>Temp2) and (FileAttrAssignFile(Temp, Temp2, FileNum19Value)=0) then begin
        WriteAt(36, 4, PadRight(SetuBuf7Buffer[Val4], 12));
        WriteAt(2, 8, PadRight(copy(Temp, 1, 60), 60));
        WriteAt(2, 10, PadRight(copy(Temp2, 1, 60), 60));
        if Val6=Val9 then begin
          assign(ImpoArea5, Temp);
          rename(ImpoArea5, Temp2);
          FidoNum3 := ioresult;
          WriteAt(2, 12, PadRight(FormatDialogsError(FidoNum3), 40));
        end else begin
          FileFlag37 := 0;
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
    ScanMenuFmt(InfoFlag40 * 10);
  end;
  ScanWinPick2;
  CloseWindow;
end;
{ Report ext proto error. }
procedure ReportExtProtoError;
begin
  if (SetuFlag94<>0) and (RunExternalProgram('', SetuFlag94Text, 0, 0, 1)=0) then begin
    ShowErrorMessage('Error running after download program', 1);
  end;
end;
{ Report ext proto error. }
procedure ReportExtProtoError2;
begin
  if (SetuFlag95<>0) and (RunExternalProgram('', SetuFlag95Text, 0, 0, 1)=0) then begin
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
  Val4 := XferFlag20;
  if Val4=0 then begin
    Val4 := 1;
  end;
  ExtPTotal3 := 0;
  findfirst(ExpandEnv(ExtPBufBuffer[Val4])+'*.*', 32, SearchRec(ConfBuf9View));
  while DosStatus=0 do begin
    inc(ExtPTotal3, HostTotal);
    findnext(SearchRec(ConfBuf9View));
  end;
  if (Slot35[Arg].v<>0) and (Slot144[Val4].v<>0) then begin
    InfoArea191Value := 0;
    if ChangeDirectory(ExtPBufBuffer[Val4])=0 then begin
      ShowErrorMessage('Could not change to download directory', 1);
    end;
  end else begin
    InfoArea191 := ExtPBufBuffer[Val4];
  end;
  StartClock(5);                                                        { Mark the start of the interval. }
  ImpoFlag7 := 0;
  if (pos(':', Slot55[Arg].v)=0) and (pos('\', Slot55[Arg].v)=0) and (ExtPAreaValue<>0) then begin
    if pos(':', ExtPArea)=0 then begin
      ImpoFlag7Text := ProgFlagView+ExtPArea;
    end else begin
      ImpoFlag7Text := ExtPArea;
    end;
  end;
  UIFlag45 := 0;
  if (Slot57[Arg].v<>0) and (ShowTermUtil3(UIFlag45Text, 'Enter filename', 0)<>0) then begin
  end;
  if pos('.BAT', Slot55[Arg].v)=0 then begin
    Val12 := RunExternalProgram(ImpoFlag7Text+Slot55[Arg].v, Slot60[Arg].v+' '+InfoArea191+UIFlag45Text, 0, 0, 1);
  end else begin
    Val12 := RunExternalProgram(getenv('COMSPEC')+' /C '+ImpoFlag7Text+Slot55[Arg].v, ' '+Slot60[Arg].v+' '+
InfoArea191+UIFlag45Text, 0, 0, 1);
  end;
  if Val12<>0 then begin
    CallTotal4 := ElapsedSecs(5) - 2;
    ShowTermUtilTransfer(2);
    CallTotal5 := 0;
    findfirst(ExpandEnv(ExtPBufBuffer[Val4])+'*.*', 32, SearchRec(ConfBuf9View));
    while DosStatus=0 do begin
      inc(CallTotal5, HostTotal);
      findnext(SearchRec(ConfBuf9View));
    end;
    ExtPTotal3 := CallTotal5 - ExtPTotal3;
    if (ExtPTotal3<=0) or (CallTotal4<=1) then begin
      ShowErrorMessage('Nothing downloaded', 1);
    end else begin
      if (FidoFlag26<>0) and (KeysPosn<>(-1)) then begin
        inc(PLongAt237(DialTotalBuffer[KeysPosn])^.v, ExtPTotal3 div 1024);
      end;
      ShowTermUtil('External download complete ('+LongStr(ExtPTotal3 div 1024)+'k, cps: '+LongStr(ExtPTotal3 div
CallTotal4)+')');
      ImpoFlag7 := 0;
      if (DialTotal5 div 10)>0 then begin
        ImpoFlag7Text := ' ('+NumberField(((ExtPTotal3 div CallTotal4) * 100) div (DialTotal5 div 10), 3)+'%)';
      end;
      RunTermEng3('Download  : External      Size:'+NumberField(ExtPTotal3, 8)+' cps:'+NumberField(ExtPTotal3 div
  CallTotal4, 5)+
ExpandEnv(ImpoFlag7Text));
      ScanMenuFmt(200);
      ScanWinPick2;
      CloseWindow;
    end;
    TermEngClearBuffer;
    XferFlag := ProtFlag31;
    DrawXferWin(ProtFlag30);
    ReportExtProtoError;
    if XferFlag20=0 then begin
      ExtProtoFindFileDownload(0);
    end;
  end;
  PhonNum3 := Val2;
end;
{ Remove characters from the string. }
procedure FormatExtProtoUpload(Arg: TStr80; Arg2: longint; Arg3: longint);
begin
  if (KeysPosn<>(-1)) and (FidoFlag26<>0) then begin
    inc(PLongAt233(DialTotalBuffer[KeysPosn])^.v, Arg2 div 1024);
  end;
  if Arg3>1 then begin
    ExtPTotal2 := Arg2 div Arg3;
  end else begin
    ExtPTotal2 := 0;
  end;
  if (DialTotal5 div 10)>1 then begin
    ExtPTotal := (ExtPTotal2 * 100) div (DialTotal5 div 10);
  end else begin
    ExtPTotal := 1;
  end;
  if ExtPTotal>999 then begin
    ExtPTotal := 999;
  end;
  FileNum19 := TOctetView17(Arg).v;
  while (FileNum19>0) and (not ((TDataFields(Arg).v[FileNum19]) in [58, 92])) do begin
    dec(FileNum19);
  end;
  delete(Arg, 1, FileNum19);
  ImpoFlag7Text := 'Upload    : '+PadRight(Arg, 13)+' Size: '+LongStr(Arg2)+', '+LongStr(ExtPTotal2)+' CPS, '+LongStr(
ExtPTotal)+'%';
  RunTermEng3(ExpandEnv(ImpoFlag7Text));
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
    WriteColourAt(30, ScreenRows - 1, InfoFlag16, PadRight(ImpoFlag7Text, 50));
    UserFlag51 := SetuFlag30;
    CallTotal3 := 0;
    assign(ImpoArea5, ExpandEnv(Temp5));
    reset(ImpoArea5, 1);
    if ioresult=0 then begin
      {$I+}while ((byte(eof(ImpoArea5)))=0) and (LastKey<>27) do begin{$I-}
        {$I+}blockread(ImpoArea5, UIFlag40, 4096, PhonNum3); {$I-}
        for FileNum19 := 1 to PhonNum3 do begin
          ImpoFlag6 := UIFlag39Buffer[FileNum19];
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
            if (ProtFlag13<>0) and (TermEngCopyData(HostFlag6)<>0) and (HostFlag6=ProtFlag13) then begin
              ShowTermUtilTransfer(3);
              ShowErrorMessage('Transfer aborted by remote', 1);
              LastKey := 27;
              {$I+}close(ImpoArea5); {$I-}
              exit;
            end;
            UserFlag51 := InfoFlag16;
            WriteNumberAt(8, ScreenRows - 1, CallTotal3);
            UserFlag51 := SetuFlag30;
          end;
          ImpoFlag7Text := chr(ImpoFlag6);
          if ImpoFlag6=13 then begin
            if ProtFlag18=1 then begin
              ImpoFlag7 := 0;
            end else begin
              if ProtFlag18=2 then begin
                ImpoFlag7Text := #13#10;
              end;
            end;
          end;
          if ImpoFlag6=10 then begin
            if ProtFlag19=1 then begin
              ImpoFlag7 := 0;
            end else begin
              if ProtFlag19=2 then begin
                ImpoFlag7Text := #13#10;
              end;
            end;
          end;
          if (ProtFlag16<>0) and ((FidoFlag24=13) or (FidoFlag24=10)) then begin
            WaitTicks(ProtFlag16 * 10);
          end;
          if ProtFlag15<>0 then begin
            if not (ImpoFlag6 in [10, 13]) then begin
              InfoArea191Value := 0;
            end else begin
              if (ImpoFlag7Text=#13) and (InfoArea191=#13#10) then begin
                ImpoFlag7Text := ' '#13;
              end else begin
                if (ImpoFlag6=13) and (InfoArea191Value=0) then begin
                  InfoArea191 := #13;
                  ImpoFlag6 := 0;
                end else begin
                  if (ImpoFlag6=10) and (InfoArea191=#13) then begin
                    InfoArea191 := #13#10;
                    ImpoFlag6 := 0;
                  end;
                end;
              end;
            end;
          end;
          for SetuNum5 := 1 to ImpoFlag7 do begin
            UIAddr2View(EngTotal, ImpoFlag7Buffer[SetuNum5]);
            if ProtFlag14<>0 then begin
              {$I+}write(output, TrimChars(chr(ImpoFlag7Buffer[SetuNum5]), [7])); {$I-}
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
    if RunConfig5(ExtPFlag, ' Select upload protocol ', 1)<>27 then begin
      if ConfFlagCount=0 then begin
        FileMgrClearBuffer(0);
      end;
      if (ConfFlagCount<>0) and (LastKey=27) then begin
        FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
      end else begin
        if (ConfFlagCount<>0) and (LastKey<>27) then begin
          case ExtPFlag of
            3: begin
              FileNum19 := ShowDialogs('ASCII transfer', 'Upload', 'Send/View', 3, 1);
              if FileNum19=1 then begin
                RunXferWin4(EngTotal, 0, 8, 0, '');
              end else begin
                if FileNum19=2 then begin
                  Val2 := ConfirmChoice('Strip characters below ASCII 32', 0, 1);
                  assign(FidoStream, ExpandEnv(ExtPArea2));
                  {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
                  OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag30, 6, 0, SetuFlag32,
' ASCII transfer in progress, ESC to abort ');
                  ClearWindow;
                  WriteColourAt(1, ScreenRows - 1, InfoFlag16, PadRight(' Char #        Sending file: ', 80));
                  InfoArea191 := #13#10;
                  LastKey := 0;
                  InitAscii(XferAddrValue, EngTotal);
                  POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
                  PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
                  SetNextFileFunc(XferAddr, @ApAbsPclSetStatus4);
                  SetFileList(XferAddr, ConfFlagCount);
                  FidoFlag23 := 0;
                  while (ApAbsPclSetStatus4(XferAddr, UIFlag45Text)<>0) and (LastKey<>27) do begin
                    ExtProtoReadBlockTransfer(UIFlag45Text);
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
              case ExtPFlag of
                1: begin
                  PhonFlag40 := 6;
                end;
                2: begin
                  PhonFlag40 := 10;
                  PutString(EngTotalPtr, 'ZAP');
                end;
                4: begin
                  PhonFlag40 := 0;
                end;
                5: begin
                  PhonFlag40 := 2;
                end;
                6: begin
                  PhonFlag40 := 3;
                end;
                7: begin
                  PhonFlag40 := 4;
                end;
                8: begin
                  PhonFlag40 := 5;
                end;
                9: begin
                  PhonFlag40 := 7;
                end;
                10: begin
                  PhonFlag40 := 9;
                end;
              end;
              RunXferWin4(EngTotal, 0, PhonFlag40, 0, '');
            end;
            11..22: begin
              ImpoFlag7Text := Slot58[ExtPFlag].v;
              ExtPTotal3 := 0;
              InitAscii(XferAddrValue, EngTotal);
              POctetAt249(PLongAt0(XferAddrCount)^)^.v := 1;
              PWordAt254(PLongAt0(XferAddrCount)^)^.v := 0;
              SetNextFileFunc(XferAddr, @ApAbsPclSetStatus4);
              SetFileList(XferAddr, ConfFlagCount);
              FidoFlag23 := 0;
              while ApAbsPclSetStatus4(XferAddr, UIFlag45Text)<>0 do begin
                UIFlag45Text := ExpandEnv(UIFlag45Text);
                if (FidoFlag23=0) and (Slot34[ExtPFlag].v<>0) then begin
                  InfoArea191 := StrCaseCopyText5(UIFlag45Text);
                  if ChangeDirectory(InfoArea191)=0 then begin
                    ShowErrorMessage('Could not change to upload path', 1);
                  end;
                  FidoFlag23 := 1;
                end;
                findfirst(UIFlag45Text, 32, SearchRec(ConfBuf9View));   { Start the directory search. }
                if DosStatus=0 then begin
                  inc(ExtPTotal3, HostTotal);
                end;
                if (Slot34[ExtPFlag].v<>0) and (InfoArea191=StrCaseCopyText5(UIFlag45Text)) and (((ImpoFlag7 + (length(
StrCaseCopyText3(UIFlag45Text)))) + 1)<255) then begin
                  ImpoFlag7Text := ImpoFlag7Text+' '+StrCaseCopyText3(UIFlag45Text);
                end else begin
                  if ((ImpoFlag7 + UIFlag45) + 1)<255 then begin
                    ImpoFlag7Text := ImpoFlag7Text+' '+UIFlag45Text;
                  end;
                end;
              end;
              FreeApAscii2(XferAddrValue);
              UIFlag45 := 0;
              if (GetStrUtil8([58, 92], Slot55[ExtPFlag].v)=0) and (ExtPAreaValue<>0) then begin
                if pos(':', ExtPArea)=0 then begin
                  UIFlag45Text := ProgFlagView+ExtPArea;
                end else begin
                  UIFlag45Text := ExtPArea;
                end;
              end;
              StartClock(5);
              if pos('.BAT', Slot55[ExtPFlag].v)=0 then begin
                Val4 := RunExternalProgram(UIFlag45Text+Slot55[ExtPFlag].v, ImpoFlag7Text, 0, 0, 1);
              end else begin
                Val4 := RunExternalProgram(getenv('COMSPEC')+' /C '+UIFlag45Text+Slot55[ExtPFlag].v, ImpoFlag7Text, 0, 0,
  1);
              end;
              if Val4<>0 then begin
                CallTotal4 := ElapsedSecs(5) - 3;
                if CallTotal4<=0 then begin
                  CallTotal4 := 1;
                end;
                if ((ExtPTotal3 div CallTotal4)<((DialTotal5 div 10) * 2)) and (CallTotal4>2) then begin
                  FormatExtProtoUpload('External', ExtPTotal3, CallTotal4);
                  ShowTermUtilTransfer(2);
                  ShowTermUtil('External upload complete ('+LongStr(ExtPTotal3 div 1024)+' Kb, CPS: '+LongStr(
ExtPTotal3 div CallTotal4)+')');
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
    if RunConfig5(ExtPFlag, ' Select download protocol ', 0)<>27 then begin
      case ExtPFlag of
        3: begin
          if KeysFlag22<>0 then begin
            ShowErrorMessage('Quit chatmode first', 1);
          end else begin
            if ShowTermUtil3(ExtPArea2, ' Enter filename to recieve in ', 0)<>0 then begin
              FileNum19 := ShowDialogs('ASCII transfer', 'Download', 'Receive/view', 3, 1);
              if FileNum19=1 then begin
                XferArea2 := ExtPArea2;
                RunXferWin4(EngTotal, 1, 8, 0, '');
              end else begin
                if FileNum19=2 then begin
                  assign(FidoStream, ExpandEnv(ExtPArea2));
                  {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
                  if TermUtilCreateFileCapture(FidoStreamValue)<>0 then begin
                    {$I+}writeln(FidoStream, CentreText('ASCII download '+MenuFmtReadDate+' '+MenuFmtReadTime2, 40));
  {$I-}
                    {$I+}writeln(FidoStream, RepeatChar(CallFlag2, 79)+#13#10); {$I-}
                    EngTotal3 := 0;
                    EngFlag29 := 1;
                    if KeysFlag25=0 then begin
                      TimeTermUtil4('Press ESC to stop ASCII download', 30, 1);
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        1..10: begin
          if (ExtPFlag in [4..6]) and (ShowTermUtil3(XferArea2, ' Enter filename to download ', 0)=0) then begin
            exit;
          end;
          case ExtPFlag of
            1: begin
              PhonFlag40 := 6;
            end;
            2: begin
              PhonFlag40 := 10;
            end;
            4: begin
              PhonFlag40 := 0;
            end;
            5: begin
              PhonFlag40 := 2;
            end;
            6: begin
              PhonFlag40 := 3;
            end;
            7: begin
              PhonFlag40 := 4;
            end;
            8: begin
              PhonFlag40 := 5;
            end;
            9: begin
              PhonFlag40 := 7;
            end;
            10: begin
              PhonFlag40 := 9;
            end;
          end;
          RunXferWin4(EngTotal, 1, PhonFlag40, 0, '');
        end;
        11..22: begin
          if (Slot57[ExtPFlag].v<>0) and ((ShowTermUtil3(KeysFlag30View, ' Enter file(s) to download ', 0))<>0) then begin
          end;
          ExtProtoFindFileDownload2(ExtPFlag);
        end;
      end;
    end;
  end;
end;
end.
