{ Uploads and downloads. }
{$G+,A+}
unit DownUplo;
interface
uses TTypes, TermVars, Dos, TermCnst, ModemEd, SetupIntl, Dialogs, FileText, TermKeys, ClosRes9, FileTran, ClosRe10,
  DosUti23, AsynPro6, DosUti24, DosUti26, ColoSele, DosUti28, TermMain, WritRese, DosUti27, StriMess, StriHelp, OpCrt;
type
  TItems = array[0..1381] of TStr46;
  TItems2 = array[0..1082] of TStr59;
  TFields = record x: array[1..26] of Byte; v: Longint end;
  TFields2 = record x: array[1..30] of Byte; v: String end;
  TFields3 = record x: array[1..1] of Byte; v: Byte end;
  TItem = record v: Byte; x: array[1..262] of Byte end;
  TItems3 = array[0..246] of TItem;
  TItem2 = record v: Byte; x: array[1..46] of Byte end;
  TItems4 = array[0..1381] of TItem2;
  TItem3 = record v: String; x: array[1..7] of Byte end;
  TItems5 = array[0..246] of TItem3;
  TFields4 = record x: array[1..237] of Byte; v: Longint end;
  TItems6 = array[0..16249] of Pointer;
  PFields = ^TFields4;
  TItems7 = array[0..64999] of Byte;
  TFields5 = record x: array[1..249] of Byte; v: Byte end;
  PPointer = ^Pointer;
  PFields2 = ^TFields5;
  TFields6 = record x: array[1..254] of Byte; v: Word end;
  PFields3 = ^TFields6;
  TFields7 = record x: array[1..2] of Byte; v: Byte end;
  TFields8 = record x: array[1..233] of Byte; v: Longint end;
  PFields4 = ^TFields8;
var
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  WritArea41Ptr: Pointer absolute WritArea41;
  DownArea21Word: Word absolute DownArea21;
  DosStatus: Word absolute DosError;                              { DOS result code }
  WritArea38Value: Byte absolute WritArea38;
  SetuArea90Value: Byte absolute SetuArea90;
  SetuArea91Value: Byte absolute SetuArea91;
  DownArea21Value: Byte absolute DownArea21;
  DownArea37Ptr: Pointer absolute DownArea37;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DownArea51Value: Byte absolute DownArea51;
  DownArea42Value: Byte absolute DownArea42;
  LogCArea2Text: String absolute LogCArea2;
  PhonArea18Text: String absolute PhonArea18;
  DownArea23Text: String absolute DownArea23;
  WritArea43Ptr: Pointer absolute WritArea43;
  ClosArea51Value: Byte absolute ClosArea51;
  ClosArea51Ptr: Pointer absolute ClosArea51;
  ClosArea51Count: Longint absolute ClosArea51;
  DownAreaValue: Byte absolute DownArea;
  DownArea36Ptr: Pointer absolute DownArea36;
  DownArea35Count: Longint absolute DownArea35;
  SetuArea110Value: Byte absolute SetuArea110;
  SetuArea13Ptr: Pointer absolute SetuArea13;
  WritArea64Value: Byte absolute WritArea64;
  WritArea15Ptr: Pointer absolute WritArea15;
  DownArea43Value: Byte absolute DownArea43;
  LogCArea20Value: Byte absolute LogCArea20;
  WritArea21Ptr: Pointer absolute WritArea21;
  FileArea14Value: Byte absolute FileArea14;
  DownArea8Value: Byte absolute DownArea8;
  DownArea40View: TItems absolute DownArea40;
  SetuArea81View2: TItems2 absolute SetuArea81;
  SetuArea80View: TItems2 absolute SetuArea80;
  PbSeArea112View: TItems3 absolute PbSeArea112;
  DownArea40View2: TItems4 absolute DownArea40;
  ProtArea10View: TItems5 absolute ProtArea10;
  ProtArea12View: TItems3 absolute ProtArea12;
  ProtArea14View: TItems5 absolute ProtArea14;
  PbFiArea8View: TItems6 absolute PbFiArea8;
  ProtArea13View: TItems5 absolute ProtArea13;
  PbSeArea111View: TItems3 absolute PbSeArea111;
  StarArea15View: TItems7 absolute StarArea15;
  LogCArea2View: TItems7 absolute LogCArea2;
procedure SetDownload(Arg: Byte);
procedure UpdateError;
procedure DownUploUpdateError;
procedure FindDownload(Arg: Byte);
function DownUploWriteWrite(Arg: String): String;
procedure UpdateSize(Arg2: TStr80; Arg3: Longint; Arg: Longint);
procedure FindUpload(Arg: Byte);
procedure UpdateDownUplo;
procedure DownUploWriteDownload;
implementation

{$F+}
procedure SetDownload(Arg: Byte);
var
  Temp: Byte;
  Value: Byte;
  Temp2: TStr79;
  Temp3: TStr79;
  Temp4: TByteArray312;
  Temp5: TByteArray43 absolute Temp4;
  Temp6: TFields absolute Temp4;
  Temp7: TFields2 absolute Temp4;
  Temp8: TFields3 absolute Temp2;
  Temp9: TFields3 absolute Temp3;
begin
  WriteMemory(CentreCol - 38, 4, CentreCol + 38, 18, InfoArea7, InfoArea8, 3, 1, ScrArea30, ' Download manager ');
  ColoSeleUpdateColoSele22;
  ColoSeleUpdateColoSele16(2, 1, InfoArea7, 'Current download directory');
  ColoSeleUpdateColoSele14(2, 4, 'Filename:               Wildcard:               Files:     Kb:');
  ColoSeleUpdateColoSele14(2, 7, 'Move:');
  ColoSeleUpdateColoSele14(2, 9, 'To:');
  ColoSeleUpdateColoSele14(2, 11, 'Result:');
  Temp := FileArea51;
  if Temp = 0 then
  begin
    Temp := 1;
  end;
  ColoSeleUpdateColoSele16(2, 2, InfoArea8, Copy(FExpand(DownArea40View[Temp]), 1, 55));
  LastKey := 0;                                                       { Check the keyboard input. }
  WritArea41Ptr := nil;
  DownArea21Word := 0;
  FindFirst(FExpand(DownArea40View[Temp])+'*.*', 32, SearchRec(Temp5));
  while (DosStatus = 0) and (LastKey <> 27) do
  begin
    Inc(DownArea21Word);
    Inc(WritArea41, Temp6.v);
    ColoSeleUpdateColoSele14(12, 4, StriMessClearStriMess(Temp7.v, 12));
    ColoSeleUpdateColoSele14(56, 4, StriMessGetStriMess(DownArea21Word, 3));
    ColoSeleUpdateColoSele14(64, 4, StriMessGetStriMess(WritArea41 div 1024, 7));
    Value := FileTranGetArchive(Temp7.v);
    if Value <> 0 then
    begin
      Temp2 := FExpand(DownArea40View[Temp])+Temp7.v;
      Temp3 := FExpand(SetuArea81View2[Value])+Temp7.v;
      if (Temp2<>Temp3) and (SetFileText(Temp2, Temp3, WritArea38Value) = 0) then
      begin
        ColoSeleUpdateColoSele14(36, 4, StriMessClearStriMess(SetuArea80View[Value], 12));
        ColoSeleUpdateColoSele14(2, 8, StriMessClearStriMess(Copy(Temp2, 1, 60), 60));
        ColoSeleUpdateColoSele14(2, 10, StriMessClearStriMess(Copy(Temp3, 1, 60), 60));
        if Temp8.v = Temp9.v then
        begin
          Assign(ImpoArea17, Temp2);                                  { Associate the file with its DOS name. }
          Rename(ImpoArea17, Temp3);
          KeysArea22 := IOResult;
          ColoSeleUpdateColoSele14(2, 12, StriMessClearStriMess(FormatDialogsError(KeysArea22), 40));
        end
        else
        begin
          ClosArea66 := 0;
          DialArea6 := 0;
          KeysArea22 := 0;
          if DialogsGetDialogs22(Temp2, Temp3, Temp6.v, 1) <> 0 then
          begin
            Assign(ImpoArea17, Temp2);                                { Associate the file with its DOS name. }
            Erase(ImpoArea17);
            KeysArea22 := IOResult;
          end;
          ColoSeleUpdateColoSele28;
          ColoSeleUpdateColoSele14(2, 12, StriMessClearStriMess(FormatDialogsError(KeysArea22), 40));
        end;
      end
      else
      begin
        ColoSeleUpdateColoSele14(36, 4, 'Same as path');
      end;
    end
    else
    begin
      ColoSeleUpdateColoSele14(36, 4, 'Keep in path');
    end;
    FindNext(SearchRec(Temp5));                                       { Continue the directory search. }
  end;
  if Arg <> 0 then
  begin
    ColoSeleUpdateColoSele14(30, 14, ' Press any key ');
    LastKey := GetDosUti27;
  end
  else
  begin
    DosUti28UpdateDosUti28(PbSeArea52 * 10);
  end;
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure UpdateError;
begin
  if (SetuArea90Value <> 0) and (RunExternalProgram('', SetuArea90, 0, 0, 1) = 0) then
  begin
    TermKeysUpdateTermKeys8('Error running after download program', 1);
  end;
end;

{$F+}
procedure DownUploUpdateError;
begin
  if (SetuArea91Value <> 0) and (RunExternalProgram('', SetuArea91, 0, 0, 1) = 0) then
  begin
    TermKeysUpdateTermKeys8('Error running after upload program', 1);
  end;
end;

{$F+}
procedure FindDownload(Arg: Byte);
var
  Temp: Byte;
  Value: Byte;
  Value2: Byte;
begin
  Temp := DownArea21Value;
  Value := FileArea51;
  if Value = 0 then
  begin
    Value := 1;
  end;
  DownArea37Ptr := nil;
  { Start the directory search. }
  FindFirst(StriMessGetStriMess38(DownArea40View[Value])+'*.*', 32, SearchRec(ModeArea76View));
  while DosStatus = 0 do
  begin
    Inc(DownArea37, FileArea101);
    FindNext(SearchRec(ModeArea76View));
  end;
  if (PbSeArea112View[Arg].v <> 0) and (DownArea40View2[Value].v <> 0) then
  begin
    DownArea51Value := 0;
    if ChangeClosRe10(DownArea40View[Value]) = 0 then
    begin
      TermKeysUpdateTermKeys8('Could not change to download directory', 1);
    end;
  end
  else
  begin
    DownArea51 := DownArea40View[Value];
  end;
  DosUti28ReadTimeDosUti28(5);
  LogCArea2 := 0;
  { Locate the text in the string. }
  if (Pos(':', ProtArea10View[Arg].v) = 0) and (Pos('\', ProtArea10View[Arg].v) = 0) and (
DownArea42Value <> 0) then
  begin
    if Pos(':', DownArea42) = 0 then
    begin
      LogCArea2Text := PhonArea18Text+DownArea42;
    end
    else
    begin
      LogCArea2Text := DownArea42;
    end;
  end;
  DownArea23 := 0;
  if (ProtArea12View[Arg].v <> 0) and (TermKeysGetTermKeys18(DownArea23, 'Enter filename', 0) <> 0) then
  begin
  end;
  if Pos('.BAT', ProtArea10View[Arg].v) = 0 then                      { Locate the text in the string. }
  begin
    Value2 := RunExternalProgram(LogCArea2Text+ProtArea10View[Arg].v, ProtArea14View[Arg].v+' '+DownArea51+
DownArea23Text, 0, 0, 1);
  end
  else
  begin
    Value2 := RunExternalProgram(GetEnv('COMSPEC')+' /C '+LogCArea2Text+ProtArea10View[Arg].v, ' '+
ProtArea14View[Arg].v+' '+DownArea51+DownArea23Text, 0, 0, 1);
  end;
  if Value2 <> 0 then
  begin
    WritArea42 := DosUti28GetDosUti28(5) - 2;
    UpdateTransfer(2);
    WritArea43Ptr := nil;
    { Start the directory search. }
    FindFirst(StriMessGetStriMess38(DownArea40View[Value])+'*.*', 32, SearchRec(ModeArea76View));
    while DosStatus = 0 do
    begin
      Inc(WritArea43, FileArea101);
      FindNext(SearchRec(ModeArea76View));
    end;
    DownArea37 := WritArea43 - DownArea37;
    if (DownArea37<=0) or (WritArea42<=1) then
    begin
      TermKeysUpdateTermKeys8('Nothing downloaded', 1);
    end
    else
    begin
      if (ClosArea65 <> 0) and (SendArea <> 65535) then
      begin
        Inc(PFields(PbFiArea8View[SendArea])^.v, DownArea37 div 1024);
      end;
      TermKeysUpdateTermKeys7('External download complete ('+StriMessGetStriMess2(DownArea37 div 1024)+'k, cps: '+
  StriMessGetStriMess2(DownArea37 div WritArea42)+
')');
      LogCArea2 := 0;
      if ConnArea17 div 10>0 then
      begin
        LogCArea2Text := ' ('+StriMessGetStriMess(DownArea37 div WritArea42 * 100 div (ConnArea17 div 10), 3)+'%)';
      end;
      WritReseUpdateWritRese('Download  : External      Size:'+StriMessGetStriMess(DownArea37, 8)+' cps:'+
  StriMessGetStriMess(DownArea37 div WritArea42, 5)+
StriMessGetStriMess38(LogCArea2Text));
      DosUti28UpdateDosUti28(200);
      DosUti26UpdateDosUti2610;
      ColoSeleUpdateColoSele28;
    end;
    WritReseClearWritRese;
    FileArea12 := ProtArea35;
    FileTranUpdateEscape(ProtArea34);
    UpdateError;
    if FileArea51 = 0 then
    begin
      SetDownload(0);
    end;
  end;
  DownArea21Word := Temp;
end;

{$F+}
function DownUploWriteWrite(Arg: String): String;
var
  Temp10: Text;
  Num: Word;
  Num2: Word;
  Temp11: TStr79;
  Temp12: TStr79;
  Value3: Byte absolute Temp11;
  Temp13: TFields3 absolute Temp11;
  Temp14: TFields7 absolute Temp11;
  Value4: Byte absolute Temp12;
  Value5: Byte absolute Arg;
  Temp15: TItems7 absolute Arg;
begin
  DownUploWriteWrite := Arg;
  Num := Pos('!@', Arg);                                              { Locate the text in the string. }
  if Num <> 0 then
  begin
    Delete(Arg, Num, 2);
    Num2 := 0;
    while (Num + Num2 <= Value5) and (Temp15[Num + Num2] <> 32) do
    begin
      Inc(Num2);
    end;
    Temp11 := Copy(Arg, Num, Num2);
    if Value3 <> 0 then
    begin
      if (Temp13.v <> 92) and (Temp14.v <> 58) then
      begin
        Temp11 := PhonArea18Text+Temp11;
        Insert(PhonArea18Text, Arg, Num);                             { Insert the text at the requested position. }
      end;
      DownUploWriteWrite := Arg;
      Assign(Temp10, Temp11);
      Rewrite(Temp10);
      if IOResult = 0 then
      begin
        UpdateDosUti23(ClosArea51Value, WritArea15);
        PFields2(PPointer(ClosArea51Ptr)^)^.v := 1;
        PFields3(PPointer(ClosArea51Ptr)^)^.v := 0;
        AsynPro6UpdateAsynPro63(ClosArea51Ptr, @AsynPro6GetAsynPro615);
        AsynPro6UpdateAsynPro65(ClosArea51Ptr, DownArea);
        while AsynPro6GetAsynPro615(ClosArea51Ptr, Value4) <> 0 do
        begin
          WriteLn(Temp10, Temp12);                                    { Finish the output line. }
          FindFirst(Temp12, 32, SearchRec(ModeArea76View));
          if DosStatus = 0 then
          begin
            Inc(DownArea37, FileArea101);
          end;
        end;
        DosUti23UpdateDosUti232(ClosArea51Value);
        Close(Temp10);
        if IOResult = 0 then
        begin
        end;
        AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
        FileArea11 := 79;
        ClearAsynPro6(ClosArea51Ptr, DownAreaValue, FileArea11);
      end
      else
      begin
        TermKeysUpdateTermKeys8('Could not write to listfile: '+Temp11, 1);
      end;
    end;
  end;
end;

{$F+}
procedure UpdateSize(Arg2: TStr80; Arg3: Longint; Arg: Longint);
var
  Value6: Byte absolute Arg2;
  Temp16: TItems7 absolute Arg2;
begin
  if (SendArea <> 65535) and (ClosArea65 <> 0) then
  begin
    Inc(PFields4(PbFiArea8View[SendArea])^.v, Arg3 div 1024);
  end;
  if Arg>1 then
  begin
    DownArea36 := Arg3 div Arg;
  end
  else
  begin
    DownArea36Ptr := nil;
  end;
  if ConnArea17 div 10>1 then
  begin
    DownArea35Count := DownArea36 * 100 div (ConnArea17 div 10);
  end
  else
  begin
    DownArea35Count := 1;
  end;
  if DownArea35Count>999 then
  begin
    DownArea35Count := 999;
  end;
  WritArea38 := Value6;
  while (WritArea38 > 0) and not (Temp16[WritArea38] in [58, 92]) do
  begin
    Dec(WritArea38);
  end;
  Delete(Arg2, 1, WritArea38);                                        { Remove characters from the string. }
  LogCArea2Text := 'Upload    : '+StriMessClearStriMess(Arg2, 13)+' Size: '+StriMessGetStriMess2(Arg3)+', '+
  StriMessGetStriMess2(DownArea36)+' CPS, '+StriMessGetStriMess2(
DownArea35Count)+'%';
  WritReseUpdateWritRese(StriMessGetStriMess38(LogCArea2Text));
end;

{$F+}
procedure FindUpload(Arg: Byte);
var
  Temp: Byte;
begin
  DownArea37Ptr := nil;
  LogCArea2Text := DownUploWriteWrite(ProtArea13View[Arg].v);
  UpdateDosUti23(ClosArea51Value, WritArea15);
  PFields2(PPointer(ClosArea51Ptr)^)^.v := 1;
  PFields3(PPointer(ClosArea51Ptr)^)^.v := 0;
  AsynPro6UpdateAsynPro63(ClosArea51Ptr, @AsynPro6GetAsynPro615);
  AsynPro6UpdateAsynPro65(ClosArea51Ptr, DownArea);
  ClosArea72 := 0;
  while AsynPro6GetAsynPro615(ClosArea51Ptr, DownArea23) <> 0 do
  begin
    DownArea23Text := StriMessGetStriMess38(DownArea23Text);
    if (ClosArea72 = 0) and (PbSeArea111View[Arg].v <> 0) then
    begin
      DownArea51 := StriHelpGetStriHelp7(DownArea23Text);
      if ChangeClosRe10(DownArea51) = 0 then
      begin
        TermKeysUpdateTermKeys8('Could not change to upload path', 1);
      end;
      ClosArea72 := 1;
    end;
    FindFirst(DownArea23Text, 32, SearchRec(ModeArea76View));         { Start the directory search. }
    if DosStatus = 0 then
    begin
      Inc(DownArea37, FileArea101);
    end;
    if (PbSeArea111View[Arg].v <> 0) and (DownArea51=StriHelpGetStriHelp7(DownArea23Text)) and (LogCArea2 + Length(
  StriHelpGetStriHelp5(
DownArea23Text)) + 1 < 255) then
    begin
      LogCArea2Text := LogCArea2Text+' '+StriHelpGetStriHelp5(DownArea23Text);
    end
    else if LogCArea2 + DownArea23 + 1 < 255 then
    begin
      LogCArea2Text := LogCArea2Text+' '+DownArea23Text;
    end;
  end;
  DosUti23UpdateDosUti232(ClosArea51Value);
  DownArea23 := 0;
  if (StriMessGetStriMess15([58, 92], ProtArea10View[Arg].v) = 0) and (DownArea42Value <> 0) then
  begin
    if Pos(':', DownArea42) = 0 then                                  { Locate the text in the string. }
    begin
      DownArea23Text := PhonArea18Text+DownArea42;
    end
    else
    begin
      DownArea23Text := DownArea42;
    end;
  end;
  DosUti28ReadTimeDosUti28(5);
  if Pos('.BAT', ProtArea10View[Arg].v) = 0 then                      { Locate the text in the string. }
  begin
    Temp := RunExternalProgram(DownArea23Text+ProtArea10View[Arg].v, LogCArea2Text, 0, 0, 1);
  end
  else
  begin
    Temp := RunExternalProgram(GetEnv('COMSPEC')+' /C '+DownArea23Text+ProtArea10View[Arg].v, LogCArea2Text, 0, 0, 1);
  end;
  if Temp <> 0 then
  begin
    WritArea42 := DosUti28GetDosUti28(5) - 3;
    if WritArea42<=0 then
    begin
      WritArea42 := 1;
    end;
    if (DownArea37 div WritArea42<ConnArea17 div 10 * 2) and (WritArea42>2) then
    begin
      UpdateSize('External', DownArea37, WritArea42);
      UpdateTransfer(2);
      TermKeysUpdateTermKeys7('External upload complete ('+StriMessGetStriMess2(DownArea37 div 1024)+' Kb, CPS: '+
  StriMessGetStriMess2(DownArea37 div WritArea42)+
')');
      DosUti28UpdateDosUti28(200);
      DosUti26UpdateDosUti2610;
      ColoSeleUpdateColoSele28;
      FileTranUpdateEscape(ProtArea34);
    end
    else
    begin
      TermKeysUpdateTermKeys8('Nothing uploaded', 1);
    end;
    DownUploUpdateError;
  end;
end;

{$F+}
procedure UpdateDownUplo;
var
  Temp: Byte;
  {$F+}
  procedure CloseTransfer(InnerArg: TStr79);
  begin
    ColoSeleUpdateColoSele16(30, ScreenRows - 1, WritArea97, StriMessClearStriMess(LogCArea2Text, 50));
    CostArea99 := KeysArea10;
    WritArea41Ptr := nil;
    Assign(ImpoArea17, StriMessGetStriMess38(InnerArg));              { Associate the file with its DOS name. }
    Reset(ImpoArea17, 1);
    if IOResult = 0 then
    begin
      {$I+}while (Byte(Eof(ImpoArea17)) = 0) and (LastKey <> 27) do
      begin
        BlockRead(ImpoArea17, SetuArea110Value, 4096, DownArea21Word);
        for WritArea38 := 1 to DownArea21Word do
        begin
          FidoArea4 := StarArea15View[WritArea38];
          if (Temp <> 0) and (FidoArea4 in [0..8, 11, 12, 14..32]) then
          begin
            FidoArea4 := 32;
          end;
          if ProtArea16 <> 0 then
          begin
            FidoArea4 := FidoArea4 and 127;
          end;
          Inc(WritArea41);
          if WritArea41 mod 100=0 then
          begin
            if KeyReady <> 0 then
            begin
              LastKey := GetDosUti27;                                 { Check the keyboard input. }
            end;
            if LastKey = 27 then
            begin
              UpdateTransfer(3);
              TermKeysUpdateTermKeys8('Transfer aborted', 1);
              LastKey := 27;
              Close(ImpoArea17);
              Exit;
            end;
            if (ProtArea17 <> 0) and (GetWritRese(FileArea50) <> 0) and (FileArea50 = ProtArea17) then
            begin
              UpdateTransfer(3);
              TermKeysUpdateTermKeys8('Transfer aborted by remote', 1);
              LastKey := 27;                                          { Check the keyboard input. }
              Close(ImpoArea17);
              Exit;
            end;
            CostArea99 := WritArea97;
            ColoSeleUpdateColoSele18(8, ScreenRows - 1, WritArea41);
            CostArea99 := KeysArea10;
          end;
          LogCArea2Text := Chr(FidoArea4);
          if FidoArea4 = 13 then
          begin
            if ProtArea22 = 1 then
            begin
              LogCArea2 := 0;
            end
            else if ProtArea22 = 2 then
            begin
              LogCArea2Text := #13#10;
            end;
          end;
          if FidoArea4 = 10 then
          begin
            if ProtArea23 = 1 then
            begin
              LogCArea2 := 0;
            end
            else if ProtArea23 = 2 then
            begin
              LogCArea2Text := #13#10;
            end;
          end;
          if (ProtArea20 <> 0) and ((CostArea8 = 13) or (CostArea8 = 10)) then
          begin
            UpdateDosUti28(ProtArea20 * 10);
          end;
          if ProtArea19 <> 0 then
          begin
            if not (FidoArea4 in [10, 13]) then
            begin
              DownArea51Value := 0;
            end
            else if (LogCArea2Text=#13) and (DownArea51=#13#10) then
            begin
              LogCArea2Text := ' '#13;
            end
            else if (FidoArea4 = 13) and (DownArea51Value = 0) then
            begin
              DownArea51 := #13;
              FidoArea4 := 0;
            end
            else if (FidoArea4 = 10) and (DownArea51=#13) then
            begin
              DownArea51 := #13#10;
              FidoArea4 := 0;
            end;
          end;
          for SetuArea9 := 1 to LogCArea2 do
          begin
            FaxCArea26(WritArea15, LogCArea2View[SetuArea9]);
            if ProtArea18 <> 0 then
            begin
              { Send the next part of the output. }
              Write(StriMessGetStriMess12(Chr(LogCArea2View[SetuArea9]), [7]));
            end;
          end;
          if ProtArea21 <> 0 then
          begin
            UpdateDosUti28(ProtArea21 * 10);
          end;
        end;
      end;
      Close(ImpoArea17);
    end
    else
    begin
      TermKeysUpdateTermKeys8('Could not open '+InnerArg, 1);
    end;
  end;

begin
  if WritArea15<>0 then
  begin
    DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hPageUp^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    FileArea12 := ProtArea35;
    if ModemEdGetModemEd(DownArea28, ' Select upload protocol ', 1) <> 27 then
    begin
      if DownArea=0 then
      begin
        ChangeClosRes9(0);
      end;
      if (DownArea<>0) and (LastKey = 27) then                        { Check the keyboard input. }
      begin
        AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
      end
      else if (DownArea<>0) and (LastKey <> 27) then
      begin
        case DownArea28 of
          3:
            begin
              WritArea38 := DialogsGetDialogs12('ASCII transfer', 'Upload', 'Send/View', 3, 1);
              if WritArea38 = 1 then
              begin
                FileTranUpdateFileTran8(WritArea15, 0, 8, 0, '');
              end
              else if WritArea38 = 2 then
              begin
                Temp := DialogsGetDialogs11('Strip characters below ASCII 32', 0, 1);
                { Associate the file with its DOS name. }
                Assign(LogCArea20, StriMessGetStriMess38(DownArea43));
                SetTextBuf(LogCArea20, SetuArea110Value, 4096);
                WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, KeysArea10, 6, 0, HostArea15,
  ' ASCII transfer in progress, ESC to abort ');
                ClearWindow;
                ColoSeleUpdateColoSele16(1, ScreenRows - 1, WritArea97, StriMessClearStriMess(
  ' Char #        Sending file: ', 80));
                DownArea51 := #13#10;
                LastKey := 0;
                UpdateDosUti23(ClosArea51Value, WritArea15);
                PFields2(PPointer(ClosArea51Ptr)^)^.v := 1;
                PFields3(PPointer(ClosArea51Ptr)^)^.v := 0;
                AsynPro6UpdateAsynPro63(ClosArea51Ptr, @AsynPro6GetAsynPro615);
                AsynPro6UpdateAsynPro65(ClosArea51Ptr, DownArea);
                ClosArea72 := 0;
                { Check the keyboard input. }
                while (AsynPro6GetAsynPro615(ClosArea51Ptr, DownArea23) <> 0) and (LastKey <> 27) do
                begin
                  CloseTransfer(DownArea23Text);
                end;
                DosUti23UpdateDosUti232(ClosArea51Value);
                if LastKey <> 27 then
                begin
                  UpdateTransfer(2);
                end;
                ColoSeleUpdateColoSele28;
                WritArea64Value := 0;
              end;
            end;
          1..10:
            begin
              case DownArea28 of
                1:
                  begin
                    ClosArea71 := 6;
                  end;
                2:
                  begin
                    ClosArea71 := 10;
                    DosUti24UpdateDosUti249(WritArea15Ptr, 'ZAP');
                  end;
                4:
                  begin
                    ClosArea71 := 0;
                  end;
                5:
                  begin
                    ClosArea71 := 2;
                  end;
                6:
                  begin
                    ClosArea71 := 3;
                  end;
                7:
                  begin
                    ClosArea71 := 4;
                  end;
                8:
                  begin
                    ClosArea71 := 5;
                  end;
                9:
                  begin
                    ClosArea71 := 7;
                  end;
                10:
                  begin
                    ClosArea71 := 9;
                  end;
              end;
              FileTranUpdateFileTran8(WritArea15, 0, ClosArea71, 0, '');
            end;
          11..22:
            begin
              FindUpload(DownArea28);
            end;
        end;
        AsynPro6UpdateAsynPro66(ClosArea51Count, DownAreaValue, FileArea11);
      end;
    end;
  end;
end;

{$F+}
procedure DownUploWriteDownload;
var
  Temp: TByteArray1;
begin
  if WritArea15<>0 then
  begin
    DosUti26UpdateDosUti2611('TERMINAT.HLP', '^hPageDown^n');
    SetuArea13Ptr := @SetupIntlUpdateSetupIntl9;
    FileArea12 := ProtArea35;
    if ModemEdGetModemEd(DownArea28, ' Select download protocol ', 0) <> 27 then
    begin
      case DownArea28 of
        3:
          begin
            if DownArea11 <> 0 then
            begin
              TermKeysUpdateTermKeys8('Quit chatmode first', 1);
            end
            else if TermKeysGetTermKeys18(DownArea43Value, ' Enter filename to recieve in ', 0) <> 0 then
            begin
              WritArea38 := DialogsGetDialogs12('ASCII transfer', 'Download', 'Receive/view', 3, 1);
              if WritArea38 = 1 then
              begin
                FileArea14 := DownArea43;
                FileTranUpdateFileTran8(WritArea15, 1, 8, 0, '');
              end
              else if WritArea38 = 2 then
              begin
                { Associate the file with its DOS name. }
                Assign(LogCArea20, StriMessGetStriMess38(DownArea43));
                SetTextBuf(LogCArea20, SetuArea110Value, 4096);
                if TermKeysSetClose2(LogCArea20Value, StriMessGetStriMess38(DownArea43)) <> 0 then
                begin
                  WriteLn(LogCArea20, StriMessGetStriMess9('ASCII download '+ReadDateDosUti28+' '+
  DosUti28ReadTimeDosUti282, 40));
                  WriteLn(LogCArea20, ClearStriMess(WritArea104, 79)+#13#10);
                  WritArea21Ptr := nil;
                  WritArea27 := 1;
                  if DownArea26 = 0 then
                  begin
                    TermKeysUpdateTermKeys9('Press ESC to stop ASCII download', 30, 1);
                  end;
                end;
              end;
            end;
          end;
        1..10:
          begin
            if DownArea28 in [4..6] then
            begin
              if TermKeysGetTermKeys18(FileArea14Value, ' Enter filename to download ', 0) = 0 then
              begin
                Exit;
              end;
            end;
            case DownArea28 of
              1:
                begin
                  ClosArea71 := 6;
                end;
              2:
                begin
                  ClosArea71 := 10;
                end;
              4:
                begin
                  ClosArea71 := 0;
                end;
              5:
                begin
                  ClosArea71 := 2;
                end;
              6:
                begin
                  ClosArea71 := 3;
                end;
              7:
                begin
                  ClosArea71 := 4;
                end;
              8:
                begin
                  ClosArea71 := 5;
                end;
              9:
                begin
                  ClosArea71 := 7;
                end;
              10:
                begin
                  ClosArea71 := 9;
                end;
            end;
            FileTranUpdateFileTran8(WritArea15, 1, ClosArea71, 0, '');
          end;
        11..22:
          begin
            if (ProtArea12View[DownArea28].v <> 0) and (TermKeysGetTermKeys18(DownArea8Value,
  ' Enter file(s) to download ', 0)
<> 0) then
            begin
            end;
            FindDownload(DownArea28);
          end;
      end;
    end;
  end;
end;

end.
