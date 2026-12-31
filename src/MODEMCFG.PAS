{ Modem command strings. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ModemCfg;
interface
uses Imports;
procedure ModemCfgAllocBufferKey;
procedure RunModemCfg;
implementation

{ Allocate storage for Addr. }
procedure ModemCfgAllocBufferKey;
var
  Addr: pointer;  { argument to getmem }
  Addr2: pointer;  { argument to getmem }
  Value: byte;
  Temp: TByteArray1;  { temp }
  Idx: integer;
  Idx2: integer;
  Value2: byte;
  Value3: byte absolute Idx2;

begin
  if memavail<30000 then begin                                        { Check available heap space. }
    exit;
  end;
  if TermKeysSetReset3('TERMINAT.MOD') then begin
    WinPickUpdateWinPick17;
    StrUArea2 := 1517;
    getmem(Addr, 20250);
    getmem(Addr2, 4050);
    for Value2 := 1 to 250 do begin
      PItems(Addr)^[Value2].a := 0;
    end;
    Value := 0;
    readln(PbFiArea18, PbFiArea2);                                    { Read through the end of the line. }
    TermKeysUpdateTermKeys18('Reading modem configurations');
    while not eof(PbFiArea18) and (Value<250) do begin
      readln(PbFiArea18, PbFiArea2);
      if HostArea11='@' then begin
        inc(Value);
        PItems2(Addr)^[Value] := copy(PbFiArea2, 2, 80);
      end;
    end;
    close(PbFiArea18);
    CloseWindow;
    { Save the screen for the dialogue. }
    OpenWindow(ord(ScreenCols)-54, 2, char(ord(ScreenCols)-1-1), char(23), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Modem Quick install ');
    UserArea76 := UserArea26;
    WriteAt(1, 0, HostArea4+' Total modems : '+NumberField(word(Value), 3)+' '+HostArea3);
    UserArea76 := UserArea28;
    Idx := 1;
    Idx2 := 1;
    repeat
      SetHelpTopic('MODEMDIA.HLP', '^hInstall modem^n');
      for UserArea12 := 1 to 20 do begin
        WriteAt(1, ord(UserArea12Ch), PadRight(' '+PItems2(Addr)^[Idx-Idx2+UserArea12], 51));
      end;
      ColourRect(1, Value3, 51, Value3, ord(ModeArea38));
      UpdateOpCrt5(2, Value3);
      LastKey := ScreSaveGetScreSave;                                 { Check the keyboard input. }
      if LastKey<>27 then begin
        case LastKey of
          315: begin
            SetupIntlUpdateSetupIntl15;
          end;
          328: begin
            if Idx>1 then begin
              dec(Idx);
            end;
            if Idx2>1 then begin
              dec(Idx2);
            end;
          end;
          336: begin
            if Value>Idx then begin
              inc(Idx);
              if Idx2<20 then begin
                inc(Idx2);
              end;
            end;
          end;
          327: begin
            Idx := 1;
            Idx2 := 1;
          end;
          335: begin
            Idx := Value;
            if Value<20 then begin
              Idx2 := Value;
            end else begin
              Idx2 := 20;
            end;
          end;
          329: begin
            dec(Idx, 10);
            dec(Idx2, 10);
            if Idx<1 then begin
              Idx := 1;
            end;
            if Idx2<1 then begin
              Idx2 := 1;
            end;
          end;
          337: begin
            inc(Idx, 20);
            if Value<Idx then begin
              Idx := Value;
            end;
            if Value<20 then begin
              Idx2 := Value;
            end else begin
              Idx2 := 20;
            end;
          end;
          13, 32: begin
            if ConfirmChoice('Are you sure', 0, 0) then begin
              fillchar(PStr80(Addr2)^, 4050, 0);                      { Initialise the work area. }
              reset(PbFiArea18);
              PbFiArea2Ch := chr(0);
              while (pos(PItems2(Addr)^[Idx], PbFiArea2)=0) or eof(PbFiArea18) do begin
                readln(PbFiArea18, PbFiArea2);
              end;
              if eof(PbFiArea18) then begin
                TermKeysUpdateTermKeys19('Error in TERMINAT.MOD', 1);
              end else begin
                PStr80(Addr2)^ := copy(PbFiArea2, 2, 80);
                { Extract the required part of the string. }
                CnstAreaView[ord(ImpoArea4)].a := copy(PbFiArea2, 2, 20);
                Value2 := 1;
                PbFiArea2 := ' ';
                while not eof(PbFiArea18) and ((Value2<50) and (HostArea11<>'@')) do begin
                  inc(Value2);
                  readln(PbFiArea18, PbFiArea2);
                  if PbFiArea2Ch=#0 then begin
                    PbFiArea2 := ' ';
                  end else if HostArea11<>'@' then begin
                    PItems2(Addr2)^[Value2] := copy(PbFiArea2, 1, 80);
                  end;
                end;
                ImpoArea4View[ord(ImpoArea4)].a := LeadingNumber(PFields4(Addr2)^.f);
                FidoArea18 := false;
                for UserArea12 := 1 to 18 do begin
                  if ImpoArea4View[ord(ImpoArea4)].a=BaudRatesView[UserArea12] then begin
                    FidoArea18 := true;
                  end;
                end;
                if not FidoArea18 then begin
                  ImpoArea4View[ord(ImpoArea4)].a := ModeArea6;
                end;
                ImpoArea5 := copy(PFields5(Addr2)^.f, 1, 51);         { Extract the required part of the string. }
                ImpoArea7 := copy(PFields6(Addr2)^.f, 1, 36);
                ModeArea40 := copy(PFields7(Addr2)^.f, 1, 36);
                DialArea41 := copy(PFields8(Addr2)^.f, 1, 31);
                for UserArea12 := 1 to 4 do begin
                  CnstArea66View[UserArea12] := copy(PItems2(Addr2)^[UserArea12+6], 1, 21);
                end;
                DialArea42 := copy(PFields9(Addr2)^.f, 1, 31);
                if PFields10(Addr2)^.f='DTR' then begin
                  ModeArea42 := 100;
                end else begin
                  ModeArea42 := 0;
                  ModeArea43 := copy(PFields10(Addr2)^.f, 1, 31);     { Extract the required part of the string. }
                end;
                ModeArea44 := copy(PFields11(Addr2)^.f, 1, 21);
                if (ModeArea44='RING') and (pos('^M^J', ModeArea44)=0) then begin
                  ModeArea44 := ModeArea44+'^M^J';
                end;
                ModeArea46 := copy(PFields12(Addr2)^.f, 1, 21);
                ModeArea45 := copy(PFields13(Addr2)^.f, 1, 21);
                if PFields14(Addr2)^.f='0' then begin
                  PbSeArea23View[ord(ImpoArea4)].a := false;
                end else begin
                  PbSeArea23View[ord(ImpoArea4)].a := true;
                end;
                if PFields16(Addr2)^.f='1' then begin
                  PbSeArea22View[ord(ImpoArea4)].a := true;
                end else begin
                  PbSeArea22View[ord(ImpoArea4)].a := false;
                end;
              end;
              Value2 := 18;
              UserArea12 := 17;
              while (PFields17(Addr2)^.f[UserArea12+1].a=36) and (UserArea12<30) do begin
                inc(UserArea12);
              end;
              if Value2<=UserArea12 then begin
                { Save the screen for the dialogue. }
                OpenWindow(2, 2, char(78), char(UserArea12-Value2+6), UserArea26, UserArea28, 3, 1, UserArea27, ' '+copy(
  PStr80(Addr2)^, 1, 50)+' ');
                UserArea76 := SetuArea17;
                for PbFiArea := Value2 to UserArea12 do begin
                  WriteAt(2, PbFiArea-Value2+1+1, copy(PItems2(Addr2)^[PbFiArea], 2, 70));
                end;
                WriteColourAt(30, UserArea12-Value2+4, ModeArea37, ' Press any key ');
                LastKey := ScreSaveGetScreSave;
                CloseWindow;
              end;
              Value2 := UserArea12+1;
              while (PFields17(Addr2)^.f[UserArea12+1].a=94) and (UserArea12<40) do begin
                inc(UserArea12);
              end;
              if Value2<=UserArea12 then begin
                { Save the screen for the dialogue. }
                OpenWindow(2, 2, char(78), char(UserArea12-Value2+6), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Save configuration in modem ');
                UserArea76 := SetuArea17;
                for PbFiArea := Value2 to UserArea12 do begin
                  WriteAt(2, PbFiArea-Value2+1+1, copy(PItems2(Addr2)^[PbFiArea], 2, 70));
                end;
                if ConfirmChoice('Send these commands to modem ?', 0, 1) then begin
                  FileArea19 := ModeArea49;
                  ImpoArea := EngArea33;
                  EngArea33 := false;
                  ModeArea49 := chr(10);
                  for PbFiArea := Value2 to UserArea12 do begin
                    TermEngWriteWrite10(copy(PItems2(Addr2)^[PbFiArea], 2, PItems(Addr2)^[PbFiArea].a), 0);
                    WaitTicks(100);
                  end;
                  ModeArea49 := FileArea19;
                  EngArea33 := ImpoArea;
                end;
                CloseWindow;
              end;
              Value2 := UserArea12+1;
              while (PFields17(Addr2)^.f[UserArea12+1].a=42) and (UserArea12<50) do begin
                inc(UserArea12);
              end;
              if Value2<=UserArea12 then begin
                { Save the screen for the dialogue. }
                OpenWindow(2, 2, char(78), char(UserArea12-Value2+6), UserArea26, UserArea28, 3, 1, UserArea27, ' '+copy(
  PStr80(Addr2)^, 1, 50)+' ');
                UserArea76 := SetuArea17;
                for PbFiArea := Value2 to UserArea12 do begin
                  WriteAt(2, PbFiArea-Value2+1+1, copy(PItems2(Addr2)^[PbFiArea], 2, 70));
                end;
                WriteColourAt(30, UserArea12-Value2+4, ModeArea37, ' Press any key ');
                LastKey := ScreSaveGetScreSave;
                CloseWindow;
              end;
              close(PbFiArea18);
              LastKey := 255;                                         { Check the keyboard input. }
            end;
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=255);
    if LastKey=27 then begin
      TermKeysUpdateTermKeys20('If your modem is not in the list, consult your modem/hardware manual', 50, 1);
      TermKeysUpdateTermKeys20('or contact your modem distributor', 50, 1);
      LastKey := 0;
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
    freemem(Addr2, 4050);                                             { Return the work area to the heap. }
    freemem(Addr, 20250);
  end else begin
    TermKeysUpdateTermKeys19('Could not open TERMINAT.MOD', 1);
  end;
end;


{ Dispatch on ModeArea52 and call OpenWindow, WriteAt. }
procedure RunModemCfg;

  { Update HelpArea, HelpArea2, HelpArea3. }
  procedure ModemCfgCopyTextSend;

  begin
    HelpArea := 'Many many modems in pick list: quick configure. Flow control, init., etc,';
    HelpArea2 := 'Which string to send to modem, when starting program or pressing Alt-M,M';
    HelpArea3 := 'Change dial prefix / suffix commands to use when dialing';
    HelpArea4 := 'Alt-X: Command to send before closing down Terminate  << to set DTR low';
    HelpArea5 := 'What will your modem respond when connecting';
    HelpArea6 := 'Strings that report when your modem was not able to connect';
    HelpArea7 := 'Set DTR low in 1/100 second, default=100 (preferred), 0=Send string to modem';
    HelpArea8 := 'Response when incoming call arrives / String from modem saying command was ok';
    HelpArea9 := 'Timeout when dialing';
    HelpArea10 := 'What string can be used to abort dialing, normally ^M to abort, <~> to hang up';
    HelpArea11 := 'Delay: how long to wait between each call. Pause: when all numbers are called';
    { Extract the required part of the string. }
    HelpArea12 := copy('Which command will pick up the phone and connect, when: '+ModeArea44, 1, 80);
    HelpArea13 := 'If On then '+ModeArea46+' will be sent to modem';
    HelpArea14 := 'Strings to send before and after an autobaud change';
    HelpArea15 := 'When sending string to modem, use pause between each char, 1/100 seconds';
    HelpArea16 := 'At startup, if carrier send initstring anyway ?';
  end;


  { Copy data from HostArea11 to HostArea27. }
  procedure ShowModemCfgSend;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 6, char(CentreCol+40), char(18), UserArea26, UserArea28, 3, 0, UserArea27, ' Init strings ');
    UserArea76 := UserArea26;
    ProcessWindows(26, 1, 26, 11, ord(DialArea4));
    WriteAt(26, 0, ModeArea2);
    WriteAt(26, 12, ModeArea3);
    ProcessWindows(11, 1, 11, 11, ord(DialArea4));
    WriteAt(11, 0, ModeArea2);
    WriteAt(11, 12, ModeArea3);
    UserArea76 := UserArea28;
    for CallArea4 := 1 to 10 do begin
      WriteColourAt(2, ord(CallArea4Ch), UserArea28, 'Init');         { Display the text with its screen attribute. }
      WriteColourAt(7, ord(CallArea4Ch), ModeArea37, NumberField(CallArea4, 2));
    end;
    PutCellAttr(7, 10, UserArea28);
    TermKeysUpdateTermKeys16(2, 11, 'S', 'Send all');
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 10 do begin
      WriteAt(13, ord(CallArea4Ch), CnstArea24View[CallArea4].a);
      WriteAt(28, ord(CallArea4Ch), StarArea44View[CallArea4]);
    end;
    { Display the text with its screen attribute. }
    WriteColourAt(13, 11, SetuArea17, YesNo(boolean(ModeArea39)));
    ProtArea2 := 1;
    repeat
      PbFiArea2 := '1234567890S';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      HelpArea := 'Send to modem at startup, you can select initstring for each device';
      for CallArea4 := 2 to 10 do begin
        CnstArea27View[CallArea4] := 'Alternate init string, can be used for other devices';
      end;
      HelpArea11 := 'Send all init strings at startup';
      UserArea76 := SetuArea17;
      SetHelpTopic('MODEMDIA.HLP', '^hInit strings^n');               { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 11, ProtArea2, ord(ModeArea38), 1, 10, 1);
      if LastKey<>27 then begin
        if ProtArea2=11 then begin
          ToggleYesNo(13, 11, ModeArea39);
        end else begin
          UserArea12 := GetTermEng3(13, ProtArea2, 12, CnstArea24View[ProtArea2].a);
          if UserArea12<>27 then begin
            UserArea12 := GetTermEng3(28, ProtArea2, 50, StarArea44View2[ProtArea2].a);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
    ModemCfgCopyTextSend;
  end;


  { Dispatch on ProtArea2 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure ModemCfgUpdateCommand;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 7, char(CentreCol+39), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Prefix / Suffix ');
    UserArea76 := UserArea26;
    ProcessWindows(21, 1, 21, 14, ord(DialArea4));
    WriteAt(21, 0, ModeArea2);
    WriteAt(21, 15, ModeArea3);
    ProcessWindows(39, 1, 39, 14, ord(DialArea4));
    WriteAt(39, 0, ModeArea2);
    WriteAt(39, 15, ModeArea3);
    UserArea76 := UserArea28;
    for CallArea4 := 1 to 10 do begin
      { Display the text with its screen attribute. }
      WriteColourAt(2, ord(CallArea4Ch), UserArea28, 'Dialing prefix '+NumberField(CallArea4, 2));
    end;
    ColourRect(18, 1, 18, 10, ord(ModeArea37));
    TermKeysUpdateTermKeys16(2, 11, 'I', 'International code');
    TermKeysUpdateTermKeys16(2, 12, 'D', 'Dialing suffix 1');
    TermKeysUpdateTermKeys16(2, 13, 'A', 'Dialing suffix 2');
    TermKeysUpdateTermKeys16(2, 14, 'L', 'Dialing suffix 3');
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 10 do begin
      WriteAt(23, ord(CallArea4Ch), CnstArea13View[CallArea4]);
      WriteAt(41, ord(CallArea4Ch), CnstArea12View[CallArea4].a);
    end;
    WriteAt(41, 11, PbSeArea106);
    for CallArea4 := 1 to 3 do begin
      WriteAt(23, CallArea4+10+1, CnstArea14View[CallArea4]);
      WriteAt(41, CallArea4+10+1, PbSeArea106View[CallArea4].a);
    end;
    ProtArea2 := 1;
    repeat
      PbFiArea2 := '1234567890IDAL';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      HelpArea := 'Command to send to modem before dialing';
      for CallArea4 := 2 to 10 do begin
        CnstArea27View[CallArea4] := 'Alternate dialcommands like ATB1X1DT , AT&M0&N3DT';
      end;
      HelpArea11 := 'International code used for international calls, to get out of your country';
      HelpArea12 := 'Command to send after number ^M = Return, This one is used with the pointsystem';
      for CallArea4 := 13 to 14 do begin
        CnstArea27View[CallArea4] := 'Alternate suffix, if you are using calling cards, you might need this';
      end;
      UserArea76 := SetuArea17;
      SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');         { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 14, ProtArea2, ord(ModeArea38), 1, 20, 1);
      if LastKey<>27 then begin
        case ProtArea2 of
          1..10: begin
            UserArea12 := GetTermEng3(23, ProtArea2, 15, CnstArea13View2[ProtArea2].a);
            if UserArea12<>27 then begin
              UserArea12 := GetTermEng3(41, ProtArea2, 35, CnstArea12View[ProtArea2].a);
            end;
            CnstArea12View[ProtArea2].a := TrimRight(CnstArea12View[ProtArea2].a);
          end;
          11: begin
            UserArea12 := GetTermEng3(41, ProtArea2, 35, PbSeArea106);
          end;
          12..14: begin
            UserArea12 := GetTermEng3(23, ProtArea2, 15, CnstArea14View2[ProtArea2-10-1].a);
            if UserArea12<>27 then begin
              UserArea12 := GetTermEng3(41, ProtArea2, 35, PbSeArea106View[ProtArea2-10-1].a);
            end;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
    ModemCfgCopyTextSend;
  end;


  { Dispatch on ModeArea52 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure ModemCfgUpdateString2;
  var
    Value4: byte;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(ord(ScreenCols)-58, 8, char(ord(ScreenCols)-1-1), char(15), UserArea26, UserArea28, 3, 1, UserArea27,
  ' No connect strings ');
    UserArea76 := UserArea26;
    WriteAt(15, 0, ModeArea2);
    WriteAt(15, 7, ModeArea3);
    ProcessWindows(15, 1, 15, 6, ord(DialArea4));
    for CallArea4 := 1 to 6 do begin
      WriteColourAt(2, ord(CallArea4Ch), UserArea28, 'No Connect '+LongStr(CallArea4));
      WriteColourAt(17, ord(CallArea4Ch), SetuArea17, CnstArea66View[CallArea4]);
    end;
    Value4 := 1;
    repeat
      SetHelpTopic('MODEMDIA.HLP', '^hNo connect strings^n');         { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      for CallArea4 := 1 to 6 do begin
        CnstArea27View[CallArea4] := 'Modem return strings when failure, remember to uppercase';
      end;
      LastKey := PickItem(1, 6, Value4, ord(ModeArea38), 1, 14, 1);
      if LastKey<>27 then begin
        UserArea12 := GetTermEng3(17, Value4, 20, CnstArea66View[Value4]);
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
    ModemCfgCopyTextSend;
  end;


begin
  OpenWindow(CentreCol-38, 3, char(CentreCol+38), char(20), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Modem and dialling ');
  UserArea76 := UserArea26;
  for CallArea4 := 1 to 16 do begin
    WriteAt(21, ord(CallArea4Ch), DialArea4);
  end;
  WriteAt(21, 0, ModeArea2);
  WriteAt(21, 17, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'S', 'Install modem');
  WriteAt(23, 1, ' ^M Return  ~ « sec. pause  << DTR low  >> DTR high');
  TermKeysUpdateTermKeys16(2, 2, 'I', 'Init strings');
  TermKeysUpdateTermKeys16(2, 3, 'D', 'Dial prefix/suffix');
  TermKeysUpdateTermKeys16(2, 4, 'E', 'Exit string');
  TermKeysUpdateTermKeys16(2, 5, 'C', 'Connect string');
  TermKeysUpdateTermKeys16(2, 6, 'N', 'No connect strings');
  TermKeysUpdateTermKeys16(2, 7, 'H', 'Hang-up');
  TermKeysUpdateTermKeys16(2, 8, 'R', 'Ring/Ok string');
  TermKeysUpdateTermKeys16(2, 9, 'A', 'Dial time');
  WriteAt(27, 9, 'seconds');
  TermKeysUpdateTermKeys16(2, 10, 'L', 'Dial cancel string');
  TermKeysUpdateTermKeys16(2, 11, 'T', 'Redial timers');
  WriteAt(23, 11, 'Delay:      Pause:       seconds');
  TermKeysUpdateTermKeys16(2, 12, 'U', 'Auto-answer string');
  TermKeysUpdateTermKeys16(2, 13, 'O', 'Auto answer');
  TermKeysUpdateTermKeys16(2, 14, 'B', 'Baud change');
  WriteAt(23, 14, 'Before:                  After:');
  TermKeysUpdateTermKeys16(2, 15, 'M', 'Modem string delay');
  TermKeysUpdateTermKeys16(2, 16, 'F', 'Force initstring');
  UserArea76 := SetuArea17;
  WriteAt(23, 4, ModeArea41);
  WriteAt(23, 5, DialArea41);
  WriteAt(23, 7, LongStr(word(ModeArea42)));
  WriteAt(28, 7, ModeArea43);
  WriteAt(23, 8, ModeArea44);
  WriteAt(45, 8, ModeArea45);
  WriteAt(23, 9, LongStr(DialArea43));
  WriteAt(23, 10, DialArea42);
  WriteAt(30, 11, LongStr(FidoArea34));
  WriteAt(42, 11, LongStr(DialArea44));
  WriteAt(23, 12, ModeArea46);
  WriteAt(23, 13, OnOff(boolean(ScrArea21)));
  WriteAt(31, 14, ModeArea47);
  WriteAt(55, 14, ModeArea48);
  WriteAt(23, 15, LongStr(word(ord(ModeArea49))));
  WriteAt(23, 16, YesNo(boolean(ModeArea50)));
  ModemCfgCopyTextSend;
  repeat
    PbFiArea2 := 'SIDECNHRALTUOBMF';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('MODEMDIA.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 16, ModeArea52, ord(ModeArea38), 1, 20, 1);
    if LastKey<>27 then begin
      case ModeArea52 of
        1: begin
          ModemCfgAllocBufferKey;
        end;
        2: begin
          ShowModemCfgSend;
        end;
        3: begin
          ModemCfgUpdateCommand;
        end;
        4: begin
          UserArea12 := GetTermEng3(23, 4, 30, ModeArea41View);
        end;
        5: begin
          UserArea12 := GetTermEng3(23, 5, 30, DialArea41);
        end;
        6: begin
          ModemCfgUpdateString2;
        end;
        7: begin
          UserArea12 := DrawWinPick3(23, 7, ord(SetuArea17), SetuArea18, 3, 255, ModeArea42);
          if (UserArea12<>27) and (ModeArea42=0) then begin
            UserArea12 := GetTermEng3(28, 7, 30, ModeArea43);
          end;
        end;
        8: begin
          UserArea12 := GetTermEng3(23, 8, 20, ModeArea44);
          if UserArea12<>27 then begin
            UserArea12 := GetTermEng3(45, 8, 20, ModeArea45);
          end;
        end;
        9: begin
          UserArea12 := DrawWinPick4(23, 9, ord(SetuArea17), SetuArea18, 3, 600, DialArea43Count);
        end;
        10: begin
          UserArea12 := GetTermEng3(23, 10, 30, DialArea42);
        end;
        11: begin
          UserArea12 := DrawWinPick4(30, 11, ord(SetuArea17), SetuArea18, 3, 60, FidoArea34);
          if UserArea12<>27 then begin
            UserArea12 := DrawWinPick4(42, 11, ord(SetuArea17), SetuArea18, 4, 65000, DialArea44);
          end;
        end;
        12: begin
          UserArea12 := GetTermEng3(23, 12, 20, ModeArea46);
        end;
        13: begin
          ToggleOnOff(23, 13, ScrArea21);
        end;
        14: begin
          UserArea12 := GetTermEng3(31, 14, 15, ModeArea47);
          if UserArea12<>27 then begin
            UserArea12 := GetTermEng3(55, 14, 15, ModeArea48);
          end;
        end;
        15: begin
          UserArea12 := DrawWinPick3(23, 15, ord(SetuArea17), SetuArea18, 3, 255, ModeArea49);
        end;
        16: begin
          ToggleYesNo(23, 16, ModeArea50);
        end;
      end;
      if ModeArea52<>1 then begin
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
  until (LastKey=27) or (LastKey=255);
  CloseWindow;
end;

end.
