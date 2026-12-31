{ Terminal setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit TermCfg;
interface
uses Imports;
procedure TermCfgUpdateTermCfg5;
procedure TermCfgUpdateTermCfg6;
procedure TermCfgClearSelect;
implementation

{ Fill the buffer at PbSeArea409. }
procedure TermCfgUpdateTermCfg5;

  { Dispatch on Arg12. }
  function GetTermCfg(Arg12: byte): TStr10;

  begin
    case Arg12 of
      0: begin
        GetTermCfg := 'VT-100';
      end;
      1: begin
        GetTermCfg := 'VT-101';
      end;
      2: begin
        GetTermCfg := 'VT-102';
      end;
      3: begin
        GetTermCfg := 'VT-220';
      end;
    end;
  end;


  { Update UserArea76, CallArea4, ModeArea12 and call WinPickUpdateWinPick17. }
  procedure TermCfgUpdateSelect(var Arg12);
  var
    Value: byte;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-19, 5, char(CentreCol+19), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Select keyboard ID ');
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 16 do begin
      WriteAt(2, ord(CallArea4Ch), ProtoMsgGetProtoMsg14(CallArea4-1));
    end;
    SetHelpTopic('EMULATIO.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    Value := byte(Arg12)+1;
    LastKey := PickItem(1, 16, Value, ord(ModeArea38), 1, 0, 0);
    if LastKey=13 then begin
      byte(Arg12) := Value-1;
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Update UserArea76, CallArea4, ModeArea12 and call WinPickUpdateWinPick17. }
  procedure TermCfgUpdateSelect2(var Arg12);

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-15, 7, char(CentreCol+15), char(12), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Select terminal ID ');
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 4 do begin
      WriteAt(2, ord(CallArea4Ch), GetTermCfg(CallArea4-1));
    end;
    SetHelpTopic('EMULATIO.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    FileArea19 := char(byte(Arg12)+1);
    LastKey := PickItem(1, 4, FileArea19, ord(ModeArea38), 1, 0, 0);
    if LastKey=13 then begin
      byte(Arg12) := ord(FileArea19)-1;
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Update UserArea76, CallArea4, ModeArea12 and call WinPickUpdateWinPick17. }
  procedure TermCfgUpdateSelect3(var Arg12);
  var
    Value: byte;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-15, 7, char(CentreCol+15), char(15), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Select codepage ');
    UserArea76 := SetuArea17;
    for CallArea4 := 1 to 7 do begin
      WriteAt(2, ord(CallArea4Ch), ProtoMsgGetProtoMsg12(ProtoMsgGetProtoMsg10(ord(CallArea4Ch))));
    end;
    SetHelpTopic('EMULATIO.HLP', '');
    Value := ProtoMsgGetProtoMsg11(word(Arg12));
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 7, Value, ord(ModeArea38), 1, 0, 0);
    if LastKey=13 then begin
      word(Arg12) := ProtoMsgGetProtoMsg10(Value);
    end;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Dispatch on CfgArea9 and call OpenWindow, ProcessWindows. }
  procedure TermCfgUpdateScreen(Arg12: byte);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 10, char(CentreCol+26), char(20), UserArea26, UserArea28, 1, 1, UserArea27, '');
    UserArea76 := UserArea26;
    ProcessWindows(18, 1, 18, 9, ord(DialArea4));
    WriteAt(18, 0, ModeArea2);
    WriteAt(18, 10, 'Á');
    WriteAt(0, 0, UserArea11);
    WriteAt(18, 0, CfgArea);
    WriteAt(52, 0, SmarArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'Scroll screen');
    TermKeysUpdateTermKeys16(2, 2, 'L', 'Local echo');
    TermKeysUpdateTermKeys16(2, 3, 'A', 'Add linefeed');
    TermKeysUpdateTermKeys16(2, 4, 'T', 'Strip high');
    TermKeysUpdateTermKeys16(2, 5, 'R', 'Erase backspace');
    TermKeysUpdateTermKeys16(2, 6, 'G', 'Ignore null');
    TermKeysUpdateTermKeys16(2, 7, 'N', 'ANSI music');
    TermKeysUpdateTermKeys16(2, 8, 'C', 'Center screen');
    TermKeysUpdateTermKeys16(2, 9, 'U', 'Auto ANSI');
    with PView(@CnstArea9View[Arg12].a)^ do begin
      { Display the text with its screen attribute. }
      WriteColourAt(20, 1, SetuArea17, YesNo(boolean(FieldValue)));
      WriteAt(20, 2, YesNo(boolean(FieldValue2)));
      WriteAt(20, 3, YesNo(boolean(FieldValue3)));
      WriteAt(20, 4, YesNo(boolean(FieldValue4)));
      WriteAt(20, 5, YesNo(boolean(FieldValue5)));
      WriteAt(20, 6, YesNo(boolean(EmulArea24)));
      WriteAt(20, 7, YesNo(boolean(FieldValue6)));
      WriteAt(20, 8, YesNo(boolean(FieldValue7)));
      WriteAt(20, 9, YesNo(boolean(HostArea62View[Arg12].a)));
      repeat
        SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');           { Select help for this screen. }
        PbFiArea2 := 'SLATRGNCU';
        move(HostArea11, HostArea27, ord(PbFiArea2Ch));
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(25);
        LastKey := PickItem(1, 9, CfgArea9, ord(ModeArea38), 1, 17, 1);
        if LastKey=13 then begin
          case CfgArea9 of
            1: begin
              ToggleYesNo(20, 1, FieldValue);
            end;
            2: begin
              ToggleYesNo(20, 2, FieldValue2);
            end;
            3: begin
              ToggleYesNo(20, 3, FieldValue3);
            end;
            4: begin
              ToggleYesNo(20, 4, FieldValue4);
            end;
            5: begin
              ToggleYesNo(20, 5, FieldValue5);
            end;
            6: begin
              ToggleYesNo(20, 6, EmulArea24);
            end;
            7: begin
              ToggleYesNo(20, 7, FieldValue6);
            end;
            8: begin
              ToggleYesNo(20, 8, FieldValue7);
            end;
            9: begin
              ToggleYesNo(20, 9, HostArea62View[Arg12].a);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey=27;
    end;
    LastKey := 0;
    CloseWindow;
  end;


  { Dispatch on CfgArea10 and call OpenWindow, ProcessWindows. }
  procedure TermCfgUpdateTerminal(Arg12: byte);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 10, char(CentreCol+26), char(18), UserArea26, UserArea28, 1, 1, UserArea27, '');
    UserArea76 := UserArea26;
    ProcessWindows(18, 1, 18, 7, ord(DialArea4));
    WriteAt(18, 0, ModeArea2);
    WriteAt(18, 8, 'Á');
    WriteAt(0, 0, UserArea11);
    WriteAt(18, 0, CfgArea);
    WriteAt(52, 0, SmarArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'C', 'Code page');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Relaxed mode');
    TermKeysUpdateTermKeys16(2, 3, 'E', 'Erase backspace');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Scroll screen');
    TermKeysUpdateTermKeys16(2, 5, 'W', 'Wrap line');
    TermKeysUpdateTermKeys16(2, 6, 'A', 'Add linefeed');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Terminal ID');
    with PView2(@CnstArea9View[Arg12].a)^ do begin
      { Display the text with its screen attribute. }
      WriteColourAt(20, 1, SetuArea17, ProtoMsgGetProtoMsg12(FieldWord));
      WriteAt(20, 2, YesNo(boolean(FieldValue8)));
      WriteAt(20, 3, YesNo(boolean(FieldValue9)));
      WriteAt(20, 4, YesNo(boolean(FieldValue10)));
      WriteAt(20, 5, YesNo(boolean(FieldValue11)));
      WriteAt(20, 6, YesNo(boolean(FieldValue12)));
      WriteAt(20, 7, GetTermCfg(FieldValue13));
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');
      repeat
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(26);
        PbFiArea2 := 'CRESWAT';
        move(HostArea11, HostArea27, ord(PbFiArea2Ch));               { Copy the data to the destination. }
        LastKey := PickItem(1, 7, CfgArea10, ord(ModeArea38), 1, 17, 1);
        if LastKey=13 then begin
          case CfgArea10 of
            1: begin
              TermCfgUpdateSelect3(FieldWord);
              WriteColourAt(20, 1, SetuArea17, PadRight(ProtoMsgGetProtoMsg12(FieldWord), 30));
            end;
            2: begin
              ToggleYesNo(20, 2, FieldValue8);
            end;
            3: begin
              ToggleYesNo(20, 3, FieldValue9);
            end;
            4: begin
              ToggleYesNo(20, 4, FieldValue10);
            end;
            5: begin
              ToggleYesNo(20, 5, FieldValue11);
            end;
            6: begin
              ToggleYesNo(20, 6, FieldValue12);
            end;
            7: begin
              TermCfgUpdateSelect2(FieldValue13);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 7, SetuArea17, PadRight(GetTermCfg(FieldValue13), 10));
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
    end;
    LastKey := 0;
    CloseWindow;
  end;


  { Dispatch on CfgArea11 and call OpenWindow, ProcessWindows. }
  procedure TermCfgUpdateTerminal2(Arg12: byte);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 10, char(CentreCol+26), char(21), UserArea26, UserArea28, 1, 1, UserArea27, '');
    UserArea76 := UserArea26;
    ProcessWindows(18, 1, 18, 10, ord(DialArea4));
    WriteAt(18, 0, ModeArea2);
    WriteAt(18, 11, 'Á');
    WriteAt(0, 0, UserArea11);
    WriteAt(18, 0, CfgArea);
    WriteAt(52, 0, SmarArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'C', 'Code page');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Relaxed mode');
    TermKeysUpdateTermKeys16(2, 3, 'E', 'Erase backspace');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Scroll screen');
    TermKeysUpdateTermKeys16(2, 5, 'W', 'Wrap line');
    TermKeysUpdateTermKeys16(2, 6, 'A', 'Add linefeed');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Terminal ID');
    TermKeysUpdateTermKeys16(2, 8, 'K', 'Keyboard ID');
    TermKeysUpdateTermKeys16(2, 9, 'V', 'VT print file');
    TermKeysUpdateTermKeys16(2, 10, 'L', 'Lock keyboard');
    with PView3(@CnstArea9View[Arg12].a)^ do begin
      { Display the text with its screen attribute. }
      WriteColourAt(20, 1, SetuArea17, ProtoMsgGetProtoMsg12(FieldWord2));
      WriteAt(20, 2, YesNo(boolean(FieldValue14)));
      WriteAt(20, 3, YesNo(boolean(FieldValue15)));
      WriteAt(20, 4, YesNo(boolean(FieldValue16)));
      WriteAt(20, 5, YesNo(boolean(FieldValue17)));
      WriteAt(20, 6, YesNo(boolean(FieldValue18)));
      WriteAt(20, 7, GetTermCfg(FieldValue19));
      WriteAt(20, 8, ProtoMsgGetProtoMsg14(FieldValue20));
      WriteAt(20, 9, CfgArea5);
      WriteAt(20, 10, YesNo(boolean(FieldValue21)));
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');             { Select help for this screen. }
      repeat
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(27);
        PbFiArea2 := 'CRESWATKVL';
        move(HostArea11, HostArea27, ord(PbFiArea2Ch));
        LastKey := PickItem(1, 10, CfgArea11, ord(ModeArea38), 1, 17, 1);
        if LastKey=13 then begin
          case CfgArea11 of
            1: begin
              TermCfgUpdateSelect3(FieldWord2);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 1, SetuArea17, PadRight(ProtoMsgGetProtoMsg12(FieldWord2), 30));
            end;
            2: begin
              ToggleYesNo(20, 2, FieldValue14);
            end;
            3: begin
              ToggleYesNo(20, 3, FieldValue15);
            end;
            4: begin
              ToggleYesNo(20, 4, FieldValue16);
            end;
            5: begin
              ToggleYesNo(20, 5, FieldValue17);
            end;
            6: begin
              ToggleYesNo(20, 6, FieldValue18);
            end;
            7: begin
              TermCfgUpdateSelect2(FieldValue19);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 7, SetuArea17, PadRight(GetTermCfg(FieldValue19), 10));
            end;
            8: begin
              TermCfgUpdateSelect(FieldValue20);
              WriteColourAt(20, 8, SetuArea17, PadRight(ProtoMsgGetProtoMsg14(FieldValue20), 30));
            end;
            9: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                LastKey := GetTermEng3(20, 9, 30, CfgArea5);          { Check the keyboard input. }
              end;
            end;
            10: begin
              ToggleYesNo(20, 10, FieldValue21);
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
    end;
    LastKey := 0;                                                     { Check the keyboard input. }
    CloseWindow;
  end;


  { Dispatch on CfgArea8 and call WinPickUpdateWinPick17, OpenWindow. }
  procedure TermCfgUpdateTermCfg3(Arg12: byte);

    { Dispatch on Arg13 and call WinPickUpdateWinPick17, OpenWindow. }
    function TermCfgGetTerminal(Arg13: byte): TStr10;

    begin
      case Arg13 of
        0: begin
          TermCfgGetTerminal := 'No change';
        end;
        1: begin
          TermCfgGetTerminal := 'Turn On  ';
        end;
        2: begin
          TermCfgGetTerminal := 'Turn Off ';
        end;
      end;
    end;


  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 2, char(CentreCol+26), char(10), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Terminal setup '+LongStr(word(Arg12))+
    ' ');
    UserArea76 := UserArea26;
    ProcessWindows(18, 1, 18, 7, ord(DialArea4));
    WriteAt(18, 0, ModeArea2);
    WriteAt(18, 8, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'E', 'Emulation');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'Comment');
    TermKeysUpdateTermKeys16(2, 3, 'K', 'Keyboard file');
    WriteAt(28, 3, '.KBD');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Statusline');
    TermKeysUpdateTermKeys16(2, 5, 'D', 'Default color');
    TermKeysUpdateTermKeys16(2, 6, 'N', 'Numlock');
    TermKeysUpdateTermKeys16(2, 7, 'O', 'Options');
    with PView4(@CnstArea9View[Arg12].a)^ do begin
      { Display the text with its screen attribute. }
      WriteColourAt(20, 1, SetuArea17, copy(DialogsGetTerminal(FieldValue22, 0), 1, 12));
      WriteAt(20, 2, FieldText);
      WriteAt(20, 3, FieldText2);
      WriteAt(20, 4, YesNo(boolean(FieldValue23)));
      WriteAt(20, 6, TermCfgGetTerminal(HostArea63View[Arg12].a));
      WriteColourAt(20, 5, char(FieldValue24), FileArea29);
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');
      repeat
        PbFiArea2 := 'ECKSDNO';
        move(HostArea11, HostArea27, ord(PbFiArea2Ch));
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(24);
        ModeArea := 1;
        ModeArea35 := 339;
        { Check the keyboard input. }
        LastKey := PickItem(1, 7, CfgArea8, ord(ModeArea38), 1, 17, 1);
        if (LastKey=13) or (CfgArea8=3) and (LastKey=339) then begin
          case CfgArea8 of
            1: begin
              ModemEdUpdateModemEd26(FieldValue22);
              WriteColourAt(20, 1, SetuArea17, copy(DialogsGetTerminal(FieldValue22, 0), 1, 12));
            end;
            2: begin
              UserArea12 := GetTermEng3(20, 2, 10, FieldData);
            end;
            3: begin
              if LastKey=339 then begin                               { Check the keyboard input. }
                FieldValue25 := 0;
              end else begin
                ModemEdUpdateModemEd21('Keyboards', PhonArea16, 'KBD', 0, FieldValue25);
              end;
              WriteColourAt(20, 3, SetuArea17, PadRight(FieldText2, 8));
            end;
            4: begin
              ToggleYesNo(20, 4, FieldValue23);
            end;
            5: begin
              UserArea12 := WinPickGetWinPick24(CentreCol+15, 4, ord(UserArea26), UserArea28, ord(UserArea27),
  FieldValue24);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 5, char(FieldValue24), FileArea29);
              if (FieldValue22 in [10..11]) and (FieldValue24 and 8=8) then begin
                TermKeysUpdateTermKeys19('Bold is not available with this colour', 1);
              end;
              UserArea76 := SetuArea17;
            end;
            6: begin
              inc(HostArea63View[Arg12].a);
              if HostArea63View[Arg12].a>2 then begin
                HostArea63View[Arg12].a := 0;
              end;
              { Display the text with its screen attribute. }
              WriteColourAt(20, 6, SetuArea17, TermCfgGetTerminal(HostArea63View[Arg12].a));
            end;
            7: begin
              case FieldValue22 of
                1..9, 12: begin
                  TermCfgUpdateScreen(Arg12);
                end;
                10: begin
                  TermCfgUpdateTerminal(Arg12);
                end;
                11: begin
                  TermCfgUpdateTerminal2(Arg12);
                end;
              else
                TermKeysUpdateTermKeys19('No additional settings', 1);
              end;
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey=27;
    end;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
  end;


  { Update UserArea76, ModeArea12, ModeArea and call WinPickUpdateWinPick17. }
  procedure TermCfgUpdateTermCfg4;
  var
    Temp: TByteArray1;  { temp }

    { Update UserArea76, ModeArea12, ModeArea and call WriteColourAt. }
    procedure TermCfgUpdateTerminal3;
    var
      Value2: byte;

    begin
      for Value2 := 1 to 16 do begin
        if CnstArea9View[Value2].a then begin
          WriteColourAt(1, Value2, ModeArea37, FileArea29);           { Display the text with its screen attribute. }
        end else begin
          WriteColourAt(1, Value2, ModeArea37, ' ');
        end;
        WriteColourAt(2, Value2, UserArea28, PadRight(DialogsGetTerminal(CnstArea10View[Value2].a, 0), 51)+
  CnstArea11View[Value2]);
      end;
      ColourRect(14, 1, 14, 16, ord(UserArea26));
    end;


  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(ord(ScreenCols)-66, 2, char(ord(ScreenCols)-1-1), char(19), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Setup Terminal slots ');
    TermCfgUpdateTerminal3;
    UserArea76 := UserArea26;
    WriteAt(14, 0, ModeArea2);
    WriteAt(14, 17, ModeArea3);
    WriteColourAt(23, 17, UserArea26, HostArea4+' Press SPACE to enable/disable '+HostArea3);
    ColourRect(24, 17, 54, 17, ord(UserArea27));
    repeat
      SetHelpTopic('EMULATIO.HLP', '^hDefault terminal^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      ModeArea := 1;
      ModeArea35 := 32;
      { Check the keyboard input. }
      LastKey := PickItem(1, 16, CfgArea7, ord(ModeArea38), 1, 13, 0);
      if LastKey=32 then begin
        CnstArea9View[CfgArea7].a := not CnstArea9View[CfgArea7].a;
        if CnstArea9View[CfgArea7].a then begin
          WriteColourAt(1, CfgArea7, ModeArea37, FileArea29);
        end else begin
          WriteColourAt(1, CfgArea7, ModeArea37, ' ');
        end;
      end else if LastKey=13 then begin
        TermCfgUpdateTermCfg3(CfgArea7);
        TermCfgUpdateTerminal3;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    WinPickUpdateWinPick18;
    LastKey := 0;
  end;


  { Fill the buffer at PbSeArea409. }
  procedure TermCfgOpenSetup;

  begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 14, char(CentreCol+26), char(18), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Doorway setup ');
    UserArea76 := UserArea26;
    ProcessWindows(18, 1, 18, 3, ord(DialArea4));
    WriteAt(18, 0, ModeArea2);
    WriteAt(18, 4, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'A', 'Auto Doorway');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Remote printing');
    TermKeysUpdateTermKeys16(2, 3, 'P', 'Print file');
    UserArea76 := SetuArea17;
    WriteAt(20, 1, YesNo(boolean(CfgArea2)));
    WriteAt(20, 2, YesNo(boolean(CfgArea3)));
    WriteAt(20, 3, CfgArea4);
    SetHelpTopic('EMULATIO.HLP', '^hDoorway setup^n');                { Select help for this screen. }
    FileArea19 := chr(1);
    repeat
      PbFiArea2 := 'ARP';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Allow automatic Doorway start/stop commands';
      HelpArea2 := 'Allow printing from remote printer on local printer';
      HelpArea3 := 'Redirect remote printing on PRN,LPT1,LPT2,LPT3 to here';
      LastKey := PickItem(1, 3, FileArea19, ord(ModeArea38), 1, 17, 1);
      if LastKey=13 then begin                                        { Check the keyboard input. }
        case FileArea19 of
          #1: begin
            ToggleYesNo(20, 1, CfgArea2);
          end;
          #2: begin
            ToggleYesNo(20, 2, CfgArea3);
          end;
          #3: begin
            if SetuArea10=139 then begin
              ShowDialogsConfiguration;
            end else begin
              UserArea12 := GetTermEng3(20, 3, 30, CfgArea4);
            end;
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
  OpenWindow(CentreCol-7, 12, char(CentreCol+17), char(18), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Emulation setup ');
  UserArea76 := UserArea28;
  TermKeysUpdateTermKeys16(2, 1, 'D', 'Default terminal');
  TermKeysUpdateTermKeys16(2, 2, 'S', 'Setup terminal');
  TermKeysUpdateTermKeys16(2, 3, 'E', 'Edit keyboard');
  TermKeysUpdateTermKeys16(2, 4, 'O', 'Doorway setup');
  TermKeysUpdateTermKeys16(2, 5, 'R', 'Reset all terminals');
  SetHelpTopic('EMULATIO.HLP', '');
  repeat
    HostArea27 := 68;
    ModeArea22 := 83;
    ModeArea23 := 69;
    ModeArea24 := 79;
    ModeArea25 := 82;
    FormatHelpListFiles(23);
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    { Check the keyboard input. }
    LastKey := PickItem(1, 5, CfgArea6, ord(ModeArea38), 1, 0, 1);
    if LastKey=13 then begin
      case CfgArea6 of
        1: begin
          ModemEdUpdateTerminal2(ModeArea51);
        end;
        2: begin
          TermCfgUpdateTermCfg4;
        end;
        3: begin
          PbFiArea2Ch := chr(0);
          ModemEdUpdateModemEd21('Keyboards', PhonArea16, 'KBD', 0, PbFiArea2);
          if PbFiArea2Ch<>#0 then begin
            { Start the directory search. }
            FindFirst(PhonArea16+PbFiArea2+'.KBD', 32, PbSeArea408);
            if DosStatus<>0 then begin
              if ConfirmChoice('Copy from another .KBD file ?', 0, 1) then begin
                ModemEdUpdateModemEd21('Keyboards', PhonArea16, 'KBD', 0, ImpoArea3);
                ClearLoad(ImpoArea3);
              end else begin
                fillchar(PbSeArea409, 2000, 0);
              end;
              UpdateTextEdit(PbFiArea2, 1, 0);
            end else begin
              UpdateTextEdit(PbFiArea2, 0, 1);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
        4: begin
          TermCfgOpenSetup;
        end;
        5: begin
          if ConfirmChoice('Set all your terminal settings to default and loose changes', 0, 0) and ConfirmChoice(
    'Are you sure', 0, 0) then begin
            PbServClearPbServ;
          end;
        end;
      end;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  LastKey := 0;
  CloseWindow;
end;


{ Fill the buffer at Temp2. }
procedure TermCfgUpdateTermCfg6;
var
  Value3: byte;
  Value4: byte;
  Temp2: TByteArray2346;  { temp2 }
  Temp3: TFields5 absolute Temp2;
  Temp4: TItems4 absolute Temp2;
  Temp5: TFields8 absolute Temp2;
  Temp6: TFields10 absolute Temp2;

  { Fill the buffer at Temp2. }
  procedure TermCfgClearLine(Arg14: TStr79; Arg15: TStr79; Arg12: byte);
  var
    Temp7: TStr79;  { FSearch result }
    Value5: byte absolute Temp7;

  begin
    inc(Value4);
    if Arg12<>0 then begin
      Temp7 := FSearch(Arg14+'.EXE', GetEnv('PATH'));
      if Value5=0 then begin
        Temp7 := FSearch(Arg14+'.COM', GetEnv('PATH'));
      end;
    end else begin
      Temp7 := FSearch(Arg14, GetEnv('PATH'));
    end;
    Temp3.f[Value4].a := Arg15;
    if Value5<>0 then begin
      inc(Value3);
      Temp4[Value4].a := true;
      if Value5+5>47 then begin
        Temp7 := FaxTablGetFaxTabl2(Temp7);
      end;
      Temp5.f[Value4].a := Temp7+' !E!M';
    end else begin
      Temp5.f[Value4].a := Arg14;
    end;
  end;


begin
  Value4 := 0;
  fillchar(Temp2, 2346, 0);                                           { Initialise the work area. }
  Value3 := 0;
  TermCfgClearLine('Q.EXE', '-N@LINE', 0);
  TermCfgClearLine('EDIT', '', 1);
  TermCfgClearLine('AEDIT.EXE', '', 0);
  TermCfgClearLine('A.EXE', '/L@LINE', 0);
  TermCfgClearLine('B.EXE', '-g@LINE', 0);
  TermCfgClearLine('BR.EXE', '', 0);
  TermCfgClearLine('BREEZE.EXE', '', 0);
  TermCfgClearLine('CEDIT.EXE', '', 0);
  TermCfgClearLine('E.EXE', '-N@LINE', 0);
  TermCfgClearLine('ED.EXE', '/SL-@LINE', 0);
  TermCfgClearLine('EW.EXE', '', 0);
  TermCfgClearLine('EZQUOTE.COM', '', 0);
  TermCfgClearLine('ME.EXE', '/L@LINE', 0);
  TermCfgClearLine('MEIBM.EXE', '', 0);
  TermCfgClearLine('MVE.EXE', '-@LINE', 0);
  TermCfgClearLine('NCEDIT.EXE', '', 0);
  TermCfgClearLine('SE.EXE', '', 0);
  TermCfgClearLine('SEDIT.EXE', '', 0);
  TermCfgClearLine('TED.EXE', '', 0);
  TermCfgClearLine('VDE.EXE', '', 0);
  TermCfgClearLine('VED.EXE', '', 0);
  TermCfgClearLine('SIMON.COM', '', 0);
  TermCfgClearLine('TOOLBOX.EXE', '', 0);
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(Value4+1+1), UserArea26, UserArea28, 3, 0, UserArea27,
  ' Select editor ');
  UserArea76 := UserArea26;
  WriteAt(7, 0, ModeArea2);
  ProcessWindows(7, 1, 7, 23, ord(DialArea4));
  WriteAt(7, 24, ModeArea3);
  for CallArea4 := 1 to 23 do begin
    WriteColourAt(2, ord(CallArea4Ch), UserArea28, YesNo(Temp4[CallArea4].a));
    WriteColourAt(9, ord(CallArea4Ch), SetuArea17, Temp5.f[CallArea4].a);
    WriteColourAt(55, ord(CallArea4Ch), SetuArea17, Temp3.f[CallArea4].a);
  end;
  if Value3=0 then begin
    TermKeysUpdateTermKeys20('No predefined editors found', 30, 1);
  end else begin
    FileArea19 := chr(1);
    repeat
      SetuArea9 := 0;
      for CallArea4 := 1 to Value4 do begin
        CnstArea2View[CallArea4] := Temp4[CallArea4].a;
      end;
      { Check the keyboard input. }
      LastKey := PickItem(1, Value4, FileArea19, ord(ModeArea38), 1, 6, 0);
      if LastKey<>27 then begin
        if Temp6.f[ord(FileArea19)].a+5>47 then begin
          Temp5.f[ord(FileArea19)].a := FaxTablGetFaxTabl2(Temp5.f[ord(FileArea19)].a);
        end;
        SetuArea89 := Temp5.f[ord(FileArea19)].a;
        SetuArea102 := Temp3.f[ord(FileArea19)].a;
      end;
    until (LastKey=27) or (LastKey=13);
  end;
  CloseWindow;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


{ Associate a path with PbFiArea18. }
procedure TermCfgClearSelect;
var
  Value3: byte;
  Temp8: TByteArray517;  { argument to fillchar }
  Temp9: TFields12 absolute Temp8;
  Temp10: TItems6 absolute Temp8;

begin
  fillchar(Temp8, 516, 0);                                            { Initialise the work area. }
  Value3 := 0;
  FindFirst('TLAN_???', 48, PbSeArea408);
  while (DosStatus=0) and (Value3<12) do begin
    if ord(FileArea50) and 16=16 then begin
      inc(Value3);
      Temp9.f[Value3].a := LeadingNumber(copy(FileArea51, 6, 3));
      assign(PbFiArea18, FileArea51+'\LANGUAGE.TXT');
      reset(PbFiArea18);
      if ioresult=0 then begin
        {$I+}readln(PbFiArea18, PbFiArea2); {$I-}
        {$I+}close(PbFiArea18); {$I-}
        Temp10[Value3].a := copy(PbFiArea2, 1, 40);                   { Extract the required part of the string. }
      end else begin
        Temp10[Value3].a := copy(GetCountry5(Temp9.f[Value3].a), 1, 40);
      end;
    end;
    FindNext(PbSeArea408);
  end;
  if Value3=0 then begin
    TermKeysUpdateTermKeys19('No manual paths found (TLAN_???\)', 1);
  end else begin
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, 2, char(CentreCol+30), char(Value3+3), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Select manual path ');
    for UserArea12 := 1 to Value3 do begin
      WriteAt(2, ord(UserArea12Ch), PadRight(Temp10[UserArea12].a, 41)+'TLAN_'+ZeroPad(Temp9.f[UserArea12].a, 3)+'\');
    end;
    FileArea19 := chr(1);
    LastKey := PickItem(1, Value3, FileArea19, ord(ModeArea38), 1, 0, 0);
    CloseWindow;
    WinPickUpdateWinPick18;
    if LastKey=13 then begin
      SetuArea95 := 'TLAN_'+ZeroPad(Temp9.f[ord(FileArea19)].a, 3)+'\';
    end;
  end;
end;

end.
