{ User profiles. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit UserCfg;
interface
uses Imports;
procedure RunUserCfg2;
procedure UserCfgUpdateUserCfg18;
procedure UserCfgUpdateUserCfg20(var Arg9; var Arg10);
procedure ShowUserCfgFile;
implementation

{ Dispatch on UserArea66 and call OpenWindow, ProcessWindows. }
procedure RunUserCfg2;

  { Update UserArea76, CallArea4, ModeArea12 and call OpenWindow. }
  procedure ShowUserCfgName;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Login strings ');
    UserArea76 := UserArea28;
    WriteAt(7, 1, 'Incoming name questions             Incoming password questions');
    for CallArea4 := 1 to 20 do begin
      WriteAt(2, CallArea4+1, NumberField(CallArea4, 2));
    end;
    UserArea76 := UserArea26;
    ProcessWindows(5, 1, 5, 21, ord(DialArea4));
    WriteAt(5, 0, ModeArea2);
    WriteAt(5, 22, ModeArea3);
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 20 do begin
      WriteAt(7, CallArea4+1, CnstArea67View[CallArea4]);
      WriteAt(43, CallArea4+1, CnstArea68View[CallArea4]);
    end;
    FormatHelpListFiles(31);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hLogin strings^n');              { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(2, 20, UserArea68, ord(ModeArea38), 1, 4, 1);
      if LastKey=13 then begin
        SetuArea8 := 1;
        UserArea12 := GetTermEng3(7, UserArea68+1, 35, CnstArea67View[UserArea68]);
        if GetStrUtil8([97..122], CnstArea67View[UserArea68]) and ConfirmChoice('Uppercase string', 0, 1) then begin
          CnstArea67View[UserArea68] := UpdateApmiApmo4(CnstArea67View[UserArea68]);
        end;
        WriteAt(7, UserArea68+1, CnstArea67View[UserArea68]);
        if UserArea12=13 then begin
          UserArea12 := GetTermEng3(43, UserArea68+1, 35, CnstArea68View[UserArea68]);
          if GetStrUtil8([97..122], CnstArea68View[UserArea68]) and ConfirmChoice('Uppercase string', 0, 1) then begin
            CnstArea68View[UserArea68] := UpdateApmiApmo4(CnstArea68View[UserArea68]);
          end;
          WriteAt(43, UserArea68+1, CnstArea68View[UserArea68]);
        end;
        SetuArea8 := 0;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;


  { Dispatch on UserArea66 and call OpenWindow, WriteAt. }
  procedure ShowUserCfgSend;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea26, UserArea28, 3, 0, UserArea27, ' Mini Scripts ');
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Login type                            Mini script');
    WriteColourAt(0, 18, UserArea26, UserArea11+RepeatChar(ord(UserArea10), 78)+SmarArea3);
    UserArea76 := UserArea28;
    WriteAt(2, 19, '!Dx Delay x seconds      !E  Send escapes      !W   Wait for name question');
    WriteAt(2, 20, '!N  Send full name       !F  Send First name   !L   Send Last name');
    WriteAt(2, 21, '!P  Wait/Send password   !I  IEMSI off         !num (0-255, !13=Return)');
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 16 do begin
      WriteAt(2, CallArea4+1, CnstArea69View[CallArea4]);
      WriteAt(40, CallArea4+1, CnstArea70View[CallArea4]);
    end;
    FormatHelpListFiles(32);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hMini scripts^n');               { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(2, 16, UserArea67, ord(ModeArea38), 2, 38, 1);
      if LastKey=13 then begin
        UserArea12 := GetTermEng3(2, UserArea67+1, 37, CnstArea69View[UserArea67]);
        if UserArea12=13 then begin
          UserArea12 := GetTermEng3(40, UserArea67+1, 38, CnstArea70View[UserArea67]);
        end;
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    LastKey := 0;
    CloseWindow;
  end;


begin
  OpenWindow(CentreCol-10, 10, char(CentreCol+32), char(15), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Login strings/scripts ');
  UserArea76 := UserArea26;
  ProcessWindows(17, 1, 17, 4, ord(DialArea4));
  WriteAt(17, 5, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'C', 'Script delay');
  TermKeysUpdateTermKeys16(2, 2, 'L', 'Login timeout');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Strings');
  TermKeysUpdateTermKeys16(2, 4, 'M', 'Mini Scripts');
  UserArea76 := SetuArea17;
  WriteAt(19, 1, LongStr(word(UserArea45)));
  WriteAt(19, 2, LongStr(word(UserArea46)));
  repeat
    PbFiArea2 := 'CLSM';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    FormatHelpListFiles(30);
    SetHelpTopic('LOGINSCR.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 4, UserArea66, ord(ModeArea38), 1, 16, 1);
    if LastKey=13 then begin
      case UserArea66 of
        1: begin
          UserArea12 := DrawWinPick3(19, 1, ord(SetuArea17), SetuArea18, 3, 255, UserArea45);
        end;
        2: begin
          UserArea12 := DrawWinPick3(19, 2, ord(SetuArea17), SetuArea18, 3, 255, UserArea46);
        end;
        3: begin
          ShowUserCfgName;
        end;
        4: begin
          ShowUserCfgSend;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


{ Dispatch on UserArea69 and call OpenWindow, ProcessWindows. }
procedure UserCfgUpdateUserCfg18;

  { Dispatch on Value and call OpenWindow, ProcessWindows. }
  procedure UserCfgUpdateUserCfg16;
  var
    Value: byte;

    { Associate a path with UserArea73. }
    procedure UserCfgAssignFilePassword;
    var
      Value2: byte;
      Temp: TStr80;  { argument to ofs }
      Temp2: TStr80 absolute Temp;

    begin
      UserArea24 := GetStrUtil13(UserArea24, pointer(83312654));
      UserArea25 := GetStrUtil13(UserArea25, pointer(85654));
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-37, 8, char(CentreCol+37), char(12), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Encrypted logfile ');
      UserArea76 := UserArea26;
      ProcessWindows(25, 1, 25, 3, ord(DialArea4));
      WriteAt(25, 0, ModeArea2);
      WriteAt(25, 4, ModeArea3);
      UserArea76 := UserArea28;
      WriteAt(2, 1, 'Secondary logfile');
      WriteAt(2, 2, 'Password');
      WriteAt(2, 3, 'Decrypt/View logfile');
      ColourRect(2, 1, 2, 3, ord(ModeArea37));
      UserArea76 := SetuArea17;
      WriteAt(27, 1, UserArea24);
      WriteAt(27, 2, TermKeysGetTermKeys28(UserArea25));
      Value2 := 1;
      repeat
        HostArea27 := 83;
        ModeArea22 := 80;
        ModeArea23 := 68;
        HelpArea := 'Filename of extra logfile';
        HelpArea2 := 'Password to use when encrypting logfile';
        HelpArea3 := 'Decrypt and view encrypted logfile';
        SetHelpTopic('USERSSET.HLP', '^hEncrypt logfile^n');          { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, 3, Value2, ord(ModeArea38), 1, 24, 1);
        if LastKey=13 then begin
          if SetuArea10<>187 then begin
            ShowDialogsConfiguration;
          end else begin
            case Value2 of
              1: begin
                GetTermEng3(27, 1, 45, UserArea24);
                assign(UserArea73, ExpandEnv(UserArea24));            { Associate the file with its DOS name. }
              end;
              2: begin
                SetuArea8 := 1;
                UserArea6 := 0;
                repeat
                  LastKey := GetTermEng3(27, 2, 16, UserArea25);
                until (LastKey=27) or DialogsAllocBufferPassword(UserArea25, 16, 1);
                UserArea6 := 1;
                SetuArea8 := 0;
                WriteAt(27, 2, TermKeysGetTermKeys28(UserArea25));
                UserArea74 := pointer(StartupGetStartup5(GetStrUtil13(UserArea25, pointer(85654))));
              end;
              3: begin
                PbFiArea2 := 'DECRYPT.LOG';
                UserArea12 := TermKeysGetTermKeys30(PbFiArea2, 'Enter new filename', 39, SetuArea);
                if UserArea12=13 then begin
                  reset(UserArea73, 81);                              { Open an existing file. }
                  if ioresult<>0 then begin
                    TermKeysUpdateTermKeys19('Could not open '+UserArea24, 1);
                  end else begin
                    assign(PbFiArea18, PbFiArea2);
                    rewrite(PbFiArea18);
                    if ioresult<>0 then begin
                      TermKeysUpdateTermKeys19('Could not write to '+PbFiArea2, 1);
                    end else begin
                      TermKeysUpdateTermKeys18('Decrypting');
                      while not eof(UserArea73) do begin              { Check for the end of the file. }
                        StrUArea2 := longint(UserArea74);
                        read(UserArea73View, Temp2);
                        if UserArea74<>nil then begin
                          for CallArea4 := 0 to 80 do begin
                            char(mem[sseg: ofs(Temp)+CallArea4]) := char(ord(char(mem[sseg: ofs(Temp)+CallArea4])) xor
  random(
    256));
                          end;
                        end;
                        writeln(PbFiArea18, copy(Temp, 1, 80));
                      end;
                      close(PbFiArea18);                              { Release the file handle. }
                      CloseWindow;
                      if ioresult<>0 then begin
                        TermKeysUpdateTermKeys19('Write error', 1);
                      end else begin
                        ReportDialogsList(PbFiArea2, 0);
                        if ConfirmChoice('Erase '+PbFiArea2, 0, 1) then begin
                          erase(PbFiArea18View);
                        end;
                      end;
                    end;
                    close(UserArea73);                                { Release the file handle. }
                    NodeArea8 := ioresult;
                  end;
                end;
              end;
            end;
          end;
        end;
      until LastKey=27;
      CloseWindow;
      UserArea25 := GetStrUtil13(UserArea25, pointer(85654));
      UserArea24 := GetStrUtil13(UserArea24, pointer(83312654));
      LastKey := 0;                                                   { Check the keyboard input. }
    end;


    { Dispatch on Value2 and call OpenWindow, ProcessWindows. }
    procedure UserCfgUpdateUserCfg15;
    var
      Value2: byte;

      { Position the file cursor in Temp5. }
      procedure UserCfgSeekFilePassword;
      var
        Temp3: TByteArray128;  { argument to TermKeysSetReset2 }
        Temp4: TByteArray1;  { temp4 }
        Temp5: TFields absolute Temp3;  { file used by UserCfgSeekFilePassword }
        Temp6: TFields2 absolute Temp3;

      begin
        TermKeysSetReset2(Temp3);
        if FileArea19<>#0 then begin
          TermKeysUpdateTermKeys19('Lock error', 1);
        end else begin
          {$I+}seek(Temp5, CallArea5+6); {$I-}
          InfoArea4 := chr(5);
          UserArea18 := InfoArea4;
          {$I+}write(Temp6, InfoArea4); {$I-}
          ReleaseText := GetStrUtil13(PadRight(ReleaseText, 69), pointer(56363));
          for CallArea4 := 0 to 69 do begin
            InfoArea4 := ReleaseTextView[CallArea4];
            {$I+}write(Temp6, InfoArea4); {$I-}
          end;
          ReleaseMessage := GetStrUtil13(PadRight(ReleaseMessage, 69), ptr(0, 12345));
          for CallArea4 := 0 to 69 do begin
            InfoArea4 := ReleaseMessageView[CallArea4];
            {$I+}write(Temp6, InfoArea4); {$I-}
          end;
          ReleaseBuffer := GetStrUtil13(PadRight(ReleaseBuffer, 69), ptr(0, 3421));
          for CallArea4 := 0 to 69 do begin
            InfoArea4 := ReleaseBufferView[CallArea4];
            {$I+}write(Temp6, InfoArea4); {$I-}
          end;
          {$I+}close(Temp5); {$I-}
          TermKeysUpdateTermKeys19('Locked', 1);
        end;
      end;


    begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-39, 8, char(CentreCol+39), char(13), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Network lock ');
      UserArea76 := UserArea26;
      ProcessWindows(7, 1, 7, 4, ord(DialArea4));
      WriteAt(7, 0, ModeArea2);
      WriteAt(7, 5, ModeArea3);
      UserArea76 := UserArea28;
      WriteAt(2, 1, 'Lock');
      WriteAt(2, 2, 'EXE');
      WriteAt(2, 3, 'KEY');
      WriteAt(2, 4, 'CFG');
      ColourRect(2, 1, 2, 4, ord(ModeArea37));
      UserArea76 := SetuArea17;
      ReleaseText := StarArea18+'EXE';
      FaxTablGetFaxTabl(ReleaseText);
      ReleaseMessage := StarArea18+'KEY';
      FaxTablGetFaxTabl(ReleaseMessage);
      ReleaseBuffer := StarArea18+'CFG';
      FaxTablGetFaxTabl(ReleaseBuffer);
      WriteAt(9, 2, ReleaseText);
      WriteAt(9, 3, ReleaseMessage);
      WriteAt(9, 4, ReleaseBuffer);
      Value2 := 1;
      repeat
        HostArea27 := 76;
        ModeArea22 := 69;
        ModeArea23 := 75;
        ModeArea24 := 67;
        HelpArea := 'Lock Terminate';
        HelpArea2 := 'Path and filename to TERMINAT.EXE';
        HelpArea3 := 'Path to keyfile, please rename the keyfile and make it hidden';
        HelpArea4 := 'Path to the only configuration file that can be used';
        SetHelpTopic('USERSSET.HLP', '^hNetwork lock^n');             { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, 4, Value2, ord(ModeArea38), 1, 6, 1);
        if LastKey=13 then begin
          case Value2 of
            1: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else if UserArea18=#4 then begin
                if ConfirmChoice('Remember to keep a backup of TERMINAT.EXE, continue', 0, 0) then begin
                  UserCfgSeekFilePassword;
                  CloseWindow;
                  exit;
                end;
              end else begin
                TermKeysUpdateTermKeys19('Already locked', 1);
              end;
            end;
            2: begin
              SetuArea8 := 1;
              UserArea6 := 0;
              LastKey := GetTermEng3(9, 2, 69, ReleaseText);          { Check the keyboard input. }
              UserArea6 := 1;
              SetuArea8 := 0;
            end;
            3: begin
              SetuArea8 := 1;
              UserArea6 := 0;
              LastKey := GetTermEng3(9, 3, 69, ReleaseMessage);
              UserArea6 := 1;
              SetuArea8 := 0;
            end;
            4: begin
              SetuArea8 := 1;
              UserArea6 := 0;
              LastKey := GetTermEng3(9, 4, 69, ReleaseBuffer);        { Check the keyboard input. }
              UserArea6 := 1;
              SetuArea8 := 0;
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      CloseWindow;
      LastKey := 0;
    end;


  begin
    if TermKeysGetTermKeys22(7) then begin
      ScrArea15 := longint(@WinPickUpdateWinPick16);
      UserArea62 := GetStrUtil13(UserArea62, pointer(656511));
      for CallArea4 := 1 to 8 do begin
        CnstArea71View[CallArea4] := GetStrUtil13(CnstArea71View[CallArea4], pointer(542323));
      end;
      { Save the screen for the dialogue. }
      OpenWindow(2, 4, char(46), char(17), UserArea26, UserArea28, 3, 1, UserArea27, ' Security ');
      UserArea76 := UserArea26;
      ProcessWindows(20, 1, 20, 12, ord(DialArea4));
      WriteAt(20, 0, ModeArea2);
      WriteAt(20, 13, ModeArea3);
      UserArea76 := UserArea28;
      TermKeysUpdateTermKeys16(2, 1, 'C', 'Configuration');
      TermKeysUpdateTermKeys16(2, 2, 'P', 'Phonebook');
      TermKeysUpdateTermKeys16(2, 3, 'O', 'Point system');
      TermKeysUpdateTermKeys16(2, 4, 'F', 'File manager');
      TermKeysUpdateTermKeys16(2, 5, 'S', 'Screen blanker');
      TermKeysUpdateTermKeys16(2, 6, 'M', 'Comm Parameters');
      TermKeysUpdateTermKeys16(2, 7, 'E', 'Security menu');
      TermKeysUpdateTermKeys16(2, 8, 'A', 'Fax manager');
      TermKeysUpdateTermKeys16(2, 9, 'N', 'Encrypt logfile');
      TermKeysUpdateTermKeys16(2, 10, 'R', 'Prevent shells');
      TermKeysUpdateTermKeys16(2, 11, 'H', 'Host password');
      UserArea76 := SetuArea17;
      for CallArea4 := 1 to 8 do begin
        WriteAt(22, ord(CallArea4Ch), TermKeysGetTermKeys28(CnstArea71View[CallArea4]));
      end;
      WriteAt(22, 10, YesNo(boolean(HostArea60)));
      WriteAt(22, 11, TermKeysGetTermKeys28(UserArea62));
      Value := 1;
      repeat
        PbFiArea2 := 'CPOFSMEANRHT';
        move(HostArea11, HostArea27, ord(PbFiArea2Ch));               { Copy the data to the destination. }
        UserArea76 := UserArea28;
        if UserArea18=#4 then begin
          TermKeysUpdateTermKeys16(2, 12, 'T', 'Network lock');
        end else begin
          WriteAt(2, 12, '-> Locked <-');
        end;
        PbFiArea2 := 'Administrator password to access ';
        HelpArea := PbFiArea2+'configuration menu (Alt-O)';
        HelpArea2 := PbFiArea2+'phonebook changes (Alt-D)';
        HelpArea3 := PbFiArea2+'point system (Alt-F7)';
        HelpArea4 := PbFiArea2+'file manager (Alt-F)';
        HelpArea5 := PbFiArea2+'screen blanker and any key is pressed';
        HelpArea6 := PbFiArea2+'Alt-P menu from terminal mode';
        HelpArea7 := PbFiArea2+'this menu';
        HelpArea8 := PbFiArea2+'fax manager (Alt-F12)';
        HelpArea9 := 'Create extra secondary encrypted logfile';
        HelpArea10 := 'Prevent calling of any external programs';
        HelpArea11 := 'Lock local keyboard in hostmode with password';
        HelpArea12 := 'Lock TERMINAT.EXE and keyfile to a path';
        SetHelpTopic('USERSSET.HLP', '^hSecurity^n');                 { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        if UserArea18<>#4 then begin
          CallArea4 := 11;
        end else begin
          CallArea4 := 12;
        end;
        LastKey := PickItem(1, ord(CallArea4Ch), Value, ord(ModeArea38), 1, 19, 1);
        if LastKey=13 then begin
          case Value of
            1..8: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else begin
                UserArea6 := 0;
                SetuArea8 := 1;
                repeat
                  { Check the keyboard input. }
                  LastKey := GetTermEng3(22, Value, 16, CnstArea71View[Value]);
                until (LastKey=27) or DialogsAllocBufferPassword(CnstArea71View[Value], 16, 1);
                WriteAt(22, Value, PadRight(TermKeysGetTermKeys28(CnstArea71View[Value]), 16));
                UserArea6 := 1;
                SetuArea8 := 0;
              end;
            end;
            9: begin
              UserCfgAssignFilePassword;
            end;
            10: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else begin
                UserArea76 := SetuArea17;
                ToggleYesNo(22, 10, HostArea60);
              end;
            end;
            11: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else begin
                UserArea6 := 0;
                SetuArea8 := 1;
                repeat
                  { Check the keyboard input. }
                  LastKey := GetTermEng3(22, Value, 8, UserArea62);
                until (LastKey=27) or DialogsAllocBufferPassword(UserArea62, 8, 1);
                WriteAt(22, Value, PadRight(TermKeysGetTermKeys28(UserArea62), 8));
                UserArea6 := 1;
                SetuArea8 := 0;
              end;
            end;
            12: begin
              UserCfgUpdateUserCfg15;
            end;
          end;
        end;
      until LastKey=27;                                               { Check the keyboard input. }
      CloseWindow;
      if (UserArea23<>0) and not ConfirmChoice('WARNING, configuration now protected are you sure ?', 0, 1) then begin
        UserArea23 := 0;
      end;
      for CallArea4 := 1 to 8 do begin
        CnstArea71View[CallArea4] := GetStrUtil13(CnstArea71View[CallArea4], pointer(542323));
      end;
      UserArea62 := GetStrUtil13(UserArea62, pointer(656511));
      ScrArea15 := longint(@RunTermEng8);
    end;
  end;


  { Call DaysToDate and GetDate. }
  procedure UserCfgUpdateUserCfg17;
  var
    Num: word;
    Num2: word;
    Num3: word;
    Num4: word;
    Num5: word;
    Num6: word;
    Temp7: TByteArray2;  { argument to GetDate }

  begin
    DaysToDate(UserArea48, Num3);
    if Num3<=10 then begin
      inc(Num3, 2000);
    end else begin
      inc(Num3, 1900);
    end;
    GetDate(Num5, Num4, Num6, Temp7);                                 { Read the system date. }
    dec(Num5, Num3);
    if (Num2>Num4) or (Num2=Num4) and (Num>Num6) then begin
      dec(Num5);
    end;
    WriteColourAt(15, 19, SetuArea17, ZeroPad(Num, 2)+DialArea38+MonthAbbrevView[Num2]+DialArea38+LongStr(Num3)+'  '+
  NumberField(Num5, 4)+
    ' years old ('+LongStr(DosUtil8GetDosUtil85-UserArea48)+' days)    ');
  end;


  { Dispatch on UserArea70 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure UserCfgUpdateUser(Arg12: byte);

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-27, 1, char(CentreCol+40), char(23), UserArea26, UserArea28, 3, 0, UserArea27, ' User profile '+
  LongStr(word(Arg12))+
    ' ');
    UserArea76 := UserArea26;
    if ExtPArea26=0 then begin
      WriteAt(0, 0, ModeArea2);
      WriteAt(0, 22, ModeArea3);
    end;
    ProcessWindows(14, 1, 14, 21, ord(DialArea4));
    WriteAt(14, 0, ModeArea2);
    WriteAt(0, 7, UserArea11+RepeatChar(ord(UserArea10), 66)+SmarArea3);
    WriteAt(14, 7, 'Á');
    WriteAt(0, 9, UserArea11+RepeatChar(ord(UserArea10), 66)+SmarArea3);
    WriteAt(14, 9, 'Â');
    WriteAt(14, 22, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'U', 'Username');
    TermKeysUpdateTermKeys16(2, 2, 'P', 'Password');
    TermKeysUpdateTermKeys16(2, 3, 'R', 'Program Pwd');
    TermKeysUpdateTermKeys16(2, 4, 'C', 'Comment');
    WriteAt(2, 8, 'IEMSI Profile (Interactive Elec. Mail Standard Id.)');
    TermKeysUpdateTermKeys16(2, 10, 'H', 'Handle');
    TermKeysUpdateTermKeys16(2, 11, 'Z', 'Zmodem 8k');
    TermKeysUpdateTermKeys16(2, 12, 'O', 'Hot-keys');
    TermKeysUpdateTermKeys16(2, 13, 'Q', 'Quiet');
    TermKeysUpdateTermKeys16(2, 14, 'G', 'Pausing');
    TermKeysUpdateTermKeys16(2, 15, 'E', 'Editor');
    TermKeysUpdateTermKeys16(2, 16, 'N', 'News');
    TermKeysUpdateTermKeys16(2, 17, 'M', 'New mail');
    TermKeysUpdateTermKeys16(2, 18, 'F', 'New files');
    TermKeysUpdateTermKeys16(2, 19, 'L', 'Screen Clr');
    TermKeysUpdateTermKeys16(2, 20, 'T', 'Auto chat');
    UserArea76 := SetuArea17;
    WriteAt(16, 1, CnstArea32View[ord(UserArea69)].a);
    WriteAt(16, 2, TermKeysGetTermKeys28(CnstArea72View[ord(UserArea69)].a));
    WriteAt(16, 3, TermKeysGetTermKeys28(CnstArea73View[ord(UserArea69)]));
    WriteAt(16, 4, CnstArea74View[ord(UserArea69)]);
    WriteAt(16, 10, CnstArea75View[ord(UserArea69)].a);
    WriteAt(16, 11, YesNo(boolean(UserArea48View[ord(UserArea69)].a)));
    WriteAt(16, 12, YesNo(CnstArea76View[ord(UserArea69)].a));
    WriteAt(16, 13, YesNo(PbSeArea355View[ord(UserArea69)].a));
    WriteAt(16, 14, YesNo(CnstArea77View[ord(UserArea69)].a));
    WriteAt(16, 15, YesNo(CnstArea78View[ord(UserArea69)].a));
    WriteAt(16, 16, YesNo(CnstArea79View[ord(UserArea69)].a));
    WriteAt(16, 17, YesNo(PbSeArea356View[ord(UserArea69)].a));
    WriteAt(16, 18, YesNo(CnstArea80View[ord(UserArea69)].a));
    WriteAt(16, 19, YesNo(CnstArea81View[ord(UserArea69)].a));
    WriteAt(16, 20, YesNo(boolean(CnstArea38View[ord(UserArea69)].a)));
    repeat
      PbFiArea2 := 'UPRAC'#0#0#0#0'HZOQGENMFLT';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      HelpArea := 'Name to use at autologon or IEMSI connections';
      HelpArea2 := 'Default password for user, if no password in phonebook, then this will be used';
      HelpArea3 := 'Password to ask when starting Terminate up for this user';
      HelpArea4 := 'Any kind of comment you would like to remember about this profile';
      HelpArea10 := 'Alias for IEMSI package';
      HelpArea11 := 'Use 8k zmodem if other system supports the ZAP in capabilities';
      HelpArea12 := 'Do you want to enable hotkeys, when you call a BBS';
      HelpArea13 := 'Yes=Disable online messages, No=Enable online messages';
      HelpArea14 := 'Enable/Disable More (Yes/No) prompts';
      HelpArea15 := 'Use fullscreen editor';
      HelpArea16 := 'See the news file at login';
      HelpArea17 := 'Look for new mail when logging in';
      HelpArea18 := 'Look for new files when logging in';
      HelpArea19 := 'Enable/Disable screen clearing codes to be send to you';
      HelpArea20 := 'Use the auto Fullscreen Chatter';
      SetuArea9 := 0;
      ProtArea7 := 0;
      ProtArea8 := 0;
      HostArea23 := 0;
      HostArea24 := 0;
      HostArea25 := 0;
      SetHelpTopic('USERSSET.HLP', '^hEdit user profiles^n');         { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      UserArea12 := PickItem(1, 20, UserArea70, ord(ModeArea38), 1, 13, 1);
      if UserArea12=13 then begin
        case UserArea70 of
          1: begin
            with PView(@CnstArea32View3[ord(UserArea69)].a)^ do begin
              LastKey := WinPickGetWinPick22(16, 1, SetuArea17, char(SetuArea18), 50, CnstArea32View[ord(UserArea69)].a,
  SetuArea);
              if CnstArea32View3[ord(UserArea69)].a<>0 then begin
                while pos(' ', FieldData)=1 do begin
                  delete(FieldData, 1, 1);                            { Remove characters from the string. }
                end;
                FieldData := TrimRight(FieldData);
                if ConfirmChoice('Select name style ?', 0, 1) then begin
                  FieldData := TrimLeft(TrimRight(FieldData));
                  PbFiArea2 := FieldData;
                  TermKeysUpdateSelect2(FieldData);
                  if FieldValue=0 then begin
                    FieldData := PbFiArea2;
                  end;
                  FieldData := TrimRight(WordAt(FieldData, 1)+' '+WordAt(FieldData, 2)+' '+WordAt(FieldData, 3)+' '+
    WordAt(FieldData, 4)+' '+WordAt(FieldData, 5)+' '+WordAt(FieldData, 6));
                end;
                { Display the text with its screen attribute. }
                WriteColourAt(16, 1, SetuArea17, PadRight(FieldData, 50));
              end;
            end;
          end;
          2: begin
            SetDialogsPassword(CnstArea72View[ord(UserArea69)].a);
            UserArea6 := 0;
            repeat
              LastKey := WinPickGetWinPick22(16, 2, SetuArea17, char(SetuArea18), 24, CnstArea72View[ord(UserArea69)].a,
  SetuArea);
            until (LastKey=27) or DialogsAllocBufferPassword(CnstArea72View[ord(UserArea69)].a, 24, 1);
            UserArea6 := 1;
            WriteAt(16, 2, TermKeysGetTermKeys28(CnstArea72View[ord(UserArea69)].a));
          end;
          3: begin
            SetDialogsPassword(CnstArea73View2[ord(UserArea69)].a);
            UserArea6 := 0;
            repeat
              { Check the keyboard input. }
              LastKey := GetTermEng3(16, 3, 24, CnstArea73View3[ord(UserArea69)].a);
            until (LastKey=27) or DialogsAllocBufferPassword(CnstArea73View2[ord(UserArea69)].a, 24, 1);
            UserArea6 := 1;
            WriteAt(16, 3, TermKeysGetTermKeys28(CnstArea73View[ord(UserArea69)]));
          end;
          4: begin
            LastKey := GetTermEng3(16, 4, 50, CnstArea74View2[ord(UserArea69)].a);
          end;
          10: begin
            LastKey := WinPickGetWinPick22(16, 10, SetuArea17, char(SetuArea18), 30, CnstArea75View[ord(UserArea69)].a,
  SetuArea);
          end;
          11: begin
            ToggleYesNo(16, 11, UserArea48View[ord(UserArea69)].a);
          end;
          12: begin
            ToggleYesNo(16, 12, CnstArea76View[ord(UserArea69)].a);
          end;
          13: begin
            ToggleYesNo(16, 13, PbSeArea355View[ord(UserArea69)].a);
          end;
          14: begin
            ToggleYesNo(16, 14, CnstArea77View[ord(UserArea69)].a);
          end;
          15: begin
            ToggleYesNo(16, 15, CnstArea78View[ord(UserArea69)].a);
          end;
          16: begin
            ToggleYesNo(16, 16, CnstArea79View[ord(UserArea69)].a);
          end;
          17: begin
            ToggleYesNo(16, 17, PbSeArea356View[ord(UserArea69)].a);
          end;
          18: begin
            ToggleYesNo(16, 18, CnstArea80View[ord(UserArea69)].a);
          end;
          19: begin
            ToggleYesNo(16, 19, CnstArea81View[ord(UserArea69)].a);
          end;
          20: begin
            ToggleYesNo(16, 20, CnstArea38View[ord(UserArea69)].a);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until UserArea12=27;
    UserArea12 := 0;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
    WriteColourAt(15, ord(UserArea69), SetuArea17, PadRight(CnstArea32View[ord(UserArea69)].a, 50));
    if CnstArea32View3[ord(UserArea69)].a<>0 then begin
      IemsArea13 := UserArea69;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea26, UserArea28, 3, 0, UserArea27, ' Users/IEMSI ');
  UserArea76 := UserArea26;
  ProcessWindows(12, 1, 12, 21, ord(DialArea4));
  WriteAt(12, 0, ModeArea2);
  WriteAt(12, 22, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 14, 'M', 'IEMSI');
  TermKeysUpdateTermKeys16(2, 15, 'I', 'Info time');
  TermKeysUpdateTermKeys16(2, 16, 'L', 'Location');
  TermKeysUpdateTermKeys16(2, 17, 'P', 'Phone #');
  TermKeysUpdateTermKeys16(2, 18, 'R', 'Prg. Pwd');
  TermKeysUpdateTermKeys16(2, 19, 'B', 'Birthday');
  TermKeysUpdateTermKeys16(2, 20, 'S', 'Security');
  WriteAt(15, 21, FileArea29+' Active user');
  for CallArea4 := 1 to 12 do begin
    { Display the text with its screen attribute. }
    WriteColourAt(2, ord(CallArea4Ch), UserArea28, 'User '+NumberField(CallArea4, 2));
    WriteColourAt(15, ord(CallArea4Ch), SetuArea17, CnstArea32View[CallArea4].a);
  end;
  ColourRect(8, 1, 8, 10, ord(ModeArea37));
  UserArea76 := SetuArea17;
  WriteAt(15, 14, OnOff(SessArea18));
  WriteAt(15, 15, LongStr(word(UserArea47)));
  WriteAt(15, 16, PbSeArea353);
  WriteAt(15, 17, PbSeArea354);
  WriteAt(15, 18, OnOff(boolean(UserArea22)));
  UserCfgUpdateUserCfg17;
  repeat
    PbFiArea2 := '1234567890'#0#0#0'MILPRBS';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    for CallArea4 := 1 to 12 do begin
      CnstArea27View[CallArea4] := 'ENTER to change user-profile to modify, SPACE to select active user';
    end;
    HelpArea14 := 'Enable/Disable IEMSI connections';
    HelpArea15 := 'How long to show IEMSI server info at logon in 1/10 sec, 0=Disable (Alt-F4)';
    HelpArea16 := 'Location that will be sent in IEMSI/EMSI package';
    HelpArea17 := 'Phone number that will be sent in IEMSI/EMSI package';
    HelpArea18 := 'Ask password at startup, All Prg.Pwd in users can be used';
    HelpArea19 := 'Your birthday, will be used in future IEMSI logins';
    HelpArea20 := 'Protect certain parts of Terminate with password';
    for CallArea4 := 1 to 12 do begin
      if ord(IemsArea13)=CallArea4 then begin
        { Display the text with its screen attribute. }
        WriteColourAt(13, ord(CallArea4Ch), ModeArea37, FileArea29);
      end else begin
        WriteColourAt(13, ord(CallArea4Ch), UserArea28, ' ');
      end;
    end;
    SetuArea9 := 0;
    TextArea := 0;
    ModeArea := 1;
    ModeArea35 := 32;
    SetHelpTopic('USERSSET.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    { Check the keyboard input. }
    LastKey := PickItem(1, 20, UserArea69, ord(ModeArea38), 1, 11, 1);
    if (LastKey=32) and (UserArea69<=#12) then begin
      if CnstArea32View3[ord(UserArea69)].a<>0 then begin
        IemsArea13 := UserArea69;
      end;
    end else if LastKey=13 then begin
      case UserArea69 of
        #1..#12: begin
          UserCfgUpdateUser(ord(UserArea69));
        end;
        #14: begin
          if StarArea12<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            UserArea76 := SetuArea17;
            ToggleOnOff(15, 14, SessArea18);
            SessArea12 := SessArea18;
          end;
        end;
        #15: begin
          UserArea12 := DrawWinPick3(15, 15, ord(SetuArea17), SetuArea18, 3, 100, UserArea47);
        end;
        #16: begin
          UserArea12 := WinPickGetWinPick22(15, 16, SetuArea17, char(SetuArea18), 40, PbSeArea353, SetuArea);
        end;
        #17: begin
          UserArea12 := WinPickGetWinPick22(15, 17, SetuArea17, char(SetuArea18), 40, PbSeArea354, [32..33, 35, 40..43,
  45..46, 48..57, 65..90, 97..122]);
        end;
        #18: begin
          UserArea76 := SetuArea17;
          ToggleOnOff(15, 18, UserArea22);
        end;
        #19: begin
          DialogsUpdateDigits(UserArea48, ' Birthday (when were you born) ');
          UserCfgUpdateUserCfg17;
        end;
        #20: begin
          UserCfgUpdateUserCfg16;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


{ Dispatch on UserArea63 and call OpenWindow, ProcessWindows. }
procedure UserCfgUpdateUserCfg20(var Arg9; var Arg10);

  { Dispatch on UserArea64 and call OpenWindow, WriteAt. }
  procedure UserCfgUpdateMenu;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea26, UserArea28, 3, 0, UserArea27, ' Colors ');
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Choose palette');
    WriteAt(2, 2, 'Information');
    WriteAt(2, 3, 'Information Bold');
    WriteAt(2, 4, 'Information High');
    WriteAt(2, 5, 'Status line');
    WriteAt(2, 6, 'Status line high');
    WriteAt(2, 7, 'Menus');
    WriteAt(2, 8, 'Menu line');
    WriteAt(2, 9, 'Menu head');
    WriteAt(2, 10, 'Menu text');
    WriteAt(2, 11, 'Menu text high');
    WriteAt(2, 12, 'Menu text bold');
    WriteAt(2, 13, 'Edit');
    WriteAt(2, 14, 'Menu bar');
    WriteAt(2, 15, 'Phonebook top/bottom');
    WriteAt(2, 16, 'Phonebook text');
    WriteAt(2, 17, 'Phone bar');
    WriteAt(2, 18, 'Help/sysinfo menu');
    WriteAt(2, 19, 'Help/sysinfo menu high');
    WriteAt(2, 20, 'Chat remote');
    WriteAt(2, 21, 'Chat local');
    WriteAt(31, 2, DgroArea274+RepeatChar(FrameBlanks, 14)+DgroArea275);
    WriteAt(31, 3, 'Terminating call');
    WriteAt(31, 4, 'INFORMATION');
    WriteAt(31, 5, ' Alt-Z for Help        '+DialArea4+' COM1:  2400ú8N1 FDX '+DialArea4);
    WriteAt(31, 6, 'DSRDTR CD rdsd ctsrtsri'+DialArea4+' COM1:  2400ú8N1 FDX '+DialArea4);
    WriteAt(31, 7, DgroArea271+RepeatChar(ord(UserArea10), 20)+DgroArea272);
    WriteAt(31, 8, RepeatChar(ord(UserArea10), 28));
    WriteAt(31, 9, ' Select color ');
    WriteAt(31, 10, 'Screen and colors');
    WriteAt(31, 11, 'Direct writes');
    WriteAt(31, 12, 'Filenames and paths');
    WriteAt(31, 13, 'SerWiz Comm');
    WriteAt(31, 14, 'Screen and colors');
    WriteAt(31, 15, 'Name');
    WriteAt(31, 16, 'DAN BBS line 1');
    WriteAt(31, 17, 'DAN BBS line 1');
    WriteAt(31, 18, 'Send files...PgUp');
    WriteAt(31, 19, 'Send files...PgUp');
    WriteAt(31, 20, 'How are you today');
    WriteAt(31, 21, 'I am fine, thanks');
    for CallArea4 := 2 to 21 do begin
      WriteAt(26, ord(CallArea4Ch), '-=>');
    end;
    repeat
      ColourRect(31, 2, 46, 2, ord(ProtArea10));
      ColourRect(31, 3, 46, 3, ord(NodeArea11));
      ColourRect(31, 4, 41, 4, ord(ScrArea17));
      ColourRect(31, 5, 76, 6, ord(EngArea50));
      ColourRect(41, 6, 44, 6, ProtArea11);
      ColourRect(31, 7, 52, 7, ord(UserArea26));
      ColourRect(31, 8, 58, 8, ord(ProtArea12));
      ColourRect(31, 9, 44, 9, ord(UserArea27));
      ColourRect(31, 10, 47, 10, ord(UserArea28));
      ColourRect(31, 11, 43, 11, ord(SetuArea17));
      ColourRect(31, 12, 49, 12, ord(UserArea28));
      PutCellAttr(31, 12, ModeArea37);
      ColourRect(31, 13, 43, 13, SetuArea18);
      ColourRect(31, 14, 47, 14, ord(ModeArea38));
      ColourRect(31, 15, 44, 15, ord(ProtArea13));
      ColourRect(31, 16, 44, 16, ord(ProtArea14));
      ColourRect(31, 17, 44, 17, ProtArea15);
      ColourRect(31, 18, 47, 19, ord(ProtArea16));
      ColourRect(44, 19, 47, 19, ord(ProtArea17));
      ColourRect(31, 20, 48, 20, ord(ProtArea18));
      ColourRect(31, 21, 48, 21, ord(ProtArea19));
      SetHelpTopic('SCRCOLOR.HLP', '^hColors^n');                     { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      FormatHelpListFiles(2);
      LastKey := PickItem(1, 21, UserArea64, ord(ModeArea38), 1, 24, 1);
      if LastKey=13 then begin
        byte(Arg10) := 0;
        word(Arg9) := 27;
        case UserArea64 of
          1: begin
            WinPickUpdateWinPick17;
            { Save the screen for the dialogue. }
            OpenWindow(CentreCol-37, 2, char(CentreCol-7), char(17), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Choose color palette ');
            for FileArea19 := chr(1) to chr(6) do begin
              WriteColourAt(2, ord(FileArea19), UserArea28, 'Color '+LongStr(word(ord(FileArea19))));
              PutCellAttr(8, ord(FileArea19), ModeArea37);
              CnstArea3View[ord(FileArea19)] := char(ord(FileArea19)+48);
            end;
            UserArea76 := UserArea28;
            WriteAt(2, 7, 'LCD/composite/black & white');
            WriteAt(2, 8, 'Monochrome');
            WriteAt(2, 9, 'Flashy');
            WriteAt(2, 10, 'Purple');
            ColourRect(2, 7, 2, 10, ord(ModeArea37));
            ModeArea27 := 76;
            UserArea13 := 77;
            ModeArea28 := 70;
            ModeArea29 := 80;
            for CallArea4 := 1 to 3 do begin
              { Display the text with its screen attribute. }
              WriteColourAt(2, CallArea4+10, UserArea28, 'Intense '+LongStr(CallArea4));
              PutCellAttr(CallArea4+1, CallArea4+10, ModeArea37);
            end;
            UserArea14 := 73;
            UserArea15 := 78;
            ModeArea30 := 84;
            WriteColourAt(2, 14, UserArea28, 'Blind palette');
            PutCellAttr(2, 14, ModeArea37);
            ModeArea31 := 66;
            SetHelpTopic('SCRCOLOR.HLP', '^hPalette^n');
            ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
            FormatHelpListFiles(3);
            { Check the keyboard input. }
            LastKey := PickItem(1, 14, UserArea65, ord(ModeArea38), 1, 0, 1);
            if LastKey=13 then begin
              if (StarArea12=1) and (UserArea65 in [2..6, 9..13]) then begin
                ShowDialogsConfiguration;
              end else begin
                ProtoMsgUpdateProtoMsg28(UserArea65);
              end;
            end;
            WindowsCallDos6(UserArea42);
            CloseWindow;
            WinPickUpdateWinPick18;
            if LastKey=27 then begin                                  { Check the keyboard input. }
              LastKey := 0;
            end else begin
              LastKey := 27;
            end;
            FormatHelpListFiles(2);
          end;
          2: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea10);
          end;
          3: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), NodeArea11);
          end;
          4: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ScrArea17);
          end;
          5: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), EngArea50);
          end;
          6: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea11);
          end;
          7: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), UserArea26);
          end;
          8: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea12);
          end;
          9: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), UserArea27);
          end;
          10: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), UserArea28);
          end;
          11: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), SetuArea17);
          end;
          12: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ModeArea37);
          end;
          13: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), SetuArea18);
          end;
          14: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ModeArea38);
          end;
          15: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea13);
          end;
          16: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea14);
          end;
          17: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea15);
          end;
          18: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea16);
          end;
          19: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea17);
          end;
          20: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea18);
          end;
          21: begin
            UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27), ProtArea19);
          end;
        end;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    EngArea37 := '^'+LongStr(word(ProtArea11));
    EngArea38 := '^'+LongStr(word(ord(EngArea50)));
    DgroArea263 := UserArea28;
    DgroArea264 := SetuArea17;
    DgroArea265 := ModeArea37;
    DgroArea266 := UserArea26;
    DgroArea267 := UserArea27;
    DgroArea268 := ModeArea38;
  end;


  { Read a block from ImpoArea12. }
  procedure UserCfgUpdateUserCfg19;
  var
    Temp8: TByteArray116;  { temp8 }
    Value3: byte;
    Value4: byte;
    Value5: byte;
    Value6: byte;
    Value7: byte;
    Temp9: TItems absolute Value6;
    Temp10: TItems absolute Value5;
    Temp11: TItems absolute Value4;

    { Write "SET MODEINFO=" and other text. }
    function UserCfgWriteClose: boolean;

    begin
      UserCfgWriteClose := false;
      FindFirst(SetuArea94+'SCANMODE.EXE', 32, PbSeArea408);          { Start the directory search. }
      if DosStatus<>0 then begin
        TermKeysUpdateTermKeys19('Need '+SetuArea94+'SCANMODE.EXE', 1);
      end else begin
        assign(PbFiArea18, 'RUNSCAN.BAT');
        rewrite(PbFiArea18);
        writeln(PbFiArea18, 'SET MODEINFO='+StarArea19);
        writeln(PbFiArea18, SetuArea94+'SCANMODE');
        writeln(PbFiArea18, 'SET MODEINFO=');
        close(PbFiArea18);
        if ioresult<>0 then begin                                     { Check the file operation. }
          TermKeysUpdateTransfer(3);
        end else begin
          UserCfgWriteClose := RunExternalProgram('', GetEnv('COMSPEC')+'/E:1024 /C RUNSCAN.BAT', 1, 1, 1);
        end;
        erase(PbFiArea18View);
        NodeArea8 := ioresult;
      end;
    end;


    { Read a block from ImpoArea12. }
    procedure UserCfgSetStart(Arg13: TStr40; Arg14: byte; Arg15: byte; Arg16: byte);
    var
      Temp12: TByteArray1;  { temp12 }
      Value8: byte absolute Temp12;

    begin
      { Save the screen for the dialogue. }
      OpenWindow(52, 2, char(70), char(Value7+3), UserArea26, UserArea28, 3, 1, UserArea27, Arg13);
      for CallArea4 := 1 to Value7 do begin
        WriteAt(2, ord(CallArea4Ch), 'Mode '+VideHelpGetVideHelp3(Temp9[CallArea4].a)+' '+NumberField(word(
  Temp10[CallArea4].a), 4)+
    'x'+LongStr(word(Temp11[CallArea4].a)));
      end;
      Value8 := 1;
      LastKey := PickItem(1, Value7, Value8, ord(ModeArea38), 1, 0, 0);
      if LastKey=13 then begin
        if Arg16<>0 then begin
          CnstArea37View[Arg14] := 'VGA '+NumberField(word(Temp10[Value8].a), 4)+'x'+LongStr(word(Temp11[Value8].a));
        end;
        CnstArea29View[Arg15] := Temp9[Value8].a;
        CnstArea29View[Arg15+1] := 0;
        CnstArea29View[Arg15+1+1] := 0;
        CnstArea29View[Arg15+3] := 0;
      end;
      CloseWindow;
    end;


  begin
    TermKeysUpdateTermKeys20('SCANMODE accesses your hardware directly, reboot if needed', 50, 1);
    if (TaskArea>0) and not ConfirmChoice('DANGER, running under multitasker, try anyway ?', 0, 0) then begin
      exit;
    end;
    FindFirst('MODEINFO.DAT', 32, PbSeArea408);                       { Start the directory search. }
    if (DosStatus<>0) or (NodeArea16<=1) then begin
      UserCfgWriteClose;
    end else if ConfirmChoice('MODEINFO.DAT already found, run SCANMODE again ?', 0, 0) then begin
      UserCfgWriteClose;
    end;
    FindFirst('MODEINFO.DAT', 32, PbSeArea408);
    if (DosStatus<>0) or (NodeArea16<=1) then begin
      TermKeysUpdateTermKeys19('No MODEINFO.DAT file', 1);
    end else begin
      assign(ImpoArea12, 'MODEINFO.DAT');                             { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      seek(ImpoArea12, 1);
      Value7 := 1;
      fillchar(Value6, 120, 0);
      Value6 := 3;
      Value5 := 80;
      Value4 := 25;
      while not eof(ImpoArea12) and (Value7<20) do begin
        inc(Value7);
        blockread(ImpoArea12, Temp9[Value7].a, 6);                    { Read the next block. }
      end;
      close(ImpoArea12);
      UserCfgSetStart(' Start ', 1, 1, 1);
      UserCfgSetStart(' Other ', 2, 5, 1);
      UserCfgSetStart(' Exit ', 3, 9, 1);
      UserCfgSetStart(' 132x25 ', 3, 13, 0);
      for UserArea12 := 0 to 3 do begin
        WriteColourAt(23, UserArea12+12, SetuArea17, PadRight(CnstArea37View[UserArea12+1], 20));
        for CallArea4 := 1 to 4 do begin
          if CnstArea29View[UserArea12*4+CallArea4]<>0 then begin
            WriteAt(CallArea4*5+52, UserArea12+12, VideHelpGetVideHelp2(CnstArea29View[UserArea12*4+CallArea4]));
          end;
        end;
      end;
    end;
  end;


  { Dispatch on Arg12. }
  function UserCfgGetUserCfg(Arg12: byte): TStr4;

  begin
    case Arg12 of
      0: begin
        UserCfgGetUserCfg := 'Off ';
      end;
      1: begin
        UserCfgGetUserCfg := 'Fast';
      end;
    else
      UserCfgGetUserCfg := 'Slow';
    end;
  end;


  { Dispatch on Arg12. }
  function UserCfgGetUserCfg2(Arg12: byte): TStr6;

  begin
    case Arg12 of
      0: begin
        UserCfgGetUserCfg2 := 'Auto  ';
      end;
      1: begin
        UserCfgGetUserCfg2 := '25    ';
      end;
      2: begin
        UserCfgGetUserCfg2 := '30    ';
      end;
      3: begin
        UserCfgGetUserCfg2 := '43/50 ';
      end;
      4: begin
        UserCfgGetUserCfg2 := 'Custom';
      end;
    end;
  end;


  { Dispatch on Arg12 and call OpenWindow, ProcessWindows. }
  function UserCfgGetScreen(Arg12: byte): TStr10;

  begin
    case Arg12 of
      0: begin
        UserCfgGetScreen := 'Yes       ';
      end;
      1: begin
        UserCfgGetScreen := 'Only menus';
      end;
      2: begin
        UserCfgGetScreen := 'No        ';
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+39), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Screen and colors ');
  UserArea76 := UserArea26;
  ProcessWindows(21, 1, 21, 20, ord(DialArea4));
  WriteAt(21, 0, ModeArea2);
  WriteAt(21, 21, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'C', 'Colors');
  TermKeysUpdateTermKeys16(2, 2, 'A', 'Auto palette');
  WriteAt(23, 2, 'Color      Mono');
  TermKeysUpdateTermKeys16(2, 3, 'W', 'Windows sound');
  TermKeysUpdateTermKeys16(2, 4, 'E', 'Exploding windows');
  TermKeysUpdateTermKeys16(2, 5, 'D', 'Direct writes');
  TermKeysUpdateTermKeys16(2, 6, 'S', 'Snow checking');
  TermKeysUpdateTermKeys16(2, 7, 'K', 'Screen blanker');
  WriteAt(30, 7, 'External blanker');
  TermKeysUpdateTermKeys16(2, 8, 'H', 'Show snakes');
  TermKeysUpdateTermKeys16(2, 9, 'G', 'VGA Fadeout');
  TermKeysUpdateTermKeys16(2, 10, 'L', 'Use SND files');
  TermKeysUpdateTermKeys16(2, 11, 'R', 'Screen size');
  WriteAt(58, 11, 'Ax   Bx   Cx   Dx');
  TermKeysUpdateTermKeys16(2, 12, 'M', UserArea11+UserArea10+'Start  mode');
  TermKeysUpdateTermKeys16(2, 13, 'O', UserArea11+UserArea10+'Other  mode');
  TermKeysUpdateTermKeys16(2, 14, 'T', UserArea11+UserArea10+'Exit   mode');
  TermKeysUpdateTermKeys16(2, 15, 'X', DgroArea273+UserArea10+'132x25 mode');
  TermKeysUpdateTermKeys16(2, 16, 'B', 'Big phonebook');
  TermKeysUpdateTermKeys16(2, 17, 'F', 'Force CP-850');
  TermKeysUpdateTermKeys16(2, 18, 'I', 'Find textmodes');
  TermKeysUpdateTermKeys16(2, 19, 'U', 'Use intensity');
  TermKeysUpdateTermKeys16(2, 20, 'Y', 'Only low ASCII');
  for CallArea4 := 0 to 3 do begin
    WriteAt(23, CallArea4+12, '                       Registers:');
  end;
  UserArea76 := SetuArea17;
  WriteAt(30, 2, LongStr(word(UserArea30)));
  WriteAt(40, 2, LongStr(word(UserArea29)));
  WriteAt(23, 3, OnOff(UserArea31));
  WriteAt(23, 4, UserCfgGetUserCfg(UserArea32));
  WriteAt(23, 5, UserCfgGetScreen(UserArea33));
  WriteAt(23, 6, OnOff(UserArea34));
  WriteAt(23, 7, LongStr(EngArea51));
  WriteAt(50, 7, UserArea36);
  WriteAt(23, 8, OnOff(boolean(UserArea35)));
  WriteAt(23, 9, OnOff(boolean(UserArea37)));
  WriteAt(23, 10, OnOff(boolean(UserArea38)));
  WriteAt(23, 11, UserCfgGetUserCfg2(UserArea39));
  for UserArea12 := 0 to 3 do begin
    WriteAt(23, UserArea12+12, CnstArea37View[UserArea12+1]);
    for CallArea4 := 1 to 4 do begin
      if CnstArea29View[UserArea12*4+CallArea4]<>0 then begin
        WriteAt(CallArea4*5+52, UserArea12+12, VideHelpGetVideHelp2(CnstArea29View[UserArea12*4+CallArea4]));
      end;
    end;
  end;
  WriteAt(23, 16, OnOff(boolean(UserArea40)));
  WriteAt(23, 17, OnOff(boolean(UserArea41)));
  WriteAt(23, 19, OnOff(boolean(UserArea42)));
  WriteAt(23, 20, OnOff(boolean(UserArea43)));
  repeat
    PbFiArea2 := 'CAWEDSKHGLRMOTXBFIUY';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('SCRCOLOR.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(1);
    LastKey := PickItem(1, 20, UserArea63, ord(ModeArea38), 1, 20, 1);
    if LastKey=13 then begin
      case UserArea63 of
        1: begin
          UserCfgUpdateMenu;
        end;
        2: begin
          if StarArea12=1 then begin
            ShowDialogsConfiguration;
          end else begin
            WinPArea12 := false;
            UserArea12 := DrawWinPick3(30, 2, ord(SetuArea17), SetuArea18, 2, 14, UserArea30);
            if UserArea12=13 then begin
              UserArea12 := DrawWinPick3(40, 2, ord(SetuArea17), SetuArea18, 2, 14, UserArea29);
            end;
            WinPArea12 := true;
          end;
        end;
        3: begin
          if StarArea12<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            ToggleOnOff(23, 3, UserArea31);
            EngArea4 := UserArea31;
          end;
        end;
        4: begin
          if StarArea12<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            inc(UserArea32);
            if UserArea32>2 then begin
              UserArea32 := 0;
            end;
            { Display the text with its screen attribute. }
            WriteColourAt(23, 4, SetuArea17, UserCfgGetUserCfg(UserArea32));
            DialArea3 := UserArea32<>0;
            if UserArea32=2 then begin
              UserArea7 := 4;
            end else begin
              UserArea7 := 1;
            end;
          end;
        end;
        5: begin
          inc(UserArea33);
          if UserArea33>2 then begin
            UserArea33 := 0;
          end;
          WriteAt(23, 5, UserCfgGetScreen(UserArea33));
          StartupUpdateStartup7;
        end;
        6: begin
          FidoArea18 := true;
          if not UserArea34 and (TaskArea=2) then begin
            FidoArea18 := ConfirmChoice('Not advised under OS/2, use anyway', 0, 0);
          end;
          if FidoArea18 then begin
            ToggleOnOff(23, 6, UserArea34);
          end;
          OpCrArea13 := UserArea34;
        end;
        7: begin
          UserArea12 := DrawWinPick4(23, 7, ord(SetuArea17), SetuArea18, 5, 65535, EngArea51);
          if UserArea12<>27 then begin
            GetTermEng3(50, 7, 25, UserArea36);
          end;
        end;
        8: begin
          ToggleOnOff(23, 8, UserArea35);
        end;
        9: begin
          ToggleOnOff(23, 9, UserArea37);
        end;
        10: begin
          ToggleOnOff(23, 10, UserArea38);
        end;
        11: begin
          inc(UserArea39);
          if UserArea39>4 then begin
            UserArea39 := 0;
          end;
          WriteAt(23, 11, UserCfgGetUserCfg2(UserArea39));
        end;
        12..15: begin
          GetTermEng3(23, UserArea63, 20, CnstArea37View[UserArea63-11]);
          if LastKey=13 then begin                                    { Check the keyboard input. }
            SetuArea8 := 1;
            WinPArea12 := false;
            LastKey := 13;
            for CallArea4 := 1 to 4 do begin
              if LastKey=13 then begin
                PbFiArea := word((UserArea63-12)*4)+CallArea4;
                PbFiArea2 := VideHelpGetVideHelp2(CnstArea29View[PbFiArea]);
                LastKey := WinPickGetWinPick22(CallArea4*5+52, UserArea63, SetuArea17, char(SetuArea18), 4, PbFiArea2,
  FileArea9);
                CnstArea29View[PbFiArea] := UppercaseVideHelp(PbFiArea2);
                if CnstArea29View[PbFiArea]=0 then begin
                  WriteAt(CallArea4*5+52, UserArea63, '    ');
                end else begin
                  WriteAt(CallArea4*5+52, UserArea63, VideHelpGetVideHelp2(CnstArea29View[PbFiArea]));
                end;
              end;
            end;
            SetuArea8 := 0;
            WinPArea12 := true;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
        16: begin
          ToggleOnOff(23, 16, UserArea40);
        end;
        17: begin
          ToggleOnOff(23, 17, UserArea41);
          if UserArea41<>0 then begin
            WindowsUpdateWindows47(850);
          end else begin
            WindowsUpdateWindows47(865);
          end;
        end;
        18: begin
          UserCfgUpdateUserCfg19;
        end;
        19: begin
          ToggleOnOff(23, 19, UserArea42);
          WindowsCallDos6(UserArea42);
        end;
        20: begin
          ToggleOnOff(23, 20, UserArea43);
          if UserArea43<>0 then begin
            ProtArea21 := chr(32);
            CallArea16 := chr(45);
            FileArea29 := chr(42);
            WindowsUpdateWindows47(100);
          end else begin
            ProtArea21 := chr(177);
            CallArea16 := chr(196);
            FileArea29 := chr(254);
            WindowsUpdateWindows48;
            if UserArea41<>0 then begin
              WindowsUpdateWindows47(850);
            end;
          end;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until (LastKey=27) or (byte(Arg10)=0);
  LastKey := 0;
  CloseWindow;
end;


{ Write "Select costfile". }
procedure ShowUserCfgFile;

  { Write "Select costfile". }
  procedure UserCfgSetConnect;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 6, char(CentreCol+38), char(16), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Keyword defaults ');
    UserArea76 := UserArea26;
    for CallArea4 := 1 to 9 do begin
      WriteAt(37, ord(CallArea4Ch), DialArea4);
    end;
    WriteAt(37, 0, ModeArea2);
    WriteAt(37, 10, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'Start costs       @START');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'Connect costs     @CONNECT');
    TermKeysUpdateTermKeys16(2, 3, 'M', 'Minimum charge    @MINIMUM');
    TermKeysUpdateTermKeys16(2, 4, 'A', 'Maximum           @MAXIMUM');
    TermKeysUpdateTermKeys16(2, 5, 'O', 'Connect seconds   @CONNECTSEC');
    TermKeysUpdateTermKeys16(2, 6, 'H', 'Charge second     @CHARGESECOND');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Start at once     @STARTATONCE');
    TermKeysUpdateTermKeys16(2, 8, 'P', 'Pay by period     @PAYBYPERIOD');
    TermKeysUpdateTermKeys16(2, 9, 'D', 'Discount rate     @DISCOUNT');
    UserArea76 := SetuArea17;
    WriteAt(39, 1, StrUtilDeleteText4(UserArea56));
    WriteAt(39, 2, StrUtilDeleteText4(PbSeArea376));
    WriteAt(39, 3, StrUtilDeleteText4(UserArea57));
    WriteAt(39, 4, StrUtilDeleteText4(DialArea46));
    WriteAt(39, 5, LongStr(word(UserArea58)));
    WriteAt(39, 6, LongStr(UserArea59));
    WriteAt(39, 7, OnOff(UserArea60));
    WriteAt(39, 8, LongStr(PbSeArea377));
    WriteAt(39, 9, LongStr(word(UserArea61)));
    repeat
      PbFiArea2 := 'SCMAOHTPD';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      FormatHelpListFiles(34);
      SetHelpTopic('COSTMANA.HLP', '');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 9, UserArea72, ord(ModeArea38), 1, 36, 1);
      if LastKey=13 then begin
        case UserArea72 of
          1: begin
            UserArea12 := DrawWinPick7(39, 1, ord(SetuArea17), SetuArea18, 8, pointer(99999999), UserArea56);
          end;
          2: begin
            UserArea12 := DrawWinPick7(39, 2, ord(SetuArea17), SetuArea18, 8, pointer(99999999), PbSeArea376);
          end;
          3: begin
            UserArea12 := DrawWinPick7(39, 3, ord(SetuArea17), SetuArea18, 8, pointer(99999999), UserArea57);
          end;
          4: begin
            UserArea12 := DrawWinPick7(39, 4, ord(SetuArea17), SetuArea18, 8, pointer(99999999), DialArea46);
          end;
          5: begin
            UserArea12 := DrawWinPick3(39, 5, ord(SetuArea17), SetuArea18, 3, 200, UserArea58);
          end;
          6: begin
            UserArea12 := DrawWinPick4(39, 6, ord(SetuArea17), SetuArea18, 4, 9999, UserArea59);
          end;
          7: begin
            ToggleOnOff(39, 7, UserArea60);
          end;
          8: begin
            UserArea12 := DrawWinPick4(39, 8, ord(SetuArea17), SetuArea18, 5, 65535, PbSeArea377);
          end;
          9: begin
            UserArea12 := DrawWinPick3(39, 9, ord(SetuArea17), SetuArea18, 3, 100, UserArea61);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


begin
  OpenWindow(CentreCol-30, 3, char(CentreCol+30), char(21), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Cost management ');
  UserArea76 := UserArea26;
  for CallArea4 := 1 to 17 do begin
    WriteAt(22, ord(CallArea4Ch), DialArea4);
  end;
  WriteAt(22, 0, ModeArea2);
  WriteAt(22, 18, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'C', 'Calculate costs');
  TermKeysUpdateTermKeys16(2, 2, '1', 'Cost file 1');
  TermKeysUpdateTermKeys16(2, 3, '2', 'Cost file 2');
  TermKeysUpdateTermKeys16(2, 4, '3', 'Cost file 3');
  TermKeysUpdateTermKeys16(2, 5, 'U', 'Currency string');
  TermKeysUpdateTermKeys16(2, 6, 'D', 'Decimalpoint');
  TermKeysUpdateTermKeys16(2, 7, 'O', 'Cost editor');
  TermKeysUpdateTermKeys16(2, 8, 'I', 'External editor');
  TermKeysUpdateTermKeys16(2, 9, 'S', 'Show at connect');
  TermKeysUpdateTermKeys16(2, 10, 'H', 'Show costs after');
  TermKeysUpdateTermKeys16(2, 11, 'W', 'Show in pointsystem');
  TermKeysUpdateTermKeys16(2, 12, 'F', 'Show when faxing');
  TermKeysUpdateTermKeys16(2, 13, 'X', 'Max costs per day');
  TermKeysUpdateTermKeys16(2, 14, 'R', '2. currency string');
  TermKeysUpdateTermKeys16(2, 15, 'Y', '2. currency calc.');
  TermKeysUpdateTermKeys16(2, 16, 'L', '2. calculator');
  TermKeysUpdateTermKeys16(2, 17, 'K', 'Keyword defaults');
  UserArea76 := SetuArea17;
  WriteAt(24, 1, OnOff(boolean(PbSeArea373)));
  WriteAt(24, 2, PbSeArea374);
  WriteAt(24, 3, UserArea49);
  WriteAt(24, 4, UserArea50);
  WriteAt(24, 5, CallArea17);
  WriteAt(24, 6, LongStr(word(PbSeArea375)));
  WriteAt(24, 9, OnOff(boolean(FaxCArea22)));
  WriteAt(24, 10, OnOff(boolean(FidoArea35)));
  WriteAt(24, 11, OnOff(boolean(UserArea51)));
  WriteAt(24, 12, OnOff(boolean(UserArea52)));
  WriteAt(24, 13, StrUtilDeleteText4(UserArea53));
  WriteAt(24, 14, UserArea54);
  WriteAt(24, 15, LongStr(UserArea55));
  repeat
    PbFiArea2 := 'C123UDOISHWFXRYLK';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    FormatHelpListFiles(33);
    SetHelpTopic('COSTMANA.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 17, UserArea71, ord(ModeArea38), 1, 21, 1);
    if LastKey=13 then begin
      case UserArea71 of
        1: begin
          ToggleOnOff(24, 1, PbSeArea373);
        end;
        2: begin
          UserArea12 := GetTermEng3(24, 2, 12, PbSeArea374);
        end;
        3: begin
          UserArea12 := GetTermEng3(24, 3, 12, UserArea49);
        end;
        4: begin
          UserArea12 := GetTermEng3(24, 4, 12, UserArea50);
        end;
        5: begin
          UserArea12 := GetTermEng3(24, 5, 5, CallArea17);
        end;
        6: begin
          UserArea12 := DrawWinPick3(24, 6, ord(SetuArea17), SetuArea18, 1, 4, PbSeArea375);
          WinPArea21 := PbSeArea375;
        end;
        7, 8: begin
          CallArea4 := ord(ShowDialogs2('Select costfile', PbSeArea374, UserArea49, UserArea50, 0, 1));
          if CallArea4>0 then begin
            if UserArea71=7 then begin
              if CnstArea82View[CallArea4].a<>0 then begin
                CostEditUpdateCostEdit19(ord(CallArea4Ch));
              end else begin
                TermKeysUpdateTermKeys19('No costfile defined', 1);
              end;
            end else begin
              if not TermKeysFindTermKeys(CnstArea82View2[CallArea4]) then begin
                { Associate the file with its DOS name. }
                assign(PbFiArea18, SetuArea94+CnstArea82View2[CallArea4]);
                CostEditWriteTime(PbFiArea18Value);
              end;
              if ReportDialogsEditor(SetuArea94+CnstArea82View2[CallArea4]) then begin
              end;
            end;
          end;
        end;
        9: begin
          ToggleOnOff(24, 9, FaxCArea22);
        end;
        10: begin
          ToggleOnOff(24, 10, FidoArea35);
        end;
        11: begin
          ToggleOnOff(24, 11, UserArea51);
        end;
        12: begin
          ToggleOnOff(24, 12, UserArea52);
        end;
        13: begin
          UserArea12 := DrawWinPick7(24, 13, ord(SetuArea17), SetuArea18, 8, pointer(99999999), UserArea53);
        end;
        14: begin
          UserArea12 := GetTermEng3(24, 14, 5, UserArea54);
        end;
        15: begin
          UserArea12 := DrawWinPick6(24, 15, ord(SetuArea17), SetuArea18, 6, pointer(999999), UserArea55);
        end;
        16: begin
          PbFiArea2 := '0';
          { Check the keyboard input. }
          LastKey := TermKeysGetTermKeys30(PbFiArea2, 'How much would you pay for 1000 '+UserArea54, 60, WinPArea);
          if LastKey<>65535 then begin
            CallArea5 := LeadingNumber(PbFiArea2);
            if pointer(CallArea5)<>nil then begin
              UserArea55 := 1000000 div CallArea5;
              WriteAt(24, 15, LongStr(UserArea55)+'     ');
            end;
          end;
        end;
        17: begin
          UserCfgSetConnect;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;

end.
