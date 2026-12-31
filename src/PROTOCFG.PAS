{ Protocol setup. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ProtoCfg;
interface
uses TTypes;
procedure RunProtoCfg3;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, TermUI, TermUtil, HelpList, TermEng, WinPick, Windows,
  StrUtil, HexTools;
var
  NewlineModesBuffer: array[0..1] of TStr5 absolute NewlineModes;
  ProtBuf3View: ZSet absolute ProtBuf3;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  Slot52: array[0..1] of record v: TStr20; f: array[1..242] of byte end absolute ProtBuf4;
  Slot14: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf4;
  Slot15: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf5;
  Slot53: array[0..1] of record v: TStr40; f: array[1..222] of byte end absolute ProtBuf5;
  Slot54: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf6;
  Slot55: array[0..1] of record v: TStr50; f: array[1..212] of byte end absolute ProtBuf6;
  Slot16: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ConfFlag34;
  Slot56: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag6;
  ProtFlag6Buffer: array[0..1] of TByteArray263 absolute ProtFlag6;
  Slot33: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag7;
  ProtFlag7Buffer: array[0..1] of TByteArray263 absolute ProtFlag7;
  Slot34: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag8;
  ProtFlag8Buffer: array[0..1] of TByteArray263 absolute ProtFlag8;
  Slot26: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag9;
  ProtFlag9Buffer: array[0..1] of TByteArray263 absolute ProtFlag9;
  Slot17: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag10;
  ProtFlag10Buffer: array[0..1] of TByteArray263 absolute ProtFlag10;
  Slot57: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf7;
  Slot58: array[0..1] of record v: TStr60; f: array[1..202] of byte end absolute ProtBuf7;
  Slot59: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf8;
  Slot60: array[0..1] of record v: TStr60; f: array[1..202] of byte end absolute ProtBuf8;
  Slot61: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag11;
  ProtFlag11Buffer: array[0..1] of TByteArray263 absolute ProtFlag11;
  ProtBuf9Buffer: array[0..1] of array[0..262] of byte absolute ProtBuf9;
  Slot62: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtBuf9;
  Slot63: array[0..1] of record v: TStr20; f: array[1..242] of byte end absolute ProtBuf9;
  Slot64: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf9;
  ProtBuf9Buffer2: array[0..1] of TByteArray263 absolute ProtBuf9;
  Slot18: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag30;
  Slot19: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag31;
  ProtFlag31Buffer: array[0..1] of TByteArray2 absolute ProtFlag31;
  CallNumValue: byte absolute CallNum;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
{ Run proto cfg. }
procedure RunProtoCfg3;
  { Extract the required part of the string. }
  function PadProtoCfg(Val: byte): string;
  begin
    if Val<1 then begin
      Val := 1;
    end;
    if Val<=9 then begin
      PadProtoCfg := copy(GetDialogsProtocol(Val), 1, 20);
    end else begin
      PadProtoCfg := PadRight(Slot14[Val].v, 20);
    end;
  end;
  { Set proto cfg. }
  procedure SetProtoCfg(var Val);
  begin
    if (byte(Val)<=9) and ((Slot18[byte(Val)].v)<>0) then begin
      exit;
    end;
    if (byte(Val)>=10) and ((Slot16[byte(Val)].v)<>0) then begin
      exit;
    end;
    byte(Val) := 1;
  end;
  { Process proto cfg key. }
  procedure ProcessProtoCfgKey(Val: byte; Val2: byte; var Temp);
  var
    Val3: byte;
    Val4: byte absolute Val3;
    Val5: byte;
    Temp2: TStr1 absolute Val5;
  begin
    Temp2 := chr(byte(Temp));
    UserFlag := 1;
    SetuNum4 := GetTermEng3(Val, Val2, 1, Temp2);
    UserFlag := 0;
    FidoFlag25 := 0;
    if (Val4<>32) and (Val4<>byte(Temp)) then begin
      for PhonNum3 := 1 to 10 do begin
        if Val4=Slot19[PhonNum3].v then begin
          FidoFlag25 := 1;
        end;
      end;
      for PhonNum3 := 11 to 22 do begin
        if Slot17[PhonNum3].v=Val4 then begin
          FidoFlag25 := 1;
        end;
      end;
    end;
    if FidoFlag25<>0 then begin
      UIFlag41 := 0;
      for PhonNum3 := 1 to 10 do begin
        if not (Slot19[PhonNum3].v in [0, 32]) then begin
          UIFlag41Text := UIFlag41Text+chr(Slot19[PhonNum3].v);
        end;
      end;
      for PhonNum3 := 11 to 22 do begin
        if not (Slot17[PhonNum3].v in [0, 32]) then begin
          UIFlag41Text := UIFlag41Text+chr(Slot17[PhonNum3].v);
        end;
      end;
      TimeTermUtil4('Use space for no key, keys used: '+UIFlag41Text, 50, 1);
    end else begin
      byte(Temp) := Val4;
    end;
    ScanWinPick2;
  end;
  { ASCII send/receive settings and help. }
  procedure ShowProtoCfgReceive;
  begin
    OpenWindow(CentreCol - 12, 2, CentreCol + 38, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' ASCII transfer ');
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Settings for Receive/view and Send/view');
    WriteAt(2, 3, 'Strip high bit');
    WriteAt(2, 4, 'Remote abort char');
    WriteAt(2, 6, '- Send -');
    WriteAt(2, 8, 'Local echo');
    WriteAt(2, 9, 'Blank line -=> 1 Space');
    WriteAt(2, 10, 'Line pacing');
    WriteAt(31, 10, '(1/10 seconds)');
    WriteAt(2, 11, 'Character pacing');
    WriteAt(31, 11, '(1/10 seconds)');
    WriteAt(2, 12, 'CR translation');
    WriteAt(2, 13, 'LF translation');
    WriteAt(2, 15, '- Receive -');
    WriteAt(2, 17, 'CR translation');
    WriteAt(2, 18, 'LF translation');
    UserFlag50 := SetuFlag10;
    WriteAt(27, 3, OnOff(ProtFlag12));
    WriteAt(27, 4, chr(ProtFlag13));
    WriteAt(27, 8, OnOff(ProtFlag14));
    WriteAt(27, 9, OnOff(ProtFlag15));
    WriteAt(27, 10, LongStr(ProtFlag16));
    WriteAt(27, 11, LongStr(ProtFlag17));
    WriteAt(27, 12, NewlineModesBuffer[ProtFlag18]);
    WriteAt(27, 13, NewlineModesBuffer[ProtFlag19]);
    WriteAt(27, 17, NewlineModesBuffer[ProtFlag20]);
    WriteAt(27, 18, NewlineModesBuffer[ProtFlag21]);
    FormatHelpListFiles(20);
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hASCII send/receive^n');           { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      ConfFlag2 := 0;
      ConfFlag6 := 0;
      ConfFlag7 := 0;
      SetuFlag4 := 0;
      ProtFlag3 := 0;
      ConfFlag10 := 0;
      UIFlag18 := 0;
      ProtFlag5 := 0;
      UIFlag19 := 0;
      LastKey := PickItem(1, 18, ProtFlag37, ConfFlag31, 1, 24, 1);
      if LastKey<>27 then begin
        case ProtFlag37 of
          3: begin
            ToggleOnOff(27, 3, ProtFlag12);
          end;
          4: begin
            SetuNum4 := ShowWindows(40, 2, ConfFlag31, ConfFlag30, SetuFlag10, HostFlag27, ProtFlag13, 0);
            WriteColourAt(27, 4, SetuFlag10, chr(ProtFlag13));
          end;
          8: begin
            ToggleOnOff(27, 8, ProtFlag14);
          end;
          9: begin
            ToggleOnOff(27, 9, ProtFlag15);
          end;
          10: begin
            SetuNum4 := DrawWinPick3(27, 10, SetuFlag10, SetuFlag11, 3, 255, ProtFlag16);
          end;
          11: begin
            SetuNum4 := DrawWinPick3(27, 11, SetuFlag10, SetuFlag11, 3, 255, ProtFlag17);
          end;
          12: begin
            inc(ProtFlag18);
            if ProtFlag18>2 then begin
              ProtFlag18 := 0;
            end;
            WriteAt(27, 12, PadRight(NewlineModesBuffer[ProtFlag18], 15));
          end;
          13: begin
            inc(ProtFlag19);
            if ProtFlag19>2 then begin
              ProtFlag19 := 0;
            end;
            WriteAt(27, 13, PadRight(NewlineModesBuffer[ProtFlag19], 15));
          end;
          17: begin
            inc(ProtFlag20);
            if ProtFlag20>2 then begin
              ProtFlag20 := 0;
            end;
            WriteAt(27, 17, PadRight(NewlineModesBuffer[ProtFlag20], 15));
          end;
          18: begin
            inc(ProtFlag21);
            if ProtFlag21>2 then begin
              ProtFlag21 := 0;
            end;
            WriteAt(27, 18, PadRight(NewlineModesBuffer[ProtFlag21], 15));
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
    FormatHelpListFiles(18);
  end;
  { Run proto cfg. }
  procedure RunProtoCfg;
    { Enable protocols settings and help. }
    procedure ShowProtoCfgProtocol;
    begin
      OpenWindow(CentreCol - 30, 6, CentreCol + 30, 17, ConfFlag30, UserFlag9, 3, 1, HostFlag27,
  ' Enable/disable protocols ');
      for CallNum := 1 to 10 do begin
        if Slot18[CallNum].v<>0 then begin
          WriteColourAt(2, CallNumValue, FileFlag14, chr(FileFlag15));
        end;
        WriteColourAt(4, CallNumValue, SetuFlag10, chr(Slot19[CallNum].v));
        WriteColourAt(7, CallNumValue, UserFlag9, GetDialogsProtocol(CallNumValue));
      end;
      UserFlag50 := ConfFlag30;
      ProcessWindows(26, 1, 26, 10, DialFlag4);
      PutCellChar(26, 0, UserFlag3);
      PutCellChar(26, 11, UserFlag4);
      FormatHelpListFiles(19);
      repeat
        SetHelpTopic('PROTOCOL.HLP', '^hEnable protocols^n');
        HelpBufPtr := @ShowContextHelp;
        ConfFlag3 := 1;
        ConfNum := 32;
        LastKey := PickItem(1, 10, ProtFlag36, ConfFlag31, 4, 4, 1);
        if LastKey<>27 then begin
          if LastKey=32 then begin
            Slot18[ProtFlag36].v := byte(Slot18[ProtFlag36].v=0);
            if Slot18[ProtFlag36].v<>0 then begin
              WriteColourAt(2, ProtFlag36, FileFlag14, chr(FileFlag15));
            end else begin
              WriteColourAt(2, ProtFlag36, FileFlag14, ' ');
            end;
          end else begin
            ProcessProtoCfgKey(4, ProtFlag36, ProtFlag31Buffer[ProtFlag36]);
            WriteColourAt(4, ProtFlag36, SetuFlag10, chr(Slot19[ProtFlag36].v));
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      CloseWindow;
      FormatHelpListFiles(18);
    end;
  begin
    OpenWindow(CentreCol - 23, 4, CentreCol + 22, 21, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Internal protocols ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(22, 1, 22, 16, DialFlag4);
    PutCellChar(22, 0, UserFlag3);
    PutCellChar(22, 17, UserFlag4);
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Enable protocols');
    WriteAt(2, 2, 'CPS adjust');
    WriteAt(27, 2, '%');
    WriteAt(2, 3, 'Hangup after time');
    WriteAt(2, 4, 'Hangup default');
    WriteAt(2, 7, 'Allow CRC-32');
    WriteAt(2, 8, 'Allow recovery');
    WriteAt(2, 9, 'Check file date');
    WriteAt(2, 10, 'Touch file');
    WriteAt(2, 11, 'Increase filename');
    WriteAt(2, 12, 'Always overwrite');
    WriteAt(2, 13, 'Zmodem signature');
    WriteAt(2, 14, 'Auto upload');
    WriteAt(2, 16, 'ASCII send/receive');
    UserFlag50 := SetuFlag10;
    WriteAt(2, 6, 'Zmodem/ZedZap:');
    WriteAt(24, 2, LongStr(ProtFlag29));
    WriteAt(24, 3, LongStr(ProtFlag30));
    WriteAt(24, 4, YesNo(ProtFlag31));
    WriteAt(24, 7, YesNo(ProtFlag22));
    WriteAt(24, 8, YesNo(ProtFlag23));
    WriteAt(24, 9, YesNo(ProtFlag26));
    WriteAt(24, 10, YesNo(ProtFlag24));
    WriteAt(24, 11, YesNo(ProtFlag25));
    WriteAt(24, 12, YesNo(ProtFlag27));
    WriteAt(24, 13, ProtArea);
    WriteAt(24, 14, YesNo(ProtFlag28));
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hInternal protocols^n');           { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      FormatHelpListFiles(18);
      ConfFlag2 := 0;
      SetuFlag4 := 0;
      ProtFlag3 := 0;
      ProtFlag5 := 0;
      LastKey := PickItem(1, 16, ProtFlag35, ConfFlag31, 1, 21, 1);
      if LastKey<>27 then begin
        case ProtFlag35 of
          1: begin
            ShowProtoCfgProtocol;
          end;
          2: begin
            SetuNum4 := DrawWinPick3(24, 2, SetuFlag10, SetuFlag11, 3, 100, ProtFlag29);
          end;
          3: begin
            SetuNum4 := DrawWinPick3(24, 3, SetuFlag10, SetuFlag11, 3, 250, ProtFlag30);
          end;
          4: begin
            ToggleYesNo(24, 4, ProtFlag31);
          end;
          7: begin
            ToggleYesNo(24, 7, ProtFlag22);
          end;
          8: begin
            ToggleYesNo(24, 8, ProtFlag23);
          end;
          9: begin
            ToggleYesNo(24, 9, ProtFlag26);
          end;
          10: begin
            ToggleYesNo(24, 10, ProtFlag24);
          end;
          11: begin
            ToggleYesNo(24, 11, ProtFlag25);
          end;
          12: begin
            ToggleYesNo(24, 12, ProtFlag27);
          end;
          13: begin
            SetuNum4 := GetTermEng3(24, 13, 13, ProtArea);
          end;
          14: begin
            ToggleYesNo(24, 14, ProtFlag28);
          end;
          16: begin
            ShowProtoCfgReceive;
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { Run proto cfg. }
  procedure RunProtoCfg2;
    { External protocols settings and help. }
    procedure ShowProtoCfgProtocol2;
    begin
      WriteColourAt(22, 14, SetuFlag10, PadRight(Slot64[ProtFlag40].v, 20));
      for CallNum := 1 to 20 do begin
        WriteAt((CallNum shl 1) + 20, 15, HexOctet(ProtBuf9Buffer[ProtFlag40][CallNum]));
      end;
    end;
  begin
    OpenWindow(CentreCol - 20, 6, CentreCol + 13, 19, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' External protocols ');
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hExternal protocols^n');
      for CallNum := 1 to 12 do begin
        UserFlag50 := FileFlag14;
        if (Slot16[CallNum + 10].v)<>0 then begin
          WriteAt(2, CallNumValue, chr(FileFlag15));
        end else begin
          WriteAt(2, CallNumValue, ' ');
        end;
        UserFlag50 := SetuFlag10;
        WriteAt(4, CallNumValue, PadRight(Slot14[CallNum + 10].v, 20));
      end;
      FormatHelpListFiles(21);
      ConfFlag3 := 1;
      ConfNum := 32;
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 12, ProtFlag38, ConfFlag31, 1, 0, 1);
      if LastKey=32 then begin
        Slot16[ProtFlag38 + 10].v := byte((Slot16[ProtFlag38 + 10].v)=0);
      end else begin
        if LastKey<>27 then begin
          ProtFlag40 := ProtFlag38 + 10;
          if ProtFlag40 in [11..22] then begin
            OpenWindow(CentreCol - 39, 1, CentreCol + 40, 24, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
  ' Change protocol ');
            UserFlag50 := ConfFlag30;
            WriteAt(0, 16, chr(SmarFlag3)+RepeatChar(TranFlag, 78)+chr(SmarFlag4));
            for CallNum := 1 to 15 do begin
              WriteAt(20, CallNumValue, chr(DialFlag4));
            end;
            WriteAt(20, 0, chr(UserFlag3));
            WriteAt(20, 16, 'Á');
            UserFlag50 := UserFlag9;
            WriteAt(2, 1, 'Protocol name');
            WriteAt(2, 2, 'Information');
            WriteAt(2, 3, '[Path]+Filename');
            WriteAt(2, 4, 'Ask at downloads');
            WriteAt(2, 5, 'Change to UL dir');
            WriteAt(2, 6, 'Change to DL dir');
            WriteAt(2, 7, 'Batch');
            WriteAt(2, 8, 'Hotkey');
            WriteAt(2, 11, 'Upload parameters');
            WriteAt(2, 12, 'Download param.');
            WriteAt(2, 13, 'Auto-download');
            WriteAt(22, 9, '!P=COM1-8   !C=COM0-7   !0=DownPath   !E=No COMMAND.COM');
            WriteAt(22, 10, '!M=Swap !W=Wait  !B=Baud !L=LinkRate  !I=Irq !A=Address');
            WriteAt(2, 14, 'Signature');
            WriteAt(2, 15, 'Signature hex');
            WriteAt(2, 17, 'If [Path] not is used, protocol path will be used instead.');
            WriteAt(2, 18, 'A signature is the charaters that the sending protocol is starting to send.');
            WriteAt(2, 19, 'Zmodem looks almost like this rz**'#24'B0000000000, you can monitor a new');
            WriteAt(2, 20, 'protocol with the ASCII download (PgDn,A), and then convert the bytes to');
            WriteAt(2, 21, 'hex. Just a small part of the signature 5-10 chars at the most it depends');
            WriteAt(2, 22, 'on how redundant the characters are. All 00 at the end is ignored.');
            UserFlag50 := SetuFlag10;
            WriteAt(22, 1, Slot14[ProtFlag40].v);
            WriteAt(22, 2, Slot15[ProtFlag40].v);
            WriteAt(22, 3, Slot54[ProtFlag40].v);
            WriteAt(22, 4, YesNo(Slot56[ProtFlag40].v));
            WriteAt(22, 5, YesNo(Slot33[ProtFlag40].v));
            WriteAt(22, 6, YesNo(Slot34[ProtFlag40].v));
            WriteAt(22, 7, YesNo(Slot26[ProtFlag40].v));
            WriteAt(22, 8, chr(Slot17[ProtFlag40].v));
            WriteAt(22, 11, Slot57[ProtFlag40].v);
            WriteAt(22, 12, Slot59[ProtFlag40].v);
            WriteAt(22, 13, YesNo(Slot61[ProtFlag40].v));
            ShowProtoCfgProtocol2;
            repeat
              SetHelpTopic('PROTOCOL.HLP', '^t Change protocol ^m');    { Select help for this screen. }
              FormatHelpListFiles(22);
              ConfFlag2 := 0;
              ProtFlag4 := 0;
              ConfFlag11 := 0;
              HelpBufPtr := @ShowContextHelp;
              SetuNum4 := PickItem(1, 15, ProtFlag39, ConfFlag31, 1, 19, 1);
              if SetuNum4<>27 then begin
                case ProtFlag39 of
                  1: begin
                    SetuNum4 := GetTermEng3(22, 1, 20, Slot52[ProtFlag40].v);
                  end;
                  2: begin
                    SetuNum4 := GetTermEng3(22, 2, 40, Slot53[ProtFlag40].v);
                  end;
                  3: begin
                    UserFlag := 1;
                    SetuNum4 := GetTermEng3(22, 3, 50, Slot55[ProtFlag40].v);
                    UserFlag := 0;
                    ImpoFlag8 := 0;
                    if (pos(':', Slot54[ProtFlag40].v)=0) and (pos('\', Slot54[ProtFlag40].v)=0) then begin
                      ImpoFlag8Text := ExtPArea;
                    end;
                    ImpoFlag8Text := ImpoFlag8Text+Slot54[ProtFlag40].v;
                    UIFlag41Text := ImpoFlag8Text;
                    if RunTermUI5(ImpoFlag8Text, 50, 1, 1)<>0 then begin
                    end;
                    if UIFlag41Text<>ImpoFlag8Text then begin
                      Slot55[ProtFlag40].v := ImpoFlag8Text;
                    end;
                    WriteAt(22, 3, PadRight(Slot54[ProtFlag40].v, 50));
                  end;
                  4: begin
                    ToggleYesNo(22, 4, ProtFlag6Buffer[ProtFlag40]);
                  end;
                  5: begin
                    ToggleYesNo(22, 5, ProtFlag7Buffer[ProtFlag40]);
                  end;
                  6: begin
                    ToggleYesNo(22, 6, ProtFlag8Buffer[ProtFlag40]);
                  end;
                  7: begin
                    ToggleYesNo(22, 7, ProtFlag9Buffer[ProtFlag40]);
                  end;
                  8: begin
                    ProcessProtoCfgKey(22, 8, ProtFlag10Buffer[ProtFlag40]);
                  end;
                  11: begin
                    SetuNum4 := GetTermEng3(22, 11, 56, Slot58[ProtFlag40].v);
                  end;
                  12: begin
                    SetuNum4 := GetTermEng3(22, 12, 56, Slot60[ProtFlag40].v);
                  end;
                  13: begin
                    ToggleYesNo(22, 13, ProtFlag11Buffer[ProtFlag40]);
                  end;
                  14: begin
                    fillchar(ImpoFlag8Text, 256, 0);
                    ImpoFlag8Text := Slot64[ProtFlag40].v;
                    fillchar(ProtBuf9Buffer2[ProtFlag40], 21, 0);
                    SetuNum4 := GetTermEng3(22, 14, 20, ImpoFlag8Text);
                    Slot63[ProtFlag40].v := ImpoFlag8Text;
                    ShowProtoCfgProtocol2;
                  end;
                  15: begin
                    WinPFlag10 := 0;
                    UserFlag := 1;
                    CallNum := 1;
                    while (SetuNum4<>27) and (CallNum<21) do begin
                      ImpoFlag8Text := HexOctet(ProtBuf9Buffer[ProtFlag40][CallNum]);
                      SetuNum4 := RunWinPick4((CallNum shl 1) + 20, 15, SetuFlag10, SetuFlag11, 2, ImpoFlag8Text,
  ProtBuf3View);
                      ProtBuf9Buffer[ProtFlag40][CallNum] := word(HexToLong(ImpoFlag8Text));
                      inc(CallNum);
                    end;
                    CallNum := 20;
                    while (CallNum>0) and (ProtBuf9Buffer[ProtFlag40][CallNum]=0) do begin
                      dec(CallNum);
                    end;
                    Slot62[ProtFlag40].v := CallNumValue;
                    UserFlag := 0;
                    WinPFlag10 := 1;
                    SetuNum4 := 0;
                    ShowProtoCfgProtocol2;
                  end;
                end;
                SetuNum4 := 0;
              end;
            until SetuNum4=27;
            SetuNum4 := 0;
            CloseWindow;
          end;
          LastKey := 0;
        end;
      end;
    until LastKey=27;
    CloseWindow;
  end;
begin
  OpenWindow(CentreCol - 22, 8, CentreCol + 22, 13, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Protocol options ');
  UserFlag50 := ConfFlag30;
  for CallNum := 1 to 4 do begin
    WriteAt(17, CallNumValue, chr(DialFlag4));
  end;
  WriteAt(17, 0, chr(UserFlag3));
  WriteAt(17, 5, chr(UserFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Internal');
  WriteAt(2, 2, 'External');
  WriteAt(2, 3, 'Default');
  WriteAt(2, 4, 'Allow auto');
  WriteColourAt(19, 4, SetuFlag10, YesNo(ProtFlag33));
  repeat
    SetHelpTopic('PROTOCOL.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    SetProtoCfg(ProtFlag32);
    WriteColourAt(19, 3, SetuFlag10, PadProtoCfg(ProtFlag32));
    FormatHelpListFiles(17);
    ConfFlag2 := 0;
    ConfFlag14 := 0;
    LastKey := PickItem(1, 4, ProtFlag34, ConfFlag31, 1, 16, 1);
    if LastKey<>27 then begin
      case ProtFlag34 of
        1: begin
          RunProtoCfg;
        end;
        2: begin
          RunProtoCfg2;
        end;
        3: begin
          SetHelpTopic('PROTOCOL.HLP', '^hDefault^n');
          HelpBufPtr := @ShowContextHelp;
          SetuNum4 := RunConfig5(ProtFlag32, ' Select default protocol ', 0);
          ExtPFlag2 := ProtFlag32;
        end;
        4: begin
          ToggleYesNo(19, 4, ProtFlag33);
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  CloseWindow;
end;
end.
