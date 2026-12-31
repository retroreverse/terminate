{ Paths and printing. }
{$G+,A+}
unit PathPrin;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, PbFiles, TermKeys, InitOpen, ErroStat,
  FaxClass, ConnStar, ConnStri, DosUti26, ColoSele, WritRese, DosUti27, StriMess, OpCrt;
type
  TItems = array[0..16249] of Longint;
var
  PbSeAreaPtr: Pointer absolute PbSeArea;
  PbSeAreaValue: Byte absolute PbSeArea;
  PbSeAreaCount: Longint absolute PbSeArea;
  LogCArea2Text: String absolute LogCArea2;
  PbSeArea21Value: Byte absolute PbSeArea21;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  AllCharsView: TSet32 absolute AllChars;
  ModemCharsView: TSet32 absolute ModemChars;
  DownArea6Value: Byte absolute DownArea6;
  FileArea86Value: Byte absolute FileArea86;
  FileArea88Value: Byte absolute FileArea88;
  PathArea11Value: Byte absolute PathArea11;
  PathArea14Value: Byte absolute PathArea14;
  PathArea16Value: Byte absolute PathArea16;
  ErroArea10Value: Byte absolute ErroArea10;
  FaxRatesView: TItems absolute FaxRates;
procedure PathPrinWriteError;
function PathPrinGetPrint(Arg: Byte): String;
procedure PathPrinUpdatePathPrin2;
implementation

{$F+}
procedure PathPrinWriteError;
var
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Temp: TByteArray5;
  Value4: Byte;
  Value5: Byte absolute Temp;
  Total: Longint absolute Temp;
begin
  ColoSeleUpdateColoSele30;
  WriteMemory(CentreCol - 30, 5, CentreCol + 30, 18, InfoArea7, InfoArea8, 3, 1, ScrArea30, ' Testing modem ');
  ColoSeleUpdateColoSele22;
  SetWindow(CentreCol - 28, 6, CentreCol + 28, 16);
  WriteLn('Resetting to defaults...'#10);                             { Finish the output line. }
  ConnStarUpdateConnStar2(PathArea3, 0);
  PathArea5 := 1;
  PathArea4 := 2;
  PathArea6 := 9600;
  PathArea7 := 1;
  PathArea9 := 48;
  PathArea15 := 'ATDT';
  FileArea96 := PbSeArea351;
  PbSeAreaPtr := nil;
  WritArea38 := PathArea;
  PathArea := 120;
  if WritArea15<>0 then
  begin
    FaxClassClearFaxClass5(PbSeAreaValue, '', WritArea15);
    if PbSeAreaCount<>0 then
    begin
      if FaxClassGetFaxClass22(PbSeAreaPtr, Value, Value2, Value3, 1) <> 0 then
      begin
        WriteLn('Class 1   '+StriMessGetStriMess28(Value));           { Finish the output line. }
        WriteLn('Class 2   '+StriMessGetStriMess28(Value2));
        if Value2 <> 0 then
        begin
          PathArea4 := 3;
          GetFaxClass(PbSeAreaPtr, 3);
          DispatchFaxClass(PbSeAreaPtr, Value5, Value4);
          WriteLn('Faxmodem supports ', Total, ' bits/second');
          if Value4 = 49 then
          begin
            WriteLn('Faxmodem supports error correction');            { Finish the output line. }
          end
          else
          begin
            WriteLn('Faxmodem does not support error correction');
          end;
          PathArea9 := Value4;
        end
        else
        begin
          PathArea5 := 2;
        end;
        WriteLn;
        if FaxClassSetStatus4(PbSeAreaPtr, 'ATZ') <> 0 then
        begin
          PathArea7 := 0;
          WriteLn('Faxmodem supports fast init');                     { Finish the output line. }
        end
        else
        begin
          WriteLn('Faxmodem needs slow init');
        end;
      end
      else
      begin
        WriteLn('Could not detect a faxmodem on default device');
      end;
      FreeFaxClass3(PbSeAreaValue);
    end;
  end;
  PathArea := WritArea38;
  UpdateInitOpen(LogCArea2Text);
  PathArea8 := Copy(LogCArea2Text, 1, 39);                            { Extract the required part of the string. }
  ConnStarUpdateConnStar2(PbSeArea21Value, 0);
  WriteLn(#10'Press any key');
  LastKey := GetDosUti27;
  LastKey := 0;
  ColoSeleUpdateColoSele28;
  ColoSeleUpdateColoSele31;
end;

{$F+}
function PathPrinGetPrint(Arg: Byte): String;
begin
  case Arg of
    1:
      begin
        PathPrinGetPrint := 'Epson FX (8 pins)';
      end;
    2:
      begin
        PathPrinGetPrint := 'Epson LQ (24 pins)';
      end;
    3:
      begin
        PathPrinGetPrint := 'HP Laser Jet II  (150 dpi / PCL4)';
      end;
    4:
      begin
        PathPrinGetPrint := 'HP Laser Jet II  (300 dpi / PCL4)';
      end;
    5:
      begin
        PathPrinGetPrint := 'HP Laser Jet III (150 dpi / PCL5)';
      end;
    6:
      begin
        PathPrinGetPrint := 'HP Laser Jet III (300 dpi / PCL5)';
      end;
    7:
      begin
        PathPrinGetPrint := 'Use external print utility';
      end;
  end;
end;

{$F+}
procedure PathPrinUpdatePathPrin2;
  {$F+}
  procedure UpdatePathPrin;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 10, 4, CentreCol + 10, 11, CostArea20, CostArea21, 3, 1, HostArea15, ' Fax bps Rate ');
    CostArea99 := CostArea21;
    ClosArea71 := 1;
    for WritArea38Index := 1 to 6 do
    begin
      ColoSeleUpdateColoSele14(2, WritArea38Value, StriMessGetStriMess(FaxRatesView[WritArea38], 5));
      if FaxRatesView[WritArea38]=PathArea6 then
      begin
        ClosArea71 := WritArea38Value;
      end;
    end;
    DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
    if DosUti26ClearDosUti26(1, 6, ClosArea71, CostArea23, 1, 0, 0) = 13 then
    begin
      PathArea6 := FaxRatesView[ClosArea71];
    end;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

  {$F+}
  procedure PathPrinUpdatePathPrin;
    {$F+}
    procedure PathPrinUpdatePrint;
    begin
      ColoSeleUpdateColoSele30;
      WriteMemory(2, 12, 40, 20, CostArea20, CostArea21, 1, 2, HostArea15, ' Select printer ');
      CostArea99 := CostArea21;
      for WritArea38Index := 1 to 7 do
      begin
        ColoSeleUpdateColoSele14(2, WritArea38Value, PathPrinGetPrint(WritArea38Value));
      end;
      DosUti26UpdateDosUti2611('FAXMANAG.HLP', '^hPrinter setup^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 7, FileArea89, CostArea23, 1, 0, 0);
      ColoSeleUpdateColoSele28;
      ColoSeleUpdateColoSele31;
      LastKey := 0;
    end;

  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 37, 14, CentreCol + 38, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Printer setup ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(21, 1, 21, 7, CostArea5);
    ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(21, 8, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'P', 'Printer');
    TermKeysUpdateTermKeys16(2, 2, 'R', 'Printer path');
    TermKeysUpdateTermKeys16(2, 3, 'A', 'Auto print');
    TermKeysUpdateTermKeys16(2, 4, 'U', 'Use scaling');
    TermKeysUpdateTermKeys16(2, 5, 'S', 'Suppress blanks');
    TermKeysUpdateTermKeys16(2, 6, 'I', 'Print header');
    TermKeysUpdateTermKeys16(2, 7, 'E', 'External printing');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(23, 1, PathPrinGetPrint(FileArea89));
    ColoSeleUpdateColoSele14(23, 2, FileArea90);
    ColoSeleUpdateColoSele14(23, 3, StriMessGetStriMess27(FileArea94));
    ColoSeleUpdateColoSele14(23, 4, StriMessGetStriMess27(FileArea92));
    ColoSeleUpdateColoSele14(23, 5, StriMessGetStriMess27(FileArea93));
    ColoSeleUpdateColoSele14(23, 6, StriMessGetStriMess27(FileArea95));
    ColoSeleUpdateColoSele14(23, 7, FileArea91);
    repeat
      LogCArea2Text := 'PRAUSI';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineArea := 'Printer to use';
      LineArea2 := 'PRN,LPT1,LPT2,LPT3 or path+filename';
      LineArea3 := 'Print out incoming faxes at once';
      LineArea4 := 'Use scaling to fit fax on page';
      LineArea5 := 'Suppress blank lines (HP only)';
      LineArea6 := 'Print header at the top of each page';
      LineArea7 := ('External program to print faxes, use'+' /DCX to export to DCX instead of PCX');
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 7, PathArea24, CostArea23, 1, 20, 1);
      if LastKey = 13 then
      begin
        case PathArea24 of
          1:
            begin
              PathPrinUpdatePrint;
              ColoSeleUpdateColoSele14(23, 1, StriMessClearStriMess(PathPrinGetPrint(FileArea89), 50));
            end;
          2:
            begin
              CostArea := 1;
              SetuArea9 := WritReseGetWritRese2(23, 2, 46, FileArea90);
              CostArea := 0;
            end;
          3:
            begin
              ColoSeleUpdateColoSele24(23, 3, FileArea94);
            end;
          4:
            begin
              ColoSeleUpdateColoSele24(23, 4, FileArea92);
            end;
          5:
            begin
              ColoSeleUpdateColoSele24(23, 5, FileArea93);
            end;
          6:
            begin
              ColoSeleUpdateColoSele24(23, 6, FileArea95);
            end;
          7:
            begin
              SetuArea9 := WritReseGetWritRese2(23, 7, 40, FileArea91);
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

  {$F+}
  procedure PathPrinUpdatePath;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 37, 12, CentreCol + 38, 21, CostArea20, CostArea21, 3, 1, HostArea15, ' Filenames & paths ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(21, 1, 21, 8, CostArea5);
    ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(21, 9, Chr(CostArea4));
    CostArea99 := CostArea21;
    TermKeysUpdateTermKeys16(2, 1, 'F', 'Fax path');
    TermKeysUpdateTermKeys16(2, 2, 'A', 'Fax receive path');
    TermKeysUpdateTermKeys16(2, 3, 'X', 'Fax transmit path');
    TermKeysUpdateTermKeys16(2, 4, 'O', 'Font');
    TermKeysUpdateTermKeys16(2, 5, 'H', 'HP LaserJet font');
    TermKeysUpdateTermKeys16(2, 6, 'C', 'CAS PCX Logo file');
    TermKeysUpdateTermKeys16(2, 7, 'V', 'Cover page');
    TermKeysUpdateTermKeys16(2, 8, 'P', 'Fax phonebook');
    ColoSeleUpdateColoSele14(31, 8, '.FON');
    CostArea99 := CostArea22;
    ColoSeleUpdateColoSele14(23, 1, FileArea83);
    ColoSeleUpdateColoSele14(23, 2, FileArea84);
    ColoSeleUpdateColoSele14(23, 3, PathArea20);
    ColoSeleUpdateColoSele14(23, 4, PbSeArea397);
    ColoSeleUpdateColoSele14(23, 5, FileArea85);
    ColoSeleUpdateColoSele14(23, 6, PathArea21);
    ColoSeleUpdateColoSele14(23, 7, FileArea86);
    ColoSeleUpdateColoSele14(23, 8, FileArea88);
    repeat
      LogCArea2Text := 'FAXOHCVP';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      CostArea := 1;
      DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      LineArea := 'Path where all datafiles and fax utilities are located';
      LineArea2 := 'Path to store incoming faxes';
      LineArea3 := 'Path to use for outgoing faxes';
      LineArea4 := 'Font file to use when converting from text';
      LineArea5 := ('Use a HP LaserJet font instead. Must be'+' uncompressed bitmaps and not scaleable');
      LineArea6 := ('Logo file to use when sending with a CA'+'S modem. Max 1712x800 pixels can be used');
      LineArea7 := 'Default cover file to use';
      LineArea8 := 'Phonebook for your fax numbers';
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 8, PathArea23, CostArea23, 1, 20, 1);
      if LastKey = 13 then
      begin
        case PathArea23 of
          1:
            begin
              repeat
                SetuArea9 := DosUti26GetDosUti2611(23, 1, CostArea22, SetuArea17, 45, FileArea83,
  AllCharsView-ModemCharsView);
                FileArea83 := StriMessGetStriMess23(StriMessGetStriMess12(FileArea83, [32]));
              until TermScrFindDirectory(FileArea83) <> 0;
            end;
          2:
            begin
              repeat
                SetuArea9 := DosUti26GetDosUti2611(23, 2, CostArea22, SetuArea17, 45, FileArea84,
  AllCharsView-ModemCharsView);
                FileArea84 := StriMessGetStriMess23(StriMessGetStriMess12(FileArea84, [32]));
              until TermScrFindDirectory(FileArea84) <> 0;
            end;
          3:
            begin
              repeat
                SetuArea9 := DosUti26GetDosUti2611(23, 3, CostArea22, SetuArea17, 45, PathArea20,
  AllCharsView-ModemCharsView);
                PathArea20 := StriMessGetStriMess23(StriMessGetStriMess12(PathArea20, [32]));
              until TermScrFindDirectory(PathArea20) <> 0;
            end;
          4:
            begin
              SetuArea9 := WritReseGetWritRese2(23, 4, 12, PbSeArea397);
            end;
          5:
            begin
              SetuArea9 := WritReseGetWritRese2(23, 5, 12, FileArea85);
            end;
          6:
            begin
              SetuArea9 := WritReseGetWritRese2(23, 6, 12, PathArea21);
            end;
          7:
            begin
              if (SetuArea7 = 139) and (DownArea6Value = 0) then
              begin
                DialogsUpdateMenu;
              end
              else
              begin
                SetuArea9 := WritReseGetWritRese2(23, 7, 12, FileArea86);
                if (FileArea86Value <> 0) and (DialogsGetDialogs11('Edit cover file', 0, 1) <> 0) then
                begin
                  ReportDialogsEditor(FileArea83+FileArea86);
                end;
              end;
            end;
          8:
            begin
              if TermKeysGetTermKeys2(2) <> 0 then
              begin
                if ClosArea65 <> 0 then
                begin
                  ClearSave(0);
                end;
                ModemEdUpdateModemEd9(FileArea88Value);
                ColoSeleUpdateColoSele16(23, 8, CostArea22, StriMessClearStriMess(FileArea88, 8));
                PbFiArea2 := FileArea88;
                SetSize;
              end;
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    CostArea := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
  end;

  {$F+}
  procedure PathPrinOpenDial;
  begin
    ColoSeleUpdateColoSele14(23, 3, GetErroStat(PathArea5));
    ColoSeleUpdateColoSele14(23, 4, GetErroStat(PathArea4));
    ColoSeleUpdateColoSele14(23, 5, StriMessGetStriMess2(PathArea6)+'  ');
    ColoSeleUpdateColoSele14(23, 6, StriMessGetStriMess27(PathArea7));
    ColoSeleUpdateColoSele14(23, 7, StriMessClearStriMess(PathArea8, 38));
    ColoSeleUpdateColoSele14(23, 8, StriMessGetStriMess27(Ord(PathArea9 = 49)));
    ColoSeleUpdateColoSele14(23, 14, StriMessClearStriMess(PathArea15, 35));
  end;

begin
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, 23, CostArea20, CostArea21, 3, 0, HostArea15, ' Fax configuration ');
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele11(21, 1, 21, 21, CostArea5);
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 22, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'A', 'Auto config');
  TermKeysUpdateTermKeys16(2, 2, 'V', 'Fax device');
  TermKeysUpdateTermKeys16(2, 3, 'C', 'Class');
  TermKeysUpdateTermKeys16(2, 4, 'R', 'Receive class');
  TermKeysUpdateTermKeys16(2, 5, 'X', 'Fax bps rate');
  TermKeysUpdateTermKeys16(2, 6, 'O', 'Slow init');
  TermKeysUpdateTermKeys16(2, 7, 'I', 'Initstring');
  TermKeysUpdateTermKeys16(2, 8, 'E', 'Error correction');
  TermKeysUpdateTermKeys16(2, 9, 'L', 'Local ID');
  TermKeysUpdateTermKeys16(2, 10, 'N', 'Fine resolution');
  TermKeysUpdateTermKeys16(2, 11, 'W', 'Page width');
  TermKeysUpdateTermKeys16(2, 12, 'H', 'Page header line');
  TermKeysUpdateTermKeys16(2, 13, 'Z', 'Pagesize & margins');
  ColoSeleUpdateColoSele14(23, 13, 'Page:       Top margin:       Left margin:');
  TermKeysUpdateTermKeys16(2, 14, 'D', 'Dial prefix');
  TermKeysUpdateTermKeys16(2, 15, 'U', 'Dial timeout');
  TermKeysUpdateTermKeys16(2, 16, 'T', 'Forced timeout');
  TermKeysUpdateTermKeys16(2, 17, 'S', 'Send retries');
  ColoSeleUpdateColoSele14(28, 17, 'Retry delay:');
  TermKeysUpdateTermKeys16(2, 18, 'G', 'Ring counter');
  TermKeysUpdateTermKeys16(2, 19, 'M', 'Incoming control');
  TermKeysUpdateTermKeys16(2, 20, 'F', 'Filenames & paths');
  TermKeysUpdateTermKeys16(2, 21, 'P', 'Printer setup');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(23, 2, GetError(PathArea3));
  PathPrinOpenDial;
  ColoSeleUpdateColoSele14(23, 9, FileArea79);
  ColoSeleUpdateColoSele14(23, 10, StriMessGetStriMess27(FileArea80));
  ColoSeleUpdateColoSele14(23, 11, StriMessGetStriMess2(PathArea10));
  ColoSeleUpdateColoSele14(23, 12, StriMessGetStriMess22(PathArea11, 53));
  ColoSeleUpdateColoSele14(29, 13, StriMessGetStriMess2(PathArea12));
  ColoSeleUpdateColoSele14(48, 13, StriMessGetStriMess2(PathArea13));
  ColoSeleUpdateColoSele14(68, 13, StriMessGetStriMess2(PathArea14));
  ColoSeleUpdateColoSele14(23, 15, StriMessGetStriMess2(PathArea16));
  ColoSeleUpdateColoSele14(23, 16, StriMessGetStriMess2(PathArea17));
  ColoSeleUpdateColoSele14(23, 17, StriMessGetStriMess2(FileArea81));
  ColoSeleUpdateColoSele14(41, 17, StriMessGetStriMess2(ErroArea10));
  ColoSeleUpdateColoSele14(23, 18, StriMessGetStriMess2(PathArea18));
  ColoSeleUpdateColoSele14(23, 19, StriMessGetStriMess27(PathArea19));
  repeat
    LogCArea2Text := 'AVCRXOIELNWHZDUTSGMFP';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('FAXMANAG.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LineArea := 'Test and reset faxmodem to default values';
    LineArea2 := 'Which device to use for fax operation';
    LineArea3 := 'Which class should be used for sending/receiving';
    LineArea4 := 'Which class to use when carrier allready was established';
    LineArea5 := 'Maximum fax bps rate, 2400-14400, default is 9600';
    LineArea6 := 'Use 2400 baud when initialising modem';
    LineArea7 := ('String to enable features like software'+' flowcontrol, return to select from list');
    LineArea8 := 'Do not enable error correction if you are not sure it works';
    LineArea9 := 'ID-string to present to the other end';
    LineArea10 := 'Use fine resolution. Increases transfer time 100%';
    LineArea11 := 'Normal fax page is 1728 pixels, but you can use 2048 if needed';
    LineArea12 := 'The headerline of each faxed page';
    LineArea13 := 'For converting. Page size: 0 for endless. Top/left-margin in pixels';
    LineArea14 := ('Dial prefix to use from command li'+'ne, multifax, manual quicknote/file');
    LineArea15 := 'How many seconds to wait for fax connection';
    LineArea16 := 'Seconds before forcing a timeout when sending faxes if no activity';
    LineArea17 := ('If busy how many times to retry, and'+' how long to delay between each time');
    LineArea18 := 'Pick up phone after how many rings';
    LineArea19 := 'Use INCOMING.CTL to control incoming faxes';
    LineArea20 := 'Setup filenames';
    LineArea21 := 'Setup printer';
    { Check the keyboard input. }
    LastKey := DosUti26ClearDosUti26(1, 21, PathArea22, CostArea23, 1, 20, 1);
    if LastKey = 13 then
    begin
      case PathArea22 of
        1:
          begin
            if CfgArea2 = 0 then
            begin
              PathPrinWriteError;
              PathPrinOpenDial;
            end;
          end;
        2:
          begin
            ShowDialogsDevice(50, PathArea3);
            ColoSeleUpdateColoSele16(23, 2, CostArea22, GetError(PathArea3));
          end;
        3:
          begin
            Inc(PathArea5);
            if PathArea5 > 4 then
            begin
              PathArea5 := 1;
            end;
            ColoSeleUpdateColoSele14(23, 3, GetErroStat(PathArea5));
          end;
        4:
          begin
            if PathArea4 = 2 then
            begin
              PathArea4 := 3;
            end
            else
            begin
              PathArea4 := 2;
            end;
            ColoSeleUpdateColoSele14(23, 4, GetErroStat(PathArea4));
          end;
        5:
          begin
            UpdatePathPrin;
            ColoSeleUpdateColoSele16(23, 5, CostArea22, StriMessGetStriMess2(PathArea6)+'  ');
            if PathArea6>9600 then
            begin
              TermKeysUpdateTermKeys9('Setting the baud rate higher than 9600, can result in 2400 connects', 40, 1);
            end;
          end;
        6:
          begin
            ColoSeleUpdateColoSele24(23, 6, PathArea7);
          end;
        7:
          begin
            if DialogsGetDialogs11('Select from list', 0, 1) <> 0 then
            begin
              UpdateInitOpen(LogCArea2Text);
              PathArea8 := Copy(LogCArea2Text, 1, 39);                { Extract the required part of the string. }
              PathPrinOpenDial;
            end
            else
            begin
              SetuArea9 := WritReseGetWritRese2(23, 7, 38, PathArea8);
            end;
          end;
        8:
          begin
            if PathArea9 = 48 then
            begin
              PathArea9 := 49;
            end
            else
            begin
              PathArea9 := 48;
            end;
            ColoSeleUpdateColoSele14(23, 8, StriMessGetStriMess27(Ord(PathArea9 = 49)));
          end;
        9:
          begin
            if SetuArea7 = 139 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              SetuArea9 := WritReseGetWritRese2(23, 9, 16, FileArea79);
            end;
          end;
        10:
          begin
            if (SetuArea7 = 139) and (DownArea6Value = 0) then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              ColoSeleUpdateColoSele24(23, 10, FileArea80);
            end;
          end;
        11:
          begin
            if PathArea10 = 1728 then
            begin
              PathArea10 := 2048;
            end
            else
            begin
              PathArea10 := 1728;
            end;
            ColoSeleUpdateColoSele16(23, 11, CostArea22, StriMessGetStriMess2(PathArea10));
          end;
        12:
          begin
            { Check the keyboard input. }
            LastKey := TermKeysGetTermKeys17(PathArea11Value, StriMessClearStriMess(
  'Top line for each faxed page (small font)', 70), 75, AllCharsView);
            ColoSeleUpdateColoSele16(23, 12, CostArea22, StriMessClearStriMess(StriMessGetStriMess22(PathArea11, 53),
  53));
          end;
        13:
          begin
            SetuArea9 := DosUti26GetDosUti2612(29, 13, CostArea22, SetuArea17, 3, 255, PathArea12);
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := DosUti26GetDosUti2612(48, 13, CostArea22, SetuArea17, 3, 255, PathArea13);
            end;
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := DosUti26GetDosUti2614(68, 13, CostArea22, SetuArea17, 4, 2048, PathArea14Value);
            end;
          end;
        14:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 14, 35, PathArea15);
          end;
        15:
          begin
            SetuArea9 := DosUti26GetDosUti2614(23, 15, CostArea22, SetuArea17, 3, 999, PathArea16Value);
          end;
        16:
          begin
            SetuArea9 := DosUti26GetDosUti2612(23, 16, CostArea22, SetuArea17, 3, 255, PathArea17);
          end;
        17:
          begin
            SetuArea9 := DosUti26GetDosUti2612(23, 17, CostArea22, SetuArea17, 2, 100, FileArea81);
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := DosUti26GetDosUti2614(41, 17, CostArea22, SetuArea17, 3, 999, ErroArea10Value);
            end;
          end;
        18:
          begin
            SetuArea9 := DosUti26GetDosUti2612(23, 18, CostArea22, SetuArea17, 2, 8, PathArea18);
          end;
        19:
          begin
            if SetuArea7 = 139 then
            begin
              DialogsUpdateMenu;
            end
            else
            begin
              ColoSeleUpdateColoSele24(23, 19, PathArea19);
            end;
          end;
        20:
          begin
            PathPrinUpdatePath;
          end;
        21:
          begin
            PathPrinUpdatePathPrin;
          end;
      end;
      LastKey := 0;                                                   { Check the keyboard input. }
    end;
  until LastKey = 27;
  ColoSeleUpdateColoSele28;
  TermKeysSetWrite(0);
end;

end.
