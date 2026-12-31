{ Host mode setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostCfg;
interface
uses Imports;
procedure UpdateHostCfg(var Arg9; var Arg10);
procedure UpdateHostCfg2;
implementation

procedure UpdateHostCfg(var Arg9; var Arg10);

  procedure UpdateHostCfg3;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea31, UserArea32, 3, 0, HostArea11, ' Colors ');
    UserArea95 := UserArea32;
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
    WriteAt(31, 2, DgroArea148+RepeatChar(FrameBlanks, 14)+DgroArea149);
    WriteAt(31, 3, 'Terminating call');
    WriteAt(31, 4, 'INFORMATION');
    WriteAt(31, 5, ' Alt-Z for Help        '+UserArea12+' COM1:  2400ú8N1 FDX '+UserArea12);
    WriteAt(31, 6, 'DSRDTR CD rdsd ctsrtsri'+UserArea12+' COM1:  2400ú8N1 FDX '+UserArea12);
    WriteAt(31, 7, DgroArea145+RepeatChar(ord(ProtArea), 20)+DgroArea146);
    WriteAt(31, 8, RepeatChar(ord(ProtArea), 28));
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
      ColourRect(31, 2, 46, 2, ord(ProtArea11));
      ColourRect(31, 3, 46, 3, ord(ProtArea12));
      ColourRect(31, 4, 41, 4, ord(ScrArea13));
      ColourRect(31, 5, 76, 6, ord(EngArea48));
      ColourRect(41, 6, 44, 6, ProtArea13);
      ColourRect(31, 7, 52, 7, ord(UserArea31));
      ColourRect(31, 8, 58, 8, ord(ProtArea14));
      ColourRect(31, 9, 44, 9, ord(HostArea11));
      ColourRect(31, 10, 47, 10, ord(UserArea32));
      ColourRect(31, 11, 43, 11, ord(UserArea33));
      ColourRect(31, 12, 49, 12, ord(UserArea32));
      PutCellAttr(31, 12, ModeArea39);
      ColourRect(31, 13, 43, 13, SetuArea20);
      ColourRect(31, 14, 47, 14, ord(UserArea34));
      ColourRect(31, 15, 44, 15, ord(ProtArea15));
      ColourRect(31, 16, 44, 16, ord(ProtArea16));
      ColourRect(31, 17, 44, 17, ProtArea17);
      ColourRect(31, 18, 47, 19, ord(ProtArea18));
      ColourRect(44, 19, 47, 19, ord(ProtArea19));
      ColourRect(31, 20, 48, 20, ord(ProtArea20));
      ColourRect(31, 21, 48, 21, ord(ProtArea21));
      SetHelpTopic('SCRCOLOR.HLP', '^hColors^n');                     { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      FormatHelpListFiles(2);
      LastKey := PickItem(1, 21, HostArea46, ord(UserArea34), 1, 24, 1);
      if LastKey=13 then begin
        byte(Arg10) := 0;
        word(Arg9) := 27;
        case HostArea46 of
          1: begin
            UpdateWindows;
            { Save the screen for the dialogue. }
            OpenWindow(CentreCol-37, 2, char(CentreCol-7), char(17), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Choose color palette ');
            for FileArea14 := chr(1) to chr(6) do begin
              WriteColourAt(2, ord(FileArea14), UserArea32, 'Color '+LongStr(word(ord(FileArea14))));
              PutCellAttr(8, ord(FileArea14), ModeArea39);
              CnstArea3View[ord(FileArea14)] := char(ord(FileArea14)+48);
            end;
            UserArea95 := UserArea32;
            WriteAt(2, 7, 'LCD/composite/black & white');
            WriteAt(2, 8, 'Monochrome');
            WriteAt(2, 9, 'Flashy');
            WriteAt(2, 10, 'Purple');
            ColourRect(2, 7, 2, 10, ord(ModeArea39));
            ModeArea28 := 76;
            HostArea8 := 77;
            ModeArea29 := 70;
            ModeArea30 := 80;
            for CallArea4 := 1 to 3 do begin
              { Display the text with its screen attribute. }
              WriteColourAt(2, CallArea4+10, UserArea32, 'Intense '+LongStr(CallArea4));
              PutCellAttr(CallArea4+1, CallArea4+10, ModeArea39);
            end;
            HostArea9 := 73;
            HostArea10 := 78;
            ModeArea31 := 84;
            WriteColourAt(2, 14, UserArea32, 'Blind palette');
            PutCellAttr(2, 14, ModeArea39);
            ModeArea32 := 66;
            SetHelpTopic('SCRCOLOR.HLP', '^hPalette^n');
            UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
            FormatHelpListFiles(3);
            { Check the keyboard input. }
            LastKey := PickItem(1, 14, HostArea47, ord(UserArea34), 1, 0, 1);
            if LastKey=13 then begin
              if (StarArea11=1) and (HostArea47 in [2..6, 9..13]) then begin
                ShowDialogsConfiguration;
              end else begin
                ProtoMsgUpdateProtoMsg28(HostArea47);
              end;
            end;
            WindowsCallDos6(HostArea24);
            CloseWindow;
            UpdateWindows2;
            if LastKey=27 then begin                                  { Check the keyboard input. }
              LastKey := 0;
            end else begin
              LastKey := 27;
            end;
            FormatHelpListFiles(2);
          end;
          2: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea11);
          end;
          3: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea12);
          end;
          4: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ScrArea13);
          end;
          5: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), EngArea48);
          end;
          6: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea13);
          end;
          7: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), UserArea31);
          end;
          8: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea14);
          end;
          9: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), HostArea11);
          end;
          10: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), UserArea32);
          end;
          11: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), UserArea33);
          end;
          12: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ModeArea39);
          end;
          13: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), SetuArea20);
          end;
          14: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), UserArea34);
          end;
          15: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea15);
          end;
          16: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea16);
          end;
          17: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea17);
          end;
          18: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea18);
          end;
          19: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea19);
          end;
          20: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea20);
          end;
          21: begin
            SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), ProtArea21);
          end;
        end;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    EngArea35 := '^'+LongStr(word(ProtArea13));
    EngArea36 := '^'+LongStr(word(ord(EngArea48)));
    DgroArea138 := UserArea32;
    DgroArea139 := UserArea33;
    DgroArea140 := ModeArea39;
    DgroArea141 := UserArea31;
    DgroArea142 := HostArea11;
    DgroArea143 := UserArea34;
  end;


  procedure UpdateHostCfg4;
  var
    Temp: TByteArray116;
    Value: byte;
    Value2: byte;
    Value3: byte;
    Value4: byte;
    Value5: byte;
    Temp2: TItems absolute Value4;
    Temp3: TItems absolute Value3;
    Temp4: TItems absolute Value2;

    function GetHostCfg: boolean;

    begin
      GetHostCfg := false;
      FindFirst(SetuArea96+'SCANMODE.EXE', 32, PbSeArea409);          { Start the directory search. }
      if DosStatus<>0 then begin
        TermKeysUpdateTermKeys19('Need '+SetuArea96+'SCANMODE.EXE', 1);
      end else begin
        assign(PbFiArea18, 'RUNSCAN.BAT');
        rewrite(PbFiArea18);
        writeln(PbFiArea18, 'SET MODEINFO='+StarArea15);
        writeln(PbFiArea18, SetuArea96+'SCANMODE');
        writeln(PbFiArea18, 'SET MODEINFO=');
        close(PbFiArea18);
        if ioresult<>0 then begin                                     { Check the file operation. }
          TermKeysUpdateTransfer(3);
        end else begin
          GetHostCfg := RunExternalProgram('', GetEnv('COMSPEC')+'/E:1024 /C RUNSCAN.BAT', 1, 1, 1);
        end;
        erase(PbFiArea18View);
        NodeArea7 := ioresult;
      end;
    end;


    procedure UpdateHostCfg5(Arg12: TStr40; Arg13: byte; Arg14: byte; Arg15: byte);
    var
      Temp5: TByteArray1;
      Value6: byte absolute Temp5;

    begin
      { Save the screen for the dialogue. }
      OpenWindow(52, 2, char(70), char(Value5+3), UserArea31, UserArea32, 3, 1, HostArea11, Arg12);
      for CallArea4 := 1 to Value5 do begin
        WriteAt(2, ord(CallArea4Ch), 'Mode '+VideHelpGetVideHelp3(Temp2[CallArea4].a)+' '+NumberField(word(
  Temp3[CallArea4].a), 4)+
    'x'+LongStr(word(Temp4[CallArea4].a)));
      end;
      Value6 := 1;
      LastKey := PickItem(1, Value5, Value6, ord(UserArea34), 1, 0, 0);
      if LastKey=13 then begin
        if Arg15<>0 then begin
          CnstArea37View[Arg13] := 'VGA '+NumberField(word(Temp3[Value6].a), 4)+'x'+LongStr(word(Temp4[Value6].a));
        end;
        CnstArea29View[Arg14] := Temp2[Value6].a;
        CnstArea29View[Arg14+1] := 0;
        CnstArea29View[Arg14+1+1] := 0;
        CnstArea29View[Arg14+3] := 0;
      end;
      CloseWindow;
    end;


  begin
    TermKeysUpdateTermKeys20('SCANMODE accesses your hardware directly, reboot if needed', 50, 1);
    if (TaskArea>0) and not ConfirmChoice('DANGER, running under multitasker, try anyway ?', 0, 0) then begin
      exit;
    end;
    FindFirst('MODEINFO.DAT', 32, PbSeArea409);                       { Start the directory search. }
    if (DosStatus<>0) or (NodeArea13<=1) then begin
      GetHostCfg;
    end else if ConfirmChoice('MODEINFO.DAT allready found, run SCANMODE again ?', 0, 0) then begin
      GetHostCfg;
    end;
    FindFirst('MODEINFO.DAT', 32, PbSeArea409);
    if (DosStatus<>0) or (NodeArea13<=1) then begin
      TermKeysUpdateTermKeys19('No MODEINFO.DAT file', 1);
    end else begin
      assign(ImpoArea12, 'MODEINFO.DAT');                             { Associate the file with its DOS name. }
      reset(ImpoArea12, 1);
      seek(ImpoArea12, 1);
      Value5 := 1;
      fillchar(Value4, 120, 0);
      Value4 := 3;
      Value3 := 80;
      Value2 := 25;
      while not eof(ImpoArea12) and (Value5<20) do begin
        inc(Value5);
        blockread(ImpoArea12, Temp2[Value5].a, 6);                    { Read the next block. }
      end;
      close(ImpoArea12);
      UpdateHostCfg5(' Start ', 1, 1, 1);
      UpdateHostCfg5(' Other ', 2, 5, 1);
      UpdateHostCfg5(' Exit ', 3, 9, 1);
      UpdateHostCfg5(' 132x25 ', 3, 13, 0);
      for SetuArea12 := 0 to 3 do begin
        WriteColourAt(23, SetuArea12+12, UserArea33, PadRight(CnstArea37View[SetuArea12+1], 20));
        for CallArea4 := 1 to 4 do begin
          if CnstArea29View[SetuArea12*4+CallArea4]<>0 then begin
            WriteAt(CallArea4*5+52, SetuArea12+12, VideHelpGetVideHelp2(CnstArea29View[SetuArea12*4+CallArea4]));
          end;
        end;
      end;
    end;
  end;


  function GetHostCfg2(Arg16: byte): TStr4;

  begin
    case Arg16 of
      0: begin
        GetHostCfg2 := 'Off ';
      end;
      1: begin
        GetHostCfg2 := 'Fast';
      end;
    else
      GetHostCfg2 := 'Slow';
    end;
  end;


  function GetHostCfg3(Arg16: byte): TStr6;

  begin
    case Arg16 of
      0: begin
        GetHostCfg3 := 'Auto  ';
      end;
      1: begin
        GetHostCfg3 := '25    ';
      end;
      2: begin
        GetHostCfg3 := '30    ';
      end;
      3: begin
        GetHostCfg3 := '43/50 ';
      end;
      4: begin
        GetHostCfg3 := 'Custom';
      end;
    end;
  end;


  function GetHostCfg4(Arg16: byte): TStr10;

  begin
    case Arg16 of
      0: begin
        GetHostCfg4 := 'Yes       ';
      end;
      1: begin
        GetHostCfg4 := 'Only menus';
      end;
      2: begin
        GetHostCfg4 := 'No        ';
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+39), char(22), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Screen and colors ');
  UserArea95 := UserArea31;
  ProcessWindows(21, 1, 21, 20, ord(UserArea12));
  WriteAt(21, 0, UserArea8);
  WriteAt(21, 21, UserArea9);
  UserArea95 := UserArea32;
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
  TermKeysUpdateTermKeys16(2, 12, 'M', UserArea13+ProtArea+'Start  mode');
  TermKeysUpdateTermKeys16(2, 13, 'O', UserArea13+ProtArea+'Other  mode');
  TermKeysUpdateTermKeys16(2, 14, 'T', UserArea13+ProtArea+'Exit   mode');
  TermKeysUpdateTermKeys16(2, 15, 'X', DgroArea147+ProtArea+'132x25 mode');
  TermKeysUpdateTermKeys16(2, 16, 'B', 'Big phonebook');
  TermKeysUpdateTermKeys16(2, 17, 'F', 'Force CP-850');
  TermKeysUpdateTermKeys16(2, 18, 'I', 'Find textmodes');
  TermKeysUpdateTermKeys16(2, 19, 'U', 'Use intensity');
  TermKeysUpdateTermKeys16(2, 20, 'Y', 'Only low ASCII');
  for CallArea4 := 0 to 3 do begin
    WriteAt(23, CallArea4+12, '                       Registers:');
  end;
  UserArea95 := UserArea33;
  WriteAt(30, 2, LongStr(word(HostArea13)));
  WriteAt(40, 2, LongStr(word(HostArea12)));
  WriteAt(23, 3, OnOff(HostArea14));
  WriteAt(23, 4, GetHostCfg2(HostArea15));
  WriteAt(23, 5, GetHostCfg4(HostArea16));
  WriteAt(23, 6, OnOff(HostArea17));
  WriteAt(23, 7, LongStr(EngArea49));
  WriteAt(50, 7, HostArea19);
  WriteAt(23, 8, OnOff(boolean(HostArea18)));
  WriteAt(23, 9, OnOff(boolean(HostArea20)));
  WriteAt(23, 10, OnOff(boolean(HostArea21)));
  WriteAt(23, 11, GetHostCfg3(HostArea22));
  for SetuArea12 := 0 to 3 do begin
    WriteAt(23, SetuArea12+12, CnstArea37View[SetuArea12+1]);
    for CallArea4 := 1 to 4 do begin
      if CnstArea29View[SetuArea12*4+CallArea4]<>0 then begin
        WriteAt(CallArea4*5+52, SetuArea12+12, VideHelpGetVideHelp2(CnstArea29View[SetuArea12*4+CallArea4]));
      end;
    end;
  end;
  WriteAt(23, 16, OnOff(boolean(UserArea35)));
  WriteAt(23, 17, OnOff(boolean(HostArea23)));
  WriteAt(23, 19, OnOff(boolean(HostArea24)));
  WriteAt(23, 20, OnOff(boolean(HostArea25)));
  repeat
    PbFiArea2 := 'CAWEDSKHGLRMOTXBFIUY';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('SCRCOLOR.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(1);
    LastKey := PickItem(1, 20, HostArea45, ord(UserArea34), 1, 20, 1);
    if LastKey=13 then begin
      case HostArea45 of
        1: begin
          UpdateHostCfg3;
        end;
        2: begin
          if StarArea11=1 then begin
            ShowDialogsConfiguration;
          end else begin
            WinPArea9 := false;
            SetuArea12 := DrawWinPick3(30, 2, ord(UserArea33), SetuArea20, 2, 14, HostArea13);
            if SetuArea12=13 then begin
              SetuArea12 := DrawWinPick3(40, 2, ord(UserArea33), SetuArea20, 2, 14, HostArea12);
            end;
            WinPArea9 := true;
          end;
        end;
        3: begin
          if StarArea11<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            ToggleOnOff(23, 3, HostArea14);
            EngArea4 := HostArea14;
          end;
        end;
        4: begin
          if StarArea11<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            inc(HostArea15);
            if HostArea15>2 then begin
              HostArea15 := 0;
            end;
            { Display the text with its screen attribute. }
            WriteColourAt(23, 4, UserArea33, GetHostCfg2(HostArea15));
            DialArea4 := HostArea15<>0;
            if HostArea15=2 then begin
              HostArea3 := 4;
            end else begin
              HostArea3 := 1;
            end;
          end;
        end;
        5: begin
          inc(HostArea16);
          if HostArea16>2 then begin
            HostArea16 := 0;
          end;
          WriteAt(23, 5, GetHostCfg4(HostArea16));
          StartupUpdateStartup7;
        end;
        6: begin
          FidoArea9 := true;
          if not HostArea17 and (TaskArea=2) then begin
            FidoArea9 := ConfirmChoice('Not advised under OS/2, use anyway', 0, 0);
          end;
          if FidoArea9 then begin
            ToggleOnOff(23, 6, HostArea17);
          end;
          OpCrArea12 := HostArea17;
        end;
        7: begin
          SetuArea12 := DrawWinPick4(23, 7, ord(UserArea33), SetuArea20, 5, 65535, EngArea49);
          if SetuArea12<>27 then begin
            GetTermEng3(50, 7, 25, HostArea19);
          end;
        end;
        8: begin
          ToggleOnOff(23, 8, HostArea18);
        end;
        9: begin
          ToggleOnOff(23, 9, HostArea20);
        end;
        10: begin
          ToggleOnOff(23, 10, HostArea21);
        end;
        11: begin
          inc(HostArea22);
          if HostArea22>4 then begin
            HostArea22 := 0;
          end;
          WriteAt(23, 11, GetHostCfg3(HostArea22));
        end;
        12..15: begin
          GetTermEng3(23, HostArea45, 20, CnstArea37View[HostArea45-11]);
          if LastKey=13 then begin                                    { Check the keyboard input. }
            UserArea6 := 1;
            WinPArea9 := false;
            LastKey := 13;
            for CallArea4 := 1 to 4 do begin
              if LastKey=13 then begin
                PbFiArea := word((HostArea45-12)*4)+CallArea4;
                PbFiArea2 := VideHelpGetVideHelp2(CnstArea29View[PbFiArea]);
                LastKey := WinPickGetWinPick22(CallArea4*5+52, HostArea45, UserArea33, char(SetuArea20), 4, PbFiArea2,
  FileArea9);
                CnstArea29View[PbFiArea] := UppercaseVideHelp(PbFiArea2);
                if CnstArea29View[PbFiArea]=0 then begin
                  WriteAt(CallArea4*5+52, HostArea45, '    ');
                end else begin
                  WriteAt(CallArea4*5+52, HostArea45, VideHelpGetVideHelp2(CnstArea29View[PbFiArea]));
                end;
              end;
            end;
            UserArea6 := 0;
            WinPArea9 := true;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
        16: begin
          ToggleOnOff(23, 16, UserArea35);
        end;
        17: begin
          ToggleOnOff(23, 17, HostArea23);
          if HostArea23<>0 then begin
            WindowsUpdateWindows47(850);
          end else begin
            WindowsUpdateWindows47(865);
          end;
        end;
        18: begin
          UpdateHostCfg4;
        end;
        19: begin
          ToggleOnOff(23, 19, HostArea24);
          WindowsCallDos6(HostArea24);
        end;
        20: begin
          ToggleOnOff(23, 20, HostArea25);
          if HostArea25<>0 then begin
            ProtArea23 := chr(32);
            CallArea16 := chr(45);
            FileArea22 := chr(42);
            WindowsUpdateWindows47(100);
          end else begin
            ProtArea23 := chr(177);
            CallArea16 := chr(196);
            FileArea22 := chr(254);
            WindowsUpdateWindows48;
            if HostArea23<>0 then begin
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


procedure UpdateHostCfg2;

  procedure HostCfgUpdateSetup;

  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 6, char(CentreCol+38), char(16), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Keyword defaults ');
    UserArea95 := UserArea31;
    for CallArea4 := 1 to 9 do begin
      WriteAt(37, ord(CallArea4Ch), UserArea12);
    end;
    WriteAt(37, 0, UserArea8);
    WriteAt(37, 10, UserArea9);
    UserArea95 := UserArea32;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'Start costs       @START');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'Connect costs     @CONNECT');
    TermKeysUpdateTermKeys16(2, 3, 'M', 'Minimum charge    @MINIMUM');
    TermKeysUpdateTermKeys16(2, 4, 'A', 'Maximum           @MAXIMUM');
    TermKeysUpdateTermKeys16(2, 5, 'O', 'Connect seconds   @CONNECTSEC');
    TermKeysUpdateTermKeys16(2, 6, 'H', 'Charge second     @CHARGESECOND');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Start at once     @STARTATONCE');
    TermKeysUpdateTermKeys16(2, 8, 'P', 'Pay by period     @PAYBYPERIOD');
    TermKeysUpdateTermKeys16(2, 9, 'D', 'Discount rate     @DISCOUNT');
    UserArea95 := UserArea33;
    WriteAt(39, 1, StrUtilDeleteText4(HostArea38));
    WriteAt(39, 2, StrUtilDeleteText4(PbSeArea376));
    WriteAt(39, 3, StrUtilDeleteText4(HostArea39));
    WriteAt(39, 4, StrUtilDeleteText4(DialArea49));
    WriteAt(39, 5, LongStr(word(HostArea40)));
    WriteAt(39, 6, LongStr(HostArea41));
    WriteAt(39, 7, OnOff(HostArea42));
    WriteAt(39, 8, LongStr(PbSeArea377));
    WriteAt(39, 9, LongStr(word(HostArea43)));
    repeat
      PbFiArea2 := 'SCMAOHTPD';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      FormatHelpListFiles(34);
      SetHelpTopic('COSTMANA.HLP', '');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(1, 9, HostArea51, ord(UserArea34), 1, 36, 1);
      if LastKey=13 then begin
        case HostArea51 of
          1: begin
            SetuArea12 := DrawWinPick7(39, 1, ord(UserArea33), SetuArea20, 8, pointer(99999999), HostArea38);
          end;
          2: begin
            SetuArea12 := DrawWinPick7(39, 2, ord(UserArea33), SetuArea20, 8, pointer(99999999), PbSeArea376);
          end;
          3: begin
            SetuArea12 := DrawWinPick7(39, 3, ord(UserArea33), SetuArea20, 8, pointer(99999999), HostArea39);
          end;
          4: begin
            SetuArea12 := DrawWinPick7(39, 4, ord(UserArea33), SetuArea20, 8, pointer(99999999), DialArea49);
          end;
          5: begin
            SetuArea12 := DrawWinPick3(39, 5, ord(UserArea33), SetuArea20, 3, 200, HostArea40);
          end;
          6: begin
            SetuArea12 := DrawWinPick4(39, 6, ord(UserArea33), SetuArea20, 4, 9999, HostArea41);
          end;
          7: begin
            ToggleOnOff(39, 7, HostArea42);
          end;
          8: begin
            SetuArea12 := DrawWinPick4(39, 8, ord(UserArea33), SetuArea20, 5, 65535, PbSeArea377);
          end;
          9: begin
            SetuArea12 := DrawWinPick3(39, 9, ord(UserArea33), SetuArea20, 3, 100, HostArea43);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    CloseWindow;
    UpdateWindows2;
  end;


begin
  OpenWindow(CentreCol-30, 3, char(CentreCol+30), char(21), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Cost management ');
  UserArea95 := UserArea31;
  for CallArea4 := 1 to 17 do begin
    WriteAt(22, ord(CallArea4Ch), UserArea12);
  end;
  WriteAt(22, 0, UserArea8);
  WriteAt(22, 18, UserArea9);
  UserArea95 := UserArea32;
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
  UserArea95 := UserArea33;
  WriteAt(24, 1, OnOff(boolean(PbSeArea373)));
  WriteAt(24, 2, PbSeArea374);
  WriteAt(24, 3, HostArea31);
  WriteAt(24, 4, HostArea32);
  WriteAt(24, 5, CallArea17);
  WriteAt(24, 6, LongStr(word(PbSeArea375)));
  WriteAt(24, 9, OnOff(boolean(FaxCArea26)));
  WriteAt(24, 10, OnOff(boolean(FidoArea20)));
  WriteAt(24, 11, OnOff(boolean(HostArea33)));
  WriteAt(24, 12, OnOff(boolean(HostArea34)));
  WriteAt(24, 13, StrUtilDeleteText4(HostArea35));
  WriteAt(24, 14, HostArea36);
  WriteAt(24, 15, LongStr(HostArea37));
  repeat
    PbFiArea2 := 'C123UDOISHWFXRYLK';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    FormatHelpListFiles(33);
    SetHelpTopic('COSTMANA.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 17, HostArea50, ord(UserArea34), 1, 21, 1);
    if LastKey=13 then begin
      case HostArea50 of
        1: begin
          ToggleOnOff(24, 1, PbSeArea373);
        end;
        2: begin
          SetuArea12 := GetTermEng3(24, 2, 12, PbSeArea374);
        end;
        3: begin
          SetuArea12 := GetTermEng3(24, 3, 12, HostArea31);
        end;
        4: begin
          SetuArea12 := GetTermEng3(24, 4, 12, HostArea32);
        end;
        5: begin
          SetuArea12 := GetTermEng3(24, 5, 5, CallArea17);
        end;
        6: begin
          SetuArea12 := DrawWinPick3(24, 6, ord(UserArea33), SetuArea20, 1, 4, PbSeArea375);
          WinPArea17 := PbSeArea375;
        end;
        7, 8: begin
          CallArea4 := ord(ShowDialogs2('Select costfile', PbSeArea374, HostArea31, HostArea32, 0, 1));
          if CallArea4>0 then begin
            if HostArea50=7 then begin
              if CnstArea67View[CallArea4].a<>0 then begin
                CostEditUpdateCostEdit19(ord(CallArea4Ch));
              end else begin
                TermKeysUpdateTermKeys19('No costfile defined', 1);
              end;
            end else begin
              if not TermKeysFindTermKeys(CnstArea67View2[CallArea4]) then begin
                { Associate the file with its DOS name. }
                assign(PbFiArea18, SetuArea96+CnstArea67View2[CallArea4]);
                CostEditWriteTime(PbFiArea18Value);
              end;
              if ReportDialogsEditor(SetuArea96+CnstArea67View2[CallArea4]) then begin
              end;
            end;
          end;
        end;
        9: begin
          ToggleOnOff(24, 9, FaxCArea26);
        end;
        10: begin
          ToggleOnOff(24, 10, FidoArea20);
        end;
        11: begin
          ToggleOnOff(24, 11, HostArea33);
        end;
        12: begin
          ToggleOnOff(24, 12, HostArea34);
        end;
        13: begin
          SetuArea12 := DrawWinPick7(24, 13, ord(UserArea33), SetuArea20, 8, pointer(99999999), HostArea35);
        end;
        14: begin
          SetuArea12 := GetTermEng3(24, 14, 5, HostArea36);
        end;
        15: begin
          SetuArea12 := DrawWinPick6(24, 15, ord(UserArea33), SetuArea20, 6, pointer(999999), HostArea37);
        end;
        16: begin
          PbFiArea2 := '0';
          { Check the keyboard input. }
          LastKey := TermKeysGetTermKeys30(PbFiArea2, 'How much would you pay for 1000 '+HostArea36, 60, WinPArea);
          if LastKey<>65535 then begin
            CallArea5 := LeadingNumber(PbFiArea2);
            if pointer(CallArea5)<>nil then begin
              HostArea37 := 1000000 div CallArea5;
              WriteAt(24, 15, LongStr(HostArea37)+'     ');
            end;
          end;
        end;
        17: begin
          HostCfgUpdateSetup;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;

end.
