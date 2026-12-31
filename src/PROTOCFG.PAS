{ Protocol setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit ProtoCfg;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunProtoCfg3;
implementation
uses ModemCfg, Config, TermHelp, Dialogs, TermUI, TermUtil, HelpList, WinPick, Windows, StrUtil, HexTools;
type
  TBlock263=record case byte of 0: (f: array[0..262] of byte); 1: (x: array[1..263] of byte) end;
  TBlock2632=record case byte of 0: (f: byte); 1: (x: array[1..263] of byte) end;
  TBlock2633=record case byte of 0: (f: char); 1: (x: array[1..263] of byte) end;
  TBlock2634=record case byte of 0: (f: boolean); 1: (x: array[1..263] of byte) end;
  TBlock2635=record case byte of 0: (f: string); 1: (x: array[1..263] of byte) end;
  TBlock2636=record case byte of 0: (f: TStr20); 1: (x: array[1..263] of byte) end;
  TBlock2637=record case byte of 0: (f: TStr40); 1: (x: array[1..263] of byte) end;
  TBlock2638=record case byte of 0: (f: TStr50); 1: (x: array[1..263] of byte) end;
  TBlock2639=record case byte of 0: (f: TStr60); 1: (x: array[1..263] of byte) end;
  TBlock2=record case byte of 0: (f: byte); 1: (x: array[1..2] of byte) end;
  TBlock22=record case byte of 0: (f: char); 1: (x: array[1..2] of byte) end;
  TBlock23=record case byte of 0: (f: boolean); 1: (x: array[1..2] of byte) end;
  TBlock6=record case byte of 0: (f: byte); 1: (x: array[1..6] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue: byte) end;
  TVariantFieldRec=record case word of 0: (Temp: TStr1);
    1: (Buf2: array[1..2] of byte);
    2: (Filler: array[1..1] of byte; Val: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  ProtFlag6Buffer: array[0..248] of TBlock2632 absolute ProtFlag6;
  ProtFlag7Buffer: array[0..248] of TBlock2632 absolute ProtFlag7;
  InfoFlag68Buffer: array[0..248] of TBlock2632 absolute InfoFlag68;
  InfoFlag69Buffer: array[0..248] of TBlock2632 absolute InfoFlag69;
  DialFlag29Buffer: array[0..248] of TBlock2632 absolute DialFlag29;
  ConfFlag42Buffer: array[0..248] of TBlock2632 absolute ConfFlag42;
  ProtFlag8Buffer: array[0..248] of TBlock2632 absolute ProtFlag8;
  ProtBuf7Buffer: array[0..248] of TBlock2632 absolute ProtBuf7;
  ConfFlag42Buffer2: array[0..248] of TBlock2633 absolute ConfFlag42;
  ProtFlag6Buffer2: array[0..248] of TBlock2634 absolute ProtFlag6;
  ProtBuf2Buffer2: array[0..248] of TBlock2636 absolute ProtBuf2;
  ProtBuf7Buffer2: array[0..248] of TBlock2636 absolute ProtBuf7;
  ProtBuf3Buffer2: array[0..248] of TBlock2637 absolute ProtBuf3;
  ProtBuf4Buffer: array[0..248] of TBlock2638 absolute ProtBuf4;
  ProtBuf5Buffer: array[0..248] of TBlock2639 absolute ProtBuf5;
  ProtBuf6Buffer: array[0..248] of TBlock2639 absolute ProtBuf6;
  ProtBuf2Buffer: array[0..248] of TBlock2635 absolute ProtBuf2;
  ProtBuf3Buffer: array[0..248] of TBlock2635 absolute ProtBuf3;
  ProtBuf4Buffer2: array[0..248] of TBlock2635 absolute ProtBuf4;
  ProtBuf5Buffer2: array[0..248] of TBlock2635 absolute ProtBuf5;
  ProtBuf6Buffer2: array[0..248] of TBlock2635 absolute ProtBuf6;
  ProtBuf7Buffer3: array[0..248] of TBlock2635 absolute ProtBuf7;
  ProtBuf7Buffer4: array[0..248] of TBlock263 absolute ProtBuf7;
  ProtFlag20Buffer: array[0..32759] of TBlock2 absolute ProtFlag20;
  ProtFlag21Buffer: array[0..32759] of TBlock2 absolute ProtFlag21;
  ProtFlag21Buffer2: array[0..32759] of TBlock22 absolute ProtFlag21;
  ProtFlag20Buffer2: array[0..32759] of TBlock23 absolute ProtFlag20;
  NewlineModesBuffer: array[0..10919] of TBlock6 absolute NewlineModes;
  WinPFlag6Value: byte absolute WinPFlag6;
  HelpFlagValue: byte absolute HelpFlag;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  ConfFlag3Value: byte absolute ConfFlag3;
  ConfFlag4Value: byte absolute ConfFlag4;
  ConfFlag9Value: byte absolute ConfFlag9;
  ConfFlag10Value: byte absolute ConfFlag10;
  ConfFlag13Value: byte absolute ConfFlag13;
  ProtFlagValue: byte absolute ProtFlag;
  ConfFlag14Value: byte absolute ConfFlag14;
  UIFlag21Value: byte absolute UIFlag21;
  ConfFlag16Value: byte absolute ConfFlag16;
  ProtFlag2Value: byte absolute ProtFlag2;
  ProtFlag3Value: byte absolute ProtFlag3;
  ProtFlag4Value: byte absolute ProtFlag4;
  ProtFlag5Value: byte absolute ProtFlag5;
  CentreColValue: byte absolute CentreCol;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  ProtFlag9Value: byte absolute ProtFlag9;
  ProtFlag10Value: byte absolute ProtFlag10;
  InfoFlag72Value: byte absolute InfoFlag72;
  InfoFlag73Value: byte absolute InfoFlag73;
  ProtFlag11Value: byte absolute ProtFlag11;
  ProtFlag12Value: byte absolute ProtFlag12;
  ProtFlag13Value: byte absolute ProtFlag13;
  ProtFlag14Value: byte absolute ProtFlag14;
  ProtFlag15Value: byte absolute ProtFlag15;
  ProtFlag16Value: byte absolute ProtFlag16;
  InfoFlag74Value: byte absolute InfoFlag74;
  InfoFlag75Value: byte absolute InfoFlag75;
  ProtFlag17Value: byte absolute ProtFlag17;
  InfoFlag76Value: byte absolute InfoFlag76;
  ProtFlag18Value: byte absolute ProtFlag18;
  ProtFlag19Value: byte absolute ProtFlag19;
  InfoFlag77Value: byte absolute InfoFlag77;
  InfoFlag78Value: byte absolute InfoFlag78;
  ProtFlag20Value: byte absolute ProtFlag20;
  ProtFlag21Value: byte absolute ProtFlag21;
  InfoFlag95Value: byte absolute InfoFlag95;
  ConfFlag45Value: byte absolute ConfFlag45;
  InfoFlag145Value: byte absolute InfoFlag145;
  InfoFlag146Value: byte absolute InfoFlag146;
  InfoFlag147Value: byte absolute InfoFlag147;
  InfoFlag148Value: byte absolute InfoFlag148;
  InfoFlag149Value: byte absolute InfoFlag149;
  InfoFlag150Value: byte absolute InfoFlag150;
  ConfNum7Value: byte absolute ConfNum7;
  InfoFlag169Value: byte absolute InfoFlag169;
  FileFlag15Value: byte absolute FileFlag15;
  FileFlag16Value: byte absolute FileFlag16;
  ProtFlag22Value: byte absolute ProtFlag22;
  ConfFlag52Value: byte absolute ConfFlag52;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  SetuFlag17Ch: char absolute SetuFlag17;
  ProtFlag10Ch: char absolute ProtFlag10;
  ProtocolCharsView: TSB absolute ProtocolChars;
  LastKeyIndex: integer absolute LastKey;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UILong4Index: integer absolute UILong4;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  ProtBuf8View: TStr10 absolute ProtBuf8;
  SetuBuf18Text: string absolute SetuBuf18;
  ProtBuf8Text: string absolute ProtBuf8;
  FileFlag15Text: string absolute FileFlag15;
  FileFlag16Text: string absolute FileFlag16;
  ConfNum7Word: word absolute ConfNum7;
{$F+}
{ Run proto cfg. }
procedure RunProtoCfg3;
  { Extract the required part of the string. }
  function PadProtoCfg(Val2: byte): string;
  begin
    if (Val2<1) then
      Val2 := 1;
    if (Val2<=9) then
      PadProtoCfg := copy(GetDialogsProtocol(Val2), 1, 20)
    else
      PadProtoCfg := PadRight(ProtBuf2Buffer[Val2].f, 20);
  end;
  { Set proto cfg. }
  procedure SetProtoCfg(var Val2);
  begin
    if (not ((byte(Val2)>9) or (ProtFlag20Buffer[byte(Val2)].f=0))) then exit;
    if (not ((byte(Val2)<10) or (ProtFlag6Buffer[byte(Val2)].f=0))) then exit;
    byte(Val2) := 1;
  end;
  { Process proto cfg key. }
  procedure ProcessProtoCfgKey(QE: byte; QC: byte; var Val2);
  var Temp2: TVariantFieldRec;
  begin
    Temp2.Temp := char(Val2);
    HelpFlagValue := 1;
    ConfNum8Index := GetTermUtil(QE, QC, 1, Temp2.Temp);
    HelpFlagValue := 0;
    InfoFlag169Value := 0;
    if ((Temp2.Val<>32) and (Temp2.Val<>byte(Val2))) then
    begin
      for UILong4Index := 1 to 9 do
      begin
        if (Temp2.Val=ProtFlag21Buffer[UILong4Index].f) then
          InfoFlag169Value := 1;
      end;
      for UILong4Index := 1 to 12 do
      begin
        if (ConfFlag42Buffer[UILong4Index].f=Temp2.Val) then
          InfoFlag169Value := 1;
      end;
    end;
    if (InfoFlag169Value<>0) then
    begin
      FileFlag16Value := 0;
      for UILong4Index := 1 to 9 do
      begin
        if (not (ProtFlag21Buffer[UILong4Index].f in [0, 32])) then
          FileFlag16Text := FileFlag16Text+ProtFlag21Buffer2[UILong4Index].f;
      end;
      for UILong4Index := 1 to 12 do
      begin
        if (not (ConfFlag42Buffer[UILong4Index].f in [0, 32])) then
          FileFlag16Text := FileFlag16Text+ConfFlag42Buffer2[UILong4Index].f;
      end;
      TimeTermUtil('Use space for no key, keys used: '+FileFlag16Text, 50, 1);
    end
    else
      byte(Val2) := Temp2.Val;
    ScanWinPick;
  end;
  { Ascii send/receive settings and help. }
  procedure ShowProtoCfgReceive;
  begin
    OpenWindow((CentreColValue - 12), 2, (CentreColValue + 38), 22, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' ASCII transfer ');
    MainFlag18Value := ConfFlag35Value;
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
    MainFlag18Value := ConfFlag36Value;
    WriteAt(27, 3, OnOff(ProtFlag9Value));
    WriteAt(27, 4, ProtFlag10Ch);
    WriteAt(27, 8, OnOff(InfoFlag72Value));
    WriteAt(27, 9, OnOff(InfoFlag73Value));
    WriteAt(27, 10, LongStr(ProtFlag11Value));
    WriteAt(27, 11, LongStr(ProtFlag12Value));
    WriteAt(27, 12, PString(@NewlineModesBuffer[ProtFlag13Value].f)^);
    WriteAt(27, 13, PString(@NewlineModesBuffer[ProtFlag14Value].f)^);
    WriteAt(27, 17, PString(@NewlineModesBuffer[ProtFlag15Value].f)^);
    WriteAt(27, 18, PString(@NewlineModesBuffer[ProtFlag16Value].f)^);
    FormatHelpListFiles(20);
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hAscii send/receive^n');           { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      ConfFlagValue := 0;
      ConfFlag9Value := 0;
      ConfFlag10Value := 0;
      ConfFlag13Value := 0;
      ProtFlagValue := 0;
      ConfFlag14Value := 0;
      ProtFlag2Value := 0;
      ProtFlag3Value := 0;
      ProtFlag4Value := 0;
      LastKeyIndex := PickItem(1, 18, InfoFlag148Value, ConfFlag39Value, 1, 24, 1);
      if (LastKeyIndex<>27) then
      begin
        case InfoFlag148Value of
          3:
            ToggleOnOff(27, 3, ProtFlag9Value);
          4:
          begin
            ConfNum8Index := ShowWindows(40, 2, ConfFlag39Value, ConfFlag33Value, ConfFlag36Value, ConfFlag34Value,
  ProtFlag10Value, 0);
            WriteColourAt(27, 4, ConfFlag36Value, ProtFlag10Ch);
          end;
          8:
            ToggleOnOff(27, 8, InfoFlag72Value);
          9:
            ToggleOnOff(27, 9, InfoFlag73Value);
          10:
            ConfNum8Index := DrawWinPick3(27, 10, ConfFlag36Value, ConfFlag38Value, 3, 255, ProtFlag11Value);
          11:
            ConfNum8Index := DrawWinPick3(27, 11, ConfFlag36Value, ConfFlag38Value, 3, 255, ProtFlag12Value);
          12:
          begin
            inc(ProtFlag13Value);
            if (ProtFlag13Value>2) then
              ProtFlag13Value := 0;
            WriteAt(27, 12, PadRight(PString(@NewlineModesBuffer[ProtFlag13Value].f)^, 15));
          end;
          13:
          begin
            inc(ProtFlag14Value);
            if (ProtFlag14Value>2) then
              ProtFlag14Value := 0;
            WriteAt(27, 13, PadRight(PString(@NewlineModesBuffer[ProtFlag14Value].f)^, 15));
          end;
          17:
          begin
            inc(ProtFlag15Value);
            if (ProtFlag15Value>2) then
              ProtFlag15Value := 0;
            WriteAt(27, 17, PadRight(PString(@NewlineModesBuffer[ProtFlag15Value].f)^, 15));
          end;
          18:
          begin
            inc(ProtFlag16Value);
            if (ProtFlag16Value>2) then
              ProtFlag16Value := 0;
            WriteAt(27, 18, PadRight(PString(@NewlineModesBuffer[ProtFlag16Value].f)^, 15));
          end;
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
    FormatHelpListFiles(18);
  end;
  { Run proto cfg. }
  procedure RunProtoCfg;
    { Enable internal protocols settings and help. }
    procedure ShowProtoCfgProtocol;
    begin
      OpenWindow((CentreColValue - 30), 6, (CentreColValue + 30), 16, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Enable/disable protocols ');
      for ConfNum7Index := 1 to 9 do
      begin
        if (ProtFlag20Buffer[ConfNum7Index].f<>0) then
          WriteColourAt(2, ConfNum7Value, ConfFlag37Value, SetuFlag17Ch);
        WriteColourAt(4, ConfNum7Value, ConfFlag36Value, ProtFlag21Buffer2[ConfNum7Index].f);
        WriteColourAt(7, ConfNum7Value, ConfFlag35Value, GetDialogsProtocol(ConfNum7Value));
      end;
      MainFlag18Value := ConfFlag33Value;
      ProcessWindows(26, 1, 26, 9, 179);
      PutCellChar(26, 0, ConfFlag3Value);
      PutCellChar(26, 10, ConfFlag4Value);
      FormatHelpListFiles(19);
      repeat
        SetHelpTopic('PROTOCOL.HLP', '^hEnable internal protocols^n');
        HelpBuf4Ptr := @ShowContextHelp;
        ConfFlag2Value := 1;
        ConfNum2Index := 32;
        LastKeyIndex := PickItem(1, 9, InfoFlag147Value, ConfFlag39Value, 4, 4, 1);
        if (LastKeyIndex<>27) then
        begin
          if (LastKeyIndex=32) then
          begin
            ProtFlag20Buffer2[InfoFlag147Value].f := (ProtFlag20Buffer[InfoFlag147Value].f=0);
            if (ProtFlag20Buffer[InfoFlag147Value].f<>0) then
              WriteColourAt(2, InfoFlag147Value, ConfFlag37Value, SetuFlag17Ch)
            else
              WriteColourAt(2, InfoFlag147Value, ConfFlag37Value, ' ');
          end
          else
          begin
            ProcessProtoCfgKey(4, InfoFlag147Value, ProtFlag21Buffer[InfoFlag147Value].f);
            WriteColourAt(4, InfoFlag147Value, ConfFlag36Value, ProtFlag21Buffer2[InfoFlag147Value].f);
          end;
          LastKeyIndex := 0;
        end;
      until (LastKeyIndex=27);
      CloseWindow;
      FormatHelpListFiles(18);
    end;
  begin
    OpenWindow((CentreColValue - 23), 4, (CentreColValue + 22), 21, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Internal protocols ');
    MainFlag18Value := ConfFlag33Value;
    ProcessWindows(22, 1, 22, 16, 179);
    PutCellChar(22, 0, ConfFlag3Value);
    PutCellChar(22, 17, ConfFlag4Value);
    MainFlag18Value := ConfFlag35Value;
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
    WriteAt(2, 16, 'Ascii send/receive');
    MainFlag18Value := ConfFlag36Value;
    WriteAt(2, 6, 'Zmodem/ZedZap:');
    WriteAt(24, 2, LongStr(InfoFlag78Value));
    WriteAt(24, 3, LongStr(ProtFlag20Value));
    WriteAt(24, 4, YesNo(ProtFlag21Value));
    WriteAt(24, 7, YesNo(InfoFlag74Value));
    WriteAt(24, 8, YesNo(InfoFlag75Value));
    WriteAt(24, 9, YesNo(ProtFlag18Value));
    WriteAt(24, 10, YesNo(ProtFlag17Value));
    WriteAt(24, 11, YesNo(InfoFlag76Value));
    WriteAt(24, 12, YesNo(ProtFlag19Value));
    WriteAt(24, 13, ProtBuf8Text);
    WriteAt(24, 14, YesNo(InfoFlag77Value));
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hInternal protocols^n');           { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      FormatHelpListFiles(18);
      ConfFlagValue := 0;
      ConfFlag13Value := 0;
      ProtFlagValue := 0;
      ProtFlag3Value := 0;
      LastKeyIndex := PickItem(1, 16, InfoFlag146Value, ConfFlag39Value, 1, 21, 1);
      if (LastKeyIndex<>27) then
      begin
        case InfoFlag146Value of
          1:
            ShowProtoCfgProtocol;
          2:
            ConfNum8Index := DrawWinPick3(24, 2, ConfFlag36Value, ConfFlag38Value, 3, 100, InfoFlag78Value);
          3:
            ConfNum8Index := DrawWinPick3(24, 3, ConfFlag36Value, ConfFlag38Value, 3, 250, ProtFlag20Value);
          4:
            ToggleYesNo(24, 4, ProtFlag21Value);
          7:
            ToggleYesNo(24, 7, InfoFlag74Value);
          8:
            ToggleYesNo(24, 8, InfoFlag75Value);
          9:
            ToggleYesNo(24, 9, ProtFlag18Value);
          10:
            ToggleYesNo(24, 10, ProtFlag17Value);
          11:
            ToggleYesNo(24, 11, InfoFlag76Value);
          12:
            ToggleYesNo(24, 12, ProtFlag19Value);
          13:
            ConfNum8Index := GetTermUtil(24, 13, 13, ProtBuf8View);
          14:
            ToggleYesNo(24, 14, InfoFlag77Value);
          16:
            ShowProtoCfgReceive;
        end;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
  { Run proto cfg. }
  procedure RunProtoCfg2;
    { External protocols settings and help. }
    procedure ShowProtoCfgProtocol2;
    begin
      WriteColourAt(22, 14, ConfFlag36Value, PadRight(ProtBuf7Buffer3[ConfFlag52Value].f, 20));
      for ConfNum7Index := 1 to 20 do
        WriteAt(((ConfNum7Index*2) + 20), 15, HexOctet(ProtBuf7Buffer4[ConfFlag52Value].f[ConfNum7Index]));
    end;
  begin
    OpenWindow((CentreColValue - 17), 6, (CentreColValue + 16), 19, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' External protocols ');
    repeat
      SetHelpTopic('PROTOCOL.HLP', '^hExternal protocols^n');
      for ConfNum7Index := 1 to 12 do
      begin
        MainFlag18Value := ConfFlag37Value;
        if (ProtFlag6Buffer[(ConfNum7Index + 9)].f<>0) then
          WriteAt(2, ConfNum7Value, SetuFlag17Ch)
        else
          WriteAt(2, ConfNum7Value, ' ');
        MainFlag18Value := ConfFlag36Value;
        WriteAt(4, ConfNum7Value, PadRight(ProtBuf2Buffer[(ConfNum7Index + 9)].f, 20));
      end;
      FormatHelpListFiles(21);
      ConfFlag2Value := 1;
      ConfNum2Index := 32;
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(1, 12, InfoFlag149Value, ConfFlag39Value, 1, 0, 1);
      if (LastKeyIndex=32) then
        ProtFlag6Buffer2[(InfoFlag149Value + 9)].f := (ProtFlag6Buffer[(InfoFlag149Value + 9)].f=0)
      else
      begin
        if (LastKeyIndex<>27) then
        begin
          ConfFlag52Value := (InfoFlag149Value + 9);
          case ConfFlag52Value of
            10..21:
            begin
              OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 24, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Change protocol ');
              MainFlag18Value := ConfFlag33Value;
              WriteAt(0, 16, 'Ã'+RepeatChar(196, 78)+'´');
              for ConfNum7Index := 1 to 15 do
                WriteAt(20, ConfNum7Value, '³');
              WriteAt(20, 0, ConfFlag3Ch);
              WriteAt(20, 16, 'Á');
              MainFlag18Value := ConfFlag35Value;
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
              WriteAt(22, 10, '!M=Swap memory first  !W=Wait for return after  !B=Baud');
              WriteAt(2, 14, 'Signature');
              WriteAt(2, 15, 'Signature hex');
              WriteAt(2, 17, 'If [Path] not is used, protocol path will be used instead.');
              WriteAt(2, 18, 'A signature is the charaters that the sending protocol is starting to send.');
              WriteAt(2, 19, 'Zmodem looks almost like this rz**'#24'B0000000000, you can monitor a new');
              WriteAt(2, 20, 'protocol with the ASCII download (PgDn,A), and then convert the bytes to');
              WriteAt(2, 21, 'hex. Just a small part of the signature 5-10 chars at the most it depends');
              WriteAt(2, 22, 'on how redundant the characters are. All 00 at the end is ignored.');
              MainFlag18Value := ConfFlag36Value;
              WriteAt(22, 1, ProtBuf2Buffer[ConfFlag52Value].f);
              WriteAt(22, 2, ProtBuf3Buffer[ConfFlag52Value].f);
              WriteAt(22, 3, ProtBuf4Buffer2[ConfFlag52Value].f);
              WriteAt(22, 4, YesNo(ProtFlag7Buffer[ConfFlag52Value].f));
              WriteAt(22, 5, YesNo(InfoFlag68Buffer[ConfFlag52Value].f));
              WriteAt(22, 6, YesNo(InfoFlag69Buffer[ConfFlag52Value].f));
              WriteAt(22, 7, YesNo(DialFlag29Buffer[ConfFlag52Value].f));
              WriteAt(22, 8, ConfFlag42Buffer2[ConfFlag52Value].f);
              WriteAt(22, 11, ProtBuf5Buffer2[ConfFlag52Value].f);
              WriteAt(22, 12, ProtBuf6Buffer2[ConfFlag52Value].f);
              WriteAt(22, 13, YesNo(ProtFlag8Buffer[ConfFlag52Value].f));
              ShowProtoCfgProtocol2;
              repeat
                SetHelpTopic('PROTOCOL.HLP', '^t Change protocol ^m');  { Select help for this screen. }
                FormatHelpListFiles(22);
                ConfFlagValue := 0;
                UIFlag21Value := 0;
                ConfFlag16Value := 0;
                HelpBuf4Ptr := @ShowContextHelp;
                ConfNum8Index := PickItem(1, 15, InfoFlag150Value, ConfFlag39Value, 1, 19, 1);
                if (ConfNum8Index<>27) then
                begin
                  case InfoFlag150Value of
                    1:
                      ConfNum8Index := GetTermUtil(22, 1, 20, ProtBuf2Buffer2[ConfFlag52Value].f);
                    2:
                      ConfNum8Index := GetTermUtil(22, 2, 40, ProtBuf3Buffer2[ConfFlag52Value].f);
                    3:
                    begin
                      HelpFlagValue := 1;
                      ConfNum8Index := GetTermUtil(22, 3, 50, ProtBuf4Buffer[ConfFlag52Value].f);
                      HelpFlagValue := 0;
                      FileFlag15Value := 0;
                      if ((pos(':', ProtBuf4Buffer2[ConfFlag52Value].f)=0) and (pos('\',
  ProtBuf4Buffer2[ConfFlag52Value].f)=0)) then
                        FileFlag15Text := SetuBuf18Text;
                      FileFlag15Text := FileFlag15Text+ProtBuf4Buffer2[ConfFlag52Value].f;
                      FileFlag16Text := FileFlag15Text;
                      if RunTermUI5(FileFlag15Value, 50, 1, 1) then;
                      if (FileFlag16Text<>FileFlag15Text) then
                        ProtBuf4Buffer[ConfFlag52Value].f := FileFlag15Text;
                      WriteAt(22, 3, PadRight(ProtBuf4Buffer2[ConfFlag52Value].f, 50));
                    end;
                    4:
                      ToggleYesNo(22, 4, ProtFlag7Buffer[ConfFlag52Value].f);
                    5:
                      ToggleYesNo(22, 5, InfoFlag68Buffer[ConfFlag52Value].f);
                    6:
                      ToggleYesNo(22, 6, InfoFlag69Buffer[ConfFlag52Value].f);
                    7:
                      ToggleYesNo(22, 7, DialFlag29Buffer[ConfFlag52Value].f);
                    8:
                      ProcessProtoCfgKey(22, 8, ConfFlag42Buffer[ConfFlag52Value].f);
                    11:
                      ConfNum8Index := GetTermUtil(22, 11, 56, ProtBuf5Buffer[ConfFlag52Value].f);
                    12:
                      ConfNum8Index := GetTermUtil(22, 12, 56, ProtBuf6Buffer[ConfFlag52Value].f);
                    13:
                      ToggleYesNo(22, 13, ProtFlag8Buffer[ConfFlag52Value].f);
                    14:
                    begin
                      fillchar(FileFlag15Value, 256, 0);
                      FileFlag15Text := ProtBuf7Buffer3[ConfFlag52Value].f;
                      fillchar(ProtBuf7Buffer[ConfFlag52Value].f, 21, 0);
                      ConfNum8Index := GetTermUtil(22, 14, 20, FileFlag15Text);
                      ProtBuf7Buffer2[ConfFlag52Value].f := FileFlag15Text;
                      ShowProtoCfgProtocol2;
                    end;
                    15:
                    begin
                      WinPFlag6Value := 0;
                      HelpFlagValue := 1;
                      ConfNum7Index := 1;
                      while ((ConfNum8Index<>27) and (ConfNum7Word<21)) do
                      begin
                        FileFlag15Text := HexOctet(ProtBuf7Buffer4[ConfFlag52Value].f[ConfNum7Index]);
                        ConfNum8Index := RunWinPick4(((ConfNum7Index*2) + 20), 15, ConfFlag36Value, ConfFlag38Value, 2,
  FileFlag15Text, ProtocolCharsView);
                        ProtBuf7Buffer4[ConfFlag52Value].f[ConfNum7Index] := HexToLong(FileFlag15Text);
                        inc(ConfNum7Index);
                      end;
                      ConfNum7Index := 20;
                      while ((ConfNum7Word>0) and (ProtBuf7Buffer4[ConfFlag52Value].f[ConfNum7Index]=0)) do
                        dec(ConfNum7Index);
                      ProtBuf7Buffer[ConfFlag52Value].f := ConfNum7Value;
                      HelpFlagValue := 0;
                      WinPFlag6Value := 1;
                      ConfNum8Index := 0;
                      ShowProtoCfgProtocol2;
                    end;
                  end;
                  ConfNum8Index := 0;
                end;
              until (ConfNum8Index=27);
              ConfNum8Index := 0;
              CloseWindow;
            end;
          end;
          LastKeyIndex := 0;
        end;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
  end;
begin
  OpenWindow((CentreColValue - 22), 8, (CentreColValue + 22), 13, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Protocol options ');
  MainFlag18Value := ConfFlag33Value;
  for ConfNum7Index := 1 to 4 do
    WriteAt(17, ConfNum7Value, '³');
  WriteAt(17, 0, ConfFlag3Ch);
  WriteAt(17, 5, ConfFlag4Ch);
  MainFlag18Value := ConfFlag35Value;
  WriteAt(2, 1, 'Internal');
  WriteAt(2, 2, 'External');
  WriteAt(2, 3, 'Default');
  WriteAt(2, 4, 'Allow auto');
  WriteColourAt(19, 4, ConfFlag36Value, YesNo(ConfFlag45Value));
  repeat
    SetHelpTopic('PROTOCOL.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    SetProtoCfg(InfoFlag95Value);
    WriteColourAt(19, 3, ConfFlag36Value, PadProtoCfg(InfoFlag95Value));
    FormatHelpListFiles(17);
    ConfFlagValue := 0;
    ProtFlag5Value := 0;
    LastKeyIndex := PickItem(1, 4, InfoFlag145Value, ConfFlag39Value, 1, 16, 1);
    if (LastKeyIndex<>27) then
    begin
      case InfoFlag145Value of
        1:
          RunProtoCfg;
        2:
          RunProtoCfg2;
        3:
        begin
          SetHelpTopic('PROTOCOL.HLP', '^hDefault^n');
          HelpBuf4Ptr := @ShowContextHelp;
          ConfNum8Index := ShowConfigProtocol(InfoFlag95Value, ' Select default protocol ');
          ProtFlag22Value := InfoFlag95Value;
        end;
        4:
          ToggleYesNo(19, 4, ConfFlag45Value);
      end;
      LastKeyIndex := 0;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
end;
end.
