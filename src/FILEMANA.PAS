{ File manager / upload picker. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FileMana;
interface
uses Imports;
procedure FileManaUpdateFile(Arg10: byte);
procedure FileManaUpdateFile2(Arg10: byte);
procedure UpdateFileMana;
procedure FileManaUpdateFileMana;
procedure UpdateDelay(Arg10: TByteArray26);
procedure FileManaUpdateFileMana2;
procedure FileManaUpdateFileMana3(Arg10: string);
implementation

{ Dispatch on Arg10 and call OpenWindow, WriteColourAt. }
procedure FileManaUpdateFile(Arg10: byte);

begin
  { Save the screen for the dialogue. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 0, 0, UserArea27, '');
  case Arg10 of
    0: begin
      PbFiArea2 := ' Select files to upload ';
    end;
    1: begin
      PbFiArea2 := ' File manager ';
    end;
    2: begin
      PbFiArea2 := ' Select file ';
    end;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, UserArea26, UserArea28, 3, 0, UserArea27, PbFiArea2);
  WriteColourAt(1, 0, UserArea27, HostArea4+' Terminate Commander '+HostArea3);
  PutCellAttr(1, 0, UserArea26);
  PutCellAttr(23, 0, UserArea26);
  RunWindows4;
  DrawTermEng(0, ord(ScreenRows)-1);
  UserArea76 := UserArea26;
  WriteAt(28, ord(ScreenRows)-1-1, 'À'+RepeatChar(196, 50)+'Ù');
  WriteAt(0, 3, 'Ã'+RepeatChar(196, 78)+'´');
  for CallArea4 := 4 to ord(ScreenRows)-3 do begin
    WriteAt(28, ord(CallArea4Ch), '³');
  end;
  WriteAt(28, 3, 'Â');
  WriteAt(0, 9, 'Ã'+RepeatChar(196, 27)+'´');
  UserArea76 := UserArea28;
  WriteAt(2, 1, 'Ctrl+drive to change:');
  ColourRect(2, 1, 11, 1, ord(ModeArea37));
  WriteAt(2, 2, 'Mask:              Path:');
  PutCellAttr(5, 2, ModeArea37);
  PutCellAttr(21, 2, ModeArea37);
  WriteAt(2, 4, 'Disk size');
  WriteAt(2, 5, 'Disk free');
  if FileArea47 then begin
    FileManaUpdateFile2(Arg10);
  end;
  UpdateFileMana;
  if ScreenCols>'P' then begin                                        { Allow for the width of the current screen. }
    FileArea11 := CentreCol-39;
    FileArea12 := 1;
    FileArea13 := CentreCol+40;
    FileArea14 := ScreenRows;
  end;
  WinPickUpdateWinPick19;
end;


{ Update UserArea76, CallArea4Count and call WriteAt. }
procedure FileManaUpdateFile2(Arg10: byte);

begin
  UserArea76 := UserArea28;
  WriteAt(2, 6, 'Selected');
  WriteAt(2, 7, 'Bytes');
  WriteAt(2, 8, 'Transfer time =>');
  if Arg10=0 then begin
    WriteAt(2, 10, 'Enter Start uploading');
    ColourRect(2, 10, 6, 10, ord(ModeArea37));
  end else if Arg10=2 then begin
    WriteAt(2, 10, 'Enter to select file');
    ColourRect(2, 10, 6, 10, ord(ModeArea37));
  end;
  WriteAt(2, 11, #27#26'.\  Directory commands');
  ColourRect(3, 11, 5, 11, ord(ModeArea37));
  WriteAt(2, 12, '+-*   All  Space (Un)Tag');
  ColourRect(13, 12, 17, 13, ord(ModeArea37));
  ColourRect(3, 12, 4, 12, ord(ModeArea37));
  WriteAt(2, 13, 'TAB   Change to window');
  ColourRect(3, 13, 4, 13, ord(ModeArea37));
  WriteAt(2, 14, 'T     CPS estimate');
  WriteAt(2, 15, 'Sort  Nam/Ext/Date/Siz/No ');
  ColourRect(2, 11, 2, 15, ord(ModeArea37));
  PutCellAttr(14, 14, ModeArea37);
  WriteAt(2, 16, 'Copy');
  WriteAt(2, 17, 'Move');
  WriteAt(2, 18, 'Rename');
  WriteAt(2, 19, 'Delete');
  WriteAt(2, 20, 'Attributes');
  WriteAt(2, 21, 'Jump to DOS');
  ColourRect(2, 16, 2, 21, ord(ModeArea37));
  WriteAt(2, 22, 'Compare menu');
  PutCellAttr(13, 22, ModeArea37);
  WriteAt(2, 23, 'Make Path');
  PutCellAttr(7, 23, ModeArea37);
  CallArea4Count := 1048592;
  if ScreenRows>='"' then begin                                       { Allow for the current screen height. }
    CallArea4Count := 1572866;
  end;
  WriteAt(ord(CallArea4Ch), ord(UserArea12), 'Dir size');
  WriteAt(ord(CallArea4Ch), UserArea12Word+1, 'View');
  WriteAt(ord(CallArea4Ch), UserArea12Word+1+1, 'Edit');
  WriteAt(ord(CallArea4Ch), UserArea12Word+3, 'File Find');
  WriteAt(ord(CallArea4Ch), UserArea12Word+4, 'Windows');
  WriteAt(ord(CallArea4Ch), UserArea12Word+5, 'Disk info');
  WriteAt(ord(CallArea4Ch), UserArea12Word+6, 'Extensions');
  WriteAt(ord(CallArea4Ch), UserArea12Word+7, 'DOS command');
  PutCellAttr(CallArea4+6, ord(UserArea12), ModeArea37);
  ColourRect(ord(CallArea4Ch), UserArea12Word+1, ord(CallArea4Ch), UserArea12Word+4, ord(ModeArea37));
  ColourRect(CallArea4+1, UserArea12Word+5, CallArea4+1, UserArea12Word+7, ord(ModeArea37));
end;


{ Dispatch on FileArea37 and call ColourRect. }
procedure UpdateFileMana;

begin
  ColourRect(8, 15, 26, 15, ord(UserArea28));
  case FileArea37 of
    #1: begin
      ColourRect(8, 15, 10, 15, ord(ModeArea37));
    end;
    #2: begin
      ColourRect(12, 15, 14, 15, ord(ModeArea37));
    end;
    #3: begin
      ColourRect(16, 15, 19, 15, ord(ModeArea37));
    end;
    #4: begin
      ColourRect(21, 15, 23, 15, ord(ModeArea37));
    end;
    #5: begin
      ColourRect(25, 15, 26, 15, ord(ModeArea37));
    end;
  end;
end;


{ Call WriteAt. }
procedure FileManaUpdateFileMana;

begin
  UserArea76 := ModeArea37;
  if not FileArea39 then begin
    if FileArea47 then begin
      WriteAt(26, 13, '2');
    end;
    if FileArea40 then begin
      WriteAt(30, 5, FileArea41);
      WriteAt(77, 5, FileArea44);
    end else begin
      WriteAt(77, 5, FileArea41);
    end;
  end else begin
    if FileArea47 then begin
      WriteAt(26, 13, '1');
    end;
    if FileArea40 then begin
      WriteAt(30, 5, FileArea44);
      WriteAt(77, 5, FileArea41);
    end else begin
      WriteAt(77, 5, FileArea41);
    end;
  end;
end;


{ Update PbFiArea2, UserArea12Word, FileArea45 and call OpenWindow. }
procedure UpdateDelay(Arg10: TByteArray26);
var
  Temp: TByteArray1;  { temp }
  Temp2: TByteArray3;  { temp2 }
  Value: byte;
  Value2: byte absolute Temp2;
  Temp3: TFields absolute Temp2;

begin
  PbFiArea2 := LongStr(FileArea45);
  UserArea12Word := TermKeysGetTermKeys30(PbFiArea2, 'Warn below value', 18, WinPArea);
  if (UserArea12Word<>27) and (UserArea12Word<>65535) then begin
    FileArea45 := LeadingNumber(PbFiArea2);
  end else begin
    exit;
  end;
  PbFiArea2 := '30';
  UserArea12Word := TermKeysGetTermKeys30(PbFiArea2, 'Delay seconds', 16, WinPArea);
  if (UserArea12Word<>27) and (UserArea12Word<>65535) then begin
    Value := LeadingNumber(PbFiArea2);
  end else begin
    exit;
  end;
  { Save the screen for the dialogue. }
  OpenWindow(CentreCol-39, 1, char(CentreCol+40), ScreenRows, ProtArea10, ProtArea10, 0, 0, char(0), '');
  for CallArea4 := 2 to 25 do begin
    WriteAt(1, ord(CallArea4Ch), '³');
    WriteAt(80, ord(CallArea4Ch), '³');
  end;
  WriteAt(1, 1, WindArea14);
  WriteAt(80, 1, WindArea15);
  WriteColourAt(2, 1, ScrArea17, 'Drive  Size          Free  Current dir  Total             Free');
  repeat
    FidoArea18 := false;
    ImpoArea := false;
    HostArea10 := 0;
    UserArea76 := NodeArea11;
    for CallArea4 := 3 to 26 do begin
      WriteAt(4, CallArea4-1, chr(CallArea4+64));
      if NumFmtGetNumFmt20(ord(CallArea4Ch)) then begin
        NumFArea := CallArea4-1;
        SetNumFmt(NumFmtCallDos6, Value2);
        CallArea5 := (word(Temp3.f)+longint(word(Value2))*60)*75*NumFmtCallDos5(0);
        { Display the text with its screen attribute. }
        WriteColourAt(7, CallArea4-1, NodeArea11, 'CD-ROM  App. '+NumberField(CallArea5 div 1000000, 4)+' MB');
        getdir(ord(CallArea4Ch), PbFiArea2);
        WriteAt(29, CallArea4-1, PbFiArea2);
      end else if (Temp[CallArea4]<>0) and (FaxTablGetFaxTabl4(ord(CallArea4Ch))<>(-1)) then begin
        if FaxTablGetFaxTabl4(ord(CallArea4Ch))=1 then begin
          WriteAt(6, CallArea4-1, '>1 Giga');
          ImpoArea := true;
        end else begin
          WriteAt(8, CallArea4-1, NumberField(FaxTablGetFaxTabl4(ord(CallArea4Ch)) div 1000000, 4)+'M');
        end;
        CallArea7 := FaxTablGetFaxTabl5(ord(CallArea4Ch));
        if CallArea7<FileArea45 then begin
          UserArea76 := char(ord(NodeArea11) or 128);
          FidoArea18 := true;
        end else begin
          UserArea76 := NodeArea11;
        end;
        if pointer(CallArea7)=nil then begin
          WriteAt(20, CallArea4-1, '>1 Giga');
          HostArea10 := 1;
        end else begin
          WriteAt(13, CallArea4-1, StrUtilCopyText3(CallArea7, 14));
        end;
        UserArea76 := NodeArea11;
        getdir(ord(CallArea4Ch), PbFiArea2);                          { Save the current directory. }
        ImpoArea3 := AddBackslash(PbFiArea2)+'.';
        if FaxTablGetFaxTabl(ImpoArea3) then begin
          PbFiArea2 := ImpoArea3;
        end;
        WriteAt(29, CallArea4-1, PbFiArea2);
      end;
    end;
    CallArea5 := 0;
    CallArea6 := 0;
    for CallArea4 := 3 to 26 do begin
      if Temp[CallArea4]<>0 then begin
        CallArea7 := FaxTablGetFaxTabl4(ord(CallArea4Ch)) div 1000;
        CallArea8 := FaxTablGetFaxTabl5(ord(CallArea4Ch)) div 1000;
        inc(CallArea5, CallArea7);
        inc(CallArea6, CallArea8);
        Temp[CallArea4] := 0;
        for UserArea12Word := 3 to 26 do begin
          if (Temp[UserArea12Word]<>0) and (FaxTablGetFaxTabl5(ord(UserArea12))=CallArea8) then begin
            Temp[UserArea12Word] := 0;
          end;
        end;
      end;
    end;
    if ImpoArea then begin
      WriteAt(49, 1, '>1 Giga');
    end else begin
      WriteAt(49, 1, NumberField(CallArea5 div 1000, 5)+'M');
    end;
    if HostArea10<>0 then begin
      WriteAt(65, 1, '>1 Giga');
    end else begin
      WriteAt(65, 1, NumberField(CallArea6 div 1000, 5)+'M');
    end;
    { Allow for the current screen height. }
    if (ScreenRows>#25) and (ImpoArea or (HostArea10<>0)) then begin
      WriteColourAt(22, 26, ProtArea10, '(OS fails to report larger than 1 Giga)');
    end;
    if FidoArea18 then begin
      for CallArea4 := 1 to 3 do begin
        TermKeysUpdateTransfer(3);
      end;
    end;
    UserArea76 := ProtArea10;
    StartClock(7);
    while (word(Value)>ElapsedSecs(7)) and (not GetMouseDrv3 and not GetScreSave) do begin
      TaskEnvUpdateTaskEnv5;
    end;
    for CallArea4 := 3 to 26 do begin
      if FaxTablGetFaxTabl4(ord(CallArea4Ch))<>(-1) then begin
        Temp[CallArea4] := 1;
      end else begin
        Temp[CallArea4] := 0;
      end;
    end;
  until GetMouseDrv3 or GetScreSave;
  if GetMouseDrv then begin
    LastKey := GetMouseDrv2;                                          { Check the keyboard input. }
  end;
  WinPickUpdateWinPick20;
  CloseWindow;
end;


{ Write "Terminated" and other text. }
procedure FileManaUpdateFileMana2;
var
  Total: longint;  { total }
  Total2: longint;  { total2 }
  Total3: longint;  { total3 }

  { Write "Terminated" and other text. }
  procedure WriteSize(Arg12: TStr79);
  var
    Temp4: TStr13;  { argument to WriteSize }
    Temp5: TByteArray8;  { temp5 }
    Value3: byte;
    Temp6: TByteArray21;  { argument to FindFirst }
    Total4: longint;  { argument to StrUtilCopyText3 }
    Total5: longint;  { argument to NumberField }

  begin
    inc(Total, 1);
    { Send the next part of the output. }
    write(StdOutput, '                       '+StripBackslash(FExpand(Arg12)));
    FindFirst(Arg12+'*.*', 63, PbSeArea408);
    Total4 := 0;
    Total5 := 0;
    while (DosStatus=0) and (LastKey=0) do begin
      if ord(FileArea50) and 16<>16 then begin
        inc(Total4, NodeArea16);
        inc(Total5, 1);
      end;
      FindNext(PbSeArea408);
      if GetScreSave then begin
        LastKey := ScreSaveGetScreSave;                               { Check the keyboard input. }
        if LastKey=32 then begin
          TermKeysUpdateTermKeys18('Pausing');
          ScreSaveGetScreSave;
          LastKey := 0;
          CloseWindow;
        end;
      end;
    end;
    writeln(StdOutput, chr(13), StrUtilCopyText3(Total4, 14)+' '+NumberField(Total5, 5));
    inc(Total2, Total4);
    inc(Total3, Total5);
    FindFirst(Arg12+'*.*', 63, Temp6);                                { Start the directory search. }
    while (DosStatus=0) and (LastKey=0) do begin
      if (Temp4<>'.') and ((Temp4<>'..') and (Value3 and 16=16)) then begin
        WriteSize(Arg12+Temp4+'\');
      end;
      FindNext(Temp6);
    end;
  end;


begin
  StartClock(6);                                                      { Mark the start of the interval. }
  OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 3, 0, UserArea27,
    ' Size of directory and sub-directories (Preorder) Space=Pause ');
  Total3 := 0;
  Total2 := 0;
  Total := 0;
  WriteColourAt(0, 2, UserArea26, 'Ã'+RepeatChar(196, ord(ScreenCols)-1-1)+'´');
  WriteColourAt(11, 1, ModeArea37, 'Size Files   Path');
  WriteColourAt(30, 1, SetuArea17, ShellDirectory);
  inc(OpCrArea14, 512);
  UpdateOpCrt5(1, 1);
  UserArea76 := UserArea28;
  LastKey := 0;                                                       { Check the keyboard input. }
  WriteSize(ShellDirectory);
  UserArea76 := char(ord(ModeArea37) or 128);
  if LastKey<>0 then begin
    writeln(StdOutput, '    Terminated');
  end;
  UserArea76 := SetuArea17;
  writeln(StdOutput, #10+StrUtilCopyText3(Total2, 14)+' '+NumberField(Total3, 5)+'   ', Total2 div 1048576,
  ' mb (1048k)   ', Total2 div 1024000,
    ' mb (1024k)   ', Total2 div 1000000, ' mb (1000k)');
  writeln(StdOutput, '                       Searched ', Total, ' directories in ', ElapsedSecs(6), ' seconds');
  if FileArea21=0 then begin
    FileArea21 := 1;
  end;
  { Finish the output line. }
  writeln(StdOutput, '                       Transfer time '+PadTermEng(Total2 div FileArea21)+' with '+LongStr(
  FileArea21)+
    ' Characters Per Second');
  WinPickUpdateWinPick20;
  while not GetMouseDrv3 and not GetScreSave do begin
    ScrArea15;
    TaskEnvUpdateTaskEnv5;
  end;
  if GetScreSave then begin
    LastKey := GetWinPick10(ScreSaveGetScreSave);
  end else if GetMouseDrv then begin
    LastKey := GetMouseDrv2;                                          { Check the keyboard input. }
  end;
  LastKey := 0;
  CloseWindow;
end;


{ Write "Terminated" and other text. }
procedure FileManaUpdateFileMana3(Arg10: string);
var
  Temp7: TByteArray128;  { temp7 }
  Total6: longint;  { total6 }
  Total7: longint;  { total7 }
  Total8: longint;  { total8 }
  Temp8: TStr79;  { temp8 }
  Temp9: TFields2 absolute Temp7;

  { Write "Terminated" and other text. }
  procedure FileManaWriteSize(Arg12: TStr79);
  var
    Temp4: TStr13;  { argument to FileManaWriteSize }
    Temp5: TByteArray8;  { temp5 }
    Value3: byte;
    Temp6: TByteArray21;  { argument to FindFirst }
    Total4: longint;  { argument to StrUtilCopyText3 }
    Total5: longint;  { argument to NumberField }

  begin
    FindFirst(Arg12+'*.*', 63, Temp6);                                { Start the directory search. }
    while (DosStatus=0) and not GetScreSave do begin
      if (Temp4<>'.') and ((Temp4<>'..') and (Value3 and 16=16)) then begin
        FileManaWriteSize(Arg12+Temp4+'\');
      end;
      FindNext(Temp6);
    end;
    inc(Total6, 1);
    write(StdOutput, RepeatChar(32, 23)+StripBackslash(FExpand(Arg12)));
    Total4 := 0;
    Total5 := 0;
    FindFirst(Arg12+'*.*', 63, PbSeArea408);                          { Start the directory search. }
    while (DosStatus=0) and not GetScreSave do begin
      assign(Temp9, Arg12+FileArea51);
      SetFAttr(Temp7, 32);
      if ioresult<>0 then begin
      end;
      if ord(FileArea50) and 16<>16 then begin
        inc(Total4, NodeArea16);
        inc(Total5, 1);
        erase(Temp9);
        if ioresult<>0 then begin                                     { Check the file operation. }
        end;
      end else if (FileArea51<>'.') and ((FileArea51<>'..') and (ord(FileArea50) and 16=16)) then begin
        rmdir(Arg12+FileArea51);
        if ioresult<>0 then begin
        end;
      end;
      FindNext(PbSeArea408);
    end;
    {$I+}writeln(StdOutput, chr(13), StrUtilCopyText3(Total4, 14)+' '+NumberField(Total5, 5)); {$I-}
    inc(Total7, Total4);
    inc(Total8, Total5);
  end;


begin
  FidoArea18 := false;
  CallArea4 := 0;
  FindFirst(Arg10+'\*.*', 63, PbSeArea408);                           { Start the directory search. }
  while DosStatus=0 do begin
    if (FileArea51<>'.') and (FileArea51<>'..') then begin
      inc(CallArea4);
    end;
    FindNext(PbSeArea408);
  end;
  if CallArea4=0 then begin
    if ConfirmChoice('Remove empty directory ?', 0, 1) then begin
      rmdir(Arg10);
      NodeArea8 := ioresult;                                          { Check the file operation. }
      if NodeArea8<>0 then begin
        TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
      end;
    end;
  end else begin
    Temp8 := Arg10;
    CallArea4 := GetStrUtil12('\', Temp8);
    if CallArea4<>0 then begin
      Temp8 := copy(Temp8, CallArea4+1, 60);
    end;
    FidoArea18 := ConfirmChoice(Temp8+' has entries, kill all sub-directories ?', 0, 0);
    if FidoArea18 then begin
      FidoArea18 := ConfirmChoice('Are you sure ?', 0, 0);
    end;
    if FidoArea18 then begin
      StartClock(6);                                                  { Mark the start of the interval. }
      OpenWindow(1, 1, ScreenCols, ScreenRows, UserArea26, UserArea28, 3, 0, UserArea27,
  ' Size of directory and sub-directories (Postorder) ');
      Total8 := 0;
      Total7 := 0;
      Total6 := 0;
      WriteColourAt(0, 2, UserArea26, 'Ã'+RepeatChar(196, ord(ScreenCols)-1-1)+'´');
      WriteColourAt(11, 1, ModeArea37, 'Size Files   Path');
      WriteColourAt(30, 1, SetuArea17, ShellDirectory);
      inc(OpCrArea14, 512);
      UpdateOpCrt5(1, 1);
      UserArea76 := UserArea28;
      FileManaWriteSize(Arg10+'\');
      UserArea76 := char(ord(ModeArea37) or 128);
      if GetScreSave then begin
        {$I+}writeln(StdOutput, '    Terminated'); {$I-}
      end else begin
        rmdir(Arg10);
        NodeArea8 := ioresult;                                        { Check the file operation. }
        if NodeArea8<>0 then begin
          TermKeysUpdateTermKeys19(FormatDialogsError(NodeArea8), 1);
        end;
      end;
      UserArea76 := SetuArea17;
      {$I+}writeln(StdOutput, #10+StrUtilCopyText3(Total7, 14)+' '+NumberField(Total8, 5)+'   ', Total7 div 1048576,
  ' mb (1048k)   ',
    Total7 div 1024000, ' mb (1024k)   ', Total7 div 1000000, ' mb (1000k)'); {$I-}
      {$I+}writeln(StdOutput, '                       Killed ', Total6, ' directories in ', ElapsedSecs(6), ' seconds');
  {$I-}
      WinPickUpdateWinPick20;
      while not GetMouseDrv3 and not GetScreSave do begin
        ScrArea15;
        TaskEnvUpdateTaskEnv5;
      end;
      if GetScreSave then begin
        LastKey := GetWinPick10(ScreSaveGetScreSave);                 { Check the keyboard input. }
      end else if GetMouseDrv then begin
        LastKey := GetMouseDrv2;
      end;
      LastKey := 0;
      CloseWindow;
    end;
  end;
end;

end.
