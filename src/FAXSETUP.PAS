{ Fax setup. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FaxSetup;
interface
uses TTypes;
procedure ShowFaxSetupError;
function GetFaxSetup(Arg: byte): string;
procedure RunFaxSetup2;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, TermUI, PhoneIO, TermUtil, FaxInit, FaxDial, FaxClass,
  Dialer, TermEng, WinPick, KeyInput, Windows, StrUtil;
var
  ConfBuf2View: ZSet absolute ConfBuf2;
  ConfBuf3View: ZSet absolute ConfBuf3;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  FaxSBufBuffer: array[0..1] of longint absolute FaxSBuf;
  FaxRAddrValue: byte absolute FaxRAddr;
  FaxRAddrCount: longint absolute FaxRAddr;
  HelpBufPtr: pointer absolute HelpBuf;
  FaxSFlag5View: TStr38 absolute FaxSFlag5;
  StarFlag22View: TStr16 absolute StarFlag22;
  FaxDNum4Value: byte absolute FaxDNum4;
  FaxSNum3Value: byte absolute FaxSNum3;
  FaxSFlag11View: TStr12 absolute FaxSFlag11;
  FaxSFlag11Text: string absolute FaxSFlag11;
  FaxRArea5Value: byte absolute FaxRArea5;
  CallNumValue: byte absolute CallNum;
{ Window for Testing modem. }
procedure ShowFaxSetupError;
var
  Val: byte;
  Val2: byte absolute Val;
  Val3: byte;
  Val4: byte absolute Val3;
  Buf194: array[1..4] of byte;
  Val5: byte absolute Buf194;
  Total8: longint absolute Buf194;
  Val6: byte;
  Val7: byte absolute Val6;
begin
  OpenWindow(CentreCol - 30, 5, CentreCol + 30, 17, TranFlag4, TranFlag5, 3, 1, TranFlag5, ' Testing modem ');
  RunWindows4;
  writeln(output, 'Resetting to defaults...'#10);
  SetDialer(FaxSFlag, 0);
  FaxSFlag3 := 1;
  FaxSFlag2 := 2;
  FaxSTotal := 9600;
  FaxSFlag10 := 1;
  FaxSFlag4 := 48;
  FaxSFlag5 := 0;
  StarFlag22View := 'ATDT';
  FaxRArea8 := InfoArea174;
  FaxRAddrCount := 0;
  CallNum := FaxSNum;
  FaxSNum := 120;
  if EngTotal<>0 then begin
    FaxClassSetStatus9(FaxRAddrValue, '', EngTotal);
    if FaxRAddrCount<>0 then begin
      if FaxClassFindText4(FaxRAddr, Val2, Val4, 1)<>0 then begin
        writeln(output, 'Class 1 : '+YesNo(Val2));
        writeln(output, 'Class 2 : '+YesNo(Val4));
        if Val4<>0 then begin
          FaxSFlag2 := 3;
          GetFaxClass(FaxRAddr, 3);
          DispatchFaxClass(FaxRAddr, Val5, Val7);
          writeln(output, 'Faxmodem supports ', Total8, ' bits/second');
          if Val7=49 then begin
            writeln(output, 'Faxmodem supports error correction');
          end else begin
            writeln(output, 'Faxmodem does not support error correction');
          end;
          FaxSFlag4 := Val7;
        end;
        if FaxClassSetStatus4(FaxRAddr, 'ATZ')<>0 then begin
          FaxSFlag10 := 0;
        end;
        if FaxSFlag10=0 then begin
          writeln(output, 'Faxmodem supports fast init');
        end;
      end else begin
        writeln(output, 'Could not detect a faxmodem on default device');
      end;
      FreeFaxClass3(FaxRAddrValue);
    end;
  end;
  FaxSNum := CallNum;
  FaxInitUpdate;
  SetDialer(ImpoFlag, 0);
  writeln(output, #10'Press any key');
  LastKey := ReadKeyCode;
  LastKey := 0;
  CloseWindow;
end;
{ Get fax setup. }
function GetFaxSetup(Arg: byte): string;
begin
  case Arg of
    1: begin
      GetFaxSetup := 'Epson FX (8 pins)';
    end;
    2: begin
      GetFaxSetup := 'Epson LQ (24 pins)';
    end;
    3: begin
      GetFaxSetup := 'HP Laser Jet II  (150 dpi / PCL4)';
    end;
    4: begin
      GetFaxSetup := 'HP Laser Jet II  (300 dpi / PCL4)';
    end;
    5: begin
      GetFaxSetup := 'HP Laser Jet III (150 dpi / PCL5)';
    end;
    6: begin
      GetFaxSetup := 'HP Laser Jet III (300 dpi / PCL5)';
    end;
  end;
end;
{ Run fax setup. }
procedure RunFaxSetup2;
  { Window for Fax bps Rate. }
  procedure ShowFaxSetup;
  begin
    OpenWindow(CentreCol - 10, 4, CentreCol + 10, 11, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Fax bps Rate ');
    UserFlag50 := UserFlag9;
    FileFlag32 := 1;
    for CallNum := 1 to 6 do begin
      WriteAt(2, CallNumValue, NumberField(FaxSBufBuffer[CallNum], 5));
      if FaxSBufBuffer[CallNum]=FaxSTotal then begin
        FileFlag32 := CallNumValue;
      end;
    end;
    SetHelpTopic('FAXMANAG.HLP', '');
    if PickItem(1, 6, FileFlag32, ConfFlag31, 1, 0, 0)=13 then begin
      FaxSTotal := FaxSBufBuffer[FileFlag32];
    end;
    CloseWindow;
  end;
  { Run fax setup. }
  procedure RunFaxSetup;
    { Printer setup settings and help. }
    procedure ShowFaxSetupPrinter;
    begin
      OpenWindow(2, 12, 40, 19, ConfFlag30, UserFlag9, 1, 2, HostFlag27, ' Select printer ');
      UserFlag50 := UserFlag9;
      for CallNum := 1 to 6 do begin
        WriteAt(2, CallNumValue, GetFaxSetup(CallNumValue));
      end;
      SetHelpTopic('FAXMANAG.HLP', '^hPrinter setup^n');
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 6, FaxRFlag17, ConfFlag31, 1, 0, 0);
      CloseWindow;
      LastKey := 0;
    end;
  begin
    OpenWindow(CentreCol - 37, 15, CentreCol + 38, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Printer setup ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(21, 1, 21, 6, DialFlag4);
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 7, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Printer');
    WriteAt(2, 2, 'Printer path');
    WriteAt(2, 3, 'Auto print');
    WriteAt(2, 4, 'Use scaling');
    WriteAt(2, 5, 'Suppress blanks');
    WriteAt(2, 6, 'Print header');
    UserFlag50 := SetuFlag10;
    WriteAt(23, 1, GetFaxSetup(FaxRFlag17));
    WriteAt(23, 2, FaxRArea7);
    WriteAt(23, 3, OnOff(FaxRFlag20));
    WriteAt(23, 4, OnOff(FaxRFlag18));
    WriteAt(23, 5, OnOff(FaxRFlag19));
    WriteAt(23, 6, OnOff(FaxRFlag21));
    repeat
      SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      HelpArea3 := 'Printer to use';
      HelpArea4 := 'PRN,LPT1,LPT2,LPT3 or path+filename';
      HelpArea5 := 'Print out incoming faxes at once';
      HelpArea6 := 'Use scaling to fit fax on page';
      HelpArea7 := 'Suppress blank lines (HP only)';
      HelpArea8 := 'Print header at the top of each page';
      LastKey := PickItem(1, 6, FaxSFlag14, ConfFlag31, 1, 20, 1);
      if LastKey=13 then begin
        case FaxSFlag14 of
          1: begin
            ShowFaxSetupPrinter;
            WriteAt(23, 1, PadRight(GetFaxSetup(FaxRFlag17), 50));
          end;
          2: begin
            UserFlag := 1;
            SetuNum4 := GetTermEng3(23, 2, 46, FaxRArea7);
            UserFlag := 0;
          end;
          3: begin
            ToggleOnOff(23, 3, FaxRFlag20);
          end;
          4: begin
            ToggleOnOff(23, 4, FaxRFlag18);
          end;
          5: begin
            ToggleOnOff(23, 5, FaxRFlag19);
          end;
          6: begin
            ToggleOnOff(23, 6, FaxRFlag21);
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { Confirm Edit cover file. }
  procedure ShowFaxSetupPath;
  begin
    OpenWindow(CentreCol - 37, 12, CentreCol + 38, 21, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Filenames & paths ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(21, 1, 21, 8, DialFlag4);
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 9, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Fax path');
    WriteAt(2, 2, 'Fax receive path');
    WriteAt(2, 3, 'Fax transmit path');
    WriteAt(2, 4, 'Font');
    WriteAt(2, 5, 'HP LaserJet font');
    WriteAt(2, 6, 'CAS PCX Logo file');
    WriteAt(2, 7, 'Cover page');
    WriteAt(2, 8, 'Fax phonebook');
    WriteAt(31, 8, '.FON');
    UserFlag50 := SetuFlag10;
    WriteAt(23, 1, FaxCArea5);
    WriteAt(23, 2, FaxRArea4);
    WriteAt(23, 3, FaxSArea2);
    WriteAt(23, 4, InfoArea197);
    WriteAt(23, 5, FaxSFlag11Text);
    WriteAt(23, 6, FaxSArea3);
    WriteAt(23, 7, FaxRArea5);
    WriteAt(23, 8, FaxRArea6);
    repeat
      UserFlag := 1;
      SetHelpTopic('FAXMANAG.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      HelpArea3 := 'Path where all datafiles and fax utilities are located';
      HelpArea4 := 'Path to store incoming faxes';
      HelpArea5 := 'Path to use for outgoing faxes';
      HelpArea6 := 'Font file to use when converting from text';
      HelpArea7 := 'Use a HP LaserJet font instead. Must be uncompressed bitmaps and not scaleable';
      HelpArea8 := 'Logo file to use when sending with a CAS modem. Max 1712x800 pixels can be used';
      HelpArea9 := 'Default cover file to use';
      HelpArea10 := 'Phonebook for your fax numbers';
      LastKey := PickItem(1, 8, FaxSFlag13, ConfFlag31, 1, 20, 1);
      if LastKey=13 then begin
        case FaxSFlag13 of
          1: begin
            repeat
              SetuNum4 := RunWinPick4(23, 1, SetuFlag10, SetuFlag11, 45, FaxCArea5, ConfBuf2View-ConfBuf3View);
              FaxCArea5 := AddBackslash(TrimChars(FaxCArea5, [32]));
            until TermUIFindFileDirectory(FaxCArea5)<>0;
          end;
          2: begin
            repeat
              SetuNum4 := RunWinPick4(23, 2, SetuFlag10, SetuFlag11, 45, FaxRArea4, ConfBuf2View-ConfBuf3View);
              FaxRArea4 := AddBackslash(TrimChars(FaxRArea4, [32]));
            until TermUIFindFileDirectory(FaxRArea4)<>0;
          end;
          3: begin
            repeat
              SetuNum4 := RunWinPick4(23, 3, SetuFlag10, SetuFlag11, 45, FaxSArea2, ConfBuf2View-ConfBuf3View);
              FaxSArea2 := AddBackslash(TrimChars(FaxSArea2, [32]));
            until TermUIFindFileDirectory(FaxSArea2)<>0;
          end;
          4: begin
            SetuNum4 := GetTermEng3(23, 4, 12, InfoArea197);
          end;
          5: begin
            SetuNum4 := GetTermEng3(23, 5, 12, FaxSFlag11View);
          end;
          6: begin
            SetuNum4 := GetTermEng3(23, 6, 12, FaxSArea3);
          end;
          7: begin
            SetuNum4 := GetTermEng3(23, 7, 12, FaxRArea5);
            if (FaxRArea5Value<>0) and (ConfirmChoice('Edit cover file', 0, 1)<>0) then begin
              ReportDialogsEditor(FaxCArea5+FaxRArea5);
            end;
          end;
          8: begin
            if ReportTermUtilPassword(2)<>0 then begin
              if FidoFlag27<>0 then begin
                PhoneIOWriteBlockPhonebook(0);
              end;
              RunConfig2(FaxRArea6);
              WriteColourAt(23, 8, SetuFlag10, PadRight(FaxRArea6, 8));
              PhonArea4 := FaxRArea6;
              PhoneIOReadBlockPhonebook;
            end;
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    UserFlag := 0;
    CloseWindow;
  end;
  { Window for Fax configuration. }
  procedure ShowFaxSetupPage;
  begin
    WriteAt(23, 3, GetFaxDial(FaxSFlag3));
    WriteAt(23, 4, GetFaxDial(FaxSFlag2));
    WriteAt(23, 5, LongStr(FaxSTotal)+'  ');
    WriteAt(23, 6, PadRight(FaxSFlag5View, 38));
    WriteAt(23, 7, PadRight(StarFlag22View, 16));
    WriteAt(23, 8, OnOff(byte(FaxSFlag4=49)));
    WriteAt(23, 18, OnOff(FaxSFlag10));
  end;
begin
  OpenWindow(CentreCol - 38, 1, CentreCol + 39, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Fax configuration ');
  UserFlag50 := ConfFlag30;
  ProcessWindows(21, 1, 21, 20, DialFlag4);
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 21, chr(UserFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Auto config');
  WriteAt(2, 2, 'Fax device');
  WriteAt(2, 3, 'Class');
  WriteAt(2, 4, 'Receive class');
  WriteAt(2, 5, 'Fax bps rate');
  WriteAt(2, 6, 'Initstring');
  WriteAt(2, 7, 'Dial prefix');
  WriteAt(2, 8, 'Error correction');
  WriteAt(2, 9, 'Local ID');
  WriteAt(2, 10, 'Fine resolution');
  WriteAt(2, 11, 'Ring counter');
  WriteAt(2, 12, 'Send retries');
  WriteAt(2, 13, 'Retry delay');
  WriteAt(2, 14, 'Page width');
  WriteAt(2, 15, 'Page header line');
  WriteAt(2, 16, 'Pagesize & margins');
  WriteAt(23, 16, 'Page:       Top margin:       Left margin:');
  WriteAt(2, 17, 'Incoming control');
  WriteAt(2, 18, 'Slow init');
  WriteAt(2, 19, 'Filenames & paths');
  WriteAt(2, 20, 'Printer setup');
  PutCellAttr(2, 19, FileFlag14);
  UserFlag50 := SetuFlag10;
  WriteAt(23, 2, PadDialogsDevice(FaxSFlag));
  ShowFaxSetupPage;
  WriteAt(23, 9, FaxRArea3);
  WriteAt(23, 10, OnOff(FaxCFlag));
  WriteAt(23, 11, LongStr(FaxSFlag6));
  WriteAt(23, 12, LongStr(FaxRFlag15));
  WriteAt(23, 13, LongStr(FaxDNum4));
  WriteAt(23, 14, LongStr(FaxSNum2));
  WriteAt(23, 15, copy(FaxSArea, 1, 53));
  WriteAt(29, 16, LongStr(FaxSFlag7));
  WriteAt(48, 16, LongStr(FaxSFlag8));
  WriteAt(68, 16, LongStr(FaxSNum3));
  WriteAt(23, 17, OnOff(FaxSFlag9));
  repeat
    SetHelpTopic('FAXMANAG.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    HelpArea3 := 'Test and reset faxmodem to default values';
    HelpArea4 := 'Which device to use for fax operation';
    HelpArea5 := 'Which class should be used for sending/receiving';
    HelpArea6 := 'Which class to use when carrier allready was established';
    HelpArea7 := 'Maximum fax bps rate, 2400-14400, default is 9600';
    HelpArea8 := 'String to enable features like software flowcontrol, return to select from list';
    HelpArea9 := 'String to send when dialing from command line or multifax';
    HelpArea10 := 'Do not enable error correction if you are not sure it works';
    HelpArea11 := 'ID-string to present to the other end';
    HelpArea12 := 'Use fine resolution. Increases transfer time 100%';
    HelpArea13 := 'Pick up phone after how many rings';
    HelpArea14 := 'If busy how many times do you want to retry';
    HelpArea15 := 'Delay time in seconds between each retry';
    HelpArea16 := 'Normal fax page is 1728 pixels, but you can use 2048 if needed';
    HelpArea17 := 'The headerline of each faxed page';
    HelpArea18 := 'For converting. Page size: 0 for endless. Top/left-margin in pixels';
    HelpArea19 := 'Use INCOMING.CTL to control incoming faxes';
    HelpArea20 := 'Use 2400 baud when initialising modem';
    HelpArea21 := 'Setup filenames';
    HelpArea22 := 'Setup printer';
    UIFlag23 := 70;
    LastKey := PickItem(1, 20, FaxSFlag12, ConfFlag31, 1, 20, 1);
    if LastKey=13 then begin
      case FaxSFlag12 of
        1: begin
          ShowFaxSetupError;
          ShowFaxSetupPage;
        end;
        2: begin
          ShowDialogsDevice(50, FaxSFlag);
          WriteColourAt(23, 2, SetuFlag10, PadDialogsDevice(FaxSFlag));
        end;
        3: begin
          inc(FaxSFlag3);
          if FaxSFlag3>4 then begin
            FaxSFlag3 := 1;
          end;
          WriteAt(23, 3, GetFaxDial(FaxSFlag3));
        end;
        4: begin
          if FaxSFlag2=2 then begin
            FaxSFlag2 := 3;
          end else begin
            FaxSFlag2 := 2;
          end;
          WriteAt(23, 4, GetFaxDial(FaxSFlag2));
        end;
        5: begin
          ShowFaxSetup;
          WriteColourAt(23, 5, SetuFlag10, LongStr(FaxSTotal)+'  ');
          if FaxSTotal>9600 then begin
            TimeTermUtil4('Setting the baud rate higher than 9600, can result in 2400 connects', 40, 1);
          end;
        end;
        6: begin
          if ConfirmChoice('Select from list', 0, 1)<>0 then begin
            FaxInitUpdate;
            ShowFaxSetupPage;
          end else begin
            SetuNum4 := GetTermEng3(23, 6, 38, FaxSFlag5View);
          end;
        end;
        7: begin
          SetuNum4 := GetTermEng3(23, 7, 16, StarFlag22View);
        end;
        8: begin
          if FaxSFlag4=48 then begin
            FaxSFlag4 := 49;
          end else begin
            FaxSFlag4 := 48;
          end;
          WriteAt(23, 8, OnOff(byte(FaxSFlag4=49)));
        end;
        9: begin
          SetuNum4 := GetTermEng3(23, 9, 16, FaxRArea3);
        end;
        10: begin
          ToggleOnOff(23, 10, FaxCFlag);
        end;
        11: begin
          SetuNum4 := DrawWinPick3(23, 11, SetuFlag10, SetuFlag11, 2, 8, FaxSFlag6);
        end;
        12: begin
          SetuNum4 := DrawWinPick3(23, 12, SetuFlag10, SetuFlag11, 2, 100, FaxRFlag15);
        end;
        13: begin
          SetuNum4 := DrawWinPick4(23, 13, SetuFlag10, SetuFlag11, 2, 1000, FaxDNum4Value);
        end;
        14: begin
          if FaxSNum2=1728 then begin
            FaxSNum2 := 2048;
          end else begin
            FaxSNum2 := 1728;
          end;
          WriteColourAt(23, 14, SetuFlag10, LongStr(FaxSNum2));
        end;
        15: begin
          LastKey := ShowTermUtil2(FaxSArea, PadRight('Top line for each faxed page (small font)', 70), 75, ConfBuf2View);
          WriteColourAt(23, 15, SetuFlag10, PadRight(copy(FaxSArea, 1, 53), 53));
        end;
        16: begin
          SetuNum4 := DrawWinPick3(29, 16, SetuFlag10, SetuFlag11, 3, 255, FaxSFlag7);
          if SetuNum4<>27 then begin
            SetuNum4 := DrawWinPick3(48, 16, SetuFlag10, SetuFlag11, 3, 255, FaxSFlag8);
          end;
          if SetuNum4<>27 then begin
            SetuNum4 := DrawWinPick4(68, 16, SetuFlag10, SetuFlag11, 4, 2048, FaxSNum3Value);
          end;
        end;
        17: begin
          if StarFlag17=3 then begin
            ShowDialogsConfiguration;
          end else begin
            ToggleOnOff(23, 17, FaxSFlag9);
          end;
        end;
        18: begin
          ToggleOnOff(23, 18, FaxSFlag10);
        end;
        19: begin
          ShowFaxSetupPath;
        end;
        20: begin
          RunFaxSetup;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  CloseWindow;
  TermUtilAssignFile3(0);
end;
end.
