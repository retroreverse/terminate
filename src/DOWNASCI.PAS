{ Terminal startup and ASCII transfers. }
{$G+,A+}
unit DownAsci;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, TermScr, SetupGen, DosUti29, PhoneUI, TermKeys,
  InfoText, SendCarr, SeleDire, StarTime, DosUti18, ClosRes3, FileClos, FileSend, SessTime, ClosRes8, EntrUser, TermEmul,
  DownUplo, ClosList, ClosRes9, FileTran, ConnStri, DosUti24, DosUti26, ColoSele, DosUti28, TermMain, WritRese, DosUti27,
  TimeSlic, MousAsse, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TItems2 = array[0..3094] of TStr20;
  TItems3 = array[0..983] of TStr65;
  TItem = record v: Byte; x: array[1..79] of Byte end;
  TItems4 = array[0..811] of TItem;
  TItem2 = record v: Byte; x: array[1..65] of Byte end;
  TItems5 = array[0..983] of TItem2;
  TItems6 = array[0..1584] of TStr40;
  TItem3 = record v: Byte; x: array[1..38] of Byte end;
  TItems7 = array[0..1665] of TItem3;
  TItems8 = array[0..1665] of TStr38;
  TItem4 = record v: Byte; x: array[1..220] of Byte end;
  TItems9 = array[0..293] of TItem4;
  TItems10 = array[0..293] of TStr220;
  TItem5 = record v: Byte; x: array[1..262] of Byte end;
  TItems11 = array[0..246] of TItem5;
  TItem6 = record v: String; x: array[1..7] of Byte end;
  TItems12 = array[0..246] of TItem6;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  DownArea4Value: Byte absolute DownArea4;
  MouseKeysValue: Byte absolute MouseKeys;
  WritArea38Value: Byte absolute WritArea38;
  WritArea39Word: Word absolute WritArea39;
  DownArea21Word: Word absolute DownArea21;
  DownArea21Value: Byte absolute DownArea21;
  SetuArea9Value: Byte absolute SetuArea9;
  ConnArea13Value: Byte absolute ConnArea13;
  LogCArea2Text: String absolute LogCArea2;
  KeyPaletteValue: Byte absolute KeyPalette;
  SessionKeysView: TStr80 absolute SessionKeys;
  SessionKeysText: String absolute SessionKeys;
  SessionRowsValue: Byte absolute SessionRows;
  WritArea38Index: Integer absolute WritArea38;
  DownArea8Value: Byte absolute DownArea8;
  WritArea59Flag: Boolean absolute WritArea59;
  WritArea15Ptr: Pointer absolute WritArea15;
  DownArea52View: TCallBack8 absolute DownArea52;
  WritArea105Flag: Boolean absolute WritArea105;
  DownArea26Flag: Boolean absolute DownArea26;
  WritArea58Flag: Boolean absolute WritArea58;
  DownArea27Flag: Boolean absolute DownArea27;
  DownArea6Value: Byte absolute DownArea6;
  DownArea49Flag: Boolean absolute DownArea49;
  WritArea55Flag: Boolean absolute WritArea55;
  WritArea56Flag: Boolean absolute WritArea56;
  WritArea57Flag: Boolean absolute WritArea57;
  DownArea24Flag: Boolean absolute DownArea24;
  DownArea7Text: String absolute DownArea7;
  DownArea21Index: Integer absolute DownArea21;
  DownArea18Value: Byte absolute DownArea18;
  LogCArea2View: TItems absolute LogCArea2;
  WritArea123View: TItems2 absolute WritArea123;
  DownArea38View: TItems3 absolute DownArea38;
  InfoArea19View: TItems4 absolute InfoArea19;
  DownArea38View2: TItems5 absolute DownArea38;
  WritArea126View: TItems6 absolute WritArea126;
  DownArea48View: TItems7 absolute DownArea48;
  DownArea47View: TItems8 absolute DownArea47;
  DownArea50View: TItems9 absolute DownArea50;
  CostArea46View: TItems10 absolute CostArea46;
  ProtArea11View: TItems11 absolute ProtArea11;
  DownArea41View: TItems11 absolute DownArea41;
  ProtArea15View: TItems11 absolute ProtArea15;
  ProtArea15View2: TItems12 absolute ProtArea15;
  ProtArea8View: TItems12 absolute ProtArea8;
  DosUArea44View: TItems6 absolute DosUArea44;
  CostArea46View2: TItems9 absolute CostArea46;
procedure WriteDownload;
procedure ExitDownAsci;
implementation

{$F+}
procedure WriteDownload;
begin
  WritReseGetWritRese4(ConnArea14, ConnArea15);
  ConnArea19 := DosUti24GetDosUti249(WritArea15);
  if (DownArea16 = 0) and (ConnArea19 <> 0) then
  begin
    ConnStriUpdateConnect;
  end;
  if (DownArea16 <> 0) and (ConnArea19 = 0) then
  begin
    WritReseUpdateWritRese('Offline'#13#10);
    ReportDialogsCarrier(0);
    if LastKey = 65264 then                                           { Check the keyboard input. }
    begin
      EntrUserUpdateEntrUser15(65535);
    end;
  end;
  if (SetuArea71 <> 0) and (GetMousAsse <> 0) and (WritArea25 = 0) then
  begin
    DownArea4Value := 0;
    DownArea9 := MousAsseGetMousAsse;
    if ((DownArea9 = 61184) or (DownArea9 = 60928)) and (MouseKeysValue = ScreenRows) and (DownArea5 = ScreenCols) then
    begin
      DownArea9 := DialogsGetMouse;
    end
    else if (DownArea9 = 61184) or (DownArea9 = 60928) and (MouseKeysValue <> ScreenRows) then
    begin
      if DownArea9 = 61184 then
      begin
        FileArea50 := 13;
      end
      else
      begin
        FileArea50 := 32;
      end;
      WritArea38 := Lo(MousAsseGetMousAsse3);
      ClosArea71 := WritArea38Value;
      WritArea39Word := WritArea38;
      SetuArea9 := Lo(MousAsseGetMousAsse4);
      MousAsseUpdateMousAsse;
      for DownArea21Word := 1 to ScreenCols do                        { Allow for the width of the current screen. }
      begin
        LogCArea2View[DownArea21Word] := ColoSeleGetColoSele2(DownArea21Value, SetuArea9Value);
      end;
      UpdateMousAsse;
      while (MousAsseGetMousAsse5(1, DownArea21Value, DownArea5, MouseKeysValue) = 0) and (MousAsseGetMousAsse5(2,
  DownArea21Value, DownArea5, MouseKeysValue) = 0) do
      begin
        if Lo(MousAsseGetMousAsse3) <> WritArea39Word then
        begin
          MousAsseUpdateMousAsse;
          ClosArea71 := WritArea38Value;
          DownArea22 := MousAsseGetMousAsse3;
          WritArea39Word := DownArea22;
          if DownArea22 < ClosArea71 then
          begin
            ConnArea13 := ClosArea71;
            ClosArea71 := DownArea22;
            DownArea22 := ConnArea13Value;
          end;
          for DownArea21Word := 1 to ScreenCols do                    { Allow for the width of the current screen. }
          begin
            ColoSeleUpdateColoSele9(DownArea21Value, SetuArea9Value, LogCArea2View[DownArea21Word]);
          end;
          ColoSeleUpdateColoSele10(ClosArea71, SetuArea9Value, DownArea22, SetuArea9Value, CostArea23);
        end;
      end;
      MousAsseUpdateMousAsse;
      for DownArea21Word := 1 to ScreenCols do
      begin
        ColoSeleUpdateColoSele9(DownArea21Value, SetuArea9Value, LogCArea2View[DownArea21Word]);
      end;
      UpdateMousAsse;
      if WritArea38 <> WritArea39Word then
      begin
        LogCArea2 := 0;
        for DownArea21Word := ClosArea71 to DownArea22 do
        begin
          LogCArea2Text := LogCArea2Text+Chr(ColoSeleGetColoSele(DownArea21Value, SetuArea9Value));
        end;
        WritReseUpdateDial(LogCArea2Text, 0);
        DosUti26UpdateDosUti265(LogCArea2Text);
      end
      else if (DownArea26 <> 0) and (ScreenRows = SetuArea9) and ((ScreenCols - 80) shr 1 + 4 = WritArea38) and (
  DownArea10 = 1) then
      begin
        if KeyPaletteValue = 65 then
        begin
          SessionKeysView := StriHelpGetStriHelp11(SessionKeysText);
          SessionRowsValue := 24;
        end
        else
        begin
          SessionKeysView := StriHelpGetStriHelp12(SessionKeysText);
          SessionRowsValue := 25;
        end;
        WritReseGetWritRese4(ConnArea14, ConnArea15);
      end
      else if (DownArea26 <> 0) and (ScreenRows = SetuArea9) and (DownArea10 <> 0) then
      begin
        FaxCArea26(WritArea15, ColoSeleGetColoSele(WritArea38Value, SetuArea9Value));
      end
      else
      begin
        FidoArea4 := ColoSeleGetColoSele(WritArea38Value, SetuArea9Value);
        if FidoArea4 <> 32 then
        begin
          FaxCArea26(WritArea15, FidoArea4);
        end
        else
        begin
          ClosArea71 := WritArea38Value;
          DownArea22 := ClosArea71;
          while (ColoSeleGetColoSele(ClosArea71, SetuArea9Value) = 32) and (ClosArea71 < 81) do
          begin
            Inc(ClosArea71);
          end;
          while (ColoSeleGetColoSele(DownArea22, SetuArea9Value) = 32) and (DownArea22 > 0) do
          begin
            Dec(DownArea22);
          end;
          if (DownArea22 = 0) and (ClosArea71 > ScreenCols) then      { Allow for the width of the current screen. }
          begin
            FaxCArea26(WritArea15, FileArea50);
          end
          else if DownArea22 = 0 then
          begin
            FaxCArea26(WritArea15, ColoSeleGetColoSele(ClosArea71, SetuArea9Value));
          end
          else if ClosArea71 > ScreenCols then
          begin
            FaxCArea26(WritArea15, ColoSeleGetColoSele(DownArea22, SetuArea9Value));
          end
          else if ClosArea71 - WritArea38 < WritArea38 - DownArea22 then
          begin
            FaxCArea26(WritArea15, ColoSeleGetColoSele(ClosArea71, SetuArea9Value));
          end
          else
          begin
            FaxCArea26(WritArea15, ColoSeleGetColoSele(DownArea22, SetuArea9Value));
          end;
        end;
      end;
    end
    else if (DownArea9 = 60928) and (DownArea26 <> 0) and (MouseKeysValue = ScreenRows) then
    begin
      Inc(DownArea10);
      if DownArea10 > 3 then
      begin
        DownArea10 := 0;
      end;
      WritReseGetWritRese4(ConnArea14, ConnArea15);
      while MousAsseGetMousAsse5(2, DownArea21Value, DownArea5, MouseKeysValue) = 0 do
      begin
        TimeSlicUpdateTimeSlic;
      end;
    end;
    DownArea4Value := 1;
  end;
  if (KeyReady <> 0) or (DownArea9 <> 0) then
  begin
    DosUti26UpdateDosUti2611('TERMINAT.HLP', '');
    MousAsseUpdateMousAsse;
    DosUti28ReadTimeDosUti28(6);
    while (KeyReady <> 0) or (DownArea9 <> 0) do
    begin
      if KeyReady <> 0 then
      begin
        ClosArea62 := 0;
        DownArea2 := 0;
        LastKey := GetDosUti27;                                       { Check the keyboard input. }
        DownArea2 := 1;
        ClosArea62 := 1;
      end;
      if WritArea25 = 0 then
      begin
        if WritArea27 <> 0 then
        begin
          if LastKey = 27 then
          begin
            Close(LogCArea20);                                        { Release the file handle. }
            KeysArea22 := IOResult;
            UpdateTransfer(2);
            TermKeysUpdateTermKeys8('ASCII download complete', 1);
            WritArea27 := 0;
          end
          else if LastKey >= 256 then
          begin
            TermKeysUpdateTermKeys8('Press ESC to stop ASCII download first', 1);
          end;
        end;
        ClosArea72 := 0;
        if (LastKey = 328) and (DosUti26GetDosUti266 <> 0) then       { Check the keyboard input. }
        begin
          UpdateTermScr;
          ClosArea72 := 1;
        end
        else if DownArea9 <> 0 then
        begin
          LastKey := DownArea9;
          DownArea9 := 0;
        end
        else
        begin
          ClosArea72 := WritReseGetDownload;
        end;
        if ClosArea72 = 0 then
        begin
          case LastKey of                                             { Check the keyboard input. }
            0..255:
              begin
                if (WritArea26 <> 0) and (SetuArea61 <> 0) and (LastKey < 256) then
                begin
                  if SetuArea62 <> 0 then
                  begin
                    Write(KeysArea39, '['+Chr(DosUArea15)+','+DosUti29GetDosUti293(DosUArea15)+']');
                    KeysArea22 := IOResult;
                  end
                  else
                  begin
                    Write(KeysArea39, Chr(DosUArea15));               { Send the next part of the output. }
                    KeysArea22 := IOResult;
                  end;
                end;
                if DownArea11 = 0 then
                begin
                  WritArea67 := 1;
                  WritReseUpdateWritRese16(LastKey, 1);
                  if WritArea59 <> 0 then
                  begin
                    WritArea79(DosUArea15);
                  end;
                end
                else
                begin
                  WritReseWriteWrite(DosUArea15);
                end;
              end;
            315..324, 389, 390:
              begin
                if LastKey >= 389 then                                { Check the keyboard input. }
                begin
                  Dec(LastKey, 64);
                end;
                DownArea13 := 1;
                WritReseUpdateDial(WritArea123View[LastKey - 298], 0);
                DownArea13 := 0;
              end;
            340..349, 391, 392:
              begin
                if LastKey >= 391 then                                { Check the keyboard input. }
                begin
                  Dec(LastKey, 41);
                end;
                DownArea13 := 1;
                WritReseUpdateDial(WritArea123View[LastKey - 301], 0);
                DownArea13 := 0;
              end;
            350..359, 393, 394:
              begin
                if LastKey >= 393 then                                { Check the keyboard input. }
                begin
                  Dec(LastKey, 33);
                end;
                if (DosUti26GetDosUti266 <> 0) or (DownArea3 <> 0) then
                begin
                  DownArea3 := 0;
                  if StriHelpGetStriHelp12(DownArea38View[LastKey - 349])='@HELP' then
                  begin
                    SetupIntlUpdateSetupIntl9;
                  end
                  else
                  begin
                    for WritArea38Index := 1 to 10 do
                    begin
                      InfoArea19View[WritArea38].v := 0;
                    end;
                    DownArea8Value := 0;
                    if DownArea38View2[LastKey - 349].v <> 0 then     { Check the keyboard input. }
                    begin
                      RunExternalProgram('', DownArea38View[LastKey - 349], 0, 0, 1);
                    end;
                  end;
                end
                else
                begin
                  WritReseUpdateDial(WritArea126View[LastKey - 349], 0);
                end;
              end;
            272:
              begin
                DialogsUpdateDialogs16;
              end;
            273:
              begin
                InfoTextUpdateInfoText10;
              end;
            274:
              begin
                WritArea59Flag := WritArea59 = 0;
                TermKeysUpdateTermKeys8('Local echo '+StriMessGetStriMess27(WritArea59), 1);
              end;
            275:
              begin
                ModemEdUpdateDownload(FileArea51);
              end;
            276:
              begin
                ModemEdUpdateTerminal(DownArea29);
                if LastKey <> 65535 then                              { Check the keyboard input. }
                begin
                  TermKeysUpdateTermKeys15(DownArea29);
                  TermKeysUpdateTermKeys12;
                  DownArea26 := DownArea48View[DownArea29].v;
                  ClearLoad(DownArea47View[DownArea29]);
                end;
                LastKey := 0;
              end;
            277:
              begin
                if DownArea11 <> 0 then
                begin
                  if DownArea50View[DosUArea45].v <> 0 then
                  begin
                    DosUti24UpdateDosUti249(WritArea15Ptr, '**EMSI_TCH3C60'#13);
                  end;
                  TermScrUpdateAbort(0);
                end
                else
                begin
                  TermScrUpdateAbort(1);
                end;
              end;
            278:
              begin
                TermScrUpdateTermScr4;
              end;
            279:
              begin
                TermScrUpdateTermScr(EmulArea21, EmulArea22);
              end;
            280:
              begin
                SetupGenUpdateSetupGen19;
              end;
            281:
              begin
                ModemEdUpdateBaud;
              end;
            286:
              begin
                ClosRes8UpdateClosRes810;
              end;
            287:
              begin
                SendCarrUpdateSend;
              end;
            288:
              begin
                EntrUserUpdateEntrUser15(65535);
              end;
            289:
              begin
                ChangeClosRes9(1);
              end;
            290:
              begin
                if DosUti26GetDosUti266 <> 0 then
                begin
                  DialogsUpdateDialogs15;
                end
                else
                begin
                  SeleDireUpdateSelect;
                end;
              end;
            291:
              begin
                ClosArea72 := 1;
                if SetuArea66 <> 0 then
                begin
                  ClosArea72 := DialogsGetDialogs11('Are you sure you want to hang-up', 0, 1);
                end;
                if ClosArea72 <> 0 then
                begin
                  TermKeysUpdateTermKeys7('Terminating call');
                  DialogsUpdateCarrier2(0);
                  ColoSeleUpdateColoSele28;
                  WritReseUpdateWritRese('Manual hangup');
                  DosUti26UpdateDosUti2610;
                end;
              end;
            292:
              begin
                TermKeysUpdateDirectory(SetuArea85, SwapMode);
              end;
            293:
              begin
                DialogsUpdateString;
              end;
            294:
              begin
                SetCapture(1);
              end;
            300:
              begin
                InfoTextReadMenu;
              end;
            302:
              begin
                if DownArea11 = 0 then
                begin
                  TermKeysUpdateTermKeys12;
                end;
              end;
            303:
              begin
                DownArea9 := DialogsGetMouse;
              end;
            304:
              begin
                UpdateTermScr;
              end;
            305:
              begin
                WritReseUpdateDial(CostArea46View[DosUArea45]+#13, 0);
                TermKeysUpdateTermKeys9('Active username send ('+CostArea46View[DosUArea45]+')', 7, 1);
              end;
            306:
              begin
                TermScrUpdateTermScr6;
              end;
            360:
              begin
                Inc(DownArea30);
                if DownArea30 > 4 then
                begin
                  DownArea30 := 1;
                end;
              end;
            361:
              begin
                Inc(DownArea31);
                if DownArea31 > 6 then
                begin
                  DownArea31 := 1;
                end;
              end;
            362:
              begin
                DownArea12 := 1;
              end;
            363:
              begin
                SessTimeUpdateSession(0);
              end;
            364:
              begin
                ClearSize;
                WritReseGetWritRese4(ConnArea14, ConnArea15);
              end;
            365:
              begin
                ClosListUpdateClosList9(0);
              end;
            366:
              begin
                if DownArea11 <> 0 then
                begin
                  TermScrUpdateAbort(0);
                end;
                ClosRes3UpdateClosRes37(0, '', 0);
              end;
            367:
              begin
                if DownArea11 <> 0 then
                begin
                  TermScrUpdateAbort(0);
                end;
                FileClosUpdateFileClos11;
              end;
            368:
              begin
                SetHistory;
              end;
            369:
              begin
                StarTimeCloseStart;
              end;
            395:
              begin
                UpdateClosRes3;
              end;
            396:
              begin
                FileSendWriteFile;
              end;
            373:
              begin
                if DownArea19 <> 0 then
                begin
                  OpenTime;
                end
                else
                begin
                  TermKeysUpdateTermKeys7('Sending Break');
                  DownArea52View(WritArea15);
                  UpdateDosUti28(10);
                  ColoSeleUpdateColoSele28;
                end;
              end;
            376:
              begin
                WritArea105Flag := WritArea105 = 0;
                if WritArea105 <> 0 then
                begin
                  PhonArea5 := PhonArea5 or 1;
                end
                else
                begin
                  PhonArea5 := PhonArea5 and 254;
                end;
                TermKeysUpdateTermKeys8('Sound '+StriHelpGetStriHelp12(StriMessGetStriMess27(WritArea105)), 1);
              end;
            377:
              begin
                UpdateBuffer;
              end;
            378:
              begin
                DownArea26Flag := DownArea26 = 0;
                ClosArea72 := DownArea26;
                DialogsUpdateDialogs13;
                DownArea26 := ClosArea72;
              end;
            379:
              begin
                WritArea58Flag := WritArea58 = 0;
                TermKeysUpdateTermKeys8('Logfile '+StriHelpGetStriHelp12(StriMessGetStriMess27(WritArea58)), 1);
              end;
            380:
              begin
                DownArea27Flag := DownArea27 = 0;
                TermKeysUpdateTermKeys8('Add linefeeds '+StriHelpGetStriHelp12(StriMessGetStriMess27(DownArea27)), 1);
              end;
            381:
              begin
                if DownArea6Value <> 0 then
                begin
                  DialogsUpdateMenu;
                end
                else
                begin
                  DownArea49Flag := DownArea49 = 0;
                  DownArea25 := DownArea49;
                  TermKeysUpdateTermKeys8('IEMSI '+StriHelpGetStriHelp12(StriMessGetStriMess27(DownArea49)), 1);
                end;
              end;
            382:
              begin
                WritArea55Flag := WritArea55 = 0;
                SetuArea67 := WritArea55;
                TermKeysUpdateTermKeys8('Change statusline (Ctrl) '+StriHelpGetStriHelp12(StriMessGetStriMess27(
  SetuArea67)), 1);
              end;
            383:
              begin
                WritArea56Flag := WritArea56 = 0;
                SetuArea68 := WritArea56;
                TermKeysUpdateTermKeys8('Change statusline (Alt) '+StriHelpGetStriHelp12(StriMessGetStriMess27(
  SetuArea68)), 1);
              end;
            384:
              begin
                WritArea57Flag := WritArea57 = 0;
                SetuArea69 := WritArea57;
                TermKeysUpdateTermKeys8('Change statusline (Ctrl+Shift) '+StriHelpGetStriHelp12(StriMessGetStriMess27(
  SetuArea69)), 1);
              end;
            385:
              begin
                DownArea24Flag := DownArea24 = 0;
                TermKeysUpdateTermKeys8('Auto open capture  '+StriHelpGetStriHelp12(StriMessGetStriMess27(DownArea24)),
  1);
              end;
            387:
              begin
                UpdateKeyboard;
              end;
          end;
        end;
      end
      else
      begin
        WritReseUpdateWritRese16(LastKey, 0);
      end;
    end;
    DosUti28ReadTimeDosUti28(6);
    if SetuArea71 <> 0 then
    begin
      UpdateMousAsse;
    end;
  end;
  if (DownArea11 = 0) and (KeysArea24 in [1..9, 12]) then
  begin
    RunTermEmul11(0, 0);
  end;
  if ClosArea157(WritArea15) <> 0 then
  begin
    WritArea68 := 1;
    MousAsseUpdateMousAsse;
    DosUti28ReadTimeDosUti28(6);
    if DownArea39 <> 0 then
    begin
      DownArea20 := DosUti26GetDosUti268;
      if DownArea20 <> 0 then
      begin
        DosUti26UpdateDosUti263(0);
      end
      else
      begin
        DosUti26UpdateDosUti263(1);
      end;
    end;
    while (ClosArea157(WritArea15) <> 0) and (DosUti28GetDosUti28(6)<1) do
    begin
      if KeyReady = 0 then
      begin
        DosUti28ReadTimeDosUti28(6);
      end;
      if GetWritRese(FileArea50) <> 0 then
      begin
        WritArea79(FileArea50);
      end;
    end;
    if DownArea39 <> 0 then
    begin
      DosUti26UpdateDosUti263(DownArea20);
    end;
    if SetuArea71 <> 0 then
    begin
      UpdateMousAsse;
    end;
  end
  else
  begin
    TimeSlicUpdateTimeSlic;
  end;
  WritReseUpdateScroll;
  if ProtArea37 <> 0 then
  begin
    { Locate the text in the string. }
    if (DownArea46 <> 0) and (ProtArea32 <> 0) and (Pos('**'#24'B01', DownArea7Text) <> 0) then
    begin
      if DownArea14 <> 0 then
      begin
        DownArea28 := 2;
      end
      else
      begin
        DownArea28 := 1;
      end;
      WritReseClearWritRese;
      UpdateDownUplo;
    end
    else if (DownArea46 <> 0) and (Pos('ZAP', Copy(DownArea7Text, 200, 55)) <> 0) and (Pos(DownArea44, DownArea7Text) <>
  0) or (DownArea14 <> 0)
and (Pos('**'#24'B0', DownArea7Text) <> 0) then
    begin
      FileArea12 := ProtArea35;
      FileTranUpdateFileTran8(WritArea15, 1, 10, 0, '');
    end
    else if (DownArea45 <> 0) and (Pos(DownArea44, DownArea7Text) <> 0) then
    begin
      FileArea12 := ProtArea35;
      FileTranUpdateFileTran8(WritArea15, 1, 6, 0, '');
    end
    else
    begin
      for DownArea21Index := 11 to 22 do
      begin
        if (ProtArea11View[DownArea21Word].v <> 0) and (DownArea41View[DownArea21Word].v <> 0) and (
ProtArea15View[DownArea21Word].v <> 0) and (Pos(ProtArea15View2[DownArea21Word].v, DownArea7Text) <> 0) then
        begin
          TermKeysUpdateTermKeys9('Auto-download: '+ProtArea8View[DownArea21Word].v, 4, 1);
          FindDownload(DownArea21Value);
          FillChar(DownArea7, 256, 0);                                { Initialise the work area. }
          DownArea7 := 255;
          DosUti28ReadTimeDosUti28(6);
        end;
      end;
    end;
  end;
  if DosUti28GetDosUti28(7) mod 60=4 then
  begin
    WritReseUpdateWritRese14;
  end;
  if (DosUti24GetDosUti249(WritArea15) = 0) and (WritReseGetRing <> 0) then
  begin
    DrawDialogsCall(LogCArea2Text);
  end;
  if Pos('**E', DownArea7Text) <> 0 then                              { Locate the text in the string. }
  begin
    if (ConnArea19 <> 0) and (DownArea25 <> 0) and (SessArea = 0) then
    begin
      if (DownArea18Value <> 0) and (Pos('!I', StriHelpGetStriHelp12(DosUArea44View[DownArea18Value])) <> 0) then
      begin
        DownArea25 := 0;
      end
      else
      begin
        { Locate the text in the string. }
        if Pos('**EMSI_IRQ8E08'#13, StriHelpGetStriHelp12(DownArea7Text)) <> 0 then
        begin
          DosUti26UpdateDosUti2610;
          if CostArea46View2[DosUArea45].v <> 0 then
          begin
            SessTimeWriteError;
          end
          else
          begin
            TermKeysUpdateTermKeys8('No username defined, IEMSI aborted', 1);
            DownArea25 := 0;
          end;
        end;
        if SessArea <> 0 then
        begin
          DownArea18Value := 0;
        end;
      end;
    end;
    if DownArea50View[DosUArea45].v <> 0 then
    begin
      { Locate the text in the string. }
      if Pos('**EMSI_CHTF5D4'#13, StriHelpGetStriHelp12(DownArea7Text)) <> 0 then
      begin
        WritReseClearWritRese;
        UpdateDosUti28(20);
        WritReseUpdateDial('**EMSI_ACKA490'#13, 0);
        if DownArea11 = 0 then
        begin
          TermScrUpdateAbort(0);
          TermKeysUpdateTermKeys9('(Alt-Y) Chat requested', 10, 0);
        end;
      end;
      { Locate the text in the string. }
      if Pos('**EMSI_TCH3C60'#13, StriHelpGetStriHelp12(DownArea7Text)) <> 0 then
      begin
        WritReseClearWritRese;
        UpdateDosUti28(20);
        WritReseUpdateDial('**EMSI_ACKA490'#13, 0);
        if DownArea11 <> 0 then
        begin
          TermKeysUpdateTermKeys8('(Alt-Y) Chat terminate requested', 0);
          TermScrUpdateAbort(0);
        end;
      end;
    end;
  end;
  if (DownArea18Value <> 0) and (ConnArea19 <> 0) then
  begin
    UpdateDosUti18;
  end;
  if DownArea17 <> 0 then
  begin
    SendCarrUpdateCountry;
  end;
  if Pos(#13#13#13'TQ'#8#8, DownArea7Text) <> 0 then                  { Locate the text in the string. }
  begin
    TermKeysUpdateTermKeys17;
  end;
  if DownArea12 <> 0 then
  begin
    TermKeysUpdateKey;
  end;
  if DownArea15 <> 0 then
  begin
    ReadTimeTermKeys;
  end;
  if DosUti28GetDosUti28(7) mod 5=4 then
  begin
    WritReseOpenReset;
  end;
  if LastKey = 301 then                                               { Check the keyboard input. }
  begin
    SendCarrUpdateCarrier;
  end;
end;

{$F+}
procedure ExitDownAsci;
var
  Temp: TByteArray1;
begin
  TermKeysUpdateConvert(PhonArea39);
  if LastKey <> 65535 then                                            { Check the keyboard input. }
  begin
    repeat
      WriteDownload;
    until (LastKey >= 65534) or (FileArea47 <> 0);
  end;
  if (FileArea47 = 250) and (DosUti24GetDosUti249(WritArea15) <> 0) then
  begin
    TermKeysUpdateTermKeys7('Inactivity, hanging up');
    DialogsUpdateCarrier2(0);
    ColoSeleUpdateColoSele28;
  end;
  PhoneUIUpdatePhoneUI4;
  Halt(FileArea47);
end;

end.
