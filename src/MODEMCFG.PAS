{ Modem command strings. }
{$G+,A+}
unit ModemCfg;
interface
uses TTypes, TermVars, Dos, TermCnst, SetupIntl, Dialogs, TermKeys, DosUti26, ColoSele, DosUti28, WritRese, DosUti27,
  StriMess, OpCrt;
type
  TItem = record v: Byte; x: array[1..80] of Byte end;
  TItems = array[1..802] of TItem;
  PFields = ^TItems;
  TItems2 = array[1..802] of TStr80;
  PFields2 = ^TItems2;
  PByte = ^Byte;
  PFields3 = ^TStr80;
  TItem2 = record v: TStr20; x: array[1..35] of Byte end;
  TItems3 = array[0..1159] of TItem2;
  TItem3 = record v: Longint; x: array[1..52] of Byte end;
  TItems4 = array[0..1159] of TItem3;
  TFields = record x: array[1..81] of Byte; v: String end;
  PFields4 = ^TFields;
  TItems5 = array[0..16249] of Longint;
  TFields2 = record x: array[1..162] of Byte; v: String end;
  PFields5 = ^TFields2;
  TFields3 = record x: array[1..243] of Byte; v: String end;
  PFields6 = ^TFields3;
  TFields4 = record x: array[1..324] of Byte; v: String end;
  PFields7 = ^TFields4;
  TFields5 = record x: array[1..405] of Byte; v: String end;
  PFields8 = ^TFields5;
  TItems6 = array[0..3094] of TStr20;
  TFields6 = record x: array[1..810] of Byte; v: String end;
  PFields9 = ^TFields6;
  TFields7 = record x: array[1..891] of Byte; v: String end;
  PFields10 = ^TFields7;
  TFields8 = record x: array[1..972] of Byte; v: String end;
  PFields11 = ^TFields8;
  TFields9 = record x: array[1..1053] of Byte; v: String end;
  PFields12 = ^TFields9;
  TFields10 = record x: array[1..1134] of Byte; v: String end;
  PFields13 = ^TFields10;
  TFields11 = record x: array[1..1215] of Byte; v: String end;
  PFields14 = ^TFields11;
  TItem4 = record v: Byte; x: array[1..55] of Byte end;
  TItems7 = array[0..1159] of TItem4;
  TFields12 = record x: array[1..1296] of Byte; v: String end;
  PFields15 = ^TFields12;
  TFields13 = record x: array[1..1] of Byte; v: TItems end;
  PFields16 = ^TFields13;
  PString = ^String;
  TItems8 = array[0..1014] of TStr63;
  TItems9 = array[0..801] of TStr80;
  TItem5 = record v: TStr12; x: array[1..51] of Byte end;
  TItems10 = array[0..1014] of TItem5;
  TItem6 = record v: TStr50; x: array[1..13] of Byte end;
  TItems11 = array[0..1014] of TItem6;
  TItems12 = array[0..1249] of TStr51;
  TItem7 = record v: TStr15; x: array[1..36] of Byte end;
  TItems13 = array[0..1249] of TItem7;
  TItem8 = record v: TStr35; x: array[1..16] of Byte end;
  TItems14 = array[0..1249] of TItem8;
var
  LogCArea2Text: String absolute LogCArea2;
  SetuArea9Index: Integer absolute SetuArea9;
  SetuArea9Value: Byte absolute SetuArea9;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  PbSeArea21Value: Byte absolute PbSeArea21;
  ImpoArea7View: TStr50 absolute ImpoArea7;
  ImpoArea9View: TStr35 absolute ImpoArea9;
  ConnArea25View: TStr30 absolute ConnArea25;
  ModeArea59View: TStr30 absolute ModeArea59;
  ModeArea63View: TStr20 absolute ModeArea63;
  DownArea21Word: Word absolute DownArea21;
  WritArea38Index: Integer absolute WritArea38;
  WritArea38Value: Byte absolute WritArea38;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  ModeArea57View: TStr30 absolute ModeArea57;
  ConnArea26Value: Byte absolute ConnArea26;
  ClosArea102Value: Byte absolute ClosArea102;
  ConnArea27Value: Byte absolute ConnArea27;
  ModeArea64View: TStr15 absolute ModeArea64;
  ModeArea46View3: TItems3 absolute ModeArea46;
  PbSeArea21View: TItems4 absolute PbSeArea21;
  BaudRatesView: TItems5 absolute BaudRates;
  FidoArea5View: TItems6 absolute FidoArea5;
  PbSeArea25View: TItems7 absolute PbSeArea25;
  PbSeArea24View: TItems7 absolute PbSeArea24;
  ModeArea50View: TItems8 absolute ModeArea50;
  PhonArea36View: TItems8 absolute PhonArea36;
  ModeArea15View: TItems9 absolute ModeArea15;
  ModeArea50View2: TItems10 absolute ModeArea50;
  PhonArea36View2: TItems11 absolute PhonArea36;
  ModeArea51View: TItems12 absolute ModeArea51;
  ModeArea52View: TItems12 absolute ModeArea52;
  ModeArea54View: TItems12 absolute ModeArea54;
  ModeArea55View: TItems12 absolute ModeArea55;
  ModeArea51View2: TItems13 absolute ModeArea51;
  ModeArea52View2: TItems14 absolute ModeArea52;
  ModeArea54View2: TItems13 absolute ModeArea54;
  ModeArea55View2: TItems14 absolute ModeArea55;
procedure ModemCfgAllocBufferKey;
procedure ModemCfgUpdateModemCfg;
implementation

{$F+}
procedure ModemCfgAllocBufferKey;
var
  Addr: Pointer;
  Addr2: Pointer;
  Value: Byte;
  Temp: TByteArray3;
  Num: Word;
  Value2: Byte;
  vCw: Word absolute Temp;
  vCi: Integer absolute Temp;
  vEi: Integer absolute Num;
  vEb: Byte absolute Num;
begin
  if MemAvail<30000 then                                              { Check available heap space. }
  begin
    Exit;
  end;
  if TermKeysSetReset3('TERMINAT.MOD') <> 0 then
  begin
    RandSeed := 1517;
    GetMem(Addr, 20250);
    GetMem(Addr2, 4050);
    for Value2 := 1 to 250 do
    begin
      PFields(Addr)^[Value2].v := 0;
    end;
    Value := 0;
    ReadLn(LogCArea20, LogCArea2Text);                                { Read through the end of the line. }
    TermKeysUpdateTermKeys7('Reading modem configurations');
    while (Byte(Eof(LogCArea20)) = 0) and (Value < 250) do
    begin
      ReadLn(LogCArea20, LogCArea2Text);
      if CostArea8 = 64 then
      begin
        Inc(Value);
        PFields2(Addr)^[Value] := Copy(LogCArea2Text, 2, 80);
      end;
    end;
    Close(LogCArea20);                                                { Release the file handle. }
    ColoSeleUpdateColoSele28;
    WriteMemory(ScreenCols - 54, 2, ScreenCols - 2, 23, CostArea20, CostArea21, 3, 0, HostArea15,
  ' Modem Quick install ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(1, 0, Chr(ModeArea6)+' Total modems : '+StriMessGetStriMess(Value, 3)+' '+Chr(ModeArea5));
    CostArea99 := CostArea21;
    vCw := 1;
    Num := 1;
    repeat
      DosUti26UpdateDosUti2611('MODEMDIA.HLP', '^hInstall modem^n');
      for SetuArea9Index := 1 to 20 do
      begin
        ColoSeleUpdateColoSele14(1, SetuArea9Value, StriMessClearStriMess(' '+PFields2(Addr)^[Word(Longint(vCi - vEi) +
  SetuArea9)], 51));
      end;
      ColoSeleUpdateColoSele10(1, vEb, 51, vEb, CostArea23);
      MoveCursor(2, vEb);                                             { Position the cursor in the window. }
      LastKey := GetDosUti27;
      if LastKey <> 27 then
      begin
        case LastKey of
          315:
            begin
              SetupIntlUpdateSetupIntl9;
            end;
          328:
            begin
              if vCi > 1 then
              begin
                Dec(vCw);
              end;
              if vEi > 1 then
              begin
                Dec(Num);
              end;
            end;
          336:
            begin
              if Value > vCi then
              begin
                Inc(vCw);
                if vEi < 20 then
                begin
                  Inc(Num);
                end;
              end;
            end;
          327:
            begin
              vCw := 1;
              Num := 1;
            end;
          335:
            begin
              vCw := Value;
              if Value < 20 then
              begin
                Num := Value;
              end
              else
              begin
                Num := 20;
              end;
            end;
          329:
            begin
              Dec(vCw, 10);
              Dec(Num, 10);
              if vCi < 1 then
              begin
                vCw := 1;
              end;
              if vEi < 1 then
              begin
                Num := 1;
              end;
            end;
          337:
            begin
              Inc(vCw, 20);
              if Value < vCi then
              begin
                vCw := Value;
              end;
              if Value < 20 then
              begin
                Num := Value;
              end
              else
              begin
                Num := 20;
              end;
            end;
          13, 32:
            begin
              if DialogsGetDialogs11('Are you sure', 0, 0) <> 0 then
              begin
                FillChar(PByte(Addr2)^, 4050, 0);                     { Initialise the work area. }
                Reset(LogCArea20);
                LogCArea2 := 0;
                while (Pos(PFields2(Addr)^[vCw], LogCArea2Text) = 0) or (Byte(Eof(LogCArea20)) <> 0) do
                begin
                  ReadLn(LogCArea20, LogCArea2Text);
                end;
                if Byte(Eof(LogCArea20)) <> 0 then
                begin
                  TermKeysUpdateTermKeys8('Error in TERMINAT.MOD', 1);
                end
                else
                begin
                  PFields3(Addr2)^ := Copy(LogCArea2Text, 2, 80);     { Extract the required part of the string. }
                  ModeArea46View3[PbSeArea21Value].v := Copy(LogCArea2Text, 2, 20);
                  Value2 := 1;
                  LogCArea2Text := ' ';
                  while (Byte(Eof(LogCArea20)) = 0) and (Value2 < 50) and (CostArea8 <> 64) do
                  begin
                    Inc(Value2);
                    ReadLn(LogCArea20, LogCArea2Text);
                    if LogCArea2 = 0 then
                    begin
                      LogCArea2Text := ' ';
                    end
                    else if CostArea8 <> 64 then
                    begin
                      { Extract the required part of the string. }
                      PFields2(Addr2)^[Value2] := Copy(LogCArea2Text, 1, 80);
                    end;
                  end;
                  PbSeArea21View[PbSeArea21Value].v := StriMessGetStriMess5(PFields4(Addr2)^.v);
                  ClosArea72 := 0;
                  for SetuArea9Index := 1 to 18 do
                  begin
                    if PbSeArea21View[PbSeArea21Value].v=BaudRatesView[SetuArea9] then
                    begin
                      ClosArea72 := 1;
                    end;
                  end;
                  if ClosArea72 = 0 then
                  begin
                    PbSeArea21View[PbSeArea21Value].v := ModeArea8;
                  end;
                  { Extract the required part of the string. }
                  ImpoArea7View := Copy(PFields5(Addr2)^.v, 1, 51);
                  ImpoArea9View := Copy(PFields6(Addr2)^.v, 1, 36);
                  ModeArea56 := Copy(PFields7(Addr2)^.v, 1, 36);
                  ConnArea24 := Copy(PFields8(Addr2)^.v, 1, 31);
                  for SetuArea9Index := 1 to 4 do
                  begin
                    FidoArea5View[SetuArea9] := Copy(PFields2(Addr2)^[SetuArea9 + 6], 1, 21);
                  end;
                  ConnArea25View := Copy(PFields9(Addr2)^.v, 1, 31);
                  if PFields10(Addr2)^.v='DTR' then
                  begin
                    ModeArea58 := 100;
                  end
                  else
                  begin
                    ModeArea58 := 0;
                    { Extract the required part of the string. }
                    ModeArea59View := Copy(PFields10(Addr2)^.v, 1, 31);
                  end;
                  ModeArea61 := Copy(PFields11(Addr2)^.v, 1, 21);
                  ModeArea63View := Copy(PFields12(Addr2)^.v, 1, 21);
                  ModeArea62 := Copy(PFields13(Addr2)^.v, 1, 21);
                  if PFields14(Addr2)^.v='0' then
                  begin
                    PbSeArea25View[PbSeArea21Value].v := 0;
                  end
                  else
                  begin
                    PbSeArea25View[PbSeArea21Value].v := 1;
                  end;
                  if PFields15(Addr2)^.v='1' then
                  begin
                    PbSeArea24View[PbSeArea21Value].v := 1;
                  end
                  else
                  begin
                    PbSeArea24View[PbSeArea21Value].v := 0;
                  end;
                end;
                Value2 := 18;
                SetuArea9 := 17;
                while (PFields16(Addr2)^.v[SetuArea9 + 1].v = 36) and (SetuArea9 < 30) do
                begin
                  Inc(SetuArea9);
                end;
                if Value2 <= SetuArea9 then
                begin
                  WriteMemory(2, 2, 78, SetuArea9 - Value2 + 6, CostArea20, CostArea21, 3, 1, HostArea15, ' '+Copy(
  PString(Addr2)^, 1, 50)+' ');
                  CostArea99 := CostArea22;
                  for DownArea21Word := Value2 to SetuArea9 do
                  begin
                    ColoSeleUpdateColoSele14(2, DownArea21Word - Value2 + 2, Copy(PFields2(Addr2)^[DownArea21Word], 2,
  70));
                  end;
                  ColoSeleUpdateColoSele16(30, SetuArea9 - Value2 + 4, ModeArea44, ' Press any key ');
                  LastKey := GetDosUti27;                             { Check the keyboard input. }
                  ColoSeleUpdateColoSele28;
                end;
                Value2 := SetuArea9 + 1;
                while (PFields16(Addr2)^.v[SetuArea9 + 1].v = 94) and (SetuArea9 < 40) do
                begin
                  Inc(SetuArea9);
                end;
                if Value2 <= SetuArea9 then
                begin
                  WriteMemory(2, 2, 78, SetuArea9 - Value2 + 6, CostArea20, CostArea21, 3, 1, HostArea15,
  ' Save configuration in modem ');
                  CostArea99 := CostArea22;
                  for DownArea21Word := Value2 to SetuArea9 do
                  begin
                    ColoSeleUpdateColoSele14(2, DownArea21Word - Value2 + 2, Copy(PFields2(Addr2)^[DownArea21Word], 2,
  70));
                  end;
                  if DialogsGetDialogs11('Send these commands to modem ?', 0, 1) <> 0 then
                  begin
                    ClosArea71 := ModeArea66;
                    ImpoArea := WritArea59;
                    WritArea59 := 0;
                    ModeArea66 := 10;
                    for DownArea21Word := Value2 to SetuArea9 do
                    begin
                      WritReseUpdateDial(Copy(PFields2(Addr2)^[DownArea21Word], 2, PFields(Addr2)^[DownArea21Word].v), 0);
                      UpdateDosUti28(100);
                    end;
                    ModeArea66 := ClosArea71;
                    WritArea59 := ImpoArea;
                  end;
                  ColoSeleUpdateColoSele28;
                end;
                Value2 := SetuArea9 + 1;
                while (PFields16(Addr2)^.v[SetuArea9 + 1].v = 42) and (SetuArea9 < 50) do
                begin
                  Inc(SetuArea9);
                end;
                if Value2 <= SetuArea9 then
                begin
                  WriteMemory(2, 2, 78, SetuArea9 - Value2 + 6, CostArea20, CostArea21, 3, 1, HostArea15, ' '+Copy(
  PString(Addr2)^, 1, 50)+' ');
                  CostArea99 := CostArea22;
                  for DownArea21Word := Value2 to SetuArea9 do
                  begin
                    ColoSeleUpdateColoSele14(2, DownArea21Word - Value2 + 2, Copy(PFields2(Addr2)^[DownArea21Word], 2,
  70));
                  end;
                  ColoSeleUpdateColoSele16(30, SetuArea9 - Value2 + 4, ModeArea44, ' Press any key ');
                  LastKey := GetDosUti27;                             { Check the keyboard input. }
                  ColoSeleUpdateColoSele28;
                end;
                Close(LogCArea20);
                LastKey := 255;
              end;
            end;
        end;
      end;
    until (LastKey = 27) or (LastKey = 255);
    if LastKey = 27 then                                              { Check the keyboard input. }
    begin
      TermKeysUpdateTermKeys9('If your modem is not in the list, consult your modem/hardware manual', 50, 1);
      LastKey := 0;
    end;
    ColoSeleUpdateColoSele28;
    FreeMem(Addr2, 4050);
    FreeMem(Addr, 20250);
  end
  else
  begin
    TermKeysUpdateTermKeys8('Could not open TERMINAT.MOD', 1);
  end;
end;

{$F+}
procedure ModemCfgUpdateModemCfg;
  {$F+}
  procedure ModemCfgCopyTextSend;
  begin
    LineArea := ('Many many modems in pick list: quick'+' configure. Flow control, init., etc,');
    LineArea2 := ('Which string to send to modem, when '+'starting program or pressing Alt-M,M');
    LineArea3 := 'Change dial prefix / suffix commands to use when dialing';
    LineArea4 := ('Alt-X: Command to send before closi'+'ng down Terminate  << to set DTR low');
    LineArea5 := 'What will your modem respond when connecting';
    LineArea6 := 'Strings that report when your modem was not able to connect';
    LineArea7 := ('Set DTR low in 1/100 second, default=1'+'00 (preferred), 0=Send string to modem');
    LineArea8 := ('Response when incoming call arrives / '+'String from modem saying command was ok');
    LineArea9 := 'Timeout when dialing';
    LineArea10 := ('What string can be used to abort dialin'+'g, normally ^M to abort, <~> to hang up');
    LineArea11 := ('Delay: how long to wait between each c'+'all. Pause: when all numbers are called');
    { Extract the required part of the string. }
    LineArea12 := Copy('Which command will pick up the phone and connect, when: '+ModeArea61, 1, 80);
    LineArea13 := 'If On then '+ModeArea63+' will be sent to modem';
    LineArea14 := 'Strings to send before and after an autobaud change';
    LineArea15 := ('When sending string to modem, use pa'+'use between each char, 1/100 seconds');
    LineArea16 := 'At startup, if carrier send initstring anyway ?';
  end;

  {$F+}
  procedure ShowModemCfgSend;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 39, 6, CentreCol + 40, 18, CostArea20, CostArea21, 3, 0, HostArea15, ' Init strings ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(26, 1, 26, 11, CostArea5);
    ColoSeleUpdateColoSele14(26, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(26, 12, Chr(CostArea4));
    ColoSeleUpdateColoSele11(11, 1, 11, 11, CostArea5);
    ColoSeleUpdateColoSele14(11, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(11, 12, Chr(CostArea4));
    CostArea99 := CostArea21;
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, 'Init');
      ColoSeleUpdateColoSele16(7, WritArea38Value, ModeArea44, StriMessGetStriMess(WritArea38, 2));
    end;
    ColoSeleUpdateColoSele9(7, 10, CostArea21);
    TermKeysUpdateTermKeys16(2, 11, 'S', 'Send all');
    CostArea99 := CostArea22;
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele14(13, WritArea38Value, ModeArea50View[WritArea38]);
      ColoSeleUpdateColoSele14(28, WritArea38Value, PhonArea36View[WritArea38]);
    end;
    ColoSeleUpdateColoSele16(13, 11, CostArea22, StriMessGetStriMess28(ModeArea53));
    ProtArea3 := 1;
    repeat
      LogCArea2Text := '1234567890S';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      LineArea := 'Send to modem at startup, you can select initstring for each device';
      for WritArea38Index := 2 to 10 do
      begin
        ModeArea15View[WritArea38] := 'Alternate init string, can be used for other devices';
      end;
      LineArea11 := 'Send all init strings at startup';
      CostArea99 := CostArea22;
      DosUti26UpdateDosUti2611('MODEMDIA.HLP', '^hInit strings^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 11, ProtArea3, CostArea23, 1, 10, 1);
      if LastKey <> 27 then
      begin
        if ProtArea3 = 11 then
        begin
          ColoSeleUpdateColoSele25(13, 11, ModeArea53);
        end
        else
        begin
          SetuArea9 := WritReseGetWritRese2(13, ProtArea3, 12, ModeArea50View2[ProtArea3].v);
          if SetuArea9 <> 27 then
          begin
            SetuArea9 := WritReseGetWritRese2(28, ProtArea3, 50, PhonArea36View2[ProtArea3].v);
          end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    ModemCfgCopyTextSend;
  end;

  {$F+}
  procedure UpdateCommand;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(CentreCol - 38, 7, CentreCol + 39, 22, CostArea20, CostArea21, 3, 1, HostArea15, ' Prefix / Suffix ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele11(21, 1, 21, 14, CostArea5);
    ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(21, 15, Chr(CostArea4));
    ColoSeleUpdateColoSele11(39, 1, 39, 14, CostArea5);
    ColoSeleUpdateColoSele14(39, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(39, 15, Chr(CostArea4));
    CostArea99 := CostArea21;
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, 'Dialing prefix '+StriMessGetStriMess(WritArea38, 2));
    end;
    ColoSeleUpdateColoSele10(18, 1, 18, 10, ModeArea44);
    TermKeysUpdateTermKeys16(2, 11, 'I', 'International code');
    TermKeysUpdateTermKeys16(2, 12, 'D', 'Dialing suffix 1');
    TermKeysUpdateTermKeys16(2, 13, 'A', 'Dialing suffix 2');
    TermKeysUpdateTermKeys16(2, 14, 'L', 'Dialing suffix 3');
    CostArea99 := CostArea22;
    for WritArea38Index := 1 to 10 do
    begin
      ColoSeleUpdateColoSele14(23, WritArea38Value, ModeArea51View[WritArea38]);
      ColoSeleUpdateColoSele14(41, WritArea38Value, ModeArea52View[WritArea38]);
    end;
    ColoSeleUpdateColoSele14(41, 11, ModeArea55);
    for WritArea38Index := 1 to 3 do
    begin
      ColoSeleUpdateColoSele14(23, WritArea38 + 10 + 1, ModeArea54View[WritArea38]);
      ColoSeleUpdateColoSele14(41, WritArea38 + 10 + 1, ModeArea55View[WritArea38]);
    end;
    ProtArea3 := 1;
    repeat
      LogCArea2Text := '1234567890IDAL';
      Move(CostArea8, CostArea9, LogCArea2);                          { Copy the data to the destination. }
      LineArea := 'Command to send to modem before dialing';
      for WritArea38Index := 2 to 10 do
      begin
        ModeArea15View[WritArea38] := 'Alternate dialcommands like ATB1X1DT , AT&M0&N3DT';
      end;
      LineArea11 := ('International code used for internati'+'onal calls, to get out of your country');
      LineArea12 := ('Command to send after number ^M = Retur'+'n, This one is used with the pointsystem');
      for WritArea38Index := 13 to 14 do
      begin
        ModeArea15View[WritArea38] := ('Alternate suffix, if you are using'+' calling cards, you might need this');
      end;
      CostArea99 := CostArea22;
      DosUti26UpdateDosUti2611('MODEMDIA.HLP', '^hDial prefix/suffix^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 14, ProtArea3, CostArea23, 1, 20, 1);
      if LastKey <> 27 then
      begin
        case ProtArea3 of
          1..10:
            begin
              SetuArea9 := WritReseGetWritRese2(23, ProtArea3, 15, ModeArea51View2[ProtArea3].v);
              if SetuArea9 <> 27 then
              begin
                SetuArea9 := WritReseGetWritRese2(41, ProtArea3, 35, ModeArea52View2[ProtArea3].v);
              end;
              ModeArea52View2[ProtArea3].v := StriMessGetStriMess17(ModeArea52View[ProtArea3]);
            end;
          11:
            begin
              SetuArea9 := WritReseGetWritRese2(41, ProtArea3, 35, ModeArea55);
            end;
          12..14:
            begin
              SetuArea9 := WritReseGetWritRese2(23, ProtArea3, 15, ModeArea54View2[ProtArea3 - 10 - 1].v);
              if SetuArea9 <> 27 then
              begin
                SetuArea9 := WritReseGetWritRese2(41, ProtArea3, 35, ModeArea55View2[ProtArea3 - 10 - 1].v);
              end;
            end;
        end;
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    until LastKey = 27;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    ModemCfgCopyTextSend;
  end;

  {$F+}
  procedure ModemCfgUpdateString2;
  var
    Value3: Byte;
  begin
    ColoSeleUpdateColoSele30;
    WriteMemory(ScreenCols - 58, 8, ScreenCols - 2, 15, CostArea20, CostArea21, 3, 1, HostArea15, ' No connect strings ');
    CostArea99 := CostArea20;
    ColoSeleUpdateColoSele14(15, 0, Chr(CostArea3));
    ColoSeleUpdateColoSele14(15, 7, Chr(CostArea4));
    ColoSeleUpdateColoSele11(15, 1, 15, 6, CostArea5);
    for WritArea38Index := 1 to 6 do
    begin
      ColoSeleUpdateColoSele16(2, WritArea38Value, CostArea21, 'No Connect '+StriMessGetStriMess2(WritArea38));
      ColoSeleUpdateColoSele16(17, WritArea38Value, CostArea22, FidoArea5View[WritArea38]);
    end;
    Value3 := 1;
    repeat
      DosUti26UpdateDosUti2611('MODEMDIA.HLP', '^hNo connect strings^n');
      SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
      for WritArea38Index := 1 to 6 do
      begin
        ModeArea15View[WritArea38] := 'Modem return strings when failure, remember to uppercase';
      end;
      { Check the keyboard input. }
      LastKey := DosUti26ClearDosUti26(1, 6, Value3, CostArea23, 1, 14, 1);
      if LastKey <> 27 then
      begin
        SetuArea9 := WritReseGetWritRese2(17, Value3, 20, FidoArea5View[Value3]);
        LastKey := 0;
      end;
    until LastKey = 27;
    LastKey := 0;
    ColoSeleUpdateColoSele28;
    ColoSeleUpdateColoSele31;
    ModemCfgCopyTextSend;
  end;

begin
  WriteMemory(CentreCol - 38, 3, CentreCol + 38, 20, CostArea20, CostArea21, 3, 1, HostArea15, ' Modem and dialing ');
  CostArea99 := CostArea20;
  for WritArea38Index := 1 to 16 do
  begin
    ColoSeleUpdateColoSele14(21, WritArea38Value, Chr(CostArea5));
  end;
  ColoSeleUpdateColoSele14(21, 0, Chr(CostArea3));
  ColoSeleUpdateColoSele14(21, 17, Chr(CostArea4));
  CostArea99 := CostArea21;
  TermKeysUpdateTermKeys16(2, 1, 'S', 'Install modem');
  ColoSeleUpdateColoSele14(23, 1, ' ^M Return  ~ '#171' sec. pause  << DTR low  >> DTR high');
  TermKeysUpdateTermKeys16(2, 2, 'I', 'Init strings');
  TermKeysUpdateTermKeys16(2, 3, 'D', 'Dial prefix/suffix');
  TermKeysUpdateTermKeys16(2, 4, 'E', 'Exit string');
  TermKeysUpdateTermKeys16(2, 5, 'C', 'Connect string');
  TermKeysUpdateTermKeys16(2, 6, 'N', 'No connect strings');
  TermKeysUpdateTermKeys16(2, 7, 'H', 'Hang-up');
  TermKeysUpdateTermKeys16(2, 8, 'R', 'Ring/Ok string');
  TermKeysUpdateTermKeys16(2, 9, 'A', 'Dial time');
  ColoSeleUpdateColoSele14(27, 9, 'seconds');
  TermKeysUpdateTermKeys16(2, 10, 'L', 'Dial cancel string');
  TermKeysUpdateTermKeys16(2, 11, 'T', 'Redial timers');
  ColoSeleUpdateColoSele14(23, 11, 'Delay:      Pause:       seconds');
  TermKeysUpdateTermKeys16(2, 12, 'U', 'Auto-answer string');
  TermKeysUpdateTermKeys16(2, 13, 'O', 'Auto answer');
  TermKeysUpdateTermKeys16(2, 14, 'B', 'Baud change');
  ColoSeleUpdateColoSele14(23, 14, 'Before:                  After:');
  TermKeysUpdateTermKeys16(2, 15, 'M', 'Modem string delay');
  TermKeysUpdateTermKeys16(2, 16, 'F', 'Force initstring');
  CostArea99 := CostArea22;
  ColoSeleUpdateColoSele14(23, 4, ModeArea57);
  ColoSeleUpdateColoSele14(23, 5, ConnArea24);
  ColoSeleUpdateColoSele14(23, 7, StriMessGetStriMess2(ModeArea58));
  ColoSeleUpdateColoSele14(28, 7, ModeArea59);
  ColoSeleUpdateColoSele14(23, 8, ModeArea61);
  ColoSeleUpdateColoSele14(45, 8, ModeArea62);
  ColoSeleUpdateColoSele14(23, 9, StriMessGetStriMess2(ConnArea26));
  ColoSeleUpdateColoSele14(23, 10, ConnArea25);
  ColoSeleUpdateColoSele14(30, 11, StriMessGetStriMess2(ClosArea102));
  ColoSeleUpdateColoSele14(42, 11, StriMessGetStriMess2(ConnArea27));
  ColoSeleUpdateColoSele14(23, 12, ModeArea63);
  ColoSeleUpdateColoSele14(23, 13, StriMessGetStriMess27(ScrArea35));
  ColoSeleUpdateColoSele14(31, 14, ModeArea64);
  ColoSeleUpdateColoSele14(55, 14, ModeArea65);
  ColoSeleUpdateColoSele14(23, 15, StriMessGetStriMess2(ModeArea66));
  ColoSeleUpdateColoSele14(23, 16, StriMessGetStriMess28(ModeArea67));
  ModemCfgCopyTextSend;
  repeat
    LogCArea2Text := 'SIDECNHRALTUOBMF';
    Move(CostArea8, CostArea9, LogCArea2);                            { Copy the data to the destination. }
    DosUti26UpdateDosUti2611('MODEMDIA.HLP', '');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    LastKey := DosUti26ClearDosUti26(1, 16, ModeArea74, CostArea23, 1, 20, 1);
    if LastKey <> 27 then
    begin
      case ModeArea74 of
        1:
          begin
            ModemCfgAllocBufferKey;
          end;
        2:
          begin
            ShowModemCfgSend;
          end;
        3:
          begin
            UpdateCommand;
          end;
        4:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 4, 30, ModeArea57View);
          end;
        5:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 5, 30, ConnArea24);
          end;
        6:
          begin
            ModemCfgUpdateString2;
          end;
        7:
          begin
            SetuArea9 := DosUti26GetDosUti2612(23, 7, CostArea22, SetuArea17, 3, 255, ModeArea58);
            if (SetuArea9 <> 27) and (ModeArea58 = 0) then
            begin
              SetuArea9 := WritReseGetWritRese2(28, 7, 30, ModeArea59View);
            end;
          end;
        8:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 8, 20, ModeArea61);
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := WritReseGetWritRese2(45, 8, 20, ModeArea62);
            end;
          end;
        9:
          begin
            SetuArea9 := DosUti26GetDosUti2614(23, 9, CostArea22, SetuArea17, 3, 600, ConnArea26Value);
          end;
        10:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 10, 30, ConnArea25View);
          end;
        11:
          begin
            SetuArea9 := DosUti26GetDosUti2614(30, 11, CostArea22, SetuArea17, 3, 60, ClosArea102Value);
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := DosUti26GetDosUti2614(42, 11, CostArea22, SetuArea17, 4, 1800, ConnArea27Value);
            end;
          end;
        12:
          begin
            SetuArea9 := WritReseGetWritRese2(23, 12, 30, ModeArea63View);
          end;
        13:
          begin
            ColoSeleUpdateColoSele24(23, 13, ScrArea35);
          end;
        14:
          begin
            SetuArea9 := WritReseGetWritRese2(31, 14, 15, ModeArea64View);
            if SetuArea9 <> 27 then
            begin
              SetuArea9 := WritReseGetWritRese2(55, 14, 15, ModeArea65);
            end;
          end;
        15:
          begin
            SetuArea9 := DosUti26GetDosUti2612(23, 15, CostArea22, SetuArea17, 3, 255, ModeArea66);
          end;
        16:
          begin
            ColoSeleUpdateColoSele25(23, 16, ModeArea67);
          end;
      end;
      if ModeArea74 <> 1 then
      begin
        LastKey := 0;                                                 { Check the keyboard input. }
      end;
    end;
  until (LastKey = 27) or (LastKey = 255);
  ColoSeleUpdateColoSele28;
end;

end.
