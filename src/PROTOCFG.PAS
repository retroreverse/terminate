{ Protocol setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit ProtoCfg;
interface
uses Imports;
procedure RunProtoCfg3;
implementation

procedure RunProtoCfg3;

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


  procedure SetProtoCfg(var Arg12);

  begin
    if (byte(Arg12)<=9) and ProtArea43View[byte(Arg12)].a then begin
      exit;
    end;
    if (byte(Arg12)>=10) and CnstArea15View[byte(Arg12)].a then begin
      exit;
    end;
    byte(Arg12) := 1;
  end;


  procedure ProcessProtoCfgKey(Arg13: byte; Arg14: byte; var Arg12);
  var
    Temp: TStr1;
    Temp2: TFields4 absolute Temp;

  begin
    Temp := char(Arg12);
    UserArea6 := 1;
    SetuArea12 := GetTermEng3(Arg13, Arg14, 1, Temp);
    UserArea6 := 0;
    FidoArea9 := false;
    if (Temp2.f<>' ') and (Temp2.f<>char(Arg12)) then begin
      for PbFiArea := 1 to 10 do begin
        if Temp2.f=XferArea7View[PbFiArea].a then begin
          FidoArea9 := true;
        end;
      end;
      for PbFiArea := 11 to 22 do begin
        if CnstArea16View[PbFiArea].a=Temp2.f then begin
          FidoArea9 := true;
        end;
      end;
    end;
    if FidoArea9 then begin
      ImpoArea3 := 0;
      for PbFiArea := 1 to 10 do begin
        if not (XferArea7View[PbFiArea].a in [#0, #32]) then begin
          ImpoArea3Text := ImpoArea3Text+XferArea7View[PbFiArea].a;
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


  procedure ShowProtoCfgReceive;

  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-12, 2, char(CentreCol+38), char(22), UserArea31, UserArea32, 3, 1, HostArea11,
  ' ASCII transfer ');
    UserArea95 := UserArea32;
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
    UserArea95 := UserArea33;
    WriteAt(27, 3, OnOff(boolean(ProtArea24)));
    WriteAt(27, 4, ProtArea25);
    WriteAt(27, 8, OnOff(boolean(ProtArea26)));
    WriteAt(27, 9, OnOff(boolean(ProtArea27)));
    WriteAt(27, 10, LongStr(word(ProtArea28)));
    WriteAt(27, 11, LongStr(word(ProtArea29)));
    WriteAt(27, 12, NewlineModesView[ProtArea30]);
    WriteAt(27, 13, NewlineModesView[ProtArea31]);
    WriteAt(27, 17, NewlineModesView[ProtArea32]);
    WriteAt(27, 18, NewlineModesView[ProtArea33]);
    FormatHelpListFiles(20);
    repeat
      PbFiArea2 := #0#0'SR'#0#0#0'LBIHTF'#0#0#0'AN';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('PROTOCOL.HLP', '^hASCII send/receive^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      SetuArea9 := 0;
      ModeArea12 := 0;
      ModeArea13 := 0;
      ProtArea8 := 0;
      ProtArea9 := 0;
      ModeArea16 := 0;
      ModeArea20 := 0;
      ProtArea10 := 0;
      ModeArea21 := 0;
      { Check the keyboard input. }
      LastKey := PickItem(1, 18, ProtArea50, ord(UserArea34), 1, 24, 1);
      if LastKey<>27 then begin
        case ProtArea50 of
          3: begin
            ToggleOnOff(27, 3, ProtArea24);
          end;
          4: begin
            SetuArea12 := GetWindows2(40, 2, ord(UserArea34), UserArea31, UserArea33, ord(HostArea11), ProtArea25, 0);
            WriteColourAt(27, 4, UserArea33, ProtArea25);
          end;
          8: begin
            ToggleOnOff(27, 8, ProtArea26);
          end;
          9: begin
            ToggleOnOff(27, 9, ProtArea27);
          end;
          10: begin
            SetuArea12 := DrawWinPick3(27, 10, ord(UserArea33), SetuArea20, 3, 255, ProtArea28);
          end;
          11: begin
            SetuArea12 := DrawWinPick3(27, 11, ord(UserArea33), SetuArea20, 3, 255, ProtArea29);
          end;
          12: begin
            inc(ProtArea30);
            if ProtArea30>2 then begin
              ProtArea30 := 0;
            end;
            WriteAt(27, 12, PadRight(NewlineModesView[ProtArea30], 15));
          end;
          13: begin
            inc(ProtArea31);
            if ProtArea31>2 then begin
              ProtArea31 := 0;
            end;
            WriteAt(27, 13, PadRight(NewlineModesView[ProtArea31], 15));
          end;
          17: begin
            inc(ProtArea32);
            if ProtArea32>2 then begin
              ProtArea32 := 0;
            end;
            WriteAt(27, 17, PadRight(NewlineModesView[ProtArea32], 15));
          end;
          18: begin
            inc(ProtArea33);
            if ProtArea33>2 then begin
              ProtArea33 := 0;
            end;
            WriteAt(27, 18, PadRight(NewlineModesView[ProtArea33], 15));
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
    UpdateWindows2;
    FormatHelpListFiles(18);
  end;


  procedure RunProtoCfg;

    procedure ShowProtoCfgProtocol;

    begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-30, 6, char(CentreCol+30), char(17), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Enable/disable protocols ');
      for CallArea4 := 1 to 10 do begin
        if ProtArea43View[CallArea4].a then begin
          WriteColourAt(2, ord(CallArea4Ch), ModeArea39, FileArea22);
        end;
        WriteColourAt(4, ord(CallArea4Ch), UserArea33, XferArea7View[CallArea4].a);
        WriteColourAt(7, ord(CallArea4Ch), UserArea32, GetDialogsProtocol(ord(CallArea4Ch)));
      end;
      UserArea95 := UserArea31;
      ProcessWindows(26, 1, 26, 10, ord(UserArea12));
      PutCellChar(26, 0, UserArea8);
      PutCellChar(26, 11, UserArea9);
      FormatHelpListFiles(19);
      repeat
        for CallArea4 := 1 to 10 do begin
          CnstArea3View[CallArea4] := XferArea7View[CallArea4].a;
        end;
        SetHelpTopic('PROTOCOL.HLP', '^hEnable protocols^n');         { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        ModeArea := 1;
        ModeArea36 := 32;
        LastKey := PickItem(1, 10, ProtArea49, ord(UserArea34), 4, 4, 1);
        if LastKey<>27 then begin
          if LastKey=32 then begin
            ProtArea43View[ProtArea49].a := not ProtArea43View[ProtArea49].a;
            if ProtArea43View[ProtArea49].a then begin
              WriteColourAt(2, ProtArea49, ModeArea39, FileArea22);
            end else begin
              WriteColourAt(2, ProtArea49, ModeArea39, ' ');          { Display the text with its screen attribute. }
            end;
          end else begin
            ProcessProtoCfgKey(4, ProtArea49, XferArea7View[ProtArea49].a);
            WriteColourAt(4, ProtArea49, UserArea33, XferArea7View[ProtArea49].a);
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      CloseWindow;
      FormatHelpListFiles(18);
    end;


  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-23, 4, char(CentreCol+22), char(21), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Internal protocols ');
    UserArea95 := UserArea31;
    ProcessWindows(22, 1, 22, 16, ord(UserArea12));
    PutCellChar(22, 0, UserArea8);
    PutCellChar(22, 17, UserArea9);
    UserArea95 := UserArea32;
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
    UserArea95 := UserArea33;
    WriteAt(2, 6, 'Zmodem/ZedZap:');
    WriteAt(24, 2, LongStr(word(ProtArea42)));
    WriteAt(24, 3, LongStr(word(ProtArea43)));
    WriteAt(24, 4, YesNo(XferArea7));
    WriteAt(24, 7, YesNo(boolean(ProtArea34)));
    WriteAt(24, 8, YesNo(boolean(ProtArea35)));
    WriteAt(24, 9, YesNo(boolean(ProtArea38)));
    WriteAt(24, 10, YesNo(boolean(ProtArea36)));
    WriteAt(24, 11, YesNo(boolean(ProtArea37)));
    WriteAt(24, 12, YesNo(boolean(ProtArea39)));
    WriteAt(24, 13, ProtArea40);
    WriteAt(24, 14, YesNo(boolean(ProtArea41)));
    repeat
      PbFiArea2 := 'ECHA'#0#0'LOKTIWZU'#0'S';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('PROTOCOL.HLP', '^hInternal protocols^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      FormatHelpListFiles(18);
      SetuArea9 := 0;
      ProtArea8 := 0;
      ProtArea9 := 0;
      ProtArea10 := 0;
      LastKey := PickItem(1, 16, ProtArea48, ord(UserArea34), 1, 21, 1);
      if LastKey<>27 then begin
        case ProtArea48 of
          1: begin
            ShowProtoCfgProtocol;
          end;
          2: begin
            SetuArea12 := DrawWinPick3(24, 2, ord(UserArea33), SetuArea20, 3, 100, ProtArea42);
          end;
          3: begin
            SetuArea12 := DrawWinPick3(24, 3, ord(UserArea33), SetuArea20, 3, 250, ProtArea43);
          end;
          4: begin
            ToggleYesNo(24, 4, XferArea7);
          end;
          7: begin
            ToggleYesNo(24, 7, ProtArea34);
          end;
          8: begin
            ToggleYesNo(24, 8, ProtArea35);
          end;
          9: begin
            ToggleYesNo(24, 9, ProtArea38);
          end;
          10: begin
            ToggleYesNo(24, 10, ProtArea36);
          end;
          11: begin
            ToggleYesNo(24, 11, ProtArea37);
          end;
          12: begin
            ToggleYesNo(24, 12, ProtArea39);
          end;
          13: begin
            SetuArea12 := GetTermEng3(24, 13, 13, ProtArea40);
          end;
          14: begin
            ToggleYesNo(24, 14, ProtArea41);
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


  procedure RunProtoCfg2;

    procedure ShowProtoCfgProtocol2;

    begin
      { Display the text with its screen attribute. }
      WriteColourAt(22, 14, UserArea33, PadRight(CnstArea60View[ProtArea3].a, 20));
      for CallArea4 := 1 to 20 do begin
        WriteAt(CallArea4 shl 1+20, 15, VideHelpGetVideHelp3(CnstArea60View2[ProtArea3][CallArea4]));
      end;
    end;


  begin
    OpenWindow(CentreCol-20, 6, char(CentreCol+13), char(19), UserArea31, UserArea32, 3, 1, HostArea11,
  ' External protocols ');
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hExternal protocols^n');         { Select help for this screen. }
      for CallArea4 := 1 to 12 do begin
        UserArea95 := ModeArea39;
        if CnstArea15View[CallArea4+10].a then begin
          WriteAt(2, ord(CallArea4Ch), FileArea22);
        end else begin
          WriteAt(2, ord(CallArea4Ch), ' ');
        end;
        UserArea95 := UserArea33;
        WriteAt(4, ord(CallArea4Ch), PadRight(CnstArea17View[CallArea4+10].a, 20));
      end;
      FormatHelpListFiles(21);
      ModeArea := 1;
      ModeArea36 := 32;
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      { Check the keyboard input. }
      LastKey := PickItem(1, 12, ProtArea51, ord(UserArea34), 1, 0, 1);
      if LastKey=32 then begin
        CnstArea15View[ProtArea51+10].a := not CnstArea15View[ProtArea51+10].a;
      end else if LastKey<>27 then begin
        ProtArea3 := ProtArea51+10;
        if ProtArea3 in [11..22] then begin
          OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Change protocol ');
          UserArea95 := UserArea31;
          WriteAt(0, 16, UserArea13+RepeatChar(ord(ProtArea), 78)+UserArea14);
          for CallArea4 := 1 to 15 do begin
            WriteAt(20, ord(CallArea4Ch), UserArea12);
          end;
          WriteAt(20, 0, UserArea8);
          WriteAt(20, 16, 'Á');
          UserArea95 := UserArea32;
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
          UserArea95 := UserArea33;
          WriteAt(22, 1, CnstArea17View[ProtArea3].a);
          WriteAt(22, 2, CnstArea18View[ProtArea3].a);
          WriteAt(22, 3, CnstArea61View[ProtArea3].a);
          WriteAt(22, 4, YesNo(boolean(CnstArea62View[ProtArea3].a)));
          WriteAt(22, 5, YesNo(boolean(CnstArea47View[ProtArea3].a)));
          WriteAt(22, 6, YesNo(boolean(CnstArea46View[ProtArea3].a)));
          WriteAt(22, 7, YesNo(boolean(CnstArea36View[ProtArea3].a)));
          WriteAt(22, 8, CnstArea16View[ProtArea3].a);
          WriteAt(22, 11, CnstArea63View[ProtArea3].a);
          WriteAt(22, 12, CnstArea64View[ProtArea3].a);
          WriteAt(22, 13, YesNo(boolean(CnstArea65View[ProtArea3].a)));
          ShowProtoCfgProtocol2;
          repeat
            PbFiArea2 := 'PIASHCBO'#0#0'UDTGN';
            move(UserArea16, UserArea18, ord(PbFiArea2Ch));           { Copy the data to the destination. }
            SetHelpTopic('PROTOCOL.HLP', '^t Change protocol ^m');
            FormatHelpListFiles(22);
            SetuArea9 := 0;
            SetuArea15 := 0;
            ModeArea18 := 0;
            UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
            SetuArea12 := PickItem(1, 15, ProtArea52, ord(UserArea34), 1, 19, 1);
            if SetuArea12<>27 then begin
              case ProtArea52 of
                1: begin
                  SetuArea12 := GetTermEng3(22, 1, 20, CnstArea17View2[ProtArea3].a);
                end;
                2: begin
                  SetuArea12 := GetTermEng3(22, 2, 40, CnstArea18View2[ProtArea3].a);
                end;
                3: begin
                  UserArea6 := 1;
                  SetuArea12 := GetTermEng3(22, 3, 50, CnstArea61View[ProtArea3].a);
                  UserArea6 := 0;
                  PbFiArea2Ch := chr(0);
                  { Locate the text in the string. }
                  if (pos(':', CnstArea61View[ProtArea3].a)=0) and (pos('\', CnstArea61View[ProtArea3].a)=0) then begin
                    PbFiArea2 := SetuArea92;
                  end;
                  PbFiArea2 := PbFiArea2+CnstArea61View[ProtArea3].a;
                  ImpoArea3Text := PbFiArea2;
                  if TermScrGetTermScr3(PbFiArea2, 50, 1, 1) then begin
                  end;
                  if ImpoArea3Text<>PbFiArea2 then begin
                    CnstArea61View[ProtArea3].a := PbFiArea2;
                  end;
                  WriteAt(22, 3, PadRight(CnstArea61View[ProtArea3].a, 50));
                end;
                4: begin
                  ToggleYesNo(22, 4, CnstArea62View[ProtArea3].a);
                end;
                5: begin
                  ToggleYesNo(22, 5, CnstArea47View[ProtArea3].a);
                end;
                6: begin
                  ToggleYesNo(22, 6, CnstArea46View[ProtArea3].a);
                end;
                7: begin
                  ToggleYesNo(22, 7, CnstArea36View[ProtArea3].a);
                end;
                8: begin
                  ProcessProtoCfgKey(22, 8, CnstArea16View[ProtArea3].a);
                end;
                11: begin
                  SetuArea12 := GetTermEng3(22, 11, 56, CnstArea63View2[ProtArea3].a);
                end;
                12: begin
                  SetuArea12 := GetTermEng3(22, 12, 56, CnstArea64View2[ProtArea3].a);
                end;
                13: begin
                  ToggleYesNo(22, 13, CnstArea65View[ProtArea3].a);
                end;
                14: begin
                  fillchar(PbFiArea2, 256, 0);                        { Initialise the work area. }
                  PbFiArea2 := CnstArea60View[ProtArea3].a;
                  fillchar(CnstArea60View[ProtArea3].a, 21, 0);
                  SetuArea12 := GetTermEng3(22, 14, 20, PbFiArea2);
                  CnstArea60View[ProtArea3].a := PbFiArea2;
                  ShowProtoCfgProtocol2;
                end;
                15: begin
                  WinPArea9 := false;
                  UserArea6 := 1;
                  CallArea4 := 1;
                  while (SetuArea12<>27) and (CallArea4<21) do begin
                    PbFiArea2 := VideHelpGetVideHelp3(CnstArea60View2[ProtArea3][CallArea4]);
                    SetuArea12 := WinPickGetWinPick22(CallArea4 shl 1+20, 15, UserArea33, char(SetuArea20), 2, PbFiArea2,
  FileArea9);
                    CnstArea60View2[ProtArea3][CallArea4] := UppercaseVideHelp(PbFiArea2);
                    inc(CallArea4);
                  end;
                  CallArea4 := 20;
                  while (CallArea4>0) and (CnstArea60View2[ProtArea3][CallArea4]=0) do begin
                    dec(CallArea4);
                  end;
                  CnstArea60View3[ProtArea3].a := CallArea4Ch;
                  UserArea6 := 0;
                  WinPArea9 := true;
                  SetuArea12 := 0;
                  ShowProtoCfgProtocol2;
                end;
              end;
              SetuArea12 := 0;
            end;
          until SetuArea12=27;
          SetuArea12 := 0;
          CloseWindow;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
  end;


begin
  OpenWindow(CentreCol-22, 8, char(CentreCol+22), char(13), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Protocol options ');
  UserArea95 := UserArea31;
  for CallArea4 := 1 to 4 do begin
    WriteAt(17, ord(CallArea4Ch), UserArea12);
  end;
  WriteAt(17, 0, UserArea8);
  WriteAt(17, 5, UserArea9);
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Internal');
  WriteAt(2, 2, 'External');
  WriteAt(2, 3, 'Default');
  WriteAt(2, 4, 'Allow auto');
  ColourRect(2, 1, 2, 4, ord(ModeArea39));
  WriteColourAt(19, 4, UserArea33, YesNo(boolean(ProtArea45)));       { Display the text with its screen attribute. }
  repeat
    PbFiArea2 := 'IEDA';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));
    SetHelpTopic('PROTOCOL.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    SetProtoCfg(ProtArea44);
    WriteColourAt(19, 3, UserArea33, PadProtoCfg(ProtArea44));
    FormatHelpListFiles(17);
    SetuArea9 := 0;
    ModeArea22 := 0;
    { Check the keyboard input. }
    LastKey := PickItem(1, 4, ProtArea47, ord(UserArea34), 1, 16, 1);
    if LastKey<>27 then begin
      case ProtArea47 of
        1: begin
          RunProtoCfg;
        end;
        2: begin
          RunProtoCfg2;
        end;
        3: begin
          SetHelpTopic('PROTOCOL.HLP', '^hDefault^n');                { Select help for this screen. }
          UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
          SetuArea12 := ModemEdGetModemEd4(ProtArea44, ' Select default protocol ', 0);
          XferArea2 := ProtArea44;
        end;
        4: begin
          ToggleYesNo(19, 4, ProtArea45);
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  CloseWindow;
end;

end.
