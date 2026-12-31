{ Terminal setup. }
{$G+,A+}
unit TermCfg;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, PbServ, DosUti29, UserCfg, TermKeys, LineTime,
  DosUti26, ColoSele, WritRese, AsynProf, DosUti27, StriMess;
type
  TItem = record v: Byte; x: array[1..55] of Byte end;
  TItems = array[0..1159] of TItem;
  TItems2 = array[0..1159] of TStr55;
  TItem2 = record v: Word; x: array[1..2] of Byte end;
  TItems3 = array[0..16249] of TItem2;
  TItems4 = array[0..5415] of TStr11;
  TItem3 = record v: Byte; x: array[1..3] of Byte end;
  TItems5 = array[0..16249] of TItem3;
  TItem4 = record v: Longint; x: array[1..52] of Byte end;
  TItems6 = array[0..1159] of TItem4;
  TView = record case Byte of 0: (FieldWord: Word);
    1: (Filler: array[1..2] of Byte; FieldValue: Byte);
    2: (Filler2: array[1..3] of Byte; FieldValue2: Byte) end;
  TItems7 = array[0..16249] of TView;
  TItems8 = array[0..32499] of Word;
  TItems9 = array[0..64999] of Byte;
  TView2 = record case Byte of 0: (Filler3: array[1..23] of Byte; FieldCount: Longint);
    1: (Filler: array[1..28] of Byte; FieldValue3: Byte);
    2: (Filler2: array[1..29] of Byte; FieldValue4: Byte);
    3: (Filler4: array[1..30] of Byte; FieldValue5: Byte);
    4: (Filler5: array[1..33] of Byte; FieldWord2: Word);
    5: (Filler6: array[1..36] of Byte; FieldValue6: Byte);
    6: (Filler7: array[1..37] of Byte; FieldValue7: Byte);
    7: (Filler8: array[1..38] of Byte; FieldValue8: Byte);
    8: (Filler9: array[1..39] of Byte; FieldValue9: Byte);
    9: (Filler10: array[1..40] of Byte; FieldValue10: Byte) end;
  TItem5 = record v: TView2; x: array[1..15] of Byte end;
  TItems10 = array[0..1159] of TItem5;
  TItems11 = array[0..1014] of TStr63;
  TItem6 = record v: Byte; x: array[1..63] of Byte end;
  TItems12 = array[0..1014] of TItem6;
  TView3 = record case Byte of 0: (Filler3: array[1..43] of Byte; FieldValue11: Byte) end;
  TItem7 = record v: TView3; x: array[1..12] of Byte end;
  TItems13 = array[0..1159] of TItem7;
  TItems14 = array[0..4999] of TStr12;
  TView4 = record case Byte of 0: (FieldValue12: Byte);
    1: (Filler: array[1..1] of Byte; FieldValue13: Byte);
    2: (Filler2: array[1..2] of Byte; FieldText: TStr53);
    3: (Filler4: array[1..2] of Byte; FieldData: TStr20);
    4: (Filler5: array[1..23] of Byte; FieldValue14: Byte);
    5: (Filler6: array[1..23] of Byte; FieldCount: Longint);
    6: (Filler7: array[1..27] of Byte; FieldValue15: Byte);
    7: (Filler8: array[1..28] of Byte; FieldValue3: Byte);
    8: (Filler9: array[1..29] of Byte; FieldValue4: Byte);
    9: (Filler10: array[1..30] of Byte; FieldValue5: Byte);
    10: (Filler11: array[1..31] of Byte; FieldValue16: Byte);
    11: (Filler12: array[1..31] of Byte; FieldWord3: Word);
    12: (Filler13: array[1..33] of Byte; FieldValue17: Byte);
    13: (Filler14: array[1..33] of Byte; FieldWord2: Word);
    14: (Filler15: array[1..35] of Byte; FieldValue18: Byte);
    15: (Filler16: array[1..36] of Byte; FieldValue6: Byte);
    16: (Filler17: array[1..37] of Byte; FieldValue7: Byte);
    17: (Filler18: array[1..38] of Byte; FieldValue8: Byte);
    18: (Filler19: array[1..39] of Byte; FieldValue9: Byte);
    19: (Filler20: array[1..40] of Byte; FieldValue10: Byte);
    20: (Filler21: array[1..41] of Byte; FieldValue19: Byte);
    21: (Filler22: array[1..42] of Byte; FieldValue20: Byte);
    22: (Filler23: array[1..43] of Byte; FieldValue11: Byte);
    23: (Filler24: array[1..44] of Byte; FieldValue21: Byte);
    24: (Filler25: array[1..45] of Byte; FieldValue22: Byte);
    25: (Filler26: array[1..46] of Byte; FieldValue23: Byte);
    26: (Filler27: array[1..46] of Byte; FieldText2: TStr9);
    27: (Filler28: array[1..55] of Byte; FieldValue24: Byte) end;
  TItems15 = array[0..1159] of TView4;
var
  PbSeArea21Value: Byte absolute PbSeArea21;
  WritArea38Index: Integer absolute WritArea38;
  LogCArea2Text: String absolute LogCArea2;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ProtocolCharsView: TSet32 absolute ProtocolChars;
  WritArea38Value: Byte absolute WritArea38;
  ParityOptionsValue: Byte absolute ParityOptions;
  ModeArea46View2: TItems absolute ModeArea46;
  ModeArea46View: TItems2 absolute ModeArea46;
  CfgArea5View2: TItems absolute CfgArea5;
  HostArea26View: TItems3 absolute HostArea26;
  ModeArea45View: TItems absolute ModeArea45;
  UartNamesView: TItems4 absolute UartNames;
  HostArea28View: TItems5 absolute HostArea28;
  PbSeArea21View2: TItems5 absolute PbSeArea21;
  PbSeArea21View: TItems6 absolute PbSeArea21;
  ModeArea47View: TItems absolute ModeArea47;
  ModeArea48View: TItems absolute ModeArea48;
  ModeArea49View: TItems absolute ModeArea49;
  HostArea26View2: TItems7 absolute HostArea26;
  PortAddressesView: TItems8 absolute PortAddresses;
  PortIrqsView: TItems9 absolute PortIrqs;
  PortControlsView: TItems9 absolute PortControls;
  CfgArea5View3: TItems10 absolute CfgArea5;
  PhonArea36View: TItems11 absolute PhonArea36;
  PhonArea36View3: TItems12 absolute PhonArea36;
  CfgArea5View4: TItems13 absolute CfgArea5;
  HostArea29View: TItems14 absolute HostArea29;
  CfgArea5View5: TItems15 absolute CfgArea5;
function TermCfgGetUart(Arg: Byte): String;
procedure TermCfgUpdateTermCfg2;
implementation

{$F+}
function TermCfgGetUart(Arg: Byte): String;
begin
  case Arg of
    0:
      begin
        TermCfgGetUart := 'No device';
      end;
    1:
      begin
        TermCfgGetUart := 'UART/Serial';
      end;
    2:
      begin
        TermCfgGetUart := 'Interrupt 14h';
      end;
    3:
      begin
        TermCfgGetUart := 'Fossil';
      end;
    4:
      begin
        TermCfgGetUart := 'Digiboard';
      end;
  end;
end;

{$F+}
procedure TermCfgUpdateTermCfg2;
var
  Value: Byte;
  Value2: Byte;
  Temp: Shortint absolute Value2;
  {$F+}
  procedure TermCfgUpdateTest;
  begin
    CostArea99 := CostArea22;
    if ModeArea46View2[PbSeArea21Value].v = 0 then
    begin
      PbSeArea21Value := 1;
    end;
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele14(24, WritArea38 + 2, ClearStriMess(32, 52));
      ColoSeleUpdateColoSele14(1, WritArea38 + 2, ' '+StriMessClearStriMess(ModeArea46View[WritArea38], 20));
      if ModeArea46View2[WritArea38].v <> 0 then
      begin
        if PbSeArea21Value = WritArea38 then
        begin
          ColoSeleUpdateColoSele16(1, WritArea38 + 2, ModeArea44, Chr(ClosArea99));
        end;
        CostArea99 := CostArea22;
        if CfgArea5View2[WritArea38].v = 1 then
        begin
          if ModeArea7 <> 0 then
          begin
            ColoSeleUpdateColoSele14(25, WritArea38 + 2, 'Test skipped');
          end
          else
          begin
            Value2 := AsynProfGetAsynProf8(HostArea26View[ModeArea45View[WritArea38].v].v, 1);
            ColoSeleUpdateColoSele14(25, WritArea38 + 2, UartNamesView[Temp]);
            if Value2 = 4 then
            begin
              if AsynProfGetAsynProf9(HostArea26View[ModeArea45View[WritArea38].v].v) <> 0 then
              begin
                LogCArea2Text := 'FIFO';
              end
              else
              begin
                LogCArea2Text := 'fifo';
              end;
              ColoSeleUpdateColoSele14(32, WritArea38 + 2, LogCArea2Text);
            end;
          end;
          ColoSeleUpdateColoSele14(55, WritArea38 + 2, '$'+DosUti29GetDosUti292(
  HostArea26View[ModeArea45View[WritArea38].v].v)+
'    '+DosUti29GetDosUti293(HostArea28View[ModeArea45View[WritArea38].v].v)+'     '+DosUti29GetDosUti293(
PbSeArea21View2[ModeArea45View[WritArea38].v].v));
        end
        else
        begin
          ColoSeleUpdateColoSele14(25, WritArea38 + 2, TermCfgGetUart(CfgArea5View2[WritArea38].v));
        end;
        ColoSeleUpdateColoSele14(40, WritArea38 + 2, StriMessGetStriMess2(ModeArea45View[WritArea38].v)+' '+
  StriMessGetStriMess(
PbSeArea21View[WritArea38].v, 6)+'  '+StriMessGetStriMess2(ModeArea47View[WritArea38].v)+Chr(
ModeArea48View[WritArea38].v)+StriMessGetStriMess2(ModeArea49View[WritArea38].v));
      end;
    end;
  end;

  {$F+}
  procedure TermCfgUpdateAddress;
  var
    Value3: Byte;
    Temp2: Shortint;
    Value4: Byte absolute Temp2;
  begin
    Value3 := 1;
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 16, 7, CentreCol + 14, 18, CostArea20, CostArea21, 3, 1, HostArea15, ' Configure comports ');
    ColoSeleUpdateColoSele14(9, 1, 'Address  Irq  Vector');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(0, 2, #195+ClearStriMess(InfoArea, 29)+#180);
    ColoSeleUpdateColoSele14(7, 2, #194);
    ColoSeleUpdateColoSele14(7, 11, Chr(CostArea4));
    ColoSeleUpdateColoSele11(7, 3, 7, 10, CostArea5);
    for WritArea38Index := 1 to 8 do
    begin
      ColoSeleUpdateColoSele16(2, WritArea38 + 2, CostArea21, 'COM'+StriMessGetStriMess2(WritArea38));
      ColoSeleUpdateColoSele9(5, WritArea38 + 2, ModeArea44);
      ColoSeleUpdateColoSele16(9, WritArea38 + 2, CostArea22, '$'+DosUti29GetDosUti292(HostArea26View[WritArea38].v)+
  '    '+DosUti29GetDosUti293(
HostArea28View[WritArea38].v)+'     '+DosUti29GetDosUti293(PbSeArea21View2[WritArea38].v));
    end;
    LineTimeOpenLine(6);
    repeat
      DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hConfigure comports^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(3, 8, Value3, CostArea23, 1, 6, 1);
      if LastKey = 13 then
      begin
        with HostArea26View2[Value3] do
        begin
          Value := 1;
          CostArea := 1;
          DosUArea16 := 0;
          LogCArea2Text := DosUti29GetDosUti292(FieldWord);
          LastKey := DosUti26GetDosUti2611(10, Value3 + 2, CostArea22, SetuArea17, 4, LogCArea2Text, ProtocolCharsView);
          FieldWord := Word(UppercaseDosUti29(LogCArea2Text));
          ColoSeleUpdateColoSele16(9, Value3 + 2, CostArea22, '$'+DosUti29GetDosUti292(FieldWord));
          LogCArea2Text := DosUti29GetDosUti293(FieldValue);
          if LastKey = 13 then                                        { Check the keyboard input. }
          begin
            LastKey := DosUti26GetDosUti2611(18, Value3 + 2, CostArea22, SetuArea17, 2, LogCArea2Text, ProtocolCharsView);
          end;
          FieldValue := Word(UppercaseDosUti29(LogCArea2Text));
          ColoSeleUpdateColoSele16(18, Value3 + 2, CostArea22, DosUti29GetDosUti293(FieldValue));
          if FieldValue > 15 then
          begin
            FieldValue := 15;
          end;
          if FieldValue < 8 then
          begin
            LogCArea2Text := DosUti29GetDosUti293(FieldValue + 8);
          end
          else
          begin
            LogCArea2Text := DosUti29GetDosUti293(FieldValue + 104);
          end;
          if LastKey = 13 then                                        { Check the keyboard input. }
          begin
            LastKey := DosUti26GetDosUti2611(25, Value3 + 2, CostArea22, SetuArea17, 2, LogCArea2Text, ProtocolCharsView);
          end;
          FieldValue2 := Word(UppercaseDosUti29(LogCArea2Text));
          ColoSeleUpdateColoSele16(25, Value3 + 2, CostArea22, DosUti29GetDosUti293(FieldValue2));
        end;
        CostArea := 0;
        LastKey := 0;
      end;
    until LastKey = 27;                                               { Check the keyboard input. }
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    if CfgArea2 = 0 then
    begin
      WritReseUpdateWritRese21;
    end;
    for Value4 := 0 to 7 do
    begin
      PortAddressesView[Temp2] := HostArea26View[Temp2 + 1].v;
      PortIrqsView[Temp2] := HostArea28View[Temp2 + 1].v;
      PortControlsView[Temp2] := PbSeArea21View2[Temp2 + 1].v;
    end;
    if CfgArea2 = 0 then
    begin
      WritReseUpdateOpen(1);
    end;
    TermCfgUpdateTest;
  end;

  {$F+}
  procedure TermCfgUpdateTermCfg(InnerArg: Byte);
    {$F+}
    procedure UpdateTermCfg(Value5: Byte);
    begin
      CostArea99 := CostArea22;
      with CfgArea5View3[Value5].v do
      begin
        ColoSeleUpdateColoSele14(39, 4, StriMessClearStriMess(StriMessGetStriMess2(FieldCount), 6));
        ColoSeleUpdateColoSele14(39, 6, StriMessGetStriMess2(FieldValue3)+','+StriMessGetStriMess2(FieldValue5)+','+Chr(
  FieldValue4));
        ColoSeleUpdateColoSele14(39, 10, StriMessGetStriMess2(FieldWord2)+'  ');
        ColoSeleUpdateColoSele14(39, 12, StriMessGetStriMess27(FieldValue6));
        ColoSeleUpdateColoSele14(39, 13, StriMessGetStriMess27(FieldValue7));
        ColoSeleUpdateColoSele14(39, 14, StriMessGetStriMess2(FieldValue8)+' ');
        ColoSeleUpdateColoSele14(39, 15, StriMessGetStriMess28(FieldValue9));
        ColoSeleUpdateColoSele14(39, 16, StriMessGetStriMess28(FieldValue10));
      end;
    end;

    {$F+}
    procedure TermCfgClosePort;
    begin
      with CfgArea5View4[InnerArg].v do
      begin
        ColoSeleUpdateColoSele16(39, 19, CostArea22, StriMessClearStriMess(Copy(PhonArea36View[FieldValue11], 1, 36),
  37));
        if PhonArea36View3[FieldValue11].v > 36 then
        begin
          ColoSeleUpdateColoSele14(75, 19, #16);
        end;
      end;
    end;

  begin
    WriteMemory(CentreCol - 39, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' Device setup ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(37, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele11(37, 1, 37, 21, CostArea5);
    ColoSeleUpdateColoSele14(37, 22, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'S', 'Serial interface');
    TermKeysUpdateTermKeys16(2, 2, 'C', 'Comport');
    TermKeysUpdateTermKeys16(2, 3, 'D', 'Device name');
    TermKeysUpdateTermKeys16(2, 4, 'B', 'Baudrate');
    TermKeysUpdateTermKeys16(2, 5, 'L', 'Lock port');
    TermKeysUpdateTermKeys16(2, 6, 'T', 'Databits / Stopbits / Parity');
    TermKeysUpdateTermKeys16(2, 7, 'P', 'Phonebook');
    ColoSeleUpdateColoSele14(47, 7, '.FON');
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
    UpdateTermCfg(InnerArg);
    with CfgArea5View5[InnerArg] do
    begin
      ColoSeleUpdateColoSele14(39, 1, TermCfgGetUart(FieldValue12));
      ColoSeleUpdateColoSele14(39, 2, StriMessGetStriMess2(FieldValue13));
      ColoSeleUpdateColoSele14(39, 3, FieldText);
      ColoSeleUpdateColoSele14(39, 4, StriMessGetStriMess2(FieldCount));
      ColoSeleUpdateColoSele14(39, 5, StriMessGetStriMess28(FieldValue15));
      ColoSeleUpdateColoSele14(39, 6, StriMessGetStriMess2(FieldValue3)+','+StriMessGetStriMess2(FieldValue5)+','+Chr(
  FieldValue4));
      ColoSeleUpdateColoSele14(39, 7, FieldText2);
      ColoSeleUpdateColoSele14(39, 8, HostArea29View[FieldValue24]);
      ColoSeleUpdateColoSele14(39, 9, StriMessGetStriMess2(FieldWord3));
      ColoSeleUpdateColoSele14(39, 11, StriMessGetStriMess27(FieldValue18));
      ColoSeleUpdateColoSele14(39, 17, StriMessGetStriMess2(FieldValue19));
      ColoSeleUpdateColoSele14(39, 18, StriMessGetStriMess2(FieldValue20));
      ColoSeleUpdateColoSele14(39, 20, StriMessGetStriMess28(FieldValue21));
      ColoSeleUpdateColoSele14(39, 21, StriMessGetStriMess28(FieldValue22));
      TermCfgClosePort;
      repeat
        LogCArea2Text := 'SCDBLTPFEZXWHUKRAIGON';
        Move(CostArea8, CostArea9, LogCArea2);                        { Copy the data to the destination. }
        DosUti26UpdateDosUti2611('COMMUNIC.HLP', '^hDevice setup^n');
        SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
        LineTimeOpenLine(5);
        LastKey := DosUti26ClearDosUti26(1, 21, CfgArea7, CostArea23, 1, 36, 1);
        if LastKey = 13 then
        begin
          case CfgArea7 of
            1:
              begin
                Inc(FieldValue12);
                if FieldValue12 > 4 then
                begin
                  FieldValue12 := 0;
                end;
                ColoSeleUpdateColoSele14(39, 1, StriMessClearStriMess(TermCfgGetUart(FieldValue12), 20));
                ModemEdUpdateModemEd10(FieldValue12, FieldValue14);
                if FieldValue12 <> 1 then
                begin
                  case FieldValue4 of
                    77, 83:
                      begin
                        FieldValue4 := 78;
                      end;
                  end;
                  FieldValue6 := 0;
                  FieldValue7 := 0;
                  FieldValue8 := 0;
                  FieldValue9 := 0;
                end
                else
                begin
                  FieldValue6 := 1;
                  FieldValue7 := 0;
                  FieldValue8 := 14;
                  FieldValue9 := 0;
                end;
                UpdateTermCfg(InnerArg);
              end;
            2:
              begin
                ModemEdUpdateModemEd11(ScreenCols - 20, FieldValue13);
                ColoSeleUpdateColoSele16(39, 2, CostArea22, StriMessGetStriMess2(FieldValue13));
              end;
            3:
              begin
                SetuArea9 := WritReseGetWritRese2(39, 3, 20, FieldData);
              end;
            4:
              begin
                ModemEdUpdateSelect2(ScreenCols - 20, FieldValue14, FieldValue12);
                ColoSeleUpdateColoSele16(39, 4, CostArea22, StriMessGetStriMess2(FieldCount)+'      ');
              end;
            5:
              begin
                ColoSeleUpdateColoSele25(39, 5, FieldValue15);
              end;
            6:
              begin
                ModemEdUpdateModemEd12(ScreenCols - 20, FieldValue3);
                ColoSeleUpdateColoSele16(39, 6, CostArea22, StriMessGetStriMess2(FieldValue3));
                ModemEdUpdateModemEd13(ScreenCols - 20, FieldValue5);
                ColoSeleUpdateColoSele16(41, 6, CostArea22, StriMessGetStriMess2(FieldValue5));
                ModemEdUpdateModemEd14(ScreenCols - 20, FieldValue4, FieldValue12);
                ColoSeleUpdateColoSele16(43, 6, CostArea22, Chr(FieldValue4));
              end;
            7:
              begin
                if TermKeysGetTermKeys2(2) <> 0 then
                begin
                  ModemEdUpdateModemEd9(FieldValue23);
                  ColoSeleUpdateColoSele16(39, 7, CostArea22, StriMessClearStriMess(FieldText2, 8));
                end;
              end;
            8:
              begin
                WritArea38 := DialogsGetDialogs13('Select costfile', PbSeArea369, HostArea30, HostArea31, 0, 1);
                if WritArea38 > 0 then
                begin
                  FieldValue24 := WritArea38Value;
                  ColoSeleUpdateColoSele16(39, 8, CostArea22, StriMessClearStriMess(HostArea29View[WritArea38], 12));
                end;
              end;
            9:
              begin
                SetuArea9 := DosUti26GetDosUti2614(39, 9, CostArea22, SetuArea17, 5, 8192, FieldValue16);
                if FieldWord3 < 2048 then
                begin
                  FieldWord3 := 2048;
                end;
                ColoSeleUpdateColoSele14(39, 9, StriMessGetStriMess2(FieldWord3)+'    ');
              end;
            10:
              begin
                SetuArea9 := DosUti26GetDosUti2614(39, 10, CostArea22, SetuArea17, 5, 8192, FieldValue17);
                if FieldWord2 < 2048 then
                begin
                  FieldWord2 := 2048;
                end;
                ColoSeleUpdateColoSele14(39, 10, StriMessGetStriMess2(FieldWord2)+'    ');
              end;
            11:
              begin
                ColoSeleUpdateColoSele24(39, 11, FieldValue18);
                TermKeysUpdateTermKeys8('Software flowcontrol turned '+StriMessGetStriMess27(FieldValue18), 1);
              end;
            12:
              begin
                ColoSeleUpdateColoSele24(39, 12, FieldValue6);
                TermKeysUpdateTermKeys8('Hardware flowcontrol turned '+StriMessGetStriMess27(FieldValue6), 1);
              end;
            13:
              begin
                if FieldValue7 = 0 then
                begin
                  WritArea38 := DialogsGetDialogs12('Do not enable DSR/DTR unless you are 100% sure you need it',
'No, I am not sure what DSR/DTR do', 'Ignore warning', 0, 1);
                end
                else
                begin
                  WritArea38 := 2;
                end;
                if WritArea38 = 2 then
                begin
                  ColoSeleUpdateColoSele24(39, 13, FieldValue7);
                end;
              end;
            14:
              begin
                SetuArea9 := DosUti26GetDosUti2612(39, 14, CostArea22, SetuArea17, 2, 14, FieldValue8);
                if not (FieldValue8 in [1, 4, 8, 14]) then
                begin
                  FieldValue8 := 0;
                end;
                ColoSeleUpdateColoSele14(39, 14, StriMessGetStriMess2(FieldValue8)+' ');
              end;
            15:
              begin
                ColoSeleUpdateColoSele25(39, 15, FieldValue9);
              end;
            16:
              begin
                ColoSeleUpdateColoSele25(39, 16, FieldValue10);
              end;
            17:
              begin
                SetuArea9 := DosUti26GetDosUti2612(39, 17, CostArea22, SetuArea17, 2, 50, FieldValue19);
                ColoSeleUpdateColoSele14(39, 17, StriMessGetStriMess2(FieldValue19)+' ');
              end;
            18:
              begin
                SetuArea9 := DosUti26GetDosUti2612(39, 18, CostArea22, SetuArea17, 3, 128, FieldValue20);
                if not (FieldValue20 in [1, 2, 4, 8, 16, 32, 64, 128]) then
                begin
                  FieldValue20 := 128;
                end;
                ParityOptionsValue := FieldValue20;
                CostArea99 := CostArea22;
                ColoSeleUpdateColoSele14(39, 18, StriMessGetStriMess2(FieldValue20)+'  ');
              end;
            19:
              begin
                ModemEdGetSend(FieldValue11, 0);
                TermCfgClosePort;
              end;
            20:
              begin
                ColoSeleUpdateColoSele25(39, 20, FieldValue21);
              end;
            21:
              begin
                ColoSeleUpdateColoSele25(39, 21, FieldValue22);
              end;
          end;
          LastKey := 0;                                               { Check the keyboard input. }
        end;
      until LastKey = 27;
    end;
    ColoSeleUpdateColoSele28;
    TermCfgUpdateTest;
    LastKey := 0;
  end;

begin
  Value := 0;
  WriteMemory(CentreCol - 38, 4, CentreCol + 38, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Communications setup ');
  ColoSeleUpdateColoSele16(2, 1, CostArea21, ('Device name            Device       '+
  'Port  Baud  Com  Address  Irq  Vector'));
  TermKeysUpdateTermKeys16(2, 14, 'C', 'Configure comports');
  TermKeysUpdateTermKeys16(2, 15, 'H', 'Check IRQ');
  TermKeysUpdateTermKeys16(2, 16, 'S', 'Set default values');
  TermKeysUpdateTermKeys16(2, 17, 'A', 'Auto installation');
  ColoSeleUpdateColoSele16(23, 0, CostArea20, Chr(CostArea3));
  ColoSeleUpdateColoSele14(23, 18, Chr(CostArea4));
  ColoSeleUpdateColoSele11(23, 1, 23, 17, CostArea5);
  ColoSeleUpdateColoSele14(1, 2, ClearStriMess(InfoArea, 75));
  ColoSeleUpdateColoSele14(0, 2, Chr(CostArea6));
  ColoSeleUpdateColoSele14(76, 2, Chr(CostArea7));
  ColoSeleUpdateColoSele14(23, 2, #197);
  ColoSeleUpdateColoSele14(1, 13, ClearStriMess(InfoArea, 75));
  ColoSeleUpdateColoSele14(0, 13, Chr(CostArea6));
  ColoSeleUpdateColoSele14(76, 13, Chr(CostArea7));
  ColoSeleUpdateColoSele14(23, 13, #197);
  TermCfgUpdateTest;
  ColoSeleUpdateColoSele16(33, 14, 8, 'Async Professional 2.02 enhanced');
  ColoSeleUpdateColoSele16(25, 17, CostArea21, Chr(ClosArea99)+' = Default device');
  ColoSeleUpdateColoSele9(25, 17, ModeArea44);
  repeat
    CfgArea4 := 67;
    ModeArea34 := 72;
    ModeArea35 := 83;
    ModeArea36 := 65;
    DosUti26UpdateDosUti2611('COMMUNIC.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LineTimeOpenLine(4);
    ModeArea4 := 1;
    ModeArea40 := 32;
    ModeArea3 := 0;
    CfgArea3 := 0;
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(3, 15, CfgArea6, CostArea23, 1, 22, 1);
    if (LastKey = 13) or (LastKey = 32) then
    begin
      if (LastKey = 32) and (CfgArea6 <= 10) and (ModeArea46View2[CfgArea6].v <> 0) then
      begin
        ColoSeleUpdateColoSele16(1, PbSeArea21Value + 2, CostArea22, ' ');
        PbSeArea21Value := CfgArea6;
        ColoSeleUpdateColoSele16(1, PbSeArea21Value + 2, ModeArea44, Chr(ClosArea99));
        if CfgArea2 = 0 then
        begin
          WritReseUpdateWritRese21;
          WritReseUpdateWritRese20(PbSeArea21Value);
          WritReseUpdateOpen(1);
        end;
        TermCfgUpdateTest;
      end
      else if LastKey <> 32 then
      begin
        case CfgArea6 of
          1..10:
            begin
              TermCfgUpdateTermCfg(CfgArea6);
              if (FileArea52 = PbSeArea21Value) and (CfgArea2 = 0) then
              begin
                WritReseUpdateWritRese21;
                WritReseUpdateWritRese20(FileArea52);
                WritReseUpdateOpen(1);
              end;
            end;
          12:
            begin
              ColoSeleUpdateColoSele30;
              TermCfgUpdateAddress;
              if (Value <> 0) and (CfgArea2 = 0) then
              begin
                WritReseUpdateWritRese21;
                WritReseUpdateWritRese20(FileArea52);
                WritReseUpdateOpen(1);
              end;
              ColoSeleUpdateColoSele31;
            end;
          13:
            begin
              if CfgArea2 = 0 then
              begin
                ColoSeleUpdateColoSele30;
                WritReseUpdateWritRese21;
                WriteMemory(CentreCol - 35, 10, CentreCol + 35, 20, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Check IRQ ');
                LogCArea2 := 0;
                UserCfgUpdateUserCfg14(LogCArea2, 255);
                LastKey := GetDosUti27;                               { Check the keyboard input. }
                WritReseUpdateOpen(1);
                LastKey := 0;
                ColoSeleUpdateColoSele28;
                ColoSeleUpdateColoSele31;
              end
              else
              begin
                TermKeysUpdateTermKeys8('Not available when only configuring', 1);
              end;
            end;
          14:
            begin
              if DialogsGetDialogs11('Lose all current COM-settings ?', 0, 0) <> 0 then
              begin
                PbServUpdateModem;
                TermCfgUpdateTest;
              end;
            end;
          15:
            begin
              WritReseUpdateWritRese21;
              PbServGetPbServ;
              WritReseUpdateWritRese20(PbSeArea21Value);
              WritReseUpdateOpen(1);
            end;
        end;
      end;
    end;
  until LastKey = 27;                                                 { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
end;

end.
