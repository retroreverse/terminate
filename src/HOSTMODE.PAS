{ Host sessions and remote commands. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit HostMode;
interface
uses TTypes;
function UpperHostModeFax: byte;
procedure RunHostMode;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, TermUI, RegInfo, TermUtil, AnsiAttr, FaxRecv,
  FaxSetup, FaxClass, TermEng, TermEmul, CpuProbe, NumFmt, XferWin, FileUtil, ApAbsPcl, ApCom, WinPick, KeyInput, TaskEnv,
  Windows, MenuFmt, StrUtil, OpCrt;
var
  ConfFlagCount: longint absolute ConfFlag;
  ConfFlagPtr: pointer absolute ConfFlag;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  WeekdayNamesBuffer: array[0..1] of TStr9 absolute WeekdayNames;
  BusySpinnerBuffer: array[0..1] of byte absolute BusySpinner;
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  CpuPPosnValue: byte absolute CpuPPosn;
  XferArea2Value: byte absolute XferArea2;
  XferAddrCount: longint absolute XferAddr;
  TaskFlagView: shortint absolute TaskFlag;
  EngTotalPtr: pointer absolute EngTotal;
  KeysFlag11Text: string absolute KeysFlag11;
  DialFlag11View: TStr1 absolute DialFlag11;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  DialBuf3View: TStr20 absolute DialBuf3;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  Slot17: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag30;
  Slot18: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag31;
  UserArea9Value: byte absolute UserArea9;
  UserBuf2Text: string absolute UserBuf2;
  UserBuf3Buffer: array[0..1] of TStr53 absolute UserBuf3;
  InfoBuf9View: TStr50 absolute InfoBuf9;
  Slot129: array[0..1] of record v: byte; f: array[1..53] of byte end absolute UserBuf4;
  UserBuf4Buffer: array[0..1] of TStr53 absolute UserBuf4;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot73: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf8;
  UserBuf8Buffer: array[0..1] of TStr189 absolute UserBuf8;
  Slot85: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag25;
  Slot86: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag26;
  Slot87: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag27;
  UserBuf10Buffer: array[0..1] of TStr189 absolute UserBuf10;
  FidoStreamValue: byte absolute FidoStream;
  FidoStreamView: file absolute FidoStream;
  FileNum19Value: byte absolute FileNum19;
  SetuNum5Value: byte absolute SetuNum5;
  CallTotal3Value: byte absolute CallTotal3;
  CallTotal3Word: word absolute CallTotal3;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
  Slot106: array[0..1] of record v: byte; f: array[1..79] of byte end absolute HostBuf3;
  HostBuf3Buffer: array[0..1] of TStr79 absolute HostBuf3;
  InfoArea191Value: byte absolute InfoArea191;
  InfoFlag90View: TStr79 absolute InfoFlag90;
  InfoArea192Value: byte absolute InfoArea192;
  InfoArea193Value: byte absolute InfoArea193;
  FidoArea3Value: byte absolute FidoArea3;
  NodeArea2Value: byte absolute NodeArea2;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Text: string absolute FidoFlag27;
  ProgFlagView: TStr80 absolute ProgFlag;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Fold the text to upper case. }
function UpperHostModeFax: byte;
begin
  UpperHostModeFax := 0;
  if (HostFlag5<>0) and (((pos(TermUtilFindText(UserBuf2Text), UpperString(KeysFlag11Text)))<>0) or (pos('+FCON',
  KeysFlag11Text)<>0) or (
pos('FAX', KeysFlag11Text)<>0) or (pos('CED', KeysFlag11Text)<>0)) then begin
    TermEngClearBuffer;
    if UserFlag12<>0 then begin
      RunFaxRecv6(1);
    end else begin
      RunExternalProgram('', InfoBuf9View, 0, 0, 1);
    end;
    UpperHostModeFax := 1;
  end;
end;
{ Call the host session. }
procedure RunHostMode;
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Val5: byte;
  Val6: byte absolute Val5;
  Val7: byte;
  Val8: byte absolute Val7;
  Val9: byte;
  Val10: byte absolute Val9;
  Val11: byte;
  Val12: byte absolute Val11;
  Buf190: array[1..46] of byte;
  Val13: byte;
  Val14: byte absolute Val13;
  Val15: byte;
  Temp: TStr46 absolute Val15;
  Buf191: array[1..48] of byte;
  Temp2: TStr46 absolute Buf191;
  Val16: byte;
  Val17: byte absolute Val16;
  Val18: byte;
  Val19: byte absolute Val18;
  Val20: byte;
  Val21: byte absolute Val20;
  { Set the host session. }
  procedure SetHostMode2;
  begin
    if Val10<>0 then begin
      if Val21<>0 then begin
        PutString(EngTotalPtr, #27'[2J');
      end else begin
        PutString(EngTotalPtr, #12);
      end;
    end;
    ClearWindow;
    RunTermEmul11(1, 1);
    Val2 := 0;
    FidoFlag23 := 0;
  end;
  { Scan the host session. }
  procedure ScanHostMode2;
  begin
    ScanWinPick2;
    if Val10<>0 then begin
      while TermEngCopyData(HostFlag6)<>0 do begin
      end;
      TermEngClearBuffer;
    end;
  end;
  { Return the host session. }
  function GetHostMode2(Val22: string): string;
  var
    Buf192: array[1..80] of byte;
    Val23: byte absolute Buf192;
    Temp3: TStr79 absolute Buf192;
  begin
    Val23 := 0;
    if Val21<>0 then begin
      if TermUtilFindFile(Val22+'.ANS')<>0 then begin
        Temp3 := UtilFlag6View+Val22+'.ANS';
      end else begin
        if FileExists(Val22+'.ANS')<>0 then begin
          Temp3 := Val22+'.ANS';
        end;
      end;
    end;
    if (Val21=0) or (Val23=0) then begin
      if TermUtilFindFile(Val22+'.ASC')<>0 then begin
        Temp3 := UtilFlag6View+Val22+'.ASC';
      end else begin
        if FileExists(Val22+'.ASC')<>0 then begin
          Temp3 := Val22+'.ASC';
        end;
      end;
    end;
    GetHostMode2 := Temp3;
  end;
  { Return the host session. }
  function GetHostMode: byte;
  begin
    GetHostMode := byte((KeyReady<>0) or (UIAddr3View(EngTotal)<>0));
  end;
  { Allow for the width of the current screen. }
  function DrawHostMode(Val22: byte): word;
  begin
    LastKey := 0;
    while LastKey=0 do begin
      if (KeyReady=0) and (Val10<>0) and (GetApCom3(EngTotal)=0) then begin
        if UserFlag10<>0 then begin
          ShowTermUtilTransfer(3);
        end;
        ReportDialogsCarrier2(0);
        LastKey := 291;
      end;
      if LastKey<>291 then begin
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
          if LastKey=292 then begin
            ShellInDirectory(SetuArea3);
          end else begin
            if LastKey=277 then begin
              WriteColourAt(ScreenCols - 10, ScreenRows - 2, FileFlag16, '         ');
              UserFlag51 := SetuFlag33;
              SetHostMode2;
              ShowTermUIScreen(1);
              LastKey := 0;
              while LastKey<>277 do begin
                while KeyReady<>0 do begin
                  LastKey := ReadKeyCode;
                  if LastKey<>277 then begin
                    PositionTermEng3(WinPFlag8);
                  end;
                end;
                while TermEngCopyData(HostFlag6)<>0 do begin
                  PositionTermEng4(HostFlag6);
                end;
              end;
              PutString(EngTotalPtr, '**EMSI_TCH3C60'#13);
              ShowTermUIScreen(0);
              WaitTicks(50);
              TermEngClearBuffer;
              ScanHostMode2;
              LastKey := 13;
            end;
          end;
        end else begin
          if UIAddr3View(EngTotal)<>0 then begin
            InfoAddrView(EngTotal, @HostFlag6);
            LastKey := HostFlag6;
          end;
        end;
      end;
    end;
    if Val22<>0 then begin
      LastKey := GetWinPick10(LastKey);
    end;
    DrawHostMode := LastKey;
  end;
  { Write host text. }
  procedure WriteHostText(Val22: string);
  var
    Val24: byte;
    Val25: byte absolute Val24;
  begin
    for Val25 := 1 to TOctetView5(Val22).v do begin
      PositionTermEng4(TOctetView4(Val22).v[Val25]);
    end;
    if Val10<>0 then begin
      PutString(EngTotalPtr, Val22);
    end;
  end;
  { Check the file operation. }
  procedure HostModeAssignFilePath(Val22: string);
  var
    Buf193: array[1..256] of byte;
    Temp4: text absolute Buf193;
    Buf194: array[1..258] of byte;
    Buf195: array[0..1] of byte absolute Buf194;
    Val26: byte absolute Buf194;
    Temp5: string absolute Buf194;
  begin
    Temp5 := GetHostMode2(Val22);
    if Val26<>0 then begin
      assign(Temp4, Temp5);
      reset(Temp4);
      if ioresult=0 then begin
        {$I+}while (byte(eof(Temp4)))=0 do begin{$I-}
          {$I+}readln(Temp4, Temp5); {$I-}
          FileNum19 := pos('$PATH', Temp5);
          if FileNum19<>0 then begin
            delete(Temp5, FileNum19, 5);
            insert(Temp, Temp5, FileNum19);
          end;
          FileNum19 := pos('$X', Temp5);
          if (FileNum19<>0) and ((Buf195[FileNum19 + 2]) in [49..51]) then begin
            delete(Temp5, FileNum19, 15);
            insert(PadRight(UserBuf3Buffer[word(LeadingNumber(chr(Buf195[FileNum19 + 2])))], 15), Temp5, FileNum19);
          end;
          WriteHostText(Temp5+#13#10);
        end;
        {$I+}close(Temp4); {$I-}
        close(FidoStream);
        FidoNum3 := ioresult;
      end;
    end else begin
      WriteHostText(Val22+' menu not found'+#13#10);
    end;
  end;
  { Send host mode. }
  procedure SendHostMode;
  begin
    Val2 := 0;
    if Val21<>0 then begin
      WriteHostText(RunAnsiAttr(7));
    end;
    WriteHostText(#13'Press ENTER to continue');
    DrawHostMode(0);
    WriteHostText(#13#10);
  end;
  { Remove characters from the string. }
  function SendHostMode2(var Val22: openstring; Val27: byte; Val28: byte): word;
  var
    Val29: byte;
    Val30: byte absolute Val29;
  begin
    Val30 := 0;
    WriteHostText(Val22);
    if Val27<byte(Val22[0]) then begin
      Val27 := byte(Val22[0]);
    end;
    repeat
      LastKey := DrawHostMode(0);
      if LastKey<>291 then begin
        Val30 := WinPFlag8;
        if Val4<>0 then begin
          Val30 := UpperCode(Val30);
        end;
        if (Val30=8) and (byte(Val22[0])>0) then begin
          delete(Val22, byte(Val22[0]), 1);
          if KeysFlag19<>0 then begin
            WriteHostText(#8);
          end else begin
            WriteHostText(#8' '#8);
          end;
        end;
        if Val30=0 then begin
          Val30 := ReadKeyChar;
          Val30 := 0;
        end;
        if (Val30 in [32..255]) and (byte(Val22[0])<Val27) then begin
          Val22 := Val22+chr(Val30);
          if Val28<>0 then begin
            WriteHostText('.');
          end else begin
            WriteHostText(chr(Val30));
          end;
        end;
      end;
    until (byte(Val22[0])>=Val27) or (Val30=13) or (LastKey=291);
  end;
  { Send host mode. }
  procedure SendHostMode3;
  begin
    if Val2>20 then begin
      if Val2=255 then begin
        exit;
      end;
      Val2 := 0;
      WriteHostText(#13'More (Y/n/=)');
      LastKey := DrawHostMode(1);
      WriteHostText(#13'            '#13);
      case LastKey of
        78: begin
          FidoFlag23 := 1;
        end;
        61: begin
          Val2 := 255;
        end;
      end;
      WriteHostText(#13);
    end else begin
      inc(Val2);
    end;
    if LastKey<>291 then begin
      LastKey := 0;
    end;
  end;
  { Start the directory search. }
  procedure HostModeFindFileDirectory(Val22: TStr79);
  var
    Buf196: array[1..14] of byte;
    Temp6: string absolute Buf196;
    Buf190: array[1..8] of byte;
    Val31: byte;
    Val32: byte absolute Val31;
    Buf197: array[1..21] of byte;
    Temp7: TByteArray43 absolute Buf197;
  begin
    inc(FileNum19);
    if FileNum19>4 then begin
      FileNum19 := 1;
    end;
    WriteHostText(#13+chr(BusySpinnerBuffer[FileNum19]));
    findfirst(Val22+'\'+UIFlag45Text, 63, SearchRec(ConfBuf9View));
    while (DosStatus=0) and (FidoFlag23=0) do begin
      if (FileFlag40 and 16)=16 then begin
        WriteHostText(#13'     DIRECTORY  '+Val22+'\'+FidoFlag27Text+#13#10);
      end else begin
        WriteHostText(#13+StrUtilCopyText3(HostTotal, 14)+'  '+Val22+'\'+FidoFlag27Text+#13#10);
      end;
      SendHostMode3;
      findnext(SearchRec(ConfBuf9View));
    end;
    findfirst(Val22+'\*.*', 63, SearchRec(Temp7));                      { Start the directory search. }
    while (DosStatus=0) and (GetHostMode=0) do begin
      if (Temp6<>'.') and (Temp6<>'..') and ((Val32 and 16)=16) then begin
        HostModeFindFileDirectory(Val22+'\'+Temp6);
      end;
      findnext(SearchRec(Temp7));
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawHostMode3(Val22: string);
  begin
    WriteColourAt(4, 6, SetuFlag33, PadRight(copy(Val22, 1, 27), 27));
  end;
  { Fax Receive settings and help. }
  function TimeHostModeModem(Val22: byte): byte;
  var
    Buf198: byte;
    Val33: byte absolute Buf198;
    Val29: byte;
    Val30: byte absolute Val29;
  begin
    StartClock(6);
    while (TermEngCopyData(HostFlag6)<>0) and (ElapsedSecs(6)<5) do begin
    end;
    ClearWindow;
    TermEngClearBuffer;
    TimeHostModeModem := 0;
    Val33 := 0;
    Val30 := 0;
    if Val22<>0 then begin
      DrawHostMode3('Initialising modem');
    end;
    while (Val30<5) and (Val33=0) and (KeyReady=0) do begin
      inc(Val30);
      if (Val30>1) and (Val22<>0) then begin
        DrawHostMode3('Initialise try (#'+LongStr(Val30 - 1)+')');
      end;
      TermEngClearBuffer;
      UpperTermEngDial(UserArea6, 0);
      {$I+}write(output, chr(13)); {$I-}
      StartClock(6);                                                    { Mark the start of the interval. }
      while (ElapsedSecs(6)<5) and (Val33=0) and (KeyReady=0) do begin
        while (TermEngCopyData(HostFlag6)<>0) and (ElapsedSecs(6)<4) do begin
          {$I+}write(output, chr(HostFlag6)); {$I-}
        end;
        if (pos(GetTermUtil2(ModeArea10), UpperString(KeysFlag11Text)))<>0 then begin
          TimeHostModeModem := 1;
          Val33 := 1;
        end;
      end;
      if HostFlag5<>0 then begin
        if FaxSFlag2=0 then begin
          ShowFaxSetupError;
        end;
        FaxClassSetStatus9(FaxRAddrValue, '', EngTotal);
        if FaxRAddrCount<>0 then begin
          FaxRFlag14 := GetFaxClass(FaxRAddr, FaxSFlag2);
          SetFaxClass11(FaxRAddr, 1);
          FidoFlag23 := 1;
          if FaxRFlag14 in [2..3] then begin
            if FaxRFlag14=2 then begin
              FidoFlag23 := FaxClassSetStatus4(FaxRAddr, 'AT+FAE=1');
            end else begin
              FidoFlag23 := FaxClassSetStatus4(FaxRAddr, 'AT+FAA=1');
            end;
            if FidoFlag23=0 then begin
              {$I+}writeln(output, 'Cannot use adaptive answer'); {$I-}
              {$I+}writeln(output, 'Press F1 for information'); {$I-}
              SetHelpTopic('HOSTSETT.HLP', '^hFax Receive^n');          { Select help for this screen. }
            end else begin
              if GetFaxClass6(FaxRAddr)=0 then begin
                {$I+}writeln(output, 'Fax init error'); {$I-}
              end;
            end;
          end else begin
            {$I+}writeln(output, 'Not a faxmodem'); {$I-}
          end;
          FreeFaxClass3(FaxRAddrValue);
        end;
      end;
    end;
  end;
  { Mark the start of the interval. }
  function ReportHostModePassword2(Val22: byte): byte;
  var
    Buf199: array[1..27] of byte;
    Val34: byte absolute Buf199;
    Temp8: TStr25 absolute Buf199;
  begin
    ReportHostModePassword2 := 0;
    Val34 := 0;
    if Slot86[Val22].v=1 then begin
      Temp8 := UserBuf10Buffer[Val22];
    end else begin
      WriteHostText(#13#10#10'Number to call: (Press RETURN to enter hostmode now): ');
      TermEngClearBuffer;
      SendHostMode2(Temp8, 25, 0);
      WriteHostText(#13#10);
      if Val34=0 then begin
        ReportHostModePassword2 := 1;
        exit;
      end;
    end;
    if Val34=0 then begin
      ImpoFlag7Text := 'No number defined, hanging up';
      RunTermEng3(ImpoFlag7Text);
      SetHostMode2;
      WriteHostText(ImpoFlag7Text+#13#10);
      WaitTicks(200);
      ReportDialogsCarrier2(0);
    end else begin
      RunTermEng3('Callback in progress, calling '+Temp8);
      SetHostMode2;
      WriteHostText('Call back in progress, be ready to pick up the phone'#13#10);
      WaitTicks(200);
      ReportDialogsCarrier2(0);
      UpperTermEngDial(DialArea30, 0);
      WaitTicks(100);
      if HostFlag4=0 then begin
        {$I+}writeln(output, 'No security wait, calling back at once'); {$I-}
      end else begin
        {$I+}writeln(output, 'Security wait in progress! Esc to abort, SPACE to skip'); {$I-}
        StartClock(8);                                                  { Mark the start of the interval. }
        {$I+}write(output, 'Starting in '); {$I-}
        LastKey := 0;
        while (HostFlag4>ElapsedSecs(8)) and (LastKey<>27) and (LastKey<>32) do begin
          MoveCursor(14, CursorRow);
          {$I+}write(output, NumberField(HostFlag4 - ElapsedSecs(8), 3)); {$I-}
          ScanMenuFmt(100);
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
          end;
        end;
        if LastKey=27 then begin
          exit;
        end;
        LastKey := 0;
      end;
      {$I+}writeln(output); {$I-}
      ReportDialogsCarrier3(0, ModeFlag9);
      WaitTicks(100);
      if GetApCom3(EngTotal)<>0 then begin
        ShowErrorMessage('The carrier is still high or could not initialize modem', 1);
        RunTermEng3('Aborted');
      end else begin
        FlushInBuffer(EngTotal);
        WaitTicks(200);
        StartClock(8);
        UpperTermEngDial(DialArea29Buffer[Slot87[Val22].v]+Temp8+ModeArea, 0);
        {$I+}write(output, 'Aborting in '); {$I-}
        while (DialNum9>ElapsedSecs(8)) and (GetApCom3(EngTotal)=0) and (LastKey<>27) do begin
          MoveCursor(14, CursorRow);
          {$I+}write(output, NumberField(DialNum9 - ElapsedSecs(8), 3)); {$I-}
          ScanMenuFmt(100);
          if KeyReady<>0 then begin
            LastKey := ReadKeyCode;
          end;
        end;
        LastKey := 0;
        if GetApCom3(EngTotal)<>0 then begin
          RunTermEng3('Got carrier');
          WaitTicks(200);
          TermEngClearBuffer;
          FlushInBuffer(EngTotal);
          SetHostMode2;
          WriteHostText('Terminate callback procedure in progress'#13#10#10);
          WriteHostText('Password: ');
          ImpoFlag7 := 0;
          TermEngClearBuffer;
          SendHostMode2(ImpoFlag7Text, 30, 1);
          if UpperString(ImpoFlag7Text)=UpperString(UserBuf8Buffer[Val22]) then begin
            ReportHostModePassword2 := 1;
          end else begin
            RunTermEng3('Wrong password, disconnecting');
            WriteHostText(#13#10#10'Sorry wrong password, try again, aborting callback'#13#10);
            WaitTicks(200);
            ReportDialogsCarrier2(0);
            exit;
          end;
          RunTermEng3('Password matched');
        end else begin
          RunTermEng3('No connection, aborting');
        end;
      end;
    end;
  end;
  { Send host mode protocol. }
  function SendHostModeProtocol(var Val22): byte;
  var
    Buf198: byte;
    Val33: byte absolute Buf198;
  begin
    SendHostModeProtocol := 0;
    byte(Val22) := 255;
    SetHostMode2;
    WriteHostText(#13#10#10'Choose protocol ?'#13#10#10);
    for FileNum19 := 1 to 9 do begin
      if (Slot17[FileNum19].v<>0) or (FileNum19=1) then begin
        WriteHostText('('+chr(Slot18[FileNum19].v)+') '+GetDialogsProtocol(FileNum19Value)+#13#10);
      end;
    end;
    LastKey := GetWinPick10(DrawHostMode(1));
    if LastKey=13 then begin
      exit;
    end;
    Val33 := WinPFlag8;
    for FileNum19 := 1 to 9 do begin
      if ((Slot17[FileNum19].v<>0) or (FileNum19=1)) and (Val33=Slot18[FileNum19].v) then begin
        byte(Val22) := FileNum19Value;
        FileNum19 := 9;
      end;
    end;
    if byte(Val22)<>255 then begin
      SendHostModeProtocol := 1;
    end;
  end;
  { Host mode get directory drive. }
  procedure HostModeGetDirectoryDrive;
  var
    Buf190: array[1..2] of byte;
    Val29: byte;
    Val30: byte absolute Val29;
    Val35: byte;
    Val36: byte absolute Val35;
    Buf200: array[1..24] of byte;
    Buf201: array[3..4] of byte absolute Buf200;
  begin
    for CallTotal3 := 3 to 26 do begin
      CallTotal4 := longint(1) shl CallTotal3;
      if (InfoTotal9 and CallTotal4)<>0 then begin
        if DriveCapacity(CallTotal3Value)<>(-1) then begin
          Buf201[CallTotal3Word] := 1;
        end else begin
          Buf201[CallTotal3Word] := 0;
        end;
      end;
    end;
    SetHostMode2;
    WriteHostText('Drive  Size          Free  Current dir'#13#10#10);
    FidoFlag23 := 0;
    FileFlag33 := 0;
    FileFlag34 := 0;
    for FileNum19 := 3 to 26 do begin
      if NumFmtCallDos2(FileNum19Value)<>0 then begin
        NumFFlag := FileNum19 - 1;
        SetNumFmt(NumFmtCallDos6, Val36);
        CallTotal3 := ((Val30 + (longint(Val36) * 60)) * 75) * NumFmtCallDos5(0);
        getdir(FileNum19Value, ImpoFlag7Text);
        WriteHostText(PadRight('  '+chr(FileNum19 + 64)+'  CD-ROM  App. '+NumberField(CallTotal3 div 1000000, 4)+' MB',
  27)+
ImpoFlag7Text+#13#10);
      end else begin
        if (Buf201[FileNum19]<>0) and (DriveCapacity(FileNum19Value)<>(-1)) then begin
          ImpoFlag7Text := '  '+chr(FileNum19 + 64)+' ';
          if DriveCapacity(FileNum19Value)=1 then begin
            ImpoFlag7Text := ImpoFlag7Text+'>1 Giga';
            FileFlag33 := 1;
          end else begin
            ImpoFlag7Text := ImpoFlag7Text+'  '+NumberField(DriveCapacity(FileNum19Value) div 1000000, 4)+'M';
          end;
          if DriveFree(FileNum19Value)=1 then begin
            ImpoFlag7Text := ImpoFlag7Text+'       >1 Giga';
            FileFlag34 := 1;
          end else begin
            ImpoFlag7Text := ImpoFlag7Text+StrUtilCopyText3(DriveFree(FileNum19Value), 14);
          end;
          getdir(FileNum19Value, InfoArea191);
          UIFlag45Text := AddBackslash(InfoArea191)+'.';
          if CanonicalPath(UIFlag45Text)<>0 then begin
            InfoArea191 := UIFlag45Text;
          end;
          ImpoFlag7Text := ImpoFlag7Text+'  '+InfoArea191;
          WriteHostText(ImpoFlag7Text+#13#10);
        end;
      end;
    end;
    CallTotal3 := 0;
    CallTotal4 := 0;
    for FileNum19 := 3 to 26 do begin
      if Buf201[FileNum19]<>0 then begin
        CallTotal5 := DriveCapacity(FileNum19Value);
        CallTotal6 := DriveFree(FileNum19Value);
        inc(CallTotal3, CallTotal5);
        inc(CallTotal4, CallTotal6);
        Buf201[FileNum19] := 0;
        for SetuNum5 := 3 to 26 do begin
          if (Buf201[SetuNum5]<>0) and (DriveFree(SetuNum5Value)=CallTotal6) then begin
            Buf201[SetuNum5] := 0;
          end;
        end;
      end;
    end;
    ImpoFlag7Text := 'Total:  ';
    if FileFlag33<>0 then begin
      ImpoFlag7Text := ImpoFlag7Text+'>1 Giga   ';
    end else begin
      ImpoFlag7Text := ImpoFlag7Text+NumberField(CallTotal3 div 1000000, 5)+'M';
    end;
    ImpoFlag7Text := ImpoFlag7Text+'   Free:  ';
    if FileFlag34<>0 then begin
      ImpoFlag7Text := ImpoFlag7Text+'>1 Giga';
    end else begin
      ImpoFlag7Text := ImpoFlag7Text+StrUtilCopyText3(CallTotal4, 14);
    end;
    WriteHostText(#10+ImpoFlag7Text+#13#10);
    if (FileFlag33<>0) or (FileFlag34<>0) then begin
      WriteHostText('(OS fails to report larger than 1 Giga)'#13#10);
    end;
    SendHostMode;
  end;
  { Save the screen for the dialogue. }
  procedure HostModeFindFileFiles;
  var
    Buf198: array[1..2] of byte;
    Val33: byte absolute Buf198;
    Idx: integer absolute Buf198;
    Val29: byte;
    Val30: byte absolute Val29;
    Val35: byte;
    Val36: byte absolute Val35;
    Val37: byte;
    Val38: byte absolute Val37;
    Buf202: array[1..53] of byte;
    Val39: byte absolute Buf202;
    Temp9: TStr50 absolute Buf202;
  begin
    TermEngClearBuffer;
    RunTermEng3('User online');
    WriteColourAt(1, ScreenRows, 112, PadRight('Alt-H Hangup  Alt-Y Toggle chatter  Alt-J DOS', ScreenCols));
    OpenWindow(1, 1, ScreenCols, ScreenRows - 1, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
    RunWindows3;
    SetHostMode2;
    if Val10<>0 then begin
      Val21 := 0;
      PutString(EngTotalPtr, #27'[6n');
      StartClock(8);
      Val39 := 0;
      while (ElapsedSecs(8)<4) and (Val21=0) do begin
        if (TermEngCopyData(ImpoFlag6)<>0) and (Val39<40) then begin
          Temp9 := Temp9+chr(ImpoFlag6);
          if (pos(#27'[', Temp9)<>0) and (pos('R', Temp9)<>0) then begin
            Val21 := 1;
          end;
        end;
      end;
    end else begin
      Val21 := 1;
    end;
    HostModeAssignFilePath('WELCOME');
    WriteHostText('Welcome to Terminate '+UtilArea+' hostmode'+#13#10);
    WriteHostText(RepeatChar(CallFlag2, 35)+#13#10#13#10);
    if StarFlag16=3 then begin
      WriteHostText('Unregistered evaluation copy'#13#10);
    end else begin
      WriteHostText(GetStrUtil14('ýQ¿—ÖÞtÑ&'#31'~\ºW', 72230, -1161951194)+RegistrationLine(1, 1)+#13#10);
    end;
    Idx := -1;
    Val30 := 0;
    LastKey := 0;
    while (Val30<3) and (Idx<0) and (LastKey<>291) do begin
      ImpoFlag7 := 0;
      while (ImpoFlag7=0) and (LastKey<>291) do begin
        WriteHostText(#13#10'Name    : ');
        TermEngClearBuffer;
        SendHostMode2(ImpoFlag7Text, 30, 0);
        RunTermEng3('Name entered: '+ImpoFlag7Text);
      end;
      UIFlag45Text := ImpoFlag7Text;
      if HostFlag3<>0 then begin
        Idx := 0;
      end;
      for FileNum19 := 1 to 10 do begin
        if UpperString(ImpoFlag7Text)=UpperString(UserBuf5Buffer[FileNum19]) then begin
          Idx := FileNum19;
        end;
      end;
      if (HostFlag3=0) and (Idx=0) then begin
        WriteHostText(#13#10'This is a closed system, you must have a username'#13#10);
      end;
      inc(Val30);
    end;
    if (Idx<0) or (LastKey=291) then begin
      RunTermEng3('Closed system, disconnecting');
      if LastKey<>291 then begin
        WriteHostText(#13#10'Sorry this is a closed system, you must have a username and a password'#13#10);
      end;
      WaitTicks(100);
      if Val10<>0 then begin
        ReportDialogsCarrier2(0);
      end;
      CloseWindow;
      exit;
    end else begin
      Val12 := 0;
      if Idx>0 then begin
        if Slot73[Idx].v=0 then begin
          InfoArea191 := 'No password defined for this user, disconnecting';
          RunTermEng3(InfoArea191);
          WriteHostText(#13#10+InfoArea191+#13#10);
          WaitTicks(100);
          if Val10<>0 then begin
            ReportDialogsCarrier2(0);
          end;
          CloseWindow;
          exit;
        end;
        Val30 := 0;
        FidoFlag23 := 0;
        repeat
          ImpoFlag7 := 0;
          while (ImpoFlag7=0) and (LastKey<>291) do begin
            WriteHostText(#13#10'Password: ');
            TermEngClearBuffer;
            SendHostMode2(ImpoFlag7Text, 30, 1);
          end;
          if UpperString(ImpoFlag7Text)=UpperString(UserBuf8Buffer[Idx]) then begin
            FidoFlag23 := 1;
          end;
          inc(Val30);
        until (FidoFlag23<>0) or (Val30>2);
        if (Val30=3) or (LastKey=291) then begin
          RunTermEng3('Password error, disconnecting');
          WriteHostText(#13#10'Disconnecting'#13#10);
          WaitTicks(100);
          if Val10<>0 then begin
            ReportDialogsCarrier2(0);
          end;
          CloseWindow;
          exit;
        end;
        if (Slot86[Idx].v>0) and (ReportHostModePassword2(Val33)=0) then begin
          if Val10<>0 then begin
            ReportDialogsCarrier2(0);
          end;
          CloseWindow;
          exit;
        end;
        Val12 := Slot85[Idx].v;
      end;
      if Val12<>0 then begin
        WriteHostText(#13#10'Welcome supervisor, you have total access to this computer'#13#10);
        RunTermEng3('Supervisor status');
      end else begin
        WriteHostText(#13#10'Welcome you have normal access'#13#10);
        RunTermEng3('Normal status');
      end;
      WriteHostText('Lastcaller: '+HostArea);
      HostArea := UIFlag45Text;
      TermUtilAssignFile3(0);
    end;
    if (Val10<>0) and (SetuFlag3<>0) and (Val12<>0) then begin
      WriteHostText(#13#10#10'!!! Supervisor access is only available in Terminate PROFESSIONAL !!!'#13#10);
      Val12 := 0;
    end;
    Temp := AddBackslash(fexpand(UserArea7));
    Temp2 := AddBackslash(fexpand(UserArea8));
    repeat
      if Val12<>0 then begin
        HostModeAssignFilePath('SUPERVIS');
      end else begin
        HostModeAssignFilePath('NORMAL');
      end;
      LastKey := DrawHostMode(1);
      case LastKey of
        67: begin
          RunTermEng3('Wants chat');
          WriteColourAt(ScreenCols - 10, ScreenRows, 240, 'WANT CHAT');
          UserFlag51 := 7;
          if UserFlag10<>0 then begin
            ShowTermUtilTransfer(0);
          end;
          WriteHostText(#13#10'Operator paged'#13#10);
        end;
        77: begin
          SetHostMode2;
          WriteHostText('Enter up to 10 lines of text, empty line to stop'#13#10#13#10);
          fillchar(InfoArea191, 800, 0);
          FileNum19 := 0;
          FidoFlag23 := 0;
          repeat
            inc(FileNum19);
            WriteHostText(NumberField(FileNum19, 2)+' > ');
            SendHostMode2(HostBuf3Buffer[FileNum19], 70, 0);
            WriteHostText(#13#10);
            if (FileNum19>1) and ((Slot106[FileNum19].v=0) or (FileNum19=10)) then begin
              WriteHostText(#13#10'(S)ave, (A)bort: ');
              LastKey := 0;
              repeat
                LastKey := DrawHostMode(1);
              until (LastKey=291) or (LastKey=65) or (LastKey=83);
              FidoFlag23 := 1;
            end;
          until (FidoFlag23<>0) or (LastKey=291) or (InfoArea191Value=0);
          if (LastKey=291) or (LastKey=83) then begin
            RunTermEng3('Message written');
            WriteHostText(#13#10'Saving'#13#10);
            TermUtilAssignFile2(ProgFlagView+'HOSTMODE.MSG', 1);
            {$I+}writeln(FidoStream, #13#10+MenuFmtReadDate+' '+MenuFmtReadTime2+' Message from '+HostArea); {$I-}
            {$I+}writeln(FidoStream, RepeatChar(CallFlag2, 79)); {$I-}
            for SetuNum5 := 1 to FileNum19 - 1 do begin
              {$I+}writeln(FidoStream, HostBuf3Buffer[SetuNum5]); {$I-}
            end;
            if (FileNum19=10) and (NodeArea2Value<>0) then begin
              {$I+}writeln(FidoStream, NodeArea2); {$I-}
            end;
            {$I+}writeln(FidoStream, RepeatChar(CallFlag2, 79)); {$I-}
            close(FidoStream);
            FidoNum3 := ioresult;
          end else begin
            WriteHostText(#13#10'Aborted');
          end;
          LastKey := 0;
        end;
        70: begin
          RunTermEng3('Looked at files in : '+Temp);
          SetHostMode2;
          findfirst(Temp+'FILES.BBS', 32, SearchRec(ConfBuf9View));     { Start the directory search. }
          FidoNum3 := DosStatus;
          if FidoNum3=0 then begin
            WriteHostText(#13#10'FILES.BBS found, show instead (Y/n): ');
            LastKey := DrawHostMode(1);
            WriteHostText(#13#10#13#10);
            if LastKey<>78 then begin
              assign(FidoStream, Temp+'FILES.BBS');
              reset(FidoStream);
              if ioresult=0 then begin
                Val2 := 0;
                FidoFlag23 := 0;
                InfoArea191 := RunAnsiAttr(15);
                InfoFlag90View := RunAnsiAttr(14);
                InfoArea192 := RunAnsiAttr(13);
                InfoArea193 := RunAnsiAttr(10);
                FidoArea3 := RunAnsiAttr(11);
                if Val21=0 then begin
                  InfoArea191Value := 0;
                  InfoFlag90 := 0;
                  InfoArea192Value := 0;
                  InfoArea193Value := 0;
                  FidoArea3Value := 0;
                end;
                {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) and (LastKey<>291) and (UIAddr3View(EngTotal)=0)
do begin{$I-}
                  {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                  if ImpoFlag7<>0 then begin
                    if not (FidoFlag24 in [32, 45]) then begin
                      findfirst(Temp+WordAt(ImpoFlag7Text, 1), 32, SearchRec(ConfBuf9View));
                      if DosStatus=0 then begin
                        unpacktime(DialTotal4, DateTime(EmsiNum2View));
                        UIFlag45Text := NumberField(HostTotal, 10)+' '+NumberField(EmsiNum3, 2)+DialFlag11View+
  MonthAbbrevBuffer[HostNum]+
DialFlag11View+copy(LongStr(EmsiNum2), 3, 2)+' ';
                        ImpoFlag7Text := PadRight(ImpoFlag7Text, 14);
                        insert(UIFlag45Text, ImpoFlag7Text, 14);
                      end else begin
                        insert('             Offline ', ImpoFlag7Text, 14);
                      end;
                      insert(FidoArea3, ImpoFlag7Text, 35);
                      insert(InfoArea193, ImpoFlag7Text, 25);
                      insert(InfoArea192, ImpoFlag7Text, 15);
                      insert(InfoFlag90View, ImpoFlag7Text, 1);
                    end else begin
                      ImpoFlag7Text := InfoArea191+ImpoFlag7Text;
                    end;
                  end;
                  WriteHostText(TrimRight(ImpoFlag7Text)+#13#10);
                  SendHostMode3;
                end;
                close(FidoStream);
                FidoNum3 := ioresult;
              end else begin
                WriteHostText(#13#10'Unable to open FILES.BBS'#13#10);
              end;
            end else begin
              FidoNum3 := 1;
            end;
          end;
          if FidoNum3<>0 then begin
            findfirst(Temp+'DESCRIPT.ION', 34, SearchRec(ConfBuf9View));
            FidoNum3 := DosStatus;
            if FidoNum3=0 then begin
              WriteHostText(#13#10'DESCRIPT.ION found, show instead (Y/n): ');
              LastKey := DrawHostMode(1);
              WriteHostText(#13#10#13#10);
              if LastKey<>78 then begin
                assign(FidoStream, Temp+'DESCRIPT.ION');
                reset(FidoStream);
                if ioresult=0 then begin
                  Val2 := 0;
                  FidoFlag23 := 0;
                  {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) and (LastKey<>291) and (UIAddr3View(EngTotal)=
  0)
do begin{$I-}
                    {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                    if ImpoFlag7<>0 then begin
                      findfirst(Temp+WordAt(ImpoFlag7Text, 1), 32, SearchRec(ConfBuf9View));
                      if DosStatus=0 then begin
                        unpacktime(DialTotal4, DateTime(EmsiNum2View));
                        UIFlag45Text := NumberField(HostTotal, 10)+' '+NumberField(EmsiNum3, 2)+DialFlag11View+
  MonthAbbrevBuffer[HostNum]+
DialFlag11View+copy(LongStr(EmsiNum2), 3, 2)+' ';
                        ImpoFlag7Text := PadRight(ImpoFlag7Text, 14);
                        FileNum19 := 1;
                        while ImpoFlag7Buffer[FileNum19]<>32 do begin
                          inc(FileNum19);
                        end;
                        ImpoFlag7Text := PadRight(copy(WordAt(ImpoFlag7Text, 1), 1, 13), 13)+UIFlag45Text+copy(
  ImpoFlag7Text,
FileNum19 + 1, 255);
                      end;
                    end;
                    WriteHostText(TrimRight(ImpoFlag7Text)+#13#10);
                    SendHostMode3;
                  end;
                  close(FidoStream);
                  FidoNum3 := ioresult;
                end else begin
                  WriteHostText(#13#10'Unable to open FILES.BBS'#13#10);
                end;
              end else begin
                FidoNum3 := 1;
              end;
            end;
          end;
          if FidoNum3<>0 then begin
            WriteHostText(#13#10'Wildcard, (RETURN = *.*) : ');
            TermEngClearBuffer;
            ImpoFlag7 := 0;
            Val4 := 1;
            SendHostMode2(ImpoFlag7Text, 12, 0);
            Val4 := 0;
            WriteHostText(#13#10#10);
            InfoArea191 := RunAnsiAttr(15);
            InfoFlag90View := RunAnsiAttr(14);
            InfoArea192 := RunAnsiAttr(3);
            if Val21=0 then begin
              InfoArea191Value := 0;
              InfoFlag90 := 0;
              InfoArea192Value := 0;
            end;
            if (ImpoFlag7=0) or (ImpoFlag7Text='*') then begin
              ImpoFlag7Text := '*.*';
            end else begin
              if GetStrUtil8([58, 92], ImpoFlag7Text)<>0 then begin
                ImpoFlag7Text := '*.*';
              end;
            end;
            findfirst(Temp+ImpoFlag7Text, 63, SearchRec(ConfBuf9View)); { Start the directory search. }
            FidoFlag23 := 0;
            Val2 := 0;
            while (DosStatus=0) and (FidoFlag23=0) and (LastKey<>291) and (UIAddr3View(EngTotal)=0) do begin
              unpacktime(DialTotal4, DateTime(EmsiNum2View));
              if (HostNum>=1) and (HostNum<=12) then begin
                ImpoFlag7Text := '   '+NumberField(EmsiNum3, 2)+'-'+MonthAbbrevBuffer[HostNum]+'-'+copy(LongStr(EmsiNum2), 3,
  2)+
' '+NumberField(EmsiNum4, 2)+':'+ZeroPad(EmsiNum5, 2);
              end else begin
                ImpoFlag7 := 0;
              end;
              if (FileFlag40 and 16)=16 then begin
                ImpoFlag7Text := PadRight(FidoFlag27Text, 14)+'             '+ImpoFlag7Text+'  DIRECTORY';
              end else begin
                ImpoFlag7Text := PadRight(FidoFlag27Text, 14)+NumberField(HostTotal, 13)+ImpoFlag7Text;
              end;
              insert(InfoArea192, ImpoFlag7Text, 28);
              insert(InfoFlag90View, ImpoFlag7Text, 15);
              insert(InfoArea191, ImpoFlag7Text, 1);
              WriteHostText(ImpoFlag7Text+#13#10);
              findnext(SearchRec(ConfBuf9View));
              SendHostMode3;
            end;
          end;
          if LastKey<>291 then begin
            SendHostMode;
          end;
        end;
        84: begin
          ImpoFlag7 := 0;
          WriteHostText(#13#10'File to type : ');
          Val4 := 1;
          SendHostMode2(ImpoFlag7Text, 46, 0);
          Val4 := 0;
          WriteHostText(#13#10);
          if Val12=0 then begin
            assign(FidoStream, Temp+TrimChars(ImpoFlag7Text, [58, 92]));
          end else begin
            if (pos(':', ImpoFlag7Text)<>0) or (pos(':', ImpoFlag7Text)<>0) then begin
              assign(FidoStream, ImpoFlag7Text);
            end else begin
              assign(FidoStream, Temp+ImpoFlag7Text);
            end;
          end;
          {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
          reset(FidoStream);
          if ioresult=0 then begin
            RunTermEng3('Typed file : '+Temp+ImpoFlag7Text);
            Val2 := 0;
            FidoFlag23 := 0;
            {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) and (TermEngCopyData(HostFlag6)=0) and (KeyReady=0)
  do
begin{$I-}
              {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
              WriteHostText(ImpoFlag7Text+#13#10);
              SendHostMode3;
            end;
            close(FidoStream);
            FidoNum3 := ioresult;
          end else begin
            WriteHostText(#13#10'Could not open file'#13#10);
          end;
        end;
        71: begin
          WriteHostText(#13#10'Say goodbye (y/N): ');
          LastKey := DrawHostMode(1);
          if LastKey=89 then begin
            if Val10<>0 then begin
              ReportDialogsCarrier2(0);
            end;
            RunTermEng3('User off-line');
            LastKey := 291;
          end;
        end;
        85: begin
          if SendHostModeProtocol(Val38)<>0 then begin
            LastKey := 0;
            if Val12<>0 then begin
              WriteHostText(#13#10#10'Where to put uploads ?'#13#10#10);
              WriteHostText('(1) '+Temp2+#13#10);
              WriteHostText('(2) '+Temp+#13#10);
              LastKey := DrawHostMode(1);
              case LastKey of
                49: begin
                  ImpoFlag7Text := Temp2;
                end;
                50: begin
                  ImpoFlag7Text := Temp;
                end;
                else begin
                  LastKey := 4095;
                end;
              end;
            end else begin
              ImpoFlag7Text := Temp2;
            end;
            if (LastKey<>291) and (LastKey<>4095) then begin
              SetHostMode2;
              if Val38 in [1..2, 7..9] then begin
                WriteHostText('Protocol: '+GetDialogsProtocol(Val38)+#13#10);
                WriteHostText('Start sending file(s), hold down CTRL-X to abort'#13#10);
                case Val38 of
                  1: begin
                    PhonFlag40 := 6;
                  end;
                  2: begin
                    PhonFlag40 := 10;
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
                end;
                OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, InfoFlag16, InfoFlag16, 0, 0, 0, '');
                RunXferWin4(EngTotal, 1, PhonFlag40, 2, ImpoFlag7Text);
                CloseWindow;
                ImpoFlag6 := 18;
              end else begin
                WriteHostText('Protocol: '+GetDialogsProtocol(Val38)+#13#10);
                WriteHostText(#13#10'File    : ');
                TermEngClearBuffer;
                XferArea2Value := 0;
                SendHostMode2(XferArea2, 12, 0);
                if XferArea2Value<>0 then begin
                  WriteHostText(#13#10#10'Start sending file(s), hold down CTRL-X to abort'#13#10);
                  case Val38 of
                    3: begin
                      PhonFlag40 := 8;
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
                  end;
                  OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, InfoFlag16, InfoFlag16, 0, 0, 0, '');
                  RunXferWin4(EngTotal, 1, PhonFlag40, 2, '');
                  CloseWindow;
                end;
                ImpoFlag6 := 18;
              end;
              FlushInBuffer(EngTotal);
              TermEngClearBuffer;
            end;
          end;
        end;
        68: begin
          if SendHostModeProtocol(Val38)<>0 then begin
            SetHostMode2;
            WriteHostText('Download from current directory, wildcards (*,?) are allowed'#13#10#10);
            ImpoFlag7 := 0;
            WriteHostText('Files: ');
            Val4 := 1;
            SendHostMode2(ImpoFlag7Text, 70, 0);
            Val4 := 0;
            WriteHostText(#13#10#10);
            if ImpoFlag7<>0 then begin
              FileNum2 := 5000;
              ApAbsPclSetStatus2(XferAddr, ConfFlag, FileNum2);
              FileNum19 := 1;
              CallTotal3 := 0;
              while WordAt(ImpoFlag7Text, FileNum19Value)<>'' do begin
                findfirst(Temp+WordAt(ImpoFlag7Text, FileNum19Value), 32, SearchRec(ConfBuf9View));
                while DosStatus=0 do begin
                  ApAbsPclSetStatus3(XferAddr, ConfFlagPtr, Temp+FidoFlag27Text);
                  inc(CallTotal3, HostTotal);
                  WriteHostText(StrUtilCopyText3(HostTotal, 14)+' '+FidoFlag27Text+#13#10);
                  findnext(SearchRec(ConfBuf9View));
                end;
                inc(FileNum19);
              end;
              if (ConfFlagCount<>0) and (CallTotal3>0) then begin
                WriteHostText(#10'Total size : '+StrUtilCopyText3(CallTotal3, 14)+#13#10);
                WriteHostText(#10'RETURN to start, (G)oodbye after transfer, (A)bort'#13#10#10);
                LastKey := 0;
                while (LastKey<>13) and (LastKey<>65) and (LastKey<>71) and (LastKey<>291) do begin
                  LastKey := DrawHostMode(1);
                end;
                Val36 := 0;
                if LastKey=71 then begin
                  LastKey := 13;
                  Val36 := 1;
                end;
                if LastKey=13 then begin
                  WriteHostText('Protocol: '+GetDialogsProtocol(Val38)+#13#10);
                  case Val38 of
                    1: begin
                      PhonFlag40 := 6;
                    end;
                    2: begin
                      PhonFlag40 := 10;
                      PutString(EngTotalPtr, 'ZAP');
                    end;
                    3: begin
                      PhonFlag40 := 8;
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
                  end;
                  WriteHostText('Start receiving file(s), hold down CTRL-X to abort'#13#10);
                  RunXferWin4(EngTotal, 0, PhonFlag40, 0, '');
                  TermEngClearBuffer;
                  if Val36<>0 then begin
                    if Val10<>0 then begin
                      ReportDialogsCarrier2(0);
                    end;
                    LastKey := 291;
                  end;
                end;
              end;
              FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
            end;
          end;
        end;
        73: begin
          if Val12<>0 then begin
            HostModeGetDirectoryDrive;
          end;
        end;
        82: begin
          if Val12<>0 then begin
            SetHostMode2;
            FidoFlag23 := 0;
            Val2 := 0;
            assign(FidoStream, ProgFlagView+'HOSTMODE.MSG');
            {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
            reset(FidoStream);
            if ioresult=0 then begin
              RunTermEng3('Reading messages');
              {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) do begin{$I-}
                {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
                WriteHostText(ImpoFlag7Text+#13#10);
                SendHostMode3;
              end;
              close(FidoStream);
              FidoNum3 := ioresult;
            end else begin
              WriteHostText(#13#10'No messages'#13#10);
            end;
          end;
        end;
        83: begin
          if Val12<>0 then begin
            if UserArea9Value=0 then begin
              WriteHostText(#13#10'You must define a password first'#13#10);
            end else begin
              ImpoFlag7 := 0;
              WriteHostText(#13#10'Shutdown password : ');
              Val4 := 1;
              SendHostMode2(ImpoFlag7Text, 24, 1);
              Val4 := 0;
              if ImpoFlag7Text=UpperString(UserArea9) then begin
                if Val10<>0 then begin
                  ReportDialogsCarrier2(0);
                end;
                RunTermEng3('Supervisor shut down');
                HostFlag := 248;
              end;
            end;
          end;
        end;
        72: begin
          if Val12<>0 then begin
            FileNum19 := Val14 - 64;
            if NumFmtCallDos2(FileNum19Value)<>0 then begin
              ImpoFlag7Text := 'CD-ROM drive no free space';
            end else begin
              if diskfree(FileNum19Value)<>(-1) then begin
                if diskfree(FileNum19Value)=1073725440 then begin
                  ImpoFlag7Text := 'More than 1 Giga free';
                end else begin
                  ImpoFlag7Text := 'Free space: '+StrUtilCopyText3(diskfree(FileNum19Value), 15)+' bytes';
                end;
              end else begin
                ImpoFlag7Text := 'Drive not found';
              end;
            end;
            RunTermEng3(ImpoFlag7Text);
            WriteHostText(#13#10+ImpoFlag7Text+#13#10);
          end;
        end;
        78: begin
          if Val12<>0 then begin
            WriteHostText(#13#10'New path  : ');
            ImpoFlag7Text := Temp;
            Val4 := 1;
            SendHostMode2(ImpoFlag7Text, 46, 0);
            Val4 := 0;
            if ImpoFlag7Text<>Temp then begin
              ImpoFlag7Text := fexpand(AddBackslash(UpperString(ImpoFlag7Text)));
              findfirst(ImpoFlag7Text+'*.*', 63, SearchRec(ConfBuf9View));
              if (DosStatus=0) or (DosStatus=18) then begin
                Temp := ImpoFlag7Text;
                RunTermEng3('Change directory : '+Temp);
              end else begin
                WriteHostText(#13#10'Path not found'#13#10);
              end;
            end;
          end;
        end;
        69: begin
          if Val12<>0 then begin
            WriteHostText(#13#10'Erase     : ');
            ImpoFlag7 := 0;
            Val4 := 1;
            SendHostMode2(ImpoFlag7Text, 46, 0);
            Val4 := 0;
            ImpoFlag7Text := TrimChars(ImpoFlag7Text, [58, 92]);
            if ImpoFlag7<>0 then begin
              assign(FidoStream, Temp+ImpoFlag7Text);
              setfattr(FidoStreamValue, 32);
              FidoNum3 := ioresult;
              if FidoNum3=0 then begin
                erase(FidoStreamView);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  WriteHostText(#13#10'File erased'#13#10);
                  RunTermEng3('Erased : '+Temp+ImpoFlag7Text);
                end;
              end;
              if FidoNum3<>0 then begin
                WriteHostText(#13#10'Could not erase file'#13#10);
              end;
            end;
          end;
        end;
        76: begin
          if Val12<>0 then begin
            SetHostMode2;
            WriteHostText('Enter wildcard (CONFIG.SYS, D:AUTO*.*, E:HELLO?.TXT). Any key to stop search'#13#10);
            WriteHostText('Wildcard: ');
            ImpoFlag7 := 0;
            Val4 := 1;
            SendHostMode2(ImpoFlag7Text, 14, 0);
            Val4 := 0;
            WriteHostText(#13#10#10);
            if ImpoFlag7<>0 then begin
              RunTermEng3('Locating : '+ImpoFlag7Text);
              FileNum19 := ImpoFlag7;
              while (FileNum19>1) and (not ((ImpoFlag7Buffer[FileNum19 - 1]) in [58, 92])) do begin
                dec(FileNum19);
              end;
              UIFlag45Text := copy(ImpoFlag7Text, FileNum19, 255);
              FileNum19 := 0;
              if (ImpoFlag7>1) and (FidoFlag24 in [65..90]) and (ImpoFlag8=58) then begin
                HostModeFindFileDirectory(copy(ImpoFlag7Text, 1, 2));
              end else begin
                HostModeFindFileDirectory(copy(Temp, 1, 2));
              end;
              WriteHostText(#13' '#13#10);
            end;
          end;
        end;
        49..51: begin
          if Val12<>0 then begin
            FileNum19 := LastKey - 48;
            if Slot129[FileNum19].v<>0 then begin
              RunTermEng3('Calling external: '+UserBuf3Buffer[FileNum19]);
              TermUtilAssignFile3(0);
              if RunExternalProgram('', UserBuf4Buffer[FileNum19], 0, 0, 1)<>0 then begin
              end;
            end else begin
              WriteHostText(#13#10'No command defined'#13#10);
            end;
          end;
        end;
      end;
      if (LastKey<>291) and (HostFlag=0) then begin
        ScanHostMode2;
      end;
    until (LastKey=291) or (HostFlag<>0);
    if (LastKey=291) and (Val10<>0) then begin
      ReportDialogsCarrier2(0);
    end;
    CloseWindow;
  end;
  { Using the hostmode settings and help. }
  procedure HostModeFindFileSystem;
  var
    Arg: array[1..4] of byte;
  begin
    HostModeFindFileFiles;
  end;
begin
  PhonFlag40 := 1;
  ReportTermUtil(PhonFlag40);
  Val17 := XferFlag20;
  XferFlag20 := 1;
  Val4 := 0;
  LastKey := 0;
  if KeysFlag22<>0 then begin
    ShowTermUIScreen(0);
  end;
  Val8 := EngFlag34;
  EngFlag34 := 0;
  Val10 := 1;
  XferFlag := 0;
  OpenWindow(1, 1, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  RunWindows4;
  WriteColourAt(1, 1, FileFlag16, 'Terminate Host Mode');
  WriteColourAt(1, 2, InfoFlag18, RepeatChar(196, ScreenCols));
  ProcessWindows2(1, 3, ScreenCols, ScreenRows - 2, 7, InfoFlag42);
  WriteColourAt(1, ScreenRows - 1, InfoFlag18, RepeatChar(205, ScreenCols));
  DrawWindows(2, 4, ScreenCols - 44, 8, SetuFlag31, 3, 1);
  DrawWindows(2, 10, ScreenCols - 44, 22, SetuFlag31, 3, 1);
  DrawWindows(ScreenCols - 42, 4, ScreenCols - 1, 22, SetuFlag31, 3, 1);
  UserFlag51 := SetuFlag31;
  WriteAt(4, 4, chr(HelpFlag3)+' Status '+chr(HelpFlag2));
  ColourRect(5, 4, 12, 4, SetuFlag32);
  WriteAt(4, 10, chr(HelpFlag3)+' Modem '+chr(HelpFlag2));
  ColourRect(5, 10, 11, 10, SetuFlag32);
  WriteAt(ScreenCols - 11, 4, chr(HelpFlag3)+' System '+chr(HelpFlag2));
  ColourRect(ScreenCols - 10, 4, ScreenCols - 3, 4, SetuFlag32);
  UserFlag51 := SetuFlag33;
  WriteAt(ScreenCols - 40, 5, 'Environment : '+GetTaskEnv(TaskFlagView)+' ('+GetCpuProbe(CpuPPosnValue)+')');
  WriteAt(ScreenCols - 40, 6, 'Comm.       : COM'+LongStr(ConfFlag33)+','+LongStr(ConfTotal5)+' '+LongStr(ConfFlag34)+
chr(ConfFlag36)+LongStr(ConfFlag35));
  for FileNum19 := 1 to 10 do begin
    if Slot85[FileNum19].v<>0 then begin
      ImpoFlag7Text := 'Supervisor';
    end else begin
      ImpoFlag7Text := 'Normal';
    end;
    WriteAt(ScreenCols - 40, FileNum19 + 11, PadRight(ImpoFlag7Text, 11)+GetTermUtil11(Slot86[FileNum19].v)+'  '+copy(
UserBuf5Buffer[FileNum19], 1, 22));
  end;
  WriteColourAt(ScreenCols - 40, 11, SetuFlag34, 'Status     Call Username');
  SetWindow(4, 11, ScreenCols - 46, 21);
  MoveCursor(1, 1);
  if HostFlag2<>0 then begin
    Val10 := GetApCom3(EngTotal);
    WaitTicks(50);
    if GetApCom3(EngTotal)<>Val10 then begin
      Val10 := 1;
    end;
    HostModeFindFileFiles;
  end else begin
    if GetApCom3(EngTotal)<>0 then begin
      ImpoFlag7Text := 'Carrier is high, logging in';
      RunTermEng3(ImpoFlag7Text);
      ShowErrorMessage(ImpoFlag7Text, 0);
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      if LastKey<>27 then begin
        HostModeFindFileFiles;
      end;
    end;
    ImpoFlag7 := 0;
    if LastKey<>27 then begin
      repeat
        SetHelpTopic('HOSTSETT.HLP', '^hUsing the hostmode^n');         { Select help for this screen. }
        StartClock(6);
        WriteColourAt(1, ScreenRows, FileFlag16, PadRight('Esc-Exit  L-Logon  E-Edit messages  O-Open system  Alt-J DOS',
ScreenCols));
        if (TimeHostModeModem(1)=0) and (KeyReady=0) then begin
          ShowErrorMessage('Unable to initialise modem, retrying in 3 minutes', 1);
        end;
        DrawHostMode3('Waiting for a call');
        findfirst(ProgFlagView+'HOSTMODE.MSG', 32, SearchRec(ConfBuf9View));
        Val6 := 0;
        if DosStatus=0 then begin
          Val6 := 1;
        end;
        UserFlag51 := SetuFlag33;
        WriteAt(ScreenCols - 40, 7, 'Last caller : '+PadRight(copy(HostArea, 1, 24), 24));
        WriteAt(ScreenCols - 40, 8, 'Open system : '+YesNo(HostFlag3));
        WriteAt(ScreenCols - 40, 9, 'Messages    : '+YesNo(Val6));
        WriteAt(ScreenCols - 40, 10, 'Fax receive : '+YesNo(HostFlag5));
        StartClock(7);
        Val19 := 0;
        while (KeyReady=0) and (GetApCom3(EngTotal)=0) and (HostFlag=0) do begin
          if ElapsedSecs(7)>5 then begin
            if TermEngFindFile<>0 then begin
              HostFlag := 249;
            end;
            StartClock(7);
          end;
          if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
            RunTermUI7(0);
          end;
          UIFlag45Text := MenuFmtReadTime2+' ('+copy(WeekdayNamesBuffer[MenuFmtReadDate2], 1, 3)+')  '+MenuFmtReadDate;
          if ImpoFlag7Text<>UIFlag45Text then begin
            WindFlag24 := 0;
            WriteColourAt(ScreenCols - 24, 1, SetuFlag34, UIFlag45Text);
            WindFlag24 := 1;
            ImpoFlag7Text := UIFlag45Text;
          end;
          SetTermEng6;
          if UIAddr3View(EngTotal)<>0 then begin
            WaitTicks(50);
            UserFlag51 := SetuFlag33;
            while TermEngCopyData(HostFlag6)<>0 do begin
              {$I+}write(output, chr(HostFlag6)); {$I-}
            end;
            ImpoFlag7 := 0;
            FileNum19 := pos(TermUtilFindText(ModeArea9), UpperString(KeysFlag11Text));
            if FileNum19=0 then begin
              FileNum19 := pos('RING ', UpperString(KeysFlag11Text));
              if FileNum19<>0 then begin
                ImpoFlag7Text := copy(KeysFlag11Text, FileNum19 + 5, 255);
                SetuNum5 := pos(#13, ImpoFlag7Text);
                if (SetuNum5=0) or (not (FidoFlag24 in [48..57])) then begin
                  FileNum19 := 0;
                end else begin
                  ImpoFlag7Text := copy(ImpoFlag7Text, 1, SetuNum5 - 1);
                end;
              end;
            end;
            if FileNum19<>0 then begin
              inc(Val19);
              if UserFlag11=0 then begin
                FileNum19 := 0;
              end else begin
                if Val19<UserFlag11 then begin
                  FileNum19 := 0;
                end;
              end;
            end;
            if FileNum19<>0 then begin
              TermEngClearBuffer;
              if ImpoFlag7<>0 then begin
                ImpoFlag7Text := 'CallerID: '+ImpoFlag7Text;
                RunTermEng3(ImpoFlag7Text);
                {$I+}writeln(output, #13+ImpoFlag7Text); {$I-}
              end;
              WaitTicks(50);
              UpperTermEngDial(DialBuf3View, 0);
              DrawHostMode3('Picking up phone');
            end;
            if UpperHostModeFax<>0 then begin
              TimeHostModeModem(1);
            end;
          end;
          RunTaskEnv2;
        end;
        if KeyReady<>0 then begin
          LastKey := ReadKeyCode;
          case LastKey of
            292: begin
              ShellInDirectory(SetuArea3);
            end;
            315: begin
              ShowContextHelp;
            end;
            79, 111: begin
              HostFlag3 := byte(HostFlag3=0);
            end;
            69, 101: begin
              if ReportDialogsEditor(ProgFlagView+'HOSTMODE.MSG')<>0 then begin
              end;
              if ConfirmChoice('Delete messages', 0, 0)<>0 then begin
                assign(ImpoArea5, ProgFlagView+'HOSTMODE.MSG');
                erase(ImpoArea5);
                FidoNum3 := ioresult;
              end;
            end;
            76, 108: begin
              Val10 := 0;
              RunTermEng3('Local login');
              HostModeFindFileFiles;
              Val10 := 1;
            end;
            301: begin
              ConfirmTermEng;
            end;
          end;
          if (HostFlag=0) and (LastKey<>27) then begin
            LastKey := 0;
          end;
        end else begin
          if GetApCom3(EngTotal)<>0 then begin
            UpperHostModeFax;
            StartClock(6);                                              { Mark the start of the interval. }
            while (ElapsedSecs(6)<2) and (KeyReady=0) do begin
              RunTaskEnv2;
            end;
            if KeyReady<>0 then begin
              LastKey := ReadKeyCode;
            end;
            if LastKey<>27 then begin
              HostModeFindFileSystem;
            end;
          end;
        end;
      until (LastKey=27) or (LastKey=301) or (HostFlag<>0);
    end;
  end;
  if (LastKey=301) or (HostFlag2<>0) then begin
    HostFlag := 248;
  end;
  CloseWindow;
  EngFlag34 := Val8;
  if HostFlag2=0 then begin
    ReportDialogsCarrier3(0, ModeFlag9);
  end;
  XferFlag20 := Val17;
  ReportTermUtil(StarFlag22);
  PositionTermUtil5;
end;
end.
