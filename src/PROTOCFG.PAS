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
  ProtocolCharsView: ZSet absolute ProtocolChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  Slot53: array[0..1] of record v: TStr20; f: array[1..242] of byte end absolute ProtBuf5;
  Slot13: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf5;
  Slot14: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf6;
  Slot54: array[0..1] of record v: TStr40; f: array[1..222] of byte end absolute ProtBuf6;
  Slot55: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf7;
  Slot56: array[0..1] of record v: TStr50; f: array[1..212] of byte end absolute ProtBuf7;
  Slot15: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ConfFlag31;
  Slot57: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag6;
  ProtFlag6Buffer: array[0..1] of TByteArray263 absolute ProtFlag6;
  Slot34: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag7;
  ProtFlag7Buffer: array[0..1] of TByteArray263 absolute ProtFlag7;
  Slot35: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag8;
  ProtFlag8Buffer: array[0..1] of TByteArray263 absolute ProtFlag8;
  Slot25: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag9;
  ProtFlag9Buffer: array[0..1] of TByteArray263 absolute ProtFlag9;
  Slot16: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag10;
  ProtFlag10Buffer: array[0..1] of TByteArray263 absolute ProtFlag10;
  Slot58: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf8;
  Slot59: array[0..1] of record v: TStr60; f: array[1..202] of byte end absolute ProtBuf8;
  Slot60: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf9;
  Slot61: array[0..1] of record v: TStr60; f: array[1..202] of byte end absolute ProtBuf9;
  Slot62: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtFlag11;
  ProtFlag11Buffer: array[0..1] of TByteArray263 absolute ProtFlag11;
  ProtBuf10Buffer: array[0..1] of array[0..262] of byte absolute ProtBuf10;
  Slot63: array[0..1] of record v: byte; f: array[1..262] of byte end absolute ProtBuf10;
  Slot64: array[0..1] of record v: TStr20; f: array[1..242] of byte end absolute ProtBuf10;
  Slot65: array[0..1] of record v: string; f: array[1..7] of byte end absolute ProtBuf10;
  ProtBuf10Buffer2: array[0..1] of TByteArray263 absolute ProtBuf10;
  Slot17: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag30;
  Slot18: array[0..1] of record v: byte; f: array[1..1] of byte end absolute ProtFlag31;
  ProtFlag31Buffer: array[0..1] of TByteArray2 absolute ProtFlag31;
  FileNum19Value: byte absolute FileNum19;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Text: string absolute UIFlag45;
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
      PadProtoCfg := PadRight(Slot13[Val].v, 20);
    end;
  end;
  { Set proto cfg. }
  procedure SetProtoCfg(var Val);
  begin
    if (byte(Val)<=9) and ((Slot17[byte(Val)].v)<>0) then begin
      exit;
    end;
    if (byte(Val)>=10) and ((Slot15[byte(Val)].v)<>0) then begin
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
    SetuNum5 := GetTermEng3(Val, Val2, 1, Temp2);
    UserFlag := 0;
    FidoFlag23 := 0;
    if (Val4<>32) and (Val4<>byte(Temp)) then begin
      for PhonNum3 := 1 to 10 do begin
        if Val4=Slot18[PhonNum3].v then begin
          FidoFlag23 := 1;
        end;
      end;
      for PhonNum3 := 11 to 22 do begin
        if Slot16[PhonNum3].v=Val4 then begin
          FidoFlag23 := 1;
        end;
      end;
    end;
    if FidoFlag23<>0 then begin
      UIFlag45 := 0;
      for PhonNum3 := 1 to 10 do begin
        if not (Slot18[PhonNum3].v in [0, 32]) then begin
          UIFlag45Text := UIFlag45Text+chr(Slot18[PhonNum3].v);
        end;
      end;
      for PhonNum3 := 11 to 22 do begin
        if not (Slot16[PhonNum3].v in [0, 32]) then begin
          UIFlag45Text := UIFlag45Text+chr(Slot16[PhonNum3].v);
        end;
      end;
      TimeTermUtil4('Use space for no key, keys used: '+UIFlag45Text, 50, 1);
    end else begin
      byte(Temp) := Val4;
    end;
    ScanWinPick2;
  end;
  { ASCII send/receive settings and help. }
  procedure ShowProtoCfgReceive;
  begin
    OpenWindow(CentreCol - 12, 2, CentreCol + 38, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' ASCII transfer ');
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Settings for Receive/view and Send/view');
    WriteAt(2, 3, 'Strip high bit');
    WriteAt(2, 4, 'Remote abort char');
    WriteAt(2, 6, 'Ä Send Ä');
    WriteAt(2, 8, 'Local echo');
    WriteAt(2, 9, 'Blank line -=> 1 Space');
    WriteAt(2, 10, 'Line pacing');
    WriteAt(31, 10, '(1/10 seconds)');
    WriteAt(2, 11, 'Character pacing');
    WriteAt(31, 11, '(1/10 seconds)');
    WriteAt(2, 12, 'CR translation');
    WriteAt(2, 13, 'LF translation');
    WriteAt(2, 15, 'Ä Receive Ä');
    WriteAt(2, 17, 'CR translation');
    WriteAt(2, 18, 'LF translation');
    UserFlag51 := SetuFlag34;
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
      ConfFlag5 := 0;
      ConfFlag6 := 0;
      SetuFlag5 := 0;
      ProtFlag3 := 0;
      ConfFlag9 := 0;
      UIFlag19 := 0;
      ProtFlag5 := 0;
      UIFlag20 := 0;
      LastKey := PickItem(1, 18, ProtFlag37, SetuFlag36, 1, 24, 1);
      if LastKey<>27 then begin
        case ProtFlag37 of
          3: begin
            ToggleOnOff(27, 3, ProtFlag12);
          end;
          4: begin
            SetuNum5 := ShowWindows(40, 2, SetuFlag36, SetuFlag31, SetuFlag34, SetuFlag32, ProtFlag13, 0);
            WriteColourAt(27, 4, SetuFlag34, chr(ProtFlag13));
          end;
          8: begin
            ToggleOnOff(27, 8, ProtFlag14);
          end;
          9: begin
            ToggleOnOff(27, 9, ProtFlag15);
          end;
          10: begin
            SetuNum5 := DrawWinPick3(27, 10, SetuFlag34, SetuFlag35, 3, 255, ProtFlag16);
          end;
          11: begin
            SetuNum5 := DrawWinPick3(27, 11, SetuFlag34, SetuFlag35, 3, 255, ProtFlag17);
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
      OpenWindow(CentreCol - 30, 6, CentreCol + 30, 17, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Enable/disable protocols ');
      for FileNum19 := 1 to 10 do begin
        if Slot17[FileNum19].v<>0 then begin
          WriteColourAt(2, FileNum19Value, FileFlag16, chr(FileFlag17));
        end;
        WriteColourAt(4, FileNum19Value, SetuFlag34, chr(Slot18[FileNum19].v));
        WriteColourAt(7, FileNum19Value, SetuFlag33, GetDialogsProtocol(FileNum19Value));
      end;
      UserFlag51 := SetuFlag31;
      ProcessWindows(26, 1, 26, 10, 179);
      PutCellChar(26, 0, UserFlag3);
      PutCellChar(26, 11, UserFlag4);
      FormatHelpListFiles(19);
      repeat
        SetHelpTopic('PROTOCOL.HLP', '^hEnable protocols^n');
        HelpBufPtr := @ShowContextHelp;
        ConfFlag3 := 1;
        ConfNum := 32;
        LastKey := PickItem(1, 10, ProtFlag36, SetuFlag36, 4, 4, 1);
        if LastKey<>27 then begin
          if LastKey=32 then begin
            Slot17[ProtFlag36].v := byte(Slot17[ProtFlag36].v=0);
            if Slot17[ProtFlag36].v<>0 then begin
              WriteColourAt(2, ProtFlag36, FileFlag16, chr(FileFlag17));
            end else begin
              WriteColourAt(2, ProtFlag36, FileFlag16, ' ');
            end;
          end else begin
            ProcessProtoCfgKey(4, ProtFlag36, ProtFlag31Buffer[ProtFlag36]);
            WriteColourAt(4, ProtFlag36, SetuFlag34, chr(Slot18[ProtFlag36].v));
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      CloseWindow;
      FormatHelpListFiles(18);
    end;
  begin
    OpenWindow(CentreCol - 23, 4, CentreCol + 22, 21, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Internal protocols ');
    UserFlag51 := SetuFlag31;
    ProcessWindows(22, 1, 22, 16, 179);
    PutCellChar(22, 0, UserFlag3);
    PutCellChar(22, 17, UserFlag4);
    UserFlag51 := SetuFlag33;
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
    UserFlag51 := SetuFlag34;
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
      SetuFlag5 := 0;
      ProtFlag3 := 0;
      ProtFlag5 := 0;
      LastKey := PickItem(1, 16, ProtFlag35, SetuFlag36, 1, 21, 1);
      if LastKey<>27 then begin
        case ProtFlag35 of
          1: begin
            ShowProtoCfgProtocol;
          end;
          2: begin
            SetuNum5 := DrawWinPick3(24, 2, SetuFlag34, SetuFlag35, 3, 100, ProtFlag29);
          end;
          3: begin
            SetuNum5 := DrawWinPick3(24, 3, SetuFlag34, SetuFlag35, 3, 250, ProtFlag30);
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
            SetuNum5 := GetTermEng3(24, 13, 13, ProtArea);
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
      WriteColourAt(22, 14, SetuFlag34, PadRight(Slot65[ProtFlag40].v, 20));
      for FileNum19 := 1 to 20 do begin
        WriteAt((FileNum19 shl 1) + 20, 15, HexOctet(ProtBuf10Buffer[ProtFlag40][FileNum19]));
      end;
    end;
  begin
    OpenWindow(CentreCol - 20, 6, CentreCol + 13, 19, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' External protocols ');
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hExternal protocols^n');
      for FileNum19 := 1 to 12 do begin
        UserFlag51 := FileFlag16;
        if (Slot15[FileNum19 + 10].v)<>0 then begin
          WriteAt(2, FileNum19Value, chr(FileFlag17));
        end else begin
          WriteAt(2, FileNum19Value, ' ');
        end;
        UserFlag51 := SetuFlag34;
        WriteAt(4, FileNum19Value, PadRight(Slot13[FileNum19 + 10].v, 20));
      end;
      FormatHelpListFiles(21);
      ConfFlag3 := 1;
      ConfNum := 32;
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 12, ProtFlag38, SetuFlag36, 1, 0, 1);
      if LastKey=32 then begin
        Slot15[ProtFlag38 + 10].v := byte((Slot15[ProtFlag38 + 10].v)=0);
      end else begin
        if LastKey<>27 then begin
          ProtFlag40 := ProtFlag38 + 10;
          if ProtFlag40 in [11..22] then begin
            OpenWindow(CentreCol - 39, 1, CentreCol + 40, 24, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
  ' Change protocol ');
            UserFlag51 := SetuFlag31;
            WriteAt(0, 16, 'Ã'+RepeatChar(196, 78)+'´');
            for FileNum19 := 1 to 15 do begin
              WriteAt(20, FileNum19Value, '³');
            end;
            WriteAt(20, 0, chr(UserFlag3));
            WriteAt(20, 16, 'Á');
            UserFlag51 := SetuFlag33;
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
            WriteAt(22, 9, '!P=COM1-8  !C=COM0-7  !0=DownloadPath  !E=No COMMAND.COM');
            WriteAt(22, 10, '!M=Swap mem.  !W=Wait after  !B=Baud  !I=Irq  !A=Address');
            WriteAt(2, 14, 'Signature');
            WriteAt(2, 15, 'Signature hex');
            WriteAt(2, 17, 'If [Path] not is used, protocol path will be used instead.');
            WriteAt(2, 18, 'A signature is the charaters that the sending protocol is starting to send.');
            WriteAt(2, 19, 'Zmodem looks almost like this rz**'#24'B0000000000, you can monitor a new');
            WriteAt(2, 20, 'protocol with the ASCII download (PgDn,A), and then convert the bytes to');
            WriteAt(2, 21, 'hex. Just a small part of the signature 5-10 chars at the most it depends');
            WriteAt(2, 22, 'on how redundant the characters are. All 00 at the end is ignored.');
            UserFlag51 := SetuFlag34;
            WriteAt(22, 1, Slot13[ProtFlag40].v);
            WriteAt(22, 2, Slot14[ProtFlag40].v);
            WriteAt(22, 3, Slot55[ProtFlag40].v);
            WriteAt(22, 4, YesNo(Slot57[ProtFlag40].v));
            WriteAt(22, 5, YesNo(Slot34[ProtFlag40].v));
            WriteAt(22, 6, YesNo(Slot35[ProtFlag40].v));
            WriteAt(22, 7, YesNo(Slot25[ProtFlag40].v));
            WriteAt(22, 8, chr(Slot16[ProtFlag40].v));
            WriteAt(22, 11, Slot58[ProtFlag40].v);
            WriteAt(22, 12, Slot60[ProtFlag40].v);
            WriteAt(22, 13, YesNo(Slot62[ProtFlag40].v));
            ShowProtoCfgProtocol2;
            repeat
              SetHelpTopic('PROTOCOL.HLP', '^t Change protocol ^m');    { Select help for this screen. }
              FormatHelpListFiles(22);
              ConfFlag2 := 0;
              ProtFlag4 := 0;
              ConfFlag10 := 0;
              HelpBufPtr := @ShowContextHelp;
              SetuNum5 := PickItem(1, 15, ProtFlag39, SetuFlag36, 1, 19, 1);
              if SetuNum5<>27 then begin
                case ProtFlag39 of
                  1: begin
                    SetuNum5 := GetTermEng3(22, 1, 20, Slot53[ProtFlag40].v);
                  end;
                  2: begin
                    SetuNum5 := GetTermEng3(22, 2, 40, Slot54[ProtFlag40].v);
                  end;
                  3: begin
                    UserFlag := 1;
                    SetuNum5 := GetTermEng3(22, 3, 50, Slot56[ProtFlag40].v);
                    UserFlag := 0;
                    ImpoFlag7 := 0;
                    if (pos(':', Slot55[ProtFlag40].v)=0) and (pos('\', Slot55[ProtFlag40].v)=0) then begin
                      ImpoFlag7Text := ExtPArea;
                    end;
                    ImpoFlag7Text := ImpoFlag7Text+Slot55[ProtFlag40].v;
                    UIFlag45Text := ImpoFlag7Text;
                    if RunTermUI5(ImpoFlag7Text, 50, 1, 1)<>0 then begin
                    end;
                    if UIFlag45Text<>ImpoFlag7Text then begin
                      Slot56[ProtFlag40].v := ImpoFlag7Text;
                    end;
                    WriteAt(22, 3, PadRight(Slot55[ProtFlag40].v, 50));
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
                    SetuNum5 := GetTermEng3(22, 11, 56, Slot59[ProtFlag40].v);
                  end;
                  12: begin
                    SetuNum5 := GetTermEng3(22, 12, 56, Slot61[ProtFlag40].v);
                  end;
                  13: begin
                    ToggleYesNo(22, 13, ProtFlag11Buffer[ProtFlag40]);
                  end;
                  14: begin
                    fillchar(ImpoFlag7Text, 256, 0);
                    ImpoFlag7Text := Slot65[ProtFlag40].v;
                    fillchar(ProtBuf10Buffer2[ProtFlag40], 21, 0);
                    SetuNum5 := GetTermEng3(22, 14, 20, ImpoFlag7Text);
                    Slot64[ProtFlag40].v := ImpoFlag7Text;
                    ShowProtoCfgProtocol2;
                  end;
                  15: begin
                    WinPFlag9 := 0;
                    UserFlag := 1;
                    FileNum19 := 1;
                    while (SetuNum5<>27) and (FileNum19<21) do begin
                      ImpoFlag7Text := HexOctet(ProtBuf10Buffer[ProtFlag40][FileNum19]);
                      SetuNum5 := RunWinPick4((FileNum19 shl 1) + 20, 15, SetuFlag34, SetuFlag35, 2, ImpoFlag7Text,
  ProtocolCharsView);
                      ProtBuf10Buffer[ProtFlag40][FileNum19] := word(HexToLong(ImpoFlag7Text));
                      inc(FileNum19);
                    end;
                    FileNum19 := 20;
                    while (FileNum19>0) and (ProtBuf10Buffer[ProtFlag40][FileNum19]=0) do begin
                      dec(FileNum19);
                    end;
                    Slot63[ProtFlag40].v := FileNum19Value;
                    UserFlag := 0;
                    WinPFlag9 := 1;
                    SetuNum5 := 0;
                    ShowProtoCfgProtocol2;
                  end;
                end;
                SetuNum5 := 0;
              end;
            until SetuNum5=27;
            SetuNum5 := 0;
            CloseWindow;
          end;
          LastKey := 0;
        end;
      end;
    until LastKey=27;
    CloseWindow;
  end;
begin
  OpenWindow(CentreCol - 22, 8, CentreCol + 22, 13, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Protocol options ');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to 4 do begin
    WriteAt(17, FileNum19Value, '³');
  end;
  WriteAt(17, 0, chr(UserFlag3));
  WriteAt(17, 5, chr(UserFlag4));
  UserFlag51 := SetuFlag33;
  WriteAt(2, 1, 'Internal');
  WriteAt(2, 2, 'External');
  WriteAt(2, 3, 'Default');
  WriteAt(2, 4, 'Allow auto');
  WriteColourAt(19, 4, SetuFlag34, YesNo(ProtFlag33));
  repeat
    SetHelpTopic('PROTOCOL.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    SetProtoCfg(ProtFlag32);
    WriteColourAt(19, 3, SetuFlag34, PadProtoCfg(ProtFlag32));
    FormatHelpListFiles(17);
    ConfFlag2 := 0;
    ConfFlag13 := 0;
    LastKey := PickItem(1, 4, ProtFlag34, SetuFlag36, 1, 16, 1);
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
          SetuNum5 := RunConfig5(ProtFlag32, ' Select default protocol ', 0);
          ExtPFlag := ProtFlag32;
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
