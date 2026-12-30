{ Terminal keyboard commands. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermKeys;
interface
uses TTypes;
procedure HandleTerminalKeys;
procedure StartSession;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUI, SetupGen, Startup, DialLog, ScriptUI,
  CdPlayer, EmsiReq, TermUtil, FidoMail, FileTags, FaxRecv, Iemsi, SmartPad, PhoneBk, TermEng, TermEmul, SoundQ, ExtProto,
  FileMgr, XferWin, ApCom, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, HexTools, OpCrt;
var
  AllCharsView: ZSet absolute AllChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  SessionKeysView: TStr80 absolute SessionKeys;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  KeysFlag11Text: string absolute KeysFlag11;
  EntrBufBuffer: array[0..1] of TStr20 absolute EntrBuf;
  EntrBuf3Buffer: array[0..1] of TStr40 absolute EntrBuf3;
  MainFlag7Word: word absolute MainFlag7;
  Slot104: array[0..1] of record v: byte; f: array[1..65] of byte end absolute SetuBuf6;
  SetuBuf6Buffer: array[0..1] of TStr65 absolute SetuBuf6;
  Slot13: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf5;
  Slot15: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ConfFlag31;
  Slot62: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag11;
  Slot63: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtBuf10;
  Slot65: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf10;
  InfoBuf8Buffer: array[0..1] of TStr28 absolute InfoBuf8;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  Slot26: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot105: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf7;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag78View: TStr40 absolute InfoFlag78;
  Slot28: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag23;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  FileNum19Value: byte absolute FileNum19;
  SetuNum5Value: byte absolute SetuNum5;
  PhonNum3Value: byte absolute PhonNum3;
  EmsiFlag5Word: word absolute EmsiFlag5;
  DialNum11Value: byte absolute DialNum11;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  Slot106: array[0..1] of record v: byte; f: array[1..79] of byte end absolute HostBuf3;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  KeysAddrView: TCallBack6 absolute KeysAddr;
{ Dispatch the keyboard commands during a call. }
procedure HandleTerminalKeys;
begin
  RunTermEng6(DialFlag17, DialFlag18);
  DialFlag7 := GetApCom3(EngTotal);
  if (KeysFlag19=0) and (DialFlag7<>0) then begin
    KeysFlag24 := KeysFlag18;
    KeysFlag28 := 0;
    KeysFlag12 := SetuFlag48;
    KeysFlag13 := SetuFlag50;
    KeysFlag19 := 1;
    if KeysPosn>=0 then begin
      if KeysPosn=0 then begin
        RunTermEng3('Manual   : '+PText255At2(DialTotalBuffer[KeysPosn])^.v+', '+PText255At33(
  DialTotalBuffer[KeysPosn])^.v);
      end else begin
        RunTermEng3('Phonebook: '+PText255At2(DialTotalBuffer[KeysPosn])^.v+', '+PText255At33(
  DialTotalBuffer[KeysPosn])^.v);
      end;
      RunTermEng3('Connected with '+NumberField(DialTotal5, 6)+' baud '+LongStr(ConfFlag34)+chr(ConfFlag36)+LongStr(
ConfFlag35));
    end else begin
      RunTermEng3('Got carrier manually');
    end;
    StartClock(1);
  end;
  if (KeysFlag19<>0) and (DialFlag7=0) then begin
    RunTermEng3('Offline'#13#10);
    ReportDialogsCarrier(0);
    if LastKey=65264 then begin
      ReportPhoneBkMemory(-1);
    end;
  end;
  if (SetuFlag53<>0) and (GetMouseDrv<>0) and (KeysFlag21=0) then begin
    DialFlag4 := 0;
    KeysNum := GetMouseDrv2;
    if ((KeysNum=61184) or (KeysNum=60928)) and (MouseKeys=ScreenRows) and (SetuFlag2=ScreenCols) then begin
      KeysNum := ShowDialogsMenu;
    end else begin
      if (KeysNum=61184) or ((KeysNum=60928) and (MouseKeys<>ScreenRows)) then begin
        if KeysNum=61184 then begin
          HostFlag6 := 13;
        end else begin
          HostFlag6 := 32;
        end;
        FileNum19 := MouseCol;
        PhonFlag40 := FileNum19Value;
        EmsiFlag5Word := FileNum19;
        SetuNum5 := MouseRow;
        RunMouseDrv16;
        for PhonNum3 := 1 to ScreenCols do begin
          ImpoFlag7Buffer[PhonNum3] := ReadCellAttr(PhonNum3Value, SetuNum5Value);
        end;
        RunMouseDrv15;
        while (MouseRelease(1, PhonNum3Value, SetuFlag2, MouseKeys)=0) and (MouseRelease(2, PhonNum3Value, SetuFlag2,
  MouseKeys)=0) do begin
          if MouseCol<>EmsiFlag5Word then begin
            RunMouseDrv16;
            PhonFlag40 := FileNum19Value;
            KeysFlag20 := MouseCol;
            EmsiFlag5Word := KeysFlag20;
            if KeysFlag20<PhonFlag40 then begin
              DialNum11 := PhonFlag40;
              PhonFlag40 := KeysFlag20;
              KeysFlag20 := DialNum11Value;
            end;
            for PhonNum3 := 1 to ScreenCols do begin
              PutCellAttr(PhonNum3Value, SetuNum5Value, ImpoFlag7Buffer[PhonNum3]);
            end;
            ColourRect(PhonFlag40, SetuNum5Value, KeysFlag20, SetuNum5Value, SetuFlag36);
          end;
        end;
        RunMouseDrv16;
        for PhonNum3 := 1 to ScreenCols do begin
          PutCellAttr(PhonNum3Value, SetuNum5Value, ImpoFlag7Buffer[PhonNum3]);
        end;
        RunMouseDrv15;
        if FileNum19<>EmsiFlag5Word then begin
          ImpoFlag7 := 0;
          for PhonNum3 := PhonFlag40 to KeysFlag20 do begin
            ImpoFlag7Text := ImpoFlag7Text+chr(ReadCellChar(PhonNum3Value, SetuNum5Value));
          end;
          UpperTermEngDial(ImpoFlag7Text, 0);
          WinPickCopyText(ImpoFlag7Text);
        end else begin
          if (KeysFlag25<>0) and (ScreenRows=SetuNum5) and ((((word(ScreenCols) - 80) shr 1) + 4)=FileNum19) and (
  KeysFlag8=1) then
begin
            if KeyPalette=65 then begin
              SessionKeysView := LowerString(SessionKeysView);
              KeysFlag9 := 24;
            end else begin
              SessionKeysView := UpperString(SessionKeysView);
              KeysFlag9 := 25;
            end;
            RunTermEng6(DialFlag17, DialFlag18);
          end else begin
            if (KeysFlag25<>0) and (ScreenRows=SetuNum5) and (KeysFlag8<>0) then begin
              UIAddr2View(EngTotal, ReadCellChar(FileNum19Value, SetuNum5Value));
            end else begin
              ImpoFlag6 := ReadCellChar(FileNum19Value, SetuNum5Value);
              if ImpoFlag6<>32 then begin
                UIAddr2View(EngTotal, ImpoFlag6);
              end else begin
                PhonFlag40 := FileNum19Value;
                KeysFlag20 := PhonFlag40;
                while (ReadCellChar(PhonFlag40, SetuNum5Value)=32) and (PhonFlag40<81) do begin
                  inc(PhonFlag40);
                end;
                while (ReadCellChar(KeysFlag20, SetuNum5Value)=32) and (KeysFlag20>0) do begin
                  dec(KeysFlag20);
                end;
                if (KeysFlag20=0) and (PhonFlag40>ScreenCols) then begin
                  UIAddr2View(EngTotal, HostFlag6);
                end else begin
                  if KeysFlag20=0 then begin
                    UIAddr2View(EngTotal, ReadCellChar(PhonFlag40, SetuNum5Value));
                  end else begin
                    if PhonFlag40>ScreenCols then begin
                      UIAddr2View(EngTotal, ReadCellChar(KeysFlag20, SetuNum5Value));
                    end else begin
                      if (PhonFlag40 - FileNum19)<(FileNum19 - KeysFlag20) then begin
                        UIAddr2View(EngTotal, ReadCellChar(PhonFlag40, SetuNum5Value));
                      end else begin
                        UIAddr2View(EngTotal, ReadCellChar(KeysFlag20, SetuNum5Value));
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end else begin
        if (KeysNum=60928) and (KeysFlag25<>0) and (MouseKeys=ScreenRows) then begin
          inc(KeysFlag8);
          if KeysFlag8>3 then begin
            KeysFlag8 := 0;
          end;
          RunTermEng6(DialFlag17, DialFlag18);
          while MouseRelease(2, PhonNum3Value, SetuFlag2, MouseKeys)=0 do begin
            RunTaskEnv2;
          end;
        end;
      end;
    end;
    DialFlag4 := 1;
  end;
  if (KeyReady<>0) or (KeysNum<>0) then begin
    SetHelpTopic('TERMINAT.HLP', '');                                   { Select help for this screen. }
    RunMouseDrv16;
    StartClock(6);
    while (KeyReady<>0) or (KeysNum<>0) do begin
      if KeyReady<>0 then begin
        KeysFlag5 := 0;
        KeysFlag3 := 0;
        LastKey := ReadKeyCode;
        KeysFlag3 := 1;
        KeysFlag5 := 1;
      end;
      if KeysFlag21=0 then begin
        if EngFlag29<>0 then begin
          if LastKey=27 then begin
            close(FidoStream);
            FidoNum3 := ioresult;
            ShowTermUtilTransfer(2);
            ShowErrorMessage('ASCII download complete', 1);
            EngFlag29 := 0;
          end else begin
            if LastKey>=256 then begin
              ShowErrorMessage('Press ESC to stop ASCII download first', 1);
            end;
          end;
        end;
        FidoFlag23 := 0;
        if (LastKey=328) and (GetWinPick4<>0) then begin
          RunTermUI2;
          FidoFlag23 := 1;
        end else begin
          if KeysNum<>0 then begin
            LastKey := KeysNum;
            KeysNum := 0;
          end else begin
            FidoFlag23 := GetTermEngUpload;
          end;
        end;
        if FidoFlag23=0 then begin
          case LastKey of
            0..255: begin
              if (EngFlag24<>0) and (SetuFlag83<>0) and (LastKey<256) then begin
                {$I+}write(UIStream, '['+chr(WinPFlag8)+','+HexOctet(WinPFlag8)+']'); {$I-}
              end;
              if KeysFlag22=0 then begin
                EngFlag16 := 1;
                SetTermEng8(LastKey, 1);
                if EngFlag34<>0 then begin
                  PositionTermEng4(WinPFlag8);
                end;
              end else begin
                PositionTermEng3(WinPFlag8);
              end;
            end;
            315..324, 389, 390: begin
              if LastKey>=389 then begin
                dec(LastKey, 64);
              end;
              KeysFlag14 := 1;
              UpperTermEngDial(EntrBufBuffer[LastKey - 298], 0);
              KeysFlag14 := 0;
            end;
            340..349, 391, 392: begin
              if LastKey>=391 then begin
                dec(LastKey, 41);
              end;
              KeysFlag14 := 1;
              UpperTermEngDial(EntrBufBuffer[LastKey - 301], 0);
              KeysFlag14 := 0;
            end;
            350..359, 393, 394: begin
              if LastKey>=393 then begin
                dec(LastKey, 33);
              end;
              if (GetWinPick4<>0) or (KeysFlag4<>0) then begin
                KeysFlag4 := 0;
                if UpperString(SetuBuf6Buffer[LastKey - 349])='@HELP' then begin
                  ShowContextHelp;
                end else begin
                  for FileNum19 := 1 to 10 do begin
                    Slot106[FileNum19].v := 0;
                  end;
                  KeysFlag30 := 0;
                  if (Slot104[LastKey - 349].v)<>0 then begin
                    RunExternalProgram('', SetuBuf6Buffer[LastKey - 349], 0, 0, 1);
                  end;
                end;
              end else begin
                UpperTermEngDial(EntrBuf3Buffer[LastKey - 349], 0);
              end;
            end;
            272: begin
              if EmsiFlag7=0 then begin
                ShowErrorMessage('Autologon is not in use right now', 1);
              end else begin
                EmsiFlag7 := 0;
                KeysFlag24 := 0;
                ShowErrorMessage('Autologon has been disabled', 1);
              end;
            end;
            273: begin
              RunTermUI;
            end;
            274: begin
              EngFlag34 := byte(EngFlag34=0);
              ShowErrorMessage('Local echo '+OnOff(EngFlag34), 1);
            end;
            275: begin
              ShowConfigDownload(XferFlag20);
            end;
            276: begin
              ShowConfigTerminal(StarFlag22, 1, 0);
              TermUtilAssignFile4(InfoBuf8Buffer[StarFlag22]);
              LastKey := 0;
            end;
            277: begin
              if KeysFlag22<>0 then begin
                if Slot28[KeysFlag17].v<>0 then begin
                  PutString(EngTotalPtr, '**EMSI_TCH3C60'#13);
                end;
                ShowTermUIScreen(0);
              end else begin
                ShowTermUIScreen(1);
              end;
            end;
            278: begin
              RunTermUI4;
            end;
            279: begin
              RunTermUI3(EmulFlag15, EmulFlag16);
            end;
            280: begin
              ShowSetupGen2;
            end;
            281: begin
              ShowConfigDevice2;
            end;
            286: begin
              RunSmartPad4;
            end;
            287: begin
              if (KeysPosn<>(-1)) and (FidoFlag26<>0) and ((POctetAt78(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
                UpperTermEngDial(PText255At78(DialTotalBuffer[KeysPosn])^.v+#13, 0);
                TimeTermUtil4('Password from phonebook send', 7, 1);
              end else begin
                if (KeysPosn<>(-1)) and (FidoFlag26<>0) and ((POctetAt78(DialTotalBuffer[KeysPosn])^.v)=0) then begin
                  FileNum19 := 0;
                  if Slot105[KeysFlag17].v<>0 then begin
                    FileNum19 := ShowDialogs('Enter password for   : '+PText255At2(DialTotalBuffer[KeysPosn])^.v,
'Enter password and send', 'Send default user password', 0, 1);
                  end else begin
                    if ConfirmChoice('No password defined enter new ?', 0, 1)<>0 then begin
                      FileNum19 := 1;
                    end;
                  end;
                  if FileNum19=1 then begin
                    UserFlag2 := 1;
                    SetDialogsPassword(POctetAt78(DialTotalBuffer[KeysPosn])^.v);
                    repeat
                      SetuNum5 := ShowTermUtil2(POctetAt78(DialTotalBuffer[KeysPosn])^.v, 'Enter password', 24,
  AllCharsView);
                    until (SetuNum5=27) or ((DialogsAllocBufferPassword(POctetAt78(DialTotalBuffer[KeysPosn])^.v,
  24))<>0);
                    UserFlag2 := 0;
                    if SetuNum5=13 then begin
                      UpperTermEngDial(PText255At78(DialTotalBuffer[KeysPosn])^.v+#13, 0);
                      TimeTermUtil4('Password from phonebook send', 7, 1);
                    end;
                  end else begin
                    if FileNum19=2 then begin
                      UpperTermEngDial(UserBuf7Buffer[KeysFlag17]+#13, 0);
                      TimeTermUtil4('Default password send', 7, 1);
                    end;
                  end;
                end else begin
                  if Slot105[KeysFlag17].v<>0 then begin
                    UpperTermEngDial(UserBuf7Buffer[KeysFlag17]+#13, 0);
                    TimeTermUtil4('Default password send', 7, 1);
                  end else begin
                    ShowErrorMessage('No default password defined', 1);
                  end;
                end;
              end;
            end;
            288: begin
              ReportPhoneBkMemory(-1);
            end;
            289: begin
              FileMgrClearBuffer(1);
            end;
            290: begin
              if GetWinPick4<>0 then begin
                RunDialLog4;
              end else begin
                ReportScriptUIMenu;
              end;
            end;
            291: begin
              FidoFlag23 := 1;
              if SetuFlag57<>0 then begin
                FidoFlag23 := ConfirmChoice('Are you sure you want to hang-up', 0, 1);
              end;
              if FidoFlag23<>0 then begin
                ShowTermUtil('Terminating call');
                ReportDialogsCarrier2(0);
                CloseWindow;
                RunTermEng3('Manual hangup');
                ScanWinPick2;
              end;
            end;
            292: begin
              ShellInDirectory(SetuArea3);
            end;
            293: begin
              ShowDialogs4;
            end;
            294: begin
              TermUtilAssignFileCapture(1);
            end;
            300: begin
              TermUIAssignFileSend;
            end;
            302: begin
              if KeysFlag22=0 then begin
                PositionTermUtil5;
              end;
            end;
            303: begin
              KeysNum := ShowDialogsMenu;
            end;
            304: begin
              RunTermUI2;
            end;
            305: begin
              UpperTermEngDial(UserBuf5Buffer[KeysFlag17]+#13, 0);
              TimeTermUtil4('Active username send ('+UserBuf5Buffer[KeysFlag17]+')', 7, 1);
            end;
            306: begin
              RunTermUI6;
            end;
            340..349: begin
            end;
            360: begin
              inc(KeysFlag12);
              if KeysFlag12>4 then begin
                KeysFlag12 := 1;
              end;
            end;
            361: begin
              inc(KeysFlag13);
              if KeysFlag13>6 then begin
                KeysFlag13 := 1;
              end;
            end;
            362: begin
              KeysFlag29 := 1;
            end;
            363: begin
              IemsiUnpackDateSession(0);
            end;
            364: begin
              ShowFileTagsScreen;
            end;
            365: begin
              RunFileTags5(0);
            end;
            366: begin
              RunFidoMail6(0, '', 0);
            end;
            367: begin
              RunDialLog3;
            end;
            368: begin
              TermUIAssignFileSend2;
            end;
            369: begin
              ShowCdPlayerTime;
            end;
            395: begin
              if ReportDialogsEditor('')<>0 then begin
              end;
            end;
            396: begin
              FaxRecvAllocBufferFile;
            end;
            373: begin
              ShowTermUtil('Sending Break');
              KeysAddrView(EngTotal);
              CloseWindow;
            end;
            376: begin
              EngFlag23 := byte(EngFlag23=0);
              if EngFlag23<>0 then begin
                KeysFlag := KeysFlag or 1;
              end else begin
                KeysFlag := KeysFlag and 254;
              end;
              ShowErrorMessage('Sound '+UpperString(OnOff(EngFlag23)), 1);
            end;
            377: begin
              if GetSoundQ<>0 then begin
                SetSoundQ2;
                ShowErrorMessage('Music buffer has been flushed', 1);
              end else begin
                KeysFlag2 := byte(KeysFlag2=0);
                if KeysFlag2<>0 then begin
                  KeysFlag := KeysFlag or 2;
                end else begin
                  KeysFlag := KeysFlag and 253;
                end;
                ShowErrorMessage('ANSI music '+UpperString(OnOff(KeysFlag2)), 1);
              end;
            end;
            378: begin
              KeysFlag25 := byte(KeysFlag25=0);
              FidoFlag23 := KeysFlag25;
              SetDialogs4;
              KeysFlag25 := FidoFlag23;
            end;
            379: begin
              EngFlag33 := byte(EngFlag33=0);
              ShowErrorMessage('Logfile '+UpperString(OnOff(EngFlag33)), 1);
            end;
            380: begin
              KeysFlag26 := byte(KeysFlag26=0);
              ShowErrorMessage('Add linefeeds '+UpperString(OnOff(KeysFlag26)), 1);
            end;
            381: begin
              KeysFlag18 := byte(KeysFlag18=0);
              KeysFlag24 := KeysFlag18;
              ShowErrorMessage('IEMSI '+UpperString(OnOff(KeysFlag18)), 1);
            end;
            382: begin
              EngFlag30 := byte(EngFlag30=0);
              SetuFlag71 := EngFlag30;
              ShowErrorMessage('Change statusline (Ctrl) '+UpperString(OnOff(SetuFlag71)), 1);
            end;
            383: begin
              EngFlag31 := byte(EngFlag31=0);
              SetuFlag72 := EngFlag31;
              ShowErrorMessage('Change statusline (Alt) '+UpperString(OnOff(SetuFlag72)), 1);
            end;
            384: begin
              EngFlag32 := byte(EngFlag32=0);
              SetuFlag73 := EngFlag32;
              ShowErrorMessage('Change statusline (Ctrl+Shift) '+UpperString(OnOff(SetuFlag73)), 1);
            end;
            385: begin
              KeysFlag23 := byte(KeysFlag23=0);
              ShowErrorMessage('Auto open capture  '+UpperString(OnOff(KeysFlag23)), 1);
            end;
            387: begin
              SetTermUI;
            end;
          end;
        end;
      end else begin
        SetTermEng8(LastKey, 0);
      end;
    end;
    StartClock(6);                                                      { Mark the start of the interval. }
    if SetuFlag53<>0 then begin
      RunMouseDrv15;
    end;
  end;
  if (KeysFlag21=0) and (GetWinPick7<>0) then begin
    KeysFlag21 := 1;
    DialFlag3 := 1;
    if KeysFlag22<>0 then begin
      ShowTermUIScreen(0);
    end;
    DialFlag19 := KeysFlag25;
    SetTermEng(0);
    if (ScreenRows=25) and (KeysFlag25<>0) then begin
      KeysFlag25 := 0;
      SetDialogs4;
      KeysFlag25 := 0;
    end;
    ShowErrorMessage('Doorway mode is ON', 1);
  end;
  if (KeysFlag21<>0) and (GetWinPick7=0) then begin
    ReportDialogs;
  end;
  if KeysFlag22=0 then begin
    RunTermEmul11(0, 0);
  end;
  if UIAddr3View(EngTotal)<>0 then begin
    EngFlag17 := 1;
    RunMouseDrv16;
    StartClock(6);                                                      { Mark the start of the interval. }
    while (UIAddr3View(EngTotal)<>0) and (ElapsedSecs(6)<1) do begin
      if KeyReady=0 then begin
        StartClock(6);
      end;
      if TermEngCopyData(HostFlag6)<>0 then begin
        PositionTermEng4(HostFlag6);
      end;
    end;
    if SetuFlag53<>0 then begin
      RunMouseDrv15;
    end;
  end else begin
    RunTaskEnv2;
  end;
  if ProtFlag33<>0 then begin
    if (KeysFlag16<>0) and (ProtFlag28<>0) and (pos('**'#24'B01', KeysFlag11Text)<>0) then begin
      if KeysFlag27<>0 then begin
        ExtPFlag := 2;
      end else begin
        ExtPFlag := 1;
      end;
      TermEngClearBuffer;
      RunExtProto;
    end else begin
      if (KeysFlag16<>0) and ((pos('ZAP'+ProtArea, KeysFlag11Text)<>0) or ((KeysFlag27<>0) and (pos('**'#24'B0',
KeysFlag11Text)<>0))) then begin
        XferFlag := ProtFlag31;
        RunXferWin4(EngTotal, 1, 10, 0, '');
      end else begin
        if (KeysFlag15<>0) and (pos(ProtArea, KeysFlag11Text)<>0) then begin
          XferFlag := ProtFlag31;
          RunXferWin4(EngTotal, 1, 6, 0, '');
        end else begin
          for PhonNum3 := 11 to 22 do begin
            if (Slot15[PhonNum3].v<>0) and (Slot62[PhonNum3].v<>0) and (Slot63[PhonNum3].v<>0) and (
pos(Slot65[PhonNum3].v, KeysFlag11Text)<>0) then begin
              TimeTermUtil4('Auto-download: '+Slot13[PhonNum3].v, 4, 1);
              ExtProtoFindFileDownload2(PhonNum3Value);
              fillchar(KeysFlag11, 256, 0);
              KeysFlag11 := 255;
              StartClock(6);                                            { Mark the start of the interval. }
            end;
          end;
        end;
      end;
    end;
  end;
  if (ElapsedSecs(7) mod 60)=4 then begin
    SetTermEng7;
  end;
  if (GetApCom3(EngTotal)=0) and (UpperTermEng<>0) then begin
    DrawDialogsCall(ImpoFlag7Text);
  end;
  if (DialFlag7<>0) and (KeysFlag24<>0) and (KeysFlag28=0) then begin
    if (EmsiFlag7<>0) and ((pos('!I', UpperString(EmsiBuf3Buffer[EmsiFlag7])))<>0) then begin
      KeysFlag24 := 0;
    end else begin
      if (pos('**EMSI_IRQ8E08'#13, UpperString(KeysFlag11Text)))<>0 then begin
        ScanWinPick2;
        if Slot26[KeysFlag17].v<>0 then begin
          IemsiAllocBufferServer;
        end else begin
          ShowErrorMessage('No username defined, IEMSI aborted', 1);
          KeysFlag24 := 0;
        end;
      end;
      if KeysFlag28<>0 then begin
        EmsiFlag7 := 0;
      end;
    end;
  end;
  if (EmsiFlag7<>0) and (DialFlag7<>0) then begin
    ReportEmsiReqPassword;
  end;
  if Slot28[KeysFlag17].v<>0 then begin
    if (pos('**EMSI_CHTF5D4'#13, UpperString(KeysFlag11Text)))<>0 then begin
      TermEngClearBuffer;
      WaitTicks(20);
      UpperTermEngDial('**EMSI_ACKA490'#13, 0);
      if KeysFlag22=0 then begin
        ShowTermUIScreen(0);
        TimeTermUtil4('(Alt-Y) Chat requested', 10, 0);
      end;
    end;
    if (pos('**EMSI_TCH3C60'#13, UpperString(KeysFlag11Text)))<>0 then begin
      TermEngClearBuffer;
      WaitTicks(20);
      UpperTermEngDial('**EMSI_ACKA490'#13, 0);
      if KeysFlag22<>0 then begin
        ShowErrorMessage('(Alt-Y) Chat terminate requested', 0);
        ShowTermUIScreen(0);
      end;
    end;
  end;
  if (DialFlag21<>0) and (DialFlag7<>0) and (pos(#13'ýþ'#255'ý'#7'TER_REQ'#12, KeysFlag11Text)<>0) then begin
    PositionTermUtil5;
    if KeysFlag22<>0 then begin
      ShowTermUIScreen(0);
      ShowTermUIScreen(0);
    end;
    PutString(EngTotalPtr, FormatTermUtil5(0)+#13#10);
    PutString(EngTotalPtr, GetStrUtil13(FidoBuf3View, 666));
    for FileNum19 := 1 to 10 do begin
      if Slot26[FileNum19].v<>0 then begin
        PutString(EngTotalPtr, UserBuf5Buffer[FileNum19]+#13#10);
      end;
    end;
    PutString(EngTotalPtr, InfoBuf11View+#13#10);
    PutString(EngTotalPtr, InfoFlag78View+#13#10);
    PutString(EngTotalPtr, 'Country: '+LongStr(InfoNum7)+#13#10);
    WaitTicks(400);
    while TermEngCopyData(HostFlag6)<>0 do begin
    end;
    TermEngClearBuffer;
    EngNum4 := 0;
    for SetuNum5 := 0 to MainFlag7Word - 1 do begin
      POctetAt02(UITotal)^[SetuNum5] := 32;
    end;
    PositionTermUtil5;
  end;
  if KeysFlag29<>0 then begin
    ShowTermUtilKey;
  end;
  if KeysFlag7<>0 then begin
    TermUtilReadDate2;
  end;
  if (ElapsedSecs(7) mod 5)=4 then begin
    TermEngReadDate;
  end;
  if LastKey=301 then begin
    if (GetApCom3(EngTotal)<>0) or (DialFlag6<>0) then begin
      ConfFlag15 := 88;
      ConfFlag17 := 72;
      if DialFlag6<>0 then begin
        ImpoFlag7Text := 'Voice call in progress';
      end else begin
        ImpoFlag7Text := 'Carrier Detect is high';
      end;
      FileNum19 := ShowDialogs2(ImpoFlag7Text, '^'+LongStr(SetuFlag33)+'E^'+LongStr(FileFlag16)+'x^'+LongStr(SetuFlag33)+
  'it',
'Don''t exit', '^'+LongStr(FileFlag16)+'H^'+LongStr(SetuFlag33)+'angup & Exit', 2, 2);
      if FileNum19=1 then begin
        ReportDialogsCarrier(0);
        LastKey := 65535;
      end else begin
        if FileNum19=3 then begin
          ReportDialogsCarrier2(0);
          LastKey := 65535;
        end;
      end;
    end else begin
      ConfirmTermEng;
    end;
  end;
end;
{ Read the configuration and enter the terminal. }
procedure StartSession;
begin
  ReportTermUtilCall(StarArea3);
  if LastKey<>65535 then begin
    repeat
      HandleTerminalKeys;
    until (LastKey>=65534) or (HostFlag<>0);
  end;
  if (HostFlag=250) and (GetApCom3(EngTotal)<>0) then begin
    ShowTermUtil('Inactivity, hanging up');
    ReportDialogsCarrier2(0);
    CloseWindow;
  end;
  RunStartup3;
  halt(HostFlag);
end;
end.
