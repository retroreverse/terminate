{ User profiles. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit UserCfg;
interface
uses Imports;
procedure UpdateUserCfg5(var Arg10);
function GetUserCfg(Arg10: byte): TStr10;
procedure UpdateUserCfg6(var Arg10);
procedure UpdateUserCfg7(var Arg10);
procedure UpdateUserCfg;
procedure UpdateUserCfg2;
procedure RunUserCfg2;
procedure UpdateUserCfg3;
procedure UpdateUserCfg4;
implementation

procedure UpdateUserCfg5(var Arg10);
var
  Value: byte;

begin
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-15, 7, char(CentreCol+15), char(15), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Select codepage ');
  UserArea95 := UserArea33;
  for CallArea4 := 1 to 7 do begin
    WriteAt(2, ord(CallArea4Ch), ProtoMsgGetProtoMsg12(ProtoMsgGetProtoMsg10(ord(CallArea4Ch))));
  end;
  SetHelpTopic('EMULATIO.HLP', '');
  Value := ProtoMsgGetProtoMsg11(word(Arg10));
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  LastKey := PickItem(1, 7, Value, ord(UserArea34), 1, 0, 0);
  if LastKey=13 then begin
    word(Arg10) := ProtoMsgGetProtoMsg10(Value);
  end;
  CloseWindow;
  UpdateWindows2;
end;


function GetUserCfg(Arg10: byte): TStr10;

begin
  case Arg10 of
    0: begin
      GetUserCfg := 'VT-100';
    end;
    1: begin
      GetUserCfg := 'VT-101';
    end;
    2: begin
      GetUserCfg := 'VT-102';
    end;
    3: begin
      GetUserCfg := 'VT-220';
    end;
  end;
end;


procedure UpdateUserCfg6(var Arg10);

begin
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-15, 7, char(CentreCol+15), char(12), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Select terminal ID ');
  UserArea95 := UserArea33;
  for CallArea4 := 1 to 4 do begin
    WriteAt(2, ord(CallArea4Ch), GetUserCfg(CallArea4-1));
  end;
  SetHelpTopic('EMULATIO.HLP', '');
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  FileArea14 := char(byte(Arg10)+1);
  LastKey := PickItem(1, 4, FileArea14, ord(UserArea34), 1, 0, 0);
  if LastKey=13 then begin
    byte(Arg10) := ord(FileArea14)-1;
  end;
  CloseWindow;
  UpdateWindows2;
end;


procedure UpdateUserCfg7(var Arg10);
var
  Value: byte;

begin
  UpdateWindows;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-19, 5, char(CentreCol+19), char(22), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Select keyboard ID ');
  UserArea95 := UserArea33;
  for CallArea4 := 1 to 16 do begin
    WriteAt(2, ord(CallArea4Ch), ProtoMsgGetProtoMsg14(CallArea4-1));
  end;
  SetHelpTopic('EMULATIO.HLP', '');
  UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
  Value := byte(Arg10)+1;
  LastKey := PickItem(1, 16, Value, ord(UserArea34), 1, 0, 0);
  if LastKey=13 then begin
    byte(Arg10) := Value-1;
  end;
  CloseWindow;
  UpdateWindows2;
end;


procedure UpdateUserCfg;

  procedure UpdateUserCfg8(Arg12: byte);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 10, char(CentreCol+26), char(20), UserArea31, UserArea32, 1, 1, HostArea11, '');
    UserArea95 := UserArea31;
    ProcessWindows(18, 1, 18, 9, ord(UserArea12));
    WriteAt(18, 0, UserArea8);
    WriteAt(18, 10, 'Á');
    WriteAt(0, 0, UserArea13);
    WriteAt(18, 0, UserArea15);
    WriteAt(52, 0, UserArea14);
    UserArea95 := UserArea32;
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
      WriteColourAt(20, 1, UserArea33, YesNo(boolean(FieldValue)));
      WriteAt(20, 2, YesNo(boolean(FieldValue2)));
      WriteAt(20, 3, YesNo(boolean(FieldValue3)));
      WriteAt(20, 4, YesNo(boolean(FieldValue4)));
      WriteAt(20, 5, YesNo(boolean(FieldValue5)));
      WriteAt(20, 6, YesNo(boolean(EmulArea23)));
      WriteAt(20, 7, YesNo(boolean(FieldValue6)));
      WriteAt(20, 8, YesNo(boolean(FieldValue7)));
      WriteAt(20, 9, YesNo(boolean(UserArea74View[Arg12].a)));
      repeat
        SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');           { Select help for this screen. }
        PbFiArea2 := 'SLATRGNCU';
        move(UserArea16, UserArea18, ord(PbFiArea2Ch));
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(25);
        LastKey := PickItem(1, 9, UserArea80, ord(UserArea34), 1, 17, 1);
        if LastKey=13 then begin
          case UserArea80 of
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
              ToggleYesNo(20, 6, EmulArea23);
            end;
            7: begin
              ToggleYesNo(20, 7, FieldValue6);
            end;
            8: begin
              ToggleYesNo(20, 8, FieldValue7);
            end;
            9: begin
              ToggleYesNo(20, 9, UserArea74View[Arg12].a);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey=27;
    end;
    LastKey := 0;
    CloseWindow;
  end;


  procedure UpdateUserCfg9(Arg12: byte);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 10, char(CentreCol+26), char(18), UserArea31, UserArea32, 1, 1, HostArea11, '');
    UserArea95 := UserArea31;
    ProcessWindows(18, 1, 18, 7, ord(UserArea12));
    WriteAt(18, 0, UserArea8);
    WriteAt(18, 8, 'Á');
    WriteAt(0, 0, UserArea13);
    WriteAt(18, 0, UserArea15);
    WriteAt(52, 0, UserArea14);
    UserArea95 := UserArea32;
    TermKeysUpdateTermKeys16(2, 1, 'C', 'Code page');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Relaxed mode');
    TermKeysUpdateTermKeys16(2, 3, 'E', 'Erase backspace');
    TermKeysUpdateTermKeys16(2, 4, 'S', 'Scroll screen');
    TermKeysUpdateTermKeys16(2, 5, 'W', 'Wrap line');
    TermKeysUpdateTermKeys16(2, 6, 'A', 'Add linefeed');
    TermKeysUpdateTermKeys16(2, 7, 'T', 'Terminal ID');
    with PView2(@CnstArea9View[Arg12].a)^ do begin
      { Display the text with its screen attribute. }
      WriteColourAt(20, 1, UserArea33, ProtoMsgGetProtoMsg12(FieldWord));
      WriteAt(20, 2, YesNo(boolean(FieldValue8)));
      WriteAt(20, 3, YesNo(boolean(FieldValue9)));
      WriteAt(20, 4, YesNo(boolean(FieldValue10)));
      WriteAt(20, 5, YesNo(boolean(FieldValue11)));
      WriteAt(20, 6, YesNo(boolean(FieldValue12)));
      WriteAt(20, 7, GetUserCfg(FieldValue13));
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');
      repeat
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(26);
        PbFiArea2 := 'CRESWAT';
        move(UserArea16, UserArea18, ord(PbFiArea2Ch));               { Copy the data to the destination. }
        LastKey := PickItem(1, 7, UserArea81, ord(UserArea34), 1, 17, 1);
        if LastKey=13 then begin
          case UserArea81 of
            1: begin
              UpdateUserCfg5(FieldWord);
              WriteColourAt(20, 1, UserArea33, PadRight(ProtoMsgGetProtoMsg12(FieldWord), 30));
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
              UpdateUserCfg6(FieldValue13);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 7, UserArea33, PadRight(GetUserCfg(FieldValue13), 10));
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
    end;
    LastKey := 0;
    CloseWindow;
  end;


  procedure UpdateUserCfg10(Arg12: byte);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 10, char(CentreCol+26), char(21), UserArea31, UserArea32, 1, 1, HostArea11, '');
    UserArea95 := UserArea31;
    ProcessWindows(18, 1, 18, 10, ord(UserArea12));
    WriteAt(18, 0, UserArea8);
    WriteAt(18, 11, 'Á');
    WriteAt(0, 0, UserArea13);
    WriteAt(18, 0, UserArea15);
    WriteAt(52, 0, UserArea14);
    UserArea95 := UserArea32;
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
      WriteColourAt(20, 1, UserArea33, ProtoMsgGetProtoMsg12(FieldWord2));
      WriteAt(20, 2, YesNo(boolean(FieldValue14)));
      WriteAt(20, 3, YesNo(boolean(FieldValue15)));
      WriteAt(20, 4, YesNo(boolean(FieldValue16)));
      WriteAt(20, 5, YesNo(boolean(FieldValue17)));
      WriteAt(20, 6, YesNo(boolean(FieldValue18)));
      WriteAt(20, 7, GetUserCfg(FieldValue19));
      WriteAt(20, 8, ProtoMsgGetProtoMsg14(FieldValue20));
      WriteAt(20, 9, UserArea40);
      WriteAt(20, 10, YesNo(boolean(FieldValue21)));
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');             { Select help for this screen. }
      repeat
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(27);
        PbFiArea2 := 'CRESWATKVL';
        move(UserArea16, UserArea18, ord(PbFiArea2Ch));
        LastKey := PickItem(1, 10, UserArea82, ord(UserArea34), 1, 17, 1);
        if LastKey=13 then begin
          case UserArea82 of
            1: begin
              UpdateUserCfg5(FieldWord2);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 1, UserArea33, PadRight(ProtoMsgGetProtoMsg12(FieldWord2), 30));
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
              UpdateUserCfg6(FieldValue19);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 7, UserArea33, PadRight(GetUserCfg(FieldValue19), 10));
            end;
            8: begin
              UpdateUserCfg7(FieldValue20);
              WriteColourAt(20, 8, UserArea33, PadRight(ProtoMsgGetProtoMsg14(FieldValue20), 30));
            end;
            9: begin
              if SetuArea10=139 then begin
                ShowDialogsConfiguration;
              end else begin
                LastKey := GetTermEng3(20, 9, 30, UserArea40);        { Check the keyboard input. }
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


  procedure UpdateUserCfg11(Arg12: byte);

    function GetUserCfg2(Arg13: byte): TStr10;

    begin
      case Arg13 of
        0: begin
          GetUserCfg2 := 'No change';
        end;
        1: begin
          GetUserCfg2 := 'Turn On  ';
        end;
        2: begin
          GetUserCfg2 := 'Turn Off ';
        end;
      end;
    end;


  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 2, char(CentreCol+26), char(10), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Terminal setup '+LongStr(word(Arg12))+
    ' ');
    UserArea95 := UserArea31;
    ProcessWindows(18, 1, 18, 7, ord(UserArea12));
    WriteAt(18, 0, UserArea8);
    WriteAt(18, 8, UserArea9);
    UserArea95 := UserArea32;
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
      WriteColourAt(20, 1, UserArea33, copy(DialogsGetTerminal(FieldValue22, 0), 1, 12));
      WriteAt(20, 2, FieldText);
      WriteAt(20, 3, FieldText2);
      WriteAt(20, 4, YesNo(boolean(FieldValue23)));
      WriteAt(20, 6, GetUserCfg2(UserArea75View[Arg12].a));
      WriteColourAt(20, 5, char(FieldValue24), FileArea22);
      SetHelpTopic('EMULATIO.HLP', '^hSetup terminal^n');
      repeat
        PbFiArea2 := 'ECKSDNO';
        move(UserArea16, UserArea18, ord(PbFiArea2Ch));
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(24);
        ModeArea := 1;
        ModeArea36 := 339;
        { Check the keyboard input. }
        LastKey := PickItem(1, 7, UserArea79, ord(UserArea34), 1, 17, 1);
        if (LastKey=13) or (UserArea79=3) and (LastKey=339) then begin
          case UserArea79 of
            1: begin
              ModemEdUpdateModemEd26(FieldValue22);
              WriteColourAt(20, 1, UserArea33, copy(DialogsGetTerminal(FieldValue22, 0), 1, 12));
            end;
            2: begin
              SetuArea12 := GetTermEng3(20, 2, 10, FieldData);
            end;
            3: begin
              if LastKey=339 then begin                               { Check the keyboard input. }
                FieldValue25 := 0;
              end else begin
                ModemEdUpdateModemEd21('Keyboards', PhonArea17, 'KBD', 0, FieldValue25);
              end;
              WriteColourAt(20, 3, UserArea33, PadRight(FieldText2, 8));
            end;
            4: begin
              ToggleYesNo(20, 4, FieldValue23);
            end;
            5: begin
              SetuArea12 := GetWindows3(CentreCol+15, 4, ord(UserArea31), UserArea32, ord(HostArea11), FieldValue24);
              { Display the text with its screen attribute. }
              WriteColourAt(20, 5, char(FieldValue24), FileArea22);
              if (FieldValue22 in [10..11]) and (FieldValue24 and 8=8) then begin
                TermKeysUpdateTermKeys19('Bold is not available with this colour', 1);
              end;
              UserArea95 := UserArea33;
            end;
            6: begin
              inc(UserArea75View[Arg12].a);
              if UserArea75View[Arg12].a>2 then begin
                UserArea75View[Arg12].a := 0;
              end;
              { Display the text with its screen attribute. }
              WriteColourAt(20, 6, UserArea33, GetUserCfg2(UserArea75View[Arg12].a));
            end;
            7: begin
              case FieldValue22 of
                1..9, 12: begin
                  UpdateUserCfg8(Arg12);
                end;
                10: begin
                  UpdateUserCfg9(Arg12);
                end;
                11: begin
                  UpdateUserCfg10(Arg12);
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
    UpdateWindows2;
  end;


  procedure UpdateUserCfg12;
  var
    Num: TByteArray1;

    procedure UpdateUserCfg13;
    var
      Value2: byte;

    begin
      for Value2 := 1 to 16 do begin
        if CnstArea9View[Value2].a then begin
          WriteColourAt(1, Value2, ModeArea39, FileArea22);           { Display the text with its screen attribute. }
        end else begin
          WriteColourAt(1, Value2, ModeArea39, ' ');
        end;
        WriteColourAt(2, Value2, UserArea32, PadRight(DialogsGetTerminal(CnstArea10View[Value2].a, 0), 51)+
  CnstArea11View[Value2]);
      end;
      ColourRect(14, 1, 14, 16, ord(UserArea31));
    end;


  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(ord(ScreenCols)-66, 2, char(ord(ScreenCols)-1-1), char(19), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Setup Terminal slots ');
    UpdateUserCfg13;
    UserArea95 := UserArea31;
    WriteAt(14, 0, UserArea8);
    WriteAt(14, 17, UserArea9);
    WriteColourAt(23, 17, UserArea31, ModeArea3+' Press SPACE to enable/disable '+ModeArea2);
    ColourRect(24, 17, 54, 17, ord(HostArea11));
    repeat
      SetHelpTopic('EMULATIO.HLP', '^hDefault terminal^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      ModeArea := 1;
      ModeArea36 := 32;
      { Check the keyboard input. }
      LastKey := PickItem(1, 16, UserArea78, ord(UserArea34), 1, 13, 0);
      if LastKey=32 then begin
        CnstArea9View[UserArea78].a := not CnstArea9View[UserArea78].a;
        if CnstArea9View[UserArea78].a then begin
          WriteColourAt(1, UserArea78, ModeArea39, FileArea22);
        end else begin
          WriteColourAt(1, UserArea78, ModeArea39, ' ');
        end;
      end else if LastKey=13 then begin
        UpdateUserCfg11(UserArea78);
        UpdateUserCfg13;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    UpdateWindows2;
    LastKey := 0;
  end;


  procedure UpdateUserCfg14;

  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-26, 14, char(CentreCol+26), char(18), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Doorway setup ');
    UserArea95 := UserArea31;
    ProcessWindows(18, 1, 18, 3, ord(UserArea12));
    WriteAt(18, 0, UserArea8);
    WriteAt(18, 4, UserArea9);
    UserArea95 := UserArea32;
    TermKeysUpdateTermKeys16(2, 1, 'A', 'Auto Doorway');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Remote printing');
    TermKeysUpdateTermKeys16(2, 3, 'P', 'Print file');
    UserArea95 := UserArea33;
    WriteAt(20, 1, YesNo(boolean(UserArea37)));
    WriteAt(20, 2, YesNo(boolean(UserArea38)));
    WriteAt(20, 3, UserArea39);
    SetHelpTopic('EMULATIO.HLP', '^hDoorway setup^n');                { Select help for this screen. }
    FileArea14 := chr(1);
    repeat
      PbFiArea2 := 'ARP';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Allow automatic Doorway start/stop commands';
      HelpArea2 := 'Allow printing from remote printer on local printer';
      HelpArea3 := 'Redirect remote printing on PRN,LPT1,LPT2,LPT3 to here';
      LastKey := PickItem(1, 3, FileArea14, ord(UserArea34), 1, 17, 1);
      if LastKey=13 then begin                                        { Check the keyboard input. }
        case FileArea14 of
          #1: begin
            ToggleYesNo(20, 1, UserArea37);
          end;
          #2: begin
            ToggleYesNo(20, 2, UserArea38);
          end;
          #3: begin
            if SetuArea10=139 then begin
              ShowDialogsConfiguration;
            end else begin
              SetuArea12 := GetTermEng3(20, 3, 30, UserArea39);
            end;
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    UpdateWindows2;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-7, 12, char(CentreCol+17), char(18), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Emulation setup ');
  UserArea95 := UserArea32;
  TermKeysUpdateTermKeys16(2, 1, 'D', 'Default terminal');
  TermKeysUpdateTermKeys16(2, 2, 'S', 'Setup terminal');
  TermKeysUpdateTermKeys16(2, 3, 'E', 'Edit keyboard');
  TermKeysUpdateTermKeys16(2, 4, 'O', 'Doorway setup');
  TermKeysUpdateTermKeys16(2, 5, 'R', 'Reset all terminals');
  SetHelpTopic('EMULATIO.HLP', '');
  repeat
    UserArea18 := 68;
    ModeArea24 := 83;
    UserArea19 := 69;
    ModeArea25 := 79;
    ModeArea26 := 82;
    FormatHelpListFiles(23);
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    { Check the keyboard input. }
    LastKey := PickItem(1, 5, UserArea77, ord(UserArea34), 1, 0, 1);
    if LastKey=13 then begin
      case UserArea77 of
        1: begin
          ModemEdUpdateTerminal2(ModeArea52);
        end;
        2: begin
          UpdateUserCfg12;
        end;
        3: begin
          PbFiArea2Ch := chr(0);
          ModemEdUpdateModemEd21('Keyboards', PhonArea17, 'KBD', 0, PbFiArea2);
          if PbFiArea2Ch<>#0 then begin
            { Start the directory search. }
            FindFirst(PhonArea17+PbFiArea2+'.KBD', 32, PbSeArea409);
            if DosStatus<>0 then begin
              if ConfirmChoice('Copy from another .KBD file ?', 0, 1) then begin
                ModemEdUpdateModemEd21('Keyboards', PhonArea17, 'KBD', 0, ImpoArea3);
                ClearLoad(ImpoArea3);
              end else begin
                fillchar(PbSeArea410, 2000, 0);
              end;
              UpdateTextEdit(PbFiArea2, 1, 0);
            end else begin
              UpdateTextEdit(PbFiArea2, 0, 1);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
        4: begin
          UpdateUserCfg14;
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


procedure UpdateUserCfg2;

  procedure UpdateUserCfg15;
  var
    Value3: byte;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-25, 8, char(CentreCol+25), char(12), UserArea31, UserArea32, 3, 1, HostArea11,
  ' New user settings ');
    UserArea95 := UserArea31;
    ProcessWindows(18, 1, 18, 3, ord(UserArea12));
    WriteAt(18, 0, UserArea8);
    WriteAt(18, 4, UserArea9);
    UserArea95 := UserArea32;
    WriteAt(2, 1, 'Security');
    WriteAt(2, 2, 'Time per day');
    WriteAt(2, 3, 'Expire days');
    ColourRect(2, 1, 2, 3, ord(ModeArea39));
    UserArea95 := UserArea33;
    WriteAt(20, 1, ClearWrite(UserArea51));
    WriteAt(20, 2, LongStr(UserArea52));
    WriteAt(20, 3, LongStr(UserArea53));
    Value3 := 1;
    SetHelpTopic('HOSTSETT.HLP', '^hNew user^n');                     { Select help for this screen. }
    repeat
      PbFiArea2 := 'STE';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Which security to give new users';
      HelpArea2 := 'How many minutes should new users be allowed to stay online';
      HelpArea3 := 'How many days to give new users before their account expire';
      LastKey := PickItem(1, 3, Value3, ord(UserArea34), 1, 17, 1);
      if LastKey=13 then begin
        case Value3 of
          1: begin
            HostUserUpdateHostUser8(UserArea51);
            WriteAt(20, 1, PadRight(ClearWrite(UserArea51), 20));
            if UserArea51=83 then begin
              TermKeysUpdateTermKeys19('WARNING, supervisor security gives full access', 1);
            end;
          end;
          2: begin
            { Check the keyboard input. }
            LastKey := DrawWinPick4(20, 2, ord(UserArea33), SetuArea20, 4, 1440, UserArea52);
          end;
          3: begin
            LastKey := DrawWinPick4(20, 3, ord(UserArea33), SetuArea20, 4, 3650, UserArea53);
          end;
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;


  function GetUserCfg3: TStr30;

  begin
    case UserArea50 of
      0: begin
        GetUserCfg3 := 'Nothing';
      end;
      1: begin
        GetUserCfg3 := 'Change to normal security';
      end;
      2: begin
        GetUserCfg3 := 'Change to new user defaults';
      end;
      3: begin
        GetUserCfg3 := 'Delete';
      end;
    end;
  end;


  procedure UpdateUserCfg16;
  var
    Value3: byte;

  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-38, 9, char(CentreCol+38), char(19), UserArea31, UserArea32, 3, 1, HostArea11,
  ' User external ');
    UserArea95 := UserArea31;
    WriteAt(15, 0, UserArea8);
    WriteAt(15, 10, UserArea9);
    ProcessWindows(15, 1, 15, 9, ord(UserArea12));
    WriteAt(15, 7, 'Ã'+RepeatChar(ord(ProtArea), 60)+'´');
    WriteAt(26, 0, UserArea8);
    WriteAt(26, 7, 'Á');
    ProcessWindows(26, 1, 26, 6, ord(UserArea12));
    for CallArea4 := 1 to 2 do begin
      { Display the text with its screen attribute. }
      WriteColourAt(2, ord(CallArea4Ch), UserArea32, 'All users');
    end;
    WriteColourAt(2, 3, UserArea32, ClearWrite(80));
    WriteColourAt(2, 4, UserArea32, ClearWrite(67));
    for CallArea4 := 5 to 6 do begin
      WriteColourAt(2, ord(CallArea4Ch), UserArea32, ClearWrite(83));
    end;
    WriteAt(18, 8, '!P=COM1-8 !C=COM0-7 !0=DownPath !E=No Shell !@=listfile');
    WriteAt(18, 9, '!M=Swap !W=Wait  !B=Baud !L=Link !I=Irq  !A=Addr !H=Hex');
    UserArea95 := UserArea33;
    for CallArea4 := 1 to 6 do begin
      WriteAt(17, ord(CallArea4Ch), CnstArea48View[CallArea4].a);
      WriteAt(28, ord(CallArea4Ch), CnstArea68View[CallArea4]);
    end;
    Value3 := 1;
    repeat
      SetHelpTopic('HOSTSETT.HLP', '^hUser external^n');              { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      for CallArea4 := 1 to 2 do begin
        CnstArea27View[CallArea4] := 'Utility that all users have access to';
      end;
      HelpArea3 := 'Utility that priviledges, co-sysops and supervisors have access to';
      HelpArea4 := 'Utility that co-sysops and supervisors have access to';
      for CallArea4 := 5 to 6 do begin
        CnstArea27View[CallArea4] := 'Utility that ONLY supervisors have access to';
      end;
      { Check the keyboard input. }
      LastKey := PickItem(1, 6, Value3, ord(UserArea34), 1, 14, 1);
      if LastKey<>27 then begin
        SetuArea12 := GetTermEng3(17, Value3, 8, CnstArea48View[Value3].a);
        if SetuArea12=13 then begin
          SetuArea12 := GetTermEng3(28, Value3, 44, CnstArea68View2[Value3].a);
        end;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    UpdateWindows2;
  end;


  function GetUserCfg4: TStr30;

  begin
    case UserArea73 of
      0: begin
        GetUserCfg4 := 'Not shown at startup  ';
      end;
      1: begin
        GetUserCfg4 := 'Startup in public menu';
      end;
      2: begin
        GetUserCfg4 := 'Only allow public menu';
      end;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea31, UserArea32, 3, 0, HostArea11, ' Host settings ');
  UserArea95 := UserArea31;
  ProcessWindows(17, 1, 17, 21, ord(UserArea12));
  WriteAt(17, 0, UserArea8);
  WriteAt(17, 22, UserArea9);
  UserArea95 := UserArea32;
  TermKeysUpdateTermKeys16(2, 1, 'T', 'Host path');
  TermKeysUpdateTermKeys16(2, 2, 'H', 'Host init');
  TermKeysUpdateTermKeys16(2, 3, 'O', 'Open system');
  TermKeysUpdateTermKeys16(2, 4, 'S', 'Send path');
  TermKeysUpdateTermKeys16(2, 5, 'R', 'Receive path');
  TermKeysUpdateTermKeys16(2, 6, 'D', 'Shut down pwd');
  TermKeysUpdateTermKeys16(2, 7, 'A', 'Allow sound');
  TermKeysUpdateTermKeys16(2, 8, 'G', 'Ring count');
  TermKeysUpdateTermKeys16(2, 9, 'C', 'Callback wait');
  TermKeysUpdateTermKeys16(2, 10, 'F', 'Fax receive');
  TermKeysUpdateTermKeys16(2, 11, 'X', 'Fax init');
  TermKeysUpdateTermKeys16(2, 12, 'N', 'Fax answer');
  TermKeysUpdateTermKeys16(2, 13, 'L', 'Fax internal');
  TermKeysUpdateTermKeys16(2, 14, 'M', 'Fax command');
  TermKeysUpdateTermKeys16(2, 15, 'P', 'Expire');
  TermKeysUpdateTermKeys16(2, 16, 'W', 'New user');
  TermKeysUpdateTermKeys16(2, 17, 'E', 'After user');
  TermKeysUpdateTermKeys16(2, 18, 'U', 'User external');
  TermKeysUpdateTermKeys16(2, 19, 'B', 'Public control');
  TermKeysUpdateTermKeys16(2, 20, 'V', 'Host device');
  TermKeysUpdateTermKeys16(2, 21, 'I', 'Door files');
  UserArea95 := UserArea33;
  WriteAt(19, 1, HostArea27);
  WriteAt(19, 2, UserArea41);
  WriteAt(19, 3, YesNo(HostArea26));
  WriteAt(19, 4, UserArea42);
  WriteAt(19, 5, UserArea43);
  WriteAt(19, 6, TermKeysGetTermKeys28(UserArea44));
  WriteAt(19, 7, YesNo(boolean(HostArea28)));
  WriteAt(19, 8, LongStr(word(UserArea45)));
  WriteAt(19, 9, LongStr(word(HostArea29)));
  WriteAt(19, 10, YesNo(boolean(HostArea30)));
  WriteAt(19, 11, UserArea46);
  WriteAt(19, 12, UserArea47);
  WriteAt(19, 13, YesNo(boolean(UserArea48)));
  WriteAt(19, 14, UserArea49);
  WriteAt(19, 15, GetUserCfg3);
  WriteAt(19, 17, UserArea54);
  WriteAt(19, 19, GetUserCfg4);
  WriteAt(19, 20, DeviDialGetError(UserArea74));
  WriteAt(19, 21, YesNo(boolean(UserArea75)));
  repeat
    PbFiArea2 := 'THOSRDAGCFXNLMPWEUBVI';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('HOSTSETT.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(28);
    LastKey := PickItem(1, 21, UserArea83, ord(UserArea34), 1, 16, 1);
    if LastKey=13 then begin
      case UserArea83 of
        1: begin
          repeat
            UserArea6 := 1;
            SetuArea12 := WinPickGetWinPick22(19, 1, UserArea33, char(SetuArea20), 45, HostArea27, SetuArea-SetuArea2);
            UserArea6 := 0;
            HostArea27 := ApmiApmoGetApmiApmo9(TrimChars(HostArea27, [32]));
            WriteAt(19, 1, PadRight(HostArea27, 47));
          until TermScrFindDirectory(HostArea27);
        end;
        2: begin
          SetuArea12 := GetTermEng3(19, 2, 57, UserArea41);
        end;
        3: begin
          ToggleYesNo(19, 3, HostArea26);
        end;
        4: begin
          repeat
            UserArea6 := 1;
            SetuArea12 := WinPickGetWinPick22(19, 4, UserArea33, char(SetuArea20), 45, UserArea42, SetuArea-SetuArea2);
            UserArea6 := 0;
            UserArea42 := ApmiApmoGetApmiApmo9(TrimChars(UserArea42, [32]));
            WriteAt(19, 4, PadRight(UserArea42, 47));
          until TermScrFindDirectory(UserArea42);
        end;
        5: begin
          repeat
            UserArea6 := 1;
            SetuArea12 := WinPickGetWinPick22(19, 5, UserArea33, char(SetuArea20), 45, UserArea43, SetuArea-SetuArea2);
            UserArea6 := 0;
            UserArea43 := ApmiApmoGetApmiApmo9(TrimChars(UserArea43, [32]));
            WriteAt(19, 5, PadRight(UserArea43, 47));
          until TermScrFindDirectory(UserArea43);
        end;
        6: begin
          SetDialogsPassword(UserArea44);
          UserArea44 := UserArea44;
          UserArea6 := 1;
          UserArea7 := 0;
          repeat
            { Check the keyboard input. }
            LastKey := WinPickGetWinPick22(19, 6, UserArea33, char(SetuArea20), 24, UserArea44, SetuArea);
          until (LastKey=27) or DialogsAllocBufferPassword(UserArea44, 24, 1);
          UserArea7 := 1;
          UserArea6 := 0;
          WriteAt(19, 6, TermKeysGetTermKeys28(UserArea44));
        end;
        7: begin
          ToggleYesNo(19, 7, HostArea28);
        end;
        8: begin
          SetuArea12 := DrawWinPick3(19, 8, ord(UserArea33), SetuArea20, 3, 100, UserArea45);
        end;
        9: begin
          SetuArea12 := DrawWinPick3(19, 9, ord(UserArea33), SetuArea20, 3, 255, HostArea29);
        end;
        10: begin
          ToggleYesNo(19, 10, HostArea30);
        end;
        11: begin
          if ConfirmChoice('Select from list', 0, 1) then begin
            FaxSetupUpdateFaxSetup3(PbFiArea2);
            if LastKey=13 then begin                                  { Check the keyboard input. }
              UserArea46 := copy(PbFiArea2, 1, 58);
            end;
            WriteAt(19, 11, PadRight(UserArea46, 57));
          end else begin
            SetuArea12 := GetTermEng3(19, 11, 57, UserArea46);
          end;
        end;
        12: begin
          SetuArea12 := GetTermEng3(19, 12, 57, UserArea47View);
        end;
        13: begin
          ToggleYesNo(19, 13, UserArea48);
        end;
        14: begin
          SetuArea12 := GetTermEng3(19, 14, 50, UserArea49);
        end;
        15: begin
          inc(UserArea50);
          if UserArea50>3 then begin
            UserArea50 := 0;
          end;
          { Display the text with its screen attribute. }
          WriteColourAt(19, 15, UserArea33, PadRight(GetUserCfg3, 30));
        end;
        16: begin
          UpdateUserCfg15;
        end;
        17: begin
          SetuArea12 := GetTermEng3(19, 17, 46, UserArea54View);
        end;
        18: begin
          UpdateUserCfg16;
        end;
        19: begin
          inc(UserArea73);
          if UserArea73>2 then begin
            UserArea73 := 0;
          end;
          WriteAt(19, 19, GetUserCfg4);
        end;
        20: begin
          ShowDialogsDevice(50, UserArea74);
          { Display the text with its screen attribute. }
          WriteColourAt(19, 20, UserArea33, DeviDialGetError(UserArea74));
        end;
        21: begin
          ToggleYesNo(19, 21, UserArea75);
        end;
      end;
      LastKey := 0;
    end;
  until LastKey=27;
  CloseWindow;
  LastKey := 0;                                                       { Check the keyboard input. }
end;


procedure RunUserCfg2;

  procedure ShowUserCfgName;

  begin
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea31, UserArea32, 3, 0, HostArea11,
  ' Login strings ');
    UserArea95 := UserArea32;
    WriteAt(7, 1, 'Incoming name questions             Incoming password questions');
    for CallArea4 := 1 to 20 do begin
      WriteAt(2, CallArea4+1, NumberField(CallArea4, 2));
    end;
    UserArea95 := UserArea31;
    ProcessWindows(5, 1, 5, 21, ord(UserArea12));
    WriteAt(5, 0, UserArea8);
    WriteAt(5, 22, UserArea9);
    UserArea95 := UserArea33;
    for CallArea4 := 1 to 20 do begin
      WriteAt(7, CallArea4+1, CnstArea69View[CallArea4]);
      WriteAt(43, CallArea4+1, CnstArea70View[CallArea4]);
    end;
    FormatHelpListFiles(31);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hLogin strings^n');              { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(2, 20, UserArea86, ord(UserArea34), 1, 4, 1);
      if LastKey=13 then begin
        UserArea6 := 1;
        SetuArea12 := GetTermEng3(7, UserArea86+1, 35, CnstArea69View[UserArea86]);
        if GetStrUtil8([97..122], CnstArea69View[UserArea86]) and ConfirmChoice('Uppercase string', 0, 1) then begin
          CnstArea69View[UserArea86] := UpdateApmiApmo4(CnstArea69View[UserArea86]);
        end;
        WriteAt(7, UserArea86+1, CnstArea69View[UserArea86]);
        if SetuArea12=13 then begin
          SetuArea12 := GetTermEng3(43, UserArea86+1, 35, CnstArea70View[UserArea86]);
          if GetStrUtil8([97..122], CnstArea70View[UserArea86]) and ConfirmChoice('Uppercase string', 0, 1) then begin
            CnstArea70View[UserArea86] := UpdateApmiApmo4(CnstArea70View[UserArea86]);
          end;
          WriteAt(43, UserArea86+1, CnstArea70View[UserArea86]);
        end;
        UserArea6 := 0;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;


  procedure ShowUserCfgSend;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea31, UserArea32, 3, 0, HostArea11, ' Mini Scripts ');
    UserArea95 := UserArea32;
    WriteAt(2, 1, 'Login type                            Mini script');
    WriteColourAt(0, 18, UserArea31, UserArea13+RepeatChar(ord(ProtArea), 78)+UserArea14);
    UserArea95 := UserArea32;
    WriteAt(2, 19, '!Dx Delay x seconds      !E  Send escapes      !W   Wait for name question');
    WriteAt(2, 20, '!N  Send full name       !F  Send First name   !L   Send Last name');
    WriteAt(2, 21, '!P  Wait/Send password   !I  IEMSI off         !num (0-255, !13=Return)');
    UserArea95 := UserArea33;
    for CallArea4 := 1 to 16 do begin
      WriteAt(2, CallArea4+1, CnstArea71View[CallArea4]);
      WriteAt(40, CallArea4+1, CnstArea72View[CallArea4]);
    end;
    FormatHelpListFiles(32);
    repeat
      SetHelpTopic('LOGINSCR.HLP', '^hMini scripts^n');               { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      LastKey := PickItem(2, 16, UserArea85, ord(UserArea34), 2, 38, 1);
      if LastKey=13 then begin
        SetuArea12 := GetTermEng3(2, UserArea85+1, 37, CnstArea71View[UserArea85]);
        if SetuArea12=13 then begin
          SetuArea12 := GetTermEng3(40, UserArea85+1, 38, CnstArea72View[UserArea85]);
        end;
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    LastKey := 0;
    CloseWindow;
  end;


begin
  OpenWindow(CentreCol-10, 10, char(CentreCol+32), char(15), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Login strings/scripts ');
  UserArea95 := UserArea31;
  ProcessWindows(17, 1, 17, 4, ord(UserArea12));
  WriteAt(17, 5, UserArea9);
  UserArea95 := UserArea32;
  TermKeysUpdateTermKeys16(2, 1, 'C', 'Script delay');
  TermKeysUpdateTermKeys16(2, 2, 'L', 'Login timeout');
  TermKeysUpdateTermKeys16(2, 3, 'S', 'Strings');
  TermKeysUpdateTermKeys16(2, 4, 'M', 'Mini Scripts');
  UserArea95 := UserArea33;
  WriteAt(19, 1, LongStr(word(UserArea55)));
  WriteAt(19, 2, LongStr(word(UserArea56)));
  repeat
    PbFiArea2 := 'CLSM';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    FormatHelpListFiles(30);
    SetHelpTopic('LOGINSCR.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    LastKey := PickItem(1, 4, UserArea84, ord(UserArea34), 1, 16, 1);
    if LastKey=13 then begin
      case UserArea84 of
        1: begin
          SetuArea12 := DrawWinPick3(19, 1, ord(UserArea33), SetuArea20, 3, 255, UserArea55);
        end;
        2: begin
          SetuArea12 := DrawWinPick3(19, 2, ord(UserArea33), SetuArea20, 3, 255, UserArea56);
        end;
        3: begin
          ShowUserCfgName;
        end;
        4: begin
          ShowUserCfgSend;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


procedure UpdateUserCfg3;

  procedure UserCfgUpdateUserCfg16;
  var
    Value3: byte;

    procedure UserCfgAssignFilePassword;
    var
      Value2: byte;
      Temp: TStr80;
      Temp2: TStr80 absolute Temp;

    begin
      UserArea29 := GetStrUtil13(UserArea29, pointer(83312654));
      UserArea30 := GetStrUtil13(UserArea30, pointer(85654));
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-37, 8, char(CentreCol+37), char(12), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Encrypted logfile ');
      UserArea95 := UserArea31;
      ProcessWindows(25, 1, 25, 3, ord(UserArea12));
      WriteAt(25, 0, UserArea8);
      WriteAt(25, 4, UserArea9);
      UserArea95 := UserArea32;
      WriteAt(2, 1, 'Secondary logfile');
      WriteAt(2, 2, 'Password');
      WriteAt(2, 3, 'Decrypt/View logfile');
      ColourRect(2, 1, 2, 3, ord(ModeArea39));
      UserArea95 := UserArea33;
      WriteAt(27, 1, UserArea29);
      WriteAt(27, 2, TermKeysGetTermKeys28(UserArea30));
      Value2 := 1;
      repeat
        UserArea18 := 83;
        ModeArea24 := 80;
        UserArea19 := 68;
        HelpArea := 'Filename of extra logfile';
        HelpArea2 := 'Password to use when encrypting logfile';
        HelpArea3 := 'Decrypt and view encrypted logfile';
        SetHelpTopic('USERSSET.HLP', '^hEncrypt logfile^n');          { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, 3, Value2, ord(UserArea34), 1, 24, 1);
        if LastKey=13 then begin
          if SetuArea10<>187 then begin
            ShowDialogsConfiguration;
          end else begin
            case Value2 of
              1: begin
                GetTermEng3(27, 1, 45, UserArea29);
                assign(UserArea92, ExpandEnv(UserArea29));            { Associate the file with its DOS name. }
              end;
              2: begin
                UserArea6 := 1;
                UserArea7 := 0;
                repeat
                  LastKey := GetTermEng3(27, 2, 16, UserArea30);
                until (LastKey=27) or DialogsAllocBufferPassword(UserArea30, 16, 1);
                UserArea7 := 1;
                UserArea6 := 0;
                WriteAt(27, 2, TermKeysGetTermKeys28(UserArea30));
                UserArea93 := pointer(StartupGetStartup5(GetStrUtil13(UserArea30, pointer(85654))));
              end;
              3: begin
                PbFiArea2 := 'DECRYPT.LOG';
                SetuArea12 := TermKeysGetTermKeys30(PbFiArea2, 'Enter new filename', 39, SetuArea);
                if SetuArea12=13 then begin
                  reset(UserArea92, 81);                              { Open an existing file. }
                  if ioresult<>0 then begin
                    TermKeysUpdateTermKeys19('Could not open '+UserArea29, 1);
                  end else begin
                    assign(PbFiArea18, PbFiArea2);
                    rewrite(PbFiArea18);
                    if ioresult<>0 then begin
                      TermKeysUpdateTermKeys19('Could not write to '+PbFiArea2, 1);
                    end else begin
                      TermKeysUpdateTermKeys18('Decrypting');
                      while not eof(UserArea92) do begin              { Check for the end of the file. }
                        StrUArea2 := longint(UserArea93);
                        read(UserArea92View, Temp2);
                        if UserArea93<>nil then begin
                          for CallArea4 := 0 to 80 do begin
                            char(mem[sseg: ofs(Temp)+CallArea4]) := char(ord(char(mem[sseg: ofs(Temp)+CallArea4])) xor
  random(
    256));
                          end;
                        end;
                        writeln(PbFiArea18, copy(Temp, 1, 80));
                      end;
                      close(PbFiArea18);                              { Release the file handle. }
                      CloseWindow;
                      if ioresult<>0 then begin
                        TermKeysUpdateTermKeys19('Write error', 1);
                      end else begin
                        ReportDialogsList(PbFiArea2, 0);
                        if ConfirmChoice('Erase '+PbFiArea2, 0, 1) then begin
                          erase(PbFiArea18View);
                        end;
                      end;
                    end;
                    close(UserArea92);                                { Release the file handle. }
                    NodeArea7 := ioresult;
                  end;
                end;
              end;
            end;
          end;
        end;
      until LastKey=27;
      CloseWindow;
      UserArea30 := GetStrUtil13(UserArea30, pointer(85654));
      UserArea29 := GetStrUtil13(UserArea29, pointer(83312654));
      LastKey := 0;                                                   { Check the keyboard input. }
    end;


    procedure UserCfgUpdateUserCfg15;
    var
      Value2: byte;

      procedure UserCfgSeekFilePassword;
      var
        Temp3: TByteArray128;
        Temp4: TByteArray1;
        Temp5: TFields6 absolute Temp3;
        Temp6: TFields7 absolute Temp3;

      begin
        TermKeysSetReset2(Temp3);
        if FileArea14<>#0 then begin
          TermKeysUpdateTermKeys19('Lock error', 1);
        end else begin
          {$I+}seek(Temp5, CallArea5+6); {$I-}
          InfoArea4 := chr(5);
          UserArea23 := InfoArea4;
          {$I+}write(Temp6, InfoArea4); {$I-}
          ReleaseText := GetStrUtil13(PadRight(ReleaseText, 69), pointer(56363));
          for CallArea4 := 0 to 69 do begin
            InfoArea4 := ReleaseTextView[CallArea4];
            {$I+}write(Temp6, InfoArea4); {$I-}
          end;
          ReleaseMessage := GetStrUtil13(PadRight(ReleaseMessage, 69), ptr(0, 12345));
          for CallArea4 := 0 to 69 do begin
            InfoArea4 := ReleaseMessageView[CallArea4];
            {$I+}write(Temp6, InfoArea4); {$I-}
          end;
          ReleaseBuffer := GetStrUtil13(PadRight(ReleaseBuffer, 69), ptr(0, 3421));
          for CallArea4 := 0 to 69 do begin
            InfoArea4 := ReleaseBufferView[CallArea4];
            {$I+}write(Temp6, InfoArea4); {$I-}
          end;
          {$I+}close(Temp5); {$I-}
          TermKeysUpdateTermKeys19('Locked', 1);
        end;
      end;


    begin
      { Save the screen for the dialogue. }
      OpenWindow(CentreCol-39, 8, char(CentreCol+39), char(13), UserArea31, UserArea32, 3, 1, HostArea11,
  ' Network lock ');
      UserArea95 := UserArea31;
      ProcessWindows(7, 1, 7, 4, ord(UserArea12));
      WriteAt(7, 0, UserArea8);
      WriteAt(7, 5, UserArea9);
      UserArea95 := UserArea32;
      WriteAt(2, 1, 'Lock');
      WriteAt(2, 2, 'EXE');
      WriteAt(2, 3, 'KEY');
      WriteAt(2, 4, 'CFG');
      ColourRect(2, 1, 2, 4, ord(ModeArea39));
      UserArea95 := UserArea33;
      ReleaseText := StarArea14+'EXE';
      FaxTablGetFaxTabl(ReleaseText);
      ReleaseMessage := StarArea14+'KEY';
      FaxTablGetFaxTabl(ReleaseMessage);
      ReleaseBuffer := StarArea14+'CFG';
      FaxTablGetFaxTabl(ReleaseBuffer);
      WriteAt(9, 2, ReleaseText);
      WriteAt(9, 3, ReleaseMessage);
      WriteAt(9, 4, ReleaseBuffer);
      Value2 := 1;
      repeat
        UserArea18 := 76;
        ModeArea24 := 69;
        UserArea19 := 75;
        ModeArea25 := 67;
        HelpArea := 'Lock Terminate';
        HelpArea2 := 'Path and filename to TERMINAT.EXE';
        HelpArea3 := 'Path to keyfile, please rename the keyfile and make it hidden';
        HelpArea4 := 'Path to the only configuration file that can be used';
        SetHelpTopic('USERSSET.HLP', '^hNetwork lock^n');             { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        LastKey := PickItem(1, 4, Value2, ord(UserArea34), 1, 6, 1);
        if LastKey=13 then begin
          case Value2 of
            1: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else if UserArea23=#4 then begin
                if ConfirmChoice('Remember to keep a backup of TERMINAT.EXE, continue', 0, 0) then begin
                  UserCfgSeekFilePassword;
                  CloseWindow;
                  exit;
                end;
              end else begin
                TermKeysUpdateTermKeys19('Already locked', 1);
              end;
            end;
            2: begin
              UserArea6 := 1;
              UserArea7 := 0;
              LastKey := GetTermEng3(9, 2, 69, ReleaseText);          { Check the keyboard input. }
              UserArea7 := 1;
              UserArea6 := 0;
            end;
            3: begin
              UserArea6 := 1;
              UserArea7 := 0;
              LastKey := GetTermEng3(9, 3, 69, ReleaseMessage);
              UserArea7 := 1;
              UserArea6 := 0;
            end;
            4: begin
              UserArea6 := 1;
              UserArea7 := 0;
              LastKey := GetTermEng3(9, 4, 69, ReleaseBuffer);        { Check the keyboard input. }
              UserArea7 := 1;
              UserArea6 := 0;
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
      CloseWindow;
      LastKey := 0;
    end;


  begin
    if TermKeysGetTermKeys22(7) then begin
      ScrArea11 := longint(@UpdateWinPick);
      UserArea76 := GetStrUtil13(UserArea76, pointer(656511));
      for CallArea4 := 1 to 8 do begin
        CnstArea73View[CallArea4] := GetStrUtil13(CnstArea73View[CallArea4], pointer(542323));
      end;
      { Save the screen for the dialogue. }
      OpenWindow(2, 4, char(46), char(17), UserArea31, UserArea32, 3, 1, HostArea11, ' Security ');
      UserArea95 := UserArea31;
      ProcessWindows(20, 1, 20, 12, ord(UserArea12));
      WriteAt(20, 0, UserArea8);
      WriteAt(20, 13, UserArea9);
      UserArea95 := UserArea32;
      TermKeysUpdateTermKeys16(2, 1, 'C', 'Configuration');
      TermKeysUpdateTermKeys16(2, 2, 'P', 'Phonebook');
      TermKeysUpdateTermKeys16(2, 3, 'O', 'Point system');
      TermKeysUpdateTermKeys16(2, 4, 'F', 'File manager');
      TermKeysUpdateTermKeys16(2, 5, 'S', 'Screen blanker');
      TermKeysUpdateTermKeys16(2, 6, 'M', 'Comm Parameters');
      TermKeysUpdateTermKeys16(2, 7, 'E', 'Security menu');
      TermKeysUpdateTermKeys16(2, 8, 'A', 'Fax manager');
      TermKeysUpdateTermKeys16(2, 9, 'N', 'Encrypt logfile');
      TermKeysUpdateTermKeys16(2, 10, 'R', 'Prevent shells');
      TermKeysUpdateTermKeys16(2, 11, 'H', 'Host password');
      UserArea95 := UserArea33;
      for CallArea4 := 1 to 8 do begin
        WriteAt(22, ord(CallArea4Ch), TermKeysGetTermKeys28(CnstArea73View[CallArea4]));
      end;
      WriteAt(22, 10, YesNo(boolean(HostArea44)));
      WriteAt(22, 11, UserArea76);
      Value3 := 1;
      repeat
        PbFiArea2 := 'CPOFSMEANRHT';
        move(UserArea16, UserArea18, ord(PbFiArea2Ch));               { Copy the data to the destination. }
        UserArea95 := UserArea32;
        if UserArea23=#4 then begin
          TermKeysUpdateTermKeys16(2, 12, 'T', 'Network lock');
        end else begin
          WriteAt(2, 12, '-> Locked <-');
        end;
        PbFiArea2 := 'Administrator password to access ';
        HelpArea := PbFiArea2+'configuration menu (Alt-O)';
        HelpArea2 := PbFiArea2+'phonebook changes (Alt-D)';
        HelpArea3 := PbFiArea2+'point system (Alt-F7)';
        HelpArea4 := PbFiArea2+'file manager (Alt-F)';
        HelpArea5 := PbFiArea2+'screen blanker and any key is pressed';
        HelpArea6 := PbFiArea2+'Alt-P menu from terminal mode';
        HelpArea7 := PbFiArea2+'this menu';
        HelpArea8 := PbFiArea2+'fax manager (Alt-F12)';
        HelpArea9 := 'Create extra secondary encrypted logfile';
        HelpArea10 := 'Prevent calling of any external programs';
        HelpArea11 := 'Lock local keyboard in hostmode with password';
        HelpArea12 := 'Lock TERMINAT.EXE and keyfile to a path';
        SetHelpTopic('USERSSET.HLP', '^hSecurity^n');                 { Select help for this screen. }
        UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
        SetuArea9 := 0;
        if UserArea23<>#4 then begin
          CallArea4 := 11;
        end else begin
          CallArea4 := 12;
        end;
        LastKey := PickItem(1, ord(CallArea4Ch), Value3, ord(UserArea34), 1, 19, 1);
        if LastKey=13 then begin
          case Value3 of
            1..8: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else begin
                UserArea7 := 0;
                UserArea6 := 1;
                repeat
                  { Check the keyboard input. }
                  LastKey := GetTermEng3(22, Value3, 16, CnstArea73View[Value3]);
                until (LastKey=27) or DialogsAllocBufferPassword(CnstArea73View[Value3], 16, 1);
                WriteAt(22, Value3, PadRight(TermKeysGetTermKeys28(CnstArea73View[Value3]), 16));
                UserArea7 := 1;
                UserArea6 := 0;
              end;
            end;
            9: begin
              UserCfgAssignFilePassword;
            end;
            10: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else begin
                UserArea95 := UserArea33;
                ToggleYesNo(22, 10, HostArea44);
              end;
            end;
            11: begin
              if SetuArea10<>187 then begin
                ShowDialogsConfiguration;
              end else begin
                UserArea7 := 0;
                UserArea6 := 1;
                repeat
                  { Check the keyboard input. }
                  LastKey := GetTermEng3(22, Value3, 8, UserArea76);
                until (LastKey=27) or DialogsAllocBufferPassword(UserArea76, 8, 1);
                WriteAt(22, Value3, PadRight(TermKeysGetTermKeys28(UserArea76), 8));
                UserArea7 := 1;
                UserArea6 := 0;
              end;
            end;
            12: begin
              UserCfgUpdateUserCfg15;
            end;
          end;
        end;
      until LastKey=27;                                               { Check the keyboard input. }
      CloseWindow;
      if (UserArea28<>0) and not ConfirmChoice('WARNING, configuration now protected are you sure ?', 0, 1) then begin
        UserArea28 := 0;
      end;
      for CallArea4 := 1 to 8 do begin
        CnstArea73View[CallArea4] := GetStrUtil13(CnstArea73View[CallArea4], pointer(542323));
      end;
      UserArea76 := GetStrUtil13(UserArea76, pointer(656511));
      ScrArea11 := longint(@RunTermEng8);
    end;
  end;


  procedure UserCfgUpdateUserCfg17;
  var
    Num: word;
    Num2: word;
    Num3: word;
    Num4: word;
    Num5: word;
    Num6: word;
    Temp7: TByteArray2;

  begin
    DaysToDate(UserArea58, Num3);
    if Num3<=10 then begin
      inc(Num3, 2000);
    end else begin
      inc(Num3, 1900);
    end;
    GetDate(Num5, Num4, Num6, Temp7);                                 { Read the system date. }
    dec(Num5, Num3);
    if (Num2>Num4) or (Num2=Num4) and (Num>Num6) then begin
      dec(Num5);
    end;
    WriteColourAt(15, 19, UserArea33, ZeroPad(Num, 2)+DialArea41+MonthAbbrevView[Num2]+DialArea41+LongStr(Num3)+'  '+
  NumberField(Num5, 4)+
    ' years old ('+LongStr(DosUtil8GetDosUtil85-UserArea58)+' days)    ');
  end;


  procedure UserCfgUpdateUser(Arg12: byte);

  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-27, 1, char(CentreCol+40), char(23), UserArea31, UserArea32, 3, 0, HostArea11, ' User profile '+
  LongStr(word(Arg12))+
    ' ');
    UserArea95 := UserArea31;
    if ExtPArea23=0 then begin
      WriteAt(0, 0, UserArea8);
      WriteAt(0, 22, UserArea9);
    end;
    ProcessWindows(14, 1, 14, 21, ord(UserArea12));
    WriteAt(14, 0, UserArea8);
    WriteAt(0, 7, UserArea13+RepeatChar(ord(ProtArea), 66)+UserArea14);
    WriteAt(14, 7, 'Á');
    WriteAt(0, 9, UserArea13+RepeatChar(ord(ProtArea), 66)+UserArea14);
    WriteAt(14, 9, 'Â');
    WriteAt(14, 22, UserArea9);
    UserArea95 := UserArea32;
    TermKeysUpdateTermKeys16(2, 1, 'U', 'Username');
    TermKeysUpdateTermKeys16(2, 2, 'P', 'Password');
    TermKeysUpdateTermKeys16(2, 3, 'R', 'Program Pwd');
    TermKeysUpdateTermKeys16(2, 4, 'C', 'Comment');
    WriteAt(2, 8, 'IEMSI Profile (Interactive Elec. Mail Standard Id.)');
    TermKeysUpdateTermKeys16(2, 10, 'H', 'Handle');
    TermKeysUpdateTermKeys16(2, 11, 'Z', 'Zmodem 8k');
    TermKeysUpdateTermKeys16(2, 12, 'O', 'Hot-keys');
    TermKeysUpdateTermKeys16(2, 13, 'Q', 'Quiet');
    TermKeysUpdateTermKeys16(2, 14, 'G', 'Pausing');
    TermKeysUpdateTermKeys16(2, 15, 'E', 'Editor');
    TermKeysUpdateTermKeys16(2, 16, 'N', 'News');
    TermKeysUpdateTermKeys16(2, 17, 'M', 'New mail');
    TermKeysUpdateTermKeys16(2, 18, 'F', 'New files');
    TermKeysUpdateTermKeys16(2, 19, 'L', 'Screen Clr');
    TermKeysUpdateTermKeys16(2, 20, 'T', 'Auto chat');
    UserArea95 := UserArea33;
    WriteAt(16, 1, CnstArea32View[ord(UserArea87)].a);
    WriteAt(16, 2, TermKeysGetTermKeys28(CnstArea74View[ord(UserArea87)].a));
    WriteAt(16, 3, TermKeysGetTermKeys28(CnstArea75View[ord(UserArea87)]));
    WriteAt(16, 4, CnstArea76View[ord(UserArea87)]);
    WriteAt(16, 10, CnstArea77View[ord(UserArea87)].a);
    WriteAt(16, 11, YesNo(boolean(UserArea58View[ord(UserArea87)].a)));
    WriteAt(16, 12, YesNo(CnstArea78View[ord(UserArea87)].a));
    WriteAt(16, 13, YesNo(PbSeArea355View[ord(UserArea87)].a));
    WriteAt(16, 14, YesNo(CnstArea79View[ord(UserArea87)].a));
    WriteAt(16, 15, YesNo(CnstArea80View[ord(UserArea87)].a));
    WriteAt(16, 16, YesNo(CnstArea81View[ord(UserArea87)].a));
    WriteAt(16, 17, YesNo(PbSeArea356View[ord(UserArea87)].a));
    WriteAt(16, 18, YesNo(CnstArea82View[ord(UserArea87)].a));
    WriteAt(16, 19, YesNo(CnstArea83View[ord(UserArea87)].a));
    WriteAt(16, 20, YesNo(boolean(CnstArea38View[ord(UserArea87)].a)));
    repeat
      PbFiArea2 := 'UPRAC'#0#0#0#0'HZOQGENMFLT';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      HelpArea := 'Name to use at autologon or IEMSI connections';
      HelpArea2 := 'Default password for user, if no password in phonebook, then this will be used';
      HelpArea3 := 'Password to ask when starting Terminate up for this user';
      HelpArea4 := 'Any kind of comment you would like to remember about this profile';
      HelpArea10 := 'Alias for IEMSI package';
      HelpArea11 := 'Use 8k zmodem if other system supports the ZAP in capabilities';
      HelpArea12 := 'Do you want to enable hotkeys, when you call a BBS';
      HelpArea13 := 'Yes=Disable online messages, No=Enable online messages';
      HelpArea14 := 'Enable/Disable More (Yes/No) prompts';
      HelpArea15 := 'Use fullscreen editor';
      HelpArea16 := 'See the news file at login';
      HelpArea17 := 'Look for new mail when logging in';
      HelpArea18 := 'Look for new files when logging in';
      HelpArea19 := 'Enable/Disable screen clearing codes to be send to you';
      HelpArea20 := 'Use the auto Fullscreen Chatter';
      SetuArea9 := 0;
      ProtArea8 := 0;
      ProtArea9 := 0;
      ModeArea16 := 0;
      ModeArea17 := 0;
      SetuArea15 := 0;
      SetHelpTopic('USERSSET.HLP', '^hEdit user profiles^n');         { Select help for this screen. }
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      SetuArea12 := PickItem(1, 20, UserArea88, ord(UserArea34), 1, 13, 1);
      if SetuArea12=13 then begin
        case UserArea88 of
          1: begin
            with PView5(@CnstArea32View3[ord(UserArea87)].a)^ do begin
              LastKey := WinPickGetWinPick22(16, 1, UserArea33, char(SetuArea20), 50, CnstArea32View[ord(UserArea87)].a,
  SetuArea);
              if CnstArea32View3[ord(UserArea87)].a<>0 then begin
                while pos(' ', FieldData2)=1 do begin
                  delete(FieldData2, 1, 1);                           { Remove characters from the string. }
                end;
                FieldData2 := TrimRight(FieldData2);
                if ConfirmChoice('Select name style ?', 0, 1) then begin
                  FieldData2 := TrimLeft(TrimRight(FieldData2));
                  PbFiArea2 := FieldData2;
                  TermKeysUpdateSelect2(FieldData2);
                  if FieldValue26=0 then begin
                    FieldData2 := PbFiArea2;
                  end;
                  FieldData2 := TrimRight(WordAt(FieldData2, 1)+' '+WordAt(FieldData2, 2)+' '+WordAt(FieldData2, 3)+' '+
    WordAt(FieldData2, 4)+' '+WordAt(FieldData2, 5)+' '+WordAt(FieldData2, 6));
                end;
                { Display the text with its screen attribute. }
                WriteColourAt(16, 1, UserArea33, PadRight(FieldData2, 50));
              end;
            end;
          end;
          2: begin
            SetDialogsPassword(CnstArea74View[ord(UserArea87)].a);
            UserArea7 := 0;
            repeat
              LastKey := WinPickGetWinPick22(16, 2, UserArea33, char(SetuArea20), 24, CnstArea74View[ord(UserArea87)].a,
  SetuArea);
            until (LastKey=27) or DialogsAllocBufferPassword(CnstArea74View[ord(UserArea87)].a, 24, 1);
            UserArea7 := 1;
            WriteAt(16, 2, TermKeysGetTermKeys28(CnstArea74View[ord(UserArea87)].a));
          end;
          3: begin
            SetDialogsPassword(CnstArea75View2[ord(UserArea87)].a);
            UserArea7 := 0;
            repeat
              { Check the keyboard input. }
              LastKey := GetTermEng3(16, 3, 24, CnstArea75View3[ord(UserArea87)].a);
            until (LastKey=27) or DialogsAllocBufferPassword(CnstArea75View2[ord(UserArea87)].a, 24, 1);
            UserArea7 := 1;
            WriteAt(16, 3, TermKeysGetTermKeys28(CnstArea75View[ord(UserArea87)]));
          end;
          4: begin
            LastKey := GetTermEng3(16, 4, 50, CnstArea76View2[ord(UserArea87)].a);
          end;
          10: begin
            LastKey := WinPickGetWinPick22(16, 10, UserArea33, char(SetuArea20), 30, CnstArea77View[ord(UserArea87)].a,
  SetuArea);
          end;
          11: begin
            ToggleYesNo(16, 11, UserArea58View[ord(UserArea87)].a);
          end;
          12: begin
            ToggleYesNo(16, 12, CnstArea78View[ord(UserArea87)].a);
          end;
          13: begin
            ToggleYesNo(16, 13, PbSeArea355View[ord(UserArea87)].a);
          end;
          14: begin
            ToggleYesNo(16, 14, CnstArea79View[ord(UserArea87)].a);
          end;
          15: begin
            ToggleYesNo(16, 15, CnstArea80View[ord(UserArea87)].a);
          end;
          16: begin
            ToggleYesNo(16, 16, CnstArea81View[ord(UserArea87)].a);
          end;
          17: begin
            ToggleYesNo(16, 17, PbSeArea356View[ord(UserArea87)].a);
          end;
          18: begin
            ToggleYesNo(16, 18, CnstArea82View[ord(UserArea87)].a);
          end;
          19: begin
            ToggleYesNo(16, 19, CnstArea83View[ord(UserArea87)].a);
          end;
          20: begin
            ToggleYesNo(16, 20, CnstArea38View[ord(UserArea87)].a);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until SetuArea12=27;
    SetuArea12 := 0;
    LastKey := 0;
    CloseWindow;
    UpdateWindows2;
    WriteColourAt(15, ord(UserArea87), UserArea33, PadRight(CnstArea32View[ord(UserArea87)].a, 50));
    if CnstArea32View3[ord(UserArea87)].a<>0 then begin
      IemsArea11 := UserArea87;
    end;
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea31, UserArea32, 3, 0, HostArea11, ' Users/IEMSI ');
  UserArea95 := UserArea31;
  ProcessWindows(12, 1, 12, 21, ord(UserArea12));
  WriteAt(12, 0, UserArea8);
  WriteAt(12, 22, UserArea9);
  UserArea95 := UserArea32;
  TermKeysUpdateTermKeys16(2, 14, 'M', 'IEMSI');
  TermKeysUpdateTermKeys16(2, 15, 'I', 'Info time');
  TermKeysUpdateTermKeys16(2, 16, 'L', 'Location');
  TermKeysUpdateTermKeys16(2, 17, 'P', 'Phone #');
  TermKeysUpdateTermKeys16(2, 18, 'R', 'Prg. Pwd');
  TermKeysUpdateTermKeys16(2, 19, 'B', 'Birthday');
  TermKeysUpdateTermKeys16(2, 20, 'S', 'Security');
  WriteAt(15, 21, FileArea22+' Active user');
  for CallArea4 := 1 to 12 do begin
    { Display the text with its screen attribute. }
    WriteColourAt(2, ord(CallArea4Ch), UserArea32, 'User '+NumberField(CallArea4, 2));
    WriteColourAt(15, ord(CallArea4Ch), UserArea33, CnstArea32View[CallArea4].a);
  end;
  ColourRect(8, 1, 8, 10, ord(ModeArea39));
  UserArea95 := UserArea33;
  WriteAt(15, 14, OnOff(SessArea15));
  WriteAt(15, 15, LongStr(word(UserArea57)));
  WriteAt(15, 16, PbSeArea353);
  WriteAt(15, 17, PbSeArea354);
  WriteAt(15, 18, OnOff(boolean(UserArea27)));
  UserCfgUpdateUserCfg17;
  repeat
    PbFiArea2 := '1234567890'#0#0#0'MILPRBS';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    for CallArea4 := 1 to 12 do begin
      CnstArea27View[CallArea4] := 'ENTER to change user-profile to modify, SPACE to select active user';
    end;
    HelpArea14 := 'Enable/Disable IEMSI connections';
    HelpArea15 := 'How long to show IEMSI server info at logon in 1/10 sec, 0=Disable (Alt-F4)';
    HelpArea16 := 'Location that will be sent in IEMSI/EMSI package';
    HelpArea17 := 'Phone number that will be sent in IEMSI/EMSI package';
    HelpArea18 := 'Ask password at startup, All Prg.Pwd in users can be used';
    HelpArea19 := 'Your birthday, will be used in future IEMSI logins';
    HelpArea20 := 'Protect certain parts of Terminate with password';
    for CallArea4 := 1 to 12 do begin
      if ord(IemsArea11)=CallArea4 then begin
        { Display the text with its screen attribute. }
        WriteColourAt(13, ord(CallArea4Ch), ModeArea39, FileArea22);
      end else begin
        WriteColourAt(13, ord(CallArea4Ch), UserArea32, ' ');
      end;
    end;
    SetuArea9 := 0;
    TextArea := 0;
    ModeArea := 1;
    ModeArea36 := 32;
    SetHelpTopic('USERSSET.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    { Check the keyboard input. }
    LastKey := PickItem(1, 20, UserArea87, ord(UserArea34), 1, 11, 1);
    if (LastKey=32) and (UserArea87<=#12) then begin
      if CnstArea32View3[ord(UserArea87)].a<>0 then begin
        IemsArea11 := UserArea87;
      end;
    end else if LastKey=13 then begin
      case UserArea87 of
        #1..#12: begin
          UserCfgUpdateUser(ord(UserArea87));
        end;
        #14: begin
          if StarArea11<>0 then begin
            ShowDialogsConfiguration;
          end else begin
            UserArea95 := UserArea33;
            ToggleOnOff(15, 14, SessArea15);
            SessArea11 := SessArea15;
          end;
        end;
        #15: begin
          SetuArea12 := DrawWinPick3(15, 15, ord(UserArea33), SetuArea20, 3, 100, UserArea57);
        end;
        #16: begin
          SetuArea12 := WinPickGetWinPick22(15, 16, UserArea33, char(SetuArea20), 40, PbSeArea353, SetuArea);
        end;
        #17: begin
          SetuArea12 := WinPickGetWinPick22(15, 17, UserArea33, char(SetuArea20), 40, PbSeArea354, [32..33, 35, 40..43,
  45..46, 48..57, 65..90, 97..122]);
        end;
        #18: begin
          UserArea95 := UserArea33;
          ToggleOnOff(15, 18, UserArea27);
        end;
        #19: begin
          DialogsUpdateDigits(UserArea58, ' Birthday (when were you born) ');
          UserCfgUpdateUserCfg17;
        end;
        #20: begin
          UserCfgUpdateUserCfg16;
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  CloseWindow;
end;


procedure UpdateUserCfg4;

  procedure UserCfgSetConnect(Arg12: byte);
  var
    Value3: byte;

  begin
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-28, 9, char(CentreCol+22), char(18), UserArea31, UserArea32, 3, 1, HostArea11, ' Boss setup '+
  LongStr(word(Arg12))+' ');
    UserArea95 := UserArea31;
    ProcessWindows(16, 1, 16, 8, ord(UserArea12));
    WriteAt(16, 0, UserArea8);
    WriteAt(16, 9, UserArea9);
    UserArea95 := UserArea32;
    TermKeysUpdateTermKeys16(2, 1, 'B', 'Boss comment');
    TermKeysUpdateTermKeys16(2, 2, 'O', 'Boss phone');
    TermKeysUpdateTermKeys16(2, 3, 'S', 'Boss device');
    TermKeysUpdateTermKeys16(2, 4, 'P', 'Boss prefix');
    TermKeysUpdateTermKeys16(2, 5, 'A', 'Boss password');
    TermKeysUpdateTermKeys16(2, 6, 'Y', 'Boss synch');
    TermKeysUpdateTermKeys16(2, 7, 'U', 'Boss autodial');
    TermKeysUpdateTermKeys16(2, 8, 'D', 'Boss baudrate');
    UserArea95 := UserArea33;
    WriteAt(18, 1, CnstArea49View[Arg12]);
    WriteAt(18, 2, PbSeArea375View[Arg12]);
    WriteAt(18, 3, DeviDialGetError(ord(CnstArea84View[Arg12].a)));
    WriteAt(18, 4, CnstArea12View[HostArea39View[Arg12].a].a);
    WriteAt(18, 5, TermKeysGetTermKeys28(CnstArea85View[Arg12]));
    WriteAt(18, 6, YesNo(boolean(CnstArea86View[Arg12].a)));
    WriteAt(18, 7, YesNo(HostArea42View[Arg12].a));
    WriteAt(18, 8, LongStr(PbSeArea377View[Arg12].a));
    Value3 := 1;
    repeat
      PbFiArea2 := 'BOSPAYUD';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));                 { Copy the data to the destination. }
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Small comment to describe the system';
      HelpArea2 := 'The data number for this Boss';
      HelpArea3 := 'Which device to use when dialing this Boss';
      HelpArea4 := 'What dial prefix to use when calling this Boss';
      HelpArea5 := 'The mail session password used when calling this Boss';
      HelpArea6 := 'Force your DOS system time to synchronise with Boss''s clock';
      HelpArea7 := 'Include this Boss in the autodial function';
      HelpArea8 := 'Minimum baudrate to use when logging on to your Boss';
      { Check the keyboard input. }
      LastKey := PickItem(1, 8, Value3, ord(UserArea34), 1, 15, 1);
      if LastKey=13 then begin
        case Value3 of
          1: begin
            SetuArea12 := GetTermEng3(18, 1, 16, CnstArea49View2[Arg12].a);
          end;
          2: begin
            SetuArea12 := GetTermEng3(18, 2, 25, PbSeArea375View2[Arg12].a);
          end;
          3: begin
            ShowDialogsDevice(50, CnstArea84View[Arg12].a);
            WriteAt(18, 3, DeviDialGetError(ord(CnstArea84View[Arg12].a)));
          end;
          4: begin
            ModemEdUpdateDial3(HostArea39View[Arg12].a);
            WriteAt(18, 4, PadRight(CnstArea12View[HostArea39View[Arg12].a].a, 30));
          end;
          5: begin
            UserArea7 := 0;
            repeat
              SetuArea12 := GetTermEng3(18, 5, 8, CnstArea85View2[Arg12].a);
            until (SetuArea12=27) or DialogsAllocBufferPassword(CnstArea85View3[Arg12], 8, 1);
            UserArea7 := 1;
            WriteAt(18, 5, TermKeysGetTermKeys28(CnstArea85View[Arg12]));
          end;
          6: begin
            ToggleYesNo(18, 6, CnstArea86View[Arg12].a);
          end;
          7: begin
            ToggleYesNo(18, 7, HostArea42View[Arg12].a);
          end;
          8: begin
            UpdateCallStat(20, PbSeArea377View[Arg12].a);
            WriteAt(18, 8, LongStr(PbSeArea377View[Arg12].a)+'     ');
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
  end;


  procedure UpdateUserCfg17;

    function GetUserCfg5(Arg13: byte): TStr20;

    begin
      if Arg13<>0 then begin
        GetUserCfg5 := 'Dial every Boss   ';
      end else begin
        GetUserCfg5 := 'Dial until connect';
      end;
    end;


  begin
    UpdateWindows;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-30, 6, char(CentreCol+20), char(16), UserArea31, UserArea32, 3, 1, HostArea11, ' Choose Boss ');
    UserArea95 := UserArea31;
    ProcessWindows(9, 1, 9, 9, ord(UserArea12));
    WriteAt(9, 0, UserArea8);
    WriteAt(9, 10, UserArea9);
    for CallArea4 := 1 to 8 do begin
      TermKeysUpdateTermKeys16(2, ord(CallArea4Ch), chr(CallArea4+48), 'Boss '+LongStr(CallArea4));
      WriteColourAt(11, ord(CallArea4Ch), UserArea33, CnstArea49View[CallArea4]);
    end;
    TermKeysUpdateTermKeys16(2, 9, 'D', 'Dial');
    { Display the text with its screen attribute. }
    WriteColourAt(11, 9, UserArea33, GetUserCfg5(ord(UserArea59)));
    ProtArea3 := 1;
    repeat
      PbFiArea2 := '12345678D';
      move(UserArea16, UserArea18, ord(PbFiArea2Ch));
      SetHelpTopic('POINTSYS.HLP', '^hBoss setup^n');
      UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
      HelpArea := 'Primary Boss';
      for CallArea4 := 2 to 8 do begin
        CnstArea27View[CallArea4] := 'Alternate Boss setup';
      end;
      HelpArea9 := 'Default dial type when using command line';
      { Check the keyboard input. }
      LastKey := PickItem(1, 9, ProtArea3, ord(UserArea34), 1, 8, 1);
      if LastKey=13 then begin
        if ProtArea3=9 then begin
          UserArea59 := not UserArea59;
          WriteColourAt(11, 9, UserArea33, GetUserCfg5(ord(UserArea59)));
        end else begin
          UserCfgSetConnect(ProtArea3);
          WriteColourAt(11, ProtArea3, UserArea33, PadRight(CnstArea49View[ProtArea3], 16));
        end;
        LastKey := 0;
      end;
    until LastKey=27;                                                 { Check the keyboard input. }
    CloseWindow;
    UpdateWindows2;
  end;


  function GetUserCfg6(Arg12: byte): TStr20;

  begin
    case Arg12 of
      0: begin
        GetUserCfg6 := 'Auto           ';
      end;
      1: begin
        GetUserCfg6 := 'Only EMSI      ';
      end;
      2: begin
        GetUserCfg6 := 'Only Yoohoo/2U2';
      end;
    end;
  end;


  procedure UpdateUserCfg18;

  begin
    HelpArea := 'Name of your system to be presented on the sysops screen';
    HelpArea2 := 'Define address and usernames to use in mail transfers';
    HelpArea3 := 'Configure up to 8 Boss''s systems to call';
    HelpArea4 := 'Nodelist setup, a nodelist is a list of email-address''s, names and phone-numbers';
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
    HelpArea15 := 'Where files received will be stored';
    HelpArea16 := 'Directory where all outgoing mail packages files is saved';
    HelpArea17 := 'Scan this list and use password when calling a system other than your Boss';
    HelpArea18 := 'Command to start up a mail editor inside the point system';
    HelpArea19 := 'Command to import new mail to point system';
    HelpArea20 := 'Command to export mail from point system';
    HelpArea21 := 'When you get incoming mail/files this program will be started, Swap out = !M';
  end;


begin
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea31, UserArea32, 3, 0, HostArea11, ' Point system ');
  UserArea95 := UserArea31;
  ProcessWindows(17, 1, 17, 21, ord(UserArea12));
  WriteAt(17, 0, UserArea8);
  WriteAt(17, 22, UserArea9);
  UserArea95 := UserArea32;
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
  TermKeysUpdateTermKeys16(2, 15, 'U', 'Inbound');
  TermKeysUpdateTermKeys16(2, 16, 'O', 'Outbound');
  TermKeysUpdateTermKeys16(2, 17, 'W', 'Password file');
  TermKeysUpdateTermKeys16(2, 18, 'L', 'Mail editor');
  TermKeysUpdateTermKeys16(2, 19, 'T', 'Import');
  TermKeysUpdateTermKeys16(2, 20, 'X', 'Export');
  TermKeysUpdateTermKeys16(2, 21, 'F', 'After mail');
  UserArea95 := UserArea33;
  WriteAt(19, 1, UserArea64);
  WriteAt(19, 2, TermKeysGetTermKeys9(CnstArea19View[FidoArea22].a));
  WriteAt(19, 7, LongStr(word(FidoArea24)));
  WriteAt(19, 8, GetUserCfg6(UserArea72));
  WriteAt(19, 9, YesNo(boolean(UserArea61)));
  WriteAt(19, 10, YesNo(boolean(UserArea62)));
  WriteAt(19, 11, YesNo(boolean(UserArea70)));
  WriteAt(19, 12, YesNo(boolean(UserArea60)));
  WriteAt(19, 13, YesNo(boolean(UserArea71)));
  WriteAt(19, 14, YesNo(UserArea65));
  WriteAt(19, 15, UserArea63);
  WriteAt(19, 16, NodeArea10);
  WriteAt(19, 17, FidoArea23);
  WriteAt(19, 18, UserArea66);
  WriteAt(19, 19, UserArea67);
  WriteAt(19, 20, UserArea68);
  WriteAt(19, 21, UserArea69);
  repeat
    PbFiArea2 := 'YMBNEVRHASIZKDUOWLTXF';
    move(UserArea16, UserArea18, ord(PbFiArea2Ch));                   { Copy the data to the destination. }
    SetHelpTopic('POINTSYS.HLP', '');
    UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
    UpdateUserCfg18;
    LastKey := PickItem(1, 21, UserArea89, ord(UserArea34), 1, 16, 1);
    if LastKey=13 then begin
      case UserArea89 of
        1: begin
          if SetuArea10<>187 then begin
            ShowDialogsConfiguration;
          end else begin
            SetuArea12 := WinPickGetWinPick22(19, 1, UserArea33, char(SetuArea20), 30, UserArea64, SetuArea);
          end;
        end;
        2: begin
          ModemEdUpdateAddress(FidoArea22, 0);
          WriteAt(19, 2, PadRight(TermKeysGetTermKeys9(CnstArea19View[FidoArea22].a), 20));
          UpdateUserCfg18;
        end;
        3: begin
          UpdateUserCfg17;
        end;
        4: begin
          ModemEdUpdateSetup2;
        end;
        5: begin
          UpdateWindows;
          { Save the screen for the dialogue. }
          OpenWindow(7, 6, char(74), char(19), UserArea31, UserArea32, 1, 2, HostArea11, ' Phone convert ');
          SetuArea12 := 0;
          WriteColourAt(5, 1, UserArea32, 'Strip        Access code/PIN           Add before');
          for CallArea4 := 1 to 10 do begin
            WriteColourAt(2, CallArea4+1, ModeArea39, NumberField(CallArea4, 2));
            WriteColourAt(5, CallArea4+1, UserArea33, CnstArea87View[CallArea4]);
            WriteAt(18, CallArea4+1, CnstArea88View[CallArea4]);
            WriteAt(44, CallArea4+1, FidoArea23View[CallArea4]);
          end;
          PutCellAttr(2, 11, UserArea32);
          WriteColourAt(3, 12, ModeArea39, '*');                      { Display the text with its screen attribute. }
          WriteColourAt(18, 12, UserArea33, PbSeArea387);
          repeat
            PbFiArea2 := '1234567890*';
            move(UserArea16, UserArea18, ord(PbFiArea2Ch));
            SetHelpTopic('POINTSYS.HLP', '^hPhone convert^n');
            UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
            for CallArea4 := 1 to 10 do begin
              CnstArea27View[CallArea4] := 'Strip first this if first in number, then add a string';
            end;
            HelpArea11 := 'Which access code to use on international calls';
            { Check the keyboard input. }
            LastKey := PickItem(2, 11, UserArea90, ord(UserArea34), 2, 3, 1);
            if LastKey=13 then begin
              if UserArea90=11 then begin
                SetuArea12 := GetTermEng3(18, 12, 25, PbSeArea387);
              end else begin
                SetuArea12 := GetTermEng3(5, UserArea90+1, 12, CnstArea87View2[UserArea90].a);
                if SetuArea12=13 then begin
                  SetuArea12 := GetTermEng3(18, UserArea90+1, 25, CnstArea88View2[UserArea90].a);
                end;
                if SetuArea12=13 then begin
                  SetuArea12 := GetTermEng3(44, UserArea90+1, 12, FidoArea23View2[UserArea90].a);
                end;
              end;
              LastKey := 0;                                           { Check the keyboard input. }
            end;
          until LastKey=27;
          CloseWindow;
          UpdateWindows2;
          LastKey := 0;
          UpdateUserCfg18;
        end;
        6: begin
          UpdateWindows;
          { Save the screen for the dialogue. }
          OpenWindow(1, 3, char(80), char(21), UserArea31, UserArea32, 1, 0, HostArea11, ' Device control ');
          SetuArea12 := 0;
          WriteColourAt(2, 1, UserArea32, 'Flag    Device                Dial prefix');
          UserArea95 := UserArea33;
          for CallArea4 := 1 to 16 do begin
            WriteAt(2, CallArea4+1, CnstArea56View[CallArea4].a);
            WriteAt(10, CallArea4+1, DeviDialGetError(ord(CnstArea53View[CallArea4].a)));
            WriteAt(32, CallArea4+1, StrUtilGetStrUtil50(PadRight(CnstArea13View[CnstArea50View[CallArea4].a], 17)+'('+
  TermKeysGetTermKeys29(
    CnstArea12View[CnstArea50View[CallArea4].a].a)+')', 46));
          end;
          repeat
            for CallArea4 := 1 to 15 do begin
              CnstArea27View[CallArea4] := 'Select device and dial prefix for nodelist flag';
            end;
            HelpArea16 := 'Device and dial prefix to use if no match is found';
            SetHelpTopic('POINTSYS.HLP', '^hDevice control^n');       { Select help for this screen. }
            UserArea17 := longint(@SetupIntlUpdateSetupIntl15);
            LastKey := PickItem(2, 16, UserArea91, ord(UserArea34), 2, 7, 1);
            if LastKey=13 then begin
              if UserArea91<>16 then begin
                LastKey := GetTermEng3(2, UserArea91+1, 5, CnstArea56View[UserArea91].a);
              end;
              if LastKey=13 then begin
                ShowDialogsDevice(50, CnstArea53View[UserArea91].a);
                WriteAt(10, UserArea91+1, PadRight(DeviDialGetError(ord(CnstArea53View[UserArea91].a)), 20));
              end;
              if LastKey<>27 then begin                               { Check the keyboard input. }
                ModemEdUpdateDial3(CnstArea50View[UserArea91].a);
                WriteAt(32, UserArea91+1, PadRight(StrUtilGetStrUtil50(PadRight(
  CnstArea13View[CnstArea50View[UserArea91].a], 17)+'('+
    TermKeysGetTermKeys29(CnstArea12View[CnstArea50View[UserArea91].a].a)+')', 46), 46));
              end;
              LastKey := 0;
            end;
          until LastKey=27;
          CloseWindow;
          UpdateWindows2;
          LastKey := 0;                                               { Check the keyboard input. }
          UpdateUserCfg18;
        end;
        7: begin
          SetuArea12 := DrawWinPick3(19, 7, ord(UserArea33), SetuArea20, 3, 255, FidoArea24);
        end;
        8: begin
          inc(UserArea72);
          if UserArea72>2 then begin
            UserArea72 := 0;
          end;
          WriteAt(19, 8, GetUserCfg6(UserArea72));
        end;
        9: begin
          ToggleYesNo(19, 9, UserArea61);
        end;
        10: begin
          ToggleYesNo(19, 10, UserArea62);
        end;
        11: begin
          ToggleYesNo(19, 11, UserArea70);
        end;
        12: begin
          ToggleYesNo(19, 12, UserArea60);
        end;
        13: begin
          ToggleYesNo(19, 13, UserArea71);
        end;
        14: begin
          ToggleYesNo(19, 14, UserArea65);
        end;
        15: begin
          repeat
            UserArea6 := 1;
            SetuArea12 := WinPickGetWinPick22(19, 15, UserArea33, char(SetuArea20), 45, UserArea63, SetuArea-SetuArea2);
            UserArea6 := 0;
            UserArea63 := ApmiApmoGetApmiApmo9(TrimChars(UserArea63, [32]));
            WriteAt(19, 15, PadRight(UserArea63, 47));
          until TermScrFindDirectory(UserArea63);
        end;
        16: begin
          repeat
            UserArea6 := 1;
            SetuArea12 := WinPickGetWinPick22(19, 16, UserArea33, char(SetuArea20), 45, NodeArea10, SetuArea-SetuArea2);
            UserArea6 := 0;
            NodeArea10 := ApmiApmoGetApmiApmo9(TrimChars(NodeArea10, [32]));
            WriteAt(19, 16, PadRight(NodeArea10, 47));
          until TermScrFindDirectory(NodeArea10);
        end;
        17: begin
          UserArea6 := 1;
          SetuArea12 := GetTermEng3(19, 17, 12, FidoArea23);
          UserArea6 := 0;
        end;
        18: begin
          SetuArea12 := GetTermEng3(19, 18, 46, UserArea66);
        end;
        19: begin
          SetuArea12 := GetTermEng3(19, 19, 46, UserArea67);
        end;
        20: begin
          SetuArea12 := GetTermEng3(19, 20, 46, UserArea68);
        end;
        21: begin
          SetuArea12 := GetTermEng3(19, 21, 46, UserArea69View);
        end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey=27;
  LastKey := 0;
  CloseWindow;
end;

end.
