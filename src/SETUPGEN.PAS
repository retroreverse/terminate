{ Setup: general toggles, memory, editor. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit SetupGen;
interface
uses TTypes;
procedure ShowSetupGen2;
procedure RunSetupGen7;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, Config, TermHelp, Dialogs, TermUI, InfoText, ProtoCfg, ModemCfg, PortCfg,
  UserCfg, ModeList, TermUtil, HelpList, TermEng, TermEmul, FileUtil, WinPick, Windows, MouseDrv, MenuFmt, StrUtil,
  HexTools, Country, OpCrt;
var
  RowChoicesBuffer: array[0..1] of TStr6 absolute RowChoices;
  MenuChoicesBuffer: array[0..1] of TStr10 absolute MenuChoices;
  SwapChoicesBuffer: array[0..1] of TStr12 absolute SwapChoices;
  SetupChoicesBuffer: array[0..1] of TStr20 absolute SetupChoices;
  ProtocolCharsView: ZSet absolute ProtocolChars;
  ConfigCharsView: ZSet absolute ConfigChars;
  AllCharsView: ZSet absolute AllChars;
  ModemCharsView: ZSet absolute ModemChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  ConfFlag14Buffer: array[0..1] of byte absolute ConfFlag14;
  ConfNumCount: longint absolute ConfNum;
  ConfTotal3Word: word absolute ConfTotal3;
  TaskFlagView: shortint absolute TaskFlag;
  StrUFlagView: TStr1 absolute StrUFlag;
  UITotalPtr: pointer absolute UITotal;
  EngNum5Value: byte absolute EngNum5;
  SetuFlag26Buffer: array[0..1] of word absolute SetuFlag26;
  UIFlag32Buffer: array[0..1] of TStr20 absolute UIFlag32;
  PhonNum2Value: byte absolute PhonNum2;
  MainFlag7Word: word absolute MainFlag7;
  Slot50: array[0..1] of record v: TStr4; f: array[1..61] of byte end absolute SetuFlag38;
  SetuFlag38Buffer: array[0..1] of TStr65 absolute SetuFlag38;
  InfoBuf5View: TStr20 absolute InfoBuf5;
  Slot51: array[0..1] of record v: TStr60; f: array[1..5] of byte end absolute SetuBuf6;
  SetuBuf6Buffer: array[0..1] of TStr65 absolute SetuBuf6;
  SetuTotal2Value: byte absolute SetuTotal2;
  SetuNum2Value: byte absolute SetuNum2;
  UINum3Value: byte absolute UINum3;
  SetuNum3Value: byte absolute SetuNum3;
  SetuNum4Value: byte absolute SetuNum4;
  InfoNum7Value: byte absolute InfoNum7;
  DialFlag11View: TStr1 absolute DialFlag11;
  ZoneFlagView: TStr1 absolute ZoneFlag;
  UIFlag34View: TStr1 absolute UIFlag34;
  InfoFlag41View: TStr1 absolute InfoFlag41;
  UITotal2Value: byte absolute UITotal2;
  InfoTotal9Value: byte absolute InfoTotal9;
  InfoBuf7View: TStr30 absolute InfoBuf7;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  SetuFlag92View: TStr46 absolute SetuFlag92;
  Slot52: array[0..1] of record v: TStr12; f: array[1..47] of byte end absolute SetuBuf7;
  SetuBuf7Buffer: array[0..1] of TStr59 absolute SetuBuf7;
  SetuFlag93View: TStr46 absolute SetuFlag93;
  Slot36: array[0..1] of record v: TStr46; f: array[1..13] of byte end absolute SetuBuf8;
  SetuBuf8Buffer: array[0..1] of TStr59 absolute SetuBuf8;
  SetuBuf9Text: string absolute SetuBuf9;
  FileFlag19View: TStr46 absolute FileFlag19;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  HelpFlag4View: TStr46 absolute HelpFlag4;
  SetuFlag94Text: string absolute SetuFlag94;
  SetuFlag94View: TStr46 absolute SetuFlag94;
  SetuFlag95Text: string absolute SetuFlag95;
  SetuFlag95View: TStr46 absolute SetuFlag95;
  SetuArea6Value: byte absolute SetuArea6;
  InfoFlag45View: TStr20 absolute InfoFlag45;
  SetuArea8Text: string absolute SetuArea8;
  SetuArea9Text: string absolute SetuArea9;
  SetuFlag96Text: string absolute SetuFlag96;
  FidoStreamView: file absolute FidoStream;
  FileNum19Value: byte absolute FileNum19;
  PhonNum3Value: byte absolute PhonNum3;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Run setup gen. }
procedure RunSetupGen7;
var
  Buf190: array[1..2] of byte;
  Num6: word absolute Buf190;
  { Colors settings and help. }
  procedure ShowSetupGenMenu;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Colors ');
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Choose palette');
    WriteAt(2, 2, 'Information');
    WriteAt(2, 3, 'Information Bold');
    WriteAt(2, 4, 'Terminal');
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
    WriteAt(31, 2, 'ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»');
    WriteAt(31, 3, 'Terminating call');
    WriteAt(31, 4, 'Now i am writing on the terminal screen');
    WriteAt(31, 5, ' Alt-Z for Help        ³ COM1:  2400ú8N1 FDX ³');
    WriteAt(31, 6, 'DSRDTR CD rdsd ctsrtsri³ COM1:  2400ú8N1 FDX ³');
    WriteAt(31, 7, 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿');
    WriteAt(31, 8, 'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ');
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
    for FileNum19 := 2 to 21 do begin
      WriteAt(26, FileNum19Value, '-=>');
    end;
    repeat
      ColourRect(31, 2, 46, 2, InfoFlag14);
      ColourRect(31, 3, 46, 3, InfoFlag15);
      ColourRect(31, 4, 73, 4, SetuFlag30);
      ColourRect(31, 5, 76, 6, InfoFlag16);
      ColourRect(41, 6, 44, 6, InfoFlag17);
      ColourRect(31, 7, 52, 7, SetuFlag31);
      ColourRect(31, 8, 58, 8, InfoFlag18);
      ColourRect(31, 9, 44, 9, SetuFlag32);
      ColourRect(31, 10, 47, 10, SetuFlag33);
      ColourRect(31, 11, 43, 11, SetuFlag34);
      ColourRect(31, 12, 49, 12, SetuFlag33);
      PutCellAttr(31, 12, FileFlag16);
      ColourRect(31, 13, 43, 13, SetuFlag35);
      ColourRect(31, 14, 47, 14, SetuFlag36);
      ColourRect(31, 15, 44, 15, InfoFlag19);
      ColourRect(31, 16, 44, 16, InfoFlag20);
      ColourRect(31, 17, 44, 17, InfoFlag21);
      ColourRect(31, 18, 47, 19, InfoFlag22);
      ColourRect(44, 19, 47, 19, UIFlag33);
      ColourRect(31, 20, 48, 20, InfoFlag23);
      ColourRect(31, 21, 48, 21, InfoFlag24);
      SetHelpTopic('SCRCOLOR.HLP', '^hColors^n');                       { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      FormatHelpListFiles(2);
      LastKey := PickItem(1, 21, SetuFlag99, SetuFlag36, 1, 24, 1);
      if LastKey=13 then begin
        SetuFlag111 := 0;
        Num6 := 27;
        case SetuFlag99 of
          1: begin
            OpenWindow(CentreCol - 37, 2, CentreCol - 7, 17, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32,
  ' Choose color palette ');
            UserFlag51 := SetuFlag33;
            for PhonFlag40 := 1 to 6 do begin
              WriteAt(2, PhonFlag40, 'Color '+LongStr(PhonFlag40));
            end;
            WriteAt(2, 7, 'LCD/composite/black & white');
            WriteAt(2, 8, 'Monochrome');
            WriteAt(2, 9, 'Flashy');
            WriteAt(2, 10, 'Purple');
            for FileNum19 := 1 to 3 do begin
              WriteAt(2, FileNum19 + 10, 'Intense '+LongStr(FileNum19));
            end;
            WriteAt(2, 14, 'Blind palette');
            SetHelpTopic('SCRCOLOR.HLP', '^hPalette^n');
            HelpBufPtr := @ShowContextHelp;
            FormatHelpListFiles(3);
            LastKey := PickItem(1, 14, SetuFlag100, SetuFlag36, 1, 0, 1);
            if LastKey=13 then begin
              DispatchInfoText2(SetuFlag100);
            end;
            WindowsCallDos6(SetuFlag29);
            CloseWindow;
            if LastKey=27 then begin
              LastKey := 0;
            end else begin
              LastKey := 27;
            end;
            FormatHelpListFiles(2);
          end;
          2: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag14);
          end;
          3: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag15);
          end;
          4: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag30);
          end;
          5: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag16);
          end;
          6: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag17);
          end;
          7: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag31);
          end;
          8: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag18);
          end;
          9: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag32);
          end;
          10: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag33);
          end;
          11: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag34);
          end;
          12: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, FileFlag16);
          end;
          13: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag35);
          end;
          14: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag36);
            SetuFlag := SetuFlag36;
          end;
          15: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag19);
          end;
          16: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag20);
          end;
          17: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag21);
          end;
          18: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag22);
          end;
          19: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, UIFlag33);
          end;
          20: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag23);
          end;
          21: begin
            SetuNum5 := RunWindows6(CentreCol + 15, 4, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag24);
          end;
        end;
      end;
    until LastKey=27;
    CloseWindow;
    EngArea2 := '^'+LongStr(InfoFlag17);
    EngArea3 := '^'+LongStr(InfoFlag16);
    SetuFlag12 := SetuFlag33;
    SetuFlag13 := SetuFlag34;
    SetuFlag14 := FileFlag16;
    SetuFlag15 := SetuFlag31;
    SetuFlag16 := SetuFlag32;
    SetuFlag17 := SetuFlag36;
  end;
  { Run setup gen. }
  procedure RunSetupGen2;
    { Run setup gen. }
    procedure RunSetupGen8;
    var
      Buf191: array[1..118] of byte; Buf192: array[1..2] of record v: byte; f: array[1..5] of byte end absolute Buf191;
  Val: byte absolute Buf191; Val2: byte; Buf193: array[1..2] of record v: byte; f: array[1..5] of byte end absolute Val2;
  Val3: byte absolute Val2; Val4: byte; Buf194: array[1..2] of record v: byte; f: array[1..5] of byte end absolute Val4;
  Buf195: array[1..2] of TByteArray6 absolute Val4; Val5: byte absolute Val4; Val6: byte; Val7: byte absolute Val6;
      { Start the directory search. }
      function SetupGenFindFile: byte;
      begin
        SetupGenFindFile := 0;
        findfirst(UtilFlag6View+'SCANMODE.EXE', 32, SearchRec(ConfBuf9View));
        if DosStatus<>0 then begin
          ShowErrorMessage('Need '+UtilFlag6View+'SCANMODE.EXE', 1);
        end else begin
          assign(FidoStream, 'RUNSCAN.BAT');
          rewrite(FidoStream);
          writeln(FidoStream, 'SET MODEINFO='+ProgFlagView);
          writeln(FidoStream, UtilFlag6View+'SCANMODE');
          writeln(FidoStream, 'SET MODEINFO=');
          close(FidoStream);
          if ioresult<>0 then begin
            ShowTermUtilTransfer(3);
          end else begin
            SetupGenFindFile := RunExternalProgram('', getenv('COMSPEC')+'/E:1024 /C RUNSCAN.BAT', 1, 1, 1);
          end;
          erase(FidoStreamView);
          FidoNum3 := ioresult;
        end;
      end;
      { Save the screen for the dialogue. }
      procedure SetupGenReadBlockFile(Temp: TStr40; Val8: byte; Val9: byte);
      var
        Val10: byte;
        Val11: byte absolute Val10;
      begin
        OpenWindow(52, 2, 70, Val7 + 3, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, Temp);
        for FileNum19 := 1 to Val7 do begin
          WriteAt(2, FileNum19Value, 'Mode '+HexOctet(Buf194[FileNum19].v)+' '+NumberField(Buf193[FileNum19].v, 4)+'x'+
LongStr(Buf192[FileNum19].v));
        end;
        Val11 := 1;
        LastKey := PickItem(1, Val7, Val11, SetuFlag36, 1, 0, 0);
        if LastKey=13 then begin
          UIFlag32Buffer[Val8] := 'VGA '+NumberField(Buf193[Val11].v, 4)+'x'+LongStr(Buf192[Val11].v);
          SetuFlag26Buffer[Val9] := Buf194[Val11].v;
          SetuFlag26Buffer[Val9 + 1] := 0;
          SetuFlag26Buffer[Val9 + 2] := 0;
          SetuFlag26Buffer[Val9 + 3] := 0;
        end;
        CloseWindow;
      end;
    begin
      if (TaskFlagView>0) and (ConfirmChoice('DANGER, running under multitasker, try anyway ?', 0, 0)=0) then begin
        exit;
      end;
      findfirst('MODEINFO.DAT', 32, SearchRec(ConfBuf9View));           { Start the directory search. }
      if (DosStatus<>0) or (HostTotal<=1) then begin
        SetupGenFindFile;
      end else begin
        if ConfirmChoice('MODEINFO.DAT allready found, run SCANMODE again ?', 0, 0)<>0 then begin
          SetupGenFindFile;
        end;
      end;
      findfirst('MODEINFO.DAT', 32, SearchRec(ConfBuf9View));
      if (DosStatus<>0) or (HostTotal<=1) then begin
        ShowErrorMessage('No MODEINFO.DAT file', 1);
      end else begin
        assign(ImpoArea5, 'MODEINFO.DAT');
        reset(ImpoArea5, 1);
        seek(ImpoArea5, 1);
        Val7 := 1;
        fillchar(Val5, 120, 0);
        Val5 := 3;
        Val3 := 80;
        Val := 25;
        while ((byte(eof(ImpoArea5)))=0) and (Val7<20) do begin
          inc(Val7);
          blockread(ImpoArea5, Buf195[Val7], 6);
        end;
        close(ImpoArea5);
        SetupGenReadBlockFile(' Start ', 1, 1);
        SetupGenReadBlockFile(' Other ', 2, 5);
        SetupGenReadBlockFile(' Exit ', 3, 9);
        for SetuNum5 := 0 to 2 do begin
          WriteColourAt(23, SetuNum5 + 12, SetuFlag34, PadRight(UIFlag32Buffer[SetuNum5 + 1], 20));
          for FileNum19 := 1 to 4 do begin
            if (SetuFlag26Buffer[(SetuNum5 * 4) + FileNum19])<>0 then begin
              WriteAt((FileNum19 * 5) + 52, SetuNum5 + 12, HexWord(SetuFlag26Buffer[(SetuNum5 * 4) + FileNum19]));
            end;
          end;
        end;
      end;
    end;
    { Window for Screen and colors. }
    function ShowSetupGenScreen(TCharArray1: byte): TStr4;
    begin
      case TCharArray1 of
        0: begin
          ShowSetupGenScreen := 'Off ';
        end;
        1: begin
          ShowSetupGenScreen := 'Fast';
        end;
        else begin
          ShowSetupGenScreen := 'Slow';
        end;
      end;
    end;
  begin
    OpenWindow(CentreCol - 38, 3, CentreCol + 39, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Screen and colors ');
    UserFlag51 := SetuFlag31;
    ProcessWindows(21, 1, 21, 18, 179);
    WriteAt(21, 0, chr(UserFlag3));
    WriteAt(21, 19, chr(UserFlag4));
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Colors');
    WriteAt(2, 2, 'Auto palette');
    WriteAt(23, 2, 'Color      Mono');
    WriteAt(2, 3, 'Windows sound');
    WriteAt(2, 4, 'Exploding windows');
    WriteAt(2, 5, 'Direct writes');
    WriteAt(2, 6, 'Snow checking');
    WriteAt(2, 7, 'Screen blanker');
    WriteAt(2, 8, 'Show snakes');
    WriteAt(2, 9, 'VGA Fadeout');
    WriteAt(2, 10, 'Center screen');
    WriteAt(2, 11, 'Screen size');
    WriteAt(58, 11, 'Ax   Bx   Cx   Dx');
    WriteAt(2, 12, 'ÃÄStart mode');
    WriteAt(2, 13, 'ÃÄOther mode');
    WriteAt(2, 14, 'ÀÄExit  mode');
    WriteAt(2, 15, 'Big phonebook');
    WriteAt(2, 16, 'Force CP-850');
    WriteAt(2, 17, 'Find textmodes');
    WriteAt(2, 18, 'Use intensity');
    for FileNum19 := 0 to 2 do begin
      WriteAt(23, FileNum19 + 12, '                       Registers:');
    end;
    UserFlag51 := SetuFlag34;
    WriteAt(30, 2, LongStr(SetuFlag19));
    WriteAt(40, 2, LongStr(SetuFlag18));
    WriteAt(23, 3, OnOff(SetuFlag20));
    WriteAt(23, 4, ShowSetupGenScreen(SetuFlag21));
    WriteAt(23, 5, MenuChoicesBuffer[SetuFlag22]);
    WriteAt(23, 6, OnOff(SetuFlag23));
    WriteAt(23, 7, LongStr(EngNum5));
    WriteAt(23, 8, OnOff(SetuFlag24));
    WriteAt(23, 9, OnOff(SetuFlag25));
    WriteAt(23, 10, OnOff(SetuFlag26));
    WriteAt(23, 11, RowChoicesBuffer[SetuFlag27]);
    WriteAt(23, 18, OnOff(SetuFlag29));
    for SetuNum5 := 0 to 2 do begin
      WriteAt(23, SetuNum5 + 12, UIFlag32Buffer[SetuNum5 + 1]);
      for FileNum19 := 1 to 4 do begin
        if (SetuFlag26Buffer[(SetuNum5 * 4) + FileNum19])<>0 then begin
          WriteAt((FileNum19 * 5) + 52, SetuNum5 + 12, HexWord(SetuFlag26Buffer[(SetuNum5 * 4) + FileNum19]));
        end;
      end;
    end;
    WriteAt(23, 15, OnOff(PhonFlag22));
    WriteAt(23, 16, OnOff(SetuFlag28));
    repeat
      SetHelpTopic('SCRCOLOR.HLP', '');                                 { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      FormatHelpListFiles(1);
      LastKey := PickItem(1, 18, SetuFlag98, SetuFlag36, 1, 20, 1);
      if LastKey=13 then begin
        case SetuFlag98 of
          1: begin
            ShowSetupGenMenu;
          end;
          2: begin
            FidoFlag23 := WinPFlag9;
            WinPFlag9 := 0;
            SetuNum5 := DrawWinPick3(30, 2, SetuFlag34, SetuFlag35, 2, 11, SetuFlag19);
            if SetuNum5=13 then begin
              SetuNum5 := DrawWinPick3(40, 2, SetuFlag34, SetuFlag35, 2, 11, SetuFlag18);
            end;
            WinPFlag9 := FidoFlag23;
          end;
          3: begin
            if SetuFlag3<>0 then begin
              ShowDialogsConfiguration;
            end else begin
              ToggleOnOff(23, 3, SetuFlag20);
              EngFlag6 := SetuFlag20;
            end;
          end;
          4: begin
            if SetuFlag3<>0 then begin
              ShowDialogsConfiguration;
            end else begin
              inc(SetuFlag21);
              if SetuFlag21>2 then begin
                SetuFlag21 := 0;
              end;
              WriteColourAt(23, 4, SetuFlag34, ShowSetupGenScreen(SetuFlag21));
              DialFlag5 := byte(SetuFlag21<>0);
              if SetuFlag21=2 then begin
                SetuNum := 4;
              end else begin
                SetuNum := 1;
              end;
            end;
          end;
          5: begin
            inc(SetuFlag22);
            if SetuFlag22>2 then begin
              SetuFlag22 := 0;
            end;
            WriteAt(23, 5, MenuChoicesBuffer[SetuFlag22]);
            DirectVideo := 0;
            SetuFlag112 := 0;
            if SetuFlag22=0 then begin
              DirectVideo := 1;
              SetuFlag112 := 1;
            end else begin
              if SetuFlag22=1 then begin
                DirectVideo := 1;
              end;
            end;
          end;
          6: begin
            FidoFlag23 := 1;
            if (SetuFlag23=0) and (TaskFlag=2) then begin
              FidoFlag23 := ConfirmChoice('Not advised under OS/2, use anyway', 0, 0);
            end;
            if FidoFlag23<>0 then begin
              ToggleOnOff(23, 6, SetuFlag23);
            end;
            CheckSnow := SetuFlag23;
          end;
          7: begin
            SetuNum5 := DrawWinPick4(23, 7, SetuFlag34, SetuFlag35, 5, 65535, EngNum5Value);
          end;
          8: begin
            ToggleOnOff(23, 8, SetuFlag24);
          end;
          9: begin
            ToggleOnOff(23, 9, SetuFlag25);
          end;
          10: begin
            ToggleOnOff(23, 10, SetuFlag26);
            SetDialogs2;
          end;
          11: begin
            inc(SetuFlag27);
            if SetuFlag27>4 then begin
              SetuFlag27 := 0;
            end;
            WriteAt(23, 11, RowChoicesBuffer[SetuFlag27]);
          end;
          12..14: begin
            GetTermEng3(23, SetuFlag98, 20, UIFlag32Buffer[SetuFlag98 - 11]);
            if LastKey=13 then begin
              UserFlag := 1;
              WinPFlag9 := 0;
              LastKey := 13;
              for FileNum19 := 1 to 4 do begin
                if LastKey=13 then begin
                  PhonNum3 := ((word(SetuFlag98) - 12) * 4) + FileNum19;
                  ImpoFlag7Text := HexWord(SetuFlag26Buffer[PhonNum3]);
                  LastKey := RunWinPick4((FileNum19 * 5) + 52, SetuFlag98, SetuFlag34, SetuFlag35, 4, ImpoFlag7Text,
  ProtocolCharsView);
                  SetuFlag26Buffer[PhonNum3] := HexToLong(ImpoFlag7Text);
                  if SetuFlag26Buffer[PhonNum3]=0 then begin
                    WriteAt((FileNum19 * 5) + 52, SetuFlag98, '    ');
                  end else begin
                    WriteAt((FileNum19 * 5) + 52, SetuFlag98, HexWord(SetuFlag26Buffer[PhonNum3]));
                  end;
                  UserFlag := 0;
                end;
              end;
            end;
            LastKey := 0;
          end;
          15: begin
            ToggleOnOff(23, 15, PhonFlag22);
          end;
          16: begin
            ToggleOnOff(23, 16, SetuFlag28);
            if SetuFlag28<>0 then begin
              DispatchWindows2(850);
            end else begin
              DispatchWindows2(865);
            end;
          end;
          17: begin
            RunSetupGen8;
          end;
          18: begin
            ToggleOnOff(23, 18, SetuFlag29);
            WindowsCallDos6(SetuFlag29);
          end;
        end;
        LastKey := 0;
      end;
    until (LastKey=27) or (SetuFlag111=0);
    LastKey := 0;
    CloseWindow;
  end;
  { Run setup gen. }
  procedure RunSetupGen3;
    { Filefinder/Scan drives settings and help. }
    procedure SetupGenFreeBufferTime(var TCharArray1);
    begin
      OpenWindow(CentreCol + 5, 1, CentreCol + 16, 26, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Drives ');
      UserFlag51 := SetuFlag33;
      for FileNum19 := 3 to 26 do begin
        WriteAt(3, FileNum19 - 2, chr(FileNum19 + 64)+':');
      end;
      PhonFlag40 := 1;
      repeat
        UserFlag51 := SetuFlag33;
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
        LastKey := PickItem(1, 24, PhonFlag40, SetuFlag36, 2, 5, 0);
        CallTotal3 := PhonFlag40;
        CallTotal4 := longint(1) shl (CallTotal3 + 2);
        if (LastKey=13) or (LastKey=32) then begin
          longint(TCharArray1) := longint(TCharArray1) xor CallTotal4;
        end;
      until LastKey=27;
      CloseWindow;
      FormatHelpListFiles(8);
    end;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' General options 1 ');
    UserFlag51 := SetuFlag31;
    for FileNum19 := 1 to 21 do begin
      WriteAt(23, FileNum19Value, '³');
    end;
    WriteAt(23, 0, chr(UserFlag3));
    WriteAt(23, 22, chr(UserFlag4));
    UserFlag51 := SetuFlag33;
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
    UserFlag51 := SetuFlag34;
    WriteAt(25, 1, SwapChoicesBuffer[SetuFlag37]);
    WriteAt(25, 2, OnOff(SwapMode));
    WriteAt(25, 3, LongStr(PhonNum2));
    WriteAt(25, 4, LongStr(MainFlag7Word div 500));
    if SetuFlag39<>0 then begin
      WriteAt(25, 5, '24-hour');
    end else begin
      WriteAt(25, 5, '12-hour');
    end;
    WriteAt(25, 6, LongStr(InfoNum7));
    WriteAt(30, 6, PadRight(GetCountry5(InfoNum7), 30));
    WriteAt(25, 7, LongStr(SetuFlag40));
    WriteAt(30, 7, InfoBuf5View);
    WriteAt(25, 8, LongStr(SetuTotal2));
    WriteAt(25, 9, chr(FileFlag17));
    WriteAt(25, 10, chr(SetuFlag41));
    WriteAt(25, 11, LongStr(SetuFlag42));
    WriteAt(25, 12, LongStr(InfoFlag40));
    WriteAt(25, 13, LongStr(SetuNum2));
    WriteAt(25, 14, LongStr(UINum3));
    WriteAt(25, 15, ZeroPad(SetuNum3 div 60, 2)+':'+ZeroPad(SetuNum3 mod 60, 2)+' - '+ZeroPad(SetuNum4 div 60, 2)+
':'+ZeroPad(SetuNum4 mod 60, 2));
    WriteAt(25, 16, LongStr(DialFlag10));
    WriteAt(34, 17, InfoFlag41View);
    WriteAt(45, 17, UIFlag34View);
    WriteAt(53, 17, DialFlag11View);
    WriteAt(61, 17, ZoneFlagView);
    WriteAt(70, 17, chr(CallFlag2));
    WriteAt(25, 20, YesNo(MainFlag8));
    WriteAt(25, 21, chr(InfoFlag42));
    FormatHelpListFiles(8);
    repeat
      SetHelpTopic('GENERALM.HLP', '^hGeneral options 1^n');            { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 21, SetuFlag102, SetuFlag36, 1, 22, 1);
      if LastKey=13 then begin
        case SetuFlag102 of
          1: begin
            OpenWindow(CentreCol - 13, 7, CentreCol + 11, 14, SetuFlag31, SetuFlag33, 1, 2, SetuFlag32,
  ' Select swap method ');
            UserFlag51 := SetuFlag33;
            for FileNum19 := 0 to 5 do begin
              WriteAt(2, FileNum19 + 1, SwapChoicesBuffer[FileNum19]);
            end;
            FormatHelpListFiles(9);
            repeat
              PhonFlag40 := SetuFlag37 + 1;
              SetHelpTopic('GENERALM.HLP', '^hSwap method^n');
              HelpBufPtr := @ShowContextHelp;
              LastKey := PickItem(1, 6, PhonFlag40, SetuFlag36, 1, 0, 1);
              if (LastKey=13) or (LastKey=32) then begin
                SetuFlag37 := PhonFlag40 - 1;
              end;
            until (LastKey=27) or (LastKey=13) or (LastKey=32);
            CloseWindow;
            WriteColourAt(25, 1, SetuFlag34, PadRight(SwapChoicesBuffer[SetuFlag37], 12));
            FormatHelpListFiles(8);
            LastKey := 0;
          end;
          2: begin
            ToggleOnOff(25, 2, SwapMode);
          end;
          3: begin
            SetuNum5 := DrawWinPick4(25, 3, SetuFlag34, SetuFlag35, 4, 1095, PhonNum2Value);
          end;
          4: begin
            PhonNum3 := MainFlag7Word div 500;
            SetuNum5 := DrawWinPick4(25, 4, SetuFlag34, SetuFlag35, 3, 128, PhonNum3Value);
            if PhonNum3<10 then begin
              PhonNum3 := 10;
            end else begin
              if PhonNum3>128 then begin
                PhonNum3 := 128;
              end;
            end;
            if (500 * PhonNum3)<>MainFlag7Word then begin
              if ((500 * PhonNum3)>MainFlag7Word) and (((500 * PhonNum3) - MainFlag7Word)>(maxavail + 10000)) then begin
                ShowErrorMessage('Not enough memory', 1);
              end else begin
                freemem(UITotalPtr, MainFlag7Word);                     { Return the work area to the heap. }
                freemem(DialAddr, MainFlag7Word);
                MainFlag7Word := 500 * PhonNum3;
                ConfigAllocBufferMemory;
              end;
            end;
            FormatHelpListFiles(8);
            WriteColourAt(25, 4, SetuFlag34, LongStr(MainFlag7Word div 500)+' ');
          end;
          5: begin
            ToggleOnOff(25, 5, SetuFlag39);
            if SetuFlag39<>0 then begin
              WriteAt(25, 5, '24-hour');
            end else begin
              WriteAt(25, 5, '12-hour');
            end;
            MenuFlag := SetuFlag39;
          end;
          6: begin
            RunDialogs2;
            PhonNum3 := InfoNum7;
            SetuNum5 := DrawWinPick4(25, 6, SetuFlag34, SetuFlag35, 3, 999, InfoNum7Value);
            WriteAt(30, 6, PadRight(GetCountry5(InfoNum7), 30));
            if (PhonNum3<>InfoNum7) and (ConfirmChoice('Install international prefix and phoneconvert', 0, 1)<>0) then
  begin
              InfoArea184 := LongStr(InfoNum7)+'-';
              InfoBuf7View := 'ATDT '+GetCountry6(InfoNum7);
            end;
            FormatHelpListFiles(8);
          end;
          7: begin
            PhonNum3 := SetuFlag40;
            SetuNum5 := DrawWinPick3(25, 7, SetuFlag34, SetuFlag35, 3, 255, SetuFlag40);
            if SetuFlag40<5 then begin
              SetuFlag40 := 5;
            end;
            WriteColourAt(25, 7, SetuFlag34, LongStr(SetuFlag40));
            if SetuNum5<>27 then begin
              SetuNum5 := GetTermEng3(30, 7, 20, InfoBuf5View);
            end;
          end;
          8: begin
            SetuNum5 := DrawWinPick6(25, 8, SetuFlag34, SetuFlag35, 10, 1000000000, SetuTotal2Value);
          end;
          9: begin
            SetuNum5 := ShowWindows(40, 2, SetuFlag36, SetuFlag31, SetuFlag33, SetuFlag32, FileFlag17, 0);
            WriteColourAt(25, 9, SetuFlag34, chr(FileFlag17));
          end;
          10: begin
            SetuNum5 := ShowWindows(40, 2, SetuFlag36, SetuFlag31, SetuFlag33, SetuFlag32, SetuFlag41, 0);
            WriteColourAt(25, 10, SetuFlag34, chr(SetuFlag41));
            WinPFlag := SetuFlag41;
          end;
          11: begin
            SetuNum5 := DrawWinPick3(25, 11, SetuFlag34, SetuFlag35, 3, 255, SetuFlag42);
          end;
          12: begin
            SetuNum5 := DrawWinPick3(25, 12, SetuFlag34, SetuFlag35, 3, 100, InfoFlag40);
          end;
          13: begin
            SetuNum5 := DrawWinPick4(25, 13, SetuFlag34, SetuFlag35, 4, 1024, SetuNum2Value);
          end;
          14: begin
            SetuNum5 := DrawWinPick4(25, 14, SetuFlag34, SetuFlag35, 5, 65535, UINum3Value);
          end;
          15: begin
            if SetuFlag3<>0 then begin
              ShowDialogsConfiguration;
            end else begin
              ImpoFlag7Text := ZeroPad(SetuNum3 div 60, 2)+':'+ZeroPad(SetuNum3 mod 60, 2);
              SetuNum5 := RunWinPick4(25, 15, SetuFlag34, SetuFlag35, 5, ImpoFlag7Text, ConfigCharsView+[58]);
              TermEngCopyText(ImpoFlag7Text, SetuNum3Value);
              WriteColourAt(25, 15, SetuFlag34, ZeroPad(SetuNum3 div 60, 2)+':'+ZeroPad(SetuNum3 mod 60, 2));
              ImpoFlag7Text := ZeroPad(SetuNum4 div 60, 2)+':'+ZeroPad(SetuNum4 mod 60, 2);
              SetuNum5 := RunWinPick4(33, 15, SetuFlag34, SetuFlag35, 5, ImpoFlag7Text, ConfigCharsView+[58]);
              TermEngCopyText(ImpoFlag7Text, SetuNum4Value);
              WriteColourAt(33, 15, SetuFlag34, ZeroPad(SetuNum4 div 60, 2)+':'+ZeroPad(SetuNum4 mod 60, 2));
            end;
          end;
          16: begin
            SetuNum5 := DrawWinPick3(25, 16, SetuFlag34, SetuFlag35, 2, 24, DialFlag10);
          end;
          17: begin
            SetuNum5 := GetWinPick9(34, 17, SetuFlag34, SetuFlag35, SetuFlag46);
            StrUArea := InfoFlag41View;
            if SetuNum5=13 then begin
              SetuNum5 := GetWinPick9(45, 17, SetuFlag34, SetuFlag35, SetuFlag45);
            end;
            StrUFlagView := UIFlag34View;
            if SetuNum5=13 then begin
              SetuNum5 := GetWinPick9(53, 17, SetuFlag34, SetuFlag35, SetuFlag43);
            end;
            MenuArea := DialFlag11View;
            if SetuNum5=13 then begin
              SetuNum5 := GetWinPick9(61, 17, SetuFlag34, SetuFlag35, SetuFlag44);
            end;
            MenuArea2 := ZoneFlagView;
            if SetuNum5=13 then begin
              SetuNum5 := ShowWindows(40, 2, SetuFlag36, SetuFlag31, SetuFlag33, SetuFlag32, CallFlag2, 0);
            end;
            WriteColourAt(70, 17, SetuFlag34, chr(CallFlag2));
            FormatHelpListFiles(8);
          end;
          18: begin
            SetupGenFreeBufferTime(UITotal2Value);
          end;
          19: begin
            SetupGenFreeBufferTime(InfoTotal9Value);
          end;
          20: begin
            ToggleYesNo(25, 20, MainFlag8);
          end;
          21: begin
            SetuNum5 := ShowWindows(40, 2, SetuFlag36, SetuFlag31, SetuFlag33, SetuFlag32, InfoFlag42, 0);
            WriteColourAt(25, 21, SetuFlag34, chr(InfoFlag42));
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    CloseWindow;
  end;
  { Run setup gen. }
  procedure RunSetupGen9;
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
    function ShowSetupGenStatus2(TCharArray1: byte): TStr20;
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
          ShowSetupGenStatus2 := PadRight(UserArea14, 5)+StrUtilDeleteText4((UserTotal4 * 375) div 1000);
        end;
        6: begin
          ShowSetupGenStatus2 := ' x=  80  y=  24';
        end;
      end;
    end;
  begin
    OpenWindow(CentreCol - 37, 10, CentreCol + 37, 15, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' General options 2 ');
    UserFlag51 := SetuFlag31;
    for FileNum19 := 1 to 4 do begin
      WriteAt(23, FileNum19Value, '³');
    end;
    WriteAt(23, 0, chr(UserFlag3));
    WriteAt(23, 5, chr(UserFlag4));
    UserFlag51 := SetuFlag33;
    WriteAt(2, 1, 'Status start offline');
    WriteAt(2, 2, 'Status start online');
    WriteAt(2, 3, 'Status end offline');
    WriteAt(2, 4, 'Status end online');
    UserFlag51 := SetuFlag34;
    WriteAt(25, 1, GetSetupGenHelp(SetuFlag47));
    WriteAt(25, 2, GetSetupGenHelp(SetuFlag48));
    WriteAt(25, 3, ShowSetupGenStatus2(SetuFlag49));
    WriteAt(25, 4, ShowSetupGenStatus2(SetuFlag50));
    FormatHelpListFiles(10);
    repeat
      SetHelpTopic('GENERALM.HLP', '^hGeneral options 2');              { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 4, SetuFlag103, SetuFlag36, 1, 22, 1);
      if LastKey=13 then begin
        case SetuFlag103 of
          1: begin
            inc(SetuFlag47);
            if SetuFlag47>4 then begin
              SetuFlag47 := 1;
            end;
            WriteAt(25, 1, PadRight(GetSetupGenHelp(SetuFlag47), 25));
          end;
          2: begin
            inc(SetuFlag48);
            if SetuFlag48>4 then begin
              SetuFlag48 := 1;
            end;
            WriteAt(25, 2, PadRight(GetSetupGenHelp(SetuFlag48), 25));
          end;
          3: begin
            inc(SetuFlag49);
            if SetuFlag49>6 then begin
              SetuFlag49 := 1;
            end;
            WriteAt(25, 3, PadRight(ShowSetupGenStatus2(SetuFlag49), 25));
          end;
          4: begin
            inc(SetuFlag50);
            if SetuFlag50>6 then begin
              SetuFlag50 := 1;
            end;
            WriteAt(25, 4, PadRight(ShowSetupGenStatus2(SetuFlag50), 25));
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
    OpenWindow(CentreCol - 38, 2, CentreCol + 38, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' External support ');
    UserFlag51 := SetuFlag33;
    WriteAt(3, 15, '!P=COM1-8  !C=COM0-7  !0=DownloadPath  !E=No COMMAND.COM');
    WriteAt(3, 16, '!M=Swap mem.  !W=Wait after  !B=Baud  !I=Irq  !A=Address');
    WriteAt(3, 17, '!F=Name in filemana.  !CD=Change to path first');
    WriteAt(3, 18, '@HELP for online help');
    for FileNum19 := 1 to 12 do begin
      UserFlag51 := SetuFlag33;
      WriteAt(3, FileNum19 + 1, 'F'+LongStr(FileNum19));
      if FileNum19<10 then begin
        PutCellAttr(4, FileNum19 + 1, FileFlag16);
      end;
      UserFlag51 := SetuFlag34;
      WriteAt(9, FileNum19 + 1, SetuFlag38Buffer[FileNum19]);
      WriteAt(15, FileNum19 + 1, SetuBuf6Buffer[FileNum19]);
    end;
    PutCellAttr(5, 11, FileFlag16);
    FormatHelpListFiles(11);
    repeat
      SetuFlag11 := 48;
      for FileNum19 := 1 to 9 do begin
        ConfFlag14Buffer[FileNum19] := FileNum19 + 48;
      end;
      SetHelpTopic('GENERALM.HLP', '^hExternal support^n');             { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(2, 12, SetuFlag104, SetuFlag36, 2, 6, 1);
      if LastKey=13 then begin
        SetuNum5 := 13;
        if SetuFlag104<=10 then begin
          SetuNum5 := GetTermEng3(9, SetuFlag104 + 1, 4, Slot50[SetuFlag104].v);
        end;
        if SetuNum5=13 then begin
          SetuNum5 := GetTermEng3(15, SetuFlag104 + 1, 60, Slot51[SetuFlag104].v);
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
    OpenWindow(CentreCol, 10, CentreCol + 22, 14, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' General options ');
    UserFlag51 := SetuFlag33;
    for FileNum19 := 1 to 3 do begin
      WriteAt(2, FileNum19Value, SetupChoicesBuffer[FileNum19]);
    end;
    repeat
      FormatHelpListFiles(7);
      SetHelpTopic('GENERALM.HLP', '');
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(1, 3, SetuFlag101, SetuFlag36, 1, 0, 1);
      if LastKey=13 then begin
        case SetuFlag101 of
          1: begin
            RunSetupGen3;
          end;
          2: begin
            RunSetupGen9;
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
    Val12: byte;
    Val13: byte absolute Val12;
    { Write the text in the active window. }
    procedure DrawSetupGen;
    begin
      UserFlag51 := SetuFlag34;
      WriteAt(23, 1, OnOff(SetuFlag81));
      WriteAt(23, 2, OnOff(SetuFlag90));
      WriteAt(23, 4, OnOff(EngFlag23));
      WriteAt(23, 5, OnOff(SetuFlag52));
      WriteAt(23, 6, OnOff(SetuFlag74));
      WriteAt(23, 7, OnOff(SetuFlag79));
      WriteAt(23, 9, OnOff(SetuFlag64));
      WriteAt(23, 10, OnOff(StarFlag19));
      WriteAt(23, 11, OnOff(SetuFlag84));
      WriteAt(23, 12, OnOff(SetuFlag55));
      WriteAt(23, 13, OnOff(SetuFlag60));
      WriteAt(23, 14, OnOff(SetuFlag88));
      WriteAt(23, 15, OnOff(SetuFlag67));
      WriteAt(23, 16, OnOff(DialFlag13));
      WriteAt(23, 17, OnOff(SetuFlag82));
      WriteAt(23, 18, OnOff(SetuFlag59));
      WriteAt(23, 19, OnOff(DialFlag15));
      WriteAt(23, 20, OnOff(SetuFlag69));
      WriteAt(49, 1, OnOff(SetuFlag62));
      WriteAt(49, 2, OnOff(StarFlag18));
      WriteAt(49, 3, OnOff(SetuFlag65));
      WriteAt(49, 4, OnOff(SetuFlag70));
      WriteAt(49, 5, OnOff(SetuFlag89));
      WriteAt(49, 6, OnOff(SetuFlag85));
      WriteAt(49, 7, OnOff(MainFlag9));
      WriteAt(49, 8, OnOff(SetuFlag68));
      WriteAt(49, 9, OnOff(SetuFlag58));
      WriteAt(49, 11, OnOff(SetuFlag75));
      WriteAt(49, 12, OnOff(SetuFlag76));
      WriteAt(49, 13, OnOff(SetuFlag77));
      WriteAt(49, 14, OnOff(SetuFlag80));
      WriteAt(49, 15, OnOff(SetuFlag83));
      WriteAt(49, 17, OnOff(DialFlag12));
      WriteAt(49, 18, OnOff(DialFlag14));
      WriteAt(49, 19, OnOff(SetuFlag63));
      WriteAt(49, 21, OnOff(SetuFlag56));
      WriteAt(49, 22, OnOff(SetuFlag57));
      WriteAt(75, 1, OnOff(SetuFlag71));
      WriteAt(75, 2, OnOff(SetuFlag72));
      WriteAt(75, 3, OnOff(SetuFlag73));
      WriteAt(75, 4, OnOff(SetuFlag86));
      WriteAt(75, 6, OnOff(SetuFlag53));
      WriteAt(75, 7, OnOff(SetuFlag61));
      WriteAt(75, 9, OnOff(SetuFlag54));
      WriteAt(75, 10, OnOff(SetuFlag66));
      WriteAt(75, 11, OnOff(FidoFlag10));
      WriteAt(75, 12, OnOff(InfoFlag43));
      WriteAt(75, 13, OnOff(SetuFlag91));
      WriteAt(75, 14, OnOff(MainFlag10));
      WriteAt(75, 15, OnOff(FileFlag18));
      WriteAt(75, 16, OnOff(SetuFlag51));
      WriteAt(75, 17, OnOff(SetuFlag87));
      WriteAt(75, 18, OnOff(SetuFlag78));
    end;
    { Save the screen for the dialogue. }
    procedure ShowSetupGenCapture;
    begin
      if EngFlag23<>0 then begin
        KeysFlag := KeysFlag or 1;
      end else begin
        KeysFlag := KeysFlag and 254;
      end;
      WinPFlag6 := SetuFlag53;
      if SetuFlag53<>0 then begin
        RunMouseDrv15;
      end else begin
        RunMouseDrv16;
      end;
      EngFlag33 := SetuFlag58;
      SetuFlag4 := byte((ExtendedKeyboard<>0) and (SetuFlag61<>0));
      EngFlag30 := SetuFlag71;
      EngFlag31 := SetuFlag72;
      EngFlag32 := SetuFlag73;
      KeysFlag23 := SetuFlag75;
      StarFlag3 := SetuFlag79;
      InfoFlag3 := SetuFlag81;
      XferFlag8 := SetuFlag81;
      if XferFlag8<>0 then begin
        RunWindows3;
      end else begin
        RunWindows4;
      end;
    end;
  begin
    Val13 := XferFlag8;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 24, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, '');
    UserFlag51 := SetuFlag31;
    for FileNum19 := 1 to 22 do begin
      WriteAt(21, FileNum19Value, '³');
      WriteAt(27, FileNum19Value, '³');
      WriteAt(47, FileNum19Value, '³');
      WriteAt(53, FileNum19Value, '³');
      WriteAt(73, FileNum19Value, '³');
    end;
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
    ColourRect(62, 0, 70, 0, SetuFlag32);
    UserFlag51 := SetuFlag33;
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
    WriteAt(29, 17, 'Hide passwords');
    WriteAt(29, 18, 'Password checking');
    WriteAt(29, 19, 'Crypt cfg/fon');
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
    WriteAt(55, 22, 'Reset toggles');
    DrawSetupGen;
    repeat
      if SetuFlag105=1 then begin
        FormatHelpListFiles(12);
        repeat
          ConfFlag3 := 1;
          ConfNumCount := 21823819;
          SetuTotal := 17760265;
          ConfTotal3Word := 32;
          SetHelpTopic('TOGGLESM.HLP', '');                             { Select help for this screen. }
          HelpBufPtr := @ShowContextHelp;
          ConfFlag2 := 0;
          ConfFlag7 := 0;
          SetuFlag6 := 0;
          SetuFlag9 := 0;
          SetuFlag10 := 0;
          LastKey := PickItem(1, 22, SetuFlag106, SetuFlag36, 1, 20, 1);
          if (SetuFlag53<>0) and (MousePress(MousFlag3, FileNum19Value, SetuFlag2, MouseKeys)<>0) then begin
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
            case SetuFlag106 of
              1: begin
                ToggleOnOff(23, 1, SetuFlag81);
                ShowSetupGenCapture;
              end;
              2: begin
                ToggleOnOff(23, 2, SetuFlag90);
              end;
              4: begin
                if SetuFlag3<>0 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 4, EngFlag23);
                  ShowSetupGenCapture;
                end;
              end;
              5: begin
                if SetuFlag3<>0 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 5, SetuFlag52);
                end;
              end;
              6: begin
                ToggleOnOff(23, 6, SetuFlag74);
              end;
              7: begin
                if SetuFlag3<>0 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 7, SetuFlag79);
                  ShowSetupGenCapture;
                end;
              end;
              9: begin
                if StarFlag16=3 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 9, SetuFlag64);
                end;
              end;
              10: begin
                if StarFlag16=3 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 10, StarFlag19);
                end;
              end;
              11: begin
                if StarFlag16=3 then begin
                  ShowDialogsConfiguration;
                end else begin
                  ToggleOnOff(23, 11, SetuFlag84);
                end;
              end;
              12: begin
                ToggleOnOff(23, 12, SetuFlag55);
              end;
              13: begin
                ToggleOnOff(23, 13, SetuFlag60);
              end;
              14: begin
                ToggleOnOff(23, 14, SetuFlag88);
              end;
              15: begin
                ToggleOnOff(23, 15, SetuFlag67);
              end;
              16: begin
                ToggleOnOff(23, 16, DialFlag13);
              end;
              17: begin
                ToggleOnOff(23, 17, SetuFlag82);
              end;
              18: begin
                ToggleOnOff(23, 18, SetuFlag59);
              end;
              19: begin
                ToggleOnOff(23, 19, DialFlag15);
              end;
              20: begin
                ToggleOnOff(23, 20, SetuFlag69);
              end;
            end;
          end;
        until (LastKey=27) or (LastKey=9) or (LastKey=271) or (LastKey=331) or (LastKey=333);
      end else begin
        if SetuFlag105=2 then begin
          if SetuFlag106>22 then begin
            SetuFlag106 := 22;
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
            ConfFlag10 := 0;
            UIFlag20 := 0;
            SetuFlag8 := 0;
            LastKey := PickItem(1, 22, SetuFlag106, SetuFlag36, 28, 46, 1);
            if (SetuFlag53<>0) and (MousePress(MousFlag3, FileNum19Value, SetuFlag2, MouseKeys)<>0) then begin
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
              case SetuFlag106 of
                1: begin
                  ToggleOnOff(49, 1, SetuFlag62);
                end;
                2: begin
                  ToggleOnOff(49, 2, StarFlag18);
                end;
                3: begin
                  ToggleOnOff(49, 3, SetuFlag65);
                end;
                4: begin
                  ToggleOnOff(49, 4, SetuFlag70);
                end;
                5: begin
                  ToggleOnOff(49, 5, SetuFlag89);
                end;
                6: begin
                  ToggleOnOff(49, 6, SetuFlag85);
                end;
                7: begin
                  ToggleOnOff(49, 7, MainFlag9);
                end;
                8: begin
                  ToggleOnOff(49, 8, SetuFlag68);
                end;
                9: begin
                  ToggleOnOff(49, 9, SetuFlag58);
                  ShowSetupGenCapture;
                end;
                11: begin
                  ToggleOnOff(49, 11, SetuFlag75);
                  ShowSetupGenCapture;
                end;
                12: begin
                  ToggleOnOff(49, 12, SetuFlag76);
                  SetuFlag77 := 0;
                  WriteColourAt(49, 13, SetuFlag34, OnOff(SetuFlag77));
                end;
                13: begin
                  ToggleOnOff(49, 13, SetuFlag77);
                  SetuFlag76 := 0;
                  WriteColourAt(49, 12, SetuFlag34, OnOff(SetuFlag76));
                end;
                14: begin
                  ToggleOnOff(49, 14, SetuFlag80);
                end;
                15: begin
                  if StarFlag16=3 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ToggleOnOff(49, 15, SetuFlag83);
                  end;
                end;
                17: begin
                  if SetuFlag3<>0 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ToggleOnOff(49, 17, DialFlag12);
                  end;
                end;
                18: begin
                  ToggleOnOff(49, 18, DialFlag14);
                end;
                19: begin
                  if SetuFlag3<>0 then begin
                    ShowDialogsConfiguration;
                  end else begin
                    ToggleOnOff(49, 19, SetuFlag63);
                  end;
                end;
                21: begin
                  ToggleOnOff(49, 21, SetuFlag56);
                end;
                22: begin
                  ToggleOnOff(49, 22, SetuFlag57);
                end;
              end;
              LastKey := 0;
            end;
          until (LastKey=27) or (LastKey=9) or (LastKey=271) or (LastKey=331) or (LastKey=333);
        end else begin
          if SetuFlag105=3 then begin
            if SetuFlag106>22 then begin
              SetuFlag106 := 22;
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
              SetuFlag5 := 0;
              SetuFlag6 := 0;
              SetuFlag7 := 0;
              SetuFlag8 := 0;
              SetuFlag9 := 0;
              LastKey := PickItem(1, 22, SetuFlag106, SetuFlag36, 54, 72, 1);
              if (SetuFlag53<>0) and (MousePress(MousFlag3, FileNum19Value, SetuFlag2, MouseKeys)<>0) then begin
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
                case SetuFlag106 of
                  1: begin
                    ToggleOnOff(75, 1, SetuFlag71);
                    ShowSetupGenCapture;
                  end;
                  2: begin
                    ToggleOnOff(75, 2, SetuFlag72);
                    ShowSetupGenCapture;
                  end;
                  3: begin
                    ToggleOnOff(75, 3, SetuFlag73);
                    ShowSetupGenCapture;
                  end;
                  4: begin
                    ToggleOnOff(75, 4, SetuFlag86);
                  end;
                  6: begin
                    ToggleOnOff(75, 6, SetuFlag53);
                    ShowSetupGenCapture;
                  end;
                  7: begin
                    ToggleOnOff(75, 7, SetuFlag61);
                    ShowSetupGenCapture;
                  end;
                  9: begin
                    ToggleOnOff(75, 9, SetuFlag54);
                  end;
                  10: begin
                    ToggleOnOff(75, 10, SetuFlag66);
                  end;
                  11: begin
                    ToggleOnOff(75, 11, FidoFlag10);
                  end;
                  12: begin
                    if StarFlag16=3 then begin
                      ShowDialogsConfiguration;
                    end else begin
                      ToggleOnOff(75, 12, InfoFlag43);
                    end;
                  end;
                  13: begin
                    ToggleOnOff(75, 13, SetuFlag91);
                  end;
                  14: begin
                    ToggleOnOff(75, 14, MainFlag10);
                  end;
                  15: begin
                    ToggleOnOff(75, 15, FileFlag18);
                  end;
                  16: begin
                    ToggleOnOff(75, 16, SetuFlag51);
                  end;
                  17: begin
                    ToggleOnOff(75, 17, SetuFlag87);
                  end;
                  18: begin
                    ToggleOnOff(75, 18, SetuFlag78);
                  end;
                  22: begin
                    if ConfirmChoice('Are you sure ?', 0, 0)<>0 then begin
                      SetInfoText;
                      ShowSetupGenCapture;
                      DrawSetupGen;
                      FormatHelpListFiles(14);
                    end;
                  end;
                end;
                LastKey := 0;
              end;
            until (LastKey=27) or (LastKey=9) or (LastKey=271) or (LastKey=331) or (LastKey=333);
          end;
        end;
      end;
      if (LastKey=9) or (LastKey=333) then begin
        inc(SetuFlag105);
      end else begin
        if (LastKey=271) or (LastKey=331) then begin
          dec(SetuFlag105);
        end;
      end;
      if SetuFlag105<1 then begin
        SetuFlag105 := 3;
      end else begin
        if SetuFlag105>3 then begin
          SetuFlag105 := 1;
        end;
      end;
    until LastKey=27;
    CloseWindow;
    if XferFlag8<>0 then begin
      ZmodFlag5 := 0;
      SetuFlag51 := 0;
    end;
    if (Val13<>0) and (XferFlag8=0) then begin
      CloseWindow;
    end else begin
      if (XferFlag8<>0) and (Val13=0) then begin
        ShowTermUtil4;
      end;
    end;
  end;
  { Run setup gen. }
  procedure RunSetupGen6;
    { Run setup gen. }
    procedure RunSetupGen5;
      { Download manager settings and help. }
      procedure ShowSetupGenDirectory;
      begin
        UserFlag51 := SetuFlag34;
        WriteAt(23, 1, GetConfig(XferFlag20));
        for FileNum19 := 1 to 3 do begin
          WriteAt(23, FileNum19 + 1, PadRight(ExtPBufBuffer[FileNum19], 47));
        end;
        for FileNum19 := 1 to 16 do begin
          WriteAt(2, FileNum19 + 5, PadRight(SetuBuf7Buffer[FileNum19], 12));
          WriteAt(23, FileNum19 + 5, PadRight(SetuBuf8Buffer[FileNum19], 46));
        end;
      end;
    begin
      OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Download manager ');
      UserFlag51 := SetuFlag31;
      ProcessWindows(21, 1, 21, 21, 179);
      WriteAt(21, 0, chr(UserFlag3));
      WriteAt(21, 22, chr(UserFlag4));
      WriteColourAt(0, 5, SetuFlag31, 'Ã'+RepeatChar(196, 78)+'´');
      WriteAt(21, 5, 'Å');
      UserFlag51 := SetuFlag33;
      WriteAt(2, 1, 'Default download');
      WriteAt(2, 2, 'Download path 1');
      WriteAt(2, 3, 'Download path 2');
      WriteAt(2, 4, 'Download path 3');
      ShowSetupGenDirectory;
      repeat
        WriteColourAt(1, XferFlag20 + 1, FileFlag16, chr(FileFlag17));
        SetHelpTopic('FILEPATH.HLP', '^hDownload manager^n');           { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        FormatHelpListFiles(16);
        ConfFlag2 := 0;
        SetuFlag5 := 0;
        LastKey := PickItem(1, 21, SetuFlag108, SetuFlag36, 1, 20, 1);
        UserFlag := 1;
        if LastKey=13 then begin
          case SetuFlag108 of
            1: begin
              WriteColourAt(1, XferFlag20 + 1, SetuFlag33, ' ');
              ShowConfigDownload(XferFlag20);
              WriteColourAt(23, 1, SetuFlag34, PadRight(GetConfig(XferFlag20), 45));
              for FileNum19 := 1 to 3 do begin
                WriteAt(23, FileNum19 + 1, PadRight(ExtPBufBuffer[FileNum19], 47));
              end;
            end;
            2..4: begin
              repeat
                SetuNum5 := RunWinPick4(23, SetuFlag108, SetuFlag34, SetuFlag35, 45, ExtPBufBuffer[SetuFlag108 - 1],
  AllCharsView-ModemCharsView);
                ExtPBufBuffer[SetuFlag108 - 1] := AddBackslash(TrimChars(ExtPBufBuffer[SetuFlag108 - 1], [32]));
              until TermUIFindFileDirectory(ExtPBufBuffer[SetuFlag108 - 1])<>0;
              if SetuFlag108=2 then begin
                if SetuFlag92=0 then begin
                  SetuFlag92View := ModeArea13;
                end;
                if SetuFlag93=0 then begin
                  SetuFlag93View := ModeArea13;
                end;
              end;
              for FileNum19 := 1 to 3 do begin
                WriteAt(23, FileNum19 + 1, PadRight(ExtPBufBuffer[FileNum19], 47));
              end;
            end;
            6..21: begin
              SetuNum5 := GetTermEng3(2, SetuFlag108, 12, Slot52[SetuFlag108 - 5].v);
              if SetuNum5=13 then begin
                repeat
                  SetuNum5 := RunWinPick4(23, SetuFlag108, SetuFlag34, SetuFlag35, 45, Slot36[SetuFlag108 - 5].v,
  AllCharsView-ModemCharsView);
                  Slot36[SetuFlag108 - 5].v := AddBackslash(TrimChars(SetuBuf8Buffer[SetuFlag108 - 5], [32]));
                  WriteAt(23, SetuFlag108, PadRight(SetuBuf8Buffer[SetuFlag108 - 5], 47));
                until TermUIFindFileDirectory(SetuBuf8Buffer[SetuFlag108 - 5])<>0;
              end;
              if (SetuFlag108=6) and (ConfirmChoice('Change all wildcard paths to same', 0, 0)<>0) then begin
                for FileNum19 := 2 to 16 do begin
                  Slot36[FileNum19].v := SetuBuf9Text;
                end;
                ShowSetupGenDirectory;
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
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Filenames and paths ');
    UserFlag51 := SetuFlag31;
    ProcessWindows(26, 1, 26, 21, 179);
    WriteAt(26, 0, chr(UserFlag3));
    WriteAt(26, 22, chr(UserFlag4));
    UserFlag51 := SetuFlag33;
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
    WriteAt(36, 4, '.XLT');
    WriteAt(36, 7, '.CAP');
    UserFlag51 := SetuFlag34;
    WriteAt(28, 2, FileFlag19View);
    WriteAt(28, 3, SetuArea);
    WriteAt(28, 4, SetuFlag96Text);
    WriteAt(28, 5, PhonArea2);
    WriteAt(28, 6, SetuArea2);
    WriteAt(28, 7, SetuArea10);
    WriteAt(28, 8, DialArea31);
    WriteAt(28, 9, InfoArea54);
    WriteAt(28, 10, InfoFlag45View);
    WriteAt(28, 11, InfoArea55);
    WriteAt(28, 12, ExtPArea);
    WriteAt(28, 13, SetuArea3);
    WriteAt(28, 14, SetuArea4);
    WriteAt(28, 15, UtilFlag6View);
    WriteAt(28, 16, HelpFlag4View);
    WriteAt(28, 17, SetuFlag94Text);
    WriteAt(28, 18, SetuFlag95Text);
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
      LastKey := PickItem(1, 21, SetuFlag107, SetuFlag36, 1, 25, 1);
      UserFlag := 1;
      if ((LastKey=13) and (LastKey<>339)) or ((LastKey=339) and (SetuFlag107=4)) then begin
        case SetuFlag107 of
          1: begin
            RunSetupGen5;
          end;
          2: begin
            repeat
              SetuNum5 := RunWinPick4(28, 2, SetuFlag34, SetuFlag35, 45, FileFlag19View, AllCharsView-ModemCharsView);
              FileFlag19View := AddBackslash(TrimChars(FileFlag19View, [32]));
              WriteAt(28, 2, PadRight(FileFlag19View, 47));
            until TermUIFindFileDirectory(FileFlag19View)<>0;
          end;
          3: begin
            repeat
              SetuNum5 := RunWinPick4(28, 3, SetuFlag34, SetuFlag35, 45, SetuArea, AllCharsView-ModemCharsView);
              SetuArea := AddBackslash(TrimChars(SetuArea, [32]));
              WriteAt(28, 3, PadRight(SetuArea, 47));
            until TermUIFindFileDirectory(SetuArea)<>0;
          end;
          4: begin
            if LastKey=339 then begin
              SetuFlag96 := 0;
            end else begin
              TermUIWriteBlock(SetuFlag96);
            end;
            UIArea3 := SetuFlag96Text;
            UserFlag51 := SetuFlag34;
            WriteAt(28, 4, PadRight(SetuFlag96Text, 8));
          end;
          5: begin
            if ReportTermUtilPassword(2)<>0 then begin
              repeat
                SetuNum5 := RunWinPick4(28, 5, SetuFlag34, SetuFlag35, 45, PhonArea2, AllCharsView-ModemCharsView);
                PhonArea2 := AddBackslash(TrimChars(PhonArea2, [32]));
                WriteAt(28, 5, PadRight(PhonArea2, 47));
              until TermUIFindFileDirectory(PhonArea2)<>0;
            end;
          end;
          6: begin
            repeat
              SetuNum5 := RunWinPick4(28, 6, SetuFlag34, SetuFlag35, 45, SetuArea2, AllCharsView-ModemCharsView);
              SetuArea2 := AddBackslash(TrimChars(SetuArea2, [32]));
              WriteAt(28, 6, PadRight(SetuArea2, 47));
            until TermUIFindFileDirectory(SetuArea2)<>0;
          end;
          7: begin
            SetuNum5 := GetTermEng3(28, 7, 8, SetuArea10);
          end;
          8: begin
            SetuNum5 := GetTermEng3(28, 8, 45, DialArea31);
          end;
          9: begin
            SetuNum5 := GetTermEng3(28, 9, 46, InfoArea54);
            ImpoFlag7Text := WordAt(InfoArea54, 1);
            if GetStrUtil8([58, 92], ImpoFlag7Text)=0 then begin
              ImpoFlag7Text := fsearch(NamePart(ImpoFlag7Text), getenv('PATH'));
              if ImpoFlag7=0 then begin
                ShowErrorMessage('Not in PATH', 1);
              end;
            end;
          end;
          10: begin
            SetuNum5 := GetTermEng3(28, 10, 20, InfoFlag45View);
          end;
          11: begin
            SetuNum5 := GetTermEng3(28, 11, 46, InfoArea55);
          end;
          12: begin
            repeat
              SetuNum5 := RunWinPick4(28, 12, SetuFlag34, SetuFlag35, 45, ExtPArea, AllCharsView-ModemCharsView);
              ExtPArea := AddBackslash(TrimChars(ExtPArea, [32]));
              WriteAt(28, 12, PadRight(ExtPArea, 47));
            until TermUIFindFileDirectory(ExtPArea)<>0;
          end;
          13: begin
            repeat
              SetuNum5 := RunWinPick4(28, 13, SetuFlag34, SetuFlag35, 45, SetuArea3, AllCharsView-ModemCharsView);
              SetuArea3 := AddBackslash(TrimChars(SetuArea3, [32]));
              WriteAt(28, 13, PadRight(SetuArea3, 47));
            until TermUIFindFileDirectory(SetuArea3)<>0;
          end;
          14: begin
            SetuNum5 := RunWinPick4(28, 14, SetuFlag34, SetuFlag35, 45, SetuArea4, AllCharsView-ModemCharsView);
          end;
          15: begin
            repeat
              SetuNum5 := RunWinPick4(28, 15, SetuFlag34, SetuFlag35, 45, UtilFlag6View, AllCharsView-ModemCharsView);
              UtilFlag6View := AddBackslash(TrimChars(UtilFlag6View, [32]));
              WriteAt(28, 15, PadRight(UtilFlag6View, 47));
            until TermUIFindFileDirectory(UtilFlag6View)<>0;
          end;
          16: begin
            repeat
              SetuNum5 := RunWinPick4(28, 16, SetuFlag34, SetuFlag35, 45, HelpFlag4View, AllCharsView-ModemCharsView);
              HelpFlag4View := AddBackslash(TrimChars(HelpFlag4View, [32]));
              WriteAt(28, 16, PadRight(HelpFlag4View, 47));
            until TermUIFindFileDirectory(HelpFlag4View)<>0;
          end;
          17: begin
            SetuNum5 := GetTermEng3(28, 17, 46, SetuFlag94View);
          end;
          18: begin
            SetuNum5 := GetTermEng3(28, 18, 46, SetuFlag95View);
          end;
          19: begin
            SetuNum5 := GetTermEng3(28, 19, 12, SetuArea7);
            if SetuNum5=13 then begin
              SetuNum5 := GetTermEng3(42, 19, 12, SetuArea8);
            end;
            if SetuNum5=13 then begin
              SetuNum5 := GetTermEng3(56, 19, 12, SetuArea9);
            end;
          end;
          20: begin
            repeat
              SetuNum5 := RunWinPick4(28, 20, SetuFlag34, SetuFlag35, 45, SetuArea5, AllCharsView-ModemCharsView);
              SetuArea5 := AddBackslash(TrimChars(SetuArea5, [32]));
              WriteAt(28, 20, PadRight(SetuArea5, 47));
            until TermUIFindFileDirectory(SetuArea5)<>0;
          end;
          21: begin
            if SetuArea6Value=0 then begin
              SetuArea6 := 'TER-EXIT.NOW';
            end;
            SetuNum5 := GetTermEng3(28, 21, 12, SetuArea6);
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
  DrawInfoTextTerminal(1);
  if StarFlag16=7 then begin
    FileNum19 := 15;
  end else begin
    FileNum19 := CentreCol;
  end;
  OpenWindow(FileNum19 - 13, 6, FileNum19 + 14, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Change configuration ');
  UserFlag51 := SetuFlag33;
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
  ColourRect(2, 1, 2, 11, FileFlag16);
  PutCellAttr(5, 12, FileFlag16);
  PutCellAttr(8, 13, FileFlag16);
  PutCellAttr(2, 14, FileFlag16);
  PutCellAttr(2, 15, FileFlag16);
  Num6 := 0;
  repeat
    SetHelpTopic('MAINCONF.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    FormatHelpListFiles(0);
    ImpoFlag7Text := 'SCGTMFPEHLUNARW';
    for FileNum19 := 1 to 15 do begin
      ConfFlag14Buffer[FileNum19] := ImpoFlag7Buffer[FileNum19];
    end;
    ConfFlag3 := 1;
    ConfNum := 79;
    Num6 := PickItem(1, 15, SetuFlag97, SetuFlag36, 1, 0, 1);
    if Num6=79 then begin
      ShowTermUtil4;
      SetuFlag109 := 1;
      RunSetupGen4;
      CloseTermUtil;
    end else begin
      if Num6=13 then begin
        ShowTermUtil4;
        SetuFlag109 := 1;
        case SetuFlag97 of
          1: begin
            RunSetupGen2;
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
            ShowUserCfgFile;
          end;
          14: begin
            RunModeList3;
          end;
          15: begin
            TermUtilAssignFile3(1);
          end;
        end;
        CloseTermUtil;
      end;
    end;
  until Num6=27;
  if (SetuFlag62<>0) and (SetuFlag109<>0) then begin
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
    SetuFlag111 := 0;
    WinPFlag9 := 1;
    while SetuFlag111=0 do begin
      OpenWindow(1, 1, ScreenCols, ScreenRows, 0, 0, 0, 0, 0, '');
      SetuFlag111 := 1;
      RunSetupGen7;
      CloseWindow;
      if SetuFlag111=0 then begin
        SetTermEmul11(SetuFlag30);
        UserFlag51 := SetuFlag30;
        if KeysFlag25<>0 then begin
          ProcessWindows2(1, 1, ScreenCols, ScreenRows - 1, SetuFlag30, 32);
        end else begin
          ProcessWindows2(1, 1, ScreenCols, ScreenRows, SetuFlag30, 32);
        end;
      end else begin
        if SetuFlag110<>0 then begin
          if KeysFlag25<>0 then begin
            ProcessWindows2(1, 1, ScreenCols, ScreenRows - 1, SetuFlag30, 32);
          end else begin
            ProcessWindows2(1, 1, ScreenCols, ScreenRows, SetuFlag30, 32);
          end;
          SetuFlag110 := 0;
        end;
      end;
    end;
    StartClock(6);                                                      { Mark the start of the interval. }
  end;
end;
end.
