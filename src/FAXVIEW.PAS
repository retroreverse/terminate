{ Fax viewer. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxView;
interface
uses Imports;
procedure OpenInit;
function GetPrint(Arg10: byte): string;
procedure FaxViewUpdateFaxView2;
implementation

{ Update UserArea76, FaxVArea4, FaxVArea3 and call WinPickUpdateWinPick17. }
procedure OpenInit;
var
  Value: byte;
  Value2: byte;
  Temp: TByteArray1;  { argument to FaxClassGetFaxClass22 }
  Temp2: TByteArray1;  { temp2 }
  Total: longint;  { argument to DispatchFaxClass }
  Temp3: TByteArray1;  { argument to DispatchFaxClass }

begin
  WinPickUpdateWinPick17;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-30, 1, char(CentreCol+30), char(10), ProtArea10, NodeArea11, 3, 1, ScrArea17, ' Testing modem ');
  RunWindows4;
  UserArea76 := ProtArea10;
  WindowsUpdateWindows44(15, 0, ModeArea2+RepeatChar(ord(DialArea4), 8)+ModeArea3);
  UserArea76 := NodeArea11;
  WriteAt(2, 1, 'Reset');
  WriteAt(2, 2, 'Device');
  WriteAt(2, 3, 'Port');
  WriteAt(2, 4, 'Interface');
  WriteAt(2, 5, 'Class 1');
  WriteAt(2, 6, 'Class 2');
  WriteAt(2, 7, 'Fax baud');
  WriteAt(2, 8, 'Fast init');
  UserArea76 := ScrArea17;
  WriteAt(17, 1, 'Setting defaults');
  SetDialer(char(FaxVArea2), 0);
  WriteAt(17, 2, CnstAreaView[FaxVArea2].a);
  WriteAt(17, 3, 'COM'+LongStr(word(ord(CnstArea5View[FaxVArea2].a))));
  WriteAt(17, 4, GetUart(CnstArea39View[FaxVArea2].a));
  FaxVArea4 := 1;
  FaxVArea3 := 2;
  FaxVArea5 := 9600;
  FaxVArea6 := 1;
  FaxVArea8 := 48;
  FaxVArea14 := 'ATDT';
  FaxRArea36 := ImpoArea9;
  FaxRArea7 := nil;
  CallArea4 := FaxVArea;
  FaxVArea := 120;
  if EngArea8<>nil then begin
    FaxClassSetStatus9(FaxRArea7, '', longint(EngArea8));
    if FaxRArea7<>nil then begin
      if FaxClassGetFaxClass22(FaxRArea7, Value, Value2, Temp, 1) then begin
        WriteAt(17, 5, YesNo(boolean(Value)));
        WriteAt(17, 6, YesNo(boolean(Value2)));
        if Value2<>0 then begin
          FaxVArea3 := 3;
          GetFaxClass(FaxRArea7, 3);
          DispatchFaxClass(FaxRArea7, Total, Temp3);
          WriteAt(17, 7, LongStr(Total)+' bits/second (maximum)');
        end else begin
          FaxVArea4 := 2;
          WriteAt(17, 7, '9600 bits/second');
        end;
        writeln(StdOutput);                                           { Finish the output line. }
        if FaxClassSetStatus4(FaxRArea7, 'ATZ') then begin
          FaxVArea6 := 0;
          WriteAt(17, 8, 'Yes');
        end else begin
          WriteAt(17, 8, 'No');
        end;
      end else begin
        TermKeysUpdateTermKeys19('Could not detect a faxmodem on device', 1);
      end;
      FreeFaxClass3(FaxRArea7);
    end;
  end;
  FaxVArea := CallArea4;
  if ConfirmChoice('Select init string', 0, 1) then begin
    FaxSetupUpdateFaxSetup3(PbFiArea2);
    if LastKey=13 then begin                                          { Check the keyboard input. }
      FaxVArea7 := copy(PbFiArea2, 1, 39);
    end;
  end;
  LastKey := 0;
  CloseWindow;
  WinPickUpdateWinPick18;
end;


{ Dispatch on Arg10. }
function GetPrint(Arg10: byte): string;

begin
  case Arg10 of
    1: begin
      GetPrint := 'Epson FX (8 pins)';
    end;
    2: begin
      GetPrint := 'Epson LQ (24 pins)';
    end;
    3: begin
      GetPrint := 'HP Laser Jet II  (150 dpi / PCL4)';
    end;
    4: begin
      GetPrint := 'HP Laser Jet II  (300 dpi / PCL4)';
    end;
    5: begin
      GetPrint := 'HP Laser Jet III (150 dpi / PCL5)';
    end;
    6: begin
      GetPrint := 'HP Laser Jet III (300 dpi / PCL5)';
    end;
    7: begin
      GetPrint := 'Use external print utility';
    end;
  end;
end;


{ Dispatch on FaxVArea21 and call OpenWindow, ProcessWindows. }
procedure FaxViewUpdateFaxView2;

  { Update UserArea76, FileArea19, CallArea4 and call WinPickUpdateWinPick17. }
  procedure UpdateFaxView;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-10, 4, char(CentreCol+10), char(11), UserArea26, UserArea28, 3, 1, UserArea27, ' Fax bps Rate ');
    UserArea76 := UserArea28;
    FileArea19 := chr(1);
    for CallArea4 := 1 to 6 do begin
      WriteAt(2, ord(CallArea4Ch), NumberField(DgroArea330View[CallArea4], 5));
      if DgroArea330View[CallArea4]=FaxVArea5 then begin
        FileArea19 := CallArea4Ch;
      end;
    end;
    SetHelpTopic('FAXMANAG.HLP', '');
    if PickItem(1, 6, FileArea19, ord(ModeArea38), 1, 0, 0)=13 then begin
      FaxVArea5 := DgroArea330View[ord(FileArea19)];
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on FaxVArea23 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure FaxViewUpdateFaxView;

    { Dispatch on FaxVArea23 and call WinPickUpdateWinPick17, OpenWindow. }
    procedure FaxViewUpdatePrint;

    begin
      WinPickUpdateWinPick17;
      { Save the screen for the dialogue. }
      OpenWindow(2, 12, char(40), char(20), UserArea26, UserArea28, 1, 2, UserArea27, ' Select printer ');
      UserArea76 := UserArea28;
      for CallArea4 := 1 to 7 do begin
        WriteAt(2, ord(CallArea4Ch), GetPrint(ord(CallArea4Ch)));
      end;
      SetHelpTopic('FAXMANAG.HLP', '^hPrinter setup^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 7, FaxRArea29, ord(ModeArea38), 1, 0, 0);
      CloseWindow;
      WinPickUpdateWinPick18;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;


  begin
    WinPickUpdateWinPick17;
    OpenWindow(CentreCol-37, 14, char(CentreCol+38), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Printer setup ');
    UserArea76 := UserArea26;
    ProcessWindows(21, 1, 21, 7, ord(DialArea4));
    WriteAt(21, 0, ModeArea2);
    WriteAt(21, 8, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'P', 'Printer');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Printer path');
    TermKeysUpdateTermKeys16(2, 3, 'A', 'Auto print');
    TermKeysUpdateTermKeys16(2, 4, 'U', 'Use scaling');
    TermKeysUpdateTermKeys16(2, 5, 'S', 'Suppress blanks');
    TermKeysUpdateTermKeys16(2, 6, 'I', 'Print header');
    TermKeysUpdateTermKeys16(2, 7, 'E', 'External printing');
    UserArea76 := SetuArea17;
    WriteAt(23, 1, GetPrint(FaxRArea29));
    WriteAt(23, 2, FaxRArea30);
    WriteAt(23, 3, OnOff(FaxRArea34));
    WriteAt(23, 4, OnOff(boolean(FaxRArea32)));
    WriteAt(23, 5, OnOff(FaxRArea33));
    WriteAt(23, 6, OnOff(boolean(FaxRArea35)));
    WriteAt(23, 7, FaxRArea31);
    repeat
      PbFiArea2 := 'PRAUSI';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('FAXMANAG.HLP', '');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Printer to use';
      HelpArea2 := 'PRN,LPT1,LPT2,LPT3 or path+filename';
      HelpArea3 := 'Print out incoming faxes at once';
      HelpArea4 := 'Use scaling to fit fax on page';
      HelpArea5 := 'Suppress blank lines (HP only)';
      HelpArea6 := 'Print header at the top of each page';
      HelpArea7 := 'External program to print faxes, use /DCX to export to DCX instead of PCX';
      { Check the keyboard input. }
      LastKey := PickItem(1, 7, FaxVArea23, ord(ModeArea38), 1, 20, 1);
      if LastKey=13 then begin
        case FaxVArea23 of
          1: begin
            FaxViewUpdatePrint;
            WriteAt(23, 1, PadRight(GetPrint(FaxRArea29), 50));
          end;
          2: begin
            SetuArea8 := 1;
            UserArea12 := GetTermEng3(23, 2, 46, FaxRArea30);
            SetuArea8 := 0;
          end;
          3: begin
            ToggleOnOff(23, 3, FaxRArea34);
          end;
          4: begin
            ToggleOnOff(23, 4, FaxRArea32);
          end;
          5: begin
            ToggleOnOff(23, 5, FaxRArea33);
          end;
          6: begin
            ToggleOnOff(23, 6, FaxRArea35);
          end;
          7: begin
            UserArea12 := GetTermEng3(23, 7, 40, FaxRArea31);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on FaxVArea22 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure FaxViewUpdatePath;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-37, 12, char(CentreCol+38), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Filenames & paths ');
    UserArea76 := UserArea26;
    ProcessWindows(21, 1, 21, 9, ord(DialArea4));
    WriteAt(21, 0, ModeArea2);
    WriteAt(21, 10, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'F', 'Fax path');
    TermKeysUpdateTermKeys16(2, 2, 'A', 'Fax receive path');
    TermKeysUpdateTermKeys16(2, 3, 'X', 'Fax transmit path');
    TermKeysUpdateTermKeys16(2, 4, 'O', 'Font');
    TermKeysUpdateTermKeys16(2, 5, 'H', 'HP LaserJet font');
    TermKeysUpdateTermKeys16(2, 6, 'C', 'CAS PCX Logo file');
    TermKeysUpdateTermKeys16(2, 7, 'V', 'Cover page');
    TermKeysUpdateTermKeys16(2, 8, 'P', 'Fax phonebook');
    TermKeysUpdateTermKeys16(2, 9, 'I', 'Fax viewer');
    WriteAt(31, 8, '.FON');
    UserArea76 := SetuArea17;
    WriteAt(23, 1, FaxCArea28);
    WriteAt(23, 2, FaxRArea26);
    WriteAt(23, 3, FaxVArea18);
    WriteAt(23, 4, PbSeArea401);
    WriteAt(23, 5, PbSeArea402);
    WriteAt(23, 6, FaxVArea19);
    WriteAt(23, 7, FaxRArea27);
    WriteAt(23, 8, FaxRArea28);
    WriteAt(23, 9, FaxVArea20);
    repeat
      PbFiArea2 := 'FAXOHCVPI';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetuArea8 := 1;
      SetHelpTopic('FAXMANAG.HLP', '');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Path where all datafiles and fax utilities are located';
      HelpArea2 := 'Path to store incoming faxes';
      HelpArea3 := 'Path to use for outgoing faxes';
      HelpArea4 := 'Font file to use when converting from text';
      HelpArea5 := 'Use a HP LaserJet font instead. Must be uncompressed bitmaps and not scaleable';
      HelpArea6 := 'Logo file to use when sending with a CAS modem. Max 1712x800 pixels can be used';
      HelpArea7 := 'Default cover file to use';
      HelpArea8 := 'Phonebook for your fax numbers';
      HelpArea9 := 'Program to view faxes. Example: FAXSHOW /S (start scaled)';
      { Check the keyboard input. }
      LastKey := PickItem(1, 9, FaxVArea22, ord(ModeArea38), 1, 20, 1);
      if LastKey=13 then begin
        case FaxVArea22 of
          1: begin
            repeat
              UserArea12 := WinPickGetWinPick22(23, 1, SetuArea17, char(SetuArea18), 45, FaxCArea28, SetuArea-SetuArea2);
              FaxCArea28 := AddBackslash(TrimChars(FaxCArea28, [32]));
            until TermScrFindDirectory(FaxCArea28);
          end;
          2: begin
            repeat
              UserArea12 := WinPickGetWinPick22(23, 2, SetuArea17, char(SetuArea18), 45, FaxRArea26, SetuArea-SetuArea2);
              FaxRArea26 := AddBackslash(TrimChars(FaxRArea26, [32]));
            until TermScrFindDirectory(FaxRArea26);
          end;
          3: begin
            repeat
              UserArea12 := WinPickGetWinPick22(23, 3, SetuArea17, char(SetuArea18), 45, FaxVArea18, SetuArea-SetuArea2);
              FaxVArea18 := AddBackslash(TrimChars(FaxVArea18, [32]));
            until TermScrFindDirectory(FaxVArea18);
          end;
          4: begin
            UserArea12 := GetTermEng3(23, 4, 12, PbSeArea401);
          end;
          5: begin
            UserArea12 := GetTermEng3(23, 5, 12, PbSeArea402View);
          end;
          6: begin
            UserArea12 := GetTermEng3(23, 6, 12, FaxVArea19);
          end;
          7: begin
            if (SetuArea10=139) and (StarArea12=0) then begin
              ShowDialogsConfiguration;
            end else begin
              UserArea12 := GetTermEng3(23, 7, 12, FaxRArea27);
              if (FaxRArea27Value<>0) and ConfirmChoice('Edit cover file', 0, 1) then begin
                ReportDialogsEditor(FaxCArea28+FaxRArea27);
              end;
            end;
          end;
          8: begin
            if TermKeysGetTermKeys22(2) then begin
              if FidoArea16<>0 then begin
                PhoneUIClearSave(0);
              end;
              ModemEdUpdateModemEd9(FaxRArea28);
              { Display the text with its screen attribute. }
              WriteColourAt(23, 8, SetuArea17, PadRight(FaxRArea28, 8));
              PhonArea3 := FaxRArea28;
              PhoneUISetSize;
            end;
          end;
          9: begin
            UserArea12 := GetTermEng3(23, 9, 30, FaxVArea20);
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    SetuArea8 := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on FaxVArea21 and call WriteAt, OpenWindow. }
  procedure OpenDial;

  begin
    WriteAt(23, 3, GetFaxDial(FaxVArea4));
    WriteAt(23, 4, GetFaxDial(FaxVArea3));
    WriteAt(23, 5, LongStr(FaxVArea5)+'  ');
    WriteAt(23, 6, OnOff(boolean(FaxVArea6)));
    WriteAt(23, 7, PadRight(FaxVArea7, 38));
    WriteAt(23, 8, OnOff(FaxVArea8=49));
    WriteAt(23, 14, PadRight(FaxVArea14, 35));
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Fax configuration ');
  UserArea76 := UserArea26;
  ProcessWindows(21, 1, 21, 21, ord(DialArea4));
  WriteAt(21, 0, ModeArea2);
  WriteAt(21, 22, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'A', 'Auto config');
  TermKeysUpdateTermKeys16(2, 2, 'V', 'Fax device');
  TermKeysUpdateTermKeys16(2, 3, 'C', 'Class');
  TermKeysUpdateTermKeys16(2, 4, 'R', 'Receive class');
  TermKeysUpdateTermKeys16(2, 5, 'X', 'Fax bps rate');
  TermKeysUpdateTermKeys16(2, 6, 'O', 'Slow init');
  TermKeysUpdateTermKeys16(2, 7, 'I', 'Initstring');
  TermKeysUpdateTermKeys16(2, 8, 'E', 'Error correction');
  TermKeysUpdateTermKeys16(2, 9, 'L', 'Local ID');
  TermKeysUpdateTermKeys16(2, 10, 'N', 'Fine resolution');
  TermKeysUpdateTermKeys16(2, 11, 'W', 'Page width');
  TermKeysUpdateTermKeys16(2, 12, 'H', 'Page header line');
  TermKeysUpdateTermKeys16(2, 13, 'Z', 'Pagesize & margins');
  WriteAt(23, 13, 'Page:       Top margin:       Left margin:');
  TermKeysUpdateTermKeys16(2, 14, 'D', 'Dial prefix');
  TermKeysUpdateTermKeys16(2, 15, 'U', 'Dial timeout');
  TermKeysUpdateTermKeys16(2, 16, 'T', 'Forced timeout');
  TermKeysUpdateTermKeys16(2, 17, 'S', 'Send retries');
  WriteAt(28, 17, 'Retry delay:');
  TermKeysUpdateTermKeys16(2, 18, 'G', 'Ring counter');
  TermKeysUpdateTermKeys16(2, 19, 'M', 'Incoming control');
  TermKeysUpdateTermKeys16(2, 20, 'F', 'Filenames & paths');
  TermKeysUpdateTermKeys16(2, 21, 'P', 'Printer setup');
  UserArea76 := SetuArea17;
  WriteAt(23, 2, DeviDialGetError(FaxVArea2));
  OpenDial;
  WriteAt(23, 9, FaxRArea22);
  WriteAt(23, 10, OnOff(boolean(FaxCArea23)));
  WriteAt(23, 11, LongStr(FaxVArea9));
  WriteAt(23, 12, StrUtilGetStrUtil50(FaxVArea10, 53));
  WriteAt(29, 13, LongStr(word(FaxVArea11)));
  WriteAt(48, 13, LongStr(word(FaxVArea12)));
  WriteAt(68, 13, LongStr(FaxVArea13));
  WriteAt(23, 15, LongStr(FaxVArea15));
  WriteAt(23, 16, LongStr(word(FaxRArea23)));
  WriteAt(23, 17, LongStr(word(FaxRArea24)));
  WriteAt(41, 17, LongStr(FaxDArea8));
  WriteAt(23, 18, LongStr(word(FaxVArea16)));
  WriteAt(23, 19, OnOff(boolean(FaxVArea17)));
  repeat
    PbFiArea2 := 'AVCRXOIELNWHZDUTSGMFP';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('FAXMANAG.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    HelpArea := 'Test and reset faxmodem to default values';
    HelpArea2 := 'Which device to use for fax operation';
    HelpArea3 := 'Which class should be used for sending/receiving';
    HelpArea4 := 'Which class to use when carrier already was established';
    HelpArea5 := 'Maximum fax bps rate, 2400-14400, default is 9600';
    HelpArea6 := 'Use 2400 baud when initialising modem';
    HelpArea7 := 'String to enable features like software flowcontrol, return to select from list';
    HelpArea8 := 'Do not enable error correction if you are not sure it works';
    HelpArea9 := 'ID-string to present to the other end';
    HelpArea10 := 'Use fine resolution. Increases transfer time 100%';
    HelpArea11 := 'Normal fax page is 1728 pixels, but you can use 2048 if needed';
    HelpArea12 := 'The headerline of each faxed page';
    HelpArea13 := 'For converting. Page size: 0 for endless. Top/left-margin in pixels';
    HelpArea14 := 'Dial prefix to use from command line, multifax, manual quicknote/file';
    HelpArea15 := 'How many seconds to wait for fax connection';
    HelpArea16 := 'Seconds before forcing a timeout when sending faxes if no activity';
    HelpArea17 := 'If busy how many times to retry, and how long to delay between each time';
    HelpArea18 := 'Pick up phone after how many rings';
    HelpArea19 := 'Use INCOMING.CTL to control incoming faxes';
    HelpArea20 := 'Setup filenames';
    HelpArea21 := 'Setup printer';
    { Check the keyboard input. }
    LastKey := PickItem(1, 21, FaxVArea21, ord(ModeArea38), 1, 20, 1);
    if LastKey=13 then begin
      case FaxVArea21 of
        1: begin
          if PortArea=0 then begin
            OpenInit;
            OpenDial;
          end;
        end;
        2: begin
          ShowDialogsDevice(50, FaxVArea2);
          { Display the text with its screen attribute. }
          WriteColourAt(23, 2, SetuArea17, DeviDialGetError(FaxVArea2));
        end;
        3: begin
          inc(FaxVArea4);
          if FaxVArea4>4 then begin
            FaxVArea4 := 1;
          end;
          WriteAt(23, 3, GetFaxDial(FaxVArea4));
        end;
        4: begin
          if FaxVArea3=2 then begin
            FaxVArea3 := 3;
          end else begin
            FaxVArea3 := 2;
          end;
          WriteAt(23, 4, GetFaxDial(FaxVArea3));
        end;
        5: begin
          UpdateFaxView;
          { Display the text with its screen attribute. }
          WriteColourAt(23, 5, SetuArea17, LongStr(FaxVArea5)+'  ');
          if FaxVArea5>9600 then begin
            TermKeysUpdateTermKeys20('Setting the baud rate higher than 9600, can result in slow faxes', 40, 1);
          end;
        end;
        6: begin
          ToggleOnOff(23, 6, FaxVArea6);
        end;
        7: begin
          if ConfirmChoice('Select from list', 0, 1) then begin
            FaxSetupUpdateFaxSetup3(PbFiArea2);
            if LastKey=13 then begin                                  { Check the keyboard input. }
              FaxVArea7 := copy(PbFiArea2, 1, 39);
            end;
            OpenDial;
          end else begin
            UserArea12 := GetTermEng3(23, 7, 38, FaxVArea7);
          end;
        end;
        8: begin
          if FaxVArea8=48 then begin
            FaxVArea8 := 49;
          end else begin
            FaxVArea8 := 48;
          end;
          WriteAt(23, 8, OnOff(FaxVArea8=49));
        end;
        9: begin
          if SetuArea10=139 then begin
            ShowDialogsConfiguration;
          end else begin
            UserArea12 := GetTermEng3(23, 9, 16, FaxRArea22);
          end;
        end;
        10: begin
          if (SetuArea10=139) and (StarArea12=0) then begin
            ShowDialogsConfiguration;
          end else begin
            ToggleOnOff(23, 10, FaxCArea23);
          end;
        end;
        11: begin
          if FaxVArea9=1728 then begin
            FaxVArea9 := 2048;
          end else begin
            FaxVArea9 := 1728;
          end;
          WriteColourAt(23, 11, SetuArea17, LongStr(FaxVArea9));      { Display the text with its screen attribute. }
        end;
        12: begin
          LastKey := TermKeysGetTermKeys30(FaxVArea10, PadRight('Top line for each faxed page (small font)', 70), 75,
  SetuArea);
          WriteColourAt(23, 12, SetuArea17, PadRight(StrUtilGetStrUtil50(FaxVArea10, 53), 53));
        end;
        13: begin
          UserArea12 := DrawWinPick3(29, 13, ord(SetuArea17), SetuArea18, 3, 255, FaxVArea11);
          if UserArea12<>27 then begin
            UserArea12 := DrawWinPick3(48, 13, ord(SetuArea17), SetuArea18, 3, 255, FaxVArea12);
          end;
          if UserArea12<>27 then begin
            UserArea12 := DrawWinPick4(68, 13, ord(SetuArea17), SetuArea18, 4, 2048, FaxVArea13);
          end;
        end;
        14: begin
          UserArea12 := GetTermEng3(23, 14, 35, FaxVArea14);
        end;
        15: begin
          UserArea12 := DrawWinPick4(23, 15, ord(SetuArea17), SetuArea18, 3, 999, FaxVArea15);
        end;
        16: begin
          UserArea12 := DrawWinPick3(23, 16, ord(SetuArea17), SetuArea18, 3, 255, FaxRArea23);
        end;
        17: begin
          UserArea12 := DrawWinPick3(23, 17, ord(SetuArea17), SetuArea18, 2, 100, FaxRArea24);
          if UserArea12<>27 then begin
            UserArea12 := DrawWinPick4(41, 17, ord(SetuArea17), SetuArea18, 3, 999, FaxDArea8);
          end;
        end;
        18: begin
          UserArea12 := DrawWinPick3(23, 18, ord(SetuArea17), SetuArea18, 2, 8, FaxVArea16);
        end;
        19: begin
          if SetuArea10=139 then begin
            ShowDialogsConfiguration;
          end else begin
            ToggleOnOff(23, 19, FaxVArea17);
          end;
        end;
        20: begin
          FaxViewUpdatePath;
        end;
        21: begin
          FaxViewUpdateFaxView;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
  if SetuArea57<>0 then begin
    TermKeysSetWrite(0);
  end;
end;

end.
