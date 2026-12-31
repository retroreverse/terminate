{ Host mode setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostCfg;
interface
uses Imports;
procedure HostCfgUpdateHostCfg3;
procedure HostCfgUpdateHostCfg5;
implementation

{ Dispatch on HostArea65 and call OpenWindow, ProcessWindows. }
procedure HostCfgUpdateHostCfg3;

  { Dispatch on Value and call WinPickUpdateWinPick17, OpenWindow. }
  procedure HostCfgUpdateUser;
  var
    Value: byte;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-25, 8, char(CentreCol+25), char(14), UserArea26, UserArea28, 3, 1, UserArea27,
  ' New user settings ');
    UserArea76 := UserArea26;
    ProcessWindows(18, 1, 18, 5, ord(DialArea4));
    WriteAt(18, 0, ModeArea2);
    WriteAt(18, 6, ModeArea3);
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'New users');
    WriteAt(2, 2, 'Security');
    WriteAt(2, 3, 'Time per day');
    WriteAt(2, 4, 'Expire days');
    TermKeysUpdateTermKeys16(2, 5, 'K', 'Skip questions');
    ColourRect(2, 1, 2, 4, ord(ModeArea37));
    UserArea76 := SetuArea17;
    WriteAt(20, 1, YesNo(boolean(HostArea28)));
    WriteAt(20, 2, ClearWrite(HostArea43));
    WriteAt(20, 3, LongStr(HostArea44));
    WriteAt(20, 4, LongStr(HostArea45));
    WriteAt(20, 5, YesNo(boolean(HostArea64)));
    Value := 1;
    SetHelpTopic('HOSTSETT.HLP', '^hNew user^n');                     { Select help for this screen. }
    repeat
      PbFiArea2 := 'NSTEK';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Allow new users to login and create an account';
      HelpArea2 := 'Which security to give new users';
      HelpArea3 := 'How many minutes should new users be allowed to stay online';
      HelpArea4 := 'How many days to give new users before their account expire';
      HelpArea5 := 'Skip initial questions except name and password';
      { Check the keyboard input. }
      LastKey := PickItem(1, 5, Value, ord(ModeArea38), 1, 17, 1);
      if LastKey=13 then begin
        case Value of
          1: begin
            ToggleYesNo(20, 1, HostArea28);
          end;
          2: begin
            HostUserUpdateHostUser8(HostArea43);
            WriteAt(20, 2, PadRight(ClearWrite(HostArea43), 20));
            if HostArea43='S' then begin
              TermKeysUpdateTermKeys19('WARNING, supervisor security gives full access', 1);
            end;
          end;
          3: begin
            { Check the keyboard input. }
            LastKey := DrawWinPick4(20, 3, ord(SetuArea17), SetuArea18, 4, 1440, HostArea44);
          end;
          4: begin
            LastKey := DrawWinPick4(20, 4, ord(SetuArea17), SetuArea18, 4, 3650, HostArea45);
          end;
          5: begin
            ToggleYesNo(20, 5, HostArea64);
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on HostArea42. }
  function HostCfgGetUser: TStr30;

  begin
    case HostArea42 of
      0: begin
        HostCfgGetUser := 'Nothing, only inform';
      end;
      1: begin
        HostCfgGetUser := 'Change to normal security';
      end;
      2: begin
        HostCfgGetUser := 'Change to new user defaults';
      end;
      3: begin
        HostCfgGetUser := 'Delete user and hangup';
      end;
    end;
  end;


  { Dispatch on HostArea76 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure HostCfgUpdateMenu2;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 4, char(CentreCol+38), char(21), UserArea26, UserArea28, 3, 1, UserArea27,
  ' User external ');
    UserArea76 := UserArea26;
    WriteAt(15, 0, ModeArea2);
    WriteAt(15, 17, ModeArea3);
    ProcessWindows(15, 1, 15, 16, ord(DialArea4));
    WriteAt(15, 8, 'Ã'+RepeatChar(ord(UserArea10), 60)+'´');
    WriteAt(15, 13, 'Ã'+RepeatChar(ord(UserArea10), 60)+'´');
    WriteAt(26, 0, ModeArea2);
    WriteAt(26, 8, 'Á');
    ProcessWindows(26, 1, 26, 7, ord(DialArea4));
    for CallArea4 := 1 to 3 do begin
      { Display the text with its screen attribute. }
      WriteColourAt(2, ord(CallArea4Ch), UserArea28, 'All users');
    end;
    WriteColourAt(2, 4, UserArea28, ClearWrite(char(80)));
    WriteColourAt(2, 5, UserArea28, ClearWrite(char(67)));
    for CallArea4 := 6 to 7 do begin
      WriteColourAt(2, ord(CallArea4Ch), UserArea28, ClearWrite(char(83)));
    end;
    TermKeysUpdateTermKeys16(2, 9, 'N', 'News file');
    TermKeysUpdateTermKeys16(2, 10, 'P', 'Public menu');
    TermKeysUpdateTermKeys16(2, 11, 'M', 'Main menu');
    TermKeysUpdateTermKeys16(2, 12, 'D', 'Door files');
    WriteAt(18, 14, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
    WriteAt(18, 15, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
    WriteAt(18, 16, 'Run PreScription script: @SCRIPT scriptfile     !G=Ansi');
    UserArea76 := SetuArea17;
    WriteAt(17, 1, HostArea99);
    WriteAt(28, 1, HostArea100);
    for CallArea4 := 1 to 6 do begin
      WriteAt(17, CallArea4+1, CnstArea48View[CallArea4].a);
      WriteAt(28, CallArea4+1, CnstArea83View[CallArea4]);
    end;
    WriteAt(17, 9, HostArea77);
    WriteAt(17, 10, HostArea78);
    WriteAt(17, 11, HostArea79);
    WriteAt(17, 12, YesNo(boolean(HostArea63)));
    repeat
      SetHelpTopic('HOSTSETT.HLP', '^hUser external^n');              { Select help for this screen. }
      PbFiArea2 := #0#0#0#0#0#0#0'NPMD';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      for CallArea4 := 1 to 3 do begin
        CnstArea27View[CallArea4] := 'Utility that all users have access to';
      end;
      HelpArea4 := 'Utility that privileges, co-sysops and supervisors have access to';
      HelpArea5 := 'Utility that co-sysops and supervisors have access to';
      for CallArea4 := 6 to 7 do begin
        CnstArea27View[CallArea4] := 'Utility that ONLY supervisors have access to';
      end;
      HelpArea9 := 'Utility or program to run before showing news file    (&MENU = Show ANS/ASC)';
      HelpArea10 := 'Utility or program to run before entering public menu (&MENU = Show ANS/ASC)';
      HelpArea11 := 'Utility or program to run before entering main menu   (&MENU = Show ANS/ASC)';
      HelpArea12 := 'Create DOOR.SYS and DORINFO1.DEF when calling external programs';
      SetuArea9 := 0;
      HostArea24 := 0;
      { Check the keyboard input. }
      LastKey := PickItem(1, 12, HostArea76, ord(ModeArea38), 1, 14, 1);
      if LastKey=13 then begin
        case HostArea76 of
          1: begin
            UserArea12 := GetTermEng3(17, HostArea76, 8, HostArea99);
            if UserArea12=13 then begin
              UserArea12 := GetTermEng3(28, HostArea76, 44, HostArea100View);
            end;
          end;
          2..7: begin
            UserArea12 := GetTermEng3(17, HostArea76, 8, CnstArea48View[HostArea76-1].a);
            if UserArea12=13 then begin
              UserArea12 := GetTermEng3(28, HostArea76, 44, CnstArea83View2[HostArea76-1].a);
            end;
          end;
          9: begin
            GetTermEng3(17, HostArea76, 44, HostArea77View);
          end;
          10: begin
            GetTermEng3(17, HostArea76, 44, HostArea78View);
          end;
          11: begin
            GetTermEng3(17, HostArea76, 44, HostArea79View);
          end;
          12: begin
            ToggleYesNo(17, 12, HostArea63);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on HostArea81 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure HostCfgUpdateReceive;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 8, char(CentreCol+39), char(16), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Fax host settings ');
    UserArea76 := UserArea26;
    ProcessWindows(17, 1, 17, 7, ord(DialArea4));
    WriteAt(17, 0, ModeArea2);
    WriteAt(17, 8, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'F', 'Fax receive');
    TermKeysUpdateTermKeys16(2, 2, 'X', 'Fax init');
    TermKeysUpdateTermKeys16(2, 3, 'N', 'Fax answer');
    TermKeysUpdateTermKeys16(2, 4, 'L', 'Fax internal');
    TermKeysUpdateTermKeys16(2, 5, 'M', 'Fax command');
    TermKeysUpdateTermKeys16(2, 6, 'A', 'Fax init 2');
    TermKeysUpdateTermKeys16(2, 7, '1', 'Fax 19200');
    UserArea76 := SetuArea17;
    WriteAt(19, 1, YesNo(boolean(HostArea37)));
    WriteAt(19, 2, HostArea38);
    WriteAt(19, 3, HostArea39);
    WriteAt(19, 4, YesNo(boolean(HostArea40)));
    WriteAt(19, 5, HostArea41);
    WriteAt(19, 6, HostArea102);
    WriteAt(19, 7, YesNo(boolean(HostArea103)));
    SetHelpTopic('HOSTSETT.HLP', '');                                 { Select help for this screen. }
    repeat
      PbFiArea2 := 'FXNLMA1';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Allow fax receive in hostmode';
      HelpArea2 := 'Send this string to modem after the Host init string';
      HelpArea3 := 'When this string detected, internal or external fax receive program starts';
      HelpArea4 := 'Use the internal fax receive in Terminate or the external program on next line';
      HelpArea5 := 'Command to start an EXTERNAL fax-receive program';
      HelpArea6 := 'Init string to send after all fax initialisation have been done';
      HelpArea7 := 'Change baudrate down to 19200 when receiving fax';
      { Check the keyboard input. }
      LastKey := PickItem(1, 7, HostArea81, ord(ModeArea38), 1, 16, 1);
      if LastKey=13 then begin
        case HostArea81 of
          1: begin
            ToggleYesNo(19, 1, HostArea37);
          end;
          2: begin
            if ConfirmChoice('Select from list', 0, 1) then begin
              FaxSetupUpdateFaxSetup3(PbFiArea2);
              if LastKey=13 then begin
                HostArea38 := copy(PbFiArea2, 1, 58);                 { Extract the required part of the string. }
              end;
              WriteAt(19, 2, PadRight(HostArea38, 57));
            end else begin
              UserArea12 := GetTermEng3(19, 2, 57, HostArea38);
            end;
          end;
          3: begin
            UserArea12 := GetTermEng3(19, 3, 57, HostArea39View);
          end;
          4: begin
            ToggleYesNo(19, 4, HostArea40);
            if HostArea40<>0 then begin
              TermKeysUpdateTermKeys19('This function will not work with all modems', 1);
              TermKeysUpdateTermKeys19('If you experience difficulties please try BGFAX', 1);
            end;
          end;
          5: begin
            UserArea12 := GetTermEng3(19, 5, 50, HostArea41);
          end;
          6: begin
            UserArea12 := GetTermEng3(19, 6, 57, HostArea102View);
          end;
          7: begin
            ToggleYesNo(19, 7, HostArea103);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on HostArea89 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure HostCfgUpdateString;
  var
    Temp: TByteArray1;  { temp }

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 4, char(CentreCol+39), char(21), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Device settings ');
    UserArea76 := UserArea26;
    ProcessWindows(17, 1, 17, 16, ord(DialArea4));
    WriteAt(17, 0, ModeArea2);
    WriteAt(17, 17, ModeArea3);
    WriteAt(0, 7, 'Ã'+RepeatChar(ord(UserArea10), 76)+'´');
    WriteAt(17, 7, 'Å');
    WriteAt(0, 10, 'Ã'+RepeatChar(ord(UserArea10), 76)+'´');
    WriteAt(17, 10, 'Å');
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'D', 'Device 1');
    TermKeysUpdateTermKeys16(2, 2, 'I', 'Init string');
    TermKeysUpdateTermKeys16(2, 3, 'R', 'Ring string');
    TermKeysUpdateTermKeys16(2, 4, 'N', 'Ring count');
    TermKeysUpdateTermKeys16(2, 5, 'A', 'Answer string');
    TermKeysUpdateTermKeys16(2, 6, 'O', 'Answer timeout');
    TermKeysUpdateTermKeys16(2, 8, 'U', 'Use device 2');
    TermKeysUpdateTermKeys16(2, 9, 'W', 'Ring wait');
    TermKeysUpdateTermKeys16(2, 11, 'E', 'Device 2');
    TermKeysUpdateTermKeys16(2, 12, 'G', 'Init string');
    TermKeysUpdateTermKeys16(2, 13, 'S', 'Ring string');
    TermKeysUpdateTermKeys16(2, 14, 'C', 'Ring count');
    TermKeysUpdateTermKeys16(2, 15, 'T', 'Answer string');
    TermKeysUpdateTermKeys16(2, 16, 'M', 'Answer timeout');
    UserArea76 := SetuArea17;
    WriteAt(19, 1, DeviDialGetError(HostArea62));
    WriteAt(19, 2, HostArea30);
    WriteAt(19, 3, ModeArea44);
    WriteAt(19, 4, LongStr(word(HostArea35)));
    WriteAt(19, 5, ModeArea46);
    WriteAt(19, 6, LongStr(word(HostArea85)));
    WriteAt(19, 8, YesNo(boolean(HostArea82)));
    WriteAt(19, 9, LongStr(HostArea84));
    WriteAt(19, 11, DeviDialGetError(ord(HostArea83)));
    WriteAt(19, 12, HostArea88);
    WriteAt(19, 13, HostArea98);
    WriteAt(19, 14, LongStr(word(HostArea86)));
    WriteAt(19, 15, HostArea96);
    WriteAt(19, 16, LongStr(word(HostArea87)));
    SetHelpTopic('HOSTSETT.HLP', '^hDevice setup^n');                 { Select help for this screen. }
    repeat
      PbFiArea2 := 'DIRNAO'#0'UW'#0'EGSCTM';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Which device to use for the host mode';
      HelpArea2 := 'Init string for device (Default: ATS0=0H0^M)';
      HelpArea3 := 'String device sends to be considered as an incoming call';
      HelpArea4 := 'How many rings before answering';
      HelpArea5 := 'String to send the device to answer call (Default: ~ATA^M)';
      HelpArea6 := 'How many seconds to allow connect';
      HelpArea8 := 'Monitor a second device in the hostmode';
      HelpArea9 := 'Time in 1/100 seconds to wait for RING before changing device';
      HelpArea11 := 'Select second device for hostmode';
      HelpArea12 := HelpArea2;
      HelpArea13 := HelpArea3;
      HelpArea14 := HelpArea4;
      HelpArea15 := HelpArea5;
      HelpArea16 := HelpArea6;
      SetuArea9 := 0;
      HostArea23 := 0;
      ModeArea16 := 0;
      { Check the keyboard input. }
      LastKey := PickItem(1, 16, HostArea89, ord(ModeArea38), 1, 16, 1);
      if LastKey=13 then begin
        case HostArea89 of
          1: begin
            ShowDialogsDevice(50, HostArea62);
            WriteColourAt(19, 1, SetuArea17, DeviDialGetError(HostArea62));
          end;
          2: begin
            UserArea12 := GetTermEng3(19, 2, 57, HostArea30);
          end;
          3: begin
            UserArea12 := GetTermEng3(19, 3, 20, ModeArea44);
          end;
          4: begin
            UserArea12 := DrawWinPick3(19, 4, ord(SetuArea17), SetuArea18, 3, 100, HostArea35);
          end;
          5: begin
            UserArea12 := GetTermEng3(19, 5, 20, ModeArea46);
          end;
          6: begin
            UserArea12 := DrawWinPick3(19, 6, ord(SetuArea17), SetuArea18, 3, 255, HostArea85);
          end;
          8: begin
            ToggleYesNo(19, 8, HostArea82);
          end;
          9: begin
            UserArea12 := DrawWinPick4(19, 9, ord(SetuArea17), SetuArea18, 4, 9999, HostArea84);
          end;
          11: begin
            ShowDialogsDevice(50, HostArea83);
            { Display the text with its screen attribute. }
            WriteColourAt(19, 11, SetuArea17, DeviDialGetError(ord(HostArea83)));
          end;
          12: begin
            UserArea12 := GetTermEng3(19, 12, 57, HostArea88);
          end;
          13: begin
            UserArea12 := GetTermEng3(19, 13, 20, HostArea98);
          end;
          14: begin
            UserArea12 := DrawWinPick3(19, 14, ord(SetuArea17), SetuArea18, 3, 255, HostArea86);
          end;
          15: begin
            UserArea12 := GetTermEng3(19, 15, 20, HostArea96);
          end;
          16: begin
            UserArea12 := DrawWinPick3(19, 16, ord(SetuArea17), SetuArea18, 3, 255, HostArea87);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on HostArea90 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure HostCfgUpdateFile;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 6, char(CentreCol+38), char(13), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Mailer Configuration ');
    UserArea76 := UserArea26;
    ProcessWindows(23, 1, 23, 6, ord(DialArea4));
    WriteAt(23, 0, ModeArea2);
    WriteAt(23, 7, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'M', 'Mailer enabled');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Request file');
    TermKeysUpdateTermKeys16(2, 3, 'P', 'Password file');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Secure inbound');
    TermKeysUpdateTermKeys16(2, 5, 'N', 'Event file');
    TermKeysUpdateTermKeys16(2, 6, 'A', 'After Receive');
    UserArea76 := SetuArea17;
    WriteAt(25, 1, YesNo(boolean(HostArea71)));
    WriteAt(25, 2, HostArea72);
    WriteAt(25, 3, HostArea52);
    WriteAt(25, 4, HostArea73);
    WriteAt(25, 5, HostArea95);
    WriteAt(25, 6, HostArea101);
    repeat
      PbFiArea2 := 'MRPSNA';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('HOSTSETT.HLP', '');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Check for mail calls and answer if needed';
      HelpArea2 := 'This file describes which files and directories you allow requests from';
      HelpArea3 := 'Password file to ensure that systems get the right mail';
      HelpArea4 := 'Alternativ path for incoming mail/files that has no password defined';
      HelpArea5 := 'Filename of event file, do not include extension';
      HelpArea6 := 'Program to run after receive, before transfering waiting files';
      ModeArea := 1;
      { Check the keyboard input. }
      LastKey := PickItem(1, 6, HostArea90, ord(ModeArea38), 1, 22, 1);
      SetuArea8 := 1;
      if LastKey=13 then begin
        case HostArea90 of
          1: begin
            ToggleYesNo(25, 1, HostArea71);
          end;
          2: begin
            GetTermEng3(25, 2, 12, HostArea72);
            if (HostArea72Value<>0) and ConfirmChoice('Edit file', 0, 0) then begin
              ReportDialogsEditor(HostArea29+HostArea72);
            end;
          end;
          3: begin
            GetTermEng3(25, 3, 12, HostArea52);
            if (HostArea52Value<>0) and ConfirmChoice('Edit file', 0, 0) then begin
              ReportDialogsEditor(HostArea29+HostArea52);
            end;
          end;
          4: begin
            repeat
              UserArea12 := WinPickGetWinPick22(25, 4, SetuArea17, char(SetuArea18), 45, HostArea73, SetuArea-SetuArea2);
              HostArea73 := ApmiApmoGetApmiApmo9(TrimChars(HostArea73, [32]));
              WriteAt(25, 4, PadRight(HostArea73, 47));
            until TermScrFindDirectory(HostArea73);
          end;
          5: begin
            SetuArea8 := 1;
            UserArea12 := WinPickGetWinPick22(25, 5, SetuArea17, char(SetuArea18), 16, HostArea95, [45, 48..57, 65..90,
  95, 97..122]);
            SetuArea8 := 0;
          end;
          6: begin
            UserArea12 := GetTermEng3(25, 6, 46, HostArea101View);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    SetuArea8 := 0;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on HostArea61. }
  function GetMenu: TStr30;

  begin
    case HostArea61 of
      0: begin
        GetMenu := 'Not shown at startup  ';
      end;
      1: begin
        GetMenu := 'Startup in public menu';
      end;
      2: begin
        GetMenu := 'Only allow public menu';
      end;
    end;
  end;


  { Dispatch on HostArea80 and call OpenWindow, ProcessWindows. }
  function GetHost: TStr30;

  begin
    case HostArea80 of
      0: begin
        GetHost := 'Internal only    ';
      end;
      1: begin
        GetHost := 'External only    ';
      end;
      2: begin
        GetHost := 'Internal/External';
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+39), char(21), UserArea26, UserArea28, 3, 1, UserArea27, ' Host settings ');
  UserArea76 := UserArea26;
  ProcessWindows(17, 1, 17, 16, ord(DialArea4));
  WriteAt(17, 0, ModeArea2);
  WriteAt(17, 17, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'D', 'Device setup');
  TermKeysUpdateTermKeys16(2, 2, 'H', 'Host path');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Send path');
  TermKeysUpdateTermKeys16(2, 4, 'R', 'Receive path');
  TermKeysUpdateTermKeys16(2, 5, 'M', 'Mailer setup');
  TermKeysUpdateTermKeys16(2, 6, 'F', 'Fax settings');
  TermKeysUpdateTermKeys16(2, 7, 'E', 'Enable IEMSI');
  TermKeysUpdateTermKeys16(2, 8, 'C', 'Callback wait');
  TermKeysUpdateTermKeys16(2, 9, 'W', 'Allow sound');
  TermKeysUpdateTermKeys16(2, 10, 'T', 'Shut down pwd');
  TermKeysUpdateTermKeys16(2, 11, 'N', 'New user');
  TermKeysUpdateTermKeys16(2, 12, 'P', 'Public control');
  TermKeysUpdateTermKeys16(2, 13, 'X', 'Expire');
  TermKeysUpdateTermKeys16(2, 14, 'U', 'User external');
  TermKeysUpdateTermKeys16(2, 15, 'O', 'Host-protocols');
  TermKeysUpdateTermKeys16(2, 16, 'A', 'After user');
  UserArea76 := SetuArea17;
  WriteAt(19, 2, HostArea29);
  WriteAt(19, 3, HostArea31);
  WriteAt(19, 4, HostArea32);
  WriteAt(19, 7, YesNo(boolean(HostArea97)));
  WriteAt(19, 8, LongStr(word(HostArea36)));
  WriteAt(19, 9, YesNo(boolean(HostArea34)));
  WriteAt(19, 10, TermKeysGetTermKeys28(HostArea33));
  WriteAt(19, 12, GetMenu);
  WriteAt(19, 13, HostCfgGetUser);
  WriteAt(19, 15, GetHost);
  WriteAt(19, 16, HostArea46);
  repeat
    PbFiArea2 := 'DHSRMFECWTNPXUOA';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('HOSTSETT.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(28);
    LastKey := PickItem(1, 16, HostArea65, ord(ModeArea38), 1, 16, 1);
    if LastKey=13 then begin
      case HostArea65 of
        1: begin
          HostCfgUpdateString;
        end;
        2: begin
          repeat
            SetuArea8 := 1;
            UserArea12 := WinPickGetWinPick22(19, 2, SetuArea17, char(SetuArea18), 45, HostArea29, SetuArea-SetuArea2);
            SetuArea8 := 0;
            HostArea29 := ApmiApmoGetApmiApmo9(TrimChars(HostArea29, [32]));
            WriteAt(19, 2, PadRight(HostArea29, 47));
          until TermScrFindDirectory(HostArea29);
        end;
        3: begin
          repeat
            SetuArea8 := 1;
            UserArea12 := WinPickGetWinPick22(19, 3, SetuArea17, char(SetuArea18), 45, HostArea31, SetuArea-SetuArea2);
            SetuArea8 := 0;
            HostArea31 := ApmiApmoGetApmiApmo9(TrimChars(HostArea31, [32]));
            WriteAt(19, 3, PadRight(HostArea31, 47));
          until TermScrFindDirectory(HostArea31);
        end;
        4: begin
          repeat
            SetuArea8 := 1;
            UserArea12 := WinPickGetWinPick22(19, 4, SetuArea17, char(SetuArea18), 45, HostArea32, SetuArea-SetuArea2);
            SetuArea8 := 0;
            HostArea32 := ApmiApmoGetApmiApmo9(TrimChars(HostArea32, [32]));
            WriteAt(19, 4, PadRight(HostArea32, 47));
          until TermScrFindDirectory(HostArea32);
        end;
        5: begin
          HostCfgUpdateFile;
        end;
        6: begin
          HostCfgUpdateReceive;
        end;
        7: begin
          ToggleYesNo(19, 7, HostArea97);
        end;
        8: begin
          UserArea12 := DrawWinPick3(19, 8, ord(SetuArea17), SetuArea18, 3, 255, HostArea36);
        end;
        9: begin
          ToggleYesNo(19, 9, HostArea34);
        end;
        10: begin
          SetDialogsPassword(HostArea33);
          HostArea33 := HostArea33;
          SetuArea8 := 1;
          UserArea6 := 0;
          repeat
            { Check the keyboard input. }
            LastKey := WinPickGetWinPick22(19, 10, SetuArea17, char(SetuArea18), 24, HostArea33, SetuArea);
          until (LastKey=27) or DialogsAllocBufferPassword(HostArea33, 24, 1);
          UserArea6 := 1;
          SetuArea8 := 0;
          WriteAt(19, 10, TermKeysGetTermKeys28(HostArea33));
        end;
        11: begin
          HostCfgUpdateUser;
        end;
        12: begin
          inc(HostArea61);
          if HostArea61>2 then begin
            HostArea61 := 0;
          end;
          WriteAt(19, 12, GetMenu);
        end;
        13: begin
          inc(HostArea42);
          if HostArea42>3 then begin
            HostArea42 := 0;
          end;
          { Display the text with its screen attribute. }
          WriteColourAt(19, 13, SetuArea17, PadRight(HostCfgGetUser, 30));
        end;
        14: begin
          HostCfgUpdateMenu2;
        end;
        15: begin
          inc(HostArea80);
          if HostArea80>2 then begin
            HostArea80 := 0;
          end;
          WriteAt(19, 15, GetHost);
        end;
        16: begin
          UserArea12 := GetTermEng3(19, 16, 46, HostArea46View);
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
  LastKey := 0;
end;


{ Dispatch on HostArea68 and call OpenWindow, ProcessWindows. }
procedure HostCfgUpdateHostCfg5;

  { Dispatch on Value and call OpenWindow, LongStr. }
  procedure HostCfgUpdateSetup(Arg12: byte);
  var
    Value: byte;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-28, 9, char(CentreCol+22), char(18), UserArea26, UserArea28, 3, 1, UserArea27, ' Boss setup '+
  LongStr(word(Arg12))+' ');
    UserArea76 := UserArea26;
    ProcessWindows(16, 1, 16, 8, ord(DialArea4));
    WriteAt(16, 0, ModeArea2);
    WriteAt(16, 9, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'B', 'Boss comment');
    TermKeysUpdateTermKeys16(2, 2, 'O', 'Boss phone');
    TermKeysUpdateTermKeys16(2, 3, 'S', 'Boss device');
    TermKeysUpdateTermKeys16(2, 4, 'P', 'Boss prefix');
    TermKeysUpdateTermKeys16(2, 5, 'A', 'Boss password');
    TermKeysUpdateTermKeys16(2, 6, 'Y', 'Boss synch');
    TermKeysUpdateTermKeys16(2, 7, 'U', 'Boss autodial');
    TermKeysUpdateTermKeys16(2, 8, 'D', 'Boss baudrate');
    UserArea76 := SetuArea17;
    WriteAt(18, 1, CnstArea49View[Arg12]);
    WriteAt(18, 2, PbSeArea375View[Arg12]);
    WriteAt(18, 3, DeviDialGetError(ord(CnstArea84View[Arg12].a)));
    WriteAt(18, 4, CnstArea12View[ord(UserArea57View[Arg12].a)].a);
    WriteAt(18, 5, TermKeysGetTermKeys28(CnstArea85View[Arg12]));
    WriteAt(18, 6, YesNo(boolean(CnstArea86View[Arg12].a)));
    WriteAt(18, 7, YesNo(UserArea60View[Arg12].a));
    WriteAt(18, 8, LongStr(PbSeArea377View[Arg12].a));
    Value := 1;
    repeat
      PbFiArea2 := 'BOSPAYUD';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Small comment to describe the system';
      HelpArea2 := 'The data number for this Boss';
      HelpArea3 := 'Which device to use when dialing this Boss';
      HelpArea4 := 'What dial prefix to use when calling this Boss';
      HelpArea5 := 'The mail session password used when calling this Boss';
      HelpArea6 := 'Force your DOS system time to synchronise with Boss''s clock';
      HelpArea7 := 'Include this Boss in the autodial function';
      HelpArea8 := 'Minimum baudrate to use when logging on to your Boss';
      { Check the keyboard input. }
      LastKey := PickItem(1, 8, Value, ord(ModeArea38), 1, 15, 1);
      if LastKey=13 then begin
        case Value of
          1: begin
            UserArea12 := GetTermEng3(18, 1, 16, CnstArea49View2[Arg12].a);
          end;
          2: begin
            UserArea12 := GetTermEng3(18, 2, 25, PbSeArea375View2[Arg12].a);
          end;
          3: begin
            ShowDialogsDevice(50, CnstArea84View[Arg12].a);
            WriteAt(18, 3, DeviDialGetError(ord(CnstArea84View[Arg12].a)));
          end;
          4: begin
            ModemEdUpdateDial3(UserArea57View[Arg12].a);
            WriteAt(18, 4, PadRight(CnstArea12View[ord(UserArea57View[Arg12].a)].a, 30));
          end;
          5: begin
            UserArea6 := 0;
            repeat
              UserArea12 := GetTermEng3(18, 5, 8, CnstArea85View2[Arg12].a);
            until (UserArea12=27) or DialogsAllocBufferPassword(CnstArea85View3[Arg12], 8, 1);
            UserArea6 := 1;
            WriteAt(18, 5, TermKeysGetTermKeys28(CnstArea85View[Arg12]));
          end;
          6: begin
            ToggleYesNo(18, 6, CnstArea86View[Arg12].a);
          end;
          7: begin
            ToggleYesNo(18, 7, UserArea60View[Arg12].a);
          end;
          8: begin
            CallStatUpdateCallStat3(22, PbSeArea377View[Arg12].a);
            WriteAt(18, 8, LongStr(PbSeArea377View[Arg12].a)+'     ');
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;


  { Copy data from HostArea11 to HostArea27. }
  procedure HostCfgUpdateHostCfg4;

    { Copy data from HostArea11 to HostArea27. }
    function HostCfgGetDial(Arg13: byte): TStr20;

    begin
      if Arg13<>0 then begin
        HostCfgGetDial := 'Dial every Boss   ';
      end else begin
        HostCfgGetDial := 'Dial until connect';
      end;
    end;


  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, 6, char(CentreCol+20), char(16), UserArea26, UserArea28, 3, 1, UserArea27, ' Choose Boss ');
    UserArea76 := UserArea26;
    ProcessWindows(9, 1, 9, 9, ord(DialArea4));
    WriteAt(9, 0, ModeArea2);
    WriteAt(9, 10, ModeArea3);
    for CallArea4 := 1 to 8 do begin
      TermKeysUpdateTermKeys16(2, ord(CallArea4Ch), chr(CallArea4+48), 'Boss '+LongStr(CallArea4));
      WriteColourAt(11, ord(CallArea4Ch), SetuArea17, CnstArea49View[CallArea4]);
    end;
    TermKeysUpdateTermKeys16(2, 9, 'D', 'Dial');
    { Display the text with its screen attribute. }
    WriteColourAt(11, 9, SetuArea17, HostCfgGetDial(ord(HostArea47)));
    ProtArea2 := 1;
    repeat
      PbFiArea2 := '12345678D';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Primary Boss';
      for CallArea4 := 2 to 8 do begin
        CnstArea27View[CallArea4] := 'Alternate Boss setup';
      end;
      HelpArea9 := 'Default dial type when using command line';
      { Check the keyboard input. }
      LastKey := PickItem(1, 9, ProtArea2, ord(ModeArea38), 1, 8, 1);
      if LastKey=13 then begin
        if ProtArea2=9 then begin
          HostArea47 := not HostArea47;
          WriteColourAt(11, 9, SetuArea17, HostCfgGetDial(ord(HostArea47)));
        end else begin
          HostCfgUpdateSetup(ProtArea2);
          WriteColourAt(11, ProtArea2, SetuArea17, PadRight(CnstArea49View[ProtArea2], 16));
        end;
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on Arg12. }
  function HostCfgGetHostCfg2(Arg12: byte): TStr20;

  begin
    case Arg12 of
      0: begin
        HostCfgGetHostCfg2 := 'Auto           ';
      end;
      1: begin
        HostCfgGetHostCfg2 := 'Only EMSI      ';
      end;
      2: begin
        HostCfgGetHostCfg2 := 'Only Yoohoo/2U2';
      end;
    end;
  end;


  { Update HelpArea, HelpArea2, HelpArea3. }
  procedure HostCfgUpdateAddress;

  begin
    HelpArea := 'Name of your system to be presented on the sysop''s screen';
    HelpArea2 := 'Define address and usernames to use in mail transfers';
    HelpArea3 := 'Configure up to 8 Bosses'' systems to call';
    HelpArea4 := 'Nodelist setup, a nodelist is a list of email-addresses, names and phone-numbers';
    HelpArea5 := 'Strip country-prefix In nodelist, add your access code and local prefix';
    HelpArea6 := 'Use nodelist flags to determine device and dial prefix';
    HelpArea7 := 'How many times to try calling. 0 will keep on dialing until connection';
    HelpArea8 := 'Force YooHoo/2U2 or EMSI. Auto will allow use of both standards';
    HelpArea9 := 'ZedZap is zmodem with 8192 blocks; only for good connections';
    HelpArea10 := 'Ask which device to use before dialing from outbound, nodelist or manually';
    HelpArea11 := 'Tell Boss system to receive files on hold or keep them for later';
    HelpArea12 := 'If this is YES then the Zone must match, if NO zone is ignored when comparing';
    HelpArea13 := 'Send all your email address or only the main address';
    HelpArea14 := 'Look for FILES.BBS when sending files and append description file';
    HelpArea15 := 'When using the CALL ALL function, allow calls to own addresses';
    HelpArea16 := 'Setup all paths and filenames related to the point system';
  end;


  { Dispatch on HostArea75 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure HostCfgUpdateMail;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-33, 8, char(CentreCol+33), char(16), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Files & paths ');
    UserArea76 := UserArea26;
    ProcessWindows(17, 1, 17, 7, ord(DialArea4));
    WriteAt(17, 0, ModeArea2);
    WriteAt(17, 8, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'U', 'Inbound');
    TermKeysUpdateTermKeys16(2, 2, 'O', 'Outbound');
    TermKeysUpdateTermKeys16(2, 3, 'W', 'Password file');
    TermKeysUpdateTermKeys16(2, 4, 'L', 'Mail editor');
    TermKeysUpdateTermKeys16(2, 5, 'T', 'Import');
    TermKeysUpdateTermKeys16(2, 6, 'X', 'Export');
    TermKeysUpdateTermKeys16(2, 7, 'F', 'After mail');
    UserArea76 := SetuArea17;
    WriteAt(19, 1, HostArea50);
    WriteAt(19, 2, NodeArea13);
    WriteAt(19, 3, HostArea52);
    WriteAt(19, 4, HostArea54);
    WriteAt(19, 5, HostArea55);
    WriteAt(19, 6, HostArea56);
    WriteAt(19, 7, HostArea57);
    SetHelpTopic('POINTSYS.HLP', '^hFiles & paths^n');                { Select help for this screen. }
    repeat
      PbFiArea2 := 'UOWLTXF';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Where files received will be stored';
      HelpArea2 := 'Directory where all outgoing mail and files are saved';
      HelpArea3 := 'Scan this list and use password when calling a system other than your Boss';
      HelpArea4 := 'Command to start up a mail editor inside the point system';
      HelpArea5 := 'Command to import new mail to point system';
      HelpArea6 := 'Command to export mail from point system';
      HelpArea7 := 'When you get incoming mail/files this program will be started, Swap out = !M';
      { Check the keyboard input. }
      LastKey := PickItem(1, 7, HostArea75, ord(ModeArea38), 1, 16, 1);
      if LastKey=13 then begin
        case HostArea75 of
          1: begin
            repeat
              SetuArea8 := 1;
              UserArea12 := WinPickGetWinPick22(19, 1, SetuArea17, char(SetuArea18), 45, HostArea50, SetuArea-SetuArea2);
              SetuArea8 := 0;
              HostArea50 := ApmiApmoGetApmiApmo9(TrimChars(HostArea50, [32]));
              WriteAt(19, 1, PadRight(HostArea50, 47));
            until TermScrFindDirectory(HostArea50);
          end;
          2: begin
            repeat
              SetuArea8 := 1;
              UserArea12 := WinPickGetWinPick22(19, 2, SetuArea17, char(SetuArea18), 45, NodeArea13, SetuArea-SetuArea2);
              SetuArea8 := 0;
              NodeArea13 := ApmiApmoGetApmiApmo9(TrimChars(NodeArea13, [32]));
              WriteAt(19, 2, PadRight(NodeArea13, 47));
            until TermScrFindDirectory(NodeArea13);
          end;
          3: begin
            SetuArea8 := 1;
            UserArea12 := GetTermEng3(19, 3, 12, HostArea52);
            SetuArea8 := 0;
          end;
          4: begin
            UserArea12 := GetTermEng3(19, 4, 46, HostArea54);
          end;
          5: begin
            UserArea12 := GetTermEng3(19, 5, 46, HostArea55);
          end;
          6: begin
            UserArea12 := GetTermEng3(19, 6, 46, HostArea56);
          end;
          7: begin
            UserArea12 := GetTermEng3(19, 7, 46, HostArea57View);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 3, char(CentreCol+39), char(20), UserArea26, UserArea28, 3, 1, UserArea27, ' Point system ');
  UserArea76 := UserArea26;
  ProcessWindows(17, 1, 17, 16, ord(DialArea4));
  WriteAt(17, 0, ModeArea2);
  WriteAt(17, 17, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'Y', 'System name');
  TermKeysUpdateTermKeys16(2, 2, 'M', 'Main address');
  TermKeysUpdateTermKeys16(2, 3, 'B', 'Boss setup');
  TermKeysUpdateTermKeys16(2, 4, 'N', 'Nodelists');
  TermKeysUpdateTermKeys16(2, 5, 'E', 'Phone convert');
  TermKeysUpdateTermKeys16(2, 6, 'V', 'Device control');
  TermKeysUpdateTermKeys16(2, 7, 'R', 'Redial tries');
  TermKeysUpdateTermKeys16(2, 8, 'H', 'Handshake');
  TermKeysUpdateTermKeys16(2, 9, 'A', 'Allow ZedZap');
  TermKeysUpdateTermKeys16(2, 10, 'S', 'Ask device');
  TermKeysUpdateTermKeys16(2, 11, 'I', 'Pick up mail');
  TermKeysUpdateTermKeys16(2, 12, 'Z', 'Zone match');
  TermKeysUpdateTermKeys16(2, 13, 'K', 'Send AKA''s');
  TermKeysUpdateTermKeys16(2, 14, 'D', 'Descriptions');
  TermKeysUpdateTermKeys16(2, 15, 'L', 'Call own addr.');
  TermKeysUpdateTermKeys16(2, 16, 'P', 'Files & paths');
  UserArea76 := SetuArea17;
  WriteAt(19, 1, HostArea51);
  WriteAt(19, 2, TermKeysGetTermKeys9(CnstArea19View[FidoArea37].a));
  WriteAt(19, 7, LongStr(word(FidoArea38)));
  WriteAt(19, 8, HostCfgGetHostCfg2(EmsiArea3));
  WriteAt(19, 9, YesNo(boolean(EmsiArea2)));
  WriteAt(19, 10, YesNo(boolean(HostArea49)));
  WriteAt(19, 11, YesNo(boolean(HostArea58)));
  WriteAt(19, 12, YesNo(boolean(HostArea48)));
  WriteAt(19, 13, YesNo(boolean(HostArea59)));
  WriteAt(19, 14, YesNo(HostArea53));
  WriteAt(19, 15, YesNo(boolean(HostArea74)));
  repeat
    PbFiArea2 := 'YMBNEVRHASIZKDLP';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('POINTSYS.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    HostCfgUpdateAddress;
    LastKey := PickItem(1, 16, HostArea68, ord(ModeArea38), 1, 16, 1);
    if LastKey=13 then begin
      case HostArea68 of
        1: begin
          if SetuArea10<>187 then begin
            ShowDialogsConfiguration;
          end else begin
            UserArea12 := WinPickGetWinPick22(19, 1, SetuArea17, char(SetuArea18), 30, HostArea51, SetuArea);
          end;
        end;
        2: begin
          ModemEdUpdateAddress(FidoArea37, 0);
          WriteAt(19, 2, PadRight(TermKeysGetTermKeys9(CnstArea19View[FidoArea37].a), 20));
          HostCfgUpdateAddress;
        end;
        3: begin
          HostCfgUpdateHostCfg4;
        end;
        4: begin
          ModemEdUpdateSetup2;
        end;
        5: begin
          WinPickUpdateWinPick17;
          { Save the screen for the dialogue. }
          OpenWindow(7, 6, char(74), char(19), UserArea26, UserArea28, 1, 2, UserArea27, ' Phone convert ');
          UserArea12 := 0;
          WriteColourAt(5, 1, UserArea28, 'Strip        Access code/PIN           Add before');
          for CallArea4 := 1 to 10 do begin
            WriteColourAt(2, CallArea4+1, ModeArea37, NumberField(CallArea4, 2));
            WriteColourAt(5, CallArea4+1, SetuArea17, CnstArea87View[CallArea4]);
            WriteAt(18, CallArea4+1, CnstArea88View[CallArea4]);
            WriteAt(44, CallArea4+1, HostArea52View[CallArea4]);
          end;
          PutCellAttr(2, 11, UserArea28);
          WriteColourAt(3, 12, ModeArea37, '*');                      { Display the text with its screen attribute. }
          WriteColourAt(18, 12, SetuArea17, PbSeArea386);
          repeat
            PbFiArea2 := '1234567890*';
            move(HostArea11, HostArea27, ord(PbFiArea2Ch));
            SetHelpTopic('POINTSYS.HLP', '^hPhone convert^n');
            ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
            for CallArea4 := 1 to 10 do begin
              CnstArea27View[CallArea4] := 'Strip first this if first in number, then add a string';
            end;
            HelpArea11 := 'Which access code to use on international calls';
            { Check the keyboard input. }
            LastKey := PickItem(2, 11, HostArea69, ord(ModeArea38), 2, 3, 1);
            if LastKey=13 then begin
              if HostArea69=11 then begin
                UserArea12 := GetTermEng3(18, 12, 25, PbSeArea386);
              end else begin
                UserArea12 := GetTermEng3(5, HostArea69+1, 12, CnstArea87View2[HostArea69].a);
                if UserArea12=13 then begin
                  UserArea12 := GetTermEng3(18, HostArea69+1, 25, CnstArea88View2[HostArea69].a);
                end;
                if UserArea12=13 then begin
                  UserArea12 := GetTermEng3(44, HostArea69+1, 12, HostArea52View2[HostArea69].a);
                end;
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          until LastKey=27;
          CloseWindow;
          WinPickUpdateWinPick18;
          LastKey := 0;
          HostCfgUpdateAddress;
        end;
        6: begin
          WinPickUpdateWinPick17;
          { Save the screen for the dialogue. }
          OpenWindow(1, 3, char(80), char(21), UserArea26, UserArea28, 1, 0, UserArea27, ' Device control ');
          UserArea12 := 0;
          WriteColourAt(2, 1, UserArea28, 'Flag    Device                Dial prefix');
          UserArea76 := SetuArea17;
          for CallArea4 := 1 to 16 do begin
            WriteAt(2, CallArea4+1, CnstArea56View[CallArea4].a);
            WriteAt(10, CallArea4+1, DeviDialGetError(ord(CnstArea53View[CallArea4].a)));
            WriteAt(32, CallArea4+1, StrUtilGetStrUtil50(PadRight(CnstArea13View[ord(CnstArea50View[CallArea4].a)], 17)+
  '('+TermKeysGetTermKeys29(
    CnstArea12View[ord(CnstArea50View[CallArea4].a)].a)+')', 46));
          end;
          repeat
            for CallArea4 := 1 to 15 do begin
              CnstArea27View[CallArea4] := 'Select device and dial prefix for nodelist flag';
            end;
            HelpArea16 := 'Device and dial prefix to use if no match is found';
            SetHelpTopic('POINTSYS.HLP', '^hDevice control^n');       { Select help for this screen. }
            ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
            LastKey := PickItem(2, 16, HostArea70, ord(ModeArea38), 2, 7, 1);
            if LastKey=13 then begin
              if HostArea70<>16 then begin
                LastKey := GetTermEng3(2, HostArea70+1, 5, CnstArea56View[HostArea70].a);
              end;
              if LastKey=13 then begin
                ShowDialogsDevice(50, CnstArea53View[HostArea70].a);
                WriteAt(10, HostArea70+1, PadRight(DeviDialGetError(ord(CnstArea53View[HostArea70].a)), 20));
              end;
              if LastKey<>27 then begin                               { Check the keyboard input. }
                ModemEdUpdateDial3(CnstArea50View[HostArea70].a);
                WriteAt(32, HostArea70+1, PadRight(StrUtilGetStrUtil50(PadRight(CnstArea13View[ord(
  CnstArea50View[HostArea70].a)], 17)+'('+
    TermKeysGetTermKeys29(CnstArea12View[ord(CnstArea50View[HostArea70].a)].a)+')', 46), 46));
              end;
              LastKey := 0;
            end;
          until LastKey=27;
          CloseWindow;
          WinPickUpdateWinPick18;
          LastKey := 0;                                               { Check the keyboard input. }
          HostCfgUpdateAddress;
        end;
        7: begin
          UserArea12 := DrawWinPick3(19, 7, ord(SetuArea17), SetuArea18, 3, 255, FidoArea38);
        end;
        8: begin
          inc(EmsiArea3);
          if EmsiArea3>2 then begin
            EmsiArea3 := 0;
          end;
          WriteAt(19, 8, HostCfgGetHostCfg2(EmsiArea3));
        end;
        9: begin
          ToggleYesNo(19, 9, EmsiArea2);
        end;
        10: begin
          ToggleYesNo(19, 10, HostArea49);
        end;
        11: begin
          ToggleYesNo(19, 11, HostArea58);
        end;
        12: begin
          ToggleYesNo(19, 12, HostArea48);
        end;
        13: begin
          ToggleYesNo(19, 13, HostArea59);
        end;
        14: begin
          ToggleYesNo(19, 14, HostArea53);
        end;
        15: begin
          ToggleYesNo(19, 15, HostArea74);
        end;
        16: begin
          HostCfgUpdateMail;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;

end.
