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
  TFields=record case byte of 0: (Num6: word); 1: (Buf194: array[0..1] of byte; Val: byte); 2: (Buf195: array[0..2] of
byte; Val2: byte) end; PFields=^TFields;
  TFields2=record case byte of 0: (Buf196: array[0..22] of byte; Total8: longint); 1: (Buf197: array[0..27] of byte;
Val3: byte); 2: (Buf198: array[0..29] of byte; Val4: byte); 3: (Buf199: array[0..28] of byte; Val5: byte); 4: (
  Buf200: array[0..32] of byte; Num7: word); 5: (Buf201: array[0..35] of byte; Val6: byte); 6: (Buf202: array[0..36] of
  byte;
Val7: byte); 7: (Buf203: array[0..37] of byte; Val8: byte); 8: (Buf204: array[0..38] of byte; Val9: byte); 9: (
  Buf205: array[0..39] of byte; Val10: byte) end; PFields2=^TFields2;
  TFields3=record case byte of 0: (Buf206: array[0..42] of byte; Val11: byte) end; PFields3=^TFields3;
  TFields4=record case byte of 0: (Val12: byte); 1: (Buf207: array[0..0] of byte; Val13: byte); 2: (Buf208: array[0..1] of
byte; Temp: string); 3: (Buf209: array[0..22] of byte; Total9: longint); 4: (Buf210: array[0..26] of byte; Val14: byte);
  5: (
  Buf211: array[0..27] of byte; Val15: byte); 6: (Buf212: array[0..29] of byte; Val16: byte); 7: (Buf213: array[0..28] of
  byte;
Val17: byte); 8: (Buf214: array[0..45] of byte; Temp2: string); 9: (Buf215: array[0..54] of byte; Val18: byte); 10: (
  Buf216: array[0..30] of byte; Num8: word); 11: (Buf217: array[0..34] of byte; Val19: byte); 12: (Buf218: array[0..40] of
byte; Val20: byte); 13: (Buf219: array[0..41] of byte; Val21: byte); 14: (Buf220: array[0..43] of byte; Val22: byte); 15:
  (
  Buf221: array[0..44] of byte; Val23: byte); 16: (Buf222: array[0..22] of byte; Val24: byte); 17: (Buf223: array[0..35]
  of
byte; Val25: byte); 18: (Buf224: array[0..36] of byte; Val26: byte); 19: (Buf225: array[0..37] of byte; Val27: byte); 20:
  (
  Buf226: array[0..38] of byte; Val28: byte); 21: (Buf227: array[0..1] of byte; Temp3: TStr20); 22: (Buf228: array[0..45]
  of byte;
 Val29: byte); 23: (Buf229: array[0..30] of byte; Val30: byte); 24: (Buf230: array[0..32] of byte; Val31: byte); 25: (
  Buf231: array[0..32] of byte; Num9: word); 26: (Buf232: array[0..39] of byte; Val32: byte); 27: (Buf233: array[0..42] of
byte; Val33: byte) end; PFields4=^TFields4;
var
  PortBufBuffer: array[0..1] of TStr11 absolute PortBuf;
  InfoBufBuffer: array[0..1] of word absolute InfoBuf;
  InfoBuf2Buffer: array[0..1] of byte absolute InfoBuf2;
  InfoBuf3Buffer: array[0..1] of byte absolute InfoBuf3;
  ProtBuf3View: ZSet absolute ProtBuf3;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  PortBuf2Buffer: array[0..1] of TStr13 absolute PortBuf2;
  HelpBufPtr: pointer absolute HelpBuf;
  Slot68: array[0..1] of record v: byte; f: array[1..55] of byte end absolute PhonFlag16;
  PhonFlag16Buffer: array[0..1] of TByteArray56 absolute PhonFlag16;
  Slot7: array[0..1] of record v: byte; f: array[1..55] of byte end absolute HostFlag25;
  Slot8: array[0..1] of record v: byte; f: array[1..55] of byte end absolute HostFlag26;
  HostFlag26Buffer: array[0..1] of TStr55 absolute HostFlag26;
  Slot9: array[0..1] of record v: word; f: array[1..2] of byte end absolute TranFlag13;
  TranFlag13Buffer: array[0..1] of TByteArray4 absolute TranFlag13;
  Slot31: array[0..1] of record v: byte; f: array[1..3] of byte end absolute TranFlag15;
  Slot32: array[0..1] of record v: byte; f: array[1..3] of byte end absolute ImpoFlag;
  Slot10: array[0..1] of record v: longint; f: array[1..52] of byte end absolute ImpoFlag;
  Slot11: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag32;
  Slot12: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfFlag33;
  Slot13: array[0..1] of record v: byte; f: array[1..55] of byte end absolute ConfBuf6;
  Slot25: array[0..1] of record v: byte; f: array[1..50] of byte end absolute DialFlag13;
  DialFlag13Buffer: array[0..1] of TStr50 absolute DialFlag13;
  HostBuf2Buffer: array[0..1] of TStr12 absolute HostBuf2;
  CallNumValue: byte absolute CallNum;
  ImpoFlag8Text: string absolute ImpoFlag8;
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
    UserFlag50 := SetuFlag10;
    if Slot8[ImpoFlag].v=0 then begin
      ImpoFlag := 1;
    end;
    for CallNum := 1 to 10 do begin
      WriteAt(24, CallNum + 2, RepeatChar(32, 52));
      WriteAt(1, CallNum + 2, ' '+PadRight(HostFlag26Buffer[CallNum], 20));
      if Slot8[CallNum].v<>0 then begin
        if ImpoFlag=CallNum then begin
          WriteColourAt(1, CallNum + 2, FileFlag14, chr(FileFlag15));
        end;
        UserFlag50 := SetuFlag10;
        if Slot68[CallNum].v=1 then begin
          if ConfFlag4<>0 then begin
            WriteAt(25, CallNum + 2, 'Test skipped');
          end else begin
            Val37 := ClassifyUart(Slot9[Slot7[CallNum].v].v, 1);
            WriteAt(25, CallNum + 2, PortBufBuffer[Temp4]);
            if Val37=4 then begin
              if FifoStatus(Slot9[Slot7[CallNum].v].v)<>0 then begin
                ImpoFlag8Text := 'FIFO';
              end else begin
                ImpoFlag8Text := 'fifo';
              end;
              WriteAt(32, CallNum + 2, ImpoFlag8Text);
            end;
          end;
          WriteAt(55, CallNum + 2, '$'+HexWord(Slot9[Slot7[CallNum].v].v)+'    '+HexOctet(
Slot31[Slot7[CallNum].v].v)+'     '+HexOctet(Slot32[Slot7[CallNum].v].v));
        end else begin
          WriteAt(25, CallNum + 2, PortBuf2Buffer[Slot68[CallNum].v]);
        end;
        WriteAt(40, CallNum + 2, LongStr(Slot7[CallNum].v)+' '+NumberField(Slot10[CallNum].v, 6)+'  '+
LongStr(Slot11[CallNum].v)+chr(Slot12[CallNum].v)+LongStr(Slot13[CallNum].v));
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
    if PortFlag=0 then begin
      RunTermEng7;
    end;
    OpenWindow(CentreCol - 16, 7, CentreCol + 14, 18, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Configure comports ');
    WriteAt(9, 1, 'Address  Irq  Vector');
    UserFlag50 := ConfFlag30;
    WriteAt(0, 2, 'Ã'+RepeatChar(TranFlag, 29)+'´');
    WriteAt(7, 2, 'Â');
    WriteAt(7, 11, chr(UserFlag4));
    ProcessWindows(7, 3, 7, 10, DialFlag4);
    for CallNum := 1 to 8 do begin
      WriteColourAt(2, CallNum + 2, UserFlag9, 'COM'+LongStr(CallNum));
      WriteColourAt(9, CallNum + 2, SetuFlag10, '$'+HexWord(Slot9[CallNum].v)+'    '+HexOctet(Slot31[CallNum].v)+
'     '+HexOctet(Slot32[CallNum].v));
    end;
    FormatHelpListFiles(6);
    repeat
      SetHelpTopic('COMMUNIC.HLP', '^hConfigure comports^n');           { Select help for this screen. }
      HelpBufPtr := @ShowContextHelp;
      LastKey := PickItem(3, 8, Val39, ConfFlag31, 1, 6, 1);
      if LastKey=13 then begin
        with PFields(@TranFlag13Buffer[Val39])^ do begin
          Val35 := 1;
          UserFlag := 1;
          WinPFlag10 := 0;
          ImpoFlag8Text := HexWord(Num6);
          LastKey := RunWinPick4(10, Val39 + 2, SetuFlag10, SetuFlag11, 4, ImpoFlag8Text, ProtBuf3View);
          Num6 := HexToLong(ImpoFlag8Text);
          WriteColourAt(9, Val39 + 2, SetuFlag10, '$'+HexWord(Num6));
          ImpoFlag8Text := HexOctet(Val);
          if LastKey=13 then begin
            LastKey := RunWinPick4(18, Val39 + 2, SetuFlag10, SetuFlag11, 2, ImpoFlag8Text, ProtBuf3View);
          end;
          Val := word(HexToLong(ImpoFlag8Text));
          WriteColourAt(18, Val39 + 2, SetuFlag10, HexOctet(Val));
          if Val>15 then begin
            Val := 15;
          end;
          if Val<8 then begin
            ImpoFlag8Text := HexOctet(Val + 8);
          end else begin
            ImpoFlag8Text := HexOctet(Val + 104);
          end;
          if LastKey=13 then begin
            LastKey := RunWinPick4(25, Val39 + 2, SetuFlag10, SetuFlag11, 2, ImpoFlag8Text, ProtBuf3View);
          end;
          Val2 := word(HexToLong(ImpoFlag8Text));
          WriteColourAt(25, Val39 + 2, SetuFlag10, HexOctet(Val2));
        end;
        UserFlag := 0;
        LastKey := 0;
      end;
    until LastKey=27;
    LastKey := 0;
    CloseWindow;
    for Val41 := 0 to 7 do begin
      InfoBufBuffer[Temp5] := Slot9[Temp5 + 1].v;
      InfoBuf2Buffer[Temp5] := Slot31[Temp5 + 1].v;
      InfoBuf3Buffer[Temp5] := Slot32[Temp5 + 1].v;
    end;
    if PortFlag=0 then begin
      ReportTermEngAddress(1);
    end;
    DrawPortCfg;
  end;
  { Run port cfg. }
  procedure RunPortCfg(Val42: byte);
    { Write the text in the active window. }
    procedure DrawPortCfg2(TCharArray1: byte);
    begin
      UserFlag50 := SetuFlag10;
      with PFields2(@PhonFlag16Buffer[TCharArray1])^ do begin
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
      with PFields3(@PhonFlag16Buffer[Val42])^ do begin
        WriteColourAt(39, 19, SetuFlag10, PadRight(copy(DialFlag13Buffer[Val11], 1, 36), 37));
        if Slot25[Val11].v>36 then begin
          WriteAt(75, 19, #16);
        end;
      end;
    end;
  begin
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, 23, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ' Device setup ');
    UserFlag50 := ConfFlag30;
    WriteAt(37, 0, chr(UserFlag3));
    ProcessWindows(37, 1, 37, 21, DialFlag4);
    WriteAt(37, 22, chr(UserFlag4));
    UserFlag50 := UserFlag9;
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
    with PFields4(@PhonFlag16Buffer[Val42])^ do begin
      WriteAt(39, 1, PortBuf2Buffer[Val12]);
      WriteAt(39, 2, LongStr(Val13));
      WriteAt(39, 3, Temp);
      WriteAt(39, 4, LongStr(Total9));
      WriteAt(39, 5, YesNo(Val14));
      WriteAt(39, 6, LongStr(Val15)+','+LongStr(Val16)+','+chr(Val17));
      WriteAt(39, 7, Temp2);
      WriteAt(39, 8, HostBuf2Buffer[Val18]);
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
        LastKey := PickItem(1, 21, PortFlag3, ConfFlag31, 1, 36, 1);
        if LastKey=13 then begin
          case PortFlag3 of
            1: begin
              inc(Val12);
              if Val12>4 then begin
                Val12 := 0;
              end;
              WriteAt(39, 1, PadRight(PortBuf2Buffer[Val12], 20));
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
              WriteColourAt(39, 2, SetuFlag10, LongStr(Val13));
            end;
            3: begin
              SetuNum4 := GetTermEng3(39, 3, 20, Temp3);
            end;
            4: begin
              ShowConfigBaud(ScreenCols - 20, Val24, Val12);
              WriteColourAt(39, 4, SetuFlag10, LongStr(Total9)+'      ');
            end;
            5: begin
              ToggleYesNo(39, 5, Val14);
            end;
            6: begin
              ShowConfig2(ScreenCols - 20, Val15);
              WriteColourAt(39, 6, SetuFlag10, LongStr(Val15));
              ShowConfig3(ScreenCols - 20, Val16);
              WriteColourAt(41, 6, SetuFlag10, LongStr(Val16));
              ShowConfig4(ScreenCols - 20, Val17, Val12);
              WriteColourAt(43, 6, SetuFlag10, chr(Val17));
            end;
            7: begin
              if ReportTermUtilPassword(2)<>0 then begin
                RunConfig2(Val29);
                WriteColourAt(39, 7, SetuFlag10, PadRight(Temp2, 8));
              end;
            end;
            8: begin
              CallNum := ShowDialogs2('Select costfile', HostArea2, HostArea3, HostArea4, 0, 1);
              if CallNum>0 then begin
                Val18 := CallNumValue;
                WriteColourAt(39, 8, SetuFlag10, PadRight(HostBuf2Buffer[CallNum], 12));
              end;
            end;
            9: begin
              SetuNum4 := DrawWinPick4(39, 9, SetuFlag10, SetuFlag11, 5, 8192, Val30);
              if Num8<2048 then begin
                Num8 := 2048;
              end;
              WriteAt(39, 9, LongStr(Num8)+'    ');
            end;
            10: begin
              SetuNum4 := DrawWinPick4(39, 10, SetuFlag10, SetuFlag11, 5, 8192, Val31);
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
              SetuNum4 := DrawWinPick3(39, 14, SetuFlag10, SetuFlag11, 2, 14, Val27);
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
              SetuNum4 := DrawWinPick3(39, 17, SetuFlag10, SetuFlag11, 2, 50, Val20);
              WriteAt(39, 17, LongStr(Val20)+' ');
            end;
            18: begin
              SetuNum4 := DrawWinPick3(39, 18, SetuFlag10, SetuFlag11, 3, 128, Val21);
              if not (Val21 in [1..2, 4, 8, 16, 32, 64, 128]) then begin
                Val21 := 128;
              end;
              ComFlag := Val21;
              UserFlag50 := SetuFlag10;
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
  OpenWindow(CentreCol - 38, 4, CentreCol + 38, 22, ConfFlag30, UserFlag9, 3, 1, HostFlag27, ' Communications setup ');
  WriteColourAt(2, 1, UserFlag9, 'Device name            Device       Port  Baud  Com  Address  Irq  Vector');
  WriteAt(2, 14, 'Configure comports');
  WriteAt(2, 15, 'Check IRQ');
  WriteAt(2, 16, 'Set default values');
  WriteAt(2, 17, 'Auto installation');
  WriteColourAt(23, 0, ConfFlag30, chr(UserFlag3));
  WriteAt(23, 18, chr(UserFlag4));
  ProcessWindows(23, 1, 23, 17, DialFlag4);
  WriteAt(1, 2, RepeatChar(TranFlag, 75));
  WriteAt(0, 2, chr(SmarFlag3));
  WriteAt(76, 2, chr(SmarFlag4));
  WriteAt(23, 2, 'Å');
  WriteAt(1, 13, RepeatChar(TranFlag, 75));
  WriteAt(0, 13, chr(SmarFlag3));
  WriteAt(76, 13, chr(SmarFlag4));
  WriteAt(23, 13, 'Å');
  DrawPortCfg;
  WriteColourAt(39, 15, UserFlag9, chr(FileFlag15)+' = Default device');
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
    ConfFlag12 := 0;
    LastKey := PickItem(3, 15, PortFlag2, ConfFlag31, 1, 22, 1);
    if (LastKey=13) or (LastKey=32) then begin
      if (LastKey=32) and (PortFlag2<=10) and (Slot8[PortFlag2].v<>0) then begin
        WriteColourAt(1, ImpoFlag + 2, SetuFlag10, ' ');
        ImpoFlag := PortFlag2;
        WriteColourAt(1, ImpoFlag + 2, FileFlag14, chr(FileFlag15));
        if PortFlag=0 then begin
          RunTermEng7;
          SetTermEng9(ImpoFlag);
          ReportTermEngAddress(1);
        end;
        DrawPortCfg;
      end else begin
        if LastKey<>32 then begin
          case PortFlag2 of
            1..10: begin
              RunPortCfg(PortFlag2);
              if (XferFlag22=ImpoFlag) and (PortFlag=0) then begin
                RunTermEng7;
                SetTermEng9(XferFlag22);
                ReportTermEngAddress(1);
              end;
            end;
            12: begin
              ShowTermUtil4;
              ShowPortCfgAddress;
              if (Val35<>0) and (PortFlag=0) then begin
                RunTermEng7;
                SetTermEng9(XferFlag22);
                ReportTermEngAddress(1);
              end;
              CloseTermUtil;
            end;
            13: begin
              if PortFlag=0 then begin
                ShowTermUtil4;
                RunTermEng7;
                OpenWindow(CentreCol - 35, 10, CentreCol + 35, 20, ConfFlag30, UserFlag9, 3, 1, HostFlag27,
  ' Check IRQ ');
                ImpoFlag8 := 0;
                RunIrqProbe(ImpoFlag8Text, 255);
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
