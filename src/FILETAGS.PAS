{ File tagging. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit FileTags;
interface
uses TTypes;
procedure ShowFileTagsScreen;
procedure RunFileTags5(Arg: byte);
procedure DrawFileTags;
procedure RunFileTags3(Arg: byte);
implementation
uses Dos, Overlay, TermCnst, TermVars, TermMain, TermHelp, Dialogs, TermUI, TermUtil, TermEng, WinPick, KeyInput, TaskEnv,
  Windows, MouseDrv, MenuFmt, StrUtil, OpCrt;
type
  TBlock0=array[1..2] of record v: byte; f: array[1..81] of byte end; PField=^TBlock0;
TBlock02=TByteArray16; PField2=^TBlock02;
  TBlock1=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of record v: TStr80; f: array[1..1] of byte end)
end; PField3=^TBlock1;
  TBlock12=record case byte of 0: (p: array[0..0] of byte; v: array[1..2] of TStr81) end; PField4=^TBlock12;
var
  AllCharsView: ZSet absolute AllChars;
  ModemCharsView: ZSet absolute ModemChars;
  LastKey: word absolute WinPFlag8;                               { Most recent keystroke }
  Slot126: array[0..1] of record v: byte; f: array[1..15] of byte end absolute FileBuf;
  Slot127: array[0..1] of record v: TStr12; f: array[1..3] of byte end absolute FileBuf;
  FileBufBuffer: array[0..1] of TStr15 absolute FileBuf;
  FileBufBuffer2: array[0..1] of TByteArray16 absolute FileBuf;
  FileFlag3Index: integer absolute FileFlag3;
  FileFlag3Count: longint absolute FileFlag3;
  Slot122: array[0..1] of record v: byte; f: array[1..15] of byte end absolute FidoFlag6;
  Slot128: array[0..1] of record v: word; f: array[1..14] of byte end absolute FilePosn;
  FilePosnValue: byte absolute FilePosn;
  ConfNumCount: longint absolute ConfNum;
  DialTotalBuffer: array[0..1] of longint absolute DialTotal;
  ExtPBufBuffer: array[0..1] of TStr46 absolute ExtPBuf;
  FileFlag19View: TStr46 absolute FileFlag19;
  UtilFlag6View: TStr46 absolute UtilFlag6;
  FileNum19Value: byte absolute FileNum19;
  SetuNum5Value: byte absolute SetuNum5;
  ImpoFlag7Buffer: array[0..1] of byte absolute ImpoFlag7;
  ImpoFlag7Text: string absolute ImpoFlag7;
  UIFlag45Buffer: array[0..1] of byte absolute UIFlag45;
  UIFlag45Text: string absolute UIFlag45;
  ConfBuf9View: TByteArray43 absolute ConfBuf9;
  FidoFlag27Text: string absolute FidoFlag27;
  DosStatus: word absolute DosError;                              { DOS result code }
{ Display the text with its screen attribute. }
procedure DrawFileTags;
begin
  UserFlag51 := SetuFlag34;
  WriteAt(15, 21, NumberField(FileFlag2, 3));
  for FileNum19 := 1 to 23 do begin
    UserFlag51 := SetuFlag34;
    WriteAt(21, FileNum19Value, PadRight(FileBufBuffer[FileNum19 + 0], 12));
    WriteAt(36, FileNum19Value, PadRight(FileBufBuffer[FileNum19 + 23], 12));
    WriteAt(51, FileNum19Value, PadRight(FileBufBuffer[FileNum19 + 46], 12));
    WriteAt(66, FileNum19Value, PadRight(FileBufBuffer[FileNum19 + 69], 12));
    if (Slot122[FileNum19 + 0].v)<>0 then begin
      WriteColourAt(20, FileNum19Value, FileFlag16, chr(FileFlag17));
    end else begin
      WriteColourAt(20, FileNum19Value, SetuFlag33, ' ');
    end;
    if (Slot122[FileNum19 + 23].v)<>0 then begin
      WriteColourAt(35, FileNum19Value, FileFlag16, chr(FileFlag17));
    end else begin
      WriteColourAt(35, FileNum19Value, SetuFlag33, ' ');
    end;
    if (Slot122[FileNum19 + 46].v)<>0 then begin
      WriteColourAt(50, FileNum19Value, FileFlag16, chr(FileFlag17));
    end else begin
      WriteColourAt(50, FileNum19Value, SetuFlag33, ' ');
    end;
    if (Slot122[FileNum19 + 69].v)<>0 then begin
      WriteColourAt(65, FileNum19Value, FileFlag16, chr(FileFlag17));
    end else begin
      WriteColourAt(65, FileNum19Value, SetuFlag33, ' ');
    end;
  end;
  if (FileFlag3Index=0) or (FilePosn=0) then begin
    FileFlag3Count := 65557;
  end;
end;
{ Run file tags. }
procedure RunFileTags3(Arg: byte);
var
  Buf190: array[1..22] of byte;
  Val: byte absolute Buf190;
  Temp: string absolute Buf190;
  Val2: byte;
  Val3: byte absolute Val2;
  Buf191: array[1..3] of byte;
  Num6: word absolute Buf191;
  Buf192: array[1..4] of byte;
  Total8: longint absolute Buf192;
  Addr: pointer absolute Buf192;
  { Run file tags. }
  procedure RunFileTags2(Temp2: byte);
  var
    Val4: byte;
    Val5: byte absolute Val4;
    Buf193: array[1..3] of byte;
    Val6: byte absolute Buf193;
    Idx: integer absolute Buf193;
    Buf194: array[1..2] of byte;
    Idx2: integer absolute Buf194;
    Val7: byte;
    Val8: byte absolute Val7;
    { Write the text in the active window. }
    procedure DrawFileTags2(TCharArray1: word; Idx3: word);
    begin
      if (PField(Total8)^[Idx3].v)<>0 then begin
        UserFlag51 := SetuFlag34;
      end else begin
        UserFlag51 := SetuFlag33;
      end;
      WriteAt(1, TFieldRec(TCharArray1).v, PadRight(PField4(Total8)^.v[Idx3], 80));
    end;
    { Process file tags. }
    procedure ProcessFileTags;
    begin
      UserFlag51 := SetuFlag33;
      if Idx2<1 then begin
        Idx2 := 1;
      end else begin
        if Idx2>Num6 then begin
          Idx2 := Num6;
        end;
      end;
      if Idx>Idx2 then begin
        Idx := Idx2;
      end else begin
        if Val5<Idx then begin
          Idx := Val5;
        end;
      end;
      if Idx<1 then begin
        Idx := 1;
      end;
      for FileNum19 := 1 to Val5 do begin
        if Num6>=((Idx2 - Idx) + FileNum19) then begin
          DrawFileTags2(FileNum19, word((Idx2 - Idx) + FileNum19));
        end else begin
          ProcessWindows2(1, FileNum19 + 1, 80, FileNum19Value, SetuFlag33, 32);
        end;
      end;
    end;
    { Run file tags. }
    procedure RunFileTags(TCharArray1: integer; Idx3: integer);
    var
      Buf195: array[1..2] of byte;
      Idx4: integer absolute Buf195;
      Buf196: array[1..2] of byte;
      Idx5: integer absolute Buf196;
      Buf197: array[1..2] of byte;
      Idx6: integer absolute Buf197;
      Buf198: array[1..2] of byte;
      Num7: word absolute Buf198;
      { Fold the text to upper case. }
      procedure UpperFileTags(Num8: word; Num9: word);
      begin
        ImpoFlag7Text := PField4(Total8)^.v[Num8];
        PField3(Total8)^.v[Num8].v := PField4(Total8)^.v[Num9];
        PField3(Total8)^.v[Num9].v := ImpoFlag7Text;
      end;
    begin
      Idx4 := (Idx3 - TCharArray1) div 2;
      Idx3 := (Idx3 - TCharArray1) + 1;
      while Idx4>0 do begin
        for Idx5 := Idx4 + 1 to Idx3 do begin
          Idx6 := Idx5 - Idx4;
          while Idx6>0 do begin
            Num7 := Idx6 + Idx4;
            if UpperString(WordAt(PField4(Total8)^.v[(Idx6 + TCharArray1) - 1], 1))<=UpperString(WordAt(PField4(
Total8)^.v[(Num7 + word(TCharArray1)) - 1], 1)) then begin
              Idx6 := 0;
            end else begin
              UpperFileTags((Idx6 + TCharArray1) - 1, (Num7 + word(TCharArray1)) - 1);
              Idx6 := Idx6 - Idx4;
            end;
          end;
        end;
        Idx4 := Idx4 div 2;
      end;
    end;
    { T   Filelist settings and help. }
    procedure FileTagsAllocBufferFiles;
    begin
      if Idx2<Num6 then begin
        if Val5>Idx then begin
          inc(Idx);
          inc(Idx2);
        end else begin
          DispatchWindows(1, 1, 1, 80, Val5, 1, SetuFlag33);
          inc(Idx2);
          DrawFileTags2(Idx, Idx2);
        end;
      end;
    end;
  begin
    if (Num6>1) and (ConfirmChoice('Sort list', 0, 1)<>0) then begin
      ShowTermUtil('Sorting');
      StartClock(6);
      RunFileTags(1, Num6);
      CloseWindow;
    end;
    Val5 := ScreenRows - 1;
    Idx := 1;
    Idx2 := 1;
    OpenWindow(CentreCol - 39, 1, CentreCol + 40, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
    WriteColourAt(1, ScreenRows, InfoFlag15, PadRight(' Space to choose,  Esc to Exit, +-* Tag.All, Total found: '+
  LongStr(
Num6), 80));
    ProcessFileTags;
    repeat
      UserFlag51 := SetuFlag33;
      ColourRect(1, Val6, length(WordAt(PField4(Total8)^.v[Idx2], 1)), Val6, SetuFlag36);
      MoveCursor(1, Val6);
      LastKey := ReadKeyCode;
      SetHelpTopic('FILETAGG.HLP', '^hT   Filelist^n');                 { Select help for this screen. }
      DrawFileTags2(Idx, Idx2);
      if LastKey<>27 then begin
        case LastKey of
          315: begin
            ShowContextHelp;
          end;
          328: begin
            if Idx>1 then begin
              dec(Idx);
              dec(Idx2);
            end else begin
              if Idx2>1 then begin
                DispatchWindows(2, 1, 1, 80, Val5, 1, SetuFlag33);
                dec(Idx2);
                DrawFileTags2(Idx, Idx2);
              end;
            end;
          end;
          336: begin
            FileTagsAllocBufferFiles;
          end;
          327: begin
            if Idx2>1 then begin
              Idx := 1;
              Idx2 := 1;
              ProcessFileTags;
            end;
          end;
          335: begin
            if Idx2<Num6 then begin
              if Val5<Num6 then begin
                Idx := Val5;
              end else begin
                Idx := Num6;
              end;
              Idx2 := Num6;
              ProcessFileTags;
            end;
          end;
          329: begin
            if Idx2>1 then begin
              dec(Idx2, Val5);
              Idx := 1;
              ProcessFileTags;
            end;
          end;
          337: begin
            if Idx2<Num6 then begin
              Idx := Val5;
              inc(Idx2, Val5);
              ProcessFileTags;
            end;
          end;
          43: begin
            if Num6>0 then begin
              for FileNum19 := 1 to Num6 do begin
                PField(Total8)^[FileNum19].v := 1;
              end;
              ProcessFileTags;
            end;
          end;
          45: begin
            if Num6>0 then begin
              for FileNum19 := 1 to Num6 do begin
                PField(Total8)^[FileNum19].v := 0;
              end;
              ProcessFileTags;
            end;
          end;
          42: begin
            if Num6>0 then begin
              for FileNum19 := 1 to Num6 do begin
                PField(Total8)^[FileNum19].v := byte((PField(Total8)^[FileNum19].v)=0);
              end;
              ProcessFileTags;
            end;
          end;
          13, 32: begin
            PField(Total8)^[Idx2].v := byte((PField(Total8)^[Idx2].v)=0);
            DrawFileTags2(Idx, Idx2);
            if FileFlag18<>0 then begin
              FileTagsAllocBufferFiles;
            end;
          end;
        end;
      end;
    until (LastKey=27) or (LastKey=301);
    Val8 := XferFlag20;
    if Val8=0 then begin
      Val8 := 1;
    end;
    if Temp2<>0 then begin
      ImpoFlag7Text := UserArea15;
    end else begin
      ImpoFlag7Text := ExtPBufBuffer[Val8];
    end;
    FidoFlag23 := TermUtilAssignFile2(ImpoFlag7Text+'FILES.BBS', 1);
    for FileNum19 := 1 to Num6 do begin
      if (PField(Total8)^[FileNum19].v)<>0 then begin
        inc(FileFlag2);
        if FidoFlag23<>0 then begin
          writeln(FidoStream, PField4(Total8)^.v[FileNum19]);
        end;
        StrUtilCopyText(Slot127[FileFlag2].v, WordAt(PField4(Total8)^.v[FileNum19], 1), 12);
        if Temp2<>0 then begin
          Slot122[FileFlag2].v := 1;
        end else begin
          Slot122[FileFlag2].v := 0;
        end;
      end;
      if FileFlag2=92 then begin
        FileNum19 := Num6;
      end;
    end;
    if FidoFlag23<>0 then begin
      close(FidoStream);
    end;
    if FileFlag2=92 then begin
      ShowErrorMessage('Not room for all tagged files', 1);
    end;
    CloseWindow;
  end;
begin
  if maxavail<50000 then begin
    ShowErrorMessage('Need more memory', 1);
  end else begin
    if (ShowTermUtil3(FileArea4, ' Filelist directory or filename, wildcards allowed (*,?)', 0))<>0 then begin
      FidoArea5 := FileArea4;
      if RunTermUI5(FidoArea5, 80, 1, 1)<>0 then begin
        Val := 0;
        UserFlag := 1;
        SetuNum5 := ShowTermUtil2(Val, 'Keyword or wildcard', 21, AllCharsView);
        UserFlag := 0;
        if (SetuNum5<>27) and (SetuNum5<>65535) then begin
          getmem(Addr, 41000);                                          { Allocate the work area. }
          fillchar(Addr^, 41000, 0);
          if (pos('*', Temp)=0) and (pos('?', Temp)=0) then begin
            Val3 := 0;
          end else begin
            Val3 := 1;
          end;
          CallTotal3 := 0;
          Num6 := 0;
          assign(FidoStream, FidoArea5);
          {$I+}settextbuf(FidoStream, UIFlag40, 4096); {$I-}
          reset(FidoStream);
          if ioresult=0 then begin
            OpenWindow(CentreCol - 39, 4, CentreCol + 40, 10, InfoFlag14, InfoFlag14, 3, 0, InfoFlag15,
' Searching list, any key to stop ');
            UserFlag51 := InfoFlag14;
            for FileNum19 := 1 to 5 do begin
              WriteAt(11, FileNum19Value, '³');
            end;
            WriteAt(11, 0, 'Ñ');
            WriteAt(11, 6, 'Ï');
            WriteAt(2, 1, 'Filelist');
            if Val3<>0 then begin
              WriteAt(2, 2, 'Wildcard');
            end else begin
              WriteAt(2, 2, 'Keyword');
            end;
            WriteAt(2, 3, 'Lines');
            WriteAt(2, 4, 'Found');
            WriteAt(2, 5, 'Last');
            UserFlag51 := InfoFlag15;
            WriteAt(13, 1, FileArea4);
            WriteAt(13, 2, Temp);
            FidoFlag23 := 0;
            {$I+}while ((byte(eof(FidoStream)))=0) and (FidoFlag23=0) and (Num6<500) do begin{$I-}
              {$I+}inc(CallTotal3, 1); {$I-}
              if (CallTotal3 mod 500)=0 then begin
                WriteAt(13, 3, LongStr(CallTotal3));
                WriteAt(13, 4, LongStr(Num6));
                FidoFlag23 := KeyReady;
              end;
              {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
              if ((WordAt(ImpoFlag7Text, 1)<>'') and (Val3<>0) and ((RunStrUtil2(copy(WordAt(ImpoFlag7Text, 1), 1, 12),
Temp))<>0)) or ((Val3=0) and ((pos(Temp, UpperString(ImpoFlag7Text)))<>0)) then begin
                inc(Num6);
                StrUtilCopyText(PField3(Total8)^.v[Num6].v, TrimLeft(ImpoFlag7Text), 80);
                WriteAt(13, 5, PadRight(copy(ImpoFlag7Text, 1, 64), 64));
              end;
            end;
            {$I+}close(FidoStream); {$I-}
            if Num6=500 then begin
              ShowErrorMessage('Maximum was reached ('+LongStr(500)+')', 1);
            end;
            CloseWindow;
            if Num6=1 then begin
              inc(FileFlag2);
              StrUtilCopyText(Slot127[FileFlag2].v, WordAt(PText255At1(Total8)^.v, 1), 13);
              Slot122[FileFlag2].v := 0;
            end else begin
              if Num6<>0 then begin
                RunFileTags2(Arg);
              end else begin
                ShowErrorMessage('No files was found', 1);
              end;
            end;
          end;
          freemem(Addr, 41000);                                         { Return the work area to the heap. }
        end;
      end;
    end;
  end;
  DrawFileTags;
  LastKey := 0;
end;
{ Save the screen for the dialogue. }
procedure ShowFileTagsScreen;
var
  Buf199: array[1..1004] of byte; Buf200: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Buf199;
  Val9: byte; Buf201: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Val9; Val10: byte absolute Val9;
  Val11: byte; Buf202: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Val11; Val12: byte absolute
  Val11; Val13: byte; Buf203: array[1..2] of record v: byte; f: array[1..16] of byte end absolute Val13; Val14: byte
  absolute Val13; Buf204: array[1..13] of byte; Buf205: array[1..2] of record v: byte; f: array[1..16] of byte end
  absolute Buf204; Buf206: array[1..2] of record v: TStr12; f: array[1..4] of byte end absolute Buf204; Buf207:
  array[1..2] of TStr16 absolute Buf204; Temp3: TStr12 absolute Buf204; Val15: byte; Val16: byte absolute Val15; Buf208:
  array[1..3] of byte; Idx7: integer absolute Buf208; Buf209: array[1..14] of byte; Val17: byte; Buf210: array[0..1] of
  byte absolute Val17; Val18: byte absolute Val17; Val19: byte; Val20: byte absolute Val19;
begin
  Val20 := WindFlag24;
  Idx7 := 1;
  Val16 := 0;
  fillchar(Temp3, 1020, 0);
  Val18 := ScreenRows - 1;
  if Val18>60 then begin
    Val18 := 60;
  end;
  for SetuNum5 := 1 to Val18 do begin
    ImpoFlag7 := 0;
    for FileNum19 := word(FileFlag39) + 1 to (word(ScreenCols) - FileFlag39) - 15 do begin
      ImpoFlag7Text := ImpoFlag7Text+chr(ReadCellChar(FileNum19Value, SetuNum5Value));
    end;
    for FileNum19 := 1 to ImpoFlag7 do begin
      if ImpoFlag7Buffer[FileNum19]<32 then begin
        ImpoFlag7Buffer[FileNum19] := 0;
      end;
    end;
    PhonFlag40 := pos('.', ImpoFlag7Text);
    if PhonFlag40<>0 then begin
      KeysFlag20 := PhonFlag40;
      while (not (ImpoFlag7Buffer[PhonFlag40] in [32, 42])) and (PhonFlag40>0) do begin
        dec(PhonFlag40);
      end;
      while (not (ImpoFlag7Buffer[KeysFlag20] in [32, 42])) and (KeysFlag20<ImpoFlag7) do begin
        inc(KeysFlag20);
      end;
      UIFlag45Text := copy(ImpoFlag7Text, PhonFlag40 + 1, (KeysFlag20 - PhonFlag40) - 1);
      if (pos('.', UIFlag45Text)<10) and (pos('.', UIFlag45Text)>1) and (UIFlag45<=13) and (pos(#0, UIFlag45Text)=0) and (
  (
UIFlag45 - pos('.', UIFlag45Text))<=4) and (pos('..', UIFlag45Text)=0) then begin
        inc(Val16);
        Buf206[Val16].v := copy(TrimChars(UIFlag45Text, [32, 42..43, 63]), 1, 12);
        Buf203[Val16].v := SetuNum5Value;
        Buf202[Val16].v := (PhonFlag40 + 1) + FileFlag39;
        Buf201[Val16].v := (KeysFlag20 - 1) + FileFlag39;
      end else begin
        PhonFlag40 := pos('.', ImpoFlag7Text);
        KeysFlag20 := 1;
        while (KeysFlag20<4) and ((ImpoFlag7Buffer[PhonFlag40 + KeysFlag20])<>32) do begin
          inc(KeysFlag20);
        end;
        if KeysFlag20<=4 then begin
          KeysFlag20 := (PhonFlag40 + KeysFlag20) - 1;
          while (PhonFlag40>0) and ((ImpoFlag7Buffer[PhonFlag40 - 1])=32) do begin
            dec(PhonFlag40);
          end;
          while (PhonFlag40>0) and ((ImpoFlag7Buffer[PhonFlag40 - 1])<>32) do begin
            dec(PhonFlag40);
          end;
          if PhonFlag40=0 then begin
            PhonFlag40 := 1;
          end;
          UIFlag45Text := copy(ImpoFlag7Text, PhonFlag40, (KeysFlag20 - PhonFlag40) + 1);
          if UIFlag45<=13 then begin
            inc(Val16);
            Buf206[Val16].v := TrimChars(UIFlag45Text, [32, 42..43, 63]);
            Buf203[Val16].v := SetuNum5Value;
            Buf202[Val16].v := PhonFlag40 + FileFlag39;
            Buf201[Val16].v := KeysFlag20 + FileFlag39;
          end;
        end;
      end;
    end else begin
      if (FidoFlag24<>32) and (ImpoFlag7<>0) then begin
        UIFlag45Text := PadRight(copy(ImpoFlag7Text, 1, 9), 9);
        if FileFlag35=32 then begin
          PhonFlag40 := 1;
          while (PhonFlag40<9) and (UIFlag45Buffer[PhonFlag40]<>32) do begin
            inc(PhonFlag40);
          end;
          if pos(#0, UIFlag45Text)=0 then begin
            inc(Val16);
            Buf206[Val16].v := copy(UIFlag45Text, 1, PhonFlag40 - 1);
            Buf203[Val16].v := SetuNum5Value;
            Buf202[Val16].v := FileFlag39 + 1;
            Buf201[Val16].v := (PhonFlag40 - 1) + FileFlag39;
          end;
        end;
      end;
    end;
  end;
  if Val16=0 then begin
    ShowErrorMessage('No filenames identified on screen', 1);
    Val16 := 1;
    Temp3 := '            ';
    Val14 := 1;
    Val12 := FileFlag39 + 1;
    Val10 := FileFlag39 + 12;
  end;
  OpenWindow(1, ScreenRows, ScreenCols, ScreenRows, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  WriteColourAt(1, 1, InfoFlag16, PadRight('Tagger: Space Tag  +-* Tag all  E Edit  left/right+Shift to adjust size/line',
ScreenCols));
  OpenWindow(ScreenCols - 14, 1, ScreenCols, ScreenRows - 1, SetuFlag31, SetuFlag33, 0, 0, SetuFlag32, '');
  UserFlag51 := SetuFlag31;
  for FileNum19 := 1 to word(ScreenRows) - 1 do begin
    WriteAt(1, FileNum19Value, '³             ³');
  end;
  WindFlag24 := 0;
  RunWindows4;
  for FileNum19 := 1 to Val16 do begin
    for SetuNum5 := 1 to FileFlag2 do begin
      if UpperString(Buf207[FileNum19])=FileBufBuffer[SetuNum5] then begin
        Buf200[FileNum19].v := 1;
      end;
    end;
  end;
  UserFlag51 := SetuFlag33;
  for FileNum19 := 1 to Val16 do begin
    if Buf200[FileNum19].v<>0 then begin
      WriteAt(ScreenCols - 12, Buf203[FileNum19].v, Buf207[FileNum19]);
    end;
  end;
  repeat
    SetHelpTopic('FILETAGG.HLP', '');                                   { Select help for this screen. }
    for FileNum19 := 1 to (word(Buf201[Idx7].v) - Buf202[Idx7].v) + 1 do begin
      Buf210[FileNum19] := ReadCellAttr((Buf202[Idx7].v + FileNum19) - 1, Buf203[Idx7].v);
      PutCellAttr((Buf202[Idx7].v + FileNum19) - 1, Buf203[Idx7].v, SetuFlag36);
    end;
    MoveCursor(Buf202[Idx7].v + 2, Buf203[Idx7].v);
    UserFlag51 := FileFlag16;
    WriteAt(ScreenCols - 13, Buf203[Idx7].v, #26);
    if WinPFlag6<>0 then begin
      RunMouseDrv15;
    end;
    while GetMouseDrv3=0 do begin
      RunTaskEnv2;
    end;
    if KeyReady<>0 then begin
      LastKey := ReadKeyCode;
    end else begin
      LastKey := GetMouseDrv2;
    end;
    if LastKey=60928 then begin
      LastKey := 27;
    end;
    RunMouseDrv16;
    for FileNum19 := 1 to (word(Buf201[Idx7].v) - Buf202[Idx7].v) + 1 do begin
      PutCellAttr((Buf202[Idx7].v + FileNum19) - 1, Buf203[Idx7].v, Buf210[FileNum19]);
    end;
    UserFlag51 := SetuFlag33;
    WriteAt(ScreenCols - 13, Buf203[Idx7].v, ' ');
    case LastKey of
      315: begin
        ShowContextHelp;
      end;
      328: begin
        if GetWinPick4<>0 then begin
          if Buf203[Idx7].v>1 then begin
            dec(Buf203[Idx7].v);
            Buf205[Idx7].v := 0;
            for FileNum19 := Buf202[Idx7].v to Buf201[Idx7].v do begin
              Buf206[Idx7].v := Buf207[Idx7]+chr(ReadCellChar(FileNum19Value, Buf203[Idx7].v));
            end;
          end;
        end else begin
          dec(Idx7);
          if Idx7<1 then begin
            Idx7 := Val16;
          end;
        end;
      end;
      336: begin
        if GetWinPick4<>0 then begin
          if Buf203[Idx7].v<(ScreenRows - 1) then begin
            inc(Buf203[Idx7].v);
            Buf205[Idx7].v := 0;
            for FileNum19 := Buf202[Idx7].v to Buf201[Idx7].v do begin
              Buf206[Idx7].v := Buf207[Idx7]+chr(ReadCellChar(FileNum19Value, Buf203[Idx7].v));
            end;
          end;
        end else begin
          inc(Idx7);
          if Val16<Idx7 then begin
            Idx7 := 1;
          end;
        end;
      end;
      333: begin
        if GetWinPick4<>0 then begin
          if ((Buf201[Idx7].v - Buf202[Idx7].v) + 1)<12 then begin
            inc(Buf201[Idx7].v);
            Buf205[Idx7].v := 0;
            for FileNum19 := Buf202[Idx7].v to Buf201[Idx7].v do begin
              Buf206[Idx7].v := Buf207[Idx7]+chr(ReadCellChar(FileNum19Value, Buf203[Idx7].v));
            end;
          end;
        end else begin
          if Buf202[Idx7].v<(((ScreenCols - 14) - (Buf201[Idx7].v - Buf202[Idx7].v)) - 1) then begin
            inc(Buf202[Idx7].v);
            inc(Buf201[Idx7].v);
            Buf205[Idx7].v := 0;
            for FileNum19 := Buf202[Idx7].v to Buf201[Idx7].v do begin
              Buf206[Idx7].v := Buf207[Idx7]+chr(ReadCellChar(FileNum19Value, Buf203[Idx7].v));
            end;
          end;
        end;
      end;
      331: begin
        if GetWinPick4<>0 then begin
          if ((Buf201[Idx7].v - Buf202[Idx7].v) + 1)>1 then begin
            dec(Buf201[Idx7].v);
            Buf205[Idx7].v := 0;
            for FileNum19 := Buf202[Idx7].v to Buf201[Idx7].v do begin
              Buf206[Idx7].v := Buf207[Idx7]+chr(ReadCellChar(FileNum19Value, Buf203[Idx7].v));
            end;
          end;
        end else begin
          if Buf202[Idx7].v>1 then begin
            dec(Buf202[Idx7].v);
            dec(Buf201[Idx7].v);
            Buf205[Idx7].v := 0;
            for FileNum19 := Buf202[Idx7].v to Buf201[Idx7].v do begin
              Buf206[Idx7].v := Buf207[Idx7]+chr(ReadCellChar(FileNum19Value, Buf203[Idx7].v));
            end;
          end;
        end;
      end;
      327: begin
        Idx7 := 1;
      end;
      335: begin
        Idx7 := Val16;
      end;
      329: begin
        dec(Idx7, ScreenRows shr 1);
        if Idx7<1 then begin
          Idx7 := 1;
        end;
      end;
      337: begin
        inc(Idx7, ScreenRows shr 1);
        if Val16<Idx7 then begin
          Idx7 := Val16;
        end;
      end;
      69, 101: begin
        WindFlag24 := 1;
        SetuNum5 := RunWinPick4(3, Buf203[Idx7].v, SetuFlag33, SetuFlag34, 12, Buf206[Idx7].v, AllCharsView);
        LastKey := 0;
        Buf200[Idx7].v := byte(Buf205[Idx7].v<>0);
        WindFlag24 := 0;
      end;
      61184, 13, 32: begin
        FidoFlag23 := 0;
        if LastKey=61184 then begin
          for FileNum19 := 1 to Val16 do begin
            if Buf203[FileNum19].v=PhonFlag16 then begin
              Idx7 := FileNum19;
              FidoFlag23 := 1;
            end;
          end;
        end else begin
          FidoFlag23 := 1;
        end;
        if FidoFlag23<>0 then begin
          Buf200[Idx7].v := byte(Buf200[Idx7].v=0);
          UserFlag51 := SetuFlag33;
          if Buf200[Idx7].v<>0 then begin
            WriteAt(ScreenCols - 12, Buf203[Idx7].v, Buf207[Idx7]);
          end else begin
            WriteAt(ScreenCols - 12, Buf203[Idx7].v, '            ');
          end;
          if (FileFlag18<>0) and (LastKey<>61184) then begin
            inc(Idx7);
            if Val16<Idx7 then begin
              Idx7 := 1;
            end;
          end;
        end;
      end;
      43: begin
        for FileNum19 := 1 to Val16 do begin
          Buf200[FileNum19].v := 1;
          WriteAt(ScreenCols - 12, Buf203[FileNum19].v, Buf207[FileNum19]);
        end;
      end;
      45: begin
        for FileNum19 := 1 to Val16 do begin
          Buf200[FileNum19].v := 0;
          WriteAt(ScreenCols - 12, Buf203[FileNum19].v, '            ');
        end;
      end;
      42: begin
        for FileNum19 := 1 to Val16 do begin
          Buf200[FileNum19].v := byte(Buf200[FileNum19].v=0);
          if Buf200[FileNum19].v<>0 then begin
            WriteAt(ScreenCols - 12, Buf203[FileNum19].v, Buf207[FileNum19]);
          end else begin
            WriteAt(ScreenCols - 12, Buf203[FileNum19].v, '            ');
          end;
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=301);
  for FileNum19 := 1 to Val16 do begin
    if (Buf200[FileNum19].v<>0) and (FileFlag2<92) then begin
      Buf206[FileNum19].v := UpperString(TrimChars(Buf207[FileNum19], [32]));
      FidoFlag23 := 1;
      for SetuNum5 := 1 to FileFlag2 do begin
        if UpperString(Buf207[FileNum19])=UpperString(FileBufBuffer[SetuNum5]) then begin
          FidoFlag23 := 0;
        end;
      end;
      if FidoFlag23<>0 then begin
        inc(FileFlag2);
        Slot127[FileFlag2].v := Buf207[FileNum19];
        if KeysPosn<>(-1) then begin
          Slot128[FileFlag2].v := KeysPosn;
        end;
      end;
    end else begin
      if (Buf200[FileNum19].v<>0) and (FileFlag2>=92) then begin
        ShowErrorMessage('Not room for all tagged files', 1);
        FileNum19 := Val16;
      end;
    end;
  end;
  CloseWindow;
  CloseWindow;
  EngFlag11 := 0;
  RunTermEng6(DialFlag17, DialFlag18);
  WindFlag24 := Val20;
end;
{ Run file tags. }
procedure RunFileTags5(Arg: byte);
var
  Val21: byte;
  Val22: byte absolute Val21;
  Buf211: array[1..3] of byte;
  Val23: byte absolute Buf211;
  Idx8: integer absolute Buf211;
  Buf212: array[1..2] of byte;
  Idx9: integer absolute Buf212;
  { Window for Magic list. }
  function ShowFileTagsList(var Temp2: openstring): byte;
  var
    Buf213: array[1..261] of byte;
    Buf214: array[1..2] of TStr12 absolute Buf213;
    Val24: byte absolute Buf213;
    Val25: byte;
    Val26: byte absolute Val25;
  begin
    ShowFileTagsList := 0;
    fillchar(Val24, 260, 0);
    Val26 := 0;
    if TermUtilAssignFile('MAGIC.TXT')<>0 then begin
      {$I+}while (Val26<20) and ((byte(eof(FidoStream)))=0) do begin{$I-}
        {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
        if (ImpoFlag7<>0) and (FidoFlag24<>37) then begin
          inc(Val26);
          Buf214[Val26] := copy(WordAt(ImpoFlag7Text, 1), 1, 12);
        end;
      end;
      {$I+}close(FidoStream); {$I-}
      OpenWindow(CentreCol + 20, 3, CentreCol + 35, Val26 + 4, SetuFlag31, SetuFlag33, 1, 0, SetuFlag32, ' Magic list ');
      WriteColourAt(3, Val26 + 1, SetuFlag31, '´ E Edit Ã');
      ColourRect(4, Val26 + 1, 11, Val26 + 1, SetuFlag32);
      UserFlag51 := SetuFlag33;
      for FileNum19 := 1 to Val26 do begin
        WriteAt(2, FileNum19Value, Buf214[FileNum19]);
      end;
      ProtFlag40 := 1;
      ConfFlag3 := 1;
      ConfNumCount := 6619205;
      LastKey := PickItem(1, Val26, ProtFlag40, SetuFlag36, 1, 14, 0);
      if LastKey=13 then begin
        ShowFileTagsList := 1;
        Temp2 := Buf214[ProtFlag40];
      end else begin
        if (LastKey=69) or (LastKey=101) then begin
          ReportDialogsEditor(UtilFlag6View+'MAGIC.TXT');
        end;
      end;
      LastKey := 0;
      CloseWindow;
    end else begin
      if ConfirmChoice('Create MAGIC.TXT in utility path', 0, 1)<>0 then begin
        ReportDialogsEditor(UtilFlag6View+'MAGIC.TXT');
      end;
    end;
  end;
  { Run file tags. }
  procedure RunFileTags6;
  var
    Buf215: array[1..2] of byte;
    Idx10: integer absolute Buf215;
    Buf193: array[1..2] of byte;
    Idx: integer absolute Buf193;
    { Tag menu settings and help. }
    procedure FileTagsFindFileEntry(var TCharArray1; var Idx3);
    var
      Buf216: array[1..16] of byte;
      Temp4: TByteArray16 absolute Buf216;
    begin
      Temp4 := TByteArray16(TCharArray1);
      TByteArray16(TCharArray1) := TByteArray16(Idx3);
      TByteArray16(Idx3) := Temp4;
    end;
  begin
    for Idx10 := 2 to FileFlag2 do begin
      for Idx := FileFlag2 downto Idx10 do begin
        if FileBufBuffer[Idx - 1]>FileBufBuffer[Idx] then begin
          FileTagsFindFileEntry(FileBufBuffer2[Idx], FileBufBuffer2[Idx - 1]);
        end;
      end;
    end;
  end;
begin
  Val22 := EngFlag34;
  EngFlag34 := 0;
  OpenWindow(CentreCol - 39, 1, CentreCol + 40, 25, SetuFlag31, SetuFlag33, 3, 0, SetuFlag32, ' Tag menu ');
  RunWindows4;
  UserFlag51 := SetuFlag31;
  WriteAt(19, 0, chr(UserFlag3));
  WriteAt(34, 0, chr(UserFlag3));
  WriteAt(49, 0, chr(UserFlag3));
  WriteAt(64, 0, chr(UserFlag3));
  for Idx8 := 1 to 23 do begin
    WriteAt(19, Val23, '³              ³              ³              ³');
  end;
  WriteAt(19, 24, chr(UserFlag4));
  WriteAt(34, 24, chr(UserFlag4));
  WriteAt(49, 24, chr(UserFlag4));
  WriteAt(64, 24, chr(UserFlag4));
  WriteAt(0, 2, 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´');
  UserFlag51 := SetuFlag33;
  WriteAt(4, 1, 'Tag options');
  WriteAt(2, 3, 'A Edit tagfile');
  WriteAt(2, 4, 'C Clear All');
  WriteAt(2, 5, 'D Delete ('+chr(FileFlag17)+')');
  WriteAt(2, 6, 'L Load tagfile');
  WriteAt(2, 7, 'S Save tagfile');
  WriteAt(2, 8, 'E Edit entry');
  WriteAt(2, 9, 'I Import dir');
  WriteAt(2, 10, 'T Filelist');
  WriteAt(2, 11, 'M Magic G GenTag');
  WriteAt(2, 12, 'B Sort  U Untag');
  ColourRect(2, 3, 2, 12, FileFlag16);
  ColourRect(10, 11, 10, 12, FileFlag16);
  WriteAt(2, 13, 'Del Remove entry');
  ColourRect(2, 13, 4, 13, FileFlag16);
  WriteAt(2, 15, 'Space');
  ColourRect(2, 15, 6, 15, FileFlag16);
  WriteAt(2, 17, 'Return');
  ColourRect(2, 17, 7, 17, FileFlag16);
  if Arg<>0 then begin
    WriteAt(2, 14, chr(FileFlag17)+'=Request');
    PutCellAttr(2, 14, FileFlag16);
    WriteAt(2, 16, 'Toggle request');
    WriteAt(2, 18, 'Accept request');
    WriteAt(2, 19, '+-* Toggle All');
    ColourRect(2, 19, 4, 19, FileFlag16);
    WriteAt(2, 20, 'Esc to abort');
  end else begin
    WriteAt(2, 14, chr(FileFlag17)+'=Sent');
    ColourRect(2, 14, 2, 14, FileFlag16);
    WriteAt(2, 16, 'Send name+Space');
    WriteAt(2, 18, 'Send name+Return');
    WriteAt(2, 19, '+ Tag+13 - Tag+32');
    PutCellAttr(2, 19, FileFlag16);
    PutCellAttr(11, 19, FileFlag16);
    WriteAt(2, 20, 'Esc to exit');
  end;
  ColourRect(2, 20, 4, 20, FileFlag16);
  WriteAt(2, 21, 'Tagged files');
  WriteAt(2, 22, 'Tagged from:');
  DrawFileTags;
  ScanWinPick2;
  repeat
    if FidoFlag26<>0 then begin
      Idx8 := ((FileFlag3Index - 21) div 15) * 23;
      Idx8 := Slot128[Idx8 + FilePosn].v;
      if (Idx8=0) or (Idx8>PhonPosn) then begin
        ImpoFlag7 := 0;
      end else begin
        ImpoFlag7Text := copy(PText255At2(DialTotalBuffer[Idx8])^.v, 1, 16);
      end;
      WriteColourAt(2, 23, SetuFlag34, PadRight(ImpoFlag7Text, 16));
    end;
    for Idx8 := 0 to 11 do begin
      PutCellAttr(FileFlag3Index + Idx8, FilePosnValue, SetuFlag36);
    end;
    MoveCursor(FileFlag3, FilePosnValue);
    LastKey := ReadKeyCode;
    SetHelpTopic('FILETAGG.HLP', '^hTag menu^n');                       { Select help for this screen. }
    for Idx8 := 0 to 11 do begin
      PutCellAttr(FileFlag3Index + Idx8, FilePosnValue, SetuFlag34);
    end;
    case LastKey of
      315: begin
        ShowContextHelp;
      end;
      328: begin
        dec(FilePosn);
        if FilePosn<1 then begin
          FilePosn := 23;
        end;
      end;
      336: begin
        inc(FilePosn);
        if FilePosn>23 then begin
          FilePosn := 1;
        end;
      end;
      327: begin
        if FilePosn=1 then begin
          FileFlag3Index := 21;
        end else begin
          FilePosn := 1;
        end;
      end;
      335: begin
        if FilePosn=23 then begin
          FileFlag3Index := 66;
        end else begin
          FilePosn := 23;
        end;
      end;
      329: begin
        dec(FilePosn, 5);
        if FilePosn<1 then begin
          FilePosn := 1;
        end;
      end;
      337: begin
        inc(FilePosn, 5);
        if FilePosn>23 then begin
          FilePosn := 23;
        end;
      end;
      331: begin
        dec(FileFlag3Index, 15);
        if FileFlag3Index<21 then begin
          FileFlag3Index := 66;
        end;
      end;
      333: begin
        inc(FileFlag3Index, 15);
        if FileFlag3Index>66 then begin
          FileFlag3Index := 21;
        end;
      end;
      13, 32: begin
        if (Arg=0) or (LastKey=32) then begin
          Idx8 := ((FileFlag3Index - 21) div 15) * 23;
          if (Slot126[Idx8 + FilePosn].v)<>0 then begin
            if Arg=0 then begin
              if LastKey=13 then begin
                UpperTermEngDial(FileBufBuffer[Idx8 + FilePosn]+#13, 0);
              end else begin
                UpperTermEngDial(FileBufBuffer[Idx8 + FilePosn]+' ', 0);
              end;
              Slot122[Idx8 + FilePosn].v := 1;
            end else begin
              Slot122[Idx8 + FilePosn].v := byte((Slot122[Idx8 + FilePosn].v)=0);
            end;
            UserFlag51 := FileFlag16;
            if (Slot122[Idx8 + FilePosn].v)<>0 then begin
              WriteAt(FileFlag3Index - 1, FilePosnValue, chr(FileFlag17));
            end else begin
              WriteAt(FileFlag3Index - 1, FilePosnValue, ' ');
            end;
          end;
          if FileFlag18<>0 then begin
            inc(FilePosn);
            if FilePosn>23 then begin
              FilePosn := 1;
              inc(FileFlag3Index, 15);
              if FileFlag3Index>66 then begin
                FileFlag3Index := 21;
              end;
            end;
          end;
        end;
      end;
      85, 117: begin
        Idx8 := ((FileFlag3Index - 21) div 15) * 23;
        Slot122[Idx8 + FilePosn].v := 0;
        UserFlag51 := FileFlag16;
        WriteAt(FileFlag3Index - 1, FilePosnValue, ' ');
      end;
      67, 99: begin
        FileFlag2 := 0;
        fillchar(FileFlag2, 1477, 0);
        DrawFileTags;
      end;
      42, 43, 45: begin
        if Arg<>0 then begin
          case LastKey of
            42: begin
              for Idx8 := 1 to FileFlag2 do begin
                Slot122[Idx8].v := byte(Slot122[Idx8].v=0);
              end;
            end;
            43: begin
              for Idx8 := 1 to FileFlag2 do begin
                Slot122[Idx8].v := 1;
              end;
            end;
            45: begin
              for Idx8 := 1 to FileFlag2 do begin
                Slot122[Idx8].v := 0;
              end;
            end;
          end;
          DrawFileTags;
        end else begin
          if LastKey<>42 then begin
            ShowTermUtil('  ');
            for Idx8 := 1 to FileFlag2 do begin
              WriteAt(3, 2, NumberField(Idx8, 2));
              if LastKey=43 then begin
                UpperTermEngDial(FileBufBuffer[Idx8]+#13, 0);
              end else begin
                UpperTermEngDial(FileBufBuffer[Idx8]+' ', 0);
              end;
              Slot122[Idx8].v := 1;
              WaitTicks(10);
              if KeyReady<>0 then begin
                Idx8 := FileFlag2;
              end;
            end;
            CloseWindow;
            DrawFileTags;
            ScanWinPick2;
          end;
        end;
      end;
      66, 98: begin
        RunFileTags6;
        DrawFileTags;
      end;
      68, 100: begin
        for Idx8 := 92 downto 1 do begin
          if Slot122[Idx8].v<>0 then begin
            for Idx9 := Idx8 to 91 do begin
              FileBufBuffer2[Idx9] := FileBufBuffer2[Idx9 + 1];
            end;
            fillchar(FileFlag4, 16, 0);
            dec(FileFlag2);
          end;
        end;
        if FilePosn=1 then begin
          FileFlag3Index := 21;
        end else begin
          FilePosn := 1;
        end;
        DrawFileTags;
      end;
      69, 101: begin
        Idx8 := ((FileFlag3Index - 21) div 15) * 23;
        if (Idx8 + FilePosn)>FileFlag2 then begin
          if ShowTermUtil3(FileBufBuffer2[FileFlag2 + 1], 'Edit entry', 1)<>0 then begin
            inc(FileFlag2);
            Slot122[FileFlag2].v := Arg;
          end;
        end else begin
          if ShowTermUtil3(FileBufBuffer2[Idx8 + FilePosn], 'Edit entry', 1)<>0 then begin
          end;
          Slot122[Idx8 + FilePosn].v := Arg;
        end;
        DrawFileTags;
      end;
      77, 109: begin
        if FileFlag2>=92 then begin
          ShowErrorMessage('Menu is full', 1);
        end else begin
          if ShowFileTagsList(Slot127[FileFlag2 + 1].v)<>0 then begin
            inc(FileFlag2);
            Slot122[FileFlag2].v := Arg;
          end;
          DrawFileTags;
        end;
      end;
      83, 115: begin
        if (KeysPosn>0) and ((POctetAt210(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
          ImpoFlag7Text := PhonArea2+PText255At210(DialTotalBuffer[KeysPosn])^.v+'.NOT';
        end else begin
          ImpoFlag7Text := UtilFlag6View+'TERMINAT.TAG';
        end;
        if ShowTermUtil3(ImpoFlag7Text, ' Tag filename ', 0)<>0 then begin
          assign(FidoStream, ImpoFlag7Text);
          reset(FidoStream);
          FidoNum3 := ioresult;
          PhonFlag40 := 0;
          if FidoNum3<>0 then begin
            rewrite(FidoStream);
            FidoNum3 := ioresult;
          end else begin
            FidoNum3 := 99;
            PhonFlag40 := ShowDialogs2('File exists, select action', 'Append', 'Overwrite', 'Cancel', 3, 1);
            if PhonFlag40<3 then begin
              if PhonFlag40=1 then begin
                append(FidoStream);
              end else begin
                rewrite(FidoStream);
              end;
              FidoNum3 := ioresult;
            end;
          end;
          if FidoNum3=0 then begin
            for Idx8 := 1 to FileFlag2 do begin
              {$I+}writeln(FidoStream, FileBufBuffer[Idx8]); {$I-}
            end;
            {$I+}close(FidoStream); {$I-}
          end else begin
            if FidoNum3<>99 then begin
              ShowErrorMessage('Could not write tagfile', 1);
            end;
          end;
        end;
      end;
      286, 65, 97: begin
        if (KeysPosn>0) and ((POctetAt210(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
          ImpoFlag7Text := PhonArea2+PText255At210(DialTotalBuffer[KeysPosn])^.v+'.NOT';
        end else begin
          ImpoFlag7Text := UtilFlag6View+'TERMINAT.TAG';
        end;
        if (ShowTermUtil3(ImpoFlag7Text, ' Tag filename ', 0)<>0) and (ReportDialogsEditor(ImpoFlag7Text)<>0) then begin
          DrawFileTags;
        end;
      end;
      76, 108: begin
        if (KeysPosn>0) and ((POctetAt210(DialTotalBuffer[KeysPosn])^.v)<>0) then begin
          ImpoFlag7Text := PhonArea2+PText255At210(DialTotalBuffer[KeysPosn])^.v+'.NOT';
        end else begin
          ImpoFlag7Text := UtilFlag6View+'TERMINAT.TAG';
        end;
        if ShowTermUtil3(ImpoFlag7Text, ' Tag filename ', 0)<>0 then begin
          assign(FidoStream, ImpoFlag7Text);
          reset(FidoStream);
          if ioresult=0 then begin
            {$I+}while ((byte(eof(FidoStream)))=0) and (FileFlag2<92) do begin{$I-}
              {$I+}readln(FidoStream, ImpoFlag7Text); {$I-}
              if (ImpoFlag7<>0) and (FidoFlag24>32) and (not (FidoFlag24 in [37, 59])) then begin
                inc(FileFlag2);
                Idx8 := 1;
                while (ImpoFlag7Buffer[Idx8]<>32) and (Slot126[FileFlag2].v<12) and (ImpoFlag7>=Idx8) do begin
                  Slot127[FileFlag2].v := FileBufBuffer[FileFlag2]+chr(ImpoFlag7Buffer[Idx8]);
                  inc(Idx8);
                end;
              end;
            end;
            {$I+}close(FidoStream); {$I-}
            DrawFileTags;
          end else begin
            ShowErrorMessage('Could not read tagfile', 1);
          end;
        end;
      end;
      84, 116: begin
        if SetuFlag3<>0 then begin
          ShowDialogsConfiguration;
        end else begin
          RunFileTags3(Arg);
        end;
      end;
      339: begin
        if FileFlag2>0 then begin
          Idx8 := (((FileFlag3Index - 21) div 15) * 23) + FilePosn;
          for Idx9 := Idx8 to FileFlag2 - 1 do begin
            FileBufBuffer2[Idx9] := FileBufBuffer2[Idx9 + 1];
          end;
          Slot126[FileFlag2].v := 0;
          Slot122[FileFlag2].v := 0;
          Slot128[FileFlag2].v := 0;
          dec(FileFlag2);
          DrawFileTags;
        end;
      end;
      73, 105: begin
        ImpoFlag7Text := FileFlag19View+'*.*';
        UserFlag := 1;
        Idx9 := ShowTermUtil2(ImpoFlag7Text, 'Enter path+filename, wildcards allowed (*,?)', 70, AllCharsView);
        UserFlag := 0;
        if Idx9<>27 then begin
          if (ImpoFlag7=0) or (ImpoFlag7Buffer[ImpoFlag7] in [58, 92]) then begin
            ImpoFlag7Text := ImpoFlag7Text+'*.*';
          end;
          findfirst(ImpoFlag7Text, 32, SearchRec(ConfBuf9View));        { Start the directory search. }
          if DosStatus=0 then begin
            while (DosStatus=0) and (FileFlag2<92) do begin
              inc(FileFlag2);
              Slot127[FileFlag2].v := FidoFlag27Text;
              Slot122[FileFlag2].v := 0;
              findnext(SearchRec(ConfBuf9View));
            end;
          end else begin
            ShowErrorMessage(FormatDialogsError(DosStatus), 1);
          end;
          DrawFileTags;
        end;
      end;
      71, 103: begin
        UserFlag := 1;
        Idx9 := ShowTermUtil2(FileArea5, 'Tagfile generator', 40, AllCharsView-ModemCharsView);
        UserFlag := 0;
        if Idx9=13 then begin
          RunExternalProgram(FileArea5, '', 1, 0, 1);
        end;
      end;
    end;
  until (LastKey=27) or (LastKey=301) or ((Arg<>0) and (LastKey=13));
  CloseWindow;
  RunWindows3;
  EngFlag34 := Val22;
end;
end.
