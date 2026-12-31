{ Com-port setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit PortCfg;
interface
uses Imports;
function GetUart(Arg3: byte): string;
procedure RunPortCfg2;
implementation

{ Dispatch on Arg3. }
function GetUart(Arg3: byte): string;

begin
  case Arg3 of
    0: begin
      GetUart := 'No device';
    end;
    1: begin
      GetUart := 'UART/Serial';
    end;
    2: begin
      GetUart := 'Interrupt 14h';
    end;
    3: begin
      GetUart := 'Fossil';
    end;
    4: begin
      GetUart := 'Digiboard';
    end;
    5: begin
      GetUart := 'CAPI 1.1 ISDN';
    end;
  end;
end;


{ Dispatch on PortArea2 and call OpenWindow, WriteColourAt. }
procedure RunPortCfg2;
var
  Value: byte;
  Temp: shortint;  { temp }

  { Update UserArea76, ImpoArea4, CallArea4 and call WriteAt. }
  procedure DrawPortCfg;

  begin
    UserArea76 := SetuArea17;
    if CnstAreaView[ord(ImpoArea4)].a=0 then begin
      ImpoArea4 := chr(1);
    end;
    for CallArea4 := 1 to 10 do begin
      WriteAt(24, CallArea4+1+1, RepeatChar(32, 52));
      WriteAt(1, CallArea4+1+1, ' '+PadRight(CnstAreaView2[CallArea4].a, 20));
      if CnstAreaView[CallArea4].a<>0 then begin
        if ord(ImpoArea4)=CallArea4 then begin
          { Display the text with its screen attribute. }
          WriteColourAt(1, CallArea4+1+1, ModeArea37, FileArea29);
        end;
        UserArea76 := SetuArea17;
        if CnstArea39View[CallArea4].a=1 then begin
          if DgroArea295<>0 then begin
            WriteAt(25, CallArea4+1+1, 'Test skipped');
          end else begin
            Temp := ClassifyUart(UserArea41View[ord(CnstArea5View[CallArea4].a)].a, 1);
            WriteAt(25, CallArea4+1+1, CnstArea114View[Temp]);
            if Temp=4 then begin
              if FifoStatus(UserArea41View[ord(CnstArea5View[CallArea4].a)].a) then begin
                PbFiArea2 := 'FIFO';
              end else begin
                PbFiArea2 := 'fifo';
              end;
              WriteAt(32, CallArea4+1+1, PbFiArea2);
            end;
          end;
          WriteAt(55, CallArea4+1+1, '$'+VideHelpGetVideHelp2(UserArea41View[ord(CnstArea5View[CallArea4].a)].a)+'    '+
  NumberField(word(ord(
    UserArea43View[ord(CnstArea5View[CallArea4].a)].a)), 2)+'    $'+VideHelpGetVideHelp3(ImpoArea4View2[ord(
  CnstArea5View[CallArea4].a)].a));
        end else begin
          WriteAt(25, CallArea4+1+1, GetUart(CnstArea39View[CallArea4].a));
        end;
        WriteAt(40, CallArea4+1+1, LongStr(word(ord(CnstArea5View[CallArea4].a)))+' '+NumberField(
  ImpoArea4View[CallArea4].a, 6)+
    '  '+LongStr(word(CnstArea6View[CallArea4].a))+CnstArea7View[CallArea4].a+LongStr(word(ord(
  CnstArea8View[CallArea4].a))));
      end;
    end;
  end;


  { Copy data from HostArea11 to HostArea27. }
  procedure ShowPortCfgAddress;
  var
    Value2: byte;
    Temp2: shortint;

  begin
    Value2 := 1;
    WinPickUpdateWinPick17;
    { Save the screen for the dialogue. }
    OpenWindow(CentreCol-16, 7, char(CentreCol+14), char(18), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Configure comports ');
    WriteAt(9, 1, 'Address  IRQ  Vector');
    UserArea76 := UserArea26;
    WriteAt(0, 2, 'Ã'+RepeatChar(ord(UserArea10), 29)+'´');
    WriteAt(7, 2, 'Â');
    WriteAt(7, 11, ModeArea3);
    ProcessWindows(7, 3, 7, 10, ord(DialArea4));
    for CallArea4 := 1 to 8 do begin
      WriteColourAt(2, CallArea4+1+1, UserArea28, 'COM'+LongStr(CallArea4));
      PutCellAttr(5, CallArea4+1+1, ModeArea37);
      { Display the text with its screen attribute. }
      WriteColourAt(9, CallArea4+1+1, SetuArea17, '$'+VideHelpGetVideHelp2(UserArea41View[CallArea4].a)+'    '+
  NumberField(word(ord(
    UserArea43View[CallArea4].a)), 2)+'    $'+VideHelpGetVideHelp3(ImpoArea4View2[CallArea4].a));
    end;
    FormatHelpListFiles(6);
    repeat
      SetHelpTopic('COMMUNIC.HLP', '^hConfigure comports^n');
      ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
      PbFiArea2 := '12345678';
      move(HostArea11, HostArea27, ord(PbFiArea2Ch));
      LastKey := PickItem(3, 8, Value2, ord(ModeArea38), 1, 6, 1);
      if LastKey=13 then begin                                        { Check the keyboard input. }
        with PView(@UserArea41View[Value2].a)^ do begin
          Value := 1;
          SetuArea8 := 1;
          WinPArea12 := false;
          PbFiArea2 := VideHelpGetVideHelp2(FieldWord);
          LastKey := WinPickGetWinPick22(10, Value2+1+1, SetuArea17, char(SetuArea18), 4, PbFiArea2, FileArea9);
          FieldWord := UppercaseVideHelp(PbFiArea2);
          WriteColourAt(9, Value2+1+1, SetuArea17, '$'+VideHelpGetVideHelp2(FieldWord));
          PbFiArea2 := LongStr(word(FieldValue));
          if LastKey=13 then begin                                    { Check the keyboard input. }
            LastKey := WinPickGetWinPick22(18, Value2+1+1, SetuArea17, char(SetuArea18), 2, PbFiArea2, FileArea9);
          end;
          FieldValue := LeadingNumber(PbFiArea2);
          if (FieldValue<2) or (FieldValue=8) then begin
            FieldValue := 3;
          end;
          if FieldValue>15 then begin
            FieldValue := 15;
          end;
          { Display the text with its screen attribute. }
          WriteColourAt(18, Value2+1+1, SetuArea17, NumberField(word(FieldValue), 2));
          if FieldValue<8 then begin
            PbFiArea2 := VideHelpGetVideHelp3(FieldValue+8);
          end else begin
            PbFiArea2 := VideHelpGetVideHelp3(FieldValue+104);
          end;
          FieldValue2 := UppercaseVideHelp(PbFiArea2);
          WriteColourAt(25, Value2+1+1, SetuArea17, VideHelpGetVideHelp3(FieldValue2));
        end;
        SetuArea8 := 0;
        WinPArea12 := true;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    WinPickUpdateWinPick18;
    if PortArea=0 then begin
      RunTermEng7;
    end;
    for Temp2 := 0 to 7 do begin
      CnstArea42View[Temp2] := UserArea41View[Temp2+1].a;
      CnstArea43View[Temp2] := UserArea43View[Temp2+1].a;
      CnstArea44View[Temp2] := ImpoArea4View2[Temp2+1].a;
    end;
    if PortArea=0 then begin
      ReportTermEngAddress(1);
    end;
    DrawPortCfg;
  end;


  { Write "Select costfile" and other text. }
  procedure PortCfgUpdatePortCfg3(Arg12: byte);

    { Call WriteAt. }
    procedure DrawPortCfg2(Arg13: byte);

    begin
      UserArea76 := SetuArea17;
      with PView2(@CnstArea39View[Arg13].a)^ do begin
        WriteAt(39, 4, PadRight(LongStr(FieldCount), 6));
        WriteAt(39, 6, LongStr(word(FieldValue3))+','+LongStr(word(FieldValue4))+','+FieldCh);
        WriteAt(39, 10, LongStr(FieldWord2)+'  ');
        WriteAt(39, 12, OnOff(boolean(FieldValue5)));
        WriteAt(39, 13, OnOff(boolean(FieldValue6)));
        WriteAt(39, 14, LongStr(word(FieldValue7))+' ');
        WriteAt(39, 15, YesNo(boolean(FieldValue8)));
        WriteAt(39, 16, YesNo(boolean(FieldValue9)));
      end;
    end;


    { Write "Select costfile" and other text. }
    procedure PortCfgClosePort;

    begin
      with PView3(@CnstArea39View[Arg12].a)^ do begin
        { Display the text with its screen attribute. }
        WriteColourAt(39, 19, SetuArea17, PadRight(copy(StarArea44View[FieldValue10], 1, 36), 37));
        if StarArea44View4[FieldValue10].a>36 then begin
          WriteAt(75, 19, #16);
        end;
      end;
    end;


  begin
    OpenWindow(CentreCol-39, 1, char(CentreCol+40), char(23), UserArea26, UserArea28, 3, 0, UserArea27, ' Device setup ');
    UserArea76 := UserArea26;
    WriteAt(37, 0, ModeArea2);
    ProcessWindows(37, 1, 37, 21, ord(DialArea4));
    WriteAt(37, 22, ModeArea3);
    UserArea76 := UserArea28;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'Serial interface');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'Comport');
    TermKeysUpdateTermKeys16(2, 3, 'D', 'Device name');
    TermKeysUpdateTermKeys16(2, 4, 'B', 'Baudrate');
    TermKeysUpdateTermKeys16(2, 5, 'L', 'Lock port');
    TermKeysUpdateTermKeys16(2, 6, 'T', 'Databits / Stopbits / Parity');
    TermKeysUpdateTermKeys16(2, 7, 'P', 'Phonebook');
    WriteAt(47, 7, '.FON');
    TermKeysUpdateTermKeys16(2, 8, 'F', 'Costfile');
    TermKeysUpdateTermKeys16(2, 9, 'E', 'Receive buffer size');
    TermKeysUpdateTermKeys16(2, 10, 'Z', 'Transmit buffer size');
    TermKeysUpdateTermKeys16(2, 11, 'X', 'Software flow control (Xon/Xoff)');
    TermKeysUpdateTermKeys16(2, 12, 'W', 'Hardware flow control (CTS/RTS)');
    TermKeysUpdateTermKeys16(2, 13, 'H', 'Hardware flow control (DSR/DTR)');
    TermKeysUpdateTermKeys16(2, 14, 'U', 'Use 16550 fifo if available');
    TermKeysUpdateTermKeys16(2, 15, 'K', 'Keep 16550 fifo on in shell');
    TermKeysUpdateTermKeys16(2, 16, 'R', 'RTS low while writing');
    TermKeysUpdateTermKeys16(2, 17, 'A', 'Auto RTS low trigger');
    TermKeysUpdateTermKeys16(2, 18, 'I', 'Carrier detect mask');
    TermKeysUpdateTermKeys16(2, 19, 'G', 'Init string');
    TermKeysUpdateTermKeys16(2, 20, 'O', 'Restore port on close');
    TermKeysUpdateTermKeys16(2, 21, 'N', 'Close port in shell');
    DrawPortCfg2(Arg12);
    with PView4(@CnstArea39View[Arg12].a)^ do begin
      WriteAt(39, 1, GetUart(FieldValue11));
      WriteAt(39, 2, LongStr(word(FieldValue12)));
      WriteAt(39, 3, FieldText);
      WriteAt(39, 4, LongStr(FieldCount2));
      WriteAt(39, 5, YesNo(boolean(FieldValue13)));
      WriteAt(39, 6, LongStr(word(FieldValue14))+','+LongStr(word(FieldValue15))+','+FieldCh2);
      WriteAt(39, 7, FieldText2);
      WriteAt(39, 8, CnstArea82View[ord(FieldCh3)]);
      WriteAt(39, 9, LongStr(FieldWord3));
      WriteAt(39, 11, OnOff(boolean(FieldValue16)));
      WriteAt(39, 17, LongStr(word(FieldValue17)));
      WriteAt(39, 18, LongStr(word(FieldValue18)));
      WriteAt(39, 20, YesNo(boolean(FieldValue19)));
      WriteAt(39, 21, YesNo(boolean(FieldValue20)));
      PortCfgClosePort;
      repeat
        PbFiArea2 := 'SCDBLTPFEZXWHUKRAIGON';
        move(HostArea11, HostArea27, ord(PbFiArea2Ch));               { Copy the data to the destination. }
        SetHelpTopic('COMMUNIC.HLP', '^hDevice setup^n');
        ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
        FormatHelpListFiles(5);
        LastKey := PickItem(1, 21, PortArea3, ord(ModeArea38), 1, 36, 1);
        if LastKey=13 then begin
          case PortArea3 of
            1: begin
              inc(FieldValue11);
              if FieldValue11>5 then begin
                FieldValue11 := 0;
              end;
              WriteAt(39, 1, PadRight(GetUart(FieldValue11), 20));
              case FieldValue11 of
                0: begin
                  FieldCount2 := 2400;
                end;
                1: begin
                  FieldCount2 := 38400;
                end;
                2: begin
                  FieldCount2 := 9600;
                end;
                3: begin
                  FieldCount2 := 38400;
                end;
                4: begin
                  FieldCount2 := 38400;
                end;
                5: begin
                  FieldCount2 := 64000;
                end;
              end;
              if FieldValue11<>1 then begin
                if FieldCh2 in ['M', 'S'] then begin
                  FieldCh2 := chr(78);
                end;
                FieldValue21 := 0;
                FieldValue22 := 0;
                FieldValue23 := 0;
                FieldValue24 := 0;
              end else begin
                FieldValue21 := 1;
                FieldValue22 := 0;
                FieldValue23 := 14;
                FieldValue24 := 0;
              end;
              DrawPortCfg2(Arg12);
            end;
            2: begin
              ModemEdUpdateModemEd11(ord(ScreenCols)-20, FieldValue12);
              { Display the text with its screen attribute. }
              WriteColourAt(39, 2, SetuArea17, LongStr(word(FieldValue12)));
            end;
            3: begin
              UserArea12 := GetTermEng3(39, 3, 20, FieldData);
            end;
            4: begin
              ModemEdUpdateSelect4(ord(ScreenCols)-20, FieldCount2, FieldValue11);
              WriteColourAt(39, 4, SetuArea17, LongStr(FieldCount2)+'      ');
            end;
            5: begin
              ToggleYesNo(39, 5, FieldValue13);
            end;
            6: begin
              ModemEdUpdateModemEd12(ord(ScreenCols)-20, FieldValue14);
              { Display the text with its screen attribute. }
              WriteColourAt(39, 6, SetuArea17, LongStr(word(FieldValue14)));
              ModemEdUpdateModemEd13(ord(ScreenCols)-20, FieldValue15);
              WriteColourAt(41, 6, SetuArea17, LongStr(word(FieldValue15)));
              ModemEdUpdateModemEd14(ord(ScreenCols)-20, FieldCh2, FieldValue11);
              WriteColourAt(43, 6, SetuArea17, FieldCh2);
            end;
            7: begin
              if TermKeysGetTermKeys22(2) then begin
                ModemEdUpdateModemEd9(FieldValue25);
                WriteColourAt(39, 7, SetuArea17, PadRight(FieldText2, 8));
              end;
            end;
            8: begin
              CallArea4 := ord(ShowDialogs2('Select costfile', PbSeArea374, UserArea49, UserArea50, 0, 1));
              if CallArea4>0 then begin
                FieldCh3 := CallArea4Ch;
                { Display the text with its screen attribute. }
                WriteColourAt(39, 8, SetuArea17, PadRight(CnstArea82View[CallArea4], 12));
              end;
            end;
            9: begin
              UserArea12 := DrawWinPick4(39, 9, ord(SetuArea17), SetuArea18, 5, 20480, FieldWord3);
              if FieldWord3<2048 then begin
                FieldWord3 := 2048;
              end;
              WriteAt(39, 9, LongStr(FieldWord3)+'    ');
            end;
            10: begin
              UserArea12 := DrawWinPick4(39, 10, ord(SetuArea17), SetuArea18, 5, 20480, FieldWord4);
              if FieldWord4<2048 then begin
                FieldWord4 := 2048;
              end;
              WriteAt(39, 10, LongStr(FieldWord4)+'    ');
            end;
            11: begin
              ToggleOnOff(39, 11, FieldValue16);
              TermKeysUpdateTermKeys19('Software flowcontrol turned '+OnOff(boolean(FieldValue16)), 1);
            end;
            12: begin
              ToggleOnOff(39, 12, FieldValue21);
              TermKeysUpdateTermKeys19('Hardware flowcontrol turned '+OnOff(boolean(FieldValue21)), 1);
            end;
            13: begin
              if FieldValue22=0 then begin
                CallArea4 := ShowDialogs('Do not enable DSR/DTR unless you are 100% sure you need it',
    'No, I am not sure what DSR/DTR do', 'Ignore warning', 0, 1);
              end else begin
                CallArea4 := 2;
              end;
              if CallArea4=2 then begin
                ToggleOnOff(39, 13, FieldValue22);
              end;
            end;
            14: begin
              UserArea12 := DrawWinPick3(39, 14, ord(SetuArea17), SetuArea18, 2, 14, FieldValue23);
              if not (FieldValue23 in [1, 4, 8, 14]) then begin
                FieldValue23 := 0;
              end;
              WriteAt(39, 14, LongStr(word(FieldValue23))+' ');
            end;
            15: begin
              ToggleYesNo(39, 15, FieldValue24);
            end;
            16: begin
              ToggleYesNo(39, 16, FieldValue26);
            end;
            17: begin
              UserArea12 := DrawWinPick3(39, 17, ord(SetuArea17), SetuArea18, 2, 50, FieldValue17);
              WriteAt(39, 17, LongStr(word(FieldValue17))+' ');
            end;
            18: begin
              UserArea12 := DrawWinPick3(39, 18, ord(SetuArea17), SetuArea18, 3, 128, FieldValue18);
              if not (FieldValue18 in [1..2, 4, 8, 16, 32, 64, 128]) then begin
                FieldValue18 := 128;
              end;
              PortMask := FieldValue18;
              UserArea76 := SetuArea17;
              WriteAt(39, 18, LongStr(word(FieldValue18))+'  ');
            end;
            19: begin
              ModemEdGetSend(FieldValue27, 0);
              PortCfgClosePort;
            end;
            20: begin
              ToggleYesNo(39, 20, FieldValue19);
            end;
            21: begin
              ToggleYesNo(39, 21, FieldValue20);
            end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey=27;
    end;
    CloseWindow;
    DrawPortCfg;
    LastKey := 0;
  end;


begin
  Value := 0;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-38, 4, char(CentreCol+38), char(22), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Communications setup ');
  WriteColourAt(2, 1, UserArea28, 'Device name            Device       Port  Baud  Com  Address  IRQ  Vector');
  TermKeysUpdateTermKeys16(2, 14, 'C', 'Configure comports');
  TermKeysUpdateTermKeys16(2, 15, 'H', 'Check IRQ');
  TermKeysUpdateTermKeys16(2, 16, 'S', 'Set default values');
  TermKeysUpdateTermKeys16(2, 17, 'A', 'Auto installation');
  WriteColourAt(23, 0, UserArea26, ModeArea2);
  WriteAt(23, 18, ModeArea3);
  ProcessWindows(23, 1, 23, 17, ord(DialArea4));
  WriteAt(1, 2, RepeatChar(ord(UserArea10), 75));
  WriteAt(0, 2, UserArea11);
  WriteAt(76, 2, SmarArea3);
  WriteAt(23, 2, 'Å');
  WriteAt(1, 13, RepeatChar(ord(UserArea10), 75));
  WriteAt(0, 13, UserArea11);
  WriteAt(76, 13, SmarArea3);
  WriteAt(23, 13, 'Å');
  DrawPortCfg;
  { Display the text with its screen attribute. }
  WriteColourAt(33, 14, char(8), 'Async Professional 2.03 enhanced');
  WriteColourAt(25, 17, UserArea28, FileArea29+' = Default device');
  PutCellAttr(25, 17, ModeArea37);
  repeat
    UserArea15 := 67;
    ModeArea30 := 72;
    ModeArea31 := 83;
    ModeArea32 := 65;
    SetHelpTopic('COMMUNIC.HLP', '');
    ModeArea12 := longint(@SetupIntlUpdateSetupIntl15);
    FormatHelpListFiles(4);
    ModeArea := 1;
    ModeArea35 := 32;
    SetuArea9 := 0;
    HostArea26 := 0;
    { Check the keyboard input. }
    LastKey := PickItem(3, 15, PortArea2, ord(ModeArea38), 1, 22, 1);
    if (LastKey=13) or (LastKey=32) then begin
      if (LastKey=32) and ((PortArea2<=#10) and (CnstAreaView[ord(PortArea2)].a<>0)) then begin
        WriteColourAt(1, ord(ImpoArea4)+1+1, SetuArea17, ' ');
        ImpoArea4 := PortArea2;
        WriteColourAt(1, ord(ImpoArea4)+1+1, ModeArea37, FileArea29);
        if PortArea=0 then begin
          RunTermEng7;
          TermEngUpdateTermEng30(ImpoArea4);
          ReportTermEngAddress(1);
        end;
        DrawPortCfg;
      end else if LastKey<>32 then begin
        case PortArea2 of
          #1..#10: begin
            PortCfgUpdatePortCfg3(ord(PortArea2));
            if (ExtPArea30=ImpoArea4) and (PortArea=0) then begin
              RunTermEng7;
              TermEngUpdateTermEng30(ExtPArea30);
              ReportTermEngAddress(1);
            end;
          end;
          #12: begin
            WinPickUpdateWinPick17;
            ShowPortCfgAddress;
            if (Value<>0) and (PortArea=0) then begin
              RunTermEng7;
              TermEngUpdateTermEng30(ExtPArea30);
              ReportTermEngAddress(1);
            end;
            WinPickUpdateWinPick18;
          end;
          #13: begin
            if PortArea=0 then begin
              WinPickUpdateWinPick17;
              RunTermEng7;
              { Save the screen for the dialogue. }
              OpenWindow(CentreCol-35, 10, char(CentreCol+35), char(20), UserArea26, UserArea28, 3, 1, UserArea27,
  ' Check IRQ ');
              PbFiArea2Ch := chr(0);
              RunIrqProbe(PbFiArea2, 255);
              LastKey := ScreSaveGetScreSave;
              ReportTermEngAddress(1);
              LastKey := 0;
              CloseWindow;
              WinPickUpdateWinPick18;
            end else begin
              TermKeysUpdateTermKeys19('Not available when only configuring', 1);
            end;
          end;
          #14: begin
            if ConfirmChoice('Lose all current COM-settings ?', 0, 0) then begin
              PbServUpdateModem2;
              DrawPortCfg;
            end;
          end;
          #15: begin
            RunTermEng7;
            PbServGetPbServ;
            TermEngUpdateTermEng30(ImpoArea4);
            ReportTermEngAddress(1);
          end;
        end;
      end;
    end;
  until LastKey=27;                                                   { Check the keyboard input. }
  CloseWindow;
end;

end.
