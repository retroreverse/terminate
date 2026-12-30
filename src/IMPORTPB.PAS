{ Import: Portal of Power. }
{$G+,A+}
unit ImportPB;
interface
uses TTypes, TermVars, Dos, TermCnst, TermKeys, ColoSele, DosUti28, DosUti27, StriMess, StriHelp;
type
  TItem = record v: Word; x: array[1..219] of Byte end;
  TItems = array[0..293] of TItem;
  TItems2 = array[0..64999] of Byte;
  TItem2 = record v: Longint; x: array[1..52] of Byte end;
  TItems3 = array[0..1159] of TItem2;
  TItem3 = record v: TStr6; x: array[1..2] of Byte end;
  TItems4 = array[0..7221] of TItem3;
  TItem4 = record v: Byte; x: array[1..3] of Byte end;
  TItems5 = array[0..16249] of TItem4;
  TView = record case Byte of 0: (FieldValue: Byte);
    1: (Filler: array[1..1] of Byte; FieldData: TStr8);
    2: (Filler2: array[1..10] of Byte; FieldData2: TStr40) end;
  TItems6 = array[0..1273] of TView;
  TItem5 = record v: Byte; x: array[1..220] of Byte end;
  TItems7 = array[0..293] of TItem5;
  TItem6 = record v: TStr50; x: array[1..170] of Byte end;
  TItems8 = array[0..293] of TItem6;
  TItem7 = record v: TStr45; x: array[1..1] of Byte end;
  TItems9 = array[0..1381] of TItem7;
  TItem8 = record v: Byte; x: array[1..55] of Byte end;
  TItems10 = array[0..1159] of TItem8;
  TItems11 = array[0..64872] of Byte;
  TFields = record x: array[1..127] of Byte; v: TItems11 end;
var
  LogCArea2Text: String absolute LogCArea2;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  ClosArea114View: TStr45 absolute ClosArea114;
  WritArea38Index: Integer absolute WritArea38;
  PbSeArea351View: TStr50 absolute PbSeArea351;
  PbSeArea348View: TStr40 absolute PbSeArea348;
  PbSeArea21Value: Byte absolute PbSeArea21;
  DownArea23Text: String absolute DownArea23;
  CostArea50View: TStr40 absolute CostArea50;
  SetuArea83View: TStr46 absolute SetuArea83;
  ImpoArea5Count: Longint absolute ImpoArea5;
  ClosArea111View: TStr25 absolute ClosArea111;
  ImpoArea7View: TStr50 absolute ImpoArea7;
  ImpoArea8Value: Byte absolute ImpoArea8;
  ImpoArea7Text: String absolute ImpoArea7;
  ImpoArea9View: TStr35 absolute ImpoArea9;
  ImpoArea10Value: Byte absolute ImpoArea10;
  ImpoArea9Text: String absolute ImpoArea9;
  DownArea21Word: Word absolute DownArea21;
  DownArea51Value: Byte absolute DownArea51;
  ClosArea146View: TStr79 absolute ClosArea146;
  ImpoArea20Value: Byte absolute ImpoArea20;
  ModeArea59View: TStr30 absolute ModeArea59;
  PbSeArea106View: TStr20 absolute PbSeArea106;
  PbSeArea107View: TStr20 absolute PbSeArea107;
  ImpoArea6Value: Byte absolute ImpoArea6;
  ClosArea72Flag: Boolean absolute ClosArea72;
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ModeArea71View3: TItems absolute ModeArea71;
  LogCArea2View: TItems2 absolute LogCArea2;
  ImpoArea11View: TItems absolute ImpoArea11;
  ImpoArea12View: TItems absolute ImpoArea12;
  ImpoArea13View: TItems absolute ImpoArea13;
  PbSeArea21View: TItems3 absolute PbSeArea21;
  CostArea74View: TItems4 absolute CostArea74;
  HostArea28View: TItems5 absolute HostArea28;
  ImpoArea16View: TItems6 absolute ImpoArea16;
  ModeArea71View2: TItems7 absolute ModeArea71;
  CostArea46View4: TItems8 absolute CostArea46;
  ModeArea73View2: TItems9 absolute ModeArea73;
  ModeArea47View: TItems10 absolute ModeArea47;
  ModeArea49View: TItems10 absolute ModeArea49;
  ModeArea48View: TItems10 absolute ModeArea48;
  PbSeArea25View: TItems10 absolute PbSeArea25;
  PbSeArea24View: TItems10 absolute PbSeArea24;
procedure ImportPBReadBlockPassword;
procedure ImportPBUpdateFind;
implementation

{$F+}
procedure ImportPBReadBlockPassword;
var
  Temp: TByteArray10;
  Temp2: TByteArray1;
  Temp3: TByteArray1;
  Num: Word;
  Dispatch3: Word;
  Num2: Word;
  Temp4: TFile;
  Temp5: TByteArray34;
  Temp6: TByteArray1;
  Temp7: TByteArray23;
  Temp8: TFile;
  Num3: Word;
  Total: Longint;
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Value4: Byte;
  Value5: Byte;
  Temp9: TFileB absolute Temp4;
  Value6: Byte absolute Num2;
  Temp10: TItems2 absolute Temp2;
  Temp11: TCharArray9 absolute Temp;
  vCw: Word absolute Temp3;
  Temp12: TFileB absolute Temp8;
  vCCb: Byte absolute Temp7;
  Temp13: TFields absolute Temp8;
  Temp14: TCharArray24 absolute Temp7;
  Temp15: TItems2 absolute Temp6;
  Temp16: TCharArray32 absolute Temp5;
  Addr: Pointer absolute Total;
  Temp17: Boolean absolute Value4;
  Temp18: Boolean absolute Value5;
begin
  ImpoArea := 0;
  LogCArea2Text := 'PORTAL.CFG';
  FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));            { Start the directory search. }
  if (DosStatus = 0) and (FileArea101=10240) then
  begin
    ClosArea71 := FileMode;
    FileMode := 192;
    Assign(ImpoArea17, LogCArea2Text);
    Reset(ImpoArea17, 1);
    FileMode := ClosArea71;
    if IOResult = 0 then
    begin
      TermKeysUpdateTermKeys8('Importing from Portal of Power', 1);
      {$I+}Seek(ImpoArea17, 162);
      BlockRead(ImpoArea17, LogCArea2, 45);                           { Read the next block. }
      ClosArea114View := StriHelpGetStriHelp8(LogCArea2Text);
      Seek(ImpoArea17, 564);
      BlockRead(ImpoArea17, LogCArea2, 41);
      ImpoArea15 := StriHelpGetStriHelp8(LogCArea2Text)+'NODELIST.*';
      Seek(ImpoArea17, 646);
      BlockRead(ImpoArea17, LogCArea2, 80);
      for WritArea38Index := 0 to 9 do
      begin
        ModeArea71View3[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 0] +
LogCArea2View[WritArea38 shl 3 + 1] shl 8;
        ImpoArea11View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 2] +
LogCArea2View[WritArea38 shl 3 + 3] shl 8;
        ImpoArea12View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 4] +
LogCArea2View[WritArea38 shl 3 + 5] shl 8;
        ImpoArea13View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 6] +
LogCArea2View[WritArea38 shl 3 + 7] shl 8;
      end;
      Seek(ImpoArea17, 777);                                          { Position the file before the next transfer. }
      BlockRead(ImpoArea17, LogCArea2, 36);
      PbSeArea351View := LogCArea2Text;
      Seek(ImpoArea17, 798);
      BlockRead(ImpoArea17, LogCArea2, 41);
      PbSeArea348View := LogCArea2Text;
      Seek(ImpoArea17, 1149);
      BlockRead(ImpoArea17, LogCArea2, 45);
      CostArea68 := StriHelpGetStriHelp8(LogCArea2Text);
      Seek(ImpoArea17, 3465);
      BlockRead(ImpoArea17, LogCArea2, 3);                            { Read the next block. }
      if LogCArea2 <> 0 then
      begin
        PbSeArea21Value := LogCArea2;
      end;
      WritArea41 := ImpoArea2;
      WritArea41 := WritArea41 * 256;
      PbSeArea21View[PbSeArea21Value].v := CostArea8 + WritArea41;
      ImpoArea := 1;
      Close(ImpoArea17);
    end;
  end;
  if Length(GetEnv('FD')) <> 0 then
  begin
    LogCArea2Text := StriHelpGetStriHelp8(GetEnv('FD'))+'SETUP.FD';
    FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));          { Start the directory search. }
    if (DosStatus = 0) and (FileArea101=14699) then
    begin
      ClosArea71 := FileMode;
      FileMode := 192;
      Assign(ImpoArea17, LogCArea2Text);
      {$I-}Reset(ImpoArea17, 1);
      FileMode := ClosArea71;
      if IOResult = 0 then
      begin
        TermKeysUpdateTermKeys8('Importing from Frontdoor', 1);
        {$I+}Seek(ImpoArea17, 476);
        BlockRead(ImpoArea17, LogCArea2, 3);                          { Read the next block. }
        PbSeArea21Value := ImpoArea2;
        case LogCArea2 of
          24:
            begin
              PbSeArea21View[PbSeArea21Value].v := 2400;
            end;
          48:
            begin
              PbSeArea21View[PbSeArea21Value].v := 4800;
            end;
          96:
            begin
              PbSeArea21View[PbSeArea21Value].v := 9600;
            end;
          19:
            begin
              PbSeArea21View[PbSeArea21Value].v := 19200;
            end;
          38:
            begin
              PbSeArea21View[PbSeArea21Value].v := 38400;
            end;
        else
          PbSeArea21View[PbSeArea21Value].v := 1200;
        end;
        Seek(ImpoArea17, 9406);                                       { Position the file before the next transfer. }
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 50);
        ClosArea151 := StriHelpGetStriHelp8(LogCArea2Text);
        Assign(Temp4, ClosArea151+'PASSWORD.FD');                     { Associate the file with its DOS name. }
        {$I-}Reset(Temp4, 18);
        if IOResult = 0 then
        begin
          if SetTermKeys('PASSWORD.TXT', 1) <> 0 then
          begin
            {$I+}WriteLn(LogCArea20, #13#10'% Imported from Frontdoor '+ReadDateDosUti28+' '+DosUti28ReadTimeDosUti282+
  #13#10);
            while Byte(Eof(Temp4)) = 0 do
            begin
              Read(Temp9, Value6);
              WritArea38 := 1;
              while (Temp10[WritArea38 + 1] <> 0) and (WritArea38 < 9) do
              begin
                Inc(WritArea38);
              end;
              DownArea23Text := Temp11;
              if vCw = 0 then
              begin
                LogCArea2 := 0;
              end
              else
              begin
                LogCArea2Text := '.'+StriMessGetStriMess2(vCw);
              end;
              { Finish the output line. }
              WriteLn(LogCArea20, StriMessClearStriMess(StriMessGetStriMess2(Num2)+':'+StriMessGetStriMess2(Dispatch3)+
  '/'+StriMessGetStriMess2(Num)+LogCArea2Text, 20)+' '+
Copy(DownArea23Text, 1, WritArea38));
            end;
            Close(LogCArea20);
          end;
          Close(Temp4);
        end;
        Assign(Temp8, ClosArea151+'MODEM'+GetEnv('TASK')+'.FD');
        {$I-}Reset(Temp8, 58);
        if IOResult = 0 then
        begin
          WritArea38 := 0;
          {$I+}while (Byte(Eof(Temp8)) = 0) and (WritArea38 < 5) do
          begin
            Inc(WritArea38);
            Read(Temp12, vCCb);
            SetuArea9 := 1;
            while (Temp13.v[SetuArea9] <> 0) and (SetuArea9 < 4) do
            begin
              Inc(SetuArea9);
            end;
            DownArea23Text := Temp14;
            { Extract the required part of the string. }
            CostArea74View[WritArea38].v := Copy(DownArea23Text, 1, SetuArea9);
            SetuArea9 := 1;
            while (Temp15[SetuArea9] <> 0) and (SetuArea9 < 20) do
            begin
              Inc(SetuArea9);
            end;
            DownArea23Text := Temp16;
          end;
        end;
        Seek(ImpoArea17, 9761);
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);                        { Read the next block. }
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 50);
        CostArea68 := StriHelpGetStriHelp8(LogCArea2Text);
        Seek(ImpoArea17, 9903);
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);                        { Read the next block. }
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 50);
        ImpoArea15 := Copy(StriHelpGetStriHelp8(LogCArea2Text)+'NODELIST.*', 1, 50);
        Seek(ImpoArea17, 9976);
        BlockRead(ImpoArea17, LogCArea2, 80);
        for WritArea38Index := 0 to 9 do
        begin
          ModeArea71View3[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 0] +
LogCArea2View[WritArea38 shl 3 + 1] shl 8;
          ImpoArea11View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 2] +
LogCArea2View[WritArea38 shl 3 + 3] shl 8;
          ImpoArea12View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 4] +
LogCArea2View[WritArea38 shl 3 + 5] shl 8;
          ImpoArea13View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 6] +
LogCArea2View[WritArea38 shl 3 + 7] shl 8;
        end;
        Seek(ImpoArea17, 10069);                                      { Position the file before the next transfer. }
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 30);
        PbSeArea351View := LogCArea2Text;
        Seek(ImpoArea17, 11337);                                      { Position the file before the next transfer. }
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 40);
        PbSeArea348View := LogCArea2Text;
        Seek(ImpoArea17, 11377);                                      { Position the file before the next transfer. }
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 20);
        CostArea50View := Copy(LogCArea2Text, 1, 41);
        Seek(ImpoArea17, 12332);                                      { Position the file before the next transfer. }
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 50);
        FidoArea6 := StriHelpGetStriHelp8(LogCArea2Text);
        Seek(ImpoArea17, 12392);                                      { Position the file before the next transfer. }
        LogCArea2 := 0;
        repeat
          BlockRead(ImpoArea17, FidoArea4, 1);
          if FidoArea4 <> 0 then
          begin
            LogCArea2Text := LogCArea2Text+Chr(FidoArea4);
          end;
        until (FidoArea4 = 0) or (LogCArea2 = 50);
        SetuArea83View := StriHelpGetStriHelp8(LogCArea2Text);
        Close(ImpoArea17);                                            { Release the file handle. }
        ImpoArea := 1;
      end;
    end;
  end;
  if Length(GetEnv('RA')) <> 0 then
  begin
    LogCArea2Text := StriHelpGetStriHelp8(GetEnv('RA'))+'CONFIG.RA';
    FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
    if DosStatus = 0 then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      ClosArea71 := FileMode;
      FileMode := 64;
      {$I-}Reset(ImpoArea17, 1);
      FileMode := ClosArea71;
      if IOResult = 0 then
      begin
        if FileArea101=3186 then
        begin
          TermKeysUpdateTermKeys8('Importing from RemoteAccess 1.11', 1);
          {$I+}Seek(ImpoArea17, 2);
          BlockRead(ImpoArea17, LogCArea2, 3);                        { Read the next block. }
          if LogCArea2 <> 0 then
          begin
            PbSeArea21Value := LogCArea2;
          end;
          WritArea41 := ImpoArea2;
          WritArea41 := WritArea41 * 256;
          PbSeArea21View[PbSeArea21Value].v := CostArea8 + WritArea41;
        end;
        Seek(ImpoArea17, 934);
        BlockRead(ImpoArea17, LogCArea2, 41);                         { Read the next block. }
        ImpoArea15 := StriHelpGetStriHelp8(LogCArea2Text)+'NODELIST.*';
        Seek(ImpoArea17, 1178);
        BlockRead(ImpoArea17, LogCArea2, 80);
        for WritArea38Index := 0 to 9 do
        begin
          ModeArea71View3[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 0] +
LogCArea2View[WritArea38 shl 3 + 1] shl 8;
          ImpoArea11View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 2] +
LogCArea2View[WritArea38 shl 3 + 3] shl 8;
          ImpoArea12View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 4] +
LogCArea2View[WritArea38 shl 3 + 5] shl 8;
          ImpoArea13View[WritArea38 + 1].v := LogCArea2View[WritArea38 shl 3 + 6] +
LogCArea2View[WritArea38 shl 3 + 7] shl 8;
        end;
        Seek(ImpoArea17, 1374);                                       { Position the file before the next transfer. }
        BlockRead(ImpoArea17, LogCArea2, 36);
        PbSeArea351View := LogCArea2Text;
        ImpoArea := 1;
        Seek(ImpoArea17, 2503);
        BlockRead(ImpoArea17, LogCArea2, 41);
        PbSeArea348View := LogCArea2Text;
        Close(ImpoArea17);
      end;
      if FileArea101=6331 then
      begin
        TermKeysUpdateTermKeys8('Importing from RemoteAccess 2.0x', 1);
        { Associate the file with its DOS name. }
        Assign(ImpoArea17, StriHelpGetStriHelp8(GetEnv('RA'))+'MODEM.RA');
        ClosArea71 := FileMode;
        FileMode := 64;
        {$I-}Reset(ImpoArea17, 1);
        FileMode := ClosArea71;
        if IOResult = 0 then
        begin
          {$I+}BlockRead(ImpoArea17, LogCArea2, 12);
          PbSeArea21Value := LogCArea2;
          PbSeArea21View[PbSeArea21Value].v := ImpoArea4 + ImpoArea5Count * 256;
          Close(ImpoArea17);                                          { Release the file handle. }
        end;
      end;
    end;
  end;
  if Length(GetEnv('SBBS')) <> 0 then
  begin
    LogCArea2Text := StriHelpGetStriHelp8(GetEnv('SBBS'))+'CONFIG.BBS';
    FindFirst(LogCArea2Text, 32, SearchRec(ModeArea76View));
    if (DosStatus = 0) and (FileArea101=9711) then
    begin
      Assign(ImpoArea17, LogCArea2Text);                              { Associate the file with its DOS name. }
      ClosArea71 := FileMode;
      FileMode := 64;
      {$I-}Reset(ImpoArea17, 1);
      FileMode := ClosArea71;
      if IOResult = 0 then
      begin
        TermKeysUpdateTermKeys8('Importing from SuperBBS', 1);
        {$I+}BlockRead(ImpoArea17, LogCArea2, 4);
        if LogCArea2 <> 0 then
        begin
          PbSeArea21Value := LogCArea2;
        end;
        WritArea41 := ImpoArea3;
        WritArea41 := WritArea41 * 256;
        PbSeArea21View[PbSeArea21Value].v := ImpoArea2 + WritArea41;
        Seek(ImpoArea17, 766);                                        { Position the file before the next transfer. }
        BlockRead(ImpoArea17, LogCArea2, 36);
        PbSeArea351View := LogCArea2Text;
        ImpoArea := 1;
        Close(ImpoArea17);
        Assign(ImpoArea17, StriHelpGetStriHelp8(GetEnv('SBBS'))+'SCONFIG.BBS');
        ClosArea71 := FileMode;
        FileMode := 64;
        {$I-}Reset(ImpoArea17, 1);
        FileMode := ClosArea71;
        if IOResult = 0 then                                          { Check the file operation. }
        begin
          Seek(ImpoArea17, 2250);
          BlockRead(ImpoArea17, LogCArea2, 41);
          PbSeArea348View := LogCArea2Text;
          Seek(ImpoArea17, 2547);
          BlockRead(ImpoArea17, LogCArea2, 41);
          ImpoArea15 := StriHelpGetStriHelp8(LogCArea2Text)+'NODELIST.*';
          Close(ImpoArea17);
          KeysArea22 := IOResult;
        end;
      end;
    end;
  end;
  ClosArea72 := 0;
  FindFirst('T-IMPORT.CFG', 32, SearchRec(ModeArea76View));           { Start the directory search. }
  if DosStatus = 0 then
  begin
    ClosArea72 := 1;
    Assign(LogCArea20, 'T-IMPORT.CFG');
    if ClosArea72 <> 0 then
    begin
      TermKeysUpdateTermKeys8('Terminate auto configuration', 1);
    end;
  end
  else
  begin
    FindFirst('BINKLEY.CFG', 32, SearchRec(ModeArea76View));          { Start the directory search. }
    if DosStatus = 0 then
    begin
      ClosArea72 := 1;
      Assign(LogCArea20, 'BINKLEY.CFG');
    end
    else if Length(GetEnv('BINKLEY')) <> 0 then
    begin
      FindFirst(StriHelpGetStriHelp8(GetEnv('BINKLEY'))+'BINKLEY.CFG', 32, SearchRec(ModeArea76View));
      if DosStatus = 0 then
      begin
        ClosArea72 := 1;
        { Associate the file with its DOS name. }
        Assign(LogCArea20, StriHelpGetStriHelp8(GetEnv('BINKLEY'))+'BINKLEY.CFG');
      end;
    end
    else if Length(GetEnv('BT')) <> 0 then
    begin
      FindFirst(StriHelpGetStriHelp8(GetEnv('BT'))+'BINKLEY.CFG', 32, SearchRec(ModeArea76View));
      if DosStatus = 0 then
      begin
        ClosArea72 := 1;
        Assign(LogCArea20, StriHelpGetStriHelp8(GetEnv('BT'))+'BINKLEY.CFG');
      end;
    end;
    if ClosArea72 <> 0 then
    begin
      TermKeysUpdateTermKeys8('Importing from BinkleyTerm', 1);
    end;
  end;
  if ClosArea72 <> 0 then
  begin
    Reset(LogCArea20);                                                { Open an existing file. }
    if IOResult = 0 then
    begin
      SetuArea9 := 0;
      Num3 := 0;
      {$I+}while Byte(Eof(LogCArea20)) = 0 do
      begin
        ReadLn(LogCArea20, LogCArea2Text);
        if (LogCArea2 <> 0) and (CostArea8 <> 59) then
        begin
          DownArea23Text := StriHelpGetStriHelp12(LogCArea2Text);
          if StriMessGetStriMess29(DownArea23Text, 1)='PORT' then
          begin
            PbSeArea21Value := Word(StriMessGetStriMess5(StriMessGetStriMess29(DownArea23Text, 2)));
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='BAUD' then
          begin
            PbSeArea21View[PbSeArea21Value].v := StriMessGetStriMess5(StriMessGetStriMess29(DownArea23Text, 2));
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='IRQ' then
          begin
            HostArea28View[PbSeArea21Value].v := Word(StriMessGetStriMess5(StriMessGetStriMess29(DownArea23Text, 2)));
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='SYSTEM' then
          begin
            { Extract the required part of the string. }
            PbSeArea348View := Copy(StriMessGetStriMess33(LogCArea2Text, 7), 1, 41);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='SYSOP' then
          begin
            PbSeArea351View := Copy(StriMessGetStriMess33(LogCArea2Text, 7), 1, 51);
            ImpoArea := 1;
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='NETFILE' then
          begin
            CostArea68 := Copy(StriMessGetStriMess29(DownArea23Text, 2), 1, 45);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='HOLD' then
          begin
            { Extract the required part of the string. }
            ClosArea114View := Copy(StriHelpGetStriHelp8(StriMessGetStriMess29(DownArea23Text, 2)), 1, 45);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='NODELIST' then
          begin
            ImpoArea15 := Copy(StriHelpGetStriHelp8(StriMessGetStriMess29(DownArea23Text, 2))+'NODELIST.*', 1, 45);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='BOSSPHONE' then
          begin
            ClosArea111View := Copy(StriMessGetStriMess29(DownArea23Text, 2), 1, 25);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='BOSSPWD' then
          begin
            { Extract the required part of the string. }
            ImpoArea14 := Copy(StriMessGetStriMess29(DownArea23Text, 2), 1, 8);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='BOSS' then
          begin
            PbSeArea372 := Copy(StriMessGetStriMess29(DownArea23Text, 2), 1, 16);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='INIT' then
          begin
            ImpoArea7View := Copy(StriMessGetStriMess29(DownArea23Text, 2), 1, 50);
            if ImpoArea8Value = 124 then
            begin
              Delete(ImpoArea7Text, 1, 1);                            { Remove characters from the string. }
            end;
          end
          else if (StriMessGetStriMess29(DownArea23Text, 1)='SCRIPT') and (Num3 < 20) then
          begin
            Inc(Num3);
            with ImpoArea16View[Num3] do
            begin
              FieldValue := StriMessGetStriMess6(StriMessGetStriMess29(DownArea23Text, 2));
              FieldData := Copy(StriMessGetStriMess29(DownArea23Text, 3), 1, 8);
              { Extract the required part of the string. }
              FieldData2 := StriMessGetStriMess13(Copy(StriMessGetStriMess29(LogCArea2Text, 4), 1, 41), [95], 32);
            end;
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='PREFIX' then
          begin
            ImpoArea9View := Copy(StriMessGetStriMess29(DownArea23Text, 2), 1, 30);
            if ImpoArea10Value = 124 then
            begin
              Delete(ImpoArea9Text, 1, 1);
            end;
          end
          else if (StriMessGetStriMess29(DownArea23Text, 1)='ADDRESS') and (SetuArea9 < 10) then
          begin
            Inc(SetuArea9);
            ClearTermKeys(StriMessGetStriMess29(DownArea23Text, 2), ModeArea71View2[SetuArea9].v);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='EDITOR' then
          begin
            { Extract the required part of the string. }
            PbSeArea127 := Copy(StriMessGetStriMess33(LogCArea2Text, 7), 1, 47);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='LISTER' then
          begin
            DialArea27 := Copy(StriMessGetStriMess33(LogCArea2Text, 7), 1, 47);
          end;
        end;
      end;
      {$I-}Close(LogCArea20);
    end;
  end;
  ClosArea72 := 0;
  FindFirst('GOLDED.CFG', 32, SearchRec(ModeArea76View));             { Start the directory search. }
  if DosStatus = 0 then
  begin
    ClosArea72 := 1;
    Assign(LogCArea20, 'GOLDED.CFG');
  end
  else if Length(GetEnv('GOLDED')) <> 0 then
  begin
    FindFirst(StriHelpGetStriHelp8(GetEnv('GOLDED'))+'GOLDED.CFG', 32, SearchRec(ModeArea76View));
    if DosStatus = 0 then
    begin
      ClosArea72 := 1;
      { Associate the file with its DOS name. }
      Assign(LogCArea20, StriHelpGetStriHelp8(GetEnv('GOLDED'))+'GOLDED.CFG');
    end;
  end;
  if ClosArea72 <> 0 then
  begin
    Reset(LogCArea20);
    if IOResult = 0 then
    begin
      TermKeysUpdateTermKeys8('Importing from Golded', 1);
      WritArea38 := 1;
      SetuArea9 := 0;
      DownArea21Word := 0;
      DownArea51Value := 0;
      {$I+}while Byte(Eof(LogCArea20)) = 0 do
      begin
        ReadLn(LogCArea20, LogCArea2Text);                            { Read through the end of the line. }
        if (LogCArea2 <> 0) and (CostArea8 <> 59) then
        begin
          DownArea23Text := StriHelpGetStriHelp12(LogCArea2Text);
          if (StriMessGetStriMess29(DownArea23Text, 1)='USERNAME') and (DownArea21Word < 10) then
          begin
            Inc(DownArea21Word);
            CostArea46View4[DownArea21Word].v := Copy(StriMessGetStriMess33(LogCArea2Text, 9), 1, 51);
            ImpoArea := 1;
          end
          else if ((StriMessGetStriMess29(DownArea23Text, 1)='ADDRESS') or (StriMessGetStriMess29(DownArea23Text, 1)=
  'AKA')) and (SetuArea9 < 10) then
          begin
            Inc(SetuArea9);
            ClearTermKeys(StriMessGetStriMess29(DownArea23Text, 2), ModeArea71View2[SetuArea9].v);
          end
          else if StriMessGetStriMess29(DownArea23Text, 1)='NODEPATH' then
          begin
            DownArea51 := StriHelpGetStriHelp8(StriMessGetStriMess29(DownArea23Text, 2));
          end
          else if (StriMessGetStriMess29(DownArea23Text, 1)='NODELIST') and (WritArea38 < 8) then
          begin
            Inc(WritArea38);
            ClosArea146View := StriMessGetStriMess3(StriMessGetStriMess5(StriHelpGetStriHelp4(StriMessGetStriMess29(
  DownArea23Text, 2))), 3);
            if (ImpoArea18 in [48..57]) and (ImpoArea19 in [48..57]) and (ImpoArea20Value in [48..57]) then
            begin
              { Extract the required part of the string. }
              ModeArea73View2[WritArea38].v := Copy(DownArea51+StriHelpGetStriHelp6(StriMessGetStriMess29(DownArea23Text,
  2))+'.*', 1, 45);
            end
            else
            begin
              ModeArea73View2[WritArea38].v := Copy(DownArea51+StriMessGetStriMess29(DownArea23Text, 2), 1, 45);
            end;
          end;
        end;
      end;
      {$I-}Close(LogCArea20);
    end;
  end;
  Assign(LogCArea20, 'TELIX.CNF');                                    { Associate the file with its DOS name. }
  Reset(LogCArea20);
  if IOResult = 0 then
  begin
    Addr := nil;
    Value := 0;
    Value2 := 0;
    Value3 := 32;
    Value4 := 0;
    Value5 := 1;
    TermKeysUpdateTermKeys8('Importing from Telix', 1);
    WritArea38 := 1;
    SetuArea9 := 0;
    DownArea21Word := 0;
    DownArea51Value := 0;
    {$I+}while Byte(Eof(LogCArea20)) = 0 do
    begin
      ReadLn(LogCArea20, LogCArea2Text);                              { Read through the end of the line. }
      if (LogCArea2 <> 0) and (CostArea8 <> 59) then
      begin
        DownArea23Text := StriHelpGetStriHelp12(Copy(LogCArea2Text, 1, Pos('=', LogCArea2Text) - 1));
        if DownArea23Text='MINIT' then
        begin
          ImpoArea7View := Copy(LogCArea2Text, 8, LogCArea2 - 8);
        end
        else if DownArea23Text='MHANG' then
        begin
          { Extract the required part of the string. }
          ModeArea59View := Copy(LogCArea2Text, 8, LogCArea2 - 8);
        end
        else if DownArea23Text='DPREF' then
        begin
          ImpoArea9View := Copy(LogCArea2Text, 8, LogCArea2 - 8);
        end
        else if DownArea23Text='DPREF2' then
        begin
          PbSeArea89 := Copy(LogCArea2Text, 9, LogCArea2 - 9);
        end
        else if DownArea23Text='DPREF3' then
        begin
          PbSeArea91 := Copy(LogCArea2Text, 9, LogCArea2 - 9);        { Extract the required part of the string. }
        end
        else if DownArea23Text='CONNECT' then
        begin
          ConnArea24 := Copy(LogCArea2Text, 10, LogCArea2 - 10);
        end
        else if DownArea23Text='BUSY1' then
        begin
          PbSeArea105 := Copy(LogCArea2Text, 8, LogCArea2 - 8);
        end
        else if DownArea23Text='BUSY2' then
        begin
          { Extract the required part of the string. }
          PbSeArea106View := Copy(LogCArea2Text, 8, LogCArea2 - 8);
        end
        else if DownArea23Text='BUSY3' then
        begin
          PbSeArea107View := Copy(LogCArea2Text, 8, LogCArea2 - 8);
        end
        else if DownArea23Text='BUSY4' then
        begin
          PbSeArea108 := Copy(LogCArea2Text, 8, LogCArea2 - 8);
        end
        else if DownArea23Text='PORT' then
        begin
          { Extract the required part of the string. }
          PbSeArea21Value := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 6, 1)));
          if PbSeArea21Value = 0 then
          begin
            PbSeArea21Value := 1;
          end;
        end
        else if DownArea23Text='BAUD' then
        begin
          Total := StriMessGetStriMess5(Copy(LogCArea2Text, 6, 6)) * 10;
        end
        else if DownArea23Text='DATA' then
        begin
          { Extract the required part of the string. }
          Value := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 6, 1)));
        end
        else if DownArea23Text='STOP' then
        begin
          Value2 := Word(StriMessGetStriMess5(Copy(LogCArea2Text, 6, 1)));
        end
        else if DownArea23Text='PARITY' then
        begin
          Value3 := ImpoArea6Value;
        end
        else if DownArea23Text='XONXOFF' then
        begin
          { Extract the required part of the string. }
          DownArea23Text := StriHelpGetStriHelp12(Copy(LogCArea2Text, 9, 3));
          Temp17 := DownArea23Text='ON';
        end
        else if DownArea23Text='CTSRTS' then
        begin
          DownArea23Text := StriHelpGetStriHelp12(Copy(LogCArea2Text, 8, 3));
          Temp18 := DownArea23Text='ON';
        end
        else if DownArea23Text='DTRHANG' then
        begin
          { Extract the required part of the string. }
          DownArea23Text := StriHelpGetStriHelp12(Copy(LogCArea2Text, 9, 3));
          ClosArea72Flag := DownArea23Text='ON';
          if ClosArea72 = 0 then
          begin
            ModeArea58 := 0;
          end;
        end;
      end;
    end;
    if Total<>0 then
    begin
      PbSeArea21View[PbSeArea21Value].v := Total;
    end;
    if Value <> 0 then
    begin
      ModeArea47View[PbSeArea21Value].v := Value;
    end;
    if Value2 <> 0 then
    begin
      ModeArea49View[PbSeArea21Value].v := Value2;
    end;
    if Value3 <> 32 then
    begin
      ModeArea48View[PbSeArea21Value].v := Value3;
    end;
    PbSeArea25View[PbSeArea21Value].v := Value5;
    PbSeArea24View[PbSeArea21Value].v := Value4;
    {$I-}Close(LogCArea20);
  end;
  if ImpoArea <> 0 then
  begin
    TermKeysUpdateTermKeys9('Hello '+StriMessGetStriMess29(PbSeArea351, 1)+' do you like intelligent programs', 30, 1);
  end;
end;

{$F+}
procedure ImportPBUpdateFind;
begin
  LogCArea2Text := StriHelpGetStriHelp12(PbSeArea351);
  WritArea38 := 0;
  { Locate the text in the string. }
  if Pos(StriMessGetStriMess37(#247#172'V.j'#138'm'#221#5'\', 5132, -1161937506), LogCArea2Text) <> 0 then
  begin
    WritArea38 := 1;
  end
  else if Pos(StriMessGetStriMess37(#162'k'#149#10#206#157'BN['#231, 37154, -1161940053), LogCArea2Text) <> 0 then
  begin
    WritArea38 := 2;
  end
  else if (Pos(StriMessGetStriMess37(#176'q'#209'-'#201#162#158']*'#133'?'#241#191#177, 44759, -1161950240),
  LogCArea2Text) <> 0) or (
Pos(StriMessGetStriMess37(#205#237#136'\'#245#229#213#252#243'6t'#209, 82086, -1161940549), LogCArea2Text) <> 0) then
  begin
    WritArea38 := 3;
  end
  else if Pos(StriMessGetStriMess37(#168#20#8']9'#138'8M'#185#17'j', 85795, -1161937621), LogCArea2Text) <> 0 then
  begin
    WritArea38 := 4;
  end
  else if Pos(StriMessGetStriMess37(#217#162'Do'#255'fn'#137#150'<J?'#144#179'F', 49650, -1161951061), LogCArea2Text) <>
  0 then
  begin
    WritArea38 := 5;
  end
  else if Pos(StriMessGetStriMess37(#27'V6Q{'#196#255#200#129#187'K'#26, 85025, -1161939284), LogCArea2Text) <> 0 then
  begin
    WritArea38 := 6;
  end
  else if (Pos(StriMessGetStriMess37(#26't'#26#24#215#171, 15944, -1161943627), LogCArea2Text) <> 0) and (Pos(
  StriMessGetStriMess37(#16#193'EU(',
74354, -1161944996), LogCArea2Text) <> 0) then
  begin
    WritArea38 := 7;
  end;
  if WritArea38 <> 0 then
  begin
    WriteMemory(CentreCol - 38, 6, CentreCol + 38, 13, InfoArea7, InfoArea7, 3, 1, InfoArea7 or 128, ' WOOOUUWW ');
    CostArea99 := InfoArea8;
    if WritArea38 = 7 then
    begin
      DownArea23 := 0;
    end
    else
    begin
      DownArea23Text := 'You are listed here as a programmer of ';
    end;
    case WritArea38 of
      1:
        begin
          LogCArea2Text := StriMessGetStriMess37(''''#8#190'i'#136#173'W'#142'h'#186, 39784, -1161950040);
        end;
      2:
        begin
          LogCArea2Text := StriMessGetStriMess37(#156#21'1.'#225, 69467, -1161943652);
        end;
      3:
        begin
          LogCArea2Text := StriMessGetStriMess37(#225'%'#246#135'd,'#197#210#3#8'C', 84165, -1161951168);
        end;
      4:
        begin
          LogCArea2Text := StriMessGetStriMess37(#176#248#193#175#14#0#179#137, 27804, -1161940061);
        end;
      5:
        begin
          LogCArea2Text := StriMessGetStriMess37('x'#25#173'j+I5', 82227, -1161936943);
        end;
      6:
        begin
          LogCArea2Text := StriMessGetStriMess37(#178'EP'#30#127#130'r.'#192'G'#244'|'#232#243#131#226'8'#227, 64572,
  -1161947643);
        end;
      7:
        begin
          LogCArea2Text := StriMessGetStriMess37((#26#161#179'i'#207#199'z'#211#9#150#151'c*8Mq'+
#170#158'.'#165's'#206#152'D'#246#237'b'#19'`'#140#193'L'+'NL'#15#133'6'#21')'#172#167'u'#255')'#202')'#173'}'+
'n'#201#5#153#130'{r'#165'+'#177'a%'#17#150'(}%'), 85204, -1161915933);
        end;
    end;
    ColoSeleUpdateColoSele14(5, 3, DownArea23Text+LogCArea2Text);
    ColoSeleUpdateColoSele14(5, 4, 'Hope that you will find Terminate interesting');
    GetDosUti27;
    LastKey := 0;                                                     { Check the keyboard input. }
    ColoSeleUpdateColoSele28;
  end;
end;

end.
