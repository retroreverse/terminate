{ Setup: general toggles, memory, editor. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit SetupGen;
interface
uses TTypes;
procedure ShowSetupGen2;
procedure RunSetupGen9;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, TermUI, InfoText, ProtoCfg, ModemCfg, PortCfg, HostCfg,
  UserCfg, TermUtil, TransEd, ModeList, HelpList, TermEng, TermEmul, FileUtil, WinPick, Windows, MouseDrv, MenuFmt,
  StrUtil, Country, OpCrt;
var
  SetuBufBuffer: array[0..1] of TStr20 absolute SetuBuf;
  ConfBufView: ZSet absolute ConfBuf;
  ConfBuf2View: ZSet absolute ConfBuf2;
  ConfBuf3View: ZSet absolute ConfBuf3;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag15Buffer: array[0..1] of byte absolute ConfFlag15;
  ConfNumCount: longint absolute ConfNum;
  ConfTotal3Word: word absolute ConfTotal3;
  StrUFlagView: TStr1 absolute StrUFlag;
  UITotalPtr: pointer absolute UITotal;
  PhonNum2Value: byte absolute PhonNum2;
  MainFlag6Word: word absolute MainFlag6;
  Slot49: array[0..1] of record v: TStr4; f: array[1..61] of byte end absolute SetuFlag13;
  SetuFlag13Buffer: array[0..1] of TStr65 absolute SetuFlag13;
  InfoBuf4View: TStr20 absolute InfoBuf4;
  Slot50: array[0..1] of record v: TStr60; f: array[1..5] of byte end absolute SetuBuf2;
  SetuBuf2Buffer: array[0..1] of TStr65 absolute SetuBuf2;
  SetuTotal2Value: byte absolute SetuTotal2;
  SetuNumValue: byte absolute SetuNum;
  UINum5Value: byte absolute UINum5;
  SetuNum2Value: byte absolute SetuNum2;
  SetuNum3Value: byte absolute SetuNum3;
  InfoNum7Value: byte absolute InfoNum7;
  DialFlag12View: TStr1 absolute DialFlag12;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UIFlag31View: TStr1 absolute UIFlag31;
  InfoFlag30View: TStr1 absolute InfoFlag30;
  UITotal2Value: byte absolute UITotal2;
  InfoTotal9Value: byte absolute InfoTotal9;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  SetuFlag68View: TStr46 absolute SetuFlag68;
  Slot51: array[0..1] of record v: TStr12; f: array[1..47] of byte end absolute SetuBuf3;
  SetuBuf3Buffer: array[0..1] of TStr59 absolute SetuBuf3;
  SetuFlag69View: TStr46 absolute SetuFlag69;
  Slot35: array[0..1] of record v: TStr46; f: array[1..13] of byte end absolute SetuBuf4;
  SetuBuf4Buffer: array[0..1] of TStr59 absolute SetuBuf4;
  SetuBuf5Text: string absolute SetuBuf5;
  FileFlag17View: TStr46 absolute FileFlag17;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  SetuFlag71Text: string absolute SetuFlag71;
  SetuFlag71View: TStr46 absolute SetuFlag71;
  SetuFlag72Text: string absolute SetuFlag72;
  SetuFlag72View: TStr46 absolute SetuFlag72;
  SetuArea6Value: byte absolute SetuArea6;
  InfoFlag32View: TStr20 absolute InfoFlag32;
  SetuArea8Text: string absolute SetuArea8;
  SetuArea9Text: string absolute SetuArea9;
  SetuFlag73Text: string absolute SetuFlag73;
  FileArea6Value: byte absolute FileArea6;
  CallNumValue: byte absolute CallNum;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag8Buffer: array[0..1] of byte absolute ImpoFlag8;
  ImpoFlag8Text: string absolute ImpoFlag8;
  ProgFlagView: TStr80 absolute ProgFlag;
{ Run setup gen. }
procedure RunSetupGen9;
var
  Buf194: array[1..2] of byte;
  Val: byte absolute Buf194;
  Num6: word absolute Buf194;
  { Run setup gen. }
  procedure RunSetupGen2;
    { Setup gen get. }
    function SetupGenGet(TCharArray1: byte): string;
    begin
      case TCharArray1 of
        0: begin
          SetupGenGet := 'XMS/EMS/Disk';
        end;
        1: begin
          SetupGenGet := 'EMS/XMS/Disk';
        end;
        2: begin
          SetupGenGet := 'XMS/Disk';
        end;
        3: begin
          SetupGenGet := 'EMS/Disk';
        end;
        4: begin
          SetupGenGet := 'Disk';
        end;
        5: begin
          SetupGenGet := 'None';
        end;
      end;
    end;
    { Filefinder/Scan drives settings and help. }
    procedure SetupGenFreeBufferTime(var TCharArray1);
    begin
      OpenWindow(CentreCol + 5, 1, CentreCol + 16, 26, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Drives ');
      UserFlag50 := UserFlag9;
      for CallNum := 3 to 26 do begin
        WriteAt(3, CallNum - 2, chr(CallNum + 64)+':');
      end;
      FileFlag32 := 1;
      repeat
        UserFlag50 := UserFlag9;
        for CallTotal3 := 3 to 26 do begin
          CallTotal4 := longint(1) shl CallTotal3;
          if (longint(TCharArray1) and CallTotal4)=0 then begin
            WriteAt(8, word(CallTotal3 - 2), ' ');
          end else begin
            WriteAt(8, word(CallTotal3 - 2), 'þ');
          end;
        end;
        ConfFlag3 := 1;
        ConfNum := 32;
        SetHelpTopic('GENERALM.HLP', '^hFilefinder/Scan drives^n');
        HelpBufPtr := @ShowContextHelp;
        LastKey := PickItem(1, 24, FileFlag32, ConfFlag31, 2, 5, 0);
        CallTotal3 := FileFlag32;
        CallTotal4 := longint(1) shl (CallTotal3 + 2);
        if (LastKey=13) or (LastKey=32) then begin
          longint(TCharArray1) := longint(TCharArray1) xor CallTotal4;
        end;
      until LastKey=27;
      CloseWindow;
      FormatHelpListFiles(8);
    end;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' General options 1 ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(23, 1, 23, 21, DialFlag4);
    WriteAt(23, 0, chr(UserFlag3));
    WriteAt(23, 22, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Swap method');
    WriteAt(2, 2, 'Swap when shelling');
    WriteAt(2, 3, 'Warning days');
    WriteAt(2, 4, 'ScrollBack buffer kb');
    WriteAt(2, 5, 'Time format');
    WriteAt(2, 6, 'Country code');
    WriteAt(2, 7, 'Pause time / char');
    WriteAt(2, 8, 'Minimum diskspace');
    WriteAt(2, 9, 'Tag char');
    WriteAt(2, 10, 'Edit background');
    WriteAt(2, 11, 'Online warn minutes');
    WriteAt(2, 12, 'Information time');
    WriteAt(2, 13, 'Max log size kb');
    WriteAt(2, 14, 'Inactivity seconds');
    WriteAt(2, 15, 'Audio control');
    WriteAt(2, 16, 'Auto password');
    WriteAt(2, 17, 'Separators');
    WriteAt(2, 18, 'Filefinder drives');
    WriteAt(2, 19, 'Scan drives');
    WriteAt(2, 20, 'Release buffer');
    WriteAt(2, 21, 'Menu background');
    WriteAt(25, 17, 'Thousand    Decimal    Date    Time    Lines');
    UserFlag50 := SetuFlag10;
    WriteAt(25, 1, SetupGenGet(SetuFlag12));
    WriteAt(25, 2, OnOff(SwapMode));
    WriteAt(25, 3, LongStr(PhonNum2));
    WriteAt(25, 4, LongStr(MainFlag6Word div 500));
    if SetuFlag14<>0 then begin
      WriteAt(25, 5, '24-hour');
    end else begin
      WriteAt(25, 5, '12-hour');
    end;
    WriteAt(25, 6, LongStr(InfoNum7));
    WriteAt(30, 6, PadRight(GetCountry5(InfoNum7), 30));
    WriteAt(25, 7, LongStr(SetuFlag15));
    WriteAt(30, 7, InfoBuf4View);
    WriteAt(25, 8, LongStr(SetuTotal2));
    WriteAt(25, 9, chr(FileFlag15));
    WriteAt(25, 10, chr(SetuFlag16));
    WriteAt(25, 11, LongStr(SetuFlag17));
    WriteAt(25, 12, LongStr(InfoFlag29));
    WriteAt(25, 13, LongStr(SetuNum));
    WriteAt(25, 14, LongStr(UINum5));
    WriteAt(25, 15, ZeroPad(SetuNum2 div 60, 2)+':'+ZeroPad(SetuNum2 mod 60, 2)+' - '+ZeroPad(SetuNum3 div 60, 2)+
':'+ZeroPad(SetuNum3 mod 60, 2));
    WriteAt(25, 16, LongStr(DialFlag11));
    WriteAt(34, 17, InfoFlag30View);
    WriteAt(45, 17, UIFlag31View);
    WriteAt(53, 17, DialFlag12View);
    WriteAt(61, 17, ZoneFlagView);
    WriteAt(70, 17, chr(CallFlag3));
    WriteAt(25, 20, YesNo(MainFlag7));
    WriteAt(25, 21, chr(TranFlag16));
    FormatHelpListFiles(8);
    repeat
      SetHelpTopic('GENERALM.HLP', '^hGeneral options 1^n');            { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 21, SetuFlag79, ConfFlag31, 1, 22, 1);
      if LastKey=13 then begin
        case SetuFlag79 of
          1: begin
            OpenWindow(CentreCol - 13, 7, CentreCol + 11, 14, ConfFlag30, UserFlag9, 1, 2, HostFlag27,
  ' Select swap method ');
            UserFlag50 := UserFlag9;
            for CallNum := 0 to 5 do begin
              WriteAt(2, CallNum + 1, SetupGenGet(CallNumValue));
            end;
            FormatHelpListFiles(9);
            repeat
              FileFlag32 := SetuFlag12 + 1;
              SetHelpTopic('GENERALM.HLP', '^hSwap method^n');
              HelpBufPtr := @ShowContextHelp;
              LastKey := PickItem(1, 6, FileFlag32, ConfFlag31, 1, 0, 1);
              if (LastKey=13) or (LastKey=32) then begin
                SetuFlag12 := FileFlag32 - 1;
              end;
            until (LastKey=27) or (LastKey=13) or (LastKey=32);
            CloseWindow;
            WriteColourAt(25, 1, SetuFlag10, PadRight(SetupGenGet(SetuFlag12), 12));
            FormatHelpListFiles(8);
            LastKey := 0;
          end;
          2: begin
            ToggleOnOff(25, 2, SwapMode);
          end;
          3: begin
            SetuNum4 := DrawWinPick4(25, 3, SetuFlag10, SetuFlag11, 4, 1095, PhonNum2Value);
          end;
          4: begin
            PhonNum3 := MainFlag6Word div 500;
            SetuNum4 := DrawWinPick4(25, 4, SetuFlag10, SetuFlag11, 3, 128, PhonNum3Value);
            if PhonNum3<10 then begin
              PhonNum3 := 10;
            end else begin
              if PhonNum3>128 then begin
                PhonNum3 := 128;
              end;
            end;
            if (500 * PhonNum3)<>MainFlag6Word then begin
              if ((500 * PhonNum3)>MainFlag6Word) and (((500 * PhonNum3) - MainFlag6Word)>(maxavail + 10000)) then begin
                ShowErrorMessage('Not enough memory', 1);
              end else begin
                freemem(UITotalPtr, MainFlag6Word);                     { Return the work area to the heap. }
                freemem(DialAddr, MainFlag6Word);
                MainFlag6Word := 500 * PhonNum3;
                ConfigAllocBufferMemory;
              end;
            end;
            FormatHelpListFiles(8);
            WriteColourAt(25, 4, SetuFlag10, LongStr(MainFlag6Word div 500)+' ');
          end;
          5: begin
            ToggleOnOff(25, 5, SetuFlag14);
            if SetuFlag14<>0 then begin
              WriteAt(25, 5, '24-hour');
            end else begin
              WriteAt(25, 5, '12-hour');
            end;
            MenuFlag := SetuFlag14;
          end;
          6: begin
            DialogsUpdate;
            PhonNum3 := InfoNum7;
            SetuNum4 := DrawWinPick4(25, 6, SetuFlag10, SetuFlag11, 3, 999, InfoNum7Value);
            WriteAt(30, 6, PadRight(GetCountry5(InfoNum7), 30));
            if (PhonNum3<>InfoNum7) and (ConfirmChoice('Install international prefix and phoneconvert', 0, 1)<>0) then
  begin
              InfoTextUpdate;
              InfoTextUpdate2;
            end;
            FormatHelpListFiles(8);
          end;
          7: begin
            PhonNum3 := SetuFlag15;
            SetuNum4 := DrawWinPick3(25, 7, SetuFlag10, SetuFlag11, 3, 255, SetuFlag15);
            if SetuFlag15<5 then begin
              SetuFlag15 := 5;
            end;
            WriteColourAt(25, 7, SetuFlag10, LongStr(SetuFlag15));
            if SetuNum4<>27 then begin
              SetuNum4 := GetTermEng3(30, 7, 20, InfoBuf4View);
            end;
          end;
          8: begin
            SetuNum4 := DrawWinPick6(25, 8, SetuFlag10, SetuFlag11, 10, 1000000000, SetuTotal2Value);
          end;
          9: begin
            SetuNum4 := ShowWindows(40, 2, ConfFlag31, ConfFlag30, UserFlag9, HostFlag27, FileFlag15, 0);
            WriteColourAt(25, 9, SetuFlag10, chr(FileFlag15));
          end;
          10: begin
            SetuNum4 := ShowWindows(40, 2, ConfFlag31, ConfFlag30, UserFlag9, HostFlag27, SetuFlag16, 0);
            WriteColourAt(25, 10, SetuFlag10, chr(SetuFlag16));
            WinPFlag := SetuFlag16;
          end;
          11: begin
            SetuNum4 := DrawWinPick3(25, 11, SetuFlag10, SetuFlag11, 3, 255, SetuFlag17);
          end;
          12: begin
            SetuNum4 := DrawWinPick3(25, 12, SetuFlag10, SetuFlag11, 3, 100, InfoFlag29);
          end;
          13: begin
            SetuNum4 := DrawWinPick4(25, 13, SetuFlag10, SetuFlag11, 4, 1024, SetuNumValue);
          end;
          14: begin
            SetuNum4 := DrawWinPick4(25, 14, SetuFlag10, SetuFlag11, 5, 65535, UINum5Value);
          end;
          15: begin
            if StarFlag5<>0 then begin
              ShowDialogsConfiguration;
            end else begin
              ImpoFlag8Text := ZeroPad(SetuNum2 div 60, 2)+':'+ZeroPad(SetuNum2 mod 60, 2);
              SetuNum4 := RunWinPick4(25, 15, SetuFlag10, SetuFlag11, 5, ImpoFlag8Text, ConfBufView+[58]);
              TermEngCopyText(ImpoFlag8Text, SetuNum2Value);
              WriteColourAt(25, 15, SetuFlag10, ZeroPad(SetuNum2 div 60, 2)+':'+ZeroPad(SetuNum2 mod 60, 2));
              ImpoFlag8Text := ZeroPad(SetuNum3 div 60, 2)+':'+ZeroPad(SetuNum3 mod 60, 2);
              SetuNum4 := RunWinPick4(33, 15, SetuFlag10, SetuFlag11, 5, ImpoFlag8Text, ConfBufView+[58]);
              TermEngCopyText(ImpoFlag8Text, SetuNum3Value);
              WriteColourAt(33, 15, SetuFlag10, ZeroPad(SetuNum3 div 60, 2)+':'+ZeroPad(SetuNum3 mod 60, 2));
            end;
          end;
          16: begin
            SetuNum4 := DrawWinPick3(25, 16, SetuFlag10, SetuFlag11, 2, 24, DialFlag11);
          end;
          17: begin
            SetuNum4 := GetWinPick9(34, 17, SetuFlag10, SetuFlag11, SetuFlag21);
            StrUArea := InfoFlag30View;
            if SetuNum4=13 then begin
              SetuNum4 := GetWinPick9(45, 17, SetuFlag10, SetuFlag11, SetuFlag20);
            end;
            StrUFlagView := UIFlag31View;
            if SetuNum4=13 then begin
              SetuNum4 := GetWinPick9(53, 17, SetuFlag10, SetuFlag11, SetuFlag18);
            end;
            NodeArea := DialFlag12View;
            if SetuNum4=13 then begin
              SetuNum4 := GetWinPick9(61, 17, SetuFlag10, SetuFlag11, SetuFlag19);
            end;
            MenuArea := ZoneFlagView;
            if SetuNum4=13 then begin
              SetuNum4 := ShowWindows(40, 2, ConfFlag31, ConfFlag30, UserFlag9, HostFlag27, CallFlag3, 0);
            end;
            WriteColourAt(70, 17, SetuFlag10, chr(CallFlag3));
            FormatHelpListFiles(8);
          end;
          18: begin
            SetupGenFreeBufferTime(UITotal2Value);
          end;
          19: begin
            SetupGenFreeBufferTime(InfoTotal9Value);
          end;
          20: begin
            ToggleYesNo(25, 20, MainFlag7);
          end;
          21: begin
            SetuNum4 := ShowWindows(40, 2, ConfFlag31, ConfFlag30, UserFlag9, HostFlag27, TranFlag16, 0);
            WriteColourAt(25, 21, SetuFlag10, chr(TranFlag16));
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { Run setup gen. }
  procedure RunSetupGen3;
    { Get setup gen help. }
    function GetSetupGenHelp(TCharArray1: byte): TStr20;
    begin
      case TCharArray1 of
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
    { General options 2 settings and help. }
    function ShowSetupGenStatus2(TCharArray1: byte): TStr35;
    begin
      case TCharArray1 of
        1: begin
          ShowSetupGenStatus2 := 'Time 11:59:59';
        end;
        2: begin
          ShowSetupGenStatus2 := 'Online 15:59 (min/sec)';
        end;
        3: begin
          ShowSetupGenStatus2 := PadRight(CallArea, 5)+StrUtilDeleteText4(375);
        end;
        4: begin
          ShowSetupGenStatus2 := 'Online 00:15 (hour/min)';
        end;
        5: begin
          ShowSetupGenStatus2 := PadRight(HostArea5, 5)+StrUtilDeleteText4((HostTotal3 * 375) div 1000);
        end;
        6: begin
          ShowSetupGenStatus2 := ' x=  80  y=  24';
        end;
      end;
    end;
  begin
    OpenWindow(CentreCol - 37, 10, CentreCol + 37, 15, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' General options 2 ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(23, 1, 23, 4, DialFlag4);
    WriteAt(23, 0, chr(UserFlag3));
    WriteAt(23, 5, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Status start offline');
    WriteAt(2, 2, 'Status start online');
    WriteAt(2, 3, 'Status end offline');
    WriteAt(2, 4, 'Status end online');
    UserFlag50 := SetuFlag10;
    WriteAt(25, 1, GetSetupGenHelp(SetuFlag22));
    WriteAt(25, 2, GetSetupGenHelp(SetuFlag23));
    WriteAt(25, 3, ShowSetupGenStatus2(SetuFlag24));
    WriteAt(25, 4, ShowSetupGenStatus2(SetuFlag25));
    FormatHelpListFiles(10);
    repeat
      SetHelpTopic('GENERALM.HLP', '^hGeneral options 2');              { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 4, SetuFlag80, ConfFlag31, 1, 22, 1);
      if LastKey=13 then begin
        case SetuFlag80 of
          1: begin
            inc(SetuFlag22);
            if SetuFlag22>4 then begin
              SetuFlag22 := 1;
            end;
            WriteAt(25, 1, PadRight(GetSetupGenHelp(SetuFlag22), 25));
          end;
          2: begin
            inc(SetuFlag23);
            if SetuFlag23>4 then begin
              SetuFlag23 := 1;
            end;
            WriteAt(25, 2, PadRight(GetSetupGenHelp(SetuFlag23), 25));
          end;
          3: begin
            inc(SetuFlag24);
            if SetuFlag24>6 then begin
              SetuFlag24 := 1;
            end;
            WriteAt(25, 3, PadRight(ShowSetupGenStatus2(SetuFlag24), 35));
          end;
          4: begin
            inc(SetuFlag25);
            if SetuFlag25>6 then begin
              SetuFlag25 := 1;
            end;
            WriteAt(25, 4, PadRight(ShowSetupGenStatus2(SetuFlag25), 35));
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { External support settings and help. }
  procedure ShowSetupGenHelp;
  begin
    OpenWindow(CentreCol - 38, 2, CentreCol + 38, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' External support ');
    UserFlag50 := UserFlag9;
    WriteAt(3, 15, '!P=COM1-8   !C=COM0-7   !0=DownPath   !E=No COMMAND.COM');
    WriteAt(3, 16, '!M=Swap !W=Wait  !B=Baud !L=LinkRate  !I=Irq !A=Address');
    WriteAt(3, 17, '!F=FileName !CD=Change path !25,!30,!43,!50=Screen size');
    WriteAt(3, 18, '@HELP for online help');
    for CallNum := 1 to 12 do begin
      UserFlag50 := UserFlag9;
      WriteAt(3, CallNum + 1, 'F'+LongStr(CallNum));
      if CallNum<10 then begin
        PutCellAttr(4, CallNum + 1, FileFlag14);
      end;
      UserFlag50 := SetuFlag10;
      WriteAt(9, CallNum + 1, SetuFlag13Buffer[CallNum]);
      WriteAt(15, CallNum + 1, SetuBuf2Buffer[CallNum]);
    end;
    PutCellAttr(5, 11, FileFlag14);
    FormatHelpListFiles(11);
    repeat
      SetuFlag8 := 48;
      for CallNum := 1 to 9 do begin
        ConfFlag15Buffer[CallNum] := CallNum + 48;
      end;
      SetHelpTopic('GENERALM.HLP', '^hExternal support^n');             { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 12, SetuFlag81, ConfFlag31, 2, 6, 1);
      if LastKey=13 then begin
        SetuNum4 := 13;
        if SetuFlag81<=10 then begin
          SetuNum4 := GetTermEng3(9, SetuFlag81 + 1, 4, Slot49[SetuFlag81].v);
        end;
        if SetuNum4=13 then begin
          SetuNum4 := GetTermEng3(15, SetuFlag81 + 1, 60, Slot50[SetuFlag81].v);
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;
  { Window for General options. }
  procedure ShowSetupGen;
  begin
    OpenWindow(CentreCol, 10, CentreCol + 22, 14, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' General options ');
    UserFlag50 := UserFlag9;
    for CallNum := 1 to 3 do begin
      WriteAt(2, CallNumValue, SetuBufBuffer[CallNum]);
    end;
    repeat
      FormatHelpListFiles(7);
      SetHelpTopic('GENERALM.HLP', '');
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 3, SetuFlag78, ConfFlag31, 1, 0, 1);
      if LastKey=13 then begin
        case SetuFlag78 of
          1: begin
            RunSetupGen2;
          end;
          2: begin
            RunSetupGen3;
          end;
          3: begin
            ShowSetupGenHelp;
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { Run setup gen. }
  procedure RunSetupGen4;
  var
    Val2: byte;
    Val3: byte absolute Val2;
    { Write the text in the active window. }
    procedure DrawSetupGen;
    begin
      UserFlag50 := SetuFlag10;
      WriteAt(23, 1, OnOff(SetuFlag56));
      WriteAt(23, 2, OnOff(SetuFlag66));
      WriteAt(23, 4, OnOff(EngFlag23));
      WriteAt(23, 5, OnOff(SetuFlag27));
      WriteAt(23, 6, OnOff(SetuFlag49));
      WriteAt(23, 7, OnOff(SetuFlag54));
      WriteAt(23, 9, OnOff(SetuFlag39));
      WriteAt(23, 10, OnOff(StarFlag20));
      WriteAt(23, 11, OnOff(SetuFlag59));
      WriteAt(23, 12, OnOff(SetuFlag30));
      WriteAt(23, 13, OnOff(SetuFlag35));
      WriteAt(23, 14, OnOff(SetuFlag64));
      WriteAt(23, 15, OnOff(SetuFlag42));
      WriteAt(23, 16, OnOff(DialFlag14));
      WriteAt(23, 17, OnOff(SetuFlag57));
      WriteAt(23, 18, OnOff(SetuFlag34));
      WriteAt(23, 19, OnOff(DialFlag16));
      WriteAt(23, 20, OnOff(SetuFlag44));
      WriteAt(49, 1, OnOff(SetuFlag37));
      WriteAt(49, 2, OnOff(StarFlag19));
      WriteAt(49, 3, OnOff(SetuFlag40));
      WriteAt(49, 4, OnOff(SetuFlag45));
      WriteAt(49, 5, OnOff(SetuFlag65));
      WriteAt(49, 6, OnOff(SetuFlag60));
      WriteAt(49, 7, OnOff(MainFlag8));
      WriteAt(49, 8, OnOff(SetuFlag43));
      WriteAt(49, 9, OnOff(SetuFlag33));
      WriteAt(49, 11, OnOff(SetuFlag50));
      WriteAt(49, 12, OnOff(SetuFlag51));
      WriteAt(49, 13, OnOff(SetuFlag52));
      WriteAt(49, 14, OnOff(SetuFlag55));
      WriteAt(49, 15, OnOff(SetuFlag58));
      WriteAt(49, 16, OnOff(SetuFlag74));
      WriteAt(49, 18, OnOff(DialFlag13));
      WriteAt(49, 19, OnOff(DialFlag15));
      WriteAt(49, 20, OnOff(SetuFlag38));
      WriteAt(49, 21, OnOff(SetuFlag31));
      WriteAt(49, 22, OnOff(SetuFlag32));
      WriteAt(75, 1, OnOff(SetuFlag46));
      WriteAt(75, 2, OnOff(SetuFlag47));
      WriteAt(75, 3, OnOff(SetuFlag48));
      WriteAt(75, 4, OnOff(SetuFlag61));
      WriteAt(75, 6, OnOff(SetuFlag28));
      WriteAt(75, 7, OnOff(SetuFlag36));
      WriteAt(75, 9, OnOff(SetuFlag29));
      WriteAt(75, 10, OnOff(SetuFlag41));
      WriteAt(75, 11, OnOff(FidoFlag11));
      WriteAt(75, 12, OnOff(SetuFlag63));
      WriteAt(75, 13, OnOff(SetuFlag67));
      WriteAt(75, 14, OnOff(MainFlag9));
      WriteAt(75, 15, OnOff(FileFlag16));
      WriteAt(75, 16, OnOff(SetuFlag26));
      WriteAt(75, 17, OnOff(SetuFlag62));
      WriteAt(75, 18, OnOff(SetuFlag53));
      WriteAt(75, 19, OnOff(SetuFlag75));
      WriteAt(75, 20, OnOff(SetuFlag76));
    end;
    { Save the screen for the dialogue. }
    procedure ShowSetupGenCapture;
    begin
      if EngFlag23<>0 then begin
        KeysFlag := KeysFlag or 1;
      end else begin
        KeysFlag := KeysFlag and 254;
      end;
      WinPFlag7 := SetuFlag28;
      if SetuFlag28<>0 then begin
        RunMouseDrv15;
      end else begin
        RunMouseDrv16;
      end;
      EngFlag32 := SetuFlag33;
      SetuFlag3 := byte((ExtendedKeyboard<>0) and (SetuFlag36<>0));
      EngFlag29 := SetuFlag46;
      EngFlag30 := SetuFlag47;
      EngFlag31 := SetuFlag48;
      KeysFlag22 := SetuFlag50;
      StarFlag3 := SetuFlag54;
      InfoFlag3 := SetuFlag56;
      XferFlag8 := SetuFlag56;
      if XferFlag8<>0 then begin
        RunWindows3;
      end else begin
        RunWindows4;
      end;
    end;
  begin
    Val3 := XferFlag8;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 24, ConfFlag30, UserFlag9, 3, 0, HostFlag27, '');
    UserFlag50 := ConfFlag30;
    ProcessWindows(21, 1, 21, 22, DialFlag4);
    ProcessWindows(27, 1, 27, 22, DialFlag4);
    ProcessWindows(47, 1, 47, 22, DialFlag4);
    ProcessWindows(53, 1, 53, 22, DialFlag4);
    ProcessWindows(73, 1, 73, 22, DialFlag4);
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 23, chr(UserFlag4));
    WriteAt(27, 0, chr(UserFlag3));
    WriteAt(27, 23, chr(UserFlag4));
    WriteAt(47, 0, chr(UserFlag3));
    WriteAt(47, 23, chr(UserFlag4));
    WriteAt(53, 0, chr(UserFlag3));
    WriteAt(53, 23, chr(UserFlag4));
    WriteAt(73, 0, chr(UserFlag3));
    WriteAt(73, 23, chr(UserFlag4));
    WriteAt(61, 0, chr(HelpFlag3)+' Toggles '+chr(HelpFlag2));
    ColourRect(62, 0, 70, 0, HostFlag27);
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Blind support');
    WriteAt(2, 2, 'Deaf support');
    WriteAt(2, 4, 'Sound');
    WriteAt(2, 5, 'Connect alarm');
    WriteAt(2, 6, 'Transfer then beep');
    WriteAt(2, 7, 'Key click');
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
    WriteAt(55, 9, 'Auto ANSI');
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
      if SetuFlag82=1 then begin
        FormatHelpListFiles(12);
        repeat
          ConfFlag3 := 1;
          ConfNumCount := 21823819;
          SetuTotal := 17760265;
          ConfTotal3Word := 32;
          SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
          HelpBufPtr := @ShowContextHelp;
          ConfFlag2 := 0;
          ConfFlag8 := 0;
          SetuFlag5 := 0;
          SetuFlag6 := 0;
          SetuFlag7 := 0;
          LastKey := PickItem(1, 22, SetuFlag83, ConfFlag31, 1, 20, 1);
          if (SetuFlag28<>0) and (MousePress(MousFlag3, CallNumValue, SetuFlag2, KeysFlag6)<>0) then begin
            if SetuFlag2>=49 then begin
              LastKey := 271;
            end else begin
              if SetuFlag2>=27 then begin
                LastKey := 9;
              end else begin
                LastKey := 13;
              end;
            end;
          end;
          if (LastKey=32) or (LastKey=13) then begin
            case SetuFlag83 of
              1: begin
                ToggleOnOff(23, 1, SetuFlag56);
                ShowSetupGenCapture;
              end;
              2: begin
                ToggleOnOff(23, 2, SetuFlag66);
              end;
              4: begin
                if StarFlag5<>0 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 4, EngFlag23);
                  ShowSetupGenCapture;
                end;
              end;
              5: begin
                if StarFlag5<>0 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 5, SetuFlag27);
                end;
              end;
              6: begin
                ToggleOnOff(23, 6, SetuFlag49);
              end;
              7: begin
                ToggleOnOff(23, 7, SetuFlag54);
                ShowSetupGenCapture;
              end;
              9: begin
                if StarFlag17=3 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 9, SetuFlag39);
                end;
              end;
              10: begin
                if StarFlag17=3 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 10, StarFlag20);
                end;
              end;
              11: begin
                if StarFlag17=3 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 11, SetuFlag59);
                end;
              end;
              12: begin
                ToggleOnOff(23, 12, SetuFlag30);
              end;
              13: begin
                ToggleOnOff(23, 13, SetuFlag35);
              end;
              14: begin
                ToggleOnOff(23, 14, SetuFlag64);
              end;
              15: begin
                ToggleOnOff(23, 15, SetuFlag42);
              end;
              16: begin
                ToggleOnOff(23, 16, DialFlag14);
              end;
              17: begin
                ToggleOnOff(23, 17, SetuFlag57);
              end;
              18: begin
                ToggleOnOff(23, 18, SetuFlag34);
              end;
              19: begin
                ToggleOnOff(23, 19, DialFlag16);
              end;
              20: begin
                ToggleOnOff(23, 20, SetuFlag44);
              end;
            end;
          end;
        until (LastKey=27) or (LastKey=9) or (LastKey=271) or (LastKey=331) or (LastKey=333);
      end else begin
        if SetuFlag82=2 then begin
          if SetuFlag83>22 then begin
            SetuFlag83 := 22;
          end;
          FormatHelpListFiles(13);
          repeat
            ConfFlag3 := 1;
            ConfNumCount := 21823819;
            SetuTotal := 17760265;
            ConfTotal3Word := 32;
            SetHelpTopic('TOGGLESM.HLP', '');                           { Select help for this screen. }
            HelpBufPtr := @ShowContextHelp;
            ConfFlag2 := 0;
            ConfFlag11 := 0;
            ConfFlag14 := 0;
            LastKey := PickItem(1, 22, SetuFlag83, ConfFlag31, 28, 46, 1);
            if (SetuFlag28<>0) and (MousePress(MousFlag3, CallNumValue, SetuFlag2, KeysFlag6)<>0) then begin
              if SetuFlag2<=26 then begin
                LastKey := 271;
              end else begin
                if SetuFlag2>=49 then begin
                  LastKey := 9;
                end else begin
                  LastKey := 13;
                end;
              end;
            end;
            if (LastKey=32) or (LastKey=13) then begin
              case SetuFlag83 of
                1: begin
                  ToggleOnOff(49, 1, SetuFlag37);
                end;
                2: begin
                  ToggleOnOff(49, 2, StarFlag19);
                end;
                3: begin
                  ToggleOnOff(49, 3, SetuFlag40);
                end;
                4: begin
                  ToggleOnOff(49, 4, SetuFlag45);
                end;
                5: begin
                  ToggleOnOff(49, 5, SetuFlag65);
                end;
                6: begin
                  ToggleOnOff(49, 6, SetuFlag60);
                end;
                7: begin
                  ToggleOnOff(49, 7, MainFlag8);
                end;
                8: begin
                  ToggleOnOff(49, 8, SetuFlag43);
                end;
                9: begin
                  ToggleOnOff(49, 9, SetuFlag33);
                  ShowSetupGenCapture;
                end;
                11: begin
                  ToggleOnOff(49, 11, SetuFlag50);
                  ShowSetupGenCapture;
                end;
                12: begin
                  ToggleOnOff(49, 12, SetuFlag51);
                  SetuFlag52 := 0;
                  WriteColourAt(49, 13, SetuFlag10, OnOff(SetuFlag52));
                end;
                13: begin
                  ToggleOnOff(49, 13, SetuFlag52);
                  SetuFlag51 := 0;
                  WriteColourAt(49, 12, SetuFlag10, OnOff(SetuFlag51));
                end;
                14: begin
                  ToggleOnOff(49, 14, SetuFlag55);
                end;
                15: begin
                  if StarFlag17=3 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ToggleOnOff(49, 15, SetuFlag58);
                  end;
                end;
                16: begin
                  if StarFlag17=3 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ToggleOnOff(49, 16, SetuFlag74);
                  end;
                end;
                18: begin
                  if StarFlag5<>0 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ToggleOnOff(49, 18, DialFlag13);
                  end;
                end;
                19: begin
                  ToggleOnOff(49, 19, DialFlag15);
                end;
                20: begin
                  if StarFlag5<>0 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ToggleOnOff(49, 20, SetuFlag38);
                  end;
                end;
                21: begin
                  ToggleOnOff(49, 21, SetuFlag31);
                end;
                22: begin
                  ToggleOnOff(49, 22, SetuFlag32);
                end;
              end;
              LastKey := 0;
            end;
          until (LastKey=27) or (LastKey=9) or (LastKey=271) or (LastKey=331) or (LastKey=333);
        end else begin
          if SetuFlag82=3 then begin
            if SetuFlag83>22 then begin
              SetuFlag83 := 22;
            end;
            FormatHelpListFiles(14);
            repeat
              ConfFlag3 := 1;
              ConfNumCount := 21823819;
              SetuTotal := 17760265;
              ConfTotal3Word := 32;
              SetHelpTopic('TOGGLESM.HLP', '');                         { Select help for this screen. }
              HelpBufPtr := @ShowContextHelp;
              ConfFlag2 := 0;
              SetuFlag4 := 0;
              SetuFlag5 := 0;
              SetuFlag6 := 0;
              LastKey := PickItem(1, 22, SetuFlag83, ConfFlag31, 54, 72, 1);
              if (SetuFlag28<>0) and (MousePress(MousFlag3, CallNumValue, SetuFlag2, KeysFlag6)<>0) then begin
                if SetuFlag2<=26 then begin
                  LastKey := 9;
                end else begin
                  if SetuFlag2<=48 then begin
                    LastKey := 271;
                  end else begin
                    LastKey := 13;
                  end;
                end;
              end;
              if (LastKey=32) or (LastKey=13) then begin
                case SetuFlag83 of
                  1: begin
                    ToggleOnOff(75, 1, SetuFlag46);
                    ShowSetupGenCapture;
                  end;
                  2: begin
                    ToggleOnOff(75, 2, SetuFlag47);
                    ShowSetupGenCapture;
                  end;
                  3: begin
                    ToggleOnOff(75, 3, SetuFlag48);
                    ShowSetupGenCapture;
                  end;
                  4: begin
                    ToggleOnOff(75, 4, SetuFlag61);
                  end;
                  6: begin
                    ToggleOnOff(75, 6, SetuFlag28);
                    ShowSetupGenCapture;
                  end;
                  7: begin
                    ToggleOnOff(75, 7, SetuFlag36);
                    ShowSetupGenCapture;
                  end;
                  9: begin
                    ToggleOnOff(75, 9, SetuFlag29);
                  end;
                  10: begin
                    ToggleOnOff(75, 10, SetuFlag41);
                  end;
                  11: begin
                    ToggleOnOff(75, 11, FidoFlag11);
                  end;
                  12: begin
                    if StarFlag17=3 then begin
                      ShowDialogsConfiguration;
                    end else begin
                      ToggleOnOff(75, 12, SetuFlag63);
                    end;
                  end;
                  13: begin
                    ToggleOnOff(75, 13, SetuFlag67);
                  end;
                  14: begin
                    ToggleOnOff(75, 14, MainFlag9);
                  end;
                  15: begin
                    ToggleOnOff(75, 15, FileFlag16);
                  end;
                  16: begin
                    ToggleOnOff(75, 16, SetuFlag26);
                  end;
                  17: begin
                    ToggleOnOff(75, 17, SetuFlag62);
                  end;
                  18: begin
                    ToggleOnOff(75, 18, SetuFlag53);
                  end;
                  19: begin
                    if StarFlag17=3 then begin
                      ShowDialogsConfiguration;
                    end else begin
                      ToggleOnOff(75, 19, SetuFlag75);
                    end;
                  end;
                  20: begin
                    ToggleOnOff(75, 20, SetuFlag76);
                  end;
                  22: begin
                    if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
                      SetInfoText;
                      ShowSetupGenCapture;
                      DrawSetupGen;
                    end;
                    FormatHelpListFiles(14);
                  end;
                end;
                LastKey := 0;
              end;
            until (LastKey=27) or (LastKey=9) or (LastKey=271) or (LastKey=331) or (LastKey=333);
          end;
        end;
      end;
      if (LastKey=9) or (LastKey=333) then begin
        inc(SetuFlag82);
      end else begin
        if (LastKey=271) or (LastKey=331) then begin
          dec(SetuFlag82);
        end;
      end;
      if SetuFlag82<1 then begin
        SetuFlag82 := 3;
      end else begin
        if SetuFlag82>3 then begin
          SetuFlag82 := 1;
        end;
      end;
    until LastKey=27;
    CloseWindow;
    if XferFlag8<>0 then begin
      ZmodFlag4 := 0;
      SetuFlag26 := 0;
    end;
    if (Val3<>0) and (XferFlag8=0) then begin
      CloseWindow;
    end else begin
      if (XferFlag8<>0) and (Val3=0) then begin
        ShowTermUtil4;
      end;
    end;
  end;
  { Run setup gen. }
  procedure RunSetupGen6;
    { Run setup gen. }
    procedure RunSetupGen5;
      { Download manager settings and help. }
      procedure SetupGenUpdate;
      begin
        UserFlag50 := SetuFlag10;
        WriteAt(23, 1, GetConfig(SetuFlag70));
        for CallNum := 1 to 3 do begin
          WriteAt(23, CallNum + 1, PadRight(ExtPBufBuffer[CallNum], 47));
        end;
        for CallNum := 1 to 16 do begin
          WriteAt(2, CallNum + 5, PadRight(SetuBuf3Buffer[CallNum], 12));
          WriteAt(23, CallNum + 5, PadRight(SetuBuf4Buffer[CallNum], 46));
        end;
      end;
    begin
      OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Download manager ');
      UserFlag50 := ConfFlag30;
      ProcessWindows(21, 1, 21, 21, DialFlag4);
      WriteAt(21, 0, chr(UserFlag3));
      WriteAt(21, 22, chr(UserFlag4));
      WriteColourAt(0, 5, ConfFlag30, chr(SmarFlag3)+RepeatChar(TranFlag, 78)+chr(SmarFlag4));
      WriteAt(21, 5, chr(SetuFlag));
      UserFlag50 := UserFlag9;
      WriteAt(2, 1, 'Default download');
      WriteAt(2, 2, 'Download path 1');
      WriteAt(2, 3, 'Download path 2');
      WriteAt(2, 4, 'Download path 3');
      SetupGenUpdate;
      repeat
        WriteColourAt(1, SetuFlag70 + 1, FileFlag14, chr(FileFlag15));
        SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');           { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        FormatHelpListFiles(16);
        ConfFlag2 := 0;
        SetuFlag4 := 0;
        LastKey := PickItem(1, 21, SetuFlag85, ConfFlag31, 1, 20, 1);
        UserFlag := 1;
        if LastKey=13 then begin
          case SetuFlag85 of
            1: begin
              WriteColourAt(1, SetuFlag70 + 1, UserFlag9, ' ');
              ShowConfigDownload(SetuFlag70);
              XferFlag21 := SetuFlag70;
              WriteColourAt(23, 1, SetuFlag10, PadRight(GetConfig(SetuFlag70), 45));
              for CallNum := 1 to 3 do begin
                WriteAt(23, CallNum + 1, PadRight(ExtPBufBuffer[CallNum], 47));
              end;
            end;
            2..4: begin
              repeat
                SetuNum4 := RunWinPick4(23, SetuFlag85, SetuFlag10, SetuFlag11, 45, ExtPBufBuffer[SetuFlag85 - 1],
  ConfBuf2View-ConfBuf3View);
                ExtPBufBuffer[SetuFlag85 - 1] := AddBackslash(TrimChars(ExtPBufBuffer[SetuFlag85 - 1], [32]));
              until TermUIFindFileDirectory(ExtPBufBuffer[SetuFlag85 - 1])<>0;
              if SetuFlag85=2 then begin
                if SetuFlag68=0 then begin
                  SetuFlag68View := ModeArea13;
                end;
                if SetuFlag69=0 then begin
                  SetuFlag69View := ModeArea13;
                end;
              end;
              for CallNum := 1 to 3 do begin
                WriteAt(23, CallNum + 1, PadRight(ExtPBufBuffer[CallNum], 47));
              end;
            end;
            6..21: begin
              SetuNum4 := GetTermEng3(2, SetuFlag85, 12, Slot51[SetuFlag85 - 5].v);
              if SetuNum4=13 then begin
                repeat
                  SetuNum4 := RunWinPick4(23, SetuFlag85, SetuFlag10, SetuFlag11, 45, Slot35[SetuFlag85 - 5].v,
  ConfBuf2View-ConfBuf3View);
                  Slot35[SetuFlag85 - 5].v := AddBackslash(TrimChars(SetuBuf4Buffer[SetuFlag85 - 5], [32]));
                  WriteAt(23, SetuFlag85, PadRight(SetuBuf4Buffer[SetuFlag85 - 5], 47));
                until TermUIFindFileDirectory(SetuBuf4Buffer[SetuFlag85 - 5])<>0;
              end;
              if (SetuFlag85=6) and (ConfirmChoice('Change all wildcard paths to same', 0, 0)<>0) then begin
                for CallNum := 2 to 16 do begin
                  Slot35[CallNum].v := SetuBuf5Text;
                end;
                SetupGenUpdate;
              end;
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      UserFlag := 0;
      LastKey := 0;
      CloseWindow;
    end;
    { Filelist manager settings and help. }
    procedure ShowSetupGenDirectory;
    var
      Val4: byte;
      Val5: byte absolute Val4;
    begin
      UserFlag := 0;
      OpenWindow(CentreCol - 37, 18, CentreCol + 37, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Filelist manager ');
      UserFlag50 := ConfFlag30;
      ProcessWindows(22, 1, 22, 3, DialFlag4);
      WriteAt(22, 0, chr(UserFlag3));
      WriteAt(22, 4, chr(UserFlag4));
      UserFlag50 := UserFlag9;
      WriteAt(2, 1, 'Filelists directory');
      WriteAt(2, 2, 'Pack command');
      WriteAt(2, 3, 'Unpack command');
      WriteColourAt(24, 1, SetuFlag10, FileArea6);
      WriteAt(24, 2, SetuArea11);
      WriteAt(24, 3, SetuArea12);
      Val5 := 1;
      repeat
        SetHelpTopic('FILEPATH.HLP', '^hFilelist manager^n');
        HelpBufPtr := @ShowContextHelp;
        HelpArea3 := 'Location of your filelists, !WARNING! must be seperate directory';
        HelpArea4 := 'Command to pack your filelist directory';
        HelpArea5 := 'Command to unpack your filelist directory';
        LastKey := PickItem(1, 3, Val5, ConfFlag31, 1, 21, 1);
        if LastKey=13 then begin
          case Val5 of
            1: begin
              repeat
                UserFlag := 1;
                SetuNum4 := RunWinPick4(24, 1, SetuFlag10, SetuFlag11, 45, FileArea6, ConfBuf2View-ConfBuf3View);
                FileArea6 := AddBackslash(TrimChars(FileArea6, [32]));
                WriteAt(24, 1, PadRight(FileArea6, 47));
                UserFlag := 0;
              until (TermUIFindFileDirectory(FileArea6)<>0) and (fexpand(FileArea6)<>fexpand(ProgFlagView)) and (
  FileArea6Value>3);
            end;
            2: begin
              SetuNum4 := GetTermEng3(24, 2, 29, SetuArea11);
            end;
            3: begin
              SetuNum4 := GetTermEng3(24, 3, 29, SetuArea12);
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      LastKey := 0;
      CloseWindow;
      UserFlag := 1;
    end;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 24, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Filenames and paths ');
    UserFlag50 := ConfFlag30;
    ProcessWindows(26, 1, 26, 22, DialFlag4);
    WriteAt(26, 0, chr(UserFlag3));
    WriteAt(26, 23, chr(UserFlag4));
    UserFlag50 := UserFlag9;
    WriteAt(2, 1, 'Download manager');
    WriteAt(2, 2, 'Upload directory');
    WriteAt(2, 3, 'Script directory');
    WriteAt(2, 4, 'Translation file');
    WriteAt(2, 5, 'Phonebook directory');
    WriteAt(2, 6, 'Capture directory');
    WriteAt(2, 7, 'Capture file');
    WriteAt(2, 8, 'Log file');
    WriteAt(2, 9, 'Editor filename');
    WriteAt(2, 10, 'Line command');
    WriteAt(2, 11, 'Viewer filename');
    WriteAt(2, 12, 'Protocol directory');
    WriteAt(2, 13, 'Shell directory');
    WriteAt(2, 14, 'Swap file');
    WriteAt(2, 15, 'Utility directory');
    WriteAt(2, 16, 'Manual directory');
    WriteAt(2, 17, 'Run after download');
    WriteAt(2, 18, 'Run after upload');
    WriteAt(2, 19, 'QWK reply files');
    WriteAt(2, 20, 'Semaphore directory');
    WriteAt(2, 21, 'Exit file');
    WriteAt(2, 22, 'Filelist manager');
    WriteAt(36, 4, '.XLT');
    WriteAt(36, 7, '.CAP');
    UserFlag50 := SetuFlag10;
    WriteAt(28, 2, FileFlag17View);
    WriteAt(28, 3, SetuArea);
    WriteAt(28, 4, SetuFlag73Text);
    WriteAt(28, 5, PhonArea2);
    WriteAt(28, 6, SetuArea2);
    WriteAt(28, 7, SetuArea10);
    WriteAt(28, 8, DialArea31);
    WriteAt(28, 9, InfoArea54);
    WriteAt(28, 10, InfoFlag32View);
    WriteAt(28, 11, InfoArea55);
    WriteAt(28, 12, ExtPArea);
    WriteAt(28, 13, SetuArea3);
    WriteAt(28, 14, SetuArea4);
    WriteAt(28, 15, UtilFlag13View);
    WriteAt(28, 16, HelpFlag4View);
    WriteAt(28, 17, SetuFlag71Text);
    WriteAt(28, 18, SetuFlag72Text);
    WriteAt(28, 19, SetuArea7);
    WriteAt(42, 19, SetuArea8Text);
    WriteAt(56, 19, SetuArea9Text);
    WriteAt(28, 20, SetuArea5);
    WriteAt(28, 21, SetuArea6);
    repeat
      SetHelpTopic('FILEPATH.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      FormatHelpListFiles(15);
      ConfFlag3 := 1;
      ConfNum := 339;
      LastKey := PickItem(1, 22, SetuFlag84, ConfFlag31, 1, 25, 1);
      UserFlag := 1;
      if ((LastKey=13) and (LastKey<>339)) or ((LastKey=339) and (SetuFlag84=4)) then begin
        case SetuFlag84 of
          1: begin
            RunSetupGen5;
          end;
          2: begin
            repeat
              SetuNum4 := RunWinPick4(28, 2, SetuFlag10, SetuFlag11, 45, FileFlag17View, ConfBuf2View-ConfBuf3View);
              FileFlag17View := AddBackslash(TrimChars(FileFlag17View, [32]));
              WriteAt(28, 2, PadRight(FileFlag17View, 47));
            until TermUIFindFileDirectory(FileFlag17View)<>0;
          end;
          3: begin
            repeat
              SetuNum4 := RunWinPick4(28, 3, SetuFlag10, SetuFlag11, 45, SetuArea, ConfBuf2View-ConfBuf3View);
              SetuArea := AddBackslash(TrimChars(SetuArea, [32]));
              WriteAt(28, 3, PadRight(SetuArea, 47));
            until TermUIFindFileDirectory(SetuArea)<>0;
          end;
          4: begin
            if LastKey=339 then begin
              SetuFlag73 := 0;
            end else begin
              TermUIWriteBlock(SetuFlag73);
            end;
            TranArea2 := SetuFlag73Text;
            UserFlag50 := SetuFlag10;
            WriteAt(28, 4, PadRight(SetuFlag73Text, 8));
          end;
          5: begin
            if ReportTermUtilPassword(2)<>0 then begin
              repeat
                SetuNum4 := RunWinPick4(28, 5, SetuFlag10, SetuFlag11, 45, PhonArea2, ConfBuf2View-ConfBuf3View);
                PhonArea2 := AddBackslash(TrimChars(PhonArea2, [32]));
                WriteAt(28, 5, PadRight(PhonArea2, 47));
              until TermUIFindFileDirectory(PhonArea2)<>0;
            end;
          end;
          6: begin
            repeat
              SetuNum4 := RunWinPick4(28, 6, SetuFlag10, SetuFlag11, 45, SetuArea2, ConfBuf2View-ConfBuf3View);
              SetuArea2 := AddBackslash(TrimChars(SetuArea2, [32]));
              WriteAt(28, 6, PadRight(SetuArea2, 47));
            until TermUIFindFileDirectory(SetuArea2)<>0;
          end;
          7: begin
            SetuNum4 := GetTermEng3(28, 7, 8, SetuArea10);
          end;
          8: begin
            SetuNum4 := GetTermEng3(28, 8, 45, DialArea31);
          end;
          9: begin
            SetuNum4 := GetTermEng3(28, 9, 46, InfoArea54);
            ImpoFlag8Text := WordAt(InfoArea54, 1);
            if GetStrUtil8([58, 92], ImpoFlag8Text)=0 then begin
              ImpoFlag8Text := fsearch(NamePart(ImpoFlag8Text), getenv('PATH'));
              if ImpoFlag8=0 then begin
                ShowErrorMessage('Not in PATH', 1);
              end;
            end;
          end;
          10: begin
            UserFlag := 0;
            SetuNum4 := GetTermEng3(28, 10, 20, InfoFlag32View);
            UserFlag := 1;
          end;
          11: begin
            SetuNum4 := GetTermEng3(28, 11, 46, InfoArea55);
          end;
          12: begin
            repeat
              SetuNum4 := RunWinPick4(28, 12, SetuFlag10, SetuFlag11, 45, ExtPArea, ConfBuf2View-ConfBuf3View);
              ExtPArea := AddBackslash(TrimChars(ExtPArea, [32]));
              WriteAt(28, 12, PadRight(ExtPArea, 47));
            until TermUIFindFileDirectory(ExtPArea)<>0;
          end;
          13: begin
            repeat
              SetuNum4 := RunWinPick4(28, 13, SetuFlag10, SetuFlag11, 45, SetuArea3, ConfBuf2View-ConfBuf3View);
              SetuArea3 := AddBackslash(TrimChars(SetuArea3, [32]));
              WriteAt(28, 13, PadRight(SetuArea3, 47));
            until TermUIFindFileDirectory(SetuArea3)<>0;
          end;
          14: begin
            SetuNum4 := RunWinPick4(28, 14, SetuFlag10, SetuFlag11, 45, SetuArea4, ConfBuf2View-ConfBuf3View);
          end;
          15: begin
            repeat
              SetuNum4 := RunWinPick4(28, 15, SetuFlag10, SetuFlag11, 45, UtilFlag13View, ConfBuf2View-ConfBuf3View);
              UtilFlag13View := AddBackslash(TrimChars(UtilFlag13View, [32]));
              WriteAt(28, 15, PadRight(UtilFlag13View, 47));
            until TermUIFindFileDirectory(UtilFlag13View)<>0;
          end;
          16: begin
            repeat
              SetuNum4 := RunWinPick4(28, 16, SetuFlag10, SetuFlag11, 45, HelpFlag4View, ConfBuf2View-ConfBuf3View);
              HelpFlag4View := AddBackslash(TrimChars(HelpFlag4View, [32]));
              WriteAt(28, 16, PadRight(HelpFlag4View, 47));
            until TermUIFindFileDirectory(HelpFlag4View)<>0;
          end;
          17: begin
            SetuNum4 := GetTermEng3(28, 17, 46, SetuFlag71View);
          end;
          18: begin
            SetuNum4 := GetTermEng3(28, 18, 46, SetuFlag72View);
          end;
          19: begin
            SetuNum4 := GetTermEng3(28, 19, 12, SetuArea7);
            if SetuNum4=13 then begin
              SetuNum4 := GetTermEng3(42, 19, 12, SetuArea8);
            end;
            if SetuNum4=13 then begin
              SetuNum4 := GetTermEng3(56, 19, 12, SetuArea9);
            end;
          end;
          20: begin
            repeat
              SetuNum4 := RunWinPick4(28, 20, SetuFlag10, SetuFlag11, 45, SetuArea5, ConfBuf2View-ConfBuf3View);
              SetuArea5 := AddBackslash(TrimChars(SetuArea5, [32]));
              WriteAt(28, 20, PadRight(SetuArea5, 47));
            until TermUIFindFileDirectory(SetuArea5)<>0;
          end;
          21: begin
            if SetuArea6Value=0 then begin
              SetuArea6 := 'TER-EXIT.NOW';
            end;
            SetuNum4 := GetTermEng3(28, 21, 12, SetuArea6);
          end;
          22: begin
            ShowSetupGenDirectory;
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    UserFlag := 0;
    CloseWindow;
  end;
begin
  SetWindows3;
  TransEdUpdate3(1);
  if StarFlag17=7 then begin
    CallNum := 15;
  end else begin
    CallNum := CentreCol;
  end;
  OpenWindow(CallNum - 13, 6, CallNum + 14, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Change configuration ');
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Screen and colors');
  WriteAt(2, 2, 'Communications setup');
  WriteAt(2, 3, 'General options');
  WriteAt(2, 4, 'Toggles');
  WriteAt(2, 5, 'Modem and dialing');
  WriteAt(2, 6, 'Filenames and paths');
  WriteAt(2, 7, 'Protocol options');
  WriteAt(2, 8, 'Emulation/keyboard setup');
  WriteAt(2, 9, 'Host settings');
  WriteAt(2, 10, 'Login strings/scripts');
  WriteAt(2, 11, 'Users/IEMSI/Security');
  WriteAt(2, 12, 'Point system');
  WriteAt(2, 13, 'Cost management');
  WriteAt(2, 14, 'Registration info');
  WriteAt(2, 15, 'Write setup to disk');
  ColourRect(2, 1, 2, 11, FileFlag14);
  PutCellAttr(5, 12, FileFlag14);
  PutCellAttr(8, 13, FileFlag14);
  PutCellAttr(2, 14, FileFlag14);
  PutCellAttr(2, 15, FileFlag14);
  Num6 := 0;
  repeat
    SetHelpTopic('MAINCONF.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    FormatHelpListFiles(0);
    ImpoFlag8Text := 'SCGTMFPEHLUNARW';
    for CallNum := 1 to 15 do begin
      ConfFlag15Buffer[CallNum] := ImpoFlag8Buffer[CallNum];
    end;
    ConfFlag3 := 1;
    ConfNum := 79;
    Num6 := PickItem(1, 15, SetuFlag77, ConfFlag31, 1, 0, 1);
    if Num6=79 then begin
      ShowTermUtil4;
      SetuFlag86 := 1;
      RunSetupGen4;
      CloseTermUtil;
    end else begin
      if Num6=13 then begin
        ShowTermUtil4;
        SetuFlag86 := 1;
        case SetuFlag77 of
          1: begin
            HostCfgUpdate(Val);
          end;
          2: begin
            RunPortCfg2;
          end;
          3: begin
            ShowSetupGen;
          end;
          4: begin
            RunSetupGen4;
          end;
          5: begin
            RunModemCfg;
          end;
          6: begin
            RunSetupGen6;
          end;
          7: begin
            RunProtoCfg3;
          end;
          8: begin
            RunUserCfg;
          end;
          9: begin
            ShowUserCfgFax;
          end;
          10: begin
            RunUserCfg2;
          end;
          11: begin
            RunUserCfg4;
          end;
          12: begin
            RunUserCfg5;
          end;
          13: begin
            HostCfgUpdate5;
          end;
          14: begin
            ModeListUpdate;
          end;
          15: begin
            TermUtilAssignFile3(1);
          end;
        end;
        CloseTermUtil;
      end;
    end;
  until (Num6=27) or (HostFlag7<>0);
  if (SetuFlag37<>0) and (SetuFlag86<>0) then begin
    TermUtilAssignFile3(0);
  end;
  CloseWindow;
  RunWindows3;
  PositionWindows;
end;
{ Save the screen for the dialogue. }
procedure ShowSetupGen2;
begin
  if ReportTermUtilPassword(1)<>0 then begin
    FormatHelpListFiles(0);
    SetuFlag88 := 0;
    WinPFlag10 := 1;
    while SetuFlag88=0 do begin
      OpenWindow(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
      SetuFlag88 := 1;
      RunSetupGen9;
      CloseWindow;
      if SetuFlag88=0 then begin
        SetTermEmul11(SetuFlag9);
        UserFlag50 := SetuFlag9;
        if KeysFlag24<>0 then begin
          ProcessWindows2(1, 1, ScreenCols, ScreenRows - 1, SetuFlag9, 32);
        end else begin
          ProcessWindows2(1, 1, ScreenCols, ScreenRows, SetuFlag9, 32);
        end;
      end else begin
        if SetuFlag87<>0 then begin
          if KeysFlag24<>0 then begin
            ProcessWindows2(1, 1, ScreenCols, ScreenRows - 1, SetuFlag9, 32);
          end else begin
            ProcessWindows2(1, 1, ScreenCols, ScreenRows, SetuFlag9, 32);
          end;
          SetuFlag87 := 0;
        end;
      end;
    end;
    StartClock(6);                                                      { Mark the start of the interval. }
  end;
end;
end.
