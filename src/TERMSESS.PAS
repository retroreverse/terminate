{ Terminal session loop. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermSess;
interface
uses Imports;
procedure CloseDownload;
procedure ExitTermSess;
implementation

procedure CloseDownload;

begin
  TermEngGetTermEng11(DialArea20, DialArea21);
  DialArea25 := GetApCom3(longint(EngArea8));
  if (ScrArea6=0) and DialArea25 then begin
    DeviDialUpdateConnect;
  end;
  if (ScrArea6<>0) and not DialArea25 then begin
    RunTermEng3('Offline'#13#10);
    ReportDialogsCarrier(nil);
    if LastKey=65264 then begin                                       { Check the keyboard input. }
      UserProfUpdateUserProf15(-1);
    end;
  end;
  if (SetuArea80<>0) and (GetMouseDrv and (EngArea13=0)) then begin
    DialArea5 := 0;
    SessArea4 := GetMouseDrv2;
    if ((SessArea4=61184) or (SessArea4=60928)) and ((MouseKeys=ScreenRows) and (SessArea3=ScreenCols)) then begin
      SessArea4 := ShowDialogsMenu;
    end else if (SessArea4=61184) or (SessArea4=60928) and (MouseKeys<>ScreenRows) then begin
      if SessArea4=61184 then begin
        HostArea7 := chr(13);
      end else begin
        HostArea7 := chr(32);
      end;
      CallArea4 := ord(GetMouseDrv5);
      FileArea14 := CallArea4Ch;
      IemsArea2 := CallArea4;
      SetuArea12 := GetMouseDrv6;
      UpdateMouseDrv2;
      for PbFiArea := 1 to ord(ScreenCols) do begin                   { Allow for the width of the current screen. }
        PbFiArea2View[PbFiArea] := ReadCellAttr(PbFiAreaValue, SetuArea12Value);
      end;
      UpdateMouseDrv;
      while not GetMouseDrv4(1, PbFiArea, SessArea3, MouseKeys) and not GetMouseDrv4(2, PbFiArea, SessArea3, MouseKeys)
  do begin
        if ord(GetMouseDrv5)<>IemsArea2 then begin
          UpdateMouseDrv2;
          FileArea14 := CallArea4Ch;
          SessArea9 := GetMouseDrv5;
          IemsArea2 := ord(SessArea9);
          if SessArea9<FileArea14 then begin
            DialArea19 := ord(FileArea14);
            FileArea14 := SessArea9;
            SessArea9 := DialArea19Ch;
          end;
          for PbFiArea := 1 to ord(ScreenCols) do begin               { Allow for the width of the current screen. }
            PutCellAttr(PbFiAreaValue, SetuArea12Value, PbFiArea2View[PbFiArea]);
          end;
          ColourRect(ord(FileArea14), SetuArea12Value, ord(SessArea9), SetuArea12Value, ord(UserArea34));
        end;
      end;
      UpdateMouseDrv2;
      for PbFiArea := 1 to ord(ScreenCols) do begin
        PutCellAttr(PbFiAreaValue, SetuArea12Value, PbFiArea2View[PbFiArea]);
      end;
      UpdateMouseDrv;
      if CallArea4<>IemsArea2 then begin
        PbFiArea2 := chr(0);
        for PbFiArea := ord(FileArea14) to ord(SessArea9) do begin
          PbFiArea2Text := PbFiArea2Text+ReadCellChar(PbFiAreaValue, SetuArea12Value);
        end;
        TermEngWriteWrite10(PbFiArea2Text, 0);
        WinPickCopyText(PbFiArea2Text);
      end else if SessArea12 and ((ord(ScreenRows)=SetuArea12) and (((ord(ScreenCols)-80) shr 1+4=integer(CallArea4)) and
  (SessArea5=1)))
    then begin
        if KeyPalette=65 then begin
          SessionKeys := UpdateApmiApmo3(SessionKeys);
          SessionRows := 24;
        end else begin
          SessionKeys := UpdateApmiApmo4(SessionKeys);
          SessionRows := 25;
        end;
        TermEngGetTermEng11(DialArea20, DialArea21);
      end else if SessArea12 and ((ord(ScreenRows)=SetuArea12) and (SessArea5<>0)) then begin
        FaxCArea35(EngArea8, ord(ReadCellChar(ord(CallArea4Ch), SetuArea12Value)));
      end else begin
        InfoArea4 := ReadCellChar(ord(CallArea4Ch), SetuArea12Value);
        if InfoArea4<>' ' then begin
          FaxCArea35(EngArea8, ord(InfoArea4));
        end else begin
          FileArea14 := CallArea4Ch;
          SessArea9 := FileArea14;
          while (ReadCellChar(ord(FileArea14), SetuArea12Value)=' ') and (FileArea14<'Q') do begin
            inc(FileArea14);
          end;
          while (ReadCellChar(ord(SessArea9), SetuArea12Value)=' ') and (SessArea9>#0) do begin
            dec(SessArea9);
          end;
          { Allow for the width of the current screen. }
          if (SessArea9=#0) and (FileArea14>ScreenCols) then begin
            FaxCArea35(EngArea8, ord(HostArea7));
          end else if SessArea9=#0 then begin
            FaxCArea35(EngArea8, ord(ReadCellChar(ord(FileArea14), SetuArea12Value)));
          end else if FileArea14>ScreenCols then begin
            FaxCArea35(EngArea8, ord(ReadCellChar(ord(SessArea9), SetuArea12Value)));
          end else if ord(FileArea14)-CallArea4<CallArea4-ord(SessArea9) then begin
            FaxCArea35(EngArea8, ord(ReadCellChar(ord(FileArea14), SetuArea12Value)));
          end else begin
            FaxCArea35(EngArea8, ord(ReadCellChar(ord(SessArea9), SetuArea12Value)));
          end;
        end;
      end;
    end else if (SessArea4=60928) and (SessArea12 and (MouseKeys=ScreenRows)) then begin
      inc(SessArea5);
      if SessArea5>3 then begin
        SessArea5 := 0;
      end;
      TermEngGetTermEng11(DialArea20, DialArea21);
      while not GetMouseDrv4(2, PbFiArea, SessArea3, MouseKeys) do begin
        TaskEnvUpdateTaskEnv5;
      end;
    end;
    DialArea5 := 1;
  end;
  if GetScreSave or (SessArea4<>0) then begin
    SetHelpTopic('TERMINAT.HLP', '');                                 { Select help for this screen. }
    UpdateMouseDrv2;
    StartClock(6);
    while GetScreSave or (SessArea4<>0) do begin
      if GetScreSave then begin
        FileArea10 := 0;
        SessArea := 0;
        LastKey := ScreSaveGetScreSave;
        SessArea := 1;
        FileArea10 := 1;
      end;
      if EngArea13=0 then begin
        if EngArea15<>0 then begin
          if LastKey=27 then begin                                    { Check the keyboard input. }
            close(PbFiArea18);
            NodeArea7 := ioresult;
            TermKeysUpdateTransfer(2);
            TermKeysUpdateTermKeys19('ASCII download complete', 1);
            EngArea15 := 0;
          end else if LastKey>=256 then begin
            TermKeysUpdateTermKeys19('Press ESC to stop ASCII download first', 1);
          end;
        end;
        FidoArea9 := false;
        if (LastKey=328) and GetWinPick4 then begin                   { Check the keyboard input. }
          UpdateTermScr;
          FidoArea9 := true;
        end else if SessArea4<>0 then begin
          LastKey := SessArea4;
          SessArea4 := 0;
        end else begin
          FidoArea9 := GetTermEngUpload;
        end;
        if not FidoArea9 then begin
          case LastKey of                                             { Check the keyboard input. }
            0..255: begin
              TermEngWriteWrite5;
            end;
            315..324, 389, 390: begin
              if LastKey>=389 then begin
                dec(LastKey, 64);
              end;
              SessArea7 := 1;
              TermEngWriteWrite10(CnstArea35View[LastKey-298], 0);
              SessArea7 := 0;
            end;
            340..349, 391, 392: begin
              if LastKey>=391 then begin                              { Check the keyboard input. }
                dec(LastKey, 41);
              end;
              SessArea7 := 1;
              TermEngWriteWrite10(CnstArea35View[LastKey-301], 0);
              SessArea7 := 0;
            end;
            350..359, 393, 394: begin
              if LastKey>=393 then begin
                dec(LastKey, 33);
              end;
              if GetWinPick4 or (SessArea2<>0) then begin
                SessArea2 := 0;
                { Check the keyboard input. }
                if UpdateApmiApmo4(CnstArea58View[LastKey-349])='@HELP' then begin
                  SetupIntlUpdateSetupIntl15;
                end else begin
                  for CallArea4 := 1 to 10 do begin
                    CnstArea54View[CallArea4].a := 0;
                  end;
                  FileArea11 := 0;
                  if CnstArea58View4[LastKey-349].a<>0 then begin
                    RunExternalProgram('', CnstArea58View[LastKey-349], 0, 0, 1);
                  end;
                end;
              end else begin
                TermEngWriteWrite10(CnstArea34View[LastKey-349], 0);
              end;
            end;
            272: begin
              DialogsUpdateDialogs20;
            end;
            273: begin
              ProtoMsgUpdateProtoMsg30;
            end;
            274: begin
              EngArea31 := not EngArea31;
              TermKeysUpdateTermKeys19('Local echo '+OnOff(EngArea31), 1);
            end;
            275: begin
              ModemEdUpdateDownload2(ExtPArea26);
            end;
            276: begin
              ModemEdUpdateTerminal2(StarArea27);
              if LastKey<>65535 then begin                            { Check the keyboard input. }
                TermKeysUpdateTermKeys23(ord(StarArea27));
                TermKeysUpdateTermKeys22;
                SessArea12 := CnstArea90View[ord(StarArea27)].a;
                ClearLoad(CnstArea40View[ord(StarArea27)].a);
              end;
              LastKey := 0;
            end;
            277: begin
              if SessArea6 then begin
                if CnstArea38View[ord(IemsArea11)].a<>0 then begin
                  PutString(EngArea8, '**EMSI_TCH3C60'#13);
                end;
                TermScrUpdateAbort(0);
              end else begin
                TermKeysUpdateTermKeys22;
                TermScrUpdateAbort(1);
              end;
            end;
            278: begin
              TermScrUpdateTermScr12;
            end;
            279: begin
              TermScrUpdateTermScr10(ord(EmulArea20), ord(EmulArea21));
            end;
            280: begin
              SetupGenUpdateSetupGen23;
            end;
            281: begin
              ModemEdUpdateBaud2;
            end;
            286: begin
              RunSmartPad4;
            end;
            287: begin
              LoginMacUpdateSend;
            end;
            288: begin
              UserProfUpdateUserProf15(-1);
            end;
            289: begin
              ChangeFileMgr(1);
            end;
            290: begin
              if GetWinPick4 then begin
                DialogsUpdateDialogs19;
              end else begin
                ScriptUIUpdateSelect;
              end;
            end;
            291: begin
              FidoArea9 := true;
              if SetuArea75<>0 then begin
                FidoArea9 := ConfirmChoice('Are you sure you want to hang-up', 0, 1);
              end;
              if FidoArea9 then begin
                TermKeysUpdateTermKeys18('Terminating call');
                ReportDialogsCarrier2(0);
                CloseWindow;
                RunTermEng3('Manual hangup');
                WinPickUpdateWinPick20;
              end;
            end;
            292: begin
              TermKeysUpdateDirectory(SetuArea94, SwapMode);
            end;
            293: begin
              ShowDialogs4;
            end;
            294: begin
              SetCapture(1);
            end;
            300: begin
              ReadSend;
            end;
            302: begin
              if not SessArea6 then begin
                TermKeysUpdateTermKeys22;
              end;
            end;
            303: begin
              SessArea4 := ShowDialogsMenu;
            end;
            304: begin
              UpdateTermScr;
            end;
            305: begin
              TermEngWriteWrite10(CnstArea32View[ord(IemsArea11)].a+#13, 0);
              TermKeysUpdateTermKeys20('Active username send ('+CnstArea32View[ord(IemsArea11)].a+')', 7, 1);
            end;
            306: begin
              TermScrUpdateTermScr14;
            end;
            360: begin
              inc(FidoArea11);
              if FidoArea11>4 then begin
                FidoArea11 := 1;
              end;
            end;
            361: begin
              inc(ExtPArea28);
              if ExtPArea28>6 then begin
                ExtPArea28 := 1;
              end;
            end;
            362: begin
              KeysArea13 := 1;
            end;
            363: begin
              IemsiUnpackDateSession(0);
            end;
            364: begin
              ShowFileTagsScreen;
              TermEngGetTermEng11(DialArea20, DialArea21);
            end;
            365: begin
              RunFileTags5(false);
            end;
            366: begin
              if SessArea6 then begin
                TermScrUpdateAbort(0);
              end;
              FidoMailUpdateFidoMail18(0, '', 0);
            end;
            367: begin
              if SessArea6 then begin
                TermScrUpdateAbort(0);
              end;
              UpdateHostMail2;
            end;
            368: begin
              SetHistory;
            end;
            369: begin
              ShowCdPlayerTime;
            end;
            395: begin
              FidoMailUpdateFidoMail12;
            end;
            396: begin
              FaxRecvAllocBufferFile;
            end;
            373: begin
              if DgroArea174<>0 then begin
                ProtoMsgOpenTime;
              end else begin
                TermKeysUpdateTermKeys18('Sending Break');
                UartArea41(EngArea8);
                WaitTicks(10);
                CloseWindow;
              end;
            end;
            376: begin
              EngArea50 := not EngArea50;
              if EngArea50 then begin
                StarArea2 := StarArea2 or 1;
              end else begin
                StarArea2 := StarArea2 and 254;
              end;
              TermKeysUpdateTermKeys19('Sound '+UpdateApmiApmo4(OnOff(EngArea50)), 1);
            end;
            377: begin
              UpdateBuffer;
            end;
            378: begin
              SessArea12 := not SessArea12;
              FidoArea9 := SessArea12;
              DialogsUpdateDialogs18;
              SessArea12 := FidoArea9;
            end;
            379: begin
              EngArea30 := not EngArea30;
              TermKeysUpdateTermKeys19('Logfile '+UpdateApmiApmo4(OnOff(EngArea30)), 1);
            end;
            380: begin
              EngArea32 := not EngArea32;
              TermKeysUpdateTermKeys19('Add linefeeds '+UpdateApmiApmo4(OnOff(EngArea32)), 1);
            end;
            381: begin
              if StarArea11<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                SessArea15 := not SessArea15;
                SessArea11 := SessArea15;
                TermKeysUpdateTermKeys19('IEMSI '+UpdateApmiApmo4(OnOff(SessArea15)), 1);
              end;
            end;
            382: begin
              EngArea27 := not EngArea27;
              SetuArea76 := EngArea27;
              TermKeysUpdateTermKeys19('Change statusline (Ctrl) '+UpdateApmiApmo4(OnOff(SetuArea76)), 1);
            end;
            383: begin
              EngArea28 := not EngArea28;
              SetuArea77 := EngArea28;
              TermKeysUpdateTermKeys19('Change statusline (Alt) '+UpdateApmiApmo4(OnOff(SetuArea77)), 1);
            end;
            384: begin
              EngArea29 := not EngArea29;
              SetuArea78 := EngArea29;
              TermKeysUpdateTermKeys19('Change statusline (Ctrl+Shift) '+UpdateApmiApmo4(OnOff(SetuArea78)), 1);
            end;
            385: begin
              SessArea10 := not SessArea10;
              TermKeysUpdateTermKeys19('Auto open capture  '+UpdateApmiApmo4(OnOff(SessArea10)), 1);
            end;
            387: begin
              UpdateKeyboard;
            end;
          end;
        end;
      end else begin
        SetTermEng8(LastKey, 0);
      end;
    end;
    StartClock(6);                                                    { Mark the start of the interval. }
    if SetuArea80<>0 then begin
      UpdateMouseDrv;
    end;
  end;
  if not SessArea6 and (KeysArea29 in [1..9, 12]) then begin
    RunTermEmul11(0, 0);
  end;
  if CompArea4(EngArea8)<>0 then begin
    EngArea38 := 1;
    UpdateMouseDrv2;
    NewTimerSecs(SessArea16, 1);
    { Test for timeout. }
    while (CompArea4(EngArea8)<>0) and not TimerExpired(SessArea16View) do begin
      if not GetScreSave then begin
        NewTimerSecs(SessArea16, 1);
      end;
      if TermEngGetTermEng9(HostArea7) then begin
        EngArea47(ord(HostArea7));
        if ScriArea<>0 then begin
          if (EngArea18=1) and (UpdateApmiApmo4(DgroArea173)<>UpdateApmiApmo4(HostArea7)) then begin
            TermEngWriteSend(EngArea19, EngArea18);
          end else begin
            { Extract the required part of the string. }
            EngArea19View2 := copy(EngArea19View2, 2, 79)+HostArea7;
          end;
        end;
      end;
    end;
    if SetuArea80<>0 then begin
      UpdateMouseDrv;
    end;
  end else begin
    TaskEnvUpdateTaskEnv5;
  end;
  UpdateScroll;
  if ProtArea45<>0 then begin
    { Locate the text in the string. }
    if (SessArea14<>0) and ((ProtArea41<>0) and (pos('**'#24'B01', HostLine)<>0)) then begin
      if SessArea8<>0 then begin
        XferArea2 := 2;
      end else begin
        XferArea2 := 1;
      end;
      TermEngClearBuffer;
      XferWinUpdateXferWin7;
    end else if (SessArea14<>0) and ((pos('ZAP', copy(HostLine, 200, 55))<>0) and (pos(ProtArea40, HostLine)<>0)) or (
  SessArea8<>0) and (
    pos('**'#24'B0', HostLine)<>0) then begin
      ExtPArea2 := XferArea7;
      ExtProtoUpdateExtProto10(longint(EngArea8), 1, 10, 0, '');
    end else if (SessArea13<>0) and (pos(ProtArea40, HostLine)<>0) then begin
      ExtPArea2 := XferArea7;
      ExtProtoUpdateExtProto10(longint(EngArea8), 1, 6, 0, '');
    end else begin
      for PbFiArea := 11 to 22 do begin
        { Locate the text in the string. }
        if CnstArea15View[PbFiArea].a and ((CnstArea65View[PbFiArea].a<>0) and ((CnstArea60View[PbFiArea].a<>#0) and (pos(
    CnstArea60View4[PbFiArea].a, HostLine)<>0))) then begin
          TermKeysUpdateTermKeys20('Auto-download: '+CnstArea17View[PbFiArea].a, 4, 1);
          XferWinUpdateDownload(PbFiAreaValue);
          fillchar(HostLine, 256, 0);
          HostLineValue := 255;
          StartClock(6);
        end;
      end;
    end;
  end;
  if TimerExpired(EngArea58) then begin                               { Test for timeout. }
    TermEngUpdateTermEng27;
  end;
  if not DialArea25 and UpperTermEng then begin
    DrawDialogsCall(PbFiArea2Text);
  end;
  if pos('**E', HostLine)<>0 then begin
    if DialArea25 and (SessArea11 and ((IemsArea=0) and (ElapsedSecs(1)<90))) then begin
      if pos('**EMSI_IRQ8E08'#13, UpdateApmiApmo4(HostLine))<>0 then begin
        WinPickUpdateWinPick20;
        if CnstArea32View3[ord(IemsArea11)].a<>0 then begin
          IemsiAllocBufferServer;
        end else begin
          TermKeysUpdateTermKeys19('No username defined, IEMSI aborted', 1);
          SessArea11 := false;
        end;
      end;
      if IemsArea<>0 then begin
        LogiArea3 := 0;
      end;
    end;
    if CnstArea38View[ord(IemsArea11)].a<>0 then begin
      { Locate the text in the string. }
      if pos('**EMSI_CHTF5D4'#13, UpdateApmiApmo4(HostLine))<>0 then begin
        TermEngClearBuffer;
        WaitTicks(20);
        TermEngWriteWrite10('**EMSI_ACKA490'#13, 0);
        if not SessArea6 then begin
          TermScrUpdateAbort(0);
          TermKeysUpdateTermKeys20('(Alt-Y) Chat requested', 10, 0);
        end;
      end;
      if pos('**EMSI_TCH3C60'#13, UpdateApmiApmo4(HostLine))<>0 then begin
        TermEngClearBuffer;
        WaitTicks(20);
        TermEngWriteWrite10('**EMSI_ACKA490'#13, 0);
        if SessArea6 then begin
          TermKeysUpdateTermKeys19('(Alt-Y) Chat terminate requested', 0);
          TermScrUpdateAbort(0);
        end;
      end;
    end;
  end;
  if (LogiArea3<>0) and DialArea25 then begin
    LogiDeteUpdateError;
  end;
  if pos(#13#13#13'TQ'#8#8, HostLine)<>0 then begin                   { Locate the text in the string. }
    TermKeysUpdateTermKeys17;
  end;
  if KeysArea13<>0 then begin
    TermKeysUpdateKey3;
  end;
  if DgroArea167<>0 then begin
    ReadTimeTermKeys;
  end;
  if TimerExpired(EngArea57) then begin
    TermEngReadDate;
  end;
  if LastKey=301 then begin                                           { Check the keyboard input. }
    LoginMacUpdateCarrier;
  end;
end;


procedure ExitTermSess;

begin
  NewTimerSecs(EngArea57Value, 5);
  NewTimerSecs(EngArea58Value, 60);
  TermKeysUpdateConvert(StarArea47);
  if LastKey<>65535 then begin                                        { Check the keyboard input. }
    repeat
      CloseDownload;
    until (LastKey>=65534) or (HostArea4<>0);
  end;
  if (HostArea4=250) and GetApCom3(longint(EngArea8)) then begin
    TermKeysUpdateTermKeys18('Inactivity, hanging up');
    ReportDialogsCarrier2(0);
    CloseWindow;
  end;
  RunStartup3;
  halt(HostArea4);
end;

end.
