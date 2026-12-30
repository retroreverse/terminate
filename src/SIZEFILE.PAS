{ File sizes. }
{$G+,A+}
unit SizeFile;
interface
uses TTypes, TermVars, Dos, TermCnst, Dialogs, TermKeys, DosUti22, ClosRe10, DosUti26, ColoSele, DosUti28, WritRese,
  DosUti27, TimeSlic, StriMess, OpCrt;
type
  TItems = array[0..64999] of Byte;
  TFields = record x: array[1..30] of Byte; v: String end;
  TFields2 = record x: array[1..21] of Byte; v: Byte end;
var
  LogCArea2Text: String absolute LogCArea2;
  WritArea38Value: Byte absolute WritArea38;
  WritArea38Count: Longint absolute WritArea38;
  SetuArea9Value: Byte absolute SetuArea9;
  SizeAreaValue: Byte absolute SizeArea;
  ConfigCharsView: TSet32 absolute ConfigChars;
  WritArea38Index: Integer absolute WritArea38;
  LogCAreaValue: Byte absolute LogCArea;
  StarArea6Value: Byte absolute StarArea6;
  DownArea23Text: String absolute DownArea23;
  WritArea41Ptr: Pointer absolute WritArea41;
  WritArea42Ptr: Pointer absolute WritArea42;
  SetuArea9Index: Integer absolute SetuArea9;
  ModeArea76View: TByteArray43 absolute ModeArea76;
  DosStatus: Word absolute DosError;                              { DOS result code }
  LastKey: Word absolute DosUArea15;                              { Most recent keystroke }
  ClosArea127Text: String absolute ClosArea127;
  OpCrArea14Word: Word absolute OpCrArea14;
  ClosArea143Text: String absolute ClosArea143;
procedure SizeFileUpdateFile(Arg: Byte);
procedure SizeFileUpdateFile2(Arg: Byte);
procedure UpdateSizeFile;
procedure SizeFileUpdateSizeFile;
procedure SizeFileUpdateDelay(Arg: TByteArray26);
procedure SizeFileUpdateSizeFile2;
procedure SizeFileUpdateSizeFile3(Arg: String);
implementation

{$F+}
procedure SizeFileUpdateFile(Arg: Byte);
begin
  WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 0, 0, HostArea15, '');
  case Arg of
    0:
      begin
        LogCArea2Text := ' Select files to upload ';
      end;
    1:
      begin
        LogCArea2Text := ' File manager ';
      end;
    2:
      begin
        LogCArea2Text := ' Select file ';
      end;
  end;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, CostArea20, CostArea21, 3, 0, HostArea15, LogCArea2Text);
  ColoSeleUpdateColoSele16(1, 0, HostArea15, Chr(ModeArea6)+' Terminate Commander '+Chr(ModeArea5));
  ColoSeleUpdateColoSele9(1, 0, CostArea20);
  ColoSeleUpdateColoSele9(23, 0, CostArea20);
  ColoSeleUpdateColoSele22;
  WritReseUpdateWritRese18(0, ScreenRows - 1);
  CostArea99 := CostArea20;
  ColoSeleUpdateColoSele14(28, ScreenRows - 2, #192+ClearStriMess(196, 50)+#217);
  ColoSeleUpdateColoSele14(0, 3, #195+ClearStriMess(196, 78)+#180);
  for WritArea38 := 4 to ScreenRows - 3 do                            { Allow for the current screen height. }
  begin
    ColoSeleUpdateColoSele14(28, WritArea38Value, #179);
  end;
  ColoSeleUpdateColoSele14(28, 3, #194);
  ColoSeleUpdateColoSele14(0, 9, #195+ClearStriMess(196, 27)+#180);
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 1, 'Ctrl+drive to change:');
  ColoSeleUpdateColoSele10(2, 1, 11, 1, ModeArea44);
  ColoSeleUpdateColoSele14(2, 2, 'Mask:              Path:');
  ColoSeleUpdateColoSele9(5, 2, ModeArea44);
  ColoSeleUpdateColoSele9(21, 2, ModeArea44);
  ColoSeleUpdateColoSele14(2, 4, 'Disk size');
  ColoSeleUpdateColoSele14(2, 5, 'Disk free');
  if ClosArea132 <> 0 then
  begin
    SizeFileUpdateFile2(Arg);
  end;
  UpdateSizeFile;
end;

{$F+}
procedure SizeFileUpdateFile2(Arg: Byte);
begin
  CostArea99 := CostArea21;
  ColoSeleUpdateColoSele14(2, 6, 'Selected');
  ColoSeleUpdateColoSele14(2, 7, 'Bytes');
  ColoSeleUpdateColoSele14(2, 8, 'Transfer time =>');
  if Arg = 0 then
  begin
    ColoSeleUpdateColoSele14(2, 10, 'Enter Start uploading');
    ColoSeleUpdateColoSele10(2, 10, 6, 10, ModeArea44);
  end
  else if Arg = 2 then
  begin
    ColoSeleUpdateColoSele14(2, 10, 'Enter to select file');
    ColoSeleUpdateColoSele10(2, 10, 6, 10, ModeArea44);
  end;
  ColoSeleUpdateColoSele14(2, 11, #27#26'.\  Directory commands');
  ColoSeleUpdateColoSele10(3, 11, 5, 11, ModeArea44);
  ColoSeleUpdateColoSele14(2, 12, '+-*   All  Space (Un)Tag');
  ColoSeleUpdateColoSele10(13, 12, 17, 13, ModeArea44);
  ColoSeleUpdateColoSele10(3, 12, 4, 12, ModeArea44);
  ColoSeleUpdateColoSele14(2, 13, 'TAB   Change to window');
  ColoSeleUpdateColoSele10(3, 13, 4, 13, ModeArea44);
  ColoSeleUpdateColoSele14(2, 14, 'T     CPS estimate');
  ColoSeleUpdateColoSele14(2, 15, 'Sort  Nam/Ext/Date/Siz/No ');
  ColoSeleUpdateColoSele10(2, 11, 2, 15, ModeArea44);
  ColoSeleUpdateColoSele9(14, 14, ModeArea44);
  ColoSeleUpdateColoSele14(2, 16, 'Copy');
  ColoSeleUpdateColoSele14(2, 17, 'Move');
  ColoSeleUpdateColoSele14(2, 18, 'Rename');
  ColoSeleUpdateColoSele14(2, 19, 'Delete');
  ColoSeleUpdateColoSele14(2, 20, 'Attributes');
  ColoSeleUpdateColoSele14(2, 21, 'Jump to DOS');
  ColoSeleUpdateColoSele10(2, 16, 2, 21, ModeArea44);
  ColoSeleUpdateColoSele14(2, 22, 'Compare menu');
  ColoSeleUpdateColoSele9(13, 22, ModeArea44);
  ColoSeleUpdateColoSele14(2, 23, 'Make Path');
  ColoSeleUpdateColoSele9(7, 23, ModeArea44);
  WritArea38Count := 1048592;
  if ScreenRows >= 34 then                                            { Allow for the current screen height. }
  begin
    WritArea38Count := 1572866;
  end;
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9Value, 'Dir size');
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9 + 1, 'View');
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9 + 2, 'Edit');
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9 + 3, 'File Find');
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9 + 4, 'Windows');
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9 + 5, 'Disk info');
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9 + 6, 'Extensions');
  ColoSeleUpdateColoSele14(WritArea38Value, SetuArea9 + 7, 'DOS command');
  ColoSeleUpdateColoSele9(WritArea38 + 6, SetuArea9Value, ModeArea44);
  ColoSeleUpdateColoSele10(WritArea38Value, SetuArea9 + 1, WritArea38Value, SetuArea9 + 4, ModeArea44);
  ColoSeleUpdateColoSele10(WritArea38 + 1, SetuArea9 + 5, WritArea38 + 1, SetuArea9 + 7, ModeArea44);
end;

{$F+}
procedure UpdateSizeFile;
begin
  ColoSeleUpdateColoSele10(8, 15, 26, 15, CostArea21);
  case ClosArea123 of
    1:
      begin
        ColoSeleUpdateColoSele10(8, 15, 10, 15, ModeArea44);
      end;
    2:
      begin
        ColoSeleUpdateColoSele10(12, 15, 14, 15, ModeArea44);
      end;
    3:
      begin
        ColoSeleUpdateColoSele10(16, 15, 19, 15, ModeArea44);
      end;
    4:
      begin
        ColoSeleUpdateColoSele10(21, 15, 23, 15, ModeArea44);
      end;
    5:
      begin
        ColoSeleUpdateColoSele10(25, 15, 26, 15, ModeArea44);
      end;
  end;
end;

{$F+}
procedure SizeFileUpdateSizeFile;
begin
  CostArea99 := ModeArea44;
  if ClosArea125 = 0 then
  begin
    if ClosArea132 <> 0 then
    begin
      ColoSeleUpdateColoSele14(26, 13, '2');
    end;
    if ClosArea126 <> 0 then
    begin
      ColoSeleUpdateColoSele14(30, 5, Chr(ClosArea128));
      ColoSeleUpdateColoSele14(77, 5, Chr(SizeAreaValue));
    end
    else
    begin
      ColoSeleUpdateColoSele14(77, 5, Chr(ClosArea128));
    end;
  end
  else
  begin
    if ClosArea132 <> 0 then
    begin
      ColoSeleUpdateColoSele14(26, 13, '1');
    end;
    if ClosArea126 <> 0 then
    begin
      ColoSeleUpdateColoSele14(30, 5, Chr(SizeAreaValue));
      ColoSeleUpdateColoSele14(77, 5, Chr(ClosArea128));
    end
    else
    begin
      ColoSeleUpdateColoSele14(77, 5, Chr(ClosArea128));
    end;
  end;
end;

{$F+}
procedure SizeFileUpdateDelay(Arg: TByteArray26);
var
  Temp: TByteArray1;
  Dispatch6: TByteArray1;
  Value: Byte;
  Value2: Byte;
  Value3: Byte;
  Temp2: TItems absolute Temp;
begin
  LogCArea2Text := StriMessGetStriMess2(SizeArea2);
  SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Warn below value', 18, ConfigCharsView);
  if (SetuArea9 <> 27) and (SetuArea9 <> 65535) then
  begin
    SizeArea2 := StriMessGetStriMess5(LogCArea2Text);
  end
  else
  begin
    Exit;
  end;
  LogCArea2Text := '30';
  SetuArea9 := TermKeysGetTermKeys17(LogCArea2, 'Delay seconds', 16, ConfigCharsView);
  if (SetuArea9 <> 27) and (SetuArea9 <> 65535) then
  begin
    Value3 := Word(StriMessGetStriMess5(LogCArea2Text));
  end
  else
  begin
    Exit;
  end;
  WriteMemory(CentreCol - 39, 1, CentreCol + 40, ScreenRows, InfoArea7, InfoArea7, 0, 0, 0, '');
  for WritArea38Index := 2 to 25 do
  begin
    ColoSeleUpdateColoSele14(1, WritArea38Value, #179);
    ColoSeleUpdateColoSele14(80, WritArea38Value, #179);
  end;
  ColoSeleUpdateColoSele14(1, 1, Chr(ColoArea15));
  ColoSeleUpdateColoSele14(80, 1, Chr(ColoArea16));
  ColoSeleUpdateColoSele16(2, 1, ScrArea30, 'Drive  Size          Free  Current dir  Total             Free');
  repeat
    ClosArea72 := 0;
    ImpoArea := 0;
    LogCAreaValue := 0;
    CostArea99 := InfoArea8;
    for WritArea38Index := 3 to 26 do
    begin
      ColoSeleUpdateColoSele14(4, WritArea38 - 1, Chr(WritArea38 + 64));
      if DosUti22GetDosUti224(WritArea38Value) <> 0 then
      begin
        StarArea6Value := WritArea38 - 1;
        UpdateDosUti22(DosUti22ClearDosUti223, Value2);
        WritArea41 := (Value + Longint(Value2) * 60) * 75 * DosUti22ClearDosUti222(0);
        ColoSeleUpdateColoSele16(7, WritArea38 - 1, InfoArea8, 'CD-ROM  App. '+StriMessGetStriMess(WritArea41 div 1000000,
  4)+' MB');
        GetDir(WritArea38Value, LogCArea2Text);                       { Save the current directory. }
        ColoSeleUpdateColoSele14(29, WritArea38 - 1, LogCArea2Text);
      end
      else if (Temp2[WritArea38] <> 0) and (ClosRe10GetClosRe103(WritArea38Value)<>-1) then
      begin
        if ClosRe10GetClosRe103(WritArea38Value)=1 then
        begin
          ColoSeleUpdateColoSele14(6, WritArea38 - 1, '>1 Giga');
          ImpoArea := 1;
        end
        else
        begin
          ColoSeleUpdateColoSele14(8, WritArea38 - 1, StriMessGetStriMess(ClosRe10GetClosRe103(WritArea38Value) div
  1000000, 4)+'M');
        end;
        WritArea43 := ClosRe10GetClosRe104(WritArea38Value);
        if WritArea43<SizeArea2 then
        begin
          CostArea99 := InfoArea8 or 128;
          ClosArea72 := 1;
        end
        else
        begin
          CostArea99 := InfoArea8;
        end;
        if WritArea43=0 then
        begin
          ColoSeleUpdateColoSele14(20, WritArea38 - 1, '>1 Giga');
          LogCAreaValue := 1;
        end
        else
        begin
          ColoSeleUpdateColoSele14(13, WritArea38 - 1, StriMessGetStriMess11(WritArea43, 14));
        end;
        CostArea99 := InfoArea8;
        GetDir(WritArea38Value, LogCArea2Text);                       { Save the current directory. }
        DownArea23Text := StriMessGetStriMess23(LogCArea2Text)+'.';
        if GetClosRe10(DownArea23Text) <> 0 then
        begin
          LogCArea2Text := DownArea23Text;
        end;
        ColoSeleUpdateColoSele14(29, WritArea38 - 1, LogCArea2Text);
      end;
    end;
    WritArea41Ptr := nil;
    WritArea42Ptr := nil;
    for WritArea38Index := 3 to 26 do
    begin
      if Temp2[WritArea38] <> 0 then
      begin
        WritArea43 := ClosRe10GetClosRe103(WritArea38Value);
        WritArea44 := ClosRe10GetClosRe104(WritArea38Value);
        Inc(WritArea41, WritArea43);
        Inc(WritArea42, WritArea44);
        Temp2[WritArea38] := 0;
        for SetuArea9Index := 3 to 26 do
        begin
          if (Temp2[SetuArea9] <> 0) and (ClosRe10GetClosRe104(SetuArea9Value)=WritArea44) then
          begin
            Temp2[SetuArea9] := 0;
          end;
        end;
      end;
    end;
    if ImpoArea <> 0 then
    begin
      ColoSeleUpdateColoSele14(49, 1, '>1 Giga');
    end
    else
    begin
      ColoSeleUpdateColoSele14(49, 1, StriMessGetStriMess(WritArea41 div 1000000, 5)+'M');
    end;
    if LogCAreaValue <> 0 then
    begin
      ColoSeleUpdateColoSele14(65, 1, '>1 Giga');
    end
    else
    begin
      ColoSeleUpdateColoSele14(65, 1, StriMessGetStriMess11(WritArea42, 14));
    end;
    { Allow for the current screen height. }
    if (ScreenRows > 25) and ((ImpoArea <> 0) or (LogCAreaValue <> 0)) then
    begin
      ColoSeleUpdateColoSele16(22, 26, InfoArea7, '(OS fails to report larger than 1 Giga)');
    end;
    if ClosArea72 <> 0 then
    begin
      for WritArea38Index := 1 to 3 do
      begin
        UpdateTransfer(3);
      end;
    end;
    CostArea99 := InfoArea7;
    DosUti28ReadTimeDosUti28(7);
    while (Value3>DosUti28GetDosUti28(7)) and (KeyReady = 0) do
    begin
      TimeSlicUpdateTimeSlic;
    end;
    for WritArea38Index := 3 to 26 do
    begin
      if ClosRe10GetClosRe103(WritArea38Value)<>-1 then
      begin
        Temp2[WritArea38] := 1;
      end
      else
      begin
        Temp2[WritArea38] := 0;
      end;
    end;
  until KeyReady <> 0;
  DosUti26UpdateDosUti2610;
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure SizeFileUpdateSizeFile2;
var
  Total: Longint;
  Total2: Longint;
  Total3: Longint;
  vCp: Pointer absolute Total3;
  Addr: Pointer absolute Total2;
  Addr2: Pointer absolute Total;
  {$F+}
  procedure SizeFileWriteSize(InnerArg: TStr79);
  var
    Temp3: TByteArray44;
    Total4: Longint;
    Total5: Longint;
    Addr3: Pointer absolute Total4;
    Addr4: Pointer absolute Total5;
    Temp4: TByteArray43 absolute Temp3;
    Temp5: TFields absolute Temp3;
    Temp6: TFields2 absolute Temp3;
  begin
    Inc(Total);
    { Send the next part of the output. }
    Write('                       '+StriMessGetStriMess24(FExpand(InnerArg)));
    FindFirst(InnerArg+'*.*', 63, SearchRec(ModeArea76View));
    Addr3 := nil;
    Addr4 := nil;
    while (DosStatus = 0) and (LastKey = 0) do
    begin
      if SizeArea3 and 16 <> 16 then
      begin
        Inc(Total4, FileArea101);
        Inc(Total5);
      end;
      FindNext(SearchRec(ModeArea76View));                            { Continue the directory search. }
      if KeyReady <> 0 then
      begin
        LastKey := GetDosUti27;
        if LastKey = 32 then
        begin
          TermKeysUpdateTermKeys7('Pausing');
          GetDosUti27;
          LastKey := 0;
          ColoSeleUpdateColoSele28;
        end;
      end;
    end;
    { Finish the output line. }
    WriteLn(#13, StriMessGetStriMess11(Total4, 14)+' '+StriMessGetStriMess(Total5, 5));
    Inc(Total2, Total4);
    Inc(Total3, Total5);
    FindFirst(InnerArg+'*.*', 63, SearchRec(Temp4));
    while (DosStatus = 0) and (LastKey = 0) do
    begin
      if (Temp5.v<>'.') and (Temp5.v<>'..') and (Temp6.v and 16 = 16) then
      begin
        SizeFileWriteSize(InnerArg+Temp5.v+'\');
      end;
      FindNext(SearchRec(Temp4));                                     { Continue the directory search. }
    end;
  end;

begin
  DosUti28ReadTimeDosUti28(6);
  WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 3, 0, HostArea15,
  ' Size of directory and sub-directories (Preorder) Space=Pause ');
  vCp := nil;
  Addr := nil;
  Addr2 := nil;
  ColoSeleUpdateColoSele16(0, 2, CostArea20, #195+ClearStriMess(196, ScreenCols - 2)+#180);
  ColoSeleUpdateColoSele16(11, 1, ModeArea44, 'Size Files   Path');
  ColoSeleUpdateColoSele16(30, 1, CostArea22, ClosArea127Text);
  Inc(OpCrArea14Word, 512);
  MoveCursor(1, 1);                                                   { Position the cursor in the window. }
  CostArea99 := CostArea21;
  LastKey := 0;
  SizeFileWriteSize(ClosArea127Text);
  CostArea99 := ModeArea44 or 128;
  if LastKey <> 0 then
  begin
    WriteLn('    Terminated');
  end;
  CostArea99 := CostArea22;
  { Finish the output line. }
  WriteLn(#10+StriMessGetStriMess11(Total2, 14)+' '+StriMessGetStriMess(Total3, 5)+'   ', Total2 div 1048576,
  ' mb (1048k)   ', Total2 div 1024000,
' mb (1024k)   ', Total2 div 1000000, ' mb (1000k)');
  WriteLn('                       Searched ', Total, ' directories in ', DosUti28GetDosUti28(6), ' seconds');
  if ClosArea76 = 0 then
  begin
    ClosArea76 := 1;
  end;
  WriteLn('                       Transfer time '+WritReseGetWritRese(Total2 div ClosArea76)+' with '+
  StriMessGetStriMess2(ClosArea76)+
' Characters Per Second');
  DosUti26UpdateDosUti2610;
  LastKey := GetDosUti27;                                             { Check the keyboard input. }
  ColoSeleUpdateColoSele28;
end;

{$F+}
procedure SizeFileUpdateSizeFile3(Arg: String);
var
  Temp7: TFile;
  Total6: Longint;
  Total7: Longint;
  Total8: Longint;
  Temp8: TStr79;
  Addr5: Pointer absolute Total8;
  Addr6: Pointer absolute Total7;
  Addr7: Pointer absolute Total6;
  {$F+}
  procedure SizeFileWriteSize2(InnerArg: TStr79);
  var
    Temp3: TByteArray44;
    Total4: Longint;
    Total5: Longint;
    Temp4: TByteArray43 absolute Temp3;
    Temp5: TFields absolute Temp3;
    Temp6: TFields2 absolute Temp3;
    Addr3: Pointer absolute Total4;
    Addr4: Pointer absolute Total5;
  begin
    FindFirst(InnerArg+'*.*', 63, SearchRec(Temp4));                  { Start the directory search. }
    while (DosStatus = 0) and (KeyReady = 0) do
    begin
      if (Temp5.v<>'.') and (Temp5.v<>'..') and (Temp6.v and 16 = 16) then
      begin
        SizeFileWriteSize2(InnerArg+Temp5.v+'\');
      end;
      FindNext(SearchRec(Temp4));
    end;
    Inc(Total6);
    { Send the next part of the output. }
    Write(ClearStriMess(32, 23)+StriMessGetStriMess24(FExpand(InnerArg)));
    Addr3 := nil;
    Addr4 := nil;
    FindFirst(InnerArg+'*.*', 63, SearchRec(ModeArea76View));
    while (DosStatus = 0) and (KeyReady = 0) do
    begin
      Assign(Temp7, InnerArg+ClosArea143Text);
      SetFAttr(Temp7, 32);
      if IOResult <> 0 then
      begin
      end;
      if SizeArea3 and 16 <> 16 then
      begin
        Inc(Total4, FileArea101);
        Inc(Total5);
        Erase(Temp7);                                                 { Remove the file from disk. }
        if IOResult <> 0 then
        begin
        end;
      end
      else if (ClosArea143Text<>'.') and (ClosArea143Text<>'..') and (SizeArea3 and 16 = 16) then
      begin
        RmDir(InnerArg+ClosArea143Text);
        if IOResult <> 0 then
        begin
        end;
      end;
      FindNext(SearchRec(ModeArea76View));                            { Continue the directory search. }
    end;
    {$I+}WriteLn(#13, StriMessGetStriMess11(Total4, 14)+' '+StriMessGetStriMess(Total5, 5));
    Inc(Total7, Total4);
    Inc(Total8, Total5);
  end;

begin
  ClosArea72 := 0;
  WritArea38 := 0;
  FindFirst(Arg+'\*.*', 63, SearchRec(ModeArea76View));               { Start the directory search. }
  while DosStatus = 0 do
  begin
    if (ClosArea143Text<>'.') and (ClosArea143Text<>'..') then
    begin
      Inc(WritArea38);
    end;
    FindNext(SearchRec(ModeArea76View));
  end;
  if WritArea38 = 0 then
  begin
    if DialogsGetDialogs11('Remove empty directory ?', 0, 1) <> 0 then
    begin
      {$I-}RmDir(Arg);
      KeysArea22 := IOResult;                                         { Check the file operation. }
      if KeysArea22 <> 0 then
      begin
        TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
      end;
    end;
  end
  else
  begin
    Temp8 := Arg;
    WritArea38 := StriMessGetStriMess34('\', Temp8);
    if WritArea38 <> 0 then
    begin
      Temp8 := Copy(Temp8, WritArea38 + 1, 60);                       { Extract the required part of the string. }
    end;
    ClosArea72 := DialogsGetDialogs11(Temp8+' has entries, kill all sub-directories ?', 0, 0);
    if ClosArea72 <> 0 then
    begin
      ClosArea72 := DialogsGetDialogs11('Are you sure ?', 0, 0);
    end;
    if ClosArea72 <> 0 then
    begin
      DosUti28ReadTimeDosUti28(6);
      WriteMemory(1, 1, ScreenCols, ScreenRows, CostArea20, CostArea21, 3, 0, HostArea15,
  ' Size of directory and sub-directories (Postorder) ');
      Addr5 := nil;
      Addr6 := nil;
      Addr7 := nil;
      ColoSeleUpdateColoSele16(0, 2, CostArea20, #195+ClearStriMess(196, ScreenCols - 2)+#180);
      ColoSeleUpdateColoSele16(11, 1, ModeArea44, 'Size Files   Path');
      ColoSeleUpdateColoSele16(30, 1, CostArea22, ClosArea127Text);
      Inc(OpCrArea14Word, 512);
      MoveCursor(1, 1);                                               { Position the cursor in the window. }
      CostArea99 := CostArea21;
      SizeFileWriteSize2(Arg+'\');
      CostArea99 := ModeArea44 or 128;
      if KeyReady <> 0 then
      begin
        {$I+}WriteLn('    Terminated');
      end
      else
      begin
        {$I-}RmDir(Arg);
        KeysArea22 := IOResult;                                       { Check the file operation. }
        if KeysArea22 <> 0 then
        begin
          TermKeysUpdateTermKeys8(FormatDialogsError(KeysArea22), 1);
        end;
      end;
      CostArea99 := CostArea22;
      {$I+}WriteLn(#10+StriMessGetStriMess11(Total7, 14)+' '+StriMessGetStriMess(Total8, 5)+'   ', Total7 div 1048576,
  ' mb (1048k)   ', Total7 div
1024000, ' mb (1024k)   ', Total7 div 1000000, ' mb (1000k)');
      WriteLn('                       Killed ', Total6, ' directories in ', DosUti28GetDosUti28(6), ' seconds');
      DosUti26UpdateDosUti2610;
      LastKey := GetDosUti27;                                         { Check the keyboard input. }
      ColoSeleUpdateColoSele28;
    end;
  end;
end;

end.
