{ Host sessions and remote commands. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit HostMode;
interface
uses TTypes;
function UpperHostModeFax(Arg: byte): byte;
procedure HostModeUpdate;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, TermUI, RegInfo, TermUtil, AnsiAttr, FaxPick, TermEng,
  TermEmul, CpuProbe, NumFmt, XferWin, FileUtil, ApAbsPcl, ApCom, WinPick, KeyInput, TaskEnv, Windows, MenuFmt, StrUtil,
  OpCrt;
var
  UtilFlag2Text: string absolute UtilFlag2;
  ConfFlagCount: longint absolute ConfFlag;
  ConfFlagPtr: pointer absolute ConfFlag;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  MonthAbbrevBuffer: array[0..1] of TStr3 absolute MonthAbbrev;
  WeekdayNamesBuffer: array[0..1] of TStr9 absolute WeekdayNames;
  HostBufBuffer: array[0..1] of byte absolute HostBuf;
  CpuPPosnValue: byte absolute CpuPPosn;
  XferArea2Value: byte absolute XferArea2;
  XferAddrCount: longint absolute XferAddr;
  TaskFlagView: shortint absolute TaskFlag;
  EngTotalPtr: pointer absolute EngTotal;
  KeysFlag10Text: string absolute KeysFlag10;
  DialFlag12View: TStr1 absolute DialFlag12;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  DialBuf2View: TStr20 absolute DialBuf2;
  Slot18: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag30;
  Slot19: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag31;
  UserArea9Value: byte absolute UserArea9;
  UserBuf2Text: string absolute UserBuf2;
  UserBuf3Buffer: array[0..1] of TStr53 absolute UserBuf3;
  InfoBuf10View: TStr50 absolute InfoBuf10;
  Slot119: array[0..1] of record v: byte; f: array[1..53] of byte end absolute UserBuf4;
  UserBuf4Buffer: array[0..1] of TStr53 absolute UserBuf4;
  UserBuf5Buffer: array[0..1] of TStr189 absolute UserBuf5;
  Slot74: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserBuf8;
  UserBuf8Buffer: array[0..1] of TStr189 absolute UserBuf8;
  Slot86: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag26;
  Slot87: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag27;
  Slot88: array[0..1] of record v: byte; f: array[1..189] of byte end absolute UserFlag28;
  UserBuf10Buffer: array[0..1] of TStr189 absolute UserBuf10;
  PhonStreamValue: byte absolute PhonStream;
  PhonStreamView: file absolute PhonStream;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  CallTotal3Value: byte absolute CallTotal3;
  CallTotal3Word: word absolute CallTotal3;
  EmsiNum2View: TByteArray12 absolute EmsiNum2;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  Slot120: array[0..1] of record v: byte; f: array[1..79] of byte end absolute HostBuf3;
  HostBuf3Buffer: array[0..1] of TStr79 absolute HostBuf3;
  InfoArea198Value: byte absolute InfoArea198;
  HostFlag41View: TStr79 absolute HostFlag41;
  InfoArea199Value: byte absolute InfoArea199;
  InfoArea200Value: byte absolute InfoArea200;
  FidoArea3Value: byte absolute FidoArea3;
  NodeArea3Value: byte absolute NodeArea3;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  InfoAddrView: TCallBack absolute InfoAddr;
  UIAddr3View: TCallBack3 absolute UIAddr3;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Fold the text to upper case. }
function UpperHostModeFax(Arg: byte): byte;
begin
  UpperHostModeFax := 0;
  if (Arg<>0) and (((pos(TermUtilFindText(UserBuf2Text), UpperString(KeysFlag10Text)))<>0) or (pos('+FCON',
  KeysFlag10Text)<>0) or (pos(
'FAX', KeysFlag10Text)<>0) or (pos('CED', KeysFlag10Text)<>0)) then begin
    TermEngClearBuffer;
    if UserFlag13<>0 then begin
      FaxPickUpdate2;
    end else begin
      RunExternalProgram('', InfoBuf10View, 0, 0, 1);
    end;
    UpperHostModeFax := 1;
  end;
end;
{ Host mode update. }
procedure HostModeUpdate;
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
  Val13: byte;
  Val14: byte absolute Val13;
  Val15: byte;
  Val16: byte absolute Val15;
  Buf194: array[1..46] of byte;
  Val17: byte;
  Val18: byte absolute Val17;
  Val19: byte;
  Temp: TStr46 absolute Val19;
  Buf195: array[1..48] of byte;
  Temp2: TStr46 absolute Buf195;
  Val20: byte;
  Val21: byte absolute Val20;
  Val22: byte;
  Val23: byte absolute Val22;
  Val24: byte;
  Val25: byte absolute Val24;
  Val26: byte;
  Val27: byte absolute Val26;
  { Set the host session. }
  procedure SetHostMode2;
  begin
    if Val12<>0 then begin
      if Val25<>0 then begin
        PutString(EngTotalPtr, #27'[2J');
      end else begin
        PutString(EngTotalPtr, #12);
      end;
    end;
    ClearWindow;
    RunTermEmul11(1, 1);
    Val2 := 0;
    FidoFlag25 := 0;
  end;
  { Scan the host session. }
  procedure ScanHostMode2;
  begin
    ScanWinPick2;
    if Val12<>0 then begin
      while TermEngCopyData(HostFlag39)<>0 do begin
      end;
      TermEngClearBuffer;
    end;
  end;
  { Return the host session. }
  function GetHostMode2(Temp3: string): string;
  var
    Buf196: array[1..80] of byte;
    Val28: byte absolute Buf196;
    Temp4: TStr79 absolute Buf196;
  begin
    Val28 := 0;
    if Val25<>0 then begin
      if TermUtilGet(Temp3+'.ANS')<>0 then begin
        Temp4 := UtilFlag2Text+Temp3+'.ANS';
      end else begin
        if FileExists(Temp3+'.ANS')<>0 then begin
          Temp4 := Temp3+'.ANS';
        end;
      end;
    end;
    if (Val25=0) or (Val28=0) then begin
      if TermUtilGet(Temp3+'.ASC')<>0 then begin
        Temp4 := UtilFlag2Text+Temp3+'.ASC';
      end else begin
        if FileExists(Temp3+'.ASC')<>0 then begin
          Temp4 := Temp3+'.ASC';
        end;
      end;
    end;
    if Val28=0 then begin
      if TermUtilGet(Temp3+'.TXT')<>0 then begin
        Temp4 := UtilFlag2Text+Temp3+'.TXT';
      end else begin
        if FileExists(Temp3+'.TXT')<>0 then begin
          Temp4 := Temp3+'.TXT';
        end;
      end;
    end;
    GetHostMode2 := Temp4;
  end;
  { Return the host session. }
  function GetHostMode: byte;
  begin
    GetHostMode := byte((KeyReady<>0) or (UIAddr3View(EngTotal)<>0));
  end;
  { Allow for the width of the current screen. }
  function DrawHostMode(Temp3: byte): word;
  begin
    LastKey := 0;
    while LastKey=0 do begin
      if (KeyReady=0) and (Val12<>0) and (GetApCom3(EngTotal)=0) then begin
        if UserFlag11<>0 then begin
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
              WriteColourAt(ScreenCols - 10, ScreenRows - 2, FileFlag14, '         ');
              UserFlag50 := UserFlag9;
              SetHostMode2;
              ShowTermUIScreen(1);
              LastKey := 0;
              while (LastKey<>277) and ((GetApCom3(EngTotal)<>0) or (Val12<>0)) do begin
                while KeyReady<>0 do begin
                  LastKey := ReadKeyCode;
                  if LastKey<>277 then begin
                    PositionTermEng3(WinPFlag9);
                  end;
                end;
                while TermEngCopyData(HostFlag39)<>0 do begin
                  PositionTermEng4(HostFlag39);
                end;
              end;
              PutString(EngTotalPtr, '**EMSI_TCH3C60'#13);
              ShowTermUIScreen(0);
              WriteColourAt(ScreenCols - 10, ScreenRows, 112, '         ');
              UserFlag50 := UserFlag9;
              SetHostMode2;
              WaitTicks(50);
              TermEngClearBuffer;
              ScanHostMode2;
              LastKey := 13;
            end;
          end;
        end else begin
          if UIAddr3View(EngTotal)<>0 then begin
            InfoAddrView(EngTotal, @HostFlag39);
            LastKey := HostFlag39;
          end;
        end;
      end;
    end;
    if Temp3<>0 then begin
      LastKey := GetWinPick10(LastKey);
    end;
    DrawHostMode := LastKey;
  end;
  { Write host text. }
  procedure WriteHostText(Temp3: string);
  var
    Val29: byte;
    Val30: byte absolute Val29;
  begin
    for Val30 := 1 to TOctetView5(Temp3).v do begin
      PositionTermEng4(TOctetView4(Temp3).v[Val30]);
    end;
    if Val12<>0 then begin
      PutString(EngTotalPtr, Temp3);
    end;
  end;
  { Check the file operation. }
  procedure HostModeAssignFilePath(Temp3: string);
  var
    Buf197: array[1..256] of byte;
    Temp5: text absolute Buf197;
    Buf198: array[1..258] of byte;
    Buf199: array[0..1] of byte absolute Buf198;
    Val31: byte absolute Buf198;
    Temp6: string absolute Buf198;
  begin
    Temp6 := GetHostMode2(Temp3);
    if Val31<>0 then begin
      assign(Temp5, Temp6);
      reset(Temp5);
      if ioresult=0 then begin
        {$I+}while (byte(eof(Temp5)))=0 do begin{$I-}
          {$I+}readln(Temp5, Temp6); {$I-}
          CallNum := pos('$PATH', Temp6);
          if CallNum<>0 then begin
            delete(Temp6, CallNum, 5);
            insert(Temp, Temp6, CallNum);
          end;
          CallNum := pos('$X', Temp6);
          if (CallNum<>0) and ((Buf199[CallNum + 2]) in [49..51]) then begin
            delete(Temp6, CallNum, 15);
            insert(PadRight(UserBuf3Buffer[word(LeadingNumber(chr(Buf199[CallNum + 2])))], 15), Temp6, CallNum);
          end;
          WriteHostText(Temp6+#13#10);
        end;
        {$I+}close(Temp5); {$I-}
        close(PhonStream);
        FidoNum3 := ioresult;
      end;
    end else begin
      WriteHostText(Temp3+' menu not found'+#13#10);
    end;
  end;
  { Send host mode. }
  procedure SendHostMode;
  begin
    Val2 := 0;
    if Val25<>0 then begin
      WriteHostText(RunAnsiAttr(7));
    end;
    WriteHostText(#13'Press ENTER to continue.');
    DrawHostMode(0);
    WriteHostText(#13#10);
  end;
  { Remove characters from the string. }
  function SendHostMode2(var Temp3: openstring; Temp7: byte; Val32: byte): word;
  var
    Val33: byte;
    Val34: byte absolute Val33;
  begin
    Val34 := 0;
    WriteHostText(Temp3);
    if Temp7<byte(Temp3[0]) then begin
      Temp7 := byte(Temp3[0]);
    end;
    repeat
      LastKey := DrawHostMode(0);
      if LastKey<>291 then begin
        Val34 := WinPFlag9;
        if Val4<>0 then begin
          Val34 := UpperCode(Val34);
        end;
        if (Val34=8) and (byte(Temp3[0])>0) then begin
          delete(Temp3, byte(Temp3[0]), 1);
          if KeysFlag18<>0 then begin
            WriteHostText(#8);
          end else begin
            WriteHostText(#8' '#8);
          end;
        end;
        if Val34=0 then begin
          Val34 := ReadKeyChar;
          Val34 := 0;
        end;
        if (Val34 in [32..255]) and (byte(Temp3[0])<Temp7) and ((Val6=0) or ((Val6<>0) and (Val34 in [48..57]))) then
begin
          Temp3 := Temp3+chr(Val34);
          if Val32<>0 then begin
            WriteHostText('.');
          end else begin
            WriteHostText(chr(Val34));
          end;
        end;
      end;
    until (byte(Temp3[0])>=Temp7) or (Val34=13) or (LastKey=291);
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
          FidoFlag25 := 1;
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
  procedure HostModeFindFileDirectory(Temp3: TStr79);
  var
    Buf200: array[1..14] of byte;
    Temp8: string absolute Buf200;
    Buf194: array[1..8] of byte;
    Val35: byte;
    Val36: byte absolute Val35;
    Buf201: array[1..21] of byte;
    Temp9: TByteArray43 absolute Buf201;
  begin
    inc(CallNum);
    if CallNum>4 then begin
      CallNum := 1;
    end;
    WriteHostText(#13+chr(HostBufBuffer[CallNum]));
    findfirst(Temp3+'\'+UIFlag41Text, 63, SearchRec(ConfBuf9View));
    while (DosStatus=0) and (FidoFlag25=0) do begin
      if (FileFlag36 and 16)=16 then begin
        WriteHostText(#13'     DIRECTORY  '+Temp3+'\'+FidoFlag28Text+#13#10);
      end else begin
        WriteHostText(#13+StrUtilCopyText3(NodeTotal2, 14)+'  '+Temp3+'\'+FidoFlag28Text+#13#10);
      end;
      SendHostMode3;
      findnext(SearchRec(ConfBuf9View));
    end;
    findfirst(Temp3+'\*.*', 63, SearchRec(Temp9));                      { Start the directory search. }
    while (DosStatus=0) and (GetHostMode=0) do begin
      if (Temp8<>'.') and (Temp8<>'..') and ((Val36 and 16)=16) then begin
        HostModeFindFileDirectory(Temp3+'\'+Temp8);
      end;
      findnext(SearchRec(Temp9));
    end;
  end;
  { Display the text with its screen attribute. }
  procedure DrawHostMode3(Temp3: string);
  begin
    WriteColourAt(4, 6, UserFlag9, PadRight(copy(Temp3, 1, 27), 27));
  end;
  { Mark the start of the interval. }
  function TimeHostModeModem(Temp3: byte): byte;
  var
    Buf202: byte;
    Val37: byte absolute Buf202;
    Val33: byte;
    Val34: byte absolute Val33;
  begin
    StartClock(6);
    while (TermEngCopyData(HostFlag39)<>0) and (ElapsedSecs(6)<5) do begin
    end;
    ClearWindow;
    TermEngClearBuffer;
    TimeHostModeModem := 0;
    Val37 := 0;
    Val34 := 0;
    if Temp3<>0 then begin
      DrawHostMode3('Initialising modem');
    end;
    while (Val34<5) and (Val37=0) and (KeyReady=0) do begin
      inc(Val34);
      if (Val34>1) and (Temp3<>0) then begin
        DrawHostMode3('Initialise try (#'+LongStr(Val34 - 1)+')');
      end;
      TermEngClearBuffer;
      UpperTermEngDial(UserArea6, 0);
      {$I+}write(output, chr(13)); {$I-}
      StartClock(6);                                                    { Mark the start of the interval. }
      while (ElapsedSecs(6)<5) and (Val37=0) and (KeyReady=0) do begin
        while (TermEngCopyData(HostFlag39)<>0) and (ElapsedSecs(6)<4) do begin
          {$I+}write(output, chr(HostFlag39)); {$I-}
        end;
        if (pos(GetTermUtil2(ModeArea10), UpperString(KeysFlag10Text)))<>0 then begin
          TimeHostModeModem := 1;
          Val37 := 1;
        end;
      end;
    end;
    WriteReceive(HostFlag30, 1);
  end;
  { Mark the start of the interval. }
  function ReportHostModePassword2(Temp3: byte): byte;
  var
    Buf203: array[1..27] of byte;
    Val38: byte absolute Buf203;
    Temp10: TStr25 absolute Buf203;
  begin
    ReportHostModePassword2 := 0;
    Val38 := 0;
    if Slot87[Temp3].v=1 then begin
      Temp10 := UserBuf10Buffer[Temp3];
    end else begin
      WriteHostText(#13#10#10'Number to call: (Press RETURN to enter hostmode now): ');
      TermEngClearBuffer;
      SendHostMode2(Temp10, 25, 0);
      WriteHostText(#13#10);
      if Val38=0 then begin
        ReportHostModePassword2 := 1;
        exit;
      end;
    end;
    if Val38=0 then begin
      ImpoFlag8Text := 'No number defined, hanging up';
      RunTermEng3(ImpoFlag8Text);
      SetHostMode2;
      WriteHostText(ImpoFlag8Text+#13#10);
      WaitTicks(200);
      ReportDialogsCarrier2(0);
    end else begin
      RunTermEng3('Callback in progress, calling '+Temp10);
      SetHostMode2;
      WriteHostText('Call back in progress, be ready to pick up the phone'#13#10);
      WaitTicks(200);
      ReportDialogsCarrier2(0);
      UpperTermEngDial(DialArea30, 0);
      WaitTicks(100);
      if HostFlag29=0 then begin
        {$I+}writeln(output, 'No security wait, calling back at once'); {$I-}
      end else begin
        {$I+}writeln(output, 'Security wait in progress! Esc to abort, SPACE to skip'); {$I-}
        StartClock(8);                                                  { Mark the start of the interval. }
        {$I+}write(output, 'Starting in '); {$I-}
        LastKey := 0;
        while (HostFlag29>ElapsedSecs(8)) and (LastKey<>27) and (LastKey<>32) do begin
          MoveCursor(14, CursorRow);
          {$I+}write(output, NumberField(HostFlag29 - ElapsedSecs(8), 3)); {$I-}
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
      ReportDialogsCarrier3(0, ModeFlag8);
      WaitTicks(100);
      if GetApCom3(EngTotal)<>0 then begin
        ShowErrorMessage('The carrier is still high or could not initialize modem', 1);
        RunTermEng3('Aborted');
      end else begin
        FlushInBuffer(EngTotal);
        WaitTicks(200);
        StartClock(8);
        UpperTermEngDial(DialArea29Buffer[Slot88[Temp3].v]+Temp10+ModeArea, 0);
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
          ImpoFlag8 := 0;
          TermEngClearBuffer;
          SendHostMode2(ImpoFlag8Text, 30, 1);
          if UpperString(ImpoFlag8Text)=UpperString(UserBuf8Buffer[Temp3]) then begin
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
  function SendHostModeProtocol(var Temp3): byte;
  var
    Buf202: byte;
    Val37: byte absolute Buf202;
  begin
    SendHostModeProtocol := 0;
    byte(Temp3) := 255;
    SetHostMode2;
    WriteHostText(#13#10#10'Choose protocol ?'#13#10#10);
    for CallNum := 1 to 9 do begin
      if (Slot18[CallNum].v<>0) or (CallNum=1) then begin
        WriteHostText('('+chr(Slot19[CallNum].v)+') '+GetDialogsProtocol(CallNumValue)+#13#10);
      end;
    end;
    LastKey := GetWinPick10(DrawHostMode(1));
    if LastKey=13 then begin
      exit;
    end;
    Val37 := WinPFlag9;
    for CallNum := 1 to 9 do begin
      if ((Slot18[CallNum].v<>0) or (CallNum=1)) and (Val37=Slot19[CallNum].v) then begin
        byte(Temp3) := CallNumValue;
        CallNum := 9;
      end;
    end;
    if byte(Temp3)<>255 then begin
      SendHostModeProtocol := 1;
    end;
  end;
  { Check the file operation. }
  procedure HostModeUpdate2;
  begin
    {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
    reset(PhonStream);
    if ioresult=0 then begin
      RunTermEng3('Typed file : '+Temp+ImpoFlag8Text);
      Val2 := 0;
      FidoFlag25 := 0;
      {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) and (TermEngCopyData(HostFlag39)=0) and (KeyReady=0) do
  begin{$I-}
        {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
        WriteHostText(ImpoFlag8Text+#13#10);
        SendHostMode3;
      end;
      close(PhonStream);
      FidoNum3 := ioresult;
    end else begin
      WriteHostText(#13#10'Could not find file'#13#10);
    end;
  end;
  { Start the directory search. }
  procedure HostModeUpdate3(Temp3: string; Temp7: string);
  begin
    if (TOctetView5(Temp7).v)<>0 then begin
      FileNum2 := 5000;
      ApAbsPclSetStatus2(XferAddr, ConfFlag, FileNum2);
      CallNum := 1;
      CallTotal3 := 0;
      while WordAt(Temp7, CallNumValue)<>'' do begin
        findfirst(Temp3+WordAt(Temp7, CallNumValue), 32, SearchRec(ConfBuf9View));
        while DosStatus=0 do begin
          ApAbsPclSetStatus3(XferAddr, ConfFlagPtr, Temp3+FidoFlag28Text);
          inc(CallTotal3, NodeTotal2);
          WriteHostText(StrUtilCopyText3(NodeTotal2, 14)+' '+FidoFlag28Text+#13#10);
          findnext(SearchRec(ConfBuf9View));
        end;
        inc(CallNum);
      end;
      if (ConfFlagCount<>0) and (CallTotal3>0) then begin
        WriteHostText(#10'Total size : '+StrUtilCopyText3(CallTotal3, 14)+#13#10);
        WriteHostText(#10'RETURN to start, (G)oodbye after transfer, (A)bort'#13#10#10);
        LastKey := 0;
        while (LastKey<>13) and (LastKey<>65) and (LastKey<>71) and (LastKey<>291) do begin
          LastKey := DrawHostMode(1);
        end;
        Val14 := 0;
        if LastKey=71 then begin
          LastKey := 13;
          Val14 := 1;
        end;
        if LastKey=13 then begin
          WriteHostText('Protocol: '+GetDialogsProtocol(Val27)+#13#10);
          case Val27 of
            1: begin
              FileFlag32 := 6;
            end;
            2: begin
              FileFlag32 := 10;
              PutString(EngTotalPtr, 'ZAP');
            end;
            3: begin
              FileFlag32 := 8;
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
          end;
          WriteHostText('Start receiving file(s), hold down CTRL-X to abort'#13#10);
          RunXferWin4(EngTotal, 0, FileFlag32, 0, '');
          TermEngClearBuffer;
          if Val14<>0 then begin
            if Val12<>0 then begin
              ReportDialogsCarrier2(0);
            end;
            LastKey := 291;
          end;
        end;
      end;
      FreeApAbsPcl5(XferAddrCount, ConfFlag, FileNum2);
    end;
  end;
  { Host mode update. }
  procedure HostModeUpdate4;
  var
    Buf202: array[1..2] of byte;
    Num6: word absolute Buf202;
    Buf204: array[1..6] of byte;
    Val39: byte absolute Buf204;
    Temp11: TStr5 absolute Buf204;
  begin
    repeat
      HostModeAssignFilePath('BULLETIN');
      Val39 := 0;
      WriteHostText(#13#10'Enter bulletin number (Return to exit) : ');
      Val6 := 1;
      SendHostMode2(Temp11, 3, 0);
      Val6 := 0;
      WriteHostText(#13#10);
      if Val39<>0 then begin
        assign(PhonStream, UtilFlag2Text+'BULLE'+ZeroPad(LeadingNumber(Temp11), 3)+'.TXT');
        HostModeUpdate2;
        WriteHostText(#13#10'Download file (y/N) A=All bulletins :');
        Num6 := DrawHostMode(1);
        if ((Num6=89) or (Num6=65)) and (SendHostModeProtocol(Val27)<>0) then begin
          SetHostMode2;
          if Num6=89 then begin
            HostModeUpdate3(UtilFlag2Text, 'BULLE'+ZeroPad(LeadingNumber(Temp11), 3)+'.TXT');
          end else begin
            if Num6=65 then begin
              HostModeUpdate3(UtilFlag2Text, 'BULLETIN.ASC BULLE???.TXT');
            end;
          end;
        end;
        Temp11 := ' ';
        Num6 := 0;
      end;
    until (Val39=0) or (Num6=291);
  end;
  { Host mode get directory drive. }
  procedure HostModeGetDirectoryDrive;
  var
    Buf194: array[1..2] of byte;
    Val33: byte;
    Val34: byte absolute Val33;
    Val40: byte;
    Val41: byte absolute Val40;
    Buf205: array[1..24] of byte;
    Buf206: array[3..4] of byte absolute Buf205;
  begin
    for CallTotal3 := 3 to 26 do begin
      CallTotal4 := longint(1) shl CallTotal3;
      if (InfoTotal9 and CallTotal4)<>0 then begin
        if DriveCapacity(CallTotal3Value)<>(-1) then begin
          Buf206[CallTotal3Word] := 1;
        end else begin
          Buf206[CallTotal3Word] := 0;
        end;
      end;
    end;
    SetHostMode2;
    WriteHostText('Drive  Size          Free  Current dir'#13#10#10);
    FidoFlag25 := 0;
    ImpoFlag7 := 0;
    HostFlag40 := 0;
    for CallNum := 3 to 26 do begin
      if NumFmtCallDos2(CallNumValue)<>0 then begin
        NumFFlag := CallNum - 1;
        SetNumFmt(NumFmtCallDos6, Val41);
        CallTotal3 := ((Val34 + (longint(Val41) * 60)) * 75) * NumFmtCallDos5(0);
        getdir(CallNumValue, ImpoFlag8Text);
        WriteHostText(PadRight('  '+chr(CallNum + 64)+'  CD-ROM  App. '+NumberField(CallTotal3 div 1000000, 4)+' MB', 27)+
ImpoFlag8Text+#13#10);
      end else begin
        if (Buf206[CallNum]<>0) and (DriveCapacity(CallNumValue)<>(-1)) then begin
          ImpoFlag8Text := '  '+chr(CallNum + 64)+' ';
          if DriveCapacity(CallNumValue)=1 then begin
            ImpoFlag8Text := ImpoFlag8Text+'>1 Giga';
            ImpoFlag7 := 1;
          end else begin
            ImpoFlag8Text := ImpoFlag8Text+'  '+NumberField(DriveCapacity(CallNumValue) div 1000000, 4)+'M';
          end;
          if DriveFree(CallNumValue)=1 then begin
            ImpoFlag8Text := ImpoFlag8Text+'       >1 Giga';
            HostFlag40 := 1;
          end else begin
            ImpoFlag8Text := ImpoFlag8Text+StrUtilCopyText3(DriveFree(CallNumValue), 14);
          end;
          getdir(CallNumValue, InfoArea198);
          UIFlag41Text := AddBackslash(InfoArea198)+'.';
          if CanonicalPath(UIFlag41Text)<>0 then begin
            InfoArea198 := UIFlag41Text;
          end;
          ImpoFlag8Text := ImpoFlag8Text+'  '+InfoArea198;
          WriteHostText(ImpoFlag8Text+#13#10);
        end;
      end;
    end;
    CallTotal3 := 0;
    CallTotal4 := 0;
    for CallNum := 3 to 26 do begin
      if Buf206[CallNum]<>0 then begin
        CallTotal5 := DriveCapacity(CallNumValue);
        CallTotal6 := DriveFree(CallNumValue);
        inc(CallTotal3, CallTotal5);
        inc(CallTotal4, CallTotal6);
        Buf206[CallNum] := 0;
        for SetuNum4 := 3 to 26 do begin
          if (Buf206[SetuNum4]<>0) and (DriveFree(SetuNum4Value)=CallTotal6) then begin
            Buf206[SetuNum4] := 0;
          end;
        end;
      end;
    end;
    ImpoFlag8Text := 'Total:  ';
    if ImpoFlag7<>0 then begin
      ImpoFlag8Text := ImpoFlag8Text+'>1 Giga   ';
    end else begin
      ImpoFlag8Text := ImpoFlag8Text+NumberField(CallTotal3 div 1000000, 5)+'M';
    end;
    ImpoFlag8Text := ImpoFlag8Text+'   Free:  ';
    if HostFlag40<>0 then begin
      ImpoFlag8Text := ImpoFlag8Text+'>1 Giga';
    end else begin
      ImpoFlag8Text := ImpoFlag8Text+StrUtilCopyText3(CallTotal4, 14);
    end;
    WriteHostText(#10+ImpoFlag8Text+#13#10);
    if (ImpoFlag7<>0) or (HostFlag40<>0) then begin
      WriteHostText('(OS fails to report larger than 1 Giga)'#13#10);
    end;
    SendHostMode;
  end;
  { Save the screen for the dialogue. }
  procedure HostModeFindFileFiles;
  var
    Buf202: array[1..2] of byte;
    Val37: byte absolute Buf202;
    Idx: integer absolute Buf202;
    Val33: byte;
    Val34: byte absolute Val33;
    Buf207: array[1..53] of byte;
    Val42: byte absolute Buf207;
    Temp12: TStr50 absolute Buf207;
  begin
    TermEngClearBuffer;
    RunTermEng3('User online');
    WriteColourAt(1, ScreenRows, 112, PadRight('Alt-H Hangup  Alt-Y Toggle chatter  Alt-J DOS', ScreenCols));
    OpenWindow(1, 1, ScreenCols, ScreenRows - 1, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
    RunWindows3;
    SetHostMode2;
    if Val12<>0 then begin
      Val25 := 0;
      PutString(EngTotalPtr, #27'[6n');
      StartClock(8);
      Val42 := 0;
      while (ElapsedSecs(8)<4) and (Val25=0) do begin
        if (TermEngCopyData(ImpoFlag6)<>0) and (Val42<40) then begin
          Temp12 := Temp12+chr(ImpoFlag6);
          if (pos(#27'[', Temp12)<>0) and (pos('R', Temp12)<>0) then begin
            Val25 := 1;
          end;
        end;
      end;
    end else begin
      Val25 := 1;
    end;
    HostModeAssignFilePath('WELCOME');
    WriteHostText('Welcome to Terminate '+UtilArea+' hostmode'+#13#10);
    WriteHostText(RepeatChar(CallFlag3, 35)+#13#10#13#10);
    if StarFlag17=3 then begin
      WriteHostText(GetStrUtil14('>†fã©é2≈\ºI˘èbπVÄ', 98498, -1161945329));
      if (UtilNum + 21)<UtilNum3 then begin
        WriteHostText('Expired '+LongStr(UtilNum3 - UtilNum)+' days');
      end else begin
        WriteHostText(LongStr((UtilNum + 21) - UtilNum3)+' days left');
      end;
      WriteHostText(')'#13#10);
    end else begin
      WriteHostText(GetStrUtil14(' T÷v®≥Z'#13'P¬|R‰¸', 63537, -1161950762)+RegistrationLine(1, 1)+#13#10);
    end;
    Idx := -1;
    Val34 := 0;
    LastKey := 0;
    while (Val34<3) and (Idx<0) and (LastKey<>291) do begin
      ImpoFlag8 := 0;
      while (ImpoFlag8=0) and (LastKey<>291) do begin
        WriteHostText(#13#10'Name    : ');
        TermEngClearBuffer;
        SendHostMode2(ImpoFlag8Text, 30, 0);
        RunTermEng3('Name entered: '+ImpoFlag8Text);
      end;
      UIFlag41Text := ImpoFlag8Text;
      if HostFlag28<>0 then begin
        Idx := 0;
      end;
      for CallNum := 1 to 10 do begin
        if UpperString(ImpoFlag8Text)=UpperString(UserBuf5Buffer[CallNum]) then begin
          Idx := CallNum;
        end;
      end;
      if (HostFlag28=0) and (Idx=0) then begin
        WriteHostText(#13#10'This is a closed system, you must have a username'#13#10);
      end;
      inc(Val34);
    end;
    if (Idx<0) or (LastKey=291) then begin
      RunTermEng3('Closed system, disconnecting');
      if LastKey<>291 then begin
        WriteHostText(#13#10'Sorry this is a closed system, you must have a username and a password'#13#10);
      end;
      WaitTicks(100);
      if Val12<>0 then begin
        ReportDialogsCarrier2(0);
      end;
      CloseWindow;
      exit;
    end else begin
      Val16 := 0;
      if Idx>0 then begin
        if Slot74[Idx].v=0 then begin
          InfoArea198 := 'No password defined for this user, disconnecting';
          RunTermEng3(InfoArea198);
          WriteHostText(#13#10+InfoArea198+#13#10);
          WaitTicks(100);
          if Val12<>0 then begin
            ReportDialogsCarrier2(0);
          end;
          CloseWindow;
          exit;
        end;
        Val34 := 0;
        FidoFlag25 := 0;
        repeat
          ImpoFlag8 := 0;
          while (ImpoFlag8=0) and (LastKey<>291) do begin
            WriteHostText(#13#10'Password: ');
            TermEngClearBuffer;
            SendHostMode2(ImpoFlag8Text, 30, 1);
          end;
          if UpperString(ImpoFlag8Text)=UpperString(UserBuf8Buffer[Idx]) then begin
            FidoFlag25 := 1;
          end;
          inc(Val34);
        until (FidoFlag25<>0) or (Val34>2);
        if (Val34=3) or (LastKey=291) then begin
          RunTermEng3('Password error, disconnecting');
          WriteHostText(#13#10'Disconnecting'#13#10);
          WaitTicks(100);
          if Val12<>0 then begin
            ReportDialogsCarrier2(0);
          end;
          CloseWindow;
          exit;
        end;
        if (Slot87[Idx].v>0) and (ReportHostModePassword2(Val37)=0) then begin
          if Val12<>0 then begin
            ReportDialogsCarrier2(0);
          end;
          CloseWindow;
          exit;
        end;
        Val16 := Slot86[Idx].v;
      end;
      if Val16<>0 then begin
        WriteHostText(#13#10'Welcome supervisor, you have total access to this computer'#13#10);
        RunTermEng3('Supervisor status');
      end else begin
        WriteHostText(#13#10'Welcome you have normal access'#13#10);
        RunTermEng3('Normal status');
      end;
      HostArea := UIFlag41Text;
      TermUtilAssignFile3(0);
    end;
    if (StarFlag5<>0) and (Val16<>0) then begin
      WriteHostText(#13#10#10'!!! Note that Supervisor access only is available in Terminate PROFESSIONAL !!!'#13#10);
      if Val12<>0 then begin
        Val16 := 0;
      end;
    end;
    Temp := AddBackslash(fexpand(UserArea7));
    Temp2 := AddBackslash(fexpand(UserArea8));
    repeat
      if Val16<>0 then begin
        HostModeAssignFilePath('SUPERVIS');
      end else begin
        HostModeAssignFilePath('NORMAL');
      end;
      LastKey := DrawHostMode(1);
      case LastKey of
        67: begin
          RunTermEng3('Wants chat');
          WriteColourAt(ScreenCols - 10, ScreenRows, 240, 'WANT CHAT');
          UserFlag50 := 7;
          if UserFlag11<>0 then begin
            ShowTermUtilTransfer(0);
          end;
          WriteHostText(#13#10'Operator paged'#13#10);
        end;
        66: begin
          HostModeUpdate4;
        end;
        77: begin
          SetHostMode2;
          WriteHostText('Enter up to 10 lines of text, empty line to stop'#13#10#13#10);
          fillchar(InfoArea198, 800, 0);
          CallNum := 0;
          FidoFlag25 := 0;
          repeat
            inc(CallNum);
            WriteHostText(NumberField(CallNum, 2)+' > ');
            SendHostMode2(HostBuf3Buffer[CallNum], 70, 0);
            WriteHostText(#13#10);
            if (CallNum>1) and ((Slot120[CallNum].v=0) or (CallNum=10)) then begin
              WriteHostText(#13#10'(S)ave, (A)bort: ');
              LastKey := 0;
              repeat
                LastKey := DrawHostMode(1);
              until (LastKey=291) or (LastKey=65) or (LastKey=83);
              FidoFlag25 := 1;
            end;
          until (FidoFlag25<>0) or (LastKey=291) or (InfoArea198Value=0);
          if (LastKey=291) or (LastKey=83) then begin
            RunTermEng3('Message written');
            WriteHostText(#13#10'Saving'#13#10);
            TermUtilAssignFile2(UtilFlag2Text+'HOSTMODE.MSG', 1);
            {$I+}writeln(PhonStream, #13#10+MenuFmtReadDate+' '+MenuFmtReadTime2+' Message from '+HostArea); {$I-}
            {$I+}writeln(PhonStream, RepeatChar(CallFlag3, 79)); {$I-}
            for SetuNum4 := 1 to CallNum - 1 do begin
              {$I+}writeln(PhonStream, HostBuf3Buffer[SetuNum4]); {$I-}
            end;
            if (CallNum=10) and (NodeArea3Value<>0) then begin
              {$I+}writeln(PhonStream, NodeArea3); {$I-}
            end;
            {$I+}writeln(PhonStream, RepeatChar(CallFlag3, 79)); {$I-}
            close(PhonStream);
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
              assign(PhonStream, Temp+'FILES.BBS');
              reset(PhonStream);
              if ioresult=0 then begin
                Val2 := 0;
                FidoFlag25 := 0;
                InfoArea198 := RunAnsiAttr(15);
                HostFlag41View := RunAnsiAttr(14);
                InfoArea199 := RunAnsiAttr(13);
                InfoArea200 := RunAnsiAttr(10);
                FidoArea3 := RunAnsiAttr(11);
                if Val25=0 then begin
                  InfoArea198Value := 0;
                  HostFlag41 := 0;
                  InfoArea199Value := 0;
                  InfoArea200Value := 0;
                  FidoArea3Value := 0;
                end;
                {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) and (LastKey<>291) and (UIAddr3View(EngTotal)=0)
do begin{$I-}
                  {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                  if ImpoFlag8<>0 then begin
                    if not (ImpoFlag9 in [32, 45, 128..255]) then begin
                      findfirst(Temp+WordAt(ImpoFlag8Text, 1), 32, SearchRec(ConfBuf9View));
                      if DosStatus=0 then begin
                        unpacktime(DialTotal5, DateTime(EmsiNum2View));
                        UIFlag41Text := NumberField(NodeTotal2, 10)+' '+NumberField(EmsiNum3, 2)+DialFlag12View+
  MonthAbbrevBuffer[HostNum2]+
DialFlag12View+copy(LongStr(EmsiNum2), 3, 2)+' ';
                        ImpoFlag8Text := PadRight(ImpoFlag8Text, 14);
                        insert(UIFlag41Text, ImpoFlag8Text, 14);
                      end else begin
                        insert('             Offline ', ImpoFlag8Text, 14);
                      end;
                      insert(FidoArea3, ImpoFlag8Text, 35);
                      insert(InfoArea200, ImpoFlag8Text, 25);
                      insert(InfoArea199, ImpoFlag8Text, 15);
                      insert(HostFlag41View, ImpoFlag8Text, 1);
                    end else begin
                      ImpoFlag8Text := InfoArea198+ImpoFlag8Text;
                    end;
                  end;
                  WriteHostText(TrimRight(ImpoFlag8Text)+#13#10);
                  SendHostMode3;
                end;
                close(PhonStream);
                FidoNum3 := ioresult;
              end else begin
                WriteHostText(#13#10'Unable to open FILES.BBS'#13#10);
              end;
            end else begin
              FidoNum3 := 1;
            end;
            LastKey := 0;
          end;
          if FidoNum3<>0 then begin
            findfirst(Temp+'DESCRIPT.ION', 34, SearchRec(ConfBuf9View));
            FidoNum3 := DosStatus;
            if FidoNum3=0 then begin
              WriteHostText(#13#10'DESCRIPT.ION found, show instead (Y/n): ');
              LastKey := DrawHostMode(1);
              WriteHostText(#13#10#13#10);
              if LastKey<>78 then begin
                assign(PhonStream, Temp+'DESCRIPT.ION');
                reset(PhonStream);
                if ioresult=0 then begin
                  Val2 := 0;
                  FidoFlag25 := 0;
                  {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) and (LastKey<>291) and (UIAddr3View(EngTotal)=
  0)
do begin{$I-}
                    {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                    if ImpoFlag8<>0 then begin
                      findfirst(Temp+WordAt(ImpoFlag8Text, 1), 32, SearchRec(ConfBuf9View));
                      if DosStatus=0 then begin
                        unpacktime(DialTotal5, DateTime(EmsiNum2View));
                        UIFlag41Text := NumberField(NodeTotal2, 10)+' '+NumberField(EmsiNum3, 2)+DialFlag12View+
  MonthAbbrevBuffer[HostNum2]+
DialFlag12View+copy(LongStr(EmsiNum2), 3, 2)+' ';
                        ImpoFlag8Text := PadRight(ImpoFlag8Text, 14);
                        CallNum := 1;
                        while ImpoFlag8Buffer[CallNum]<>32 do begin
                          inc(CallNum);
                        end;
                        ImpoFlag8Text := PadRight(copy(WordAt(ImpoFlag8Text, 1), 1, 13), 13)+UIFlag41Text+copy(
  ImpoFlag8Text,
CallNum + 1, 255);
                      end;
                    end;
                    WriteHostText(TrimRight(ImpoFlag8Text)+#13#10);
                    SendHostMode3;
                  end;
                  close(PhonStream);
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
            ImpoFlag8 := 0;
            Val4 := 1;
            SendHostMode2(ImpoFlag8Text, 12, 0);
            Val4 := 0;
            WriteHostText(#13#10#10);
            InfoArea198 := RunAnsiAttr(15);
            HostFlag41View := RunAnsiAttr(14);
            InfoArea199 := RunAnsiAttr(3);
            if Val25=0 then begin
              InfoArea198Value := 0;
              HostFlag41 := 0;
              InfoArea199Value := 0;
            end;
            if (ImpoFlag8=0) or (ImpoFlag8Text='*') then begin
              ImpoFlag8Text := '*.*';
            end else begin
              if GetStrUtil8([58, 92], ImpoFlag8Text)<>0 then begin
                ImpoFlag8Text := '*.*';
              end;
            end;
            findfirst(Temp+ImpoFlag8Text, 63, SearchRec(ConfBuf9View)); { Start the directory search. }
            FidoFlag25 := 0;
            Val2 := 0;
            while (DosStatus=0) and (FidoFlag25=0) and (LastKey<>291) and (UIAddr3View(EngTotal)=0) do begin
              unpacktime(DialTotal5, DateTime(EmsiNum2View));
              if (HostNum2>=1) and (HostNum2<=12) then begin
                ImpoFlag8Text := '   '+NumberField(EmsiNum3, 2)+'-'+MonthAbbrevBuffer[HostNum2]+'-'+copy(LongStr(
  EmsiNum2), 3, 2)+
' '+NumberField(EmsiNum4, 2)+':'+ZeroPad(EmsiNum5, 2);
              end else begin
                ImpoFlag8 := 0;
              end;
              if (FileFlag36 and 16)=16 then begin
                ImpoFlag8Text := PadRight(FidoFlag28Text, 14)+'             '+ImpoFlag8Text+'  DIRECTORY';
              end else begin
                ImpoFlag8Text := PadRight(FidoFlag28Text, 14)+NumberField(NodeTotal2, 13)+ImpoFlag8Text;
              end;
              insert(InfoArea199, ImpoFlag8Text, 28);
              insert(HostFlag41View, ImpoFlag8Text, 15);
              insert(InfoArea198, ImpoFlag8Text, 1);
              WriteHostText(ImpoFlag8Text+#13#10);
              findnext(SearchRec(ConfBuf9View));
              SendHostMode3;
            end;
          end;
          if LastKey<>291 then begin
            SendHostMode;
          end;
          LastKey := 0;
        end;
        84: begin
          ImpoFlag8 := 0;
          WriteHostText(#13#10'File to type : ');
          Val4 := 1;
          SendHostMode2(ImpoFlag8Text, 46, 0);
          Val4 := 0;
          WriteHostText(#13#10);
          if Val16=0 then begin
            assign(PhonStream, Temp+TrimChars(ImpoFlag8Text, [58, 92]));
          end else begin
            if (pos(':', ImpoFlag8Text)<>0) or (pos(':', ImpoFlag8Text)<>0) then begin
              assign(PhonStream, ImpoFlag8Text);
            end else begin
              assign(PhonStream, Temp+ImpoFlag8Text);
            end;
          end;
          HostModeUpdate2;
          SendHostMode;
        end;
        71: begin
          WriteHostText(#13#10'Say goodbye (y/N): ');
          LastKey := DrawHostMode(1);
          if LastKey=89 then begin
            HostModeAssignFilePath('GOODBYE');
            WaitTicks(300);
            if Val12<>0 then begin
              ReportDialogsCarrier2(0);
            end;
            RunTermEng3('User off-line');
            LastKey := 291;
          end;
        end;
        85: begin
          if SendHostModeProtocol(Val27)<>0 then begin
            LastKey := 0;
            if Val16<>0 then begin
              WriteHostText(#13#10#10'Where to put uploads ?'#13#10#10);
              WriteHostText('(1) '+Temp2+#13#10);
              WriteHostText('(2) '+Temp+#13#10);
              LastKey := DrawHostMode(1);
              case LastKey of
                49: begin
                  ImpoFlag8Text := Temp2;
                end;
                50: begin
                  ImpoFlag8Text := Temp;
                end;
                else begin
                  LastKey := 4095;
                end;
              end;
            end else begin
              ImpoFlag8Text := Temp2;
            end;
            if (LastKey<>291) and (LastKey<>4095) then begin
              SetHostMode2;
              if Val27 in [1..2, 7..9] then begin
                WriteHostText('Protocol: '+GetDialogsProtocol(Val27)+#13#10);
                WriteHostText('Start sending file(s), hold down CTRL-X to abort'#13#10);
                case Val27 of
                  1: begin
                    FileFlag32 := 6;
                  end;
                  2: begin
                    FileFlag32 := 10;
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
                end;
                OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, TranFlag6, TranFlag6, 0, 0, 0, '');
                RunXferWin4(EngTotal, 1, FileFlag32, 2, ImpoFlag8Text);
                CloseWindow;
                ImpoFlag6 := 18;
              end else begin
                WriteHostText('Protocol: '+GetDialogsProtocol(Val27)+#13#10);
                WriteHostText(#13#10'File    : ');
                TermEngClearBuffer;
                XferArea2Value := 0;
                SendHostMode2(XferArea2, 12, 0);
                if XferArea2Value<>0 then begin
                  WriteHostText(#13#10#10'Start sending file(s), hold down CTRL-X to abort'#13#10);
                  case Val27 of
                    3: begin
                      FileFlag32 := 8;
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
                  end;
                  OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, TranFlag6, TranFlag6, 0, 0, 0, '');
                  RunXferWin4(EngTotal, 1, FileFlag32, 2, '');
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
          if SendHostModeProtocol(Val27)<>0 then begin
            SetHostMode2;
            WriteHostText('Download from current directory, wildcards (*,?) are allowed'#13#10#10);
            ImpoFlag8 := 0;
            WriteHostText('Files: ');
            Val4 := 1;
            SendHostMode2(ImpoFlag8Text, 70, 0);
            Val4 := 0;
            WriteHostText(#13#10#10);
            HostModeUpdate3(Temp, ImpoFlag8Text);
          end;
        end;
        73: begin
          if Val16<>0 then begin
            HostModeGetDirectoryDrive;
          end;
        end;
        82: begin
          if Val16<>0 then begin
            SetHostMode2;
            FidoFlag25 := 0;
            Val2 := 0;
            assign(PhonStream, UtilFlag2Text+'HOSTMODE.MSG');
            {$I+}settextbuf(PhonStream, PhonFlag33, 4096); {$I-}
            reset(PhonStream);
            if ioresult=0 then begin
              RunTermEng3('Reading messages');
              {$I+}while ((byte(eof(PhonStream)))=0) and (FidoFlag25=0) do begin{$I-}
                {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                WriteHostText(ImpoFlag8Text+#13#10);
                SendHostMode3;
              end;
              close(PhonStream);
              FidoNum3 := ioresult;
            end else begin
              WriteHostText(#13#10'No messages'#13#10);
            end;
            SendHostMode;
          end;
        end;
        83: begin
          if Val16<>0 then begin
            if UserArea9Value=0 then begin
              WriteHostText(#13#10'You must define a password first'#13#10);
            end else begin
              ImpoFlag8 := 0;
              WriteHostText(#13#10'Shutdown password : ');
              Val4 := 1;
              SendHostMode2(ImpoFlag8Text, 24, 1);
              Val4 := 0;
              if ImpoFlag8Text=UpperString(UserArea9) then begin
                if Val12<>0 then begin
                  ReportDialogsCarrier2(0);
                end;
                RunTermEng3('Supervisor shut down');
                HostFlag7 := 248;
              end;
            end;
          end;
        end;
        72: begin
          if Val16<>0 then begin
            CallNum := Val18 - 64;
            if NumFmtCallDos2(CallNumValue)<>0 then begin
              ImpoFlag8Text := 'CD-ROM drive no free space';
            end else begin
              if diskfree(CallNumValue)<>(-1) then begin
                if diskfree(CallNumValue)=1073725440 then begin
                  ImpoFlag8Text := 'More than 1 Giga free';
                end else begin
                  ImpoFlag8Text := 'Free space: '+StrUtilCopyText3(diskfree(CallNumValue), 15)+' bytes';
                end;
              end else begin
                ImpoFlag8Text := 'Drive not found';
              end;
            end;
            RunTermEng3(ImpoFlag8Text);
            WriteHostText(#13#10+ImpoFlag8Text+#13#10);
            SendHostMode;
          end;
        end;
        78: begin
          if Val16<>0 then begin
            WriteHostText(#13#10'New path  : ');
            ImpoFlag8Text := Temp;
            Val4 := 1;
            SendHostMode2(ImpoFlag8Text, 46, 0);
            Val4 := 0;
            if ImpoFlag8Text<>Temp then begin
              ImpoFlag8Text := fexpand(AddBackslash(UpperString(ImpoFlag8Text)));
              findfirst(ImpoFlag8Text+'*.*', 63, SearchRec(ConfBuf9View));
              if (DosStatus=0) or (DosStatus=18) then begin
                Temp := ImpoFlag8Text;
                RunTermEng3('Change directory : '+Temp);
              end else begin
                WriteHostText(#13#10'Path not found'#13#10);
              end;
            end;
          end;
        end;
        69: begin
          if Val16<>0 then begin
            WriteHostText(#13#10'Erase     : ');
            ImpoFlag8 := 0;
            Val4 := 1;
            SendHostMode2(ImpoFlag8Text, 46, 0);
            Val4 := 0;
            ImpoFlag8Text := TrimChars(ImpoFlag8Text, [58, 92]);
            if ImpoFlag8<>0 then begin
              assign(PhonStream, Temp+ImpoFlag8Text);
              setfattr(PhonStreamValue, 32);
              FidoNum3 := ioresult;
              if FidoNum3=0 then begin
                erase(PhonStreamView);
                FidoNum3 := ioresult;
                if FidoNum3=0 then begin
                  WriteHostText(#13#10'File erased'#13#10);
                  RunTermEng3('Erased : '+Temp+ImpoFlag8Text);
                end;
              end;
              if FidoNum3<>0 then begin
                WriteHostText(#13#10'Could not erase file'#13#10);
              end;
              SendHostMode;
            end;
          end;
        end;
        76: begin
          if Val16<>0 then begin
            SetHostMode2;
            WriteHostText('Enter wildcard (CONFIG.SYS, D:AUTO*.*, E:HELLO?.TXT). Any key to stop search'#13#10);
            WriteHostText('Wildcard: ');
            ImpoFlag8 := 0;
            Val4 := 1;
            SendHostMode2(ImpoFlag8Text, 14, 0);
            Val4 := 0;
            WriteHostText(#13#10#10);
            if ImpoFlag8<>0 then begin
              RunTermEng3('Locating : '+ImpoFlag8Text);
              CallNum := ImpoFlag8;
              while (CallNum>1) and (not ((ImpoFlag8Buffer[CallNum - 1]) in [58, 92])) do begin
                dec(CallNum);
              end;
              UIFlag41Text := copy(ImpoFlag8Text, CallNum, 255);
              CallNum := 0;
              if (ImpoFlag8>1) and (ImpoFlag9 in [65..90]) and (ImpoFlag10=58) then begin
                HostModeFindFileDirectory(copy(ImpoFlag8Text, 1, 2));
              end else begin
                HostModeFindFileDirectory(copy(Temp, 1, 2));
              end;
              WriteHostText(#13' '#13#10);
              SendHostMode;
            end;
          end;
        end;
        49..51: begin
          if Val16<>0 then begin
            CallNum := LastKey - 48;
            if Slot119[CallNum].v<>0 then begin
              RunTermEng3('Calling external: '+UserBuf3Buffer[CallNum]);
              TermUtilAssignFile3(0);
              if RunExternalProgram('', UserBuf4Buffer[CallNum], 0, 0, 1)<>0 then begin
              end;
            end else begin
              WriteHostText(#13#10'No command defined'#13#10);
            end;
          end;
        end;
      end;
      if (LastKey<>291) and (HostFlag7=0) then begin
        ScanHostMode2;
      end;
    until (LastKey=291) or (HostFlag7<>0);
    if (LastKey=291) and (Val12<>0) then begin
      ReportDialogsCarrier2(0);
    end;
    CloseWindow;
  end;
  { Using the hostmode settings and help. }
  procedure HostModeFindFileSystem;
  var
    Arg2: array[1..4] of byte;
  begin
    HostModeFindFileFiles;
  end;
begin
  FileFlag32 := 1;
  ReportTermUtil(FileFlag32);
  Val21 := XferFlag21;
  XferFlag21 := 1;
  GetMemory(HostFlag30);
  Val4 := 0;
  Val6 := 0;
  LastKey := 0;
  if KeysFlag21<>0 then begin
    ShowTermUIScreen(0);
  end;
  Val10 := EngFlag33;
  EngFlag33 := 0;
  Val12 := 1;
  XferFlag := 0;
  OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
  RunWindows4;
  WriteColourAt(1, 1, FileFlag14, 'Terminate Host Mode');
  WriteColourAt(1, 2, TranFlag8, RepeatChar(TranFlag, ScreenCols));
  ProcessWindows2(1, 3, ScreenCols, ScreenRows - 2, 7, TranFlag16);
  WriteColourAt(1, ScreenRows - 1, TranFlag8, RepeatChar(WindFlag, ScreenCols));
  DrawWindows(2, 4, ScreenCols - 44, 8, ConfFlag30, 3, 1);
  DrawWindows(2, 10, ScreenCols - 44, 22, ConfFlag30, 3, 1);
  DrawWindows(ScreenCols - 42, 4, ScreenCols - 1, 22, ConfFlag30, 3, 1);
  UserFlag50 := ConfFlag30;
  WriteAt(4, 4, chr(HelpFlag3)+' Status '+chr(HelpFlag2));
  ColourRect(5, 4, 12, 4, HostFlag27);
  WriteAt(4, 10, chr(HelpFlag3)+' Modem '+chr(HelpFlag2));
  ColourRect(5, 10, 11, 10, HostFlag27);
  WriteAt(ScreenCols - 11, 4, chr(HelpFlag3)+' System '+chr(HelpFlag2));
  ColourRect(ScreenCols - 10, 4, ScreenCols - 3, 4, HostFlag27);
  UserFlag50 := UserFlag9;
  WriteAt(ScreenCols - 40, 5, 'Environment : '+GetTaskEnv(TaskFlagView)+' ('+GetCpuProbe(CpuPPosnValue)+')');
  WriteAt(ScreenCols - 40, 6, 'Comm.       : COM'+LongStr(ConfFlag36)+','+LongStr(ConfTotal5)+' '+LongStr(ConfFlag37)+
chr(ConfFlag39)+LongStr(ConfFlag38));
  for CallNum := 1 to 10 do begin
    if Slot86[CallNum].v<>0 then begin
      ImpoFlag8Text := 'Supervisor';
    end else begin
      ImpoFlag8Text := 'Normal';
    end;
    WriteAt(ScreenCols - 40, CallNum + 11, PadRight(ImpoFlag8Text, 11)+GetTermUtil11(Slot87[CallNum].v)+'  '+copy(
UserBuf5Buffer[CallNum], 1, 22));
  end;
  WriteColourAt(ScreenCols - 40, 11, SetuFlag10, 'Status     Call Username');
  SetWindow(4, 11, ScreenCols - 46, 21);
  MoveCursor(1, 1);
  if HostFlag8<>0 then begin
    Val12 := GetApCom3(EngTotal);
    WaitTicks(50);
    if GetApCom3(EngTotal)<>Val12 then begin
      Val12 := 1;
    end;
    if Val12<>0 then begin
      HostModeFindFileFiles;
    end else begin
      ShowTermUtil('Press any key for local logon');
      LastKey := 0;
      CallNum := 0;
      repeat
        ScanMenuFmt(100);
        inc(CallNum);
      until (KeyReady<>0) or (CallNum>9);
      CloseWindow;
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      if LastKey<>0 then begin
        HostModeFindFileFiles;
      end;
    end;
  end else begin
    if GetApCom3(EngTotal)<>0 then begin
      ImpoFlag8Text := 'Carrier is high, logging in';
      RunTermEng3(ImpoFlag8Text);
      ShowErrorMessage(ImpoFlag8Text, 0);
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
      end;
      if LastKey<>27 then begin
        HostModeFindFileFiles;
      end;
    end;
    ImpoFlag8 := 0;
    if LastKey<>27 then begin
      repeat
        SetHelpTopic('HOSTSETT.HLP', '^hUsing the hostmode^n');         { Select help for this screen. }
        StartClock(6);
        WriteColourAt(1, ScreenRows, FileFlag14, PadRight('Esc-Exit  L-Logon  E-Edit messages  O-Open system  Alt-J DOS',
ScreenCols));
        if (TimeHostModeModem(1)=0) and (KeyReady=0) then begin
          ShowErrorMessage('Unable to initialise modem, retrying in 3 minutes', 1);
        end;
        DrawHostMode3('Waiting for a call');
        findfirst(UtilFlag2Text+'HOSTMODE.MSG', 32, SearchRec(ConfBuf9View));
        Val8 := 0;
        if DosStatus=0 then begin
          Val8 := 1;
        end;
        UserFlag50 := UserFlag9;
        WriteAt(ScreenCols - 40, 7, 'Last caller : '+PadRight(copy(HostArea, 1, 24), 24));
        WriteAt(ScreenCols - 40, 8, 'Open system : '+YesNo(HostFlag28));
        WriteAt(ScreenCols - 40, 9, 'Messages    : '+YesNo(Val8));
        WriteAt(ScreenCols - 40, 10, 'Fax receive : '+YesNo(HostFlag30));
        StartClock(7);
        Val23 := 0;
        while (KeyReady=0) and (GetApCom3(EngTotal)=0) and (HostFlag7=0) do begin
          if ElapsedSecs(7)>5 then begin
            if TermEngFindFile<>0 then begin
              HostFlag7 := 249;
            end;
            StartClock(7);
          end;
          if (EngNum5>0) and (EngNum5<ElapsedSecs(6)) then begin
            RunTermUI7(0);
          end;
          UIFlag41Text := MenuFmtReadTime2+' ('+copy(WeekdayNamesBuffer[MenuFmtReadDate2], 1, 3)+')  '+MenuFmtReadDate;
          if ImpoFlag8Text<>UIFlag41Text then begin
            WindFlag24 := 0;
            WriteColourAt(ScreenCols - 24, 1, SetuFlag10, UIFlag41Text);
            WindFlag24 := 1;
            ImpoFlag8Text := UIFlag41Text;
          end;
          SetTermEng6;
          if UIAddr3View(EngTotal)<>0 then begin
            WaitTicks(50);
            UserFlag50 := UserFlag9;
            while TermEngCopyData(HostFlag39)<>0 do begin
              {$I+}write(output, chr(HostFlag39)); {$I-}
            end;
            ImpoFlag8 := 0;
            CallNum := pos(TermUtilFindText(ModeArea9), UpperString(KeysFlag10Text));
            if CallNum=0 then begin
              CallNum := pos('RING ', UpperString(KeysFlag10Text));
              if CallNum<>0 then begin
                ImpoFlag8Text := copy(KeysFlag10Text, CallNum + 5, 255);
                SetuNum4 := pos(#13, ImpoFlag8Text);
                if (SetuNum4=0) or (not (ImpoFlag9 in [48..57])) then begin
                  CallNum := 0;
                end else begin
                  ImpoFlag8Text := copy(ImpoFlag8Text, 1, SetuNum4 - 1);
                end;
              end;
            end;
            if CallNum<>0 then begin
              inc(Val23);
              if UserFlag12=0 then begin
                CallNum := 0;
              end else begin
                if Val23<UserFlag12 then begin
                  CallNum := 0;
                end;
              end;
            end;
            if CallNum<>0 then begin
              TermEngClearBuffer;
              if ImpoFlag8<>0 then begin
                ImpoFlag8Text := 'CallerID: '+ImpoFlag8Text;
                RunTermEng3(ImpoFlag8Text);
                {$I+}writeln(output, #13+ImpoFlag8Text); {$I-}
              end;
              WaitTicks(50);
              UpperTermEngDial(DialBuf2View, 0);
              DrawHostMode3('Picking up phone');
            end;
            if UpperHostModeFax(HostFlag30)<>0 then begin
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
              HostFlag28 := byte(HostFlag28=0);
            end;
            69, 101: begin
              if ReportDialogsEditor(UtilFlag2Text+'HOSTMODE.MSG')<>0 then begin
              end;
              if ConfirmChoice('Delete messages', 0, 0)<>0 then begin
                assign(ImpoArea5, UtilFlag2Text+'HOSTMODE.MSG');
                erase(ImpoArea5);
                FidoNum3 := ioresult;
              end;
            end;
            76, 108: begin
              Val12 := 0;
              RunTermEng3('Local login');
              HostModeFindFileFiles;
              Val12 := 1;
            end;
            301: begin
              ConfirmTermEng;
            end;
          end;
          if (HostFlag7=0) and (LastKey<>27) and (LastKey<>65535) then begin
            LastKey := 0;
          end;
        end else begin
          if GetApCom3(EngTotal)<>0 then begin
            UpperHostModeFax(HostFlag30);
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
      until (LastKey=27) or (LastKey=65535) or (HostFlag7<>0);
    end;
  end;
  if (LastKey=301) or (HostFlag8<>0) then begin
    HostFlag7 := 248;
  end;
  FaxPickUpdate3(HostFlag30);
  CloseWindow;
  EngFlag33 := Val10;
  if HostFlag8=0 then begin
    ReportDialogsCarrier3(0, ModeFlag8);
  end;
  XferFlag21 := Val21;
  ReportTermUtil(StarFlag26);
  PositionTermUtil5;
end;
end.
