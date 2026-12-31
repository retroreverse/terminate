{ Setup: general toggles. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit SetupGen;
interface
uses Imports;
procedure RunSetupGen3;
procedure SetupGenUpdateSetupGen20;
procedure ShowSetupGenHelp;
procedure SetupGenUpdateSave;
procedure RunSetupGen4;
procedure SetupGenUpdateSetupGen22;
function SetupGenWriteWrite2(Arg8: word; Arg9: word; Arg11: word; Arg10: word): byte;
procedure SetupGenUpdateSetupGen23;
implementation
procedure SetupGenUpdateSetupGen18; near; forward;
procedure SetupGenUpdateTerminal(var Arg12); near; forward;

{ Release the storage at ScrArea11. }
procedure RunSetupGen3;

  { Dispatch on Arg13. }
  function GetDisk(Arg13: byte): string;

  begin
    case Arg13 of
      0: begin
        GetDisk := 'XMS/EMS/Disk';
      end;
      1: begin
        GetDisk := 'EMS/XMS/Disk';
      end;
      2: begin
        GetDisk := 'XMS/Disk';
      end;
      3: begin
        GetDisk := 'EMS/Disk';
      end;
      4: begin
        GetDisk := 'Disk';
      end;
      5: begin
        GetDisk := 'None';
      end;
    end;
  end;


  { Release the storage at ScrArea11. }
  procedure SetupGenFreeBufferTime(var Arg13);

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol+5, 1, char(CentreCol+16), char(26), UserArea26, UserArea28, 3, 0, UserArea27, ' Drives ');
    UserArea76 := UserArea28;
    for CallArea4 := 3 to 26 do begin
      WriteAt(3, CallArea4-1-1, chr(CallArea4+64)+':');
    end;
    FileArea19 := chr(1);
    repeat
      UserArea76 := UserArea28;
      for CallArea5 := 3 to 26 do begin
        CallArea6 := longint(1) shl CallArea5;
        if longint(Arg13) and CallArea6=0 then begin
          WriteAt(8, CallArea5-2, ' ');
        end else begin
          WriteAt(8, CallArea5-2, FileArea29);
        end;
      end;
      ModeArea := 1;
      ModeArea35 := 32;
      SetHelpTopic('GENERALM.HLP', '^hFilefinder drives');            { Select help for this screen. }
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 24, FileArea19, ord(ModeArea38), 2, 5, 0);
      CallArea5 := word(ord(FileArea19));
      CallArea6 := longint(1) shl (CallArea5+2);
      if (LastKey=13) or (LastKey=32) then begin
        longint(Arg13) := longint(Arg13) xor CallArea6;
      end;
    until LastKey=27;
    CloseWindow;
    WinPickUpdateWinPick18;
    FormatHelpListFiles(8);
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea26, UserArea28, 3, 0, UserArea27,
  ' General options 1 ');
  UserArea76 := UserArea26;
  ProcessWindows(23, 1, 23, 22, ord(DialArea4));
  WriteAt(23, 0, ModeArea2);
  WriteAt(23, 23, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'H', 'Swap method');
  TermKeysUpdateTermKeys16(2, 2, 'W', 'Swap when shelling');
  TermKeysUpdateTermKeys16(2, 3, 'A', 'Warning days');
  TermKeysUpdateTermKeys16(2, 4, 'C', 'ScrollBack buffer kb');
  TermKeysUpdateTermKeys16(2, 5, 'I', 'Time format');
  TermKeysUpdateTermKeys16(2, 6, 'O', 'Country code');
  TermKeysUpdateTermKeys16(2, 7, 'P', 'Pause time / char');
  TermKeysUpdateTermKeys16(2, 8, 'M', 'Minimum diskspace');
  TermKeysUpdateTermKeys16(2, 9, 'T', 'Tag char');
  TermKeysUpdateTermKeys16(2, 10, 'E', 'Edit background');
  TermKeysUpdateTermKeys16(2, 11, 'L', 'Online warn minutes');
  TermKeysUpdateTermKeys16(2, 12, 'F', 'Information time');
  TermKeysUpdateTermKeys16(2, 13, 'X', 'Max log size kb');
  TermKeysUpdateTermKeys16(2, 14, 'N', 'Inactivity seconds');
  TermKeysUpdateTermKeys16(2, 15, 'U', 'Audio control');
  TermKeysUpdateTermKeys16(2, 16, 'D', 'Auto password');
  TermKeysUpdateTermKeys16(2, 17, 'R', 'Separators');
  WriteAt(25, 17, 'Thousand    Decimal    Date    Time    Lines');
  TermKeysUpdateTermKeys16(2, 18, 'V', 'Filefinder drives');
  TermKeysUpdateTermKeys16(2, 19, 'S', 'Scan drives');
  TermKeysUpdateTermKeys16(2, 20, 'B', 'Release buffer');
  TermKeysUpdateTermKeys16(2, 21, 'G', 'Menu background');
  TermKeysUpdateTermKeys16(2, 22, '2', 'OS/2 timeslices');
  UserArea76 := SetuArea17;
  WriteAt(25, 1, GetDisk(SetuArea19));
  WriteAt(25, 2, OnOff(boolean(SwapMode)));
  WriteAt(25, 3, LongStr(UserArea44));
  WriteAt(25, 4, LongStr(SetuArea20 div 500));
  if SetuArea21 then begin
    WriteAt(25, 5, '24-hour');
  end else begin
    WriteAt(25, 5, '12-hour');
  end;
  WriteAt(25, 6, LongStr(PbSeArea57));
  WriteAt(30, 6, PadRight(GetCountry5(PbSeArea57), 40));
  WriteAt(25, 7, LongStr(word(SetuArea22)));
  WriteAt(30, 7, SetuArea23);
  WriteAt(25, 8, LongStr(SetuArea24));
  WriteAt(25, 9, FileArea29);
  WriteAt(25, 10, SetuArea25);
  WriteAt(25, 11, LongStr(word(SetuArea26)));
  WriteAt(25, 12, LongStr(word(PbSeArea56)));
  WriteAt(25, 13, LongStr(SetuArea27));
  WriteAt(25, 14, LongStr(ScrArea18));
  WriteAt(25, 15, ZeroPad(SetuArea28 div 60, 2)+':'+ZeroPad(SetuArea28 mod 60, 2)+' - '+ZeroPad(SetuArea29 div 60, 2)+':'+
    ZeroPad(SetuArea29 mod 60, 2));
  WriteAt(25, 16, LongStr(word(DialArea37)));
  WriteAt(34, 17, PbSeArea58);
  WriteAt(45, 17, ScrArea19);
  WriteAt(53, 17, DialArea38);
  WriteAt(61, 17, ProtArea20);
  WriteAt(70, 17, CallArea16);
  WriteAt(25, 20, YesNo(boolean(SetuArea34)));
  WriteAt(25, 21, ProtArea21);
  WriteAt(25, 22, LongStr(word(SetuArea39)));
  FormatHelpListFiles(8);
  repeat
    PbFiArea2 := 'HWACIOPMTELFXNUDRVSBG2';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('GENERALM.HLP', '^hGeneral options 1^n');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 22, SetuArea112, ord(ModeArea38), 1, 22, 1);
    if LastKey=13 then begin
      case SetuArea112 of
        1: begin
          OpenWindow(CentreCol-13, 7, char(CentreCol+11), char(14), UserArea26, UserArea28, 1, 2, UserArea27,
  ' Select swap method ');
          UserArea76 := UserArea28;
          for CallArea4 := 0 to 5 do begin
            WriteAt(2, CallArea4+1, GetDisk(ord(CallArea4Ch)));
          end;
          FormatHelpListFiles(9);
          repeat
            FileArea19 := char(SetuArea19+1);
            SetHelpTopic('GENERALM.HLP', '^hSwap method^n');          { Select help for this screen. }
            ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
            LastKey := PickItem(1, 6, FileArea19, ord(ModeArea38), 1, 0, 1);
            if (LastKey=13) or (LastKey=32) then begin
              SetuArea19 := ord(FileArea19)-1;
            end;
          until (LastKey=27) or ((LastKey=13) or (LastKey=32));
          CloseWindow;
          WriteColourAt(25, 1, SetuArea17, PadRight(GetDisk(SetuArea19), 12));
          FormatHelpListFiles(8);
          LastKey := 0;                                               { Check the keyboard input. }
        end;
        2: begin
          ToggleOnOff(25, 2, SwapMode);
        end;
        3: begin
          UserArea12 := DrawWinPick4(25, 3, ord(SetuArea17), SetuArea18, 4, 1095, UserArea44Count);
        end;
        4: begin
          PbFiArea := SetuArea20 div 500;
          UserArea12 := DrawWinPick4(25, 4, ord(SetuArea17), SetuArea18, 3, 128, PbFiArea);
          if PbFiArea<10 then begin
            PbFiArea := 10;
          end else if PbFiArea>128 then begin
            PbFiArea := 128;
          end;
          if 500*PbFiArea<>SetuArea20 then begin
            { Check the largest free heap block. }
            if (500*PbFiArea>SetuArea20) and (500*PbFiArea-SetuArea20>maxavail+10000) then begin
              TermKeysUpdateTermKeys19('Not enough memory', 1);
            end else begin
              if ScrArea11<>nil then begin
                freemem(ScrArea11, SetuArea20);
              end;
              if BaudRates<>nil then begin
                freemem(BaudRates, SetuArea20);
              end;
              SetuArea20 := 500*PbFiArea;
              ModemEdUpdateMemory2;
            end;
          end;
          FormatHelpListFiles(8);
          { Display the text with its screen attribute. }
          WriteColourAt(25, 4, SetuArea17, LongStr(SetuArea20 div 500)+' ');
        end;
        5: begin
          ToggleOnOff(25, 5, SetuArea21);
          if SetuArea21 then begin
            WriteAt(25, 5, '24-hour');
          end else begin
            WriteAt(25, 5, '12-hour');
          end;
          MenuArea := SetuArea21;
        end;
        6: begin
          PbFiArea := PbSeArea57;
          ModemEdUpdateModemEd8(PbSeArea57);
          { Display the text with its screen attribute. }
          WriteColourAt(25, 6, SetuArea17, PadRight(LongStr(PbSeArea57), 3));
          WriteAt(30, 6, PadRight(GetCountry5(PbSeArea57), 40));
          if (PbFiArea<>PbSeArea57) and ConfirmChoice('Install international prefix and phoneconvert', 0, 1) then begin
            PbServUpdatePbServ4;
            PbServUpdatePbServ2;
            PbSeArea106 := GetCountry6(PbSeArea57);
          end;
          FormatHelpListFiles(8);
          LastKey := 0;
        end;
        7: begin
          PbFiArea := SetuArea22;
          UserArea12 := DrawWinPick3(25, 7, ord(SetuArea17), SetuArea18, 3, 255, SetuArea22);
          if SetuArea22<5 then begin
            SetuArea22 := 5;
          end;
          { Display the text with its screen attribute. }
          WriteColourAt(25, 7, SetuArea17, LongStr(word(SetuArea22)));
          if UserArea12<>27 then begin
            UserArea12 := GetTermEng3(30, 7, 20, SetuArea23);
          end;
        end;
        8: begin
          UserArea12 := DrawWinPick6(25, 8, ord(SetuArea17), SetuArea18, 10, pointer(1000000000), SetuArea24);
        end;
        9: begin
          UserArea12 := WinPickGetAscii(40, 2, ord(ModeArea38), UserArea26, UserArea28, ord(UserArea27), FileArea29, 0);
          WriteColourAt(25, 9, SetuArea17, FileArea29);               { Display the text with its screen attribute. }
        end;
        10: begin
          UserArea12 := WinPickGetAscii(40, 2, ord(ModeArea38), UserArea26, UserArea28, ord(UserArea27), SetuArea25, 0);
          WriteColourAt(25, 10, SetuArea17, SetuArea25);
          WinPArea2 := SetuArea25;
        end;
        11: begin
          UserArea12 := DrawWinPick3(25, 11, ord(SetuArea17), SetuArea18, 3, 255, SetuArea26);
        end;
        12: begin
          UserArea12 := DrawWinPick3(25, 12, ord(SetuArea17), SetuArea18, 3, 100, PbSeArea56);
        end;
        13: begin
          UserArea12 := DrawWinPick4(25, 13, ord(SetuArea17), SetuArea18, 4, 1024, SetuArea27);
        end;
        14: begin
          UserArea12 := DrawWinPick4(25, 14, ord(SetuArea17), SetuArea18, 5, 65535, ScrArea18);
        end;
        15: begin
          if StarArea12<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            WinPArea11 := 1;
            WinPArea12 := false;
            PbFiArea2 := ZeroPad(SetuArea28 div 60, 2)+':'+ZeroPad(SetuArea28 mod 60, 2);
            UserArea12 := WinPickGetWinPick22(25, 15, SetuArea17, char(SetuArea18), 5, PbFiArea2, WinPArea+[58]);
            TermEngUpdateTermEng29(PbFiArea2, SetuArea28);
            { Display the text with its screen attribute. }
            WriteColourAt(25, 15, SetuArea17, ZeroPad(SetuArea28 div 60, 2)+':'+ZeroPad(SetuArea28 mod 60, 2));
            if UserArea12<>27 then begin
              PbFiArea2 := ZeroPad(SetuArea29 div 60, 2)+':'+ZeroPad(SetuArea29 mod 60, 2);
              UserArea12 := WinPickGetWinPick22(33, 15, SetuArea17, char(SetuArea18), 5, PbFiArea2, WinPArea+[58]);
              TermEngUpdateTermEng29(PbFiArea2, SetuArea29);
              WriteColourAt(33, 15, SetuArea17, ZeroPad(SetuArea29 div 60, 2)+':'+ZeroPad(SetuArea29 mod 60, 2));
            end;
            WinPArea12 := true;
          end;
        end;
        16: begin
          UserArea12 := DrawWinPick3(25, 16, ord(SetuArea17), SetuArea18, 2, 24, DialArea37);
        end;
        17: begin
          UserArea12 := GetWinPick9(34, 17, ord(SetuArea17), SetuArea18, SetuArea33);
          StrUArea := PbSeArea58;
          if UserArea12=13 then begin
            UserArea12 := GetWinPick9(45, 17, ord(SetuArea17), SetuArea18, SetuArea32);
          end;
          WinPArea19 := ScrArea19;
          if UserArea12=13 then begin
            UserArea12 := GetWinPick9(53, 17, ord(SetuArea17), SetuArea18, SetuArea30);
          end;
          NodeArea7 := DialArea38;
          if UserArea12=13 then begin
            UserArea12 := GetWinPick9(61, 17, ord(SetuArea17), SetuArea18, SetuArea31);
          end;
          MenuArea2 := ProtArea20;
          if UserArea12=13 then begin
            UserArea12 := WinPickGetAscii(40, 2, ord(ModeArea38), UserArea26, UserArea28, ord(UserArea27), CallArea16, 0);
          end;
          WriteColourAt(70, 17, SetuArea17, CallArea16);              { Display the text with its screen attribute. }
          FormatHelpListFiles(8);
        end;
        18: begin
          SetupGenFreeBufferTime(ScrArea20);
        end;
        19: begin
          SetupGenFreeBufferTime(PbSeArea59);
        end;
        20: begin
          ToggleYesNo(25, 20, SetuArea34);
        end;
        21: begin
          UserArea12 := WinPickGetAscii(40, 2, ord(ModeArea38), UserArea26, UserArea28, ord(UserArea27), ProtArea21, 0);
          WriteColourAt(25, 21, SetuArea17, ProtArea21);              { Display the text with its screen attribute. }
        end;
        22: begin
          inc(SetuArea39);
          if SetuArea39>4 then begin
            SetuArea39 := 1;
          end;
          DgroArea256 := SetuArea39;
          WriteColourAt(25, 22, SetuArea17, LongStr(word(SetuArea39)));
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


{ Dispatch on SetuArea113 and call OpenWindow, ProcessWindows. }
procedure SetupGenUpdateSetupGen20;

  { Dispatch on Arg13. }
  function GetSetupGenHelp(Arg13: byte): TStr20;

  begin
    case Arg13 of
      1: begin
        GetSetupGenHelp := 'Alt-Z for Help';
      end;
      2: begin
        GetSetupGenHelp := 'dsrdtr cd sdrd ctsrtsri';
      end;
      3: begin
        GetSetupGenHelp := 'System name';
      end;
      4: begin
        GetSetupGenHelp := 'Async Modem COM2 8N1';
      end;
    end;
  end;


  { Dispatch on Arg13 and call OpenWindow, ProcessWindows. }
  function ShowSetupGenStatus2(Arg13: byte): TStr35;

  begin
    case Arg13 of
      1: begin
        ShowSetupGenStatus2 := 'Time 11:59:59';
      end;
      2: begin
        ShowSetupGenStatus2 := 'Online 15:59 (min/sec)';
      end;
      3: begin
        ShowSetupGenStatus2 := PadRight(CallArea17, 5)+StrUtilDeleteText4(375);
      end;
      4: begin
        ShowSetupGenStatus2 := 'Online 00:15 (hour/min)';
      end;
      5: begin
        ShowSetupGenStatus2 := PadRight(UserArea54, 5)+StrUtilDeleteText4(UserArea55*375 div 1000);
      end;
      6: begin
        ShowSetupGenStatus2 := ' x=  80  y=  24';
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-37, 10, char(CentreCol+37), char(15), UserArea26, UserArea28, 3, 1, UserArea27,
  ' General options 2 ');
  UserArea76 := UserArea26;
  ProcessWindows(23, 1, 23, 4, ord(DialArea4));
  WriteAt(23, 0, ModeArea2);
  WriteAt(23, 5, ModeArea3);
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Status start offline');
  WriteAt(2, 2, 'Status start online');
  WriteAt(2, 3, 'Status end offline');
  WriteAt(2, 4, 'Status end online');
  PutCellAttr(2, 1, ModeArea37);
  PutCellAttr(3, 2, ModeArea37);
  PutCellAttr(4, 3, ModeArea37);
  PutCellAttr(6, 4, ModeArea37);
  UserArea76 := SetuArea17;
  WriteAt(25, 1, GetSetupGenHelp(SetuArea35));
  WriteAt(25, 2, GetSetupGenHelp(SetuArea36));
  WriteAt(25, 3, ShowSetupGenStatus2(SetuArea37));
  WriteAt(25, 4, ShowSetupGenStatus2(SetuArea38));
  FormatHelpListFiles(10);
  repeat
    HostArea27 := 83;
    ModeArea22 := 84;
    ModeArea23 := 65;
    ModeArea24 := 85;
    SetHelpTopic('GENERALM.HLP', '^hGeneral options 2');              { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 4, SetuArea113, ord(ModeArea38), 1, 22, 1);
    if LastKey=13 then begin
      case SetuArea113 of
        1: begin
          inc(SetuArea35);
          if SetuArea35>4 then begin
            SetuArea35 := 1;
          end;
          WriteAt(25, 1, PadRight(GetSetupGenHelp(SetuArea35), 25));
          FidoArea23 := SetuArea35;
        end;
        2: begin
          inc(SetuArea36);
          if SetuArea36>4 then begin
            SetuArea36 := 1;
          end;
          WriteAt(25, 2, PadRight(GetSetupGenHelp(SetuArea36), 25));
          FidoArea23 := SetuArea36;
        end;
        3: begin
          inc(SetuArea37);
          if SetuArea37>6 then begin
            SetuArea37 := 1;
          end;
          WriteAt(25, 3, PadRight(ShowSetupGenStatus2(SetuArea37), 35));
          ExtPArea31 := SetuArea37;
        end;
        4: begin
          inc(SetuArea38);
          if SetuArea38>6 then begin
            SetuArea38 := 1;
          end;
          WriteAt(25, 4, PadRight(ShowSetupGenStatus2(SetuArea38), 35));
          ExtPArea31 := SetuArea38;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


{ Update UserArea76, CallArea4, ModeArea29 and call OpenWindow. }
procedure ShowSetupGenHelp;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 2, char(CentreCol+38), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' External support ');
  UserArea76 := UserArea28;
  WriteAt(3, 15, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
  WriteAt(3, 16, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
  WriteAt(3, 17, '!Q=Ask  !F=FileName  !CD=Cd first !25,!30,!43,!50=Lines');
  WriteAt(3, 18, '@HELP for online help');
  for CallArea4 := 1 to 12 do begin
    UserArea76 := UserArea28;
    WriteAt(3, CallArea4+1, 'F'+LongStr(CallArea4));
    if CallArea4<10 then begin
      PutCellAttr(4, CallArea4+1, ModeArea37);
    end;
    UserArea76 := SetuArea17;
    WriteAt(9, CallArea4+1, CnstArea33View[CallArea4]);
    WriteAt(15, CallArea4+1, CnstArea58View[CallArea4]);
  end;
  PutCellAttr(5, 11, ModeArea37);
  FormatHelpListFiles(11);
  repeat
    ModeArea29 := 48;
    for CallArea4 := 1 to 9 do begin
      CnstArea3View[CallArea4] := char(CallArea4+48);
    end;
    SetHelpTopic('GENERALM.HLP', '^hExternal support^n');             { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(2, 12, SetuArea114, ord(ModeArea38), 2, 6, 1);
    if LastKey=13 then begin
      UserArea12 := 13;
      if SetuArea114<=10 then begin
        UserArea12 := GetTermEng3(9, SetuArea114+1, 4, CnstArea33View2[SetuArea114].a);
      end;
      if UserArea12=13 then begin
        UserArea12 := GetTermEng3(15, SetuArea114+1, 60, CnstArea58View2[SetuArea114].a);
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;


{ Dispatch on SetuArea111 and call OpenWindow, WriteAt. }
procedure SetupGenUpdateSave;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol, 10, char(CentreCol+22), char(15), UserArea26, UserArea28, 3, 1, UserArea27, ' General options ');
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Options 1');
  WriteAt(2, 2, 'Options 2');
  WriteAt(2, 3, 'External support');
  WriteAt(2, 4, 'Save configuration');
  ColourRect(10, 1, 10, 2, ord(ModeArea37));
  ColourRect(2, 3, 2, 4, ord(ModeArea37));
  repeat
    FormatHelpListFiles(7);
    SetHelpTopic('GENERALM.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    HostArea27 := 49;
    ModeArea22 := 50;
    ModeArea23 := 69;
    ModeArea24 := 83;
    LastKey := PickItem(1, 4, SetuArea111, ord(ModeArea38), 1, 0, 1);
    if LastKey=13 then begin
      case SetuArea111 of
        1: begin
          RunSetupGen3;
        end;
        2: begin
          SetupGenUpdateSetupGen20;
        end;
        3: begin
          ShowSetupGenHelp;
        end;
        4: begin
          TermKeysSetWrite(1);
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


{ Dispatch on SetuArea116 and call OpenWindow, ProcessWindows. }
procedure RunSetupGen4;
var
  Value: byte;

  { Call WriteAt. }
  procedure DrawSetupGen;

  begin
    UserArea76 := SetuArea17;
    WriteAt(23, 1, OnOff(boolean(SetuArea40)));
    WriteAt(23, 2, OnOff(boolean(SetuArea41)));
    WriteAt(23, 3, OnOff(boolean(ExtPArea38)));
    WriteAt(23, 4, OnOff(EngArea52));
    WriteAt(23, 5, OnOff(boolean(SetuArea42)));
    WriteAt(23, 6, OnOff(boolean(SetuArea43)));
    WriteAt(23, 7, OnOff(boolean(SetuArea44)));
    WriteAt(23, 8, OnOff(boolean(SetuArea45)));
    WriteAt(23, 9, OnOff(boolean(SetuArea46)));
    WriteAt(23, 10, OnOff(boolean(StarArea44)));
    WriteAt(23, 11, OnOff(boolean(SetuArea47)));
    WriteAt(23, 12, OnOff(boolean(SetuArea48)));
    WriteAt(23, 13, OnOff(boolean(SetuArea49)));
    WriteAt(23, 14, OnOff(boolean(SetuArea50)));
    WriteAt(23, 15, OnOff(boolean(SetuArea51)));
    WriteAt(23, 16, OnOff(boolean(DialArea39)));
    WriteAt(23, 17, OnOff(boolean(SetuArea52)));
    WriteAt(23, 18, OnOff(boolean(SetuArea53)));
    WriteAt(23, 19, OnOff(boolean(DialArea40)));
    WriteAt(23, 20, OnOff(boolean(SetuArea54)));
    WriteAt(23, 21, OnOff(boolean(SetuArea55)));
    WriteAt(23, 22, OnOff(boolean(SetuArea56)));
    WriteAt(49, 1, OnOff(boolean(SetuArea57)));
    WriteAt(49, 2, OnOff(boolean(StarArea45)));
    WriteAt(49, 3, OnOff(boolean(SetuArea58)));
    WriteAt(49, 4, OnOff(boolean(SetuArea59)));
    WriteAt(49, 5, OnOff(boolean(SetuArea60)));
    WriteAt(49, 6, OnOff(boolean(SetuArea61)));
    WriteAt(49, 7, OnOff(boolean(SetuArea62)));
    WriteAt(49, 8, OnOff(boolean(SetuArea63)));
    WriteAt(49, 9, OnOff(SetuArea64));
    WriteAt(49, 11, OnOff(SetuArea65));
    WriteAt(49, 12, OnOff(boolean(SetuArea66)));
    WriteAt(49, 13, OnOff(boolean(SetuArea67)));
    WriteAt(49, 14, OnOff(boolean(EngArea53)));
    WriteAt(49, 15, OnOff(boolean(SetuArea68)));
    WriteAt(49, 16, OnOff(boolean(SetuArea69)));
    WriteAt(49, 18, OnOff(boolean(PbSeArea82)));
    WriteAt(49, 19, OnOff(boolean(SetuArea70)));
    WriteAt(49, 20, OnOff(boolean(SetuArea71)));
    WriteAt(49, 21, OnOff(boolean(SetuArea72)));
    WriteAt(49, 22, OnOff(boolean(SetuArea73)));
    WriteAt(75, 1, OnOff(SetuArea74));
    WriteAt(75, 2, OnOff(SetuArea75));
    WriteAt(75, 3, OnOff(SetuArea76));
    WriteAt(75, 4, OnOff(boolean(SetuArea77)));
    WriteAt(75, 6, OnOff(boolean(SetuArea78)));
    WriteAt(75, 7, OnOff(SetuArea79));
    WriteAt(75, 10, OnOff(boolean(SetuArea80)));
    WriteAt(75, 11, OnOff(boolean(FidoArea33)));
    WriteAt(75, 12, OnOff(boolean(SetuArea81)));
    WriteAt(75, 13, OnOff(boolean(SetuArea82)));
    WriteAt(75, 14, OnOff(boolean(SetuArea83)));
    WriteAt(75, 15, OnOff(boolean(FileArea30)));
    WriteAt(75, 16, OnOff(PbSeArea83));
    WriteAt(75, 17, OnOff(boolean(SetuArea84)));
    WriteAt(75, 18, OnOff(boolean(SetuArea85)));
    WriteAt(75, 19, OnOff(boolean(IemsArea12)));
    WriteAt(75, 20, OnOff(boolean(SetuArea86)));
  end;


  { Dispatch on SetuArea116 and call MouseDrvUpdateMouseDrv16, MouseDrvUpdateMouseDrv17. }
  procedure ShowSetupGenCapture;

  begin
    if EngArea52 then begin
      StarArea2 := StarArea2 or 1;
    end else begin
      StarArea2 := StarArea2 and 254;
    end;
    WinPArea8 := SetuArea78;
    if SetuArea78<>0 then begin
      MouseDrvUpdateMouseDrv16;
    end else begin
      MouseDrvUpdateMouseDrv17;
    end;
    EngArea32 := SetuArea64;
    OpCrArea5 := ExtendedKeyboard and SetuArea79;
    EngArea29 := SetuArea74;
    EngArea30 := SetuArea75;
    EngArea31 := SetuArea76;
    SessArea11 := SetuArea65;
    DgroArea252 := SetuArea44;
    DgroArea262 := SetuArea40;
    ExtPArea26 := SetuArea40;
    if ExtPArea26<>0 then begin
      RunWindows3;
    end else begin
      RunWindows4;
    end;
  end;


begin
  Value := ExtPArea26;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea26, UserArea28, 3, 0, UserArea27, '');
  UserArea76 := UserArea26;
  ProcessWindows(21, 1, 21, 22, ord(DialArea4));
  ProcessWindows(27, 1, 27, 22, ord(DialArea4));
  ProcessWindows(47, 1, 47, 22, ord(DialArea4));
  ProcessWindows(53, 1, 53, 22, ord(DialArea4));
  ProcessWindows(73, 1, 73, 22, ord(DialArea4));
  WriteAt(21, 0, ModeArea2);
  WriteAt(21, 23, ModeArea3);
  WriteAt(27, 0, ModeArea2);
  WriteAt(27, 23, ModeArea3);
  WriteAt(47, 0, ModeArea2);
  WriteAt(47, 23, ModeArea3);
  WriteAt(53, 0, ModeArea2);
  WriteAt(53, 23, ModeArea3);
  WriteAt(73, 0, ModeArea2);
  WriteAt(73, 23, ModeArea3);
  WriteAt(61, 0, HostArea4+' Toggles '+HostArea3);
  ColourRect(62, 0, 70, 0, ord(UserArea27));
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Blind support');
  WriteAt(2, 2, 'Deaf support');
  WriteAt(2, 3, 'Blind transfer');
  WriteAt(2, 4, 'Sound');
  WriteAt(2, 5, 'Connect alarm');
  WriteAt(2, 6, 'Transfer then beep');
  WriteAt(2, 7, 'Key click');
  WriteAt(2, 8, 'Show ScrollText');
  WriteAt(2, 9, 'Opening screen');
  WriteAt(2, 10, 'Closing screen');
  WriteAt(2, 11, 'Ask start device');
  WriteAt(2, 12, 'Start in phone');
  WriteAt(2, 13, 'Start in top');
  WriteAt(2, 14, 'Ask phone');
  WriteAt(2, 15, 'Phonebook after');
  WriteAt(2, 16, 'Jump back to phone');
  WriteAt(2, 17, 'Dialer auto untag');
  WriteAt(2, 18, 'Quick dialing bar');
  WriteAt(2, 19, 'Return aborts');
  WriteAt(2, 20, 'Show big CONNECT');
  WriteAt(2, 21, 'Numlock carrier');
  WriteAt(2, 22, 'Private dialing');
  WriteAt(29, 1, 'Auto save config');
  WriteAt(29, 2, 'Auto save history');
  WriteAt(29, 3, 'Auto update baud');
  WriteAt(29, 4, 'Backup cfg/phone');
  WriteAt(29, 5, 'Second backup');
  WriteAt(29, 6, 'Save before dial');
  WriteAt(29, 7, 'Save scrollback');
  WriteAt(29, 8, 'Save tagfile');
  WriteAt(29, 9, 'Open logfile');
  WriteAt(29, 11, 'Auto-open capture');
  WriteAt(29, 12, 'Overwrite capture');
  WriteAt(29, 13, 'Append capture');
  WriteAt(29, 14, 'Ctrl in capture');
  WriteAt(29, 15, 'Capture keystroke');
  WriteAt(29, 16, 'Special capture');
  WriteAt(29, 18, 'Hide passwords');
  WriteAt(29, 19, 'Password checking');
  WriteAt(29, 20, 'Crypt cfg/fon');
  WriteAt(29, 21, 'Ask at Alt-X');
  WriteAt(29, 22, 'Ask at Alt-H');
  WriteAt(55, 1, 'Show when Ctrl');
  WriteAt(55, 2, 'Show when Alt');
  WriteAt(55, 3, 'Show when Ctrl+Sh');
  WriteAt(55, 4, 'Baud in status');
  WriteAt(55, 6, 'Mouse');
  WriteAt(55, 7, 'Enhanced keyboard');
  WriteAt(55, 10, 'Flush Cache');
  WriteAt(55, 11, 'Import descript.');
  WriteAt(55, 12, 'RegInfo bright');
  WriteAt(55, 13, 'Select Sort');
  WriteAt(55, 14, 'Shell information');
  WriteAt(55, 15, 'Tag advance');
  WriteAt(55, 16, 'Transfer info');
  WriteAt(55, 17, 'Transfer slice');
  WriteAt(55, 18, 'Wrap word in chat');
  WriteAt(55, 19, 'EMSI debug info');
  WriteAt(55, 20, 'Alt-K infoscreen');
  WriteAt(55, 22, 'Reset toggles');
  DrawSetupGen;
  repeat
    if SetuArea115=1 then begin
      FormatHelpListFiles(12);
      repeat
        ModeArea := 1;
        ModeArea35Count := 21823819;
        SetuArea15 := 17760265;
        SetuArea16 := 32;
        SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        LastKey := PickItem(1, 22, SetuArea116, ord(ModeArea38), 1, 20, 1);
        if (SetuArea78<>0) and (WinPArea10<>0) then begin
          if FileArea27>='1' then begin
            LastKey := 271;
          end else if FileArea27>=#27 then begin
            LastKey := 9;
          end else begin
            LastKey := 13;                                            { Check the keyboard input. }
          end;
        end;
        if (LastKey=32) or (LastKey=13) then begin
          case SetuArea116 of
            1: begin
              ToggleOnOff(23, 1, SetuArea40);
              ShowSetupGenCapture;
            end;
            2: begin
              ToggleOnOff(23, 2, SetuArea41);
            end;
            3: begin
              ToggleOnOff(23, 3, ExtPArea38);
            end;
            4: begin
              if StarArea12<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 4, EngArea52);
                ShowSetupGenCapture;
              end;
            end;
            5: begin
              if StarArea12<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 5, SetuArea42);
              end;
            end;
            6: begin
              ToggleOnOff(23, 6, SetuArea43);
            end;
            7: begin
              ToggleOnOff(23, 7, SetuArea44);
              ShowSetupGenCapture;
            end;
            8: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 8, SetuArea45);
              end;
            end;
            9: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 9, SetuArea46);
              end;
            end;
            10: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 10, StarArea44);
              end;
            end;
            11: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 11, SetuArea47);
              end;
            end;
            12: begin
              ToggleOnOff(23, 12, SetuArea48);
            end;
            13: begin
              ToggleOnOff(23, 13, SetuArea49);
            end;
            14: begin
              ToggleOnOff(23, 14, SetuArea50);
            end;
            15: begin
              ToggleOnOff(23, 15, SetuArea51);
            end;
            16: begin
              ToggleOnOff(23, 16, DialArea39);
            end;
            17: begin
              ToggleOnOff(23, 17, SetuArea52);
            end;
            18: begin
              ToggleOnOff(23, 18, SetuArea53);
            end;
            19: begin
              ToggleOnOff(23, 19, DialArea40);
            end;
            20: begin
              ToggleOnOff(23, 20, SetuArea54);
            end;
            21: begin
              ToggleOnOff(23, 21, SetuArea55);
            end;
            22: begin
              ToggleOnOff(23, 22, SetuArea56);
            end;
          end;
        end;
      { Check the keyboard input. }
      until (LastKey=27) or ((LastKey=9) or ((LastKey=271) or ((LastKey=331) or (LastKey=333))));
    end else if SetuArea115=2 then begin
      if SetuArea116>22 then begin
        SetuArea116 := 22;
      end;
      FormatHelpListFiles(13);
      repeat
        ModeArea := 1;
        ModeArea35Count := 21823819;
        SetuArea15 := 17760265;
        SetuArea16 := 32;
        SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        ModeArea16 := 0;
        ModeArea20 := 0;
        LastKey := PickItem(1, 22, SetuArea116, ord(ModeArea38), 28, 46, 1);
        if (SetuArea78<>0) and (WinPArea10<>0) then begin
          if FileArea27<=#26 then begin
            LastKey := 271;
          end else if FileArea27>='1' then begin
            LastKey := 9;                                             { Check the keyboard input. }
          end else begin
            LastKey := 13;
          end;
        end;
        if (LastKey=32) or (LastKey=13) then begin
          case SetuArea116 of
            1: begin
              ToggleOnOff(49, 1, SetuArea57);
              TermKeysSetWrite(1);
            end;
            2: begin
              ToggleOnOff(49, 2, StarArea45);
            end;
            3: begin
              ToggleOnOff(49, 3, SetuArea58);
            end;
            4: begin
              ToggleOnOff(49, 4, SetuArea59);
            end;
            5: begin
              ToggleOnOff(49, 5, SetuArea60);
            end;
            6: begin
              ToggleOnOff(49, 6, SetuArea61);
            end;
            7: begin
              ToggleOnOff(49, 7, SetuArea62);
            end;
            8: begin
              ToggleOnOff(49, 8, SetuArea63);
            end;
            9: begin
              ToggleOnOff(49, 9, SetuArea64);
              ShowSetupGenCapture;
            end;
            11: begin
              ToggleOnOff(49, 11, SetuArea65);
              ShowSetupGenCapture;
            end;
            12: begin
              ToggleOnOff(49, 12, SetuArea66);
              SetuArea67 := 0;
              { Display the text with its screen attribute. }
              WriteColourAt(49, 13, SetuArea17, OnOff(boolean(SetuArea67)));
            end;
            13: begin
              ToggleOnOff(49, 13, SetuArea67);
              SetuArea66 := 0;
              WriteColourAt(49, 12, SetuArea17, OnOff(boolean(SetuArea66)));
            end;
            14: begin
              ToggleOnOff(49, 14, EngArea53);
            end;
            15: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 15, SetuArea68);
              end;
            end;
            16: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 16, SetuArea69);
              end;
            end;
            18: begin
              if StarArea12<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 18, PbSeArea82);
              end;
            end;
            19: begin
              ToggleOnOff(49, 19, SetuArea70);
            end;
            20: begin
              if StarArea12<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 20, SetuArea71);
              end;
            end;
            21: begin
              ToggleOnOff(49, 21, SetuArea72);
            end;
            22: begin
              ToggleOnOff(49, 22, SetuArea73);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until (LastKey=27) or ((LastKey=9) or ((LastKey=271) or ((LastKey=331) or (LastKey=333))));
    end else if SetuArea115=3 then begin
      if SetuArea116>22 then begin
        SetuArea116 := 22;
      end;
      FormatHelpListFiles(14);
      repeat
        ModeArea := 1;
        ModeArea35Count := 21823819;
        SetuArea15 := 17760265;
        SetuArea16 := 32;
        SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        ProtArea7 := 0;
        HostArea24 := 0;
        HostArea25 := 0;
        SetuArea14 := 0;
        LastKey := PickItem(1, 22, SetuArea116, ord(ModeArea38), 54, 72, 1);
        if (SetuArea78<>0) and (WinPArea10<>0) then begin
          if FileArea27<=#26 then begin
            LastKey := 9;                                             { Check the keyboard input. }
          end else if FileArea27<='0' then begin
            LastKey := 271;
          end else begin
            LastKey := 13;
          end;
        end;
        if (LastKey=32) or (LastKey=13) then begin
          case SetuArea116 of
            1: begin
              ToggleOnOff(75, 1, SetuArea74);
              ShowSetupGenCapture;
            end;
            2: begin
              ToggleOnOff(75, 2, SetuArea75);
              ShowSetupGenCapture;
            end;
            3: begin
              ToggleOnOff(75, 3, SetuArea76);
              ShowSetupGenCapture;
            end;
            4: begin
              ToggleOnOff(75, 4, SetuArea77);
            end;
            6: begin
              ToggleOnOff(75, 6, SetuArea78);
              ShowSetupGenCapture;
            end;
            7: begin
              ToggleOnOff(75, 7, SetuArea79);
              ShowSetupGenCapture;
            end;
            10: begin
              ToggleOnOff(75, 10, SetuArea80);
            end;
            11: begin
              ToggleOnOff(75, 11, FidoArea33);
            end;
            12: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(75, 12, SetuArea81);
              end;
            end;
            13: begin
              ToggleOnOff(75, 13, SetuArea82);
            end;
            14: begin
              ToggleOnOff(75, 14, SetuArea83);
            end;
            15: begin
              ToggleOnOff(75, 15, FileArea30);
            end;
            16: begin
              ToggleOnOff(75, 16, PbSeArea83);
            end;
            17: begin
              ToggleOnOff(75, 17, SetuArea84);
            end;
            18: begin
              ToggleOnOff(75, 18, SetuArea85);
            end;
            19: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(75, 19, IemsArea12);
              end;
            end;
            20: begin
              ToggleOnOff(75, 20, SetuArea86);
            end;
            22: begin
              if ConfirmChoice('Are you sure ?', 0, 0) then begin
                PbServUpdatePbServ5;
                ShowSetupGenCapture;
                DrawSetupGen;
              end;
              FormatHelpListFiles(14);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until (LastKey=27) or ((LastKey=9) or ((LastKey=271) or ((LastKey=331) or (LastKey=333))));
    end;
    if (LastKey=9) or (LastKey=333) then begin
      inc(SetuArea115);
    end else if (LastKey=271) or (LastKey=331) then begin
      dec(SetuArea115);
    end;
    if SetuArea115<1 then begin
      SetuArea115 := 3;
    end else if SetuArea115>3 then begin
      SetuArea115 := 1;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  CloseWindow;
  if ExtPArea26<>0 then begin
    ZmodArea9 := false;
    PbSeArea83 := false;
  end;
  if (Value<>0) and (ExtPArea26=0) then begin
    CloseWindow;
  end else if (ExtPArea26<>0) and (Value=0) then begin
    WinPickUpdateWinPick17;
  end;
end;


{ Write "Change manual directory". }
procedure SetupGenUpdateSetupGen22;

  { Dispatch on SetuArea118 and call OpenWindow, ProcessWindows. }
  procedure SetupGenUpdateSetupGen21;

    { Update UserArea76, CallArea4, CnstArea3View and call WinPickUpdateWinPick17. }
    procedure SetupGenUpdateDownload2;

    begin
      WinPickUpdateWinPick17;
      { Save the screen for the dialogue. }
      OpenWindow(2, 5, char(60), char(14), UserArea26, UserArea28, 3, 1, UserArea27, ' Download paths ');
      UserArea76 := UserArea26;
      WriteAt(5, 0, ModeArea2);
      WriteAt(5, 9, ModeArea3);
      ProcessWindows(5, 1, 5, 8, ord(DialArea4));
      UserArea76 := UserArea28;
      for CallArea4 := 1 to 8 do begin
        WriteColourAt(3, ord(CallArea4Ch), ModeArea37, LongStr(CallArea4));
        WriteColourAt(7, ord(CallArea4Ch), SetuArea17, CnstArea23View[CallArea4]);
      end;
      repeat
        if SetuArea87>0 then begin
          WriteColourAt(1, SetuArea87, ModeArea37, FileArea29);       { Display the text with its screen attribute. }
        end;
        for CallArea4 := 1 to 8 do begin
          CnstArea3View[CallArea4] := char(CallArea4+48);
          HelpArea2 := 'Download directories, that can be selected for each phone entry';
        end;
        SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, 8, FileArea19, ord(ModeArea38), 1, 4, 0);
        if LastKey=13 then begin
          repeat
            SetuArea8 := 1;
            UserArea12 := WinPickGetWinPick22(7, ord(FileArea19), SetuArea17, char(SetuArea18), 45, CnstArea23View[ord(
  FileArea19)], SetuArea-SetuArea2);
            SetuArea8 := 0;
            CnstArea23View[ord(FileArea19)] := AddBackslash(TrimChars(CnstArea23View[ord(FileArea19)], [32]));
            { Display the text with its screen attribute. }
            WriteColourAt(7, ord(FileArea19), SetuArea17, CnstArea23View[ord(FileArea19)]);
          until TermScrFindDirectory(CnstArea23View[ord(FileArea19)]);
        end;
      until LastKey=27;
      LastKey := 0;
      CloseWindow;
      WinPickUpdateWinPick18;
    end;


    { Dispatch on SetuArea118 and call WriteAt, OpenWindow. }
    procedure ShowSetupGenDirectory;

    begin
      UserArea76 := SetuArea17;
      WriteAt(23, 1, ModemEdGetModemEd2(SetuArea87));
      for CallArea4 := 1 to 19 do begin
        WriteAt(2, CallArea4+3, PadRight(CnstArea59View[CallArea4], 12));
        WriteAt(23, CallArea4+3, PadRight(CnstArea45View[CallArea4].a, 46));
      end;
    end;


  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Download manager ');
    UserArea76 := UserArea26;
    ProcessWindows(21, 1, 21, 22, ord(DialArea4));
    WriteAt(21, 0, ModeArea2);
    WriteAt(21, 23, ModeArea3);
    WriteColourAt(0, 3, UserArea26, UserArea11+RepeatChar(ord(UserArea10), 78)+SmarArea3);
    WriteAt(21, 3, CfgArea);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'D', 'Default download');
    TermKeysUpdateTermKeys16(2, 2, 'O', 'Download paths');
    ShowSetupGenDirectory;
    repeat
      PbFiArea2 := 'DO';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      FormatHelpListFiles(16);
      SetuArea9 := 0;
      ModeArea14 := 0;
      LastKey := PickItem(1, 22, SetuArea118, ord(ModeArea38), 1, 20, 1);
      SetuArea8 := 1;
      if LastKey=13 then begin
        case SetuArea118 of
          1: begin
            WriteColourAt(1, SetuArea87+1, UserArea28, ' ');          { Display the text with its screen attribute. }
            ModemEdUpdateDownload2(SetuArea87);
            ExtPArea29 := SetuArea87;
            WriteColourAt(23, 1, SetuArea17, PadRight(ModemEdGetModemEd2(SetuArea87), 45));
          end;
          2: begin
            SetupGenUpdateDownload2;
          end;
          4..22: begin
            UserArea12 := GetTermEng3(2, SetuArea118, 12, CnstArea59View2[SetuArea118-3].a);
            if UserArea12=13 then begin
              repeat
                UserArea12 := WinPickGetWinPick22(23, SetuArea118, SetuArea17, char(SetuArea18), 45,
  CnstArea45View[SetuArea118-3].a, SetuArea-SetuArea2);
                CnstArea45View[SetuArea118-3].a := AddBackslash(TrimChars(CnstArea45View[SetuArea118-3].a, [32]));
                WriteAt(23, SetuArea118, PadRight(CnstArea45View[SetuArea118-3].a, 47));
              until TermScrFindDirectory(CnstArea45View[SetuArea118-3].a);
            end;
            if (SetuArea118=4) and ConfirmChoice('Change all wildcard paths to same', 0, 0) then begin
              for CallArea4 := 2 to 19 do begin
                CnstArea45View[CallArea4].a := PbSeArea120;
              end;
              ShowSetupGenDirectory;
            end;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    SetuArea8 := 0;
    LastKey := 0;
    CloseWindow;
  end;


  { Write "Change manual directory". }
  procedure SetupGenUpdateDirectory;
  var
    Value2: byte;

  begin
    SetuArea8 := 0;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-37, 18, char(CentreCol+37), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Filelist manager ');
    UserArea76 := UserArea26;
    ProcessWindows(22, 1, 22, 3, ord(DialArea4));
    WriteAt(22, 0, ModeArea2);
    WriteAt(22, 4, ModeArea3);
    UserArea76 := UserArea28;
    WriteAt(2, 1, 'Filelists directory');
    WriteAt(2, 2, 'Pack command');
    WriteAt(2, 3, 'Unpack command');
    ColourRect(2, 1, 2, 3, ord(ModeArea37));
    WriteColourAt(24, 1, SetuArea17, FileArea33);                     { Display the text with its screen attribute. }
    WriteAt(24, 2, SetuArea109);
    WriteAt(24, 3, SetuArea110);
    Value2 := 1;
    repeat
      PbFiArea2 := 'FPU';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      SetHelpTopic('FILEPATH.HLP', '^hFilelist manager^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Location of your filelists, !WARNING! must be separate directory';
      HelpArea2 := 'Command to pack your filelist directory';
      HelpArea3 := 'Command to unpack your filelist directory';
      { Check the keyboard input. }
      LastKey := PickItem(1, 3, Value2, ord(ModeArea38), 1, 21, 1);
      if LastKey=13 then begin
        case Value2 of
          1: begin
            repeat
              SetuArea8 := 1;
              UserArea12 := WinPickGetWinPick22(24, 1, SetuArea17, char(SetuArea18), 45, FileArea33, SetuArea-SetuArea2);
              FileArea33 := AddBackslash(TrimChars(FileArea33, [32]));
              WriteAt(24, 1, PadRight(FileArea33, 47));
              SetuArea8 := 0;
            until TermScrFindDirectory(FileArea33) and ((FExpand(FileArea33)<>FExpand(StarArea19)) and (
  FileArea33Value>3));
          end;
          2: begin
            UserArea12 := GetTermEng3(24, 2, 29, SetuArea109);
          end;
          3: begin
            UserArea12 := GetTermEng3(24, 3, 29, SetuArea110);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    SetuArea8 := 1;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Filenames and paths ');
  UserArea76 := UserArea26;
  ProcessWindows(26, 1, 26, 22, ord(DialArea4));
  WriteAt(26, 0, ModeArea2);
  WriteAt(26, 23, ModeArea3);
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'D', 'Download manager');
  TermKeysUpdateTermKeys16(2, 2, 'U', 'Upload directory');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Script directory');
  TermKeysUpdateTermKeys16(2, 4, 'T', 'Translation file');
  TermKeysUpdateTermKeys16(2, 5, 'P', 'Phonebook directory');
  TermKeysUpdateTermKeys16(2, 6, 'C', 'Capture directory');
  TermKeysUpdateTermKeys16(2, 7, 'F', 'Capture file');
  TermKeysUpdateTermKeys16(2, 8, 'L', 'Log file');
  TermKeysUpdateTermKeys16(2, 9, 'E', 'Editor filename');
  TermKeysUpdateTermKeys16(2, 10, 'I', 'Line command');
  TermKeysUpdateTermKeys16(2, 11, 'V', 'Viewer filename');
  TermKeysUpdateTermKeys16(2, 12, 'R', 'Protocol directory');
  TermKeysUpdateTermKeys16(2, 13, 'H', 'Shell directory');
  TermKeysUpdateTermKeys16(2, 14, 'W', 'Swap file');
  TermKeysUpdateTermKeys16(2, 15, 'Y', 'Utility directory');
  TermKeysUpdateTermKeys16(2, 16, 'M', 'Manual directory');
  TermKeysUpdateTermKeys16(2, 17, 'N', 'Run after download');
  TermKeysUpdateTermKeys16(2, 18, 'O', 'Run after upload');
  TermKeysUpdateTermKeys16(2, 19, 'Q', 'QWK reply files');
  TermKeysUpdateTermKeys16(2, 20, 'A', 'Semaphore directory');
  TermKeysUpdateTermKeys16(2, 21, 'X', 'Exit file');
  TermKeysUpdateTermKeys16(2, 22, 'G', 'Filelist manager');
  WriteAt(36, 4, '.XLT');
  WriteAt(36, 7, '.CAP');
  UserArea76 := SetuArea17;
  WriteAt(28, 2, SetuArea88);
  WriteAt(28, 3, ScriArea6);
  WriteAt(28, 4, SetuArea108);
  WriteAt(28, 5, PhonArea16);
  WriteAt(28, 6, SetuArea91);
  WriteAt(28, 7, SetuArea107);
  WriteAt(28, 8, DialArea45);
  WriteAt(28, 9, SetuArea89);
  WriteAt(28, 10, SetuArea102);
  WriteAt(28, 11, PbSeArea131);
  WriteAt(28, 12, SetuArea90);
  WriteAt(28, 13, SetuArea92);
  WriteAt(28, 14, SetuArea93);
  WriteAt(28, 15, SetuArea94);
  WriteAt(28, 16, SetuArea95);
  WriteAt(28, 17, SetuArea98);
  WriteAt(28, 18, SetuArea99);
  WriteAt(28, 19, SetuArea103);
  WriteAt(41, 19, SetuArea104);
  WriteAt(54, 19, SetuArea105);
  WriteAt(67, 19, SetuArea106);
  WriteAt(28, 20, SetuArea100);
  WriteAt(28, 21, SetuArea101);
  repeat
    PbFiArea2 := 'DUSTPCFLEIVRHWYMNOQAXG';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('FILEPATH.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(15);
    ModeArea := 1;
    ModeArea35 := 339;
    LastKey := PickItem(1, 22, SetuArea117, ord(ModeArea38), 1, 25, 1);
    SetuArea8 := 1;
    if (LastKey=13) and (LastKey<>339) or (LastKey=339) and (SetuArea117=4) then begin
      case SetuArea117 of
        1: begin
          SetupGenUpdateSetupGen21;
        end;
        2: begin
          repeat
            UserArea12 := WinPickGetWinPick22(28, 2, SetuArea17, char(SetuArea18), 45, SetuArea88, SetuArea-SetuArea2);
            SetuArea88 := AddBackslash(TrimChars(SetuArea88, [32]));
            WriteAt(28, 2, PadRight(SetuArea88, 47));
          until TermScrFindDirectory(SetuArea88);
        end;
        3: begin
          repeat
            UserArea12 := WinPickGetWinPick22(28, 3, SetuArea17, char(SetuArea18), 45, ScriArea6, SetuArea-SetuArea2);
            ScriArea6 := AddBackslash(TrimChars(ScriArea6, [32]));
            WriteAt(28, 3, PadRight(ScriArea6, 47));
          until TermScrFindDirectory(ScriArea6);
        end;
        4: begin
          if LastKey=339 then begin                                   { Check the keyboard input. }
            SetuArea108Value := 0;
          end else begin
            TermScrWriteClose(SetuArea108Value);
          end;
          ProtArea6 := SetuArea108;
          UserArea76 := SetuArea17;
          WriteAt(28, 4, PadRight(SetuArea108, 8));
        end;
        5: begin
          if TermKeysGetTermKeys22(2) then begin
            repeat
              UserArea12 := WinPickGetWinPick22(28, 5, SetuArea17, char(SetuArea18), 45, PhonArea16, SetuArea-SetuArea2);
              PhonArea16 := AddBackslash(TrimChars(PhonArea16, [32]));
              WriteAt(28, 5, PadRight(PhonArea16, 47));
            until TermScrFindDirectory(PhonArea16);
          end;
        end;
        6: begin
          repeat
            UserArea12 := WinPickGetWinPick22(28, 6, SetuArea17, char(SetuArea18), 45, SetuArea91, SetuArea-SetuArea2);
            SetuArea91 := AddBackslash(TrimChars(SetuArea91, [32]));
            WriteAt(28, 6, PadRight(SetuArea91, 47));
          until TermScrFindDirectory(SetuArea91);
        end;
        7: begin
          UserArea12 := GetTermEng3(28, 7, 8, SetuArea107);
        end;
        8: begin
          UserArea12 := GetTermEng3(28, 8, 45, DialArea45);
        end;
        9: begin
          if ConfirmChoice('Select predefined editor', 0, 1) then begin
            TermCfgUpdateTermCfg6;
            { Display the text with its screen attribute. }
            WriteColourAt(28, 9, SetuArea17, PadRight(SetuArea89, 46));
            WriteAt(28, 10, PadRight(SetuArea102, 20));
          end else begin
            SetuArea8 := 0;
            UserArea12 := GetTermEng3(28, 9, 46, SetuArea89);
            SetuArea8 := 1;
            PbFiArea2 := WordAt(SetuArea89, 1);
            if not GetStrUtil8([58, 92], PbFiArea2) then begin
              PbFiArea2 := FSearch(FaxTablGetFaxTabl2(PbFiArea2), GetEnv('PATH'));
              if PbFiArea2Ch=#0 then begin
                TermKeysUpdateTermKeys19('Not in PATH', 1);
              end;
            end;
          end;
        end;
        10: begin
          SetuArea8 := 0;
          UserArea12 := GetTermEng3(28, 10, 20, SetuArea102);
          SetuArea8 := 1;
        end;
        11: begin
          SetuArea8 := 0;
          UserArea12 := GetTermEng3(28, 11, 46, PbSeArea131);
          SetuArea8 := 1;
        end;
        12: begin
          repeat
            UserArea12 := WinPickGetWinPick22(28, 12, SetuArea17, char(SetuArea18), 45, SetuArea90, SetuArea-SetuArea2);
            SetuArea90 := AddBackslash(TrimChars(SetuArea90, [32]));
            WriteAt(28, 12, PadRight(SetuArea90, 47));
          until TermScrFindDirectory(SetuArea90);
        end;
        13: begin
          repeat
            UserArea12 := WinPickGetWinPick22(28, 13, SetuArea17, char(SetuArea18), 45, SetuArea92, SetuArea-SetuArea2);
            SetuArea92 := AddBackslash(TrimChars(SetuArea92, [32]));
            WriteAt(28, 13, PadRight(SetuArea92, 47));
          until TermScrFindDirectory(SetuArea92);
        end;
        14: begin
          UserArea12 := WinPickGetWinPick22(28, 14, SetuArea17, char(SetuArea18), 45, SetuArea93, SetuArea-SetuArea2);
        end;
        15: begin
          repeat
            UserArea12 := WinPickGetWinPick22(28, 15, SetuArea17, char(SetuArea18), 45, SetuArea94, SetuArea-SetuArea2);
            SetuArea94 := AddBackslash(TrimChars(SetuArea94, [32]));
            WriteAt(28, 15, PadRight(SetuArea94, 47));
          until TermScrFindDirectory(SetuArea94);
        end;
        16: begin
          CallArea4 := ShowDialogs('Change manual directory          ', 'Search TLAN_???\ paths and select',
    'Enter manual path manually', 0, 1);
          if CallArea4=1 then begin
            TermCfgClearSelect;
            { Display the text with its screen attribute. }
            WriteColourAt(28, 16, SetuArea17, PadRight(SetuArea95, 46));
          end else begin
            repeat
              UserArea12 := WinPickGetWinPick22(28, 16, SetuArea17, char(SetuArea18), 45, SetuArea95, SetuArea-SetuArea2);
              SetuArea95 := AddBackslash(TrimChars(SetuArea95, [32]));
              WriteAt(28, 16, PadRight(SetuArea95, 47));
            until TermScrFindDirectory(SetuArea95);
          end;
        end;
        17: begin
          SetuArea8 := 0;
          UserArea12 := GetTermEng3(28, 17, 46, SetuArea98View);
          SetuArea8 := 1;
        end;
        18: begin
          SetuArea8 := 0;
          UserArea12 := GetTermEng3(28, 18, 46, SetuArea99View);
          SetuArea8 := 1;
        end;
        19: begin
          UserArea12 := GetTermEng3(28, 19, 12, SetuArea103);
          if UserArea12=13 then begin
            UserArea12 := GetTermEng3(41, 19, 12, SetuArea104View);
          end;
          if UserArea12=13 then begin
            UserArea12 := GetTermEng3(54, 19, 12, SetuArea105View);
          end;
          if UserArea12=13 then begin
            UserArea12 := GetTermEng3(67, 19, 12, SetuArea106View);
          end;
        end;
        20: begin
          repeat
            UserArea12 := WinPickGetWinPick22(28, 20, SetuArea17, char(SetuArea18), 45, SetuArea100, SetuArea-SetuArea2);
            SetuArea100 := AddBackslash(TrimChars(SetuArea100, [32]));
            WriteAt(28, 20, PadRight(SetuArea100, 47));
          until TermScrFindDirectory(SetuArea100);
        end;
        21: begin
          if SetuArea101Value=0 then begin
            SetuArea101 := 'TER-EXIT.NOW';
          end;
          UserArea12 := GetTermEng3(28, 21, 12, SetuArea101);
        end;
        22: begin
          SetupGenUpdateDirectory;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  SetuArea8 := 0;
  CloseWindow;
end;


{ Update WinPArea18, UserArea76, FieldValue and call StartClock. }
function SetupGenWriteWrite2(Arg8: word; Arg9: word; Arg11: word; Arg10: word): byte;
var
  Num: char;
  Flag: byte;  { byte for SetupGenWriteWrite2 }
  Value3: TByteArray1;
  Num2: word;
  Num3: word;

begin
  SetupGenWriteWrite2 := 0;
  if ElapsedTicks(7)<8 then begin
    exit;
  end;
  StartClock(7);                                                      { Mark the start of the interval. }
  with PView(SetuArea12)^ do begin
    Num2 := OpCrArea14;
    Num3 := OpCrArea16;
    Num := UpdateOpCrt6;
    Flag := UpdateOpCrt7;
    if SetuArea10=139 then begin
      UpdateOpCrt9(ord(ScreenCols)-22, 7, ord(ScreenCols)-1, 14);
    end else begin
      UpdateOpCrt9(ord(ScreenCols)-47, 14, ord(ScreenCols)-1, 15);
    end;
    WinPArea18 := false;
    inc(FieldValue);
    UserArea76 := chr(112);
    if SetuArea10=139 then begin
      UpdateOpCrt5(FieldValue, 8);
    end else begin
      UpdateOpCrt5(FieldValue, 2);
    end;
    write(StdOutput, FieldData[FieldValue2][FieldValue]);             { Send the next part of the output. }
    if FieldData2[FieldValue2].a<=FieldValue then begin
      FieldValue := 0;
      writeln(StdOutput);
      inc(FieldValue2);
      if FieldValue2>FieldValue3 then begin
        FieldValue2 := 1;
      end;
    end;
  end;
  WinPArea18 := true;
  OpCrArea14 := Num2;
  OpCrArea16 := Num3;
  UpdateOpCrt5(ord(Num), Flag);
end;


{ Update WinPArea18, Temp and call WindowsUpdateWindows43. }
procedure SetupGenUpdateSetupGen18;
var
  Value: TByteArray1;
  Temp: TStr50;  { RepeatChar result }

begin
  WinPArea18 := false;
  if SetuArea10=139 then begin
    WindowsUpdateWindows43(char(ord(ScreenCols)-23), char(7), char(ord(ScreenCols)-1), char(14), char(112), 32);
    Temp := RepeatChar(ord(UserArea10), 21);
    WriteAt(ord(ScreenCols)-23, 6, ' '+Temp+' ');
    WriteAt(ord(ScreenCols)-23, 15, ' '+Temp+' ');
  end else begin
    WindowsUpdateWindows43(char(ord(ScreenCols)-48), char(14), char(ord(ScreenCols)-1), char(15), char(112), 32);
    Temp := RepeatChar(ord(UserArea10), 48);
    WriteAt(ord(ScreenCols)-48, 13, Temp);
    WriteAt(ord(ScreenCols)-48, 16, Temp);
  end;
  WinPArea18 := true;
end;


{ Allocate storage for SetuArea12. }
procedure SetupGenUpdateTerminal(var Arg12);
var
  Num: word;
  Flag: boolean;  { boolean for SetupGenUpdateTerminal }
  Value3: byte;

begin
  { Check the largest free heap block. }
  Flag := (ExtPArea26=0) and ((maxavail>5368) and ((SetuArea45<>0) or (SetuArea45=0) and (SetuArea10<>187)));
  if Flag then begin
    getmem(SetuArea12, 1272);
    if SetuArea10=139 then begin
      with PView2(SetuArea12)^ do begin
        FieldValue4 := 1;
        FieldValue5 := 0;
        if PbSeArea57=49 then begin
          FieldData3 := ' Vielen Dank fÅr die';
          FieldData4 := '   Verwendung von';
          FieldData5 := ' ';
          FieldData6 := '      TERMINATE';
          FieldData7 := ' The Final Terminal';
          FieldData8 := ' ';
          FieldData9 := 'Wir hoffen, da· Sie';
          FieldData10 := 'dieses Program nÅtz-';
          FieldData11 := 'lich finden und es';
          FieldData12 := 'auch zukÅnftig';
          FieldData13 := 'verwenden werden...';
          FieldData14 := ' ';
          FieldData15 := 'Bitte upgraden Sie';
          FieldData16 := 'zur PROFESSIONAL';
          FieldData17 := 'Version von Terminate';
          FieldData18 := 'mit vielen zusÑtzli-';
          FieldData19 := 'chen Funktionen...';
          FieldData20 := ' ';
          FieldData21 := 'DrÅcken Sie R in';
          FieldData22 := 'diesem Menu fÅr';
          FieldData23 := 'Informationen zum';
          FieldData24 := 'leichten Upgrade';
          FieldData25 := ' ';
          FieldData26 := '     Bo Bendtsen';
          FieldData27 := '     SerWiz Comm ';
          FieldData28 := ' ';
          FieldData29 := ' ';
          FieldValue6 := 27;
        end else begin
          FieldData3 := ' Thank you for using';
          FieldData4 := ' ';
          FieldData5 := '      TERMINATE';
          FieldData6 := ' The Final Terminal';
          FieldData7 := ' ';
          FieldData8 := 'We hope you will find';
          FieldData9 := 'the system useful and';
          FieldData10 := 'continue to use it in';
          FieldData11 := 'the future...';
          FieldData12 := ' ';
          FieldData13 := 'Please upgrade to the';
          FieldData14 := 'PROFESSIONAL version';
          FieldData15 := 'of Terminate and';
          FieldData16 := 'enable the many extra';
          FieldData17 := 'features...';
          FieldData18 := ' ';
          FieldData19 := 'Press R in this menu';
          FieldData20 := 'to get information on';
          FieldData21 := 'how to upgrade easily';
          FieldData22 := ' ';
          FieldData23 := '     Bo Bendtsen';
          FieldData24 := '     SerWiz Comm ';
          FieldData25 := ' ';
          FieldData26 := ' ';
          FieldValue6 := 24;
        end;
      end;
    end else begin
      with PView3(SetuArea12)^ do begin
        if PbSeArea57=49 then begin
          FieldData30 := 'Vielen Dank fÅr das Upgrade von';
        end else if PbSeArea57=45 then begin
          FieldData30 := 'Tak fordi du upgraderede til';
        end else begin
          FieldData30 := 'Thank you for upgrading to';
        end;
        FieldData31 := 'TERMINATE PROFESSIONAL';
        FieldData32 := 'The Final Terminal';
        FieldData33 := 'Bo Bendtsen';
        FieldData34 := 'SerWiz Comm ';
        FieldValue7 := 1;
        FieldValue8 := 0;
        FieldValue9 := 5;
      end;
    end;
  end;
  WindowsUpdateWindows40;
  ProtoMsgUpdateProtoMsg27(1);
  if SetuArea10=187 then begin
    CallArea4 := 15;
  end else begin
    CallArea4 := CentreCol;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CallArea4-13, 6, char(CallArea4+14), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Change configuration ');
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'S', 'Screen and colors');
  TermKeysUpdateTermKeys16(2, 2, 'C', 'Communications setup');
  TermKeysUpdateTermKeys16(2, 3, 'G', 'General options');
  TermKeysUpdateTermKeys16(2, 4, 'T', 'Toggles');
  TermKeysUpdateTermKeys16(2, 5, 'M', 'Modem and dialling');
  TermKeysUpdateTermKeys16(2, 6, 'F', 'Filenames and paths');
  TermKeysUpdateTermKeys16(2, 7, 'P', 'Protocol options');
  TermKeysUpdateTermKeys16(2, 8, 'E', 'Emulation/keyboard setup');
  TermKeysUpdateTermKeys16(2, 9, 'H', 'Host settings');
  TermKeysUpdateTermKeys16(2, 10, 'L', 'Login strings/scripts');
  TermKeysUpdateTermKeys16(2, 11, 'U', 'Users/IEMSI/Security');
  TermKeysUpdateTermKeys16(2, 12, 'N', 'Point system');
  TermKeysUpdateTermKeys16(2, 13, 'A', 'Cost management');
  TermKeysUpdateTermKeys16(2, 14, 'X', 'Fax configuration');
  TermKeysUpdateTermKeys16(2, 15, 'R', 'Registration info');
  if Flag then begin
    SetupGenUpdateSetupGen18;
  end;
  Num := 0;
  repeat
    SetHelpTopic('MAINCONF.HLP', '');                                 { Select help for this screen. }
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(0);
    PbFiArea2 := 'SCGTMFPEHLUNAXR';
    move(HostArea11, HostArea27, ord(PbFiArea2Ch));
    ModeArea := 1;
    ModeArea35 := 79;
    if Flag then begin
      SetuArea13 := longint(@SetupGenWriteWrite2);
    end;
    Num := PickItem(1, 15, PbSeArea407, ord(ModeArea38), 1, 0, 1);
    SetuArea13 := longint(@WinPickGetWinPick18);
    if Num=79 then begin
      WinPickUpdateWinPick17;
      Value3 := 1;
      RunSetupGen4;
      WinPickUpdateWinPick18;
    end else if Num=13 then begin
      WinPickUpdateWinPick17;
      Value3 := 1;
      case PbSeArea407 of
        1: begin
          UserCfgUpdateUserCfg20(Num, byte(Arg12));
        end;
        2: begin
          RunPortCfg2;
        end;
        3: begin
          SetupGenUpdateSave;
        end;
        4: begin
          RunSetupGen4;
        end;
        5: begin
          RunModemCfg;
        end;
        6: begin
          SetupGenUpdateSetupGen22;
        end;
        7: begin
          RunProtoCfg3;
        end;
        8: begin
          TermCfgUpdateTermCfg5;
        end;
        9: begin
          HostCfgUpdateHostCfg3;
        end;
        10: begin
          RunUserCfg2;
        end;
        11: begin
          UserCfgUpdateUserCfg18;
        end;
        12: begin
          HostCfgUpdateHostCfg5;
        end;
        13: begin
          ShowUserCfgFile;
        end;
        14: begin
          FaxViewUpdateFaxView2;
        end;
        15: begin
          InfoTextUpdateInfoText14;
        end;
      end;
      WinPickUpdateWinPick18;
    end;
  until (Num=27) or (HostArea6<>0);
  if (SetuArea57<>0) and (Value3<>0) then begin
    TermKeysSetWrite(0);
  end;
  CloseWindow;
  RunWindows3;
  PositionWindows;
  if Flag then begin
    freemem(SetuArea12, 1272);                                        { Return the work area to the heap. }
  end;
end;


{ Call FormatHelpListFiles and OpenWindow. }
procedure SetupGenUpdateSetupGen23;
var
  Value: byte;

begin
  if not TermKeysGetTermKeys22(1) then begin
    exit;
  end;
  FormatHelpListFiles(0);
  Value := 0;
  WinPArea12 := true;
  while Value=0 do begin
    { Save the screen for the dialogue. }
    OpenWindow(1, 1, ScreenCols, ScreenRows, char(0), char(0), 0, 0, char(0), '');
    Value := 1;
    SetupGenUpdateTerminal(Value);
    CloseWindow;
    if Value=0 then begin
      TermKeysUpdateTermKeys22;
    end;
  end;
  StartClock(6);
end;

end.
