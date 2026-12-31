{ Modem command strings. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ModemCfg;
interface
uses TTypes;
procedure ModemCfgUpdate;
procedure RunModemCfg;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermHelp, Dialogs, TermUtil, TermEng, WinPick, KeyInput, Windows, MenuFmt, StrUtil,
  Country, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..80] of byte end; PField=^TBlock0;
  TBlock02=array[1..2] of TStr80; PField2=^TBlock02;
  TBlock144=record case byte of 0: (p: array[0..323] of byte; v: string) end; PField3=^TBlock144;
  TBlock195=record case byte of 0: (p: array[0..404] of byte; v: string) end; PField4=^TBlock195;
  TDataFields=record case byte of 0: (p: array[0..485] of byte; v: string) end; PField5=^TDataFields;
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: byte; f: array[1..80] of byte end)
end; PField6=^TBlock1;
  TBlock237=record case byte of 0: (p: array[0..566] of byte; v: string) end; PField7=^TBlock237;
  TDataFields2=record case byte of 0: (p: array[0..971] of byte; v: string) end; PField8=^TDataFields2;
  TDataFields3=record case byte of 0: (p: array[0..1052] of byte; v: string) end; PField9=^TDataFields3;
  TDataFields4=record case byte of 0: (p: array[0..1133] of byte; v: string) end; PField10=^TDataFields4;
  TDataFields5=record case byte of 0: (p: array[0..1214] of byte; v: string) end; PField11=^TDataFields5;
  TBlock510=record case byte of 0: (p: array[0..1295] of byte; v: string) end; PField12=^TBlock510;
  TBlock561=record case byte of 0: (p: array[0..1376] of byte; v: string) end; PField13=^TBlock561;
  TBlock603=record case byte of 0: (p: array[0..1538] of byte; v: string) end; PField14=^TBlock603;
  TBlock654=record case byte of 0: (p: array[0..1619] of byte; v: string) end; PField15=^TBlock654;
  TDataFields6=record case byte of 0: (p: array[0..1700] of byte; v: string) end; PField16=^TDataFields6;
var
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  ConfBuf4Buffer: array[0..1] of longint absolute ConfBuf4;
  Slot65: longint absolute RandSeed;
  ModeBufBuffer: array[0..1] of TStr80 absolute ModeBuf;
  HelpBufPtr: pointer absolute HelpBuf;
  Slot66: array[0..1] of record v: byte; f: array[1..21] of byte end absolute ModeFlag2;
  Slot67: array[0..1] of record v: byte; f: array[1..21] of byte end absolute ModeFlag3;
  Slot30: array[0..1] of record v: TStr20; f: array[1..35] of byte end absolute HostFlag26;
  Slot10: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  Slot40: array[0..1] of record v: byte; f: array[1..55] of byte end absolute InfoFlag15;
  Slot41: array[0..1] of record v: byte; f: array[1..55] of byte end absolute InfoFlag16;
  DialFlag13Buffer: array[0..1] of TStr50 absolute DialFlag13;
  InfoFlag31View: TStr50 absolute InfoFlag31;
  DialArea29Buffer: array[0..1] of TStr30 absolute DialArea29;
  InfoBuf6View: TStr30 absolute InfoBuf6;
  ConfBuf7Buffer: array[0..1] of TStr25 absolute ConfBuf7;
  ModeFlag5Text: string absolute ModeFlag5;
  ModeFlag5View: TStr30 absolute ModeFlag5;
  FidoBuf2Buffer: array[0..1] of TStr20 absolute FidoBuf2;
  DialNum9Value: byte absolute DialNum9;
  FidoNumValue: byte absolute FidoNum;
  DialNum10Value: byte absolute DialNum10;
  DialBuf2View: TStr20 absolute DialBuf2;
  CallNumValue: byte absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  ImpoFlag8Text: string absolute ImpoFlag8;
{ Modem cfg update. }
procedure ModemCfgUpdate;
var
  Buf194: array[1..4] of byte;
  Total8: longint absolute Buf194;
  Addr: pointer absolute Buf194;
  Buf195: array[1..4] of byte;
  Total9: longint absolute Buf195;
  Addr2: pointer absolute Buf195;
  Val: byte;
  Val2: byte absolute Val;
  Buf196: array[1..3] of byte;
  Idx: integer absolute Buf196;
  Buf197: array[1..2] of byte;
  Val3: byte absolute Buf197;
  Idx2: integer absolute Buf197;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Val7: byte absolute Val6;
  { Install modem settings and help. }
  procedure ModemCfgAllocBufferKey(var Temp: openstring);
  var
    Buf198: array[1..2] of byte;
    Num6: word absolute Buf198;
  begin
    Temp := GetStrUtil15(Temp);
    Num6 := 1;
    repeat
      if (Num6 mod 2)=0 then begin
        byte(Temp[Num6]) := byte(Temp[Num6]) xor 128;
      end else begin
        byte(Temp[Num6]) := byte(Temp[Num6]) xor 255;
      end;
      inc(Num6);
    until byte(Temp[0])<Num6;
  end;
begin
  if memavail<30000 then begin
  end else begin
    if TermUtilAssignFile('TERMINAT.MOD')<>0 then begin
      Slot65 := 1517;
      getmem(Addr, 16200);
      getmem(Addr2, 4050);
      for Val7 := 1 to 200 do begin
        PField(Total8)^[Val7].v := 0;
      end;
      Val2 := 0;
      readln(PhonStream, ImpoFlag8Text);
      Val5 := 0;
      if (pos(GetStrUtil14(#22#5#2'ûèñ‹¨œ', 20783, -1161937525), ImpoFlag8Text))<>0 then begin
        Val5 := 1;
        readln(PhonStream, ImpoFlag8Text);
      end else begin
        reset(PhonStream);
      end;
      ShowTermUtil('Reading modem configurations');
      {$I+}while ((byte(eof(PhonStream)))=0) and (Val2<200) do begin{$I-}
        {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
        if Val5<>0 then begin
          ModemCfgAllocBufferKey(ImpoFlag8Text);
        end;
        if ImpoFlag9=64 then begin
          inc(Val2);
          PField2(Total8)^[Val2] := copy(ImpoFlag8Text, 2, 80);
        end;
      end;
      CloseWindow;
      OpenWindow(ScreenCols - 54, 2, ScreenCols - 2, 23, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
  ' Modem Quick install ');
      UserFlag50 := ConfFlag30;
      WriteAt(1, 0, chr(HelpFlag3)+' Total modems : '+NumberField(Val2, 3)+' '+chr(HelpFlag2));
      UserFlag50 := UserFlag9;
      Idx := 1;
      Idx2 := 1;
      repeat
        SetHelpTopic('MODEMDIA.HLP', '^hInstall modem^n');              { Select help for this screen. }
        for SetuNum4 := 1 to 20 do begin
          WriteAt(1, SetuNum4Value, PadRight(' '+PField2(Total8)^[word((Idx - Idx2) + SetuNum4)], 51));
        end;
        ColourRect(1, Val3, 51, Val3, ConfFlag31);
        MoveCursor(2, Val3);
        LastKey := ReadKeyCode;
        if LastKey<>27 then begin
          case LastKey of
            315: begin
              ShowContextHelp;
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
              if Val2>Idx then begin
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
              Idx := Val2;
              if Val2<20 then begin
                Idx2 := Val2;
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
              if Val2<Idx then begin
                Idx := Val2;
              end;
              if Val2<20 then begin
                Idx2 := Val2;
              end else begin
                Idx2 := 20;
              end;
            end;
            13, 32: begin
              if ConfirmChoice('Are you sure', 0, 0)<>0 then begin
                for Val7 := 1 to 50 do begin
                  PField(Total9)^[Val7].v := 0;
                end;
                {$I+}reset(PhonStream); {$I-}
                ImpoFlag8 := 0;
                {$I+}while ((pos(PField2(Total8)^[Idx], ImpoFlag8Text))=0) or ((byte(eof(PhonStream)))<>0) do
begin{$I-}
                  {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                  if Val5<>0 then begin
                    ModemCfgAllocBufferKey(ImpoFlag8Text);
                  end;
                end;
                {$I+}if (byte(eof(PhonStream)))<>0 then begin{$I-}
                  ShowErrorMessage('Error in TERMINAT.MOD', 1);
                end else begin
                  Slot30[ImpoFlag].v := copy(ImpoFlag8Text, 2, 20);
                  Val7 := 0;
                  ImpoFlag8Text := ' ';
                  {$I+}while ((byte(eof(PhonStream)))=0) and (Val7<50) and (ImpoFlag9<>64) do begin{$I-}
                    {$I+}inc(Val7); {$I-}
                    {$I+}readln(PhonStream, ImpoFlag8Text); {$I-}
                    if Val5<>0 then begin
                      ModemCfgAllocBufferKey(ImpoFlag8Text);
                    end;
                    PField2(Total9)^[Val7] := ImpoFlag8Text;
                    if ImpoFlag8=0 then begin
                      ImpoFlag8Text := ' ';
                    end;
                  end;
                  dec(Val7);
                  Slot10[ImpoFlag].v := LeadingNumber(PText255At0(Total9)^);
                  FidoFlag25 := 0;
                  for SetuNum4 := 1 to 18 do begin
                    if Slot10[ImpoFlag].v=ConfBuf4Buffer[SetuNum4] then begin
                      FidoFlag25 := 1;
                    end;
                  end;
                  if FidoFlag25=0 then begin
                    Slot10[ImpoFlag].v := ConfTotal5;
                  end;
                  InfoFlag31View := copy(PField3(Total9)^.v, 1, 51);
                  for SetuNum4 := 1 to 6 do begin
                    DialArea29Buffer[SetuNum4] := copy(PField4(Total9)^.v, 1, 31);
                  end;
                  InfoBuf6View := InfoBuf6View+' '+GetCountry6(InfoNum7);
                  ModeArea := copy(PField5(Total9)^.v, 1, 26);
                  ModeArea2 := ModeArea;
                  ModeArea3 := ModeArea;
                  DialArea29 := copy(PField7(Total9)^.v, 1, 31);
                  for SetuNum4 := 1 to 4 do begin
                    FidoBuf2Buffer[SetuNum4] := copy(PField2(Total9)^[SetuNum4 + 8], 1, 21);
                  end;
                  DialArea30 := copy(PField8(Total9)^.v, 1, 31);
                  if PField9(Total9)^.v='DTR' then begin
                    ModeFlag6 := 100;
                  end else begin
                    ModeFlag6 := 0;
                    ModeArea8 := copy(PField9(Total9)^.v, 1, 31);
                  end;
                  ModeArea9 := copy(PField10(Total9)^.v, 1, 21);
                  UserArea6 := copy(PField11(Total9)^.v, 1, 58);
                  DialBuf2View := copy(PField12(Total9)^.v, 1, 21);
                  ModeArea10 := copy(PField13(Total9)^.v, 1, 21);
                  if PField14(Total9)^.v='0' then begin
                    Slot41[ImpoFlag].v := 0;
                  end else begin
                    Slot41[ImpoFlag].v := 1;
                  end;
                  if PField15(Total9)^.v='0' then begin
                    Slot40[ImpoFlag].v := 0;
                  end else begin
                    Slot40[ImpoFlag].v := 1;
                  end;
                  PhonNum3 := (LeadingNumber(PField16(Total9)^.v)) div 10;
                end;
                Val7 := 23;
                SetuNum4 := 22;
                while ((PField6(Total9)^.v[SetuNum4 + 1].v)=36) and (SetuNum4<35) do begin
                  inc(SetuNum4);
                end;
                if Val7<=SetuNum4 then begin
                  OpenWindow(1, 2, 78, (SetuNum4 - Val7) + 4, ConfFlag30, UserFlag9, 3, 1, HostFlag27,
  ' Modem information ');
                  UserFlag50 := SetuFlag10;
                  for PhonNum3 := Val7 to SetuNum4 do begin
                    WriteAt(1, (PhonNum3 - Val7) + 1, copy(PField2(Total9)^[PhonNum3], 2, 70));
                  end;
                  UserFlag50 := FileFlag14;
                  WriteAt(30, (SetuNum4 - Val7) + 2, ' Press any key ');
                  LastKey := ReadKeyCode;
                  CloseWindow;
                end;
                Val7 := SetuNum4 + 1;
                while ((PField6(Total9)^.v[SetuNum4 + 1].v)=94) and (SetuNum4<40) do begin
                  inc(SetuNum4);
                end;
                if Val7<=SetuNum4 then begin
                  OpenWindow(1, 2, 78, (SetuNum4 - Val7) + 4, ConfFlag30, UserFlag9, 3, 1, HostFlag27,
  ' Save config in modem ');
                  UserFlag50 := SetuFlag10;
                  for PhonNum3 := Val7 to SetuNum4 do begin
                    WriteAt(1, (PhonNum3 - Val7) + 1, copy(PField2(Total9)^[PhonNum3], 2, 70));
                  end;
                  if ConfirmChoice('Send these commands to modem ?', 0, 1)<>0 then begin
                    FileFlag32 := ModeFlag7;
                    ImpoFlag7 := EngFlag33;
                    EngFlag33 := 0;
                    ModeFlag7 := 10;
                    for PhonNum3 := Val7 to SetuNum4 do begin
                      UpperTermEngDial(copy(PField2(Total9)^[PhonNum3], 2, PField(Total9)^[PhonNum3].v), 0);
                      WaitTicks(100);
                    end;
                    ModeFlag7 := FileFlag32;
                    EngFlag33 := ImpoFlag7;
                  end;
                  CloseWindow;
                end;
                Val7 := SetuNum4 + 1;
                while ((PField6(Total9)^.v[SetuNum4 + 1].v)=42) and (SetuNum4<50) do begin
                  inc(SetuNum4);
                end;
                if Val7<=SetuNum4 then begin
                  OpenWindow(1, 2, 78, (SetuNum4 - Val7) + 4, ConfFlag30, UserFlag9, 3, 1, HostFlag27,
  ' The modem is now ready ');
                  UserFlag50 := SetuFlag10;
                  for PhonNum3 := Val7 to SetuNum4 do begin
                    WriteAt(1, (PhonNum3 - Val7) + 1, copy(PField2(Total9)^[PhonNum3], 2, 70));
                  end;
                  UserFlag50 := FileFlag14;
                  WriteAt(30, (SetuNum4 - Val7) + 2, ' Press any key ');
                  LastKey := ReadKeyCode;
                  CloseWindow;
                end;
                LastKey := 255;
              end;
            end;
          end;
        end;
      until (LastKey=27) or (LastKey=255);
      if LastKey=27 then begin
        LastKey := 0;
      end;
      CloseWindow;
      freemem(Addr2, 4050);                                             { Return the work area to the heap. }
      freemem(Addr, 16200);
    end else begin
      ShowErrorMessage('Could not open TERMINAT.MOD', 1);
    end;
  end;
end;
{ Run modem cfg. }
procedure RunModemCfg;
  { Extract the required part of the string. }
  procedure ModemCfgCopyTextSend;
  begin
    HelpArea3 := 'Many many modems in pick list: quick configure. Flow control, init., etc,';
    HelpArea4 := 'Which string to send to modem, when starting program or pressing Alt-M,M';
    HelpArea5 := 'Change dial prefix / suffix commands to use when dialing';
    HelpArea6 := 'Alt-X: Command to send before closing down Terminate  << to set DTR low';
    HelpArea7 := 'What will your modem respond when connecting';
    HelpArea8 := 'Strings that report when your modem was not able to connect';
    HelpArea9 := 'Set DTR low in 1/100 second, default=100 (preferred), 0=Send string to modem';
    HelpArea10 := 'Response when incoming call arrives / String from modem saying command was ok';
    HelpArea11 := 'Timeout when dialing';
    HelpArea12 := 'What string can be used to abort dialing, normally ^M to abort, <~> to hang up';
    HelpArea13 := 'Delay: how long to wait between each call. Pause: when all numbers are called';
    HelpArea14 := copy('Which command will pick up the phone and connect, when: '+ModeArea9, 1, 80);
    HelpArea15 := 'If On then '+DialBuf2View+' will be sent to modem';
    HelpArea16 := 'Strings to send before and after an autobaud change';
    HelpArea17 := 'When sending string to modem, use pause between each char, 1/100 seconds';
    HelpArea18 := 'At startup, if carrier send initstring anyway ?';
  end;
  { Init strings settings and help. }
  procedure ShowModemCfgSend;
  begin
    OpenWindow(CentreCol - 37, 6, CentreCol + 37, 18, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Init strings ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(21, 1, 21, 11, DialFlag4);
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 12, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    for CallNum := 1 to 10 do begin
      WriteAt(2, CallNumValue, 'Init string '+LongStr(CallNum));
    end;
    WriteAt(2, 11, 'Send all');
    UserFlag50 := SetuFlag10;
    for CallNum := 1 to 10 do begin
      WriteAt(23, CallNumValue, DialFlag13Buffer[CallNum]);
    end;
    WriteAt(23, 11, YesNo(ModeFlag4));
    ProtFlag40 := 1;
    repeat
      HelpArea3 := 'Send to modem at startup, you can select initstring for each device';
      for CallNum := 2 to 10 do begin
        ModeBufBuffer[CallNum] := 'Alternate init string, can be used for other devices';
      end;
      HelpArea13 := 'Send all init strings at startup';
      UserFlag50 := SetuFlag10;
      SetHelpTopic('MODEMDIA.HLP', '^hInit strings^n');                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 11, ProtFlag40, ConfFlag31, 1, 20, 1);
      if LastKey<>27 then begin
        if ProtFlag40=11 then begin
          ToggleYesNo(23, 11, ModeFlag4);
        end else begin
          SetuNum4 := GetTermEng3(23, ProtFlag40, 50, DialFlag13Buffer[ProtFlag40]);
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    ModemCfgCopyTextSend;
  end;
  { Dial prefix/suffix settings and help. }
  procedure ShowModemCfgDial;
  begin
    OpenWindow(CentreCol - 30, 7, CentreCol + 24, 17, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Prefix / Suffix ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(21, 1, 21, 9, DialFlag4);
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 10, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    for CallNum := 1 to 5 do begin
      WriteAt(2, CallNumValue, 'Dialing prefix '+LongStr(CallNum));
    end;
    WriteAt(2, 6, 'International dial');
    for CallNum := 1 to 3 do begin
      WriteAt(2, CallNum + 6, 'Dialing suffix '+LongStr(CallNum));
    end;
    UserFlag50 := SetuFlag10;
    for CallNum := 1 to 6 do begin
      WriteAt(23, CallNumValue, DialArea29Buffer[CallNum]);
    end;
    for CallNum := 1 to 3 do begin
      WriteAt(23, CallNum + 6, ConfBuf7Buffer[CallNum]);
    end;
    ProtFlag40 := 1;
    repeat
      HelpArea3 := 'Command to send to modem before dialing';
      for CallNum := 2 to 5 do begin
        ModeBufBuffer[CallNum] := 'Alternate dialcommands like ATB1X1DT , AT&M0&N3DT';
      end;
      HelpArea8 := 'Dial prefix 6 should always be used for international calls';
      HelpArea9 := 'Command to send after number ^M = Return, This one is used with the pointsystem';
      for CallNum := 8 to 9 do begin
        ModeBufBuffer[CallNum] := 'Alternate suffix, if you are using calling cards, you might need this';
      end;
      UserFlag50 := SetuFlag10;
      SetHelpTopic('MODEMDIA.HLP', '^hDial prefix/suffix^n');           { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 9, ProtFlag40, ConfFlag31, 1, 20, 1);
      if LastKey<>27 then begin
        case ProtFlag40 of
          1..6: begin
            SetuNum4 := GetTermEng3(23, ProtFlag40, 30, DialArea29Buffer[ProtFlag40]);
            DialArea29Buffer[ProtFlag40] := TrimRight(DialArea29Buffer[ProtFlag40]);
          end;
          7..9: begin
            SetuNum4 := GetTermEng3(23, ProtFlag40, 25, ConfBuf7Buffer[ProtFlag40 - 6]);
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    ModemCfgCopyTextSend;
  end;
begin
  OpenWindow(CentreCol - 38, 3, CentreCol + 38, 20, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Modem and dialing ');
  UserFlag50 := ConfFlag30;
  for CallNum := 1 to 16 do begin
    WriteAt(21, CallNumValue, chr(DialFlag4));
  end;
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 17, chr(UserFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Install modem');
  WriteAt(2, 2, 'Init strings');
  WriteAt(2, 3, 'Dial prefix/suffix');
  WriteAt(2, 4, 'Exit string');
  WriteAt(2, 5, 'Connect string');
  WriteAt(2, 6, 'No connect strings');
  WriteAt(2, 7, 'Hang-up');
  WriteAt(2, 8, 'Ring/Ok string');
  WriteAt(2, 9, 'Dial time');
  WriteAt(2, 10, 'Dial cancel string');
  WriteAt(2, 11, 'Redial timers');
  WriteAt(2, 12, 'Auto-answer string');
  WriteAt(2, 13, 'Auto answer');
  WriteAt(2, 14, 'Baud change');
  WriteAt(2, 15, 'Modem string delay');
  WriteAt(2, 16, 'Force initstring');
  WriteAt(23, 1, ' ^M Return  ~ ´ sec. pause  << DTR low  >> DTR high');
  WriteAt(23, 14, 'Before:                  After:');
  WriteAt(27, 9, 'seconds');
  WriteAt(23, 11, 'Delay:      Pause:       seconds');
  UserFlag50 := SetuFlag10;
  WriteAt(23, 4, ModeFlag5Text);
  WriteAt(23, 5, DialArea29);
  WriteAt(23, 6, copy(ModeArea4+','+ModeArea5+','+ModeArea6+','+ModeArea7, 1, 52));
  WriteAt(23, 7, LongStr(ModeFlag6));
  WriteAt(28, 7, ModeArea8);
  WriteAt(23, 8, ModeArea9);
  WriteAt(45, 8, ModeArea10);
  WriteAt(23, 9, LongStr(DialNum9));
  WriteAt(23, 10, DialArea30);
  WriteAt(30, 11, LongStr(FidoNum));
  WriteAt(42, 11, LongStr(DialNum10));
  WriteAt(23, 12, DialBuf2View);
  WriteAt(23, 13, OnOff(UIFlag32));
  WriteAt(31, 14, ModeArea11);
  WriteAt(55, 14, ModeArea12);
  WriteAt(23, 15, LongStr(ModeFlag7));
  WriteAt(23, 16, YesNo(ModeFlag8));
  ModemCfgCopyTextSend;
  repeat
    SetHelpTopic('MODEMDIA.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 16, ModeFlag9, ConfFlag31, 1, 20, 1);
    if LastKey<>27 then begin
      case ModeFlag9 of
        1: begin
          ModemCfgUpdate;
        end;
        2: begin
          ShowModemCfgSend;
        end;
        3: begin
          ShowModemCfgDial;
        end;
        4: begin
          SetuNum4 := GetTermEng3(23, 4, 30, ModeFlag5View);
        end;
        5: begin
          SetuNum4 := GetTermEng3(23, 5, 30, DialArea29);
        end;
        6: begin
          for CallNum := 1 to 4 do begin
            WriteAt(22, 6, LongStr(CallNum));
            WriteAt(23, 6, PadRight('', (Slot67[WindFlag14].v - Slot66[WindFlag14].v) - 24));
            SetuNum4 := GetTermEng3(23, 6, 20, FidoBuf2Buffer[CallNum]);
            WriteAt(23, 6, PadRight(copy(ModeArea4+','+ModeArea5+','+ModeArea6+','+ModeArea7, 1, 52), 52));
          end;
          WriteAt(22, 6, ' ');
        end;
        7: begin
          SetuNum4 := DrawWinPick3(23, 7, SetuFlag10, SetuFlag11, 3, 255, ModeFlag6);
          if (SetuNum4<>27) and (ModeFlag6=0) then begin
            SetuNum4 := GetTermEng3(28, 7, 30, ModeArea8);
          end;
        end;
        8: begin
          SetuNum4 := GetTermEng3(23, 8, 20, ModeArea9);
          if SetuNum4<>27 then begin
            SetuNum4 := GetTermEng3(45, 8, 20, ModeArea10);
          end;
        end;
        9: begin
          SetuNum4 := DrawWinPick4(23, 9, SetuFlag10, SetuFlag11, 3, 600, DialNum9Value);
        end;
        10: begin
          SetuNum4 := GetTermEng3(23, 10, 30, DialArea30);
        end;
        11: begin
          SetuNum4 := DrawWinPick4(30, 11, SetuFlag10, SetuFlag11, 3, 60, FidoNumValue);
          if SetuNum4<>27 then begin
            SetuNum4 := DrawWinPick4(42, 11, SetuFlag10, SetuFlag11, 4, 1800, DialNum10Value);
          end;
        end;
        12: begin
          SetuNum4 := GetTermEng3(23, 12, 30, DialBuf2View);
        end;
        13: begin
          ToggleOnOff(23, 13, UIFlag32);
        end;
        14: begin
          SetuNum4 := GetTermEng3(31, 14, 15, ModeArea11);
          if SetuNum4<>27 then begin
            SetuNum4 := GetTermEng3(55, 14, 15, ModeArea12);
          end;
        end;
        15: begin
          SetuNum4 := DrawWinPick3(23, 15, SetuFlag10, SetuFlag11, 3, 255, ModeFlag7);
        end;
        16: begin
          ToggleYesNo(23, 16, ModeFlag8);
        end;
      end;
      if ModeFlag9<>1 then begin
        LastKey := 0;
      end;
    end;
  until (LastKey=27) or (LastKey=255);
  CloseWindow;
end;
end.
