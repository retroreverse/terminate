{ File manager / upload picker. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileMana;
interface
uses TTypes;
procedure FileManaUpdateFile(Arg: byte);
procedure FileManaUpdateFile2(Arg: byte);
procedure FileManaUpdate;
procedure FileManaUpdate2;
procedure UpdateDelay(Arg: TByteArray26);
procedure FileManaUpdate3;
procedure FileManaUpdate4(Arg: string);
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, TermUtil, TermEng, NumFmt, FileUtil, WinPick, KeyInput, TaskEnv, Windows,
  MenuFmt, StrUtil, OpCrt;
var
  ConfBufView: ZSet absolute ConfBuf;
  LastKey: word absolute WinPFlag9;                               { Most recent keystroke }
  FileFlag24View: TStr60 absolute FileFlag24;
  CallNumValue: byte absolute CallNum;
  CallNumCount: longint absolute CallNum;
  SetuNum4Value: byte absolute SetuNum4;
  ImpoFlag8Text: string absolute ImpoFlag8;
  UIFlag41Text: string absolute UIFlag41;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag28Text: string absolute FidoFlag28;
  StarFlag29Word: word absolute StarFlag29;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Save the screen for the dialogue. }
procedure FileManaUpdateFile(Arg: byte);
begin
  OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 0, 0, HostFlag27, '');
  case Arg of
    0: begin
      ImpoFlag8Text := ' Select files to upload ';
    end;
    1: begin
      ImpoFlag8Text := ' File manager ';
    end;
    2: begin
      ImpoFlag8Text := ' Select file ';
    end;
  end;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, ConfFlag30, UserFlag9, 3, 0, HostFlag27, ImpoFlag8Text);
  WriteColourAt(1, 0, HostFlag27, chr(HelpFlag3)+' Terminate Commander '+chr(HelpFlag2));
  PutCellAttr(1, 0, ConfFlag30);
  PutCellAttr(23, 0, ConfFlag30);
  RunWindows4;
  DrawTermEng(0, ScreenRows - 1);
  UserFlag50 := ConfFlag30;
  WriteAt(28, ScreenRows - 2, 'À'+RepeatChar(196, 50)+'Ù');
  WriteAt(0, 3, 'Ã'+RepeatChar(196, 78)+'´');
  for CallNum := 4 to word(ScreenRows) - 3 do begin
    WriteAt(28, CallNumValue, '³');
  end;
  WriteAt(28, 3, 'Â');
  WriteAt(0, 9, 'Ã'+RepeatChar(196, 27)+'´');
  UserFlag50 := UserFlag9;
  WriteAt(2, 1, 'Ctrl+drive to change:');
  ColourRect(2, 1, 11, 1, FileFlag14);
  WriteAt(2, 2, 'Mask:              Path:');
  PutCellAttr(5, 2, FileFlag14);
  PutCellAttr(21, 2, FileFlag14);
  WriteAt(2, 4, 'Disk size');
  WriteAt(2, 5, 'Disk free');
  if FileFlag28<>0 then begin
    FileManaUpdateFile2(Arg);
  end;
  FileManaUpdate;
end;
{ Allow for the current screen height. }
procedure FileManaUpdateFile2(Arg: byte);
begin
  UserFlag50 := UserFlag9;
  WriteAt(2, 6, 'Selected');
  WriteAt(2, 7, 'Bytes');
  WriteAt(2, 8, 'Transfer time =>');
  if Arg=0 then begin
    WriteAt(2, 10, 'Enter Start uploading');
    ColourRect(2, 10, 6, 10, FileFlag14);
  end else begin
    if Arg=2 then begin
      WriteAt(2, 10, 'Enter to select file');
      ColourRect(2, 10, 6, 10, FileFlag14);
    end;
  end;
  WriteAt(2, 11, #27#26'.\  Directory commands');
  ColourRect(3, 11, 5, 11, FileFlag14);
  WriteAt(2, 12, '+-*   All  Space (Un)Tag');
  ColourRect(13, 12, 17, 13, FileFlag14);
  ColourRect(3, 12, 4, 12, FileFlag14);
  WriteAt(2, 13, 'TAB   Change to window');
  ColourRect(3, 13, 4, 13, FileFlag14);
  WriteAt(2, 14, 'T     CPS estimate');
  WriteAt(2, 15, 'Sort  Nam/Ext/Date/Siz/No ');
  ColourRect(2, 11, 2, 15, FileFlag14);
  PutCellAttr(14, 14, FileFlag14);
  WriteAt(2, 16, 'Copy');
  WriteAt(2, 17, 'Move');
  WriteAt(2, 18, 'Rename');
  WriteAt(2, 19, 'Delete');
  WriteAt(2, 20, 'Attributes');
  WriteAt(2, 21, 'Jump to DOS');
  ColourRect(2, 16, 2, 21, FileFlag14);
  WriteAt(2, 22, 'Compare menu');
  PutCellAttr(13, 22, FileFlag14);
  if StarFlag27=0 then begin
    WriteAt(2, 23, 'Send name');
    PutCellAttr(7, 23, FileFlag14);
  end;
  CallNumCount := 1048592;
  if ScreenRows>=34 then begin
    CallNumCount := 1572866;
  end;
  WriteAt(CallNumValue, SetuNum4Value, 'Dir size');
  WriteAt(CallNumValue, SetuNum4 + 1, 'View');
  WriteAt(CallNumValue, SetuNum4 + 2, 'Edit');
  WriteAt(CallNumValue, SetuNum4 + 3, 'File Find');
  WriteAt(CallNumValue, SetuNum4 + 4, 'Windows');
  WriteAt(CallNumValue, SetuNum4 + 5, 'Disk info');
  WriteAt(CallNumValue, SetuNum4 + 6, 'Extensions');
  WriteAt(CallNumValue, SetuNum4 + 7, 'DOS command');
  PutCellAttr(CallNum + 6, SetuNum4Value, FileFlag14);
  ColourRect(CallNumValue, SetuNum4 + 1, CallNumValue, SetuNum4 + 4, FileFlag14);
  ColourRect(CallNum + 1, SetuNum4 + 5, CallNum + 1, SetuNum4 + 7, FileFlag14);
end;
{ File mana update. }
procedure FileManaUpdate;
begin
  ColourRect(8, 15, 26, 15, UserFlag9);
  case FileFlag20 of
    1: begin
      ColourRect(8, 15, 10, 15, FileFlag14);
    end;
    2: begin
      ColourRect(12, 15, 14, 15, FileFlag14);
    end;
    3: begin
      ColourRect(16, 15, 19, 15, FileFlag14);
    end;
    4: begin
      ColourRect(21, 15, 23, 15, FileFlag14);
    end;
    5: begin
      ColourRect(25, 15, 26, 15, FileFlag14);
    end;
  end;
end;
{ Write the text in the active window. }
procedure FileManaUpdate2;
begin
  UserFlag50 := FileFlag14;
  if FileFlag22=0 then begin
    if FileFlag28<>0 then begin
      WriteAt(26, 13, '2');
    end;
    if FileFlag23<>0 then begin
      WriteAt(30, 5, chr(FileFlag25));
      WriteAt(77, 5, chr(FileFlag27));
    end else begin
      WriteAt(77, 5, chr(FileFlag25));
    end;
  end else begin
    if FileFlag28<>0 then begin
      WriteAt(26, 13, '1');
    end;
    if FileFlag23<>0 then begin
      WriteAt(30, 5, chr(FileFlag27));
      WriteAt(77, 5, chr(FileFlag25));
    end else begin
      WriteAt(77, 5, chr(FileFlag25));
    end;
  end;
end;
{ Save the screen for the dialogue. }
procedure UpdateDelay(Arg: TByteArray26);
var
  Val: byte;
  Buf194: array[0..1] of byte absolute Val;
  Buf195: byte;
  Val2: byte;
  Val3: byte absolute Val2;
  Val4: byte;
  Val5: byte absolute Val4;
  Val6: byte;
  Val7: byte absolute Val6;
begin
  ImpoFlag8Text := LongStr(FileTotal);
  SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Warn below value', 18, ConfBufView);
  if (SetuNum4<>27) and (SetuNum4<>65535) then begin
    FileTotal := LeadingNumber(ImpoFlag8Text);
  end else begin
    exit;
  end;
  ImpoFlag8Text := '30';
  SetuNum4 := ShowTermUtil2(ImpoFlag8Text, 'Delay seconds', 16, ConfBufView);
  if (SetuNum4<>27) and (SetuNum4<>65535) then begin
    Val7 := word(LeadingNumber(ImpoFlag8Text));
  end else begin
    exit;
  end;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, TranFlag4, TranFlag4, 0, 0, TranFlag5, '');
  for CallNum := 2 to 25 do begin
    WriteAt(1, CallNumValue, '³');
    WriteAt(80, CallNumValue, '³');
  end;
  WriteAt(1, 1, chr(WindFlag2));
  WriteAt(80, 1, chr(WindFlag3));
  WriteAt(2, 1, 'Drive  Size          Free  Current dir  Total             Free');
  repeat
    FidoFlag25 := 0;
    ImpoFlag7 := 0;
    HostFlag40 := 0;
    UserFlag50 := TranFlag5;
    for CallNum := 3 to 26 do begin
      WriteAt(4, CallNum - 1, chr(CallNum + 64));
      if NumFmtCallDos2(CallNumValue)<>0 then begin
        NumFFlag := CallNum - 1;
        SetNumFmt(NumFmtCallDos6, Val5);
        CallTotal3 := ((Val3 + (longint(Val5) * 60)) * 75) * NumFmtCallDos5(0);
        WriteColourAt(7, CallNum - 1, TranFlag5, 'CD-ROM  App. '+NumberField(CallTotal3 div 1000000, 4)+' MB');
        getdir(CallNumValue, ImpoFlag8Text);
        WriteAt(29, CallNum - 1, ImpoFlag8Text);
      end else begin
        if (Buf194[CallNum]<>0) and (DriveCapacity(CallNumValue)<>(-1)) then begin
          if DriveCapacity(CallNumValue)=1 then begin
            WriteAt(6, CallNum - 1, '>1 Giga');
            ImpoFlag7 := 1;
          end else begin
            WriteAt(8, CallNum - 1, NumberField(DriveCapacity(CallNumValue) div 1000000, 4)+'M');
          end;
          CallTotal5 := DriveFree(CallNumValue);
          if CallTotal5<FileTotal then begin
            UserFlag50 := TranFlag5 or 128;
            FidoFlag25 := 1;
          end else begin
            UserFlag50 := TranFlag5;
          end;
          if CallTotal5=0 then begin
            WriteAt(20, CallNum - 1, '>1 Giga');
            HostFlag40 := 1;
          end else begin
            WriteAt(13, CallNum - 1, StrUtilCopyText3(CallTotal5, 14));
          end;
          UserFlag50 := TranFlag5;
          getdir(CallNumValue, ImpoFlag8Text);
          UIFlag41Text := AddBackslash(ImpoFlag8Text)+'.';
          if CanonicalPath(UIFlag41Text)<>0 then begin
            ImpoFlag8Text := UIFlag41Text;
          end;
          WriteAt(29, CallNum - 1, ImpoFlag8Text);
        end;
      end;
    end;
    CallTotal3 := 0;
    CallTotal4 := 0;
    for CallNum := 3 to 26 do begin
      if Buf194[CallNum]<>0 then begin
        CallTotal5 := DriveCapacity(CallNumValue);
        CallTotal6 := DriveFree(CallNumValue);
        inc(CallTotal3, CallTotal5);
        inc(CallTotal4, CallTotal6);
        Buf194[CallNum] := 0;
        for SetuNum4 := 3 to 26 do begin
          if (Buf194[SetuNum4]<>0) and (DriveFree(SetuNum4Value)=CallTotal6) then begin
            Buf194[SetuNum4] := 0;
          end;
        end;
      end;
    end;
    if ImpoFlag7<>0 then begin
      WriteAt(49, 1, '>1 Giga');
    end else begin
      WriteAt(49, 1, NumberField(CallTotal3 div 1000000, 5)+'M');
    end;
    if HostFlag40<>0 then begin
      WriteAt(65, 1, '>1 Giga');
    end else begin
      WriteAt(65, 1, StrUtilCopyText3(CallTotal4, 14));
    end;
    if (ScreenRows>25) and ((ImpoFlag7<>0) or (HostFlag40<>0)) then begin
      WriteColourAt(22, 26, TranFlag4, '(OS fails to report larger than 1 Giga)');
    end;
    if FidoFlag25<>0 then begin
      for CallNum := 1 to 3 do begin
        ShowTermUtilTransfer(3);
      end;
    end;
    UserFlag50 := TranFlag4;
    StartClock(7);                                                      { Mark the start of the interval. }
    while (Val7>ElapsedSecs(7)) and (KeyReady=0) do begin
      RunTaskEnv2;
    end;
    for CallNum := 3 to 26 do begin
      if DriveCapacity(CallNumValue)<>(-1) then begin
        Buf194[CallNum] := 1;
      end else begin
        Buf194[CallNum] := 0;
      end;
    end;
  until KeyReady<>0;
  ScanWinPick2;
  CloseWindow;
end;
{ File mana update. }
procedure FileManaUpdate3;
var
  Buf196: array[1..4] of byte;
  Total8: longint absolute Buf196;
  Buf197: array[1..4] of byte;
  Total9: longint absolute Buf197;
  Buf198: array[1..4] of byte;
  Total10: longint absolute Buf198;
  { Start the directory search. }
  procedure WriteSize(Temp: TStr79);
  var
    Buf199: array[1..14] of byte;
    Temp2: string absolute Buf199;
    Buf195: array[1..8] of byte;
    Val8: byte;
    Val9: byte absolute Val8;
    Buf200: array[1..21] of byte;
    Temp3: TByteArray43 absolute Buf200;
    Buf201: array[1..4] of byte;
    Total11: longint absolute Buf201;
    Buf202: array[1..4] of byte;
    Total12: longint absolute Buf202;
  begin
    inc(Total8, 1);
    write(output, '                       '+StripBackslash(fexpand(Temp)));
    findfirst(Temp+'*.*', 63, SearchRec(ConfBuf9View));
    Total11 := 0;
    Total12 := 0;
    while (DosStatus=0) and (LastKey=0) do begin
      if (FileFlag36 and 16)<>16 then begin
        inc(Total11, NodeTotal2);
        inc(Total12, 1);
      end;
      findnext(SearchRec(ConfBuf9View));
      if KeyReady<>0 then begin
        LastKey := ReadKeyCode;
        if LastKey=32 then begin
          ShowTermUtil('Pausing');
          ReadKeyCode;
          LastKey := 0;
          CloseWindow;
        end;
      end;
    end;
    writeln(output, chr(13), StrUtilCopyText3(Total11, 14)+' '+NumberField(Total12, 5));
    inc(Total9, Total11);
    inc(Total10, Total12);
    findfirst(Temp+'*.*', 63, SearchRec(Temp3));                        { Start the directory search. }
    while (DosStatus=0) and (LastKey=0) do begin
      if (Temp2<>'.') and (Temp2<>'..') and ((Val9 and 16)=16) then begin
        WriteSize(Temp+Temp2+'\');
      end;
      findnext(SearchRec(Temp3));
    end;
  end;
begin
  StartClock(6);
  OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
' Size of directory and sub-directories (Preorder) Space=Pause ');
  Total10 := 0;
  Total9 := 0;
  Total8 := 0;
  WriteColourAt(0, 2, ConfFlag30, 'Ã'+RepeatChar(196, ScreenCols - 2)+'´');
  WriteColourAt(11, 1, FileFlag14, 'Size Files   Path');
  WriteColourAt(30, 1, SetuFlag10, FileFlag24View);
  inc(StarFlag29Word, 512);
  MoveCursor(1, 1);
  UserFlag50 := UserFlag9;
  LastKey := 0;
  WriteSize(FileFlag24View);
  UserFlag50 := FileFlag14 or 128;
  if LastKey<>0 then begin
    writeln(output, '    Terminated');
  end;
  UserFlag50 := SetuFlag10;
  writeln(output, #10+StrUtilCopyText3(Total9, 14)+' '+NumberField(Total10, 5)+'   ', (Total9 div 1048576),
  ' mb (1048k)   ', (
Total9 div 1024000), ' mb (1024k)   ', (Total9 div 1000000), ' mb (1000k)');
  writeln(output, '                       Searched ', Total8, ' directories in ', ElapsedSecs(6), ' seconds');
  if FileNum19=0 then begin
    FileNum19 := 1;
  end;
  writeln(output, '                       Transfer time '+PadTermEng(Total9 div FileNum19)+' with '+LongStr(FileNum19)+
' Characters Per Second');
  ScanWinPick2;
  LastKey := ReadKeyCode;
  CloseWindow;
end;
{ File mana update. }
procedure FileManaUpdate4(Arg: string);
var
  Buf203: array[1..128] of byte;
  Val10: byte absolute Buf203;
  Temp4: file absolute Buf203;
  Buf204: array[1..4] of byte;
  Total13: longint absolute Buf204;
  Buf205: array[1..4] of byte;
  Total14: longint absolute Buf205;
  Buf206: array[1..4] of byte;
  Total15: longint absolute Buf206;
  Buf207: array[1..80] of byte;
  Temp5: TStr79 absolute Buf207;
  { Start the directory search. }
  procedure FileManaWriteSize(Temp: TStr79);
  var
    Buf199: array[1..14] of byte;
    Temp2: string absolute Buf199;
    Buf195: array[1..8] of byte;
    Val8: byte;
    Val9: byte absolute Val8;
    Buf200: array[1..21] of byte;
    Temp3: TByteArray43 absolute Buf200;
    Buf201: array[1..4] of byte;
    Total11: longint absolute Buf201;
    Buf202: array[1..4] of byte;
    Total12: longint absolute Buf202;
  begin
    findfirst(Temp+'*.*', 63, SearchRec(Temp3));
    while (DosStatus=0) and (KeyReady=0) do begin
      if (Temp2<>'.') and (Temp2<>'..') and ((Val9 and 16)=16) then begin
        FileManaWriteSize(Temp+Temp2+'\');
      end;
      findnext(SearchRec(Temp3));
    end;
    inc(Total13, 1);
    write(output, RepeatChar(32, 23)+StripBackslash(fexpand(Temp)));
    Total11 := 0;
    Total12 := 0;
    findfirst(Temp+'*.*', 63, SearchRec(ConfBuf9View));                 { Start the directory search. }
    while (DosStatus=0) and (KeyReady=0) do begin
      assign(Temp4, Temp+FidoFlag28Text);
      setfattr(Val10, 32);
      if ioresult<>0 then begin
      end;
      if (FileFlag36 and 16)<>16 then begin
        inc(Total11, NodeTotal2);
        inc(Total12, 1);
        erase(Temp4);
        if ioresult<>0 then begin
        end;
      end else begin
        if (FidoFlag28Text<>'.') and (FidoFlag28Text<>'..') and ((FileFlag36 and 16)=16) then begin
          rmdir(Temp+FidoFlag28Text);
          if ioresult<>0 then begin
          end;
        end;
      end;
      findnext(SearchRec(ConfBuf9View));
    end;
    {$I+}writeln(output, chr(13), StrUtilCopyText3(Total11, 14)+' '+NumberField(Total12, 5)); {$I-}
    inc(Total14, Total11);
    inc(Total15, Total12);
  end;
begin
  FidoFlag25 := 0;
  CallNum := 0;
  findfirst(Arg+'\*.*', 63, SearchRec(ConfBuf9View));                   { Start the directory search. }
  while DosStatus=0 do begin
    if (FidoFlag28Text<>'.') and (FidoFlag28Text<>'..') then begin
      inc(CallNum);
    end;
    findnext(SearchRec(ConfBuf9View));
  end;
  if CallNum=0 then begin
    if ConfirmChoice('Remove empty directory ?', 0, 1)<>0 then begin
      rmdir(Arg);
      FidoNum3 := ioresult;
      if FidoNum3<>0 then begin
        ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
      end;
    end;
  end else begin
    Temp5 := Arg;
    CallNum := GetStrUtil12('\', Temp5);
    if CallNum<>0 then begin
      Temp5 := copy(Temp5, CallNum + 1, 60);
    end;
    FidoFlag25 := ConfirmChoice(Temp5+' has entries, kill all sub-directories ?', 0, 0);
    if FidoFlag25<>0 then begin
      FidoFlag25 := ConfirmChoice('Are you sure ?', 0, 0);
    end;
    if FidoFlag25<>0 then begin
      StartClock(6);                                                    { Mark the start of the interval. }
      OpenWindow(1, 1, ScreenCols, ScreenRows, ConfFlag30, UserFlag9, 3, 0, HostFlag27,
' Size of directory and sub-directories (Postorder) ');
      Total15 := 0;
      Total14 := 0;
      Total13 := 0;
      WriteColourAt(0, 2, ConfFlag30, 'Ã'+RepeatChar(196, ScreenCols - 2)+'´');
      WriteColourAt(11, 1, FileFlag14, 'Size Files   Path');
      WriteColourAt(30, 1, SetuFlag10, FileFlag24View);
      inc(StarFlag29Word, 512);
      MoveCursor(1, 1);
      UserFlag50 := UserFlag9;
      FileManaWriteSize(Arg+'\');
      UserFlag50 := FileFlag14 or 128;
      if KeyReady<>0 then begin
        {$I+}writeln(output, '    Terminated'); {$I-}
      end else begin
        rmdir(Arg);
        FidoNum3 := ioresult;
        if FidoNum3<>0 then begin
          ShowErrorMessage(FormatDialogsError(FidoNum3), 1);
        end;
      end;
      UserFlag50 := SetuFlag10;
      {$I+}writeln(output, #10+StrUtilCopyText3(Total14, 14)+' '+NumberField(Total15, 5)+'   ', (Total14 div 1048576),
' mb (1048k)   ', (Total14 div 1024000), ' mb (1024k)   ', (Total14 div 1000000), ' mb (1000k)'); {$I-}
      {$I+}writeln(output, '                       Killed ', Total13, ' directories in ', ElapsedSecs(6), ' seconds');
  {$I-}
      ScanWinPick2;
      LastKey := ReadKeyCode;
      CloseWindow;
    end;
  end;
end;
end.
