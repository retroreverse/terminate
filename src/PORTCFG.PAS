{ Com-port setup. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,R-,S-,V-,X+}
unit PortCfg;
interface
uses Overlay, Dos, TTypes, TermVars, TermCnst;
procedure RunPortCfg2;
implementation
uses IrqProbe, Config, TermHelp, Dialogs, InfoText, TermUtil, ApUart, HelpList, LoginMac, WinPick, KeyInput, Windows,
  MenuFmt, StrUtil, HexTools, OpCrt;
type
  TBlock12=record case byte of 0: (f: byte); 1: (x: array[1..12] of byte) end;
  TBlock13=record case byte of 0: (f: byte); 1: (x: array[1..13] of byte) end;
  TBlock14=record case byte of 0: (f: byte); 1: (x: array[1..14] of byte) end;
  TVariantFieldRec=record case word of 0: (ItemIndex: integer);
    1: (Filler: array[1..2] of byte; ItemValue: byte);
    2: (Filler2: array[1..3] of byte; ItemValue2: byte) end;
  TBlock4=record case byte of 0: (f: TVariantFieldRec); 1: (x: array[1..4] of byte) end;
  TBlock42=record case byte of 0: (f: byte); 1: (x: array[1..4] of byte) end;
  TBlock43=record case byte of 0: (f: integer); 1: (x: array[1..4] of byte) end;
  TBlock51=record case byte of 0: (f: byte); 1: (x: array[1..51] of byte) end;
  TVariantFieldRec2=record case word of 0: (Filler3: array[1..23] of byte; ItemCount: longint);
    1: (Filler4: array[1..28] of byte; ItemValue3: byte);
    2: (Filler5: array[1..29] of byte; ItemCh: char);
    3: (Filler6: array[1..30] of byte; ItemValue4: byte);
    4: (Filler7: array[1..33] of byte; ItemWord: word);
    5: (Filler8: array[1..36] of byte; ItemValue5: byte);
    6: (Filler9: array[1..37] of byte; ItemValue6: byte);
    7: (Filler10: array[1..38] of byte; ItemValue7: byte);
    8: (Filler11: array[1..39] of byte; ItemValue8: byte);
    9: (Filler12: array[1..40] of byte; ItemValue9: byte) end;
  TBlock56=record case byte of 0: (f: TVariantFieldRec2); 1: (x: array[1..56] of byte) end;
  TVariantFieldRec3=record case word of 0: (Filler13: array[1..43] of byte; ItemValue10: byte) end;
  TBlock562=record case byte of 0: (f: TVariantFieldRec3); 1: (x: array[1..56] of byte) end;
  TVariantFieldRec4=record case word of 0: (ItemValue11: byte);
    1: (Filler14: array[1..1] of byte; ItemValue12: byte);
    2: (Filler15: array[1..2] of byte; ItemField: TStr53);
    3: (Filler16: array[1..2] of byte; ItemField2: TStr20);
    4: (Filler17: array[1..23] of byte; ItemCount2: longint);
    5: (Filler18: array[1..23] of byte; ItemValue13: byte);
    6: (Filler19: array[1..27] of byte; ItemValue14: byte);
    7: (Filler20: array[1..28] of byte; ItemValue15: byte);
    8: (Filler21: array[1..29] of byte; ItemCh2: char);
    9: (Filler22: array[1..29] of byte; ItemValue16: byte);
    10: (Filler23: array[1..30] of byte; ItemValue17: byte);
    11: (Filler24: array[1..31] of byte; ItemWord2: word);
    12: (Filler25: array[1..31] of byte; ItemValue18: byte);
    13: (Filler26: array[1..31] of byte; ItemIndex2: integer);
    14: (Filler27: array[1..33] of byte; ItemValue19: byte);
    15: (Filler28: array[1..33] of byte; ItemIndex3: integer);
    16: (Filler29: array[1..33] of byte; ItemWord3: word);
    17: (Filler30: array[1..35] of byte; ItemValue20: byte);
    18: (Filler31: array[1..36] of byte; ItemValue21: byte);
    19: (Filler32: array[1..37] of byte; ItemValue22: byte);
    20: (Filler33: array[1..38] of byte; ItemValue23: byte);
    21: (Filler34: array[1..39] of byte; ItemValue24: byte);
    22: (Filler35: array[1..40] of byte; ItemValue25: byte);
    23: (Filler36: array[1..41] of byte; ItemValue26: byte);
    24: (Filler37: array[1..42] of byte; ItemValue27: byte);
    25: (Filler38: array[1..43] of byte; ItemValue28: byte);
    26: (Filler39: array[1..44] of byte; ItemValue29: byte);
    27: (Filler40: array[1..45] of byte; ItemValue30: byte);
    28: (Filler41: array[1..46] of byte; ItemField3: TStr9);
    29: (Filler42: array[1..46] of byte; ItemValue31: byte);
    30: (Filler43: array[1..55] of byte; ItemValue32: byte) end;
  TBlock563=record case byte of 0: (f: TVariantFieldRec4); 1: (x: array[1..56] of byte) end;
  TBlock564=record case byte of 0: (f: byte); 1: (x: array[1..56] of byte) end;
  TBlock565=record case byte of 0: (f: char); 1: (x: array[1..56] of byte) end;
  TBlock566=record case byte of 0: (f: longint); 1: (x: array[1..56] of byte) end;
  TDataFile=file of byte;
  TDataView=record case word of 0: (ItemValue33: byte) end;
  PString=^string;
  PDataView=^TDataView;
var
  UartNamesBuffer: array[0..5459] of TBlock12 absolute UartNames;
  PortBuf4Buffer: array[0..5039] of TBlock13 absolute PortBuf4;
  DeviceNamesBuffer: array[0..4679] of TBlock14 absolute DeviceNames;
  PortIrqsBuffer: array[0..65519] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..65519] of byte absolute PortControls;
  PortAddressesBuffer: array[0..32759] of integer absolute PortAddresses;
  InfoFlag14Buffer2: array[0..16379] of TBlock4 absolute InfoFlag14;
  InfoFlag15Buffer: array[0..16379] of TBlock42 absolute InfoFlag15;
  InfoBuf13Buffer2: array[0..16379] of TBlock42 absolute InfoBuf13;
  InfoFlag14Buffer: array[0..16379] of TBlock43 absolute InfoFlag14;
  ConfNum6Buffer: array[0..1283] of TBlock51 absolute ConfNum6;
  PortFlag4Buffer4: array[0..1169] of TBlock56 absolute PortFlag4;
  PortFlag4Buffer5: array[0..1169] of TBlock562 absolute PortFlag4;
  PortFlag4Buffer6: array[0..1169] of TBlock563 absolute PortFlag4;
  PortFlag4Buffer3: array[0..1169] of TBlock564 absolute PortFlag4;
  ConfFlag32Buffer: array[0..1169] of TBlock564 absolute ConfFlag32;
  StarFlag15Buffer: array[0..1169] of TBlock564 absolute StarFlag15;
  ConfFlag40Buffer: array[0..1169] of TBlock564 absolute ConfFlag40;
  ConfNum4Buffer: array[0..1169] of TBlock564 absolute ConfNum4;
  ConfFlag41Buffer2: array[0..1169] of TBlock565 absolute ConfFlag41;
  InfoBuf13Buffer: array[0..1169] of TBlock566 absolute InfoBuf13;
  PortFlagValue: byte absolute PortFlag;
  WinPFlag6Value: byte absolute WinPFlag6;
  HelpFlagValue: byte absolute HelpFlag;
  ConfFlagValue: byte absolute ConfFlag;
  ConfFlag2Value: byte absolute ConfFlag2;
  PortFlag2Value: byte absolute PortFlag2;
  PortFlag3Value: byte absolute PortFlag3;
  ConfFlag17Value: byte absolute ConfFlag17;
  ScreenColsValue: byte absolute ScreenCols;
  CentreColValue: byte absolute CentreCol;
  ConfFlag33Value: byte absolute ConfFlag33;
  ConfFlag34Value: byte absolute ConfFlag34;
  ConfFlag35Value: byte absolute ConfFlag35;
  ConfFlag36Value: byte absolute ConfFlag36;
  ConfFlag37Value: byte absolute ConfFlag37;
  ConfFlag38Value: byte absolute ConfFlag38;
  ConfFlag39Value: byte absolute ConfFlag39;
  InfoBuf13Value: byte absolute InfoBuf13;
  InfoFlag133Value: byte absolute InfoFlag133;
  InfoFlag134Value: byte absolute InfoFlag134;
  ConfNum7Value: byte absolute ConfNum7;
  MainFlag16Value: byte absolute MainFlag16;
  MainFlag18Value: byte absolute MainFlag18;
  ConfFlag3Ch: char absolute ConfFlag3;
  ConfFlag4Ch: char absolute ConfFlag4;
  SetuFlag17Ch: char absolute SetuFlag17;
  ProtocolCharsView: TSB absolute ProtocolChars;
  LastKeyIndex: integer absolute LastKey;
  ConfNum2Index: integer absolute ConfNum2;
  ConfNum7Index: integer absolute ConfNum7;
  ConfNum8Index: integer absolute ConfNum8;
  HelpBuf4Ptr: pointer absolute HelpBuf4;
  InfoBuf194Text: string absolute InfoBuf194;
  UserBuf30Text: string absolute UserBuf30;
  UserBuf31Text: string absolute UserBuf31;
  FileFlag15Text: string absolute FileFlag15;
  ConfNum7Word: word absolute ConfNum7;
{$F+}
{ Run port cfg. }
procedure RunPortCfg2;
var Val: byte;
  Val2: byte;
  Temp: shortint absolute Val2;
  { Display the text with its screen attribute. }
  procedure DrawPortCfg;
  begin
    MainFlag18Value := ConfFlag36Value;
    if (StarFlag15Buffer[InfoBuf13Value].f=0) then
      InfoBuf13Value := 1;
    for ConfNum7Index := 1 to 10 do
    begin
      WriteAt(24, (ConfNum7Index + 2), RepeatChar(32, 52));
      WriteAt(1, (ConfNum7Index + 2), ' '+PadRight(PString(@StarFlag15Buffer[ConfNum7Index].f)^, 20));
      if (StarFlag15Buffer[ConfNum7Index].f<>0) then
      begin
        if (InfoBuf13Value=ConfNum7Index) then
          WriteColourAt(1, (ConfNum7Index + 2), ConfFlag37Value, SetuFlag17Ch);
        MainFlag18Value := ConfFlag36Value;
        if (PortFlag4Buffer3[ConfNum7Index].f=1) then
        begin
          if (PortFlag2Value<>0) then
            WriteAt(25, (ConfNum7Index + 2), 'Test skipped')
          else
          begin
            Val2 := ClassifyUart(InfoFlag14Buffer[ConfFlag32Buffer[ConfNum7Index].f].f, 1);
            WriteAt(25, (ConfNum7Index + 2), PString(@UartNamesBuffer[Temp].f)^);
            if (Val2=4) then
            begin
              if FifoStatus(InfoFlag14Buffer[ConfFlag32Buffer[ConfNum7Index].f].f) then
                FileFlag15Text := 'FIFO'
              else
                FileFlag15Text := 'fifo';
              WriteAt(32, (ConfNum7Index + 2), FileFlag15Text);
            end;
          end;
          WriteAt(55, (ConfNum7Index + 2), '$'+HexWord(InfoFlag14Buffer[ConfFlag32Buffer[ConfNum7Index].f].f)+'    '+
  HexOctet(
  InfoFlag15Buffer[ConfFlag32Buffer[ConfNum7Index].f].f)+'     '+HexOctet(
  InfoBuf13Buffer2[ConfFlag32Buffer[ConfNum7Index].f].f));
        end
        else
          WriteAt(25, (ConfNum7Index + 2), PString(@DeviceNamesBuffer[PortFlag4Buffer3[ConfNum7Index].f].f)^);
        WriteAt(40, (ConfNum7Index + 2), LongStr(ConfFlag32Buffer[ConfNum7Index].f)+' '+NumberField(
  InfoBuf13Buffer[ConfNum7Index].f, 6)+'  '+LongStr(
  ConfFlag40Buffer[ConfNum7Index].f)+ConfFlag41Buffer2[ConfNum7Index].f+LongStr(ConfNum4Buffer[ConfNum7Index].f));
      end;
    end;
  end;
  { Comport settings settings and help. }
  procedure ShowPortCfgAddress;
  var Val3: byte;
    Val4: byte;
    Temp2: shortint absolute Val4;
  begin
    Val3 := 1;
    if (PortFlag3Value=0) then
      RunTermUtil6;
    OpenWindow((CentreColValue - 16), 7, (CentreColValue + 14), 18, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Comport settings ');
    WriteAt(9, 1, 'Address  Irq  Vector');
    MainFlag18Value := ConfFlag33Value;
    WriteAt(0, 2, 'Ã'+RepeatChar(196, 29)+'´');
    WriteAt(7, 2, 'Â');
    WriteAt(7, 11, ConfFlag4Ch);
    ProcessWindows(7, 3, 7, 10, 179);
    for ConfNum7Index := 1 to 8 do
    begin
      WriteColourAt(2, (ConfNum7Index + 2), ConfFlag35Value, 'COM'+LongStr(ConfNum7Word));
      WriteColourAt(9, (ConfNum7Index + 2), ConfFlag36Value, '$'+HexWord(InfoFlag14Buffer[ConfNum7Index].f)+'    '+
  HexOctet(InfoFlag15Buffer[ConfNum7Index].f)+'     '+
  HexOctet(InfoBuf13Buffer2[ConfNum7Index].f));
    end;
    FormatHelpListFiles(6);
    repeat
      SetHelpTopic('COMMUNIC.HLP', '^hComport settings^n');
      HelpBuf4Ptr := @ShowContextHelp;
      LastKeyIndex := PickItem(3, 8, Val3, ConfFlag39Value, 1, 6, 1);
      if (LastKeyIndex=13) then
      begin
        with InfoFlag14Buffer2[Val3].f do
        begin
          Val := 1;
          HelpFlagValue := 1;
          WinPFlag6Value := 0;
          FileFlag15Text := HexWord(ItemIndex);
          LastKeyIndex := RunWinPick4(10, (Val3 + 2), ConfFlag36Value, ConfFlag38Value, 4, FileFlag15Text, ProtocolCharsView);
          ItemIndex := HexToLong(FileFlag15Text);
          WriteColourAt(9, (Val3 + 2), ConfFlag36Value, '$'+HexWord(ItemIndex));
          FileFlag15Text := HexOctet(ItemValue);
          if (LastKeyIndex=13) then
            LastKeyIndex := RunWinPick4(18, (Val3 + 2), ConfFlag36Value, ConfFlag38Value, 2, FileFlag15Text,
  ProtocolCharsView);
          ItemValue := HexToLong(FileFlag15Text);
          WriteColourAt(18, (Val3 + 2), ConfFlag36Value, HexOctet(ItemValue));
          if (ItemValue>15) then
            ItemValue := 15;
          if (ItemValue<8) then
            FileFlag15Text := HexOctet((ItemValue + 8))
          else
            FileFlag15Text := HexOctet((ItemValue + 104));
          if (LastKeyIndex=13) then
            LastKeyIndex := RunWinPick4(25, (Val3 + 2), ConfFlag36Value, ConfFlag38Value, 2, FileFlag15Text,
  ProtocolCharsView);
          ItemValue2 := HexToLong(FileFlag15Text);
          WriteColourAt(25, (Val3 + 2), ConfFlag36Value, HexOctet(ItemValue2));
        end;
        HelpFlagValue := 0;
        LastKeyIndex := 0;
      end;
    until (LastKeyIndex=27);
    LastKeyIndex := 0;
    CloseWindow;
    for Val4 := 0 to 7 do
    begin
      PortAddressesBuffer[Temp2] := InfoFlag14Buffer[(Temp2 + 1)].f;
      PortIrqsBuffer[Temp2] := InfoFlag15Buffer[(Temp2 + 1)].f;
      PortControlsBuffer[Temp2] := InfoBuf13Buffer2[(Temp2 + 1)].f;
    end;
    if (PortFlag3Value=0) then
      ReportTermUtilAddress;
    DrawPortCfg;
  end;
  { Run port cfg. }
  procedure RunPortCfg(Val5: byte);
    { Write the text in the active window. }
    procedure DrawPortCfg2(Val6: byte);
    begin
      MainFlag18Value := ConfFlag36Value;
      with PortFlag4Buffer4[Val6].f do
      begin
        WriteAt(39, 4, PadRight(LongStr(ItemCount), 6));
        WriteAt(39, 6, LongStr(ItemValue3)+','+LongStr(ItemValue4));
        WriteAt(39, 7, ItemCh);
        WriteAt(39, 10, LongStr(ItemWord)+'  ');
        WriteAt(39, 12, OnOff(ItemValue5));
        WriteAt(39, 13, OnOff(ItemValue6));
        WriteAt(39, 14, LongStr(ItemValue7)+' ');
        WriteAt(39, 15, YesNo(ItemValue8));
        WriteAt(39, 16, YesNo(ItemValue9));
      end;
    end;
    { Device setup settings and help. }
    procedure ShowPortCfgDevice;
    begin
      with PortFlag4Buffer5[Val5].f do
      begin
        WriteColourAt(39, 19, ConfFlag36Value, PadRight(copy(PString(@ConfNum6Buffer[ItemValue10].f)^, 1, 36), 37));
        if (ConfNum6Buffer[ItemValue10].f>36) then
          WriteAt(75, 19, #16);
      end;
    end;
  begin
    OpenWindow((CentreColValue - 39), 1, (CentreColValue + 40), 23, ConfFlag33Value, ConfFlag35Value, 3, 0,
  ConfFlag34Value, ' Device setup ');
    MainFlag18Value := ConfFlag33Value;
    WriteAt(37, 0, ConfFlag3Ch);
    ProcessWindows(37, 1, 37, 21, 179);
    WriteAt(37, 22, ConfFlag4Ch);
    MainFlag18Value := ConfFlag35Value;
    WriteAt(2, 1, 'Serial interface');
    WriteAt(2, 2, 'Comport');
    WriteAt(2, 3, 'Device name');
    WriteAt(2, 4, 'Baudrate');
    WriteAt(2, 5, 'Lock port');
    WriteAt(2, 6, 'Databits / Stopbits / Parity');
    WriteAt(2, 7, 'Phonebook');
    WriteAt(47, 7, '.FON');
    WriteAt(2, 8, 'Costfile');
    WriteAt(2, 9, 'Receive buffer size');
    WriteAt(2, 10, 'Transmit buffer size');
    WriteAt(2, 11, 'Software flow control (Xon/Xoff)');
    WriteAt(2, 12, 'Hardware flow control (CTS/RTS)');
    WriteAt(2, 13, 'Hardware flow control (DSR/DTR)');
    WriteAt(2, 14, 'Use 16550 fifo if available');
    WriteAt(2, 15, 'Keep 16550 fifo on in shell');
    WriteAt(2, 16, 'RTS low while writing');
    WriteAt(2, 17, 'Auto RTS low trigger');
    WriteAt(2, 18, 'Carrier detect mask');
    WriteAt(2, 19, 'Init string');
    WriteAt(2, 20, 'Restore port on close');
    WriteAt(2, 21, 'Close port in shell');
    DrawPortCfg2(Val5);
    with PortFlag4Buffer6[Val5].f do
    begin
      WriteAt(39, 1, PString(@DeviceNamesBuffer[ItemValue11].f)^);
      WriteAt(39, 2, LongStr(ItemValue12));
      WriteAt(39, 3, ItemField);
      WriteAt(39, 4, LongStr(ItemCount2));
      WriteAt(39, 5, YesNo(ItemValue14));
      WriteAt(39, 6, LongStr(ItemValue15)+','+LongStr(ItemValue17)+','+ItemCh2);
      WriteAt(39, 7, ItemField3);
      WriteAt(39, 8, PString(@PortBuf4Buffer[ItemValue32].f)^);
      WriteAt(39, 9, LongStr(ItemWord2));
      WriteAt(39, 11, OnOff(ItemValue20));
      WriteAt(39, 17, LongStr(ItemValue26));
      WriteAt(39, 18, LongStr(ItemValue27));
      WriteAt(39, 20, YesNo(ItemValue29));
      WriteAt(39, 21, YesNo(ItemValue30));
      ShowPortCfgDevice;
      repeat
        SetHelpTopic('COMMUNIC.HLP', '^hDevice setup^n');               { Select help for this screen. }
        HelpBuf4Ptr := @ShowContextHelp;
        FormatHelpListFiles(5);
        LastKeyIndex := PickItem(1, 21, InfoFlag134Value, ConfFlag39Value, 1, 36, 1);
        if (LastKeyIndex=13) then
        begin
          case InfoFlag134Value of
            1:
            begin
              inc(ItemValue11);
              if (ItemValue11>4) then
                ItemValue11 := 0;
              WriteAt(39, 1, PadRight(PString(@DeviceNamesBuffer[ItemValue11].f)^, 20));
              DispatchConfig(ItemValue11, ItemValue13);
              if (ItemValue11<>1) then
              begin
                case ItemValue16 of
                  77, 83:
                    ItemValue16 := 78;
                end;
                ItemValue21 := 0;
                ItemValue22 := 0;
                ItemValue23 := 0;
                ItemValue24 := 0;
              end
              else
              begin
                ItemValue21 := 1;
                ItemValue22 := 0;
                ItemValue23 := 14;
                ItemValue24 := 0;
              end;
              DrawPortCfg2(Val5);
            end;
            2:
            begin
              ShowConfig((ScreenColsValue - 20), ItemValue12);
              WriteColourAt(39, 2, ConfFlag36Value, LongStr(ItemValue12));
            end;
            3:
              ConfNum8Index := GetTermUtil(39, 3, 20, ItemField2);
            4:
            begin
              ShowConfigBaud((ScreenColsValue - 20), ItemValue13, ItemValue11);
              WriteColourAt(39, 4, ConfFlag36Value, LongStr(ItemCount2)+'      ');
            end;
            5:
              ToggleYesNo(39, 5, ItemValue14);
            6:
            begin
              ShowConfig2((ScreenColsValue - 20), ItemValue15);
              WriteColourAt(39, 6, ConfFlag36Value, LongStr(ItemValue15));
              ShowConfig3((ScreenColsValue - 20), ItemValue17);
              WriteColourAt(41, 6, ConfFlag36Value, LongStr(ItemValue17));
              ShowConfig4((ScreenColsValue - 20), ItemValue16, ItemValue11);
              WriteColourAt(43, 6, ConfFlag36Value, ItemCh2);
            end;
            7:
            begin
              if ReportLoginMacPassword(2) then
              begin
                RunConfig2(ItemValue31);
                WriteColourAt(39, 7, ConfFlag36Value, PadRight(ItemField3, 8));
              end;
            end;
            8:
            begin
              ConfNum7Index := ShowDialogs2('Select costfile', InfoBuf194Text, UserBuf30Text, UserBuf31Text, 0, 1);
              if (ConfNum7Word>0) then
              begin
                ItemValue32 := ConfNum7Value;
                WriteColourAt(39, 8, ConfFlag36Value, PadRight(PString(@PortBuf4Buffer[ConfNum7Index].f)^, 12));
              end;
            end;
            9:
            begin
              ConfNum8Index := DrawWinPick4(39, 9, ConfFlag36Value, ConfFlag38Value, 5, 8192, ItemValue18);
              if (ItemWord2<2048) then
                ItemIndex2 := 2048;
              WriteAt(39, 9, LongStr(ItemWord2)+'    ');
            end;
            10:
            begin
              ConfNum8Index := DrawWinPick4(39, 10, ConfFlag36Value, ConfFlag38Value, 5, 8192, ItemValue19);
              if (ItemWord3<2048) then
                ItemIndex3 := 2048;
              WriteAt(39, 10, LongStr(ItemWord3)+'    ');
            end;
            11:
              ToggleOnOff(39, 11, ItemValue20);
            12:
              ToggleOnOff(39, 12, ItemValue21);
            13:
              ToggleOnOff(39, 13, ItemValue22);
            14:
            begin
              ConfNum8Index := DrawWinPick3(39, 14, ConfFlag36Value, ConfFlag38Value, 2, 14, ItemValue23);
              if (not (ItemValue23 in [1, 4, 8, 14])) then
                ItemValue23 := 0;
              WriteAt(39, 14, LongStr(ItemValue23)+' ');
            end;
            15:
              ToggleYesNo(39, 15, ItemValue24);
            16:
              ToggleYesNo(39, 16, ItemValue25);
            17:
            begin
              ConfNum8Index := DrawWinPick3(39, 17, ConfFlag36Value, ConfFlag38Value, 2, 50, ItemValue26);
              WriteAt(39, 17, LongStr(ItemValue26)+' ');
            end;
            18:
            begin
              ConfNum8Index := DrawWinPick3(39, 18, ConfFlag36Value, ConfFlag38Value, 3, 128, ItemValue27);
              if (not (ItemValue27 in [1..2, 4, 8, 16, 32, 64, 128])) then
                ItemValue27 := 128;
              PortFlagValue := ItemValue27;
              MainFlag18Value := ConfFlag36Value;
              WriteAt(39, 18, LongStr(ItemValue27)+'  ');
            end;
            19:
            begin
              ShowConfigSend(ItemValue28, 0);
              ShowPortCfgDevice;
            end;
            20:
              ToggleYesNo(39, 20, ItemValue29);
            21:
              ToggleYesNo(39, 21, ItemValue30);
          end;
          LastKeyIndex := 0;
        end;
      until (LastKeyIndex=27);
    end;
    CloseWindow;
    DrawPortCfg;
    LastKeyIndex := 0;
  end;
begin
  Val := 0;
  OpenWindow((CentreColValue - 38), 4, (CentreColValue + 38), 21, ConfFlag33Value, ConfFlag35Value, 3, 1, ConfFlag34Value,
  ' Communications setup ');
  WriteColourAt(2, 1, ConfFlag35Value, 'Device name            Device       Port  Baud  Com  Address  Irq  Vector');
  WriteAt(2, 14, 'Configure comports');
  WriteAt(2, 15, 'Check IRQ');
  WriteAt(2, 16, 'Set default values');
  WriteColourAt(23, 0, ConfFlag33Value, ConfFlag3Ch);
  WriteAt(23, 17, ConfFlag4Ch);
  ProcessWindows(23, 1, 23, 16, 179);
  WriteAt(1, 2, RepeatChar(196, 75));
  WriteAt(0, 2, 'Ã');
  WriteAt(76, 2, '´');
  WriteAt(23, 2, 'Å');
  WriteAt(1, 13, RepeatChar(196, 75));
  WriteAt(0, 13, 'Ã');
  WriteAt(76, 13, '´');
  WriteAt(23, 13, 'Å');
  DrawPortCfg;
  WriteColourAt(39, 15, ConfFlag35Value, SetuFlag17Ch+' = Default device');
  WriteColourAt(39, 14, 14, 'Async Professional');
  if (KeyReady=0) then
    WaitTicks(13);
  ColourRect(39, 14, 57, 14, 10);
  if (KeyReady=0) then
    WaitTicks(13);
  ColourRect(39, 14, 57, 14, 2);
  if (KeyReady=0) then
    WaitTicks(13);
  ColourRect(39, 14, 57, 14, 8);
  repeat
    SetHelpTopic('COMMUNIC.HLP', '');                                   { Select help for this screen. }
    HelpBuf4Ptr := @ShowContextHelp;
    FormatHelpListFiles(4);
    ConfFlag2Value := 1;
    ConfNum2Index := 32;
    ConfFlagValue := 0;
    ConfFlag17Value := 0;
    LastKeyIndex := PickItem(3, 14, InfoFlag133Value, ConfFlag39Value, 1, 22, 1);
    if ((LastKeyIndex=13) or (LastKeyIndex=32)) then
    begin
      if ((LastKeyIndex=32) and ((InfoFlag133Value<=10) and (StarFlag15Buffer[InfoFlag133Value].f<>0))) then
      begin
        WriteColourAt(1, (InfoBuf13Value + 2), ConfFlag36Value, ' ');
        InfoBuf13Value := InfoFlag133Value;
        WriteColourAt(1, (InfoBuf13Value + 2), ConfFlag37Value, SetuFlag17Ch);
        if (PortFlag3Value=0) then
        begin
          RunTermUtil6;
          SetTermUtil9(InfoBuf13Value);
          ReportTermUtilAddress;
        end;
        DrawPortCfg;
      end
      else
      begin
        if (LastKeyIndex<>32) then
        begin
          case InfoFlag133Value of
            1..10:
            begin
              RunPortCfg(InfoFlag133Value);
              if ((MainFlag16Value=InfoBuf13Value) and (PortFlag3Value=0)) then
              begin
                RunTermUtil6;
                SetTermUtil9(MainFlag16Value);
                ReportTermUtilAddress;
              end;
            end;
            12:
            begin
              ShowPortCfgAddress;
              if ((Val<>0) and (PortFlag3Value=0)) then
              begin
                RunTermUtil6;
                SetTermUtil9(MainFlag16Value);
                ReportTermUtilAddress;
              end;
            end;
            13:
            begin
              if (PortFlag3Value=0) then
              begin
                RunTermUtil6;
                OpenWindow((CentreColValue - 35), 10, (CentreColValue + 35), 20, ConfFlag33Value, ConfFlag35Value, 3, 1,
  ConfFlag34Value, ' Check IRQ ');
                RunIrqProbe;
                LastKeyIndex := ReadKeyCode;
                ReportTermUtilAddress;
                LastKeyIndex := 0;
                CloseWindow;
              end
              else
                ShowErrorMessage('Not available when only configuring', 1);
            end;
            14:
            begin
              if (ConfirmChoice('Loose all current COM-settings ?', 0, 0)<>0) then
              begin
                FormatInfoTextModem;
                DrawPortCfg;
              end;
            end;
          end;
        end;
      end;
    end;
  until (LastKeyIndex=27);
  CloseWindow;
end;
end.
