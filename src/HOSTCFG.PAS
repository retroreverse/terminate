{ Host mode setup. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit HostCfg;
interface
uses TTypes;
procedure HostCfgUpdate(var Arg);
procedure HostCfgUpdate5;
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, CostEdit, TermUtil, TransEd, HelpList, TermEng,
  WinPick, Windows, StrUtil, HexTools;
var
  ProtBuf3View: ZSet absolute ProtBuf3;
  ConfBufView: ZSet absolute ConfBuf;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  HelpBufPtr: pointer absolute HelpBuf;
  TaskFlagView: shortint absolute TaskFlag;
  EngNum5Value: byte absolute EngNum5;
  HostFlag23Buffer: array[0..1] of word absolute HostFlag23;
  UIFlag30Buffer: array[0..1] of TStr20 absolute UIFlag30;
  UtilFlag13View: TStr46 absolute UtilFlag13;
  Slot69: array[0..1] of record v: byte; f: array[1..12] of byte end absolute HostBuf2;
  HostBuf2Buffer: array[0..1] of TStr12 absolute HostBuf2;
  HostTotalValue: byte absolute HostTotal;
  CostNumValue: byte absolute CostNum;
  HostTotal2Value: byte absolute HostTotal2;
  HostTotal3Value: byte absolute HostTotal3;
  PhonStreamView: file absolute PhonStream;
  CallNumValue: byte absolute CallNum;
  ImpoFlag8Text: string absolute ImpoFlag8;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  ProgFlagView: TStr80 absolute ProgFlag;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Host cfg update. }
procedure HostCfgUpdate(var Arg);
  { Colors settings and help. }
  procedure HostCfgUpdate2;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Colors ');
    UserFlag50 := UserFlag9;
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
    WriteAt(31, 2, chr(HostFlag5)+RepeatChar(UIFlag14, 14)+chr(HostFlag6));
    WriteAt(31, 3, 'Terminating call');
    WriteAt(31, 4, 'Now i am writing on the terminal screen');
    WriteAt(31, 5, ' Alt-Z for Help        '+chr(DialFlag4)+' COM1:  2400ú8N1 FDX '+chr(DialFlag4));
    WriteAt(31, 6, 'DSRDTR CD rdsd ctsrtsri'+chr(DialFlag4)+' COM1:  2400ú8N1 FDX '+chr(DialFlag4));
    WriteAt(31, 7, chr(HostFlag2)+RepeatChar(TranFlag, 20)+chr(HostFlag3));
    WriteAt(31, 8, RepeatChar(TranFlag, 28));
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
    for CallNum := 2 to 21 do begin
      WriteAt(26, CallNumValue, '-=>');
    end;
    repeat
      ColourRect(31, 2, 46, 2, TranFlag4);
      ColourRect(31, 3, 46, 3, TranFlag5);
      ColourRect(31, 4, 73, 4, SetuFlag9);
      ColourRect(31, 5, 76, 6, TranFlag6);
      ColourRect(41, 6, 44, 6, TranFlag7);
      ColourRect(31, 7, 52, 7, ConfFlag30);
      ColourRect(31, 8, 58, 8, TranFlag8);
      ColourRect(31, 9, 44, 9, HostFlag27);
      ColourRect(31, 10, 47, 10, UserFlag9);
      ColourRect(31, 11, 43, 11, SetuFlag10);
      ColourRect(31, 12, 49, 12, UserFlag9);
      PutCellAttr(31, 12, FileFlag14);
      ColourRect(31, 13, 43, 13, SetuFlag11);
      ColourRect(31, 14, 47, 14, ConfFlag31);
      ColourRect(31, 15, 44, 15, TranFlag9);
      ColourRect(31, 16, 44, 16, TranFlag10);
      ColourRect(31, 17, 44, 17, TranFlag11);
      ColourRect(31, 18, 47, 19, TranFlag12);
      ColourRect(44, 19, 47, 19, TranFlag13);
      ColourRect(31, 20, 48, 20, TranFlag14);
      ColourRect(31, 21, 48, 21, TranFlag15);
      SetHelpTopic('SCRCOLOR.HLP', '^hColors^n');                       { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      FormatHelpListFiles(2);
      LastKey := PickItem(1, 21, HostFlag36, ConfFlag31, 1, 24, 1);
      if LastKey=13 then begin
        SetuFlag88 := 0;
        word(Arg) := 27;
        case HostFlag36 of
          1: begin
            OpenWindow(CentreCol - 37, 2, CentreCol - 7, 17, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
  ' Choose color palette ');
            UserFlag50 := UserFlag9;
            for FileFlag32 := 1 to 6 do begin
              WriteAt(2, FileFlag32, 'Color '+LongStr(FileFlag32));
            end;
            WriteAt(2, 7, 'LCD/composite/black & white');
            WriteAt(2, 8, 'Monochrome');
            WriteAt(2, 9, 'Flashy');
            WriteAt(2, 10, 'Purple');
            for CallNum := 1 to 3 do begin
              WriteAt(2, CallNum + 10, 'Intense '+LongStr(CallNum));
            end;
            WriteAt(2, 14, 'Blind palette');
            SetHelpTopic('SCRCOLOR.HLP', '^hPalette^n');
            HelpBufPtr := @ShowContextHelp;
            FormatHelpListFiles(3);
            LastKey := PickItem(1, 14, HostFlag37, ConfFlag31, 1, 0, 1);
            if LastKey=13 then begin
              if (StarFlag5=1) and (HostFlag37 in [2..6, 9..13]) then begin
                ShowDialogsConfiguration;
              end else begin
                TransEdUpdate4(HostFlag37);
              end;
            end;
            WindowsCallDos6(HostFlag26);
            CloseWindow;
            if LastKey=27 then begin
              LastKey := 0;
            end else begin
              LastKey := 27;
            end;
            FormatHelpListFiles(2);
          end;
          2: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag4);
          end;
          3: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag5);
          end;
          4: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, SetuFlag9);
          end;
          5: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag6);
          end;
          6: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag7);
          end;
          7: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, ConfFlag30);
          end;
          8: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag8);
          end;
          9: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, HostFlag27);
          end;
          10: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, UserFlag9);
          end;
          11: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, SetuFlag10);
          end;
          12: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, FileFlag14);
          end;
          13: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, SetuFlag11);
          end;
          14: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, ConfFlag31);
            HostFlag := ConfFlag31;
          end;
          15: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag9);
          end;
          16: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag10);
          end;
          17: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag11);
          end;
          18: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag12);
          end;
          19: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag13);
          end;
          20: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag14);
          end;
          21: begin
            SetuNum4 := RunWindows6(CentreCol + 15, 4, ConfFlag30, UserFlag9, HostFlag27, TranFlag15);
          end;
        end;
      end;
    until LastKey=27;
    CloseWindow;
    EngArea2 := '^'+LongStr(TranFlag7);
    EngArea3 := '^'+LongStr(TranFlag6);
    HostFlag9 := UserFlag9;
    HostFlag10 := SetuFlag10;
    HostFlag11 := FileFlag14;
    HostFlag12 := ConfFlag30;
    HostFlag13 := HostFlag27;
    HostFlag14 := ConfFlag31;
  end;
  { Host cfg update. }
  procedure HostCfgUpdate3;
  var
    Buf194: array[1..118] of byte; Buf195: array[1..2] of record v: byte; f: array[1..5] of byte end absolute Buf194;
  Val: byte absolute Buf194; Val2: byte; Buf196: array[1..2] of record v: byte; f: array[1..5] of byte end absolute Val2;
  Val3: byte absolute Val2; Val4: byte; Buf197: array[1..2] of record v: byte; f: array[1..5] of byte end absolute Val4;
  Buf198: array[1..2] of TByteArray6 absolute Val4; Val5: byte absolute Val4; Val6: byte; Val7: byte absolute Val6;
    { Start the directory search. }
    function HostCfgGet: byte;
    begin
      HostCfgGet := 0;
      findfirst(UtilFlag13View+'SCANMODE.EXE', 32, SearchRec(ConfBuf9View));
      if DosStatus<>0 then begin
        ShowErrorMessage('Need '+UtilFlag13View+'SCANMODE.EXE', 1);
      end else begin
        assign(PhonStream, 'RUNSCAN.BAT');
        rewrite(PhonStream);
        writeln(PhonStream, 'SET MODEINFO='+ProgFlagView);
        writeln(PhonStream, UtilFlag13View+'SCANMODE');
        writeln(PhonStream, 'SET MODEINFO=');
        close(PhonStream);
        if ioresult<>0 then begin
          ShowTermUtilTransfer(3);
        end else begin
          HostCfgGet := RunExternalProgram('', getenv('COMSPEC')+'/E:1024 /C RUNSCAN.BAT', 1, 1, 1);
        end;
        erase(PhonStreamView);
        FidoNum3 := ioresult;
      end;
    end;
    { Save the screen for the dialogue. }
    procedure HostCfgUpdate4(TCharArray1: TStr40; Val8: byte; TCharArray3: byte);
    var
      Val9: byte;
      Val10: byte absolute Val9;
    begin
      OpenWindow(52, 2, 70, Val7 + 3, ConfFlag30, UserFlag9, 3, 1, HostFlag27, TCharArray1);
      for CallNum := 1 to Val7 do begin
        WriteAt(2, CallNumValue, 'Mode '+HexOctet(Buf197[CallNum].v)+' '+NumberField(Buf196[CallNum].v, 4)+'x'+
LongStr(Buf195[CallNum].v));
      end;
      Val10 := 1;
      LastKey := PickItem(1, Val7, Val10, ConfFlag31, 1, 0, 0);
      if LastKey=13 then begin
        UIFlag30Buffer[Val8] := 'VGA '+NumberField(Buf196[Val10].v, 4)+'x'+LongStr(Buf195[Val10].v);
        HostFlag23Buffer[TCharArray3] := Buf197[Val10].v;
        HostFlag23Buffer[TCharArray3 + 1] := 0;
        HostFlag23Buffer[TCharArray3 + 2] := 0;
        HostFlag23Buffer[TCharArray3 + 3] := 0;
      end;
      CloseWindow;
    end;
  begin
    if (TaskFlagView>0) and (ConfirmChoice('DANGER, running under multitasker, try anyway ?', 0, 0)=0) then begin
      exit;
    end;
    findfirst('MODEINFO.DAT', 32, SearchRec(ConfBuf9View));             { Start the directory search. }
    if (DosStatus<>0) or (NodeTotal2<=1) then begin
      HostCfgGet;
    end else begin
      if ConfirmChoice('MODEINFO.DAT allready found, run SCANMODE again ?', 0, 0)<>0 then begin
        HostCfgGet;
      end;
    end;
    findfirst('MODEINFO.DAT', 32, SearchRec(ConfBuf9View));
    if (DosStatus<>0) or (NodeTotal2<=1) then begin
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
        blockread(ImpoArea5, Buf198[Val7], 6);
      end;
      close(ImpoArea5);
      HostCfgUpdate4(' Start ', 1, 1);
      HostCfgUpdate4(' Other ', 2, 5);
      HostCfgUpdate4(' Exit ', 3, 9);
      for SetuNum4 := 0 to 2 do begin
        WriteColourAt(23, SetuNum4 + 12, SetuFlag10, PadRight(UIFlag30Buffer[SetuNum4 + 1], 20));
        for CallNum := 1 to 4 do begin
          if (HostFlag23Buffer[(SetuNum4 * 4) + CallNum])<>0 then begin
            WriteAt((CallNum * 5) + 52, SetuNum4 + 12, HexWord(HostFlag23Buffer[(SetuNum4 * 4) + CallNum]));
          end;
        end;
      end;
    end;
  end;
  { Host cfg get. }
  function HostCfgGet2(Val11: byte): TStr4;
  begin
    case Val11 of
      0: begin
        HostCfgGet2 := 'Off ';
      end;
      1: begin
        HostCfgGet2 := 'Fast';
      end;
      else begin
        HostCfgGet2 := 'Slow';
      end;
    end;
  end;
  { Host cfg get. }
  function HostCfgGet3(Val11: byte): TStr6;
  begin
    case Val11 of
      0: begin
        HostCfgGet3 := 'Auto  ';
      end;
      1: begin
        HostCfgGet3 := '25    ';
      end;
      2: begin
        HostCfgGet3 := '30    ';
      end;
      3: begin
        HostCfgGet3 := '43/50 ';
      end;
      4: begin
        HostCfgGet3 := 'Custom';
      end;
    end;
  end;
  { Window for Screen and colors. }
  function HostCfgGet4(Val11: byte): TStr10;
  begin
    case Val11 of
      0: begin
        HostCfgGet4 := 'Yes       ';
      end;
      1: begin
        HostCfgGet4 := 'Only menus';
      end;
      2: begin
        HostCfgGet4 := 'No        ';
      end;
    end;
  end;
begin
  OpenWindow(CentreCol - 39, 1, CentreCol + 39, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Screen and colors ');
  UserFlag50 := ConfFlag30;
  ProcessWindows(21, 1, 21, 20, DialFlag4);
  WriteAt(21, 0, chr(UserFlag3));
  WriteAt(21, 21, chr(UserFlag4));
  UserFlag50 := UserFlag9;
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
  WriteAt(2, 12, chr(SmarFlag3)+chr(TranFlag)+'Start mode');
  WriteAt(2, 13, chr(SmarFlag3)+chr(TranFlag)+'Other mode');
  WriteAt(2, 14, chr(HostFlag4)+chr(TranFlag)+'Exit  mode');
  WriteAt(2, 15, 'Big phonebook');
  WriteAt(2, 16, 'Force CP-850');
  WriteAt(2, 17, 'Find textmodes');
  WriteAt(2, 18, 'Use intensity');
  WriteAt(2, 19, 'Only low ASCII');
  WriteAt(2, 20, 'Use SND files');
  for CallNum := 0 to 2 do begin
    WriteAt(23, CallNum + 12, '                       Registers:');
  end;
  UserFlag50 := SetuFlag10;
  WriteAt(30, 2, LongStr(HostFlag16));
  WriteAt(40, 2, LongStr(HostFlag15));
  WriteAt(23, 3, OnOff(HostFlag17));
  WriteAt(23, 4, HostCfgGet2(HostFlag18));
  WriteAt(23, 5, HostCfgGet4(HostFlag19));
  WriteAt(23, 6, OnOff(HostFlag20));
  WriteAt(23, 7, LongStr(EngNum5));
  WriteAt(23, 8, OnOff(HostFlag21));
  WriteAt(23, 9, OnOff(HostFlag22));
  WriteAt(23, 10, OnOff(HostFlag23));
  WriteAt(23, 11, HostCfgGet3(HostFlag24));
  for SetuNum4 := 0 to 2 do begin
    WriteAt(23, SetuNum4 + 12, UIFlag30Buffer[SetuNum4 + 1]);
    for CallNum := 1 to 4 do begin
      if (HostFlag23Buffer[(SetuNum4 * 4) + CallNum])<>0 then begin
        WriteAt((CallNum * 5) + 52, SetuNum4 + 12, HexWord(HostFlag23Buffer[(SetuNum4 * 4) + CallNum]));
      end;
    end;
  end;
  WriteAt(23, 15, OnOff(PhonFlag16));
  WriteAt(23, 16, OnOff(HostFlag25));
  WriteAt(23, 18, OnOff(HostFlag26));
  WriteAt(23, 19, OnOff(HostFlag33));
  WriteAt(23, 20, OnOff(HostFlag34));
  repeat
    SetHelpTopic('SCRCOLOR.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    FormatHelpListFiles(1);
    LastKey := PickItem(1, 20, HostFlag35, ConfFlag31, 1, 20, 1);
    if LastKey=13 then begin
      case HostFlag35 of
        1: begin
          HostCfgUpdate2;
        end;
        2: begin
          if StarFlag5=1 then begin
            ShowDialogsConfiguration;
          end else begin
            FidoFlag25 := WinPFlag10;
            WinPFlag10 := 0;
            SetuNum4 := DrawWinPick3(30, 2, SetuFlag10, SetuFlag11, 2, 11, HostFlag16);
            if SetuNum4=13 then begin
              SetuNum4 := DrawWinPick3(40, 2, SetuFlag10, SetuFlag11, 2, 11, HostFlag15);
            end;
            WinPFlag10 := FidoFlag25;
          end;
        end;
        3: begin
          if StarFlag5<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            ToggleOnOff(23, 3, HostFlag17);
            EngFlag6 := HostFlag17;
          end;
        end;
        4: begin
          if StarFlag5<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            inc(HostFlag18);
            if HostFlag18>2 then begin
              HostFlag18 := 0;
            end;
            WriteColourAt(23, 4, SetuFlag10, HostCfgGet2(HostFlag18));
            DialFlag6 := byte(HostFlag18<>0);
            if HostFlag18=2 then begin
              HostNum := 4;
            end else begin
              HostNum := 1;
            end;
          end;
        end;
        5: begin
          inc(HostFlag19);
          if HostFlag19>2 then begin
            HostFlag19 := 0;
          end;
          WriteAt(23, 5, HostCfgGet4(HostFlag19));
          DirectVideo := 0;
          HostFlag42 := 0;
          if HostFlag19=0 then begin
            DirectVideo := 1;
            HostFlag42 := 1;
          end else begin
            if HostFlag19=1 then begin
              DirectVideo := 1;
            end;
          end;
        end;
        6: begin
          FidoFlag25 := 1;
          if (HostFlag20=0) and (TaskFlag=2) then begin
            FidoFlag25 := ConfirmChoice('Not advised under OS/2, use anyway', 0, 0);
          end;
          if FidoFlag25<>0 then begin
            ToggleOnOff(23, 6, HostFlag20);
          end;
          CheckSnow := HostFlag20;
        end;
        7: begin
          SetuNum4 := DrawWinPick4(23, 7, SetuFlag10, SetuFlag11, 5, 65535, EngNum5Value);
        end;
        8: begin
          ToggleOnOff(23, 8, HostFlag21);
        end;
        9: begin
          ToggleOnOff(23, 9, HostFlag22);
        end;
        10: begin
          ToggleOnOff(23, 10, HostFlag23);
          SetDialogs2;
        end;
        11: begin
          inc(HostFlag24);
          if HostFlag24>4 then begin
            HostFlag24 := 0;
          end;
          WriteAt(23, 11, HostCfgGet3(HostFlag24));
        end;
        12..14: begin
          GetTermEng3(23, HostFlag35, 20, UIFlag30Buffer[HostFlag35 - 11]);
          if LastKey=13 then begin
            UserFlag := 1;
            WinPFlag10 := 0;
            LastKey := 13;
            for CallNum := 1 to 4 do begin
              if LastKey=13 then begin
                PhonNum3 := ((word(HostFlag35) - 12) * 4) + CallNum;
                ImpoFlag8Text := HexWord(HostFlag23Buffer[PhonNum3]);
                LastKey := RunWinPick4((CallNum * 5) + 52, HostFlag35, SetuFlag10, SetuFlag11, 4, ImpoFlag8Text,
  ProtBuf3View);
                HostFlag23Buffer[PhonNum3] := HexToLong(ImpoFlag8Text);
                if HostFlag23Buffer[PhonNum3]=0 then begin
                  WriteAt((CallNum * 5) + 52, HostFlag35, '    ');
                end else begin
                  WriteAt((CallNum * 5) + 52, HostFlag35, HexWord(HostFlag23Buffer[PhonNum3]));
                end;
                UserFlag := 0;
              end;
            end;
          end;
          LastKey := 0;
        end;
        15: begin
          ToggleOnOff(23, 15, PhonFlag16);
        end;
        16: begin
          ToggleOnOff(23, 16, HostFlag25);
          if HostFlag25<>0 then begin
            WindowsUpdate2(850);
          end else begin
            WindowsUpdate2(865);
          end;
        end;
        17: begin
          HostCfgUpdate3;
        end;
        18: begin
          ToggleOnOff(23, 18, HostFlag26);
          WindowsCallDos6(HostFlag26);
        end;
        19: begin
          ToggleOnOff(23, 19, HostFlag33);
          if HostFlag33<>0 then begin
            TranFlag16 := 32;
            CallFlag3 := 45;
            FileFlag15 := 42;
            WindowsUpdate2(100);
          end else begin
            TranFlag16 := 177;
            CallFlag3 := 196;
            FileFlag15 := 254;
            WindowsUpdate3;
            if HostFlag25<>0 then begin
              WindowsUpdate2(850);
            end;
          end;
        end;
        20: begin
          ToggleOnOff(23, 20, HostFlag34);
        end;
      end;
      LastKey := 0;
    end;
  until (LastKey=27) or (SetuFlag88=0);
  LastKey := 0;
  CloseWindow;
end;
{ Window for Cost management. }
procedure HostCfgUpdate5;
begin
  OpenWindow(CentreCol - 22, 4, CentreCol + 21, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Cost management ');
  UserFlag50 := ConfFlag30;
  for CallNum := 1 to 17 do begin
    WriteAt(22, CallNumValue, chr(DialFlag4));
  end;
  WriteAt(22, 0, chr(UserFlag3));
  WriteAt(22, 18, chr(UserFlag4));
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Calculate costs');
  WriteAt(2, 2, 'Cost file 1');
  WriteAt(2, 3, 'Cost file 2');
  WriteAt(2, 4, 'Cost file 3');
  WriteAt(2, 5, 'Show at connect');
  WriteAt(2, 6, 'Show costs after');
  WriteAt(2, 7, 'Start at once');
  WriteAt(2, 8, 'Currency string');
  WriteAt(2, 9, 'Decimalpoint');
  WriteAt(2, 10, 'Pay by period');
  WriteAt(2, 11, 'Max costs');
  WriteAt(2, 12, 'Max costs per day');
  WriteAt(2, 13, 'Cost editor');
  WriteAt(2, 14, 'External editor');
  WriteAt(2, 15, '2. currency string');
  WriteAt(2, 16, '2. currency calc.');
  WriteAt(2, 17, '2. calculator');
  UserFlag50 := SetuFlag10;
  WriteAt(24, 1, OnOff(FidoFlag12));
  WriteAt(24, 2, HostArea2);
  WriteAt(24, 3, HostArea3);
  WriteAt(24, 4, HostArea4);
  WriteAt(24, 5, OnOff(FidoFlag13));
  WriteAt(24, 6, OnOff(FidoFlag14));
  WriteAt(24, 7, OnOff(HostFlag32));
  WriteAt(24, 8, CallArea);
  WriteAt(24, 9, LongStr(HostFlag31));
  WriteAt(24, 10, LongStr(CostNum));
  WriteAt(24, 11, StrUtilDeleteText4(HostTotal));
  WriteAt(24, 12, StrUtilDeleteText4(HostTotal2));
  WriteAt(24, 15, HostArea5);
  WriteAt(24, 16, LongStr(HostTotal3));
  repeat
    FormatHelpListFiles(29);
    SetHelpTopic('COSTMANA.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    LastKey := PickItem(1, 17, HostFlag38, ConfFlag31, 1, 21, 1);
    if LastKey=13 then begin
      case HostFlag38 of
        1: begin
          ToggleOnOff(24, 1, FidoFlag12);
        end;
        2: begin
          SetuNum4 := GetTermEng3(24, 2, 12, HostArea2);
        end;
        3: begin
          SetuNum4 := GetTermEng3(24, 3, 12, HostArea3);
        end;
        4: begin
          SetuNum4 := GetTermEng3(24, 4, 12, HostArea4);
        end;
        5: begin
          ToggleOnOff(24, 5, FidoFlag13);
        end;
        6: begin
          ToggleOnOff(24, 6, FidoFlag14);
        end;
        7: begin
          ToggleOnOff(24, 7, HostFlag32);
        end;
        8: begin
          SetuNum4 := GetTermEng3(24, 8, 5, CallArea);
        end;
        9: begin
          SetuNum4 := DrawWinPick3(24, 9, SetuFlag10, SetuFlag11, 1, 3, HostFlag31);
          WinPFlag17 := HostFlag31;
        end;
        10: begin
          SetuNum4 := DrawWinPick4(24, 10, SetuFlag10, SetuFlag11, 5, 65535, CostNumValue);
        end;
        11: begin
          SetuNum4 := DrawWinPick7(24, 11, SetuFlag10, SetuFlag11, 8, 99999999, HostTotalValue);
        end;
        12: begin
          SetuNum4 := DrawWinPick7(24, 12, SetuFlag10, SetuFlag11, 8, 99999999, HostTotal2Value);
        end;
        13: begin
          CallNum := ShowDialogs2('Select costfile', HostArea2, HostArea3, HostArea4, 0, 1);
          if CallNum>0 then begin
            if Slot69[CallNum].v<>0 then begin
              RunCostEdit2(CallNumValue);
            end else begin
              ShowErrorMessage('No costfile defined', 1);
            end;
          end;
        end;
        14: begin
          CallNum := ShowDialogs2('Select costfile', HostArea2, HostArea3, HostArea4, 0, 1);
          if CallNum>0 then begin
            if TermUtilFindFile(HostBuf2Buffer[CallNum])<>0 then begin
              if ReportDialogsEditor(UtilFlag13View+HostBuf2Buffer[CallNum])<>0 then begin
              end;
            end else begin
              if ReportDialogsEditor(ProgFlagView+HostBuf2Buffer[CallNum])<>0 then begin
              end;
            end;
          end;
        end;
        15: begin
          SetuNum4 := GetTermEng3(24, 15, 5, HostArea5);
        end;
        16: begin
          SetuNum4 := DrawWinPick6(24, 16, SetuFlag10, SetuFlag11, 6, 999999, HostTotal3Value);
        end;
        17: begin
          ImpoFlag8Text := '0';
          LastKey := ShowTermUtil2(ImpoFlag8Text, 'How much would you pay for 1000 '+HostArea5, 60, ConfBufView);
          if LastKey<>65535 then begin
            CallTotal3 := LeadingNumber(ImpoFlag8Text);
            if CallTotal3<>0 then begin
              HostTotal3 := 1000000 div CallTotal3;
              WriteAt(24, 16, LongStr(HostTotal3)+'     ');
            end;
          end;
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;
end.
