{ Terminal keyboard commands. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit TermKeys;
interface
uses TTypes;
procedure HandleTerminalKeys;
procedure StartSession;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUI, SetupGen, Startup, TermUtil, FidoMail,
  HostMode, TransEd, ScriptUI, CdPlayer, EmsiReq, FaxRecv, Iemsi, SmartPad, PhoneBk, TermEng, TermEmul, SoundQ, ExtProto,
  FileTags, FileMgr, XferWin, ApCom, WinPick, KeyInput, TaskEnv, Windows, MouseDrv, MenuFmt, StrUtil, HexTools, OpCrt;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  KeysBufView: TStr80 absolute KeysBuf;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  EngTotalPtr: pointer absolute EngTotal;
  KeysFlag10Text: string absolute KeysFlag10;
  EntrBufBuffer: array[0..1] of TStr20 absolute EntrBuf;
  EntrBuf3Buffer: array[0..1] of TStr40 absolute EntrBuf3;
  MainFlag6Word: word absolute MainFlag6;
  Slot114: array[0..1] of record v: byte; f: array[1..65] of byte end absolute SetuBuf2;
  SetuBuf2Buffer: array[0..1] of TStr65 absolute SetuBuf2;
  Slot14: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf4;
  Slot16: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ConfFlag34;
  Slot61: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag11;
  Slot62: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtBuf9;
  Slot64: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf9;
  InfoBuf9Buffer: array[0..1] of TStr28 absolute InfoBuf9;
  EmsiBuf3Buffer: array[0..1] of TStr40 absolute EmsiBuf3;
  Slot27: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf5;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot121: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf7;
  UserBuf7Buffer: array[0..1] of TStr189 absolute UserBuf7;
  InfoBuf11View: TStr40 absolute InfoBuf11;
  InfoFlag70View: TStr40 absolute InfoFlag70;
  Slot29: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag24;
  FidoBuf3View: TStr30 absolute FidoBuf3;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  PhonNum3Value: byte absolute PhonNum3;
  EmsiFlag6Word: word absolute EmsiFlag6;
  DialNum11Value: byte absolute DialNum11;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  Slot120: array[0..1] of record v: byte; f: array[1..79] of byte end absolute HostBuf3;
  UIAddr2View: TCallBack2 absolute UIAddr2;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  KeysAddrView: TCallBack6 absolute KeysAddr;
{ Dispatch the keyboard commands during a call. }
procedure HandleTerminalKeys;
begin
  RunTermEng6(DialFlag17, DialFlag18);
  DialFlag8 := GetApCom3(EngTotal);
  if (KeysFlag18=0) and (DialFlag8<>0) then begin
    KeysFlag23 := KeysFlag17;
    KeysFlag27 := 0;
    KeysFlag11 := SetuFlag23;
    KeysFlag12 := SetuFlag25;
    KeysFlag18 := 1;
    if KeysPosn>=0 then begin
      if KeysPosn=0 then begin
        RunTermEng3('Manual   : '+PText255At2(DialTotalBuffer[KeysPosn])^.v+', '+PText255At33(
  DialTotalBuffer[KeysPosn])^.v);
      end else begin
        RunTermEng3('Phonebook: '+PText255At2(DialTotalBuffer[KeysPosn])^.v+', '+PText255At33(
  DialTotalBuffer[KeysPosn])^.v);
      end;
      RunTermEng3('Connected with '+NumberField(DialTotal6, 6)+' baud '+LongStr(ConfFlag37)+chr(ConfFlag39)+LongStr(
ConfFlag38));
    end else begin
      RunTermEng3('Got carrier manually');
      StartClock(1);
    end;
  end;
  if (KeysFlag18<>0) and (DialFlag8=0) then begin
    RunTermEng3('Offline'#13#10);
    ReportDialogsCarrier(0);
    if LastKey=65264 then begin
      PhoneBkUpdate2(-1);
    end;
  end;
  if (SetuFlag28<>0) and (GetMouseDrv<>0) and (KeysFlag20=0) then begin
    DialFlag5 := 0;
    KeysNum := GetMouseDrv2;
    if ((KeysNum=61184) or (KeysNum=60928)) and (KeysFlag6=ScreenRows) and (SetuFlag2=ScreenCols) then begin
      KeysNum := ShowDialogsMenu;
    end else begin
      if (KeysNum=61184) or ((KeysNum=60928) and (KeysFlag6<>ScreenRows)) then begin
        if KeysNum=61184 then begin
          HostFlag39 := 13;
        end else begin
          HostFlag39 := 32;
        end;
        CallNum := MouseCol;
        FileFlag32 := CallNumValue;
        EmsiFlag6Word := CallNum;
        SetuNum4 := MouseRow;
        RunMouseDrv16;
        for PhonNum3 := 1 to ScreenCols do begin
          ImpoFlag8Buffer[PhonNum3] := ReadCellAttr(PhonNum3Value, SetuNum4Value);
        end;
        RunMouseDrv15;
        while (MouseRelease(1, PhonNum3Value, SetuFlag2, KeysFlag6)=0) and (MouseRelease(2, PhonNum3Value, SetuFlag2,
  KeysFlag6)=0) do begin
          if MouseCol<>EmsiFlag6Word then begin
            RunMouseDrv16;
            FileFlag32 := CallNumValue;
            KeysFlag19 := MouseCol;
            EmsiFlag6Word := KeysFlag19;
            if KeysFlag19<FileFlag32 then begin
              DialNum11 := FileFlag32;
              FileFlag32 := KeysFlag19;
              KeysFlag19 := DialNum11Value;
            end;
            for PhonNum3 := 1 to ScreenCols do begin
              PutCellAttr(PhonNum3Value, SetuNum4Value, ImpoFlag8Buffer[PhonNum3]);
            end;
            ColourRect(FileFlag32, SetuNum4Value, KeysFlag19, SetuNum4Value, ConfFlag31);
          end;
        end;
        RunMouseDrv16;
        for PhonNum3 := 1 to ScreenCols do begin
          PutCellAttr(PhonNum3Value, SetuNum4Value, ImpoFlag8Buffer[PhonNum3]);
        end;
        RunMouseDrv15;
        if CallNum<>EmsiFlag6Word then begin
          ImpoFlag8 := 0;
          for PhonNum3 := FileFlag32 to KeysFlag19 do begin
            ImpoFlag8Text := ImpoFlag8Text+chr(ReadCellChar(PhonNum3Value, SetuNum4Value));
          end;
          UpperTermEngDial(ImpoFlag8Text, 0);
          WinPickCopyText(ImpoFlag8Text);
        end else begin
          if (KeysFlag24<>0) and (ScreenRows=SetuNum4) and ((((word(ScreenCols) - 80) shr 1) + 4)=CallNum) and (KeysFlag7=
  1) then
begin
            if KeysFlag9=65 then begin
              KeysBufView := LowerString(KeysBufView);
              KeysFlag8 := 24;
            end else begin
              KeysBufView := UpperString(KeysBufView);
              KeysFlag8 := 25;
            end;
            RunTermEng6(DialFlag17, DialFlag18);
          end else begin
            if (KeysFlag24<>0) and (ScreenRows=SetuNum4) and (KeysFlag7<>0) then begin
              UIAddr2View(EngTotal, ReadCellChar(CallNumValue, SetuNum4Value));
            end else begin
              ImpoFlag6 := ReadCellChar(CallNumValue, SetuNum4Value);
              if ImpoFlag6<>32 then begin
                UIAddr2View(EngTotal, ImpoFlag6);
              end else begin
                FileFlag32 := CallNumValue;
                KeysFlag19 := FileFlag32;
                while (ReadCellChar(FileFlag32, SetuNum4Value)=32) and (FileFlag32<81) do begin
                  inc(FileFlag32);
                end;
                while (ReadCellChar(KeysFlag19, SetuNum4Value)=32) and (KeysFlag19>0) do begin
                  dec(KeysFlag19);
                end;
                if (KeysFlag19=0) and (FileFlag32>ScreenCols) then begin
                  UIAddr2View(EngTotal, HostFlag39);
                end else begin
                  if KeysFlag19=0 then begin
                    UIAddr2View(EngTotal, ReadCellChar(FileFlag32, SetuNum4Value));
                  end else begin
                    if FileFlag32>ScreenCols then begin
                      UIAddr2View(EngTotal, ReadCellChar(KeysFlag19, SetuNum4Value));
                    end else begin
                      if (FileFlag32 - CallNum)<(CallNum - KeysFlag19) then begin
                        UIAddr2View(EngTotal, ReadCellChar(FileFlag32, SetuNum4Value));
                      end else begin
                        UIAddr2View(EngTotal, ReadCellChar(KeysFlag19, SetuNum4Value));
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end else begin
        if (KeysNum=60928) and (KeysFlag24<>0) and (KeysFlag6=ScreenRows) then begin
          inc(KeysFlag7);
          if KeysFlag7>3 then begin
            KeysFlag7 := 0;
          end;
          RunTermEng6(DialFlag17, DialFlag18);
          while MouseRelease(2, PhonNum3Value, SetuFlag2, KeysFlag6)=0 do begin
            RunTaskEnv2;
          end;
        end;
      end;
    end;
    DialFlag5 := 1;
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
      if KeysFlag20=0 then begin
        if EngFlag28<>0 then begin
          if LastKey=27 then begin
            close(PhonStream);
            FidoNum3 := ioresult;
            ShowTermUtilTransfer(2);
            ShowErrorMessage('ASCII download complete', 1);
            EngFlag28 := 0;
          end else begin
            if LastKey>=256 then begin
              ShowErrorMessage('Press ESC to stop ASCII download first', 1);
            end;
          end;
        end;
        FidoFlag25 := 0;
        if (LastKey=328) and (GetWinPick4<>0) then begin
          RunTermUI2;
          FidoFlag25 := 1;
        end else begin
          if KeysNum<>0 then begin
            LastKey := KeysNum;
            KeysNum := 0;
          end else begin
            FidoFlag25 := GetTermEngUpload;
          end;
        end;
        if FidoFlag25=0 then begin
          case LastKey of
            0..255: begin
              if (UtilFlag24<>0) and (SetuFlag58<>0) and (LastKey<256) then begin
                if SetuFlag74<>0 then begin
                  write(UtilStream, '['+chr(WinPFlag9)+','+HexOctet(WinPFlag9)+']');
                  FidoNum3 := ioresult;
                end else begin
                  write(UtilStream, chr(WinPFlag9));
                  FidoNum3 := ioresult;
                end;
              end;
              if KeysFlag21=0 then begin
                EngFlag16 := 1;
                SetTermEng8(LastKey, 1);
                if EngFlag33<>0 then begin
                  PositionTermEng4(WinPFlag9);
                end;
              end else begin
                PositionTermEng3(WinPFlag9);
              end;
            end;
            315..324, 389, 390: begin
              if LastKey>=389 then begin
                dec(LastKey, 64);
              end;
              KeysFlag13 := 1;
              UpperTermEngDial(EntrBufBuffer[LastKey - 298], 0);
              KeysFlag13 := 0;
            end;
            340..349, 391, 392: begin
              if LastKey>=391 then begin
                dec(LastKey, 41);
              end;
              KeysFlag13 := 1;
              UpperTermEngDial(EntrBufBuffer[LastKey - 301], 0);
              KeysFlag13 := 0;
            end;
            350..359, 393, 394: begin
              if LastKey>=393 then begin
                dec(LastKey, 33);
              end;
              if (GetWinPick4<>0) or (KeysFlag4<>0) then begin
                KeysFlag4 := 0;
                if UpperString(SetuBuf2Buffer[LastKey - 349])='@HELP' then begin
                  ShowContextHelp;
                end else begin
                  for CallNum := 1 to 10 do begin
                    Slot120[CallNum].v := 0;
                  end;
                  FidoFlag29 := 0;
                  if (Slot114[LastKey - 349].v)<>0 then begin
                    RunExternalProgram('', SetuBuf2Buffer[LastKey - 349], 0, 0, 1);
                  end;
                end;
              end else begin
                UpperTermEngDial(EntrBuf3Buffer[LastKey - 349], 0);
              end;
            end;
            272: begin
              if EmsiFlag8=0 then begin
                ShowErrorMessage('Autologon is not in use right now', 1);
              end else begin
                EmsiFlag8 := 0;
                KeysFlag23 := 0;
                ShowErrorMessage('Autologon has been disabled', 1);
              end;
            end;
            273: begin
              TransEdUpdate5;
            end;
            274: begin
              EngFlag33 := byte(EngFlag33=0);
              ShowErrorMessage('Local echo '+OnOff(EngFlag33), 1);
            end;
            275: begin
              ShowConfigDownload(XferFlag21);
            end;
            276: begin
              ShowConfigTerminal(StarFlag26, 1, 0);
              TermUtilAssignFile4(InfoBuf9Buffer[StarFlag26]);
              LastKey := 0;
            end;
            277: begin
              if KeysFlag21<>0 then begin
                if Slot29[KeysFlag16].v<>0 then begin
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
              RunTermUI3(EmulFlag17, EmulFlag18);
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
              if (KeysPosn<>(-1)) and (FidoFlag27<>0) and ((POctetAt78(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
                UpperTermEngDial(PText255At78(DialTotalBuffer[KeysPosn])^.v+#13, 0);
                TimeTermUtil4('Password from phonebook send', 7, 1);
              end else begin
                if (KeysPosn<>(-1)) and (FidoFlag27<>0) and ((POctetAt78(DialTotalBuffer[KeysPosn])^.v)=0) then begin
                  CallNum := 0;
                  if Slot121[KeysFlag16].v<>0 then begin
                    CallNum := ShowDialogs('Enter password for   : '+PText255At2(DialTotalBuffer[KeysPosn])^.v,
'Enter password and send', 'Send default user password', 0, 1);
                  end else begin
                    if ConfirmChoice('No password defined enter new ?', 0, 1)<>0 then begin
                      CallNum := 1;
                    end;
                  end;
                  if CallNum=1 then begin
                    UserFlag2 := 1;
                    SetDialogsPassword(POctetAt78(DialTotalBuffer[KeysPosn])^.v);
                    repeat
                      SetuNum4 := ShowTermUtil2(POctetAt78(DialTotalBuffer[KeysPosn])^.v, 'Enter password', 24,
  ConfBuf2View);
                    until (SetuNum4=27) or ((DialogsAllocBufferPassword(POctetAt78(DialTotalBuffer[KeysPosn])^.v,
  24))<>0);
                    UserFlag2 := 0;
                    if SetuNum4=13 then begin
                      UpperTermEngDial(PText255At78(DialTotalBuffer[KeysPosn])^.v+#13, 0);
                      TimeTermUtil4('Password from phonebook send', 7, 1);
                    end;
                  end else begin
                    if CallNum=2 then begin
                      UpperTermEngDial(UserBuf7Buffer[KeysFlag16]+#13, 0);
                      TimeTermUtil4('Default password send', 7, 1);
                    end;
                  end;
                end else begin
                  if Slot121[KeysFlag16].v<>0 then begin
                    UpperTermEngDial(UserBuf7Buffer[KeysFlag16]+#13, 0);
                    TimeTermUtil4('Default password send', 7, 1);
                  end else begin
                    ShowErrorMessage('No default password defined', 1);
                  end;
                end;
              end;
            end;
            288: begin
              PhoneBkUpdate2(-1);
            end;
            289: begin
              FileMgrClearBuffer(1);
            end;
            290: begin
              if GetWinPick4<>0 then begin
                RunDialogs2;
              end else begin
                ReportScriptUIMenu;
              end;
            end;
            291: begin
              FidoFlag25 := 1;
              if SetuFlag32<>0 then begin
                FidoFlag25 := ConfirmChoice('Are you sure you want to hang-up', 0, 1);
              end;
              if FidoFlag25<>0 then begin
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
              TransEdUpdate9;
            end;
            302: begin
              if KeysFlag21=0 then begin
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
              UpperTermEngDial(UserBuf5Buffer[KeysFlag16]+#13, 0);
              TimeTermUtil4('Active username send ('+UserBuf5Buffer[KeysFlag16]+')', 7, 1);
            end;
            306: begin
              RunTermUI6;
            end;
            340..349: begin
            end;
            360: begin
              inc(KeysFlag11);
              if KeysFlag11>4 then begin
                KeysFlag11 := 1;
              end;
            end;
            361: begin
              inc(KeysFlag12);
              if KeysFlag12>6 then begin
                KeysFlag12 := 1;
              end;
            end;
            362: begin
              UtilFlag27 := 1;
            end;
            363: begin
              IemsiUnpackDateSession(0);
            end;
            364: begin
              ShowFileTagsScreen;
              RunTermEng6(DialFlag17, DialFlag18);
            end;
            365: begin
              RunFileTags5(0);
            end;
            366: begin
              if KeysFlag21<>0 then begin
                ShowTermUIScreen(0);
              end;
              RunFidoMail6(0, '', 0);
            end;
            367: begin
              if KeysFlag21<>0 then begin
                ShowTermUIScreen(0);
              end;
              HostModeUpdate;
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
              KeysFlag24 := byte(KeysFlag24=0);
              FidoFlag25 := KeysFlag24;
              SetDialogs4;
              KeysFlag24 := FidoFlag25;
            end;
            379: begin
              EngFlag32 := byte(EngFlag32=0);
              ShowErrorMessage('Logfile '+UpperString(OnOff(EngFlag32)), 1);
            end;
            380: begin
              KeysFlag25 := byte(KeysFlag25=0);
              ShowErrorMessage('Add linefeeds '+UpperString(OnOff(KeysFlag25)), 1);
            end;
            381: begin
              if StarFlag5<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                KeysFlag17 := byte(KeysFlag17=0);
                KeysFlag23 := KeysFlag17;
                ShowErrorMessage('IEMSI '+UpperString(OnOff(KeysFlag17)), 1);
              end;
            end;
            382: begin
              EngFlag29 := byte(EngFlag29=0);
              SetuFlag46 := EngFlag29;
              ShowErrorMessage('Change statusline (Ctrl) '+UpperString(OnOff(SetuFlag46)), 1);
            end;
            383: begin
              EngFlag30 := byte(EngFlag30=0);
              SetuFlag47 := EngFlag30;
              ShowErrorMessage('Change statusline (Alt) '+UpperString(OnOff(SetuFlag47)), 1);
            end;
            384: begin
              EngFlag31 := byte(EngFlag31=0);
              SetuFlag48 := EngFlag31;
              ShowErrorMessage('Change statusline (Ctrl+Shift) '+UpperString(OnOff(SetuFlag48)), 1);
            end;
            385: begin
              KeysFlag22 := byte(KeysFlag22=0);
              ShowErrorMessage('Auto open capture  '+UpperString(OnOff(KeysFlag22)), 1);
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
    if SetuFlag28<>0 then begin
      RunMouseDrv15;
    end;
  end;
  if (KeysFlag20=0) and ((GetWinPick7<>0) or (pos(#27'[=255h', KeysFlag10Text)<>0)) then begin
    TermEngClearBuffer;
    KeysFlag20 := 1;
    SetWinPick3(1);
    DialFlag3 := 1;
    if KeysFlag21<>0 then begin
      ShowTermUIScreen(0);
    end;
    DialFlag19 := KeysFlag24;
    SetTermEng(0);
    if (ScreenRows=25) and (KeysFlag24<>0) then begin
      KeysFlag24 := 0;
      SetDialogs4;
      KeysFlag24 := 0;
    end;
    ShowErrorMessage('Doorway mode is ON', 1);
  end;
  if (KeysFlag20<>0) and ((GetWinPick7=0) or (pos(#27'[=255l', KeysFlag10Text)<>0)) then begin
    ReportDialogs;
  end;
  if KeysFlag21=0 then begin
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
      if TermEngCopyData(HostFlag39)<>0 then begin
        PositionTermEng4(HostFlag39);
      end;
    end;
    if SetuFlag28<>0 then begin
      RunMouseDrv15;
    end;
  end else begin
    RunTaskEnv2;
  end;
  if ProtFlag33<>0 then begin
    if (KeysFlag15<>0) and (ProtFlag28<>0) and (pos('**'#24'B01', KeysFlag10Text)<>0) then begin
      if KeysFlag26<>0 then begin
        ExtPFlag2 := 2;
      end else begin
        ExtPFlag2 := 1;
      end;
      TermEngClearBuffer;
      RunExtProto;
    end else begin
      if (KeysFlag15<>0) and ((pos('ZAP'+ProtArea, KeysFlag10Text)<>0) or ((KeysFlag26<>0) and (pos('**'#24'B0',
KeysFlag10Text)<>0))) then begin
        XferFlag := ProtFlag31;
        RunXferWin4(EngTotal, 1, 10, 0, '');
      end else begin
        if (KeysFlag14<>0) and (pos(ProtArea, KeysFlag10Text)<>0) then begin
          XferFlag := ProtFlag31;
          RunXferWin4(EngTotal, 1, 6, 0, '');
        end else begin
          for PhonNum3 := 11 to 22 do begin
            if (Slot16[PhonNum3].v<>0) and (Slot61[PhonNum3].v<>0) and (Slot62[PhonNum3].v<>0) and (
pos(Slot64[PhonNum3].v, KeysFlag10Text)<>0) then begin
              TimeTermUtil4('Auto-download: '+Slot14[PhonNum3].v, 4, 1);
              ExtProtoFindFileDownload2(PhonNum3Value);
              fillchar(KeysFlag10, 256, 0);
              KeysFlag10 := 255;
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
    DrawDialogsCall(ImpoFlag8Text);
  end;
  if (DialFlag8<>0) and (KeysFlag23<>0) and (KeysFlag27=0) then begin
    if (EmsiFlag8<>0) and ((pos('!I', UpperString(EmsiBuf3Buffer[EmsiFlag8])))<>0) then begin
      KeysFlag23 := 0;
    end else begin
      if (pos('**EMSI_IRQ8E08'#13, UpperString(KeysFlag10Text)))<>0 then begin
        ScanWinPick2;
        if Slot27[KeysFlag16].v<>0 then begin
          IemsiAllocBufferServer;
        end else begin
          ShowErrorMessage('No username defined, IEMSI aborted', 1);
          KeysFlag23 := 0;
        end;
      end;
      if KeysFlag27<>0 then begin
        EmsiFlag8 := 0;
      end;
    end;
  end;
  if (EmsiFlag8<>0) and (DialFlag8<>0) then begin
    ReportEmsiReqPassword;
  end;
  if Slot29[KeysFlag16].v<>0 then begin
    if (pos('**EMSI_CHTF5D4'#13, UpperString(KeysFlag10Text)))<>0 then begin
      TermEngClearBuffer;
      WaitTicks(20);
      UpperTermEngDial('**EMSI_ACKA490'#13, 0);
      if KeysFlag21=0 then begin
        ShowTermUIScreen(0);
        TimeTermUtil4('(Alt-Y) Chat requested', 10, 0);
      end;
    end;
    if (pos('**EMSI_TCH3C60'#13, UpperString(KeysFlag10Text)))<>0 then begin
      TermEngClearBuffer;
      WaitTicks(20);
      UpperTermEngDial('**EMSI_ACKA490'#13, 0);
      if KeysFlag21<>0 then begin
        ShowErrorMessage('(Alt-Y) Chat terminate requested', 0);
        ShowTermUIScreen(0);
      end;
    end;
  end;
  if (DialFlag21<>0) and (DialFlag8<>0) and (pos(#13'ýþ'#255'ý'#7'TER_REQ'#12, KeysFlag10Text)<>0) then begin
    PositionTermUtil5;
    if KeysFlag21<>0 then begin
      ShowTermUIScreen(0);
      ShowTermUIScreen(0);
    end;
    PutString(EngTotalPtr, FormatTermUtil5(0)+#13#10);
    PutString(EngTotalPtr, GetStrUtil13(FidoBuf3View, 666));
    for CallNum := 1 to 10 do begin
      if Slot27[CallNum].v<>0 then begin
        PutString(EngTotalPtr, UserBuf5Buffer[CallNum]+#13#10);
      end;
    end;
    PutString(EngTotalPtr, InfoBuf11View+#13#10);
    PutString(EngTotalPtr, InfoFlag70View+#13#10);
    PutString(EngTotalPtr, 'Country: '+LongStr(InfoNum7)+#13#10);
    WaitTicks(400);
    while TermEngCopyData(HostFlag39)<>0 do begin
    end;
    TermEngClearBuffer;
    EngNum4 := 0;
    for SetuNum4 := 0 to MainFlag6Word - 1 do begin
      POctetAt02(UITotal)^[SetuNum4] := 32;
    end;
    PositionTermUtil5;
  end;
  if UtilFlag27<>0 then begin
    ShowTermUtilKey;
  end;
  if UtilFlag7<>0 then begin
    TermUtilReadDate2;
  end;
  if (ElapsedSecs(7) mod 5)=4 then begin
    TermEngReadDate;
  end;
  if LastKey=301 then begin
    if (GetApCom3(EngTotal)<>0) or (DialFlag7<>0) then begin
      ConfFlag16 := 88;
      ConfFlag18 := 72;
      if DialFlag7<>0 then begin
        ImpoFlag8Text := 'Voice call in progress';
      end else begin
        ImpoFlag8Text := 'Carrier Detect is high';
      end;
      CallNum := ShowDialogs2(ImpoFlag8Text, '^'+LongStr(UserFlag9)+'E^'+LongStr(FileFlag14)+'x^'+LongStr(UserFlag9)+'it',
'Don''t exit', '^'+LongStr(FileFlag14)+'H^'+LongStr(UserFlag9)+'angup & Exit', 2, 2);
      if CallNum=1 then begin
        ReportDialogsCarrier(0);
        LastKey := 65535;
      end else begin
        if CallNum=3 then begin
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
  ReportTermUtilCall(StarArea2);
  if LastKey<>65535 then begin
    repeat
      HandleTerminalKeys;
    until (LastKey>=65534) or (HostFlag7<>0);
  end;
  if (HostFlag7=250) and (GetApCom3(EngTotal)<>0) then begin
    ShowTermUtil('Inactivity, hanging up');
    ReportDialogsCarrier2(0);
    CloseWindow;
  end;
  RunStartup3;
  halt(HostFlag7);
end;
end.
