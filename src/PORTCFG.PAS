{ Com-port setup. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit PortCfg;
interface
uses TTypes;
procedure RunPortCfg2;
implementation
uses Dos, Overlay, TermCnst, TermVars, Config, TermHelp, Dialogs, InfoText, IrqProbe, TermUtil, HelpList, TermEng, ApUart,
  WinPick, KeyInput, Windows, MenuFmt, StrUtil, HexTools, OpCrt;
type
  TFields=record case byte of 0: (Num6: word); 1: (Buf190: array[0..1] of byte; Val: byte); 2: (Buf191: array[0..2] of
byte; Val2: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf192: array[0..22] of byte; Total8: longint); 1: (Buf193: array[0..27] of byte;
Val3: byte); 2: (Buf194: array[0..29] of byte; Val4: byte); 3: (Buf195: array[0..28] of byte; Val5: byte); 4: (
  Buf196: array[0..32] of byte; Num7: word); 5: (Buf197: array[0..35] of byte; Val6: byte); 6: (Buf198: array[0..36] of
  byte;
Val7: byte); 7: (Buf199: array[0..37] of byte; Val8: byte); 8: (Buf200: array[0..38] of byte; Val9: byte); 9: (
  Buf201: array[0..39] of byte; Val10: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf202: array[0..42] of byte; Val11: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Val12: byte); 1: (Buf203: array[0..0] of byte; Val13: byte); 2: (Buf204: array[0..1] of
byte; Temp: string); 3: (Buf205: array[0..22] of byte; Total9: longint); 4: (Buf206: array[0..26] of byte; Val14: byte);
  5: (
  Buf207: array[0..27] of byte; Val15: byte); 6: (Buf208: array[0..29] of byte; Val16: byte); 7: (Buf209: array[0..28] of
  byte;
Val17: byte); 8: (Buf210: array[0..45] of byte; Temp2: string); 9: (Buf211: array[0..54] of byte; Val18: byte); 10: (
  Buf212: array[0..30] of byte; Num8: word); 11: (Buf213: array[0..34] of byte; Val19: byte); 12: (Buf214: array[0..40] of
byte; Val20: byte); 13: (Buf215: array[0..41] of byte; Val21: byte); 14: (Buf216: array[0..43] of byte; Val22: byte); 15:
  (
  Buf217: array[0..44] of byte; Val23: byte); 16: (Buf218: array[0..22] of byte; Val24: byte); 17: (Buf219: array[0..35]
  of
byte; Val25: byte); 18: (Buf220: array[0..36] of byte; Val26: byte); 19: (Buf221: array[0..37] of byte; Val27: byte); 20:
  (
  Buf222: array[0..38] of byte; Val28: byte); 21: (Buf223: array[0..1] of byte; Temp3: TStr20); 22: (Buf224: array[0..45]
  of byte;
 Val29: byte); 23: (Buf225: array[0..30] of byte; Val30: byte); 24: (Buf226: array[0..32] of byte; Val31: byte); 25: (
  Buf227: array[0..32] of byte; Num9: word); 26: (Buf228: array[0..39] of byte; Val32: byte); 27: (Buf229: array[0..42] of
byte; Val33: byte) end; PFields4=^TFields4;
var
  UartNamesBuffer: array[0..1] of TStr11 absolute UartNames;
  PortAddressesBuffer: array[0..1] of word absolute PortAddresses;
  PortIrqsBuffer: array[0..1] of byte absolute PortIrqs;
  PortControlsBuffer: array[0..1] of byte absolute PortControls;
  ProtocolCharsView: ZSet absolute ProtocolChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  DeviceNamesBuffer: array[0..1] of TStr13 absolute DeviceNames;
  HelpBufPtr: pointer absolute HelpBuf;
  Slot68: array[0..1] of record v: byte; f: array[1..55] of byte end absolute PhonFlag22;
  PhonFlag22Buffer: array[0..1] of TByteArray56 absolute PhonFlag22;
  Slot7: array[0..1] of record v: byte; f: array[1..55] of byte end absolute SetuFlag28;
  Slot8: array[0..1] of record v: byte; f: array[1..55] of byte end absolute SetuFlag29;
  SetuFlag29Buffer: array[0..1] of TStr55 absolute SetuFlag29;
  Slot31: array[0..1] of record v: word; f: array[1..2] of byte end absolute UIFlag33;
  UIFlag33Buffer: array[0..1] of TByteArray4 absolute UIFlag33;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute InfoFlag24;
  Slot33: array[0..1] of record v: byte; f: array[1..3] of byte end absolute ImpoFlag;
  Slot9: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  Slot10: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag29;
  Slot11: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag30;
  Slot12: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfBuf6;
  Slot24: array[0..1] of record v: byte; f: array[1..50] of byte end absolute DialFlag12;
  DialFlag12Buffer: array[0..1] of TStr50 absolute DialFlag12;
  UserBuf11Buffer: array[0..1] of TStr12 absolute UserBuf11;
  FileNum19Value: byte absolute FileNum19;
  ImpoFlag7Text: string absolute ImpoFlag7;
{ Run port cfg. }
procedure RunPortCfg2;
var
  Val34: byte;
  Val35: byte absolute Val34;
  Val36: byte;
  Val37: byte absolute Val36;
  Temp4: shortint absolute Val36;
  { Display the text with its screen attribute. }
  procedure DrawPortCfg;
  begin
    UserFlag51 := SetuFlag34;
    if Slot8[ImpoFlag].v=0 then begin
      ImpoFlag := 1;
    end;
    for FileNum19 := 1 to 10 do begin
      WriteAt(24, FileNum19 + 2, RepeatChar(32, 52));
      WriteAt(1, FileNum19 + 2, ' '+PadRight(SetuFlag29Buffer[FileNum19], 20));
      if Slot8[FileNum19].v<>0 then begin
        if ImpoFlag=FileNum19 then begin
          WriteColourAt(1, FileNum19 + 2, FileFlag16, chr(FileFlag17));
        end;
        UserFlag51 := SetuFlag34;
        if Slot68[FileNum19].v=1 then begin
          if PortFlag<>0 then begin
            WriteAt(25, FileNum19 + 2, 'Test skipped');
          end else begin
            Val37 := ClassifyUart(Slot31[Slot7[FileNum19].v].v, 1);
            WriteAt(25, FileNum19 + 2, UartNamesBuffer[Temp4]);
            if Val37=4 then begin
              if FifoStatus(Slot31[Slot7[FileNum19].v].v)<>0 then begin
                ImpoFlag7Text := 'FIFO';
              end else begin
                ImpoFlag7Text := 'fifo';
              end;
              WriteAt(32, FileNum19 + 2, ImpoFlag7Text);
            end;
          end;
          WriteAt(55, FileNum19 + 2, '$'+HexWord(Slot31[Slot7[FileNum19].v].v)+'    '+HexOctet(
Slot32[Slot7[FileNum19].v].v)+'     '+HexOctet(Slot33[Slot7[FileNum19].v].v));
        end else begin
          WriteAt(25, FileNum19 + 2, DeviceNamesBuffer[Slot68[FileNum19].v]);
        end;
        WriteAt(40, FileNum19 + 2, LongStr(Slot7[FileNum19].v)+' '+NumberField(Slot9[FileNum19].v, 6)+'  '+
LongStr(Slot10[FileNum19].v)+chr(Slot11[FileNum19].v)+LongStr(Slot12[FileNum19].v));
      end;
    end;
  end;
  { Configure comports settings and help. }
  procedure ShowPortCfgAddress;
  var
    Val38: byte;
    Val39: byte absolute Val38;
    Val40: byte;
    Val41: byte absolute Val40;
    Temp5: shortint absolute Val40;
  begin
    Val39 := 1;
    if PortFlag2=0 then begin
      RunTermEng7;
    end;
    OpenWindow(CentreCol - 16, 7, CentreCol + 14, 18, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Configure comports ');
    WriteAt(9, 1, 'Address  Irq  Vector');
    UserFlag51 := SetuFlag31;
    WriteAt(0, 2, 'Ã'+RepeatChar(196, 29)+'´');
    WriteAt(7, 2, 'Â');
    WriteAt(7, 11, chr(UserFlag4));
    ProcessWindows(7, 3, 7, 10, 179);
    for FileNum19 := 1 to 8 do begin
      WriteColourAt(2, FileNum19 + 2, SetuFlag33, 'COM'+LongStr(FileNum19));
      WriteColourAt(9, FileNum19 + 2, SetuFlag34, '$'+HexWord(Slot31[FileNum19].v)+'    '+HexOctet(Slot32[FileNum19].v)+
'     '+HexOctet(Slot33[FileNum19].v));
    end;
    FormatHelpListFiles(6);
    repeat
      SetHelpTopic('COMMUNIC.HLP', '^hConfigure comports^n');           { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(3, 8, Val39, SetuFlag36, 1, 6, 1);
      if LastKey=13 then begin
        with PFields(@UIFlag33Buffer[Val39])^ do begin
          Val35 := 1;
          UserFlag := 1;
          WinPFlag9 := 0;
          ImpoFlag7Text := HexWord(Num6);
          LastKey := RunWinPick4(10, Val39 + 2, SetuFlag34, SetuFlag35, 4, ImpoFlag7Text, ProtocolCharsView);
          Num6 := HexToLong(ImpoFlag7Text);
          WriteColourAt(9, Val39 + 2, SetuFlag34, '$'+HexWord(Num6));
          ImpoFlag7Text := HexOctet(Val);
          if LastKey=13 then begin
            LastKey := RunWinPick4(18, Val39 + 2, SetuFlag34, SetuFlag35, 2, ImpoFlag7Text, ProtocolCharsView);
          end;
          Val := word(HexToLong(ImpoFlag7Text));
          WriteColourAt(18, Val39 + 2, SetuFlag34, HexOctet(Val));
          if Val>15 then begin
            Val := 15;
          end;
          if Val<8 then begin
            ImpoFlag7Text := HexOctet(Val + 8);
          end else begin
            ImpoFlag7Text := HexOctet(Val + 104);
          end;
          if LastKey=13 then begin
            LastKey := RunWinPick4(25, Val39 + 2, SetuFlag34, SetuFlag35, 2, ImpoFlag7Text, ProtocolCharsView);
          end;
          Val2 := word(HexToLong(ImpoFlag7Text));
          WriteColourAt(25, Val39 + 2, SetuFlag34, HexOctet(Val2));
        end;
        UserFlag := 0;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    for Val41 := 0 to 7 do begin
      PortAddressesBuffer[Temp5] := Slot31[Temp5 + 1].v;
      PortIrqsBuffer[Temp5] := Slot32[Temp5 + 1].v;
      PortControlsBuffer[Temp5] := Slot33[Temp5 + 1].v;
    end;
    if PortFlag2=0 then begin
      ReportTermEngAddress(1);
    end;
    DrawPortCfg;
  end;
  { Run port cfg. }
  procedure RunPortCfg(Val42: byte);
    { Write the text in the active window. }
    procedure DrawPortCfg2(TCharArray1: byte);
    begin
      UserFlag51 := SetuFlag34;
      with PFields2(@PhonFlag22Buffer[TCharArray1])^ do begin
        WriteAt(39, 4, PadRight(LongStr(Total8), 6));
        WriteAt(39, 6, LongStr(Val3)+','+LongStr(Val4)+','+chr(Val5));
        WriteAt(39, 10, LongStr(Num7)+'  ');
        WriteAt(39, 12, OnOff(Val6));
        WriteAt(39, 13, OnOff(Val7));
        WriteAt(39, 14, LongStr(Val8)+' ');
        WriteAt(39, 15, YesNo(Val9));
        WriteAt(39, 16, YesNo(Val10));
      end;
    end;
    { Device setup settings and help. }
    procedure ShowPortCfgDevice;
    begin
      with PFields3(@PhonFlag22Buffer[Val42])^ do begin
        WriteColourAt(39, 19, SetuFlag34, PadRight(copy(DialFlag12Buffer[Val11], 1, 36), 37));
        if Slot24[Val11].v>36 then begin
          WriteAt(75, 19, #16);
        end;
      end;
    end;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Device setup ');
    UserFlag51 := SetuFlag31;
    WriteAt(37, 0, chr(UserFlag3));
    ProcessWindows(37, 1, 37, 21, 179);
    WriteAt(37, 22, chr(UserFlag4));
    UserFlag51 := SetuFlag33;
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
    DrawPortCfg2(Val42);
    with PFields4(@PhonFlag22Buffer[Val42])^ do begin
      WriteAt(39, 1, DeviceNamesBuffer[Val12]);
      WriteAt(39, 2, LongStr(Val13));
      WriteAt(39, 3, Temp);
      WriteAt(39, 4, LongStr(Total9));
      WriteAt(39, 5, YesNo(Val14));
      WriteAt(39, 6, LongStr(Val15)+','+LongStr(Val16)+','+chr(Val17));
      WriteAt(39, 7, Temp2);
      WriteAt(39, 8, UserBuf11Buffer[Val18]);
      WriteAt(39, 9, LongStr(Num8));
      WriteAt(39, 11, OnOff(Val19));
      WriteAt(39, 17, LongStr(Val20));
      WriteAt(39, 18, LongStr(Val21));
      WriteAt(39, 20, YesNo(Val22));
      WriteAt(39, 21, YesNo(Val23));
      ShowPortCfgDevice;
      repeat
        SetHelpTopic('COMMUNIC.HLP', '^hDevice setup^n');               { Select help for this screen. }
        HelpBufPtr := @ShowContextHelp;
        FormatHelpListFiles(5);
        LastKey := PickItem(1, 21, PortFlag4, SetuFlag36, 1, 36, 1);
        if LastKey=13 then begin
          case PortFlag4 of
            1: begin
              inc(Val12);
              if Val12>4 then begin
                Val12 := 0;
              end;
              WriteAt(39, 1, PadRight(DeviceNamesBuffer[Val12], 20));
              DispatchConfig(Val12, Val24);
              if Val12<>1 then begin
                if Val17 in [77, 83] then begin
                  Val17 := 78;
                end;
                Val25 := 0;
                Val26 := 0;
                Val27 := 0;
                Val28 := 0;
              end else begin
                Val25 := 1;
                Val26 := 0;
                Val27 := 14;
                Val28 := 0;
              end;
              DrawPortCfg2(Val42);
            end;
            2: begin
              ShowConfig(ScreenCols - 20, Val13);
              WriteColourAt(39, 2, SetuFlag34, LongStr(Val13));
            end;
            3: begin
              SetuNum5 := GetTermEng3(39, 3, 20, Temp3);
            end;
            4: begin
              ShowConfigBaud(ScreenCols - 20, Val24, Val12);
              WriteColourAt(39, 4, SetuFlag34, LongStr(Total9)+'      ');
            end;
            5: begin
              ToggleYesNo(39, 5, Val14);
            end;
            6: begin
              ShowConfig2(ScreenCols - 20, Val15);
              WriteColourAt(39, 6, SetuFlag34, LongStr(Val15));
              ShowConfig3(ScreenCols - 20, Val16);
              WriteColourAt(41, 6, SetuFlag34, LongStr(Val16));
              ShowConfig4(ScreenCols - 20, Val17, Val12);
              WriteColourAt(43, 6, SetuFlag34, chr(Val17));
            end;
            7: begin
              if ReportTermUtilPassword(2)<>0 then begin
                RunConfig2(Val29);
                WriteColourAt(39, 7, SetuFlag34, PadRight(Temp2, 8));
              end;
            end;
            8: begin
              FileNum19 := ShowDialogs2('Select costfile', UserArea11, UserArea12, UserArea13, 0, 1);
              if FileNum19>0 then begin
                Val18 := FileNum19Value;
                WriteColourAt(39, 8, SetuFlag34, PadRight(UserBuf11Buffer[FileNum19], 12));
              end;
            end;
            9: begin
              SetuNum5 := DrawWinPick4(39, 9, SetuFlag34, SetuFlag35, 5, 8192, Val30);
              if Num8<2048 then begin
                Num8 := 2048;
              end;
              WriteAt(39, 9, LongStr(Num8)+'    ');
            end;
            10: begin
              SetuNum5 := DrawWinPick4(39, 10, SetuFlag34, SetuFlag35, 5, 8192, Val31);
              if Num9<2048 then begin
                Num9 := 2048;
              end;
              WriteAt(39, 10, LongStr(Num9)+'    ');
            end;
            11: begin
              ToggleOnOff(39, 11, Val19);
            end;
            12: begin
              ToggleOnOff(39, 12, Val25);
            end;
            13: begin
              ToggleOnOff(39, 13, Val26);
            end;
            14: begin
              SetuNum5 := DrawWinPick3(39, 14, SetuFlag34, SetuFlag35, 2, 14, Val27);
              if not (Val27 in [1, 4, 8, 14]) then begin
                Val27 := 0;
              end;
              WriteAt(39, 14, LongStr(Val27)+' ');
            end;
            15: begin
              ToggleYesNo(39, 15, Val28);
            end;
            16: begin
              ToggleYesNo(39, 16, Val32);
            end;
            17: begin
              SetuNum5 := DrawWinPick3(39, 17, SetuFlag34, SetuFlag35, 2, 50, Val20);
              WriteAt(39, 17, LongStr(Val20)+' ');
            end;
            18: begin
              SetuNum5 := DrawWinPick3(39, 18, SetuFlag34, SetuFlag35, 3, 128, Val21);
              if not (Val21 in [1..2, 4, 8, 16, 32, 64, 128]) then begin
                Val21 := 128;
              end;
              ComFlag := Val21;
              UserFlag51 := SetuFlag34;
              WriteAt(39, 18, LongStr(Val21)+'  ');
            end;
            19: begin
              ShowConfigSend(Val33, 0);
              ShowPortCfgDevice;
            end;
            20: begin
              ToggleYesNo(39, 20, Val22);
            end;
            21: begin
              ToggleYesNo(39, 21, Val23);
            end;
          end;
          LastKey := 0;
        end;
      until LastKey=27;
    end;
    CloseWindow;
    DrawPortCfg;
    LastKey := 0;
  end;
begin
  Val35 := 0;
  OpenWindow(CentreCol - 38, 4, CentreCol + 38, 22, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32, ' Communications setup ');
  WriteColourAt(2, 1, SetuFlag33, 'Device name            Device       Port  Baud  Com  Address  Irq  Vector');
  WriteAt(2, 14, 'Configure comports');
  WriteAt(2, 15, 'Check IRQ');
  WriteAt(2, 16, 'Set default values');
  WriteAt(2, 17, 'Auto installation');
  WriteColourAt(23, 0, SetuFlag31, chr(UserFlag3));
  WriteAt(23, 18, chr(UserFlag4));
  ProcessWindows(23, 1, 23, 17, 179);
  WriteAt(1, 2, RepeatChar(196, 75));
  WriteAt(0, 2, 'Ã');
  WriteAt(76, 2, '´');
  WriteAt(23, 2, 'Å');
  WriteAt(1, 13, RepeatChar(196, 75));
  WriteAt(0, 13, 'Ã');
  WriteAt(76, 13, '´');
  WriteAt(23, 13, 'Å');
  DrawPortCfg;
  WriteColourAt(39, 15, SetuFlag33, chr(FileFlag17)+' = Default device');
  WriteColourAt(39, 14, 14, 'Async Professional 2.01');
  if KeyReady=0 then begin
    WaitTicks(13);
  end;
  ColourRect(39, 14, 62, 14, 10);
  if KeyReady=0 then begin
    WaitTicks(13);
  end;
  ColourRect(39, 14, 62, 14, 2);
  if KeyReady=0 then begin
    WaitTicks(13);
  end;
  ColourRect(39, 14, 62, 14, 8);
  repeat
    SetHelpTopic('COMMUNIC.HLP', '');                                   { Select help for this screen. }
    HelpBufPtr := @ShowContextHelp;
    FormatHelpListFiles(4);
    ConfFlag3 := 1;
    ConfNum := 32;
    ConfFlag2 := 0;
    ConfFlag11 := 0;
    LastKey := PickItem(3, 15, PortFlag3, SetuFlag36, 1, 22, 1);
    if (LastKey=13) or (LastKey=32) then begin
      if (LastKey=32) and (PortFlag3<=10) and (Slot8[PortFlag3].v<>0) then begin
        WriteColourAt(1, ImpoFlag + 2, SetuFlag34, ' ');
        ImpoFlag := PortFlag3;
        WriteColourAt(1, ImpoFlag + 2, FileFlag16, chr(FileFlag17));
        if PortFlag2=0 then begin
          RunTermEng7;
          SetTermEng9(ImpoFlag);
          ReportTermEngAddress(1);
        end;
        DrawPortCfg;
      end else begin
        if LastKey<>32 then begin
          case PortFlag3 of
            1..10: begin
              RunPortCfg(PortFlag3);
              if (XferFlag22=ImpoFlag) and (PortFlag2=0) then begin
                RunTermEng7;
                SetTermEng9(XferFlag22);
                ReportTermEngAddress(1);
              end;
            end;
            12: begin
              ShowTermUtil4;
              ShowPortCfgAddress;
              if (Val35<>0) and (PortFlag2=0) then begin
                RunTermEng7;
                SetTermEng9(XferFlag22);
                ReportTermEngAddress(1);
              end;
              CloseTermUtil;
            end;
            13: begin
              if PortFlag2=0 then begin
                ShowTermUtil4;
                RunTermEng7;
                OpenWindow(CentreCol - 35, 10, CentreCol + 35, 20, SetuFlag31, SetuFlag33, 3, 1, SetuFlag32,
  ' Check IRQ ');
                ImpoFlag7 := 0;
                RunIrqProbe(ImpoFlag7Text, 255);
                LastKey := ReadKeyCode;
                ReportTermEngAddress(1);
                LastKey := 0;
                CloseWindow;
                CloseTermUtil;
              end else begin
                ShowErrorMessage('Not available when only configuring', 1);
              end;
            end;
            14: begin
              if ConfirmChoice('Lose all current COM-settings ?', 0, 0)<>0 then begin
                FormatInfoTextModem2;
                DrawPortCfg;
              end;
            end;
            15: begin
              RunTermEng7;
              RunInfoText;
              SetTermEng9(ImpoFlag);
              ReportTermEngAddress(1);
            end;
          end;
        end;
      end;
    end;
  until LastKey=27;
  CloseWindow;
end;
end.
