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

procedure RunSetupGen3;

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


  procedure SetupGenFreeBufferTime(var Arg13);

  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol+5, 1, char(CentreCol+16), char(26), UserArea31, UserArea32, 3, 0, HostArea11, ' Drives ');
    UserArea95 := UserArea32;
    for CallArea4 := 3 to 26 do begin
      WriteAt(3, CallArea4-1-1, chr(CallArea4+64)+':');
    end;
    FileArea14 := chr(1);
    repeat
      UserArea95 := UserArea32;
      for CallArea5 := 3 to 26 do begin
        CallArea6 := longint(1) shl CallArea5;
        if longint(Arg13) and CallArea6=0 then begin
          WriteAt(8, CallArea5-2, ' ');
        end else begin
          WriteAt(8, CallArea5-2, '˛');
        end;
      end;
      ModeArea := 1;
      ModeArea36 := 32;
      SetHelpTopic('GENERALM.HLP', '^hFilefinder drives');            { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 24, FileArea14, ord(UserArea34), 2, 5, 0);
      CallArea5 := word(ord(FileArea14));
      CallArea6 := longint(1) shl (CallArea5+2);
      if (LastKey=13) or (LastKey=32) then begin
        longint(Arg13) := longint(Arg13) xor CallArea6;
      end;
    until LastKey=27;
    CloseWindow;
    UpdateWindows2;
    FormatHelpListFiles(8);
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea31, UserArea32, 3, 0, HostArea11,
  ' General options 1 ');
  UserArea95 := UserArea31;
  ProcessWindows(23, 1, 23, 22, ord(UserArea12));
  WriteAt(23, 0, UserArea8);
  WriteAt(23, 23, UserArea9);
  UserArea95 := UserArea32;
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
  UserArea95 := UserArea33;
  WriteAt(25, 1, GetDisk(SetuArea21));
  WriteAt(25, 2, OnOff(boolean(SwapMode)));
  WriteAt(25, 3, LongStr(UserArea36));
  WriteAt(25, 4, LongStr(SetuArea22 div 500));
  if SetuArea23 then begin
    WriteAt(25, 5, '24-hour');
  end else begin
    WriteAt(25, 5, '12-hour');
  end;
  WriteAt(25, 6, LongStr(PbSeArea56));
  WriteAt(30, 6, PadRight(GetCountry5(PbSeArea56), 40));
  WriteAt(25, 7, LongStr(word(SetuArea24)));
  WriteAt(30, 7, SetuArea25);
  WriteAt(25, 8, LongStr(SetuArea26));
  WriteAt(25, 9, FileArea22);
  WriteAt(25, 10, SetuArea27);
  WriteAt(25, 11, LongStr(word(SetuArea28)));
  WriteAt(25, 12, LongStr(word(PbSeArea55)));
  WriteAt(25, 13, LongStr(SetuArea29));
  WriteAt(25, 14, LongStr(ScrArea14));
  WriteAt(25, 15, ZeroPad(SetuArea30 div 60, 2)+':'+ZeroPad(SetuArea30 mod 60, 2)+' - '+ZeroPad(SetuArea31 div 60, 2)+':'+
    ZeroPad(SetuArea31 mod 60, 2));
  WriteAt(25, 16, LongStr(word(DialArea40)));
  WriteAt(34, 17, PbSeArea57);
  WriteAt(45, 17, ScrArea15);
  WriteAt(53, 17, DialArea41);
  WriteAt(61, 17, ProtArea22);
  WriteAt(70, 17, CallArea16);
  WriteAt(25, 20, YesNo(boolean(SetuArea36)));
  WriteAt(25, 21, ProtArea23);
  WriteAt(25, 22, LongStr(word(SetuArea41)));
  FormatHelpListFiles(8);
  repeat
    PbFiArea2 := 'HWACIOPMTELFXNUDRVSBG2';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('GENERALM.HLP', '^hGeneral options 1^n');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 22, SetuArea113, ord(UserArea34), 1, 22, 1);
    if LastKey=13 then begin
      case SetuArea113 of
        1: begin
          OpenWindow(CentreCol-13, 7, char(CentreCol+11), char(14), UserArea31, UserArea32, 1, 2, HostArea11,
  ' Select swap method ');
          UserArea95 := UserArea32;
          for CallArea4 := 0 to 5 do begin
            WriteAt(2, CallArea4+1, GetDisk(ord(CallArea4Ch)));
          end;
          FormatHelpListFiles(9);
          repeat
            FileArea14 := char(SetuArea21+1);
            SetHelpTopic('GENERALM.HLP', '^hSwap method^n');          { Select help for this screen. }
            UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
            LastKey := PickItem(1, 6, FileArea14, ord(UserArea34), 1, 0, 1);
            if (LastKey=13) or (LastKey=32) then begin
              SetuArea21 := ord(FileArea14)-1;
            end;
          until (LastKey=27) or ((LastKey=13) or (LastKey=32));
          CloseWindow;
          WriteColourAt(25, 1, UserArea33, PadRight(GetDisk(SetuArea21), 12));
          FormatHelpListFiles(8);
          LastKey := 0;                                               { Check the keyboard input. }
        end;
        2: begin
          ToggleOnOff(25, 2, SwapMode);
        end;
        3: begin
          SetuArea12 := DrawWinPick4(25, 3, ord(UserArea33), SetuArea20, 4, 1095, UserArea36Count);
        end;
        4: begin
          PbFiArea := SetuArea22 div 500;
          SetuArea12 := DrawWinPick4(25, 4, ord(UserArea33), SetuArea20, 3, 128, PbFiArea);
          if PbFiArea<10 then begin
            PbFiArea := 10;
          end else if PbFiArea>128 then begin
            PbFiArea := 128;
          end;
          if 500*PbFiArea<>SetuArea22 then begin
            { Check the largest free heap block. }
            if (500*PbFiArea>SetuArea22) and (500*PbFiArea-SetuArea22>maxavail+10000) then begin
              TermKeysUpdateTermKeys19('Not enough memory', 1);
            end else begin
              if ScrArea8<>nil then begin
                freemem(ScrArea8, SetuArea22);
              end;
              if BaudRates<>nil then begin
                freemem(BaudRates, SetuArea22);
              end;
              SetuArea22 := 500*PbFiArea;
              ModemEdUpdateMemory2;
            end;
          end;
          FormatHelpListFiles(8);
          { Display the text with its screen attribute. }
          WriteColourAt(25, 4, UserArea33, LongStr(SetuArea22 div 500)+' ');
        end;
        5: begin
          ToggleOnOff(25, 5, SetuArea23);
          if SetuArea23 then begin
            WriteAt(25, 5, '24-hour');
          end else begin
            WriteAt(25, 5, '12-hour');
          end;
          MenuArea := SetuArea23;
        end;
        6: begin
          PbFiArea := PbSeArea56;
          ModemEdUpdateModemEd8(PbSeArea56);
          { Display the text with its screen attribute. }
          WriteColourAt(25, 6, UserArea33, PadRight(LongStr(PbSeArea56), 3));
          WriteAt(30, 6, PadRight(GetCountry5(PbSeArea56), 40));
          if (PbFiArea<>PbSeArea56) and ConfirmChoice('Install international prefix and phoneconvert', 0, 1) then begin
            PbServUpdatePbServ4;
            PbServUpdatePbServ2;
            PbSeArea104 := GetCountry6(PbSeArea56);
          end;
          FormatHelpListFiles(8);
          LastKey := 0;
        end;
        7: begin
          PbFiArea := SetuArea24;
          SetuArea12 := DrawWinPick3(25, 7, ord(UserArea33), SetuArea20, 3, 255, SetuArea24);
          if SetuArea24<5 then begin
            SetuArea24 := 5;
          end;
          { Display the text with its screen attribute. }
          WriteColourAt(25, 7, UserArea33, LongStr(word(SetuArea24)));
          if SetuArea12<>27 then begin
            SetuArea12 := GetTermEng3(30, 7, 20, SetuArea25);
          end;
        end;
        8: begin
          SetuArea12 := DrawWinPick6(25, 8, ord(UserArea33), SetuArea20, 10, pointer(1000000000), SetuArea26);
        end;
        9: begin
          SetuArea12 := GetWindows2(40, 2, ord(UserArea34), UserArea31, UserArea32, ord(HostArea11), FileArea22, 0);
          WriteColourAt(25, 9, UserArea33, FileArea22);               { Display the text with its screen attribute. }
        end;
        10: begin
          SetuArea12 := GetWindows2(40, 2, ord(UserArea34), UserArea31, UserArea32, ord(HostArea11), SetuArea27, 0);
          WriteColourAt(25, 10, UserArea33, SetuArea27);
          WinPArea2 := SetuArea27;
        end;
        11: begin
          SetuArea12 := DrawWinPick3(25, 11, ord(UserArea33), SetuArea20, 3, 255, SetuArea28);
        end;
        12: begin
          SetuArea12 := DrawWinPick3(25, 12, ord(UserArea33), SetuArea20, 3, 100, PbSeArea55);
        end;
        13: begin
          SetuArea12 := DrawWinPick4(25, 13, ord(UserArea33), SetuArea20, 4, 1024, SetuArea29);
        end;
        14: begin
          SetuArea12 := DrawWinPick4(25, 14, ord(UserArea33), SetuArea20, 5, 65535, ScrArea14);
        end;
        15: begin
          if StarArea11<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            WinPArea8 := 1;
            WinPArea9 := false;
            PbFiArea2 := ZeroPad(SetuArea30 div 60, 2)+':'+ZeroPad(SetuArea30 mod 60, 2);
            SetuArea12 := WinPickGetWinPick22(25, 15, UserArea33, char(SetuArea20), 5, PbFiArea2, WinPArea+[58]);
            TermEngUpdateTermEng29(PbFiArea2, SetuArea30);
            { Display the text with its screen attribute. }
            WriteColourAt(25, 15, UserArea33, ZeroPad(SetuArea30 div 60, 2)+':'+ZeroPad(SetuArea30 mod 60, 2));
            if SetuArea12<>27 then begin
              PbFiArea2 := ZeroPad(SetuArea31 div 60, 2)+':'+ZeroPad(SetuArea31 mod 60, 2);
              SetuArea12 := WinPickGetWinPick22(33, 15, UserArea33, char(SetuArea20), 5, PbFiArea2, WinPArea+[58]);
              TermEngUpdateTermEng29(PbFiArea2, SetuArea31);
              WriteColourAt(33, 15, UserArea33, ZeroPad(SetuArea31 div 60, 2)+':'+ZeroPad(SetuArea31 mod 60, 2));
            end;
            WinPArea9 := true;
          end;
        end;
        16: begin
          SetuArea12 := DrawWinPick3(25, 16, ord(UserArea33), SetuArea20, 2, 24, DialArea40);
        end;
        17: begin
          SetuArea12 := GetWinPick9(34, 17, ord(UserArea33), SetuArea20, SetuArea35);
          StrUArea := PbSeArea57;
          if SetuArea12=13 then begin
            SetuArea12 := GetWinPick9(45, 17, ord(UserArea33), SetuArea20, SetuArea34);
          end;
          WinPArea15 := ScrArea15;
          if SetuArea12=13 then begin
            SetuArea12 := GetWinPick9(53, 17, ord(UserArea33), SetuArea20, SetuArea32);
          end;
          NodeArea6 := DialArea41;
          if SetuArea12=13 then begin
            SetuArea12 := GetWinPick9(61, 17, ord(UserArea33), SetuArea20, SetuArea33);
          end;
          MenuArea3 := ProtArea22;
          if SetuArea12=13 then begin
            SetuArea12 := GetWindows2(40, 2, ord(UserArea34), UserArea31, UserArea32, ord(HostArea11), CallArea16, 0);
          end;
          WriteColourAt(70, 17, UserArea33, CallArea16);              { Display the text with its screen attribute. }
          FormatHelpListFiles(8);
        end;
        18: begin
          SetupGenFreeBufferTime(ScrArea16);
        end;
        19: begin
          SetupGenFreeBufferTime(PbSeArea58);
        end;
        20: begin
          ToggleYesNo(25, 20, SetuArea36);
        end;
        21: begin
          SetuArea12 := GetWindows2(40, 2, ord(UserArea34), UserArea31, UserArea32, ord(HostArea11), ProtArea23, 0);
          WriteColourAt(25, 21, UserArea33, ProtArea23);              { Display the text with its screen attribute. }
        end;
        22: begin
          inc(SetuArea41);
          if SetuArea41>4 then begin
            SetuArea41 := 1;
          end;
          DgroArea131 := SetuArea41;
          WriteColourAt(25, 22, UserArea33, LongStr(word(SetuArea41)));
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


procedure SetupGenUpdateSetupGen20;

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
        ShowSetupGenStatus2 := PadRight(HostArea36, 5)+StrUtilDeleteText4(HostArea37*375 div 1000);
      end;
      6: begin
        ShowSetupGenStatus2 := ' x=  80  y=  24';
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-37, 10, char(CentreCol+37), char(15), UserArea31, UserArea32, 3, 1, HostArea11,
  ' General options 2 ');
  UserArea95 := UserArea31;
  ProcessWindows(23, 1, 23, 4, ord(UserArea12));
  WriteAt(23, 0, UserArea8);
  WriteAt(23, 5, UserArea9);
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Status start offline');
  WriteAt(2, 2, 'Status start online');
  WriteAt(2, 3, 'Status end offline');
  WriteAt(2, 4, 'Status end online');
  PutCellAttr(2, 1, ModeArea39);
  PutCellAttr(3, 2, ModeArea39);
  PutCellAttr(4, 3, ModeArea39);
  PutCellAttr(6, 4, ModeArea39);
  UserArea95 := UserArea33;
  WriteAt(25, 1, GetSetupGenHelp(SetuArea37));
  WriteAt(25, 2, GetSetupGenHelp(SetuArea38));
  WriteAt(25, 3, ShowSetupGenStatus2(SetuArea39));
  WriteAt(25, 4, ShowSetupGenStatus2(SetuArea40));
  FormatHelpListFiles(10);
  repeat
    UserArea18 := 83;
    ModeArea24 := 84;
    UserArea19 := 65;
    ModeArea25 := 85;
    SetHelpTopic('GENERALM.HLP', '^hGeneral options 2');              { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 4, SetuArea114, ord(UserArea34), 1, 22, 1);
    if LastKey=13 then begin
      case SetuArea114 of
        1: begin
          inc(SetuArea37);
          if SetuArea37>4 then begin
            SetuArea37 := 1;
          end;
          WriteAt(25, 1, PadRight(GetSetupGenHelp(SetuArea37), 25));
          FidoArea11 := SetuArea37;
        end;
        2: begin
          inc(SetuArea38);
          if SetuArea38>4 then begin
            SetuArea38 := 1;
          end;
          WriteAt(25, 2, PadRight(GetSetupGenHelp(SetuArea38), 25));
          FidoArea11 := SetuArea38;
        end;
        3: begin
          inc(SetuArea39);
          if SetuArea39>6 then begin
            SetuArea39 := 1;
          end;
          WriteAt(25, 3, PadRight(ShowSetupGenStatus2(SetuArea39), 35));
          ExtPArea28 := SetuArea39;
        end;
        4: begin
          inc(SetuArea40);
          if SetuArea40>6 then begin
            SetuArea40 := 1;
          end;
          WriteAt(25, 4, PadRight(ShowSetupGenStatus2(SetuArea40), 35));
          ExtPArea28 := SetuArea40;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


procedure ShowSetupGenHelp;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 2, char(CentreCol+38), char(22), UserArea31, UserArea32, 3, 1, HostArea11,
  ' External support ');
  UserArea95 := UserArea32;
  WriteAt(3, 15, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
  WriteAt(3, 16, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
  WriteAt(3, 17, '!Q=Ask  !F=FileName  !CD=Cd first !25,!30,!43,!50=Lines');
  WriteAt(3, 18, '@HELP for online help');
  for CallArea4 := 1 to 12 do begin
    UserArea95 := UserArea32;
    WriteAt(3, CallArea4+1, 'F'+LongStr(CallArea4));
    if CallArea4<10 then begin
      PutCellAttr(4, CallArea4+1, ModeArea39);
    end;
    UserArea95 := UserArea33;
    WriteAt(9, CallArea4+1, CnstArea33View[CallArea4]);
    WriteAt(15, CallArea4+1, CnstArea58View[CallArea4]);
  end;
  PutCellAttr(5, 11, ModeArea39);
  FormatHelpListFiles(11);
  repeat
    ModeArea30 := 48;
    for CallArea4 := 1 to 9 do begin
      CnstArea3View[CallArea4] := char(CallArea4+48);
    end;
    SetHelpTopic('GENERALM.HLP', '^hExternal support^n');             { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(2, 12, SetuArea115, ord(UserArea34), 2, 6, 1);
    if LastKey=13 then begin
      SetuArea12 := 13;
      if SetuArea115<=10 then begin
        SetuArea12 := GetTermEng3(9, SetuArea115+1, 4, CnstArea33View2[SetuArea115].a);
      end;
      if SetuArea12=13 then begin
        SetuArea12 := GetTermEng3(15, SetuArea115+1, 60, CnstArea58View2[SetuArea115].a);
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;


procedure SetupGenUpdateSave;

begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol, 10, char(CentreCol+22), char(15), UserArea31, UserArea32, 3, 1, HostArea11, ' General options ');
  UserArea95 := UserArea32;
  WriteAt(2, 1, 'Options 1');
  WriteAt(2, 2, 'Options 2');
  WriteAt(2, 3, 'External support');
  WriteAt(2, 4, 'Save configuration');
  ColourRect(10, 1, 10, 2, ord(ModeArea39));
  ColourRect(2, 3, 2, 4, ord(ModeArea39));
  repeat
    FormatHelpListFiles(7);
    SetHelpTopic('GENERALM.HLP', '');                                 { Select help for this screen. }
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    UserArea18 := 49;
    ModeArea24 := 50;
    UserArea19 := 69;
    ModeArea25 := 83;
    LastKey := PickItem(1, 4, SetuArea112, ord(UserArea34), 1, 0, 1);
    if LastKey=13 then begin
      case SetuArea112 of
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


procedure RunSetupGen4;
var
  Value: byte;

  procedure DrawSetupGen;

  begin
    UserArea95 := UserArea33;
    WriteAt(23, 1, OnOff(boolean(SetuArea42)));
    WriteAt(23, 2, OnOff(boolean(SetuArea43)));
    WriteAt(23, 3, OnOff(boolean(ExtPArea35)));
    WriteAt(23, 4, OnOff(EngArea50));
    WriteAt(23, 5, OnOff(boolean(SetuArea44)));
    WriteAt(23, 6, OnOff(boolean(SetuArea45)));
    WriteAt(23, 7, OnOff(boolean(SetuArea46)));
    WriteAt(23, 8, OnOff(boolean(SetuArea47)));
    WriteAt(23, 9, OnOff(boolean(SetuArea48)));
    WriteAt(23, 10, OnOff(boolean(StarArea42)));
    WriteAt(23, 11, OnOff(boolean(SetuArea49)));
    WriteAt(23, 12, OnOff(boolean(SetuArea50)));
    WriteAt(23, 13, OnOff(boolean(SetuArea51)));
    WriteAt(23, 14, OnOff(boolean(SetuArea52)));
    WriteAt(23, 15, OnOff(boolean(SetuArea53)));
    WriteAt(23, 16, OnOff(boolean(DialArea42)));
    WriteAt(23, 17, OnOff(boolean(SetuArea54)));
    WriteAt(23, 18, OnOff(boolean(SetuArea55)));
    WriteAt(23, 19, OnOff(boolean(DialArea43)));
    WriteAt(23, 20, OnOff(boolean(SetuArea56)));
    WriteAt(23, 21, OnOff(boolean(SetuArea57)));
    WriteAt(23, 22, OnOff(boolean(SetuArea58)));
    WriteAt(49, 1, OnOff(boolean(SetuArea59)));
    WriteAt(49, 2, OnOff(boolean(StarArea43)));
    WriteAt(49, 3, OnOff(boolean(SetuArea60)));
    WriteAt(49, 4, OnOff(boolean(SetuArea61)));
    WriteAt(49, 5, OnOff(boolean(SetuArea62)));
    WriteAt(49, 6, OnOff(boolean(SetuArea63)));
    WriteAt(49, 7, OnOff(boolean(SetuArea64)));
    WriteAt(49, 8, OnOff(boolean(SetuArea65)));
    WriteAt(49, 9, OnOff(SetuArea66));
    WriteAt(49, 11, OnOff(SetuArea67));
    WriteAt(49, 12, OnOff(boolean(SetuArea68)));
    WriteAt(49, 13, OnOff(boolean(SetuArea69)));
    WriteAt(49, 14, OnOff(boolean(EngArea51)));
    WriteAt(49, 15, OnOff(boolean(SetuArea70)));
    WriteAt(49, 16, OnOff(boolean(SetuArea71)));
    WriteAt(49, 18, OnOff(boolean(PbSeArea81)));
    WriteAt(49, 19, OnOff(boolean(SetuArea72)));
    WriteAt(49, 20, OnOff(boolean(SetuArea73)));
    WriteAt(49, 21, OnOff(boolean(SetuArea74)));
    WriteAt(49, 22, OnOff(boolean(SetuArea75)));
    WriteAt(75, 1, OnOff(SetuArea76));
    WriteAt(75, 2, OnOff(SetuArea77));
    WriteAt(75, 3, OnOff(SetuArea78));
    WriteAt(75, 4, OnOff(boolean(SetuArea79)));
    WriteAt(75, 6, OnOff(boolean(SetuArea80)));
    WriteAt(75, 7, OnOff(SetuArea81));
    WriteAt(75, 10, OnOff(boolean(SetuArea82)));
    WriteAt(75, 11, OnOff(boolean(FidoArea17)));
    WriteAt(75, 12, OnOff(boolean(SetuArea83)));
    WriteAt(75, 13, OnOff(boolean(SetuArea84)));
    WriteAt(75, 14, OnOff(boolean(SetuArea85)));
    WriteAt(75, 15, OnOff(boolean(FileArea23)));
    WriteAt(75, 16, OnOff(PbSeArea82));
    WriteAt(75, 17, OnOff(boolean(SetuArea86)));
    WriteAt(75, 18, OnOff(boolean(SetuArea87)));
    WriteAt(75, 19, OnOff(boolean(SetuArea88)));
    WriteAt(75, 20, OnOff(boolean(SetuArea89)));
  end;


  procedure ShowSetupGenCapture;

  begin
    if EngArea50 then begin
      StarArea2 := StarArea2 or 1;
    end else begin
      StarArea2 := StarArea2 and 254;
    end;
    DialArea2 := SetuArea80;
    if SetuArea80<>0 then begin
      UpdateMouseDrv;
    end else begin
      UpdateMouseDrv2;
    end;
    EngArea30 := SetuArea66;
    OpCrArea4 := ExtendedKeyboard and SetuArea81;
    EngArea27 := SetuArea76;
    EngArea28 := SetuArea77;
    EngArea29 := SetuArea78;
    SessArea10 := SetuArea67;
    DgroArea127 := SetuArea46;
    DgroArea137 := SetuArea42;
    ExtPArea23 := SetuArea42;
    if ExtPArea23<>0 then begin
      RunWindows3;
    end else begin
      RunWindows4;
    end;
  end;


begin
  Value := ExtPArea23;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea31, UserArea32, 3, 0, HostArea11, '');
  UserArea95 := UserArea31;
  ProcessWindows(21, 1, 21, 22, ord(UserArea12));
  ProcessWindows(27, 1, 27, 22, ord(UserArea12));
  ProcessWindows(47, 1, 47, 22, ord(UserArea12));
  ProcessWindows(53, 1, 53, 22, ord(UserArea12));
  ProcessWindows(73, 1, 73, 22, ord(UserArea12));
  WriteAt(21, 0, UserArea8);
  WriteAt(21, 23, UserArea9);
  WriteAt(27, 0, UserArea8);
  WriteAt(27, 23, UserArea9);
  WriteAt(47, 0, UserArea8);
  WriteAt(47, 23, UserArea9);
  WriteAt(53, 0, UserArea8);
  WriteAt(53, 23, UserArea9);
  WriteAt(73, 0, UserArea8);
  WriteAt(73, 23, UserArea9);
  WriteAt(61, 0, ModeArea3+' Toggles '+ModeArea2);
  ColourRect(62, 0, 70, 0, ord(HostArea11));
  UserArea95 := UserArea32;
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
    if SetuArea116=1 then begin
      FormatHelpListFiles(12);
      repeat
        ModeArea := 1;
        ModeArea36Count := 21823819;
        SetuArea17 := 17760265;
        SetuArea18 := 32;
        SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        LastKey := PickItem(1, 22, SetuArea117, ord(UserArea34), 1, 20, 1);
        if (SetuArea80<>0) and (SetuArea8<>0) then begin
          if SetuArea19>='1' then begin
            LastKey := 271;
          end else if SetuArea19>=#27 then begin
            LastKey := 9;
          end else begin
            LastKey := 13;                                            { Check the keyboard input. }
          end;
        end;
        if (LastKey=32) or (LastKey=13) then begin
          case SetuArea117 of
            1: begin
              ToggleOnOff(23, 1, SetuArea42);
              ShowSetupGenCapture;
            end;
            2: begin
              ToggleOnOff(23, 2, SetuArea43);
            end;
            3: begin
              ToggleOnOff(23, 3, ExtPArea35);
            end;
            4: begin
              if StarArea11<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 4, EngArea50);
                ShowSetupGenCapture;
              end;
            end;
            5: begin
              if StarArea11<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 5, SetuArea44);
              end;
            end;
            6: begin
              ToggleOnOff(23, 6, SetuArea45);
            end;
            7: begin
              ToggleOnOff(23, 7, SetuArea46);
              ShowSetupGenCapture;
            end;
            8: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 8, SetuArea47);
              end;
            end;
            9: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 9, SetuArea48);
              end;
            end;
            10: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 10, StarArea42);
              end;
            end;
            11: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(23, 11, SetuArea49);
              end;
            end;
            12: begin
              ToggleOnOff(23, 12, SetuArea50);
            end;
            13: begin
              ToggleOnOff(23, 13, SetuArea51);
            end;
            14: begin
              ToggleOnOff(23, 14, SetuArea52);
            end;
            15: begin
              ToggleOnOff(23, 15, SetuArea53);
            end;
            16: begin
              ToggleOnOff(23, 16, DialArea42);
            end;
            17: begin
              ToggleOnOff(23, 17, SetuArea54);
            end;
            18: begin
              ToggleOnOff(23, 18, SetuArea55);
            end;
            19: begin
              ToggleOnOff(23, 19, DialArea43);
            end;
            20: begin
              ToggleOnOff(23, 20, SetuArea56);
            end;
            21: begin
              ToggleOnOff(23, 21, SetuArea57);
            end;
            22: begin
              ToggleOnOff(23, 22, SetuArea58);
            end;
          end;
        end;
      { Check the keyboard input. }
      until (LastKey=27) or ((LastKey=9) or ((LastKey=271) or ((LastKey=331) or (LastKey=333))));
    end else if SetuArea116=2 then begin
      if SetuArea117>22 then begin
        SetuArea117 := 22;
      end;
      FormatHelpListFiles(13);
      repeat
        ModeArea := 1;
        ModeArea36Count := 21823819;
        SetuArea17 := 17760265;
        SetuArea18 := 32;
        SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        ModeArea18 := 0;
        ModeArea22 := 0;
        LastKey := PickItem(1, 22, SetuArea117, ord(UserArea34), 28, 46, 1);
        if (SetuArea80<>0) and (SetuArea8<>0) then begin
          if SetuArea19<=#26 then begin
            LastKey := 271;
          end else if SetuArea19>='1' then begin
            LastKey := 9;                                             { Check the keyboard input. }
          end else begin
            LastKey := 13;
          end;
        end;
        if (LastKey=32) or (LastKey=13) then begin
          case SetuArea117 of
            1: begin
              ToggleOnOff(49, 1, SetuArea59);
              TermKeysSetWrite(1);
            end;
            2: begin
              ToggleOnOff(49, 2, StarArea43);
            end;
            3: begin
              ToggleOnOff(49, 3, SetuArea60);
            end;
            4: begin
              ToggleOnOff(49, 4, SetuArea61);
            end;
            5: begin
              ToggleOnOff(49, 5, SetuArea62);
            end;
            6: begin
              ToggleOnOff(49, 6, SetuArea63);
            end;
            7: begin
              ToggleOnOff(49, 7, SetuArea64);
            end;
            8: begin
              ToggleOnOff(49, 8, SetuArea65);
            end;
            9: begin
              ToggleOnOff(49, 9, SetuArea66);
              ShowSetupGenCapture;
            end;
            11: begin
              ToggleOnOff(49, 11, SetuArea67);
              ShowSetupGenCapture;
            end;
            12: begin
              ToggleOnOff(49, 12, SetuArea68);
              SetuArea69 := 0;
              { Display the text with its screen attribute. }
              WriteColourAt(49, 13, UserArea33, OnOff(boolean(SetuArea69)));
            end;
            13: begin
              ToggleOnOff(49, 13, SetuArea69);
              SetuArea68 := 0;
              WriteColourAt(49, 12, UserArea33, OnOff(boolean(SetuArea68)));
            end;
            14: begin
              ToggleOnOff(49, 14, EngArea51);
            end;
            15: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 15, SetuArea70);
              end;
            end;
            16: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 16, SetuArea71);
              end;
            end;
            18: begin
              if StarArea11<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 18, PbSeArea81);
              end;
            end;
            19: begin
              ToggleOnOff(49, 19, SetuArea72);
            end;
            20: begin
              if StarArea11<>0 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(49, 20, SetuArea73);
              end;
            end;
            21: begin
              ToggleOnOff(49, 21, SetuArea74);
            end;
            22: begin
              ToggleOnOff(49, 22, SetuArea75);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until (LastKey=27) or ((LastKey=9) or ((LastKey=271) or ((LastKey=331) or (LastKey=333))));
    end else if SetuArea116=3 then begin
      if SetuArea117>22 then begin
        SetuArea117 := 22;
      end;
      FormatHelpListFiles(14);
      repeat
        ModeArea := 1;
        ModeArea36Count := 21823819;
        SetuArea17 := 17760265;
        SetuArea18 := 32;
        SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        ProtArea8 := 0;
        ModeArea17 := 0;
        SetuArea15 := 0;
        SetuArea16 := 0;
        LastKey := PickItem(1, 22, SetuArea117, ord(UserArea34), 54, 72, 1);
        if (SetuArea80<>0) and (SetuArea8<>0) then begin
          if SetuArea19<=#26 then begin
            LastKey := 9;                                             { Check the keyboard input. }
          end else if SetuArea19<='0' then begin
            LastKey := 271;
          end else begin
            LastKey := 13;
          end;
        end;
        if (LastKey=32) or (LastKey=13) then begin
          case SetuArea117 of
            1: begin
              ToggleOnOff(75, 1, SetuArea76);
              ShowSetupGenCapture;
            end;
            2: begin
              ToggleOnOff(75, 2, SetuArea77);
              ShowSetupGenCapture;
            end;
            3: begin
              ToggleOnOff(75, 3, SetuArea78);
              ShowSetupGenCapture;
            end;
            4: begin
              ToggleOnOff(75, 4, SetuArea79);
            end;
            6: begin
              ToggleOnOff(75, 6, SetuArea80);
              ShowSetupGenCapture;
            end;
            7: begin
              ToggleOnOff(75, 7, SetuArea81);
              ShowSetupGenCapture;
            end;
            10: begin
              ToggleOnOff(75, 10, SetuArea82);
            end;
            11: begin
              ToggleOnOff(75, 11, FidoArea17);
            end;
            12: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(75, 12, SetuArea83);
              end;
            end;
            13: begin
              ToggleOnOff(75, 13, SetuArea84);
            end;
            14: begin
              ToggleOnOff(75, 14, SetuArea85);
            end;
            15: begin
              ToggleOnOff(75, 15, FileArea23);
            end;
            16: begin
              ToggleOnOff(75, 16, PbSeArea82);
            end;
            17: begin
              ToggleOnOff(75, 17, SetuArea86);
            end;
            18: begin
              ToggleOnOff(75, 18, SetuArea87);
            end;
            19: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                ToggleOnOff(75, 19, SetuArea88);
              end;
            end;
            20: begin
              ToggleOnOff(75, 20, SetuArea89);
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
      inc(SetuArea116);
    end else if (LastKey=271) or (LastKey=331) then begin
      dec(SetuArea116);
    end;
    if SetuArea116<1 then begin
      SetuArea116 := 3;
    end else if SetuArea116>3 then begin
      SetuArea116 := 1;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  CloseWindow;
  if ExtPArea23<>0 then begin
    ZmodArea7 := false;
    PbSeArea82 := false;
  end;
  if (Value<>0) and (ExtPArea23=0) then begin
    CloseWindow;
  end else if (ExtPArea23<>0) and (Value=0) then begin
    UpdateWindows;
  end;
end;


procedure SetupGenUpdateSetupGen22;

  procedure SetupGenUpdateSetupGen21;

    procedure SetupGenUpdateDownload2;

    begin
      UpdateWindows;
      { Save the screen for the dialogue. }
      OpenWindow(2, 5, char(60), char(14), UserArea31, UserArea32, 3, 1, HostArea11, ' Download paths ');
      UserArea95 := UserArea31;
      WriteAt(5, 0, UserArea8);
      WriteAt(5, 9, UserArea9);
      ProcessWindows(5, 1, 5, 8, ord(UserArea12));
      UserArea95 := UserArea32;
      for CallArea4 := 1 to 8 do begin
        WriteColourAt(3, ord(CallArea4Ch), ModeArea39, LongStr(CallArea4));
        WriteColourAt(7, ord(CallArea4Ch), UserArea33, CnstArea23View[CallArea4]);
      end;
      repeat
        if SetuArea90>0 then begin
          WriteColourAt(1, SetuArea90, ModeArea39, FileArea22);       { Display the text with its screen attribute. }
        end;
        for CallArea4 := 1 to 8 do begin
          CnstArea3View[CallArea4] := char(CallArea4+48);
          HelpArea2 := 'Download directories, that can be selected for each phone entry';
        end;
        SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, 8, FileArea14, ord(UserArea34), 1, 4, 0);
        if LastKey=13 then begin
          repeat
            UserArea6 := 1;
            SetuArea12 := WinPickGetWinPick22(7, ord(FileArea14), UserArea33, char(SetuArea20), 45, CnstArea23View[ord(
  FileArea14)], SetuArea-SetuArea2);
            UserArea6 := 0;
            CnstArea23View[ord(FileArea14)] := AddBackslash(TrimChars(CnstArea23View[ord(FileArea14)], [32]));
            { Display the text with its screen attribute. }
            WriteColourAt(7, ord(FileArea14), UserArea33, CnstArea23View[ord(FileArea14)]);
          until TermScrFindDirectory(CnstArea23View[ord(FileArea14)]);
        end;
      until LastKey=27;
      LastKey := 0;
      CloseWindow;
      UpdateWindows2;
    end;


    procedure ShowSetupGenDirectory;

    begin
      UserArea95 := UserArea33;
      WriteAt(23, 1, ModemEdGetModemEd2(SetuArea90));
      for CallArea4 := 1 to 19 do begin
        WriteAt(2, CallArea4+3, PadRight(CnstArea59View[CallArea4], 12));
        WriteAt(23, CallArea4+3, PadRight(CnstArea45View[CallArea4].a, 46));
      end;
    end;


  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Download manager ');
    UserArea95 := UserArea31;
    ProcessWindows(21, 1, 21, 22, ord(UserArea12));
    WriteAt(21, 0, UserArea8);
    WriteAt(21, 23, UserArea9);
    WriteColourAt(0, 3, UserArea31, UserArea13+RepeatChar(ord(ProtArea), 78)+UserArea14);
    WriteAt(21, 3, UserArea15);
    UserArea95 := UserArea32;
    TermKeysUpdateTermKeys16(2, 1, 'D', 'Default download');
    TermKeysUpdateTermKeys16(2, 2, 'O', 'Download paths');
    ShowSetupGenDirectory;
    repeat
      PbFiArea2 := 'DO';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      FormatHelpListFiles(16);
      SetuArea9 := 0;
      ModeArea14 := 0;
      LastKey := PickItem(1, 22, SetuArea119, ord(UserArea34), 1, 20, 1);
      UserArea6 := 1;
      if LastKey=13 then begin
        case SetuArea119 of
          1: begin
            WriteColourAt(1, SetuArea90+1, UserArea32, ' ');          { Display the text with its screen attribute. }
            ModemEdUpdateDownload2(SetuArea90);
            ExtPArea26 := SetuArea90;
            WriteColourAt(23, 1, UserArea33, PadRight(ModemEdGetModemEd2(SetuArea90), 45));
          end;
          2: begin
            SetupGenUpdateDownload2;
          end;
          4..22: begin
            SetuArea12 := GetTermEng3(2, SetuArea119, 12, CnstArea59View2[SetuArea119-3].a);
            if SetuArea12=13 then begin
              repeat
                SetuArea12 := WinPickGetWinPick22(23, SetuArea119, UserArea33, char(SetuArea20), 45,
  CnstArea45View[SetuArea119-3].a, SetuArea-SetuArea2);
                CnstArea45View[SetuArea119-3].a := AddBackslash(TrimChars(CnstArea45View[SetuArea119-3].a, [32]));
                WriteAt(23, SetuArea119, PadRight(CnstArea45View[SetuArea119-3].a, 47));
              until TermScrFindDirectory(CnstArea45View[SetuArea119-3].a);
            end;
            if (SetuArea119=4) and ConfirmChoice('Change all wildcard paths to same', 0, 0) then begin
              for CallArea4 := 2 to 19 do begin
                CnstArea45View[CallArea4].a := PbSeArea118;
              end;
              ShowSetupGenDirectory;
            end;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    UserArea6 := 0;
    LastKey := 0;
    CloseWindow;
  end;


  procedure SetupGenUpdateDirectory;
  var
    Value2: byte;

  begin
    UserArea6 := 0;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-37, 18, char(CentreCol+37), char(22), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Filelist manager ');
    UserArea95 := UserArea31;
    ProcessWindows(22, 1, 22, 3, ord(UserArea12));
    WriteAt(22, 0, UserArea8);
    WriteAt(22, 4, UserArea9);
    UserArea95 := UserArea32;
    WriteAt(2, 1, 'Filelists directory');
    WriteAt(2, 2, 'Pack command');
    WriteAt(2, 3, 'Unpack command');
    ColourRect(2, 1, 2, 3, ord(ModeArea39));
    WriteColourAt(24, 1, UserArea33, FileArea26);                     { Display the text with its screen attribute. }
    WriteAt(24, 2, SetuArea110);
    WriteAt(24, 3, SetuArea111);
    Value2 := 1;
    repeat
      PbFiArea2 := 'FPU';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));
      SetHelpTopic('FILEPATH.HLP', '^hFilelist manager^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Location of your filelists, !WARNING! must be seperate directory';
      HelpArea2 := 'Command to pack your filelist directory';
      HelpArea3 := 'Command to unpack your filelist directory';
      { Check the keyboard input. }
      LastKey := PickItem(1, 3, Value2, ord(UserArea34), 1, 21, 1);
      if LastKey=13 then begin
        case Value2 of
          1: begin
            repeat
              UserArea6 := 1;
              SetuArea12 := WinPickGetWinPick22(24, 1, UserArea33, char(SetuArea20), 45, FileArea26, SetuArea-SetuArea2);
              FileArea26 := AddBackslash(TrimChars(FileArea26, [32]));
              WriteAt(24, 1, PadRight(FileArea26, 47));
              UserArea6 := 0;
            until TermScrFindDirectory(FileArea26) and ((FExpand(FileArea26)<>FExpand(StarArea15)) and (
  FileArea26Value>3));
          end;
          2: begin
            SetuArea12 := GetTermEng3(24, 2, 29, SetuArea110);
          end;
          3: begin
            SetuArea12 := GetTermEng3(24, 3, 29, SetuArea111);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    UserArea6 := 1;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(24), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Filenames and paths ');
  UserArea95 := UserArea31;
  ProcessWindows(26, 1, 26, 22, ord(UserArea12));
  WriteAt(26, 0, UserArea8);
  WriteAt(26, 23, UserArea9);
  UserArea95 := UserArea32;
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
  UserArea95 := UserArea33;
  WriteAt(28, 2, SetuArea91);
  WriteAt(28, 3, ScriArea5);
  WriteAt(28, 4, SetuArea109);
  WriteAt(28, 5, PhonArea17);
  WriteAt(28, 6, SetuArea93);
  WriteAt(28, 7, SetuArea108);
  WriteAt(28, 8, DialArea48);
  WriteAt(28, 9, PbSeArea129);
  WriteAt(28, 10, PbSeArea131);
  WriteAt(28, 11, PbSeArea130);
  WriteAt(28, 12, SetuArea92);
  WriteAt(28, 13, SetuArea94);
  WriteAt(28, 14, SetuArea95);
  WriteAt(28, 15, SetuArea96);
  WriteAt(28, 16, SetuArea97);
  WriteAt(28, 17, SetuArea100);
  WriteAt(28, 18, SetuArea101);
  WriteAt(28, 19, SetuArea104);
  WriteAt(41, 19, SetuArea105);
  WriteAt(54, 19, SetuArea106);
  WriteAt(67, 19, SetuArea107);
  WriteAt(28, 20, SetuArea102);
  WriteAt(28, 21, SetuArea103);
  repeat
    PbFiArea2 := 'DUSTPCFLEIVRHWYMNOQAXG';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('FILEPATH.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(15);
    ModeArea := 1;
    ModeArea36 := 339;
    LastKey := PickItem(1, 22, SetuArea118, ord(UserArea34), 1, 25, 1);
    UserArea6 := 1;
    if (LastKey=13) and (LastKey<>339) or (LastKey=339) and (SetuArea118=4) then begin
      case SetuArea118 of
        1: begin
          SetupGenUpdateSetupGen21;
        end;
        2: begin
          repeat
            SetuArea12 := WinPickGetWinPick22(28, 2, UserArea33, char(SetuArea20), 45, SetuArea91, SetuArea-SetuArea2);
            SetuArea91 := AddBackslash(TrimChars(SetuArea91, [32]));
            WriteAt(28, 2, PadRight(SetuArea91, 47));
          until TermScrFindDirectory(SetuArea91);
        end;
        3: begin
          repeat
            SetuArea12 := WinPickGetWinPick22(28, 3, UserArea33, char(SetuArea20), 45, ScriArea5, SetuArea-SetuArea2);
            ScriArea5 := AddBackslash(TrimChars(ScriArea5, [32]));
            WriteAt(28, 3, PadRight(ScriArea5, 47));
          until TermScrFindDirectory(ScriArea5);
        end;
        4: begin
          if LastKey=339 then begin                                   { Check the keyboard input. }
            SetuArea109Value := 0;
          end else begin
            TermScrWriteClose(SetuArea109Value);
          end;
          ProtArea7 := SetuArea109;
          UserArea95 := UserArea33;
          WriteAt(28, 4, PadRight(SetuArea109, 8));
        end;
        5: begin
          if TermKeysGetTermKeys22(2) then begin
            repeat
              SetuArea12 := WinPickGetWinPick22(28, 5, UserArea33, char(SetuArea20), 45, PhonArea17, SetuArea-SetuArea2);
              PhonArea17 := AddBackslash(TrimChars(PhonArea17, [32]));
              WriteAt(28, 5, PadRight(PhonArea17, 47));
            until TermScrFindDirectory(PhonArea17);
          end;
        end;
        6: begin
          repeat
            SetuArea12 := WinPickGetWinPick22(28, 6, UserArea33, char(SetuArea20), 45, SetuArea93, SetuArea-SetuArea2);
            SetuArea93 := AddBackslash(TrimChars(SetuArea93, [32]));
            WriteAt(28, 6, PadRight(SetuArea93, 47));
          until TermScrFindDirectory(SetuArea93);
        end;
        7: begin
          SetuArea12 := GetTermEng3(28, 7, 8, SetuArea108);
        end;
        8: begin
          SetuArea12 := GetTermEng3(28, 8, 45, DialArea48);
        end;
        9: begin
          if ConfirmChoice('Select predefined editor', 0, 1) then begin
            UpdatePbServ;
            { Display the text with its screen attribute. }
            WriteColourAt(28, 9, UserArea33, PadRight(PbSeArea129, 46));
            WriteAt(28, 10, PadRight(PbSeArea131, 20));
          end else begin
            UserArea6 := 0;
            SetuArea12 := GetTermEng3(28, 9, 46, PbSeArea129);
            UserArea6 := 1;
            PbFiArea2 := WordAt(PbSeArea129, 1);
            if not GetStrUtil8([58, 92], PbFiArea2) then begin
              PbFiArea2 := FSearch(FaxTablGetFaxTabl2(PbFiArea2), GetEnv('PATH'));
              if PbFiArea2Ch=#0 then begin
                TermKeysUpdateTermKeys19('Not in PATH', 1);
              end;
            end;
          end;
        end;
        10: begin
          UserArea6 := 0;
          SetuArea12 := GetTermEng3(28, 10, 20, PbSeArea131);
          UserArea6 := 1;
        end;
        11: begin
          UserArea6 := 0;
          SetuArea12 := GetTermEng3(28, 11, 46, PbSeArea130);
          UserArea6 := 1;
        end;
        12: begin
          repeat
            SetuArea12 := WinPickGetWinPick22(28, 12, UserArea33, char(SetuArea20), 45, SetuArea92, SetuArea-SetuArea2);
            SetuArea92 := AddBackslash(TrimChars(SetuArea92, [32]));
            WriteAt(28, 12, PadRight(SetuArea92, 47));
          until TermScrFindDirectory(SetuArea92);
        end;
        13: begin
          repeat
            SetuArea12 := WinPickGetWinPick22(28, 13, UserArea33, char(SetuArea20), 45, SetuArea94, SetuArea-SetuArea2);
            SetuArea94 := AddBackslash(TrimChars(SetuArea94, [32]));
            WriteAt(28, 13, PadRight(SetuArea94, 47));
          until TermScrFindDirectory(SetuArea94);
        end;
        14: begin
          SetuArea12 := WinPickGetWinPick22(28, 14, UserArea33, char(SetuArea20), 45, SetuArea95, SetuArea-SetuArea2);
        end;
        15: begin
          repeat
            SetuArea12 := WinPickGetWinPick22(28, 15, UserArea33, char(SetuArea20), 45, SetuArea96, SetuArea-SetuArea2);
            SetuArea96 := AddBackslash(TrimChars(SetuArea96, [32]));
            WriteAt(28, 15, PadRight(SetuArea96, 47));
          until TermScrFindDirectory(SetuArea96);
        end;
        16: begin
          CallArea4 := ShowDialogs('Change manual directory          ', 'Search TLAN_???\ paths and select',
    'Enter manual path manually', 0, 1);
          if CallArea4=1 then begin
            UpdatePbServ2;
            { Display the text with its screen attribute. }
            WriteColourAt(28, 16, UserArea33, PadRight(SetuArea97, 46));
          end else begin
            repeat
              SetuArea12 := WinPickGetWinPick22(28, 16, UserArea33, char(SetuArea20), 45, SetuArea97, SetuArea-SetuArea2);
              SetuArea97 := AddBackslash(TrimChars(SetuArea97, [32]));
              WriteAt(28, 16, PadRight(SetuArea97, 47));
            until TermScrFindDirectory(SetuArea97);
          end;
        end;
        17: begin
          UserArea6 := 0;
          SetuArea12 := GetTermEng3(28, 17, 46, SetuArea100View);
          UserArea6 := 1;
        end;
        18: begin
          UserArea6 := 0;
          SetuArea12 := GetTermEng3(28, 18, 46, SetuArea101View);
          UserArea6 := 1;
        end;
        19: begin
          SetuArea12 := GetTermEng3(28, 19, 12, SetuArea104);
          if SetuArea12=13 then begin
            SetuArea12 := GetTermEng3(41, 19, 12, SetuArea105View);
          end;
          if SetuArea12=13 then begin
            SetuArea12 := GetTermEng3(54, 19, 12, SetuArea106View);
          end;
          if SetuArea12=13 then begin
            SetuArea12 := GetTermEng3(67, 19, 12, SetuArea107View);
          end;
        end;
        20: begin
          repeat
            SetuArea12 := WinPickGetWinPick22(28, 20, UserArea33, char(SetuArea20), 45, SetuArea102, SetuArea-SetuArea2);
            SetuArea102 := AddBackslash(TrimChars(SetuArea102, [32]));
            WriteAt(28, 20, PadRight(SetuArea102, 47));
          until TermScrFindDirectory(SetuArea102);
        end;
        21: begin
          if SetuArea103Value=0 then begin
            SetuArea103 := 'TER-EXIT.NOW';
          end;
          SetuArea12 := GetTermEng3(28, 21, 12, SetuArea103);
        end;
        22: begin
          SetupGenUpdateDirectory;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  UserArea6 := 0;
  CloseWindow;
end;


function SetupGenWriteWrite2(Arg8: word; Arg9: word; Arg11: word; Arg10: word): byte;
var
  Num: char;
  Flag: byte;
  Value3: TByteArray1;
  Num2: word;
  Num3: word;

begin
  SetupGenWriteWrite2 := 0;
  if ElapsedTicks(7)<8 then begin
    exit;
  end;
  StartClock(7);                                                      { Mark the start of the interval. }
  with PView(SetuArea13)^ do begin
    Num2 := OpCrArea13;
    Num3 := OpCrArea15;
    Num := UpdateOpCrt6;
    Flag := UpdateOpCrt7;
    if SetuArea10=139 then begin
      UpdateOpCrt9(ord(ScreenCols)-22, 7, ord(ScreenCols)-1, 14);
    end else begin
      UpdateOpCrt9(ord(ScreenCols)-47, 14, ord(ScreenCols)-1, 15);
    end;
    WinPArea14 := false;
    inc(FieldValue);
    UserArea95 := chr(112);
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
  WinPArea14 := true;
  OpCrArea13 := Num2;
  OpCrArea15 := Num3;
  UpdateOpCrt5(ord(Num), Flag);
end;


procedure SetupGenUpdateSetupGen18;
var
  Value: TByteArray1;
  Temp: TStr50;

begin
  WinPArea14 := false;
  if SetuArea10=139 then begin
    WindowsUpdateWindows43(char(ord(ScreenCols)-23), char(7), char(ord(ScreenCols)-1), char(14), char(112), 32);
    Temp := RepeatChar(ord(ProtArea), 21);
    WriteAt(ord(ScreenCols)-23, 6, ' '+Temp+' ');
    WriteAt(ord(ScreenCols)-23, 15, ' '+Temp+' ');
  end else begin
    WindowsUpdateWindows43(char(ord(ScreenCols)-48), char(14), char(ord(ScreenCols)-1), char(15), char(112), 32);
    Temp := RepeatChar(ord(ProtArea), 48);
    WriteAt(ord(ScreenCols)-48, 13, Temp);
    WriteAt(ord(ScreenCols)-48, 16, Temp);
  end;
  WinPArea14 := true;
end;


procedure SetupGenUpdateTerminal(var Arg12);
var
  Num: word;
  Flag: boolean;
  Value3: byte;

begin
  { Check the largest free heap block. }
  Flag := (ExtPArea23=0) and ((maxavail>5368) and ((SetuArea47<>0) or (SetuArea47=0) and (SetuArea10<>187)));
  if Flag then begin
    getmem(SetuArea13, 1272);
    if SetuArea10=139 then begin
      with PView2(SetuArea13)^ do begin
        FieldValue4 := 1;
        FieldValue5 := 0;
        if PbSeArea56=49 then begin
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
      with PView3(SetuArea13)^ do begin
        if PbSeArea56=49 then begin
          FieldData30 := 'Vielen Dank fÅr das Upgrade von';
        end else if PbSeArea56=45 then begin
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
  OpenWindow(CallArea4-13, 6, char(CallArea4+14), char(22), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Change configuration ');
  UserArea95 := UserArea32;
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
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(0);
    PbFiArea2 := 'SCGTMFPEHLUNAXR';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));
    ModeArea := 1;
    ModeArea36 := 79;
    if Flag then begin
      SetuArea14 := longint(@SetupGenWriteWrite2);
    end;
    Num := PickItem(1, 15, PbSeArea408, ord(UserArea34), 1, 0, 1);
    SetuArea14 := longint(@GetWinPick);
    if Num=79 then begin
      UpdateWindows;
      Value3 := 1;
      RunSetupGen4;
      UpdateWindows2;
    end else if Num=13 then begin
      UpdateWindows;
      Value3 := 1;
      case PbSeArea408 of
        1: begin
          UpdateHostCfg(Num, byte(Arg12));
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
          UpdateUserCfg;
        end;
        9: begin
          UpdateUserCfg2;
        end;
        10: begin
          RunUserCfg2;
        end;
        11: begin
          UpdateUserCfg3;
        end;
        12: begin
          UpdateUserCfg4;
        end;
        13: begin
          UpdateHostCfg2;
        end;
        14: begin
          FaxViewUpdateFaxView2;
        end;
        15: begin
          InfoTextUpdateInfoText14;
        end;
      end;
      UpdateWindows2;
    end;
  until (Num=27) or (HostArea4<>0);
  if (SetuArea59<>0) and (Value3<>0) then begin
    TermKeysSetWrite(0);
  end;
  CloseWindow;
  RunWindows3;
  PositionWindows;
  if Flag then begin
    freemem(SetuArea13, 1272);                                        { Return the work area to the heap. }
  end;
end;


procedure SetupGenUpdateSetupGen23;
var
  Value: byte;

begin
  if not TermKeysGetTermKeys22(1) then begin
    exit;
  end;
  FormatHelpListFiles(0);
  Value := 0;
  WinPArea9 := true;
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
