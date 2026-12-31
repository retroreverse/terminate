{ Terminal session loop. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermSess;
interface
uses Imports;
procedure CloseDownload;
procedure ExitTermSess;
implementation

{ Fill the buffer at HostLine. }
procedure CloseDownload;

begin
  TermEngGetTermEng11(FidoArea20, FidoArea21);
  DialArea23 := GetApCom3(longint(EngArea8));
  if (ScrArea9=0) and DialArea23 then begin
    DeviDialUpdateConnect;
  end;
  if (ScrArea9<>0) and not DialArea23 then begin
    RunTermEng3('Offline'#13#10);
    ReportDialogsCarrier(nil);
    if LastKey=65264 then begin                                       { Check the keyboard input. }
      UserProfUpdateUserProf15(-1);
    end;
  end;
  if (SetuArea78<>0) and (GetMouseDrv and (EngArea13=0)) then begin
    DialArea5 := 0;
    SessArea5 := GetMouseDrv2;
    if ((SessArea5=61184) or (SessArea5=60928)) and ((MouseKeys=ScreenRows) and (SessArea3=ScreenCols)) then begin
      SessArea5 := ShowDialogsMenu;
    end else if (SessArea5=61184) or (SessArea5=60928) and (MouseKeys<>ScreenRows) then begin
      if SessArea5=61184 then begin
        HostArea12 := chr(13);
      end else begin
        HostArea12 := chr(32);
      end;
      CallArea4 := ord(GetMouseDrv5);
      FileArea19 := CallArea4Ch;
      IemsArea2 := CallArea4;
      UserArea12 := GetMouseDrv6;
      MouseDrvUpdateMouseDrv17;
      for PbFiArea := 1 to ord(ScreenCols) do begin                   { Allow for the width of the current screen. }
        PbFiArea2View[PbFiArea] := ReadCellAttr(PbFiAreaValue, ord(UserArea12Ch));
      end;
      MouseDrvUpdateMouseDrv16;
      while not GetMouseDrv4(1, PbFiArea, SessArea3, MouseKeys) and not GetMouseDrv4(2, PbFiArea, SessArea3, MouseKeys)
  do begin
        if ord(GetMouseDrv5)<>IemsArea2 then begin
          MouseDrvUpdateMouseDrv17;
          FileArea19 := CallArea4Ch;
          SessArea10 := GetMouseDrv5;
          IemsArea2 := ord(SessArea10);
          if SessArea10<FileArea19 then begin
            DialArea19 := ord(FileArea19);
            FileArea19 := SessArea10;
            SessArea10 := DialArea19Ch;
          end;
          for PbFiArea := 1 to ord(ScreenCols) do begin               { Allow for the width of the current screen. }
            PutCellAttr(PbFiAreaValue, ord(UserArea12Ch), PbFiArea2View[PbFiArea]);
          end;
          ColourRect(ord(FileArea19), ord(UserArea12Ch), ord(SessArea10), ord(UserArea12Ch), ord(ModeArea38));
        end;
      end;
      MouseDrvUpdateMouseDrv17;
      for PbFiArea := 1 to ord(ScreenCols) do begin
        PutCellAttr(PbFiAreaValue, ord(UserArea12Ch), PbFiArea2View[PbFiArea]);
      end;
      MouseDrvUpdateMouseDrv16;
      if CallArea4<>IemsArea2 then begin
        PbFiArea2 := chr(0);
        for PbFiArea := ord(FileArea19) to ord(SessArea10) do begin
          PbFiArea2Text := PbFiArea2Text+ReadCellChar(PbFiAreaValue, ord(UserArea12Ch));
        end;
        TermEngWriteWrite10(PbFiArea2Text, 0);
        WinPickCopyText(PbFiArea2Text);
      end else if SessArea13 and ((ord(ScreenRows)=UserArea12) and (((ord(ScreenCols)-80) shr 1+4=integer(CallArea4)) and
  (SessArea6=1)))
    then begin
        if KeyPalette=65 then begin
          SessionKeys := UpdateApmiApmo3(SessionKeys);
          SessionRows := 24;
        end else begin
          SessionKeys := UpdateApmiApmo4(SessionKeys);
          SessionRows := 25;
        end;
        TermEngGetTermEng11(FidoArea20, FidoArea21);
      end else if SessArea13 and ((ord(ScreenRows)=UserArea12) and (SessArea6<>0)) then begin
        FaxCArea30(EngArea8, ord(ReadCellChar(ord(CallArea4Ch), ord(UserArea12Ch))));
      end else begin
        InfoArea4 := ReadCellChar(ord(CallArea4Ch), ord(UserArea12Ch));
        if InfoArea4<>' ' then begin
          FaxCArea30(EngArea8, ord(InfoArea4));
        end else begin
          FileArea19 := CallArea4Ch;
          SessArea10 := FileArea19;
          while (ReadCellChar(ord(FileArea19), ord(UserArea12Ch))=' ') and (FileArea19<'Q') do begin
            inc(FileArea19);
          end;
          while (ReadCellChar(ord(SessArea10), ord(UserArea12Ch))=' ') and (SessArea10>#0) do begin
            dec(SessArea10);
          end;
          { Allow for the width of the current screen. }
          if (SessArea10=#0) and (FileArea19>ScreenCols) then begin
            FaxCArea30(EngArea8, ord(HostArea12));
          end else if SessArea10=#0 then begin
            FaxCArea30(EngArea8, ord(ReadCellChar(ord(FileArea19), ord(UserArea12Ch))));
          end else if FileArea19>ScreenCols then begin
            FaxCArea30(EngArea8, ord(ReadCellChar(ord(SessArea10), ord(UserArea12Ch))));
          end else if ord(FileArea19)-CallArea4<CallArea4-ord(SessArea10) then begin
            FaxCArea30(EngArea8, ord(ReadCellChar(ord(FileArea19), ord(UserArea12Ch))));
          end else begin
            FaxCArea30(EngArea8, ord(ReadCellChar(ord(SessArea10), ord(UserArea12Ch))));
          end;
        end;
      end;
    end else if (SessArea5=60928) and (SessArea13 and (MouseKeys=ScreenRows)) then begin
      if SessArea3=#1 then begin
        SessArea5 := 65535;
      end else begin
        inc(SessArea6);
        if SessArea6>3 then begin
          SessArea6 := 0;
        end;
        TermEngGetTermEng11(FidoArea20, FidoArea21);
        while not GetMouseDrv4(2, PbFiArea, SessArea3, MouseKeys) do begin
          TaskEnvUpdateTaskEnv5;
        end;
      end;
    end;
    DialArea5 := 1;
  end;
  if GetScreSave or (SessArea5<>0) then begin
    SetHelpTopic('TERMINAT.HLP', '');                                 { Select help for this screen. }
    MouseDrvUpdateMouseDrv17;
    StartClock(6);
    while GetScreSave or (SessArea5<>0) do begin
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
            NodeArea8 := ioresult;
            TermKeysUpdateTransfer(2);
            TermKeysUpdateTermKeys19('ASCII download complete', 1);
            EngArea15 := 0;
          end else if LastKey>=256 then begin
            TermKeysUpdateTermKeys19('Press ESC to stop ASCII download first', 1);
          end;
        end;
        FidoArea18 := false;
        if (LastKey=328) and GetWinPick4 then begin                   { Check the keyboard input. }
          UpdateTermScr;
          FidoArea18 := true;
        end else if SessArea5<>0 then begin
          LastKey := SessArea5;
          SessArea5 := 0;
        end else begin
          FidoArea18 := GetTermEngUpload;
        end;
        if not FidoArea18 then begin
          case LastKey of                                             { Check the keyboard input. }
            0..255: begin
              TermEngWriteWrite5;
            end;
            315..324, 389, 390: begin
              if LastKey>=389 then begin
                dec(LastKey, 64);
              end;
              SessArea8 := 1;
              TermEngWriteWrite10(CnstArea35View[LastKey-298], 0);
              SessArea8 := 0;
            end;
            340..349, 391, 392: begin
              if LastKey>=391 then begin                              { Check the keyboard input. }
                dec(LastKey, 41);
              end;
              SessArea8 := 1;
              TermEngWriteWrite10(CnstArea35View[LastKey-301], 0);
              SessArea8 := 0;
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
                  FileArea16 := 0;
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
              EngArea33 := not EngArea33;
              TermKeysUpdateTermKeys19('Local echo '+OnOff(EngArea33), 1);
            end;
            275: begin
              ModemEdUpdateDownload2(ExtPArea29);
            end;
            276: begin
              ModemEdUpdateTerminal2(StarArea30);
              if LastKey<>65535 then begin                            { Check the keyboard input. }
                TermKeysUpdateTermKeys23(ord(StarArea30));
                TermKeysUpdateTermKeys22;
                SessArea13 := CnstArea90View[ord(StarArea30)].a;
                ClearLoad(CnstArea40View[ord(StarArea30)].a);
              end;
              LastKey := 0;
            end;
            277: begin
              if SessArea7 then begin
                if CnstArea38View[ord(IemsArea13)].a<>0 then begin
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
              TermScrUpdateTermScr10(ord(EmulArea21), ord(EmulArea22));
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
              FidoArea18 := true;
              if SetuArea73<>0 then begin
                FidoArea18 := ConfirmChoice('Are you sure you want to hang-up', 0, 1);
              end;
              if FidoArea18 then begin
                TermKeysUpdateTermKeys18('Terminating call');
                ReportDialogsCarrier2(0);
                CloseWindow;
                RunTermEng3('Manual hangup');
                WinPickUpdateWinPick20;
              end;
            end;
            292: begin
              TermKeysUpdateDirectory(SetuArea92, SwapMode);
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
              if not SessArea7 then begin
                TermKeysUpdateTermKeys22;
              end;
            end;
            303: begin
              SessArea5 := ShowDialogsMenu;
            end;
            304: begin
              UpdateTermScr;
            end;
            305: begin
              TermEngWriteWrite10(CnstArea32View[ord(IemsArea13)].a+#13, 0);
              TermKeysUpdateTermKeys20('Active username send ('+CnstArea32View[ord(IemsArea13)].a+')', 7, 1);
            end;
            306: begin
              TermScrUpdateTermScr14;
            end;
            360: begin
              inc(FidoArea23);
              if FidoArea23>4 then begin
                FidoArea23 := 1;
              end;
            end;
            361: begin
              inc(ExtPArea31);
              if ExtPArea31>6 then begin
                ExtPArea31 := 1;
              end;
            end;
            362: begin
              KeysArea11 := 1;
            end;
            363: begin
              IemsiUnpackDateSession(0);
            end;
            364: begin
              ShowFileTagsScreen;
              TermEngGetTermEng11(FidoArea20, FidoArea21);
            end;
            365: begin
              RunFileTags5(false);
            end;
            366: begin
              if SessArea7 then begin
                TermScrUpdateAbort(0);
              end;
              FidoMailUpdateFidoMail18(0, '', 0);
            end;
            367: begin
              if SessArea7 then begin
                TermScrUpdateAbort(0);
              end;
              HostMailUpdateHostMail15;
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
              if DgroArea302<>0 then begin
                ProtoMsgOpenTime;
              end else begin
                TermKeysUpdateTermKeys18('Sending Break');
                UartArea42(EngArea8);
                WaitTicks(10);
                CloseWindow;
              end;
            end;
            376: begin
              EngArea52 := not EngArea52;
              if EngArea52 then begin
                StarArea2 := StarArea2 or 1;
              end else begin
                StarArea2 := StarArea2 and 254;
              end;
              TermKeysUpdateTermKeys19('Sound '+UpdateApmiApmo4(OnOff(EngArea52)), 1);
            end;
            377: begin
              UpdateBuffer;
            end;
            378: begin
              SessArea13 := not SessArea13;
              FidoArea18 := SessArea13;
              DialogsUpdateDialogs18;
              SessArea13 := FidoArea18;
            end;
            379: begin
              EngArea32 := not EngArea32;
              TermKeysUpdateTermKeys19('Logfile '+UpdateApmiApmo4(OnOff(EngArea32)), 1);
            end;
            380: begin
              EngArea34 := not EngArea34;
              TermKeysUpdateTermKeys19('Add linefeeds '+UpdateApmiApmo4(OnOff(EngArea34)), 1);
            end;
            381: begin
              if StarArea12<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                SessArea18 := not SessArea18;
                SessArea12 := SessArea18;
                TermKeysUpdateTermKeys19('IEMSI '+UpdateApmiApmo4(OnOff(SessArea18)), 1);
              end;
            end;
            382: begin
              EngArea29 := not EngArea29;
              SetuArea74 := EngArea29;
              TermKeysUpdateTermKeys19('Change statusline (Ctrl) '+UpdateApmiApmo4(OnOff(SetuArea74)), 1);
            end;
            383: begin
              EngArea30 := not EngArea30;
              SetuArea75 := EngArea30;
              TermKeysUpdateTermKeys19('Change statusline (Alt) '+UpdateApmiApmo4(OnOff(SetuArea75)), 1);
            end;
            384: begin
              EngArea31 := not EngArea31;
              SetuArea76 := EngArea31;
              TermKeysUpdateTermKeys19('Change statusline (Ctrl+Shift) '+UpdateApmiApmo4(OnOff(SetuArea76)), 1);
            end;
            385: begin
              SessArea11 := not SessArea11;
              TermKeysUpdateTermKeys19('Auto open capture  '+UpdateApmiApmo4(OnOff(SessArea11)), 1);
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
    if SetuArea78<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end;
  end;
  if HostArea6=0 then begin
    if not SessArea7 and (KeysArea27 in [1..9, 12]) then begin
      RunTermEmul11(0, 0);
    end;
    if CompArea5(EngArea8)<>0 then begin
      EngArea40 := 1;
      MouseDrvUpdateMouseDrv17;
      NewTimerSecs(SessArea19, 1);
      { Test for timeout. }
      while (CompArea5(EngArea8)<>0) and not TimerExpired(SessArea19View) do begin
        if not GetScreSave then begin
          NewTimerSecs(SessArea19, 1);
        end;
        if TermEngGetTermEng9(HostArea12) then begin
          EngArea49(ord(HostArea12));
          if ScriArea2<>0 then begin
            if (EngArea18=1) and (UpdateApmiApmo4(DgroArea301)<>UpdateApmiApmo4(HostArea12)) then begin
              TermEngWriteSend(EngArea19, EngArea18);
            end else begin
              { Extract the required part of the string. }
              EngArea19View2 := copy(EngArea19View2, 2, 79)+HostArea12;
            end;
          end;
        end;
      end;
      if SetuArea78<>0 then begin
        MouseDrvUpdateMouseDrv16;
      end;
    end else begin
      TaskEnvUpdateTaskEnv5;
    end;
    UpdateScroll;
    if ProtArea43<>0 then begin
      { Locate the text in the string. }
      if (SessArea17<>0) and ((ProtArea39<>0) and (pos('**'#24'B01', HostLine)<>0)) then begin
        if SessArea9<>0 then begin
          XferArea4 := 2;
        end else begin
          XferArea4 := 1;
        end;
        TermEngClearBuffer;
        XferWinUpdateXferWin7;
      end else if (SessArea17<>0) and ((pos('ZAP', copy(HostLine, 200, 55))<>0) and (pos(ProtArea38, HostLine)<>0)) or (
  SessArea9<>0)
    and (pos('**'#24'B0', HostLine)<>0) then begin
        ExtPArea2 := XferArea9;
        ExtProtoUpdateExtProto10(longint(EngArea8), 1, 10, 0, '');
      end else if (SessArea16<>0) and (pos(ProtArea38, HostLine)<>0) then begin
        ExtPArea2 := XferArea9;
        ExtProtoUpdateExtProto10(longint(EngArea8), 1, 6, 0, '');
      end else begin
        for PbFiArea := 11 to 22 do begin
          { Locate the text in the string. }
          if CnstArea15View[PbFiArea].a and ((CnstArea65View[PbFiArea].a<>0) and ((CnstArea60View[PbFiArea].a<>#0) and (
  pos(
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
    if TimerExpired(EngArea61) then begin                             { Test for timeout. }
      TermEngUpdateTermEng27;
    end;
    if not DialArea23 and (UpperTermEng and (EngArea24<>#5)) then begin
      DrawDialogsCall(PbFiArea2Text);
    end;
    if pos('**E', HostLine)<>0 then begin
      if DialArea23 and (SessArea12 and ((HostArea9=0) and (ElapsedSecs(1)<90))) then begin
        if pos('**EMSI_IRQ8E08'#13, UpdateApmiApmo4(HostLine))<>0 then begin
          WinPickUpdateWinPick20;
          if CnstArea32View3[ord(IemsArea13)].a<>0 then begin
            IemsiAllocBufferServer;
          end else begin
            TermKeysUpdateTermKeys19('No username defined, IEMSI aborted', 1);
            SessArea12 := false;
          end;
        end;
        if HostArea9<>0 then begin
          LogiArea3 := 0;
        end;
      end;
      if CnstArea38View[ord(IemsArea13)].a<>0 then begin
        { Locate the text in the string. }
        if pos('**EMSI_CHTF5D4'#13, UpdateApmiApmo4(HostLine))<>0 then begin
          TermEngClearBuffer;
          WaitTicks(20);
          TermEngWriteWrite10('**EMSI_ACKA490'#13, 0);
          if not SessArea7 then begin
            TermScrUpdateAbort(0);
            TermKeysUpdateTermKeys20('(Alt-Y) Chat requested', 10, 0);
          end;
        end;
        if pos('**EMSI_TCH3C60'#13, UpdateApmiApmo4(HostLine))<>0 then begin
          TermEngClearBuffer;
          WaitTicks(20);
          TermEngWriteWrite10('**EMSI_ACKA490'#13, 0);
          if SessArea7 then begin
            TermKeysUpdateTermKeys19('(Alt-Y) Chat terminate requested', 0);
            TermScrUpdateAbort(0);
          end;
        end;
      end;
    end;
    if (LogiArea3<>0) and DialArea23 then begin
      LogiDeteUpdateError;
    end;
    if pos(#13#13#13'TQ'#8#8, HostLine)<>0 then begin                { Locate the text in the string. }
      TermKeysUpdateTermKeys17;
    end;
    if KeysArea11<>0 then begin
      TermKeysUpdateKey3;
    end;
    if DgroArea297<>0 then begin
      ReadTimeTermKeys;
    end;
    if TimerExpired(EngArea60) then begin
      TermEngReadDate;
    end;
    if LastKey=301 then begin                                         { Check the keyboard input. }
      LoginMacUpdateCarrier;
    end;
  end;
end;


{ Call NewTimerSecs and TermKeysUpdateConvert. }
procedure ExitTermSess;

begin
  NewTimerSecs(EngArea60Value, 5);
  NewTimerSecs(EngArea61Value, 60);
  TermKeysUpdateConvert(StarArea49);
  if LastKey<>65535 then begin                                        { Check the keyboard input. }
    repeat
      CloseDownload;
    until (LastKey>=65534) or (HostArea6<>0);
  end;
  if (HostArea6=250) and GetApCom3(longint(EngArea8)) then begin
    TermKeysUpdateTermKeys18('Inactivity, hanging up');
    ReportDialogsCarrier2(0);
    CloseWindow;
  end;
  RunStartup3;
  halt(HostArea6);
end;

end.
