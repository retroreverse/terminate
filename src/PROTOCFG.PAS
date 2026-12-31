{ Protocol setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ProtoCfg;
interface
uses Imports;
procedure RunProtoCfg3;
implementation

{ Dispatch on ProtArea45 and call OpenWindow, WriteAt. }
procedure RunProtoCfg3;

  { Update Arg12. }
  function PadProtoCfg(Arg12: byte): string;

  begin
    if Arg12<1 then begin
      Arg12 := 1;
    end;
    if Arg12<=9 then begin
      PadProtoCfg := copy(GetDialogsProtocol(Arg12), 1, 20);          { Extract the required part of the string. }
    end else begin
      PadProtoCfg := PadRight(CnstArea17View[Arg12].a, 20);
    end;
  end;


  { Test (byte(Arg12)<=9) and ProtArea41View[byte(Arg12)].a before continuing. }
  procedure SetProtoCfg(var Arg12);

  begin
    if (byte(Arg12)<=9) and ProtArea41View[byte(Arg12)].a then begin
      exit;
    end;
    if (byte(Arg12)>=10) and CnstArea15View[byte(Arg12)].a then begin
      exit;
    end;
    byte(Arg12) := 1;
  end;


  { Update Temp, SetuArea8, UserArea12 and call TermKeysUpdateTermKeys20. }
  procedure ProcessProtoCfgKey(Arg13: byte; Arg14: byte; var Arg12);
  var
    Temp: TStr1;  { argument to GetTermEng3 }
    Temp2: TFields4 absolute Temp;

  begin
    Temp := char(Arg12);
    SetuArea8 := 1;
    UserArea12 := GetTermEng3(Arg13, Arg14, 1, Temp);
    SetuArea8 := 0;
    FidoArea18 := false;
    if (Temp2.f<>' ') and (Temp2.f<>char(Arg12)) then begin
      for PbFiArea := 1 to 10 do begin
        if Temp2.f=XferArea9View[PbFiArea].a then begin
          FidoArea18 := true;
        end;
      end;
      for PbFiArea := 11 to 22 do begin
        if CnstArea16View[PbFiArea].a=Temp2.f then begin
          FidoArea18 := true;
        end;
      end;
    end;
    if FidoArea18 then begin
      ImpoArea3 := 0;
      for PbFiArea := 1 to 10 do begin
        if not (XferArea9View[PbFiArea].a in [#0, #32]) then begin
          ImpoArea3Text := ImpoArea3Text+XferArea9View[PbFiArea].a;
        end;
      end;
      for PbFiArea := 11 to 22 do begin
        if not (CnstArea16View[PbFiArea].a in [#0, #32]) then begin
          ImpoArea3Text := ImpoArea3Text+CnstArea16View[PbFiArea].a;
        end;
      end;
      TermKeysUpdateTermKeys20('Use space for no key, keys used: '+ImpoArea3Text, 50, 1);
    end else begin
      char(Arg12) := Temp2.f;
    end;
    WinPickUpdateWinPick20;
  end;


  { Dispatch on ProtArea48 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure ShowProtoCfgReceive;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-12, 2, char(CentreCol+38), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' ASCII transfer ');
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Settings for Receive/view and Send/view');
    TermKeysUpdateTermKeys16(2, 3, 'S', 'Strip high bit');
    TermKeysUpdateTermKeys16(2, 4, 'R', 'Remote abort char');
    WriteAt(2, 6, '- Send -');
    TermKeysUpdateTermKeys16(2, 8, 'L', 'Local echo');
    TermKeysUpdateTermKeys16(2, 9, 'B', 'Blank line -=> 1 Space');
    TermKeysUpdateTermKeys16(2, 10, 'I', 'Line pacing');
    WriteAt(31, 10, '(1/10 seconds)');
    TermKeysUpdateTermKeys16(2, 11, 'H', 'Character pacing');
    WriteAt(31, 11, '(1/10 seconds)');
    TermKeysUpdateTermKeys16(2, 12, 'T', 'CR translation');
    TermKeysUpdateTermKeys16(2, 13, 'F', 'LF translation');
    WriteAt(2, 15, '- Receive -');
    TermKeysUpdateTermKeys16(2, 17, 'A', 'CR translation');
    TermKeysUpdateTermKeys16(2, 18, 'N', 'LF translation');
    UserArea76 := SetuArea17;
    WriteAt(27, 3, OnOff(boolean(ProtArea22)));
    WriteAt(27, 4, ProtArea23);
    WriteAt(27, 8, OnOff(boolean(ProtArea24)));
    WriteAt(27, 9, OnOff(boolean(ProtArea25)));
    WriteAt(27, 10, LongStr(word(ProtArea26)));
    WriteAt(27, 11, LongStr(word(ProtArea27)));
    WriteAt(27, 12, NewlineModesView[ProtArea28]);
    WriteAt(27, 13, NewlineModesView[ProtArea29]);
    WriteAt(27, 17, NewlineModesView[ProtArea30]);
    WriteAt(27, 18, NewlineModesView[ProtArea31]);
    FormatHelpListFiles(20);
    repeat
      PbFiArea2 := #0#0'SR'#0#0#0'LBIHTF'#0#0#0'AN';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('PROTOCOL.HLP', '^hASCII send/receive^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      SetuArea9 := 0;
      ModeArea13 := 0;
      HostArea22 := 0;
      ProtArea7 := 0;
      ProtArea8 := 0;
      HostArea23 := 0;
      ModeArea18 := 0;
      ProtArea9 := 0;
      ModeArea19 := 0;
      { Check the keyboard input. }
      LastKey := PickItem(1, 18, ProtArea48, ord(ModeArea38), 1, 24, 1);
      if LastKey<>27 then begin
        case ProtArea48 of
          3: begin
            ToggleOnOff(27, 3, ProtArea22);
          end;
          4: begin
            UserArea12 := WinPickGetAscii(40, 2, ord(ModeArea38), UserArea26, SetuArea17, ord(UserArea27), ProtArea23, 0);
            WriteColourAt(27, 4, SetuArea17, ProtArea23);
          end;
          8: begin
            ToggleOnOff(27, 8, ProtArea24);
          end;
          9: begin
            ToggleOnOff(27, 9, ProtArea25);
          end;
          10: begin
            UserArea12 := DrawWinPick3(27, 10, ord(SetuArea17), SetuArea18, 3, 255, ProtArea26);
          end;
          11: begin
            UserArea12 := DrawWinPick3(27, 11, ord(SetuArea17), SetuArea18, 3, 255, ProtArea27);
          end;
          12: begin
            inc(ProtArea28);
            if ProtArea28>2 then begin
              ProtArea28 := 0;
            end;
            WriteAt(27, 12, PadRight(NewlineModesView[ProtArea28], 15));
          end;
          13: begin
            inc(ProtArea29);
            if ProtArea29>2 then begin
              ProtArea29 := 0;
            end;
            WriteAt(27, 13, PadRight(NewlineModesView[ProtArea29], 15));
          end;
          17: begin
            inc(ProtArea30);
            if ProtArea30>2 then begin
              ProtArea30 := 0;
            end;
            WriteAt(27, 17, PadRight(NewlineModesView[ProtArea30], 15));
          end;
          18: begin
            inc(ProtArea31);
            if ProtArea31>2 then begin
              ProtArea31 := 0;
            end;
            WriteAt(27, 18, PadRight(NewlineModesView[ProtArea31], 15));
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
    WinPickUpdateWinPick18;
    FormatHelpListFiles(18);
  end;


  { Dispatch on ProtArea46 and call OpenWindow, ProcessWindows. }
  procedure RunProtoCfg;

    { Dispatch on ProtArea46 and call OpenWindow, WriteColourAt. }
    procedure ShowProtoCfgProtocol;

    begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-30, 6, char(CentreCol+30), char(17), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Enable/disable protocols ');
      for CallArea4 := 1 to 10 do begin
        if ProtArea41View[CallArea4].a then begin
          WriteColourAt(2, ord(CallArea4Ch), ModeArea37, FileArea29);
        end;
        WriteColourAt(4, ord(CallArea4Ch), SetuArea17, XferArea9View[CallArea4].a);
        WriteColourAt(7, ord(CallArea4Ch), UserArea28, GetDialogsProtocol(ord(CallArea4Ch)));
      end;
      UserArea76 := UserArea26;
      ProcessWindows(26, 1, 26, 10, ord(DialArea4));
      PutCellChar(26, 0, ModeArea2);
      PutCellChar(26, 11, ModeArea3);
      FormatHelpListFiles(19);
      repeat
        for CallArea4 := 1 to 10 do begin
          CnstArea3View[CallArea4] := XferArea9View[CallArea4].a;
        end;
        SetHelpTopic('PROTOCOL.HLP', '^hEnable protocols^n');         { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        ModeArea := 1;
        ModeArea35 := 32;
        LastKey := PickItem(1, 10, ProtArea47, ord(ModeArea38), 4, 4, 1);
        if LastKey<>27 then begin
          if LastKey=32 then begin
            ProtArea41View[ProtArea47].a := not ProtArea41View[ProtArea47].a;
            if ProtArea41View[ProtArea47].a then begin
              WriteColourAt(2, ProtArea47, ModeArea37, FileArea29);
            end else begin
              WriteColourAt(2, ProtArea47, ModeArea37, ' ');          { Display the text with its screen attribute. }
            end;
          end else begin
            ProcessProtoCfgKey(4, ProtArea47, XferArea9View[ProtArea47].a);
            WriteColourAt(4, ProtArea47, SetuArea17, XferArea9View[ProtArea47].a);
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      CloseWindow;
      FormatHelpListFiles(18);
    end;


  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-23, 4, char(CentreCol+22), char(21), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Internal protocols ');
    UserArea76 := UserArea26;
    ProcessWindows(22, 1, 22, 16, ord(DialArea4));
    PutCellChar(22, 0, ModeArea2);
    PutCellChar(22, 17, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'E', 'Enable protocols');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'CPS adjust');
    WriteAt(27, 2, '%');
    TermKeysUpdateTermKeys16(2, 3, 'H', 'Hangup after time');
    TermKeysUpdateTermKeys16(2, 4, 'A', 'Hangup default');
    TermKeysUpdateTermKeys16(2, 7, 'L', 'Allow CRC-32');
    TermKeysUpdateTermKeys16(2, 8, 'O', 'Allow recovery');
    TermKeysUpdateTermKeys16(2, 9, 'K', 'Check file date');
    TermKeysUpdateTermKeys16(2, 10, 'T', 'Touch file');
    TermKeysUpdateTermKeys16(2, 11, 'I', 'Increase filename');
    TermKeysUpdateTermKeys16(2, 12, 'W', 'Always overwrite');
    TermKeysUpdateTermKeys16(2, 13, 'Z', 'Zmodem signature');
    TermKeysUpdateTermKeys16(2, 14, 'U', 'Auto upload');
    TermKeysUpdateTermKeys16(2, 16, 'S', 'ASCII send/receive');
    UserArea76 := SetuArea17;
    WriteAt(2, 6, 'Zmodem/ZedZap:');
    WriteAt(24, 2, LongStr(word(ProtArea40)));
    WriteAt(24, 3, LongStr(word(ProtArea41)));
    WriteAt(24, 4, YesNo(XferArea9));
    WriteAt(24, 7, YesNo(boolean(ProtArea32)));
    WriteAt(24, 8, YesNo(boolean(ProtArea33)));
    WriteAt(24, 9, YesNo(boolean(ProtArea36)));
    WriteAt(24, 10, YesNo(boolean(ProtArea34)));
    WriteAt(24, 11, YesNo(boolean(ProtArea35)));
    WriteAt(24, 12, YesNo(boolean(ProtArea37)));
    WriteAt(24, 13, ProtArea38);
    WriteAt(24, 14, YesNo(boolean(ProtArea39)));
    repeat
      PbFiArea2 := 'ECHA'#0#0'LOKTIWZU'#0'S';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('PROTOCOL.HLP', '^hInternal protocols^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      FormatHelpListFiles(18);
      SetuArea9 := 0;
      ProtArea7 := 0;
      ProtArea8 := 0;
      ProtArea9 := 0;
      LastKey := PickItem(1, 16, ProtArea46, ord(ModeArea38), 1, 21, 1);
      if LastKey<>27 then begin
        case ProtArea46 of
          1: begin
            ShowProtoCfgProtocol;
          end;
          2: begin
            UserArea12 := DrawWinPick3(24, 2, ord(SetuArea17), SetuArea18, 3, 100, ProtArea40);
          end;
          3: begin
            UserArea12 := DrawWinPick3(24, 3, ord(SetuArea17), SetuArea18, 3, 250, ProtArea41);
          end;
          4: begin
            ToggleYesNo(24, 4, XferArea9);
          end;
          7: begin
            ToggleYesNo(24, 7, ProtArea32);
          end;
          8: begin
            ToggleYesNo(24, 8, ProtArea33);
          end;
          9: begin
            ToggleYesNo(24, 9, ProtArea36);
          end;
          10: begin
            ToggleYesNo(24, 10, ProtArea34);
          end;
          11: begin
            ToggleYesNo(24, 11, ProtArea35);
          end;
          12: begin
            ToggleYesNo(24, 12, ProtArea37);
          end;
          13: begin
            UserArea12 := GetTermEng3(24, 13, 13, ProtArea38);
          end;
          14: begin
            ToggleYesNo(24, 14, ProtArea39);
          end;
          16: begin
            ShowProtoCfgReceive;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
  end;


  { Fill the buffer at PbFiArea2. }
  procedure RunProtoCfg2;

    { Fill the buffer at PbFiArea2. }
    procedure ShowProtoCfgProtocol2;

    begin
      { Display the text with its screen attribute. }
      WriteColourAt(22, 14, SetuArea17, PadRight(CnstArea60View[ProtArea2].a, 20));
      for CallArea4 := 1 to 20 do begin
        WriteAt(CallArea4 shl 1+20, 15, VideHelpGetVideHelp3(CnstArea60View2[ProtArea2][CallArea4]));
      end;
    end;


  begin
    OpenWindow(CentreCol-20, 6, char(CentreCol+13), char(19), UserArea26, UserArea28, 3, 1, UserArea27,
  ' External protocols ');
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hExternal protocols^n');         { Select help for this screen. }
      for CallArea4 := 1 to 12 do begin
        UserArea76 := ModeArea37;
        if CnstArea15View[CallArea4+10].a then begin
          WriteAt(2, ord(CallArea4Ch), FileArea29);
        end else begin
          WriteAt(2, ord(CallArea4Ch), ' ');
        end;
        UserArea76 := SetuArea17;
        WriteAt(4, ord(CallArea4Ch), PadRight(CnstArea17View[CallArea4+10].a, 20));
      end;
      FormatHelpListFiles(21);
      ModeArea := 1;
      ModeArea35 := 32;
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      { Check the keyboard input. }
      LastKey := PickItem(1, 12, ProtArea49, ord(ModeArea38), 1, 0, 1);
      if LastKey=32 then begin
        CnstArea15View[ProtArea49+10].a := not CnstArea15View[ProtArea49+10].a;
      end else if LastKey<>27 then begin
        ProtArea2 := ProtArea49+10;
        if ProtArea2 in [11..22] then begin
          OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Change protocol ');
          UserArea76 := UserArea26;
          WriteAt(0, 16, UserArea11+RepeatChar(ord(UserArea10), 78)+SmarArea3);
          for CallArea4 := 1 to 15 do begin
            WriteAt(20, ord(CallArea4Ch), DialArea4);
          end;
          WriteAt(20, 0, ModeArea2);
          WriteAt(20, 16, 'Á');
          UserArea76 := UserArea28;
          TermKeysUpdateTermKeys16(2, 1, 'P', 'Protocol name');
          TermKeysUpdateTermKeys16(2, 2, 'I', 'Information');
          TermKeysUpdateTermKeys16(2, 3, 'A', '[Path]+Filename');
          TermKeysUpdateTermKeys16(2, 4, 'S', 'Ask at downloads');
          TermKeysUpdateTermKeys16(2, 5, 'H', 'Change to UL dir');
          TermKeysUpdateTermKeys16(2, 6, 'C', 'Change to DL dir');
          TermKeysUpdateTermKeys16(2, 7, 'B', 'Batch');
          TermKeysUpdateTermKeys16(2, 8, 'O', 'Hotkey');
          TermKeysUpdateTermKeys16(2, 11, 'U', 'Upload parameters');
          TermKeysUpdateTermKeys16(2, 12, 'D', 'Download param.');
          TermKeysUpdateTermKeys16(2, 13, 'T', 'Auto-download');
          WriteAt(22, 9, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
          WriteAt(22, 10, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
          TermKeysUpdateTermKeys16(2, 14, 'G', 'Signature');
          TermKeysUpdateTermKeys16(2, 15, 'N', 'Signature hex');
          WriteAt(2, 17, 'If [Path] not is used, protocol path will be used instead.');
          WriteAt(2, 18, 'A signature is the charaters that the sending protocol is starting to send.');
          WriteAt(2, 19, 'Zmodem looks almost like this rz**'#24'B0000000000, you can monitor a new');
          WriteAt(2, 20, 'protocol with the ASCII download (PgDn,A), and then convert the bytes to');
          WriteAt(2, 21, 'hex. Just a small part of the signature 5-10 chars at the most it depends');
          WriteAt(2, 22, 'on how redundant the characters are. All 00 at the end is ignored.');
          UserArea76 := SetuArea17;
          WriteAt(22, 1, CnstArea17View[ProtArea2].a);
          WriteAt(22, 2, CnstArea18View[ProtArea2].a);
          WriteAt(22, 3, CnstArea61View[ProtArea2].a);
          WriteAt(22, 4, YesNo(boolean(CnstArea62View[ProtArea2].a)));
          WriteAt(22, 5, YesNo(boolean(CnstArea47View[ProtArea2].a)));
          WriteAt(22, 6, YesNo(boolean(CnstArea46View[ProtArea2].a)));
          WriteAt(22, 7, YesNo(boolean(CnstArea36View[ProtArea2].a)));
          WriteAt(22, 8, CnstArea16View[ProtArea2].a);
          WriteAt(22, 11, CnstArea63View[ProtArea2].a);
          WriteAt(22, 12, CnstArea64View[ProtArea2].a);
          WriteAt(22, 13, YesNo(boolean(CnstArea65View[ProtArea2].a)));
          ShowProtoCfgProtocol2;
          repeat
            PbFiArea2 := 'PIASHCBO'#0#0'UDTGN';
            move(HostArea11, HostArea27, ord(PbFiArea2Ch));           { Copy the data to the destination. }
            SetHelpTopic('PROTOCOL.HLP', '^t Change protocol ^m');
            FormatHelpListFiles(22);
            SetuArea9 := 0;
            HostArea25 := 0;
            ModeArea16 := 0;
            ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
            UserArea12 := PickItem(1, 15, ProtArea50, ord(ModeArea38), 1, 19, 1);
            if UserArea12<>27 then begin
              case ProtArea50 of
                1: begin
                  UserArea12 := GetTermEng3(22, 1, 20, CnstArea17View2[ProtArea2].a);
                end;
                2: begin
                  UserArea12 := GetTermEng3(22, 2, 40, CnstArea18View2[ProtArea2].a);
                end;
                3: begin
                  SetuArea8 := 1;
                  UserArea12 := GetTermEng3(22, 3, 50, CnstArea61View[ProtArea2].a);
                  SetuArea8 := 0;
                  PbFiArea2Ch := chr(0);
                  { Locate the text in the string. }
                  if (pos(':', CnstArea61View[ProtArea2].a)=0) and (pos('\', CnstArea61View[ProtArea2].a)=0) then begin
                    PbFiArea2 := SetuArea90;
                  end;
                  PbFiArea2 := PbFiArea2+CnstArea61View[ProtArea2].a;
                  ImpoArea3Text := PbFiArea2;
                  if TermScrGetTermScr3(PbFiArea2, 50, 1, 1) then begin
                  end;
                  if ImpoArea3Text<>PbFiArea2 then begin
                    CnstArea61View[ProtArea2].a := PbFiArea2;
                  end;
                  WriteAt(22, 3, PadRight(CnstArea61View[ProtArea2].a, 50));
                end;
                4: begin
                  ToggleYesNo(22, 4, CnstArea62View[ProtArea2].a);
                end;
                5: begin
                  ToggleYesNo(22, 5, CnstArea47View[ProtArea2].a);
                end;
                6: begin
                  ToggleYesNo(22, 6, CnstArea46View[ProtArea2].a);
                end;
                7: begin
                  ToggleYesNo(22, 7, CnstArea36View[ProtArea2].a);
                end;
                8: begin
                  ProcessProtoCfgKey(22, 8, CnstArea16View[ProtArea2].a);
                end;
                11: begin
                  UserArea12 := GetTermEng3(22, 11, 56, CnstArea63View2[ProtArea2].a);
                end;
                12: begin
                  UserArea12 := GetTermEng3(22, 12, 56, CnstArea64View2[ProtArea2].a);
                end;
                13: begin
                  ToggleYesNo(22, 13, CnstArea65View[ProtArea2].a);
                end;
                14: begin
                  fillchar(PbFiArea2, 256, 0);                        { Initialise the work area. }
                  PbFiArea2 := CnstArea60View[ProtArea2].a;
                  fillchar(CnstArea60View[ProtArea2].a, 21, 0);
                  UserArea12 := GetTermEng3(22, 14, 20, PbFiArea2);
                  CnstArea60View[ProtArea2].a := PbFiArea2;
                  ShowProtoCfgProtocol2;
                end;
                15: begin
                  WinPArea12 := false;
                  SetuArea8 := 1;
                  CallArea4 := 1;
                  while (UserArea12<>27) and (CallArea4<21) do begin
                    PbFiArea2 := VideHelpGetVideHelp3(CnstArea60View2[ProtArea2][CallArea4]);
                    UserArea12 := WinPickGetWinPick22(CallArea4 shl 1+20, 15, SetuArea17, char(SetuArea18), 2, PbFiArea2,
  FileArea9);
                    CnstArea60View2[ProtArea2][CallArea4] := UppercaseVideHelp(PbFiArea2);
                    inc(CallArea4);
                  end;
                  CallArea4 := 20;
                  while (CallArea4>0) and (CnstArea60View2[ProtArea2][CallArea4]=0) do begin
                    dec(CallArea4);
                  end;
                  CnstArea60View3[ProtArea2].a := CallArea4Ch;
                  SetuArea8 := 0;
                  WinPArea12 := true;
                  UserArea12 := 0;
                  ShowProtoCfgProtocol2;
                end;
              end;
              UserArea12 := 0;
            end;
          until UserArea12=27;
          UserArea12 := 0;
          CloseWindow;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
  end;


begin
  OpenWindow(CentreCol-22, 8, char(CentreCol+22), char(13), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Protocol options ');
  UserArea76 := UserArea26;
  for CallArea4 := 1 to 4 do begin
    WriteAt(17, ord(CallArea4Ch), DialArea4);
  end;
  WriteAt(17, 0, ModeArea2);
  WriteAt(17, 5, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Internal');
  WriteAt(2, 2, 'External');
  WriteAt(2, 3, 'Default');
  WriteAt(2, 4, 'Allow auto');
  ColourRect(2, 1, 2, 4, ord(ModeArea37));
  WriteColourAt(19, 4, SetuArea17, YesNo(boolean(ProtArea43)));       { Display the text with its screen attribute. }
  repeat
    PbFiArea2 := 'IEDA';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));
    SetHelpTopic('PROTOCOL.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    SetProtoCfg(ProtArea42);
    WriteColourAt(19, 3, SetuArea17, PadProtoCfg(ProtArea42));
    FormatHelpListFiles(17);
    SetuArea9 := 0;
    ModeArea20 := 0;
    { Check the keyboard input. }
    LastKey := PickItem(1, 4, ProtArea45, ord(ModeArea38), 1, 16, 1);
    if LastKey<>27 then begin
      case ProtArea45 of
        1: begin
          RunProtoCfg;
        end;
        2: begin
          RunProtoCfg2;
        end;
        3: begin
          SetHelpTopic('PROTOCOL.HLP', '^hDefault^n');                { Select help for this screen. }
          ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
          UserArea12 := ModemEdGetModemEd4(ProtArea42, ' Select default protocol ', 0);
          XferArea4 := ProtArea42;
        end;
        4: begin
          ToggleYesNo(19, 4, ProtArea43);
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  CloseWindow;
end;

end.
