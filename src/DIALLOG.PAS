{ Redial / call window. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit DialLog;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunDialLog;
procedure RunDialLog3;
implementation
uses MailInit, TermHelp, Dialogs, TermUtil, LoginMac, ApCom, SoundQ, WinPick, KeyInput, Windows, MenuFmt, StrUtil, OpCrt;
type
  NlB=function(Arg: longint): byte;
  TDataFile=file of byte;
  TDataView=record case word of 0: (Val: byte);
    1: (Buf2: array[0..254] of char) end;
  PDataView=^TDataView;
var
  UILong2View: NlB absolute UILong2;
  HelpFlagValue: byte absolute HelpFlag;
  KeysFlag8Value: byte absolute KeysFlag8;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ScreenRowsValue: byte absolute ScreenRows;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  DialBuf37Value: byte absolute DialBuf37;
  DialFlag32Value: byte absolute DialFlag32;
  DialFlag34Value: byte absolute DialFlag34;
  RegFFlag2Value: byte absolute RegFFlag2;
  FileFlag15Value: byte absolute FileFlag15;
  UIFlag43Value: byte absolute UIFlag43;
  KeysFlag21Value: byte absolute KeysFlag21;
  ConfFlag52Value: byte absolute ConfFlag52;
  ConfFlag54Value: byte absolute ConfFlag54;
  ConfFlag55Value: byte absolute ConfFlag55;
  ConfFlag56Value: byte absolute ConfFlag56;
  MainFlag18Value: byte absolute MainFlag18;
  DialFlag34Ch: char absolute DialFlag34;
  RegFFlag2Ch: char absolute RegFFlag2;
  ConfFlag57Ch: char absolute ConfFlag57;
  AllCharsView: TSB absolute AllChars;
  LastKeyIndex: integer absolute LastKey;
  SwapBytesIndex: integer absolute SwapBytes;
  DialNum3Index: integer absolute DialNum3;
  DialFlag32Index: integer absolute DialFlag32;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  UINum17Index: integer absolute UINum17;
  SwapBytesCount: longint absolute SwapBytes;
  ConfLong2Count: longint absolute ConfLong2;
  HelpLongPtr: pointer absolute HelpLong;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  DialBuf36View: TStr12 absolute DialBuf36;
  DialBuf37View: TStr12 absolute DialBuf37;
  DialBuf38View: TStr30 absolute DialBuf38;
  InfoFlag71Text: string absolute InfoFlag71;
  DialBuf36Text: string absolute DialBuf36;
  DialBuf37Text: string absolute DialBuf37;
  DialBuf38Text: string absolute DialBuf38;
  FileFlag15Text: string absolute FileFlag15;
  DialBuf39File: text absolute DialBuf39;
  InfoBuf211File: text absolute InfoBuf211;
  ModeNumWord: word absolute ModeNum;
  ModeNum2Word: word absolute ModeNum2;
  DialFlag32Word: word absolute DialFlag32;
{$F+}
{ Run dial log. }
procedure RunDialLog;
  { Dial log write text. }
  procedure DialLogWriteText(Val2: string);
  var Val3: byte;
    Temp: TDataView absolute Val2;
  begin
    for Val3 := 1 to Temp.Val do
    begin
      write(Temp.Buf2[Val3]);
      RunTermUtil3;
    end;
  end;
  { Save the screen for the dialogue. }
  procedure ShowDialLogHelp(var QA: openstring; Val2: byte);
  begin
    byte(QA[0]) := 0;
    repeat
      DialFlag34Value := ReadKeyChar;
      RunTermUtil3;
      if ((byte(QA[0])>0) and (DialFlag34Value=8)) then
      begin
        delete(QA, byte(QA[0]), 1);
        write(#8' '#8);
      end
      else
      begin
        if ((byte(QA[0])<Val2) and (DialFlag34Value>31)) then
        begin
          write(DialFlag34Ch);
          QA := QA+DialFlag34Ch;
        end;
      end;
    until (DialFlag34Value in [13, 27]);
  end;
begin
  OpenWindow(1, 1, ScreenColsValue, ScreenRowsValue, 7, 7, 0, 0, 7, '');
  MainFlag18Value := 7;
  ClearWindow;
  RunWindows5;
  DialLogWriteText('              '#13#10);
  DialLogWriteText('              '#13#10);
  repeat
    DialLogWriteText(#13#10#10'LOGON: ');
    ShowDialLogHelp(FileFlag15Text, 20);
    writeln(chr(10));
    if (DialFlag34Value=27) then
    begin
      CloseWindow;
      exit;
    end;
    FileFlag15Text := UpperString(FileFlag15Text);
    if ((pos('HELP LOGON', FileFlag15Text)<>0) or (FileFlag15Text='HELP')) then
      DialLogWriteText('HELP NOT AVAILABLE')
    else
    begin
      if (pos('LIST GAMES', FileFlag15Text)<>0) then
      begin
        DialLogWriteText('FALKEN''S MAZE'#13#10);
        DialLogWriteText('BLACK JACK'#13#10);
        DialLogWriteText('GIN RUMMY'#13#10);
        DialLogWriteText('HEARTS'#13#10);
        DialLogWriteText('BRIDGE'#13#10);
        DialLogWriteText('CHECKERS'#13#10);
        DialLogWriteText('CHESS'#13#10);
        DialLogWriteText('POKER'#13#10);
        DialLogWriteText('FIGHTER COMBAT'#13#10);
        DialLogWriteText('GUERRILLA ENGAGEMENT'#13#10);
        DialLogWriteText('DESERT WARFARE'#13#10);
        DialLogWriteText('AIR-TO-GROUND ACTIONS'#13#10);
        DialLogWriteText('THEATERWIDE TACTICAL WARFARE'#13#10);
        DialLogWriteText('THEATERWIDE BIOTOXIC AND CHEMICAL WARFARE'#13#10#10);
        WaitTicks(200);
        DialLogWriteText('GLOBAL THERMONUCLEAR WAR'#13#10);
      end
      else
      begin
        if (pos('GAMES', FileFlag15Text)<>0) then
        begin
          DialLogWriteText('''GAMES'' REFERS TO MODELS, SIMULATIONS AND GAMES WHICH HAVE TACTICAL'#13#10);
          DialLogWriteText('AND STRATEGIC APPLICATIONS'#13#10);
        end
        else
        begin
          if ((pos('FUCK', FileFlag15Text)<>0) or ((pos('ASS', FileFlag15Text)<>0) or ((pos('PIS', FileFlag15Text)<>0) or
  (pos('SHIT', FileFlag15Text)<>0))))
  then
          begin
            DialLogWriteText('YOU ARE NOW TARGET FOR TERMINATION, HOLD ON'#13#10);
            for ConfNum7Index := 1 to 25 do
            begin
              DialLogWriteText('.');
              WaitTicks(10);
            end;
            for ConfNum8Index := 1 to 3 do
            begin
              for ConfNum7Index := 800 to 1500 do
              begin
                RunSoundQ3(ConfNum7Index);
                WaitMillis(2);
                RunSoundQ3((1500 - ConfNum7Index));
                WaitMillis(2);
              end;
            end;
            RunSoundQ4;
            WaitTicks(250);
            DialLogWriteText(#13#10'--CONNECTION TERMINATED--'#13#10);
            StopTone;
            WaitTicks(100);
            CloseWindow;
            exit;
          end
          else
          begin
            if (FileFlag15Text<>'JOSHUA') then
            begin
              DialLogWriteText('IDENTIFICATION NOT RECOGNIZED BY SYSTEM'#13#10);
              DialLogWriteText('--CONNECTION TERMINATED--'#13#10);
              WaitTicks(100);
              CloseWindow;
              exit;
            end;
          end;
        end;
      end;
    end;
  until (FileFlag15Text='JOSHUA');
  DialLogWriteText(#13#10'GREETINGS PROFESSOR FALKEN'#13#10#10);
  DialLogWriteText('HOW ARE YOU FEELING TODAY ?'#13#10#10);
  ShowDialLogHelp(FileFlag15Text, 79);
  writeln(chr(10));
  if (DialFlag34Value<>27) then
  begin
    DialLogWriteText('EXCELLENT. IT''S BEEN A LONG TIME. CAN YOU EXPLAIN THE REMOVAL'#13#10);
    DialLogWriteText('OF YOUR USER ACCOUNT ON JUNE 23. 1973 ?'#13#10#10);
    ShowDialLogHelp(FileFlag15Text, 79);
    writeln(chr(10));
    if (DialFlag34Value<>27) then
    begin
      DialLogWriteText('YES THEY DO'#13#10);
      WaitTicks(100);
      DialLogWriteText('SHALL WE PLAY A GAME ?'#13#10#10);
      ShowDialLogHelp(FileFlag15Text, 79);
      writeln(chr(10));
      if (DialFlag34Value=27) then exit;
      DialLogWriteText('WOULD''NT YOU PREFER A GOOD GAME OF CHESS ?'#13#10);
      ShowDialLogHelp(FileFlag15Text, 79);
      writeln(chr(10));
      DialLogWriteText('FINE'#13#10);
      WaitTicks(100);
      CloseWindow;
    end;
  end;
end;
{ Run dial log. }
procedure RunDialLog3;
var Val4: byte;
  Buf3: array[1..21] of byte;
  Val5: byte absolute Buf3;
  Temp2: string absolute Buf3;
  Temp3: TStr20;
  Temp4: TStr20;
  Temp5: string absolute Temp4;
  Total: longint;
  Total2: longint;
  Val6: byte;
  { Run dial log. }
  procedure RunDialLog2;
    { Window for System searcher. }
    procedure DialLogAssignFileTime;
    begin
      writeln(InfoBuf211File, #13#10+MenuFmtReadTime3+' Calling        '+Temp5);
      StartClock(8);
      MainFlag18Value := ConfFlag37Value;
      inc(Total2, 1);
      WriteAt((CentreColValue - 10), 11, NumberField(Total2, 6));
      WriteAt((CentreColValue - 10), 12, NumberField(Total, 6));
      WriteAt((CentreColValue - 1), 12, NumberField(((Total * 100) div Total2), 3));
      WriteAt((CentreColValue - 10), 9, Temp5);
      UpperTermUtilDial(DialBuf38Text+Temp5+#13, 0);
      while ((ModeNumWord>ElapsedSecs(8)) and ((KeyReady=0) and (KeysFlag8Value=0))) do
      begin
        MainFlag18Value := ConfFlag36Value;
        WriteAt((CentreColValue + 15), 12, NumberField((ModeNumWord - ElapsedSecs(8)), 3));
        WriteAt((CentreColValue + 21), 7, MenuFmtReadTime3);
        WriteAt((CentreColValue + 21), 9, GetMenuFmt(7));
        while (UILong2View(SwapBytesCount)<>0) do
        begin
          while TermUtilCopyData(RegFFlag2Value) do
          begin
            write(RegFFlag2Ch);
            write(InfoBuf211File, RegFFlag2Ch);
          end;
          WaitTicks(20);
        end;
        if GetApCom3(DialNum3Index, SwapBytesIndex) then
        begin
          KeysFlag8Value := 1;
          inc(Total, 1);
          MainFlag18Value := ConfFlag37Value;
          WriteAt((CentreColValue - 10), 10, PadRight('Connected at site', 40));
          WriteAt((CentreColValue - 10), 12, NumberField(Total, 6));
          writeln(InfoBuf211File, MenuFmtReadTime3+' Got connection');
          UpperTermUtilDial('~~~~'#13#13#13#27#20#27#13#13#13#27#27#27, 0);
          StartClock(6);                                                { Mark the start of the interval. }
          if (DialFlag32Word>0) then
          begin
            writeln(InfoBuf211File, #13#10+RepeatChar(236, 33)+' MONITORING '+RepeatChar(236, 33)+#13#10);
            while ((DialFlag32Word>ElapsedSecs(6)) and (KeyReady=0)) do
            begin
              MainFlag18Value := ConfFlag36Value;
              WriteAt((CentreColValue + 15), 12, NumberField((DialFlag32Word - ElapsedSecs(6)), 3));
              while (UILong2View(SwapBytesCount)<>0) do
              begin
                while TermUtilCopyData(RegFFlag2Value) do
                begin
                  write(RegFFlag2Ch);
                  write(InfoBuf211File, RegFFlag2Ch);
                end;
                WaitTicks(20);
              end;
              UpperTermUtilDial('~~'#1#2#3#5#6#7#8#9#10#11#12#13#14#15#16#17#18#19#20#21#22#23#24#25#26#27#28#29#30#31,
  0);
            end;
            writeln(InfoBuf211File, #13#10+RepeatChar(236, 78));
          end
          else
          begin
            while TermUtilCopyData(RegFFlag2Value) do
              write(RegFFlag2Ch);
          end;
          ReportDialogsCarrier2(0);
        end;
      end;
      if (ModeNumWord<=ElapsedSecs(8)) then
        writeln(InfoBuf211File, MenuFmtReadTime3+' Time elapsed without connection');
      if (KeyReady<>0) then
        LastKeyIndex := ReadKeyCode;
      ReportDialogsCarrier2(0);
      MainFlag18Value := ConfFlag36Value;
      StartClock(6);                                                    { Mark the start of the interval. }
      while ((ModeNum2Word>ElapsedSecs(6)) and (LastKeyIndex<>27)) do
        WriteAt((CentreColValue + 15), 12, NumberField((ModeNum2Word - ElapsedSecs(6)), 3));
      if GetApCom3(DialNum3Index, SwapBytesIndex) then
        KeysFlag8Value := 1
      else
        KeysFlag8Value := 0;
      if (KeysFlag8Value<>0) then
        WriteAt((CentreColValue - 10), 10, PadRight('Could not hangup, please change hardware', 40));
    end;
  begin
    SetWindow((CentreColValue - 37), 18, (CentreColValue + 38), (ScreenRowsValue - 3));
    assign(InfoBuf211File, InfoFlag71Text+DialBuf37Text);
    append(InfoBuf211File);
    UINum17Index := ioresult;
    if (UINum17Index<>0) then
    begin
      rewrite(InfoBuf211File);
      UINum17Index := ioresult;
    end;
    if (UINum17Index=0) then
    begin
      if (Val4=0) then
      begin
        assign(DialBuf39File, InfoFlag71Text+DialBuf36Text);
        reset(DialBuf39File);
        if (ioresult<>0) then
        begin
          WriteAt((CentreColValue - 10), 10, copy(PadRight(InfoFlag71Text+DialBuf36Text+' not found', 40), 1, 40));
          exit;
        end;
      end;
      {$I+}writeln(InfoBuf211File, #13#10#13#10+CentreText('Started system searcher at '+MenuFmtReadTime3, 40)); {$I-}
      {$I+}writeln(InfoBuf211File, RepeatChar(196, 79)); {$I-}
      StartClock(7);                                                    { Mark the start of the interval. }
      Total := 0;
      Total2 := 0;
  {$I+}    while ((not eof(DialBuf39File)) and (LastKeyIndex<>27)) do{$I-}
      begin
        {$I+}readln(DialBuf39File, FileFlag15Text); {$I-}
        if ((FileFlag15Value<>0) and ((UIFlag43Value<>37) and (UIFlag43Value<>59))) then
        begin
          if (pos('MONITORTIME', UpperString(FileFlag15Text))<>0) then
          begin
            DialFlag32Index := StrUtilParseNumber(WordAt(FileFlag15Text, 2));
            WriteAt((CentreColValue - 11), 3, LongStr(DialFlag32Word)+'    ');
          end
          else
          begin
            Temp4 := WordAt(FileFlag15Text, 1);
            DialLogAssignFileTime;
          end;
        end;
      end;
      while TermUtilCopyData(RegFFlag2Value) do
      begin
        {$I+}write(RegFFlag2Ch); {$I-}
      end;
      {$I+}writeln(InfoBuf211File, #13#10#13#10+RepeatChar(196, 79)); {$I-}
      {$I+}writeln(InfoBuf211File, CentreText('Searcher file closed at '+MenuFmtReadTime3+', Elapsed time '+GetMenuFmt(7),
  40)); {$I-}
      {$I+}close(InfoBuf211File); {$I-}
    end
    else
      WriteAt((CentreColValue - 10), 10, copy(PadRight('Could not write to '+InfoFlag71Text+DialBuf37Text+' not found',
  40), 1, 40));
    ReportDialogsCarrier2(0);
    LastKeyIndex := 0;
  end;
begin
  if ReportLoginMacPassword(6) then
  begin
    if (ShowDialogsPassword('LOGON:')<>'JOSHUA') then exit;
    Val5 := 0;
    Temp3 := Temp2;
    Temp4 := Temp2;
    Val4 := 0;
    SetTermUtil(0);
    Val6 := KeysFlag21Value;
    KeysFlag21Value := 0;
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), (ScreenRowsValue - 1), ConfFlag33Value, ConfFlag35Value,
  3, 0, ConfFlag34Value, ' System searcher ');
    MainFlag18Value := ConfFlag35Value;
    WriteAt(15, 14, 'If start/stop is empty then input file will be used');
    WriteAt(10, 2, 'Start searching');
    WriteAt(10, 3, 'Monitor time     :');
    WriteAt(10, 4, 'Input file       :');
    WriteAt(10, 5, 'Output file      :');
    WriteAt(10, 6, 'Dial Prefix      :');
    WriteAt(10, 9, 'Calling number   :');
    WriteAt(10, 10, 'Last attempt     :');
    WriteAt(10, 11, 'Numbers called   :');
    WriteAt(10, 12, 'Total connects   :         (   %)  Timeout: ');
    WriteAt(60, 4, 'COM settings');
    WriteAt(60, 6, 'Current time');
    WriteAt(60, 8, 'Elapsed time');
    DrawWindows(1, 16, 78, (ScreenRowsValue - 3), ConfFlag33Value, 1, 1);
    WriteAt(57, 16, '´ Raw incoming data Ã');
    MainFlag18Value := ConfFlag36Value;
    WriteAt(29, 3, LongStr(DialFlag32Word));
    WriteAt(29, 4, DialBuf36Text);
    WriteAt(29, 5, DialBuf37Text);
    WriteAt(60, 5, PadRight('COM'+LongStr(ConfFlag54Value)+','+LongStr(ConfLong2Count)+','+LongStr(ConfFlag55Value)+
  ConfFlag57Ch+LongStr(
  ConfFlag56Value), 19));
    WriteAt(29, 6, DialBuf38Text);
    ConfFlag52Value := 1;
    repeat
      SetHelpTopic('TERMINAT.HLP', '^bAlt-F8^n');                       { Select help for this screen. }
      HelpBuf4Ptr := @ShowContextHelp;
      SetWindow(2, 2, (ScreenColsValue - 1), (ScreenRowsValue - 1));
      HelpLongPtr := @RunTermUtil5;
      LastKeyIndex := PickItem(2, 5, ConfFlag52Value, ConfFlag39Value, 9, 26, 0);
      HelpLongPtr := @GetWinPick;
      if (LastKeyIndex<>27) then
      begin
        case ConfFlag52Value of
          1:
            RunDialLog2;
          2:
            ConfNum8Index := DrawWinPick4(29, 3, ConfFlag36Value, ConfFlag38Value, 4, 600, DialFlag32Value);
          3:
          begin
            HelpFlagValue := 1;
            ConfNum8Index := GetTermUtil(29, 4, 12, DialBuf36View);
            HelpFlagValue := 0;
            if ((ConfNum8Index<>27) and (ConfirmChoice('Edit file', 0, 1)<>0)) then
            begin
              if ReportDialogsEditor(InfoFlag71Text+DialBuf36Text) then;
            end;
          end;
          4:
          begin
            HelpFlagValue := 1;
            repeat
              ConfNum8Index := GetTermUtil(29, 5, 12, DialBuf37View);
              if (DialBuf37Value=0) then
                ShowErrorMessage('You must specify filename', 1);
            until (DialBuf37Value<>0);
            HelpFlagValue := 0;
            if ((ConfNum8Index<>27) and (ConfirmChoice('Edit file', 0, 1)<>0)) then
            begin
              if ReportDialogsEditor(InfoFlag71Text+DialBuf37Text) then;
            end;
          end;
          5:
            ConfNum8Index := RunWinPick4(29, 6, ConfFlag36Value, ConfFlag38Value, 30, DialBuf38View, AllCharsView);
        end;
      end;
    until (LastKeyIndex=27);
    CloseWindow;
    SetTermUtil(1);
    RunWindows3;
    KeysFlag21Value := Val6;
  end;
end;
end.
